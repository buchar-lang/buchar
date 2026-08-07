; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

%BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@.str.lit.3 = private unnamed_addr constant [7 x i8] c"abcdef\00", align 1
@.str.lit.12 = private unnamed_addr constant [4 x i8] c"XYZ\00", align 1
@.fmt.cstr = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@kPascalStringTypeId = internal unnamed_addr global i32 0
@.str.pascal_typename = private unnamed_addr constant [7 x i8] c"string\00", align 1
@kPascalStringDesc = internal constant %BucleArcTypeDesc { ptr @.str.pascal_typename, i64 24, ptr @pascal_string_arc_destructor, ptr null, ptr null, ptr null }
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat

; Function Attrs: nounwind
define noundef i32 @main() local_unnamed_addr #0 {
entry:
  %tid.i = load i32, ptr @kPascalStringTypeId, align 4
  %.not.i = icmp eq i32 %tid.i, 0
  br i1 %.not.i, label %pascal_strings_init.exit, label %bucle_arc_retain.exit

pascal_strings_init.exit:                         ; preds = %entry
  %count.i.i = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i = sext i32 %count.i.i to i64
  %slot.i.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i
  store ptr @kPascalStringDesc, ptr %slot.i.i, align 8
  %0 = add i32 %count.i.i, 1
  store i32 %0, ptr @bucle_arc_count, align 4
  store i32 %count.i.i, ptr @kPascalStringTypeId, align 4
  %.not.i.i.i = icmp eq i32 %count.i.i, 0
  br i1 %.not.i.i.i, label %do_reg.i.i.i, label %bucle_arc_retain.exit

do_reg.i.i.i:                                     ; preds = %pascal_strings_init.exit
  %idx.i.i.i.i = zext nneg i32 %0 to i64
  %slot.i.i.i.i = getelementptr inbounds nuw [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i.i.i
  store ptr @kPascalStringDesc, ptr %slot.i.i.i.i, align 8
  store i32 2, ptr @bucle_arc_count, align 4
  store i32 %0, ptr @kPascalStringTypeId, align 4
  br label %bucle_arc_retain.exit

bucle_arc_retain.exit:                            ; preds = %pascal_strings_init.exit, %entry, %do_reg.i.i.i
  %data.i.i = tail call dereferenceable_or_null(7) ptr @malloc(i64 7)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(6) %data.i.i, ptr noundef nonnull align 1 dereferenceable(6) @.str.lit.3, i64 6, i1 false)
  %term.i = getelementptr i8, ptr %data.i.i, i64 6
  store i8 0, ptr %term.i, align 1
  %1 = getelementptr i8, ptr %data.i.i, i64 3
  store i8 0, ptr %1, align 1
  %2 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.cstr, ptr nonnull %data.i.i)
  %putchar.i = tail call i32 @putchar(i32 10)
  %tid.i.i.i8 = load i32, ptr @kPascalStringTypeId, align 4
  %.not.i.i.i9 = icmp eq i32 %tid.i.i.i8, 0
  br i1 %.not.i.i.i9, label %do_reg.i.i.i23, label %bucle_arc_release.exit

do_reg.i.i.i23:                                   ; preds = %bucle_arc_retain.exit
  %count.i.i.i.i24 = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i.i.i25 = sext i32 %count.i.i.i.i24 to i64
  %slot.i.i.i.i26 = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i.i.i25
  store ptr @kPascalStringDesc, ptr %slot.i.i.i.i26, align 8
  %3 = add i32 %count.i.i.i.i24, 1
  store i32 %3, ptr @bucle_arc_count, align 4
  store i32 %count.i.i.i.i24, ptr @kPascalStringTypeId, align 4
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %do_reg.i.i.i23, %bucle_arc_retain.exit
  %rdata.i = tail call dereferenceable_or_null(22) ptr @realloc(ptr nonnull %data.i.i, i64 22)
  %4 = getelementptr i8, ptr %rdata.i, i64 3
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(3) %4, ptr noundef nonnull align 1 dereferenceable(3) @.str.lit.12, i64 3, i1 false)
  %5 = getelementptr i8, ptr %rdata.i, i64 6
  store i8 0, ptr %5, align 1
  %6 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.cstr, ptr %rdata.i)
  %putchar.i34 = tail call i32 @putchar(i32 10)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(3) %rdata.i, ptr noundef nonnull align 1 dereferenceable(3) %4, i64 3, i1 false)
  store i8 0, ptr %4, align 1
  %7 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.cstr, ptr nonnull %rdata.i)
  %putchar.i44 = tail call i32 @putchar(i32 10)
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

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, target_mem: none)
define noalias noundef ptr @pascal_string_from_literal(ptr readonly captures(none) %0, i64 %1) local_unnamed_addr #2 {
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

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem: none)
define void @pascal_string_delete(ptr captures(none) %0, i64 %1, i64 %2) local_unnamed_addr #3 {
entry:
  %slen = load i64, ptr %0, align 4
  %at0 = add i64 %1, -1
  %3 = icmp slt i64 %2, 1
  %4 = icmp sge i64 %at0, %slen
  %skip = or i1 %3, %4
  br i1 %skip, label %exit, label %do_del

