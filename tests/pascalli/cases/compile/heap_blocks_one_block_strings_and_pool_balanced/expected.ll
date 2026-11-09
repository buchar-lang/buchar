; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@__bucle.src.1.s = local_unnamed_addr global ptr null
@__bucle.src.5.saved = local_unnamed_addr global ptr null
@__bucle.src.4.part = local_unnamed_addr global ptr null
@__bucle.src.6.digits = local_unnamed_addr global ptr null
@__bucle.src.4.held = local_unnamed_addr global ptr null
@__bucle.src.1.p = local_unnamed_addr global ptr null
@__bucle.src.1.q = local_unnamed_addr global ptr null
@__bucle.src.1.i = local_unnamed_addr global i64 0
@__bucle.src.5.round = local_unnamed_addr global i64 0
@__bucle.src.5.total = local_unnamed_addr global i64 0
@.str.lit.11 = private unnamed_addr constant [4 x i8] c"abc\00", align 1
@.str.lit.58 = private unnamed_addr constant [11 x i8] c"0123456789\00", align 1
@.str.lit.124 = private unnamed_addr constant [6 x i8] c"node-\00", align 1
@.str.lit.146 = private unnamed_addr constant [4 x i8] c"new\00", align 1
@kPascalStringTypeId = internal unnamed_addr global i32 0, align 4
@kPascalStringDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str, i64 24, ptr @pascal_string_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str = private unnamed_addr constant [7 x i8] c"string\00", align 1
@.str.1 = private unnamed_addr constant [14 x i8] c"string.insert\00", align 1
@kPascalEmptyStringData = internal global [1 x i8] zeroinitializer, align 1
@.str.23 = private unnamed_addr constant [14 x i8] c"string.concat\00", align 1
@.str.1.24 = private unnamed_addr constant [1 x i8] zeroinitializer, align 1
@.str.30 = private unnamed_addr constant [34 x i8] c"runtime error: out of memory in '\00", align 1
@.str.3.33 = private unnamed_addr constant [15 x i8] c"' cannot hold \00", align 1
@.fmt.i64 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat
@.bucle_arc_site = private unnamed_addr constant [18 x i8] c"ARC type registry\00", align 1
@pool_current_page = internal unnamed_addr global [17 x ptr] zeroinitializer, align 16
@.str.41 = private unnamed_addr constant [5 x i8] c"free\00", align 1
@pool_empty_count = internal unnamed_addr global i32 0, align 4
@pool_empty_pages = internal unnamed_addr global ptr null, align 8
@.str.1.42 = private unnamed_addr constant [8 x i8] c"realloc\00", align 1
@pool_partial_pages = internal unnamed_addr global [17 x ptr] zeroinitializer, align 16
@.str.2.43 = private unnamed_addr constant [17 x i8] c"runtime error: '\00", align 1
@.str.4.45 = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@str = private unnamed_addr constant [2 x i8] c"'\00", align 1
@str.54 = private unnamed_addr constant [10 x i8] c" elements\00", align 1
@str.55 = private unnamed_addr constant [52 x i8] c"' of a block the program allocator did not allocate\00", align 1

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
  %6 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 3)
  %7 = getelementptr inbounds nuw i8, ptr %6, i64 16
  %8 = load ptr, ptr %7, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(3) %8, ptr noundef nonnull align 1 dereferenceable(3) @.str.lit.11, i64 3, i1 false)
  %9 = load ptr, ptr %7, align 8, !tbaa !18
  %10 = getelementptr inbounds nuw i8, ptr %9, i64 3
  store i8 0, ptr %10, align 1, !tbaa !23
  store i64 3, ptr %6, align 8, !tbaa !24
  %hdr.i = getelementptr i8, ptr %6, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 8
  %11 = add i64 %rc.i, 1
  store i64 %11, ptr %hdr.i, align 8
  %12 = load ptr, ptr @__bucle.src.1.s, align 8
  %13 = icmp eq ptr %12, null
  br i1 %13, label %bucle_arc_release.exit, label %do_release.i

do_release.i:                                     ; preds = %pascal_strings_init.exit
  %hdr.i11 = getelementptr i8, ptr %12, i64 -16
  %rc.i12 = load i64, ptr %hdr.i11, align 4
  %rc1.i = add i64 %rc.i12, -1
  store i64 %rc1.i, ptr %hdr.i11, align 4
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
  tail call void @bucle_pool_free(ptr %hdr.i11)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %pascal_strings_init.exit, %do_release.i, %skip_dtor.i
  store ptr %6, ptr @__bucle.src.1.s, align 8
  %rc.i15 = load i64, ptr %hdr.i, align 4
  %rc1.i16 = add i64 %rc.i15, -1
  store i64 %rc1.i16, ptr %hdr.i, align 4
  %19 = icmp eq i64 %rc1.i16, 0
  br i1 %19, label %do_free.i17, label %bucle_arc_release.exit29

do_free.i17:                                      ; preds = %bucle_arc_release.exit
  %tidp.i18 = getelementptr i8, ptr %6, i64 -8
  %tid.i19 = load i32, ptr %tidp.i18, align 4
  %20 = add i32 %tid.i19, -1
  %21 = icmp ult i32 %20, 63
  br i1 %21, label %lookup_desc.i21, label %skip_dtor.i20

lookup_desc.i21:                                  ; preds = %do_free.i17
  %idx.i22 = zext nneg i32 %tid.i19 to i64
  %slot.i23 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i22
  %desc.i24 = load ptr, ptr %slot.i23, align 8
  %22 = icmp eq ptr %desc.i24, null
  br i1 %22, label %skip_dtor.i20, label %read_dtor.i25

read_dtor.i25:                                    ; preds = %lookup_desc.i21
  %dtorp.i26 = getelementptr inbounds nuw i8, ptr %desc.i24, i64 16
  %dtor.i27 = load ptr, ptr %dtorp.i26, align 8
  %23 = icmp eq ptr %dtor.i27, null
  br i1 %23, label %skip_dtor.i20, label %call_dtor.i28

call_dtor.i28:                                    ; preds = %read_dtor.i25
  tail call void %dtor.i27(ptr nonnull %6)
  br label %skip_dtor.i20

skip_dtor.i20:                                    ; preds = %call_dtor.i28, %read_dtor.i25, %lookup_desc.i21, %do_free.i17
  tail call void @bucle_pool_free(ptr %hdr.i)
  br label %bucle_arc_release.exit29

bucle_arc_release.exit29:                         ; preds = %bucle_arc_release.exit, %skip_dtor.i20
  %24 = load ptr, ptr @__bucle.src.1.s, align 8
  %25 = icmp eq ptr %24, null
  br i1 %25, label %bucle_arc_retain.exit, label %do_retain.i

do_retain.i:                                      ; preds = %bucle_arc_release.exit29
  %hdr.i30 = getelementptr i8, ptr %24, i64 -16
  %rc.i31 = load i64, ptr %hdr.i30, align 4
  %26 = add i64 %rc.i31, 1
  store i64 %26, ptr %hdr.i30, align 4
  br label %bucle_arc_retain.exit

bucle_arc_retain.exit:                            ; preds = %bucle_arc_release.exit29, %do_retain.i
  %27 = load ptr, ptr @__bucle.src.5.saved, align 8
  %28 = icmp eq ptr %27, null
  br i1 %28, label %bucle_arc_release.exit48, label %do_release.i32

do_release.i32:                                   ; preds = %bucle_arc_retain.exit
  %hdr.i33 = getelementptr i8, ptr %27, i64 -16
  %rc.i34 = load i64, ptr %hdr.i33, align 4
  %rc1.i35 = add i64 %rc.i34, -1
  store i64 %rc1.i35, ptr %hdr.i33, align 4
  %29 = icmp eq i64 %rc1.i35, 0
  br i1 %29, label %do_free.i36, label %bucle_arc_release.exit48

do_free.i36:                                      ; preds = %do_release.i32
  %tidp.i37 = getelementptr i8, ptr %27, i64 -8
  %tid.i38 = load i32, ptr %tidp.i37, align 4
  %30 = add i32 %tid.i38, -1
  %31 = icmp ult i32 %30, 63
  br i1 %31, label %lookup_desc.i40, label %skip_dtor.i39

lookup_desc.i40:                                  ; preds = %do_free.i36
  %idx.i41 = zext nneg i32 %tid.i38 to i64
  %slot.i42 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i41
  %desc.i43 = load ptr, ptr %slot.i42, align 8
  %32 = icmp eq ptr %desc.i43, null
  br i1 %32, label %skip_dtor.i39, label %read_dtor.i44

read_dtor.i44:                                    ; preds = %lookup_desc.i40
  %dtorp.i45 = getelementptr inbounds nuw i8, ptr %desc.i43, i64 16
  %dtor.i46 = load ptr, ptr %dtorp.i45, align 8
  %33 = icmp eq ptr %dtor.i46, null
  br i1 %33, label %skip_dtor.i39, label %call_dtor.i47

call_dtor.i47:                                    ; preds = %read_dtor.i44
  tail call void %dtor.i46(ptr nonnull %27)
  br label %skip_dtor.i39

skip_dtor.i39:                                    ; preds = %call_dtor.i47, %read_dtor.i44, %lookup_desc.i40, %do_free.i36
  tail call void @bucle_pool_free(ptr %hdr.i33)
  br label %bucle_arc_release.exit48

bucle_arc_release.exit48:                         ; preds = %bucle_arc_retain.exit, %do_release.i32, %skip_dtor.i39
  store ptr %24, ptr @__bucle.src.5.saved, align 8
  store i64 1, ptr @__bucle.src.1.i, align 8
  br label %for.body1

for.body1:                                        ; preds = %bucle_arc_release.exit48, %bucle_arc_release.exit67
  %34 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 2)
  %35 = getelementptr inbounds nuw i8, ptr %34, i64 16
  %36 = load ptr, ptr %35, align 8, !tbaa !18
  store i16 31096, ptr %36, align 1
  %37 = load ptr, ptr %35, align 8, !tbaa !18
  %38 = getelementptr inbounds nuw i8, ptr %37, i64 2
  store i8 0, ptr %38, align 1, !tbaa !23
  store i64 2, ptr %34, align 8, !tbaa !24
  %39 = load ptr, ptr @__bucle.src.1.s, align 8
  %40 = tail call ptr @pascal_string_ensure(ptr %39)
  %hdr.i.i = getelementptr i8, ptr %40, i64 -16
  %41 = load i64, ptr %hdr.i.i, align 4
  %42 = icmp eq i64 %41, 1
  br i1 %42, label %bucle_string_arc_unique.exit, label %do_release.i.i

do_release.i.i:                                   ; preds = %for.body1
  %43 = getelementptr inbounds nuw i8, ptr %40, i64 16
  %44 = load ptr, ptr %43, align 8, !tbaa !18
  %45 = load i64, ptr %40, align 8, !tbaa !24
  %46 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %45)
  %47 = getelementptr inbounds nuw i8, ptr %46, i64 16
  %48 = load ptr, ptr %47, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %48, ptr readonly align 1 %44, i64 %45, i1 false)
  %49 = load ptr, ptr %47, align 8, !tbaa !18
  %50 = getelementptr inbounds i8, ptr %49, i64 %45
  store i8 0, ptr %50, align 1, !tbaa !23
  store i64 %45, ptr %46, align 8, !tbaa !24
  %rc.i.i = load i64, ptr %hdr.i.i, align 8
  %rc1.i.i = add i64 %rc.i.i, -1
  store i64 %rc1.i.i, ptr %hdr.i.i, align 8
  %51 = icmp eq i64 %rc1.i.i, 0
  br i1 %51, label %do_free.i.i, label %bucle_string_arc_unique.exit

do_free.i.i:                                      ; preds = %do_release.i.i
  %tidp.i.i = getelementptr i8, ptr %40, i64 -8
  %tid.i.i = load i32, ptr %tidp.i.i, align 4
  %52 = add i32 %tid.i.i, -1
  %53 = icmp ult i32 %52, 63
  br i1 %53, label %lookup_desc.i.i, label %skip_dtor.i.i

lookup_desc.i.i:                                  ; preds = %do_free.i.i
  %idx.i.i49 = zext nneg i32 %tid.i.i to i64
  %slot.i.i50 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i49
  %desc.i.i = load ptr, ptr %slot.i.i50, align 8
  %54 = icmp eq ptr %desc.i.i, null
  br i1 %54, label %skip_dtor.i.i, label %read_dtor.i.i

read_dtor.i.i:                                    ; preds = %lookup_desc.i.i
  %dtorp.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i, i64 16
  %dtor.i.i = load ptr, ptr %dtorp.i.i, align 8
  %55 = icmp eq ptr %dtor.i.i, null
  br i1 %55, label %skip_dtor.i.i, label %call_dtor.i.i

call_dtor.i.i:                                    ; preds = %read_dtor.i.i
  tail call void %dtor.i.i(ptr nonnull %40) #30
  br label %skip_dtor.i.i

skip_dtor.i.i:                                    ; preds = %call_dtor.i.i, %read_dtor.i.i, %lookup_desc.i.i, %do_free.i.i
  tail call void @bucle_pool_free(ptr %hdr.i.i)
  br label %bucle_string_arc_unique.exit

bucle_string_arc_unique.exit:                     ; preds = %for.body1, %do_release.i.i, %skip_dtor.i.i
  %56 = phi ptr [ %46, %skip_dtor.i.i ], [ %40, %for.body1 ], [ %46, %do_release.i.i ]
  store ptr %56, ptr @__bucle.src.1.s, align 8
  tail call void @pascal_string_insert(ptr nonnull %34, ptr nonnull %56, i64 2)
  %hdr.i52 = getelementptr i8, ptr %34, i64 -16
  %rc.i53 = load i64, ptr %hdr.i52, align 4
  %rc1.i54 = add i64 %rc.i53, -1
  store i64 %rc1.i54, ptr %hdr.i52, align 4
  %57 = icmp eq i64 %rc1.i54, 0
  br i1 %57, label %do_free.i55, label %bucle_arc_release.exit67

do_free.i55:                                      ; preds = %bucle_string_arc_unique.exit
  %tidp.i56 = getelementptr i8, ptr %34, i64 -8
  %tid.i57 = load i32, ptr %tidp.i56, align 4
  %58 = add i32 %tid.i57, -1
  %59 = icmp ult i32 %58, 63
  br i1 %59, label %lookup_desc.i59, label %skip_dtor.i58

lookup_desc.i59:                                  ; preds = %do_free.i55
  %idx.i60 = zext nneg i32 %tid.i57 to i64
  %slot.i61 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i60
  %desc.i62 = load ptr, ptr %slot.i61, align 8
  %60 = icmp eq ptr %desc.i62, null
  br i1 %60, label %skip_dtor.i58, label %read_dtor.i63

read_dtor.i63:                                    ; preds = %lookup_desc.i59
  %dtorp.i64 = getelementptr inbounds nuw i8, ptr %desc.i62, i64 16
  %dtor.i65 = load ptr, ptr %dtorp.i64, align 8
  %61 = icmp eq ptr %dtor.i65, null
  br i1 %61, label %skip_dtor.i58, label %call_dtor.i66

call_dtor.i66:                                    ; preds = %read_dtor.i63
  tail call void %dtor.i65(ptr nonnull %34)
  br label %skip_dtor.i58

skip_dtor.i58:                                    ; preds = %call_dtor.i66, %read_dtor.i63, %lookup_desc.i59, %do_free.i55
  tail call void @bucle_pool_free(ptr %hdr.i52)
  br label %bucle_arc_release.exit67

bucle_arc_release.exit67:                         ; preds = %bucle_string_arc_unique.exit, %skip_dtor.i58
  %62 = load i64, ptr @__bucle.src.1.i, align 8
  %63 = add i64 %62, 1
  store i64 %63, ptr @__bucle.src.1.i, align 8
  %64 = icmp slt i64 %63, 41
  br i1 %64, label %for.body1, label %for.exit3

for.exit3:                                        ; preds = %bucle_arc_release.exit67
  %65 = load ptr, ptr @__bucle.src.5.saved, align 8
  %66 = icmp eq ptr %65, null
  br i1 %66, label %write_cstr.exit, label %67

67:                                               ; preds = %for.exit3
  %68 = getelementptr inbounds nuw i8, ptr %65, i64 16
  %69 = load ptr, ptr %68, align 8, !tbaa !18
  br label %write_cstr.exit

