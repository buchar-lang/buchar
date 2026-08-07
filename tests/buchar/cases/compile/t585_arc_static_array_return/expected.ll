; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

%BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }

$kBucharStringTypeId = comdat any

$kBucharListTypeId = comdat any

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@n = global [3 x ptr] zeroinitializer
@m = local_unnamed_addr global [2 x ptr] zeroinitializer
@.str.lit.161 = private unnamed_addr constant [4 x i8] c"run\00", align 1
@.str.lit.47 = private unnamed_addr constant [7 x i8] c"-alpha\00", align 1
@.str.lit.62 = private unnamed_addr constant [6 x i8] c"-beta\00", align 1
@.str.lit.77 = private unnamed_addr constant [7 x i8] c"-gamma\00", align 1
@.fmt.buchar.i64.noeol = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@.fmt.buchar.str.noeol = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@kBucharStringTypeId = linkonce_odr local_unnamed_addr global i32 0, comdat
@.str.buchar_typename = private unnamed_addr constant [7 x i8] c"string\00", align 1
@kBucharStringDesc = internal constant %BucleArcTypeDesc { ptr @.str.buchar_typename, i64 24, ptr @buchar_string_arc_destructor, ptr null, ptr null, ptr null }
@kBucharListTypeId = linkonce_odr local_unnamed_addr global i32 0, comdat
@.str.buchar_list_typename = private unnamed_addr constant [5 x i8] c"list\00", align 1
@kBucharListDesc = internal constant %BucleArcTypeDesc { ptr @.str.buchar_list_typename, i64 40, ptr @buchar_list_arc_destructor, ptr null, ptr null, ptr null }
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat

define noundef i64 @main() local_unnamed_addr {
entry:
  %0 = alloca i64, align 8
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(24) @n, i8 0, i64 24, i1 false)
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
  %1 = add i32 %count.i.i.i.i, 1
  store i32 %1, ptr @bucle_arc_count, align 4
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
  %2 = getelementptr inbounds nuw i8, ptr %hdr.i.i.i, i64 8
  store i32 %tid.i.i, ptr %2, align 4
  %3 = getelementptr inbounds nuw i8, ptr %hdr.i.i.i, i64 12
  store i32 0, ptr %3, align 4
  %payload.i.i.i = getelementptr i8, ptr %hdr.i.i.i, i64 16
  %4 = getelementptr i8, ptr %hdr.i.i.i, i64 24
  store i64 3, ptr %4, align 4
  %data.i.i = tail call dereferenceable_or_null(4) ptr @malloc(i64 4)
  %5 = getelementptr i8, ptr %hdr.i.i.i, i64 32
  store ptr %data.i.i, ptr %5, align 8
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(3) %data.i.i, ptr noundef nonnull align 1 dereferenceable(3) @.str.lit.161, i64 3, i1 false)
  %term.i = getelementptr i8, ptr %data.i.i, i64 3
  store i8 0, ptr %term.i, align 1
  store i64 3, ptr %payload.i.i.i, align 8
  %6 = alloca [3 x ptr], align 8
  call void @names(ptr nonnull %6, ptr nonnull %payload.i.i.i)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(24) @n, ptr noundef nonnull align 8 dereferenceable(24) %6, i64 24, i1 false)
  %7 = load ptr, ptr @n, align 16
  %8 = icmp eq ptr %7, null
  br i1 %8, label %bucle_arc_retain.exit.i, label %do_retain.i.i

do_retain.i.i:                                    ; preds = %buchar_string_from_literal.exit
  %hdr.i.i = getelementptr i8, ptr %7, i64 -16
  %rc.i.i = load i64, ptr %hdr.i.i, align 4
  %9 = add i64 %rc.i.i, 1
  store i64 %9, ptr %hdr.i.i, align 4
  br label %bucle_arc_retain.exit.i

bucle_arc_retain.exit.i:                          ; preds = %do_retain.i.i, %buchar_string_from_literal.exit
  %10 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @n, i64 8), align 8
  %11 = icmp eq ptr %10, null
  br i1 %11, label %bucle_arc_retain.exit4.i, label %do_retain.i1.i

do_retain.i1.i:                                   ; preds = %bucle_arc_retain.exit.i
  %hdr.i2.i = getelementptr i8, ptr %10, i64 -16
  %rc.i3.i = load i64, ptr %hdr.i2.i, align 4
  %12 = add i64 %rc.i3.i, 1
  store i64 %12, ptr %hdr.i2.i, align 4
  br label %bucle_arc_retain.exit4.i

bucle_arc_retain.exit4.i:                         ; preds = %do_retain.i1.i, %bucle_arc_retain.exit.i
  %13 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @n, i64 16), align 16
  %14 = icmp eq ptr %13, null
  br i1 %14, label %__arc_elem_witness_array_string__3_.exit, label %do_retain.i5.i

do_retain.i5.i:                                   ; preds = %bucle_arc_retain.exit4.i
  %hdr.i6.i = getelementptr i8, ptr %13, i64 -16
  %rc.i7.i = load i64, ptr %hdr.i6.i, align 4
  %15 = add i64 %rc.i7.i, 1
  store i64 %15, ptr %hdr.i6.i, align 4
  br label %__arc_elem_witness_array_string__3_.exit

__arc_elem_witness_array_string__3_.exit:         ; preds = %bucle_arc_retain.exit4.i, %do_retain.i5.i
  %16 = load ptr, ptr @n, align 16
  %17 = getelementptr inbounds nuw i8, ptr %16, i64 16
  %data.i = load ptr, ptr %17, align 8
  %18 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.buchar.str.noeol, ptr %data.i)
  %putchar.i = tail call i32 @putchar(i32 10)
  %19 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @n, i64 8), align 8
  %20 = getelementptr inbounds nuw i8, ptr %19, i64 16
  %data.i1 = load ptr, ptr %20, align 8
  %21 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.buchar.str.noeol, ptr %data.i1)
  %putchar.i2 = tail call i32 @putchar(i32 10)
  %22 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @n, i64 16), align 16
  %23 = getelementptr inbounds nuw i8, ptr %22, i64 16
  %data.i3 = load ptr, ptr %23, align 8
  %24 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.buchar.str.noeol, ptr %data.i3)
  %putchar.i4 = tail call i32 @putchar(i32 10)
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) @m, i8 0, i64 16, i1 false)
  %25 = alloca [2 x ptr], align 8
  call void @sizes(ptr nonnull %25)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) @m, ptr noundef nonnull align 8 dereferenceable(16) %25, i64 16, i1 false)
  %26 = load ptr, ptr @m, align 8
  %27 = tail call fastcc ptr @buchar_list_clone(ptr %26)
  store ptr %27, ptr @m, align 8
  %28 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @m, i64 8), align 8
  %29 = tail call fastcc ptr @buchar_list_clone(ptr %28)
  store ptr %29, ptr getelementptr inbounds nuw (i8, ptr @m, i64 8), align 8
  %30 = load ptr, ptr @m, align 8
  %31 = getelementptr inbounds nuw i8, ptr %30, i64 8
  %32 = load i64, ptr %31, align 4
  %33 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.buchar.i64.noeol, i64 %32)
  %putchar.i5 = tail call i32 @putchar(i32 10)
  %34 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @m, i64 8), align 8
  %35 = getelementptr inbounds nuw i8, ptr %34, i64 8
  %36 = load i64, ptr %35, align 4
  %37 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.buchar.i64.noeol, i64 %36)
  %putchar.i6 = tail call i32 @putchar(i32 10)
  %38 = load ptr, ptr @m, align 8
  store i64 99, ptr %0, align 8
  %39 = getelementptr inbounds nuw i8, ptr %38, i64 8
  %len.i = load i64, ptr %39, align 4
  %40 = add i64 %len.i, 1
  %41 = getelementptr inbounds nuw i8, ptr %38, i64 16
  %cap0.i.i = load i64, ptr %41, align 4
  %.not.i.i = icmp slt i64 %cap0.i.i, %40
  br i1 %.not.i.i, label %head.preheader.i.i, label %entry.buchar_list_reserve.exit_crit_edge.i

entry.buchar_list_reserve.exit_crit_edge.i:       ; preds = %__arc_elem_witness_array_string__3_.exit
  %data.pre.i = load ptr, ptr %38, align 8
  br label %buchar_list_reserve.exit.i

head.preheader.i.i:                               ; preds = %__arc_elem_witness_array_string__3_.exit
  %seed.i.i = tail call i64 @llvm.smax.i64(i64 %cap0.i.i, i64 4)
  br label %head.i.i

head.i.i:                                         ; preds = %head.i.i, %head.preheader.i.i
  %ncap.i.i = phi i64 [ %dbl.i.i, %head.i.i ], [ %seed.i.i, %head.preheader.i.i ]
  %42 = icmp slt i64 %ncap.i.i, %40
  %dbl.i.i = shl i64 %ncap.i.i, 1
  br i1 %42, label %head.i.i, label %done.i.i

done.i.i:                                         ; preds = %head.i.i
  %changed.not.i.i = icmp eq i64 %ncap.i.i, %cap0.i.i
  %data.pre2.i = load ptr, ptr %38, align 8
  br i1 %changed.not.i.i, label %buchar_list_reserve.exit.i, label %realloc.i.i

