/* <zonai/vec.h>: small 3D math for mods, header only (doubles; the same in scripts as game.vec). The game's
   directions: yaw about +y from +z, pitch up from the horizon; x = cos(pitch) sin(yaw), y = sin(pitch),
   z = cos(pitch) cos(yaw). */
#pragma once
#include <math.h>
#include <stdint.h>

typedef struct {
    double x, y, z;
} ZNVec3; /* the same memory as double[3] */

static inline double zn_clamp(double v, double lo, double hi) {
    if (v < lo) {
        return lo;
    }
    return v > hi ? hi : v;
}

static inline ZNVec3 zn_v3(double x, double y, double z) {
    return (ZNVec3){x, y, z};
}

static inline ZNVec3 zn_v3_add(ZNVec3 a, ZNVec3 b) {
    return (ZNVec3){a.x + b.x, a.y + b.y, a.z + b.z};
}

static inline ZNVec3 zn_v3_sub(ZNVec3 a, ZNVec3 b) {
    return (ZNVec3){a.x - b.x, a.y - b.y, a.z - b.z};
}

static inline ZNVec3 zn_v3_scale(ZNVec3 a, double s) {
    return (ZNVec3){a.x * s, a.y * s, a.z * s};
}

static inline double zn_v3_dot(ZNVec3 a, ZNVec3 b) {
    return (a.x * b.x) + (a.y * b.y) + (a.z * b.z);
}

static inline ZNVec3 zn_v3_cross(ZNVec3 a, ZNVec3 b) {
    return (ZNVec3){(a.y * b.z) - (a.z * b.y), (a.z * b.x) - (a.x * b.z), (a.x * b.y) - (a.y * b.x)};
}

static inline double zn_v3_len(ZNVec3 a) {
    return sqrt(zn_v3_dot(a, a));
}

/* a's direction, length 1 (0 stays 0) */
static inline ZNVec3 zn_v3_norm(ZNVec3 a) {
    const double n = zn_v3_len(a);
    return n > 0 ? zn_v3_scale(a, 1 / n) : a;
}

/* from a toward b: t 0 is a, 1 is b */
static inline ZNVec3 zn_v3_lerp(ZNVec3 a, ZNVec3 b, double t) {
    return zn_v3_add(a, zn_v3_scale(zn_v3_sub(b, a), t));
}

/* the direction of a yaw and a pitch (radians) */
static inline ZNVec3 zn_dir(double yaw, double pitch) {
    const double cp = cos(pitch);
    return (ZNVec3){cp * sin(yaw), sin(pitch), cp * cos(yaw)};
}

/* a direction's yaw and pitch (radians) */
static inline void zn_yaw_pitch(ZNVec3 dir, double *yaw, double *pitch) {
    const ZNVec3 d = zn_v3_norm(dir);
    *yaw = atan2(d.x, d.z);
    *pitch = asin(zn_clamp(d.y, -1, 1));
}

/* how far toward a target to move in dt seconds at rate (per second): frame-rate free easing */
static inline double zn_ease(double dt, double rate) {
    return 1 - exp(-dt * rate);
}

/* the seconds since *last_ns (0 the first time), most at most; *last_ns becomes now */
static inline double zn_dt(uint64_t *last_ns, uint64_t now_ns, double most) {
    const double dt = *last_ns && now_ns > *last_ns ? (double)(now_ns - *last_ns) / 1e9 : 0;
    *last_ns = now_ns;
    return dt > most ? most : dt;
}

/* a stick's axis with its dead zone taken out: 0 inside it, then 0..1 on from its edge (sign kept) */
static inline double zn_axis(double v, double deadzone) {
    const double a = fabs(v);
    if (a <= deadzone || deadzone >= 1) {
        return 0;
    }
    return copysign((a - deadzone) / (1 - deadzone), v);
}
