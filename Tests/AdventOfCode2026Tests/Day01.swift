import Testing

@testable import AdventOfCode2026

struct Day01Tests {
    let testData = """
    57
    57
    55
    57
    76
    78
    57
    45
    43
    78
    43
    76
    43
    78
    57
    45
    57
    76
    43
    43
    76
    
    """

    @Test func testPart1() {
        let challenge = Day01(data: testData)
        #expect(String(describing: challenge.part1()) == "186276")
    }

    @Test func testPart2() {
//        let challenge = Day00(data: testData)
//        #expect(String(describing: challenge.part2()) == "32000")
    }
}
