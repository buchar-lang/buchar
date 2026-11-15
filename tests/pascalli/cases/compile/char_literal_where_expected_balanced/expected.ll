; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@__bucle.src.1.c = local_unnamed_addr global i64 0
@__bucle.src.1.s = local_unnamed_addr global ptr null
@__bucle.src.1.f = global { i32, [5 x i8] } zeroinitializer
@__bucle.src.3.box = local_unnamed_addr global { i64, ptr } zeroinitializer
@__bucle.src.3.row = local_unnamed_addr global [3 x i64] zeroinitializer
@__bucle.src.7.letters = local_unnamed_addr global [4 x i64] zeroinitializer
@__bucle.src.1.i = local_unnamed_addr global i64 0
@.str.lit.57 = private unnamed_addr constant [4 x i8] c"abc\00", align 1
@.str.lit.73 = private unnamed_addr constant [5 x i8] c"wxyz\00", align 1
@.str.lit.168 = private unnamed_addr constant [12 x i8] c"eq reversed\00", align 1
@.str.lit.191 = private unnamed_addr constant [6 x i8] c"lower\00", align 1
@.str.lit.50 = private unnamed_addr constant [6 x i8] c"other\00", align 1
@.str.lit.40 = private unnamed_addr constant [6 x i8] c"vowel\00", align 1
@kPascalStringTypeId = internal unnamed_addr global i32 0, align 4
@kPascalStringDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str, i64 24, ptr @pascal_string_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str = private unnamed_addr constant [7 x i8] c"string\00", align 1
@.str.1 = private unnamed_addr constant [14 x i8] c"string.insert\00", align 1
@kPascalEmptyStringData = internal global [1 x i8] zeroinitializer, align 1
@.str.25 = private unnamed_addr constant [14 x i8] c"string.concat\00", align 1
@.str.3 = private unnamed_addr constant [55 x i8] c"runtime error: fixed-string capacity exceeded (length=\00", align 1
@.str.4 = private unnamed_addr constant [12 x i8] c", capacity=\00", align 1
@.str.6 = private unnamed_addr constant [29 x i8] c"runtime error: string index \00", align 1
@.str.7 = private unnamed_addr constant [38 x i8] c" out of range for a string of length \00", align 1
@.str.44 = private unnamed_addr constant [34 x i8] c"runtime error: out of memory in '\00", align 1
@.str.3.47 = private unnamed_addr constant [15 x i8] c"' cannot hold \00", align 1
@.fmt.i64 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@.str.true = private unnamed_addr constant [5 x i8] c"true\00", align 1
@.str.false = private unnamed_addr constant [6 x i8] c"false\00", align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat
@.bucle_arc_site = private unnamed_addr constant [18 x i8] c"ARC type registry\00", align 1
@pool_current_page = internal unnamed_addr global [17 x ptr] zeroinitializer, align 16
@.str.55 = private unnamed_addr constant [5 x i8] c"free\00", align 1
@pool_empty_count = internal unnamed_addr global i32 0, align 4
@pool_empty_pages = internal unnamed_addr global ptr null, align 8
@.str.1.56 = private unnamed_addr constant [8 x i8] c"realloc\00", align 1
@pool_partial_pages = internal unnamed_addr global [17 x ptr] zeroinitializer, align 16
@.str.2.57 = private unnamed_addr constant [17 x i8] c"runtime error: '\00", align 1
@.str.4.59 = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@str = private unnamed_addr constant [2 x i8] c")\00", align 1
@str.68 = private unnamed_addr constant [2 x i8] c"'\00", align 1
@str.69 = private unnamed_addr constant [10 x i8] c" elements\00", align 1
@str.70 = private unnamed_addr constant [52 x i8] c"' of a block the program allocator did not allocate\00", align 1

; Function Attrs: uwtable
define noundef i32 @main() local_unnamed_addr #0 {
entry:
  %0 = load i32, ptr @kPascalStringTypeId, align 4, !tbaa !11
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
  store i32 %count.i.i, ptr @kPascalStringTypeId, align 4, !tbaa !11
  br label %pascal_strings_init.exit

pascal_strings_init.exit:                         ; preds = %entry, %bucle_arc_register_type.exit.i
  store i64 113, ptr @__bucle.src.1.c, align 8
  %6 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 3)
  %7 = getelementptr inbounds nuw i8, ptr %6, i64 16
  %8 = load ptr, ptr %7, align 8, !tbaa !20
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(3) %8, ptr noundef nonnull align 1 dereferenceable(3) @.str.lit.57, i64 3, i1 false)
  %9 = load ptr, ptr %7, align 8, !tbaa !20
  %10 = getelementptr inbounds nuw i8, ptr %9, i64 3
  store i8 0, ptr %10, align 1, !tbaa !25
  store i64 3, ptr %6, align 8, !tbaa !26
  %hdr.i = getelementptr i8, ptr %6, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 8
  %11 = add i64 %rc.i, 1
  store i64 %11, ptr %hdr.i, align 8
  %12 = load ptr, ptr @__bucle.src.1.s, align 8
  %13 = icmp eq ptr %12, null
  br i1 %13, label %bucle_arc_release.exit, label %do_release.i

do_release.i:                                     ; preds = %pascal_strings_init.exit
  %hdr.i10 = getelementptr i8, ptr %12, i64 -16
  %rc.i11 = load i64, ptr %hdr.i10, align 4
  %rc1.i = add i64 %rc.i11, -1
  store i64 %rc1.i, ptr %hdr.i10, align 4
  %14 = icmp eq i64 %rc1.i, 0
  br i1 %14, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %do_release.i
  %tidp.i = getelementptr i8, ptr %12, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %15 = add i32 %tid.i, -1
  %16 = icmp ult i32 %15, 63
  br i1 %16, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %17 = icmp eq ptr %desc.i, null
  br i1 %17, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %18 = icmp eq ptr %dtor.i, null
  br i1 %18, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %12)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @bucle_pool_free(ptr %hdr.i10)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %pascal_strings_init.exit, %do_release.i, %skip_dtor.i
  store ptr %6, ptr @__bucle.src.1.s, align 8
  %rc.i14 = load i64, ptr %hdr.i, align 4
  %rc1.i15 = add i64 %rc.i14, -1
  store i64 %rc1.i15, ptr %hdr.i, align 4
  %19 = icmp eq i64 %rc1.i15, 0
  br i1 %19, label %do_free.i16, label %bucle_arc_release.exit28

do_free.i16:                                      ; preds = %bucle_arc_release.exit
  %tidp.i17 = getelementptr i8, ptr %6, i64 -8
  %tid.i18 = load i32, ptr %tidp.i17, align 4
  %20 = add i32 %tid.i18, -1
  %21 = icmp ult i32 %20, 63
  br i1 %21, label %lookup_desc.i20, label %skip_dtor.i19

lookup_desc.i20:                                  ; preds = %do_free.i16
  %idx.i21 = zext nneg i32 %tid.i18 to i64
  %slot.i22 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i21
  %desc.i23 = load ptr, ptr %slot.i22, align 8
  %22 = icmp eq ptr %desc.i23, null
  br i1 %22, label %skip_dtor.i19, label %read_dtor.i24

read_dtor.i24:                                    ; preds = %lookup_desc.i20
  %dtorp.i25 = getelementptr inbounds nuw i8, ptr %desc.i23, i64 16
  %dtor.i26 = load ptr, ptr %dtorp.i25, align 8
  %23 = icmp eq ptr %dtor.i26, null
  br i1 %23, label %skip_dtor.i19, label %call_dtor.i27

call_dtor.i27:                                    ; preds = %read_dtor.i24
  tail call void %dtor.i26(ptr nonnull %6)
  br label %skip_dtor.i19

skip_dtor.i19:                                    ; preds = %call_dtor.i27, %read_dtor.i24, %lookup_desc.i20, %do_free.i16
  tail call void @bucle_pool_free(ptr %hdr.i)
  br label %bucle_arc_release.exit28

bucle_arc_release.exit28:                         ; preds = %bucle_arc_release.exit, %skip_dtor.i19
  %24 = load ptr, ptr @__bucle.src.1.s, align 8
  %25 = icmp eq ptr %24, null
  br i1 %25, label %bucle_string_arc_length.exit.thread, label %bucle_arc_refcount.exit.i

bucle_arc_refcount.exit.i:                        ; preds = %bucle_arc_release.exit28
  %hdr.i.i = getelementptr i8, ptr %24, i64 -16
  %26 = load i64, ptr %hdr.i.i, align 4
  %27 = icmp eq i64 %26, 1
  br i1 %27, label %bucle_string_arc_length.exit, label %do_release.i.i

do_release.i.i:                                   ; preds = %bucle_arc_refcount.exit.i
  %28 = getelementptr inbounds nuw i8, ptr %24, i64 16
  %29 = load ptr, ptr %28, align 8, !tbaa !20
  %30 = load i64, ptr %24, align 8, !tbaa !26
  %31 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %30)
  %32 = getelementptr inbounds nuw i8, ptr %31, i64 16
  %33 = load ptr, ptr %32, align 8, !tbaa !20
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %33, ptr readonly align 1 %29, i64 %30, i1 false)
  %34 = load ptr, ptr %32, align 8, !tbaa !20
  %35 = getelementptr inbounds i8, ptr %34, i64 %30
  store i8 0, ptr %35, align 1, !tbaa !25
  store i64 %30, ptr %31, align 8, !tbaa !26
  %rc.i.i = load i64, ptr %hdr.i.i, align 8
  %rc1.i.i = add i64 %rc.i.i, -1
  store i64 %rc1.i.i, ptr %hdr.i.i, align 8
  %36 = icmp eq i64 %rc1.i.i, 0
  br i1 %36, label %do_free.i.i, label %bucle_string_arc_length.exit

do_free.i.i:                                      ; preds = %do_release.i.i
  %tidp.i.i = getelementptr i8, ptr %24, i64 -8
  %tid.i.i = load i32, ptr %tidp.i.i, align 4
  %37 = add i32 %tid.i.i, -1
  %38 = icmp ult i32 %37, 63
  br i1 %38, label %lookup_desc.i.i, label %skip_dtor.i.i

lookup_desc.i.i:                                  ; preds = %do_free.i.i
  %idx.i.i29 = zext nneg i32 %tid.i.i to i64
  %slot.i.i30 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i29
  %desc.i.i = load ptr, ptr %slot.i.i30, align 8
  %39 = icmp eq ptr %desc.i.i, null
  br i1 %39, label %skip_dtor.i.i, label %read_dtor.i.i

read_dtor.i.i:                                    ; preds = %lookup_desc.i.i
  %dtorp.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i, i64 16
  %dtor.i.i = load ptr, ptr %dtorp.i.i, align 8
  %40 = icmp eq ptr %dtor.i.i, null
  br i1 %40, label %skip_dtor.i.i, label %call_dtor.i.i

call_dtor.i.i:                                    ; preds = %read_dtor.i.i
  tail call void %dtor.i.i(ptr nonnull %24) #31
  br label %skip_dtor.i.i

skip_dtor.i.i:                                    ; preds = %call_dtor.i.i, %read_dtor.i.i, %lookup_desc.i.i, %do_free.i.i
  tail call void @bucle_pool_free(ptr %hdr.i.i)
  br label %bucle_string_arc_length.exit

bucle_string_arc_length.exit:                     ; preds = %skip_dtor.i.i, %do_release.i.i, %bucle_arc_refcount.exit.i
  %.ph = phi ptr [ %31, %skip_dtor.i.i ], [ %31, %do_release.i.i ], [ %24, %bucle_arc_refcount.exit.i ]
  store ptr %.ph, ptr @__bucle.src.1.s, align 8
  %41 = load i64, ptr %.ph, align 8, !tbaa !26
  %42 = icmp sgt i64 %41, 1
  br i1 %42, label %bucle_string_view_set_index.exit, label %bucle_string_arc_length.exit.thread

bucle_string_arc_length.exit.thread:              ; preds = %bucle_arc_release.exit28, %bucle_string_arc_length.exit
  %43 = phi i64 [ %41, %bucle_string_arc_length.exit ], [ 0, %bucle_arc_release.exit28 ]
  tail call fastcc void @string_index_error(i64 noundef 2, i64 noundef %43)
  unreachable

bucle_string_view_set_index.exit:                 ; preds = %bucle_string_arc_length.exit
  %44 = getelementptr inbounds nuw i8, ptr %.ph, i64 16
  %45 = load ptr, ptr %44, align 8, !tbaa !20
  %46 = getelementptr inbounds nuw i8, ptr %45, i64 1
  store i8 88, ptr %46, align 1, !tbaa !25
  %47 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 4)
  %48 = getelementptr inbounds nuw i8, ptr %47, i64 16
  %49 = load ptr, ptr %48, align 8, !tbaa !20
  store i32 2054781047, ptr %49, align 1
  %50 = load ptr, ptr %48, align 8, !tbaa !20
  %51 = getelementptr inbounds nuw i8, ptr %50, i64 4
  store i8 0, ptr %51, align 1, !tbaa !25
  store i64 4, ptr %47, align 8, !tbaa !26
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(5) getelementptr inbounds nuw (i8, ptr @__bucle.src.1.f, i64 4), ptr noundef nonnull align 1 dereferenceable(5) @.str.lit.73, i64 5, i1 false)
  store i32 4, ptr @__bucle.src.1.f, align 8, !tbaa !11
  %hdr.i32 = getelementptr i8, ptr %47, i64 -16
  %rc.i33 = load i64, ptr %hdr.i32, align 8
  %rc1.i34 = add i64 %rc.i33, -1
  store i64 %rc1.i34, ptr %hdr.i32, align 8
  %52 = icmp eq i64 %rc1.i34, 0
  br i1 %52, label %do_free.i35, label %bucle_arc_release.exit47

do_free.i35:                                      ; preds = %bucle_string_view_set_index.exit
  %tidp.i36 = getelementptr i8, ptr %47, i64 -8
  %tid.i37 = load i32, ptr %tidp.i36, align 4
  %53 = add i32 %tid.i37, -1
  %54 = icmp ult i32 %53, 63
  br i1 %54, label %lookup_desc.i39, label %skip_dtor.i38

lookup_desc.i39:                                  ; preds = %do_free.i35
  %idx.i40 = zext nneg i32 %tid.i37 to i64
  %slot.i41 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i40
  %desc.i42 = load ptr, ptr %slot.i41, align 8
  %55 = icmp eq ptr %desc.i42, null
  br i1 %55, label %skip_dtor.i38, label %read_dtor.i43

read_dtor.i43:                                    ; preds = %lookup_desc.i39
  %dtorp.i44 = getelementptr inbounds nuw i8, ptr %desc.i42, i64 16
  %dtor.i45 = load ptr, ptr %dtorp.i44, align 8
  %56 = icmp eq ptr %dtor.i45, null
  br i1 %56, label %skip_dtor.i38, label %call_dtor.i46

call_dtor.i46:                                    ; preds = %read_dtor.i43
  tail call void %dtor.i45(ptr nonnull %47)
  br label %skip_dtor.i38

skip_dtor.i38:                                    ; preds = %call_dtor.i46, %read_dtor.i43, %lookup_desc.i39, %do_free.i35
  tail call void @bucle_pool_free(ptr %hdr.i32)
  br label %bucle_arc_release.exit47

bucle_arc_release.exit47:                         ; preds = %bucle_string_view_set_index.exit, %skip_dtor.i38
  %57 = load i32, ptr @__bucle.src.1.f, align 8, !tbaa !11
  %58 = icmp ugt i32 %57, 3
  br i1 %58, label %bucle_string_view_set_index.exit48, label %59

59:                                               ; preds = %bucle_arc_release.exit47
  %60 = zext nneg i32 %57 to i64
  tail call fastcc void @string_index_error(i64 noundef 4, i64 noundef %60)
  unreachable

bucle_string_view_set_index.exit48:               ; preds = %bucle_arc_release.exit47
  store i8 33, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.f, i64 7), align 1, !tbaa !25
  store i64 42, ptr @__bucle.src.3.box, align 8
  %61 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %62 = getelementptr inbounds nuw i8, ptr %61, i64 16
  %63 = load ptr, ptr %62, align 8, !tbaa !20
  store i8 110, ptr %63, align 1
  %64 = load ptr, ptr %62, align 8, !tbaa !20
  %65 = getelementptr inbounds nuw i8, ptr %64, i64 1
  store i8 0, ptr %65, align 1, !tbaa !25
  store i64 1, ptr %61, align 8, !tbaa !26
  %hdr.i49 = getelementptr i8, ptr %61, i64 -16
  %rc.i50 = load i64, ptr %hdr.i49, align 8
  %66 = add i64 %rc.i50, 1
  store i64 %66, ptr %hdr.i49, align 8
  %67 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.3.box, i64 8), align 8
  %68 = icmp eq ptr %67, null
  br i1 %68, label %bucle_arc_release.exit67, label %do_release.i51

do_release.i51:                                   ; preds = %bucle_string_view_set_index.exit48
  %hdr.i52 = getelementptr i8, ptr %67, i64 -16
  %rc.i53 = load i64, ptr %hdr.i52, align 4
  %rc1.i54 = add i64 %rc.i53, -1
  store i64 %rc1.i54, ptr %hdr.i52, align 4
  %69 = icmp eq i64 %rc1.i54, 0
  br i1 %69, label %do_free.i55, label %bucle_arc_release.exit67

do_free.i55:                                      ; preds = %do_release.i51
  %tidp.i56 = getelementptr i8, ptr %67, i64 -8
  %tid.i57 = load i32, ptr %tidp.i56, align 4
  %70 = add i32 %tid.i57, -1
  %71 = icmp ult i32 %70, 63
  br i1 %71, label %lookup_desc.i59, label %skip_dtor.i58

lookup_desc.i59:                                  ; preds = %do_free.i55
  %idx.i60 = zext nneg i32 %tid.i57 to i64
  %slot.i61 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i60
  %desc.i62 = load ptr, ptr %slot.i61, align 8
  %72 = icmp eq ptr %desc.i62, null
  br i1 %72, label %skip_dtor.i58, label %read_dtor.i63

read_dtor.i63:                                    ; preds = %lookup_desc.i59
  %dtorp.i64 = getelementptr inbounds nuw i8, ptr %desc.i62, i64 16
  %dtor.i65 = load ptr, ptr %dtorp.i64, align 8
  %73 = icmp eq ptr %dtor.i65, null
  br i1 %73, label %skip_dtor.i58, label %call_dtor.i66

call_dtor.i66:                                    ; preds = %read_dtor.i63
  tail call void %dtor.i65(ptr nonnull %67)
  br label %skip_dtor.i58

skip_dtor.i58:                                    ; preds = %call_dtor.i66, %read_dtor.i63, %lookup_desc.i59, %do_free.i55
  tail call void @bucle_pool_free(ptr %hdr.i52)
  br label %bucle_arc_release.exit67

bucle_arc_release.exit67:                         ; preds = %bucle_string_view_set_index.exit48, %do_release.i51, %skip_dtor.i58
  store ptr %61, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.3.box, i64 8), align 8
  %rc.i70 = load i64, ptr %hdr.i49, align 4
  %rc1.i71 = add i64 %rc.i70, -1
  store i64 %rc1.i71, ptr %hdr.i49, align 4
  %74 = icmp eq i64 %rc1.i71, 0
  br i1 %74, label %do_free.i72, label %bucle_arc_release.exit84

do_free.i72:                                      ; preds = %bucle_arc_release.exit67
  %tidp.i73 = getelementptr i8, ptr %61, i64 -8
  %tid.i74 = load i32, ptr %tidp.i73, align 4
  %75 = add i32 %tid.i74, -1
  %76 = icmp ult i32 %75, 63
  br i1 %76, label %lookup_desc.i76, label %skip_dtor.i75

lookup_desc.i76:                                  ; preds = %do_free.i72
  %idx.i77 = zext nneg i32 %tid.i74 to i64
  %slot.i78 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i77
  %desc.i79 = load ptr, ptr %slot.i78, align 8
  %77 = icmp eq ptr %desc.i79, null
  br i1 %77, label %skip_dtor.i75, label %read_dtor.i80

read_dtor.i80:                                    ; preds = %lookup_desc.i76
  %dtorp.i81 = getelementptr inbounds nuw i8, ptr %desc.i79, i64 16
  %dtor.i82 = load ptr, ptr %dtorp.i81, align 8
  %78 = icmp eq ptr %dtor.i82, null
  br i1 %78, label %skip_dtor.i75, label %call_dtor.i83

call_dtor.i83:                                    ; preds = %read_dtor.i80
  tail call void %dtor.i82(ptr nonnull %61)
  br label %skip_dtor.i75

skip_dtor.i75:                                    ; preds = %call_dtor.i83, %read_dtor.i80, %lookup_desc.i76, %do_free.i72
  tail call void @bucle_pool_free(ptr %hdr.i49)
  br label %bucle_arc_release.exit84

bucle_arc_release.exit84:                         ; preds = %bucle_arc_release.exit67, %skip_dtor.i75
  store i64 114, ptr @__bucle.src.3.row, align 16
  store i64 115, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.3.row, i64 8), align 8
  store i64 113, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.3.row, i64 16), align 16
  %79 = load i64, ptr @__bucle.src.1.c, align 8
  %80 = trunc i64 %79 to i32
  %putchar.i = tail call i32 @putchar(i32 %80)
  %81 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %82 = getelementptr inbounds nuw i8, ptr %81, i64 16
  %83 = load ptr, ptr %82, align 8, !tbaa !20
  store i8 32, ptr %83, align 1
  %84 = load ptr, ptr %82, align 8, !tbaa !20
  %85 = getelementptr inbounds nuw i8, ptr %84, i64 1
  store i8 0, ptr %85, align 1, !tbaa !25
  store i64 1, ptr %81, align 8, !tbaa !26
  %86 = load ptr, ptr %82, align 8, !tbaa !20
  %87 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.59, ptr noundef %86) #31
  %88 = load ptr, ptr @__bucle.src.1.s, align 8
  %89 = icmp eq ptr %88, null
  br i1 %89, label %write_cstr.exit, label %90

90:                                               ; preds = %bucle_arc_release.exit84
  %91 = getelementptr inbounds nuw i8, ptr %88, i64 16
  %92 = load ptr, ptr %91, align 8, !tbaa !20
  br label %write_cstr.exit

write_cstr.exit:                                  ; preds = %bucle_arc_release.exit84, %90
  %93 = phi ptr [ %92, %90 ], [ @kPascalEmptyStringData, %bucle_arc_release.exit84 ]
  %94 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.59, ptr noundef %93) #31
  %95 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %96 = getelementptr inbounds nuw i8, ptr %95, i64 16
  %97 = load ptr, ptr %96, align 8, !tbaa !20
  store i8 32, ptr %97, align 1
  %98 = load ptr, ptr %96, align 8, !tbaa !20
  %99 = getelementptr inbounds nuw i8, ptr %98, i64 1
  store i8 0, ptr %99, align 1, !tbaa !25
  store i64 1, ptr %95, align 8, !tbaa !26
  %100 = load ptr, ptr %96, align 8, !tbaa !20
  %101 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.59, ptr noundef %100) #31
  %102 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.59, ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @__bucle.src.1.f, i64 4)) #31
  %103 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %104 = getelementptr inbounds nuw i8, ptr %103, i64 16
  %105 = load ptr, ptr %104, align 8, !tbaa !20
  store i8 32, ptr %105, align 1
  %106 = load ptr, ptr %104, align 8, !tbaa !20
  %107 = getelementptr inbounds nuw i8, ptr %106, i64 1
  store i8 0, ptr %107, align 1, !tbaa !25
  store i64 1, ptr %103, align 8, !tbaa !26
  %108 = load ptr, ptr %104, align 8, !tbaa !20
  %109 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.59, ptr noundef %108) #31
  %110 = load i64, ptr @__bucle.src.3.box, align 8
  %111 = trunc i64 %110 to i32
  %putchar.i85 = tail call i32 @putchar(i32 %111)
  %112 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.3.box, i64 8), align 8
  %113 = icmp eq ptr %112, null
  br i1 %113, label %write_cstr.exit86, label %114

