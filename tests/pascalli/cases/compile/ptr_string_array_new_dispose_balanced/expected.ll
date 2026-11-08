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
@.str.5 = private unnamed_addr constant [13 x i8] c"array index \00", align 1
@.str.6 = private unnamed_addr constant [16 x i8] c" out of range [\00", align 1
@.str.7 = private unnamed_addr constant [3 x i8] c", \00", align 1
@.str.15 = private unnamed_addr constant [34 x i8] c"runtime error: out of memory in '\00", align 1
@.str.2.17 = private unnamed_addr constant [17 x i8] c"runtime error: '\00", align 1
@.str.3.18 = private unnamed_addr constant [15 x i8] c"' cannot hold \00", align 1
@.str.5.20 = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@.fmt.i64 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat
@.bucle_arc_site = private unnamed_addr constant [18 x i8] c"ARC type registry\00", align 1
@str = private unnamed_addr constant [2 x i8] c")\00", align 1
@str.26 = private unnamed_addr constant [2 x i8] c"'\00", align 1
@str.27 = private unnamed_addr constant [10 x i8] c" elements\00", align 1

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
  %calloc423 = tail call dereferenceable_or_null(24) ptr @calloc(i64 1, i64 24)
  %6 = icmp eq ptr %calloc423, null
  br i1 %6, label %oom.err0, label %oom.ok1

oom.err0:                                         ; preds = %pascal_strings_init.exit
  tail call void @bucle_rt_out_of_memory(ptr nonnull @.str.lit.92)
  unreachable

oom.ok1:                                          ; preds = %pascal_strings_init.exit
  store ptr %calloc423, ptr @__bucle.src.1.p, align 8
  %7 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 3)
  %8 = getelementptr inbounds nuw i8, ptr %7, i64 16
  %9 = load ptr, ptr %8, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(3) %9, ptr noundef nonnull align 1 dereferenceable(3) @.str.lit.10, i64 3, i1 false)
  %10 = load ptr, ptr %8, align 8, !tbaa !16
  %11 = getelementptr inbounds nuw i8, ptr %10, i64 3
  store i8 0, ptr %11, align 1, !tbaa !21
  store i64 3, ptr %7, align 8, !tbaa !22
  %12 = load ptr, ptr @__bucle.src.1.p, align 8
  %hdr.i = getelementptr i8, ptr %7, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 8
  %13 = add i64 %rc.i, 1
  store i64 %13, ptr %hdr.i, align 8
  %14 = load ptr, ptr %12, align 8
  %15 = icmp eq ptr %14, null
  br i1 %15, label %bucle_arc_release.exit, label %do_release.i

do_release.i:                                     ; preds = %oom.ok1
  %hdr.i5 = getelementptr i8, ptr %14, i64 -16
  %rc.i6 = load i64, ptr %hdr.i5, align 4
  %rc1.i = add i64 %rc.i6, -1
  store i64 %rc1.i, ptr %hdr.i5, align 4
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
  tail call void @free(ptr %hdr.i5)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %oom.ok1, %do_release.i, %skip_dtor.i
  store ptr %7, ptr %12, align 8
  %rc.i9 = load i64, ptr %hdr.i, align 4
  %rc1.i10 = add i64 %rc.i9, -1
  store i64 %rc1.i10, ptr %hdr.i, align 4
  %21 = icmp eq i64 %rc1.i10, 0
  br i1 %21, label %do_free.i11, label %bucle_arc_release.exit23

do_free.i11:                                      ; preds = %bucle_arc_release.exit
  %tidp.i12 = getelementptr i8, ptr %7, i64 -8
  %tid.i13 = load i32, ptr %tidp.i12, align 4
  %22 = add i32 %tid.i13, -1
  %23 = icmp ult i32 %22, 63
  br i1 %23, label %lookup_desc.i15, label %skip_dtor.i14

lookup_desc.i15:                                  ; preds = %do_free.i11
  %idx.i16 = zext nneg i32 %tid.i13 to i64
  %slot.i17 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i16
  %desc.i18 = load ptr, ptr %slot.i17, align 8
  %24 = icmp eq ptr %desc.i18, null
  br i1 %24, label %skip_dtor.i14, label %read_dtor.i19

read_dtor.i19:                                    ; preds = %lookup_desc.i15
  %dtorp.i20 = getelementptr inbounds nuw i8, ptr %desc.i18, i64 16
  %dtor.i21 = load ptr, ptr %dtorp.i20, align 8
  %25 = icmp eq ptr %dtor.i21, null
  br i1 %25, label %skip_dtor.i14, label %call_dtor.i22

call_dtor.i22:                                    ; preds = %read_dtor.i19
  tail call void %dtor.i21(ptr nonnull %7)
  br label %skip_dtor.i14

skip_dtor.i14:                                    ; preds = %call_dtor.i22, %read_dtor.i19, %lookup_desc.i15, %do_free.i11
  tail call void @free(ptr %hdr.i)
  br label %bucle_arc_release.exit23

bucle_arc_release.exit23:                         ; preds = %bucle_arc_release.exit, %skip_dtor.i14
  %26 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 5)
  %27 = getelementptr inbounds nuw i8, ptr %26, i64 16
  %28 = load ptr, ptr %27, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(5) %28, ptr noundef nonnull align 1 dereferenceable(5) @.str.lit.22, i64 5, i1 false)
  %29 = load ptr, ptr %27, align 8, !tbaa !16
  %30 = getelementptr inbounds nuw i8, ptr %29, i64 5
  store i8 0, ptr %30, align 1, !tbaa !21
  store i64 5, ptr %26, align 8, !tbaa !22
  %31 = load ptr, ptr @__bucle.src.1.p, align 8
  %32 = getelementptr inbounds nuw i8, ptr %31, i64 16
  %hdr.i24 = getelementptr i8, ptr %26, i64 -16
  %rc.i25 = load i64, ptr %hdr.i24, align 8
  %33 = add i64 %rc.i25, 1
  store i64 %33, ptr %hdr.i24, align 8
  %34 = load ptr, ptr %32, align 8
  %35 = icmp eq ptr %34, null
  br i1 %35, label %bucle_arc_release.exit42, label %do_release.i26

do_release.i26:                                   ; preds = %bucle_arc_release.exit23
  %hdr.i27 = getelementptr i8, ptr %34, i64 -16
  %rc.i28 = load i64, ptr %hdr.i27, align 4
  %rc1.i29 = add i64 %rc.i28, -1
  store i64 %rc1.i29, ptr %hdr.i27, align 4
  %36 = icmp eq i64 %rc1.i29, 0
  br i1 %36, label %do_free.i30, label %bucle_arc_release.exit42

do_free.i30:                                      ; preds = %do_release.i26
  %tidp.i31 = getelementptr i8, ptr %34, i64 -8
  %tid.i32 = load i32, ptr %tidp.i31, align 4
  %37 = add i32 %tid.i32, -1
  %38 = icmp ult i32 %37, 63
  br i1 %38, label %lookup_desc.i34, label %skip_dtor.i33

lookup_desc.i34:                                  ; preds = %do_free.i30
  %idx.i35 = zext nneg i32 %tid.i32 to i64
  %slot.i36 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i35
  %desc.i37 = load ptr, ptr %slot.i36, align 8
  %39 = icmp eq ptr %desc.i37, null
  br i1 %39, label %skip_dtor.i33, label %read_dtor.i38

read_dtor.i38:                                    ; preds = %lookup_desc.i34
  %dtorp.i39 = getelementptr inbounds nuw i8, ptr %desc.i37, i64 16
  %dtor.i40 = load ptr, ptr %dtorp.i39, align 8
  %40 = icmp eq ptr %dtor.i40, null
  br i1 %40, label %skip_dtor.i33, label %call_dtor.i41

call_dtor.i41:                                    ; preds = %read_dtor.i38
  tail call void %dtor.i40(ptr nonnull %34)
  br label %skip_dtor.i33

skip_dtor.i33:                                    ; preds = %call_dtor.i41, %read_dtor.i38, %lookup_desc.i34, %do_free.i30
  tail call void @free(ptr %hdr.i27)
  br label %bucle_arc_release.exit42

bucle_arc_release.exit42:                         ; preds = %bucle_arc_release.exit23, %do_release.i26, %skip_dtor.i33
  store ptr %26, ptr %32, align 8
  %rc.i45 = load i64, ptr %hdr.i24, align 4
  %rc1.i46 = add i64 %rc.i45, -1
  store i64 %rc1.i46, ptr %hdr.i24, align 4
  %41 = icmp eq i64 %rc1.i46, 0
  br i1 %41, label %do_free.i47, label %bucle_arc_release.exit59