write_cstr.exit:                                  ; preds = %for.exit3, %67
  %70 = phi ptr [ %69, %67 ], [ @kPascalEmptyStringData, %for.exit3 ]
  %71 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.45, ptr noundef %70) #30
  %72 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %73 = getelementptr inbounds nuw i8, ptr %72, i64 16
  %74 = load ptr, ptr %73, align 8, !tbaa !18
  store i8 32, ptr %74, align 1
  %75 = load ptr, ptr %73, align 8, !tbaa !18
  %76 = getelementptr inbounds nuw i8, ptr %75, i64 1
  store i8 0, ptr %76, align 1, !tbaa !23
  store i64 1, ptr %72, align 8, !tbaa !24
  %77 = load ptr, ptr %73, align 8, !tbaa !18
  %78 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.45, ptr noundef %77) #30
  %79 = load ptr, ptr @__bucle.src.1.s, align 8
  %80 = icmp eq ptr %79, null
  br i1 %80, label %pascal_string_length.exit, label %81

81:                                               ; preds = %write_cstr.exit
  %82 = load i64, ptr %79, align 8, !tbaa !24
  br label %pascal_string_length.exit

pascal_string_length.exit:                        ; preds = %write_cstr.exit, %81
  %83 = phi i64 [ %82, %81 ], [ 0, %write_cstr.exit ]
  %84 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %83)
  %85 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %86 = getelementptr inbounds nuw i8, ptr %85, i64 16
  %87 = load ptr, ptr %86, align 8, !tbaa !18
  store i8 32, ptr %87, align 1
  %88 = load ptr, ptr %86, align 8, !tbaa !18
  %89 = getelementptr inbounds nuw i8, ptr %88, i64 1
  store i8 0, ptr %89, align 1, !tbaa !23
  store i64 1, ptr %85, align 8, !tbaa !24
  %90 = load ptr, ptr %86, align 8, !tbaa !18
  %91 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.45, ptr noundef %90) #30
  %92 = load ptr, ptr @__bucle.src.1.s, align 8
  %93 = icmp eq ptr %92, null
  br i1 %93, label %.thread, label %95

.thread:                                          ; preds = %pascal_string_length.exit
  %94 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 0)
  br label %pascal_string_copy.exit

95:                                               ; preds = %pascal_string_length.exit
  %96 = load i64, ptr %92, align 8, !tbaa !24
  %97 = tail call i64 @llvm.smax.i64(i64 %96, i64 0)
  %98 = tail call i64 @llvm.umin.i64(i64 %97, i64 6)
  %99 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %98)
  %100 = getelementptr inbounds nuw i8, ptr %92, i64 16
  %101 = load ptr, ptr %100, align 8, !tbaa !18
  br label %pascal_string_copy.exit

pascal_string_copy.exit:                          ; preds = %.thread, %95
  %102 = phi ptr [ %99, %95 ], [ %94, %.thread ]
  %103 = phi i64 [ %98, %95 ], [ 0, %.thread ]
  %104 = phi ptr [ %101, %95 ], [ @kPascalEmptyStringData, %.thread ]
  %105 = getelementptr inbounds nuw i8, ptr %102, i64 16
  %106 = load ptr, ptr %105, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %106, ptr align 1 %104, i64 %103, i1 false)
  %107 = load ptr, ptr %105, align 8, !tbaa !18
  %108 = getelementptr inbounds nuw i8, ptr %107, i64 %103
  store i8 0, ptr %108, align 1, !tbaa !23
  store i64 %103, ptr %102, align 8, !tbaa !24
  %109 = load ptr, ptr %105, align 8, !tbaa !18
  %110 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.45, ptr noundef %109) #30
  %putchar.i = tail call i32 @putchar(i32 10)
  %hdr.i69 = getelementptr i8, ptr %102, i64 -16
  %rc.i70 = load i64, ptr %hdr.i69, align 8
  %rc1.i71 = add i64 %rc.i70, -1
  store i64 %rc1.i71, ptr %hdr.i69, align 8
  %111 = icmp eq i64 %rc1.i71, 0
  br i1 %111, label %do_free.i72, label %bucle_arc_release.exit84

do_free.i72:                                      ; preds = %pascal_string_copy.exit
  %tidp.i73 = getelementptr i8, ptr %102, i64 -8
  %tid.i74 = load i32, ptr %tidp.i73, align 4
  %112 = add i32 %tid.i74, -1
  %113 = icmp ult i32 %112, 63
  br i1 %113, label %lookup_desc.i76, label %skip_dtor.i75

lookup_desc.i76:                                  ; preds = %do_free.i72
  %idx.i77 = zext nneg i32 %tid.i74 to i64
  %slot.i78 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i77
  %desc.i79 = load ptr, ptr %slot.i78, align 8
  %114 = icmp eq ptr %desc.i79, null
  br i1 %114, label %skip_dtor.i75, label %read_dtor.i80

read_dtor.i80:                                    ; preds = %lookup_desc.i76
  %dtorp.i81 = getelementptr inbounds nuw i8, ptr %desc.i79, i64 16
  %dtor.i82 = load ptr, ptr %dtorp.i81, align 8
  %115 = icmp eq ptr %dtor.i82, null
  br i1 %115, label %skip_dtor.i75, label %call_dtor.i83

call_dtor.i83:                                    ; preds = %read_dtor.i80
  tail call void %dtor.i82(ptr nonnull %102)
  br label %skip_dtor.i75

skip_dtor.i75:                                    ; preds = %call_dtor.i83, %read_dtor.i80, %lookup_desc.i76, %do_free.i72
  tail call void @bucle_pool_free(ptr %hdr.i69)
  br label %bucle_arc_release.exit84

bucle_arc_release.exit84:                         ; preds = %pascal_string_copy.exit, %skip_dtor.i75
  %hdr.i86 = getelementptr i8, ptr %85, i64 -16
  %rc.i87 = load i64, ptr %hdr.i86, align 4
  %rc1.i88 = add i64 %rc.i87, -1
  store i64 %rc1.i88, ptr %hdr.i86, align 4
  %116 = icmp eq i64 %rc1.i88, 0
  br i1 %116, label %do_free.i89, label %bucle_arc_release.exit101

do_free.i89:                                      ; preds = %bucle_arc_release.exit84
  %tidp.i90 = getelementptr i8, ptr %85, i64 -8
  %tid.i91 = load i32, ptr %tidp.i90, align 4
  %117 = add i32 %tid.i91, -1
  %118 = icmp ult i32 %117, 63
  br i1 %118, label %lookup_desc.i93, label %skip_dtor.i92

lookup_desc.i93:                                  ; preds = %do_free.i89
  %idx.i94 = zext nneg i32 %tid.i91 to i64
  %slot.i95 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i94
  %desc.i96 = load ptr, ptr %slot.i95, align 8
  %119 = icmp eq ptr %desc.i96, null
  br i1 %119, label %skip_dtor.i92, label %read_dtor.i97

read_dtor.i97:                                    ; preds = %lookup_desc.i93
  %dtorp.i98 = getelementptr inbounds nuw i8, ptr %desc.i96, i64 16
  %dtor.i99 = load ptr, ptr %dtorp.i98, align 8
  %120 = icmp eq ptr %dtor.i99, null
  br i1 %120, label %skip_dtor.i92, label %call_dtor.i100

call_dtor.i100:                                   ; preds = %read_dtor.i97
  tail call void %dtor.i99(ptr nonnull %85)
  br label %skip_dtor.i92

skip_dtor.i92:                                    ; preds = %call_dtor.i100, %read_dtor.i97, %lookup_desc.i93, %do_free.i89
  tail call void @bucle_pool_free(ptr %hdr.i86)
  br label %bucle_arc_release.exit101

bucle_arc_release.exit101:                        ; preds = %bucle_arc_release.exit84, %skip_dtor.i92
  %hdr.i103 = getelementptr i8, ptr %72, i64 -16
  %rc.i104 = load i64, ptr %hdr.i103, align 4
  %rc1.i105 = add i64 %rc.i104, -1
  store i64 %rc1.i105, ptr %hdr.i103, align 4
  %121 = icmp eq i64 %rc1.i105, 0
  br i1 %121, label %do_free.i106, label %bucle_arc_release.exit118

do_free.i106:                                     ; preds = %bucle_arc_release.exit101
  %tidp.i107 = getelementptr i8, ptr %72, i64 -8
  %tid.i108 = load i32, ptr %tidp.i107, align 4
  %122 = add i32 %tid.i108, -1
  %123 = icmp ult i32 %122, 63
  br i1 %123, label %lookup_desc.i110, label %skip_dtor.i109

lookup_desc.i110:                                 ; preds = %do_free.i106
  %idx.i111 = zext nneg i32 %tid.i108 to i64
  %slot.i112 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i111
  %desc.i113 = load ptr, ptr %slot.i112, align 8
  %124 = icmp eq ptr %desc.i113, null
  br i1 %124, label %skip_dtor.i109, label %read_dtor.i114

read_dtor.i114:                                   ; preds = %lookup_desc.i110
  %dtorp.i115 = getelementptr inbounds nuw i8, ptr %desc.i113, i64 16
  %dtor.i116 = load ptr, ptr %dtorp.i115, align 8
  %125 = icmp eq ptr %dtor.i116, null
  br i1 %125, label %skip_dtor.i109, label %call_dtor.i117

call_dtor.i117:                                   ; preds = %read_dtor.i114
  tail call void %dtor.i116(ptr nonnull %72)
  br label %skip_dtor.i109

skip_dtor.i109:                                   ; preds = %call_dtor.i117, %read_dtor.i114, %lookup_desc.i110, %do_free.i106
  tail call void @bucle_pool_free(ptr %hdr.i103)
  br label %bucle_arc_release.exit118

bucle_arc_release.exit118:                        ; preds = %bucle_arc_release.exit101, %skip_dtor.i109
  %126 = load ptr, ptr @__bucle.src.1.s, align 8
  %127 = icmp eq ptr %126, null
  br i1 %127, label %pascal_string_length.exit136, label %bucle_arc_refcount.exit.i

bucle_arc_refcount.exit.i:                        ; preds = %bucle_arc_release.exit118
  %hdr.i.i119 = getelementptr i8, ptr %126, i64 -16
  %128 = load i64, ptr %hdr.i.i119, align 4
  %129 = icmp eq i64 %128, 1
  br i1 %129, label %143, label %do_release.i.i120

do_release.i.i120:                                ; preds = %bucle_arc_refcount.exit.i
  %130 = getelementptr inbounds nuw i8, ptr %126, i64 16
  %131 = load ptr, ptr %130, align 8, !tbaa !18
  %132 = load i64, ptr %126, align 8, !tbaa !24
  %133 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %132)
  %134 = getelementptr inbounds nuw i8, ptr %133, i64 16
  %135 = load ptr, ptr %134, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %135, ptr readonly align 1 %131, i64 %132, i1 false)
  %136 = load ptr, ptr %134, align 8, !tbaa !18
  %137 = getelementptr inbounds i8, ptr %136, i64 %132
  store i8 0, ptr %137, align 1, !tbaa !23
  store i64 %132, ptr %133, align 8, !tbaa !24
  %rc.i.i121 = load i64, ptr %hdr.i.i119, align 8
  %rc1.i.i122 = add i64 %rc.i.i121, -1
  store i64 %rc1.i.i122, ptr %hdr.i.i119, align 8
  %138 = icmp eq i64 %rc1.i.i122, 0
  br i1 %138, label %do_free.i.i123, label %143

do_free.i.i123:                                   ; preds = %do_release.i.i120
  %tidp.i.i124 = getelementptr i8, ptr %126, i64 -8
  %tid.i.i125 = load i32, ptr %tidp.i.i124, align 4
  %139 = add i32 %tid.i.i125, -1
  %140 = icmp ult i32 %139, 63
  br i1 %140, label %lookup_desc.i.i127, label %skip_dtor.i.i126

lookup_desc.i.i127:                               ; preds = %do_free.i.i123
  %idx.i.i128 = zext nneg i32 %tid.i.i125 to i64
  %slot.i.i129 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i128
  %desc.i.i130 = load ptr, ptr %slot.i.i129, align 8
  %141 = icmp eq ptr %desc.i.i130, null
  br i1 %141, label %skip_dtor.i.i126, label %read_dtor.i.i131

read_dtor.i.i131:                                 ; preds = %lookup_desc.i.i127
  %dtorp.i.i132 = getelementptr inbounds nuw i8, ptr %desc.i.i130, i64 16
  %dtor.i.i133 = load ptr, ptr %dtorp.i.i132, align 8
  %142 = icmp eq ptr %dtor.i.i133, null
  br i1 %142, label %skip_dtor.i.i126, label %call_dtor.i.i134

call_dtor.i.i134:                                 ; preds = %read_dtor.i.i131
  tail call void %dtor.i.i133(ptr nonnull %126) #30
  br label %skip_dtor.i.i126

skip_dtor.i.i126:                                 ; preds = %call_dtor.i.i134, %read_dtor.i.i131, %lookup_desc.i.i127, %do_free.i.i123
  tail call void @bucle_pool_free(ptr %hdr.i.i119)
  br label %143

143:                                              ; preds = %bucle_arc_refcount.exit.i, %do_release.i.i120, %skip_dtor.i.i126
  %.ph = phi ptr [ %133, %skip_dtor.i.i126 ], [ %133, %do_release.i.i120 ], [ %126, %bucle_arc_refcount.exit.i ]
  store ptr %.ph, ptr @__bucle.src.1.s, align 8
  %144 = load i64, ptr %.ph, align 8, !tbaa !24
  %145 = icmp slt i64 %144, 2
  br i1 %145, label %pascal_string_length.exit136, label %pascal_string_delete.exit

pascal_string_delete.exit:                        ; preds = %143
  %146 = add nsw i64 %144, -1
  %147 = tail call i64 @llvm.umin.i64(i64 %146, i64 70)
  %148 = sub nsw i64 %144, %147
  %149 = getelementptr inbounds nuw i8, ptr %.ph, i64 16
  %150 = load ptr, ptr %149, align 8, !tbaa !18
  %151 = getelementptr inbounds nuw i8, ptr %150, i64 1
  %152 = getelementptr inbounds nuw i8, ptr %151, i64 %147
  %153 = sub nsw i64 %146, %147
  tail call void @llvm.memmove.p0.p0.i64(ptr nonnull align 1 %151, ptr nonnull align 1 %152, i64 %153, i1 false)
  %154 = load ptr, ptr %149, align 8, !tbaa !18
  %155 = getelementptr inbounds i8, ptr %154, i64 %148
  store i8 0, ptr %155, align 1, !tbaa !23
  store i64 %148, ptr %.ph, align 8, !tbaa !24
  %.pr = load ptr, ptr @__bucle.src.1.s, align 8
  %156 = icmp eq ptr %.pr, null
  br i1 %156, label %pascal_string_length.exit136, label %pascal_string_delete.exit.pascal_string_delete.exit.thread555_crit_edge

pascal_string_delete.exit.pascal_string_delete.exit.thread555_crit_edge: ; preds = %pascal_string_delete.exit
  %.pre = load i64, ptr %.pr, align 8, !tbaa !24
  br label %pascal_string_length.exit136

pascal_string_length.exit136:                     ; preds = %bucle_arc_release.exit118, %143, %pascal_string_delete.exit.pascal_string_delete.exit.thread555_crit_edge, %pascal_string_delete.exit
  %157 = phi i64 [ %144, %143 ], [ 0, %pascal_string_delete.exit ], [ %.pre, %pascal_string_delete.exit.pascal_string_delete.exit.thread555_crit_edge ], [ 0, %bucle_arc_release.exit118 ]
  %158 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %157)
  %159 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %160 = getelementptr inbounds nuw i8, ptr %159, i64 16
  %161 = load ptr, ptr %160, align 8, !tbaa !18
  store i8 32, ptr %161, align 1
  %162 = load ptr, ptr %160, align 8, !tbaa !18
  %163 = getelementptr inbounds nuw i8, ptr %162, i64 1
  store i8 0, ptr %163, align 1, !tbaa !23
  store i64 1, ptr %159, align 8, !tbaa !24
  %164 = load ptr, ptr %160, align 8, !tbaa !18
  %165 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.45, ptr noundef %164) #30
  %166 = load ptr, ptr @__bucle.src.1.s, align 8
  %167 = icmp eq ptr %166, null
  br i1 %167, label %write_cstr.exit137, label %168

168:                                              ; preds = %pascal_string_length.exit136
  %169 = getelementptr inbounds nuw i8, ptr %166, i64 16
  %170 = load ptr, ptr %169, align 8, !tbaa !18
  br label %write_cstr.exit137

