; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@__bucle.src.1.p = local_unnamed_addr global ptr null
@__bucle.src.1.g = local_unnamed_addr global ptr null
@__bucle.src.1.i = local_unnamed_addr global i64 0
@.str.lit.10 = private unnamed_addr constant [4 x i8] c"one\00", align 1
@.str.lit.22 = private unnamed_addr constant [6 x i8] c"three\00", align 1
@.str.lit.92 = private unnamed_addr constant [4 x i8] c"new\00", align 1
@kPascalStringTypeId = internal unnamed_addr global i32 0, align 4
@kPascalStringDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str, i64 24, ptr @pascal_string_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str = private unnamed_addr constant [7 x i8] c"string\00", align 1
@kPascalEmptyStringData = internal global [1 x i8] zeroinitializer, align 1
@.str.6 = private unnamed_addr constant [13 x i8] c"array index \00", align 1
@.str.7 = private unnamed_addr constant [16 x i8] c" out of range [\00", align 1
@.str.8 = private unnamed_addr constant [3 x i8] c", \00", align 1
@.str.15 = private unnamed_addr constant [34 x i8] c"runtime error: out of memory in '\00", align 1
@.str.3.18 = private unnamed_addr constant [15 x i8] c"' cannot hold \00", align 1
@.fmt.i64 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat
@.bucle_arc_site = private unnamed_addr constant [18 x i8] c"ARC type registry\00", align 1
@pool_current_page = internal unnamed_addr global [17 x ptr] zeroinitializer, align 16
@.str.26 = private unnamed_addr constant [5 x i8] c"free\00", align 1
@pool_empty_count = internal unnamed_addr global i32 0, align 4
@pool_empty_pages = internal unnamed_addr global ptr null, align 8
@.str.1.27 = private unnamed_addr constant [8 x i8] c"realloc\00", align 1
@pool_partial_pages = internal unnamed_addr global [17 x ptr] zeroinitializer, align 16
@.str.2.28 = private unnamed_addr constant [17 x i8] c"runtime error: '\00", align 1
@.str.4.30 = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@str = private unnamed_addr constant [2 x i8] c")\00", align 1
@str.39 = private unnamed_addr constant [2 x i8] c"'\00", align 1
@str.40 = private unnamed_addr constant [10 x i8] c" elements\00", align 1
@str.41 = private unnamed_addr constant [52 x i8] c"' of a block the program allocator did not allocate\00", align 1

; Function Attrs: uwtable
define noundef i32 @main() local_unnamed_addr #0 {
entry:
  %0 = load i32, ptr @kPascalStringTypeId, align 4, !tbaa !9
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
  store i32 %count.i.i, ptr @kPascalStringTypeId, align 4, !tbaa !9
  br label %pascal_strings_init.exit

pascal_strings_init.exit:                         ; preds = %entry, %bucle_arc_register_type.exit.i
  %6 = tail call dereferenceable_or_null(24) ptr @bucle_pool_malloc(i64 24)
  %7 = icmp eq ptr %6, null
  br i1 %7, label %oom.err0, label %oom.ok1

oom.err0:                                         ; preds = %pascal_strings_init.exit
  tail call void @bucle_rt_out_of_memory(ptr nonnull @.str.lit.92)
  unreachable

oom.ok1:                                          ; preds = %pascal_strings_init.exit
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(24) %6, i8 0, i64 24, i1 false)
  store ptr %6, ptr @__bucle.src.1.p, align 8
  %8 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 3)
  %9 = getelementptr inbounds nuw i8, ptr %8, i64 16
  %10 = load ptr, ptr %9, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(3) %10, ptr noundef nonnull align 1 dereferenceable(3) @.str.lit.10, i64 3, i1 false)
  %11 = load ptr, ptr %9, align 8, !tbaa !18
  %12 = getelementptr inbounds nuw i8, ptr %11, i64 3
  store i8 0, ptr %12, align 1, !tbaa !23
  store i64 3, ptr %8, align 8, !tbaa !24
  %13 = load ptr, ptr @__bucle.src.1.p, align 8
  %hdr.i = getelementptr i8, ptr %8, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 8
  %14 = add i64 %rc.i, 1
  store i64 %14, ptr %hdr.i, align 8
  %15 = load ptr, ptr %13, align 8
  %16 = icmp eq ptr %15, null
  br i1 %16, label %bucle_arc_release.exit, label %do_release.i

do_release.i:                                     ; preds = %oom.ok1
  %hdr.i5 = getelementptr i8, ptr %15, i64 -16
  %rc.i6 = load i64, ptr %hdr.i5, align 4
  %rc1.i = add i64 %rc.i6, -1
  store i64 %rc1.i, ptr %hdr.i5, align 4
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
  tail call void @bucle_pool_free(ptr %hdr.i5)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %oom.ok1, %do_release.i, %skip_dtor.i
  store ptr %8, ptr %13, align 8
  %rc.i9 = load i64, ptr %hdr.i, align 4
  %rc1.i10 = add i64 %rc.i9, -1
  store i64 %rc1.i10, ptr %hdr.i, align 4
  %22 = icmp eq i64 %rc1.i10, 0
  br i1 %22, label %do_free.i11, label %bucle_arc_release.exit23

do_free.i11:                                      ; preds = %bucle_arc_release.exit
  %tidp.i12 = getelementptr i8, ptr %8, i64 -8
  %tid.i13 = load i32, ptr %tidp.i12, align 4
  %23 = add i32 %tid.i13, -1
  %24 = icmp ult i32 %23, 63
  br i1 %24, label %lookup_desc.i15, label %skip_dtor.i14

lookup_desc.i15:                                  ; preds = %do_free.i11
  %idx.i16 = zext nneg i32 %tid.i13 to i64
  %slot.i17 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i16
  %desc.i18 = load ptr, ptr %slot.i17, align 8
  %25 = icmp eq ptr %desc.i18, null
  br i1 %25, label %skip_dtor.i14, label %read_dtor.i19

read_dtor.i19:                                    ; preds = %lookup_desc.i15
  %dtorp.i20 = getelementptr inbounds nuw i8, ptr %desc.i18, i64 16
  %dtor.i21 = load ptr, ptr %dtorp.i20, align 8
  %26 = icmp eq ptr %dtor.i21, null
  br i1 %26, label %skip_dtor.i14, label %call_dtor.i22

call_dtor.i22:                                    ; preds = %read_dtor.i19
  tail call void %dtor.i21(ptr nonnull %8)
  br label %skip_dtor.i14

skip_dtor.i14:                                    ; preds = %call_dtor.i22, %read_dtor.i19, %lookup_desc.i15, %do_free.i11
  tail call void @bucle_pool_free(ptr %hdr.i)
  br label %bucle_arc_release.exit23

bucle_arc_release.exit23:                         ; preds = %bucle_arc_release.exit, %skip_dtor.i14
  %27 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 5)
  %28 = getelementptr inbounds nuw i8, ptr %27, i64 16
  %29 = load ptr, ptr %28, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(5) %29, ptr noundef nonnull align 1 dereferenceable(5) @.str.lit.22, i64 5, i1 false)
  %30 = load ptr, ptr %28, align 8, !tbaa !18
  %31 = getelementptr inbounds nuw i8, ptr %30, i64 5
  store i8 0, ptr %31, align 1, !tbaa !23
  store i64 5, ptr %27, align 8, !tbaa !24
  %32 = load ptr, ptr @__bucle.src.1.p, align 8
  %33 = getelementptr inbounds nuw i8, ptr %32, i64 16
  %hdr.i24 = getelementptr i8, ptr %27, i64 -16
  %rc.i25 = load i64, ptr %hdr.i24, align 8
  %34 = add i64 %rc.i25, 1
  store i64 %34, ptr %hdr.i24, align 8
  %35 = load ptr, ptr %33, align 8
  %36 = icmp eq ptr %35, null
  br i1 %36, label %bucle_arc_release.exit42, label %do_release.i26

do_release.i26:                                   ; preds = %bucle_arc_release.exit23
  %hdr.i27 = getelementptr i8, ptr %35, i64 -16
  %rc.i28 = load i64, ptr %hdr.i27, align 4
  %rc1.i29 = add i64 %rc.i28, -1
  store i64 %rc1.i29, ptr %hdr.i27, align 4
  %37 = icmp eq i64 %rc1.i29, 0
  br i1 %37, label %do_free.i30, label %bucle_arc_release.exit42

do_free.i30:                                      ; preds = %do_release.i26
  %tidp.i31 = getelementptr i8, ptr %35, i64 -8
  %tid.i32 = load i32, ptr %tidp.i31, align 4
  %38 = add i32 %tid.i32, -1
  %39 = icmp ult i32 %38, 63
  br i1 %39, label %lookup_desc.i34, label %skip_dtor.i33

lookup_desc.i34:                                  ; preds = %do_free.i30
  %idx.i35 = zext nneg i32 %tid.i32 to i64
  %slot.i36 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i35
  %desc.i37 = load ptr, ptr %slot.i36, align 8
  %40 = icmp eq ptr %desc.i37, null
  br i1 %40, label %skip_dtor.i33, label %read_dtor.i38

read_dtor.i38:                                    ; preds = %lookup_desc.i34
  %dtorp.i39 = getelementptr inbounds nuw i8, ptr %desc.i37, i64 16
  %dtor.i40 = load ptr, ptr %dtorp.i39, align 8
  %41 = icmp eq ptr %dtor.i40, null
  br i1 %41, label %skip_dtor.i33, label %call_dtor.i41

call_dtor.i41:                                    ; preds = %read_dtor.i38
  tail call void %dtor.i40(ptr nonnull %35)
  br label %skip_dtor.i33

skip_dtor.i33:                                    ; preds = %call_dtor.i41, %read_dtor.i38, %lookup_desc.i34, %do_free.i30
  tail call void @bucle_pool_free(ptr %hdr.i27)
  br label %bucle_arc_release.exit42

bucle_arc_release.exit42:                         ; preds = %bucle_arc_release.exit23, %do_release.i26, %skip_dtor.i33
  store ptr %27, ptr %33, align 8
  %rc.i45 = load i64, ptr %hdr.i24, align 4
  %rc1.i46 = add i64 %rc.i45, -1
  store i64 %rc1.i46, ptr %hdr.i24, align 4
  %42 = icmp eq i64 %rc1.i46, 0
  br i1 %42, label %do_free.i47, label %bucle_arc_release.exit59

do_free.i47:                                      ; preds = %bucle_arc_release.exit42
  %tidp.i48 = getelementptr i8, ptr %27, i64 -8
  %tid.i49 = load i32, ptr %tidp.i48, align 4
  %43 = add i32 %tid.i49, -1
  %44 = icmp ult i32 %43, 63
  br i1 %44, label %lookup_desc.i51, label %skip_dtor.i50

lookup_desc.i51:                                  ; preds = %do_free.i47
  %idx.i52 = zext nneg i32 %tid.i49 to i64
  %slot.i53 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i52
  %desc.i54 = load ptr, ptr %slot.i53, align 8
  %45 = icmp eq ptr %desc.i54, null
  br i1 %45, label %skip_dtor.i50, label %read_dtor.i55

