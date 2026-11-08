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
@.str.2.11 = private unnamed_addr constant [17 x i8] c"runtime error: '\00", align 1
@.str.3 = private unnamed_addr constant [15 x i8] c"' cannot hold \00", align 1
@.str.5 = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@.fmt.i64 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat
@.bucle_arc_site = private unnamed_addr constant [18 x i8] c"ARC type registry\00", align 1
@str = private unnamed_addr constant [2 x i8] c"'\00", align 1
@str.16 = private unnamed_addr constant [10 x i8] c" elements\00", align 1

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
  %calloc = tail call dereferenceable_or_null(48) ptr @calloc(i64 1, i64 48)
  %6 = icmp eq ptr %calloc, null
  br i1 %6, label %oom.err0, label %oom.ok1

oom.err0:                                         ; preds = %pascal_strings_init.exit
  tail call void @bucle_rt_out_of_memory(ptr nonnull @.str.lit.8)
  unreachable

oom.ok1:                                          ; preds = %pascal_strings_init.exit
  store ptr %calloc, ptr @__bucle.src.1.p, align 8
  %7 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 5)
  %8 = getelementptr inbounds nuw i8, ptr %7, i64 16
  %9 = load ptr, ptr %8, align 8, !tbaa !14
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(5) %9, ptr noundef nonnull align 1 dereferenceable(5) @.str.lit.11, i64 5, i1 false)
  %10 = load ptr, ptr %8, align 8, !tbaa !14
  %11 = getelementptr inbounds nuw i8, ptr %10, i64 5
  store i8 0, ptr %11, align 1, !tbaa !19
  store i64 5, ptr %7, align 8, !tbaa !20
  %12 = load ptr, ptr @__bucle.src.1.p, align 8
  %hdr.i = getelementptr i8, ptr %7, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 8
  %13 = add i64 %rc.i, 1
  store i64 %13, ptr %hdr.i, align 8
  %14 = load ptr, ptr %12, align 8
  %15 = icmp eq ptr %14, null
  br i1 %15, label %bucle_arc_release.exit, label %do_release.i

do_release.i:                                     ; preds = %oom.ok1
  %hdr.i2 = getelementptr i8, ptr %14, i64 -16
  %rc.i3 = load i64, ptr %hdr.i2, align 4
  %rc1.i = add i64 %rc.i3, -1
  store i64 %rc1.i, ptr %hdr.i2, align 4
  %16 = icmp eq i64 %rc1.i, 0
  br i1 %16, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %do_release.i
  %tidp.i = getelementptr i8, ptr %14, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %17 = add i32 %tid.i, -1
  %18 = icmp ult i32 %17, 63
  br i1 %18, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %19 = icmp eq ptr %desc.i, null
  br i1 %19, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %20 = icmp eq ptr %dtor.i, null
  br i1 %20, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %14)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @free(ptr %hdr.i2)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %oom.ok1, %do_release.i, %skip_dtor.i
  store ptr %7, ptr %12, align 8
  %rc.i6 = load i64, ptr %hdr.i, align 4
  %rc1.i7 = add i64 %rc.i6, -1
  store i64 %rc1.i7, ptr %hdr.i, align 4
  %21 = icmp eq i64 %rc1.i7, 0
  br i1 %21, label %do_free.i8, label %bucle_arc_release.exit20

do_free.i8:                                       ; preds = %bucle_arc_release.exit
  %tidp.i9 = getelementptr i8, ptr %7, i64 -8
  %tid.i10 = load i32, ptr %tidp.i9, align 4
  %22 = add i32 %tid.i10, -1
  %23 = icmp ult i32 %22, 63
  br i1 %23, label %lookup_desc.i12, label %skip_dtor.i11

lookup_desc.i12:                                  ; preds = %do_free.i8
  %idx.i13 = zext nneg i32 %tid.i10 to i64
  %slot.i14 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i13
  %desc.i15 = load ptr, ptr %slot.i14, align 8
  %24 = icmp eq ptr %desc.i15, null
  br i1 %24, label %skip_dtor.i11, label %read_dtor.i16

read_dtor.i16:                                    ; preds = %lookup_desc.i12
  %dtorp.i17 = getelementptr inbounds nuw i8, ptr %desc.i15, i64 16
  %dtor.i18 = load ptr, ptr %dtorp.i17, align 8
  %25 = icmp eq ptr %dtor.i18, null
  br i1 %25, label %skip_dtor.i11, label %call_dtor.i19

call_dtor.i19:                                    ; preds = %read_dtor.i16
  tail call void %dtor.i18(ptr nonnull %7)
  br label %skip_dtor.i11

skip_dtor.i11:                                    ; preds = %call_dtor.i19, %read_dtor.i16, %lookup_desc.i12, %do_free.i8
  tail call void @free(ptr %hdr.i)
  br label %bucle_arc_release.exit20

bucle_arc_release.exit20:                         ; preds = %bucle_arc_release.exit, %skip_dtor.i11
  %26 = load ptr, ptr @__bucle.src.1.p, align 8
  %27 = getelementptr inbounds nuw i8, ptr %26, i64 8
  store i64 3, ptr %27, align 4
  %28 = getelementptr inbounds nuw i8, ptr %26, i64 16
  store i64 10, ptr %28, align 4
  %29 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 5)
  %30 = getelementptr inbounds nuw i8, ptr %29, i64 16
  %31 = load ptr, ptr %30, align 8, !tbaa !14
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(5) %31, ptr noundef nonnull align 1 dereferenceable(5) @.str.lit.28, i64 5, i1 false)
  %32 = load ptr, ptr %30, align 8, !tbaa !14
  %33 = getelementptr inbounds nuw i8, ptr %32, i64 5
  store i8 0, ptr %33, align 1, !tbaa !19
  store i64 5, ptr %29, align 8, !tbaa !20
  %34 = load ptr, ptr @__bucle.src.1.p, align 8
  %35 = getelementptr inbounds nuw i8, ptr %34, i64 24
  %hdr.i21 = getelementptr i8, ptr %29, i64 -16
  %rc.i22 = load i64, ptr %hdr.i21, align 8
  %36 = add i64 %rc.i22, 1
  store i64 %36, ptr %hdr.i21, align 8
  %37 = load ptr, ptr %35, align 8
  %38 = icmp eq ptr %37, null
  br i1 %38, label %bucle_arc_release.exit39, label %do_release.i23

do_release.i23:                                   ; preds = %bucle_arc_release.exit20
  %hdr.i24 = getelementptr i8, ptr %37, i64 -16
  %rc.i25 = load i64, ptr %hdr.i24, align 4
  %rc1.i26 = add i64 %rc.i25, -1
  store i64 %rc1.i26, ptr %hdr.i24, align 4
  %39 = icmp eq i64 %rc1.i26, 0
  br i1 %39, label %do_free.i27, label %bucle_arc_release.exit39

do_free.i27:                                      ; preds = %do_release.i23
  %tidp.i28 = getelementptr i8, ptr %37, i64 -8
  %tid.i29 = load i32, ptr %tidp.i28, align 4
  %40 = add i32 %tid.i29, -1
  %41 = icmp ult i32 %40, 63
  br i1 %41, label %lookup_desc.i31, label %skip_dtor.i30

lookup_desc.i31:                                  ; preds = %do_free.i27
  %idx.i32 = zext nneg i32 %tid.i29 to i64
  %slot.i33 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i32
  %desc.i34 = load ptr, ptr %slot.i33, align 8
  %42 = icmp eq ptr %desc.i34, null
  br i1 %42, label %skip_dtor.i30, label %read_dtor.i35

read_dtor.i35:                                    ; preds = %lookup_desc.i31
  %dtorp.i36 = getelementptr inbounds nuw i8, ptr %desc.i34, i64 16
  %dtor.i37 = load ptr, ptr %dtorp.i36, align 8
  %43 = icmp eq ptr %dtor.i37, null
  br i1 %43, label %skip_dtor.i30, label %call_dtor.i38

call_dtor.i38:                                    ; preds = %read_dtor.i35
  tail call void %dtor.i37(ptr nonnull %37)
  br label %skip_dtor.i30

skip_dtor.i30:                                    ; preds = %call_dtor.i38, %read_dtor.i35, %lookup_desc.i31, %do_free.i27
  tail call void @free(ptr %hdr.i24)
  br label %bucle_arc_release.exit39

bucle_arc_release.exit39:                         ; preds = %bucle_arc_release.exit20, %do_release.i23, %skip_dtor.i30
  store ptr %29, ptr %35, align 8
  %rc.i42 = load i64, ptr %hdr.i21, align 4
  %rc1.i43 = add i64 %rc.i42, -1
  store i64 %rc1.i43, ptr %hdr.i21, align 4
  %44 = icmp eq i64 %rc1.i43, 0
  br i1 %44, label %do_free.i44, label %bucle_arc_release.exit56

do_free.i44:                                      ; preds = %bucle_arc_release.exit39
  %tidp.i45 = getelementptr i8, ptr %29, i64 -8
  %tid.i46 = load i32, ptr %tidp.i45, align 4
  %45 = add i32 %tid.i46, -1
  %46 = icmp ult i32 %45, 63
  br i1 %46, label %lookup_desc.i48, label %skip_dtor.i47

lookup_desc.i48:                                  ; preds = %do_free.i44
  %idx.i49 = zext nneg i32 %tid.i46 to i64
  %slot.i50 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i49
  %desc.i51 = load ptr, ptr %slot.i50, align 8
  %47 = icmp eq ptr %desc.i51, null
  br i1 %47, label %skip_dtor.i47, label %read_dtor.i52

read_dtor.i52:                                    ; preds = %lookup_desc.i48
  %dtorp.i53 = getelementptr inbounds nuw i8, ptr %desc.i51, i64 16
  %dtor.i54 = load ptr, ptr %dtorp.i53, align 8
  %48 = icmp eq ptr %dtor.i54, null
  br i1 %48, label %skip_dtor.i47, label %call_dtor.i55

call_dtor.i55:                                    ; preds = %read_dtor.i52
  tail call void %dtor.i54(ptr nonnull %29)
  br label %skip_dtor.i47

skip_dtor.i47:                                    ; preds = %call_dtor.i55, %read_dtor.i52, %lookup_desc.i48, %do_free.i44
  tail call void @free(ptr %hdr.i21)
  br label %bucle_arc_release.exit56

bucle_arc_release.exit56:                         ; preds = %bucle_arc_release.exit39, %skip_dtor.i47
  %49 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 2)
  %50 = getelementptr inbounds nuw i8, ptr %49, i64 16
  %51 = load ptr, ptr %50, align 8, !tbaa !14
  store i16 12654, ptr %51, align 1
  %52 = load ptr, ptr %50, align 8, !tbaa !14
  %53 = getelementptr inbounds nuw i8, ptr %52, i64 2
  store i8 0, ptr %53, align 1, !tbaa !19
  store i64 2, ptr %49, align 8, !tbaa !20
  %54 = load ptr, ptr @__bucle.src.1.p, align 8
  %55 = getelementptr inbounds nuw i8, ptr %54, i64 32
  %hdr.i57 = getelementptr i8, ptr %49, i64 -16
  %rc.i58 = load i64, ptr %hdr.i57, align 8
  %56 = add i64 %rc.i58, 1
  store i64 %56, ptr %hdr.i57, align 8
  %57 = load ptr, ptr %55, align 8
  %58 = icmp eq ptr %57, null
  br i1 %58, label %bucle_arc_release.exit75, label %do_release.i59

do_release.i59:                                   ; preds = %bucle_arc_release.exit56
  %hdr.i60 = getelementptr i8, ptr %57, i64 -16
  %rc.i61 = load i64, ptr %hdr.i60, align 4
  %rc1.i62 = add i64 %rc.i61, -1
  store i64 %rc1.i62, ptr %hdr.i60, align 4
  %59 = icmp eq i64 %rc1.i62, 0
  br i1 %59, label %do_free.i63, label %bucle_arc_release.exit75

do_free.i63:                                      ; preds = %do_release.i59
  %tidp.i64 = getelementptr i8, ptr %57, i64 -8
  %tid.i65 = load i32, ptr %tidp.i64, align 4
  %60 = add i32 %tid.i65, -1
  %61 = icmp ult i32 %60, 63
  br i1 %61, label %lookup_desc.i67, label %skip_dtor.i66

lookup_desc.i67:                                  ; preds = %do_free.i63
  %idx.i68 = zext nneg i32 %tid.i65 to i64
  %slot.i69 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i68
  %desc.i70 = load ptr, ptr %slot.i69, align 8
  %62 = icmp eq ptr %desc.i70, null
  br i1 %62, label %skip_dtor.i66, label %read_dtor.i71

read_dtor.i71:                                    ; preds = %lookup_desc.i67
  %dtorp.i72 = getelementptr inbounds nuw i8, ptr %desc.i70, i64 16
  %dtor.i73 = load ptr, ptr %dtorp.i72, align 8
  %63 = icmp eq ptr %dtor.i73, null
  br i1 %63, label %skip_dtor.i66, label %call_dtor.i74

call_dtor.i74:                                    ; preds = %read_dtor.i71
  tail call void %dtor.i73(ptr nonnull %57)
  br label %skip_dtor.i66

skip_dtor.i66:                                    ; preds = %call_dtor.i74, %read_dtor.i71, %lookup_desc.i67, %do_free.i63
  tail call void @free(ptr %hdr.i60)
  br label %bucle_arc_release.exit75

bucle_arc_release.exit75:                         ; preds = %bucle_arc_release.exit56, %do_release.i59, %skip_dtor.i66
  store ptr %49, ptr %55, align 8
  %rc.i78 = load i64, ptr %hdr.i57, align 4
  %rc1.i79 = add i64 %rc.i78, -1
  store i64 %rc1.i79, ptr %hdr.i57, align 4
  %64 = icmp eq i64 %rc1.i79, 0
  br i1 %64, label %do_free.i80, label %bucle_arc_release.exit92

