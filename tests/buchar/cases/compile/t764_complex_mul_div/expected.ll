; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

@__bucle.src.1.z = local_unnamed_addr global { double, double } zeroinitializer
@__bucle.src.1.w = local_unnamed_addr global { double, double } zeroinitializer
@.str.1 = private unnamed_addr constant [3 x i8] c"%g\00", align 1
@.str.2 = private unnamed_addr constant [4 x i8] c"%+g\00", align 1

; Function Attrs: nofree nounwind uwtable
define noundef i64 @main() local_unnamed_addr #0 {
entry:
  store double 1.000000e+00, ptr @__bucle.src.1.z, align 8
  store double 2.000000e+00, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.z, i64 8), align 8
  store double 3.000000e+00, ptr @__bucle.src.1.w, align 8
  store double -4.000000e+00, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.w, i64 8), align 8
  %0 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1, double noundef 1.100000e+01) #6
  %1 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2, double noundef 2.000000e+00) #6
  %putchar.i = tail call i32 @putchar(i32 105)
  %putchar.i149 = tail call i32 @putchar(i32 10)
  %.unpack = load double, ptr @__bucle.src.1.w, align 8
  %.unpack138 = load double, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.w, i64 8), align 8
  %.unpack139 = load double, ptr @__bucle.src.1.z, align 8
  %.unpack140 = load double, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.z, i64 8), align 8
  %2 = fmul double %.unpack, %.unpack139
  %3 = fmul double %.unpack138, %.unpack140
  %4 = fsub double %2, %3
  %5 = fmul double %.unpack, %.unpack140
  %6 = fmul double %.unpack138, %.unpack139
  %7 = fadd double %6, %5
  %8 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1, double noundef %4) #6
  %9 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2, double noundef %7) #6
  %putchar.i150 = tail call i32 @putchar(i32 105)
  %putchar.i151 = tail call i32 @putchar(i32 10)
  %.unpack141 = load double, ptr @__bucle.src.1.z, align 8
  %.unpack142 = load double, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.z, i64 8), align 8
  %.unpack143 = load double, ptr @__bucle.src.1.w, align 8
  %.unpack144 = load double, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.w, i64 8), align 8
  %10 = tail call double @llvm.fabs.f64(double %.unpack143)
  %11 = tail call double @llvm.fabs.f64(double %.unpack144)
  %12 = fcmp ult double %10, %11
  br i1 %12, label %26, label %13

13:                                               ; preds = %entry
  %14 = fdiv double %.unpack144, %.unpack143
  %15 = fmul double %.unpack144, %14
  %16 = fadd double %.unpack143, %15
  %17 = fmul double %.unpack142, %14
  %18 = fadd double %.unpack141, %17
  %19 = fmul double %.unpack141, %14
  %20 = fsub double %.unpack142, %19
  %21 = insertelement <2 x double> poison, double %18, i64 0
  %22 = insertelement <2 x double> %21, double %20, i64 1
  %23 = insertelement <2 x double> poison, double %16, i64 0
  %24 = shufflevector <2 x double> %23, <2 x double> poison, <2 x i32> zeroinitializer
  %25 = fdiv <2 x double> %22, %24
  br label %buchar_complex_div.exit

26:                                               ; preds = %entry
  %27 = fdiv double %.unpack143, %.unpack144
  %28 = fmul double %.unpack143, %27
  %29 = fadd double %.unpack144, %28
  %30 = fmul double %.unpack142, %27
  %31 = fmul double %.unpack141, %27
  %32 = fsub double %30, %.unpack141
  %33 = fadd double %.unpack142, %31
  %34 = insertelement <2 x double> poison, double %29, i64 0
  %35 = shufflevector <2 x double> %34, <2 x double> poison, <2 x i32> zeroinitializer
  %36 = insertelement <2 x double> poison, double %33, i64 0
  %37 = insertelement <2 x double> %36, double %32, i64 1
  %38 = fdiv <2 x double> %37, %35
  br label %buchar_complex_div.exit

buchar_complex_div.exit:                          ; preds = %13, %26
  %39 = phi <2 x double> [ %38, %26 ], [ %25, %13 ]
  %.sroa.0.0.vec.extract = extractelement <2 x double> %39, i64 0
  %.sroa.0.8.vec.extract = extractelement <2 x double> %39, i64 1
  %40 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1, double noundef %.sroa.0.0.vec.extract) #6
  %41 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2, double noundef %.sroa.0.8.vec.extract) #6
  %putchar.i152 = tail call i32 @putchar(i32 105)
  %putchar.i153 = tail call i32 @putchar(i32 10)
  %.unpack145 = load double, ptr @__bucle.src.1.w, align 8
  %.unpack146 = load double, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.w, i64 8), align 8
  %42 = tail call double @llvm.fabs.f64(double %.unpack145)
  %43 = tail call double @llvm.fabs.f64(double %.unpack146)
  %44 = fcmp ult double %42, %43
  br i1 %44, label %55, label %45

