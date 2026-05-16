program ProcVarParam;
procedure Say;
begin
  writeln(3)
end;
procedure Run(p: procedure);
begin
  p()
end;
var myP: procedure;
begin
  myP := Say;
  Run(myP)
end.
