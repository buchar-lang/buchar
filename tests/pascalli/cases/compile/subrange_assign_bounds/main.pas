program SubrangeAssignBounds;
type
  ByteRange = 0..255;
var
  lo, hi: ByteRange;
begin
  lo := 0;
  hi := 255;
  writeln(lo);
  writeln(hi)
end.
