program ProcVarReassign;
procedure PrintOne;
begin
  writeln(1)
end;
procedure PrintTwo;
begin
  writeln(2)
end;
var p: procedure;
begin
  p := PrintOne;
  p();
  p := PrintTwo;
  p()
end.
