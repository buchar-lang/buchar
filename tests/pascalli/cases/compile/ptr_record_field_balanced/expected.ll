; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@__bucle.src.1.p = local_unnamed_addr global ptr null
@__bucle.src.1.q = local_unnamed_addr global ptr null
@__bucle.src.1.r = local_unnamed_addr global { ptr, i64, { i64, ptr }, [2 x ptr] } zeroinitializer
@__bucle.src.1.s = local_unnamed_addr global ptr null
@.str.lit.8 = private unnamed_addr constant [4 x i8] c"new\00", align 1
@.str.lit.11 = private unnamed_addr constant [6 x i8] c"alpha\00", align 1
@.str.lit.28 = private unnamed_addr constant [6 x i8] c"inner\00", align 1
@.str.lit.192 = private unnamed_addr constant [8 x i8] c"changed\00", align 1
@kPascalStringTypeId = internal unnamed_addr global i32 0, align 4
@kPascalStringDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str, i64 24, ptr @pascal_string_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str = private unnamed_addr constant [7 x i8] c"string\00", align 1
@kPascalEmptyStringData = internal global [1 x i8] zeroinitializer, align 1
@.str.9 = private unnamed_addr constant [34 x i8] c"runtime error: out of memory in '\00", align 1
@.str.3 = private unnamed_addr constant [15 x i8] c"' cannot hold \00", align 1
@.fmt.i64 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat
@.bucle_arc_site = private unnamed_addr constant [18 x i8] c"ARC type registry\00", align 1
@pool_current_page = internal unnamed_addr global [17 x ptr] zeroinitializer, align 16
@.str.16 = private unnamed_addr constant [5 x i8] c"free\00", align 1
@pool_empty_count = internal unnamed_addr global i32 0, align 4
@pool_empty_pages = internal unnamed_addr global ptr null, align 8
@.str.1.17 = private unnamed_addr constant [8 x i8] c"realloc\00", align 1
@pool_partial_pages = internal unnamed_addr global [17 x ptr] zeroinitializer, align 16
@.str.2.18 = private unnamed_addr constant [17 x i8] c"runtime error: '\00", align 1
@.str.4.20 = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@str = private unnamed_addr constant [2 x i8] c"'\00", align 1
@str.29 = private unnamed_addr constant [10 x i8] c" elements\00", align 1
@str.30 = private unnamed_addr constant [52 x i8] c"' of a block the program allocator did not allocate\00", align 1

; Function Attrs: uwtable
define noundef i32 @main() local_unnamed_addr #0 {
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
  %6 = tail call dereferenceable_or_null(48) ptr @bucle_pool_malloc(i64 48)
  %7 = icmp eq ptr %6, null
  br i1 %7, label %oom.err0, label %oom.ok1

oom.err0:                                         ; preds = %pascal_strings_init.exit
  tail call void @bucle_rt_out_of_memory(ptr nonnull @.str.lit.8)
  unreachable

oom.ok1:                                          ; preds = %pascal_strings_init.exit
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(48) %6, i8 0, i64 48, i1 false)
  store ptr %6, ptr @__bucle.src.1.p, align 8
  %8 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 5)
  %9 = getelementptr inbounds nuw i8, ptr %8, i64 16
  %10 = load ptr, ptr %9, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(5) %10, ptr noundef nonnull align 1 dereferenceable(5) @.str.lit.11, i64 5, i1 false)
  %11 = load ptr, ptr %9, align 8, !tbaa !16
  %12 = getelementptr inbounds nuw i8, ptr %11, i64 5
  store i8 0, ptr %12, align 1, !tbaa !21
  store i64 5, ptr %8, align 8, !tbaa !22
  %13 = load ptr, ptr @__bucle.src.1.p, align 8
  %hdr.i = getelementptr i8, ptr %8, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 8
  %14 = add i64 %rc.i, 1
  store i64 %14, ptr %hdr.i, align 8
  %15 = load ptr, ptr %13, align 8
  %16 = icmp eq ptr %15, null
  br i1 %16, label %bucle_arc_release.exit, label %do_release.i

do_release.i:                                     ; preds = %oom.ok1
  %hdr.i2 = getelementptr i8, ptr %15, i64 -16
  %rc.i3 = load i64, ptr %hdr.i2, align 4
  %rc1.i = add i64 %rc.i3, -1
  store i64 %rc1.i, ptr %hdr.i2, align 4
  %17 = icmp eq i64 %rc1.i, 0
  br i1 %17, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %do_release.i
  %tidp.i = getelementptr i8, ptr %15, i64 -8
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
  tail call void %dtor.i(ptr nonnull %15)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @bucle_pool_free(ptr %hdr.i2)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %oom.ok1, %do_release.i, %skip_dtor.i
  store ptr %8, ptr %13, align 8
  %rc.i6 = load i64, ptr %hdr.i, align 4
  %rc1.i7 = add i64 %rc.i6, -1
  store i64 %rc1.i7, ptr %hdr.i, align 4
  %22 = icmp eq i64 %rc1.i7, 0
  br i1 %22, label %do_free.i8, label %bucle_arc_release.exit20

do_free.i8:                                       ; preds = %bucle_arc_release.exit
  %tidp.i9 = getelementptr i8, ptr %8, i64 -8
  %tid.i10 = load i32, ptr %tidp.i9, align 4
  %23 = add i32 %tid.i10, -1
  %24 = icmp ult i32 %23, 63
  br i1 %24, label %lookup_desc.i12, label %skip_dtor.i11

lookup_desc.i12:                                  ; preds = %do_free.i8
  %idx.i13 = zext nneg i32 %tid.i10 to i64
  %slot.i14 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i13
  %desc.i15 = load ptr, ptr %slot.i14, align 8
  %25 = icmp eq ptr %desc.i15, null
  br i1 %25, label %skip_dtor.i11, label %read_dtor.i16

read_dtor.i16:                                    ; preds = %lookup_desc.i12
  %dtorp.i17 = getelementptr inbounds nuw i8, ptr %desc.i15, i64 16
  %dtor.i18 = load ptr, ptr %dtorp.i17, align 8
  %26 = icmp eq ptr %dtor.i18, null
  br i1 %26, label %skip_dtor.i11, label %call_dtor.i19

call_dtor.i19:                                    ; preds = %read_dtor.i16
  tail call void %dtor.i18(ptr nonnull %8)
  br label %skip_dtor.i11

skip_dtor.i11:                                    ; preds = %call_dtor.i19, %read_dtor.i16, %lookup_desc.i12, %do_free.i8
  tail call void @bucle_pool_free(ptr %hdr.i)
  br label %bucle_arc_release.exit20

bucle_arc_release.exit20:                         ; preds = %bucle_arc_release.exit, %skip_dtor.i11
  %27 = load ptr, ptr @__bucle.src.1.p, align 8
  %28 = getelementptr inbounds nuw i8, ptr %27, i64 8
  store i64 3, ptr %28, align 4
  %29 = getelementptr inbounds nuw i8, ptr %27, i64 16
  store i64 10, ptr %29, align 4
  %30 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 5)
  %31 = getelementptr inbounds nuw i8, ptr %30, i64 16
  %32 = load ptr, ptr %31, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(5) %32, ptr noundef nonnull align 1 dereferenceable(5) @.str.lit.28, i64 5, i1 false)
  %33 = load ptr, ptr %31, align 8, !tbaa !16
  %34 = getelementptr inbounds nuw i8, ptr %33, i64 5
  store i8 0, ptr %34, align 1, !tbaa !21
  store i64 5, ptr %30, align 8, !tbaa !22
  %35 = load ptr, ptr @__bucle.src.1.p, align 8
  %36 = getelementptr inbounds nuw i8, ptr %35, i64 24
  %hdr.i21 = getelementptr i8, ptr %30, i64 -16
  %rc.i22 = load i64, ptr %hdr.i21, align 8
  %37 = add i64 %rc.i22, 1
  store i64 %37, ptr %hdr.i21, align 8
  %38 = load ptr, ptr %36, align 8
  %39 = icmp eq ptr %38, null
  br i1 %39, label %bucle_arc_release.exit39, label %do_release.i23

do_release.i23:                                   ; preds = %bucle_arc_release.exit20
  %hdr.i24 = getelementptr i8, ptr %38, i64 -16
  %rc.i25 = load i64, ptr %hdr.i24, align 4
  %rc1.i26 = add i64 %rc.i25, -1
  store i64 %rc1.i26, ptr %hdr.i24, align 4
  %40 = icmp eq i64 %rc1.i26, 0
  br i1 %40, label %do_free.i27, label %bucle_arc_release.exit39

do_free.i27:                                      ; preds = %do_release.i23
  %tidp.i28 = getelementptr i8, ptr %38, i64 -8
  %tid.i29 = load i32, ptr %tidp.i28, align 4
  %41 = add i32 %tid.i29, -1
  %42 = icmp ult i32 %41, 63
  br i1 %42, label %lookup_desc.i31, label %skip_dtor.i30

lookup_desc.i31:                                  ; preds = %do_free.i27
  %idx.i32 = zext nneg i32 %tid.i29 to i64
  %slot.i33 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i32
  %desc.i34 = load ptr, ptr %slot.i33, align 8
  %43 = icmp eq ptr %desc.i34, null
  br i1 %43, label %skip_dtor.i30, label %read_dtor.i35

read_dtor.i35:                                    ; preds = %lookup_desc.i31
  %dtorp.i36 = getelementptr inbounds nuw i8, ptr %desc.i34, i64 16
  %dtor.i37 = load ptr, ptr %dtorp.i36, align 8
  %44 = icmp eq ptr %dtor.i37, null
  br i1 %44, label %skip_dtor.i30, label %call_dtor.i38

call_dtor.i38:                                    ; preds = %read_dtor.i35
  tail call void %dtor.i37(ptr nonnull %38)
  br label %skip_dtor.i30

skip_dtor.i30:                                    ; preds = %call_dtor.i38, %read_dtor.i35, %lookup_desc.i31, %do_free.i27
  tail call void @bucle_pool_free(ptr %hdr.i24)
  br label %bucle_arc_release.exit39

bucle_arc_release.exit39:                         ; preds = %bucle_arc_release.exit20, %do_release.i23, %skip_dtor.i30
  store ptr %30, ptr %36, align 8
  %rc.i42 = load i64, ptr %hdr.i21, align 4
  %rc1.i43 = add i64 %rc.i42, -1
  store i64 %rc1.i43, ptr %hdr.i21, align 4
  %45 = icmp eq i64 %rc1.i43, 0
  br i1 %45, label %do_free.i44, label %bucle_arc_release.exit56

do_free.i44:                                      ; preds = %bucle_arc_release.exit39
  %tidp.i45 = getelementptr i8, ptr %30, i64 -8
  %tid.i46 = load i32, ptr %tidp.i45, align 4
  %46 = add i32 %tid.i46, -1
  %47 = icmp ult i32 %46, 63
  br i1 %47, label %lookup_desc.i48, label %skip_dtor.i47

lookup_desc.i48:                                  ; preds = %do_free.i44
  %idx.i49 = zext nneg i32 %tid.i46 to i64
  %slot.i50 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i49
  %desc.i51 = load ptr, ptr %slot.i50, align 8
  %48 = icmp eq ptr %desc.i51, null
  br i1 %48, label %skip_dtor.i47, label %read_dtor.i52

read_dtor.i52:                                    ; preds = %lookup_desc.i48
  %dtorp.i53 = getelementptr inbounds nuw i8, ptr %desc.i51, i64 16
  %dtor.i54 = load ptr, ptr %dtorp.i53, align 8
  %49 = icmp eq ptr %dtor.i54, null
  br i1 %49, label %skip_dtor.i47, label %call_dtor.i55

call_dtor.i55:                                    ; preds = %read_dtor.i52
  tail call void %dtor.i54(ptr nonnull %30)
  br label %skip_dtor.i47

skip_dtor.i47:                                    ; preds = %call_dtor.i55, %read_dtor.i52, %lookup_desc.i48, %do_free.i44
  tail call void @bucle_pool_free(ptr %hdr.i21)
  br label %bucle_arc_release.exit56

bucle_arc_release.exit56:                         ; preds = %bucle_arc_release.exit39, %skip_dtor.i47
  %50 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 2)
  %51 = getelementptr inbounds nuw i8, ptr %50, i64 16
  %52 = load ptr, ptr %51, align 8, !tbaa !16
  store i16 12654, ptr %52, align 1
  %53 = load ptr, ptr %51, align 8, !tbaa !16
  %54 = getelementptr inbounds nuw i8, ptr %53, i64 2
  store i8 0, ptr %54, align 1, !tbaa !21
  store i64 2, ptr %50, align 8, !tbaa !22
  %55 = load ptr, ptr @__bucle.src.1.p, align 8
  %56 = getelementptr inbounds nuw i8, ptr %55, i64 32
  %hdr.i57 = getelementptr i8, ptr %50, i64 -16
  %rc.i58 = load i64, ptr %hdr.i57, align 8
  %57 = add i64 %rc.i58, 1
  store i64 %57, ptr %hdr.i57, align 8
  %58 = load ptr, ptr %56, align 8
  %59 = icmp eq ptr %58, null
  br i1 %59, label %bucle_arc_release.exit75, label %do_release.i59

do_release.i59:                                   ; preds = %bucle_arc_release.exit56
  %hdr.i60 = getelementptr i8, ptr %58, i64 -16
  %rc.i61 = load i64, ptr %hdr.i60, align 4
  %rc1.i62 = add i64 %rc.i61, -1
  store i64 %rc1.i62, ptr %hdr.i60, align 4
  %60 = icmp eq i64 %rc1.i62, 0
  br i1 %60, label %do_free.i63, label %bucle_arc_release.exit75

do_free.i63:                                      ; preds = %do_release.i59
  %tidp.i64 = getelementptr i8, ptr %58, i64 -8
  %tid.i65 = load i32, ptr %tidp.i64, align 4
  %61 = add i32 %tid.i65, -1
  %62 = icmp ult i32 %61, 63
  br i1 %62, label %lookup_desc.i67, label %skip_dtor.i66