read_dtor.i55:                                    ; preds = %lookup_desc.i51
  %dtorp.i56 = getelementptr inbounds nuw i8, ptr %desc.i54, i64 16
  %dtor.i57 = load ptr, ptr %dtorp.i56, align 8
  %46 = icmp eq ptr %dtor.i57, null
  br i1 %46, label %skip_dtor.i50, label %call_dtor.i58

call_dtor.i58:                                    ; preds = %read_dtor.i55
  tail call void %dtor.i57(ptr nonnull %27)
  br label %skip_dtor.i50

skip_dtor.i50:                                    ; preds = %call_dtor.i58, %read_dtor.i55, %lookup_desc.i51, %do_free.i47
  tail call void @bucle_pool_free(ptr %hdr.i24)
  br label %bucle_arc_release.exit59

bucle_arc_release.exit59:                         ; preds = %bucle_arc_release.exit42, %skip_dtor.i50
  %47 = load ptr, ptr @__bucle.src.1.p, align 8
  %48 = load ptr, ptr %47, align 8
  %49 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %50 = getelementptr inbounds nuw i8, ptr %49, i64 16
  %51 = load ptr, ptr %50, align 8, !tbaa !18
  store i8 33, ptr %51, align 1
  %52 = load ptr, ptr %50, align 8, !tbaa !18
  %53 = getelementptr inbounds nuw i8, ptr %52, i64 1
  store i8 0, ptr %53, align 1, !tbaa !23
  store i64 1, ptr %49, align 8, !tbaa !24
  %54 = icmp eq ptr %48, null
  br i1 %54, label %.thread, label %56

.thread:                                          ; preds = %bucle_arc_release.exit59
  %55 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  br label %pascal_string_concat.exit

56:                                               ; preds = %bucle_arc_release.exit59
  %57 = load i64, ptr %48, align 8, !tbaa !24
  %58 = add i64 %57, 1
  %59 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %58)
  %60 = getelementptr inbounds nuw i8, ptr %48, i64 16
  %61 = load ptr, ptr %60, align 8, !tbaa !18
  br label %pascal_string_concat.exit

pascal_string_concat.exit:                        ; preds = %.thread, %56
  %62 = phi ptr [ %59, %56 ], [ %55, %.thread ]
  %63 = phi i64 [ %58, %56 ], [ 1, %.thread ]
  %64 = phi i64 [ %57, %56 ], [ 0, %.thread ]
  %65 = phi ptr [ %61, %56 ], [ @kPascalEmptyStringData, %.thread ]
  %66 = getelementptr inbounds nuw i8, ptr %62, i64 16
  %67 = load ptr, ptr %66, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %67, ptr align 1 %65, i64 %64, i1 false)
  %68 = load ptr, ptr %66, align 8, !tbaa !18
  %69 = load ptr, ptr %50, align 8, !tbaa !18
  %70 = getelementptr inbounds i8, ptr %68, i64 %64
  %71 = load i8, ptr %69, align 1
  store i8 %71, ptr %70, align 1
  %72 = load ptr, ptr %66, align 8, !tbaa !18
  %73 = getelementptr inbounds i8, ptr %72, i64 %63
  store i8 0, ptr %73, align 1, !tbaa !23
  store i64 %63, ptr %62, align 8, !tbaa !24
  %74 = load ptr, ptr @__bucle.src.1.p, align 8
  %hdr.i60 = getelementptr i8, ptr %62, i64 -16
  %rc.i61 = load i64, ptr %hdr.i60, align 8
  %75 = add i64 %rc.i61, 1
  store i64 %75, ptr %hdr.i60, align 8
  %76 = load ptr, ptr %74, align 8
  %77 = icmp eq ptr %76, null
  br i1 %77, label %bucle_arc_release.exit78, label %do_release.i62

do_release.i62:                                   ; preds = %pascal_string_concat.exit
  %hdr.i63 = getelementptr i8, ptr %76, i64 -16
  %rc.i64 = load i64, ptr %hdr.i63, align 4
  %rc1.i65 = add i64 %rc.i64, -1
  store i64 %rc1.i65, ptr %hdr.i63, align 4
  %78 = icmp eq i64 %rc1.i65, 0
  br i1 %78, label %do_free.i66, label %bucle_arc_release.exit78

do_free.i66:                                      ; preds = %do_release.i62
  %tidp.i67 = getelementptr i8, ptr %76, i64 -8
  %tid.i68 = load i32, ptr %tidp.i67, align 4
  %79 = add i32 %tid.i68, -1
  %80 = icmp ult i32 %79, 63
  br i1 %80, label %lookup_desc.i70, label %skip_dtor.i69

lookup_desc.i70:                                  ; preds = %do_free.i66
  %idx.i71 = zext nneg i32 %tid.i68 to i64
  %slot.i72 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i71
  %desc.i73 = load ptr, ptr %slot.i72, align 8
  %81 = icmp eq ptr %desc.i73, null
  br i1 %81, label %skip_dtor.i69, label %read_dtor.i74

read_dtor.i74:                                    ; preds = %lookup_desc.i70
  %dtorp.i75 = getelementptr inbounds nuw i8, ptr %desc.i73, i64 16
  %dtor.i76 = load ptr, ptr %dtorp.i75, align 8
  %82 = icmp eq ptr %dtor.i76, null
  br i1 %82, label %skip_dtor.i69, label %call_dtor.i77

call_dtor.i77:                                    ; preds = %read_dtor.i74
  tail call void %dtor.i76(ptr nonnull %76)
  br label %skip_dtor.i69

skip_dtor.i69:                                    ; preds = %call_dtor.i77, %read_dtor.i74, %lookup_desc.i70, %do_free.i66
  tail call void @bucle_pool_free(ptr %hdr.i63)
  br label %bucle_arc_release.exit78

bucle_arc_release.exit78:                         ; preds = %pascal_string_concat.exit, %do_release.i62, %skip_dtor.i69
  store ptr %62, ptr %74, align 8
  %rc.i81 = load i64, ptr %hdr.i60, align 4
  %rc1.i82 = add i64 %rc.i81, -1
  store i64 %rc1.i82, ptr %hdr.i60, align 4
  %83 = icmp eq i64 %rc1.i82, 0
  br i1 %83, label %do_free.i83, label %bucle_arc_release.exit95

do_free.i83:                                      ; preds = %bucle_arc_release.exit78
  %tidp.i84 = getelementptr i8, ptr %62, i64 -8
  %tid.i85 = load i32, ptr %tidp.i84, align 4
  %84 = add i32 %tid.i85, -1
  %85 = icmp ult i32 %84, 63
  br i1 %85, label %lookup_desc.i87, label %skip_dtor.i86

lookup_desc.i87:                                  ; preds = %do_free.i83
  %idx.i88 = zext nneg i32 %tid.i85 to i64
  %slot.i89 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i88
  %desc.i90 = load ptr, ptr %slot.i89, align 8
  %86 = icmp eq ptr %desc.i90, null
  br i1 %86, label %skip_dtor.i86, label %read_dtor.i91

read_dtor.i91:                                    ; preds = %lookup_desc.i87
  %dtorp.i92 = getelementptr inbounds nuw i8, ptr %desc.i90, i64 16
  %dtor.i93 = load ptr, ptr %dtorp.i92, align 8
  %87 = icmp eq ptr %dtor.i93, null
  br i1 %87, label %skip_dtor.i86, label %call_dtor.i94

call_dtor.i94:                                    ; preds = %read_dtor.i91
  tail call void %dtor.i93(ptr nonnull %62)
  br label %skip_dtor.i86

skip_dtor.i86:                                    ; preds = %call_dtor.i94, %read_dtor.i91, %lookup_desc.i87, %do_free.i83
  tail call void @bucle_pool_free(ptr %hdr.i60)
  br label %bucle_arc_release.exit95

bucle_arc_release.exit95:                         ; preds = %bucle_arc_release.exit78, %skip_dtor.i86
  %hdr.i97 = getelementptr i8, ptr %49, i64 -16
  %rc.i98 = load i64, ptr %hdr.i97, align 4
  %rc1.i99 = add i64 %rc.i98, -1
  store i64 %rc1.i99, ptr %hdr.i97, align 4
  %88 = icmp eq i64 %rc1.i99, 0
  br i1 %88, label %do_free.i100, label %bucle_arc_release.exit112

do_free.i100:                                     ; preds = %bucle_arc_release.exit95
  %tidp.i101 = getelementptr i8, ptr %49, i64 -8
  %tid.i102 = load i32, ptr %tidp.i101, align 4
  %89 = add i32 %tid.i102, -1
  %90 = icmp ult i32 %89, 63
  br i1 %90, label %lookup_desc.i104, label %skip_dtor.i103

lookup_desc.i104:                                 ; preds = %do_free.i100
  %idx.i105 = zext nneg i32 %tid.i102 to i64
  %slot.i106 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i105
  %desc.i107 = load ptr, ptr %slot.i106, align 8
  %91 = icmp eq ptr %desc.i107, null
  br i1 %91, label %skip_dtor.i103, label %read_dtor.i108

read_dtor.i108:                                   ; preds = %lookup_desc.i104
  %dtorp.i109 = getelementptr inbounds nuw i8, ptr %desc.i107, i64 16
  %dtor.i110 = load ptr, ptr %dtorp.i109, align 8
  %92 = icmp eq ptr %dtor.i110, null
  br i1 %92, label %skip_dtor.i103, label %call_dtor.i111

call_dtor.i111:                                   ; preds = %read_dtor.i108
  tail call void %dtor.i110(ptr nonnull %49)
  br label %skip_dtor.i103

skip_dtor.i103:                                   ; preds = %call_dtor.i111, %read_dtor.i108, %lookup_desc.i104, %do_free.i100
  tail call void @bucle_pool_free(ptr %hdr.i97)
  br label %bucle_arc_release.exit112

bucle_arc_release.exit112:                        ; preds = %bucle_arc_release.exit95, %skip_dtor.i103
  store i64 1, ptr @__bucle.src.1.i, align 8
  br label %for.body3

for.body3:                                        ; preds = %bucle_arc_release.exit112, %bucle_arc_release.exit129
  %storemerge395 = phi i64 [ 1, %bucle_arc_release.exit112 ], [ %120, %bucle_arc_release.exit129 ]
  %93 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %storemerge395)
  %94 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %95 = getelementptr inbounds nuw i8, ptr %94, i64 16
  %96 = load ptr, ptr %95, align 8, !tbaa !18
  store i8 58, ptr %96, align 1
  %97 = load ptr, ptr %95, align 8, !tbaa !18
  %98 = getelementptr inbounds nuw i8, ptr %97, i64 1
  store i8 0, ptr %98, align 1, !tbaa !23
  store i64 1, ptr %94, align 8, !tbaa !24
  %99 = load ptr, ptr %95, align 8, !tbaa !18
  %100 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.30, ptr noundef %99) #23
  %101 = load i64, ptr @__bucle.src.1.i, align 8
  %102 = add i64 %101, -1
  %103 = icmp ult i64 %102, 3
  br i1 %103, label %bucle_array_index.exit, label %104

104:                                              ; preds = %for.body3
  tail call fastcc void @array_index_error(i64 noundef %101, i64 noundef 1, i64 noundef 3)
  unreachable

