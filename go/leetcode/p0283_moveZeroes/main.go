package main

import "fmt"

func moveZeroes_violate(nums []int) {
	for i := 0; i < len(nums); i++ {
		for j := 0; j < len(nums)-i-1; j++ {
			if nums[j] != 0 {
				continue
			}
			temp := nums[j]
			nums[j] = nums[j+1]
			nums[j+1] = temp
		}
	}
}

func moveZeroes(nums []int) {
	slow, fast := 0, 0
	for ; fast < len(nums); fast++ {
		if nums[fast] != 0 {
			temp := nums[fast]
			nums[fast] = nums[slow]
			nums[slow] = temp
			slow++
		}
	}
}

func main() {
	fmt.Println("ready")
}
