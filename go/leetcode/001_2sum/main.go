package main

func twoSum(nums []int, target int) []int {
	mp := make(map[int]int)
	//边遍历边存入，可以解决重复问题，方案唯一可以使用，方案不唯一的时候不能使用
	for i := 0; i < len(nums); i++ {
		v, ok := mp[target-nums[i]]
		if ok {
			return []int{v, i}
		} else {
			mp[nums[i]] = i
		}
	}
	return []int{0, 0}

}
