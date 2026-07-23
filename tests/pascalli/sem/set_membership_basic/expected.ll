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
  %0 = alloca i64, i64 1, align 8
  %1 = alloca i64, i64 4, align 8
  %2 = getelementptr inbounds i64, ptr %1, i64 0
  store i64 0, ptr %2, align 4
  %3 = getelementptr inbounds i64, ptr %1, i64 1
  store i64 0, ptr %3, align 4
  %4 = getelementptr inbounds i64, ptr %1, i64 2
  store i64 0, ptr %4, align 4
  %5 = getelementptr inbounds i64, ptr %1, i64 3
  store i64 0, ptr %5, align 4
  %6 = getelementptr inbounds i64, ptr %1, i64 0
  %7 = load i64, ptr %6, align 4
  %8 = or i64 %7, 2
  store i64 %8, ptr %6, align 4
  %9 = getelementptr inbounds i64, ptr %1, i64 0
  %10 = load i64, ptr %9, align 4
  %11 = or i64 %10, 8
  store i64 %11, ptr %9, align 4
  %12 = getelementptr inbounds i64, ptr %1, i64 0
  %13 = load i64, ptr %12, align 4
  %14 = or i64 %13, 32
  store i64 %14, ptr %12, align 4
  %15 = getelementptr inbounds i64, ptr %1, i64 0
  %16 = load i64, ptr %15, align 4
  %17 = or i64 %16, 128
  store i64 %17, ptr %15, align 4
  %18 = getelementptr inbounds i64, ptr %1, i64 0
  %19 = getelementptr inbounds i64, ptr %0, i64 0
  %20 = load i64, ptr %18, align 4
  store i64 %20, ptr %19, align 4
  %21 = getelementptr inbounds i64, ptr %0, i64 0
  %22 = load i64, ptr %21, align 4
  %23 = lshr i64 %22, 3
  %24 = and i64 %23, 1
  %25 = icmp ne i64 %24, 0
  br i1 %25, label %if.then0, label %if.else2

if.then0:                                         ; preds = %entry
  call void @write_i64(i64 1)
  call void @write_newline()
  br label %if.merge1

if.merge1:                                        ; preds = %if.else2, %if.then0
  %26 = getelementptr inbounds i64, ptr %0, i64 0
  %27 = load i64, ptr %26, align 4
  %28 = lshr i64 %27, 2
  %29 = and i64 %28, 1
  %30 = icmp ne i64 %29, 0
  br i1 %30, label %if.then3, label %if.else5

if.else2:                                         ; preds = %entry
  call void @write_i64(i64 0)
  call void @write_newline()
  br label %if.merge1

if.then3:                                         ; preds = %if.merge1
  call void @write_i64(i64 1)
  call void @write_newline()
  br label %if.merge4

if.merge4:                                        ; preds = %if.else5, %if.then3
  ret i32 0

if.else5:                                         ; preds = %if.merge1
  call void @write_i64(i64 0)
  call void @write_newline()
  br label %if.merge4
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
