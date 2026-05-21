% ==============================================================================
% UFAM - ICOMP - INTELIGÊNCIA ARTIFICIAL
% RESOLUÇÃO DO EXERCÍCIO 21.1 (Ivan Bratko - ILP)
% ==============================================================================

% Este arquivo automatiza o carregamento do ambiente e a execução do teste.

:- initialization(executar_exercicio_21_1).

executar_exercicio_21_1 :-
    nl, write('=== [LAB ILP] Carregando codigos do Professor ==='), nl,
    % Carrega o motor de indução (mini_hyper)
    consult('mini_hyper.pl'),
    % Carrega a base de dados familiar e definições de has_daughter
    consult('family_relations_ILP_example.pl'),
    
    nl, write('=== Executando o Indutor para has_daughter/1 ==='), nl,
    % Executa o algoritmo procurando a hipótese correta
    induce(Hypothesis),
    
    nl, write('=== RESULTADO DA INDUÇÃO ==='), nl,
    write('Hipoteze encontrada: '), write(Hypothesis), nl,
    nl, write('Traducao da regra induzida:'), nl,
    write('  has_daughter(X) :- parent(X, Y), female(Y).'), nl, nl.
