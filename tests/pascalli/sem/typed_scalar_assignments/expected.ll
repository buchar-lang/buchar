; ModuleID = 'bucle-module'
source_filename = "bucle-module"

%BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }
%PascalString = type { i64, i64, ptr }
%BucleArcHeader = type { i64, i32, i32 }

@.str.lit.6 = private unnamed_addr constant [6 x i8] c"Hello\00", align 1
@.fmt.f64 = private unnamed_addr constant [3 x i8] c"%g\00", align 1
@.fmt.bool = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@.str.true = private unnamed_addr constant [5 x i8] c"true\00", align 1
@.str.false = private unnamed_addr constant [6 x i8] c"false\00", align 1
@.fmt.cstr = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@.str.nl = private unnamed_addr constant [2 x i8] c"\0A\00", align 1
@kPascalStringTypeId = internal global i32 0
@.str.pascal_typename = private unnamed_addr constant [7 x i8] c"string\00", align 1
@kPascalStringDesc = internal constant %BucleArcTypeDesc { ptr @.str.pascal_typename, i64 24, ptr @pascal_string_arc_destructor, ptr null, ptr null, ptr null }
@bucle_arc_registry = internal global [64 x ptr] zeroinitializer
@bucle_arc_count = internal global i32 1

define i32 @main() {
entry:
  call void @pascal_strings_init()
  %0 = alloca double, align 8
  %1 = alloca ptr, align 8
  store ptr null, ptr %1, align 8
  %2 = alloca i1, align 1
  store double 3.500000e+00, ptr %0, align 8
  %3 = call ptr @pascal_string_from_literal(ptr @.str.lit.6, i64 5)
  %4 = load ptr, ptr %1, align 8
  call void @pascal_string_free(ptr %4)
  %5 = call ptr @pascal_string_copy_heap(ptr %3)
  store ptr %5, ptr %1, align 8
  store i1 true, ptr %2, align 1
  %6 = load double, ptr %0, align 8
  call void @write_f64(double %6)
  call void @write_newline()
  %7 = load ptr, ptr %1, align 8
  call void @write_cstr(ptr %7)
  call void @write_newline()
  %8 = load i1, ptr %2, align 1
  call void @write_bool(i1 %8)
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

define void @pascal_string_free(ptr %0) {
entry:
  call void @bucle_arc_release(ptr %0)
  ret void
}

define ptr @pascal_string_copy_heap(ptr %0) {
entry:
  %1 = call ptr @bucle_arc_retain(ptr %0)
  ret ptr %1
}

define void @write_f64(double %0) {
entry:
  %1 = call i32 (ptr, ...) @printf(ptr @.fmt.f64, double %0)
  ret void
}

define void @write_newline() {
entry:
  %0 = call i32 (ptr, ...) @printf(ptr @.str.nl)
  ret void
}

define void @write_cstr(ptr %0) {
entry:
  %1 = getelementptr inbounds nuw %PascalString, ptr %0, i32 0, i32 2
  %data = load ptr, ptr %1, align 8
  %2 = call i32 (ptr, ...) @printf(ptr @.fmt.cstr, ptr %data)
  ret void
}

define void @write_bool(i1 %0) {
entry:
  %1 = select i1 %0, ptr @.str.true, ptr @.str.false
  %2 = call i32 (ptr, ...) @printf(ptr @.fmt.bool, ptr %1)
  ret void
}

declare i32 @printf(ptr, ...)

define void @bucle_arc_release(ptr %0) {
entry:
  %1 = icmp eq ptr %0, null
  br i1 %1, label %exit, label %do_release

do_release:                                       ; preds = %entry
  %hdr = getelementptr i8, ptr %0, i64 -16
  %rcp = getelementptr inbounds nuw %BucleArcHeader, ptr %hdr, i32 0, i32 0
  %rc = load i64, ptr %rcp, align 4
  %rc1 = sub i64 %rc, 1
  store i64 %rc1, ptr %rcp, align 4
  %2 = icmp eq i64 %rc1, 0
  br i1 %2, label %do_free, label %exit

do_free:                                          ; preds = %do_release
  %tidp = getelementptr inbounds nuw %BucleArcHeader, ptr %hdr, i32 0, i32 1
  %tid = load i32, ptr %tidp, align 4
  %idx = sext i32 %tid to i64
  %slot = getelementptr inbounds [64 x ptr], ptr @bucle_arc_registry, i32 0, i64 %idx
  %desc = load ptr, ptr %slot, align 8
  %dtorp = getelementptr inbounds nuw %BucleArcTypeDesc, ptr %desc, i32 0, i32 2
  %dtor = load ptr, ptr %dtorp, align 8
  %3 = icmp eq ptr %dtor, null
  br i1 %3, label %skip_dtor, label %call_dtor

call_dtor:                                        ; preds = %do_free
  call void %dtor(ptr %0)
  br label %skip_dtor

skip_dtor:                                        ; preds = %call_dtor, %do_free
  call void @free(ptr %hdr)
  br label %exit

exit:                                             ; preds = %skip_dtor, %do_release, %entry
  ret void
}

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

define ptr @bucle_arc_retain(ptr %0) {
entry:
  %1 = icmp eq ptr %0, null
  br i1 %1, label %exit, label %do_retain

do_retain:                                        ; preds = %entry
  %hdr = getelementptr i8, ptr %0, i64 -16
  %rcp = getelementptr inbounds nuw %BucleArcHeader, ptr %hdr, i32 0, i32 0
  %rc = load i64, ptr %rcp, align 4
  %2 = add i64 %rc, 1
  store i64 %2, ptr %rcp, align 4
  br label %exit

exit:                                             ; preds = %do_retain, %entry
  ret ptr %0
}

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
