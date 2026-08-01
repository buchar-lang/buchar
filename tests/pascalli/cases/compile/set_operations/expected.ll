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
  %1 = alloca i64, i64 1, align 8
  %2 = alloca i64, i64 1, align 8
  %3 = alloca i64, i64 4, align 8
  %4 = getelementptr inbounds i64, ptr %3, i64 0
  store i64 0, ptr %4, align 4
  %5 = getelementptr inbounds i64, ptr %3, i64 1
  store i64 0, ptr %5, align 4
  %6 = getelementptr inbounds i64, ptr %3, i64 2
  store i64 0, ptr %6, align 4
  %7 = getelementptr inbounds i64, ptr %3, i64 3
  store i64 0, ptr %7, align 4
  %8 = getelementptr inbounds i64, ptr %3, i64 0
  %9 = load i64, ptr %8, align 4
  %10 = or i64 %9, 2
  store i64 %10, ptr %8, align 4
  %11 = getelementptr inbounds i64, ptr %3, i64 0
  %12 = load i64, ptr %11, align 4
  %13 = or i64 %12, 4
  store i64 %13, ptr %11, align 4
  %14 = getelementptr inbounds i64, ptr %3, i64 0
  %15 = load i64, ptr %14, align 4
  %16 = or i64 %15, 8
  store i64 %16, ptr %14, align 4
  %17 = getelementptr inbounds i64, ptr %3, i64 0
  %18 = load i64, ptr %17, align 4
  %19 = or i64 %18, 16
  store i64 %19, ptr %17, align 4
  %20 = getelementptr inbounds i64, ptr %3, i64 0
  %21 = getelementptr inbounds i64, ptr %0, i64 0
  %22 = load i64, ptr %20, align 4
  store i64 %22, ptr %21, align 4
  %23 = alloca i64, i64 4, align 8
  %24 = getelementptr inbounds i64, ptr %23, i64 0
  store i64 0, ptr %24, align 4
  %25 = getelementptr inbounds i64, ptr %23, i64 1
  store i64 0, ptr %25, align 4
  %26 = getelementptr inbounds i64, ptr %23, i64 2
  store i64 0, ptr %26, align 4
  %27 = getelementptr inbounds i64, ptr %23, i64 3
  store i64 0, ptr %27, align 4
  %28 = getelementptr inbounds i64, ptr %23, i64 0
  %29 = load i64, ptr %28, align 4
  %30 = or i64 %29, 8
  store i64 %30, ptr %28, align 4
  %31 = getelementptr inbounds i64, ptr %23, i64 0
  %32 = load i64, ptr %31, align 4
  %33 = or i64 %32, 16
  store i64 %33, ptr %31, align 4
  %34 = getelementptr inbounds i64, ptr %23, i64 0
  %35 = load i64, ptr %34, align 4
  %36 = or i64 %35, 32
  store i64 %36, ptr %34, align 4
  %37 = getelementptr inbounds i64, ptr %23, i64 0
  %38 = load i64, ptr %37, align 4
  %39 = or i64 %38, 64
  store i64 %39, ptr %37, align 4
  %40 = getelementptr inbounds i64, ptr %23, i64 0
  %41 = getelementptr inbounds i64, ptr %1, i64 0
  %42 = load i64, ptr %40, align 4
  store i64 %42, ptr %41, align 4
  %43 = alloca i64, i64 1, align 8
  %44 = getelementptr inbounds i64, ptr %0, i64 0
  %45 = getelementptr inbounds i64, ptr %1, i64 0
  %46 = load i64, ptr %44, align 4
  %47 = load i64, ptr %45, align 4
  %48 = or i64 %46, %47
  %49 = getelementptr inbounds i64, ptr %43, i64 0
  store i64 %48, ptr %49, align 4
  %50 = getelementptr inbounds i64, ptr %43, i64 0
  %51 = getelementptr inbounds i64, ptr %2, i64 0
  %52 = load i64, ptr %50, align 4
  store i64 %52, ptr %51, align 4
  %53 = getelementptr inbounds i64, ptr %2, i64 0
  %54 = load i64, ptr %53, align 4
  %55 = lshr i64 %54, 1
  %56 = and i64 %55, 1
  %57 = icmp ne i64 %56, 0
  br i1 %57, label %if.then0, label %if.else2

if.then0:                                         ; preds = %entry
  call void @write_i64(i64 1)
  call void @write_newline()
  br label %if.merge1

if.merge1:                                        ; preds = %if.else2, %if.then0
  %58 = getelementptr inbounds i64, ptr %2, i64 0
  %59 = load i64, ptr %58, align 4
  %60 = lshr i64 %59, 5
  %61 = and i64 %60, 1
  %62 = icmp ne i64 %61, 0
  br i1 %62, label %if.then3, label %if.else5

