
(* The type of tokens. *)

type token = 
  | VAR of (string)
  | UNIT
  | TRUE
  | THEN
  | STAR
  | SLASH
  | RPAREN
  | REC
  | PLUS
  | OR
  | NUM of (int)
  | NEQ
  | MOD
  | MINUS
  | LT
  | LPAREN
  | LET
  | LE
  | IN
  | IF
  | GT
  | GE
  | FUN
  | FALSE
  | EQ
  | EOF
  | ELSE
  | ARROW
  | AND

(* This exception is raised by the monolithic API functions. *)

exception Error

(* The monolithic API. *)

val prog: (Lexing.lexbuf -> token) -> Lexing.lexbuf -> (Utils.prog)
