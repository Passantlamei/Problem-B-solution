func shuffleString(_ s: String, _ indices: [Int]) -> String {
    // will check lengths match
    precondition(s.count == indices.count, 
                 "String and indices must be same length")
    
    let chars = Array(s)  // Break it into letters
    var result = [Character](repeating: " ", count: s.count)  // Empty seats
    
    for i in 0..<chars.count {  // For each position
        let newPosition = indices[i]  // Where this letter goes
        result[newPosition] = chars[i]  // Place it
    }
    
    return String(result)  // Make word again
}

// Test
print(shuffleString("art", [1, 0, 2]))  // "rat"