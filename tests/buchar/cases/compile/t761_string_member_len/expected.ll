; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

%struct.BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }

$"??_C@_04BFAHMMK@?$CFlld?$AA@" = comdat any

$"??_C@_06ICGJLFIM@string?$AA@" = comdat any

$"??_C@_0DH@BCNBHMEK@runtime?5error?3?5fixed?9string?5capa@" = comdat any

$"??_C@_0M@CAADJIAJ@?0?5capacity?$DN?$AA@" = comdat any

$"??_C@_02DKCKIIND@?$CFs?$AA@" = comdat any

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@s = local_unnamed_addr global ptr null
@fixed = local_unnamed_addr global { i32, [9 x i8] } zeroinitializer
@values = local_unnamed_addr global [2 x ptr] zeroinitializer
@.str.lit.3 = private unnamed_addr constant [4 x i8] c"abc\00", align 1
@.str.lit.8 = private unnamed_addr constant [6 x i8] c"hello\00", align 1
@"??_C@_04BFAHMMK@?$CFlld?$AA@.12" = internal unnamed_addr constant [5 x i8] c"%lld\00", comdat($"??_C@_04BFAHMMK@?$CFlld?$AA@"), align 1
@kBucharStringTypeId = internal unnamed_addr global i32 0, align 4
@kBucharStringDesc = internal constant %struct.BucleArcTypeDesc { ptr @"??_C@_06ICGJLFIM@string?$AA@", i64 24, ptr @buchar_string_arc_destructor, ptr null, ptr null, ptr null }, align 8
@"??_C@_06ICGJLFIM@string?$AA@" = internal unnamed_addr constant [7 x i8] c"string\00", comdat, align 1
@"??_C@_0DH@BCNBHMEK@runtime?5error?3?5fixed?9string?5capa@" = internal unnamed_addr constant [55 x i8] c"runtime error: fixed-string capacity exceeded (length=\00", comdat, align 1
@"??_C@_0M@CAADJIAJ@?0?5capacity?$DN?$AA@" = internal unnamed_addr constant [12 x i8] c", capacity=\00", comdat, align 1
@"??_C@_02DKCKIIND@?$CFs?$AA@" = linkonce_odr dso_local unnamed_addr constant [3 x i8] c"%s\00", comdat, align 1
@"??_C@_04BFAHMMK@?$CFlld?$AA@" = linkonce_odr dso_local unnamed_addr constant [5 x i8] c"%lld\00", comdat, align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat
@str = private unnamed_addr constant [2 x i8] c")\00", align 1

define noundef i64 @main() local_unnamed_addr {
entry:
  %0 = load i32, ptr @kBucharStringTypeId, align 4
  %1 = icmp eq i32 %0, 0
  br i1 %1, label %2, label %._crit_edge.i

._crit_edge.i:                                    ; preds = %entry
  %idx.i1.phi.trans.insert.i = sext i32 %0 to i64
  %slot.i2.phi.trans.insert.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i1.phi.trans.insert.i
  %desc.i.pre.i = load ptr, ptr %slot.i2.phi.trans.insert.i, align 8
  br label %buchar_string_from_literal.exit

2:                                                ; preds = %entry
  %count.i.i = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i = sext i32 %count.i.i to i64
  %slot.i.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i
  store ptr @kBucharStringDesc, ptr %slot.i.i, align 8
  %3 = add i32 %count.i.i, 1
  store i32 %3, ptr @bucle_arc_count, align 4
  store i32 %count.i.i, ptr @kBucharStringTypeId, align 4
  br label %buchar_string_from_literal.exit

buchar_string_from_literal.exit:                  ; preds = %._crit_edge.i, %2
  %desc.i.i = phi ptr [ %desc.i.pre.i, %._crit_edge.i ], [ @kBucharStringDesc, %2 ]
  %4 = phi i32 [ %0, %._crit_edge.i ], [ %count.i.i, %2 ]
  %szp.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i, i64 8
  %psize.i.i = load i64, ptr %szp.i.i, align 4
  %total.i.i = add i64 %psize.i.i, 16
  %hdr.i.i = tail call ptr @malloc(i64 %total.i.i)
  store i64 1, ptr %hdr.i.i, align 4
  %5 = getelementptr inbounds nuw i8, ptr %hdr.i.i, i64 8
  store i32 %4, ptr %5, align 4
  %6 = getelementptr inbounds nuw i8, ptr %hdr.i.i, i64 12
  store i32 0, ptr %6, align 4
  %payload.i.i = getelementptr i8, ptr %hdr.i.i, i64 16
  %7 = getelementptr i8, ptr %hdr.i.i, i64 24
  store i64 3, ptr %7, align 8
  %8 = tail call dereferenceable_or_null(4) ptr @malloc(i64 noundef 4) #15
  %9 = getelementptr i8, ptr %hdr.i.i, i64 32
  store ptr %8, ptr %9, align 8
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(3) %8, ptr noundef nonnull align 1 dereferenceable(3) @.str.lit.3, i64 3, i1 false)
  %10 = getelementptr inbounds nuw i8, ptr %8, i64 3
  store i8 0, ptr %10, align 1
  store i64 3, ptr %payload.i.i, align 8
  store ptr %payload.i.i, ptr @s, align 8
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(6) getelementptr inbounds nuw (i8, ptr @fixed, i64 4), ptr noundef nonnull align 1 dereferenceable(6) @.str.lit.8, i64 6, i1 false)
  store i32 5, ptr @fixed, align 8
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) @values, i8 0, i64 16, i1 false)
  %11 = load i32, ptr @kBucharStringTypeId, align 4
  %12 = icmp eq i32 %11, 0
  br i1 %12, label %13, label %._crit_edge.i1

