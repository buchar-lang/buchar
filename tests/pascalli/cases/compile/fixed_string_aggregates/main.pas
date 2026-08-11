program FixedStringAggregates;
type
  LabelText = string[10];
  Row = array[1..2] of LabelText;
  Item = record
    name: LabelText;
  end;
var
  values: Row;
  rec: Item;
begin
  values[1] := 'first';
  values[2] := values[1];
  rec.name := values[2];
  writeln(values[1]);
  writeln(values[2]);
  writeln(rec.name)
end.
