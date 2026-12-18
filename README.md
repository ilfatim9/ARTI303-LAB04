# ARTI 303 — Lab 04, Task 1

```text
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
```

# ARTI 303 — Lab 04, Task 2

## Queries and answers

1. **Show the names of all females**
   ```prolog
   ?- female(X).
   ```
   **Answer:** `X = sara; X = nora.`

2. **Check whether there is any male**
   ```prolog
   ?- male(_).
   ```
   **Answer:** `true.`

3. **Show the grandparent of Faisal**
   ```prolog
   ?- parent(X, Y), parent(Y, faisal).
   ```
   **Answer:** `X = ali, Y = muhammad.`

4. **Show all daughters of Ahmad**
   ```prolog
   ?- parent(ahmad, X), female(X).
   ```
   **Answer:** `X = sara; X = nora.`

5. **Check whether Ahmad and Muhammad have a common parent**
   ```prolog
   ?- parent(P, ahmad), parent(P, muhammad).
   ```
   **Answer:** `P = ali.` Yes, they have a common parent.
