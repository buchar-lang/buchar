; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

%struct.BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }

$"??_C@_06ICGJLFIM@string?$AA@" = comdat any

$"??_C@_02DKCKIIND@?$CFs?$AA@" = comdat any

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@msg = external local_unnamed_addr global ptr
@.str.lit.3 = private unnamed_addr constant [6 x i8] c"hello\00", align 1
@.str.lit.13 = private unnamed_addr constant [6 x i8] c"world\00", align 1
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
  br label %bucle_arc_retain.exit

pascal_strings_init.exit:                         ; preds = %entry
  %count.i.i = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i = sext i32 %count.i.i to i64
  %slot.i.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i
  store ptr @kPascalStringDesc, ptr %slot.i.i, align 8
  %2 = add i32 %count.i.i, 1
  store i32 %2, ptr @bucle_arc_count, align 4
  store i32 %count.i.i, ptr @kPascalStringTypeId, align 4
  %3 = icmp eq i32 %count.i.i, 0
  br i1 %3, label %4, label %bucle_arc_retain.exit

4:                                                ; preds = %pascal_strings_init.exit
  %idx.i.i4 = zext nneg i32 %2 to i64
  %slot.i.i5 = getelementptr inbounds nuw [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i4
  store ptr @kPascalStringDesc, ptr %slot.i.i5, align 8
  store i32 2, ptr @bucle_arc_count, align 4
  store i32 %2, ptr @kPascalStringTypeId, align 4
  br label %bucle_arc_retain.exit

bucle_arc_retain.exit:                            ; preds = %pascal_strings_init.exit, %entry.._crit_edge.i_crit_edge, %4
  %desc.i.i = phi ptr [ @kPascalStringDesc, %4 ], [ @kPascalStringDesc, %pascal_strings_init.exit ], [ %desc.i.pre.i.pre, %entry.._crit_edge.i_crit_edge ]
  %5 = phi i32 [ 1, %4 ], [ %count.i.i, %pascal_strings_init.exit ], [ %0, %entry.._crit_edge.i_crit_edge ]
  %szp.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i, i64 8
  %psize.i.i = load i64, ptr %szp.i.i, align 4
  %total.i.i = add i64 %psize.i.i, 16
  %hdr.i.i = tail call ptr @malloc(i64 %total.i.i)
  %6 = getelementptr inbounds nuw i8, ptr %hdr.i.i, i64 8
  store i32 %5, ptr %6, align 4
  %7 = getelementptr inbounds nuw i8, ptr %hdr.i.i, i64 12
  store i32 0, ptr %7, align 4
  %payload.i.i = getelementptr i8, ptr %hdr.i.i, i64 16
  %8 = getelementptr i8, ptr %hdr.i.i, i64 24
  store i64 5, ptr %8, align 8
  %9 = tail call dereferenceable_or_null(6) ptr @malloc(i64 noundef 6) #12
  %10 = getelementptr i8, ptr %hdr.i.i, i64 32
  store ptr %9, ptr %10, align 8
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(5) %9, ptr noundef nonnull align 1 dereferenceable(5) @.str.lit.3, i64 5, i1 false)
  %11 = getelementptr inbounds nuw i8, ptr %9, i64 5
  store i8 0, ptr %11, align 1
  store i64 5, ptr %payload.i.i, align 8
  store i64 2, ptr %hdr.i.i, align 8
  %12 = load ptr, ptr @msg, align 8
  %13 = icmp eq ptr %12, null
  br i1 %13, label %bucle_arc_release.exit, label %do_release.i

do_release.i:                                     ; preds = %bucle_arc_retain.exit
  %hdr.i6 = getelementptr i8, ptr %12, i64 -16
  %rc.i7 = load i64, ptr %hdr.i6, align 4
  %rc1.i = add i64 %rc.i7, -1
  store i64 %rc1.i, ptr %hdr.i6, align 4
  %14 = icmp eq i64 %rc1.i, 0
  br i1 %14, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %do_release.i
  %tidp.i = getelementptr i8, ptr %12, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %idx.i = sext i32 %tid.i to i64
  %slot.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %15 = icmp eq ptr %dtor.i, null
  br i1 %15, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %do_free.i
  tail call void %dtor.i(ptr nonnull %12), !inline_history !7
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %do_free.i
  tail call void @free(ptr %hdr.i6)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %bucle_arc_retain.exit, %do_release.i, %skip_dtor.i
  store ptr %payload.i.i, ptr @msg, align 8
  %16 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_02DKCKIIND@?$CFs?$AA@", ptr noundef nonnull %9) #13
  %putchar.i = tail call i32 @putchar(i32 10)
  %17 = load ptr, ptr @msg, align 8
  %18 = icmp eq ptr %17, null
  br i1 %18, label %bucle_arc_retain.exit11, label %do_retain.i8

