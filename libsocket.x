#
.text
.even

.globl LIBSOCKET_VER

LIBSOCKET_VER:
	dc.b    VERSION
	ds.w	0
	dc.l	_recv
	dc.l	_send
	dc.l	_fcntl_socket
	end
