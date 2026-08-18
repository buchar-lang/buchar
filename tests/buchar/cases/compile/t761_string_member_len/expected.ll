; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

%BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }

$kBucharStringTypeId = comdat any

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@s = local_unnamed_addr global ptr null
@fixed = local_unnamed_addr global { i32, [9 x i8] } zeroinitializer
@values = local_unnamed_addr global [2 x ptr] zeroinitializer
@.str.lit.3 = private unnamed_addr constant [4 x i8] c"abc\00", align 1
@.str.lit.8 = private unnamed_addr constant [6 x i8] c"hello\00", align 1
@.fmt.buchar.i64.noeol = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@.fmt.buchar.fixed.capacity = private unnamed_addr constant [76 x i8] c"runtime error: fixed-string capacity exceeded (length=%llu, capacity=%llu)\0A\00", align 1
@kBucharStringTypeId = linkonce_odr local_unnamed_addr global i32 0, comdat
@.str.buchar_typename = private unnamed_addr constant [7 x i8] c"string\00", align 1
@kBucharStringDesc = internal constant %BucleArcTypeDesc { ptr @.str.buchar_typename, i64 24, ptr @buchar_string_arc_destructor, ptr null, ptr null, ptr null }
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat

define noundef i64 @main() local_unnamed_addr {
entry:
  %tid.i.i.i = load i32, ptr @kBucharStringTypeId, align 4
  %.not.i.i.i = icmp eq i32 %tid.i.i.i, 0
  br i1 %.not.i.i.i, label %do_reg.i.i.i, label %entry.buchar_strings_init.exit_crit_edge.i.i

entry.buchar_strings_init.exit_crit_edge.i.i:     ; preds = %entry
  %idx.i.phi.trans.insert.i.i = sext i32 %tid.i.i.i to i64
  %slot.i.phi.trans.insert.i.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.phi.trans.insert.i.i
  %desc.i.pre.i.i = load ptr, ptr %slot.i.phi.trans.insert.i.i, align 8
  br label %buchar_string_from_literal.exit

do_reg.i.i.i:                                     ; preds = %entry
  %count.i.i.i.i = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i.i.i = sext i32 %count.i.i.i.i to i64
  %slot.i.i.i.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i.i.i
  store ptr @kBucharStringDesc, ptr %slot.i.i.i.i, align 8
  %0 = add i32 %count.i.i.i.i, 1
  store i32 %0, ptr @bucle_arc_count, align 4
  store i32 %count.i.i.i.i, ptr @kBucharStringTypeId, align 4
  br label %buchar_string_from_literal.exit

buchar_string_from_literal.exit:                  ; preds = %entry.buchar_strings_init.exit_crit_edge.i.i, %do_reg.i.i.i
  %desc.i.i.i = phi ptr [ %desc.i.pre.i.i, %entry.buchar_strings_init.exit_crit_edge.i.i ], [ @kBucharStringDesc, %do_reg.i.i.i ]
  %tid.i.i = phi i32 [ %tid.i.i.i, %entry.buchar_strings_init.exit_crit_edge.i.i ], [ %count.i.i.i.i, %do_reg.i.i.i ]
  %szp.i.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i.i, i64 8
  %psize.i.i.i = load i64, ptr %szp.i.i.i, align 4
  %total.i.i.i = add i64 %psize.i.i.i, 16
  %hdr.i.i.i = tail call ptr @malloc(i64 %total.i.i.i)
  store i64 1, ptr %hdr.i.i.i, align 4
  %1 = getelementptr inbounds nuw i8, ptr %hdr.i.i.i, i64 8
  store i32 %tid.i.i, ptr %1, align 4
  %2 = getelementptr inbounds nuw i8, ptr %hdr.i.i.i, i64 12
  store i32 0, ptr %2, align 4
  %payload.i.i.i = getelementptr i8, ptr %hdr.i.i.i, i64 16
  %3 = getelementptr i8, ptr %hdr.i.i.i, i64 24
  store i64 3, ptr %3, align 4
  %data.i.i = tail call dereferenceable_or_null(4) ptr @malloc(i64 4)
  %4 = getelementptr i8, ptr %hdr.i.i.i, i64 32
  store ptr %data.i.i, ptr %4, align 8
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(3) %data.i.i, ptr noundef nonnull align 1 dereferenceable(3) @.str.lit.3, i64 3, i1 false)
  %term.i = getelementptr i8, ptr %data.i.i, i64 3
  store i8 0, ptr %term.i, align 1
  store i64 3, ptr %payload.i.i.i, align 8
  store ptr %payload.i.i.i, ptr @s, align 8
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(6) getelementptr inbounds nuw (i8, ptr @fixed, i64 4), ptr noundef nonnull align 1 dereferenceable(6) @.str.lit.8, i64 6, i1 false)
  store i32 5, ptr @fixed, align 8
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) @values, i8 0, i64 16, i1 false)
  %tid.i.i.i1 = load i32, ptr @kBucharStringTypeId, align 4
  %.not.i.i.i2 = icmp eq i32 %tid.i.i.i1, 0
  br i1 %.not.i.i.i2, label %do_reg.i.i.i16, label %entry.buchar_strings_init.exit_crit_edge.i.i3

