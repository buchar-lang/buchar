; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@__bucle.src.1.p = global [2 x ptr] zeroinitializer
@__bucle.src.1.q = global [2 x ptr] zeroinitializer
@__bucle.src.1.h = local_unnamed_addr global ptr null
@__bucle.src.1.i = local_unnamed_addr global i64 0
@.str.lit.44 = private unnamed_addr constant [4 x i8] c"ght\00", align 1
@.str.lit.76 = private unnamed_addr constant [4 x i8] c"ale\00", align 1
@.str.lit.90 = private unnamed_addr constant [4 x i8] c"per\00", align 1
@.str.lit.104 = private unnamed_addr constant [4 x i8] c"wer\00", align 1
@.str.lit.157 = private unnamed_addr constant [4 x i8] c"rth\00", align 1
@.str.lit.171 = private unnamed_addr constant [4 x i8] c"uth\00", align 1
@kPascalStringTypeId = internal unnamed_addr global i32 0, align 4
@kPascalStringDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str, i64 24, ptr @pascal_string_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str = private unnamed_addr constant [7 x i8] c"string\00", align 1
@kPascalEmptyStringData = internal global [1 x i8] zeroinitializer, align 1
@.str.11 = private unnamed_addr constant [34 x i8] c"runtime error: out of memory in '\00", align 1
@.str.3 = private unnamed_addr constant [15 x i8] c"' cannot hold \00", align 1
@.fmt.i64 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat
@.bucle_arc_site = private unnamed_addr constant [18 x i8] c"ARC type registry\00", align 1
@pool_current_page = internal unnamed_addr global [17 x ptr] zeroinitializer, align 16
@.str.18 = private unnamed_addr constant [5 x i8] c"free\00", align 1
@pool_empty_count = internal unnamed_addr global i32 0, align 4
@pool_empty_pages = internal unnamed_addr global ptr null, align 8
@.str.1.19 = private unnamed_addr constant [8 x i8] c"realloc\00", align 1
@pool_partial_pages = internal unnamed_addr global [17 x ptr] zeroinitializer, align 16
@.str.2.20 = private unnamed_addr constant [17 x i8] c"runtime error: '\00", align 1
@.str.4.22 = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@str = private unnamed_addr constant [2 x i8] c"'\00", align 1
@str.31 = private unnamed_addr constant [10 x i8] c" elements\00", align 1
@str.32 = private unnamed_addr constant [52 x i8] c"' of a block the program allocator did not allocate\00", align 1

; Function Attrs: uwtable
define noundef i32 @main() local_unnamed_addr #0 {
entry:
  %0 = alloca [2 x ptr], align 8
  %1 = alloca [2 x ptr], align 8
  %2 = alloca [2 x ptr], align 8
  %3 = alloca [2 x ptr], align 8
  %4 = alloca [2 x ptr], align 8
  %5 = alloca [2 x ptr], align 8
  %6 = alloca [2 x ptr], align 8
  %7 = alloca [2 x ptr], align 8
  %8 = alloca [2 x ptr], align 8
  %9 = alloca [2 x ptr], align 8
  %10 = load i32, ptr @kPascalStringTypeId, align 4, !tbaa !7
  %11 = icmp eq i32 %10, 0
  br i1 %11, label %12, label %pascal_strings_init.exit

12:                                               ; preds = %entry
  %count.i.i = load i32, ptr @bucle_arc_count, align 4
  %13 = icmp ugt i32 %count.i.i, 63
  br i1 %13, label %registry_full.i.i, label %bucle_arc_register_type.exit.i

registry_full.i.i:                                ; preds = %12
  %14 = sext i32 %count.i.i to i64
  tail call void @bucle_rt_extent_error(ptr nonnull @.bucle_arc_site, i64 %14)
  unreachable

bucle_arc_register_type.exit.i:                   ; preds = %12
  %idx.i.i = zext nneg i32 %count.i.i to i64
  %slot.i.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i
  store ptr @kPascalStringDesc, ptr %slot.i.i, align 8
  %15 = add nuw nsw i32 %count.i.i, 1
  store i32 %15, ptr @bucle_arc_count, align 4
  store i32 %count.i.i, ptr @kPascalStringTypeId, align 4, !tbaa !7
  br label %pascal_strings_init.exit

pascal_strings_init.exit:                         ; preds = %entry, %bucle_arc_register_type.exit.i
  store ptr @__bucle.src.11.wholenoargs, ptr @__bucle.src.1.h, align 8
  store i64 1, ptr @__bucle.src.1.i, align 8
  %16 = getelementptr inbounds nuw i8, ptr %4, i64 8
  %17 = getelementptr inbounds nuw i8, ptr %7, i64 8
  %18 = getelementptr inbounds nuw i8, ptr %8, i64 8
  %19 = getelementptr inbounds nuw i8, ptr %9, i64 8
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %21 = getelementptr inbounds nuw i8, ptr %1, i64 8
  br label %for.body1

for.body1:                                        ; preds = %pascal_strings_init.exit, %__bucle.src.5.local.exit
  %storemerge398 = phi i64 [ 1, %pascal_strings_init.exit ], [ %201, %__bucle.src.5.local.exit ]
  call fastcc void @__bucle.src.8.elements(ptr %2, i64 %storemerge398)
  %22 = load ptr, ptr @__bucle.src.1.p, align 8
  %23 = icmp eq ptr %22, null
  br i1 %23, label %bucle_arc_release.exit, label %do_release.i

do_release.i:                                     ; preds = %for.body1
  %hdr.i = getelementptr i8, ptr %22, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 4
  %rc1.i = add i64 %rc.i, -1
  store i64 %rc1.i, ptr %hdr.i, align 4
  %24 = icmp eq i64 %rc1.i, 0
  br i1 %24, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %do_release.i
  %tidp.i = getelementptr i8, ptr %22, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %25 = add i32 %tid.i, -1
  %26 = icmp ult i32 %25, 63
  br i1 %26, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %27 = icmp eq ptr %desc.i, null
  br i1 %27, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %28 = icmp eq ptr %dtor.i, null
  br i1 %28, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  call void %dtor.i(ptr nonnull %22)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  call void @bucle_pool_free(ptr %hdr.i)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %for.body1, %do_release.i, %skip_dtor.i
  %29 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.p, i64 8), align 8
  %30 = icmp eq ptr %29, null
  br i1 %30, label %bucle_arc_release.exit17, label %do_release.i1

do_release.i1:                                    ; preds = %bucle_arc_release.exit
  %hdr.i2 = getelementptr i8, ptr %29, i64 -16
  %rc.i3 = load i64, ptr %hdr.i2, align 4
  %rc1.i4 = add i64 %rc.i3, -1
  store i64 %rc1.i4, ptr %hdr.i2, align 4
  %31 = icmp eq i64 %rc1.i4, 0
  br i1 %31, label %do_free.i5, label %bucle_arc_release.exit17

do_free.i5:                                       ; preds = %do_release.i1
  %tidp.i6 = getelementptr i8, ptr %29, i64 -8
  %tid.i7 = load i32, ptr %tidp.i6, align 4
  %32 = add i32 %tid.i7, -1
  %33 = icmp ult i32 %32, 63
  br i1 %33, label %lookup_desc.i9, label %skip_dtor.i8

lookup_desc.i9:                                   ; preds = %do_free.i5
  %idx.i10 = zext nneg i32 %tid.i7 to i64
  %slot.i11 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i10
  %desc.i12 = load ptr, ptr %slot.i11, align 8
  %34 = icmp eq ptr %desc.i12, null
  br i1 %34, label %skip_dtor.i8, label %read_dtor.i13

read_dtor.i13:                                    ; preds = %lookup_desc.i9
  %dtorp.i14 = getelementptr inbounds nuw i8, ptr %desc.i12, i64 16
  %dtor.i15 = load ptr, ptr %dtorp.i14, align 8
  %35 = icmp eq ptr %dtor.i15, null
  br i1 %35, label %skip_dtor.i8, label %call_dtor.i16

call_dtor.i16:                                    ; preds = %read_dtor.i13
  call void %dtor.i15(ptr nonnull %29)
  br label %skip_dtor.i8

skip_dtor.i8:                                     ; preds = %call_dtor.i16, %read_dtor.i13, %lookup_desc.i9, %do_free.i5
  call void @bucle_pool_free(ptr %hdr.i2)
  br label %bucle_arc_release.exit17

bucle_arc_release.exit17:                         ; preds = %bucle_arc_release.exit, %do_release.i1, %skip_dtor.i8
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) @__bucle.src.1.p, ptr noundef nonnull align 8 dereferenceable(16) %2, i64 16, i1 false)
  call fastcc void @__bucle.src.4.show(ptr nonnull @__bucle.src.1.p)
  %36 = load i64, ptr @__bucle.src.1.i, align 8
  call fastcc void @__bucle.src.5.whole(ptr %3, i64 %36)
  %37 = load ptr, ptr @__bucle.src.1.p, align 8
  %38 = icmp eq ptr %37, null
  br i1 %38, label %bucle_arc_release.exit34, label %do_release.i18

do_release.i18:                                   ; preds = %bucle_arc_release.exit17
  %hdr.i19 = getelementptr i8, ptr %37, i64 -16
  %rc.i20 = load i64, ptr %hdr.i19, align 4
  %rc1.i21 = add i64 %rc.i20, -1
  store i64 %rc1.i21, ptr %hdr.i19, align 4
  %39 = icmp eq i64 %rc1.i21, 0
  br i1 %39, label %do_free.i22, label %bucle_arc_release.exit34

do_free.i22:                                      ; preds = %do_release.i18
  %tidp.i23 = getelementptr i8, ptr %37, i64 -8
  %tid.i24 = load i32, ptr %tidp.i23, align 4
  %40 = add i32 %tid.i24, -1
  %41 = icmp ult i32 %40, 63
  br i1 %41, label %lookup_desc.i26, label %skip_dtor.i25

lookup_desc.i26:                                  ; preds = %do_free.i22
  %idx.i27 = zext nneg i32 %tid.i24 to i64
  %slot.i28 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i27
  %desc.i29 = load ptr, ptr %slot.i28, align 8
  %42 = icmp eq ptr %desc.i29, null
  br i1 %42, label %skip_dtor.i25, label %read_dtor.i30

read_dtor.i30:                                    ; preds = %lookup_desc.i26
  %dtorp.i31 = getelementptr inbounds nuw i8, ptr %desc.i29, i64 16
  %dtor.i32 = load ptr, ptr %dtorp.i31, align 8
  %43 = icmp eq ptr %dtor.i32, null
  br i1 %43, label %skip_dtor.i25, label %call_dtor.i33

call_dtor.i33:                                    ; preds = %read_dtor.i30
  call void %dtor.i32(ptr nonnull %37)
  br label %skip_dtor.i25

skip_dtor.i25:                                    ; preds = %call_dtor.i33, %read_dtor.i30, %lookup_desc.i26, %do_free.i22
  call void @bucle_pool_free(ptr %hdr.i19)
  br label %bucle_arc_release.exit34

bucle_arc_release.exit34:                         ; preds = %bucle_arc_release.exit17, %do_release.i18, %skip_dtor.i25
  %44 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.p, i64 8), align 8
  %45 = icmp eq ptr %44, null
  br i1 %45, label %bucle_arc_release.exit51, label %do_release.i35

do_release.i35:                                   ; preds = %bucle_arc_release.exit34
  %hdr.i36 = getelementptr i8, ptr %44, i64 -16
  %rc.i37 = load i64, ptr %hdr.i36, align 4
  %rc1.i38 = add i64 %rc.i37, -1
  store i64 %rc1.i38, ptr %hdr.i36, align 4
  %46 = icmp eq i64 %rc1.i38, 0
  br i1 %46, label %do_free.i39, label %bucle_arc_release.exit51

do_free.i39:                                      ; preds = %do_release.i35
  %tidp.i40 = getelementptr i8, ptr %44, i64 -8
  %tid.i41 = load i32, ptr %tidp.i40, align 4
  %47 = add i32 %tid.i41, -1
  %48 = icmp ult i32 %47, 63
  br i1 %48, label %lookup_desc.i43, label %skip_dtor.i42

lookup_desc.i43:                                  ; preds = %do_free.i39
  %idx.i44 = zext nneg i32 %tid.i41 to i64
  %slot.i45 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i44
  %desc.i46 = load ptr, ptr %slot.i45, align 8
  %49 = icmp eq ptr %desc.i46, null
  br i1 %49, label %skip_dtor.i42, label %read_dtor.i47

read_dtor.i47:                                    ; preds = %lookup_desc.i43
  %dtorp.i48 = getelementptr inbounds nuw i8, ptr %desc.i46, i64 16
  %dtor.i49 = load ptr, ptr %dtorp.i48, align 8
  %50 = icmp eq ptr %dtor.i49, null
  br i1 %50, label %skip_dtor.i42, label %call_dtor.i50

call_dtor.i50:                                    ; preds = %read_dtor.i47
  call void %dtor.i49(ptr nonnull %44)
  br label %skip_dtor.i42

skip_dtor.i42:                                    ; preds = %call_dtor.i50, %read_dtor.i47, %lookup_desc.i43, %do_free.i39
  call void @bucle_pool_free(ptr %hdr.i36)
  br label %bucle_arc_release.exit51

bucle_arc_release.exit51:                         ; preds = %bucle_arc_release.exit34, %do_release.i35, %skip_dtor.i42
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) @__bucle.src.1.p, ptr noundef nonnull align 8 dereferenceable(16) %3, i64 16, i1 false)
  call fastcc void @__bucle.src.4.show(ptr nonnull @__bucle.src.1.p)
  %51 = load i64, ptr @__bucle.src.1.i, align 8
  call fastcc void @__bucle.src.8.elements(ptr %4, i64 %51)
  call fastcc void @__bucle.src.4.show(ptr nonnull %4)
  %52 = load ptr, ptr %4, align 8
  %53 = icmp eq ptr %52, null
  br i1 %53, label %bucle_arc_release.exit68, label %do_release.i52

do_release.i52:                                   ; preds = %bucle_arc_release.exit51
  %hdr.i53 = getelementptr i8, ptr %52, i64 -16
  %rc.i54 = load i64, ptr %hdr.i53, align 4
  %rc1.i55 = add i64 %rc.i54, -1
  store i64 %rc1.i55, ptr %hdr.i53, align 4
  %54 = icmp eq i64 %rc1.i55, 0
  br i1 %54, label %do_free.i56, label %bucle_arc_release.exit68

do_free.i56:                                      ; preds = %do_release.i52
  %tidp.i57 = getelementptr i8, ptr %52, i64 -8
  %tid.i58 = load i32, ptr %tidp.i57, align 4
  %55 = add i32 %tid.i58, -1
  %56 = icmp ult i32 %55, 63
  br i1 %56, label %lookup_desc.i60, label %skip_dtor.i59

lookup_desc.i60:                                  ; preds = %do_free.i56
  %idx.i61 = zext nneg i32 %tid.i58 to i64
  %slot.i62 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i61
  %desc.i63 = load ptr, ptr %slot.i62, align 8
  %57 = icmp eq ptr %desc.i63, null
  br i1 %57, label %skip_dtor.i59, label %read_dtor.i64

read_dtor.i64:                                    ; preds = %lookup_desc.i60
  %dtorp.i65 = getelementptr inbounds nuw i8, ptr %desc.i63, i64 16
  %dtor.i66 = load ptr, ptr %dtorp.i65, align 8
  %58 = icmp eq ptr %dtor.i66, null
  br i1 %58, label %skip_dtor.i59, label %call_dtor.i67

call_dtor.i67:                                    ; preds = %read_dtor.i64
  call void %dtor.i66(ptr nonnull %52)
  br label %skip_dtor.i59

skip_dtor.i59:                                    ; preds = %call_dtor.i67, %read_dtor.i64, %lookup_desc.i60, %do_free.i56
  call void @bucle_pool_free(ptr %hdr.i53)
  br label %bucle_arc_release.exit68

bucle_arc_release.exit68:                         ; preds = %bucle_arc_release.exit51, %do_release.i52, %skip_dtor.i59
  %59 = load ptr, ptr %16, align 8
  %60 = icmp eq ptr %59, null
  br i1 %60, label %bucle_arc_release.exit85, label %do_release.i69

do_release.i69:                                   ; preds = %bucle_arc_release.exit68
  %hdr.i70 = getelementptr i8, ptr %59, i64 -16
  %rc.i71 = load i64, ptr %hdr.i70, align 4
  %rc1.i72 = add i64 %rc.i71, -1
  store i64 %rc1.i72, ptr %hdr.i70, align 4
  %61 = icmp eq i64 %rc1.i72, 0
  br i1 %61, label %do_free.i73, label %bucle_arc_release.exit85

do_free.i73:                                      ; preds = %do_release.i69
  %tidp.i74 = getelementptr i8, ptr %59, i64 -8
  %tid.i75 = load i32, ptr %tidp.i74, align 4
  %62 = add i32 %tid.i75, -1
  %63 = icmp ult i32 %62, 63
  br i1 %63, label %lookup_desc.i77, label %skip_dtor.i76

lookup_desc.i77:                                  ; preds = %do_free.i73
  %idx.i78 = zext nneg i32 %tid.i75 to i64
  %slot.i79 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i78
  %desc.i80 = load ptr, ptr %slot.i79, align 8
  %64 = icmp eq ptr %desc.i80, null
  br i1 %64, label %skip_dtor.i76, label %read_dtor.i81

read_dtor.i81:                                    ; preds = %lookup_desc.i77
  %dtorp.i82 = getelementptr inbounds nuw i8, ptr %desc.i80, i64 16
  %dtor.i83 = load ptr, ptr %dtorp.i82, align 8
  %65 = icmp eq ptr %dtor.i83, null
  br i1 %65, label %skip_dtor.i76, label %call_dtor.i84

call_dtor.i84:                                    ; preds = %read_dtor.i81
  call void %dtor.i83(ptr nonnull %59)
  br label %skip_dtor.i76

skip_dtor.i76:                                    ; preds = %call_dtor.i84, %read_dtor.i81, %lookup_desc.i77, %do_free.i73
  call void @bucle_pool_free(ptr %hdr.i70)
  br label %bucle_arc_release.exit85

bucle_arc_release.exit85:                         ; preds = %bucle_arc_release.exit68, %do_release.i69, %skip_dtor.i76
  call fastcc void @__bucle.src.14.elementsnoargs(ptr %5)
  %66 = load ptr, ptr @__bucle.src.1.q, align 8
  %67 = icmp eq ptr %66, null
  br i1 %67, label %bucle_arc_release.exit102, label %do_release.i86

do_release.i86:                                   ; preds = %bucle_arc_release.exit85
  %hdr.i87 = getelementptr i8, ptr %66, i64 -16
  %rc.i88 = load i64, ptr %hdr.i87, align 4
  %rc1.i89 = add i64 %rc.i88, -1
  store i64 %rc1.i89, ptr %hdr.i87, align 4
  %68 = icmp eq i64 %rc1.i89, 0
  br i1 %68, label %do_free.i90, label %bucle_arc_release.exit102

do_free.i90:                                      ; preds = %do_release.i86
  %tidp.i91 = getelementptr i8, ptr %66, i64 -8
  %tid.i92 = load i32, ptr %tidp.i91, align 4
  %69 = add i32 %tid.i92, -1
  %70 = icmp ult i32 %69, 63
  br i1 %70, label %lookup_desc.i94, label %skip_dtor.i93

lookup_desc.i94:                                  ; preds = %do_free.i90
  %idx.i95 = zext nneg i32 %tid.i92 to i64
  %slot.i96 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i95
  %desc.i97 = load ptr, ptr %slot.i96, align 8
  %71 = icmp eq ptr %desc.i97, null
  br i1 %71, label %skip_dtor.i93, label %read_dtor.i98

read_dtor.i98:                                    ; preds = %lookup_desc.i94
  %dtorp.i99 = getelementptr inbounds nuw i8, ptr %desc.i97, i64 16
  %dtor.i100 = load ptr, ptr %dtorp.i99, align 8
  %72 = icmp eq ptr %dtor.i100, null
  br i1 %72, label %skip_dtor.i93, label %call_dtor.i101

call_dtor.i101:                                   ; preds = %read_dtor.i98
  call void %dtor.i100(ptr nonnull %66)
  br label %skip_dtor.i93

skip_dtor.i93:                                    ; preds = %call_dtor.i101, %read_dtor.i98, %lookup_desc.i94, %do_free.i90
  call void @bucle_pool_free(ptr %hdr.i87)
  br label %bucle_arc_release.exit102

bucle_arc_release.exit102:                        ; preds = %bucle_arc_release.exit85, %do_release.i86, %skip_dtor.i93
  %73 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.q, i64 8), align 8
  %74 = icmp eq ptr %73, null
  br i1 %74, label %bucle_arc_release.exit119, label %do_release.i103

do_release.i103:                                  ; preds = %bucle_arc_release.exit102
  %hdr.i104 = getelementptr i8, ptr %73, i64 -16
  %rc.i105 = load i64, ptr %hdr.i104, align 4
  %rc1.i106 = add i64 %rc.i105, -1
  store i64 %rc1.i106, ptr %hdr.i104, align 4
  %75 = icmp eq i64 %rc1.i106, 0
  br i1 %75, label %do_free.i107, label %bucle_arc_release.exit119

do_free.i107:                                     ; preds = %do_release.i103
  %tidp.i108 = getelementptr i8, ptr %73, i64 -8
  %tid.i109 = load i32, ptr %tidp.i108, align 4
  %76 = add i32 %tid.i109, -1
  %77 = icmp ult i32 %76, 63
  br i1 %77, label %lookup_desc.i111, label %skip_dtor.i110

lookup_desc.i111:                                 ; preds = %do_free.i107
  %idx.i112 = zext nneg i32 %tid.i109 to i64
  %slot.i113 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i112
  %desc.i114 = load ptr, ptr %slot.i113, align 8
  %78 = icmp eq ptr %desc.i114, null
  br i1 %78, label %skip_dtor.i110, label %read_dtor.i115

read_dtor.i115:                                   ; preds = %lookup_desc.i111
  %dtorp.i116 = getelementptr inbounds nuw i8, ptr %desc.i114, i64 16
  %dtor.i117 = load ptr, ptr %dtorp.i116, align 8
  %79 = icmp eq ptr %dtor.i117, null
  br i1 %79, label %skip_dtor.i110, label %call_dtor.i118

call_dtor.i118:                                   ; preds = %read_dtor.i115
  call void %dtor.i117(ptr nonnull %73)
  br label %skip_dtor.i110

skip_dtor.i110:                                   ; preds = %call_dtor.i118, %read_dtor.i115, %lookup_desc.i111, %do_free.i107
  call void @bucle_pool_free(ptr %hdr.i104)
  br label %bucle_arc_release.exit119

bucle_arc_release.exit119:                        ; preds = %bucle_arc_release.exit102, %do_release.i103, %skip_dtor.i110
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) @__bucle.src.1.q, ptr noundef nonnull align 8 dereferenceable(16) %5, i64 16, i1 false)
  call fastcc void @__bucle.src.4.show(ptr nonnull @__bucle.src.1.q)
  call void @__bucle.src.11.wholenoargs(ptr nonnull %6)
  %80 = load ptr, ptr @__bucle.src.1.q, align 8
  %81 = icmp eq ptr %80, null
  br i1 %81, label %bucle_arc_release.exit136, label %do_release.i120

do_release.i120:                                  ; preds = %bucle_arc_release.exit119
  %hdr.i121 = getelementptr i8, ptr %80, i64 -16
  %rc.i122 = load i64, ptr %hdr.i121, align 4
  %rc1.i123 = add i64 %rc.i122, -1
  store i64 %rc1.i123, ptr %hdr.i121, align 4
  %82 = icmp eq i64 %rc1.i123, 0
  br i1 %82, label %do_free.i124, label %bucle_arc_release.exit136

do_free.i124:                                     ; preds = %do_release.i120
  %tidp.i125 = getelementptr i8, ptr %80, i64 -8
  %tid.i126 = load i32, ptr %tidp.i125, align 4
  %83 = add i32 %tid.i126, -1
  %84 = icmp ult i32 %83, 63
  br i1 %84, label %lookup_desc.i128, label %skip_dtor.i127

lookup_desc.i128:                                 ; preds = %do_free.i124
  %idx.i129 = zext nneg i32 %tid.i126 to i64
  %slot.i130 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i129
  %desc.i131 = load ptr, ptr %slot.i130, align 8
  %85 = icmp eq ptr %desc.i131, null
  br i1 %85, label %skip_dtor.i127, label %read_dtor.i132

read_dtor.i132:                                   ; preds = %lookup_desc.i128
  %dtorp.i133 = getelementptr inbounds nuw i8, ptr %desc.i131, i64 16
  %dtor.i134 = load ptr, ptr %dtorp.i133, align 8
  %86 = icmp eq ptr %dtor.i134, null
  br i1 %86, label %skip_dtor.i127, label %call_dtor.i135

call_dtor.i135:                                   ; preds = %read_dtor.i132
  call void %dtor.i134(ptr nonnull %80)
  br label %skip_dtor.i127

skip_dtor.i127:                                   ; preds = %call_dtor.i135, %read_dtor.i132, %lookup_desc.i128, %do_free.i124
  call void @bucle_pool_free(ptr %hdr.i121)
  br label %bucle_arc_release.exit136

bucle_arc_release.exit136:                        ; preds = %bucle_arc_release.exit119, %do_release.i120, %skip_dtor.i127
  %87 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.q, i64 8), align 8
  %88 = icmp eq ptr %87, null
  br i1 %88, label %bucle_arc_release.exit153, label %do_release.i137

do_release.i137:                                  ; preds = %bucle_arc_release.exit136
  %hdr.i138 = getelementptr i8, ptr %87, i64 -16
  %rc.i139 = load i64, ptr %hdr.i138, align 4
  %rc1.i140 = add i64 %rc.i139, -1
  store i64 %rc1.i140, ptr %hdr.i138, align 4
  %89 = icmp eq i64 %rc1.i140, 0
  br i1 %89, label %do_free.i141, label %bucle_arc_release.exit153

do_free.i141:                                     ; preds = %do_release.i137
  %tidp.i142 = getelementptr i8, ptr %87, i64 -8
  %tid.i143 = load i32, ptr %tidp.i142, align 4
  %90 = add i32 %tid.i143, -1
  %91 = icmp ult i32 %90, 63
  br i1 %91, label %lookup_desc.i145, label %skip_dtor.i144

lookup_desc.i145:                                 ; preds = %do_free.i141
  %idx.i146 = zext nneg i32 %tid.i143 to i64
  %slot.i147 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i146
  %desc.i148 = load ptr, ptr %slot.i147, align 8
  %92 = icmp eq ptr %desc.i148, null
  br i1 %92, label %skip_dtor.i144, label %read_dtor.i149

read_dtor.i149:                                   ; preds = %lookup_desc.i145
  %dtorp.i150 = getelementptr inbounds nuw i8, ptr %desc.i148, i64 16
  %dtor.i151 = load ptr, ptr %dtorp.i150, align 8
  %93 = icmp eq ptr %dtor.i151, null
  br i1 %93, label %skip_dtor.i144, label %call_dtor.i152

call_dtor.i152:                                   ; preds = %read_dtor.i149
  call void %dtor.i151(ptr nonnull %87)
  br label %skip_dtor.i144

skip_dtor.i144:                                   ; preds = %call_dtor.i152, %read_dtor.i149, %lookup_desc.i145, %do_free.i141
  call void @bucle_pool_free(ptr %hdr.i138)
  br label %bucle_arc_release.exit153

bucle_arc_release.exit153:                        ; preds = %bucle_arc_release.exit136, %do_release.i137, %skip_dtor.i144
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) @__bucle.src.1.q, ptr noundef nonnull align 8 dereferenceable(16) %6, i64 16, i1 false)
  call fastcc void @__bucle.src.4.show(ptr nonnull @__bucle.src.1.q)
  call void @__bucle.src.11.wholenoargs(ptr nonnull %7)
  call fastcc void @__bucle.src.4.show(ptr nonnull %7)
  %94 = load ptr, ptr %7, align 8
  %95 = icmp eq ptr %94, null
  br i1 %95, label %bucle_arc_release.exit170, label %do_release.i154

do_release.i154:                                  ; preds = %bucle_arc_release.exit153
  %hdr.i155 = getelementptr i8, ptr %94, i64 -16
  %rc.i156 = load i64, ptr %hdr.i155, align 4
  %rc1.i157 = add i64 %rc.i156, -1
  store i64 %rc1.i157, ptr %hdr.i155, align 4
  %96 = icmp eq i64 %rc1.i157, 0
  br i1 %96, label %do_free.i158, label %bucle_arc_release.exit170

do_free.i158:                                     ; preds = %do_release.i154
  %tidp.i159 = getelementptr i8, ptr %94, i64 -8
  %tid.i160 = load i32, ptr %tidp.i159, align 4
  %97 = add i32 %tid.i160, -1
  %98 = icmp ult i32 %97, 63
  br i1 %98, label %lookup_desc.i162, label %skip_dtor.i161

lookup_desc.i162:                                 ; preds = %do_free.i158
  %idx.i163 = zext nneg i32 %tid.i160 to i64
  %slot.i164 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i163
  %desc.i165 = load ptr, ptr %slot.i164, align 8
  %99 = icmp eq ptr %desc.i165, null
  br i1 %99, label %skip_dtor.i161, label %read_dtor.i166

