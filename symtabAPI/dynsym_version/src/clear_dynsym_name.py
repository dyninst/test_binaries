#!/usr/bin/env python3
"""Clear the name of one dynamic symbol in a 64-bit little-endian ELF file.

Usage: clear_dynsym_name.py <file> <symbol>

Sets st_name of every .dynsym entry called <symbol> to 0, the empty string, in
place.  Used to give libirelative.so an unnamed dynamic symbol, which current
GNU ld does not emit on its own; older linkers put section symbols there.
"""
import struct
import sys


def main(path, name):
    with open(path, 'rb') as f:
        data = bytearray(f.read())
    if data[:4] != b'\x7fELF' or data[4] != 2 or data[5] != 1:
        sys.exit('not a 64-bit little-endian ELF file')
    shoff, = struct.unpack_from('<Q', data, 0x28)
    shentsize, shnum = struct.unpack_from('<HH', data, 0x3a)
    sections = [struct.unpack_from('<IIQQQQIIQQ', data, shoff + i * shentsize)
                for i in range(shnum)]
    cleared = 0
    for sh in sections:
        if sh[1] != 11:  # SHT_DYNSYM
            continue
        strtab = sections[sh[6]]
        for off in range(sh[4] + 24, sh[4] + sh[5], 24):  # skip entry 0
            st_name, = struct.unpack_from('<I', data, off)
            start = strtab[4] + st_name
            end = data.index(b'\0', start)
            if data[start:end].decode() == name:
                struct.pack_into('<I', data, off, 0)
                cleared += 1
    if cleared == 0:
        sys.exit('no dynamic symbol called ' + name)
    with open(path, 'wb') as f:
        f.write(data)


if __name__ == '__main__':
    if len(sys.argv) != 3:
        sys.exit(__doc__)
    main(sys.argv[1], sys.argv[2])