do_free.i80:                                      ; preds = %bucle_arc_release.exit75
  %tidp.i81 = getelementptr i8, ptr %49, i64 -8
  %tid.i82 = load i32, ptr %tidp.i81, align 4
  %65 = add i32 %tid.i82, -1
  %66 = icmp ult i32 %65, 63
  br i1 %66, label %lookup_desc.i84, label %skip_dtor.i83

lookup_desc.i84:                                  ; preds = %do_free.i80
  %idx.i85 = zext nneg i32 %tid.i82 to i64
  %slot.i86 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i85
  %desc.i87 = load ptr, ptr %slot.i86, align 8
  %67 = icmp eq ptr %desc.i87, null
  br i1 %67, label %skip_dtor.i83, label %read_dtor.i88

read_dtor.i88:                                    ; preds = %lookup_desc.i84
  %dtorp.i89 = getelementptr inbounds nuw i8, ptr %desc.i87, i64 16
  %dtor.i90 = load ptr, ptr %dtorp.i89, align 8
  %68 = icmp eq ptr %dtor.i90, null
  br i1 %68, label %skip_dtor.i83, label %call_dtor.i91

call_dtor.i91:                                    ; preds = %read_dtor.i88
  tail call void %dtor.i90(ptr nonnull %49)
  br label %skip_dtor.i83

skip_dtor.i83:                                    ; preds = %call_dtor.i91, %read_dtor.i88, %lookup_desc.i84, %do_free.i80
  tail call void @free(ptr %hdr.i57)
  br label %bucle_arc_release.exit92

bucle_arc_release.exit92:                         ; preds = %bucle_arc_release.exit75, %skip_dtor.i83
  %69 = load ptr, ptr @__bucle.src.1.p, align 8
  %70 = load ptr, ptr %69, align 8
  %71 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %72 = getelementptr inbounds nuw i8, ptr %71, i64 16
  %73 = load ptr, ptr %72, align 8, !tbaa !14
  store i8 45, ptr %73, align 1
  %74 = load ptr, ptr %72, align 8, !tbaa !14
  %75 = getelementptr inbounds nuw i8, ptr %74, i64 1
  store i8 0, ptr %75, align 1, !tbaa !19
  store i64 1, ptr %71, align 8, !tbaa !20
  %76 = icmp eq ptr %70, null
  br i1 %76, label %.thread, label %78

.thread:                                          ; preds = %bucle_arc_release.exit92
  %77 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  br label %pascal_string_concat.exit

78:                                               ; preds = %bucle_arc_release.exit92
  %79 = load i64, ptr %70, align 8, !tbaa !20
  %80 = add i64 %79, 1
  %81 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %80)
  %82 = getelementptr inbounds nuw i8, ptr %70, i64 16
  %83 = load ptr, ptr %82, align 8, !tbaa !14
  br label %pascal_string_concat.exit

pascal_string_concat.exit:                        ; preds = %.thread, %78
  %84 = phi ptr [ %81, %78 ], [ %77, %.thread ]
  %85 = phi i64 [ %80, %78 ], [ 1, %.thread ]
  %86 = phi i64 [ %79, %78 ], [ 0, %.thread ]
  %87 = phi ptr [ %83, %78 ], [ @kPascalEmptyStringData, %.thread ]
  %88 = getelementptr inbounds nuw i8, ptr %84, i64 16
  %89 = load ptr, ptr %88, align 8, !tbaa !14
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %89, ptr align 1 %87, i64 %86, i1 false)
  %90 = load ptr, ptr %88, align 8, !tbaa !14
  %91 = load ptr, ptr %72, align 8, !tbaa !14
  %92 = getelementptr inbounds i8, ptr %90, i64 %86
  %93 = load i8, ptr %91, align 1
  store i8 %93, ptr %92, align 1
  %94 = load ptr, ptr %88, align 8, !tbaa !14
  %95 = getelementptr inbounds i8, ptr %94, i64 %85
  store i8 0, ptr %95, align 1, !tbaa !19
  store i64 %85, ptr %84, align 8, !tbaa !20
  %96 = load ptr, ptr @__bucle.src.1.p, align 8
  %97 = getelementptr inbounds nuw i8, ptr %96, i64 32
  %98 = load ptr, ptr %97, align 8
  %99 = icmp eq ptr %98, null
  br i1 %99, label %102, label %100

100:                                              ; preds = %pascal_string_concat.exit
  %101 = load i64, ptr %98, align 8, !tbaa !20
  br label %102

102:                                              ; preds = %100, %pascal_string_concat.exit
  %103 = phi i64 [ %101, %100 ], [ 0, %pascal_string_concat.exit ]
  %104 = add i64 %103, %85
  %105 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %104)
  %106 = getelementptr inbounds nuw i8, ptr %105, i64 16
  %107 = load ptr, ptr %106, align 8, !tbaa !14
  %108 = load ptr, ptr %88, align 8, !tbaa !14
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %107, ptr align 1 %108, i64 %85, i1 false)
  %109 = load ptr, ptr %106, align 8, !tbaa !14
  br i1 %99, label %pascal_string_concat.exit93, label %110

110:                                              ; preds = %102
  %111 = getelementptr inbounds nuw i8, ptr %98, i64 16
  %112 = load ptr, ptr %111, align 8, !tbaa !14
  br label %pascal_string_concat.exit93

pascal_string_concat.exit93:                      ; preds = %102, %110
  %113 = phi ptr [ %112, %110 ], [ @kPascalEmptyStringData, %102 ]
  %114 = getelementptr inbounds i8, ptr %109, i64 %85
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %114, ptr align 1 %113, i64 %103, i1 false)
  %115 = load ptr, ptr %106, align 8, !tbaa !14
  %116 = getelementptr inbounds i8, ptr %115, i64 %104
  store i8 0, ptr %116, align 1, !tbaa !19
  store i64 %104, ptr %105, align 8, !tbaa !20
  %117 = load ptr, ptr @__bucle.src.1.p, align 8
  %118 = getelementptr inbounds nuw i8, ptr %117, i64 40
  %hdr.i94 = getelementptr i8, ptr %105, i64 -16
  %rc.i95 = load i64, ptr %hdr.i94, align 8
  %119 = add i64 %rc.i95, 1
  store i64 %119, ptr %hdr.i94, align 8
  %120 = load ptr, ptr %118, align 8
  %121 = icmp eq ptr %120, null
  br i1 %121, label %bucle_arc_release.exit112, label %do_release.i96

do_release.i96:                                   ; preds = %pascal_string_concat.exit93
  %hdr.i97 = getelementptr i8, ptr %120, i64 -16
  %rc.i98 = load i64, ptr %hdr.i97, align 4
  %rc1.i99 = add i64 %rc.i98, -1
  store i64 %rc1.i99, ptr %hdr.i97, align 4
  %122 = icmp eq i64 %rc1.i99, 0
  br i1 %122, label %do_free.i100, label %bucle_arc_release.exit112

do_free.i100:                                     ; preds = %do_release.i96
  %tidp.i101 = getelementptr i8, ptr %120, i64 -8
  %tid.i102 = load i32, ptr %tidp.i101, align 4
  %123 = add i32 %tid.i102, -1
  %124 = icmp ult i32 %123, 63
  br i1 %124, label %lookup_desc.i104, label %skip_dtor.i103

lookup_desc.i104:                                 ; preds = %do_free.i100
  %idx.i105 = zext nneg i32 %tid.i102 to i64
  %slot.i106 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i105
  %desc.i107 = load ptr, ptr %slot.i106, align 8
  %125 = icmp eq ptr %desc.i107, null
  br i1 %125, label %skip_dtor.i103, label %read_dtor.i108

read_dtor.i108:                                   ; preds = %lookup_desc.i104
  %dtorp.i109 = getelementptr inbounds nuw i8, ptr %desc.i107, i64 16
  %dtor.i110 = load ptr, ptr %dtorp.i109, align 8
  %126 = icmp eq ptr %dtor.i110, null
  br i1 %126, label %skip_dtor.i103, label %call_dtor.i111

call_dtor.i111:                                   ; preds = %read_dtor.i108
  tail call void %dtor.i110(ptr nonnull %120)
  br label %skip_dtor.i103

skip_dtor.i103:                                   ; preds = %call_dtor.i111, %read_dtor.i108, %lookup_desc.i104, %do_free.i100
  tail call void @free(ptr %hdr.i97)
  br label %bucle_arc_release.exit112

bucle_arc_release.exit112:                        ; preds = %pascal_string_concat.exit93, %do_release.i96, %skip_dtor.i103
  store ptr %105, ptr %118, align 8
  %rc.i115 = load i64, ptr %hdr.i94, align 4
  %rc1.i116 = add i64 %rc.i115, -1
  store i64 %rc1.i116, ptr %hdr.i94, align 4
  %127 = icmp eq i64 %rc1.i116, 0
  br i1 %127, label %do_free.i117, label %bucle_arc_release.exit129

do_free.i117:                                     ; preds = %bucle_arc_release.exit112
  %tidp.i118 = getelementptr i8, ptr %105, i64 -8
  %tid.i119 = load i32, ptr %tidp.i118, align 4
  %128 = add i32 %tid.i119, -1
  %129 = icmp ult i32 %128, 63
  br i1 %129, label %lookup_desc.i121, label %skip_dtor.i120

lookup_desc.i121:                                 ; preds = %do_free.i117
  %idx.i122 = zext nneg i32 %tid.i119 to i64
  %slot.i123 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i122
  %desc.i124 = load ptr, ptr %slot.i123, align 8
  %130 = icmp eq ptr %desc.i124, null
  br i1 %130, label %skip_dtor.i120, label %read_dtor.i125

read_dtor.i125:                                   ; preds = %lookup_desc.i121
  %dtorp.i126 = getelementptr inbounds nuw i8, ptr %desc.i124, i64 16
  %dtor.i127 = load ptr, ptr %dtorp.i126, align 8
  %131 = icmp eq ptr %dtor.i127, null
  br i1 %131, label %skip_dtor.i120, label %call_dtor.i128

call_dtor.i128:                                   ; preds = %read_dtor.i125
  tail call void %dtor.i127(ptr nonnull %105)
  br label %skip_dtor.i120

skip_dtor.i120:                                   ; preds = %call_dtor.i128, %read_dtor.i125, %lookup_desc.i121, %do_free.i117
  tail call void @free(ptr %hdr.i94)
  br label %bucle_arc_release.exit129

bucle_arc_release.exit129:                        ; preds = %bucle_arc_release.exit112, %skip_dtor.i120
  %hdr.i131 = getelementptr i8, ptr %84, i64 -16
  %rc.i132 = load i64, ptr %hdr.i131, align 4
  %rc1.i133 = add i64 %rc.i132, -1
  store i64 %rc1.i133, ptr %hdr.i131, align 4
  %132 = icmp eq i64 %rc1.i133, 0
  br i1 %132, label %do_free.i134, label %bucle_arc_release.exit146

do_free.i134:                                     ; preds = %bucle_arc_release.exit129
  %tidp.i135 = getelementptr i8, ptr %84, i64 -8
  %tid.i136 = load i32, ptr %tidp.i135, align 4
  %133 = add i32 %tid.i136, -1
  %134 = icmp ult i32 %133, 63
  br i1 %134, label %lookup_desc.i138, label %skip_dtor.i137

lookup_desc.i138:                                 ; preds = %do_free.i134
  %idx.i139 = zext nneg i32 %tid.i136 to i64
  %slot.i140 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i139
  %desc.i141 = load ptr, ptr %slot.i140, align 8
  %135 = icmp eq ptr %desc.i141, null
  br i1 %135, label %skip_dtor.i137, label %read_dtor.i142

read_dtor.i142:                                   ; preds = %lookup_desc.i138
  %dtorp.i143 = getelementptr inbounds nuw i8, ptr %desc.i141, i64 16
  %dtor.i144 = load ptr, ptr %dtorp.i143, align 8
  %136 = icmp eq ptr %dtor.i144, null
  br i1 %136, label %skip_dtor.i137, label %call_dtor.i145

call_dtor.i145:                                   ; preds = %read_dtor.i142
  tail call void %dtor.i144(ptr nonnull %84)
  br label %skip_dtor.i137

skip_dtor.i137:                                   ; preds = %call_dtor.i145, %read_dtor.i142, %lookup_desc.i138, %do_free.i134
  tail call void @free(ptr %hdr.i131)
  br label %bucle_arc_release.exit146

bucle_arc_release.exit146:                        ; preds = %bucle_arc_release.exit129, %skip_dtor.i137
  %hdr.i148 = getelementptr i8, ptr %71, i64 -16
  %rc.i149 = load i64, ptr %hdr.i148, align 4
  %rc1.i150 = add i64 %rc.i149, -1
  store i64 %rc1.i150, ptr %hdr.i148, align 4
  %137 = icmp eq i64 %rc1.i150, 0
  br i1 %137, label %do_free.i151, label %bucle_arc_release.exit163

do_free.i151:                                     ; preds = %bucle_arc_release.exit146
  %tidp.i152 = getelementptr i8, ptr %71, i64 -8
  %tid.i153 = load i32, ptr %tidp.i152, align 4
  %138 = add i32 %tid.i153, -1
  %139 = icmp ult i32 %138, 63
  br i1 %139, label %lookup_desc.i155, label %skip_dtor.i154

