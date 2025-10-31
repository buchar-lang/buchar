program FuncCall;
var a: integer;
function F(x: integer): integer;
begin
  F := x + 1
end;
begin
  a := F(3)
end.