do_free.i47:                                      ; preds = %bucle_arc_release.exit42
  %tidp.i48 = getelementptr i8, ptr %26, i64 -8
  %tid.i49 = load i32, ptr %tidp.i48, align 4
  %42 = add i32 %tid.i49, -1
  %43 = icmp ult i32 %42, 63
  br i1 %43, label %lookup_desc.i51, label %skip_dtor.i50

lookup_desc.i51:                                  ; preds = %do_free.i47
  %idx.i52 = zext nneg i32 %tid.i49 to i64
  %slot.i53 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i52
  %desc.i54 = load ptr, ptr %slot.i53, align 8
  %44 = icmp eq ptr %desc.i54, null
  br i1 %44, label %skip_dtor.i50, label %read_dtor.i55

read_dtor.i55:                                    ; preds = %lookup_desc.i51
  %dtorp.i56 = getelementptr inbounds nuw i8, ptr %desc.i54, i64 16
  %dtor.i57 = load ptr, ptr %dtorp.i56, align 8
  %45 = icmp eq ptr %dtor.i57, null
  br i1 %45, label %skip_dtor.i50, label %call_dtor.i58

call_dtor.i58:                                    ; preds = %read_dtor.i55
  tail call void %dtor.i57(ptr nonnull %26)
  br label %skip_dtor.i50

skip_dtor.i50:                                    ; preds = %call_dtor.i58, %read_dtor.i55, %lookup_desc.i51, %do_free.i47
  tail call void @free(ptr %hdr.i24)
  br label %bucle_arc_release.exit59

bucle_arc_release.exit59:                         ; preds = %bucle_arc_release.exit42, %skip_dtor.i50
  %46 = load ptr, ptr @__bucle.src.1.p, align 8
  %47 = load ptr, ptr %46, align 8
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

.thread:                                          ; preds = %bucle_arc_release.exit59
  %54 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  br label %pascal_string_concat.exit

55:                                               ; preds = %bucle_arc_release.exit59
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
  %73 = load ptr, ptr @__bucle.src.1.p, align 8
  %hdr.i60 = getelementptr i8, ptr %61, i64 -16
  %rc.i61 = load i64, ptr %hdr.i60, align 8
  %74 = add i64 %rc.i61, 1
  store i64 %74, ptr %hdr.i60, align 8
  %75 = load ptr, ptr %73, align 8
  %76 = icmp eq ptr %75, null
  br i1 %76, label %bucle_arc_release.exit78, label %do_release.i62

do_release.i62:                                   ; preds = %pascal_string_concat.exit
  %hdr.i63 = getelementptr i8, ptr %75, i64 -16
  %rc.i64 = load i64, ptr %hdr.i63, align 4
  %rc1.i65 = add i64 %rc.i64, -1
  store i64 %rc1.i65, ptr %hdr.i63, align 4
  %77 = icmp eq i64 %rc1.i65, 0
  br i1 %77, label %do_free.i66, label %bucle_arc_release.exit78

do_free.i66:                                      ; preds = %do_release.i62
  %tidp.i67 = getelementptr i8, ptr %75, i64 -8
  %tid.i68 = load i32, ptr %tidp.i67, align 4
  %78 = add i32 %tid.i68, -1
  %79 = icmp ult i32 %78, 63
  br i1 %79, label %lookup_desc.i70, label %skip_dtor.i69

lookup_desc.i70:                                  ; preds = %do_free.i66
  %idx.i71 = zext nneg i32 %tid.i68 to i64
  %slot.i72 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i71
  %desc.i73 = load ptr, ptr %slot.i72, align 8
  %80 = icmp eq ptr %desc.i73, null
  br i1 %80, label %skip_dtor.i69, label %read_dtor.i74

read_dtor.i74:                                    ; preds = %lookup_desc.i70
  %dtorp.i75 = getelementptr inbounds nuw i8, ptr %desc.i73, i64 16
  %dtor.i76 = load ptr, ptr %dtorp.i75, align 8
  %81 = icmp eq ptr %dtor.i76, null
  br i1 %81, label %skip_dtor.i69, label %call_dtor.i77

call_dtor.i77:                                    ; preds = %read_dtor.i74
  tail call void %dtor.i76(ptr nonnull %75)
  br label %skip_dtor.i69

skip_dtor.i69:                                    ; preds = %call_dtor.i77, %read_dtor.i74, %lookup_desc.i70, %do_free.i66
  tail call void @free(ptr %hdr.i63)
  br label %bucle_arc_release.exit78

bucle_arc_release.exit78:                         ; preds = %pascal_string_concat.exit, %do_release.i62, %skip_dtor.i69
  store ptr %61, ptr %73, align 8
  %rc.i81 = load i64, ptr %hdr.i60, align 4
  %rc1.i82 = add i64 %rc.i81, -1
  store i64 %rc1.i82, ptr %hdr.i60, align 4
  %82 = icmp eq i64 %rc1.i82, 0
  br i1 %82, label %do_free.i83, label %bucle_arc_release.exit95

do_free.i83:                                      ; preds = %bucle_arc_release.exit78
  %tidp.i84 = getelementptr i8, ptr %61, i64 -8
  %tid.i85 = load i32, ptr %tidp.i84, align 4
  %83 = add i32 %tid.i85, -1
  %84 = icmp ult i32 %83, 63
  br i1 %84, label %lookup_desc.i87, label %skip_dtor.i86

lookup_desc.i87:                                  ; preds = %do_free.i83
  %idx.i88 = zext nneg i32 %tid.i85 to i64
  %slot.i89 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i88
  %desc.i90 = load ptr, ptr %slot.i89, align 8
  %85 = icmp eq ptr %desc.i90, null
  br i1 %85, label %skip_dtor.i86, label %read_dtor.i91

read_dtor.i91:                                    ; preds = %lookup_desc.i87
  %dtorp.i92 = getelementptr inbounds nuw i8, ptr %desc.i90, i64 16
  %dtor.i93 = load ptr, ptr %dtorp.i92, align 8
  %86 = icmp eq ptr %dtor.i93, null
  br i1 %86, label %skip_dtor.i86, label %call_dtor.i94

call_dtor.i94:                                    ; preds = %read_dtor.i91
  tail call void %dtor.i93(ptr nonnull %61)
  br label %skip_dtor.i86

skip_dtor.i86:                                    ; preds = %call_dtor.i94, %read_dtor.i91, %lookup_desc.i87, %do_free.i83
  tail call void @free(ptr %hdr.i60)
  br label %bucle_arc_release.exit95

bucle_arc_release.exit95:                         ; preds = %bucle_arc_release.exit78, %skip_dtor.i86
  %hdr.i97 = getelementptr i8, ptr %48, i64 -16
  %rc.i98 = load i64, ptr %hdr.i97, align 4
  %rc1.i99 = add i64 %rc.i98, -1
  store i64 %rc1.i99, ptr %hdr.i97, align 4
  %87 = icmp eq i64 %rc1.i99, 0
  br i1 %87, label %do_free.i100, label %bucle_arc_release.exit112

do_free.i100:                                     ; preds = %bucle_arc_release.exit95
  %tidp.i101 = getelementptr i8, ptr %48, i64 -8
  %tid.i102 = load i32, ptr %tidp.i101, align 4
  %88 = add i32 %tid.i102, -1
  %89 = icmp ult i32 %88, 63
  br i1 %89, label %lookup_desc.i104, label %skip_dtor.i103

lookup_desc.i104:                                 ; preds = %do_free.i100
  %idx.i105 = zext nneg i32 %tid.i102 to i64
  %slot.i106 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i105
  %desc.i107 = load ptr, ptr %slot.i106, align 8
  %90 = icmp eq ptr %desc.i107, null
  br i1 %90, label %skip_dtor.i103, label %read_dtor.i108

read_dtor.i108:                                   ; preds = %lookup_desc.i104
  %dtorp.i109 = getelementptr inbounds nuw i8, ptr %desc.i107, i64 16
  %dtor.i110 = load ptr, ptr %dtorp.i109, align 8
  %91 = icmp eq ptr %dtor.i110, null
  br i1 %91, label %skip_dtor.i103, label %call_dtor.i111

