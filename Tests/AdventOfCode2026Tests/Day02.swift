import Testing

@testable import AdventOfCode2026

struct Day02Tests {
    let testData = "obbvb"

    @Test func testPart1() {
        let challenge = Day02(data: testData)
        #expect(String(describing: challenge.part1()) == "16")
    }

    @Test func testDistances() {
        let challenge = Day02(data: testData)
        #expect(challenge.distance(from: .red, to: .orange) == 1)
        #expect(challenge.distance(from: .orange, to: .blue) == 3)
        #expect(challenge.distance(from: .blue, to: .blue) == 6)
        #expect(challenge.distance(from: .violet, to: .blue) == 5)
    }

    @Test(arguments: zip(
        ["roygbv", "vbgyor", "vvvvvv"],
        ["11", "30", "35"]
    ))
    func testExamples(input: String, result: String) {
        let challenge = Day02(data: input)
        #expect(String(describing: challenge.part1()) == result)
    }
}