lookup_desc.i67:                                  ; preds = %do_free.i63
  %idx.i68 = zext nneg i32 %tid.i65 to i64
  %slot.i69 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i68
  %desc.i70 = load ptr, ptr %slot.i69, align 8
  %63 = icmp eq ptr %desc.i70, null
  br i1 %63, label %skip_dtor.i66, label %read_dtor.i71

read_dtor.i71:                                    ; preds = %lookup_desc.i67
  %dtorp.i72 = getelementptr inbounds nuw i8, ptr %desc.i70, i64 16
  %dtor.i73 = load ptr, ptr %dtorp.i72, align 8
  %64 = icmp eq ptr %dtor.i73, null
  br i1 %64, label %skip_dtor.i66, label %call_dtor.i74

call_dtor.i74:                                    ; preds = %read_dtor.i71
  tail call void %dtor.i73(ptr nonnull %58)
  br label %skip_dtor.i66

skip_dtor.i66:                                    ; preds = %call_dtor.i74, %read_dtor.i71, %lookup_desc.i67, %do_free.i63
  tail call void @bucle_pool_free(ptr %hdr.i60)
  br label %bucle_arc_release.exit75

bucle_arc_release.exit75:                         ; preds = %bucle_arc_release.exit56, %do_release.i59, %skip_dtor.i66
  store ptr %50, ptr %56, align 8
  %rc.i78 = load i64, ptr %hdr.i57, align 4
  %rc1.i79 = add i64 %rc.i78, -1
  store i64 %rc1.i79, ptr %hdr.i57, align 4
  %65 = icmp eq i64 %rc1.i79, 0
  br i1 %65, label %do_free.i80, label %bucle_arc_release.exit92

do_free.i80:                                      ; preds = %bucle_arc_release.exit75
  %tidp.i81 = getelementptr i8, ptr %50, i64 -8
  %tid.i82 = load i32, ptr %tidp.i81, align 4
  %66 = add i32 %tid.i82, -1
  %67 = icmp ult i32 %66, 63
  br i1 %67, label %lookup_desc.i84, label %skip_dtor.i83

lookup_desc.i84:                                  ; preds = %do_free.i80
  %idx.i85 = zext nneg i32 %tid.i82 to i64
  %slot.i86 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i85
  %desc.i87 = load ptr, ptr %slot.i86, align 8
  %68 = icmp eq ptr %desc.i87, null
  br i1 %68, label %skip_dtor.i83, label %read_dtor.i88

read_dtor.i88:                                    ; preds = %lookup_desc.i84
  %dtorp.i89 = getelementptr inbounds nuw i8, ptr %desc.i87, i64 16
  %dtor.i90 = load ptr, ptr %dtorp.i89, align 8
  %69 = icmp eq ptr %dtor.i90, null
  br i1 %69, label %skip_dtor.i83, label %call_dtor.i91

call_dtor.i91:                                    ; preds = %read_dtor.i88
  tail call void %dtor.i90(ptr nonnull %50)
  br label %skip_dtor.i83

skip_dtor.i83:                                    ; preds = %call_dtor.i91, %read_dtor.i88, %lookup_desc.i84, %do_free.i80
  tail call void @bucle_pool_free(ptr %hdr.i57)
  br label %bucle_arc_release.exit92

bucle_arc_release.exit92:                         ; preds = %bucle_arc_release.exit75, %skip_dtor.i83
  %70 = load ptr, ptr @__bucle.src.1.p, align 8
  %71 = load ptr, ptr %70, align 8
  %72 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %73 = getelementptr inbounds nuw i8, ptr %72, i64 16
  %74 = load ptr, ptr %73, align 8, !tbaa !16
  store i8 45, ptr %74, align 1
  %75 = load ptr, ptr %73, align 8, !tbaa !16
  %76 = getelementptr inbounds nuw i8, ptr %75, i64 1
  store i8 0, ptr %76, align 1, !tbaa !21
  store i64 1, ptr %72, align 8, !tbaa !22
  %77 = icmp eq ptr %71, null
  br i1 %77, label %.thread, label %79

.thread:                                          ; preds = %bucle_arc_release.exit92
  %78 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  br label %pascal_string_concat.exit

79:                                               ; preds = %bucle_arc_release.exit92
  %80 = load i64, ptr %71, align 8, !tbaa !22
  %81 = add i64 %80, 1
  %82 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %81)
  %83 = getelementptr inbounds nuw i8, ptr %71, i64 16
  %84 = load ptr, ptr %83, align 8, !tbaa !16
  br label %pascal_string_concat.exit

pascal_string_concat.exit:                        ; preds = %.thread, %79
  %85 = phi ptr [ %82, %79 ], [ %78, %.thread ]
  %86 = phi i64 [ %81, %79 ], [ 1, %.thread ]
  %87 = phi i64 [ %80, %79 ], [ 0, %.thread ]
  %88 = phi ptr [ %84, %79 ], [ @kPascalEmptyStringData, %.thread ]
  %89 = getelementptr inbounds nuw i8, ptr %85, i64 16
  %90 = load ptr, ptr %89, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %90, ptr align 1 %88, i64 %87, i1 false)
  %91 = load ptr, ptr %89, align 8, !tbaa !16
  %92 = load ptr, ptr %73, align 8, !tbaa !16
  %93 = getelementptr inbounds i8, ptr %91, i64 %87
  %94 = load i8, ptr %92, align 1
  store i8 %94, ptr %93, align 1
  %95 = load ptr, ptr %89, align 8, !tbaa !16
  %96 = getelementptr inbounds i8, ptr %95, i64 %86
  store i8 0, ptr %96, align 1, !tbaa !21
  store i64 %86, ptr %85, align 8, !tbaa !22
  %97 = load ptr, ptr @__bucle.src.1.p, align 8
  %98 = getelementptr inbounds nuw i8, ptr %97, i64 32
  %99 = load ptr, ptr %98, align 8
  %100 = icmp eq ptr %99, null
  br i1 %100, label %103, label %101

101:                                              ; preds = %pascal_string_concat.exit
  %102 = load i64, ptr %99, align 8, !tbaa !22
  br label %103

103:                                              ; preds = %101, %pascal_string_concat.exit
  %104 = phi i64 [ %102, %101 ], [ 0, %pascal_string_concat.exit ]
  %105 = add i64 %104, %86
  %106 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %105)
  %107 = getelementptr inbounds nuw i8, ptr %106, i64 16
  %108 = load ptr, ptr %107, align 8, !tbaa !16
  %109 = load ptr, ptr %89, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %108, ptr align 1 %109, i64 %86, i1 false)
  %110 = load ptr, ptr %107, align 8, !tbaa !16
  br i1 %100, label %pascal_string_concat.exit93, label %111

111:                                              ; preds = %103
  %112 = getelementptr inbounds nuw i8, ptr %99, i64 16
  %113 = load ptr, ptr %112, align 8, !tbaa !16
  br label %pascal_string_concat.exit93

pascal_string_concat.exit93:                      ; preds = %103, %111
  %114 = phi ptr [ %113, %111 ], [ @kPascalEmptyStringData, %103 ]
  %115 = getelementptr inbounds i8, ptr %110, i64 %86
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %115, ptr align 1 %114, i64 %104, i1 false)
  %116 = load ptr, ptr %107, align 8, !tbaa !16
  %117 = getelementptr inbounds i8, ptr %116, i64 %105
  store i8 0, ptr %117, align 1, !tbaa !21
  store i64 %105, ptr %106, align 8, !tbaa !22
  %118 = load ptr, ptr @__bucle.src.1.p, align 8
  %119 = getelementptr inbounds nuw i8, ptr %118, i64 40
  %hdr.i94 = getelementptr i8, ptr %106, i64 -16
  %rc.i95 = load i64, ptr %hdr.i94, align 8
  %120 = add i64 %rc.i95, 1
  store i64 %120, ptr %hdr.i94, align 8
  %121 = load ptr, ptr %119, align 8
  %122 = icmp eq ptr %121, null
  br i1 %122, label %bucle_arc_release.exit112, label %do_release.i96

do_release.i96:                                   ; preds = %pascal_string_concat.exit93
  %hdr.i97 = getelementptr i8, ptr %121, i64 -16
  %rc.i98 = load i64, ptr %hdr.i97, align 4
  %rc1.i99 = add i64 %rc.i98, -1
  store i64 %rc1.i99, ptr %hdr.i97, align 4
  %123 = icmp eq i64 %rc1.i99, 0
  br i1 %123, label %do_free.i100, label %bucle_arc_release.exit112

do_free.i100:                                     ; preds = %do_release.i96
  %tidp.i101 = getelementptr i8, ptr %121, i64 -8
  %tid.i102 = load i32, ptr %tidp.i101, align 4
  %124 = add i32 %tid.i102, -1
  %125 = icmp ult i32 %124, 63
  br i1 %125, label %lookup_desc.i104, label %skip_dtor.i103

lookup_desc.i104:                                 ; preds = %do_free.i100
  %idx.i105 = zext nneg i32 %tid.i102 to i64
  %slot.i106 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i105
  %desc.i107 = load ptr, ptr %slot.i106, align 8
  %126 = icmp eq ptr %desc.i107, null
  br i1 %126, label %skip_dtor.i103, label %read_dtor.i108

read_dtor.i108:                                   ; preds = %lookup_desc.i104
  %dtorp.i109 = getelementptr inbounds nuw i8, ptr %desc.i107, i64 16
  %dtor.i110 = load ptr, ptr %dtorp.i109, align 8
  %127 = icmp eq ptr %dtor.i110, null
  br i1 %127, label %skip_dtor.i103, label %call_dtor.i111

call_dtor.i111:                                   ; preds = %read_dtor.i108
  tail call void %dtor.i110(ptr nonnull %121)
  br label %skip_dtor.i103

skip_dtor.i103:                                   ; preds = %call_dtor.i111, %read_dtor.i108, %lookup_desc.i104, %do_free.i100
  tail call void @bucle_pool_free(ptr %hdr.i97)
  br label %bucle_arc_release.exit112

bucle_arc_release.exit112:                        ; preds = %pascal_string_concat.exit93, %do_release.i96, %skip_dtor.i103
  store ptr %106, ptr %119, align 8
  %rc.i115 = load i64, ptr %hdr.i94, align 4
  %rc1.i116 = add i64 %rc.i115, -1
  store i64 %rc1.i116, ptr %hdr.i94, align 4
  %128 = icmp eq i64 %rc1.i116, 0
  br i1 %128, label %do_free.i117, label %bucle_arc_release.exit129

do_free.i117:                                     ; preds = %bucle_arc_release.exit112
  %tidp.i118 = getelementptr i8, ptr %106, i64 -8
  %tid.i119 = load i32, ptr %tidp.i118, align 4
  %129 = add i32 %tid.i119, -1
  %130 = icmp ult i32 %129, 63
  br i1 %130, label %lookup_desc.i121, label %skip_dtor.i120

lookup_desc.i121:                                 ; preds = %do_free.i117
  %idx.i122 = zext nneg i32 %tid.i119 to i64
  %slot.i123 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i122
  %desc.i124 = load ptr, ptr %slot.i123, align 8
  %131 = icmp eq ptr %desc.i124, null
  br i1 %131, label %skip_dtor.i120, label %read_dtor.i125

read_dtor.i125:                                   ; preds = %lookup_desc.i121
  %dtorp.i126 = getelementptr inbounds nuw i8, ptr %desc.i124, i64 16
  %dtor.i127 = load ptr, ptr %dtorp.i126, align 8
  %132 = icmp eq ptr %dtor.i127, null
  br i1 %132, label %skip_dtor.i120, label %call_dtor.i128

call_dtor.i128:                                   ; preds = %read_dtor.i125
  tail call void %dtor.i127(ptr nonnull %106)
  br label %skip_dtor.i120

skip_dtor.i120:                                   ; preds = %call_dtor.i128, %read_dtor.i125, %lookup_desc.i121, %do_free.i117
  tail call void @bucle_pool_free(ptr %hdr.i94)
  br label %bucle_arc_release.exit129

bucle_arc_release.exit129:                        ; preds = %bucle_arc_release.exit112, %skip_dtor.i120
  %hdr.i131 = getelementptr i8, ptr %85, i64 -16
  %rc.i132 = load i64, ptr %hdr.i131, align 4
  %rc1.i133 = add i64 %rc.i132, -1
  store i64 %rc1.i133, ptr %hdr.i131, align 4
  %133 = icmp eq i64 %rc1.i133, 0
  br i1 %133, label %do_free.i134, label %bucle_arc_release.exit146

do_free.i134:                                     ; preds = %bucle_arc_release.exit129
  %tidp.i135 = getelementptr i8, ptr %85, i64 -8
  %tid.i136 = load i32, ptr %tidp.i135, align 4
  %134 = add i32 %tid.i136, -1
  %135 = icmp ult i32 %134, 63
  br i1 %135, label %lookup_desc.i138, label %skip_dtor.i137

lookup_desc.i138:                                 ; preds = %do_free.i134
  %idx.i139 = zext nneg i32 %tid.i136 to i64
  %slot.i140 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i139
  %desc.i141 = load ptr, ptr %slot.i140, align 8
  %136 = icmp eq ptr %desc.i141, null
  br i1 %136, label %skip_dtor.i137, label %read_dtor.i142

read_dtor.i142:                                   ; preds = %lookup_desc.i138
  %dtorp.i143 = getelementptr inbounds nuw i8, ptr %desc.i141, i64 16
  %dtor.i144 = load ptr, ptr %dtorp.i143, align 8
  %137 = icmp eq ptr %dtor.i144, null
  br i1 %137, label %skip_dtor.i137, label %call_dtor.i145

call_dtor.i145:                                   ; preds = %read_dtor.i142
  tail call void %dtor.i144(ptr nonnull %85)
  br label %skip_dtor.i137