write_cstr.exit137:                               ; preds = %pascal_string_length.exit136, %168
  %171 = phi ptr [ %170, %168 ], [ @kPascalEmptyStringData, %pascal_string_length.exit136 ]
  %172 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.45, ptr noundef %171) #30
  %putchar.i138 = tail call i32 @putchar(i32 10)
  %hdr.i140 = getelementptr i8, ptr %159, i64 -16
  %rc.i141 = load i64, ptr %hdr.i140, align 4
  %rc1.i142 = add i64 %rc.i141, -1
  store i64 %rc1.i142, ptr %hdr.i140, align 4
  %173 = icmp eq i64 %rc1.i142, 0
  br i1 %173, label %do_free.i143, label %bucle_arc_release.exit155

do_free.i143:                                     ; preds = %write_cstr.exit137
  %tidp.i144 = getelementptr i8, ptr %159, i64 -8
  %tid.i145 = load i32, ptr %tidp.i144, align 4
  %174 = add i32 %tid.i145, -1
  %175 = icmp ult i32 %174, 63
  br i1 %175, label %lookup_desc.i147, label %skip_dtor.i146

lookup_desc.i147:                                 ; preds = %do_free.i143
  %idx.i148 = zext nneg i32 %tid.i145 to i64
  %slot.i149 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i148
  %desc.i150 = load ptr, ptr %slot.i149, align 8
  %176 = icmp eq ptr %desc.i150, null
  br i1 %176, label %skip_dtor.i146, label %read_dtor.i151

read_dtor.i151:                                   ; preds = %lookup_desc.i147
  %dtorp.i152 = getelementptr inbounds nuw i8, ptr %desc.i150, i64 16
  %dtor.i153 = load ptr, ptr %dtorp.i152, align 8
  %177 = icmp eq ptr %dtor.i153, null
  br i1 %177, label %skip_dtor.i146, label %call_dtor.i154

call_dtor.i154:                                   ; preds = %read_dtor.i151
  tail call void %dtor.i153(ptr nonnull %159)
  br label %skip_dtor.i146

skip_dtor.i146:                                   ; preds = %call_dtor.i154, %read_dtor.i151, %lookup_desc.i147, %do_free.i143
  tail call void @bucle_pool_free(ptr %hdr.i140)
  br label %bucle_arc_release.exit155

bucle_arc_release.exit155:                        ; preds = %write_cstr.exit137, %skip_dtor.i146
  %178 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 10)
  %179 = getelementptr inbounds nuw i8, ptr %178, i64 16
  %180 = load ptr, ptr %179, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(10) %180, ptr noundef nonnull align 1 dereferenceable(10) @.str.lit.58, i64 10, i1 false)
  %181 = load ptr, ptr %179, align 8, !tbaa !18
  %182 = getelementptr inbounds nuw i8, ptr %181, i64 10
  store i8 0, ptr %182, align 1, !tbaa !23
  store i64 10, ptr %178, align 8, !tbaa !24
  %hdr.i157 = getelementptr i8, ptr %178, i64 -16
  %rc.i158 = load i64, ptr %hdr.i157, align 8
  %183 = add i64 %rc.i158, 1
  store i64 %183, ptr %hdr.i157, align 8
  %184 = load ptr, ptr @__bucle.src.6.digits, align 8
  %185 = icmp eq ptr %184, null
  br i1 %185, label %bucle_arc_release.exit175, label %do_release.i159

do_release.i159:                                  ; preds = %bucle_arc_release.exit155
  %hdr.i160 = getelementptr i8, ptr %184, i64 -16
  %rc.i161 = load i64, ptr %hdr.i160, align 4
  %rc1.i162 = add i64 %rc.i161, -1
  store i64 %rc1.i162, ptr %hdr.i160, align 4
  %186 = icmp eq i64 %rc1.i162, 0
  br i1 %186, label %do_free.i163, label %bucle_arc_release.exit175

do_free.i163:                                     ; preds = %do_release.i159
  %tidp.i164 = getelementptr i8, ptr %184, i64 -8
  %tid.i165 = load i32, ptr %tidp.i164, align 4
  %187 = add i32 %tid.i165, -1
  %188 = icmp ult i32 %187, 63
  br i1 %188, label %lookup_desc.i167, label %skip_dtor.i166

lookup_desc.i167:                                 ; preds = %do_free.i163
  %idx.i168 = zext nneg i32 %tid.i165 to i64
  %slot.i169 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i168
  %desc.i170 = load ptr, ptr %slot.i169, align 8
  %189 = icmp eq ptr %desc.i170, null
  br i1 %189, label %skip_dtor.i166, label %read_dtor.i171

read_dtor.i171:                                   ; preds = %lookup_desc.i167
  %dtorp.i172 = getelementptr inbounds nuw i8, ptr %desc.i170, i64 16
  %dtor.i173 = load ptr, ptr %dtorp.i172, align 8
  %190 = icmp eq ptr %dtor.i173, null
  br i1 %190, label %skip_dtor.i166, label %call_dtor.i174

call_dtor.i174:                                   ; preds = %read_dtor.i171
  tail call void %dtor.i173(ptr nonnull %184)
  br label %skip_dtor.i166

skip_dtor.i166:                                   ; preds = %call_dtor.i174, %read_dtor.i171, %lookup_desc.i167, %do_free.i163
  tail call void @bucle_pool_free(ptr %hdr.i160)
  br label %bucle_arc_release.exit175

bucle_arc_release.exit175:                        ; preds = %bucle_arc_release.exit155, %do_release.i159, %skip_dtor.i166
  store ptr %178, ptr @__bucle.src.6.digits, align 8
  %rc.i178 = load i64, ptr %hdr.i157, align 4
  %rc1.i179 = add i64 %rc.i178, -1
  store i64 %rc1.i179, ptr %hdr.i157, align 4
  %191 = icmp eq i64 %rc1.i179, 0
  br i1 %191, label %do_free.i180, label %bucle_arc_release.exit192

do_free.i180:                                     ; preds = %bucle_arc_release.exit175
  %tidp.i181 = getelementptr i8, ptr %178, i64 -8
  %tid.i182 = load i32, ptr %tidp.i181, align 4
  %192 = add i32 %tid.i182, -1
  %193 = icmp ult i32 %192, 63
  br i1 %193, label %lookup_desc.i184, label %skip_dtor.i183

lookup_desc.i184:                                 ; preds = %do_free.i180
  %idx.i185 = zext nneg i32 %tid.i182 to i64
  %slot.i186 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i185
  %desc.i187 = load ptr, ptr %slot.i186, align 8
  %194 = icmp eq ptr %desc.i187, null
  br i1 %194, label %skip_dtor.i183, label %read_dtor.i188

read_dtor.i188:                                   ; preds = %lookup_desc.i184
  %dtorp.i189 = getelementptr inbounds nuw i8, ptr %desc.i187, i64 16
  %dtor.i190 = load ptr, ptr %dtorp.i189, align 8
  %195 = icmp eq ptr %dtor.i190, null
  br i1 %195, label %skip_dtor.i183, label %call_dtor.i191

call_dtor.i191:                                   ; preds = %read_dtor.i188
  tail call void %dtor.i190(ptr nonnull %178)
  br label %skip_dtor.i183

skip_dtor.i183:                                   ; preds = %call_dtor.i191, %read_dtor.i188, %lookup_desc.i184, %do_free.i180
  tail call void @bucle_pool_free(ptr %hdr.i157)
  br label %bucle_arc_release.exit192

bucle_arc_release.exit192:                        ; preds = %bucle_arc_release.exit175, %skip_dtor.i183
  %196 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 0)
  %197 = getelementptr inbounds nuw i8, ptr %196, i64 16
  %198 = load ptr, ptr %197, align 8, !tbaa !18
  store i8 0, ptr %198, align 1, !tbaa !23
  store i64 0, ptr %196, align 8, !tbaa !24
  %hdr.i194 = getelementptr i8, ptr %196, i64 -16
  %rc.i195 = load i64, ptr %hdr.i194, align 8
  %199 = add i64 %rc.i195, 1
  store i64 %199, ptr %hdr.i194, align 8
  %200 = load ptr, ptr @__bucle.src.4.part, align 8
  %201 = icmp eq ptr %200, null
  br i1 %201, label %bucle_arc_release.exit212, label %do_release.i196

do_release.i196:                                  ; preds = %bucle_arc_release.exit192
  %hdr.i197 = getelementptr i8, ptr %200, i64 -16
  %rc.i198 = load i64, ptr %hdr.i197, align 4
  %rc1.i199 = add i64 %rc.i198, -1
  store i64 %rc1.i199, ptr %hdr.i197, align 4
  %202 = icmp eq i64 %rc1.i199, 0
  br i1 %202, label %do_free.i200, label %bucle_arc_release.exit212

do_free.i200:                                     ; preds = %do_release.i196
  %tidp.i201 = getelementptr i8, ptr %200, i64 -8
  %tid.i202 = load i32, ptr %tidp.i201, align 4
  %203 = add i32 %tid.i202, -1
  %204 = icmp ult i32 %203, 63
  br i1 %204, label %lookup_desc.i204, label %skip_dtor.i203

lookup_desc.i204:                                 ; preds = %do_free.i200
  %idx.i205 = zext nneg i32 %tid.i202 to i64
  %slot.i206 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i205
  %desc.i207 = load ptr, ptr %slot.i206, align 8
  %205 = icmp eq ptr %desc.i207, null
  br i1 %205, label %skip_dtor.i203, label %read_dtor.i208

read_dtor.i208:                                   ; preds = %lookup_desc.i204
  %dtorp.i209 = getelementptr inbounds nuw i8, ptr %desc.i207, i64 16
  %dtor.i210 = load ptr, ptr %dtorp.i209, align 8
  %206 = icmp eq ptr %dtor.i210, null
  br i1 %206, label %skip_dtor.i203, label %call_dtor.i211

call_dtor.i211:                                   ; preds = %read_dtor.i208
  tail call void %dtor.i210(ptr nonnull %200)
  br label %skip_dtor.i203

skip_dtor.i203:                                   ; preds = %call_dtor.i211, %read_dtor.i208, %lookup_desc.i204, %do_free.i200
  tail call void @bucle_pool_free(ptr %hdr.i197)
  br label %bucle_arc_release.exit212

bucle_arc_release.exit212:                        ; preds = %bucle_arc_release.exit192, %do_release.i196, %skip_dtor.i203
  store ptr %196, ptr @__bucle.src.4.part, align 8
  %rc.i215 = load i64, ptr %hdr.i194, align 4
  %rc1.i216 = add i64 %rc.i215, -1
  store i64 %rc1.i216, ptr %hdr.i194, align 4
  %207 = icmp eq i64 %rc1.i216, 0
  br i1 %207, label %do_free.i217, label %bucle_arc_release.exit229

do_free.i217:                                     ; preds = %bucle_arc_release.exit212
  %tidp.i218 = getelementptr i8, ptr %196, i64 -8
  %tid.i219 = load i32, ptr %tidp.i218, align 4
  %208 = add i32 %tid.i219, -1
  %209 = icmp ult i32 %208, 63
  br i1 %209, label %lookup_desc.i221, label %skip_dtor.i220

lookup_desc.i221:                                 ; preds = %do_free.i217
  %idx.i222 = zext nneg i32 %tid.i219 to i64
  %slot.i223 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i222
  %desc.i224 = load ptr, ptr %slot.i223, align 8
  %210 = icmp eq ptr %desc.i224, null
  br i1 %210, label %skip_dtor.i220, label %read_dtor.i225

read_dtor.i225:                                   ; preds = %lookup_desc.i221
  %dtorp.i226 = getelementptr inbounds nuw i8, ptr %desc.i224, i64 16
  %dtor.i227 = load ptr, ptr %dtorp.i226, align 8
  %211 = icmp eq ptr %dtor.i227, null
  br i1 %211, label %skip_dtor.i220, label %call_dtor.i228

call_dtor.i228:                                   ; preds = %read_dtor.i225
  tail call void %dtor.i227(ptr nonnull %196)
  br label %skip_dtor.i220

skip_dtor.i220:                                   ; preds = %call_dtor.i228, %read_dtor.i225, %lookup_desc.i221, %do_free.i217
  tail call void @bucle_pool_free(ptr %hdr.i194)
  br label %bucle_arc_release.exit229

bucle_arc_release.exit229:                        ; preds = %bucle_arc_release.exit212, %skip_dtor.i220
  store i64 1, ptr @__bucle.src.1.i, align 8
  br label %for.body5

for.body5:                                        ; preds = %bucle_arc_release.exit229, %bucle_arc_release.exit247
  %storemerge8557 = phi i64 [ 1, %bucle_arc_release.exit229 ], [ %242, %bucle_arc_release.exit247 ]
  %212 = load ptr, ptr @__bucle.src.6.digits, align 8
  %213 = srem i64 %storemerge8557, 10
  %214 = tail call i64 @llvm.smax.i64(i64 %213, i64 0)
  %215 = icmp eq ptr %212, null
  br i1 %215, label %218, label %216

216:                                              ; preds = %for.body5
  %217 = load i64, ptr %212, align 8, !tbaa !24
  br label %218

218:                                              ; preds = %216, %for.body5
  %219 = phi i64 [ %217, %216 ], [ 0, %for.body5 ]
  %220 = sub i64 %219, %214
  %221 = icmp sgt i64 %220, 0
  %222 = zext i1 %221 to i64
  %223 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %222)
  %224 = getelementptr inbounds nuw i8, ptr %223, i64 16
  %225 = load ptr, ptr %224, align 8, !tbaa !18
  br i1 %215, label %pascal_string_copy.exit230, label %226

226:                                              ; preds = %218
  %227 = getelementptr inbounds nuw i8, ptr %212, i64 16
  %228 = load ptr, ptr %227, align 8, !tbaa !18
  br label %pascal_string_copy.exit230

pascal_string_copy.exit230:                       ; preds = %218, %226
  %229 = phi ptr [ %228, %226 ], [ @kPascalEmptyStringData, %218 ]
  %230 = getelementptr inbounds nuw i8, ptr %229, i64 %214
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %225, ptr align 1 %230, i64 %222, i1 false)
  %231 = load ptr, ptr %224, align 8, !tbaa !18
  %232 = getelementptr inbounds nuw i8, ptr %231, i64 %222
  store i8 0, ptr %232, align 1, !tbaa !23
  store i64 %222, ptr %223, align 8, !tbaa !24
  %233 = load ptr, ptr %224, align 8, !tbaa !18
  %234 = load ptr, ptr @__bucle.src.4.part, align 8
  %235 = tail call ptr @bucle_string_arc_append(ptr %234, ptr %233, i64 %222)
  store ptr %235, ptr @__bucle.src.4.part, align 8
  %hdr.i232 = getelementptr i8, ptr %223, i64 -16
  %rc.i233 = load i64, ptr %hdr.i232, align 8
  %rc1.i234 = add i64 %rc.i233, -1
  store i64 %rc1.i234, ptr %hdr.i232, align 8
  %236 = icmp eq i64 %rc1.i234, 0
  br i1 %236, label %do_free.i235, label %bucle_arc_release.exit247

do_free.i235:                                     ; preds = %pascal_string_copy.exit230
  %tidp.i236 = getelementptr i8, ptr %223, i64 -8
  %tid.i237 = load i32, ptr %tidp.i236, align 4
  %237 = add i32 %tid.i237, -1
  %238 = icmp ult i32 %237, 63
  br i1 %238, label %lookup_desc.i239, label %skip_dtor.i238

lookup_desc.i239:                                 ; preds = %do_free.i235
  %idx.i240 = zext nneg i32 %tid.i237 to i64
  %slot.i241 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i240
  %desc.i242 = load ptr, ptr %slot.i241, align 8
  %239 = icmp eq ptr %desc.i242, null
  br i1 %239, label %skip_dtor.i238, label %read_dtor.i243

read_dtor.i243:                                   ; preds = %lookup_desc.i239
  %dtorp.i244 = getelementptr inbounds nuw i8, ptr %desc.i242, i64 16
  %dtor.i245 = load ptr, ptr %dtorp.i244, align 8
  %240 = icmp eq ptr %dtor.i245, null
  br i1 %240, label %skip_dtor.i238, label %call_dtor.i246

call_dtor.i246:                                   ; preds = %read_dtor.i243
  tail call void %dtor.i245(ptr nonnull %223)
  br label %skip_dtor.i238

skip_dtor.i238:                                   ; preds = %call_dtor.i246, %read_dtor.i243, %lookup_desc.i239, %do_free.i235
  tail call void @bucle_pool_free(ptr %hdr.i232)
  br label %bucle_arc_release.exit247

bucle_arc_release.exit247:                        ; preds = %pascal_string_copy.exit230, %skip_dtor.i238
  %241 = load i64, ptr @__bucle.src.1.i, align 8
  %242 = add i64 %241, 1
  store i64 %242, ptr @__bucle.src.1.i, align 8
  %243 = icmp slt i64 %242, 301
  br i1 %243, label %for.body5, label %for.exit7

