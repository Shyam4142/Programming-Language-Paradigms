% Shyam Venkatesan
% Maze Exit Finder

% find_exit (+Maze, +Moves) for bound moves
find_exit(Maze, Moves) :- 
    % Checks unbound then cuts so other definition is not called
    nonvar(Moves), !,
    % Finds the starting cell, completes moves
    find_start(Maze, Start),
    complete_move(Maze, Start, Moves, End),
    % Checks if the end cell is an exit
    is_exit(Maze, End).

% find_exit (+Maze, -Moves) for unbound moves
find_exit(Maze, Moves) :-
    find_start(Maze, Start),
    % Searches through the maze and builds up a Moves path list
    search(Maze, Start, [], Moves).

% Search Base Case 
search(Maze, Cell, Visit, []) :-
    % Negation as Failure if all cells have been visited
    \+ member(Cell, Visit),
    is_exit(Maze, Cell).

% Search Recursive Case
search(Maze, Cell, Visit, [Dir | Rest]) :-
    % Uses BFS backtracking
    direction(Dir),
    % Moves in a direction and finds the Next cell 
    move(Maze, Cell, Dir, Next),
    % If the Next cell is not visited, search from it
    \+ member(Next, Visit),
    search(Maze, Next, [Cell | Visit], Rest).

% Directions for building the path
direction(up).
direction(down).
direction(left).
direction(right).

% Finds starting cell of maze and then cuts
% Cells are represented as cell(R, C) structures
find_start(Maze, cell(R, C)) :-
    nth0(R, Maze, Row),
    nth0(C, Row, s), !.

% Shifts for moving in the maze with coordinate changes
shift(up, -1, 0).
shift(down, 1, 0). 
shift(left, 0, -1).
shift(right, 0, 1).

% Validates the index of the maze (_ should be a valid cell)
valid_idx(List, Idx) :- nth0(Idx, List, _).

% Fetches the cell type from the maze
fetch_cell(Maze, cell(R, C), Type) :-
    % Validates the row and column indices
    valid_idx(Maze, R),
    nth0(R, Maze, Row),
    valid_idx(Row, C),
    nth0(C, Row, Type).

% Validates the cell type (f for free, e for exit)
valid_cell(Maze, cell(R, C)) :-
    fetch_cell(Maze, cell(R, C), Type),
    (Type = f ; Type = e).

% Moves in the maze between cells
move(Maze, cell(R, C), Move, cell(R2, C2)) :-
    % Fetches shift values depending on the Move direction
    shift(Move, RVal, CVal),
    % Calculated and vakudates new coordinates
    R2 is R + RVal,
    C2 is C + CVal,
    valid_cell(Maze, cell(R2, C2)).

% Base case with no moves left
complete_move(_, Cell, [], Cell).
% Recursive case to move through the maze
complete_move(Maze, Cell, [Move | Rest], End) :-
    % Moves the coordinate then calls itself 
    move(Maze, Cell, Move, Next),
    complete_move(Maze, Next, Rest, End).

% Checks if the cell is an exit and then cuts
is_exit(Maze, cell(R, C)) :-
    fetch_cell(Maze, cell(R, C), e), !.