bucle_array_index.exit:                           ; preds = %for.body3
  %105 = load ptr, ptr @__bucle.src.1.p, align 8
  %106 = getelementptr inbounds nuw ptr, ptr %105, i64 %102
  %107 = load ptr, ptr %106, align 8
  %108 = icmp eq ptr %107, null
  br i1 %108, label %write_cstr.exit, label %109

109:                                              ; preds = %bucle_array_index.exit
  %110 = getelementptr inbounds nuw i8, ptr %107, i64 16
  %111 = load ptr, ptr %110, align 8, !tbaa !18
  br label %write_cstr.exit

write_cstr.exit:                                  ; preds = %bucle_array_index.exit, %109
  %112 = phi ptr [ %111, %109 ], [ @kPascalEmptyStringData, %bucle_array_index.exit ]
  %113 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.30, ptr noundef %112) #23
  %putchar.i = tail call i32 @putchar(i32 10)
  %hdr.i114 = getelementptr i8, ptr %94, i64 -16
  %rc.i115 = load i64, ptr %hdr.i114, align 4
  %rc1.i116 = add i64 %rc.i115, -1
  store i64 %rc1.i116, ptr %hdr.i114, align 4
  %114 = icmp eq i64 %rc1.i116, 0
  br i1 %114, label %do_free.i117, label %bucle_arc_release.exit129

do_free.i117:                                     ; preds = %write_cstr.exit
  %tidp.i118 = getelementptr i8, ptr %94, i64 -8
  %tid.i119 = load i32, ptr %tidp.i118, align 4
  %115 = add i32 %tid.i119, -1
  %116 = icmp ult i32 %115, 63
  br i1 %116, label %lookup_desc.i121, label %skip_dtor.i120

lookup_desc.i121:                                 ; preds = %do_free.i117
  %idx.i122 = zext nneg i32 %tid.i119 to i64
  %slot.i123 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i122
  %desc.i124 = load ptr, ptr %slot.i123, align 8
  %117 = icmp eq ptr %desc.i124, null
  br i1 %117, label %skip_dtor.i120, label %read_dtor.i125

read_dtor.i125:                                   ; preds = %lookup_desc.i121
  %dtorp.i126 = getelementptr inbounds nuw i8, ptr %desc.i124, i64 16
  %dtor.i127 = load ptr, ptr %dtorp.i126, align 8
  %118 = icmp eq ptr %dtor.i127, null
  br i1 %118, label %skip_dtor.i120, label %call_dtor.i128

call_dtor.i128:                                   ; preds = %read_dtor.i125
  tail call void %dtor.i127(ptr nonnull %94)
  br label %skip_dtor.i120

skip_dtor.i120:                                   ; preds = %call_dtor.i128, %read_dtor.i125, %lookup_desc.i121, %do_free.i117
  tail call void @bucle_pool_free(ptr %hdr.i114)
  br label %bucle_arc_release.exit129

bucle_arc_release.exit129:                        ; preds = %write_cstr.exit, %skip_dtor.i120
  %119 = load i64, ptr @__bucle.src.1.i, align 8
  %120 = add i64 %119, 1
  store i64 %120, ptr @__bucle.src.1.i, align 8
  %121 = icmp slt i64 %120, 4
  br i1 %121, label %for.body3, label %for.exit5

for.exit5:                                        ; preds = %bucle_arc_release.exit129
  %122 = load ptr, ptr @__bucle.src.1.p, align 8
  %123 = icmp eq ptr %122, null
  br i1 %123, label %dispose.done7, label %dispose.release6

dispose.release6:                                 ; preds = %for.exit5
  %124 = load ptr, ptr %122, align 8
  %125 = icmp eq ptr %124, null
  br i1 %125, label %bucle_arc_release.exit146, label %do_release.i130

do_release.i130:                                  ; preds = %dispose.release6
  %hdr.i131 = getelementptr i8, ptr %124, i64 -16
  %rc.i132 = load i64, ptr %hdr.i131, align 4
  %rc1.i133 = add i64 %rc.i132, -1
  store i64 %rc1.i133, ptr %hdr.i131, align 4
  %126 = icmp eq i64 %rc1.i133, 0
  br i1 %126, label %do_free.i134, label %bucle_arc_release.exit146

do_free.i134:                                     ; preds = %do_release.i130
  %tidp.i135 = getelementptr i8, ptr %124, i64 -8
  %tid.i136 = load i32, ptr %tidp.i135, align 4
  %127 = add i32 %tid.i136, -1
  %128 = icmp ult i32 %127, 63
  br i1 %128, label %lookup_desc.i138, label %skip_dtor.i137

lookup_desc.i138:                                 ; preds = %do_free.i134
  %idx.i139 = zext nneg i32 %tid.i136 to i64
  %slot.i140 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i139
  %desc.i141 = load ptr, ptr %slot.i140, align 8
  %129 = icmp eq ptr %desc.i141, null
  br i1 %129, label %skip_dtor.i137, label %read_dtor.i142

read_dtor.i142:                                   ; preds = %lookup_desc.i138
  %dtorp.i143 = getelementptr inbounds nuw i8, ptr %desc.i141, i64 16
  %dtor.i144 = load ptr, ptr %dtorp.i143, align 8
  %130 = icmp eq ptr %dtor.i144, null
  br i1 %130, label %skip_dtor.i137, label %call_dtor.i145

call_dtor.i145:                                   ; preds = %read_dtor.i142
  tail call void %dtor.i144(ptr nonnull %124)
  br label %skip_dtor.i137

skip_dtor.i137:                                   ; preds = %call_dtor.i145, %read_dtor.i142, %lookup_desc.i138, %do_free.i134
  tail call void @bucle_pool_free(ptr %hdr.i131)
  br label %bucle_arc_release.exit146

bucle_arc_release.exit146:                        ; preds = %dispose.release6, %do_release.i130, %skip_dtor.i137
  %131 = getelementptr inbounds nuw i8, ptr %122, i64 8
  %132 = load ptr, ptr %131, align 8
  %133 = icmp eq ptr %132, null
  br i1 %133, label %bucle_arc_release.exit163, label %do_release.i147

do_release.i147:                                  ; preds = %bucle_arc_release.exit146
  %hdr.i148 = getelementptr i8, ptr %132, i64 -16
  %rc.i149 = load i64, ptr %hdr.i148, align 4
  %rc1.i150 = add i64 %rc.i149, -1
  store i64 %rc1.i150, ptr %hdr.i148, align 4
  %134 = icmp eq i64 %rc1.i150, 0
  br i1 %134, label %do_free.i151, label %bucle_arc_release.exit163

do_free.i151:                                     ; preds = %do_release.i147
  %tidp.i152 = getelementptr i8, ptr %132, i64 -8
  %tid.i153 = load i32, ptr %tidp.i152, align 4
  %135 = add i32 %tid.i153, -1
  %136 = icmp ult i32 %135, 63
  br i1 %136, label %lookup_desc.i155, label %skip_dtor.i154

lookup_desc.i155:                                 ; preds = %do_free.i151
  %idx.i156 = zext nneg i32 %tid.i153 to i64
  %slot.i157 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i156
  %desc.i158 = load ptr, ptr %slot.i157, align 8
  %137 = icmp eq ptr %desc.i158, null
  br i1 %137, label %skip_dtor.i154, label %read_dtor.i159

read_dtor.i159:                                   ; preds = %lookup_desc.i155
  %dtorp.i160 = getelementptr inbounds nuw i8, ptr %desc.i158, i64 16
  %dtor.i161 = load ptr, ptr %dtorp.i160, align 8
  %138 = icmp eq ptr %dtor.i161, null
  br i1 %138, label %skip_dtor.i154, label %call_dtor.i162

call_dtor.i162:                                   ; preds = %read_dtor.i159
  tail call void %dtor.i161(ptr nonnull %132)
  br label %skip_dtor.i154

skip_dtor.i154:                                   ; preds = %call_dtor.i162, %read_dtor.i159, %lookup_desc.i155, %do_free.i151
  tail call void @bucle_pool_free(ptr %hdr.i148)
  br label %bucle_arc_release.exit163

bucle_arc_release.exit163:                        ; preds = %bucle_arc_release.exit146, %do_release.i147, %skip_dtor.i154
  %139 = getelementptr inbounds nuw i8, ptr %122, i64 16
  %140 = load ptr, ptr %139, align 8
  %141 = icmp eq ptr %140, null
  br i1 %141, label %dispose.done7, label %do_release.i164

do_release.i164:                                  ; preds = %bucle_arc_release.exit163
  %hdr.i165 = getelementptr i8, ptr %140, i64 -16
  %rc.i166 = load i64, ptr %hdr.i165, align 4
  %rc1.i167 = add i64 %rc.i166, -1
  store i64 %rc1.i167, ptr %hdr.i165, align 4
  %142 = icmp eq i64 %rc1.i167, 0
  br i1 %142, label %do_free.i168, label %dispose.done7

do_free.i168:                                     ; preds = %do_release.i164
  %tidp.i169 = getelementptr i8, ptr %140, i64 -8
  %tid.i170 = load i32, ptr %tidp.i169, align 4
  %143 = add i32 %tid.i170, -1
  %144 = icmp ult i32 %143, 63
  br i1 %144, label %lookup_desc.i172, label %skip_dtor.i171

lookup_desc.i172:                                 ; preds = %do_free.i168
  %idx.i173 = zext nneg i32 %tid.i170 to i64
  %slot.i174 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i173
  %desc.i175 = load ptr, ptr %slot.i174, align 8
  %145 = icmp eq ptr %desc.i175, null
  br i1 %145, label %skip_dtor.i171, label %read_dtor.i176

read_dtor.i176:                                   ; preds = %lookup_desc.i172
  %dtorp.i177 = getelementptr inbounds nuw i8, ptr %desc.i175, i64 16
  %dtor.i178 = load ptr, ptr %dtorp.i177, align 8
  %146 = icmp eq ptr %dtor.i178, null
  br i1 %146, label %skip_dtor.i171, label %call_dtor.i179

call_dtor.i179:                                   ; preds = %read_dtor.i176
  tail call void %dtor.i178(ptr nonnull %140)
  br label %skip_dtor.i171

skip_dtor.i171:                                   ; preds = %call_dtor.i179, %read_dtor.i176, %lookup_desc.i172, %do_free.i168
  tail call void @bucle_pool_free(ptr %hdr.i165)
  br label %dispose.done7

dispose.done7:                                    ; preds = %skip_dtor.i171, %do_release.i164, %bucle_arc_release.exit163, %for.exit5
  tail call void @bucle_pool_free(ptr %122)
  %147 = tail call dereferenceable_or_null(32) ptr @bucle_pool_malloc(i64 32)
  %148 = icmp eq ptr %147, null
  br i1 %148, label %oom.err8, label %oom.ok9

oom.err8:                                         ; preds = %dispose.done7
  tail call void @bucle_rt_out_of_memory(ptr nonnull @.str.lit.92)
  unreachable

