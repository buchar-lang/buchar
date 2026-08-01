program RecordNested;
type
  Inner = record
    v: integer;
  end;
  Outer = record
    n: integer;
    inner: Inner;
  end;
var
  o: Outer;
begin
  o.n := 10;
  o.inner.v := 99;
  writeln(o.n);
  writeln(o.inner.v);
  o.inner.v := o.inner.v + o.n;
  writeln(o.inner.v)
end.
