
.PHONY: all

all: README.md

README.md: guessinggame.sh makefile
	@printf "# Guessing Game\n\nGenerated on: %s\n\nLines of code in guessinggame.sh: %s\n" "$$(date '+%Y-%m-%d %H:%M:%S')" "$$(wc -l < guessinggame.sh)" > README.md