._crit_edge.i1:                                   ; preds = %buchar_string_from_literal.exit
  %idx.i1.phi.trans.insert.i2 = sext i32 %11 to i64
  %slot.i2.phi.trans.insert.i3 = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i1.phi.trans.insert.i2
  %desc.i.pre.i4 = load ptr, ptr %slot.i2.phi.trans.insert.i3, align 8
  br label %buchar_string_from_literal.exit14

13:                                               ; preds = %buchar_string_from_literal.exit
  %count.i.i11 = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i12 = sext i32 %count.i.i11 to i64
  %slot.i.i13 = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i12
  store ptr @kBucharStringDesc, ptr %slot.i.i13, align 8
  %14 = add i32 %count.i.i11, 1
  store i32 %14, ptr @bucle_arc_count, align 4
  store i32 %count.i.i11, ptr @kBucharStringTypeId, align 4
  br label %buchar_string_from_literal.exit14

buchar_string_from_literal.exit14:                ; preds = %._crit_edge.i1, %13
  %desc.i.i5 = phi ptr [ %desc.i.pre.i4, %._crit_edge.i1 ], [ @kBucharStringDesc, %13 ]
  %15 = phi i32 [ %11, %._crit_edge.i1 ], [ %count.i.i11, %13 ]
  %szp.i.i6 = getelementptr inbounds nuw i8, ptr %desc.i.i5, i64 8
  %psize.i.i7 = load i64, ptr %szp.i.i6, align 4
  %total.i.i8 = add i64 %psize.i.i7, 16
  %hdr.i.i9 = tail call ptr @malloc(i64 %total.i.i8)
  store i64 1, ptr %hdr.i.i9, align 4
  %16 = getelementptr inbounds nuw i8, ptr %hdr.i.i9, i64 8
  store i32 %15, ptr %16, align 4
  %17 = getelementptr inbounds nuw i8, ptr %hdr.i.i9, i64 12
  store i32 0, ptr %17, align 4
  %payload.i.i10 = getelementptr i8, ptr %hdr.i.i9, i64 16
  %18 = getelementptr i8, ptr %hdr.i.i9, i64 24
  store i64 1, ptr %18, align 8
  %19 = tail call dereferenceable_or_null(2) ptr @malloc(i64 noundef 2) #15
  %20 = getelementptr i8, ptr %hdr.i.i9, i64 32
  store ptr %19, ptr %20, align 8
  store i8 120, ptr %19, align 1
  %21 = getelementptr inbounds nuw i8, ptr %19, i64 1
  store i8 0, ptr %21, align 1
  store i64 1, ptr %payload.i.i10, align 8
  store ptr %payload.i.i10, ptr @values, align 8
  %22 = load i32, ptr @kBucharStringTypeId, align 4
  %23 = icmp eq i32 %22, 0
  br i1 %23, label %24, label %._crit_edge.i15

