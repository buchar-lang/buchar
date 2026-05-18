unit b;

interface
  procedure BProc;
  const B_CONST = 1;

implementation

  procedure BProc;
  begin
    writeln('B')
  end;

initialization
  begin
    writeln('b init')
  end

end.