read_dtor.i166:                                   ; preds = %lookup_desc.i162
  %dtorp.i167 = getelementptr inbounds nuw i8, ptr %desc.i165, i64 16
  %dtor.i168 = load ptr, ptr %dtorp.i167, align 8
  %100 = icmp eq ptr %dtor.i168, null
  br i1 %100, label %skip_dtor.i161, label %call_dtor.i169

call_dtor.i169:                                   ; preds = %read_dtor.i166
  call void %dtor.i168(ptr nonnull %94)
  br label %skip_dtor.i161

skip_dtor.i161:                                   ; preds = %call_dtor.i169, %read_dtor.i166, %lookup_desc.i162, %do_free.i158
  call void @bucle_pool_free(ptr %hdr.i155)
  br label %bucle_arc_release.exit170

bucle_arc_release.exit170:                        ; preds = %bucle_arc_release.exit153, %do_release.i154, %skip_dtor.i161
  %101 = load ptr, ptr %17, align 8
  %102 = icmp eq ptr %101, null
  br i1 %102, label %bucle_arc_release.exit187, label %do_release.i171

do_release.i171:                                  ; preds = %bucle_arc_release.exit170
  %hdr.i172 = getelementptr i8, ptr %101, i64 -16
  %rc.i173 = load i64, ptr %hdr.i172, align 4
  %rc1.i174 = add i64 %rc.i173, -1
  store i64 %rc1.i174, ptr %hdr.i172, align 4
  %103 = icmp eq i64 %rc1.i174, 0
  br i1 %103, label %do_free.i175, label %bucle_arc_release.exit187

do_free.i175:                                     ; preds = %do_release.i171
  %tidp.i176 = getelementptr i8, ptr %101, i64 -8
  %tid.i177 = load i32, ptr %tidp.i176, align 4
  %104 = add i32 %tid.i177, -1
  %105 = icmp ult i32 %104, 63
  br i1 %105, label %lookup_desc.i179, label %skip_dtor.i178

lookup_desc.i179:                                 ; preds = %do_free.i175
  %idx.i180 = zext nneg i32 %tid.i177 to i64
  %slot.i181 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i180
  %desc.i182 = load ptr, ptr %slot.i181, align 8
  %106 = icmp eq ptr %desc.i182, null
  br i1 %106, label %skip_dtor.i178, label %read_dtor.i183

read_dtor.i183:                                   ; preds = %lookup_desc.i179
  %dtorp.i184 = getelementptr inbounds nuw i8, ptr %desc.i182, i64 16
  %dtor.i185 = load ptr, ptr %dtorp.i184, align 8
  %107 = icmp eq ptr %dtor.i185, null
  br i1 %107, label %skip_dtor.i178, label %call_dtor.i186

call_dtor.i186:                                   ; preds = %read_dtor.i183
  call void %dtor.i185(ptr nonnull %101)
  br label %skip_dtor.i178

skip_dtor.i178:                                   ; preds = %call_dtor.i186, %read_dtor.i183, %lookup_desc.i179, %do_free.i175
  call void @bucle_pool_free(ptr %hdr.i172)
  br label %bucle_arc_release.exit187

bucle_arc_release.exit187:                        ; preds = %bucle_arc_release.exit170, %do_release.i171, %skip_dtor.i178
  %108 = load ptr, ptr @__bucle.src.1.h, align 8
  call void %108(ptr nonnull %8)
  %109 = load ptr, ptr @__bucle.src.1.p, align 8
  %110 = icmp eq ptr %109, null
  br i1 %110, label %bucle_arc_release.exit204, label %do_release.i188

do_release.i188:                                  ; preds = %bucle_arc_release.exit187
  %hdr.i189 = getelementptr i8, ptr %109, i64 -16
  %rc.i190 = load i64, ptr %hdr.i189, align 4
  %rc1.i191 = add i64 %rc.i190, -1
  store i64 %rc1.i191, ptr %hdr.i189, align 4
  %111 = icmp eq i64 %rc1.i191, 0
  br i1 %111, label %do_free.i192, label %bucle_arc_release.exit204

do_free.i192:                                     ; preds = %do_release.i188
  %tidp.i193 = getelementptr i8, ptr %109, i64 -8
  %tid.i194 = load i32, ptr %tidp.i193, align 4
  %112 = add i32 %tid.i194, -1
  %113 = icmp ult i32 %112, 63
  br i1 %113, label %lookup_desc.i196, label %skip_dtor.i195

lookup_desc.i196:                                 ; preds = %do_free.i192
  %idx.i197 = zext nneg i32 %tid.i194 to i64
  %slot.i198 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i197
  %desc.i199 = load ptr, ptr %slot.i198, align 8
  %114 = icmp eq ptr %desc.i199, null
  br i1 %114, label %skip_dtor.i195, label %read_dtor.i200

read_dtor.i200:                                   ; preds = %lookup_desc.i196
  %dtorp.i201 = getelementptr inbounds nuw i8, ptr %desc.i199, i64 16
  %dtor.i202 = load ptr, ptr %dtorp.i201, align 8
  %115 = icmp eq ptr %dtor.i202, null
  br i1 %115, label %skip_dtor.i195, label %call_dtor.i203

call_dtor.i203:                                   ; preds = %read_dtor.i200
  call void %dtor.i202(ptr nonnull %109)
  br label %skip_dtor.i195

skip_dtor.i195:                                   ; preds = %call_dtor.i203, %read_dtor.i200, %lookup_desc.i196, %do_free.i192
  call void @bucle_pool_free(ptr %hdr.i189)
  br label %bucle_arc_release.exit204

bucle_arc_release.exit204:                        ; preds = %bucle_arc_release.exit187, %do_release.i188, %skip_dtor.i195
  %116 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.p, i64 8), align 8
  %117 = icmp eq ptr %116, null
  br i1 %117, label %bucle_arc_release.exit221, label %do_release.i205

do_release.i205:                                  ; preds = %bucle_arc_release.exit204
  %hdr.i206 = getelementptr i8, ptr %116, i64 -16
  %rc.i207 = load i64, ptr %hdr.i206, align 4
  %rc1.i208 = add i64 %rc.i207, -1
  store i64 %rc1.i208, ptr %hdr.i206, align 4
  %118 = icmp eq i64 %rc1.i208, 0
  br i1 %118, label %do_free.i209, label %bucle_arc_release.exit221

do_free.i209:                                     ; preds = %do_release.i205
  %tidp.i210 = getelementptr i8, ptr %116, i64 -8
  %tid.i211 = load i32, ptr %tidp.i210, align 4
  %119 = add i32 %tid.i211, -1
  %120 = icmp ult i32 %119, 63
  br i1 %120, label %lookup_desc.i213, label %skip_dtor.i212

lookup_desc.i213:                                 ; preds = %do_free.i209
  %idx.i214 = zext nneg i32 %tid.i211 to i64
  %slot.i215 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i214
  %desc.i216 = load ptr, ptr %slot.i215, align 8
  %121 = icmp eq ptr %desc.i216, null
  br i1 %121, label %skip_dtor.i212, label %read_dtor.i217

read_dtor.i217:                                   ; preds = %lookup_desc.i213
  %dtorp.i218 = getelementptr inbounds nuw i8, ptr %desc.i216, i64 16
  %dtor.i219 = load ptr, ptr %dtorp.i218, align 8
  %122 = icmp eq ptr %dtor.i219, null
  br i1 %122, label %skip_dtor.i212, label %call_dtor.i220

call_dtor.i220:                                   ; preds = %read_dtor.i217
  call void %dtor.i219(ptr nonnull %116)
  br label %skip_dtor.i212

skip_dtor.i212:                                   ; preds = %call_dtor.i220, %read_dtor.i217, %lookup_desc.i213, %do_free.i209
  call void @bucle_pool_free(ptr %hdr.i206)
  br label %bucle_arc_release.exit221

bucle_arc_release.exit221:                        ; preds = %bucle_arc_release.exit204, %do_release.i205, %skip_dtor.i212
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) @__bucle.src.1.p, ptr noundef nonnull align 8 dereferenceable(16) %8, i64 16, i1 false)
  %123 = load ptr, ptr @__bucle.src.1.p, align 8
  %124 = icmp eq ptr %123, null
  br i1 %124, label %bucle_arc_retain.exit, label %do_retain.i

do_retain.i:                                      ; preds = %bucle_arc_release.exit221
  %hdr.i222 = getelementptr i8, ptr %123, i64 -16
  %rc.i223 = load i64, ptr %hdr.i222, align 4
  %125 = add i64 %rc.i223, 1
  store i64 %125, ptr %hdr.i222, align 4
  br label %bucle_arc_retain.exit

bucle_arc_retain.exit:                            ; preds = %bucle_arc_release.exit221, %do_retain.i
  %126 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.p, i64 8), align 8
  %127 = icmp eq ptr %126, null
  br i1 %127, label %bucle_arc_retain.exit227, label %do_retain.i224

do_retain.i224:                                   ; preds = %bucle_arc_retain.exit
  %hdr.i225 = getelementptr i8, ptr %126, i64 -16
  %rc.i226 = load i64, ptr %hdr.i225, align 4
  %128 = add i64 %rc.i226, 1
  store i64 %128, ptr %hdr.i225, align 4
  br label %bucle_arc_retain.exit227

bucle_arc_retain.exit227:                         ; preds = %bucle_arc_retain.exit, %do_retain.i224
  %129 = load ptr, ptr %8, align 8
  %130 = icmp eq ptr %129, null
  br i1 %130, label %bucle_arc_release.exit244, label %do_release.i228

do_release.i228:                                  ; preds = %bucle_arc_retain.exit227
  %hdr.i229 = getelementptr i8, ptr %129, i64 -16
  %rc.i230 = load i64, ptr %hdr.i229, align 4
  %rc1.i231 = add i64 %rc.i230, -1
  store i64 %rc1.i231, ptr %hdr.i229, align 4
  %131 = icmp eq i64 %rc1.i231, 0
  br i1 %131, label %do_free.i232, label %bucle_arc_release.exit244

do_free.i232:                                     ; preds = %do_release.i228
  %tidp.i233 = getelementptr i8, ptr %129, i64 -8
  %tid.i234 = load i32, ptr %tidp.i233, align 4
  %132 = add i32 %tid.i234, -1
  %133 = icmp ult i32 %132, 63
  br i1 %133, label %lookup_desc.i236, label %skip_dtor.i235

lookup_desc.i236:                                 ; preds = %do_free.i232
  %idx.i237 = zext nneg i32 %tid.i234 to i64
  %slot.i238 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i237
  %desc.i239 = load ptr, ptr %slot.i238, align 8
  %134 = icmp eq ptr %desc.i239, null
  br i1 %134, label %skip_dtor.i235, label %read_dtor.i240

read_dtor.i240:                                   ; preds = %lookup_desc.i236
  %dtorp.i241 = getelementptr inbounds nuw i8, ptr %desc.i239, i64 16
  %dtor.i242 = load ptr, ptr %dtorp.i241, align 8
  %135 = icmp eq ptr %dtor.i242, null
  br i1 %135, label %skip_dtor.i235, label %call_dtor.i243

call_dtor.i243:                                   ; preds = %read_dtor.i240
  call void %dtor.i242(ptr nonnull %129)
  br label %skip_dtor.i235

skip_dtor.i235:                                   ; preds = %call_dtor.i243, %read_dtor.i240, %lookup_desc.i236, %do_free.i232
  call void @bucle_pool_free(ptr %hdr.i229)
  br label %bucle_arc_release.exit244

bucle_arc_release.exit244:                        ; preds = %bucle_arc_retain.exit227, %do_release.i228, %skip_dtor.i235
  %136 = load ptr, ptr %18, align 8
  %137 = icmp eq ptr %136, null
  br i1 %137, label %bucle_arc_release.exit261, label %do_release.i245

do_release.i245:                                  ; preds = %bucle_arc_release.exit244
  %hdr.i246 = getelementptr i8, ptr %136, i64 -16
  %rc.i247 = load i64, ptr %hdr.i246, align 4
  %rc1.i248 = add i64 %rc.i247, -1
  store i64 %rc1.i248, ptr %hdr.i246, align 4
  %138 = icmp eq i64 %rc1.i248, 0
  br i1 %138, label %do_free.i249, label %bucle_arc_release.exit261

do_free.i249:                                     ; preds = %do_release.i245
  %tidp.i250 = getelementptr i8, ptr %136, i64 -8
  %tid.i251 = load i32, ptr %tidp.i250, align 4
  %139 = add i32 %tid.i251, -1
  %140 = icmp ult i32 %139, 63
  br i1 %140, label %lookup_desc.i253, label %skip_dtor.i252

lookup_desc.i253:                                 ; preds = %do_free.i249
  %idx.i254 = zext nneg i32 %tid.i251 to i64
  %slot.i255 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i254
  %desc.i256 = load ptr, ptr %slot.i255, align 8
  %141 = icmp eq ptr %desc.i256, null
  br i1 %141, label %skip_dtor.i252, label %read_dtor.i257

read_dtor.i257:                                   ; preds = %lookup_desc.i253
  %dtorp.i258 = getelementptr inbounds nuw i8, ptr %desc.i256, i64 16
  %dtor.i259 = load ptr, ptr %dtorp.i258, align 8
  %142 = icmp eq ptr %dtor.i259, null
  br i1 %142, label %skip_dtor.i252, label %call_dtor.i260

call_dtor.i260:                                   ; preds = %read_dtor.i257
  call void %dtor.i259(ptr nonnull %136)
  br label %skip_dtor.i252

skip_dtor.i252:                                   ; preds = %call_dtor.i260, %read_dtor.i257, %lookup_desc.i253, %do_free.i249
  call void @bucle_pool_free(ptr %hdr.i246)
  br label %bucle_arc_release.exit261

bucle_arc_release.exit261:                        ; preds = %bucle_arc_release.exit244, %do_release.i245, %skip_dtor.i252
  call fastcc void @__bucle.src.4.show(ptr nonnull @__bucle.src.1.p)
  %143 = load ptr, ptr @__bucle.src.1.h, align 8
  call void %143(ptr nonnull %9)
  call fastcc void @__bucle.src.4.show(ptr nonnull %9)
  %144 = load ptr, ptr %9, align 8
  %145 = icmp eq ptr %144, null
  br i1 %145, label %bucle_arc_release.exit278, label %do_release.i262

do_release.i262:                                  ; preds = %bucle_arc_release.exit261
  %hdr.i263 = getelementptr i8, ptr %144, i64 -16
  %rc.i264 = load i64, ptr %hdr.i263, align 4
  %rc1.i265 = add i64 %rc.i264, -1
  store i64 %rc1.i265, ptr %hdr.i263, align 4
  %146 = icmp eq i64 %rc1.i265, 0
  br i1 %146, label %do_free.i266, label %bucle_arc_release.exit278

do_free.i266:                                     ; preds = %do_release.i262
  %tidp.i267 = getelementptr i8, ptr %144, i64 -8
  %tid.i268 = load i32, ptr %tidp.i267, align 4
  %147 = add i32 %tid.i268, -1
  %148 = icmp ult i32 %147, 63
  br i1 %148, label %lookup_desc.i270, label %skip_dtor.i269

lookup_desc.i270:                                 ; preds = %do_free.i266
  %idx.i271 = zext nneg i32 %tid.i268 to i64
  %slot.i272 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i271
  %desc.i273 = load ptr, ptr %slot.i272, align 8
  %149 = icmp eq ptr %desc.i273, null
  br i1 %149, label %skip_dtor.i269, label %read_dtor.i274

read_dtor.i274:                                   ; preds = %lookup_desc.i270
  %dtorp.i275 = getelementptr inbounds nuw i8, ptr %desc.i273, i64 16
  %dtor.i276 = load ptr, ptr %dtorp.i275, align 8
  %150 = icmp eq ptr %dtor.i276, null
  br i1 %150, label %skip_dtor.i269, label %call_dtor.i277

call_dtor.i277:                                   ; preds = %read_dtor.i274
  call void %dtor.i276(ptr nonnull %144)
  br label %skip_dtor.i269

skip_dtor.i269:                                   ; preds = %call_dtor.i277, %read_dtor.i274, %lookup_desc.i270, %do_free.i266
  call void @bucle_pool_free(ptr %hdr.i263)
  br label %bucle_arc_release.exit278

bucle_arc_release.exit278:                        ; preds = %bucle_arc_release.exit261, %do_release.i262, %skip_dtor.i269
  %151 = load ptr, ptr %19, align 8
  %152 = icmp eq ptr %151, null
  br i1 %152, label %bucle_arc_release.exit295, label %do_release.i279

do_release.i279:                                  ; preds = %bucle_arc_release.exit278
  %hdr.i280 = getelementptr i8, ptr %151, i64 -16
  %rc.i281 = load i64, ptr %hdr.i280, align 4
  %rc1.i282 = add i64 %rc.i281, -1
  store i64 %rc1.i282, ptr %hdr.i280, align 4
  %153 = icmp eq i64 %rc1.i282, 0
  br i1 %153, label %do_free.i283, label %bucle_arc_release.exit295

do_free.i283:                                     ; preds = %do_release.i279
  %tidp.i284 = getelementptr i8, ptr %151, i64 -8
  %tid.i285 = load i32, ptr %tidp.i284, align 4
  %154 = add i32 %tid.i285, -1
  %155 = icmp ult i32 %154, 63
  br i1 %155, label %lookup_desc.i287, label %skip_dtor.i286

lookup_desc.i287:                                 ; preds = %do_free.i283
  %idx.i288 = zext nneg i32 %tid.i285 to i64
  %slot.i289 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i288
  %desc.i290 = load ptr, ptr %slot.i289, align 8
  %156 = icmp eq ptr %desc.i290, null
  br i1 %156, label %skip_dtor.i286, label %read_dtor.i291

read_dtor.i291:                                   ; preds = %lookup_desc.i287
  %dtorp.i292 = getelementptr inbounds nuw i8, ptr %desc.i290, i64 16
  %dtor.i293 = load ptr, ptr %dtorp.i292, align 8
  %157 = icmp eq ptr %dtor.i293, null
  br i1 %157, label %skip_dtor.i286, label %call_dtor.i294

call_dtor.i294:                                   ; preds = %read_dtor.i291
  call void %dtor.i293(ptr nonnull %151)
  br label %skip_dtor.i286

skip_dtor.i286:                                   ; preds = %call_dtor.i294, %read_dtor.i291, %lookup_desc.i287, %do_free.i283
  call void @bucle_pool_free(ptr %hdr.i280)
  br label %bucle_arc_release.exit295

bucle_arc_release.exit295:                        ; preds = %bucle_arc_release.exit278, %do_release.i279, %skip_dtor.i286
  %158 = load ptr, ptr @__bucle.src.1.p, align 8
  %159 = icmp eq ptr %158, null
  br i1 %159, label %bucle_arc_release.exit312, label %do_release.i296

do_release.i296:                                  ; preds = %bucle_arc_release.exit295
  %hdr.i297 = getelementptr i8, ptr %158, i64 -16
  %rc.i298 = load i64, ptr %hdr.i297, align 4
  %rc1.i299 = add i64 %rc.i298, -1
  store i64 %rc1.i299, ptr %hdr.i297, align 4
  %160 = icmp eq i64 %rc1.i299, 0
  br i1 %160, label %do_free.i300, label %bucle_arc_release.exit312

do_free.i300:                                     ; preds = %do_release.i296
  %tidp.i301 = getelementptr i8, ptr %158, i64 -8
  %tid.i302 = load i32, ptr %tidp.i301, align 4
  %161 = add i32 %tid.i302, -1
  %162 = icmp ult i32 %161, 63
  br i1 %162, label %lookup_desc.i304, label %skip_dtor.i303

lookup_desc.i304:                                 ; preds = %do_free.i300
  %idx.i305 = zext nneg i32 %tid.i302 to i64
  %slot.i306 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i305
  %desc.i307 = load ptr, ptr %slot.i306, align 8
  %163 = icmp eq ptr %desc.i307, null
  br i1 %163, label %skip_dtor.i303, label %read_dtor.i308

read_dtor.i308:                                   ; preds = %lookup_desc.i304
  %dtorp.i309 = getelementptr inbounds nuw i8, ptr %desc.i307, i64 16
  %dtor.i310 = load ptr, ptr %dtorp.i309, align 8
  %164 = icmp eq ptr %dtor.i310, null
  br i1 %164, label %skip_dtor.i303, label %call_dtor.i311

call_dtor.i311:                                   ; preds = %read_dtor.i308
  call void %dtor.i310(ptr nonnull %158)
  br label %skip_dtor.i303

skip_dtor.i303:                                   ; preds = %call_dtor.i311, %read_dtor.i308, %lookup_desc.i304, %do_free.i300
  call void @bucle_pool_free(ptr %hdr.i297)
  br label %bucle_arc_release.exit312

bucle_arc_release.exit312:                        ; preds = %bucle_arc_release.exit295, %do_release.i296, %skip_dtor.i303
  %165 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.p, i64 8), align 8
  %166 = icmp eq ptr %165, null
  br i1 %166, label %bucle_arc_release.exit329, label %do_release.i313

do_release.i313:                                  ; preds = %bucle_arc_release.exit312
  %hdr.i314 = getelementptr i8, ptr %165, i64 -16
  %rc.i315 = load i64, ptr %hdr.i314, align 4
  %rc1.i316 = add i64 %rc.i315, -1
  store i64 %rc1.i316, ptr %hdr.i314, align 4
  %167 = icmp eq i64 %rc1.i316, 0
  br i1 %167, label %do_free.i317, label %bucle_arc_release.exit329

do_free.i317:                                     ; preds = %do_release.i313
  %tidp.i318 = getelementptr i8, ptr %165, i64 -8
  %tid.i319 = load i32, ptr %tidp.i318, align 4
  %168 = add i32 %tid.i319, -1
  %169 = icmp ult i32 %168, 63
  br i1 %169, label %lookup_desc.i321, label %skip_dtor.i320

lookup_desc.i321:                                 ; preds = %do_free.i317
  %idx.i322 = zext nneg i32 %tid.i319 to i64
  %slot.i323 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i322
  %desc.i324 = load ptr, ptr %slot.i323, align 8
  %170 = icmp eq ptr %desc.i324, null
  br i1 %170, label %skip_dtor.i320, label %read_dtor.i325

read_dtor.i325:                                   ; preds = %lookup_desc.i321
  %dtorp.i326 = getelementptr inbounds nuw i8, ptr %desc.i324, i64 16
  %dtor.i327 = load ptr, ptr %dtorp.i326, align 8
  %171 = icmp eq ptr %dtor.i327, null
  br i1 %171, label %skip_dtor.i320, label %call_dtor.i328

call_dtor.i328:                                   ; preds = %read_dtor.i325
  call void %dtor.i327(ptr nonnull %165)
  br label %skip_dtor.i320

skip_dtor.i320:                                   ; preds = %call_dtor.i328, %read_dtor.i325, %lookup_desc.i321, %do_free.i317
  call void @bucle_pool_free(ptr %hdr.i314)
  br label %bucle_arc_release.exit329

bucle_arc_release.exit329:                        ; preds = %bucle_arc_release.exit312, %do_release.i313, %skip_dtor.i320
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) @__bucle.src.1.p, i8 0, i64 16, i1 false)
  call fastcc void @__bucle.src.4.show(ptr nonnull @__bucle.src.1.p)
  call void @llvm.lifetime.start.p0(ptr nonnull %0)
  call void @llvm.lifetime.start.p0(ptr nonnull %1)
  call fastcc void @__bucle.src.5.whole(ptr %0, i64 2)
  call fastcc void @__bucle.src.4.show(ptr nonnull %0)
  call fastcc void @__bucle.src.14.elementsnoargs(ptr %1)
  call fastcc void @__bucle.src.4.show(ptr nonnull %1)
  %172 = load ptr, ptr %1, align 8
  %173 = icmp eq ptr %172, null
  br i1 %173, label %bucle_arc_release.exit34.i, label %do_release.i18.i

do_release.i18.i:                                 ; preds = %bucle_arc_release.exit329
  %hdr.i19.i = getelementptr i8, ptr %172, i64 -16
  %rc.i20.i = load i64, ptr %hdr.i19.i, align 4
  %rc1.i21.i = add i64 %rc.i20.i, -1
  store i64 %rc1.i21.i, ptr %hdr.i19.i, align 4
  %174 = icmp eq i64 %rc1.i21.i, 0
  br i1 %174, label %do_free.i22.i, label %bucle_arc_release.exit34.i

do_free.i22.i:                                    ; preds = %do_release.i18.i
  %tidp.i23.i = getelementptr i8, ptr %172, i64 -8
  %tid.i24.i = load i32, ptr %tidp.i23.i, align 4
  %175 = add i32 %tid.i24.i, -1
  %176 = icmp ult i32 %175, 63
  br i1 %176, label %lookup_desc.i26.i, label %skip_dtor.i25.i

lookup_desc.i26.i:                                ; preds = %do_free.i22.i
  %idx.i27.i = zext nneg i32 %tid.i24.i to i64
  %slot.i28.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i27.i
  %desc.i29.i = load ptr, ptr %slot.i28.i, align 8
  %177 = icmp eq ptr %desc.i29.i, null
  br i1 %177, label %skip_dtor.i25.i, label %read_dtor.i30.i

read_dtor.i30.i:                                  ; preds = %lookup_desc.i26.i
  %dtorp.i31.i = getelementptr inbounds nuw i8, ptr %desc.i29.i, i64 16
  %dtor.i32.i = load ptr, ptr %dtorp.i31.i, align 8
  %178 = icmp eq ptr %dtor.i32.i, null
  br i1 %178, label %skip_dtor.i25.i, label %call_dtor.i33.i

call_dtor.i33.i:                                  ; preds = %read_dtor.i30.i
  call void %dtor.i32.i(ptr nonnull %172)
  br label %skip_dtor.i25.i

skip_dtor.i25.i:                                  ; preds = %call_dtor.i33.i, %read_dtor.i30.i, %lookup_desc.i26.i, %do_free.i22.i
  call void @bucle_pool_free(ptr %hdr.i19.i)
  br label %bucle_arc_release.exit34.i

bucle_arc_release.exit34.i:                       ; preds = %skip_dtor.i25.i, %do_release.i18.i, %bucle_arc_release.exit329
  %179 = load ptr, ptr %21, align 8
  %180 = icmp eq ptr %179, null
  br i1 %180, label %bucle_arc_release.exit51.i, label %do_release.i35.i

do_release.i35.i:                                 ; preds = %bucle_arc_release.exit34.i
  %hdr.i36.i = getelementptr i8, ptr %179, i64 -16
  %rc.i37.i = load i64, ptr %hdr.i36.i, align 4
  %rc1.i38.i = add i64 %rc.i37.i, -1
  store i64 %rc1.i38.i, ptr %hdr.i36.i, align 4
  %181 = icmp eq i64 %rc1.i38.i, 0
  br i1 %181, label %do_free.i39.i, label %bucle_arc_release.exit51.i

do_free.i39.i:                                    ; preds = %do_release.i35.i
  %tidp.i40.i = getelementptr i8, ptr %179, i64 -8
  %tid.i41.i = load i32, ptr %tidp.i40.i, align 4
  %182 = add i32 %tid.i41.i, -1
  %183 = icmp ult i32 %182, 63
  br i1 %183, label %lookup_desc.i43.i, label %skip_dtor.i42.i

lookup_desc.i43.i:                                ; preds = %do_free.i39.i
  %idx.i44.i = zext nneg i32 %tid.i41.i to i64
  %slot.i45.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i44.i
  %desc.i46.i = load ptr, ptr %slot.i45.i, align 8
  %184 = icmp eq ptr %desc.i46.i, null
  br i1 %184, label %skip_dtor.i42.i, label %read_dtor.i47.i

read_dtor.i47.i:                                  ; preds = %lookup_desc.i43.i
  %dtorp.i48.i = getelementptr inbounds nuw i8, ptr %desc.i46.i, i64 16
  %dtor.i49.i = load ptr, ptr %dtorp.i48.i, align 8
  %185 = icmp eq ptr %dtor.i49.i, null
  br i1 %185, label %skip_dtor.i42.i, label %call_dtor.i50.i

call_dtor.i50.i:                                  ; preds = %read_dtor.i47.i
  call void %dtor.i49.i(ptr nonnull %179)
  br label %skip_dtor.i42.i

skip_dtor.i42.i:                                  ; preds = %call_dtor.i50.i, %read_dtor.i47.i, %lookup_desc.i43.i, %do_free.i39.i
  call void @bucle_pool_free(ptr %hdr.i36.i)
  br label %bucle_arc_release.exit51.i

bucle_arc_release.exit51.i:                       ; preds = %skip_dtor.i42.i, %do_release.i35.i, %bucle_arc_release.exit34.i
  %186 = load ptr, ptr %0, align 8
  %187 = icmp eq ptr %186, null
  br i1 %187, label %bucle_arc_release.exit68.i, label %do_release.i52.i

do_release.i52.i:                                 ; preds = %bucle_arc_release.exit51.i
  %hdr.i53.i = getelementptr i8, ptr %186, i64 -16
  %rc.i54.i = load i64, ptr %hdr.i53.i, align 4
  %rc1.i55.i = add i64 %rc.i54.i, -1
  store i64 %rc1.i55.i, ptr %hdr.i53.i, align 4
  %188 = icmp eq i64 %rc1.i55.i, 0
  br i1 %188, label %do_free.i56.i, label %bucle_arc_release.exit68.i

