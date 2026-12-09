{
module Parser where
import Lexer 
}

%name parser
%tokentype { Token }
%error { parseError }

%token 
    num     { TokNum $$ }
    id      { TokId $$ }
    true    { TokTrue }
    false   { TokFalse }
    if      { TokIf }
    then    { TokThen }
    else    { TokElse }
    let     { TokLet }
    in      { TokIn }
    Int     { TokTInt }
    Bool    { TokTBool }
    '+'     { TokSum }
    '*'     { TokMult }
    '=='    { TokEq }
    '<'     { TokLt }
    '>'     { TokGt }
    '&&'    { TokAnd }
    '||'    { TokOr }
    '='     { TokAssign }
    ':'     { TokColon }
    '\\'    { TokLam }
    '->'    { TokArrow }
    '('     { TokOpenPar }
    ')'     { TokClosePar }
    ','     { TokComma }
    fst     { TokFst }
    snd     { TokSnd }

%right '->'
%nonassoc else in
%left '||'
%left '&&'
%nonassoc '==' '<' '>'
%left '+'
%left '*'
%left APP num id true false '(' '\\' if let fst snd

%% 

Exp : num                            { Num $1 }
    | id                             { Var $1 }
    | true                           { Boolean True }
    | false                          { Boolean False }
    | Exp '+' Exp                    { Sum $1 $3 }
    | Exp '*' Exp                    { Mult $1 $3 }
    | Exp '==' Exp                   { Equal $1 $3 }
    | Exp '<' Exp                    { Lt $1 $3 }
    | Exp '>' Exp                    { Gt $1 $3 }
    | Exp '&&' Exp                   { And $1 $3 }
    | Exp '||' Exp                   { Or $1 $3 }
    | Exp Exp %prec APP              { App $1 $2 }
    | '\\' id ':' Type '->' Exp      { Lam $2 $4 $6 }
    | if Exp then Exp else Exp       { If $2 $4 $6 }
    | let id ':' Type '=' Exp in Exp { Let $2 $4 $6 $8 }
    | '(' Exp ',' Exp ')'            { Pair $2 $4 }
    | fst Exp                        { Fst $2 }
    | snd Exp                        { Snd $2 }
    | '(' Exp ')'                    { $2 }

Type : Int                           { TInt }
     | Bool                          { TBool }
     | Type '->' Type                { TFun $1 $3 }
     | '(' Type ',' Type ')'         { TPair $2 $4 }
     | '(' Type ')'                  { $2 }

{ 
parseError :: [Token] -> a 
parseError _ = error "Erro sintatico!"
}