entry.buchar_strings_init.exit_crit_edge.i.i3:    ; preds = %buchar_string_from_literal.exit
  %idx.i.phi.trans.insert.i.i4 = sext i32 %tid.i.i.i1 to i64
  %slot.i.phi.trans.insert.i.i5 = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.phi.trans.insert.i.i4
  %desc.i.pre.i.i6 = load ptr, ptr %slot.i.phi.trans.insert.i.i5, align 8
  br label %buchar_string_from_literal.exit20

do_reg.i.i.i16:                                   ; preds = %buchar_string_from_literal.exit
  %count.i.i.i.i17 = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i.i.i18 = sext i32 %count.i.i.i.i17 to i64
  %slot.i.i.i.i19 = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i.i.i18
  store ptr @kBucharStringDesc, ptr %slot.i.i.i.i19, align 8
  %5 = add i32 %count.i.i.i.i17, 1
  store i32 %5, ptr @bucle_arc_count, align 4
  store i32 %count.i.i.i.i17, ptr @kBucharStringTypeId, align 4
  br label %buchar_string_from_literal.exit20

buchar_string_from_literal.exit20:                ; preds = %entry.buchar_strings_init.exit_crit_edge.i.i3, %do_reg.i.i.i16
  %desc.i.i.i7 = phi ptr [ %desc.i.pre.i.i6, %entry.buchar_strings_init.exit_crit_edge.i.i3 ], [ @kBucharStringDesc, %do_reg.i.i.i16 ]
  %tid.i.i8 = phi i32 [ %tid.i.i.i1, %entry.buchar_strings_init.exit_crit_edge.i.i3 ], [ %count.i.i.i.i17, %do_reg.i.i.i16 ]
  %szp.i.i.i9 = getelementptr inbounds nuw i8, ptr %desc.i.i.i7, i64 8
  %psize.i.i.i10 = load i64, ptr %szp.i.i.i9, align 4
  %total.i.i.i11 = add i64 %psize.i.i.i10, 16
  %hdr.i.i.i12 = tail call ptr @malloc(i64 %total.i.i.i11)
  store i64 1, ptr %hdr.i.i.i12, align 4
  %6 = getelementptr inbounds nuw i8, ptr %hdr.i.i.i12, i64 8
  store i32 %tid.i.i8, ptr %6, align 4
  %7 = getelementptr inbounds nuw i8, ptr %hdr.i.i.i12, i64 12
  store i32 0, ptr %7, align 4
  %payload.i.i.i13 = getelementptr i8, ptr %hdr.i.i.i12, i64 16
  %8 = getelementptr i8, ptr %hdr.i.i.i12, i64 24
  store i64 1, ptr %8, align 4
  %data.i.i14 = tail call dereferenceable_or_null(2) ptr @malloc(i64 2)
  %9 = getelementptr i8, ptr %hdr.i.i.i12, i64 32
  store ptr %data.i.i14, ptr %9, align 8
  store i8 120, ptr %data.i.i14, align 1
  %term.i15 = getelementptr i8, ptr %data.i.i14, i64 1
  store i8 0, ptr %term.i15, align 1
  store i64 1, ptr %payload.i.i.i13, align 8
  store ptr %payload.i.i.i13, ptr @values, align 8
  %tid.i.i.i21 = load i32, ptr @kBucharStringTypeId, align 4
  %.not.i.i.i22 = icmp eq i32 %tid.i.i.i21, 0
  br i1 %.not.i.i.i22, label %do_reg.i.i.i36, label %entry.buchar_strings_init.exit_crit_edge.i.i23

