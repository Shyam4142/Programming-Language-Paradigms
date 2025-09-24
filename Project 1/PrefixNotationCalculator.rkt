#lang racket
; Shyam Venkatesan
; Prefix Notation Calculator

; Code from e-learning to detect interactive vs batch processing
(define interactive?
   (let [(args (current-command-line-arguments))]
     (cond
       [(= (vector-length args) 0) #t]
       [(string=? (vector-ref args 0) "-b") #f]
       [(string=? (vector-ref args 0) "--batch") #f]
       [else #t])))

; Function that tokenizes the input string into a list of valid constructs
; Removes empty spaces and joins 1+ digit numbers/history references together
(define (tokenize input history)
  (define (helper chars tokens current)
    (cond
      [(empty? chars)
       (if (string=? current "")
           (tokens)
           (cons current tokens))]
      [(char-whitespace? (first chars))
       (if (string=? current "")
           (helper (rest chars) tokens "")
           (helper (rest chars) (cons current tokens) ""))]
     
      [(char-numeric? (first chars))
       (helper (rest chars) tokens
               (string-append current (string (first chars))))]

      [(char=? (first chars) #\$)
       (if (char-numeric? (first (rest chars)))
           (if (string=? current "")
               (helper (rest chars) tokens "$")
               (helper (rest chars) (cons current tokens) "$"))
           (error "Error: History value is invalid!"))]
      [else
       (if (string=? current "")
           (helper (rest chars) (cons (string (first chars)) tokens) "")
           (helper (rest chars) (cons (string (first chars)) (cons current tokens)) ""))]))
  (define tokens (helper (string->list input) '() ""))
  (calculate tokens history))

; Negate is a unary operator that subtracts operand from 0
(define (negate operand)
  (- 0 operand))

; Add/multiply binary operators for operands 1 and 2
(define (add operand1 operand2)
  (+ operand1 operand2))

(define (multiply operand1 operand2)
  (* operand1 operand2))

; Divide is a binary operand that divides operand 1 by 2
; Throws an error if second operand (divisor) is 0
(define (divide operand1 operand2)
  (if (= operand2 0)
      (error "Error: Divide by zero!")
      (/ operand1 operand2)))

; Helper function to check if a string can be turned into a number
(define (string-numeric? str)
  (and (not (empty? str))
       (number? (string->number str))))

; Helper function to take a history index and access its numerical value
(define (query token history)
  (let ((index (string->number (substring token 1 (string-length token)))))
    ; Throws an error if index is negative
    (if (<= index 0)
        (error "Error: Invalid history index!")
        (if (> index (length history))
              (error "Error: Invalid Index!")
              ; Reference of index - 1 holds the value
              (list-ref history (- index 1))))))

; Push and Pop from stack (Throws error if popping from empty stack)
(define (push value stack) (cons value stack))
(define (pop stack) (if (empty? stack) (error "Error: Pop from Empty Stack!") (values (first stack) (rest stack)))) 

; Main logic processed in calculate 
(define (calculate tokens history)
  ; Process sub-function uses a stack
  (define (process tokens stack)
    (cond
      ; When the tokens list is empty, answer is printed
      [(empty? tokens)
       (if (= (length stack) 1)
           (let* ((result (first stack))
                  (id  (+ 1 (length history)))
                  (float_result (real->double-flonum result)))
           (display (string-append (number->string id) ": "))
           (display float_result)
           (newline)
             ; Updates the history list with new answer
           (let ((history_update (reverse (cons float_result (reverse history)))))
             ; Throws an error if stack length > 1 (too many operands)
             (prompt history_update)))
       (error "Error: Too many operands!"))]

      ; When +, /, * binary operators are encountered, the two top elements of stack
      ; are popped and the operation is applied to them, and rest of the elements are processed
      ; Throws error if < 2 stack elements because not enough operands for operation
      [(string=? (first tokens) "+")
       (if (< (length stack) 2) (error "Error: Not enough operands!")
           (let-values ([(operand2 stack1) (pop stack)])
             (let-values ([(operand1 stack2) (pop stack1)])
               (process (rest tokens) (push (add operand1 operand2) stack2)))))]


      [(string=? (first tokens) "/")
       (if (< (length stack) 2) (error "Error: Not enough operands!")
           (let-values ([(operand2 stack1) (pop stack)])
             (let-values ([(operand1 stack2) (pop stack1)])
               (process (rest tokens) (push (divide operand2 operand1) stack2)))))]


      [(string=? (first tokens) "*")
       (if (< (length stack) 2) (error "Error: Not enough operands!")
           (let-values ([(operand2 stack1) (pop stack)])
             (let-values ([(operand1 stack2) (pop stack1)])
               (process (rest tokens) (push (multiply operand1 operand2) stack2)))))]
      
      ; Same process for unary - operator, except error is thrown when < 1 operand
      [(string=? (first tokens) "-")
       (if (< (length stack) 1) (error "Error: Not enough operands!")
           (let-values ([(operand stack1) (pop stack)])
             (process (rest tokens) (push (negate operand) stack1))))]
      
      ; If the token is numerical, it is pushed to the stack
      [(string-numeric? (first tokens))
       (process (rest tokens) (push (string->number (first tokens)) stack))]
      
      ; If the token is history index, it is pushed to the stack
      [(string=? (substring (first tokens) 0 1) "$")
       (process (rest tokens) (push (query (first tokens) history) stack))]
      
      ; Otherwise, the token is invalid and an error is thrown
      [else (error "Error: Invalid Token!")]))

  ; Subfunction called with an empty stack
  (process tokens '()))

; Prompt selects between an interactive and batch prompt
; Passes history so that is it maintained between operations
(define (prompt history)
  (if interactive?
      {prompt_interactive history}
      (prompt_batch history)))

; Prompt_interactive is verbose with print statements
(define (prompt_interactive history)
        (display "Enter prefix expression (or enter quit): ")
        (define input (read-line (current-input-port) 'any))
        (cond
          ; Empty input throws an error
          [(string=? input "")
           (error "Error: Empty Input!")]
          [(string=? input "quit")
           (display "Quitting...")]
          [else
           (tokenize input history)]))

; Prompt_batch is same as the interactive one but not verbose
 (define (prompt_batch history)
        (define input (read-line (current-input-port) 'any))
        (cond
          [(string=? input "")
           (error "Error: Empty Input!")]
          [(string=? input "quit")]
          [else
           (tokenize input history)]))

; Program starts by calling prompt with an empty history list
(prompt '())