for.exit7:                                        ; preds = %bucle_arc_release.exit247
  %244 = load ptr, ptr @__bucle.src.4.part, align 8
  %245 = icmp eq ptr %244, null
  br i1 %245, label %pascal_string_length.exit248, label %246

246:                                              ; preds = %for.exit7
  %247 = load i64, ptr %244, align 8, !tbaa !24
  br label %pascal_string_length.exit248

pascal_string_length.exit248:                     ; preds = %for.exit7, %246
  %248 = phi i64 [ %247, %246 ], [ 0, %for.exit7 ]
  %249 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %248)
  %250 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %251 = getelementptr inbounds nuw i8, ptr %250, i64 16
  %252 = load ptr, ptr %251, align 8, !tbaa !18
  store i8 32, ptr %252, align 1
  %253 = load ptr, ptr %251, align 8, !tbaa !18
  %254 = getelementptr inbounds nuw i8, ptr %253, i64 1
  store i8 0, ptr %254, align 1, !tbaa !23
  store i64 1, ptr %250, align 8, !tbaa !24
  %255 = load ptr, ptr %251, align 8, !tbaa !18
  %256 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.45, ptr noundef %255) #30
  %257 = load ptr, ptr @__bucle.src.4.part, align 8
  %258 = icmp eq ptr %257, null
  br i1 %258, label %.thread595, label %260

.thread595:                                       ; preds = %pascal_string_length.exit248
  %259 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 0)
  br label %pascal_string_copy.exit249

260:                                              ; preds = %pascal_string_length.exit248
  %261 = load i64, ptr %257, align 8, !tbaa !24
  %262 = tail call i64 @llvm.smax.i64(i64 %261, i64 0)
  %263 = tail call i64 @llvm.umin.i64(i64 %262, i64 10)
  %264 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %263)
  %265 = getelementptr inbounds nuw i8, ptr %257, i64 16
  %266 = load ptr, ptr %265, align 8, !tbaa !18
  br label %pascal_string_copy.exit249

pascal_string_copy.exit249:                       ; preds = %.thread595, %260
  %267 = phi ptr [ %264, %260 ], [ %259, %.thread595 ]
  %268 = phi i64 [ %263, %260 ], [ 0, %.thread595 ]
  %269 = phi ptr [ %266, %260 ], [ @kPascalEmptyStringData, %.thread595 ]
  %270 = getelementptr inbounds nuw i8, ptr %267, i64 16
  %271 = load ptr, ptr %270, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %271, ptr align 1 %269, i64 %268, i1 false)
  %272 = load ptr, ptr %270, align 8, !tbaa !18
  %273 = getelementptr inbounds nuw i8, ptr %272, i64 %268
  store i8 0, ptr %273, align 1, !tbaa !23
  store i64 %268, ptr %267, align 8, !tbaa !24
  %274 = load ptr, ptr %270, align 8, !tbaa !18
  %275 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.45, ptr noundef %274) #30
  %276 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %277 = getelementptr inbounds nuw i8, ptr %276, i64 16
  %278 = load ptr, ptr %277, align 8, !tbaa !18
  store i8 32, ptr %278, align 1
  %279 = load ptr, ptr %277, align 8, !tbaa !18
  %280 = getelementptr inbounds nuw i8, ptr %279, i64 1
  store i8 0, ptr %280, align 1, !tbaa !23
  store i64 1, ptr %276, align 8, !tbaa !24
  %281 = load ptr, ptr %277, align 8, !tbaa !18
  %282 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.45, ptr noundef %281) #30
  %283 = load ptr, ptr @__bucle.src.4.part, align 8
  %284 = icmp eq ptr %283, null
  br i1 %284, label %.thread596, label %286

.thread596:                                       ; preds = %pascal_string_copy.exit249
  %285 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 0)
  br label %pascal_string_copy.exit250

286:                                              ; preds = %pascal_string_copy.exit249
  %287 = load i64, ptr %283, align 8, !tbaa !24
  %288 = add i64 %287, -295
  %289 = tail call i64 @llvm.smax.i64(i64 %288, i64 0)
  %290 = tail call i64 @llvm.umin.i64(i64 %289, i64 5)
  %291 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %290)
  %292 = getelementptr inbounds nuw i8, ptr %283, i64 16
  %293 = load ptr, ptr %292, align 8, !tbaa !18
  br label %pascal_string_copy.exit250

pascal_string_copy.exit250:                       ; preds = %.thread596, %286
  %294 = phi ptr [ %291, %286 ], [ %285, %.thread596 ]
  %295 = phi i64 [ %290, %286 ], [ 0, %.thread596 ]
  %296 = phi ptr [ %293, %286 ], [ @kPascalEmptyStringData, %.thread596 ]
  %297 = getelementptr inbounds nuw i8, ptr %294, i64 16
  %298 = load ptr, ptr %297, align 8, !tbaa !18
  %299 = getelementptr inbounds nuw i8, ptr %296, i64 295
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %298, ptr nonnull align 1 %299, i64 %295, i1 false)
  %300 = load ptr, ptr %297, align 8, !tbaa !18
  %301 = getelementptr inbounds nuw i8, ptr %300, i64 %295
  store i8 0, ptr %301, align 1, !tbaa !23
  store i64 %295, ptr %294, align 8, !tbaa !24
  %302 = load ptr, ptr %297, align 8, !tbaa !18
  %303 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.45, ptr noundef %302) #30
  %putchar.i251 = tail call i32 @putchar(i32 10)
  %hdr.i253 = getelementptr i8, ptr %294, i64 -16
  %rc.i254 = load i64, ptr %hdr.i253, align 8
  %rc1.i255 = add i64 %rc.i254, -1
  store i64 %rc1.i255, ptr %hdr.i253, align 8
  %304 = icmp eq i64 %rc1.i255, 0
  br i1 %304, label %do_free.i256, label %bucle_arc_release.exit268

do_free.i256:                                     ; preds = %pascal_string_copy.exit250
  %tidp.i257 = getelementptr i8, ptr %294, i64 -8
  %tid.i258 = load i32, ptr %tidp.i257, align 4
  %305 = add i32 %tid.i258, -1
  %306 = icmp ult i32 %305, 63
  br i1 %306, label %lookup_desc.i260, label %skip_dtor.i259

lookup_desc.i260:                                 ; preds = %do_free.i256
  %idx.i261 = zext nneg i32 %tid.i258 to i64
  %slot.i262 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i261
  %desc.i263 = load ptr, ptr %slot.i262, align 8
  %307 = icmp eq ptr %desc.i263, null
  br i1 %307, label %skip_dtor.i259, label %read_dtor.i264

read_dtor.i264:                                   ; preds = %lookup_desc.i260
  %dtorp.i265 = getelementptr inbounds nuw i8, ptr %desc.i263, i64 16
  %dtor.i266 = load ptr, ptr %dtorp.i265, align 8
  %308 = icmp eq ptr %dtor.i266, null
  br i1 %308, label %skip_dtor.i259, label %call_dtor.i267

call_dtor.i267:                                   ; preds = %read_dtor.i264
  tail call void %dtor.i266(ptr nonnull %294)
  br label %skip_dtor.i259

skip_dtor.i259:                                   ; preds = %call_dtor.i267, %read_dtor.i264, %lookup_desc.i260, %do_free.i256
  tail call void @bucle_pool_free(ptr %hdr.i253)
  br label %bucle_arc_release.exit268

bucle_arc_release.exit268:                        ; preds = %pascal_string_copy.exit250, %skip_dtor.i259
  %hdr.i270 = getelementptr i8, ptr %276, i64 -16
  %rc.i271 = load i64, ptr %hdr.i270, align 4
  %rc1.i272 = add i64 %rc.i271, -1
  store i64 %rc1.i272, ptr %hdr.i270, align 4
  %309 = icmp eq i64 %rc1.i272, 0
  br i1 %309, label %do_free.i273, label %bucle_arc_release.exit285

do_free.i273:                                     ; preds = %bucle_arc_release.exit268
  %tidp.i274 = getelementptr i8, ptr %276, i64 -8
  %tid.i275 = load i32, ptr %tidp.i274, align 4
  %310 = add i32 %tid.i275, -1
  %311 = icmp ult i32 %310, 63
  br i1 %311, label %lookup_desc.i277, label %skip_dtor.i276

lookup_desc.i277:                                 ; preds = %do_free.i273
  %idx.i278 = zext nneg i32 %tid.i275 to i64
  %slot.i279 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i278
  %desc.i280 = load ptr, ptr %slot.i279, align 8
  %312 = icmp eq ptr %desc.i280, null
  br i1 %312, label %skip_dtor.i276, label %read_dtor.i281

read_dtor.i281:                                   ; preds = %lookup_desc.i277
  %dtorp.i282 = getelementptr inbounds nuw i8, ptr %desc.i280, i64 16
  %dtor.i283 = load ptr, ptr %dtorp.i282, align 8
  %313 = icmp eq ptr %dtor.i283, null
  br i1 %313, label %skip_dtor.i276, label %call_dtor.i284

call_dtor.i284:                                   ; preds = %read_dtor.i281
  tail call void %dtor.i283(ptr nonnull %276)
  br label %skip_dtor.i276

skip_dtor.i276:                                   ; preds = %call_dtor.i284, %read_dtor.i281, %lookup_desc.i277, %do_free.i273
  tail call void @bucle_pool_free(ptr %hdr.i270)
  br label %bucle_arc_release.exit285

bucle_arc_release.exit285:                        ; preds = %bucle_arc_release.exit268, %skip_dtor.i276
  %hdr.i287 = getelementptr i8, ptr %267, i64 -16
  %rc.i288 = load i64, ptr %hdr.i287, align 4
  %rc1.i289 = add i64 %rc.i288, -1
  store i64 %rc1.i289, ptr %hdr.i287, align 4
  %314 = icmp eq i64 %rc1.i289, 0
  br i1 %314, label %do_free.i290, label %bucle_arc_release.exit302

do_free.i290:                                     ; preds = %bucle_arc_release.exit285
  %tidp.i291 = getelementptr i8, ptr %267, i64 -8
  %tid.i292 = load i32, ptr %tidp.i291, align 4
  %315 = add i32 %tid.i292, -1
  %316 = icmp ult i32 %315, 63
  br i1 %316, label %lookup_desc.i294, label %skip_dtor.i293

lookup_desc.i294:                                 ; preds = %do_free.i290
  %idx.i295 = zext nneg i32 %tid.i292 to i64
  %slot.i296 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i295
  %desc.i297 = load ptr, ptr %slot.i296, align 8
  %317 = icmp eq ptr %desc.i297, null
  br i1 %317, label %skip_dtor.i293, label %read_dtor.i298

read_dtor.i298:                                   ; preds = %lookup_desc.i294
  %dtorp.i299 = getelementptr inbounds nuw i8, ptr %desc.i297, i64 16
  %dtor.i300 = load ptr, ptr %dtorp.i299, align 8
  %318 = icmp eq ptr %dtor.i300, null
  br i1 %318, label %skip_dtor.i293, label %call_dtor.i301

call_dtor.i301:                                   ; preds = %read_dtor.i298
  tail call void %dtor.i300(ptr nonnull %267)
  br label %skip_dtor.i293

skip_dtor.i293:                                   ; preds = %call_dtor.i301, %read_dtor.i298, %lookup_desc.i294, %do_free.i290
  tail call void @bucle_pool_free(ptr %hdr.i287)
  br label %bucle_arc_release.exit302

bucle_arc_release.exit302:                        ; preds = %bucle_arc_release.exit285, %skip_dtor.i293
  %hdr.i304 = getelementptr i8, ptr %250, i64 -16
  %rc.i305 = load i64, ptr %hdr.i304, align 4
  %rc1.i306 = add i64 %rc.i305, -1
  store i64 %rc1.i306, ptr %hdr.i304, align 4
  %319 = icmp eq i64 %rc1.i306, 0
  br i1 %319, label %do_free.i307, label %bucle_arc_release.exit319

do_free.i307:                                     ; preds = %bucle_arc_release.exit302
  %tidp.i308 = getelementptr i8, ptr %250, i64 -8
  %tid.i309 = load i32, ptr %tidp.i308, align 4
  %320 = add i32 %tid.i309, -1
  %321 = icmp ult i32 %320, 63
  br i1 %321, label %lookup_desc.i311, label %skip_dtor.i310

lookup_desc.i311:                                 ; preds = %do_free.i307
  %idx.i312 = zext nneg i32 %tid.i309 to i64
  %slot.i313 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i312
  %desc.i314 = load ptr, ptr %slot.i313, align 8
  %322 = icmp eq ptr %desc.i314, null
  br i1 %322, label %skip_dtor.i310, label %read_dtor.i315

read_dtor.i315:                                   ; preds = %lookup_desc.i311
  %dtorp.i316 = getelementptr inbounds nuw i8, ptr %desc.i314, i64 16
  %dtor.i317 = load ptr, ptr %dtorp.i316, align 8
  %323 = icmp eq ptr %dtor.i317, null
  br i1 %323, label %skip_dtor.i310, label %call_dtor.i318

call_dtor.i318:                                   ; preds = %read_dtor.i315
  tail call void %dtor.i317(ptr nonnull %250)
  br label %skip_dtor.i310

skip_dtor.i310:                                   ; preds = %call_dtor.i318, %read_dtor.i315, %lookup_desc.i311, %do_free.i307
  tail call void @bucle_pool_free(ptr %hdr.i304)
  br label %bucle_arc_release.exit319

bucle_arc_release.exit319:                        ; preds = %bucle_arc_release.exit302, %skip_dtor.i310
  store i64 0, ptr @__bucle.src.5.total, align 8
  store i64 1, ptr @__bucle.src.5.round, align 8
  br label %for.header12.preheader

for.header12.preheader:                           ; preds = %bucle_arc_release.exit319, %for.exit15
  store i64 1, ptr @__bucle.src.1.i, align 8
  br label %for.body13

for.exit11:                                       ; preds = %for.exit15
  %324 = load i64, ptr @__bucle.src.5.total, align 8
  %325 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %324)
  %putchar.i320 = tail call i32 @putchar(i32 10)
  %326 = load ptr, ptr @__bucle.src.1.s, align 8
  %327 = icmp eq ptr %326, null
  br i1 %327, label %bucle_arc_release.exit337, label %do_release.i321

do_release.i321:                                  ; preds = %for.exit11
  %hdr.i322 = getelementptr i8, ptr %326, i64 -16
  %rc.i323 = load i64, ptr %hdr.i322, align 4
  %rc1.i324 = add i64 %rc.i323, -1
  store i64 %rc1.i324, ptr %hdr.i322, align 4
  %328 = icmp eq i64 %rc1.i324, 0
  br i1 %328, label %do_free.i325, label %bucle_arc_release.exit337

do_free.i325:                                     ; preds = %do_release.i321
  %tidp.i326 = getelementptr i8, ptr %326, i64 -8
  %tid.i327 = load i32, ptr %tidp.i326, align 4
  %329 = add i32 %tid.i327, -1
  %330 = icmp ult i32 %329, 63
  br i1 %330, label %lookup_desc.i329, label %skip_dtor.i328

lookup_desc.i329:                                 ; preds = %do_free.i325
  %idx.i330 = zext nneg i32 %tid.i327 to i64
  %slot.i331 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i330
  %desc.i332 = load ptr, ptr %slot.i331, align 8
  %331 = icmp eq ptr %desc.i332, null
  br i1 %331, label %skip_dtor.i328, label %read_dtor.i333

read_dtor.i333:                                   ; preds = %lookup_desc.i329
  %dtorp.i334 = getelementptr inbounds nuw i8, ptr %desc.i332, i64 16
  %dtor.i335 = load ptr, ptr %dtorp.i334, align 8
  %332 = icmp eq ptr %dtor.i335, null
  br i1 %332, label %skip_dtor.i328, label %call_dtor.i336

call_dtor.i336:                                   ; preds = %read_dtor.i333
  tail call void %dtor.i335(ptr nonnull %326)
  br label %skip_dtor.i328

skip_dtor.i328:                                   ; preds = %call_dtor.i336, %read_dtor.i333, %lookup_desc.i329, %do_free.i325
  tail call void @bucle_pool_free(ptr %hdr.i322)
  br label %bucle_arc_release.exit337

bucle_arc_release.exit337:                        ; preds = %for.exit11, %do_release.i321, %skip_dtor.i328
  %333 = load ptr, ptr @__bucle.src.5.saved, align 8
  %334 = icmp eq ptr %333, null
  br i1 %334, label %bucle_arc_release.exit354, label %do_release.i338