skip_dtor.i137:                                   ; preds = %call_dtor.i145, %read_dtor.i142, %lookup_desc.i138, %do_free.i134
  tail call void @bucle_pool_free(ptr %hdr.i131)
  br label %bucle_arc_release.exit146

bucle_arc_release.exit146:                        ; preds = %bucle_arc_release.exit129, %skip_dtor.i137
  %hdr.i148 = getelementptr i8, ptr %72, i64 -16
  %rc.i149 = load i64, ptr %hdr.i148, align 4
  %rc1.i150 = add i64 %rc.i149, -1
  store i64 %rc1.i150, ptr %hdr.i148, align 4
  %138 = icmp eq i64 %rc1.i150, 0
  br i1 %138, label %do_free.i151, label %bucle_arc_release.exit163

do_free.i151:                                     ; preds = %bucle_arc_release.exit146
  %tidp.i152 = getelementptr i8, ptr %72, i64 -8
  %tid.i153 = load i32, ptr %tidp.i152, align 4
  %139 = add i32 %tid.i153, -1
  %140 = icmp ult i32 %139, 63
  br i1 %140, label %lookup_desc.i155, label %skip_dtor.i154

lookup_desc.i155:                                 ; preds = %do_free.i151
  %idx.i156 = zext nneg i32 %tid.i153 to i64
  %slot.i157 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i156
  %desc.i158 = load ptr, ptr %slot.i157, align 8
  %141 = icmp eq ptr %desc.i158, null
  br i1 %141, label %skip_dtor.i154, label %read_dtor.i159

read_dtor.i159:                                   ; preds = %lookup_desc.i155
  %dtorp.i160 = getelementptr inbounds nuw i8, ptr %desc.i158, i64 16
  %dtor.i161 = load ptr, ptr %dtorp.i160, align 8
  %142 = icmp eq ptr %dtor.i161, null
  br i1 %142, label %skip_dtor.i154, label %call_dtor.i162

call_dtor.i162:                                   ; preds = %read_dtor.i159
  tail call void %dtor.i161(ptr nonnull %72)
  br label %skip_dtor.i154

skip_dtor.i154:                                   ; preds = %call_dtor.i162, %read_dtor.i159, %lookup_desc.i155, %do_free.i151
  tail call void @bucle_pool_free(ptr %hdr.i148)
  br label %bucle_arc_release.exit163

bucle_arc_release.exit163:                        ; preds = %bucle_arc_release.exit146, %skip_dtor.i154
  %143 = load ptr, ptr @__bucle.src.1.p, align 8
  %144 = load ptr, ptr %143, align 8
  %145 = icmp eq ptr %144, null
  br i1 %145, label %write_cstr.exit, label %146

146:                                              ; preds = %bucle_arc_release.exit163
  %147 = getelementptr inbounds nuw i8, ptr %144, i64 16
  %148 = load ptr, ptr %147, align 8, !tbaa !16
  br label %write_cstr.exit

write_cstr.exit:                                  ; preds = %bucle_arc_release.exit163, %146
  %149 = phi ptr [ %148, %146 ], [ @kPascalEmptyStringData, %bucle_arc_release.exit163 ]
  %150 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.20, ptr noundef %149) #23
  %151 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %152 = getelementptr inbounds nuw i8, ptr %151, i64 16
  %153 = load ptr, ptr %152, align 8, !tbaa !16
  store i8 32, ptr %153, align 1
  %154 = load ptr, ptr %152, align 8, !tbaa !16
  %155 = getelementptr inbounds nuw i8, ptr %154, i64 1
  store i8 0, ptr %155, align 1, !tbaa !21
  store i64 1, ptr %151, align 8, !tbaa !22
  %156 = load ptr, ptr %152, align 8, !tbaa !16
  %157 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.20, ptr noundef %156) #23
  %158 = load ptr, ptr @__bucle.src.1.p, align 8
  %159 = getelementptr inbounds nuw i8, ptr %158, i64 8
  %160 = load i64, ptr %159, align 4
  %161 = add i64 %160, 1
  %162 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %161)
  %putchar.i = tail call i32 @putchar(i32 10)
  %hdr.i165 = getelementptr i8, ptr %151, i64 -16
  %rc.i166 = load i64, ptr %hdr.i165, align 8
  %rc1.i167 = add i64 %rc.i166, -1
  store i64 %rc1.i167, ptr %hdr.i165, align 8
  %163 = icmp eq i64 %rc1.i167, 0
  br i1 %163, label %do_free.i168, label %bucle_arc_release.exit180

do_free.i168:                                     ; preds = %write_cstr.exit
  %tidp.i169 = getelementptr i8, ptr %151, i64 -8
  %tid.i170 = load i32, ptr %tidp.i169, align 4
  %164 = add i32 %tid.i170, -1
  %165 = icmp ult i32 %164, 63
  br i1 %165, label %lookup_desc.i172, label %skip_dtor.i171

lookup_desc.i172:                                 ; preds = %do_free.i168
  %idx.i173 = zext nneg i32 %tid.i170 to i64
  %slot.i174 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i173
  %desc.i175 = load ptr, ptr %slot.i174, align 8
  %166 = icmp eq ptr %desc.i175, null
  br i1 %166, label %skip_dtor.i171, label %read_dtor.i176

read_dtor.i176:                                   ; preds = %lookup_desc.i172
  %dtorp.i177 = getelementptr inbounds nuw i8, ptr %desc.i175, i64 16
  %dtor.i178 = load ptr, ptr %dtorp.i177, align 8
  %167 = icmp eq ptr %dtor.i178, null
  br i1 %167, label %skip_dtor.i171, label %call_dtor.i179

call_dtor.i179:                                   ; preds = %read_dtor.i176
  tail call void %dtor.i178(ptr nonnull %151)
  br label %skip_dtor.i171

skip_dtor.i171:                                   ; preds = %call_dtor.i179, %read_dtor.i176, %lookup_desc.i172, %do_free.i168
  tail call void @bucle_pool_free(ptr %hdr.i165)
  br label %bucle_arc_release.exit180

bucle_arc_release.exit180:                        ; preds = %write_cstr.exit, %skip_dtor.i171
  %168 = load ptr, ptr @__bucle.src.1.p, align 8
  %169 = getelementptr inbounds nuw i8, ptr %168, i64 16
  %170 = load i64, ptr %169, align 4
  %171 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %170)
  %172 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %173 = getelementptr inbounds nuw i8, ptr %172, i64 16
  %174 = load ptr, ptr %173, align 8, !tbaa !16
  store i8 32, ptr %174, align 1
  %175 = load ptr, ptr %173, align 8, !tbaa !16
  %176 = getelementptr inbounds nuw i8, ptr %175, i64 1
  store i8 0, ptr %176, align 1, !tbaa !21
  store i64 1, ptr %172, align 8, !tbaa !22
  %177 = load ptr, ptr %173, align 8, !tbaa !16
  %178 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.20, ptr noundef %177) #23
  %179 = load ptr, ptr @__bucle.src.1.p, align 8
  %180 = getelementptr inbounds nuw i8, ptr %179, i64 24
  %181 = load ptr, ptr %180, align 8
  %182 = icmp eq ptr %181, null
  br i1 %182, label %write_cstr.exit181, label %183

183:                                              ; preds = %bucle_arc_release.exit180
  %184 = getelementptr inbounds nuw i8, ptr %181, i64 16
  %185 = load ptr, ptr %184, align 8, !tbaa !16
  br label %write_cstr.exit181

write_cstr.exit181:                               ; preds = %bucle_arc_release.exit180, %183
  %186 = phi ptr [ %185, %183 ], [ @kPascalEmptyStringData, %bucle_arc_release.exit180 ]
  %187 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.20, ptr noundef %186) #23
  %putchar.i182 = tail call i32 @putchar(i32 10)
  %hdr.i184 = getelementptr i8, ptr %172, i64 -16
  %rc.i185 = load i64, ptr %hdr.i184, align 4
  %rc1.i186 = add i64 %rc.i185, -1
  store i64 %rc1.i186, ptr %hdr.i184, align 4
  %188 = icmp eq i64 %rc1.i186, 0
  br i1 %188, label %do_free.i187, label %bucle_arc_release.exit199

do_free.i187:                                     ; preds = %write_cstr.exit181
  %tidp.i188 = getelementptr i8, ptr %172, i64 -8
  %tid.i189 = load i32, ptr %tidp.i188, align 4
  %189 = add i32 %tid.i189, -1
  %190 = icmp ult i32 %189, 63
  br i1 %190, label %lookup_desc.i191, label %skip_dtor.i190

lookup_desc.i191:                                 ; preds = %do_free.i187
  %idx.i192 = zext nneg i32 %tid.i189 to i64
  %slot.i193 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i192
  %desc.i194 = load ptr, ptr %slot.i193, align 8
  %191 = icmp eq ptr %desc.i194, null
  br i1 %191, label %skip_dtor.i190, label %read_dtor.i195

read_dtor.i195:                                   ; preds = %lookup_desc.i191
  %dtorp.i196 = getelementptr inbounds nuw i8, ptr %desc.i194, i64 16
  %dtor.i197 = load ptr, ptr %dtorp.i196, align 8
  %192 = icmp eq ptr %dtor.i197, null
  br i1 %192, label %skip_dtor.i190, label %call_dtor.i198

call_dtor.i198:                                   ; preds = %read_dtor.i195
  tail call void %dtor.i197(ptr nonnull %172)
  br label %skip_dtor.i190

skip_dtor.i190:                                   ; preds = %call_dtor.i198, %read_dtor.i195, %lookup_desc.i191, %do_free.i187
  tail call void @bucle_pool_free(ptr %hdr.i184)
  br label %bucle_arc_release.exit199

bucle_arc_release.exit199:                        ; preds = %write_cstr.exit181, %skip_dtor.i190
  %193 = load ptr, ptr @__bucle.src.1.p, align 8
  %194 = getelementptr inbounds nuw i8, ptr %193, i64 40
  %195 = load ptr, ptr %194, align 8
  %196 = icmp eq ptr %195, null
  br i1 %196, label %write_cstr.exit200, label %197

197:                                              ; preds = %bucle_arc_release.exit199
  %198 = getelementptr inbounds nuw i8, ptr %195, i64 16
  %199 = load ptr, ptr %198, align 8, !tbaa !16
  br label %write_cstr.exit200

write_cstr.exit200:                               ; preds = %bucle_arc_release.exit199, %197
  %200 = phi ptr [ %199, %197 ], [ @kPascalEmptyStringData, %bucle_arc_release.exit199 ]
  %201 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.20, ptr noundef %200) #23
  %putchar.i201 = tail call i32 @putchar(i32 10)
  %202 = load ptr, ptr @__bucle.src.1.p, align 8
  %203 = load ptr, ptr %202, align 8
  %204 = icmp eq ptr %203, null
  br i1 %204, label %bucle_arc_retain.exit, label %do_retain.i

do_retain.i:                                      ; preds = %write_cstr.exit200
  %hdr.i202 = getelementptr i8, ptr %203, i64 -16
  %rc.i203 = load i64, ptr %hdr.i202, align 4
  %205 = add i64 %rc.i203, 1
  store i64 %205, ptr %hdr.i202, align 4
  br label %bucle_arc_retain.exit

bucle_arc_retain.exit:                            ; preds = %write_cstr.exit200, %do_retain.i
  %206 = load ptr, ptr @__bucle.src.1.s, align 8
  %207 = icmp eq ptr %206, null
  br i1 %207, label %bucle_arc_release.exit220, label %do_release.i204

do_release.i204:                                  ; preds = %bucle_arc_retain.exit
  %hdr.i205 = getelementptr i8, ptr %206, i64 -16
  %rc.i206 = load i64, ptr %hdr.i205, align 4
  %rc1.i207 = add i64 %rc.i206, -1
  store i64 %rc1.i207, ptr %hdr.i205, align 4
  %208 = icmp eq i64 %rc1.i207, 0
  br i1 %208, label %do_free.i208, label %bucle_arc_release.exit220

do_free.i208:                                     ; preds = %do_release.i204
  %tidp.i209 = getelementptr i8, ptr %206, i64 -8
  %tid.i210 = load i32, ptr %tidp.i209, align 4
  %209 = add i32 %tid.i210, -1
  %210 = icmp ult i32 %209, 63
  br i1 %210, label %lookup_desc.i212, label %skip_dtor.i211

lookup_desc.i212:                                 ; preds = %do_free.i208
  %idx.i213 = zext nneg i32 %tid.i210 to i64
  %slot.i214 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i213
  %desc.i215 = load ptr, ptr %slot.i214, align 8
  %211 = icmp eq ptr %desc.i215, null
  br i1 %211, label %skip_dtor.i211, label %read_dtor.i216

read_dtor.i216:                                   ; preds = %lookup_desc.i212
  %dtorp.i217 = getelementptr inbounds nuw i8, ptr %desc.i215, i64 16
  %dtor.i218 = load ptr, ptr %dtorp.i217, align 8
  %212 = icmp eq ptr %dtor.i218, null
  br i1 %212, label %skip_dtor.i211, label %call_dtor.i219

call_dtor.i219:                                   ; preds = %read_dtor.i216
  tail call void %dtor.i218(ptr nonnull %206)
  br label %skip_dtor.i211

skip_dtor.i211:                                   ; preds = %call_dtor.i219, %read_dtor.i216, %lookup_desc.i212, %do_free.i208
  tail call void @bucle_pool_free(ptr %hdr.i205)
  br label %bucle_arc_release.exit220

