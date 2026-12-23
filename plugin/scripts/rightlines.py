import sys,re
# prints "file:line" for every RIGHT-side line in the diff (commentable)
f=None
for l in sys.stdin:
    if l.startswith('+++ '): f=l[6:].strip(); continue
    m=re.match(r'@@ -\d+(?:,\d+)? \+(\d+)',l)
    if m: n=int(m.group(1)); continue
    if f is None or l.startswith(('diff ','index ','--- ','new file','deleted','similarity','rename','Binary')): continue
    if l.startswith('-'): continue
    if l.startswith(('+',' ')): print(f"{f}:{n}"); n+=1
