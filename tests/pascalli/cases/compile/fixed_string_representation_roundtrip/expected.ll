; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@.str.lit.44 = private unnamed_addr constant [4 x i8] c"abc\00", align 1
@.str.lit.68 = private unnamed_addr constant [5 x i8] c"seed\00", align 1
@kPascalStringTypeId = internal unnamed_addr global i32 0, align 4
@kPascalStringDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str, i64 24, ptr @pascal_string_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str = private unnamed_addr constant [7 x i8] c"string\00", align 1
@kPascalEmptyStringData = internal global [1 x i8] zeroinitializer, align 1
@.str.2.9 = private unnamed_addr constant [55 x i8] c"runtime error: fixed-string capacity exceeded (length=\00", align 1
@.str.3 = private unnamed_addr constant [12 x i8] c", capacity=\00", align 1
@.str.18 = private unnamed_addr constant [34 x i8] c"runtime error: out of memory in '\00", align 1
@.str.2.20 = private unnamed_addr constant [17 x i8] c"runtime error: '\00", align 1
@.str.3.21 = private unnamed_addr constant [15 x i8] c"' cannot hold \00", align 1
@.str.5.23 = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@.str.6.24 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat
@.bucle_arc_site = private unnamed_addr constant [18 x i8] c"ARC type registry\00", align 1
@str = private unnamed_addr constant [2 x i8] c")\00", align 1
@str.29 = private unnamed_addr constant [2 x i8] c"'\00", align 1
@str.30 = private unnamed_addr constant [10 x i8] c" elements\00", align 1

define noundef i32 @main() local_unnamed_addr {
entry:
  %0 = load i32, ptr @kPascalStringTypeId, align 4, !tbaa !7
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
  store i32 %count.i.i, ptr @kPascalStringTypeId, align 4, !tbaa !7
  br label %pascal_strings_init.exit

pascal_strings_init.exit:                         ; preds = %entry, %bucle_arc_register_type.exit.i
  %6 = alloca { i32, [17 x i8] }, align 8
  %7 = getelementptr inbounds nuw i8, ptr %6, i64 4
  %8 = alloca { i32, [5 x i8] }, align 8
  %9 = getelementptr inbounds nuw i8, ptr %8, i64 4
  store i8 0, ptr %9, align 4
  %10 = alloca { i32, [9 x i8] }, align 8
  %11 = getelementptr inbounds nuw i8, ptr %10, i64 4
  store i8 0, ptr %11, align 4
  %12 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 3)
  %13 = getelementptr inbounds nuw i8, ptr %12, i64 16
  %14 = load ptr, ptr %13, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(3) %14, ptr noundef nonnull align 1 dereferenceable(3) @.str.lit.44, i64 3, i1 false)
  %15 = load ptr, ptr %13, align 8, !tbaa !16
  %16 = getelementptr inbounds nuw i8, ptr %15, i64 3
  store i8 0, ptr %16, align 1, !tbaa !21
  store i64 3, ptr %12, align 8, !tbaa !22
  %hdr.i = getelementptr i8, ptr %12, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 8
  %rc1.i = add i64 %rc.i, -1
  store i64 %rc1.i, ptr %hdr.i, align 8
  %17 = icmp eq i64 %rc1.i, 0
  br i1 %17, label %do_free.i, label %bucle_fixed_string_copy.exit

do_free.i:                                        ; preds = %pascal_strings_init.exit
  %tidp.i = getelementptr i8, ptr %12, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %18 = add i32 %tid.i, -1
  %19 = icmp ult i32 %18, 63
  br i1 %19, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %20 = icmp eq ptr %desc.i, null
  br i1 %20, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %21 = icmp eq ptr %dtor.i, null
  br i1 %21, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %12)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @free(ptr %hdr.i)
  br label %bucle_fixed_string_copy.exit

bucle_fixed_string_copy.exit:                     ; preds = %skip_dtor.i, %pascal_strings_init.exit
  store i32 6513249, ptr %7, align 4
  %22 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 3)
  %23 = getelementptr inbounds nuw i8, ptr %22, i64 16
  %24 = load ptr, ptr %23, align 8, !tbaa !16
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(3) %24, ptr noundef nonnull readonly align 4 dereferenceable(3) %7, i64 3, i1 false)
  %25 = load ptr, ptr %23, align 8, !tbaa !16
  %26 = getelementptr inbounds nuw i8, ptr %25, i64 3
  store i8 0, ptr %26, align 1, !tbaa !21
  store i64 3, ptr %22, align 8, !tbaa !22
  %27 = load ptr, ptr %23, align 8, !tbaa !16
  %28 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.23, ptr noundef %27) #14
  %putchar.i = tail call i32 @putchar(i32 10)
  %29 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 2)
  %30 = getelementptr inbounds nuw i8, ptr %29, i64 16
  %31 = load ptr, ptr %30, align 8, !tbaa !16
  store i16 31096, ptr %31, align 1
  %32 = load ptr, ptr %30, align 8, !tbaa !16
  %33 = getelementptr inbounds nuw i8, ptr %32, i64 2
  store i8 0, ptr %33, align 1, !tbaa !21
  store i64 2, ptr %29, align 8, !tbaa !22
  %hdr.i15 = getelementptr i8, ptr %29, i64 -16
  %rc.i16 = load i64, ptr %hdr.i15, align 8
  %34 = icmp eq i64 %rc.i16, 0
  br i1 %34, label %do_free.i20, label %bucle_fixed_string_from_arc.exit

