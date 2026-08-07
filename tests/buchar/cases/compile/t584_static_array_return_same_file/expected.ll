; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@b = local_unnamed_addr global [3 x i64] zeroinitializer
@.fmt.buchar.i64.noeol = private unnamed_addr constant [5 x i8] c"%lld\00", align 1

; Function Attrs: nofree nounwind
define noundef i64 @main() local_unnamed_addr #0 {
entry:
  store i64 10, ptr @b, align 16
  store i64 20, ptr getelementptr inbounds nuw (i8, ptr @b, i64 8), align 8
  store i64 30, ptr getelementptr inbounds nuw (i8, ptr @b, i64 16), align 16
  %0 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.buchar.i64.noeol, i64 10)
  %putchar.i = tail call i32 @putchar(i32 10)
  %1 = load i64, ptr getelementptr inbounds nuw (i8, ptr @b, i64 8), align 8
  %2 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.buchar.i64.noeol, i64 %1)
  %putchar.i1 = tail call i32 @putchar(i32 10)
  %3 = load i64, ptr getelementptr inbounds nuw (i8, ptr @b, i64 16), align 16
  %4 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.buchar.i64.noeol, i64 %3)
  %putchar.i2 = tail call i32 @putchar(i32 10)
  ret i64 0
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: write)
define void @pick(ptr writeonly captures(none) initializes((0, 24)) %0) local_unnamed_addr #1 {
entry:
  store i64 10, ptr %0, align 1
  %.sroa.2.0..sroa_idx = getelementptr inbounds nuw i8, ptr %0, i64 8
  store i64 20, ptr %.sroa.2.0..sroa_idx, align 1
  %.sroa.3.0..sroa_idx = getelementptr inbounds nuw i8, ptr %0, i64 16
  store i64 30, ptr %.sroa.3.0..sroa_idx, align 1
  ret void
}

; Function Attrs: nofree nounwind
define void @buchar_print_i64_noeol(i64 %0) local_unnamed_addr #0 {
entry:
  %1 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.buchar.i64.noeol, i64 %0)
  ret void
}

; Function Attrs: nofree nounwind
define void @write_newline() local_unnamed_addr #0 {
entry:
  %putchar = tail call i32 @putchar(i32 10)
  ret void
}

; Function Attrs: nofree nounwind
declare noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #0

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #0

attributes #0 = { nofree nounwind }
attributes #1 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: write) }
