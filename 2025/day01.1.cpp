#include <iostream>

using lli = long long int;

int main() {
  int dial = 50;
  int count = 0;

  do {
    std::string s;
    std::cin >> s;

    if (s.empty())
      break;

    int move = std::stoi(s.substr(1));

    if (s.at(0) == 'R')
      dial += move;
    else
      dial -= move;

    dial = (dial % 100 + 100) % 100;

    if (dial == 0)
      count++;
  } while (true);

  std::cout << count;

  return 0;
}