do_free.i20:                                      ; preds = %bucle_fixed_string_copy.exit
  %tidp.i21 = getelementptr i8, ptr %29, i64 -8
  %tid.i22 = load i32, ptr %tidp.i21, align 4
  %35 = add i32 %tid.i22, -1
  %36 = icmp ult i32 %35, 63
  br i1 %36, label %lookup_desc.i24, label %bucle_arc_release.exit32

lookup_desc.i24:                                  ; preds = %do_free.i20
  %idx.i25 = zext nneg i32 %tid.i22 to i64
  %slot.i26 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i25
  %desc.i27 = load ptr, ptr %slot.i26, align 8
  %37 = icmp eq ptr %desc.i27, null
  br i1 %37, label %bucle_arc_release.exit32, label %read_dtor.i28

read_dtor.i28:                                    ; preds = %lookup_desc.i24
  %dtorp.i29 = getelementptr inbounds nuw i8, ptr %desc.i27, i64 16
  %dtor.i30 = load ptr, ptr %dtorp.i29, align 8
  %38 = icmp eq ptr %dtor.i30, null
  br i1 %38, label %bucle_arc_release.exit32, label %call_dtor.i31

call_dtor.i31:                                    ; preds = %read_dtor.i28
  tail call void %dtor.i30(ptr nonnull %29)
  br label %bucle_arc_release.exit32

bucle_arc_release.exit32:                         ; preds = %do_free.i20, %lookup_desc.i24, %read_dtor.i28, %call_dtor.i31
  tail call void @free(ptr %hdr.i15)
  %.pre = load i64, ptr %29, align 8, !tbaa !22
  %39 = icmp sgt i64 %.pre, 4
  br i1 %39, label %40, label %bucle_fixed_string_from_arc.exit

40:                                               ; preds = %bucle_arc_release.exit32
  tail call fastcc void @bucle_fixed_string_capacity_error(i64 noundef %.pre, i64 noundef 4)
  unreachable

bucle_fixed_string_from_arc.exit:                 ; preds = %bucle_fixed_string_copy.exit, %bucle_arc_release.exit32
  %41 = phi i64 [ %.pre, %bucle_arc_release.exit32 ], [ 2, %bucle_fixed_string_copy.exit ]
  %42 = load ptr, ptr %30, align 8, !tbaa !16
  %43 = add nsw i64 %41, 1
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 4 %9, ptr align 1 %42, i64 %43, i1 false)
  %44 = and i64 %41, 4294967295
  %45 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %44)
  %46 = getelementptr inbounds nuw i8, ptr %45, i64 16
  %47 = load ptr, ptr %46, align 8, !tbaa !16
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %47, ptr nonnull readonly align 4 %9, i64 %44, i1 false)
  %48 = load ptr, ptr %46, align 8, !tbaa !16
  %49 = getelementptr inbounds nuw i8, ptr %48, i64 %44
  store i8 0, ptr %49, align 1, !tbaa !21
  store i64 %44, ptr %45, align 8, !tbaa !22
  %50 = load ptr, ptr %46, align 8, !tbaa !16
  %51 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.23, ptr noundef %50) #14
  %putchar.i33 = tail call i32 @putchar(i32 10)
  %52 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 4)
  %53 = getelementptr inbounds nuw i8, ptr %52, i64 16
  %54 = load ptr, ptr %53, align 8, !tbaa !16
  store i32 1684366707, ptr %54, align 1
  %55 = load ptr, ptr %53, align 8, !tbaa !16
  %56 = getelementptr inbounds nuw i8, ptr %55, i64 4
  store i8 0, ptr %56, align 1, !tbaa !21
  store i64 4, ptr %52, align 8, !tbaa !22
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(5) %11, ptr noundef nonnull align 1 dereferenceable(5) @.str.lit.68, i64 5, i1 false)
  %hdr.i34 = getelementptr i8, ptr %52, i64 -16
  %rc.i35 = load i64, ptr %hdr.i34, align 8
  %rc1.i36 = add i64 %rc.i35, -1
  store i64 %rc1.i36, ptr %hdr.i34, align 8
  %57 = icmp eq i64 %rc1.i36, 0
  br i1 %57, label %do_free.i37, label %bucle_arc_release.exit49

