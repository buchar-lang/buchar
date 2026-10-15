; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@__bucle.src.5.fixed = global { i32, [17 x i8] } zeroinitializer
@__bucle.src.8.arcvalue = local_unnamed_addr global ptr null
@__bucle.src.5.blank = local_unnamed_addr global { i32, [5 x i8] } zeroinitializer
@.str.lit.41 = private unnamed_addr constant [6 x i8] c"hello\00", align 1
@.str.lit.59 = private unnamed_addr constant [6 x i8] c"world\00", align 1
@.str.lit.69 = private unnamed_addr constant [14 x i8] c"say hello now\00", align 1
@.str.lit.77 = private unnamed_addr constant [4 x i8] c"ell\00", align 1
@kPascalStringTypeId = internal unnamed_addr global i32 0, align 4
@kPascalStringDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str, i64 24, ptr @pascal_string_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str = private unnamed_addr constant [7 x i8] c"string\00", align 1
@kPascalEmptyStringData = internal global [1 x i8] zeroinitializer, align 1
@.str.11 = private unnamed_addr constant [14 x i8] c"string.concat\00", align 1
@.str.3 = private unnamed_addr constant [55 x i8] c"runtime error: fixed-string capacity exceeded (length=\00", align 1
@.str.4 = private unnamed_addr constant [12 x i8] c", capacity=\00", align 1
@.str.26 = private unnamed_addr constant [34 x i8] c"runtime error: out of memory in '\00", align 1
@.str.2.28 = private unnamed_addr constant [17 x i8] c"runtime error: '\00", align 1
@.str.3.29 = private unnamed_addr constant [15 x i8] c"' cannot hold \00", align 1
@.fmt.i64 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@.fmt.bool = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@.str.true = private unnamed_addr constant [5 x i8] c"true\00", align 1
@.str.false = private unnamed_addr constant [6 x i8] c"false\00", align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat
@.bucle_arc_site = private unnamed_addr constant [18 x i8] c"ARC type registry\00", align 1
@str = private unnamed_addr constant [2 x i8] c")\00", align 1
@str.37 = private unnamed_addr constant [2 x i8] c"'\00", align 1
@str.38 = private unnamed_addr constant [10 x i8] c" elements\00", align 1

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
  %6 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 5)
  %7 = getelementptr inbounds nuw i8, ptr %6, i64 16
  %8 = load ptr, ptr %7, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(5) %8, ptr noundef nonnull align 1 dereferenceable(5) @.str.lit.41, i64 5, i1 false)
  %9 = load ptr, ptr %7, align 8, !tbaa !16
  %10 = getelementptr inbounds nuw i8, ptr %9, i64 5
  store i8 0, ptr %10, align 1, !tbaa !21
  store i64 5, ptr %6, align 8, !tbaa !22
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(6) getelementptr inbounds nuw (i8, ptr @__bucle.src.5.fixed, i64 4), ptr noundef nonnull align 1 dereferenceable(6) @.str.lit.41, i64 6, i1 false)
  store i32 5, ptr @__bucle.src.5.fixed, align 16, !tbaa !7
  %hdr.i = getelementptr i8, ptr %6, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 8
  %rc1.i = add i64 %rc.i, -1
  store i64 %rc1.i, ptr %hdr.i, align 8
  %11 = icmp eq i64 %rc1.i, 0
  br i1 %11, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %pascal_strings_init.exit
  %tidp.i = getelementptr i8, ptr %6, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %12 = add i32 %tid.i, -1
  %13 = icmp ult i32 %12, 63
  br i1 %13, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %14 = icmp eq ptr %desc.i, null
  br i1 %14, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %15 = icmp eq ptr %dtor.i, null
  br i1 %15, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %6)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @free(ptr %hdr.i)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %pascal_strings_init.exit, %skip_dtor.i
  %16 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 5)
  %17 = getelementptr inbounds nuw i8, ptr %16, i64 16
  %18 = load ptr, ptr %17, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(5) %18, ptr noundef nonnull align 1 dereferenceable(5) @.str.lit.41, i64 5, i1 false)
  %19 = load ptr, ptr %17, align 8, !tbaa !16
  %20 = getelementptr inbounds nuw i8, ptr %19, i64 5
  store i8 0, ptr %20, align 1, !tbaa !21
  store i64 5, ptr %16, align 8, !tbaa !22
  %hdr.i1 = getelementptr i8, ptr %16, i64 -16
  %rc.i2 = load i64, ptr %hdr.i1, align 8
  %21 = add i64 %rc.i2, 1
  store i64 %21, ptr %hdr.i1, align 8
  %22 = load ptr, ptr @__bucle.src.8.arcvalue, align 8
  %23 = icmp eq ptr %22, null
  br i1 %23, label %bucle_arc_release.exit18, label %do_release.i

do_release.i:                                     ; preds = %bucle_arc_release.exit
  %hdr.i3 = getelementptr i8, ptr %22, i64 -16
  %rc.i4 = load i64, ptr %hdr.i3, align 4
  %rc1.i5 = add i64 %rc.i4, -1
  store i64 %rc1.i5, ptr %hdr.i3, align 4
  %24 = icmp eq i64 %rc1.i5, 0
  br i1 %24, label %do_free.i6, label %bucle_arc_release.exit18

do_free.i6:                                       ; preds = %do_release.i
  %tidp.i7 = getelementptr i8, ptr %22, i64 -8
  %tid.i8 = load i32, ptr %tidp.i7, align 4
  %25 = add i32 %tid.i8, -1
  %26 = icmp ult i32 %25, 63
  br i1 %26, label %lookup_desc.i10, label %skip_dtor.i9

lookup_desc.i10:                                  ; preds = %do_free.i6
  %idx.i11 = zext nneg i32 %tid.i8 to i64
  %slot.i12 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i11
  %desc.i13 = load ptr, ptr %slot.i12, align 8
  %27 = icmp eq ptr %desc.i13, null
  br i1 %27, label %skip_dtor.i9, label %read_dtor.i14

read_dtor.i14:                                    ; preds = %lookup_desc.i10
  %dtorp.i15 = getelementptr inbounds nuw i8, ptr %desc.i13, i64 16
  %dtor.i16 = load ptr, ptr %dtorp.i15, align 8
  %28 = icmp eq ptr %dtor.i16, null
  br i1 %28, label %skip_dtor.i9, label %call_dtor.i17

call_dtor.i17:                                    ; preds = %read_dtor.i14
  tail call void %dtor.i16(ptr nonnull %22)
  br label %skip_dtor.i9

skip_dtor.i9:                                     ; preds = %call_dtor.i17, %read_dtor.i14, %lookup_desc.i10, %do_free.i6
  tail call void @free(ptr %hdr.i3)
  br label %bucle_arc_release.exit18

bucle_arc_release.exit18:                         ; preds = %bucle_arc_release.exit, %do_release.i, %skip_dtor.i9
  store ptr %16, ptr @__bucle.src.8.arcvalue, align 8
  %rc.i21 = load i64, ptr %hdr.i1, align 4
  %rc1.i22 = add i64 %rc.i21, -1
  store i64 %rc1.i22, ptr %hdr.i1, align 4
  %29 = icmp eq i64 %rc1.i22, 0
  br i1 %29, label %do_free.i23, label %bucle_arc_release.exit35

do_free.i23:                                      ; preds = %bucle_arc_release.exit18
  %tidp.i24 = getelementptr i8, ptr %16, i64 -8
  %tid.i25 = load i32, ptr %tidp.i24, align 4
  %30 = add i32 %tid.i25, -1
  %31 = icmp ult i32 %30, 63
  br i1 %31, label %lookup_desc.i27, label %skip_dtor.i26

lookup_desc.i27:                                  ; preds = %do_free.i23
  %idx.i28 = zext nneg i32 %tid.i25 to i64
  %slot.i29 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i28
  %desc.i30 = load ptr, ptr %slot.i29, align 8
  %32 = icmp eq ptr %desc.i30, null
  br i1 %32, label %skip_dtor.i26, label %read_dtor.i31

