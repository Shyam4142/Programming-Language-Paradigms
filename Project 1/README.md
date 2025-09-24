# File Structure:
## README.md (Information about how to run)
## devlog.md (Devlog)
## PrefixNotationCalculator.bak (Backup file automatically created by DrRacket)
## PrefixNotationCalculator.rkt (Main source file)

# How to Run:
## Interactive: racket PrefixNotationCalculator.rkt
## Batch: racket PrefixNotationCalculator.rkt -b OR racket PrefixNotationCalculator.rkt --batch

# How to quit:
## Type in 'quit' exactly 

# Interactive vs Batch:
## Batch is not verbose so it only shows the computed answer or takes in input
## Interactive has a prompt and a verbose quit

# Valid characters:
## Included: empty space, /, -, +, *, $, quit, any decimal numbers
## Excluded: 1.0 (project documentation did not say non-decimal numbers had to be valid inputs)

# Error Considerations:
## Errors use the built-in error function from  Racket, so they cause the PrefixNotationCalculator to stop being executed, requiring a new Run
## Some of the errors include: too many operands, not enough operands, empty input, invalid token, divide by zero