oom.ok9:                                          ; preds = %dispose.done7
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(32) %147, i8 0, i64 32, i1 false)
  store ptr %147, ptr @__bucle.src.1.g, align 8
  %149 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %150 = getelementptr inbounds nuw i8, ptr %149, i64 16
  %151 = load ptr, ptr %150, align 8, !tbaa !18
  store i8 98, ptr %151, align 1
  %152 = load ptr, ptr %150, align 8, !tbaa !18
  %153 = getelementptr inbounds nuw i8, ptr %152, i64 1
  store i8 0, ptr %153, align 1, !tbaa !23
  store i64 1, ptr %149, align 8, !tbaa !24
  %154 = load ptr, ptr @__bucle.src.1.g, align 8
  %155 = getelementptr inbounds nuw i8, ptr %154, i64 16
  %hdr.i181 = getelementptr i8, ptr %149, i64 -16
  %rc.i182 = load i64, ptr %hdr.i181, align 8
  %156 = add i64 %rc.i182, 1
  store i64 %156, ptr %hdr.i181, align 8
  %157 = load ptr, ptr %155, align 8
  %158 = icmp eq ptr %157, null
  br i1 %158, label %bucle_arc_release.exit199, label %do_release.i183

do_release.i183:                                  ; preds = %oom.ok9
  %hdr.i184 = getelementptr i8, ptr %157, i64 -16
  %rc.i185 = load i64, ptr %hdr.i184, align 4
  %rc1.i186 = add i64 %rc.i185, -1
  store i64 %rc1.i186, ptr %hdr.i184, align 4
  %159 = icmp eq i64 %rc1.i186, 0
  br i1 %159, label %do_free.i187, label %bucle_arc_release.exit199

do_free.i187:                                     ; preds = %do_release.i183
  %tidp.i188 = getelementptr i8, ptr %157, i64 -8
  %tid.i189 = load i32, ptr %tidp.i188, align 4
  %160 = add i32 %tid.i189, -1
  %161 = icmp ult i32 %160, 63
  br i1 %161, label %lookup_desc.i191, label %skip_dtor.i190

lookup_desc.i191:                                 ; preds = %do_free.i187
  %idx.i192 = zext nneg i32 %tid.i189 to i64
  %slot.i193 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i192
  %desc.i194 = load ptr, ptr %slot.i193, align 8
  %162 = icmp eq ptr %desc.i194, null
  br i1 %162, label %skip_dtor.i190, label %read_dtor.i195

read_dtor.i195:                                   ; preds = %lookup_desc.i191
  %dtorp.i196 = getelementptr inbounds nuw i8, ptr %desc.i194, i64 16
  %dtor.i197 = load ptr, ptr %dtorp.i196, align 8
  %163 = icmp eq ptr %dtor.i197, null
  br i1 %163, label %skip_dtor.i190, label %call_dtor.i198

call_dtor.i198:                                   ; preds = %read_dtor.i195
  tail call void %dtor.i197(ptr nonnull %157)
  br label %skip_dtor.i190

skip_dtor.i190:                                   ; preds = %call_dtor.i198, %read_dtor.i195, %lookup_desc.i191, %do_free.i187
  tail call void @bucle_pool_free(ptr %hdr.i184)
  br label %bucle_arc_release.exit199

bucle_arc_release.exit199:                        ; preds = %oom.ok9, %do_release.i183, %skip_dtor.i190
  store ptr %149, ptr %155, align 8
  %rc.i202 = load i64, ptr %hdr.i181, align 4
  %rc1.i203 = add i64 %rc.i202, -1
  store i64 %rc1.i203, ptr %hdr.i181, align 4
  %164 = icmp eq i64 %rc1.i203, 0
  br i1 %164, label %do_free.i204, label %bucle_arc_release.exit216

do_free.i204:                                     ; preds = %bucle_arc_release.exit199
  %tidp.i205 = getelementptr i8, ptr %149, i64 -8
  %tid.i206 = load i32, ptr %tidp.i205, align 4
  %165 = add i32 %tid.i206, -1
  %166 = icmp ult i32 %165, 63
  br i1 %166, label %lookup_desc.i208, label %skip_dtor.i207

lookup_desc.i208:                                 ; preds = %do_free.i204
  %idx.i209 = zext nneg i32 %tid.i206 to i64
  %slot.i210 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i209
  %desc.i211 = load ptr, ptr %slot.i210, align 8
  %167 = icmp eq ptr %desc.i211, null
  br i1 %167, label %skip_dtor.i207, label %read_dtor.i212

read_dtor.i212:                                   ; preds = %lookup_desc.i208
  %dtorp.i213 = getelementptr inbounds nuw i8, ptr %desc.i211, i64 16
  %dtor.i214 = load ptr, ptr %dtorp.i213, align 8
  %168 = icmp eq ptr %dtor.i214, null
  br i1 %168, label %skip_dtor.i207, label %call_dtor.i215

call_dtor.i215:                                   ; preds = %read_dtor.i212
  tail call void %dtor.i214(ptr nonnull %149)
  br label %skip_dtor.i207

skip_dtor.i207:                                   ; preds = %call_dtor.i215, %read_dtor.i212, %lookup_desc.i208, %do_free.i204
  tail call void @bucle_pool_free(ptr %hdr.i181)
  br label %bucle_arc_release.exit216

bucle_arc_release.exit216:                        ; preds = %bucle_arc_release.exit199, %skip_dtor.i207
  %169 = load ptr, ptr @__bucle.src.1.g, align 8
  %170 = getelementptr inbounds nuw i8, ptr %169, i64 16
  %171 = load ptr, ptr %170, align 8
  %172 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %173 = getelementptr inbounds nuw i8, ptr %172, i64 16
  %174 = load ptr, ptr %173, align 8, !tbaa !18
  store i8 97, ptr %174, align 1
  %175 = load ptr, ptr %173, align 8, !tbaa !18
  %176 = getelementptr inbounds nuw i8, ptr %175, i64 1
  store i8 0, ptr %176, align 1, !tbaa !23
  store i64 1, ptr %172, align 8, !tbaa !24
  %177 = icmp eq ptr %171, null
  br i1 %177, label %.thread394, label %179

.thread394:                                       ; preds = %bucle_arc_release.exit216
  %178 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  br label %pascal_string_concat.exit217

179:                                              ; preds = %bucle_arc_release.exit216
  %180 = load i64, ptr %171, align 8, !tbaa !24
  %181 = add i64 %180, 1
  %182 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %181)
  %183 = getelementptr inbounds nuw i8, ptr %171, i64 16
  %184 = load ptr, ptr %183, align 8, !tbaa !18
  br label %pascal_string_concat.exit217

pascal_string_concat.exit217:                     ; preds = %.thread394, %179
  %185 = phi ptr [ %182, %179 ], [ %178, %.thread394 ]
  %186 = phi i64 [ %181, %179 ], [ 1, %.thread394 ]
  %187 = phi i64 [ %180, %179 ], [ 0, %.thread394 ]
  %188 = phi ptr [ %184, %179 ], [ @kPascalEmptyStringData, %.thread394 ]
  %189 = getelementptr inbounds nuw i8, ptr %185, i64 16
  %190 = load ptr, ptr %189, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %190, ptr align 1 %188, i64 %187, i1 false)
  %191 = load ptr, ptr %189, align 8, !tbaa !18
  %192 = load ptr, ptr %173, align 8, !tbaa !18
  %193 = getelementptr inbounds i8, ptr %191, i64 %187
  %194 = load i8, ptr %192, align 1
  store i8 %194, ptr %193, align 1
  %195 = load ptr, ptr %189, align 8, !tbaa !18
  %196 = getelementptr inbounds i8, ptr %195, i64 %186
  store i8 0, ptr %196, align 1, !tbaa !23
  store i64 %186, ptr %185, align 8, !tbaa !24
  %197 = load ptr, ptr @__bucle.src.1.g, align 8
  %198 = getelementptr inbounds nuw i8, ptr %197, i64 8
  %hdr.i218 = getelementptr i8, ptr %185, i64 -16
  %rc.i219 = load i64, ptr %hdr.i218, align 8
  %199 = add i64 %rc.i219, 1
  store i64 %199, ptr %hdr.i218, align 8
  %200 = load ptr, ptr %198, align 8
  %201 = icmp eq ptr %200, null
  br i1 %201, label %bucle_arc_release.exit236, label %do_release.i220

do_release.i220:                                  ; preds = %pascal_string_concat.exit217
  %hdr.i221 = getelementptr i8, ptr %200, i64 -16
  %rc.i222 = load i64, ptr %hdr.i221, align 4
  %rc1.i223 = add i64 %rc.i222, -1
  store i64 %rc1.i223, ptr %hdr.i221, align 4
  %202 = icmp eq i64 %rc1.i223, 0
  br i1 %202, label %do_free.i224, label %bucle_arc_release.exit236

do_free.i224:                                     ; preds = %do_release.i220
  %tidp.i225 = getelementptr i8, ptr %200, i64 -8
  %tid.i226 = load i32, ptr %tidp.i225, align 4
  %203 = add i32 %tid.i226, -1
  %204 = icmp ult i32 %203, 63
  br i1 %204, label %lookup_desc.i228, label %skip_dtor.i227

lookup_desc.i228:                                 ; preds = %do_free.i224
  %idx.i229 = zext nneg i32 %tid.i226 to i64
  %slot.i230 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i229
  %desc.i231 = load ptr, ptr %slot.i230, align 8
  %205 = icmp eq ptr %desc.i231, null
  br i1 %205, label %skip_dtor.i227, label %read_dtor.i232

read_dtor.i232:                                   ; preds = %lookup_desc.i228
  %dtorp.i233 = getelementptr inbounds nuw i8, ptr %desc.i231, i64 16
  %dtor.i234 = load ptr, ptr %dtorp.i233, align 8
  %206 = icmp eq ptr %dtor.i234, null
  br i1 %206, label %skip_dtor.i227, label %call_dtor.i235

call_dtor.i235:                                   ; preds = %read_dtor.i232
  tail call void %dtor.i234(ptr nonnull %200)
  br label %skip_dtor.i227

skip_dtor.i227:                                   ; preds = %call_dtor.i235, %read_dtor.i232, %lookup_desc.i228, %do_free.i224
  tail call void @bucle_pool_free(ptr %hdr.i221)
  br label %bucle_arc_release.exit236

bucle_arc_release.exit236:                        ; preds = %pascal_string_concat.exit217, %do_release.i220, %skip_dtor.i227
  store ptr %185, ptr %198, align 8
  %rc.i239 = load i64, ptr %hdr.i218, align 4
  %rc1.i240 = add i64 %rc.i239, -1
  store i64 %rc1.i240, ptr %hdr.i218, align 4
  %207 = icmp eq i64 %rc1.i240, 0
  br i1 %207, label %do_free.i241, label %bucle_arc_release.exit253

do_free.i241:                                     ; preds = %bucle_arc_release.exit236
  %tidp.i242 = getelementptr i8, ptr %185, i64 -8
  %tid.i243 = load i32, ptr %tidp.i242, align 4
  %208 = add i32 %tid.i243, -1
  %209 = icmp ult i32 %208, 63
  br i1 %209, label %lookup_desc.i245, label %skip_dtor.i244

lookup_desc.i245:                                 ; preds = %do_free.i241
  %idx.i246 = zext nneg i32 %tid.i243 to i64
  %slot.i247 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i246
  %desc.i248 = load ptr, ptr %slot.i247, align 8
  %210 = icmp eq ptr %desc.i248, null
  br i1 %210, label %skip_dtor.i244, label %read_dtor.i249

