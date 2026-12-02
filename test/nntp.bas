1000 dim art$(256,80)
1010 dim a$(1024)
1020 : 
1030 host$ ="tcp_trespassersw:119"
1040 ch = FOP_IN(host$)
1050 IF (ch > 0) THEN
1060  INPUT #ch,a$
1070  if '200' instr a$ = 1 then
1080   stripCR(a$)
1090   print #ch,"mode reader"&chr$(13)
1100   INPUT #ch,a$
1110   if '200' instr a$ = 1 then
1120    stripCR(a$)
1130    print #ch, "newnews maus.sys.ql.int 980507 000000"&chr$(13)
1140    n = get2dot(ch, "230", art$)
1150    for m = 0 to n-1 : grab_article ch, "220", art$(m)
1160   else
1170    stripCR(a$)
1180   end if
1190  else
1200   stripCR(a$)
1210  endif
1220 close #ch
1230 end if
1240 :
1250 def proc stripCR (a$)
1260   local n
1270   n = len(a$)
1280   if n > 1 and a$(n) = chr$(13) : a$ = a$(to n-1)
1290  print a$
1300 end def
1310 :
1320 def func get2dot(ch, start$, arry$)
1330 local mx,mz
1340 local b$(2048)
1350 mx = dimn(arry$)
1360 mz = 0
1370 rep getit
1380  input #ch, b$
1390  if start$ instr b$ = 1 then
1400   if mz = 0 then 
1410    next getit
1420     else
1430    print "Error"
1440    return -1
1450   endif
1460  endif 
1470  if b$ = '.'&chr$(13) : exit getit
1480  if mz < mx then
1490    arry$(mz) = b$
1500    mz = mz + 1
1510  end if
1520 end rep getit
1530 return mz
1540 end def
1550 :
1560 def proc grab_article(ch, start$, article$)
1570 local mz
1580 local b$(2048)
1590 :
1600 mz = 0
1610 print #ch,"article "&article$
1620 rep getart
1630  input #ch, b$
1640  if start$ instr b$ = 1 then
1650   if mz = 0 then 
1660    next getart
1670   else
1680    print "Got ";b$;" for ";article$
1690    return
1700   endif
1710  endif 
1720  mz = mz + 1
1730  if b$ = '.'&chr$(13) : exit getart
1740  stripCR b$
1750 end rep getart
1760  print
1770 end def
