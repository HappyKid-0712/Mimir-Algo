#include <bits/stdc++.h>
using namespace std;

class Solution
{
public:
    int maxArea(vector<int> &height)
    {
        int L = 0, R = height.size() - 1;
        int ans = 0;
        while (L < R)
        {
            ans = max(ans, (R - L) * min(height[L], height[R]));
            if (height[L] < height[R])
            {
                L++;
            }
            else
            {
                R--;
            }
        }
        return ans;
    }
};

int main()
{
    Solution sol;
    return 0;
}
