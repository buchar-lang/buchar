; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@__bucle.src.6.holder = local_unnamed_addr global { ptr, ptr } zeroinitializer
@__bucle.src.5.table = local_unnamed_addr global [2 x ptr] zeroinitializer
@__bucle.src.2.fv = local_unnamed_addr global ptr null
@__bucle.src.5.other = local_unnamed_addr global ptr null
@__bucle.src.2.gv = local_unnamed_addr global ptr null
@__bucle.src.2.pv = local_unnamed_addr global ptr null
@__bucle.src.1.i = local_unnamed_addr global i64 0
@.str.lit.95 = private unnamed_addr constant [2 x i8] c"c\00", align 1
@.str.lit.98 = private unnamed_addr constant [2 x i8] c" \00", align 1
@.str.lit.20 = private unnamed_addr constant [6 x i8] c"show \00", align 1
@kPascalStringTypeId = internal unnamed_addr global i32 0, align 4
@kPascalStringDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str, i64 24, ptr @pascal_string_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str = private unnamed_addr constant [7 x i8] c"string\00", align 1
@kPascalEmptyStringData = internal global [1 x i8] zeroinitializer, align 1
@.str.7 = private unnamed_addr constant [34 x i8] c"runtime error: out of memory in '\00", align 1
@.str.2.9 = private unnamed_addr constant [17 x i8] c"runtime error: '\00", align 1
@.str.3 = private unnamed_addr constant [15 x i8] c"' cannot hold \00", align 1
@.fmt.i64 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@.fmt.f64 = private unnamed_addr constant [3 x i8] c"%g\00", align 1
@.fmt.bool = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@.str.true = private unnamed_addr constant [5 x i8] c"true\00", align 1
@.str.false = private unnamed_addr constant [6 x i8] c"false\00", align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat
@.bucle_arc_site = private unnamed_addr constant [18 x i8] c"ARC type registry\00", align 1
@str = private unnamed_addr constant [2 x i8] c"'\00", align 1
@str.14 = private unnamed_addr constant [10 x i8] c" elements\00", align 1

; Function Attrs: uwtable
define noundef i32 @main() local_unnamed_addr #0 {
entry:
  %0 = load i32, ptr @kPascalStringTypeId, align 4, !tbaa !5
  %1 = icmp eq i32 %0, 0
  br i1 %1, label %2, label %pascal_strings_init.exit

2:                                                ; preds = %entry
  %count.i.i = load i32, ptr @bucle_arc_count, align 4
  %3 = icmp ugt i32 %count.i.i, 63
  br i1 %3, label %registry_full.i.i, label %bucle_arc_register_type.exit.i

registry_full.i.i:                                ; preds = %2
  %4 = sext i32 %count.i.i to i64
  tail call void @bucle_rt_extent_error(ptr nonnull @.bucle_arc_site, i64 %4)
  unreachable

bucle_arc_register_type.exit.i:                   ; preds = %2
  %idx.i.i = zext nneg i32 %count.i.i to i64
  %slot.i.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i
  store ptr @kPascalStringDesc, ptr %slot.i.i, align 8
  %5 = add nuw nsw i32 %count.i.i, 1
  store i32 %5, ptr @bucle_arc_count, align 4
  store i32 %count.i.i, ptr @kPascalStringTypeId, align 4, !tbaa !5
  br label %pascal_strings_init.exit

