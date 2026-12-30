package main

import "fmt"

func maxArea(height []int) int {
	L, R := 0, len(height)-1
	ans := (R - L) * min(height[L], height[R])
	for L < R {
		if height[L] < height[R] {
			L++
		} else {
			R--
		}
		ans = max(ans, (R-L)*min(height[L], height[R]))
	}
	return ans
}

func main() {
	fmt.Println("ready")
}
