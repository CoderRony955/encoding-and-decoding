# Encode/Decode Utility

This module provides utilities for encoding and decoding messages and files.

- **Message Encoding/Decoding:**
  - Convert strings to their ASCII or binary representations.
  - Decode strings from ASCII or binary back to their original form.
  - Encode strings using a random substitution cipher.
- **File Encoding/Decoding:**
  - Encode the entire content of a file into ASCII or binary and save it to a new file.
  - Decode files containing ASCII or binary data back to their original content.




### Encoding and Decoding Strings

You can encode and decode strings directly.

```python
from encode import *
from decode import *

# Encode a message
original_message = encode_message("Hello World")


# To ASCII
print(f"ASCII Encoded: {original_message.to_ascii()}")

# To Binary
print(f"Binary Encoded: {original_message.to_binary()}")

# To Random Aplha e.g. 'what' -> 't w z u' with decoding key 
print(f"Binary Encoded: {original_message.to_random_alpha()}")

# Decode a message
decoder_ascii = decode_message('87 104 97 116 32 105 115 32 117 112 63')
print(f"ASCII Decoded: {decoder_ascii.ascii_to_original()}")

decoder_binary = decode_message('01101000 01101001 0010000')
print(f"Binary Decoded: {decoder_binary.bin_to_original()}")
```

### Encoding and Decoding Files

**1. Pick a file to encode:**
For example, create a file named `my_message.txt` with some content.

**2. Encode the file:**
```python
from encode import *

# Encode my_message.txt to ASCII
file_encoder = file_encode('my_message.txt')
file_encoder.encode_to_ascii() 
# This will create a new file: ascii_encoded_my_message.txt.txt

# Encode my_message.txt to Binary
file_encoder.encode_to_bin()
# This will create a new file: binary_encoded_my_message.txt.txt
```

**3. Decode the file:**
```python
from decode import *

# Decode the ASCII encoded file
file_decoder_ascii = decode_file('ascii_encoded_my_message.txt.txt')
file_decoder_ascii.decode_ascii()
# This will create a new file: original_ascii_encoded_my_message.txt.txt.txt

# Decode the Binary encoded file
file_decoder_bin = decode_file('binary_encoded_my_message.txt.txt')
file_decoder_bin.decode_bin()
# This will create a new file: original_binary_encoded_my_message.txt.txt.txt
```

## How It Works

The core logic is written in Cython (`.pyx` files) for improved performance, especially with file I/O and string manipulations. The `setup.py` script compiles these files into native Python extensions, which can then be imported and used like regular Python modules.