if.else2:                                         ; preds = %entry
  call void @write_i64(i64 0)
  call void @write_newline()
  br label %if.merge1

if.then3:                                         ; preds = %if.merge1
  call void @write_i64(i64 1)
  call void @write_newline()
  br label %if.merge4

if.merge4:                                        ; preds = %if.else5, %if.then3
  %63 = alloca i64, i64 1, align 8
  %64 = getelementptr inbounds i64, ptr %0, i64 0
  %65 = getelementptr inbounds i64, ptr %1, i64 0
  %66 = load i64, ptr %64, align 4
  %67 = load i64, ptr %65, align 4
  %68 = and i64 %66, %67
  %69 = getelementptr inbounds i64, ptr %63, i64 0
  store i64 %68, ptr %69, align 4
  %70 = getelementptr inbounds i64, ptr %63, i64 0
  %71 = getelementptr inbounds i64, ptr %2, i64 0
  %72 = load i64, ptr %70, align 4
  store i64 %72, ptr %71, align 4
  %73 = getelementptr inbounds i64, ptr %2, i64 0
  %74 = load i64, ptr %73, align 4
  %75 = lshr i64 %74, 3
  %76 = and i64 %75, 1
  %77 = icmp ne i64 %76, 0
  br i1 %77, label %if.then6, label %if.else8

if.else5:                                         ; preds = %if.merge1
  call void @write_i64(i64 0)
  call void @write_newline()
  br label %if.merge4

if.then6:                                         ; preds = %if.merge4
  call void @write_i64(i64 1)
  call void @write_newline()
  br label %if.merge7

if.merge7:                                        ; preds = %if.else8, %if.then6
  %78 = getelementptr inbounds i64, ptr %2, i64 0
  %79 = load i64, ptr %78, align 4
  %80 = lshr i64 %79, 1
  %81 = and i64 %80, 1
  %82 = icmp ne i64 %81, 0
  br i1 %82, label %if.then9, label %if.else11

if.else8:                                         ; preds = %if.merge4
  call void @write_i64(i64 0)
  call void @write_newline()
  br label %if.merge7

if.then9:                                         ; preds = %if.merge7
  call void @write_i64(i64 1)
  call void @write_newline()
  br label %if.merge10

if.merge10:                                       ; preds = %if.else11, %if.then9
  %83 = alloca i64, i64 1, align 8
  %84 = getelementptr inbounds i64, ptr %0, i64 0
  %85 = getelementptr inbounds i64, ptr %1, i64 0
  %86 = load i64, ptr %84, align 4
  %87 = load i64, ptr %85, align 4
  %88 = xor i64 %87, -1
  %89 = and i64 %86, %88
  %90 = getelementptr inbounds i64, ptr %83, i64 0
  store i64 %89, ptr %90, align 4
  %91 = getelementptr inbounds i64, ptr %83, i64 0
  %92 = getelementptr inbounds i64, ptr %2, i64 0
  %93 = load i64, ptr %91, align 4
  store i64 %93, ptr %92, align 4
  %94 = getelementptr inbounds i64, ptr %2, i64 0
  %95 = load i64, ptr %94, align 4
  %96 = lshr i64 %95, 1
  %97 = and i64 %96, 1
  %98 = icmp ne i64 %97, 0
  br i1 %98, label %if.then12, label %if.else14

if.else11:                                        ; preds = %if.merge7
  call void @write_i64(i64 0)
  call void @write_newline()
  br label %if.merge10

if.then12:                                        ; preds = %if.merge10
  call void @write_i64(i64 1)
  call void @write_newline()
  br label %if.merge13

if.merge13:                                       ; preds = %if.else14, %if.then12
  %99 = getelementptr inbounds i64, ptr %2, i64 0
  %100 = load i64, ptr %99, align 4
  %101 = lshr i64 %100, 3
  %102 = and i64 %101, 1
  %103 = icmp ne i64 %102, 0
  br i1 %103, label %if.then15, label %if.else17

if.else14:                                        ; preds = %if.merge10
  call void @write_i64(i64 0)
  call void @write_newline()
  br label %if.merge13

if.then15:                                        ; preds = %if.merge13
  call void @write_i64(i64 1)
  call void @write_newline()
  br label %if.merge16

if.merge16:                                       ; preds = %if.else17, %if.then15
  ret i32 0

if.else17:                                        ; preds = %if.merge13
  call void @write_i64(i64 0)
  call void @write_newline()
  br label %if.merge16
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