do_free.i37:                                      ; preds = %bucle_fixed_string_from_arc.exit
  %tidp.i38 = getelementptr i8, ptr %52, i64 -8
  %tid.i39 = load i32, ptr %tidp.i38, align 4
  %58 = add i32 %tid.i39, -1
  %59 = icmp ult i32 %58, 63
  br i1 %59, label %lookup_desc.i41, label %skip_dtor.i40

lookup_desc.i41:                                  ; preds = %do_free.i37
  %idx.i42 = zext nneg i32 %tid.i39 to i64
  %slot.i43 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i42
  %desc.i44 = load ptr, ptr %slot.i43, align 8
  %60 = icmp eq ptr %desc.i44, null
  br i1 %60, label %skip_dtor.i40, label %read_dtor.i45

read_dtor.i45:                                    ; preds = %lookup_desc.i41
  %dtorp.i46 = getelementptr inbounds nuw i8, ptr %desc.i44, i64 16
  %dtor.i47 = load ptr, ptr %dtorp.i46, align 8
  %61 = icmp eq ptr %dtor.i47, null
  br i1 %61, label %skip_dtor.i40, label %call_dtor.i48

call_dtor.i48:                                    ; preds = %read_dtor.i45
  tail call void %dtor.i47(ptr nonnull %52)
  br label %skip_dtor.i40

skip_dtor.i40:                                    ; preds = %call_dtor.i48, %read_dtor.i45, %lookup_desc.i41, %do_free.i37
  tail call void @free(ptr %hdr.i34)
  br label %bucle_arc_release.exit49

bucle_arc_release.exit49:                         ; preds = %bucle_fixed_string_from_arc.exit, %skip_dtor.i40
  %62 = load i64, ptr %29, align 8, !tbaa !22
  %63 = icmp sgt i64 %62, 8
  br i1 %63, label %64, label %bucle_fixed_string_from_arc.exit50

64:                                               ; preds = %bucle_arc_release.exit49
  tail call fastcc void @bucle_fixed_string_capacity_error(i64 noundef %62, i64 noundef 8)
  unreachable

bucle_fixed_string_from_arc.exit50:               ; preds = %bucle_arc_release.exit49
  %65 = load ptr, ptr %30, align 8, !tbaa !16
  %66 = add nsw i64 %62, 1
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 4 %11, ptr align 1 %65, i64 %66, i1 false)
  %67 = and i64 %62, 4294967295
  %68 = icmp samesign ugt i64 %67, 16
  br i1 %68, label %69, label %bucle_fixed_string_copy.exit51

69:                                               ; preds = %bucle_fixed_string_from_arc.exit50
  tail call fastcc void @bucle_fixed_string_capacity_error(i64 noundef %67, i64 noundef 16)
  unreachable

bucle_fixed_string_copy.exit51:                   ; preds = %bucle_fixed_string_from_arc.exit50
  %70 = add nuw nsw i64 %67, 1
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(1) %7, ptr noundef nonnull readonly align 4 dereferenceable(1) %11, i64 %70, i1 false)
  %71 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %67)
  %72 = getelementptr inbounds nuw i8, ptr %71, i64 16
  %73 = load ptr, ptr %72, align 8, !tbaa !16
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %73, ptr nonnull readonly align 4 %7, i64 %67, i1 false)
  %74 = load ptr, ptr %72, align 8, !tbaa !16
  %75 = getelementptr inbounds nuw i8, ptr %74, i64 %67
  store i8 0, ptr %75, align 1, !tbaa !21
  store i64 %67, ptr %71, align 8, !tbaa !22
  %hdr.i52 = getelementptr i8, ptr %22, i64 -16
  %rc.i53 = load i64, ptr %hdr.i52, align 4
  %rc1.i54 = add i64 %rc.i53, -1
  store i64 %rc1.i54, ptr %hdr.i52, align 4
  %76 = icmp eq i64 %rc1.i54, 0
  br i1 %76, label %do_free.i55, label %bucle_arc_release.exit67

do_free.i55:                                      ; preds = %bucle_fixed_string_copy.exit51
  %tidp.i56 = getelementptr i8, ptr %22, i64 -8
  %tid.i57 = load i32, ptr %tidp.i56, align 4
  %77 = add i32 %tid.i57, -1
  %78 = icmp ult i32 %77, 63
  br i1 %78, label %lookup_desc.i59, label %skip_dtor.i58

lookup_desc.i59:                                  ; preds = %do_free.i55
  %idx.i60 = zext nneg i32 %tid.i57 to i64
  %slot.i61 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i60
  %desc.i62 = load ptr, ptr %slot.i61, align 8
  %79 = icmp eq ptr %desc.i62, null
  br i1 %79, label %skip_dtor.i58, label %read_dtor.i63

read_dtor.i63:                                    ; preds = %lookup_desc.i59
  %dtorp.i64 = getelementptr inbounds nuw i8, ptr %desc.i62, i64 16
  %dtor.i65 = load ptr, ptr %dtorp.i64, align 8
  %80 = icmp eq ptr %dtor.i65, null
  br i1 %80, label %skip_dtor.i58, label %call_dtor.i66

