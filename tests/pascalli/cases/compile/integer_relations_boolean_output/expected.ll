; ModuleID = 'bucle-module'
source_filename = "bucle-module"

%BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }
%PascalString = type { i64, i64, ptr }

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@.fmt.bool = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@.str.true = private unnamed_addr constant [5 x i8] c"true\00", align 1
@.str.false = private unnamed_addr constant [6 x i8] c"false\00", align 1
@.str.nl = private unnamed_addr constant [2 x i8] c"\0A\00", align 1
@.str.pascal_typename = private unnamed_addr constant [7 x i8] c"string\00", align 1
@kPascalStringDesc = internal constant %BucleArcTypeDesc { ptr @.str.pascal_typename, i64 24, ptr @pascal_string_arc_destructor, ptr null, ptr null, ptr null }
@kPascalStringTypeId = internal global i32 0
@bucle_arc_registry = linkonce_odr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr global i32 1, comdat

define i32 @main() {
entry:
  call void @pascal_strings_init()
  %0 = alloca i1, align 1
  store i1 true, ptr %0, align 1
  %1 = load i1, ptr %0, align 1
  call void @write_bool(i1 %1)
  call void @write_newline()
  store i1 true, ptr %0, align 1
  %2 = load i1, ptr %0, align 1
  call void @write_bool(i1 %2)
  call void @write_newline()
  store i1 false, ptr %0, align 1
  %3 = load i1, ptr %0, align 1
  call void @write_bool(i1 %3)
  call void @write_newline()
  store i1 true, ptr %0, align 1
  %4 = load i1, ptr %0, align 1
  call void @write_bool(i1 %4)
  call void @write_newline()
  store i1 false, ptr %0, align 1
  %5 = load i1, ptr %0, align 1
  call void @write_bool(i1 %5)
  call void @write_newline()
  store i1 true, ptr %0, align 1
  %6 = load i1, ptr %0, align 1
  call void @write_bool(i1 %6)
  call void @write_newline()
  ret i32 0
}

define void @pascal_strings_init() {
entry:
  %tid = load i32, ptr @kPascalStringTypeId, align 4
  %0 = icmp ne i32 %tid, 0
  br i1 %0, label %exit, label %do_reg

do_reg:                                           ; preds = %entry
  %new_tid = call i32 @bucle_arc_register_type(ptr @kPascalStringDesc)
  store i32 %new_tid, ptr @kPascalStringTypeId, align 4
  br label %exit

exit:                                             ; preds = %do_reg, %entry
  ret void
}

define void @write_bool(i1 %0) {
entry:
  %1 = select i1 %0, ptr @.str.true, ptr @.str.false
  %2 = call i32 (ptr, ...) @printf(ptr @.fmt.bool, ptr %1)
  ret void
}

define void @write_newline() {
entry:
  %0 = call i32 (ptr, ...) @printf(ptr @.str.nl)
  ret void
}

declare i32 @printf(ptr, ...)

define i32 @bucle_arc_register_type(ptr %0) {
entry:
  %count = load i32, ptr @bucle_arc_count, align 4
  %idx = sext i32 %count to i64
  %slot = getelementptr inbounds [64 x ptr], ptr @bucle_arc_registry, i32 0, i64 %idx
  store ptr %0, ptr %slot, align 8
  %1 = add i32 %count, 1
  store i32 %1, ptr @bucle_arc_count, align 4
  ret i32 %count
}

define void @pascal_string_arc_destructor(ptr %0) {
entry:
  %1 = getelementptr inbounds nuw %PascalString, ptr %0, i32 0, i32 2
  %data = load ptr, ptr %1, align 8
  call void @free(ptr %data)
  ret void
}

declare void @free(ptr)
