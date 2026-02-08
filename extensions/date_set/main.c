#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#define IW          (7)
#define CW          (3)
#define OW          (21)
#define OH          (6)
#define MAX_CANVAS  (OW*OH)

extern int moffset(int, int, int);
extern int mlen(int, int);
extern int mk1cal(int, int, char*, int);


void
printcal(int a, char *canvas)
{
    int i, j;

    printf("\n");

    for(i=0;i<MAX_CANVAS*a;i++) {
        if(canvas[i]) {
            printf("%c", canvas[i]);
        }
        if(i%OW==OW-1) {
            printf("\n");
        }
    }
}

int
main(int argc, char *argv[])
{
    int y;
    int m;
    int y2;
    int m2;
    int a;

    if(argc==5) {
        y = atoi(argv[1]);
        m = atoi(argv[2]);
        y2 = atoi(argv[3]);
        m2 = atoi(argv[4]);
        a = (y2 - y) * 12 + m2 - m + 1;
    }
    else {
        printf("usage: %s y m              - one month\n",
            argv[0]);
        exit(9);
    }
    char canvas[MAX_CANVAS*a];

    memset(canvas, ' ', sizeof(canvas));
    mk1cal(y, m, canvas, a);
    printcal(a, canvas);
    exit(0);
}