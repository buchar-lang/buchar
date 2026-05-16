program ProcVarBasic;
procedure Say;
begin
  writeln(7)
end;
var p: procedure;
begin
  p := Say;
  p()
end.