lookup_desc.i155:                                 ; preds = %do_free.i151
  %idx.i156 = zext nneg i32 %tid.i153 to i64
  %slot.i157 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i156
  %desc.i158 = load ptr, ptr %slot.i157, align 8
  %140 = icmp eq ptr %desc.i158, null
  br i1 %140, label %skip_dtor.i154, label %read_dtor.i159

read_dtor.i159:                                   ; preds = %lookup_desc.i155
  %dtorp.i160 = getelementptr inbounds nuw i8, ptr %desc.i158, i64 16
  %dtor.i161 = load ptr, ptr %dtorp.i160, align 8
  %141 = icmp eq ptr %dtor.i161, null
  br i1 %141, label %skip_dtor.i154, label %call_dtor.i162

call_dtor.i162:                                   ; preds = %read_dtor.i159
  tail call void %dtor.i161(ptr nonnull %71)
  br label %skip_dtor.i154

skip_dtor.i154:                                   ; preds = %call_dtor.i162, %read_dtor.i159, %lookup_desc.i155, %do_free.i151
  tail call void @free(ptr %hdr.i148)
  br label %bucle_arc_release.exit163

bucle_arc_release.exit163:                        ; preds = %bucle_arc_release.exit146, %skip_dtor.i154
  %142 = load ptr, ptr @__bucle.src.1.p, align 8
  %143 = load ptr, ptr %142, align 8
  %144 = icmp eq ptr %143, null
  br i1 %144, label %write_cstr.exit, label %145

145:                                              ; preds = %bucle_arc_release.exit163
  %146 = getelementptr inbounds nuw i8, ptr %143, i64 16
  %147 = load ptr, ptr %146, align 8, !tbaa !14
  br label %write_cstr.exit

write_cstr.exit:                                  ; preds = %bucle_arc_release.exit163, %145
  %148 = phi ptr [ %147, %145 ], [ @kPascalEmptyStringData, %bucle_arc_release.exit163 ]
  %149 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %148) #16
  %150 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %151 = getelementptr inbounds nuw i8, ptr %150, i64 16
  %152 = load ptr, ptr %151, align 8, !tbaa !14
  store i8 32, ptr %152, align 1
  %153 = load ptr, ptr %151, align 8, !tbaa !14
  %154 = getelementptr inbounds nuw i8, ptr %153, i64 1
  store i8 0, ptr %154, align 1, !tbaa !19
  store i64 1, ptr %150, align 8, !tbaa !20
  %155 = load ptr, ptr %151, align 8, !tbaa !14
  %156 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %155) #16
  %157 = load ptr, ptr @__bucle.src.1.p, align 8
  %158 = getelementptr inbounds nuw i8, ptr %157, i64 8
  %159 = load i64, ptr %158, align 4
  %160 = add i64 %159, 1
  %161 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %160)
  %putchar.i = tail call i32 @putchar(i32 10)
  %hdr.i165 = getelementptr i8, ptr %150, i64 -16
  %rc.i166 = load i64, ptr %hdr.i165, align 8
  %rc1.i167 = add i64 %rc.i166, -1
  store i64 %rc1.i167, ptr %hdr.i165, align 8
  %162 = icmp eq i64 %rc1.i167, 0
  br i1 %162, label %do_free.i168, label %bucle_arc_release.exit180

do_free.i168:                                     ; preds = %write_cstr.exit
  %tidp.i169 = getelementptr i8, ptr %150, i64 -8
  %tid.i170 = load i32, ptr %tidp.i169, align 4
  %163 = add i32 %tid.i170, -1
  %164 = icmp ult i32 %163, 63
  br i1 %164, label %lookup_desc.i172, label %skip_dtor.i171

lookup_desc.i172:                                 ; preds = %do_free.i168
  %idx.i173 = zext nneg i32 %tid.i170 to i64
  %slot.i174 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i173
  %desc.i175 = load ptr, ptr %slot.i174, align 8
  %165 = icmp eq ptr %desc.i175, null
  br i1 %165, label %skip_dtor.i171, label %read_dtor.i176

read_dtor.i176:                                   ; preds = %lookup_desc.i172
  %dtorp.i177 = getelementptr inbounds nuw i8, ptr %desc.i175, i64 16
  %dtor.i178 = load ptr, ptr %dtorp.i177, align 8
  %166 = icmp eq ptr %dtor.i178, null
  br i1 %166, label %skip_dtor.i171, label %call_dtor.i179

call_dtor.i179:                                   ; preds = %read_dtor.i176
  tail call void %dtor.i178(ptr nonnull %150)
  br label %skip_dtor.i171

skip_dtor.i171:                                   ; preds = %call_dtor.i179, %read_dtor.i176, %lookup_desc.i172, %do_free.i168
  tail call void @free(ptr %hdr.i165)
  br label %bucle_arc_release.exit180

bucle_arc_release.exit180:                        ; preds = %write_cstr.exit, %skip_dtor.i171
  %167 = load ptr, ptr @__bucle.src.1.p, align 8
  %168 = getelementptr inbounds nuw i8, ptr %167, i64 16
  %169 = load i64, ptr %168, align 4
  %170 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %169)
  %171 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %172 = getelementptr inbounds nuw i8, ptr %171, i64 16
  %173 = load ptr, ptr %172, align 8, !tbaa !14
  store i8 32, ptr %173, align 1
  %174 = load ptr, ptr %172, align 8, !tbaa !14
  %175 = getelementptr inbounds nuw i8, ptr %174, i64 1
  store i8 0, ptr %175, align 1, !tbaa !19
  store i64 1, ptr %171, align 8, !tbaa !20
  %176 = load ptr, ptr %172, align 8, !tbaa !14
  %177 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %176) #16
  %178 = load ptr, ptr @__bucle.src.1.p, align 8
  %179 = getelementptr inbounds nuw i8, ptr %178, i64 24
  %180 = load ptr, ptr %179, align 8
  %181 = icmp eq ptr %180, null
  br i1 %181, label %write_cstr.exit181, label %182

182:                                              ; preds = %bucle_arc_release.exit180
  %183 = getelementptr inbounds nuw i8, ptr %180, i64 16
  %184 = load ptr, ptr %183, align 8, !tbaa !14
  br label %write_cstr.exit181

write_cstr.exit181:                               ; preds = %bucle_arc_release.exit180, %182
  %185 = phi ptr [ %184, %182 ], [ @kPascalEmptyStringData, %bucle_arc_release.exit180 ]
  %186 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %185) #16
  %putchar.i182 = tail call i32 @putchar(i32 10)
  %hdr.i184 = getelementptr i8, ptr %171, i64 -16
  %rc.i185 = load i64, ptr %hdr.i184, align 4
  %rc1.i186 = add i64 %rc.i185, -1
  store i64 %rc1.i186, ptr %hdr.i184, align 4
  %187 = icmp eq i64 %rc1.i186, 0
  br i1 %187, label %do_free.i187, label %bucle_arc_release.exit199

do_free.i187:                                     ; preds = %write_cstr.exit181
  %tidp.i188 = getelementptr i8, ptr %171, i64 -8
  %tid.i189 = load i32, ptr %tidp.i188, align 4
  %188 = add i32 %tid.i189, -1
  %189 = icmp ult i32 %188, 63
  br i1 %189, label %lookup_desc.i191, label %skip_dtor.i190

lookup_desc.i191:                                 ; preds = %do_free.i187
  %idx.i192 = zext nneg i32 %tid.i189 to i64
  %slot.i193 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i192
  %desc.i194 = load ptr, ptr %slot.i193, align 8
  %190 = icmp eq ptr %desc.i194, null
  br i1 %190, label %skip_dtor.i190, label %read_dtor.i195

read_dtor.i195:                                   ; preds = %lookup_desc.i191
  %dtorp.i196 = getelementptr inbounds nuw i8, ptr %desc.i194, i64 16
  %dtor.i197 = load ptr, ptr %dtorp.i196, align 8
  %191 = icmp eq ptr %dtor.i197, null
  br i1 %191, label %skip_dtor.i190, label %call_dtor.i198

call_dtor.i198:                                   ; preds = %read_dtor.i195
  tail call void %dtor.i197(ptr nonnull %171)
  br label %skip_dtor.i190

skip_dtor.i190:                                   ; preds = %call_dtor.i198, %read_dtor.i195, %lookup_desc.i191, %do_free.i187
  tail call void @free(ptr %hdr.i184)
  br label %bucle_arc_release.exit199

bucle_arc_release.exit199:                        ; preds = %write_cstr.exit181, %skip_dtor.i190
  %192 = load ptr, ptr @__bucle.src.1.p, align 8
  %193 = getelementptr inbounds nuw i8, ptr %192, i64 40
  %194 = load ptr, ptr %193, align 8
  %195 = icmp eq ptr %194, null
  br i1 %195, label %write_cstr.exit200, label %196

196:                                              ; preds = %bucle_arc_release.exit199
  %197 = getelementptr inbounds nuw i8, ptr %194, i64 16
  %198 = load ptr, ptr %197, align 8, !tbaa !14
  br label %write_cstr.exit200

write_cstr.exit200:                               ; preds = %bucle_arc_release.exit199, %196
  %199 = phi ptr [ %198, %196 ], [ @kPascalEmptyStringData, %bucle_arc_release.exit199 ]
  %200 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %199) #16
  %putchar.i201 = tail call i32 @putchar(i32 10)
  %201 = load ptr, ptr @__bucle.src.1.p, align 8
  %202 = load ptr, ptr %201, align 8
  %203 = icmp eq ptr %202, null
  br i1 %203, label %bucle_arc_retain.exit, label %do_retain.i

do_retain.i:                                      ; preds = %write_cstr.exit200
  %hdr.i202 = getelementptr i8, ptr %202, i64 -16
  %rc.i203 = load i64, ptr %hdr.i202, align 4
  %204 = add i64 %rc.i203, 1
  store i64 %204, ptr %hdr.i202, align 4
  br label %bucle_arc_retain.exit

bucle_arc_retain.exit:                            ; preds = %write_cstr.exit200, %do_retain.i
  %205 = load ptr, ptr @__bucle.src.1.s, align 8
  %206 = icmp eq ptr %205, null
  br i1 %206, label %bucle_arc_release.exit220, label %do_release.i204

do_release.i204:                                  ; preds = %bucle_arc_retain.exit
  %hdr.i205 = getelementptr i8, ptr %205, i64 -16
  %rc.i206 = load i64, ptr %hdr.i205, align 4
  %rc1.i207 = add i64 %rc.i206, -1
  store i64 %rc1.i207, ptr %hdr.i205, align 4
  %207 = icmp eq i64 %rc1.i207, 0
  br i1 %207, label %do_free.i208, label %bucle_arc_release.exit220

do_free.i208:                                     ; preds = %do_release.i204
  %tidp.i209 = getelementptr i8, ptr %205, i64 -8
  %tid.i210 = load i32, ptr %tidp.i209, align 4
  %208 = add i32 %tid.i210, -1
  %209 = icmp ult i32 %208, 63
  br i1 %209, label %lookup_desc.i212, label %skip_dtor.i211

lookup_desc.i212:                                 ; preds = %do_free.i208
  %idx.i213 = zext nneg i32 %tid.i210 to i64
  %slot.i214 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i213
  %desc.i215 = load ptr, ptr %slot.i214, align 8
  %210 = icmp eq ptr %desc.i215, null
  br i1 %210, label %skip_dtor.i211, label %read_dtor.i216

read_dtor.i216:                                   ; preds = %lookup_desc.i212
  %dtorp.i217 = getelementptr inbounds nuw i8, ptr %desc.i215, i64 16
  %dtor.i218 = load ptr, ptr %dtorp.i217, align 8
  %211 = icmp eq ptr %dtor.i218, null
  br i1 %211, label %skip_dtor.i211, label %call_dtor.i219

call_dtor.i219:                                   ; preds = %read_dtor.i216
  tail call void %dtor.i218(ptr nonnull %205)
  br label %skip_dtor.i211

skip_dtor.i211:                                   ; preds = %call_dtor.i219, %read_dtor.i216, %lookup_desc.i212, %do_free.i208
  tail call void @free(ptr %hdr.i205)
  br label %bucle_arc_release.exit220

bucle_arc_release.exit220:                        ; preds = %bucle_arc_retain.exit, %do_release.i204, %skip_dtor.i211
  store ptr %202, ptr @__bucle.src.1.s, align 8
  %212 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 4)
  %213 = getelementptr inbounds nuw i8, ptr %212, i64 16
  %214 = load ptr, ptr %213, align 8, !tbaa !14
  store i32 1635018082, ptr %214, align 1
  %215 = load ptr, ptr %213, align 8, !tbaa !14
  %216 = getelementptr inbounds nuw i8, ptr %215, i64 4
  store i8 0, ptr %216, align 1, !tbaa !19
  store i64 4, ptr %212, align 8, !tbaa !20
  %217 = load ptr, ptr @__bucle.src.1.p, align 8
  %hdr.i222 = getelementptr i8, ptr %212, i64 -16
  %rc.i223 = load i64, ptr %hdr.i222, align 8
  %218 = add i64 %rc.i223, 1
  store i64 %218, ptr %hdr.i222, align 8
  %219 = load ptr, ptr %217, align 8
  %220 = icmp eq ptr %219, null
  br i1 %220, label %bucle_arc_release.exit240, label %do_release.i224

do_release.i224:                                  ; preds = %bucle_arc_release.exit220
  %hdr.i225 = getelementptr i8, ptr %219, i64 -16
  %rc.i226 = load i64, ptr %hdr.i225, align 4
  %rc1.i227 = add i64 %rc.i226, -1
  store i64 %rc1.i227, ptr %hdr.i225, align 4
  %221 = icmp eq i64 %rc1.i227, 0
  br i1 %221, label %do_free.i228, label %bucle_arc_release.exit240

