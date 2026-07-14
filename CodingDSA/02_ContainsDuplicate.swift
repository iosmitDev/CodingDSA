//
//  02_ContainsDuplicate.swift
//  CodingDSA
//
//  Created by MiteshKumar Patel on 14/07/26.
//

import Foundation
//Contain Duplicate
//Pattern - hashSet (Set)

//======================================================
// MARK: - Problem
//======================================================

/*
 Given an integer array nums,
 return true if any value appears at least twice,
 otherwise return false.

 Example 1
 nums = [1,2,3,1]

 Output
 true

 Example 2
 nums = [1,2,3,4]

 Output
 false
*/

//======================================================
// MARK: - Brute Force
//======================================================

final class ContainsDuplicateBruteForce {

    func containsDuplicate(_ nums: [Int]) -> Bool {

        guard nums.count > 1 else {
            return false
        }

        for i in 0..<nums.count {

            for j in i + 1..<nums.count {

                if nums[i] == nums[j] {
                    return true
                }

            }

        }

        return false

    }

}

//======================================================
// MARK: - Optimal Solution (HashSet)
//======================================================

final class ContainsDuplicateOptimal {

    func containsDuplicate(_ nums: [Int]) -> Bool {

        var seen = Set<Int>()

        for number in nums {

            if seen.contains(number) {
                return true
            }

            seen.insert(number)

        }

        return false

    }

}

//======================================================
// MARK: - Dry Run
//======================================================

final class ContainsDuplicateDryRun {

    func explain(_ nums: [Int]) {

        var seen = Set<Int>()

        print("-----------------------------------")
        print("Array = \(nums)")
        print("-----------------------------------")

        for number in nums {

            print("Current Number : \(number)")
            print("Current Set    : \(seen)")

            if seen.contains(number) {

                print("Duplicate Found -> \(number)")
                print("-----------------------------------")
                return

            }

            print("Insert \(number)")
            seen.insert(number)

            print("-----------------------------------")

        }

        print("No Duplicate Found")

    }

}

//======================================================
// MARK: - Test Runner
//======================================================

final class ContainsDuplicateTester {

    private let brute = ContainsDuplicateBruteForce()

    private let optimal = ContainsDuplicateOptimal()

    private let dryRun = ContainsDuplicateDryRun()

    func run() {

        execute(
            nums: [1,2,3,1],
            expected: true
        )

        execute(
            nums: [1,2,3,4],
            expected: false
        )

        execute(
            nums: [5],
            expected: false
        )

        execute(
            nums: [],
            expected: false
        )

        execute(
            nums: [9,9,9,9],
            expected: true
        )

    }

    private func execute(nums: [Int], expected: Bool) {

        print("\n==============================")
        print("Input     : \(nums)")
        print("Expected  : \(expected)")

        let bruteResult = brute.containsDuplicate(nums)
        let optimalResult = optimal.containsDuplicate(nums)

        print("Brute     : \(bruteResult)")
        print("Optimal   : \(optimalResult)")

        dryRun.explain(nums)

    }

}