do_retain.i8:                                     ; preds = %bucle_arc_release.exit
  %hdr.i9 = getelementptr i8, ptr %17, i64 -16
  %rc.i10 = load i64, ptr %hdr.i9, align 4
  %19 = add i64 %rc.i10, 1
  store i64 %19, ptr %hdr.i9, align 4
  br label %bucle_arc_retain.exit11

bucle_arc_retain.exit11:                          ; preds = %bucle_arc_release.exit, %do_retain.i8
  %20 = load i32, ptr @kPascalStringTypeId, align 4
  %21 = icmp eq i32 %20, 0
  br i1 %21, label %22, label %._crit_edge.i12

._crit_edge.i12:                                  ; preds = %bucle_arc_retain.exit11
  %idx.i1.phi.trans.insert.i13 = sext i32 %20 to i64
  %slot.i2.phi.trans.insert.i14 = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i1.phi.trans.insert.i13
  %desc.i.pre.i15 = load ptr, ptr %slot.i2.phi.trans.insert.i14, align 8
  br label %bucle_arc_retain.exit29

22:                                               ; preds = %bucle_arc_retain.exit11
  %count.i.i22 = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i23 = sext i32 %count.i.i22 to i64
  %slot.i.i24 = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i23
  store ptr @kPascalStringDesc, ptr %slot.i.i24, align 8
  %23 = add i32 %count.i.i22, 1
  store i32 %23, ptr @bucle_arc_count, align 4
  store i32 %count.i.i22, ptr @kPascalStringTypeId, align 4
  br label %bucle_arc_retain.exit29

bucle_arc_retain.exit29:                          ; preds = %._crit_edge.i12, %22
  %desc.i.i16 = phi ptr [ %desc.i.pre.i15, %._crit_edge.i12 ], [ @kPascalStringDesc, %22 ]
  %24 = phi i32 [ %20, %._crit_edge.i12 ], [ %count.i.i22, %22 ]
  %szp.i.i17 = getelementptr inbounds nuw i8, ptr %desc.i.i16, i64 8
  %psize.i.i18 = load i64, ptr %szp.i.i17, align 4
  %total.i.i19 = add i64 %psize.i.i18, 16
  %hdr.i.i20 = tail call ptr @malloc(i64 %total.i.i19)
  %25 = getelementptr inbounds nuw i8, ptr %hdr.i.i20, i64 8
  store i32 %24, ptr %25, align 4
  %26 = getelementptr inbounds nuw i8, ptr %hdr.i.i20, i64 12
  store i32 0, ptr %26, align 4
  %payload.i.i21 = getelementptr i8, ptr %hdr.i.i20, i64 16
  %27 = getelementptr i8, ptr %hdr.i.i20, i64 24
  store i64 5, ptr %27, align 8
  %28 = tail call dereferenceable_or_null(6) ptr @malloc(i64 noundef 6) #12
  %29 = getelementptr i8, ptr %hdr.i.i20, i64 32
  store ptr %28, ptr %29, align 8
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(5) %28, ptr noundef nonnull align 1 dereferenceable(5) @.str.lit.13, i64 5, i1 false)
  %30 = getelementptr inbounds nuw i8, ptr %28, i64 5
  store i8 0, ptr %30, align 1
  store i64 5, ptr %payload.i.i21, align 8
  store i64 2, ptr %hdr.i.i20, align 8
  %31 = load ptr, ptr @msg, align 8
  %32 = icmp eq ptr %31, null
  br i1 %32, label %do_release.i47, label %do_release.i30

