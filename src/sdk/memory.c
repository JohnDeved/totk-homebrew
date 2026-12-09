/* The natives on the game's memory (natives.def's mem area): reads through the host's fault-safe read (~1 us), writes
   through the host's write (the kernel's) into the game's own task, refused where the memory is not writable (main's
   code: patching code is the loader's). Little-endian: an n-byte number is a uint64_t's low n bytes. */
#include "sdk_int.h"

#include <mach/mach.h>
#include <mach/mach_vm.h>

static int read_number(uint64_t address, uint64_t *value, size_t n) {
    uint64_t v = 0;
    if (!zn_host->read(address, &v, n)) {
        return 0;
    }
    *value = v;
    return 1;
}

static int write_bytes(uint64_t address, const void *bytes, size_t n) {
    if (ZN_HAS(zn_host, write)) {
        return zn_host->write(address, bytes, n);
    }
    return mach_vm_write(mach_task_self(), address, (vm_offset_t)(uintptr_t)bytes, (mach_msg_type_number_t)n)
        == KERN_SUCCESS; /* a loader from before the host's write */
}

int sdk_mem_u8(uint64_t address, uint64_t *value) {
    return read_number(address, value, 1);
}

int sdk_mem_u16(uint64_t address, uint64_t *value) {
    return read_number(address, value, 2);
}

int sdk_mem_u32(uint64_t address, uint64_t *value) {
    return read_number(address, value, 4);
}

int sdk_mem_u64(uint64_t address, uint64_t *value) {
    return read_number(address, value, 8);
}

int sdk_mem_f32(uint64_t address, float *value) {
    return zn_host->read(address, value, sizeof *value);
}

int sdk_mem_f64(uint64_t address, double *value) {
    return zn_host->read(address, value, sizeof *value);
}

int sdk_mem_set_u8(uint64_t address, uint64_t value) {
    return write_bytes(address, &value, 1);
}

int sdk_mem_set_u16(uint64_t address, uint64_t value) {
    return write_bytes(address, &value, 2);
}

int sdk_mem_set_u32(uint64_t address, uint64_t value) {
    return write_bytes(address, &value, 4);
}

int sdk_mem_set_u64(uint64_t address, uint64_t value) {
    return write_bytes(address, &value, 8);
}

int sdk_mem_set_f32(uint64_t address, float value) {
    return write_bytes(address, &value, sizeof value);
}

int sdk_mem_set_f64(uint64_t address, double value) {
    return write_bytes(address, &value, sizeof value);
}
