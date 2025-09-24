# File Structure:
## README.md (Information to Run)
## devlog.md (Devlog)
## find_exit.pl (Main Source File)
## example.pl, test.pl (Provided Helper Files)

# How to Run:
## 1. [find_exit, example]. OR [find_exit, test].
## 2. Unbound: basic_map(M) OR gen_map(4, 10, 10, M), display_map(M), find_exit(M, A). 
## 3. Bound: basic_map(M) OR gen_map(4, 10, 10, M), display_map(M), find_exit(M, [down, left, down]).

# How to quit:
## Ctrl + D (^D) Halts

# Display Issues:
## Maze is displayed fine on Ubuntu, not Windows (Font Issue)
## With large numbers of moves (generate), it's truncated like this "[(directions) | ...]," which seems like normal behavior.