do_release.i30:                                   ; preds = %bucle_arc_retain.exit29
  %hdr.i31 = getelementptr i8, ptr %31, i64 -16
  %rc.i32 = load i64, ptr %hdr.i31, align 4
  %rc1.i33 = add i64 %rc.i32, -1
  store i64 %rc1.i33, ptr %hdr.i31, align 4
  %33 = icmp eq i64 %rc1.i33, 0
  br i1 %33, label %do_free.i34, label %do_release.i47

do_free.i34:                                      ; preds = %do_release.i30
  %tidp.i35 = getelementptr i8, ptr %31, i64 -8
  %tid.i36 = load i32, ptr %tidp.i35, align 4
  %idx.i37 = sext i32 %tid.i36 to i64
  %slot.i38 = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i37
  %desc.i39 = load ptr, ptr %slot.i38, align 8
  %dtorp.i40 = getelementptr inbounds nuw i8, ptr %desc.i39, i64 16
  %dtor.i41 = load ptr, ptr %dtorp.i40, align 8
  %34 = icmp eq ptr %dtor.i41, null
  br i1 %34, label %skip_dtor.i43, label %call_dtor.i42

call_dtor.i42:                                    ; preds = %do_free.i34
  tail call void %dtor.i41(ptr nonnull %31), !inline_history !7
  br label %skip_dtor.i43

skip_dtor.i43:                                    ; preds = %call_dtor.i42, %do_free.i34
  tail call void @free(ptr %hdr.i31)
  br label %do_release.i47

do_release.i47:                                   ; preds = %skip_dtor.i43, %do_release.i30, %bucle_arc_retain.exit29
  store ptr %payload.i.i21, ptr @msg, align 8
  %35 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_02DKCKIIND@?$CFs?$AA@", ptr noundef nonnull %28) #13
  %putchar.i45 = tail call i32 @putchar(i32 10)
  %36 = getelementptr inbounds nuw i8, ptr %17, i64 16
  %37 = load ptr, ptr %36, align 8
  %38 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_02DKCKIIND@?$CFs?$AA@", ptr noundef %37) #13
  %putchar.i46 = tail call i32 @putchar(i32 10)
  tail call void @strstore_final()
  %hdr.i48 = getelementptr i8, ptr %17, i64 -16
  %rc.i49 = load i64, ptr %hdr.i48, align 8
  %rc1.i50 = add i64 %rc.i49, -1
  store i64 %rc1.i50, ptr %hdr.i48, align 8
  %39 = icmp eq i64 %rc1.i50, 0
  br i1 %39, label %do_free.i51, label %bucle_arc_release.exit61

do_free.i51:                                      ; preds = %do_release.i47
  %tidp.i52 = getelementptr i8, ptr %17, i64 -8
  %tid.i53 = load i32, ptr %tidp.i52, align 4
  %idx.i54 = sext i32 %tid.i53 to i64
  %slot.i55 = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i54
  %desc.i56 = load ptr, ptr %slot.i55, align 8
  %dtorp.i57 = getelementptr inbounds nuw i8, ptr %desc.i56, i64 16
  %dtor.i58 = load ptr, ptr %dtorp.i57, align 8
  %40 = icmp eq ptr %dtor.i58, null
  br i1 %40, label %skip_dtor.i60, label %call_dtor.i59

call_dtor.i59:                                    ; preds = %do_free.i51
  tail call void %dtor.i58(ptr nonnull %17), !inline_history !7
  br label %skip_dtor.i60

skip_dtor.i60:                                    ; preds = %call_dtor.i59, %do_free.i51
  tail call void @free(ptr %hdr.i48)
  br label %bucle_arc_release.exit61

bucle_arc_release.exit61:                         ; preds = %do_release.i47, %skip_dtor.i60
  ret i32 0
}

; Function Attrs: nofree nounwind
define void @write_newline() local_unnamed_addr #0 {
entry:
  %putchar = tail call i32 @putchar(i32 10)
  ret void
}

declare void @strstore_final() local_unnamed_addr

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
  %13 = tail call ptr @malloc(i64 noundef %12) #12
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

; Function Attrs: nofree nounwind uwtable
define dso_local void @write_cstr(ptr noundef readonly captures(none) %0) local_unnamed_addr #10 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_02DKCKIIND@?$CFs?$AA@", ptr noundef %3) #13
  ret void
}

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #11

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
attributes #10 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #11 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #12 = { allocsize(0) }
attributes #13 = { nounwind }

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
