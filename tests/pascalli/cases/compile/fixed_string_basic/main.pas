program FixedStringBasic;
const MaxShort = 8;
var
  short: string[MaxShort];
  wide: string[16];
  heap: string;
begin
  short := 'hello';
  heap := short;
  wide := heap;
  writeln(short);
  writeln(wide);
  writeln(length(short));
  writeln(concat(short, '!'));
  writeln(copy(wide, 2, 3));
  writeln(pos('ell', short));
  insert('X', wide, 2);
  delete(wide, 3, 2);
  writeln(wide);
  writeln(short = heap);
  writeln(short <> 'other')
end.
