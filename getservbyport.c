#include <stdio.h>
#include <string.h>
#include <qdos.h>
#include <sys/socket.h>
#include "qsockets.h"
#include <errno.h>

struct servent  *getservbyport(int port, const char *proto)
{
    static char h[DBUFSIZE];
    struct servent *ptr;
    REGS_t in,out;
    int res;
    int ch;

    if((ch = io_open("sck_", 0)) > 0)
    {
        in.D0 = IP_GETSERVBYPORT;
        in.D1 = port;
        in.D3 = -1;        
        in.A0 = (addreg_t)ch;
        in.A2 = (addreg_t)h;    
        in.A3 = (addreg_t)proto;
        res = neterrno(in.A0, qdos3(&in, &out));
        ptr = (res < 0) ? NULL : (struct servent *)h;
        io_close(ch);
    }
    else
    {
        errno = EINVAL;
        ptr = NULL;
    }
    return ptr;
}
