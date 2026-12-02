import Algorithms

struct Day02: AdventDay {
    var data: String

    enum Colour: Character, CaseIterable {
        case red = "r"
        case orange = "o"
        case yellow = "y"
        case green = "g"
        case blue = "b"
        case violet = "v"
    }

    var input: [Colour] {
        data.compactMap(Colour.init)
    }
    let order: [Colour] = Colour.allCases

    func distance(from: Colour, to: Colour) -> Int {
        var traveled = 0
        var index = order.firstIndex(of: from)!
        while true {
            index += 1
            traveled += 1

            // Wrap from the end to the beginning
            if index == order.count {
                index = 0
            }

            // Break out of loop if we've reached the destination
            if order[index % order.count] == to {
                return traveled
            }
        }
    }

    func part1() -> Any {
        let input = input
        var current = Colour.red
        var position = 0

        for destination in input {
            let distance = distance(from: current, to: destination)
            position += distance
            current = destination
        }

        return position
    }
    
    func part2() -> Any {
        return 0
    }
}