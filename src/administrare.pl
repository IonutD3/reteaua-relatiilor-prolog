
:- module(administrare, [
    adauga_persoana/1,
    adauga_vecinatate/2,
    adauga_casatorie/2,
    adauga_hobby/2,
    adauga_profesie/2
]).

:- use_module(baza_cunostinte).

% ==========================================
% ADAUGARE PERSOANA
% ==========================================

adauga_persoana(X) :-
    atom(X),
    \+ persoana(X),
    assertz(persoana(X)).

% ==========================================
% ADAUGARE VECINATATE
% ==========================================

adauga_vecinatate(X, Y) :-
    persoana(X),
    persoana(Y),
    X \= Y,
    \+ vecin1(X, Y),
    assertz(vecin(X, Y)).

% ==========================================
% ADAUGARE CASATORIE
% ==========================================

adauga_casatorie(X, Y) :-
    persoana(X),
    persoana(Y),
    X \= Y,
    \+ casatorit1(X, Y),
    assertz(casatorit(X, Y)).

% ==========================================
% ADAUGARE HOBBY
% ==========================================

adauga_hobby(X, Hobby) :-
    persoana(X),
    atom(Hobby),
    \+ hobby(X, Hobby),
    assertz(hobby(X, Hobby)).

% ==========================================
% ADAUGARE PROFESIE
% ==========================================

adauga_profesie(X, Profesie) :-
    persoana(X),
    atom(Profesie),
    \+ profesie(X, Profesie),
    assertz(profesie(X, Profesie)).
