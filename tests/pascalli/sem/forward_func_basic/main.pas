program ForwardFuncBasic;
function Foo: integer; forward;
function Bar: integer;
begin
  Bar := Foo
end;
function Foo: integer;
begin
  Foo := 42
end;
begin
  writeln(Bar)
end.
