; ModuleID = 'bucle-module'
source_filename = "bucle-module"

%BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }
%PascalString = type { i64, i64, ptr }
%BucleArcHeader = type { i64, i32, i32 }

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@.str.lit.13 = private unnamed_addr constant [11 x i8] c"and1: true\00", align 1
@.str.lit.16 = private unnamed_addr constant [12 x i8] c"and1: false\00", align 1
@.str.lit.24 = private unnamed_addr constant [11 x i8] c"and2: true\00", align 1
@.str.lit.27 = private unnamed_addr constant [12 x i8] c"and2: false\00", align 1
@.str.lit.35 = private unnamed_addr constant [10 x i8] c"or1: true\00", align 1
@.str.lit.38 = private unnamed_addr constant [11 x i8] c"or1: false\00", align 1
@.str.lit.46 = private unnamed_addr constant [10 x i8] c"or2: true\00", align 1
@.str.lit.49 = private unnamed_addr constant [11 x i8] c"or2: false\00", align 1
@.str.lit.61 = private unnamed_addr constant [16 x i8] c"chain-and: true\00", align 1
@.str.lit.64 = private unnamed_addr constant [17 x i8] c"chain-and: false\00", align 1
@.str.lit.76 = private unnamed_addr constant [15 x i8] c"chain-or: true\00", align 1
@.str.lit.79 = private unnamed_addr constant [16 x i8] c"chain-or: false\00", align 1
@.str.lit.95 = private unnamed_addr constant [12 x i8] c"mixed: true\00", align 1
@.str.lit.98 = private unnamed_addr constant [13 x i8] c"mixed: false\00", align 1
@.fmt.i64 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@.str.nl = private unnamed_addr constant [2 x i8] c"\0A\00", align 1
@.fmt.cstr = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@kPascalStringTypeId = internal global i32 0
@.str.pascal_typename = private unnamed_addr constant [7 x i8] c"string\00", align 1
@kPascalStringDesc = internal constant %BucleArcTypeDesc { ptr @.str.pascal_typename, i64 24, ptr @pascal_string_arc_destructor, ptr null, ptr null, ptr null }
@bucle_arc_registry = linkonce_odr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr global i32 1, comdat

