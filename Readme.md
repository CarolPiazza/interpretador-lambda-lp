# Trabalho Final de Linguagens de Programação

- **Instituição:** Universidade Federal da Fronteira Sul (UFFS) – Campus Chapecó
- **Curso:** Ciência da Computação
- **Alunas:** Caroline de Quadros Piazza, Eduarda Lazzaretti da Silva e Maiqueli Eduarda Dama Mingoti

Nosso grupo escolheu como aplicação adicional ao código trabalhado em aula a adição de tuplas (`(e1, e2)`, `fst`, `snd`) e operadores (`<`, `>`, `&&`, `||`).

## Implementação das Tuplas

- **lexer.hs**
    - no data Token add TokComma, TokFst e TokSnd o TokComma é a virgula e os outros sao as palavras fst e snd
    - no data Expr add Pair Expr Expr, Fst Expr e Snd Expr é como a tupla fica na arvore, o Pair guarda os dois lados e o Fst e o Snd guardam de onde tirar o valor
    - no data Ty add TPair Ty Ty é o tipo novo, (Int, Bool) vira TPair TInt TBool, mesma ideia do TFun
    - na função lexer add a linha da virgula se o texto começa com virgula gera o TokComma e continua lendo
    - na lexId add fst e snd como palavra reservada igual if e let, ficou antes da ultima linha senão vira nome de variavel


- **parser.y**
    - no %token add a virgula, o fst e o snd
    - coloquei fst e snd no fim da linha do %left APP assim eles tem a força de uma chamada de função, ai fst p + 1 vira (fst p) + 1 e n fst (p + 1)
    - no Exp add '(' Exp ',' Exp ')' que monta o Pair, e fst Exp e snd Exp os $ são a posicão de cada pedaço da regra, parenteses e virgula são só pontuação, por isso o Pair usa só o $2 e o $4
    - no Type add '(' Type ',' Type ')' que monta o TPair pra conseguir escrever (Int, Bool) no lambda e no let


- **typechecker.hs**
    - no inferType add o caso do Pair pega o tipo dos dois lados e devolve TPair, aqui nunca da erro pq qqr tipo pode virar tupla
    - add os casos do Fst e do Snd se for tupla devolve o tipo do primeiro ou do segundo, se não for da erro, tipo quando alguem escreve fst 5
 

- **interpreter.hs**
    - na subst add Pair, Fst e Snd a subst troca a variavel pelo valor quando chama função, sem isso ela não entrava na tupla e a variavel ficava lá sem trocar
    - no step add fst (a, b) vira a e snd (a, b) vira b se dentro do fst ainda n tiver uma tupla pronta ele da um passo la dentro antes
    - add tb uma regra pra tupla solta calcular os lados primeiro o esquerdo e dps o direito, ai (1 + 1, 2 * 3) vira (2, 6)
    - tudo isso ficou antes do step e = e pq o haskell le de cima pra baixo e essa linha pega qualquer coisa



## Como compilar e executar?

Primeiro, gere o parser e compile o projeto:

```
happy Parser.y
ghc Main.hs -o interpretador
```

### Linux

```
echo 'fst (10 + 5, true)' | ./interpretador
```

### Windows

```
echo 'fst (10 + 5, true)' | .\interpretador.exe
```

## Exemplos de uso

```A partir daqui, adapte conforme o sistema operacional da tua máquina```
### Operadores e condicionais

```
(10 + 5 * 2) > 15 && true
-- Saída: Boolean True
```

```
if (3 + 4) == 7 then 100 else 200
-- Saída: Num 100
```

### Funções

```
(\x : Int -> x * 2 + 1) 10
-- Saída: Num 21

let f : Int -> (Int, Int) = \x : Int -> (x, x * x) in snd (f 7)
-- Saída: Num 49
```

### Tuplas

```
fst (42, false)
-- Saída: Num 42

snd (42, false)
-- Saída: Boolean false
```

### Erro semântico

```
fst 50
-- Saída: Type error: Erro: 'fst' exige uma tupla
```
