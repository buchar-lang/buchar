; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

$"??_C@_02BEIEFPIG@?$CFg?$AA@" = comdat any

$"??_C@_03FHPDCLIO@?$CF?$CLg?$AA@" = comdat any

@z = local_unnamed_addr global { double, double } zeroinitializer
@w = local_unnamed_addr global { double, double } zeroinitializer
@"??_C@_02BEIEFPIG@?$CFg?$AA@" = internal unnamed_addr constant [3 x i8] c"%g\00", comdat, align 1
@"??_C@_03FHPDCLIO@?$CF?$CLg?$AA@" = internal unnamed_addr constant [4 x i8] c"%+g\00", comdat, align 1

; Function Attrs: nofree nounwind
define noundef i64 @main() local_unnamed_addr #0 {
entry:
  store double 1.000000e+00, ptr @z, align 8
  store double 2.000000e+00, ptr getelementptr inbounds nuw (i8, ptr @z, i64 8), align 8
  store double 3.000000e+00, ptr @w, align 8
  store double -4.000000e+00, ptr getelementptr inbounds nuw (i8, ptr @w, i64 8), align 8
  %0 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_02BEIEFPIG@?$CFg?$AA@", double noundef 1.100000e+01) #5
  %1 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_03FHPDCLIO@?$CF?$CLg?$AA@", double noundef 2.000000e+00) #5
  %putchar.i = tail call i32 @putchar(i32 105)
  %putchar.i149 = tail call i32 @putchar(i32 10)
  %.unpack = load double, ptr @w, align 8
  %.unpack138 = load double, ptr getelementptr inbounds nuw (i8, ptr @w, i64 8), align 8
  %.unpack139 = load double, ptr @z, align 8
  %.unpack140 = load double, ptr getelementptr inbounds nuw (i8, ptr @z, i64 8), align 8
  %2 = fmul double %.unpack138, %.unpack139
  %3 = fmul double %.unpack, %.unpack140
  %4 = fadd double %2, %3
  %5 = fmul double %.unpack138, %.unpack140
  %6 = fmul double %.unpack, %.unpack139
  %7 = fsub double %6, %5
  %8 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_02BEIEFPIG@?$CFg?$AA@", double noundef %7) #5
  %9 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_03FHPDCLIO@?$CF?$CLg?$AA@", double noundef %4) #5
  %putchar.i150 = tail call i32 @putchar(i32 105)
  %putchar.i151 = tail call i32 @putchar(i32 10)
  %.unpack141 = load double, ptr @z, align 8
  %.unpack142 = load double, ptr getelementptr inbounds nuw (i8, ptr @z, i64 8), align 8
  %.unpack143 = load double, ptr @w, align 8
  %.unpack144 = load double, ptr getelementptr inbounds nuw (i8, ptr @w, i64 8), align 8
  %10 = tail call double @llvm.fabs.f64(double %.unpack143)
  %11 = tail call double @llvm.fabs.f64(double %.unpack144)
  %12 = fcmp ult double %10, %11
  br i1 %12, label %21, label %13

13:                                               ; preds = %entry
  %14 = fdiv double %.unpack144, %.unpack143
  %15 = fmul double %.unpack144, %14
  %16 = fadd double %.unpack143, %15
  %17 = fmul double %.unpack141, %14
  %18 = fmul double %.unpack142, %14
  %19 = fsub double %.unpack142, %17
  %20 = fadd double %.unpack141, %18
  br label %buchar_complex_div.exit

21:                                               ; preds = %entry
  %22 = fdiv double %.unpack143, %.unpack144
  %23 = fmul double %.unpack143, %22
  %24 = fadd double %.unpack144, %23
  %25 = fmul double %.unpack141, %22
  %26 = fmul double %.unpack142, %22
  %27 = fadd double %.unpack142, %25
  %28 = fsub double %26, %.unpack141
  br label %buchar_complex_div.exit

