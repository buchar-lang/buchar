unit calc;

interface
  function GetVal: Integer;
  function Add(a, b: Integer): Integer;

implementation

  function GetVal: Integer;
  begin
    GetVal := 42
  end;

  function Add(a, b: Integer): Integer;
  begin
    Add := a + b
  end;

end.