read_dtor.i249:                                   ; preds = %lookup_desc.i245
  %dtorp.i250 = getelementptr inbounds nuw i8, ptr %desc.i248, i64 16
  %dtor.i251 = load ptr, ptr %dtorp.i250, align 8
  %211 = icmp eq ptr %dtor.i251, null
  br i1 %211, label %skip_dtor.i244, label %call_dtor.i252

call_dtor.i252:                                   ; preds = %read_dtor.i249
  tail call void %dtor.i251(ptr nonnull %185)
  br label %skip_dtor.i244

skip_dtor.i244:                                   ; preds = %call_dtor.i252, %read_dtor.i249, %lookup_desc.i245, %do_free.i241
  tail call void @bucle_pool_free(ptr %hdr.i218)
  br label %bucle_arc_release.exit253

bucle_arc_release.exit253:                        ; preds = %bucle_arc_release.exit236, %skip_dtor.i244
  %hdr.i255 = getelementptr i8, ptr %172, i64 -16
  %rc.i256 = load i64, ptr %hdr.i255, align 4
  %rc1.i257 = add i64 %rc.i256, -1
  store i64 %rc1.i257, ptr %hdr.i255, align 4
  %212 = icmp eq i64 %rc1.i257, 0
  br i1 %212, label %do_free.i258, label %bucle_arc_release.exit270

do_free.i258:                                     ; preds = %bucle_arc_release.exit253
  %tidp.i259 = getelementptr i8, ptr %172, i64 -8
  %tid.i260 = load i32, ptr %tidp.i259, align 4
  %213 = add i32 %tid.i260, -1
  %214 = icmp ult i32 %213, 63
  br i1 %214, label %lookup_desc.i262, label %skip_dtor.i261

lookup_desc.i262:                                 ; preds = %do_free.i258
  %idx.i263 = zext nneg i32 %tid.i260 to i64
  %slot.i264 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i263
  %desc.i265 = load ptr, ptr %slot.i264, align 8
  %215 = icmp eq ptr %desc.i265, null
  br i1 %215, label %skip_dtor.i261, label %read_dtor.i266

read_dtor.i266:                                   ; preds = %lookup_desc.i262
  %dtorp.i267 = getelementptr inbounds nuw i8, ptr %desc.i265, i64 16
  %dtor.i268 = load ptr, ptr %dtorp.i267, align 8
  %216 = icmp eq ptr %dtor.i268, null
  br i1 %216, label %skip_dtor.i261, label %call_dtor.i269

call_dtor.i269:                                   ; preds = %read_dtor.i266
  tail call void %dtor.i268(ptr nonnull %172)
  br label %skip_dtor.i261

skip_dtor.i261:                                   ; preds = %call_dtor.i269, %read_dtor.i266, %lookup_desc.i262, %do_free.i258
  tail call void @bucle_pool_free(ptr %hdr.i255)
  br label %bucle_arc_release.exit270

bucle_arc_release.exit270:                        ; preds = %bucle_arc_release.exit253, %skip_dtor.i261
  %217 = load ptr, ptr @__bucle.src.1.g, align 8
  %218 = getelementptr inbounds nuw i8, ptr %217, i64 8
  %219 = load ptr, ptr %218, align 8
  %220 = icmp eq ptr %219, null
  br i1 %220, label %write_cstr.exit271, label %221

221:                                              ; preds = %bucle_arc_release.exit270
  %222 = getelementptr inbounds nuw i8, ptr %219, i64 16
  %223 = load ptr, ptr %222, align 8, !tbaa !18
  br label %write_cstr.exit271

write_cstr.exit271:                               ; preds = %bucle_arc_release.exit270, %221
  %224 = phi ptr [ %223, %221 ], [ @kPascalEmptyStringData, %bucle_arc_release.exit270 ]
  %225 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.30, ptr noundef %224) #23
  %226 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %227 = getelementptr inbounds nuw i8, ptr %226, i64 16
  %228 = load ptr, ptr %227, align 8, !tbaa !18
  store i8 32, ptr %228, align 1
  %229 = load ptr, ptr %227, align 8, !tbaa !18
  %230 = getelementptr inbounds nuw i8, ptr %229, i64 1
  store i8 0, ptr %230, align 1, !tbaa !23
  store i64 1, ptr %226, align 8, !tbaa !24
  %231 = load ptr, ptr %227, align 8, !tbaa !18
  %232 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.30, ptr noundef %231) #23
  %233 = load ptr, ptr @__bucle.src.1.g, align 8
  %234 = getelementptr inbounds nuw i8, ptr %233, i64 16
  %235 = load ptr, ptr %234, align 8
  %236 = icmp eq ptr %235, null
  br i1 %236, label %write_cstr.exit272, label %237

237:                                              ; preds = %write_cstr.exit271
  %238 = getelementptr inbounds nuw i8, ptr %235, i64 16
  %239 = load ptr, ptr %238, align 8, !tbaa !18
  br label %write_cstr.exit272

write_cstr.exit272:                               ; preds = %write_cstr.exit271, %237
  %240 = phi ptr [ %239, %237 ], [ @kPascalEmptyStringData, %write_cstr.exit271 ]
  %241 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.30, ptr noundef %240) #23
  %242 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 2)
  %243 = getelementptr inbounds nuw i8, ptr %242, i64 16
  %244 = load ptr, ptr %243, align 8, !tbaa !18
  store i16 23328, ptr %244, align 1
  %245 = load ptr, ptr %243, align 8, !tbaa !18
  %246 = getelementptr inbounds nuw i8, ptr %245, i64 2
  store i8 0, ptr %246, align 1, !tbaa !23
  store i64 2, ptr %242, align 8, !tbaa !24
  %247 = load ptr, ptr %243, align 8, !tbaa !18
  %248 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.30, ptr noundef %247) #23
  %249 = load ptr, ptr @__bucle.src.1.g, align 8
  %250 = load ptr, ptr %249, align 8
  %251 = icmp eq ptr %250, null
  br i1 %251, label %write_cstr.exit273, label %252

252:                                              ; preds = %write_cstr.exit272
  %253 = getelementptr inbounds nuw i8, ptr %250, i64 16
  %254 = load ptr, ptr %253, align 8, !tbaa !18
  br label %write_cstr.exit273

write_cstr.exit273:                               ; preds = %write_cstr.exit272, %252
  %255 = phi ptr [ %254, %252 ], [ @kPascalEmptyStringData, %write_cstr.exit272 ]
  %256 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.30, ptr noundef %255) #23
  %257 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %258 = getelementptr inbounds nuw i8, ptr %257, i64 16
  %259 = load ptr, ptr %258, align 8, !tbaa !18
  store i8 93, ptr %259, align 1
  %260 = load ptr, ptr %258, align 8, !tbaa !18
  %261 = getelementptr inbounds nuw i8, ptr %260, i64 1
  store i8 0, ptr %261, align 1, !tbaa !23
  store i64 1, ptr %257, align 8, !tbaa !24
  %262 = load ptr, ptr %258, align 8, !tbaa !18
  %263 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.30, ptr noundef %262) #23
  %putchar.i274 = tail call i32 @putchar(i32 10)
  %hdr.i276 = getelementptr i8, ptr %257, i64 -16
  %rc.i277 = load i64, ptr %hdr.i276, align 8
  %rc1.i278 = add i64 %rc.i277, -1
  store i64 %rc1.i278, ptr %hdr.i276, align 8
  %264 = icmp eq i64 %rc1.i278, 0
  br i1 %264, label %do_free.i279, label %bucle_arc_release.exit291

do_free.i279:                                     ; preds = %write_cstr.exit273
  %tidp.i280 = getelementptr i8, ptr %257, i64 -8
  %tid.i281 = load i32, ptr %tidp.i280, align 4
  %265 = add i32 %tid.i281, -1
  %266 = icmp ult i32 %265, 63
  br i1 %266, label %lookup_desc.i283, label %skip_dtor.i282

lookup_desc.i283:                                 ; preds = %do_free.i279
  %idx.i284 = zext nneg i32 %tid.i281 to i64
  %slot.i285 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i284
  %desc.i286 = load ptr, ptr %slot.i285, align 8
  %267 = icmp eq ptr %desc.i286, null
  br i1 %267, label %skip_dtor.i282, label %read_dtor.i287

read_dtor.i287:                                   ; preds = %lookup_desc.i283
  %dtorp.i288 = getelementptr inbounds nuw i8, ptr %desc.i286, i64 16
  %dtor.i289 = load ptr, ptr %dtorp.i288, align 8
  %268 = icmp eq ptr %dtor.i289, null
  br i1 %268, label %skip_dtor.i282, label %call_dtor.i290

call_dtor.i290:                                   ; preds = %read_dtor.i287
  tail call void %dtor.i289(ptr nonnull %257)
  br label %skip_dtor.i282

skip_dtor.i282:                                   ; preds = %call_dtor.i290, %read_dtor.i287, %lookup_desc.i283, %do_free.i279
  tail call void @bucle_pool_free(ptr %hdr.i276)
  br label %bucle_arc_release.exit291

bucle_arc_release.exit291:                        ; preds = %write_cstr.exit273, %skip_dtor.i282
  %hdr.i293 = getelementptr i8, ptr %242, i64 -16
  %rc.i294 = load i64, ptr %hdr.i293, align 4
  %rc1.i295 = add i64 %rc.i294, -1
  store i64 %rc1.i295, ptr %hdr.i293, align 4
  %269 = icmp eq i64 %rc1.i295, 0
  br i1 %269, label %do_free.i296, label %bucle_arc_release.exit308

do_free.i296:                                     ; preds = %bucle_arc_release.exit291
  %tidp.i297 = getelementptr i8, ptr %242, i64 -8
  %tid.i298 = load i32, ptr %tidp.i297, align 4
  %270 = add i32 %tid.i298, -1
  %271 = icmp ult i32 %270, 63
  br i1 %271, label %lookup_desc.i300, label %skip_dtor.i299

lookup_desc.i300:                                 ; preds = %do_free.i296
  %idx.i301 = zext nneg i32 %tid.i298 to i64
  %slot.i302 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i301
  %desc.i303 = load ptr, ptr %slot.i302, align 8
  %272 = icmp eq ptr %desc.i303, null
  br i1 %272, label %skip_dtor.i299, label %read_dtor.i304

read_dtor.i304:                                   ; preds = %lookup_desc.i300
  %dtorp.i305 = getelementptr inbounds nuw i8, ptr %desc.i303, i64 16
  %dtor.i306 = load ptr, ptr %dtorp.i305, align 8
  %273 = icmp eq ptr %dtor.i306, null
  br i1 %273, label %skip_dtor.i299, label %call_dtor.i307

call_dtor.i307:                                   ; preds = %read_dtor.i304
  tail call void %dtor.i306(ptr nonnull %242)
  br label %skip_dtor.i299

skip_dtor.i299:                                   ; preds = %call_dtor.i307, %read_dtor.i304, %lookup_desc.i300, %do_free.i296
  tail call void @bucle_pool_free(ptr %hdr.i293)
  br label %bucle_arc_release.exit308

bucle_arc_release.exit308:                        ; preds = %bucle_arc_release.exit291, %skip_dtor.i299
  %hdr.i310 = getelementptr i8, ptr %226, i64 -16
  %rc.i311 = load i64, ptr %hdr.i310, align 4
  %rc1.i312 = add i64 %rc.i311, -1
  store i64 %rc1.i312, ptr %hdr.i310, align 4
  %274 = icmp eq i64 %rc1.i312, 0
  br i1 %274, label %do_free.i313, label %bucle_arc_release.exit325

