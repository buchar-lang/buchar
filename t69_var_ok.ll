; ModuleID = 'bucle-module'
source_filename = "bucle-module"

@.str.nl = private unnamed_addr constant [2 x i8] c"\0A\00", align 1
@.fmt.buchar.i64.noeol = private unnamed_addr constant [5 x i8] c"%lld\00", align 1

define i64 @main() {
entry:
  %0 = alloca i64, i64 4, align 8
  %1 = getelementptr inbounds i64, ptr %0, i64 0
  store i64 1, ptr %1, align 4
  %2 = getelementptr inbounds i64, ptr %0, i64 1
  store i64 2, ptr %2, align 4
  %3 = getelementptr inbounds i64, ptr %0, i64 2
  store i64 3, ptr %3, align 4
  %4 = getelementptr inbounds i64, ptr %0, i64 3
  store i64 4, ptr %4, align 4
  %5 = getelementptr inbounds i64, ptr %0, i64 0
  %6 = load i64, ptr %5, align 4
  store i64 99, ptr %5, align 4
  %7 = getelementptr inbounds i64, ptr %0, i64 0
  %8 = load i64, ptr %7, align 4
  call void @buchar_print_i64_noeol(i64 %8)
  call void @write_newline()
  ret i64 0
}

define void @buchar_print_i64_noeol(i64 %0) {
entry:
  %1 = call i32 (ptr, ...) @printf(ptr @.fmt.buchar.i64.noeol, i64 %0)
  ret void
}

define void @write_newline() {
entry:
  %0 = call i32 (ptr, ...) @printf(ptr @.str.nl)
  ret void
}

declare i32 @printf(ptr, ...)