read_dtor.i31:                                    ; preds = %lookup_desc.i27
  %dtorp.i32 = getelementptr inbounds nuw i8, ptr %desc.i30, i64 16
  %dtor.i33 = load ptr, ptr %dtorp.i32, align 8
  %33 = icmp eq ptr %dtor.i33, null
  br i1 %33, label %skip_dtor.i26, label %call_dtor.i34

call_dtor.i34:                                    ; preds = %read_dtor.i31
  tail call void %dtor.i33(ptr nonnull %16)
  br label %skip_dtor.i26

skip_dtor.i26:                                    ; preds = %call_dtor.i34, %read_dtor.i31, %lookup_desc.i27, %do_free.i23
  tail call void @free(ptr %hdr.i1)
  br label %bucle_arc_release.exit35

bucle_arc_release.exit35:                         ; preds = %bucle_arc_release.exit18, %skip_dtor.i26
  %34 = load ptr, ptr @__bucle.src.8.arcvalue, align 8
  %35 = load i32, ptr @__bucle.src.5.fixed, align 16, !tbaa !7
  %36 = zext i32 %35 to i64
  %37 = icmp eq ptr %34, null
  br i1 %37, label %bucle_string_arc_length.exit, label %38

38:                                               ; preds = %bucle_arc_release.exit35
  %39 = getelementptr inbounds nuw i8, ptr %34, i64 16
  %40 = load ptr, ptr %39, align 8, !tbaa !16
  %41 = load i64, ptr %34, align 8, !tbaa !22
  br label %bucle_string_arc_length.exit

bucle_string_arc_length.exit:                     ; preds = %bucle_arc_release.exit35, %38
  %42 = phi ptr [ %40, %38 ], [ @kPascalEmptyStringData, %bucle_arc_release.exit35 ]
  %43 = phi i64 [ %41, %38 ], [ 0, %bucle_arc_release.exit35 ]
  %44 = icmp eq i64 %43, %36
  br i1 %44, label %bucle_string_view_equal.exit, label %bucle_string_view_equal.exit.thread

bucle_string_view_equal.exit:                     ; preds = %bucle_string_arc_length.exit
  %45 = tail call i32 @memcmp(ptr noundef nonnull readonly getelementptr inbounds nuw (i8, ptr @__bucle.src.5.fixed, i64 4), ptr noundef readonly %42, i64 noundef %36)
  %.fr = freeze i32 %45
  %46 = icmp eq i32 %.fr, 0
  %spec.select = select i1 %46, ptr @.str.true, ptr @.str.false
  br label %bucle_string_view_equal.exit.thread

bucle_string_view_equal.exit.thread:              ; preds = %bucle_string_view_equal.exit, %bucle_string_arc_length.exit
  %47 = phi ptr [ @.str.false, %bucle_string_arc_length.exit ], [ %spec.select, %bucle_string_view_equal.exit ]
  %48 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.bool, ptr nonnull %47)
  %putchar.i = tail call i32 @putchar(i32 10)
  %49 = load ptr, ptr @__bucle.src.8.arcvalue, align 8
  %50 = icmp eq ptr %49, null
  br i1 %50, label %bucle_string_arc_length.exit37, label %51

51:                                               ; preds = %bucle_string_view_equal.exit.thread
  %52 = getelementptr inbounds nuw i8, ptr %49, i64 16
  %53 = load ptr, ptr %52, align 8, !tbaa !16
  %54 = load i64, ptr %49, align 8, !tbaa !22
  br label %bucle_string_arc_length.exit37

bucle_string_arc_length.exit37:                   ; preds = %bucle_string_view_equal.exit.thread, %51
  %55 = phi ptr [ %53, %51 ], [ @kPascalEmptyStringData, %bucle_string_view_equal.exit.thread ]
  %56 = phi i64 [ %54, %51 ], [ 0, %bucle_string_view_equal.exit.thread ]
  %57 = load i32, ptr @__bucle.src.5.fixed, align 16, !tbaa !7
  %58 = zext i32 %57 to i64
  %59 = icmp eq i64 %56, %58
  br i1 %59, label %bucle_string_view_equal.exit38, label %bucle_string_view_equal.exit38.thread

bucle_string_view_equal.exit38:                   ; preds = %bucle_string_arc_length.exit37
  %60 = tail call i32 @memcmp(ptr noundef readonly %55, ptr noundef nonnull readonly getelementptr inbounds nuw (i8, ptr @__bucle.src.5.fixed, i64 4), i64 noundef %56)
  %.fr256 = freeze i32 %60
  %61 = icmp eq i32 %.fr256, 0
  %spec.select252 = select i1 %61, ptr @.str.true, ptr @.str.false
  br label %bucle_string_view_equal.exit38.thread

bucle_string_view_equal.exit38.thread:            ; preds = %bucle_string_view_equal.exit38, %bucle_string_arc_length.exit37
  %62 = phi ptr [ @.str.false, %bucle_string_arc_length.exit37 ], [ %spec.select252, %bucle_string_view_equal.exit38 ]
  %63 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.bool, ptr nonnull %62)
  %putchar.i39 = tail call i32 @putchar(i32 10)
  %64 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 5)
  %65 = getelementptr inbounds nuw i8, ptr %64, i64 16
  %66 = load ptr, ptr %65, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(5) %66, ptr noundef nonnull align 1 dereferenceable(5) @.str.lit.41, i64 5, i1 false)
  %67 = load ptr, ptr %65, align 8, !tbaa !16
  %68 = getelementptr inbounds nuw i8, ptr %67, i64 5
  store i8 0, ptr %68, align 1, !tbaa !21
  store i64 5, ptr %64, align 8, !tbaa !22
  %69 = load i32, ptr @__bucle.src.5.fixed, align 16, !tbaa !7
  %70 = icmp eq i32 %69, 5
  br i1 %70, label %bucle_string_view_equal.exit40, label %bucle_string_view_equal.exit40.thread

bucle_string_view_equal.exit40:                   ; preds = %bucle_string_view_equal.exit38.thread
  %71 = load ptr, ptr %65, align 8, !tbaa !16
  %72 = tail call i32 @memcmp(ptr noundef nonnull readonly dereferenceable(5) getelementptr inbounds nuw (i8, ptr @__bucle.src.5.fixed, i64 4), ptr noundef nonnull readonly dereferenceable(5) %71, i64 noundef 5)
  %.fr257 = freeze i32 %72
  %73 = icmp eq i32 %.fr257, 0
  %spec.select253 = select i1 %73, ptr @.str.true, ptr @.str.false
  br label %bucle_string_view_equal.exit40.thread

bucle_string_view_equal.exit40.thread:            ; preds = %bucle_string_view_equal.exit40, %bucle_string_view_equal.exit38.thread
  %74 = phi ptr [ @.str.false, %bucle_string_view_equal.exit38.thread ], [ %spec.select253, %bucle_string_view_equal.exit40 ]
  %75 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.bool, ptr nonnull %74)
  %putchar.i41 = tail call i32 @putchar(i32 10)
  %hdr.i43 = getelementptr i8, ptr %64, i64 -16
  %rc.i44 = load i64, ptr %hdr.i43, align 4
  %rc1.i45 = add i64 %rc.i44, -1
  store i64 %rc1.i45, ptr %hdr.i43, align 4
  %76 = icmp eq i64 %rc1.i45, 0
  br i1 %76, label %do_free.i46, label %bucle_arc_release.exit58

do_free.i46:                                      ; preds = %bucle_string_view_equal.exit40.thread
  %tidp.i47 = getelementptr i8, ptr %64, i64 -8
  %tid.i48 = load i32, ptr %tidp.i47, align 4
  %77 = add i32 %tid.i48, -1
  %78 = icmp ult i32 %77, 63
  br i1 %78, label %lookup_desc.i50, label %skip_dtor.i49

lookup_desc.i50:                                  ; preds = %do_free.i46
  %idx.i51 = zext nneg i32 %tid.i48 to i64
  %slot.i52 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i51
  %desc.i53 = load ptr, ptr %slot.i52, align 8
  %79 = icmp eq ptr %desc.i53, null
  br i1 %79, label %skip_dtor.i49, label %read_dtor.i54

