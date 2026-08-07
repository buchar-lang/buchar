; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

%BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@msg = external local_unnamed_addr global ptr
@.str.lit.3 = private unnamed_addr constant [6 x i8] c"hello\00", align 1
@.str.lit.13 = private unnamed_addr constant [6 x i8] c"world\00", align 1
@.fmt.cstr = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@kPascalStringTypeId = internal unnamed_addr global i32 0
@.str.pascal_typename = private unnamed_addr constant [7 x i8] c"string\00", align 1
@kPascalStringDesc = internal constant %BucleArcTypeDesc { ptr @.str.pascal_typename, i64 24, ptr @pascal_string_arc_destructor, ptr null, ptr null, ptr null }
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat

define noundef i32 @main() local_unnamed_addr {
entry:
  %tid.i = load i32, ptr @kPascalStringTypeId, align 4
  %.not.i = icmp eq i32 %tid.i, 0
  br i1 %.not.i, label %pascal_strings_init.exit, label %entry.entry.pascal_strings_init.exit_crit_edge.i.i_crit_edge

entry.entry.pascal_strings_init.exit_crit_edge.i.i_crit_edge: ; preds = %entry
  %idx.i.phi.trans.insert.i.i.phi.trans.insert = sext i32 %tid.i to i64
  %slot.i.phi.trans.insert.i.i.phi.trans.insert = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.phi.trans.insert.i.i.phi.trans.insert
  %desc.i.pre.i.i.pre = load ptr, ptr %slot.i.phi.trans.insert.i.i.phi.trans.insert, align 8
  br label %bucle_arc_retain.exit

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

bucle_arc_retain.exit:                            ; preds = %pascal_strings_init.exit, %entry.entry.pascal_strings_init.exit_crit_edge.i.i_crit_edge, %do_reg.i.i.i
  %desc.i.i.i = phi ptr [ @kPascalStringDesc, %do_reg.i.i.i ], [ @kPascalStringDesc, %pascal_strings_init.exit ], [ %desc.i.pre.i.i.pre, %entry.entry.pascal_strings_init.exit_crit_edge.i.i_crit_edge ]
  %tid.i.i = phi i32 [ 1, %do_reg.i.i.i ], [ %count.i.i, %pascal_strings_init.exit ], [ %tid.i, %entry.entry.pascal_strings_init.exit_crit_edge.i.i_crit_edge ]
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
  store i64 5, ptr %3, align 4
  %data.i.i = tail call dereferenceable_or_null(6) ptr @malloc(i64 6)
  %4 = getelementptr i8, ptr %hdr.i.i.i, i64 32
  store ptr %data.i.i, ptr %4, align 8
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(5) %data.i.i, ptr noundef nonnull align 1 dereferenceable(5) @.str.lit.3, i64 5, i1 false)
  %term.i = getelementptr i8, ptr %data.i.i, i64 5
  store i8 0, ptr %term.i, align 1
  store i64 5, ptr %payload.i.i.i, align 8
  store i64 2, ptr %hdr.i.i.i, align 8
  %5 = load ptr, ptr @msg, align 8
  %6 = icmp eq ptr %5, null
  br i1 %6, label %bucle_arc_release.exit, label %do_release.i

do_release.i:                                     ; preds = %bucle_arc_retain.exit
  %hdr.i3 = getelementptr i8, ptr %5, i64 -16
  %rc.i4 = load i64, ptr %hdr.i3, align 4
  %rc1.i = add i64 %rc.i4, -1
  store i64 %rc1.i, ptr %hdr.i3, align 4
  %7 = icmp eq i64 %rc1.i, 0
  br i1 %7, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %do_release.i
  %tidp.i = getelementptr i8, ptr %5, i64 -8
  %tid.i5 = load i32, ptr %tidp.i, align 4
  %idx.i = sext i32 %tid.i5 to i64
  %slot.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %8 = icmp eq ptr %dtor.i, null
  br i1 %8, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %do_free.i
  tail call void %dtor.i(ptr nonnull %5), !inline_history !0
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %do_free.i
  tail call void @free(ptr %hdr.i3)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %bucle_arc_retain.exit, %do_release.i, %skip_dtor.i
  store ptr %payload.i.i.i, ptr @msg, align 8
  %9 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.cstr, ptr nonnull %data.i.i)
  %putchar.i = tail call i32 @putchar(i32 10)
  %10 = load ptr, ptr @msg, align 8
  %11 = icmp eq ptr %10, null
  br i1 %11, label %bucle_arc_retain.exit9, label %do_retain.i6

do_retain.i6:                                     ; preds = %bucle_arc_release.exit
  %hdr.i7 = getelementptr i8, ptr %10, i64 -16
  %rc.i8 = load i64, ptr %hdr.i7, align 4
  %12 = add i64 %rc.i8, 1
  store i64 %12, ptr %hdr.i7, align 4
  br label %bucle_arc_retain.exit9

