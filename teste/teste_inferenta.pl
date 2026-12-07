
:- begin_tests(inferenta).

:- use_module('../src/inferenta.pl').

test(persoana_sentimentala) :-
    sentimental(stefan).

test(interes_comun) :-
    interes_comun(sotie1, maria, lectura).

test(compatibilitate) :-
    compatibil(sotie2, stefan).

test(potential_romantic) :-
    interes_romantic(sotie2, stefan).

test(explicatie_compatibilitate) :-
    explicatie_compatibilitate(
        sotie2,
        stefan,
        compatibilitate_personalitate_profesie
    ).

test(explicatie_vecinatate) :-
    explicatie_conectare(
        stefan,
        petre,
        vecinatate_directa
    ).

test(traseu_explicit) :-
    explica_traseu(
        stefan,
        maria,
        [stefan, petre, maria]
    ).

:- end_tests(inferenta).
