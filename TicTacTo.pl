free(X):- X \== x, X \==o.

not(X) :- X,!,1=2.
not(_).

possibleMoves([],[]).
possibleMoves([H|T],[H|R]):- free(H), possibleMoves(T,R).
possibleMoves([H|T],R):-not(free(H)), possibleMoves(T,R).

winX([x,x,x|_]).
winX([_,_,_,x,x,x|_]).
winX([_,_,_,_,_,_,x,x,x]).
winX([x,_,_,x,_,_,x,_,_]).
winX([_,x,_,_,x,_,_,x,_]).
winX([_,_,x,_,_,x,_,_,x]).
winX([x,_,_,_,x,_,_,_,x]).
winX([_,_,x,_,x,_,x,_,_]).

winY([o,o,o|_]).
winY([_,_,_,o,o,o|_]).
winY([_,_,_,_,_,_,o,o,o]).
winY([o,_,_,o,_,_,o,_,_]).
winY([_,o,_,_,o,_,_,o,_]).
winY([_,_,o,_,_,o,_,_,o]).
winY([o,_,_,_,o,_,_,_,o]).
winY([_,_,o,_,o,_,o,_,_]).

len([_|T],N):- len(T,N1), N is N1 + 1.
len([],0).

doMoveX([_|P],M,[x|P]) :- M = 1.
doMoveX([H|P],M,[H|NP]) :- M =\= 1, NM is M-1, doMoveX(P,NM,NP).

doMoveY([_|P],M,[o|P]) :- M = 1.
doMoveY([H|P],M,[H|NP]) :- M =\= 1, NM is M-1, doMoveY(P,NM,NP).

takeMax([H|T],H):-  takeMax(T,X), H >= X.
takeMax([H|T],X):-  takeMax(T,X), H < X.
takeMax([H | []],H).

takeMin([H|T],H):-  takeMin(T,X), X >= H.
takeMin([H|T],X):-  takeMin(T,X), X < H.
takeMin([H | []],H).

scoreMovesX(_,[],[]).
scoreMovesX(P,[M|_],[1]) :-doMoveX(P,M,NP), winX(NP), !.
scoreMovesX(P,[M|TM],[S|TS]):- doMoveX(P,M,NP), possibleMoves(NP, YM), len(YM,YL), YL > 0, !,scoreMovesY(NP, YM, YS), takeMin(YS,S), scoreMovesX(P,TM,TS).
scoreMovesX(P,[M|TM],[0|TS]):- doMoveX(P,M,NP), possibleMoves(NP, YM), len(YM,YL), YL = 0, scoreMovesX(P,TM,TS).

scoreMovesY(_,[],[]).
scoreMovesY(P,[M|_],[-1]) :-doMoveY(P,M,NP), winY(NP), !.
scoreMovesY(P,[M|TM],[S|TS]):- doMoveY(P,M,NP), possibleMoves(NP, XM), len(XM,XL), XL > 0, !, scoreMovesX(NP, XM, XS), takeMax(XS,S), scoreMovesY(P,TM,TS).
scoreMovesY(P,[M|TM],[0|TS]):- doMoveY(P,M,NP), possibleMoves(NP, XM), len(XM,XL), XL = 0, scoreMovesY(P,TM,TS).

playMoveX(P,M) :- possibleMoves(P,XM), len(XM,XL), XL > 0, scoreMovesX(P,XM,S),takeMove(XM,S,M).

takeMove(XM,S,M) :-takeMove(XM,S,M,_).
takeMove([M|_],[1|_],M,1) :- !.
takeMove([M|MT],[0|ST],M,0):- takeMove(MT,ST,_,-1), !.
takeMove([_|MT],[_|ST],M,TS):- takeMove(MT,ST,M,TS).
takeMove([M | []],[S | _],M,S).
