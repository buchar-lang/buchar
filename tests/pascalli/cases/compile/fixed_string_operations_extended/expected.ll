; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@__bucle.src.5.fixed = global { i32, [33 x i8] } zeroinitializer
@__bucle.src.8.arcvalue = local_unnamed_addr global ptr null
@__bucle.src.6.joined = local_unnamed_addr global ptr null
@__bucle.src.7.clipped = local_unnamed_addr global ptr null
@__bucle.src.12.dynamicvalue = local_unnamed_addr global ptr null
@__bucle.src.9.selfvalue = local_unnamed_addr global ptr null
@.str.lit.13 = private unnamed_addr constant [6 x i8] c"alpha\00", align 1
@.str.lit.95 = private unnamed_addr constant [4 x i8] c"abc\00", align 1
@kPascalStringTypeId = internal unnamed_addr global i32 0, align 4
@kPascalStringDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str, i64 24, ptr @pascal_string_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str = private unnamed_addr constant [7 x i8] c"string\00", align 1
@.str.1 = private unnamed_addr constant [14 x i8] c"string.insert\00", align 1
@kPascalEmptyStringData = internal global [1 x i8] zeroinitializer, align 1
@.str.17 = private unnamed_addr constant [14 x i8] c"string.concat\00", align 1
@.str.2.19 = private unnamed_addr constant [20 x i8] c"fixed string.insert\00", align 1
@.str.3 = private unnamed_addr constant [55 x i8] c"runtime error: fixed-string capacity exceeded (length=\00", align 1
@.str.4 = private unnamed_addr constant [12 x i8] c", capacity=\00", align 1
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
  %6 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 5)
  %7 = getelementptr inbounds nuw i8, ptr %6, i64 16
  %8 = load ptr, ptr %7, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(5) %8, ptr noundef nonnull align 1 dereferenceable(5) @.str.lit.13, i64 5, i1 false)
  %9 = load ptr, ptr %7, align 8, !tbaa !18
  %10 = getelementptr inbounds nuw i8, ptr %9, i64 5
  store i8 0, ptr %10, align 1, !tbaa !23
  store i64 5, ptr %6, align 8, !tbaa !24
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(6) getelementptr inbounds nuw (i8, ptr @__bucle.src.5.fixed, i64 4), ptr noundef nonnull align 1 dereferenceable(6) @.str.lit.13, i64 6, i1 false)
  store i32 5, ptr @__bucle.src.5.fixed, align 16, !tbaa !9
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
  tail call void @bucle_pool_free(ptr %hdr.i)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %pascal_strings_init.exit, %skip_dtor.i
  %16 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 5)
  %17 = getelementptr inbounds nuw i8, ptr %16, i64 16
  %18 = load ptr, ptr %17, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(5) %18, ptr noundef nonnull align 1 dereferenceable(5) @.str.lit.13, i64 5, i1 false)
  %19 = load ptr, ptr %17, align 8, !tbaa !18
  %20 = getelementptr inbounds nuw i8, ptr %19, i64 5
  store i8 0, ptr %20, align 1, !tbaa !23
  store i64 5, ptr %16, align 8, !tbaa !24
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
  tail call void @bucle_pool_free(ptr %hdr.i3)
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
  tail call void @bucle_pool_free(ptr %hdr.i1)
  br label %bucle_arc_release.exit35

bucle_arc_release.exit35:                         ; preds = %bucle_arc_release.exit18, %skip_dtor.i26
  %34 = load i32, ptr @__bucle.src.5.fixed, align 16, !tbaa !9
  %35 = zext i32 %34 to i64
  %36 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %35)
  %putchar.i = tail call i32 @putchar(i32 10)
  %37 = load ptr, ptr @__bucle.src.8.arcvalue, align 8
  %38 = load i32, ptr @__bucle.src.5.fixed, align 16, !tbaa !9
  %39 = zext i32 %38 to i64
  %40 = icmp eq ptr %37, null
  br i1 %40, label %bucle_string_arc_length.exit, label %41

41:                                               ; preds = %bucle_arc_release.exit35
  %42 = getelementptr inbounds nuw i8, ptr %37, i64 16
  %43 = load ptr, ptr %42, align 8, !tbaa !18
  %44 = load i64, ptr %37, align 8, !tbaa !24
  br label %bucle_string_arc_length.exit

bucle_string_arc_length.exit:                     ; preds = %bucle_arc_release.exit35, %41
  %45 = phi ptr [ %43, %41 ], [ @kPascalEmptyStringData, %bucle_arc_release.exit35 ]
  %46 = phi i64 [ %44, %41 ], [ 0, %bucle_arc_release.exit35 ]
  %47 = icmp eq i64 %46, %39
  br i1 %47, label %bucle_string_view_equal.exit, label %bucle_string_view_equal.exit.thread

bucle_string_view_equal.exit:                     ; preds = %bucle_string_arc_length.exit
  %48 = tail call i32 @memcmp(ptr noundef nonnull readonly getelementptr inbounds nuw (i8, ptr @__bucle.src.5.fixed, i64 4), ptr noundef readonly %45, i64 noundef %39)
  %.fr = freeze i32 %48
  %49 = icmp eq i32 %.fr, 0
  %spec.select = select i1 %49, ptr @.str.true, ptr @.str.false
  br label %bucle_string_view_equal.exit.thread

bucle_string_view_equal.exit.thread:              ; preds = %bucle_string_view_equal.exit, %bucle_string_arc_length.exit
  %50 = phi ptr [ @.str.false, %bucle_string_arc_length.exit ], [ %spec.select, %bucle_string_view_equal.exit ]
  %51 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.str.4.59, ptr nonnull %50)
  %putchar.i36 = tail call i32 @putchar(i32 10)
  %52 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 4)
  %53 = getelementptr inbounds nuw i8, ptr %52, i64 16
  %54 = load ptr, ptr %53, align 8, !tbaa !18
  store i32 1635018082, ptr %54, align 1
  %55 = load ptr, ptr %53, align 8, !tbaa !18
  %56 = getelementptr inbounds nuw i8, ptr %55, i64 4
  store i8 0, ptr %56, align 1, !tbaa !23
  store i64 4, ptr %52, align 8, !tbaa !24
  %57 = load i32, ptr @__bucle.src.5.fixed, align 16, !tbaa !9
  %58 = icmp eq i32 %57, 4
  br i1 %58, label %bucle_string_view_equal.exit37, label %bucle_string_view_equal.exit37.thread

bucle_string_view_equal.exit37:                   ; preds = %bucle_string_view_equal.exit.thread
  %59 = load ptr, ptr %53, align 8, !tbaa !18
  %60 = tail call i32 @memcmp(ptr noundef nonnull readonly dereferenceable(4) getelementptr inbounds nuw (i8, ptr @__bucle.src.5.fixed, i64 4), ptr noundef nonnull readonly dereferenceable(4) %59, i64 noundef 4)
  %.fr476 = freeze i32 %60
  %.not = icmp eq i32 %.fr476, 0
  br i1 %.not, label %61, label %bucle_string_view_equal.exit37.thread

bucle_string_view_equal.exit37.thread:            ; preds = %bucle_string_view_equal.exit.thread, %bucle_string_view_equal.exit37
  br label %61

61:                                               ; preds = %bucle_string_view_equal.exit37, %bucle_string_view_equal.exit37.thread
  %62 = phi ptr [ @.str.true, %bucle_string_view_equal.exit37.thread ], [ @.str.false, %bucle_string_view_equal.exit37 ]
  %63 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.str.4.59, ptr nonnull %62)
  %putchar.i38 = tail call i32 @putchar(i32 10)
  %hdr.i40 = getelementptr i8, ptr %52, i64 -16
  %rc.i41 = load i64, ptr %hdr.i40, align 4
  %rc1.i42 = add i64 %rc.i41, -1
  store i64 %rc1.i42, ptr %hdr.i40, align 4
  %64 = icmp eq i64 %rc1.i42, 0
  br i1 %64, label %do_free.i43, label %bucle_arc_release.exit55

do_free.i43:                                      ; preds = %61
  %tidp.i44 = getelementptr i8, ptr %52, i64 -8
  %tid.i45 = load i32, ptr %tidp.i44, align 4
  %65 = add i32 %tid.i45, -1
  %66 = icmp ult i32 %65, 63
  br i1 %66, label %lookup_desc.i47, label %skip_dtor.i46

lookup_desc.i47:                                  ; preds = %do_free.i43
  %idx.i48 = zext nneg i32 %tid.i45 to i64
  %slot.i49 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i48
  %desc.i50 = load ptr, ptr %slot.i49, align 8
  %67 = icmp eq ptr %desc.i50, null
  br i1 %67, label %skip_dtor.i46, label %read_dtor.i51

read_dtor.i51:                                    ; preds = %lookup_desc.i47
  %dtorp.i52 = getelementptr inbounds nuw i8, ptr %desc.i50, i64 16
  %dtor.i53 = load ptr, ptr %dtorp.i52, align 8
  %68 = icmp eq ptr %dtor.i53, null
  br i1 %68, label %skip_dtor.i46, label %call_dtor.i54

call_dtor.i54:                                    ; preds = %read_dtor.i51
  tail call void %dtor.i53(ptr nonnull %52)
  br label %skip_dtor.i46

skip_dtor.i46:                                    ; preds = %call_dtor.i54, %read_dtor.i51, %lookup_desc.i47, %do_free.i43
  tail call void @bucle_pool_free(ptr %hdr.i40)
  br label %bucle_arc_release.exit55

bucle_arc_release.exit55:                         ; preds = %61, %skip_dtor.i46
  %69 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 2)
  %70 = getelementptr inbounds nuw i8, ptr %69, i64 16
  %71 = load ptr, ptr %70, align 8, !tbaa !18
  store i16 26736, ptr %71, align 1
  %72 = load ptr, ptr %70, align 8, !tbaa !18
  %73 = getelementptr inbounds nuw i8, ptr %72, i64 2
  store i8 0, ptr %73, align 1, !tbaa !23
  store i64 2, ptr %69, align 8, !tbaa !24
  %74 = load ptr, ptr %70, align 8, !tbaa !18
  %75 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) getelementptr inbounds nuw (i8, ptr @__bucle.src.5.fixed, i64 4), ptr noundef nonnull readonly dereferenceable(1) %74) #32
  %76 = icmp eq ptr %75, null
  %77 = ptrtoint ptr %75 to i64
  %78 = add i64 %77, add (i64 sub (i64 0, i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.fixed, i64 4) to i64)), i64 1)
  %79 = select i1 %76, i64 0, i64 %78
  %80 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %79)
  %putchar.i56 = tail call i32 @putchar(i32 10)
  %hdr.i58 = getelementptr i8, ptr %69, i64 -16
  %rc.i59 = load i64, ptr %hdr.i58, align 8
  %rc1.i60 = add i64 %rc.i59, -1
  store i64 %rc1.i60, ptr %hdr.i58, align 8
  %81 = icmp eq i64 %rc1.i60, 0
  br i1 %81, label %do_free.i61, label %86

do_free.i61:                                      ; preds = %bucle_arc_release.exit55
  %tidp.i62 = getelementptr i8, ptr %69, i64 -8
  %tid.i63 = load i32, ptr %tidp.i62, align 4
  %82 = add i32 %tid.i63, -1
  %83 = icmp ult i32 %82, 63
  br i1 %83, label %lookup_desc.i65, label %skip_dtor.i64

lookup_desc.i65:                                  ; preds = %do_free.i61
  %idx.i66 = zext nneg i32 %tid.i63 to i64
  %slot.i67 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i66
  %desc.i68 = load ptr, ptr %slot.i67, align 8
  %84 = icmp eq ptr %desc.i68, null
  br i1 %84, label %skip_dtor.i64, label %read_dtor.i69

read_dtor.i69:                                    ; preds = %lookup_desc.i65
  %dtorp.i70 = getelementptr inbounds nuw i8, ptr %desc.i68, i64 16
  %dtor.i71 = load ptr, ptr %dtorp.i70, align 8
  %85 = icmp eq ptr %dtor.i71, null
  br i1 %85, label %skip_dtor.i64, label %call_dtor.i72

call_dtor.i72:                                    ; preds = %read_dtor.i69
  tail call void %dtor.i71(ptr nonnull %69)
  br label %skip_dtor.i64

skip_dtor.i64:                                    ; preds = %call_dtor.i72, %read_dtor.i69, %lookup_desc.i65, %do_free.i61
  tail call void @bucle_pool_free(ptr %hdr.i58)
  br label %86

86:                                               ; preds = %skip_dtor.i64, %bucle_arc_release.exit55
  %87 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 2)
  %88 = getelementptr inbounds nuw i8, ptr %87, i64 16
  %89 = load ptr, ptr %88, align 8, !tbaa !18
  store i16 30765, ptr %89, align 1
  %90 = load ptr, ptr %88, align 8, !tbaa !18
  %91 = getelementptr inbounds nuw i8, ptr %90, i64 2
  store i8 0, ptr %91, align 1, !tbaa !23
  store i64 2, ptr %87, align 8, !tbaa !24
  %92 = load i32, ptr @__bucle.src.5.fixed, align 16, !tbaa !9
  %93 = zext i32 %92 to i64
  %94 = load ptr, ptr %88, align 8, !tbaa !18
  %95 = add nuw nsw i64 %93, 3
  %96 = tail call ptr @bucle_pool_malloc(i64 noundef %95) #33
  %97 = icmp eq ptr %96, null
  br i1 %97, label %98, label %bucle_string_view_concat.exit

98:                                               ; preds = %86
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.17) #32
  unreachable