do_free.i56.i:                                    ; preds = %do_release.i52.i
  %tidp.i57.i = getelementptr i8, ptr %186, i64 -8
  %tid.i58.i = load i32, ptr %tidp.i57.i, align 4
  %189 = add i32 %tid.i58.i, -1
  %190 = icmp ult i32 %189, 63
  br i1 %190, label %lookup_desc.i60.i, label %skip_dtor.i59.i

lookup_desc.i60.i:                                ; preds = %do_free.i56.i
  %idx.i61.i = zext nneg i32 %tid.i58.i to i64
  %slot.i62.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i61.i
  %desc.i63.i = load ptr, ptr %slot.i62.i, align 8
  %191 = icmp eq ptr %desc.i63.i, null
  br i1 %191, label %skip_dtor.i59.i, label %read_dtor.i64.i

read_dtor.i64.i:                                  ; preds = %lookup_desc.i60.i
  %dtorp.i65.i = getelementptr inbounds nuw i8, ptr %desc.i63.i, i64 16
  %dtor.i66.i = load ptr, ptr %dtorp.i65.i, align 8
  %192 = icmp eq ptr %dtor.i66.i, null
  br i1 %192, label %skip_dtor.i59.i, label %call_dtor.i67.i

call_dtor.i67.i:                                  ; preds = %read_dtor.i64.i
  call void %dtor.i66.i(ptr nonnull %186)
  br label %skip_dtor.i59.i

skip_dtor.i59.i:                                  ; preds = %call_dtor.i67.i, %read_dtor.i64.i, %lookup_desc.i60.i, %do_free.i56.i
  call void @bucle_pool_free(ptr %hdr.i53.i)
  br label %bucle_arc_release.exit68.i

bucle_arc_release.exit68.i:                       ; preds = %skip_dtor.i59.i, %do_release.i52.i, %bucle_arc_release.exit51.i
  %193 = load ptr, ptr %20, align 8
  %194 = icmp eq ptr %193, null
  br i1 %194, label %__bucle.src.5.local.exit, label %do_release.i69.i

do_release.i69.i:                                 ; preds = %bucle_arc_release.exit68.i
  %hdr.i70.i = getelementptr i8, ptr %193, i64 -16
  %rc.i71.i = load i64, ptr %hdr.i70.i, align 4
  %rc1.i72.i = add i64 %rc.i71.i, -1
  store i64 %rc1.i72.i, ptr %hdr.i70.i, align 4
  %195 = icmp eq i64 %rc1.i72.i, 0
  br i1 %195, label %do_free.i73.i, label %__bucle.src.5.local.exit

do_free.i73.i:                                    ; preds = %do_release.i69.i
  %tidp.i74.i = getelementptr i8, ptr %193, i64 -8
  %tid.i75.i = load i32, ptr %tidp.i74.i, align 4
  %196 = add i32 %tid.i75.i, -1
  %197 = icmp ult i32 %196, 63
  br i1 %197, label %lookup_desc.i77.i, label %skip_dtor.i76.i

lookup_desc.i77.i:                                ; preds = %do_free.i73.i
  %idx.i78.i = zext nneg i32 %tid.i75.i to i64
  %slot.i79.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i78.i
  %desc.i80.i = load ptr, ptr %slot.i79.i, align 8
  %198 = icmp eq ptr %desc.i80.i, null
  br i1 %198, label %skip_dtor.i76.i, label %read_dtor.i81.i

read_dtor.i81.i:                                  ; preds = %lookup_desc.i77.i
  %dtorp.i82.i = getelementptr inbounds nuw i8, ptr %desc.i80.i, i64 16
  %dtor.i83.i = load ptr, ptr %dtorp.i82.i, align 8
  %199 = icmp eq ptr %dtor.i83.i, null
  br i1 %199, label %skip_dtor.i76.i, label %call_dtor.i84.i

call_dtor.i84.i:                                  ; preds = %read_dtor.i81.i
  call void %dtor.i83.i(ptr nonnull %193)
  br label %skip_dtor.i76.i

skip_dtor.i76.i:                                  ; preds = %call_dtor.i84.i, %read_dtor.i81.i, %lookup_desc.i77.i, %do_free.i73.i
  call void @bucle_pool_free(ptr %hdr.i70.i)
  br label %__bucle.src.5.local.exit

__bucle.src.5.local.exit:                         ; preds = %bucle_arc_release.exit68.i, %do_release.i69.i, %skip_dtor.i76.i
  call void @llvm.lifetime.end.p0(ptr nonnull %0)
  call void @llvm.lifetime.end.p0(ptr nonnull %1)
  %200 = load i64, ptr @__bucle.src.1.i, align 8
  %201 = add i64 %200, 1
  store i64 %201, ptr @__bucle.src.1.i, align 8
  %202 = icmp slt i64 %201, 4
  br i1 %202, label %for.body1, label %for.exit3

for.exit3:                                        ; preds = %__bucle.src.5.local.exit
  %203 = load ptr, ptr @__bucle.src.1.p, align 8
  %204 = icmp eq ptr %203, null
  br i1 %204, label %bucle_arc_release.exit346, label %do_release.i330

do_release.i330:                                  ; preds = %for.exit3
  %hdr.i331 = getelementptr i8, ptr %203, i64 -16
  %rc.i332 = load i64, ptr %hdr.i331, align 4
  %rc1.i333 = add i64 %rc.i332, -1
  store i64 %rc1.i333, ptr %hdr.i331, align 4
  %205 = icmp eq i64 %rc1.i333, 0
  br i1 %205, label %do_free.i334, label %bucle_arc_release.exit346

do_free.i334:                                     ; preds = %do_release.i330
  %tidp.i335 = getelementptr i8, ptr %203, i64 -8
  %tid.i336 = load i32, ptr %tidp.i335, align 4
  %206 = add i32 %tid.i336, -1
  %207 = icmp ult i32 %206, 63
  br i1 %207, label %lookup_desc.i338, label %skip_dtor.i337

lookup_desc.i338:                                 ; preds = %do_free.i334
  %idx.i339 = zext nneg i32 %tid.i336 to i64
  %slot.i340 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i339
  %desc.i341 = load ptr, ptr %slot.i340, align 8
  %208 = icmp eq ptr %desc.i341, null
  br i1 %208, label %skip_dtor.i337, label %read_dtor.i342

read_dtor.i342:                                   ; preds = %lookup_desc.i338
  %dtorp.i343 = getelementptr inbounds nuw i8, ptr %desc.i341, i64 16
  %dtor.i344 = load ptr, ptr %dtorp.i343, align 8
  %209 = icmp eq ptr %dtor.i344, null
  br i1 %209, label %skip_dtor.i337, label %call_dtor.i345

call_dtor.i345:                                   ; preds = %read_dtor.i342
  call void %dtor.i344(ptr nonnull %203)
  br label %skip_dtor.i337

skip_dtor.i337:                                   ; preds = %call_dtor.i345, %read_dtor.i342, %lookup_desc.i338, %do_free.i334
  call void @bucle_pool_free(ptr %hdr.i331)
  br label %bucle_arc_release.exit346

bucle_arc_release.exit346:                        ; preds = %for.exit3, %do_release.i330, %skip_dtor.i337
  %210 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.p, i64 8), align 8
  %211 = icmp eq ptr %210, null
  br i1 %211, label %bucle_arc_release.exit363, label %do_release.i347

do_release.i347:                                  ; preds = %bucle_arc_release.exit346
  %hdr.i348 = getelementptr i8, ptr %210, i64 -16
  %rc.i349 = load i64, ptr %hdr.i348, align 4
  %rc1.i350 = add i64 %rc.i349, -1
  store i64 %rc1.i350, ptr %hdr.i348, align 4
  %212 = icmp eq i64 %rc1.i350, 0
  br i1 %212, label %do_free.i351, label %bucle_arc_release.exit363

do_free.i351:                                     ; preds = %do_release.i347
  %tidp.i352 = getelementptr i8, ptr %210, i64 -8
  %tid.i353 = load i32, ptr %tidp.i352, align 4
  %213 = add i32 %tid.i353, -1
  %214 = icmp ult i32 %213, 63
  br i1 %214, label %lookup_desc.i355, label %skip_dtor.i354

lookup_desc.i355:                                 ; preds = %do_free.i351
  %idx.i356 = zext nneg i32 %tid.i353 to i64
  %slot.i357 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i356
  %desc.i358 = load ptr, ptr %slot.i357, align 8
  %215 = icmp eq ptr %desc.i358, null
  br i1 %215, label %skip_dtor.i354, label %read_dtor.i359

read_dtor.i359:                                   ; preds = %lookup_desc.i355
  %dtorp.i360 = getelementptr inbounds nuw i8, ptr %desc.i358, i64 16
  %dtor.i361 = load ptr, ptr %dtorp.i360, align 8
  %216 = icmp eq ptr %dtor.i361, null
  br i1 %216, label %skip_dtor.i354, label %call_dtor.i362

call_dtor.i362:                                   ; preds = %read_dtor.i359
  call void %dtor.i361(ptr nonnull %210)
  br label %skip_dtor.i354

skip_dtor.i354:                                   ; preds = %call_dtor.i362, %read_dtor.i359, %lookup_desc.i355, %do_free.i351
  call void @bucle_pool_free(ptr %hdr.i348)
  br label %bucle_arc_release.exit363

bucle_arc_release.exit363:                        ; preds = %bucle_arc_release.exit346, %do_release.i347, %skip_dtor.i354
  %217 = load ptr, ptr @__bucle.src.1.q, align 8
  %218 = icmp eq ptr %217, null
  br i1 %218, label %bucle_arc_release.exit380, label %do_release.i364

do_release.i364:                                  ; preds = %bucle_arc_release.exit363
  %hdr.i365 = getelementptr i8, ptr %217, i64 -16
  %rc.i366 = load i64, ptr %hdr.i365, align 4
  %rc1.i367 = add i64 %rc.i366, -1
  store i64 %rc1.i367, ptr %hdr.i365, align 4
  %219 = icmp eq i64 %rc1.i367, 0
  br i1 %219, label %do_free.i368, label %bucle_arc_release.exit380

do_free.i368:                                     ; preds = %do_release.i364
  %tidp.i369 = getelementptr i8, ptr %217, i64 -8
  %tid.i370 = load i32, ptr %tidp.i369, align 4
  %220 = add i32 %tid.i370, -1
  %221 = icmp ult i32 %220, 63
  br i1 %221, label %lookup_desc.i372, label %skip_dtor.i371

lookup_desc.i372:                                 ; preds = %do_free.i368
  %idx.i373 = zext nneg i32 %tid.i370 to i64
  %slot.i374 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i373
  %desc.i375 = load ptr, ptr %slot.i374, align 8
  %222 = icmp eq ptr %desc.i375, null
  br i1 %222, label %skip_dtor.i371, label %read_dtor.i376

read_dtor.i376:                                   ; preds = %lookup_desc.i372
  %dtorp.i377 = getelementptr inbounds nuw i8, ptr %desc.i375, i64 16
  %dtor.i378 = load ptr, ptr %dtorp.i377, align 8
  %223 = icmp eq ptr %dtor.i378, null
  br i1 %223, label %skip_dtor.i371, label %call_dtor.i379

call_dtor.i379:                                   ; preds = %read_dtor.i376
  call void %dtor.i378(ptr nonnull %217)
  br label %skip_dtor.i371

skip_dtor.i371:                                   ; preds = %call_dtor.i379, %read_dtor.i376, %lookup_desc.i372, %do_free.i368
  call void @bucle_pool_free(ptr %hdr.i365)
  br label %bucle_arc_release.exit380

bucle_arc_release.exit380:                        ; preds = %bucle_arc_release.exit363, %do_release.i364, %skip_dtor.i371
  %224 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.q, i64 8), align 8
  %225 = icmp eq ptr %224, null
  br i1 %225, label %bucle_arc_release.exit397, label %do_release.i381

do_release.i381:                                  ; preds = %bucle_arc_release.exit380
  %hdr.i382 = getelementptr i8, ptr %224, i64 -16
  %rc.i383 = load i64, ptr %hdr.i382, align 4
  %rc1.i384 = add i64 %rc.i383, -1
  store i64 %rc1.i384, ptr %hdr.i382, align 4
  %226 = icmp eq i64 %rc1.i384, 0
  br i1 %226, label %do_free.i385, label %bucle_arc_release.exit397

do_free.i385:                                     ; preds = %do_release.i381
  %tidp.i386 = getelementptr i8, ptr %224, i64 -8
  %tid.i387 = load i32, ptr %tidp.i386, align 4
  %227 = add i32 %tid.i387, -1
  %228 = icmp ult i32 %227, 63
  br i1 %228, label %lookup_desc.i389, label %skip_dtor.i388

lookup_desc.i389:                                 ; preds = %do_free.i385
  %idx.i390 = zext nneg i32 %tid.i387 to i64
  %slot.i391 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i390
  %desc.i392 = load ptr, ptr %slot.i391, align 8
  %229 = icmp eq ptr %desc.i392, null
  br i1 %229, label %skip_dtor.i388, label %read_dtor.i393

read_dtor.i393:                                   ; preds = %lookup_desc.i389
  %dtorp.i394 = getelementptr inbounds nuw i8, ptr %desc.i392, i64 16
  %dtor.i395 = load ptr, ptr %dtorp.i394, align 8
  %230 = icmp eq ptr %dtor.i395, null
  br i1 %230, label %skip_dtor.i388, label %call_dtor.i396

call_dtor.i396:                                   ; preds = %read_dtor.i393
  call void %dtor.i395(ptr nonnull %224)
  br label %skip_dtor.i388

skip_dtor.i388:                                   ; preds = %call_dtor.i396, %read_dtor.i393, %lookup_desc.i389, %do_free.i385
  call void @bucle_pool_free(ptr %hdr.i382)
  br label %bucle_arc_release.exit397

bucle_arc_release.exit397:                        ; preds = %bucle_arc_release.exit380, %do_release.i381, %skip_dtor.i388
  ret i32 0
}

; Function Attrs: uwtable
define internal fastcc void @__bucle.src.8.elements(ptr nonnull captures(none) initializes((0, 16)) %0, i64 %1) unnamed_addr #0 {
entry:
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %0, i8 0, i64 16, i1 false)
  %2 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 2)
  %3 = getelementptr inbounds nuw i8, ptr %2, i64 16
  %4 = load ptr, ptr %3, align 8, !tbaa !16
  store i16 25964, ptr %4, align 1
  %5 = load ptr, ptr %3, align 8, !tbaa !16
  %6 = getelementptr inbounds nuw i8, ptr %5, i64 2
  store i8 0, ptr %6, align 1, !tbaa !21
  store i64 2, ptr %2, align 8, !tbaa !22
  %7 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 2)
  %8 = getelementptr inbounds nuw i8, ptr %7, i64 16
  %9 = load ptr, ptr %8, align 8, !tbaa !16
  store i16 29798, ptr %9, align 1
  %10 = load ptr, ptr %8, align 8, !tbaa !16
  %11 = getelementptr inbounds nuw i8, ptr %10, i64 2
  store i8 0, ptr %11, align 1, !tbaa !21
  store i64 2, ptr %7, align 8, !tbaa !22
  %12 = load i64, ptr %2, align 8, !tbaa !22
  %13 = add i64 %12, 2
  %14 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %13)
  %15 = getelementptr inbounds nuw i8, ptr %14, i64 16
  %16 = load ptr, ptr %15, align 8, !tbaa !16
  %17 = load ptr, ptr %3, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %16, ptr align 1 %17, i64 %12, i1 false)
  %18 = load ptr, ptr %15, align 8, !tbaa !16
  %19 = load ptr, ptr %8, align 8, !tbaa !16
  %20 = getelementptr inbounds i8, ptr %18, i64 %12
  %21 = load i16, ptr %19, align 1
  store i16 %21, ptr %20, align 1
  %22 = load ptr, ptr %15, align 8, !tbaa !16
  %23 = getelementptr inbounds i8, ptr %22, i64 %13
  store i8 0, ptr %23, align 1, !tbaa !21
  store i64 %13, ptr %14, align 8, !tbaa !22
  %hdr.i = getelementptr i8, ptr %14, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 8
  %24 = add i64 %rc.i, 1
  store i64 %24, ptr %hdr.i, align 8
  %25 = load ptr, ptr %0, align 8
  %26 = icmp eq ptr %25, null
  br i1 %26, label %bucle_arc_release.exit, label %do_release.i

do_release.i:                                     ; preds = %entry
  %hdr.i1 = getelementptr i8, ptr %25, i64 -16
  %rc.i2 = load i64, ptr %hdr.i1, align 4
  %rc1.i = add i64 %rc.i2, -1
  store i64 %rc1.i, ptr %hdr.i1, align 4
  %27 = icmp eq i64 %rc1.i, 0
  br i1 %27, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %do_release.i
  %tidp.i = getelementptr i8, ptr %25, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %28 = add i32 %tid.i, -1
  %29 = icmp ult i32 %28, 63
  br i1 %29, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %30 = icmp eq ptr %desc.i, null
  br i1 %30, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %31 = icmp eq ptr %dtor.i, null
  br i1 %31, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %25)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @bucle_pool_free(ptr %hdr.i1)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %entry, %do_release.i, %skip_dtor.i
  store ptr %14, ptr %0, align 8
  %rc.i5 = load i64, ptr %hdr.i, align 4
  %rc1.i6 = add i64 %rc.i5, -1
  store i64 %rc1.i6, ptr %hdr.i, align 4
  %32 = icmp eq i64 %rc1.i6, 0
  br i1 %32, label %do_free.i7, label %bucle_arc_release.exit19

do_free.i7:                                       ; preds = %bucle_arc_release.exit
  %tidp.i8 = getelementptr i8, ptr %14, i64 -8
  %tid.i9 = load i32, ptr %tidp.i8, align 4
  %33 = add i32 %tid.i9, -1
  %34 = icmp ult i32 %33, 63
  br i1 %34, label %lookup_desc.i11, label %skip_dtor.i10

lookup_desc.i11:                                  ; preds = %do_free.i7
  %idx.i12 = zext nneg i32 %tid.i9 to i64
  %slot.i13 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i12
  %desc.i14 = load ptr, ptr %slot.i13, align 8
  %35 = icmp eq ptr %desc.i14, null
  br i1 %35, label %skip_dtor.i10, label %read_dtor.i15

read_dtor.i15:                                    ; preds = %lookup_desc.i11
  %dtorp.i16 = getelementptr inbounds nuw i8, ptr %desc.i14, i64 16
  %dtor.i17 = load ptr, ptr %dtorp.i16, align 8
  %36 = icmp eq ptr %dtor.i17, null
  br i1 %36, label %skip_dtor.i10, label %call_dtor.i18

call_dtor.i18:                                    ; preds = %read_dtor.i15
  tail call void %dtor.i17(ptr nonnull %14)
  br label %skip_dtor.i10

skip_dtor.i10:                                    ; preds = %call_dtor.i18, %read_dtor.i15, %lookup_desc.i11, %do_free.i7
  tail call void @bucle_pool_free(ptr %hdr.i)
  br label %bucle_arc_release.exit19

bucle_arc_release.exit19:                         ; preds = %bucle_arc_release.exit, %skip_dtor.i10
  %hdr.i21 = getelementptr i8, ptr %7, i64 -16
  %rc.i22 = load i64, ptr %hdr.i21, align 4
  %rc1.i23 = add i64 %rc.i22, -1
  store i64 %rc1.i23, ptr %hdr.i21, align 4
  %37 = icmp eq i64 %rc1.i23, 0
  br i1 %37, label %do_free.i24, label %bucle_arc_release.exit36

do_free.i24:                                      ; preds = %bucle_arc_release.exit19
  %tidp.i25 = getelementptr i8, ptr %7, i64 -8
  %tid.i26 = load i32, ptr %tidp.i25, align 4
  %38 = add i32 %tid.i26, -1
  %39 = icmp ult i32 %38, 63
  br i1 %39, label %lookup_desc.i28, label %skip_dtor.i27

lookup_desc.i28:                                  ; preds = %do_free.i24
  %idx.i29 = zext nneg i32 %tid.i26 to i64
  %slot.i30 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i29
  %desc.i31 = load ptr, ptr %slot.i30, align 8
  %40 = icmp eq ptr %desc.i31, null
  br i1 %40, label %skip_dtor.i27, label %read_dtor.i32

read_dtor.i32:                                    ; preds = %lookup_desc.i28
  %dtorp.i33 = getelementptr inbounds nuw i8, ptr %desc.i31, i64 16
  %dtor.i34 = load ptr, ptr %dtorp.i33, align 8
  %41 = icmp eq ptr %dtor.i34, null
  br i1 %41, label %skip_dtor.i27, label %call_dtor.i35

call_dtor.i35:                                    ; preds = %read_dtor.i32
  tail call void %dtor.i34(ptr nonnull %7)
  br label %skip_dtor.i27

skip_dtor.i27:                                    ; preds = %call_dtor.i35, %read_dtor.i32, %lookup_desc.i28, %do_free.i24
  tail call void @bucle_pool_free(ptr %hdr.i21)
  br label %bucle_arc_release.exit36

bucle_arc_release.exit36:                         ; preds = %bucle_arc_release.exit19, %skip_dtor.i27
  %hdr.i38 = getelementptr i8, ptr %2, i64 -16
  %rc.i39 = load i64, ptr %hdr.i38, align 4
  %rc1.i40 = add i64 %rc.i39, -1
  store i64 %rc1.i40, ptr %hdr.i38, align 4
  %42 = icmp eq i64 %rc1.i40, 0
  br i1 %42, label %do_free.i41, label %bucle_arc_release.exit53

do_free.i41:                                      ; preds = %bucle_arc_release.exit36
  %tidp.i42 = getelementptr i8, ptr %2, i64 -8
  %tid.i43 = load i32, ptr %tidp.i42, align 4
  %43 = add i32 %tid.i43, -1
  %44 = icmp ult i32 %43, 63
  br i1 %44, label %lookup_desc.i45, label %skip_dtor.i44

lookup_desc.i45:                                  ; preds = %do_free.i41
  %idx.i46 = zext nneg i32 %tid.i43 to i64
  %slot.i47 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i46
  %desc.i48 = load ptr, ptr %slot.i47, align 8
  %45 = icmp eq ptr %desc.i48, null
  br i1 %45, label %skip_dtor.i44, label %read_dtor.i49

read_dtor.i49:                                    ; preds = %lookup_desc.i45
  %dtorp.i50 = getelementptr inbounds nuw i8, ptr %desc.i48, i64 16
  %dtor.i51 = load ptr, ptr %dtorp.i50, align 8
  %46 = icmp eq ptr %dtor.i51, null
  br i1 %46, label %skip_dtor.i44, label %call_dtor.i52

call_dtor.i52:                                    ; preds = %read_dtor.i49
  tail call void %dtor.i51(ptr nonnull %2)
  br label %skip_dtor.i44

skip_dtor.i44:                                    ; preds = %call_dtor.i52, %read_dtor.i49, %lookup_desc.i45, %do_free.i41
  tail call void @bucle_pool_free(ptr %hdr.i38)
  br label %bucle_arc_release.exit53

bucle_arc_release.exit53:                         ; preds = %bucle_arc_release.exit36, %skip_dtor.i44
  %47 = load ptr, ptr %0, align 8
  %48 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %49 = getelementptr inbounds nuw i8, ptr %48, i64 16
  %50 = load ptr, ptr %49, align 8, !tbaa !16
  store i8 33, ptr %50, align 1
  %51 = load ptr, ptr %49, align 8, !tbaa !16
  %52 = getelementptr inbounds nuw i8, ptr %51, i64 1
  store i8 0, ptr %52, align 1, !tbaa !21
  store i64 1, ptr %48, align 8, !tbaa !22
  %53 = icmp eq ptr %47, null
  br i1 %53, label %.thread, label %55

.thread:                                          ; preds = %bucle_arc_release.exit53
  %54 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  br label %pascal_string_concat.exit

55:                                               ; preds = %bucle_arc_release.exit53
  %56 = load i64, ptr %47, align 8, !tbaa !22
  %57 = add i64 %56, 1
  %58 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %57)
  %59 = getelementptr inbounds nuw i8, ptr %47, i64 16
  %60 = load ptr, ptr %59, align 8, !tbaa !16
  br label %pascal_string_concat.exit

pascal_string_concat.exit:                        ; preds = %.thread, %55
  %61 = phi ptr [ %58, %55 ], [ %54, %.thread ]
  %62 = phi i64 [ %57, %55 ], [ 1, %.thread ]
  %63 = phi i64 [ %56, %55 ], [ 0, %.thread ]
  %64 = phi ptr [ %60, %55 ], [ @kPascalEmptyStringData, %.thread ]
  %65 = getelementptr inbounds nuw i8, ptr %61, i64 16
  %66 = load ptr, ptr %65, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %66, ptr align 1 %64, i64 %63, i1 false)
  %67 = load ptr, ptr %65, align 8, !tbaa !16
  %68 = load ptr, ptr %49, align 8, !tbaa !16
  %69 = getelementptr inbounds i8, ptr %67, i64 %63
  %70 = load i8, ptr %68, align 1
  store i8 %70, ptr %69, align 1
  %71 = load ptr, ptr %65, align 8, !tbaa !16
  %72 = getelementptr inbounds i8, ptr %71, i64 %62
  store i8 0, ptr %72, align 1, !tbaa !21
  store i64 %62, ptr %61, align 8, !tbaa !22
  %hdr.i54 = getelementptr i8, ptr %61, i64 -16
  %rc.i55 = load i64, ptr %hdr.i54, align 8
  %73 = add i64 %rc.i55, 1
  store i64 %73, ptr %hdr.i54, align 8
  %74 = load ptr, ptr %0, align 8
  %75 = icmp eq ptr %74, null
  br i1 %75, label %bucle_arc_release.exit72, label %do_release.i56

do_release.i56:                                   ; preds = %pascal_string_concat.exit
  %hdr.i57 = getelementptr i8, ptr %74, i64 -16
  %rc.i58 = load i64, ptr %hdr.i57, align 4
  %rc1.i59 = add i64 %rc.i58, -1
  store i64 %rc1.i59, ptr %hdr.i57, align 4
  %76 = icmp eq i64 %rc1.i59, 0
  br i1 %76, label %do_free.i60, label %bucle_arc_release.exit72

do_free.i60:                                      ; preds = %do_release.i56
  %tidp.i61 = getelementptr i8, ptr %74, i64 -8
  %tid.i62 = load i32, ptr %tidp.i61, align 4
  %77 = add i32 %tid.i62, -1
  %78 = icmp ult i32 %77, 63
  br i1 %78, label %lookup_desc.i64, label %skip_dtor.i63

lookup_desc.i64:                                  ; preds = %do_free.i60
  %idx.i65 = zext nneg i32 %tid.i62 to i64
  %slot.i66 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i65
  %desc.i67 = load ptr, ptr %slot.i66, align 8
  %79 = icmp eq ptr %desc.i67, null
  br i1 %79, label %skip_dtor.i63, label %read_dtor.i68

read_dtor.i68:                                    ; preds = %lookup_desc.i64
  %dtorp.i69 = getelementptr inbounds nuw i8, ptr %desc.i67, i64 16
  %dtor.i70 = load ptr, ptr %dtorp.i69, align 8
  %80 = icmp eq ptr %dtor.i70, null
  br i1 %80, label %skip_dtor.i63, label %call_dtor.i71

call_dtor.i71:                                    ; preds = %read_dtor.i68
  tail call void %dtor.i70(ptr nonnull %74)
  br label %skip_dtor.i63

skip_dtor.i63:                                    ; preds = %call_dtor.i71, %read_dtor.i68, %lookup_desc.i64, %do_free.i60
  tail call void @bucle_pool_free(ptr %hdr.i57)
  br label %bucle_arc_release.exit72

bucle_arc_release.exit72:                         ; preds = %pascal_string_concat.exit, %do_release.i56, %skip_dtor.i63
  store ptr %61, ptr %0, align 8
  %rc.i75 = load i64, ptr %hdr.i54, align 4
  %rc1.i76 = add i64 %rc.i75, -1
  store i64 %rc1.i76, ptr %hdr.i54, align 4
  %81 = icmp eq i64 %rc1.i76, 0
  br i1 %81, label %do_free.i77, label %bucle_arc_release.exit89

do_free.i77:                                      ; preds = %bucle_arc_release.exit72
  %tidp.i78 = getelementptr i8, ptr %61, i64 -8
  %tid.i79 = load i32, ptr %tidp.i78, align 4
  %82 = add i32 %tid.i79, -1
  %83 = icmp ult i32 %82, 63
  br i1 %83, label %lookup_desc.i81, label %skip_dtor.i80

lookup_desc.i81:                                  ; preds = %do_free.i77
  %idx.i82 = zext nneg i32 %tid.i79 to i64
  %slot.i83 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i82
  %desc.i84 = load ptr, ptr %slot.i83, align 8
  %84 = icmp eq ptr %desc.i84, null
  br i1 %84, label %skip_dtor.i80, label %read_dtor.i85

