#include <stdio.h>
#include <sys/time.h>
#include <qdos.h>

int main(void)
{
    struct timeval tv;
    time_t s,t;
    int n,i;
    fd_set rfds;
    
    tv.tv_sec = 10;
    tv.tv_usec = 700000;
    FD_ZERO(&rfds);
    
    s = time(NULL);
    FD_SET(0, &rfds);
    n = select(FD_SETSIZE, &rfds, NULL, NULL, &tv);
    t = time(NULL);
    printf("n = %d, at %d (%d, %d) \n", n, t-s, tv.tv_sec, tv.tv_usec);
    for(i = 0; i < 1; i++)
    {
        if(FD_ISSET(i, &rfds))
        {
            char c;
            printf("Set at %d\n", i);
            io_fbyte(getchid(i), -1, &c);
        }
    }
    

    return 0;
}

