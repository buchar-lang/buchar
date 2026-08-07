; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

%BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@.str.lit.5 = private unnamed_addr constant [13 x i8] c"inner result\00", align 1
@.fmt.cstr = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@kPascalStringTypeId = internal unnamed_addr global i32 0
@.str.pascal_typename = private unnamed_addr constant [7 x i8] c"string\00", align 1
@kPascalStringDesc = internal constant %BucleArcTypeDesc { ptr @.str.pascal_typename, i64 24, ptr @pascal_string_arc_destructor, ptr null, ptr null, ptr null }
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat

; Function Attrs: nofree nounwind
define noundef i32 @main() local_unnamed_addr #0 {
entry:
  %tid.i = load i32, ptr @kPascalStringTypeId, align 4
  %.not.i = icmp eq i32 %tid.i, 0
  br i1 %.not.i, label %pascal_strings_init.exit, label %bucle_arc_release.exit

pascal_strings_init.exit:                         ; preds = %entry
  %count.i.i = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i = sext i32 %count.i.i to i64
  %slot.i.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i
  store ptr @kPascalStringDesc, ptr %slot.i.i, align 8
  %0 = add i32 %count.i.i, 1
  store i32 %0, ptr @bucle_arc_count, align 4
  store i32 %count.i.i, ptr @kPascalStringTypeId, align 4
  %.not.i.i.i.i.i = icmp eq i32 %count.i.i, 0
  br i1 %.not.i.i.i.i.i, label %do_reg.i.i.i.i.i, label %bucle_arc_release.exit

do_reg.i.i.i.i.i:                                 ; preds = %pascal_strings_init.exit
  %idx.i.i.i.i.i.i = zext nneg i32 %0 to i64
  %slot.i.i.i.i.i.i = getelementptr inbounds nuw [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i.i.i.i.i
  store ptr @kPascalStringDesc, ptr %slot.i.i.i.i.i.i, align 8
  store i32 2, ptr @bucle_arc_count, align 4
  store i32 %0, ptr @kPascalStringTypeId, align 4
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %do_reg.i.i.i.i.i, %entry, %pascal_strings_init.exit
  %data.i.i.i.i = tail call dereferenceable_or_null(13) ptr @malloc(i64 13)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(12) %data.i.i.i.i, ptr noundef nonnull align 1 dereferenceable(12) @.str.lit.5, i64 12, i1 false)
  %term.i.i.i = getelementptr i8, ptr %data.i.i.i.i, i64 12
  store i8 0, ptr %term.i.i.i, align 1
  %1 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.cstr, ptr nonnull %data.i.i.i.i)
  %putchar.i = tail call i32 @putchar(i32 10)
  ret i32 0
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem: none)
define void @pascal_strings_init() local_unnamed_addr #1 {
entry:
  %tid = load i32, ptr @kPascalStringTypeId, align 4
  %.not = icmp eq i32 %tid, 0
  br i1 %.not, label %do_reg, label %exit

do_reg:                                           ; preds = %entry
  %count.i = load i32, ptr @bucle_arc_count, align 4
  %idx.i = sext i32 %count.i to i64
  %slot.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i
  store ptr @kPascalStringDesc, ptr %slot.i, align 8
  %0 = add i32 %count.i, 1
  store i32 %0, ptr @bucle_arc_count, align 4
  store i32 %count.i, ptr @kPascalStringTypeId, align 4
  br label %exit

exit:                                             ; preds = %do_reg, %entry
  ret void
}

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem: none)
define noalias noundef ptr @inner() local_unnamed_addr #2 {
entry:
  %tid.i.i.i = load i32, ptr @kPascalStringTypeId, align 4
  %.not.i.i.i = icmp eq i32 %tid.i.i.i, 0
  br i1 %.not.i.i.i, label %do_reg.i.i.i, label %entry.pascal_strings_init.exit_crit_edge.i.i

