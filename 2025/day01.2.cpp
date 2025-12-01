#include <iostream>
#include <string>

// this is what I call the loser way
// because I am using a while loop for counting
int main() {
  int dial = 50;
  int count = 0;

  std::string s;
  while (std::cin >> s) {
    if (s.empty())
      break;

    int move = std::stoi(s.substr(1));
    int delta = (s.at(0) == 'R' ? 1 : -1);

    bool startZero = (dial == 0);
    bool scrolled = false;

    dial += delta * move;

    if (dial == 100)
      dial = 0;

    while (dial > 99) {
      dial -= 100;
      count++;
      scrolled = true;
    }

    while (dial < 0) {
      dial += 100;
      if (!startZero)
        count++;
      else {
        startZero = false;
        scrolled = true;
      }
    }

    if (dial == 0 && !scrolled)
      count++;
  }

  std::cout << count;
  return 0;
}

