; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@__bucle.src.4.head = local_unnamed_addr global ptr null
@__bucle.src.1.n = local_unnamed_addr global ptr null
@__bucle.src.1.c = local_unnamed_addr global ptr null
@__bucle.src.1.d = local_unnamed_addr global ptr null
@__bucle.src.1.a = local_unnamed_addr global ptr null
@__bucle.src.1.b = local_unnamed_addr global ptr null
@__bucle.src.1.s = local_unnamed_addr global ptr null
@__bucle.src.1.i = local_unnamed_addr global ptr null
@__bucle.src.3.twa = local_unnamed_addr global ptr null
@__bucle.src.3.twb = local_unnamed_addr global ptr null
@__bucle.src.1.k = local_unnamed_addr global i64 0
@.str.lit.219 = private unnamed_addr constant [6 x i8] c"cell \00", align 1
@.str.lit.265 = private unnamed_addr constant [8 x i8] c"mutual \00", align 1
@.str.lit.313 = private unnamed_addr constant [6 x i8] c"twin \00", align 1
@.str.lit.43 = private unnamed_addr constant [4 x i8] c"new\00", align 1
@.str.lit.46 = private unnamed_addr constant [6 x i8] c"local\00", align 1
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
  store ptr null, ptr @__bucle.src.4.head, align 8
  store i64 1, ptr @__bucle.src.1.k, align 8
  br label %for.body1

for.body1:                                        ; preds = %pascal_strings_init.exit, %bucle_arc_release.exit117
  %6 = tail call dereferenceable_or_null(24) ptr @bucle_pool_malloc(i64 24)
  %.not282.not.not = icmp eq ptr %6, null
  br i1 %.not282.not.not, label %oom.err4, label %oom.ok5

oom.err4:                                         ; preds = %for.body1
  tail call void @bucle_rt_out_of_memory(ptr nonnull @.str.lit.43)
  unreachable

oom.ok5:                                          ; preds = %for.body1
  %7 = getelementptr inbounds nuw i8, ptr %6, i64 8
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %7, i8 0, i64 16, i1 false)
  store ptr %6, ptr @__bucle.src.1.n, align 8
  %8 = load i64, ptr @__bucle.src.1.k, align 8
  store i64 %8, ptr %6, align 4
  %9 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 4)
  %10 = getelementptr inbounds nuw i8, ptr %9, i64 16
  %11 = load ptr, ptr %10, align 8, !tbaa !16
  store i32 1701080942, ptr %11, align 1
  %12 = load ptr, ptr %10, align 8, !tbaa !16
  %13 = getelementptr inbounds nuw i8, ptr %12, i64 4
  store i8 0, ptr %13, align 1, !tbaa !21
  store i64 4, ptr %9, align 8, !tbaa !22
  %14 = load ptr, ptr @__bucle.src.1.n, align 8
  %15 = getelementptr inbounds nuw i8, ptr %14, i64 8
  %hdr.i = getelementptr i8, ptr %9, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 8
  %16 = add i64 %rc.i, 1
  store i64 %16, ptr %hdr.i, align 8
  %17 = load ptr, ptr %15, align 8
  %18 = icmp eq ptr %17, null
  br i1 %18, label %bucle_arc_release.exit, label %do_release.i

do_release.i:                                     ; preds = %oom.ok5
  %hdr.i12 = getelementptr i8, ptr %17, i64 -16
  %rc.i13 = load i64, ptr %hdr.i12, align 4
  %rc1.i = add i64 %rc.i13, -1
  store i64 %rc1.i, ptr %hdr.i12, align 4
  %19 = icmp eq i64 %rc1.i, 0
  br i1 %19, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %do_release.i
  %tidp.i = getelementptr i8, ptr %17, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %20 = add i32 %tid.i, -1
  %21 = icmp ult i32 %20, 63
  br i1 %21, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %22 = icmp eq ptr %desc.i, null
  br i1 %22, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %23 = icmp eq ptr %dtor.i, null
  br i1 %23, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %17)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @bucle_pool_free(ptr %hdr.i12)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %oom.ok5, %do_release.i, %skip_dtor.i
  store ptr %9, ptr %15, align 8
  %rc.i16 = load i64, ptr %hdr.i, align 4
  %rc1.i17 = add i64 %rc.i16, -1
  store i64 %rc1.i17, ptr %hdr.i, align 4
  %24 = icmp eq i64 %rc1.i17, 0
  br i1 %24, label %do_free.i18, label %bucle_arc_release.exit30

do_free.i18:                                      ; preds = %bucle_arc_release.exit
  %tidp.i19 = getelementptr i8, ptr %9, i64 -8
  %tid.i20 = load i32, ptr %tidp.i19, align 4
  %25 = add i32 %tid.i20, -1
  %26 = icmp ult i32 %25, 63
  br i1 %26, label %lookup_desc.i22, label %skip_dtor.i21

lookup_desc.i22:                                  ; preds = %do_free.i18
  %idx.i23 = zext nneg i32 %tid.i20 to i64
  %slot.i24 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i23
  %desc.i25 = load ptr, ptr %slot.i24, align 8
  %27 = icmp eq ptr %desc.i25, null
  br i1 %27, label %skip_dtor.i21, label %read_dtor.i26

read_dtor.i26:                                    ; preds = %lookup_desc.i22
  %dtorp.i27 = getelementptr inbounds nuw i8, ptr %desc.i25, i64 16
  %dtor.i28 = load ptr, ptr %dtorp.i27, align 8
  %28 = icmp eq ptr %dtor.i28, null
  br i1 %28, label %skip_dtor.i21, label %call_dtor.i29

call_dtor.i29:                                    ; preds = %read_dtor.i26
  tail call void %dtor.i28(ptr nonnull %9)
  br label %skip_dtor.i21

skip_dtor.i21:                                    ; preds = %call_dtor.i29, %read_dtor.i26, %lookup_desc.i22, %do_free.i18
  tail call void @bucle_pool_free(ptr %hdr.i)
  br label %bucle_arc_release.exit30

bucle_arc_release.exit30:                         ; preds = %bucle_arc_release.exit, %skip_dtor.i21
  %29 = load ptr, ptr @__bucle.src.1.n, align 8
  %30 = getelementptr inbounds nuw i8, ptr %29, i64 8
  %31 = load ptr, ptr %30, align 8
  %32 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %33 = getelementptr inbounds nuw i8, ptr %32, i64 16
  %34 = load ptr, ptr %33, align 8, !tbaa !16
  store i8 45, ptr %34, align 1
  %35 = load ptr, ptr %33, align 8, !tbaa !16
  %36 = getelementptr inbounds nuw i8, ptr %35, i64 1
  store i8 0, ptr %36, align 1, !tbaa !21
  store i64 1, ptr %32, align 8, !tbaa !22
  %37 = icmp eq ptr %31, null
  br i1 %37, label %.thread, label %39

.thread:                                          ; preds = %bucle_arc_release.exit30
  %38 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  br label %pascal_string_concat.exit

39:                                               ; preds = %bucle_arc_release.exit30
  %40 = load i64, ptr %31, align 8, !tbaa !22
  %41 = add i64 %40, 1
  %42 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %41)
  %43 = getelementptr inbounds nuw i8, ptr %31, i64 16
  %44 = load ptr, ptr %43, align 8, !tbaa !16
  br label %pascal_string_concat.exit

pascal_string_concat.exit:                        ; preds = %.thread, %39
  %45 = phi ptr [ %42, %39 ], [ %38, %.thread ]
  %46 = phi i64 [ %41, %39 ], [ 1, %.thread ]
  %47 = phi i64 [ %40, %39 ], [ 0, %.thread ]
  %48 = phi ptr [ %44, %39 ], [ @kPascalEmptyStringData, %.thread ]
  %49 = getelementptr inbounds nuw i8, ptr %45, i64 16
  %50 = load ptr, ptr %49, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %50, ptr align 1 %48, i64 %47, i1 false)
  %51 = load ptr, ptr %49, align 8, !tbaa !16
  %52 = load ptr, ptr %33, align 8, !tbaa !16
  %53 = getelementptr inbounds i8, ptr %51, i64 %47
  %54 = load i8, ptr %52, align 1
  store i8 %54, ptr %53, align 1
  %55 = load ptr, ptr %49, align 8, !tbaa !16
  %56 = getelementptr inbounds i8, ptr %55, i64 %46
  store i8 0, ptr %56, align 1, !tbaa !21
  store i64 %46, ptr %45, align 8, !tbaa !22
  %57 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %58 = getelementptr inbounds nuw i8, ptr %57, i64 16
  %59 = load ptr, ptr %58, align 8, !tbaa !16
  store i8 120, ptr %59, align 1
  %60 = load ptr, ptr %58, align 8, !tbaa !16
  %61 = getelementptr inbounds nuw i8, ptr %60, i64 1
  store i8 0, ptr %61, align 1, !tbaa !21
  store i64 1, ptr %57, align 8, !tbaa !22
  %62 = load i64, ptr %45, align 8, !tbaa !22
  %63 = add i64 %62, 1
  %64 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %63)
  %65 = getelementptr inbounds nuw i8, ptr %64, i64 16
  %66 = load ptr, ptr %65, align 8, !tbaa !16
  %67 = load ptr, ptr %49, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %66, ptr align 1 %67, i64 %62, i1 false)
  %68 = load ptr, ptr %65, align 8, !tbaa !16
  %69 = load ptr, ptr %58, align 8, !tbaa !16
  %70 = getelementptr inbounds i8, ptr %68, i64 %62
  %71 = load i8, ptr %69, align 1
  store i8 %71, ptr %70, align 1
  %72 = load ptr, ptr %65, align 8, !tbaa !16
  %73 = getelementptr inbounds i8, ptr %72, i64 %63
  store i8 0, ptr %73, align 1, !tbaa !21
  store i64 %63, ptr %64, align 8, !tbaa !22
  %74 = load ptr, ptr @__bucle.src.1.n, align 8
  %75 = getelementptr inbounds nuw i8, ptr %74, i64 8
  %hdr.i31 = getelementptr i8, ptr %64, i64 -16
  %rc.i32 = load i64, ptr %hdr.i31, align 8
  %76 = add i64 %rc.i32, 1
  store i64 %76, ptr %hdr.i31, align 8
  %77 = load ptr, ptr %75, align 8
  %78 = icmp eq ptr %77, null
  br i1 %78, label %bucle_arc_release.exit49, label %do_release.i33