read_dtor.i54:                                    ; preds = %lookup_desc.i50
  %dtorp.i55 = getelementptr inbounds nuw i8, ptr %desc.i53, i64 16
  %dtor.i56 = load ptr, ptr %dtorp.i55, align 8
  %80 = icmp eq ptr %dtor.i56, null
  br i1 %80, label %skip_dtor.i49, label %call_dtor.i57

call_dtor.i57:                                    ; preds = %read_dtor.i54
  tail call void %dtor.i56(ptr nonnull %64)
  br label %skip_dtor.i49

skip_dtor.i49:                                    ; preds = %call_dtor.i57, %read_dtor.i54, %lookup_desc.i50, %do_free.i46
  tail call void @free(ptr %hdr.i43)
  br label %bucle_arc_release.exit58

bucle_arc_release.exit58:                         ; preds = %bucle_string_view_equal.exit40.thread, %skip_dtor.i49
  %81 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 5)
  %82 = getelementptr inbounds nuw i8, ptr %81, i64 16
  %83 = load ptr, ptr %82, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(5) %83, ptr noundef nonnull align 1 dereferenceable(5) @.str.lit.41, i64 5, i1 false)
  %84 = load ptr, ptr %82, align 8, !tbaa !16
  %85 = getelementptr inbounds nuw i8, ptr %84, i64 5
  store i8 0, ptr %85, align 1, !tbaa !21
  store i64 5, ptr %81, align 8, !tbaa !22
  %86 = load i32, ptr @__bucle.src.5.fixed, align 16, !tbaa !7
  %87 = icmp eq i32 %86, 5
  br i1 %87, label %bucle_string_view_equal.exit59, label %bucle_string_view_equal.exit59.thread

bucle_string_view_equal.exit59:                   ; preds = %bucle_arc_release.exit58
  %88 = load ptr, ptr %82, align 8, !tbaa !16
  %89 = tail call i32 @memcmp(ptr noundef nonnull readonly dereferenceable(5) %88, ptr noundef nonnull readonly dereferenceable(5) getelementptr inbounds nuw (i8, ptr @__bucle.src.5.fixed, i64 4), i64 noundef 5)
  %.fr258 = freeze i32 %89
  %90 = icmp eq i32 %.fr258, 0
  %spec.select254 = select i1 %90, ptr @.str.true, ptr @.str.false
  br label %bucle_string_view_equal.exit59.thread

bucle_string_view_equal.exit59.thread:            ; preds = %bucle_string_view_equal.exit59, %bucle_arc_release.exit58
  %91 = phi ptr [ @.str.false, %bucle_arc_release.exit58 ], [ %spec.select254, %bucle_string_view_equal.exit59 ]
  %92 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.bool, ptr nonnull %91)
  %putchar.i60 = tail call i32 @putchar(i32 10)
  %hdr.i62 = getelementptr i8, ptr %81, i64 -16
  %rc.i63 = load i64, ptr %hdr.i62, align 4
  %rc1.i64 = add i64 %rc.i63, -1
  store i64 %rc1.i64, ptr %hdr.i62, align 4
  %93 = icmp eq i64 %rc1.i64, 0
  br i1 %93, label %do_free.i65, label %bucle_arc_release.exit77

do_free.i65:                                      ; preds = %bucle_string_view_equal.exit59.thread
  %tidp.i66 = getelementptr i8, ptr %81, i64 -8
  %tid.i67 = load i32, ptr %tidp.i66, align 4
  %94 = add i32 %tid.i67, -1
  %95 = icmp ult i32 %94, 63
  br i1 %95, label %lookup_desc.i69, label %skip_dtor.i68

lookup_desc.i69:                                  ; preds = %do_free.i65
  %idx.i70 = zext nneg i32 %tid.i67 to i64
  %slot.i71 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i70
  %desc.i72 = load ptr, ptr %slot.i71, align 8
  %96 = icmp eq ptr %desc.i72, null
  br i1 %96, label %skip_dtor.i68, label %read_dtor.i73

read_dtor.i73:                                    ; preds = %lookup_desc.i69
  %dtorp.i74 = getelementptr inbounds nuw i8, ptr %desc.i72, i64 16
  %dtor.i75 = load ptr, ptr %dtorp.i74, align 8
  %97 = icmp eq ptr %dtor.i75, null
  br i1 %97, label %skip_dtor.i68, label %call_dtor.i76

call_dtor.i76:                                    ; preds = %read_dtor.i73
  tail call void %dtor.i75(ptr nonnull %81)
  br label %skip_dtor.i68

skip_dtor.i68:                                    ; preds = %call_dtor.i76, %read_dtor.i73, %lookup_desc.i69, %do_free.i65
  tail call void @free(ptr %hdr.i62)
  br label %bucle_arc_release.exit77

bucle_arc_release.exit77:                         ; preds = %bucle_string_view_equal.exit59.thread, %skip_dtor.i68
  %98 = load ptr, ptr @__bucle.src.8.arcvalue, align 8
  %99 = load i32, ptr @__bucle.src.5.fixed, align 16, !tbaa !7
  %100 = zext i32 %99 to i64
  %101 = icmp eq ptr %98, null
  br i1 %101, label %bucle_string_arc_length.exit79, label %102

102:                                              ; preds = %bucle_arc_release.exit77
  %103 = getelementptr inbounds nuw i8, ptr %98, i64 16
  %104 = load ptr, ptr %103, align 8, !tbaa !16
  %105 = load i64, ptr %98, align 8, !tbaa !22
  br label %bucle_string_arc_length.exit79

bucle_string_arc_length.exit79:                   ; preds = %bucle_arc_release.exit77, %102
  %106 = phi ptr [ %104, %102 ], [ @kPascalEmptyStringData, %bucle_arc_release.exit77 ]
  %107 = phi i64 [ %105, %102 ], [ 0, %bucle_arc_release.exit77 ]
  %108 = icmp eq i64 %107, %100
  br i1 %108, label %bucle_string_view_equal.exit80, label %bucle_string_view_equal.exit80.thread

bucle_string_view_equal.exit80:                   ; preds = %bucle_string_arc_length.exit79
  %109 = tail call i32 @memcmp(ptr noundef nonnull readonly getelementptr inbounds nuw (i8, ptr @__bucle.src.5.fixed, i64 4), ptr noundef readonly %106, i64 noundef %100)
  %.fr259 = freeze i32 %109
  %.not = icmp eq i32 %.fr259, 0
  br i1 %.not, label %110, label %bucle_string_view_equal.exit80.thread

bucle_string_view_equal.exit80.thread:            ; preds = %bucle_string_arc_length.exit79, %bucle_string_view_equal.exit80
  br label %110

110:                                              ; preds = %bucle_string_view_equal.exit80, %bucle_string_view_equal.exit80.thread
  %111 = phi ptr [ @.str.true, %bucle_string_view_equal.exit80.thread ], [ @.str.false, %bucle_string_view_equal.exit80 ]
  %112 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.bool, ptr nonnull %111)
  %putchar.i81 = tail call i32 @putchar(i32 10)
  %113 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 5)
  %114 = getelementptr inbounds nuw i8, ptr %113, i64 16
  %115 = load ptr, ptr %114, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(5) %115, ptr noundef nonnull align 1 dereferenceable(5) @.str.lit.59, i64 5, i1 false)
  %116 = load ptr, ptr %114, align 8, !tbaa !16
  %117 = getelementptr inbounds nuw i8, ptr %116, i64 5
  store i8 0, ptr %117, align 1, !tbaa !21
  store i64 5, ptr %113, align 8, !tbaa !22
  %118 = load i32, ptr @__bucle.src.5.fixed, align 16, !tbaa !7
  %119 = icmp eq i32 %118, 5
  br i1 %119, label %bucle_string_view_equal.exit82, label %bucle_string_view_equal.exit82.thread

