program StringInsertBasic;
var
  s: string;
begin
  s := 'Hello World';
  Insert(', dear', s, 6);
  writeln(s);
  Insert('!', s, length(s) + 1);
  writeln(s);
end.
