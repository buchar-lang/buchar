; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@.str.3 = private unnamed_addr constant [3 x i8] c"%g\00", align 1
@.str.16 = private unnamed_addr constant [34 x i8] c"runtime error: out of memory in '\00", align 1
@.str.2.18 = private unnamed_addr constant [17 x i8] c"runtime error: '\00", align 1
@.str.3.19 = private unnamed_addr constant [15 x i8] c"' cannot hold \00", align 1
@.str.5.21 = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@.str.6.22 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat
@.bucle_arc_site = private unnamed_addr constant [18 x i8] c"ARC type registry\00", align 1
@str = private unnamed_addr constant [2 x i8] c"'\00", align 1
@str.27 = private unnamed_addr constant [10 x i8] c" elements\00", align 1

; Function Attrs: nounwind uwtable
define noundef i32 @main() local_unnamed_addr #0 {
sm_dispatch.backedge.peel129:
  tail call void @srand(i32 noundef 42) #11
  br label %sm_check30

sm_check30:                                       ; preds = %sm_dispatch.backedge.sink.split, %sm_dispatch.backedge.peel129
  %0 = phi i1 [ true, %sm_dispatch.backedge.peel129 ], [ false, %sm_dispatch.backedge.sink.split ]
  %1 = phi i1 [ false, %sm_dispatch.backedge.peel129 ], [ %0, %sm_dispatch.backedge.sink.split ]
  %2 = phi i1 [ false, %sm_dispatch.backedge.peel129 ], [ %.be99.ph, %sm_dispatch.backedge.sink.split ]
  %3 = phi i1 [ false, %sm_dispatch.backedge.peel129 ], [ %.be100.ph, %sm_dispatch.backedge.sink.split ]
  %4 = phi i1 [ false, %sm_dispatch.backedge.peel129 ], [ %.be101.ph, %sm_dispatch.backedge.sink.split ]
  %5 = phi i1 [ false, %sm_dispatch.backedge.peel129 ], [ %.be102.ph, %sm_dispatch.backedge.sink.split ]
  %6 = phi i1 [ false, %sm_dispatch.backedge.peel129 ], [ %.be103.ph, %sm_dispatch.backedge.sink.split ]
  br i1 %0, label %sm_dispatch.backedge.sink.split, label %sm_check50

sm_check50:                                       ; preds = %sm_check30
  br i1 %1, label %sm_dispatch.backedge.sink.split, label %sm_check60

sm_check60:                                       ; preds = %sm_check50
  br i1 %2, label %sm_dispatch.backedge.sink.split, label %sm_check70

sm_check70:                                       ; preds = %sm_check60
  br i1 %3, label %sm_dispatch.backedge.sink.split, label %sm_check80

sm_check80:                                       ; preds = %sm_check70
  br i1 %4, label %sm_dispatch.backedge.sink.split, label %sm_check90

sm_check90:                                       ; preds = %sm_check80
  br i1 %5, label %sm_dispatch.backedge.sink.split, label %sm_check100

sm_check100:                                      ; preds = %sm_check90
  br i1 %6, label %sm_dispatch.backedge.sink.split, label %common.ret

common.ret:                                       ; preds = %sm_check100
  ret i32 0

sm_dispatch.backedge.sink.split:                  ; preds = %sm_check30, %sm_check100, %sm_check90, %sm_check80, %sm_check70, %sm_check60, %sm_check50
  %.sink = phi double [ 0.000000e+00, %sm_check100 ], [ 1.000000e+00, %sm_check90 ], [ 1.000000e+00, %sm_check50 ], [ 0.000000e+00, %sm_check60 ], [ 1.000000e+00, %sm_check70 ], [ 0.000000e+00, %sm_check80 ], [ 0.000000e+00, %sm_check30 ]
  %.be99.ph = phi i1 [ false, %sm_check100 ], [ false, %sm_check90 ], [ true, %sm_check50 ], [ false, %sm_check60 ], [ false, %sm_check70 ], [ false, %sm_check80 ], [ false, %sm_check30 ]
  %.be100.ph = phi i1 [ false, %sm_check100 ], [ false, %sm_check90 ], [ false, %sm_check50 ], [ true, %sm_check60 ], [ false, %sm_check70 ], [ false, %sm_check80 ], [ false, %sm_check30 ]
  %.be101.ph = phi i1 [ false, %sm_check100 ], [ false, %sm_check90 ], [ false, %sm_check50 ], [ false, %sm_check60 ], [ true, %sm_check70 ], [ false, %sm_check80 ], [ false, %sm_check30 ]
  %.be102.ph = phi i1 [ false, %sm_check100 ], [ false, %sm_check90 ], [ false, %sm_check50 ], [ false, %sm_check60 ], [ false, %sm_check70 ], [ true, %sm_check80 ], [ false, %sm_check30 ]
  %.be103.ph = phi i1 [ false, %sm_check100 ], [ true, %sm_check90 ], [ false, %sm_check50 ], [ false, %sm_check60 ], [ false, %sm_check70 ], [ false, %sm_check80 ], [ false, %sm_check30 ]
  %7 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.3, double noundef %.sink) #11
  %putchar.i = tail call i32 @putchar(i32 10)
  br label %sm_check30, !llvm.loop !16
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @bubas_print_number(double noundef %0) local_unnamed_addr #1 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.3, double noundef %0) #11
  ret void
}

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #2

; Function Attrs: nofree nounwind uwtable
define dso_local void @bubas_print_newline() local_unnamed_addr #1 {
  %putchar = tail call i32 @putchar(i32 10)
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @bubas_print_tab() local_unnamed_addr #1 {
  %putchar = tail call i32 @putchar(i32 9)
  ret void
}