bucle_string_view_concat.exit:                    ; preds = %86
  %99 = add nuw nsw i64 %93, 2
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %96, ptr nonnull readonly align 4 getelementptr inbounds nuw (i8, ptr @__bucle.src.5.fixed, i64 4), i64 %93, i1 false)
  %100 = getelementptr inbounds nuw i8, ptr %96, i64 %93
  %101 = load i16, ptr %94, align 1
  store i16 %101, ptr %100, align 1
  %102 = getelementptr inbounds nuw i8, ptr %96, i64 %99
  store i8 0, ptr %102, align 1, !tbaa !23
  %103 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %99)
  %104 = getelementptr inbounds nuw i8, ptr %103, i64 16
  %105 = load ptr, ptr %104, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(1) %105, ptr noundef nonnull readonly align 1 dereferenceable(1) %96, i64 %99, i1 false)
  %106 = load ptr, ptr %104, align 8, !tbaa !18
  %107 = getelementptr inbounds nuw i8, ptr %106, i64 %99
  store i8 0, ptr %107, align 1, !tbaa !23
  store i64 %99, ptr %103, align 8, !tbaa !24
  tail call void @bucle_pool_free(ptr noundef nonnull %96)
  %hdr.i74 = getelementptr i8, ptr %103, i64 -16
  %rc.i75 = load i64, ptr %hdr.i74, align 8
  %108 = add i64 %rc.i75, 1
  store i64 %108, ptr %hdr.i74, align 8
  %109 = load ptr, ptr @__bucle.src.6.joined, align 8
  %110 = icmp eq ptr %109, null
  br i1 %110, label %bucle_arc_release.exit92, label %do_release.i76

do_release.i76:                                   ; preds = %bucle_string_view_concat.exit
  %hdr.i77 = getelementptr i8, ptr %109, i64 -16
  %rc.i78 = load i64, ptr %hdr.i77, align 4
  %rc1.i79 = add i64 %rc.i78, -1
  store i64 %rc1.i79, ptr %hdr.i77, align 4
  %111 = icmp eq i64 %rc1.i79, 0
  br i1 %111, label %do_free.i80, label %bucle_arc_release.exit92

do_free.i80:                                      ; preds = %do_release.i76
  %tidp.i81 = getelementptr i8, ptr %109, i64 -8
  %tid.i82 = load i32, ptr %tidp.i81, align 4
  %112 = add i32 %tid.i82, -1
  %113 = icmp ult i32 %112, 63
  br i1 %113, label %lookup_desc.i84, label %skip_dtor.i83

lookup_desc.i84:                                  ; preds = %do_free.i80
  %idx.i85 = zext nneg i32 %tid.i82 to i64
  %slot.i86 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i85
  %desc.i87 = load ptr, ptr %slot.i86, align 8
  %114 = icmp eq ptr %desc.i87, null
  br i1 %114, label %skip_dtor.i83, label %read_dtor.i88

read_dtor.i88:                                    ; preds = %lookup_desc.i84
  %dtorp.i89 = getelementptr inbounds nuw i8, ptr %desc.i87, i64 16
  %dtor.i90 = load ptr, ptr %dtorp.i89, align 8
  %115 = icmp eq ptr %dtor.i90, null
  br i1 %115, label %skip_dtor.i83, label %call_dtor.i91

call_dtor.i91:                                    ; preds = %read_dtor.i88
  tail call void %dtor.i90(ptr nonnull %109)
  br label %skip_dtor.i83

skip_dtor.i83:                                    ; preds = %call_dtor.i91, %read_dtor.i88, %lookup_desc.i84, %do_free.i80
  tail call void @bucle_pool_free(ptr %hdr.i77)
  br label %bucle_arc_release.exit92

bucle_arc_release.exit92:                         ; preds = %bucle_string_view_concat.exit, %do_release.i76, %skip_dtor.i83
  store ptr %103, ptr @__bucle.src.6.joined, align 8
  %rc.i95 = load i64, ptr %hdr.i74, align 4
  %rc1.i96 = add i64 %rc.i95, -1
  store i64 %rc1.i96, ptr %hdr.i74, align 4
  %116 = icmp eq i64 %rc1.i96, 0
  br i1 %116, label %do_free.i97, label %bucle_arc_release.exit109

do_free.i97:                                      ; preds = %bucle_arc_release.exit92
  %tidp.i98 = getelementptr i8, ptr %103, i64 -8
  %tid.i99 = load i32, ptr %tidp.i98, align 4
  %117 = add i32 %tid.i99, -1
  %118 = icmp ult i32 %117, 63
  br i1 %118, label %lookup_desc.i101, label %skip_dtor.i100

lookup_desc.i101:                                 ; preds = %do_free.i97
  %idx.i102 = zext nneg i32 %tid.i99 to i64
  %slot.i103 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i102
  %desc.i104 = load ptr, ptr %slot.i103, align 8
  %119 = icmp eq ptr %desc.i104, null
  br i1 %119, label %skip_dtor.i100, label %read_dtor.i105

read_dtor.i105:                                   ; preds = %lookup_desc.i101
  %dtorp.i106 = getelementptr inbounds nuw i8, ptr %desc.i104, i64 16
  %dtor.i107 = load ptr, ptr %dtorp.i106, align 8
  %120 = icmp eq ptr %dtor.i107, null
  br i1 %120, label %skip_dtor.i100, label %call_dtor.i108

call_dtor.i108:                                   ; preds = %read_dtor.i105
  tail call void %dtor.i107(ptr nonnull %103)
  br label %skip_dtor.i100

skip_dtor.i100:                                   ; preds = %call_dtor.i108, %read_dtor.i105, %lookup_desc.i101, %do_free.i97
  tail call void @bucle_pool_free(ptr %hdr.i74)
  br label %bucle_arc_release.exit109

bucle_arc_release.exit109:                        ; preds = %bucle_arc_release.exit92, %skip_dtor.i100
  %hdr.i111 = getelementptr i8, ptr %87, i64 -16
  %rc.i112 = load i64, ptr %hdr.i111, align 4
  %rc1.i113 = add i64 %rc.i112, -1
  store i64 %rc1.i113, ptr %hdr.i111, align 4
  %121 = icmp eq i64 %rc1.i113, 0
  br i1 %121, label %do_free.i114, label %bucle_arc_release.exit126

do_free.i114:                                     ; preds = %bucle_arc_release.exit109
  %tidp.i115 = getelementptr i8, ptr %87, i64 -8
  %tid.i116 = load i32, ptr %tidp.i115, align 4
  %122 = add i32 %tid.i116, -1
  %123 = icmp ult i32 %122, 63
  br i1 %123, label %lookup_desc.i118, label %skip_dtor.i117

lookup_desc.i118:                                 ; preds = %do_free.i114
  %idx.i119 = zext nneg i32 %tid.i116 to i64
  %slot.i120 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i119
  %desc.i121 = load ptr, ptr %slot.i120, align 8
  %124 = icmp eq ptr %desc.i121, null
  br i1 %124, label %skip_dtor.i117, label %read_dtor.i122

read_dtor.i122:                                   ; preds = %lookup_desc.i118
  %dtorp.i123 = getelementptr inbounds nuw i8, ptr %desc.i121, i64 16
  %dtor.i124 = load ptr, ptr %dtorp.i123, align 8
  %125 = icmp eq ptr %dtor.i124, null
  br i1 %125, label %skip_dtor.i117, label %call_dtor.i125

call_dtor.i125:                                   ; preds = %read_dtor.i122
  tail call void %dtor.i124(ptr nonnull %87)
  br label %skip_dtor.i117

skip_dtor.i117:                                   ; preds = %call_dtor.i125, %read_dtor.i122, %lookup_desc.i118, %do_free.i114
  tail call void @bucle_pool_free(ptr %hdr.i111)
  br label %bucle_arc_release.exit126

bucle_arc_release.exit126:                        ; preds = %bucle_arc_release.exit109, %skip_dtor.i117
  %126 = load ptr, ptr @__bucle.src.6.joined, align 8
  %127 = icmp eq ptr %126, null
  br i1 %127, label %write_cstr.exit, label %128

128:                                              ; preds = %bucle_arc_release.exit126
  %129 = getelementptr inbounds nuw i8, ptr %126, i64 16
  %130 = load ptr, ptr %129, align 8, !tbaa !18
  br label %write_cstr.exit

write_cstr.exit:                                  ; preds = %bucle_arc_release.exit126, %128
  %131 = phi ptr [ %130, %128 ], [ @kPascalEmptyStringData, %bucle_arc_release.exit126 ]
  %132 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.59, ptr noundef %131) #32
  %putchar.i127 = tail call i32 @putchar(i32 10)
  %133 = load i32, ptr @__bucle.src.5.fixed, align 16, !tbaa !9
  %134 = zext i32 %133 to i64
  %135 = icmp ne i32 %133, 0
  %136 = zext i1 %135 to i64
  %137 = sub nsw i64 %134, %136
  %138 = tail call i64 @llvm.umin.i64(i64 %137, i64 3)
  %139 = getelementptr inbounds nuw i8, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.fixed, i64 4), i64 %136
  %140 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %138)
  %141 = getelementptr inbounds nuw i8, ptr %140, i64 16
  %142 = load ptr, ptr %141, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %142, ptr nonnull readonly align 1 %139, i64 %138, i1 false)
  %143 = load ptr, ptr %141, align 8, !tbaa !18
  %144 = getelementptr inbounds nuw i8, ptr %143, i64 %138
  store i8 0, ptr %144, align 1, !tbaa !23
  store i64 %138, ptr %140, align 8, !tbaa !24
  %hdr.i128 = getelementptr i8, ptr %140, i64 -16
  %rc.i129 = load i64, ptr %hdr.i128, align 8
  %145 = add i64 %rc.i129, 1
  store i64 %145, ptr %hdr.i128, align 8
  %146 = load ptr, ptr @__bucle.src.7.clipped, align 8
  %147 = icmp eq ptr %146, null
  br i1 %147, label %bucle_arc_release.exit146, label %do_release.i130

do_release.i130:                                  ; preds = %write_cstr.exit
  %hdr.i131 = getelementptr i8, ptr %146, i64 -16
  %rc.i132 = load i64, ptr %hdr.i131, align 4
  %rc1.i133 = add i64 %rc.i132, -1
  store i64 %rc1.i133, ptr %hdr.i131, align 4
  %148 = icmp eq i64 %rc1.i133, 0
  br i1 %148, label %do_free.i134, label %bucle_arc_release.exit146

do_free.i134:                                     ; preds = %do_release.i130
  %tidp.i135 = getelementptr i8, ptr %146, i64 -8
  %tid.i136 = load i32, ptr %tidp.i135, align 4
  %149 = add i32 %tid.i136, -1
  %150 = icmp ult i32 %149, 63
  br i1 %150, label %lookup_desc.i138, label %skip_dtor.i137

lookup_desc.i138:                                 ; preds = %do_free.i134
  %idx.i139 = zext nneg i32 %tid.i136 to i64
  %slot.i140 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i139
  %desc.i141 = load ptr, ptr %slot.i140, align 8
  %151 = icmp eq ptr %desc.i141, null
  br i1 %151, label %skip_dtor.i137, label %read_dtor.i142

read_dtor.i142:                                   ; preds = %lookup_desc.i138
  %dtorp.i143 = getelementptr inbounds nuw i8, ptr %desc.i141, i64 16
  %dtor.i144 = load ptr, ptr %dtorp.i143, align 8
  %152 = icmp eq ptr %dtor.i144, null
  br i1 %152, label %skip_dtor.i137, label %call_dtor.i145

call_dtor.i145:                                   ; preds = %read_dtor.i142
  tail call void %dtor.i144(ptr nonnull %146)
  br label %skip_dtor.i137

skip_dtor.i137:                                   ; preds = %call_dtor.i145, %read_dtor.i142, %lookup_desc.i138, %do_free.i134
  tail call void @bucle_pool_free(ptr %hdr.i131)
  br label %bucle_arc_release.exit146

bucle_arc_release.exit146:                        ; preds = %write_cstr.exit, %do_release.i130, %skip_dtor.i137
  store ptr %140, ptr @__bucle.src.7.clipped, align 8
  %rc.i149 = load i64, ptr %hdr.i128, align 4
  %rc1.i150 = add i64 %rc.i149, -1
  store i64 %rc1.i150, ptr %hdr.i128, align 4
  %153 = icmp eq i64 %rc1.i150, 0
  br i1 %153, label %do_free.i151, label %bucle_arc_release.exit163

do_free.i151:                                     ; preds = %bucle_arc_release.exit146
  %tidp.i152 = getelementptr i8, ptr %140, i64 -8
  %tid.i153 = load i32, ptr %tidp.i152, align 4
  %154 = add i32 %tid.i153, -1
  %155 = icmp ult i32 %154, 63
  br i1 %155, label %lookup_desc.i155, label %skip_dtor.i154

lookup_desc.i155:                                 ; preds = %do_free.i151
  %idx.i156 = zext nneg i32 %tid.i153 to i64
  %slot.i157 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i156
  %desc.i158 = load ptr, ptr %slot.i157, align 8
  %156 = icmp eq ptr %desc.i158, null
  br i1 %156, label %skip_dtor.i154, label %read_dtor.i159

read_dtor.i159:                                   ; preds = %lookup_desc.i155
  %dtorp.i160 = getelementptr inbounds nuw i8, ptr %desc.i158, i64 16
  %dtor.i161 = load ptr, ptr %dtorp.i160, align 8
  %157 = icmp eq ptr %dtor.i161, null
  br i1 %157, label %skip_dtor.i154, label %call_dtor.i162

call_dtor.i162:                                   ; preds = %read_dtor.i159
  tail call void %dtor.i161(ptr nonnull %140)
  br label %skip_dtor.i154

skip_dtor.i154:                                   ; preds = %call_dtor.i162, %read_dtor.i159, %lookup_desc.i155, %do_free.i151
  tail call void @bucle_pool_free(ptr %hdr.i128)
  br label %bucle_arc_release.exit163

bucle_arc_release.exit163:                        ; preds = %bucle_arc_release.exit146, %skip_dtor.i154
  %158 = load ptr, ptr @__bucle.src.7.clipped, align 8
  %159 = icmp eq ptr %158, null
  br i1 %159, label %write_cstr.exit164, label %160

160:                                              ; preds = %bucle_arc_release.exit163
  %161 = getelementptr inbounds nuw i8, ptr %158, i64 16
  %162 = load ptr, ptr %161, align 8, !tbaa !18
  br label %write_cstr.exit164

