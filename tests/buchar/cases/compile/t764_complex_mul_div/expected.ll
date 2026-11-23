; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

@__bucle.src.1.z = local_unnamed_addr global { double, double } zeroinitializer, align 16
@__bucle.src.1.w = local_unnamed_addr global { double, double } zeroinitializer, align 16
@.str.1 = private unnamed_addr constant [3 x i8] c"%g\00", align 1
@.str.2 = private unnamed_addr constant [4 x i8] c"%+g\00", align 1

; Function Attrs: nofree nounwind uwtable
define noundef i64 @main() local_unnamed_addr #0 {
entry:
  store <2 x double> <double 1.000000e+00, double 2.000000e+00>, ptr @__bucle.src.1.z, align 16
  store <2 x double> <double 3.000000e+00, double -4.000000e+00>, ptr @__bucle.src.1.w, align 16
  %0 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1, double noundef 1.100000e+01) #7
  %1 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2, double noundef 2.000000e+00) #7
  %putchar.i = tail call i32 @putchar(i32 105)
  %putchar.i149 = tail call i32 @putchar(i32 10)
  %.unpack = load double, ptr @__bucle.src.1.w, align 16
  %.unpack138 = load double, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.w, i64 8), align 8
  %.unpack139 = load double, ptr @__bucle.src.1.z, align 16
  %.unpack140 = load double, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.z, i64 8), align 8
  %2 = fmul double %.unpack, %.unpack139
  %3 = fmul double %.unpack138, %.unpack140
  %4 = fsub double %2, %3
  %5 = fmul double %.unpack, %.unpack140
  %6 = fmul double %.unpack138, %.unpack139
  %7 = fadd double %6, %5
  %8 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1, double noundef %4) #7
  %9 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2, double noundef %7) #7
  %putchar.i150 = tail call i32 @putchar(i32 105)
  %putchar.i151 = tail call i32 @putchar(i32 10)
  %.unpack141 = load double, ptr @__bucle.src.1.z, align 16
  %.unpack142 = load double, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.z, i64 8), align 8
  %10 = load <2 x double>, ptr @__bucle.src.1.w, align 16
  %11 = extractelement <2 x double> %10, i64 1
  %12 = extractelement <2 x double> %10, i64 0
  %13 = tail call <2 x double> @llvm.fabs.v2f64(<2 x double> %10)
  %shift = shufflevector <2 x double> %13, <2 x double> poison, <2 x i32> <i32 1, i32 poison>
  %14 = fcmp ult <2 x double> %13, %shift
  %15 = extractelement <2 x i1> %14, i64 0
  br i1 %15, label %29, label %16

16:                                               ; preds = %entry
  %17 = fdiv double %11, %12
  %18 = fmul double %11, %17
  %19 = fadd double %12, %18
  %20 = fmul double %.unpack142, %17
  %21 = fadd double %.unpack141, %20
  %22 = fmul double %.unpack141, %17
  %23 = fsub double %.unpack142, %22
  %24 = insertelement <2 x double> poison, double %21, i64 0
  %25 = insertelement <2 x double> %24, double %23, i64 1
  %26 = insertelement <2 x double> poison, double %19, i64 0
  %27 = shufflevector <2 x double> %26, <2 x double> poison, <2 x i32> zeroinitializer
  %28 = fdiv <2 x double> %25, %27
  br label %buchar_complex_div.exit

29:                                               ; preds = %entry
  %30 = fdiv double %12, %11
  %31 = fmul double %12, %30
  %32 = fadd double %11, %31
  %33 = fmul double %.unpack142, %30
  %34 = fmul double %.unpack141, %30
  %35 = fsub double %33, %.unpack141
  %36 = fadd double %.unpack142, %34
  %37 = insertelement <2 x double> poison, double %32, i64 0
  %38 = shufflevector <2 x double> %37, <2 x double> poison, <2 x i32> zeroinitializer
  %39 = insertelement <2 x double> poison, double %36, i64 0
  %40 = insertelement <2 x double> %39, double %35, i64 1
  %41 = fdiv <2 x double> %40, %38
  br label %buchar_complex_div.exit

buchar_complex_div.exit:                          ; preds = %16, %29
  %42 = phi <2 x double> [ %41, %29 ], [ %28, %16 ]
  %.sroa.0.0.vec.extract = extractelement <2 x double> %42, i64 0
  %.sroa.0.8.vec.extract = extractelement <2 x double> %42, i64 1
  %43 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1, double noundef %.sroa.0.0.vec.extract) #7
  %44 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2, double noundef %.sroa.0.8.vec.extract) #7
  %putchar.i152 = tail call i32 @putchar(i32 105)
  %putchar.i153 = tail call i32 @putchar(i32 10)
  %45 = load <2 x double>, ptr @__bucle.src.1.w, align 16
  %46 = extractelement <2 x double> %45, i64 1
  %47 = extractelement <2 x double> %45, i64 0
  %48 = tail call <2 x double> @llvm.fabs.v2f64(<2 x double> %45)
  %shift165 = shufflevector <2 x double> %48, <2 x double> poison, <2 x i32> <i32 1, i32 poison>
  %49 = fcmp ult <2 x double> %48, %shift165
  %50 = extractelement <2 x i1> %49, i64 0
  br i1 %50, label %61, label %51

