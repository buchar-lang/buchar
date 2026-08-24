; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

$"??_C@_02BEIEFPIG@?$CFg?$AA@" = comdat any

@"??_C@_02BEIEFPIG@?$CFg?$AA@" = internal unnamed_addr constant [3 x i8] c"%g\00", comdat, align 1

; Function Attrs: nofree nounwind
define noundef i64 @main() local_unnamed_addr #0 {
entry:
  %0 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_02BEIEFPIG@?$CFg?$AA@", double noundef 0x3FE7893CDE8D5E8B) #6
  %putchar.i = tail call i32 @putchar(i32 10)
  ret i64 0
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(errnomem: write)
define double @trig(double %0) local_unnamed_addr #1 {
entry:
  %1 = tail call double @sin(double noundef %0) #6
  %2 = tail call double @cos(double noundef %0) #6
  %3 = fmul double %1, %2
  %4 = tail call double @sin(double noundef %0) #6
  %5 = tail call double @cos(double noundef %0) #6
  %6 = fmul double %4, %5
  %7 = tail call double @sin(double noundef %0) #6
  %8 = fmul double %6, %7
  %9 = tail call double @cos(double noundef %0) #6
  %10 = fmul double %8, %9
  %11 = fadd double %3, %10
  ret double %11
}

; Function Attrs: nofree nounwind
define void @write_newline() local_unnamed_addr #0 {
entry:
  %putchar = tail call i32 @putchar(i32 10)
  ret void
}

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #2

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_f64_noeol(double noundef %0) local_unnamed_addr #3 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_02BEIEFPIG@?$CFg?$AA@", double noundef %0) #6
  ret void
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(errnomem: write) uwtable
define dso_local double @bucle_math_sin(double noundef %0) local_unnamed_addr #4 {
  %2 = tail call double @sin(double noundef %0) #6
  ret double %2
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(errnomem: write)
declare dso_local double @sin(double noundef) local_unnamed_addr #5

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(errnomem: write) uwtable
define dso_local double @bucle_math_cos(double noundef %0) local_unnamed_addr #4 {
  %2 = tail call double @cos(double noundef %0) #6
  ret double %2
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(errnomem: write)
declare dso_local double @cos(double noundef) local_unnamed_addr #5

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #0

attributes #0 = { nofree nounwind }
attributes #1 = { mustprogress nofree norecurse nounwind willreturn memory(errnomem: write) }
attributes #2 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #3 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #4 = { mustprogress nofree norecurse nounwind willreturn memory(errnomem: write) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #5 = { mustprogress nocallback nofree nounwind willreturn memory(errnomem: write) "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #6 = { nounwind }

!llvm.dbg.cu = !{!0, !2}
!llvm.ident = !{!4}
!llvm.module.flags = !{!5, !6, !7, !8}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 23.0.0git (https://github.com/llvm/llvm-project.git 537f1240c9cd0ea7fdd4355400e2a8868d09ead5)", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "<repo>/languages/buchar/runtime\\buchar_rt.c", directory: "<build>")
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "clang version 23.0.0git (https://github.com/llvm/llvm-project.git 537f1240c9cd0ea7fdd4355400e2a8868d09ead5)", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "<repo>/src/compiler/backend/runtime/fragments\\bucle_math_rt.c", directory: "<build>")
!4 = !{!"clang version 23.0.0git (https://github.com/llvm/llvm-project.git 537f1240c9cd0ea7fdd4355400e2a8868d09ead5)"}
!5 = !{i32 2, !"Debug Info Version", i32 3}
!6 = !{i32 8, !"PIC Level", i32 2}
!7 = !{i32 7, !"uwtable", i32 2}
!8 = !{i32 1, !"MaxTLSAlign", i32 65536}