pascal_strings_init.exit:                         ; preds = %entry, %bucle_arc_register_type.exit.i
  store ptr @__bucle.src.5.twice, ptr @__bucle.src.6.holder, align 8
  store ptr @__bucle.src.5.seven, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.6.holder, i64 8), align 8
  store ptr @__bucle.src.5.twice, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.table, i64 8), align 8
  store ptr @__bucle.src.5.twice, ptr @__bucle.src.2.fv, align 8
  store ptr @__bucle.src.5.twice, ptr @__bucle.src.5.other, align 8
  store ptr @__bucle.src.5.seven, ptr @__bucle.src.2.gv, align 8
  %6 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 10)
  %7 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.98, i64 1)
  %8 = getelementptr inbounds nuw i8, ptr %7, i64 16
  %9 = load ptr, ptr %8, align 8, !tbaa !14
  %10 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef %9) #16
  %11 = load ptr, ptr @__bucle.src.5.other, align 8
  %12 = tail call i64 %11(i64 6)
  %13 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %12)
  %14 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.98, i64 1)
  %15 = getelementptr inbounds nuw i8, ptr %14, i64 16
  %16 = load ptr, ptr %15, align 8, !tbaa !14
  %17 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef %16) #16
  %18 = load ptr, ptr @__bucle.src.2.gv, align 8
  %19 = tail call i64 %18()
  %20 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %19)
  %21 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.98, i64 1)
  %22 = getelementptr inbounds nuw i8, ptr %21, i64 16
  %23 = load ptr, ptr %22, align 8, !tbaa !14
  %24 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef %23) #16
  %25 = load ptr, ptr @__bucle.src.2.gv, align 8
  %26 = tail call i64 %25()
  %27 = add i64 %26, 1
  %28 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %27)
  %putchar.i = tail call i32 @putchar(i32 10)
  %hdr.i = getelementptr i8, ptr %21, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 8
  %rc1.i = add i64 %rc.i, -1
  store i64 %rc1.i, ptr %hdr.i, align 8
  %29 = icmp eq i64 %rc1.i, 0
  br i1 %29, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %pascal_strings_init.exit
  %tidp.i = getelementptr i8, ptr %21, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %30 = add i32 %tid.i, -1
  %31 = icmp ult i32 %30, 63
  br i1 %31, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %32 = icmp eq ptr %desc.i, null
  br i1 %32, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %33 = icmp eq ptr %dtor.i, null
  br i1 %33, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %21)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @free(ptr %hdr.i)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %pascal_strings_init.exit, %skip_dtor.i
  %hdr.i1 = getelementptr i8, ptr %14, i64 -16
  %rc.i2 = load i64, ptr %hdr.i1, align 4
  %rc1.i3 = add i64 %rc.i2, -1
  store i64 %rc1.i3, ptr %hdr.i1, align 4
  %34 = icmp eq i64 %rc1.i3, 0
  br i1 %34, label %do_free.i4, label %bucle_arc_release.exit16

do_free.i4:                                       ; preds = %bucle_arc_release.exit
  %tidp.i5 = getelementptr i8, ptr %14, i64 -8
  %tid.i6 = load i32, ptr %tidp.i5, align 4
  %35 = add i32 %tid.i6, -1
  %36 = icmp ult i32 %35, 63
  br i1 %36, label %lookup_desc.i8, label %skip_dtor.i7

lookup_desc.i8:                                   ; preds = %do_free.i4
  %idx.i9 = zext nneg i32 %tid.i6 to i64
  %slot.i10 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i9
  %desc.i11 = load ptr, ptr %slot.i10, align 8
  %37 = icmp eq ptr %desc.i11, null
  br i1 %37, label %skip_dtor.i7, label %read_dtor.i12

read_dtor.i12:                                    ; preds = %lookup_desc.i8
  %dtorp.i13 = getelementptr inbounds nuw i8, ptr %desc.i11, i64 16
  %dtor.i14 = load ptr, ptr %dtorp.i13, align 8
  %38 = icmp eq ptr %dtor.i14, null
  br i1 %38, label %skip_dtor.i7, label %call_dtor.i15

call_dtor.i15:                                    ; preds = %read_dtor.i12
  tail call void %dtor.i14(ptr nonnull %14)
  br label %skip_dtor.i7

skip_dtor.i7:                                     ; preds = %call_dtor.i15, %read_dtor.i12, %lookup_desc.i8, %do_free.i4
  tail call void @free(ptr %hdr.i1)
  br label %bucle_arc_release.exit16

bucle_arc_release.exit16:                         ; preds = %bucle_arc_release.exit, %skip_dtor.i7
  %hdr.i17 = getelementptr i8, ptr %7, i64 -16
  %rc.i18 = load i64, ptr %hdr.i17, align 4
  %rc1.i19 = add i64 %rc.i18, -1
  store i64 %rc1.i19, ptr %hdr.i17, align 4
  %39 = icmp eq i64 %rc1.i19, 0
  br i1 %39, label %do_free.i20, label %bucle_arc_release.exit32

do_free.i20:                                      ; preds = %bucle_arc_release.exit16
  %tidp.i21 = getelementptr i8, ptr %7, i64 -8
  %tid.i22 = load i32, ptr %tidp.i21, align 4
  %40 = add i32 %tid.i22, -1
  %41 = icmp ult i32 %40, 63
  br i1 %41, label %lookup_desc.i24, label %skip_dtor.i23

