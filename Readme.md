# Trabalho Final de Linguagens de Programação

- **Instituição:** Universidade Federal da Fronteira Sul (UFFS) – Campus Chapecó
- **Curso:** Ciência da Computação
- **Alunas:** Caroline de Quadros Piazza, Eduarda Lazzaretti da Silva e Maiqueli Eduarda Dama Mingoti

Nosso grupo escolheu como aplicação adicional ao código trabalhado em aula a adição de tuplas (`(e1, e2)`, `fst`, `snd`) e operadores (`<`, `>`, `&&`, `||`).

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
echo fst (10 + 5, true) | interpretador.exe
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
```

### Tuplas

```
fst (42, false)
-- Saída: Num 42

snd (42, false)
-- Saída: Boolean false
```