bucle_string_view_equal.exit82:                   ; preds = %110
  %120 = load ptr, ptr %114, align 8, !tbaa !16
  %121 = tail call i32 @memcmp(ptr noundef nonnull readonly dereferenceable(5) getelementptr inbounds nuw (i8, ptr @__bucle.src.5.fixed, i64 4), ptr noundef nonnull readonly dereferenceable(5) %120, i64 noundef 5)
  %.fr260 = freeze i32 %121
  %.not261 = icmp eq i32 %.fr260, 0
  br i1 %.not261, label %122, label %bucle_string_view_equal.exit82.thread

bucle_string_view_equal.exit82.thread:            ; preds = %110, %bucle_string_view_equal.exit82
  br label %122

122:                                              ; preds = %bucle_string_view_equal.exit82, %bucle_string_view_equal.exit82.thread
  %123 = phi ptr [ @.str.true, %bucle_string_view_equal.exit82.thread ], [ @.str.false, %bucle_string_view_equal.exit82 ]
  %124 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.bool, ptr nonnull %123)
  %putchar.i83 = tail call i32 @putchar(i32 10)
  %hdr.i85 = getelementptr i8, ptr %113, i64 -16
  %rc.i86 = load i64, ptr %hdr.i85, align 4
  %rc1.i87 = add i64 %rc.i86, -1
  store i64 %rc1.i87, ptr %hdr.i85, align 4
  %125 = icmp eq i64 %rc1.i87, 0
  br i1 %125, label %do_free.i88, label %bucle_arc_release.exit100

do_free.i88:                                      ; preds = %122
  %tidp.i89 = getelementptr i8, ptr %113, i64 -8
  %tid.i90 = load i32, ptr %tidp.i89, align 4
  %126 = add i32 %tid.i90, -1
  %127 = icmp ult i32 %126, 63
  br i1 %127, label %lookup_desc.i92, label %skip_dtor.i91

lookup_desc.i92:                                  ; preds = %do_free.i88
  %idx.i93 = zext nneg i32 %tid.i90 to i64
  %slot.i94 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i93
  %desc.i95 = load ptr, ptr %slot.i94, align 8
  %128 = icmp eq ptr %desc.i95, null
  br i1 %128, label %skip_dtor.i91, label %read_dtor.i96

read_dtor.i96:                                    ; preds = %lookup_desc.i92
  %dtorp.i97 = getelementptr inbounds nuw i8, ptr %desc.i95, i64 16
  %dtor.i98 = load ptr, ptr %dtorp.i97, align 8
  %129 = icmp eq ptr %dtor.i98, null
  br i1 %129, label %skip_dtor.i91, label %call_dtor.i99

call_dtor.i99:                                    ; preds = %read_dtor.i96
  tail call void %dtor.i98(ptr nonnull %113)
  br label %skip_dtor.i91

skip_dtor.i91:                                    ; preds = %call_dtor.i99, %read_dtor.i96, %lookup_desc.i92, %do_free.i88
  tail call void @free(ptr %hdr.i85)
  br label %bucle_arc_release.exit100

bucle_arc_release.exit100:                        ; preds = %122, %skip_dtor.i91
  %130 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 13)
  %131 = getelementptr inbounds nuw i8, ptr %130, i64 16
  %132 = load ptr, ptr %131, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(13) %132, ptr noundef nonnull align 1 dereferenceable(13) @.str.lit.69, i64 13, i1 false)
  %133 = load ptr, ptr %131, align 8, !tbaa !16
  %134 = getelementptr inbounds nuw i8, ptr %133, i64 13
  store i8 0, ptr %134, align 1, !tbaa !21
  store i64 13, ptr %130, align 8, !tbaa !22
  %135 = load ptr, ptr %131, align 8, !tbaa !16
  %136 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %135, ptr noundef nonnull readonly dereferenceable(1) getelementptr inbounds nuw (i8, ptr @__bucle.src.5.fixed, i64 4)) #22
  %137 = icmp eq ptr %136, null
  %138 = ptrtoint ptr %136 to i64
  %139 = ptrtoint ptr %135 to i64
  %reass.sub = sub i64 %138, %139
  %140 = add i64 %reass.sub, 1
  %141 = select i1 %137, i64 0, i64 %140
  %142 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %141)
  %putchar.i101 = tail call i32 @putchar(i32 10)
  %hdr.i103 = getelementptr i8, ptr %130, i64 -16
  %rc.i104 = load i64, ptr %hdr.i103, align 8
  %rc1.i105 = add i64 %rc.i104, -1
  store i64 %rc1.i105, ptr %hdr.i103, align 8
  %143 = icmp eq i64 %rc1.i105, 0
  br i1 %143, label %do_free.i106, label %bucle_arc_release.exit118

do_free.i106:                                     ; preds = %bucle_arc_release.exit100
  %tidp.i107 = getelementptr i8, ptr %130, i64 -8
  %tid.i108 = load i32, ptr %tidp.i107, align 4
  %144 = add i32 %tid.i108, -1
  %145 = icmp ult i32 %144, 63
  br i1 %145, label %lookup_desc.i110, label %skip_dtor.i109

lookup_desc.i110:                                 ; preds = %do_free.i106
  %idx.i111 = zext nneg i32 %tid.i108 to i64
  %slot.i112 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i111
  %desc.i113 = load ptr, ptr %slot.i112, align 8
  %146 = icmp eq ptr %desc.i113, null
  br i1 %146, label %skip_dtor.i109, label %read_dtor.i114

read_dtor.i114:                                   ; preds = %lookup_desc.i110
  %dtorp.i115 = getelementptr inbounds nuw i8, ptr %desc.i113, i64 16
  %dtor.i116 = load ptr, ptr %dtorp.i115, align 8
  %147 = icmp eq ptr %dtor.i116, null
  br i1 %147, label %skip_dtor.i109, label %call_dtor.i117

call_dtor.i117:                                   ; preds = %read_dtor.i114
  tail call void %dtor.i116(ptr nonnull %130)
  br label %skip_dtor.i109

skip_dtor.i109:                                   ; preds = %call_dtor.i117, %read_dtor.i114, %lookup_desc.i110, %do_free.i106
  tail call void @free(ptr %hdr.i103)
  br label %bucle_arc_release.exit118

bucle_arc_release.exit118:                        ; preds = %bucle_arc_release.exit100, %skip_dtor.i109
  %148 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 3)
  %149 = getelementptr inbounds nuw i8, ptr %148, i64 16
  %150 = load ptr, ptr %149, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(3) %150, ptr noundef nonnull align 1 dereferenceable(3) @.str.lit.77, i64 3, i1 false)
  %151 = load ptr, ptr %149, align 8, !tbaa !16
  %152 = getelementptr inbounds nuw i8, ptr %151, i64 3
  store i8 0, ptr %152, align 1, !tbaa !21
  store i64 3, ptr %148, align 8, !tbaa !22
  %153 = load ptr, ptr %149, align 8, !tbaa !16
  %154 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) getelementptr inbounds nuw (i8, ptr @__bucle.src.5.fixed, i64 4), ptr noundef nonnull readonly dereferenceable(1) %153) #22
  %155 = icmp eq ptr %154, null
  %156 = ptrtoint ptr %154 to i64
  %157 = add i64 %156, add (i64 sub (i64 0, i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.fixed, i64 4) to i64)), i64 1)
  %158 = select i1 %155, i64 0, i64 %157
  %159 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %158)
  %putchar.i120 = tail call i32 @putchar(i32 10)
  %hdr.i122 = getelementptr i8, ptr %148, i64 -16
  %rc.i123 = load i64, ptr %hdr.i122, align 8
  %rc1.i124 = add i64 %rc.i123, -1
  store i64 %rc1.i124, ptr %hdr.i122, align 8
  %160 = icmp eq i64 %rc1.i124, 0
  br i1 %160, label %do_free.i125, label %bucle_arc_release.exit137

do_free.i125:                                     ; preds = %bucle_arc_release.exit118
  %tidp.i126 = getelementptr i8, ptr %148, i64 -8
  %tid.i127 = load i32, ptr %tidp.i126, align 4
  %161 = add i32 %tid.i127, -1
  %162 = icmp ult i32 %161, 63
  br i1 %162, label %lookup_desc.i129, label %skip_dtor.i128

