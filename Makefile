#
#  Makefile
# 
#  This file is part of the freely distributable socket c68 library
#  It may be distributed under the same terms as c68
# 
#  Author:
#     Jonathan Hudson     <jrhudson@bigfoot.com>
# 
#
# _close.o _read.o _write.o
# _close.c  _read.c _write.c

include /etc/ql.mak
 
OBJS = 	accept.o bind.o connect.o gethostbyaddr.o gethostbyname.o \
	gethostname.o getnetbyaddr.o getnetbyname.o getpeername.o \
	getprotobyname.o getprotobynumber.o getservbyname.o \
	getservbyport.o getsockname.o getsockopt.o inet_addr.o \
	inet_lnaof.o inet_makeaddr.o inet_netof.o inet_network.o \
	inet_ntoa.o listen.o recv.o recvfrom.o send.o \
	sendto.o setsockopt.o shutdown.o socket.o inet_aton.o \
	select.o ioctl.o sock_fcntl.o  miscdb.o \
        getdomainname.o libsocket.o ipstub.o

SRC = 	accept.c bind.c connect.c gethostbyaddr.c gethostbyname.c \
	gethostname.c getnetbyaddr.c getnetbyname.c getpeername.c \
	getprotobyname.c getprotobynumber.c getservbyname.c \
	getservbyport.c getsockname.c getsockopt.c inet_addr.c \
	inet_lnaof.c inet_makeaddr.c inet_netof.c inet_network.c \
	inet_ntoa.c listen.c recv.c recvfrom.c send.c \
	sendto.c setsockopt.c shutdown.c socket.c inet_aton.c \
	select.c ioctl.c sock_fcntl.c  miscdb.c \
	getdomainname.c  libsocket.s.in ipstub.m4


XTRA = iptraps.h qsockets.h Makefile include test README QLip.txt manpages.txt

CFLAGS = -O
AS68 ?= as68

LIBSOCKET = libsocket.a
VERS := $(shell perl -nae '/VERSION\s+\"(.*?)\"/ && print $$1,"\n";' qsockets.h)
LIBVERS := "BSD Socket Library $(VERS)"

$(LIBSOCKET): $(OBJS)
	slb -v -Lslb.tmp $(OBJS)
	tsort slb.tmp >slb.list
	slb -crv -mslb.list $(LIBSOCKET)
	rm -f slb.tmp slb.list

lib:	$(LIBSOCKET)

ipstub.s : ipstub.m4
	m4 ipstub.m4 >ipstub.s

ipstub.o : ipstub.s
	$(AS68) ipstub.s -o ipstub.o
	rm -f ipstub.s

libsocket.o :  libsocket.s.in
	sed -e 's/VERSION/$(LIBVERS)/' >libsocket.s libsocket.s.in
	$(AS68) libsocket.s -o libsocket.o
	mv $@ $@.x
	scom $@.x $@ $(LIBVERS)
	rm -f $@.x libsocket.s

man:	manpages.txt

manpages.txt:
	man 2 accept |col -b >manpages.txt
	man 2 bind |col -b >>manpages.txt
	man 2 connect |col -b >>manpages.txt
	man 2 fcntl |col -b >>manpages.txt
	man 2 gethostname |col -b >>manpages.txt
	man 2 getpeername |col -b >>manpages.txt
	man 2 getsockname |col -b >>manpages.txt
	man 2 ioctl |col -b >>manpages.txt
	man 2 listen |col -b >>manpages.txt
	man 2 recv |col -b >>manpages.txt
	man 2 send |col -b >>manpages.txt
	man 2 setsockopt |col -b >>manpages.txt
	man 2 shutdown |col -b >>manpages.txt
	man 2 socket |col -b >>manpages.txt
	man 3 gethostbyname |col -b >>manpages.txt
	man 3 getnetbyname |col -b >>manpages.txt
	man 3 getprotobyname |col -b >>manpages.txt
	man 3 getservbyname |col -b >>manpages.txt
	man 3 inet_ntoa |col -b >>manpages.txt

install: $(LIBSOCKET)
	cp $(LIBSOCKET) /usr/local/qdos/lib/

tc:
	cd test ; $(MAKE) tc

ts:
	cd test ; $(MAKE) ts

btest:
	cd test ; $(MAKE) btest

tcptest:
	cd test ; $(MAKE) tcptest

eg:	ts tc btest tcptest

clean:
	rm -f $(OBJS)  *~ *.zip
	cd test; $(MAKE) clean

realclean:
	rm -f $(LIBSOCKET)
	$(MAKE) clean

works:
	$(MAKE) realclean install
	cd test; $(MAKE)
	cd ftp; rm -f ftp *.o; $(MAKE)
	cd mail; $(MAKE) -f Makefile.ql clean qlmailer
	cd fetchpop1.9 ;  $(MAKE) clean fetchpop
	cd /tmp/lynx2-7-1 ; $(MAKE) clean qdos


dist: $(SRC) $(XTRA)
	cd test; $(MAKE) clean
	echo $(LIBVERS) | qlzip -9zr qlsocket.zip $(SRC) $(XTRA) $(LIBSOCKET) util/ 
	@ echo ""
	cp qlsocket.zip /home/jrh/Comms/WebPage/

bigdist: 
	$(MAKE) dist
	cd ftp; $(MAKE) dist
	cd mail; $(MAKE) -f Makefile.ql clean
	cd  fetchpop1.9 ;rm -f truncate ; $(MAKE) clean
	qlzip -9r QDOSemail.zip mail fetchpop1.9
	@ echo ""       
	cp QDOSemail.zip /home/jrh/Comms/WebPage/
	cd /tmp/lynx2-7-1 ; $(MAKE) clean ; qlzip -9r /tmp/qlynx271X * 

depend:	
	makedepend -Y -- $(CFLAGS) -- $(SRC) >/dev/null 2>&1

# DO NOT DELETE THIS LINE -- make  depend  depends  on it.

accept.o: qsockets.h
bind.o: qsockets.h
connect.o: qsockets.h
gethostbyaddr.o: qsockets.h
gethostbyname.o: qsockets.h
gethostname.o: qsockets.h
getnetbyaddr.o: qsockets.h
getnetbyname.o: qsockets.h
getpeername.o: qsockets.h
getprotobyname.o: qsockets.h
getprotobynumber.o: qsockets.h
getservbyname.o: qsockets.h
getservbyport.o: qsockets.h
getsockname.o: qsockets.h
getsockopt.o: qsockets.h
inet_addr.o: qsockets.h
inet_lnaof.o: qsockets.h
inet_makeaddr.o: qsockets.h
inet_netof.o: qsockets.h
inet_network.o: qsockets.h
inet_ntoa.o: qsockets.h
listen.o: qsockets.h
recv.o: qsockets.h
recvfrom.o: qsockets.h
send.o: qsockets.h
sendto.o: qsockets.h
setsockopt.o: qsockets.h
shutdown.o: qsockets.h
socket.o: qsockets.h
inet_aton.o: qsockets.h
select.o: qsockets.h
ioctl.o: qsockets.h
sock_fcntl.o: qsockets.h
miscdb.o: qsockets.h
getdomainname.o: qsockets.h
