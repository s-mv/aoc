#include <iostream>

using lli = long long int;

int main() {
  int dial = 50;
  int count = 0;

  std::string s;
  while (std::cin >> s) {
    if (s.empty())
      break;

    int move = std::stoi(s.substr(1));
    if (move == 0)
      continue;

    std::cout << "before:" << dial;
    std::cout << "\tmove:" << (s.at(0) == 'R' ? '+' : '-') << move;

    if (s.at(0) == 'R') {
      if (dial != 0)
        count += (dial + move) / 100;
      dial += move;
    } else {
      if (dial - move < 0 && dial != 0)
        count += (move - dial) / 100 + 1;
      dial -= move;
    }

    if (dial == 0)
      count++;

    std::cout << "\t\tpre:" << dial;
    dial = (dial % 100 + 100) % 100;
    std::cout << "\t\tpost:" << dial;
    std::cout << "\tcount:" << count << "\n";
  }

  std::cout << count;

  return 0;
}

