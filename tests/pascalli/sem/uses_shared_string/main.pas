program UsesSharedString;
uses strstore;
var
  local: string;
begin
  msg := 'hello';
  writeln(msg);
  local := msg;
  msg := 'world';
  writeln(msg);
  writeln(local)
end.
