# Tree-Sitter Amdgpu Assembly

A Tree-Sitter grammar to provide highlighting for amdgpu assembly.

Provides a “good-enough” parser for syntax highlighting.

Highlighting queries are provided in `queries/highlights.scm`.
They try to assign different highlighting types to different instruction and register types.

To integrate into helix, add the following to your `languages.toml`:
```toml
[[language]]
name = "amdgpu-asm"
scope = "source.amdgpu-asm"
injection-regex = "amdgpu"
file-types = ["s"]
block-comment-tokens = { start = "/*", end = "*/" }
comment-tokens = ";"
indent = { tab-width = 2, unit = "  " }

[[grammar]]
name = "amdgpu-asm"
source = { git = "https://github.com/Flakebi/tree-sitter-amdgpu-asm.git", rev = "db2df0a3a65889c5702ff501f19ddd560ff4b298" }
```
Copy `queries/highlights.scm` into `~/.config/helix/runtime/queries/amdgpu-asm/highlights.scm`.

And run `hx -g fetch && hx -g build `.
