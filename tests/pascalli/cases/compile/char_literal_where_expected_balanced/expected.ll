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
  %hdr.i9 = getelementptr i8, ptr %12, i64 -16
  %rc.i10 = load i64, ptr %hdr.i9, align 4
  %rc1.i = add i64 %rc.i10, -1
  store i64 %rc1.i, ptr %hdr.i9, align 4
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
  tail call void @bucle_pool_free(ptr %hdr.i9)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %pascal_strings_init.exit, %do_release.i, %skip_dtor.i
  store ptr %6, ptr @__bucle.src.1.s, align 8
  %rc.i13 = load i64, ptr %hdr.i, align 4
  %rc1.i14 = add i64 %rc.i13, -1
  store i64 %rc1.i14, ptr %hdr.i, align 4
  %19 = icmp eq i64 %rc1.i14, 0
  br i1 %19, label %do_free.i15, label %bucle_arc_release.exit27

do_free.i15:                                      ; preds = %bucle_arc_release.exit
  %tidp.i16 = getelementptr i8, ptr %6, i64 -8
  %tid.i17 = load i32, ptr %tidp.i16, align 4
  %20 = add i32 %tid.i17, -1
  %21 = icmp ult i32 %20, 63
  br i1 %21, label %lookup_desc.i19, label %skip_dtor.i18

lookup_desc.i19:                                  ; preds = %do_free.i15
  %idx.i20 = zext nneg i32 %tid.i17 to i64
  %slot.i21 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i20
  %desc.i22 = load ptr, ptr %slot.i21, align 8
  %22 = icmp eq ptr %desc.i22, null
  br i1 %22, label %skip_dtor.i18, label %read_dtor.i23

read_dtor.i23:                                    ; preds = %lookup_desc.i19
  %dtorp.i24 = getelementptr inbounds nuw i8, ptr %desc.i22, i64 16
  %dtor.i25 = load ptr, ptr %dtorp.i24, align 8
  %23 = icmp eq ptr %dtor.i25, null
  br i1 %23, label %skip_dtor.i18, label %call_dtor.i26

call_dtor.i26:                                    ; preds = %read_dtor.i23
  tail call void %dtor.i25(ptr nonnull %6)
  br label %skip_dtor.i18

skip_dtor.i18:                                    ; preds = %call_dtor.i26, %read_dtor.i23, %lookup_desc.i19, %do_free.i15
  tail call void @bucle_pool_free(ptr %hdr.i)
  br label %bucle_arc_release.exit27

bucle_arc_release.exit27:                         ; preds = %bucle_arc_release.exit, %skip_dtor.i18
  %24 = load ptr, ptr @__bucle.src.1.s, align 8
  %25 = icmp eq ptr %24, null
  br i1 %25, label %bucle_string_arc_length.exit.thread, label %bucle_arc_refcount.exit.i

bucle_arc_refcount.exit.i:                        ; preds = %bucle_arc_release.exit27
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
  %idx.i.i28 = zext nneg i32 %tid.i.i to i64
  %slot.i.i29 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i28
  %desc.i.i = load ptr, ptr %slot.i.i29, align 8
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

bucle_string_arc_length.exit.thread:              ; preds = %bucle_arc_release.exit27, %bucle_string_arc_length.exit
  %43 = phi i64 [ %41, %bucle_string_arc_length.exit ], [ 0, %bucle_arc_release.exit27 ]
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
  %hdr.i31 = getelementptr i8, ptr %47, i64 -16
  %rc.i32 = load i64, ptr %hdr.i31, align 8
  %rc1.i33 = add i64 %rc.i32, -1
  store i64 %rc1.i33, ptr %hdr.i31, align 8
  %52 = icmp eq i64 %rc1.i33, 0
  br i1 %52, label %do_free.i34, label %bucle_arc_release.exit46

do_free.i34:                                      ; preds = %bucle_string_view_set_index.exit
  %tidp.i35 = getelementptr i8, ptr %47, i64 -8
  %tid.i36 = load i32, ptr %tidp.i35, align 4
  %53 = add i32 %tid.i36, -1
  %54 = icmp ult i32 %53, 63
  br i1 %54, label %lookup_desc.i38, label %skip_dtor.i37

lookup_desc.i38:                                  ; preds = %do_free.i34
  %idx.i39 = zext nneg i32 %tid.i36 to i64
  %slot.i40 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i39
  %desc.i41 = load ptr, ptr %slot.i40, align 8
  %55 = icmp eq ptr %desc.i41, null
  br i1 %55, label %skip_dtor.i37, label %read_dtor.i42

read_dtor.i42:                                    ; preds = %lookup_desc.i38
  %dtorp.i43 = getelementptr inbounds nuw i8, ptr %desc.i41, i64 16
  %dtor.i44 = load ptr, ptr %dtorp.i43, align 8
  %56 = icmp eq ptr %dtor.i44, null
  br i1 %56, label %skip_dtor.i37, label %call_dtor.i45

call_dtor.i45:                                    ; preds = %read_dtor.i42
  tail call void %dtor.i44(ptr nonnull %47)
  br label %skip_dtor.i37

skip_dtor.i37:                                    ; preds = %call_dtor.i45, %read_dtor.i42, %lookup_desc.i38, %do_free.i34
  tail call void @bucle_pool_free(ptr %hdr.i31)
  br label %bucle_arc_release.exit46

bucle_arc_release.exit46:                         ; preds = %bucle_string_view_set_index.exit, %skip_dtor.i37
  %57 = load i32, ptr @__bucle.src.1.f, align 8, !tbaa !11
  %58 = icmp ugt i32 %57, 3
  br i1 %58, label %bucle_string_view_set_index.exit47, label %59

59:                                               ; preds = %bucle_arc_release.exit46
  %60 = zext nneg i32 %57 to i64
  tail call fastcc void @string_index_error(i64 noundef 4, i64 noundef %60)
  unreachable

bucle_string_view_set_index.exit47:               ; preds = %bucle_arc_release.exit46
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
  %hdr.i48 = getelementptr i8, ptr %61, i64 -16
  %rc.i49 = load i64, ptr %hdr.i48, align 8
  %66 = add i64 %rc.i49, 1
  store i64 %66, ptr %hdr.i48, align 8
  %67 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.3.box, i64 8), align 8
  %68 = icmp eq ptr %67, null
  br i1 %68, label %bucle_arc_release.exit66, label %do_release.i50

do_release.i50:                                   ; preds = %bucle_string_view_set_index.exit47
  %hdr.i51 = getelementptr i8, ptr %67, i64 -16
  %rc.i52 = load i64, ptr %hdr.i51, align 4
  %rc1.i53 = add i64 %rc.i52, -1
  store i64 %rc1.i53, ptr %hdr.i51, align 4
  %69 = icmp eq i64 %rc1.i53, 0
  br i1 %69, label %do_free.i54, label %bucle_arc_release.exit66

do_free.i54:                                      ; preds = %do_release.i50
  %tidp.i55 = getelementptr i8, ptr %67, i64 -8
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
  tail call void %dtor.i64(ptr nonnull %67)
  br label %skip_dtor.i57

skip_dtor.i57:                                    ; preds = %call_dtor.i65, %read_dtor.i62, %lookup_desc.i58, %do_free.i54
  tail call void @bucle_pool_free(ptr %hdr.i51)
  br label %bucle_arc_release.exit66

bucle_arc_release.exit66:                         ; preds = %bucle_string_view_set_index.exit47, %do_release.i50, %skip_dtor.i57
  store ptr %61, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.3.box, i64 8), align 8
  %rc.i69 = load i64, ptr %hdr.i48, align 4
  %rc1.i70 = add i64 %rc.i69, -1
  store i64 %rc1.i70, ptr %hdr.i48, align 4
  %74 = icmp eq i64 %rc1.i70, 0
  br i1 %74, label %do_free.i71, label %bucle_arc_release.exit83

do_free.i71:                                      ; preds = %bucle_arc_release.exit66
  %tidp.i72 = getelementptr i8, ptr %61, i64 -8
  %tid.i73 = load i32, ptr %tidp.i72, align 4
  %75 = add i32 %tid.i73, -1
  %76 = icmp ult i32 %75, 63
  br i1 %76, label %lookup_desc.i75, label %skip_dtor.i74

lookup_desc.i75:                                  ; preds = %do_free.i71
  %idx.i76 = zext nneg i32 %tid.i73 to i64
  %slot.i77 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i76
  %desc.i78 = load ptr, ptr %slot.i77, align 8
  %77 = icmp eq ptr %desc.i78, null
  br i1 %77, label %skip_dtor.i74, label %read_dtor.i79

read_dtor.i79:                                    ; preds = %lookup_desc.i75
  %dtorp.i80 = getelementptr inbounds nuw i8, ptr %desc.i78, i64 16
  %dtor.i81 = load ptr, ptr %dtorp.i80, align 8
  %78 = icmp eq ptr %dtor.i81, null
  br i1 %78, label %skip_dtor.i74, label %call_dtor.i82

call_dtor.i82:                                    ; preds = %read_dtor.i79
  tail call void %dtor.i81(ptr nonnull %61)
  br label %skip_dtor.i74

skip_dtor.i74:                                    ; preds = %call_dtor.i82, %read_dtor.i79, %lookup_desc.i75, %do_free.i71
  tail call void @bucle_pool_free(ptr %hdr.i48)
  br label %bucle_arc_release.exit83

bucle_arc_release.exit83:                         ; preds = %bucle_arc_release.exit66, %skip_dtor.i74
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

90:                                               ; preds = %bucle_arc_release.exit83
  %91 = getelementptr inbounds nuw i8, ptr %88, i64 16
  %92 = load ptr, ptr %91, align 8, !tbaa !20
  br label %write_cstr.exit

write_cstr.exit:                                  ; preds = %bucle_arc_release.exit83, %90
  %93 = phi ptr [ %92, %90 ], [ @kPascalEmptyStringData, %bucle_arc_release.exit83 ]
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
  %putchar.i84 = tail call i32 @putchar(i32 %111)
  %112 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.3.box, i64 8), align 8
  %113 = icmp eq ptr %112, null
  br i1 %113, label %write_cstr.exit85, label %114

114:                                              ; preds = %write_cstr.exit
  %115 = getelementptr inbounds nuw i8, ptr %112, i64 16
  %116 = load ptr, ptr %115, align 8, !tbaa !20
  br label %write_cstr.exit85

write_cstr.exit85:                                ; preds = %write_cstr.exit, %114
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
  %putchar.i86 = tail call i32 @putchar(i32 %127)
  %128 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.3.row, i64 8), align 8
  %129 = trunc i64 %128 to i32
  %putchar.i87 = tail call i32 @putchar(i32 %129)
  %130 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.3.row, i64 16), align 16
  %131 = trunc i64 %130 to i32
  %putchar.i88 = tail call i32 @putchar(i32 %131)
  %putchar.i89 = tail call i32 @putchar(i32 10)
  %hdr.i91 = getelementptr i8, ptr %119, i64 -16
  %rc.i92 = load i64, ptr %hdr.i91, align 8
  %rc1.i93 = add i64 %rc.i92, -1
  store i64 %rc1.i93, ptr %hdr.i91, align 8
  %132 = icmp eq i64 %rc1.i93, 0
  br i1 %132, label %do_free.i94, label %bucle_arc_release.exit106

do_free.i94:                                      ; preds = %write_cstr.exit85
  %tidp.i95 = getelementptr i8, ptr %119, i64 -8
  %tid.i96 = load i32, ptr %tidp.i95, align 4
  %133 = add i32 %tid.i96, -1
  %134 = icmp ult i32 %133, 63
  br i1 %134, label %lookup_desc.i98, label %skip_dtor.i97

lookup_desc.i98:                                  ; preds = %do_free.i94
  %idx.i99 = zext nneg i32 %tid.i96 to i64
  %slot.i100 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i99
  %desc.i101 = load ptr, ptr %slot.i100, align 8
  %135 = icmp eq ptr %desc.i101, null
  br i1 %135, label %skip_dtor.i97, label %read_dtor.i102

read_dtor.i102:                                   ; preds = %lookup_desc.i98
  %dtorp.i103 = getelementptr inbounds nuw i8, ptr %desc.i101, i64 16
  %dtor.i104 = load ptr, ptr %dtorp.i103, align 8
  %136 = icmp eq ptr %dtor.i104, null
  br i1 %136, label %skip_dtor.i97, label %call_dtor.i105

call_dtor.i105:                                   ; preds = %read_dtor.i102
  tail call void %dtor.i104(ptr nonnull %119)
  br label %skip_dtor.i97