114:                                              ; preds = %write_cstr.exit
  %115 = getelementptr inbounds nuw i8, ptr %112, i64 16
  %116 = load ptr, ptr %115, align 8, !tbaa !20
  br label %write_cstr.exit86

write_cstr.exit86:                                ; preds = %write_cstr.exit, %114
  %117 = phi ptr [ %116, %114 ], [ @kPascalEmptyStringData, %write_cstr.exit ]
  %118 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.59, ptr noundef %117) #31
  %119 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %120 = getelementptr inbounds nuw i8, ptr %119, i64 16
  %121 = load ptr, ptr %120, align 8, !tbaa !20
  store i8 32, ptr %121, align 1
  %122 = load ptr, ptr %120, align 8, !tbaa !20
  %123 = getelementptr inbounds nuw i8, ptr %122, i64 1
  store i8 0, ptr %123, align 1, !tbaa !25
  store i64 1, ptr %119, align 8, !tbaa !26
  %124 = load ptr, ptr %120, align 8, !tbaa !20
  %125 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.59, ptr noundef %124) #31
  %126 = load i64, ptr @__bucle.src.3.row, align 16
  %127 = trunc i64 %126 to i32
  %putchar.i87 = tail call i32 @putchar(i32 %127)
  %128 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.3.row, i64 8), align 8
  %129 = trunc i64 %128 to i32
  %putchar.i88 = tail call i32 @putchar(i32 %129)
  %130 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.3.row, i64 16), align 16
  %131 = trunc i64 %130 to i32
  %putchar.i89 = tail call i32 @putchar(i32 %131)
  %putchar.i90 = tail call i32 @putchar(i32 10)
  %hdr.i92 = getelementptr i8, ptr %119, i64 -16
  %rc.i93 = load i64, ptr %hdr.i92, align 8
  %rc1.i94 = add i64 %rc.i93, -1
  store i64 %rc1.i94, ptr %hdr.i92, align 8
  %132 = icmp eq i64 %rc1.i94, 0
  br i1 %132, label %do_free.i95, label %bucle_arc_release.exit107

do_free.i95:                                      ; preds = %write_cstr.exit86
  %tidp.i96 = getelementptr i8, ptr %119, i64 -8
  %tid.i97 = load i32, ptr %tidp.i96, align 4
  %133 = add i32 %tid.i97, -1
  %134 = icmp ult i32 %133, 63
  br i1 %134, label %lookup_desc.i99, label %skip_dtor.i98

lookup_desc.i99:                                  ; preds = %do_free.i95
  %idx.i100 = zext nneg i32 %tid.i97 to i64
  %slot.i101 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i100
  %desc.i102 = load ptr, ptr %slot.i101, align 8
  %135 = icmp eq ptr %desc.i102, null
  br i1 %135, label %skip_dtor.i98, label %read_dtor.i103

read_dtor.i103:                                   ; preds = %lookup_desc.i99
  %dtorp.i104 = getelementptr inbounds nuw i8, ptr %desc.i102, i64 16
  %dtor.i105 = load ptr, ptr %dtorp.i104, align 8
  %136 = icmp eq ptr %dtor.i105, null
  br i1 %136, label %skip_dtor.i98, label %call_dtor.i106

call_dtor.i106:                                   ; preds = %read_dtor.i103
  tail call void %dtor.i105(ptr nonnull %119)
  br label %skip_dtor.i98

skip_dtor.i98:                                    ; preds = %call_dtor.i106, %read_dtor.i103, %lookup_desc.i99, %do_free.i95
  tail call void @bucle_pool_free(ptr %hdr.i92)
  br label %bucle_arc_release.exit107

bucle_arc_release.exit107:                        ; preds = %write_cstr.exit86, %skip_dtor.i98
  %hdr.i109 = getelementptr i8, ptr %103, i64 -16
  %rc.i110 = load i64, ptr %hdr.i109, align 4
  %rc1.i111 = add i64 %rc.i110, -1
  store i64 %rc1.i111, ptr %hdr.i109, align 4
  %137 = icmp eq i64 %rc1.i111, 0
  br i1 %137, label %do_free.i112, label %bucle_arc_release.exit124

do_free.i112:                                     ; preds = %bucle_arc_release.exit107
  %tidp.i113 = getelementptr i8, ptr %103, i64 -8
  %tid.i114 = load i32, ptr %tidp.i113, align 4
  %138 = add i32 %tid.i114, -1
  %139 = icmp ult i32 %138, 63
  br i1 %139, label %lookup_desc.i116, label %skip_dtor.i115

lookup_desc.i116:                                 ; preds = %do_free.i112
  %idx.i117 = zext nneg i32 %tid.i114 to i64
  %slot.i118 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i117
  %desc.i119 = load ptr, ptr %slot.i118, align 8
  %140 = icmp eq ptr %desc.i119, null
  br i1 %140, label %skip_dtor.i115, label %read_dtor.i120

read_dtor.i120:                                   ; preds = %lookup_desc.i116
  %dtorp.i121 = getelementptr inbounds nuw i8, ptr %desc.i119, i64 16
  %dtor.i122 = load ptr, ptr %dtorp.i121, align 8
  %141 = icmp eq ptr %dtor.i122, null
  br i1 %141, label %skip_dtor.i115, label %call_dtor.i123

call_dtor.i123:                                   ; preds = %read_dtor.i120
  tail call void %dtor.i122(ptr nonnull %103)
  br label %skip_dtor.i115

skip_dtor.i115:                                   ; preds = %call_dtor.i123, %read_dtor.i120, %lookup_desc.i116, %do_free.i112
  tail call void @bucle_pool_free(ptr %hdr.i109)
  br label %bucle_arc_release.exit124

bucle_arc_release.exit124:                        ; preds = %bucle_arc_release.exit107, %skip_dtor.i115
  %hdr.i126 = getelementptr i8, ptr %95, i64 -16
  %rc.i127 = load i64, ptr %hdr.i126, align 4
  %rc1.i128 = add i64 %rc.i127, -1
  store i64 %rc1.i128, ptr %hdr.i126, align 4
  %142 = icmp eq i64 %rc1.i128, 0
  br i1 %142, label %do_free.i129, label %bucle_arc_release.exit141

do_free.i129:                                     ; preds = %bucle_arc_release.exit124
  %tidp.i130 = getelementptr i8, ptr %95, i64 -8
  %tid.i131 = load i32, ptr %tidp.i130, align 4
  %143 = add i32 %tid.i131, -1
  %144 = icmp ult i32 %143, 63
  br i1 %144, label %lookup_desc.i133, label %skip_dtor.i132

lookup_desc.i133:                                 ; preds = %do_free.i129
  %idx.i134 = zext nneg i32 %tid.i131 to i64
  %slot.i135 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i134
  %desc.i136 = load ptr, ptr %slot.i135, align 8
  %145 = icmp eq ptr %desc.i136, null
  br i1 %145, label %skip_dtor.i132, label %read_dtor.i137

read_dtor.i137:                                   ; preds = %lookup_desc.i133
  %dtorp.i138 = getelementptr inbounds nuw i8, ptr %desc.i136, i64 16
  %dtor.i139 = load ptr, ptr %dtorp.i138, align 8
  %146 = icmp eq ptr %dtor.i139, null
  br i1 %146, label %skip_dtor.i132, label %call_dtor.i140

call_dtor.i140:                                   ; preds = %read_dtor.i137
  tail call void %dtor.i139(ptr nonnull %95)
  br label %skip_dtor.i132

skip_dtor.i132:                                   ; preds = %call_dtor.i140, %read_dtor.i137, %lookup_desc.i133, %do_free.i129
  tail call void @bucle_pool_free(ptr %hdr.i126)
  br label %bucle_arc_release.exit141

bucle_arc_release.exit141:                        ; preds = %bucle_arc_release.exit124, %skip_dtor.i132
  %hdr.i143 = getelementptr i8, ptr %81, i64 -16
  %rc.i144 = load i64, ptr %hdr.i143, align 4
  %rc1.i145 = add i64 %rc.i144, -1
  store i64 %rc1.i145, ptr %hdr.i143, align 4
  %147 = icmp eq i64 %rc1.i145, 0
  br i1 %147, label %do_free.i146, label %bucle_arc_release.exit158

do_free.i146:                                     ; preds = %bucle_arc_release.exit141
  %tidp.i147 = getelementptr i8, ptr %81, i64 -8
  %tid.i148 = load i32, ptr %tidp.i147, align 4
  %148 = add i32 %tid.i148, -1
  %149 = icmp ult i32 %148, 63
  br i1 %149, label %lookup_desc.i150, label %skip_dtor.i149

lookup_desc.i150:                                 ; preds = %do_free.i146
  %idx.i151 = zext nneg i32 %tid.i148 to i64
  %slot.i152 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i151
  %desc.i153 = load ptr, ptr %slot.i152, align 8
  %150 = icmp eq ptr %desc.i153, null
  br i1 %150, label %skip_dtor.i149, label %read_dtor.i154

read_dtor.i154:                                   ; preds = %lookup_desc.i150
  %dtorp.i155 = getelementptr inbounds nuw i8, ptr %desc.i153, i64 16
  %dtor.i156 = load ptr, ptr %dtorp.i155, align 8
  %151 = icmp eq ptr %dtor.i156, null
  br i1 %151, label %skip_dtor.i149, label %call_dtor.i157

call_dtor.i157:                                   ; preds = %read_dtor.i154
  tail call void %dtor.i156(ptr nonnull %81)
  br label %skip_dtor.i149

skip_dtor.i149:                                   ; preds = %call_dtor.i157, %read_dtor.i154, %lookup_desc.i150, %do_free.i146
  tail call void @bucle_pool_free(ptr %hdr.i143)
  br label %bucle_arc_release.exit158

bucle_arc_release.exit158:                        ; preds = %bucle_arc_release.exit141, %skip_dtor.i149
  %putchar.i.i = tail call i32 @putchar(i32 107)
  %putchar.i2.i = tail call i32 @putchar(i32 109)
  %putchar.i3.i = tail call i32 @putchar(i32 10)
  %putchar.i159 = tail call i32 @putchar(i32 65)
  %putchar.i160 = tail call i32 @putchar(i32 70)
  %putchar.i161 = tail call i32 @putchar(i32 10)
  %152 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 97)
  %153 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %154 = getelementptr inbounds nuw i8, ptr %153, i64 16
  %155 = load ptr, ptr %154, align 8, !tbaa !20
  store i8 32, ptr %155, align 1
  %156 = load ptr, ptr %154, align 8, !tbaa !20
  %157 = getelementptr inbounds nuw i8, ptr %156, i64 1
  store i8 0, ptr %157, align 1, !tbaa !25
  store i64 1, ptr %153, align 8, !tbaa !26
  %158 = load ptr, ptr %154, align 8, !tbaa !20
  %159 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.59, ptr noundef %158) #31
  %160 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 122)
  %putchar.i162 = tail call i32 @putchar(i32 10)
  %hdr.i164 = getelementptr i8, ptr %153, i64 -16
  %rc.i165 = load i64, ptr %hdr.i164, align 8
  %rc1.i166 = add i64 %rc.i165, -1
  store i64 %rc1.i166, ptr %hdr.i164, align 8
  %161 = icmp eq i64 %rc1.i166, 0
  br i1 %161, label %do_free.i167, label %bucle_arc_release.exit179

do_free.i167:                                     ; preds = %bucle_arc_release.exit158
  %tidp.i168 = getelementptr i8, ptr %153, i64 -8
  %tid.i169 = load i32, ptr %tidp.i168, align 4
  %162 = add i32 %tid.i169, -1
  %163 = icmp ult i32 %162, 63
  br i1 %163, label %lookup_desc.i171, label %skip_dtor.i170

lookup_desc.i171:                                 ; preds = %do_free.i167
  %idx.i172 = zext nneg i32 %tid.i169 to i64
  %slot.i173 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i172
  %desc.i174 = load ptr, ptr %slot.i173, align 8
  %164 = icmp eq ptr %desc.i174, null
  br i1 %164, label %skip_dtor.i170, label %read_dtor.i175

read_dtor.i175:                                   ; preds = %lookup_desc.i171
  %dtorp.i176 = getelementptr inbounds nuw i8, ptr %desc.i174, i64 16
  %dtor.i177 = load ptr, ptr %dtorp.i176, align 8
  %165 = icmp eq ptr %dtor.i177, null
  br i1 %165, label %skip_dtor.i170, label %call_dtor.i178

call_dtor.i178:                                   ; preds = %read_dtor.i175
  tail call void %dtor.i177(ptr nonnull %153)
  br label %skip_dtor.i170

skip_dtor.i170:                                   ; preds = %call_dtor.i178, %read_dtor.i175, %lookup_desc.i171, %do_free.i167
  tail call void @bucle_pool_free(ptr %hdr.i164)
  br label %bucle_arc_release.exit179

bucle_arc_release.exit179:                        ; preds = %bucle_arc_release.exit158, %skip_dtor.i170
  %166 = load i64, ptr @__bucle.src.1.c, align 8
  %167 = icmp eq i64 %166, 113
  br i1 %167, label %if.then0, label %if.merge3

if.then0:                                         ; preds = %bucle_arc_release.exit179
  %168 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 2)
  %169 = getelementptr inbounds nuw i8, ptr %168, i64 16
  %170 = load ptr, ptr %169, align 8, !tbaa !20
  store i16 29029, ptr %170, align 1
  %171 = load ptr, ptr %169, align 8, !tbaa !20
  %172 = getelementptr inbounds nuw i8, ptr %171, i64 2
  store i8 0, ptr %172, align 1, !tbaa !25
  store i64 2, ptr %168, align 8, !tbaa !26
  %173 = load ptr, ptr %169, align 8, !tbaa !20
  %174 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.59, ptr noundef %173) #31
  %putchar.i180 = tail call i32 @putchar(i32 10)
  %hdr.i182 = getelementptr i8, ptr %168, i64 -16
  %rc.i183 = load i64, ptr %hdr.i182, align 8
  %rc1.i184 = add i64 %rc.i183, -1
  store i64 %rc1.i184, ptr %hdr.i182, align 8
  %175 = icmp eq i64 %rc1.i184, 0
  br i1 %175, label %do_free.i185, label %if.merge1

do_free.i185:                                     ; preds = %if.then0
  %tidp.i186 = getelementptr i8, ptr %168, i64 -8
  %tid.i187 = load i32, ptr %tidp.i186, align 4
  %176 = add i32 %tid.i187, -1
  %177 = icmp ult i32 %176, 63
  br i1 %177, label %lookup_desc.i189, label %skip_dtor.i188

lookup_desc.i189:                                 ; preds = %do_free.i185
  %idx.i190 = zext nneg i32 %tid.i187 to i64
  %slot.i191 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i190
  %desc.i192 = load ptr, ptr %slot.i191, align 8
  %178 = icmp eq ptr %desc.i192, null
  br i1 %178, label %skip_dtor.i188, label %read_dtor.i193

read_dtor.i193:                                   ; preds = %lookup_desc.i189
  %dtorp.i194 = getelementptr inbounds nuw i8, ptr %desc.i192, i64 16
  %dtor.i195 = load ptr, ptr %dtorp.i194, align 8
  %179 = icmp eq ptr %dtor.i195, null
  br i1 %179, label %skip_dtor.i188, label %call_dtor.i196

call_dtor.i196:                                   ; preds = %read_dtor.i193
  tail call void %dtor.i195(ptr nonnull %168)
  br label %skip_dtor.i188

skip_dtor.i188:                                   ; preds = %call_dtor.i196, %read_dtor.i193, %lookup_desc.i189, %do_free.i185
  tail call void @bucle_pool_free(ptr %hdr.i182)
  br label %if.merge1

if.merge1:                                        ; preds = %skip_dtor.i188, %if.then0
  %.pr = load i64, ptr @__bucle.src.1.c, align 8
  %180 = icmp eq i64 %.pr, 113
  br i1 %180, label %if.then2, label %if.merge3

if.then2:                                         ; preds = %if.merge1
  %181 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 11)
  %182 = getelementptr inbounds nuw i8, ptr %181, i64 16
  %183 = load ptr, ptr %182, align 8, !tbaa !20
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(11) %183, ptr noundef nonnull align 1 dereferenceable(11) @.str.lit.168, i64 11, i1 false)
  %184 = load ptr, ptr %182, align 8, !tbaa !20
  %185 = getelementptr inbounds nuw i8, ptr %184, i64 11
  store i8 0, ptr %185, align 1, !tbaa !25
  store i64 11, ptr %181, align 8, !tbaa !26
  %186 = load ptr, ptr %182, align 8, !tbaa !20
  %187 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.59, ptr noundef %186) #31
  %putchar.i198 = tail call i32 @putchar(i32 10)
  %hdr.i200 = getelementptr i8, ptr %181, i64 -16
  %rc.i201 = load i64, ptr %hdr.i200, align 8
  %rc1.i202 = add i64 %rc.i201, -1
  store i64 %rc1.i202, ptr %hdr.i200, align 8
  %188 = icmp eq i64 %rc1.i202, 0
  br i1 %188, label %do_free.i203, label %if.merge3

do_free.i203:                                     ; preds = %if.then2
  %tidp.i204 = getelementptr i8, ptr %181, i64 -8
  %tid.i205 = load i32, ptr %tidp.i204, align 4
  %189 = add i32 %tid.i205, -1
  %190 = icmp ult i32 %189, 63
  br i1 %190, label %lookup_desc.i207, label %skip_dtor.i206

lookup_desc.i207:                                 ; preds = %do_free.i203
  %idx.i208 = zext nneg i32 %tid.i205 to i64
  %slot.i209 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i208
  %desc.i210 = load ptr, ptr %slot.i209, align 8
  %191 = icmp eq ptr %desc.i210, null
  br i1 %191, label %skip_dtor.i206, label %read_dtor.i211

read_dtor.i211:                                   ; preds = %lookup_desc.i207
  %dtorp.i212 = getelementptr inbounds nuw i8, ptr %desc.i210, i64 16
  %dtor.i213 = load ptr, ptr %dtorp.i212, align 8
  %192 = icmp eq ptr %dtor.i213, null
  br i1 %192, label %skip_dtor.i206, label %call_dtor.i214

call_dtor.i214:                                   ; preds = %read_dtor.i211
  tail call void %dtor.i213(ptr nonnull %181)
  br label %skip_dtor.i206

skip_dtor.i206:                                   ; preds = %call_dtor.i214, %read_dtor.i211, %lookup_desc.i207, %do_free.i203
  tail call void @bucle_pool_free(ptr %hdr.i200)
  br label %if.merge3

if.merge3:                                        ; preds = %bucle_arc_release.exit179, %skip_dtor.i206, %if.then2, %if.merge1
  %193 = load ptr, ptr @__bucle.src.1.s, align 8
  %194 = icmp eq ptr %193, null
  br i1 %194, label %bucle_string_arc_length.exit217.thread, label %bucle_string_arc_length.exit217

bucle_string_arc_length.exit217:                  ; preds = %if.merge3
  %195 = load i64, ptr %193, align 8, !tbaa !26
  %196 = icmp sgt i64 %195, 0
  br i1 %196, label %bucle_string_view_index.exit, label %bucle_string_arc_length.exit217.thread

bucle_string_arc_length.exit217.thread:           ; preds = %if.merge3, %bucle_string_arc_length.exit217
  %197 = phi i64 [ %195, %bucle_string_arc_length.exit217 ], [ 0, %if.merge3 ]
  tail call fastcc void @string_index_error(i64 noundef 1, i64 noundef %197)
  unreachable

bucle_string_view_index.exit:                     ; preds = %bucle_string_arc_length.exit217
  %198 = getelementptr inbounds nuw i8, ptr %193, i64 16
  %199 = load ptr, ptr %198, align 8, !tbaa !20
  %200 = load i8, ptr %199, align 1, !tbaa !25
  %.not = icmp eq i8 %200, 98
  br i1 %.not, label %if.merge5, label %if.then4

if.then4:                                         ; preds = %bucle_string_view_index.exit
  %201 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 2)
  %202 = getelementptr inbounds nuw i8, ptr %201, i64 16
  %203 = load ptr, ptr %202, align 8, !tbaa !20
  store i16 25966, ptr %203, align 1
  %204 = load ptr, ptr %202, align 8, !tbaa !20
  %205 = getelementptr inbounds nuw i8, ptr %204, i64 2
  store i8 0, ptr %205, align 1, !tbaa !25
  store i64 2, ptr %201, align 8, !tbaa !26
  %206 = load ptr, ptr %202, align 8, !tbaa !20
  %207 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.59, ptr noundef %206) #31
  %putchar.i218 = tail call i32 @putchar(i32 10)
  %hdr.i220 = getelementptr i8, ptr %201, i64 -16
  %rc.i221 = load i64, ptr %hdr.i220, align 8
  %rc1.i222 = add i64 %rc.i221, -1
  store i64 %rc1.i222, ptr %hdr.i220, align 8
  %208 = icmp eq i64 %rc1.i222, 0
  br i1 %208, label %do_free.i223, label %if.merge5

do_free.i223:                                     ; preds = %if.then4
  %tidp.i224 = getelementptr i8, ptr %201, i64 -8
  %tid.i225 = load i32, ptr %tidp.i224, align 4
  %209 = add i32 %tid.i225, -1
  %210 = icmp ult i32 %209, 63
  br i1 %210, label %lookup_desc.i227, label %skip_dtor.i226

lookup_desc.i227:                                 ; preds = %do_free.i223
  %idx.i228 = zext nneg i32 %tid.i225 to i64
  %slot.i229 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i228
  %desc.i230 = load ptr, ptr %slot.i229, align 8
  %211 = icmp eq ptr %desc.i230, null
  br i1 %211, label %skip_dtor.i226, label %read_dtor.i231

read_dtor.i231:                                   ; preds = %lookup_desc.i227
  %dtorp.i232 = getelementptr inbounds nuw i8, ptr %desc.i230, i64 16
  %dtor.i233 = load ptr, ptr %dtorp.i232, align 8
  %212 = icmp eq ptr %dtor.i233, null
  br i1 %212, label %skip_dtor.i226, label %call_dtor.i234

call_dtor.i234:                                   ; preds = %read_dtor.i231
  tail call void %dtor.i233(ptr nonnull %201)
  br label %skip_dtor.i226

skip_dtor.i226:                                   ; preds = %call_dtor.i234, %read_dtor.i231, %lookup_desc.i227, %do_free.i223
  tail call void @bucle_pool_free(ptr %hdr.i220)
  br label %if.merge5

if.merge5:                                        ; preds = %skip_dtor.i226, %if.then4, %bucle_string_view_index.exit
  %213 = load i64, ptr @__bucle.src.1.c, align 8
  %214 = add i64 %213, -98
  %spec.select = icmp ult i64 %214, 25
  br i1 %spec.select, label %if.then8, label %if.merge9

if.then8:                                         ; preds = %if.merge5
  %215 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 5)
  %216 = getelementptr inbounds nuw i8, ptr %215, i64 16
  %217 = load ptr, ptr %216, align 8, !tbaa !20
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(5) %217, ptr noundef nonnull align 1 dereferenceable(5) @.str.lit.191, i64 5, i1 false)
  %218 = load ptr, ptr %216, align 8, !tbaa !20
  %219 = getelementptr inbounds nuw i8, ptr %218, i64 5
  store i8 0, ptr %219, align 1, !tbaa !25
  store i64 5, ptr %215, align 8, !tbaa !26
  %220 = load ptr, ptr %216, align 8, !tbaa !20
  %221 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.59, ptr noundef %220) #31
  %putchar.i236 = tail call i32 @putchar(i32 10)
  %hdr.i238 = getelementptr i8, ptr %215, i64 -16
  %rc.i239 = load i64, ptr %hdr.i238, align 8
  %rc1.i240 = add i64 %rc.i239, -1
  store i64 %rc1.i240, ptr %hdr.i238, align 8
  %222 = icmp eq i64 %rc1.i240, 0
  br i1 %222, label %do_free.i241, label %if.merge9

