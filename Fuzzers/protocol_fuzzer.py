import random
import json

def prefix_calculator(expression):
    stack = []
    ops = {'+', '-', '*', '/'}
    
    for token in reversed(expression.split()):
        if token not in ops:
            try:
                stack.append(float(token))
            except ValueError:
                raise ValueError(f"Invalid number: {token}")
    
        else:
            if(len(stack) < 2):
                raise IndexError(f"Not enough operands: {stack}")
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
        raise Exception(f"Not enough operators: {stack}")
    return stack.pop()

def json_handler(json_input):
        try:
            data = json.loads(json_input)
            expression = data.get("expression")
            if not expression:
                return json.dumps({"error": "Missing expression key-value pair in JSON input"})
            result = prefix_calculator(expression)
            return json.dumps({"result": result})
        except json.JSONDecodeError:
            return json.dumps({"error": "Invalid JSON format"})
        except ZeroDivisionError as e:
            return json.dumps({"error": str(e)})
        except IndexError as e:
            return json.dumps({"error": str(e)})
        except ValueError as e:
            return json.dumps({"error": str(e)})
        except Exception as e:
            return json.dumps({"error": str(e)})

def json_num():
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

def json_invalid():
    invalid_vals = [
        None, 
        False,  
        True,  
        "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ"[random.randint(0, 51)],  
        random.choice([' ', '\n', '\t', '\r']),  
    ]
    return random.choice(invalid_vals)


def json_expression(depth):
    operators = ['+', '-', '*', '/']
    if depth == 0:
        if random.random() < 0.25:
            return json_invalid()
        else:
            return json_num()
    else:
        operator = random.choice(operators)
        left = json_expression(depth - 1)
        right = json_expression(depth - 1)
        return f"{operator} {left} {right}"

def protocol_fuzzer():
    for i in range(10):
        expression = json_expression(random.randint(1, 3))
        if random.random() < 0.25:
            json_input = json.dumps({expression: "expression"})
        else:
            json_input = json.dumps({"expression": expression})
        print("JSON Input:", json_input)
        
        json_output = json_handler(json_input)
        print("JSON Output:", json_output)

protocol_fuzzer()