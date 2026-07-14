//
//  04_ReverseString.swift
//  CodingDSA
//
//  Created by MiteshKumar Patel on 15/07/26.
//

import Foundation
//Reverse String
//Pattern - two pointer technique (Set)

//======================================================
// MARK: - Problem
//======================================================

/*
 Reverse the given character array in-place.

 Example

 Input
 ["h","e","l","l","o"]

 Output
 ["o","l","l","e","h"]

 Constraint:
 Do not allocate another array.
 Modify the original array.
*/

//======================================================
// MARK: - Brute Force (Extra Array)
//======================================================


final class ReverseStringClass {
    
    func reverseString(input:[Character]) -> [Character] {
        
        var reversed: [Character] = []
        
        guard !input.isEmpty else { return []}
        
        //MARK: - We will apply character array.reversed() so it return character in reverse so we append in temp array
        for char in input.reversed() {
            
            //MARK: - We append chaarcter in temp array
            reversed.append(char)
        }
        
        return reversed
    }
    
    //MARK: - Optimal solution , self modify then type should be input
    func reverseStringOptimalSolution(input: inout [Character]) {
        
   
        //MARK: - We do in 2 pointers so
        var left = 0
        var right = input.count - 1
        
        //We apply While left < rigth
        
        while left < right {
            
           // input.swapAt(left, right)
            
            let temp = input[left]
            input[left] = input[right]
            input[right] = temp
                       
            left += 1
            right -= 1
        }
       
    }
}

final class ReverseStringBruteForce {

    func reverse(_ characters: [Character]) -> [Character] {

        var reversed: [Character] = []

        for character in characters.reversed() {
            reversed.append(character)
        }

        return reversed
    }
}

//======================================================
// MARK: - Optimal (Two Pointer)
//======================================================

final class ReverseStringOptimal {

    func reverse(_ characters: inout [Character]) {

        var left = 0
        var right = characters.count - 1

        while left < right {

            characters.swapAt(left, right)

            left += 1
            right -= 1
        }
    }
}

//======================================================
// MARK: - Dry Run
//======================================================

final class ReverseStringDryRun {

    func explain(_ input: String) {

        var array = Array(input)

        var left = 0
        var right = array.count - 1

        print("-----------------------------------")
        print("Original = \(String(array))")
        print("-----------------------------------")

        while left < right {

            print("""
Left Index  : \(left)
Right Index : \(right)

Swap '\(array[left])' with '\(array[right])'
""")

            array.swapAt(left, right)

            print("Current = \(String(array))")
            print("-----------------------------------")

            left += 1
            right -= 1
        }

        print("Final = \(String(array))")
    }
}

//======================================================
// MARK: - Tester
//======================================================

final class ReverseStringTester {

    private let brute = ReverseStringBruteForce()
    private let optimal = ReverseStringOptimal()
    private let dryRun = ReverseStringDryRun()

    func run() {

        execute("hello")
        execute("Swift")
        execute("Interview")
        execute("A")
        execute("")
    }

    private func execute(_ text: String) {

        print("\n==============================")

        print("Input = \(text)")

        let bruteResult = brute.reverse(Array(text))

        print("Brute = \(String(bruteResult))")

        var chars = Array(text)

        optimal.reverse(&chars)

        print("Optimal = \(String(chars))")

        dryRun.explain(text)
    }
}
