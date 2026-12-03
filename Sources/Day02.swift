import Algorithms

struct Day02: AdventDay {
    // Save your data in a corresponding text file in the `Data` directory.
    var data: String
    
    let waypoints = Array("roygbv")
    
    // Splits input data into its component parts and convert from string.
    var entities: [Character] {
        Array(data).filter { $0.isLetter }
    }
    
    // Replace this with your solution for the first part of the day's challenge.
    func part1() -> Any {
        var sum = 0
        var currentChar = waypoints[0]
        for entity in entities {
            distance(from: currentChar, to: entity, sum: &sum)
            currentChar = entity
        }
        
        return sum
    }
    
    private func distance(from: Character, to: Character) -> Int {
        let firstIndex = waypoints.firstIndex(of: from)!
        let secondIndex = waypoints.firstIndex(of: to)!
        
        var distance = 0
        if secondIndex <= firstIndex {
            distance = waypoints.count + secondIndex - firstIndex
        } else {
            distance = secondIndex - firstIndex
        }
        
        return distance
    }
    
    private func distance(from: Character, to: Character, sum: inout Int) {
        sum += distance(from: from, to: to)
    }
    
    // Replace this with your solution for the second part of the day's challenge.
    func part2() -> Any {
        var dict: [Character: Int] = [:]
        let entities = entities
        var count = entities.count
        
        for entity in entities {
            dict[entity, default: 0] += 1
        }
        
        print(dict)
        
        var currentChar = waypoints[0]
        var sum = 0
        
        while count != 0 {
            let result = findLongestDistance(from: currentChar, in: dict)
            dict[result.1]! -= 1
            sum += result.0
            currentChar = result.1
            count -= 1
            
            print(sum, currentChar, dict)
        }
        
        return sum
    }
    
    private func findLongestDistance(from: Character, in dict: [Character: Int]) -> (Int, Character) {
        var value = 0
        var nextChar = from
        for char in dict.keys where dict[char] != 0 {
            let calcDistance = distance(from: from, to: char)
            if calcDistance > value {
                value = calcDistance
                nextChar = char
            }
        }
        
        return (value, nextChar)
    }
}
