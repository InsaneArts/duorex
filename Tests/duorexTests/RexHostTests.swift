import Foundation
import Testing
@testable import duorex

@Test func `a block's session is read from rex block inspect`() {
    let printed = Data(#"{"session_id":"session:01a18c6c-c81a-7e96-9001-e0eb5378056f","block":{"block_id":"block:01a2","window_id":"window:01a3"}}"#.utf8)
    #expect(RexHost.session(fromBlock: printed) == "session:01a18c6c-c81a-7e96-9001-e0eb5378056f")
    #expect(RexHost.session(fromBlock: Data("Error: no block".utf8)) == nil)
}
