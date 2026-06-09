/**
 * @file AMDGPU assembly grammar for tree-sitter
 * @author Flakebi <flakebi@t-online.de>
 * @license MIT
 */

/// <reference types="tree-sitter-cli/dsl" />
// @ts-check

export default grammar({
  name: "amdgpu_asm",

  extras: $ => [
    /[ \t]+/,
    $.comment,
    $.multiline_comment,
  ],

  rules: {
    source_file: $ => repeat(
      seq(
        optional(choice(
          $.delay_inst,
          $.branch_inst,
          $.vopd_inst,
          $.label,
          $.instruction,
        )),
        $._newline,
      ),
    ),

    comment: _ => /(;|\/\/)[^\n\r]*/,
    multiline_comment: _ => /\/\*([^*]|\*+[^/*])*\*+\//,
    _newline: _ => /\r?\n/,

    num: _ => token(choice(
      /0x[0-9a-fA-F]+/,
      /\d+/,
      /\d+\.\d+/,
    )),

    name: _ => token(prec(-1, /[a-zA-Z0-9_.]+/)),

    branch_inst: $ => seq(
      $.branch,
      $.label_name,
    ),

    delay_inst: $ => seq(
      $.delay,
      choice(
        repeat(seq($.operand, optional(','))),
        repeat1($.delay_operands),
      ),
    ),

    vopd_inst: $ => seq(
      $.instruction,
      '::',
      $.instruction,
    ),

    instruction: $ => seq(
      choice(
        $.valu,
        $.salu,
        $.wait,
        $.mem_op,
      ),
      repeat(seq($.operand, optional(','))),
    ),

    // Higher priority than salu
    wait: _ => token(prec(1, /s_wait[a-zA-Z0-9_]*/)),
    delay: _ => token(prec(1, /s_delay[a-zA-Z0-9_]*/)),
    branch: _ => token(prec(1, /s_(c?)branch[a-zA-Z0-9_]*/)),
    valu: _ => token(/v_[a-zA-Z0-9_]+/),
    salu: _ => token(/s_[a-zA-Z0-9_]+/),
    mem_op: _ => token(/(buffer|ds|flat|scratch|global|image)_[a-zA-Z0-9_]+/),

    vgpr: $ => choice(/v[0-9]+/, seq('v', '[', $.num, ':', $.num, ']')),
    sgpr: $ => choice(/s[0-9]+/, seq('s', '[', $.num, ':', $.num, ']')),
    special_reg: _ => token(choice(
      'm0',
      'exec',
      'exec_lo',
      'vcc',
      'vcc_lo',
      'flat_scratch_lo',
      'flat_scratch_hi',
      'src_flat_scratch_base_lo',
      'src_flat_scratch_base_hi',
    )),

    immediate: $ => choice(
      'null',
      'off',
      seq(
        field('name', /[a-zA-Z_]+/),
        token.immediate(':'),
        choice(
          $.num,
          $.name,
          $.bracketed_immediates,
        ),
      ),
    ),

    delay_operands: $ => seq(
      $.name,
      '(',
      $.name,
      ')',
      optional('|'),
    ),

    hwreg: $ => seq(
      'hwreg',
      '(',
      $.name,
      ')',
    ),

    bracketed_immediates: $ => seq(
      '[',
      repeat(seq(
        $.num,
        optional(','),
      )),
      ']',
    ),

    braced_operands: $ => seq(
      '{',
      repeat(seq(
        $.name,
        ':',
        choice(
          $.num,
          $.name,
        ),
        optional(','),
      )),
      '}',
    ),

    label_name: $ => $.name,

    label: $ => seq($.name, token.immediate(':')),

    operand: $ => choice(
      $.vgpr,
      $.sgpr,
      $.special_reg,
      $.immediate,
      $.num,
      $.hwreg,
      $.braced_operands,
    ),
  }
});
