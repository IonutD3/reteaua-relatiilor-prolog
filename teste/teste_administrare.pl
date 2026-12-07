
:- begin_tests(administrare).

:- use_module('../src/administrare.pl').
:- use_module('../src/baza_cunostinte').

test(adaugare_persoana,
     [setup(retractall(persoana(test_alex))),
      cleanup(retractall(persoana(test_alex)))]) :-
    adauga_persoana(test_alex),
    persoana(test_alex).

test(adaugare_vecinatate,
     [setup((
         retractall(persoana(test_alex)),
         retractall(persoana(test_maria)),
         retractall(vecin(test_alex, test_maria))
     )),
      cleanup((
         retractall(persoana(test_alex)),
         retractall(persoana(test_maria)),
         retractall(vecin(test_alex, test_maria))
     ))]) :-
    adauga_persoana(test_alex),
    adauga_persoana(test_maria),
    adauga_vecinatate(test_alex, test_maria),
    vecin1(test_alex, test_maria).

test(adaugare_hobby,
     [setup(retractall(persoana(test_alex))),
      cleanup((
         retractall(persoana(test_alex)),
         retractall(hobby(test_alex, sah))
      ))]) :-
    adauga_persoana(test_alex),
    adauga_hobby(test_alex, sah),
    hobby(test_alex, sah).

test(adaugare_profesie,
     [setup(retractall(persoana(test_alex))),
      cleanup((
         retractall(persoana(test_alex)),
         retractall(profesie(test_alex, programator))
      ))]) :-
    adauga_persoana(test_alex),
    adauga_profesie(test_alex, programator),
    profesie(test_alex, programator).

:- end_tests(administrare).
