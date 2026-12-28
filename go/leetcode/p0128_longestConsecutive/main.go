package main

import (
	"fmt"
)

func longestConsecutive(nums []int) int {
	numSet := make(map[int]bool)
	for _, num := range nums {
		numSet[num] = true
	}

	ans := 0
	for k, _ := range numSet {
		if numSet[k-1] {
			continue //must check the front value otherwise it will be o(n^2)
		}
		lenth := 1
		for numSet[k+1] {
			lenth++
			k++
		}
		ans = max(ans, lenth)
	}

	return ans
}

func main() {
	fmt.Println(longestConsecutive([]int{100, 4, 200, 1, 3, 2}))
}
