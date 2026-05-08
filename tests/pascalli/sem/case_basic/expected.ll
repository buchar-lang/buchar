; ModuleID = 'bucle-module'
source_filename = "bucle-module"

@.fmt.i64 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@.str.nl = private unnamed_addr constant [2 x i8] c"\0A\00", align 1

define i32 @main() {
entry:
  %0 = alloca i64, align 8
  store i64 2, ptr %0, align 4
  %1 = load i64, ptr %0, align 4
  br label %case.check5

case.merge0:                                      ; preds = %case.body4, %case.body3, %case.body2, %case.otherwise1
  ret i32 0

case.otherwise1:                                  ; preds = %case.check7
  call void @write_i64(i64 0)
  call void @write_newline()
  br label %case.merge0

case.body2:                                       ; preds = %case.check5
  call void @write_i64(i64 1)
  call void @write_newline()
  br label %case.merge0

case.body3:                                       ; preds = %case.check6
  call void @write_i64(i64 2)
  call void @write_newline()
  br label %case.merge0

case.body4:                                       ; preds = %case.check7
  call void @write_i64(i64 3)
  call void @write_newline()
  br label %case.merge0

case.check5:                                      ; preds = %entry
  %2 = icmp eq i64 %1, 1
  br i1 %2, label %case.body2, label %case.check6

case.check6:                                      ; preds = %case.check5
  %3 = icmp eq i64 %1, 2
  br i1 %3, label %case.body3, label %case.check7

case.check7:                                      ; preds = %case.check6
  %4 = icmp eq i64 %1, 3
  br i1 %4, label %case.body4, label %case.otherwise1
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