do_free.i241:                                     ; preds = %if.then8
  %tidp.i242 = getelementptr i8, ptr %215, i64 -8
  %tid.i243 = load i32, ptr %tidp.i242, align 4
  %223 = add i32 %tid.i243, -1
  %224 = icmp ult i32 %223, 63
  br i1 %224, label %lookup_desc.i245, label %skip_dtor.i244

lookup_desc.i245:                                 ; preds = %do_free.i241
  %idx.i246 = zext nneg i32 %tid.i243 to i64
  %slot.i247 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i246
  %desc.i248 = load ptr, ptr %slot.i247, align 8
  %225 = icmp eq ptr %desc.i248, null
  br i1 %225, label %skip_dtor.i244, label %read_dtor.i249

read_dtor.i249:                                   ; preds = %lookup_desc.i245
  %dtorp.i250 = getelementptr inbounds nuw i8, ptr %desc.i248, i64 16
  %dtor.i251 = load ptr, ptr %dtorp.i250, align 8
  %226 = icmp eq ptr %dtor.i251, null
  br i1 %226, label %skip_dtor.i244, label %call_dtor.i252

call_dtor.i252:                                   ; preds = %read_dtor.i249
  tail call void %dtor.i251(ptr nonnull %215)
  br label %skip_dtor.i244

skip_dtor.i244:                                   ; preds = %call_dtor.i252, %read_dtor.i249, %lookup_desc.i245, %do_free.i241
  tail call void @bucle_pool_free(ptr %hdr.i238)
  br label %if.merge9

if.merge9:                                        ; preds = %skip_dtor.i244, %if.then8, %if.merge5
  %227 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 5)
  %228 = getelementptr inbounds nuw i8, ptr %227, i64 16
  %229 = load ptr, ptr %228, align 8, !tbaa !20
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(5) %229, ptr noundef nonnull align 1 dereferenceable(5) @.str.lit.40, i64 5, i1 false)
  %230 = load ptr, ptr %228, align 8, !tbaa !20
  %231 = getelementptr inbounds nuw i8, ptr %230, i64 5
  store i8 0, ptr %231, align 1, !tbaa !25
  store i64 5, ptr %227, align 8, !tbaa !26
  %hdr.i6.i = getelementptr i8, ptr %227, i64 -16
  %rc.i7.i = load i64, ptr %hdr.i6.i, align 8
  %232 = icmp eq i64 %rc.i7.i, 0
  br i1 %232, label %do_free.i11.i, label %__bucle.src.4.kind.exit

case.merge0.sink.split.i:                         ; preds = %call_dtor.i22.i, %read_dtor.i19.i, %lookup_desc.i15.i, %do_free.i11.i
  tail call void @bucle_pool_free(ptr %hdr.i6.i)
  br label %__bucle.src.4.kind.exit

do_free.i11.i:                                    ; preds = %if.merge9
  %tidp.i12.i = getelementptr i8, ptr %227, i64 -8
  %tid.i13.i = load i32, ptr %tidp.i12.i, align 4
  %233 = add i32 %tid.i13.i, -1
  %234 = icmp ult i32 %233, 63
  br i1 %234, label %lookup_desc.i15.i, label %case.merge0.sink.split.i

lookup_desc.i15.i:                                ; preds = %do_free.i11.i
  %idx.i16.i = zext nneg i32 %tid.i13.i to i64
  %slot.i17.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i16.i
  %desc.i18.i = load ptr, ptr %slot.i17.i, align 8
  %235 = icmp eq ptr %desc.i18.i, null
  br i1 %235, label %case.merge0.sink.split.i, label %read_dtor.i19.i

read_dtor.i19.i:                                  ; preds = %lookup_desc.i15.i
  %dtorp.i20.i = getelementptr inbounds nuw i8, ptr %desc.i18.i, i64 16
  %dtor.i21.i = load ptr, ptr %dtorp.i20.i, align 8
  %236 = icmp eq ptr %dtor.i21.i, null
  br i1 %236, label %case.merge0.sink.split.i, label %call_dtor.i22.i

call_dtor.i22.i:                                  ; preds = %read_dtor.i19.i
  tail call void %dtor.i21.i(ptr nonnull %227)
  br label %case.merge0.sink.split.i

__bucle.src.4.kind.exit:                          ; preds = %case.merge0.sink.split.i, %if.merge9
  %237 = load ptr, ptr %228, align 8, !tbaa !20
  %238 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.59, ptr noundef %237) #31
  %239 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %240 = getelementptr inbounds nuw i8, ptr %239, i64 16
  %241 = load ptr, ptr %240, align 8, !tbaa !20
  store i8 32, ptr %241, align 1
  %242 = load ptr, ptr %240, align 8, !tbaa !20
  %243 = getelementptr inbounds nuw i8, ptr %242, i64 1
  store i8 0, ptr %243, align 1, !tbaa !25
  store i64 1, ptr %239, align 8, !tbaa !26
  %244 = load ptr, ptr %240, align 8, !tbaa !20
  %245 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.59, ptr noundef %244) #31
  %246 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 4)
  %247 = getelementptr inbounds nuw i8, ptr %246, i64 16
  %248 = load ptr, ptr %247, align 8, !tbaa !20
  store i32 1869768058, ptr %248, align 1
  %249 = load ptr, ptr %247, align 8, !tbaa !20
  %250 = getelementptr inbounds nuw i8, ptr %249, i64 4
  store i8 0, ptr %250, align 1, !tbaa !25
  store i64 4, ptr %246, align 8, !tbaa !26
  %hdr.i24.i = getelementptr i8, ptr %246, i64 -16
  %rc.i25.i = load i64, ptr %hdr.i24.i, align 8
  %251 = icmp eq i64 %rc.i25.i, 0
  br i1 %251, label %do_free.i29.i, label %__bucle.src.4.kind.exit255

case.merge0.sink.split.i254:                      ; preds = %call_dtor.i40.i, %read_dtor.i37.i, %lookup_desc.i33.i, %do_free.i29.i
  tail call void @bucle_pool_free(ptr %hdr.i24.i)
  br label %__bucle.src.4.kind.exit255

do_free.i29.i:                                    ; preds = %__bucle.src.4.kind.exit
  %tidp.i30.i = getelementptr i8, ptr %246, i64 -8
  %tid.i31.i = load i32, ptr %tidp.i30.i, align 4
  %252 = add i32 %tid.i31.i, -1
  %253 = icmp ult i32 %252, 63
  br i1 %253, label %lookup_desc.i33.i, label %case.merge0.sink.split.i254

lookup_desc.i33.i:                                ; preds = %do_free.i29.i
  %idx.i34.i = zext nneg i32 %tid.i31.i to i64
  %slot.i35.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i34.i
  %desc.i36.i = load ptr, ptr %slot.i35.i, align 8
  %254 = icmp eq ptr %desc.i36.i, null
  br i1 %254, label %case.merge0.sink.split.i254, label %read_dtor.i37.i

read_dtor.i37.i:                                  ; preds = %lookup_desc.i33.i
  %dtorp.i38.i = getelementptr inbounds nuw i8, ptr %desc.i36.i, i64 16
  %dtor.i39.i = load ptr, ptr %dtorp.i38.i, align 8
  %255 = icmp eq ptr %dtor.i39.i, null
  br i1 %255, label %case.merge0.sink.split.i254, label %call_dtor.i40.i

call_dtor.i40.i:                                  ; preds = %read_dtor.i37.i
  tail call void %dtor.i39.i(ptr nonnull %246)
  br label %case.merge0.sink.split.i254

__bucle.src.4.kind.exit255:                       ; preds = %case.merge0.sink.split.i254, %__bucle.src.4.kind.exit
  %256 = load ptr, ptr %247, align 8, !tbaa !20
  %257 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.59, ptr noundef %256) #31
  %258 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %259 = getelementptr inbounds nuw i8, ptr %258, i64 16
  %260 = load ptr, ptr %259, align 8, !tbaa !20
  store i8 32, ptr %260, align 1
  %261 = load ptr, ptr %259, align 8, !tbaa !20
  %262 = getelementptr inbounds nuw i8, ptr %261, i64 1
  store i8 0, ptr %262, align 1, !tbaa !25
  store i64 1, ptr %258, align 8, !tbaa !26
  %263 = load ptr, ptr %259, align 8, !tbaa !20
  %264 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.59, ptr noundef %263) #31
  %265 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 5)
  %266 = getelementptr inbounds nuw i8, ptr %265, i64 16
  %267 = load ptr, ptr %266, align 8, !tbaa !20
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(5) %267, ptr noundef nonnull align 1 dereferenceable(5) @.str.lit.50, i64 5, i1 false)
  %268 = load ptr, ptr %266, align 8, !tbaa !20
  %269 = getelementptr inbounds nuw i8, ptr %268, i64 5
  store i8 0, ptr %269, align 1, !tbaa !25
  store i64 5, ptr %265, align 8, !tbaa !26
  %hdr.i.i256 = getelementptr i8, ptr %265, i64 -16
  %rc.i.i257 = load i64, ptr %hdr.i.i256, align 8
  %270 = icmp eq i64 %rc.i.i257, 0
  br i1 %270, label %do_free.i.i258, label %__bucle.src.4.kind.exit270

case.merge0.sink.split.i261:                      ; preds = %call_dtor.i.i269, %read_dtor.i.i266, %lookup_desc.i.i262, %do_free.i.i258
  tail call void @bucle_pool_free(ptr %hdr.i.i256)
  br label %__bucle.src.4.kind.exit270

do_free.i.i258:                                   ; preds = %__bucle.src.4.kind.exit255
  %tidp.i.i259 = getelementptr i8, ptr %265, i64 -8
  %tid.i.i260 = load i32, ptr %tidp.i.i259, align 4
  %271 = add i32 %tid.i.i260, -1
  %272 = icmp ult i32 %271, 63
  br i1 %272, label %lookup_desc.i.i262, label %case.merge0.sink.split.i261

lookup_desc.i.i262:                               ; preds = %do_free.i.i258
  %idx.i.i263 = zext nneg i32 %tid.i.i260 to i64
  %slot.i.i264 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i263
  %desc.i.i265 = load ptr, ptr %slot.i.i264, align 8
  %273 = icmp eq ptr %desc.i.i265, null
  br i1 %273, label %case.merge0.sink.split.i261, label %read_dtor.i.i266

read_dtor.i.i266:                                 ; preds = %lookup_desc.i.i262
  %dtorp.i.i267 = getelementptr inbounds nuw i8, ptr %desc.i.i265, i64 16
  %dtor.i.i268 = load ptr, ptr %dtorp.i.i267, align 8
  %274 = icmp eq ptr %dtor.i.i268, null
  br i1 %274, label %case.merge0.sink.split.i261, label %call_dtor.i.i269

call_dtor.i.i269:                                 ; preds = %read_dtor.i.i266
  tail call void %dtor.i.i268(ptr nonnull %265)
  br label %case.merge0.sink.split.i261

__bucle.src.4.kind.exit270:                       ; preds = %case.merge0.sink.split.i261, %__bucle.src.4.kind.exit255
  %275 = load ptr, ptr %266, align 8, !tbaa !20
  %276 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.59, ptr noundef %275) #31
  %putchar.i271 = tail call i32 @putchar(i32 10)
  %rc.i274 = load i64, ptr %hdr.i.i256, align 8
  %rc1.i275 = add i64 %rc.i274, -1
  store i64 %rc1.i275, ptr %hdr.i.i256, align 8
  %277 = icmp eq i64 %rc1.i275, 0
  br i1 %277, label %do_free.i276, label %bucle_arc_release.exit288

do_free.i276:                                     ; preds = %__bucle.src.4.kind.exit270
  %tidp.i277 = getelementptr i8, ptr %265, i64 -8
  %tid.i278 = load i32, ptr %tidp.i277, align 4
  %278 = add i32 %tid.i278, -1
  %279 = icmp ult i32 %278, 63
  br i1 %279, label %lookup_desc.i280, label %skip_dtor.i279

lookup_desc.i280:                                 ; preds = %do_free.i276
  %idx.i281 = zext nneg i32 %tid.i278 to i64
  %slot.i282 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i281
  %desc.i283 = load ptr, ptr %slot.i282, align 8
  %280 = icmp eq ptr %desc.i283, null
  br i1 %280, label %skip_dtor.i279, label %read_dtor.i284

read_dtor.i284:                                   ; preds = %lookup_desc.i280
  %dtorp.i285 = getelementptr inbounds nuw i8, ptr %desc.i283, i64 16
  %dtor.i286 = load ptr, ptr %dtorp.i285, align 8
  %281 = icmp eq ptr %dtor.i286, null
  br i1 %281, label %skip_dtor.i279, label %call_dtor.i287

call_dtor.i287:                                   ; preds = %read_dtor.i284
  tail call void %dtor.i286(ptr nonnull %265)
  br label %skip_dtor.i279

skip_dtor.i279:                                   ; preds = %call_dtor.i287, %read_dtor.i284, %lookup_desc.i280, %do_free.i276
  tail call void @bucle_pool_free(ptr %hdr.i.i256)
  br label %bucle_arc_release.exit288

bucle_arc_release.exit288:                        ; preds = %__bucle.src.4.kind.exit270, %skip_dtor.i279
  %hdr.i290 = getelementptr i8, ptr %258, i64 -16
  %rc.i291 = load i64, ptr %hdr.i290, align 4
  %rc1.i292 = add i64 %rc.i291, -1
  store i64 %rc1.i292, ptr %hdr.i290, align 4
  %282 = icmp eq i64 %rc1.i292, 0
  br i1 %282, label %do_free.i293, label %bucle_arc_release.exit305

do_free.i293:                                     ; preds = %bucle_arc_release.exit288
  %tidp.i294 = getelementptr i8, ptr %258, i64 -8
  %tid.i295 = load i32, ptr %tidp.i294, align 4
  %283 = add i32 %tid.i295, -1
  %284 = icmp ult i32 %283, 63
  br i1 %284, label %lookup_desc.i297, label %skip_dtor.i296

lookup_desc.i297:                                 ; preds = %do_free.i293
  %idx.i298 = zext nneg i32 %tid.i295 to i64
  %slot.i299 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i298
  %desc.i300 = load ptr, ptr %slot.i299, align 8
  %285 = icmp eq ptr %desc.i300, null
  br i1 %285, label %skip_dtor.i296, label %read_dtor.i301

read_dtor.i301:                                   ; preds = %lookup_desc.i297
  %dtorp.i302 = getelementptr inbounds nuw i8, ptr %desc.i300, i64 16
  %dtor.i303 = load ptr, ptr %dtorp.i302, align 8
  %286 = icmp eq ptr %dtor.i303, null
  br i1 %286, label %skip_dtor.i296, label %call_dtor.i304

call_dtor.i304:                                   ; preds = %read_dtor.i301
  tail call void %dtor.i303(ptr nonnull %258)
  br label %skip_dtor.i296

skip_dtor.i296:                                   ; preds = %call_dtor.i304, %read_dtor.i301, %lookup_desc.i297, %do_free.i293
  tail call void @bucle_pool_free(ptr %hdr.i290)
  br label %bucle_arc_release.exit305

bucle_arc_release.exit305:                        ; preds = %bucle_arc_release.exit288, %skip_dtor.i296
  %rc.i308 = load i64, ptr %hdr.i24.i, align 4
  %rc1.i309 = add i64 %rc.i308, -1
  store i64 %rc1.i309, ptr %hdr.i24.i, align 4
  %287 = icmp eq i64 %rc1.i309, 0
  br i1 %287, label %do_free.i310, label %bucle_arc_release.exit322

do_free.i310:                                     ; preds = %bucle_arc_release.exit305
  %tidp.i311 = getelementptr i8, ptr %246, i64 -8
  %tid.i312 = load i32, ptr %tidp.i311, align 4
  %288 = add i32 %tid.i312, -1
  %289 = icmp ult i32 %288, 63
  br i1 %289, label %lookup_desc.i314, label %skip_dtor.i313

lookup_desc.i314:                                 ; preds = %do_free.i310
  %idx.i315 = zext nneg i32 %tid.i312 to i64
  %slot.i316 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i315
  %desc.i317 = load ptr, ptr %slot.i316, align 8
  %290 = icmp eq ptr %desc.i317, null
  br i1 %290, label %skip_dtor.i313, label %read_dtor.i318

read_dtor.i318:                                   ; preds = %lookup_desc.i314
  %dtorp.i319 = getelementptr inbounds nuw i8, ptr %desc.i317, i64 16
  %dtor.i320 = load ptr, ptr %dtorp.i319, align 8
  %291 = icmp eq ptr %dtor.i320, null
  br i1 %291, label %skip_dtor.i313, label %call_dtor.i321

call_dtor.i321:                                   ; preds = %read_dtor.i318
  tail call void %dtor.i320(ptr nonnull %246)
  br label %skip_dtor.i313

skip_dtor.i313:                                   ; preds = %call_dtor.i321, %read_dtor.i318, %lookup_desc.i314, %do_free.i310
  tail call void @bucle_pool_free(ptr %hdr.i24.i)
  br label %bucle_arc_release.exit322

bucle_arc_release.exit322:                        ; preds = %bucle_arc_release.exit305, %skip_dtor.i313
  %hdr.i324 = getelementptr i8, ptr %239, i64 -16
  %rc.i325 = load i64, ptr %hdr.i324, align 4
  %rc1.i326 = add i64 %rc.i325, -1
  store i64 %rc1.i326, ptr %hdr.i324, align 4
  %292 = icmp eq i64 %rc1.i326, 0
  br i1 %292, label %do_free.i327, label %bucle_arc_release.exit339

do_free.i327:                                     ; preds = %bucle_arc_release.exit322
  %tidp.i328 = getelementptr i8, ptr %239, i64 -8
  %tid.i329 = load i32, ptr %tidp.i328, align 4
  %293 = add i32 %tid.i329, -1
  %294 = icmp ult i32 %293, 63
  br i1 %294, label %lookup_desc.i331, label %skip_dtor.i330

lookup_desc.i331:                                 ; preds = %do_free.i327
  %idx.i332 = zext nneg i32 %tid.i329 to i64
  %slot.i333 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i332
  %desc.i334 = load ptr, ptr %slot.i333, align 8
  %295 = icmp eq ptr %desc.i334, null
  br i1 %295, label %skip_dtor.i330, label %read_dtor.i335

read_dtor.i335:                                   ; preds = %lookup_desc.i331
  %dtorp.i336 = getelementptr inbounds nuw i8, ptr %desc.i334, i64 16
  %dtor.i337 = load ptr, ptr %dtorp.i336, align 8
  %296 = icmp eq ptr %dtor.i337, null
  br i1 %296, label %skip_dtor.i330, label %call_dtor.i338

call_dtor.i338:                                   ; preds = %read_dtor.i335
  tail call void %dtor.i337(ptr nonnull %239)
  br label %skip_dtor.i330

skip_dtor.i330:                                   ; preds = %call_dtor.i338, %read_dtor.i335, %lookup_desc.i331, %do_free.i327
  tail call void @bucle_pool_free(ptr %hdr.i324)
  br label %bucle_arc_release.exit339

bucle_arc_release.exit339:                        ; preds = %bucle_arc_release.exit322, %skip_dtor.i330
  %rc.i342 = load i64, ptr %hdr.i6.i, align 4
  %rc1.i343 = add i64 %rc.i342, -1
  store i64 %rc1.i343, ptr %hdr.i6.i, align 4
  %297 = icmp eq i64 %rc1.i343, 0
  br i1 %297, label %do_free.i344, label %bucle_arc_release.exit356

do_free.i344:                                     ; preds = %bucle_arc_release.exit339
  %tidp.i345 = getelementptr i8, ptr %227, i64 -8
  %tid.i346 = load i32, ptr %tidp.i345, align 4
  %298 = add i32 %tid.i346, -1
  %299 = icmp ult i32 %298, 63
  br i1 %299, label %lookup_desc.i348, label %skip_dtor.i347

lookup_desc.i348:                                 ; preds = %do_free.i344
  %idx.i349 = zext nneg i32 %tid.i346 to i64
  %slot.i350 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i349
  %desc.i351 = load ptr, ptr %slot.i350, align 8
  %300 = icmp eq ptr %desc.i351, null
  br i1 %300, label %skip_dtor.i347, label %read_dtor.i352

read_dtor.i352:                                   ; preds = %lookup_desc.i348
  %dtorp.i353 = getelementptr inbounds nuw i8, ptr %desc.i351, i64 16
  %dtor.i354 = load ptr, ptr %dtorp.i353, align 8
  %301 = icmp eq ptr %dtor.i354, null
  br i1 %301, label %skip_dtor.i347, label %call_dtor.i355

call_dtor.i355:                                   ; preds = %read_dtor.i352
  tail call void %dtor.i354(ptr nonnull %227)
  br label %skip_dtor.i347

skip_dtor.i347:                                   ; preds = %call_dtor.i355, %read_dtor.i352, %lookup_desc.i348, %do_free.i344
  tail call void @bucle_pool_free(ptr %hdr.i6.i)
  br label %bucle_arc_release.exit356

bucle_arc_release.exit356:                        ; preds = %bucle_arc_release.exit339, %skip_dtor.i347
  store i64 97, ptr @__bucle.src.1.c, align 8
  br label %for.body11

for.body11:                                       ; preds = %bucle_arc_release.exit356, %for.body11
  %storemerge755 = phi i64 [ 97, %bucle_arc_release.exit356 ], [ %304, %for.body11 ]
  %302 = trunc i64 %storemerge755 to i32
  %putchar.i357 = tail call i32 @putchar(i32 %302)
  %303 = load i64, ptr @__bucle.src.1.c, align 8
  %304 = add i64 %303, 1
  store i64 %304, ptr @__bucle.src.1.c, align 8
  %305 = icmp slt i64 %304, 102
  br i1 %305, label %for.body11, label %for.exit13

for.exit13:                                       ; preds = %for.body11
  %putchar.i358 = tail call i32 @putchar(i32 10)
  store i64 99, ptr @__bucle.src.1.c, align 8
  br label %for.body15

for.body15:                                       ; preds = %for.exit13, %for.body15
  %storemerge7756 = phi i64 [ 99, %for.exit13 ], [ %308, %for.body15 ]
  %306 = trunc i64 %storemerge7756 to i32
  %putchar.i359 = tail call i32 @putchar(i32 %306)
  %307 = load i64, ptr @__bucle.src.1.c, align 8
  %308 = add i64 %307, -1
  store i64 %308, ptr @__bucle.src.1.c, align 8
  %309 = icmp sgt i64 %308, 96
  br i1 %309, label %for.body15, label %for.exit17