._crit_edge.i15:                                  ; preds = %buchar_string_from_literal.exit14
  %idx.i1.phi.trans.insert.i16 = sext i32 %22 to i64
  %slot.i2.phi.trans.insert.i17 = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i1.phi.trans.insert.i16
  %desc.i.pre.i18 = load ptr, ptr %slot.i2.phi.trans.insert.i17, align 8
  br label %buchar_string_from_literal.exit28

24:                                               ; preds = %buchar_string_from_literal.exit14
  %count.i.i25 = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i26 = sext i32 %count.i.i25 to i64
  %slot.i.i27 = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i26
  store ptr @kBucharStringDesc, ptr %slot.i.i27, align 8
  %25 = add i32 %count.i.i25, 1
  store i32 %25, ptr @bucle_arc_count, align 4
  store i32 %count.i.i25, ptr @kBucharStringTypeId, align 4
  br label %buchar_string_from_literal.exit28

buchar_string_from_literal.exit28:                ; preds = %._crit_edge.i15, %24
  %desc.i.i19 = phi ptr [ %desc.i.pre.i18, %._crit_edge.i15 ], [ @kBucharStringDesc, %24 ]
  %26 = phi i32 [ %22, %._crit_edge.i15 ], [ %count.i.i25, %24 ]
  %szp.i.i20 = getelementptr inbounds nuw i8, ptr %desc.i.i19, i64 8
  %psize.i.i21 = load i64, ptr %szp.i.i20, align 4
  %total.i.i22 = add i64 %psize.i.i21, 16
  %hdr.i.i23 = tail call ptr @malloc(i64 %total.i.i22)
  store i64 1, ptr %hdr.i.i23, align 4
  %27 = getelementptr inbounds nuw i8, ptr %hdr.i.i23, i64 8
  store i32 %26, ptr %27, align 4
  %28 = getelementptr inbounds nuw i8, ptr %hdr.i.i23, i64 12
  store i32 0, ptr %28, align 4
  %payload.i.i24 = getelementptr i8, ptr %hdr.i.i23, i64 16
  %29 = getelementptr i8, ptr %hdr.i.i23, i64 24
  store i64 4, ptr %29, align 8
  %30 = tail call dereferenceable_or_null(5) ptr @malloc(i64 noundef 5) #15
  %31 = getelementptr i8, ptr %hdr.i.i23, i64 32
  store ptr %30, ptr %31, align 8
  store i32 1920298854, ptr %30, align 1
  %32 = getelementptr inbounds nuw i8, ptr %30, i64 4
  store i8 0, ptr %32, align 1
  store i64 4, ptr %payload.i.i24, align 8
  store ptr %payload.i.i24, ptr getelementptr inbounds nuw (i8, ptr @values, i64 8), align 8
  %33 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_04BFAHMMK@?$CFlld?$AA@.12", i64 noundef 3) #16
  %putchar.i = tail call i32 @putchar(i32 10)
  %34 = load i32, ptr @fixed, align 8
  %35 = zext i32 %34 to i64
  %36 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_04BFAHMMK@?$CFlld?$AA@.12", i64 noundef %35) #16
  %putchar.i29 = tail call i32 @putchar(i32 10)
  %37 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @values, i64 8), align 8
  %38 = load i64, ptr %37, align 8
  %39 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_04BFAHMMK@?$CFlld?$AA@.12", i64 noundef %38) #16
  %putchar.i30 = tail call i32 @putchar(i32 10)
  %40 = load ptr, ptr @s, align 8
  %41 = load i64, ptr %40, align 8
  %42 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_04BFAHMMK@?$CFlld?$AA@.12", i64 noundef %41) #16
  %putchar.i31 = tail call i32 @putchar(i32 10)
  %43 = load ptr, ptr @s, align 8
  %44 = load i64, ptr %43, align 8
  %45 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_04BFAHMMK@?$CFlld?$AA@.12", i64 noundef %44) #16
  %putchar.i32 = tail call i32 @putchar(i32 10)
  %46 = load ptr, ptr @s, align 8
  %47 = icmp eq ptr %46, null
  br i1 %47, label %bucle_arc_release.exit, label %do_release.i

