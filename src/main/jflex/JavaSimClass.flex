package com.sv;
import java_cup.runtime.*;

%%
%public
%class Lexer
%cup

// caracteres básicos
LETRA = [a-zA-Z]+
NUMERO = [0-9]+
ESPACIO=[ , \t,\r,\n]+ // espacios de tabuladores

//valores primitivos y no primitivos
ENTERO = ("-"{NUMERO} |{NUMERO})
DECIMAL = (-?{NUMERO}+\.{NUMERO}+)
STRING = "\"" ( ( {LETRA} | {NUMERO} | "\\\\" | "\\\"" )* ) "\""

//decalraciones únicas de Java
VARIABLE = {LETRA} ({LETRA} | {NUMERO} | "_")*
COMENTARIO = "//".*|"/\*"[^*]*"\*/"
RESERVADA = "class"|"public"|"static"|"void"|"main"|"String"
DELIMITADOR =  [(),[],{},;,=]
COMPARADOR= [==, !=, <, >, <=, >=]
OPERADOR= [+,-,*,/]

%{
    StringBuffer buffer = new StringBuffer();
    private Symbol symbol(int type) {
        return new Symbol(type, yyline, yycolumn);
    }
    private Symbol symbol(int type, Object value) {
        return new Symbol(type, yyline, yycolumn, value);
    }
%}

%eof{
return new Symbol(ParserSym.EOF);
%eof}

%%

{ENTERO}         { return symbol(ParserSym.INTGER, Integer.valueOf(yytext())); }
{DECIMAL}        { return symbol(ParserSym.DECI, Float.valueOf(yytext())); }
{STRING}         { return symbol(ParserSym.STR, yytext()); }
{RESERVADA}      { return symbol(ParserSym.KEYWORD, yytext()); }
{VARIABLE}       { return symbol(ParserSym.VAR, yytext()); }
{DELIMITADOR}    { return symbol(ParserSym.DELMTER, yytext()); }
{ESPACIO}+       {/*Ignorar espacios en blanco*/}
{COMENTARIO}+    {/*Ignorar comentarios*/}
[^]              {throw new Error("Caracter no reconocido: " + yytext()); }

