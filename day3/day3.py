from itertools import combinations

def is_same_pattern(iterable1, iterable2):
    size = min(len(iterable1), len(iterable2))
    for index in range (0, size):
        if not (iterable1[index] == iterable2[index] or iterable1[index] == '?' or iterable2[index] == '?'):
            return False
    return True

result = 0
with open("input.txt", "r", encoding="utf-8") as file:
  for row in file:
    row = row.rstrip("\n")
    for slices_size in range(1, len(row) + 1):
        valid = True
        slices = [row[i:i+slices_size] for i in range(0, len(row), slices_size)]
        for a , b in combinations(slices,2):
            if not is_same_pattern(a,b):
                valid = False
                break
        if valid:
            result = result + slices_size
            break
print(result)