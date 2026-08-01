unit store;

interface
  type TPoint = record
    x: integer;
    y: integer;
  end;
  type TVec = array[1..3] of integer;
  type TDigit = 0..9;
  type TColor = (Red, Green, Blue);
  type TColorSet = set of TColor;
  var origin: TPoint;
  var vec: TVec;
  var d: TDigit;
  var c: TColor;
  var flags: TColorSet;

implementation

end.