buchar_complex_div.exit:                          ; preds = %13, %21
  %.sink5.i = phi double [ %24, %21 ], [ %16, %13 ]
  %.sink.i = phi double [ %27, %21 ], [ %20, %13 ]
  %.sink3.i = phi double [ %28, %21 ], [ %19, %13 ]
  %29 = insertelement <2 x double> poison, double %.sink5.i, i64 0
  %30 = shufflevector <2 x double> %29, <2 x double> poison, <2 x i32> zeroinitializer
  %31 = insertelement <2 x double> poison, double %.sink.i, i64 0
  %32 = insertelement <2 x double> %31, double %.sink3.i, i64 1
  %33 = fdiv <2 x double> %32, %30
  %.sroa.0.0.vec.extract = extractelement <2 x double> %33, i64 0
  %.sroa.0.8.vec.extract = extractelement <2 x double> %33, i64 1
  %34 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_02BEIEFPIG@?$CFg?$AA@", double noundef %.sroa.0.0.vec.extract) #5
  %35 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_03FHPDCLIO@?$CF?$CLg?$AA@", double noundef %.sroa.0.8.vec.extract) #5
  %putchar.i152 = tail call i32 @putchar(i32 105)
  %putchar.i153 = tail call i32 @putchar(i32 10)
  %.unpack145 = load double, ptr @w, align 8
  %.unpack146 = load double, ptr getelementptr inbounds nuw (i8, ptr @w, i64 8), align 8
  %36 = tail call double @llvm.fabs.f64(double %.unpack145)
  %37 = tail call double @llvm.fabs.f64(double %.unpack146)
  %38 = fcmp ult double %36, %37
  br i1 %38, label %45, label %39

39:                                               ; preds = %buchar_complex_div.exit
  %40 = fdiv double %.unpack146, %.unpack145
  %41 = fmul double %.unpack146, %40
  %42 = fadd double %.unpack145, %41
  %43 = fmul double %.unpack145, %40
  %44 = fsub double %.unpack146, %43
  br label %buchar_complex_div.exit157

45:                                               ; preds = %buchar_complex_div.exit
  %46 = fdiv double %.unpack145, %.unpack146
  %47 = fmul double %.unpack145, %46
  %48 = fadd double %.unpack146, %47
  %49 = fmul double %.unpack146, %46
  %50 = fsub double %49, %.unpack145
  br label %buchar_complex_div.exit157

buchar_complex_div.exit157:                       ; preds = %39, %45
  %.sink5.i154 = phi double [ %48, %45 ], [ %42, %39 ]
  %.sink3.i156 = phi double [ %50, %45 ], [ %44, %39 ]
  %51 = insertelement <2 x double> poison, double %.sink5.i154, i64 0
  %52 = shufflevector <2 x double> %51, <2 x double> poison, <2 x i32> zeroinitializer
  %53 = insertelement <2 x double> %51, double %.sink3.i156, i64 1
  %54 = fdiv <2 x double> %53, %52
  %55 = extractelement <2 x double> %54, i64 0
  %56 = extractelement <2 x double> %54, i64 1
  %57 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_02BEIEFPIG@?$CFg?$AA@", double noundef %55) #5
  %58 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_03FHPDCLIO@?$CF?$CLg?$AA@", double noundef %56) #5
  %putchar.i158 = tail call i32 @putchar(i32 105)
  %putchar.i159 = tail call i32 @putchar(i32 10)
  %.unpack147 = load double, ptr @z, align 8
  %.unpack148 = load double, ptr getelementptr inbounds nuw (i8, ptr @z, i64 8), align 8
  %59 = fmul double %.unpack147, 0.000000e+00
  %60 = fmul double %.unpack148, 0.000000e+00
  %61 = fsub double %.unpack148, %59
  %62 = fadd double %.unpack147, %60
  %63 = insertelement <2 x double> poison, double %62, i64 0
  %64 = insertelement <2 x double> %63, double %61, i64 1
  %65 = fmul <2 x double> %64, splat (double 5.000000e-01)
  %66 = extractelement <2 x double> %65, i64 0
  %67 = extractelement <2 x double> %65, i64 1
  %68 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_02BEIEFPIG@?$CFg?$AA@", double noundef %66) #5
  %69 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_03FHPDCLIO@?$CF?$CLg?$AA@", double noundef %67) #5
  %putchar.i163 = tail call i32 @putchar(i32 105)
  %putchar.i164 = tail call i32 @putchar(i32 10)
  ret i64 0
}