do_release.i338:                                  ; preds = %bucle_arc_release.exit337
  %hdr.i339 = getelementptr i8, ptr %333, i64 -16
  %rc.i340 = load i64, ptr %hdr.i339, align 4
  %rc1.i341 = add i64 %rc.i340, -1
  store i64 %rc1.i341, ptr %hdr.i339, align 4
  %335 = icmp eq i64 %rc1.i341, 0
  br i1 %335, label %do_free.i342, label %bucle_arc_release.exit354

do_free.i342:                                     ; preds = %do_release.i338
  %tidp.i343 = getelementptr i8, ptr %333, i64 -8
  %tid.i344 = load i32, ptr %tidp.i343, align 4
  %336 = add i32 %tid.i344, -1
  %337 = icmp ult i32 %336, 63
  br i1 %337, label %lookup_desc.i346, label %skip_dtor.i345

lookup_desc.i346:                                 ; preds = %do_free.i342
  %idx.i347 = zext nneg i32 %tid.i344 to i64
  %slot.i348 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i347
  %desc.i349 = load ptr, ptr %slot.i348, align 8
  %338 = icmp eq ptr %desc.i349, null
  br i1 %338, label %skip_dtor.i345, label %read_dtor.i350

read_dtor.i350:                                   ; preds = %lookup_desc.i346
  %dtorp.i351 = getelementptr inbounds nuw i8, ptr %desc.i349, i64 16
  %dtor.i352 = load ptr, ptr %dtorp.i351, align 8
  %339 = icmp eq ptr %dtor.i352, null
  br i1 %339, label %skip_dtor.i345, label %call_dtor.i353

call_dtor.i353:                                   ; preds = %read_dtor.i350
  tail call void %dtor.i352(ptr nonnull %333)
  br label %skip_dtor.i345

skip_dtor.i345:                                   ; preds = %call_dtor.i353, %read_dtor.i350, %lookup_desc.i346, %do_free.i342
  tail call void @bucle_pool_free(ptr %hdr.i339)
  br label %bucle_arc_release.exit354

bucle_arc_release.exit354:                        ; preds = %bucle_arc_release.exit337, %do_release.i338, %skip_dtor.i345
  %340 = load ptr, ptr @__bucle.src.4.part, align 8
  %341 = icmp eq ptr %340, null
  br i1 %341, label %bucle_arc_release.exit371, label %do_release.i355

do_release.i355:                                  ; preds = %bucle_arc_release.exit354
  %hdr.i356 = getelementptr i8, ptr %340, i64 -16
  %rc.i357 = load i64, ptr %hdr.i356, align 4
  %rc1.i358 = add i64 %rc.i357, -1
  store i64 %rc1.i358, ptr %hdr.i356, align 4
  %342 = icmp eq i64 %rc1.i358, 0
  br i1 %342, label %do_free.i359, label %bucle_arc_release.exit371

do_free.i359:                                     ; preds = %do_release.i355
  %tidp.i360 = getelementptr i8, ptr %340, i64 -8
  %tid.i361 = load i32, ptr %tidp.i360, align 4
  %343 = add i32 %tid.i361, -1
  %344 = icmp ult i32 %343, 63
  br i1 %344, label %lookup_desc.i363, label %skip_dtor.i362

lookup_desc.i363:                                 ; preds = %do_free.i359
  %idx.i364 = zext nneg i32 %tid.i361 to i64
  %slot.i365 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i364
  %desc.i366 = load ptr, ptr %slot.i365, align 8
  %345 = icmp eq ptr %desc.i366, null
  br i1 %345, label %skip_dtor.i362, label %read_dtor.i367

read_dtor.i367:                                   ; preds = %lookup_desc.i363
  %dtorp.i368 = getelementptr inbounds nuw i8, ptr %desc.i366, i64 16
  %dtor.i369 = load ptr, ptr %dtorp.i368, align 8
  %346 = icmp eq ptr %dtor.i369, null
  br i1 %346, label %skip_dtor.i362, label %call_dtor.i370

call_dtor.i370:                                   ; preds = %read_dtor.i367
  tail call void %dtor.i369(ptr nonnull %340)
  br label %skip_dtor.i362

skip_dtor.i362:                                   ; preds = %call_dtor.i370, %read_dtor.i367, %lookup_desc.i363, %do_free.i359
  tail call void @bucle_pool_free(ptr %hdr.i356)
  br label %bucle_arc_release.exit371

bucle_arc_release.exit371:                        ; preds = %bucle_arc_release.exit354, %do_release.i355, %skip_dtor.i362
  %347 = load ptr, ptr @__bucle.src.6.digits, align 8
  %348 = icmp eq ptr %347, null
  br i1 %348, label %bucle_arc_release.exit388, label %do_release.i372

do_release.i372:                                  ; preds = %bucle_arc_release.exit371
  %hdr.i373 = getelementptr i8, ptr %347, i64 -16
  %rc.i374 = load i64, ptr %hdr.i373, align 4
  %rc1.i375 = add i64 %rc.i374, -1
  store i64 %rc1.i375, ptr %hdr.i373, align 4
  %349 = icmp eq i64 %rc1.i375, 0
  br i1 %349, label %do_free.i376, label %bucle_arc_release.exit388

do_free.i376:                                     ; preds = %do_release.i372
  %tidp.i377 = getelementptr i8, ptr %347, i64 -8
  %tid.i378 = load i32, ptr %tidp.i377, align 4
  %350 = add i32 %tid.i378, -1
  %351 = icmp ult i32 %350, 63
  br i1 %351, label %lookup_desc.i380, label %skip_dtor.i379

lookup_desc.i380:                                 ; preds = %do_free.i376
  %idx.i381 = zext nneg i32 %tid.i378 to i64
  %slot.i382 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i381
  %desc.i383 = load ptr, ptr %slot.i382, align 8
  %352 = icmp eq ptr %desc.i383, null
  br i1 %352, label %skip_dtor.i379, label %read_dtor.i384

read_dtor.i384:                                   ; preds = %lookup_desc.i380
  %dtorp.i385 = getelementptr inbounds nuw i8, ptr %desc.i383, i64 16
  %dtor.i386 = load ptr, ptr %dtorp.i385, align 8
  %353 = icmp eq ptr %dtor.i386, null
  br i1 %353, label %skip_dtor.i379, label %call_dtor.i387

call_dtor.i387:                                   ; preds = %read_dtor.i384
  tail call void %dtor.i386(ptr nonnull %347)
  br label %skip_dtor.i379

skip_dtor.i379:                                   ; preds = %call_dtor.i387, %read_dtor.i384, %lookup_desc.i380, %do_free.i376
  tail call void @bucle_pool_free(ptr %hdr.i373)
  br label %bucle_arc_release.exit388

bucle_arc_release.exit388:                        ; preds = %bucle_arc_release.exit371, %do_release.i372, %skip_dtor.i379
  %354 = load ptr, ptr @__bucle.src.4.held, align 8
  %355 = icmp eq ptr %354, null
  br i1 %355, label %bucle_arc_release.exit405, label %do_release.i389

do_release.i389:                                  ; preds = %bucle_arc_release.exit388
  %hdr.i390 = getelementptr i8, ptr %354, i64 -16
  %rc.i391 = load i64, ptr %hdr.i390, align 4
  %rc1.i392 = add i64 %rc.i391, -1
  store i64 %rc1.i392, ptr %hdr.i390, align 4
  %356 = icmp eq i64 %rc1.i392, 0
  br i1 %356, label %do_free.i393, label %bucle_arc_release.exit405

do_free.i393:                                     ; preds = %do_release.i389
  %tidp.i394 = getelementptr i8, ptr %354, i64 -8
  %tid.i395 = load i32, ptr %tidp.i394, align 4
  %357 = add i32 %tid.i395, -1
  %358 = icmp ult i32 %357, 63
  br i1 %358, label %lookup_desc.i397, label %skip_dtor.i396

lookup_desc.i397:                                 ; preds = %do_free.i393
  %idx.i398 = zext nneg i32 %tid.i395 to i64
  %slot.i399 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i398
  %desc.i400 = load ptr, ptr %slot.i399, align 8
  %359 = icmp eq ptr %desc.i400, null
  br i1 %359, label %skip_dtor.i396, label %read_dtor.i401

read_dtor.i401:                                   ; preds = %lookup_desc.i397
  %dtorp.i402 = getelementptr inbounds nuw i8, ptr %desc.i400, i64 16
  %dtor.i403 = load ptr, ptr %dtorp.i402, align 8
  %360 = icmp eq ptr %dtor.i403, null
  br i1 %360, label %skip_dtor.i396, label %call_dtor.i404

call_dtor.i404:                                   ; preds = %read_dtor.i401
  tail call void %dtor.i403(ptr nonnull %354)
  br label %skip_dtor.i396

skip_dtor.i396:                                   ; preds = %call_dtor.i404, %read_dtor.i401, %lookup_desc.i397, %do_free.i393
  tail call void @bucle_pool_free(ptr %hdr.i390)
  br label %bucle_arc_release.exit405

bucle_arc_release.exit405:                        ; preds = %bucle_arc_release.exit388, %do_release.i389, %skip_dtor.i396
  ret i32 0

for.body13:                                       ; preds = %for.header12.preheader, %dispose.done23
  %361 = tail call dereferenceable_or_null(16) ptr @bucle_pool_malloc(i64 16)
  %362 = icmp eq ptr %361, null
  br i1 %362, label %oom.err16, label %oom.ok17

for.exit15:                                       ; preds = %dispose.done23
  %363 = load i64, ptr @__bucle.src.5.round, align 8
  %364 = add i64 %363, 1
  store i64 %364, ptr @__bucle.src.5.round, align 8
  %365 = icmp slt i64 %364, 4
  br i1 %365, label %for.header12.preheader, label %for.exit11

oom.err16:                                        ; preds = %for.body13
  tail call void @bucle_rt_out_of_memory(ptr nonnull @.str.lit.146)
  unreachable

oom.ok17:                                         ; preds = %for.body13
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %361, i8 0, i64 16, i1 false)
  store ptr %361, ptr @__bucle.src.1.p, align 8
  %366 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 5)
  %367 = getelementptr inbounds nuw i8, ptr %366, i64 16
  %368 = load ptr, ptr %367, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(5) %368, ptr noundef nonnull align 1 dereferenceable(5) @.str.lit.124, i64 5, i1 false)
  %369 = load ptr, ptr %367, align 8, !tbaa !18
  %370 = getelementptr inbounds nuw i8, ptr %369, i64 5
  store i8 0, ptr %370, align 1, !tbaa !23
  store i64 5, ptr %366, align 8, !tbaa !24
  %371 = load ptr, ptr @__bucle.src.4.part, align 8
  %372 = load i64, ptr @__bucle.src.1.i, align 8
  %373 = srem i64 %372, 40
  %374 = icmp eq ptr %371, null
  br i1 %374, label %377, label %375

375:                                              ; preds = %oom.ok17
  %376 = load i64, ptr %371, align 8, !tbaa !24
  br label %377

377:                                              ; preds = %375, %oom.ok17
  %378 = phi i64 [ %376, %375 ], [ 0, %oom.ok17 ]
  %379 = tail call i64 @llvm.smin.i64(i64 %373, i64 %378)
  %380 = tail call i64 @llvm.smax.i64(i64 %379, i64 0)
  %381 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %380)
  %382 = getelementptr inbounds nuw i8, ptr %381, i64 16
  %383 = load ptr, ptr %382, align 8, !tbaa !18
  br i1 %374, label %pascal_string_copy.exit406, label %384

384:                                              ; preds = %377
  %385 = getelementptr inbounds nuw i8, ptr %371, i64 16
  %386 = load ptr, ptr %385, align 8, !tbaa !18
  br label %pascal_string_copy.exit406

pascal_string_copy.exit406:                       ; preds = %377, %384
  %387 = phi ptr [ %386, %384 ], [ @kPascalEmptyStringData, %377 ]
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %383, ptr align 1 %387, i64 %380, i1 false)
  %388 = load ptr, ptr %382, align 8, !tbaa !18
  %389 = getelementptr inbounds nuw i8, ptr %388, i64 %380
  store i8 0, ptr %389, align 1, !tbaa !23
  store i64 %380, ptr %381, align 8, !tbaa !24
  %390 = load i64, ptr %366, align 8, !tbaa !24
  %391 = add i64 %390, %380
  %392 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %391)
  %393 = getelementptr inbounds nuw i8, ptr %392, i64 16
  %394 = load ptr, ptr %393, align 8, !tbaa !18
  %395 = load ptr, ptr %367, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %394, ptr align 1 %395, i64 %390, i1 false)
  %396 = load ptr, ptr %393, align 8, !tbaa !18
  %397 = load ptr, ptr %382, align 8, !tbaa !18
  %398 = getelementptr inbounds i8, ptr %396, i64 %390
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %398, ptr align 1 %397, i64 %380, i1 false)
  %399 = load ptr, ptr %393, align 8, !tbaa !18
  %400 = getelementptr inbounds i8, ptr %399, i64 %391
  store i8 0, ptr %400, align 1, !tbaa !23
  store i64 %391, ptr %392, align 8, !tbaa !24
  %401 = load ptr, ptr @__bucle.src.1.p, align 8
  %hdr.i408 = getelementptr i8, ptr %392, i64 -16
  %rc.i409 = load i64, ptr %hdr.i408, align 8
  %402 = add i64 %rc.i409, 1
  store i64 %402, ptr %hdr.i408, align 8
  %403 = load ptr, ptr %401, align 8
  %404 = icmp eq ptr %403, null
  br i1 %404, label %bucle_arc_release.exit426, label %do_release.i410

do_release.i410:                                  ; preds = %pascal_string_copy.exit406
  %hdr.i411 = getelementptr i8, ptr %403, i64 -16
  %rc.i412 = load i64, ptr %hdr.i411, align 4
  %rc1.i413 = add i64 %rc.i412, -1
  store i64 %rc1.i413, ptr %hdr.i411, align 4
  %405 = icmp eq i64 %rc1.i413, 0
  br i1 %405, label %do_free.i414, label %bucle_arc_release.exit426

do_free.i414:                                     ; preds = %do_release.i410
  %tidp.i415 = getelementptr i8, ptr %403, i64 -8
  %tid.i416 = load i32, ptr %tidp.i415, align 4
  %406 = add i32 %tid.i416, -1
  %407 = icmp ult i32 %406, 63
  br i1 %407, label %lookup_desc.i418, label %skip_dtor.i417

lookup_desc.i418:                                 ; preds = %do_free.i414
  %idx.i419 = zext nneg i32 %tid.i416 to i64
  %slot.i420 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i419
  %desc.i421 = load ptr, ptr %slot.i420, align 8
  %408 = icmp eq ptr %desc.i421, null
  br i1 %408, label %skip_dtor.i417, label %read_dtor.i422

read_dtor.i422:                                   ; preds = %lookup_desc.i418
  %dtorp.i423 = getelementptr inbounds nuw i8, ptr %desc.i421, i64 16
  %dtor.i424 = load ptr, ptr %dtorp.i423, align 8
  %409 = icmp eq ptr %dtor.i424, null
  br i1 %409, label %skip_dtor.i417, label %call_dtor.i425

call_dtor.i425:                                   ; preds = %read_dtor.i422
  tail call void %dtor.i424(ptr nonnull %403)
  br label %skip_dtor.i417

skip_dtor.i417:                                   ; preds = %call_dtor.i425, %read_dtor.i422, %lookup_desc.i418, %do_free.i414
  tail call void @bucle_pool_free(ptr %hdr.i411)
  br label %bucle_arc_release.exit426

bucle_arc_release.exit426:                        ; preds = %pascal_string_copy.exit406, %do_release.i410, %skip_dtor.i417
  store ptr %392, ptr %401, align 8
  %rc.i429 = load i64, ptr %hdr.i408, align 4
  %rc1.i430 = add i64 %rc.i429, -1
  store i64 %rc1.i430, ptr %hdr.i408, align 4
  %410 = icmp eq i64 %rc1.i430, 0
  br i1 %410, label %do_free.i431, label %bucle_arc_release.exit443

do_free.i431:                                     ; preds = %bucle_arc_release.exit426
  %tidp.i432 = getelementptr i8, ptr %392, i64 -8
  %tid.i433 = load i32, ptr %tidp.i432, align 4
  %411 = add i32 %tid.i433, -1
  %412 = icmp ult i32 %411, 63
  br i1 %412, label %lookup_desc.i435, label %skip_dtor.i434

lookup_desc.i435:                                 ; preds = %do_free.i431
  %idx.i436 = zext nneg i32 %tid.i433 to i64
  %slot.i437 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i436
  %desc.i438 = load ptr, ptr %slot.i437, align 8
  %413 = icmp eq ptr %desc.i438, null
  br i1 %413, label %skip_dtor.i434, label %read_dtor.i439

