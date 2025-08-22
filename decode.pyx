import os

cdef class decode_message:
    cdef str message
    def __init__(self, message):
        self.message = message
    

    def ascii_to_original(self):
        cdef list decoded = self.message.split()
        cdef list final = []

        for encoded in decoded:
            final.append(chr(int(encoded)))
        
        return ''.join(final)
        

    def bin_to_original(self):
        cdef list decoded = self.message.split()
        cdef list final = []

        for encoded in decoded:
            final.append(chr(int(encoded, 2)))
        
        return ''.join(final)


# ========== Decode file ============
cdef class decode_file:
    cdef str filepath
    def __init__(self, filepath):
        self.filepath = filepath
    
    
    def decode_ascii(self):
        if not os.path.exists(self.filepath):
            raise FileNotFoundError(f"there is no such file with the name {self.filepath}")

        cdef str filecontent = ''
        with open(self.filepath, 'r') as readfile:
            filecontent = readfile.read().strip()
        
        if ' ' in filecontent:
            asci_representation = filecontent.split()
        else:
            asci_representation = [filecontent[i:i+8] for i in range(0, len(filecontent), 8)]
        
        cdef to_original = [chr(int(code)) for code in asci_representation]
        with open(f'original_{self.filepath}.txt', 'w') as file:
            file.write(''.join(to_original))


    
    def decode_bin(self):
        if not os.path.exists(self.filepath):
            raise FileNotFoundError(f"there is no such file with the name {self.filepath}")

        cdef str filecontent = ''
        with open(self.filepath, 'r') as readfile:
            filecontent = readfile.read().strip()
        
        if ' ' in filecontent:
            binaries = filecontent.split()
        else:
            binaries = [filecontent[i:i+8] for i in range(0, len(filecontent), 8)]

        cdef list to_original = [chr(int(b, 2)) for b in binaries]
        with open(f'original_{self.filepath}.txt', 'w') as file:
            file.write(''.join(to_original))