for.exit17:                                       ; preds = %for.body15
  %putchar.i360 = tail call i32 @putchar(i32 10)
  store i64 0, ptr @__bucle.src.7.letters, align 16
  store i64 360288511355518976, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.7.letters, i64 8), align 8
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) getelementptr inbounds nuw (i8, ptr @__bucle.src.7.letters, i64 16), i8 0, i64 16, i1 false)
  %310 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.str.4.59, ptr nonnull @.str.true)
  %311 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %312 = getelementptr inbounds nuw i8, ptr %311, i64 16
  %313 = load ptr, ptr %312, align 8, !tbaa !20
  store i8 32, ptr %313, align 1
  %314 = load ptr, ptr %312, align 8, !tbaa !20
  %315 = getelementptr inbounds nuw i8, ptr %314, i64 1
  store i8 0, ptr %315, align 1, !tbaa !25
  store i64 1, ptr %311, align 8, !tbaa !26
  %316 = load ptr, ptr %312, align 8, !tbaa !20
  %317 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.59, ptr noundef %316) #31
  %318 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.7.letters, i64 8), align 8
  %319 = and i64 %318, 144115188075855872
  %.not753 = icmp eq i64 %319, 0
  %320 = select i1 %.not753, ptr @.str.false, ptr @.str.true
  %321 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.str.4.59, ptr nonnull %320)
  %322 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %323 = getelementptr inbounds nuw i8, ptr %322, i64 16
  %324 = load ptr, ptr %323, align 8, !tbaa !20
  store i8 32, ptr %324, align 1
  %325 = load ptr, ptr %323, align 8, !tbaa !20
  %326 = getelementptr inbounds nuw i8, ptr %325, i64 1
  store i8 0, ptr %326, align 1, !tbaa !25
  store i64 1, ptr %322, align 8, !tbaa !26
  %327 = load ptr, ptr %323, align 8, !tbaa !20
  %328 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.59, ptr noundef %327) #31
  %329 = load ptr, ptr @__bucle.src.1.s, align 8
  %330 = icmp eq ptr %329, null
  br i1 %330, label %bucle_string_arc_length.exit362.thread, label %bucle_string_arc_length.exit362

bucle_string_arc_length.exit362:                  ; preds = %for.exit17
  %331 = load i64, ptr %329, align 8, !tbaa !26
  %332 = icmp sgt i64 %331, 0
  br i1 %332, label %bucle_string_view_index.exit363, label %bucle_string_arc_length.exit362.thread

bucle_string_arc_length.exit362.thread:           ; preds = %for.exit17, %bucle_string_arc_length.exit362
  %333 = phi i64 [ %331, %bucle_string_arc_length.exit362 ], [ 0, %for.exit17 ]
  tail call fastcc void @string_index_error(i64 noundef 1, i64 noundef %333)
  unreachable

bucle_string_view_index.exit363:                  ; preds = %bucle_string_arc_length.exit362
  %334 = getelementptr inbounds nuw i8, ptr %329, i64 16
  %335 = load ptr, ptr %334, align 8, !tbaa !20
  %336 = load i8, ptr %335, align 1, !tbaa !25
  %337 = alloca [4 x i64], align 8
  %338 = getelementptr inbounds nuw i8, ptr %337, i64 8
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(32) %337, i8 0, i64 32, i1 false)
  store i64 60129542144, ptr %338, align 8, !tbaa !27
  %339 = zext i8 %336 to i64
  %340 = lshr i64 %339, 6
  %341 = and i64 %339, 63
  %342 = getelementptr inbounds nuw i64, ptr %337, i64 %340
  %343 = load i64, ptr %342, align 8
  %344 = shl nuw i64 1, %341
  %345 = and i64 %343, %344
  %.not754 = icmp eq i64 %345, 0
  %346 = select i1 %.not754, ptr @.str.false, ptr @.str.true
  %347 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.str.4.59, ptr nonnull %346)
  %putchar.i366 = tail call i32 @putchar(i32 10)
  %hdr.i368 = getelementptr i8, ptr %322, i64 -16
  %rc.i369 = load i64, ptr %hdr.i368, align 4
  %rc1.i370 = add i64 %rc.i369, -1
  store i64 %rc1.i370, ptr %hdr.i368, align 4
  %348 = icmp eq i64 %rc1.i370, 0
  br i1 %348, label %do_free.i371, label %bucle_arc_release.exit383

do_free.i371:                                     ; preds = %bucle_string_view_index.exit363
  %tidp.i372 = getelementptr i8, ptr %322, i64 -8
  %tid.i373 = load i32, ptr %tidp.i372, align 4
  %349 = add i32 %tid.i373, -1
  %350 = icmp ult i32 %349, 63
  br i1 %350, label %lookup_desc.i375, label %skip_dtor.i374

lookup_desc.i375:                                 ; preds = %do_free.i371
  %idx.i376 = zext nneg i32 %tid.i373 to i64
  %slot.i377 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i376
  %desc.i378 = load ptr, ptr %slot.i377, align 8
  %351 = icmp eq ptr %desc.i378, null
  br i1 %351, label %skip_dtor.i374, label %read_dtor.i379

read_dtor.i379:                                   ; preds = %lookup_desc.i375
  %dtorp.i380 = getelementptr inbounds nuw i8, ptr %desc.i378, i64 16
  %dtor.i381 = load ptr, ptr %dtorp.i380, align 8
  %352 = icmp eq ptr %dtor.i381, null
  br i1 %352, label %skip_dtor.i374, label %call_dtor.i382

call_dtor.i382:                                   ; preds = %read_dtor.i379
  tail call void %dtor.i381(ptr nonnull %322)
  br label %skip_dtor.i374

skip_dtor.i374:                                   ; preds = %call_dtor.i382, %read_dtor.i379, %lookup_desc.i375, %do_free.i371
  tail call void @bucle_pool_free(ptr %hdr.i368)
  br label %bucle_arc_release.exit383

bucle_arc_release.exit383:                        ; preds = %bucle_string_view_index.exit363, %skip_dtor.i374
  %hdr.i385 = getelementptr i8, ptr %311, i64 -16
  %rc.i386 = load i64, ptr %hdr.i385, align 4
  %rc1.i387 = add i64 %rc.i386, -1
  store i64 %rc1.i387, ptr %hdr.i385, align 4
  %353 = icmp eq i64 %rc1.i387, 0
  br i1 %353, label %do_free.i388, label %bucle_arc_release.exit400

do_free.i388:                                     ; preds = %bucle_arc_release.exit383
  %tidp.i389 = getelementptr i8, ptr %311, i64 -8
  %tid.i390 = load i32, ptr %tidp.i389, align 4
  %354 = add i32 %tid.i390, -1
  %355 = icmp ult i32 %354, 63
  br i1 %355, label %lookup_desc.i392, label %skip_dtor.i391

lookup_desc.i392:                                 ; preds = %do_free.i388
  %idx.i393 = zext nneg i32 %tid.i390 to i64
  %slot.i394 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i393
  %desc.i395 = load ptr, ptr %slot.i394, align 8
  %356 = icmp eq ptr %desc.i395, null
  br i1 %356, label %skip_dtor.i391, label %read_dtor.i396

read_dtor.i396:                                   ; preds = %lookup_desc.i392
  %dtorp.i397 = getelementptr inbounds nuw i8, ptr %desc.i395, i64 16
  %dtor.i398 = load ptr, ptr %dtorp.i397, align 8
  %357 = icmp eq ptr %dtor.i398, null
  br i1 %357, label %skip_dtor.i391, label %call_dtor.i399

call_dtor.i399:                                   ; preds = %read_dtor.i396
  tail call void %dtor.i398(ptr nonnull %311)
  br label %skip_dtor.i391

skip_dtor.i391:                                   ; preds = %call_dtor.i399, %read_dtor.i396, %lookup_desc.i392, %do_free.i388
  tail call void @bucle_pool_free(ptr %hdr.i385)
  br label %bucle_arc_release.exit400

bucle_arc_release.exit400:                        ; preds = %bucle_arc_release.exit383, %skip_dtor.i391
  store i64 0, ptr @__bucle.src.1.i, align 8
  br label %for.body19

for.body19:                                       ; preds = %if.merge23.1, %bucle_arc_release.exit400
  %358 = phi i64 [ 0, %bucle_arc_release.exit400 ], [ %655, %if.merge23.1 ]
  %storemerge8757 = phi i64 [ 97, %bucle_arc_release.exit400 ], [ %656, %if.merge23.1 ]
  %359 = lshr i64 %storemerge8757, 6
  %360 = and i64 %storemerge8757, 63
  %361 = getelementptr inbounds nuw i64, ptr @__bucle.src.7.letters, i64 %359
  %362 = load i64, ptr %361, align 8
  %363 = shl nuw i64 1, %360
  %364 = and i64 %363, %362
  %.not9 = icmp eq i64 %364, 0
  br i1 %.not9, label %if.merge23, label %if.then22

for.exit21:                                       ; preds = %if.merge23.1
  store i64 123, ptr @__bucle.src.1.c, align 8
  %365 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %655)
  %putchar.i401 = tail call i32 @putchar(i32 10)
  store i64 122, ptr @__bucle.src.1.c, align 8
  %366 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %367 = getelementptr inbounds nuw i8, ptr %366, i64 16
  %368 = load ptr, ptr %367, align 8, !tbaa !20
  store i8 120, ptr %368, align 1
  %369 = load ptr, ptr %367, align 8, !tbaa !20
  %370 = getelementptr inbounds nuw i8, ptr %369, i64 1
  store i8 0, ptr %370, align 1, !tbaa !25
  store i64 1, ptr %366, align 8, !tbaa !26
  %hdr.i402 = getelementptr i8, ptr %366, i64 -16
  %rc.i403 = load i64, ptr %hdr.i402, align 8
  %371 = add i64 %rc.i403, 1
  store i64 %371, ptr %hdr.i402, align 8
  %372 = load ptr, ptr @__bucle.src.1.s, align 8
  %373 = icmp eq ptr %372, null
  br i1 %373, label %bucle_arc_release.exit420, label %do_release.i404

do_release.i404:                                  ; preds = %for.exit21
  %hdr.i405 = getelementptr i8, ptr %372, i64 -16
  %rc.i406 = load i64, ptr %hdr.i405, align 4
  %rc1.i407 = add i64 %rc.i406, -1
  store i64 %rc1.i407, ptr %hdr.i405, align 4
  %374 = icmp eq i64 %rc1.i407, 0
  br i1 %374, label %do_free.i408, label %bucle_arc_release.exit420

do_free.i408:                                     ; preds = %do_release.i404
  %tidp.i409 = getelementptr i8, ptr %372, i64 -8
  %tid.i410 = load i32, ptr %tidp.i409, align 4
  %375 = add i32 %tid.i410, -1
  %376 = icmp ult i32 %375, 63
  br i1 %376, label %lookup_desc.i412, label %skip_dtor.i411

lookup_desc.i412:                                 ; preds = %do_free.i408
  %idx.i413 = zext nneg i32 %tid.i410 to i64
  %slot.i414 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i413
  %desc.i415 = load ptr, ptr %slot.i414, align 8
  %377 = icmp eq ptr %desc.i415, null
  br i1 %377, label %skip_dtor.i411, label %read_dtor.i416

read_dtor.i416:                                   ; preds = %lookup_desc.i412
  %dtorp.i417 = getelementptr inbounds nuw i8, ptr %desc.i415, i64 16
  %dtor.i418 = load ptr, ptr %dtorp.i417, align 8
  %378 = icmp eq ptr %dtor.i418, null
  br i1 %378, label %skip_dtor.i411, label %call_dtor.i419

call_dtor.i419:                                   ; preds = %read_dtor.i416
  tail call void %dtor.i418(ptr nonnull %372)
  br label %skip_dtor.i411

skip_dtor.i411:                                   ; preds = %call_dtor.i419, %read_dtor.i416, %lookup_desc.i412, %do_free.i408
  tail call void @bucle_pool_free(ptr %hdr.i405)
  br label %bucle_arc_release.exit420

bucle_arc_release.exit420:                        ; preds = %for.exit21, %do_release.i404, %skip_dtor.i411
  store ptr %366, ptr @__bucle.src.1.s, align 8
  %rc.i423 = load i64, ptr %hdr.i402, align 4
  %rc1.i424 = add i64 %rc.i423, -1
  store i64 %rc1.i424, ptr %hdr.i402, align 4
  %379 = icmp eq i64 %rc1.i424, 0
  br i1 %379, label %do_free.i425, label %bucle_arc_release.exit437

do_free.i425:                                     ; preds = %bucle_arc_release.exit420
  %tidp.i426 = getelementptr i8, ptr %366, i64 -8
  %tid.i427 = load i32, ptr %tidp.i426, align 4
  %380 = add i32 %tid.i427, -1
  %381 = icmp ult i32 %380, 63
  br i1 %381, label %lookup_desc.i429, label %skip_dtor.i428

lookup_desc.i429:                                 ; preds = %do_free.i425
  %idx.i430 = zext nneg i32 %tid.i427 to i64
  %slot.i431 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i430
  %desc.i432 = load ptr, ptr %slot.i431, align 8
  %382 = icmp eq ptr %desc.i432, null
  br i1 %382, label %skip_dtor.i428, label %read_dtor.i433

read_dtor.i433:                                   ; preds = %lookup_desc.i429
  %dtorp.i434 = getelementptr inbounds nuw i8, ptr %desc.i432, i64 16
  %dtor.i435 = load ptr, ptr %dtorp.i434, align 8
  %383 = icmp eq ptr %dtor.i435, null
  br i1 %383, label %skip_dtor.i428, label %call_dtor.i436

call_dtor.i436:                                   ; preds = %read_dtor.i433
  tail call void %dtor.i435(ptr nonnull %366)
  br label %skip_dtor.i428

skip_dtor.i428:                                   ; preds = %call_dtor.i436, %read_dtor.i433, %lookup_desc.i429, %do_free.i425
  tail call void @bucle_pool_free(ptr %hdr.i402)
  br label %bucle_arc_release.exit437

bucle_arc_release.exit437:                        ; preds = %bucle_arc_release.exit420, %skip_dtor.i428
  %384 = load ptr, ptr @__bucle.src.1.s, align 8
  %385 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %386 = getelementptr inbounds nuw i8, ptr %385, i64 16
  %387 = load ptr, ptr %386, align 8, !tbaa !20
  store i8 121, ptr %387, align 1
  %388 = load ptr, ptr %386, align 8, !tbaa !20
  %389 = getelementptr inbounds nuw i8, ptr %388, i64 1
  store i8 0, ptr %389, align 1, !tbaa !25
  store i64 1, ptr %385, align 8, !tbaa !26
  %390 = icmp eq ptr %384, null
  br i1 %390, label %.thread, label %392

.thread:                                          ; preds = %bucle_arc_release.exit437
  %391 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  br label %pascal_string_concat.exit

392:                                              ; preds = %bucle_arc_release.exit437
  %393 = load i64, ptr %384, align 8, !tbaa !26
  %394 = add i64 %393, 1
  %395 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %394)
  %396 = getelementptr inbounds nuw i8, ptr %384, i64 16
  %397 = load ptr, ptr %396, align 8, !tbaa !20
  br label %pascal_string_concat.exit

pascal_string_concat.exit:                        ; preds = %.thread, %392
  %398 = phi ptr [ %395, %392 ], [ %391, %.thread ]
  %399 = phi i64 [ %394, %392 ], [ 1, %.thread ]
  %400 = phi i64 [ %393, %392 ], [ 0, %.thread ]
  %401 = phi ptr [ %397, %392 ], [ @kPascalEmptyStringData, %.thread ]
  %402 = getelementptr inbounds nuw i8, ptr %398, i64 16
  %403 = load ptr, ptr %402, align 8, !tbaa !20
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %403, ptr align 1 %401, i64 %400, i1 false)
  %404 = load ptr, ptr %402, align 8, !tbaa !20
  %405 = load ptr, ptr %386, align 8, !tbaa !20
  %406 = getelementptr inbounds i8, ptr %404, i64 %400
  %407 = load i8, ptr %405, align 1
  store i8 %407, ptr %406, align 1
  %408 = load ptr, ptr %402, align 8, !tbaa !20
  %409 = getelementptr inbounds i8, ptr %408, i64 %399
  store i8 0, ptr %409, align 1, !tbaa !25
  store i64 %399, ptr %398, align 8, !tbaa !26
  %410 = load i64, ptr @__bucle.src.1.c, align 8
  %411 = trunc i64 %410 to i8
  %412 = load ptr, ptr %402, align 8, !tbaa !20
  %413 = add i64 %399, 1
  %414 = add i64 %399, 2
  %415 = icmp slt i64 %414, 0
  br i1 %415, label %416, label %417

416:                                              ; preds = %pascal_string_concat.exit
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.25, i64 noundef %414) #31
  unreachable

417:                                              ; preds = %pascal_string_concat.exit
  %418 = tail call i64 @llvm.umax.i64(i64 %414, i64 1)
  %419 = tail call ptr @bucle_pool_malloc(i64 noundef %418) #32
  %420 = icmp eq ptr %419, null
  br i1 %420, label %421, label %bucle_string_view_concat.exit

421:                                              ; preds = %417
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.25) #31
  unreachable

bucle_string_view_concat.exit:                    ; preds = %417
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %419, ptr readonly align 1 %412, i64 %399, i1 false)
  %422 = getelementptr inbounds i8, ptr %419, i64 %399
  store i8 %411, ptr %422, align 1
  %423 = getelementptr inbounds i8, ptr %419, i64 %413
  store i8 0, ptr %423, align 1, !tbaa !25
  %424 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %413)
  %425 = getelementptr inbounds nuw i8, ptr %424, i64 16
  %426 = load ptr, ptr %425, align 8, !tbaa !20
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %426, ptr nonnull readonly align 1 %419, i64 %413, i1 false)
  %427 = load ptr, ptr %425, align 8, !tbaa !20
  %428 = getelementptr inbounds i8, ptr %427, i64 %413
  store i8 0, ptr %428, align 1, !tbaa !25
  store i64 %413, ptr %424, align 8, !tbaa !26
  tail call void @bucle_pool_free(ptr noundef nonnull %419)
  %hdr.i438 = getelementptr i8, ptr %424, i64 -16
  %rc.i439 = load i64, ptr %hdr.i438, align 8
  %429 = add i64 %rc.i439, 1
  store i64 %429, ptr %hdr.i438, align 8
  %430 = load ptr, ptr @__bucle.src.1.s, align 8
  %431 = icmp eq ptr %430, null
  br i1 %431, label %bucle_arc_release.exit456, label %do_release.i440

do_release.i440:                                  ; preds = %bucle_string_view_concat.exit
  %hdr.i441 = getelementptr i8, ptr %430, i64 -16
  %rc.i442 = load i64, ptr %hdr.i441, align 4
  %rc1.i443 = add i64 %rc.i442, -1
  store i64 %rc1.i443, ptr %hdr.i441, align 4
  %432 = icmp eq i64 %rc1.i443, 0
  br i1 %432, label %do_free.i444, label %bucle_arc_release.exit456

do_free.i444:                                     ; preds = %do_release.i440
  %tidp.i445 = getelementptr i8, ptr %430, i64 -8
  %tid.i446 = load i32, ptr %tidp.i445, align 4
  %433 = add i32 %tid.i446, -1
  %434 = icmp ult i32 %433, 63
  br i1 %434, label %lookup_desc.i448, label %skip_dtor.i447

lookup_desc.i448:                                 ; preds = %do_free.i444
  %idx.i449 = zext nneg i32 %tid.i446 to i64
  %slot.i450 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i449
  %desc.i451 = load ptr, ptr %slot.i450, align 8
  %435 = icmp eq ptr %desc.i451, null
  br i1 %435, label %skip_dtor.i447, label %read_dtor.i452

read_dtor.i452:                                   ; preds = %lookup_desc.i448
  %dtorp.i453 = getelementptr inbounds nuw i8, ptr %desc.i451, i64 16
  %dtor.i454 = load ptr, ptr %dtorp.i453, align 8
  %436 = icmp eq ptr %dtor.i454, null
  br i1 %436, label %skip_dtor.i447, label %call_dtor.i455

call_dtor.i455:                                   ; preds = %read_dtor.i452
  tail call void %dtor.i454(ptr nonnull %430)
  br label %skip_dtor.i447

skip_dtor.i447:                                   ; preds = %call_dtor.i455, %read_dtor.i452, %lookup_desc.i448, %do_free.i444
  tail call void @bucle_pool_free(ptr %hdr.i441)
  br label %bucle_arc_release.exit456

bucle_arc_release.exit456:                        ; preds = %bucle_string_view_concat.exit, %do_release.i440, %skip_dtor.i447
  store ptr %424, ptr @__bucle.src.1.s, align 8
  %rc.i459 = load i64, ptr %hdr.i438, align 4
  %rc1.i460 = add i64 %rc.i459, -1
  store i64 %rc1.i460, ptr %hdr.i438, align 4
  %437 = icmp eq i64 %rc1.i460, 0
  br i1 %437, label %do_free.i461, label %bucle_arc_release.exit473

do_free.i461:                                     ; preds = %bucle_arc_release.exit456
  %tidp.i462 = getelementptr i8, ptr %424, i64 -8
  %tid.i463 = load i32, ptr %tidp.i462, align 4
  %438 = add i32 %tid.i463, -1
  %439 = icmp ult i32 %438, 63
  br i1 %439, label %lookup_desc.i465, label %skip_dtor.i464

lookup_desc.i465:                                 ; preds = %do_free.i461
  %idx.i466 = zext nneg i32 %tid.i463 to i64
  %slot.i467 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i466
  %desc.i468 = load ptr, ptr %slot.i467, align 8
  %440 = icmp eq ptr %desc.i468, null
  br i1 %440, label %skip_dtor.i464, label %read_dtor.i469

read_dtor.i469:                                   ; preds = %lookup_desc.i465
  %dtorp.i470 = getelementptr inbounds nuw i8, ptr %desc.i468, i64 16
  %dtor.i471 = load ptr, ptr %dtorp.i470, align 8
  %441 = icmp eq ptr %dtor.i471, null
  br i1 %441, label %skip_dtor.i464, label %call_dtor.i472

call_dtor.i472:                                   ; preds = %read_dtor.i469
  tail call void %dtor.i471(ptr nonnull %424)
  br label %skip_dtor.i464

skip_dtor.i464:                                   ; preds = %call_dtor.i472, %read_dtor.i469, %lookup_desc.i465, %do_free.i461
  tail call void @bucle_pool_free(ptr %hdr.i438)
  br label %bucle_arc_release.exit473

bucle_arc_release.exit473:                        ; preds = %bucle_arc_release.exit456, %skip_dtor.i464
  %hdr.i475 = getelementptr i8, ptr %398, i64 -16
  %rc.i476 = load i64, ptr %hdr.i475, align 4
  %rc1.i477 = add i64 %rc.i476, -1
  store i64 %rc1.i477, ptr %hdr.i475, align 4
  %442 = icmp eq i64 %rc1.i477, 0
  br i1 %442, label %do_free.i478, label %bucle_arc_release.exit490

do_free.i478:                                     ; preds = %bucle_arc_release.exit473
  %tidp.i479 = getelementptr i8, ptr %398, i64 -8
  %tid.i480 = load i32, ptr %tidp.i479, align 4
  %443 = add i32 %tid.i480, -1
  %444 = icmp ult i32 %443, 63
  br i1 %444, label %lookup_desc.i482, label %skip_dtor.i481

lookup_desc.i482:                                 ; preds = %do_free.i478
  %idx.i483 = zext nneg i32 %tid.i480 to i64
  %slot.i484 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i483
  %desc.i485 = load ptr, ptr %slot.i484, align 8
  %445 = icmp eq ptr %desc.i485, null
  br i1 %445, label %skip_dtor.i481, label %read_dtor.i486

read_dtor.i486:                                   ; preds = %lookup_desc.i482
  %dtorp.i487 = getelementptr inbounds nuw i8, ptr %desc.i485, i64 16
  %dtor.i488 = load ptr, ptr %dtorp.i487, align 8
  %446 = icmp eq ptr %dtor.i488, null
  br i1 %446, label %skip_dtor.i481, label %call_dtor.i489

call_dtor.i489:                                   ; preds = %read_dtor.i486
  tail call void %dtor.i488(ptr nonnull %398)
  br label %skip_dtor.i481

skip_dtor.i481:                                   ; preds = %call_dtor.i489, %read_dtor.i486, %lookup_desc.i482, %do_free.i478
  tail call void @bucle_pool_free(ptr %hdr.i475)
  br label %bucle_arc_release.exit490

bucle_arc_release.exit490:                        ; preds = %bucle_arc_release.exit473, %skip_dtor.i481
  %hdr.i492 = getelementptr i8, ptr %385, i64 -16
  %rc.i493 = load i64, ptr %hdr.i492, align 4
  %rc1.i494 = add i64 %rc.i493, -1
  store i64 %rc1.i494, ptr %hdr.i492, align 4
  %447 = icmp eq i64 %rc1.i494, 0
  br i1 %447, label %do_free.i495, label %bucle_arc_release.exit507

