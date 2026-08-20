; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

%struct.BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }

$"??_C@_06ICGJLFIM@string?$AA@" = comdat any

$"??_C@_02DKCKIIND@?$CFs?$AA@" = comdat any

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@.str.lit.3 = private unnamed_addr constant [12 x i8] c"Hello World\00", align 1
@.str.lit.8 = private unnamed_addr constant [7 x i8] c", dear\00", align 1
@kPascalStringTypeId = internal unnamed_addr global i32 0, align 4
@kPascalStringDesc = internal constant %struct.BucleArcTypeDesc { ptr @"??_C@_06ICGJLFIM@string?$AA@", i64 24, ptr @pascal_string_arc_destructor, ptr null, ptr null, ptr null }, align 8
@"??_C@_06ICGJLFIM@string?$AA@" = internal unnamed_addr constant [7 x i8] c"string\00", comdat, align 1
@"??_C@_02DKCKIIND@?$CFs?$AA@" = internal unnamed_addr constant [3 x i8] c"%s\00", comdat, align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat

define noundef i32 @main() local_unnamed_addr {
entry:
  %0 = load i32, ptr @kPascalStringTypeId, align 4
  %1 = icmp eq i32 %0, 0
  br i1 %1, label %pascal_strings_init.exit, label %entry.._crit_edge.i_crit_edge

entry.._crit_edge.i_crit_edge:                    ; preds = %entry
  %idx.i1.phi.trans.insert.i.phi.trans.insert = sext i32 %0 to i64
  %slot.i2.phi.trans.insert.i.phi.trans.insert = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i1.phi.trans.insert.i.phi.trans.insert
  %desc.i.pre.i.pre = load ptr, ptr %slot.i2.phi.trans.insert.i.phi.trans.insert, align 8
  br label %pascal_string_from_literal.exit

pascal_strings_init.exit:                         ; preds = %entry
  %count.i.i = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i = sext i32 %count.i.i to i64
  %slot.i.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i
  store ptr @kPascalStringDesc, ptr %slot.i.i, align 8
  %2 = add i32 %count.i.i, 1
  store i32 %2, ptr @bucle_arc_count, align 4
  store i32 %count.i.i, ptr @kPascalStringTypeId, align 4
  %3 = icmp eq i32 %count.i.i, 0
  br i1 %3, label %4, label %pascal_string_from_literal.exit

4:                                                ; preds = %pascal_strings_init.exit
  %idx.i.i8 = zext nneg i32 %2 to i64
  %slot.i.i9 = getelementptr inbounds nuw [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i8
  store ptr @kPascalStringDesc, ptr %slot.i.i9, align 8
  store i32 2, ptr @bucle_arc_count, align 4
  store i32 %2, ptr @kPascalStringTypeId, align 4
  br label %pascal_string_from_literal.exit

pascal_string_from_literal.exit:                  ; preds = %pascal_strings_init.exit, %entry.._crit_edge.i_crit_edge, %4
  %desc.i.i = phi ptr [ @kPascalStringDesc, %4 ], [ @kPascalStringDesc, %pascal_strings_init.exit ], [ %desc.i.pre.i.pre, %entry.._crit_edge.i_crit_edge ]
  %5 = phi i32 [ 1, %4 ], [ %count.i.i, %pascal_strings_init.exit ], [ %0, %entry.._crit_edge.i_crit_edge ]
  %szp.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i, i64 8
  %psize.i.i = load i64, ptr %szp.i.i, align 4
  %total.i.i = add i64 %psize.i.i, 16
  %hdr.i.i = tail call ptr @malloc(i64 %total.i.i)
  %6 = getelementptr i8, ptr %hdr.i.i, i64 8
  store i32 %5, ptr %6, align 4
  %7 = getelementptr inbounds nuw i8, ptr %hdr.i.i, i64 12
  store i32 0, ptr %7, align 4
  %payload.i.i = getelementptr i8, ptr %hdr.i.i, i64 16
  %8 = getelementptr i8, ptr %hdr.i.i, i64 24
  %9 = tail call dereferenceable_or_null(12) ptr @malloc(i64 noundef 12) #15
  %10 = getelementptr i8, ptr %hdr.i.i, i64 32
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(11) %9, ptr noundef nonnull align 1 dereferenceable(11) @.str.lit.3, i64 11, i1 false)
  %11 = getelementptr inbounds nuw i8, ptr %9, i64 11
  store i8 0, ptr %11, align 1
  store i64 11, ptr %payload.i.i, align 8
  store i64 2, ptr %hdr.i.i, align 8
  %12 = load i32, ptr @kPascalStringTypeId, align 4
  %13 = icmp eq i32 %12, 0
  br i1 %13, label %14, label %pascal_string_insert.exit

14:                                               ; preds = %pascal_string_from_literal.exit
  %count.i.i20 = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i21 = sext i32 %count.i.i20 to i64
  %slot.i.i22 = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i21
  store ptr @kPascalStringDesc, ptr %slot.i.i22, align 8
  %15 = add i32 %count.i.i20, 1
  store i32 %15, ptr @bucle_arc_count, align 4
  store i32 %count.i.i20, ptr @kPascalStringTypeId, align 4
  br label %pascal_string_insert.exit

pascal_string_insert.exit:                        ; preds = %pascal_string_from_literal.exit, %14
  %16 = tail call dereferenceable_or_null(33) ptr @realloc(ptr noundef nonnull %9, i64 noundef range(i64 -9223372036854775792, -9223372036854775808) 33) #16
  store ptr %16, ptr %10, align 8
  store i64 33, ptr %8, align 8
  %17 = getelementptr inbounds nuw i8, ptr %16, i64 5
  %18 = getelementptr inbounds nuw i8, ptr %16, i64 11
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(6) %18, ptr noundef nonnull align 1 dereferenceable(6) %17, i64 6, i1 false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(6) %17, ptr noundef nonnull align 1 dereferenceable(6) @.str.lit.8, i64 6, i1 false)
  %19 = getelementptr inbounds nuw i8, ptr %16, i64 17
  store i8 0, ptr %19, align 1
  %20 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_02DKCKIIND@?$CFs?$AA@", ptr noundef %16) #17
  %putchar.i = tail call i32 @putchar(i32 10)
  %21 = load i32, ptr @kPascalStringTypeId, align 4
  %22 = icmp eq i32 %21, 0
  br i1 %22, label %23, label %do_release.i

