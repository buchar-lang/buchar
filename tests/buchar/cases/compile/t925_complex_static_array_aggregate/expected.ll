; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

@__bucle.src.13.global_values = local_unnamed_addr global [2 x { double, double }] zeroinitializer, align 32
@.str.30 = private unnamed_addr constant [13 x i8] c"array index \00", align 1
@.str.31 = private unnamed_addr constant [19 x i8] c" out of range [0, \00", align 1
@.str.38 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@.str.39 = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@.str.1.43 = private unnamed_addr constant [3 x i8] c"%g\00", align 1
@.str.2.44 = private unnamed_addr constant [4 x i8] c"%+g\00", align 1
@str = private unnamed_addr constant [2 x i8] c")\00", align 1

; Function Attrs: nofree nounwind uwtable
define noundef i64 @main() local_unnamed_addr #0 {
entry:
  store <4 x double> <double 1.000000e+00, double 0.000000e+00, double 2.000000e+00, double 3.000000e+00>, ptr @__bucle.src.13.global_values, align 32
  %0 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.43, double noundef 1.000000e+00) #6
  %1 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.44, double noundef 0.000000e+00) #6
  %putchar.i.i = tail call i32 @putchar(i32 105)
  %putchar.i188.i = tail call i32 @putchar(i32 10)
  %.unpack136.i = load double, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.13.global_values, i64 16), align 16
  %.unpack137.i = load double, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.13.global_values, i64 24), align 8
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.43, double noundef %.unpack136.i) #6
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.44, double noundef %.unpack137.i) #6
  %putchar.i189.i = tail call i32 @putchar(i32 105)
  %putchar.i190.i = tail call i32 @putchar(i32 10)
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.43, double noundef 4.000000e+00) #6
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.44, double noundef 5.000000e+00) #6
  %putchar.i191.i = tail call i32 @putchar(i32 105)
  %putchar.i192.i = tail call i32 @putchar(i32 10)
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.43, double noundef 6.000000e+00) #6
  %7 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.44, double noundef 0.000000e+00) #6
  %putchar.i193.i = tail call i32 @putchar(i32 105)
  %putchar.i194.i = tail call i32 @putchar(i32 10)
  %8 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.43, double noundef 7.000000e+00) #6
  %9 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.44, double noundef 0.000000e+00) #6
  %putchar.i195.i = tail call i32 @putchar(i32 105)
  %putchar.i196.i = tail call i32 @putchar(i32 10)
  %10 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.43, double noundef 4.000000e+00) #6
  %11 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.44, double noundef 5.000000e+00) #6
  %putchar.i197.i = tail call i32 @putchar(i32 105)
  %putchar.i198.i = tail call i32 @putchar(i32 10)
  %12 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.43, double noundef 8.000000e+00) #6
  %13 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.44, double noundef 9.000000e+00) #6
  %putchar.i199.i = tail call i32 @putchar(i32 105)
  %putchar.i200.i = tail call i32 @putchar(i32 10)
  %14 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.43, double noundef 2.000000e+00) #6
  %15 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.44, double noundef 0.000000e+00) #6
  %putchar.i201.i = tail call i32 @putchar(i32 105)
  %putchar.i202.i = tail call i32 @putchar(i32 10)
  %16 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.43, double noundef 3.000000e+00) #6
  %17 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.44, double noundef 0.000000e+00) #6
  %putchar.i203.i = tail call i32 @putchar(i32 105)
  %putchar.i204.i = tail call i32 @putchar(i32 10)
  %18 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.43, double noundef 6.000000e+00) #6
  %19 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.44, double noundef 6.000000e+00) #6
  %putchar.i205.i = tail call i32 @putchar(i32 105)
  %putchar.i206.i = tail call i32 @putchar(i32 10)
  %20 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.43, double noundef 7.000000e+00) #6
  %21 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.44, double noundef 0.000000e+00) #6
  %putchar.i207.i = tail call i32 @putchar(i32 105)
  %putchar.i208.i = tail call i32 @putchar(i32 10)
  %22 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.43, double noundef 1.200000e+01) #6
  %23 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.44, double noundef 0.000000e+00) #6
  %putchar.i209.i = tail call i32 @putchar(i32 105)
  %putchar.i210.i = tail call i32 @putchar(i32 10)
  %24 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.43, double noundef 1.300000e+01) #6
  %25 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.44, double noundef 1.400000e+01) #6
  %putchar.i211.i = tail call i32 @putchar(i32 105)
  %putchar.i212.i = tail call i32 @putchar(i32 10)
  %26 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.43, double noundef 0.000000e+00) #6
  %27 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.44, double noundef 0.000000e+00) #6
  %putchar.i213.i = tail call i32 @putchar(i32 105)
  %putchar.i214.i = tail call i32 @putchar(i32 10)
  %28 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.43, double noundef 0.000000e+00) #6
  %29 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.44, double noundef 0.000000e+00) #6
  %putchar.i215.i = tail call i32 @putchar(i32 105)
  %putchar.i216.i = tail call i32 @putchar(i32 10)
  %30 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.43, double noundef 4.000000e+00) #6
  %31 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.44, double noundef 5.000000e+00) #6
  %putchar.i217.i = tail call i32 @putchar(i32 105)
  %putchar.i218.i = tail call i32 @putchar(i32 10)
  %32 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.43, double noundef 6.000000e+00) #6
  %33 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.44, double noundef 0.000000e+00) #6
  %putchar.i217.1.i = tail call i32 @putchar(i32 105)
  %putchar.i218.1.i = tail call i32 @putchar(i32 10)
  %34 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.43, double noundef 7.000000e+00) #6
  %35 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.44, double noundef 0.000000e+00) #6
  %putchar.i217.2.i = tail call i32 @putchar(i32 105)
  %putchar.i218.2.i = tail call i32 @putchar(i32 10)
  %36 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.38, i64 noundef 0) #6
  %putchar.i = tail call i32 @putchar(i32 10)
  ret i64 0
}

