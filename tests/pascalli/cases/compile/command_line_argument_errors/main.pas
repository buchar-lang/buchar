program CommandLineArgumentErrors;
(* BUCLE/CMDLN-ARGS-1: ParamStr takes exactly one integer, refused otherwise
   before lowering. *)
var
  s: string;
begin
  s := ParamStr(1.5);
  s := ParamStr('x');
  s := ParamStr(1, 2)
end.
