# Initial Commit: May 10, 8:50
I know this is a maze-solver project in Prolog. There is code provided to test moves and generate mazes. I think custom structures like cell(f, w, s, e) and row(cell(1), cell(2), ...) would be necessary structures to build the maze. Also, I will need to make rules for moving left, right, up or down and detecting an exit, start or wall being hit. Negation as failure/cut can be used to trim the solution space for faster processing.

# Session 1
## Start: May 10, 8:55
Since I already laid out what I know in the initial commit, I have nothing to add. My implementation goal for this session is to create the grid structures needed for the maze as well as tbe movement rules.

## Update 1: May 10, 9:58
Looking into the provided code, I noticed that cell types are represented as s, f, e, w. I represent cells as row-col coordinates with the cell type: cell(Row, Col). Since Row and Col are numbers, shift values can be made for up, left, right, down with -1, 0, or 1 unit change in vertical or horizontal directions. I also worked on some of the helper methods for the main find_exit rule, like complete_move and move. Now, I plan on checking valid index bounds and the end cell.

## Update 2: May 10, 11:22
After completing the last rules, I tested the find_exit rule against some of the mazes in example.pl. They worked when A (2nd variable) was bound. However, when unbound, there would be no result. This means I have to create a new instance of the find_exit rule for an unbound variable. The original rule will check nonvar(X) (bound) then cut to prevent backtracking to the other definition. The unbound rule will use BFS to get the shortest/most-efficient path to the end, which is what I will work on now.

## Update 3: May 11, 12:31
I created two BFS search rules. The base case uses negation as failure to check whether all cells have been visited. The recursive case moves in a random direction to the next un-visited cell (backtracking), while building up the Moves path list. One **problem** I encountered was when I used the gen_map(M) rule in conjunction with find_exit(M, A). The A list would be empty. I realized this had to be an issue with the search, so I debugged and found that adding the line "is_exit(Maze, Cell)" in the base case solved the issue. I tested the code with many example and it seemed to work fine, but there was a [(directions) | ...] output with some large mazes which is probably from a large output being shortened. I also commented the code and now plan to complete the README.md file. 

## End: May 11, 12:43
I completed the README.md and am now ready to zip the project files and turn them in.