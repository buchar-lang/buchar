; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

@__bucle.src.1.z = local_unnamed_addr global { double, double } zeroinitializer
@.str.1 = private unnamed_addr constant [3 x i8] c"%g\00", align 1
@.str.2 = private unnamed_addr constant [4 x i8] c"%+g\00", align 1

; Function Attrs: nofree nounwind uwtable
define noundef i64 @main() local_unnamed_addr #0 {
entry:
  store double 3.000000e+00, ptr @__bucle.src.1.z, align 8
  store double 4.000000e+00, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.z, i64 8), align 8
  %0 = tail call double @hypot(double noundef 3.000000e+00, double noundef 4.000000e+00) #10
  %1 = fadd double %0, 3.000000e+00
  %2 = fmul double %1, 5.000000e-01
  %3 = tail call double @llvm.sqrt.f64(double %2)
  %4 = fmul double %3, 2.000000e+00
  %5 = fdiv double 4.000000e+00, %4
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1, double noundef %3) #11
  %7 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2, double noundef %5) #11
  %putchar.i = tail call i32 @putchar(i32 105)
  %putchar.i145 = tail call i32 @putchar(i32 10)
  %8 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1, double noundef 1.000000e+00) #11
  %9 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2, double noundef 0.000000e+00) #11
  %putchar.i146 = tail call i32 @putchar(i32 105)
  %putchar.i147 = tail call i32 @putchar(i32 10)
  %10 = tail call double @hypot(double noundef 1.000000e+00, double noundef 0.000000e+00) #10
  %11 = tail call double @log(double noundef %10) #11
  %12 = tail call double @llvm.atan2.f64(double 0.000000e+00, double 1.000000e+00)
  %13 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1, double noundef %11) #11
  %14 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2, double noundef %12) #11
  %putchar.i148 = tail call i32 @putchar(i32 105)
  %putchar.i149 = tail call i32 @putchar(i32 10)
  %15 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1, double noundef 0.000000e+00) #11
  %16 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2, double noundef 0x3FF2CD9FC44EB982) #11
  %putchar.i150 = tail call i32 @putchar(i32 105)
  %putchar.i151 = tail call i32 @putchar(i32 10)
  %17 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1, double noundef 0x3FF8B07551D9F550) #11
  %18 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2, double noundef -0.000000e+00) #11
  %putchar.i152 = tail call i32 @putchar(i32 105)
  %putchar.i153 = tail call i32 @putchar(i32 10)
  %19 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1, double noundef 0.000000e+00) #11
  %20 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2, double noundef 0x3FE85EFAB514F394) #11
  %putchar.i154 = tail call i32 @putchar(i32 105)
  %putchar.i155 = tail call i32 @putchar(i32 10)
  ret i64 0
}

; Function Attrs: nofree nounwind uwtable
define void @write_newline() local_unnamed_addr #0 {
entry:
  %putchar = tail call i32 @putchar(i32 10)
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_complex_noeol(double noundef %0, double noundef %1) local_unnamed_addr #1 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1, double noundef %0) #11
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2, double noundef %1) #11
  %putchar = tail call i32 @putchar(i32 105)
  ret void
}

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.atan2.f64(double, double) #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(none)
declare dso_local double @hypot(double noundef, double noundef) local_unnamed_addr #4

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: write) uwtable
define dso_local void @buchar_complex_sqrt(double noundef %0, double noundef %1, ptr noundef writeonly captures(none) initializes((0, 16)) %2) local_unnamed_addr #5 {
  %4 = fcmp oeq double %1, 0.000000e+00
  br i1 %4, label %5, label %16

5:                                                ; preds = %3
  %6 = fcmp olt double %0, 0.000000e+00
  br i1 %6, label %7, label %12

7:                                                ; preds = %5
  store double 0.000000e+00, ptr %2, align 8, !tbaa !12
  %8 = fneg double %0
  %9 = tail call double @llvm.sqrt.f64(double %8)
  %10 = tail call double @llvm.copysign.f64(double %9, double %1)
  %11 = getelementptr inbounds nuw i8, ptr %2, i64 8
  store double %10, ptr %11, align 8, !tbaa !12
  br label %49

12:                                               ; preds = %5
  %13 = tail call double @llvm.sqrt.f64(double %0)
  store double %13, ptr %2, align 8, !tbaa !12
  %14 = tail call double @llvm.copysign.f64(double 0.000000e+00, double %1)
  %15 = getelementptr inbounds nuw i8, ptr %2, i64 8
  store double %14, ptr %15, align 8, !tbaa !12
  br label %49

16:                                               ; preds = %3
  %17 = tail call double @llvm.fabs.f64(double %1)
  %18 = fcmp une double %17, 0x7FF0000000000000
  br i1 %18, label %21, label %19