call_dtor.i111:                                   ; preds = %read_dtor.i108
  tail call void %dtor.i110(ptr nonnull %48)
  br label %skip_dtor.i103

skip_dtor.i103:                                   ; preds = %call_dtor.i111, %read_dtor.i108, %lookup_desc.i104, %do_free.i100
  tail call void @free(ptr %hdr.i97)
  br label %bucle_arc_release.exit112

bucle_arc_release.exit112:                        ; preds = %bucle_arc_release.exit95, %skip_dtor.i103
  store i64 1, ptr @__bucle.src.1.i, align 8
  br label %for.body3

for.body3:                                        ; preds = %bucle_arc_release.exit112, %bucle_arc_release.exit129
  %storemerge395 = phi i64 [ 1, %bucle_arc_release.exit112 ], [ %119, %bucle_arc_release.exit129 ]
  %92 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %storemerge395)
  %93 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %94 = getelementptr inbounds nuw i8, ptr %93, i64 16
  %95 = load ptr, ptr %94, align 8, !tbaa !16
  store i8 58, ptr %95, align 1
  %96 = load ptr, ptr %94, align 8, !tbaa !16
  %97 = getelementptr inbounds nuw i8, ptr %96, i64 1
  store i8 0, ptr %97, align 1, !tbaa !21
  store i64 1, ptr %93, align 8, !tbaa !22
  %98 = load ptr, ptr %94, align 8, !tbaa !16
  %99 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.20, ptr noundef %98) #16
  %100 = load i64, ptr @__bucle.src.1.i, align 8
  %101 = add i64 %100, -1
  %102 = icmp ult i64 %101, 3
  br i1 %102, label %bucle_array_index.exit, label %103

103:                                              ; preds = %for.body3
  tail call fastcc void @array_index_error(i64 noundef %100, i64 noundef 1, i64 noundef 3)
  unreachable

bucle_array_index.exit:                           ; preds = %for.body3
  %104 = load ptr, ptr @__bucle.src.1.p, align 8
  %105 = getelementptr inbounds nuw ptr, ptr %104, i64 %101
  %106 = load ptr, ptr %105, align 8
  %107 = icmp eq ptr %106, null
  br i1 %107, label %write_cstr.exit, label %108

108:                                              ; preds = %bucle_array_index.exit
  %109 = getelementptr inbounds nuw i8, ptr %106, i64 16
  %110 = load ptr, ptr %109, align 8, !tbaa !16
  br label %write_cstr.exit

write_cstr.exit:                                  ; preds = %bucle_array_index.exit, %108
  %111 = phi ptr [ %110, %108 ], [ @kPascalEmptyStringData, %bucle_array_index.exit ]
  %112 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.20, ptr noundef %111) #16
  %putchar.i = tail call i32 @putchar(i32 10)
  %hdr.i114 = getelementptr i8, ptr %93, i64 -16
  %rc.i115 = load i64, ptr %hdr.i114, align 4
  %rc1.i116 = add i64 %rc.i115, -1
  store i64 %rc1.i116, ptr %hdr.i114, align 4
  %113 = icmp eq i64 %rc1.i116, 0
  br i1 %113, label %do_free.i117, label %bucle_arc_release.exit129

do_free.i117:                                     ; preds = %write_cstr.exit
  %tidp.i118 = getelementptr i8, ptr %93, i64 -8
  %tid.i119 = load i32, ptr %tidp.i118, align 4
  %114 = add i32 %tid.i119, -1
  %115 = icmp ult i32 %114, 63
  br i1 %115, label %lookup_desc.i121, label %skip_dtor.i120

lookup_desc.i121:                                 ; preds = %do_free.i117
  %idx.i122 = zext nneg i32 %tid.i119 to i64
  %slot.i123 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i122
  %desc.i124 = load ptr, ptr %slot.i123, align 8
  %116 = icmp eq ptr %desc.i124, null
  br i1 %116, label %skip_dtor.i120, label %read_dtor.i125

read_dtor.i125:                                   ; preds = %lookup_desc.i121
  %dtorp.i126 = getelementptr inbounds nuw i8, ptr %desc.i124, i64 16
  %dtor.i127 = load ptr, ptr %dtorp.i126, align 8
  %117 = icmp eq ptr %dtor.i127, null
  br i1 %117, label %skip_dtor.i120, label %call_dtor.i128

call_dtor.i128:                                   ; preds = %read_dtor.i125
  tail call void %dtor.i127(ptr nonnull %93)
  br label %skip_dtor.i120

skip_dtor.i120:                                   ; preds = %call_dtor.i128, %read_dtor.i125, %lookup_desc.i121, %do_free.i117
  tail call void @free(ptr %hdr.i114)
  br label %bucle_arc_release.exit129

bucle_arc_release.exit129:                        ; preds = %write_cstr.exit, %skip_dtor.i120
  %118 = load i64, ptr @__bucle.src.1.i, align 8
  %119 = add i64 %118, 1
  store i64 %119, ptr @__bucle.src.1.i, align 8
  %120 = icmp slt i64 %119, 4
  br i1 %120, label %for.body3, label %for.exit5

for.exit5:                                        ; preds = %bucle_arc_release.exit129
  %121 = load ptr, ptr @__bucle.src.1.p, align 8
  %122 = icmp eq ptr %121, null
  br i1 %122, label %dispose.done7, label %dispose.release6

dispose.release6:                                 ; preds = %for.exit5
  %123 = load ptr, ptr %121, align 8
  %124 = icmp eq ptr %123, null
  br i1 %124, label %bucle_arc_release.exit146, label %do_release.i130

do_release.i130:                                  ; preds = %dispose.release6
  %hdr.i131 = getelementptr i8, ptr %123, i64 -16
  %rc.i132 = load i64, ptr %hdr.i131, align 4
  %rc1.i133 = add i64 %rc.i132, -1
  store i64 %rc1.i133, ptr %hdr.i131, align 4
  %125 = icmp eq i64 %rc1.i133, 0
  br i1 %125, label %do_free.i134, label %bucle_arc_release.exit146

do_free.i134:                                     ; preds = %do_release.i130
  %tidp.i135 = getelementptr i8, ptr %123, i64 -8
  %tid.i136 = load i32, ptr %tidp.i135, align 4
  %126 = add i32 %tid.i136, -1
  %127 = icmp ult i32 %126, 63
  br i1 %127, label %lookup_desc.i138, label %skip_dtor.i137

lookup_desc.i138:                                 ; preds = %do_free.i134
  %idx.i139 = zext nneg i32 %tid.i136 to i64
  %slot.i140 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i139
  %desc.i141 = load ptr, ptr %slot.i140, align 8
  %128 = icmp eq ptr %desc.i141, null
  br i1 %128, label %skip_dtor.i137, label %read_dtor.i142

read_dtor.i142:                                   ; preds = %lookup_desc.i138
  %dtorp.i143 = getelementptr inbounds nuw i8, ptr %desc.i141, i64 16
  %dtor.i144 = load ptr, ptr %dtorp.i143, align 8
  %129 = icmp eq ptr %dtor.i144, null
  br i1 %129, label %skip_dtor.i137, label %call_dtor.i145

call_dtor.i145:                                   ; preds = %read_dtor.i142
  tail call void %dtor.i144(ptr nonnull %123)
  br label %skip_dtor.i137

skip_dtor.i137:                                   ; preds = %call_dtor.i145, %read_dtor.i142, %lookup_desc.i138, %do_free.i134
  tail call void @free(ptr %hdr.i131)
  br label %bucle_arc_release.exit146

bucle_arc_release.exit146:                        ; preds = %dispose.release6, %do_release.i130, %skip_dtor.i137
  %130 = getelementptr inbounds nuw i8, ptr %121, i64 8
  %131 = load ptr, ptr %130, align 8
  %132 = icmp eq ptr %131, null
  br i1 %132, label %bucle_arc_release.exit163, label %do_release.i147

do_release.i147:                                  ; preds = %bucle_arc_release.exit146
  %hdr.i148 = getelementptr i8, ptr %131, i64 -16
  %rc.i149 = load i64, ptr %hdr.i148, align 4
  %rc1.i150 = add i64 %rc.i149, -1
  store i64 %rc1.i150, ptr %hdr.i148, align 4
  %133 = icmp eq i64 %rc1.i150, 0
  br i1 %133, label %do_free.i151, label %bucle_arc_release.exit163

