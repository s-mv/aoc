CXX = clang++
YEAR = 2025
DAY = 01
SET = 1

cpp: out/aoc$(YEAR).$(DAY).$(SET).out | out txt
	@out/aoc$(YEAR).$(DAY).$(SET).out < txt/$(YEAR).$(DAY).txt
	@echo ""

out/aoc$(YEAR).$(DAY).$(SET).out: $(YEAR)/day$(DAY).$(SET).cpp | out txt
	@$(CXX) $(YEAR)/day$(DAY).$(SET).cpp -o out/aoc$(YEAR).$(DAY).$(SET).out

txt:
	@mkdir -p txt

out:
	@mkdir -p out

js:
	@node run.js $(YEAR) $(DAY)