entry.buchar_strings_init.exit_crit_edge.i.i23:   ; preds = %buchar_string_from_literal.exit20
  %idx.i.phi.trans.insert.i.i24 = sext i32 %tid.i.i.i21 to i64
  %slot.i.phi.trans.insert.i.i25 = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.phi.trans.insert.i.i24
  %desc.i.pre.i.i26 = load ptr, ptr %slot.i.phi.trans.insert.i.i25, align 8
  br label %buchar_string_from_literal.exit40

do_reg.i.i.i36:                                   ; preds = %buchar_string_from_literal.exit20
  %count.i.i.i.i37 = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i.i.i38 = sext i32 %count.i.i.i.i37 to i64
  %slot.i.i.i.i39 = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i.i.i38
  store ptr @kBucharStringDesc, ptr %slot.i.i.i.i39, align 8
  %10 = add i32 %count.i.i.i.i37, 1
  store i32 %10, ptr @bucle_arc_count, align 4
  store i32 %count.i.i.i.i37, ptr @kBucharStringTypeId, align 4
  br label %buchar_string_from_literal.exit40

buchar_string_from_literal.exit40:                ; preds = %entry.buchar_strings_init.exit_crit_edge.i.i23, %do_reg.i.i.i36
  %desc.i.i.i27 = phi ptr [ %desc.i.pre.i.i26, %entry.buchar_strings_init.exit_crit_edge.i.i23 ], [ @kBucharStringDesc, %do_reg.i.i.i36 ]
  %tid.i.i28 = phi i32 [ %tid.i.i.i21, %entry.buchar_strings_init.exit_crit_edge.i.i23 ], [ %count.i.i.i.i37, %do_reg.i.i.i36 ]
  %szp.i.i.i29 = getelementptr inbounds nuw i8, ptr %desc.i.i.i27, i64 8
  %psize.i.i.i30 = load i64, ptr %szp.i.i.i29, align 4
  %total.i.i.i31 = add i64 %psize.i.i.i30, 16
  %hdr.i.i.i32 = tail call ptr @malloc(i64 %total.i.i.i31)
  store i64 1, ptr %hdr.i.i.i32, align 4
  %11 = getelementptr inbounds nuw i8, ptr %hdr.i.i.i32, i64 8
  store i32 %tid.i.i28, ptr %11, align 4
  %12 = getelementptr inbounds nuw i8, ptr %hdr.i.i.i32, i64 12
  store i32 0, ptr %12, align 4
  %payload.i.i.i33 = getelementptr i8, ptr %hdr.i.i.i32, i64 16
  %13 = getelementptr i8, ptr %hdr.i.i.i32, i64 24
  store i64 4, ptr %13, align 4
  %data.i.i34 = tail call dereferenceable_or_null(5) ptr @malloc(i64 5)
  %14 = getelementptr i8, ptr %hdr.i.i.i32, i64 32
  store ptr %data.i.i34, ptr %14, align 8
  store i32 1920298854, ptr %data.i.i34, align 1
  %term.i35 = getelementptr i8, ptr %data.i.i34, i64 4
  store i8 0, ptr %term.i35, align 1
  store i64 4, ptr %payload.i.i.i33, align 8
  store ptr %payload.i.i.i33, ptr getelementptr inbounds nuw (i8, ptr @values, i64 8), align 8
  %15 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.buchar.i64.noeol, i64 3)
  %putchar.i = tail call i32 @putchar(i32 10)
  %16 = load i32, ptr @fixed, align 8
  %17 = zext i32 %16 to i64
  %18 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.buchar.i64.noeol, i64 %17)
  %putchar.i41 = tail call i32 @putchar(i32 10)
  %19 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @values, i64 8), align 8
  %20 = load i64, ptr %19, align 4
  %21 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.buchar.i64.noeol, i64 %20)
  %putchar.i42 = tail call i32 @putchar(i32 10)
  %22 = load ptr, ptr @s, align 8
  %23 = load i64, ptr %22, align 4
  %24 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.buchar.i64.noeol, i64 %23)
  %putchar.i43 = tail call i32 @putchar(i32 10)
  %25 = load ptr, ptr @s, align 8
  %26 = load i64, ptr %25, align 4
  %27 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.buchar.i64.noeol, i64 %26)
  %putchar.i44 = tail call i32 @putchar(i32 10)
  %28 = load ptr, ptr @s, align 8
  %29 = icmp eq ptr %28, null
  br i1 %29, label %bucle_arc_release.exit, label %do_release.i