realloc.i.i:                                      ; preds = %done.i.i
  %43 = getelementptr inbounds nuw i8, ptr %38, i64 24
  %esz.i.i = load i64, ptr %43, align 4
  %44 = mul i64 %esz.i.i, %ncap.i.i
  %grown.i.i = tail call ptr @realloc(ptr %data.pre2.i, i64 %44)
  store ptr %grown.i.i, ptr %38, align 8
  store i64 %ncap.i.i, ptr %41, align 8
  br label %buchar_list_reserve.exit.i

buchar_list_reserve.exit.i:                       ; preds = %realloc.i.i, %done.i.i, %entry.buchar_list_reserve.exit_crit_edge.i
  %data.i7 = phi ptr [ %data.pre.i, %entry.buchar_list_reserve.exit_crit_edge.i ], [ %data.pre2.i, %done.i.i ], [ %grown.i.i, %realloc.i.i ]
  %45 = getelementptr inbounds nuw i8, ptr %38, i64 24
  %esz.i = load i64, ptr %45, align 4
  %46 = mul i64 %esz.i, %len.i
  %dst.i = getelementptr i8, ptr %data.i7, i64 %46
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %dst.i, ptr nonnull readonly align 8 %0, i64 %esz.i, i1 false)
  %47 = getelementptr inbounds nuw i8, ptr %38, i64 32
  %48 = load ptr, ptr %47, align 8
  %.not.i1.i = icmp eq ptr %48, null
  br i1 %.not.i1.i, label %buchar_list_append.exit, label %do.i.i

do.i.i:                                           ; preds = %buchar_list_reserve.exit.i
  tail call void %48(i64 0, ptr %dst.i), !inline_history !0
  br label %buchar_list_append.exit

buchar_list_append.exit:                          ; preds = %buchar_list_reserve.exit.i, %do.i.i
  store i64 %40, ptr %39, align 4
  %49 = load ptr, ptr @m, align 8
  %50 = getelementptr inbounds nuw i8, ptr %49, i64 8
  %51 = load i64, ptr %50, align 4
  %52 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.buchar.i64.noeol, i64 %51)
  %putchar.i8 = tail call i32 @putchar(i32 10)
  %53 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @m, i64 8), align 8
  %54 = getelementptr inbounds nuw i8, ptr %53, i64 8
  %55 = load i64, ptr %54, align 4
  %56 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.buchar.i64.noeol, i64 %55)
  %putchar.i9 = tail call i32 @putchar(i32 10)
  tail call void @__arc_elem_witness_array_string__3_(i64 2, ptr nonnull @n)
  %57 = load ptr, ptr @m, align 8
  %58 = icmp eq ptr %57, null
  br i1 %58, label %bucle_arc_release.exit.i, label %do_release.i.i

do_release.i.i:                                   ; preds = %buchar_list_append.exit
  %hdr.i5.i = getelementptr i8, ptr %57, i64 -16
  %rc.i6.i = load i64, ptr %hdr.i5.i, align 4
  %rc1.i.i = add i64 %rc.i6.i, -1
  store i64 %rc1.i.i, ptr %hdr.i5.i, align 4
  %59 = icmp eq i64 %rc1.i.i, 0
  br i1 %59, label %do_free.i.i, label %bucle_arc_release.exit.i

do_free.i.i:                                      ; preds = %do_release.i.i
  %tidp.i.i = getelementptr i8, ptr %57, i64 -8
  %tid.i.i10 = load i32, ptr %tidp.i.i, align 4
  %idx.i.i = sext i32 %tid.i.i10 to i64
  %slot.i.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i
  %desc.i.i = load ptr, ptr %slot.i.i, align 8
  %dtorp.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i, i64 16
  %dtor.i.i = load ptr, ptr %dtorp.i.i, align 8
  %60 = icmp eq ptr %dtor.i.i, null
  br i1 %60, label %skip_dtor.i.i, label %call_dtor.i.i

call_dtor.i.i:                                    ; preds = %do_free.i.i
  tail call void %dtor.i.i(ptr nonnull %57), !inline_history !1
  br label %skip_dtor.i.i

skip_dtor.i.i:                                    ; preds = %call_dtor.i.i, %do_free.i.i
  tail call void @free(ptr %hdr.i5.i)
  br label %bucle_arc_release.exit.i

bucle_arc_release.exit.i:                         ; preds = %skip_dtor.i.i, %do_release.i.i, %buchar_list_append.exit
  %61 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @m, i64 8), align 8
  %62 = icmp eq ptr %61, null
  br i1 %62, label %__arc_elem_witness_array_list_int___2_.exit, label %do_release.i7.i

do_release.i7.i:                                  ; preds = %bucle_arc_release.exit.i
  %hdr.i8.i = getelementptr i8, ptr %61, i64 -16
  %rc.i9.i = load i64, ptr %hdr.i8.i, align 4
  %rc1.i10.i = add i64 %rc.i9.i, -1
  store i64 %rc1.i10.i, ptr %hdr.i8.i, align 4
  %63 = icmp eq i64 %rc1.i10.i, 0
  br i1 %63, label %do_free.i11.i, label %__arc_elem_witness_array_list_int___2_.exit

do_free.i11.i:                                    ; preds = %do_release.i7.i
  %tidp.i12.i = getelementptr i8, ptr %61, i64 -8
  %tid.i13.i = load i32, ptr %tidp.i12.i, align 4
  %idx.i14.i = sext i32 %tid.i13.i to i64
  %slot.i15.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i14.i
  %desc.i16.i = load ptr, ptr %slot.i15.i, align 8
  %dtorp.i17.i = getelementptr inbounds nuw i8, ptr %desc.i16.i, i64 16
  %dtor.i18.i = load ptr, ptr %dtorp.i17.i, align 8
  %64 = icmp eq ptr %dtor.i18.i, null
  br i1 %64, label %skip_dtor.i20.i, label %call_dtor.i19.i

call_dtor.i19.i:                                  ; preds = %do_free.i11.i
  tail call void %dtor.i18.i(ptr nonnull %61), !inline_history !1
  br label %skip_dtor.i20.i

skip_dtor.i20.i:                                  ; preds = %call_dtor.i19.i, %do_free.i11.i
  tail call void @free(ptr %hdr.i8.i)
  br label %__arc_elem_witness_array_list_int___2_.exit

__arc_elem_witness_array_list_int___2_.exit:      ; preds = %bucle_arc_release.exit.i, %do_release.i7.i, %skip_dtor.i20.i
  ret i64 0
}

define void @names(ptr captures(none) initializes((0, 24)) %0, ptr readonly captures(none) %1) local_unnamed_addr {
entry:
  %2 = alloca [3 x ptr], align 8
  %3 = getelementptr inbounds nuw i8, ptr %2, i64 8
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %3, i8 0, i64 16, i1 false)
  %tid.i.i.i = load i32, ptr @kBucharStringTypeId, align 4
  %.not.i.i.i = icmp eq i32 %tid.i.i.i, 0
  br i1 %.not.i.i.i, label %do_reg.i.i.i, label %buchar_string_from_literal.exit

do_reg.i.i.i:                                     ; preds = %entry
  %count.i.i.i.i = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i.i.i = sext i32 %count.i.i.i.i to i64
  %slot.i.i.i.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i.i.i
  store ptr @kBucharStringDesc, ptr %slot.i.i.i.i, align 8
  %4 = add i32 %count.i.i.i.i, 1
  store i32 %4, ptr @bucle_arc_count, align 4
  store i32 %count.i.i.i.i, ptr @kBucharStringTypeId, align 4
  br label %buchar_string_from_literal.exit

buchar_string_from_literal.exit:                  ; preds = %entry, %do_reg.i.i.i
  %data.i.i = tail call dereferenceable_or_null(7) ptr @malloc(i64 7)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(6) %data.i.i, ptr noundef nonnull align 1 dereferenceable(6) @.str.lit.47, i64 6, i1 false)
  %5 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %6 = load ptr, ptr %5, align 8
  %7 = load i64, ptr %1, align 8
  %tid.i.i.i3 = load i32, ptr @kBucharStringTypeId, align 4
  %.not.i.i.i4 = icmp eq i32 %tid.i.i.i3, 0
  br i1 %.not.i.i.i4, label %do_reg.i.i.i17, label %entry.buchar_strings_init.exit_crit_edge.i.i5

entry.buchar_strings_init.exit_crit_edge.i.i5:    ; preds = %buchar_string_from_literal.exit
  %idx.i.phi.trans.insert.i.i6 = sext i32 %tid.i.i.i3 to i64
  %slot.i.phi.trans.insert.i.i7 = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.phi.trans.insert.i.i6
  %desc.i.pre.i.i8 = load ptr, ptr %slot.i.phi.trans.insert.i.i7, align 8
  br label %bucle_arc_release.exit

