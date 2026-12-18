?- task1.

1. ?- house = house.
true.

2. ?- house = abc.
false.

3. ?- edge(a,b) = edge(C,b).
C = a.

4. ?- edge(a,d) = edge(C,B).
C = a, B = d.

5. ?- edge(C,B) = edge(a,d).
C = a, B = d.

6. ?- edge(A,f(g,h)) = edge(a,B).
A = a, B = f(g,h).

7. ?- edge(A,A) = edge(b,c).
false.

8. ?- edge(A,A) = edge(b,b).
A = b.

9. ?- A = B, B = f.
A = f, B = f.

10. ?- A = B, B = f, A = e.
false.

true.