do_release.i:                                     ; preds = %buchar_string_from_literal.exit28
  %hdr.i = getelementptr i8, ptr %46, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 4
  %rc1.i = add i64 %rc.i, -1
  store i64 %rc1.i, ptr %hdr.i, align 4
  %48 = icmp eq i64 %rc1.i, 0
  br i1 %48, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %do_release.i
  %tidp.i = getelementptr i8, ptr %46, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %idx.i = sext i32 %tid.i to i64
  %slot.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %49 = icmp eq ptr %dtor.i, null
  br i1 %49, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %do_free.i
  tail call void %dtor.i(ptr nonnull %46), !inline_history !11
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %do_free.i
  tail call void @free(ptr %hdr.i)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %buchar_string_from_literal.exit28, %do_release.i, %skip_dtor.i
  %50 = load ptr, ptr @values, align 8
  %51 = icmp eq ptr %50, null
  br i1 %51, label %bucle_arc_release.exit.i, label %do_release.i.i

do_release.i.i:                                   ; preds = %bucle_arc_release.exit
  %hdr.i13.i = getelementptr i8, ptr %50, i64 -16
  %rc.i14.i = load i64, ptr %hdr.i13.i, align 4
  %rc1.i.i = add i64 %rc.i14.i, -1
  store i64 %rc1.i.i, ptr %hdr.i13.i, align 4
  %52 = icmp eq i64 %rc1.i.i, 0
  br i1 %52, label %do_free.i.i, label %bucle_arc_release.exit.i

do_free.i.i:                                      ; preds = %do_release.i.i
  %tidp.i.i = getelementptr i8, ptr %50, i64 -8
  %tid.i.i = load i32, ptr %tidp.i.i, align 4
  %idx.i.i33 = sext i32 %tid.i.i to i64
  %slot.i.i34 = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i33
  %desc.i.i35 = load ptr, ptr %slot.i.i34, align 8
  %dtorp.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i35, i64 16
  %dtor.i.i = load ptr, ptr %dtorp.i.i, align 8
  %53 = icmp eq ptr %dtor.i.i, null
  br i1 %53, label %skip_dtor.i.i, label %call_dtor.i.i

call_dtor.i.i:                                    ; preds = %do_free.i.i
  tail call void %dtor.i.i(ptr nonnull %50), !inline_history !12
  br label %skip_dtor.i.i

skip_dtor.i.i:                                    ; preds = %call_dtor.i.i, %do_free.i.i
  tail call void @free(ptr %hdr.i13.i)
  br label %bucle_arc_release.exit.i

bucle_arc_release.exit.i:                         ; preds = %skip_dtor.i.i, %do_release.i.i, %bucle_arc_release.exit
  %54 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @values, i64 8), align 8
  %55 = icmp eq ptr %54, null
  br i1 %55, label %__arc_elem_witness_array_string__2_.exit, label %do_release.i15.i

do_release.i15.i:                                 ; preds = %bucle_arc_release.exit.i
  %hdr.i16.i = getelementptr i8, ptr %54, i64 -16
  %rc.i17.i = load i64, ptr %hdr.i16.i, align 4
  %rc1.i18.i = add i64 %rc.i17.i, -1
  store i64 %rc1.i18.i, ptr %hdr.i16.i, align 4
  %56 = icmp eq i64 %rc1.i18.i, 0
  br i1 %56, label %do_free.i19.i, label %__arc_elem_witness_array_string__2_.exit

do_free.i19.i:                                    ; preds = %do_release.i15.i
  %tidp.i20.i = getelementptr i8, ptr %54, i64 -8
  %tid.i21.i = load i32, ptr %tidp.i20.i, align 4
  %idx.i22.i = sext i32 %tid.i21.i to i64
  %slot.i23.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i22.i
  %desc.i24.i = load ptr, ptr %slot.i23.i, align 8
  %dtorp.i25.i = getelementptr inbounds nuw i8, ptr %desc.i24.i, i64 16
  %dtor.i26.i = load ptr, ptr %dtorp.i25.i, align 8
  %57 = icmp eq ptr %dtor.i26.i, null
  br i1 %57, label %skip_dtor.i28.i, label %call_dtor.i27.i