do_reg.i.i.i17:                                   ; preds = %buchar_string_from_literal.exit
  %count.i.i.i.i18 = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i.i.i19 = sext i32 %count.i.i.i.i18 to i64
  %slot.i.i.i.i20 = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i.i.i19
  store ptr @kBucharStringDesc, ptr %slot.i.i.i.i20, align 8
  %8 = add i32 %count.i.i.i.i18, 1
  store i32 %8, ptr @bucle_arc_count, align 4
  store i32 %count.i.i.i.i18, ptr @kBucharStringTypeId, align 4
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %do_reg.i.i.i17, %entry.buchar_strings_init.exit_crit_edge.i.i5
  %desc.i.i.i9 = phi ptr [ %desc.i.pre.i.i8, %entry.buchar_strings_init.exit_crit_edge.i.i5 ], [ @kBucharStringDesc, %do_reg.i.i.i17 ]
  %tid.i.i10 = phi i32 [ %tid.i.i.i3, %entry.buchar_strings_init.exit_crit_edge.i.i5 ], [ %count.i.i.i.i18, %do_reg.i.i.i17 ]
  %9 = add i64 %7, 6
  %szp.i.i.i11 = getelementptr inbounds nuw i8, ptr %desc.i.i.i9, i64 8
  %psize.i.i.i12 = load i64, ptr %szp.i.i.i11, align 4
  %total.i.i.i13 = add i64 %psize.i.i.i12, 16
  %hdr.i.i.i14 = tail call ptr @malloc(i64 %total.i.i.i13)
  %10 = getelementptr inbounds nuw i8, ptr %hdr.i.i.i14, i64 8
  store i32 %tid.i.i10, ptr %10, align 4
  %11 = getelementptr inbounds nuw i8, ptr %hdr.i.i.i14, i64 12
  store i32 0, ptr %11, align 4
  %payload.i.i.i15 = getelementptr i8, ptr %hdr.i.i.i14, i64 16
  %12 = getelementptr i8, ptr %hdr.i.i.i14, i64 24
  store i64 %9, ptr %12, align 4
  %dsz.i.i = add i64 %7, 7
  %data.i.i16 = tail call ptr @malloc(i64 %dsz.i.i)
  store i8 0, ptr %data.i.i16, align 1
  %13 = getelementptr i8, ptr %hdr.i.i.i14, i64 32
  store ptr %data.i.i16, ptr %13, align 8
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %data.i.i16, ptr readonly align 1 %6, i64 %7, i1 false)
  %14 = getelementptr i8, ptr %data.i.i16, i64 %7
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(6) %14, ptr noundef nonnull readonly align 1 dereferenceable(6) %data.i.i, i64 6, i1 false)
  %15 = getelementptr i8, ptr %data.i.i16, i64 %9
  store i8 0, ptr %15, align 1
  store i64 %9, ptr %payload.i.i.i15, align 8
  store i64 2, ptr %hdr.i.i.i14, align 8
  store ptr %payload.i.i.i15, ptr %2, align 8
  %tid.i.i.i23 = load i32, ptr @kBucharStringTypeId, align 4
  %.not.i.i.i24 = icmp eq i32 %tid.i.i.i23, 0
  br i1 %.not.i.i.i24, label %do_reg.i.i.i38, label %buchar_string_from_literal.exit42

do_reg.i.i.i38:                                   ; preds = %bucle_arc_release.exit
  %count.i.i.i.i39 = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i.i.i40 = sext i32 %count.i.i.i.i39 to i64
  %slot.i.i.i.i41 = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i.i.i40
  store ptr @kBucharStringDesc, ptr %slot.i.i.i.i41, align 8
  %16 = add i32 %count.i.i.i.i39, 1
  store i32 %16, ptr @bucle_arc_count, align 4
  store i32 %count.i.i.i.i39, ptr @kBucharStringTypeId, align 4
  br label %buchar_string_from_literal.exit42

buchar_string_from_literal.exit42:                ; preds = %bucle_arc_release.exit, %do_reg.i.i.i38
  %data.i.i36 = tail call dereferenceable_or_null(6) ptr @malloc(i64 6)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(5) %data.i.i36, ptr noundef nonnull align 1 dereferenceable(5) @.str.lit.62, i64 5, i1 false)
  %17 = load ptr, ptr %5, align 8
  %18 = load i64, ptr %1, align 8
  %tid.i.i.i43 = load i32, ptr @kBucharStringTypeId, align 4
  %.not.i.i.i44 = icmp eq i32 %tid.i.i.i43, 0
  br i1 %.not.i.i.i44, label %do_reg.i.i.i58, label %entry.buchar_strings_init.exit_crit_edge.i.i45

entry.buchar_strings_init.exit_crit_edge.i.i45:   ; preds = %buchar_string_from_literal.exit42
  %idx.i.phi.trans.insert.i.i46 = sext i32 %tid.i.i.i43 to i64
  %slot.i.phi.trans.insert.i.i47 = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.phi.trans.insert.i.i46
  %desc.i.pre.i.i48 = load ptr, ptr %slot.i.phi.trans.insert.i.i47, align 8
  br label %bucle_arc_release.exit81

do_reg.i.i.i58:                                   ; preds = %buchar_string_from_literal.exit42
  %count.i.i.i.i59 = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i.i.i60 = sext i32 %count.i.i.i.i59 to i64
  %slot.i.i.i.i61 = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i.i.i60
  store ptr @kBucharStringDesc, ptr %slot.i.i.i.i61, align 8
  %19 = add i32 %count.i.i.i.i59, 1
  store i32 %19, ptr @bucle_arc_count, align 4
  store i32 %count.i.i.i.i59, ptr @kBucharStringTypeId, align 4
  br label %bucle_arc_release.exit81

bucle_arc_release.exit81:                         ; preds = %do_reg.i.i.i58, %entry.buchar_strings_init.exit_crit_edge.i.i45
  %desc.i.i.i49 = phi ptr [ %desc.i.pre.i.i48, %entry.buchar_strings_init.exit_crit_edge.i.i45 ], [ @kBucharStringDesc, %do_reg.i.i.i58 ]
  %tid.i.i50 = phi i32 [ %tid.i.i.i43, %entry.buchar_strings_init.exit_crit_edge.i.i45 ], [ %count.i.i.i.i59, %do_reg.i.i.i58 ]
  %20 = add i64 %18, 5
  %szp.i.i.i51 = getelementptr inbounds nuw i8, ptr %desc.i.i.i49, i64 8
  %psize.i.i.i52 = load i64, ptr %szp.i.i.i51, align 4
  %total.i.i.i53 = add i64 %psize.i.i.i52, 16
  %hdr.i.i.i54 = tail call ptr @malloc(i64 %total.i.i.i53)
  %21 = getelementptr inbounds nuw i8, ptr %hdr.i.i.i54, i64 8
  store i32 %tid.i.i50, ptr %21, align 4
  %22 = getelementptr inbounds nuw i8, ptr %hdr.i.i.i54, i64 12
  store i32 0, ptr %22, align 4
  %payload.i.i.i55 = getelementptr i8, ptr %hdr.i.i.i54, i64 16
  %23 = getelementptr i8, ptr %hdr.i.i.i54, i64 24
  store i64 %20, ptr %23, align 4
  %dsz.i.i56 = add i64 %18, 6
  %data.i.i57 = tail call ptr @malloc(i64 %dsz.i.i56)
  store i8 0, ptr %data.i.i57, align 1
  %24 = getelementptr i8, ptr %hdr.i.i.i54, i64 32
  store ptr %data.i.i57, ptr %24, align 8
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %data.i.i57, ptr readonly align 1 %17, i64 %18, i1 false)
  %25 = getelementptr i8, ptr %data.i.i57, i64 %18
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(5) %25, ptr noundef nonnull readonly align 1 dereferenceable(5) %data.i.i36, i64 5, i1 false)
  %26 = getelementptr i8, ptr %data.i.i57, i64 %20
  store i8 0, ptr %26, align 1
  store i64 %20, ptr %payload.i.i.i55, align 8
  store i64 2, ptr %hdr.i.i.i54, align 8
  %27 = getelementptr inbounds nuw i8, ptr %2, i64 8
  store ptr %payload.i.i.i55, ptr %27, align 8
  %tid.i.i.i82 = load i32, ptr @kBucharStringTypeId, align 4
  %.not.i.i.i83 = icmp eq i32 %tid.i.i.i82, 0
  br i1 %.not.i.i.i83, label %do_reg.i.i.i97, label %buchar_string_from_literal.exit101

do_reg.i.i.i97:                                   ; preds = %bucle_arc_release.exit81
  %count.i.i.i.i98 = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i.i.i99 = sext i32 %count.i.i.i.i98 to i64
  %slot.i.i.i.i100 = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i.i.i99
  store ptr @kBucharStringDesc, ptr %slot.i.i.i.i100, align 8
  %28 = add i32 %count.i.i.i.i98, 1
  store i32 %28, ptr @bucle_arc_count, align 4
  store i32 %count.i.i.i.i98, ptr @kBucharStringTypeId, align 4
  br label %buchar_string_from_literal.exit101

buchar_string_from_literal.exit101:               ; preds = %bucle_arc_release.exit81, %do_reg.i.i.i97
  %data.i.i95 = tail call dereferenceable_or_null(7) ptr @malloc(i64 7)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(6) %data.i.i95, ptr noundef nonnull align 1 dereferenceable(6) @.str.lit.77, i64 6, i1 false)
  %29 = load ptr, ptr %5, align 8
  %30 = load i64, ptr %1, align 8
  %tid.i.i.i102 = load i32, ptr @kBucharStringTypeId, align 4
  %.not.i.i.i103 = icmp eq i32 %tid.i.i.i102, 0
  br i1 %.not.i.i.i103, label %do_reg.i.i.i117, label %entry.buchar_strings_init.exit_crit_edge.i.i104

entry.buchar_strings_init.exit_crit_edge.i.i104:  ; preds = %buchar_string_from_literal.exit101
  %idx.i.phi.trans.insert.i.i105 = sext i32 %tid.i.i.i102 to i64
  %slot.i.phi.trans.insert.i.i106 = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.phi.trans.insert.i.i105
  %desc.i.pre.i.i107 = load ptr, ptr %slot.i.phi.trans.insert.i.i106, align 8
  br label %bucle_arc_release.exit140

