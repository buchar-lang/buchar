; ModuleID = 'bucle-module'
source_filename = "bucle-module"

%BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }
%PascalString = type { i64, i64, ptr }
%BucleArcHeader = type { i64, i32, i32 }

@.str.lit.4 = private unnamed_addr constant [6 x i8] c"Hello\00", align 1
@.str.lit.12 = private unnamed_addr constant [6 x i8] c"Hello\00", align 1
@.str.lit.15 = private unnamed_addr constant [8 x i8] c", world\00", align 1
@.str.lit.22 = private unnamed_addr constant [13 x i8] c"Hello, world\00", align 1
@.str.lit.31 = private unnamed_addr constant [13 x i8] c"Hello, world\00", align 1
@.str.lit.40 = private unnamed_addr constant [6 x i8] c"world\00", align 1
@.str.lit.43 = private unnamed_addr constant [13 x i8] c"Hello, world\00", align 1
@.str.lit.48 = private unnamed_addr constant [4 x i8] c"xyz\00", align 1
@.str.lit.51 = private unnamed_addr constant [13 x i8] c"Hello, world\00", align 1
@.fmt.i64 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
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
  %0 = alloca ptr, align 8
  store ptr null, ptr %0, align 8
  %1 = alloca i64, align 8
  %2 = call ptr @pascal_string_from_literal(ptr @.str.lit.4, i64 5)
  %3 = load ptr, ptr %0, align 8
  call void @pascal_string_free(ptr %3)
  %4 = call ptr @pascal_string_copy_heap(ptr %2)
  store ptr %4, ptr %0, align 8
  %5 = load ptr, ptr %0, align 8
  %6 = call i64 @pascal_string_length(ptr %5)
  store i64 %6, ptr %1, align 4
  %7 = load i64, ptr %1, align 4
  call void @write_i64(i64 %7)
  call void @write_newline()
  %8 = call ptr @pascal_string_from_literal(ptr @.str.lit.12, i64 5)
  %9 = call ptr @pascal_string_from_literal(ptr @.str.lit.15, i64 7)
  %10 = call ptr @pascal_string_concat(ptr %8, ptr %9)
  %11 = load ptr, ptr %0, align 8
  call void @pascal_string_free(ptr %11)
  %12 = call ptr @pascal_string_copy_heap(ptr %10)
  store ptr %12, ptr %0, align 8
  %13 = load ptr, ptr %0, align 8
  call void @write_cstr(ptr %13)
  call void @write_newline()
  %14 = call ptr @pascal_string_from_literal(ptr @.str.lit.22, i64 12)
  %15 = call ptr @pascal_string_copy(ptr %14, i64 1, i64 5)
  %16 = load ptr, ptr %0, align 8
  call void @pascal_string_free(ptr %16)
  %17 = call ptr @pascal_string_copy_heap(ptr %15)
  store ptr %17, ptr %0, align 8
  %18 = load ptr, ptr %0, align 8
  call void @write_cstr(ptr %18)
  call void @write_newline()
  %19 = call ptr @pascal_string_from_literal(ptr @.str.lit.31, i64 12)
  %20 = call ptr @pascal_string_copy(ptr %19, i64 8, i64 5)
  %21 = load ptr, ptr %0, align 8
  call void @pascal_string_free(ptr %21)
  %22 = call ptr @pascal_string_copy_heap(ptr %20)
  store ptr %22, ptr %0, align 8
  %23 = load ptr, ptr %0, align 8
  call void @write_cstr(ptr %23)
  call void @write_newline()
  %24 = call ptr @pascal_string_from_literal(ptr @.str.lit.40, i64 5)
  %25 = call ptr @pascal_string_from_literal(ptr @.str.lit.43, i64 12)
  %26 = call i64 @pascal_string_pos(ptr %24, ptr %25)
  store i64 %26, ptr %1, align 4
  %27 = load i64, ptr %1, align 4
  call void @write_i64(i64 %27)
  call void @write_newline()
  %28 = call ptr @pascal_string_from_literal(ptr @.str.lit.48, i64 3)
  %29 = call ptr @pascal_string_from_literal(ptr @.str.lit.51, i64 12)
  %30 = call i64 @pascal_string_pos(ptr %28, ptr %29)
  store i64 %30, ptr %1, align 4
  %31 = load i64, ptr %1, align 4
  call void @write_i64(i64 %31)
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