do_free.i495:                                     ; preds = %bucle_arc_release.exit490
  %tidp.i496 = getelementptr i8, ptr %385, i64 -8
  %tid.i497 = load i32, ptr %tidp.i496, align 4
  %448 = add i32 %tid.i497, -1
  %449 = icmp ult i32 %448, 63
  br i1 %449, label %lookup_desc.i499, label %skip_dtor.i498

lookup_desc.i499:                                 ; preds = %do_free.i495
  %idx.i500 = zext nneg i32 %tid.i497 to i64
  %slot.i501 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i500
  %desc.i502 = load ptr, ptr %slot.i501, align 8
  %450 = icmp eq ptr %desc.i502, null
  br i1 %450, label %skip_dtor.i498, label %read_dtor.i503

read_dtor.i503:                                   ; preds = %lookup_desc.i499
  %dtorp.i504 = getelementptr inbounds nuw i8, ptr %desc.i502, i64 16
  %dtor.i505 = load ptr, ptr %dtorp.i504, align 8
  %451 = icmp eq ptr %dtor.i505, null
  br i1 %451, label %skip_dtor.i498, label %call_dtor.i506

call_dtor.i506:                                   ; preds = %read_dtor.i503
  tail call void %dtor.i505(ptr nonnull %385)
  br label %skip_dtor.i498

skip_dtor.i498:                                   ; preds = %call_dtor.i506, %read_dtor.i503, %lookup_desc.i499, %do_free.i495
  tail call void @bucle_pool_free(ptr %hdr.i492)
  br label %bucle_arc_release.exit507

bucle_arc_release.exit507:                        ; preds = %bucle_arc_release.exit490, %skip_dtor.i498
  %452 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %453 = getelementptr inbounds nuw i8, ptr %452, i64 16
  %454 = load ptr, ptr %453, align 8, !tbaa !20
  store i8 33, ptr %454, align 1
  %455 = load ptr, ptr %453, align 8, !tbaa !20
  %456 = getelementptr inbounds nuw i8, ptr %455, i64 1
  store i8 0, ptr %456, align 1, !tbaa !25
  store i64 1, ptr %452, align 8, !tbaa !26
  %457 = load ptr, ptr @__bucle.src.1.s, align 8
  %458 = tail call ptr @pascal_string_ensure(ptr %457)
  %hdr.i.i509 = getelementptr i8, ptr %458, i64 -16
  %459 = load i64, ptr %hdr.i.i509, align 4
  %460 = icmp eq i64 %459, 1
  br i1 %460, label %bucle_string_arc_unique.exit525, label %do_release.i.i510

do_release.i.i510:                                ; preds = %bucle_arc_release.exit507
  %461 = getelementptr inbounds nuw i8, ptr %458, i64 16
  %462 = load ptr, ptr %461, align 8, !tbaa !20
  %463 = load i64, ptr %458, align 8, !tbaa !26
  %464 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %463)
  %465 = getelementptr inbounds nuw i8, ptr %464, i64 16
  %466 = load ptr, ptr %465, align 8, !tbaa !20
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %466, ptr readonly align 1 %462, i64 %463, i1 false)
  %467 = load ptr, ptr %465, align 8, !tbaa !20
  %468 = getelementptr inbounds i8, ptr %467, i64 %463
  store i8 0, ptr %468, align 1, !tbaa !25
  store i64 %463, ptr %464, align 8, !tbaa !26
  %rc.i.i511 = load i64, ptr %hdr.i.i509, align 8
  %rc1.i.i512 = add i64 %rc.i.i511, -1
  store i64 %rc1.i.i512, ptr %hdr.i.i509, align 8
  %469 = icmp eq i64 %rc1.i.i512, 0
  br i1 %469, label %do_free.i.i513, label %bucle_string_arc_unique.exit525

do_free.i.i513:                                   ; preds = %do_release.i.i510
  %tidp.i.i514 = getelementptr i8, ptr %458, i64 -8
  %tid.i.i515 = load i32, ptr %tidp.i.i514, align 4
  %470 = add i32 %tid.i.i515, -1
  %471 = icmp ult i32 %470, 63
  br i1 %471, label %lookup_desc.i.i517, label %skip_dtor.i.i516

lookup_desc.i.i517:                               ; preds = %do_free.i.i513
  %idx.i.i518 = zext nneg i32 %tid.i.i515 to i64
  %slot.i.i519 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i518
  %desc.i.i520 = load ptr, ptr %slot.i.i519, align 8
  %472 = icmp eq ptr %desc.i.i520, null
  br i1 %472, label %skip_dtor.i.i516, label %read_dtor.i.i521

read_dtor.i.i521:                                 ; preds = %lookup_desc.i.i517
  %dtorp.i.i522 = getelementptr inbounds nuw i8, ptr %desc.i.i520, i64 16
  %dtor.i.i523 = load ptr, ptr %dtorp.i.i522, align 8
  %473 = icmp eq ptr %dtor.i.i523, null
  br i1 %473, label %skip_dtor.i.i516, label %call_dtor.i.i524

call_dtor.i.i524:                                 ; preds = %read_dtor.i.i521
  tail call void %dtor.i.i523(ptr nonnull %458) #31
  br label %skip_dtor.i.i516

skip_dtor.i.i516:                                 ; preds = %call_dtor.i.i524, %read_dtor.i.i521, %lookup_desc.i.i517, %do_free.i.i513
  tail call void @bucle_pool_free(ptr %hdr.i.i509)
  br label %bucle_string_arc_unique.exit525

bucle_string_arc_unique.exit525:                  ; preds = %bucle_arc_release.exit507, %do_release.i.i510, %skip_dtor.i.i516
  %474 = phi ptr [ %464, %skip_dtor.i.i516 ], [ %458, %bucle_arc_release.exit507 ], [ %464, %do_release.i.i510 ]
  store ptr %474, ptr @__bucle.src.1.s, align 8
  tail call void @pascal_string_insert(ptr nonnull %452, ptr nonnull %474, i64 1)
  %hdr.i527 = getelementptr i8, ptr %452, i64 -16
  %rc.i528 = load i64, ptr %hdr.i527, align 4
  %rc1.i529 = add i64 %rc.i528, -1
  store i64 %rc1.i529, ptr %hdr.i527, align 4
  %475 = icmp eq i64 %rc1.i529, 0
  br i1 %475, label %do_free.i530, label %bucle_arc_release.exit542

do_free.i530:                                     ; preds = %bucle_string_arc_unique.exit525
  %tidp.i531 = getelementptr i8, ptr %452, i64 -8
  %tid.i532 = load i32, ptr %tidp.i531, align 4
  %476 = add i32 %tid.i532, -1
  %477 = icmp ult i32 %476, 63
  br i1 %477, label %lookup_desc.i534, label %skip_dtor.i533

lookup_desc.i534:                                 ; preds = %do_free.i530
  %idx.i535 = zext nneg i32 %tid.i532 to i64
  %slot.i536 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i535
  %desc.i537 = load ptr, ptr %slot.i536, align 8
  %478 = icmp eq ptr %desc.i537, null
  br i1 %478, label %skip_dtor.i533, label %read_dtor.i538

read_dtor.i538:                                   ; preds = %lookup_desc.i534
  %dtorp.i539 = getelementptr inbounds nuw i8, ptr %desc.i537, i64 16
  %dtor.i540 = load ptr, ptr %dtorp.i539, align 8
  %479 = icmp eq ptr %dtor.i540, null
  br i1 %479, label %skip_dtor.i533, label %call_dtor.i541

call_dtor.i541:                                   ; preds = %read_dtor.i538
  tail call void %dtor.i540(ptr nonnull %452)
  br label %skip_dtor.i533

skip_dtor.i533:                                   ; preds = %call_dtor.i541, %read_dtor.i538, %lookup_desc.i534, %do_free.i530
  tail call void @bucle_pool_free(ptr %hdr.i527)
  br label %bucle_arc_release.exit542

bucle_arc_release.exit542:                        ; preds = %bucle_string_arc_unique.exit525, %skip_dtor.i533
  %480 = load ptr, ptr @__bucle.src.1.s, align 8
  %481 = icmp eq ptr %480, null
  br i1 %481, label %write_cstr.exit543, label %482

482:                                              ; preds = %bucle_arc_release.exit542
  %483 = getelementptr inbounds nuw i8, ptr %480, i64 16
  %484 = load ptr, ptr %483, align 8, !tbaa !20
  br label %write_cstr.exit543

write_cstr.exit543:                               ; preds = %bucle_arc_release.exit542, %482
  %485 = phi ptr [ %484, %482 ], [ @kPascalEmptyStringData, %bucle_arc_release.exit542 ]
  %486 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.59, ptr noundef %485) #31
  %487 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %488 = getelementptr inbounds nuw i8, ptr %487, i64 16
  %489 = load ptr, ptr %488, align 8, !tbaa !20
  store i8 32, ptr %489, align 1
  %490 = load ptr, ptr %488, align 8, !tbaa !20
  %491 = getelementptr inbounds nuw i8, ptr %490, i64 1
  store i8 0, ptr %491, align 1, !tbaa !25
  store i64 1, ptr %487, align 8, !tbaa !26
  %492 = load ptr, ptr %488, align 8, !tbaa !20
  %493 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.59, ptr noundef %492) #31
  %494 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %495 = getelementptr inbounds nuw i8, ptr %494, i64 16
  %496 = load ptr, ptr %495, align 8, !tbaa !20
  store i8 113, ptr %496, align 1
  %497 = load ptr, ptr %495, align 8, !tbaa !20
  %498 = getelementptr inbounds nuw i8, ptr %497, i64 1
  store i8 0, ptr %498, align 1, !tbaa !25
  store i64 1, ptr %494, align 8, !tbaa !26
  %499 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 1)
  %500 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %501 = getelementptr inbounds nuw i8, ptr %500, i64 16
  %502 = load ptr, ptr %501, align 8, !tbaa !20
  store i8 32, ptr %502, align 1
  %503 = load ptr, ptr %501, align 8, !tbaa !20
  %504 = getelementptr inbounds nuw i8, ptr %503, i64 1
  store i8 0, ptr %504, align 1, !tbaa !25
  store i64 1, ptr %500, align 8, !tbaa !26
  %505 = load ptr, ptr %501, align 8, !tbaa !20
  %506 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.59, ptr noundef %505) #31
  %507 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %508 = getelementptr inbounds nuw i8, ptr %507, i64 16
  %509 = load ptr, ptr %508, align 8, !tbaa !20
  store i8 121, ptr %509, align 1
  %510 = load ptr, ptr %508, align 8, !tbaa !20
  %511 = getelementptr inbounds nuw i8, ptr %510, i64 1
  store i8 0, ptr %511, align 1, !tbaa !25
  store i64 1, ptr %507, align 8, !tbaa !26
  %512 = load ptr, ptr @__bucle.src.1.s, align 8
  %513 = icmp eq ptr %512, null
  br i1 %513, label %pascal_string_pos.exit, label %514

514:                                              ; preds = %write_cstr.exit543
  %515 = getelementptr inbounds nuw i8, ptr %512, i64 16
  %516 = load ptr, ptr %515, align 8, !tbaa !20
  br label %pascal_string_pos.exit

pascal_string_pos.exit:                           ; preds = %write_cstr.exit543, %514
  %517 = phi ptr [ %516, %514 ], [ @kPascalEmptyStringData, %write_cstr.exit543 ]
  %518 = load ptr, ptr %508, align 8, !tbaa !20
  %519 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %517, ptr noundef nonnull dereferenceable(1) %518) #31
  %520 = icmp eq ptr %519, null
  %521 = ptrtoint ptr %519 to i64
  %522 = ptrtoint ptr %517 to i64
  %reass.sub = sub i64 %521, %522
  %523 = add i64 %reass.sub, 1
  %524 = select i1 %520, i64 0, i64 %523
  %525 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %524)
  %526 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %527 = getelementptr inbounds nuw i8, ptr %526, i64 16
  %528 = load ptr, ptr %527, align 8, !tbaa !20
  store i8 32, ptr %528, align 1
  %529 = load ptr, ptr %527, align 8, !tbaa !20
  %530 = getelementptr inbounds nuw i8, ptr %529, i64 1
  store i8 0, ptr %530, align 1, !tbaa !25
  store i64 1, ptr %526, align 8, !tbaa !26
  %531 = load ptr, ptr %527, align 8, !tbaa !20
  %532 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.59, ptr noundef %531) #31
  %533 = load ptr, ptr @__bucle.src.1.s, align 8
  %534 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 4)
  %535 = getelementptr inbounds nuw i8, ptr %534, i64 16
  %536 = load ptr, ptr %535, align 8, !tbaa !20
  store i32 2054780961, ptr %536, align 1
  %537 = load ptr, ptr %535, align 8, !tbaa !20
  %538 = getelementptr inbounds nuw i8, ptr %537, i64 4
  store i8 0, ptr %538, align 1, !tbaa !25
  store i64 4, ptr %534, align 8, !tbaa !26
  %539 = icmp eq ptr %533, null
  br i1 %539, label %pascal_string_eq.exit.thread, label %540

540:                                              ; preds = %pascal_string_pos.exit
  %541 = load i64, ptr %533, align 8, !tbaa !26
  %542 = icmp eq i64 %541, 4
  br i1 %542, label %pascal_string_eq.exit, label %pascal_string_eq.exit.thread

pascal_string_eq.exit:                            ; preds = %540
  %543 = getelementptr inbounds nuw i8, ptr %533, i64 16
  %544 = load ptr, ptr %543, align 8, !tbaa !20
  %545 = load ptr, ptr %535, align 8, !tbaa !20
  %546 = tail call i32 @memcmp(ptr noundef nonnull dereferenceable(4) %544, ptr noundef nonnull dereferenceable(4) %545, i64 noundef 4)
  %.fr = freeze i32 %546
  %547 = icmp eq i32 %.fr, 0
  %spec.select751 = select i1 %547, ptr @.str.true, ptr @.str.false
  br label %pascal_string_eq.exit.thread

pascal_string_eq.exit.thread:                     ; preds = %pascal_string_eq.exit, %pascal_string_pos.exit, %540
  %548 = phi ptr [ @.str.false, %pascal_string_pos.exit ], [ %spec.select751, %pascal_string_eq.exit ], [ @.str.false, %540 ]
  %549 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.str.4.59, ptr nonnull %548)
  %550 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %551 = getelementptr inbounds nuw i8, ptr %550, i64 16
  %552 = load ptr, ptr %551, align 8, !tbaa !20
  store i8 32, ptr %552, align 1
  %553 = load ptr, ptr %551, align 8, !tbaa !20
  %554 = getelementptr inbounds nuw i8, ptr %553, i64 1
  store i8 0, ptr %554, align 1, !tbaa !25
  store i64 1, ptr %550, align 8, !tbaa !26
  %555 = load ptr, ptr %551, align 8, !tbaa !20
  %556 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.59, ptr noundef %555) #31
  %557 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %558 = getelementptr inbounds nuw i8, ptr %557, i64 16
  %559 = load ptr, ptr %558, align 8, !tbaa !20
  store i8 112, ptr %559, align 1
  %560 = load ptr, ptr %558, align 8, !tbaa !20
  %561 = getelementptr inbounds nuw i8, ptr %560, i64 1
  store i8 0, ptr %561, align 1, !tbaa !25
  store i64 1, ptr %557, align 8, !tbaa !26
  %562 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %563 = getelementptr inbounds nuw i8, ptr %562, i64 16
  %564 = load ptr, ptr %563, align 8, !tbaa !20
  store i8 113, ptr %564, align 1
  %565 = load ptr, ptr %563, align 8, !tbaa !20
  %566 = getelementptr inbounds nuw i8, ptr %565, i64 1
  store i8 0, ptr %566, align 1, !tbaa !25
  store i64 1, ptr %562, align 8, !tbaa !26
  %567 = load i64, ptr %557, align 8, !tbaa !26
  %568 = add i64 %567, 1
  %569 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %568)
  %570 = getelementptr inbounds nuw i8, ptr %569, i64 16
  %571 = load ptr, ptr %570, align 8, !tbaa !20
  %572 = load ptr, ptr %558, align 8, !tbaa !20
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %571, ptr align 1 %572, i64 %567, i1 false)
  %573 = load ptr, ptr %570, align 8, !tbaa !20
  %574 = load ptr, ptr %563, align 8, !tbaa !20
  %575 = getelementptr inbounds i8, ptr %573, i64 %567
  %576 = load i8, ptr %574, align 1
  store i8 %576, ptr %575, align 1
  %577 = load ptr, ptr %570, align 8, !tbaa !20
  %578 = getelementptr inbounds i8, ptr %577, i64 %568
  store i8 0, ptr %578, align 1, !tbaa !25
  store i64 %568, ptr %569, align 8, !tbaa !26
  %579 = load ptr, ptr %570, align 8, !tbaa !20
  %580 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.59, ptr noundef %579) #31
  %putchar.i544 = tail call i32 @putchar(i32 10)
  %hdr.i546 = getelementptr i8, ptr %569, i64 -16
  %rc.i547 = load i64, ptr %hdr.i546, align 8
  %rc1.i548 = add i64 %rc.i547, -1
  store i64 %rc1.i548, ptr %hdr.i546, align 8
  %581 = icmp eq i64 %rc1.i548, 0
  br i1 %581, label %do_free.i549, label %bucle_arc_release.exit561

do_free.i549:                                     ; preds = %pascal_string_eq.exit.thread
  %tidp.i550 = getelementptr i8, ptr %569, i64 -8
  %tid.i551 = load i32, ptr %tidp.i550, align 4
  %582 = add i32 %tid.i551, -1
  %583 = icmp ult i32 %582, 63
  br i1 %583, label %lookup_desc.i553, label %skip_dtor.i552

lookup_desc.i553:                                 ; preds = %do_free.i549
  %idx.i554 = zext nneg i32 %tid.i551 to i64
  %slot.i555 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i554
  %desc.i556 = load ptr, ptr %slot.i555, align 8
  %584 = icmp eq ptr %desc.i556, null
  br i1 %584, label %skip_dtor.i552, label %read_dtor.i557

read_dtor.i557:                                   ; preds = %lookup_desc.i553
  %dtorp.i558 = getelementptr inbounds nuw i8, ptr %desc.i556, i64 16
  %dtor.i559 = load ptr, ptr %dtorp.i558, align 8
  %585 = icmp eq ptr %dtor.i559, null
  br i1 %585, label %skip_dtor.i552, label %call_dtor.i560

call_dtor.i560:                                   ; preds = %read_dtor.i557
  tail call void %dtor.i559(ptr nonnull %569)
  br label %skip_dtor.i552

skip_dtor.i552:                                   ; preds = %call_dtor.i560, %read_dtor.i557, %lookup_desc.i553, %do_free.i549
  tail call void @bucle_pool_free(ptr %hdr.i546)
  br label %bucle_arc_release.exit561

bucle_arc_release.exit561:                        ; preds = %pascal_string_eq.exit.thread, %skip_dtor.i552
  %hdr.i563 = getelementptr i8, ptr %562, i64 -16
  %rc.i564 = load i64, ptr %hdr.i563, align 4
  %rc1.i565 = add i64 %rc.i564, -1
  store i64 %rc1.i565, ptr %hdr.i563, align 4
  %586 = icmp eq i64 %rc1.i565, 0
  br i1 %586, label %do_free.i566, label %bucle_arc_release.exit578

do_free.i566:                                     ; preds = %bucle_arc_release.exit561
  %tidp.i567 = getelementptr i8, ptr %562, i64 -8
  %tid.i568 = load i32, ptr %tidp.i567, align 4
  %587 = add i32 %tid.i568, -1
  %588 = icmp ult i32 %587, 63
  br i1 %588, label %lookup_desc.i570, label %skip_dtor.i569

lookup_desc.i570:                                 ; preds = %do_free.i566
  %idx.i571 = zext nneg i32 %tid.i568 to i64
  %slot.i572 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i571
  %desc.i573 = load ptr, ptr %slot.i572, align 8
  %589 = icmp eq ptr %desc.i573, null
  br i1 %589, label %skip_dtor.i569, label %read_dtor.i574

read_dtor.i574:                                   ; preds = %lookup_desc.i570
  %dtorp.i575 = getelementptr inbounds nuw i8, ptr %desc.i573, i64 16
  %dtor.i576 = load ptr, ptr %dtorp.i575, align 8
  %590 = icmp eq ptr %dtor.i576, null
  br i1 %590, label %skip_dtor.i569, label %call_dtor.i577

call_dtor.i577:                                   ; preds = %read_dtor.i574
  tail call void %dtor.i576(ptr nonnull %562)
  br label %skip_dtor.i569

skip_dtor.i569:                                   ; preds = %call_dtor.i577, %read_dtor.i574, %lookup_desc.i570, %do_free.i566
  tail call void @bucle_pool_free(ptr %hdr.i563)
  br label %bucle_arc_release.exit578

bucle_arc_release.exit578:                        ; preds = %bucle_arc_release.exit561, %skip_dtor.i569
  %hdr.i580 = getelementptr i8, ptr %557, i64 -16
  %rc.i581 = load i64, ptr %hdr.i580, align 4
  %rc1.i582 = add i64 %rc.i581, -1
  store i64 %rc1.i582, ptr %hdr.i580, align 4
  %591 = icmp eq i64 %rc1.i582, 0
  br i1 %591, label %do_free.i583, label %bucle_arc_release.exit595

do_free.i583:                                     ; preds = %bucle_arc_release.exit578
  %tidp.i584 = getelementptr i8, ptr %557, i64 -8
  %tid.i585 = load i32, ptr %tidp.i584, align 4
  %592 = add i32 %tid.i585, -1
  %593 = icmp ult i32 %592, 63
  br i1 %593, label %lookup_desc.i587, label %skip_dtor.i586

lookup_desc.i587:                                 ; preds = %do_free.i583
  %idx.i588 = zext nneg i32 %tid.i585 to i64
  %slot.i589 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i588
  %desc.i590 = load ptr, ptr %slot.i589, align 8
  %594 = icmp eq ptr %desc.i590, null
  br i1 %594, label %skip_dtor.i586, label %read_dtor.i591

read_dtor.i591:                                   ; preds = %lookup_desc.i587
  %dtorp.i592 = getelementptr inbounds nuw i8, ptr %desc.i590, i64 16
  %dtor.i593 = load ptr, ptr %dtorp.i592, align 8
  %595 = icmp eq ptr %dtor.i593, null
  br i1 %595, label %skip_dtor.i586, label %call_dtor.i594

call_dtor.i594:                                   ; preds = %read_dtor.i591
  tail call void %dtor.i593(ptr nonnull %557)
  br label %skip_dtor.i586

skip_dtor.i586:                                   ; preds = %call_dtor.i594, %read_dtor.i591, %lookup_desc.i587, %do_free.i583
  tail call void @bucle_pool_free(ptr %hdr.i580)
  br label %bucle_arc_release.exit595

bucle_arc_release.exit595:                        ; preds = %bucle_arc_release.exit578, %skip_dtor.i586
  %hdr.i597 = getelementptr i8, ptr %550, i64 -16
  %rc.i598 = load i64, ptr %hdr.i597, align 4
  %rc1.i599 = add i64 %rc.i598, -1
  store i64 %rc1.i599, ptr %hdr.i597, align 4
  %596 = icmp eq i64 %rc1.i599, 0
  br i1 %596, label %do_free.i600, label %bucle_arc_release.exit612

do_free.i600:                                     ; preds = %bucle_arc_release.exit595
  %tidp.i601 = getelementptr i8, ptr %550, i64 -8
  %tid.i602 = load i32, ptr %tidp.i601, align 4
  %597 = add i32 %tid.i602, -1
  %598 = icmp ult i32 %597, 63
  br i1 %598, label %lookup_desc.i604, label %skip_dtor.i603

