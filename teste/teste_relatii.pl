
:- begin_tests(relatii).

:- use_module('../src/relatii.pl').

test(vecinatate_directa) :-
    vecin1(stefan, petre).

test(vecinatate_reciproca) :-
    vecin1(petre, stefan).

test(vecinatate_familiala) :-
    vecin2(sotie1, petre).

test(vecinatate_familiala_reciproca) :-
    vecin2(petre, sotie1).

test(vecinatate_indirecta) :-
    vecin_indirect(stefan, maria).

test(traseu_social) :-
    traseu_social(stefan, maria,
                  [stefan, petre, maria]).

test(persoane_neconectate, [fail]) :-
    vecin1(stefan, maria).

:- end_tests(relatii).