do_free.i313:                                     ; preds = %bucle_arc_release.exit308
  %tidp.i314 = getelementptr i8, ptr %226, i64 -8
  %tid.i315 = load i32, ptr %tidp.i314, align 4
  %275 = add i32 %tid.i315, -1
  %276 = icmp ult i32 %275, 63
  br i1 %276, label %lookup_desc.i317, label %skip_dtor.i316

lookup_desc.i317:                                 ; preds = %do_free.i313
  %idx.i318 = zext nneg i32 %tid.i315 to i64
  %slot.i319 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i318
  %desc.i320 = load ptr, ptr %slot.i319, align 8
  %277 = icmp eq ptr %desc.i320, null
  br i1 %277, label %skip_dtor.i316, label %read_dtor.i321

read_dtor.i321:                                   ; preds = %lookup_desc.i317
  %dtorp.i322 = getelementptr inbounds nuw i8, ptr %desc.i320, i64 16
  %dtor.i323 = load ptr, ptr %dtorp.i322, align 8
  %278 = icmp eq ptr %dtor.i323, null
  br i1 %278, label %skip_dtor.i316, label %call_dtor.i324

call_dtor.i324:                                   ; preds = %read_dtor.i321
  tail call void %dtor.i323(ptr nonnull %226)
  br label %skip_dtor.i316

skip_dtor.i316:                                   ; preds = %call_dtor.i324, %read_dtor.i321, %lookup_desc.i317, %do_free.i313
  tail call void @bucle_pool_free(ptr %hdr.i310)
  br label %bucle_arc_release.exit325

bucle_arc_release.exit325:                        ; preds = %bucle_arc_release.exit308, %skip_dtor.i316
  %279 = load ptr, ptr @__bucle.src.1.g, align 8
  %280 = icmp eq ptr %279, null
  br i1 %280, label %dispose.done11, label %dispose.release10

dispose.release10:                                ; preds = %bucle_arc_release.exit325
  %281 = load ptr, ptr %279, align 8
  %282 = icmp eq ptr %281, null
  br i1 %282, label %bucle_arc_release.exit342, label %do_release.i326

do_release.i326:                                  ; preds = %dispose.release10
  %hdr.i327 = getelementptr i8, ptr %281, i64 -16
  %rc.i328 = load i64, ptr %hdr.i327, align 4
  %rc1.i329 = add i64 %rc.i328, -1
  store i64 %rc1.i329, ptr %hdr.i327, align 4
  %283 = icmp eq i64 %rc1.i329, 0
  br i1 %283, label %do_free.i330, label %bucle_arc_release.exit342

do_free.i330:                                     ; preds = %do_release.i326
  %tidp.i331 = getelementptr i8, ptr %281, i64 -8
  %tid.i332 = load i32, ptr %tidp.i331, align 4
  %284 = add i32 %tid.i332, -1
  %285 = icmp ult i32 %284, 63
  br i1 %285, label %lookup_desc.i334, label %skip_dtor.i333

lookup_desc.i334:                                 ; preds = %do_free.i330
  %idx.i335 = zext nneg i32 %tid.i332 to i64
  %slot.i336 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i335
  %desc.i337 = load ptr, ptr %slot.i336, align 8
  %286 = icmp eq ptr %desc.i337, null
  br i1 %286, label %skip_dtor.i333, label %read_dtor.i338

read_dtor.i338:                                   ; preds = %lookup_desc.i334
  %dtorp.i339 = getelementptr inbounds nuw i8, ptr %desc.i337, i64 16
  %dtor.i340 = load ptr, ptr %dtorp.i339, align 8
  %287 = icmp eq ptr %dtor.i340, null
  br i1 %287, label %skip_dtor.i333, label %call_dtor.i341

call_dtor.i341:                                   ; preds = %read_dtor.i338
  tail call void %dtor.i340(ptr nonnull %281)
  br label %skip_dtor.i333

skip_dtor.i333:                                   ; preds = %call_dtor.i341, %read_dtor.i338, %lookup_desc.i334, %do_free.i330
  tail call void @bucle_pool_free(ptr %hdr.i327)
  br label %bucle_arc_release.exit342

bucle_arc_release.exit342:                        ; preds = %dispose.release10, %do_release.i326, %skip_dtor.i333
  %288 = getelementptr inbounds nuw i8, ptr %279, i64 8
  %289 = load ptr, ptr %288, align 8
  %290 = icmp eq ptr %289, null
  br i1 %290, label %bucle_arc_release.exit359, label %do_release.i343

do_release.i343:                                  ; preds = %bucle_arc_release.exit342
  %hdr.i344 = getelementptr i8, ptr %289, i64 -16
  %rc.i345 = load i64, ptr %hdr.i344, align 4
  %rc1.i346 = add i64 %rc.i345, -1
  store i64 %rc1.i346, ptr %hdr.i344, align 4
  %291 = icmp eq i64 %rc1.i346, 0
  br i1 %291, label %do_free.i347, label %bucle_arc_release.exit359

do_free.i347:                                     ; preds = %do_release.i343
  %tidp.i348 = getelementptr i8, ptr %289, i64 -8
  %tid.i349 = load i32, ptr %tidp.i348, align 4
  %292 = add i32 %tid.i349, -1
  %293 = icmp ult i32 %292, 63
  br i1 %293, label %lookup_desc.i351, label %skip_dtor.i350

lookup_desc.i351:                                 ; preds = %do_free.i347
  %idx.i352 = zext nneg i32 %tid.i349 to i64
  %slot.i353 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i352
  %desc.i354 = load ptr, ptr %slot.i353, align 8
  %294 = icmp eq ptr %desc.i354, null
  br i1 %294, label %skip_dtor.i350, label %read_dtor.i355

read_dtor.i355:                                   ; preds = %lookup_desc.i351
  %dtorp.i356 = getelementptr inbounds nuw i8, ptr %desc.i354, i64 16
  %dtor.i357 = load ptr, ptr %dtorp.i356, align 8
  %295 = icmp eq ptr %dtor.i357, null
  br i1 %295, label %skip_dtor.i350, label %call_dtor.i358

call_dtor.i358:                                   ; preds = %read_dtor.i355
  tail call void %dtor.i357(ptr nonnull %289)
  br label %skip_dtor.i350

skip_dtor.i350:                                   ; preds = %call_dtor.i358, %read_dtor.i355, %lookup_desc.i351, %do_free.i347
  tail call void @bucle_pool_free(ptr %hdr.i344)
  br label %bucle_arc_release.exit359

bucle_arc_release.exit359:                        ; preds = %bucle_arc_release.exit342, %do_release.i343, %skip_dtor.i350
  %296 = getelementptr inbounds nuw i8, ptr %279, i64 16
  %297 = load ptr, ptr %296, align 8
  %298 = icmp eq ptr %297, null
  br i1 %298, label %bucle_arc_release.exit376, label %do_release.i360

do_release.i360:                                  ; preds = %bucle_arc_release.exit359
  %hdr.i361 = getelementptr i8, ptr %297, i64 -16
  %rc.i362 = load i64, ptr %hdr.i361, align 4
  %rc1.i363 = add i64 %rc.i362, -1
  store i64 %rc1.i363, ptr %hdr.i361, align 4
  %299 = icmp eq i64 %rc1.i363, 0
  br i1 %299, label %do_free.i364, label %bucle_arc_release.exit376

do_free.i364:                                     ; preds = %do_release.i360
  %tidp.i365 = getelementptr i8, ptr %297, i64 -8
  %tid.i366 = load i32, ptr %tidp.i365, align 4
  %300 = add i32 %tid.i366, -1
  %301 = icmp ult i32 %300, 63
  br i1 %301, label %lookup_desc.i368, label %skip_dtor.i367

lookup_desc.i368:                                 ; preds = %do_free.i364
  %idx.i369 = zext nneg i32 %tid.i366 to i64
  %slot.i370 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i369
  %desc.i371 = load ptr, ptr %slot.i370, align 8
  %302 = icmp eq ptr %desc.i371, null
  br i1 %302, label %skip_dtor.i367, label %read_dtor.i372

read_dtor.i372:                                   ; preds = %lookup_desc.i368
  %dtorp.i373 = getelementptr inbounds nuw i8, ptr %desc.i371, i64 16
  %dtor.i374 = load ptr, ptr %dtorp.i373, align 8
  %303 = icmp eq ptr %dtor.i374, null
  br i1 %303, label %skip_dtor.i367, label %call_dtor.i375

call_dtor.i375:                                   ; preds = %read_dtor.i372
  tail call void %dtor.i374(ptr nonnull %297)
  br label %skip_dtor.i367

skip_dtor.i367:                                   ; preds = %call_dtor.i375, %read_dtor.i372, %lookup_desc.i368, %do_free.i364
  tail call void @bucle_pool_free(ptr %hdr.i361)
  br label %bucle_arc_release.exit376

bucle_arc_release.exit376:                        ; preds = %bucle_arc_release.exit359, %do_release.i360, %skip_dtor.i367
  %304 = getelementptr inbounds nuw i8, ptr %279, i64 24
  %305 = load ptr, ptr %304, align 8
  %306 = icmp eq ptr %305, null
  br i1 %306, label %dispose.done11, label %do_release.i377

do_release.i377:                                  ; preds = %bucle_arc_release.exit376
  %hdr.i378 = getelementptr i8, ptr %305, i64 -16
  %rc.i379 = load i64, ptr %hdr.i378, align 4
  %rc1.i380 = add i64 %rc.i379, -1
  store i64 %rc1.i380, ptr %hdr.i378, align 4
  %307 = icmp eq i64 %rc1.i380, 0
  br i1 %307, label %do_free.i381, label %dispose.done11

do_free.i381:                                     ; preds = %do_release.i377
  %tidp.i382 = getelementptr i8, ptr %305, i64 -8
  %tid.i383 = load i32, ptr %tidp.i382, align 4
  %308 = add i32 %tid.i383, -1
  %309 = icmp ult i32 %308, 63
  br i1 %309, label %lookup_desc.i385, label %skip_dtor.i384

lookup_desc.i385:                                 ; preds = %do_free.i381
  %idx.i386 = zext nneg i32 %tid.i383 to i64
  %slot.i387 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i386
  %desc.i388 = load ptr, ptr %slot.i387, align 8
  %310 = icmp eq ptr %desc.i388, null
  br i1 %310, label %skip_dtor.i384, label %read_dtor.i389

read_dtor.i389:                                   ; preds = %lookup_desc.i385
  %dtorp.i390 = getelementptr inbounds nuw i8, ptr %desc.i388, i64 16
  %dtor.i391 = load ptr, ptr %dtorp.i390, align 8
  %311 = icmp eq ptr %dtor.i391, null
  br i1 %311, label %skip_dtor.i384, label %call_dtor.i392

call_dtor.i392:                                   ; preds = %read_dtor.i389
  tail call void %dtor.i391(ptr nonnull %305)
  br label %skip_dtor.i384

skip_dtor.i384:                                   ; preds = %call_dtor.i392, %read_dtor.i389, %lookup_desc.i385, %do_free.i381
  tail call void @bucle_pool_free(ptr %hdr.i378)
  br label %dispose.done11

