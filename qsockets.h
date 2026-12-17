#ifndef QSOCKET_H
#include <qdos.h>
# define VERSION "1.05"
# define QSOCKET_H
# include "iptraps.h"
# define DBUFSIZE 1024 /* Size of static buffer for netdb functions */
#define CHECK_SOCKET(_s) {UFB_t * uptr;if((uptr=_Chkufb(_s))== NULL){errno=EBADF;return (-1);}if(uptr->ufbtyp!=D_SOCKET) {errno=ENOTSOCK;return -1;}}
extern int _socket_fd(int, const char *);
extern int neterrno(addreg_t, int);
#endif