bucle_arc_release.exit220:                        ; preds = %bucle_arc_retain.exit, %do_release.i204, %skip_dtor.i211
  store ptr %203, ptr @__bucle.src.1.s, align 8
  %213 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 4)
  %214 = getelementptr inbounds nuw i8, ptr %213, i64 16
  %215 = load ptr, ptr %214, align 8, !tbaa !16
  store i32 1635018082, ptr %215, align 1
  %216 = load ptr, ptr %214, align 8, !tbaa !16
  %217 = getelementptr inbounds nuw i8, ptr %216, i64 4
  store i8 0, ptr %217, align 1, !tbaa !21
  store i64 4, ptr %213, align 8, !tbaa !22
  %218 = load ptr, ptr @__bucle.src.1.p, align 8
  %hdr.i222 = getelementptr i8, ptr %213, i64 -16
  %rc.i223 = load i64, ptr %hdr.i222, align 8
  %219 = add i64 %rc.i223, 1
  store i64 %219, ptr %hdr.i222, align 8
  %220 = load ptr, ptr %218, align 8
  %221 = icmp eq ptr %220, null
  br i1 %221, label %bucle_arc_release.exit240, label %do_release.i224

do_release.i224:                                  ; preds = %bucle_arc_release.exit220
  %hdr.i225 = getelementptr i8, ptr %220, i64 -16
  %rc.i226 = load i64, ptr %hdr.i225, align 4
  %rc1.i227 = add i64 %rc.i226, -1
  store i64 %rc1.i227, ptr %hdr.i225, align 4
  %222 = icmp eq i64 %rc1.i227, 0
  br i1 %222, label %do_free.i228, label %bucle_arc_release.exit240

do_free.i228:                                     ; preds = %do_release.i224
  %tidp.i229 = getelementptr i8, ptr %220, i64 -8
  %tid.i230 = load i32, ptr %tidp.i229, align 4
  %223 = add i32 %tid.i230, -1
  %224 = icmp ult i32 %223, 63
  br i1 %224, label %lookup_desc.i232, label %skip_dtor.i231

lookup_desc.i232:                                 ; preds = %do_free.i228
  %idx.i233 = zext nneg i32 %tid.i230 to i64
  %slot.i234 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i233
  %desc.i235 = load ptr, ptr %slot.i234, align 8
  %225 = icmp eq ptr %desc.i235, null
  br i1 %225, label %skip_dtor.i231, label %read_dtor.i236

read_dtor.i236:                                   ; preds = %lookup_desc.i232
  %dtorp.i237 = getelementptr inbounds nuw i8, ptr %desc.i235, i64 16
  %dtor.i238 = load ptr, ptr %dtorp.i237, align 8
  %226 = icmp eq ptr %dtor.i238, null
  br i1 %226, label %skip_dtor.i231, label %call_dtor.i239

call_dtor.i239:                                   ; preds = %read_dtor.i236
  tail call void %dtor.i238(ptr nonnull %220)
  br label %skip_dtor.i231

skip_dtor.i231:                                   ; preds = %call_dtor.i239, %read_dtor.i236, %lookup_desc.i232, %do_free.i228
  tail call void @bucle_pool_free(ptr %hdr.i225)
  br label %bucle_arc_release.exit240

bucle_arc_release.exit240:                        ; preds = %bucle_arc_release.exit220, %do_release.i224, %skip_dtor.i231
  store ptr %213, ptr %218, align 8
  %rc.i243 = load i64, ptr %hdr.i222, align 4
  %rc1.i244 = add i64 %rc.i243, -1
  store i64 %rc1.i244, ptr %hdr.i222, align 4
  %227 = icmp eq i64 %rc1.i244, 0
  br i1 %227, label %do_free.i245, label %bucle_arc_release.exit257

do_free.i245:                                     ; preds = %bucle_arc_release.exit240
  %tidp.i246 = getelementptr i8, ptr %213, i64 -8
  %tid.i247 = load i32, ptr %tidp.i246, align 4
  %228 = add i32 %tid.i247, -1
  %229 = icmp ult i32 %228, 63
  br i1 %229, label %lookup_desc.i249, label %skip_dtor.i248

lookup_desc.i249:                                 ; preds = %do_free.i245
  %idx.i250 = zext nneg i32 %tid.i247 to i64
  %slot.i251 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i250
  %desc.i252 = load ptr, ptr %slot.i251, align 8
  %230 = icmp eq ptr %desc.i252, null
  br i1 %230, label %skip_dtor.i248, label %read_dtor.i253

read_dtor.i253:                                   ; preds = %lookup_desc.i249
  %dtorp.i254 = getelementptr inbounds nuw i8, ptr %desc.i252, i64 16
  %dtor.i255 = load ptr, ptr %dtorp.i254, align 8
  %231 = icmp eq ptr %dtor.i255, null
  br i1 %231, label %skip_dtor.i248, label %call_dtor.i256

call_dtor.i256:                                   ; preds = %read_dtor.i253
  tail call void %dtor.i255(ptr nonnull %213)
  br label %skip_dtor.i248

skip_dtor.i248:                                   ; preds = %call_dtor.i256, %read_dtor.i253, %lookup_desc.i249, %do_free.i245
  tail call void @bucle_pool_free(ptr %hdr.i222)
  br label %bucle_arc_release.exit257

bucle_arc_release.exit257:                        ; preds = %bucle_arc_release.exit240, %skip_dtor.i248
  %232 = load ptr, ptr @__bucle.src.1.s, align 8
  %233 = icmp eq ptr %232, null
  br i1 %233, label %write_cstr.exit258, label %234

234:                                              ; preds = %bucle_arc_release.exit257
  %235 = getelementptr inbounds nuw i8, ptr %232, i64 16
  %236 = load ptr, ptr %235, align 8, !tbaa !16
  br label %write_cstr.exit258

write_cstr.exit258:                               ; preds = %bucle_arc_release.exit257, %234
  %237 = phi ptr [ %236, %234 ], [ @kPascalEmptyStringData, %bucle_arc_release.exit257 ]
  %238 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.20, ptr noundef %237) #23
  %239 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %240 = getelementptr inbounds nuw i8, ptr %239, i64 16
  %241 = load ptr, ptr %240, align 8, !tbaa !16
  store i8 32, ptr %241, align 1
  %242 = load ptr, ptr %240, align 8, !tbaa !16
  %243 = getelementptr inbounds nuw i8, ptr %242, i64 1
  store i8 0, ptr %243, align 1, !tbaa !21
  store i64 1, ptr %239, align 8, !tbaa !22
  %244 = load ptr, ptr %240, align 8, !tbaa !16
  %245 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.20, ptr noundef %244) #23
  %246 = load ptr, ptr @__bucle.src.1.p, align 8
  %247 = load ptr, ptr %246, align 8
  %248 = icmp eq ptr %247, null
  br i1 %248, label %write_cstr.exit259, label %249

249:                                              ; preds = %write_cstr.exit258
  %250 = getelementptr inbounds nuw i8, ptr %247, i64 16
  %251 = load ptr, ptr %250, align 8, !tbaa !16
  br label %write_cstr.exit259

write_cstr.exit259:                               ; preds = %write_cstr.exit258, %249
  %252 = phi ptr [ %251, %249 ], [ @kPascalEmptyStringData, %write_cstr.exit258 ]
  %253 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.20, ptr noundef %252) #23
  %putchar.i260 = tail call i32 @putchar(i32 10)
  %hdr.i262 = getelementptr i8, ptr %239, i64 -16
  %rc.i263 = load i64, ptr %hdr.i262, align 4
  %rc1.i264 = add i64 %rc.i263, -1
  store i64 %rc1.i264, ptr %hdr.i262, align 4
  %254 = icmp eq i64 %rc1.i264, 0
  br i1 %254, label %do_free.i265, label %bucle_arc_release.exit277

do_free.i265:                                     ; preds = %write_cstr.exit259
  %tidp.i266 = getelementptr i8, ptr %239, i64 -8
  %tid.i267 = load i32, ptr %tidp.i266, align 4
  %255 = add i32 %tid.i267, -1
  %256 = icmp ult i32 %255, 63
  br i1 %256, label %lookup_desc.i269, label %skip_dtor.i268

lookup_desc.i269:                                 ; preds = %do_free.i265
  %idx.i270 = zext nneg i32 %tid.i267 to i64
  %slot.i271 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i270
  %desc.i272 = load ptr, ptr %slot.i271, align 8
  %257 = icmp eq ptr %desc.i272, null
  br i1 %257, label %skip_dtor.i268, label %read_dtor.i273

read_dtor.i273:                                   ; preds = %lookup_desc.i269
  %dtorp.i274 = getelementptr inbounds nuw i8, ptr %desc.i272, i64 16
  %dtor.i275 = load ptr, ptr %dtorp.i274, align 8
  %258 = icmp eq ptr %dtor.i275, null
  br i1 %258, label %skip_dtor.i268, label %call_dtor.i276

call_dtor.i276:                                   ; preds = %read_dtor.i273
  tail call void %dtor.i275(ptr nonnull %239)
  br label %skip_dtor.i268

skip_dtor.i268:                                   ; preds = %call_dtor.i276, %read_dtor.i273, %lookup_desc.i269, %do_free.i265
  tail call void @bucle_pool_free(ptr %hdr.i262)
  br label %bucle_arc_release.exit277

bucle_arc_release.exit277:                        ; preds = %write_cstr.exit259, %skip_dtor.i268
  %259 = load ptr, ptr @__bucle.src.1.p, align 8
  store ptr %259, ptr @__bucle.src.1.q, align 8
  %260 = load ptr, ptr %259, align 8
  %261 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %262 = getelementptr inbounds nuw i8, ptr %261, i64 16
  %263 = load ptr, ptr %262, align 8, !tbaa !16
  store i8 33, ptr %263, align 1
  %264 = load ptr, ptr %262, align 8, !tbaa !16
  %265 = getelementptr inbounds nuw i8, ptr %264, i64 1
  store i8 0, ptr %265, align 1, !tbaa !21
  store i64 1, ptr %261, align 8, !tbaa !22
  %266 = icmp eq ptr %260, null
  br i1 %266, label %.thread647, label %268

.thread647:                                       ; preds = %bucle_arc_release.exit277
  %267 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  br label %pascal_string_concat.exit278

268:                                              ; preds = %bucle_arc_release.exit277
  %269 = load i64, ptr %260, align 8, !tbaa !22
  %270 = add i64 %269, 1
  %271 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %270)
  %272 = getelementptr inbounds nuw i8, ptr %260, i64 16
  %273 = load ptr, ptr %272, align 8, !tbaa !16
  br label %pascal_string_concat.exit278

pascal_string_concat.exit278:                     ; preds = %.thread647, %268
  %274 = phi ptr [ %271, %268 ], [ %267, %.thread647 ]
  %275 = phi i64 [ %270, %268 ], [ 1, %.thread647 ]
  %276 = phi i64 [ %269, %268 ], [ 0, %.thread647 ]
  %277 = phi ptr [ %273, %268 ], [ @kPascalEmptyStringData, %.thread647 ]
  %278 = getelementptr inbounds nuw i8, ptr %274, i64 16
  %279 = load ptr, ptr %278, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %279, ptr align 1 %277, i64 %276, i1 false)
  %280 = load ptr, ptr %278, align 8, !tbaa !16
  %281 = load ptr, ptr %262, align 8, !tbaa !16
  %282 = getelementptr inbounds i8, ptr %280, i64 %276
  %283 = load i8, ptr %281, align 1
  store i8 %283, ptr %282, align 1
  %284 = load ptr, ptr %278, align 8, !tbaa !16
  %285 = getelementptr inbounds i8, ptr %284, i64 %275
  store i8 0, ptr %285, align 1, !tbaa !21
  store i64 %275, ptr %274, align 8, !tbaa !22
  %286 = load ptr, ptr @__bucle.src.1.q, align 8
  %hdr.i280 = getelementptr i8, ptr %274, i64 -16
  %rc.i281 = load i64, ptr %hdr.i280, align 8
  %287 = add i64 %rc.i281, 1
  store i64 %287, ptr %hdr.i280, align 8
  %288 = load ptr, ptr %286, align 8
  %289 = icmp eq ptr %288, null
  br i1 %289, label %bucle_arc_release.exit298, label %do_release.i282

do_release.i282:                                  ; preds = %pascal_string_concat.exit278
  %hdr.i283 = getelementptr i8, ptr %288, i64 -16
  %rc.i284 = load i64, ptr %hdr.i283, align 4
  %rc1.i285 = add i64 %rc.i284, -1
  store i64 %rc1.i285, ptr %hdr.i283, align 4
  %290 = icmp eq i64 %rc1.i285, 0
  br i1 %290, label %do_free.i286, label %bucle_arc_release.exit298

do_free.i286:                                     ; preds = %do_release.i282
  %tidp.i287 = getelementptr i8, ptr %288, i64 -8
  %tid.i288 = load i32, ptr %tidp.i287, align 4
  %291 = add i32 %tid.i288, -1
  %292 = icmp ult i32 %291, 63
  br i1 %292, label %lookup_desc.i290, label %skip_dtor.i289

lookup_desc.i290:                                 ; preds = %do_free.i286
  %idx.i291 = zext nneg i32 %tid.i288 to i64
  %slot.i292 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i291
  %desc.i293 = load ptr, ptr %slot.i292, align 8
  %293 = icmp eq ptr %desc.i293, null
  br i1 %293, label %skip_dtor.i289, label %read_dtor.i294

read_dtor.i294:                                   ; preds = %lookup_desc.i290
  %dtorp.i295 = getelementptr inbounds nuw i8, ptr %desc.i293, i64 16
  %dtor.i296 = load ptr, ptr %dtorp.i295, align 8
  %294 = icmp eq ptr %dtor.i296, null
  br i1 %294, label %skip_dtor.i289, label %call_dtor.i297

call_dtor.i297:                                   ; preds = %read_dtor.i294
  tail call void %dtor.i296(ptr nonnull %288)
  br label %skip_dtor.i289

skip_dtor.i289:                                   ; preds = %call_dtor.i297, %read_dtor.i294, %lookup_desc.i290, %do_free.i286
  tail call void @bucle_pool_free(ptr %hdr.i283)
  br label %bucle_arc_release.exit298