lookup_desc.i24:                                  ; preds = %do_free.i20
  %idx.i25 = zext nneg i32 %tid.i22 to i64
  %slot.i26 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i25
  %desc.i27 = load ptr, ptr %slot.i26, align 8
  %42 = icmp eq ptr %desc.i27, null
  br i1 %42, label %skip_dtor.i23, label %read_dtor.i28

read_dtor.i28:                                    ; preds = %lookup_desc.i24
  %dtorp.i29 = getelementptr inbounds nuw i8, ptr %desc.i27, i64 16
  %dtor.i30 = load ptr, ptr %dtorp.i29, align 8
  %43 = icmp eq ptr %dtor.i30, null
  br i1 %43, label %skip_dtor.i23, label %call_dtor.i31

call_dtor.i31:                                    ; preds = %read_dtor.i28
  tail call void %dtor.i30(ptr nonnull %7)
  br label %skip_dtor.i23

skip_dtor.i23:                                    ; preds = %call_dtor.i31, %read_dtor.i28, %lookup_desc.i24, %do_free.i20
  tail call void @free(ptr %hdr.i17)
  br label %bucle_arc_release.exit32

bucle_arc_release.exit32:                         ; preds = %bucle_arc_release.exit16, %skip_dtor.i23
  %44 = load ptr, ptr @__bucle.src.2.gv, align 8
  %45 = tail call i64 %44()
  store i64 %45, ptr @__bucle.src.1.i, align 8
  %46 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %45)
  %putchar.i33 = tail call i32 @putchar(i32 10)
  %47 = load ptr, ptr @__bucle.src.6.holder, align 8
  store ptr %47, ptr @__bucle.src.2.fv, align 8
  %48 = tail call i64 %47(i64 10)
  %49 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %48)
  %putchar.i34 = tail call i32 @putchar(i32 10)
  store ptr @__bucle.src.4.show, ptr @__bucle.src.2.pv, align 8
  tail call void @__bucle.src.4.show(i64 3)
  %50 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.bool, ptr nonnull @.str.true)
  %51 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.98, i64 1)
  %52 = getelementptr inbounds nuw i8, ptr %51, i64 16
  %53 = load ptr, ptr %52, align 8, !tbaa !14
  %54 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef %53) #16
  %55 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.95, i64 1)
  %56 = getelementptr inbounds nuw i8, ptr %55, i64 16
  %57 = load ptr, ptr %56, align 8, !tbaa !14
  %58 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef %57) #16
  %59 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.98, i64 1)
  %60 = getelementptr inbounds nuw i8, ptr %59, i64 16
  %61 = load ptr, ptr %60, align 8, !tbaa !14
  %62 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef %61) #16
  %63 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.f64, double 1.500000e+00)
  %hdr.i35 = getelementptr i8, ptr %59, i64 -16
  %rc.i36 = load i64, ptr %hdr.i35, align 8
  %rc1.i37 = add i64 %rc.i36, -1
  store i64 %rc1.i37, ptr %hdr.i35, align 8
  %64 = icmp eq i64 %rc1.i37, 0
  br i1 %64, label %do_free.i38, label %bucle_arc_release.exit50

do_free.i38:                                      ; preds = %bucle_arc_release.exit32
  %tidp.i39 = getelementptr i8, ptr %59, i64 -8
  %tid.i40 = load i32, ptr %tidp.i39, align 4
  %65 = add i32 %tid.i40, -1
  %66 = icmp ult i32 %65, 63
  br i1 %66, label %lookup_desc.i42, label %skip_dtor.i41

lookup_desc.i42:                                  ; preds = %do_free.i38
  %idx.i43 = zext nneg i32 %tid.i40 to i64
  %slot.i44 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i43
  %desc.i45 = load ptr, ptr %slot.i44, align 8
  %67 = icmp eq ptr %desc.i45, null
  br i1 %67, label %skip_dtor.i41, label %read_dtor.i46

read_dtor.i46:                                    ; preds = %lookup_desc.i42
  %dtorp.i47 = getelementptr inbounds nuw i8, ptr %desc.i45, i64 16
  %dtor.i48 = load ptr, ptr %dtorp.i47, align 8
  %68 = icmp eq ptr %dtor.i48, null
  br i1 %68, label %skip_dtor.i41, label %call_dtor.i49

call_dtor.i49:                                    ; preds = %read_dtor.i46
  tail call void %dtor.i48(ptr nonnull %59)
  br label %skip_dtor.i41

