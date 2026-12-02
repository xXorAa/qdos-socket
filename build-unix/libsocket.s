#
.text
.even

.globl LIBSOCKET_VER

LIBSOCKET_VER:
	dc.b    "BSD Socket Library 1.05"
	ds.w	0
	dc.l	_recv
	dc.l	_send
	dc.l	_fcntl_socket
	end
