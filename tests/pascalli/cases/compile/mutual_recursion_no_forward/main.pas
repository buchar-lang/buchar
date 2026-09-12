program MutualRecursionNoForward;
(* Two functions calling each other in both directions, with no 'forward'
   declaration. No declaration order satisfies both. *)
function IsEven(n: integer): integer;
begin
  if n = 0 then IsEven := 1 else IsEven := IsOdd(n - 1)
end;
function IsOdd(n: integer): integer;
begin
  if n = 0 then IsOdd := 0 else IsOdd := IsEven(n - 1)
end;
begin
  writeln(IsEven(10));
  writeln(IsOdd(10));
  writeln(IsEven(7))
end.