write_cstr.exit164:                               ; preds = %bucle_arc_release.exit163, %160
  %163 = phi ptr [ %162, %160 ], [ @kPascalEmptyStringData, %bucle_arc_release.exit163 ]
  %164 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.59, ptr noundef %163) #32
  %putchar.i165 = tail call i32 @putchar(i32 10)
  %165 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %166 = getelementptr inbounds nuw i8, ptr %165, i64 16
  %167 = load ptr, ptr %166, align 8, !tbaa !18
  store i8 33, ptr %167, align 1
  %168 = load ptr, ptr %166, align 8, !tbaa !18
  %169 = getelementptr inbounds nuw i8, ptr %168, i64 1
  store i8 0, ptr %169, align 1, !tbaa !23
  store i64 1, ptr %165, align 8, !tbaa !24
  %170 = load i32, ptr @__bucle.src.5.fixed, align 16, !tbaa !9
  %171 = zext i32 %170 to i64
  %172 = add nuw nsw i64 %171, 1
  %173 = icmp ugt i32 %170, 31
  br i1 %173, label %174, label %bucle_fixed_string_insert.exit

174:                                              ; preds = %write_cstr.exit164
  tail call fastcc void @bucle_fixed_string_capacity_error(i64 noundef %172, i64 noundef 32)
  unreachable

bucle_fixed_string_insert.exit:                   ; preds = %write_cstr.exit164
  %175 = load ptr, ptr %166, align 8, !tbaa !18
  %176 = tail call i64 @llvm.umin.i64(i64 %172, i64 3)
  %177 = load i8, ptr %175, align 1
  %178 = getelementptr i8, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.fixed, i64 4), i64 %176
  %179 = getelementptr i8, ptr %178, i64 -1
  %180 = add nuw nsw i64 %171, 2
  %181 = sub nsw i64 %180, %176
  tail call void @llvm.memmove.p0.p0.i64(ptr nonnull align 1 %178, ptr align 1 %179, i64 %181, i1 false)
  store i8 %177, ptr %179, align 1
  %182 = trunc nuw nsw i64 %172 to i32
  store i32 %182, ptr @__bucle.src.5.fixed, align 16, !tbaa !9
  %hdr.i167 = getelementptr i8, ptr %165, i64 -16
  %rc.i168 = load i64, ptr %hdr.i167, align 8
  %rc1.i169 = add i64 %rc.i168, -1
  store i64 %rc1.i169, ptr %hdr.i167, align 8
  %183 = icmp eq i64 %rc1.i169, 0
  br i1 %183, label %do_free.i170, label %188

do_free.i170:                                     ; preds = %bucle_fixed_string_insert.exit
  %tidp.i171 = getelementptr i8, ptr %165, i64 -8
  %tid.i172 = load i32, ptr %tidp.i171, align 4
  %184 = add i32 %tid.i172, -1
  %185 = icmp ult i32 %184, 63
  br i1 %185, label %lookup_desc.i174, label %skip_dtor.i173

lookup_desc.i174:                                 ; preds = %do_free.i170
  %idx.i175 = zext nneg i32 %tid.i172 to i64
  %slot.i176 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i175
  %desc.i177 = load ptr, ptr %slot.i176, align 8
  %186 = icmp eq ptr %desc.i177, null
  br i1 %186, label %skip_dtor.i173, label %read_dtor.i178

read_dtor.i178:                                   ; preds = %lookup_desc.i174
  %dtorp.i179 = getelementptr inbounds nuw i8, ptr %desc.i177, i64 16
  %dtor.i180 = load ptr, ptr %dtorp.i179, align 8
  %187 = icmp eq ptr %dtor.i180, null
  br i1 %187, label %skip_dtor.i173, label %call_dtor.i181

call_dtor.i181:                                   ; preds = %read_dtor.i178
  tail call void %dtor.i180(ptr nonnull %165)
  br label %skip_dtor.i173

skip_dtor.i173:                                   ; preds = %call_dtor.i181, %read_dtor.i178, %lookup_desc.i174, %do_free.i170
  tail call void @bucle_pool_free(ptr %hdr.i167)
  br label %188

188:                                              ; preds = %skip_dtor.i173, %bucle_fixed_string_insert.exit
  %189 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 0)
  %190 = getelementptr inbounds nuw i8, ptr %189, i64 16
  %191 = load ptr, ptr %190, align 8, !tbaa !18
  store i8 0, ptr %191, align 1, !tbaa !23
  store i64 0, ptr %189, align 8, !tbaa !24
  %192 = load i32, ptr @__bucle.src.5.fixed, align 16, !tbaa !9
  %193 = zext i32 %192 to i64
  %194 = add nuw nsw i64 %193, 1
  %195 = tail call ptr @bucle_pool_malloc(i64 noundef %194) #33
  %196 = icmp eq ptr %195, null
  br i1 %196, label %197, label %bucle_string_view_concat.exit183

197:                                              ; preds = %188
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.17) #32
  unreachable

bucle_string_view_concat.exit183:                 ; preds = %188
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %195, ptr nonnull readonly align 4 getelementptr inbounds nuw (i8, ptr @__bucle.src.5.fixed, i64 4), i64 %193, i1 false)
  %198 = getelementptr inbounds nuw i8, ptr %195, i64 %193
  store i8 0, ptr %198, align 1, !tbaa !23
  %199 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %193)
  %200 = getelementptr inbounds nuw i8, ptr %199, i64 16
  %201 = load ptr, ptr %200, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %201, ptr nonnull readonly align 1 %195, i64 %193, i1 false)
  %202 = load ptr, ptr %200, align 8, !tbaa !18
  %203 = getelementptr inbounds nuw i8, ptr %202, i64 %193
  store i8 0, ptr %203, align 1, !tbaa !23
  store i64 %193, ptr %199, align 8, !tbaa !24
  tail call void @bucle_pool_free(ptr noundef nonnull %195)
  %204 = load ptr, ptr %200, align 8, !tbaa !18
  %205 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.59, ptr noundef %204) #32
  %putchar.i184 = tail call i32 @putchar(i32 10)
  %hdr.i186 = getelementptr i8, ptr %199, i64 -16
  %rc.i187 = load i64, ptr %hdr.i186, align 8
  %rc1.i188 = add i64 %rc.i187, -1
  store i64 %rc1.i188, ptr %hdr.i186, align 8
  %206 = icmp eq i64 %rc1.i188, 0
  br i1 %206, label %do_free.i189, label %bucle_arc_release.exit201

do_free.i189:                                     ; preds = %bucle_string_view_concat.exit183
  %tidp.i190 = getelementptr i8, ptr %199, i64 -8
  %tid.i191 = load i32, ptr %tidp.i190, align 4
  %207 = add i32 %tid.i191, -1
  %208 = icmp ult i32 %207, 63
  br i1 %208, label %lookup_desc.i193, label %skip_dtor.i192

lookup_desc.i193:                                 ; preds = %do_free.i189
  %idx.i194 = zext nneg i32 %tid.i191 to i64
  %slot.i195 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i194
  %desc.i196 = load ptr, ptr %slot.i195, align 8
  %209 = icmp eq ptr %desc.i196, null
  br i1 %209, label %skip_dtor.i192, label %read_dtor.i197

read_dtor.i197:                                   ; preds = %lookup_desc.i193
  %dtorp.i198 = getelementptr inbounds nuw i8, ptr %desc.i196, i64 16
  %dtor.i199 = load ptr, ptr %dtorp.i198, align 8
  %210 = icmp eq ptr %dtor.i199, null
  br i1 %210, label %skip_dtor.i192, label %call_dtor.i200

call_dtor.i200:                                   ; preds = %read_dtor.i197
  tail call void %dtor.i199(ptr nonnull %199)
  br label %skip_dtor.i192

skip_dtor.i192:                                   ; preds = %call_dtor.i200, %read_dtor.i197, %lookup_desc.i193, %do_free.i189
  tail call void @bucle_pool_free(ptr %hdr.i186)
  br label %bucle_arc_release.exit201

bucle_arc_release.exit201:                        ; preds = %bucle_string_view_concat.exit183, %skip_dtor.i192
  %hdr.i203 = getelementptr i8, ptr %189, i64 -16
  %rc.i204 = load i64, ptr %hdr.i203, align 4
  %rc1.i205 = add i64 %rc.i204, -1
  store i64 %rc1.i205, ptr %hdr.i203, align 4
  %211 = icmp eq i64 %rc1.i205, 0
  br i1 %211, label %do_free.i206, label %bucle_arc_release.exit218

do_free.i206:                                     ; preds = %bucle_arc_release.exit201
  %tidp.i207 = getelementptr i8, ptr %189, i64 -8
  %tid.i208 = load i32, ptr %tidp.i207, align 4
  %212 = add i32 %tid.i208, -1
  %213 = icmp ult i32 %212, 63
  br i1 %213, label %lookup_desc.i210, label %skip_dtor.i209

lookup_desc.i210:                                 ; preds = %do_free.i206
  %idx.i211 = zext nneg i32 %tid.i208 to i64
  %slot.i212 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i211
  %desc.i213 = load ptr, ptr %slot.i212, align 8
  %214 = icmp eq ptr %desc.i213, null
  br i1 %214, label %skip_dtor.i209, label %read_dtor.i214

read_dtor.i214:                                   ; preds = %lookup_desc.i210
  %dtorp.i215 = getelementptr inbounds nuw i8, ptr %desc.i213, i64 16
  %dtor.i216 = load ptr, ptr %dtorp.i215, align 8
  %215 = icmp eq ptr %dtor.i216, null
  br i1 %215, label %skip_dtor.i209, label %call_dtor.i217

call_dtor.i217:                                   ; preds = %read_dtor.i214
  tail call void %dtor.i216(ptr nonnull %189)
  br label %skip_dtor.i209

skip_dtor.i209:                                   ; preds = %call_dtor.i217, %read_dtor.i214, %lookup_desc.i210, %do_free.i206
  tail call void @bucle_pool_free(ptr %hdr.i203)
  br label %bucle_arc_release.exit218

bucle_arc_release.exit218:                        ; preds = %bucle_arc_release.exit201, %skip_dtor.i209
  %216 = load i32, ptr @__bucle.src.5.fixed, align 16, !tbaa !9
  %217 = icmp ult i32 %216, 2
  br i1 %217, label %226, label %218

218:                                              ; preds = %bucle_arc_release.exit218
  %219 = zext i32 %216 to i64
  %220 = add nsw i64 %219, -1
  %221 = tail call i64 @llvm.umin.i64(i64 %220, i64 2)
  %222 = getelementptr inbounds nuw i8, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.fixed, i64 5), i64 %221
  %223 = sub nuw nsw i64 %219, %221
  tail call void @llvm.memmove.p0.p0.i64(ptr nonnull align 1 getelementptr inbounds nuw (i8, ptr @__bucle.src.5.fixed, i64 5), ptr nonnull align 1 %222, i64 %223, i1 false)
  %224 = trunc nuw nsw i64 %221 to i32
  %225 = sub nuw i32 %216, %224
  store i32 %225, ptr @__bucle.src.5.fixed, align 16, !tbaa !9
  br label %226

226:                                              ; preds = %218, %bucle_arc_release.exit218
  %227 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 0)
  %228 = getelementptr inbounds nuw i8, ptr %227, i64 16
  %229 = load ptr, ptr %228, align 8, !tbaa !18
  store i8 0, ptr %229, align 1, !tbaa !23
  store i64 0, ptr %227, align 8, !tbaa !24
  %230 = load i32, ptr @__bucle.src.5.fixed, align 16, !tbaa !9
  %231 = zext i32 %230 to i64
  %232 = add nuw nsw i64 %231, 1
  %233 = tail call ptr @bucle_pool_malloc(i64 noundef %232) #33
  %234 = icmp eq ptr %233, null
  br i1 %234, label %235, label %bucle_string_view_concat.exit219

235:                                              ; preds = %226
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.17) #32
  unreachable

bucle_string_view_concat.exit219:                 ; preds = %226
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %233, ptr nonnull readonly align 4 getelementptr inbounds nuw (i8, ptr @__bucle.src.5.fixed, i64 4), i64 %231, i1 false)
  %236 = getelementptr inbounds nuw i8, ptr %233, i64 %231
  store i8 0, ptr %236, align 1, !tbaa !23
  %237 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %231)
  %238 = getelementptr inbounds nuw i8, ptr %237, i64 16
  %239 = load ptr, ptr %238, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %239, ptr nonnull readonly align 1 %233, i64 %231, i1 false)
  %240 = load ptr, ptr %238, align 8, !tbaa !18
  %241 = getelementptr inbounds nuw i8, ptr %240, i64 %231
  store i8 0, ptr %241, align 1, !tbaa !23
  store i64 %231, ptr %237, align 8, !tbaa !24
  tail call void @bucle_pool_free(ptr noundef nonnull %233)
  %242 = load ptr, ptr %238, align 8, !tbaa !18
  %243 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.59, ptr noundef %242) #32
  %putchar.i220 = tail call i32 @putchar(i32 10)
  %hdr.i222 = getelementptr i8, ptr %237, i64 -16
  %rc.i223 = load i64, ptr %hdr.i222, align 8
  %rc1.i224 = add i64 %rc.i223, -1
  store i64 %rc1.i224, ptr %hdr.i222, align 8
  %244 = icmp eq i64 %rc1.i224, 0
  br i1 %244, label %do_free.i225, label %bucle_arc_release.exit237

do_free.i225:                                     ; preds = %bucle_string_view_concat.exit219
  %tidp.i226 = getelementptr i8, ptr %237, i64 -8
  %tid.i227 = load i32, ptr %tidp.i226, align 4
  %245 = add i32 %tid.i227, -1
  %246 = icmp ult i32 %245, 63
  br i1 %246, label %lookup_desc.i229, label %skip_dtor.i228

lookup_desc.i229:                                 ; preds = %do_free.i225
  %idx.i230 = zext nneg i32 %tid.i227 to i64
  %slot.i231 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i230
  %desc.i232 = load ptr, ptr %slot.i231, align 8
  %247 = icmp eq ptr %desc.i232, null
  br i1 %247, label %skip_dtor.i228, label %read_dtor.i233