define i64 @pascal_string_length(ptr %0) {
entry:
  %1 = getelementptr inbounds nuw %PascalString, ptr %0, i32 0, i32 0
  %2 = load i64, ptr %1, align 4
  ret i64 %2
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

define ptr @pascal_string_concat(ptr %0, ptr %1) {
entry:
  %2 = getelementptr inbounds nuw %PascalString, ptr %0, i32 0, i32 0
  %alen = load i64, ptr %2, align 4
  %3 = getelementptr inbounds nuw %PascalString, ptr %1, i32 0, i32 0
  %blen = load i64, ptr %3, align 4
  %newlen = add i64 %alen, %blen
  %r = call ptr @pascal_string_alloc(i64 %newlen)
  %4 = getelementptr inbounds nuw %PascalString, ptr %r, i32 0, i32 2
  %rdata = load ptr, ptr %4, align 8
  %5 = getelementptr inbounds nuw %PascalString, ptr %0, i32 0, i32 2
  %adata = load ptr, ptr %5, align 8
  %6 = call ptr @memcpy(ptr %rdata, ptr %adata, i64 %alen)
  %rdata2 = getelementptr i8, ptr %rdata, i64 %alen
  %7 = getelementptr inbounds nuw %PascalString, ptr %1, i32 0, i32 2
  %bdata = load ptr, ptr %7, align 8
  %8 = call ptr @memcpy(ptr %rdata2, ptr %bdata, i64 %blen)
  %term = getelementptr i8, ptr %rdata, i64 %newlen
  store i8 0, ptr %term, align 1
  %9 = getelementptr inbounds nuw %PascalString, ptr %r, i32 0, i32 0
  store i64 %newlen, ptr %9, align 4
  ret ptr %r
}

define void @write_cstr(ptr %0) {
entry:
  %1 = getelementptr inbounds nuw %PascalString, ptr %0, i32 0, i32 2
  %data = load ptr, ptr %1, align 8
  %2 = call i32 (ptr, ...) @printf(ptr @.fmt.cstr, ptr %data)
  ret void
}

define internal ptr @pascal_string_copy(ptr %0, i64 %1, i64 %2) {
entry:
  %3 = getelementptr inbounds nuw %PascalString, ptr %0, i32 0, i32 0
  %srclen = load i64, ptr %3, align 4
  %start = sub i64 %1, 1
  %avail = sub i64 %srclen, %start
  %usecount = icmp sle i64 %2, %avail
  %actual = select i1 %usecount, i64 %2, i64 %avail
  %neg = icmp slt i64 %actual, 0
  %safe = select i1 %neg, i64 0, i64 %actual
  %r = call ptr @pascal_string_alloc(i64 %safe)
  %4 = getelementptr inbounds nuw %PascalString, ptr %0, i32 0, i32 2
  %sdata = load ptr, ptr %4, align 8
  %src = getelementptr i8, ptr %sdata, i64 %start
  %5 = getelementptr inbounds nuw %PascalString, ptr %r, i32 0, i32 2
  %rdata = load ptr, ptr %5, align 8
  %6 = call ptr @memcpy(ptr %rdata, ptr %src, i64 %safe)
  %term = getelementptr i8, ptr %rdata, i64 %safe
  store i8 0, ptr %term, align 1
  %7 = getelementptr inbounds nuw %PascalString, ptr %r, i32 0, i32 0
  store i64 %safe, ptr %7, align 4
  ret ptr %r
}

define i64 @pascal_string_pos(ptr %0, ptr %1) {
entry:
  %2 = getelementptr inbounds nuw %PascalString, ptr %0, i32 0, i32 2
  %3 = load ptr, ptr %2, align 8
  %4 = getelementptr inbounds nuw %PascalString, ptr %1, i32 0, i32 2
  %5 = load ptr, ptr %4, align 8
  %hit = call ptr @strstr(ptr %5, ptr %3)
  %6 = icmp eq ptr %hit, null
  br i1 %6, label %miss, label %found

found:                                            ; preds = %entry
  %7 = ptrtoint ptr %hit to i64
  %8 = ptrtoint ptr %5 to i64
  %9 = sub i64 %7, %8
  %10 = add i64 %9, 1
  ret i64 %10

miss:                                             ; preds = %entry
  ret i64 0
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

declare ptr @strstr(ptr, ptr)