do_reg.i.i.i117:                                  ; preds = %buchar_string_from_literal.exit101
  %count.i.i.i.i118 = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i.i.i119 = sext i32 %count.i.i.i.i118 to i64
  %slot.i.i.i.i120 = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i.i.i119
  store ptr @kBucharStringDesc, ptr %slot.i.i.i.i120, align 8
  %31 = add i32 %count.i.i.i.i118, 1
  store i32 %31, ptr @bucle_arc_count, align 4
  store i32 %count.i.i.i.i118, ptr @kBucharStringTypeId, align 4
  br label %bucle_arc_release.exit140

bucle_arc_release.exit140:                        ; preds = %do_reg.i.i.i117, %entry.buchar_strings_init.exit_crit_edge.i.i104
  %desc.i.i.i108 = phi ptr [ %desc.i.pre.i.i107, %entry.buchar_strings_init.exit_crit_edge.i.i104 ], [ @kBucharStringDesc, %do_reg.i.i.i117 ]
  %tid.i.i109 = phi i32 [ %tid.i.i.i102, %entry.buchar_strings_init.exit_crit_edge.i.i104 ], [ %count.i.i.i.i118, %do_reg.i.i.i117 ]
  %32 = add i64 %30, 6
  %szp.i.i.i110 = getelementptr inbounds nuw i8, ptr %desc.i.i.i108, i64 8
  %psize.i.i.i111 = load i64, ptr %szp.i.i.i110, align 4
  %total.i.i.i112 = add i64 %psize.i.i.i111, 16
  %hdr.i.i.i113 = tail call ptr @malloc(i64 %total.i.i.i112)
  %33 = getelementptr inbounds nuw i8, ptr %hdr.i.i.i113, i64 8
  store i32 %tid.i.i109, ptr %33, align 4
  %34 = getelementptr inbounds nuw i8, ptr %hdr.i.i.i113, i64 12
  store i32 0, ptr %34, align 4
  %payload.i.i.i114 = getelementptr i8, ptr %hdr.i.i.i113, i64 16
  %35 = getelementptr i8, ptr %hdr.i.i.i113, i64 24
  store i64 %32, ptr %35, align 4
  %dsz.i.i115 = add i64 %30, 7
  %data.i.i116 = tail call ptr @malloc(i64 %dsz.i.i115)
  store i8 0, ptr %data.i.i116, align 1
  %36 = getelementptr i8, ptr %hdr.i.i.i113, i64 32
  store ptr %data.i.i116, ptr %36, align 8
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %data.i.i116, ptr readonly align 1 %29, i64 %30, i1 false)
  %37 = getelementptr i8, ptr %data.i.i116, i64 %30
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(6) %37, ptr noundef nonnull readonly align 1 dereferenceable(6) %data.i.i95, i64 6, i1 false)
  %38 = getelementptr i8, ptr %data.i.i116, i64 %32
  store i8 0, ptr %38, align 1
  store i64 %32, ptr %payload.i.i.i114, align 8
  store i64 2, ptr %hdr.i.i.i113, align 8
  %39 = getelementptr inbounds nuw i8, ptr %2, i64 16
  store ptr %payload.i.i.i114, ptr %39, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(24) %0, ptr noundef nonnull align 8 dereferenceable(24) %2, i64 24, i1 false)
  %40 = load ptr, ptr %0, align 8
  %41 = icmp eq ptr %40, null
  br i1 %41, label %bucle_arc_retain.exit.i, label %do_retain.i.i

do_retain.i.i:                                    ; preds = %bucle_arc_release.exit140
  %hdr.i.i = getelementptr i8, ptr %40, i64 -16
  %rc.i.i = load i64, ptr %hdr.i.i, align 4
  %42 = add i64 %rc.i.i, 1
  store i64 %42, ptr %hdr.i.i, align 4
  br label %bucle_arc_retain.exit.i

bucle_arc_retain.exit.i:                          ; preds = %do_retain.i.i, %bucle_arc_release.exit140
  %43 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %44 = load ptr, ptr %43, align 8
  %45 = icmp eq ptr %44, null
  br i1 %45, label %bucle_arc_retain.exit4.i, label %do_retain.i1.i

do_retain.i1.i:                                   ; preds = %bucle_arc_retain.exit.i
  %hdr.i2.i = getelementptr i8, ptr %44, i64 -16
  %rc.i3.i = load i64, ptr %hdr.i2.i, align 4
  %46 = add i64 %rc.i3.i, 1
  store i64 %46, ptr %hdr.i2.i, align 4
  br label %bucle_arc_retain.exit4.i

bucle_arc_retain.exit4.i:                         ; preds = %do_retain.i1.i, %bucle_arc_retain.exit.i
  %47 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %48 = load ptr, ptr %47, align 8
  %49 = icmp eq ptr %48, null
  br i1 %49, label %__arc_elem_witness_array_string__3_.exit, label %do_retain.i5.i

do_retain.i5.i:                                   ; preds = %bucle_arc_retain.exit4.i
  %hdr.i6.i = getelementptr i8, ptr %48, i64 -16
  %rc.i7.i = load i64, ptr %hdr.i6.i, align 4
  %50 = add i64 %rc.i7.i, 1
  store i64 %50, ptr %hdr.i6.i, align 4
  br label %__arc_elem_witness_array_string__3_.exit

__arc_elem_witness_array_string__3_.exit:         ; preds = %bucle_arc_retain.exit4.i, %do_retain.i5.i
  call void @__arc_elem_witness_array_string__3_(i64 2, ptr nonnull %2)
  ret void
}