bucle_arc_release.exit298:                        ; preds = %pascal_string_concat.exit278, %do_release.i282, %skip_dtor.i289
  store ptr %274, ptr %286, align 8
  %rc.i301 = load i64, ptr %hdr.i280, align 4
  %rc1.i302 = add i64 %rc.i301, -1
  store i64 %rc1.i302, ptr %hdr.i280, align 4
  %295 = icmp eq i64 %rc1.i302, 0
  br i1 %295, label %do_free.i303, label %bucle_arc_release.exit315

do_free.i303:                                     ; preds = %bucle_arc_release.exit298
  %tidp.i304 = getelementptr i8, ptr %274, i64 -8
  %tid.i305 = load i32, ptr %tidp.i304, align 4
  %296 = add i32 %tid.i305, -1
  %297 = icmp ult i32 %296, 63
  br i1 %297, label %lookup_desc.i307, label %skip_dtor.i306

lookup_desc.i307:                                 ; preds = %do_free.i303
  %idx.i308 = zext nneg i32 %tid.i305 to i64
  %slot.i309 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i308
  %desc.i310 = load ptr, ptr %slot.i309, align 8
  %298 = icmp eq ptr %desc.i310, null
  br i1 %298, label %skip_dtor.i306, label %read_dtor.i311

read_dtor.i311:                                   ; preds = %lookup_desc.i307
  %dtorp.i312 = getelementptr inbounds nuw i8, ptr %desc.i310, i64 16
  %dtor.i313 = load ptr, ptr %dtorp.i312, align 8
  %299 = icmp eq ptr %dtor.i313, null
  br i1 %299, label %skip_dtor.i306, label %call_dtor.i314

call_dtor.i314:                                   ; preds = %read_dtor.i311
  tail call void %dtor.i313(ptr nonnull %274)
  br label %skip_dtor.i306

skip_dtor.i306:                                   ; preds = %call_dtor.i314, %read_dtor.i311, %lookup_desc.i307, %do_free.i303
  tail call void @bucle_pool_free(ptr %hdr.i280)
  br label %bucle_arc_release.exit315

bucle_arc_release.exit315:                        ; preds = %bucle_arc_release.exit298, %skip_dtor.i306
  %hdr.i317 = getelementptr i8, ptr %261, i64 -16
  %rc.i318 = load i64, ptr %hdr.i317, align 4
  %rc1.i319 = add i64 %rc.i318, -1
  store i64 %rc1.i319, ptr %hdr.i317, align 4
  %300 = icmp eq i64 %rc1.i319, 0
  br i1 %300, label %do_free.i320, label %bucle_arc_release.exit332

do_free.i320:                                     ; preds = %bucle_arc_release.exit315
  %tidp.i321 = getelementptr i8, ptr %261, i64 -8
  %tid.i322 = load i32, ptr %tidp.i321, align 4
  %301 = add i32 %tid.i322, -1
  %302 = icmp ult i32 %301, 63
  br i1 %302, label %lookup_desc.i324, label %skip_dtor.i323

lookup_desc.i324:                                 ; preds = %do_free.i320
  %idx.i325 = zext nneg i32 %tid.i322 to i64
  %slot.i326 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i325
  %desc.i327 = load ptr, ptr %slot.i326, align 8
  %303 = icmp eq ptr %desc.i327, null
  br i1 %303, label %skip_dtor.i323, label %read_dtor.i328

read_dtor.i328:                                   ; preds = %lookup_desc.i324
  %dtorp.i329 = getelementptr inbounds nuw i8, ptr %desc.i327, i64 16
  %dtor.i330 = load ptr, ptr %dtorp.i329, align 8
  %304 = icmp eq ptr %dtor.i330, null
  br i1 %304, label %skip_dtor.i323, label %call_dtor.i331

call_dtor.i331:                                   ; preds = %read_dtor.i328
  tail call void %dtor.i330(ptr nonnull %261)
  br label %skip_dtor.i323

skip_dtor.i323:                                   ; preds = %call_dtor.i331, %read_dtor.i328, %lookup_desc.i324, %do_free.i320
  tail call void @bucle_pool_free(ptr %hdr.i317)
  br label %bucle_arc_release.exit332

bucle_arc_release.exit332:                        ; preds = %bucle_arc_release.exit315, %skip_dtor.i323
  %305 = load ptr, ptr @__bucle.src.1.p, align 8
  %306 = load ptr, ptr %305, align 8
  %307 = icmp eq ptr %306, null
  br i1 %307, label %write_cstr.exit333, label %308

308:                                              ; preds = %bucle_arc_release.exit332
  %309 = getelementptr inbounds nuw i8, ptr %306, i64 16
  %310 = load ptr, ptr %309, align 8, !tbaa !16
  br label %write_cstr.exit333

write_cstr.exit333:                               ; preds = %bucle_arc_release.exit332, %308
  %311 = phi ptr [ %310, %308 ], [ @kPascalEmptyStringData, %bucle_arc_release.exit332 ]
  %312 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.20, ptr noundef %311) #23
  %putchar.i334 = tail call i32 @putchar(i32 10)
  %313 = load ptr, ptr @__bucle.src.1.p, align 8
  %314 = load ptr, ptr @__bucle.src.1.r, align 16
  %315 = icmp eq ptr %314, null
  br i1 %315, label %bucle_arc_release.exit351, label %do_release.i335

do_release.i335:                                  ; preds = %write_cstr.exit333
  %hdr.i336 = getelementptr i8, ptr %314, i64 -16
  %rc.i337 = load i64, ptr %hdr.i336, align 4
  %rc1.i338 = add i64 %rc.i337, -1
  store i64 %rc1.i338, ptr %hdr.i336, align 4
  %316 = icmp eq i64 %rc1.i338, 0
  br i1 %316, label %do_free.i339, label %bucle_arc_release.exit351

do_free.i339:                                     ; preds = %do_release.i335
  %tidp.i340 = getelementptr i8, ptr %314, i64 -8
  %tid.i341 = load i32, ptr %tidp.i340, align 4
  %317 = add i32 %tid.i341, -1
  %318 = icmp ult i32 %317, 63
  br i1 %318, label %lookup_desc.i343, label %skip_dtor.i342

lookup_desc.i343:                                 ; preds = %do_free.i339
  %idx.i344 = zext nneg i32 %tid.i341 to i64
  %slot.i345 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i344
  %desc.i346 = load ptr, ptr %slot.i345, align 8
  %319 = icmp eq ptr %desc.i346, null
  br i1 %319, label %skip_dtor.i342, label %read_dtor.i347

read_dtor.i347:                                   ; preds = %lookup_desc.i343
  %dtorp.i348 = getelementptr inbounds nuw i8, ptr %desc.i346, i64 16
  %dtor.i349 = load ptr, ptr %dtorp.i348, align 8
  %320 = icmp eq ptr %dtor.i349, null
  br i1 %320, label %skip_dtor.i342, label %call_dtor.i350

call_dtor.i350:                                   ; preds = %read_dtor.i347
  tail call void %dtor.i349(ptr nonnull %314)
  br label %skip_dtor.i342

skip_dtor.i342:                                   ; preds = %call_dtor.i350, %read_dtor.i347, %lookup_desc.i343, %do_free.i339
  tail call void @bucle_pool_free(ptr %hdr.i336)
  br label %bucle_arc_release.exit351

bucle_arc_release.exit351:                        ; preds = %write_cstr.exit333, %do_release.i335, %skip_dtor.i342
  %321 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 24), align 8
  %322 = icmp eq ptr %321, null
  br i1 %322, label %bucle_arc_release.exit368, label %do_release.i352

do_release.i352:                                  ; preds = %bucle_arc_release.exit351
  %hdr.i353 = getelementptr i8, ptr %321, i64 -16
  %rc.i354 = load i64, ptr %hdr.i353, align 4
  %rc1.i355 = add i64 %rc.i354, -1
  store i64 %rc1.i355, ptr %hdr.i353, align 4
  %323 = icmp eq i64 %rc1.i355, 0
  br i1 %323, label %do_free.i356, label %bucle_arc_release.exit368

do_free.i356:                                     ; preds = %do_release.i352
  %tidp.i357 = getelementptr i8, ptr %321, i64 -8
  %tid.i358 = load i32, ptr %tidp.i357, align 4
  %324 = add i32 %tid.i358, -1
  %325 = icmp ult i32 %324, 63
  br i1 %325, label %lookup_desc.i360, label %skip_dtor.i359

lookup_desc.i360:                                 ; preds = %do_free.i356
  %idx.i361 = zext nneg i32 %tid.i358 to i64
  %slot.i362 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i361
  %desc.i363 = load ptr, ptr %slot.i362, align 8
  %326 = icmp eq ptr %desc.i363, null
  br i1 %326, label %skip_dtor.i359, label %read_dtor.i364

read_dtor.i364:                                   ; preds = %lookup_desc.i360
  %dtorp.i365 = getelementptr inbounds nuw i8, ptr %desc.i363, i64 16
  %dtor.i366 = load ptr, ptr %dtorp.i365, align 8
  %327 = icmp eq ptr %dtor.i366, null
  br i1 %327, label %skip_dtor.i359, label %call_dtor.i367

call_dtor.i367:                                   ; preds = %read_dtor.i364
  tail call void %dtor.i366(ptr nonnull %321)
  br label %skip_dtor.i359

skip_dtor.i359:                                   ; preds = %call_dtor.i367, %read_dtor.i364, %lookup_desc.i360, %do_free.i356
  tail call void @bucle_pool_free(ptr %hdr.i353)
  br label %bucle_arc_release.exit368

bucle_arc_release.exit368:                        ; preds = %bucle_arc_release.exit351, %do_release.i352, %skip_dtor.i359
  %328 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 32), align 16
  %329 = icmp eq ptr %328, null
  br i1 %329, label %bucle_arc_release.exit385, label %do_release.i369

do_release.i369:                                  ; preds = %bucle_arc_release.exit368
  %hdr.i370 = getelementptr i8, ptr %328, i64 -16
  %rc.i371 = load i64, ptr %hdr.i370, align 4
  %rc1.i372 = add i64 %rc.i371, -1
  store i64 %rc1.i372, ptr %hdr.i370, align 4
  %330 = icmp eq i64 %rc1.i372, 0
  br i1 %330, label %do_free.i373, label %bucle_arc_release.exit385

do_free.i373:                                     ; preds = %do_release.i369
  %tidp.i374 = getelementptr i8, ptr %328, i64 -8
  %tid.i375 = load i32, ptr %tidp.i374, align 4
  %331 = add i32 %tid.i375, -1
  %332 = icmp ult i32 %331, 63
  br i1 %332, label %lookup_desc.i377, label %skip_dtor.i376

lookup_desc.i377:                                 ; preds = %do_free.i373
  %idx.i378 = zext nneg i32 %tid.i375 to i64
  %slot.i379 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i378
  %desc.i380 = load ptr, ptr %slot.i379, align 8
  %333 = icmp eq ptr %desc.i380, null
  br i1 %333, label %skip_dtor.i376, label %read_dtor.i381

read_dtor.i381:                                   ; preds = %lookup_desc.i377
  %dtorp.i382 = getelementptr inbounds nuw i8, ptr %desc.i380, i64 16
  %dtor.i383 = load ptr, ptr %dtorp.i382, align 8
  %334 = icmp eq ptr %dtor.i383, null
  br i1 %334, label %skip_dtor.i376, label %call_dtor.i384

call_dtor.i384:                                   ; preds = %read_dtor.i381
  tail call void %dtor.i383(ptr nonnull %328)
  br label %skip_dtor.i376

skip_dtor.i376:                                   ; preds = %call_dtor.i384, %read_dtor.i381, %lookup_desc.i377, %do_free.i373
  tail call void @bucle_pool_free(ptr %hdr.i370)
  br label %bucle_arc_release.exit385

bucle_arc_release.exit385:                        ; preds = %bucle_arc_release.exit368, %do_release.i369, %skip_dtor.i376
  %335 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 40), align 8
  %336 = icmp eq ptr %335, null
  br i1 %336, label %bucle_arc_release.exit402, label %do_release.i386

do_release.i386:                                  ; preds = %bucle_arc_release.exit385
  %hdr.i387 = getelementptr i8, ptr %335, i64 -16
  %rc.i388 = load i64, ptr %hdr.i387, align 4
  %rc1.i389 = add i64 %rc.i388, -1
  store i64 %rc1.i389, ptr %hdr.i387, align 4
  %337 = icmp eq i64 %rc1.i389, 0
  br i1 %337, label %do_free.i390, label %bucle_arc_release.exit402

do_free.i390:                                     ; preds = %do_release.i386
  %tidp.i391 = getelementptr i8, ptr %335, i64 -8
  %tid.i392 = load i32, ptr %tidp.i391, align 4
  %338 = add i32 %tid.i392, -1
  %339 = icmp ult i32 %338, 63
  br i1 %339, label %lookup_desc.i394, label %skip_dtor.i393

lookup_desc.i394:                                 ; preds = %do_free.i390
  %idx.i395 = zext nneg i32 %tid.i392 to i64
  %slot.i396 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i395
  %desc.i397 = load ptr, ptr %slot.i396, align 8
  %340 = icmp eq ptr %desc.i397, null
  br i1 %340, label %skip_dtor.i393, label %read_dtor.i398

read_dtor.i398:                                   ; preds = %lookup_desc.i394
  %dtorp.i399 = getelementptr inbounds nuw i8, ptr %desc.i397, i64 16
  %dtor.i400 = load ptr, ptr %dtorp.i399, align 8
  %341 = icmp eq ptr %dtor.i400, null
  br i1 %341, label %skip_dtor.i393, label %call_dtor.i401

call_dtor.i401:                                   ; preds = %read_dtor.i398
  tail call void %dtor.i400(ptr nonnull %335)
  br label %skip_dtor.i393

skip_dtor.i393:                                   ; preds = %call_dtor.i401, %read_dtor.i398, %lookup_desc.i394, %do_free.i390
  tail call void @bucle_pool_free(ptr %hdr.i387)
  br label %bucle_arc_release.exit402

