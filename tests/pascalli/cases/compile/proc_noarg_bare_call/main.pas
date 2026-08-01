program ProcNoArgBareCall;

procedure SayHello;
begin
    writeln("Hello from bare call")
end;

procedure SayBye;
begin
    writeln("Goodbye from bare call")
end;

begin
    SayHello;
    SayBye
end.
