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
  %13 = fneg double %.unpack141
  br i1 %12, label %21, label %14

14:                                               ; preds = %entry
  %15 = fdiv double %.unpack144, %.unpack143
  %16 = tail call double @llvm.fmuladd.f64(double %.unpack144, double %15, double %.unpack143)
  %17 = tail call double @llvm.fmuladd.f64(double %.unpack142, double %15, double %.unpack141)
  %18 = fdiv double %17, %16
  %19 = tail call double @llvm.fmuladd.f64(double %13, double %15, double %.unpack142)
  %20 = fdiv double %19, %16
  br label %buchar_complex_div.exit

21:                                               ; preds = %entry
  %22 = fdiv double %.unpack143, %.unpack144
  %23 = tail call double @llvm.fmuladd.f64(double %.unpack143, double %22, double %.unpack144)
  %24 = tail call double @llvm.fmuladd.f64(double %.unpack141, double %22, double %.unpack142)
  %25 = fdiv double %24, %23
  %26 = tail call double @llvm.fmuladd.f64(double %.unpack142, double %22, double %13)
  %27 = fdiv double %26, %23
  br label %buchar_complex_div.exit

buchar_complex_div.exit:                          ; preds = %14, %21
  %28 = phi double [ %25, %21 ], [ %18, %14 ]
  %29 = phi double [ %27, %21 ], [ %20, %14 ]
  %30 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_02BEIEFPIG@?$CFg?$AA@", double noundef %28) #5
  %31 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_03FHPDCLIO@?$CF?$CLg?$AA@", double noundef %29) #5
  %putchar.i152 = tail call i32 @putchar(i32 105)
  %putchar.i153 = tail call i32 @putchar(i32 10)
  %.unpack145 = load double, ptr @w, align 8
  %.unpack146 = load double, ptr getelementptr inbounds nuw (i8, ptr @w, i64 8), align 8
  %32 = tail call double @llvm.fabs.f64(double %.unpack145)
  %33 = tail call double @llvm.fabs.f64(double %.unpack146)
  %34 = fcmp ult double %32, %33
  %35 = fneg double %.unpack145
  br i1 %34, label %42, label %36

36:                                               ; preds = %buchar_complex_div.exit
  %37 = fdiv double %.unpack146, %.unpack145
  %38 = tail call double @llvm.fmuladd.f64(double %.unpack146, double %37, double %.unpack145)
  %39 = fdiv double %38, %38
  %40 = tail call double @llvm.fmuladd.f64(double %35, double %37, double %.unpack146)
  %41 = fdiv double %40, %38
  br label %buchar_complex_div.exit154

42:                                               ; preds = %buchar_complex_div.exit
  %43 = fdiv double %.unpack145, %.unpack146
  %44 = tail call double @llvm.fmuladd.f64(double %.unpack145, double %43, double %.unpack146)
  %45 = fdiv double %44, %44
  %46 = tail call double @llvm.fmuladd.f64(double %.unpack146, double %43, double %35)
  %47 = fdiv double %46, %44
  br label %buchar_complex_div.exit154

buchar_complex_div.exit154:                       ; preds = %36, %42
  %48 = phi double [ %45, %42 ], [ %39, %36 ]
  %49 = phi double [ %47, %42 ], [ %41, %36 ]
  %50 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_02BEIEFPIG@?$CFg?$AA@", double noundef %48) #5
  %51 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_03FHPDCLIO@?$CF?$CLg?$AA@", double noundef %49) #5
  %putchar.i155 = tail call i32 @putchar(i32 105)
  %putchar.i156 = tail call i32 @putchar(i32 10)
  %.unpack147 = load double, ptr @z, align 8
  %.unpack148 = load double, ptr getelementptr inbounds nuw (i8, ptr @z, i64 8), align 8
  %52 = fneg double %.unpack147
  %53 = tail call double @llvm.fmuladd.f64(double %.unpack148, double 0.000000e+00, double %.unpack147)
  %54 = fmul double %53, 5.000000e-01
  %55 = tail call double @llvm.fmuladd.f64(double %52, double 0.000000e+00, double %.unpack148)
  %56 = fmul double %55, 5.000000e-01
  %57 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_02BEIEFPIG@?$CFg?$AA@", double noundef %54) #5
  %58 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_03FHPDCLIO@?$CF?$CLg?$AA@", double noundef %56) #5
  %putchar.i157 = tail call i32 @putchar(i32 105)
  %putchar.i158 = tail call i32 @putchar(i32 10)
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
  %9 = fneg double %0
  br i1 %8, label %17, label %10

10:                                               ; preds = %5
  %11 = fdiv double %3, %2
  %12 = tail call double @llvm.fmuladd.f64(double %3, double %11, double %2)
  %13 = tail call double @llvm.fmuladd.f64(double %1, double %11, double %0)
  %14 = fdiv double %13, %12
  %15 = tail call double @llvm.fmuladd.f64(double %9, double %11, double %1)
  %16 = fdiv double %15, %12
  br label %24

17:                                               ; preds = %5
  %18 = fdiv double %2, %3
  %19 = tail call double @llvm.fmuladd.f64(double %2, double %18, double %3)
  %20 = tail call double @llvm.fmuladd.f64(double %0, double %18, double %1)
  %21 = fdiv double %20, %19
  %22 = tail call double @llvm.fmuladd.f64(double %1, double %18, double %9)
  %23 = fdiv double %22, %19
  br label %24

24:                                               ; preds = %17, %10
  %25 = phi double [ %21, %17 ], [ %14, %10 ]
  %26 = phi double [ %23, %17 ], [ %16, %10 ]
  store double %25, ptr %4, align 8
  %27 = getelementptr inbounds nuw i8, ptr %4, i64 8
  store double %26, ptr %27, align 8
  ret void
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.fabs.f64(double) #4

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.fmuladd.f64(double, double, double) #4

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
!1 = !DIFile(filename: "E:/Pavel/Sandbox/buchar-claude/languages/buchar/runtime\\buchar_complex_rt.c", directory: "E:\\Pavel\\Sandbox\\buchar-claude\\out\\build\\clang-release-dev-win")
!2 = !{!"clang version 23.0.0git (https://github.com/llvm/llvm-project.git 537f1240c9cd0ea7fdd4355400e2a8868d09ead5)"}
!3 = !{i32 2, !"Debug Info Version", i32 3}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"uwtable", i32 2}
!6 = !{i32 1, !"MaxTLSAlign", i32 65536}
