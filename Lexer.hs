module Lexer where 

import Data.Char (isDigit, isSpace, isAlpha, isAlphaNum)

type Id = String

data Token = TokNum Int 
           | TokId String
           | TokTrue
           | TokFalse
           | TokIf
           | TokThen
           | TokElse
           | TokLet
           | TokIn
           | TokTInt
           | TokTBool
           | TokSum
           | TokMult
           | TokEq
           | TokAnd
           | TokOr
           | TokAssign
           | TokColon
           | TokLam
           | TokArrow
           | TokOpenPar
           | TokLt        -- (menor que)
           | TokGt        -- (maior que)
           | TokFst     -- (tupla) first
           | TokComma -- (tupla) virgula
           | TokSnd -- (tupla) second
           | TokClosePar
           deriving (Show, Eq)

data Expr = Num Int 
          | Boolean Bool
          | Sum Expr Expr 
          | Mult Expr Expr 
          | Equal Expr Expr
          | And Expr Expr
          | Or Expr Expr
          | Lt Expr Expr  -- (menor que)
          | Gt Expr Expr  -- (maior que)
          | If Expr Expr Expr 
          | Var Id 
          | Lam Id Ty Expr
          | App Expr Expr 
          | Let Id Ty Expr Expr
          | Pair Expr Expr -- (tupla)
          | Fst Expr -- (tupla)
          | Snd Expr -- (tupla)
          deriving (Show, Eq)

data Ty = TInt 
        | TBool
        | TPair Ty Ty -- tupla
        | TFun Ty Ty
        deriving (Show, Eq)

lexer :: String -> [Token]
lexer [] = []
lexer ('+':cs)     = TokSum : lexer cs 
lexer ('*':cs)     = TokMult : lexer cs
lexer ('=':'=':cs) = TokEq : lexer cs
lexer ('&':'&':cs) = TokAnd : lexer cs
lexer ('|':'|':cs) = TokOr : lexer cs
lexer ('=':cs)     = TokAssign : lexer cs
lexer ('<':cs)     = TokLt : lexer cs
lexer ('>':cs)     = TokGt : lexer cs
lexer (':':cs)     = TokColon : lexer cs
lexer ('\\':cs)    = TokLam : lexer cs
lexer ('-':'>':cs) = TokArrow : lexer cs
lexer (',':cs)     = TokComma : lexer cs -- tupla
lexer ('(':cs)     = TokOpenPar : lexer cs
lexer (')':cs)     = TokClosePar : lexer cs
lexer (c:cs) | isSpace c = lexer cs 
             | isDigit c = lexNum (c:cs)
             | isAlpha c = lexId (c:cs)
             | otherwise = error ("Erro lexico: caracter invalido '" ++ [c] ++ "'")

lexNum :: String -> [Token]
lexNum cs = case span isDigit cs of 
              (numStr, rest) -> TokNum (read numStr) : lexer rest

lexId :: String -> [Token]
lexId cs = case span isAlphaNum cs of
             ("true", rest)  -> TokTrue : lexer rest
             ("false", rest) -> TokFalse : lexer rest
             ("if", rest)    -> TokIf : lexer rest
             ("then", rest)  -> TokThen : lexer rest
             ("else", rest)  -> TokElse : lexer rest
             ("let", rest)   -> TokLet : lexer rest
             ("in", rest)    -> TokIn : lexer rest
             ("Int", rest)   -> TokTInt : lexer rest
             ("Bool", rest)  -> TokTBool : lexer rest
             ("fst", rest)   -> TokFst : lexer rest -- tupla
             ("snd", rest)   -> TokSnd : lexer rest -- tupla
             (idStr, rest)   -> TokId idStr : lexer rest