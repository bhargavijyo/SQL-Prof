def remove_duplicates(input_string):
    """
    Remove all duplicates from a string and return the unique string using a loop.
    """
    result = ""
    for char in input_string:
        if char not in result:
            result += char
    return result

# Test cases
print(remove_duplicates("hello"))        # helo
print(remove_duplicates("programming"))  # progamin
print(remove_duplicates("aabbcc"))       # abc
print(remove_duplicates("unique"))       # uniqu