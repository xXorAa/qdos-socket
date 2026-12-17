#include <stdio.h>
#include <string.h>
#include <qdos.h>
#include <sys/socket.h>
#include "qsockets.h"
#include <errno.h>


struct hostent  *gethostbyname(const char *name)
{
    static char h[DBUFSIZE];
    struct hostent *ptr = NULL;
    
    REGS_t in,out;
    int res;
    int ch;

    if((ch = io_open("sck_", 0)) > 0)
    {
        in.D0 = IP_GETHOSTBYNAME;
        in.D3 = -1;
        in.A0 = (addreg_t)ch;
        in.A1 = (addreg_t)name;
        in.A2 = (addreg_t)h;    
        res = neterrno(in.A0, qdos3(&in, &out));
        ptr = (res < 0) ? NULL : (struct hostent *)h;
        io_close(ch);
    }
    if(ptr == NULL) errno = EINVAL;
    return ptr;
}