read_dtor.i233:                                   ; preds = %lookup_desc.i229
  %dtorp.i234 = getelementptr inbounds nuw i8, ptr %desc.i232, i64 16
  %dtor.i235 = load ptr, ptr %dtorp.i234, align 8
  %248 = icmp eq ptr %dtor.i235, null
  br i1 %248, label %skip_dtor.i228, label %call_dtor.i236

call_dtor.i236:                                   ; preds = %read_dtor.i233
  tail call void %dtor.i235(ptr nonnull %237)
  br label %skip_dtor.i228

skip_dtor.i228:                                   ; preds = %call_dtor.i236, %read_dtor.i233, %lookup_desc.i229, %do_free.i225
  tail call void @bucle_pool_free(ptr %hdr.i222)
  br label %bucle_arc_release.exit237

bucle_arc_release.exit237:                        ; preds = %bucle_string_view_concat.exit219, %skip_dtor.i228
  %hdr.i239 = getelementptr i8, ptr %227, i64 -16
  %rc.i240 = load i64, ptr %hdr.i239, align 4
  %rc1.i241 = add i64 %rc.i240, -1
  store i64 %rc1.i241, ptr %hdr.i239, align 4
  %249 = icmp eq i64 %rc1.i241, 0
  br i1 %249, label %do_free.i242, label %bucle_arc_release.exit254

do_free.i242:                                     ; preds = %bucle_arc_release.exit237
  %tidp.i243 = getelementptr i8, ptr %227, i64 -8
  %tid.i244 = load i32, ptr %tidp.i243, align 4
  %250 = add i32 %tid.i244, -1
  %251 = icmp ult i32 %250, 63
  br i1 %251, label %lookup_desc.i246, label %skip_dtor.i245

lookup_desc.i246:                                 ; preds = %do_free.i242
  %idx.i247 = zext nneg i32 %tid.i244 to i64
  %slot.i248 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i247
  %desc.i249 = load ptr, ptr %slot.i248, align 8
  %252 = icmp eq ptr %desc.i249, null
  br i1 %252, label %skip_dtor.i245, label %read_dtor.i250

read_dtor.i250:                                   ; preds = %lookup_desc.i246
  %dtorp.i251 = getelementptr inbounds nuw i8, ptr %desc.i249, i64 16
  %dtor.i252 = load ptr, ptr %dtorp.i251, align 8
  %253 = icmp eq ptr %dtor.i252, null
  br i1 %253, label %skip_dtor.i245, label %call_dtor.i253

call_dtor.i253:                                   ; preds = %read_dtor.i250
  tail call void %dtor.i252(ptr nonnull %227)
  br label %skip_dtor.i245

skip_dtor.i245:                                   ; preds = %call_dtor.i253, %read_dtor.i250, %lookup_desc.i246, %do_free.i242
  tail call void @bucle_pool_free(ptr %hdr.i239)
  br label %bucle_arc_release.exit254

bucle_arc_release.exit254:                        ; preds = %bucle_arc_release.exit237, %skip_dtor.i245
  %254 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 3)
  %255 = getelementptr inbounds nuw i8, ptr %254, i64 16
  %256 = load ptr, ptr %255, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(3) %256, ptr noundef nonnull align 1 dereferenceable(3) @.str.lit.95, i64 3, i1 false)
  %257 = load ptr, ptr %255, align 8, !tbaa !18
  %258 = getelementptr inbounds nuw i8, ptr %257, i64 3
  store i8 0, ptr %258, align 1, !tbaa !23
  store i64 3, ptr %254, align 8, !tbaa !24
  %hdr.i255 = getelementptr i8, ptr %254, i64 -16
  %rc.i256 = load i64, ptr %hdr.i255, align 8
  %259 = add i64 %rc.i256, 1
  store i64 %259, ptr %hdr.i255, align 8
  %260 = load ptr, ptr @__bucle.src.12.dynamicvalue, align 8
  %261 = icmp eq ptr %260, null
  br i1 %261, label %bucle_arc_release.exit273, label %do_release.i257

do_release.i257:                                  ; preds = %bucle_arc_release.exit254
  %hdr.i258 = getelementptr i8, ptr %260, i64 -16
  %rc.i259 = load i64, ptr %hdr.i258, align 4
  %rc1.i260 = add i64 %rc.i259, -1
  store i64 %rc1.i260, ptr %hdr.i258, align 4
  %262 = icmp eq i64 %rc1.i260, 0
  br i1 %262, label %do_free.i261, label %bucle_arc_release.exit273

do_free.i261:                                     ; preds = %do_release.i257
  %tidp.i262 = getelementptr i8, ptr %260, i64 -8
  %tid.i263 = load i32, ptr %tidp.i262, align 4
  %263 = add i32 %tid.i263, -1
  %264 = icmp ult i32 %263, 63
  br i1 %264, label %lookup_desc.i265, label %skip_dtor.i264

lookup_desc.i265:                                 ; preds = %do_free.i261
  %idx.i266 = zext nneg i32 %tid.i263 to i64
  %slot.i267 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i266
  %desc.i268 = load ptr, ptr %slot.i267, align 8
  %265 = icmp eq ptr %desc.i268, null
  br i1 %265, label %skip_dtor.i264, label %read_dtor.i269

read_dtor.i269:                                   ; preds = %lookup_desc.i265
  %dtorp.i270 = getelementptr inbounds nuw i8, ptr %desc.i268, i64 16
  %dtor.i271 = load ptr, ptr %dtorp.i270, align 8
  %266 = icmp eq ptr %dtor.i271, null
  br i1 %266, label %skip_dtor.i264, label %call_dtor.i272

call_dtor.i272:                                   ; preds = %read_dtor.i269
  tail call void %dtor.i271(ptr nonnull %260)
  br label %skip_dtor.i264

skip_dtor.i264:                                   ; preds = %call_dtor.i272, %read_dtor.i269, %lookup_desc.i265, %do_free.i261
  tail call void @bucle_pool_free(ptr %hdr.i258)
  br label %bucle_arc_release.exit273

bucle_arc_release.exit273:                        ; preds = %bucle_arc_release.exit254, %do_release.i257, %skip_dtor.i264
  store ptr %254, ptr @__bucle.src.12.dynamicvalue, align 8
  %rc.i276 = load i64, ptr %hdr.i255, align 4
  %rc1.i277 = add i64 %rc.i276, -1
  store i64 %rc1.i277, ptr %hdr.i255, align 4
  %267 = icmp eq i64 %rc1.i277, 0
  br i1 %267, label %do_free.i278, label %bucle_arc_release.exit290

do_free.i278:                                     ; preds = %bucle_arc_release.exit273
  %tidp.i279 = getelementptr i8, ptr %254, i64 -8
  %tid.i280 = load i32, ptr %tidp.i279, align 4
  %268 = add i32 %tid.i280, -1
  %269 = icmp ult i32 %268, 63
  br i1 %269, label %lookup_desc.i282, label %skip_dtor.i281

lookup_desc.i282:                                 ; preds = %do_free.i278
  %idx.i283 = zext nneg i32 %tid.i280 to i64
  %slot.i284 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i283
  %desc.i285 = load ptr, ptr %slot.i284, align 8
  %270 = icmp eq ptr %desc.i285, null
  br i1 %270, label %skip_dtor.i281, label %read_dtor.i286

read_dtor.i286:                                   ; preds = %lookup_desc.i282
  %dtorp.i287 = getelementptr inbounds nuw i8, ptr %desc.i285, i64 16
  %dtor.i288 = load ptr, ptr %dtorp.i287, align 8
  %271 = icmp eq ptr %dtor.i288, null
  br i1 %271, label %skip_dtor.i281, label %call_dtor.i289

call_dtor.i289:                                   ; preds = %read_dtor.i286
  tail call void %dtor.i288(ptr nonnull %254)
  br label %skip_dtor.i281

skip_dtor.i281:                                   ; preds = %call_dtor.i289, %read_dtor.i286, %lookup_desc.i282, %do_free.i278
  tail call void @bucle_pool_free(ptr %hdr.i255)
  br label %bucle_arc_release.exit290

bucle_arc_release.exit290:                        ; preds = %bucle_arc_release.exit273, %skip_dtor.i281
  %272 = load ptr, ptr @__bucle.src.12.dynamicvalue, align 8
  %273 = tail call ptr @pascal_string_ensure(ptr %272)
  %hdr.i.i = getelementptr i8, ptr %273, i64 -16
  %274 = load i64, ptr %hdr.i.i, align 4
  %275 = icmp eq i64 %274, 1
  br i1 %275, label %bucle_string_arc_unique.exit, label %do_release.i.i

do_release.i.i:                                   ; preds = %bucle_arc_release.exit290
  %276 = getelementptr inbounds nuw i8, ptr %273, i64 16
  %277 = load ptr, ptr %276, align 8, !tbaa !18
  %278 = load i64, ptr %273, align 8, !tbaa !24
  %279 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %278)
  %280 = getelementptr inbounds nuw i8, ptr %279, i64 16
  %281 = load ptr, ptr %280, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %281, ptr readonly align 1 %277, i64 %278, i1 false)
  %282 = load ptr, ptr %280, align 8, !tbaa !18
  %283 = getelementptr inbounds i8, ptr %282, i64 %278
  store i8 0, ptr %283, align 1, !tbaa !23
  store i64 %278, ptr %279, align 8, !tbaa !24
  %rc.i.i = load i64, ptr %hdr.i.i, align 8
  %rc1.i.i = add i64 %rc.i.i, -1
  store i64 %rc1.i.i, ptr %hdr.i.i, align 8
  %284 = icmp eq i64 %rc1.i.i, 0
  br i1 %284, label %do_free.i.i, label %bucle_string_arc_unique.exit

do_free.i.i:                                      ; preds = %do_release.i.i
  %tidp.i.i = getelementptr i8, ptr %273, i64 -8
  %tid.i.i = load i32, ptr %tidp.i.i, align 4
  %285 = add i32 %tid.i.i, -1
  %286 = icmp ult i32 %285, 63
  br i1 %286, label %lookup_desc.i.i, label %skip_dtor.i.i

lookup_desc.i.i:                                  ; preds = %do_free.i.i
  %idx.i.i291 = zext nneg i32 %tid.i.i to i64
  %slot.i.i292 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i291
  %desc.i.i = load ptr, ptr %slot.i.i292, align 8
  %287 = icmp eq ptr %desc.i.i, null
  br i1 %287, label %skip_dtor.i.i, label %read_dtor.i.i

read_dtor.i.i:                                    ; preds = %lookup_desc.i.i
  %dtorp.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i, i64 16
  %dtor.i.i = load ptr, ptr %dtorp.i.i, align 8
  %288 = icmp eq ptr %dtor.i.i, null
  br i1 %288, label %skip_dtor.i.i, label %call_dtor.i.i

call_dtor.i.i:                                    ; preds = %read_dtor.i.i
  tail call void %dtor.i.i(ptr nonnull %273) #32
  br label %skip_dtor.i.i

skip_dtor.i.i:                                    ; preds = %call_dtor.i.i, %read_dtor.i.i, %lookup_desc.i.i, %do_free.i.i
  tail call void @bucle_pool_free(ptr %hdr.i.i)
  br label %bucle_string_arc_unique.exit

bucle_string_arc_unique.exit:                     ; preds = %bucle_arc_release.exit290, %do_release.i.i, %skip_dtor.i.i
  %289 = phi ptr [ %279, %skip_dtor.i.i ], [ %273, %bucle_arc_release.exit290 ], [ %279, %do_release.i.i ]
  store ptr %289, ptr @__bucle.src.12.dynamicvalue, align 8
  %290 = load i32, ptr @__bucle.src.5.fixed, align 16, !tbaa !9
  %291 = zext i32 %290 to i64
  %292 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %291)
  %293 = getelementptr inbounds nuw i8, ptr %292, i64 16
  %294 = load ptr, ptr %293, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %294, ptr nonnull readonly align 4 getelementptr inbounds nuw (i8, ptr @__bucle.src.5.fixed, i64 4), i64 %291, i1 false)
  %295 = load ptr, ptr %293, align 8, !tbaa !18
  %296 = getelementptr inbounds nuw i8, ptr %295, i64 %291
  store i8 0, ptr %296, align 1, !tbaa !23
  store i64 %291, ptr %292, align 8, !tbaa !24
  tail call void @pascal_string_insert(ptr nonnull %292, ptr nonnull %289, i64 2)
  %hdr.i294 = getelementptr i8, ptr %292, i64 -16
  %rc.i295 = load i64, ptr %hdr.i294, align 8
  %rc1.i296 = add i64 %rc.i295, -1
  store i64 %rc1.i296, ptr %hdr.i294, align 8
  %297 = icmp eq i64 %rc1.i296, 0
  br i1 %297, label %do_free.i297, label %bucle_arc_release.exit309

do_free.i297:                                     ; preds = %bucle_string_arc_unique.exit
  %tidp.i298 = getelementptr i8, ptr %292, i64 -8
  %tid.i299 = load i32, ptr %tidp.i298, align 4
  %298 = add i32 %tid.i299, -1
  %299 = icmp ult i32 %298, 63
  br i1 %299, label %lookup_desc.i301, label %skip_dtor.i300

lookup_desc.i301:                                 ; preds = %do_free.i297
  %idx.i302 = zext nneg i32 %tid.i299 to i64
  %slot.i303 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i302
  %desc.i304 = load ptr, ptr %slot.i303, align 8
  %300 = icmp eq ptr %desc.i304, null
  br i1 %300, label %skip_dtor.i300, label %read_dtor.i305

read_dtor.i305:                                   ; preds = %lookup_desc.i301
  %dtorp.i306 = getelementptr inbounds nuw i8, ptr %desc.i304, i64 16
  %dtor.i307 = load ptr, ptr %dtorp.i306, align 8
  %301 = icmp eq ptr %dtor.i307, null
  br i1 %301, label %skip_dtor.i300, label %call_dtor.i308

call_dtor.i308:                                   ; preds = %read_dtor.i305
  tail call void %dtor.i307(ptr nonnull %292)
  br label %skip_dtor.i300

