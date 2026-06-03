import XCTest
import SwiftTreeSitter
import TreeSitterAmdgpuAsm

final class TreeSitterAmdgpuAsmTests: XCTestCase {
    func testCanLoadGrammar() throws {
        let parser = Parser()
        let language = Language(language: tree_sitter_amdgpu_asm())
        XCTAssertNoThrow(try parser.setLanguage(language),
                         "Error loading AmdgpuAsm grammar")
    }
}
