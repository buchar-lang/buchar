program FixedStringRoutineAbi;
var
  source: string[8];
  target: string[12];
  output: string[8];

procedure Transfer(value: string[8]; const borrowed: string[8];
                   var destination: string[12]; out result: string[8]);
begin
  value := 'copy';
  destination := borrowed;
  result := value
end;

function Make: string[8];
begin
  Make := 'made'
end;

begin
  source := 'hello';
  Transfer(source, source, target, output);
  writeln(source);
  writeln(target);
  writeln(output);
  writeln(Make)
end.
