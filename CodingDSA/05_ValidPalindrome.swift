//
//  05_ValidPalindrome.swift
//  CodingDSA
//
//  Created by MiteshKumar Patel on 15/07/26.
//

import Foundation

//======================================================
// MARK: - Problem
//======================================================

/*
 Given a string,
 return true if it is a palindrome.

 Ignore:

 - Uppercase / Lowercase
 - Spaces
 - Special Characters

 Example 1

 Input

 "A man, a plan, a canal: Panama"

 Output

 true

 Example 2

 Input

 "race a car"

 Output

 false
 */

//======================================================
// MARK: - Brute Force
//======================================================

final class ValidPalindromeBruteForce {

    func isPalindrome(_ text: String) -> Bool {

        let filtered = normalize(text)

        return filtered == String(filtered.reversed())

    }

    private func normalize(_ text: String) -> String {

        let filtered = text.lowercased().filter {

            $0.isLetter || $0.isNumber

        }

        return String(filtered)

    }

}

//======================================================
// MARK: - Optimal Solution (Two Pointer)
//======================================================

final class ValidPalindromeOptimal {

    func isPalindrome(_ text: String) -> Bool {

        let characters = Array(
            text
                .lowercased()
                .filter {
                    $0.isLetter || $0.isNumber
                }
        )

        var left = 0
        var right = characters.count - 1

        while left < right {

            if characters[left] != characters[right] {

                return false

            }

            left += 1
            right -= 1

        }

        return true

    }

}

//======================================================
// MARK: - Dry Run
//======================================================

final class ValidPalindromeDryRun {

    func explain(_ input: String) {

        let characters = Array(
            input
                .lowercased()
                .filter {
                    $0.isLetter || $0.isNumber
                }
        )

        print("-------------------------------------")
        print("Original  : \(input)")
        print("Processed : \(String(characters))")
        print("-------------------------------------")

        var left = 0
        var right = characters.count - 1

        while left < right {

            print("""
Left  -> \(characters[left])
Right -> \(characters[right])
""")

            if characters[left] != characters[right] {

                print("Mismatch Found")
                print("Answer = false")

                return

            }

            print("Match")
            print("-------------------------------------")

            left += 1
            right -= 1

        }

        print("All Characters Matched")
        print("Answer = true")

    }

}

//======================================================
// MARK: - Tester
//======================================================

final class ValidPalindromeTester {

    private let brute = ValidPalindromeBruteForce()

    private let optimal = ValidPalindromeOptimal()

    private let dryRun = ValidPalindromeDryRun()

    func run() {

        execute(
            "A man, a plan, a canal: Panama",
            expected: true
        )

        execute(
            "race a car",
            expected: false
        )

        execute(
            "madam",
            expected: true
        )

        execute(
            "12321",
            expected: true
        )

        execute(
            "Hello",
            expected: false
        )

        execute(
            "",
            expected: true
        )

    }

    private func execute(
        _ input: String,
        expected: Bool
    ) {

        print("\n==============================")

        print("Input    : \(input)")
        print("Expected : \(expected)")

        let bruteResult = brute.isPalindrome(input)
        let optimalResult = optimal.isPalindrome(input)

        print("Brute    : \(bruteResult)")
        print("Optimal  : \(optimalResult)")

        dryRun.explain(input)

    }

}


