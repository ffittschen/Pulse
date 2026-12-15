import Testing
@testable import Pulse

@Suite struct KeyValueEncodingTests {
    @Test func sanitizeKeepsSpacesInValues() {
        #expect(KeyValueEncoding.encodeKeyValuePairs(["screen": "payment sheet"], sanitize: true) == "screen: payment sheet")
    }

    @Test func sanitizeReplacesNewlinesWithASpace() {
        #expect(KeyValueEncoding.encodeKeyValuePairs(["a": "x\ny\r\nz"], sanitize: true) == "a: x y z")
    }

    @Test func sanitizeStillStripsColonsFromKeys() {
        #expect(KeyValueEncoding.encodeKeyValuePairs(["a:b": "1"], sanitize: true) == "ab: 1")
    }

    @Test func decodeReadsEmptyValues() {
        #expect(KeyValueEncoding.decodeKeyValuePairs("a: \nb:\nc: 1") == ["a": "", "b": "", "c": "1"])
    }

    @Test func roundTrip() {
        let pairs = ["a": "", "b": "two words", "c": "x=y"]
        let encoded = KeyValueEncoding.encodeKeyValuePairs(pairs, sanitize: true)
        #expect(KeyValueEncoding.decodeKeyValuePairs(encoded) == pairs)
    }
}
