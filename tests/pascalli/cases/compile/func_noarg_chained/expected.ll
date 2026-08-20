; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

%struct.BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }

$"??_C@_06ICGJLFIM@string?$AA@" = comdat any

$"??_C@_02DKCKIIND@?$CFs?$AA@" = comdat any

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@.str.lit.5 = private unnamed_addr constant [13 x i8] c"inner result\00", align 1
@kPascalStringTypeId = internal unnamed_addr global i32 0, align 4
@kPascalStringDesc = internal constant %struct.BucleArcTypeDesc { ptr @"??_C@_06ICGJLFIM@string?$AA@", i64 24, ptr @pascal_string_arc_destructor, ptr null, ptr null, ptr null }, align 8
@"??_C@_06ICGJLFIM@string?$AA@" = internal unnamed_addr constant [7 x i8] c"string\00", comdat, align 1
@"??_C@_02DKCKIIND@?$CFs?$AA@" = internal unnamed_addr constant [3 x i8] c"%s\00", comdat, align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat

; Function Attrs: nofree nounwind
define noundef i32 @main() local_unnamed_addr #0 {
entry:
  %0 = load i32, ptr @kPascalStringTypeId, align 4
  %1 = icmp eq i32 %0, 0
  br i1 %1, label %pascal_strings_init.exit, label %bucle_arc_release.exit

pascal_strings_init.exit:                         ; preds = %entry
  %count.i.i = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i = sext i32 %count.i.i to i64
  %slot.i.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i
  store ptr @kPascalStringDesc, ptr %slot.i.i, align 8
  %2 = add i32 %count.i.i, 1
  store i32 %2, ptr @bucle_arc_count, align 4
  store i32 %count.i.i, ptr @kPascalStringTypeId, align 4
  %3 = icmp eq i32 %count.i.i, 0
  br i1 %3, label %4, label %bucle_arc_release.exit

4:                                                ; preds = %pascal_strings_init.exit
  %idx.i.i.i.i = zext nneg i32 %2 to i64
  %slot.i.i.i.i = getelementptr inbounds nuw [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i.i.i
  store ptr @kPascalStringDesc, ptr %slot.i.i.i.i, align 8
  store i32 2, ptr @bucle_arc_count, align 4
  store i32 %2, ptr @kPascalStringTypeId, align 4
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %4, %entry, %pascal_strings_init.exit
  %5 = tail call dereferenceable_or_null(13) ptr @malloc(i64 noundef 13) #13
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(12) %5, ptr noundef nonnull align 1 dereferenceable(12) @.str.lit.5, i64 12, i1 false)
  %6 = getelementptr inbounds nuw i8, ptr %5, i64 12
  store i8 0, ptr %6, align 1
  %7 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_02DKCKIIND@?$CFs?$AA@", ptr noundef nonnull %5) #14
  %putchar.i = tail call i32 @putchar(i32 10)
  ret i32 0
}

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem: none)
define noalias noundef ptr @inner() local_unnamed_addr #1 {
entry:
  %0 = load i32, ptr @kPascalStringTypeId, align 4
  %1 = icmp eq i32 %0, 0
  br i1 %1, label %2, label %._crit_edge.i

._crit_edge.i:                                    ; preds = %entry
  %idx.i1.phi.trans.insert.i = sext i32 %0 to i64
  %slot.i2.phi.trans.insert.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i1.phi.trans.insert.i
  %desc.i.pre.i = load ptr, ptr %slot.i2.phi.trans.insert.i, align 8
  br label %bucle_arc_retain.exit

2:                                                ; preds = %entry
  %count.i.i = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i = sext i32 %count.i.i to i64
  %slot.i.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i
  store ptr @kPascalStringDesc, ptr %slot.i.i, align 8
  %3 = add i32 %count.i.i, 1
  store i32 %3, ptr @bucle_arc_count, align 4
  store i32 %count.i.i, ptr @kPascalStringTypeId, align 4
  br label %bucle_arc_retain.exit