read_dtor.i85:                                    ; preds = %lookup_desc.i81
  %dtorp.i86 = getelementptr inbounds nuw i8, ptr %desc.i84, i64 16
  %dtor.i87 = load ptr, ptr %dtorp.i86, align 8
  %85 = icmp eq ptr %dtor.i87, null
  br i1 %85, label %skip_dtor.i80, label %call_dtor.i88

call_dtor.i88:                                    ; preds = %read_dtor.i85
  tail call void %dtor.i87(ptr nonnull %61)
  br label %skip_dtor.i80

skip_dtor.i80:                                    ; preds = %call_dtor.i88, %read_dtor.i85, %lookup_desc.i81, %do_free.i77
  tail call void @bucle_pool_free(ptr %hdr.i54)
  br label %bucle_arc_release.exit89

bucle_arc_release.exit89:                         ; preds = %bucle_arc_release.exit72, %skip_dtor.i80
  %hdr.i91 = getelementptr i8, ptr %48, i64 -16
  %rc.i92 = load i64, ptr %hdr.i91, align 4
  %rc1.i93 = add i64 %rc.i92, -1
  store i64 %rc1.i93, ptr %hdr.i91, align 4
  %86 = icmp eq i64 %rc1.i93, 0
  br i1 %86, label %do_free.i94, label %bucle_arc_release.exit106

do_free.i94:                                      ; preds = %bucle_arc_release.exit89
  %tidp.i95 = getelementptr i8, ptr %48, i64 -8
  %tid.i96 = load i32, ptr %tidp.i95, align 4
  %87 = add i32 %tid.i96, -1
  %88 = icmp ult i32 %87, 63
  br i1 %88, label %lookup_desc.i98, label %skip_dtor.i97

lookup_desc.i98:                                  ; preds = %do_free.i94
  %idx.i99 = zext nneg i32 %tid.i96 to i64
  %slot.i100 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i99
  %desc.i101 = load ptr, ptr %slot.i100, align 8
  %89 = icmp eq ptr %desc.i101, null
  br i1 %89, label %skip_dtor.i97, label %read_dtor.i102

read_dtor.i102:                                   ; preds = %lookup_desc.i98
  %dtorp.i103 = getelementptr inbounds nuw i8, ptr %desc.i101, i64 16
  %dtor.i104 = load ptr, ptr %dtorp.i103, align 8
  %90 = icmp eq ptr %dtor.i104, null
  br i1 %90, label %skip_dtor.i97, label %call_dtor.i105

call_dtor.i105:                                   ; preds = %read_dtor.i102
  tail call void %dtor.i104(ptr nonnull %48)
  br label %skip_dtor.i97

skip_dtor.i97:                                    ; preds = %call_dtor.i105, %read_dtor.i102, %lookup_desc.i98, %do_free.i94
  tail call void @bucle_pool_free(ptr %hdr.i91)
  br label %bucle_arc_release.exit106

bucle_arc_release.exit106:                        ; preds = %bucle_arc_release.exit89, %skip_dtor.i97
  %91 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 2)
  %92 = getelementptr inbounds nuw i8, ptr %91, i64 16
  %93 = load ptr, ptr %92, align 8, !tbaa !16
  store i16 26994, ptr %93, align 1
  %94 = load ptr, ptr %92, align 8, !tbaa !16
  %95 = getelementptr inbounds nuw i8, ptr %94, i64 2
  store i8 0, ptr %95, align 1, !tbaa !21
  store i64 2, ptr %91, align 8, !tbaa !22
  %96 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 3)
  %97 = getelementptr inbounds nuw i8, ptr %96, i64 16
  %98 = load ptr, ptr %97, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(3) %98, ptr noundef nonnull align 1 dereferenceable(3) @.str.lit.44, i64 3, i1 false)
  %99 = load ptr, ptr %97, align 8, !tbaa !16
  %100 = getelementptr inbounds nuw i8, ptr %99, i64 3
  store i8 0, ptr %100, align 1, !tbaa !21
  store i64 3, ptr %96, align 8, !tbaa !22
  %101 = load i64, ptr %91, align 8, !tbaa !22
  %102 = add i64 %101, 3
  %103 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %102)
  %104 = getelementptr inbounds nuw i8, ptr %103, i64 16
  %105 = load ptr, ptr %104, align 8, !tbaa !16
  %106 = load ptr, ptr %92, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %105, ptr align 1 %106, i64 %101, i1 false)
  %107 = load ptr, ptr %104, align 8, !tbaa !16
  %108 = load ptr, ptr %97, align 8, !tbaa !16
  %109 = getelementptr inbounds i8, ptr %107, i64 %101
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(3) %109, ptr noundef nonnull align 1 dereferenceable(3) %108, i64 3, i1 false)
  %110 = load ptr, ptr %104, align 8, !tbaa !16
  %111 = getelementptr inbounds i8, ptr %110, i64 %102
  store i8 0, ptr %111, align 1, !tbaa !21
  store i64 %102, ptr %103, align 8, !tbaa !22
  %112 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %hdr.i107 = getelementptr i8, ptr %103, i64 -16
  %rc.i108 = load i64, ptr %hdr.i107, align 8
  %113 = add i64 %rc.i108, 1
  store i64 %113, ptr %hdr.i107, align 8
  %114 = load ptr, ptr %112, align 8
  %115 = icmp eq ptr %114, null
  br i1 %115, label %bucle_arc_release.exit125, label %do_release.i109

do_release.i109:                                  ; preds = %bucle_arc_release.exit106
  %hdr.i110 = getelementptr i8, ptr %114, i64 -16
  %rc.i111 = load i64, ptr %hdr.i110, align 4
  %rc1.i112 = add i64 %rc.i111, -1
  store i64 %rc1.i112, ptr %hdr.i110, align 4
  %116 = icmp eq i64 %rc1.i112, 0
  br i1 %116, label %do_free.i113, label %bucle_arc_release.exit125

do_free.i113:                                     ; preds = %do_release.i109
  %tidp.i114 = getelementptr i8, ptr %114, i64 -8
  %tid.i115 = load i32, ptr %tidp.i114, align 4
  %117 = add i32 %tid.i115, -1
  %118 = icmp ult i32 %117, 63
  br i1 %118, label %lookup_desc.i117, label %skip_dtor.i116

lookup_desc.i117:                                 ; preds = %do_free.i113
  %idx.i118 = zext nneg i32 %tid.i115 to i64
  %slot.i119 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i118
  %desc.i120 = load ptr, ptr %slot.i119, align 8
  %119 = icmp eq ptr %desc.i120, null
  br i1 %119, label %skip_dtor.i116, label %read_dtor.i121

read_dtor.i121:                                   ; preds = %lookup_desc.i117
  %dtorp.i122 = getelementptr inbounds nuw i8, ptr %desc.i120, i64 16
  %dtor.i123 = load ptr, ptr %dtorp.i122, align 8
  %120 = icmp eq ptr %dtor.i123, null
  br i1 %120, label %skip_dtor.i116, label %call_dtor.i124

call_dtor.i124:                                   ; preds = %read_dtor.i121
  tail call void %dtor.i123(ptr nonnull %114)
  br label %skip_dtor.i116

skip_dtor.i116:                                   ; preds = %call_dtor.i124, %read_dtor.i121, %lookup_desc.i117, %do_free.i113
  tail call void @bucle_pool_free(ptr %hdr.i110)
  br label %bucle_arc_release.exit125

bucle_arc_release.exit125:                        ; preds = %bucle_arc_release.exit106, %do_release.i109, %skip_dtor.i116
  store ptr %103, ptr %112, align 8
  %rc.i128 = load i64, ptr %hdr.i107, align 4
  %rc1.i129 = add i64 %rc.i128, -1
  store i64 %rc1.i129, ptr %hdr.i107, align 4
  %121 = icmp eq i64 %rc1.i129, 0
  br i1 %121, label %do_free.i130, label %bucle_arc_release.exit142

do_free.i130:                                     ; preds = %bucle_arc_release.exit125
  %tidp.i131 = getelementptr i8, ptr %103, i64 -8
  %tid.i132 = load i32, ptr %tidp.i131, align 4
  %122 = add i32 %tid.i132, -1
  %123 = icmp ult i32 %122, 63
  br i1 %123, label %lookup_desc.i134, label %skip_dtor.i133

lookup_desc.i134:                                 ; preds = %do_free.i130
  %idx.i135 = zext nneg i32 %tid.i132 to i64
  %slot.i136 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i135
  %desc.i137 = load ptr, ptr %slot.i136, align 8
  %124 = icmp eq ptr %desc.i137, null
  br i1 %124, label %skip_dtor.i133, label %read_dtor.i138

read_dtor.i138:                                   ; preds = %lookup_desc.i134
  %dtorp.i139 = getelementptr inbounds nuw i8, ptr %desc.i137, i64 16
  %dtor.i140 = load ptr, ptr %dtorp.i139, align 8
  %125 = icmp eq ptr %dtor.i140, null
  br i1 %125, label %skip_dtor.i133, label %call_dtor.i141

call_dtor.i141:                                   ; preds = %read_dtor.i138
  tail call void %dtor.i140(ptr nonnull %103)
  br label %skip_dtor.i133

skip_dtor.i133:                                   ; preds = %call_dtor.i141, %read_dtor.i138, %lookup_desc.i134, %do_free.i130
  tail call void @bucle_pool_free(ptr %hdr.i107)
  br label %bucle_arc_release.exit142

bucle_arc_release.exit142:                        ; preds = %bucle_arc_release.exit125, %skip_dtor.i133
  %hdr.i144 = getelementptr i8, ptr %96, i64 -16
  %rc.i145 = load i64, ptr %hdr.i144, align 4
  %rc1.i146 = add i64 %rc.i145, -1
  store i64 %rc1.i146, ptr %hdr.i144, align 4
  %126 = icmp eq i64 %rc1.i146, 0
  br i1 %126, label %do_free.i147, label %bucle_arc_release.exit159

do_free.i147:                                     ; preds = %bucle_arc_release.exit142
  %tidp.i148 = getelementptr i8, ptr %96, i64 -8
  %tid.i149 = load i32, ptr %tidp.i148, align 4
  %127 = add i32 %tid.i149, -1
  %128 = icmp ult i32 %127, 63
  br i1 %128, label %lookup_desc.i151, label %skip_dtor.i150

lookup_desc.i151:                                 ; preds = %do_free.i147
  %idx.i152 = zext nneg i32 %tid.i149 to i64
  %slot.i153 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i152
  %desc.i154 = load ptr, ptr %slot.i153, align 8
  %129 = icmp eq ptr %desc.i154, null
  br i1 %129, label %skip_dtor.i150, label %read_dtor.i155

read_dtor.i155:                                   ; preds = %lookup_desc.i151
  %dtorp.i156 = getelementptr inbounds nuw i8, ptr %desc.i154, i64 16
  %dtor.i157 = load ptr, ptr %dtorp.i156, align 8
  %130 = icmp eq ptr %dtor.i157, null
  br i1 %130, label %skip_dtor.i150, label %call_dtor.i158

call_dtor.i158:                                   ; preds = %read_dtor.i155
  tail call void %dtor.i157(ptr nonnull %96)
  br label %skip_dtor.i150

skip_dtor.i150:                                   ; preds = %call_dtor.i158, %read_dtor.i155, %lookup_desc.i151, %do_free.i147
  tail call void @bucle_pool_free(ptr %hdr.i144)
  br label %bucle_arc_release.exit159

bucle_arc_release.exit159:                        ; preds = %bucle_arc_release.exit142, %skip_dtor.i150
  %hdr.i161 = getelementptr i8, ptr %91, i64 -16
  %rc.i162 = load i64, ptr %hdr.i161, align 4
  %rc1.i163 = add i64 %rc.i162, -1
  store i64 %rc1.i163, ptr %hdr.i161, align 4
  %131 = icmp eq i64 %rc1.i163, 0
  br i1 %131, label %do_free.i164, label %bucle_arc_release.exit176

do_free.i164:                                     ; preds = %bucle_arc_release.exit159
  %tidp.i165 = getelementptr i8, ptr %91, i64 -8
  %tid.i166 = load i32, ptr %tidp.i165, align 4
  %132 = add i32 %tid.i166, -1
  %133 = icmp ult i32 %132, 63
  br i1 %133, label %lookup_desc.i168, label %skip_dtor.i167

lookup_desc.i168:                                 ; preds = %do_free.i164
  %idx.i169 = zext nneg i32 %tid.i166 to i64
  %slot.i170 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i169
  %desc.i171 = load ptr, ptr %slot.i170, align 8
  %134 = icmp eq ptr %desc.i171, null
  br i1 %134, label %skip_dtor.i167, label %read_dtor.i172

read_dtor.i172:                                   ; preds = %lookup_desc.i168
  %dtorp.i173 = getelementptr inbounds nuw i8, ptr %desc.i171, i64 16
  %dtor.i174 = load ptr, ptr %dtorp.i173, align 8
  %135 = icmp eq ptr %dtor.i174, null
  br i1 %135, label %skip_dtor.i167, label %call_dtor.i175

call_dtor.i175:                                   ; preds = %read_dtor.i172
  tail call void %dtor.i174(ptr nonnull %91)
  br label %skip_dtor.i167

skip_dtor.i167:                                   ; preds = %call_dtor.i175, %read_dtor.i172, %lookup_desc.i168, %do_free.i164
  tail call void @bucle_pool_free(ptr %hdr.i161)
  br label %bucle_arc_release.exit176

bucle_arc_release.exit176:                        ; preds = %bucle_arc_release.exit159, %skip_dtor.i167
  %136 = load ptr, ptr %0, align 8
  %137 = icmp eq ptr %136, null
  br i1 %137, label %pascal_string_length.exit, label %138

138:                                              ; preds = %bucle_arc_release.exit176
  %139 = load i64, ptr %136, align 8, !tbaa !22
  br label %pascal_string_length.exit

pascal_string_length.exit:                        ; preds = %bucle_arc_release.exit176, %138
  %140 = phi i64 [ %139, %138 ], [ 0, %bucle_arc_release.exit176 ]
  %141 = add i64 %140, %1
  %142 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %141)
  %putchar.i = tail call i32 @putchar(i32 10)
  ret void
}

; Function Attrs: uwtable
define internal fastcc void @__bucle.src.5.whole(ptr nonnull captures(none) initializes((0, 16)) %0, i64 %1) unnamed_addr #0 {
entry:
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %0, i8 0, i64 16, i1 false)
  %2 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 2)
  %3 = getelementptr inbounds nuw i8, ptr %2, i64 16
  %4 = load ptr, ptr %3, align 8, !tbaa !16
  store i16 29811, ptr %4, align 1
  %5 = load ptr, ptr %3, align 8, !tbaa !16
  %6 = getelementptr inbounds nuw i8, ptr %5, i64 2
  store i8 0, ptr %6, align 1, !tbaa !21
  store i64 2, ptr %2, align 8, !tbaa !22
  %7 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 3)
  %8 = getelementptr inbounds nuw i8, ptr %7, i64 16
  %9 = load ptr, ptr %8, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(3) %9, ptr noundef nonnull align 1 dereferenceable(3) @.str.lit.76, i64 3, i1 false)
  %10 = load ptr, ptr %8, align 8, !tbaa !16
  %11 = getelementptr inbounds nuw i8, ptr %10, i64 3
  store i8 0, ptr %11, align 1, !tbaa !21
  store i64 3, ptr %7, align 8, !tbaa !22
  %12 = load i64, ptr %2, align 8, !tbaa !22
  %13 = add i64 %12, 3
  %14 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %13)
  %15 = getelementptr inbounds nuw i8, ptr %14, i64 16
  %16 = load ptr, ptr %15, align 8, !tbaa !16
  %17 = load ptr, ptr %3, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %16, ptr align 1 %17, i64 %12, i1 false)
  %18 = load ptr, ptr %15, align 8, !tbaa !16
  %19 = load ptr, ptr %8, align 8, !tbaa !16
  %20 = getelementptr inbounds i8, ptr %18, i64 %12
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(3) %20, ptr noundef nonnull align 1 dereferenceable(3) %19, i64 3, i1 false)
  %21 = load ptr, ptr %15, align 8, !tbaa !16
  %22 = getelementptr inbounds i8, ptr %21, i64 %13
  store i8 0, ptr %22, align 1, !tbaa !21
  store i64 %13, ptr %14, align 8, !tbaa !22
  %hdr.i = getelementptr i8, ptr %14, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 8
  %23 = add i64 %rc.i, 1
  store i64 %23, ptr %hdr.i, align 8
  %24 = load ptr, ptr %0, align 8
  %25 = icmp eq ptr %24, null
  br i1 %25, label %bucle_arc_release.exit, label %do_release.i

do_release.i:                                     ; preds = %entry
  %hdr.i1 = getelementptr i8, ptr %24, i64 -16
  %rc.i2 = load i64, ptr %hdr.i1, align 4
  %rc1.i = add i64 %rc.i2, -1
  store i64 %rc1.i, ptr %hdr.i1, align 4
  %26 = icmp eq i64 %rc1.i, 0
  br i1 %26, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %do_release.i
  %tidp.i = getelementptr i8, ptr %24, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %27 = add i32 %tid.i, -1
  %28 = icmp ult i32 %27, 63
  br i1 %28, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %29 = icmp eq ptr %desc.i, null
  br i1 %29, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %30 = icmp eq ptr %dtor.i, null
  br i1 %30, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %24)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @bucle_pool_free(ptr %hdr.i1)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %entry, %do_release.i, %skip_dtor.i
  store ptr %14, ptr %0, align 8
  %rc.i5 = load i64, ptr %hdr.i, align 4
  %rc1.i6 = add i64 %rc.i5, -1
  store i64 %rc1.i6, ptr %hdr.i, align 4
  %31 = icmp eq i64 %rc1.i6, 0
  br i1 %31, label %do_free.i7, label %bucle_arc_release.exit19

do_free.i7:                                       ; preds = %bucle_arc_release.exit
  %tidp.i8 = getelementptr i8, ptr %14, i64 -8
  %tid.i9 = load i32, ptr %tidp.i8, align 4
  %32 = add i32 %tid.i9, -1
  %33 = icmp ult i32 %32, 63
  br i1 %33, label %lookup_desc.i11, label %skip_dtor.i10

lookup_desc.i11:                                  ; preds = %do_free.i7
  %idx.i12 = zext nneg i32 %tid.i9 to i64
  %slot.i13 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i12
  %desc.i14 = load ptr, ptr %slot.i13, align 8
  %34 = icmp eq ptr %desc.i14, null
  br i1 %34, label %skip_dtor.i10, label %read_dtor.i15

read_dtor.i15:                                    ; preds = %lookup_desc.i11
  %dtorp.i16 = getelementptr inbounds nuw i8, ptr %desc.i14, i64 16
  %dtor.i17 = load ptr, ptr %dtorp.i16, align 8
  %35 = icmp eq ptr %dtor.i17, null
  br i1 %35, label %skip_dtor.i10, label %call_dtor.i18

call_dtor.i18:                                    ; preds = %read_dtor.i15
  tail call void %dtor.i17(ptr nonnull %14)
  br label %skip_dtor.i10

skip_dtor.i10:                                    ; preds = %call_dtor.i18, %read_dtor.i15, %lookup_desc.i11, %do_free.i7
  tail call void @bucle_pool_free(ptr %hdr.i)
  br label %bucle_arc_release.exit19

bucle_arc_release.exit19:                         ; preds = %bucle_arc_release.exit, %skip_dtor.i10
  %hdr.i21 = getelementptr i8, ptr %7, i64 -16
  %rc.i22 = load i64, ptr %hdr.i21, align 4
  %rc1.i23 = add i64 %rc.i22, -1
  store i64 %rc1.i23, ptr %hdr.i21, align 4
  %36 = icmp eq i64 %rc1.i23, 0
  br i1 %36, label %do_free.i24, label %bucle_arc_release.exit36

do_free.i24:                                      ; preds = %bucle_arc_release.exit19
  %tidp.i25 = getelementptr i8, ptr %7, i64 -8
  %tid.i26 = load i32, ptr %tidp.i25, align 4
  %37 = add i32 %tid.i26, -1
  %38 = icmp ult i32 %37, 63
  br i1 %38, label %lookup_desc.i28, label %skip_dtor.i27

lookup_desc.i28:                                  ; preds = %do_free.i24
  %idx.i29 = zext nneg i32 %tid.i26 to i64
  %slot.i30 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i29
  %desc.i31 = load ptr, ptr %slot.i30, align 8
  %39 = icmp eq ptr %desc.i31, null
  br i1 %39, label %skip_dtor.i27, label %read_dtor.i32

read_dtor.i32:                                    ; preds = %lookup_desc.i28
  %dtorp.i33 = getelementptr inbounds nuw i8, ptr %desc.i31, i64 16
  %dtor.i34 = load ptr, ptr %dtorp.i33, align 8
  %40 = icmp eq ptr %dtor.i34, null
  br i1 %40, label %skip_dtor.i27, label %call_dtor.i35

call_dtor.i35:                                    ; preds = %read_dtor.i32
  tail call void %dtor.i34(ptr nonnull %7)
  br label %skip_dtor.i27

skip_dtor.i27:                                    ; preds = %call_dtor.i35, %read_dtor.i32, %lookup_desc.i28, %do_free.i24
  tail call void @bucle_pool_free(ptr %hdr.i21)
  br label %bucle_arc_release.exit36

bucle_arc_release.exit36:                         ; preds = %bucle_arc_release.exit19, %skip_dtor.i27
  %hdr.i38 = getelementptr i8, ptr %2, i64 -16
  %rc.i39 = load i64, ptr %hdr.i38, align 4
  %rc1.i40 = add i64 %rc.i39, -1
  store i64 %rc1.i40, ptr %hdr.i38, align 4
  %41 = icmp eq i64 %rc1.i40, 0
  br i1 %41, label %do_free.i41, label %bucle_arc_release.exit72

do_free.i41:                                      ; preds = %bucle_arc_release.exit36
  %tidp.i42 = getelementptr i8, ptr %2, i64 -8
  %tid.i43 = load i32, ptr %tidp.i42, align 4
  %42 = add i32 %tid.i43, -1
  %43 = icmp ult i32 %42, 63
  br i1 %43, label %lookup_desc.i45, label %skip_dtor.i44

lookup_desc.i45:                                  ; preds = %do_free.i41
  %idx.i46 = zext nneg i32 %tid.i43 to i64
  %slot.i47 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i46
  %desc.i48 = load ptr, ptr %slot.i47, align 8
  %44 = icmp eq ptr %desc.i48, null
  br i1 %44, label %skip_dtor.i44, label %read_dtor.i49

read_dtor.i49:                                    ; preds = %lookup_desc.i45
  %dtorp.i50 = getelementptr inbounds nuw i8, ptr %desc.i48, i64 16
  %dtor.i51 = load ptr, ptr %dtorp.i50, align 8
  %45 = icmp eq ptr %dtor.i51, null
  br i1 %45, label %skip_dtor.i44, label %call_dtor.i52

call_dtor.i52:                                    ; preds = %read_dtor.i49
  tail call void %dtor.i51(ptr nonnull %2)
  br label %skip_dtor.i44

skip_dtor.i44:                                    ; preds = %call_dtor.i52, %read_dtor.i49, %lookup_desc.i45, %do_free.i41
  tail call void @bucle_pool_free(ptr %hdr.i38)
  br label %bucle_arc_release.exit72

bucle_arc_release.exit72:                         ; preds = %skip_dtor.i44, %bucle_arc_release.exit36
  %46 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 2)
  %47 = getelementptr inbounds nuw i8, ptr %46, i64 16
  %48 = load ptr, ptr %47, align 8, !tbaa !16
  store i16 28789, ptr %48, align 1
  %49 = load ptr, ptr %47, align 8, !tbaa !16
  %50 = getelementptr inbounds nuw i8, ptr %49, i64 2
  store i8 0, ptr %50, align 1, !tbaa !21
  store i64 2, ptr %46, align 8, !tbaa !22
  %51 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 3)
  %52 = getelementptr inbounds nuw i8, ptr %51, i64 16
  %53 = load ptr, ptr %52, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(3) %53, ptr noundef nonnull align 1 dereferenceable(3) @.str.lit.90, i64 3, i1 false)
  %54 = load ptr, ptr %52, align 8, !tbaa !16
  %55 = getelementptr inbounds nuw i8, ptr %54, i64 3
  store i8 0, ptr %55, align 1, !tbaa !21
  store i64 3, ptr %51, align 8, !tbaa !22
  %56 = load i64, ptr %46, align 8, !tbaa !22
  %57 = add i64 %56, 3
  %58 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %57)
  %59 = getelementptr inbounds nuw i8, ptr %58, i64 16
  %60 = load ptr, ptr %59, align 8, !tbaa !16
  %61 = load ptr, ptr %47, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %60, ptr align 1 %61, i64 %56, i1 false)
  %62 = load ptr, ptr %59, align 8, !tbaa !16
  %63 = load ptr, ptr %52, align 8, !tbaa !16
  %64 = getelementptr inbounds i8, ptr %62, i64 %56
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(3) %64, ptr noundef nonnull align 1 dereferenceable(3) %63, i64 3, i1 false)
  %65 = load ptr, ptr %59, align 8, !tbaa !16
  %66 = getelementptr inbounds i8, ptr %65, i64 %57
  store i8 0, ptr %66, align 1, !tbaa !21
  store i64 %57, ptr %58, align 8, !tbaa !22
  %hdr.i54 = getelementptr i8, ptr %58, i64 -16
  %rc.i55 = load i64, ptr %hdr.i54, align 8
  %67 = icmp eq i64 %rc.i55, 0
  br i1 %67, label %do_free.i77, label %bucle_arc_release.exit89

do_free.i77:                                      ; preds = %bucle_arc_release.exit72
  %tidp.i78 = getelementptr i8, ptr %58, i64 -8
  %tid.i79 = load i32, ptr %tidp.i78, align 4
  %68 = add i32 %tid.i79, -1
  %69 = icmp ult i32 %68, 63
  br i1 %69, label %lookup_desc.i81, label %skip_dtor.i80

lookup_desc.i81:                                  ; preds = %do_free.i77
  %idx.i82 = zext nneg i32 %tid.i79 to i64
  %slot.i83 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i82
  %desc.i84 = load ptr, ptr %slot.i83, align 8
  %70 = icmp eq ptr %desc.i84, null
  br i1 %70, label %skip_dtor.i80, label %read_dtor.i85

read_dtor.i85:                                    ; preds = %lookup_desc.i81
  %dtorp.i86 = getelementptr inbounds nuw i8, ptr %desc.i84, i64 16
  %dtor.i87 = load ptr, ptr %dtorp.i86, align 8
  %71 = icmp eq ptr %dtor.i87, null
  br i1 %71, label %skip_dtor.i80, label %call_dtor.i88

call_dtor.i88:                                    ; preds = %read_dtor.i85
  tail call void %dtor.i87(ptr nonnull %58)
  br label %skip_dtor.i80

skip_dtor.i80:                                    ; preds = %call_dtor.i88, %read_dtor.i85, %lookup_desc.i81, %do_free.i77
  tail call void @bucle_pool_free(ptr %hdr.i54)
  br label %bucle_arc_release.exit89

bucle_arc_release.exit89:                         ; preds = %bucle_arc_release.exit72, %skip_dtor.i80
  %hdr.i91 = getelementptr i8, ptr %51, i64 -16
  %rc.i92 = load i64, ptr %hdr.i91, align 4
  %rc1.i93 = add i64 %rc.i92, -1
  store i64 %rc1.i93, ptr %hdr.i91, align 4
  %72 = icmp eq i64 %rc1.i93, 0
  br i1 %72, label %do_free.i94, label %bucle_arc_release.exit106

do_free.i94:                                      ; preds = %bucle_arc_release.exit89
  %tidp.i95 = getelementptr i8, ptr %51, i64 -8
  %tid.i96 = load i32, ptr %tidp.i95, align 4
  %73 = add i32 %tid.i96, -1
  %74 = icmp ult i32 %73, 63
  br i1 %74, label %lookup_desc.i98, label %skip_dtor.i97

lookup_desc.i98:                                  ; preds = %do_free.i94
  %idx.i99 = zext nneg i32 %tid.i96 to i64
  %slot.i100 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i99
  %desc.i101 = load ptr, ptr %slot.i100, align 8
  %75 = icmp eq ptr %desc.i101, null
  br i1 %75, label %skip_dtor.i97, label %read_dtor.i102

read_dtor.i102:                                   ; preds = %lookup_desc.i98
  %dtorp.i103 = getelementptr inbounds nuw i8, ptr %desc.i101, i64 16
  %dtor.i104 = load ptr, ptr %dtorp.i103, align 8
  %76 = icmp eq ptr %dtor.i104, null
  br i1 %76, label %skip_dtor.i97, label %call_dtor.i105

call_dtor.i105:                                   ; preds = %read_dtor.i102
  tail call void %dtor.i104(ptr nonnull %51)
  br label %skip_dtor.i97

skip_dtor.i97:                                    ; preds = %call_dtor.i105, %read_dtor.i102, %lookup_desc.i98, %do_free.i94
  tail call void @bucle_pool_free(ptr %hdr.i91)
  br label %bucle_arc_release.exit106

