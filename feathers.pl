has_feathers(X):-birds(X).
birds(penguins).
category1(penguins).
can_fly(X):-has_feathers(X),\+category1(X).