call_dtor.i66:                                    ; preds = %read_dtor.i63
  tail call void %dtor.i65(ptr nonnull %22)
  br label %skip_dtor.i58

skip_dtor.i58:                                    ; preds = %call_dtor.i66, %read_dtor.i63, %lookup_desc.i59, %do_free.i55
  tail call void @free(ptr %hdr.i52)
  br label %bucle_arc_release.exit67

bucle_arc_release.exit67:                         ; preds = %bucle_fixed_string_copy.exit51, %skip_dtor.i58
  %81 = load ptr, ptr %72, align 8, !tbaa !16
  %82 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.23, ptr noundef %81) #14
  %putchar.i68 = tail call i32 @putchar(i32 10)
  %83 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 0)
  %84 = getelementptr inbounds nuw i8, ptr %83, i64 16
  %85 = load ptr, ptr %84, align 8, !tbaa !16
  store i8 0, ptr %85, align 1, !tbaa !21
  store i64 0, ptr %83, align 8, !tbaa !22
  %86 = load ptr, ptr %84, align 8, !tbaa !16
  %87 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.23, ptr noundef %86) #14
  %putchar.i69 = tail call i32 @putchar(i32 10)
  %hdr.i70 = getelementptr i8, ptr %71, i64 -16
  %rc.i71 = load i64, ptr %hdr.i70, align 8
  %rc1.i72 = add i64 %rc.i71, -1
  store i64 %rc1.i72, ptr %hdr.i70, align 8
  %88 = icmp eq i64 %rc1.i72, 0
  br i1 %88, label %do_free.i73, label %bucle_arc_release.exit85

do_free.i73:                                      ; preds = %bucle_arc_release.exit67
  %tidp.i74 = getelementptr i8, ptr %71, i64 -8
  %tid.i75 = load i32, ptr %tidp.i74, align 4
  %89 = add i32 %tid.i75, -1
  %90 = icmp ult i32 %89, 63
  br i1 %90, label %lookup_desc.i77, label %skip_dtor.i76

lookup_desc.i77:                                  ; preds = %do_free.i73
  %idx.i78 = zext nneg i32 %tid.i75 to i64
  %slot.i79 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i78
  %desc.i80 = load ptr, ptr %slot.i79, align 8
  %91 = icmp eq ptr %desc.i80, null
  br i1 %91, label %skip_dtor.i76, label %read_dtor.i81

read_dtor.i81:                                    ; preds = %lookup_desc.i77
  %dtorp.i82 = getelementptr inbounds nuw i8, ptr %desc.i80, i64 16
  %dtor.i83 = load ptr, ptr %dtorp.i82, align 8
  %92 = icmp eq ptr %dtor.i83, null
  br i1 %92, label %skip_dtor.i76, label %call_dtor.i84

call_dtor.i84:                                    ; preds = %read_dtor.i81
  tail call void %dtor.i83(ptr nonnull %71)
  br label %skip_dtor.i76

skip_dtor.i76:                                    ; preds = %call_dtor.i84, %read_dtor.i81, %lookup_desc.i77, %do_free.i73
  tail call void @free(ptr %hdr.i70)
  br label %bucle_arc_release.exit85

bucle_arc_release.exit85:                         ; preds = %bucle_arc_release.exit67, %skip_dtor.i76
  %rc.i87 = load i64, ptr %hdr.i15, align 4
  %rc1.i88 = add i64 %rc.i87, -1
  store i64 %rc1.i88, ptr %hdr.i15, align 4
  %93 = icmp eq i64 %rc1.i88, 0
  br i1 %93, label %do_free.i89, label %bucle_arc_release.exit101

do_free.i89:                                      ; preds = %bucle_arc_release.exit85
  %tidp.i90 = getelementptr i8, ptr %29, i64 -8
  %tid.i91 = load i32, ptr %tidp.i90, align 4
  %94 = add i32 %tid.i91, -1
  %95 = icmp ult i32 %94, 63
  br i1 %95, label %lookup_desc.i93, label %skip_dtor.i92

lookup_desc.i93:                                  ; preds = %do_free.i89
  %idx.i94 = zext nneg i32 %tid.i91 to i64
  %slot.i95 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i94
  %desc.i96 = load ptr, ptr %slot.i95, align 8
  %96 = icmp eq ptr %desc.i96, null
  br i1 %96, label %skip_dtor.i92, label %read_dtor.i97

read_dtor.i97:                                    ; preds = %lookup_desc.i93
  %dtorp.i98 = getelementptr inbounds nuw i8, ptr %desc.i96, i64 16
  %dtor.i99 = load ptr, ptr %dtorp.i98, align 8
  %97 = icmp eq ptr %dtor.i99, null
  br i1 %97, label %skip_dtor.i92, label %call_dtor.i100