do_release.i33:                                   ; preds = %pascal_string_concat.exit
  %hdr.i34 = getelementptr i8, ptr %77, i64 -16
  %rc.i35 = load i64, ptr %hdr.i34, align 4
  %rc1.i36 = add i64 %rc.i35, -1
  store i64 %rc1.i36, ptr %hdr.i34, align 4
  %79 = icmp eq i64 %rc1.i36, 0
  br i1 %79, label %do_free.i37, label %bucle_arc_release.exit49

do_free.i37:                                      ; preds = %do_release.i33
  %tidp.i38 = getelementptr i8, ptr %77, i64 -8
  %tid.i39 = load i32, ptr %tidp.i38, align 4
  %80 = add i32 %tid.i39, -1
  %81 = icmp ult i32 %80, 63
  br i1 %81, label %lookup_desc.i41, label %skip_dtor.i40

lookup_desc.i41:                                  ; preds = %do_free.i37
  %idx.i42 = zext nneg i32 %tid.i39 to i64
  %slot.i43 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i42
  %desc.i44 = load ptr, ptr %slot.i43, align 8
  %82 = icmp eq ptr %desc.i44, null
  br i1 %82, label %skip_dtor.i40, label %read_dtor.i45

read_dtor.i45:                                    ; preds = %lookup_desc.i41
  %dtorp.i46 = getelementptr inbounds nuw i8, ptr %desc.i44, i64 16
  %dtor.i47 = load ptr, ptr %dtorp.i46, align 8
  %83 = icmp eq ptr %dtor.i47, null
  br i1 %83, label %skip_dtor.i40, label %call_dtor.i48

call_dtor.i48:                                    ; preds = %read_dtor.i45
  tail call void %dtor.i47(ptr nonnull %77)
  br label %skip_dtor.i40

skip_dtor.i40:                                    ; preds = %call_dtor.i48, %read_dtor.i45, %lookup_desc.i41, %do_free.i37
  tail call void @bucle_pool_free(ptr %hdr.i34)
  br label %bucle_arc_release.exit49

bucle_arc_release.exit49:                         ; preds = %pascal_string_concat.exit, %do_release.i33, %skip_dtor.i40
  store ptr %64, ptr %75, align 8
  %rc.i52 = load i64, ptr %hdr.i31, align 4
  %rc1.i53 = add i64 %rc.i52, -1
  store i64 %rc1.i53, ptr %hdr.i31, align 4
  %84 = icmp eq i64 %rc1.i53, 0
  br i1 %84, label %do_free.i54, label %bucle_arc_release.exit66

do_free.i54:                                      ; preds = %bucle_arc_release.exit49
  %tidp.i55 = getelementptr i8, ptr %64, i64 -8
  %tid.i56 = load i32, ptr %tidp.i55, align 4
  %85 = add i32 %tid.i56, -1
  %86 = icmp ult i32 %85, 63
  br i1 %86, label %lookup_desc.i58, label %skip_dtor.i57

lookup_desc.i58:                                  ; preds = %do_free.i54
  %idx.i59 = zext nneg i32 %tid.i56 to i64
  %slot.i60 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i59
  %desc.i61 = load ptr, ptr %slot.i60, align 8
  %87 = icmp eq ptr %desc.i61, null
  br i1 %87, label %skip_dtor.i57, label %read_dtor.i62

read_dtor.i62:                                    ; preds = %lookup_desc.i58
  %dtorp.i63 = getelementptr inbounds nuw i8, ptr %desc.i61, i64 16
  %dtor.i64 = load ptr, ptr %dtorp.i63, align 8
  %88 = icmp eq ptr %dtor.i64, null
  br i1 %88, label %skip_dtor.i57, label %call_dtor.i65

call_dtor.i65:                                    ; preds = %read_dtor.i62
  tail call void %dtor.i64(ptr nonnull %64)
  br label %skip_dtor.i57

skip_dtor.i57:                                    ; preds = %call_dtor.i65, %read_dtor.i62, %lookup_desc.i58, %do_free.i54
  tail call void @bucle_pool_free(ptr %hdr.i31)
  br label %bucle_arc_release.exit66

bucle_arc_release.exit66:                         ; preds = %bucle_arc_release.exit49, %skip_dtor.i57
  %hdr.i68 = getelementptr i8, ptr %57, i64 -16
  %rc.i69 = load i64, ptr %hdr.i68, align 4
  %rc1.i70 = add i64 %rc.i69, -1
  store i64 %rc1.i70, ptr %hdr.i68, align 4
  %89 = icmp eq i64 %rc1.i70, 0
  br i1 %89, label %do_free.i71, label %bucle_arc_release.exit83

do_free.i71:                                      ; preds = %bucle_arc_release.exit66
  %tidp.i72 = getelementptr i8, ptr %57, i64 -8
  %tid.i73 = load i32, ptr %tidp.i72, align 4
  %90 = add i32 %tid.i73, -1
  %91 = icmp ult i32 %90, 63
  br i1 %91, label %lookup_desc.i75, label %skip_dtor.i74

lookup_desc.i75:                                  ; preds = %do_free.i71
  %idx.i76 = zext nneg i32 %tid.i73 to i64
  %slot.i77 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i76
  %desc.i78 = load ptr, ptr %slot.i77, align 8
  %92 = icmp eq ptr %desc.i78, null
  br i1 %92, label %skip_dtor.i74, label %read_dtor.i79

read_dtor.i79:                                    ; preds = %lookup_desc.i75
  %dtorp.i80 = getelementptr inbounds nuw i8, ptr %desc.i78, i64 16
  %dtor.i81 = load ptr, ptr %dtorp.i80, align 8
  %93 = icmp eq ptr %dtor.i81, null
  br i1 %93, label %skip_dtor.i74, label %call_dtor.i82

call_dtor.i82:                                    ; preds = %read_dtor.i79
  tail call void %dtor.i81(ptr nonnull %57)
  br label %skip_dtor.i74

skip_dtor.i74:                                    ; preds = %call_dtor.i82, %read_dtor.i79, %lookup_desc.i75, %do_free.i71
  tail call void @bucle_pool_free(ptr %hdr.i68)
  br label %bucle_arc_release.exit83

bucle_arc_release.exit83:                         ; preds = %bucle_arc_release.exit66, %skip_dtor.i74
  %hdr.i85 = getelementptr i8, ptr %45, i64 -16
  %rc.i86 = load i64, ptr %hdr.i85, align 4
  %rc1.i87 = add i64 %rc.i86, -1
  store i64 %rc1.i87, ptr %hdr.i85, align 4
  %94 = icmp eq i64 %rc1.i87, 0
  br i1 %94, label %do_free.i88, label %bucle_arc_release.exit100

do_free.i88:                                      ; preds = %bucle_arc_release.exit83
  %tidp.i89 = getelementptr i8, ptr %45, i64 -8
  %tid.i90 = load i32, ptr %tidp.i89, align 4
  %95 = add i32 %tid.i90, -1
  %96 = icmp ult i32 %95, 63
  br i1 %96, label %lookup_desc.i92, label %skip_dtor.i91

lookup_desc.i92:                                  ; preds = %do_free.i88
  %idx.i93 = zext nneg i32 %tid.i90 to i64
  %slot.i94 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i93
  %desc.i95 = load ptr, ptr %slot.i94, align 8
  %97 = icmp eq ptr %desc.i95, null
  br i1 %97, label %skip_dtor.i91, label %read_dtor.i96

read_dtor.i96:                                    ; preds = %lookup_desc.i92
  %dtorp.i97 = getelementptr inbounds nuw i8, ptr %desc.i95, i64 16
  %dtor.i98 = load ptr, ptr %dtorp.i97, align 8
  %98 = icmp eq ptr %dtor.i98, null
  br i1 %98, label %skip_dtor.i91, label %call_dtor.i99

call_dtor.i99:                                    ; preds = %read_dtor.i96
  tail call void %dtor.i98(ptr nonnull %45)
  br label %skip_dtor.i91

skip_dtor.i91:                                    ; preds = %call_dtor.i99, %read_dtor.i96, %lookup_desc.i92, %do_free.i88
  tail call void @bucle_pool_free(ptr %hdr.i85)
  br label %bucle_arc_release.exit100

bucle_arc_release.exit100:                        ; preds = %bucle_arc_release.exit83, %skip_dtor.i91
  %hdr.i102 = getelementptr i8, ptr %32, i64 -16
  %rc.i103 = load i64, ptr %hdr.i102, align 4
  %rc1.i104 = add i64 %rc.i103, -1
  store i64 %rc1.i104, ptr %hdr.i102, align 4
  %99 = icmp eq i64 %rc1.i104, 0
  br i1 %99, label %do_free.i105, label %bucle_arc_release.exit117

