# Rețeaua Relațiilor – Sistem expert în Prolog

---

# 🇷🇴 Română

## 1. Prezentare generală

Rețeaua Relațiilor este un proiect dezvoltat în limbajul de programare Prolog, care implementează un sistem expert bazat pe o bază de cunoștințe și reguli de inferență logică.

Aplicația modelează relațiile dintre diferite persoane și permite identificarea conexiunilor directe și indirecte, a relațiilor familiale, a intereselor comune și a compatibilității dintre persoane.

Sistemul utilizează programarea declarativă pentru a deduce automat informații pe baza faptelor și regulilor existente.

## 2. Funcționalități

- Gestionarea persoanelor din baza de cunoștințe.
- Reprezentarea profesiilor și hobby-urilor.
- Modelarea relațiilor de căsătorie și vecinătate.
- Identificarea relațiilor reciproce.
- Deducerea relațiilor prin intermediul familiei.
- Identificarea vecinilor indirecți.
- Construirea traseelor sociale între persoane.
- Identificarea intereselor comune.
- Deducerea compatibilității pe baza unor reguli logice.
- Explicarea motivelor pentru care două persoane sunt considerate conectate.
- Adăugarea dinamică de persoane și relații.
- Testarea automată a funcționalităților folosind PL-Unit.

## 3. Tehnologii utilizate

- Prolog
- SWI-Prolog
- PL-Unit

## 4. Concepte demonstrate

- Programare declarativă.
- Reprezentarea cunoștințelor.
- Fapte și reguli logice.
- Variabile și unificare.
- Inferență logică.
- Recursivitate.
- Parcurgerea grafurilor.
- Gestionarea dinamică a bazei de cunoștințe.
- Testare automată.

## 5. Structura proiectului

```text
reteaua-relatiilor-prolog/
├── src/
│   ├── baza_cunostinte.pl
│   ├── relatii.pl
│   ├── inferenta.pl
│   └── administrare.pl
│
├── teste/
│   ├── teste_relatii.pl
│   ├── teste_inferenta.pl
│   └── teste_administrare.pl
│
├── exemple/
│   └── interogari.pl
│
└── README.md
```

## 6. Instalare

Este necesară instalarea SWI-Prolog:

https://www.swi-prolog.org/

Clonează repository-ul:

```bash
git clone https://github.com/IonutD3/reteaua-relatiilor-prolog.git
```

Accesează directorul proiectului:

```bash
cd reteaua-relatiilor-prolog
```

## 7. Utilizare

Încarcă modulele în consola SWI-Prolog:

```prolog
?- [src/baza_cunostinte].
?- [src/relatii].
?- [src/inferenta].
?- [src/administrare].
```

### Exemple de interogări

Identificarea vecinilor:

```prolog
?- vecin1(stefan, X).
```

Identificarea relațiilor indirecte:

```prolog
?- vecin_indirect(stefan, maria).
```

Identificarea traseului social:

```prolog
?- traseu_social(stefan, maria, Traseu).
```

Identificarea intereselor comune:

```prolog
?- interes_comun(sotie1, maria, Hobby).
```

Explicarea unei conexiuni:

```prolog
?- explicatie_conectare(stefan, maria, Explicatie).
```

Adăugarea unei persoane:

```prolog
?- adauga_persoana(andrei).
```

Adăugarea unei relații de vecinătate:

```prolog
?- adauga_vecinatate(andrei, stefan).
```

## 8. Testare automată

Proiectul utilizează framework-ul PL-Unit pentru verificarea regulilor și funcționalităților.

Executarea tuturor testelor:

```bash
swipl -g "load_files(['teste/teste_relatii.pl','teste/teste_inferenta.pl','teste/teste_administrare.pl']), run_tests, halt"
```

## 9. Obiective educaționale

Proiectul urmărește aprofundarea programării logice și a mecanismelor de inferență prin dezvoltarea unui sistem expert modular.

Este un exemplu practic de utilizare a limbajului Prolog pentru reprezentarea cunoștințelor, modelarea relațiilor și deducerea informațiilor.

---

# 🇬🇧 English

## 1. Overview

Social Relationships Network is a Prolog-based expert system designed to model, analyze and infer social relationships between individuals.

The application uses a knowledge base and logical inference rules to identify direct and indirect connections, family relationships, common interests and compatibility between individuals.

The system demonstrates declarative programming by automatically deriving information from predefined facts and logical rules.

## 2. Features

- Management of individuals in the knowledge base.
- Representation of professions and hobbies.
- Marriage and neighborhood relationship modeling.
- Symmetric relationship detection.
- Family-based relationship inference.
- Indirect neighborhood detection.
- Social path discovery between individuals.
- Common interests identification.
- Rule-based compatibility inference.
- Explainable relationship inference.
- Dynamic insertion of individuals and relationships.
- Automated testing using PL-Unit.

## 3. Technologies

- Prolog
- SWI-Prolog
- PL-Unit

## 4. Concepts Demonstrated

- Declarative programming.
- Knowledge representation.
- Logical facts and rules.
- Variables and unification.
- Logical inference.
- Recursion.
- Graph traversal.
- Dynamic knowledge base management.
- Automated testing.

## 5. Project Structure

```text
reteaua-relatiilor-prolog/
├── src/
│   ├── baza_cunostinte.pl
│   ├── relatii.pl
│   ├── inferenta.pl
│   └── administrare.pl
│
├── teste/
│   ├── teste_relatii.pl
│   ├── teste_inferenta.pl
│   └── teste_administrare.pl
│
├── exemple/
│   └── interogari.pl
│
└── README.md
```

## 6. Installation

Install SWI-Prolog:

https://www.swi-prolog.org/

Clone the repository:

```bash
git clone https://github.com/IonutD3/reteaua-relatiilor-prolog.git
```

Navigate to the project directory:

```bash
cd reteaua-relatiilor-prolog
```

## 7. Usage

Load the modules in SWI-Prolog:

```prolog
?- [src/baza_cunostinte].
?- [src/relatii].
?- [src/inferenta].
?- [src/administrare].
```

### Example Queries

Find neighboring individuals:

```prolog
?- vecin1(stefan, X).
```

Find indirect relationships:

```prolog
?- vecin_indirect(stefan, maria).
```

Find a social connection path:

```prolog
?- traseu_social(stefan, maria, Path).
```

Identify common interests:

```prolog
?- interes_comun(sotie1, maria, Hobby).
```

Explain a social connection:

```prolog
?- explicatie_conectare(stefan, maria, Explanation).
```

Add a new individual:

```prolog
?- adauga_persoana(andrei).
```

Add a neighborhood relationship:

```prolog
?- adauga_vecinatate(andrei, stefan).
```

## 8. Automated Testing

The project uses the PL-Unit testing framework to validate logical rules and application functionality.

Run all tests:

```bash
swipl -g "load_files(['teste/teste_relatii.pl','teste/teste_inferenta.pl','teste/teste_administrare.pl']), run_tests, halt"
```

## 9. Learning Objectives

This project explores logical programming and inference mechanisms through the development of a modular expert system.

It provides a practical example of using Prolog for knowledge representation, relationship modeling and automated reasoning.

---

## 👤 Autor / Author

**IonutD**
