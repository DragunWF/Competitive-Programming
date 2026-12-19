# https://www.codewars.com/kata/564f3d49a06556d27c000077/train/python

def pattern(n: int) -> str:
    lines = []
    for i in range(n):
        current_num = i + 1
        row = [*(str(current_num % 10) * (n - i))]
        lines.append(" " * current_num + " ".join(row))
    return "\n".join(lines)
