 /*********************************************************************
  Name: Faith Collins           NetID: fec45
  Course: CSE 4714              
  Lab: 01 - Lexical Analyzer 
  Purpose of File: Contains the ....


 This is the file that you should modify for Lab 1.
 **********************************************************************/

 /*=====================================================================
  Lab 1 - exp-rules.l  (Starter Skeleton)

  Edit this file to complete the Lab 1 assignment.
  Only Sections B (Definitions) and C (Rules) need changes.
 =====================================================================*/

 /*------------------------------
  Section A: Options & Includes
  (Leave this alone)
 ------------------------------*/
%option noyywrap      
%option nounput       
%option noinput       

%{
  #include <stdio.h>
  #include "lexer.h"

  int line_number = 1;   /* Driver uses this */
%}

 /*------------------------------
  Section B: Definitions (Macros)
  Add more macros if helpful.
 ------------------------------*/
DIG    [0-9]
YEAR   {DIG}{DIG}{DIG}{DIG}
MONTH_DAY  {DIG}{DIG}
QUOTE  ["]

 /*------------------------------
  Section C: Rules
  Each regex → return TOKEN.
  Examples are given; fill in the rest.
 ------------------------------*/
%%
 /* skip spaces" ", tabs"\t", OR carriage returns "\r"... which appear one or more times "+" */
[ \t\r]+        {  }

 /* Example: punctuation */
","             { return SEPARATOR; }

 /* Example: simple words (case-insensitive first letter) */
[Yy]es          { return YES; }
[Nn]o           { return NO; }

 /* TODO: Increment line_number whenever there is a newline character */
\n              { line_number++; }

 /* TODO: Add rule for Date */
{YEAR}\/{MONTH_DAY}\/[ \t]*{MONTH_DAY}        { return DATE; }

 /* TODO: Add rule for "Unknown" → UNKNOWN_VALUE */
[Uu]nknown      { return UNKNOWN_VALUE; }

 /* TODO: Add rule for "Missing" → MISSING */
Missing       { return MISSING; }

 /* TODO: Add rules for Case Status (Laboratory-confirmed, Probable) */
[Ll]aboratory-[Cc]onfirmed[ ][Cc]ase   { return LABORATORY; }
[Pp]robable[ ][Cc]ase      { return PROBABLE; }

 /* TODO: Add rules for Gender (Male, Female, Other) */
[Mm]ale             { return MALE; }
[Ff]emale           { return FEMALE; }
[Oo]ther            { return OTHER; }

 /* TODO: Add rules for Age buckets (0-9 Years ... 80+ Years) */
 0[ \t]*-[ \t]*9[ \t]+[Yy]ears      { return AGE_0X; }
 10[ \t]*-[ \t]*19[ \t]+[Yy]ears     { return AGE_1X; }
  20[ \t]*-[ \t]*39[ \t]+Years     { return AGE_2X; }
  40[ \t]*-[ \t]*49[ \t]+Years     { return AGE_4X; }
  50[ \t]*-[ \t]*59[ \t]+Years     { return AGE_5X; }
  60[ \t]*-[ \t]*69[ \t]+[Yy]ears     { return AGE_6X; }
  70[ \t]*-[ \t]*79[ \t]+[Yy]ears     { return AGE_7X; }
  80[ \t]*\+[ \t]+[Yy]ears      { return AGE_8X; }


 /* TODO: Add rules for quoted ethnicity/race phrases */

 /*=====================================================================
"\"[Ww]hite, Non-Hispanic\""           { return WHITE; }
"\"Black, Non-Hispanic\""           { return BLACK; }
"\"Multiple/Other, Non-Hispanic\""  { return MULTIPLE_OTHER; }
"\"Asian, Non-Hispanic\""           { return ASIAN; }
"\"Other\""                         { return OTHER; }
"\"Hispanic/Latino\""               { return HISPANIC; }

 =====================================================================*/

\"[Ww]hite,[ ]Non-Hispanic\"           { return WHITE; }
\"[Bb]lack,[ ]Non-Hispanic\"           { return BLACK; }
\"[Mm]ultiple\/[Oo]ther,[ ]Non-Hispanic\"  { return MULTIPLE_OTHER; }
\"[Aa]sian,[ ]Non-Hispanic\"           { return ASIAN; }
\"[Oo]ther\"                         { return OTHER; }
\"[Hh]ispanic\/[Ll]atino\"            { return HISPANIC; }
\"American[ ]Indian[ ]\/[ ]Alaska[ ]Native,[ ]Non-Hispanic\"           { return NATIVE_AMERICAN; }
\"Native[ ]Hawaiian[ ]\/[ ]Other[ ]Pacific[ ]Islander,[ ]Non-Hispanic\"           { return PACIFIC_ISLANDER; }

 /* End-of-file */
<<EOF>>         { return EOF_TOKEN; }

 /* Anything else → unknown */
.               { return UNKNOWN_TOKEN; }

%%



