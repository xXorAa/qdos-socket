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

include /etc/ql.mak

CFLAGS = -O -D__QDOS__
LDFLAGS = -v

LIBSOCKET = libsocket.a


all: btest tcptest tc ts qnntpt winnuke

btest: btest.o
	$(CC) $(LDFLAGS) -o $@ $< -lsocket
	qcp $@ /ql/exe/

tcptest: tcptest.o
	$(CC) $(LDFLAGS) -o $@ $< -lsocket
	qcp $@ /ql/exe/

tc:	tc.o
	$(CC) $(LDFLAGS) -o $@ $< -lsocket
	qcp $@ /ql/exe/

ts:	ts.o
	$(CC) $(LDFLAGS) -o $@ $< -lsocket
	qcp $@ /ql/exe/

qnntpt: qnntp.o
	$(CC) $(LDFLAGS) -o $@ $< -lsocket
	qcp $@ /ql/exe/


qnntp.o : nntp.c
	$(CC) $(CFLAGS) -c -o $@ $<


winnuke: winnuke.o
	$(CC) $(LDFLAGS) -o $@ $< -lsocket
	qcp $@ /ql/exe/

clean:	
	rm -f *.o tc ts tcptest btest qnntpt winnuke *~

