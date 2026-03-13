#ifndef VEC_3H
#define VEC_3H

typedef struct
{
    double x;
    double y;
    double z;
} Vec3;

Vec3 Vec3Add(const Vec3* u, const Vec3* v);
Vec3 Vec3Mul(double k, const Vec3* u);

#endif