19:                                               ; preds = %16
  store double 0x7FF0000000000000, ptr %2, align 8, !tbaa !12
  %20 = getelementptr inbounds nuw i8, ptr %2, i64 8
  store double %1, ptr %20, align 8, !tbaa !12
  br label %49

21:                                               ; preds = %16
  %22 = tail call double @llvm.fabs.f64(double %0)
  %23 = fcmp une double %22, 0x7FF0000000000000
  br i1 %23, label %31, label %24

24:                                               ; preds = %21
  %25 = fcmp ogt double %0, 0.000000e+00
  %26 = getelementptr inbounds nuw i8, ptr %2, i64 8
  br i1 %25, label %27, label %29

27:                                               ; preds = %24
  store double %0, ptr %2, align 8, !tbaa !12
  %28 = tail call double @llvm.copysign.f64(double 0.000000e+00, double %1)
  store double %28, ptr %26, align 8, !tbaa !12
  br label %49

29:                                               ; preds = %24
  store double 0.000000e+00, ptr %2, align 8, !tbaa !12
  %30 = tail call double @llvm.copysign.f64(double %0, double %1)
  store double %30, ptr %26, align 8, !tbaa !12
  br label %49

31:                                               ; preds = %21
  %32 = tail call double @hypot(double noundef %0, double noundef %1) #10
  %33 = fcmp ult double %0, 0.000000e+00
  br i1 %33, label %41, label %34

34:                                               ; preds = %31
  %35 = fadd double %0, %32
  %36 = fmul double %35, 5.000000e-01
  %37 = tail call double @llvm.sqrt.f64(double %36)
  store double %37, ptr %2, align 8, !tbaa !12
  %38 = fmul double %37, 2.000000e+00
  %39 = fdiv double %1, %38
  %40 = getelementptr inbounds nuw i8, ptr %2, i64 8
  store double %39, ptr %40, align 8, !tbaa !12
  br label %49

41:                                               ; preds = %31
  %42 = fsub double %32, %0
  %43 = fmul double %42, 5.000000e-01
  %44 = tail call double @llvm.sqrt.f64(double %43)
  %45 = fmul double %44, 2.000000e+00
  %46 = fdiv double %17, %45
  store double %46, ptr %2, align 8, !tbaa !12
  %47 = tail call double @llvm.copysign.f64(double %44, double %1)
  %48 = getelementptr inbounds nuw i8, ptr %2, i64 8
  store double %47, ptr %48, align 8, !tbaa !12
  br label %49

49:                                               ; preds = %34, %41, %27, %29, %7, %12, %19
  ret void
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.sqrt.f64(double) #6

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.copysign.f64(double, double) #6

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.fabs.f64(double) #6

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(argmem: write, errnomem: write) uwtable
define dso_local void @buchar_complex_exp(double noundef %0, double noundef %1, ptr noundef writeonly captures(none) initializes((0, 16)) %2) local_unnamed_addr #7 {
  %4 = tail call double @exp(double noundef %0) #11
  %5 = tail call double @cos(double noundef %1) #11
  %6 = fmul double %4, %5
  store double %6, ptr %2, align 8, !tbaa !12
  %7 = tail call double @sin(double noundef %1) #11
  %8 = fmul double %4, %7
  %9 = getelementptr inbounds nuw i8, ptr %2, i64 8
  store double %8, ptr %9, align 8, !tbaa !12
  ret void
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(errnomem: write)
declare dso_local double @exp(double noundef) local_unnamed_addr #8

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(errnomem: write)
declare dso_local double @cos(double noundef) local_unnamed_addr #8

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(errnomem: write)
declare dso_local double @sin(double noundef) local_unnamed_addr #8

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(argmem: write, errnomem: write) uwtable
define dso_local void @buchar_complex_ln(double noundef %0, double noundef %1, ptr noundef writeonly captures(none) initializes((0, 16)) %2) local_unnamed_addr #7 {
  %4 = tail call double @hypot(double noundef %0, double noundef %1) #10
  %5 = tail call double @log(double noundef %4) #11
  store double %5, ptr %2, align 8, !tbaa !12
  %6 = tail call double @llvm.atan2.f64(double %1, double %0)
  %7 = getelementptr inbounds nuw i8, ptr %2, i64 8
  store double %6, ptr %7, align 8, !tbaa !12
  ret void
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(errnomem: write)
declare dso_local double @log(double noundef) local_unnamed_addr #8

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(argmem: write, errnomem: write) uwtable
define dso_local void @buchar_complex_sin(double noundef %0, double noundef %1, ptr noundef writeonly captures(none) initializes((0, 16)) %2) local_unnamed_addr #7 {
  %4 = tail call double @sin(double noundef %0) #11
  %5 = tail call double @llvm.cosh.f64(double %1)
  %6 = fmul double %5, %4
  store double %6, ptr %2, align 8, !tbaa !12
  %7 = tail call double @cos(double noundef %0) #11
  %8 = tail call double @llvm.sinh.f64(double %1)
  %9 = fmul double %8, %7
  %10 = getelementptr inbounds nuw i8, ptr %2, i64 8
  store double %9, ptr %10, align 8, !tbaa !12
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.cosh.f64(double) #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.sinh.f64(double) #3

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(argmem: write, errnomem: write) uwtable
define dso_local void @buchar_complex_cos(double noundef %0, double noundef %1, ptr noundef writeonly captures(none) initializes((0, 16)) %2) local_unnamed_addr #7 {
  %4 = tail call double @cos(double noundef %0) #11
  %5 = tail call double @llvm.cosh.f64(double %1)
  %6 = fmul double %5, %4
  store double %6, ptr %2, align 8, !tbaa !12
  %7 = tail call double @sin(double noundef %0) #11
  %8 = tail call double @llvm.sinh.f64(double %1)
  %9 = fneg double %8
  %10 = fmul double %7, %9
  %11 = getelementptr inbounds nuw i8, ptr %2, i64 8
  store double %10, ptr %11, align 8, !tbaa !12
  ret void
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(argmem: write, errnomem: write) uwtable
define dso_local void @buchar_complex_tan(double noundef %0, double noundef %1, ptr noundef writeonly captures(none) initializes((0, 16)) %2) local_unnamed_addr #7 {
  %4 = tail call double @llvm.fabs.f64(double %1)
  %5 = fcmp ogt double %4, 3.500000e+02
  %6 = fmul double %0, 2.000000e+00
  br i1 %5, label %7, label %12

