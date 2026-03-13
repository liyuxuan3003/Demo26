#include "Vec3.h"

Vec3 Vec3Add(const Vec3* u, const Vec3* v)
{
    Vec3 result = {(u->x + v->x), (u->y + v->y), (u->z + v->z)};
    return result;
}

Vec3 Vec3Mul(double k, const Vec3* u)
{
    Vec3 result = {(u->x * k), (u->y * k), (u->z * k)};
    return result;
}