skip_dtor.i41:                                    ; preds = %call_dtor.i49, %read_dtor.i46, %lookup_desc.i42, %do_free.i38
  tail call void @free(ptr %hdr.i35)
  br label %bucle_arc_release.exit50

bucle_arc_release.exit50:                         ; preds = %bucle_arc_release.exit32, %skip_dtor.i41
  %hdr.i51 = getelementptr i8, ptr %55, i64 -16
  %rc.i52 = load i64, ptr %hdr.i51, align 4
  %rc1.i53 = add i64 %rc.i52, -1
  store i64 %rc1.i53, ptr %hdr.i51, align 4
  %69 = icmp eq i64 %rc1.i53, 0
  br i1 %69, label %do_free.i54, label %bucle_arc_release.exit66

do_free.i54:                                      ; preds = %bucle_arc_release.exit50
  %tidp.i55 = getelementptr i8, ptr %55, i64 -8
  %tid.i56 = load i32, ptr %tidp.i55, align 4
  %70 = add i32 %tid.i56, -1
  %71 = icmp ult i32 %70, 63
  br i1 %71, label %lookup_desc.i58, label %skip_dtor.i57

lookup_desc.i58:                                  ; preds = %do_free.i54
  %idx.i59 = zext nneg i32 %tid.i56 to i64
  %slot.i60 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i59
  %desc.i61 = load ptr, ptr %slot.i60, align 8
  %72 = icmp eq ptr %desc.i61, null
  br i1 %72, label %skip_dtor.i57, label %read_dtor.i62

read_dtor.i62:                                    ; preds = %lookup_desc.i58
  %dtorp.i63 = getelementptr inbounds nuw i8, ptr %desc.i61, i64 16
  %dtor.i64 = load ptr, ptr %dtorp.i63, align 8
  %73 = icmp eq ptr %dtor.i64, null
  br i1 %73, label %skip_dtor.i57, label %call_dtor.i65

call_dtor.i65:                                    ; preds = %read_dtor.i62
  tail call void %dtor.i64(ptr nonnull %55)
  br label %skip_dtor.i57

skip_dtor.i57:                                    ; preds = %call_dtor.i65, %read_dtor.i62, %lookup_desc.i58, %do_free.i54
  tail call void @free(ptr %hdr.i51)
  br label %bucle_arc_release.exit66

bucle_arc_release.exit66:                         ; preds = %bucle_arc_release.exit50, %skip_dtor.i57
  %hdr.i67 = getelementptr i8, ptr %51, i64 -16
  %rc.i68 = load i64, ptr %hdr.i67, align 4
  %rc1.i69 = add i64 %rc.i68, -1
  store i64 %rc1.i69, ptr %hdr.i67, align 4
  %74 = icmp eq i64 %rc1.i69, 0
  br i1 %74, label %do_free.i70, label %bucle_arc_release.exit82

do_free.i70:                                      ; preds = %bucle_arc_release.exit66
  %tidp.i71 = getelementptr i8, ptr %51, i64 -8
  %tid.i72 = load i32, ptr %tidp.i71, align 4
  %75 = add i32 %tid.i72, -1
  %76 = icmp ult i32 %75, 63
  br i1 %76, label %lookup_desc.i74, label %skip_dtor.i73

lookup_desc.i74:                                  ; preds = %do_free.i70
  %idx.i75 = zext nneg i32 %tid.i72 to i64
  %slot.i76 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i75
  %desc.i77 = load ptr, ptr %slot.i76, align 8
  %77 = icmp eq ptr %desc.i77, null
  br i1 %77, label %skip_dtor.i73, label %read_dtor.i78

read_dtor.i78:                                    ; preds = %lookup_desc.i74
  %dtorp.i79 = getelementptr inbounds nuw i8, ptr %desc.i77, i64 16
  %dtor.i80 = load ptr, ptr %dtorp.i79, align 8
  %78 = icmp eq ptr %dtor.i80, null
  br i1 %78, label %skip_dtor.i73, label %call_dtor.i81

call_dtor.i81:                                    ; preds = %read_dtor.i78
  tail call void %dtor.i80(ptr nonnull %51)
  br label %skip_dtor.i73

skip_dtor.i73:                                    ; preds = %call_dtor.i81, %read_dtor.i78, %lookup_desc.i74, %do_free.i70
  tail call void @free(ptr %hdr.i67)
  br label %bucle_arc_release.exit82

