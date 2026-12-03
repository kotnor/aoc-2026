import Algorithms

struct Day01: AdventDay {
    // Save your data in a corresponding text file in the `Data` directory.
    var data: String
    
    // Splits input data into its component parts and convert from string.
    var entities: [Int] {
        data.split(separator: "\n").compactMap { Int($0) }
    }
    
    // Replace this with your solution for the first part of the day's challenge.
    func part1() -> Any {
        // Calculate the sum of the first set of input data
        var dict: [Int: Int] = [:]
        for entity in entities {
            dict[entity, default: 0] += 1
        }
        return dict.sorted(by: { $0.value > $1.value }).prefix(3).reduce(1, { $0 * $1.key })
    }
    
    // Replace this with your solution for the second part of the day's challenge.
    func part2() -> Any {
        var dict: [Int: Int] = [:]
        for entity in entities {
            dict[entity, default: 0] += 1
        }
        return dict.sorted(by: { $0.value > $1.value }).suffix(3).reduce(1, { $0 * $1.key })
    }
}