do_free.i105:                                     ; preds = %bucle_arc_release.exit100
  %tidp.i106 = getelementptr i8, ptr %32, i64 -8
  %tid.i107 = load i32, ptr %tidp.i106, align 4
  %100 = add i32 %tid.i107, -1
  %101 = icmp ult i32 %100, 63
  br i1 %101, label %lookup_desc.i109, label %skip_dtor.i108

lookup_desc.i109:                                 ; preds = %do_free.i105
  %idx.i110 = zext nneg i32 %tid.i107 to i64
  %slot.i111 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i110
  %desc.i112 = load ptr, ptr %slot.i111, align 8
  %102 = icmp eq ptr %desc.i112, null
  br i1 %102, label %skip_dtor.i108, label %read_dtor.i113

read_dtor.i113:                                   ; preds = %lookup_desc.i109
  %dtorp.i114 = getelementptr inbounds nuw i8, ptr %desc.i112, i64 16
  %dtor.i115 = load ptr, ptr %dtorp.i114, align 8
  %103 = icmp eq ptr %dtor.i115, null
  br i1 %103, label %skip_dtor.i108, label %call_dtor.i116

call_dtor.i116:                                   ; preds = %read_dtor.i113
  tail call void %dtor.i115(ptr nonnull %32)
  br label %skip_dtor.i108

skip_dtor.i108:                                   ; preds = %call_dtor.i116, %read_dtor.i113, %lookup_desc.i109, %do_free.i105
  tail call void @bucle_pool_free(ptr %hdr.i102)
  br label %bucle_arc_release.exit117

bucle_arc_release.exit117:                        ; preds = %bucle_arc_release.exit100, %skip_dtor.i108
  %104 = load ptr, ptr @__bucle.src.4.head, align 8
  %105 = load ptr, ptr @__bucle.src.1.n, align 8
  %106 = getelementptr inbounds nuw i8, ptr %105, i64 16
  store ptr %104, ptr %106, align 8
  store ptr %105, ptr @__bucle.src.4.head, align 8
  %107 = load i64, ptr @__bucle.src.1.k, align 8
  %108 = add i64 %107, 1
  store i64 %108, ptr @__bucle.src.1.k, align 8
  %109 = icmp slt i64 %108, 4
  br i1 %109, label %for.body1, label %while.body7

while.body7:                                      ; preds = %bucle_arc_release.exit117, %bucle_arc_release.exit134
  %storemerge10279 = phi ptr [ %storemerge10, %bucle_arc_release.exit134 ], [ %105, %bucle_arc_release.exit117 ]
  %110 = getelementptr inbounds nuw i8, ptr %storemerge10279, i64 8
  %111 = load ptr, ptr %110, align 8
  %112 = icmp eq ptr %111, null
  br i1 %112, label %write_cstr.exit, label %113

113:                                              ; preds = %while.body7
  %114 = getelementptr inbounds nuw i8, ptr %111, i64 16
  %115 = load ptr, ptr %114, align 8, !tbaa !16
  br label %write_cstr.exit

write_cstr.exit:                                  ; preds = %while.body7, %113
  %116 = phi ptr [ %115, %113 ], [ @kPascalEmptyStringData, %while.body7 ]
  %117 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.20, ptr noundef %116) #23
  %118 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %119 = getelementptr inbounds nuw i8, ptr %118, i64 16
  %120 = load ptr, ptr %119, align 8, !tbaa !16
  store i8 32, ptr %120, align 1
  %121 = load ptr, ptr %119, align 8, !tbaa !16
  %122 = getelementptr inbounds nuw i8, ptr %121, i64 1
  store i8 0, ptr %122, align 1, !tbaa !21
  store i64 1, ptr %118, align 8, !tbaa !22
  %123 = load ptr, ptr %119, align 8, !tbaa !16
  %124 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.20, ptr noundef %123) #23
  %125 = load ptr, ptr @__bucle.src.1.n, align 8
  %126 = load i64, ptr %125, align 4
  %127 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %126)
  %putchar.i = tail call i32 @putchar(i32 10)
  %hdr.i119 = getelementptr i8, ptr %118, i64 -16
  %rc.i120 = load i64, ptr %hdr.i119, align 8
  %rc1.i121 = add i64 %rc.i120, -1
  store i64 %rc1.i121, ptr %hdr.i119, align 8
  %128 = icmp eq i64 %rc1.i121, 0
  br i1 %128, label %do_free.i122, label %bucle_arc_release.exit134

do_free.i122:                                     ; preds = %write_cstr.exit
  %tidp.i123 = getelementptr i8, ptr %118, i64 -8
  %tid.i124 = load i32, ptr %tidp.i123, align 4
  %129 = add i32 %tid.i124, -1
  %130 = icmp ult i32 %129, 63
  br i1 %130, label %lookup_desc.i126, label %skip_dtor.i125

lookup_desc.i126:                                 ; preds = %do_free.i122
  %idx.i127 = zext nneg i32 %tid.i124 to i64
  %slot.i128 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i127
  %desc.i129 = load ptr, ptr %slot.i128, align 8
  %131 = icmp eq ptr %desc.i129, null
  br i1 %131, label %skip_dtor.i125, label %read_dtor.i130

read_dtor.i130:                                   ; preds = %lookup_desc.i126
  %dtorp.i131 = getelementptr inbounds nuw i8, ptr %desc.i129, i64 16
  %dtor.i132 = load ptr, ptr %dtorp.i131, align 8
  %132 = icmp eq ptr %dtor.i132, null
  br i1 %132, label %skip_dtor.i125, label %call_dtor.i133

call_dtor.i133:                                   ; preds = %read_dtor.i130
  tail call void %dtor.i132(ptr nonnull %118)
  br label %skip_dtor.i125

skip_dtor.i125:                                   ; preds = %call_dtor.i133, %read_dtor.i130, %lookup_desc.i126, %do_free.i122
  tail call void @bucle_pool_free(ptr %hdr.i119)
  br label %bucle_arc_release.exit134

bucle_arc_release.exit134:                        ; preds = %write_cstr.exit, %skip_dtor.i125
  %133 = load ptr, ptr @__bucle.src.1.n, align 8
  %134 = getelementptr inbounds nuw i8, ptr %133, i64 16
  %storemerge10 = load ptr, ptr %134, align 8
  store ptr %storemerge10, ptr @__bucle.src.1.n, align 8
  %.not = icmp eq ptr %storemerge10, null
  br i1 %.not, label %while.exit8, label %while.body7

while.exit8:                                      ; preds = %bucle_arc_release.exit134
  %135 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 4)
  %136 = getelementptr inbounds nuw i8, ptr %135, i64 16
  %137 = load ptr, ptr %136, align 8, !tbaa !16
  store i32 544044403, ptr %137, align 1
  %138 = load ptr, ptr %136, align 8, !tbaa !16
  %139 = getelementptr inbounds nuw i8, ptr %138, i64 4
  store i8 0, ptr %139, align 1, !tbaa !21
  store i64 4, ptr %135, align 8, !tbaa !22
  %140 = load ptr, ptr %136, align 8, !tbaa !16
  %141 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.20, ptr noundef %140) #23
  %142 = load ptr, ptr @__bucle.src.4.head, align 8
  %.not6.i = icmp eq ptr %142, null
  br i1 %.not6.i, label %__bucle.src.3.sum.exit, label %while.body1.i

while.body1.i:                                    ; preds = %while.exit8, %while.body1.i
  %.08.i = phi i64 [ %144, %while.body1.i ], [ 0, %while.exit8 ]
  %.057.i = phi ptr [ %146, %while.body1.i ], [ %142, %while.exit8 ]
  %143 = load i64, ptr %.057.i, align 4
  %144 = add i64 %143, %.08.i
  %145 = getelementptr inbounds nuw i8, ptr %.057.i, i64 16
  %146 = load ptr, ptr %145, align 8
  %.not.i = icmp eq ptr %146, null
  br i1 %.not.i, label %__bucle.src.3.sum.exit, label %while.body1.i

__bucle.src.3.sum.exit:                           ; preds = %while.body1.i, %while.exit8
  %.0.lcssa.i = phi i64 [ 0, %while.exit8 ], [ %144, %while.body1.i ]
  %147 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %.0.lcssa.i)
  %putchar.i135 = tail call i32 @putchar(i32 10)
  %hdr.i137 = getelementptr i8, ptr %135, i64 -16
  %rc.i138 = load i64, ptr %hdr.i137, align 4
  %rc1.i139 = add i64 %rc.i138, -1
  store i64 %rc1.i139, ptr %hdr.i137, align 4
  %148 = icmp eq i64 %rc1.i139, 0
  br i1 %148, label %do_free.i140, label %bucle_arc_release.exit152

do_free.i140:                                     ; preds = %__bucle.src.3.sum.exit
  %tidp.i141 = getelementptr i8, ptr %135, i64 -8
  %tid.i142 = load i32, ptr %tidp.i141, align 4
  %149 = add i32 %tid.i142, -1
  %150 = icmp ult i32 %149, 63
  br i1 %150, label %lookup_desc.i144, label %skip_dtor.i143

lookup_desc.i144:                                 ; preds = %do_free.i140
  %idx.i145 = zext nneg i32 %tid.i142 to i64
  %slot.i146 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i145
  %desc.i147 = load ptr, ptr %slot.i146, align 8
  %151 = icmp eq ptr %desc.i147, null
  br i1 %151, label %skip_dtor.i143, label %read_dtor.i148