bucle_arc_release.exit402:                        ; preds = %bucle_arc_release.exit385, %do_release.i386, %skip_dtor.i393
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(48) @__bucle.src.1.r, ptr noundef nonnull align 1 dereferenceable(48) %313, i64 48, i1 false)
  %342 = load ptr, ptr @__bucle.src.1.r, align 16
  %343 = icmp eq ptr %342, null
  br i1 %343, label %bucle_arc_retain.exit406, label %do_retain.i403

do_retain.i403:                                   ; preds = %bucle_arc_release.exit402
  %hdr.i404 = getelementptr i8, ptr %342, i64 -16
  %rc.i405 = load i64, ptr %hdr.i404, align 4
  %344 = add i64 %rc.i405, 1
  store i64 %344, ptr %hdr.i404, align 4
  br label %bucle_arc_retain.exit406

bucle_arc_retain.exit406:                         ; preds = %bucle_arc_release.exit402, %do_retain.i403
  %345 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 24), align 8
  %346 = icmp eq ptr %345, null
  br i1 %346, label %bucle_arc_retain.exit410, label %do_retain.i407

do_retain.i407:                                   ; preds = %bucle_arc_retain.exit406
  %hdr.i408 = getelementptr i8, ptr %345, i64 -16
  %rc.i409 = load i64, ptr %hdr.i408, align 4
  %347 = add i64 %rc.i409, 1
  store i64 %347, ptr %hdr.i408, align 4
  br label %bucle_arc_retain.exit410

bucle_arc_retain.exit410:                         ; preds = %bucle_arc_retain.exit406, %do_retain.i407
  %348 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 32), align 16
  %349 = icmp eq ptr %348, null
  br i1 %349, label %bucle_arc_retain.exit414, label %do_retain.i411

do_retain.i411:                                   ; preds = %bucle_arc_retain.exit410
  %hdr.i412 = getelementptr i8, ptr %348, i64 -16
  %rc.i413 = load i64, ptr %hdr.i412, align 4
  %350 = add i64 %rc.i413, 1
  store i64 %350, ptr %hdr.i412, align 4
  br label %bucle_arc_retain.exit414

bucle_arc_retain.exit414:                         ; preds = %bucle_arc_retain.exit410, %do_retain.i411
  %351 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 40), align 8
  %352 = icmp eq ptr %351, null
  br i1 %352, label %bucle_arc_retain.exit418, label %do_retain.i415

do_retain.i415:                                   ; preds = %bucle_arc_retain.exit414
  %hdr.i416 = getelementptr i8, ptr %351, i64 -16
  %rc.i417 = load i64, ptr %hdr.i416, align 4
  %353 = add i64 %rc.i417, 1
  store i64 %353, ptr %hdr.i416, align 4
  br label %bucle_arc_retain.exit418

bucle_arc_retain.exit418:                         ; preds = %bucle_arc_retain.exit414, %do_retain.i415
  %354 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 7)
  %355 = getelementptr inbounds nuw i8, ptr %354, i64 16
  %356 = load ptr, ptr %355, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(7) %356, ptr noundef nonnull align 1 dereferenceable(7) @.str.lit.192, i64 7, i1 false)
  %357 = load ptr, ptr %355, align 8, !tbaa !16
  %358 = getelementptr inbounds nuw i8, ptr %357, i64 7
  store i8 0, ptr %358, align 1, !tbaa !21
  store i64 7, ptr %354, align 8, !tbaa !22
  %359 = load ptr, ptr @__bucle.src.1.p, align 8
  %360 = getelementptr inbounds nuw i8, ptr %359, i64 24
  %hdr.i420 = getelementptr i8, ptr %354, i64 -16
  %rc.i421 = load i64, ptr %hdr.i420, align 8
  %361 = add i64 %rc.i421, 1
  store i64 %361, ptr %hdr.i420, align 8
  %362 = load ptr, ptr %360, align 8
  %363 = icmp eq ptr %362, null
  br i1 %363, label %bucle_arc_release.exit438, label %do_release.i422

do_release.i422:                                  ; preds = %bucle_arc_retain.exit418
  %hdr.i423 = getelementptr i8, ptr %362, i64 -16
  %rc.i424 = load i64, ptr %hdr.i423, align 4
  %rc1.i425 = add i64 %rc.i424, -1
  store i64 %rc1.i425, ptr %hdr.i423, align 4
  %364 = icmp eq i64 %rc1.i425, 0
  br i1 %364, label %do_free.i426, label %bucle_arc_release.exit438

do_free.i426:                                     ; preds = %do_release.i422
  %tidp.i427 = getelementptr i8, ptr %362, i64 -8
  %tid.i428 = load i32, ptr %tidp.i427, align 4
  %365 = add i32 %tid.i428, -1
  %366 = icmp ult i32 %365, 63
  br i1 %366, label %lookup_desc.i430, label %skip_dtor.i429

lookup_desc.i430:                                 ; preds = %do_free.i426
  %idx.i431 = zext nneg i32 %tid.i428 to i64
  %slot.i432 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i431
  %desc.i433 = load ptr, ptr %slot.i432, align 8
  %367 = icmp eq ptr %desc.i433, null
  br i1 %367, label %skip_dtor.i429, label %read_dtor.i434

read_dtor.i434:                                   ; preds = %lookup_desc.i430
  %dtorp.i435 = getelementptr inbounds nuw i8, ptr %desc.i433, i64 16
  %dtor.i436 = load ptr, ptr %dtorp.i435, align 8
  %368 = icmp eq ptr %dtor.i436, null
  br i1 %368, label %skip_dtor.i429, label %call_dtor.i437

call_dtor.i437:                                   ; preds = %read_dtor.i434
  tail call void %dtor.i436(ptr nonnull %362)
  br label %skip_dtor.i429

skip_dtor.i429:                                   ; preds = %call_dtor.i437, %read_dtor.i434, %lookup_desc.i430, %do_free.i426
  tail call void @bucle_pool_free(ptr %hdr.i423)
  br label %bucle_arc_release.exit438

bucle_arc_release.exit438:                        ; preds = %bucle_arc_retain.exit418, %do_release.i422, %skip_dtor.i429
  store ptr %354, ptr %360, align 8
  %rc.i441 = load i64, ptr %hdr.i420, align 4
  %rc1.i442 = add i64 %rc.i441, -1
  store i64 %rc1.i442, ptr %hdr.i420, align 4
  %369 = icmp eq i64 %rc1.i442, 0
  br i1 %369, label %do_free.i443, label %bucle_arc_release.exit455

do_free.i443:                                     ; preds = %bucle_arc_release.exit438
  %tidp.i444 = getelementptr i8, ptr %354, i64 -8
  %tid.i445 = load i32, ptr %tidp.i444, align 4
  %370 = add i32 %tid.i445, -1
  %371 = icmp ult i32 %370, 63
  br i1 %371, label %lookup_desc.i447, label %skip_dtor.i446

lookup_desc.i447:                                 ; preds = %do_free.i443
  %idx.i448 = zext nneg i32 %tid.i445 to i64
  %slot.i449 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i448
  %desc.i450 = load ptr, ptr %slot.i449, align 8
  %372 = icmp eq ptr %desc.i450, null
  br i1 %372, label %skip_dtor.i446, label %read_dtor.i451

read_dtor.i451:                                   ; preds = %lookup_desc.i447
  %dtorp.i452 = getelementptr inbounds nuw i8, ptr %desc.i450, i64 16
  %dtor.i453 = load ptr, ptr %dtorp.i452, align 8
  %373 = icmp eq ptr %dtor.i453, null
  br i1 %373, label %skip_dtor.i446, label %call_dtor.i454

call_dtor.i454:                                   ; preds = %read_dtor.i451
  tail call void %dtor.i453(ptr nonnull %354)
  br label %skip_dtor.i446

skip_dtor.i446:                                   ; preds = %call_dtor.i454, %read_dtor.i451, %lookup_desc.i447, %do_free.i443
  tail call void @bucle_pool_free(ptr %hdr.i420)
  br label %bucle_arc_release.exit455

bucle_arc_release.exit455:                        ; preds = %bucle_arc_release.exit438, %skip_dtor.i446
  %374 = load ptr, ptr @__bucle.src.1.r, align 16
  %375 = icmp eq ptr %374, null
  br i1 %375, label %write_cstr.exit456, label %376

376:                                              ; preds = %bucle_arc_release.exit455
  %377 = getelementptr inbounds nuw i8, ptr %374, i64 16
  %378 = load ptr, ptr %377, align 8, !tbaa !16
  br label %write_cstr.exit456

write_cstr.exit456:                               ; preds = %bucle_arc_release.exit455, %376
  %379 = phi ptr [ %378, %376 ], [ @kPascalEmptyStringData, %bucle_arc_release.exit455 ]
  %380 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.20, ptr noundef %379) #23
  %381 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %382 = getelementptr inbounds nuw i8, ptr %381, i64 16
  %383 = load ptr, ptr %382, align 8, !tbaa !16
  store i8 32, ptr %383, align 1
  %384 = load ptr, ptr %382, align 8, !tbaa !16
  %385 = getelementptr inbounds nuw i8, ptr %384, i64 1
  store i8 0, ptr %385, align 1, !tbaa !21
  store i64 1, ptr %381, align 8, !tbaa !22
  %386 = load ptr, ptr %382, align 8, !tbaa !16
  %387 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.20, ptr noundef %386) #23
  %388 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 24), align 8
  %389 = icmp eq ptr %388, null
  br i1 %389, label %write_cstr.exit457, label %390

390:                                              ; preds = %write_cstr.exit456
  %391 = getelementptr inbounds nuw i8, ptr %388, i64 16
  %392 = load ptr, ptr %391, align 8, !tbaa !16
  br label %write_cstr.exit457

write_cstr.exit457:                               ; preds = %write_cstr.exit456, %390
  %393 = phi ptr [ %392, %390 ], [ @kPascalEmptyStringData, %write_cstr.exit456 ]
  %394 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.20, ptr noundef %393) #23
  %395 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %396 = getelementptr inbounds nuw i8, ptr %395, i64 16
  %397 = load ptr, ptr %396, align 8, !tbaa !16
  store i8 32, ptr %397, align 1
  %398 = load ptr, ptr %396, align 8, !tbaa !16
  %399 = getelementptr inbounds nuw i8, ptr %398, i64 1
  store i8 0, ptr %399, align 1, !tbaa !21
  store i64 1, ptr %395, align 8, !tbaa !22
  %400 = load ptr, ptr %396, align 8, !tbaa !16
  %401 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.20, ptr noundef %400) #23
  %402 = load ptr, ptr @__bucle.src.1.p, align 8
  %403 = getelementptr inbounds nuw i8, ptr %402, i64 24
  %404 = load ptr, ptr %403, align 8
  %405 = icmp eq ptr %404, null
  br i1 %405, label %write_cstr.exit458, label %406

406:                                              ; preds = %write_cstr.exit457
  %407 = getelementptr inbounds nuw i8, ptr %404, i64 16
  %408 = load ptr, ptr %407, align 8, !tbaa !16
  br label %write_cstr.exit458

write_cstr.exit458:                               ; preds = %write_cstr.exit457, %406
  %409 = phi ptr [ %408, %406 ], [ @kPascalEmptyStringData, %write_cstr.exit457 ]
  %410 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.20, ptr noundef %409) #23
  %putchar.i459 = tail call i32 @putchar(i32 10)
  %hdr.i461 = getelementptr i8, ptr %395, i64 -16
  %rc.i462 = load i64, ptr %hdr.i461, align 4
  %rc1.i463 = add i64 %rc.i462, -1
  store i64 %rc1.i463, ptr %hdr.i461, align 4
  %411 = icmp eq i64 %rc1.i463, 0
  br i1 %411, label %do_free.i464, label %bucle_arc_release.exit476

do_free.i464:                                     ; preds = %write_cstr.exit458
  %tidp.i465 = getelementptr i8, ptr %395, i64 -8
  %tid.i466 = load i32, ptr %tidp.i465, align 4
  %412 = add i32 %tid.i466, -1
  %413 = icmp ult i32 %412, 63
  br i1 %413, label %lookup_desc.i468, label %skip_dtor.i467

lookup_desc.i468:                                 ; preds = %do_free.i464
  %idx.i469 = zext nneg i32 %tid.i466 to i64
  %slot.i470 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i469
  %desc.i471 = load ptr, ptr %slot.i470, align 8
  %414 = icmp eq ptr %desc.i471, null
  br i1 %414, label %skip_dtor.i467, label %read_dtor.i472

read_dtor.i472:                                   ; preds = %lookup_desc.i468
  %dtorp.i473 = getelementptr inbounds nuw i8, ptr %desc.i471, i64 16
  %dtor.i474 = load ptr, ptr %dtorp.i473, align 8
  %415 = icmp eq ptr %dtor.i474, null
  br i1 %415, label %skip_dtor.i467, label %call_dtor.i475

call_dtor.i475:                                   ; preds = %read_dtor.i472
  tail call void %dtor.i474(ptr nonnull %395)
  br label %skip_dtor.i467

skip_dtor.i467:                                   ; preds = %call_dtor.i475, %read_dtor.i472, %lookup_desc.i468, %do_free.i464
  tail call void @bucle_pool_free(ptr %hdr.i461)
  br label %bucle_arc_release.exit476

bucle_arc_release.exit476:                        ; preds = %write_cstr.exit458, %skip_dtor.i467
  %hdr.i478 = getelementptr i8, ptr %381, i64 -16
  %rc.i479 = load i64, ptr %hdr.i478, align 4
  %rc1.i480 = add i64 %rc.i479, -1
  store i64 %rc1.i480, ptr %hdr.i478, align 4
  %416 = icmp eq i64 %rc1.i480, 0
  br i1 %416, label %do_free.i481, label %bucle_arc_release.exit493

