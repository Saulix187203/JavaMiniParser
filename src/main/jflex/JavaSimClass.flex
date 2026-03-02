package com.sv;
import java_cup.runtime.*;

%%
%public
%class Lexer
%cup

comments = "//".*|"/\*"[^*]*"\*/" 
STRING = "\""([^"\\\n]|\\.)* "\""
NUMBER = [0-9]+("." [0-9]+)?

espacio=[ , \t,\r,\n]+ // espacios de tabuladores
%{
    public String lexeme;
    StringBuffer buffer = new StringBuffer();
    private Symbol symbol(int type) {
        return new Symbol(type, yyline, yycolumn);
    }
    private Symbol symbol(int type, Object value) {
        return new Symbol(type, yyline, yycolumn, value);
    }
%}

%eof{
return new Symbol(sym.EOF);
%eof}

%%
{digit}+ { return symbol(ParserSym.NUMBER, Integer.valueOf(yytext())); }
"*" { return symbol(ParserSym.MULTIPLY,yytext()); }
{espacio}+ {/*Ignore*/}
[^] {throw new Error("Caracter no reconocido: " + yytext()); }
