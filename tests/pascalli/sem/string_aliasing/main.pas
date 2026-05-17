program StringAliasing;
var
  s: string;
  t: string;
begin
  s := 'hello';
  t := s;
  Insert(' world', s, 6);
  writeln(s);
  writeln(t);
end.