bucle_arc_release.exit106:                        ; preds = %bucle_arc_release.exit89, %skip_dtor.i97
  %hdr.i108 = getelementptr i8, ptr %46, i64 -16
  %rc.i109 = load i64, ptr %hdr.i108, align 4
  %rc1.i110 = add i64 %rc.i109, -1
  store i64 %rc1.i110, ptr %hdr.i108, align 4
  %77 = icmp eq i64 %rc1.i110, 0
  br i1 %77, label %do_free.i111, label %bucle_arc_release.exit142

do_free.i111:                                     ; preds = %bucle_arc_release.exit106
  %tidp.i112 = getelementptr i8, ptr %46, i64 -8
  %tid.i113 = load i32, ptr %tidp.i112, align 4
  %78 = add i32 %tid.i113, -1
  %79 = icmp ult i32 %78, 63
  br i1 %79, label %lookup_desc.i115, label %skip_dtor.i114

lookup_desc.i115:                                 ; preds = %do_free.i111
  %idx.i116 = zext nneg i32 %tid.i113 to i64
  %slot.i117 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i116
  %desc.i118 = load ptr, ptr %slot.i117, align 8
  %80 = icmp eq ptr %desc.i118, null
  br i1 %80, label %skip_dtor.i114, label %read_dtor.i119

read_dtor.i119:                                   ; preds = %lookup_desc.i115
  %dtorp.i120 = getelementptr inbounds nuw i8, ptr %desc.i118, i64 16
  %dtor.i121 = load ptr, ptr %dtorp.i120, align 8
  %81 = icmp eq ptr %dtor.i121, null
  br i1 %81, label %skip_dtor.i114, label %call_dtor.i122

call_dtor.i122:                                   ; preds = %read_dtor.i119
  tail call void %dtor.i121(ptr nonnull %46)
  br label %skip_dtor.i114

skip_dtor.i114:                                   ; preds = %call_dtor.i122, %read_dtor.i119, %lookup_desc.i115, %do_free.i111
  tail call void @bucle_pool_free(ptr %hdr.i108)
  br label %bucle_arc_release.exit142

bucle_arc_release.exit142:                        ; preds = %skip_dtor.i114, %bucle_arc_release.exit106
  %82 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 2)
  %83 = getelementptr inbounds nuw i8, ptr %82, i64 16
  %84 = load ptr, ptr %83, align 8, !tbaa !16
  store i16 28524, ptr %84, align 1
  %85 = load ptr, ptr %83, align 8, !tbaa !16
  %86 = getelementptr inbounds nuw i8, ptr %85, i64 2
  store i8 0, ptr %86, align 1, !tbaa !21
  store i64 2, ptr %82, align 8, !tbaa !22
  %87 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 3)
  %88 = getelementptr inbounds nuw i8, ptr %87, i64 16
  %89 = load ptr, ptr %88, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(3) %89, ptr noundef nonnull align 1 dereferenceable(3) @.str.lit.104, i64 3, i1 false)
  %90 = load ptr, ptr %88, align 8, !tbaa !16
  %91 = getelementptr inbounds nuw i8, ptr %90, i64 3
  store i8 0, ptr %91, align 1, !tbaa !21
  store i64 3, ptr %87, align 8, !tbaa !22
  %92 = load i64, ptr %82, align 8, !tbaa !22
  %93 = add i64 %92, 3
  %94 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %93)
  %95 = getelementptr inbounds nuw i8, ptr %94, i64 16
  %96 = load ptr, ptr %95, align 8, !tbaa !16
  %97 = load ptr, ptr %83, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %96, ptr align 1 %97, i64 %92, i1 false)
  %98 = load ptr, ptr %95, align 8, !tbaa !16
  %99 = load ptr, ptr %88, align 8, !tbaa !16
  %100 = getelementptr inbounds i8, ptr %98, i64 %92
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(3) %100, ptr noundef nonnull align 1 dereferenceable(3) %99, i64 3, i1 false)
  %101 = load ptr, ptr %95, align 8, !tbaa !16
  %102 = getelementptr inbounds i8, ptr %101, i64 %93
  store i8 0, ptr %102, align 1, !tbaa !21
  store i64 %93, ptr %94, align 8, !tbaa !22
  %hdr.i124 = getelementptr i8, ptr %94, i64 -16
  %rc.i125 = load i64, ptr %hdr.i124, align 8
  %103 = icmp eq i64 %rc.i125, 0
  br i1 %103, label %do_free.i147, label %bucle_arc_release.exit159

do_free.i147:                                     ; preds = %bucle_arc_release.exit142
  %tidp.i148 = getelementptr i8, ptr %94, i64 -8
  %tid.i149 = load i32, ptr %tidp.i148, align 4
  %104 = add i32 %tid.i149, -1
  %105 = icmp ult i32 %104, 63
  br i1 %105, label %lookup_desc.i151, label %skip_dtor.i150

lookup_desc.i151:                                 ; preds = %do_free.i147
  %idx.i152 = zext nneg i32 %tid.i149 to i64
  %slot.i153 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i152
  %desc.i154 = load ptr, ptr %slot.i153, align 8
  %106 = icmp eq ptr %desc.i154, null
  br i1 %106, label %skip_dtor.i150, label %read_dtor.i155

read_dtor.i155:                                   ; preds = %lookup_desc.i151
  %dtorp.i156 = getelementptr inbounds nuw i8, ptr %desc.i154, i64 16
  %dtor.i157 = load ptr, ptr %dtorp.i156, align 8
  %107 = icmp eq ptr %dtor.i157, null
  br i1 %107, label %skip_dtor.i150, label %call_dtor.i158

call_dtor.i158:                                   ; preds = %read_dtor.i155
  tail call void %dtor.i157(ptr nonnull %94)
  br label %skip_dtor.i150

skip_dtor.i150:                                   ; preds = %call_dtor.i158, %read_dtor.i155, %lookup_desc.i151, %do_free.i147
  tail call void @bucle_pool_free(ptr %hdr.i124)
  br label %bucle_arc_release.exit159

bucle_arc_release.exit159:                        ; preds = %bucle_arc_release.exit142, %skip_dtor.i150
  %hdr.i161 = getelementptr i8, ptr %87, i64 -16
  %rc.i162 = load i64, ptr %hdr.i161, align 4
  %rc1.i163 = add i64 %rc.i162, -1
  store i64 %rc1.i163, ptr %hdr.i161, align 4
  %108 = icmp eq i64 %rc1.i163, 0
  br i1 %108, label %do_free.i164, label %bucle_arc_release.exit176

do_free.i164:                                     ; preds = %bucle_arc_release.exit159
  %tidp.i165 = getelementptr i8, ptr %87, i64 -8
  %tid.i166 = load i32, ptr %tidp.i165, align 4
  %109 = add i32 %tid.i166, -1
  %110 = icmp ult i32 %109, 63
  br i1 %110, label %lookup_desc.i168, label %skip_dtor.i167

lookup_desc.i168:                                 ; preds = %do_free.i164
  %idx.i169 = zext nneg i32 %tid.i166 to i64
  %slot.i170 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i169
  %desc.i171 = load ptr, ptr %slot.i170, align 8
  %111 = icmp eq ptr %desc.i171, null
  br i1 %111, label %skip_dtor.i167, label %read_dtor.i172

read_dtor.i172:                                   ; preds = %lookup_desc.i168
  %dtorp.i173 = getelementptr inbounds nuw i8, ptr %desc.i171, i64 16
  %dtor.i174 = load ptr, ptr %dtorp.i173, align 8
  %112 = icmp eq ptr %dtor.i174, null
  br i1 %112, label %skip_dtor.i167, label %call_dtor.i175

call_dtor.i175:                                   ; preds = %read_dtor.i172
  tail call void %dtor.i174(ptr nonnull %87)
  br label %skip_dtor.i167

skip_dtor.i167:                                   ; preds = %call_dtor.i175, %read_dtor.i172, %lookup_desc.i168, %do_free.i164
  tail call void @bucle_pool_free(ptr %hdr.i161)
  br label %bucle_arc_release.exit176

bucle_arc_release.exit176:                        ; preds = %bucle_arc_release.exit159, %skip_dtor.i167
  %hdr.i178 = getelementptr i8, ptr %82, i64 -16
  %rc.i179 = load i64, ptr %hdr.i178, align 4
  %rc1.i180 = add i64 %rc.i179, -1
  store i64 %rc1.i180, ptr %hdr.i178, align 4
  %113 = icmp eq i64 %rc1.i180, 0
  br i1 %113, label %do_free.i181, label %bucle_arc_release.exit193

do_free.i181:                                     ; preds = %bucle_arc_release.exit176
  %tidp.i182 = getelementptr i8, ptr %82, i64 -8
  %tid.i183 = load i32, ptr %tidp.i182, align 4
  %114 = add i32 %tid.i183, -1
  %115 = icmp ult i32 %114, 63
  br i1 %115, label %lookup_desc.i185, label %skip_dtor.i184

lookup_desc.i185:                                 ; preds = %do_free.i181
  %idx.i186 = zext nneg i32 %tid.i183 to i64
  %slot.i187 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i186
  %desc.i188 = load ptr, ptr %slot.i187, align 8
  %116 = icmp eq ptr %desc.i188, null
  br i1 %116, label %skip_dtor.i184, label %read_dtor.i189

read_dtor.i189:                                   ; preds = %lookup_desc.i185
  %dtorp.i190 = getelementptr inbounds nuw i8, ptr %desc.i188, i64 16
  %dtor.i191 = load ptr, ptr %dtorp.i190, align 8
  %117 = icmp eq ptr %dtor.i191, null
  br i1 %117, label %skip_dtor.i184, label %call_dtor.i192

call_dtor.i192:                                   ; preds = %read_dtor.i189
  tail call void %dtor.i191(ptr nonnull %82)
  br label %skip_dtor.i184

skip_dtor.i184:                                   ; preds = %call_dtor.i192, %read_dtor.i189, %lookup_desc.i185, %do_free.i181
  tail call void @bucle_pool_free(ptr %hdr.i178)
  br label %bucle_arc_release.exit193

bucle_arc_release.exit193:                        ; preds = %bucle_arc_release.exit176, %skip_dtor.i184
  %118 = load ptr, ptr %0, align 8
  %119 = icmp eq ptr %118, null
  br i1 %119, label %bucle_arc_release.exit210, label %do_release.i194

do_release.i194:                                  ; preds = %bucle_arc_release.exit193
  %hdr.i195 = getelementptr i8, ptr %118, i64 -16
  %rc.i196 = load i64, ptr %hdr.i195, align 4
  %rc1.i197 = add i64 %rc.i196, -1
  store i64 %rc1.i197, ptr %hdr.i195, align 4
  %120 = icmp eq i64 %rc1.i197, 0
  br i1 %120, label %do_free.i198, label %bucle_arc_release.exit210

do_free.i198:                                     ; preds = %do_release.i194
  %tidp.i199 = getelementptr i8, ptr %118, i64 -8
  %tid.i200 = load i32, ptr %tidp.i199, align 4
  %121 = add i32 %tid.i200, -1
  %122 = icmp ult i32 %121, 63
  br i1 %122, label %lookup_desc.i202, label %skip_dtor.i201

lookup_desc.i202:                                 ; preds = %do_free.i198
  %idx.i203 = zext nneg i32 %tid.i200 to i64
  %slot.i204 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i203
  %desc.i205 = load ptr, ptr %slot.i204, align 8
  %123 = icmp eq ptr %desc.i205, null
  br i1 %123, label %skip_dtor.i201, label %read_dtor.i206

read_dtor.i206:                                   ; preds = %lookup_desc.i202
  %dtorp.i207 = getelementptr inbounds nuw i8, ptr %desc.i205, i64 16
  %dtor.i208 = load ptr, ptr %dtorp.i207, align 8
  %124 = icmp eq ptr %dtor.i208, null
  br i1 %124, label %skip_dtor.i201, label %call_dtor.i209

call_dtor.i209:                                   ; preds = %read_dtor.i206
  tail call void %dtor.i208(ptr nonnull %118)
  br label %skip_dtor.i201

skip_dtor.i201:                                   ; preds = %call_dtor.i209, %read_dtor.i206, %lookup_desc.i202, %do_free.i198
  tail call void @bucle_pool_free(ptr %hdr.i195)
  br label %bucle_arc_release.exit210

bucle_arc_release.exit210:                        ; preds = %bucle_arc_release.exit193, %do_release.i194, %skip_dtor.i201
  %125 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %126 = load ptr, ptr %125, align 8
  %127 = icmp eq ptr %126, null
  br i1 %127, label %bucle_arc_retain.exit, label %do_release.i211

do_release.i211:                                  ; preds = %bucle_arc_release.exit210
  %hdr.i212 = getelementptr i8, ptr %126, i64 -16
  %rc.i213 = load i64, ptr %hdr.i212, align 4
  %rc1.i214 = add i64 %rc.i213, -1
  store i64 %rc1.i214, ptr %hdr.i212, align 4
  %128 = icmp eq i64 %rc1.i214, 0
  br i1 %128, label %do_free.i215, label %bucle_arc_retain.exit

do_free.i215:                                     ; preds = %do_release.i211
  %tidp.i216 = getelementptr i8, ptr %126, i64 -8
  %tid.i217 = load i32, ptr %tidp.i216, align 4
  %129 = add i32 %tid.i217, -1
  %130 = icmp ult i32 %129, 63
  br i1 %130, label %lookup_desc.i219, label %skip_dtor.i218

lookup_desc.i219:                                 ; preds = %do_free.i215
  %idx.i220 = zext nneg i32 %tid.i217 to i64
  %slot.i221 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i220
  %desc.i222 = load ptr, ptr %slot.i221, align 8
  %131 = icmp eq ptr %desc.i222, null
  br i1 %131, label %skip_dtor.i218, label %read_dtor.i223

read_dtor.i223:                                   ; preds = %lookup_desc.i219
  %dtorp.i224 = getelementptr inbounds nuw i8, ptr %desc.i222, i64 16
  %dtor.i225 = load ptr, ptr %dtorp.i224, align 8
  %132 = icmp eq ptr %dtor.i225, null
  br i1 %132, label %skip_dtor.i218, label %call_dtor.i226

call_dtor.i226:                                   ; preds = %read_dtor.i223
  tail call void %dtor.i225(ptr nonnull %126)
  br label %skip_dtor.i218

skip_dtor.i218:                                   ; preds = %call_dtor.i226, %read_dtor.i223, %lookup_desc.i219, %do_free.i215
  tail call void @bucle_pool_free(ptr %hdr.i212)
  br label %bucle_arc_retain.exit

bucle_arc_retain.exit:                            ; preds = %bucle_arc_release.exit210, %do_release.i211, %skip_dtor.i218
  store ptr %58, ptr %0, align 1
  store ptr %94, ptr %125, align 1
  %rc.i229 = load i64, ptr %hdr.i54, align 4
  %133 = add i64 %rc.i229, 1
  store i64 %133, ptr %hdr.i54, align 4
  %134 = load ptr, ptr %125, align 8
  %135 = icmp eq ptr %134, null
  br i1 %135, label %bucle_arc_retain.exit233, label %do_retain.i230

do_retain.i230:                                   ; preds = %bucle_arc_retain.exit
  %hdr.i231 = getelementptr i8, ptr %134, i64 -16
  %rc.i232 = load i64, ptr %hdr.i231, align 4
  %136 = add i64 %rc.i232, 1
  store i64 %136, ptr %hdr.i231, align 4
  %.pr = load ptr, ptr %125, align 8
  br label %bucle_arc_retain.exit233

bucle_arc_retain.exit233:                         ; preds = %bucle_arc_retain.exit, %do_retain.i230
  %137 = phi ptr [ null, %bucle_arc_retain.exit ], [ %.pr, %do_retain.i230 ]
  %138 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %139 = getelementptr inbounds nuw i8, ptr %138, i64 16
  %140 = load ptr, ptr %139, align 8, !tbaa !16
  store i8 63, ptr %140, align 1
  %141 = load ptr, ptr %139, align 8, !tbaa !16
  %142 = getelementptr inbounds nuw i8, ptr %141, i64 1
  store i8 0, ptr %142, align 1, !tbaa !21
  store i64 1, ptr %138, align 8, !tbaa !22
  %143 = icmp eq ptr %137, null
  br i1 %143, label %.thread, label %145

.thread:                                          ; preds = %bucle_arc_retain.exit233
  %144 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  br label %pascal_string_concat.exit

145:                                              ; preds = %bucle_arc_retain.exit233
  %146 = load i64, ptr %137, align 8, !tbaa !22
  %147 = add i64 %146, 1
  %148 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %147)
  %149 = getelementptr inbounds nuw i8, ptr %137, i64 16
  %150 = load ptr, ptr %149, align 8, !tbaa !16
  br label %pascal_string_concat.exit

pascal_string_concat.exit:                        ; preds = %.thread, %145
  %151 = phi ptr [ %148, %145 ], [ %144, %.thread ]
  %152 = phi i64 [ %147, %145 ], [ 1, %.thread ]
  %153 = phi i64 [ %146, %145 ], [ 0, %.thread ]
  %154 = phi ptr [ %150, %145 ], [ @kPascalEmptyStringData, %.thread ]
  %155 = getelementptr inbounds nuw i8, ptr %151, i64 16
  %156 = load ptr, ptr %155, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %156, ptr align 1 %154, i64 %153, i1 false)
  %157 = load ptr, ptr %155, align 8, !tbaa !16
  %158 = load ptr, ptr %139, align 8, !tbaa !16
  %159 = getelementptr inbounds i8, ptr %157, i64 %153
  %160 = load i8, ptr %158, align 1
  store i8 %160, ptr %159, align 1
  %161 = load ptr, ptr %155, align 8, !tbaa !16
  %162 = getelementptr inbounds i8, ptr %161, i64 %152
  store i8 0, ptr %162, align 1, !tbaa !21
  store i64 %152, ptr %151, align 8, !tbaa !22
  %163 = load ptr, ptr %155, align 8, !tbaa !16
  %164 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef %163) #25
  %165 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %166 = getelementptr inbounds nuw i8, ptr %165, i64 16
  %167 = load ptr, ptr %166, align 8, !tbaa !16
  store i8 32, ptr %167, align 1
  %168 = load ptr, ptr %166, align 8, !tbaa !16
  %169 = getelementptr inbounds nuw i8, ptr %168, i64 1
  store i8 0, ptr %169, align 1, !tbaa !21
  store i64 1, ptr %165, align 8, !tbaa !22
  %170 = load ptr, ptr %166, align 8, !tbaa !16
  %171 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef %170) #25
  %172 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %1)
  %putchar.i = tail call i32 @putchar(i32 10)
  %hdr.i235 = getelementptr i8, ptr %165, i64 -16
  %rc.i236 = load i64, ptr %hdr.i235, align 8
  %rc1.i237 = add i64 %rc.i236, -1
  store i64 %rc1.i237, ptr %hdr.i235, align 8
  %173 = icmp eq i64 %rc1.i237, 0
  br i1 %173, label %do_free.i238, label %bucle_arc_release.exit250

do_free.i238:                                     ; preds = %pascal_string_concat.exit
  %tidp.i239 = getelementptr i8, ptr %165, i64 -8
  %tid.i240 = load i32, ptr %tidp.i239, align 4
  %174 = add i32 %tid.i240, -1
  %175 = icmp ult i32 %174, 63
  br i1 %175, label %lookup_desc.i242, label %skip_dtor.i241

lookup_desc.i242:                                 ; preds = %do_free.i238
  %idx.i243 = zext nneg i32 %tid.i240 to i64
  %slot.i244 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i243
  %desc.i245 = load ptr, ptr %slot.i244, align 8
  %176 = icmp eq ptr %desc.i245, null
  br i1 %176, label %skip_dtor.i241, label %read_dtor.i246

read_dtor.i246:                                   ; preds = %lookup_desc.i242
  %dtorp.i247 = getelementptr inbounds nuw i8, ptr %desc.i245, i64 16
  %dtor.i248 = load ptr, ptr %dtorp.i247, align 8
  %177 = icmp eq ptr %dtor.i248, null
  br i1 %177, label %skip_dtor.i241, label %call_dtor.i249

call_dtor.i249:                                   ; preds = %read_dtor.i246
  tail call void %dtor.i248(ptr nonnull %165)
  br label %skip_dtor.i241

skip_dtor.i241:                                   ; preds = %call_dtor.i249, %read_dtor.i246, %lookup_desc.i242, %do_free.i238
  tail call void @bucle_pool_free(ptr %hdr.i235)
  br label %bucle_arc_release.exit250

bucle_arc_release.exit250:                        ; preds = %pascal_string_concat.exit, %skip_dtor.i241
  %hdr.i252 = getelementptr i8, ptr %151, i64 -16
  %rc.i253 = load i64, ptr %hdr.i252, align 4
  %rc1.i254 = add i64 %rc.i253, -1
  store i64 %rc1.i254, ptr %hdr.i252, align 4
  %178 = icmp eq i64 %rc1.i254, 0
  br i1 %178, label %do_free.i255, label %bucle_arc_release.exit267

do_free.i255:                                     ; preds = %bucle_arc_release.exit250
  %tidp.i256 = getelementptr i8, ptr %151, i64 -8
  %tid.i257 = load i32, ptr %tidp.i256, align 4
  %179 = add i32 %tid.i257, -1
  %180 = icmp ult i32 %179, 63
  br i1 %180, label %lookup_desc.i259, label %skip_dtor.i258

lookup_desc.i259:                                 ; preds = %do_free.i255
  %idx.i260 = zext nneg i32 %tid.i257 to i64
  %slot.i261 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i260
  %desc.i262 = load ptr, ptr %slot.i261, align 8
  %181 = icmp eq ptr %desc.i262, null
  br i1 %181, label %skip_dtor.i258, label %read_dtor.i263

read_dtor.i263:                                   ; preds = %lookup_desc.i259
  %dtorp.i264 = getelementptr inbounds nuw i8, ptr %desc.i262, i64 16
  %dtor.i265 = load ptr, ptr %dtorp.i264, align 8
  %182 = icmp eq ptr %dtor.i265, null
  br i1 %182, label %skip_dtor.i258, label %call_dtor.i266

call_dtor.i266:                                   ; preds = %read_dtor.i263
  tail call void %dtor.i265(ptr nonnull %151)
  br label %skip_dtor.i258

skip_dtor.i258:                                   ; preds = %call_dtor.i266, %read_dtor.i263, %lookup_desc.i259, %do_free.i255
  tail call void @bucle_pool_free(ptr %hdr.i252)
  br label %bucle_arc_release.exit267

bucle_arc_release.exit267:                        ; preds = %bucle_arc_release.exit250, %skip_dtor.i258
  %hdr.i269 = getelementptr i8, ptr %138, i64 -16
  %rc.i270 = load i64, ptr %hdr.i269, align 4
  %rc1.i271 = add i64 %rc.i270, -1
  store i64 %rc1.i271, ptr %hdr.i269, align 4
  %183 = icmp eq i64 %rc1.i271, 0
  br i1 %183, label %do_free.i272, label %do_release.i285

do_free.i272:                                     ; preds = %bucle_arc_release.exit267
  %tidp.i273 = getelementptr i8, ptr %138, i64 -8
  %tid.i274 = load i32, ptr %tidp.i273, align 4
  %184 = add i32 %tid.i274, -1
  %185 = icmp ult i32 %184, 63
  br i1 %185, label %lookup_desc.i276, label %skip_dtor.i275

lookup_desc.i276:                                 ; preds = %do_free.i272
  %idx.i277 = zext nneg i32 %tid.i274 to i64
  %slot.i278 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i277
  %desc.i279 = load ptr, ptr %slot.i278, align 8
  %186 = icmp eq ptr %desc.i279, null
  br i1 %186, label %skip_dtor.i275, label %read_dtor.i280

read_dtor.i280:                                   ; preds = %lookup_desc.i276
  %dtorp.i281 = getelementptr inbounds nuw i8, ptr %desc.i279, i64 16
  %dtor.i282 = load ptr, ptr %dtorp.i281, align 8
  %187 = icmp eq ptr %dtor.i282, null
  br i1 %187, label %skip_dtor.i275, label %call_dtor.i283

call_dtor.i283:                                   ; preds = %read_dtor.i280
  tail call void %dtor.i282(ptr nonnull %138)
  br label %skip_dtor.i275

skip_dtor.i275:                                   ; preds = %call_dtor.i283, %read_dtor.i280, %lookup_desc.i276, %do_free.i272
  tail call void @bucle_pool_free(ptr %hdr.i269)
  br label %do_release.i285

do_release.i285:                                  ; preds = %skip_dtor.i275, %bucle_arc_release.exit267
  %rc.i287 = load i64, ptr %hdr.i54, align 4
  %rc1.i288 = add i64 %rc.i287, -1
  store i64 %rc1.i288, ptr %hdr.i54, align 4
  %188 = icmp eq i64 %rc1.i288, 0
  br i1 %188, label %do_free.i289, label %do_release.i302

do_free.i289:                                     ; preds = %do_release.i285
  %tidp.i290 = getelementptr i8, ptr %58, i64 -8
  %tid.i291 = load i32, ptr %tidp.i290, align 4
  %189 = add i32 %tid.i291, -1
  %190 = icmp ult i32 %189, 63
  br i1 %190, label %lookup_desc.i293, label %skip_dtor.i292

lookup_desc.i293:                                 ; preds = %do_free.i289
  %idx.i294 = zext nneg i32 %tid.i291 to i64
  %slot.i295 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i294
  %desc.i296 = load ptr, ptr %slot.i295, align 8
  %191 = icmp eq ptr %desc.i296, null
  br i1 %191, label %skip_dtor.i292, label %read_dtor.i297

read_dtor.i297:                                   ; preds = %lookup_desc.i293
  %dtorp.i298 = getelementptr inbounds nuw i8, ptr %desc.i296, i64 16
  %dtor.i299 = load ptr, ptr %dtorp.i298, align 8
  %192 = icmp eq ptr %dtor.i299, null
  br i1 %192, label %skip_dtor.i292, label %call_dtor.i300

call_dtor.i300:                                   ; preds = %read_dtor.i297
  tail call void %dtor.i299(ptr nonnull %58)
  br label %skip_dtor.i292

skip_dtor.i292:                                   ; preds = %call_dtor.i300, %read_dtor.i297, %lookup_desc.i293, %do_free.i289
  tail call void @bucle_pool_free(ptr %hdr.i54)
  br label %do_release.i302

do_release.i302:                                  ; preds = %skip_dtor.i292, %do_release.i285
  %rc.i304 = load i64, ptr %hdr.i124, align 4
  %rc1.i305 = add i64 %rc.i304, -1
  store i64 %rc1.i305, ptr %hdr.i124, align 4
  %193 = icmp eq i64 %rc1.i305, 0
  br i1 %193, label %do_free.i306, label %bucle_arc_release.exit318

do_free.i306:                                     ; preds = %do_release.i302
  %tidp.i307 = getelementptr i8, ptr %94, i64 -8
  %tid.i308 = load i32, ptr %tidp.i307, align 4
  %194 = add i32 %tid.i308, -1
  %195 = icmp ult i32 %194, 63
  br i1 %195, label %lookup_desc.i310, label %skip_dtor.i309

lookup_desc.i310:                                 ; preds = %do_free.i306
  %idx.i311 = zext nneg i32 %tid.i308 to i64
  %slot.i312 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i311
  %desc.i313 = load ptr, ptr %slot.i312, align 8
  %196 = icmp eq ptr %desc.i313, null
  br i1 %196, label %skip_dtor.i309, label %read_dtor.i314

read_dtor.i314:                                   ; preds = %lookup_desc.i310
  %dtorp.i315 = getelementptr inbounds nuw i8, ptr %desc.i313, i64 16
  %dtor.i316 = load ptr, ptr %dtorp.i315, align 8
  %197 = icmp eq ptr %dtor.i316, null
  br i1 %197, label %skip_dtor.i309, label %call_dtor.i317

call_dtor.i317:                                   ; preds = %read_dtor.i314
  tail call void %dtor.i316(ptr nonnull %94)
  br label %skip_dtor.i309

skip_dtor.i309:                                   ; preds = %call_dtor.i317, %read_dtor.i314, %lookup_desc.i310, %do_free.i306
  tail call void @bucle_pool_free(ptr %hdr.i124)
  br label %bucle_arc_release.exit318

bucle_arc_release.exit318:                        ; preds = %do_release.i302, %skip_dtor.i309
  ret void
}

