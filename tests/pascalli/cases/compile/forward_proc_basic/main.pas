program ForwardProcBasic;
procedure Foo; forward;
procedure Bar;
begin
  Foo
end;
procedure Foo;
begin
  writeln(42)
end;
begin
  Bar
end.
