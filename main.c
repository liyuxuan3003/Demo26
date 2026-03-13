#include <stdio.h>
#include "Vec3.h"

int main()
{
    double k = 42.0;
    Vec3 u = {1.0, 1.0, 1.0};
    Vec3 v = {2.0, 4.0, 8.0};
    Vec3 sum = Vec3Add(&u, &v);
    Vec3 mul = Vec3Mul(k, &sum);
    printf("Result = (%lf, %lf, %lf)\n", mul.x, mul.y, mul.z);
    printf("Hello World!\n");
    return 0;
}
