; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

@__bucle.src.4.zero = local_unnamed_addr global double 0.000000e+00
@__bucle.src.2.pz = local_unnamed_addr global double 0.000000e+00
@__bucle.src.2.nz = local_unnamed_addr global double 0.000000e+00
@__bucle.src.3.big = local_unnamed_addr constant double 2.500000e+00
@__bucle.src.3.inf = local_unnamed_addr global double 0.000000e+00
@__bucle.src.1.z = local_unnamed_addr global { double, double } zeroinitializer
@__bucle.src.1.s = local_unnamed_addr global { double, double } zeroinitializer
@.str.1.41 = private unnamed_addr constant [3 x i8] c"%g\00", align 1
@.str.2.42 = private unnamed_addr constant [4 x i8] c"%+g\00", align 1

; Function Attrs: nofree nounwind uwtable
define noundef i64 @main() local_unnamed_addr #0 {
entry:
  store double 0.000000e+00, ptr @__bucle.src.4.zero, align 8
  store double 0.000000e+00, ptr @__bucle.src.2.pz, align 8
  store double -0.000000e+00, ptr @__bucle.src.2.nz, align 8
  store double 0x7FF0000000000000, ptr @__bucle.src.3.inf, align 8
  %0 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef -0.000000e+00) #6
  %putchar.i = tail call i32 @putchar(i32 32)
  %1 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef 0xFFF0000000000000) #6
  %putchar.i45 = tail call i32 @putchar(i32 32)
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef -0.000000e+00) #6
  %putchar.i46 = tail call i32 @putchar(i32 32)
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef 0xFFF0000000000000) #6
  %putchar.i47 = tail call i32 @putchar(i32 10)
  %4 = load double, ptr @__bucle.src.2.nz, align 8
  %5 = fneg double %4
  %6 = fdiv double -1.000000e+00, %4
  %7 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %5) #6
  %putchar.i48 = tail call i32 @putchar(i32 32)
  %8 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %6) #6
  %putchar.i49 = tail call i32 @putchar(i32 32)
  %9 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %5) #6
  %putchar.i50 = tail call i32 @putchar(i32 32)
  %10 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %6) #6
  %putchar.i51 = tail call i32 @putchar(i32 10)
  %11 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef -2.500000e+00) #6
  %putchar.i52 = tail call i32 @putchar(i32 32)
  %12 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef -4.000000e-01) #6
  %putchar.i53 = tail call i32 @putchar(i32 32)
  %13 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef -2.500000e+00) #6
  %putchar.i54 = tail call i32 @putchar(i32 10)
  %14 = load double, ptr @__bucle.src.3.inf, align 8
  %15 = fneg double %14
  %16 = fdiv double -1.000000e+00, %14
  %17 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %15) #6
  %putchar.i55 = tail call i32 @putchar(i32 32)
  %18 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %16) #6
  %putchar.i56 = tail call i32 @putchar(i32 32)
  %19 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %15) #6
  %putchar.i57 = tail call i32 @putchar(i32 10)
  %20 = load double, ptr @__bucle.src.2.pz, align 8
  %21 = fneg double %20
  %22 = fdiv double -1.000000e+00, %20
  %23 = load double, ptr @__bucle.src.2.nz, align 8
  %24 = fdiv double -1.000000e+00, %23
  %25 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %21) #6
  %putchar.i58 = tail call i32 @putchar(i32 32)
  %26 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %22) #6
  %putchar.i59 = tail call i32 @putchar(i32 32)
  %27 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %24) #6
  %putchar.i60 = tail call i32 @putchar(i32 10)
  %28 = load double, ptr @__bucle.src.2.pz, align 8
  %29 = fneg double %28
  %30 = fdiv double -1.000000e+00, %28
  %31 = load double, ptr @__bucle.src.2.nz, align 8
  %32 = fdiv double -1.000000e+00, %31
  %33 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %29) #6
  %putchar.i61 = tail call i32 @putchar(i32 32)
  %34 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %30) #6
  %putchar.i62 = tail call i32 @putchar(i32 32)
  %35 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %32) #6
  %putchar.i63 = tail call i32 @putchar(i32 10)
  %36 = load double, ptr @__bucle.src.2.pz, align 8
  %37 = fneg double %36
  store double %37, ptr @__bucle.src.1.z, align 8
  store double %37, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.z, i64 8), align 8
  %38 = fdiv double -1.000000e+00, %36
  %39 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %37) #6
  %40 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %37) #6
  %putchar.i64 = tail call i32 @putchar(i32 105)
  %putchar.i65 = tail call i32 @putchar(i32 32)
  %41 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %38) #6
  %putchar.i66 = tail call i32 @putchar(i32 32)
  %42 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %38) #6
  %putchar.i67 = tail call i32 @putchar(i32 10)
  %43 = load double, ptr @__bucle.src.2.pz, align 8
  %44 = fneg double %43
  store double %44, ptr @__bucle.src.1.s, align 8
  store double %44, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.s, i64 8), align 8
  %45 = fdiv double -1.000000e+00, %43
  %46 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %44) #6
  %47 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %44) #6
  %putchar.i68 = tail call i32 @putchar(i32 105)
  %putchar.i69 = tail call i32 @putchar(i32 32)
  %48 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %45) #6
  %putchar.i70 = tail call i32 @putchar(i32 32)
  %49 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %45) #6
  %putchar.i71 = tail call i32 @putchar(i32 10)
  ret i64 0
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define double @__bucle.src.6.negate(double %0) local_unnamed_addr #1 {
entry:
  %1 = fneg double %0
  ret double %1
}

; Function Attrs: nofree nounwind uwtable
define void @write_newline() local_unnamed_addr #0 {
entry:
  %putchar = tail call i32 @putchar(i32 10)
  ret void
}

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #2

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_f64_noeol(double noundef %0) local_unnamed_addr #3 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %0) #6
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_sep() local_unnamed_addr #3 {
  %putchar = tail call i32 @putchar(i32 32)
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_complex_noeol(double noundef %0, double noundef %1) local_unnamed_addr #3 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %0) #6
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %1) #6
  %putchar = tail call i32 @putchar(i32 105)
  ret void
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef double @buchar_complex_real(double noundef returned %0, double noundef %1) local_unnamed_addr #4 {
  ret double %0
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef double @buchar_complex_imag(double noundef %0, double noundef returned %1) local_unnamed_addr #4 {
  ret double %1
}

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #5

attributes #0 = { nofree nounwind uwtable }
attributes #1 = { mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable }
attributes #2 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #3 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #4 = { mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #5 = { nofree nounwind }
attributes #6 = { nounwind }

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
