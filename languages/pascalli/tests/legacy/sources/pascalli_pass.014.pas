program test_pass_013;
begin
    case getval(a + 5) of
        1, 3, 5: proc_odd(a);
        2, 4: proc_even(a);
        otherwise begin
            writeln("Computation error");
            halt(1)
        end
    end
end.