skip_dtor.i97:                                    ; preds = %call_dtor.i105, %read_dtor.i102, %lookup_desc.i98, %do_free.i94
  tail call void @bucle_pool_free(ptr %hdr.i91)
  br label %bucle_arc_release.exit106

bucle_arc_release.exit106:                        ; preds = %write_cstr.exit85, %skip_dtor.i97
  %hdr.i108 = getelementptr i8, ptr %103, i64 -16
  %rc.i109 = load i64, ptr %hdr.i108, align 4
  %rc1.i110 = add i64 %rc.i109, -1
  store i64 %rc1.i110, ptr %hdr.i108, align 4
  %137 = icmp eq i64 %rc1.i110, 0
  br i1 %137, label %do_free.i111, label %bucle_arc_release.exit123

do_free.i111:                                     ; preds = %bucle_arc_release.exit106
  %tidp.i112 = getelementptr i8, ptr %103, i64 -8
  %tid.i113 = load i32, ptr %tidp.i112, align 4
  %138 = add i32 %tid.i113, -1
  %139 = icmp ult i32 %138, 63
  br i1 %139, label %lookup_desc.i115, label %skip_dtor.i114

lookup_desc.i115:                                 ; preds = %do_free.i111
  %idx.i116 = zext nneg i32 %tid.i113 to i64
  %slot.i117 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i116
  %desc.i118 = load ptr, ptr %slot.i117, align 8
  %140 = icmp eq ptr %desc.i118, null
  br i1 %140, label %skip_dtor.i114, label %read_dtor.i119

read_dtor.i119:                                   ; preds = %lookup_desc.i115
  %dtorp.i120 = getelementptr inbounds nuw i8, ptr %desc.i118, i64 16
  %dtor.i121 = load ptr, ptr %dtorp.i120, align 8
  %141 = icmp eq ptr %dtor.i121, null
  br i1 %141, label %skip_dtor.i114, label %call_dtor.i122

call_dtor.i122:                                   ; preds = %read_dtor.i119
  tail call void %dtor.i121(ptr nonnull %103)
  br label %skip_dtor.i114

skip_dtor.i114:                                   ; preds = %call_dtor.i122, %read_dtor.i119, %lookup_desc.i115, %do_free.i111
  tail call void @bucle_pool_free(ptr %hdr.i108)
  br label %bucle_arc_release.exit123

bucle_arc_release.exit123:                        ; preds = %bucle_arc_release.exit106, %skip_dtor.i114
  %hdr.i125 = getelementptr i8, ptr %95, i64 -16
  %rc.i126 = load i64, ptr %hdr.i125, align 4
  %rc1.i127 = add i64 %rc.i126, -1
  store i64 %rc1.i127, ptr %hdr.i125, align 4
  %142 = icmp eq i64 %rc1.i127, 0
  br i1 %142, label %do_free.i128, label %bucle_arc_release.exit140

do_free.i128:                                     ; preds = %bucle_arc_release.exit123
  %tidp.i129 = getelementptr i8, ptr %95, i64 -8
  %tid.i130 = load i32, ptr %tidp.i129, align 4
  %143 = add i32 %tid.i130, -1
  %144 = icmp ult i32 %143, 63
  br i1 %144, label %lookup_desc.i132, label %skip_dtor.i131

lookup_desc.i132:                                 ; preds = %do_free.i128
  %idx.i133 = zext nneg i32 %tid.i130 to i64
  %slot.i134 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i133
  %desc.i135 = load ptr, ptr %slot.i134, align 8
  %145 = icmp eq ptr %desc.i135, null
  br i1 %145, label %skip_dtor.i131, label %read_dtor.i136

read_dtor.i136:                                   ; preds = %lookup_desc.i132
  %dtorp.i137 = getelementptr inbounds nuw i8, ptr %desc.i135, i64 16
  %dtor.i138 = load ptr, ptr %dtorp.i137, align 8
  %146 = icmp eq ptr %dtor.i138, null
  br i1 %146, label %skip_dtor.i131, label %call_dtor.i139

call_dtor.i139:                                   ; preds = %read_dtor.i136
  tail call void %dtor.i138(ptr nonnull %95)
  br label %skip_dtor.i131

skip_dtor.i131:                                   ; preds = %call_dtor.i139, %read_dtor.i136, %lookup_desc.i132, %do_free.i128
  tail call void @bucle_pool_free(ptr %hdr.i125)
  br label %bucle_arc_release.exit140

bucle_arc_release.exit140:                        ; preds = %bucle_arc_release.exit123, %skip_dtor.i131
  %hdr.i142 = getelementptr i8, ptr %81, i64 -16
  %rc.i143 = load i64, ptr %hdr.i142, align 4
  %rc1.i144 = add i64 %rc.i143, -1
  store i64 %rc1.i144, ptr %hdr.i142, align 4
  %147 = icmp eq i64 %rc1.i144, 0
  br i1 %147, label %do_free.i145, label %bucle_arc_release.exit157

do_free.i145:                                     ; preds = %bucle_arc_release.exit140
  %tidp.i146 = getelementptr i8, ptr %81, i64 -8
  %tid.i147 = load i32, ptr %tidp.i146, align 4
  %148 = add i32 %tid.i147, -1
  %149 = icmp ult i32 %148, 63
  br i1 %149, label %lookup_desc.i149, label %skip_dtor.i148

lookup_desc.i149:                                 ; preds = %do_free.i145
  %idx.i150 = zext nneg i32 %tid.i147 to i64
  %slot.i151 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i150
  %desc.i152 = load ptr, ptr %slot.i151, align 8
  %150 = icmp eq ptr %desc.i152, null
  br i1 %150, label %skip_dtor.i148, label %read_dtor.i153

read_dtor.i153:                                   ; preds = %lookup_desc.i149
  %dtorp.i154 = getelementptr inbounds nuw i8, ptr %desc.i152, i64 16
  %dtor.i155 = load ptr, ptr %dtorp.i154, align 8
  %151 = icmp eq ptr %dtor.i155, null
  br i1 %151, label %skip_dtor.i148, label %call_dtor.i156

call_dtor.i156:                                   ; preds = %read_dtor.i153
  tail call void %dtor.i155(ptr nonnull %81)
  br label %skip_dtor.i148

skip_dtor.i148:                                   ; preds = %call_dtor.i156, %read_dtor.i153, %lookup_desc.i149, %do_free.i145
  tail call void @bucle_pool_free(ptr %hdr.i142)
  br label %bucle_arc_release.exit157

bucle_arc_release.exit157:                        ; preds = %bucle_arc_release.exit140, %skip_dtor.i148
  %putchar.i.i = tail call i32 @putchar(i32 107)
  %putchar.i2.i = tail call i32 @putchar(i32 109)
  %putchar.i3.i = tail call i32 @putchar(i32 10)
  %putchar.i158 = tail call i32 @putchar(i32 65)
  %putchar.i159 = tail call i32 @putchar(i32 70)
  %putchar.i160 = tail call i32 @putchar(i32 10)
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
  %putchar.i161 = tail call i32 @putchar(i32 10)
  %hdr.i163 = getelementptr i8, ptr %153, i64 -16
  %rc.i164 = load i64, ptr %hdr.i163, align 8
  %rc1.i165 = add i64 %rc.i164, -1
  store i64 %rc1.i165, ptr %hdr.i163, align 8
  %161 = icmp eq i64 %rc1.i165, 0
  br i1 %161, label %do_free.i166, label %bucle_arc_release.exit178

do_free.i166:                                     ; preds = %bucle_arc_release.exit157
  %tidp.i167 = getelementptr i8, ptr %153, i64 -8
  %tid.i168 = load i32, ptr %tidp.i167, align 4
  %162 = add i32 %tid.i168, -1
  %163 = icmp ult i32 %162, 63
  br i1 %163, label %lookup_desc.i170, label %skip_dtor.i169

lookup_desc.i170:                                 ; preds = %do_free.i166
  %idx.i171 = zext nneg i32 %tid.i168 to i64
  %slot.i172 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i171
  %desc.i173 = load ptr, ptr %slot.i172, align 8
  %164 = icmp eq ptr %desc.i173, null
  br i1 %164, label %skip_dtor.i169, label %read_dtor.i174

read_dtor.i174:                                   ; preds = %lookup_desc.i170
  %dtorp.i175 = getelementptr inbounds nuw i8, ptr %desc.i173, i64 16
  %dtor.i176 = load ptr, ptr %dtorp.i175, align 8
  %165 = icmp eq ptr %dtor.i176, null
  br i1 %165, label %skip_dtor.i169, label %call_dtor.i177

call_dtor.i177:                                   ; preds = %read_dtor.i174
  tail call void %dtor.i176(ptr nonnull %153)
  br label %skip_dtor.i169

skip_dtor.i169:                                   ; preds = %call_dtor.i177, %read_dtor.i174, %lookup_desc.i170, %do_free.i166
  tail call void @bucle_pool_free(ptr %hdr.i163)
  br label %bucle_arc_release.exit178

bucle_arc_release.exit178:                        ; preds = %bucle_arc_release.exit157, %skip_dtor.i169
  %166 = load i64, ptr @__bucle.src.1.c, align 8
  %167 = icmp eq i64 %166, 113
  br i1 %167, label %if.then0, label %if.merge3

if.then0:                                         ; preds = %bucle_arc_release.exit178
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
  %putchar.i179 = tail call i32 @putchar(i32 10)
  %hdr.i181 = getelementptr i8, ptr %168, i64 -16
  %rc.i182 = load i64, ptr %hdr.i181, align 8
  %rc1.i183 = add i64 %rc.i182, -1
  store i64 %rc1.i183, ptr %hdr.i181, align 8
  %175 = icmp eq i64 %rc1.i183, 0
  br i1 %175, label %do_free.i184, label %if.merge1

do_free.i184:                                     ; preds = %if.then0
  %tidp.i185 = getelementptr i8, ptr %168, i64 -8
  %tid.i186 = load i32, ptr %tidp.i185, align 4
  %176 = add i32 %tid.i186, -1
  %177 = icmp ult i32 %176, 63
  br i1 %177, label %lookup_desc.i188, label %skip_dtor.i187

lookup_desc.i188:                                 ; preds = %do_free.i184
  %idx.i189 = zext nneg i32 %tid.i186 to i64
  %slot.i190 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i189
  %desc.i191 = load ptr, ptr %slot.i190, align 8
  %178 = icmp eq ptr %desc.i191, null
  br i1 %178, label %skip_dtor.i187, label %read_dtor.i192

read_dtor.i192:                                   ; preds = %lookup_desc.i188
  %dtorp.i193 = getelementptr inbounds nuw i8, ptr %desc.i191, i64 16
  %dtor.i194 = load ptr, ptr %dtorp.i193, align 8
  %179 = icmp eq ptr %dtor.i194, null
  br i1 %179, label %skip_dtor.i187, label %call_dtor.i195

call_dtor.i195:                                   ; preds = %read_dtor.i192
  tail call void %dtor.i194(ptr nonnull %168)
  br label %skip_dtor.i187

skip_dtor.i187:                                   ; preds = %call_dtor.i195, %read_dtor.i192, %lookup_desc.i188, %do_free.i184
  tail call void @bucle_pool_free(ptr %hdr.i181)
  br label %if.merge1

if.merge1:                                        ; preds = %skip_dtor.i187, %if.then0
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
  %putchar.i197 = tail call i32 @putchar(i32 10)
  %hdr.i199 = getelementptr i8, ptr %181, i64 -16
  %rc.i200 = load i64, ptr %hdr.i199, align 8
  %rc1.i201 = add i64 %rc.i200, -1
  store i64 %rc1.i201, ptr %hdr.i199, align 8
  %188 = icmp eq i64 %rc1.i201, 0
  br i1 %188, label %do_free.i202, label %if.merge3

do_free.i202:                                     ; preds = %if.then2
  %tidp.i203 = getelementptr i8, ptr %181, i64 -8
  %tid.i204 = load i32, ptr %tidp.i203, align 4
  %189 = add i32 %tid.i204, -1
  %190 = icmp ult i32 %189, 63
  br i1 %190, label %lookup_desc.i206, label %skip_dtor.i205

lookup_desc.i206:                                 ; preds = %do_free.i202
  %idx.i207 = zext nneg i32 %tid.i204 to i64
  %slot.i208 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i207
  %desc.i209 = load ptr, ptr %slot.i208, align 8
  %191 = icmp eq ptr %desc.i209, null
  br i1 %191, label %skip_dtor.i205, label %read_dtor.i210

