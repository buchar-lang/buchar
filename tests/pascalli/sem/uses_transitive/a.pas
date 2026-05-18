unit a;
uses b;

interface
  procedure AProc;

implementation

  procedure AProc;
  begin
    writeln('A')
  end;

initialization
  begin
    writeln('a init')
  end

end.