bucle_arc_release.exit82:                         ; preds = %bucle_arc_release.exit66, %skip_dtor.i73
  %putchar.i83 = tail call i32 @putchar(i32 10)
  ret i32 0
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define internal range(i64 0, -1) i64 @__bucle.src.5.twice(i64 %0) #1 {
entry:
  %1 = shl i64 %0, 1
  ret i64 %1
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define internal noundef i64 @__bucle.src.5.seven() #1 {
entry:
  ret i64 7
}

; Function Attrs: uwtable
define internal void @__bucle.src.4.show(i64 %0) #0 {
entry:
  %1 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.20, i64 5)
  %2 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !14
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef %3) #16
  %5 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %0)
  %putchar.i = tail call i32 @putchar(i32 10)
  %hdr.i = getelementptr i8, ptr %1, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 8
  %rc1.i = add i64 %rc.i, -1
  store i64 %rc1.i, ptr %hdr.i, align 8
  %6 = icmp eq i64 %rc1.i, 0
  br i1 %6, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %entry
  %tidp.i = getelementptr i8, ptr %1, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %7 = add i32 %tid.i, -1
  %8 = icmp ult i32 %7, 63
  br i1 %8, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %9 = icmp eq ptr %desc.i, null
  br i1 %9, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %10 = icmp eq ptr %dtor.i, null
  br i1 %10, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %1)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @free(ptr %hdr.i)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %entry, %skip_dtor.i
  ret void
}

; Function Attrs: nofree nounwind uwtable
define void @write_i64(i64 %0) local_unnamed_addr #2 {
entry:
  %1 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %0)
  ret void
}

; Function Attrs: nofree nounwind uwtable
define void @write_newline() local_unnamed_addr #2 {
entry:
  %putchar = tail call i32 @putchar(i32 10)
  ret void
}

; Function Attrs: nofree nounwind uwtable
define void @write_bool(i1 %0) local_unnamed_addr #2 {
entry:
  %1 = select i1 %0, ptr @.str.true, ptr @.str.false
  %2 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.bool, ptr nonnull %1)
  ret void
}

; Function Attrs: nofree nounwind uwtable
define void @write_f64(double %0) local_unnamed_addr #2 {
entry:
  %1 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.f64, double %0)
  ret void
}

; Function Attrs: uwtable
define void @bucle_arc_release(ptr %0) local_unnamed_addr #0 {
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
  %3 = add i32 %tid, -1
  %4 = icmp ult i32 %3, 63
  br i1 %4, label %lookup_desc, label %skip_dtor

lookup_desc:                                      ; preds = %do_free
  %idx = zext nneg i32 %tid to i64
  %slot = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx
  %desc = load ptr, ptr %slot, align 8
  %5 = icmp eq ptr %desc, null
  br i1 %5, label %skip_dtor, label %read_dtor

read_dtor:                                        ; preds = %lookup_desc
  %dtorp = getelementptr inbounds nuw i8, ptr %desc, i64 16
  %dtor = load ptr, ptr %dtorp, align 8
  %6 = icmp eq ptr %dtor, null
  br i1 %6, label %skip_dtor, label %call_dtor

call_dtor:                                        ; preds = %read_dtor
  tail call void %dtor(ptr nonnull %0)
  br label %skip_dtor

skip_dtor:                                        ; preds = %call_dtor, %read_dtor, %lookup_desc, %do_free
  tail call void @free(ptr %hdr)
  br label %exit

exit:                                             ; preds = %skip_dtor, %do_release, %entry
  ret void
}

; Function Attrs: mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define internal void @pascal_string_arc_destructor(ptr noundef readonly captures(none) %0) #3 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !14
  tail call void @free(ptr noundef %3)
  ret void
}

; Function Attrs: mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local void @free(ptr allocptr noundef captures(none)) local_unnamed_addr #4

; Function Attrs: nofree nounwind uwtable
define dso_local void @pascal_strings_init() local_unnamed_addr #5 {
  %1 = load i32, ptr @kPascalStringTypeId, align 4, !tbaa !5
  %2 = icmp eq i32 %1, 0
  br i1 %2, label %3, label %7

3:                                                ; preds = %0
  %count.i = load i32, ptr @bucle_arc_count, align 4
  %4 = icmp ugt i32 %count.i, 63
  br i1 %4, label %registry_full.i, label %bucle_arc_register_type.exit