lookup_desc.i604:                                 ; preds = %do_free.i600
  %idx.i605 = zext nneg i32 %tid.i602 to i64
  %slot.i606 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i605
  %desc.i607 = load ptr, ptr %slot.i606, align 8
  %599 = icmp eq ptr %desc.i607, null
  br i1 %599, label %skip_dtor.i603, label %read_dtor.i608

read_dtor.i608:                                   ; preds = %lookup_desc.i604
  %dtorp.i609 = getelementptr inbounds nuw i8, ptr %desc.i607, i64 16
  %dtor.i610 = load ptr, ptr %dtorp.i609, align 8
  %600 = icmp eq ptr %dtor.i610, null
  br i1 %600, label %skip_dtor.i603, label %call_dtor.i611

call_dtor.i611:                                   ; preds = %read_dtor.i608
  tail call void %dtor.i610(ptr nonnull %550)
  br label %skip_dtor.i603

skip_dtor.i603:                                   ; preds = %call_dtor.i611, %read_dtor.i608, %lookup_desc.i604, %do_free.i600
  tail call void @bucle_pool_free(ptr %hdr.i597)
  br label %bucle_arc_release.exit612

bucle_arc_release.exit612:                        ; preds = %bucle_arc_release.exit595, %skip_dtor.i603
  %hdr.i614 = getelementptr i8, ptr %534, i64 -16
  %rc.i615 = load i64, ptr %hdr.i614, align 4
  %rc1.i616 = add i64 %rc.i615, -1
  store i64 %rc1.i616, ptr %hdr.i614, align 4
  %601 = icmp eq i64 %rc1.i616, 0
  br i1 %601, label %do_free.i617, label %bucle_arc_release.exit629

do_free.i617:                                     ; preds = %bucle_arc_release.exit612
  %tidp.i618 = getelementptr i8, ptr %534, i64 -8
  %tid.i619 = load i32, ptr %tidp.i618, align 4
  %602 = add i32 %tid.i619, -1
  %603 = icmp ult i32 %602, 63
  br i1 %603, label %lookup_desc.i621, label %skip_dtor.i620

lookup_desc.i621:                                 ; preds = %do_free.i617
  %idx.i622 = zext nneg i32 %tid.i619 to i64
  %slot.i623 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i622
  %desc.i624 = load ptr, ptr %slot.i623, align 8
  %604 = icmp eq ptr %desc.i624, null
  br i1 %604, label %skip_dtor.i620, label %read_dtor.i625

read_dtor.i625:                                   ; preds = %lookup_desc.i621
  %dtorp.i626 = getelementptr inbounds nuw i8, ptr %desc.i624, i64 16
  %dtor.i627 = load ptr, ptr %dtorp.i626, align 8
  %605 = icmp eq ptr %dtor.i627, null
  br i1 %605, label %skip_dtor.i620, label %call_dtor.i628

call_dtor.i628:                                   ; preds = %read_dtor.i625
  tail call void %dtor.i627(ptr nonnull %534)
  br label %skip_dtor.i620

skip_dtor.i620:                                   ; preds = %call_dtor.i628, %read_dtor.i625, %lookup_desc.i621, %do_free.i617
  tail call void @bucle_pool_free(ptr %hdr.i614)
  br label %bucle_arc_release.exit629

bucle_arc_release.exit629:                        ; preds = %bucle_arc_release.exit612, %skip_dtor.i620
  %hdr.i631 = getelementptr i8, ptr %526, i64 -16
  %rc.i632 = load i64, ptr %hdr.i631, align 4
  %rc1.i633 = add i64 %rc.i632, -1
  store i64 %rc1.i633, ptr %hdr.i631, align 4
  %606 = icmp eq i64 %rc1.i633, 0
  br i1 %606, label %do_free.i634, label %bucle_arc_release.exit646

do_free.i634:                                     ; preds = %bucle_arc_release.exit629
  %tidp.i635 = getelementptr i8, ptr %526, i64 -8
  %tid.i636 = load i32, ptr %tidp.i635, align 4
  %607 = add i32 %tid.i636, -1
  %608 = icmp ult i32 %607, 63
  br i1 %608, label %lookup_desc.i638, label %skip_dtor.i637

lookup_desc.i638:                                 ; preds = %do_free.i634
  %idx.i639 = zext nneg i32 %tid.i636 to i64
  %slot.i640 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i639
  %desc.i641 = load ptr, ptr %slot.i640, align 8
  %609 = icmp eq ptr %desc.i641, null
  br i1 %609, label %skip_dtor.i637, label %read_dtor.i642

read_dtor.i642:                                   ; preds = %lookup_desc.i638
  %dtorp.i643 = getelementptr inbounds nuw i8, ptr %desc.i641, i64 16
  %dtor.i644 = load ptr, ptr %dtorp.i643, align 8
  %610 = icmp eq ptr %dtor.i644, null
  br i1 %610, label %skip_dtor.i637, label %call_dtor.i645

call_dtor.i645:                                   ; preds = %read_dtor.i642
  tail call void %dtor.i644(ptr nonnull %526)
  br label %skip_dtor.i637

skip_dtor.i637:                                   ; preds = %call_dtor.i645, %read_dtor.i642, %lookup_desc.i638, %do_free.i634
  tail call void @bucle_pool_free(ptr %hdr.i631)
  br label %bucle_arc_release.exit646

bucle_arc_release.exit646:                        ; preds = %bucle_arc_release.exit629, %skip_dtor.i637
  %hdr.i648 = getelementptr i8, ptr %507, i64 -16
  %rc.i649 = load i64, ptr %hdr.i648, align 4
  %rc1.i650 = add i64 %rc.i649, -1
  store i64 %rc1.i650, ptr %hdr.i648, align 4
  %611 = icmp eq i64 %rc1.i650, 0
  br i1 %611, label %do_free.i651, label %bucle_arc_release.exit663

do_free.i651:                                     ; preds = %bucle_arc_release.exit646
  %tidp.i652 = getelementptr i8, ptr %507, i64 -8
  %tid.i653 = load i32, ptr %tidp.i652, align 4
  %612 = add i32 %tid.i653, -1
  %613 = icmp ult i32 %612, 63
  br i1 %613, label %lookup_desc.i655, label %skip_dtor.i654

lookup_desc.i655:                                 ; preds = %do_free.i651
  %idx.i656 = zext nneg i32 %tid.i653 to i64
  %slot.i657 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i656
  %desc.i658 = load ptr, ptr %slot.i657, align 8
  %614 = icmp eq ptr %desc.i658, null
  br i1 %614, label %skip_dtor.i654, label %read_dtor.i659

read_dtor.i659:                                   ; preds = %lookup_desc.i655
  %dtorp.i660 = getelementptr inbounds nuw i8, ptr %desc.i658, i64 16
  %dtor.i661 = load ptr, ptr %dtorp.i660, align 8
  %615 = icmp eq ptr %dtor.i661, null
  br i1 %615, label %skip_dtor.i654, label %call_dtor.i662

call_dtor.i662:                                   ; preds = %read_dtor.i659
  tail call void %dtor.i661(ptr nonnull %507)
  br label %skip_dtor.i654

skip_dtor.i654:                                   ; preds = %call_dtor.i662, %read_dtor.i659, %lookup_desc.i655, %do_free.i651
  tail call void @bucle_pool_free(ptr %hdr.i648)
  br label %bucle_arc_release.exit663

bucle_arc_release.exit663:                        ; preds = %bucle_arc_release.exit646, %skip_dtor.i654
  %hdr.i665 = getelementptr i8, ptr %500, i64 -16
  %rc.i666 = load i64, ptr %hdr.i665, align 4
  %rc1.i667 = add i64 %rc.i666, -1
  store i64 %rc1.i667, ptr %hdr.i665, align 4
  %616 = icmp eq i64 %rc1.i667, 0
  br i1 %616, label %do_free.i668, label %bucle_arc_release.exit680

do_free.i668:                                     ; preds = %bucle_arc_release.exit663
  %tidp.i669 = getelementptr i8, ptr %500, i64 -8
  %tid.i670 = load i32, ptr %tidp.i669, align 4
  %617 = add i32 %tid.i670, -1
  %618 = icmp ult i32 %617, 63
  br i1 %618, label %lookup_desc.i672, label %skip_dtor.i671

lookup_desc.i672:                                 ; preds = %do_free.i668
  %idx.i673 = zext nneg i32 %tid.i670 to i64
  %slot.i674 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i673
  %desc.i675 = load ptr, ptr %slot.i674, align 8
  %619 = icmp eq ptr %desc.i675, null
  br i1 %619, label %skip_dtor.i671, label %read_dtor.i676

read_dtor.i676:                                   ; preds = %lookup_desc.i672
  %dtorp.i677 = getelementptr inbounds nuw i8, ptr %desc.i675, i64 16
  %dtor.i678 = load ptr, ptr %dtorp.i677, align 8
  %620 = icmp eq ptr %dtor.i678, null
  br i1 %620, label %skip_dtor.i671, label %call_dtor.i679

call_dtor.i679:                                   ; preds = %read_dtor.i676
  tail call void %dtor.i678(ptr nonnull %500)
  br label %skip_dtor.i671

skip_dtor.i671:                                   ; preds = %call_dtor.i679, %read_dtor.i676, %lookup_desc.i672, %do_free.i668
  tail call void @bucle_pool_free(ptr %hdr.i665)
  br label %bucle_arc_release.exit680

bucle_arc_release.exit680:                        ; preds = %bucle_arc_release.exit663, %skip_dtor.i671
  %hdr.i682 = getelementptr i8, ptr %494, i64 -16
  %rc.i683 = load i64, ptr %hdr.i682, align 4
  %rc1.i684 = add i64 %rc.i683, -1
  store i64 %rc1.i684, ptr %hdr.i682, align 4
  %621 = icmp eq i64 %rc1.i684, 0
  br i1 %621, label %do_free.i685, label %bucle_arc_release.exit697

do_free.i685:                                     ; preds = %bucle_arc_release.exit680
  %tidp.i686 = getelementptr i8, ptr %494, i64 -8
  %tid.i687 = load i32, ptr %tidp.i686, align 4
  %622 = add i32 %tid.i687, -1
  %623 = icmp ult i32 %622, 63
  br i1 %623, label %lookup_desc.i689, label %skip_dtor.i688

lookup_desc.i689:                                 ; preds = %do_free.i685
  %idx.i690 = zext nneg i32 %tid.i687 to i64
  %slot.i691 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i690
  %desc.i692 = load ptr, ptr %slot.i691, align 8
  %624 = icmp eq ptr %desc.i692, null
  br i1 %624, label %skip_dtor.i688, label %read_dtor.i693

read_dtor.i693:                                   ; preds = %lookup_desc.i689
  %dtorp.i694 = getelementptr inbounds nuw i8, ptr %desc.i692, i64 16
  %dtor.i695 = load ptr, ptr %dtorp.i694, align 8
  %625 = icmp eq ptr %dtor.i695, null
  br i1 %625, label %skip_dtor.i688, label %call_dtor.i696

call_dtor.i696:                                   ; preds = %read_dtor.i693
  tail call void %dtor.i695(ptr nonnull %494)
  br label %skip_dtor.i688

skip_dtor.i688:                                   ; preds = %call_dtor.i696, %read_dtor.i693, %lookup_desc.i689, %do_free.i685
  tail call void @bucle_pool_free(ptr %hdr.i682)
  br label %bucle_arc_release.exit697

bucle_arc_release.exit697:                        ; preds = %bucle_arc_release.exit680, %skip_dtor.i688
  %hdr.i699 = getelementptr i8, ptr %487, i64 -16
  %rc.i700 = load i64, ptr %hdr.i699, align 4
  %rc1.i701 = add i64 %rc.i700, -1
  store i64 %rc1.i701, ptr %hdr.i699, align 4
  %626 = icmp eq i64 %rc1.i701, 0
  br i1 %626, label %do_free.i702, label %bucle_arc_release.exit714

do_free.i702:                                     ; preds = %bucle_arc_release.exit697
  %tidp.i703 = getelementptr i8, ptr %487, i64 -8
  %tid.i704 = load i32, ptr %tidp.i703, align 4
  %627 = add i32 %tid.i704, -1
  %628 = icmp ult i32 %627, 63
  br i1 %628, label %lookup_desc.i706, label %skip_dtor.i705

lookup_desc.i706:                                 ; preds = %do_free.i702
  %idx.i707 = zext nneg i32 %tid.i704 to i64
  %slot.i708 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i707
  %desc.i709 = load ptr, ptr %slot.i708, align 8
  %629 = icmp eq ptr %desc.i709, null
  br i1 %629, label %skip_dtor.i705, label %read_dtor.i710

read_dtor.i710:                                   ; preds = %lookup_desc.i706
  %dtorp.i711 = getelementptr inbounds nuw i8, ptr %desc.i709, i64 16
  %dtor.i712 = load ptr, ptr %dtorp.i711, align 8
  %630 = icmp eq ptr %dtor.i712, null
  br i1 %630, label %skip_dtor.i705, label %call_dtor.i713

call_dtor.i713:                                   ; preds = %read_dtor.i710
  tail call void %dtor.i712(ptr nonnull %487)
  br label %skip_dtor.i705

skip_dtor.i705:                                   ; preds = %call_dtor.i713, %read_dtor.i710, %lookup_desc.i706, %do_free.i702
  tail call void @bucle_pool_free(ptr %hdr.i699)
  br label %bucle_arc_release.exit714

bucle_arc_release.exit714:                        ; preds = %bucle_arc_release.exit697, %skip_dtor.i705
  %631 = load ptr, ptr @__bucle.src.1.s, align 8
  %632 = icmp eq ptr %631, null
  br i1 %632, label %bucle_arc_release.exit731, label %do_release.i715

do_release.i715:                                  ; preds = %bucle_arc_release.exit714
  %hdr.i716 = getelementptr i8, ptr %631, i64 -16
  %rc.i717 = load i64, ptr %hdr.i716, align 4
  %rc1.i718 = add i64 %rc.i717, -1
  store i64 %rc1.i718, ptr %hdr.i716, align 4
  %633 = icmp eq i64 %rc1.i718, 0
  br i1 %633, label %do_free.i719, label %bucle_arc_release.exit731

do_free.i719:                                     ; preds = %do_release.i715
  %tidp.i720 = getelementptr i8, ptr %631, i64 -8
  %tid.i721 = load i32, ptr %tidp.i720, align 4
  %634 = add i32 %tid.i721, -1
  %635 = icmp ult i32 %634, 63
  br i1 %635, label %lookup_desc.i723, label %skip_dtor.i722

lookup_desc.i723:                                 ; preds = %do_free.i719
  %idx.i724 = zext nneg i32 %tid.i721 to i64
  %slot.i725 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i724
  %desc.i726 = load ptr, ptr %slot.i725, align 8
  %636 = icmp eq ptr %desc.i726, null
  br i1 %636, label %skip_dtor.i722, label %read_dtor.i727

read_dtor.i727:                                   ; preds = %lookup_desc.i723
  %dtorp.i728 = getelementptr inbounds nuw i8, ptr %desc.i726, i64 16
  %dtor.i729 = load ptr, ptr %dtorp.i728, align 8
  %637 = icmp eq ptr %dtor.i729, null
  br i1 %637, label %skip_dtor.i722, label %call_dtor.i730

call_dtor.i730:                                   ; preds = %read_dtor.i727
  tail call void %dtor.i729(ptr nonnull %631)
  br label %skip_dtor.i722

skip_dtor.i722:                                   ; preds = %call_dtor.i730, %read_dtor.i727, %lookup_desc.i723, %do_free.i719
  tail call void @bucle_pool_free(ptr %hdr.i716)
  br label %bucle_arc_release.exit731

bucle_arc_release.exit731:                        ; preds = %bucle_arc_release.exit714, %do_release.i715, %skip_dtor.i722
  %638 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.3.box, i64 8), align 8
  %639 = icmp eq ptr %638, null
  br i1 %639, label %bucle_arc_release.exit748, label %do_release.i732

do_release.i732:                                  ; preds = %bucle_arc_release.exit731
  %hdr.i733 = getelementptr i8, ptr %638, i64 -16
  %rc.i734 = load i64, ptr %hdr.i733, align 4
  %rc1.i735 = add i64 %rc.i734, -1
  store i64 %rc1.i735, ptr %hdr.i733, align 4
  %640 = icmp eq i64 %rc1.i735, 0
  br i1 %640, label %do_free.i736, label %bucle_arc_release.exit748

do_free.i736:                                     ; preds = %do_release.i732
  %tidp.i737 = getelementptr i8, ptr %638, i64 -8
  %tid.i738 = load i32, ptr %tidp.i737, align 4
  %641 = add i32 %tid.i738, -1
  %642 = icmp ult i32 %641, 63
  br i1 %642, label %lookup_desc.i740, label %skip_dtor.i739

lookup_desc.i740:                                 ; preds = %do_free.i736
  %idx.i741 = zext nneg i32 %tid.i738 to i64
  %slot.i742 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i741
  %desc.i743 = load ptr, ptr %slot.i742, align 8
  %643 = icmp eq ptr %desc.i743, null
  br i1 %643, label %skip_dtor.i739, label %read_dtor.i744

read_dtor.i744:                                   ; preds = %lookup_desc.i740
  %dtorp.i745 = getelementptr inbounds nuw i8, ptr %desc.i743, i64 16
  %dtor.i746 = load ptr, ptr %dtorp.i745, align 8
  %644 = icmp eq ptr %dtor.i746, null
  br i1 %644, label %skip_dtor.i739, label %call_dtor.i747

call_dtor.i747:                                   ; preds = %read_dtor.i744
  tail call void %dtor.i746(ptr nonnull %638)
  br label %skip_dtor.i739

skip_dtor.i739:                                   ; preds = %call_dtor.i747, %read_dtor.i744, %lookup_desc.i740, %do_free.i736
  tail call void @bucle_pool_free(ptr %hdr.i733)
  br label %bucle_arc_release.exit748

bucle_arc_release.exit748:                        ; preds = %bucle_arc_release.exit731, %do_release.i732, %skip_dtor.i739
  ret i32 0

if.then22:                                        ; preds = %for.body19
  %645 = add i64 %358, 1
  store i64 %645, ptr @__bucle.src.1.i, align 8
  br label %if.merge23

if.merge23:                                       ; preds = %if.then22, %for.body19
  %646 = phi i64 [ %645, %if.then22 ], [ %358, %for.body19 ]
  %647 = add nuw nsw i64 %storemerge8757, 1
  %648 = lshr i64 %647, 6
  %649 = and i64 %647, 63
  %650 = getelementptr inbounds nuw i64, ptr @__bucle.src.7.letters, i64 %648
  %651 = load i64, ptr %650, align 8
  %652 = shl nuw i64 1, %649
  %653 = and i64 %652, %651
  %.not9.1 = icmp eq i64 %653, 0
  br i1 %.not9.1, label %if.merge23.1, label %if.then22.1

if.then22.1:                                      ; preds = %if.merge23
  %654 = add i64 %646, 1
  store i64 %654, ptr @__bucle.src.1.i, align 8
  br label %if.merge23.1

if.merge23.1:                                     ; preds = %if.then22.1, %if.merge23
  %655 = phi i64 [ %654, %if.then22.1 ], [ %646, %if.merge23 ]
  %656 = add nuw nsw i64 %storemerge8757, 2
  %exitcond.not.1 = icmp eq i64 %656, 123
  br i1 %exitcond.not.1, label %for.exit21, label %for.body19
}

; Function Attrs: nofree nounwind uwtable
define void @write_char_i64(i64 %0) local_unnamed_addr #1 {
entry:
  %1 = trunc i64 %0 to i32
  %putchar = tail call i32 @putchar(i32 %1)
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

; Function Attrs: nofree nounwind uwtable
define void @write_bool(i1 %0) local_unnamed_addr #1 {
entry:
  %1 = select i1 %0, ptr @.str.true, ptr @.str.false
  %2 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.str.4.59, ptr nonnull %1)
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

; Function Attrs: mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define internal void @pascal_string_arc_destructor(ptr noundef readonly captures(address) %0) #3 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !20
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
declare dso_local void @free(ptr allocptr noundef captures(none)) local_unnamed_addr #4

; Function Attrs: nofree nounwind uwtable
define dso_local void @pascal_strings_init() local_unnamed_addr #5 {
  %1 = load i32, ptr @kPascalStringTypeId, align 4, !tbaa !11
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
  store i32 %count.i, ptr @kPascalStringTypeId, align 4, !tbaa !11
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
  %2 = load i32, ptr @kPascalStringTypeId, align 4, !tbaa !11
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
  store i32 %count.i, ptr @kPascalStringTypeId, align 4, !tbaa !11
  br label %8

8:                                                ; preds = %1, %bucle_arc_register_type.exit
  %9 = phi i32 [ %2, %1 ], [ %count.i, %bucle_arc_register_type.exit ]
  %10 = icmp ugt i64 %0, 9223372036854775750
  br i1 %10, label %11, label %12

11:                                               ; preds = %8
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str, i64 noundef %0) #31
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #31
  unreachable

23:                                               ; preds = %bucle_arc_alloc_sized.exit
  store i64 0, ptr %payload.i, align 8, !tbaa !26
  %24 = add nsw i64 %14, -41
  %25 = getelementptr i8, ptr %hdr.i, i64 24
  store i64 %24, ptr %25, align 8, !tbaa !28
  %26 = getelementptr i8, ptr %hdr.i, i64 40
  %27 = getelementptr i8, ptr %hdr.i, i64 32
  store ptr %26, ptr %27, align 8, !tbaa !20
  store i8 0, ptr %26, align 8, !tbaa !25
  ret ptr %payload.i
}

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias ptr @bucle_arc_alloc_sized(i32 noundef %0, i64 noundef %1) local_unnamed_addr #6 {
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
define dso_local noundef nonnull ptr @pascal_string_from_literal(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #7 {
  %3 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %1)
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 16
  %5 = load ptr, ptr %4, align 8, !tbaa !20
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %5, ptr align 1 %0, i64 %1, i1 false)
  %6 = load ptr, ptr %4, align 8, !tbaa !20
  %7 = getelementptr inbounds i8, ptr %6, i64 %1
  store i8 0, ptr %7, align 1, !tbaa !25
  store i64 %1, ptr %3, align 8, !tbaa !26
  ret ptr %3
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #8

; Function Attrs: nofree nounwind uwtable
define dso_local nonnull ptr @pascal_string_ensure(ptr noundef readnone captures(address_is_null, ret: address, provenance) %0) local_unnamed_addr #5 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %3, label %24

3:                                                ; preds = %1
  %4 = load i32, ptr @kPascalStringTypeId, align 4, !tbaa !11
  %5 = icmp eq i32 %4, 0
  %count.i3.pre = load i32, ptr @bucle_arc_count, align 4
  br i1 %5, label %6, label %10

6:                                                ; preds = %3
  %7 = icmp ugt i32 %count.i3.pre, 63
  br i1 %7, label %registry_full.i, label %bucle_arc_register_type.exit

registry_full.i:                                  ; preds = %6
  %8 = sext i32 %count.i3.pre to i64
  tail call void @bucle_rt_extent_error(ptr nonnull @.bucle_arc_site, i64 %8)
  unreachable

bucle_arc_register_type.exit:                     ; preds = %6
  %idx.i = zext nneg i32 %count.i3.pre to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  store ptr @kPascalStringDesc, ptr %slot.i, align 8
  %9 = add nuw nsw i32 %count.i3.pre, 1
  store i32 %9, ptr @bucle_arc_count, align 4
  store i32 %count.i3.pre, ptr @kPascalStringTypeId, align 4, !tbaa !11
  br label %10