define i32 @main() {
entry:
  call void @pascal_strings_init()
  %0 = alloca i1, align 1
  %1 = alloca i1, align 1
  %2 = alloca i1, align 1
  %3 = alloca i64, align 8
  store i1 true, ptr %0, align 1
  store i1 false, ptr %1, align 1
  store i1 true, ptr %2, align 1
  %4 = load i1, ptr %0, align 1
  %5 = load i1, ptr %1, align 1
  %6 = alloca i1, align 1
  store i1 false, ptr %6, align 1
  br i1 %4, label %and.rhs0, label %and.merge1

and.rhs0:                                         ; preds = %entry
  store i1 %5, ptr %6, align 1
  br label %and.merge1

and.merge1:                                       ; preds = %and.rhs0, %entry
  %7 = load i1, ptr %6, align 1
  br i1 %7, label %if.then2, label %if.else4

if.then2:                                         ; preds = %and.merge1
  %8 = call ptr @pascal_string_from_literal(ptr @.str.lit.13, i64 10)
  call void @write_cstr(ptr %8)
  call void @write_newline()
  br label %if.merge3

if.merge3:                                        ; preds = %if.else4, %if.then2
  %9 = load i1, ptr %0, align 1
  %10 = load i1, ptr %2, align 1
  %11 = alloca i1, align 1
  store i1 false, ptr %11, align 1
  br i1 %9, label %and.rhs5, label %and.merge6

if.else4:                                         ; preds = %and.merge1
  %12 = call ptr @pascal_string_from_literal(ptr @.str.lit.16, i64 11)
  call void @write_cstr(ptr %12)
  call void @write_newline()
  br label %if.merge3

and.rhs5:                                         ; preds = %if.merge3
  store i1 %10, ptr %11, align 1
  br label %and.merge6

and.merge6:                                       ; preds = %and.rhs5, %if.merge3
  %13 = load i1, ptr %11, align 1
  br i1 %13, label %if.then7, label %if.else9

if.then7:                                         ; preds = %and.merge6
  %14 = call ptr @pascal_string_from_literal(ptr @.str.lit.24, i64 10)
  call void @write_cstr(ptr %14)
  call void @write_newline()
  br label %if.merge8

if.merge8:                                        ; preds = %if.else9, %if.then7
  %15 = load i1, ptr %1, align 1
  %16 = load i1, ptr %1, align 1
  %17 = alloca i1, align 1
  store i1 true, ptr %17, align 1
  br i1 %15, label %or.merge11, label %or.rhs10

if.else9:                                         ; preds = %and.merge6
  %18 = call ptr @pascal_string_from_literal(ptr @.str.lit.27, i64 11)
  call void @write_cstr(ptr %18)
  call void @write_newline()
  br label %if.merge8

or.rhs10:                                         ; preds = %if.merge8
  store i1 %16, ptr %17, align 1
  br label %or.merge11

or.merge11:                                       ; preds = %or.rhs10, %if.merge8
  %19 = load i1, ptr %17, align 1
  br i1 %19, label %if.then12, label %if.else14

if.then12:                                        ; preds = %or.merge11
  %20 = call ptr @pascal_string_from_literal(ptr @.str.lit.35, i64 9)
  call void @write_cstr(ptr %20)
  call void @write_newline()
  br label %if.merge13

if.merge13:                                       ; preds = %if.else14, %if.then12
  %21 = load i1, ptr %1, align 1
  %22 = load i1, ptr %2, align 1
  %23 = alloca i1, align 1
  store i1 true, ptr %23, align 1
  br i1 %21, label %or.merge16, label %or.rhs15

if.else14:                                        ; preds = %or.merge11
  %24 = call ptr @pascal_string_from_literal(ptr @.str.lit.38, i64 10)
  call void @write_cstr(ptr %24)
  call void @write_newline()
  br label %if.merge13

or.rhs15:                                         ; preds = %if.merge13
  store i1 %22, ptr %23, align 1
  br label %or.merge16

or.merge16:                                       ; preds = %or.rhs15, %if.merge13
  %25 = load i1, ptr %23, align 1
  br i1 %25, label %if.then17, label %if.else19

if.then17:                                        ; preds = %or.merge16
  %26 = call ptr @pascal_string_from_literal(ptr @.str.lit.46, i64 9)
  call void @write_cstr(ptr %26)
  call void @write_newline()
  br label %if.merge18

if.merge18:                                       ; preds = %if.else19, %if.then17
  %27 = load i1, ptr %0, align 1
  %28 = load i1, ptr %2, align 1
  %29 = alloca i1, align 1
  store i1 false, ptr %29, align 1
  br i1 %27, label %and.rhs20, label %and.merge21

if.else19:                                        ; preds = %or.merge16
  %30 = call ptr @pascal_string_from_literal(ptr @.str.lit.49, i64 10)
  call void @write_cstr(ptr %30)
  call void @write_newline()
  br label %if.merge18

and.rhs20:                                        ; preds = %if.merge18
  store i1 %28, ptr %29, align 1
  br label %and.merge21

and.merge21:                                      ; preds = %and.rhs20, %if.merge18
  %31 = load i1, ptr %29, align 1
  %32 = load i1, ptr %1, align 1
  %33 = alloca i1, align 1
  store i1 false, ptr %33, align 1
  br i1 %31, label %and.rhs22, label %and.merge23

and.rhs22:                                        ; preds = %and.merge21
  store i1 %32, ptr %33, align 1
  br label %and.merge23

and.merge23:                                      ; preds = %and.rhs22, %and.merge21
  %34 = load i1, ptr %33, align 1
  br i1 %34, label %if.then24, label %if.else26

if.then24:                                        ; preds = %and.merge23
  %35 = call ptr @pascal_string_from_literal(ptr @.str.lit.61, i64 15)
  call void @write_cstr(ptr %35)
  call void @write_newline()
  br label %if.merge25

if.merge25:                                       ; preds = %if.else26, %if.then24
  %36 = load i1, ptr %1, align 1
  %37 = load i1, ptr %1, align 1
  %38 = alloca i1, align 1
  store i1 true, ptr %38, align 1
  br i1 %36, label %or.merge28, label %or.rhs27

if.else26:                                        ; preds = %and.merge23
  %39 = call ptr @pascal_string_from_literal(ptr @.str.lit.64, i64 16)
  call void @write_cstr(ptr %39)
  call void @write_newline()
  br label %if.merge25

or.rhs27:                                         ; preds = %if.merge25
  store i1 %37, ptr %38, align 1
  br label %or.merge28

or.merge28:                                       ; preds = %or.rhs27, %if.merge25
  %40 = load i1, ptr %38, align 1
  %41 = load i1, ptr %0, align 1
  %42 = alloca i1, align 1
  store i1 true, ptr %42, align 1
  br i1 %40, label %or.merge30, label %or.rhs29

or.rhs29:                                         ; preds = %or.merge28
  store i1 %41, ptr %42, align 1
  br label %or.merge30

or.merge30:                                       ; preds = %or.rhs29, %or.merge28
  %43 = load i1, ptr %42, align 1
  br i1 %43, label %if.then31, label %if.else33

if.then31:                                        ; preds = %or.merge30
  %44 = call ptr @pascal_string_from_literal(ptr @.str.lit.76, i64 14)
  call void @write_cstr(ptr %44)
  call void @write_newline()
  br label %if.merge32

if.merge32:                                       ; preds = %if.else33, %if.then31
  %45 = load i1, ptr %1, align 1
  %46 = load i1, ptr %0, align 1
  %47 = alloca i1, align 1
  store i1 true, ptr %47, align 1
  br i1 %45, label %or.merge35, label %or.rhs34

if.else33:                                        ; preds = %or.merge30
  %48 = call ptr @pascal_string_from_literal(ptr @.str.lit.79, i64 15)
  call void @write_cstr(ptr %48)
  call void @write_newline()
  br label %if.merge32

or.rhs34:                                         ; preds = %if.merge32
  store i1 %46, ptr %47, align 1
  br label %or.merge35

or.merge35:                                       ; preds = %or.rhs34, %if.merge32
  %49 = load i1, ptr %47, align 1
  %50 = load i1, ptr %2, align 1
  %51 = load i1, ptr %1, align 1
  %52 = alloca i1, align 1
  store i1 false, ptr %52, align 1
  br i1 %50, label %and.rhs36, label %and.merge37

and.rhs36:                                        ; preds = %or.merge35
  store i1 %51, ptr %52, align 1
  br label %and.merge37

and.merge37:                                      ; preds = %and.rhs36, %or.merge35
  %53 = load i1, ptr %52, align 1
  %54 = alloca i1, align 1
  store i1 false, ptr %54, align 1
  br i1 %49, label %and.rhs38, label %and.merge39

and.rhs38:                                        ; preds = %and.merge37
  store i1 %53, ptr %54, align 1
  br label %and.merge39

and.merge39:                                      ; preds = %and.rhs38, %and.merge37
  %55 = load i1, ptr %54, align 1
  br i1 %55, label %if.then40, label %if.else42

if.then40:                                        ; preds = %and.merge39
  %56 = call ptr @pascal_string_from_literal(ptr @.str.lit.95, i64 11)
  call void @write_cstr(ptr %56)
  call void @write_newline()
  br label %if.merge41

if.merge41:                                       ; preds = %if.else42, %if.then40
  store i64 2, ptr %3, align 4
  %57 = load i64, ptr %3, align 4
  call void @write_i64(i64 %57)
  call void @write_newline()
  store i64 7, ptr %3, align 4
  %58 = load i64, ptr %3, align 4
  call void @write_i64(i64 %58)
  call void @write_newline()
  ret i32 0

if.else42:                                        ; preds = %and.merge39
  %59 = call ptr @pascal_string_from_literal(ptr @.str.lit.98, i64 12)
  call void @write_cstr(ptr %59)
  call void @write_newline()
  br label %if.merge41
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

define ptr @pascal_string_from_literal(ptr %0, i64 %1) {
entry:
  %s = call ptr @pascal_string_alloc(i64 %1)
  %2 = getelementptr inbounds nuw %PascalString, ptr %s, i32 0, i32 2
  %data = load ptr, ptr %2, align 8
  %3 = call ptr @memcpy(ptr %data, ptr %0, i64 %1)
  %term = getelementptr i8, ptr %data, i64 %1
  store i8 0, ptr %term, align 1
  %4 = getelementptr inbounds nuw %PascalString, ptr %s, i32 0, i32 0
  store i64 %1, ptr %4, align 4
  ret ptr %s
}

define void @write_cstr(ptr %0) {
entry:
  %1 = getelementptr inbounds nuw %PascalString, ptr %0, i32 0, i32 2
  %data = load ptr, ptr %1, align 8
  %2 = call i32 (ptr, ...) @printf(ptr @.fmt.cstr, ptr %data)
  ret void
}

define void @write_newline() {
entry:
  %0 = call i32 (ptr, ...) @printf(ptr @.str.nl)
  ret void
}

define void @write_i64(i64 %0) {
entry:
  %1 = call i32 (ptr, ...) @printf(ptr @.fmt.i64, i64 %0)
  ret void
}

declare i32 @printf(ptr, ...)

define internal ptr @pascal_string_alloc(i64 %0) {
entry:
  call void @pascal_strings_init()
  %tid = load i32, ptr @kPascalStringTypeId, align 4
  %s = call ptr @bucle_arc_alloc(i32 %tid)
  %1 = getelementptr inbounds nuw %PascalString, ptr %s, i32 0, i32 0
  store i64 0, ptr %1, align 4
  %2 = getelementptr inbounds nuw %PascalString, ptr %s, i32 0, i32 1
  store i64 %0, ptr %2, align 4
  %dsz = add i64 %0, 1
  %data = call ptr @malloc(i64 %dsz)
  store i8 0, ptr %data, align 1
  %3 = getelementptr inbounds nuw %PascalString, ptr %s, i32 0, i32 2
  store ptr %data, ptr %3, align 8
  ret ptr %s
}

declare ptr @memcpy(ptr, ptr, i64)

declare ptr @malloc(i64)

define ptr @bucle_arc_alloc(i32 %0) {
entry:
  %idx = sext i32 %0 to i64
  %slot = getelementptr inbounds [64 x ptr], ptr @bucle_arc_registry, i32 0, i64 %idx
  %desc = load ptr, ptr %slot, align 8
  %szp = getelementptr inbounds nuw %BucleArcTypeDesc, ptr %desc, i32 0, i32 1
  %psize = load i64, ptr %szp, align 4
  %total = add i64 16, %psize
  %hdr = call ptr @malloc(i64 %total)
  %1 = getelementptr inbounds nuw %BucleArcHeader, ptr %hdr, i32 0, i32 0
  store i64 1, ptr %1, align 4
  %2 = getelementptr inbounds nuw %BucleArcHeader, ptr %hdr, i32 0, i32 1
  store i32 %0, ptr %2, align 4
  %3 = getelementptr inbounds nuw %BucleArcHeader, ptr %hdr, i32 0, i32 2
  store i32 0, ptr %3, align 4
  %payload = getelementptr i8, ptr %hdr, i64 16
  ret ptr %payload
}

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