skip_dtor.i300:                                   ; preds = %call_dtor.i308, %read_dtor.i305, %lookup_desc.i301, %do_free.i297
  tail call void @bucle_pool_free(ptr %hdr.i294)
  br label %bucle_arc_release.exit309

bucle_arc_release.exit309:                        ; preds = %bucle_string_arc_unique.exit, %skip_dtor.i300
  %302 = load ptr, ptr @__bucle.src.12.dynamicvalue, align 8
  %303 = icmp eq ptr %302, null
  br i1 %303, label %write_cstr.exit310, label %304

304:                                              ; preds = %bucle_arc_release.exit309
  %305 = getelementptr inbounds nuw i8, ptr %302, i64 16
  %306 = load ptr, ptr %305, align 8, !tbaa !18
  br label %write_cstr.exit310

write_cstr.exit310:                               ; preds = %bucle_arc_release.exit309, %304
  %307 = phi ptr [ %306, %304 ], [ @kPascalEmptyStringData, %bucle_arc_release.exit309 ]
  %308 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.59, ptr noundef %307) #32
  %putchar.i311 = tail call i32 @putchar(i32 10)
  %309 = load ptr, ptr @__bucle.src.12.dynamicvalue, align 8
  %310 = icmp eq ptr %309, null
  br i1 %310, label %write_cstr.exit329, label %bucle_arc_refcount.exit.i

bucle_arc_refcount.exit.i:                        ; preds = %write_cstr.exit310
  %hdr.i.i312 = getelementptr i8, ptr %309, i64 -16
  %311 = load i64, ptr %hdr.i.i312, align 4
  %312 = icmp eq i64 %311, 1
  br i1 %312, label %326, label %do_release.i.i313

do_release.i.i313:                                ; preds = %bucle_arc_refcount.exit.i
  %313 = getelementptr inbounds nuw i8, ptr %309, i64 16
  %314 = load ptr, ptr %313, align 8, !tbaa !18
  %315 = load i64, ptr %309, align 8, !tbaa !24
  %316 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %315)
  %317 = getelementptr inbounds nuw i8, ptr %316, i64 16
  %318 = load ptr, ptr %317, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %318, ptr readonly align 1 %314, i64 %315, i1 false)
  %319 = load ptr, ptr %317, align 8, !tbaa !18
  %320 = getelementptr inbounds i8, ptr %319, i64 %315
  store i8 0, ptr %320, align 1, !tbaa !23
  store i64 %315, ptr %316, align 8, !tbaa !24
  %rc.i.i314 = load i64, ptr %hdr.i.i312, align 8
  %rc1.i.i315 = add i64 %rc.i.i314, -1
  store i64 %rc1.i.i315, ptr %hdr.i.i312, align 8
  %321 = icmp eq i64 %rc1.i.i315, 0
  br i1 %321, label %do_free.i.i316, label %326

do_free.i.i316:                                   ; preds = %do_release.i.i313
  %tidp.i.i317 = getelementptr i8, ptr %309, i64 -8
  %tid.i.i318 = load i32, ptr %tidp.i.i317, align 4
  %322 = add i32 %tid.i.i318, -1
  %323 = icmp ult i32 %322, 63
  br i1 %323, label %lookup_desc.i.i320, label %skip_dtor.i.i319

lookup_desc.i.i320:                               ; preds = %do_free.i.i316
  %idx.i.i321 = zext nneg i32 %tid.i.i318 to i64
  %slot.i.i322 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i321
  %desc.i.i323 = load ptr, ptr %slot.i.i322, align 8
  %324 = icmp eq ptr %desc.i.i323, null
  br i1 %324, label %skip_dtor.i.i319, label %read_dtor.i.i324

read_dtor.i.i324:                                 ; preds = %lookup_desc.i.i320
  %dtorp.i.i325 = getelementptr inbounds nuw i8, ptr %desc.i.i323, i64 16
  %dtor.i.i326 = load ptr, ptr %dtorp.i.i325, align 8
  %325 = icmp eq ptr %dtor.i.i326, null
  br i1 %325, label %skip_dtor.i.i319, label %call_dtor.i.i327

call_dtor.i.i327:                                 ; preds = %read_dtor.i.i324
  tail call void %dtor.i.i326(ptr nonnull %309) #32
  br label %skip_dtor.i.i319

skip_dtor.i.i319:                                 ; preds = %call_dtor.i.i327, %read_dtor.i.i324, %lookup_desc.i.i320, %do_free.i.i316
  tail call void @bucle_pool_free(ptr %hdr.i.i312)
  br label %326

326:                                              ; preds = %bucle_arc_refcount.exit.i, %do_release.i.i313, %skip_dtor.i.i319
  %.ph = phi ptr [ %316, %skip_dtor.i.i319 ], [ %316, %do_release.i.i313 ], [ %309, %bucle_arc_refcount.exit.i ]
  store ptr %.ph, ptr @__bucle.src.12.dynamicvalue, align 8
  %327 = load i64, ptr %.ph, align 8, !tbaa !24
  %328 = icmp slt i64 %327, 2
  br i1 %328, label %pascal_string_delete.exit.thread475, label %pascal_string_delete.exit

pascal_string_delete.exit:                        ; preds = %326
  %329 = add nsw i64 %327, -1
  %330 = tail call i64 @llvm.umin.i64(i64 %329, i64 4)
  %331 = sub nsw i64 %327, %330
  %332 = getelementptr inbounds nuw i8, ptr %.ph, i64 16
  %333 = load ptr, ptr %332, align 8, !tbaa !18
  %334 = getelementptr inbounds nuw i8, ptr %333, i64 1
  %335 = getelementptr inbounds nuw i8, ptr %334, i64 %330
  %336 = sub nsw i64 %329, %330
  tail call void @llvm.memmove.p0.p0.i64(ptr nonnull align 1 %334, ptr nonnull align 1 %335, i64 %336, i1 false)
  %337 = load ptr, ptr %332, align 8, !tbaa !18
  %338 = getelementptr inbounds i8, ptr %337, i64 %331
  store i8 0, ptr %338, align 1, !tbaa !23
  store i64 %331, ptr %.ph, align 8, !tbaa !24
  %.pr = load ptr, ptr @__bucle.src.12.dynamicvalue, align 8
  %339 = icmp eq ptr %.pr, null
  br i1 %339, label %write_cstr.exit329, label %pascal_string_delete.exit.thread475

pascal_string_delete.exit.thread475:              ; preds = %326, %pascal_string_delete.exit
  %340 = phi ptr [ %.pr, %pascal_string_delete.exit ], [ %.ph, %326 ]
  %341 = getelementptr inbounds nuw i8, ptr %340, i64 16
  %342 = load ptr, ptr %341, align 8, !tbaa !18
  br label %write_cstr.exit329

write_cstr.exit329:                               ; preds = %write_cstr.exit310, %pascal_string_delete.exit, %pascal_string_delete.exit.thread475
  %343 = phi ptr [ %342, %pascal_string_delete.exit.thread475 ], [ @kPascalEmptyStringData, %pascal_string_delete.exit ], [ @kPascalEmptyStringData, %write_cstr.exit310 ]
  %344 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.59, ptr noundef %343) #32
  %putchar.i330 = tail call i32 @putchar(i32 10)
  %345 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 2)
  %346 = getelementptr inbounds nuw i8, ptr %345, i64 16
  %347 = load ptr, ptr %346, align 8, !tbaa !18
  store i16 25185, ptr %347, align 1
  %348 = load ptr, ptr %346, align 8, !tbaa !18
  %349 = getelementptr inbounds nuw i8, ptr %348, i64 2
  store i8 0, ptr %349, align 1, !tbaa !23
  store i64 2, ptr %345, align 8, !tbaa !24
  %hdr.i331 = getelementptr i8, ptr %345, i64 -16
  %rc.i332 = load i64, ptr %hdr.i331, align 8
  %350 = add i64 %rc.i332, 1
  store i64 %350, ptr %hdr.i331, align 8
  %351 = load ptr, ptr @__bucle.src.9.selfvalue, align 8
  %352 = icmp eq ptr %351, null
  br i1 %352, label %bucle_arc_release.exit349, label %do_release.i333

do_release.i333:                                  ; preds = %write_cstr.exit329
  %hdr.i334 = getelementptr i8, ptr %351, i64 -16
  %rc.i335 = load i64, ptr %hdr.i334, align 4
  %rc1.i336 = add i64 %rc.i335, -1
  store i64 %rc1.i336, ptr %hdr.i334, align 4
  %353 = icmp eq i64 %rc1.i336, 0
  br i1 %353, label %do_free.i337, label %bucle_arc_release.exit349

do_free.i337:                                     ; preds = %do_release.i333
  %tidp.i338 = getelementptr i8, ptr %351, i64 -8
  %tid.i339 = load i32, ptr %tidp.i338, align 4
  %354 = add i32 %tid.i339, -1
  %355 = icmp ult i32 %354, 63
  br i1 %355, label %lookup_desc.i341, label %skip_dtor.i340

lookup_desc.i341:                                 ; preds = %do_free.i337
  %idx.i342 = zext nneg i32 %tid.i339 to i64
  %slot.i343 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i342
  %desc.i344 = load ptr, ptr %slot.i343, align 8
  %356 = icmp eq ptr %desc.i344, null
  br i1 %356, label %skip_dtor.i340, label %read_dtor.i345

read_dtor.i345:                                   ; preds = %lookup_desc.i341
  %dtorp.i346 = getelementptr inbounds nuw i8, ptr %desc.i344, i64 16
  %dtor.i347 = load ptr, ptr %dtorp.i346, align 8
  %357 = icmp eq ptr %dtor.i347, null
  br i1 %357, label %skip_dtor.i340, label %call_dtor.i348

call_dtor.i348:                                   ; preds = %read_dtor.i345
  tail call void %dtor.i347(ptr nonnull %351)
  br label %skip_dtor.i340

skip_dtor.i340:                                   ; preds = %call_dtor.i348, %read_dtor.i345, %lookup_desc.i341, %do_free.i337
  tail call void @bucle_pool_free(ptr %hdr.i334)
  br label %bucle_arc_release.exit349

bucle_arc_release.exit349:                        ; preds = %write_cstr.exit329, %do_release.i333, %skip_dtor.i340
  store ptr %345, ptr @__bucle.src.9.selfvalue, align 8
  %rc.i352 = load i64, ptr %hdr.i331, align 4
  %rc1.i353 = add i64 %rc.i352, -1
  store i64 %rc1.i353, ptr %hdr.i331, align 4
  %358 = icmp eq i64 %rc1.i353, 0
  br i1 %358, label %do_free.i354, label %bucle_arc_release.exit366

do_free.i354:                                     ; preds = %bucle_arc_release.exit349
  %tidp.i355 = getelementptr i8, ptr %345, i64 -8
  %tid.i356 = load i32, ptr %tidp.i355, align 4
  %359 = add i32 %tid.i356, -1
  %360 = icmp ult i32 %359, 63
  br i1 %360, label %lookup_desc.i358, label %skip_dtor.i357

lookup_desc.i358:                                 ; preds = %do_free.i354
  %idx.i359 = zext nneg i32 %tid.i356 to i64
  %slot.i360 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i359
  %desc.i361 = load ptr, ptr %slot.i360, align 8
  %361 = icmp eq ptr %desc.i361, null
  br i1 %361, label %skip_dtor.i357, label %read_dtor.i362

read_dtor.i362:                                   ; preds = %lookup_desc.i358
  %dtorp.i363 = getelementptr inbounds nuw i8, ptr %desc.i361, i64 16
  %dtor.i364 = load ptr, ptr %dtorp.i363, align 8
  %362 = icmp eq ptr %dtor.i364, null
  br i1 %362, label %skip_dtor.i357, label %call_dtor.i365

call_dtor.i365:                                   ; preds = %read_dtor.i362
  tail call void %dtor.i364(ptr nonnull %345)
  br label %skip_dtor.i357

skip_dtor.i357:                                   ; preds = %call_dtor.i365, %read_dtor.i362, %lookup_desc.i358, %do_free.i354
  tail call void @bucle_pool_free(ptr %hdr.i331)
  br label %bucle_arc_release.exit366

bucle_arc_release.exit366:                        ; preds = %bucle_arc_release.exit349, %skip_dtor.i357
  %363 = load ptr, ptr @__bucle.src.9.selfvalue, align 8
  %364 = tail call ptr @pascal_string_ensure(ptr %363)
  %hdr.i.i368 = getelementptr i8, ptr %364, i64 -16
  %365 = load i64, ptr %hdr.i.i368, align 4
  %366 = icmp eq i64 %365, 1
  br i1 %366, label %bucle_string_arc_unique.exit384, label %do_release.i.i369

do_release.i.i369:                                ; preds = %bucle_arc_release.exit366
  %367 = getelementptr inbounds nuw i8, ptr %364, i64 16
  %368 = load ptr, ptr %367, align 8, !tbaa !18
  %369 = load i64, ptr %364, align 8, !tbaa !24
  %370 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %369)
  %371 = getelementptr inbounds nuw i8, ptr %370, i64 16
  %372 = load ptr, ptr %371, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %372, ptr readonly align 1 %368, i64 %369, i1 false)
  %373 = load ptr, ptr %371, align 8, !tbaa !18
  %374 = getelementptr inbounds i8, ptr %373, i64 %369
  store i8 0, ptr %374, align 1, !tbaa !23
  store i64 %369, ptr %370, align 8, !tbaa !24
  %rc.i.i370 = load i64, ptr %hdr.i.i368, align 8
  %rc1.i.i371 = add i64 %rc.i.i370, -1
  store i64 %rc1.i.i371, ptr %hdr.i.i368, align 8
  %375 = icmp eq i64 %rc1.i.i371, 0
  br i1 %375, label %do_free.i.i372, label %bucle_string_arc_unique.exit384

do_free.i.i372:                                   ; preds = %do_release.i.i369
  %tidp.i.i373 = getelementptr i8, ptr %364, i64 -8
  %tid.i.i374 = load i32, ptr %tidp.i.i373, align 4
  %376 = add i32 %tid.i.i374, -1
  %377 = icmp ult i32 %376, 63
  br i1 %377, label %lookup_desc.i.i376, label %skip_dtor.i.i375

