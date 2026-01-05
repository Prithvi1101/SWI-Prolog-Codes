male(chester).
male(irvin).
female(clarence).
male(mildred).
male(ken).
female(shirley).
male(ron).
female(sharon).
male(charlie).
female(mary).
female(nora).
female(elizabeth).

parent(ken,nora).
parent(ken,elizabeth).
parent(clarence, shirley).
parent(clarence, sharon).
parent(clarence, charlie).
parent(mildred, mary).
parent(chester, irvin).
parent(chester,clarence).
parent(chester,mildred).
parent(irvin, ken).
parent(irvin, ron).

sibling(Y,Z):-parent(X,Y),parent(X,Z),\+(Z=Y).
father(X,Y):-parent(X,Y) ,male(X).
mother(X,Y):-parent(X,Y), female(X).
grandparent(X,Z):-parent(X,Y),parent(Y,Z). %z er gp X
uncle(X,Y):-parent(Z,Y),sibling(X,Z),male(X).
aunt(X,Y):-parent(Z,Y), sibling(X,Z), female(X).
cousin(X,Y):-parent(PX,X),parent(PY,Y),sibling(PX,PY).
paternalgrandfather(X,Y):-father(X,Z),father(Z,Y).
greatgrandfather(X,Y):-grandparent(Z,Y), father(X,Z).
grandfather(X,Y):-parent(X,Z),parent(Z,Y),male(X).
ancestor(X,Y):-parent(X,Y).
ancestor(X,Y):-parent(X,Z),ancestor(Z,Y).
connected(X,Y):-
    ancestor(X,Y);
    ancestor(Y,X);
    (ancestor(A,X), ancestor(A,Y),\+(X=Y),\+sibling(X,Y), \+(ancestor(X,Y))).

ancestor_by_Grandfather_relation(X,Y):- grandfather(X,Y).

