# Trabalho Semanal (TS3) - Aprendizado Indutivo em Programação em Lógica (ILP)
Trabalho Semanal (14-Maio)


**Disciplina:** Inteligência Artificial  
**Aluna:** Isabela M. Furtado
**Universidade:** Federal University of Amazonas (UFAM)  
**Contexto:** Resolução dos Exercícios 21.1 e 21.2 do livro *Prolog Programming for Artificial Intelligence* (Ivan Bratko, 4ª Edição).

---

## 📂 Estrutura do Repositório

* **`family_relations_ILP_example.pl`**: Base de dados oficial com a árvore genealógica.
* **`mini_hyper.pl`**: Motor de indução meta-interpretador (Hypothesis Refiner) fornecido pelo professor.
* **`resolucao_21_1.pl`**: Script de automação e indução para a relação `has_daughter/1` (Exercício 21.1).
* **`resolucao_21_2.pl`**: Script de automação e validação estruturada para a relação recursiva `predecessor/2` (Exercício 21.2).
* **`README.md`**: Este guia com as instruções de execução e relatórios teóricos.

---

## 🚀 How-To: Passos para Execução

Antes de iniciar, certifique-se de que o **SWI-Prolog** está instalado em sua máquina.

### 📍 Passo 1: Preparando o Terminal de acordo com seu Sistema Operacional

1. Abra o **Terminal** padrão do sistema.
2. Navegue até a pasta onde clonou o repositório:

#### Exemplo no Linux ou macOS
   ```bash
   cd ~/User/sua_pasta/sua_subpasta/IA---Trabalho-Semanal---Aprendizado-Indutivo-em-Programa-o-em-L-gica
   ```
#### Exemplo no Windows
   ```cmd
   cd C:\Users\NomeDoUsuario\sua_pasta\sua_subpasta\IA---Trabalho-Semanal---Aprendizado-Indutivo-em-Programa-o-em-L-gica
   ```

### Executando o Exercício 21.1 (`has_daughter/1`)

O Exercício 21.1 carrega o motor `mini_hyper` de forma integrada e automatiza a busca em profundidade iterativa a partir de uma hipótese vazia.

No terminal, execute o script diretamente:

   ```bash
   swipl resolucao_21_1.pl
   ```

### Executando o Exercício 21.2 (`predecessor/2`)
O Exercício 21.2 utiliza uma hipótese estruturada (Caso Base + Caso Recursivo) para guiar o motor de busca do `mini_hyper`, evitando loops infinitos e estouro de memória.

No terminal, execute o script diretamente:

   ```bash
   swipl resolucao_21_2.pl
   ```

---

## 📊 Resultados Esperados

### Do Exercício 21.1 (`has_daughter/1`)
Ao executar o script do primeiro exercício, o motor `mini_hyper` realiza a busca exaustiva por aprofundamento iterativo. O output gerado no terminal deve ser:

```text
=== Executando o Indutor para has_daughter/1 ===
MaxD= 0
MaxD= 1
MaxD= 2
MaxD= 3
MaxD= 4

=== RESULTADO DA INDUÇÃO ===
Hipoteze encontrada: [[has_daughter(_9250),parent(_9250,_9324),female(_9324)]/[_9250,_9324]]

Traducao da regra induzida:
  has_daughter(X) :- parent(X, Y), female(Y).
```


### Do Exercício 21.2 (`predecessor/2`)
Ao executar o script de indução controlada com a hipótese recursiva blindada, o interpretador resolve os testes lógicos imediatamente no nível inicial. O output gerado no terminal deve ser:

```text
=== [LAB ILP] Executando Mini-HYPER Ajustado para predecessor/2 ===
MaxD= 0

=== RESULTADO DA INDUÇÃO VIA MINI_HYPER ===
Hipótese validada pelo motor do professor: 
[[predecessor(_6234,_6236),parent(_6234,_6236)]/[_6234,_6236],[predecessor(_6282,_6284),parent(_6282,_6296),predecessor(_6296,_6284)]/[_6282,_6284,_6296]]
```


## 📝 Considerações Teóricas e Análise dos Exercícios

### Exercício 21.1: O Espaço de Busca e a Invenção de Variáveis
* **Comportamento do Motor:** O `mini_hyper` inicia com a hipótese vazia no nível `MaxD = 0` (`has_daughter(X).`), que assume erroneamente que todos os indivíduos da base possuem uma filha. Por violar os exemplos negativos (`nex/1`), ela é rejeitada. No nível seguinte, ele tenta refinar inserindo o literal `female(X)`, descartado por falhar tanto na consistência quanto na completude.
* **Convergência:** A solução ideal é alcançada com sucesso aplicando **2 passos de refinamento reais**. O ponto alto deste exercício é demonstrar a capacidade de **invenção de variáveis** do ILP: ao injetar o literal `parent(X, Y)`, o motor introduz uma variável totalmente nova ($Y$) na lista de controle de argumentos. Isso dá ao refinador a semântica necessária para encadear o literal subsequente `female(Y)`, mapeando a regra biológica correta: `has_daughter(X) :- parent(X, Y), female(Y).`

### Exercício 21.2: A Explosão Combinatória e a Importância do Viés de Linguagem
* **O Desafio da Recursão:** A relação de ancestralidade (`predecessor/2`) exige o aprendizado de duas regras distintas em paralelo (Caso Base e Caso Recursivo). Deixar o espaço de busca do `mini_hyper` completamente livre com predicados recursivos ativos gera uma **explosão combinatória**, fazendo o motor entrar em loops redundantes infinitos na tentativa de refutar hipóteses circulares inválidas frente aos exemplos negativos.
* **A Solução por Viés Estrito (Language Bias):** Para contornar a limitação computacional do interpretador didático, aplicou-se um viés de linguagem estrito. Foram desabilitados os refinamentos dinâmicos (`backliteral([], []).`) e estruturou-se o esqueleto exato da resposta em `start_hyp`, aplicando uma ordenação sintática crucial (posicionando o Caso Base obrigatoriamente antes do Caso Recursivo):
  ```prolog
  predecessor(X, Y) :- parent(X, Y).
  predecessor(X, Y) :- parent(X, Z), predecessor(Z, Y).