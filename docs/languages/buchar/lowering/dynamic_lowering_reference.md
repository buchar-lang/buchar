# BUCHAR Dynamic Lowering Reference

Dynamic lowering is registered by BUCHAR's lowering extension layer and executed
through the fused `bucle` CLI in dynamic mode.

## Sources

* `languages/buchar/lowering/src/dynamic_lowerer.cpp`
* `languages/buchar/lowering/src/package.cpp`
* `languages/buchar/lowering/src/lowering_registry.generated.cpp`
* `languages/buchar/lowering/buchar_lower.json`

The dynamic lowerer constructs the BUCHAR lowering context, then interprets the
generated lowering package. BUCHAR Tier C opcodes are dispatched through the
registered language opcode dispatcher.