read_dtor.i210:                                   ; preds = %lookup_desc.i206
  %dtorp.i211 = getelementptr inbounds nuw i8, ptr %desc.i209, i64 16
  %dtor.i212 = load ptr, ptr %dtorp.i211, align 8
  %192 = icmp eq ptr %dtor.i212, null
  br i1 %192, label %skip_dtor.i205, label %call_dtor.i213

call_dtor.i213:                                   ; preds = %read_dtor.i210
  tail call void %dtor.i212(ptr nonnull %181)
  br label %skip_dtor.i205

skip_dtor.i205:                                   ; preds = %call_dtor.i213, %read_dtor.i210, %lookup_desc.i206, %do_free.i202
  tail call void @bucle_pool_free(ptr %hdr.i199)
  br label %if.merge3

if.merge3:                                        ; preds = %bucle_arc_release.exit178, %skip_dtor.i205, %if.then2, %if.merge1
  %193 = load ptr, ptr @__bucle.src.1.s, align 8
  %194 = icmp eq ptr %193, null
  br i1 %194, label %bucle_string_arc_length.exit216.thread, label %bucle_string_arc_length.exit216

bucle_string_arc_length.exit216:                  ; preds = %if.merge3
  %195 = load i64, ptr %193, align 8, !tbaa !26
  %196 = icmp sgt i64 %195, 0
  br i1 %196, label %bucle_string_view_index.exit, label %bucle_string_arc_length.exit216.thread

bucle_string_arc_length.exit216.thread:           ; preds = %if.merge3, %bucle_string_arc_length.exit216
  %197 = phi i64 [ %195, %bucle_string_arc_length.exit216 ], [ 0, %if.merge3 ]
  tail call fastcc void @string_index_error(i64 noundef 1, i64 noundef %197)
  unreachable

bucle_string_view_index.exit:                     ; preds = %bucle_string_arc_length.exit216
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
  %putchar.i217 = tail call i32 @putchar(i32 10)
  %hdr.i219 = getelementptr i8, ptr %201, i64 -16
  %rc.i220 = load i64, ptr %hdr.i219, align 8
  %rc1.i221 = add i64 %rc.i220, -1
  store i64 %rc1.i221, ptr %hdr.i219, align 8
  %208 = icmp eq i64 %rc1.i221, 0
  br i1 %208, label %do_free.i222, label %if.merge5

do_free.i222:                                     ; preds = %if.then4
  %tidp.i223 = getelementptr i8, ptr %201, i64 -8
  %tid.i224 = load i32, ptr %tidp.i223, align 4
  %209 = add i32 %tid.i224, -1
  %210 = icmp ult i32 %209, 63
  br i1 %210, label %lookup_desc.i226, label %skip_dtor.i225

lookup_desc.i226:                                 ; preds = %do_free.i222
  %idx.i227 = zext nneg i32 %tid.i224 to i64
  %slot.i228 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i227
  %desc.i229 = load ptr, ptr %slot.i228, align 8
  %211 = icmp eq ptr %desc.i229, null
  br i1 %211, label %skip_dtor.i225, label %read_dtor.i230

read_dtor.i230:                                   ; preds = %lookup_desc.i226
  %dtorp.i231 = getelementptr inbounds nuw i8, ptr %desc.i229, i64 16
  %dtor.i232 = load ptr, ptr %dtorp.i231, align 8
  %212 = icmp eq ptr %dtor.i232, null
  br i1 %212, label %skip_dtor.i225, label %call_dtor.i233

call_dtor.i233:                                   ; preds = %read_dtor.i230
  tail call void %dtor.i232(ptr nonnull %201)
  br label %skip_dtor.i225

skip_dtor.i225:                                   ; preds = %call_dtor.i233, %read_dtor.i230, %lookup_desc.i226, %do_free.i222
  tail call void @bucle_pool_free(ptr %hdr.i219)
  br label %if.merge5

if.merge5:                                        ; preds = %skip_dtor.i225, %if.then4, %bucle_string_view_index.exit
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
  %putchar.i235 = tail call i32 @putchar(i32 10)
  %hdr.i237 = getelementptr i8, ptr %215, i64 -16
  %rc.i238 = load i64, ptr %hdr.i237, align 8
  %rc1.i239 = add i64 %rc.i238, -1
  store i64 %rc1.i239, ptr %hdr.i237, align 8
  %222 = icmp eq i64 %rc1.i239, 0
  br i1 %222, label %do_free.i240, label %if.merge9

do_free.i240:                                     ; preds = %if.then8
  %tidp.i241 = getelementptr i8, ptr %215, i64 -8
  %tid.i242 = load i32, ptr %tidp.i241, align 4
  %223 = add i32 %tid.i242, -1
  %224 = icmp ult i32 %223, 63
  br i1 %224, label %lookup_desc.i244, label %skip_dtor.i243

lookup_desc.i244:                                 ; preds = %do_free.i240
  %idx.i245 = zext nneg i32 %tid.i242 to i64
  %slot.i246 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i245
  %desc.i247 = load ptr, ptr %slot.i246, align 8
  %225 = icmp eq ptr %desc.i247, null
  br i1 %225, label %skip_dtor.i243, label %read_dtor.i248

read_dtor.i248:                                   ; preds = %lookup_desc.i244
  %dtorp.i249 = getelementptr inbounds nuw i8, ptr %desc.i247, i64 16
  %dtor.i250 = load ptr, ptr %dtorp.i249, align 8
  %226 = icmp eq ptr %dtor.i250, null
  br i1 %226, label %skip_dtor.i243, label %call_dtor.i251

call_dtor.i251:                                   ; preds = %read_dtor.i248
  tail call void %dtor.i250(ptr nonnull %215)
  br label %skip_dtor.i243

skip_dtor.i243:                                   ; preds = %call_dtor.i251, %read_dtor.i248, %lookup_desc.i244, %do_free.i240
  tail call void @bucle_pool_free(ptr %hdr.i237)
  br label %if.merge9

if.merge9:                                        ; preds = %skip_dtor.i243, %if.then8, %if.merge5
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
  br i1 %251, label %do_free.i29.i, label %__bucle.src.4.kind.exit254

case.merge0.sink.split.i253:                      ; preds = %call_dtor.i40.i, %read_dtor.i37.i, %lookup_desc.i33.i, %do_free.i29.i
  tail call void @bucle_pool_free(ptr %hdr.i24.i)
  br label %__bucle.src.4.kind.exit254

do_free.i29.i:                                    ; preds = %__bucle.src.4.kind.exit
  %tidp.i30.i = getelementptr i8, ptr %246, i64 -8
  %tid.i31.i = load i32, ptr %tidp.i30.i, align 4
  %252 = add i32 %tid.i31.i, -1
  %253 = icmp ult i32 %252, 63
  br i1 %253, label %lookup_desc.i33.i, label %case.merge0.sink.split.i253

lookup_desc.i33.i:                                ; preds = %do_free.i29.i
  %idx.i34.i = zext nneg i32 %tid.i31.i to i64
  %slot.i35.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i34.i
  %desc.i36.i = load ptr, ptr %slot.i35.i, align 8
  %254 = icmp eq ptr %desc.i36.i, null
  br i1 %254, label %case.merge0.sink.split.i253, label %read_dtor.i37.i

read_dtor.i37.i:                                  ; preds = %lookup_desc.i33.i
  %dtorp.i38.i = getelementptr inbounds nuw i8, ptr %desc.i36.i, i64 16
  %dtor.i39.i = load ptr, ptr %dtorp.i38.i, align 8
  %255 = icmp eq ptr %dtor.i39.i, null
  br i1 %255, label %case.merge0.sink.split.i253, label %call_dtor.i40.i

call_dtor.i40.i:                                  ; preds = %read_dtor.i37.i
  tail call void %dtor.i39.i(ptr nonnull %246)
  br label %case.merge0.sink.split.i253

__bucle.src.4.kind.exit254:                       ; preds = %case.merge0.sink.split.i253, %__bucle.src.4.kind.exit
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
  %hdr.i.i255 = getelementptr i8, ptr %265, i64 -16
  %rc.i.i256 = load i64, ptr %hdr.i.i255, align 8
  %270 = icmp eq i64 %rc.i.i256, 0
  br i1 %270, label %do_free.i.i257, label %__bucle.src.4.kind.exit269

case.merge0.sink.split.i260:                      ; preds = %call_dtor.i.i268, %read_dtor.i.i265, %lookup_desc.i.i261, %do_free.i.i257
  tail call void @bucle_pool_free(ptr %hdr.i.i255)
  br label %__bucle.src.4.kind.exit269

do_free.i.i257:                                   ; preds = %__bucle.src.4.kind.exit254
  %tidp.i.i258 = getelementptr i8, ptr %265, i64 -8
  %tid.i.i259 = load i32, ptr %tidp.i.i258, align 4
  %271 = add i32 %tid.i.i259, -1
  %272 = icmp ult i32 %271, 63
  br i1 %272, label %lookup_desc.i.i261, label %case.merge0.sink.split.i260

lookup_desc.i.i261:                               ; preds = %do_free.i.i257
  %idx.i.i262 = zext nneg i32 %tid.i.i259 to i64
  %slot.i.i263 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i262
  %desc.i.i264 = load ptr, ptr %slot.i.i263, align 8
  %273 = icmp eq ptr %desc.i.i264, null
  br i1 %273, label %case.merge0.sink.split.i260, label %read_dtor.i.i265

read_dtor.i.i265:                                 ; preds = %lookup_desc.i.i261
  %dtorp.i.i266 = getelementptr inbounds nuw i8, ptr %desc.i.i264, i64 16
  %dtor.i.i267 = load ptr, ptr %dtorp.i.i266, align 8
  %274 = icmp eq ptr %dtor.i.i267, null
  br i1 %274, label %case.merge0.sink.split.i260, label %call_dtor.i.i268

call_dtor.i.i268:                                 ; preds = %read_dtor.i.i265
  tail call void %dtor.i.i267(ptr nonnull %265)
  br label %case.merge0.sink.split.i260

__bucle.src.4.kind.exit269:                       ; preds = %case.merge0.sink.split.i260, %__bucle.src.4.kind.exit254
  %275 = load ptr, ptr %266, align 8, !tbaa !20
  %276 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.59, ptr noundef %275) #31
  %putchar.i270 = tail call i32 @putchar(i32 10)
  %rc.i273 = load i64, ptr %hdr.i.i255, align 8
  %rc1.i274 = add i64 %rc.i273, -1
  store i64 %rc1.i274, ptr %hdr.i.i255, align 8
  %277 = icmp eq i64 %rc1.i274, 0
  br i1 %277, label %do_free.i275, label %bucle_arc_release.exit287

do_free.i275:                                     ; preds = %__bucle.src.4.kind.exit269
  %tidp.i276 = getelementptr i8, ptr %265, i64 -8
  %tid.i277 = load i32, ptr %tidp.i276, align 4
  %278 = add i32 %tid.i277, -1
  %279 = icmp ult i32 %278, 63
  br i1 %279, label %lookup_desc.i279, label %skip_dtor.i278

lookup_desc.i279:                                 ; preds = %do_free.i275
  %idx.i280 = zext nneg i32 %tid.i277 to i64
  %slot.i281 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i280
  %desc.i282 = load ptr, ptr %slot.i281, align 8
  %280 = icmp eq ptr %desc.i282, null
  br i1 %280, label %skip_dtor.i278, label %read_dtor.i283

read_dtor.i283:                                   ; preds = %lookup_desc.i279
  %dtorp.i284 = getelementptr inbounds nuw i8, ptr %desc.i282, i64 16
  %dtor.i285 = load ptr, ptr %dtorp.i284, align 8
  %281 = icmp eq ptr %dtor.i285, null
  br i1 %281, label %skip_dtor.i278, label %call_dtor.i286

call_dtor.i286:                                   ; preds = %read_dtor.i283
  tail call void %dtor.i285(ptr nonnull %265)
  br label %skip_dtor.i278

skip_dtor.i278:                                   ; preds = %call_dtor.i286, %read_dtor.i283, %lookup_desc.i279, %do_free.i275
  tail call void @bucle_pool_free(ptr %hdr.i.i255)
  br label %bucle_arc_release.exit287

bucle_arc_release.exit287:                        ; preds = %__bucle.src.4.kind.exit269, %skip_dtor.i278
  %hdr.i289 = getelementptr i8, ptr %258, i64 -16
  %rc.i290 = load i64, ptr %hdr.i289, align 4
  %rc1.i291 = add i64 %rc.i290, -1
  store i64 %rc1.i291, ptr %hdr.i289, align 4
  %282 = icmp eq i64 %rc1.i291, 0
  br i1 %282, label %do_free.i292, label %bucle_arc_release.exit304