do_free.i151:                                     ; preds = %do_release.i147
  %tidp.i152 = getelementptr i8, ptr %131, i64 -8
  %tid.i153 = load i32, ptr %tidp.i152, align 4
  %134 = add i32 %tid.i153, -1
  %135 = icmp ult i32 %134, 63
  br i1 %135, label %lookup_desc.i155, label %skip_dtor.i154

lookup_desc.i155:                                 ; preds = %do_free.i151
  %idx.i156 = zext nneg i32 %tid.i153 to i64
  %slot.i157 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i156
  %desc.i158 = load ptr, ptr %slot.i157, align 8
  %136 = icmp eq ptr %desc.i158, null
  br i1 %136, label %skip_dtor.i154, label %read_dtor.i159

read_dtor.i159:                                   ; preds = %lookup_desc.i155
  %dtorp.i160 = getelementptr inbounds nuw i8, ptr %desc.i158, i64 16
  %dtor.i161 = load ptr, ptr %dtorp.i160, align 8
  %137 = icmp eq ptr %dtor.i161, null
  br i1 %137, label %skip_dtor.i154, label %call_dtor.i162

call_dtor.i162:                                   ; preds = %read_dtor.i159
  tail call void %dtor.i161(ptr nonnull %131)
  br label %skip_dtor.i154

skip_dtor.i154:                                   ; preds = %call_dtor.i162, %read_dtor.i159, %lookup_desc.i155, %do_free.i151
  tail call void @free(ptr %hdr.i148)
  br label %bucle_arc_release.exit163

bucle_arc_release.exit163:                        ; preds = %bucle_arc_release.exit146, %do_release.i147, %skip_dtor.i154
  %138 = getelementptr inbounds nuw i8, ptr %121, i64 16
  %139 = load ptr, ptr %138, align 8
  %140 = icmp eq ptr %139, null
  br i1 %140, label %dispose.done7, label %do_release.i164

do_release.i164:                                  ; preds = %bucle_arc_release.exit163
  %hdr.i165 = getelementptr i8, ptr %139, i64 -16
  %rc.i166 = load i64, ptr %hdr.i165, align 4
  %rc1.i167 = add i64 %rc.i166, -1
  store i64 %rc1.i167, ptr %hdr.i165, align 4
  %141 = icmp eq i64 %rc1.i167, 0
  br i1 %141, label %do_free.i168, label %dispose.done7

do_free.i168:                                     ; preds = %do_release.i164
  %tidp.i169 = getelementptr i8, ptr %139, i64 -8
  %tid.i170 = load i32, ptr %tidp.i169, align 4
  %142 = add i32 %tid.i170, -1
  %143 = icmp ult i32 %142, 63
  br i1 %143, label %lookup_desc.i172, label %skip_dtor.i171

lookup_desc.i172:                                 ; preds = %do_free.i168
  %idx.i173 = zext nneg i32 %tid.i170 to i64
  %slot.i174 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i173
  %desc.i175 = load ptr, ptr %slot.i174, align 8
  %144 = icmp eq ptr %desc.i175, null
  br i1 %144, label %skip_dtor.i171, label %read_dtor.i176

read_dtor.i176:                                   ; preds = %lookup_desc.i172
  %dtorp.i177 = getelementptr inbounds nuw i8, ptr %desc.i175, i64 16
  %dtor.i178 = load ptr, ptr %dtorp.i177, align 8
  %145 = icmp eq ptr %dtor.i178, null
  br i1 %145, label %skip_dtor.i171, label %call_dtor.i179

call_dtor.i179:                                   ; preds = %read_dtor.i176
  tail call void %dtor.i178(ptr nonnull %139)
  br label %skip_dtor.i171

skip_dtor.i171:                                   ; preds = %call_dtor.i179, %read_dtor.i176, %lookup_desc.i172, %do_free.i168
  tail call void @free(ptr %hdr.i165)
  br label %dispose.done7

dispose.done7:                                    ; preds = %skip_dtor.i171, %do_release.i164, %bucle_arc_release.exit163, %for.exit5
  tail call void @free(ptr %121)
  %calloc = tail call dereferenceable_or_null(32) ptr @calloc(i64 1, i64 32)
  %146 = icmp eq ptr %calloc, null
  br i1 %146, label %oom.err8, label %oom.ok9

oom.err8:                                         ; preds = %dispose.done7
  tail call void @bucle_rt_out_of_memory(ptr nonnull @.str.lit.92)
  unreachable

oom.ok9:                                          ; preds = %dispose.done7
  store ptr %calloc, ptr @__bucle.src.1.g, align 8
  %147 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %148 = getelementptr inbounds nuw i8, ptr %147, i64 16
  %149 = load ptr, ptr %148, align 8, !tbaa !16
  store i8 98, ptr %149, align 1
  %150 = load ptr, ptr %148, align 8, !tbaa !16
  %151 = getelementptr inbounds nuw i8, ptr %150, i64 1
  store i8 0, ptr %151, align 1, !tbaa !21
  store i64 1, ptr %147, align 8, !tbaa !22
  %152 = load ptr, ptr @__bucle.src.1.g, align 8
  %153 = getelementptr inbounds nuw i8, ptr %152, i64 16
  %hdr.i181 = getelementptr i8, ptr %147, i64 -16
  %rc.i182 = load i64, ptr %hdr.i181, align 8
  %154 = add i64 %rc.i182, 1
  store i64 %154, ptr %hdr.i181, align 8
  %155 = load ptr, ptr %153, align 8
  %156 = icmp eq ptr %155, null
  br i1 %156, label %bucle_arc_release.exit199, label %do_release.i183

do_release.i183:                                  ; preds = %oom.ok9
  %hdr.i184 = getelementptr i8, ptr %155, i64 -16
  %rc.i185 = load i64, ptr %hdr.i184, align 4
  %rc1.i186 = add i64 %rc.i185, -1
  store i64 %rc1.i186, ptr %hdr.i184, align 4
  %157 = icmp eq i64 %rc1.i186, 0
  br i1 %157, label %do_free.i187, label %bucle_arc_release.exit199

do_free.i187:                                     ; preds = %do_release.i183
  %tidp.i188 = getelementptr i8, ptr %155, i64 -8
  %tid.i189 = load i32, ptr %tidp.i188, align 4
  %158 = add i32 %tid.i189, -1
  %159 = icmp ult i32 %158, 63
  br i1 %159, label %lookup_desc.i191, label %skip_dtor.i190

lookup_desc.i191:                                 ; preds = %do_free.i187
  %idx.i192 = zext nneg i32 %tid.i189 to i64
  %slot.i193 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i192
  %desc.i194 = load ptr, ptr %slot.i193, align 8
  %160 = icmp eq ptr %desc.i194, null
  br i1 %160, label %skip_dtor.i190, label %read_dtor.i195

read_dtor.i195:                                   ; preds = %lookup_desc.i191
  %dtorp.i196 = getelementptr inbounds nuw i8, ptr %desc.i194, i64 16
  %dtor.i197 = load ptr, ptr %dtorp.i196, align 8
  %161 = icmp eq ptr %dtor.i197, null
  br i1 %161, label %skip_dtor.i190, label %call_dtor.i198

call_dtor.i198:                                   ; preds = %read_dtor.i195
  tail call void %dtor.i197(ptr nonnull %155)
  br label %skip_dtor.i190

skip_dtor.i190:                                   ; preds = %call_dtor.i198, %read_dtor.i195, %lookup_desc.i191, %do_free.i187
  tail call void @free(ptr %hdr.i184)
  br label %bucle_arc_release.exit199

bucle_arc_release.exit199:                        ; preds = %oom.ok9, %do_release.i183, %skip_dtor.i190
  store ptr %147, ptr %153, align 8
  %rc.i202 = load i64, ptr %hdr.i181, align 4
  %rc1.i203 = add i64 %rc.i202, -1
  store i64 %rc1.i203, ptr %hdr.i181, align 4
  %162 = icmp eq i64 %rc1.i203, 0
  br i1 %162, label %do_free.i204, label %bucle_arc_release.exit216

do_free.i204:                                     ; preds = %bucle_arc_release.exit199
  %tidp.i205 = getelementptr i8, ptr %147, i64 -8
  %tid.i206 = load i32, ptr %tidp.i205, align 4
  %163 = add i32 %tid.i206, -1
  %164 = icmp ult i32 %163, 63
  br i1 %164, label %lookup_desc.i208, label %skip_dtor.i207

