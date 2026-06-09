================================================================================
instructions
================================================================================

v_add_u32 v0, v1, v2
s_add_u32 s0, s1, s2

--------------------------------------------------------------------------------

(source_file
  (instruction
    (valu)
    (operand
      (vgpr))
    (operand
      (vgpr))
    (operand
      (vgpr)))
  (instruction
    (salu)
    (operand
      (sgpr))
    (operand
      (sgpr))
    (operand
      (sgpr))))

================================================================================
numbers
================================================================================

s_mov_b32 s3, 0xf000
s_mov_b32 s3, 0.1

--------------------------------------------------------------------------------

(source_file
  (instruction
    (salu)
    (operand
      (sgpr))
    (operand
      (num)))
  (instruction
    (salu)
    (operand
      (sgpr))
    (operand
      (num))))

================================================================================
multi-regs
================================================================================

v_add_u64 v[0:1], v[2:3], v[4:5]
s_add_u64 s[0:1], s[2:3], s[4:5]

--------------------------------------------------------------------------------

(source_file
  (instruction
    (valu)
    (operand
      (vgpr
        (num)
        (num)))
    (operand
      (vgpr
        (num)
        (num)))
    (operand
      (vgpr
        (num)
        (num))))
  (instruction
    (salu)
    (operand
      (sgpr
        (num)
        (num)))
    (operand
      (sgpr
        (num)
        (num)))
    (operand
      (sgpr
        (num)
        (num)))))

================================================================================
comment
================================================================================

; single line
v_add_u32 v0, v1, v2 // other single line
/* multi
line */
s_add_u32 s0, s1, s2
; and end

--------------------------------------------------------------------------------

(source_file
  (comment)
  (instruction
    (valu)
    (operand
      (vgpr))
    (operand
      (vgpr))
    (operand
      (vgpr)))
  (comment)
  (multiline_comment)
  (instruction
    (salu)
    (operand
      (sgpr))
    (operand
      (sgpr))
    (operand
      (sgpr)))
  (comment))

================================================================================
mem inst
================================================================================

buffer_store_dword v0, off, s[0:3], 0
ds_cmpst_rtn_b32 v0, v1, v0, v2 offset:16
flat_store_dword v[0:1], v2
scratch_store_dword v0, v2
global_store_dword v1, v0, s[0:1]
image_gather4_o v[0:3], v[0:2], s[0:7], s[8:11] dmask:0x1 dim:SQ_RSRC_IMG_2D

--------------------------------------------------------------------------------

(source_file
  (instruction
    (mem_op)
    (operand
      (vgpr))
    (operand
      (immediate))
    (operand
      (sgpr
        (num)
        (num)))
    (operand
      (num)))
  (instruction
    (mem_op)
    (operand
      (vgpr))
    (operand
      (vgpr))
    (operand
      (vgpr))
    (operand
      (vgpr))
    (operand
      (immediate
        (num))))
  (instruction
    (mem_op)
    (operand
      (vgpr
        (num)
        (num)))
    (operand
      (vgpr)))
  (instruction
    (mem_op)
    (operand
      (vgpr))
    (operand
      (vgpr)))
  (instruction
    (mem_op)
    (operand
      (vgpr))
    (operand
      (vgpr))
    (operand
      (sgpr
        (num)
        (num))))
  (instruction
    (mem_op)
    (operand
      (vgpr
        (num)
        (num)))
    (operand
      (vgpr
        (num)
        (num)))
    (operand
      (sgpr
        (num)
        (num)))
    (operand
      (sgpr
        (num)
        (num)))
    (operand
      (immediate
        (num)))
    (operand
      (immediate
        (name)))))

================================================================================
named reg
================================================================================

s_mov_b32 m0, vcc_lo

--------------------------------------------------------------------------------

(source_file
  (instruction
    (salu)
    (operand
      (special_reg))
    (operand
      (special_reg))))

================================================================================
jump
================================================================================

s_cbranch_execnz .LBB60_1
s_branch label_abc123
.LBB60_1:

--------------------------------------------------------------------------------

(source_file
  (branch_inst
    (branch)
    (label_name
      (name)))
  (branch_inst
    (branch)
    (label_name
      (name)))
  (label
    (name)))

================================================================================
special inst
================================================================================

s_wait_loadcnt 0x0
s_wait_loadcnt 0
;s_delay_alu instid0(SALU_CYCLE_1) | instskip(NEXT) | instid1(VALU_DEP_3)
s_wait_event { export_ready: 1 }
s_setreg_b32 hwreg(HW_REG_FLAT_SCR_LO), s12
v_dot2_f32_bf16 v0, v0, v1, v2 neg_lo:[0,1,0] neg_hi:[0,1,0]
v_pk_fma_f32 v[0:1], v[0:1], s[2:3], s[2:3] op_sel_hi:[1,0,0] neg_lo:[0,1,1] neg_hi:[0,1,1]

--------------------------------------------------------------------------------

(source_file
  (instruction
    (wait)
    (operand
      (num)))
  (instruction
    (wait)
    (operand
      (num)))
  (comment)
  (instruction
    (wait)
    (operand
      (braced_operands
        (name)
        (num))))
  (instruction
    (salu)
    (operand
      (hwreg
        (name)))
    (operand
      (sgpr)))
  (instruction
    (valu)
    (operand
      (vgpr))
    (operand
      (vgpr))
    (operand
      (vgpr))
    (operand
      (vgpr))
    (operand
      (immediate
        (bracketed_immediates
          (num)
          (num)
          (num))))
    (operand
      (immediate
        (bracketed_immediates
          (num)
          (num)
          (num)))))
  (instruction
    (valu)
    (operand
      (vgpr
        (num)
        (num)))
    (operand
      (vgpr
        (num)
        (num)))
    (operand
      (sgpr
        (num)
        (num)))
    (operand
      (sgpr
        (num)
        (num)))
    (operand
      (immediate
        (bracketed_immediates
          (num)
          (num)
          (num))))
    (operand
      (immediate
        (bracketed_immediates
          (num)
          (num)
          (num))))
    (operand
      (immediate
        (bracketed_immediates
          (num)
          (num)
          (num))))))

================================================================================
vopd
================================================================================

v_dual_mov_b32 v4, 0 :: v_dual_mov_b32 v1, s3 

--------------------------------------------------------------------------------

(source_file
  (vopd_inst
    (instruction
      (valu)
      (operand
        (vgpr))
      (operand
        (num)))
    (instruction
      (valu)
      (operand
        (vgpr))
      (operand
        (sgpr)))))