do_free.i292:                                     ; preds = %bucle_arc_release.exit287
  %tidp.i293 = getelementptr i8, ptr %258, i64 -8
  %tid.i294 = load i32, ptr %tidp.i293, align 4
  %283 = add i32 %tid.i294, -1
  %284 = icmp ult i32 %283, 63
  br i1 %284, label %lookup_desc.i296, label %skip_dtor.i295

lookup_desc.i296:                                 ; preds = %do_free.i292
  %idx.i297 = zext nneg i32 %tid.i294 to i64
  %slot.i298 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i297
  %desc.i299 = load ptr, ptr %slot.i298, align 8
  %285 = icmp eq ptr %desc.i299, null
  br i1 %285, label %skip_dtor.i295, label %read_dtor.i300

read_dtor.i300:                                   ; preds = %lookup_desc.i296
  %dtorp.i301 = getelementptr inbounds nuw i8, ptr %desc.i299, i64 16
  %dtor.i302 = load ptr, ptr %dtorp.i301, align 8
  %286 = icmp eq ptr %dtor.i302, null
  br i1 %286, label %skip_dtor.i295, label %call_dtor.i303

call_dtor.i303:                                   ; preds = %read_dtor.i300
  tail call void %dtor.i302(ptr nonnull %258)
  br label %skip_dtor.i295

skip_dtor.i295:                                   ; preds = %call_dtor.i303, %read_dtor.i300, %lookup_desc.i296, %do_free.i292
  tail call void @bucle_pool_free(ptr %hdr.i289)
  br label %bucle_arc_release.exit304

bucle_arc_release.exit304:                        ; preds = %bucle_arc_release.exit287, %skip_dtor.i295
  %rc.i307 = load i64, ptr %hdr.i24.i, align 4
  %rc1.i308 = add i64 %rc.i307, -1
  store i64 %rc1.i308, ptr %hdr.i24.i, align 4
  %287 = icmp eq i64 %rc1.i308, 0
  br i1 %287, label %do_free.i309, label %bucle_arc_release.exit321

do_free.i309:                                     ; preds = %bucle_arc_release.exit304
  %tidp.i310 = getelementptr i8, ptr %246, i64 -8
  %tid.i311 = load i32, ptr %tidp.i310, align 4
  %288 = add i32 %tid.i311, -1
  %289 = icmp ult i32 %288, 63
  br i1 %289, label %lookup_desc.i313, label %skip_dtor.i312

lookup_desc.i313:                                 ; preds = %do_free.i309
  %idx.i314 = zext nneg i32 %tid.i311 to i64
  %slot.i315 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i314
  %desc.i316 = load ptr, ptr %slot.i315, align 8
  %290 = icmp eq ptr %desc.i316, null
  br i1 %290, label %skip_dtor.i312, label %read_dtor.i317

read_dtor.i317:                                   ; preds = %lookup_desc.i313
  %dtorp.i318 = getelementptr inbounds nuw i8, ptr %desc.i316, i64 16
  %dtor.i319 = load ptr, ptr %dtorp.i318, align 8
  %291 = icmp eq ptr %dtor.i319, null
  br i1 %291, label %skip_dtor.i312, label %call_dtor.i320

call_dtor.i320:                                   ; preds = %read_dtor.i317
  tail call void %dtor.i319(ptr nonnull %246)
  br label %skip_dtor.i312

skip_dtor.i312:                                   ; preds = %call_dtor.i320, %read_dtor.i317, %lookup_desc.i313, %do_free.i309
  tail call void @bucle_pool_free(ptr %hdr.i24.i)
  br label %bucle_arc_release.exit321

bucle_arc_release.exit321:                        ; preds = %bucle_arc_release.exit304, %skip_dtor.i312
  %hdr.i323 = getelementptr i8, ptr %239, i64 -16
  %rc.i324 = load i64, ptr %hdr.i323, align 4
  %rc1.i325 = add i64 %rc.i324, -1
  store i64 %rc1.i325, ptr %hdr.i323, align 4
  %292 = icmp eq i64 %rc1.i325, 0
  br i1 %292, label %do_free.i326, label %bucle_arc_release.exit338

do_free.i326:                                     ; preds = %bucle_arc_release.exit321
  %tidp.i327 = getelementptr i8, ptr %239, i64 -8
  %tid.i328 = load i32, ptr %tidp.i327, align 4
  %293 = add i32 %tid.i328, -1
  %294 = icmp ult i32 %293, 63
  br i1 %294, label %lookup_desc.i330, label %skip_dtor.i329

lookup_desc.i330:                                 ; preds = %do_free.i326
  %idx.i331 = zext nneg i32 %tid.i328 to i64
  %slot.i332 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i331
  %desc.i333 = load ptr, ptr %slot.i332, align 8
  %295 = icmp eq ptr %desc.i333, null
  br i1 %295, label %skip_dtor.i329, label %read_dtor.i334

read_dtor.i334:                                   ; preds = %lookup_desc.i330
  %dtorp.i335 = getelementptr inbounds nuw i8, ptr %desc.i333, i64 16
  %dtor.i336 = load ptr, ptr %dtorp.i335, align 8
  %296 = icmp eq ptr %dtor.i336, null
  br i1 %296, label %skip_dtor.i329, label %call_dtor.i337

call_dtor.i337:                                   ; preds = %read_dtor.i334
  tail call void %dtor.i336(ptr nonnull %239)
  br label %skip_dtor.i329

skip_dtor.i329:                                   ; preds = %call_dtor.i337, %read_dtor.i334, %lookup_desc.i330, %do_free.i326
  tail call void @bucle_pool_free(ptr %hdr.i323)
  br label %bucle_arc_release.exit338

bucle_arc_release.exit338:                        ; preds = %bucle_arc_release.exit321, %skip_dtor.i329
  %rc.i341 = load i64, ptr %hdr.i6.i, align 4
  %rc1.i342 = add i64 %rc.i341, -1
  store i64 %rc1.i342, ptr %hdr.i6.i, align 4
  %297 = icmp eq i64 %rc1.i342, 0
  br i1 %297, label %do_free.i343, label %bucle_arc_release.exit355

do_free.i343:                                     ; preds = %bucle_arc_release.exit338
  %tidp.i344 = getelementptr i8, ptr %227, i64 -8
  %tid.i345 = load i32, ptr %tidp.i344, align 4
  %298 = add i32 %tid.i345, -1
  %299 = icmp ult i32 %298, 63
  br i1 %299, label %lookup_desc.i347, label %skip_dtor.i346

lookup_desc.i347:                                 ; preds = %do_free.i343
  %idx.i348 = zext nneg i32 %tid.i345 to i64
  %slot.i349 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i348
  %desc.i350 = load ptr, ptr %slot.i349, align 8
  %300 = icmp eq ptr %desc.i350, null
  br i1 %300, label %skip_dtor.i346, label %read_dtor.i351

read_dtor.i351:                                   ; preds = %lookup_desc.i347
  %dtorp.i352 = getelementptr inbounds nuw i8, ptr %desc.i350, i64 16
  %dtor.i353 = load ptr, ptr %dtorp.i352, align 8
  %301 = icmp eq ptr %dtor.i353, null
  br i1 %301, label %skip_dtor.i346, label %call_dtor.i354

call_dtor.i354:                                   ; preds = %read_dtor.i351
  tail call void %dtor.i353(ptr nonnull %227)
  br label %skip_dtor.i346

skip_dtor.i346:                                   ; preds = %call_dtor.i354, %read_dtor.i351, %lookup_desc.i347, %do_free.i343
  tail call void @bucle_pool_free(ptr %hdr.i6.i)
  br label %bucle_arc_release.exit355

bucle_arc_release.exit355:                        ; preds = %bucle_arc_release.exit338, %skip_dtor.i346
  store i64 97, ptr @__bucle.src.1.c, align 8
  br label %for.body11

for.body11:                                       ; preds = %bucle_arc_release.exit355, %for.body11
  %storemerge754 = phi i64 [ 97, %bucle_arc_release.exit355 ], [ %304, %for.body11 ]
  %302 = trunc i64 %storemerge754 to i32
  %putchar.i356 = tail call i32 @putchar(i32 %302)
  %303 = load i64, ptr @__bucle.src.1.c, align 8
  %304 = add i64 %303, 1
  store i64 %304, ptr @__bucle.src.1.c, align 8
  %305 = icmp slt i64 %304, 102
  br i1 %305, label %for.body11, label %for.exit13

for.exit13:                                       ; preds = %for.body11
  %putchar.i357 = tail call i32 @putchar(i32 10)
  store i64 99, ptr @__bucle.src.1.c, align 8
  br label %for.body15

for.body15:                                       ; preds = %for.exit13, %for.body15
  %storemerge6755 = phi i64 [ 99, %for.exit13 ], [ %308, %for.body15 ]
  %306 = trunc i64 %storemerge6755 to i32
  %putchar.i358 = tail call i32 @putchar(i32 %306)
  %307 = load i64, ptr @__bucle.src.1.c, align 8
  %308 = add i64 %307, -1
  store i64 %308, ptr @__bucle.src.1.c, align 8
  %309 = icmp sgt i64 %308, 96
  br i1 %309, label %for.body15, label %for.exit17

for.exit17:                                       ; preds = %for.body15
  %putchar.i359 = tail call i32 @putchar(i32 10)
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
  %.not752 = icmp eq i64 %319, 0
  %320 = select i1 %.not752, ptr @.str.false, ptr @.str.true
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
  br i1 %330, label %bucle_string_arc_length.exit361.thread, label %bucle_string_arc_length.exit361

bucle_string_arc_length.exit361:                  ; preds = %for.exit17
  %331 = load i64, ptr %329, align 8, !tbaa !26
  %332 = icmp sgt i64 %331, 0
  br i1 %332, label %bucle_string_view_index.exit362, label %bucle_string_arc_length.exit361.thread

bucle_string_arc_length.exit361.thread:           ; preds = %for.exit17, %bucle_string_arc_length.exit361
  %333 = phi i64 [ %331, %bucle_string_arc_length.exit361 ], [ 0, %for.exit17 ]
  tail call fastcc void @string_index_error(i64 noundef 1, i64 noundef %333)
  unreachable

bucle_string_view_index.exit362:                  ; preds = %bucle_string_arc_length.exit361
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
  %.not753 = icmp eq i64 %345, 0
  %346 = select i1 %.not753, ptr @.str.false, ptr @.str.true
  %347 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.str.4.59, ptr nonnull %346)
  %putchar.i365 = tail call i32 @putchar(i32 10)
  %hdr.i367 = getelementptr i8, ptr %322, i64 -16
  %rc.i368 = load i64, ptr %hdr.i367, align 4
  %rc1.i369 = add i64 %rc.i368, -1
  store i64 %rc1.i369, ptr %hdr.i367, align 4
  %348 = icmp eq i64 %rc1.i369, 0
  br i1 %348, label %do_free.i370, label %bucle_arc_release.exit382

do_free.i370:                                     ; preds = %bucle_string_view_index.exit362
  %tidp.i371 = getelementptr i8, ptr %322, i64 -8
  %tid.i372 = load i32, ptr %tidp.i371, align 4
  %349 = add i32 %tid.i372, -1
  %350 = icmp ult i32 %349, 63
  br i1 %350, label %lookup_desc.i374, label %skip_dtor.i373

lookup_desc.i374:                                 ; preds = %do_free.i370
  %idx.i375 = zext nneg i32 %tid.i372 to i64
  %slot.i376 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i375
  %desc.i377 = load ptr, ptr %slot.i376, align 8
  %351 = icmp eq ptr %desc.i377, null
  br i1 %351, label %skip_dtor.i373, label %read_dtor.i378

read_dtor.i378:                                   ; preds = %lookup_desc.i374
  %dtorp.i379 = getelementptr inbounds nuw i8, ptr %desc.i377, i64 16
  %dtor.i380 = load ptr, ptr %dtorp.i379, align 8
  %352 = icmp eq ptr %dtor.i380, null
  br i1 %352, label %skip_dtor.i373, label %call_dtor.i381

call_dtor.i381:                                   ; preds = %read_dtor.i378
  tail call void %dtor.i380(ptr nonnull %322)
  br label %skip_dtor.i373

skip_dtor.i373:                                   ; preds = %call_dtor.i381, %read_dtor.i378, %lookup_desc.i374, %do_free.i370
  tail call void @bucle_pool_free(ptr %hdr.i367)
  br label %bucle_arc_release.exit382

