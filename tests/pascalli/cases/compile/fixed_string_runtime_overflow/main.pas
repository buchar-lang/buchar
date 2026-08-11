program FixedStringRuntimeOverflow;
var
  heap: string;
  fixed: string[3];
begin
  heap := 'four';
  fixed := heap;
  writeln(fixed)
end.