entry.pascal_strings_init.exit_crit_edge.i.i:     ; preds = %entry
  %idx.i.phi.trans.insert.i.i = sext i32 %tid.i.i.i to i64
  %slot.i.phi.trans.insert.i.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.phi.trans.insert.i.i
  %desc.i.pre.i.i = load ptr, ptr %slot.i.phi.trans.insert.i.i, align 8
  br label %bucle_arc_retain.exit

do_reg.i.i.i:                                     ; preds = %entry
  %count.i.i.i.i = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i.i.i = sext i32 %count.i.i.i.i to i64
  %slot.i.i.i.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i.i.i
  store ptr @kPascalStringDesc, ptr %slot.i.i.i.i, align 8
  %0 = add i32 %count.i.i.i.i, 1
  store i32 %0, ptr @bucle_arc_count, align 4
  store i32 %count.i.i.i.i, ptr @kPascalStringTypeId, align 4
  br label %bucle_arc_retain.exit

bucle_arc_retain.exit:                            ; preds = %entry.pascal_strings_init.exit_crit_edge.i.i, %do_reg.i.i.i
  %desc.i.i.i = phi ptr [ %desc.i.pre.i.i, %entry.pascal_strings_init.exit_crit_edge.i.i ], [ @kPascalStringDesc, %do_reg.i.i.i ]
  %tid.i.i = phi i32 [ %tid.i.i.i, %entry.pascal_strings_init.exit_crit_edge.i.i ], [ %count.i.i.i.i, %do_reg.i.i.i ]
  %szp.i.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i.i, i64 8
  %psize.i.i.i = load i64, ptr %szp.i.i.i, align 4
  %total.i.i.i = add i64 %psize.i.i.i, 16
  %hdr.i.i.i = tail call ptr @malloc(i64 %total.i.i.i)
  %1 = getelementptr inbounds nuw i8, ptr %hdr.i.i.i, i64 8
  store i32 %tid.i.i, ptr %1, align 4
  %2 = getelementptr inbounds nuw i8, ptr %hdr.i.i.i, i64 12
  store i32 0, ptr %2, align 4
  %payload.i.i.i = getelementptr i8, ptr %hdr.i.i.i, i64 16
  %3 = getelementptr i8, ptr %hdr.i.i.i, i64 24
  store i64 12, ptr %3, align 4
  %data.i.i = tail call dereferenceable_or_null(13) ptr @malloc(i64 13)
  %4 = getelementptr i8, ptr %hdr.i.i.i, i64 32
  store ptr %data.i.i, ptr %4, align 8
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(12) %data.i.i, ptr noundef nonnull align 1 dereferenceable(12) @.str.lit.5, i64 12, i1 false)
  %term.i = getelementptr i8, ptr %data.i.i, i64 12
  store i8 0, ptr %term.i, align 1
  store i64 12, ptr %payload.i.i.i, align 8
  store i64 2, ptr %hdr.i.i.i, align 8
  ret ptr %payload.i.i.i
}

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, target_mem: none)
define noalias noundef ptr @pascal_string_from_literal(ptr readonly captures(none) %0, i64 %1) local_unnamed_addr #3 {
entry:
  %tid.i.i = load i32, ptr @kPascalStringTypeId, align 4
  %.not.i.i = icmp eq i32 %tid.i.i, 0
  br i1 %.not.i.i, label %do_reg.i.i, label %entry.pascal_strings_init.exit_crit_edge.i

entry.pascal_strings_init.exit_crit_edge.i:       ; preds = %entry
  %idx.i.phi.trans.insert.i = sext i32 %tid.i.i to i64
  %slot.i.phi.trans.insert.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.phi.trans.insert.i
  %desc.i.pre.i = load ptr, ptr %slot.i.phi.trans.insert.i, align 8
  br label %pascal_string_alloc.exit

do_reg.i.i:                                       ; preds = %entry
  %count.i.i.i = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i.i = sext i32 %count.i.i.i to i64
  %slot.i.i.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i.i
  store ptr @kPascalStringDesc, ptr %slot.i.i.i, align 8
  %2 = add i32 %count.i.i.i, 1
  store i32 %2, ptr @bucle_arc_count, align 4
  store i32 %count.i.i.i, ptr @kPascalStringTypeId, align 4
  br label %pascal_string_alloc.exit