bucle_arc_retain.exit:                            ; preds = %._crit_edge.i, %2
  %desc.i.i = phi ptr [ %desc.i.pre.i, %._crit_edge.i ], [ @kPascalStringDesc, %2 ]
  %4 = phi i32 [ %0, %._crit_edge.i ], [ %count.i.i, %2 ]
  %szp.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i, i64 8
  %psize.i.i = load i64, ptr %szp.i.i, align 4
  %total.i.i = add i64 %psize.i.i, 16
  %hdr.i.i = tail call ptr @malloc(i64 %total.i.i)
  %5 = getelementptr inbounds nuw i8, ptr %hdr.i.i, i64 8
  store i32 %4, ptr %5, align 4
  %6 = getelementptr inbounds nuw i8, ptr %hdr.i.i, i64 12
  store i32 0, ptr %6, align 4
  %payload.i.i = getelementptr i8, ptr %hdr.i.i, i64 16
  %7 = getelementptr i8, ptr %hdr.i.i, i64 24
  store i64 12, ptr %7, align 8
  %8 = tail call dereferenceable_or_null(13) ptr @malloc(i64 noundef 13) #13
  %9 = getelementptr i8, ptr %hdr.i.i, i64 32
  store ptr %8, ptr %9, align 8
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(12) %8, ptr noundef nonnull align 1 dereferenceable(12) @.str.lit.5, i64 12, i1 false)
  %10 = getelementptr inbounds nuw i8, ptr %8, i64 12
  store i8 0, ptr %10, align 1
  store i64 12, ptr %payload.i.i, align 8
  store i64 2, ptr %hdr.i.i, align 8
  ret ptr %payload.i.i
}

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem: none)
define noalias noundef ptr @outer() local_unnamed_addr #1 {
entry:
  %0 = load i32, ptr @kPascalStringTypeId, align 4
  %1 = icmp eq i32 %0, 0
  br i1 %1, label %2, label %._crit_edge.i.i

._crit_edge.i.i:                                  ; preds = %entry
  %idx.i1.phi.trans.insert.i.i = sext i32 %0 to i64
  %slot.i2.phi.trans.insert.i.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i1.phi.trans.insert.i.i
  %desc.i.pre.i.i = load ptr, ptr %slot.i2.phi.trans.insert.i.i, align 8
  br label %bucle_arc_retain.exit

2:                                                ; preds = %entry
  %count.i.i.i = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i.i = sext i32 %count.i.i.i to i64
  %slot.i.i.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i.i
  store ptr @kPascalStringDesc, ptr %slot.i.i.i, align 8
  %3 = add i32 %count.i.i.i, 1
  store i32 %3, ptr @bucle_arc_count, align 4
  store i32 %count.i.i.i, ptr @kPascalStringTypeId, align 4
  br label %bucle_arc_retain.exit

bucle_arc_retain.exit:                            ; preds = %._crit_edge.i.i, %2
  %desc.i.i.i = phi ptr [ %desc.i.pre.i.i, %._crit_edge.i.i ], [ @kPascalStringDesc, %2 ]
  %4 = phi i32 [ %0, %._crit_edge.i.i ], [ %count.i.i.i, %2 ]
  %szp.i.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i.i, i64 8
  %psize.i.i.i = load i64, ptr %szp.i.i.i, align 4
  %total.i.i.i = add i64 %psize.i.i.i, 16
  %hdr.i.i.i = tail call ptr @malloc(i64 %total.i.i.i)
  %5 = getelementptr inbounds nuw i8, ptr %hdr.i.i.i, i64 8
  store i32 %4, ptr %5, align 4
  %6 = getelementptr inbounds nuw i8, ptr %hdr.i.i.i, i64 12
  store i32 0, ptr %6, align 4
  %payload.i.i.i = getelementptr i8, ptr %hdr.i.i.i, i64 16
  %7 = getelementptr i8, ptr %hdr.i.i.i, i64 24
  store i64 12, ptr %7, align 8
  %8 = tail call dereferenceable_or_null(13) ptr @malloc(i64 noundef 13) #13
  %9 = getelementptr i8, ptr %hdr.i.i.i, i64 32
  store ptr %8, ptr %9, align 8
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(12) %8, ptr noundef nonnull align 1 dereferenceable(12) @.str.lit.5, i64 12, i1 false)
  %10 = getelementptr inbounds nuw i8, ptr %8, i64 12
  store i8 0, ptr %10, align 1
  store i64 12, ptr %payload.i.i.i, align 8
  store i64 3, ptr %hdr.i.i.i, align 8
  ret ptr %payload.i.i.i
}