lookup_desc.i129:                                 ; preds = %do_free.i125
  %idx.i130 = zext nneg i32 %tid.i127 to i64
  %slot.i131 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i130
  %desc.i132 = load ptr, ptr %slot.i131, align 8
  %163 = icmp eq ptr %desc.i132, null
  br i1 %163, label %skip_dtor.i128, label %read_dtor.i133

read_dtor.i133:                                   ; preds = %lookup_desc.i129
  %dtorp.i134 = getelementptr inbounds nuw i8, ptr %desc.i132, i64 16
  %dtor.i135 = load ptr, ptr %dtorp.i134, align 8
  %164 = icmp eq ptr %dtor.i135, null
  br i1 %164, label %skip_dtor.i128, label %call_dtor.i136

call_dtor.i136:                                   ; preds = %read_dtor.i133
  tail call void %dtor.i135(ptr nonnull %148)
  br label %skip_dtor.i128

skip_dtor.i128:                                   ; preds = %call_dtor.i136, %read_dtor.i133, %lookup_desc.i129, %do_free.i125
  tail call void @free(ptr %hdr.i122)
  br label %bucle_arc_release.exit137

bucle_arc_release.exit137:                        ; preds = %bucle_arc_release.exit118, %skip_dtor.i128
  %165 = load ptr, ptr @__bucle.src.8.arcvalue, align 8
  %166 = icmp eq ptr %165, null
  br i1 %166, label %bucle_string_arc_length.exit139, label %167

167:                                              ; preds = %bucle_arc_release.exit137
  %168 = getelementptr inbounds nuw i8, ptr %165, i64 16
  %169 = load ptr, ptr %168, align 8, !tbaa !16
  br label %bucle_string_arc_length.exit139

bucle_string_arc_length.exit139:                  ; preds = %bucle_arc_release.exit137, %167
  %170 = phi ptr [ %169, %167 ], [ @kPascalEmptyStringData, %bucle_arc_release.exit137 ]
  %171 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %170, ptr noundef nonnull readonly dereferenceable(1) getelementptr inbounds nuw (i8, ptr @__bucle.src.5.fixed, i64 4)) #22
  %172 = icmp eq ptr %171, null
  %173 = ptrtoint ptr %171 to i64
  %174 = ptrtoint ptr %170 to i64
  %reass.sub264 = sub i64 %173, %174
  %175 = add i64 %reass.sub264, 1
  %176 = select i1 %172, i64 0, i64 %175
  %177 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %176)
  %putchar.i141 = tail call i32 @putchar(i32 10)
  %178 = load ptr, ptr @__bucle.src.8.arcvalue, align 8
  %179 = load i32, ptr @__bucle.src.5.fixed, align 16, !tbaa !7
  %180 = zext i32 %179 to i64
  %181 = icmp eq ptr %178, null
  br i1 %181, label %bucle_string_arc_length.exit143, label %182

182:                                              ; preds = %bucle_string_arc_length.exit139
  %183 = getelementptr inbounds nuw i8, ptr %178, i64 16
  %184 = load ptr, ptr %183, align 8, !tbaa !16
  %185 = load i64, ptr %178, align 8, !tbaa !22
  br label %bucle_string_arc_length.exit143

bucle_string_arc_length.exit143:                  ; preds = %bucle_string_arc_length.exit139, %182
  %186 = phi ptr [ %184, %182 ], [ @kPascalEmptyStringData, %bucle_string_arc_length.exit139 ]
  %187 = phi i64 [ %185, %182 ], [ 0, %bucle_string_arc_length.exit139 ]
  %188 = add i64 %187, %180
  %189 = add i64 %188, 1
  %190 = icmp slt i64 %189, 0
  br i1 %190, label %191, label %192

191:                                              ; preds = %bucle_string_arc_length.exit143
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.11, i64 noundef %189) #22
  unreachable

192:                                              ; preds = %bucle_string_arc_length.exit143
  %193 = tail call i64 @llvm.umax.i64(i64 %189, i64 1)
  %194 = tail call ptr @malloc(i64 noundef %193) #23
  %195 = icmp eq ptr %194, null
  br i1 %195, label %196, label %bucle_string_view_concat.exit

196:                                              ; preds = %192
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.11) #22
  unreachable

bucle_string_view_concat.exit:                    ; preds = %192
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %194, ptr nonnull readonly align 4 getelementptr inbounds nuw (i8, ptr @__bucle.src.5.fixed, i64 4), i64 %180, i1 false)
  %197 = getelementptr inbounds nuw i8, ptr %194, i64 %180
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %197, ptr readonly align 1 %186, i64 %187, i1 false)
  %198 = getelementptr inbounds i8, ptr %194, i64 %188
  store i8 0, ptr %198, align 1, !tbaa !21
  %199 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %188)
  %200 = getelementptr inbounds nuw i8, ptr %199, i64 16
  %201 = load ptr, ptr %200, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %201, ptr nonnull readonly align 1 %194, i64 %188, i1 false)
  %202 = load ptr, ptr %200, align 8, !tbaa !16
  %203 = getelementptr inbounds i8, ptr %202, i64 %188
  store i8 0, ptr %203, align 1, !tbaa !21
  store i64 %188, ptr %199, align 8, !tbaa !22
  tail call void @free(ptr noundef nonnull %194)
  %204 = load ptr, ptr %200, align 8, !tbaa !16
  %205 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef %204) #22
  %putchar.i144 = tail call i32 @putchar(i32 10)
  %hdr.i146 = getelementptr i8, ptr %199, i64 -16
  %rc.i147 = load i64, ptr %hdr.i146, align 8
  %rc1.i148 = add i64 %rc.i147, -1
  store i64 %rc1.i148, ptr %hdr.i146, align 8
  %206 = icmp eq i64 %rc1.i148, 0
  br i1 %206, label %do_free.i149, label %bucle_arc_release.exit161

do_free.i149:                                     ; preds = %bucle_string_view_concat.exit
  %tidp.i150 = getelementptr i8, ptr %199, i64 -8
  %tid.i151 = load i32, ptr %tidp.i150, align 4
  %207 = add i32 %tid.i151, -1
  %208 = icmp ult i32 %207, 63
  br i1 %208, label %lookup_desc.i153, label %skip_dtor.i152

lookup_desc.i153:                                 ; preds = %do_free.i149
  %idx.i154 = zext nneg i32 %tid.i151 to i64
  %slot.i155 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i154
  %desc.i156 = load ptr, ptr %slot.i155, align 8
  %209 = icmp eq ptr %desc.i156, null
  br i1 %209, label %skip_dtor.i152, label %read_dtor.i157

read_dtor.i157:                                   ; preds = %lookup_desc.i153
  %dtorp.i158 = getelementptr inbounds nuw i8, ptr %desc.i156, i64 16
  %dtor.i159 = load ptr, ptr %dtorp.i158, align 8
  %210 = icmp eq ptr %dtor.i159, null
  br i1 %210, label %skip_dtor.i152, label %call_dtor.i160

call_dtor.i160:                                   ; preds = %read_dtor.i157
  tail call void %dtor.i159(ptr nonnull %199)
  br label %skip_dtor.i152

skip_dtor.i152:                                   ; preds = %call_dtor.i160, %read_dtor.i157, %lookup_desc.i153, %do_free.i149
  tail call void @free(ptr %hdr.i146)
  br label %bucle_arc_release.exit161

bucle_arc_release.exit161:                        ; preds = %bucle_string_view_concat.exit, %skip_dtor.i152
  %211 = load ptr, ptr @__bucle.src.8.arcvalue, align 8
  %212 = icmp eq ptr %211, null
  br i1 %212, label %bucle_string_arc_length.exit163, label %213

213:                                              ; preds = %bucle_arc_release.exit161
  %214 = getelementptr inbounds nuw i8, ptr %211, i64 16
  %215 = load ptr, ptr %214, align 8, !tbaa !16
  %216 = load i64, ptr %211, align 8, !tbaa !22
  br label %bucle_string_arc_length.exit163

