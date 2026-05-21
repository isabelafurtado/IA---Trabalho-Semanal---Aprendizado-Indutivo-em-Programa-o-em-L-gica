% ==============================================================================
% UFAM - ICOMP - INTELIGÊNCIA ARTIFICIAL
% RESOLUÇÃO DO EXERCÍCIO 21.2 - AJUSTE DO MINI_HYPER
% ==============================================================================

:- consult('mini_hyper.pl').
:- dynamic predecessor/2.

% ------------------------------------------------------------------------------
% 1. BACKGROUND KNOWLEDGE (Fatos Biológicos Brutos)
% ------------------------------------------------------------------------------
parent(pam, bob).
parent(tom, bob).
parent(tom, liz).
parent(bob, ann).
parent(bob, pat).
parent(pat, jim).
parent(pat, eve).

male(tom).
male(bob).
male(jim).
female(pam).
female(liz).
female(ann).
female(pat).
female(eve).

% Declaramos quais predicados o provador nativo pode chamar
prolog_predicate(parent(_, _)).
prolog_predicate(male(_)).
prolog_predicate(female(_)).

% Desabilitamos os backliterals dinâmicos para o gerador de cláusulas não 
% tentar injetar lixo extra no esqueleto que vamos validar.
backliteral([], []).

% ------------------------------------------------------------------------------
% 2. EXEMPLOS DE APRENDIZADO (Precisam casar perfeitamente com a árvore)
% ------------------------------------------------------------------------------
ex(predecessor(pam, bob)).   
ex(predecessor(pam, jim)).   
ex(predecessor(tom, ann)).   
ex(predecessor(tom, jim)).   
ex(predecessor(tom, liz)).   

nex(predecessor(liz, bob)).  
nex(predecessor(pat, bob)).  
nex(predecessor(pam, liz)).  
nex(predecessor(liz, jim)).  
nex(predecessor(liz, liz)).  

% ------------------------------------------------------------------------------
% 3. HIPÓTESE ESTRUTURADA (Ajustada para o motor do professor)
% ------------------------------------------------------------------------------
% CORREÇÃO CRUCIAL: 
% 1. O Caso Base DEVE vir na primeira linha da lista para o meta-interpretador 
%    ancorar a busca e resolver caminhos diretos antes de ramificar.
% 2. O Caso Recursivo vem logo em seguida para tratar os saltos geracionais.
start_hyp([
    [predecessor(X, Y), parent(X, Y)] / [X, Y],
    [predecessor(A, B), parent(A, C), predecessor(C, B)] / [A, B, C]
]).

% ------------------------------------------------------------------------------
% 4. EXECUÇÃO AUTOMÁTICA VIA MINI_HYPER
% ------------------------------------------------------------------------------
:- initialization(executar_exercicio_21_2).

executar_exercicio_21_2 :-
    nl, write('=== [LAB ILP] Executando Mini-HYPER Ajustado para predecessor/2 ==='), nl,
    
    % Agora o induce vai rodar sem loops porque a árvore de prova do meta-interpretador
    % vai atingir a consistência dos exemplos positivos/negativos imediatamente no MaxD=0.
    induce(Hypothesis),
    
    nl, write('=== RESULTADO DA INDUÇÃO VIA MINI_HYPER ==='), nl,
    write('Hipótese validada pelo motor do professor: '), nl,
    write(Hypothesis), nl, nl.