bucle_arc_release.exit382:                        ; preds = %bucle_string_view_index.exit362, %skip_dtor.i373
  %hdr.i384 = getelementptr i8, ptr %311, i64 -16
  %rc.i385 = load i64, ptr %hdr.i384, align 4
  %rc1.i386 = add i64 %rc.i385, -1
  store i64 %rc1.i386, ptr %hdr.i384, align 4
  %353 = icmp eq i64 %rc1.i386, 0
  br i1 %353, label %do_free.i387, label %bucle_arc_release.exit399

do_free.i387:                                     ; preds = %bucle_arc_release.exit382
  %tidp.i388 = getelementptr i8, ptr %311, i64 -8
  %tid.i389 = load i32, ptr %tidp.i388, align 4
  %354 = add i32 %tid.i389, -1
  %355 = icmp ult i32 %354, 63
  br i1 %355, label %lookup_desc.i391, label %skip_dtor.i390

lookup_desc.i391:                                 ; preds = %do_free.i387
  %idx.i392 = zext nneg i32 %tid.i389 to i64
  %slot.i393 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i392
  %desc.i394 = load ptr, ptr %slot.i393, align 8
  %356 = icmp eq ptr %desc.i394, null
  br i1 %356, label %skip_dtor.i390, label %read_dtor.i395

read_dtor.i395:                                   ; preds = %lookup_desc.i391
  %dtorp.i396 = getelementptr inbounds nuw i8, ptr %desc.i394, i64 16
  %dtor.i397 = load ptr, ptr %dtorp.i396, align 8
  %357 = icmp eq ptr %dtor.i397, null
  br i1 %357, label %skip_dtor.i390, label %call_dtor.i398

call_dtor.i398:                                   ; preds = %read_dtor.i395
  tail call void %dtor.i397(ptr nonnull %311)
  br label %skip_dtor.i390

skip_dtor.i390:                                   ; preds = %call_dtor.i398, %read_dtor.i395, %lookup_desc.i391, %do_free.i387
  tail call void @bucle_pool_free(ptr %hdr.i384)
  br label %bucle_arc_release.exit399

bucle_arc_release.exit399:                        ; preds = %bucle_arc_release.exit382, %skip_dtor.i390
  store i64 0, ptr @__bucle.src.1.i, align 8
  br label %for.body19

for.body19:                                       ; preds = %if.merge23.1, %bucle_arc_release.exit399
  %358 = phi i64 [ 0, %bucle_arc_release.exit399 ], [ %655, %if.merge23.1 ]
  %storemerge7756 = phi i64 [ 97, %bucle_arc_release.exit399 ], [ %656, %if.merge23.1 ]
  %359 = lshr i64 %storemerge7756, 6
  %360 = and i64 %storemerge7756, 63
  %361 = getelementptr inbounds nuw i64, ptr @__bucle.src.7.letters, i64 %359
  %362 = load i64, ptr %361, align 8
  %363 = shl nuw i64 1, %360
  %364 = and i64 %363, %362
  %.not8 = icmp eq i64 %364, 0
  br i1 %.not8, label %if.merge23, label %if.then22

for.exit21:                                       ; preds = %if.merge23.1
  store i64 123, ptr @__bucle.src.1.c, align 8
  %365 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %655)
  %putchar.i400 = tail call i32 @putchar(i32 10)
  store i64 122, ptr @__bucle.src.1.c, align 8
  %366 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %367 = getelementptr inbounds nuw i8, ptr %366, i64 16
  %368 = load ptr, ptr %367, align 8, !tbaa !20
  store i8 120, ptr %368, align 1
  %369 = load ptr, ptr %367, align 8, !tbaa !20
  %370 = getelementptr inbounds nuw i8, ptr %369, i64 1
  store i8 0, ptr %370, align 1, !tbaa !25
  store i64 1, ptr %366, align 8, !tbaa !26
  %hdr.i401 = getelementptr i8, ptr %366, i64 -16
  %rc.i402 = load i64, ptr %hdr.i401, align 8
  %371 = add i64 %rc.i402, 1
  store i64 %371, ptr %hdr.i401, align 8
  %372 = load ptr, ptr @__bucle.src.1.s, align 8
  %373 = icmp eq ptr %372, null
  br i1 %373, label %bucle_arc_release.exit419, label %do_release.i403

do_release.i403:                                  ; preds = %for.exit21
  %hdr.i404 = getelementptr i8, ptr %372, i64 -16
  %rc.i405 = load i64, ptr %hdr.i404, align 4
  %rc1.i406 = add i64 %rc.i405, -1
  store i64 %rc1.i406, ptr %hdr.i404, align 4
  %374 = icmp eq i64 %rc1.i406, 0
  br i1 %374, label %do_free.i407, label %bucle_arc_release.exit419

do_free.i407:                                     ; preds = %do_release.i403
  %tidp.i408 = getelementptr i8, ptr %372, i64 -8
  %tid.i409 = load i32, ptr %tidp.i408, align 4
  %375 = add i32 %tid.i409, -1
  %376 = icmp ult i32 %375, 63
  br i1 %376, label %lookup_desc.i411, label %skip_dtor.i410

lookup_desc.i411:                                 ; preds = %do_free.i407
  %idx.i412 = zext nneg i32 %tid.i409 to i64
  %slot.i413 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i412
  %desc.i414 = load ptr, ptr %slot.i413, align 8
  %377 = icmp eq ptr %desc.i414, null
  br i1 %377, label %skip_dtor.i410, label %read_dtor.i415

read_dtor.i415:                                   ; preds = %lookup_desc.i411
  %dtorp.i416 = getelementptr inbounds nuw i8, ptr %desc.i414, i64 16
  %dtor.i417 = load ptr, ptr %dtorp.i416, align 8
  %378 = icmp eq ptr %dtor.i417, null
  br i1 %378, label %skip_dtor.i410, label %call_dtor.i418

call_dtor.i418:                                   ; preds = %read_dtor.i415
  tail call void %dtor.i417(ptr nonnull %372)
  br label %skip_dtor.i410

skip_dtor.i410:                                   ; preds = %call_dtor.i418, %read_dtor.i415, %lookup_desc.i411, %do_free.i407
  tail call void @bucle_pool_free(ptr %hdr.i404)
  br label %bucle_arc_release.exit419

bucle_arc_release.exit419:                        ; preds = %for.exit21, %do_release.i403, %skip_dtor.i410
  store ptr %366, ptr @__bucle.src.1.s, align 8
  %rc.i422 = load i64, ptr %hdr.i401, align 4
  %rc1.i423 = add i64 %rc.i422, -1
  store i64 %rc1.i423, ptr %hdr.i401, align 4
  %379 = icmp eq i64 %rc1.i423, 0
  br i1 %379, label %do_free.i424, label %bucle_arc_release.exit436

do_free.i424:                                     ; preds = %bucle_arc_release.exit419
  %tidp.i425 = getelementptr i8, ptr %366, i64 -8
  %tid.i426 = load i32, ptr %tidp.i425, align 4
  %380 = add i32 %tid.i426, -1
  %381 = icmp ult i32 %380, 63
  br i1 %381, label %lookup_desc.i428, label %skip_dtor.i427

lookup_desc.i428:                                 ; preds = %do_free.i424
  %idx.i429 = zext nneg i32 %tid.i426 to i64
  %slot.i430 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i429
  %desc.i431 = load ptr, ptr %slot.i430, align 8
  %382 = icmp eq ptr %desc.i431, null
  br i1 %382, label %skip_dtor.i427, label %read_dtor.i432

read_dtor.i432:                                   ; preds = %lookup_desc.i428
  %dtorp.i433 = getelementptr inbounds nuw i8, ptr %desc.i431, i64 16
  %dtor.i434 = load ptr, ptr %dtorp.i433, align 8
  %383 = icmp eq ptr %dtor.i434, null
  br i1 %383, label %skip_dtor.i427, label %call_dtor.i435

call_dtor.i435:                                   ; preds = %read_dtor.i432
  tail call void %dtor.i434(ptr nonnull %366)
  br label %skip_dtor.i427

skip_dtor.i427:                                   ; preds = %call_dtor.i435, %read_dtor.i432, %lookup_desc.i428, %do_free.i424
  tail call void @bucle_pool_free(ptr %hdr.i401)
  br label %bucle_arc_release.exit436

bucle_arc_release.exit436:                        ; preds = %bucle_arc_release.exit419, %skip_dtor.i427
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

.thread:                                          ; preds = %bucle_arc_release.exit436
  %391 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  br label %pascal_string_concat.exit

392:                                              ; preds = %bucle_arc_release.exit436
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
  %hdr.i437 = getelementptr i8, ptr %424, i64 -16
  %rc.i438 = load i64, ptr %hdr.i437, align 8
  %429 = add i64 %rc.i438, 1
  store i64 %429, ptr %hdr.i437, align 8
  %430 = load ptr, ptr @__bucle.src.1.s, align 8
  %431 = icmp eq ptr %430, null
  br i1 %431, label %bucle_arc_release.exit455, label %do_release.i439

do_release.i439:                                  ; preds = %bucle_string_view_concat.exit
  %hdr.i440 = getelementptr i8, ptr %430, i64 -16
  %rc.i441 = load i64, ptr %hdr.i440, align 4
  %rc1.i442 = add i64 %rc.i441, -1
  store i64 %rc1.i442, ptr %hdr.i440, align 4
  %432 = icmp eq i64 %rc1.i442, 0
  br i1 %432, label %do_free.i443, label %bucle_arc_release.exit455

do_free.i443:                                     ; preds = %do_release.i439
  %tidp.i444 = getelementptr i8, ptr %430, i64 -8
  %tid.i445 = load i32, ptr %tidp.i444, align 4
  %433 = add i32 %tid.i445, -1
  %434 = icmp ult i32 %433, 63
  br i1 %434, label %lookup_desc.i447, label %skip_dtor.i446

lookup_desc.i447:                                 ; preds = %do_free.i443
  %idx.i448 = zext nneg i32 %tid.i445 to i64
  %slot.i449 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i448
  %desc.i450 = load ptr, ptr %slot.i449, align 8
  %435 = icmp eq ptr %desc.i450, null
  br i1 %435, label %skip_dtor.i446, label %read_dtor.i451

read_dtor.i451:                                   ; preds = %lookup_desc.i447
  %dtorp.i452 = getelementptr inbounds nuw i8, ptr %desc.i450, i64 16
  %dtor.i453 = load ptr, ptr %dtorp.i452, align 8
  %436 = icmp eq ptr %dtor.i453, null
  br i1 %436, label %skip_dtor.i446, label %call_dtor.i454

call_dtor.i454:                                   ; preds = %read_dtor.i451
  tail call void %dtor.i453(ptr nonnull %430)
  br label %skip_dtor.i446

skip_dtor.i446:                                   ; preds = %call_dtor.i454, %read_dtor.i451, %lookup_desc.i447, %do_free.i443
  tail call void @bucle_pool_free(ptr %hdr.i440)
  br label %bucle_arc_release.exit455

bucle_arc_release.exit455:                        ; preds = %bucle_string_view_concat.exit, %do_release.i439, %skip_dtor.i446
  store ptr %424, ptr @__bucle.src.1.s, align 8
  %rc.i458 = load i64, ptr %hdr.i437, align 4
  %rc1.i459 = add i64 %rc.i458, -1
  store i64 %rc1.i459, ptr %hdr.i437, align 4
  %437 = icmp eq i64 %rc1.i459, 0
  br i1 %437, label %do_free.i460, label %bucle_arc_release.exit472

do_free.i460:                                     ; preds = %bucle_arc_release.exit455
  %tidp.i461 = getelementptr i8, ptr %424, i64 -8
  %tid.i462 = load i32, ptr %tidp.i461, align 4
  %438 = add i32 %tid.i462, -1
  %439 = icmp ult i32 %438, 63
  br i1 %439, label %lookup_desc.i464, label %skip_dtor.i463

lookup_desc.i464:                                 ; preds = %do_free.i460
  %idx.i465 = zext nneg i32 %tid.i462 to i64
  %slot.i466 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i465
  %desc.i467 = load ptr, ptr %slot.i466, align 8
  %440 = icmp eq ptr %desc.i467, null
  br i1 %440, label %skip_dtor.i463, label %read_dtor.i468

read_dtor.i468:                                   ; preds = %lookup_desc.i464
  %dtorp.i469 = getelementptr inbounds nuw i8, ptr %desc.i467, i64 16
  %dtor.i470 = load ptr, ptr %dtorp.i469, align 8
  %441 = icmp eq ptr %dtor.i470, null
  br i1 %441, label %skip_dtor.i463, label %call_dtor.i471

