%option noyywrap



%s NUMBERSSTATE
%s VARIABLES
%s LETTERS

%%
\*NUMBERS\*  { BEGIN NUMBERSSTATE; printf("Entering NUMBERSSTATE");}
\*VARIABLES\*  { BEGIN VARIABLES; printf("Entering VARIABLES"); }
\*LETTERS\*  { BEGIN LETTERS; printf("Entering LETTERS");}
[ \t\n]+    { /* skip whitespace */ }


<NUMBERSSTATE>[0-9]*    { printf("\nNUMBER: %s\n", yytext); }
<NUMBERSSTATE>.*    { printf("%s is not a number",yytext); }
<VARIABLES>[a-zA-Z_][a-zA-Z0-9_]*    { printf("\nVARIABLE: %s\n", yytext); }
<VARIABLES>.*    { printf("%s is not a number",yytext); }
<LETTERS>[a-zA-Z]    { printf("\nLETTER: %s\n", yytext); }
<LETTERS>.			{ printf("%s is not a number",yytext); }

%%