do_free.i228:                                     ; preds = %do_release.i224
  %tidp.i229 = getelementptr i8, ptr %219, i64 -8
  %tid.i230 = load i32, ptr %tidp.i229, align 4
  %222 = add i32 %tid.i230, -1
  %223 = icmp ult i32 %222, 63
  br i1 %223, label %lookup_desc.i232, label %skip_dtor.i231

lookup_desc.i232:                                 ; preds = %do_free.i228
  %idx.i233 = zext nneg i32 %tid.i230 to i64
  %slot.i234 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i233
  %desc.i235 = load ptr, ptr %slot.i234, align 8
  %224 = icmp eq ptr %desc.i235, null
  br i1 %224, label %skip_dtor.i231, label %read_dtor.i236

read_dtor.i236:                                   ; preds = %lookup_desc.i232
  %dtorp.i237 = getelementptr inbounds nuw i8, ptr %desc.i235, i64 16
  %dtor.i238 = load ptr, ptr %dtorp.i237, align 8
  %225 = icmp eq ptr %dtor.i238, null
  br i1 %225, label %skip_dtor.i231, label %call_dtor.i239

call_dtor.i239:                                   ; preds = %read_dtor.i236
  tail call void %dtor.i238(ptr nonnull %219)
  br label %skip_dtor.i231

skip_dtor.i231:                                   ; preds = %call_dtor.i239, %read_dtor.i236, %lookup_desc.i232, %do_free.i228
  tail call void @free(ptr %hdr.i225)
  br label %bucle_arc_release.exit240

bucle_arc_release.exit240:                        ; preds = %bucle_arc_release.exit220, %do_release.i224, %skip_dtor.i231
  store ptr %212, ptr %217, align 8
  %rc.i243 = load i64, ptr %hdr.i222, align 4
  %rc1.i244 = add i64 %rc.i243, -1
  store i64 %rc1.i244, ptr %hdr.i222, align 4
  %226 = icmp eq i64 %rc1.i244, 0
  br i1 %226, label %do_free.i245, label %bucle_arc_release.exit257

do_free.i245:                                     ; preds = %bucle_arc_release.exit240
  %tidp.i246 = getelementptr i8, ptr %212, i64 -8
  %tid.i247 = load i32, ptr %tidp.i246, align 4
  %227 = add i32 %tid.i247, -1
  %228 = icmp ult i32 %227, 63
  br i1 %228, label %lookup_desc.i249, label %skip_dtor.i248

lookup_desc.i249:                                 ; preds = %do_free.i245
  %idx.i250 = zext nneg i32 %tid.i247 to i64
  %slot.i251 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i250
  %desc.i252 = load ptr, ptr %slot.i251, align 8
  %229 = icmp eq ptr %desc.i252, null
  br i1 %229, label %skip_dtor.i248, label %read_dtor.i253

read_dtor.i253:                                   ; preds = %lookup_desc.i249
  %dtorp.i254 = getelementptr inbounds nuw i8, ptr %desc.i252, i64 16
  %dtor.i255 = load ptr, ptr %dtorp.i254, align 8
  %230 = icmp eq ptr %dtor.i255, null
  br i1 %230, label %skip_dtor.i248, label %call_dtor.i256

call_dtor.i256:                                   ; preds = %read_dtor.i253
  tail call void %dtor.i255(ptr nonnull %212)
  br label %skip_dtor.i248

skip_dtor.i248:                                   ; preds = %call_dtor.i256, %read_dtor.i253, %lookup_desc.i249, %do_free.i245
  tail call void @free(ptr %hdr.i222)
  br label %bucle_arc_release.exit257

bucle_arc_release.exit257:                        ; preds = %bucle_arc_release.exit240, %skip_dtor.i248
  %231 = load ptr, ptr @__bucle.src.1.s, align 8
  %232 = icmp eq ptr %231, null
  br i1 %232, label %write_cstr.exit258, label %233

233:                                              ; preds = %bucle_arc_release.exit257
  %234 = getelementptr inbounds nuw i8, ptr %231, i64 16
  %235 = load ptr, ptr %234, align 8, !tbaa !14
  br label %write_cstr.exit258

write_cstr.exit258:                               ; preds = %bucle_arc_release.exit257, %233
  %236 = phi ptr [ %235, %233 ], [ @kPascalEmptyStringData, %bucle_arc_release.exit257 ]
  %237 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %236) #16
  %238 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %239 = getelementptr inbounds nuw i8, ptr %238, i64 16
  %240 = load ptr, ptr %239, align 8, !tbaa !14
  store i8 32, ptr %240, align 1
  %241 = load ptr, ptr %239, align 8, !tbaa !14
  %242 = getelementptr inbounds nuw i8, ptr %241, i64 1
  store i8 0, ptr %242, align 1, !tbaa !19
  store i64 1, ptr %238, align 8, !tbaa !20
  %243 = load ptr, ptr %239, align 8, !tbaa !14
  %244 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %243) #16
  %245 = load ptr, ptr @__bucle.src.1.p, align 8
  %246 = load ptr, ptr %245, align 8
  %247 = icmp eq ptr %246, null
  br i1 %247, label %write_cstr.exit259, label %248

248:                                              ; preds = %write_cstr.exit258
  %249 = getelementptr inbounds nuw i8, ptr %246, i64 16
  %250 = load ptr, ptr %249, align 8, !tbaa !14
  br label %write_cstr.exit259

write_cstr.exit259:                               ; preds = %write_cstr.exit258, %248
  %251 = phi ptr [ %250, %248 ], [ @kPascalEmptyStringData, %write_cstr.exit258 ]
  %252 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %251) #16
  %putchar.i260 = tail call i32 @putchar(i32 10)
  %hdr.i262 = getelementptr i8, ptr %238, i64 -16
  %rc.i263 = load i64, ptr %hdr.i262, align 4
  %rc1.i264 = add i64 %rc.i263, -1
  store i64 %rc1.i264, ptr %hdr.i262, align 4
  %253 = icmp eq i64 %rc1.i264, 0
  br i1 %253, label %do_free.i265, label %bucle_arc_release.exit277

do_free.i265:                                     ; preds = %write_cstr.exit259
  %tidp.i266 = getelementptr i8, ptr %238, i64 -8
  %tid.i267 = load i32, ptr %tidp.i266, align 4
  %254 = add i32 %tid.i267, -1
  %255 = icmp ult i32 %254, 63
  br i1 %255, label %lookup_desc.i269, label %skip_dtor.i268

lookup_desc.i269:                                 ; preds = %do_free.i265
  %idx.i270 = zext nneg i32 %tid.i267 to i64
  %slot.i271 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i270
  %desc.i272 = load ptr, ptr %slot.i271, align 8
  %256 = icmp eq ptr %desc.i272, null
  br i1 %256, label %skip_dtor.i268, label %read_dtor.i273

read_dtor.i273:                                   ; preds = %lookup_desc.i269
  %dtorp.i274 = getelementptr inbounds nuw i8, ptr %desc.i272, i64 16
  %dtor.i275 = load ptr, ptr %dtorp.i274, align 8
  %257 = icmp eq ptr %dtor.i275, null
  br i1 %257, label %skip_dtor.i268, label %call_dtor.i276

call_dtor.i276:                                   ; preds = %read_dtor.i273
  tail call void %dtor.i275(ptr nonnull %238)
  br label %skip_dtor.i268

skip_dtor.i268:                                   ; preds = %call_dtor.i276, %read_dtor.i273, %lookup_desc.i269, %do_free.i265
  tail call void @free(ptr %hdr.i262)
  br label %bucle_arc_release.exit277

bucle_arc_release.exit277:                        ; preds = %write_cstr.exit259, %skip_dtor.i268
  %258 = load ptr, ptr @__bucle.src.1.p, align 8
  store ptr %258, ptr @__bucle.src.1.q, align 8
  %259 = load ptr, ptr %258, align 8
  %260 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %261 = getelementptr inbounds nuw i8, ptr %260, i64 16
  %262 = load ptr, ptr %261, align 8, !tbaa !14
  store i8 33, ptr %262, align 1
  %263 = load ptr, ptr %261, align 8, !tbaa !14
  %264 = getelementptr inbounds nuw i8, ptr %263, i64 1
  store i8 0, ptr %264, align 1, !tbaa !19
  store i64 1, ptr %260, align 8, !tbaa !20
  %265 = icmp eq ptr %259, null
  br i1 %265, label %.thread647, label %267

.thread647:                                       ; preds = %bucle_arc_release.exit277
  %266 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  br label %pascal_string_concat.exit278

267:                                              ; preds = %bucle_arc_release.exit277
  %268 = load i64, ptr %259, align 8, !tbaa !20
  %269 = add i64 %268, 1
  %270 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %269)
  %271 = getelementptr inbounds nuw i8, ptr %259, i64 16
  %272 = load ptr, ptr %271, align 8, !tbaa !14
  br label %pascal_string_concat.exit278

pascal_string_concat.exit278:                     ; preds = %.thread647, %267
  %273 = phi ptr [ %270, %267 ], [ %266, %.thread647 ]
  %274 = phi i64 [ %269, %267 ], [ 1, %.thread647 ]
  %275 = phi i64 [ %268, %267 ], [ 0, %.thread647 ]
  %276 = phi ptr [ %272, %267 ], [ @kPascalEmptyStringData, %.thread647 ]
  %277 = getelementptr inbounds nuw i8, ptr %273, i64 16
  %278 = load ptr, ptr %277, align 8, !tbaa !14
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %278, ptr align 1 %276, i64 %275, i1 false)
  %279 = load ptr, ptr %277, align 8, !tbaa !14
  %280 = load ptr, ptr %261, align 8, !tbaa !14
  %281 = getelementptr inbounds i8, ptr %279, i64 %275
  %282 = load i8, ptr %280, align 1
  store i8 %282, ptr %281, align 1
  %283 = load ptr, ptr %277, align 8, !tbaa !14
  %284 = getelementptr inbounds i8, ptr %283, i64 %274
  store i8 0, ptr %284, align 1, !tbaa !19
  store i64 %274, ptr %273, align 8, !tbaa !20
  %285 = load ptr, ptr @__bucle.src.1.q, align 8
  %hdr.i280 = getelementptr i8, ptr %273, i64 -16
  %rc.i281 = load i64, ptr %hdr.i280, align 8
  %286 = add i64 %rc.i281, 1
  store i64 %286, ptr %hdr.i280, align 8
  %287 = load ptr, ptr %285, align 8
  %288 = icmp eq ptr %287, null
  br i1 %288, label %bucle_arc_release.exit298, label %do_release.i282

do_release.i282:                                  ; preds = %pascal_string_concat.exit278
  %hdr.i283 = getelementptr i8, ptr %287, i64 -16
  %rc.i284 = load i64, ptr %hdr.i283, align 4
  %rc1.i285 = add i64 %rc.i284, -1
  store i64 %rc1.i285, ptr %hdr.i283, align 4
  %289 = icmp eq i64 %rc1.i285, 0
  br i1 %289, label %do_free.i286, label %bucle_arc_release.exit298

do_free.i286:                                     ; preds = %do_release.i282
  %tidp.i287 = getelementptr i8, ptr %287, i64 -8
  %tid.i288 = load i32, ptr %tidp.i287, align 4
  %290 = add i32 %tid.i288, -1
  %291 = icmp ult i32 %290, 63
  br i1 %291, label %lookup_desc.i290, label %skip_dtor.i289

lookup_desc.i290:                                 ; preds = %do_free.i286
  %idx.i291 = zext nneg i32 %tid.i288 to i64
  %slot.i292 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i291
  %desc.i293 = load ptr, ptr %slot.i292, align 8
  %292 = icmp eq ptr %desc.i293, null
  br i1 %292, label %skip_dtor.i289, label %read_dtor.i294

read_dtor.i294:                                   ; preds = %lookup_desc.i290
  %dtorp.i295 = getelementptr inbounds nuw i8, ptr %desc.i293, i64 16
  %dtor.i296 = load ptr, ptr %dtorp.i295, align 8
  %293 = icmp eq ptr %dtor.i296, null
  br i1 %293, label %skip_dtor.i289, label %call_dtor.i297

call_dtor.i297:                                   ; preds = %read_dtor.i294
  tail call void %dtor.i296(ptr nonnull %287)
  br label %skip_dtor.i289

skip_dtor.i289:                                   ; preds = %call_dtor.i297, %read_dtor.i294, %lookup_desc.i290, %do_free.i286
  tail call void @free(ptr %hdr.i283)
  br label %bucle_arc_release.exit298

bucle_arc_release.exit298:                        ; preds = %pascal_string_concat.exit278, %do_release.i282, %skip_dtor.i289
  store ptr %273, ptr %285, align 8
  %rc.i301 = load i64, ptr %hdr.i280, align 4
  %rc1.i302 = add i64 %rc.i301, -1
  store i64 %rc1.i302, ptr %hdr.i280, align 4
  %294 = icmp eq i64 %rc1.i302, 0
  br i1 %294, label %do_free.i303, label %bucle_arc_release.exit315

do_free.i303:                                     ; preds = %bucle_arc_release.exit298
  %tidp.i304 = getelementptr i8, ptr %273, i64 -8
  %tid.i305 = load i32, ptr %tidp.i304, align 4
  %295 = add i32 %tid.i305, -1
  %296 = icmp ult i32 %295, 63
  br i1 %296, label %lookup_desc.i307, label %skip_dtor.i306

lookup_desc.i307:                                 ; preds = %do_free.i303
  %idx.i308 = zext nneg i32 %tid.i305 to i64
  %slot.i309 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i308
  %desc.i310 = load ptr, ptr %slot.i309, align 8
  %297 = icmp eq ptr %desc.i310, null
  br i1 %297, label %skip_dtor.i306, label %read_dtor.i311