; Function Attrs: uwtable
define internal fastcc void @__bucle.src.14.elementsnoargs(ptr nonnull captures(none) initializes((0, 16)) %0) unnamed_addr #0 {
entry:
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %0, i8 0, i64 16, i1 false)
  %1 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 2)
  %2 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !16
  store i16 28526, ptr %3, align 1
  %4 = load ptr, ptr %2, align 8, !tbaa !16
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 2
  store i8 0, ptr %5, align 1, !tbaa !21
  store i64 2, ptr %1, align 8, !tbaa !22
  %6 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 3)
  %7 = getelementptr inbounds nuw i8, ptr %6, i64 16
  %8 = load ptr, ptr %7, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(3) %8, ptr noundef nonnull align 1 dereferenceable(3) @.str.lit.157, i64 3, i1 false)
  %9 = load ptr, ptr %7, align 8, !tbaa !16
  %10 = getelementptr inbounds nuw i8, ptr %9, i64 3
  store i8 0, ptr %10, align 1, !tbaa !21
  store i64 3, ptr %6, align 8, !tbaa !22
  %11 = load i64, ptr %1, align 8, !tbaa !22
  %12 = add i64 %11, 3
  %13 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %12)
  %14 = getelementptr inbounds nuw i8, ptr %13, i64 16
  %15 = load ptr, ptr %14, align 8, !tbaa !16
  %16 = load ptr, ptr %2, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %15, ptr align 1 %16, i64 %11, i1 false)
  %17 = load ptr, ptr %14, align 8, !tbaa !16
  %18 = load ptr, ptr %7, align 8, !tbaa !16
  %19 = getelementptr inbounds i8, ptr %17, i64 %11
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(3) %19, ptr noundef nonnull align 1 dereferenceable(3) %18, i64 3, i1 false)
  %20 = load ptr, ptr %14, align 8, !tbaa !16
  %21 = getelementptr inbounds i8, ptr %20, i64 %12
  store i8 0, ptr %21, align 1, !tbaa !21
  store i64 %12, ptr %13, align 8, !tbaa !22
  %hdr.i = getelementptr i8, ptr %13, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 8
  %22 = add i64 %rc.i, 1
  store i64 %22, ptr %hdr.i, align 8
  %23 = load ptr, ptr %0, align 8
  %24 = icmp eq ptr %23, null
  br i1 %24, label %bucle_arc_release.exit, label %do_release.i

do_release.i:                                     ; preds = %entry
  %hdr.i1 = getelementptr i8, ptr %23, i64 -16
  %rc.i2 = load i64, ptr %hdr.i1, align 4
  %rc1.i = add i64 %rc.i2, -1
  store i64 %rc1.i, ptr %hdr.i1, align 4
  %25 = icmp eq i64 %rc1.i, 0
  br i1 %25, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %do_release.i
  %tidp.i = getelementptr i8, ptr %23, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %26 = add i32 %tid.i, -1
  %27 = icmp ult i32 %26, 63
  br i1 %27, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %28 = icmp eq ptr %desc.i, null
  br i1 %28, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %29 = icmp eq ptr %dtor.i, null
  br i1 %29, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %23)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @bucle_pool_free(ptr %hdr.i1)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %entry, %do_release.i, %skip_dtor.i
  store ptr %13, ptr %0, align 8
  %rc.i5 = load i64, ptr %hdr.i, align 4
  %rc1.i6 = add i64 %rc.i5, -1
  store i64 %rc1.i6, ptr %hdr.i, align 4
  %30 = icmp eq i64 %rc1.i6, 0
  br i1 %30, label %do_free.i7, label %bucle_arc_release.exit19

do_free.i7:                                       ; preds = %bucle_arc_release.exit
  %tidp.i8 = getelementptr i8, ptr %13, i64 -8
  %tid.i9 = load i32, ptr %tidp.i8, align 4
  %31 = add i32 %tid.i9, -1
  %32 = icmp ult i32 %31, 63
  br i1 %32, label %lookup_desc.i11, label %skip_dtor.i10

lookup_desc.i11:                                  ; preds = %do_free.i7
  %idx.i12 = zext nneg i32 %tid.i9 to i64
  %slot.i13 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i12
  %desc.i14 = load ptr, ptr %slot.i13, align 8
  %33 = icmp eq ptr %desc.i14, null
  br i1 %33, label %skip_dtor.i10, label %read_dtor.i15

read_dtor.i15:                                    ; preds = %lookup_desc.i11
  %dtorp.i16 = getelementptr inbounds nuw i8, ptr %desc.i14, i64 16
  %dtor.i17 = load ptr, ptr %dtorp.i16, align 8
  %34 = icmp eq ptr %dtor.i17, null
  br i1 %34, label %skip_dtor.i10, label %call_dtor.i18

call_dtor.i18:                                    ; preds = %read_dtor.i15
  tail call void %dtor.i17(ptr nonnull %13)
  br label %skip_dtor.i10

skip_dtor.i10:                                    ; preds = %call_dtor.i18, %read_dtor.i15, %lookup_desc.i11, %do_free.i7
  tail call void @bucle_pool_free(ptr %hdr.i)
  br label %bucle_arc_release.exit19

bucle_arc_release.exit19:                         ; preds = %bucle_arc_release.exit, %skip_dtor.i10
  %hdr.i21 = getelementptr i8, ptr %6, i64 -16
  %rc.i22 = load i64, ptr %hdr.i21, align 4
  %rc1.i23 = add i64 %rc.i22, -1
  store i64 %rc1.i23, ptr %hdr.i21, align 4
  %35 = icmp eq i64 %rc1.i23, 0
  br i1 %35, label %do_free.i24, label %bucle_arc_release.exit36

do_free.i24:                                      ; preds = %bucle_arc_release.exit19
  %tidp.i25 = getelementptr i8, ptr %6, i64 -8
  %tid.i26 = load i32, ptr %tidp.i25, align 4
  %36 = add i32 %tid.i26, -1
  %37 = icmp ult i32 %36, 63
  br i1 %37, label %lookup_desc.i28, label %skip_dtor.i27

lookup_desc.i28:                                  ; preds = %do_free.i24
  %idx.i29 = zext nneg i32 %tid.i26 to i64
  %slot.i30 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i29
  %desc.i31 = load ptr, ptr %slot.i30, align 8
  %38 = icmp eq ptr %desc.i31, null
  br i1 %38, label %skip_dtor.i27, label %read_dtor.i32

read_dtor.i32:                                    ; preds = %lookup_desc.i28
  %dtorp.i33 = getelementptr inbounds nuw i8, ptr %desc.i31, i64 16
  %dtor.i34 = load ptr, ptr %dtorp.i33, align 8
  %39 = icmp eq ptr %dtor.i34, null
  br i1 %39, label %skip_dtor.i27, label %call_dtor.i35

call_dtor.i35:                                    ; preds = %read_dtor.i32
  tail call void %dtor.i34(ptr nonnull %6)
  br label %skip_dtor.i27

skip_dtor.i27:                                    ; preds = %call_dtor.i35, %read_dtor.i32, %lookup_desc.i28, %do_free.i24
  tail call void @bucle_pool_free(ptr %hdr.i21)
  br label %bucle_arc_release.exit36

bucle_arc_release.exit36:                         ; preds = %bucle_arc_release.exit19, %skip_dtor.i27
  %hdr.i38 = getelementptr i8, ptr %1, i64 -16
  %rc.i39 = load i64, ptr %hdr.i38, align 4
  %rc1.i40 = add i64 %rc.i39, -1
  store i64 %rc1.i40, ptr %hdr.i38, align 4
  %40 = icmp eq i64 %rc1.i40, 0
  br i1 %40, label %do_free.i41, label %bucle_arc_release.exit53

do_free.i41:                                      ; preds = %bucle_arc_release.exit36
  %tidp.i42 = getelementptr i8, ptr %1, i64 -8
  %tid.i43 = load i32, ptr %tidp.i42, align 4
  %41 = add i32 %tid.i43, -1
  %42 = icmp ult i32 %41, 63
  br i1 %42, label %lookup_desc.i45, label %skip_dtor.i44

lookup_desc.i45:                                  ; preds = %do_free.i41
  %idx.i46 = zext nneg i32 %tid.i43 to i64
  %slot.i47 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i46
  %desc.i48 = load ptr, ptr %slot.i47, align 8
  %43 = icmp eq ptr %desc.i48, null
  br i1 %43, label %skip_dtor.i44, label %read_dtor.i49

read_dtor.i49:                                    ; preds = %lookup_desc.i45
  %dtorp.i50 = getelementptr inbounds nuw i8, ptr %desc.i48, i64 16
  %dtor.i51 = load ptr, ptr %dtorp.i50, align 8
  %44 = icmp eq ptr %dtor.i51, null
  br i1 %44, label %skip_dtor.i44, label %call_dtor.i52

call_dtor.i52:                                    ; preds = %read_dtor.i49
  tail call void %dtor.i51(ptr nonnull %1)
  br label %skip_dtor.i44

skip_dtor.i44:                                    ; preds = %call_dtor.i52, %read_dtor.i49, %lookup_desc.i45, %do_free.i41
  tail call void @bucle_pool_free(ptr %hdr.i38)
  br label %bucle_arc_release.exit53

bucle_arc_release.exit53:                         ; preds = %bucle_arc_release.exit36, %skip_dtor.i44
  %45 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 2)
  %46 = getelementptr inbounds nuw i8, ptr %45, i64 16
  %47 = load ptr, ptr %46, align 8, !tbaa !16
  store i16 28531, ptr %47, align 1
  %48 = load ptr, ptr %46, align 8, !tbaa !16
  %49 = getelementptr inbounds nuw i8, ptr %48, i64 2
  store i8 0, ptr %49, align 1, !tbaa !21
  store i64 2, ptr %45, align 8, !tbaa !22
  %50 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 3)
  %51 = getelementptr inbounds nuw i8, ptr %50, i64 16
  %52 = load ptr, ptr %51, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(3) %52, ptr noundef nonnull align 1 dereferenceable(3) @.str.lit.171, i64 3, i1 false)
  %53 = load ptr, ptr %51, align 8, !tbaa !16
  %54 = getelementptr inbounds nuw i8, ptr %53, i64 3
  store i8 0, ptr %54, align 1, !tbaa !21
  store i64 3, ptr %50, align 8, !tbaa !22
  %55 = load i64, ptr %45, align 8, !tbaa !22
  %56 = add i64 %55, 3
  %57 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %56)
  %58 = getelementptr inbounds nuw i8, ptr %57, i64 16
  %59 = load ptr, ptr %58, align 8, !tbaa !16
  %60 = load ptr, ptr %46, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %59, ptr align 1 %60, i64 %55, i1 false)
  %61 = load ptr, ptr %58, align 8, !tbaa !16
  %62 = load ptr, ptr %51, align 8, !tbaa !16
  %63 = getelementptr inbounds i8, ptr %61, i64 %55
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(3) %63, ptr noundef nonnull align 1 dereferenceable(3) %62, i64 3, i1 false)
  %64 = load ptr, ptr %58, align 8, !tbaa !16
  %65 = getelementptr inbounds i8, ptr %64, i64 %56
  store i8 0, ptr %65, align 1, !tbaa !21
  store i64 %56, ptr %57, align 8, !tbaa !22
  %66 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %hdr.i54 = getelementptr i8, ptr %57, i64 -16
  %rc.i55 = load i64, ptr %hdr.i54, align 8
  %67 = add i64 %rc.i55, 1
  store i64 %67, ptr %hdr.i54, align 8
  %68 = load ptr, ptr %66, align 8
  %69 = icmp eq ptr %68, null
  br i1 %69, label %bucle_arc_release.exit72, label %do_release.i56

do_release.i56:                                   ; preds = %bucle_arc_release.exit53
  %hdr.i57 = getelementptr i8, ptr %68, i64 -16
  %rc.i58 = load i64, ptr %hdr.i57, align 4
  %rc1.i59 = add i64 %rc.i58, -1
  store i64 %rc1.i59, ptr %hdr.i57, align 4
  %70 = icmp eq i64 %rc1.i59, 0
  br i1 %70, label %do_free.i60, label %bucle_arc_release.exit72

do_free.i60:                                      ; preds = %do_release.i56
  %tidp.i61 = getelementptr i8, ptr %68, i64 -8
  %tid.i62 = load i32, ptr %tidp.i61, align 4
  %71 = add i32 %tid.i62, -1
  %72 = icmp ult i32 %71, 63
  br i1 %72, label %lookup_desc.i64, label %skip_dtor.i63

lookup_desc.i64:                                  ; preds = %do_free.i60
  %idx.i65 = zext nneg i32 %tid.i62 to i64
  %slot.i66 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i65
  %desc.i67 = load ptr, ptr %slot.i66, align 8
  %73 = icmp eq ptr %desc.i67, null
  br i1 %73, label %skip_dtor.i63, label %read_dtor.i68

read_dtor.i68:                                    ; preds = %lookup_desc.i64
  %dtorp.i69 = getelementptr inbounds nuw i8, ptr %desc.i67, i64 16
  %dtor.i70 = load ptr, ptr %dtorp.i69, align 8
  %74 = icmp eq ptr %dtor.i70, null
  br i1 %74, label %skip_dtor.i63, label %call_dtor.i71

call_dtor.i71:                                    ; preds = %read_dtor.i68
  tail call void %dtor.i70(ptr nonnull %68)
  br label %skip_dtor.i63

skip_dtor.i63:                                    ; preds = %call_dtor.i71, %read_dtor.i68, %lookup_desc.i64, %do_free.i60
  tail call void @bucle_pool_free(ptr %hdr.i57)
  br label %bucle_arc_release.exit72

bucle_arc_release.exit72:                         ; preds = %bucle_arc_release.exit53, %do_release.i56, %skip_dtor.i63
  store ptr %57, ptr %66, align 8
  %rc.i75 = load i64, ptr %hdr.i54, align 4
  %rc1.i76 = add i64 %rc.i75, -1
  store i64 %rc1.i76, ptr %hdr.i54, align 4
  %75 = icmp eq i64 %rc1.i76, 0
  br i1 %75, label %do_free.i77, label %bucle_arc_release.exit89

do_free.i77:                                      ; preds = %bucle_arc_release.exit72
  %tidp.i78 = getelementptr i8, ptr %57, i64 -8
  %tid.i79 = load i32, ptr %tidp.i78, align 4
  %76 = add i32 %tid.i79, -1
  %77 = icmp ult i32 %76, 63
  br i1 %77, label %lookup_desc.i81, label %skip_dtor.i80

lookup_desc.i81:                                  ; preds = %do_free.i77
  %idx.i82 = zext nneg i32 %tid.i79 to i64
  %slot.i83 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i82
  %desc.i84 = load ptr, ptr %slot.i83, align 8
  %78 = icmp eq ptr %desc.i84, null
  br i1 %78, label %skip_dtor.i80, label %read_dtor.i85

read_dtor.i85:                                    ; preds = %lookup_desc.i81
  %dtorp.i86 = getelementptr inbounds nuw i8, ptr %desc.i84, i64 16
  %dtor.i87 = load ptr, ptr %dtorp.i86, align 8
  %79 = icmp eq ptr %dtor.i87, null
  br i1 %79, label %skip_dtor.i80, label %call_dtor.i88

call_dtor.i88:                                    ; preds = %read_dtor.i85
  tail call void %dtor.i87(ptr nonnull %57)
  br label %skip_dtor.i80

skip_dtor.i80:                                    ; preds = %call_dtor.i88, %read_dtor.i85, %lookup_desc.i81, %do_free.i77
  tail call void @bucle_pool_free(ptr %hdr.i54)
  br label %bucle_arc_release.exit89

bucle_arc_release.exit89:                         ; preds = %bucle_arc_release.exit72, %skip_dtor.i80
  %hdr.i91 = getelementptr i8, ptr %50, i64 -16
  %rc.i92 = load i64, ptr %hdr.i91, align 4
  %rc1.i93 = add i64 %rc.i92, -1
  store i64 %rc1.i93, ptr %hdr.i91, align 4
  %80 = icmp eq i64 %rc1.i93, 0
  br i1 %80, label %do_free.i94, label %bucle_arc_release.exit106

do_free.i94:                                      ; preds = %bucle_arc_release.exit89
  %tidp.i95 = getelementptr i8, ptr %50, i64 -8
  %tid.i96 = load i32, ptr %tidp.i95, align 4
  %81 = add i32 %tid.i96, -1
  %82 = icmp ult i32 %81, 63
  br i1 %82, label %lookup_desc.i98, label %skip_dtor.i97

lookup_desc.i98:                                  ; preds = %do_free.i94
  %idx.i99 = zext nneg i32 %tid.i96 to i64
  %slot.i100 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i99
  %desc.i101 = load ptr, ptr %slot.i100, align 8
  %83 = icmp eq ptr %desc.i101, null
  br i1 %83, label %skip_dtor.i97, label %read_dtor.i102

read_dtor.i102:                                   ; preds = %lookup_desc.i98
  %dtorp.i103 = getelementptr inbounds nuw i8, ptr %desc.i101, i64 16
  %dtor.i104 = load ptr, ptr %dtorp.i103, align 8
  %84 = icmp eq ptr %dtor.i104, null
  br i1 %84, label %skip_dtor.i97, label %call_dtor.i105

call_dtor.i105:                                   ; preds = %read_dtor.i102
  tail call void %dtor.i104(ptr nonnull %50)
  br label %skip_dtor.i97

skip_dtor.i97:                                    ; preds = %call_dtor.i105, %read_dtor.i102, %lookup_desc.i98, %do_free.i94
  tail call void @bucle_pool_free(ptr %hdr.i91)
  br label %bucle_arc_release.exit106

bucle_arc_release.exit106:                        ; preds = %bucle_arc_release.exit89, %skip_dtor.i97
  %hdr.i108 = getelementptr i8, ptr %45, i64 -16
  %rc.i109 = load i64, ptr %hdr.i108, align 4
  %rc1.i110 = add i64 %rc.i109, -1
  store i64 %rc1.i110, ptr %hdr.i108, align 4
  %85 = icmp eq i64 %rc1.i110, 0
  br i1 %85, label %do_free.i111, label %bucle_arc_release.exit123

do_free.i111:                                     ; preds = %bucle_arc_release.exit106
  %tidp.i112 = getelementptr i8, ptr %45, i64 -8
  %tid.i113 = load i32, ptr %tidp.i112, align 4
  %86 = add i32 %tid.i113, -1
  %87 = icmp ult i32 %86, 63
  br i1 %87, label %lookup_desc.i115, label %skip_dtor.i114

lookup_desc.i115:                                 ; preds = %do_free.i111
  %idx.i116 = zext nneg i32 %tid.i113 to i64
  %slot.i117 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i116
  %desc.i118 = load ptr, ptr %slot.i117, align 8
  %88 = icmp eq ptr %desc.i118, null
  br i1 %88, label %skip_dtor.i114, label %read_dtor.i119

read_dtor.i119:                                   ; preds = %lookup_desc.i115
  %dtorp.i120 = getelementptr inbounds nuw i8, ptr %desc.i118, i64 16
  %dtor.i121 = load ptr, ptr %dtorp.i120, align 8
  %89 = icmp eq ptr %dtor.i121, null
  br i1 %89, label %skip_dtor.i114, label %call_dtor.i122

call_dtor.i122:                                   ; preds = %read_dtor.i119
  tail call void %dtor.i121(ptr nonnull %45)
  br label %skip_dtor.i114

skip_dtor.i114:                                   ; preds = %call_dtor.i122, %read_dtor.i119, %lookup_desc.i115, %do_free.i111
  tail call void @bucle_pool_free(ptr %hdr.i108)
  br label %bucle_arc_release.exit123

bucle_arc_release.exit123:                        ; preds = %bucle_arc_release.exit106, %skip_dtor.i114
  ret void
}

; Function Attrs: uwtable
define internal void @__bucle.src.11.wholenoargs(ptr captures(none) initializes((0, 16)) %0) #0 {
entry:
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %0, i8 0, i64 16, i1 false)
  %1 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 2)
  %2 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !16
  store i16 24933, ptr %3, align 1
  %4 = load ptr, ptr %2, align 8, !tbaa !16
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 2
  store i8 0, ptr %5, align 1, !tbaa !21
  store i64 2, ptr %1, align 8, !tbaa !22
  %6 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 2)
  %7 = getelementptr inbounds nuw i8, ptr %6, i64 16
  %8 = load ptr, ptr %7, align 8, !tbaa !16
  store i16 29811, ptr %8, align 1
  %9 = load ptr, ptr %7, align 8, !tbaa !16
  %10 = getelementptr inbounds nuw i8, ptr %9, i64 2
  store i8 0, ptr %10, align 1, !tbaa !21
  store i64 2, ptr %6, align 8, !tbaa !22
  %11 = load i64, ptr %1, align 8, !tbaa !22
  %12 = add i64 %11, 2
  %13 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %12)
  %14 = getelementptr inbounds nuw i8, ptr %13, i64 16
  %15 = load ptr, ptr %14, align 8, !tbaa !16
  %16 = load ptr, ptr %2, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %15, ptr align 1 %16, i64 %11, i1 false)
  %17 = load ptr, ptr %14, align 8, !tbaa !16
  %18 = load ptr, ptr %7, align 8, !tbaa !16
  %19 = getelementptr inbounds i8, ptr %17, i64 %11
  %20 = load i16, ptr %18, align 1
  store i16 %20, ptr %19, align 1
  %21 = load ptr, ptr %14, align 8, !tbaa !16
  %22 = getelementptr inbounds i8, ptr %21, i64 %12
  store i8 0, ptr %22, align 1, !tbaa !21
  store i64 %12, ptr %13, align 8, !tbaa !22
  %hdr.i = getelementptr i8, ptr %13, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 8
  %23 = icmp eq i64 %rc.i, 0
  br i1 %23, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %entry
  %tidp.i = getelementptr i8, ptr %13, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %24 = add i32 %tid.i, -1
  %25 = icmp ult i32 %24, 63
  br i1 %25, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %26 = icmp eq ptr %desc.i, null
  br i1 %26, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %27 = icmp eq ptr %dtor.i, null
  br i1 %27, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %13)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @bucle_pool_free(ptr %hdr.i)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %entry, %skip_dtor.i
  %hdr.i3 = getelementptr i8, ptr %6, i64 -16
  %rc.i4 = load i64, ptr %hdr.i3, align 4
  %rc1.i5 = add i64 %rc.i4, -1
  store i64 %rc1.i5, ptr %hdr.i3, align 4
  %28 = icmp eq i64 %rc1.i5, 0
  br i1 %28, label %do_free.i6, label %bucle_arc_release.exit18

do_free.i6:                                       ; preds = %bucle_arc_release.exit
  %tidp.i7 = getelementptr i8, ptr %6, i64 -8
  %tid.i8 = load i32, ptr %tidp.i7, align 4
  %29 = add i32 %tid.i8, -1
  %30 = icmp ult i32 %29, 63
  br i1 %30, label %lookup_desc.i10, label %skip_dtor.i9

lookup_desc.i10:                                  ; preds = %do_free.i6
  %idx.i11 = zext nneg i32 %tid.i8 to i64
  %slot.i12 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i11
  %desc.i13 = load ptr, ptr %slot.i12, align 8
  %31 = icmp eq ptr %desc.i13, null
  br i1 %31, label %skip_dtor.i9, label %read_dtor.i14

read_dtor.i14:                                    ; preds = %lookup_desc.i10
  %dtorp.i15 = getelementptr inbounds nuw i8, ptr %desc.i13, i64 16
  %dtor.i16 = load ptr, ptr %dtorp.i15, align 8
  %32 = icmp eq ptr %dtor.i16, null
  br i1 %32, label %skip_dtor.i9, label %call_dtor.i17

call_dtor.i17:                                    ; preds = %read_dtor.i14
  tail call void %dtor.i16(ptr nonnull %6)
  br label %skip_dtor.i9

skip_dtor.i9:                                     ; preds = %call_dtor.i17, %read_dtor.i14, %lookup_desc.i10, %do_free.i6
  tail call void @bucle_pool_free(ptr %hdr.i3)
  br label %bucle_arc_release.exit18

bucle_arc_release.exit18:                         ; preds = %bucle_arc_release.exit, %skip_dtor.i9
  %hdr.i19 = getelementptr i8, ptr %1, i64 -16
  %rc.i20 = load i64, ptr %hdr.i19, align 4
  %rc1.i21 = add i64 %rc.i20, -1
  store i64 %rc1.i21, ptr %hdr.i19, align 4
  %33 = icmp eq i64 %rc1.i21, 0
  br i1 %33, label %do_free.i22, label %bucle_arc_release.exit52

do_free.i22:                                      ; preds = %bucle_arc_release.exit18
  %tidp.i23 = getelementptr i8, ptr %1, i64 -8
  %tid.i24 = load i32, ptr %tidp.i23, align 4
  %34 = add i32 %tid.i24, -1
  %35 = icmp ult i32 %34, 63
  br i1 %35, label %lookup_desc.i26, label %skip_dtor.i25

lookup_desc.i26:                                  ; preds = %do_free.i22
  %idx.i27 = zext nneg i32 %tid.i24 to i64
  %slot.i28 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i27
  %desc.i29 = load ptr, ptr %slot.i28, align 8
  %36 = icmp eq ptr %desc.i29, null
  br i1 %36, label %skip_dtor.i25, label %read_dtor.i30

read_dtor.i30:                                    ; preds = %lookup_desc.i26
  %dtorp.i31 = getelementptr inbounds nuw i8, ptr %desc.i29, i64 16
  %dtor.i32 = load ptr, ptr %dtorp.i31, align 8
  %37 = icmp eq ptr %dtor.i32, null
  br i1 %37, label %skip_dtor.i25, label %call_dtor.i33

call_dtor.i33:                                    ; preds = %read_dtor.i30
  tail call void %dtor.i32(ptr nonnull %1)
  br label %skip_dtor.i25

skip_dtor.i25:                                    ; preds = %call_dtor.i33, %read_dtor.i30, %lookup_desc.i26, %do_free.i22
  tail call void @bucle_pool_free(ptr %hdr.i19)
  br label %bucle_arc_release.exit52

bucle_arc_release.exit52:                         ; preds = %skip_dtor.i25, %bucle_arc_release.exit18
  %38 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 2)
  %39 = getelementptr inbounds nuw i8, ptr %38, i64 16
  %40 = load ptr, ptr %39, align 8, !tbaa !16
  store i16 25975, ptr %40, align 1
  %41 = load ptr, ptr %39, align 8, !tbaa !16
  %42 = getelementptr inbounds nuw i8, ptr %41, i64 2
  store i8 0, ptr %42, align 1, !tbaa !21
  store i64 2, ptr %38, align 8, !tbaa !22
  %43 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 2)
  %44 = getelementptr inbounds nuw i8, ptr %43, i64 16
  %45 = load ptr, ptr %44, align 8, !tbaa !16
  store i16 29811, ptr %45, align 1
  %46 = load ptr, ptr %44, align 8, !tbaa !16
  %47 = getelementptr inbounds nuw i8, ptr %46, i64 2
  store i8 0, ptr %47, align 1, !tbaa !21
  store i64 2, ptr %43, align 8, !tbaa !22
  %48 = load i64, ptr %38, align 8, !tbaa !22
  %49 = add i64 %48, 2
  %50 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %49)
  %51 = getelementptr inbounds nuw i8, ptr %50, i64 16
  %52 = load ptr, ptr %51, align 8, !tbaa !16
  %53 = load ptr, ptr %39, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %52, ptr align 1 %53, i64 %48, i1 false)
  %54 = load ptr, ptr %51, align 8, !tbaa !16
  %55 = load ptr, ptr %44, align 8, !tbaa !16
  %56 = getelementptr inbounds i8, ptr %54, i64 %48
  %57 = load i16, ptr %55, align 1
  store i16 %57, ptr %56, align 1
  %58 = load ptr, ptr %51, align 8, !tbaa !16
  %59 = getelementptr inbounds i8, ptr %58, i64 %49
  store i8 0, ptr %59, align 1, !tbaa !21
  store i64 %49, ptr %50, align 8, !tbaa !22
  %hdr.i35 = getelementptr i8, ptr %50, i64 -16
  %rc.i36 = load i64, ptr %hdr.i35, align 8
  %60 = icmp eq i64 %rc.i36, 0
  br i1 %60, label %do_free.i57, label %bucle_arc_release.exit69

do_free.i57:                                      ; preds = %bucle_arc_release.exit52
  %tidp.i58 = getelementptr i8, ptr %50, i64 -8
  %tid.i59 = load i32, ptr %tidp.i58, align 4
  %61 = add i32 %tid.i59, -1
  %62 = icmp ult i32 %61, 63
  br i1 %62, label %lookup_desc.i61, label %skip_dtor.i60

lookup_desc.i61:                                  ; preds = %do_free.i57
  %idx.i62 = zext nneg i32 %tid.i59 to i64
  %slot.i63 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i62
  %desc.i64 = load ptr, ptr %slot.i63, align 8
  %63 = icmp eq ptr %desc.i64, null
  br i1 %63, label %skip_dtor.i60, label %read_dtor.i65

read_dtor.i65:                                    ; preds = %lookup_desc.i61
  %dtorp.i66 = getelementptr inbounds nuw i8, ptr %desc.i64, i64 16
  %dtor.i67 = load ptr, ptr %dtorp.i66, align 8
  %64 = icmp eq ptr %dtor.i67, null
  br i1 %64, label %skip_dtor.i60, label %call_dtor.i68

call_dtor.i68:                                    ; preds = %read_dtor.i65
  tail call void %dtor.i67(ptr nonnull %50)
  br label %skip_dtor.i60

skip_dtor.i60:                                    ; preds = %call_dtor.i68, %read_dtor.i65, %lookup_desc.i61, %do_free.i57
  tail call void @bucle_pool_free(ptr %hdr.i35)
  br label %bucle_arc_release.exit69

bucle_arc_release.exit69:                         ; preds = %bucle_arc_release.exit52, %skip_dtor.i60
  %hdr.i71 = getelementptr i8, ptr %43, i64 -16
  %rc.i72 = load i64, ptr %hdr.i71, align 4
  %rc1.i73 = add i64 %rc.i72, -1
  store i64 %rc1.i73, ptr %hdr.i71, align 4
  %65 = icmp eq i64 %rc1.i73, 0
  br i1 %65, label %do_free.i74, label %bucle_arc_release.exit86