read_dtor.i439:                                   ; preds = %lookup_desc.i435
  %dtorp.i440 = getelementptr inbounds nuw i8, ptr %desc.i438, i64 16
  %dtor.i441 = load ptr, ptr %dtorp.i440, align 8
  %414 = icmp eq ptr %dtor.i441, null
  br i1 %414, label %skip_dtor.i434, label %call_dtor.i442

call_dtor.i442:                                   ; preds = %read_dtor.i439
  tail call void %dtor.i441(ptr nonnull %392)
  br label %skip_dtor.i434

skip_dtor.i434:                                   ; preds = %call_dtor.i442, %read_dtor.i439, %lookup_desc.i435, %do_free.i431
  tail call void @bucle_pool_free(ptr %hdr.i408)
  br label %bucle_arc_release.exit443

bucle_arc_release.exit443:                        ; preds = %bucle_arc_release.exit426, %skip_dtor.i434
  %hdr.i445 = getelementptr i8, ptr %381, i64 -16
  %rc.i446 = load i64, ptr %hdr.i445, align 4
  %rc1.i447 = add i64 %rc.i446, -1
  store i64 %rc1.i447, ptr %hdr.i445, align 4
  %415 = icmp eq i64 %rc1.i447, 0
  br i1 %415, label %do_free.i448, label %bucle_arc_release.exit460

do_free.i448:                                     ; preds = %bucle_arc_release.exit443
  %tidp.i449 = getelementptr i8, ptr %381, i64 -8
  %tid.i450 = load i32, ptr %tidp.i449, align 4
  %416 = add i32 %tid.i450, -1
  %417 = icmp ult i32 %416, 63
  br i1 %417, label %lookup_desc.i452, label %skip_dtor.i451

lookup_desc.i452:                                 ; preds = %do_free.i448
  %idx.i453 = zext nneg i32 %tid.i450 to i64
  %slot.i454 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i453
  %desc.i455 = load ptr, ptr %slot.i454, align 8
  %418 = icmp eq ptr %desc.i455, null
  br i1 %418, label %skip_dtor.i451, label %read_dtor.i456

read_dtor.i456:                                   ; preds = %lookup_desc.i452
  %dtorp.i457 = getelementptr inbounds nuw i8, ptr %desc.i455, i64 16
  %dtor.i458 = load ptr, ptr %dtorp.i457, align 8
  %419 = icmp eq ptr %dtor.i458, null
  br i1 %419, label %skip_dtor.i451, label %call_dtor.i459

call_dtor.i459:                                   ; preds = %read_dtor.i456
  tail call void %dtor.i458(ptr nonnull %381)
  br label %skip_dtor.i451

skip_dtor.i451:                                   ; preds = %call_dtor.i459, %read_dtor.i456, %lookup_desc.i452, %do_free.i448
  tail call void @bucle_pool_free(ptr %hdr.i445)
  br label %bucle_arc_release.exit460

bucle_arc_release.exit460:                        ; preds = %bucle_arc_release.exit443, %skip_dtor.i451
  %hdr.i462 = getelementptr i8, ptr %366, i64 -16
  %rc.i463 = load i64, ptr %hdr.i462, align 4
  %rc1.i464 = add i64 %rc.i463, -1
  store i64 %rc1.i464, ptr %hdr.i462, align 4
  %420 = icmp eq i64 %rc1.i464, 0
  br i1 %420, label %do_free.i465, label %bucle_arc_release.exit477

do_free.i465:                                     ; preds = %bucle_arc_release.exit460
  %tidp.i466 = getelementptr i8, ptr %366, i64 -8
  %tid.i467 = load i32, ptr %tidp.i466, align 4
  %421 = add i32 %tid.i467, -1
  %422 = icmp ult i32 %421, 63
  br i1 %422, label %lookup_desc.i469, label %skip_dtor.i468

lookup_desc.i469:                                 ; preds = %do_free.i465
  %idx.i470 = zext nneg i32 %tid.i467 to i64
  %slot.i471 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i470
  %desc.i472 = load ptr, ptr %slot.i471, align 8
  %423 = icmp eq ptr %desc.i472, null
  br i1 %423, label %skip_dtor.i468, label %read_dtor.i473

read_dtor.i473:                                   ; preds = %lookup_desc.i469
  %dtorp.i474 = getelementptr inbounds nuw i8, ptr %desc.i472, i64 16
  %dtor.i475 = load ptr, ptr %dtorp.i474, align 8
  %424 = icmp eq ptr %dtor.i475, null
  br i1 %424, label %skip_dtor.i468, label %call_dtor.i476

call_dtor.i476:                                   ; preds = %read_dtor.i473
  tail call void %dtor.i475(ptr nonnull %366)
  br label %skip_dtor.i468

skip_dtor.i468:                                   ; preds = %call_dtor.i476, %read_dtor.i473, %lookup_desc.i469, %do_free.i465
  tail call void @bucle_pool_free(ptr %hdr.i462)
  br label %bucle_arc_release.exit477

bucle_arc_release.exit477:                        ; preds = %bucle_arc_release.exit460, %skip_dtor.i468
  %425 = load i64, ptr @__bucle.src.1.i, align 8
  %426 = load ptr, ptr @__bucle.src.1.p, align 8
  %427 = getelementptr inbounds nuw i8, ptr %426, i64 8
  store i64 %425, ptr %427, align 4
  %428 = tail call dereferenceable_or_null(16) ptr @bucle_pool_malloc(i64 16)
  %429 = icmp eq ptr %428, null
  br i1 %429, label %oom.err18, label %oom.ok19

oom.err18:                                        ; preds = %bucle_arc_release.exit477
  tail call void @bucle_rt_out_of_memory(ptr nonnull @.str.lit.146)
  unreachable

oom.ok19:                                         ; preds = %bucle_arc_release.exit477
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %428, i8 0, i64 16, i1 false)
  store ptr %428, ptr @__bucle.src.1.q, align 8
  %430 = load ptr, ptr @__bucle.src.1.p, align 8
  %431 = load ptr, ptr %430, align 8
  %432 = icmp eq ptr %431, null
  br i1 %432, label %bucle_arc_release.exit498, label %bucle_arc_retain.exit481

bucle_arc_retain.exit481:                         ; preds = %oom.ok19
  %hdr.i479 = getelementptr i8, ptr %431, i64 -16
  %rc.i480 = load i64, ptr %hdr.i479, align 4
  %433 = add i64 %rc.i480, 1
  store i64 %433, ptr %hdr.i479, align 4
  %.pr556 = load ptr, ptr %428, align 8
  %434 = icmp eq ptr %.pr556, null
  br i1 %434, label %bucle_arc_release.exit498, label %do_release.i482

do_release.i482:                                  ; preds = %bucle_arc_retain.exit481
  %hdr.i483 = getelementptr i8, ptr %.pr556, i64 -16
  %rc.i484 = load i64, ptr %hdr.i483, align 4
  %rc1.i485 = add i64 %rc.i484, -1
  store i64 %rc1.i485, ptr %hdr.i483, align 4
  %435 = icmp eq i64 %rc1.i485, 0
  br i1 %435, label %do_free.i486, label %bucle_arc_release.exit498

do_free.i486:                                     ; preds = %do_release.i482
  %tidp.i487 = getelementptr i8, ptr %.pr556, i64 -8
  %tid.i488 = load i32, ptr %tidp.i487, align 4
  %436 = add i32 %tid.i488, -1
  %437 = icmp ult i32 %436, 63
  br i1 %437, label %lookup_desc.i490, label %skip_dtor.i489

lookup_desc.i490:                                 ; preds = %do_free.i486
  %idx.i491 = zext nneg i32 %tid.i488 to i64
  %slot.i492 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i491
  %desc.i493 = load ptr, ptr %slot.i492, align 8
  %438 = icmp eq ptr %desc.i493, null
  br i1 %438, label %skip_dtor.i489, label %read_dtor.i494

read_dtor.i494:                                   ; preds = %lookup_desc.i490
  %dtorp.i495 = getelementptr inbounds nuw i8, ptr %desc.i493, i64 16
  %dtor.i496 = load ptr, ptr %dtorp.i495, align 8
  %439 = icmp eq ptr %dtor.i496, null
  br i1 %439, label %skip_dtor.i489, label %call_dtor.i497

call_dtor.i497:                                   ; preds = %read_dtor.i494
  tail call void %dtor.i496(ptr nonnull %.pr556)
  br label %skip_dtor.i489

skip_dtor.i489:                                   ; preds = %call_dtor.i497, %read_dtor.i494, %lookup_desc.i490, %do_free.i486
  tail call void @bucle_pool_free(ptr %hdr.i483)
  br label %bucle_arc_release.exit498

bucle_arc_release.exit498:                        ; preds = %oom.ok19, %bucle_arc_retain.exit481, %do_release.i482, %skip_dtor.i489
  store ptr %431, ptr %428, align 8
  %440 = load ptr, ptr @__bucle.src.1.q, align 8
  %441 = load ptr, ptr %440, align 8
  %442 = icmp eq ptr %441, null
  br i1 %442, label %bucle_arc_retain.exit502, label %do_retain.i499

do_retain.i499:                                   ; preds = %bucle_arc_release.exit498
  %hdr.i500 = getelementptr i8, ptr %441, i64 -16
  %rc.i501 = load i64, ptr %hdr.i500, align 4
  %443 = add i64 %rc.i501, 1
  store i64 %443, ptr %hdr.i500, align 4
  br label %bucle_arc_retain.exit502

bucle_arc_retain.exit502:                         ; preds = %bucle_arc_release.exit498, %do_retain.i499
  %444 = load ptr, ptr @__bucle.src.4.held, align 8
  %445 = icmp eq ptr %444, null
  br i1 %445, label %bucle_arc_release.exit519, label %do_release.i503

do_release.i503:                                  ; preds = %bucle_arc_retain.exit502
  %hdr.i504 = getelementptr i8, ptr %444, i64 -16
  %rc.i505 = load i64, ptr %hdr.i504, align 4
  %rc1.i506 = add i64 %rc.i505, -1
  store i64 %rc1.i506, ptr %hdr.i504, align 4
  %446 = icmp eq i64 %rc1.i506, 0
  br i1 %446, label %do_free.i507, label %bucle_arc_release.exit519

do_free.i507:                                     ; preds = %do_release.i503
  %tidp.i508 = getelementptr i8, ptr %444, i64 -8
  %tid.i509 = load i32, ptr %tidp.i508, align 4
  %447 = add i32 %tid.i509, -1
  %448 = icmp ult i32 %447, 63
  br i1 %448, label %lookup_desc.i511, label %skip_dtor.i510

lookup_desc.i511:                                 ; preds = %do_free.i507
  %idx.i512 = zext nneg i32 %tid.i509 to i64
  %slot.i513 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i512
  %desc.i514 = load ptr, ptr %slot.i513, align 8
  %449 = icmp eq ptr %desc.i514, null
  br i1 %449, label %skip_dtor.i510, label %read_dtor.i515

read_dtor.i515:                                   ; preds = %lookup_desc.i511
  %dtorp.i516 = getelementptr inbounds nuw i8, ptr %desc.i514, i64 16
  %dtor.i517 = load ptr, ptr %dtorp.i516, align 8
  %450 = icmp eq ptr %dtor.i517, null
  br i1 %450, label %skip_dtor.i510, label %call_dtor.i518

call_dtor.i518:                                   ; preds = %read_dtor.i515
  tail call void %dtor.i517(ptr nonnull %444)
  br label %skip_dtor.i510

skip_dtor.i510:                                   ; preds = %call_dtor.i518, %read_dtor.i515, %lookup_desc.i511, %do_free.i507
  tail call void @bucle_pool_free(ptr %hdr.i504)
  br label %bucle_arc_release.exit519

bucle_arc_release.exit519:                        ; preds = %bucle_arc_retain.exit502, %do_release.i503, %skip_dtor.i510
  store ptr %441, ptr @__bucle.src.4.held, align 8
  br i1 %442, label %dispose.release20, label %451

451:                                              ; preds = %bucle_arc_release.exit519
  %452 = load i64, ptr %441, align 8, !tbaa !24
  br label %dispose.release20

dispose.release20:                                ; preds = %451, %bucle_arc_release.exit519
  %453 = phi i64 [ %452, %451 ], [ 0, %bucle_arc_release.exit519 ]
  %454 = load ptr, ptr @__bucle.src.1.q, align 8
  %455 = getelementptr inbounds nuw i8, ptr %454, i64 8
  store i64 %453, ptr %455, align 4
  %456 = load i64, ptr @__bucle.src.5.total, align 8
  %457 = load ptr, ptr @__bucle.src.1.p, align 8
  %458 = getelementptr inbounds nuw i8, ptr %457, i64 8
  %459 = load i64, ptr %458, align 4
  %460 = add i64 %456, %453
  %461 = add i64 %460, %459
  store i64 %461, ptr @__bucle.src.5.total, align 8
  %462 = load ptr, ptr %457, align 8
  %463 = icmp eq ptr %462, null
  br i1 %463, label %dispose.done21, label %do_release.i521

do_release.i521:                                  ; preds = %dispose.release20
  %hdr.i522 = getelementptr i8, ptr %462, i64 -16
  %rc.i523 = load i64, ptr %hdr.i522, align 4
  %rc1.i524 = add i64 %rc.i523, -1
  store i64 %rc1.i524, ptr %hdr.i522, align 4
  %464 = icmp eq i64 %rc1.i524, 0
  br i1 %464, label %do_free.i525, label %dispose.done21

do_free.i525:                                     ; preds = %do_release.i521
  %tidp.i526 = getelementptr i8, ptr %462, i64 -8
  %tid.i527 = load i32, ptr %tidp.i526, align 4
  %465 = add i32 %tid.i527, -1
  %466 = icmp ult i32 %465, 63
  br i1 %466, label %lookup_desc.i529, label %skip_dtor.i528

lookup_desc.i529:                                 ; preds = %do_free.i525
  %idx.i530 = zext nneg i32 %tid.i527 to i64
  %slot.i531 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i530
  %desc.i532 = load ptr, ptr %slot.i531, align 8
  %467 = icmp eq ptr %desc.i532, null
  br i1 %467, label %skip_dtor.i528, label %read_dtor.i533

read_dtor.i533:                                   ; preds = %lookup_desc.i529
  %dtorp.i534 = getelementptr inbounds nuw i8, ptr %desc.i532, i64 16
  %dtor.i535 = load ptr, ptr %dtorp.i534, align 8
  %468 = icmp eq ptr %dtor.i535, null
  br i1 %468, label %skip_dtor.i528, label %call_dtor.i536

call_dtor.i536:                                   ; preds = %read_dtor.i533
  tail call void %dtor.i535(ptr nonnull %462)
  br label %skip_dtor.i528

skip_dtor.i528:                                   ; preds = %call_dtor.i536, %read_dtor.i533, %lookup_desc.i529, %do_free.i525
  tail call void @bucle_pool_free(ptr %hdr.i522)
  br label %dispose.done21

dispose.done21:                                   ; preds = %skip_dtor.i528, %do_release.i521, %dispose.release20
  tail call void @bucle_pool_free(ptr nonnull %457)
  %469 = load ptr, ptr @__bucle.src.1.q, align 8
  %470 = icmp eq ptr %469, null
  br i1 %470, label %dispose.done23, label %dispose.release22

dispose.release22:                                ; preds = %dispose.done21
  %471 = load ptr, ptr %469, align 8
  %472 = icmp eq ptr %471, null
  br i1 %472, label %dispose.done23, label %do_release.i538

do_release.i538:                                  ; preds = %dispose.release22
  %hdr.i539 = getelementptr i8, ptr %471, i64 -16
  %rc.i540 = load i64, ptr %hdr.i539, align 4
  %rc1.i541 = add i64 %rc.i540, -1
  store i64 %rc1.i541, ptr %hdr.i539, align 4
  %473 = icmp eq i64 %rc1.i541, 0
  br i1 %473, label %do_free.i542, label %dispose.done23

do_free.i542:                                     ; preds = %do_release.i538
  %tidp.i543 = getelementptr i8, ptr %471, i64 -8
  %tid.i544 = load i32, ptr %tidp.i543, align 4
  %474 = add i32 %tid.i544, -1
  %475 = icmp ult i32 %474, 63
  br i1 %475, label %lookup_desc.i546, label %skip_dtor.i545

lookup_desc.i546:                                 ; preds = %do_free.i542
  %idx.i547 = zext nneg i32 %tid.i544 to i64
  %slot.i548 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i547
  %desc.i549 = load ptr, ptr %slot.i548, align 8
  %476 = icmp eq ptr %desc.i549, null
  br i1 %476, label %skip_dtor.i545, label %read_dtor.i550

