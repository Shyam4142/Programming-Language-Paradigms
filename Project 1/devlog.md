# Initial Commit: March 24, 5:41
I know that this is a Racket project that is supposed to be a prefix-notation evaluator.
There is a provided code excerpt for detecting batch processing (as opposed to interactive).
I believe the list->string and string->list functions will be useful in parsing the input.
Likewise, pattern matching will be necessary to identify and execute math operations.

# Session 1
## Start: March 24, 5:46
Since I already laid out what I know in the initial commit, I have nothing to add.
My implementation goal for this session is to create a function that parses the input string
into a usable list (likely using string-> list) that can be evaluated as a prefix expression.

## Update 1: March 24, 6:42
Realized some issues with my original understanding.
Whitespaces are allowed, so +23 is the same as +2 3, so I need to account for that by removing
the spaces in the tokenizer using char-whitspace. Also,  I realizes that a number can have
more than 1 digit, so I would need to recursively move through the list until a 
non-numerical value is encountered to know the end of a number. Now, my plan is to convert the
string->list value to a tokenized list. 

## Update 2: March 24, 7:46 
Completed the tokenizer and checked it with printing a few sample test cases.
I had struggled a bit in finding a logic error, where the digit string was allowing
operators to be appended, but I fixed it using some if statements in the else case.
Made use of the string-append built-in function to simplify some of the code.
Completed the 4 helper functions for operations: add, negate, divide, multiply.
Divide throws an error if the second operand is 0.

## Update 3: March 24, 9:00
While reading through the code, I caught a problem in the history ($) check
in the tokenizer. It wasn't checking whether the subsequent character was a digit.
Added an error if the next character is not a number. 

## End: March 24, 10:30
Completed the calculate function and history querying. Struggled with order of operations
for a while, until realizing that using a Stack of operands and evaluating in reverse order
would be the best option. Added functionality to convert history variables to numbers and 
conver numerical strings to numbers. Overall, I feel like I accomplished most of the program
functionality. Next session (probably Wednesday), I am planning on finishing the error readouts
and batch/interactive processing. 

# Session 2
## Start: March 27, 12:20
Since the last session, I have some ideas on how to implement the batch processing. I want to make an if-else statement in the prompt function that checks whether interactive? is true. After this, I want to review the code to add new errors and test various combinations. My goal is to complete all the programming logic this session and do documentation (comments) next session.

## Update 1: March 27, 2:01
I was struggling a lot with the batch processing feature. I realized the provided code was out of date and found the new snippet in e-learning. I was also having problems where the input in terminal was not working the same as in DrRacket. To fix this, I made it (read-line (current-input-port)) 'any)) after finding the solution online. This makes it sso that read-line changes the stream to support the current input port type. Now, I have implemented the batch and interactive functionality, batch provides not prompts but interactive does (all other things equal). I also added an exit case to end the calculation loop. Until the next update, I plan on doing test cases, adding errors, and comments.

## End:  March 27, 3:00 
I went through the code and changed 'exit' to 'quit' to match the informaton in eLearning. I also verified that I had all the right errors in the right format. The errors use the built in error message in Racket and the message is prefixed with "Error: ..." I have accomplished basically all I wanted to for this session (finishing errors, batch processing, quit). Next session, I will complete the project for turn-in by doing a few tests in the terminal, commenting my code, and writing the readme file.

# Session 3
## Start: March 28, 3:45
I haven't had any thoughts since the last session but
I'm planning on moving forward with completing the comments and the README.md file. 

## End: March 28, 4:03
I completed the comments and wrote the README.md file. Now, I am ready to zip the files and submit the project. 