lookup_desc.i.i376:                               ; preds = %do_free.i.i372
  %idx.i.i377 = zext nneg i32 %tid.i.i374 to i64
  %slot.i.i378 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i377
  %desc.i.i379 = load ptr, ptr %slot.i.i378, align 8
  %378 = icmp eq ptr %desc.i.i379, null
  br i1 %378, label %skip_dtor.i.i375, label %read_dtor.i.i380

read_dtor.i.i380:                                 ; preds = %lookup_desc.i.i376
  %dtorp.i.i381 = getelementptr inbounds nuw i8, ptr %desc.i.i379, i64 16
  %dtor.i.i382 = load ptr, ptr %dtorp.i.i381, align 8
  %379 = icmp eq ptr %dtor.i.i382, null
  br i1 %379, label %skip_dtor.i.i375, label %call_dtor.i.i383

call_dtor.i.i383:                                 ; preds = %read_dtor.i.i380
  tail call void %dtor.i.i382(ptr nonnull %364) #32
  br label %skip_dtor.i.i375

skip_dtor.i.i375:                                 ; preds = %call_dtor.i.i383, %read_dtor.i.i380, %lookup_desc.i.i376, %do_free.i.i372
  tail call void @bucle_pool_free(ptr %hdr.i.i368)
  br label %bucle_string_arc_unique.exit384

bucle_string_arc_unique.exit384:                  ; preds = %bucle_arc_release.exit366, %do_release.i.i369, %skip_dtor.i.i375
  %380 = phi ptr [ %370, %skip_dtor.i.i375 ], [ %364, %bucle_arc_release.exit366 ], [ %370, %do_release.i.i369 ]
  store ptr %380, ptr @__bucle.src.9.selfvalue, align 8
  tail call void @pascal_string_insert(ptr %363, ptr nonnull %380, i64 2)
  %381 = load ptr, ptr @__bucle.src.9.selfvalue, align 8
  %382 = icmp eq ptr %381, null
  br i1 %382, label %write_cstr.exit385, label %383

383:                                              ; preds = %bucle_string_arc_unique.exit384
  %384 = getelementptr inbounds nuw i8, ptr %381, i64 16
  %385 = load ptr, ptr %384, align 8, !tbaa !18
  br label %write_cstr.exit385

write_cstr.exit385:                               ; preds = %bucle_string_arc_unique.exit384, %383
  %386 = phi ptr [ %385, %383 ], [ @kPascalEmptyStringData, %bucle_string_arc_unique.exit384 ]
  %387 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.59, ptr noundef %386) #32
  %putchar.i386 = tail call i32 @putchar(i32 10)
  %388 = load ptr, ptr @__bucle.src.8.arcvalue, align 8
  %389 = icmp eq ptr %388, null
  br i1 %389, label %bucle_arc_release.exit403, label %do_release.i387

do_release.i387:                                  ; preds = %write_cstr.exit385
  %hdr.i388 = getelementptr i8, ptr %388, i64 -16
  %rc.i389 = load i64, ptr %hdr.i388, align 4
  %rc1.i390 = add i64 %rc.i389, -1
  store i64 %rc1.i390, ptr %hdr.i388, align 4
  %390 = icmp eq i64 %rc1.i390, 0
  br i1 %390, label %do_free.i391, label %bucle_arc_release.exit403

do_free.i391:                                     ; preds = %do_release.i387
  %tidp.i392 = getelementptr i8, ptr %388, i64 -8
  %tid.i393 = load i32, ptr %tidp.i392, align 4
  %391 = add i32 %tid.i393, -1
  %392 = icmp ult i32 %391, 63
  br i1 %392, label %lookup_desc.i395, label %skip_dtor.i394

lookup_desc.i395:                                 ; preds = %do_free.i391
  %idx.i396 = zext nneg i32 %tid.i393 to i64
  %slot.i397 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i396
  %desc.i398 = load ptr, ptr %slot.i397, align 8
  %393 = icmp eq ptr %desc.i398, null
  br i1 %393, label %skip_dtor.i394, label %read_dtor.i399

read_dtor.i399:                                   ; preds = %lookup_desc.i395
  %dtorp.i400 = getelementptr inbounds nuw i8, ptr %desc.i398, i64 16
  %dtor.i401 = load ptr, ptr %dtorp.i400, align 8
  %394 = icmp eq ptr %dtor.i401, null
  br i1 %394, label %skip_dtor.i394, label %call_dtor.i402

call_dtor.i402:                                   ; preds = %read_dtor.i399
  tail call void %dtor.i401(ptr nonnull %388)
  br label %skip_dtor.i394

skip_dtor.i394:                                   ; preds = %call_dtor.i402, %read_dtor.i399, %lookup_desc.i395, %do_free.i391
  tail call void @bucle_pool_free(ptr %hdr.i388)
  br label %bucle_arc_release.exit403

bucle_arc_release.exit403:                        ; preds = %write_cstr.exit385, %do_release.i387, %skip_dtor.i394
  %395 = load ptr, ptr @__bucle.src.6.joined, align 8
  %396 = icmp eq ptr %395, null
  br i1 %396, label %bucle_arc_release.exit420, label %do_release.i404

do_release.i404:                                  ; preds = %bucle_arc_release.exit403
  %hdr.i405 = getelementptr i8, ptr %395, i64 -16
  %rc.i406 = load i64, ptr %hdr.i405, align 4
  %rc1.i407 = add i64 %rc.i406, -1
  store i64 %rc1.i407, ptr %hdr.i405, align 4
  %397 = icmp eq i64 %rc1.i407, 0
  br i1 %397, label %do_free.i408, label %bucle_arc_release.exit420

do_free.i408:                                     ; preds = %do_release.i404
  %tidp.i409 = getelementptr i8, ptr %395, i64 -8
  %tid.i410 = load i32, ptr %tidp.i409, align 4
  %398 = add i32 %tid.i410, -1
  %399 = icmp ult i32 %398, 63
  br i1 %399, label %lookup_desc.i412, label %skip_dtor.i411

lookup_desc.i412:                                 ; preds = %do_free.i408
  %idx.i413 = zext nneg i32 %tid.i410 to i64
  %slot.i414 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i413
  %desc.i415 = load ptr, ptr %slot.i414, align 8
  %400 = icmp eq ptr %desc.i415, null
  br i1 %400, label %skip_dtor.i411, label %read_dtor.i416

read_dtor.i416:                                   ; preds = %lookup_desc.i412
  %dtorp.i417 = getelementptr inbounds nuw i8, ptr %desc.i415, i64 16
  %dtor.i418 = load ptr, ptr %dtorp.i417, align 8
  %401 = icmp eq ptr %dtor.i418, null
  br i1 %401, label %skip_dtor.i411, label %call_dtor.i419

call_dtor.i419:                                   ; preds = %read_dtor.i416
  tail call void %dtor.i418(ptr nonnull %395)
  br label %skip_dtor.i411

skip_dtor.i411:                                   ; preds = %call_dtor.i419, %read_dtor.i416, %lookup_desc.i412, %do_free.i408
  tail call void @bucle_pool_free(ptr %hdr.i405)
  br label %bucle_arc_release.exit420

bucle_arc_release.exit420:                        ; preds = %bucle_arc_release.exit403, %do_release.i404, %skip_dtor.i411
  %402 = load ptr, ptr @__bucle.src.7.clipped, align 8
  %403 = icmp eq ptr %402, null
  br i1 %403, label %bucle_arc_release.exit437, label %do_release.i421

do_release.i421:                                  ; preds = %bucle_arc_release.exit420
  %hdr.i422 = getelementptr i8, ptr %402, i64 -16
  %rc.i423 = load i64, ptr %hdr.i422, align 4
  %rc1.i424 = add i64 %rc.i423, -1
  store i64 %rc1.i424, ptr %hdr.i422, align 4
  %404 = icmp eq i64 %rc1.i424, 0
  br i1 %404, label %do_free.i425, label %bucle_arc_release.exit437

do_free.i425:                                     ; preds = %do_release.i421
  %tidp.i426 = getelementptr i8, ptr %402, i64 -8
  %tid.i427 = load i32, ptr %tidp.i426, align 4
  %405 = add i32 %tid.i427, -1
  %406 = icmp ult i32 %405, 63
  br i1 %406, label %lookup_desc.i429, label %skip_dtor.i428

lookup_desc.i429:                                 ; preds = %do_free.i425
  %idx.i430 = zext nneg i32 %tid.i427 to i64
  %slot.i431 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i430
  %desc.i432 = load ptr, ptr %slot.i431, align 8
  %407 = icmp eq ptr %desc.i432, null
  br i1 %407, label %skip_dtor.i428, label %read_dtor.i433

read_dtor.i433:                                   ; preds = %lookup_desc.i429
  %dtorp.i434 = getelementptr inbounds nuw i8, ptr %desc.i432, i64 16
  %dtor.i435 = load ptr, ptr %dtorp.i434, align 8
  %408 = icmp eq ptr %dtor.i435, null
  br i1 %408, label %skip_dtor.i428, label %call_dtor.i436

call_dtor.i436:                                   ; preds = %read_dtor.i433
  tail call void %dtor.i435(ptr nonnull %402)
  br label %skip_dtor.i428

skip_dtor.i428:                                   ; preds = %call_dtor.i436, %read_dtor.i433, %lookup_desc.i429, %do_free.i425
  tail call void @bucle_pool_free(ptr %hdr.i422)
  br label %bucle_arc_release.exit437

bucle_arc_release.exit437:                        ; preds = %bucle_arc_release.exit420, %do_release.i421, %skip_dtor.i428
  %409 = load ptr, ptr @__bucle.src.12.dynamicvalue, align 8
  %410 = icmp eq ptr %409, null
  br i1 %410, label %bucle_arc_release.exit454, label %do_release.i438

do_release.i438:                                  ; preds = %bucle_arc_release.exit437
  %hdr.i439 = getelementptr i8, ptr %409, i64 -16
  %rc.i440 = load i64, ptr %hdr.i439, align 4
  %rc1.i441 = add i64 %rc.i440, -1
  store i64 %rc1.i441, ptr %hdr.i439, align 4
  %411 = icmp eq i64 %rc1.i441, 0
  br i1 %411, label %do_free.i442, label %bucle_arc_release.exit454

do_free.i442:                                     ; preds = %do_release.i438
  %tidp.i443 = getelementptr i8, ptr %409, i64 -8
  %tid.i444 = load i32, ptr %tidp.i443, align 4
  %412 = add i32 %tid.i444, -1
  %413 = icmp ult i32 %412, 63
  br i1 %413, label %lookup_desc.i446, label %skip_dtor.i445

lookup_desc.i446:                                 ; preds = %do_free.i442
  %idx.i447 = zext nneg i32 %tid.i444 to i64
  %slot.i448 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i447
  %desc.i449 = load ptr, ptr %slot.i448, align 8
  %414 = icmp eq ptr %desc.i449, null
  br i1 %414, label %skip_dtor.i445, label %read_dtor.i450

read_dtor.i450:                                   ; preds = %lookup_desc.i446
  %dtorp.i451 = getelementptr inbounds nuw i8, ptr %desc.i449, i64 16
  %dtor.i452 = load ptr, ptr %dtorp.i451, align 8
  %415 = icmp eq ptr %dtor.i452, null
  br i1 %415, label %skip_dtor.i445, label %call_dtor.i453

call_dtor.i453:                                   ; preds = %read_dtor.i450
  tail call void %dtor.i452(ptr nonnull %409)
  br label %skip_dtor.i445

skip_dtor.i445:                                   ; preds = %call_dtor.i453, %read_dtor.i450, %lookup_desc.i446, %do_free.i442
  tail call void @bucle_pool_free(ptr %hdr.i439)
  br label %bucle_arc_release.exit454

bucle_arc_release.exit454:                        ; preds = %bucle_arc_release.exit437, %do_release.i438, %skip_dtor.i445
  %416 = load ptr, ptr @__bucle.src.9.selfvalue, align 8
  %417 = icmp eq ptr %416, null
  br i1 %417, label %bucle_arc_release.exit471, label %do_release.i455

do_release.i455:                                  ; preds = %bucle_arc_release.exit454
  %hdr.i456 = getelementptr i8, ptr %416, i64 -16
  %rc.i457 = load i64, ptr %hdr.i456, align 4
  %rc1.i458 = add i64 %rc.i457, -1
  store i64 %rc1.i458, ptr %hdr.i456, align 4
  %418 = icmp eq i64 %rc1.i458, 0
  br i1 %418, label %do_free.i459, label %bucle_arc_release.exit471

do_free.i459:                                     ; preds = %do_release.i455
  %tidp.i460 = getelementptr i8, ptr %416, i64 -8
  %tid.i461 = load i32, ptr %tidp.i460, align 4
  %419 = add i32 %tid.i461, -1
  %420 = icmp ult i32 %419, 63
  br i1 %420, label %lookup_desc.i463, label %skip_dtor.i462

lookup_desc.i463:                                 ; preds = %do_free.i459
  %idx.i464 = zext nneg i32 %tid.i461 to i64
  %slot.i465 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i464
  %desc.i466 = load ptr, ptr %slot.i465, align 8
  %421 = icmp eq ptr %desc.i466, null
  br i1 %421, label %skip_dtor.i462, label %read_dtor.i467

read_dtor.i467:                                   ; preds = %lookup_desc.i463
  %dtorp.i468 = getelementptr inbounds nuw i8, ptr %desc.i466, i64 16
  %dtor.i469 = load ptr, ptr %dtorp.i468, align 8
  %422 = icmp eq ptr %dtor.i469, null
  br i1 %422, label %skip_dtor.i462, label %call_dtor.i470

call_dtor.i470:                                   ; preds = %read_dtor.i467
  tail call void %dtor.i469(ptr nonnull %416)
  br label %skip_dtor.i462

skip_dtor.i462:                                   ; preds = %call_dtor.i470, %read_dtor.i467, %lookup_desc.i463, %do_free.i459
  tail call void @bucle_pool_free(ptr %hdr.i456)
  br label %bucle_arc_release.exit471

