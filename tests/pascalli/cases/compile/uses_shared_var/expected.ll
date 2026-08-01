; ModuleID = 'bucle-module'
source_filename = "bucle-module"

%BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }
%PascalString = type { i64, i64, ptr }

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@flags = external global [1 x i64]
@origin = external global { i64, i64 }
@vec = external global [3 x i64]
@d = external global i64
@c = external global i64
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
  store i64 3, ptr @origin, align 4
  store i64 4, ptr getelementptr inbounds ({ i64, i64 }, ptr @origin, i32 0, i32 1), align 4
  store i64 10, ptr @vec, align 4
  store i64 30, ptr getelementptr inbounds (i64, ptr @vec, i64 2), align 4
  store i64 7, ptr @d, align 4
  store i64 2, ptr @c, align 4
  %0 = alloca i64, i64 1, align 8
  %1 = getelementptr inbounds i64, ptr %0, i64 0
  store i64 0, ptr %1, align 4
  %2 = getelementptr inbounds i64, ptr %0, i64 0
  %3 = load i64, ptr %2, align 4
  %4 = or i64 %3, 1
  store i64 %4, ptr %2, align 4
  %5 = getelementptr inbounds i64, ptr %0, i64 0
  %6 = load i64, ptr %5, align 4
  %7 = or i64 %6, 4
  store i64 %7, ptr %5, align 4
  %8 = getelementptr inbounds i64, ptr %0, i64 0
  %9 = load i64, ptr %8, align 4
  store i64 %9, ptr @flags, align 4
  %10 = load i64, ptr @origin, align 4
  call void @write_i64(i64 %10)
  call void @write_newline()
  %11 = load i64, ptr getelementptr inbounds ({ i64, i64 }, ptr @origin, i32 0, i32 1), align 4
  call void @write_i64(i64 %11)
  call void @write_newline()
  %12 = load i64, ptr @vec, align 4
  call void @write_i64(i64 %12)
  call void @write_newline()
  %13 = load i64, ptr getelementptr inbounds (i64, ptr @vec, i64 2), align 4
  call void @write_i64(i64 %13)
  call void @write_newline()
  %14 = load i64, ptr @d, align 4
  call void @write_i64(i64 %14)
  call void @write_newline()
  %15 = load i64, ptr @c, align 4
  call void @write_i64(i64 %15)
  call void @write_newline()
  %16 = load i64, ptr @flags, align 4
  %17 = lshr i64 %16, 0
  %18 = and i64 %17, 1
  %19 = icmp ne i64 %18, 0
  br i1 %19, label %if.then0, label %if.else2

if.then0:                                         ; preds = %entry
  call void @write_i64(i64 1)
  call void @write_newline()
  br label %if.merge1

if.merge1:                                        ; preds = %if.else2, %if.then0
  %20 = load i64, ptr @flags, align 4
  %21 = lshr i64 %20, 1
  %22 = and i64 %21, 1
  %23 = icmp ne i64 %22, 0
  br i1 %23, label %if.then3, label %if.else5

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