do_release.i:                                     ; preds = %buchar_string_from_literal.exit40
  %hdr.i = getelementptr i8, ptr %28, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 4
  %rc1.i = add i64 %rc.i, -1
  store i64 %rc1.i, ptr %hdr.i, align 4
  %30 = icmp eq i64 %rc1.i, 0
  br i1 %30, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %do_release.i
  %tidp.i = getelementptr i8, ptr %28, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %idx.i = sext i32 %tid.i to i64
  %slot.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %31 = icmp eq ptr %dtor.i, null
  br i1 %31, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %do_free.i
  tail call void %dtor.i(ptr nonnull %28), !inline_history !0
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %do_free.i
  tail call void @free(ptr %hdr.i)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %buchar_string_from_literal.exit40, %do_release.i, %skip_dtor.i
  %32 = load ptr, ptr @values, align 8
  %33 = icmp eq ptr %32, null
  br i1 %33, label %bucle_arc_release.exit.i, label %do_release.i.i

do_release.i.i:                                   ; preds = %bucle_arc_release.exit
  %hdr.i13.i = getelementptr i8, ptr %32, i64 -16
  %rc.i14.i = load i64, ptr %hdr.i13.i, align 4
  %rc1.i.i = add i64 %rc.i14.i, -1
  store i64 %rc1.i.i, ptr %hdr.i13.i, align 4
  %34 = icmp eq i64 %rc1.i.i, 0
  br i1 %34, label %do_free.i.i, label %bucle_arc_release.exit.i

do_free.i.i:                                      ; preds = %do_release.i.i
  %tidp.i.i = getelementptr i8, ptr %32, i64 -8
  %tid.i.i45 = load i32, ptr %tidp.i.i, align 4
  %idx.i.i = sext i32 %tid.i.i45 to i64
  %slot.i.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i
  %desc.i.i = load ptr, ptr %slot.i.i, align 8
  %dtorp.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i, i64 16
  %dtor.i.i = load ptr, ptr %dtorp.i.i, align 8
  %35 = icmp eq ptr %dtor.i.i, null
  br i1 %35, label %skip_dtor.i.i, label %call_dtor.i.i

call_dtor.i.i:                                    ; preds = %do_free.i.i
  tail call void %dtor.i.i(ptr nonnull %32), !inline_history !1
  br label %skip_dtor.i.i

skip_dtor.i.i:                                    ; preds = %call_dtor.i.i, %do_free.i.i
  tail call void @free(ptr %hdr.i13.i)
  br label %bucle_arc_release.exit.i

bucle_arc_release.exit.i:                         ; preds = %skip_dtor.i.i, %do_release.i.i, %bucle_arc_release.exit
  %36 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @values, i64 8), align 8
  %37 = icmp eq ptr %36, null
  br i1 %37, label %__arc_elem_witness_array_string__2_.exit, label %do_release.i15.i

do_release.i15.i:                                 ; preds = %bucle_arc_release.exit.i
  %hdr.i16.i = getelementptr i8, ptr %36, i64 -16
  %rc.i17.i = load i64, ptr %hdr.i16.i, align 4
  %rc1.i18.i = add i64 %rc.i17.i, -1
  store i64 %rc1.i18.i, ptr %hdr.i16.i, align 4
  %38 = icmp eq i64 %rc1.i18.i, 0
  br i1 %38, label %do_free.i19.i, label %__arc_elem_witness_array_string__2_.exit