call_dtor.i100:                                   ; preds = %read_dtor.i97
  tail call void %dtor.i99(ptr nonnull %29)
  br label %skip_dtor.i92

skip_dtor.i92:                                    ; preds = %call_dtor.i100, %read_dtor.i97, %lookup_desc.i93, %do_free.i89
  tail call void @free(ptr %hdr.i15)
  br label %bucle_arc_release.exit101

bucle_arc_release.exit101:                        ; preds = %bucle_arc_release.exit85, %skip_dtor.i92
  %hdr.i102 = getelementptr i8, ptr %83, i64 -16
  %rc.i103 = load i64, ptr %hdr.i102, align 4
  %rc1.i104 = add i64 %rc.i103, -1
  store i64 %rc1.i104, ptr %hdr.i102, align 4
  %98 = icmp eq i64 %rc1.i104, 0
  br i1 %98, label %do_free.i105, label %bucle_arc_release.exit117

do_free.i105:                                     ; preds = %bucle_arc_release.exit101
  %tidp.i106 = getelementptr i8, ptr %83, i64 -8
  %tid.i107 = load i32, ptr %tidp.i106, align 4
  %99 = add i32 %tid.i107, -1
  %100 = icmp ult i32 %99, 63
  br i1 %100, label %lookup_desc.i109, label %skip_dtor.i108

lookup_desc.i109:                                 ; preds = %do_free.i105
  %idx.i110 = zext nneg i32 %tid.i107 to i64
  %slot.i111 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i110
  %desc.i112 = load ptr, ptr %slot.i111, align 8
  %101 = icmp eq ptr %desc.i112, null
  br i1 %101, label %skip_dtor.i108, label %read_dtor.i113

read_dtor.i113:                                   ; preds = %lookup_desc.i109
  %dtorp.i114 = getelementptr inbounds nuw i8, ptr %desc.i112, i64 16
  %dtor.i115 = load ptr, ptr %dtorp.i114, align 8
  %102 = icmp eq ptr %dtor.i115, null
  br i1 %102, label %skip_dtor.i108, label %call_dtor.i116

call_dtor.i116:                                   ; preds = %read_dtor.i113
  tail call void %dtor.i115(ptr nonnull %83)
  br label %skip_dtor.i108

skip_dtor.i108:                                   ; preds = %call_dtor.i116, %read_dtor.i113, %lookup_desc.i109, %do_free.i105
  tail call void @free(ptr %hdr.i102)
  br label %bucle_arc_release.exit117

bucle_arc_release.exit117:                        ; preds = %bucle_arc_release.exit101, %skip_dtor.i108
  %hdr.i118 = getelementptr i8, ptr %45, i64 -16
  %rc.i119 = load i64, ptr %hdr.i118, align 4
  %rc1.i120 = add i64 %rc.i119, -1
  store i64 %rc1.i120, ptr %hdr.i118, align 4
  %103 = icmp eq i64 %rc1.i120, 0
  br i1 %103, label %do_free.i121, label %bucle_arc_release.exit133

do_free.i121:                                     ; preds = %bucle_arc_release.exit117
  %tidp.i122 = getelementptr i8, ptr %45, i64 -8
  %tid.i123 = load i32, ptr %tidp.i122, align 4
  %104 = add i32 %tid.i123, -1
  %105 = icmp ult i32 %104, 63
  br i1 %105, label %lookup_desc.i125, label %skip_dtor.i124

lookup_desc.i125:                                 ; preds = %do_free.i121
  %idx.i126 = zext nneg i32 %tid.i123 to i64
  %slot.i127 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i126
  %desc.i128 = load ptr, ptr %slot.i127, align 8
  %106 = icmp eq ptr %desc.i128, null
  br i1 %106, label %skip_dtor.i124, label %read_dtor.i129

read_dtor.i129:                                   ; preds = %lookup_desc.i125
  %dtorp.i130 = getelementptr inbounds nuw i8, ptr %desc.i128, i64 16
  %dtor.i131 = load ptr, ptr %dtorp.i130, align 8
  %107 = icmp eq ptr %dtor.i131, null
  br i1 %107, label %skip_dtor.i124, label %call_dtor.i132

call_dtor.i132:                                   ; preds = %read_dtor.i129
  tail call void %dtor.i131(ptr nonnull %45)
  br label %skip_dtor.i124

skip_dtor.i124:                                   ; preds = %call_dtor.i132, %read_dtor.i129, %lookup_desc.i125, %do_free.i121
  tail call void @free(ptr %hdr.i118)
  br label %bucle_arc_release.exit133

bucle_arc_release.exit133:                        ; preds = %bucle_arc_release.exit117, %skip_dtor.i124
  ret i32 0
}

; Function Attrs: nofree nounwind
define void @write_newline() local_unnamed_addr #0 {
entry:
  %putchar = tail call i32 @putchar(i32 10)
  ret void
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

