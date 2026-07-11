unit mylib;

interface
  function GetVal: Integer;
  var Data: array[1..3] of Integer;

implementation

  function GetVal: Integer;
  begin
    GetVal := 42
  end;

end.