read_dtor.i311:                                   ; preds = %lookup_desc.i307
  %dtorp.i312 = getelementptr inbounds nuw i8, ptr %desc.i310, i64 16
  %dtor.i313 = load ptr, ptr %dtorp.i312, align 8
  %298 = icmp eq ptr %dtor.i313, null
  br i1 %298, label %skip_dtor.i306, label %call_dtor.i314

call_dtor.i314:                                   ; preds = %read_dtor.i311
  tail call void %dtor.i313(ptr nonnull %273)
  br label %skip_dtor.i306

skip_dtor.i306:                                   ; preds = %call_dtor.i314, %read_dtor.i311, %lookup_desc.i307, %do_free.i303
  tail call void @free(ptr %hdr.i280)
  br label %bucle_arc_release.exit315

bucle_arc_release.exit315:                        ; preds = %bucle_arc_release.exit298, %skip_dtor.i306
  %hdr.i317 = getelementptr i8, ptr %260, i64 -16
  %rc.i318 = load i64, ptr %hdr.i317, align 4
  %rc1.i319 = add i64 %rc.i318, -1
  store i64 %rc1.i319, ptr %hdr.i317, align 4
  %299 = icmp eq i64 %rc1.i319, 0
  br i1 %299, label %do_free.i320, label %bucle_arc_release.exit332

do_free.i320:                                     ; preds = %bucle_arc_release.exit315
  %tidp.i321 = getelementptr i8, ptr %260, i64 -8
  %tid.i322 = load i32, ptr %tidp.i321, align 4
  %300 = add i32 %tid.i322, -1
  %301 = icmp ult i32 %300, 63
  br i1 %301, label %lookup_desc.i324, label %skip_dtor.i323

lookup_desc.i324:                                 ; preds = %do_free.i320
  %idx.i325 = zext nneg i32 %tid.i322 to i64
  %slot.i326 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i325
  %desc.i327 = load ptr, ptr %slot.i326, align 8
  %302 = icmp eq ptr %desc.i327, null
  br i1 %302, label %skip_dtor.i323, label %read_dtor.i328

read_dtor.i328:                                   ; preds = %lookup_desc.i324
  %dtorp.i329 = getelementptr inbounds nuw i8, ptr %desc.i327, i64 16
  %dtor.i330 = load ptr, ptr %dtorp.i329, align 8
  %303 = icmp eq ptr %dtor.i330, null
  br i1 %303, label %skip_dtor.i323, label %call_dtor.i331

call_dtor.i331:                                   ; preds = %read_dtor.i328
  tail call void %dtor.i330(ptr nonnull %260)
  br label %skip_dtor.i323

skip_dtor.i323:                                   ; preds = %call_dtor.i331, %read_dtor.i328, %lookup_desc.i324, %do_free.i320
  tail call void @free(ptr %hdr.i317)
  br label %bucle_arc_release.exit332

bucle_arc_release.exit332:                        ; preds = %bucle_arc_release.exit315, %skip_dtor.i323
  %304 = load ptr, ptr @__bucle.src.1.p, align 8
  %305 = load ptr, ptr %304, align 8
  %306 = icmp eq ptr %305, null
  br i1 %306, label %write_cstr.exit333, label %307

307:                                              ; preds = %bucle_arc_release.exit332
  %308 = getelementptr inbounds nuw i8, ptr %305, i64 16
  %309 = load ptr, ptr %308, align 8, !tbaa !14
  br label %write_cstr.exit333

write_cstr.exit333:                               ; preds = %bucle_arc_release.exit332, %307
  %310 = phi ptr [ %309, %307 ], [ @kPascalEmptyStringData, %bucle_arc_release.exit332 ]
  %311 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %310) #16
  %putchar.i334 = tail call i32 @putchar(i32 10)
  %312 = load ptr, ptr @__bucle.src.1.p, align 8
  %313 = load ptr, ptr @__bucle.src.1.r, align 16
  %314 = icmp eq ptr %313, null
  br i1 %314, label %bucle_arc_release.exit351, label %do_release.i335

do_release.i335:                                  ; preds = %write_cstr.exit333
  %hdr.i336 = getelementptr i8, ptr %313, i64 -16
  %rc.i337 = load i64, ptr %hdr.i336, align 4
  %rc1.i338 = add i64 %rc.i337, -1
  store i64 %rc1.i338, ptr %hdr.i336, align 4
  %315 = icmp eq i64 %rc1.i338, 0
  br i1 %315, label %do_free.i339, label %bucle_arc_release.exit351

do_free.i339:                                     ; preds = %do_release.i335
  %tidp.i340 = getelementptr i8, ptr %313, i64 -8
  %tid.i341 = load i32, ptr %tidp.i340, align 4
  %316 = add i32 %tid.i341, -1
  %317 = icmp ult i32 %316, 63
  br i1 %317, label %lookup_desc.i343, label %skip_dtor.i342

lookup_desc.i343:                                 ; preds = %do_free.i339
  %idx.i344 = zext nneg i32 %tid.i341 to i64
  %slot.i345 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i344
  %desc.i346 = load ptr, ptr %slot.i345, align 8
  %318 = icmp eq ptr %desc.i346, null
  br i1 %318, label %skip_dtor.i342, label %read_dtor.i347

read_dtor.i347:                                   ; preds = %lookup_desc.i343
  %dtorp.i348 = getelementptr inbounds nuw i8, ptr %desc.i346, i64 16
  %dtor.i349 = load ptr, ptr %dtorp.i348, align 8
  %319 = icmp eq ptr %dtor.i349, null
  br i1 %319, label %skip_dtor.i342, label %call_dtor.i350

call_dtor.i350:                                   ; preds = %read_dtor.i347
  tail call void %dtor.i349(ptr nonnull %313)
  br label %skip_dtor.i342

skip_dtor.i342:                                   ; preds = %call_dtor.i350, %read_dtor.i347, %lookup_desc.i343, %do_free.i339
  tail call void @free(ptr %hdr.i336)
  br label %bucle_arc_release.exit351

bucle_arc_release.exit351:                        ; preds = %write_cstr.exit333, %do_release.i335, %skip_dtor.i342
  %320 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 24), align 8
  %321 = icmp eq ptr %320, null
  br i1 %321, label %bucle_arc_release.exit368, label %do_release.i352

do_release.i352:                                  ; preds = %bucle_arc_release.exit351
  %hdr.i353 = getelementptr i8, ptr %320, i64 -16
  %rc.i354 = load i64, ptr %hdr.i353, align 4
  %rc1.i355 = add i64 %rc.i354, -1
  store i64 %rc1.i355, ptr %hdr.i353, align 4
  %322 = icmp eq i64 %rc1.i355, 0
  br i1 %322, label %do_free.i356, label %bucle_arc_release.exit368

do_free.i356:                                     ; preds = %do_release.i352
  %tidp.i357 = getelementptr i8, ptr %320, i64 -8
  %tid.i358 = load i32, ptr %tidp.i357, align 4
  %323 = add i32 %tid.i358, -1
  %324 = icmp ult i32 %323, 63
  br i1 %324, label %lookup_desc.i360, label %skip_dtor.i359

lookup_desc.i360:                                 ; preds = %do_free.i356
  %idx.i361 = zext nneg i32 %tid.i358 to i64
  %slot.i362 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i361
  %desc.i363 = load ptr, ptr %slot.i362, align 8
  %325 = icmp eq ptr %desc.i363, null
  br i1 %325, label %skip_dtor.i359, label %read_dtor.i364

read_dtor.i364:                                   ; preds = %lookup_desc.i360
  %dtorp.i365 = getelementptr inbounds nuw i8, ptr %desc.i363, i64 16
  %dtor.i366 = load ptr, ptr %dtorp.i365, align 8
  %326 = icmp eq ptr %dtor.i366, null
  br i1 %326, label %skip_dtor.i359, label %call_dtor.i367

call_dtor.i367:                                   ; preds = %read_dtor.i364
  tail call void %dtor.i366(ptr nonnull %320)
  br label %skip_dtor.i359

skip_dtor.i359:                                   ; preds = %call_dtor.i367, %read_dtor.i364, %lookup_desc.i360, %do_free.i356
  tail call void @free(ptr %hdr.i353)
  br label %bucle_arc_release.exit368

bucle_arc_release.exit368:                        ; preds = %bucle_arc_release.exit351, %do_release.i352, %skip_dtor.i359
  %327 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 32), align 16
  %328 = icmp eq ptr %327, null
  br i1 %328, label %bucle_arc_release.exit385, label %do_release.i369

do_release.i369:                                  ; preds = %bucle_arc_release.exit368
  %hdr.i370 = getelementptr i8, ptr %327, i64 -16
  %rc.i371 = load i64, ptr %hdr.i370, align 4
  %rc1.i372 = add i64 %rc.i371, -1
  store i64 %rc1.i372, ptr %hdr.i370, align 4
  %329 = icmp eq i64 %rc1.i372, 0
  br i1 %329, label %do_free.i373, label %bucle_arc_release.exit385

do_free.i373:                                     ; preds = %do_release.i369
  %tidp.i374 = getelementptr i8, ptr %327, i64 -8
  %tid.i375 = load i32, ptr %tidp.i374, align 4
  %330 = add i32 %tid.i375, -1
  %331 = icmp ult i32 %330, 63
  br i1 %331, label %lookup_desc.i377, label %skip_dtor.i376

lookup_desc.i377:                                 ; preds = %do_free.i373
  %idx.i378 = zext nneg i32 %tid.i375 to i64
  %slot.i379 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i378
  %desc.i380 = load ptr, ptr %slot.i379, align 8
  %332 = icmp eq ptr %desc.i380, null
  br i1 %332, label %skip_dtor.i376, label %read_dtor.i381

read_dtor.i381:                                   ; preds = %lookup_desc.i377
  %dtorp.i382 = getelementptr inbounds nuw i8, ptr %desc.i380, i64 16
  %dtor.i383 = load ptr, ptr %dtorp.i382, align 8
  %333 = icmp eq ptr %dtor.i383, null
  br i1 %333, label %skip_dtor.i376, label %call_dtor.i384

call_dtor.i384:                                   ; preds = %read_dtor.i381
  tail call void %dtor.i383(ptr nonnull %327)
  br label %skip_dtor.i376

skip_dtor.i376:                                   ; preds = %call_dtor.i384, %read_dtor.i381, %lookup_desc.i377, %do_free.i373
  tail call void @free(ptr %hdr.i370)
  br label %bucle_arc_release.exit385

bucle_arc_release.exit385:                        ; preds = %bucle_arc_release.exit368, %do_release.i369, %skip_dtor.i376
  %334 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 40), align 8
  %335 = icmp eq ptr %334, null
  br i1 %335, label %bucle_arc_release.exit402, label %do_release.i386

do_release.i386:                                  ; preds = %bucle_arc_release.exit385
  %hdr.i387 = getelementptr i8, ptr %334, i64 -16
  %rc.i388 = load i64, ptr %hdr.i387, align 4
  %rc1.i389 = add i64 %rc.i388, -1
  store i64 %rc1.i389, ptr %hdr.i387, align 4
  %336 = icmp eq i64 %rc1.i389, 0
  br i1 %336, label %do_free.i390, label %bucle_arc_release.exit402

do_free.i390:                                     ; preds = %do_release.i386
  %tidp.i391 = getelementptr i8, ptr %334, i64 -8
  %tid.i392 = load i32, ptr %tidp.i391, align 4
  %337 = add i32 %tid.i392, -1
  %338 = icmp ult i32 %337, 63
  br i1 %338, label %lookup_desc.i394, label %skip_dtor.i393

lookup_desc.i394:                                 ; preds = %do_free.i390
  %idx.i395 = zext nneg i32 %tid.i392 to i64
  %slot.i396 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i395
  %desc.i397 = load ptr, ptr %slot.i396, align 8
  %339 = icmp eq ptr %desc.i397, null
  br i1 %339, label %skip_dtor.i393, label %read_dtor.i398

read_dtor.i398:                                   ; preds = %lookup_desc.i394
  %dtorp.i399 = getelementptr inbounds nuw i8, ptr %desc.i397, i64 16
  %dtor.i400 = load ptr, ptr %dtorp.i399, align 8
  %340 = icmp eq ptr %dtor.i400, null
  br i1 %340, label %skip_dtor.i393, label %call_dtor.i401

call_dtor.i401:                                   ; preds = %read_dtor.i398
  tail call void %dtor.i400(ptr nonnull %334)
  br label %skip_dtor.i393

skip_dtor.i393:                                   ; preds = %call_dtor.i401, %read_dtor.i398, %lookup_desc.i394, %do_free.i390
  tail call void @free(ptr %hdr.i387)
  br label %bucle_arc_release.exit402

bucle_arc_release.exit402:                        ; preds = %bucle_arc_release.exit385, %do_release.i386, %skip_dtor.i393
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(48) @__bucle.src.1.r, ptr noundef nonnull align 1 dereferenceable(48) %312, i64 48, i1 false)
  %341 = load ptr, ptr @__bucle.src.1.r, align 16
  %342 = icmp eq ptr %341, null
  br i1 %342, label %bucle_arc_retain.exit406, label %do_retain.i403

do_retain.i403:                                   ; preds = %bucle_arc_release.exit402
  %hdr.i404 = getelementptr i8, ptr %341, i64 -16
  %rc.i405 = load i64, ptr %hdr.i404, align 4
  %343 = add i64 %rc.i405, 1
  store i64 %343, ptr %hdr.i404, align 4
  br label %bucle_arc_retain.exit406

bucle_arc_retain.exit406:                         ; preds = %bucle_arc_release.exit402, %do_retain.i403
  %344 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 24), align 8
  %345 = icmp eq ptr %344, null
  br i1 %345, label %bucle_arc_retain.exit410, label %do_retain.i407