; Function Attrs: nofree nounwind
define void @write_newline() local_unnamed_addr #0 {
entry:
  %putchar = tail call i32 @putchar(i32 10)
  ret void
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define ptr @bucle_arc_retain(ptr returned captures(address_is_null, ret: address, provenance) %0) local_unnamed_addr #2 {
entry:
  %1 = icmp eq ptr %0, null
  br i1 %1, label %exit, label %do_retain

do_retain:                                        ; preds = %entry
  %hdr = getelementptr i8, ptr %0, i64 -16
  %rc = load i64, ptr %hdr, align 4
  %2 = add i64 %rc, 1
  store i64 %2, ptr %hdr, align 4
  br label %exit

exit:                                             ; preds = %do_retain, %entry
  ret ptr %0
}

define void @bucle_arc_release(ptr %0) local_unnamed_addr {
entry:
  %1 = icmp eq ptr %0, null
  br i1 %1, label %exit, label %do_release

do_release:                                       ; preds = %entry
  %hdr = getelementptr i8, ptr %0, i64 -16
  %rc = load i64, ptr %hdr, align 4
  %rc1 = add i64 %rc, -1
  store i64 %rc1, ptr %hdr, align 4
  %2 = icmp eq i64 %rc1, 0
  br i1 %2, label %do_free, label %exit

do_free:                                          ; preds = %do_release
  %tidp = getelementptr i8, ptr %0, i64 -8
  %tid = load i32, ptr %tidp, align 4
  %idx = sext i32 %tid to i64
  %slot = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx
  %desc = load ptr, ptr %slot, align 8
  %dtorp = getelementptr inbounds nuw i8, ptr %desc, i64 16
  %dtor = load ptr, ptr %dtorp, align 8
  %3 = icmp eq ptr %dtor, null
  br i1 %3, label %skip_dtor, label %call_dtor

call_dtor:                                        ; preds = %do_free
  tail call void %dtor(ptr nonnull %0)
  br label %skip_dtor

skip_dtor:                                        ; preds = %call_dtor, %do_free
  tail call void @free(ptr %hdr)
  br label %exit

exit:                                             ; preds = %skip_dtor, %do_release, %entry
  ret void
}

; Function Attrs: mustprogress nounwind willreturn memory(readwrite, target_mem: none) uwtable
define internal void @pascal_string_arc_destructor(ptr noundef readonly captures(none) %0) #3 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8
  tail call void @free(ptr noundef %3)
  ret void
}

; Function Attrs: mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local void @free(ptr allocptr noundef captures(none)) local_unnamed_addr #4

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem: none) uwtable
define dso_local void @pascal_strings_init() local_unnamed_addr #5 {
  %1 = load i32, ptr @kPascalStringTypeId, align 4
  %2 = icmp eq i32 %1, 0
  br i1 %2, label %3, label %5

3:                                                ; preds = %0
  %count.i = load i32, ptr @bucle_arc_count, align 4
  %idx.i = sext i32 %count.i to i64
  %slot.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i
  store ptr @kPascalStringDesc, ptr %slot.i, align 8
  %4 = add i32 %count.i, 1
  store i32 %4, ptr @bucle_arc_count, align 4
  store i32 %count.i, ptr @kPascalStringTypeId, align 4
  br label %5

