//
//  ViewController.swift
//  CodingDSA
//
//  Created by MiteshKumar Patel on 13/07/26.
//

import UIKit

class ViewController: UIViewController {
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        let nums1 = [2,7,11,15]
        let target1 = 9
        
        let tester = TwoSumExample()
        
        print(tester.solveTwoSumUsingOptimal(nums: nums1, target: target1))
        
        let nums = [1,2,4,6,8,10,12]
        
        print(tester.twoSumSorted(nums, target: 14))
        
        //======================================================
        // MARK: - Main
        //======================================================
        
        let tester1 = ContainsDuplicateTester()
        tester1.run()
        
        //======================================================
        // MARK: - Main
        //======================================================
        
        let tester2 = ValidAnagramTester()
        tester2.run()
        
        
        //======================================================
        // MARK: - Main
        //======================================================
        
        let tester3 = ReverseStringTester()
        tester3.run()
        
        
        //======================================================
        // MARK: - Main
        //======================================================

        let tester5 = ValidPalindromeTester()
        tester5.run()
        
        let mytest = ValidAnagramTest()
      //  print(mytest.isAnagramValidOptimalSolution("anagram", "managra"))//true
      //  print(mytest.isAnagramValidOptimalSolution("rat", "car"))//false
      //  print(mytest.isAnagramValidOptimalSolution("apple", "papel"))//true
       // print(mytest.isAnagramValidOptimalSolution("hello", "world")) //false
        print(mytest.isAnagramValidOptimalSolution("aacc", "ccac")) //true
       
    }
    
    
}