read_dtor.i148:                                   ; preds = %lookup_desc.i144
  %dtorp.i149 = getelementptr inbounds nuw i8, ptr %desc.i147, i64 16
  %dtor.i150 = load ptr, ptr %dtorp.i149, align 8
  %152 = icmp eq ptr %dtor.i150, null
  br i1 %152, label %skip_dtor.i143, label %call_dtor.i151

call_dtor.i151:                                   ; preds = %read_dtor.i148
  tail call void %dtor.i150(ptr nonnull %135)
  br label %skip_dtor.i143

skip_dtor.i143:                                   ; preds = %call_dtor.i151, %read_dtor.i148, %lookup_desc.i144, %do_free.i140
  tail call void @bucle_pool_free(ptr %hdr.i137)
  br label %bucle_arc_release.exit152

bucle_arc_release.exit152:                        ; preds = %__bucle.src.3.sum.exit, %skip_dtor.i143
  %.pr = load ptr, ptr @__bucle.src.4.head, align 8
  %.not11280 = icmp eq ptr %.pr, null
  br i1 %.not11280, label %while.exit11, label %dispose.release12

while.exit11:                                     ; preds = %dispose.done13, %bucle_arc_release.exit152
  %153 = tail call dereferenceable_or_null(16) ptr @bucle_pool_malloc(i64 16)
  %154 = icmp eq ptr %153, null
  br i1 %154, label %oom.err14, label %oom.ok15

dispose.release12:                                ; preds = %bucle_arc_release.exit152, %dispose.done13
  %155 = phi ptr [ %166, %dispose.done13 ], [ %.pr, %bucle_arc_release.exit152 ]
  %156 = getelementptr inbounds nuw i8, ptr %155, i64 16
  %157 = load ptr, ptr %156, align 8
  store ptr %157, ptr @__bucle.src.1.n, align 8
  %158 = getelementptr inbounds nuw i8, ptr %155, i64 8
  %159 = load ptr, ptr %158, align 8
  %160 = icmp eq ptr %159, null
  br i1 %160, label %dispose.done13, label %do_release.i153

do_release.i153:                                  ; preds = %dispose.release12
  %hdr.i154 = getelementptr i8, ptr %159, i64 -16
  %rc.i155 = load i64, ptr %hdr.i154, align 4
  %rc1.i156 = add i64 %rc.i155, -1
  store i64 %rc1.i156, ptr %hdr.i154, align 4
  %161 = icmp eq i64 %rc1.i156, 0
  br i1 %161, label %do_free.i157, label %dispose.done13

do_free.i157:                                     ; preds = %do_release.i153
  %tidp.i158 = getelementptr i8, ptr %159, i64 -8
  %tid.i159 = load i32, ptr %tidp.i158, align 4
  %162 = add i32 %tid.i159, -1
  %163 = icmp ult i32 %162, 63
  br i1 %163, label %lookup_desc.i161, label %skip_dtor.i160

lookup_desc.i161:                                 ; preds = %do_free.i157
  %idx.i162 = zext nneg i32 %tid.i159 to i64
  %slot.i163 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i162
  %desc.i164 = load ptr, ptr %slot.i163, align 8
  %164 = icmp eq ptr %desc.i164, null
  br i1 %164, label %skip_dtor.i160, label %read_dtor.i165

read_dtor.i165:                                   ; preds = %lookup_desc.i161
  %dtorp.i166 = getelementptr inbounds nuw i8, ptr %desc.i164, i64 16
  %dtor.i167 = load ptr, ptr %dtorp.i166, align 8
  %165 = icmp eq ptr %dtor.i167, null
  br i1 %165, label %skip_dtor.i160, label %call_dtor.i168

call_dtor.i168:                                   ; preds = %read_dtor.i165
  tail call void %dtor.i167(ptr nonnull %159)
  br label %skip_dtor.i160

skip_dtor.i160:                                   ; preds = %call_dtor.i168, %read_dtor.i165, %lookup_desc.i161, %do_free.i157
  tail call void @bucle_pool_free(ptr %hdr.i154)
  br label %dispose.done13

dispose.done13:                                   ; preds = %skip_dtor.i160, %do_release.i153, %dispose.release12
  tail call void @bucle_pool_free(ptr nonnull %155)
  %166 = load ptr, ptr @__bucle.src.1.n, align 8
  store ptr %166, ptr @__bucle.src.4.head, align 8
  %.not11 = icmp eq ptr %166, null
  br i1 %.not11, label %while.exit11, label %dispose.release12

oom.err14:                                        ; preds = %while.exit11
  tail call void @bucle_rt_out_of_memory(ptr nonnull @.str.lit.43)
  unreachable

oom.ok15:                                         ; preds = %while.exit11
  store ptr %153, ptr @__bucle.src.1.c, align 8
  %167 = tail call dereferenceable_or_null(16) ptr @bucle_pool_malloc(i64 16)
  %168 = icmp eq ptr %167, null
  br i1 %168, label %oom.err16, label %oom.ok17

oom.err16:                                        ; preds = %oom.ok15
  tail call void @bucle_rt_out_of_memory(ptr nonnull @.str.lit.43)
  unreachable

oom.ok17:                                         ; preds = %oom.ok15
  store ptr %167, ptr @__bucle.src.1.d, align 8
  %169 = load ptr, ptr @__bucle.src.1.c, align 8
  store i64 3, ptr %169, align 4
  %170 = load ptr, ptr @__bucle.src.1.d, align 8
  %171 = load ptr, ptr @__bucle.src.1.c, align 8
  %172 = getelementptr inbounds nuw i8, ptr %171, i64 8
  store ptr %170, ptr %172, align 8
  store i64 4, ptr %170, align 4
  %173 = load ptr, ptr @__bucle.src.1.d, align 8
  %174 = getelementptr inbounds nuw i8, ptr %173, i64 8
  store ptr null, ptr %174, align 8
  %175 = load ptr, ptr @__bucle.src.1.c, align 8
  %176 = getelementptr inbounds nuw i8, ptr %175, i64 8
  %177 = load ptr, ptr %176, align 8
  store ptr %177, ptr @__bucle.src.1.d, align 8
  %178 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 5)
  %179 = getelementptr inbounds nuw i8, ptr %178, i64 16
  %180 = load ptr, ptr %179, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(5) %180, ptr noundef nonnull align 1 dereferenceable(5) @.str.lit.219, i64 5, i1 false)
  %181 = load ptr, ptr %179, align 8, !tbaa !16
  %182 = getelementptr inbounds nuw i8, ptr %181, i64 5
  store i8 0, ptr %182, align 1, !tbaa !21
  store i64 5, ptr %178, align 8, !tbaa !22
  %183 = load ptr, ptr %179, align 8, !tbaa !16
  %184 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.20, ptr noundef %183) #23
  %185 = load ptr, ptr @__bucle.src.1.c, align 8
  %186 = load i64, ptr %185, align 4
  %187 = load ptr, ptr @__bucle.src.1.d, align 8
  %188 = load i64, ptr %187, align 4
  %189 = add i64 %188, %186
  %190 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %189)
  %putchar.i170 = tail call i32 @putchar(i32 10)
  %hdr.i172 = getelementptr i8, ptr %178, i64 -16
  %rc.i173 = load i64, ptr %hdr.i172, align 8
  %rc1.i174 = add i64 %rc.i173, -1
  store i64 %rc1.i174, ptr %hdr.i172, align 8
  %191 = icmp eq i64 %rc1.i174, 0
  br i1 %191, label %do_free.i175, label %bucle_arc_release.exit187

do_free.i175:                                     ; preds = %oom.ok17
  %tidp.i176 = getelementptr i8, ptr %178, i64 -8
  %tid.i177 = load i32, ptr %tidp.i176, align 4
  %192 = add i32 %tid.i177, -1
  %193 = icmp ult i32 %192, 63
  br i1 %193, label %lookup_desc.i179, label %skip_dtor.i178

lookup_desc.i179:                                 ; preds = %do_free.i175
  %idx.i180 = zext nneg i32 %tid.i177 to i64
  %slot.i181 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i180
  %desc.i182 = load ptr, ptr %slot.i181, align 8
  %194 = icmp eq ptr %desc.i182, null
  br i1 %194, label %skip_dtor.i178, label %read_dtor.i183

read_dtor.i183:                                   ; preds = %lookup_desc.i179
  %dtorp.i184 = getelementptr inbounds nuw i8, ptr %desc.i182, i64 16
  %dtor.i185 = load ptr, ptr %dtorp.i184, align 8
  %195 = icmp eq ptr %dtor.i185, null
  br i1 %195, label %skip_dtor.i178, label %call_dtor.i186

call_dtor.i186:                                   ; preds = %read_dtor.i183
  tail call void %dtor.i185(ptr nonnull %178)
  br label %skip_dtor.i178

skip_dtor.i178:                                   ; preds = %call_dtor.i186, %read_dtor.i183, %lookup_desc.i179, %do_free.i175
  tail call void @bucle_pool_free(ptr %hdr.i172)
  br label %bucle_arc_release.exit187

bucle_arc_release.exit187:                        ; preds = %oom.ok17, %skip_dtor.i178
  %196 = load ptr, ptr @__bucle.src.1.d, align 8
  tail call void @bucle_pool_free(ptr %196)
  %197 = load ptr, ptr @__bucle.src.1.c, align 8
  tail call void @bucle_pool_free(ptr %197)
  %198 = tail call dereferenceable_or_null(16) ptr @bucle_pool_malloc(i64 16)
  %199 = icmp eq ptr %198, null
  br i1 %199, label %oom.err18, label %oom.ok19