do_free.i481:                                     ; preds = %bucle_arc_release.exit476
  %tidp.i482 = getelementptr i8, ptr %381, i64 -8
  %tid.i483 = load i32, ptr %tidp.i482, align 4
  %417 = add i32 %tid.i483, -1
  %418 = icmp ult i32 %417, 63
  br i1 %418, label %lookup_desc.i485, label %skip_dtor.i484

lookup_desc.i485:                                 ; preds = %do_free.i481
  %idx.i486 = zext nneg i32 %tid.i483 to i64
  %slot.i487 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i486
  %desc.i488 = load ptr, ptr %slot.i487, align 8
  %419 = icmp eq ptr %desc.i488, null
  br i1 %419, label %skip_dtor.i484, label %read_dtor.i489

read_dtor.i489:                                   ; preds = %lookup_desc.i485
  %dtorp.i490 = getelementptr inbounds nuw i8, ptr %desc.i488, i64 16
  %dtor.i491 = load ptr, ptr %dtorp.i490, align 8
  %420 = icmp eq ptr %dtor.i491, null
  br i1 %420, label %skip_dtor.i484, label %call_dtor.i492

call_dtor.i492:                                   ; preds = %read_dtor.i489
  tail call void %dtor.i491(ptr nonnull %381)
  br label %skip_dtor.i484

skip_dtor.i484:                                   ; preds = %call_dtor.i492, %read_dtor.i489, %lookup_desc.i485, %do_free.i481
  tail call void @bucle_pool_free(ptr %hdr.i478)
  br label %bucle_arc_release.exit493

bucle_arc_release.exit493:                        ; preds = %bucle_arc_release.exit476, %skip_dtor.i484
  %421 = load ptr, ptr @__bucle.src.1.p, align 8
  %422 = icmp eq ptr %421, null
  br i1 %422, label %dispose.done3, label %dispose.release2

dispose.release2:                                 ; preds = %bucle_arc_release.exit493
  %423 = load ptr, ptr %421, align 8
  %424 = icmp eq ptr %423, null
  br i1 %424, label %bucle_arc_release.exit510, label %do_release.i494

do_release.i494:                                  ; preds = %dispose.release2
  %hdr.i495 = getelementptr i8, ptr %423, i64 -16
  %rc.i496 = load i64, ptr %hdr.i495, align 4
  %rc1.i497 = add i64 %rc.i496, -1
  store i64 %rc1.i497, ptr %hdr.i495, align 4
  %425 = icmp eq i64 %rc1.i497, 0
  br i1 %425, label %do_free.i498, label %bucle_arc_release.exit510

do_free.i498:                                     ; preds = %do_release.i494
  %tidp.i499 = getelementptr i8, ptr %423, i64 -8
  %tid.i500 = load i32, ptr %tidp.i499, align 4
  %426 = add i32 %tid.i500, -1
  %427 = icmp ult i32 %426, 63
  br i1 %427, label %lookup_desc.i502, label %skip_dtor.i501

lookup_desc.i502:                                 ; preds = %do_free.i498
  %idx.i503 = zext nneg i32 %tid.i500 to i64
  %slot.i504 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i503
  %desc.i505 = load ptr, ptr %slot.i504, align 8
  %428 = icmp eq ptr %desc.i505, null
  br i1 %428, label %skip_dtor.i501, label %read_dtor.i506

read_dtor.i506:                                   ; preds = %lookup_desc.i502
  %dtorp.i507 = getelementptr inbounds nuw i8, ptr %desc.i505, i64 16
  %dtor.i508 = load ptr, ptr %dtorp.i507, align 8
  %429 = icmp eq ptr %dtor.i508, null
  br i1 %429, label %skip_dtor.i501, label %call_dtor.i509

call_dtor.i509:                                   ; preds = %read_dtor.i506
  tail call void %dtor.i508(ptr nonnull %423)
  br label %skip_dtor.i501

skip_dtor.i501:                                   ; preds = %call_dtor.i509, %read_dtor.i506, %lookup_desc.i502, %do_free.i498
  tail call void @bucle_pool_free(ptr %hdr.i495)
  br label %bucle_arc_release.exit510

bucle_arc_release.exit510:                        ; preds = %dispose.release2, %do_release.i494, %skip_dtor.i501
  %430 = getelementptr inbounds nuw i8, ptr %421, i64 24
  %431 = load ptr, ptr %430, align 8
  %432 = icmp eq ptr %431, null
  br i1 %432, label %bucle_arc_release.exit527, label %do_release.i511

do_release.i511:                                  ; preds = %bucle_arc_release.exit510
  %hdr.i512 = getelementptr i8, ptr %431, i64 -16
  %rc.i513 = load i64, ptr %hdr.i512, align 4
  %rc1.i514 = add i64 %rc.i513, -1
  store i64 %rc1.i514, ptr %hdr.i512, align 4
  %433 = icmp eq i64 %rc1.i514, 0
  br i1 %433, label %do_free.i515, label %bucle_arc_release.exit527

do_free.i515:                                     ; preds = %do_release.i511
  %tidp.i516 = getelementptr i8, ptr %431, i64 -8
  %tid.i517 = load i32, ptr %tidp.i516, align 4
  %434 = add i32 %tid.i517, -1
  %435 = icmp ult i32 %434, 63
  br i1 %435, label %lookup_desc.i519, label %skip_dtor.i518

lookup_desc.i519:                                 ; preds = %do_free.i515
  %idx.i520 = zext nneg i32 %tid.i517 to i64
  %slot.i521 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i520
  %desc.i522 = load ptr, ptr %slot.i521, align 8
  %436 = icmp eq ptr %desc.i522, null
  br i1 %436, label %skip_dtor.i518, label %read_dtor.i523

read_dtor.i523:                                   ; preds = %lookup_desc.i519
  %dtorp.i524 = getelementptr inbounds nuw i8, ptr %desc.i522, i64 16
  %dtor.i525 = load ptr, ptr %dtorp.i524, align 8
  %437 = icmp eq ptr %dtor.i525, null
  br i1 %437, label %skip_dtor.i518, label %call_dtor.i526

call_dtor.i526:                                   ; preds = %read_dtor.i523
  tail call void %dtor.i525(ptr nonnull %431)
  br label %skip_dtor.i518

skip_dtor.i518:                                   ; preds = %call_dtor.i526, %read_dtor.i523, %lookup_desc.i519, %do_free.i515
  tail call void @bucle_pool_free(ptr %hdr.i512)
  br label %bucle_arc_release.exit527

bucle_arc_release.exit527:                        ; preds = %bucle_arc_release.exit510, %do_release.i511, %skip_dtor.i518
  %438 = getelementptr inbounds nuw i8, ptr %421, i64 32
  %439 = load ptr, ptr %438, align 8
  %440 = icmp eq ptr %439, null
  br i1 %440, label %bucle_arc_release.exit544, label %do_release.i528

do_release.i528:                                  ; preds = %bucle_arc_release.exit527
  %hdr.i529 = getelementptr i8, ptr %439, i64 -16
  %rc.i530 = load i64, ptr %hdr.i529, align 4
  %rc1.i531 = add i64 %rc.i530, -1
  store i64 %rc1.i531, ptr %hdr.i529, align 4
  %441 = icmp eq i64 %rc1.i531, 0
  br i1 %441, label %do_free.i532, label %bucle_arc_release.exit544

do_free.i532:                                     ; preds = %do_release.i528
  %tidp.i533 = getelementptr i8, ptr %439, i64 -8
  %tid.i534 = load i32, ptr %tidp.i533, align 4
  %442 = add i32 %tid.i534, -1
  %443 = icmp ult i32 %442, 63
  br i1 %443, label %lookup_desc.i536, label %skip_dtor.i535

lookup_desc.i536:                                 ; preds = %do_free.i532
  %idx.i537 = zext nneg i32 %tid.i534 to i64
  %slot.i538 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i537
  %desc.i539 = load ptr, ptr %slot.i538, align 8
  %444 = icmp eq ptr %desc.i539, null
  br i1 %444, label %skip_dtor.i535, label %read_dtor.i540

read_dtor.i540:                                   ; preds = %lookup_desc.i536
  %dtorp.i541 = getelementptr inbounds nuw i8, ptr %desc.i539, i64 16
  %dtor.i542 = load ptr, ptr %dtorp.i541, align 8
  %445 = icmp eq ptr %dtor.i542, null
  br i1 %445, label %skip_dtor.i535, label %call_dtor.i543

call_dtor.i543:                                   ; preds = %read_dtor.i540
  tail call void %dtor.i542(ptr nonnull %439)
  br label %skip_dtor.i535

skip_dtor.i535:                                   ; preds = %call_dtor.i543, %read_dtor.i540, %lookup_desc.i536, %do_free.i532
  tail call void @bucle_pool_free(ptr %hdr.i529)
  br label %bucle_arc_release.exit544

bucle_arc_release.exit544:                        ; preds = %bucle_arc_release.exit527, %do_release.i528, %skip_dtor.i535
  %446 = getelementptr inbounds nuw i8, ptr %421, i64 40
  %447 = load ptr, ptr %446, align 8
  %448 = icmp eq ptr %447, null
  br i1 %448, label %dispose.done3, label %do_release.i545

do_release.i545:                                  ; preds = %bucle_arc_release.exit544
  %hdr.i546 = getelementptr i8, ptr %447, i64 -16
  %rc.i547 = load i64, ptr %hdr.i546, align 4
  %rc1.i548 = add i64 %rc.i547, -1
  store i64 %rc1.i548, ptr %hdr.i546, align 4
  %449 = icmp eq i64 %rc1.i548, 0
  br i1 %449, label %do_free.i549, label %dispose.done3

do_free.i549:                                     ; preds = %do_release.i545
  %tidp.i550 = getelementptr i8, ptr %447, i64 -8
  %tid.i551 = load i32, ptr %tidp.i550, align 4
  %450 = add i32 %tid.i551, -1
  %451 = icmp ult i32 %450, 63
  br i1 %451, label %lookup_desc.i553, label %skip_dtor.i552

lookup_desc.i553:                                 ; preds = %do_free.i549
  %idx.i554 = zext nneg i32 %tid.i551 to i64
  %slot.i555 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i554
  %desc.i556 = load ptr, ptr %slot.i555, align 8
  %452 = icmp eq ptr %desc.i556, null
  br i1 %452, label %skip_dtor.i552, label %read_dtor.i557

read_dtor.i557:                                   ; preds = %lookup_desc.i553
  %dtorp.i558 = getelementptr inbounds nuw i8, ptr %desc.i556, i64 16
  %dtor.i559 = load ptr, ptr %dtorp.i558, align 8
  %453 = icmp eq ptr %dtor.i559, null
  br i1 %453, label %skip_dtor.i552, label %call_dtor.i560

call_dtor.i560:                                   ; preds = %read_dtor.i557
  tail call void %dtor.i559(ptr nonnull %447)
  br label %skip_dtor.i552

skip_dtor.i552:                                   ; preds = %call_dtor.i560, %read_dtor.i557, %lookup_desc.i553, %do_free.i549
  tail call void @bucle_pool_free(ptr %hdr.i546)
  br label %dispose.done3

dispose.done3:                                    ; preds = %skip_dtor.i552, %do_release.i545, %bucle_arc_release.exit544, %bucle_arc_release.exit493
  tail call void @bucle_pool_free(ptr %421)
  %454 = load ptr, ptr @__bucle.src.1.r, align 16
  %455 = icmp eq ptr %454, null
  br i1 %455, label %bucle_arc_release.exit578, label %do_release.i562

do_release.i562:                                  ; preds = %dispose.done3
  %hdr.i563 = getelementptr i8, ptr %454, i64 -16
  %rc.i564 = load i64, ptr %hdr.i563, align 4
  %rc1.i565 = add i64 %rc.i564, -1
  store i64 %rc1.i565, ptr %hdr.i563, align 4
  %456 = icmp eq i64 %rc1.i565, 0
  br i1 %456, label %do_free.i566, label %bucle_arc_release.exit578

do_free.i566:                                     ; preds = %do_release.i562
  %tidp.i567 = getelementptr i8, ptr %454, i64 -8
  %tid.i568 = load i32, ptr %tidp.i567, align 4
  %457 = add i32 %tid.i568, -1
  %458 = icmp ult i32 %457, 63
  br i1 %458, label %lookup_desc.i570, label %skip_dtor.i569

lookup_desc.i570:                                 ; preds = %do_free.i566
  %idx.i571 = zext nneg i32 %tid.i568 to i64
  %slot.i572 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i571
  %desc.i573 = load ptr, ptr %slot.i572, align 8
  %459 = icmp eq ptr %desc.i573, null
  br i1 %459, label %skip_dtor.i569, label %read_dtor.i574

read_dtor.i574:                                   ; preds = %lookup_desc.i570
  %dtorp.i575 = getelementptr inbounds nuw i8, ptr %desc.i573, i64 16
  %dtor.i576 = load ptr, ptr %dtorp.i575, align 8
  %460 = icmp eq ptr %dtor.i576, null
  br i1 %460, label %skip_dtor.i569, label %call_dtor.i577

call_dtor.i577:                                   ; preds = %read_dtor.i574
  tail call void %dtor.i576(ptr nonnull %454)
  br label %skip_dtor.i569

skip_dtor.i569:                                   ; preds = %call_dtor.i577, %read_dtor.i574, %lookup_desc.i570, %do_free.i566
  tail call void @bucle_pool_free(ptr %hdr.i563)
  br label %bucle_arc_release.exit578

bucle_arc_release.exit578:                        ; preds = %dispose.done3, %do_release.i562, %skip_dtor.i569
  %461 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 24), align 8
  %462 = icmp eq ptr %461, null
  br i1 %462, label %bucle_arc_release.exit595, label %do_release.i579

do_release.i579:                                  ; preds = %bucle_arc_release.exit578
  %hdr.i580 = getelementptr i8, ptr %461, i64 -16
  %rc.i581 = load i64, ptr %hdr.i580, align 4
  %rc1.i582 = add i64 %rc.i581, -1
  store i64 %rc1.i582, ptr %hdr.i580, align 4
  %463 = icmp eq i64 %rc1.i582, 0
  br i1 %463, label %do_free.i583, label %bucle_arc_release.exit595