define void @__arc_elem_witness_array_string__3_(i64 %0, ptr readonly captures(none) %1) local_unnamed_addr {
entry:
  %2 = load ptr, ptr %1, align 8
  %3 = icmp eq ptr %2, null
  switch i64 %0, label %copyin [
    i64 2, label %destroy
    i64 1, label %retain
  ]

common.ret:                                       ; preds = %skip_dtor.i51, %do_release.i38, %bucle_arc_release.exit37, %do_retain.i17, %bucle_arc_retain.exit16, %do_retain.i5, %bucle_arc_retain.exit4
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
  br i1 %7, label %bucle_arc_retain.exit4, label %do_retain.i1

do_retain.i1:                                     ; preds = %bucle_arc_retain.exit
  %hdr.i2 = getelementptr i8, ptr %6, i64 -16
  %rc.i3 = load i64, ptr %hdr.i2, align 4
  %8 = add i64 %rc.i3, 1
  store i64 %8, ptr %hdr.i2, align 4
  br label %bucle_arc_retain.exit4

bucle_arc_retain.exit4:                           ; preds = %bucle_arc_retain.exit, %do_retain.i1
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %10 = load ptr, ptr %9, align 8
  %11 = icmp eq ptr %10, null
  br i1 %11, label %common.ret, label %do_retain.i5

do_retain.i5:                                     ; preds = %bucle_arc_retain.exit4
  %hdr.i6 = getelementptr i8, ptr %10, i64 -16
  %rc.i7 = load i64, ptr %hdr.i6, align 4
  %12 = add i64 %rc.i7, 1
  store i64 %12, ptr %hdr.i6, align 4
  br label %common.ret

retain:                                           ; preds = %entry
  br i1 %3, label %bucle_arc_retain.exit12, label %do_retain.i9

do_retain.i9:                                     ; preds = %retain
  %hdr.i10 = getelementptr i8, ptr %2, i64 -16
  %rc.i11 = load i64, ptr %hdr.i10, align 4
  %13 = add i64 %rc.i11, 1
  store i64 %13, ptr %hdr.i10, align 4
  br label %bucle_arc_retain.exit12

bucle_arc_retain.exit12:                          ; preds = %retain, %do_retain.i9
  %14 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %15 = load ptr, ptr %14, align 8
  %16 = icmp eq ptr %15, null
  br i1 %16, label %bucle_arc_retain.exit16, label %do_retain.i13

do_retain.i13:                                    ; preds = %bucle_arc_retain.exit12
  %hdr.i14 = getelementptr i8, ptr %15, i64 -16
  %rc.i15 = load i64, ptr %hdr.i14, align 4
  %17 = add i64 %rc.i15, 1
  store i64 %17, ptr %hdr.i14, align 4
  br label %bucle_arc_retain.exit16

bucle_arc_retain.exit16:                          ; preds = %bucle_arc_retain.exit12, %do_retain.i13
  %18 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %19 = load ptr, ptr %18, align 8
  %20 = icmp eq ptr %19, null
  br i1 %20, label %common.ret, label %do_retain.i17

do_retain.i17:                                    ; preds = %bucle_arc_retain.exit16
  %hdr.i18 = getelementptr i8, ptr %19, i64 -16
  %rc.i19 = load i64, ptr %hdr.i18, align 4
  %21 = add i64 %rc.i19, 1
  store i64 %21, ptr %hdr.i18, align 4
  br label %common.ret

destroy:                                          ; preds = %entry
  br i1 %3, label %bucle_arc_release.exit, label %do_release.i

do_release.i:                                     ; preds = %destroy
  %hdr.i21 = getelementptr i8, ptr %2, i64 -16
  %rc.i22 = load i64, ptr %hdr.i21, align 4
  %rc1.i = add i64 %rc.i22, -1
  store i64 %rc1.i, ptr %hdr.i21, align 4
  %22 = icmp eq i64 %rc1.i, 0
  br i1 %22, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %do_release.i
  %tidp.i = getelementptr i8, ptr %2, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %idx.i = sext i32 %tid.i to i64
  %slot.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %23 = icmp eq ptr %dtor.i, null
  br i1 %23, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %do_free.i
  tail call void %dtor.i(ptr nonnull %2), !inline_history !2
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %do_free.i
  tail call void @free(ptr %hdr.i21)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %destroy, %do_release.i, %skip_dtor.i
  %24 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %25 = load ptr, ptr %24, align 8
  %26 = icmp eq ptr %25, null
  br i1 %26, label %bucle_arc_release.exit37, label %do_release.i23

do_release.i23:                                   ; preds = %bucle_arc_release.exit
  %hdr.i24 = getelementptr i8, ptr %25, i64 -16
  %rc.i25 = load i64, ptr %hdr.i24, align 4
  %rc1.i26 = add i64 %rc.i25, -1
  store i64 %rc1.i26, ptr %hdr.i24, align 4
  %27 = icmp eq i64 %rc1.i26, 0
  br i1 %27, label %do_free.i27, label %bucle_arc_release.exit37

do_free.i27:                                      ; preds = %do_release.i23
  %tidp.i28 = getelementptr i8, ptr %25, i64 -8
  %tid.i29 = load i32, ptr %tidp.i28, align 4
  %idx.i30 = sext i32 %tid.i29 to i64
  %slot.i31 = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i30
  %desc.i32 = load ptr, ptr %slot.i31, align 8
  %dtorp.i33 = getelementptr inbounds nuw i8, ptr %desc.i32, i64 16
  %dtor.i34 = load ptr, ptr %dtorp.i33, align 8
  %28 = icmp eq ptr %dtor.i34, null
  br i1 %28, label %skip_dtor.i36, label %call_dtor.i35

call_dtor.i35:                                    ; preds = %do_free.i27
  tail call void %dtor.i34(ptr nonnull %25), !inline_history !2
  br label %skip_dtor.i36

skip_dtor.i36:                                    ; preds = %call_dtor.i35, %do_free.i27
  tail call void @free(ptr %hdr.i24)
  br label %bucle_arc_release.exit37

bucle_arc_release.exit37:                         ; preds = %bucle_arc_release.exit, %do_release.i23, %skip_dtor.i36
  %29 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %30 = load ptr, ptr %29, align 8
  %31 = icmp eq ptr %30, null
  br i1 %31, label %common.ret, label %do_release.i38

do_release.i38:                                   ; preds = %bucle_arc_release.exit37
  %hdr.i39 = getelementptr i8, ptr %30, i64 -16
  %rc.i40 = load i64, ptr %hdr.i39, align 4
  %rc1.i41 = add i64 %rc.i40, -1
  store i64 %rc1.i41, ptr %hdr.i39, align 4
  %32 = icmp eq i64 %rc1.i41, 0
  br i1 %32, label %do_free.i42, label %common.ret

do_free.i42:                                      ; preds = %do_release.i38
  %tidp.i43 = getelementptr i8, ptr %30, i64 -8
  %tid.i44 = load i32, ptr %tidp.i43, align 4
  %idx.i45 = sext i32 %tid.i44 to i64
  %slot.i46 = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i45
  %desc.i47 = load ptr, ptr %slot.i46, align 8
  %dtorp.i48 = getelementptr inbounds nuw i8, ptr %desc.i47, i64 16
  %dtor.i49 = load ptr, ptr %dtorp.i48, align 8
  %33 = icmp eq ptr %dtor.i49, null
  br i1 %33, label %skip_dtor.i51, label %call_dtor.i50

call_dtor.i50:                                    ; preds = %do_free.i42
  tail call void %dtor.i49(ptr nonnull %30), !inline_history !2
  br label %skip_dtor.i51

skip_dtor.i51:                                    ; preds = %call_dtor.i50, %do_free.i42
  tail call void @free(ptr %hdr.i39)
  br label %common.ret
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

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read)
define ptr @buchar_string_view_data(ptr readonly captures(none) %0) local_unnamed_addr #1 {
entry:
  %1 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %2 = load ptr, ptr %1, align 8
  ret ptr %2
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read)
define i64 @buchar_string_view_length(ptr readonly captures(none) %0) local_unnamed_addr #1 {
entry:
  %1 = load i64, ptr %0, align 4
  ret i64 %1
}

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, target_mem: none)
define noalias noundef ptr @buchar_string_view_concat(ptr readonly captures(none) %0, i64 %1, ptr readonly captures(none) %2, i64 %3) local_unnamed_addr #0 {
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
  %4 = add i32 %count.i.i.i, 1
  store i32 %4, ptr @bucle_arc_count, align 4
  store i32 %count.i.i.i, ptr @kBucharStringTypeId, align 4
  br label %buchar_string_alloc.exit

buchar_string_alloc.exit:                         ; preds = %entry.buchar_strings_init.exit_crit_edge.i, %do_reg.i.i
  %desc.i.i = phi ptr [ %desc.i.pre.i, %entry.buchar_strings_init.exit_crit_edge.i ], [ @kBucharStringDesc, %do_reg.i.i ]
  %tid.i = phi i32 [ %tid.i.i, %entry.buchar_strings_init.exit_crit_edge.i ], [ %count.i.i.i, %do_reg.i.i ]
  %5 = add i64 %3, %1
  %szp.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i, i64 8
  %psize.i.i = load i64, ptr %szp.i.i, align 4
  %total.i.i = add i64 %psize.i.i, 16
  %hdr.i.i = tail call ptr @malloc(i64 %total.i.i)
  store i64 1, ptr %hdr.i.i, align 4
  %6 = getelementptr inbounds nuw i8, ptr %hdr.i.i, i64 8
  store i32 %tid.i, ptr %6, align 4
  %7 = getelementptr inbounds nuw i8, ptr %hdr.i.i, i64 12
  store i32 0, ptr %7, align 4
  %payload.i.i = getelementptr i8, ptr %hdr.i.i, i64 16
  %8 = getelementptr i8, ptr %hdr.i.i, i64 24
  store i64 %5, ptr %8, align 4
  %dsz.i = add i64 %5, 1
  %data.i = tail call ptr @malloc(i64 %dsz.i)
  store i8 0, ptr %data.i, align 1
  %9 = getelementptr i8, ptr %hdr.i.i, i64 32
  store ptr %data.i, ptr %9, align 8
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %data.i, ptr align 1 %0, i64 %1, i1 false)
  %10 = getelementptr i8, ptr %data.i, i64 %1
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %10, ptr align 1 %2, i64 %3, i1 false)
  %11 = getelementptr i8, ptr %data.i, i64 %5
  store i8 0, ptr %11, align 1
  store i64 %5, ptr %payload.i.i, align 8
  ret ptr %payload.i.i
}