do_retain.i407:                                   ; preds = %bucle_arc_retain.exit406
  %hdr.i408 = getelementptr i8, ptr %344, i64 -16
  %rc.i409 = load i64, ptr %hdr.i408, align 4
  %346 = add i64 %rc.i409, 1
  store i64 %346, ptr %hdr.i408, align 4
  br label %bucle_arc_retain.exit410

bucle_arc_retain.exit410:                         ; preds = %bucle_arc_retain.exit406, %do_retain.i407
  %347 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 32), align 16
  %348 = icmp eq ptr %347, null
  br i1 %348, label %bucle_arc_retain.exit414, label %do_retain.i411

do_retain.i411:                                   ; preds = %bucle_arc_retain.exit410
  %hdr.i412 = getelementptr i8, ptr %347, i64 -16
  %rc.i413 = load i64, ptr %hdr.i412, align 4
  %349 = add i64 %rc.i413, 1
  store i64 %349, ptr %hdr.i412, align 4
  br label %bucle_arc_retain.exit414

bucle_arc_retain.exit414:                         ; preds = %bucle_arc_retain.exit410, %do_retain.i411
  %350 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 40), align 8
  %351 = icmp eq ptr %350, null
  br i1 %351, label %bucle_arc_retain.exit418, label %do_retain.i415

do_retain.i415:                                   ; preds = %bucle_arc_retain.exit414
  %hdr.i416 = getelementptr i8, ptr %350, i64 -16
  %rc.i417 = load i64, ptr %hdr.i416, align 4
  %352 = add i64 %rc.i417, 1
  store i64 %352, ptr %hdr.i416, align 4
  br label %bucle_arc_retain.exit418

bucle_arc_retain.exit418:                         ; preds = %bucle_arc_retain.exit414, %do_retain.i415
  %353 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 7)
  %354 = getelementptr inbounds nuw i8, ptr %353, i64 16
  %355 = load ptr, ptr %354, align 8, !tbaa !14
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(7) %355, ptr noundef nonnull align 1 dereferenceable(7) @.str.lit.192, i64 7, i1 false)
  %356 = load ptr, ptr %354, align 8, !tbaa !14
  %357 = getelementptr inbounds nuw i8, ptr %356, i64 7
  store i8 0, ptr %357, align 1, !tbaa !19
  store i64 7, ptr %353, align 8, !tbaa !20
  %358 = load ptr, ptr @__bucle.src.1.p, align 8
  %359 = getelementptr inbounds nuw i8, ptr %358, i64 24
  %hdr.i420 = getelementptr i8, ptr %353, i64 -16
  %rc.i421 = load i64, ptr %hdr.i420, align 8
  %360 = add i64 %rc.i421, 1
  store i64 %360, ptr %hdr.i420, align 8
  %361 = load ptr, ptr %359, align 8
  %362 = icmp eq ptr %361, null
  br i1 %362, label %bucle_arc_release.exit438, label %do_release.i422

do_release.i422:                                  ; preds = %bucle_arc_retain.exit418
  %hdr.i423 = getelementptr i8, ptr %361, i64 -16
  %rc.i424 = load i64, ptr %hdr.i423, align 4
  %rc1.i425 = add i64 %rc.i424, -1
  store i64 %rc1.i425, ptr %hdr.i423, align 4
  %363 = icmp eq i64 %rc1.i425, 0
  br i1 %363, label %do_free.i426, label %bucle_arc_release.exit438

do_free.i426:                                     ; preds = %do_release.i422
  %tidp.i427 = getelementptr i8, ptr %361, i64 -8
  %tid.i428 = load i32, ptr %tidp.i427, align 4
  %364 = add i32 %tid.i428, -1
  %365 = icmp ult i32 %364, 63
  br i1 %365, label %lookup_desc.i430, label %skip_dtor.i429

lookup_desc.i430:                                 ; preds = %do_free.i426
  %idx.i431 = zext nneg i32 %tid.i428 to i64
  %slot.i432 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i431
  %desc.i433 = load ptr, ptr %slot.i432, align 8
  %366 = icmp eq ptr %desc.i433, null
  br i1 %366, label %skip_dtor.i429, label %read_dtor.i434

read_dtor.i434:                                   ; preds = %lookup_desc.i430
  %dtorp.i435 = getelementptr inbounds nuw i8, ptr %desc.i433, i64 16
  %dtor.i436 = load ptr, ptr %dtorp.i435, align 8
  %367 = icmp eq ptr %dtor.i436, null
  br i1 %367, label %skip_dtor.i429, label %call_dtor.i437

call_dtor.i437:                                   ; preds = %read_dtor.i434
  tail call void %dtor.i436(ptr nonnull %361)
  br label %skip_dtor.i429

skip_dtor.i429:                                   ; preds = %call_dtor.i437, %read_dtor.i434, %lookup_desc.i430, %do_free.i426
  tail call void @free(ptr %hdr.i423)
  br label %bucle_arc_release.exit438

bucle_arc_release.exit438:                        ; preds = %bucle_arc_retain.exit418, %do_release.i422, %skip_dtor.i429
  store ptr %353, ptr %359, align 8
  %rc.i441 = load i64, ptr %hdr.i420, align 4
  %rc1.i442 = add i64 %rc.i441, -1
  store i64 %rc1.i442, ptr %hdr.i420, align 4
  %368 = icmp eq i64 %rc1.i442, 0
  br i1 %368, label %do_free.i443, label %bucle_arc_release.exit455

do_free.i443:                                     ; preds = %bucle_arc_release.exit438
  %tidp.i444 = getelementptr i8, ptr %353, i64 -8
  %tid.i445 = load i32, ptr %tidp.i444, align 4
  %369 = add i32 %tid.i445, -1
  %370 = icmp ult i32 %369, 63
  br i1 %370, label %lookup_desc.i447, label %skip_dtor.i446

lookup_desc.i447:                                 ; preds = %do_free.i443
  %idx.i448 = zext nneg i32 %tid.i445 to i64
  %slot.i449 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i448
  %desc.i450 = load ptr, ptr %slot.i449, align 8
  %371 = icmp eq ptr %desc.i450, null
  br i1 %371, label %skip_dtor.i446, label %read_dtor.i451

read_dtor.i451:                                   ; preds = %lookup_desc.i447
  %dtorp.i452 = getelementptr inbounds nuw i8, ptr %desc.i450, i64 16
  %dtor.i453 = load ptr, ptr %dtorp.i452, align 8
  %372 = icmp eq ptr %dtor.i453, null
  br i1 %372, label %skip_dtor.i446, label %call_dtor.i454

call_dtor.i454:                                   ; preds = %read_dtor.i451
  tail call void %dtor.i453(ptr nonnull %353)
  br label %skip_dtor.i446

skip_dtor.i446:                                   ; preds = %call_dtor.i454, %read_dtor.i451, %lookup_desc.i447, %do_free.i443
  tail call void @free(ptr %hdr.i420)
  br label %bucle_arc_release.exit455

bucle_arc_release.exit455:                        ; preds = %bucle_arc_release.exit438, %skip_dtor.i446
  %373 = load ptr, ptr @__bucle.src.1.r, align 16
  %374 = icmp eq ptr %373, null
  br i1 %374, label %write_cstr.exit456, label %375

375:                                              ; preds = %bucle_arc_release.exit455
  %376 = getelementptr inbounds nuw i8, ptr %373, i64 16
  %377 = load ptr, ptr %376, align 8, !tbaa !14
  br label %write_cstr.exit456

write_cstr.exit456:                               ; preds = %bucle_arc_release.exit455, %375
  %378 = phi ptr [ %377, %375 ], [ @kPascalEmptyStringData, %bucle_arc_release.exit455 ]
  %379 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %378) #16
  %380 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %381 = getelementptr inbounds nuw i8, ptr %380, i64 16
  %382 = load ptr, ptr %381, align 8, !tbaa !14
  store i8 32, ptr %382, align 1
  %383 = load ptr, ptr %381, align 8, !tbaa !14
  %384 = getelementptr inbounds nuw i8, ptr %383, i64 1
  store i8 0, ptr %384, align 1, !tbaa !19
  store i64 1, ptr %380, align 8, !tbaa !20
  %385 = load ptr, ptr %381, align 8, !tbaa !14
  %386 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %385) #16
  %387 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 24), align 8
  %388 = icmp eq ptr %387, null
  br i1 %388, label %write_cstr.exit457, label %389

389:                                              ; preds = %write_cstr.exit456
  %390 = getelementptr inbounds nuw i8, ptr %387, i64 16
  %391 = load ptr, ptr %390, align 8, !tbaa !14
  br label %write_cstr.exit457

write_cstr.exit457:                               ; preds = %write_cstr.exit456, %389
  %392 = phi ptr [ %391, %389 ], [ @kPascalEmptyStringData, %write_cstr.exit456 ]
  %393 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %392) #16
  %394 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %395 = getelementptr inbounds nuw i8, ptr %394, i64 16
  %396 = load ptr, ptr %395, align 8, !tbaa !14
  store i8 32, ptr %396, align 1
  %397 = load ptr, ptr %395, align 8, !tbaa !14
  %398 = getelementptr inbounds nuw i8, ptr %397, i64 1
  store i8 0, ptr %398, align 1, !tbaa !19
  store i64 1, ptr %394, align 8, !tbaa !20
  %399 = load ptr, ptr %395, align 8, !tbaa !14
  %400 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %399) #16
  %401 = load ptr, ptr @__bucle.src.1.p, align 8
  %402 = getelementptr inbounds nuw i8, ptr %401, i64 24
  %403 = load ptr, ptr %402, align 8
  %404 = icmp eq ptr %403, null
  br i1 %404, label %write_cstr.exit458, label %405

405:                                              ; preds = %write_cstr.exit457
  %406 = getelementptr inbounds nuw i8, ptr %403, i64 16
  %407 = load ptr, ptr %406, align 8, !tbaa !14
  br label %write_cstr.exit458

write_cstr.exit458:                               ; preds = %write_cstr.exit457, %405
  %408 = phi ptr [ %407, %405 ], [ @kPascalEmptyStringData, %write_cstr.exit457 ]
  %409 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %408) #16
  %putchar.i459 = tail call i32 @putchar(i32 10)
  %hdr.i461 = getelementptr i8, ptr %394, i64 -16
  %rc.i462 = load i64, ptr %hdr.i461, align 4
  %rc1.i463 = add i64 %rc.i462, -1
  store i64 %rc1.i463, ptr %hdr.i461, align 4
  %410 = icmp eq i64 %rc1.i463, 0
  br i1 %410, label %do_free.i464, label %bucle_arc_release.exit476

do_free.i464:                                     ; preds = %write_cstr.exit458
  %tidp.i465 = getelementptr i8, ptr %394, i64 -8
  %tid.i466 = load i32, ptr %tidp.i465, align 4
  %411 = add i32 %tid.i466, -1
  %412 = icmp ult i32 %411, 63
  br i1 %412, label %lookup_desc.i468, label %skip_dtor.i467

lookup_desc.i468:                                 ; preds = %do_free.i464
  %idx.i469 = zext nneg i32 %tid.i466 to i64
  %slot.i470 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i469
  %desc.i471 = load ptr, ptr %slot.i470, align 8
  %413 = icmp eq ptr %desc.i471, null
  br i1 %413, label %skip_dtor.i467, label %read_dtor.i472

read_dtor.i472:                                   ; preds = %lookup_desc.i468
  %dtorp.i473 = getelementptr inbounds nuw i8, ptr %desc.i471, i64 16
  %dtor.i474 = load ptr, ptr %dtorp.i473, align 8
  %414 = icmp eq ptr %dtor.i474, null
  br i1 %414, label %skip_dtor.i467, label %call_dtor.i475

call_dtor.i475:                                   ; preds = %read_dtor.i472
  tail call void %dtor.i474(ptr nonnull %394)
  br label %skip_dtor.i467

skip_dtor.i467:                                   ; preds = %call_dtor.i475, %read_dtor.i472, %lookup_desc.i468, %do_free.i464
  tail call void @free(ptr %hdr.i461)
  br label %bucle_arc_release.exit476

bucle_arc_release.exit476:                        ; preds = %write_cstr.exit458, %skip_dtor.i467
  %hdr.i478 = getelementptr i8, ptr %380, i64 -16
  %rc.i479 = load i64, ptr %hdr.i478, align 4
  %rc1.i480 = add i64 %rc.i479, -1
  store i64 %rc1.i480, ptr %hdr.i478, align 4
  %415 = icmp eq i64 %rc1.i480, 0
  br i1 %415, label %do_free.i481, label %bucle_arc_release.exit493

do_free.i481:                                     ; preds = %bucle_arc_release.exit476
  %tidp.i482 = getelementptr i8, ptr %380, i64 -8
  %tid.i483 = load i32, ptr %tidp.i482, align 4
  %416 = add i32 %tid.i483, -1
  %417 = icmp ult i32 %416, 63
  br i1 %417, label %lookup_desc.i485, label %skip_dtor.i484

lookup_desc.i485:                                 ; preds = %do_free.i481
  %idx.i486 = zext nneg i32 %tid.i483 to i64
  %slot.i487 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i486
  %desc.i488 = load ptr, ptr %slot.i487, align 8
  %418 = icmp eq ptr %desc.i488, null
  br i1 %418, label %skip_dtor.i484, label %read_dtor.i489

read_dtor.i489:                                   ; preds = %lookup_desc.i485
  %dtorp.i490 = getelementptr inbounds nuw i8, ptr %desc.i488, i64 16
  %dtor.i491 = load ptr, ptr %dtorp.i490, align 8
  %419 = icmp eq ptr %dtor.i491, null
  br i1 %419, label %skip_dtor.i484, label %call_dtor.i492