7:                                                ; preds = %3
  %8 = tail call double @sin(double noundef %6) #11
  %9 = insertelement <2 x double> poison, double %8, i64 0
  %10 = insertelement <2 x double> %9, double %1, i64 1
  %11 = tail call <2 x double> @llvm.copysign.v2f64(<2 x double> <double 0.000000e+00, double 1.000000e+00>, <2 x double> %10)
  br label %24

12:                                               ; preds = %3
  %13 = tail call double @cos(double noundef %6) #11
  %14 = fmul double %1, 2.000000e+00
  %15 = tail call double @llvm.cosh.f64(double %14)
  %16 = fadd double %15, %13
  %17 = tail call double @sin(double noundef %6) #11
  %18 = tail call double @llvm.sinh.f64(double %14)
  %19 = insertelement <2 x double> poison, double %17, i64 0
  %20 = insertelement <2 x double> %19, double %18, i64 1
  %21 = insertelement <2 x double> poison, double %16, i64 0
  %22 = shufflevector <2 x double> %21, <2 x double> poison, <2 x i32> zeroinitializer
  %23 = fdiv <2 x double> %20, %22
  br label %24

24:                                               ; preds = %12, %7
  %25 = phi <2 x double> [ %11, %7 ], [ %23, %12 ]
  store <2 x double> %25, ptr %2, align 8, !tbaa !12
  ret void
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare <2 x double> @llvm.copysign.v2f64(<2 x double>, <2 x double>) #6

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #9

attributes #0 = { nofree nounwind uwtable }
attributes #1 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #2 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #3 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #4 = { mustprogress nocallback nofree nosync nounwind willreturn memory(none) "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #5 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: write) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #6 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #7 = { mustprogress nofree norecurse nounwind willreturn memory(argmem: write, errnomem: write) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #8 = { mustprogress nocallback nofree nounwind willreturn memory(errnomem: write) "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #9 = { nofree nounwind }
attributes #10 = { nounwind willreturn memory(none) }
attributes #11 = { nounwind }

!llvm.dbg.cu = !{!0}
!llvm.ident = !{!2}
!llvm.errno.tbaa = !{!3}
!llvm.module.flags = !{!7, !8, !9, !10, !11}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "languages/buchar/runtime\\buchar_complex_rt.c", directory: ".")
!2 = !{!"clang version 22.1.8"}
!3 = !{!4, !4, i64 0}
!4 = !{!"int", !5, i64 0}
!5 = !{!"omnipotent char", !6, i64 0}
!6 = !{!"Simple C/C++ TBAA"}
!7 = !{i32 2, !"Debug Info Version", i32 3}
!8 = !{i32 1, !"wchar_size", i32 2}
!9 = !{i32 8, !"PIC Level", i32 2}
!10 = !{i32 7, !"uwtable", i32 2}
!11 = !{i32 1, !"MaxTLSAlign", i32 65536}
!12 = !{!13, !13, i64 0}
!13 = !{!"double", !5, i64 0}