pascal_string_alloc.exit:                         ; preds = %entry.pascal_strings_init.exit_crit_edge.i, %do_reg.i.i
  %desc.i.i = phi ptr [ %desc.i.pre.i, %entry.pascal_strings_init.exit_crit_edge.i ], [ @kPascalStringDesc, %do_reg.i.i ]
  %tid.i = phi i32 [ %tid.i.i, %entry.pascal_strings_init.exit_crit_edge.i ], [ %count.i.i.i, %do_reg.i.i ]
  %szp.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i, i64 8
  %psize.i.i = load i64, ptr %szp.i.i, align 4
  %total.i.i = add i64 %psize.i.i, 16
  %hdr.i.i = tail call ptr @malloc(i64 %total.i.i)
  store i64 1, ptr %hdr.i.i, align 4
  %3 = getelementptr inbounds nuw i8, ptr %hdr.i.i, i64 8
  store i32 %tid.i, ptr %3, align 4
  %4 = getelementptr inbounds nuw i8, ptr %hdr.i.i, i64 12
  store i32 0, ptr %4, align 4
  %payload.i.i = getelementptr i8, ptr %hdr.i.i, i64 16
  %5 = getelementptr i8, ptr %hdr.i.i, i64 24
  store i64 %1, ptr %5, align 4
  %dsz.i = add i64 %1, 1
  %data.i = tail call ptr @malloc(i64 %dsz.i)
  store i8 0, ptr %data.i, align 1
  %6 = getelementptr i8, ptr %hdr.i.i, i64 32
  store ptr %data.i, ptr %6, align 8
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %data.i, ptr align 1 %0, i64 %1, i1 false)
  %term = getelementptr i8, ptr %data.i, i64 %1
  store i8 0, ptr %term, align 1
  store i64 %1, ptr %payload.i.i, align 8
  ret ptr %payload.i.i
}

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem: none)
define noalias noundef ptr @outer() local_unnamed_addr #2 {
entry:
  %tid.i.i.i.i = load i32, ptr @kPascalStringTypeId, align 4
  %.not.i.i.i.i = icmp eq i32 %tid.i.i.i.i, 0
  br i1 %.not.i.i.i.i, label %do_reg.i.i.i.i, label %entry.pascal_strings_init.exit_crit_edge.i.i.i

entry.pascal_strings_init.exit_crit_edge.i.i.i:   ; preds = %entry
  %idx.i.phi.trans.insert.i.i.i = sext i32 %tid.i.i.i.i to i64
  %slot.i.phi.trans.insert.i.i.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.phi.trans.insert.i.i.i
  %desc.i.pre.i.i.i = load ptr, ptr %slot.i.phi.trans.insert.i.i.i, align 8
  br label %bucle_arc_retain.exit

do_reg.i.i.i.i:                                   ; preds = %entry
  %count.i.i.i.i.i = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i.i.i.i = sext i32 %count.i.i.i.i.i to i64
  %slot.i.i.i.i.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i.i.i.i
  store ptr @kPascalStringDesc, ptr %slot.i.i.i.i.i, align 8
  %0 = add i32 %count.i.i.i.i.i, 1
  store i32 %0, ptr @bucle_arc_count, align 4
  store i32 %count.i.i.i.i.i, ptr @kPascalStringTypeId, align 4
  br label %bucle_arc_retain.exit