call_dtor.i492:                                   ; preds = %read_dtor.i489
  tail call void %dtor.i491(ptr nonnull %380)
  br label %skip_dtor.i484

skip_dtor.i484:                                   ; preds = %call_dtor.i492, %read_dtor.i489, %lookup_desc.i485, %do_free.i481
  tail call void @free(ptr %hdr.i478)
  br label %bucle_arc_release.exit493

bucle_arc_release.exit493:                        ; preds = %bucle_arc_release.exit476, %skip_dtor.i484
  %420 = load ptr, ptr @__bucle.src.1.p, align 8
  %421 = icmp eq ptr %420, null
  br i1 %421, label %dispose.done3, label %dispose.release2

dispose.release2:                                 ; preds = %bucle_arc_release.exit493
  %422 = load ptr, ptr %420, align 8
  %423 = icmp eq ptr %422, null
  br i1 %423, label %bucle_arc_release.exit510, label %do_release.i494

do_release.i494:                                  ; preds = %dispose.release2
  %hdr.i495 = getelementptr i8, ptr %422, i64 -16
  %rc.i496 = load i64, ptr %hdr.i495, align 4
  %rc1.i497 = add i64 %rc.i496, -1
  store i64 %rc1.i497, ptr %hdr.i495, align 4
  %424 = icmp eq i64 %rc1.i497, 0
  br i1 %424, label %do_free.i498, label %bucle_arc_release.exit510

do_free.i498:                                     ; preds = %do_release.i494
  %tidp.i499 = getelementptr i8, ptr %422, i64 -8
  %tid.i500 = load i32, ptr %tidp.i499, align 4
  %425 = add i32 %tid.i500, -1
  %426 = icmp ult i32 %425, 63
  br i1 %426, label %lookup_desc.i502, label %skip_dtor.i501

lookup_desc.i502:                                 ; preds = %do_free.i498
  %idx.i503 = zext nneg i32 %tid.i500 to i64
  %slot.i504 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i503
  %desc.i505 = load ptr, ptr %slot.i504, align 8
  %427 = icmp eq ptr %desc.i505, null
  br i1 %427, label %skip_dtor.i501, label %read_dtor.i506

read_dtor.i506:                                   ; preds = %lookup_desc.i502
  %dtorp.i507 = getelementptr inbounds nuw i8, ptr %desc.i505, i64 16
  %dtor.i508 = load ptr, ptr %dtorp.i507, align 8
  %428 = icmp eq ptr %dtor.i508, null
  br i1 %428, label %skip_dtor.i501, label %call_dtor.i509

call_dtor.i509:                                   ; preds = %read_dtor.i506
  tail call void %dtor.i508(ptr nonnull %422)
  br label %skip_dtor.i501

skip_dtor.i501:                                   ; preds = %call_dtor.i509, %read_dtor.i506, %lookup_desc.i502, %do_free.i498
  tail call void @free(ptr %hdr.i495)
  br label %bucle_arc_release.exit510

bucle_arc_release.exit510:                        ; preds = %dispose.release2, %do_release.i494, %skip_dtor.i501
  %429 = getelementptr inbounds nuw i8, ptr %420, i64 24
  %430 = load ptr, ptr %429, align 8
  %431 = icmp eq ptr %430, null
  br i1 %431, label %bucle_arc_release.exit527, label %do_release.i511

do_release.i511:                                  ; preds = %bucle_arc_release.exit510
  %hdr.i512 = getelementptr i8, ptr %430, i64 -16
  %rc.i513 = load i64, ptr %hdr.i512, align 4
  %rc1.i514 = add i64 %rc.i513, -1
  store i64 %rc1.i514, ptr %hdr.i512, align 4
  %432 = icmp eq i64 %rc1.i514, 0
  br i1 %432, label %do_free.i515, label %bucle_arc_release.exit527

do_free.i515:                                     ; preds = %do_release.i511
  %tidp.i516 = getelementptr i8, ptr %430, i64 -8
  %tid.i517 = load i32, ptr %tidp.i516, align 4
  %433 = add i32 %tid.i517, -1
  %434 = icmp ult i32 %433, 63
  br i1 %434, label %lookup_desc.i519, label %skip_dtor.i518

lookup_desc.i519:                                 ; preds = %do_free.i515
  %idx.i520 = zext nneg i32 %tid.i517 to i64
  %slot.i521 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i520
  %desc.i522 = load ptr, ptr %slot.i521, align 8
  %435 = icmp eq ptr %desc.i522, null
  br i1 %435, label %skip_dtor.i518, label %read_dtor.i523

read_dtor.i523:                                   ; preds = %lookup_desc.i519
  %dtorp.i524 = getelementptr inbounds nuw i8, ptr %desc.i522, i64 16
  %dtor.i525 = load ptr, ptr %dtorp.i524, align 8
  %436 = icmp eq ptr %dtor.i525, null
  br i1 %436, label %skip_dtor.i518, label %call_dtor.i526

call_dtor.i526:                                   ; preds = %read_dtor.i523
  tail call void %dtor.i525(ptr nonnull %430)
  br label %skip_dtor.i518

skip_dtor.i518:                                   ; preds = %call_dtor.i526, %read_dtor.i523, %lookup_desc.i519, %do_free.i515
  tail call void @free(ptr %hdr.i512)
  br label %bucle_arc_release.exit527

bucle_arc_release.exit527:                        ; preds = %bucle_arc_release.exit510, %do_release.i511, %skip_dtor.i518
  %437 = getelementptr inbounds nuw i8, ptr %420, i64 32
  %438 = load ptr, ptr %437, align 8
  %439 = icmp eq ptr %438, null
  br i1 %439, label %bucle_arc_release.exit544, label %do_release.i528

do_release.i528:                                  ; preds = %bucle_arc_release.exit527
  %hdr.i529 = getelementptr i8, ptr %438, i64 -16
  %rc.i530 = load i64, ptr %hdr.i529, align 4
  %rc1.i531 = add i64 %rc.i530, -1
  store i64 %rc1.i531, ptr %hdr.i529, align 4
  %440 = icmp eq i64 %rc1.i531, 0
  br i1 %440, label %do_free.i532, label %bucle_arc_release.exit544

do_free.i532:                                     ; preds = %do_release.i528
  %tidp.i533 = getelementptr i8, ptr %438, i64 -8
  %tid.i534 = load i32, ptr %tidp.i533, align 4
  %441 = add i32 %tid.i534, -1
  %442 = icmp ult i32 %441, 63
  br i1 %442, label %lookup_desc.i536, label %skip_dtor.i535

lookup_desc.i536:                                 ; preds = %do_free.i532
  %idx.i537 = zext nneg i32 %tid.i534 to i64
  %slot.i538 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i537
  %desc.i539 = load ptr, ptr %slot.i538, align 8
  %443 = icmp eq ptr %desc.i539, null
  br i1 %443, label %skip_dtor.i535, label %read_dtor.i540

read_dtor.i540:                                   ; preds = %lookup_desc.i536
  %dtorp.i541 = getelementptr inbounds nuw i8, ptr %desc.i539, i64 16
  %dtor.i542 = load ptr, ptr %dtorp.i541, align 8
  %444 = icmp eq ptr %dtor.i542, null
  br i1 %444, label %skip_dtor.i535, label %call_dtor.i543

call_dtor.i543:                                   ; preds = %read_dtor.i540
  tail call void %dtor.i542(ptr nonnull %438)
  br label %skip_dtor.i535

skip_dtor.i535:                                   ; preds = %call_dtor.i543, %read_dtor.i540, %lookup_desc.i536, %do_free.i532
  tail call void @free(ptr %hdr.i529)
  br label %bucle_arc_release.exit544

bucle_arc_release.exit544:                        ; preds = %bucle_arc_release.exit527, %do_release.i528, %skip_dtor.i535
  %445 = getelementptr inbounds nuw i8, ptr %420, i64 40
  %446 = load ptr, ptr %445, align 8
  %447 = icmp eq ptr %446, null
  br i1 %447, label %dispose.done3, label %do_release.i545

do_release.i545:                                  ; preds = %bucle_arc_release.exit544
  %hdr.i546 = getelementptr i8, ptr %446, i64 -16
  %rc.i547 = load i64, ptr %hdr.i546, align 4
  %rc1.i548 = add i64 %rc.i547, -1
  store i64 %rc1.i548, ptr %hdr.i546, align 4
  %448 = icmp eq i64 %rc1.i548, 0
  br i1 %448, label %do_free.i549, label %dispose.done3

do_free.i549:                                     ; preds = %do_release.i545
  %tidp.i550 = getelementptr i8, ptr %446, i64 -8
  %tid.i551 = load i32, ptr %tidp.i550, align 4
  %449 = add i32 %tid.i551, -1
  %450 = icmp ult i32 %449, 63
  br i1 %450, label %lookup_desc.i553, label %skip_dtor.i552

lookup_desc.i553:                                 ; preds = %do_free.i549
  %idx.i554 = zext nneg i32 %tid.i551 to i64
  %slot.i555 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i554
  %desc.i556 = load ptr, ptr %slot.i555, align 8
  %451 = icmp eq ptr %desc.i556, null
  br i1 %451, label %skip_dtor.i552, label %read_dtor.i557

read_dtor.i557:                                   ; preds = %lookup_desc.i553
  %dtorp.i558 = getelementptr inbounds nuw i8, ptr %desc.i556, i64 16
  %dtor.i559 = load ptr, ptr %dtorp.i558, align 8
  %452 = icmp eq ptr %dtor.i559, null
  br i1 %452, label %skip_dtor.i552, label %call_dtor.i560

call_dtor.i560:                                   ; preds = %read_dtor.i557
  tail call void %dtor.i559(ptr nonnull %446)
  br label %skip_dtor.i552

skip_dtor.i552:                                   ; preds = %call_dtor.i560, %read_dtor.i557, %lookup_desc.i553, %do_free.i549
  tail call void @free(ptr %hdr.i546)
  br label %dispose.done3

dispose.done3:                                    ; preds = %skip_dtor.i552, %do_release.i545, %bucle_arc_release.exit544, %bucle_arc_release.exit493
  tail call void @free(ptr %420)
  %453 = load ptr, ptr @__bucle.src.1.r, align 16
  %454 = icmp eq ptr %453, null
  br i1 %454, label %bucle_arc_release.exit578, label %do_release.i562

do_release.i562:                                  ; preds = %dispose.done3
  %hdr.i563 = getelementptr i8, ptr %453, i64 -16
  %rc.i564 = load i64, ptr %hdr.i563, align 4
  %rc1.i565 = add i64 %rc.i564, -1
  store i64 %rc1.i565, ptr %hdr.i563, align 4
  %455 = icmp eq i64 %rc1.i565, 0
  br i1 %455, label %do_free.i566, label %bucle_arc_release.exit578

do_free.i566:                                     ; preds = %do_release.i562
  %tidp.i567 = getelementptr i8, ptr %453, i64 -8
  %tid.i568 = load i32, ptr %tidp.i567, align 4
  %456 = add i32 %tid.i568, -1
  %457 = icmp ult i32 %456, 63
  br i1 %457, label %lookup_desc.i570, label %skip_dtor.i569

lookup_desc.i570:                                 ; preds = %do_free.i566
  %idx.i571 = zext nneg i32 %tid.i568 to i64
  %slot.i572 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i571
  %desc.i573 = load ptr, ptr %slot.i572, align 8
  %458 = icmp eq ptr %desc.i573, null
  br i1 %458, label %skip_dtor.i569, label %read_dtor.i574

read_dtor.i574:                                   ; preds = %lookup_desc.i570
  %dtorp.i575 = getelementptr inbounds nuw i8, ptr %desc.i573, i64 16
  %dtor.i576 = load ptr, ptr %dtorp.i575, align 8
  %459 = icmp eq ptr %dtor.i576, null
  br i1 %459, label %skip_dtor.i569, label %call_dtor.i577

call_dtor.i577:                                   ; preds = %read_dtor.i574
  tail call void %dtor.i576(ptr nonnull %453)
  br label %skip_dtor.i569

skip_dtor.i569:                                   ; preds = %call_dtor.i577, %read_dtor.i574, %lookup_desc.i570, %do_free.i566
  tail call void @free(ptr %hdr.i563)
  br label %bucle_arc_release.exit578

bucle_arc_release.exit578:                        ; preds = %dispose.done3, %do_release.i562, %skip_dtor.i569
  %460 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 24), align 8
  %461 = icmp eq ptr %460, null
  br i1 %461, label %bucle_arc_release.exit595, label %do_release.i579

do_release.i579:                                  ; preds = %bucle_arc_release.exit578
  %hdr.i580 = getelementptr i8, ptr %460, i64 -16
  %rc.i581 = load i64, ptr %hdr.i580, align 4
  %rc1.i582 = add i64 %rc.i581, -1
  store i64 %rc1.i582, ptr %hdr.i580, align 4
  %462 = icmp eq i64 %rc1.i582, 0
  br i1 %462, label %do_free.i583, label %bucle_arc_release.exit595

do_free.i583:                                     ; preds = %do_release.i579
  %tidp.i584 = getelementptr i8, ptr %460, i64 -8
  %tid.i585 = load i32, ptr %tidp.i584, align 4
  %463 = add i32 %tid.i585, -1
  %464 = icmp ult i32 %463, 63
  br i1 %464, label %lookup_desc.i587, label %skip_dtor.i586

lookup_desc.i587:                                 ; preds = %do_free.i583
  %idx.i588 = zext nneg i32 %tid.i585 to i64
  %slot.i589 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i588
  %desc.i590 = load ptr, ptr %slot.i589, align 8
  %465 = icmp eq ptr %desc.i590, null
  br i1 %465, label %skip_dtor.i586, label %read_dtor.i591