do_free.i74:                                      ; preds = %bucle_arc_release.exit69
  %tidp.i75 = getelementptr i8, ptr %43, i64 -8
  %tid.i76 = load i32, ptr %tidp.i75, align 4
  %66 = add i32 %tid.i76, -1
  %67 = icmp ult i32 %66, 63
  br i1 %67, label %lookup_desc.i78, label %skip_dtor.i77

lookup_desc.i78:                                  ; preds = %do_free.i74
  %idx.i79 = zext nneg i32 %tid.i76 to i64
  %slot.i80 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i79
  %desc.i81 = load ptr, ptr %slot.i80, align 8
  %68 = icmp eq ptr %desc.i81, null
  br i1 %68, label %skip_dtor.i77, label %read_dtor.i82

read_dtor.i82:                                    ; preds = %lookup_desc.i78
  %dtorp.i83 = getelementptr inbounds nuw i8, ptr %desc.i81, i64 16
  %dtor.i84 = load ptr, ptr %dtorp.i83, align 8
  %69 = icmp eq ptr %dtor.i84, null
  br i1 %69, label %skip_dtor.i77, label %call_dtor.i85

call_dtor.i85:                                    ; preds = %read_dtor.i82
  tail call void %dtor.i84(ptr nonnull %43)
  br label %skip_dtor.i77

skip_dtor.i77:                                    ; preds = %call_dtor.i85, %read_dtor.i82, %lookup_desc.i78, %do_free.i74
  tail call void @bucle_pool_free(ptr %hdr.i71)
  br label %bucle_arc_release.exit86

bucle_arc_release.exit86:                         ; preds = %bucle_arc_release.exit69, %skip_dtor.i77
  %hdr.i88 = getelementptr i8, ptr %38, i64 -16
  %rc.i89 = load i64, ptr %hdr.i88, align 4
  %rc1.i90 = add i64 %rc.i89, -1
  store i64 %rc1.i90, ptr %hdr.i88, align 4
  %70 = icmp eq i64 %rc1.i90, 0
  br i1 %70, label %do_free.i91, label %bucle_arc_release.exit103

do_free.i91:                                      ; preds = %bucle_arc_release.exit86
  %tidp.i92 = getelementptr i8, ptr %38, i64 -8
  %tid.i93 = load i32, ptr %tidp.i92, align 4
  %71 = add i32 %tid.i93, -1
  %72 = icmp ult i32 %71, 63
  br i1 %72, label %lookup_desc.i95, label %skip_dtor.i94

lookup_desc.i95:                                  ; preds = %do_free.i91
  %idx.i96 = zext nneg i32 %tid.i93 to i64
  %slot.i97 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i96
  %desc.i98 = load ptr, ptr %slot.i97, align 8
  %73 = icmp eq ptr %desc.i98, null
  br i1 %73, label %skip_dtor.i94, label %read_dtor.i99

read_dtor.i99:                                    ; preds = %lookup_desc.i95
  %dtorp.i100 = getelementptr inbounds nuw i8, ptr %desc.i98, i64 16
  %dtor.i101 = load ptr, ptr %dtorp.i100, align 8
  %74 = icmp eq ptr %dtor.i101, null
  br i1 %74, label %skip_dtor.i94, label %call_dtor.i102

call_dtor.i102:                                   ; preds = %read_dtor.i99
  tail call void %dtor.i101(ptr nonnull %38)
  br label %skip_dtor.i94

skip_dtor.i94:                                    ; preds = %call_dtor.i102, %read_dtor.i99, %lookup_desc.i95, %do_free.i91
  tail call void @bucle_pool_free(ptr %hdr.i88)
  br label %bucle_arc_release.exit103

bucle_arc_release.exit103:                        ; preds = %bucle_arc_release.exit86, %skip_dtor.i94
  %75 = load ptr, ptr %0, align 8
  %76 = icmp eq ptr %75, null
  br i1 %76, label %bucle_arc_release.exit120, label %do_release.i104

do_release.i104:                                  ; preds = %bucle_arc_release.exit103
  %hdr.i105 = getelementptr i8, ptr %75, i64 -16
  %rc.i106 = load i64, ptr %hdr.i105, align 4
  %rc1.i107 = add i64 %rc.i106, -1
  store i64 %rc1.i107, ptr %hdr.i105, align 4
  %77 = icmp eq i64 %rc1.i107, 0
  br i1 %77, label %do_free.i108, label %bucle_arc_release.exit120

do_free.i108:                                     ; preds = %do_release.i104
  %tidp.i109 = getelementptr i8, ptr %75, i64 -8
  %tid.i110 = load i32, ptr %tidp.i109, align 4
  %78 = add i32 %tid.i110, -1
  %79 = icmp ult i32 %78, 63
  br i1 %79, label %lookup_desc.i112, label %skip_dtor.i111

lookup_desc.i112:                                 ; preds = %do_free.i108
  %idx.i113 = zext nneg i32 %tid.i110 to i64
  %slot.i114 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i113
  %desc.i115 = load ptr, ptr %slot.i114, align 8
  %80 = icmp eq ptr %desc.i115, null
  br i1 %80, label %skip_dtor.i111, label %read_dtor.i116

read_dtor.i116:                                   ; preds = %lookup_desc.i112
  %dtorp.i117 = getelementptr inbounds nuw i8, ptr %desc.i115, i64 16
  %dtor.i118 = load ptr, ptr %dtorp.i117, align 8
  %81 = icmp eq ptr %dtor.i118, null
  br i1 %81, label %skip_dtor.i111, label %call_dtor.i119

call_dtor.i119:                                   ; preds = %read_dtor.i116
  tail call void %dtor.i118(ptr nonnull %75)
  br label %skip_dtor.i111

skip_dtor.i111:                                   ; preds = %call_dtor.i119, %read_dtor.i116, %lookup_desc.i112, %do_free.i108
  tail call void @bucle_pool_free(ptr %hdr.i105)
  br label %bucle_arc_release.exit120

bucle_arc_release.exit120:                        ; preds = %bucle_arc_release.exit103, %do_release.i104, %skip_dtor.i111
  %82 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %83 = load ptr, ptr %82, align 8
  %84 = icmp eq ptr %83, null
  br i1 %84, label %bucle_arc_retain.exit, label %do_release.i121

do_release.i121:                                  ; preds = %bucle_arc_release.exit120
  %hdr.i122 = getelementptr i8, ptr %83, i64 -16
  %rc.i123 = load i64, ptr %hdr.i122, align 4
  %rc1.i124 = add i64 %rc.i123, -1
  store i64 %rc1.i124, ptr %hdr.i122, align 4
  %85 = icmp eq i64 %rc1.i124, 0
  br i1 %85, label %do_free.i125, label %bucle_arc_retain.exit

do_free.i125:                                     ; preds = %do_release.i121
  %tidp.i126 = getelementptr i8, ptr %83, i64 -8
  %tid.i127 = load i32, ptr %tidp.i126, align 4
  %86 = add i32 %tid.i127, -1
  %87 = icmp ult i32 %86, 63
  br i1 %87, label %lookup_desc.i129, label %skip_dtor.i128

lookup_desc.i129:                                 ; preds = %do_free.i125
  %idx.i130 = zext nneg i32 %tid.i127 to i64
  %slot.i131 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i130
  %desc.i132 = load ptr, ptr %slot.i131, align 8
  %88 = icmp eq ptr %desc.i132, null
  br i1 %88, label %skip_dtor.i128, label %read_dtor.i133

read_dtor.i133:                                   ; preds = %lookup_desc.i129
  %dtorp.i134 = getelementptr inbounds nuw i8, ptr %desc.i132, i64 16
  %dtor.i135 = load ptr, ptr %dtorp.i134, align 8
  %89 = icmp eq ptr %dtor.i135, null
  br i1 %89, label %skip_dtor.i128, label %call_dtor.i136

call_dtor.i136:                                   ; preds = %read_dtor.i133
  tail call void %dtor.i135(ptr nonnull %83)
  br label %skip_dtor.i128

skip_dtor.i128:                                   ; preds = %call_dtor.i136, %read_dtor.i133, %lookup_desc.i129, %do_free.i125
  tail call void @bucle_pool_free(ptr %hdr.i122)
  br label %bucle_arc_retain.exit

bucle_arc_retain.exit:                            ; preds = %bucle_arc_release.exit120, %do_release.i121, %skip_dtor.i128
  store ptr %13, ptr %0, align 1
  store ptr %50, ptr %82, align 1
  %rc.i139 = load i64, ptr %hdr.i, align 4
  %90 = add i64 %rc.i139, 1
  store i64 %90, ptr %hdr.i, align 4
  %91 = load ptr, ptr %82, align 8
  %92 = icmp eq ptr %91, null
  br i1 %92, label %do_release.i144, label %do_retain.i140

do_retain.i140:                                   ; preds = %bucle_arc_retain.exit
  %hdr.i141 = getelementptr i8, ptr %91, i64 -16
  %rc.i142 = load i64, ptr %hdr.i141, align 4
  %93 = add i64 %rc.i142, 1
  store i64 %93, ptr %hdr.i141, align 4
  %rc.i146.pre = load i64, ptr %hdr.i, align 4
  %94 = add i64 %rc.i146.pre, -1
  br label %do_release.i144

do_release.i144:                                  ; preds = %do_retain.i140, %bucle_arc_retain.exit
  %rc.i146 = phi i64 [ %94, %do_retain.i140 ], [ %rc.i139, %bucle_arc_retain.exit ]
  store i64 %rc.i146, ptr %hdr.i, align 4
  %95 = icmp eq i64 %rc.i146, 0
  br i1 %95, label %do_free.i148, label %do_release.i161

do_free.i148:                                     ; preds = %do_release.i144
  %tidp.i149 = getelementptr i8, ptr %13, i64 -8
  %tid.i150 = load i32, ptr %tidp.i149, align 4
  %96 = add i32 %tid.i150, -1
  %97 = icmp ult i32 %96, 63
  br i1 %97, label %lookup_desc.i152, label %skip_dtor.i151

lookup_desc.i152:                                 ; preds = %do_free.i148
  %idx.i153 = zext nneg i32 %tid.i150 to i64
  %slot.i154 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i153
  %desc.i155 = load ptr, ptr %slot.i154, align 8
  %98 = icmp eq ptr %desc.i155, null
  br i1 %98, label %skip_dtor.i151, label %read_dtor.i156

read_dtor.i156:                                   ; preds = %lookup_desc.i152
  %dtorp.i157 = getelementptr inbounds nuw i8, ptr %desc.i155, i64 16
  %dtor.i158 = load ptr, ptr %dtorp.i157, align 8
  %99 = icmp eq ptr %dtor.i158, null
  br i1 %99, label %skip_dtor.i151, label %call_dtor.i159

call_dtor.i159:                                   ; preds = %read_dtor.i156
  tail call void %dtor.i158(ptr nonnull %13)
  br label %skip_dtor.i151

skip_dtor.i151:                                   ; preds = %call_dtor.i159, %read_dtor.i156, %lookup_desc.i152, %do_free.i148
  tail call void @bucle_pool_free(ptr %hdr.i)
  br label %do_release.i161

do_release.i161:                                  ; preds = %skip_dtor.i151, %do_release.i144
  %rc.i163 = load i64, ptr %hdr.i35, align 4
  %rc1.i164 = add i64 %rc.i163, -1
  store i64 %rc1.i164, ptr %hdr.i35, align 4
  %100 = icmp eq i64 %rc1.i164, 0
  br i1 %100, label %do_free.i165, label %bucle_arc_release.exit177

do_free.i165:                                     ; preds = %do_release.i161
  %tidp.i166 = getelementptr i8, ptr %50, i64 -8
  %tid.i167 = load i32, ptr %tidp.i166, align 4
  %101 = add i32 %tid.i167, -1
  %102 = icmp ult i32 %101, 63
  br i1 %102, label %lookup_desc.i169, label %skip_dtor.i168

lookup_desc.i169:                                 ; preds = %do_free.i165
  %idx.i170 = zext nneg i32 %tid.i167 to i64
  %slot.i171 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i170
  %desc.i172 = load ptr, ptr %slot.i171, align 8
  %103 = icmp eq ptr %desc.i172, null
  br i1 %103, label %skip_dtor.i168, label %read_dtor.i173

read_dtor.i173:                                   ; preds = %lookup_desc.i169
  %dtorp.i174 = getelementptr inbounds nuw i8, ptr %desc.i172, i64 16
  %dtor.i175 = load ptr, ptr %dtorp.i174, align 8
  %104 = icmp eq ptr %dtor.i175, null
  br i1 %104, label %skip_dtor.i168, label %call_dtor.i176

call_dtor.i176:                                   ; preds = %read_dtor.i173
  tail call void %dtor.i175(ptr nonnull %50)
  br label %skip_dtor.i168

skip_dtor.i168:                                   ; preds = %call_dtor.i176, %read_dtor.i173, %lookup_desc.i169, %do_free.i165
  tail call void @bucle_pool_free(ptr %hdr.i35)
  br label %bucle_arc_release.exit177

bucle_arc_release.exit177:                        ; preds = %do_release.i161, %skip_dtor.i168
  ret void
}

; Function Attrs: uwtable
define internal fastcc void @__bucle.src.4.show(ptr readonly captures(none) %0) unnamed_addr #0 {
entry:
  %.sroa.0.0.copyload = load ptr, ptr %0, align 1
  %.sroa.4.0..sroa_idx = getelementptr inbounds nuw i8, ptr %0, i64 8
  %.sroa.4.0.copyload = load ptr, ptr %.sroa.4.0..sroa_idx, align 1
  %1 = icmp eq ptr %.sroa.0.0.copyload, null
  br i1 %1, label %bucle_arc_retain.exit, label %do_retain.i

do_retain.i:                                      ; preds = %entry
  %hdr.i = getelementptr i8, ptr %.sroa.0.0.copyload, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 4
  %2 = add i64 %rc.i, 1
  store i64 %2, ptr %hdr.i, align 4
  br label %bucle_arc_retain.exit

bucle_arc_retain.exit:                            ; preds = %entry, %do_retain.i
  %3 = icmp eq ptr %.sroa.4.0.copyload, null
  br i1 %3, label %bucle_arc_retain.exit8, label %do_retain.i5

do_retain.i5:                                     ; preds = %bucle_arc_retain.exit
  %hdr.i6 = getelementptr i8, ptr %.sroa.4.0.copyload, i64 -16
  %rc.i7 = load i64, ptr %hdr.i6, align 4
  %4 = add i64 %rc.i7, 1
  store i64 %4, ptr %hdr.i6, align 4
  br label %bucle_arc_retain.exit8

bucle_arc_retain.exit8:                           ; preds = %bucle_arc_retain.exit, %do_retain.i5
  %5 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %6 = getelementptr inbounds nuw i8, ptr %5, i64 16
  %7 = load ptr, ptr %6, align 8, !tbaa !16
  store i8 91, ptr %7, align 1
  %8 = load ptr, ptr %6, align 8, !tbaa !16
  %9 = getelementptr inbounds nuw i8, ptr %8, i64 1
  store i8 0, ptr %9, align 1, !tbaa !21
  store i64 1, ptr %5, align 8, !tbaa !22
  %10 = load ptr, ptr %6, align 8, !tbaa !16
  %11 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef %10) #25
  br i1 %1, label %write_cstr.exit, label %12

12:                                               ; preds = %bucle_arc_retain.exit8
  %13 = getelementptr inbounds nuw i8, ptr %.sroa.0.0.copyload, i64 16
  %14 = load ptr, ptr %13, align 8, !tbaa !16
  br label %write_cstr.exit

write_cstr.exit:                                  ; preds = %bucle_arc_retain.exit8, %12
  %15 = phi ptr [ %14, %12 ], [ @kPascalEmptyStringData, %bucle_arc_retain.exit8 ]
  %16 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef %15) #25
  %17 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %18 = getelementptr inbounds nuw i8, ptr %17, i64 16
  %19 = load ptr, ptr %18, align 8, !tbaa !16
  store i8 124, ptr %19, align 1
  %20 = load ptr, ptr %18, align 8, !tbaa !16
  %21 = getelementptr inbounds nuw i8, ptr %20, i64 1
  store i8 0, ptr %21, align 1, !tbaa !21
  store i64 1, ptr %17, align 8, !tbaa !22
  %22 = load ptr, ptr %18, align 8, !tbaa !16
  %23 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef %22) #25
  br i1 %3, label %write_cstr.exit9, label %24

24:                                               ; preds = %write_cstr.exit
  %25 = getelementptr inbounds nuw i8, ptr %.sroa.4.0.copyload, i64 16
  %26 = load ptr, ptr %25, align 8, !tbaa !16
  br label %write_cstr.exit9

write_cstr.exit9:                                 ; preds = %write_cstr.exit, %24
  %27 = phi ptr [ %26, %24 ], [ @kPascalEmptyStringData, %write_cstr.exit ]
  %28 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef %27) #25
  %29 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %30 = getelementptr inbounds nuw i8, ptr %29, i64 16
  %31 = load ptr, ptr %30, align 8, !tbaa !16
  store i8 93, ptr %31, align 1
  %32 = load ptr, ptr %30, align 8, !tbaa !16
  %33 = getelementptr inbounds nuw i8, ptr %32, i64 1
  store i8 0, ptr %33, align 1, !tbaa !21
  store i64 1, ptr %29, align 8, !tbaa !22
  %34 = load ptr, ptr %30, align 8, !tbaa !16
  %35 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef %34) #25
  %putchar.i = tail call i32 @putchar(i32 10)
  %hdr.i10 = getelementptr i8, ptr %29, i64 -16
  %rc.i11 = load i64, ptr %hdr.i10, align 8
  %rc1.i = add i64 %rc.i11, -1
  store i64 %rc1.i, ptr %hdr.i10, align 8
  %36 = icmp eq i64 %rc1.i, 0
  br i1 %36, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %write_cstr.exit9
  %tidp.i = getelementptr i8, ptr %29, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %37 = add i32 %tid.i, -1
  %38 = icmp ult i32 %37, 63
  br i1 %38, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %39 = icmp eq ptr %desc.i, null
  br i1 %39, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %40 = icmp eq ptr %dtor.i, null
  br i1 %40, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %29)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @bucle_pool_free(ptr %hdr.i10)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %write_cstr.exit9, %skip_dtor.i
  %hdr.i12 = getelementptr i8, ptr %17, i64 -16
  %rc.i13 = load i64, ptr %hdr.i12, align 4
  %rc1.i14 = add i64 %rc.i13, -1
  store i64 %rc1.i14, ptr %hdr.i12, align 4
  %41 = icmp eq i64 %rc1.i14, 0
  br i1 %41, label %do_free.i15, label %bucle_arc_release.exit27

do_free.i15:                                      ; preds = %bucle_arc_release.exit
  %tidp.i16 = getelementptr i8, ptr %17, i64 -8
  %tid.i17 = load i32, ptr %tidp.i16, align 4
  %42 = add i32 %tid.i17, -1
  %43 = icmp ult i32 %42, 63
  br i1 %43, label %lookup_desc.i19, label %skip_dtor.i18

lookup_desc.i19:                                  ; preds = %do_free.i15
  %idx.i20 = zext nneg i32 %tid.i17 to i64
  %slot.i21 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i20
  %desc.i22 = load ptr, ptr %slot.i21, align 8
  %44 = icmp eq ptr %desc.i22, null
  br i1 %44, label %skip_dtor.i18, label %read_dtor.i23

read_dtor.i23:                                    ; preds = %lookup_desc.i19
  %dtorp.i24 = getelementptr inbounds nuw i8, ptr %desc.i22, i64 16
  %dtor.i25 = load ptr, ptr %dtorp.i24, align 8
  %45 = icmp eq ptr %dtor.i25, null
  br i1 %45, label %skip_dtor.i18, label %call_dtor.i26

call_dtor.i26:                                    ; preds = %read_dtor.i23
  tail call void %dtor.i25(ptr nonnull %17)
  br label %skip_dtor.i18

skip_dtor.i18:                                    ; preds = %call_dtor.i26, %read_dtor.i23, %lookup_desc.i19, %do_free.i15
  tail call void @bucle_pool_free(ptr %hdr.i12)
  br label %bucle_arc_release.exit27

bucle_arc_release.exit27:                         ; preds = %bucle_arc_release.exit, %skip_dtor.i18
  %hdr.i28 = getelementptr i8, ptr %5, i64 -16
  %rc.i29 = load i64, ptr %hdr.i28, align 4
  %rc1.i30 = add i64 %rc.i29, -1
  store i64 %rc1.i30, ptr %hdr.i28, align 4
  %46 = icmp eq i64 %rc1.i30, 0
  br i1 %46, label %do_free.i31, label %bucle_arc_release.exit43

do_free.i31:                                      ; preds = %bucle_arc_release.exit27
  %tidp.i32 = getelementptr i8, ptr %5, i64 -8
  %tid.i33 = load i32, ptr %tidp.i32, align 4
  %47 = add i32 %tid.i33, -1
  %48 = icmp ult i32 %47, 63
  br i1 %48, label %lookup_desc.i35, label %skip_dtor.i34

lookup_desc.i35:                                  ; preds = %do_free.i31
  %idx.i36 = zext nneg i32 %tid.i33 to i64
  %slot.i37 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i36
  %desc.i38 = load ptr, ptr %slot.i37, align 8
  %49 = icmp eq ptr %desc.i38, null
  br i1 %49, label %skip_dtor.i34, label %read_dtor.i39

read_dtor.i39:                                    ; preds = %lookup_desc.i35
  %dtorp.i40 = getelementptr inbounds nuw i8, ptr %desc.i38, i64 16
  %dtor.i41 = load ptr, ptr %dtorp.i40, align 8
  %50 = icmp eq ptr %dtor.i41, null
  br i1 %50, label %skip_dtor.i34, label %call_dtor.i42

call_dtor.i42:                                    ; preds = %read_dtor.i39
  tail call void %dtor.i41(ptr nonnull %5)
  br label %skip_dtor.i34

skip_dtor.i34:                                    ; preds = %call_dtor.i42, %read_dtor.i39, %lookup_desc.i35, %do_free.i31
  tail call void @bucle_pool_free(ptr %hdr.i28)
  br label %bucle_arc_release.exit43

bucle_arc_release.exit43:                         ; preds = %bucle_arc_release.exit27, %skip_dtor.i34
  br i1 %1, label %bucle_arc_release.exit59, label %do_release.i

do_release.i:                                     ; preds = %bucle_arc_release.exit43
  %hdr.i44 = getelementptr i8, ptr %.sroa.0.0.copyload, i64 -16
  %rc.i45 = load i64, ptr %hdr.i44, align 4
  %rc1.i46 = add i64 %rc.i45, -1
  store i64 %rc1.i46, ptr %hdr.i44, align 4
  %51 = icmp eq i64 %rc1.i46, 0
  br i1 %51, label %do_free.i47, label %bucle_arc_release.exit59

do_free.i47:                                      ; preds = %do_release.i
  %tidp.i48 = getelementptr i8, ptr %.sroa.0.0.copyload, i64 -8
  %tid.i49 = load i32, ptr %tidp.i48, align 4
  %52 = add i32 %tid.i49, -1
  %53 = icmp ult i32 %52, 63
  br i1 %53, label %lookup_desc.i51, label %skip_dtor.i50

lookup_desc.i51:                                  ; preds = %do_free.i47
  %idx.i52 = zext nneg i32 %tid.i49 to i64
  %slot.i53 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i52
  %desc.i54 = load ptr, ptr %slot.i53, align 8
  %54 = icmp eq ptr %desc.i54, null
  br i1 %54, label %skip_dtor.i50, label %read_dtor.i55

read_dtor.i55:                                    ; preds = %lookup_desc.i51
  %dtorp.i56 = getelementptr inbounds nuw i8, ptr %desc.i54, i64 16
  %dtor.i57 = load ptr, ptr %dtorp.i56, align 8
  %55 = icmp eq ptr %dtor.i57, null
  br i1 %55, label %skip_dtor.i50, label %call_dtor.i58

call_dtor.i58:                                    ; preds = %read_dtor.i55
  tail call void %dtor.i57(ptr nonnull %.sroa.0.0.copyload)
  br label %skip_dtor.i50

skip_dtor.i50:                                    ; preds = %call_dtor.i58, %read_dtor.i55, %lookup_desc.i51, %do_free.i47
  tail call void @bucle_pool_free(ptr %hdr.i44)
  br label %bucle_arc_release.exit59

bucle_arc_release.exit59:                         ; preds = %bucle_arc_release.exit43, %do_release.i, %skip_dtor.i50
  br i1 %3, label %bucle_arc_release.exit76, label %do_release.i60

do_release.i60:                                   ; preds = %bucle_arc_release.exit59
  %hdr.i61 = getelementptr i8, ptr %.sroa.4.0.copyload, i64 -16
  %rc.i62 = load i64, ptr %hdr.i61, align 4
  %rc1.i63 = add i64 %rc.i62, -1
  store i64 %rc1.i63, ptr %hdr.i61, align 4
  %56 = icmp eq i64 %rc1.i63, 0
  br i1 %56, label %do_free.i64, label %bucle_arc_release.exit76

do_free.i64:                                      ; preds = %do_release.i60
  %tidp.i65 = getelementptr i8, ptr %.sroa.4.0.copyload, i64 -8
  %tid.i66 = load i32, ptr %tidp.i65, align 4
  %57 = add i32 %tid.i66, -1
  %58 = icmp ult i32 %57, 63
  br i1 %58, label %lookup_desc.i68, label %skip_dtor.i67

lookup_desc.i68:                                  ; preds = %do_free.i64
  %idx.i69 = zext nneg i32 %tid.i66 to i64
  %slot.i70 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i69
  %desc.i71 = load ptr, ptr %slot.i70, align 8
  %59 = icmp eq ptr %desc.i71, null
  br i1 %59, label %skip_dtor.i67, label %read_dtor.i72

read_dtor.i72:                                    ; preds = %lookup_desc.i68
  %dtorp.i73 = getelementptr inbounds nuw i8, ptr %desc.i71, i64 16
  %dtor.i74 = load ptr, ptr %dtorp.i73, align 8
  %60 = icmp eq ptr %dtor.i74, null
  br i1 %60, label %skip_dtor.i67, label %call_dtor.i75

call_dtor.i75:                                    ; preds = %read_dtor.i72
  tail call void %dtor.i74(ptr nonnull %.sroa.4.0.copyload)
  br label %skip_dtor.i67

skip_dtor.i67:                                    ; preds = %call_dtor.i75, %read_dtor.i72, %lookup_desc.i68, %do_free.i64
  tail call void @bucle_pool_free(ptr %hdr.i61)
  br label %bucle_arc_release.exit76

bucle_arc_release.exit76:                         ; preds = %bucle_arc_release.exit59, %do_release.i60, %skip_dtor.i67
  ret void
}

; Function Attrs: nofree nounwind uwtable
define void @write_i64(i64 %0) local_unnamed_addr #1 {
entry:
  %1 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %0)
  ret void
}

; Function Attrs: nofree nounwind uwtable
define void @write_newline() local_unnamed_addr #1 {
entry:
  %putchar = tail call i32 @putchar(i32 10)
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
  tail call void @bucle_pool_free(ptr %hdr)
  br label %exit

exit:                                             ; preds = %skip_dtor, %do_release, %entry
  ret void
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #2

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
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

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #4

; Function Attrs: mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define internal void @pascal_string_arc_destructor(ptr noundef readonly captures(address) %0) #5 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !16
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %5 = icmp eq ptr %3, %4
  br i1 %5, label %7, label %6

6:                                                ; preds = %1
  tail call void @bucle_pool_free(ptr noundef %3)
  br label %7

7:                                                ; preds = %1, %6
  ret void
}

; Function Attrs: mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local void @free(ptr allocptr noundef captures(none)) local_unnamed_addr #6

; Function Attrs: nofree nounwind uwtable
define dso_local void @pascal_strings_init() local_unnamed_addr #7 {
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

; Function Attrs: nofree nounwind uwtable
define dso_local range(i32 0, 64) i32 @bucle_arc_register_type(ptr noundef %0) local_unnamed_addr #7 {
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
define internal fastcc nonnull ptr @pascal_string_alloc(i64 noundef %0) unnamed_addr #7 {
  %2 = load i32, ptr @kPascalStringTypeId, align 4, !tbaa !7
  %3 = icmp eq i32 %2, 0
  br i1 %3, label %4, label %8

4:                                                ; preds = %1
  %count.i = load i32, ptr @bucle_arc_count, align 4
  %5 = icmp ugt i32 %count.i, 63
  br i1 %5, label %registry_full.i, label %bucle_arc_register_type.exit

registry_full.i:                                  ; preds = %4
  %6 = sext i32 %count.i to i64
  tail call void @bucle_rt_extent_error(ptr nonnull @.bucle_arc_site, i64 %6)
  unreachable

bucle_arc_register_type.exit:                     ; preds = %4
  %idx.i = zext nneg i32 %count.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  store ptr @kPascalStringDesc, ptr %slot.i, align 8
  %7 = add nuw nsw i32 %count.i, 1
  store i32 %7, ptr @bucle_arc_count, align 4
  store i32 %count.i, ptr @kPascalStringTypeId, align 4, !tbaa !7
  br label %8