bucle_string_arc_length.exit163:                  ; preds = %bucle_arc_release.exit161, %213
  %217 = phi ptr [ %215, %213 ], [ @kPascalEmptyStringData, %bucle_arc_release.exit161 ]
  %218 = phi i64 [ %216, %213 ], [ 0, %bucle_arc_release.exit161 ]
  %219 = load i32, ptr @__bucle.src.5.fixed, align 16, !tbaa !7
  %220 = zext i32 %219 to i64
  %221 = add i64 %218, %220
  %222 = add i64 %221, 1
  %223 = icmp slt i64 %222, 0
  br i1 %223, label %224, label %225

224:                                              ; preds = %bucle_string_arc_length.exit163
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.11, i64 noundef %222) #22
  unreachable

225:                                              ; preds = %bucle_string_arc_length.exit163
  %226 = tail call i64 @llvm.umax.i64(i64 %222, i64 1)
  %227 = tail call ptr @malloc(i64 noundef %226) #23
  %228 = icmp eq ptr %227, null
  br i1 %228, label %229, label %bucle_string_view_concat.exit164

229:                                              ; preds = %225
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.11) #22
  unreachable

bucle_string_view_concat.exit164:                 ; preds = %225
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %227, ptr readonly align 1 %217, i64 %218, i1 false)
  %230 = getelementptr inbounds i8, ptr %227, i64 %218
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %230, ptr nonnull readonly align 4 getelementptr inbounds nuw (i8, ptr @__bucle.src.5.fixed, i64 4), i64 %220, i1 false)
  %231 = getelementptr inbounds i8, ptr %227, i64 %221
  store i8 0, ptr %231, align 1, !tbaa !21
  %232 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %221)
  %233 = getelementptr inbounds nuw i8, ptr %232, i64 16
  %234 = load ptr, ptr %233, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %234, ptr nonnull readonly align 1 %227, i64 %221, i1 false)
  %235 = load ptr, ptr %233, align 8, !tbaa !16
  %236 = getelementptr inbounds i8, ptr %235, i64 %221
  store i8 0, ptr %236, align 1, !tbaa !21
  store i64 %221, ptr %232, align 8, !tbaa !22
  tail call void @free(ptr noundef nonnull %227)
  %237 = load ptr, ptr %233, align 8, !tbaa !16
  %238 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef %237) #22
  %putchar.i165 = tail call i32 @putchar(i32 10)
  %hdr.i167 = getelementptr i8, ptr %232, i64 -16
  %rc.i168 = load i64, ptr %hdr.i167, align 8
  %rc1.i169 = add i64 %rc.i168, -1
  store i64 %rc1.i169, ptr %hdr.i167, align 8
  %239 = icmp eq i64 %rc1.i169, 0
  br i1 %239, label %do_free.i170, label %bucle_arc_release.exit182

do_free.i170:                                     ; preds = %bucle_string_view_concat.exit164
  %tidp.i171 = getelementptr i8, ptr %232, i64 -8
  %tid.i172 = load i32, ptr %tidp.i171, align 4
  %240 = add i32 %tid.i172, -1
  %241 = icmp ult i32 %240, 63
  br i1 %241, label %lookup_desc.i174, label %skip_dtor.i173

lookup_desc.i174:                                 ; preds = %do_free.i170
  %idx.i175 = zext nneg i32 %tid.i172 to i64
  %slot.i176 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i175
  %desc.i177 = load ptr, ptr %slot.i176, align 8
  %242 = icmp eq ptr %desc.i177, null
  br i1 %242, label %skip_dtor.i173, label %read_dtor.i178

read_dtor.i178:                                   ; preds = %lookup_desc.i174
  %dtorp.i179 = getelementptr inbounds nuw i8, ptr %desc.i177, i64 16
  %dtor.i180 = load ptr, ptr %dtorp.i179, align 8
  %243 = icmp eq ptr %dtor.i180, null
  br i1 %243, label %skip_dtor.i173, label %call_dtor.i181

call_dtor.i181:                                   ; preds = %read_dtor.i178
  tail call void %dtor.i180(ptr nonnull %232)
  br label %skip_dtor.i173

skip_dtor.i173:                                   ; preds = %call_dtor.i181, %read_dtor.i178, %lookup_desc.i174, %do_free.i170
  tail call void @free(ptr %hdr.i167)
  br label %bucle_arc_release.exit182

bucle_arc_release.exit182:                        ; preds = %bucle_string_view_concat.exit164, %skip_dtor.i173
  %244 = load i32, ptr @__bucle.src.5.blank, align 8, !tbaa !7
  %245 = zext i32 %244 to i64
  %246 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %245)
  %putchar.i183 = tail call i32 @putchar(i32 10)
  %247 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 0)
  %248 = getelementptr inbounds nuw i8, ptr %247, i64 16
  %249 = load ptr, ptr %248, align 8, !tbaa !16
  store i8 0, ptr %249, align 1, !tbaa !21
  store i64 0, ptr %247, align 8, !tbaa !22
  %250 = load i32, ptr @__bucle.src.5.blank, align 8, !tbaa !7
  %251 = icmp eq i32 %250, 0
  %spec.select281 = select i1 %251, ptr @.str.true, ptr @.str.false
  %252 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.bool, ptr nonnull %spec.select281)
  %putchar.i185 = tail call i32 @putchar(i32 10)
  %hdr.i187 = getelementptr i8, ptr %247, i64 -16
  %rc.i188 = load i64, ptr %hdr.i187, align 8
  %rc1.i189 = add i64 %rc.i188, -1
  store i64 %rc1.i189, ptr %hdr.i187, align 8
  %253 = icmp eq i64 %rc1.i189, 0
  br i1 %253, label %do_free.i190, label %bucle_arc_release.exit202

do_free.i190:                                     ; preds = %bucle_arc_release.exit182
  %tidp.i191 = getelementptr i8, ptr %247, i64 -8
  %tid.i192 = load i32, ptr %tidp.i191, align 4
  %254 = add i32 %tid.i192, -1
  %255 = icmp ult i32 %254, 63
  br i1 %255, label %lookup_desc.i194, label %skip_dtor.i193

lookup_desc.i194:                                 ; preds = %do_free.i190
  %idx.i195 = zext nneg i32 %tid.i192 to i64
  %slot.i196 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i195
  %desc.i197 = load ptr, ptr %slot.i196, align 8
  %256 = icmp eq ptr %desc.i197, null
  br i1 %256, label %skip_dtor.i193, label %read_dtor.i198

read_dtor.i198:                                   ; preds = %lookup_desc.i194
  %dtorp.i199 = getelementptr inbounds nuw i8, ptr %desc.i197, i64 16
  %dtor.i200 = load ptr, ptr %dtorp.i199, align 8
  %257 = icmp eq ptr %dtor.i200, null
  br i1 %257, label %skip_dtor.i193, label %call_dtor.i201

call_dtor.i201:                                   ; preds = %read_dtor.i198
  tail call void %dtor.i200(ptr nonnull %247)
  br label %skip_dtor.i193

skip_dtor.i193:                                   ; preds = %call_dtor.i201, %read_dtor.i198, %lookup_desc.i194, %do_free.i190
  tail call void @free(ptr %hdr.i187)
  br label %bucle_arc_release.exit202

bucle_arc_release.exit202:                        ; preds = %bucle_arc_release.exit182, %skip_dtor.i193
  %258 = load i32, ptr @__bucle.src.5.blank, align 8, !tbaa !7
  %259 = zext i32 %258 to i64
  %260 = load i32, ptr @__bucle.src.5.fixed, align 16, !tbaa !7
  %261 = zext i32 %260 to i64
  %262 = add nuw nsw i64 %261, %259
  %263 = add nuw nsw i64 %262, 1
  %264 = tail call ptr @malloc(i64 noundef %263) #23
  %265 = icmp eq ptr %264, null
  br i1 %265, label %266, label %bucle_string_view_concat.exit203

266:                                              ; preds = %bucle_arc_release.exit202
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.11) #22
  unreachable