45:                                               ; preds = %buchar_complex_div.exit
  %46 = fdiv double %.unpack146, %.unpack145
  %47 = fmul double %.unpack146, %46
  %48 = fadd double %.unpack145, %47
  %49 = fmul double %.unpack145, %46
  %50 = fsub double %.unpack146, %49
  %51 = insertelement <2 x double> poison, double %48, i64 0
  %52 = insertelement <2 x double> %51, double %50, i64 1
  %53 = shufflevector <2 x double> %51, <2 x double> poison, <2 x i32> zeroinitializer
  %54 = fdiv <2 x double> %52, %53
  br label %buchar_complex_div.exit154

55:                                               ; preds = %buchar_complex_div.exit
  %56 = fdiv double %.unpack145, %.unpack146
  %57 = fmul double %.unpack145, %56
  %58 = fadd double %.unpack146, %57
  %59 = fmul double %.unpack146, %56
  %60 = fsub double %59, %.unpack145
  %61 = insertelement <2 x double> poison, double %58, i64 0
  %62 = shufflevector <2 x double> %61, <2 x double> poison, <2 x i32> zeroinitializer
  %63 = insertelement <2 x double> %61, double %60, i64 1
  %64 = fdiv <2 x double> %63, %62
  br label %buchar_complex_div.exit154

buchar_complex_div.exit154:                       ; preds = %45, %55
  %65 = phi <2 x double> [ %64, %55 ], [ %54, %45 ]
  %66 = extractelement <2 x double> %65, i64 0
  %67 = extractelement <2 x double> %65, i64 1
  %68 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1, double noundef %66) #6
  %69 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2, double noundef %67) #6
  %putchar.i155 = tail call i32 @putchar(i32 105)
  %putchar.i156 = tail call i32 @putchar(i32 10)
  %.unpack147 = load double, ptr @__bucle.src.1.z, align 8
  %.unpack148 = load double, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.z, i64 8), align 8
  %70 = fmul double %.unpack148, 0.000000e+00
  %71 = fadd double %.unpack147, %70
  %72 = fmul double %.unpack147, 0.000000e+00
  %73 = fsub double %.unpack148, %72
  %74 = insertelement <2 x double> poison, double %71, i64 0
  %75 = insertelement <2 x double> %74, double %73, i64 1
  %76 = fmul <2 x double> %75, splat (double 5.000000e-01)
  %77 = extractelement <2 x double> %76, i64 0
  %78 = extractelement <2 x double> %76, i64 1
  %79 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1, double noundef %77) #6
  %80 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2, double noundef %78) #6
  %putchar.i157 = tail call i32 @putchar(i32 105)
  %putchar.i158 = tail call i32 @putchar(i32 10)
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
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1, double noundef %0) #6
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2, double noundef %1) #6
  %putchar = tail call i32 @putchar(i32 105)
  ret void
}

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.fabs.f64(double) #3

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: write) uwtable
define dso_local void @buchar_complex_div(double noundef %0, double noundef %1, double noundef %2, double noundef %3, ptr noundef writeonly captures(none) initializes((0, 16)) %4) local_unnamed_addr #4 {
  %6 = tail call double @llvm.fabs.f64(double %2)
  %7 = tail call double @llvm.fabs.f64(double %3)
  %8 = fcmp ult double %6, %7
  br i1 %8, label %22, label %9

9:                                                ; preds = %5
  %10 = fdiv double %3, %2
  %11 = fmul double %3, %10
  %12 = fadd double %2, %11
  %13 = fmul double %1, %10
  %14 = fadd double %0, %13
  %15 = fmul double %0, %10
  %16 = fsub double %1, %15
  %17 = insertelement <2 x double> poison, double %14, i64 0
  %18 = insertelement <2 x double> %17, double %16, i64 1
  %19 = insertelement <2 x double> poison, double %12, i64 0
  %20 = shufflevector <2 x double> %19, <2 x double> poison, <2 x i32> zeroinitializer
  %21 = fdiv <2 x double> %18, %20
  br label %35

22:                                               ; preds = %5
  %23 = fdiv double %2, %3
  %24 = fmul double %2, %23
  %25 = fadd double %3, %24
  %26 = fmul double %1, %23
  %27 = fmul double %0, %23
  %28 = fsub double %26, %0
  %29 = fadd double %1, %27
  %30 = insertelement <2 x double> poison, double %25, i64 0
  %31 = shufflevector <2 x double> %30, <2 x double> poison, <2 x i32> zeroinitializer
  %32 = insertelement <2 x double> poison, double %29, i64 0
  %33 = insertelement <2 x double> %32, double %28, i64 1
  %34 = fdiv <2 x double> %33, %31
  br label %35

35:                                               ; preds = %22, %9
  %36 = phi <2 x double> [ %34, %22 ], [ %21, %9 ]
  store <2 x double> %36, ptr %4, align 8, !tbaa !12
  ret void
}

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #5

attributes #0 = { nofree nounwind uwtable }
attributes #1 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #2 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #3 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #4 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: write) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #5 = { nofree nounwind }
attributes #6 = { nounwind }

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
