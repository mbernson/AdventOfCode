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

    func solve(program: [Colour]) -> Int {
        var current = Colour.red
        var position = 0

        for destination in program {
            let distance = distance(from: current, to: destination)
            position += distance
            current = destination
        }

        return position
    }

    func part1() -> Any {
        return solve(program: input)
    }

    func rearrange(program: [Colour]) -> [Colour] {
        var current = Colour.red
        var program = program
        var rearranged: [Colour] = []

        while !program.isEmpty {
            let options = Set(program)
            let furthest = options.max(by: {
                distance(from: current, to: $0) < distance(from: current, to: $1)
            })!
            rearranged.append(furthest)
            current = furthest
            for index in program.indices {
                if program[index] == furthest {
                    program.remove(at: index)
                    break
                }
            }
        }

        return rearranged
    }

    func part2() -> Any {
        return solve(program: rearrange(program: input))
    }
}