bucle_arc_retain.exit9:                           ; preds = %bucle_arc_release.exit, %do_retain.i6
  %tid.i.i.i10 = load i32, ptr @kPascalStringTypeId, align 4
  %.not.i.i.i11 = icmp eq i32 %tid.i.i.i10, 0
  br i1 %.not.i.i.i11, label %do_reg.i.i.i25, label %entry.pascal_strings_init.exit_crit_edge.i.i12

entry.pascal_strings_init.exit_crit_edge.i.i12:   ; preds = %bucle_arc_retain.exit9
  %idx.i.phi.trans.insert.i.i13 = sext i32 %tid.i.i.i10 to i64
  %slot.i.phi.trans.insert.i.i14 = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.phi.trans.insert.i.i13
  %desc.i.pre.i.i15 = load ptr, ptr %slot.i.phi.trans.insert.i.i14, align 8
  br label %bucle_arc_retain.exit33

do_reg.i.i.i25:                                   ; preds = %bucle_arc_retain.exit9
  %count.i.i.i.i26 = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i.i.i27 = sext i32 %count.i.i.i.i26 to i64
  %slot.i.i.i.i28 = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i.i.i27
  store ptr @kPascalStringDesc, ptr %slot.i.i.i.i28, align 8
  %13 = add i32 %count.i.i.i.i26, 1
  store i32 %13, ptr @bucle_arc_count, align 4
  store i32 %count.i.i.i.i26, ptr @kPascalStringTypeId, align 4
  br label %bucle_arc_retain.exit33

bucle_arc_retain.exit33:                          ; preds = %entry.pascal_strings_init.exit_crit_edge.i.i12, %do_reg.i.i.i25
  %desc.i.i.i16 = phi ptr [ %desc.i.pre.i.i15, %entry.pascal_strings_init.exit_crit_edge.i.i12 ], [ @kPascalStringDesc, %do_reg.i.i.i25 ]
  %tid.i.i17 = phi i32 [ %tid.i.i.i10, %entry.pascal_strings_init.exit_crit_edge.i.i12 ], [ %count.i.i.i.i26, %do_reg.i.i.i25 ]
  %szp.i.i.i18 = getelementptr inbounds nuw i8, ptr %desc.i.i.i16, i64 8
  %psize.i.i.i19 = load i64, ptr %szp.i.i.i18, align 4
  %total.i.i.i20 = add i64 %psize.i.i.i19, 16
  %hdr.i.i.i21 = tail call ptr @malloc(i64 %total.i.i.i20)
  %14 = getelementptr inbounds nuw i8, ptr %hdr.i.i.i21, i64 8
  store i32 %tid.i.i17, ptr %14, align 4
  %15 = getelementptr inbounds nuw i8, ptr %hdr.i.i.i21, i64 12
  store i32 0, ptr %15, align 4
  %payload.i.i.i22 = getelementptr i8, ptr %hdr.i.i.i21, i64 16
  %16 = getelementptr i8, ptr %hdr.i.i.i21, i64 24
  store i64 5, ptr %16, align 4
  %data.i.i23 = tail call dereferenceable_or_null(6) ptr @malloc(i64 6)
  %17 = getelementptr i8, ptr %hdr.i.i.i21, i64 32
  store ptr %data.i.i23, ptr %17, align 8
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(5) %data.i.i23, ptr noundef nonnull align 1 dereferenceable(5) @.str.lit.13, i64 5, i1 false)
  %term.i24 = getelementptr i8, ptr %data.i.i23, i64 5
  store i8 0, ptr %term.i24, align 1
  store i64 5, ptr %payload.i.i.i22, align 8
  store i64 2, ptr %hdr.i.i.i21, align 8
  %18 = load ptr, ptr @msg, align 8
  %19 = icmp eq ptr %18, null
  br i1 %19, label %do_release.i53, label %do_release.i34

do_release.i34:                                   ; preds = %bucle_arc_retain.exit33
  %hdr.i35 = getelementptr i8, ptr %18, i64 -16
  %rc.i36 = load i64, ptr %hdr.i35, align 4
  %rc1.i37 = add i64 %rc.i36, -1
  store i64 %rc1.i37, ptr %hdr.i35, align 4
  %20 = icmp eq i64 %rc1.i37, 0
  br i1 %20, label %do_free.i38, label %do_release.i53