8:                                                ; preds = %1, %bucle_arc_register_type.exit
  %9 = phi i32 [ %2, %1 ], [ %count.i, %bucle_arc_register_type.exit ]
  %10 = icmp ugt i64 %0, 9223372036854775750
  br i1 %10, label %11, label %12

11:                                               ; preds = %8
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str, i64 noundef %0) #25
  unreachable

12:                                               ; preds = %8
  %13 = add nuw nsw i64 %0, 56
  %14 = and i64 %13, 9223372036854775792
  %count.i5 = load i32, ptr @bucle_arc_count, align 4
  %15 = icmp eq i32 %9, 0
  %16 = icmp uge i32 %9, %count.i5
  %17 = or i1 %15, %16
  br i1 %17, label %bucle_arc_alloc_sized.exit.thread, label %lookup.i

lookup.i:                                         ; preds = %12
  %idx.i6 = sext i32 %9 to i64
  %slot.i7 = getelementptr inbounds ptr, ptr @bucle_arc_registry, i64 %idx.i6
  %desc.i = load ptr, ptr %slot.i7, align 8
  %18 = icmp eq ptr %desc.i, null
  br i1 %18, label %bucle_arc_alloc_sized.exit.thread, label %alloc.i

alloc.i:                                          ; preds = %lookup.i
  %hdr.i = tail call ptr @bucle_pool_malloc(i64 %14)
  %19 = icmp eq ptr %hdr.i, null
  br i1 %19, label %bucle_arc_alloc_sized.exit.thread, label %bucle_arc_alloc_sized.exit

bucle_arc_alloc_sized.exit:                       ; preds = %alloc.i
  store i64 1, ptr %hdr.i, align 4
  %20 = getelementptr inbounds nuw i8, ptr %hdr.i, i64 8
  store i32 %9, ptr %20, align 4
  %21 = getelementptr inbounds nuw i8, ptr %hdr.i, i64 12
  store i32 0, ptr %21, align 4
  %payload.i = getelementptr i8, ptr %hdr.i, i64 16
  %22 = icmp eq ptr %payload.i, null
  br i1 %22, label %bucle_arc_alloc_sized.exit.thread, label %23

bucle_arc_alloc_sized.exit.thread:                ; preds = %12, %lookup.i, %alloc.i, %bucle_arc_alloc_sized.exit
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #25
  unreachable

23:                                               ; preds = %bucle_arc_alloc_sized.exit
  store i64 0, ptr %payload.i, align 8, !tbaa !22
  %24 = add nsw i64 %14, -41
  %25 = getelementptr i8, ptr %hdr.i, i64 24
  store i64 %24, ptr %25, align 8, !tbaa !23
  %26 = getelementptr i8, ptr %hdr.i, i64 40
  %27 = getelementptr i8, ptr %hdr.i, i64 32
  store ptr %26, ptr %27, align 8, !tbaa !16
  store i8 0, ptr %26, align 8, !tbaa !21
  ret ptr %payload.i
}

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias ptr @bucle_arc_alloc_sized(i32 noundef %0, i64 noundef %1) local_unnamed_addr #8 {
entry:
  %count = load i32, ptr @bucle_arc_count, align 4
  %2 = icmp eq i32 %0, 0
  %3 = icmp uge i32 %0, %count
  %4 = or i1 %2, %3
  %5 = icmp ugt i64 %1, 9223372036854775791
  %6 = or i1 %5, %4
  br i1 %6, label %common.ret, label %lookup

lookup:                                           ; preds = %entry
  %idx = sext i32 %0 to i64
  %slot = getelementptr inbounds ptr, ptr @bucle_arc_registry, i64 %idx
  %desc = load ptr, ptr %slot, align 8
  %7 = icmp eq ptr %desc, null
  br i1 %7, label %common.ret, label %alloc

alloc:                                            ; preds = %lookup
  %total = add nuw nsw i64 %1, 16
  %hdr = tail call ptr @bucle_pool_malloc(i64 %total)
  %8 = icmp eq ptr %hdr, null
  br i1 %8, label %common.ret, label %init

common.ret:                                       ; preds = %entry, %lookup, %alloc, %init
  %common.ret.op = phi ptr [ %payload, %init ], [ null, %alloc ], [ null, %lookup ], [ null, %entry ]
  ret ptr %common.ret.op

init:                                             ; preds = %alloc
  store i64 1, ptr %hdr, align 4
  %9 = getelementptr inbounds nuw i8, ptr %hdr, i64 8
  store i32 %0, ptr %9, align 4
  %10 = getelementptr inbounds nuw i8, ptr %hdr, i64 12
  store i32 0, ptr %10, align 4
  %payload = getelementptr i8, ptr %hdr, i64 16
  br label %common.ret
}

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

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @pascal_string_length(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #10 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %5, label %3

3:                                                ; preds = %1
  %4 = load i64, ptr %0, align 8, !tbaa !22
  br label %5

5:                                                ; preds = %1, %3
  %6 = phi i64 [ %4, %3 ], [ 0, %1 ]
  ret i64 %6
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umax.i64(i64, i64) #11

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #12

; Function Attrs: mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @realloc(ptr allocptr noundef captures(none), i64 noundef) local_unnamed_addr #13

; Function Attrs: nofree nounwind uwtable
define dso_local nonnull ptr @pascal_string_concat(ptr noundef readonly captures(address_is_null) %0, ptr noundef readonly captures(address_is_null) %1) local_unnamed_addr #9 {
  %3 = icmp eq ptr %0, null
  br i1 %3, label %6, label %4

4:                                                ; preds = %2
  %5 = load i64, ptr %0, align 8, !tbaa !22
  br label %6

6:                                                ; preds = %2, %4
  %7 = phi i64 [ %5, %4 ], [ 0, %2 ]
  %8 = icmp eq ptr %1, null
  br i1 %8, label %11, label %9

9:                                                ; preds = %6
  %10 = load i64, ptr %1, align 8, !tbaa !22
  br label %11

11:                                               ; preds = %6, %9
  %12 = phi i64 [ %10, %9 ], [ 0, %6 ]
  %13 = add i64 %12, %7
  %14 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %13)
  %15 = getelementptr inbounds nuw i8, ptr %14, i64 16
  %16 = load ptr, ptr %15, align 8, !tbaa !16
  br i1 %3, label %20, label %17

17:                                               ; preds = %11
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %19 = load ptr, ptr %18, align 8, !tbaa !16
  br label %20

20:                                               ; preds = %11, %17
  %21 = phi ptr [ %19, %17 ], [ @kPascalEmptyStringData, %11 ]
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %16, ptr align 1 %21, i64 %7, i1 false)
  %22 = load ptr, ptr %15, align 8, !tbaa !16
  br i1 %8, label %26, label %23

23:                                               ; preds = %20
  %24 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %25 = load ptr, ptr %24, align 8, !tbaa !16
  br label %26

26:                                               ; preds = %20, %23
  %27 = phi ptr [ %25, %23 ], [ @kPascalEmptyStringData, %20 ]
  %28 = getelementptr inbounds i8, ptr %22, i64 %7
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %28, ptr align 1 %27, i64 %12, i1 false)
  %29 = load ptr, ptr %15, align 8, !tbaa !16
  %30 = getelementptr inbounds i8, ptr %29, i64 %13
  store i8 0, ptr %30, align 1, !tbaa !21
  store i64 %13, ptr %14, align 8, !tbaa !22
  ret ptr %14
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
  %8 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef %7) #25
  ret void
}

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #14

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #15 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef nonnull @.str.11) #25
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef %0) #25
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #26
  unreachable
}

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #16

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #15 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef nonnull @.str.2.20) #25
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef %0) #25
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef nonnull @.str.3) #25
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %1) #25
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.31)
  tail call void @exit(i32 noundef 1) #26
  unreachable
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias ptr @bucle_pool_malloc(i64 noundef %0) local_unnamed_addr #17 {
  %2 = icmp ult i64 %0, 257
  br i1 %2, label %3, label %87

3:                                                ; preds = %1
  %4 = add nuw nsw i64 %0, 15
  %5 = lshr i64 %4, 4
  %6 = tail call range(i64 0, 17) i64 @llvm.umax.i64(i64 %5, i64 1)
  %7 = shl nuw nsw i64 %6, 4
  %8 = add nuw nsw i64 %7, 16
  %9 = getelementptr inbounds nuw ptr, ptr @pool_current_page, i64 %6
  %10 = load ptr, ptr %9, align 8, !tbaa !24
  %11 = icmp eq ptr %10, null
  br i1 %11, label %25, label %12

12:                                               ; preds = %3
  %13 = getelementptr inbounds nuw i8, ptr %10, i64 16
  %14 = load ptr, ptr %13, align 8, !tbaa !26
  %15 = icmp eq ptr %14, null
  br i1 %15, label %16, label %71

16:                                               ; preds = %12
  %17 = getelementptr inbounds nuw i8, ptr %10, i64 32
  %18 = load ptr, ptr %17, align 8, !tbaa !29
  %19 = getelementptr inbounds nuw i8, ptr %10, i64 24
  %20 = load ptr, ptr %19, align 8, !tbaa !30
  %21 = ptrtoint ptr %18 to i64
  %22 = ptrtoint ptr %20 to i64
  %23 = sub i64 %21, %22
  %24 = icmp ult i64 %23, %8
  br i1 %24, label %25, label %76

25:                                               ; preds = %16, %3
  %26 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %6
  %27 = load ptr, ptr %26, align 8, !tbaa !24
  %28 = icmp eq ptr %27, null
  br i1 %28, label %44, label %29

29:                                               ; preds = %25
  %30 = getelementptr inbounds nuw i8, ptr %27, i64 8
  %31 = load ptr, ptr %30, align 8, !tbaa !31
  %32 = icmp eq ptr %31, null
  %33 = load ptr, ptr %27, align 8, !tbaa !32
  br i1 %32, label %35, label %34

34:                                               ; preds = %29
  store ptr %33, ptr %31, align 8, !tbaa !32
  br label %40

35:                                               ; preds = %29
  %36 = getelementptr inbounds nuw i8, ptr %27, i64 44
  %37 = load i32, ptr %36, align 4, !tbaa !33
  %38 = zext i32 %37 to i64
  %39 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %38
  store ptr %33, ptr %39, align 8, !tbaa !24
  br label %40

40:                                               ; preds = %35, %34
  %41 = icmp eq ptr %33, null
  br i1 %41, label %66, label %42

42:                                               ; preds = %40
  %43 = getelementptr inbounds nuw i8, ptr %33, i64 8
  store ptr %31, ptr %43, align 8, !tbaa !31
  br label %66

44:                                               ; preds = %25
  %45 = load ptr, ptr @pool_empty_pages, align 8, !tbaa !24
  %46 = icmp eq ptr %45, null
  br i1 %46, label %51, label %47

47:                                               ; preds = %44
  %48 = load ptr, ptr %45, align 8, !tbaa !32
  store ptr %48, ptr @pool_empty_pages, align 8, !tbaa !24
  %49 = load i32, ptr @pool_empty_count, align 4, !tbaa !7
  %50 = add i32 %49, -1
  store i32 %50, ptr @pool_empty_count, align 4, !tbaa !7
  br label %57

51:                                               ; preds = %44
  %52 = tail call dereferenceable_or_null(65536) ptr @malloc(i64 noundef 65536) #27
  %53 = icmp eq ptr %52, null
  br i1 %53, label %98, label %54

54:                                               ; preds = %51
  %55 = getelementptr inbounds nuw i8, ptr %52, i64 65536
  %56 = getelementptr inbounds nuw i8, ptr %52, i64 32
  store ptr %55, ptr %56, align 8, !tbaa !29
  br label %57

57:                                               ; preds = %47, %54
  %58 = phi ptr [ %45, %47 ], [ %52, %54 ]
  %59 = getelementptr inbounds nuw i8, ptr %58, i64 48
  store i32 0, ptr %59, align 8, !tbaa !34
  %60 = trunc nuw nsw i64 %6 to i32
  %61 = getelementptr inbounds nuw i8, ptr %58, i64 44
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %58, i8 0, i64 16, i1 false)
  store i32 %60, ptr %61, align 4, !tbaa !33
  %62 = getelementptr inbounds nuw i8, ptr %58, i64 16
  store ptr null, ptr %62, align 8, !tbaa !26
  %63 = getelementptr inbounds nuw i8, ptr %58, i64 64
  %64 = getelementptr inbounds nuw i8, ptr %58, i64 24
  store ptr %63, ptr %64, align 8, !tbaa !30
  %65 = getelementptr inbounds nuw i8, ptr %58, i64 40
  store i32 0, ptr %65, align 8, !tbaa !35
  store ptr %58, ptr %9, align 8, !tbaa !24
  br label %76

66:                                               ; preds = %42, %40
  %67 = getelementptr inbounds nuw i8, ptr %27, i64 48
  store i32 0, ptr %67, align 8, !tbaa !34
  %68 = getelementptr inbounds nuw i8, ptr %27, i64 16
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %27, i8 0, i64 16, i1 false)
  %69 = load ptr, ptr %68, align 8, !tbaa !26
  store ptr %27, ptr %9, align 8, !tbaa !24
  %70 = icmp eq ptr %69, null
  br i1 %70, label %._crit_edge, label %71

._crit_edge:                                      ; preds = %66
  %.phi.trans.insert = getelementptr inbounds nuw i8, ptr %27, i64 24
  %.pre = load ptr, ptr %.phi.trans.insert, align 8, !tbaa !30
  br label %76

71:                                               ; preds = %12, %66
  %72 = phi ptr [ %27, %66 ], [ %10, %12 ]
  %73 = phi ptr [ %69, %66 ], [ %14, %12 ]
  %74 = getelementptr inbounds nuw i8, ptr %72, i64 16
  %75 = load ptr, ptr %73, align 8, !tbaa !36
  store ptr %75, ptr %74, align 8, !tbaa !26
  br label %81

76:                                               ; preds = %._crit_edge, %16, %57
  %77 = phi ptr [ %63, %57 ], [ %.pre, %._crit_edge ], [ %20, %16 ]
  %78 = phi ptr [ %58, %57 ], [ %27, %._crit_edge ], [ %10, %16 ]
  %79 = getelementptr inbounds nuw i8, ptr %78, i64 24
  %80 = getelementptr inbounds nuw i8, ptr %77, i64 %8
  store ptr %80, ptr %79, align 8, !tbaa !30
  br label %81

81:                                               ; preds = %76, %71
  %82 = phi ptr [ %72, %71 ], [ %78, %76 ]
  %83 = phi ptr [ %73, %71 ], [ %77, %76 ]
  %84 = getelementptr inbounds nuw i8, ptr %82, i64 40
  %85 = load i32, ptr %84, align 8, !tbaa !35
  %86 = add i32 %85, 1
  store i32 %86, ptr %84, align 8, !tbaa !35
  store ptr %82, ptr %83, align 8, !tbaa !38
  br label %94

87:                                               ; preds = %1
  %88 = icmp ugt i64 %0, -17
  br i1 %88, label %98, label %89

89:                                               ; preds = %87
  %90 = add nuw i64 %0, 16
  %91 = tail call ptr @malloc(i64 noundef range(i64 273, 0) %90) #27
  %92 = icmp eq ptr %91, null
  br i1 %92, label %98, label %93

93:                                               ; preds = %89
  store ptr null, ptr %91, align 8, !tbaa !38
  br label %94

94:                                               ; preds = %81, %93
  %95 = phi ptr [ %91, %93 ], [ %83, %81 ]
  %96 = getelementptr inbounds nuw i8, ptr %95, i64 8
  store i64 5498700876338124098, ptr %96, align 8, !tbaa !40
  %97 = getelementptr inbounds nuw i8, ptr %95, i64 16
  br label %98

98:                                               ; preds = %94, %51, %89, %87
  %99 = phi ptr [ null, %87 ], [ null, %89 ], [ null, %51 ], [ %97, %94 ]
  ret ptr %99
}

; Function Attrs: nounwind allockind("free") uwtable
define dso_local void @bucle_pool_free(ptr allocptr noundef %0) local_unnamed_addr #18 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %64, label %3

3:                                                ; preds = %1
  %4 = getelementptr inbounds i8, ptr %0, i64 -8
  %5 = load i64, ptr %4, align 8, !tbaa !40
  %6 = icmp eq i64 %5, 5498700876338124098
  br i1 %6, label %8, label %7, !prof !41

7:                                                ; preds = %3
  tail call fastcc void @pool_foreign_block(ptr noundef nonnull @.str.18) #28
  unreachable

8:                                                ; preds = %3
  %9 = getelementptr inbounds i8, ptr %0, i64 -16
  %10 = load ptr, ptr %9, align 8, !tbaa !38
  %11 = icmp eq ptr %10, null
  br i1 %11, label %12, label %13

12:                                               ; preds = %8
  tail call void @free(ptr noundef nonnull %9)
  br label %64

13:                                               ; preds = %8
  %14 = getelementptr inbounds nuw i8, ptr %10, i64 16
  %15 = load ptr, ptr %14, align 8, !tbaa !26
  store ptr %15, ptr %9, align 8, !tbaa !36
  store ptr %9, ptr %14, align 8, !tbaa !26
  %16 = getelementptr inbounds nuw i8, ptr %10, i64 40
  %17 = load i32, ptr %16, align 8, !tbaa !35
  %18 = add i32 %17, -1
  store i32 %18, ptr %16, align 8, !tbaa !35
  %19 = getelementptr inbounds nuw i8, ptr %10, i64 44
  %20 = load i32, ptr %19, align 4, !tbaa !33
  %21 = zext i32 %20 to i64
  %22 = getelementptr inbounds nuw ptr, ptr @pool_current_page, i64 %21
  %23 = load ptr, ptr %22, align 8, !tbaa !24
  %24 = icmp eq ptr %10, %23
  %25 = icmp eq i32 %18, 0
  br i1 %24, label %26, label %30

26:                                               ; preds = %13
  br i1 %25, label %27, label %64

27:                                               ; preds = %26
  store ptr null, ptr %14, align 8, !tbaa !26
  %28 = getelementptr inbounds nuw i8, ptr %10, i64 64
  %29 = getelementptr inbounds nuw i8, ptr %10, i64 24
  store ptr %28, ptr %29, align 8, !tbaa !30
  store i32 0, ptr %16, align 8, !tbaa !35
  br label %64

30:                                               ; preds = %13
  %31 = getelementptr inbounds nuw i8, ptr %10, i64 48
  %32 = load i32, ptr %31, align 8, !tbaa !34
  %33 = icmp eq i32 %32, 0
  br i1 %25, label %34, label %55

34:                                               ; preds = %30
  br i1 %33, label %48, label %35

35:                                               ; preds = %34
  %36 = getelementptr inbounds nuw i8, ptr %10, i64 8
  %37 = load ptr, ptr %36, align 8, !tbaa !31
  %38 = icmp eq ptr %37, null
  %39 = load ptr, ptr %10, align 8, !tbaa !32
  br i1 %38, label %41, label %40

40:                                               ; preds = %35
  store ptr %39, ptr %37, align 8, !tbaa !32
  br label %43

41:                                               ; preds = %35
  %42 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %21
  store ptr %39, ptr %42, align 8, !tbaa !24
  br label %43

43:                                               ; preds = %41, %40
  %44 = icmp eq ptr %39, null
  br i1 %44, label %47, label %45

45:                                               ; preds = %43
  %46 = getelementptr inbounds nuw i8, ptr %39, i64 8
  store ptr %37, ptr %46, align 8, !tbaa !31
  br label %47

47:                                               ; preds = %43, %45
  store i32 0, ptr %31, align 8, !tbaa !34
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %10, i8 0, i64 16, i1 false)
  br label %48

48:                                               ; preds = %47, %34
  %49 = load i32, ptr @pool_empty_count, align 4, !tbaa !7
  %50 = icmp ugt i32 %49, 15
  br i1 %50, label %51, label %52

51:                                               ; preds = %48
  tail call void @free(ptr noundef nonnull %10)
  br label %64

52:                                               ; preds = %48
  %53 = load ptr, ptr @pool_empty_pages, align 8, !tbaa !24
  store ptr %53, ptr %10, align 8, !tbaa !32
  store ptr %10, ptr @pool_empty_pages, align 8, !tbaa !24
  %54 = add nuw nsw i32 %49, 1
  store i32 %54, ptr @pool_empty_count, align 4, !tbaa !7
  br label %64

55:                                               ; preds = %30
  br i1 %33, label %56, label %64

56:                                               ; preds = %55
  %57 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %21
  %58 = load ptr, ptr %57, align 8, !tbaa !24
  %59 = getelementptr inbounds nuw i8, ptr %10, i64 8
  store ptr null, ptr %59, align 8, !tbaa !31
  store ptr %58, ptr %10, align 8, !tbaa !32
  %60 = icmp eq ptr %58, null
  br i1 %60, label %63, label %61

61:                                               ; preds = %56
  %62 = getelementptr inbounds nuw i8, ptr %58, i64 8
  store ptr %10, ptr %62, align 8, !tbaa !31
  br label %63

63:                                               ; preds = %56, %61
  store ptr %10, ptr %57, align 8, !tbaa !24
  store i32 1, ptr %31, align 8, !tbaa !34
  br label %64

64:                                               ; preds = %12, %55, %63, %26, %27, %52, %51, %1
  ret void
}

; Function Attrs: cold nofree noinline noreturn nounwind optsize uwtable
define internal fastcc void @pool_foreign_block(ptr noundef %0) unnamed_addr #19 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef nonnull @.str.2.20) #25
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef %0) #25
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.32)
  tail call void @exit(i32 noundef 1) #26
  unreachable
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias ptr @bucle_pool_calloc(i64 noundef %0, i64 noundef %1) local_unnamed_addr #20 {
  %3 = icmp eq i64 %1, 0
  br i1 %3, label %7, label %4

4:                                                ; preds = %2
  %5 = tail call { i64, i1 } @llvm.umul.with.overflow.i64(i64 %1, i64 %0)
  %6 = extractvalue { i64, i1 } %5, 1
  br i1 %6, label %23, label %7

7:                                                ; preds = %4, %2
  %8 = mul i64 %1, %0
  %9 = icmp ult i64 %8, 257
  br i1 %9, label %10, label %14

10:                                               ; preds = %7
  %11 = tail call ptr @bucle_pool_malloc(i64 noundef %8)
  %12 = icmp eq ptr %11, null
  br i1 %12, label %23, label %13

13:                                               ; preds = %10
  tail call void @llvm.memset.p0.i64(ptr nonnull align 1 %11, i8 0, i64 range(i64 0, 257) %8, i1 false)
  br label %23

14:                                               ; preds = %7
  %15 = icmp ugt i64 %8, -17
  br i1 %15, label %23, label %16

16:                                               ; preds = %14
  %17 = add nuw i64 %8, 16
  %18 = tail call ptr @calloc(i64 noundef 1, i64 noundef range(i64 273, 0) %17) #29
  %19 = icmp eq ptr %18, null
  br i1 %19, label %23, label %20

20:                                               ; preds = %16
  %21 = getelementptr inbounds nuw i8, ptr %18, i64 8
  store i64 5498700876338124098, ptr %21, align 8, !tbaa !40
  %22 = getelementptr inbounds nuw i8, ptr %18, i64 16
  br label %23

23:                                               ; preds = %13, %10, %14, %16, %20, %4
  %24 = phi ptr [ null, %4 ], [ null, %14 ], [ null, %10 ], [ %11, %13 ], [ %22, %20 ], [ null, %16 ]
  ret ptr %24
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare { i64, i1 } @llvm.umul.with.overflow.i64(i64, i64) #11

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @calloc(i64 noundef, i64 noundef) local_unnamed_addr #21

; Function Attrs: nounwind allockind("realloc") allocsize(1) uwtable
define dso_local noalias ptr @bucle_pool_realloc(ptr allocptr noundef %0, i64 noundef %1) local_unnamed_addr #22 {
  %3 = icmp eq ptr %0, null
  br i1 %3, label %4, label %6

4:                                                ; preds = %2
  %5 = tail call ptr @bucle_pool_malloc(i64 noundef %1)
  br label %36

6:                                                ; preds = %2
  %7 = getelementptr inbounds i8, ptr %0, i64 -8
  %8 = load i64, ptr %7, align 8, !tbaa !40
  %9 = icmp eq i64 %8, 5498700876338124098
  br i1 %9, label %11, label %10, !prof !41

10:                                               ; preds = %6
  tail call fastcc void @pool_foreign_block(ptr noundef nonnull @.str.1.19) #28
  unreachable

11:                                               ; preds = %6
  %12 = getelementptr inbounds i8, ptr %0, i64 -16
  %13 = icmp eq i64 %1, 0
  br i1 %13, label %14, label %15

14:                                               ; preds = %11
  tail call void @bucle_pool_free(ptr noundef nonnull %0)
  br label %36

15:                                               ; preds = %11
  %16 = load ptr, ptr %12, align 8, !tbaa !38
  %17 = icmp eq ptr %16, null
  br i1 %17, label %18, label %26

18:                                               ; preds = %15
  %19 = icmp ugt i64 %1, -17
  br i1 %19, label %36, label %20

20:                                               ; preds = %18
  %21 = add nuw i64 %1, 16
  %22 = tail call ptr @realloc(ptr noundef nonnull %12, i64 noundef range(i64 17, 0) %21) #30
  %23 = icmp eq ptr %22, null
  %24 = getelementptr inbounds nuw i8, ptr %22, i64 16
  %25 = select i1 %23, ptr null, ptr %24
  br label %36

26:                                               ; preds = %15
  %27 = getelementptr inbounds nuw i8, ptr %16, i64 44
  %28 = load i32, ptr %27, align 4, !tbaa !33
  %29 = zext i32 %28 to i64
  %30 = shl nuw nsw i64 %29, 4
  %31 = icmp ugt i64 %1, %30
  br i1 %31, label %32, label %36

32:                                               ; preds = %26
  %33 = tail call ptr @bucle_pool_malloc(i64 noundef %1)
  %34 = icmp eq ptr %33, null
  br i1 %34, label %36, label %35

35:                                               ; preds = %32
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %33, ptr nonnull align 1 %0, i64 range(i64 0, 68719476721) %30, i1 false)
  tail call void @bucle_pool_free(ptr noundef nonnull %0)
  br label %36

36:                                               ; preds = %14, %26, %32, %35, %18, %20, %4
  %37 = phi ptr [ %5, %4 ], [ null, %14 ], [ null, %18 ], [ %25, %20 ], [ %0, %26 ], [ %33, %35 ], [ null, %32 ]
  ret ptr %37
}

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #23

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #23

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #24

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #24

attributes #0 = { uwtable }
attributes #1 = { nofree nounwind uwtable }
attributes #2 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #3 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable }
attributes #4 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #5 = { mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #6 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #7 = { nofree nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #8 = { mustprogress nofree nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #9 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #10 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #11 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #12 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #13 = { mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #14 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #15 = { cold nofree noreturn nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #16 = { nofree noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #17 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(readwrite, target_mem0: none, target_mem1: none) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #18 = { nounwind allockind("free") uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #19 = { cold nofree noinline noreturn nounwind optsize uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #20 = { mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(readwrite, target_mem0: none, target_mem1: none) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #21 = { mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #22 = { nounwind allockind("realloc") allocsize(1) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #23 = { nofree nounwind }
attributes #24 = { nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #25 = { nounwind }
attributes #26 = { cold noreturn nounwind }
attributes #27 = { allocsize(0) }
attributes #28 = { cold noreturn }
attributes #29 = { allocsize(0,1) }
attributes #30 = { allocsize(1) }

!llvm.dbg.cu = !{!0, !2, !4}
!llvm.ident = !{!6}
!llvm.errno.tbaa = !{!7}
!llvm.module.flags = !{!11, !12, !13, !14, !15}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "languages/pascalli/runtime\\pascalli_string_rt.c", directory: ".")
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "src/compiler/backend/runtime/fragments\\bucle_oom_rt.c", directory: ".")
!4 = distinct !DICompileUnit(language: DW_LANG_C11, file: !5, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!5 = !DIFile(filename: "src/compiler/backend/runtime/fragments\\bucle_pool_rt.c", directory: ".")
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
!24 = !{!25, !25, i64 0}
!25 = !{!"p1 _ZTS8PoolPage", !20, i64 0}
!26 = !{!27, !28, i64 16}
!27 = !{!"PoolPage", !25, i64 0, !25, i64 8, !28, i64 16, !19, i64 24, !19, i64 32, !8, i64 40, !8, i64 44, !8, i64 48}
!28 = !{!"p1 _ZTS8PoolFree", !20, i64 0}
!29 = !{!27, !19, i64 32}
!30 = !{!27, !19, i64 24}
!31 = !{!27, !25, i64 8}
!32 = !{!27, !25, i64 0}
!33 = !{!27, !8, i64 44}
!34 = !{!27, !8, i64 48}
!35 = !{!27, !8, i64 40}
!36 = !{!37, !28, i64 0}
!37 = !{!"PoolFree", !28, i64 0}
!38 = !{!39, !25, i64 0}
!39 = !{!"PoolHeader", !25, i64 0, !18, i64 8}
!40 = !{!39, !18, i64 8}
!41 = !{!"branch_weights", !"expected", i32 2000, i32 1}
