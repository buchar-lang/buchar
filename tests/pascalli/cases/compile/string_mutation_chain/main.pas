program StringMutationChain;
var
  s: string;
begin
  s := 'abcdef';
  Delete(s, 4, 3);
  writeln(s);
  Insert('XYZ', s, 4);
  writeln(s);
  Delete(s, 1, 3);
  writeln(s);
end.