5:                                                ; preds = %0, %3
  ret void
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem: none)
define dso_local i32 @bucle_arc_register_type(ptr noundef %0) local_unnamed_addr #6 {
entry:
  %count = load i32, ptr @bucle_arc_count, align 4
  %idx = sext i32 %count to i64
  %slot = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx
  store ptr %0, ptr %slot, align 8
  %1 = add i32 %count, 1
  store i32 %1, ptr @bucle_arc_count, align 4
  ret i32 %count
}

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem: none)
define dso_local noalias noundef ptr @bucle_arc_alloc(i32 noundef %0) local_unnamed_addr #7 {
entry:
  %idx = sext i32 %0 to i64
  %slot = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx
  %desc = load ptr, ptr %slot, align 8
  %szp = getelementptr inbounds nuw i8, ptr %desc, i64 8
  %psize = load i64, ptr %szp, align 4
  %total = add i64 %psize, 16
  %hdr = tail call ptr @malloc(i64 %total)
  store i64 1, ptr %hdr, align 4
  %1 = getelementptr inbounds nuw i8, ptr %hdr, i64 8
  store i32 %0, ptr %1, align 4
  %2 = getelementptr inbounds nuw i8, ptr %hdr, i64 12
  store i32 0, ptr %2, align 4
  %payload = getelementptr i8, ptr %hdr, i64 16
  ret ptr %payload
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite, errnomem: write)
declare dso_local noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #8

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, target_mem: none) uwtable
define dso_local noalias noundef ptr @pascal_string_from_literal(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #9 {
  %3 = load i32, ptr @kPascalStringTypeId, align 4
  %4 = icmp eq i32 %3, 0
  br i1 %4, label %5, label %._crit_edge

._crit_edge:                                      ; preds = %2
  %idx.i1.phi.trans.insert = sext i32 %3 to i64
  %slot.i2.phi.trans.insert = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i1.phi.trans.insert
  %desc.i.pre = load ptr, ptr %slot.i2.phi.trans.insert, align 8
  br label %7

5:                                                ; preds = %2
  %count.i = load i32, ptr @bucle_arc_count, align 4
  %idx.i = sext i32 %count.i to i64
  %slot.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i
  store ptr @kPascalStringDesc, ptr %slot.i, align 8
  %6 = add i32 %count.i, 1
  store i32 %6, ptr @bucle_arc_count, align 4
  store i32 %count.i, ptr @kPascalStringTypeId, align 4
  br label %7

7:                                                ; preds = %._crit_edge, %5
  %desc.i = phi ptr [ %desc.i.pre, %._crit_edge ], [ @kPascalStringDesc, %5 ]
  %8 = phi i32 [ %3, %._crit_edge ], [ %count.i, %5 ]
  %szp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 8
  %psize.i = load i64, ptr %szp.i, align 4
  %total.i = add i64 %psize.i, 16
  %hdr.i = tail call ptr @malloc(i64 %total.i)
  store i64 1, ptr %hdr.i, align 4
  %9 = getelementptr inbounds nuw i8, ptr %hdr.i, i64 8
  store i32 %8, ptr %9, align 4
  %10 = getelementptr inbounds nuw i8, ptr %hdr.i, i64 12
  store i32 0, ptr %10, align 4
  %payload.i = getelementptr i8, ptr %hdr.i, i64 16
  %11 = getelementptr i8, ptr %hdr.i, i64 24
  store i64 %1, ptr %11, align 8
  %12 = add i64 %1, 1
  %13 = tail call ptr @malloc(i64 noundef %12) #13
  %14 = getelementptr i8, ptr %hdr.i, i64 32
  store ptr %13, ptr %14, align 8
  store i8 0, ptr %13, align 1
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %13, ptr align 1 %0, i64 %1, i1 false)
  %15 = getelementptr inbounds i8, ptr %13, i64 %1
  store i8 0, ptr %15, align 1
  store i64 %1, ptr %payload.i, align 8
  ret ptr %payload.i
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #10

; Function Attrs: nofree nounwind uwtable
define dso_local void @write_cstr(ptr noundef readonly captures(none) %0) local_unnamed_addr #11 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_02DKCKIIND@?$CFs?$AA@", ptr noundef %3) #14
  ret void
}

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #12

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #0

attributes #0 = { nofree nounwind }
attributes #1 = { mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem: none) }
attributes #2 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) }
attributes #3 = { mustprogress nounwind willreturn memory(readwrite, target_mem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #4 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #5 = { mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #6 = { mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem: none) "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #7 = { mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem: none) "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #8 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite, errnomem: write) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #9 = { mustprogress nofree nounwind willreturn memory(readwrite, target_mem: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #10 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #11 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #12 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #13 = { allocsize(0) }
attributes #14 = { nounwind }

!llvm.dbg.cu = !{!0}
!llvm.ident = !{!2}
!llvm.module.flags = !{!3, !4, !5, !6}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 23.0.0git (https://github.com/llvm/llvm-project.git 537f1240c9cd0ea7fdd4355400e2a8868d09ead5)", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "E:/Pavel/Sandbox/buchar-claude/languages/pascalli/runtime\\pascalli_string_rt.c", directory: "E:\\Pavel\\Sandbox\\buchar-claude\\out\\build\\clang-release-dev-win")
!2 = !{!"clang version 23.0.0git (https://github.com/llvm/llvm-project.git 537f1240c9cd0ea7fdd4355400e2a8868d09ead5)"}
!3 = !{i32 2, !"Debug Info Version", i32 3}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"uwtable", i32 2}
!6 = !{i32 1, !"MaxTLSAlign", i32 65536}