10:                                               ; preds = %bucle_arc_register_type.exit, %3
  %count.i3 = phi i32 [ %count.i3.pre, %3 ], [ %9, %bucle_arc_register_type.exit ]
  %11 = phi i32 [ %4, %3 ], [ %count.i3.pre, %bucle_arc_register_type.exit ]
  %12 = icmp eq i32 %11, 0
  %13 = icmp uge i32 %11, %count.i3
  %14 = or i1 %12, %13
  br i1 %14, label %bucle_arc_alloc_sized.exit.thread, label %lookup.i

lookup.i:                                         ; preds = %10
  %idx.i4 = sext i32 %11 to i64
  %slot.i5 = getelementptr inbounds ptr, ptr @bucle_arc_registry, i64 %idx.i4
  %desc.i = load ptr, ptr %slot.i5, align 8
  %15 = icmp eq ptr %desc.i, null
  br i1 %15, label %bucle_arc_alloc_sized.exit.thread, label %alloc.i

alloc.i:                                          ; preds = %lookup.i
  %hdr.i = tail call dereferenceable_or_null(48) ptr @bucle_pool_malloc(i64 48)
  %16 = icmp eq ptr %hdr.i, null
  br i1 %16, label %bucle_arc_alloc_sized.exit.thread, label %bucle_arc_alloc_sized.exit

bucle_arc_alloc_sized.exit:                       ; preds = %alloc.i
  store i64 1, ptr %hdr.i, align 4
  %17 = getelementptr inbounds nuw i8, ptr %hdr.i, i64 8
  store i32 %11, ptr %17, align 4
  %18 = getelementptr inbounds nuw i8, ptr %hdr.i, i64 12
  store i32 0, ptr %18, align 4
  %payload.i = getelementptr i8, ptr %hdr.i, i64 16
  %19 = icmp eq ptr %payload.i, null
  br i1 %19, label %bucle_arc_alloc_sized.exit.thread, label %20

bucle_arc_alloc_sized.exit.thread:                ; preds = %10, %lookup.i, %alloc.i, %bucle_arc_alloc_sized.exit
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #31
  unreachable

20:                                               ; preds = %bucle_arc_alloc_sized.exit
  store i64 0, ptr %payload.i, align 8, !tbaa !26
  %21 = getelementptr i8, ptr %hdr.i, i64 24
  store i64 7, ptr %21, align 8, !tbaa !28
  %22 = getelementptr i8, ptr %hdr.i, i64 40
  %23 = getelementptr i8, ptr %hdr.i, i64 32
  store ptr %22, ptr %23, align 8, !tbaa !20
  store i8 0, ptr %22, align 8, !tbaa !25
  br label %24

24:                                               ; preds = %1, %20
  %25 = phi ptr [ %payload.i, %20 ], [ %0, %1 ]
  ret ptr %25
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @pascal_string_length(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #9 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %5, label %3

3:                                                ; preds = %1
  %4 = load i64, ptr %0, align 8, !tbaa !26
  br label %5

5:                                                ; preds = %1, %3
  %6 = phi i64 [ %4, %3 ], [ 0, %1 ]
  ret i64 %6
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i64 0, 2) i64 @pascal_string_eq(ptr noundef readonly captures(address_is_null) %0, ptr noundef readonly captures(address_is_null) %1) local_unnamed_addr #10 {
  %3 = icmp eq ptr %0, null
  br i1 %3, label %6, label %4

4:                                                ; preds = %2
  %5 = load i64, ptr %0, align 8, !tbaa !26
  br label %6

6:                                                ; preds = %2, %4
  %7 = phi i64 [ %5, %4 ], [ 0, %2 ]
  %8 = icmp eq ptr %1, null
  br i1 %8, label %11, label %9

9:                                                ; preds = %6
  %10 = load i64, ptr %1, align 8, !tbaa !26
  br label %11

11:                                               ; preds = %6, %9
  %12 = phi i64 [ %10, %9 ], [ 0, %6 ]
  %13 = icmp eq i64 %7, %12
  br i1 %13, label %14, label %28

14:                                               ; preds = %11
  br i1 %3, label %18, label %15

15:                                               ; preds = %14
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %17 = load ptr, ptr %16, align 8, !tbaa !20
  br label %18

18:                                               ; preds = %14, %15
  %19 = phi ptr [ %17, %15 ], [ @kPascalEmptyStringData, %14 ]
  br i1 %8, label %23, label %20

20:                                               ; preds = %18
  %21 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %22 = load ptr, ptr %21, align 8, !tbaa !20
  br label %23

23:                                               ; preds = %18, %20
  %24 = phi ptr [ %22, %20 ], [ @kPascalEmptyStringData, %18 ]
  %25 = tail call i32 @memcmp(ptr noundef %19, ptr noundef %24, i64 noundef %7)
  %26 = icmp eq i32 %25, 0
  %27 = zext i1 %26 to i64
  br label %28

28:                                               ; preds = %11, %23
  %29 = phi i64 [ %27, %23 ], [ 0, %11 ]
  ret i64 %29
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare dso_local i32 @memcmp(ptr noundef captures(none), ptr noundef captures(none), i64 noundef) local_unnamed_addr #11

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i64 @pascal_string_pos(ptr noundef readonly captures(address_is_null) %0, ptr noundef readonly captures(address_is_null) %1) local_unnamed_addr #10 {
  %3 = icmp eq ptr %1, null
  br i1 %3, label %7, label %4

4:                                                ; preds = %2
  %5 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %6 = load ptr, ptr %5, align 8, !tbaa !20
  br label %7

7:                                                ; preds = %2, %4
  %8 = phi ptr [ %6, %4 ], [ @kPascalEmptyStringData, %2 ]
  %9 = icmp eq ptr %0, null
  br i1 %9, label %13, label %10

10:                                               ; preds = %7
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %12 = load ptr, ptr %11, align 8, !tbaa !20
  br label %13

13:                                               ; preds = %7, %10
  %14 = phi ptr [ %12, %10 ], [ @kPascalEmptyStringData, %7 ]
  %15 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %8, ptr noundef nonnull dereferenceable(1) %14) #31
  %16 = icmp eq ptr %15, null
  %17 = ptrtoint ptr %15 to i64
  %18 = ptrtoint ptr %8 to i64
  %reass.sub = sub i64 %17, %18
  %19 = add i64 %reass.sub, 1
  %20 = select i1 %16, i64 0, i64 %19
  ret i64 %20
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare dso_local ptr @strstr(ptr noundef, ptr noundef captures(none)) local_unnamed_addr #11

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local ptr @bucle_string_arc_data(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #9 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %6, label %3

3:                                                ; preds = %1
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %5 = load ptr, ptr %4, align 8, !tbaa !20
  br label %6

6:                                                ; preds = %1, %3
  %7 = phi ptr [ %5, %3 ], [ @kPascalEmptyStringData, %1 ]
  ret ptr %7
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @bucle_string_arc_length(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #9 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %5, label %3

3:                                                ; preds = %1
  %4 = load i64, ptr %0, align 8, !tbaa !26
  br label %5

5:                                                ; preds = %1, %3
  %6 = phi i64 [ %4, %3 ], [ 0, %1 ]
  ret i64 %6
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef ptr @bucle_string_arc_length_address(ptr noundef readnone returned captures(ret: address, provenance) %0) local_unnamed_addr #12 {
  ret ptr %0
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @bucle_string_arc_capacity(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #9 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %6, label %3

3:                                                ; preds = %1
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %5 = load i64, ptr %4, align 8, !tbaa !28
  br label %6

6:                                                ; preds = %1, %3
  %7 = phi i64 [ %5, %3 ], [ 0, %1 ]
  ret i64 %7
}

; Function Attrs: nofree nounwind uwtable
define dso_local noundef nonnull ptr @bucle_string_arc_from_bytes(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #7 {
  %3 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %1)
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 16
  %5 = load ptr, ptr %4, align 8, !tbaa !20
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %5, ptr readonly align 1 %0, i64 %1, i1 false)
  %6 = load ptr, ptr %4, align 8, !tbaa !20
  %7 = getelementptr inbounds i8, ptr %6, i64 %1
  store i8 0, ptr %7, align 1, !tbaa !25
  store i64 %1, ptr %3, align 8, !tbaa !26
  ret ptr %3
}

; Function Attrs: nounwind uwtable
define dso_local void @bucle_string_arc_reserve(ptr noundef captures(address) %0, i64 noundef %1) local_unnamed_addr #13 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load i64, ptr %3, align 8, !tbaa !28
  %5 = icmp ugt i64 %1, %4
  br i1 %5, label %6, label %31

6:                                                ; preds = %2
  %7 = icmp ugt i64 %1, 9223372036854775791
  br i1 %7, label %8, label %9

8:                                                ; preds = %6
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str, i64 noundef %1) #31
  unreachable

9:                                                ; preds = %6
  %10 = and i64 %1, 9223372036854775792
  %11 = add nuw nsw i64 %10, 16
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %13 = load ptr, ptr %12, align 8, !tbaa !20
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %15 = icmp eq ptr %13, %14
  br i1 %15, label %16, label %24

16:                                               ; preds = %9
  %17 = tail call ptr @bucle_pool_malloc(i64 noundef range(i64 0, -15) %11) #32
  %18 = icmp eq ptr %17, null
  br i1 %18, label %19, label %20

19:                                               ; preds = %16
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #31
  unreachable

20:                                               ; preds = %16
  %21 = load ptr, ptr %12, align 8, !tbaa !20
  %22 = load i64, ptr %0, align 8, !tbaa !26
  %23 = add i64 %22, 1
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %17, ptr align 1 %21, i64 %23, i1 false)
  br label %28

24:                                               ; preds = %9
  %25 = tail call ptr @bucle_pool_realloc(ptr noundef %13, i64 noundef range(i64 0, -15) %11) #33
  %26 = icmp eq ptr %25, null
  br i1 %26, label %27, label %28

27:                                               ; preds = %24
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #31
  unreachable

28:                                               ; preds = %24, %20
  %29 = phi ptr [ %17, %20 ], [ %25, %24 ]
  store ptr %29, ptr %12, align 8, !tbaa !20
  %30 = or i64 %1, 15
  store i64 %30, ptr %3, align 8, !tbaa !28
  br label %31

31:                                               ; preds = %2, %28
  ret void
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umax.i64(i64, i64) #14

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #15

; Function Attrs: mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @realloc(ptr allocptr noundef captures(none), i64 noundef) local_unnamed_addr #16

; Function Attrs: nofree nounwind uwtable
define dso_local nonnull ptr @pascal_string_concat(ptr noundef readonly captures(address_is_null) %0, ptr noundef readonly captures(address_is_null) %1) local_unnamed_addr #7 {
  %3 = icmp eq ptr %0, null
  br i1 %3, label %6, label %4

4:                                                ; preds = %2
  %5 = load i64, ptr %0, align 8, !tbaa !26
  br label %6

6:                                                ; preds = %2, %4
  %7 = phi i64 [ %5, %4 ], [ 0, %2 ]
  %8 = icmp eq ptr %1, null
  br i1 %8, label %11, label %9

9:                                                ; preds = %6
  %10 = load i64, ptr %1, align 8, !tbaa !26
  br label %11

11:                                               ; preds = %6, %9
  %12 = phi i64 [ %10, %9 ], [ 0, %6 ]
  %13 = add i64 %12, %7
  %14 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %13)
  %15 = getelementptr inbounds nuw i8, ptr %14, i64 16
  %16 = load ptr, ptr %15, align 8, !tbaa !20
  br i1 %3, label %20, label %17

17:                                               ; preds = %11
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %19 = load ptr, ptr %18, align 8, !tbaa !20
  br label %20

20:                                               ; preds = %11, %17
  %21 = phi ptr [ %19, %17 ], [ @kPascalEmptyStringData, %11 ]
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %16, ptr align 1 %21, i64 %7, i1 false)
  %22 = load ptr, ptr %15, align 8, !tbaa !20
  br i1 %8, label %26, label %23

23:                                               ; preds = %20
  %24 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %25 = load ptr, ptr %24, align 8, !tbaa !20
  br label %26

26:                                               ; preds = %20, %23
  %27 = phi ptr [ %25, %23 ], [ @kPascalEmptyStringData, %20 ]
  %28 = getelementptr inbounds i8, ptr %22, i64 %7
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %28, ptr align 1 %27, i64 %12, i1 false)
  %29 = load ptr, ptr %15, align 8, !tbaa !20
  %30 = getelementptr inbounds i8, ptr %29, i64 %13
  store i8 0, ptr %30, align 1, !tbaa !25
  store i64 %13, ptr %14, align 8, !tbaa !26
  ret ptr %14
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smax.i64(i64, i64) #14

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smin.i64(i64, i64) #14

; Function Attrs: nounwind uwtable
define dso_local void @pascal_string_insert(ptr noundef readonly captures(address_is_null) %0, ptr noundef captures(address) %1, i64 noundef %2) local_unnamed_addr #13 {
  %4 = icmp eq ptr %1, null
  %5 = icmp eq ptr %0, null
  %6 = or i1 %5, %4
  br i1 %6, label %67, label %7

7:                                                ; preds = %3
  %8 = load i64, ptr %0, align 8, !tbaa !26
  %9 = icmp eq i64 %8, 0
  br i1 %9, label %67, label %10

10:                                               ; preds = %7
  %11 = load i64, ptr %1, align 8, !tbaa !26
  %12 = add i64 %11, %8
  %13 = add i64 %2, -1
  %14 = tail call i64 @llvm.smax.i64(i64 %13, i64 0)
  %15 = tail call i64 @llvm.smin.i64(i64 %14, i64 %11)
  %16 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %17 = load i64, ptr %16, align 8, !tbaa !28
  %18 = icmp slt i64 %12, %17
  br i1 %18, label %19, label %22

19:                                               ; preds = %10
  %20 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %21 = load ptr, ptr %20, align 8, !tbaa !20
  br label %55

22:                                               ; preds = %10
  %23 = add i64 %12, 16
  %24 = icmp ugt i64 %23, 9223372036854775791
  br i1 %24, label %25, label %26

25:                                               ; preds = %22
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.1, i64 noundef %23) #31
  unreachable

26:                                               ; preds = %22
  %27 = and i64 %12, -16
  %28 = add i64 %27, 32
  %29 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %30 = load ptr, ptr %29, align 8, !tbaa !20
  %31 = getelementptr inbounds nuw i8, ptr %1, i64 24
  %32 = icmp eq ptr %30, %31
  %33 = icmp slt i64 %28, 0
  br i1 %32, label %34, label %45

34:                                               ; preds = %26
  br i1 %33, label %35, label %36

35:                                               ; preds = %34
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.1, i64 noundef range(i64 0, -15) %28) #31
  unreachable

36:                                               ; preds = %34
  %37 = tail call i64 @llvm.umax.i64(i64 range(i64 0, -15) %28, i64 1)
  %38 = tail call ptr @bucle_pool_malloc(i64 noundef range(i64 0, -15) %37) #32
  %39 = icmp eq ptr %38, null
  br i1 %39, label %40, label %41

40:                                               ; preds = %36
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.1) #31
  unreachable

41:                                               ; preds = %36
  %42 = load ptr, ptr %29, align 8, !tbaa !20
  %43 = load i64, ptr %1, align 8, !tbaa !26
  %44 = add i64 %43, 1
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %38, ptr align 1 %42, i64 %44, i1 false)
  br label %52

45:                                               ; preds = %26
  br i1 %33, label %46, label %47

46:                                               ; preds = %45
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.1, i64 noundef range(i64 0, -15) %28) #31
  unreachable

47:                                               ; preds = %45
  %48 = tail call range(i64 0, -15) i64 @llvm.umax.i64(i64 range(i64 0, -15) %28, i64 1)
  %49 = tail call ptr @bucle_pool_realloc(ptr noundef %30, i64 noundef range(i64 0, -15) %48) #33
  %50 = icmp eq ptr %49, null
  br i1 %50, label %51, label %52

51:                                               ; preds = %47
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.1) #31
  unreachable

52:                                               ; preds = %47, %41
  %53 = phi ptr [ %38, %41 ], [ %49, %47 ]
  store ptr %53, ptr %29, align 8, !tbaa !20
  %54 = add nsw i64 %27, 31
  store i64 %54, ptr %16, align 8, !tbaa !28
  br label %55

55:                                               ; preds = %19, %52
  %56 = phi ptr [ %21, %19 ], [ %53, %52 ]
  %57 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %58 = getelementptr inbounds i8, ptr %56, i64 %15
  %59 = getelementptr inbounds i8, ptr %58, i64 %8
  %60 = sub i64 %11, %15
  tail call void @llvm.memmove.p0.p0.i64(ptr nonnull align 1 %59, ptr align 1 %58, i64 %60, i1 false)
  %61 = load ptr, ptr %57, align 8, !tbaa !20
  %62 = getelementptr inbounds i8, ptr %61, i64 %15
  %63 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %64 = load ptr, ptr %63, align 8, !tbaa !20
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %62, ptr align 1 %64, i64 %8, i1 false)
  %65 = load ptr, ptr %57, align 8, !tbaa !20
  %66 = getelementptr inbounds i8, ptr %65, i64 %12
  store i8 0, ptr %66, align 1, !tbaa !25
  store i64 %12, ptr %1, align 8, !tbaa !26
  br label %67

67:                                               ; preds = %55, %7, %3
  ret void
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memmove.p0.p0.i64(ptr writeonly captures(none), ptr readonly captures(none), i64, i1 immarg) #8

; Function Attrs: nofree nounwind uwtable
define dso_local void @write_cstr(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #7 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %6, label %3

3:                                                ; preds = %1
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %5 = load ptr, ptr %4, align 8, !tbaa !20
  br label %6

6:                                                ; preds = %1, %3
  %7 = phi ptr [ %5, %3 ], [ @kPascalEmptyStringData, %1 ]
  %8 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.59, ptr noundef %7) #31
  ret void
}

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #17

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @pascal_set_fill_range(ptr noundef captures(none) %0, i64 noundef %1, i64 noundef %2, i64 noundef %3) local_unnamed_addr #18 {
  %5 = icmp sgt i64 %1, %2
  br i1 %5, label %.loopexit, label %.preheader

.loopexit:                                        ; preds = %.preheader, %4
  ret void

.preheader:                                       ; preds = %4, %.preheader
  %6 = phi i64 [ %14, %.preheader ], [ %1, %4 ]
  %7 = sub i64 %6, %3
  %8 = and i64 %7, 63
  %9 = shl nuw i64 1, %8
  %10 = lshr i64 %7, 6
  %11 = getelementptr inbounds nuw i64, ptr %0, i64 %10
  %12 = load i64, ptr %11, align 8, !tbaa !27
  %13 = or i64 %9, %12
  store i64 %13, ptr %11, align 8, !tbaa !27
  %14 = add i64 %6, 1
  %15 = icmp sgt i64 %14, %2
  br i1 %15, label %.loopexit, label %.preheader, !llvm.loop !29
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local nonnull ptr @bucle_fixed_string_data(ptr noundef readnone captures(ret: address, provenance) %0) local_unnamed_addr #12 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 4
  ret ptr %2
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i64 0, 4294967296) i64 @bucle_fixed_string_length(ptr noundef readonly captures(none) %0) local_unnamed_addr #9 {
  %2 = load i32, ptr %0, align 4, !tbaa !11
  %3 = zext i32 %2 to i64
  ret i64 %3
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @bucle_fixed_string_init_literal(ptr noundef writeonly captures(none) %0, i64 noundef %1, ptr noundef readonly captures(none) %2, i64 noundef %3) local_unnamed_addr #7 {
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
  store i32 %10, ptr %0, align 4, !tbaa !11
  ret void
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define internal fastcc void @bucle_fixed_string_capacity_error(i64 noundef %0, i64 noundef %1) unnamed_addr #19 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.59, ptr noundef nonnull @.str.3) #31
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %0) #31
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.59, ptr noundef nonnull @.str.4) #31
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %1) #31
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #34
  unreachable
}

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #20

; Function Attrs: nounwind uwtable
define dso_local noundef nonnull ptr @bucle_string_view_concat(ptr noundef readonly captures(none) %0, i64 noundef %1, ptr noundef readonly captures(none) %2, i64 noundef %3) local_unnamed_addr #13 {
  %5 = add i64 %3, %1
  %6 = add i64 %5, 1
  %7 = icmp slt i64 %6, 0
  br i1 %7, label %8, label %9

8:                                                ; preds = %4
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.25, i64 noundef %6) #31
  unreachable

9:                                                ; preds = %4
  %10 = tail call i64 @llvm.umax.i64(i64 %6, i64 1)
  %11 = tail call ptr @bucle_pool_malloc(i64 noundef %10) #32
  %12 = icmp eq ptr %11, null
  br i1 %12, label %13, label %14

13:                                               ; preds = %9
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.25) #31
  unreachable

14:                                               ; preds = %9
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %11, ptr align 1 %0, i64 %1, i1 false)
  %15 = getelementptr inbounds i8, ptr %11, i64 %1
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %15, ptr align 1 %2, i64 %3, i1 false)
  %16 = getelementptr inbounds i8, ptr %11, i64 %5
  store i8 0, ptr %16, align 1, !tbaa !25
  %17 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %5)
  %18 = getelementptr inbounds nuw i8, ptr %17, i64 16
  %19 = load ptr, ptr %18, align 8, !tbaa !20
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %19, ptr nonnull readonly align 1 %11, i64 %5, i1 false)
  %20 = load ptr, ptr %18, align 8, !tbaa !20
  %21 = getelementptr inbounds i8, ptr %20, i64 %5
  store i8 0, ptr %21, align 1, !tbaa !25
  store i64 %5, ptr %17, align 8, !tbaa !26
  tail call void @bucle_pool_free(ptr noundef nonnull %11)
  ret ptr %17
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @bucle_arc_refcount(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #21 {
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

; Function Attrs: nounwind uwtable
define dso_local noundef ptr @bucle_string_arc_unique(ptr noundef %0) local_unnamed_addr #22 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %bucle_arc_release.exit, label %bucle_arc_refcount.exit

bucle_arc_refcount.exit:                          ; preds = %1
  %hdr.i = getelementptr i8, ptr %0, i64 -16
  %3 = load i64, ptr %hdr.i, align 4
  %4 = icmp eq i64 %3, 1
  br i1 %4, label %bucle_arc_release.exit, label %do_release.i

do_release.i:                                     ; preds = %bucle_arc_refcount.exit
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %6 = load ptr, ptr %5, align 8, !tbaa !20
  %7 = load i64, ptr %0, align 8, !tbaa !26
  %8 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %7)
  %9 = getelementptr inbounds nuw i8, ptr %8, i64 16
  %10 = load ptr, ptr %9, align 8, !tbaa !20
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %10, ptr readonly align 1 %6, i64 %7, i1 false)
  %11 = load ptr, ptr %9, align 8, !tbaa !20
  %12 = getelementptr inbounds i8, ptr %11, i64 %7
  store i8 0, ptr %12, align 1, !tbaa !25
  store i64 %7, ptr %8, align 8, !tbaa !26
  %rc.i = load i64, ptr %hdr.i, align 8
  %rc1.i = add i64 %rc.i, -1
  store i64 %rc1.i, ptr %hdr.i, align 8
  %13 = icmp eq i64 %rc1.i, 0
  br i1 %13, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %do_release.i
  %tidp.i = getelementptr i8, ptr %0, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %14 = add i32 %tid.i, -1
  %15 = icmp ult i32 %14, 63
  br i1 %15, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %16 = icmp eq ptr %desc.i, null
  br i1 %16, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %17 = icmp eq ptr %dtor.i, null
  br i1 %17, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %0) #31
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @bucle_pool_free(ptr %hdr.i)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %skip_dtor.i, %do_release.i, %1, %bucle_arc_refcount.exit
  %18 = phi ptr [ null, %1 ], [ %0, %bucle_arc_refcount.exit ], [ %8, %do_release.i ], [ %8, %skip_dtor.i ]
  ret ptr %18
}