bucle_string_view_concat.exit203:                 ; preds = %bucle_arc_release.exit202
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %264, ptr nonnull readonly align 4 getelementptr inbounds nuw (i8, ptr @__bucle.src.5.blank, i64 4), i64 %259, i1 false)
  %267 = getelementptr inbounds nuw i8, ptr %264, i64 %259
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %267, ptr nonnull readonly align 4 getelementptr inbounds nuw (i8, ptr @__bucle.src.5.fixed, i64 4), i64 %261, i1 false)
  %268 = getelementptr inbounds nuw i8, ptr %264, i64 %262
  store i8 0, ptr %268, align 1, !tbaa !21
  %269 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %262)
  %270 = getelementptr inbounds nuw i8, ptr %269, i64 16
  %271 = load ptr, ptr %270, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %271, ptr nonnull readonly align 1 %264, i64 %262, i1 false)
  %272 = load ptr, ptr %270, align 8, !tbaa !16
  %273 = getelementptr inbounds nuw i8, ptr %272, i64 %262
  store i8 0, ptr %273, align 1, !tbaa !21
  store i64 %262, ptr %269, align 8, !tbaa !22
  tail call void @free(ptr noundef nonnull %264)
  %274 = load ptr, ptr %270, align 8, !tbaa !16
  %275 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef %274) #22
  %putchar.i204 = tail call i32 @putchar(i32 10)
  %hdr.i206 = getelementptr i8, ptr %269, i64 -16
  %rc.i207 = load i64, ptr %hdr.i206, align 8
  %rc1.i208 = add i64 %rc.i207, -1
  store i64 %rc1.i208, ptr %hdr.i206, align 8
  %276 = icmp eq i64 %rc1.i208, 0
  br i1 %276, label %do_free.i209, label %bucle_arc_release.exit221

do_free.i209:                                     ; preds = %bucle_string_view_concat.exit203
  %tidp.i210 = getelementptr i8, ptr %269, i64 -8
  %tid.i211 = load i32, ptr %tidp.i210, align 4
  %277 = add i32 %tid.i211, -1
  %278 = icmp ult i32 %277, 63
  br i1 %278, label %lookup_desc.i213, label %skip_dtor.i212

lookup_desc.i213:                                 ; preds = %do_free.i209
  %idx.i214 = zext nneg i32 %tid.i211 to i64
  %slot.i215 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i214
  %desc.i216 = load ptr, ptr %slot.i215, align 8
  %279 = icmp eq ptr %desc.i216, null
  br i1 %279, label %skip_dtor.i212, label %read_dtor.i217

read_dtor.i217:                                   ; preds = %lookup_desc.i213
  %dtorp.i218 = getelementptr inbounds nuw i8, ptr %desc.i216, i64 16
  %dtor.i219 = load ptr, ptr %dtorp.i218, align 8
  %280 = icmp eq ptr %dtor.i219, null
  br i1 %280, label %skip_dtor.i212, label %call_dtor.i220

call_dtor.i220:                                   ; preds = %read_dtor.i217
  tail call void %dtor.i219(ptr nonnull %269)
  br label %skip_dtor.i212

skip_dtor.i212:                                   ; preds = %call_dtor.i220, %read_dtor.i217, %lookup_desc.i213, %do_free.i209
  tail call void @free(ptr %hdr.i206)
  br label %bucle_arc_release.exit221

bucle_arc_release.exit221:                        ; preds = %bucle_string_view_concat.exit203, %skip_dtor.i212
  %281 = load ptr, ptr @__bucle.src.8.arcvalue, align 8
  %282 = icmp eq ptr %281, null
  br i1 %282, label %bucle_arc_release.exit238, label %do_release.i222

do_release.i222:                                  ; preds = %bucle_arc_release.exit221
  %hdr.i223 = getelementptr i8, ptr %281, i64 -16
  %rc.i224 = load i64, ptr %hdr.i223, align 4
  %rc1.i225 = add i64 %rc.i224, -1
  store i64 %rc1.i225, ptr %hdr.i223, align 4
  %283 = icmp eq i64 %rc1.i225, 0
  br i1 %283, label %do_free.i226, label %bucle_arc_release.exit238

do_free.i226:                                     ; preds = %do_release.i222
  %tidp.i227 = getelementptr i8, ptr %281, i64 -8
  %tid.i228 = load i32, ptr %tidp.i227, align 4
  %284 = add i32 %tid.i228, -1
  %285 = icmp ult i32 %284, 63
  br i1 %285, label %lookup_desc.i230, label %skip_dtor.i229

lookup_desc.i230:                                 ; preds = %do_free.i226
  %idx.i231 = zext nneg i32 %tid.i228 to i64
  %slot.i232 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i231
  %desc.i233 = load ptr, ptr %slot.i232, align 8
  %286 = icmp eq ptr %desc.i233, null
  br i1 %286, label %skip_dtor.i229, label %read_dtor.i234

read_dtor.i234:                                   ; preds = %lookup_desc.i230
  %dtorp.i235 = getelementptr inbounds nuw i8, ptr %desc.i233, i64 16
  %dtor.i236 = load ptr, ptr %dtorp.i235, align 8
  %287 = icmp eq ptr %dtor.i236, null
  br i1 %287, label %skip_dtor.i229, label %call_dtor.i237

call_dtor.i237:                                   ; preds = %read_dtor.i234
  tail call void %dtor.i236(ptr nonnull %281)
  br label %skip_dtor.i229

skip_dtor.i229:                                   ; preds = %call_dtor.i237, %read_dtor.i234, %lookup_desc.i230, %do_free.i226
  tail call void @free(ptr %hdr.i223)
  br label %bucle_arc_release.exit238

bucle_arc_release.exit238:                        ; preds = %bucle_arc_release.exit221, %do_release.i222, %skip_dtor.i229
  ret i32 0
}

; Function Attrs: nofree nounwind uwtable
define void @write_bool(i1 %0) local_unnamed_addr #1 {
entry:
  %1 = select i1 %0, ptr @.str.true, ptr @.str.false
  %2 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.bool, ptr nonnull %1)
  ret void
}

; Function Attrs: nofree nounwind uwtable
define void @write_newline() local_unnamed_addr #1 {
entry:
  %putchar = tail call i32 @putchar(i32 10)
  ret void
}

; Function Attrs: nofree nounwind uwtable
define void @write_i64(i64 %0) local_unnamed_addr #1 {
entry:
  %1 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %0)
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

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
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

; Function Attrs: mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define internal void @pascal_string_arc_destructor(ptr noundef readonly captures(none) %0) #3 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !16
  tail call void @free(ptr noundef %3)
  ret void
}

; Function Attrs: mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local void @free(ptr allocptr noundef captures(none)) local_unnamed_addr #4

; Function Attrs: nofree nounwind uwtable
define dso_local void @pascal_strings_init() local_unnamed_addr #5 {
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
define internal fastcc nonnull ptr @pascal_string_alloc(i64 noundef %0) unnamed_addr #5 {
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #22
  unreachable

18:                                               ; preds = %bucle_arc_alloc.exit
  store i64 0, ptr %payload.i, align 8, !tbaa !22
  %19 = getelementptr i8, ptr %hdr.i, i64 24
  store i64 %0, ptr %19, align 8, !tbaa !23
  %20 = add i64 %0, 1
  %21 = icmp slt i64 %20, 0
  br i1 %21, label %22, label %23

22:                                               ; preds = %18
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str, i64 noundef %20) #22
  unreachable

23:                                               ; preds = %18
  %24 = tail call i64 @llvm.umax.i64(i64 %20, i64 1)
  %25 = tail call ptr @malloc(i64 noundef %24) #23
  %26 = icmp eq ptr %25, null
  br i1 %26, label %27, label %28

27:                                               ; preds = %23
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #22
  unreachable

