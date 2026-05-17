; ModuleID = 'bucle-module'
source_filename = "bucle-module"

%PascalString = type { i64, i64, ptr }

@.str.lit.5 = private unnamed_addr constant [13 x i8] c"inner result\00", align 1
@.fmt.cstr = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@.str.nl = private unnamed_addr constant [2 x i8] c"\0A\00", align 1

define i32 @main() {
entry:
  %0 = alloca ptr, align 8
  store ptr null, ptr %0, align 8
  %1 = call ptr @Outer()
  %2 = load ptr, ptr %0, align 8
  call void @pascal_string_free(ptr %2)
  %3 = call ptr @pascal_string_copy_heap(ptr %1)
  store ptr %3, ptr %0, align 8
  %4 = load ptr, ptr %0, align 8
  call void @write_cstr(ptr %4)
  call void @write_newline()
  ret i32 0
}

define ptr @Inner() {
entry:
  %0 = alloca ptr, align 8
  store ptr null, ptr %0, align 8
  %1 = call ptr @pascal_string_from_literal(ptr @.str.lit.5, i64 12)
  %2 = load ptr, ptr %0, align 8
  call void @pascal_string_free(ptr %2)
  %3 = call ptr @pascal_string_copy_heap(ptr %1)
  store ptr %3, ptr %0, align 8
  %4 = load ptr, ptr %0, align 8
  ret ptr %4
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
  %1 = icmp eq ptr %0, null
  br i1 %1, label %exit, label %do_free

do_free:                                          ; preds = %entry
  %2 = getelementptr inbounds nuw %PascalString, ptr %0, i32 0, i32 2
  %data = load ptr, ptr %2, align 8
  call void @free(ptr %data)
  call void @free(ptr %0)
  br label %exit

exit:                                             ; preds = %do_free, %entry
  ret void
}

define ptr @pascal_string_copy_heap(ptr %0) {
entry:
  %1 = call ptr @pascal_string_copy(ptr %0, i64 1, i64 9223372036854775807)
  ret ptr %1
}

define ptr @Outer() {
entry:
  %0 = alloca ptr, align 8
  store ptr null, ptr %0, align 8
  %1 = call ptr @Inner()
  %2 = load ptr, ptr %0, align 8
  call void @pascal_string_free(ptr %2)
  %3 = call ptr @pascal_string_copy_heap(ptr %1)
  store ptr %3, ptr %0, align 8
  %4 = load ptr, ptr %0, align 8
  ret ptr %4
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

declare i32 @printf(ptr, ...)

declare void @free(ptr)

define internal ptr @pascal_string_alloc(i64 %0) {
entry:
  %s = call ptr @malloc(i64 24)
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

declare ptr @malloc(i64)