read_dtor.i591:                                   ; preds = %lookup_desc.i587
  %dtorp.i592 = getelementptr inbounds nuw i8, ptr %desc.i590, i64 16
  %dtor.i593 = load ptr, ptr %dtorp.i592, align 8
  %466 = icmp eq ptr %dtor.i593, null
  br i1 %466, label %skip_dtor.i586, label %call_dtor.i594

call_dtor.i594:                                   ; preds = %read_dtor.i591
  tail call void %dtor.i593(ptr nonnull %460)
  br label %skip_dtor.i586

skip_dtor.i586:                                   ; preds = %call_dtor.i594, %read_dtor.i591, %lookup_desc.i587, %do_free.i583
  tail call void @free(ptr %hdr.i580)
  br label %bucle_arc_release.exit595

bucle_arc_release.exit595:                        ; preds = %bucle_arc_release.exit578, %do_release.i579, %skip_dtor.i586
  %467 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 32), align 16
  %468 = icmp eq ptr %467, null
  br i1 %468, label %bucle_arc_release.exit612, label %do_release.i596

do_release.i596:                                  ; preds = %bucle_arc_release.exit595
  %hdr.i597 = getelementptr i8, ptr %467, i64 -16
  %rc.i598 = load i64, ptr %hdr.i597, align 4
  %rc1.i599 = add i64 %rc.i598, -1
  store i64 %rc1.i599, ptr %hdr.i597, align 4
  %469 = icmp eq i64 %rc1.i599, 0
  br i1 %469, label %do_free.i600, label %bucle_arc_release.exit612

do_free.i600:                                     ; preds = %do_release.i596
  %tidp.i601 = getelementptr i8, ptr %467, i64 -8
  %tid.i602 = load i32, ptr %tidp.i601, align 4
  %470 = add i32 %tid.i602, -1
  %471 = icmp ult i32 %470, 63
  br i1 %471, label %lookup_desc.i604, label %skip_dtor.i603

lookup_desc.i604:                                 ; preds = %do_free.i600
  %idx.i605 = zext nneg i32 %tid.i602 to i64
  %slot.i606 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i605
  %desc.i607 = load ptr, ptr %slot.i606, align 8
  %472 = icmp eq ptr %desc.i607, null
  br i1 %472, label %skip_dtor.i603, label %read_dtor.i608

read_dtor.i608:                                   ; preds = %lookup_desc.i604
  %dtorp.i609 = getelementptr inbounds nuw i8, ptr %desc.i607, i64 16
  %dtor.i610 = load ptr, ptr %dtorp.i609, align 8
  %473 = icmp eq ptr %dtor.i610, null
  br i1 %473, label %skip_dtor.i603, label %call_dtor.i611

call_dtor.i611:                                   ; preds = %read_dtor.i608
  tail call void %dtor.i610(ptr nonnull %467)
  br label %skip_dtor.i603

skip_dtor.i603:                                   ; preds = %call_dtor.i611, %read_dtor.i608, %lookup_desc.i604, %do_free.i600
  tail call void @free(ptr %hdr.i597)
  br label %bucle_arc_release.exit612

bucle_arc_release.exit612:                        ; preds = %bucle_arc_release.exit595, %do_release.i596, %skip_dtor.i603
  %474 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 40), align 8
  %475 = icmp eq ptr %474, null
  br i1 %475, label %bucle_arc_release.exit629, label %do_release.i613

do_release.i613:                                  ; preds = %bucle_arc_release.exit612
  %hdr.i614 = getelementptr i8, ptr %474, i64 -16
  %rc.i615 = load i64, ptr %hdr.i614, align 4
  %rc1.i616 = add i64 %rc.i615, -1
  store i64 %rc1.i616, ptr %hdr.i614, align 4
  %476 = icmp eq i64 %rc1.i616, 0
  br i1 %476, label %do_free.i617, label %bucle_arc_release.exit629

do_free.i617:                                     ; preds = %do_release.i613
  %tidp.i618 = getelementptr i8, ptr %474, i64 -8
  %tid.i619 = load i32, ptr %tidp.i618, align 4
  %477 = add i32 %tid.i619, -1
  %478 = icmp ult i32 %477, 63
  br i1 %478, label %lookup_desc.i621, label %skip_dtor.i620

lookup_desc.i621:                                 ; preds = %do_free.i617
  %idx.i622 = zext nneg i32 %tid.i619 to i64
  %slot.i623 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i622
  %desc.i624 = load ptr, ptr %slot.i623, align 8
  %479 = icmp eq ptr %desc.i624, null
  br i1 %479, label %skip_dtor.i620, label %read_dtor.i625

read_dtor.i625:                                   ; preds = %lookup_desc.i621
  %dtorp.i626 = getelementptr inbounds nuw i8, ptr %desc.i624, i64 16
  %dtor.i627 = load ptr, ptr %dtorp.i626, align 8
  %480 = icmp eq ptr %dtor.i627, null
  br i1 %480, label %skip_dtor.i620, label %call_dtor.i628

call_dtor.i628:                                   ; preds = %read_dtor.i625
  tail call void %dtor.i627(ptr nonnull %474)
  br label %skip_dtor.i620

skip_dtor.i620:                                   ; preds = %call_dtor.i628, %read_dtor.i625, %lookup_desc.i621, %do_free.i617
  tail call void @free(ptr %hdr.i614)
  br label %bucle_arc_release.exit629

bucle_arc_release.exit629:                        ; preds = %bucle_arc_release.exit612, %do_release.i613, %skip_dtor.i620
  %481 = load ptr, ptr @__bucle.src.1.s, align 8
  %482 = icmp eq ptr %481, null
  br i1 %482, label %bucle_arc_release.exit646, label %do_release.i630

do_release.i630:                                  ; preds = %bucle_arc_release.exit629
  %hdr.i631 = getelementptr i8, ptr %481, i64 -16
  %rc.i632 = load i64, ptr %hdr.i631, align 4
  %rc1.i633 = add i64 %rc.i632, -1
  store i64 %rc1.i633, ptr %hdr.i631, align 4
  %483 = icmp eq i64 %rc1.i633, 0
  br i1 %483, label %do_free.i634, label %bucle_arc_release.exit646

do_free.i634:                                     ; preds = %do_release.i630
  %tidp.i635 = getelementptr i8, ptr %481, i64 -8
  %tid.i636 = load i32, ptr %tidp.i635, align 4
  %484 = add i32 %tid.i636, -1
  %485 = icmp ult i32 %484, 63
  br i1 %485, label %lookup_desc.i638, label %skip_dtor.i637

lookup_desc.i638:                                 ; preds = %do_free.i634
  %idx.i639 = zext nneg i32 %tid.i636 to i64
  %slot.i640 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i639
  %desc.i641 = load ptr, ptr %slot.i640, align 8
  %486 = icmp eq ptr %desc.i641, null
  br i1 %486, label %skip_dtor.i637, label %read_dtor.i642

read_dtor.i642:                                   ; preds = %lookup_desc.i638
  %dtorp.i643 = getelementptr inbounds nuw i8, ptr %desc.i641, i64 16
  %dtor.i644 = load ptr, ptr %dtorp.i643, align 8
  %487 = icmp eq ptr %dtor.i644, null
  br i1 %487, label %skip_dtor.i637, label %call_dtor.i645

call_dtor.i645:                                   ; preds = %read_dtor.i642
  tail call void %dtor.i644(ptr nonnull %481)
  br label %skip_dtor.i637

skip_dtor.i637:                                   ; preds = %call_dtor.i645, %read_dtor.i642, %lookup_desc.i638, %do_free.i634
  tail call void @free(ptr %hdr.i631)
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

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #4

; Function Attrs: mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite)
declare void @free(ptr allocptr noundef captures(none)) local_unnamed_addr #5

; Function Attrs: mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define internal void @pascal_string_arc_destructor(ptr noundef readonly captures(none) %0) #6 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !14
  tail call void @free(ptr noundef %3)
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @pascal_strings_init() local_unnamed_addr #7 {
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
  %2 = load i32, ptr @kPascalStringTypeId, align 4, !tbaa !5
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
  store i32 %count.i4.pre, ptr @kPascalStringTypeId, align 4, !tbaa !5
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #16
  unreachable

18:                                               ; preds = %bucle_arc_alloc.exit
  store i64 0, ptr %payload.i, align 8, !tbaa !20
  %19 = getelementptr i8, ptr %hdr.i, i64 24
  store i64 %0, ptr %19, align 8, !tbaa !21
  %20 = add i64 %0, 1
  %21 = icmp slt i64 %20, 0
  br i1 %21, label %22, label %23

22:                                               ; preds = %18
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str, i64 noundef %20) #16
  unreachable

23:                                               ; preds = %18
  %24 = tail call i64 @llvm.umax.i64(i64 %20, i64 1)
  %25 = tail call ptr @malloc(i64 noundef %24) #17
  %26 = icmp eq ptr %25, null
  br i1 %26, label %27, label %28

27:                                               ; preds = %23
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #16
  unreachable

28:                                               ; preds = %23
  %29 = getelementptr i8, ptr %hdr.i, i64 32
  store ptr %25, ptr %29, align 8, !tbaa !14
  store i8 0, ptr %25, align 1, !tbaa !19
  ret ptr %payload.i
}

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias noundef ptr @bucle_arc_alloc(i32 noundef %0) local_unnamed_addr #8 {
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
declare i64 @llvm.umax.i64(i64, i64) #9

; Function Attrs: nofree nounwind uwtable
define dso_local noundef nonnull ptr @pascal_string_from_literal(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #10 {
  %3 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %1)
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 16
  %5 = load ptr, ptr %4, align 8, !tbaa !14
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %5, ptr align 1 %0, i64 %1, i1 false)
  %6 = load ptr, ptr %4, align 8, !tbaa !14
  %7 = getelementptr inbounds i8, ptr %6, i64 %1
  store i8 0, ptr %7, align 1, !tbaa !19
  store i64 %1, ptr %3, align 8, !tbaa !20
  ret ptr %3
}

; Function Attrs: nofree nounwind uwtable
define dso_local nonnull ptr @pascal_string_concat(ptr noundef readonly captures(address_is_null) %0, ptr noundef readonly captures(address_is_null) %1) local_unnamed_addr #10 {
  %3 = icmp eq ptr %0, null
  br i1 %3, label %6, label %4

4:                                                ; preds = %2
  %5 = load i64, ptr %0, align 8, !tbaa !20
  br label %6

6:                                                ; preds = %2, %4
  %7 = phi i64 [ %5, %4 ], [ 0, %2 ]
  %8 = icmp eq ptr %1, null
  br i1 %8, label %11, label %9

9:                                                ; preds = %6
  %10 = load i64, ptr %1, align 8, !tbaa !20
  br label %11

11:                                               ; preds = %6, %9
  %12 = phi i64 [ %10, %9 ], [ 0, %6 ]
  %13 = add i64 %12, %7
  %14 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %13)
  %15 = getelementptr inbounds nuw i8, ptr %14, i64 16
  %16 = load ptr, ptr %15, align 8, !tbaa !14
  br i1 %3, label %20, label %17

17:                                               ; preds = %11
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %19 = load ptr, ptr %18, align 8, !tbaa !14
  br label %20

20:                                               ; preds = %11, %17
  %21 = phi ptr [ %19, %17 ], [ @kPascalEmptyStringData, %11 ]
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %16, ptr align 1 %21, i64 %7, i1 false)
  %22 = load ptr, ptr %15, align 8, !tbaa !14
  br i1 %8, label %26, label %23

23:                                               ; preds = %20
  %24 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %25 = load ptr, ptr %24, align 8, !tbaa !14
  br label %26

26:                                               ; preds = %20, %23
  %27 = phi ptr [ %25, %23 ], [ @kPascalEmptyStringData, %20 ]
  %28 = getelementptr inbounds i8, ptr %22, i64 %7
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %28, ptr align 1 %27, i64 %12, i1 false)
  %29 = load ptr, ptr %15, align 8, !tbaa !14
  %30 = getelementptr inbounds i8, ptr %29, i64 %13
  store i8 0, ptr %30, align 1, !tbaa !19
  store i64 %13, ptr %14, align 8, !tbaa !20
  ret ptr %14
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @write_cstr(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #10 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %6, label %3

3:                                                ; preds = %1
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %5 = load ptr, ptr %4, align 8, !tbaa !14
  br label %6

6:                                                ; preds = %1, %3
  %7 = phi ptr [ %5, %3 ], [ @kPascalEmptyStringData, %1 ]
  %8 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %7) #16
  ret void
}

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #11

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #12 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef nonnull @.str.9) #16
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %0) #16
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #18
  unreachable
}

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #13

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #12 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef nonnull @.str.2.11) #16
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %0) #16
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef nonnull @.str.3) #16
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %1) #16
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.16)
  tail call void @exit(i32 noundef 1) #18
  unreachable
}

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #14

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #14

; Function Attrs: nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite)
declare noalias noundef ptr @calloc(i64 noundef, i64 noundef) local_unnamed_addr #15

attributes #0 = { uwtable }
attributes #1 = { nofree nounwind uwtable }
attributes #2 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" }
attributes #3 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable }
attributes #4 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #5 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" }
attributes #6 = { mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #7 = { nofree nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #8 = { mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem0: none, target_mem1: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #9 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #10 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #11 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #12 = { cold nofree noreturn nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #13 = { nofree noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #14 = { nofree nounwind }
attributes #15 = { nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" }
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
!19 = !{!7, !7, i64 0}
!20 = !{!15, !16, i64 0}
!21 = !{!15, !16, i64 8}
