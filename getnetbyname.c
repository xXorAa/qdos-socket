#include <stdio.h>
#include <string.h>
#include <qdos.h>
#include <sys/socket.h>
#include "qsockets.h"
#include <errno.h>


struct netent   *getnetbyname(const char *name)
{
    static char h[DBUFSIZE];
    struct netent *ptr;
    REGS_t in,out;
    int res;
    int ch;

    if((ch = io_open("sck_", 0)) > 0)
    {
        in.D0 = IP_GETNETBYNAME;
        in.A0 = (addreg_t)ch;
        in.A1 = (addreg_t)name;
        in.A2 = (addreg_t)h;    
        res = neterrno(in.A0, qdos3(&in, &out));
        ptr = (res < 0) ? NULL : (struct netent *)h;
        io_close(ch);
    }
    else
    {
        ptr = NULL;
        errno = EINVAL;
    }

    return ptr;
}
