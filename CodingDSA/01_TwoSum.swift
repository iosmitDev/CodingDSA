//
//  01_TwoSum.swift
//  CodingDSA
//
//  Created by MiteshKumar Patel on 13/07/26.
//

import Foundation
//Two Sum
//Pattern - hashmap(Dictionary)

//======================================================
// MARK: - Problem
//======================================================

/*
 Given an array of integers nums and an integer target,
 return indices of the two numbers such that they add up to target.
 
 Example:
 
 nums = [2,7,11,15]
 target = 9
 
 Output:
 [0,1]
 
 */

//======================================================
// MARK: - Brute Force Solution
//======================================================


final class TwoSumExample {
    
    //======================================================
    // MARK: - Main
    //======================================================
    
    
    //MARK: - Brute Force Solution
    func solveTwoSum(nums: [Int], target: Int) -> [Int] {
        
        //We have to do 2 loop so first value will add with second loop all and target match done
        //We have loop exact number of values
        for i in 0..<nums.count {
            print(i)
            for j in i + 1..<nums.count {
                print(j)
                if nums[i] + nums[j] == target {
                    return [i, j]
                }
            }
        }
        return []
    }
    
    
    //MARK: - Optimal  Solution -> Use Hashmap
    func solveTwoSumUsingOptimal(nums: [Int], target: Int) -> [Int] {
        // [2,7,11,15]
        //Create dictionary to save value
        var numberDictionary: [Int: Int] = [:]
        
        for (index, value) in nums.enumerated() {
            print("numberDict \(numberDictionary)")
            let needed = target - value
            
            print("""
             Current Number : \(value)
             Needed: \(needed)
             Dictionary: \(numberDictionary)
            """)
        
            if let previous = numberDictionary[needed] {
                
                print("------------------------------------")
                print("FOUND")
                print("Answer = [\(previous), \(index)]")
                print("------------------------------------")
                print("--------[\(numberDictionary.first(where: {$0.value == previous})?.key ?? 0) ,\(value)]-------")
                return [previous, index]
            }
            
            numberDictionary[value] = index
            
            print("Store \(value) at index \(index)")
            print("numberDict Updated \(numberDictionary)")
            print("------------------------------------")
        }
        
        return []
    }
    
    //MARK: - Two Pointer means two index method, Applied on sorted array only ,Unsorted array we don't know direction so use hashmap for unsorted array
    //Check first wheather it is sorted then use pointer else use hashmap , Assume we are searching from both end using index if value if less than total then we travese from small value to right , if matches then done
    //If it is smaller then we have to make small value to right because if we move right end then value will again small becuase of sorted,moving the right pointer left would make the sum even smaller.
    //sum = nums[left] + nums[right]
    //Check sum == target -> sum == target
    // sum < target -> left += 1
    // sum > target -> right -= 1
    //Sorted array
    func twoSumSorted(_ nums: [Int], target: Int) -> [Int] {
        
        //MARK: - create 2 variable left and right like 2 person searching
        //Whenw e are searching then we move like index so left would be 0 , right would be count - 1
        //Left index 0, right index nums.count - 1
        var left = 0
        var right = nums.count - 1
        
        
        //MARK: - We will move till left < right like when we are using forloop to count so we do until count end so here left till less than right number
        //left will be small till right meaning in terms of index we will use searching both ends
        while left < right {
            
            //MARK: - Check if left and right of nums index == target then return left and right direct becuase we ned index else we check left < right then increase from left else decrease from right
            
            let sum = nums[left] + nums[right]

            if sum == target {
                return [left,right]
            }
            
            //MARK: - No match then condition to move either left or right based on sum
            if sum < target {
                left += 1
            }
            else {
                right -= 1
            }
             
        }
        
        return []
    }
}


final class TwoSumBruteForce {
    
    func solve(nums: [Int], target: Int) -> [Int] {
        
        for i in 0..<nums.count {
            
            for j in i + 1..<nums.count {
                
                if nums[i] + nums[j] == target {
                    
                    return [i, j]
                    
                }
                
            }
            
        }
        
        return []
    }
    
}

//======================================================
// MARK: - Optimal Solution
//======================================================

final class TwoSumOptimal {
    
    func solve(nums: [Int], target: Int) -> [Int] {
        
        // number : index
        var map: [Int: Int] = [:]
        
        for (index, value) in nums.enumerated() {
            
            let needed = target - value
            
            if let previousIndex = map[needed] {
                
                return [previousIndex, index]
                
            }
            
            map[value] = index
            
        }
        
        return []
        
    }
    
}

//======================================================
// MARK: - Dry Run Printer
//======================================================

final class TwoSumDryRun {
    
    func explain(nums: [Int], target: Int) {
        
        var map: [Int:Int] = [:]
        
        print("Target =", target)
        print("------------------------------------")
        
        for (index, value) in nums.enumerated() {
            
            let needed = target - value
            
            print("""
            Current Number : \(value)
            Need           : \(needed)
            Dictionary     : \(map)
            """)
            
            if let previous = map[needed] {
                
                print("------------------------------------")
                print("FOUND")
                print("Answer = [\(previous), \(index)]")
                print("------------------------------------")
                return
                
            }
            
            map[value] = index
            
            print("Store \(value) at index \(index)")
            print("------------------------------------")
            
        }
        
        print("No Solution")
        
    }
    
}

//======================================================
// MARK: - Test Runner
//======================================================

final class TwoSumTester {
    
    func run() {
        
        let brute = TwoSumBruteForce()
        
        let optimal = TwoSumOptimal()
        
        let dryRun = TwoSumDryRun()
        
        //------------------------------------------------
        
        let nums1 = [2,7,11,15]
        let target1 = 9
        
        print("========== TEST 1 ==========")
        
        print(brute.solve(nums: nums1,
                          target: target1))
        
        print(optimal.solve(nums: nums1,
                            target: target1))
        
        dryRun.explain(nums: nums1,
                       target: target1)
        
        //------------------------------------------------
        
        let nums2 = [3,2,4]
        let target2 = 6
        
        print("\n========== TEST 2 ==========")
        
        print(brute.solve(nums: nums2,
                          target: target2))
        
        print(optimal.solve(nums: nums2,
                            target: target2))
        
        //------------------------------------------------
        
        let nums3 = [3,3]
        let target3 = 6
        
        print("\n========== TEST 3 ==========")
        
        print(brute.solve(nums: nums3,
                          target: target3))
        
        print(optimal.solve(nums: nums3,
                            target: target3))
        
        //------------------------------------------------
        
        let nums4 = [1,5,8,9]
        let target4 = 100
        
        print("\n========== TEST 4 ==========")
        
        print(brute.solve(nums: nums4,
                          target: target4))
        
        print(optimal.solve(nums: nums4,
                            target: target4))
        
    }
    
}


