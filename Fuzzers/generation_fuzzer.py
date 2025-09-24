import random

def prefix_calculator(expression):
    stack = []
    ops = {'+', '-', '*', '/'}
    
    for token in reversed(expression.split()):
        if token not in ops:
            stack.append(float(token))
    
        else:
            if(len(stack) < 2):
                raise IndexError("Not enough operands: " + str(stack))
            op1 = stack.pop()
            op2 = stack.pop()
            if token == '+':
                stack.append(op1 + op2)
            elif token == '-':
                stack.append(op1 - op2)
            elif token == '*':
                stack.append(op1 * op2)
            elif token == '/':
                if op2 == 0:
                    raise ZeroDivisionError(f"Division by zero: {op1} / {op2}")
                stack.append(op1 / op2)
    if(len(stack) > 1):
        raise Exception("Not enough operators: " + str(stack))
    return stack.pop()

def generate_num():
    num = ""
    if random.random() < 0.25:  
        num = num + "-"
    length = random.randint(1, 3)  
    for i in range(length):
            num = num + str(random.randint(0, 9))  
    if random.random() < 0.5: 
        num = num + '.'
        length = random.randint(1, 3)  
        for i in range(length):
            num = num + str(random.randint(0, 9))  
    return num

def generate_exp(depth):
    if depth == 0:
        return generate_num()
    else:
        op = random.choice(['+', '-', '*', '/'])
        left = generate_exp(depth - 1)
        right = generate_exp(depth - 1)
        return f"{op} {left} {right}"
    
def generation_fuzzer():
    for i in range(10):
        exp = generate_exp(random.randint(1, 3))
        try:
            result = prefix_calculator(exp)
            print(f"Expression: {exp} => Result: {result}")
        except Exception as e:
            print(f"Expression: {exp} => Error: {e}")

generation_fuzzer()