lookup_desc.i208:                                 ; preds = %do_free.i204
  %idx.i209 = zext nneg i32 %tid.i206 to i64
  %slot.i210 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i209
  %desc.i211 = load ptr, ptr %slot.i210, align 8
  %165 = icmp eq ptr %desc.i211, null
  br i1 %165, label %skip_dtor.i207, label %read_dtor.i212

read_dtor.i212:                                   ; preds = %lookup_desc.i208
  %dtorp.i213 = getelementptr inbounds nuw i8, ptr %desc.i211, i64 16
  %dtor.i214 = load ptr, ptr %dtorp.i213, align 8
  %166 = icmp eq ptr %dtor.i214, null
  br i1 %166, label %skip_dtor.i207, label %call_dtor.i215

call_dtor.i215:                                   ; preds = %read_dtor.i212
  tail call void %dtor.i214(ptr nonnull %147)
  br label %skip_dtor.i207

skip_dtor.i207:                                   ; preds = %call_dtor.i215, %read_dtor.i212, %lookup_desc.i208, %do_free.i204
  tail call void @free(ptr %hdr.i181)
  br label %bucle_arc_release.exit216

bucle_arc_release.exit216:                        ; preds = %bucle_arc_release.exit199, %skip_dtor.i207
  %167 = load ptr, ptr @__bucle.src.1.g, align 8
  %168 = getelementptr inbounds nuw i8, ptr %167, i64 16
  %169 = load ptr, ptr %168, align 8
  %170 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %171 = getelementptr inbounds nuw i8, ptr %170, i64 16
  %172 = load ptr, ptr %171, align 8, !tbaa !16
  store i8 97, ptr %172, align 1
  %173 = load ptr, ptr %171, align 8, !tbaa !16
  %174 = getelementptr inbounds nuw i8, ptr %173, i64 1
  store i8 0, ptr %174, align 1, !tbaa !21
  store i64 1, ptr %170, align 8, !tbaa !22
  %175 = icmp eq ptr %169, null
  br i1 %175, label %.thread394, label %177

.thread394:                                       ; preds = %bucle_arc_release.exit216
  %176 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  br label %pascal_string_concat.exit217

177:                                              ; preds = %bucle_arc_release.exit216
  %178 = load i64, ptr %169, align 8, !tbaa !22
  %179 = add i64 %178, 1
  %180 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %179)
  %181 = getelementptr inbounds nuw i8, ptr %169, i64 16
  %182 = load ptr, ptr %181, align 8, !tbaa !16
  br label %pascal_string_concat.exit217

pascal_string_concat.exit217:                     ; preds = %.thread394, %177
  %183 = phi ptr [ %180, %177 ], [ %176, %.thread394 ]
  %184 = phi i64 [ %179, %177 ], [ 1, %.thread394 ]
  %185 = phi i64 [ %178, %177 ], [ 0, %.thread394 ]
  %186 = phi ptr [ %182, %177 ], [ @kPascalEmptyStringData, %.thread394 ]
  %187 = getelementptr inbounds nuw i8, ptr %183, i64 16
  %188 = load ptr, ptr %187, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %188, ptr align 1 %186, i64 %185, i1 false)
  %189 = load ptr, ptr %187, align 8, !tbaa !16
  %190 = load ptr, ptr %171, align 8, !tbaa !16
  %191 = getelementptr inbounds i8, ptr %189, i64 %185
  %192 = load i8, ptr %190, align 1
  store i8 %192, ptr %191, align 1
  %193 = load ptr, ptr %187, align 8, !tbaa !16
  %194 = getelementptr inbounds i8, ptr %193, i64 %184
  store i8 0, ptr %194, align 1, !tbaa !21
  store i64 %184, ptr %183, align 8, !tbaa !22
  %195 = load ptr, ptr @__bucle.src.1.g, align 8
  %196 = getelementptr inbounds nuw i8, ptr %195, i64 8
  %hdr.i218 = getelementptr i8, ptr %183, i64 -16
  %rc.i219 = load i64, ptr %hdr.i218, align 8
  %197 = add i64 %rc.i219, 1
  store i64 %197, ptr %hdr.i218, align 8
  %198 = load ptr, ptr %196, align 8
  %199 = icmp eq ptr %198, null
  br i1 %199, label %bucle_arc_release.exit236, label %do_release.i220

do_release.i220:                                  ; preds = %pascal_string_concat.exit217
  %hdr.i221 = getelementptr i8, ptr %198, i64 -16
  %rc.i222 = load i64, ptr %hdr.i221, align 4
  %rc1.i223 = add i64 %rc.i222, -1
  store i64 %rc1.i223, ptr %hdr.i221, align 4
  %200 = icmp eq i64 %rc1.i223, 0
  br i1 %200, label %do_free.i224, label %bucle_arc_release.exit236

do_free.i224:                                     ; preds = %do_release.i220
  %tidp.i225 = getelementptr i8, ptr %198, i64 -8
  %tid.i226 = load i32, ptr %tidp.i225, align 4
  %201 = add i32 %tid.i226, -1
  %202 = icmp ult i32 %201, 63
  br i1 %202, label %lookup_desc.i228, label %skip_dtor.i227

lookup_desc.i228:                                 ; preds = %do_free.i224
  %idx.i229 = zext nneg i32 %tid.i226 to i64
  %slot.i230 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i229
  %desc.i231 = load ptr, ptr %slot.i230, align 8
  %203 = icmp eq ptr %desc.i231, null
  br i1 %203, label %skip_dtor.i227, label %read_dtor.i232

read_dtor.i232:                                   ; preds = %lookup_desc.i228
  %dtorp.i233 = getelementptr inbounds nuw i8, ptr %desc.i231, i64 16
  %dtor.i234 = load ptr, ptr %dtorp.i233, align 8
  %204 = icmp eq ptr %dtor.i234, null
  br i1 %204, label %skip_dtor.i227, label %call_dtor.i235

call_dtor.i235:                                   ; preds = %read_dtor.i232
  tail call void %dtor.i234(ptr nonnull %198)
  br label %skip_dtor.i227

skip_dtor.i227:                                   ; preds = %call_dtor.i235, %read_dtor.i232, %lookup_desc.i228, %do_free.i224
  tail call void @free(ptr %hdr.i221)
  br label %bucle_arc_release.exit236

bucle_arc_release.exit236:                        ; preds = %pascal_string_concat.exit217, %do_release.i220, %skip_dtor.i227
  store ptr %183, ptr %196, align 8
  %rc.i239 = load i64, ptr %hdr.i218, align 4
  %rc1.i240 = add i64 %rc.i239, -1
  store i64 %rc1.i240, ptr %hdr.i218, align 4
  %205 = icmp eq i64 %rc1.i240, 0
  br i1 %205, label %do_free.i241, label %bucle_arc_release.exit253

do_free.i241:                                     ; preds = %bucle_arc_release.exit236
  %tidp.i242 = getelementptr i8, ptr %183, i64 -8
  %tid.i243 = load i32, ptr %tidp.i242, align 4
  %206 = add i32 %tid.i243, -1
  %207 = icmp ult i32 %206, 63
  br i1 %207, label %lookup_desc.i245, label %skip_dtor.i244

lookup_desc.i245:                                 ; preds = %do_free.i241
  %idx.i246 = zext nneg i32 %tid.i243 to i64
  %slot.i247 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i246
  %desc.i248 = load ptr, ptr %slot.i247, align 8
  %208 = icmp eq ptr %desc.i248, null
  br i1 %208, label %skip_dtor.i244, label %read_dtor.i249

read_dtor.i249:                                   ; preds = %lookup_desc.i245
  %dtorp.i250 = getelementptr inbounds nuw i8, ptr %desc.i248, i64 16
  %dtor.i251 = load ptr, ptr %dtorp.i250, align 8
  %209 = icmp eq ptr %dtor.i251, null
  br i1 %209, label %skip_dtor.i244, label %call_dtor.i252

call_dtor.i252:                                   ; preds = %read_dtor.i249
  tail call void %dtor.i251(ptr nonnull %183)
  br label %skip_dtor.i244

skip_dtor.i244:                                   ; preds = %call_dtor.i252, %read_dtor.i249, %lookup_desc.i245, %do_free.i241
  tail call void @free(ptr %hdr.i218)
  br label %bucle_arc_release.exit253