read_dtor.i550:                                   ; preds = %lookup_desc.i546
  %dtorp.i551 = getelementptr inbounds nuw i8, ptr %desc.i549, i64 16
  %dtor.i552 = load ptr, ptr %dtorp.i551, align 8
  %477 = icmp eq ptr %dtor.i552, null
  br i1 %477, label %skip_dtor.i545, label %call_dtor.i553

call_dtor.i553:                                   ; preds = %read_dtor.i550
  tail call void %dtor.i552(ptr nonnull %471)
  br label %skip_dtor.i545

skip_dtor.i545:                                   ; preds = %call_dtor.i553, %read_dtor.i550, %lookup_desc.i546, %do_free.i542
  tail call void @bucle_pool_free(ptr %hdr.i539)
  br label %dispose.done23

dispose.done23:                                   ; preds = %skip_dtor.i545, %do_release.i538, %dispose.release22, %dispose.done21
  tail call void @bucle_pool_free(ptr %469)
  %478 = load i64, ptr @__bucle.src.1.i, align 8
  %479 = add i64 %478, 1
  store i64 %479, ptr @__bucle.src.1.i, align 8
  %480 = icmp slt i64 %479, 2001
  br i1 %480, label %for.body13, label %for.exit15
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

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #4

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
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str, i64 noundef %0) #30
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #30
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

; Function Attrs: nofree nounwind uwtable
define dso_local nonnull ptr @pascal_string_ensure(ptr noundef readnone captures(address_is_null, ret: address, provenance) %0) local_unnamed_addr #7 {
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #30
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

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @pascal_string_length(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #11 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %5, label %3

3:                                                ; preds = %1
  %4 = load i64, ptr %0, align 8, !tbaa !24
  br label %5

5:                                                ; preds = %1, %3
  %6 = phi i64 [ %4, %3 ], [ 0, %1 ]
  ret i64 %6
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local ptr @bucle_string_arc_data(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #11 {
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
define dso_local i64 @bucle_string_arc_length(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #11 {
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
define dso_local noundef ptr @bucle_string_arc_length_address(ptr noundef readnone returned captures(ret: address, provenance) %0) local_unnamed_addr #12 {
  ret ptr %0
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @bucle_string_arc_capacity(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #11 {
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
define dso_local noundef nonnull ptr @bucle_string_arc_from_bytes(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #9 {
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
define dso_local void @bucle_string_arc_reserve(ptr noundef captures(address) %0, i64 noundef %1) local_unnamed_addr #13 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load i64, ptr %3, align 8, !tbaa !25
  %5 = icmp ugt i64 %1, %4
  br i1 %5, label %6, label %31

6:                                                ; preds = %2
  %7 = icmp ugt i64 %1, 9223372036854775791
  br i1 %7, label %8, label %9

8:                                                ; preds = %6
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str, i64 noundef %1) #30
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
  %17 = tail call ptr @bucle_pool_malloc(i64 noundef range(i64 0, -15) %11) #31
  %18 = icmp eq ptr %17, null
  br i1 %18, label %19, label %20

19:                                               ; preds = %16
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #30
  unreachable

20:                                               ; preds = %16
  %21 = load ptr, ptr %12, align 8, !tbaa !18
  %22 = load i64, ptr %0, align 8, !tbaa !24
  %23 = add i64 %22, 1
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %17, ptr align 1 %21, i64 %23, i1 false)
  br label %28

24:                                               ; preds = %9
  %25 = tail call ptr @bucle_pool_realloc(ptr noundef %13, i64 noundef range(i64 0, -15) %11) #32
  %26 = icmp eq ptr %25, null
  br i1 %26, label %27, label %28

27:                                               ; preds = %24
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #30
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
declare i64 @llvm.umax.i64(i64, i64) #14

; Function Attrs: mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @realloc(ptr allocptr noundef captures(none), i64 noundef) local_unnamed_addr #15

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
define dso_local nonnull ptr @pascal_string_copy(ptr noundef readonly captures(address_is_null) %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #9 {
  %4 = tail call i64 @llvm.smax.i64(i64 %1, i64 1)
  %5 = add nsw i64 %4, -1
  %6 = icmp eq ptr %0, null
  br i1 %6, label %9, label %7

7:                                                ; preds = %3
  %8 = load i64, ptr %0, align 8, !tbaa !24
  br label %9

9:                                                ; preds = %3, %7
  %10 = phi i64 [ %8, %7 ], [ 0, %3 ]
  %11 = sub i64 %10, %5
  %12 = tail call i64 @llvm.smin.i64(i64 %2, i64 %11)
  %13 = tail call i64 @llvm.smax.i64(i64 %12, i64 0)
  %14 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %13)
  %15 = getelementptr inbounds nuw i8, ptr %14, i64 16
  %16 = load ptr, ptr %15, align 8, !tbaa !18
  br i1 %6, label %20, label %17

17:                                               ; preds = %9
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %19 = load ptr, ptr %18, align 8, !tbaa !18
  br label %20

20:                                               ; preds = %9, %17
  %21 = phi ptr [ %19, %17 ], [ @kPascalEmptyStringData, %9 ]
  %22 = getelementptr inbounds nuw i8, ptr %21, i64 %5
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %16, ptr align 1 %22, i64 %13, i1 false)
  %23 = load ptr, ptr %15, align 8, !tbaa !18
  %24 = getelementptr inbounds nuw i8, ptr %23, i64 %13
  store i8 0, ptr %24, align 1, !tbaa !23
  store i64 %13, ptr %14, align 8, !tbaa !24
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
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.1, i64 noundef %23) #30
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
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.1, i64 noundef range(i64 0, -15) %28) #30
  unreachable

36:                                               ; preds = %34
  %37 = tail call i64 @llvm.umax.i64(i64 range(i64 0, -15) %28, i64 1)
  %38 = tail call ptr @bucle_pool_malloc(i64 noundef range(i64 0, -15) %37) #31
  %39 = icmp eq ptr %38, null
  br i1 %39, label %40, label %41

40:                                               ; preds = %36
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.1) #30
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
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.1, i64 noundef range(i64 0, -15) %28) #30
  unreachable

47:                                               ; preds = %45
  %48 = tail call range(i64 0, -15) i64 @llvm.umax.i64(i64 range(i64 0, -15) %28, i64 1)
  %49 = tail call ptr @bucle_pool_realloc(ptr noundef %30, i64 noundef range(i64 0, -15) %48) #32
  %50 = icmp eq ptr %49, null
  br i1 %50, label %51, label %52

51:                                               ; preds = %47
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.1) #30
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
declare void @llvm.memmove.p0.p0.i64(ptr writeonly captures(none), ptr readonly captures(none), i64, i1 immarg) #10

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
define dso_local void @write_cstr(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #9 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %6, label %3

3:                                                ; preds = %1
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %5 = load ptr, ptr %4, align 8, !tbaa !18
  br label %6

6:                                                ; preds = %1, %3
  %7 = phi ptr [ %5, %3 ], [ @kPascalEmptyStringData, %1 ]
  %8 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.45, ptr noundef %7) #30
  ret void
}

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #17

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #18

; Function Attrs: nounwind uwtable
define dso_local nonnull ptr @bucle_string_arc_append(ptr noundef %0, ptr noundef %1, i64 noundef %2) local_unnamed_addr #19 {
  %4 = icmp eq ptr %0, null
  br i1 %4, label %10, label %bucle_arc_refcount.exit

bucle_arc_refcount.exit:                          ; preds = %3
  %hdr.i = getelementptr i8, ptr %0, i64 -16
  %5 = load i64, ptr %hdr.i, align 4
  %6 = icmp eq i64 %5, 1
  br i1 %6, label %bucle_string_arc_capacity.exit, label %bucle_string_arc_length.exit

bucle_string_arc_length.exit:                     ; preds = %bucle_arc_refcount.exit
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %8 = load ptr, ptr %7, align 8, !tbaa !18
  %9 = load i64, ptr %0, align 8, !tbaa !24
  br label %10

10:                                               ; preds = %3, %bucle_string_arc_length.exit
  %11 = phi ptr [ %8, %bucle_string_arc_length.exit ], [ @.str.1.24, %3 ]
  %12 = phi i64 [ %9, %bucle_string_arc_length.exit ], [ 0, %3 ]
  %13 = add i64 %12, %2
  %14 = add i64 %13, 1
  %15 = icmp slt i64 %14, 0
  br i1 %15, label %16, label %17

16:                                               ; preds = %10
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.23, i64 noundef %14) #30
  unreachable

17:                                               ; preds = %10
  %18 = tail call i64 @llvm.umax.i64(i64 %14, i64 1)
  %19 = tail call ptr @bucle_pool_malloc(i64 noundef %18) #31
  %20 = icmp eq ptr %19, null
  br i1 %20, label %21, label %22

21:                                               ; preds = %17
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.23) #30
  unreachable

22:                                               ; preds = %17
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %19, ptr readonly align 1 %11, i64 %12, i1 false)
  %23 = getelementptr inbounds i8, ptr %19, i64 %12
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %23, ptr readonly align 1 %1, i64 %2, i1 false)
  %24 = getelementptr inbounds i8, ptr %19, i64 %13
  store i8 0, ptr %24, align 1, !tbaa !23
  %25 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %13)
  %26 = getelementptr inbounds nuw i8, ptr %25, i64 16
  %27 = load ptr, ptr %26, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %27, ptr nonnull readonly align 1 %19, i64 %13, i1 false)
  %28 = load ptr, ptr %26, align 8, !tbaa !18
  %29 = getelementptr inbounds i8, ptr %28, i64 %13
  store i8 0, ptr %29, align 1, !tbaa !23
  store i64 %13, ptr %25, align 8, !tbaa !24
  tail call void @bucle_pool_free(ptr noundef nonnull %19)
  br i1 %4, label %bucle_arc_release.exit, label %do_release.i

do_release.i:                                     ; preds = %22
  %hdr.i7 = getelementptr i8, ptr %0, i64 -16
  %rc.i = load i64, ptr %hdr.i7, align 4
  %rc1.i = add i64 %rc.i, -1
  store i64 %rc1.i, ptr %hdr.i7, align 4
  %30 = icmp eq i64 %rc1.i, 0
  br i1 %30, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %do_release.i
  %tidp.i = getelementptr i8, ptr %0, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %31 = add i32 %tid.i, -1
  %32 = icmp ult i32 %31, 63
  br i1 %32, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %33 = icmp eq ptr %desc.i, null
  br i1 %33, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %34 = icmp eq ptr %dtor.i, null
  br i1 %34, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %0) #30
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @bucle_pool_free(ptr %hdr.i7)
  br label %bucle_arc_release.exit

bucle_string_arc_capacity.exit:                   ; preds = %bucle_arc_refcount.exit
  %35 = load i64, ptr %0, align 8, !tbaa !24
  %36 = add i64 %35, %2
  %37 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %38 = load i64, ptr %37, align 8, !tbaa !25
  %39 = icmp sgt i64 %36, %38
  br i1 %39, label %bucle_string_arc_data.exit9, label %bucle_string_arc_data.exit11

bucle_string_arc_data.exit9:                      ; preds = %bucle_string_arc_capacity.exit
  %40 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %41 = load ptr, ptr %40, align 8, !tbaa !18
  %42 = ptrtoint ptr %1 to i64
  %43 = ptrtoint ptr %41 to i64
  %44 = sub i64 %42, %43
  %45 = icmp ugt i64 %44, %38
  %46 = icmp sgt i64 %38, 4611686018427387903
  %47 = shl i64 %38, 1
  %48 = tail call i64 @llvm.smax.i64(i64 %47, i64 %36)
  %49 = select i1 %46, i64 %36, i64 %48
  tail call void @bucle_string_arc_reserve(ptr noundef nonnull %0, i64 noundef %49) #30
  br i1 %45, label %bucle_string_arc_data.exit11, label %bucle_string_arc_data.exit10

bucle_string_arc_data.exit10:                     ; preds = %bucle_string_arc_data.exit9
  %50 = load ptr, ptr %40, align 8, !tbaa !18
  %51 = getelementptr inbounds i8, ptr %50, i64 %44
  br label %bucle_string_arc_data.exit11

bucle_string_arc_data.exit11:                     ; preds = %bucle_string_arc_data.exit9, %bucle_string_arc_data.exit10, %bucle_string_arc_capacity.exit
  %52 = phi ptr [ %1, %bucle_string_arc_capacity.exit ], [ %51, %bucle_string_arc_data.exit10 ], [ %1, %bucle_string_arc_data.exit9 ]
  %53 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %54 = load ptr, ptr %53, align 8, !tbaa !18
  %55 = getelementptr inbounds i8, ptr %54, i64 %35
  tail call void @llvm.memmove.p0.p0.i64(ptr align 1 %55, ptr align 1 %52, i64 %2, i1 false)
  %56 = getelementptr inbounds i8, ptr %54, i64 %36
  store i8 0, ptr %56, align 1, !tbaa !23
  store i64 %36, ptr %0, align 8, !tbaa !26
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %skip_dtor.i, %do_release.i, %22, %bucle_string_arc_data.exit11
  %57 = phi ptr [ %0, %bucle_string_arc_data.exit11 ], [ %25, %22 ], [ %25, %do_release.i ], [ %25, %skip_dtor.i ]
  ret ptr %57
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
define dso_local noundef ptr @bucle_string_arc_unique(ptr noundef %0) local_unnamed_addr #19 {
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
  tail call void %dtor.i(ptr nonnull %0) #30
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @bucle_pool_free(ptr %hdr.i)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %skip_dtor.i, %do_release.i, %1, %bucle_arc_refcount.exit
  %18 = phi ptr [ null, %1 ], [ %0, %bucle_arc_refcount.exit ], [ %8, %do_release.i ], [ %8, %skip_dtor.i ]
  ret ptr %18
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #21 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.45, ptr noundef nonnull @.str.30) #30
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.45, ptr noundef %0) #30
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #33
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #21 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.45, ptr noundef nonnull @.str.2.43) #30
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.45, ptr noundef %0) #30
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.45, ptr noundef nonnull @.str.3.33) #30
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %1) #30
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.54)
  tail call void @exit(i32 noundef 1) #33
  unreachable
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias ptr @bucle_pool_malloc(i64 noundef %0) local_unnamed_addr #22 {
  %2 = icmp ult i64 %0, 257
  br i1 %2, label %3, label %87

3:                                                ; preds = %1
  %4 = add nuw nsw i64 %0, 15
  %5 = lshr i64 %4, 4
  %6 = tail call range(i64 0, 17) i64 @llvm.umax.i64(i64 %5, i64 1)
  %7 = shl nuw nsw i64 %6, 4
  %8 = add nuw nsw i64 %7, 16
  %9 = getelementptr inbounds nuw ptr, ptr @pool_current_page, i64 %6
  %10 = load ptr, ptr %9, align 8, !tbaa !27
  %11 = icmp eq ptr %10, null
  br i1 %11, label %25, label %12

12:                                               ; preds = %3
  %13 = getelementptr inbounds nuw i8, ptr %10, i64 16
  %14 = load ptr, ptr %13, align 8, !tbaa !29
  %15 = icmp eq ptr %14, null
  br i1 %15, label %16, label %71

16:                                               ; preds = %12
  %17 = getelementptr inbounds nuw i8, ptr %10, i64 32
  %18 = load ptr, ptr %17, align 8, !tbaa !32
  %19 = getelementptr inbounds nuw i8, ptr %10, i64 24
  %20 = load ptr, ptr %19, align 8, !tbaa !33
  %21 = ptrtoint ptr %18 to i64
  %22 = ptrtoint ptr %20 to i64
  %23 = sub i64 %21, %22
  %24 = icmp ult i64 %23, %8
  br i1 %24, label %25, label %76

25:                                               ; preds = %16, %3
  %26 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %6
  %27 = load ptr, ptr %26, align 8, !tbaa !27
  %28 = icmp eq ptr %27, null
  br i1 %28, label %44, label %29

29:                                               ; preds = %25
  %30 = getelementptr inbounds nuw i8, ptr %27, i64 8
  %31 = load ptr, ptr %30, align 8, !tbaa !34
  %32 = icmp eq ptr %31, null
  %33 = load ptr, ptr %27, align 8, !tbaa !35
  br i1 %32, label %35, label %34

34:                                               ; preds = %29
  store ptr %33, ptr %31, align 8, !tbaa !35
  br label %40