; Function Attrs: nounwind uwtable
define dso_local void @bubas_rng_init() local_unnamed_addr #3 {
  tail call void @srand(i32 noundef 42) #11
  ret void
}

declare dso_local void @srand(i32 noundef) local_unnamed_addr #4

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #5

; Function Attrs: nofree nounwind uwtable
define dso_local range(i32 0, 64) i32 @bucle_arc_register_type(ptr noundef %0) local_unnamed_addr #6 {
entry:
  %count = load i32, ptr @bucle_arc_count, align 4
  %1 = icmp ugt i32 %count, 63
  br i1 %1, label %registry_full, label %register

registry_full:                                    ; preds = %entry
  %2 = sext i32 %count to i64
  tail call void @bucle_rt_extent_error(ptr nonnull @.bucle_arc_site, i64 %2)
  unreachable

register:                                         ; preds = %entry
  %idx = zext nneg i32 %count to i64
  %slot = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx
  store ptr %0, ptr %slot, align 8
  %3 = add nuw nsw i32 %count, 1
  store i32 %3, ptr @bucle_arc_count, align 4
  ret i32 %count
}

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias noundef ptr @bucle_arc_alloc(i32 noundef %0) local_unnamed_addr #7 {
entry:
  %count = load i32, ptr @bucle_arc_count, align 4
  %1 = icmp eq i32 %0, 0
  %2 = icmp uge i32 %0, %count
  %3 = or i1 %1, %2
  br i1 %3, label %common.ret, label %lookup

lookup:                                           ; preds = %entry
  %idx = sext i32 %0 to i64
  %slot = getelementptr inbounds ptr, ptr @bucle_arc_registry, i64 %idx
  %desc = load ptr, ptr %slot, align 8
  %4 = icmp eq ptr %desc, null
  br i1 %4, label %common.ret, label %alloc

alloc:                                            ; preds = %lookup
  %szp = getelementptr inbounds nuw i8, ptr %desc, i64 8
  %psize = load i64, ptr %szp, align 4
  %total = add i64 %psize, 16
  %hdr = tail call ptr @malloc(i64 %total)
  %5 = icmp eq ptr %hdr, null
  br i1 %5, label %common.ret, label %init

common.ret:                                       ; preds = %entry, %lookup, %alloc, %init
  %common.ret.op = phi ptr [ %payload, %init ], [ null, %alloc ], [ null, %lookup ], [ null, %entry ]
  ret ptr %common.ret.op

init:                                             ; preds = %alloc
  store i64 1, ptr %hdr, align 4
  %6 = getelementptr inbounds nuw i8, ptr %hdr, i64 8
  store i32 %0, ptr %6, align 4
  %7 = getelementptr inbounds nuw i8, ptr %hdr, i64 12
  store i32 0, ptr %7, align 4
  %payload = getelementptr i8, ptr %hdr, i64 16
  br label %common.ret
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #8

; Function Attrs: nofree nounwind uwtable
define dso_local void @bubas_print_string(ptr noundef readonly captures(none) %0) local_unnamed_addr #1 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %3 = load ptr, ptr %2, align 8, !tbaa !18
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.21, ptr noundef %3) #11
  ret void
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #9 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.21, ptr noundef nonnull @.str.16) #11
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.21, ptr noundef %0) #11
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #12
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #9 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.21, ptr noundef nonnull @.str.2.18) #11
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.21, ptr noundef %0) #11
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.21, ptr noundef nonnull @.str.3.19) #11
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.22, i64 noundef %1) #11
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.27)
  tail call void @exit(i32 noundef 1) #12
  unreachable
}

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #10

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #10

attributes #0 = { nounwind uwtable }
attributes #1 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #2 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #3 = { nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #4 = { "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #5 = { nofree noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #6 = { nofree nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #7 = { mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem0: none, target_mem1: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #8 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #9 = { cold nofree noreturn nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #10 = { nofree nounwind }
attributes #11 = { nounwind }
attributes #12 = { cold noreturn nounwind }

!llvm.dbg.cu = !{!0, !2, !4}
!llvm.ident = !{!6}
!llvm.errno.tbaa = !{!7}
!llvm.module.flags = !{!11, !12, !13, !14, !15}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "languages/bubas/runtime\\bubas_rt.c", directory: ".")
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "languages/bubas/runtime\\bubas_string_rt.c", directory: ".")
!4 = distinct !DICompileUnit(language: DW_LANG_C11, file: !5, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!5 = !DIFile(filename: "src/compiler/backend/runtime/fragments\\bucle_oom_rt.c", directory: ".")
!6 = !{!"clang version 22.1.8"}
!7 = !{!8, !8, i64 0}
!8 = !{!"int", !9, i64 0}
!9 = !{!"omnipotent char", !10, i64 0}
!10 = !{!"Simple C/C++ TBAA"}
!11 = !{i32 2, !"Debug Info Version", i32 3}
!12 = !{i32 1, !"wchar_size", i32 2}
!13 = !{i32 8, !"PIC Level", i32 2}
!14 = !{i32 7, !"uwtable", i32 2}
!15 = !{i32 1, !"MaxTLSAlign", i32 65536}
!16 = distinct !{!16, !17}
!17 = !{!"llvm.loop.peeled.count", i32 3}
!18 = !{!19, !21, i64 8}
!19 = !{!"BubasString", !20, i64 0, !21, i64 8}
!20 = !{!"long long", !9, i64 0}
!21 = !{!"p1 omnipotent char", !22, i64 0}
!22 = !{!"any pointer", !9, i64 0}
