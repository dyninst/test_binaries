#include <hip/hip_runtime.h>

// tiny is a single s_endpgm, shorter than the long jump of a springboard.
// The compiler aligns the next kernel to 256 bytes and fills the gap after
// tiny with s_nop, which the springboard may use.
extern "C" __global__ void tiny() {}

extern "C" __global__ void fill(float *out) { out[threadIdx.x] = 1.0f; }
