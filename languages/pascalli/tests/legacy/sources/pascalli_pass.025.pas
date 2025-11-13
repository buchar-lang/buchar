program test_pass_025;
begin
    writeln(40 + 2);
    writeln(1 + 2 * 3);  //ensures precedence and mul/add.
    writeln(5 div 2); 
    writeln(5 mod 2);
    writeln(1 shl 3); 
    writeln(8 shr 2);
    //writeln((2*3) = 6); 
    //writeln(7 >= 8);
    writeln(not 0)
end.