; Function Attrs: mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define internal void @pascal_string_arc_destructor(ptr noundef readonly captures(none) %0) #2 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !16
  tail call void @free(ptr noundef %3)
  ret void
}

; Function Attrs: mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local void @free(ptr allocptr noundef captures(none)) local_unnamed_addr #3

; Function Attrs: nofree nounwind uwtable
define dso_local void @pascal_strings_init() local_unnamed_addr #4 {
  %1 = load i32, ptr @kPascalStringTypeId, align 4, !tbaa !7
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
  store i32 %count.i, ptr @kPascalStringTypeId, align 4, !tbaa !7
  br label %7

7:                                                ; preds = %0, %bucle_arc_register_type.exit
  ret void
}

; Function Attrs: nofree nounwind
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

; Function Attrs: nofree nounwind uwtable
define internal fastcc nonnull ptr @pascal_string_alloc(i64 noundef %0) unnamed_addr #4 {
  %2 = load i32, ptr @kPascalStringTypeId, align 4, !tbaa !7
  %3 = icmp eq i32 %2, 0
  %count.i4.pre = load i32, ptr @bucle_arc_count, align 4
  br i1 %3, label %4, label %8

4:                                                ; preds = %1
  %5 = icmp ugt i32 %count.i4.pre, 63
  br i1 %5, label %registry_full.i, label %bucle_arc_register_type.exit

registry_full.i:                                  ; preds = %4
  %6 = sext i32 %count.i4.pre to i64
  tail call void @bucle_rt_extent_error(ptr nonnull @.bucle_arc_site, i64 %6)
  unreachable

bucle_arc_register_type.exit:                     ; preds = %4
  %idx.i = zext nneg i32 %count.i4.pre to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  store ptr @kPascalStringDesc, ptr %slot.i, align 8
  %7 = add nuw nsw i32 %count.i4.pre, 1
  store i32 %7, ptr @bucle_arc_count, align 4
  store i32 %count.i4.pre, ptr @kPascalStringTypeId, align 4, !tbaa !7
  br label %8

8:                                                ; preds = %1, %bucle_arc_register_type.exit
  %count.i4 = phi i32 [ %count.i4.pre, %1 ], [ %7, %bucle_arc_register_type.exit ]
  %9 = phi i32 [ %2, %1 ], [ %count.i4.pre, %bucle_arc_register_type.exit ]
  %10 = icmp eq i32 %9, 0
  %11 = icmp uge i32 %9, %count.i4
  %12 = or i1 %10, %11
  br i1 %12, label %bucle_arc_alloc.exit.thread, label %lookup.i

lookup.i:                                         ; preds = %8
  %idx.i5 = sext i32 %9 to i64
  %slot.i6 = getelementptr inbounds ptr, ptr @bucle_arc_registry, i64 %idx.i5
  %desc.i = load ptr, ptr %slot.i6, align 8
  %13 = icmp eq ptr %desc.i, null
  br i1 %13, label %bucle_arc_alloc.exit.thread, label %alloc.i

alloc.i:                                          ; preds = %lookup.i
  %szp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 8
  %psize.i = load i64, ptr %szp.i, align 4
  %total.i = add i64 %psize.i, 16
  %hdr.i = tail call ptr @malloc(i64 %total.i)
  %14 = icmp eq ptr %hdr.i, null
  br i1 %14, label %bucle_arc_alloc.exit.thread, label %bucle_arc_alloc.exit

bucle_arc_alloc.exit:                             ; preds = %alloc.i
  store i64 1, ptr %hdr.i, align 4
  %15 = getelementptr inbounds nuw i8, ptr %hdr.i, i64 8
  store i32 %9, ptr %15, align 4
  %16 = getelementptr inbounds nuw i8, ptr %hdr.i, i64 12
  store i32 0, ptr %16, align 4
  %payload.i = getelementptr i8, ptr %hdr.i, i64 16
  %17 = icmp eq ptr %payload.i, null
  br i1 %17, label %bucle_arc_alloc.exit.thread, label %18

bucle_arc_alloc.exit.thread:                      ; preds = %8, %lookup.i, %alloc.i, %bucle_arc_alloc.exit
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #14
  unreachable

18:                                               ; preds = %bucle_arc_alloc.exit
  store i64 0, ptr %payload.i, align 8, !tbaa !22
  %19 = getelementptr i8, ptr %hdr.i, i64 24
  store i64 %0, ptr %19, align 8, !tbaa !23
  %20 = add i64 %0, 1
  %21 = icmp slt i64 %20, 0
  br i1 %21, label %22, label %23

22:                                               ; preds = %18
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str, i64 noundef %20) #14
  unreachable

23:                                               ; preds = %18
  %24 = tail call i64 @llvm.umax.i64(i64 %20, i64 1)
  %25 = tail call ptr @malloc(i64 noundef %24) #15
  %26 = icmp eq ptr %25, null
  br i1 %26, label %27, label %28

27:                                               ; preds = %23
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #14
  unreachable

