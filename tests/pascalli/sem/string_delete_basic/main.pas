program StringDeleteBasic;
var
  s: string;
begin
  s := 'Hello, dear World!';
  Delete(s, 7, 6);
  writeln(s);
  Delete(s, length(s), 1);
  writeln(s);
end.