do_free.i38:                                      ; preds = %do_release.i34
  %tidp.i39 = getelementptr i8, ptr %18, i64 -8
  %tid.i40 = load i32, ptr %tidp.i39, align 4
  %idx.i41 = sext i32 %tid.i40 to i64
  %slot.i42 = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i41
  %desc.i43 = load ptr, ptr %slot.i42, align 8
  %dtorp.i44 = getelementptr inbounds nuw i8, ptr %desc.i43, i64 16
  %dtor.i45 = load ptr, ptr %dtorp.i44, align 8
  %21 = icmp eq ptr %dtor.i45, null
  br i1 %21, label %skip_dtor.i47, label %call_dtor.i46

call_dtor.i46:                                    ; preds = %do_free.i38
  tail call void %dtor.i45(ptr nonnull %18), !inline_history !0
  br label %skip_dtor.i47

skip_dtor.i47:                                    ; preds = %call_dtor.i46, %do_free.i38
  tail call void @free(ptr %hdr.i35)
  br label %do_release.i53

do_release.i53:                                   ; preds = %skip_dtor.i47, %do_release.i34, %bucle_arc_retain.exit33
  store ptr %payload.i.i.i22, ptr @msg, align 8
  %22 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.cstr, ptr nonnull %data.i.i23)
  %putchar.i50 = tail call i32 @putchar(i32 10)
  %23 = getelementptr inbounds nuw i8, ptr %10, i64 16
  %data.i51 = load ptr, ptr %23, align 8
  %24 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.cstr, ptr %data.i51)
  %putchar.i52 = tail call i32 @putchar(i32 10)
  tail call void @strstore_final()
  %hdr.i54 = getelementptr i8, ptr %10, i64 -16
  %rc.i55 = load i64, ptr %hdr.i54, align 8
  %rc1.i56 = add i64 %rc.i55, -1
  store i64 %rc1.i56, ptr %hdr.i54, align 8
  %25 = icmp eq i64 %rc1.i56, 0
  br i1 %25, label %do_free.i57, label %bucle_arc_release.exit67

do_free.i57:                                      ; preds = %do_release.i53
  %tidp.i58 = getelementptr i8, ptr %10, i64 -8
  %tid.i59 = load i32, ptr %tidp.i58, align 4
  %idx.i60 = sext i32 %tid.i59 to i64
  %slot.i61 = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i60
  %desc.i62 = load ptr, ptr %slot.i61, align 8
  %dtorp.i63 = getelementptr inbounds nuw i8, ptr %desc.i62, i64 16
  %dtor.i64 = load ptr, ptr %dtorp.i63, align 8
  %26 = icmp eq ptr %dtor.i64, null
  br i1 %26, label %skip_dtor.i66, label %call_dtor.i65

call_dtor.i65:                                    ; preds = %do_free.i57
  tail call void %dtor.i64(ptr nonnull %10), !inline_history !0
  br label %skip_dtor.i66

skip_dtor.i66:                                    ; preds = %call_dtor.i65, %do_free.i57
  tail call void @free(ptr %hdr.i54)
  br label %bucle_arc_release.exit67

bucle_arc_release.exit67:                         ; preds = %do_release.i53, %skip_dtor.i66
  ret i32 0
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem: none)
define void @pascal_strings_init() local_unnamed_addr #0 {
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
define noalias noundef ptr @pascal_string_from_literal(ptr readonly captures(none) %0, i64 %1) local_unnamed_addr #1 {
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

; Function Attrs: nofree nounwind
define void @write_cstr(ptr readonly captures(none) %0) local_unnamed_addr #2 {
entry:
  %1 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %data = load ptr, ptr %1, align 8
  %2 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.cstr, ptr %data)
  ret void
}

; Function Attrs: nofree nounwind
define void @write_newline() local_unnamed_addr #2 {
entry:
  %putchar = tail call i32 @putchar(i32 10)
  ret void
}

declare void @strstore_final() local_unnamed_addr

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define ptr @bucle_arc_retain(ptr returned captures(address_is_null, ret: address, provenance) %0) local_unnamed_addr #3 {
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
declare noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite, errnomem: write)
declare noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #4

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem: none)
define noalias noundef ptr @bucle_arc_alloc(i32 %0) local_unnamed_addr #5 {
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
define i32 @bucle_arc_register_type(ptr %0) local_unnamed_addr #0 {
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
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #2

attributes #0 = { mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem: none) }
attributes #1 = { mustprogress nofree nounwind willreturn memory(readwrite, target_mem: none) }
attributes #2 = { nofree nounwind }
attributes #3 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) }
attributes #4 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite, errnomem: write) "alloc-family"="malloc" }
attributes #5 = { mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem: none) }
attributes #6 = { mustprogress nounwind willreturn memory(readwrite, target_mem: none) }
attributes #7 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" }
attributes #8 = { nocallback nofree nounwind willreturn memory(argmem: readwrite) }

!0 = !{ptr @bucle_arc_release}
