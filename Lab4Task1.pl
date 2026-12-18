% Lab 4 - Task 1: Unification
%
% Load this file in SWI-Prolog, then enter:
% ?- task1.
%
% Each original query is listed below with its expected result.
% You can also enter the original queries individually at the ?- prompt.
% The queries are stored in separate clauses so their variables are independent.

:- meta_predicate show_result(+, +, 0, +).

% 1. ?- house = house.
% Result: true.
example(1) :- show_result(1, 'house = house', house = house, []).

% 2. ?- house = abc.
% Result: false. Different atoms cannot unify.
example(2) :- show_result(2, 'house = abc', house = abc, []).

% 3. ?- edge(a,b) = edge(C,b).
% Result: C = a.
example(3) :- show_result(3, 'edge(a,b) = edge(C,b)',
        edge(a,b) = edge(C,b), ['C'-C]).

% 4. ?- edge(a,d) = edge(C,B).
% Result: C = a, B = d.
example(4) :- show_result(4, 'edge(a,d) = edge(C,B)',
        edge(a,d) = edge(C,B), ['C'-C, 'B'-B]).

% 5. ?- edge(C,B) = edge(a,d).
% Result: C = a, B = d. Unification works in both directions.
example(5) :- show_result(5, 'edge(C,B) = edge(a,d)',
        edge(C,B) = edge(a,d), ['C'-C, 'B'-B]).

% 6. ?- edge(A,f(g,h)) = edge(a,B).
% Result: A = a, B = f(g,h).
example(6) :- show_result(6, 'edge(A,f(g,h)) = edge(a,B)',
        edge(A,f(g,h)) = edge(a,B), ['A'-A, 'B'-B]).

% 7. ?- edge(A,A) = edge(b,c).
% Result: false. A cannot be both b and c in the same query.
example(7) :- show_result(7, 'edge(A,A) = edge(b,c)',
        edge(A,A) = edge(b,c), ['A'-A]).

% 8. ?- edge(A,A) = edge(b,b).
% Result: A = b.
example(8) :- show_result(8, 'edge(A,A) = edge(b,b)',
        edge(A,A) = edge(b,b), ['A'-A]).

% 9. ?- A = B, B = f.
% Result: A = f, B = f.
% SWI-Prolog may display this equivalently as: A = B, B = f.
example(9) :- show_result(9, 'A = B, B = f',
        (A = B, B = f), ['A'-A, 'B'-B]).

% 10. ?- A = B, B = f, A = e.
% Result: false. After A and B become f, A cannot unify with e.
example(10) :- show_result(10, 'A = B, B = f, A = e',
        (A = B, B = f, A = e), ['A'-A, 'B'-B]).

% Run all ten queries and display their actual results.
task1 :-
    forall(between(1, 10, Number), example(Number)).

show_result(Number, Text, Goal, Bindings) :-
    format('~d. ?- ~a.~n', [Number, Text]),
    (   call(Goal)
    ->  (   Bindings = []
        ->  writeln('true.')
        ;   write_bindings(Bindings), writeln('.')
        )
    ;   writeln('false.')
    ),
    nl.

write_bindings([Name-Value]) :-
    format('~w = ~q', [Name, Value]).
write_bindings([Name-Value, Next | Rest]) :-
    format('~w = ~q, ', [Name, Value]),
    write_bindings([Next | Rest]).