call_dtor.i471:                                   ; preds = %read_dtor.i468
  tail call void %dtor.i470(ptr nonnull %424)
  br label %skip_dtor.i463

skip_dtor.i463:                                   ; preds = %call_dtor.i471, %read_dtor.i468, %lookup_desc.i464, %do_free.i460
  tail call void @bucle_pool_free(ptr %hdr.i437)
  br label %bucle_arc_release.exit472

bucle_arc_release.exit472:                        ; preds = %bucle_arc_release.exit455, %skip_dtor.i463
  %hdr.i474 = getelementptr i8, ptr %398, i64 -16
  %rc.i475 = load i64, ptr %hdr.i474, align 4
  %rc1.i476 = add i64 %rc.i475, -1
  store i64 %rc1.i476, ptr %hdr.i474, align 4
  %442 = icmp eq i64 %rc1.i476, 0
  br i1 %442, label %do_free.i477, label %bucle_arc_release.exit489

do_free.i477:                                     ; preds = %bucle_arc_release.exit472
  %tidp.i478 = getelementptr i8, ptr %398, i64 -8
  %tid.i479 = load i32, ptr %tidp.i478, align 4
  %443 = add i32 %tid.i479, -1
  %444 = icmp ult i32 %443, 63
  br i1 %444, label %lookup_desc.i481, label %skip_dtor.i480

lookup_desc.i481:                                 ; preds = %do_free.i477
  %idx.i482 = zext nneg i32 %tid.i479 to i64
  %slot.i483 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i482
  %desc.i484 = load ptr, ptr %slot.i483, align 8
  %445 = icmp eq ptr %desc.i484, null
  br i1 %445, label %skip_dtor.i480, label %read_dtor.i485

read_dtor.i485:                                   ; preds = %lookup_desc.i481
  %dtorp.i486 = getelementptr inbounds nuw i8, ptr %desc.i484, i64 16
  %dtor.i487 = load ptr, ptr %dtorp.i486, align 8
  %446 = icmp eq ptr %dtor.i487, null
  br i1 %446, label %skip_dtor.i480, label %call_dtor.i488

call_dtor.i488:                                   ; preds = %read_dtor.i485
  tail call void %dtor.i487(ptr nonnull %398)
  br label %skip_dtor.i480

skip_dtor.i480:                                   ; preds = %call_dtor.i488, %read_dtor.i485, %lookup_desc.i481, %do_free.i477
  tail call void @bucle_pool_free(ptr %hdr.i474)
  br label %bucle_arc_release.exit489

bucle_arc_release.exit489:                        ; preds = %bucle_arc_release.exit472, %skip_dtor.i480
  %hdr.i491 = getelementptr i8, ptr %385, i64 -16
  %rc.i492 = load i64, ptr %hdr.i491, align 4
  %rc1.i493 = add i64 %rc.i492, -1
  store i64 %rc1.i493, ptr %hdr.i491, align 4
  %447 = icmp eq i64 %rc1.i493, 0
  br i1 %447, label %do_free.i494, label %bucle_arc_release.exit506

do_free.i494:                                     ; preds = %bucle_arc_release.exit489
  %tidp.i495 = getelementptr i8, ptr %385, i64 -8
  %tid.i496 = load i32, ptr %tidp.i495, align 4
  %448 = add i32 %tid.i496, -1
  %449 = icmp ult i32 %448, 63
  br i1 %449, label %lookup_desc.i498, label %skip_dtor.i497

lookup_desc.i498:                                 ; preds = %do_free.i494
  %idx.i499 = zext nneg i32 %tid.i496 to i64
  %slot.i500 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i499
  %desc.i501 = load ptr, ptr %slot.i500, align 8
  %450 = icmp eq ptr %desc.i501, null
  br i1 %450, label %skip_dtor.i497, label %read_dtor.i502

read_dtor.i502:                                   ; preds = %lookup_desc.i498
  %dtorp.i503 = getelementptr inbounds nuw i8, ptr %desc.i501, i64 16
  %dtor.i504 = load ptr, ptr %dtorp.i503, align 8
  %451 = icmp eq ptr %dtor.i504, null
  br i1 %451, label %skip_dtor.i497, label %call_dtor.i505

call_dtor.i505:                                   ; preds = %read_dtor.i502
  tail call void %dtor.i504(ptr nonnull %385)
  br label %skip_dtor.i497

skip_dtor.i497:                                   ; preds = %call_dtor.i505, %read_dtor.i502, %lookup_desc.i498, %do_free.i494
  tail call void @bucle_pool_free(ptr %hdr.i491)
  br label %bucle_arc_release.exit506

bucle_arc_release.exit506:                        ; preds = %bucle_arc_release.exit489, %skip_dtor.i497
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
  %hdr.i.i508 = getelementptr i8, ptr %458, i64 -16
  %459 = load i64, ptr %hdr.i.i508, align 4
  %460 = icmp eq i64 %459, 1
  br i1 %460, label %bucle_string_arc_unique.exit524, label %do_release.i.i509

do_release.i.i509:                                ; preds = %bucle_arc_release.exit506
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
  %rc.i.i510 = load i64, ptr %hdr.i.i508, align 8
  %rc1.i.i511 = add i64 %rc.i.i510, -1
  store i64 %rc1.i.i511, ptr %hdr.i.i508, align 8
  %469 = icmp eq i64 %rc1.i.i511, 0
  br i1 %469, label %do_free.i.i512, label %bucle_string_arc_unique.exit524

do_free.i.i512:                                   ; preds = %do_release.i.i509
  %tidp.i.i513 = getelementptr i8, ptr %458, i64 -8
  %tid.i.i514 = load i32, ptr %tidp.i.i513, align 4
  %470 = add i32 %tid.i.i514, -1
  %471 = icmp ult i32 %470, 63
  br i1 %471, label %lookup_desc.i.i516, label %skip_dtor.i.i515

lookup_desc.i.i516:                               ; preds = %do_free.i.i512
  %idx.i.i517 = zext nneg i32 %tid.i.i514 to i64
  %slot.i.i518 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i517
  %desc.i.i519 = load ptr, ptr %slot.i.i518, align 8
  %472 = icmp eq ptr %desc.i.i519, null
  br i1 %472, label %skip_dtor.i.i515, label %read_dtor.i.i520

read_dtor.i.i520:                                 ; preds = %lookup_desc.i.i516
  %dtorp.i.i521 = getelementptr inbounds nuw i8, ptr %desc.i.i519, i64 16
  %dtor.i.i522 = load ptr, ptr %dtorp.i.i521, align 8
  %473 = icmp eq ptr %dtor.i.i522, null
  br i1 %473, label %skip_dtor.i.i515, label %call_dtor.i.i523

call_dtor.i.i523:                                 ; preds = %read_dtor.i.i520
  tail call void %dtor.i.i522(ptr nonnull %458) #31
  br label %skip_dtor.i.i515

skip_dtor.i.i515:                                 ; preds = %call_dtor.i.i523, %read_dtor.i.i520, %lookup_desc.i.i516, %do_free.i.i512
  tail call void @bucle_pool_free(ptr %hdr.i.i508)
  br label %bucle_string_arc_unique.exit524

bucle_string_arc_unique.exit524:                  ; preds = %bucle_arc_release.exit506, %do_release.i.i509, %skip_dtor.i.i515
  %474 = phi ptr [ %464, %skip_dtor.i.i515 ], [ %458, %bucle_arc_release.exit506 ], [ %464, %do_release.i.i509 ]
  store ptr %474, ptr @__bucle.src.1.s, align 8
  tail call void @pascal_string_insert(ptr nonnull %452, ptr nonnull %474, i64 1)
  %hdr.i526 = getelementptr i8, ptr %452, i64 -16
  %rc.i527 = load i64, ptr %hdr.i526, align 4
  %rc1.i528 = add i64 %rc.i527, -1
  store i64 %rc1.i528, ptr %hdr.i526, align 4
  %475 = icmp eq i64 %rc1.i528, 0
  br i1 %475, label %do_free.i529, label %bucle_arc_release.exit541

do_free.i529:                                     ; preds = %bucle_string_arc_unique.exit524
  %tidp.i530 = getelementptr i8, ptr %452, i64 -8
  %tid.i531 = load i32, ptr %tidp.i530, align 4
  %476 = add i32 %tid.i531, -1
  %477 = icmp ult i32 %476, 63
  br i1 %477, label %lookup_desc.i533, label %skip_dtor.i532

lookup_desc.i533:                                 ; preds = %do_free.i529
  %idx.i534 = zext nneg i32 %tid.i531 to i64
  %slot.i535 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i534
  %desc.i536 = load ptr, ptr %slot.i535, align 8
  %478 = icmp eq ptr %desc.i536, null
  br i1 %478, label %skip_dtor.i532, label %read_dtor.i537

read_dtor.i537:                                   ; preds = %lookup_desc.i533
  %dtorp.i538 = getelementptr inbounds nuw i8, ptr %desc.i536, i64 16
  %dtor.i539 = load ptr, ptr %dtorp.i538, align 8
  %479 = icmp eq ptr %dtor.i539, null
  br i1 %479, label %skip_dtor.i532, label %call_dtor.i540

call_dtor.i540:                                   ; preds = %read_dtor.i537
  tail call void %dtor.i539(ptr nonnull %452)
  br label %skip_dtor.i532

skip_dtor.i532:                                   ; preds = %call_dtor.i540, %read_dtor.i537, %lookup_desc.i533, %do_free.i529
  tail call void @bucle_pool_free(ptr %hdr.i526)
  br label %bucle_arc_release.exit541

bucle_arc_release.exit541:                        ; preds = %bucle_string_arc_unique.exit524, %skip_dtor.i532
  %480 = load ptr, ptr @__bucle.src.1.s, align 8
  %481 = icmp eq ptr %480, null
  br i1 %481, label %write_cstr.exit542, label %482

482:                                              ; preds = %bucle_arc_release.exit541
  %483 = getelementptr inbounds nuw i8, ptr %480, i64 16
  %484 = load ptr, ptr %483, align 8, !tbaa !20
  br label %write_cstr.exit542

write_cstr.exit542:                               ; preds = %bucle_arc_release.exit541, %482
  %485 = phi ptr [ %484, %482 ], [ @kPascalEmptyStringData, %bucle_arc_release.exit541 ]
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

514:                                              ; preds = %write_cstr.exit542
  %515 = getelementptr inbounds nuw i8, ptr %512, i64 16
  %516 = load ptr, ptr %515, align 8, !tbaa !20
  br label %pascal_string_pos.exit

pascal_string_pos.exit:                           ; preds = %write_cstr.exit542, %514
  %517 = phi ptr [ %516, %514 ], [ @kPascalEmptyStringData, %write_cstr.exit542 ]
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
  %spec.select750 = select i1 %547, ptr @.str.true, ptr @.str.false
  br label %pascal_string_eq.exit.thread

pascal_string_eq.exit.thread:                     ; preds = %pascal_string_eq.exit, %pascal_string_pos.exit, %540
  %548 = phi ptr [ @.str.false, %pascal_string_pos.exit ], [ %spec.select750, %pascal_string_eq.exit ], [ @.str.false, %540 ]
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
  %putchar.i543 = tail call i32 @putchar(i32 10)
  %hdr.i545 = getelementptr i8, ptr %569, i64 -16
  %rc.i546 = load i64, ptr %hdr.i545, align 8
  %rc1.i547 = add i64 %rc.i546, -1
  store i64 %rc1.i547, ptr %hdr.i545, align 8
  %581 = icmp eq i64 %rc1.i547, 0
  br i1 %581, label %do_free.i548, label %bucle_arc_release.exit560

do_free.i548:                                     ; preds = %pascal_string_eq.exit.thread
  %tidp.i549 = getelementptr i8, ptr %569, i64 -8
  %tid.i550 = load i32, ptr %tidp.i549, align 4
  %582 = add i32 %tid.i550, -1
  %583 = icmp ult i32 %582, 63
  br i1 %583, label %lookup_desc.i552, label %skip_dtor.i551

lookup_desc.i552:                                 ; preds = %do_free.i548
  %idx.i553 = zext nneg i32 %tid.i550 to i64
  %slot.i554 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i553
  %desc.i555 = load ptr, ptr %slot.i554, align 8
  %584 = icmp eq ptr %desc.i555, null
  br i1 %584, label %skip_dtor.i551, label %read_dtor.i556