do_free.i19.i:                                    ; preds = %do_release.i15.i
  %tidp.i20.i = getelementptr i8, ptr %36, i64 -8
  %tid.i21.i = load i32, ptr %tidp.i20.i, align 4
  %idx.i22.i = sext i32 %tid.i21.i to i64
  %slot.i23.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i22.i
  %desc.i24.i = load ptr, ptr %slot.i23.i, align 8
  %dtorp.i25.i = getelementptr inbounds nuw i8, ptr %desc.i24.i, i64 16
  %dtor.i26.i = load ptr, ptr %dtorp.i25.i, align 8
  %39 = icmp eq ptr %dtor.i26.i, null
  br i1 %39, label %skip_dtor.i28.i, label %call_dtor.i27.i

call_dtor.i27.i:                                  ; preds = %do_free.i19.i
  tail call void %dtor.i26.i(ptr nonnull %36), !inline_history !1
  br label %skip_dtor.i28.i

skip_dtor.i28.i:                                  ; preds = %call_dtor.i27.i, %do_free.i19.i
  tail call void @free(ptr %hdr.i16.i)
  br label %__arc_elem_witness_array_string__2_.exit

__arc_elem_witness_array_string__2_.exit:         ; preds = %bucle_arc_release.exit.i, %do_release.i15.i, %skip_dtor.i28.i
  ret i64 0
}

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, target_mem: none)
define noalias noundef ptr @buchar_string_from_literal(ptr readonly captures(none) %0, i64 %1) local_unnamed_addr #0 {
entry:
  %tid.i.i = load i32, ptr @kBucharStringTypeId, align 4
  %.not.i.i = icmp eq i32 %tid.i.i, 0
  br i1 %.not.i.i, label %do_reg.i.i, label %entry.buchar_strings_init.exit_crit_edge.i

entry.buchar_strings_init.exit_crit_edge.i:       ; preds = %entry
  %idx.i.phi.trans.insert.i = sext i32 %tid.i.i to i64
  %slot.i.phi.trans.insert.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.phi.trans.insert.i
  %desc.i.pre.i = load ptr, ptr %slot.i.phi.trans.insert.i, align 8
  br label %buchar_string_alloc.exit

do_reg.i.i:                                       ; preds = %entry
  %count.i.i.i = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i.i = sext i32 %count.i.i.i to i64
  %slot.i.i.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i.i
  store ptr @kBucharStringDesc, ptr %slot.i.i.i, align 8
  %2 = add i32 %count.i.i.i, 1
  store i32 %2, ptr @bucle_arc_count, align 4
  store i32 %count.i.i.i, ptr @kBucharStringTypeId, align 4
  br label %buchar_string_alloc.exit

buchar_string_alloc.exit:                         ; preds = %entry.buchar_strings_init.exit_crit_edge.i, %do_reg.i.i
  %desc.i.i = phi ptr [ %desc.i.pre.i, %entry.buchar_strings_init.exit_crit_edge.i ], [ @kBucharStringDesc, %do_reg.i.i ]
  %tid.i = phi i32 [ %tid.i.i, %entry.buchar_strings_init.exit_crit_edge.i ], [ %count.i.i.i, %do_reg.i.i ]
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

; Function Attrs: nofree
define void @buchar_fixed_string_init_literal(ptr writeonly captures(none) %0, i64 %1, ptr readonly captures(none) %2, i64 %3) local_unnamed_addr #1 {
entry:
  %.not = icmp ugt i64 %3, %1
  br i1 %.not, label %overflow, label %copy

copy:                                             ; preds = %entry
  %4 = getelementptr i8, ptr %0, i64 4
  %5 = add i64 %3, 1
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %4, ptr align 1 %2, i64 %5, i1 false)
  %6 = trunc i64 %3 to i32
  store i32 %6, ptr %0, align 4
  ret void

overflow:                                         ; preds = %entry
  tail call fastcc void @buchar_fixed_string_capacity_error(i64 %3, i64 %1)
  unreachable
}

