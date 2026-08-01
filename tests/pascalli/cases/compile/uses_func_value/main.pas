program UsesFuncValue;
uses funcs;
var
  f: function: integer;
  r: integer;
begin
  handler := Say;
  handler();
  Run(Say);
  f := GetAnswer;
  r := f;
  writeln(r)
end.