define void @sizes(ptr captures(none) initializes((0, 16)) %0) local_unnamed_addr {
entry:
  %1 = alloca i64, align 8
  %tid.i.i = load i32, ptr @kBucharListTypeId, align 4
  %.not.i.i = icmp eq i32 %tid.i.i, 0
  br i1 %.not.i.i, label %do_reg.i.i, label %entry.buchar_list_init.exit_crit_edge.i

entry.buchar_list_init.exit_crit_edge.i:          ; preds = %entry
  %idx.i.phi.trans.insert.i = sext i32 %tid.i.i to i64
  %slot.i.phi.trans.insert.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.phi.trans.insert.i
  %desc.i.pre.i = load ptr, ptr %slot.i.phi.trans.insert.i, align 8
  br label %buchar_list_reserve.exit.i7

do_reg.i.i:                                       ; preds = %entry
  %count.i.i.i = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i.i = sext i32 %count.i.i.i to i64
  %slot.i.i.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i.i
  store ptr @kBucharListDesc, ptr %slot.i.i.i, align 8
  %2 = add i32 %count.i.i.i, 1
  store i32 %2, ptr @bucle_arc_count, align 4
  store i32 %count.i.i.i, ptr @kBucharListTypeId, align 4
  br label %buchar_list_reserve.exit.i7

buchar_list_reserve.exit.i7:                      ; preds = %entry.buchar_list_init.exit_crit_edge.i, %do_reg.i.i
  %desc.i.i = phi ptr [ %desc.i.pre.i, %entry.buchar_list_init.exit_crit_edge.i ], [ @kBucharListDesc, %do_reg.i.i ]
  %tid.i = phi i32 [ %tid.i.i, %entry.buchar_list_init.exit_crit_edge.i ], [ %count.i.i.i, %do_reg.i.i ]
  %szp.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i, i64 8
  %psize.i.i = load i64, ptr %szp.i.i, align 4
  %total.i.i = add i64 %psize.i.i, 16
  %hdr.i.i = tail call ptr @malloc(i64 %total.i.i)
  store i64 1, ptr %hdr.i.i, align 4
  %3 = getelementptr i8, ptr %hdr.i.i, i64 8
  store i32 %tid.i, ptr %3, align 4
  %4 = getelementptr inbounds nuw i8, ptr %hdr.i.i, i64 12
  %payload.i.i = getelementptr i8, ptr %hdr.i.i, i64 16
  %5 = getelementptr i8, ptr %hdr.i.i, i64 40
  store i32 0, ptr %4, align 4
  store i64 8, ptr %5, align 4
  %6 = getelementptr i8, ptr %hdr.i.i, i64 48
  store ptr null, ptr %6, align 8
  %7 = getelementptr i8, ptr %hdr.i.i, i64 24
  %8 = getelementptr i8, ptr %hdr.i.i, i64 32
  %malloc = tail call dereferenceable_or_null(32) ptr @malloc(i64 32)
  store ptr %malloc, ptr %payload.i.i, align 8
  store i64 4, ptr %8, align 8
  store i64 1, ptr %malloc, align 1
  store i64 1, ptr %7, align 8
  %dst.i10 = getelementptr i8, ptr %malloc, i64 8
  store i64 2, ptr %dst.i10, align 1
  %9 = load ptr, ptr %6, align 8
  %.not.i1.i11 = icmp eq ptr %9, null
  br i1 %.not.i1.i11, label %buchar_list_append.exit24, label %do.i.i12

do.i.i12:                                         ; preds = %buchar_list_reserve.exit.i7
  tail call void %9(i64 0, ptr nonnull %dst.i10), !inline_history !0
  br label %buchar_list_append.exit24

buchar_list_append.exit24:                        ; preds = %buchar_list_reserve.exit.i7, %do.i.i12
  store i64 2, ptr %7, align 4
  store i64 3, ptr %1, align 8
  %cap0.i.i26 = load i64, ptr %8, align 4
  %.not.i.i27 = icmp slt i64 %cap0.i.i26, 3
  %data.pre2.i43 = load ptr, ptr %payload.i.i, align 8
  br i1 %.not.i.i27, label %realloc.i.i44, label %buchar_list_reserve.exit.i30

realloc.i.i44:                                    ; preds = %buchar_list_append.exit24
  %esz.i.i45 = load i64, ptr %5, align 4
  %10 = shl i64 %esz.i.i45, 2
  %grown.i.i46 = tail call ptr @realloc(ptr %data.pre2.i43, i64 %10)
  store ptr %grown.i.i46, ptr %payload.i.i, align 8
  store i64 4, ptr %8, align 8
  br label %buchar_list_reserve.exit.i30

buchar_list_reserve.exit.i30:                     ; preds = %buchar_list_append.exit24, %realloc.i.i44
  %data.i31 = phi ptr [ %grown.i.i46, %realloc.i.i44 ], [ %data.pre2.i43, %buchar_list_append.exit24 ]
  %esz.i32 = load i64, ptr %5, align 4
  %11 = shl i64 %esz.i32, 1
  %dst.i33 = getelementptr i8, ptr %data.i31, i64 %11
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %dst.i33, ptr nonnull readonly align 8 %1, i64 %esz.i32, i1 false)
  %12 = load ptr, ptr %6, align 8
  %.not.i1.i34 = icmp eq ptr %12, null
  br i1 %.not.i1.i34, label %bucle_arc_release.exit, label %do.i.i35

do.i.i35:                                         ; preds = %buchar_list_reserve.exit.i30
  tail call void %12(i64 0, ptr %dst.i33), !inline_history !0
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %do.i.i35, %buchar_list_reserve.exit.i30
  store i64 3, ptr %7, align 4
  %tid.i.i49 = load i32, ptr @kBucharListTypeId, align 4
  %.not.i.i50 = icmp eq i32 %tid.i.i49, 0
  br i1 %.not.i.i50, label %do_reg.i.i62, label %entry.buchar_list_init.exit_crit_edge.i51

entry.buchar_list_init.exit_crit_edge.i51:        ; preds = %bucle_arc_release.exit
  %idx.i.phi.trans.insert.i52 = sext i32 %tid.i.i49 to i64
  %slot.i.phi.trans.insert.i53 = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.phi.trans.insert.i52
  %desc.i.pre.i54 = load ptr, ptr %slot.i.phi.trans.insert.i53, align 8
  br label %buchar_list_reserve.exit.i95

do_reg.i.i62:                                     ; preds = %bucle_arc_release.exit
  %count.i.i.i63 = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i.i64 = sext i32 %count.i.i.i63 to i64
  %slot.i.i.i65 = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i.i64
  store ptr @kBucharListDesc, ptr %slot.i.i.i65, align 8
  %13 = add i32 %count.i.i.i63, 1
  store i32 %13, ptr @bucle_arc_count, align 4
  store i32 %count.i.i.i63, ptr @kBucharListTypeId, align 4
  br label %buchar_list_reserve.exit.i95

buchar_list_reserve.exit.i95:                     ; preds = %entry.buchar_list_init.exit_crit_edge.i51, %do_reg.i.i62
  %desc.i.i55 = phi ptr [ %desc.i.pre.i54, %entry.buchar_list_init.exit_crit_edge.i51 ], [ @kBucharListDesc, %do_reg.i.i62 ]
  %tid.i56 = phi i32 [ %tid.i.i49, %entry.buchar_list_init.exit_crit_edge.i51 ], [ %count.i.i.i63, %do_reg.i.i62 ]
  %szp.i.i57 = getelementptr inbounds nuw i8, ptr %desc.i.i55, i64 8
  %psize.i.i58 = load i64, ptr %szp.i.i57, align 4
  %total.i.i59 = add i64 %psize.i.i58, 16
  %hdr.i.i60 = tail call ptr @malloc(i64 %total.i.i59)
  store i64 1, ptr %hdr.i.i60, align 4
  %14 = getelementptr i8, ptr %hdr.i.i60, i64 8
  store i32 %tid.i56, ptr %14, align 4
  %15 = getelementptr inbounds nuw i8, ptr %hdr.i.i60, i64 12
  %payload.i.i61 = getelementptr i8, ptr %hdr.i.i60, i64 16
  %16 = getelementptr i8, ptr %hdr.i.i60, i64 40
  store i32 0, ptr %15, align 4
  store i64 8, ptr %16, align 4
  %17 = getelementptr i8, ptr %hdr.i.i60, i64 48
  store ptr null, ptr %17, align 8
  %18 = getelementptr i8, ptr %hdr.i.i60, i64 24
  %19 = getelementptr i8, ptr %hdr.i.i60, i64 32
  %malloc138 = tail call dereferenceable_or_null(32) ptr @malloc(i64 32)
  store ptr %malloc138, ptr %payload.i.i61, align 8
  store i64 4, ptr %19, align 8
  store i64 4, ptr %malloc138, align 1
  store i64 1, ptr %18, align 8
  %dst.i98 = getelementptr i8, ptr %malloc138, i64 8
  store i64 5, ptr %dst.i98, align 1
  %20 = load ptr, ptr %17, align 8
  %.not.i1.i99 = icmp eq ptr %20, null
  br i1 %.not.i1.i99, label %do_release.i.i, label %do.i.i100

do.i.i100:                                        ; preds = %buchar_list_reserve.exit.i95
  tail call void %20(i64 0, ptr nonnull %dst.i98), !inline_history !0
  br label %do_release.i.i

do_release.i.i:                                   ; preds = %buchar_list_reserve.exit.i95, %do.i.i100
  store i64 2, ptr %18, align 4
  store ptr %payload.i.i, ptr %0, align 1
  %.sroa.5.0..sroa_idx = getelementptr inbounds nuw i8, ptr %0, i64 8
  store ptr %payload.i.i61, ptr %.sroa.5.0..sroa_idx, align 1
  %21 = tail call fastcc ptr @buchar_list_clone(ptr nonnull %payload.i.i)
  store ptr %21, ptr %0, align 8
  %22 = load ptr, ptr %.sroa.5.0..sroa_idx, align 8
  %23 = tail call fastcc ptr @buchar_list_clone(ptr %22)
  store ptr %23, ptr %.sroa.5.0..sroa_idx, align 8
  %rc.i6.i = load i64, ptr %hdr.i.i, align 4
  %rc1.i.i = add i64 %rc.i6.i, -1
  store i64 %rc1.i.i, ptr %hdr.i.i, align 4
  %24 = icmp eq i64 %rc1.i.i, 0
  br i1 %24, label %do_free.i.i, label %do_release.i7.i

do_free.i.i:                                      ; preds = %do_release.i.i
  %tid.i.i128 = load i32, ptr %3, align 4
  %idx.i.i = sext i32 %tid.i.i128 to i64
  %slot.i.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i
  %desc.i.i129 = load ptr, ptr %slot.i.i, align 8
  %dtorp.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i129, i64 16
  %dtor.i.i = load ptr, ptr %dtorp.i.i, align 8
  %25 = icmp eq ptr %dtor.i.i, null
  br i1 %25, label %skip_dtor.i.i, label %call_dtor.i.i

call_dtor.i.i:                                    ; preds = %do_free.i.i
  tail call void %dtor.i.i(ptr nonnull %payload.i.i), !inline_history !1
  br label %skip_dtor.i.i

skip_dtor.i.i:                                    ; preds = %call_dtor.i.i, %do_free.i.i
  tail call void @free(ptr nonnull %hdr.i.i)
  br label %do_release.i7.i

do_release.i7.i:                                  ; preds = %do_release.i.i, %skip_dtor.i.i
  %rc.i9.i = load i64, ptr %hdr.i.i60, align 4
  %rc1.i10.i = add i64 %rc.i9.i, -1
  store i64 %rc1.i10.i, ptr %hdr.i.i60, align 4
  %26 = icmp eq i64 %rc1.i10.i, 0
  br i1 %26, label %do_free.i11.i, label %__arc_elem_witness_array_list_int___2_.exit

