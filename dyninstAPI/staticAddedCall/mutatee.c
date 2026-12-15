// The record and main of static_added_call, in a program with two TOC groups:
// record lives in part1's group, the second TOC.
#include <stdlib.h>
long sum0(void);
long sum1(void);
static volatile int seen = 0;
__attribute__((noinline, used)) void record(int ok) { seen = ok ? 1 : 2; }
int main(void) {
  char const *volatile keep = getenv("HOME");
  (void)keep;
  volatile long s = sum0() + sum1();
  (void)s;
  return seen == 1 ? 0 : 1;
}
