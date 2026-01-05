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