; Function Attrs: nofree nounwind
define void @write_newline() local_unnamed_addr #0 {
entry:
  %putchar = tail call i32 @putchar(i32 10)
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_complex_noeol(double noundef %0, double noundef %1) local_unnamed_addr #1 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_02BEIEFPIG@?$CFg?$AA@", double noundef %0) #5
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_03FHPDCLIO@?$CF?$CLg?$AA@", double noundef %1) #5
  %putchar = tail call i32 @putchar(i32 105)
  ret void
}

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #2

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: write) uwtable
define dso_local void @buchar_complex_div(double noundef %0, double noundef %1, double noundef %2, double noundef %3, ptr noundef writeonly captures(none) initializes((0, 16)) %4) local_unnamed_addr #3 {
  %6 = tail call double @llvm.fabs.f64(double %2)
  %7 = tail call double @llvm.fabs.f64(double %3)
  %8 = fcmp ult double %6, %7
  br i1 %8, label %17, label %9

9:                                                ; preds = %5
  %10 = fdiv double %3, %2
  %11 = fmul double %3, %10
  %12 = fadd double %2, %11
  %13 = fmul double %0, %10
  %14 = fmul double %1, %10
  %15 = fsub double %1, %13
  %16 = fadd double %0, %14
  br label %25

17:                                               ; preds = %5
  %18 = fdiv double %2, %3
  %19 = fmul double %2, %18
  %20 = fadd double %3, %19
  %21 = fmul double %0, %18
  %22 = fmul double %1, %18
  %23 = fadd double %1, %21
  %24 = fsub double %22, %0
  br label %25

25:                                               ; preds = %17, %9
  %.sink5 = phi double [ %20, %17 ], [ %12, %9 ]
  %.sink = phi double [ %23, %17 ], [ %16, %9 ]
  %.sink3 = phi double [ %24, %17 ], [ %15, %9 ]
  %26 = insertelement <2 x double> poison, double %.sink5, i64 0
  %27 = shufflevector <2 x double> %26, <2 x double> poison, <2 x i32> zeroinitializer
  %28 = insertelement <2 x double> poison, double %.sink, i64 0
  %29 = insertelement <2 x double> %28, double %.sink3, i64 1
  %30 = fdiv <2 x double> %29, %27
  store <2 x double> %30, ptr %4, align 8
  ret void
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.fabs.f64(double) #4

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #0

attributes #0 = { nofree nounwind }
attributes #1 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #2 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #3 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: write) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #4 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #5 = { nounwind }

!llvm.dbg.cu = !{!0}
!llvm.ident = !{!2}
!llvm.module.flags = !{!3, !4, !5, !6}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 23.0.0git (https://github.com/llvm/llvm-project.git 537f1240c9cd0ea7fdd4355400e2a8868d09ead5)", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "<repo>/languages/buchar/runtime\\buchar_complex_rt.c", directory: "<build>")
!2 = !{!"clang version 23.0.0git (https://github.com/llvm/llvm-project.git 537f1240c9cd0ea7fdd4355400e2a8868d09ead5)"}
!3 = !{i32 2, !"Debug Info Version", i32 3}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"uwtable", i32 2}
!6 = !{i32 1, !"MaxTLSAlign", i32 65536}
