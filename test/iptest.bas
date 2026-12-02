100 tig$ ="tcp_tigger:daytime"
110 ch = FOP_IN(tig$)
120 IF (ch > 0) THEN
130  INPUT #ch,a$
140  PRINT "Tigger : ";a$(1 TO LEN(a$)-1)
150  CLOSE #ch
160  ch = FOP_OVER("win2_tmp_qlip.dat")
170  PRINT #ch, "Tigger : ";a$(1 TO LEN(a$)-1)
180  CLOSE #ch
190 END IF