bucle_arc_release.exit253:                        ; preds = %bucle_arc_release.exit236, %skip_dtor.i244
  %hdr.i255 = getelementptr i8, ptr %170, i64 -16
  %rc.i256 = load i64, ptr %hdr.i255, align 4
  %rc1.i257 = add i64 %rc.i256, -1
  store i64 %rc1.i257, ptr %hdr.i255, align 4
  %210 = icmp eq i64 %rc1.i257, 0
  br i1 %210, label %do_free.i258, label %bucle_arc_release.exit270

do_free.i258:                                     ; preds = %bucle_arc_release.exit253
  %tidp.i259 = getelementptr i8, ptr %170, i64 -8
  %tid.i260 = load i32, ptr %tidp.i259, align 4
  %211 = add i32 %tid.i260, -1
  %212 = icmp ult i32 %211, 63
  br i1 %212, label %lookup_desc.i262, label %skip_dtor.i261

lookup_desc.i262:                                 ; preds = %do_free.i258
  %idx.i263 = zext nneg i32 %tid.i260 to i64
  %slot.i264 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i263
  %desc.i265 = load ptr, ptr %slot.i264, align 8
  %213 = icmp eq ptr %desc.i265, null
  br i1 %213, label %skip_dtor.i261, label %read_dtor.i266

read_dtor.i266:                                   ; preds = %lookup_desc.i262
  %dtorp.i267 = getelementptr inbounds nuw i8, ptr %desc.i265, i64 16
  %dtor.i268 = load ptr, ptr %dtorp.i267, align 8
  %214 = icmp eq ptr %dtor.i268, null
  br i1 %214, label %skip_dtor.i261, label %call_dtor.i269

call_dtor.i269:                                   ; preds = %read_dtor.i266
  tail call void %dtor.i268(ptr nonnull %170)
  br label %skip_dtor.i261

skip_dtor.i261:                                   ; preds = %call_dtor.i269, %read_dtor.i266, %lookup_desc.i262, %do_free.i258
  tail call void @free(ptr %hdr.i255)
  br label %bucle_arc_release.exit270

bucle_arc_release.exit270:                        ; preds = %bucle_arc_release.exit253, %skip_dtor.i261
  %215 = load ptr, ptr @__bucle.src.1.g, align 8
  %216 = getelementptr inbounds nuw i8, ptr %215, i64 8
  %217 = load ptr, ptr %216, align 8
  %218 = icmp eq ptr %217, null
  br i1 %218, label %write_cstr.exit271, label %219

219:                                              ; preds = %bucle_arc_release.exit270
  %220 = getelementptr inbounds nuw i8, ptr %217, i64 16
  %221 = load ptr, ptr %220, align 8, !tbaa !16
  br label %write_cstr.exit271

write_cstr.exit271:                               ; preds = %bucle_arc_release.exit270, %219
  %222 = phi ptr [ %221, %219 ], [ @kPascalEmptyStringData, %bucle_arc_release.exit270 ]
  %223 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.20, ptr noundef %222) #16
  %224 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %225 = getelementptr inbounds nuw i8, ptr %224, i64 16
  %226 = load ptr, ptr %225, align 8, !tbaa !16
  store i8 32, ptr %226, align 1
  %227 = load ptr, ptr %225, align 8, !tbaa !16
  %228 = getelementptr inbounds nuw i8, ptr %227, i64 1
  store i8 0, ptr %228, align 1, !tbaa !21
  store i64 1, ptr %224, align 8, !tbaa !22
  %229 = load ptr, ptr %225, align 8, !tbaa !16
  %230 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.20, ptr noundef %229) #16
  %231 = load ptr, ptr @__bucle.src.1.g, align 8
  %232 = getelementptr inbounds nuw i8, ptr %231, i64 16
  %233 = load ptr, ptr %232, align 8
  %234 = icmp eq ptr %233, null
  br i1 %234, label %write_cstr.exit272, label %235

235:                                              ; preds = %write_cstr.exit271
  %236 = getelementptr inbounds nuw i8, ptr %233, i64 16
  %237 = load ptr, ptr %236, align 8, !tbaa !16
  br label %write_cstr.exit272

write_cstr.exit272:                               ; preds = %write_cstr.exit271, %235
  %238 = phi ptr [ %237, %235 ], [ @kPascalEmptyStringData, %write_cstr.exit271 ]
  %239 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.20, ptr noundef %238) #16
  %240 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 2)
  %241 = getelementptr inbounds nuw i8, ptr %240, i64 16
  %242 = load ptr, ptr %241, align 8, !tbaa !16
  store i16 23328, ptr %242, align 1
  %243 = load ptr, ptr %241, align 8, !tbaa !16
  %244 = getelementptr inbounds nuw i8, ptr %243, i64 2
  store i8 0, ptr %244, align 1, !tbaa !21
  store i64 2, ptr %240, align 8, !tbaa !22
  %245 = load ptr, ptr %241, align 8, !tbaa !16
  %246 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.20, ptr noundef %245) #16
  %247 = load ptr, ptr @__bucle.src.1.g, align 8
  %248 = load ptr, ptr %247, align 8
  %249 = icmp eq ptr %248, null
  br i1 %249, label %write_cstr.exit273, label %250

250:                                              ; preds = %write_cstr.exit272
  %251 = getelementptr inbounds nuw i8, ptr %248, i64 16
  %252 = load ptr, ptr %251, align 8, !tbaa !16
  br label %write_cstr.exit273

write_cstr.exit273:                               ; preds = %write_cstr.exit272, %250
  %253 = phi ptr [ %252, %250 ], [ @kPascalEmptyStringData, %write_cstr.exit272 ]
  %254 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.20, ptr noundef %253) #16
  %255 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %256 = getelementptr inbounds nuw i8, ptr %255, i64 16
  %257 = load ptr, ptr %256, align 8, !tbaa !16
  store i8 93, ptr %257, align 1
  %258 = load ptr, ptr %256, align 8, !tbaa !16
  %259 = getelementptr inbounds nuw i8, ptr %258, i64 1
  store i8 0, ptr %259, align 1, !tbaa !21
  store i64 1, ptr %255, align 8, !tbaa !22
  %260 = load ptr, ptr %256, align 8, !tbaa !16
  %261 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.20, ptr noundef %260) #16
  %putchar.i274 = tail call i32 @putchar(i32 10)
  %hdr.i276 = getelementptr i8, ptr %255, i64 -16
  %rc.i277 = load i64, ptr %hdr.i276, align 8
  %rc1.i278 = add i64 %rc.i277, -1
  store i64 %rc1.i278, ptr %hdr.i276, align 8
  %262 = icmp eq i64 %rc1.i278, 0
  br i1 %262, label %do_free.i279, label %bucle_arc_release.exit291

do_free.i279:                                     ; preds = %write_cstr.exit273
  %tidp.i280 = getelementptr i8, ptr %255, i64 -8
  %tid.i281 = load i32, ptr %tidp.i280, align 4
  %263 = add i32 %tid.i281, -1
  %264 = icmp ult i32 %263, 63
  br i1 %264, label %lookup_desc.i283, label %skip_dtor.i282

lookup_desc.i283:                                 ; preds = %do_free.i279
  %idx.i284 = zext nneg i32 %tid.i281 to i64
  %slot.i285 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i284
  %desc.i286 = load ptr, ptr %slot.i285, align 8
  %265 = icmp eq ptr %desc.i286, null
  br i1 %265, label %skip_dtor.i282, label %read_dtor.i287

read_dtor.i287:                                   ; preds = %lookup_desc.i283
  %dtorp.i288 = getelementptr inbounds nuw i8, ptr %desc.i286, i64 16
  %dtor.i289 = load ptr, ptr %dtorp.i288, align 8
  %266 = icmp eq ptr %dtor.i289, null
  br i1 %266, label %skip_dtor.i282, label %call_dtor.i290

call_dtor.i290:                                   ; preds = %read_dtor.i287
  tail call void %dtor.i289(ptr nonnull %255)
  br label %skip_dtor.i282

skip_dtor.i282:                                   ; preds = %call_dtor.i290, %read_dtor.i287, %lookup_desc.i283, %do_free.i279
  tail call void @free(ptr %hdr.i276)
  br label %bucle_arc_release.exit291

bucle_arc_release.exit291:                        ; preds = %write_cstr.exit273, %skip_dtor.i282
  %hdr.i293 = getelementptr i8, ptr %240, i64 -16
  %rc.i294 = load i64, ptr %hdr.i293, align 4
  %rc1.i295 = add i64 %rc.i294, -1
  store i64 %rc1.i295, ptr %hdr.i293, align 4
  %267 = icmp eq i64 %rc1.i295, 0
  br i1 %267, label %do_free.i296, label %bucle_arc_release.exit308