; Function Attrs: nofree nounwind uwtable
define void @write_newline() local_unnamed_addr #0 {
entry:
  %putchar = tail call i32 @putchar(i32 10)
  ret void
}

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #1

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_i64_noeol(i64 noundef %0) local_unnamed_addr #2 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.38, i64 noundef %0) #6
  ret void
}

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #3

; Function Attrs: cold nofree noreturn nounwind uwtable
define internal fastcc void @buchar_array_oob(i64 noundef %0, i64 noundef %1) unnamed_addr #4 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.39, ptr noundef nonnull @.str.30) #6
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.38, i64 noundef %0) #6
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.39, ptr noundef nonnull @.str.31) #6
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.38, i64 noundef %1) #6
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #7
  unreachable
}

; Function Attrs: nofree nounwind uwtable
define dso_local range(i64 0, 9223372036854775807) i64 @buchar_array_index(i64 noundef returned %0, i64 noundef %1) local_unnamed_addr #2 {
  %3 = icmp sgt i64 %0, -1
  %4 = icmp slt i64 %0, %1
  %5 = and i1 %3, %4
  br i1 %5, label %7, label %6

6:                                                ; preds = %2
  tail call fastcc void @buchar_array_oob(i64 noundef %0, i64 noundef %1)
  unreachable

7:                                                ; preds = %2
  ret i64 %0
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_complex_noeol(double noundef %0, double noundef %1) local_unnamed_addr #2 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.43, double noundef %0) #6
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.44, double noundef %1) #6
  %putchar = tail call i32 @putchar(i32 105)
  ret void
}

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #5

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #5

attributes #0 = { nofree nounwind uwtable }
attributes #1 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #2 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #3 = { nofree noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #4 = { cold nofree noreturn nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #5 = { nofree nounwind }
attributes #6 = { nounwind }
attributes #7 = { cold noreturn nounwind }

!llvm.dbg.cu = !{!0, !2}
!llvm.ident = !{!4}
!llvm.errno.tbaa = !{!5}
!llvm.module.flags = !{!9, !10, !11, !12, !13}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "languages/buchar/runtime\\buchar_rt.c", directory: ".")
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "languages/buchar/runtime\\buchar_complex_rt.c", directory: ".")
!4 = !{!"clang version 22.1.8"}
!5 = !{!6, !6, i64 0}
!6 = !{!"int", !7, i64 0}
!7 = !{!"omnipotent char", !8, i64 0}
!8 = !{!"Simple C/C++ TBAA"}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 1, !"wchar_size", i32 2}
!11 = !{i32 8, !"PIC Level", i32 2}
!12 = !{i32 7, !"uwtable", i32 2}
!13 = !{i32 1, !"MaxTLSAlign", i32 65536}