bucle_arc_release.exit471:                        ; preds = %bucle_arc_release.exit454, %do_release.i455, %skip_dtor.i462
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

; Function Attrs: nofree nounwind uwtable
define void @write_bool(i1 %0) local_unnamed_addr #1 {
entry:
  %1 = select i1 %0, ptr @.str.true, ptr @.str.false
  %2 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.str.4.59, ptr nonnull %1)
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
define internal void @pascal_string_arc_destructor(ptr noundef readonly captures(address) %0) #3 {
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

; Function Attrs: mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local void @free(ptr allocptr noundef captures(none)) local_unnamed_addr #4

; Function Attrs: nofree nounwind uwtable
define dso_local void @pascal_strings_init() local_unnamed_addr #5 {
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
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str, i64 noundef %0) #32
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #32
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
  %5 = load ptr, ptr %4, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %5, ptr align 1 %0, i64 %1, i1 false)
  %6 = load ptr, ptr %4, align 8, !tbaa !18
  %7 = getelementptr inbounds i8, ptr %6, i64 %1
  store i8 0, ptr %7, align 1, !tbaa !23
  store i64 %1, ptr %3, align 8, !tbaa !24
  ret ptr %3
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #8

; Function Attrs: nofree nounwind uwtable
define dso_local nonnull ptr @pascal_string_ensure(ptr noundef readnone captures(address_is_null, ret: address, provenance) %0) local_unnamed_addr #5 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %3, label %24

3:                                                ; preds = %1
  %4 = load i32, ptr @kPascalStringTypeId, align 4, !tbaa !9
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
  store i32 %count.i3.pre, ptr @kPascalStringTypeId, align 4, !tbaa !9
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #32
  unreachable

20:                                               ; preds = %bucle_arc_alloc_sized.exit
  store i64 0, ptr %payload.i, align 8, !tbaa !24
  %21 = getelementptr i8, ptr %hdr.i, i64 24
  store i64 7, ptr %21, align 8, !tbaa !25
  %22 = getelementptr i8, ptr %hdr.i, i64 40
  %23 = getelementptr i8, ptr %hdr.i, i64 32
  store ptr %22, ptr %23, align 8, !tbaa !18
  store i8 0, ptr %22, align 8, !tbaa !23
  br label %24

24:                                               ; preds = %1, %20
  %25 = phi ptr [ %payload.i, %20 ], [ %0, %1 ]
  ret ptr %25
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare dso_local i32 @memcmp(ptr noundef captures(none), ptr noundef captures(none), i64 noundef) local_unnamed_addr #9

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare dso_local ptr @strstr(ptr noundef, ptr noundef captures(none)) local_unnamed_addr #9

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local ptr @bucle_string_arc_data(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #10 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %6, label %3

3:                                                ; preds = %1
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %5 = load ptr, ptr %4, align 8, !tbaa !18
  br label %6

6:                                                ; preds = %1, %3
  %7 = phi ptr [ %5, %3 ], [ @kPascalEmptyStringData, %1 ]
  ret ptr %7
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @bucle_string_arc_length(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #10 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %5, label %3

3:                                                ; preds = %1
  %4 = load i64, ptr %0, align 8, !tbaa !24
  br label %5

5:                                                ; preds = %1, %3
  %6 = phi i64 [ %4, %3 ], [ 0, %1 ]
  ret i64 %6
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef ptr @bucle_string_arc_length_address(ptr noundef readnone returned captures(ret: address, provenance) %0) local_unnamed_addr #11 {
  ret ptr %0
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @bucle_string_arc_capacity(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #10 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %6, label %3

3:                                                ; preds = %1
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %5 = load i64, ptr %4, align 8, !tbaa !25
  br label %6

6:                                                ; preds = %1, %3
  %7 = phi i64 [ %5, %3 ], [ 0, %1 ]
  ret i64 %7
}

; Function Attrs: nofree nounwind uwtable
define dso_local noundef nonnull ptr @bucle_string_arc_from_bytes(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #7 {
  %3 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %1)
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 16
  %5 = load ptr, ptr %4, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %5, ptr readonly align 1 %0, i64 %1, i1 false)
  %6 = load ptr, ptr %4, align 8, !tbaa !18
  %7 = getelementptr inbounds i8, ptr %6, i64 %1
  store i8 0, ptr %7, align 1, !tbaa !23
  store i64 %1, ptr %3, align 8, !tbaa !24
  ret ptr %3
}

; Function Attrs: nounwind uwtable
define dso_local void @bucle_string_arc_reserve(ptr noundef captures(address) %0, i64 noundef %1) local_unnamed_addr #12 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load i64, ptr %3, align 8, !tbaa !25
  %5 = icmp ugt i64 %1, %4
  br i1 %5, label %6, label %31

6:                                                ; preds = %2
  %7 = icmp ugt i64 %1, 9223372036854775791
  br i1 %7, label %8, label %9

8:                                                ; preds = %6
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str, i64 noundef %1) #32
  unreachable

9:                                                ; preds = %6
  %10 = and i64 %1, 9223372036854775792
  %11 = add nuw nsw i64 %10, 16
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %13 = load ptr, ptr %12, align 8, !tbaa !18
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %15 = icmp eq ptr %13, %14
  br i1 %15, label %16, label %24

16:                                               ; preds = %9
  %17 = tail call ptr @bucle_pool_malloc(i64 noundef range(i64 0, -15) %11) #33
  %18 = icmp eq ptr %17, null
  br i1 %18, label %19, label %20

19:                                               ; preds = %16
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #32
  unreachable

20:                                               ; preds = %16
  %21 = load ptr, ptr %12, align 8, !tbaa !18
  %22 = load i64, ptr %0, align 8, !tbaa !24
  %23 = add i64 %22, 1
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %17, ptr align 1 %21, i64 %23, i1 false)
  br label %28

24:                                               ; preds = %9
  %25 = tail call ptr @bucle_pool_realloc(ptr noundef %13, i64 noundef range(i64 0, -15) %11) #34
  %26 = icmp eq ptr %25, null
  br i1 %26, label %27, label %28

27:                                               ; preds = %24
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #32
  unreachable

28:                                               ; preds = %24, %20
  %29 = phi ptr [ %17, %20 ], [ %25, %24 ]
  store ptr %29, ptr %12, align 8, !tbaa !18
  %30 = or i64 %1, 15
  store i64 %30, ptr %3, align 8, !tbaa !25
  br label %31

31:                                               ; preds = %2, %28
  ret void
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umax.i64(i64, i64) #13

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #14

; Function Attrs: mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @realloc(ptr allocptr noundef captures(none), i64 noundef) local_unnamed_addr #15

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smax.i64(i64, i64) #13

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smin.i64(i64, i64) #13

; Function Attrs: nounwind uwtable
define dso_local void @pascal_string_insert(ptr noundef readonly captures(address_is_null) %0, ptr noundef captures(address) %1, i64 noundef %2) local_unnamed_addr #12 {
  %4 = icmp eq ptr %1, null
  %5 = icmp eq ptr %0, null
  %6 = or i1 %5, %4
  br i1 %6, label %67, label %7

7:                                                ; preds = %3
  %8 = load i64, ptr %0, align 8, !tbaa !24
  %9 = icmp eq i64 %8, 0
  br i1 %9, label %67, label %10

10:                                               ; preds = %7
  %11 = load i64, ptr %1, align 8, !tbaa !24
  %12 = add i64 %11, %8
  %13 = add i64 %2, -1
  %14 = tail call i64 @llvm.smax.i64(i64 %13, i64 0)
  %15 = tail call i64 @llvm.smin.i64(i64 %14, i64 %11)
  %16 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %17 = load i64, ptr %16, align 8, !tbaa !25
  %18 = icmp slt i64 %12, %17
  br i1 %18, label %19, label %22

19:                                               ; preds = %10
  %20 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %21 = load ptr, ptr %20, align 8, !tbaa !18
  br label %55

22:                                               ; preds = %10
  %23 = add i64 %12, 16
  %24 = icmp ugt i64 %23, 9223372036854775791
  br i1 %24, label %25, label %26

25:                                               ; preds = %22
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.1, i64 noundef %23) #32
  unreachable

26:                                               ; preds = %22
  %27 = and i64 %12, -16
  %28 = add i64 %27, 32
  %29 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %30 = load ptr, ptr %29, align 8, !tbaa !18
  %31 = getelementptr inbounds nuw i8, ptr %1, i64 24
  %32 = icmp eq ptr %30, %31
  %33 = icmp slt i64 %28, 0
  br i1 %32, label %34, label %45

34:                                               ; preds = %26
  br i1 %33, label %35, label %36

35:                                               ; preds = %34
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.1, i64 noundef range(i64 0, -15) %28) #32
  unreachable

36:                                               ; preds = %34
  %37 = tail call i64 @llvm.umax.i64(i64 range(i64 0, -15) %28, i64 1)
  %38 = tail call ptr @bucle_pool_malloc(i64 noundef range(i64 0, -15) %37) #33
  %39 = icmp eq ptr %38, null
  br i1 %39, label %40, label %41

40:                                               ; preds = %36
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.1) #32
  unreachable

41:                                               ; preds = %36
  %42 = load ptr, ptr %29, align 8, !tbaa !18
  %43 = load i64, ptr %1, align 8, !tbaa !24
  %44 = add i64 %43, 1
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %38, ptr align 1 %42, i64 %44, i1 false)
  br label %52

45:                                               ; preds = %26
  br i1 %33, label %46, label %47

46:                                               ; preds = %45
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.1, i64 noundef range(i64 0, -15) %28) #32
  unreachable

47:                                               ; preds = %45
  %48 = tail call range(i64 0, -15) i64 @llvm.umax.i64(i64 range(i64 0, -15) %28, i64 1)
  %49 = tail call ptr @bucle_pool_realloc(ptr noundef %30, i64 noundef range(i64 0, -15) %48) #34
  %50 = icmp eq ptr %49, null
  br i1 %50, label %51, label %52

51:                                               ; preds = %47
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.1) #32
  unreachable

52:                                               ; preds = %47, %41
  %53 = phi ptr [ %38, %41 ], [ %49, %47 ]
  store ptr %53, ptr %29, align 8, !tbaa !18
  %54 = add nsw i64 %27, 31
  store i64 %54, ptr %16, align 8, !tbaa !25
  br label %55

55:                                               ; preds = %19, %52
  %56 = phi ptr [ %21, %19 ], [ %53, %52 ]
  %57 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %58 = getelementptr inbounds i8, ptr %56, i64 %15
  %59 = getelementptr inbounds i8, ptr %58, i64 %8
  %60 = sub i64 %11, %15
  tail call void @llvm.memmove.p0.p0.i64(ptr nonnull align 1 %59, ptr align 1 %58, i64 %60, i1 false)
  %61 = load ptr, ptr %57, align 8, !tbaa !18
  %62 = getelementptr inbounds i8, ptr %61, i64 %15
  %63 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %64 = load ptr, ptr %63, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %62, ptr align 1 %64, i64 %8, i1 false)
  %65 = load ptr, ptr %57, align 8, !tbaa !18
  %66 = getelementptr inbounds i8, ptr %65, i64 %12
  store i8 0, ptr %66, align 1, !tbaa !23
  store i64 %12, ptr %1, align 8, !tbaa !24
  br label %67

67:                                               ; preds = %55, %7, %3
  ret void
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memmove.p0.p0.i64(ptr writeonly captures(none), ptr readonly captures(none), i64, i1 immarg) #8

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @pascal_string_delete(ptr noundef captures(address_is_null) %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #16 {
  %4 = icmp eq ptr %0, null
  br i1 %4, label %22, label %5

5:                                                ; preds = %3
  %6 = load i64, ptr %0, align 8, !tbaa !24
  %7 = add i64 %1, -1
  %8 = icmp sge i64 %7, %6
  %9 = icmp slt i64 %2, 1
  %10 = or i1 %9, %8
  br i1 %10, label %22, label %11

11:                                               ; preds = %5
  %12 = sub i64 %6, %7
  %13 = tail call i64 @llvm.smin.i64(i64 %2, i64 %12)
  %14 = sub i64 %6, %13
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %16 = load ptr, ptr %15, align 8, !tbaa !18
  %17 = getelementptr inbounds i8, ptr %16, i64 %7
  %18 = getelementptr inbounds i8, ptr %17, i64 %13
  %19 = sub i64 %12, %13
  tail call void @llvm.memmove.p0.p0.i64(ptr align 1 %17, ptr align 1 %18, i64 %19, i1 false)
  %20 = load ptr, ptr %15, align 8, !tbaa !18
  %21 = getelementptr inbounds i8, ptr %20, i64 %14
  store i8 0, ptr %21, align 1, !tbaa !23
  store i64 %14, ptr %0, align 8, !tbaa !24
  br label %22

22:                                               ; preds = %11, %5, %3
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @write_cstr(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #7 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %6, label %3

3:                                                ; preds = %1
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %5 = load ptr, ptr %4, align 8, !tbaa !18
  br label %6

6:                                                ; preds = %1, %3
  %7 = phi ptr [ %5, %3 ], [ @kPascalEmptyStringData, %1 ]
  %8 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.59, ptr noundef %7) #32
  ret void
}

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #17

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local nonnull ptr @bucle_fixed_string_data(ptr noundef readnone captures(ret: address, provenance) %0) local_unnamed_addr #11 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 4
  ret ptr %2
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i64 0, 4294967296) i64 @bucle_fixed_string_length(ptr noundef readonly captures(none) %0) local_unnamed_addr #10 {
  %2 = load i32, ptr %0, align 4, !tbaa !9
  %3 = zext i32 %2 to i64
  ret i64 %3
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef ptr @bucle_fixed_string_length_address(ptr noundef readnone returned captures(ret: address, provenance) %0) local_unnamed_addr #11 {
  ret ptr %0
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
  store i32 %10, ptr %0, align 4, !tbaa !9
  ret void
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define internal fastcc void @bucle_fixed_string_capacity_error(i64 noundef %0, i64 noundef %1) unnamed_addr #18 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.59, ptr noundef nonnull @.str.3) #32
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %0) #32
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.59, ptr noundef nonnull @.str.4) #32
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %1) #32
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #35
  unreachable
}

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #19