oom.err18:                                        ; preds = %bucle_arc_release.exit187
  tail call void @bucle_rt_out_of_memory(ptr nonnull @.str.lit.43)
  unreachable

oom.ok19:                                         ; preds = %bucle_arc_release.exit187
  store ptr %198, ptr @__bucle.src.1.a, align 8
  %200 = tail call dereferenceable_or_null(16) ptr @bucle_pool_malloc(i64 16)
  %201 = icmp eq ptr %200, null
  br i1 %201, label %oom.err20, label %oom.ok21

oom.err20:                                        ; preds = %oom.ok19
  tail call void @bucle_rt_out_of_memory(ptr nonnull @.str.lit.43)
  unreachable

oom.ok21:                                         ; preds = %oom.ok19
  store ptr %200, ptr @__bucle.src.1.b, align 8
  %202 = load ptr, ptr @__bucle.src.1.a, align 8
  store i64 1, ptr %202, align 4
  %203 = load ptr, ptr @__bucle.src.1.b, align 8
  store i64 2, ptr %203, align 4
  %204 = load ptr, ptr @__bucle.src.1.b, align 8
  %205 = load ptr, ptr @__bucle.src.1.a, align 8
  %206 = getelementptr inbounds nuw i8, ptr %205, i64 8
  store ptr %204, ptr %206, align 8
  %207 = getelementptr inbounds nuw i8, ptr %204, i64 8
  store ptr %205, ptr %207, align 8
  %208 = load ptr, ptr %206, align 8
  store ptr %208, ptr @__bucle.src.1.b, align 8
  %209 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 7)
  %210 = getelementptr inbounds nuw i8, ptr %209, i64 16
  %211 = load ptr, ptr %210, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(7) %211, ptr noundef nonnull align 1 dereferenceable(7) @.str.lit.265, i64 7, i1 false)
  %212 = load ptr, ptr %210, align 8, !tbaa !16
  %213 = getelementptr inbounds nuw i8, ptr %212, i64 7
  store i8 0, ptr %213, align 1, !tbaa !21
  store i64 7, ptr %209, align 8, !tbaa !22
  %214 = load ptr, ptr %210, align 8, !tbaa !16
  %215 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.20, ptr noundef %214) #23
  %216 = load ptr, ptr @__bucle.src.1.a, align 8
  %217 = load i64, ptr %216, align 4
  %218 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %217)
  %219 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %220 = getelementptr inbounds nuw i8, ptr %219, i64 16
  %221 = load ptr, ptr %220, align 8, !tbaa !16
  store i8 32, ptr %221, align 1
  %222 = load ptr, ptr %220, align 8, !tbaa !16
  %223 = getelementptr inbounds nuw i8, ptr %222, i64 1
  store i8 0, ptr %223, align 1, !tbaa !21
  store i64 1, ptr %219, align 8, !tbaa !22
  %224 = load ptr, ptr %220, align 8, !tbaa !16
  %225 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.20, ptr noundef %224) #23
  %226 = load ptr, ptr @__bucle.src.1.b, align 8
  %227 = load i64, ptr %226, align 4
  %228 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %227)
  %putchar.i188 = tail call i32 @putchar(i32 10)
  %hdr.i190 = getelementptr i8, ptr %219, i64 -16
  %rc.i191 = load i64, ptr %hdr.i190, align 8
  %rc1.i192 = add i64 %rc.i191, -1
  store i64 %rc1.i192, ptr %hdr.i190, align 8
  %229 = icmp eq i64 %rc1.i192, 0
  br i1 %229, label %do_free.i193, label %bucle_arc_release.exit205

do_free.i193:                                     ; preds = %oom.ok21
  %tidp.i194 = getelementptr i8, ptr %219, i64 -8
  %tid.i195 = load i32, ptr %tidp.i194, align 4
  %230 = add i32 %tid.i195, -1
  %231 = icmp ult i32 %230, 63
  br i1 %231, label %lookup_desc.i197, label %skip_dtor.i196

lookup_desc.i197:                                 ; preds = %do_free.i193
  %idx.i198 = zext nneg i32 %tid.i195 to i64
  %slot.i199 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i198
  %desc.i200 = load ptr, ptr %slot.i199, align 8
  %232 = icmp eq ptr %desc.i200, null
  br i1 %232, label %skip_dtor.i196, label %read_dtor.i201

read_dtor.i201:                                   ; preds = %lookup_desc.i197
  %dtorp.i202 = getelementptr inbounds nuw i8, ptr %desc.i200, i64 16
  %dtor.i203 = load ptr, ptr %dtorp.i202, align 8
  %233 = icmp eq ptr %dtor.i203, null
  br i1 %233, label %skip_dtor.i196, label %call_dtor.i204

call_dtor.i204:                                   ; preds = %read_dtor.i201
  tail call void %dtor.i203(ptr nonnull %219)
  br label %skip_dtor.i196

skip_dtor.i196:                                   ; preds = %call_dtor.i204, %read_dtor.i201, %lookup_desc.i197, %do_free.i193
  tail call void @bucle_pool_free(ptr %hdr.i190)
  br label %bucle_arc_release.exit205

bucle_arc_release.exit205:                        ; preds = %oom.ok21, %skip_dtor.i196
  %hdr.i207 = getelementptr i8, ptr %209, i64 -16
  %rc.i208 = load i64, ptr %hdr.i207, align 4
  %rc1.i209 = add i64 %rc.i208, -1
  store i64 %rc1.i209, ptr %hdr.i207, align 4
  %234 = icmp eq i64 %rc1.i209, 0
  br i1 %234, label %do_free.i210, label %bucle_arc_release.exit222

do_free.i210:                                     ; preds = %bucle_arc_release.exit205
  %tidp.i211 = getelementptr i8, ptr %209, i64 -8
  %tid.i212 = load i32, ptr %tidp.i211, align 4
  %235 = add i32 %tid.i212, -1
  %236 = icmp ult i32 %235, 63
  br i1 %236, label %lookup_desc.i214, label %skip_dtor.i213

lookup_desc.i214:                                 ; preds = %do_free.i210
  %idx.i215 = zext nneg i32 %tid.i212 to i64
  %slot.i216 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i215
  %desc.i217 = load ptr, ptr %slot.i216, align 8
  %237 = icmp eq ptr %desc.i217, null
  br i1 %237, label %skip_dtor.i213, label %read_dtor.i218

read_dtor.i218:                                   ; preds = %lookup_desc.i214
  %dtorp.i219 = getelementptr inbounds nuw i8, ptr %desc.i217, i64 16
  %dtor.i220 = load ptr, ptr %dtorp.i219, align 8
  %238 = icmp eq ptr %dtor.i220, null
  br i1 %238, label %skip_dtor.i213, label %call_dtor.i221

call_dtor.i221:                                   ; preds = %read_dtor.i218
  tail call void %dtor.i220(ptr nonnull %209)
  br label %skip_dtor.i213

skip_dtor.i213:                                   ; preds = %call_dtor.i221, %read_dtor.i218, %lookup_desc.i214, %do_free.i210
  tail call void @bucle_pool_free(ptr %hdr.i207)
  br label %bucle_arc_release.exit222

bucle_arc_release.exit222:                        ; preds = %bucle_arc_release.exit205, %skip_dtor.i213
  %239 = load ptr, ptr @__bucle.src.1.b, align 8
  tail call void @bucle_pool_free(ptr %239)
  %240 = load ptr, ptr @__bucle.src.1.a, align 8
  tail call void @bucle_pool_free(ptr %240)
  store ptr null, ptr @__bucle.src.1.s, align 8
  %241 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 8)
  %242 = getelementptr inbounds nuw i8, ptr %241, i64 16
  %243 = load ptr, ptr %242, align 8, !tbaa !16
  store i64 7811896114087224691, ptr %243, align 1
  %244 = load ptr, ptr %242, align 8, !tbaa !16
  %245 = getelementptr inbounds nuw i8, ptr %244, i64 8
  store i8 0, ptr %245, align 1, !tbaa !21
  store i64 8, ptr %241, align 8, !tbaa !22
  %246 = load ptr, ptr %242, align 8, !tbaa !16
  %247 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.20, ptr noundef %246) #23
  %putchar.i223 = tail call i32 @putchar(i32 10)
  %hdr.i225 = getelementptr i8, ptr %241, i64 -16
  %rc.i226 = load i64, ptr %hdr.i225, align 8
  %rc1.i227 = add i64 %rc.i226, -1
  store i64 %rc1.i227, ptr %hdr.i225, align 8
  %248 = icmp eq i64 %rc1.i227, 0
  br i1 %248, label %do_free.i228, label %bucle_arc_release.exit240

do_free.i228:                                     ; preds = %bucle_arc_release.exit222
  %tidp.i229 = getelementptr i8, ptr %241, i64 -8
  %tid.i230 = load i32, ptr %tidp.i229, align 4
  %249 = add i32 %tid.i230, -1
  %250 = icmp ult i32 %249, 63
  br i1 %250, label %lookup_desc.i232, label %skip_dtor.i231

lookup_desc.i232:                                 ; preds = %do_free.i228
  %idx.i233 = zext nneg i32 %tid.i230 to i64
  %slot.i234 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i233
  %desc.i235 = load ptr, ptr %slot.i234, align 8
  %251 = icmp eq ptr %desc.i235, null
  br i1 %251, label %skip_dtor.i231, label %read_dtor.i236

read_dtor.i236:                                   ; preds = %lookup_desc.i232
  %dtorp.i237 = getelementptr inbounds nuw i8, ptr %desc.i235, i64 16
  %dtor.i238 = load ptr, ptr %dtorp.i237, align 8
  %252 = icmp eq ptr %dtor.i238, null
  br i1 %252, label %skip_dtor.i231, label %call_dtor.i239

