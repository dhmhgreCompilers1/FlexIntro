#include <stdio.h>
extern int yylex();
extern FILE* yyin;

void main(int argc, char* argv[])
{
	fopen_s(&yyin, argv[1], "r");	// FlexIntro
	yylex();
}
