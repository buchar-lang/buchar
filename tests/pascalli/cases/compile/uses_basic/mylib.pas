unit mylib;

interface
  procedure Greet;
  function GetVal: Integer;
  const MAGIC = 7;
  type TMode = (Fast, Slow);
  var RunCount: Integer;

implementation

  procedure Greet;
  begin
    writeln('hello from mylib')
  end;

  function GetVal: Integer;
  begin
    GetVal := 42
  end;

initialization
  begin
    RunCount := 0;
    writeln('mylib init')
  end

finalization
  begin
    writeln('mylib final')
  end

end.
