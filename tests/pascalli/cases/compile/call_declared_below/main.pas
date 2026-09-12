program CallDeclaredBelow;
(* A call to a subprogram declared further down the file, in each of the three
   shapes that used to lower to nothing: a function call with arguments, the
   zero-argument function value idiom, and a bare procedure call. *)
function Caller(n: integer): integer;
begin
  Caller := Later(n) + 1
end;
function Later(n: integer): integer;
begin
  Later := n * 10
end;
function Bar: integer;
begin
  Bar := Foo
end;
function Foo: integer;
begin
  Foo := 42
end;
procedure First;
begin
  Second
end;
procedure Second;
begin
  writeln(7)
end;
begin
  writeln(Caller(4));
  writeln(Bar);
  First
end.