28:                                               ; preds = %23
  %29 = getelementptr i8, ptr %hdr.i, i64 32
  store ptr %25, ptr %29, align 8, !tbaa !16
  store i8 0, ptr %25, align 1, !tbaa !21
  ret ptr %payload.i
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

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare dso_local i32 @memcmp(ptr noundef captures(none), ptr noundef captures(none), i64 noundef) local_unnamed_addr #11

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare dso_local ptr @strstr(ptr noundef, ptr noundef captures(none)) local_unnamed_addr #11

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local ptr @bucle_string_arc_data(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #12 {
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
define dso_local i64 @bucle_string_arc_length(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #12 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %5, label %3

3:                                                ; preds = %1
  %4 = load i64, ptr %0, align 8, !tbaa !22
  br label %5

5:                                                ; preds = %1, %3
  %6 = phi i64 [ %4, %3 ], [ 0, %1 ]
  ret i64 %6
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef ptr @bucle_string_arc_length_address(ptr noundef readnone returned captures(ret: address, provenance) %0) local_unnamed_addr #13 {
  ret ptr %0
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @bucle_string_arc_capacity(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #12 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %6, label %3

3:                                                ; preds = %1
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %5 = load i64, ptr %4, align 8, !tbaa !23
  br label %6

6:                                                ; preds = %1, %3
  %7 = phi i64 [ %5, %3 ], [ 0, %1 ]
  ret i64 %7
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

; Function Attrs: nounwind uwtable
define dso_local void @bucle_string_arc_reserve(ptr noundef captures(none) %0, i64 noundef %1) local_unnamed_addr #14 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load i64, ptr %3, align 8, !tbaa !23
  %5 = icmp ugt i64 %1, %4
  br i1 %5, label %6, label %18

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %8 = add i64 %1, 1
  %9 = icmp slt i64 %8, 0
  br i1 %9, label %10, label %11

10:                                               ; preds = %6
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str, i64 noundef %8) #22
  unreachable

11:                                               ; preds = %6
  %12 = load ptr, ptr %7, align 8, !tbaa !16
  %13 = tail call i64 @llvm.umax.i64(i64 %8, i64 1)
  %14 = tail call ptr @realloc(ptr noundef %12, i64 noundef %13) #24
  %15 = icmp eq ptr %14, null
  br i1 %15, label %16, label %17

16:                                               ; preds = %11
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #22
  unreachable

17:                                               ; preds = %11
  store ptr %14, ptr %7, align 8, !tbaa !16
  store i64 %1, ptr %3, align 8, !tbaa !23
  br label %18

18:                                               ; preds = %2, %17
  ret void
}

; Function Attrs: mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @realloc(ptr allocptr noundef captures(none), i64 noundef) local_unnamed_addr #15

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
  %8 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef %7) #22
  ret void
}

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #16

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local nonnull ptr @bucle_fixed_string_data(ptr noundef readnone captures(ret: address, provenance) %0) local_unnamed_addr #13 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 4
  ret ptr %2
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i64 0, 4294967296) i64 @bucle_fixed_string_length(ptr noundef readonly captures(none) %0) local_unnamed_addr #12 {
  %2 = load i32, ptr %0, align 4, !tbaa !7
  %3 = zext i32 %2 to i64
  ret i64 %3
}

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
define internal fastcc void @bucle_fixed_string_capacity_error(i64 noundef %0, i64 noundef %1) unnamed_addr #17 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef nonnull @.str.3) #22
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %0) #22
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef nonnull @.str.4) #22
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %1) #22
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #25
  unreachable
}

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #18

; Function Attrs: nounwind uwtable
define dso_local noundef nonnull ptr @bucle_string_view_concat(ptr noundef readonly captures(none) %0, i64 noundef %1, ptr noundef readonly captures(none) %2, i64 noundef %3) local_unnamed_addr #14 {
  %5 = add i64 %3, %1
  %6 = add i64 %5, 1
  %7 = icmp slt i64 %6, 0
  br i1 %7, label %8, label %9

8:                                                ; preds = %4
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.11, i64 noundef %6) #22
  unreachable

9:                                                ; preds = %4
  %10 = tail call i64 @llvm.umax.i64(i64 %6, i64 1)
  %11 = tail call ptr @malloc(i64 noundef %10) #23
  %12 = icmp eq ptr %11, null
  br i1 %12, label %13, label %14

13:                                               ; preds = %9
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.11) #22
  unreachable

14:                                               ; preds = %9
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %11, ptr align 1 %0, i64 %1, i1 false)
  %15 = getelementptr inbounds i8, ptr %11, i64 %1
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %15, ptr align 1 %2, i64 %3, i1 false)
  %16 = getelementptr inbounds i8, ptr %11, i64 %5
  store i8 0, ptr %16, align 1, !tbaa !21
  %17 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %5)
  %18 = getelementptr inbounds nuw i8, ptr %17, i64 16
  %19 = load ptr, ptr %18, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %19, ptr nonnull readonly align 1 %11, i64 %5, i1 false)
  %20 = load ptr, ptr %18, align 8, !tbaa !16
  %21 = getelementptr inbounds i8, ptr %20, i64 %5
  store i8 0, ptr %21, align 1, !tbaa !21
  store i64 %5, ptr %17, align 8, !tbaa !22
  tail call void @free(ptr noundef nonnull %11)
  ret ptr %17
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @bucle_arc_refcount(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #19 {
entry:
  %1 = icmp eq ptr %0, null
  br i1 %1, label %common.ret, label %read

common.ret:                                       ; preds = %entry, %read
  %common.ret.op = phi i64 [ %2, %read ], [ 0, %entry ]
  ret i64 %common.ret.op

read:                                             ; preds = %entry
  %hdr = getelementptr i8, ptr %0, i64 -16
  %2 = load i64, ptr %hdr, align 4
  br label %common.ret
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i64 0, 2) i64 @bucle_string_view_equal(ptr noundef readonly captures(none) %0, i64 noundef %1, ptr noundef readonly captures(none) %2, i64 noundef %3) local_unnamed_addr #20 {
  %5 = icmp eq i64 %1, %3
  br i1 %5, label %6, label %10

6:                                                ; preds = %4
  %7 = tail call i32 @memcmp(ptr noundef %0, ptr noundef %2, i64 noundef %1)
  %8 = icmp eq i32 %7, 0
  %9 = zext i1 %8 to i64
  br label %10

10:                                               ; preds = %4, %6
  %11 = phi i64 [ %9, %6 ], [ 0, %4 ]
  ret i64 %11
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @bucle_string_view_pos(ptr noundef readonly captures(none) %0, i64 noundef %1, ptr noundef %2, i64 noundef %3) local_unnamed_addr #20 {
  %5 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %2, ptr noundef nonnull dereferenceable(1) %0) #22
  %6 = icmp eq ptr %5, null
  %7 = ptrtoint ptr %5 to i64
  %8 = ptrtoint ptr %2 to i64
  %reass.sub = sub i64 %7, %8
  %9 = add i64 %reass.sub, 1
  %10 = select i1 %6, i64 0, i64 %9
  ret i64 %10
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #17 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef nonnull @.str.26) #22
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef %0) #22
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.37)
  tail call void @exit(i32 noundef 1) #25
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #17 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef nonnull @.str.2.28) #22
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef %0) #22
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef nonnull @.str.3.29) #22
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %1) #22
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.38)
  tail call void @exit(i32 noundef 1) #25
  unreachable
}

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #21

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #21

attributes #0 = { uwtable }
attributes #1 = { nofree nounwind uwtable }
attributes #2 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable }
attributes #3 = { mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #4 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #5 = { nofree nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #6 = { mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem0: none, target_mem1: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #7 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #8 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #9 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #10 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #11 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: read) "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #12 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #13 = { mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #14 = { nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #15 = { mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #16 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #17 = { cold nofree noreturn nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #18 = { nofree noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #19 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #20 = { mustprogress nofree norecurse nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #21 = { nofree nounwind }
attributes #22 = { nounwind }
attributes #23 = { allocsize(0) }
attributes #24 = { allocsize(1) }
attributes #25 = { cold noreturn nounwind }

!llvm.dbg.cu = !{!0, !2, !4}
!llvm.ident = !{!6}
!llvm.errno.tbaa = !{!7}
!llvm.module.flags = !{!11, !12, !13, !14, !15}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "languages/pascalli/runtime\\pascalli_string_rt.c", directory: ".")
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "src/compiler/backend/runtime/fragments\\bucle_string_rt.c", directory: ".")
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