call_dtor.i239:                                   ; preds = %read_dtor.i236
  tail call void %dtor.i238(ptr nonnull %241)
  br label %skip_dtor.i231

skip_dtor.i231:                                   ; preds = %call_dtor.i239, %read_dtor.i236, %lookup_desc.i232, %do_free.i228
  tail call void @bucle_pool_free(ptr %hdr.i225)
  br label %bucle_arc_release.exit240

bucle_arc_release.exit240:                        ; preds = %bucle_arc_release.exit222, %skip_dtor.i231
  %253 = tail call dereferenceable_or_null(8) ptr @bucle_pool_malloc(i64 8)
  %254 = icmp eq ptr %253, null
  br i1 %254, label %oom.err24, label %oom.ok25

oom.err24:                                        ; preds = %bucle_arc_release.exit240
  tail call void @bucle_rt_out_of_memory(ptr nonnull @.str.lit.43)
  unreachable

oom.ok25:                                         ; preds = %bucle_arc_release.exit240
  store ptr %253, ptr @__bucle.src.1.i, align 8
  store i64 42, ptr %253, align 4
  %255 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 4)
  %256 = getelementptr inbounds nuw i8, ptr %255, i64 16
  %257 = load ptr, ptr %256, align 8, !tbaa !16
  store i32 544501353, ptr %257, align 1
  %258 = load ptr, ptr %256, align 8, !tbaa !16
  %259 = getelementptr inbounds nuw i8, ptr %258, i64 4
  store i8 0, ptr %259, align 1, !tbaa !21
  store i64 4, ptr %255, align 8, !tbaa !22
  %260 = load ptr, ptr %256, align 8, !tbaa !16
  %261 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.20, ptr noundef %260) #23
  %262 = load ptr, ptr @__bucle.src.1.i, align 8
  %263 = load i64, ptr %262, align 4
  %264 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %263)
  %putchar.i241 = tail call i32 @putchar(i32 10)
  %hdr.i243 = getelementptr i8, ptr %255, i64 -16
  %rc.i244 = load i64, ptr %hdr.i243, align 8
  %rc1.i245 = add i64 %rc.i244, -1
  store i64 %rc1.i245, ptr %hdr.i243, align 8
  %265 = icmp eq i64 %rc1.i245, 0
  br i1 %265, label %do_free.i246, label %bucle_arc_release.exit258

do_free.i246:                                     ; preds = %oom.ok25
  %tidp.i247 = getelementptr i8, ptr %255, i64 -8
  %tid.i248 = load i32, ptr %tidp.i247, align 4
  %266 = add i32 %tid.i248, -1
  %267 = icmp ult i32 %266, 63
  br i1 %267, label %lookup_desc.i250, label %skip_dtor.i249

lookup_desc.i250:                                 ; preds = %do_free.i246
  %idx.i251 = zext nneg i32 %tid.i248 to i64
  %slot.i252 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i251
  %desc.i253 = load ptr, ptr %slot.i252, align 8
  %268 = icmp eq ptr %desc.i253, null
  br i1 %268, label %skip_dtor.i249, label %read_dtor.i254

read_dtor.i254:                                   ; preds = %lookup_desc.i250
  %dtorp.i255 = getelementptr inbounds nuw i8, ptr %desc.i253, i64 16
  %dtor.i256 = load ptr, ptr %dtorp.i255, align 8
  %269 = icmp eq ptr %dtor.i256, null
  br i1 %269, label %skip_dtor.i249, label %call_dtor.i257

call_dtor.i257:                                   ; preds = %read_dtor.i254
  tail call void %dtor.i256(ptr nonnull %255)
  br label %skip_dtor.i249

skip_dtor.i249:                                   ; preds = %call_dtor.i257, %read_dtor.i254, %lookup_desc.i250, %do_free.i246
  tail call void @bucle_pool_free(ptr %hdr.i243)
  br label %bucle_arc_release.exit258

bucle_arc_release.exit258:                        ; preds = %oom.ok25, %skip_dtor.i249
  %270 = load ptr, ptr @__bucle.src.1.i, align 8
  tail call void @bucle_pool_free(ptr %270)
  %271 = tail call dereferenceable_or_null(16) ptr @bucle_pool_malloc(i64 16)
  %272 = icmp eq ptr %271, null
  br i1 %272, label %oom.err26, label %oom.ok27

oom.err26:                                        ; preds = %bucle_arc_release.exit258
  tail call void @bucle_rt_out_of_memory(ptr nonnull @.str.lit.43)
  unreachable

oom.ok27:                                         ; preds = %bucle_arc_release.exit258
  store ptr %271, ptr @__bucle.src.3.twb, align 8
  store i64 5, ptr %271, align 4
  %273 = getelementptr inbounds nuw i8, ptr %271, i64 8
  store ptr null, ptr %273, align 8
  store ptr %271, ptr @__bucle.src.3.twa, align 8
  %274 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 5)
  %275 = getelementptr inbounds nuw i8, ptr %274, i64 16
  %276 = load ptr, ptr %275, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(5) %276, ptr noundef nonnull align 1 dereferenceable(5) @.str.lit.313, i64 5, i1 false)
  %277 = load ptr, ptr %275, align 8, !tbaa !16
  %278 = getelementptr inbounds nuw i8, ptr %277, i64 5
  store i8 0, ptr %278, align 1, !tbaa !21
  store i64 5, ptr %274, align 8, !tbaa !22
  %279 = load ptr, ptr %275, align 8, !tbaa !16
  %280 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.20, ptr noundef %279) #23
  %281 = load ptr, ptr @__bucle.src.3.twa, align 8
  %282 = load i64, ptr %281, align 4
  %283 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %282)
  %putchar.i259 = tail call i32 @putchar(i32 10)
  %hdr.i261 = getelementptr i8, ptr %274, i64 -16
  %rc.i262 = load i64, ptr %hdr.i261, align 8
  %rc1.i263 = add i64 %rc.i262, -1
  store i64 %rc1.i263, ptr %hdr.i261, align 8
  %284 = icmp eq i64 %rc1.i263, 0
  br i1 %284, label %do_free.i264, label %oom.ok1.i

do_free.i264:                                     ; preds = %oom.ok27
  %tidp.i265 = getelementptr i8, ptr %274, i64 -8
  %tid.i266 = load i32, ptr %tidp.i265, align 4
  %285 = add i32 %tid.i266, -1
  %286 = icmp ult i32 %285, 63
  br i1 %286, label %lookup_desc.i268, label %skip_dtor.i267

lookup_desc.i268:                                 ; preds = %do_free.i264
  %idx.i269 = zext nneg i32 %tid.i266 to i64
  %slot.i270 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i269
  %desc.i271 = load ptr, ptr %slot.i270, align 8
  %287 = icmp eq ptr %desc.i271, null
  br i1 %287, label %skip_dtor.i267, label %read_dtor.i272

read_dtor.i272:                                   ; preds = %lookup_desc.i268
  %dtorp.i273 = getelementptr inbounds nuw i8, ptr %desc.i271, i64 16
  %dtor.i274 = load ptr, ptr %dtorp.i273, align 8
  %288 = icmp eq ptr %dtor.i274, null
  br i1 %288, label %skip_dtor.i267, label %call_dtor.i275

call_dtor.i275:                                   ; preds = %read_dtor.i272
  tail call void %dtor.i274(ptr nonnull %274)
  br label %skip_dtor.i267

skip_dtor.i267:                                   ; preds = %call_dtor.i275, %read_dtor.i272, %lookup_desc.i268, %do_free.i264
  tail call void @bucle_pool_free(ptr %hdr.i261)
  br label %oom.ok1.i

oom.ok1.i:                                        ; preds = %skip_dtor.i267, %oom.ok27
  %289 = load ptr, ptr @__bucle.src.3.twb, align 8
  tail call void @bucle_pool_free(ptr %289)
  %290 = tail call dereferenceable_or_null(16) ptr @bucle_pool_malloc(i64 16)
  %291 = icmp eq ptr %290, null
  br i1 %291, label %oom.err2.i, label %bucle_arc_release.exit.i

oom.err2.i:                                       ; preds = %oom.ok1.i
  tail call void @bucle_rt_out_of_memory(ptr nonnull @.str.lit.43)
  unreachable

bucle_arc_release.exit.i:                         ; preds = %oom.ok1.i
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %290, i8 0, i64 16, i1 false)
  %292 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 5)
  %293 = getelementptr inbounds nuw i8, ptr %292, i64 16
  %294 = load ptr, ptr %293, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(5) %294, ptr noundef nonnull align 1 dereferenceable(5) @.str.lit.46, i64 5, i1 false)
  %295 = load ptr, ptr %293, align 8, !tbaa !16
  %296 = getelementptr inbounds nuw i8, ptr %295, i64 5
  store i8 0, ptr %296, align 1, !tbaa !21
  store i64 5, ptr %292, align 8, !tbaa !22
  %hdr.i.i = getelementptr i8, ptr %292, i64 -16
  %rc.i.i = load i64, ptr %hdr.i.i, align 8
  %297 = icmp eq i64 %rc.i.i, 0
  br i1 %297, label %do_free.i18.i, label %pascal_string_concat.exit.i

do_free.i18.i:                                    ; preds = %bucle_arc_release.exit.i
  %tidp.i19.i = getelementptr i8, ptr %292, i64 -8
  %tid.i20.i = load i32, ptr %tidp.i19.i, align 4
  %298 = add i32 %tid.i20.i, -1
  %299 = icmp ult i32 %298, 63
  br i1 %299, label %lookup_desc.i22.i, label %skip_dtor.i21.i

