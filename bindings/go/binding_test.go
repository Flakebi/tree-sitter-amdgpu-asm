package tree_sitter_amdgpu_asm_test

import (
	"testing"

	tree_sitter "github.com/tree-sitter/go-tree-sitter"
	tree_sitter_amdgpu_asm "github.com/flakebi/tree-sitter-amdgpu-asm/bindings/go"
)

func TestCanLoadGrammar(t *testing.T) {
	language := tree_sitter.NewLanguage(tree_sitter_amdgpu_asm.Language())
	if language == nil {
		t.Errorf("Error loading AmdgpuAsm grammar")
	}
}