do_del:                                           ; preds = %entry
  %avail = sub i64 %slen, %at0
  %actual = tail call i64 @llvm.smin.i64(i64 %2, i64 %avail)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %sdata = load ptr, ptr %5, align 8
  %6 = getelementptr i8, ptr %sdata, i64 %at0
  %7 = getelementptr i8, ptr %6, i64 %actual
  %tail = sub i64 %avail, %actual
  tail call void @llvm.memmove.p0.p0.i64(ptr align 1 %6, ptr align 1 %7, i64 %tail, i1 false)
  %newlen = sub i64 %slen, %actual
  %8 = getelementptr i8, ptr %sdata, i64 %newlen
  store i8 0, ptr %8, align 1
  store i64 %newlen, ptr %0, align 8
  br label %exit

exit:                                             ; preds = %do_del, %entry
  ret void
}

; Function Attrs: nofree nounwind
define void @write_cstr(ptr readonly captures(none) %0) local_unnamed_addr #4 {
entry:
  %1 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %data = load ptr, ptr %1, align 8
  %2 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.cstr, ptr %data)
  ret void
}

; Function Attrs: nofree nounwind
define void @write_newline() local_unnamed_addr #4 {
entry:
  %putchar = tail call i32 @putchar(i32 10)
  ret void
}

; Function Attrs: mustprogress nounwind willreturn memory(readwrite, target_mem: none)
define void @pascal_string_insert(ptr readonly captures(none) %0, ptr captures(none) %1, i64 %2) local_unnamed_addr #5 {
entry:
  %sublen = load i64, ptr %0, align 4
  %3 = icmp eq i64 %sublen, 0
  br i1 %3, label %exit, label %do_insert

do_insert:                                        ; preds = %entry
  %slen = load i64, ptr %1, align 4
  %4 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %scap = load i64, ptr %4, align 4
  %newlen = add i64 %slen, %sublen
  %5 = add i64 %2, -1
  %6 = tail call i64 @llvm.smax.i64(i64 %5, i64 0)
  %at = tail call i64 @llvm.smin.i64(i64 %6, i64 %slen)
  %sdatap = getelementptr inbounds nuw i8, ptr %1, i64 16
  %sdata = load ptr, ptr %sdatap, align 8
  %.not = icmp slt i64 %newlen, %scap
  %7 = add i64 %newlen, 16
  %rdata = tail call ptr @realloc(ptr %sdata, i64 %7)
  %fdata = select i1 %.not, ptr %sdata, ptr %rdata
  store ptr %fdata, ptr %sdatap, align 8
  %8 = select i1 %.not, i64 %scap, i64 %7
  store i64 %8, ptr %4, align 8
  %tail = sub i64 %slen, %at
  %9 = getelementptr i8, ptr %fdata, i64 %at
  %10 = getelementptr i8, ptr %9, i64 %sublen
  tail call void @llvm.memmove.p0.p0.i64(ptr align 1 %10, ptr align 1 %9, i64 %tail, i1 false)
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %subdata = load ptr, ptr %11, align 8
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %9, ptr align 1 %subdata, i64 %sublen, i1 false)
  %12 = getelementptr i8, ptr %fdata, i64 %newlen
  store i8 0, ptr %12, align 1
  store i64 %newlen, ptr %1, align 8
  br label %exit

exit:                                             ; preds = %do_insert, %entry
  ret void
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define ptr @bucle_arc_retain(ptr returned captures(address_is_null, ret: address, provenance) %0) local_unnamed_addr #6 {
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
declare noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #4

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite, errnomem: write)
declare noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #7

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem: none)
define noalias noundef ptr @bucle_arc_alloc(i32 %0) local_unnamed_addr #8 {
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
define void @pascal_string_arc_destructor(ptr readonly captures(none) %0) #5 {
entry:
  %1 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %data = load ptr, ptr %1, align 8
  tail call void @free(ptr %data)
  ret void
}

; Function Attrs: mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite)
declare void @free(ptr allocptr noundef captures(none)) local_unnamed_addr #9

; Function Attrs: mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite, errnomem: write)
declare noalias noundef ptr @realloc(ptr allocptr captures(none), i64 noundef) local_unnamed_addr #10

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #11

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smin.i64(i64, i64) #12

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memmove.p0.p0.i64(ptr writeonly captures(none), ptr readonly captures(none), i64, i1 immarg) #11

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #4

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smax.i64(i64, i64) #12

attributes #0 = { nounwind }
attributes #1 = { mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem: none) }
attributes #2 = { mustprogress nofree nounwind willreturn memory(readwrite, target_mem: none) }
attributes #3 = { mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem: none) }
attributes #4 = { nofree nounwind }
attributes #5 = { mustprogress nounwind willreturn memory(readwrite, target_mem: none) }
attributes #6 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) }
attributes #7 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite, errnomem: write) "alloc-family"="malloc" }
attributes #8 = { mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem: none) }
attributes #9 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" }
attributes #10 = { mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite, errnomem: write) "alloc-family"="malloc" }
attributes #11 = { nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #12 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
