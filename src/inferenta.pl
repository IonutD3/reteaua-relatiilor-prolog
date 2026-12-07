
:- module(inferenta, [
    sentimental/1,
    interes_comun/3,
    compatibil/2,
    interes_romantic/2,
    explicatie_conectare/3,
    explicatie_compatibilitate/3,
    explica_traseu/3
]).

:- use_module(baza_cunostinte).
:- use_module(relatii).

% ==========================================
% PERSONALITATE
% ==========================================

sentimental(X) :-
    meloman(X).

% ==========================================
% INTERESE COMUNE
% ==========================================

interes_comun(X, Y, Interes) :-
    hobby(X, Interes),
    hobby(Y, Interes),
    X \= Y.

% ==========================================
% COMPATIBILITATE
% ==========================================

% Prima regula: hobby comun.

compatibil(X, Y) :-
    interes_comun(X, Y, _).

% A doua regula: persoana sentimentala
% si persoana cu profesia de actrita.

compatibil(X, Y) :-
    sentimental(X),
    profesie(Y, actrita).

compatibil(X, Y) :-
    profesie(X, actrita),
    sentimental(Y).

% ==========================================
% POTENTIAL ROMANTIC
% ==========================================

interes_romantic(X, Y) :-
    compatibil(X, Y),
    conectat(X, Y),
    X \= Y.

% ==========================================
% EXPLICAREA CONEXIUNILOR
% ==========================================

explicatie_conectare(X, Y, vecinatate_directa) :-
    vecin1(X, Y).

explicatie_conectare(X, Y, conexiune_familiala) :-
    vecin_prin_familie(X, Y).

explicatie_conectare(X, Y, conexiune_familiala) :-
    vecin_prin_familie(Y, X).

explicatie_conectare(X, Y, traseu_social(Traseu)) :-
    traseu_social(X, Y, Traseu),
    length(Traseu, N),
    N > 2.

% ==========================================
% EXPLICAREA COMPATIBILITATII
% ==========================================

explicatie_compatibilitate(X, Y, interes_comun(Hobby)) :-
    interes_comun(X, Y, Hobby).

explicatie_compatibilitate(X, Y, compatibilitate_personalitate_profesie) :-
    sentimental(X),
    profesie(Y, actrita).

explicatie_compatibilitate(X, Y, compatibilitate_personalitate_profesie) :-
    profesie(X, actrita),
    sentimental(Y).

% ==========================================
% EXPLICAREA TRASEULUI
% ==========================================

explica_traseu(X, Y, Traseu) :-
    traseu_social(X, Y, Traseu).
