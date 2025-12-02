def shuffle_string(s: str, indices: list[int]) -> str:
    """ Shuffle string according to indices.
    Example: s="art", indices=[1,0,2] -> "rat" """
    
    if len(s) != len(indices):
        raise ValueError("String and indices must be same length")
    
    result = [''] * len(s)  # Empty seats
    
    for i, character in enumerate(s):  # For each character
        result[indices[i]] = character  # Put in its new seat
    
    return ''.join(result)  # Join into word

# Test
if __name__ == "__main__":
    print(shuffle_string("art", [1, 0, 2]))  # "rat"