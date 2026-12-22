/* For parseAPI's non_recursive_parse test, which parses nonrec_caller without
 * following its call and expects nonrec_callee not to be parsed. The program
 * is only parsed, never run. */
volatile int sink;

__attribute__((noinline)) int nonrec_callee(int x) {
  sink = x;
  return sink * 3;
}

__attribute__((noinline)) int nonrec_caller(int x) { return nonrec_callee(x) + 1; }

int main(void) { return nonrec_caller(sink); }
