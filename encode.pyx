import string
import random
import os

cdef class encode_message:
    cdef str data 
    def __init__(self, data):
        self.data = data


    def to_ascii(self):
        cdef list encoded = []
        for char in self.data:
            encoded.append(str(ord(char)))

        cdef list final = [i for i in encoded]
        return ' '.join(final)
    

    def to_binary(self):
        cdef list binary = []

        for char in self.data:
            if char.isdigit():
                binary_of_int = bin(int(char))[2:]
                binary.append(binary_of_int)
            else:
                binary.append(str(format(ord(char), 'b')))
        
        cdef list final = [i for i in binary]
        return ' '.join(final)


    def to_random_alpha(self, getkey = False):
        """
        This method encodes message into random alphabets we can also say that (random substitution cipher).\n
        e.g. alphabets = ['q', 'm', 'a', 'z', 'f', 'c', 'y', 'x', 'g', 'o', 'h', 'w', 't', 'u', 'n', 'd', 's', 'b', 'i', 'v', 'k', 'e', 'j', 'p', 'r', 'l']\n
        message = 'what'\n

        then it converts message 'what' -> 't w z u'\n
        Explanation: 'w' matches at index 11 → replaced with 't' (next in shuffled list).
        - 'h' matches at index 10 → replaced with 'w' 
        - 'a' matches at index 2 → replaced with 'z' 
        - 't' matches at index 12 → replaced with 'u'

        alphabets[i + 1] 

        """
        cdef list alphabets = list(string.ascii_lowercase)
        random.shuffle(alphabets)

        cdef list encoded = []

        for char in range(len(self.data)):
            for alphabet in range(len(alphabets) - 1):
                if self.data[char] == alphabets[alphabet]:
                    encoded.append(alphabets[alphabet + 1])
            
            if len(encoded) == len(self.data):
                break

        cdef list final = [i for i in encoded]

        if getkey == True:
            return {
                'key': alphabets,
                'before': self.data,
                'encoded': ' '.join(final)
            }

        return {
            'before': self.data,
            'encoded': ' '.join(final)
        }
    

# ======== Encode file content =========
cdef class encode_file:
    cdef str filepath

    def __init__(self, filepath):
        self.filepath = filepath
    

    def encode_to_ascii(self):
        if not os.path.exists(self.filepath):
            raise FileNotFoundError(f"there is no such file with the name {self.filepath}")

        cdef str filecontent = ''
        with open(self.filepath, 'r') as readfile:
            filecontent = readfile.read()
            
        ascii_codes = [str(ord(char)) for char in filecontent]
        with open(f'ascii_encoded_{self.filepath}.txt', 'w') as file:
            file.write(' '.join(ascii_codes))
    

    def encode_to_bin(self):
        if not os.path.exists(self.filepath):
            raise FileNotFoundError(f"there is no such file with the name {self.filepath}")
        
        cdef str filecontent = ''
        with open(self.filepath, 'r') as readfile:
            filecontent = readfile.read()
        
        binary_codes = []
        for content in filecontent:
            if content.isdigit():
                binary_of_int = bin(int(content))[2:]
                binary_codes.append(binary_of_int)
            else:
                binary_codes.append(str(format(ord(content), 'b')))
        
        with open(f'binary_encoded_{self.filepath}.txt', 'w') as file:
            file.write(' '.join(binary_codes))
        
    


        

            

        
        