read_dtor.i556:                                   ; preds = %lookup_desc.i552
  %dtorp.i557 = getelementptr inbounds nuw i8, ptr %desc.i555, i64 16
  %dtor.i558 = load ptr, ptr %dtorp.i557, align 8
  %585 = icmp eq ptr %dtor.i558, null
  br i1 %585, label %skip_dtor.i551, label %call_dtor.i559

call_dtor.i559:                                   ; preds = %read_dtor.i556
  tail call void %dtor.i558(ptr nonnull %569)
  br label %skip_dtor.i551

skip_dtor.i551:                                   ; preds = %call_dtor.i559, %read_dtor.i556, %lookup_desc.i552, %do_free.i548
  tail call void @bucle_pool_free(ptr %hdr.i545)
  br label %bucle_arc_release.exit560

bucle_arc_release.exit560:                        ; preds = %pascal_string_eq.exit.thread, %skip_dtor.i551
  %hdr.i562 = getelementptr i8, ptr %562, i64 -16
  %rc.i563 = load i64, ptr %hdr.i562, align 4
  %rc1.i564 = add i64 %rc.i563, -1
  store i64 %rc1.i564, ptr %hdr.i562, align 4
  %586 = icmp eq i64 %rc1.i564, 0
  br i1 %586, label %do_free.i565, label %bucle_arc_release.exit577

do_free.i565:                                     ; preds = %bucle_arc_release.exit560
  %tidp.i566 = getelementptr i8, ptr %562, i64 -8
  %tid.i567 = load i32, ptr %tidp.i566, align 4
  %587 = add i32 %tid.i567, -1
  %588 = icmp ult i32 %587, 63
  br i1 %588, label %lookup_desc.i569, label %skip_dtor.i568

lookup_desc.i569:                                 ; preds = %do_free.i565
  %idx.i570 = zext nneg i32 %tid.i567 to i64
  %slot.i571 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i570
  %desc.i572 = load ptr, ptr %slot.i571, align 8
  %589 = icmp eq ptr %desc.i572, null
  br i1 %589, label %skip_dtor.i568, label %read_dtor.i573

read_dtor.i573:                                   ; preds = %lookup_desc.i569
  %dtorp.i574 = getelementptr inbounds nuw i8, ptr %desc.i572, i64 16
  %dtor.i575 = load ptr, ptr %dtorp.i574, align 8
  %590 = icmp eq ptr %dtor.i575, null
  br i1 %590, label %skip_dtor.i568, label %call_dtor.i576

call_dtor.i576:                                   ; preds = %read_dtor.i573
  tail call void %dtor.i575(ptr nonnull %562)
  br label %skip_dtor.i568

skip_dtor.i568:                                   ; preds = %call_dtor.i576, %read_dtor.i573, %lookup_desc.i569, %do_free.i565
  tail call void @bucle_pool_free(ptr %hdr.i562)
  br label %bucle_arc_release.exit577

bucle_arc_release.exit577:                        ; preds = %bucle_arc_release.exit560, %skip_dtor.i568
  %hdr.i579 = getelementptr i8, ptr %557, i64 -16
  %rc.i580 = load i64, ptr %hdr.i579, align 4
  %rc1.i581 = add i64 %rc.i580, -1
  store i64 %rc1.i581, ptr %hdr.i579, align 4
  %591 = icmp eq i64 %rc1.i581, 0
  br i1 %591, label %do_free.i582, label %bucle_arc_release.exit594

do_free.i582:                                     ; preds = %bucle_arc_release.exit577
  %tidp.i583 = getelementptr i8, ptr %557, i64 -8
  %tid.i584 = load i32, ptr %tidp.i583, align 4
  %592 = add i32 %tid.i584, -1
  %593 = icmp ult i32 %592, 63
  br i1 %593, label %lookup_desc.i586, label %skip_dtor.i585

lookup_desc.i586:                                 ; preds = %do_free.i582
  %idx.i587 = zext nneg i32 %tid.i584 to i64
  %slot.i588 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i587
  %desc.i589 = load ptr, ptr %slot.i588, align 8
  %594 = icmp eq ptr %desc.i589, null
  br i1 %594, label %skip_dtor.i585, label %read_dtor.i590

read_dtor.i590:                                   ; preds = %lookup_desc.i586
  %dtorp.i591 = getelementptr inbounds nuw i8, ptr %desc.i589, i64 16
  %dtor.i592 = load ptr, ptr %dtorp.i591, align 8
  %595 = icmp eq ptr %dtor.i592, null
  br i1 %595, label %skip_dtor.i585, label %call_dtor.i593

call_dtor.i593:                                   ; preds = %read_dtor.i590
  tail call void %dtor.i592(ptr nonnull %557)
  br label %skip_dtor.i585

skip_dtor.i585:                                   ; preds = %call_dtor.i593, %read_dtor.i590, %lookup_desc.i586, %do_free.i582
  tail call void @bucle_pool_free(ptr %hdr.i579)
  br label %bucle_arc_release.exit594

bucle_arc_release.exit594:                        ; preds = %bucle_arc_release.exit577, %skip_dtor.i585
  %hdr.i596 = getelementptr i8, ptr %550, i64 -16
  %rc.i597 = load i64, ptr %hdr.i596, align 4
  %rc1.i598 = add i64 %rc.i597, -1
  store i64 %rc1.i598, ptr %hdr.i596, align 4
  %596 = icmp eq i64 %rc1.i598, 0
  br i1 %596, label %do_free.i599, label %bucle_arc_release.exit611

do_free.i599:                                     ; preds = %bucle_arc_release.exit594
  %tidp.i600 = getelementptr i8, ptr %550, i64 -8
  %tid.i601 = load i32, ptr %tidp.i600, align 4
  %597 = add i32 %tid.i601, -1
  %598 = icmp ult i32 %597, 63
  br i1 %598, label %lookup_desc.i603, label %skip_dtor.i602

lookup_desc.i603:                                 ; preds = %do_free.i599
  %idx.i604 = zext nneg i32 %tid.i601 to i64
  %slot.i605 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i604
  %desc.i606 = load ptr, ptr %slot.i605, align 8
  %599 = icmp eq ptr %desc.i606, null
  br i1 %599, label %skip_dtor.i602, label %read_dtor.i607

read_dtor.i607:                                   ; preds = %lookup_desc.i603
  %dtorp.i608 = getelementptr inbounds nuw i8, ptr %desc.i606, i64 16
  %dtor.i609 = load ptr, ptr %dtorp.i608, align 8
  %600 = icmp eq ptr %dtor.i609, null
  br i1 %600, label %skip_dtor.i602, label %call_dtor.i610

call_dtor.i610:                                   ; preds = %read_dtor.i607
  tail call void %dtor.i609(ptr nonnull %550)
  br label %skip_dtor.i602

skip_dtor.i602:                                   ; preds = %call_dtor.i610, %read_dtor.i607, %lookup_desc.i603, %do_free.i599
  tail call void @bucle_pool_free(ptr %hdr.i596)
  br label %bucle_arc_release.exit611

bucle_arc_release.exit611:                        ; preds = %bucle_arc_release.exit594, %skip_dtor.i602
  %hdr.i613 = getelementptr i8, ptr %534, i64 -16
  %rc.i614 = load i64, ptr %hdr.i613, align 4
  %rc1.i615 = add i64 %rc.i614, -1
  store i64 %rc1.i615, ptr %hdr.i613, align 4
  %601 = icmp eq i64 %rc1.i615, 0
  br i1 %601, label %do_free.i616, label %bucle_arc_release.exit628

do_free.i616:                                     ; preds = %bucle_arc_release.exit611
  %tidp.i617 = getelementptr i8, ptr %534, i64 -8
  %tid.i618 = load i32, ptr %tidp.i617, align 4
  %602 = add i32 %tid.i618, -1
  %603 = icmp ult i32 %602, 63
  br i1 %603, label %lookup_desc.i620, label %skip_dtor.i619

lookup_desc.i620:                                 ; preds = %do_free.i616
  %idx.i621 = zext nneg i32 %tid.i618 to i64
  %slot.i622 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i621
  %desc.i623 = load ptr, ptr %slot.i622, align 8
  %604 = icmp eq ptr %desc.i623, null
  br i1 %604, label %skip_dtor.i619, label %read_dtor.i624

read_dtor.i624:                                   ; preds = %lookup_desc.i620
  %dtorp.i625 = getelementptr inbounds nuw i8, ptr %desc.i623, i64 16
  %dtor.i626 = load ptr, ptr %dtorp.i625, align 8
  %605 = icmp eq ptr %dtor.i626, null
  br i1 %605, label %skip_dtor.i619, label %call_dtor.i627

call_dtor.i627:                                   ; preds = %read_dtor.i624
  tail call void %dtor.i626(ptr nonnull %534)
  br label %skip_dtor.i619

skip_dtor.i619:                                   ; preds = %call_dtor.i627, %read_dtor.i624, %lookup_desc.i620, %do_free.i616
  tail call void @bucle_pool_free(ptr %hdr.i613)
  br label %bucle_arc_release.exit628

bucle_arc_release.exit628:                        ; preds = %bucle_arc_release.exit611, %skip_dtor.i619
  %hdr.i630 = getelementptr i8, ptr %526, i64 -16
  %rc.i631 = load i64, ptr %hdr.i630, align 4
  %rc1.i632 = add i64 %rc.i631, -1
  store i64 %rc1.i632, ptr %hdr.i630, align 4
  %606 = icmp eq i64 %rc1.i632, 0
  br i1 %606, label %do_free.i633, label %bucle_arc_release.exit645

do_free.i633:                                     ; preds = %bucle_arc_release.exit628
  %tidp.i634 = getelementptr i8, ptr %526, i64 -8
  %tid.i635 = load i32, ptr %tidp.i634, align 4
  %607 = add i32 %tid.i635, -1
  %608 = icmp ult i32 %607, 63
  br i1 %608, label %lookup_desc.i637, label %skip_dtor.i636

lookup_desc.i637:                                 ; preds = %do_free.i633
  %idx.i638 = zext nneg i32 %tid.i635 to i64
  %slot.i639 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i638
  %desc.i640 = load ptr, ptr %slot.i639, align 8
  %609 = icmp eq ptr %desc.i640, null
  br i1 %609, label %skip_dtor.i636, label %read_dtor.i641

read_dtor.i641:                                   ; preds = %lookup_desc.i637
  %dtorp.i642 = getelementptr inbounds nuw i8, ptr %desc.i640, i64 16
  %dtor.i643 = load ptr, ptr %dtorp.i642, align 8
  %610 = icmp eq ptr %dtor.i643, null
  br i1 %610, label %skip_dtor.i636, label %call_dtor.i644

call_dtor.i644:                                   ; preds = %read_dtor.i641
  tail call void %dtor.i643(ptr nonnull %526)
  br label %skip_dtor.i636

skip_dtor.i636:                                   ; preds = %call_dtor.i644, %read_dtor.i641, %lookup_desc.i637, %do_free.i633
  tail call void @bucle_pool_free(ptr %hdr.i630)
  br label %bucle_arc_release.exit645

bucle_arc_release.exit645:                        ; preds = %bucle_arc_release.exit628, %skip_dtor.i636
  %hdr.i647 = getelementptr i8, ptr %507, i64 -16
  %rc.i648 = load i64, ptr %hdr.i647, align 4
  %rc1.i649 = add i64 %rc.i648, -1
  store i64 %rc1.i649, ptr %hdr.i647, align 4
  %611 = icmp eq i64 %rc1.i649, 0
  br i1 %611, label %do_free.i650, label %bucle_arc_release.exit662

do_free.i650:                                     ; preds = %bucle_arc_release.exit645
  %tidp.i651 = getelementptr i8, ptr %507, i64 -8
  %tid.i652 = load i32, ptr %tidp.i651, align 4
  %612 = add i32 %tid.i652, -1
  %613 = icmp ult i32 %612, 63
  br i1 %613, label %lookup_desc.i654, label %skip_dtor.i653

lookup_desc.i654:                                 ; preds = %do_free.i650
  %idx.i655 = zext nneg i32 %tid.i652 to i64
  %slot.i656 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i655
  %desc.i657 = load ptr, ptr %slot.i656, align 8
  %614 = icmp eq ptr %desc.i657, null
  br i1 %614, label %skip_dtor.i653, label %read_dtor.i658

read_dtor.i658:                                   ; preds = %lookup_desc.i654
  %dtorp.i659 = getelementptr inbounds nuw i8, ptr %desc.i657, i64 16
  %dtor.i660 = load ptr, ptr %dtorp.i659, align 8
  %615 = icmp eq ptr %dtor.i660, null
  br i1 %615, label %skip_dtor.i653, label %call_dtor.i661