28:                                               ; preds = %23
  %29 = getelementptr i8, ptr %hdr.i, i64 32
  store ptr %25, ptr %29, align 8, !tbaa !16
  store i8 0, ptr %25, align 1, !tbaa !21
  ret ptr %payload.i
}

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem0: none, target_mem1: none)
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
define dso_local noundef nonnull ptr @pascal_string_from_literal(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #9 {
  %3 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %1)
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 16
  %5 = load ptr, ptr %4, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %5, ptr align 1 %0, i64 %1, i1 false)
  %6 = load ptr, ptr %4, align 8, !tbaa !16
  %7 = getelementptr inbounds i8, ptr %6, i64 %1
  store i8 0, ptr %7, align 1, !tbaa !21
  store i64 %1, ptr %3, align 8, !tbaa !22
  ret ptr %3
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #10

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local ptr @bucle_string_arc_data(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #11 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %6, label %3

3:                                                ; preds = %1
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %5 = load ptr, ptr %4, align 8, !tbaa !16
  br label %6

6:                                                ; preds = %1, %3
  %7 = phi ptr [ %5, %3 ], [ @kPascalEmptyStringData, %1 ]
  ret ptr %7
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @bucle_string_arc_length(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #11 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %5, label %3

3:                                                ; preds = %1
  %4 = load i64, ptr %0, align 8, !tbaa !22
  br label %5

5:                                                ; preds = %1, %3
  %6 = phi i64 [ %4, %3 ], [ 0, %1 ]
  ret i64 %6
}

; Function Attrs: nofree nounwind uwtable
define dso_local noundef nonnull ptr @bucle_string_arc_from_bytes(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #9 {
  %3 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %1)
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 16
  %5 = load ptr, ptr %4, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %5, ptr readonly align 1 %0, i64 %1, i1 false)
  %6 = load ptr, ptr %4, align 8, !tbaa !16
  %7 = getelementptr inbounds i8, ptr %6, i64 %1
  store i8 0, ptr %7, align 1, !tbaa !21
  store i64 %1, ptr %3, align 8, !tbaa !22
  ret ptr %3
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @write_cstr(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #9 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %6, label %3

3:                                                ; preds = %1
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %5 = load ptr, ptr %4, align 8, !tbaa !16
  br label %6

6:                                                ; preds = %1, %3
  %7 = phi ptr [ %5, %3 ], [ @kPascalEmptyStringData, %1 ]
  %8 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.23, ptr noundef %7) #14
  ret void
}

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #5

; Function Attrs: nofree nounwind uwtable
define dso_local void @bucle_fixed_string_init_literal(ptr noundef writeonly captures(none) %0, i64 noundef %1, ptr noundef readonly captures(none) %2, i64 noundef %3) local_unnamed_addr #9 {
  %5 = icmp sgt i64 %3, %1
  br i1 %5, label %6, label %7

6:                                                ; preds = %4
  tail call fastcc void @bucle_fixed_string_capacity_error(i64 noundef %3, i64 noundef %1)
  unreachable

7:                                                ; preds = %4
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 4
  %9 = add i64 %3, 1
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %8, ptr align 1 %2, i64 %9, i1 false)
  %10 = trunc i64 %3 to i32
  store i32 %10, ptr %0, align 4, !tbaa !7
  ret void
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define internal fastcc void @bucle_fixed_string_capacity_error(i64 noundef %0, i64 noundef %1) unnamed_addr #12 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.23, ptr noundef nonnull @.str.2.9) #14
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.24, i64 noundef %0) #14
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.23, ptr noundef nonnull @.str.3) #14
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.24, i64 noundef %1) #14
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #16
  unreachable
}

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #13

; Function Attrs: nofree nounwind uwtable
define dso_local void @bucle_fixed_string_copy(ptr noundef writeonly captures(none) %0, i64 noundef %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #9 {
  %4 = load i32, ptr %2, align 4, !tbaa !7
  %5 = zext i32 %4 to i64
  %6 = icmp slt i64 %1, %5
  br i1 %6, label %7, label %8

7:                                                ; preds = %3
  tail call fastcc void @bucle_fixed_string_capacity_error(i64 noundef %5, i64 noundef %1)
  unreachable

8:                                                ; preds = %3
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 4
  %10 = getelementptr inbounds nuw i8, ptr %2, i64 4
  %11 = add nuw nsw i64 %5, 1
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(1) %9, ptr noundef nonnull align 1 dereferenceable(1) %10, i64 %11, i1 false)
  store i32 %4, ptr %0, align 4, !tbaa !7
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @bucle_fixed_string_from_arc(ptr noundef writeonly captures(none) %0, i64 noundef %1, ptr noundef readonly captures(address_is_null) %2) local_unnamed_addr #9 {
  %4 = icmp eq ptr %2, null
  br i1 %4, label %bucle_string_arc_length.exit, label %bucle_string_arc_length.exit.thread

