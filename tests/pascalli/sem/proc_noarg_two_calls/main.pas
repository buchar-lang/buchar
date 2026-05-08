program ProcNoArgTwoCalls;
procedure Greet;
begin
    writeln("Greetings")
end;
begin
    Greet();
    Greet()
end.
