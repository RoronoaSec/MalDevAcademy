import sys
import os
import struct
from binascii import hexlify

CHUNK_SIZE = 16

if __name__ == "__main__":
    assert len(sys.argv) == 3
    src = sys.argv[1]
    dst = sys.argv[2]

    with open(src, "rb") as h_bin:
        with open(dst, "wt") as h_char_array:
            total_bytes = os.path.getsize(src)
            h_char_array.write(f"unsigned char bin[{total_bytes}] = " + "{")

            raw_bytes = h_bin.read(CHUNK_SIZE)

            while len(raw_bytes) > 0:
                for b in raw_bytes:
                    h_char_array.write(str(b) + ",")

                h_char_array.write("\n")

                raw_bytes = h_bin.read(CHUNK_SIZE)
                if len(raw_bytes) == 0:
                    h_char_array.seek(h_char_array.tell() - 1)
                    h_char_array.write("};\n")
                    break