35:                                               ; preds = %29
  %36 = getelementptr inbounds nuw i8, ptr %27, i64 44
  %37 = load i32, ptr %36, align 4, !tbaa !36
  %38 = zext i32 %37 to i64
  %39 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %38
  store ptr %33, ptr %39, align 8, !tbaa !27
  br label %40

40:                                               ; preds = %35, %34
  %41 = icmp eq ptr %33, null
  br i1 %41, label %66, label %42

42:                                               ; preds = %40
  %43 = getelementptr inbounds nuw i8, ptr %33, i64 8
  store ptr %31, ptr %43, align 8, !tbaa !34
  br label %66

44:                                               ; preds = %25
  %45 = load ptr, ptr @pool_empty_pages, align 8, !tbaa !27
  %46 = icmp eq ptr %45, null
  br i1 %46, label %51, label %47

47:                                               ; preds = %44
  %48 = load ptr, ptr %45, align 8, !tbaa !35
  store ptr %48, ptr @pool_empty_pages, align 8, !tbaa !27
  %49 = load i32, ptr @pool_empty_count, align 4, !tbaa !9
  %50 = add i32 %49, -1
  store i32 %50, ptr @pool_empty_count, align 4, !tbaa !9
  br label %57

51:                                               ; preds = %44
  %52 = tail call dereferenceable_or_null(65536) ptr @malloc(i64 noundef 65536) #31
  %53 = icmp eq ptr %52, null
  br i1 %53, label %98, label %54

54:                                               ; preds = %51
  %55 = getelementptr inbounds nuw i8, ptr %52, i64 65536
  %56 = getelementptr inbounds nuw i8, ptr %52, i64 32
  store ptr %55, ptr %56, align 8, !tbaa !32
  br label %57

57:                                               ; preds = %47, %54
  %58 = phi ptr [ %45, %47 ], [ %52, %54 ]
  %59 = getelementptr inbounds nuw i8, ptr %58, i64 48
  store i32 0, ptr %59, align 8, !tbaa !37
  %60 = trunc nuw nsw i64 %6 to i32
  %61 = getelementptr inbounds nuw i8, ptr %58, i64 44
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %58, i8 0, i64 16, i1 false)
  store i32 %60, ptr %61, align 4, !tbaa !36
  %62 = getelementptr inbounds nuw i8, ptr %58, i64 16
  store ptr null, ptr %62, align 8, !tbaa !29
  %63 = getelementptr inbounds nuw i8, ptr %58, i64 64
  %64 = getelementptr inbounds nuw i8, ptr %58, i64 24
  store ptr %63, ptr %64, align 8, !tbaa !33
  %65 = getelementptr inbounds nuw i8, ptr %58, i64 40
  store i32 0, ptr %65, align 8, !tbaa !38
  store ptr %58, ptr %9, align 8, !tbaa !27
  br label %76

66:                                               ; preds = %42, %40
  %67 = getelementptr inbounds nuw i8, ptr %27, i64 48
  store i32 0, ptr %67, align 8, !tbaa !37
  %68 = getelementptr inbounds nuw i8, ptr %27, i64 16
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %27, i8 0, i64 16, i1 false)
  %69 = load ptr, ptr %68, align 8, !tbaa !29
  store ptr %27, ptr %9, align 8, !tbaa !27
  %70 = icmp eq ptr %69, null
  br i1 %70, label %._crit_edge, label %71

._crit_edge:                                      ; preds = %66
  %.phi.trans.insert = getelementptr inbounds nuw i8, ptr %27, i64 24
  %.pre = load ptr, ptr %.phi.trans.insert, align 8, !tbaa !33
  br label %76

71:                                               ; preds = %12, %66
  %72 = phi ptr [ %27, %66 ], [ %10, %12 ]
  %73 = phi ptr [ %69, %66 ], [ %14, %12 ]
  %74 = getelementptr inbounds nuw i8, ptr %72, i64 16
  %75 = load ptr, ptr %73, align 8, !tbaa !39
  store ptr %75, ptr %74, align 8, !tbaa !29
  br label %81

76:                                               ; preds = %._crit_edge, %16, %57
  %77 = phi ptr [ %63, %57 ], [ %.pre, %._crit_edge ], [ %20, %16 ]
  %78 = phi ptr [ %58, %57 ], [ %27, %._crit_edge ], [ %10, %16 ]
  %79 = getelementptr inbounds nuw i8, ptr %78, i64 24
  %80 = getelementptr inbounds nuw i8, ptr %77, i64 %8
  store ptr %80, ptr %79, align 8, !tbaa !33
  br label %81

81:                                               ; preds = %76, %71
  %82 = phi ptr [ %72, %71 ], [ %78, %76 ]
  %83 = phi ptr [ %73, %71 ], [ %77, %76 ]
  %84 = getelementptr inbounds nuw i8, ptr %82, i64 40
  %85 = load i32, ptr %84, align 8, !tbaa !38
  %86 = add i32 %85, 1
  store i32 %86, ptr %84, align 8, !tbaa !38
  store ptr %82, ptr %83, align 8, !tbaa !41
  br label %94

87:                                               ; preds = %1
  %88 = icmp ugt i64 %0, -17
  br i1 %88, label %98, label %89

89:                                               ; preds = %87
  %90 = add nuw i64 %0, 16
  %91 = tail call ptr @malloc(i64 noundef range(i64 273, 0) %90) #31
  %92 = icmp eq ptr %91, null
  br i1 %92, label %98, label %93

93:                                               ; preds = %89
  store ptr null, ptr %91, align 8, !tbaa !41
  br label %94

94:                                               ; preds = %81, %93
  %95 = phi ptr [ %91, %93 ], [ %83, %81 ]
  %96 = getelementptr inbounds nuw i8, ptr %95, i64 8
  store i64 5498700876338124098, ptr %96, align 8, !tbaa !43
  %97 = getelementptr inbounds nuw i8, ptr %95, i64 16
  br label %98

98:                                               ; preds = %94, %51, %89, %87
  %99 = phi ptr [ null, %87 ], [ null, %89 ], [ null, %51 ], [ %97, %94 ]
  ret ptr %99
}

; Function Attrs: nounwind allockind("free") uwtable
define dso_local void @bucle_pool_free(ptr allocptr noundef %0) local_unnamed_addr #23 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %64, label %3

3:                                                ; preds = %1
  %4 = getelementptr inbounds i8, ptr %0, i64 -8
  %5 = load i64, ptr %4, align 8, !tbaa !43
  %6 = icmp eq i64 %5, 5498700876338124098
  br i1 %6, label %8, label %7, !prof !44

7:                                                ; preds = %3
  tail call fastcc void @pool_foreign_block(ptr noundef nonnull @.str.41) #34
  unreachable

8:                                                ; preds = %3
  %9 = getelementptr inbounds i8, ptr %0, i64 -16
  %10 = load ptr, ptr %9, align 8, !tbaa !41
  %11 = icmp eq ptr %10, null
  br i1 %11, label %12, label %13

12:                                               ; preds = %8
  tail call void @free(ptr noundef nonnull %9)
  br label %64

13:                                               ; preds = %8
  %14 = getelementptr inbounds nuw i8, ptr %10, i64 16
  %15 = load ptr, ptr %14, align 8, !tbaa !29
  store ptr %15, ptr %9, align 8, !tbaa !39
  store ptr %9, ptr %14, align 8, !tbaa !29
  %16 = getelementptr inbounds nuw i8, ptr %10, i64 40
  %17 = load i32, ptr %16, align 8, !tbaa !38
  %18 = add i32 %17, -1
  store i32 %18, ptr %16, align 8, !tbaa !38
  %19 = getelementptr inbounds nuw i8, ptr %10, i64 44
  %20 = load i32, ptr %19, align 4, !tbaa !36
  %21 = zext i32 %20 to i64
  %22 = getelementptr inbounds nuw ptr, ptr @pool_current_page, i64 %21
  %23 = load ptr, ptr %22, align 8, !tbaa !27
  %24 = icmp eq ptr %10, %23
  %25 = icmp eq i32 %18, 0
  br i1 %24, label %26, label %30

26:                                               ; preds = %13
  br i1 %25, label %27, label %64

27:                                               ; preds = %26
  store ptr null, ptr %14, align 8, !tbaa !29
  %28 = getelementptr inbounds nuw i8, ptr %10, i64 64
  %29 = getelementptr inbounds nuw i8, ptr %10, i64 24
  store ptr %28, ptr %29, align 8, !tbaa !33
  store i32 0, ptr %16, align 8, !tbaa !38
  br label %64

30:                                               ; preds = %13
  %31 = getelementptr inbounds nuw i8, ptr %10, i64 48
  %32 = load i32, ptr %31, align 8, !tbaa !37
  %33 = icmp eq i32 %32, 0
  br i1 %25, label %34, label %55

34:                                               ; preds = %30
  br i1 %33, label %48, label %35

35:                                               ; preds = %34
  %36 = getelementptr inbounds nuw i8, ptr %10, i64 8
  %37 = load ptr, ptr %36, align 8, !tbaa !34
  %38 = icmp eq ptr %37, null
  %39 = load ptr, ptr %10, align 8, !tbaa !35
  br i1 %38, label %41, label %40

40:                                               ; preds = %35
  store ptr %39, ptr %37, align 8, !tbaa !35
  br label %43

41:                                               ; preds = %35
  %42 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %21
  store ptr %39, ptr %42, align 8, !tbaa !27
  br label %43

43:                                               ; preds = %41, %40
  %44 = icmp eq ptr %39, null
  br i1 %44, label %47, label %45

45:                                               ; preds = %43
  %46 = getelementptr inbounds nuw i8, ptr %39, i64 8
  store ptr %37, ptr %46, align 8, !tbaa !34
  br label %47

47:                                               ; preds = %43, %45
  store i32 0, ptr %31, align 8, !tbaa !37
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
  %53 = load ptr, ptr @pool_empty_pages, align 8, !tbaa !27
  store ptr %53, ptr %10, align 8, !tbaa !35
  store ptr %10, ptr @pool_empty_pages, align 8, !tbaa !27
  %54 = add nuw nsw i32 %49, 1
  store i32 %54, ptr @pool_empty_count, align 4, !tbaa !9
  br label %64

55:                                               ; preds = %30
  br i1 %33, label %56, label %64

56:                                               ; preds = %55
  %57 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %21
  %58 = load ptr, ptr %57, align 8, !tbaa !27
  %59 = getelementptr inbounds nuw i8, ptr %10, i64 8
  store ptr null, ptr %59, align 8, !tbaa !34
  store ptr %58, ptr %10, align 8, !tbaa !35
  %60 = icmp eq ptr %58, null
  br i1 %60, label %63, label %61

61:                                               ; preds = %56
  %62 = getelementptr inbounds nuw i8, ptr %58, i64 8
  store ptr %10, ptr %62, align 8, !tbaa !34
  br label %63

63:                                               ; preds = %56, %61
  store ptr %10, ptr %57, align 8, !tbaa !27
  store i32 1, ptr %31, align 8, !tbaa !37
  br label %64

64:                                               ; preds = %12, %55, %63, %26, %27, %52, %51, %1
  ret void
}

; Function Attrs: cold nofree noinline noreturn nounwind optsize uwtable
define internal fastcc void @pool_foreign_block(ptr noundef %0) unnamed_addr #24 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.45, ptr noundef nonnull @.str.2.43) #30
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.45, ptr noundef %0) #30
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.55)
  tail call void @exit(i32 noundef 1) #33
  unreachable
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias ptr @bucle_pool_calloc(i64 noundef %0, i64 noundef %1) local_unnamed_addr #25 {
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
  %18 = tail call ptr @calloc(i64 noundef 1, i64 noundef range(i64 273, 0) %17) #35
  %19 = icmp eq ptr %18, null
  br i1 %19, label %23, label %20

20:                                               ; preds = %16
  %21 = getelementptr inbounds nuw i8, ptr %18, i64 8
  store i64 5498700876338124098, ptr %21, align 8, !tbaa !43
  %22 = getelementptr inbounds nuw i8, ptr %18, i64 16
  br label %23

23:                                               ; preds = %13, %10, %14, %16, %20, %4
  %24 = phi ptr [ null, %4 ], [ null, %14 ], [ null, %10 ], [ %11, %13 ], [ %22, %20 ], [ null, %16 ]
  ret ptr %24
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare { i64, i1 } @llvm.umul.with.overflow.i64(i64, i64) #14

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @calloc(i64 noundef, i64 noundef) local_unnamed_addr #26

; Function Attrs: nounwind allockind("realloc") allocsize(1) uwtable
define dso_local noalias ptr @bucle_pool_realloc(ptr allocptr noundef %0, i64 noundef %1) local_unnamed_addr #27 {
  %3 = icmp eq ptr %0, null
  br i1 %3, label %4, label %6

4:                                                ; preds = %2
  %5 = tail call ptr @bucle_pool_malloc(i64 noundef %1)
  br label %36

6:                                                ; preds = %2
  %7 = getelementptr inbounds i8, ptr %0, i64 -8
  %8 = load i64, ptr %7, align 8, !tbaa !43
  %9 = icmp eq i64 %8, 5498700876338124098
  br i1 %9, label %11, label %10, !prof !44

10:                                               ; preds = %6
  tail call fastcc void @pool_foreign_block(ptr noundef nonnull @.str.1.42) #34
  unreachable

11:                                               ; preds = %6
  %12 = getelementptr inbounds i8, ptr %0, i64 -16
  %13 = icmp eq i64 %1, 0
  br i1 %13, label %14, label %15

14:                                               ; preds = %11
  tail call void @bucle_pool_free(ptr noundef nonnull %0)
  br label %36

15:                                               ; preds = %11
  %16 = load ptr, ptr %12, align 8, !tbaa !41
  %17 = icmp eq ptr %16, null
  br i1 %17, label %18, label %26

18:                                               ; preds = %15
  %19 = icmp ugt i64 %1, -17
  br i1 %19, label %36, label %20

20:                                               ; preds = %18
  %21 = add nuw i64 %1, 16
  %22 = tail call ptr @realloc(ptr noundef nonnull %12, i64 noundef range(i64 17, 0) %21) #32
  %23 = icmp eq ptr %22, null
  %24 = getelementptr inbounds nuw i8, ptr %22, i64 16
  %25 = select i1 %23, ptr null, ptr %24
  br label %36

26:                                               ; preds = %15
  %27 = getelementptr inbounds nuw i8, ptr %16, i64 44
  %28 = load i32, ptr %27, align 4, !tbaa !36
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
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #28

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #28

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umin.i64(i64, i64) #29

attributes #0 = { uwtable }
attributes #1 = { nofree nounwind uwtable }
attributes #2 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable }
attributes #3 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" }
attributes #4 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #5 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" }
attributes #6 = { mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #7 = { nofree nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #8 = { mustprogress nofree nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #9 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #10 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #11 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #12 = { mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #13 = { nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #14 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #15 = { mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #16 = { mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #17 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #18 = { nofree noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #19 = { nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #20 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #21 = { cold nofree noreturn nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #22 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(readwrite, target_mem0: none, target_mem1: none) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #23 = { nounwind allockind("free") uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #24 = { cold nofree noinline noreturn nounwind optsize uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #25 = { mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(readwrite, target_mem0: none, target_mem1: none) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #26 = { mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #27 = { nounwind allockind("realloc") allocsize(1) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #28 = { nofree nounwind }
attributes #29 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #30 = { nounwind }
attributes #31 = { allocsize(0) }
attributes #32 = { allocsize(1) }
attributes #33 = { cold noreturn nounwind }
attributes #34 = { cold noreturn }
attributes #35 = { allocsize(0,1) }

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
!26 = !{!20, !20, i64 0}
!27 = !{!28, !28, i64 0}
!28 = !{!"p1 _ZTS8PoolPage", !22, i64 0}
!29 = !{!30, !31, i64 16}
!30 = !{!"PoolPage", !28, i64 0, !28, i64 8, !31, i64 16, !21, i64 24, !21, i64 32, !10, i64 40, !10, i64 44, !10, i64 48}
!31 = !{!"p1 _ZTS8PoolFree", !22, i64 0}
!32 = !{!30, !21, i64 32}
!33 = !{!30, !21, i64 24}
!34 = !{!30, !28, i64 8}
!35 = !{!30, !28, i64 0}
!36 = !{!30, !10, i64 44}
!37 = !{!30, !10, i64 48}
!38 = !{!30, !10, i64 40}
!39 = !{!40, !31, i64 0}
!40 = !{!"PoolFree", !31, i64 0}
!41 = !{!42, !28, i64 0}
!42 = !{!"PoolHeader", !28, i64 0, !20, i64 8}
!43 = !{!42, !20, i64 8}
!44 = !{!"branch_weights", !"expected", i32 2000, i32 1}
