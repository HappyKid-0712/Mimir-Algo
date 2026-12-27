package main

import (
	"fmt"
	"slices"
)

func groupAnagrams_old(strs []string) [][]string {
	var ans [][]string
	var mp = make(map[string]int)

	for i := 0; i < len(strs); i++ {
		b := []byte(strs[i])
		slices.Sort(b) // Sort the byte slice in place
		s := string(b) // Convert sorted bytes back to a string key
		v, ok := mp[s]
		if ok { // Key already exists in the map
			ans[v] = append(ans[v], strs[i]) // Reassign since append returns an updated slice header
		} else {
			mp[s] = len(ans)                     // Record the new group's index in ans
			ans = append(ans, []string{strs[i]}) // Append a new group for this anagram key
		}
	}

	return ans
}

func groupAnagrams(strs []string) [][]string {
	mp := make(map[string][]string)

	for _, v := range strs {
		b := []byte(v)
		slices.Sort(b)
		s := string(b)
		mp[s] = append(mp[s], v) // Group strings by their sorted key
	}

	// Collect all anagram groups into the result slice
	ans := make([][]string, 0, len(mp))

	for _, group := range mp {
		ans = append(ans, group)
	}

	return ans
}

func main() {
	fmt.Println()
}