51:                                               ; preds = %buchar_complex_div.exit
  %52 = fdiv double %46, %47
  %53 = fmul double %46, %52
  %54 = fadd double %47, %53
  %55 = fmul double %47, %52
  %56 = fsub double %46, %55
  %57 = insertelement <2 x double> poison, double %54, i64 0
  %58 = insertelement <2 x double> %57, double %56, i64 1
  %59 = shufflevector <2 x double> %57, <2 x double> poison, <2 x i32> zeroinitializer
  %60 = fdiv <2 x double> %58, %59
  br label %buchar_complex_div.exit154

61:                                               ; preds = %buchar_complex_div.exit
  %62 = fdiv double %47, %46
  %63 = fmul double %47, %62
  %64 = fadd double %46, %63
  %65 = fmul double %46, %62
  %66 = fsub double %65, %47
  %67 = insertelement <2 x double> poison, double %64, i64 0
  %68 = shufflevector <2 x double> %67, <2 x double> poison, <2 x i32> zeroinitializer
  %69 = insertelement <2 x double> %67, double %66, i64 1
  %70 = fdiv <2 x double> %69, %68
  br label %buchar_complex_div.exit154

buchar_complex_div.exit154:                       ; preds = %51, %61
  %71 = phi <2 x double> [ %70, %61 ], [ %60, %51 ]
  %72 = extractelement <2 x double> %71, i64 0
  %73 = extractelement <2 x double> %71, i64 1
  %74 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1, double noundef %72) #7
  %75 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2, double noundef %73) #7
  %putchar.i155 = tail call i32 @putchar(i32 105)
  %putchar.i156 = tail call i32 @putchar(i32 10)
  %76 = load <2 x double>, ptr @__bucle.src.1.z, align 16
  %77 = fmul <2 x double> %76, zeroinitializer
  %78 = shufflevector <2 x double> %77, <2 x double> poison, <2 x i32> <i32 1, i32 0>
  %79 = fadd <2 x double> %76, %78
  %80 = fsub <2 x double> %76, %78
  %81 = shufflevector <2 x double> %79, <2 x double> %80, <2 x i32> <i32 0, i32 3>
  %82 = fmul <2 x double> %81, splat (double 5.000000e-01)
  %83 = extractelement <2 x double> %82, i64 0
  %84 = extractelement <2 x double> %82, i64 1
  %85 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1, double noundef %83) #7
  %86 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2, double noundef %84) #7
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
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1, double noundef %0) #7
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2, double noundef %1) #7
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
  store <2 x double> %36, ptr %4, align 8, !tbaa !30
  ret void
}

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #5

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare <2 x double> @llvm.fabs.v2f64(<2 x double>) #6

attributes #0 = { nofree nounwind uwtable }
attributes #1 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #2 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #3 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #4 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: write) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #5 = { nofree nounwind }
attributes #6 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #7 = { nounwind }

!llvm.dbg.cu = !{!0, !2, !4, !6, !8, !10, !12, !14}
!llvm.ident = !{!16}
!llvm.errno.tbaa = !{!17, !21}
!llvm.module.flags = !{!25, !26, !27, !28, !29}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "languages/buchar/runtime\\buchar_complex_rt.c", directory: ".")
!2 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !3, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "src/compiler/backend/runtime/fragments\\bucle_libm_rt.cpp", directory: ".")
!4 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !5, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!5 = !DIFile(filename: "third_party/llvm-libc/src/math/generic\\hypot.cpp", directory: ".")
!6 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !7, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!7 = !DIFile(filename: "third_party/llvm-libc/src/math/generic\\log10.cpp", directory: ".")
!8 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !9, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!9 = !DIFile(filename: "third_party/llvm-libc/src/math/generic\\log1p.cpp", directory: ".")
!10 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !11, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!11 = !DIFile(filename: "third_party/llvm-libc/src/math/generic\\log2.cpp", directory: ".")
!12 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !13, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!13 = !DIFile(filename: "third_party/llvm-libc/src/math/generic\\pow.cpp", directory: ".")
!14 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !15, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!15 = !DIFile(filename: "third_party/llvm-libc/src/math/generic\\tan.cpp", directory: ".")
!16 = !{!"clang version 22.1.8"}
!17 = !{!18, !18, i64 0}
!18 = !{!"int", !19, i64 0}
!19 = !{!"omnipotent char", !20, i64 0}
!20 = !{!"Simple C/C++ TBAA"}
!21 = !{!22, !22, i64 0}
!22 = !{!"int", !23, i64 0}
!23 = !{!"omnipotent char", !24, i64 0}
!24 = !{!"Simple C++ TBAA"}
!25 = !{i32 2, !"Debug Info Version", i32 3}
!26 = !{i32 1, !"wchar_size", i32 2}
!27 = !{i32 8, !"PIC Level", i32 2}
!28 = !{i32 7, !"uwtable", i32 2}
!29 = !{i32 1, !"MaxTLSAlign", i32 65536}
!30 = !{!31, !31, i64 0}
!31 = !{!"double", !19, i64 0}
