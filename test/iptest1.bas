100 tig$ ="tcp_192.168.1.3:13"
110 ch = FOP_IN(tig$)
120 IF (ch > 0) THEN
130  INPUT #ch,a$
140  PRINT "Tigger : ";a$(1 TO LEN(a$)-1)
150  CLOSE #ch
160 END IF
170 tig$ ="tcp_192.168.1.3:echo"
180 ch = FOP_IN(tig$)
190 IF (ch > 0) THEN
200  PRINT #ch,"FoobarBaz .................................plugh"
210  INPUT #ch,b$
220  PRINT "Tigger : ";b$
230  CLOSE #ch
240 END IF
