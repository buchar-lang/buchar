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
  %0 = alloca i64, i64 4, align 8
  %1 = alloca i64, i64 4, align 8
  %2 = getelementptr inbounds i64, ptr %1, i64 0
  store i64 0, ptr %2, align 4
  %3 = getelementptr inbounds i64, ptr %1, i64 1
  store i64 0, ptr %3, align 4
  %4 = getelementptr inbounds i64, ptr %1, i64 2
  store i64 0, ptr %4, align 4
  %5 = getelementptr inbounds i64, ptr %1, i64 3
  store i64 0, ptr %5, align 4
  call void @pascal_set_fill_range(ptr %1, i64 97, i64 122, i64 0)
  %6 = getelementptr inbounds i64, ptr %1, i64 0
  %7 = getelementptr inbounds i64, ptr %0, i64 0
  %8 = load i64, ptr %6, align 4
  store i64 %8, ptr %7, align 4
  %9 = getelementptr inbounds i64, ptr %1, i64 1
  %10 = getelementptr inbounds i64, ptr %0, i64 1
  %11 = load i64, ptr %9, align 4
  store i64 %11, ptr %10, align 4
  %12 = getelementptr inbounds i64, ptr %1, i64 2
  %13 = getelementptr inbounds i64, ptr %0, i64 2
  %14 = load i64, ptr %12, align 4
  store i64 %14, ptr %13, align 4
  %15 = getelementptr inbounds i64, ptr %1, i64 3
  %16 = getelementptr inbounds i64, ptr %0, i64 3
  %17 = load i64, ptr %15, align 4
  store i64 %17, ptr %16, align 4
  %18 = getelementptr inbounds i64, ptr %0, i64 1
  %19 = load i64, ptr %18, align 4
  %20 = lshr i64 %19, 33
  %21 = and i64 %20, 1
  %22 = icmp ne i64 %21, 0
  br i1 %22, label %if.then0, label %if.else2

if.then0:                                         ; preds = %entry
  call void @write_i64(i64 1)
  call void @write_newline()
  br label %if.merge1

if.merge1:                                        ; preds = %if.else2, %if.then0
  %23 = getelementptr inbounds i64, ptr %0, i64 1
  %24 = load i64, ptr %23, align 4
  %25 = lshr i64 %24, 58
  %26 = and i64 %25, 1
  %27 = icmp ne i64 %26, 0
  br i1 %27, label %if.then3, label %if.else5

if.else2:                                         ; preds = %entry
  call void @write_i64(i64 0)
  call void @write_newline()
  br label %if.merge1

if.then3:                                         ; preds = %if.merge1
  call void @write_i64(i64 1)
  call void @write_newline()
  br label %if.merge4

if.merge4:                                        ; preds = %if.else5, %if.then3
  %28 = getelementptr inbounds i64, ptr %0, i64 1
  %29 = load i64, ptr %28, align 4
  %30 = lshr i64 %29, 1
  %31 = and i64 %30, 1
  %32 = icmp ne i64 %31, 0
  br i1 %32, label %if.then6, label %if.else8

if.else5:                                         ; preds = %if.merge1
  call void @write_i64(i64 0)
  call void @write_newline()
  br label %if.merge4

if.then6:                                         ; preds = %if.merge4
  call void @write_i64(i64 1)
  call void @write_newline()
  br label %if.merge7

if.merge7:                                        ; preds = %if.else8, %if.then6
  ret i32 0

if.else8:                                         ; preds = %if.merge4
  call void @write_i64(i64 0)
  call void @write_newline()
  br label %if.merge7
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

define void @pascal_set_fill_range(ptr %0, i64 %1, i64 %2, i64 %3) {
entry:
  br label %loop.header

loop.header:                                      ; preds = %loop.body, %entry
  %i = phi i64 [ %1, %entry ], [ %inext, %loop.body ]
  %cmp = icmp sle i64 %i, %2
  br i1 %cmp, label %loop.body, label %exit

loop.body:                                        ; preds = %loop.header
  %offset = sub i64 %i, %3
  %widx = lshr i64 %offset, 6
  %bidx = and i64 %offset, 63
  %mask = shl i64 1, %bidx
  %wptr = getelementptr i64, ptr %0, i64 %widx
  %word = load i64, ptr %wptr, align 4
  %nword = or i64 %word, %mask
  store i64 %nword, ptr %wptr, align 4
  %inext = add i64 %i, 1
  br label %loop.header

exit:                                             ; preds = %loop.header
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