do_free.i583:                                     ; preds = %do_release.i579
  %tidp.i584 = getelementptr i8, ptr %461, i64 -8
  %tid.i585 = load i32, ptr %tidp.i584, align 4
  %464 = add i32 %tid.i585, -1
  %465 = icmp ult i32 %464, 63
  br i1 %465, label %lookup_desc.i587, label %skip_dtor.i586

lookup_desc.i587:                                 ; preds = %do_free.i583
  %idx.i588 = zext nneg i32 %tid.i585 to i64
  %slot.i589 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i588
  %desc.i590 = load ptr, ptr %slot.i589, align 8
  %466 = icmp eq ptr %desc.i590, null
  br i1 %466, label %skip_dtor.i586, label %read_dtor.i591

read_dtor.i591:                                   ; preds = %lookup_desc.i587
  %dtorp.i592 = getelementptr inbounds nuw i8, ptr %desc.i590, i64 16
  %dtor.i593 = load ptr, ptr %dtorp.i592, align 8
  %467 = icmp eq ptr %dtor.i593, null
  br i1 %467, label %skip_dtor.i586, label %call_dtor.i594

call_dtor.i594:                                   ; preds = %read_dtor.i591
  tail call void %dtor.i593(ptr nonnull %461)
  br label %skip_dtor.i586

skip_dtor.i586:                                   ; preds = %call_dtor.i594, %read_dtor.i591, %lookup_desc.i587, %do_free.i583
  tail call void @bucle_pool_free(ptr %hdr.i580)
  br label %bucle_arc_release.exit595

bucle_arc_release.exit595:                        ; preds = %bucle_arc_release.exit578, %do_release.i579, %skip_dtor.i586
  %468 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 32), align 16
  %469 = icmp eq ptr %468, null
  br i1 %469, label %bucle_arc_release.exit612, label %do_release.i596

do_release.i596:                                  ; preds = %bucle_arc_release.exit595
  %hdr.i597 = getelementptr i8, ptr %468, i64 -16
  %rc.i598 = load i64, ptr %hdr.i597, align 4
  %rc1.i599 = add i64 %rc.i598, -1
  store i64 %rc1.i599, ptr %hdr.i597, align 4
  %470 = icmp eq i64 %rc1.i599, 0
  br i1 %470, label %do_free.i600, label %bucle_arc_release.exit612

do_free.i600:                                     ; preds = %do_release.i596
  %tidp.i601 = getelementptr i8, ptr %468, i64 -8
  %tid.i602 = load i32, ptr %tidp.i601, align 4
  %471 = add i32 %tid.i602, -1
  %472 = icmp ult i32 %471, 63
  br i1 %472, label %lookup_desc.i604, label %skip_dtor.i603

lookup_desc.i604:                                 ; preds = %do_free.i600
  %idx.i605 = zext nneg i32 %tid.i602 to i64
  %slot.i606 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i605
  %desc.i607 = load ptr, ptr %slot.i606, align 8
  %473 = icmp eq ptr %desc.i607, null
  br i1 %473, label %skip_dtor.i603, label %read_dtor.i608

read_dtor.i608:                                   ; preds = %lookup_desc.i604
  %dtorp.i609 = getelementptr inbounds nuw i8, ptr %desc.i607, i64 16
  %dtor.i610 = load ptr, ptr %dtorp.i609, align 8
  %474 = icmp eq ptr %dtor.i610, null
  br i1 %474, label %skip_dtor.i603, label %call_dtor.i611

call_dtor.i611:                                   ; preds = %read_dtor.i608
  tail call void %dtor.i610(ptr nonnull %468)
  br label %skip_dtor.i603

skip_dtor.i603:                                   ; preds = %call_dtor.i611, %read_dtor.i608, %lookup_desc.i604, %do_free.i600
  tail call void @bucle_pool_free(ptr %hdr.i597)
  br label %bucle_arc_release.exit612

bucle_arc_release.exit612:                        ; preds = %bucle_arc_release.exit595, %do_release.i596, %skip_dtor.i603
  %475 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 40), align 8
  %476 = icmp eq ptr %475, null
  br i1 %476, label %bucle_arc_release.exit629, label %do_release.i613

do_release.i613:                                  ; preds = %bucle_arc_release.exit612
  %hdr.i614 = getelementptr i8, ptr %475, i64 -16
  %rc.i615 = load i64, ptr %hdr.i614, align 4
  %rc1.i616 = add i64 %rc.i615, -1
  store i64 %rc1.i616, ptr %hdr.i614, align 4
  %477 = icmp eq i64 %rc1.i616, 0
  br i1 %477, label %do_free.i617, label %bucle_arc_release.exit629

do_free.i617:                                     ; preds = %do_release.i613
  %tidp.i618 = getelementptr i8, ptr %475, i64 -8
  %tid.i619 = load i32, ptr %tidp.i618, align 4
  %478 = add i32 %tid.i619, -1
  %479 = icmp ult i32 %478, 63
  br i1 %479, label %lookup_desc.i621, label %skip_dtor.i620

lookup_desc.i621:                                 ; preds = %do_free.i617
  %idx.i622 = zext nneg i32 %tid.i619 to i64
  %slot.i623 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i622
  %desc.i624 = load ptr, ptr %slot.i623, align 8
  %480 = icmp eq ptr %desc.i624, null
  br i1 %480, label %skip_dtor.i620, label %read_dtor.i625

read_dtor.i625:                                   ; preds = %lookup_desc.i621
  %dtorp.i626 = getelementptr inbounds nuw i8, ptr %desc.i624, i64 16
  %dtor.i627 = load ptr, ptr %dtorp.i626, align 8
  %481 = icmp eq ptr %dtor.i627, null
  br i1 %481, label %skip_dtor.i620, label %call_dtor.i628

call_dtor.i628:                                   ; preds = %read_dtor.i625
  tail call void %dtor.i627(ptr nonnull %475)
  br label %skip_dtor.i620

skip_dtor.i620:                                   ; preds = %call_dtor.i628, %read_dtor.i625, %lookup_desc.i621, %do_free.i617
  tail call void @bucle_pool_free(ptr %hdr.i614)
  br label %bucle_arc_release.exit629

bucle_arc_release.exit629:                        ; preds = %bucle_arc_release.exit612, %do_release.i613, %skip_dtor.i620
  %482 = load ptr, ptr @__bucle.src.1.s, align 8
  %483 = icmp eq ptr %482, null
  br i1 %483, label %bucle_arc_release.exit646, label %do_release.i630

do_release.i630:                                  ; preds = %bucle_arc_release.exit629
  %hdr.i631 = getelementptr i8, ptr %482, i64 -16
  %rc.i632 = load i64, ptr %hdr.i631, align 4
  %rc1.i633 = add i64 %rc.i632, -1
  store i64 %rc1.i633, ptr %hdr.i631, align 4
  %484 = icmp eq i64 %rc1.i633, 0
  br i1 %484, label %do_free.i634, label %bucle_arc_release.exit646

do_free.i634:                                     ; preds = %do_release.i630
  %tidp.i635 = getelementptr i8, ptr %482, i64 -8
  %tid.i636 = load i32, ptr %tidp.i635, align 4
  %485 = add i32 %tid.i636, -1
  %486 = icmp ult i32 %485, 63
  br i1 %486, label %lookup_desc.i638, label %skip_dtor.i637

lookup_desc.i638:                                 ; preds = %do_free.i634
  %idx.i639 = zext nneg i32 %tid.i636 to i64
  %slot.i640 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i639
  %desc.i641 = load ptr, ptr %slot.i640, align 8
  %487 = icmp eq ptr %desc.i641, null
  br i1 %487, label %skip_dtor.i637, label %read_dtor.i642

read_dtor.i642:                                   ; preds = %lookup_desc.i638
  %dtorp.i643 = getelementptr inbounds nuw i8, ptr %desc.i641, i64 16
  %dtor.i644 = load ptr, ptr %dtorp.i643, align 8
  %488 = icmp eq ptr %dtor.i644, null
  br i1 %488, label %skip_dtor.i637, label %call_dtor.i645

call_dtor.i645:                                   ; preds = %read_dtor.i642
  tail call void %dtor.i644(ptr nonnull %482)
  br label %skip_dtor.i637

skip_dtor.i637:                                   ; preds = %call_dtor.i645, %read_dtor.i642, %lookup_desc.i638, %do_free.i634
  tail call void @bucle_pool_free(ptr %hdr.i631)
  br label %bucle_arc_release.exit646

bucle_arc_release.exit646:                        ; preds = %bucle_arc_release.exit629, %do_release.i630, %skip_dtor.i637
  ret i32 0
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

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #3

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define ptr @bucle_arc_retain(ptr returned captures(address_is_null, ret: address, provenance) %0) local_unnamed_addr #4 {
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
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #5

; Function Attrs: mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite)
declare void @free(ptr allocptr noundef captures(none)) local_unnamed_addr #6

; Function Attrs: mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define internal void @pascal_string_arc_destructor(ptr noundef readonly captures(address) %0) #7 {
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

; Function Attrs: nofree nounwind uwtable
define dso_local void @pascal_strings_init() local_unnamed_addr #8 {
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
define dso_local range(i32 0, 64) i32 @bucle_arc_register_type(ptr noundef %0) local_unnamed_addr #8 {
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
define internal fastcc nonnull ptr @pascal_string_alloc(i64 noundef %0) unnamed_addr #8 {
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
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str, i64 noundef %0) #23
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #23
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
define dso_local noalias ptr @bucle_arc_alloc_sized(i32 noundef %0, i64 noundef %1) local_unnamed_addr #9 {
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
define dso_local noundef nonnull ptr @pascal_string_from_literal(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #10 {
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

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umax.i64(i64, i64) #11

; Function Attrs: mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @realloc(ptr allocptr noundef captures(none), i64 noundef) local_unnamed_addr #12

; Function Attrs: nofree nounwind uwtable
define dso_local nonnull ptr @pascal_string_concat(ptr noundef readonly captures(address_is_null) %0, ptr noundef readonly captures(address_is_null) %1) local_unnamed_addr #10 {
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
define dso_local void @write_cstr(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #10 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %6, label %3

3:                                                ; preds = %1
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %5 = load ptr, ptr %4, align 8, !tbaa !16
  br label %6

6:                                                ; preds = %1, %3
  %7 = phi ptr [ %5, %3 ], [ @kPascalEmptyStringData, %1 ]
  %8 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.20, ptr noundef %7) #23
  ret void
}

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #13

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #14 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.20, ptr noundef nonnull @.str.9) #23
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.20, ptr noundef %0) #23
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #24
  unreachable
}

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #15

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #14 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.20, ptr noundef nonnull @.str.2.18) #23
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.20, ptr noundef %0) #23
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.20, ptr noundef nonnull @.str.3) #23
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %1) #23
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.29)
  tail call void @exit(i32 noundef 1) #24
  unreachable
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias ptr @bucle_pool_malloc(i64 noundef %0) local_unnamed_addr #16 {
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
  %52 = tail call dereferenceable_or_null(65536) ptr @malloc(i64 noundef 65536) #25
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
  %91 = tail call ptr @malloc(i64 noundef range(i64 273, 0) %90) #25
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
define dso_local void @bucle_pool_free(ptr allocptr noundef %0) local_unnamed_addr #17 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %64, label %3

3:                                                ; preds = %1
  %4 = getelementptr inbounds i8, ptr %0, i64 -8
  %5 = load i64, ptr %4, align 8, !tbaa !40
  %6 = icmp eq i64 %5, 5498700876338124098
  br i1 %6, label %8, label %7, !prof !41

7:                                                ; preds = %3
  tail call fastcc void @pool_foreign_block(ptr noundef nonnull @.str.16) #26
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
define internal fastcc void @pool_foreign_block(ptr noundef %0) unnamed_addr #18 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.20, ptr noundef nonnull @.str.2.18) #23
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.20, ptr noundef %0) #23
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.30)
  tail call void @exit(i32 noundef 1) #24
  unreachable
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias ptr @bucle_pool_calloc(i64 noundef %0, i64 noundef %1) local_unnamed_addr #19 {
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
  %18 = tail call ptr @calloc(i64 noundef 1, i64 noundef range(i64 273, 0) %17) #27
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
declare dso_local noalias noundef ptr @calloc(i64 noundef, i64 noundef) local_unnamed_addr #20

; Function Attrs: nounwind allockind("realloc") allocsize(1) uwtable
define dso_local noalias ptr @bucle_pool_realloc(ptr allocptr noundef %0, i64 noundef %1) local_unnamed_addr #21 {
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
  tail call fastcc void @pool_foreign_block(ptr noundef nonnull @.str.1.17) #26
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
  %22 = tail call ptr @realloc(ptr noundef nonnull %12, i64 noundef range(i64 17, 0) %21) #28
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
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #22

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #22

attributes #0 = { uwtable }
attributes #1 = { nofree nounwind uwtable }
attributes #2 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" }
attributes #3 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #4 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable }
attributes #5 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #6 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" }
attributes #7 = { mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #8 = { nofree nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #9 = { mustprogress nofree nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #10 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #11 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #12 = { mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #13 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #14 = { cold nofree noreturn nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #15 = { nofree noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #16 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(readwrite, target_mem0: none, target_mem1: none) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #17 = { nounwind allockind("free") uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #18 = { cold nofree noinline noreturn nounwind optsize uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #19 = { mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(readwrite, target_mem0: none, target_mem1: none) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #20 = { mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #21 = { nounwind allockind("realloc") allocsize(1) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #22 = { nofree nounwind }
attributes #23 = { nounwind }
attributes #24 = { cold noreturn nounwind }
attributes #25 = { allocsize(0) }
attributes #26 = { cold noreturn }
attributes #27 = { allocsize(0,1) }
attributes #28 = { allocsize(1) }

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