dispose.done11:                                   ; preds = %skip_dtor.i384, %do_release.i377, %bucle_arc_release.exit376, %bucle_arc_release.exit325
  tail call void @bucle_pool_free(ptr %279)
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

; Function Attrs: mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite)
declare void @free(ptr allocptr noundef captures(none)) local_unnamed_addr #5

; Function Attrs: mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define internal void @pascal_string_arc_destructor(ptr noundef readonly captures(address) %0) #6 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !18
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
define dso_local void @pascal_strings_init() local_unnamed_addr #7 {
  %1 = load i32, ptr @kPascalStringTypeId, align 4, !tbaa !9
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
  store i32 %count.i, ptr @kPascalStringTypeId, align 4, !tbaa !9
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
  %2 = load i32, ptr @kPascalStringTypeId, align 4, !tbaa !9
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
  store i32 %count.i, ptr @kPascalStringTypeId, align 4, !tbaa !9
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
  store i64 0, ptr %payload.i, align 8, !tbaa !24
  %24 = add nsw i64 %14, -41
  %25 = getelementptr i8, ptr %hdr.i, i64 24
  store i64 %24, ptr %25, align 8, !tbaa !25
  %26 = getelementptr i8, ptr %hdr.i, i64 40
  %27 = getelementptr i8, ptr %hdr.i, i64 32
  store ptr %26, ptr %27, align 8, !tbaa !18
  store i8 0, ptr %26, align 8, !tbaa !23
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
  %5 = load ptr, ptr %4, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %5, ptr align 1 %0, i64 %1, i1 false)
  %6 = load ptr, ptr %4, align 8, !tbaa !18
  %7 = getelementptr inbounds i8, ptr %6, i64 %1
  store i8 0, ptr %7, align 1, !tbaa !23
  store i64 %1, ptr %3, align 8, !tbaa !24
  ret ptr %3
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #10

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umax.i64(i64, i64) #11

; Function Attrs: mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @realloc(ptr allocptr noundef captures(none), i64 noundef) local_unnamed_addr #12

; Function Attrs: nofree nounwind uwtable
define dso_local nonnull ptr @pascal_string_concat(ptr noundef readonly captures(address_is_null) %0, ptr noundef readonly captures(address_is_null) %1) local_unnamed_addr #9 {
  %3 = icmp eq ptr %0, null
  br i1 %3, label %6, label %4

4:                                                ; preds = %2
  %5 = load i64, ptr %0, align 8, !tbaa !24
  br label %6

6:                                                ; preds = %2, %4
  %7 = phi i64 [ %5, %4 ], [ 0, %2 ]
  %8 = icmp eq ptr %1, null
  br i1 %8, label %11, label %9

9:                                                ; preds = %6
  %10 = load i64, ptr %1, align 8, !tbaa !24
  br label %11

11:                                               ; preds = %6, %9
  %12 = phi i64 [ %10, %9 ], [ 0, %6 ]
  %13 = add i64 %12, %7
  %14 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %13)
  %15 = getelementptr inbounds nuw i8, ptr %14, i64 16
  %16 = load ptr, ptr %15, align 8, !tbaa !18
  br i1 %3, label %20, label %17

17:                                               ; preds = %11
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %19 = load ptr, ptr %18, align 8, !tbaa !18
  br label %20

20:                                               ; preds = %11, %17
  %21 = phi ptr [ %19, %17 ], [ @kPascalEmptyStringData, %11 ]
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %16, ptr align 1 %21, i64 %7, i1 false)
  %22 = load ptr, ptr %15, align 8, !tbaa !18
  br i1 %8, label %26, label %23

23:                                               ; preds = %20
  %24 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %25 = load ptr, ptr %24, align 8, !tbaa !18
  br label %26

26:                                               ; preds = %20, %23
  %27 = phi ptr [ %25, %23 ], [ @kPascalEmptyStringData, %20 ]
  %28 = getelementptr inbounds i8, ptr %22, i64 %7
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %28, ptr align 1 %27, i64 %12, i1 false)
  %29 = load ptr, ptr %15, align 8, !tbaa !18
  %30 = getelementptr inbounds i8, ptr %29, i64 %13
  store i8 0, ptr %30, align 1, !tbaa !23
  store i64 %13, ptr %14, align 8, !tbaa !24
  ret ptr %14
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @write_cstr(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #9 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %6, label %3

3:                                                ; preds = %1
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %5 = load ptr, ptr %4, align 8, !tbaa !18
  br label %6

6:                                                ; preds = %1, %3
  %7 = phi ptr [ %5, %3 ], [ @kPascalEmptyStringData, %1 ]
  %8 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.30, ptr noundef %7) #23
  ret void
}

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #13

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #14

; Function Attrs: nofree nounwind uwtable
define dso_local range(i64 0, -1) i64 @bucle_array_index(i64 noundef %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #9 {
  %4 = sub i64 %0, %1
  %5 = icmp ult i64 %4, %2
  br i1 %5, label %7, label %6

6:                                                ; preds = %3
  tail call fastcc void @array_index_error(i64 noundef %0, i64 noundef %1, i64 noundef %2)
  unreachable

7:                                                ; preds = %3
  ret i64 %4
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define internal fastcc void @array_index_error(i64 noundef %0, i64 noundef %1, i64 noundef %2) unnamed_addr #15 {
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.30, ptr noundef nonnull @.str.6) #23
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %0) #23
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.30, ptr noundef nonnull @.str.7) #23
  %7 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %1) #23
  %8 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.30, ptr noundef nonnull @.str.8) #23
  %9 = add i64 %2, %1
  %10 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %9) #23
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #24
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #15 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.30, ptr noundef nonnull @.str.15) #23
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.30, ptr noundef %0) #23
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.39)
  tail call void @exit(i32 noundef 1) #24
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #15 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.30, ptr noundef nonnull @.str.2.28) #23
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.30, ptr noundef %0) #23
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.30, ptr noundef nonnull @.str.3.18) #23
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %1) #23
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.40)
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
  %10 = load ptr, ptr %9, align 8, !tbaa !26
  %11 = icmp eq ptr %10, null
  br i1 %11, label %25, label %12

12:                                               ; preds = %3
  %13 = getelementptr inbounds nuw i8, ptr %10, i64 16
  %14 = load ptr, ptr %13, align 8, !tbaa !28
  %15 = icmp eq ptr %14, null
  br i1 %15, label %16, label %71

16:                                               ; preds = %12
  %17 = getelementptr inbounds nuw i8, ptr %10, i64 32
  %18 = load ptr, ptr %17, align 8, !tbaa !31
  %19 = getelementptr inbounds nuw i8, ptr %10, i64 24
  %20 = load ptr, ptr %19, align 8, !tbaa !32
  %21 = ptrtoint ptr %18 to i64
  %22 = ptrtoint ptr %20 to i64
  %23 = sub i64 %21, %22
  %24 = icmp ult i64 %23, %8
  br i1 %24, label %25, label %76

25:                                               ; preds = %16, %3
  %26 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %6
  %27 = load ptr, ptr %26, align 8, !tbaa !26
  %28 = icmp eq ptr %27, null
  br i1 %28, label %44, label %29

29:                                               ; preds = %25
  %30 = getelementptr inbounds nuw i8, ptr %27, i64 8
  %31 = load ptr, ptr %30, align 8, !tbaa !33
  %32 = icmp eq ptr %31, null
  %33 = load ptr, ptr %27, align 8, !tbaa !34
  br i1 %32, label %35, label %34

34:                                               ; preds = %29
  store ptr %33, ptr %31, align 8, !tbaa !34
  br label %40

35:                                               ; preds = %29
  %36 = getelementptr inbounds nuw i8, ptr %27, i64 44
  %37 = load i32, ptr %36, align 4, !tbaa !35
  %38 = zext i32 %37 to i64
  %39 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %38
  store ptr %33, ptr %39, align 8, !tbaa !26
  br label %40

40:                                               ; preds = %35, %34
  %41 = icmp eq ptr %33, null
  br i1 %41, label %66, label %42

42:                                               ; preds = %40
  %43 = getelementptr inbounds nuw i8, ptr %33, i64 8
  store ptr %31, ptr %43, align 8, !tbaa !33
  br label %66

44:                                               ; preds = %25
  %45 = load ptr, ptr @pool_empty_pages, align 8, !tbaa !26
  %46 = icmp eq ptr %45, null
  br i1 %46, label %51, label %47

47:                                               ; preds = %44
  %48 = load ptr, ptr %45, align 8, !tbaa !34
  store ptr %48, ptr @pool_empty_pages, align 8, !tbaa !26
  %49 = load i32, ptr @pool_empty_count, align 4, !tbaa !9
  %50 = add i32 %49, -1
  store i32 %50, ptr @pool_empty_count, align 4, !tbaa !9
  br label %57

51:                                               ; preds = %44
  %52 = tail call dereferenceable_or_null(65536) ptr @malloc(i64 noundef 65536) #25
  %53 = icmp eq ptr %52, null
  br i1 %53, label %98, label %54

54:                                               ; preds = %51
  %55 = getelementptr inbounds nuw i8, ptr %52, i64 65536
  %56 = getelementptr inbounds nuw i8, ptr %52, i64 32
  store ptr %55, ptr %56, align 8, !tbaa !31
  br label %57

57:                                               ; preds = %47, %54
  %58 = phi ptr [ %45, %47 ], [ %52, %54 ]
  %59 = getelementptr inbounds nuw i8, ptr %58, i64 48
  store i32 0, ptr %59, align 8, !tbaa !36
  %60 = trunc nuw nsw i64 %6 to i32
  %61 = getelementptr inbounds nuw i8, ptr %58, i64 44
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %58, i8 0, i64 16, i1 false)
  store i32 %60, ptr %61, align 4, !tbaa !35
  %62 = getelementptr inbounds nuw i8, ptr %58, i64 16
  store ptr null, ptr %62, align 8, !tbaa !28
  %63 = getelementptr inbounds nuw i8, ptr %58, i64 64
  %64 = getelementptr inbounds nuw i8, ptr %58, i64 24
  store ptr %63, ptr %64, align 8, !tbaa !32
  %65 = getelementptr inbounds nuw i8, ptr %58, i64 40
  store i32 0, ptr %65, align 8, !tbaa !37
  store ptr %58, ptr %9, align 8, !tbaa !26
  br label %76

66:                                               ; preds = %42, %40
  %67 = getelementptr inbounds nuw i8, ptr %27, i64 48
  store i32 0, ptr %67, align 8, !tbaa !36
  %68 = getelementptr inbounds nuw i8, ptr %27, i64 16
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %27, i8 0, i64 16, i1 false)
  %69 = load ptr, ptr %68, align 8, !tbaa !28
  store ptr %27, ptr %9, align 8, !tbaa !26
  %70 = icmp eq ptr %69, null
  br i1 %70, label %._crit_edge, label %71

._crit_edge:                                      ; preds = %66
  %.phi.trans.insert = getelementptr inbounds nuw i8, ptr %27, i64 24
  %.pre = load ptr, ptr %.phi.trans.insert, align 8, !tbaa !32
  br label %76