do_free.i296:                                     ; preds = %bucle_arc_release.exit291
  %tidp.i297 = getelementptr i8, ptr %240, i64 -8
  %tid.i298 = load i32, ptr %tidp.i297, align 4
  %268 = add i32 %tid.i298, -1
  %269 = icmp ult i32 %268, 63
  br i1 %269, label %lookup_desc.i300, label %skip_dtor.i299

lookup_desc.i300:                                 ; preds = %do_free.i296
  %idx.i301 = zext nneg i32 %tid.i298 to i64
  %slot.i302 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i301
  %desc.i303 = load ptr, ptr %slot.i302, align 8
  %270 = icmp eq ptr %desc.i303, null
  br i1 %270, label %skip_dtor.i299, label %read_dtor.i304

read_dtor.i304:                                   ; preds = %lookup_desc.i300
  %dtorp.i305 = getelementptr inbounds nuw i8, ptr %desc.i303, i64 16
  %dtor.i306 = load ptr, ptr %dtorp.i305, align 8
  %271 = icmp eq ptr %dtor.i306, null
  br i1 %271, label %skip_dtor.i299, label %call_dtor.i307

call_dtor.i307:                                   ; preds = %read_dtor.i304
  tail call void %dtor.i306(ptr nonnull %240)
  br label %skip_dtor.i299

skip_dtor.i299:                                   ; preds = %call_dtor.i307, %read_dtor.i304, %lookup_desc.i300, %do_free.i296
  tail call void @free(ptr %hdr.i293)
  br label %bucle_arc_release.exit308

bucle_arc_release.exit308:                        ; preds = %bucle_arc_release.exit291, %skip_dtor.i299
  %hdr.i310 = getelementptr i8, ptr %224, i64 -16
  %rc.i311 = load i64, ptr %hdr.i310, align 4
  %rc1.i312 = add i64 %rc.i311, -1
  store i64 %rc1.i312, ptr %hdr.i310, align 4
  %272 = icmp eq i64 %rc1.i312, 0
  br i1 %272, label %do_free.i313, label %bucle_arc_release.exit325

do_free.i313:                                     ; preds = %bucle_arc_release.exit308
  %tidp.i314 = getelementptr i8, ptr %224, i64 -8
  %tid.i315 = load i32, ptr %tidp.i314, align 4
  %273 = add i32 %tid.i315, -1
  %274 = icmp ult i32 %273, 63
  br i1 %274, label %lookup_desc.i317, label %skip_dtor.i316

lookup_desc.i317:                                 ; preds = %do_free.i313
  %idx.i318 = zext nneg i32 %tid.i315 to i64
  %slot.i319 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i318
  %desc.i320 = load ptr, ptr %slot.i319, align 8
  %275 = icmp eq ptr %desc.i320, null
  br i1 %275, label %skip_dtor.i316, label %read_dtor.i321

read_dtor.i321:                                   ; preds = %lookup_desc.i317
  %dtorp.i322 = getelementptr inbounds nuw i8, ptr %desc.i320, i64 16
  %dtor.i323 = load ptr, ptr %dtorp.i322, align 8
  %276 = icmp eq ptr %dtor.i323, null
  br i1 %276, label %skip_dtor.i316, label %call_dtor.i324

call_dtor.i324:                                   ; preds = %read_dtor.i321
  tail call void %dtor.i323(ptr nonnull %224)
  br label %skip_dtor.i316

skip_dtor.i316:                                   ; preds = %call_dtor.i324, %read_dtor.i321, %lookup_desc.i317, %do_free.i313
  tail call void @free(ptr %hdr.i310)
  br label %bucle_arc_release.exit325

bucle_arc_release.exit325:                        ; preds = %bucle_arc_release.exit308, %skip_dtor.i316
  %277 = load ptr, ptr @__bucle.src.1.g, align 8
  %278 = icmp eq ptr %277, null
  br i1 %278, label %dispose.done11, label %dispose.release10

dispose.release10:                                ; preds = %bucle_arc_release.exit325
  %279 = load ptr, ptr %277, align 8
  %280 = icmp eq ptr %279, null
  br i1 %280, label %bucle_arc_release.exit342, label %do_release.i326

do_release.i326:                                  ; preds = %dispose.release10
  %hdr.i327 = getelementptr i8, ptr %279, i64 -16
  %rc.i328 = load i64, ptr %hdr.i327, align 4
  %rc1.i329 = add i64 %rc.i328, -1
  store i64 %rc1.i329, ptr %hdr.i327, align 4
  %281 = icmp eq i64 %rc1.i329, 0
  br i1 %281, label %do_free.i330, label %bucle_arc_release.exit342

do_free.i330:                                     ; preds = %do_release.i326
  %tidp.i331 = getelementptr i8, ptr %279, i64 -8
  %tid.i332 = load i32, ptr %tidp.i331, align 4
  %282 = add i32 %tid.i332, -1
  %283 = icmp ult i32 %282, 63
  br i1 %283, label %lookup_desc.i334, label %skip_dtor.i333

lookup_desc.i334:                                 ; preds = %do_free.i330
  %idx.i335 = zext nneg i32 %tid.i332 to i64
  %slot.i336 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i335
  %desc.i337 = load ptr, ptr %slot.i336, align 8
  %284 = icmp eq ptr %desc.i337, null
  br i1 %284, label %skip_dtor.i333, label %read_dtor.i338

read_dtor.i338:                                   ; preds = %lookup_desc.i334
  %dtorp.i339 = getelementptr inbounds nuw i8, ptr %desc.i337, i64 16
  %dtor.i340 = load ptr, ptr %dtorp.i339, align 8
  %285 = icmp eq ptr %dtor.i340, null
  br i1 %285, label %skip_dtor.i333, label %call_dtor.i341

call_dtor.i341:                                   ; preds = %read_dtor.i338
  tail call void %dtor.i340(ptr nonnull %279)
  br label %skip_dtor.i333

skip_dtor.i333:                                   ; preds = %call_dtor.i341, %read_dtor.i338, %lookup_desc.i334, %do_free.i330
  tail call void @free(ptr %hdr.i327)
  br label %bucle_arc_release.exit342

bucle_arc_release.exit342:                        ; preds = %dispose.release10, %do_release.i326, %skip_dtor.i333
  %286 = getelementptr inbounds nuw i8, ptr %277, i64 8
  %287 = load ptr, ptr %286, align 8
  %288 = icmp eq ptr %287, null
  br i1 %288, label %bucle_arc_release.exit359, label %do_release.i343

do_release.i343:                                  ; preds = %bucle_arc_release.exit342
  %hdr.i344 = getelementptr i8, ptr %287, i64 -16
  %rc.i345 = load i64, ptr %hdr.i344, align 4
  %rc1.i346 = add i64 %rc.i345, -1
  store i64 %rc1.i346, ptr %hdr.i344, align 4
  %289 = icmp eq i64 %rc1.i346, 0
  br i1 %289, label %do_free.i347, label %bucle_arc_release.exit359

do_free.i347:                                     ; preds = %do_release.i343
  %tidp.i348 = getelementptr i8, ptr %287, i64 -8
  %tid.i349 = load i32, ptr %tidp.i348, align 4
  %290 = add i32 %tid.i349, -1
  %291 = icmp ult i32 %290, 63
  br i1 %291, label %lookup_desc.i351, label %skip_dtor.i350

lookup_desc.i351:                                 ; preds = %do_free.i347
  %idx.i352 = zext nneg i32 %tid.i349 to i64
  %slot.i353 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i352
  %desc.i354 = load ptr, ptr %slot.i353, align 8
  %292 = icmp eq ptr %desc.i354, null
  br i1 %292, label %skip_dtor.i350, label %read_dtor.i355

read_dtor.i355:                                   ; preds = %lookup_desc.i351
  %dtorp.i356 = getelementptr inbounds nuw i8, ptr %desc.i354, i64 16
  %dtor.i357 = load ptr, ptr %dtorp.i356, align 8
  %293 = icmp eq ptr %dtor.i357, null
  br i1 %293, label %skip_dtor.i350, label %call_dtor.i358

call_dtor.i358:                                   ; preds = %read_dtor.i355
  tail call void %dtor.i357(ptr nonnull %287)
  br label %skip_dtor.i350