; Function Attrs: nofree nounwind uwtable
define dso_local noundef nonnull ptr @bucle_fixed_string_to_arc(ptr noundef readonly captures(none) %0) local_unnamed_addr #7 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 4
  %3 = load i32, ptr %0, align 4, !tbaa !9
  %4 = zext i32 %3 to i64
  %5 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %4)
  %6 = getelementptr inbounds nuw i8, ptr %5, i64 16
  %7 = load ptr, ptr %6, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %7, ptr nonnull readonly align 1 %2, i64 %4, i1 false)
  %8 = load ptr, ptr %6, align 8, !tbaa !18
  %9 = getelementptr inbounds nuw i8, ptr %8, i64 %4
  store i8 0, ptr %9, align 1, !tbaa !23
  store i64 %4, ptr %5, align 8, !tbaa !24
  ret ptr %5
}

; Function Attrs: nounwind uwtable
define dso_local noundef nonnull ptr @bucle_string_view_concat(ptr noundef readonly captures(none) %0, i64 noundef %1, ptr noundef readonly captures(none) %2, i64 noundef %3) local_unnamed_addr #12 {
  %5 = add i64 %3, %1
  %6 = add i64 %5, 1
  %7 = icmp slt i64 %6, 0
  br i1 %7, label %8, label %9

8:                                                ; preds = %4
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.17, i64 noundef %6) #32
  unreachable

9:                                                ; preds = %4
  %10 = tail call i64 @llvm.umax.i64(i64 %6, i64 1)
  %11 = tail call ptr @bucle_pool_malloc(i64 noundef %10) #33
  %12 = icmp eq ptr %11, null
  br i1 %12, label %13, label %14

13:                                               ; preds = %9
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.17) #32
  unreachable

14:                                               ; preds = %9
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %11, ptr align 1 %0, i64 %1, i1 false)
  %15 = getelementptr inbounds i8, ptr %11, i64 %1
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %15, ptr align 1 %2, i64 %3, i1 false)
  %16 = getelementptr inbounds i8, ptr %11, i64 %5
  store i8 0, ptr %16, align 1, !tbaa !23
  %17 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %5)
  %18 = getelementptr inbounds nuw i8, ptr %17, i64 16
  %19 = load ptr, ptr %18, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %19, ptr nonnull readonly align 1 %11, i64 %5, i1 false)
  %20 = load ptr, ptr %18, align 8, !tbaa !18
  %21 = getelementptr inbounds i8, ptr %20, i64 %5
  store i8 0, ptr %21, align 1, !tbaa !23
  store i64 %5, ptr %17, align 8, !tbaa !24
  tail call void @bucle_pool_free(ptr noundef nonnull %11)
  ret ptr %17
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @bucle_arc_refcount(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #20 {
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
define dso_local noundef ptr @bucle_string_arc_unique(ptr noundef %0) local_unnamed_addr #21 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %bucle_arc_release.exit, label %bucle_arc_refcount.exit

bucle_arc_refcount.exit:                          ; preds = %1
  %hdr.i = getelementptr i8, ptr %0, i64 -16
  %3 = load i64, ptr %hdr.i, align 4
  %4 = icmp eq i64 %3, 1
  br i1 %4, label %bucle_arc_release.exit, label %do_release.i

do_release.i:                                     ; preds = %bucle_arc_refcount.exit
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %6 = load ptr, ptr %5, align 8, !tbaa !18
  %7 = load i64, ptr %0, align 8, !tbaa !24
  %8 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %7)
  %9 = getelementptr inbounds nuw i8, ptr %8, i64 16
  %10 = load ptr, ptr %9, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %10, ptr readonly align 1 %6, i64 %7, i1 false)
  %11 = load ptr, ptr %9, align 8, !tbaa !18
  %12 = getelementptr inbounds i8, ptr %11, i64 %7
  store i8 0, ptr %12, align 1, !tbaa !23
  store i64 %7, ptr %8, align 8, !tbaa !24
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
  tail call void %dtor.i(ptr nonnull %0) #32
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @bucle_pool_free(ptr %hdr.i)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %skip_dtor.i, %do_release.i, %1, %bucle_arc_refcount.exit
  %18 = phi ptr [ null, %1 ], [ %0, %bucle_arc_refcount.exit ], [ %8, %do_release.i ], [ %8, %skip_dtor.i ]
  ret ptr %18
}

; Function Attrs: nofree nounwind uwtable
define dso_local noundef nonnull ptr @bucle_string_view_copy(ptr noundef readonly captures(none) %0, i64 noundef %1, i64 noundef %2, i64 noundef %3) local_unnamed_addr #7 {
  %5 = tail call i64 @llvm.smax.i64(i64 %2, i64 1)
  %6 = add nsw i64 %5, -1
  %7 = tail call i64 @llvm.umin.i64(i64 %6, i64 %1)
  %8 = sub i64 %1, %7
  %9 = tail call i64 @llvm.smax.i64(i64 %3, i64 0)
  %10 = tail call i64 @llvm.umin.i64(i64 %9, i64 %8)
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 %7
  %12 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %10)
  %13 = getelementptr inbounds nuw i8, ptr %12, i64 16
  %14 = load ptr, ptr %13, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %14, ptr readonly align 1 %11, i64 %10, i1 false)
  %15 = load ptr, ptr %13, align 8, !tbaa !18
  %16 = getelementptr inbounds nuw i8, ptr %15, i64 %10
  store i8 0, ptr %16, align 1, !tbaa !23
  store i64 %10, ptr %12, align 8, !tbaa !24
  ret ptr %12
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umin.i64(i64, i64) #13

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i64 0, 2) i64 @bucle_string_view_equal(ptr noundef readonly captures(none) %0, i64 noundef %1, ptr noundef readonly captures(none) %2, i64 noundef %3) local_unnamed_addr #22 {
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
define dso_local i64 @bucle_string_view_pos(ptr noundef readonly captures(none) %0, i64 noundef %1, ptr noundef %2, i64 noundef %3) local_unnamed_addr #22 {
  %5 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %2, ptr noundef nonnull dereferenceable(1) %0) #32
  %6 = icmp eq ptr %5, null
  %7 = ptrtoint ptr %5 to i64
  %8 = ptrtoint ptr %2 to i64
  %reass.sub = sub i64 %7, %8
  %9 = add i64 %reass.sub, 1
  %10 = select i1 %6, i64 0, i64 %9
  ret i64 %10
}

; Function Attrs: nounwind uwtable
define dso_local void @bucle_fixed_string_insert(ptr noundef captures(none) %0, ptr noundef captures(none) %1, i64 noundef %2, ptr noundef readonly captures(none) %3, i64 noundef %4, i64 noundef %5) local_unnamed_addr #12 {
  %7 = load i32, ptr %1, align 4, !tbaa !9
  %8 = zext i32 %7 to i64
  %9 = add i64 %4, %8
  %10 = icmp sgt i64 %9, %2
  br i1 %10, label %11, label %12

11:                                               ; preds = %6
  tail call fastcc void @bucle_fixed_string_capacity_error(i64 noundef %9, i64 noundef %2)
  unreachable

12:                                               ; preds = %6
  %13 = icmp slt i64 %4, 0
  br i1 %13, label %14, label %15

14:                                               ; preds = %12
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.19, i64 noundef %4) #32
  unreachable

15:                                               ; preds = %12
  %16 = tail call i64 @llvm.umax.i64(i64 %4, i64 1)
  %17 = tail call ptr @bucle_pool_malloc(i64 noundef %16) #33
  %18 = icmp eq ptr %17, null
  br i1 %18, label %19, label %20

19:                                               ; preds = %15
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.19) #32
  unreachable

20:                                               ; preds = %15
  %21 = tail call i64 @llvm.smax.i64(i64 %5, i64 1)
  %22 = add nuw nsw i64 %8, 1
  %23 = tail call i64 @llvm.umin.i64(i64 %21, i64 %22)
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %17, ptr align 1 %3, i64 %4, i1 false)
  %24 = getelementptr i8, ptr %0, i64 %23
  %25 = getelementptr i8, ptr %24, i64 -1
  %26 = getelementptr inbounds nuw i8, ptr %25, i64 %4
  %27 = add nuw nsw i64 %8, 2
  %28 = sub nsw i64 %27, %23
  tail call void @llvm.memmove.p0.p0.i64(ptr align 1 %26, ptr align 1 %25, i64 %28, i1 false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %25, ptr nonnull align 1 %17, i64 %4, i1 false)
  tail call void @bucle_pool_free(ptr noundef nonnull %17)
  %29 = trunc i64 %9 to i32
  store i32 %29, ptr %1, align 4, !tbaa !9
  ret void
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @bucle_fixed_string_delete(ptr noundef captures(none) %0, ptr noundef captures(none) %1, i64 noundef %2, i64 noundef %3, i64 noundef %4) local_unnamed_addr #23 {
  %6 = load i32, ptr %1, align 4, !tbaa !9
  %7 = zext i32 %6 to i64
  %8 = icmp slt i64 %3, 1
  %9 = icmp samesign ugt i64 %3, %7
  %10 = select i1 %8, i1 true, i1 %9
  %11 = icmp slt i64 %4, 1
  %12 = or i1 %11, %10
  br i1 %12, label %24, label %13

13:                                               ; preds = %5
  %14 = add nsw i64 %3, -1
  %15 = sub nsw i64 %7, %14
  %16 = tail call i64 @llvm.umin.i64(i64 %4, i64 %15)
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 %14
  %18 = getelementptr inbounds nuw i8, ptr %17, i64 %16
  %19 = add nuw nsw i64 %7, 2
  %20 = add nuw i64 %3, %16
  %21 = sub i64 %19, %20
  tail call void @llvm.memmove.p0.p0.i64(ptr align 1 %17, ptr align 1 %18, i64 %21, i1 false)
  %22 = trunc i64 %16 to i32
  %23 = sub i32 %6, %22
  store i32 %23, ptr %1, align 4, !tbaa !9
  br label %24

24:                                               ; preds = %5, %13
  ret void
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #18 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.59, ptr noundef nonnull @.str.44) #32
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.59, ptr noundef %0) #32
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.68)
  tail call void @exit(i32 noundef 1) #35
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #18 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.59, ptr noundef nonnull @.str.2.57) #32
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.59, ptr noundef %0) #32
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.59, ptr noundef nonnull @.str.3.47) #32
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %1) #32
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.69)
  tail call void @exit(i32 noundef 1) #35
  unreachable
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias ptr @bucle_pool_malloc(i64 noundef %0) local_unnamed_addr #24 {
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
  %52 = tail call dereferenceable_or_null(65536) ptr @malloc(i64 noundef 65536) #33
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
  %91 = tail call ptr @malloc(i64 noundef range(i64 273, 0) %90) #33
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

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #25

; Function Attrs: nounwind allockind("free") uwtable
define dso_local void @bucle_pool_free(ptr allocptr noundef %0) local_unnamed_addr #26 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %64, label %3

3:                                                ; preds = %1
  %4 = getelementptr inbounds i8, ptr %0, i64 -8
  %5 = load i64, ptr %4, align 8, !tbaa !42
  %6 = icmp eq i64 %5, 5498700876338124098
  br i1 %6, label %8, label %7, !prof !43

7:                                                ; preds = %3
  tail call fastcc void @pool_foreign_block(ptr noundef nonnull @.str.55) #36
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
define internal fastcc void @pool_foreign_block(ptr noundef %0) unnamed_addr #27 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.59, ptr noundef nonnull @.str.2.57) #32
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.59, ptr noundef %0) #32
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.70)
  tail call void @exit(i32 noundef 1) #35
  unreachable
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias ptr @bucle_pool_calloc(i64 noundef %0, i64 noundef %1) local_unnamed_addr #28 {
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
  %18 = tail call ptr @calloc(i64 noundef 1, i64 noundef range(i64 273, 0) %17) #37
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
declare { i64, i1 } @llvm.umul.with.overflow.i64(i64, i64) #13

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @calloc(i64 noundef, i64 noundef) local_unnamed_addr #29

; Function Attrs: nounwind allockind("realloc") allocsize(1) uwtable
define dso_local noalias ptr @bucle_pool_realloc(ptr allocptr noundef %0, i64 noundef %1) local_unnamed_addr #30 {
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
  tail call fastcc void @pool_foreign_block(ptr noundef nonnull @.str.1.56) #36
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
  %22 = tail call ptr @realloc(ptr noundef nonnull %12, i64 noundef range(i64 17, 0) %21) #34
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
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #31

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #31

attributes #0 = { uwtable }
attributes #1 = { nofree nounwind uwtable }
attributes #2 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable }
attributes #3 = { mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #4 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #5 = { nofree nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #6 = { mustprogress nofree nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #7 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #8 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #9 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: read) "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #10 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #11 = { mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #12 = { nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #13 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #14 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #15 = { mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #16 = { mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #17 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #18 = { cold nofree noreturn nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #19 = { nofree noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #20 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #21 = { nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #22 = { mustprogress nofree norecurse nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #23 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #24 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(readwrite, target_mem0: none, target_mem1: none) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #25 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #26 = { nounwind allockind("free") uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #27 = { cold nofree noinline noreturn nounwind optsize uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #28 = { mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(readwrite, target_mem0: none, target_mem1: none) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #29 = { mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #30 = { nounwind allockind("realloc") allocsize(1) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #31 = { nofree nounwind }
attributes #32 = { nounwind }
attributes #33 = { allocsize(0) }
attributes #34 = { allocsize(1) }
attributes #35 = { cold noreturn nounwind }
attributes #36 = { cold noreturn }
attributes #37 = { allocsize(0,1) }

!llvm.dbg.cu = !{!0, !2, !4, !6}
!llvm.ident = !{!8}
!llvm.errno.tbaa = !{!9}
!llvm.module.flags = !{!13, !14, !15, !16, !17}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "languages/pascalli/runtime\\pascalli_string_rt.c", directory: ".")
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "src/compiler/backend/runtime/fragments\\bucle_string_rt.c", directory: ".")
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