71:                                               ; preds = %12, %66
  %72 = phi ptr [ %27, %66 ], [ %10, %12 ]
  %73 = phi ptr [ %69, %66 ], [ %14, %12 ]
  %74 = getelementptr inbounds nuw i8, ptr %72, i64 16
  %75 = load ptr, ptr %73, align 8, !tbaa !38
  store ptr %75, ptr %74, align 8, !tbaa !28
  br label %81

76:                                               ; preds = %._crit_edge, %16, %57
  %77 = phi ptr [ %63, %57 ], [ %.pre, %._crit_edge ], [ %20, %16 ]
  %78 = phi ptr [ %58, %57 ], [ %27, %._crit_edge ], [ %10, %16 ]
  %79 = getelementptr inbounds nuw i8, ptr %78, i64 24
  %80 = getelementptr inbounds nuw i8, ptr %77, i64 %8
  store ptr %80, ptr %79, align 8, !tbaa !32
  br label %81

81:                                               ; preds = %76, %71
  %82 = phi ptr [ %72, %71 ], [ %78, %76 ]
  %83 = phi ptr [ %73, %71 ], [ %77, %76 ]
  %84 = getelementptr inbounds nuw i8, ptr %82, i64 40
  %85 = load i32, ptr %84, align 8, !tbaa !37
  %86 = add i32 %85, 1
  store i32 %86, ptr %84, align 8, !tbaa !37
  store ptr %82, ptr %83, align 8, !tbaa !40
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
  store ptr null, ptr %91, align 8, !tbaa !40
  br label %94

94:                                               ; preds = %81, %93
  %95 = phi ptr [ %91, %93 ], [ %83, %81 ]
  %96 = getelementptr inbounds nuw i8, ptr %95, i64 8
  store i64 5498700876338124098, ptr %96, align 8, !tbaa !42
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
  %5 = load i64, ptr %4, align 8, !tbaa !42
  %6 = icmp eq i64 %5, 5498700876338124098
  br i1 %6, label %8, label %7, !prof !43

7:                                                ; preds = %3
  tail call fastcc void @pool_foreign_block(ptr noundef nonnull @.str.26) #26
  unreachable

8:                                                ; preds = %3
  %9 = getelementptr inbounds i8, ptr %0, i64 -16
  %10 = load ptr, ptr %9, align 8, !tbaa !40
  %11 = icmp eq ptr %10, null
  br i1 %11, label %12, label %13

12:                                               ; preds = %8
  tail call void @free(ptr noundef nonnull %9)
  br label %64

13:                                               ; preds = %8
  %14 = getelementptr inbounds nuw i8, ptr %10, i64 16
  %15 = load ptr, ptr %14, align 8, !tbaa !28
  store ptr %15, ptr %9, align 8, !tbaa !38
  store ptr %9, ptr %14, align 8, !tbaa !28
  %16 = getelementptr inbounds nuw i8, ptr %10, i64 40
  %17 = load i32, ptr %16, align 8, !tbaa !37
  %18 = add i32 %17, -1
  store i32 %18, ptr %16, align 8, !tbaa !37
  %19 = getelementptr inbounds nuw i8, ptr %10, i64 44
  %20 = load i32, ptr %19, align 4, !tbaa !35
  %21 = zext i32 %20 to i64
  %22 = getelementptr inbounds nuw ptr, ptr @pool_current_page, i64 %21
  %23 = load ptr, ptr %22, align 8, !tbaa !26
  %24 = icmp eq ptr %10, %23
  %25 = icmp eq i32 %18, 0
  br i1 %24, label %26, label %30

26:                                               ; preds = %13
  br i1 %25, label %27, label %64

27:                                               ; preds = %26
  store ptr null, ptr %14, align 8, !tbaa !28
  %28 = getelementptr inbounds nuw i8, ptr %10, i64 64
  %29 = getelementptr inbounds nuw i8, ptr %10, i64 24
  store ptr %28, ptr %29, align 8, !tbaa !32
  store i32 0, ptr %16, align 8, !tbaa !37
  br label %64

30:                                               ; preds = %13
  %31 = getelementptr inbounds nuw i8, ptr %10, i64 48
  %32 = load i32, ptr %31, align 8, !tbaa !36
  %33 = icmp eq i32 %32, 0
  br i1 %25, label %34, label %55

34:                                               ; preds = %30
  br i1 %33, label %48, label %35

35:                                               ; preds = %34
  %36 = getelementptr inbounds nuw i8, ptr %10, i64 8
  %37 = load ptr, ptr %36, align 8, !tbaa !33
  %38 = icmp eq ptr %37, null
  %39 = load ptr, ptr %10, align 8, !tbaa !34
  br i1 %38, label %41, label %40

40:                                               ; preds = %35
  store ptr %39, ptr %37, align 8, !tbaa !34
  br label %43

41:                                               ; preds = %35
  %42 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %21
  store ptr %39, ptr %42, align 8, !tbaa !26
  br label %43

43:                                               ; preds = %41, %40
  %44 = icmp eq ptr %39, null
  br i1 %44, label %47, label %45

45:                                               ; preds = %43
  %46 = getelementptr inbounds nuw i8, ptr %39, i64 8
  store ptr %37, ptr %46, align 8, !tbaa !33
  br label %47

47:                                               ; preds = %43, %45
  store i32 0, ptr %31, align 8, !tbaa !36
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %10, i8 0, i64 16, i1 false)
  br label %48

48:                                               ; preds = %47, %34
  %49 = load i32, ptr @pool_empty_count, align 4, !tbaa !9
  %50 = icmp ugt i32 %49, 15
  br i1 %50, label %51, label %52

51:                                               ; preds = %48
  tail call void @free(ptr noundef nonnull %10)
  br label %64

52:                                               ; preds = %48
  %53 = load ptr, ptr @pool_empty_pages, align 8, !tbaa !26
  store ptr %53, ptr %10, align 8, !tbaa !34
  store ptr %10, ptr @pool_empty_pages, align 8, !tbaa !26
  %54 = add nuw nsw i32 %49, 1
  store i32 %54, ptr @pool_empty_count, align 4, !tbaa !9
  br label %64

55:                                               ; preds = %30
  br i1 %33, label %56, label %64

56:                                               ; preds = %55
  %57 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %21
  %58 = load ptr, ptr %57, align 8, !tbaa !26
  %59 = getelementptr inbounds nuw i8, ptr %10, i64 8
  store ptr null, ptr %59, align 8, !tbaa !33
  store ptr %58, ptr %10, align 8, !tbaa !34
  %60 = icmp eq ptr %58, null
  br i1 %60, label %63, label %61

61:                                               ; preds = %56
  %62 = getelementptr inbounds nuw i8, ptr %58, i64 8
  store ptr %10, ptr %62, align 8, !tbaa !33
  br label %63

63:                                               ; preds = %56, %61
  store ptr %10, ptr %57, align 8, !tbaa !26
  store i32 1, ptr %31, align 8, !tbaa !36
  br label %64

64:                                               ; preds = %12, %55, %63, %26, %27, %52, %51, %1
  ret void
}

; Function Attrs: cold nofree noinline noreturn nounwind optsize uwtable
define internal fastcc void @pool_foreign_block(ptr noundef %0) unnamed_addr #18 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.30, ptr noundef nonnull @.str.2.28) #23
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.30, ptr noundef %0) #23
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.41)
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
  store i64 5498700876338124098, ptr %21, align 8, !tbaa !42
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
  %8 = load i64, ptr %7, align 8, !tbaa !42
  %9 = icmp eq i64 %8, 5498700876338124098
  br i1 %9, label %11, label %10, !prof !43

10:                                               ; preds = %6
  tail call fastcc void @pool_foreign_block(ptr noundef nonnull @.str.1.27) #26
  unreachable

11:                                               ; preds = %6
  %12 = getelementptr inbounds i8, ptr %0, i64 -16
  %13 = icmp eq i64 %1, 0
  br i1 %13, label %14, label %15

14:                                               ; preds = %11
  tail call void @bucle_pool_free(ptr noundef nonnull %0)
  br label %36

15:                                               ; preds = %11
  %16 = load ptr, ptr %12, align 8, !tbaa !40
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
  %28 = load i32, ptr %27, align 4, !tbaa !35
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
attributes #5 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" }
attributes #6 = { mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #7 = { nofree nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #8 = { mustprogress nofree nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #9 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #10 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #11 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #12 = { mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #13 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #14 = { nofree noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #15 = { cold nofree noreturn nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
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

!llvm.dbg.cu = !{!0, !2, !4, !6}
!llvm.ident = !{!8}
!llvm.errno.tbaa = !{!9}
!llvm.module.flags = !{!13, !14, !15, !16, !17}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "languages/pascalli/runtime\\pascalli_string_rt.c", directory: ".")
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "src/compiler/backend/runtime/fragments\\bucle_arith_rt.c", directory: ".")
!4 = distinct !DICompileUnit(language: DW_LANG_C11, file: !5, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!5 = !DIFile(filename: "src/compiler/backend/runtime/fragments\\bucle_oom_rt.c", directory: ".")
!6 = distinct !DICompileUnit(language: DW_LANG_C11, file: !7, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!7 = !DIFile(filename: "src/compiler/backend/runtime/fragments\\bucle_pool_rt.c", directory: ".")
!8 = !{!"clang version 22.1.8"}
!9 = !{!10, !10, i64 0}
!10 = !{!"int", !11, i64 0}
!11 = !{!"omnipotent char", !12, i64 0}
!12 = !{!"Simple C/C++ TBAA"}
!13 = !{i32 2, !"Debug Info Version", i32 3}
!14 = !{i32 1, !"wchar_size", i32 2}
!15 = !{i32 8, !"PIC Level", i32 2}
!16 = !{i32 7, !"uwtable", i32 2}
!17 = !{i32 1, !"MaxTLSAlign", i32 65536}
!18 = !{!19, !21, i64 16}
!19 = !{!"BucleString", !20, i64 0, !20, i64 8, !21, i64 16}
!20 = !{!"long long", !11, i64 0}
!21 = !{!"p1 omnipotent char", !22, i64 0}
!22 = !{!"any pointer", !11, i64 0}
!23 = !{!11, !11, i64 0}
!24 = !{!19, !20, i64 0}
!25 = !{!19, !20, i64 8}
!26 = !{!27, !27, i64 0}
!27 = !{!"p1 _ZTS8PoolPage", !22, i64 0}
!28 = !{!29, !30, i64 16}
!29 = !{!"PoolPage", !27, i64 0, !27, i64 8, !30, i64 16, !21, i64 24, !21, i64 32, !10, i64 40, !10, i64 44, !10, i64 48}
!30 = !{!"p1 _ZTS8PoolFree", !22, i64 0}
!31 = !{!29, !21, i64 32}
!32 = !{!29, !21, i64 24}
!33 = !{!29, !27, i64 8}
!34 = !{!29, !27, i64 0}
!35 = !{!29, !10, i64 44}
!36 = !{!29, !10, i64 48}
!37 = !{!29, !10, i64 40}
!38 = !{!39, !30, i64 0}
!39 = !{!"PoolFree", !30, i64 0}
!40 = !{!41, !27, i64 0}
!41 = !{!"PoolHeader", !27, i64 0, !20, i64 8}
!42 = !{!41, !20, i64 8}
!43 = !{!"branch_weights", !"expected", i32 2000, i32 1}
