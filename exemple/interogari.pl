
:- use_module('../src/baza_cunostinte').
:- use_module('../src/relatii').
:- use_module('../src/inferenta').
:- use_module('../src/administrare').

% ==========================================
% EXEMPLUL 1: AFISAREA VECINILOR
% ==========================================

% ?- vecin1(stefan, X).

% ==========================================
% EXEMPLUL 2: RELATII INDIRECTE
% ==========================================

% ?- vecin_indirect(stefan, maria).

% ==========================================
% EXEMPLUL 3: TRASEUL DINTRE DOUA PERSOANE
% ==========================================

% ?- traseu_social(stefan, maria, Traseu).

% ==========================================
% EXEMPLUL 4: INTERESE COMUNE
% ==========================================

% ?- interes_comun(sotie1, maria, Hobby).

% ==========================================
% EXEMPLUL 5: EXPLICAREA UNEI CONEXIUNI
% ==========================================

% ?- explicatie_conectare(stefan, maria, Explicatie).

% ==========================================
% EXEMPLUL 6: ADAUGAREA UNEI PERSOANE
% ==========================================

% ?- adauga_persoana(andrei).

% ==========================================
% EXEMPLUL 7: ADAUGAREA UNEI VECINATATI
% ==========================================

% ?- adauga_vecinatate(andrei, stefan).

% ==========================================
% EXEMPLUL 8: ADAUGAREA UNUI HOBBY
% ==========================================

% ?- adauga_hobby(andrei, sah).
