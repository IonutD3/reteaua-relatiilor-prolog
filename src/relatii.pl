
:- module(relatii, [
    casatorit1/2,
    vecin1/2,
    vecin_prin_familie/2,
    vecin2/2,
    vecin_indirect/2,
    traseu_social/3,
    conectat/2
]).

:- use_module(baza_cunostinte).

% ==========================================
% RELATII RECIPROCE
% ==========================================

casatorit1(X, Y) :-
    casatorit(X, Y).

casatorit1(X, Y) :-
    casatorit(Y, X).

vecin1(X, Y) :-
    vecin(X, Y).

vecin1(X, Y) :-
    vecin(Y, X).

% ==========================================
% VECINATATE PRIN FAMILIE
% ==========================================

vecin_prin_familie(X, Y) :-
    casatorit1(X, A),
    vecin1(A, Y),
    X \= Y.

% Vecinatatea poate fi directa sau prin familie.

vecin2(X, Y) :-
    vecin1(X, Y).

vecin2(X, Y) :-
    vecin_prin_familie(X, Y).

vecin2(X, Y) :-
    vecin_prin_familie(Y, X).

% ==========================================
% PARCURGEREA GRAFULUI DE VECINATATE
% ==========================================

% Cazul de baza: exista o legatura directa.

drum_vecini(X, Y, _, [X, Y]) :-
    vecin1(X, Y).

% Caz recursiv: cautam urmatorul vecin,
% fara sa revenim la o persoana deja vizitata.

drum_vecini(X, Y, Vizitate, [X | Traseu]) :-
    vecin1(X, Z),
    \+ memberchk(Z, Vizitate),
    drum_vecini(Z, Y, [Z | Vizitate], Traseu).

% Doua persoane sunt vecine indirect daca
% exista un traseu de minimum doua legaturi.

vecin_indirect(X, Y) :-
    X \= Y,
    drum_vecini(X, Y, [X], Traseu),
    length(Traseu, N),
    N >= 3,
    \+ vecin1(X, Y).

% ==========================================
% TRASEU SOCIAL
% ==========================================

% Traseul social ia in considerare si
% vecinatatea obtinuta prin intermediul familiei.

drum_social(X, Y, _, [X, Y]) :-
    vecin2(X, Y).

drum_social(X, Y, Vizitate, [X | Traseu]) :-
    vecin2(X, Z),
    \+ memberchk(Z, Vizitate),
    drum_social(Z, Y, [Z | Vizitate], Traseu).

traseu_social(X, Y, Traseu) :-
    X \= Y,
    drum_social(X, Y, [X], Traseu).

% ==========================================
% CONEXIUNI SOCIALE
% ==========================================

conectat(X, Y) :-
    traseu_social(X, Y, _).
