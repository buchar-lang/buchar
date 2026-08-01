program RecordParam;
type
  Counter = record
    n: integer;
  end;
var
  c: Counter;

procedure increment(var r: Counter);
begin
  r.n := r.n + 1
end;

procedure show(val: integer);
begin
  writeln(val)
end;

begin
  c.n := 10;
  show(c.n);
  increment(c);
  show(c.n);
  increment(c);
  increment(c);
  show(c.n)
end.
