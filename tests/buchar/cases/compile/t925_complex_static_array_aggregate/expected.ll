; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

@__bucle.src.13.global_values = local_unnamed_addr global [2 x { double, double }] zeroinitializer
@.str.36 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@.str.1.41 = private unnamed_addr constant [3 x i8] c"%g\00", align 1
@.str.2.42 = private unnamed_addr constant [4 x i8] c"%+g\00", align 1

; Function Attrs: nofree nounwind uwtable
define noundef i64 @main() local_unnamed_addr #0 {
entry:
  store double 1.000000e+00, ptr @__bucle.src.13.global_values, align 16
  store double 0.000000e+00, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.13.global_values, i64 8), align 8
  store double 2.000000e+00, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.13.global_values, i64 16), align 16
  store double 3.000000e+00, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.13.global_values, i64 24), align 8
  %0 = tail call i64 @__bucle.src.15.exercise_arrays()
  %1 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.36, i64 noundef 0) #4
  %putchar.i = tail call i32 @putchar(i32 10)
  ret i64 0
}

; Function Attrs: nofree nounwind uwtable
define noundef i64 @__bucle.src.15.exercise_arrays() local_unnamed_addr #0 {
entry:
  %.unpack = load double, ptr @__bucle.src.13.global_values, align 16
  %.unpack137 = load double, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.13.global_values, i64 8), align 8
  %0 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack) #4
  %1 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack137) #4
  %putchar.i = tail call i32 @putchar(i32 105)
  %putchar.i190 = tail call i32 @putchar(i32 10)
  %.unpack138 = load double, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.13.global_values, i64 16), align 16
  %.unpack139 = load double, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.13.global_values, i64 24), align 8
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack138) #4
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack139) #4
  %putchar.i191 = tail call i32 @putchar(i32 105)
  %putchar.i192 = tail call i32 @putchar(i32 10)
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef 4.000000e+00) #4
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef 5.000000e+00) #4
  %putchar.i193 = tail call i32 @putchar(i32 105)
  %putchar.i194 = tail call i32 @putchar(i32 10)
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef 6.000000e+00) #4
  %7 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef 0.000000e+00) #4
  %putchar.i195 = tail call i32 @putchar(i32 105)
  %putchar.i196 = tail call i32 @putchar(i32 10)
  %8 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef 7.000000e+00) #4
  %9 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef 0.000000e+00) #4
  %putchar.i197 = tail call i32 @putchar(i32 105)
  %putchar.i198 = tail call i32 @putchar(i32 10)
  %10 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef 4.000000e+00) #4
  %11 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef 5.000000e+00) #4
  %putchar.i199 = tail call i32 @putchar(i32 105)
  %putchar.i200 = tail call i32 @putchar(i32 10)
  %12 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef 8.000000e+00) #4
  %13 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef 9.000000e+00) #4
  %putchar.i201 = tail call i32 @putchar(i32 105)
  %putchar.i202 = tail call i32 @putchar(i32 10)
  %14 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef 2.000000e+00) #4
  %15 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef 0.000000e+00) #4
  %putchar.i203 = tail call i32 @putchar(i32 105)
  %putchar.i204 = tail call i32 @putchar(i32 10)
  %16 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef 3.000000e+00) #4
  %17 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef 0.000000e+00) #4
  %putchar.i205 = tail call i32 @putchar(i32 105)
  %putchar.i206 = tail call i32 @putchar(i32 10)
  %18 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef 6.000000e+00) #4
  %19 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef 6.000000e+00) #4
  %putchar.i207 = tail call i32 @putchar(i32 105)
  %putchar.i208 = tail call i32 @putchar(i32 10)
  %20 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef 7.000000e+00) #4
  %21 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef 0.000000e+00) #4
  %putchar.i209 = tail call i32 @putchar(i32 105)
  %putchar.i210 = tail call i32 @putchar(i32 10)
  %22 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef 1.200000e+01) #4
  %23 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef 0.000000e+00) #4
  %putchar.i211 = tail call i32 @putchar(i32 105)
  %putchar.i212 = tail call i32 @putchar(i32 10)
  %24 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef 1.300000e+01) #4
  %25 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef 1.400000e+01) #4
  %putchar.i213 = tail call i32 @putchar(i32 105)
  %putchar.i214 = tail call i32 @putchar(i32 10)
  %26 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef 0.000000e+00) #4
  %27 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef 0.000000e+00) #4
  %putchar.i215 = tail call i32 @putchar(i32 105)
  %putchar.i216 = tail call i32 @putchar(i32 10)
  %28 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef 0.000000e+00) #4
  %29 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef 0.000000e+00) #4
  %putchar.i217 = tail call i32 @putchar(i32 105)
  %putchar.i218 = tail call i32 @putchar(i32 10)
  %30 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef 4.000000e+00) #4
  %31 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef 5.000000e+00) #4
  %putchar.i219 = tail call i32 @putchar(i32 105)
  %putchar.i220 = tail call i32 @putchar(i32 10)
  %32 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef 6.000000e+00) #4
  %33 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef 0.000000e+00) #4
  %putchar.i219.1 = tail call i32 @putchar(i32 105)
  %putchar.i220.1 = tail call i32 @putchar(i32 10)
  %34 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef 7.000000e+00) #4
  %35 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef 0.000000e+00) #4
  %putchar.i219.2 = tail call i32 @putchar(i32 105)
  %putchar.i220.2 = tail call i32 @putchar(i32 10)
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
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.36, i64 noundef %0) #4
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_complex_noeol(double noundef %0, double noundef %1) local_unnamed_addr #2 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %0) #4
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %1) #4
  %putchar = tail call i32 @putchar(i32 105)
  ret void
}

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #3

attributes #0 = { nofree nounwind uwtable }
attributes #1 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #2 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #3 = { nofree nounwind }
attributes #4 = { nounwind }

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
