//
//  03_ValidAnagram.swift
//  CodingDSA
//
//  Created by MiteshKumar Patel on 14/07/26.
//

import Foundation
//Valid Anagram -> same frequency and same character in both string, need to check count and sorting, Done
//Pattern -> hashMap (Dictionary) Frequency Count

//======================================================
// MARK: - Problem
//======================================================

/*
 Given two strings s and t,
 return true if t is an anagram of s,
 otherwise return false.
 
 An Anagram means both strings contain
 exactly the same characters with exactly
 the same frequencies.
 
 Example 1
 
 s = "anagram"
 t = "naragam"
 
 Output:
 true
 
 Example 2
 
 s = "rat"
 t = "car"
 
 Output:
 false
 */

//======================================================
// MARK: - Brute Force Solution
//======================================================

final class ValidAnagramTest {
    func isAnagram(_ input1: String, _ input2: String) -> Bool {
        
        guard input1.count == input2.count else {
            return false
        }
        
        return input1.lowercased().sorted() == input2.lowercased().sorted()
        
    }
    //MARK: - We first add dictionary with characters with count and then remove with second
    func isAnagramValidOptimalSolution(_ input1: String, _ input2: String) -> Bool {
        
        guard input1.count == input2.count else {
            return false
        }
        
        //MARK: - Creat Dictionary named frequency to store character with count
        var frequency:[Character: Int] = [: ]
        
        //MARK: - For loop on first string and set value with character when frequency matters
        //We assign default value 0 when first time chaarcter and increment when same appears
        //Add to dictionary
        for char in input1 {
            //            if let exist = frequency[char] {
            //                frequency[char] = exist + 1
            //            }
            //            else {
            //                frequency[char] = 0
            //            }
            
            frequency[char, default: 0] += 1
        }
        //remove from dictioanry
        for char in input2 {
            
            //MARK: - If there is no value in dictionary then return false
            guard let count = frequency[char] else { return false}
            
            if count == 1 {
                frequency.removeValue(forKey: char)
            }
            else {
                frequency[char] = count - 1
            }
           
        }
        
        return frequency.isEmpty
    }
    
}


final class ValidAnagramBruteForce {
    
    func isAnagram(_ s: String, _ t: String) -> Bool {
        
        let sortedS = s.sorted()
        let sortedT = t.sorted()
        
        return sortedS == sortedT
        
    }
    
}

//======================================================
// MARK: - Optimal Solution (Dictionary)
//======================================================

final class ValidAnagramOptimal {
    
    func isAnagram(_ s: String, _ t: String) -> Bool {
        
        guard s.count == t.count else {
            return false
        }
        
        var frequency: [Character: Int] = [:]
        
        // Count characters
        for character in s {
            frequency[character, default: 0] += 1
        }
        
        // Remove characters
        for character in t {
            
            guard let count = frequency[character] else {
                return false
            }
            
            if count == 1 {
                frequency.removeValue(forKey: character)
            } else {
                frequency[character] = count - 1
            }
            
        }
        
        return frequency.isEmpty
        
    }
    
}

//======================================================
// MARK: - Dry Run
//======================================================

final class ValidAnagramDryRun {
    
    func explain(_ s: String, _ t: String) {
        
        print("--------------------------------------")
        print("s = \(s)")
        print("t = \(t)")
        print("--------------------------------------")
        
        guard s.count == t.count else {
            
            print("Lengths are different")
            print("Answer = false")
            
            return
            
        }
        
        var map: [Character:Int] = [:]
        
        print("\nBuilding Frequency Dictionary\n")
        
        for character in s {
            
            map[character, default: 0] += 1
            
            print("\(character) -> \(map)")
            
        }
        
        print("\nRemoving Characters\n")
        
        for character in t {
            
            print("Current Character : \(character)")
            print("Dictionary Before : \(map)")
            
            guard let count = map[character] else {
                
                print("Character Not Found")
                print("Answer = false")
                
                return
                
            }
            
            if count == 1 {
                
                map.removeValue(forKey: character)
                
            } else {
                
                map[character] = count - 1
                
            }
            
            print("Dictionary After : \(map)")
            print("--------------------------------")
            
        }
        
        print("Dictionary Empty : \(map.isEmpty)")
        print("Answer = \(map.isEmpty)")
        
    }
    
}

//======================================================
// MARK: - Test Runner
//======================================================

final class ValidAnagramTester {
    
    private let brute = ValidAnagramBruteForce()
    
    private let optimal = ValidAnagramOptimal()
    
    private let dryRun = ValidAnagramDryRun()
    
    func run() {
        
        execute(
            s: "anagram",
            t: "managra",
            expected: true
        )
        
        execute(
            s: "rat",
            t: "car",
            expected: false
        )
        
        execute(
            s: "apple",
            t: "papel",
            expected: true
        )
        
        execute(
            s: "hello",
            t: "world",
            expected: false
        )
        
        execute(
            s: "",
            t: "",
            expected: true
        )
        
    }
    
    private func execute(
        s: String,
        t: String,
        expected: Bool
    ) {
        
        print("\n==============================")
        
        print("Input")
        print("s = \(s)")
        print("t = \(t)")
        print("Expected = \(expected)")
        
        let bruteResult = brute.isAnagram(s, t)
        let optimalResult = optimal.isAnagram(s, t)
        
        print("Brute    = \(bruteResult)")
        print("Optimal  = \(optimalResult)")
        
        dryRun.explain(s, t)
        
    }
    
}


