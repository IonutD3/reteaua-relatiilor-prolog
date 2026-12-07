
:- module(baza_cunostinte, [
    persoana/1,
    profesie/2,
    casatorit/2,
    vecin/2,
    hobby/2,
    meloman/1
]).

% Fapte care pot fi modificate in timpul executiei.

:- dynamic persoana/1.
:- dynamic profesie/2.
:- dynamic casatorit/2.
:- dynamic vecin/2.
:- dynamic hobby/2.
:- dynamic meloman/1.

% ==========================================
% PERSOANE
% ==========================================

persoana(stefan).
persoana(petre).
persoana(sotie1).
persoana(sotie2).
persoana(maria).

% ==========================================
% PROFESII
% ==========================================

profesie(sotie1, doctorita).
profesie(sotie2, actrita).
profesie(petre, vanator).

% ==========================================
% RELATII FAMILIALE
% ==========================================

casatorit(stefan, sotie1).
casatorit(petre, sotie2).

% ==========================================
% RELATII DE VECINATATE
% ==========================================

vecin(stefan, petre).
vecin(petre, maria).

% ==========================================
% INTERESE SI PERSONALITATE
% ==========================================

meloman(stefan).

hobby(stefan, muzica).
hobby(petre, vanatoare).
hobby(sotie1, lectura).
hobby(sotie2, teatru).
hobby(maria, lectura).
