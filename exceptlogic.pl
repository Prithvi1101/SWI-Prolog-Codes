has_petal(X):-flower(X).
flower(X):-category1(X).
flower(X):-category2(X).
category1(rose).
category2(sunflower).
fragrant(X):-has_petal(X),\+category2(X).