define void @__arc_elem_witness_array_string__2_(i64 %0, ptr readonly captures(none) %1) local_unnamed_addr {
entry:
  %2 = load ptr, ptr %1, align 8
  %3 = icmp eq ptr %2, null
  switch i64 %0, label %copyin [
    i64 2, label %destroy
    i64 1, label %retain
  ]

common.ret:                                       ; preds = %skip_dtor.i28, %do_release.i15, %bucle_arc_release.exit, %do_retain.i9, %bucle_arc_retain.exit8, %do_retain.i1, %bucle_arc_retain.exit
  ret void

copyin:                                           ; preds = %entry
  br i1 %3, label %bucle_arc_retain.exit, label %do_retain.i

do_retain.i:                                      ; preds = %copyin
  %hdr.i = getelementptr i8, ptr %2, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 4
  %4 = add i64 %rc.i, 1
  store i64 %4, ptr %hdr.i, align 4
  br label %bucle_arc_retain.exit

bucle_arc_retain.exit:                            ; preds = %copyin, %do_retain.i
  %5 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %6 = load ptr, ptr %5, align 8
  %7 = icmp eq ptr %6, null
  br i1 %7, label %common.ret, label %do_retain.i1

do_retain.i1:                                     ; preds = %bucle_arc_retain.exit
  %hdr.i2 = getelementptr i8, ptr %6, i64 -16
  %rc.i3 = load i64, ptr %hdr.i2, align 4
  %8 = add i64 %rc.i3, 1
  store i64 %8, ptr %hdr.i2, align 4
  br label %common.ret

retain:                                           ; preds = %entry
  br i1 %3, label %bucle_arc_retain.exit8, label %do_retain.i5

do_retain.i5:                                     ; preds = %retain
  %hdr.i6 = getelementptr i8, ptr %2, i64 -16
  %rc.i7 = load i64, ptr %hdr.i6, align 4
  %9 = add i64 %rc.i7, 1
  store i64 %9, ptr %hdr.i6, align 4
  br label %bucle_arc_retain.exit8

bucle_arc_retain.exit8:                           ; preds = %retain, %do_retain.i5
  %10 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %11 = load ptr, ptr %10, align 8
  %12 = icmp eq ptr %11, null
  br i1 %12, label %common.ret, label %do_retain.i9

do_retain.i9:                                     ; preds = %bucle_arc_retain.exit8
  %hdr.i10 = getelementptr i8, ptr %11, i64 -16
  %rc.i11 = load i64, ptr %hdr.i10, align 4
  %13 = add i64 %rc.i11, 1
  store i64 %13, ptr %hdr.i10, align 4
  br label %common.ret

destroy:                                          ; preds = %entry
  br i1 %3, label %bucle_arc_release.exit, label %do_release.i

do_release.i:                                     ; preds = %destroy
  %hdr.i13 = getelementptr i8, ptr %2, i64 -16
  %rc.i14 = load i64, ptr %hdr.i13, align 4
  %rc1.i = add i64 %rc.i14, -1
  store i64 %rc1.i, ptr %hdr.i13, align 4
  %14 = icmp eq i64 %rc1.i, 0
  br i1 %14, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %do_release.i
  %tidp.i = getelementptr i8, ptr %2, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %idx.i = sext i32 %tid.i to i64
  %slot.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %15 = icmp eq ptr %dtor.i, null
  br i1 %15, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %do_free.i
  tail call void %dtor.i(ptr nonnull %2), !inline_history !0
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %do_free.i
  tail call void @free(ptr %hdr.i13)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %destroy, %do_release.i, %skip_dtor.i
  %16 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %17 = load ptr, ptr %16, align 8
  %18 = icmp eq ptr %17, null
  br i1 %18, label %common.ret, label %do_release.i15

do_release.i15:                                   ; preds = %bucle_arc_release.exit
  %hdr.i16 = getelementptr i8, ptr %17, i64 -16
  %rc.i17 = load i64, ptr %hdr.i16, align 4
  %rc1.i18 = add i64 %rc.i17, -1
  store i64 %rc1.i18, ptr %hdr.i16, align 4
  %19 = icmp eq i64 %rc1.i18, 0
  br i1 %19, label %do_free.i19, label %common.ret

do_free.i19:                                      ; preds = %do_release.i15
  %tidp.i20 = getelementptr i8, ptr %17, i64 -8
  %tid.i21 = load i32, ptr %tidp.i20, align 4
  %idx.i22 = sext i32 %tid.i21 to i64
  %slot.i23 = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i22
  %desc.i24 = load ptr, ptr %slot.i23, align 8
  %dtorp.i25 = getelementptr inbounds nuw i8, ptr %desc.i24, i64 16
  %dtor.i26 = load ptr, ptr %dtorp.i25, align 8
  %20 = icmp eq ptr %dtor.i26, null
  br i1 %20, label %skip_dtor.i28, label %call_dtor.i27

call_dtor.i27:                                    ; preds = %do_free.i19
  tail call void %dtor.i26(ptr nonnull %17), !inline_history !0
  br label %skip_dtor.i28

skip_dtor.i28:                                    ; preds = %call_dtor.i27, %do_free.i19
  tail call void @free(ptr %hdr.i16)
  br label %common.ret
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read)
define i64 @buchar_string_length(ptr readonly captures(none) %0) local_unnamed_addr #2 {
entry:
  %1 = load i64, ptr %0, align 4
  ret i64 %1
}

