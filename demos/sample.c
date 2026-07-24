/* Fixture for the code-folding demo (fold.tape).
   A few brace-scoped blocks the editor can fold and unfold. */

#include <stdio.h>
#include <stdlib.h>

struct point
{
    int x;
    int y;
};

static int
clamp (int v, int lo, int hi)
{
    if (v < lo)
    {
        return lo;
    }
    if (v > hi)
    {
        return hi;
    }
    return v;
}

static long
sum_range (int from, int to)
{
    long total = 0;

    for (int i = from; i <= to; i++)
    {
        total += i;
    }

    return total;
}

int
main (void)
{
    struct point p = { .x = 3, .y = 9 };

    p.x = clamp (p.x, 0, 5);
    p.y = clamp (p.y, 0, 5);

    printf ("point = (%d, %d)\n", p.x, p.y);
    printf ("sum   = %ld\n", sum_range (1, 100));

    return 0;
}