do_free.i11.i:                                    ; preds = %do_release.i7.i
  %tid.i13.i = load i32, ptr %14, align 4
  %idx.i14.i = sext i32 %tid.i13.i to i64
  %slot.i15.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i14.i
  %desc.i16.i = load ptr, ptr %slot.i15.i, align 8
  %dtorp.i17.i = getelementptr inbounds nuw i8, ptr %desc.i16.i, i64 16
  %dtor.i18.i = load ptr, ptr %dtorp.i17.i, align 8
  %27 = icmp eq ptr %dtor.i18.i, null
  br i1 %27, label %skip_dtor.i20.i, label %call_dtor.i19.i

call_dtor.i19.i:                                  ; preds = %do_free.i11.i
  tail call void %dtor.i18.i(ptr nonnull %payload.i.i61), !inline_history !1
  br label %skip_dtor.i20.i

skip_dtor.i20.i:                                  ; preds = %call_dtor.i19.i, %do_free.i11.i
  tail call void @free(ptr nonnull %hdr.i.i60)
  br label %__arc_elem_witness_array_list_int___2_.exit

__arc_elem_witness_array_list_int___2_.exit:      ; preds = %do_release.i7.i, %skip_dtor.i20.i
  ret void
}

define void @__arc_elem_witness_array_list_int___2_(i64 %0, ptr captures(none) %1) local_unnamed_addr {
entry:
  %2 = load ptr, ptr %1, align 8
  switch i64 %0, label %copyin [
    i64 2, label %destroy
    i64 1, label %retain
  ]

common.ret:                                       ; preds = %skip_dtor.i20, %do_release.i7, %bucle_arc_release.exit, %do_retain.i1, %bucle_arc_retain.exit, %copyin
  ret void

copyin:                                           ; preds = %entry
  %3 = tail call fastcc ptr @buchar_list_clone(ptr %2)
  store ptr %3, ptr %1, align 8
  %4 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %5 = load ptr, ptr %4, align 8
  %6 = tail call fastcc ptr @buchar_list_clone(ptr %5)
  store ptr %6, ptr %4, align 8
  br label %common.ret

retain:                                           ; preds = %entry
  %7 = icmp eq ptr %2, null
  br i1 %7, label %bucle_arc_retain.exit, label %do_retain.i

do_retain.i:                                      ; preds = %retain
  %hdr.i = getelementptr i8, ptr %2, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 4
  %8 = add i64 %rc.i, 1
  store i64 %8, ptr %hdr.i, align 4
  br label %bucle_arc_retain.exit

bucle_arc_retain.exit:                            ; preds = %retain, %do_retain.i
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %10 = load ptr, ptr %9, align 8
  %11 = icmp eq ptr %10, null
  br i1 %11, label %common.ret, label %do_retain.i1

do_retain.i1:                                     ; preds = %bucle_arc_retain.exit
  %hdr.i2 = getelementptr i8, ptr %10, i64 -16
  %rc.i3 = load i64, ptr %hdr.i2, align 4
  %12 = add i64 %rc.i3, 1
  store i64 %12, ptr %hdr.i2, align 4
  br label %common.ret

destroy:                                          ; preds = %entry
  %13 = icmp eq ptr %2, null
  br i1 %13, label %bucle_arc_release.exit, label %do_release.i

do_release.i:                                     ; preds = %destroy
  %hdr.i5 = getelementptr i8, ptr %2, i64 -16
  %rc.i6 = load i64, ptr %hdr.i5, align 4
  %rc1.i = add i64 %rc.i6, -1
  store i64 %rc1.i, ptr %hdr.i5, align 4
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
  tail call void %dtor.i(ptr nonnull %2), !inline_history !2
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %do_free.i
  tail call void @free(ptr %hdr.i5)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %destroy, %do_release.i, %skip_dtor.i
  %16 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %17 = load ptr, ptr %16, align 8
  %18 = icmp eq ptr %17, null
  br i1 %18, label %common.ret, label %do_release.i7

do_release.i7:                                    ; preds = %bucle_arc_release.exit
  %hdr.i8 = getelementptr i8, ptr %17, i64 -16
  %rc.i9 = load i64, ptr %hdr.i8, align 4
  %rc1.i10 = add i64 %rc.i9, -1
  store i64 %rc1.i10, ptr %hdr.i8, align 4
  %19 = icmp eq i64 %rc1.i10, 0
  br i1 %19, label %do_free.i11, label %common.ret

do_free.i11:                                      ; preds = %do_release.i7
  %tidp.i12 = getelementptr i8, ptr %17, i64 -8
  %tid.i13 = load i32, ptr %tidp.i12, align 4
  %idx.i14 = sext i32 %tid.i13 to i64
  %slot.i15 = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i14
  %desc.i16 = load ptr, ptr %slot.i15, align 8
  %dtorp.i17 = getelementptr inbounds nuw i8, ptr %desc.i16, i64 16
  %dtor.i18 = load ptr, ptr %dtorp.i17, align 8
  %20 = icmp eq ptr %dtor.i18, null
  br i1 %20, label %skip_dtor.i20, label %call_dtor.i19

call_dtor.i19:                                    ; preds = %do_free.i11
  tail call void %dtor.i18(ptr nonnull %17), !inline_history !2
  br label %skip_dtor.i20

skip_dtor.i20:                                    ; preds = %call_dtor.i19, %do_free.i11
  tail call void @free(ptr %hdr.i8)
  br label %common.ret
}

define internal fastcc noalias noundef ptr @buchar_list_clone(ptr readonly captures(none) %0) unnamed_addr {
entry:
  %1 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %esz = load i64, ptr %1, align 4
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %len = load i64, ptr %2, align 4
  %tid.i.i = load i32, ptr @kBucharListTypeId, align 4
  %.not.i.i = icmp eq i32 %tid.i.i, 0
  br i1 %.not.i.i, label %do_reg.i.i, label %entry.buchar_list_init.exit_crit_edge.i

entry.buchar_list_init.exit_crit_edge.i:          ; preds = %entry
  %idx.i.phi.trans.insert.i = sext i32 %tid.i.i to i64
  %slot.i.phi.trans.insert.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.phi.trans.insert.i
  %desc.i.pre.i = load ptr, ptr %slot.i.phi.trans.insert.i, align 8
  br label %buchar_list_new.exit

do_reg.i.i:                                       ; preds = %entry
  %count.i.i.i = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i.i = sext i32 %count.i.i.i to i64
  %slot.i.i.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i.i
  store ptr @kBucharListDesc, ptr %slot.i.i.i, align 8
  %3 = add i32 %count.i.i.i, 1
  store i32 %3, ptr @bucle_arc_count, align 4
  store i32 %count.i.i.i, ptr @kBucharListTypeId, align 4
  br label %buchar_list_new.exit

buchar_list_new.exit:                             ; preds = %entry.buchar_list_init.exit_crit_edge.i, %do_reg.i.i
  %desc.i.i = phi ptr [ %desc.i.pre.i, %entry.buchar_list_init.exit_crit_edge.i ], [ @kBucharListDesc, %do_reg.i.i ]
  %tid.i = phi i32 [ %tid.i.i, %entry.buchar_list_init.exit_crit_edge.i ], [ %count.i.i.i, %do_reg.i.i ]
  %szp.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i, i64 8
  %psize.i.i = load i64, ptr %szp.i.i, align 4
  %total.i.i = add i64 %psize.i.i, 16
  %hdr.i.i = tail call ptr @malloc(i64 %total.i.i)
  store i64 1, ptr %hdr.i.i, align 4
  %4 = getelementptr inbounds nuw i8, ptr %hdr.i.i, i64 8
  store i32 %tid.i, ptr %4, align 4
  %5 = getelementptr inbounds nuw i8, ptr %hdr.i.i, i64 12
  %payload.i.i = getelementptr i8, ptr %hdr.i.i, i64 16
  %6 = getelementptr i8, ptr %hdr.i.i, i64 40
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 4 dereferenceable(28) %5, i8 0, i64 28, i1 false)
  store i64 %esz, ptr %6, align 4
  %7 = getelementptr i8, ptr %hdr.i.i, i64 48
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %edesc = load ptr, ptr %8, align 8
  store ptr %edesc, ptr %7, align 8
  %9 = icmp sgt i64 %len, 0
  br i1 %9, label %copydata, label %done

copydata:                                         ; preds = %buchar_list_new.exit
  %bytes = mul i64 %len, %esz
  %data = tail call ptr @malloc(i64 %bytes)
  %sdata = load ptr, ptr %0, align 8
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %data, ptr align 1 %sdata, i64 %bytes, i1 false)
  store ptr %data, ptr %payload.i.i, align 8
  %10 = getelementptr i8, ptr %hdr.i.i, i64 24
  store i64 %len, ptr %10, align 8
  %11 = getelementptr i8, ptr %hdr.i.i, i64 32
  store i64 %len, ptr %11, align 8
  %.not.i = icmp eq ptr %edesc, null
  br i1 %.not.i, label %done, label %body.i