23:                                               ; preds = %pascal_string_insert.exit
  %count.i.i34 = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i35 = sext i32 %count.i.i34 to i64
  %slot.i.i36 = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i35
  store ptr @kPascalStringDesc, ptr %slot.i.i36, align 8
  %24 = add i32 %count.i.i34, 1
  store i32 %24, ptr @bucle_arc_count, align 4
  store i32 %count.i.i34, ptr @kPascalStringTypeId, align 4
  br label %do_release.i

do_release.i:                                     ; preds = %pascal_string_insert.exit, %23
  %25 = getelementptr inbounds nuw i8, ptr %16, i64 17
  store i8 33, ptr %25, align 1
  %26 = load ptr, ptr %10, align 8
  %27 = getelementptr inbounds nuw i8, ptr %26, i64 18
  store i8 0, ptr %27, align 1
  store i64 18, ptr %payload.i.i, align 8
  %28 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_02DKCKIIND@?$CFs?$AA@", ptr noundef %26) #17
  %putchar.i39 = tail call i32 @putchar(i32 10)
  %rc.i41 = load i64, ptr %hdr.i.i, align 8
  %rc1.i = add i64 %rc.i41, -1
  store i64 %rc1.i, ptr %hdr.i.i, align 8
  %29 = icmp eq i64 %rc1.i, 0
  br i1 %29, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %do_release.i
  %tid.i = load i32, ptr %6, align 4
  %idx.i = sext i32 %tid.i to i64
  %slot.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %30 = icmp eq ptr %dtor.i, null
  br i1 %30, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %do_free.i
  tail call void %dtor.i(ptr nonnull %payload.i.i), !inline_history !7
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %do_free.i
  tail call void @free(ptr nonnull %hdr.i.i)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %do_release.i, %skip_dtor.i
  ret i32 0
}

; Function Attrs: nofree nounwind
define void @write_newline() local_unnamed_addr #0 {
entry:
  %putchar = tail call i32 @putchar(i32 10)
  ret void
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define ptr @bucle_arc_retain(ptr returned captures(address_is_null, ret: address, provenance) %0) local_unnamed_addr #1 {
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
define internal void @pascal_string_arc_destructor(ptr noundef readonly captures(none) %0) #2 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8
  tail call void @free(ptr noundef %3)
  ret void
}

