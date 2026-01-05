% Facts
parent(paul, petunia).
parent(paul, lili).
parent(helen, petunia).
parent(helen, lili).
parent(petunia, dudley).
parent(vernon, dudley).
parent(albert, james).
parent(ruth, james).
parent(james, harry).
parent(lily, harry).

% Rules
father(Father, Child) :-
    parent(Father, Child),
    male(Father).

mother(Mother, Child) :-
    parent(Mother, Child),
    female(Mother).

husband(Husband, Wife) :-
    father(Husband, Child),
    mother(Wife, Child).

wife(Wife, Husband) :-
    mother(Wife, Child),
    father(Husband, Child).

brother(Sibling1, Sibling2) :-
    parent(Parent, Sibling1),
    parent(Parent, Sibling2),
    male(Sibling1),
    Sibling1 \= Sibling2.

sister(Sibling1, Sibling2) :-
    parent(Parent, Sibling1),
    parent(Parent, Sibling2),
    female(Sibling1),
    Sibling1 \= Sibling2.

grandparent(Grandparent, Grandchild) :-
    parent(Grandparent, Parent),
    parent(Parent, Grandchild).



These rules and facts can then be queried to find specific relationships. For example:
•	father(paul, petunia). will return true.
•	brother(petunia, lili). will return false.
•	grandparent(paul, harry). will return true.
•	husband(paul, helen). will return true.
•	wife(helen, paul). will return true.
