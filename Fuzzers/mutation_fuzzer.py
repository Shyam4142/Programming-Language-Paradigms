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

def mutation_fuzzer():
    ops = ['+', '-', '*', '/']
    nums = [str(random.randint(-100, 100)) for i in range(10)]
    exps = ["+ 1 2", "- 30 40", "/ 100 0", "* -3.5 -4.5"]

    for exp in exps:
        try:
            print("\n" + f"Base Expression: {exp} => Result: {prefix_calculator(exp)}")
        except (ZeroDivisionError) as e:
                print("\n" + f"Base Expression: {exp} => Error: {str(e)}")
        for i in range(5):
            mutated_exp = list(exp.split())
            mutation_type = random.choice(['add', 'remove', 'modify'])

            if mutation_type == 'add':
                add_choice = random.choice(['number', 'operator', 'space'])
                if add_choice == 'number':
                    mutated_exp.insert(random.randint(0, len(mutated_exp)), random.choice(nums))
                elif add_choice == 'operator':
                    mutated_exp.insert(random.randint(0, len(mutated_exp)), random.choice(ops))
                elif add_choice == 'space':
                    mutated_exp.insert(random.randint(0, len(mutated_exp)), " ")

            elif mutation_type == 'remove':
                mutated_exp.pop(random.randint(0, len(mutated_exp) - 1))

            elif mutation_type == 'modify':
                mutation_idx = random.randint(0, len(mutated_exp) - 1)
                if mutated_exp[mutation_idx].isdigit():
                    mutated_exp[mutation_idx] = random.choice(nums)
                elif mutated_exp[mutation_idx] in ops:
                    mutated_exp[mutation_idx] = random.choice(ops)
                elif mutated_exp[mutation_idx] == ' ':
                    mutated_exp[mutation_idx] = random.choice(['+', '-', '*', '/'])

            mutated_exp = " ".join(mutated_exp)
            try:
                result = prefix_calculator(mutated_exp)
                print(f"Mutated Expression {i + 1}: {mutated_exp}, Type: {mutation_type} => Result: {result}")
            except (IndexError, ZeroDivisionError, Exception) as e:
                print(f"Mutated Expression {i + 1}: {mutated_exp}, Type: {mutation_type} => Error: {str(e)}")

mutation_fuzzer()