bucle_arc_retain.exit:                            ; preds = %entry.pascal_strings_init.exit_crit_edge.i.i.i, %do_reg.i.i.i.i
  %desc.i.i.i.i = phi ptr [ %desc.i.pre.i.i.i, %entry.pascal_strings_init.exit_crit_edge.i.i.i ], [ @kPascalStringDesc, %do_reg.i.i.i.i ]
  %tid.i.i.i = phi i32 [ %tid.i.i.i.i, %entry.pascal_strings_init.exit_crit_edge.i.i.i ], [ %count.i.i.i.i.i, %do_reg.i.i.i.i ]
  %szp.i.i.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i.i.i, i64 8
  %psize.i.i.i.i = load i64, ptr %szp.i.i.i.i, align 4
  %total.i.i.i.i = add i64 %psize.i.i.i.i, 16
  %hdr.i.i.i.i = tail call ptr @malloc(i64 %total.i.i.i.i)
  %1 = getelementptr inbounds nuw i8, ptr %hdr.i.i.i.i, i64 8
  store i32 %tid.i.i.i, ptr %1, align 4
  %2 = getelementptr inbounds nuw i8, ptr %hdr.i.i.i.i, i64 12
  store i32 0, ptr %2, align 4
  %payload.i.i.i.i = getelementptr i8, ptr %hdr.i.i.i.i, i64 16
  %3 = getelementptr i8, ptr %hdr.i.i.i.i, i64 24
  store i64 12, ptr %3, align 4
  %data.i.i.i = tail call dereferenceable_or_null(13) ptr @malloc(i64 13)
  %4 = getelementptr i8, ptr %hdr.i.i.i.i, i64 32
  store ptr %data.i.i.i, ptr %4, align 8
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(12) %data.i.i.i, ptr noundef nonnull align 1 dereferenceable(12) @.str.lit.5, i64 12, i1 false)
  %term.i.i = getelementptr i8, ptr %data.i.i.i, i64 12
  store i8 0, ptr %term.i.i, align 1
  store i64 12, ptr %payload.i.i.i.i, align 8
  store i64 3, ptr %hdr.i.i.i.i, align 8
  ret ptr %payload.i.i.i.i
}

; Function Attrs: nofree nounwind
define void @write_cstr(ptr readonly captures(none) %0) local_unnamed_addr #0 {
entry:
  %1 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %data = load ptr, ptr %1, align 8
  %2 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.cstr, ptr %data)
  ret void
}

; Function Attrs: nofree nounwind
define void @write_newline() local_unnamed_addr #0 {
entry:
  %putchar = tail call i32 @putchar(i32 10)
  ret void
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define ptr @bucle_arc_retain(ptr returned captures(address_is_null, ret: address, provenance) %0) local_unnamed_addr #4 {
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

; Function Attrs: nofree nounwind
declare noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #0

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite, errnomem: write)
declare noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #5

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem: none)
define noalias noundef ptr @bucle_arc_alloc(i32 %0) local_unnamed_addr #2 {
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

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem: none)
define i32 @bucle_arc_register_type(ptr %0) local_unnamed_addr #1 {
entry:
  %count = load i32, ptr @bucle_arc_count, align 4
  %idx = sext i32 %count to i64
  %slot = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx
  store ptr %0, ptr %slot, align 8
  %1 = add i32 %count, 1
  store i32 %1, ptr @bucle_arc_count, align 4
  ret i32 %count
}

; Function Attrs: mustprogress nounwind willreturn memory(readwrite, target_mem: none)
define void @pascal_string_arc_destructor(ptr readonly captures(none) %0) #6 {
entry:
  %1 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %data = load ptr, ptr %1, align 8
  tail call void @free(ptr %data)
  ret void
}

; Function Attrs: mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite)
declare void @free(ptr allocptr noundef captures(none)) local_unnamed_addr #7

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #8

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #0

attributes #0 = { nofree nounwind }
attributes #1 = { mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem: none) }
attributes #2 = { mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem: none) }
attributes #3 = { mustprogress nofree nounwind willreturn memory(readwrite, target_mem: none) }
attributes #4 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) }
attributes #5 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite, errnomem: write) "alloc-family"="malloc" }
attributes #6 = { mustprogress nounwind willreturn memory(readwrite, target_mem: none) }
attributes #7 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" }
attributes #8 = { nocallback nofree nounwind willreturn memory(argmem: readwrite) }