; Function Attrs: nofree nounwind
define void @buchar_print_i64_noeol(i64 %0) local_unnamed_addr #3 {
entry:
  %1 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.buchar.i64.noeol, i64 %0)
  ret void
}

; Function Attrs: nofree nounwind
define void @write_newline() local_unnamed_addr #3 {
entry:
  %putchar = tail call i32 @putchar(i32 10)
  ret void
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read)
define range(i64 0, 4294967296) i64 @buchar_fixed_string_view_length(ptr readonly captures(none) %0) local_unnamed_addr #2 {
entry:
  %1 = load i32, ptr %0, align 4
  %2 = zext i32 %1 to i64
  ret i64 %2
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read)
define ptr @buchar_string_view_data(ptr readonly captures(none) %0) local_unnamed_addr #2 {
entry:
  %1 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %2 = load ptr, ptr %1, align 8
  ret ptr %2
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read)
define i64 @buchar_string_view_length(ptr readonly captures(none) %0) local_unnamed_addr #2 {
entry:
  %1 = load i64, ptr %0, align 4
  ret i64 %1
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #4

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

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define ptr @bucle_arc_retain(ptr returned captures(address_is_null, ret: address, provenance) %0) local_unnamed_addr #5 {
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

; Function Attrs: nofree nounwind
declare noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #3

; Function Attrs: cold nofree noreturn
define internal fastcc void @buchar_fixed_string_capacity_error(i64 %0, i64 %1) unnamed_addr #6 {
entry:
  %2 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.buchar.fixed.capacity, i64 %0, i64 %1)
  tail call void @exit(i32 1) #13
  unreachable
}

; Function Attrs: nofree
declare void @exit(i32) local_unnamed_addr #1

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
define void @buchar_strings_init() local_unnamed_addr #9 {
entry:
  %tid = load i32, ptr @kBucharStringTypeId, align 4
  %.not = icmp eq i32 %tid, 0
  br i1 %.not, label %do_reg, label %exit

do_reg:                                           ; preds = %entry
  %count.i = load i32, ptr @bucle_arc_count, align 4
  %idx.i = sext i32 %count.i to i64
  %slot.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i
  store ptr @kBucharStringDesc, ptr %slot.i, align 8
  %0 = add i32 %count.i, 1
  store i32 %0, ptr @bucle_arc_count, align 4
  store i32 %count.i, ptr @kBucharStringTypeId, align 4
  br label %exit

exit:                                             ; preds = %do_reg, %entry
  ret void
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem: none)
define i32 @bucle_arc_register_type(ptr %0) local_unnamed_addr #9 {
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
define void @buchar_string_arc_destructor(ptr readonly captures(none) %0) #10 {
entry:
  %1 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %data = load ptr, ptr %1, align 8
  tail call void @free(ptr %data)
  ret void
}

; Function Attrs: mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite)
declare void @free(ptr allocptr noundef captures(none)) local_unnamed_addr #11

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #12

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #3

attributes #0 = { mustprogress nofree nounwind willreturn memory(readwrite, target_mem: none) }
attributes #1 = { nofree }
attributes #2 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) }
attributes #3 = { nofree nounwind }
attributes #4 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #5 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) }
attributes #6 = { cold nofree noreturn }
attributes #7 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite, errnomem: write) "alloc-family"="malloc" }
attributes #8 = { mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem: none) }
attributes #9 = { mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem: none) }
attributes #10 = { mustprogress nounwind willreturn memory(readwrite, target_mem: none) }
attributes #11 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" }
attributes #12 = { nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #13 = { cold }

!0 = !{ptr @bucle_arc_release}
!1 = !{ptr @__arc_elem_witness_array_string__2_, ptr @bucle_arc_release}
