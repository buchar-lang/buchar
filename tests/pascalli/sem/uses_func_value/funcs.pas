unit funcs;

interface
  procedure Say;
  function GetAnswer: integer;
  var handler: procedure;
  procedure Run(q: procedure);

implementation

  procedure Say;
  begin
    writeln(7)
  end;

  function GetAnswer: integer;
  begin
    GetAnswer := 42
  end;

  procedure Run(q: procedure);
  begin
    q()
  end;

end.