; Function Attrs: mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local void @free(ptr allocptr noundef captures(none)) local_unnamed_addr #3

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem: none) uwtable
define dso_local void @pascal_strings_init() local_unnamed_addr #4 {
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
define dso_local i32 @bucle_arc_register_type(ptr noundef %0) local_unnamed_addr #5 {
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
define dso_local noalias noundef ptr @bucle_arc_alloc(i32 noundef %0) local_unnamed_addr #6 {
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
declare dso_local noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #7

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, target_mem: none) uwtable
define dso_local noalias noundef ptr @pascal_string_from_literal(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #8 {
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
  %13 = tail call ptr @malloc(i64 noundef %12) #15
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
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #9

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @pascal_string_length(ptr noundef readonly captures(none) %0) local_unnamed_addr #10 {
  %2 = load i64, ptr %0, align 8
  ret i64 %2
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smin.i64(i64, i64) #11

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smax.i64(i64, i64) #11

; Function Attrs: mustprogress nounwind willreturn memory(readwrite, target_mem: none) uwtable
define dso_local void @pascal_string_insert(ptr noundef readonly captures(none) %0, ptr noundef captures(none) %1, i64 noundef %2) local_unnamed_addr #2 {
  %4 = load i64, ptr %0, align 8
  %5 = icmp eq i64 %4, 0
  br i1 %5, label %35, label %6

6:                                                ; preds = %3
  %7 = load i64, ptr %1, align 8
  %8 = add nsw i64 %7, %4
  %9 = tail call i64 @llvm.smax.i64(i64 %2, i64 1)
  %10 = add nsw i64 %9, -1
  %11 = tail call i64 @llvm.smin.i64(i64 %10, i64 %7)
  %12 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %13 = load i64, ptr %12, align 8
  %14 = icmp slt i64 %8, %13
  br i1 %14, label %15, label %18

15:                                               ; preds = %6
  %16 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %17 = load ptr, ptr %16, align 8
  br label %23

18:                                               ; preds = %6
  %19 = add nsw i64 %8, 16
  %20 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %21 = load ptr, ptr %20, align 8
  %22 = tail call ptr @realloc(ptr noundef %21, i64 noundef range(i64 -9223372036854775792, -9223372036854775808) %19) #16
  store ptr %22, ptr %20, align 8
  store i64 %19, ptr %12, align 8
  br label %23

23:                                               ; preds = %15, %18
  %24 = phi ptr [ %17, %15 ], [ %22, %18 ]
  %25 = sub nsw i64 %7, %11
  %26 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %27 = getelementptr inbounds i8, ptr %24, i64 %11
  %28 = getelementptr inbounds i8, ptr %27, i64 %4
  tail call void @llvm.memmove.p0.p0.i64(ptr nonnull align 1 %28, ptr align 1 %27, i64 %25, i1 false)
  %29 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %30 = load ptr, ptr %29, align 8
  %31 = load ptr, ptr %26, align 8
  %32 = getelementptr inbounds i8, ptr %31, i64 %11
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %32, ptr align 1 %30, i64 %4, i1 false)
  %33 = load ptr, ptr %26, align 8
  %34 = getelementptr inbounds i8, ptr %33, i64 %8
  store i8 0, ptr %34, align 1
  store i64 %8, ptr %1, align 8
  br label %35

35:                                               ; preds = %3, %23
  ret void
}

; Function Attrs: mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite, errnomem: write)
declare dso_local noalias noundef ptr @realloc(ptr allocptr noundef captures(none), i64 noundef) local_unnamed_addr #12

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memmove.p0.p0.i64(ptr writeonly captures(none), ptr readonly captures(none), i64, i1 immarg) #9

; Function Attrs: nofree nounwind uwtable
define dso_local void @write_cstr(ptr noundef readonly captures(none) %0) local_unnamed_addr #13 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_02DKCKIIND@?$CFs?$AA@", ptr noundef %3) #17
  ret void
}

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #14

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #0

attributes #0 = { nofree nounwind }
attributes #1 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { mustprogress nounwind willreturn memory(readwrite, target_mem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #3 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #4 = { mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #5 = { mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem: none) "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #6 = { mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem: none) "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #7 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite, errnomem: write) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #8 = { mustprogress nofree nounwind willreturn memory(readwrite, target_mem: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #9 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #10 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #11 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #12 = { mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite, errnomem: write) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #13 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #14 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #15 = { allocsize(0) }
attributes #16 = { allocsize(1) }
attributes #17 = { nounwind }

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
!7 = !{ptr @bucle_arc_release}