lookup_desc.i22.i:                                ; preds = %do_free.i18.i
  %idx.i23.i = zext nneg i32 %tid.i20.i to i64
  %slot.i24.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i23.i
  %desc.i25.i = load ptr, ptr %slot.i24.i, align 8
  %300 = icmp eq ptr %desc.i25.i, null
  br i1 %300, label %skip_dtor.i21.i, label %read_dtor.i26.i

read_dtor.i26.i:                                  ; preds = %lookup_desc.i22.i
  %dtorp.i27.i = getelementptr inbounds nuw i8, ptr %desc.i25.i, i64 16
  %dtor.i28.i = load ptr, ptr %dtorp.i27.i, align 8
  %301 = icmp eq ptr %dtor.i28.i, null
  br i1 %301, label %skip_dtor.i21.i, label %call_dtor.i29.i

call_dtor.i29.i:                                  ; preds = %read_dtor.i26.i
  tail call void %dtor.i28.i(ptr nonnull %292)
  br label %skip_dtor.i21.i

skip_dtor.i21.i:                                  ; preds = %call_dtor.i29.i, %read_dtor.i26.i, %lookup_desc.i22.i, %do_free.i18.i
  tail call void @bucle_pool_free(ptr %hdr.i.i)
  br label %pascal_string_concat.exit.i

pascal_string_concat.exit.i:                      ; preds = %skip_dtor.i21.i, %bucle_arc_release.exit.i
  %302 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %303 = getelementptr inbounds nuw i8, ptr %302, i64 16
  %304 = load ptr, ptr %303, align 8, !tbaa !16
  store i8 33, ptr %304, align 1
  %305 = load ptr, ptr %303, align 8, !tbaa !16
  %306 = getelementptr inbounds nuw i8, ptr %305, i64 1
  store i8 0, ptr %306, align 1, !tbaa !21
  store i64 1, ptr %302, align 8, !tbaa !22
  %307 = load i64, ptr %292, align 8, !tbaa !22
  %308 = add i64 %307, 1
  %309 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %308)
  %.phi.trans.insert.i = getelementptr inbounds nuw i8, ptr %309, i64 16
  %.pre.i = load ptr, ptr %.phi.trans.insert.i, align 8, !tbaa !16
  %310 = load ptr, ptr %293, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %.pre.i, ptr align 1 %310, i64 %307, i1 false)
  %311 = load ptr, ptr %.phi.trans.insert.i, align 8, !tbaa !16
  %312 = load ptr, ptr %303, align 8, !tbaa !16
  %313 = getelementptr inbounds i8, ptr %311, i64 %307
  %314 = load i8, ptr %312, align 1
  store i8 %314, ptr %313, align 1
  %315 = load ptr, ptr %.phi.trans.insert.i, align 8, !tbaa !16
  %316 = getelementptr inbounds i8, ptr %315, i64 %308
  store i8 0, ptr %316, align 1, !tbaa !21
  store i64 %308, ptr %309, align 8, !tbaa !22
  %hdr.i31.i = getelementptr i8, ptr %309, i64 -16
  %rc.i32.i = load i64, ptr %hdr.i31.i, align 8
  %317 = add i64 %rc.i32.i, 1
  store i64 %317, ptr %hdr.i31.i, align 8
  %318 = load ptr, ptr %290, align 8
  %319 = icmp eq ptr %318, null
  br i1 %319, label %bucle_arc_release.exit49.i, label %do_release.i33.i

do_release.i33.i:                                 ; preds = %pascal_string_concat.exit.i
  %hdr.i34.i = getelementptr i8, ptr %318, i64 -16
  %rc.i35.i = load i64, ptr %hdr.i34.i, align 4
  %rc1.i36.i = add i64 %rc.i35.i, -1
  store i64 %rc1.i36.i, ptr %hdr.i34.i, align 4
  %320 = icmp eq i64 %rc1.i36.i, 0
  br i1 %320, label %do_free.i37.i, label %bucle_arc_release.exit49.i

do_free.i37.i:                                    ; preds = %do_release.i33.i
  %tidp.i38.i = getelementptr i8, ptr %318, i64 -8
  %tid.i39.i = load i32, ptr %tidp.i38.i, align 4
  %321 = add i32 %tid.i39.i, -1
  %322 = icmp ult i32 %321, 63
  br i1 %322, label %lookup_desc.i41.i, label %skip_dtor.i40.i

lookup_desc.i41.i:                                ; preds = %do_free.i37.i
  %idx.i42.i = zext nneg i32 %tid.i39.i to i64
  %slot.i43.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i42.i
  %desc.i44.i = load ptr, ptr %slot.i43.i, align 8
  %323 = icmp eq ptr %desc.i44.i, null
  br i1 %323, label %skip_dtor.i40.i, label %read_dtor.i45.i

read_dtor.i45.i:                                  ; preds = %lookup_desc.i41.i
  %dtorp.i46.i = getelementptr inbounds nuw i8, ptr %desc.i44.i, i64 16
  %dtor.i47.i = load ptr, ptr %dtorp.i46.i, align 8
  %324 = icmp eq ptr %dtor.i47.i, null
  br i1 %324, label %skip_dtor.i40.i, label %call_dtor.i48.i

call_dtor.i48.i:                                  ; preds = %read_dtor.i45.i
  tail call void %dtor.i47.i(ptr nonnull %318)
  br label %skip_dtor.i40.i

skip_dtor.i40.i:                                  ; preds = %call_dtor.i48.i, %read_dtor.i45.i, %lookup_desc.i41.i, %do_free.i37.i
  tail call void @bucle_pool_free(ptr %hdr.i34.i)
  br label %bucle_arc_release.exit49.i

bucle_arc_release.exit49.i:                       ; preds = %skip_dtor.i40.i, %do_release.i33.i, %pascal_string_concat.exit.i
  store ptr %309, ptr %290, align 8
  %rc.i52.i = load i64, ptr %hdr.i31.i, align 4
  %rc1.i53.i = add i64 %rc.i52.i, -1
  store i64 %rc1.i53.i, ptr %hdr.i31.i, align 4
  %325 = icmp eq i64 %rc1.i53.i, 0
  br i1 %325, label %do_free.i54.i, label %bucle_arc_release.exit66.i

do_free.i54.i:                                    ; preds = %bucle_arc_release.exit49.i
  %tidp.i55.i = getelementptr i8, ptr %309, i64 -8
  %tid.i56.i = load i32, ptr %tidp.i55.i, align 4
  %326 = add i32 %tid.i56.i, -1
  %327 = icmp ult i32 %326, 63
  br i1 %327, label %lookup_desc.i58.i, label %skip_dtor.i57.i

lookup_desc.i58.i:                                ; preds = %do_free.i54.i
  %idx.i59.i = zext nneg i32 %tid.i56.i to i64
  %slot.i60.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i59.i
  %desc.i61.i = load ptr, ptr %slot.i60.i, align 8
  %328 = icmp eq ptr %desc.i61.i, null
  br i1 %328, label %skip_dtor.i57.i, label %read_dtor.i62.i

read_dtor.i62.i:                                  ; preds = %lookup_desc.i58.i
  %dtorp.i63.i = getelementptr inbounds nuw i8, ptr %desc.i61.i, i64 16
  %dtor.i64.i = load ptr, ptr %dtorp.i63.i, align 8
  %329 = icmp eq ptr %dtor.i64.i, null
  br i1 %329, label %skip_dtor.i57.i, label %call_dtor.i65.i

call_dtor.i65.i:                                  ; preds = %read_dtor.i62.i
  tail call void %dtor.i64.i(ptr nonnull %309)
  br label %skip_dtor.i57.i

skip_dtor.i57.i:                                  ; preds = %call_dtor.i65.i, %read_dtor.i62.i, %lookup_desc.i58.i, %do_free.i54.i
  tail call void @bucle_pool_free(ptr %hdr.i31.i)
  br label %bucle_arc_release.exit66.i

bucle_arc_release.exit66.i:                       ; preds = %skip_dtor.i57.i, %bucle_arc_release.exit49.i
  %hdr.i68.i = getelementptr i8, ptr %302, i64 -16
  %rc.i69.i = load i64, ptr %hdr.i68.i, align 4
  %rc1.i70.i = add i64 %rc.i69.i, -1
  store i64 %rc1.i70.i, ptr %hdr.i68.i, align 4
  %330 = icmp eq i64 %rc1.i70.i, 0
  br i1 %330, label %do_free.i71.i, label %write_cstr.exit.i

do_free.i71.i:                                    ; preds = %bucle_arc_release.exit66.i
  %tidp.i72.i = getelementptr i8, ptr %302, i64 -8
  %tid.i73.i = load i32, ptr %tidp.i72.i, align 4
  %331 = add i32 %tid.i73.i, -1
  %332 = icmp ult i32 %331, 63
  br i1 %332, label %lookup_desc.i75.i, label %skip_dtor.i74.i

lookup_desc.i75.i:                                ; preds = %do_free.i71.i
  %idx.i76.i = zext nneg i32 %tid.i73.i to i64
  %slot.i77.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i76.i
  %desc.i78.i = load ptr, ptr %slot.i77.i, align 8
  %333 = icmp eq ptr %desc.i78.i, null
  br i1 %333, label %skip_dtor.i74.i, label %read_dtor.i79.i