body.i:                                           ; preds = %copydata, %body.i
  %j1.i = phi i64 [ %13, %body.i ], [ 0, %copydata ]
  %12 = mul i64 %j1.i, %esz
  %slot.i = getelementptr i8, ptr %data, i64 %12
  tail call void %edesc(i64 0, ptr %slot.i), !inline_history !3
  %13 = add nuw nsw i64 %j1.i, 1
  %exitcond.not.i = icmp eq i64 %13, %len
  br i1 %exitcond.not.i, label %done, label %body.i

done:                                             ; preds = %body.i, %copydata, %buchar_list_new.exit
  ret ptr %payload.i.i
}

define void @buchar_list_append(ptr captures(none) %0, ptr readonly captures(none) %1) local_unnamed_addr {
entry:
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %len = load i64, ptr %2, align 4
  %3 = add i64 %len, 1
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %cap0.i = load i64, ptr %4, align 4
  %.not.i = icmp slt i64 %cap0.i, %3
  br i1 %.not.i, label %head.preheader.i, label %entry.buchar_list_reserve.exit_crit_edge

entry.buchar_list_reserve.exit_crit_edge:         ; preds = %entry
  %data.pre = load ptr, ptr %0, align 8
  br label %buchar_list_reserve.exit

head.preheader.i:                                 ; preds = %entry
  %seed.i = tail call i64 @llvm.smax.i64(i64 %cap0.i, i64 4)
  br label %head.i

head.i:                                           ; preds = %head.i, %head.preheader.i
  %ncap.i = phi i64 [ %dbl.i, %head.i ], [ %seed.i, %head.preheader.i ]
  %5 = icmp slt i64 %ncap.i, %3
  %dbl.i = shl i64 %ncap.i, 1
  br i1 %5, label %head.i, label %done.i

done.i:                                           ; preds = %head.i
  %changed.not.i = icmp eq i64 %ncap.i, %cap0.i
  %data.pre2 = load ptr, ptr %0, align 8
  br i1 %changed.not.i, label %buchar_list_reserve.exit, label %realloc.i

realloc.i:                                        ; preds = %done.i
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %esz.i = load i64, ptr %6, align 4
  %7 = mul i64 %esz.i, %ncap.i
  %grown.i = tail call ptr @realloc(ptr %data.pre2, i64 %7)
  store ptr %grown.i, ptr %0, align 8
  store i64 %ncap.i, ptr %4, align 8
  br label %buchar_list_reserve.exit

buchar_list_reserve.exit:                         ; preds = %entry.buchar_list_reserve.exit_crit_edge, %done.i, %realloc.i
  %data = phi ptr [ %data.pre, %entry.buchar_list_reserve.exit_crit_edge ], [ %data.pre2, %done.i ], [ %grown.i, %realloc.i ]
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %esz = load i64, ptr %8, align 4
  %9 = mul i64 %esz, %len
  %dst = getelementptr i8, ptr %data, i64 %9
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %dst, ptr align 1 %1, i64 %esz, i1 false)
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %11 = load ptr, ptr %10, align 8
  %.not.i1 = icmp eq ptr %11, null
  br i1 %.not.i1, label %buchar_arc_elem_copyin.exit, label %do.i

do.i:                                             ; preds = %buchar_list_reserve.exit
  tail call void %11(i64 0, ptr %dst), !inline_history !4
  br label %buchar_arc_elem_copyin.exit

buchar_arc_elem_copyin.exit:                      ; preds = %buchar_list_reserve.exit, %do.i
  store i64 %3, ptr %2, align 4
  ret void
}

; Function Attrs: nofree nounwind
define void @buchar_print_string_noeol(ptr readonly captures(none) %0) local_unnamed_addr #2 {
entry:
  %1 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %data = load ptr, ptr %1, align 8
  %2 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.buchar.str.noeol, ptr %data)
  ret void
}

; Function Attrs: nofree nounwind
define void @write_newline() local_unnamed_addr #2 {
entry:
  %putchar = tail call i32 @putchar(i32 10)
  ret void
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read)
define i64 @buchar_list_len(ptr readonly captures(none) %0) local_unnamed_addr #1 {
entry:
  %1 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %2 = load i64, ptr %1, align 4
  ret i64 %2
}

; Function Attrs: nofree nounwind
define void @buchar_print_i64_noeol(i64 %0) local_unnamed_addr #2 {
entry:
  %1 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.buchar.i64.noeol, i64 %0)
  ret void
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #3

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #4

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
declare noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #6

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem: none)
define noalias noundef ptr @bucle_arc_alloc(i32 %0) local_unnamed_addr #7 {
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
define void @buchar_strings_init() local_unnamed_addr #8 {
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
define i32 @bucle_arc_register_type(ptr %0) local_unnamed_addr #8 {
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
define void @buchar_string_arc_destructor(ptr readonly captures(none) %0) #9 {
entry:
  %1 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %data = load ptr, ptr %1, align 8
  tail call void @free(ptr %data)
  ret void
}

; Function Attrs: mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite)
declare void @free(ptr allocptr noundef captures(none)) local_unnamed_addr #10

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem: none)
define void @buchar_list_init() local_unnamed_addr #8 {
entry:
  %tid = load i32, ptr @kBucharListTypeId, align 4
  %.not = icmp eq i32 %tid, 0
  br i1 %.not, label %do_reg, label %exit

do_reg:                                           ; preds = %entry
  %count.i = load i32, ptr @bucle_arc_count, align 4
  %idx.i = sext i32 %count.i to i64
  %slot.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i
  store ptr @kBucharListDesc, ptr %slot.i, align 8
  %0 = add i32 %count.i, 1
  store i32 %0, ptr @bucle_arc_count, align 4
  store i32 %count.i, ptr @kBucharListTypeId, align 4
  br label %exit

exit:                                             ; preds = %do_reg, %entry
  ret void
}

define void @buchar_list_arc_destructor(ptr readonly captures(none) %0) {
entry:
  %data = load ptr, ptr %0, align 8
  %1 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %edesc = load ptr, ptr %1, align 8
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %len = load i64, ptr %2, align 8
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %esz = load i64, ptr %3, align 8
  %.not.i = icmp ne ptr %edesc, null
  %4 = icmp sgt i64 %len, 0
  %or.cond.i = select i1 %.not.i, i1 %4, i1 false
  br i1 %or.cond.i, label %body.i, label %buchar_arc_elems_release_n.exit

body.i:                                           ; preds = %entry, %body.i
  %j1.i = phi i64 [ %6, %body.i ], [ 0, %entry ]
  %5 = mul i64 %j1.i, %esz
  %slot.i = getelementptr i8, ptr %data, i64 %5
  tail call void %edesc(i64 2, ptr %slot.i), !inline_history !5
  %6 = add nuw nsw i64 %j1.i, 1
  %exitcond.not.i = icmp eq i64 %6, %len
  br i1 %exitcond.not.i, label %buchar_arc_elems_release_n.exit, label %body.i

buchar_arc_elems_release_n.exit:                  ; preds = %body.i, %entry
  tail call void @free(ptr %data)
  ret void
}

; Function Attrs: nounwind memory(readwrite, target_mem: none)
define void @buchar_list_reserve(ptr captures(none) %0, i64 %1) local_unnamed_addr #11 {
entry:
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %cap0 = load i64, ptr %2, align 4
  %.not = icmp slt i64 %cap0, %1
  br i1 %.not, label %head.preheader, label %ret

head.preheader:                                   ; preds = %entry
  %seed = tail call i64 @llvm.smax.i64(i64 %cap0, i64 4)
  br label %head

head:                                             ; preds = %head.preheader, %head
  %ncap = phi i64 [ %dbl, %head ], [ %seed, %head.preheader ]
  %3 = icmp slt i64 %ncap, %1
  %dbl = shl i64 %ncap, 1
  br i1 %3, label %head, label %done

done:                                             ; preds = %head
  %changed.not = icmp eq i64 %ncap, %cap0
  br i1 %changed.not, label %ret, label %realloc

realloc:                                          ; preds = %done
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %esz = load i64, ptr %4, align 4
  %olddata = load ptr, ptr %0, align 8
  %5 = mul i64 %esz, %ncap
  %grown = tail call ptr @realloc(ptr %olddata, i64 %5)
  store ptr %grown, ptr %0, align 8
  store i64 %ncap, ptr %2, align 8
  br label %ret

ret:                                              ; preds = %entry, %realloc, %done
  ret void
}

; Function Attrs: mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite, errnomem: write)
declare noalias noundef ptr @realloc(ptr allocptr captures(none), i64 noundef) local_unnamed_addr #12

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #2

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smax.i64(i64, i64) #13

attributes #0 = { mustprogress nofree nounwind willreturn memory(readwrite, target_mem: none) }
attributes #1 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) }
attributes #2 = { nofree nounwind }
attributes #3 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #4 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #5 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) }
attributes #6 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite, errnomem: write) "alloc-family"="malloc" }
attributes #7 = { mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem: none) }
attributes #8 = { mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem: none) }
attributes #9 = { mustprogress nounwind willreturn memory(readwrite, target_mem: none) }
attributes #10 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" }
attributes #11 = { nounwind memory(readwrite, target_mem: none) }
attributes #12 = { mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite, errnomem: write) "alloc-family"="malloc" }
attributes #13 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }

!0 = distinct !{ptr @buchar_list_append, null}
!1 = !{ptr @__arc_elem_witness_array_list_int___2_, ptr @bucle_arc_release}
!2 = !{ptr @bucle_arc_release}
!3 = distinct !{null}
!4 = distinct !{null}
!5 = distinct !{null}