registry_full.i:                                  ; preds = %3
  %5 = sext i32 %count.i to i64
  tail call void @bucle_rt_extent_error(ptr nonnull @.bucle_arc_site, i64 %5)
  unreachable

bucle_arc_register_type.exit:                     ; preds = %3
  %idx.i = zext nneg i32 %count.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  store ptr @kPascalStringDesc, ptr %slot.i, align 8
  %6 = add nuw nsw i32 %count.i, 1
  store i32 %6, ptr @bucle_arc_count, align 4
  store i32 %count.i, ptr @kPascalStringTypeId, align 4, !tbaa !5
  br label %7

7:                                                ; preds = %0, %bucle_arc_register_type.exit
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local range(i32 0, 64) i32 @bucle_arc_register_type(ptr noundef %0) local_unnamed_addr #5 {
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
define dso_local noalias noundef ptr @bucle_arc_alloc(i32 noundef %0) local_unnamed_addr #6 {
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

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umax.i64(i64, i64) #7

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #8

; Function Attrs: nofree nounwind uwtable
define dso_local noundef nonnull ptr @pascal_string_from_literal(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #5 {
  %3 = load i32, ptr @kPascalStringTypeId, align 4, !tbaa !5
  %4 = icmp eq i32 %3, 0
  %count.i4.pre.i = load i32, ptr @bucle_arc_count, align 4
  br i1 %4, label %5, label %9

5:                                                ; preds = %2
  %6 = icmp ugt i32 %count.i4.pre.i, 63
  br i1 %6, label %registry_full.i.i, label %bucle_arc_register_type.exit.i

registry_full.i.i:                                ; preds = %5
  %7 = sext i32 %count.i4.pre.i to i64
  tail call void @bucle_rt_extent_error(ptr nonnull @.bucle_arc_site, i64 %7)
  unreachable

bucle_arc_register_type.exit.i:                   ; preds = %5
  %idx.i.i = zext nneg i32 %count.i4.pre.i to i64
  %slot.i.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i
  store ptr @kPascalStringDesc, ptr %slot.i.i, align 8
  %8 = add nuw nsw i32 %count.i4.pre.i, 1
  store i32 %8, ptr @bucle_arc_count, align 4
  store i32 %count.i4.pre.i, ptr @kPascalStringTypeId, align 4, !tbaa !5
  br label %9

9:                                                ; preds = %bucle_arc_register_type.exit.i, %2
  %count.i4.i = phi i32 [ %count.i4.pre.i, %2 ], [ %8, %bucle_arc_register_type.exit.i ]
  %10 = phi i32 [ %3, %2 ], [ %count.i4.pre.i, %bucle_arc_register_type.exit.i ]
  %11 = icmp eq i32 %10, 0
  %12 = icmp uge i32 %10, %count.i4.i
  %13 = or i1 %11, %12
  br i1 %13, label %bucle_arc_alloc.exit.thread.i, label %lookup.i.i

lookup.i.i:                                       ; preds = %9
  %idx.i5.i = sext i32 %10 to i64
  %slot.i6.i = getelementptr inbounds ptr, ptr @bucle_arc_registry, i64 %idx.i5.i
  %desc.i.i = load ptr, ptr %slot.i6.i, align 8
  %14 = icmp eq ptr %desc.i.i, null
  br i1 %14, label %bucle_arc_alloc.exit.thread.i, label %alloc.i.i

alloc.i.i:                                        ; preds = %lookup.i.i
  %szp.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i, i64 8
  %psize.i.i = load i64, ptr %szp.i.i, align 4
  %total.i.i = add i64 %psize.i.i, 16
  %hdr.i.i = tail call ptr @malloc(i64 %total.i.i)
  %15 = icmp eq ptr %hdr.i.i, null
  br i1 %15, label %bucle_arc_alloc.exit.thread.i, label %bucle_arc_alloc.exit.i

bucle_arc_alloc.exit.i:                           ; preds = %alloc.i.i
  store i64 1, ptr %hdr.i.i, align 4
  %16 = getelementptr inbounds nuw i8, ptr %hdr.i.i, i64 8
  store i32 %10, ptr %16, align 4
  %17 = getelementptr inbounds nuw i8, ptr %hdr.i.i, i64 12
  store i32 0, ptr %17, align 4
  %payload.i.i = getelementptr i8, ptr %hdr.i.i, i64 16
  %18 = icmp eq ptr %payload.i.i, null
  br i1 %18, label %bucle_arc_alloc.exit.thread.i, label %19

bucle_arc_alloc.exit.thread.i:                    ; preds = %bucle_arc_alloc.exit.i, %alloc.i.i, %lookup.i.i, %9
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #16
  unreachable

19:                                               ; preds = %bucle_arc_alloc.exit.i
  %20 = getelementptr i8, ptr %hdr.i.i, i64 24
  store i64 %1, ptr %20, align 8, !tbaa !19
  %21 = add i64 %1, 1
  %22 = icmp slt i64 %21, 0
  br i1 %22, label %23, label %24

23:                                               ; preds = %19
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str, i64 noundef %21) #16
  unreachable