read_dtor.i79.i:                                  ; preds = %lookup_desc.i75.i
  %dtorp.i80.i = getelementptr inbounds nuw i8, ptr %desc.i78.i, i64 16
  %dtor.i81.i = load ptr, ptr %dtorp.i80.i, align 8
  %334 = icmp eq ptr %dtor.i81.i, null
  br i1 %334, label %skip_dtor.i74.i, label %call_dtor.i82.i

call_dtor.i82.i:                                  ; preds = %read_dtor.i79.i
  tail call void %dtor.i81.i(ptr nonnull %302)
  br label %skip_dtor.i74.i

skip_dtor.i74.i:                                  ; preds = %call_dtor.i82.i, %read_dtor.i79.i, %lookup_desc.i75.i, %do_free.i71.i
  tail call void @bucle_pool_free(ptr %hdr.i68.i)
  br label %write_cstr.exit.i

write_cstr.exit.i:                                ; preds = %skip_dtor.i74.i, %bucle_arc_release.exit66.i
  %335 = getelementptr inbounds nuw i8, ptr %290, i64 8
  store ptr null, ptr %335, align 8
  %336 = load ptr, ptr %293, align 8, !tbaa !16
  %337 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.20, ptr noundef %336) #23
  %338 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %339 = getelementptr inbounds nuw i8, ptr %338, i64 16
  %340 = load ptr, ptr %339, align 8, !tbaa !16
  store i8 32, ptr %340, align 1
  %341 = load ptr, ptr %339, align 8, !tbaa !16
  %342 = getelementptr inbounds nuw i8, ptr %341, i64 1
  store i8 0, ptr %342, align 1, !tbaa !21
  store i64 1, ptr %338, align 8, !tbaa !22
  %343 = load ptr, ptr %339, align 8, !tbaa !16
  %344 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.20, ptr noundef %343) #23
  %345 = load ptr, ptr %290, align 8
  %346 = icmp eq ptr %345, null
  br i1 %346, label %write_cstr.exit84.i, label %347

347:                                              ; preds = %write_cstr.exit.i
  %348 = getelementptr inbounds nuw i8, ptr %345, i64 16
  %349 = load ptr, ptr %348, align 8, !tbaa !16
  br label %write_cstr.exit84.i

write_cstr.exit84.i:                              ; preds = %347, %write_cstr.exit.i
  %350 = phi ptr [ %349, %347 ], [ @kPascalEmptyStringData, %write_cstr.exit.i ]
  %351 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.20, ptr noundef %350) #23
  %putchar.i.i = tail call i32 @putchar(i32 10)
  %hdr.i86.i = getelementptr i8, ptr %338, i64 -16
  %rc.i87.i = load i64, ptr %hdr.i86.i, align 4
  %rc1.i88.i = add i64 %rc.i87.i, -1
  store i64 %rc1.i88.i, ptr %hdr.i86.i, align 4
  %352 = icmp eq i64 %rc1.i88.i, 0
  br i1 %352, label %do_free.i89.i, label %bucle_arc_release.exit101.i

do_free.i89.i:                                    ; preds = %write_cstr.exit84.i
  %tidp.i90.i = getelementptr i8, ptr %338, i64 -8
  %tid.i91.i = load i32, ptr %tidp.i90.i, align 4
  %353 = add i32 %tid.i91.i, -1
  %354 = icmp ult i32 %353, 63
  br i1 %354, label %lookup_desc.i93.i, label %skip_dtor.i92.i

lookup_desc.i93.i:                                ; preds = %do_free.i89.i
  %idx.i94.i = zext nneg i32 %tid.i91.i to i64
  %slot.i95.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i94.i
  %desc.i96.i = load ptr, ptr %slot.i95.i, align 8
  %355 = icmp eq ptr %desc.i96.i, null
  br i1 %355, label %skip_dtor.i92.i, label %read_dtor.i97.i

read_dtor.i97.i:                                  ; preds = %lookup_desc.i93.i
  %dtorp.i98.i = getelementptr inbounds nuw i8, ptr %desc.i96.i, i64 16
  %dtor.i99.i = load ptr, ptr %dtorp.i98.i, align 8
  %356 = icmp eq ptr %dtor.i99.i, null
  br i1 %356, label %skip_dtor.i92.i, label %call_dtor.i100.i

call_dtor.i100.i:                                 ; preds = %read_dtor.i97.i
  tail call void %dtor.i99.i(ptr nonnull %338)
  br label %skip_dtor.i92.i

skip_dtor.i92.i:                                  ; preds = %call_dtor.i100.i, %read_dtor.i97.i, %lookup_desc.i93.i, %do_free.i89.i
  tail call void @bucle_pool_free(ptr %hdr.i86.i)
  br label %bucle_arc_release.exit101.i

bucle_arc_release.exit101.i:                      ; preds = %skip_dtor.i92.i, %write_cstr.exit84.i
  %357 = load ptr, ptr %290, align 8
  %358 = icmp eq ptr %357, null
  br i1 %358, label %do_release.i119.i, label %do_release.i102.i

do_release.i102.i:                                ; preds = %bucle_arc_release.exit101.i
  %hdr.i103.i = getelementptr i8, ptr %357, i64 -16
  %rc.i104.i = load i64, ptr %hdr.i103.i, align 4
  %rc1.i105.i = add i64 %rc.i104.i, -1
  store i64 %rc1.i105.i, ptr %hdr.i103.i, align 4
  %359 = icmp eq i64 %rc1.i105.i, 0
  br i1 %359, label %do_free.i106.i, label %do_release.i119.i

do_free.i106.i:                                   ; preds = %do_release.i102.i
  %tidp.i107.i = getelementptr i8, ptr %357, i64 -8
  %tid.i108.i = load i32, ptr %tidp.i107.i, align 4
  %360 = add i32 %tid.i108.i, -1
  %361 = icmp ult i32 %360, 63
  br i1 %361, label %lookup_desc.i110.i, label %skip_dtor.i109.i

lookup_desc.i110.i:                               ; preds = %do_free.i106.i
  %idx.i111.i = zext nneg i32 %tid.i108.i to i64
  %slot.i112.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i111.i
  %desc.i113.i = load ptr, ptr %slot.i112.i, align 8
  %362 = icmp eq ptr %desc.i113.i, null
  br i1 %362, label %skip_dtor.i109.i, label %read_dtor.i114.i

read_dtor.i114.i:                                 ; preds = %lookup_desc.i110.i
  %dtorp.i115.i = getelementptr inbounds nuw i8, ptr %desc.i113.i, i64 16
  %dtor.i116.i = load ptr, ptr %dtorp.i115.i, align 8
  %363 = icmp eq ptr %dtor.i116.i, null
  br i1 %363, label %skip_dtor.i109.i, label %call_dtor.i117.i

call_dtor.i117.i:                                 ; preds = %read_dtor.i114.i
  tail call void %dtor.i116.i(ptr nonnull %357)
  br label %skip_dtor.i109.i

skip_dtor.i109.i:                                 ; preds = %call_dtor.i117.i, %read_dtor.i114.i, %lookup_desc.i110.i, %do_free.i106.i
  tail call void @bucle_pool_free(ptr %hdr.i103.i)
  br label %do_release.i119.i

do_release.i119.i:                                ; preds = %bucle_arc_release.exit101.i, %do_release.i102.i, %skip_dtor.i109.i
  tail call void @bucle_pool_free(ptr nonnull %290)
  %rc.i121.i = load i64, ptr %hdr.i.i, align 4
  %rc1.i122.i = add i64 %rc.i121.i, -1
  store i64 %rc1.i122.i, ptr %hdr.i.i, align 4
  %364 = icmp eq i64 %rc1.i122.i, 0
  br i1 %364, label %do_free.i123.i, label %__bucle.src.5.local.exit

do_free.i123.i:                                   ; preds = %do_release.i119.i
  %tidp.i124.i = getelementptr i8, ptr %292, i64 -8
  %tid.i125.i = load i32, ptr %tidp.i124.i, align 4
  %365 = add i32 %tid.i125.i, -1
  %366 = icmp ult i32 %365, 63
  br i1 %366, label %lookup_desc.i127.i, label %skip_dtor.i126.i

lookup_desc.i127.i:                               ; preds = %do_free.i123.i
  %idx.i128.i = zext nneg i32 %tid.i125.i to i64
  %slot.i129.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i128.i
  %desc.i130.i = load ptr, ptr %slot.i129.i, align 8
  %367 = icmp eq ptr %desc.i130.i, null
  br i1 %367, label %skip_dtor.i126.i, label %read_dtor.i131.i

read_dtor.i131.i:                                 ; preds = %lookup_desc.i127.i
  %dtorp.i132.i = getelementptr inbounds nuw i8, ptr %desc.i130.i, i64 16
  %dtor.i133.i = load ptr, ptr %dtorp.i132.i, align 8
  %368 = icmp eq ptr %dtor.i133.i, null
  br i1 %368, label %skip_dtor.i126.i, label %call_dtor.i134.i

call_dtor.i134.i:                                 ; preds = %read_dtor.i131.i
  tail call void %dtor.i133.i(ptr nonnull %292)
  br label %skip_dtor.i126.i

skip_dtor.i126.i:                                 ; preds = %call_dtor.i134.i, %read_dtor.i131.i, %lookup_desc.i127.i, %do_free.i123.i
  tail call void @bucle_pool_free(ptr %hdr.i.i)
  br label %__bucle.src.5.local.exit

__bucle.src.5.local.exit:                         ; preds = %do_release.i119.i, %skip_dtor.i126.i
  ret i32 0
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
attributes #5 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" }
attributes #6 = { mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #7 = { nofree nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #8 = { mustprogress nofree nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #9 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #10 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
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
