; ModuleID = 'bucle-module'
source_filename = "bucle-module"

%BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }
%PascalString = type { i64, i64, ptr }

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@.fmt.i64 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@.str.nl = private unnamed_addr constant [2 x i8] c"\0A\00", align 1
@.str.pascal_typename = private unnamed_addr constant [7 x i8] c"string\00", align 1
@kPascalStringDesc = internal constant %BucleArcTypeDesc { ptr @.str.pascal_typename, i64 24, ptr @pascal_string_arc_destructor, ptr null, ptr null, ptr null }
@kPascalStringTypeId = internal global i32 0
@bucle_arc_registry = linkonce_odr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr global i32 1, comdat

define i32 @main() {
entry:
  call void @pascal_strings_init()
  %0 = alloca { i64, { i64 } }, align 8
  %1 = getelementptr inbounds { i64, { i64 } }, ptr %0, i32 0, i32 0
  store i64 10, ptr %1, align 4
  %2 = getelementptr inbounds { i64, { i64 } }, ptr %0, i32 0, i32 1
  %3 = getelementptr inbounds { i64 }, ptr %2, i32 0, i32 0
  store i64 99, ptr %3, align 4
  %4 = getelementptr inbounds { i64, { i64 } }, ptr %0, i32 0, i32 0
  %5 = load i64, ptr %4, align 4
  call void @write_i64(i64 %5)
  call void @write_newline()
  %6 = getelementptr inbounds { i64, { i64 } }, ptr %0, i32 0, i32 1
  %7 = getelementptr inbounds { i64 }, ptr %6, i32 0, i32 0
  %8 = load i64, ptr %7, align 4
  call void @write_i64(i64 %8)
  call void @write_newline()
  %9 = getelementptr inbounds { i64, { i64 } }, ptr %0, i32 0, i32 1
  %10 = getelementptr inbounds { i64 }, ptr %9, i32 0, i32 0
  %11 = load i64, ptr %10, align 4
  %12 = getelementptr inbounds { i64, { i64 } }, ptr %0, i32 0, i32 0
  %13 = load i64, ptr %12, align 4
  %14 = add i64 %11, %13
  %15 = getelementptr inbounds { i64, { i64 } }, ptr %0, i32 0, i32 1
  %16 = getelementptr inbounds { i64 }, ptr %15, i32 0, i32 0
  store i64 %14, ptr %16, align 4
  %17 = getelementptr inbounds { i64, { i64 } }, ptr %0, i32 0, i32 1
  %18 = getelementptr inbounds { i64 }, ptr %17, i32 0, i32 0
  %19 = load i64, ptr %18, align 4
  call void @write_i64(i64 %19)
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

define void @write_i64(i64 %0) {
entry:
  %1 = call i32 (ptr, ...) @printf(ptr @.fmt.i64, i64 %0)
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