call_dtor.i27.i:                                  ; preds = %do_free.i19.i
  tail call void %dtor.i26.i(ptr nonnull %54), !inline_history !12
  br label %skip_dtor.i28.i

skip_dtor.i28.i:                                  ; preds = %call_dtor.i27.i, %do_free.i19.i
  tail call void @free(ptr %hdr.i16.i)
  br label %__arc_elem_witness_array_string__2_.exit

__arc_elem_witness_array_string__2_.exit:         ; preds = %bucle_arc_release.exit.i, %do_release.i15.i, %skip_dtor.i28.i
  ret i64 0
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
  tail call void %dtor.i(ptr nonnull %2), !inline_history !11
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
  tail call void %dtor.i26(ptr nonnull %17), !inline_history !11
  br label %skip_dtor.i28

skip_dtor.i28:                                    ; preds = %call_dtor.i27, %do_free.i19
  tail call void @free(ptr %hdr.i16)
  br label %common.ret
}

; Function Attrs: nofree nounwind
define void @write_newline() local_unnamed_addr #0 {
entry:
  %putchar = tail call i32 @putchar(i32 10)
  ret void
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #1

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

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #3

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_i64_noeol(i64 noundef %0) local_unnamed_addr #4 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_04BFAHMMK@?$CFlld?$AA@.12", i64 noundef %0) #16
  ret void
}

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #5

; Function Attrs: mustprogress nounwind willreturn memory(readwrite, target_mem: none) uwtable
define internal void @buchar_string_arc_destructor(ptr noundef readonly captures(none) %0) #6 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8
  tail call void @free(ptr noundef %3)
  ret void
}

; Function Attrs: mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local void @free(ptr allocptr noundef captures(none)) local_unnamed_addr #7

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem: none)
define dso_local i32 @bucle_arc_register_type(ptr noundef %0) local_unnamed_addr #8 {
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
define dso_local noalias noundef ptr @bucle_arc_alloc(i32 noundef %0) local_unnamed_addr #9 {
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
declare dso_local noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #10

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, target_mem: none) uwtable
define dso_local noalias noundef ptr @buchar_string_from_literal(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #11 {
  %3 = load i32, ptr @kBucharStringTypeId, align 4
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
  store ptr @kBucharStringDesc, ptr %slot.i, align 8
  %6 = add i32 %count.i, 1
  store i32 %6, ptr @bucle_arc_count, align 4
  store i32 %count.i, ptr @kBucharStringTypeId, align 4
  br label %7

7:                                                ; preds = %._crit_edge, %5
  %desc.i = phi ptr [ %desc.i.pre, %._crit_edge ], [ @kBucharStringDesc, %5 ]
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
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #12

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @buchar_string_length(ptr noundef readonly captures(none) %0) local_unnamed_addr #13 {
  %2 = load i64, ptr %0, align 8
  ret i64 %2
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local ptr @bucle_string_arc_data(ptr noundef readonly captures(none) %0) local_unnamed_addr #13 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8
  ret ptr %3
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @bucle_string_arc_length(ptr noundef readonly captures(none) %0) local_unnamed_addr #13 {
  %2 = load i64, ptr %0, align 8
  ret i64 %2
}

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, target_mem: none) uwtable
define dso_local noalias noundef ptr @bucle_string_arc_from_bytes(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #11 {
  %3 = load i32, ptr @kBucharStringTypeId, align 4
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
  store ptr @kBucharStringDesc, ptr %slot.i, align 8
  %6 = add i32 %count.i, 1
  store i32 %6, ptr @bucle_arc_count, align 4
  store i32 %count.i, ptr @kBucharStringTypeId, align 4
  br label %7

7:                                                ; preds = %._crit_edge, %5
  %desc.i = phi ptr [ %desc.i.pre, %._crit_edge ], [ @kBucharStringDesc, %5 ]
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
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %13, ptr readonly align 1 %0, i64 %1, i1 false)
  %15 = getelementptr inbounds i8, ptr %13, i64 %1
  store i8 0, ptr %15, align 1
  store i64 %1, ptr %payload.i, align 8
  ret ptr %payload.i
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i64 0, 4294967296) i64 @bucle_fixed_string_length(ptr noundef readonly captures(none) %0) local_unnamed_addr #13 {
  %2 = load i32, ptr %0, align 4
  %3 = zext i32 %2 to i64
  ret i64 %3
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @bucle_fixed_string_init_literal(ptr noundef writeonly captures(none) %0, i64 noundef %1, ptr noundef readonly captures(none) %2, i64 noundef %3) local_unnamed_addr #4 {
  %5 = icmp sgt i64 %3, %1
  br i1 %5, label %6, label %7

