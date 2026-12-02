#include <stdio.h>
#include <string.h>
#include <qdos.h>
#include <sys/socket.h>
#include "qsockets.h"
#include <errno.h>


int inet_aton(const char *cp, struct in_addr *inp)
{
    REGS_t in,out;
    int res;
    int ch;
    int u = -1;
    
    if((ch = io_open("sck_", 0)) > 0)
    {
        in.D0 = IP_INET_ATON;
        in.D3 = -1;
        in.A0 = (addreg_t)ch;
        in.A1 = (addreg_t)cp;
        in.A2 = (addreg_t)inp;            
        if((res = neterrno(in.A0, qdos3(&in, &out))) == 0)
        {
            u = out.D1;
        }
        io_close(ch);
    }
    else
    {
        errno = EINVAL;
    }
    return u;
}