call_dtor.i661:                                   ; preds = %read_dtor.i658
  tail call void %dtor.i660(ptr nonnull %507)
  br label %skip_dtor.i653

skip_dtor.i653:                                   ; preds = %call_dtor.i661, %read_dtor.i658, %lookup_desc.i654, %do_free.i650
  tail call void @bucle_pool_free(ptr %hdr.i647)
  br label %bucle_arc_release.exit662

bucle_arc_release.exit662:                        ; preds = %bucle_arc_release.exit645, %skip_dtor.i653
  %hdr.i664 = getelementptr i8, ptr %500, i64 -16
  %rc.i665 = load i64, ptr %hdr.i664, align 4
  %rc1.i666 = add i64 %rc.i665, -1
  store i64 %rc1.i666, ptr %hdr.i664, align 4
  %616 = icmp eq i64 %rc1.i666, 0
  br i1 %616, label %do_free.i667, label %bucle_arc_release.exit679

do_free.i667:                                     ; preds = %bucle_arc_release.exit662
  %tidp.i668 = getelementptr i8, ptr %500, i64 -8
  %tid.i669 = load i32, ptr %tidp.i668, align 4
  %617 = add i32 %tid.i669, -1
  %618 = icmp ult i32 %617, 63
  br i1 %618, label %lookup_desc.i671, label %skip_dtor.i670

lookup_desc.i671:                                 ; preds = %do_free.i667
  %idx.i672 = zext nneg i32 %tid.i669 to i64
  %slot.i673 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i672
  %desc.i674 = load ptr, ptr %slot.i673, align 8
  %619 = icmp eq ptr %desc.i674, null
  br i1 %619, label %skip_dtor.i670, label %read_dtor.i675

read_dtor.i675:                                   ; preds = %lookup_desc.i671
  %dtorp.i676 = getelementptr inbounds nuw i8, ptr %desc.i674, i64 16
  %dtor.i677 = load ptr, ptr %dtorp.i676, align 8
  %620 = icmp eq ptr %dtor.i677, null
  br i1 %620, label %skip_dtor.i670, label %call_dtor.i678

call_dtor.i678:                                   ; preds = %read_dtor.i675
  tail call void %dtor.i677(ptr nonnull %500)
  br label %skip_dtor.i670

skip_dtor.i670:                                   ; preds = %call_dtor.i678, %read_dtor.i675, %lookup_desc.i671, %do_free.i667
  tail call void @bucle_pool_free(ptr %hdr.i664)
  br label %bucle_arc_release.exit679

bucle_arc_release.exit679:                        ; preds = %bucle_arc_release.exit662, %skip_dtor.i670
  %hdr.i681 = getelementptr i8, ptr %494, i64 -16
  %rc.i682 = load i64, ptr %hdr.i681, align 4
  %rc1.i683 = add i64 %rc.i682, -1
  store i64 %rc1.i683, ptr %hdr.i681, align 4
  %621 = icmp eq i64 %rc1.i683, 0
  br i1 %621, label %do_free.i684, label %bucle_arc_release.exit696

do_free.i684:                                     ; preds = %bucle_arc_release.exit679
  %tidp.i685 = getelementptr i8, ptr %494, i64 -8
  %tid.i686 = load i32, ptr %tidp.i685, align 4
  %622 = add i32 %tid.i686, -1
  %623 = icmp ult i32 %622, 63
  br i1 %623, label %lookup_desc.i688, label %skip_dtor.i687

lookup_desc.i688:                                 ; preds = %do_free.i684
  %idx.i689 = zext nneg i32 %tid.i686 to i64
  %slot.i690 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i689
  %desc.i691 = load ptr, ptr %slot.i690, align 8
  %624 = icmp eq ptr %desc.i691, null
  br i1 %624, label %skip_dtor.i687, label %read_dtor.i692

read_dtor.i692:                                   ; preds = %lookup_desc.i688
  %dtorp.i693 = getelementptr inbounds nuw i8, ptr %desc.i691, i64 16
  %dtor.i694 = load ptr, ptr %dtorp.i693, align 8
  %625 = icmp eq ptr %dtor.i694, null
  br i1 %625, label %skip_dtor.i687, label %call_dtor.i695

call_dtor.i695:                                   ; preds = %read_dtor.i692
  tail call void %dtor.i694(ptr nonnull %494)
  br label %skip_dtor.i687

skip_dtor.i687:                                   ; preds = %call_dtor.i695, %read_dtor.i692, %lookup_desc.i688, %do_free.i684
  tail call void @bucle_pool_free(ptr %hdr.i681)
  br label %bucle_arc_release.exit696

bucle_arc_release.exit696:                        ; preds = %bucle_arc_release.exit679, %skip_dtor.i687
  %hdr.i698 = getelementptr i8, ptr %487, i64 -16
  %rc.i699 = load i64, ptr %hdr.i698, align 4
  %rc1.i700 = add i64 %rc.i699, -1
  store i64 %rc1.i700, ptr %hdr.i698, align 4
  %626 = icmp eq i64 %rc1.i700, 0
  br i1 %626, label %do_free.i701, label %bucle_arc_release.exit713

do_free.i701:                                     ; preds = %bucle_arc_release.exit696
  %tidp.i702 = getelementptr i8, ptr %487, i64 -8
  %tid.i703 = load i32, ptr %tidp.i702, align 4
  %627 = add i32 %tid.i703, -1
  %628 = icmp ult i32 %627, 63
  br i1 %628, label %lookup_desc.i705, label %skip_dtor.i704

lookup_desc.i705:                                 ; preds = %do_free.i701
  %idx.i706 = zext nneg i32 %tid.i703 to i64
  %slot.i707 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i706
  %desc.i708 = load ptr, ptr %slot.i707, align 8
  %629 = icmp eq ptr %desc.i708, null
  br i1 %629, label %skip_dtor.i704, label %read_dtor.i709

read_dtor.i709:                                   ; preds = %lookup_desc.i705
  %dtorp.i710 = getelementptr inbounds nuw i8, ptr %desc.i708, i64 16
  %dtor.i711 = load ptr, ptr %dtorp.i710, align 8
  %630 = icmp eq ptr %dtor.i711, null
  br i1 %630, label %skip_dtor.i704, label %call_dtor.i712

call_dtor.i712:                                   ; preds = %read_dtor.i709
  tail call void %dtor.i711(ptr nonnull %487)
  br label %skip_dtor.i704

skip_dtor.i704:                                   ; preds = %call_dtor.i712, %read_dtor.i709, %lookup_desc.i705, %do_free.i701
  tail call void @bucle_pool_free(ptr %hdr.i698)
  br label %bucle_arc_release.exit713

bucle_arc_release.exit713:                        ; preds = %bucle_arc_release.exit696, %skip_dtor.i704
  %631 = load ptr, ptr @__bucle.src.1.s, align 8
  %632 = icmp eq ptr %631, null
  br i1 %632, label %bucle_arc_release.exit730, label %do_release.i714

do_release.i714:                                  ; preds = %bucle_arc_release.exit713
  %hdr.i715 = getelementptr i8, ptr %631, i64 -16
  %rc.i716 = load i64, ptr %hdr.i715, align 4
  %rc1.i717 = add i64 %rc.i716, -1
  store i64 %rc1.i717, ptr %hdr.i715, align 4
  %633 = icmp eq i64 %rc1.i717, 0
  br i1 %633, label %do_free.i718, label %bucle_arc_release.exit730

do_free.i718:                                     ; preds = %do_release.i714
  %tidp.i719 = getelementptr i8, ptr %631, i64 -8
  %tid.i720 = load i32, ptr %tidp.i719, align 4
  %634 = add i32 %tid.i720, -1
  %635 = icmp ult i32 %634, 63
  br i1 %635, label %lookup_desc.i722, label %skip_dtor.i721

lookup_desc.i722:                                 ; preds = %do_free.i718
  %idx.i723 = zext nneg i32 %tid.i720 to i64
  %slot.i724 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i723
  %desc.i725 = load ptr, ptr %slot.i724, align 8
  %636 = icmp eq ptr %desc.i725, null
  br i1 %636, label %skip_dtor.i721, label %read_dtor.i726

read_dtor.i726:                                   ; preds = %lookup_desc.i722
  %dtorp.i727 = getelementptr inbounds nuw i8, ptr %desc.i725, i64 16
  %dtor.i728 = load ptr, ptr %dtorp.i727, align 8
  %637 = icmp eq ptr %dtor.i728, null
  br i1 %637, label %skip_dtor.i721, label %call_dtor.i729

call_dtor.i729:                                   ; preds = %read_dtor.i726
  tail call void %dtor.i728(ptr nonnull %631)
  br label %skip_dtor.i721

skip_dtor.i721:                                   ; preds = %call_dtor.i729, %read_dtor.i726, %lookup_desc.i722, %do_free.i718
  tail call void @bucle_pool_free(ptr %hdr.i715)
  br label %bucle_arc_release.exit730

bucle_arc_release.exit730:                        ; preds = %bucle_arc_release.exit713, %do_release.i714, %skip_dtor.i721
  %638 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.3.box, i64 8), align 8
  %639 = icmp eq ptr %638, null
  br i1 %639, label %bucle_arc_release.exit747, label %do_release.i731

do_release.i731:                                  ; preds = %bucle_arc_release.exit730
  %hdr.i732 = getelementptr i8, ptr %638, i64 -16
  %rc.i733 = load i64, ptr %hdr.i732, align 4
  %rc1.i734 = add i64 %rc.i733, -1
  store i64 %rc1.i734, ptr %hdr.i732, align 4
  %640 = icmp eq i64 %rc1.i734, 0
  br i1 %640, label %do_free.i735, label %bucle_arc_release.exit747

do_free.i735:                                     ; preds = %do_release.i731
  %tidp.i736 = getelementptr i8, ptr %638, i64 -8
  %tid.i737 = load i32, ptr %tidp.i736, align 4
  %641 = add i32 %tid.i737, -1
  %642 = icmp ult i32 %641, 63
  br i1 %642, label %lookup_desc.i739, label %skip_dtor.i738

lookup_desc.i739:                                 ; preds = %do_free.i735
  %idx.i740 = zext nneg i32 %tid.i737 to i64
  %slot.i741 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i740
  %desc.i742 = load ptr, ptr %slot.i741, align 8
  %643 = icmp eq ptr %desc.i742, null
  br i1 %643, label %skip_dtor.i738, label %read_dtor.i743

read_dtor.i743:                                   ; preds = %lookup_desc.i739
  %dtorp.i744 = getelementptr inbounds nuw i8, ptr %desc.i742, i64 16
  %dtor.i745 = load ptr, ptr %dtorp.i744, align 8
  %644 = icmp eq ptr %dtor.i745, null
  br i1 %644, label %skip_dtor.i738, label %call_dtor.i746

call_dtor.i746:                                   ; preds = %read_dtor.i743
  tail call void %dtor.i745(ptr nonnull %638)
  br label %skip_dtor.i738

skip_dtor.i738:                                   ; preds = %call_dtor.i746, %read_dtor.i743, %lookup_desc.i739, %do_free.i735
  tail call void @bucle_pool_free(ptr %hdr.i732)
  br label %bucle_arc_release.exit747

bucle_arc_release.exit747:                        ; preds = %bucle_arc_release.exit730, %do_release.i731, %skip_dtor.i738
  ret i32 0

if.then22:                                        ; preds = %for.body19
  %645 = add i64 %358, 1
  store i64 %645, ptr @__bucle.src.1.i, align 8
  br label %if.merge23

if.merge23:                                       ; preds = %if.then22, %for.body19
  %646 = phi i64 [ %645, %if.then22 ], [ %358, %for.body19 ]
  %647 = add nuw nsw i64 %storemerge7756, 1
  %648 = lshr i64 %647, 6
  %649 = and i64 %647, 63
  %650 = getelementptr inbounds nuw i64, ptr @__bucle.src.7.letters, i64 %648
  %651 = load i64, ptr %650, align 8
  %652 = shl nuw i64 1, %649
  %653 = and i64 %652, %651
  %.not8.1 = icmp eq i64 %653, 0
  br i1 %.not8.1, label %if.merge23.1, label %if.then22.1

if.then22.1:                                      ; preds = %if.merge23
  %654 = add i64 %646, 1
  store i64 %654, ptr @__bucle.src.1.i, align 8
  br label %if.merge23.1

if.merge23.1:                                     ; preds = %if.then22.1, %if.merge23
  %655 = phi i64 [ %654, %if.then22.1 ], [ %646, %if.merge23 ]
  %656 = add nuw nsw i64 %storemerge7756, 2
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
