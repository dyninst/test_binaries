# Generate a static program whose GOT is larger than 64 KiB, so that ld splits it
# into several TOC groups. Built with -mcmodel=small, every global access is a
# 16-bit TOC-relative load, which forces the split.
import sys
N = int(sys.argv[1]) if len(sys.argv) > 1 else 6000
for part in (0, 1):
    with open(f"part{part}.c", "w") as f:
        for i in range(N):
            f.write(f"int g{part}_{i};\n")
        f.write(f"long sum{part}(void) {{\n  long s = 0;\n")
        for i in range(N):
            f.write(f"  s += (long)&g{part}_{i};\n")
        f.write("  return s;\n}\n")