6:                                                ; preds = %4
  tail call fastcc void @bucle_fixed_string_capacity_error(i64 noundef %3, i64 noundef %1)
  unreachable

7:                                                ; preds = %4
  %8 = add i64 %3, 1
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 4
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %9, ptr align 1 %2, i64 %8, i1 false)
  %10 = trunc i64 %3 to i32
  store i32 %10, ptr %0, align 4
  ret void
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define internal fastcc void @bucle_fixed_string_capacity_error(i64 noundef %0, i64 noundef %1) unnamed_addr #14 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_02DKCKIIND@?$CFs?$AA@", ptr noundef nonnull @"??_C@_0DH@BCNBHMEK@runtime?5error?3?5fixed?9string?5capa@") #16
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_04BFAHMMK@?$CFlld?$AA@", i64 noundef %0) #16
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_02DKCKIIND@?$CFs?$AA@", ptr noundef nonnull @"??_C@_0M@CAADJIAJ@?0?5capacity?$DN?$AA@") #16
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_04BFAHMMK@?$CFlld?$AA@", i64 noundef %1) #16
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #17
  unreachable
}

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #0

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #0

attributes #0 = { nofree nounwind }
attributes #1 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #2 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) }
attributes #3 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #4 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #5 = { nofree noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #6 = { mustprogress nounwind willreturn memory(readwrite, target_mem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #7 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #8 = { mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem: none) "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #9 = { mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem: none) "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #10 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite, errnomem: write) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #11 = { mustprogress nofree nounwind willreturn memory(readwrite, target_mem: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #12 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #13 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #14 = { cold nofree noreturn nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #15 = { allocsize(0) }
attributes #16 = { nounwind }
attributes #17 = { cold noreturn nounwind }

!llvm.dbg.cu = !{!0, !2, !4}
!llvm.ident = !{!6}
!llvm.module.flags = !{!7, !8, !9, !10}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 23.0.0git (https://github.com/llvm/llvm-project.git 537f1240c9cd0ea7fdd4355400e2a8868d09ead5)", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "E:/Pavel/Sandbox/buchar-claude/languages/buchar/runtime\\buchar_rt.c", directory: "E:\\Pavel\\Sandbox\\buchar-claude\\out\\build\\clang-release-dev-win")
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "clang version 23.0.0git (https://github.com/llvm/llvm-project.git 537f1240c9cd0ea7fdd4355400e2a8868d09ead5)", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "E:/Pavel/Sandbox/buchar-claude/languages/buchar/runtime\\buchar_string_rt.c", directory: "E:\\Pavel\\Sandbox\\buchar-claude\\out\\build\\clang-release-dev-win")
!4 = distinct !DICompileUnit(language: DW_LANG_C11, file: !5, producer: "clang version 23.0.0git (https://github.com/llvm/llvm-project.git 537f1240c9cd0ea7fdd4355400e2a8868d09ead5)", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!5 = !DIFile(filename: "E:/Pavel/Sandbox/buchar-claude/src/compiler/backend/runtime/fragments\\bucle_string_rt.c", directory: "E:\\Pavel\\Sandbox\\buchar-claude\\out\\build\\clang-release-dev-win")
!6 = !{!"clang version 23.0.0git (https://github.com/llvm/llvm-project.git 537f1240c9cd0ea7fdd4355400e2a8868d09ead5)"}
!7 = !{i32 2, !"Debug Info Version", i32 3}
!8 = !{i32 8, !"PIC Level", i32 2}
!9 = !{i32 7, !"uwtable", i32 2}
!10 = !{i32 1, !"MaxTLSAlign", i32 65536}
!11 = !{ptr @bucle_arc_release}
!12 = !{ptr @__arc_elem_witness_array_string__2_, ptr @bucle_arc_release}
