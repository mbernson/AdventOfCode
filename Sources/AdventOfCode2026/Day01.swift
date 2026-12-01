import Algorithms

struct Day01: AdventDay {
    var data: String
    
    var input: [Int] {
        data.split(separator: "\n").compactMap { Int($0) }
    }
    
    func part1() -> Any {
        input.mostCommonElements(count: 3).reduce(1, *)
    }
    
    func part2() -> Any {
        0
    }
}

extension Array where Element == Int {
    func mostCommonElements(count: Int) -> [Element] {
        var counts: [Element : Int] = [:]
        for e in self {
            if let count = counts[e] {
                counts[e] = count + 1
            } else {
                counts[e] = 0
            }
        }

        return Array(counts.sorted(by: { lhs, rhs in lhs.value > rhs.value }).map(\.key).prefix(count))
    }
}