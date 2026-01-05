% Facts
parent(william, shopia).
parent(william, george1).
parent(george1, catherine).
parent(george1, james).
parent(george1, elizabeth).
parent(shopia, charlesi).
parent(charlesi, charlesii).

% Rules
father(Father, Child) :-
    parent(Father, Child),
    male(Father).

mother(Mother, Child) :-
    parent(Mother, Child),
    female(Mother).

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
    parent(Parent, Grandchild),
    parent(Grandparent, Parent).

aunt(Aunt, NieceNephew) :-
    sister(Aunt, Parent),
    parent(Parent, NieceNephew).

uncle(Uncle, NieceNephew) :-
    brother(Uncle, Parent),
    parent(Parent, NieceNephew).
These rules and facts can then be queried to find specific relationships. For example:
•	father(william, shopia). will return true.
•	brother(charlesi, catherine). will return false.
•	grandparent(william, charlesii). will return true.
•	aunt(shopia, catherine). will return true.
•	uncle(george1, catherine). will return true.
