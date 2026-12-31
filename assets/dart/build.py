# SPDX-License-Identifier: MIT
# Original Wildlife Companion dart. Local +Y towards tip. Units in metres.
from pathlib import Path
from math import sin,cos,pi,sqrt
root=Path(__file__).parent
colors={'silver':(201,193,177),'rim':(247,237,212),'shade':(86,75,68),'ruby':(162,9,25),'scarlet':(232,27,34),'vermilion':(255,73,53),'wine':(91,5,16)}
obj=['mtllib wildlife_dart.mtl','o WildlifeDart']
n=0
def ring(y,r,k,x=0,z=0):
 global n
 ids=[]
 for i in range(k):
  a=i*2*pi/k
  obj.append(f'v {x+r*cos(a):.7f} {y:.7f} {z+r*sin(a):.7f}')
  n+=1;ids.append(n)
 return ids
def strip(a,b,mat):
 obj.append('usemtl '+mat)
 for i in range(len(a)):
  j=(i+1)%len(a)
  obj.append(f'f {a[i]} {b[i]} {b[j]} {a[j]}')
last=None
for y,r,c in [(-.128,.0001,'shade'),(-.126,.010,'shade'),(-.118,.012,'ruby'),(-.116,.016,'shade'),(-.112,.017,'rim'),(-.108,.016,'silver'),(-.051,.016,'silver'),(-.049,.017,'rim'),(-.045,.017,'silver'),(-.043,.014,'shade'),(-.043,.004,'shade'),(-.039,.003,'rim'),(-.012,.0017,'silver'),(0,.0001,'rim')]:
 row=ring(y,r,24)
 if last:strip(last,row,c)
 last=row
for i in range(168):
 a=i*2.39996323
 q=sqrt(((i*37)%101+1)/102)
 length=.077-.033*q*q+.006*sin(13*i)
 prev=None
 for u,r in [(0,.0013),(.55,.0017),(1,.00008)]:
  rad=q*(.008+.05*u**1.4)
  row=ring(-.12-length*u,r,4,cos(a)*rad,sin(a)*rad)
  if prev:strip(prev,row,['ruby','scarlet','wine','scarlet','vermilion'][i%5])
  prev=row
(root/'wildlife_dart.obj').write_text('\n'.join(obj)+'\n')
(root/'wildlife_dart.mtl').write_text(''.join('newmtl '+m+'\nKd '+' '.join(str(round(v/255,4)) for v in rgb)+'\n'+('Ks .8 .8 .8\nNs 150\n' if m in ('silver','rim','shade') else 'Ks .09 .03 .03\nNs 10\n') for m,rgb in colors.items()))
print(n,'vertices')