skip_dtor.i350:                                   ; preds = %call_dtor.i358, %read_dtor.i355, %lookup_desc.i351, %do_free.i347
  tail call void @free(ptr %hdr.i344)
  br label %bucle_arc_release.exit359

bucle_arc_release.exit359:                        ; preds = %bucle_arc_release.exit342, %do_release.i343, %skip_dtor.i350
  %294 = getelementptr inbounds nuw i8, ptr %277, i64 16
  %295 = load ptr, ptr %294, align 8
  %296 = icmp eq ptr %295, null
  br i1 %296, label %bucle_arc_release.exit376, label %do_release.i360

do_release.i360:                                  ; preds = %bucle_arc_release.exit359
  %hdr.i361 = getelementptr i8, ptr %295, i64 -16
  %rc.i362 = load i64, ptr %hdr.i361, align 4
  %rc1.i363 = add i64 %rc.i362, -1
  store i64 %rc1.i363, ptr %hdr.i361, align 4
  %297 = icmp eq i64 %rc1.i363, 0
  br i1 %297, label %do_free.i364, label %bucle_arc_release.exit376

do_free.i364:                                     ; preds = %do_release.i360
  %tidp.i365 = getelementptr i8, ptr %295, i64 -8
  %tid.i366 = load i32, ptr %tidp.i365, align 4
  %298 = add i32 %tid.i366, -1
  %299 = icmp ult i32 %298, 63
  br i1 %299, label %lookup_desc.i368, label %skip_dtor.i367

lookup_desc.i368:                                 ; preds = %do_free.i364
  %idx.i369 = zext nneg i32 %tid.i366 to i64
  %slot.i370 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i369
  %desc.i371 = load ptr, ptr %slot.i370, align 8
  %300 = icmp eq ptr %desc.i371, null
  br i1 %300, label %skip_dtor.i367, label %read_dtor.i372

read_dtor.i372:                                   ; preds = %lookup_desc.i368
  %dtorp.i373 = getelementptr inbounds nuw i8, ptr %desc.i371, i64 16
  %dtor.i374 = load ptr, ptr %dtorp.i373, align 8
  %301 = icmp eq ptr %dtor.i374, null
  br i1 %301, label %skip_dtor.i367, label %call_dtor.i375

call_dtor.i375:                                   ; preds = %read_dtor.i372
  tail call void %dtor.i374(ptr nonnull %295)
  br label %skip_dtor.i367

skip_dtor.i367:                                   ; preds = %call_dtor.i375, %read_dtor.i372, %lookup_desc.i368, %do_free.i364
  tail call void @free(ptr %hdr.i361)
  br label %bucle_arc_release.exit376

bucle_arc_release.exit376:                        ; preds = %bucle_arc_release.exit359, %do_release.i360, %skip_dtor.i367
  %302 = getelementptr inbounds nuw i8, ptr %277, i64 24
  %303 = load ptr, ptr %302, align 8
  %304 = icmp eq ptr %303, null
  br i1 %304, label %dispose.done11, label %do_release.i377

do_release.i377:                                  ; preds = %bucle_arc_release.exit376
  %hdr.i378 = getelementptr i8, ptr %303, i64 -16
  %rc.i379 = load i64, ptr %hdr.i378, align 4
  %rc1.i380 = add i64 %rc.i379, -1
  store i64 %rc1.i380, ptr %hdr.i378, align 4
  %305 = icmp eq i64 %rc1.i380, 0
  br i1 %305, label %do_free.i381, label %dispose.done11

do_free.i381:                                     ; preds = %do_release.i377
  %tidp.i382 = getelementptr i8, ptr %303, i64 -8
  %tid.i383 = load i32, ptr %tidp.i382, align 4
  %306 = add i32 %tid.i383, -1
  %307 = icmp ult i32 %306, 63
  br i1 %307, label %lookup_desc.i385, label %skip_dtor.i384

lookup_desc.i385:                                 ; preds = %do_free.i381
  %idx.i386 = zext nneg i32 %tid.i383 to i64
  %slot.i387 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i386
  %desc.i388 = load ptr, ptr %slot.i387, align 8
  %308 = icmp eq ptr %desc.i388, null
  br i1 %308, label %skip_dtor.i384, label %read_dtor.i389

read_dtor.i389:                                   ; preds = %lookup_desc.i385
  %dtorp.i390 = getelementptr inbounds nuw i8, ptr %desc.i388, i64 16
  %dtor.i391 = load ptr, ptr %dtorp.i390, align 8
  %309 = icmp eq ptr %dtor.i391, null
  br i1 %309, label %skip_dtor.i384, label %call_dtor.i392

call_dtor.i392:                                   ; preds = %read_dtor.i389
  tail call void %dtor.i391(ptr nonnull %303)
  br label %skip_dtor.i384

skip_dtor.i384:                                   ; preds = %call_dtor.i392, %read_dtor.i389, %lookup_desc.i385, %do_free.i381
  tail call void @free(ptr %hdr.i378)
  br label %dispose.done11

dispose.done11:                                   ; preds = %skip_dtor.i384, %do_release.i377, %bucle_arc_release.exit376, %bucle_arc_release.exit325
  tail call void @free(ptr %277)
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

; Function Attrs: mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite)
declare void @free(ptr allocptr noundef captures(none)) local_unnamed_addr #4

; Function Attrs: mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define internal void @pascal_string_arc_destructor(ptr noundef readonly captures(none) %0) #5 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !16
  tail call void @free(ptr noundef %3)
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @pascal_strings_init() local_unnamed_addr #6 {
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
define dso_local range(i32 0, 64) i32 @bucle_arc_register_type(ptr noundef %0) local_unnamed_addr #6 {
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
define internal fastcc nonnull ptr @pascal_string_alloc(i64 noundef %0) unnamed_addr #6 {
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #16
  unreachable

18:                                               ; preds = %bucle_arc_alloc.exit
  store i64 0, ptr %payload.i, align 8, !tbaa !22
  %19 = getelementptr i8, ptr %hdr.i, i64 24
  store i64 %0, ptr %19, align 8, !tbaa !23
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
  store ptr %25, ptr %29, align 8, !tbaa !16
  store i8 0, ptr %25, align 1, !tbaa !21
  ret ptr %payload.i
}

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias noundef ptr @bucle_arc_alloc(i32 noundef %0) local_unnamed_addr #7 {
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
declare i64 @llvm.umax.i64(i64, i64) #8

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
  %8 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.20, ptr noundef %7) #16
  ret void
}

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #11

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #12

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
define internal fastcc void @array_index_error(i64 noundef %0, i64 noundef %1, i64 noundef %2) unnamed_addr #13 {
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.20, ptr noundef nonnull @.str.5) #16
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %0) #16
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.20, ptr noundef nonnull @.str.6) #16
  %7 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %1) #16
  %8 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.20, ptr noundef nonnull @.str.7) #16
  %9 = add i64 %2, %1
  %10 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %9) #16
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #18
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #13 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.20, ptr noundef nonnull @.str.15) #16
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.20, ptr noundef %0) #16
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.26)
  tail call void @exit(i32 noundef 1) #18
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #13 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.20, ptr noundef nonnull @.str.2.17) #16
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.20, ptr noundef %0) #16
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.20, ptr noundef nonnull @.str.3.18) #16
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %1) #16
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.27)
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
attributes #4 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" }
attributes #5 = { mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #6 = { nofree nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #7 = { mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem0: none, target_mem1: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #8 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #9 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #10 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #11 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #12 = { nofree noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #13 = { cold nofree noreturn nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #14 = { nofree nounwind }
attributes #15 = { nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" }
attributes #16 = { nounwind }
attributes #17 = { allocsize(0) }
attributes #18 = { cold noreturn nounwind }

!llvm.dbg.cu = !{!0, !2, !4}
!llvm.ident = !{!6}
!llvm.errno.tbaa = !{!7}
!llvm.module.flags = !{!11, !12, !13, !14, !15}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "languages/pascalli/runtime\\pascalli_string_rt.c", directory: ".")
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "src/compiler/backend/runtime/fragments\\bucle_arith_rt.c", directory: ".")
!4 = distinct !DICompileUnit(language: DW_LANG_C11, file: !5, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!5 = !DIFile(filename: "src/compiler/backend/runtime/fragments\\bucle_oom_rt.c", directory: ".")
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
