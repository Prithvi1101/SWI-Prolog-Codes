male(john).
male(alex).
male(mick).
female(amanda).
female(sue).

female(mary).
female(bob).
female(sara).
male(joanne).
female(suzan).

parent(john,alex).
parent(mary,alex).
parent(alex,amanda).
parent(sue,amanda).
parent(alex,mick).
parent(sue,mick).

parent(john, bob).
parent(mary, bob).
parent(bob, sara).
parent(bob, suzan).
parent(joanne,sara).
parent(joanne,suzan).

sibling(Y,Z):-parent(X,Y),parent(X,Z),\+(Z=Y).
father(X,Y):-parent(X,Y) ,male(X).
mother(X,Y):-parent(X,Y), female(X).
grandparent(X,Z):-parent(X,Y),parent(Y,Z). %z er gp X
grandchild(X,Y) :- parent(X, Z), parent(Z,Y).
grandmother(X,Y):-parent(X,Z),parent(Z,Y),female(X).

uncle(X,Y):-parent(Z,Y),sibling(X,Z),male(X).
aunt(X,Y):-parent(Z,Y), sibling(X,Z), female(X).
cousin(X,Y):-parent(PX,X),parent(PY,Y),sibling(PX,PY),\+(X=Y).
grandfather(X,Y):-parent(X,Z),parent(Z,Y),male(X).
ancestor(X,Y):-parent(X,Y).
ancestor(X,Y):-parent(X,Z),parent(Z,Y).

