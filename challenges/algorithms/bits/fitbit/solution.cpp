#include <iostream>


int main()
{
	const unsigned MAX = 100000;
	unsigned count = 0;

	for (unsigned i = 0; i <= MAX; ++i)
	{
		for (unsigned j = i + 1; j <= MAX; ++j)
		{
			if ((i ^ j) == i + j)
			{
				// std::cout << i << " " << j << std::endl;
				++count;
			}
		}
	}

	std::cout << count << std::endl;
}