; Function Attrs: nofree nounwind uwtable
define dso_local range(i64 0, 256) i64 @bucle_string_view_index(ptr noundef readonly captures(none) %0, i64 noundef %1, i64 noundef %2, i64 noundef %3) local_unnamed_addr #7 {
  %5 = sub i64 %2, %3
  %6 = icmp sgt i64 %5, -1
  %7 = icmp slt i64 %5, %1
  %8 = and i1 %6, %7
  br i1 %8, label %10, label %9

9:                                                ; preds = %4
  tail call fastcc void @string_index_error(i64 noundef %2, i64 noundef %1)
  unreachable

10:                                               ; preds = %4
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 %5
  %12 = load i8, ptr %11, align 1, !tbaa !25
  %13 = zext i8 %12 to i64
  ret i64 %13
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define internal fastcc void @string_index_error(i64 noundef %0, i64 noundef %1) unnamed_addr #19 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.59, ptr noundef nonnull @.str.6) #31
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %0) #31
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.59, ptr noundef nonnull @.str.7) #31
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %1) #31
  %putchar = tail call i32 @putchar(i32 10)
  tail call void @exit(i32 noundef 1) #34
  unreachable
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @bucle_string_view_set_index(ptr noundef writeonly captures(none) %0, i64 noundef %1, i64 noundef %2, i64 noundef %3, i64 noundef %4) local_unnamed_addr #7 {
  %6 = sub i64 %2, %3
  %7 = icmp sgt i64 %6, -1
  %8 = icmp slt i64 %6, %1
  %9 = and i1 %7, %8
  br i1 %9, label %11, label %10

10:                                               ; preds = %5
  tail call fastcc void @string_index_error(i64 noundef %2, i64 noundef %1)
  unreachable

11:                                               ; preds = %5
  %12 = trunc i64 %4 to i8
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 %6
  store i8 %12, ptr %13, align 1, !tbaa !25
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @bucle_fixed_string_print(ptr noundef %0) local_unnamed_addr #7 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 4
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.59, ptr noundef nonnull %2) #31
  ret void
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #19 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.59, ptr noundef nonnull @.str.44) #31
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.59, ptr noundef %0) #31
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.68)
  tail call void @exit(i32 noundef 1) #34
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #19 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.59, ptr noundef nonnull @.str.2.57) #31
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.59, ptr noundef %0) #31
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.59, ptr noundef nonnull @.str.3.47) #31
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %1) #31
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.69)
  tail call void @exit(i32 noundef 1) #34
  unreachable
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias ptr @bucle_pool_malloc(i64 noundef %0) local_unnamed_addr #23 {
  %2 = icmp ult i64 %0, 257
  br i1 %2, label %3, label %87

3:                                                ; preds = %1
  %4 = add nuw nsw i64 %0, 15
  %5 = lshr i64 %4, 4
  %6 = tail call range(i64 0, 17) i64 @llvm.umax.i64(i64 %5, i64 1)
  %7 = shl nuw nsw i64 %6, 4
  %8 = add nuw nsw i64 %7, 16
  %9 = getelementptr inbounds nuw ptr, ptr @pool_current_page, i64 %6
  %10 = load ptr, ptr %9, align 8, !tbaa !34
  %11 = icmp eq ptr %10, null
  br i1 %11, label %25, label %12

12:                                               ; preds = %3
  %13 = getelementptr inbounds nuw i8, ptr %10, i64 16
  %14 = load ptr, ptr %13, align 8, !tbaa !36
  %15 = icmp eq ptr %14, null
  br i1 %15, label %16, label %71

16:                                               ; preds = %12
  %17 = getelementptr inbounds nuw i8, ptr %10, i64 32
  %18 = load ptr, ptr %17, align 8, !tbaa !39
  %19 = getelementptr inbounds nuw i8, ptr %10, i64 24
  %20 = load ptr, ptr %19, align 8, !tbaa !40
  %21 = ptrtoint ptr %18 to i64
  %22 = ptrtoint ptr %20 to i64
  %23 = sub i64 %21, %22
  %24 = icmp ult i64 %23, %8
  br i1 %24, label %25, label %76

25:                                               ; preds = %16, %3
  %26 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %6
  %27 = load ptr, ptr %26, align 8, !tbaa !34
  %28 = icmp eq ptr %27, null
  br i1 %28, label %44, label %29

29:                                               ; preds = %25
  %30 = getelementptr inbounds nuw i8, ptr %27, i64 8
  %31 = load ptr, ptr %30, align 8, !tbaa !41
  %32 = icmp eq ptr %31, null
  %33 = load ptr, ptr %27, align 8, !tbaa !42
  br i1 %32, label %35, label %34

34:                                               ; preds = %29
  store ptr %33, ptr %31, align 8, !tbaa !42
  br label %40

35:                                               ; preds = %29
  %36 = getelementptr inbounds nuw i8, ptr %27, i64 44
  %37 = load i32, ptr %36, align 4, !tbaa !43
  %38 = zext i32 %37 to i64
  %39 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %38
  store ptr %33, ptr %39, align 8, !tbaa !34
  br label %40

40:                                               ; preds = %35, %34
  %41 = icmp eq ptr %33, null
  br i1 %41, label %66, label %42

42:                                               ; preds = %40
  %43 = getelementptr inbounds nuw i8, ptr %33, i64 8
  store ptr %31, ptr %43, align 8, !tbaa !41
  br label %66

44:                                               ; preds = %25
  %45 = load ptr, ptr @pool_empty_pages, align 8, !tbaa !34
  %46 = icmp eq ptr %45, null
  br i1 %46, label %51, label %47

47:                                               ; preds = %44
  %48 = load ptr, ptr %45, align 8, !tbaa !42
  store ptr %48, ptr @pool_empty_pages, align 8, !tbaa !34
  %49 = load i32, ptr @pool_empty_count, align 4, !tbaa !11
  %50 = add i32 %49, -1
  store i32 %50, ptr @pool_empty_count, align 4, !tbaa !11
  br label %57

51:                                               ; preds = %44
  %52 = tail call dereferenceable_or_null(65536) ptr @malloc(i64 noundef 65536) #32
  %53 = icmp eq ptr %52, null
  br i1 %53, label %98, label %54

54:                                               ; preds = %51
  %55 = getelementptr inbounds nuw i8, ptr %52, i64 65536
  %56 = getelementptr inbounds nuw i8, ptr %52, i64 32
  store ptr %55, ptr %56, align 8, !tbaa !39
  br label %57

57:                                               ; preds = %47, %54
  %58 = phi ptr [ %45, %47 ], [ %52, %54 ]
  %59 = getelementptr inbounds nuw i8, ptr %58, i64 48
  store i32 0, ptr %59, align 8, !tbaa !44
  %60 = trunc nuw nsw i64 %6 to i32
  %61 = getelementptr inbounds nuw i8, ptr %58, i64 44
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %58, i8 0, i64 16, i1 false)
  store i32 %60, ptr %61, align 4, !tbaa !43
  %62 = getelementptr inbounds nuw i8, ptr %58, i64 16
  store ptr null, ptr %62, align 8, !tbaa !36
  %63 = getelementptr inbounds nuw i8, ptr %58, i64 64
  %64 = getelementptr inbounds nuw i8, ptr %58, i64 24
  store ptr %63, ptr %64, align 8, !tbaa !40
  %65 = getelementptr inbounds nuw i8, ptr %58, i64 40
  store i32 0, ptr %65, align 8, !tbaa !45
  store ptr %58, ptr %9, align 8, !tbaa !34
  br label %76

66:                                               ; preds = %42, %40
  %67 = getelementptr inbounds nuw i8, ptr %27, i64 48
  store i32 0, ptr %67, align 8, !tbaa !44
  %68 = getelementptr inbounds nuw i8, ptr %27, i64 16
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %27, i8 0, i64 16, i1 false)
  %69 = load ptr, ptr %68, align 8, !tbaa !36
  store ptr %27, ptr %9, align 8, !tbaa !34
  %70 = icmp eq ptr %69, null
  br i1 %70, label %._crit_edge, label %71

._crit_edge:                                      ; preds = %66
  %.phi.trans.insert = getelementptr inbounds nuw i8, ptr %27, i64 24
  %.pre = load ptr, ptr %.phi.trans.insert, align 8, !tbaa !40
  br label %76

71:                                               ; preds = %12, %66
  %72 = phi ptr [ %27, %66 ], [ %10, %12 ]
  %73 = phi ptr [ %69, %66 ], [ %14, %12 ]
  %74 = getelementptr inbounds nuw i8, ptr %72, i64 16
  %75 = load ptr, ptr %73, align 8, !tbaa !46
  store ptr %75, ptr %74, align 8, !tbaa !36
  br label %81

76:                                               ; preds = %._crit_edge, %16, %57
  %77 = phi ptr [ %63, %57 ], [ %.pre, %._crit_edge ], [ %20, %16 ]
  %78 = phi ptr [ %58, %57 ], [ %27, %._crit_edge ], [ %10, %16 ]
  %79 = getelementptr inbounds nuw i8, ptr %78, i64 24
  %80 = getelementptr inbounds nuw i8, ptr %77, i64 %8
  store ptr %80, ptr %79, align 8, !tbaa !40
  br label %81

81:                                               ; preds = %76, %71
  %82 = phi ptr [ %72, %71 ], [ %78, %76 ]
  %83 = phi ptr [ %73, %71 ], [ %77, %76 ]
  %84 = getelementptr inbounds nuw i8, ptr %82, i64 40
  %85 = load i32, ptr %84, align 8, !tbaa !45
  %86 = add i32 %85, 1
  store i32 %86, ptr %84, align 8, !tbaa !45
  store ptr %82, ptr %83, align 8, !tbaa !48
  br label %94

87:                                               ; preds = %1
  %88 = icmp ugt i64 %0, -17
  br i1 %88, label %98, label %89

89:                                               ; preds = %87
  %90 = add nuw i64 %0, 16
  %91 = tail call ptr @malloc(i64 noundef range(i64 273, 0) %90) #32
  %92 = icmp eq ptr %91, null
  br i1 %92, label %98, label %93

93:                                               ; preds = %89
  store ptr null, ptr %91, align 8, !tbaa !48
  br label %94

94:                                               ; preds = %81, %93
  %95 = phi ptr [ %91, %93 ], [ %83, %81 ]
  %96 = getelementptr inbounds nuw i8, ptr %95, i64 8
  store i64 5498700876338124098, ptr %96, align 8, !tbaa !50
  %97 = getelementptr inbounds nuw i8, ptr %95, i64 16
  br label %98

98:                                               ; preds = %94, %51, %89, %87
  %99 = phi ptr [ null, %87 ], [ null, %89 ], [ null, %51 ], [ %97, %94 ]
  ret ptr %99
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #24

; Function Attrs: nounwind allockind("free") uwtable
define dso_local void @bucle_pool_free(ptr allocptr noundef %0) local_unnamed_addr #25 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %64, label %3

3:                                                ; preds = %1
  %4 = getelementptr inbounds i8, ptr %0, i64 -8
  %5 = load i64, ptr %4, align 8, !tbaa !50
  %6 = icmp eq i64 %5, 5498700876338124098
  br i1 %6, label %8, label %7, !prof !51

7:                                                ; preds = %3
  tail call fastcc void @pool_foreign_block(ptr noundef nonnull @.str.55) #35
  unreachable

8:                                                ; preds = %3
  %9 = getelementptr inbounds i8, ptr %0, i64 -16
  %10 = load ptr, ptr %9, align 8, !tbaa !48
  %11 = icmp eq ptr %10, null
  br i1 %11, label %12, label %13

12:                                               ; preds = %8
  tail call void @free(ptr noundef nonnull %9)
  br label %64

13:                                               ; preds = %8
  %14 = getelementptr inbounds nuw i8, ptr %10, i64 16
  %15 = load ptr, ptr %14, align 8, !tbaa !36
  store ptr %15, ptr %9, align 8, !tbaa !46
  store ptr %9, ptr %14, align 8, !tbaa !36
  %16 = getelementptr inbounds nuw i8, ptr %10, i64 40
  %17 = load i32, ptr %16, align 8, !tbaa !45
  %18 = add i32 %17, -1
  store i32 %18, ptr %16, align 8, !tbaa !45
  %19 = getelementptr inbounds nuw i8, ptr %10, i64 44
  %20 = load i32, ptr %19, align 4, !tbaa !43
  %21 = zext i32 %20 to i64
  %22 = getelementptr inbounds nuw ptr, ptr @pool_current_page, i64 %21
  %23 = load ptr, ptr %22, align 8, !tbaa !34
  %24 = icmp eq ptr %10, %23
  %25 = icmp eq i32 %18, 0
  br i1 %24, label %26, label %30

26:                                               ; preds = %13
  br i1 %25, label %27, label %64

27:                                               ; preds = %26
  store ptr null, ptr %14, align 8, !tbaa !36
  %28 = getelementptr inbounds nuw i8, ptr %10, i64 64
  %29 = getelementptr inbounds nuw i8, ptr %10, i64 24
  store ptr %28, ptr %29, align 8, !tbaa !40
  store i32 0, ptr %16, align 8, !tbaa !45
  br label %64

30:                                               ; preds = %13
  %31 = getelementptr inbounds nuw i8, ptr %10, i64 48
  %32 = load i32, ptr %31, align 8, !tbaa !44
  %33 = icmp eq i32 %32, 0
  br i1 %25, label %34, label %55

34:                                               ; preds = %30
  br i1 %33, label %48, label %35

35:                                               ; preds = %34
  %36 = getelementptr inbounds nuw i8, ptr %10, i64 8
  %37 = load ptr, ptr %36, align 8, !tbaa !41
  %38 = icmp eq ptr %37, null
  %39 = load ptr, ptr %10, align 8, !tbaa !42
  br i1 %38, label %41, label %40

40:                                               ; preds = %35
  store ptr %39, ptr %37, align 8, !tbaa !42
  br label %43

41:                                               ; preds = %35
  %42 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %21
  store ptr %39, ptr %42, align 8, !tbaa !34
  br label %43

43:                                               ; preds = %41, %40
  %44 = icmp eq ptr %39, null
  br i1 %44, label %47, label %45

45:                                               ; preds = %43
  %46 = getelementptr inbounds nuw i8, ptr %39, i64 8
  store ptr %37, ptr %46, align 8, !tbaa !41
  br label %47

47:                                               ; preds = %43, %45
  store i32 0, ptr %31, align 8, !tbaa !44
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %10, i8 0, i64 16, i1 false)
  br label %48

48:                                               ; preds = %47, %34
  %49 = load i32, ptr @pool_empty_count, align 4, !tbaa !11
  %50 = icmp ugt i32 %49, 15
  br i1 %50, label %51, label %52

51:                                               ; preds = %48
  tail call void @free(ptr noundef nonnull %10)
  br label %64

52:                                               ; preds = %48
  %53 = load ptr, ptr @pool_empty_pages, align 8, !tbaa !34
  store ptr %53, ptr %10, align 8, !tbaa !42
  store ptr %10, ptr @pool_empty_pages, align 8, !tbaa !34
  %54 = add nuw nsw i32 %49, 1
  store i32 %54, ptr @pool_empty_count, align 4, !tbaa !11
  br label %64

55:                                               ; preds = %30
  br i1 %33, label %56, label %64

56:                                               ; preds = %55
  %57 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %21
  %58 = load ptr, ptr %57, align 8, !tbaa !34
  %59 = getelementptr inbounds nuw i8, ptr %10, i64 8
  store ptr null, ptr %59, align 8, !tbaa !41
  store ptr %58, ptr %10, align 8, !tbaa !42
  %60 = icmp eq ptr %58, null
  br i1 %60, label %63, label %61

61:                                               ; preds = %56
  %62 = getelementptr inbounds nuw i8, ptr %58, i64 8
  store ptr %10, ptr %62, align 8, !tbaa !41
  br label %63

63:                                               ; preds = %56, %61
  store ptr %10, ptr %57, align 8, !tbaa !34
  store i32 1, ptr %31, align 8, !tbaa !44
  br label %64

64:                                               ; preds = %12, %55, %63, %26, %27, %52, %51, %1
  ret void
}

; Function Attrs: cold nofree noinline noreturn nounwind optsize uwtable
define internal fastcc void @pool_foreign_block(ptr noundef %0) unnamed_addr #26 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.59, ptr noundef nonnull @.str.2.57) #31
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.59, ptr noundef %0) #31
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.70)
  tail call void @exit(i32 noundef 1) #34
  unreachable
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias ptr @bucle_pool_calloc(i64 noundef %0, i64 noundef %1) local_unnamed_addr #27 {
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
  %18 = tail call ptr @calloc(i64 noundef 1, i64 noundef range(i64 273, 0) %17) #36
  %19 = icmp eq ptr %18, null
  br i1 %19, label %23, label %20

20:                                               ; preds = %16
  %21 = getelementptr inbounds nuw i8, ptr %18, i64 8
  store i64 5498700876338124098, ptr %21, align 8, !tbaa !50
  %22 = getelementptr inbounds nuw i8, ptr %18, i64 16
  br label %23

23:                                               ; preds = %13, %10, %14, %16, %20, %4
  %24 = phi ptr [ null, %4 ], [ null, %14 ], [ null, %10 ], [ %11, %13 ], [ %22, %20 ], [ null, %16 ]
  ret ptr %24
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare { i64, i1 } @llvm.umul.with.overflow.i64(i64, i64) #14

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @calloc(i64 noundef, i64 noundef) local_unnamed_addr #28

; Function Attrs: nounwind allockind("realloc") allocsize(1) uwtable
define dso_local noalias ptr @bucle_pool_realloc(ptr allocptr noundef %0, i64 noundef %1) local_unnamed_addr #29 {
  %3 = icmp eq ptr %0, null
  br i1 %3, label %4, label %6

4:                                                ; preds = %2
  %5 = tail call ptr @bucle_pool_malloc(i64 noundef %1)
  br label %36

6:                                                ; preds = %2
  %7 = getelementptr inbounds i8, ptr %0, i64 -8
  %8 = load i64, ptr %7, align 8, !tbaa !50
  %9 = icmp eq i64 %8, 5498700876338124098
  br i1 %9, label %11, label %10, !prof !51

10:                                               ; preds = %6
  tail call fastcc void @pool_foreign_block(ptr noundef nonnull @.str.1.56) #35
  unreachable

11:                                               ; preds = %6
  %12 = getelementptr inbounds i8, ptr %0, i64 -16
  %13 = icmp eq i64 %1, 0
  br i1 %13, label %14, label %15

14:                                               ; preds = %11
  tail call void @bucle_pool_free(ptr noundef nonnull %0)
  br label %36

15:                                               ; preds = %11
  %16 = load ptr, ptr %12, align 8, !tbaa !48
  %17 = icmp eq ptr %16, null
  br i1 %17, label %18, label %26

18:                                               ; preds = %15
  %19 = icmp ugt i64 %1, -17
  br i1 %19, label %36, label %20

20:                                               ; preds = %18
  %21 = add nuw i64 %1, 16
  %22 = tail call ptr @realloc(ptr noundef nonnull %12, i64 noundef range(i64 17, 0) %21) #33
  %23 = icmp eq ptr %22, null
  %24 = getelementptr inbounds nuw i8, ptr %22, i64 16
  %25 = select i1 %23, ptr null, ptr %24
  br label %36

26:                                               ; preds = %15
  %27 = getelementptr inbounds nuw i8, ptr %16, i64 44
  %28 = load i32, ptr %27, align 4, !tbaa !43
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
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #30

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #30

attributes #0 = { uwtable }
attributes #1 = { nofree nounwind uwtable }
attributes #2 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable }
attributes #3 = { mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #4 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #5 = { nofree nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #6 = { mustprogress nofree nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #7 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #8 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #9 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #10 = { mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #11 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: read) "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #12 = { mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #13 = { nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #14 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #15 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #16 = { mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #17 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #18 = { nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #19 = { cold nofree noreturn nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #20 = { nofree noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #21 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #22 = { nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #23 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(readwrite, target_mem0: none, target_mem1: none) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #24 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #25 = { nounwind allockind("free") uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #26 = { cold nofree noinline noreturn nounwind optsize uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #27 = { mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(readwrite, target_mem0: none, target_mem1: none) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #28 = { mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #29 = { nounwind allockind("realloc") allocsize(1) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #30 = { nofree nounwind }
attributes #31 = { nounwind }
attributes #32 = { allocsize(0) }
attributes #33 = { allocsize(1) }
attributes #34 = { cold noreturn nounwind }
attributes #35 = { cold noreturn }
attributes #36 = { allocsize(0,1) }

!llvm.dbg.cu = !{!0, !2, !4, !6, !8}
!llvm.ident = !{!10}
!llvm.errno.tbaa = !{!11}
!llvm.module.flags = !{!15, !16, !17, !18, !19}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "languages/pascalli/runtime\\pascalli_string_rt.c", directory: ".")
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "languages/pascalli/runtime\\pascalli_set_rt.c", directory: ".")
!4 = distinct !DICompileUnit(language: DW_LANG_C11, file: !5, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!5 = !DIFile(filename: "src/compiler/backend/runtime/fragments\\bucle_string_rt.c", directory: ".")
!6 = distinct !DICompileUnit(language: DW_LANG_C11, file: !7, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!7 = !DIFile(filename: "src/compiler/backend/runtime/fragments\\bucle_oom_rt.c", directory: ".")
!8 = distinct !DICompileUnit(language: DW_LANG_C11, file: !9, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!9 = !DIFile(filename: "src/compiler/backend/runtime/fragments\\bucle_pool_rt.c", directory: ".")
!10 = !{!"clang version 22.1.8"}
!11 = !{!12, !12, i64 0}
!12 = !{!"int", !13, i64 0}
!13 = !{!"omnipotent char", !14, i64 0}
!14 = !{!"Simple C/C++ TBAA"}
!15 = !{i32 2, !"Debug Info Version", i32 3}
!16 = !{i32 1, !"wchar_size", i32 2}
!17 = !{i32 8, !"PIC Level", i32 2}
!18 = !{i32 7, !"uwtable", i32 2}
!19 = !{i32 1, !"MaxTLSAlign", i32 65536}
!20 = !{!21, !23, i64 16}
!21 = !{!"BucleString", !22, i64 0, !22, i64 8, !23, i64 16}
!22 = !{!"long long", !13, i64 0}
!23 = !{!"p1 omnipotent char", !24, i64 0}
!24 = !{!"any pointer", !13, i64 0}
!25 = !{!13, !13, i64 0}
!26 = !{!21, !22, i64 0}
!27 = !{!22, !22, i64 0}
!28 = !{!21, !22, i64 8}
!29 = distinct !{!29, !30, !31, !32, !33}
!30 = !{!"llvm.loop.mustprogress"}
!31 = !{!"llvm.loop.vectorize.width", i32 1}
!32 = !{!"llvm.loop.interleave.count", i32 1}
!33 = !{!"llvm.loop.unroll.runtime.disable"}
!34 = !{!35, !35, i64 0}
!35 = !{!"p1 _ZTS8PoolPage", !24, i64 0}
!36 = !{!37, !38, i64 16}
!37 = !{!"PoolPage", !35, i64 0, !35, i64 8, !38, i64 16, !23, i64 24, !23, i64 32, !12, i64 40, !12, i64 44, !12, i64 48}
!38 = !{!"p1 _ZTS8PoolFree", !24, i64 0}
!39 = !{!37, !23, i64 32}
!40 = !{!37, !23, i64 24}
!41 = !{!37, !35, i64 8}
!42 = !{!37, !35, i64 0}
!43 = !{!37, !12, i64 44}
!44 = !{!37, !12, i64 48}
!45 = !{!37, !12, i64 40}
!46 = !{!47, !38, i64 0}
!47 = !{!"PoolFree", !38, i64 0}
!48 = !{!49, !35, i64 0}
!49 = !{!"PoolHeader", !35, i64 0, !22, i64 8}
!50 = !{!49, !22, i64 8}
!51 = !{!"branch_weights", !"expected", i32 2000, i32 1}