24:                                               ; preds = %19
  %25 = tail call i64 @llvm.umax.i64(i64 %21, i64 1)
  %26 = tail call ptr @malloc(i64 noundef %25) #17
  %27 = icmp eq ptr %26, null
  br i1 %27, label %28, label %pascal_string_alloc.exit

28:                                               ; preds = %24
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #16
  unreachable

pascal_string_alloc.exit:                         ; preds = %24
  %29 = getelementptr i8, ptr %hdr.i.i, i64 32
  store ptr %26, ptr %29, align 8, !tbaa !14
  store i8 0, ptr %26, align 1, !tbaa !20
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %26, ptr align 1 %0, i64 %1, i1 false)
  %30 = getelementptr inbounds i8, ptr %26, i64 %1
  store i8 0, ptr %30, align 1, !tbaa !20
  store i64 %1, ptr %payload.i.i, align 8, !tbaa !21
  ret ptr %payload.i.i
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #9

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local noundef ptr @bucle_arc_retain(ptr noundef returned captures(address_is_null, ret: address, provenance) %0) local_unnamed_addr #10 {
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

; Function Attrs: nofree nounwind uwtable
define dso_local void @write_cstr(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #11 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %6, label %3

3:                                                ; preds = %1
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %5 = load ptr, ptr %4, align 8, !tbaa !14
  br label %6

6:                                                ; preds = %1, %3
  %7 = phi ptr [ %5, %3 ], [ @kPascalEmptyStringData, %1 ]
  %8 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef %7) #16
  ret void
}

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #12

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #13 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef nonnull @.str.7) #16
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef %0) #16
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #18
  unreachable
}

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #14

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #13 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef nonnull @.str.2.9) #16
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef %0) #16
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef nonnull @.str.3) #16
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %1) #16
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.14)
  tail call void @exit(i32 noundef 1) #18
  unreachable
}

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #15

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #15

attributes #0 = { uwtable }
attributes #1 = { mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable }
attributes #2 = { nofree nounwind uwtable }
attributes #3 = { mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #4 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #5 = { nofree nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #6 = { mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem0: none, target_mem1: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #7 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #8 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #9 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #10 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #11 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #12 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #13 = { cold nofree noreturn nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #14 = { nofree noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #15 = { nofree nounwind }
attributes #16 = { nounwind }
attributes #17 = { allocsize(0) }
attributes #18 = { cold noreturn nounwind }

!llvm.dbg.cu = !{!0, !2}
!llvm.ident = !{!4}
!llvm.errno.tbaa = !{!5}
!llvm.module.flags = !{!9, !10, !11, !12, !13}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "languages/pascalli/runtime\\pascalli_string_rt.c", directory: ".")
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "src/compiler/backend/runtime/fragments\\bucle_oom_rt.c", directory: ".")
!4 = !{!"clang version 22.1.8"}
!5 = !{!6, !6, i64 0}
!6 = !{!"int", !7, i64 0}
!7 = !{!"omnipotent char", !8, i64 0}
!8 = !{!"Simple C/C++ TBAA"}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 1, !"wchar_size", i32 2}
!11 = !{i32 8, !"PIC Level", i32 2}
!12 = !{i32 7, !"uwtable", i32 2}
!13 = !{i32 1, !"MaxTLSAlign", i32 65536}
!14 = !{!15, !17, i64 16}
!15 = !{!"BucleString", !16, i64 0, !16, i64 8, !17, i64 16}
!16 = !{!"long long", !7, i64 0}
!17 = !{!"p1 omnipotent char", !18, i64 0}
!18 = !{!"any pointer", !7, i64 0}
!19 = !{!15, !16, i64 8}
!20 = !{!7, !7, i64 0}
!21 = !{!15, !16, i64 0}