bucle_string_arc_length.exit:                     ; preds = %3
  %5 = icmp slt i64 %1, 0
  br i1 %5, label %8, label %bucle_string_arc_data.exit

bucle_string_arc_length.exit.thread:              ; preds = %3
  %6 = load i64, ptr %2, align 8, !tbaa !22
  %7 = icmp sgt i64 %6, %1
  br i1 %7, label %8, label %10

8:                                                ; preds = %bucle_string_arc_length.exit.thread, %bucle_string_arc_length.exit
  %9 = phi i64 [ %6, %bucle_string_arc_length.exit.thread ], [ 0, %bucle_string_arc_length.exit ]
  tail call fastcc void @bucle_fixed_string_capacity_error(i64 noundef %9, i64 noundef %1)
  unreachable

10:                                               ; preds = %bucle_string_arc_length.exit.thread
  %11 = getelementptr inbounds nuw i8, ptr %2, i64 16
  %12 = load ptr, ptr %11, align 8, !tbaa !16
  br label %bucle_string_arc_data.exit

bucle_string_arc_data.exit:                       ; preds = %bucle_string_arc_length.exit, %10
  %13 = phi i64 [ %6, %10 ], [ 0, %bucle_string_arc_length.exit ]
  %14 = phi ptr [ %12, %10 ], [ @kPascalEmptyStringData, %bucle_string_arc_length.exit ]
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 4
  %16 = add i64 %13, 1
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %15, ptr align 1 %14, i64 %16, i1 false)
  %17 = trunc i64 %13 to i32
  store i32 %17, ptr %0, align 4, !tbaa !7
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local noundef nonnull ptr @bucle_fixed_string_to_arc(ptr noundef readonly captures(none) %0) local_unnamed_addr #9 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 4
  %3 = load i32, ptr %0, align 4, !tbaa !7
  %4 = zext i32 %3 to i64
  %5 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %4)
  %6 = getelementptr inbounds nuw i8, ptr %5, i64 16
  %7 = load ptr, ptr %6, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %7, ptr nonnull readonly align 1 %2, i64 %4, i1 false)
  %8 = load ptr, ptr %6, align 8, !tbaa !16
  %9 = getelementptr inbounds nuw i8, ptr %8, i64 %4
  store i8 0, ptr %9, align 1, !tbaa !21
  store i64 %4, ptr %5, align 8, !tbaa !22
  ret ptr %5
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #12 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.23, ptr noundef nonnull @.str.18) #14
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.23, ptr noundef %0) #14
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.29)
  tail call void @exit(i32 noundef 1) #16
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #12 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.23, ptr noundef nonnull @.str.2.20) #14
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.23, ptr noundef %0) #14
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.23, ptr noundef nonnull @.str.3.21) #14
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.24, i64 noundef %1) #14
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.30)
  tail call void @exit(i32 noundef 1) #16
  unreachable
}

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #0

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #0

attributes #0 = { nofree nounwind }
attributes #1 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #3 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #4 = { nofree nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #5 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #6 = { mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem0: none, target_mem1: none) "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #7 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #8 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #9 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #10 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #11 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #12 = { cold nofree noreturn nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #13 = { nofree noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #14 = { nounwind }
attributes #15 = { allocsize(0) }
attributes #16 = { cold noreturn nounwind }

!llvm.dbg.cu = !{!0, !2, !4}
!llvm.ident = !{!6}
!llvm.errno.tbaa = !{!7}
!llvm.module.flags = !{!11, !12, !13, !14, !15}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "<repo>/languages/pascalli/runtime/pascalli_string_rt.c", directory: "<build>")
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "<repo>/src/compiler/backend/runtime/fragments/bucle_string_rt.c", directory: "<build>")
!4 = distinct !DICompileUnit(language: DW_LANG_C11, file: !5, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!5 = !DIFile(filename: "<repo>/src/compiler/backend/runtime/fragments/bucle_oom_rt.c", directory: "<build>")
!6 = !{!"clang version 22.1.8"}
!7 = !{!8, !8, i64 0}
!8 = !{!"int", !9, i64 0}
!9 = !{!"omnipotent char", !10, i64 0}
!10 = !{!"Simple C/C++ TBAA"}
!11 = !{i32 2, !"Debug Info Version", i32 3}
!12 = !{i32 1, !"wchar_size", i32 2}
!13 = !{i32 8, !"PIC Level", i32 2}
!14 = !{i32 7, !"uwtable", i32 2}
!15 = !{i32 1, !"MaxTLSAlign", i32 65536}
!16 = !{!17, !19, i64 16}
!17 = !{!"BucleString", !18, i64 0, !18, i64 8, !19, i64 16}
!18 = !{!"long long", !9, i64 0}
!19 = !{!"p1 omnipotent char", !20, i64 0}
!20 = !{!"any pointer", !9, i64 0}
!21 = !{!9, !9, i64 0}
!22 = !{!17, !18, i64 0}
!23 = !{!17, !18, i64 8}
