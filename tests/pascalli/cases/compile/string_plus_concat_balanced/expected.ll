; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@__bucle.src.1.s = local_unnamed_addr global ptr null
@__bucle.src.1.t = local_unnamed_addr global ptr null
@__bucle.src.1.f = global { i32, [9 x i8] } zeroinitializer
@__bucle.src.1.g = local_unnamed_addr global { i32, [4 x i8] } zeroinitializer
@__bucle.src.1.c = local_unnamed_addr global i64 0
@__bucle.src.1.d = local_unnamed_addr global i64 0
@__bucle.src.1.i = local_unnamed_addr global i64 0
@.str.lit.137 = private unnamed_addr constant [3 x i8] c"pq\00", align 1
@.str.lit.143 = private unnamed_addr constant [3 x i8] c"rs\00", align 1
@.str.lit.231 = private unnamed_addr constant [6 x i8] c"abcde\00", align 1
@.str.lit.237 = private unnamed_addr constant [6 x i8] c"equal\00", align 1
@.str.lit.263 = private unnamed_addr constant [6 x i8] c"wrong\00", align 1
@kPascalStringTypeId = internal unnamed_addr global i32 0, align 4
@kPascalStringDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str, i64 24, ptr @pascal_string_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str = private unnamed_addr constant [7 x i8] c"string\00", align 1
@kPascalEmptyStringData = internal global [1 x i8] zeroinitializer, align 1
@.str.17 = private unnamed_addr constant [14 x i8] c"string.concat\00", align 1
@.str.3 = private unnamed_addr constant [55 x i8] c"runtime error: fixed-string capacity exceeded (length=\00", align 1
@.str.4 = private unnamed_addr constant [12 x i8] c", capacity=\00", align 1
@.str.32 = private unnamed_addr constant [34 x i8] c"runtime error: out of memory in '\00", align 1
@.str.3.35 = private unnamed_addr constant [15 x i8] c"' cannot hold \00", align 1
@.fmt.i64 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat
@.bucle_arc_site = private unnamed_addr constant [18 x i8] c"ARC type registry\00", align 1
@pool_current_page = internal unnamed_addr global [17 x ptr] zeroinitializer, align 16
@.str.43 = private unnamed_addr constant [5 x i8] c"free\00", align 1
@pool_empty_count = internal unnamed_addr global i32 0, align 4
@pool_empty_pages = internal unnamed_addr global ptr null, align 8
@.str.1.44 = private unnamed_addr constant [8 x i8] c"realloc\00", align 1
@pool_partial_pages = internal unnamed_addr global [17 x ptr] zeroinitializer, align 16
@.str.2.45 = private unnamed_addr constant [17 x i8] c"runtime error: '\00", align 1
@.str.4.47 = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@str = private unnamed_addr constant [2 x i8] c")\00", align 1
@str.56 = private unnamed_addr constant [2 x i8] c"'\00", align 1
@str.57 = private unnamed_addr constant [10 x i8] c" elements\00", align 1
@str.58 = private unnamed_addr constant [52 x i8] c"' of a block the program allocator did not allocate\00", align 1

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
  %6 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 2)
  %7 = getelementptr inbounds nuw i8, ptr %6, i64 16
  %8 = load ptr, ptr %7, align 8, !tbaa !18
  store i16 25185, ptr %8, align 1
  %9 = load ptr, ptr %7, align 8, !tbaa !18
  %10 = getelementptr inbounds nuw i8, ptr %9, i64 2
  store i8 0, ptr %10, align 1, !tbaa !23
  store i64 2, ptr %6, align 8, !tbaa !24
  %11 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 2)
  %12 = getelementptr inbounds nuw i8, ptr %11, i64 16
  %13 = load ptr, ptr %12, align 8, !tbaa !18
  store i16 25699, ptr %13, align 1
  %14 = load ptr, ptr %12, align 8, !tbaa !18
  %15 = getelementptr inbounds nuw i8, ptr %14, i64 2
  store i8 0, ptr %15, align 1, !tbaa !23
  store i64 2, ptr %11, align 8, !tbaa !24
  %16 = load i64, ptr %6, align 8, !tbaa !24
  %17 = add i64 %16, 2
  %18 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %17)
  %19 = getelementptr inbounds nuw i8, ptr %18, i64 16
  %20 = load ptr, ptr %19, align 8, !tbaa !18
  %21 = load ptr, ptr %7, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %20, ptr align 1 %21, i64 %16, i1 false)
  %22 = load ptr, ptr %19, align 8, !tbaa !18
  %23 = load ptr, ptr %12, align 8, !tbaa !18
  %24 = getelementptr inbounds i8, ptr %22, i64 %16
  %25 = load i16, ptr %23, align 1
  store i16 %25, ptr %24, align 1
  %26 = load ptr, ptr %19, align 8, !tbaa !18
  %27 = getelementptr inbounds i8, ptr %26, i64 %17
  store i8 0, ptr %27, align 1, !tbaa !23
  store i64 %17, ptr %18, align 8, !tbaa !24
  %hdr.i = getelementptr i8, ptr %18, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 8
  %28 = add i64 %rc.i, 1
  store i64 %28, ptr %hdr.i, align 8
  %29 = load ptr, ptr @__bucle.src.1.s, align 8
  %30 = icmp eq ptr %29, null
  br i1 %30, label %bucle_arc_release.exit, label %do_release.i

do_release.i:                                     ; preds = %pascal_strings_init.exit
  %hdr.i1 = getelementptr i8, ptr %29, i64 -16
  %rc.i2 = load i64, ptr %hdr.i1, align 4
  %rc1.i = add i64 %rc.i2, -1
  store i64 %rc1.i, ptr %hdr.i1, align 4
  %31 = icmp eq i64 %rc1.i, 0
  br i1 %31, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %do_release.i
  %tidp.i = getelementptr i8, ptr %29, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %32 = add i32 %tid.i, -1
  %33 = icmp ult i32 %32, 63
  br i1 %33, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %34 = icmp eq ptr %desc.i, null
  br i1 %34, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %35 = icmp eq ptr %dtor.i, null
  br i1 %35, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %29)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @bucle_pool_free(ptr %hdr.i1)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %pascal_strings_init.exit, %do_release.i, %skip_dtor.i
  store ptr %18, ptr @__bucle.src.1.s, align 8
  %rc.i5 = load i64, ptr %hdr.i, align 4
  %rc1.i6 = add i64 %rc.i5, -1
  store i64 %rc1.i6, ptr %hdr.i, align 4
  %36 = icmp eq i64 %rc1.i6, 0
  br i1 %36, label %do_free.i7, label %bucle_arc_release.exit19

do_free.i7:                                       ; preds = %bucle_arc_release.exit
  %tidp.i8 = getelementptr i8, ptr %18, i64 -8
  %tid.i9 = load i32, ptr %tidp.i8, align 4
  %37 = add i32 %tid.i9, -1
  %38 = icmp ult i32 %37, 63
  br i1 %38, label %lookup_desc.i11, label %skip_dtor.i10

lookup_desc.i11:                                  ; preds = %do_free.i7
  %idx.i12 = zext nneg i32 %tid.i9 to i64
  %slot.i13 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i12
  %desc.i14 = load ptr, ptr %slot.i13, align 8
  %39 = icmp eq ptr %desc.i14, null
  br i1 %39, label %skip_dtor.i10, label %read_dtor.i15

read_dtor.i15:                                    ; preds = %lookup_desc.i11
  %dtorp.i16 = getelementptr inbounds nuw i8, ptr %desc.i14, i64 16
  %dtor.i17 = load ptr, ptr %dtorp.i16, align 8
  %40 = icmp eq ptr %dtor.i17, null
  br i1 %40, label %skip_dtor.i10, label %call_dtor.i18

call_dtor.i18:                                    ; preds = %read_dtor.i15
  tail call void %dtor.i17(ptr nonnull %18)
  br label %skip_dtor.i10

skip_dtor.i10:                                    ; preds = %call_dtor.i18, %read_dtor.i15, %lookup_desc.i11, %do_free.i7
  tail call void @bucle_pool_free(ptr %hdr.i)
  br label %bucle_arc_release.exit19

bucle_arc_release.exit19:                         ; preds = %bucle_arc_release.exit, %skip_dtor.i10
  %hdr.i21 = getelementptr i8, ptr %11, i64 -16
  %rc.i22 = load i64, ptr %hdr.i21, align 4
  %rc1.i23 = add i64 %rc.i22, -1
  store i64 %rc1.i23, ptr %hdr.i21, align 4
  %41 = icmp eq i64 %rc1.i23, 0
  br i1 %41, label %do_free.i24, label %bucle_arc_release.exit36

do_free.i24:                                      ; preds = %bucle_arc_release.exit19
  %tidp.i25 = getelementptr i8, ptr %11, i64 -8
  %tid.i26 = load i32, ptr %tidp.i25, align 4
  %42 = add i32 %tid.i26, -1
  %43 = icmp ult i32 %42, 63
  br i1 %43, label %lookup_desc.i28, label %skip_dtor.i27

lookup_desc.i28:                                  ; preds = %do_free.i24
  %idx.i29 = zext nneg i32 %tid.i26 to i64
  %slot.i30 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i29
  %desc.i31 = load ptr, ptr %slot.i30, align 8
  %44 = icmp eq ptr %desc.i31, null
  br i1 %44, label %skip_dtor.i27, label %read_dtor.i32

read_dtor.i32:                                    ; preds = %lookup_desc.i28
  %dtorp.i33 = getelementptr inbounds nuw i8, ptr %desc.i31, i64 16
  %dtor.i34 = load ptr, ptr %dtorp.i33, align 8
  %45 = icmp eq ptr %dtor.i34, null
  br i1 %45, label %skip_dtor.i27, label %call_dtor.i35

call_dtor.i35:                                    ; preds = %read_dtor.i32
  tail call void %dtor.i34(ptr nonnull %11)
  br label %skip_dtor.i27

skip_dtor.i27:                                    ; preds = %call_dtor.i35, %read_dtor.i32, %lookup_desc.i28, %do_free.i24
  tail call void @bucle_pool_free(ptr %hdr.i21)
  br label %bucle_arc_release.exit36

bucle_arc_release.exit36:                         ; preds = %bucle_arc_release.exit19, %skip_dtor.i27
  %hdr.i38 = getelementptr i8, ptr %6, i64 -16
  %rc.i39 = load i64, ptr %hdr.i38, align 4
  %rc1.i40 = add i64 %rc.i39, -1
  store i64 %rc1.i40, ptr %hdr.i38, align 4
  %46 = icmp eq i64 %rc1.i40, 0
  br i1 %46, label %do_free.i41, label %bucle_arc_release.exit53

do_free.i41:                                      ; preds = %bucle_arc_release.exit36
  %tidp.i42 = getelementptr i8, ptr %6, i64 -8
  %tid.i43 = load i32, ptr %tidp.i42, align 4
  %47 = add i32 %tid.i43, -1
  %48 = icmp ult i32 %47, 63
  br i1 %48, label %lookup_desc.i45, label %skip_dtor.i44

lookup_desc.i45:                                  ; preds = %do_free.i41
  %idx.i46 = zext nneg i32 %tid.i43 to i64
  %slot.i47 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i46
  %desc.i48 = load ptr, ptr %slot.i47, align 8
  %49 = icmp eq ptr %desc.i48, null
  br i1 %49, label %skip_dtor.i44, label %read_dtor.i49

read_dtor.i49:                                    ; preds = %lookup_desc.i45
  %dtorp.i50 = getelementptr inbounds nuw i8, ptr %desc.i48, i64 16
  %dtor.i51 = load ptr, ptr %dtorp.i50, align 8
  %50 = icmp eq ptr %dtor.i51, null
  br i1 %50, label %skip_dtor.i44, label %call_dtor.i52

call_dtor.i52:                                    ; preds = %read_dtor.i49
  tail call void %dtor.i51(ptr nonnull %6)
  br label %skip_dtor.i44

skip_dtor.i44:                                    ; preds = %call_dtor.i52, %read_dtor.i49, %lookup_desc.i45, %do_free.i41
  tail call void @bucle_pool_free(ptr %hdr.i38)
  br label %bucle_arc_release.exit53

bucle_arc_release.exit53:                         ; preds = %bucle_arc_release.exit36, %skip_dtor.i44
  %51 = load ptr, ptr @__bucle.src.1.s, align 8
  %52 = icmp eq ptr %51, null
  br i1 %52, label %write_cstr.exit, label %53

53:                                               ; preds = %bucle_arc_release.exit53
  %54 = getelementptr inbounds nuw i8, ptr %51, i64 16
  %55 = load ptr, ptr %54, align 8, !tbaa !18
  br label %write_cstr.exit

write_cstr.exit:                                  ; preds = %bucle_arc_release.exit53, %53
  %56 = phi ptr [ %55, %53 ], [ @kPascalEmptyStringData, %bucle_arc_release.exit53 ]
  %57 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.47, ptr noundef %56) #29
  %putchar.i = tail call i32 @putchar(i32 10)
  %58 = load ptr, ptr @__bucle.src.1.s, align 8
  %59 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %60 = getelementptr inbounds nuw i8, ptr %59, i64 16
  %61 = load ptr, ptr %60, align 8, !tbaa !18
  store i8 45, ptr %61, align 1
  %62 = load ptr, ptr %60, align 8, !tbaa !18
  %63 = getelementptr inbounds nuw i8, ptr %62, i64 1
  store i8 0, ptr %63, align 1, !tbaa !23
  store i64 1, ptr %59, align 8, !tbaa !24
  %64 = icmp eq ptr %58, null
  br i1 %64, label %.thread, label %66

.thread:                                          ; preds = %write_cstr.exit
  %65 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  br label %pascal_string_concat.exit

66:                                               ; preds = %write_cstr.exit
  %67 = load i64, ptr %58, align 8, !tbaa !24
  %68 = add i64 %67, 1
  %69 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %68)
  %70 = getelementptr inbounds nuw i8, ptr %58, i64 16
  %71 = load ptr, ptr %70, align 8, !tbaa !18
  br label %pascal_string_concat.exit

pascal_string_concat.exit:                        ; preds = %.thread, %66
  %72 = phi ptr [ %69, %66 ], [ %65, %.thread ]
  %73 = phi i64 [ %68, %66 ], [ 1, %.thread ]
  %74 = phi i64 [ %67, %66 ], [ 0, %.thread ]
  %75 = phi ptr [ %71, %66 ], [ @kPascalEmptyStringData, %.thread ]
  %76 = getelementptr inbounds nuw i8, ptr %72, i64 16
  %77 = load ptr, ptr %76, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %77, ptr align 1 %75, i64 %74, i1 false)
  %78 = load ptr, ptr %76, align 8, !tbaa !18
  %79 = load ptr, ptr %60, align 8, !tbaa !18
  %80 = getelementptr inbounds i8, ptr %78, i64 %74
  %81 = load i8, ptr %79, align 1
  store i8 %81, ptr %80, align 1
  %82 = load ptr, ptr %76, align 8, !tbaa !18
  %83 = getelementptr inbounds i8, ptr %82, i64 %73
  store i8 0, ptr %83, align 1, !tbaa !23
  store i64 %73, ptr %72, align 8, !tbaa !24
  %84 = load ptr, ptr @__bucle.src.1.s, align 8
  %85 = icmp eq ptr %84, null
  br i1 %85, label %88, label %86

86:                                               ; preds = %pascal_string_concat.exit
  %87 = load i64, ptr %84, align 8, !tbaa !24
  br label %88

88:                                               ; preds = %86, %pascal_string_concat.exit
  %89 = phi i64 [ %87, %86 ], [ 0, %pascal_string_concat.exit ]
  %90 = add i64 %89, %73
  %91 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %90)
  %92 = getelementptr inbounds nuw i8, ptr %91, i64 16
  %93 = load ptr, ptr %92, align 8, !tbaa !18
  %94 = load ptr, ptr %76, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %93, ptr align 1 %94, i64 %73, i1 false)
  %95 = load ptr, ptr %92, align 8, !tbaa !18
  br i1 %85, label %pascal_string_concat.exit54, label %96

96:                                               ; preds = %88
  %97 = getelementptr inbounds nuw i8, ptr %84, i64 16
  %98 = load ptr, ptr %97, align 8, !tbaa !18
  br label %pascal_string_concat.exit54

pascal_string_concat.exit54:                      ; preds = %88, %96
  %99 = phi ptr [ %98, %96 ], [ @kPascalEmptyStringData, %88 ]
  %100 = getelementptr inbounds i8, ptr %95, i64 %73
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %100, ptr align 1 %99, i64 %89, i1 false)
  %101 = load ptr, ptr %92, align 8, !tbaa !18
  %102 = getelementptr inbounds i8, ptr %101, i64 %90
  store i8 0, ptr %102, align 1, !tbaa !23
  store i64 %90, ptr %91, align 8, !tbaa !24
  %103 = load ptr, ptr %92, align 8, !tbaa !18
  %104 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.47, ptr noundef %103) #29
  %putchar.i55 = tail call i32 @putchar(i32 10)
  %hdr.i57 = getelementptr i8, ptr %91, i64 -16
  %rc.i58 = load i64, ptr %hdr.i57, align 8
  %rc1.i59 = add i64 %rc.i58, -1
  store i64 %rc1.i59, ptr %hdr.i57, align 8
  %105 = icmp eq i64 %rc1.i59, 0
  br i1 %105, label %do_free.i60, label %bucle_arc_release.exit72

do_free.i60:                                      ; preds = %pascal_string_concat.exit54
  %tidp.i61 = getelementptr i8, ptr %91, i64 -8
  %tid.i62 = load i32, ptr %tidp.i61, align 4
  %106 = add i32 %tid.i62, -1
  %107 = icmp ult i32 %106, 63
  br i1 %107, label %lookup_desc.i64, label %skip_dtor.i63

lookup_desc.i64:                                  ; preds = %do_free.i60
  %idx.i65 = zext nneg i32 %tid.i62 to i64
  %slot.i66 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i65
  %desc.i67 = load ptr, ptr %slot.i66, align 8
  %108 = icmp eq ptr %desc.i67, null
  br i1 %108, label %skip_dtor.i63, label %read_dtor.i68

read_dtor.i68:                                    ; preds = %lookup_desc.i64
  %dtorp.i69 = getelementptr inbounds nuw i8, ptr %desc.i67, i64 16
  %dtor.i70 = load ptr, ptr %dtorp.i69, align 8
  %109 = icmp eq ptr %dtor.i70, null
  br i1 %109, label %skip_dtor.i63, label %call_dtor.i71

call_dtor.i71:                                    ; preds = %read_dtor.i68
  tail call void %dtor.i70(ptr nonnull %91)
  br label %skip_dtor.i63

skip_dtor.i63:                                    ; preds = %call_dtor.i71, %read_dtor.i68, %lookup_desc.i64, %do_free.i60
  tail call void @bucle_pool_free(ptr %hdr.i57)
  br label %bucle_arc_release.exit72

bucle_arc_release.exit72:                         ; preds = %pascal_string_concat.exit54, %skip_dtor.i63
  %hdr.i74 = getelementptr i8, ptr %72, i64 -16
  %rc.i75 = load i64, ptr %hdr.i74, align 4
  %rc1.i76 = add i64 %rc.i75, -1
  store i64 %rc1.i76, ptr %hdr.i74, align 4
  %110 = icmp eq i64 %rc1.i76, 0
  br i1 %110, label %do_free.i77, label %bucle_arc_release.exit89

do_free.i77:                                      ; preds = %bucle_arc_release.exit72
  %tidp.i78 = getelementptr i8, ptr %72, i64 -8
  %tid.i79 = load i32, ptr %tidp.i78, align 4
  %111 = add i32 %tid.i79, -1
  %112 = icmp ult i32 %111, 63
  br i1 %112, label %lookup_desc.i81, label %skip_dtor.i80

lookup_desc.i81:                                  ; preds = %do_free.i77
  %idx.i82 = zext nneg i32 %tid.i79 to i64
  %slot.i83 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i82
  %desc.i84 = load ptr, ptr %slot.i83, align 8
  %113 = icmp eq ptr %desc.i84, null
  br i1 %113, label %skip_dtor.i80, label %read_dtor.i85

read_dtor.i85:                                    ; preds = %lookup_desc.i81
  %dtorp.i86 = getelementptr inbounds nuw i8, ptr %desc.i84, i64 16
  %dtor.i87 = load ptr, ptr %dtorp.i86, align 8
  %114 = icmp eq ptr %dtor.i87, null
  br i1 %114, label %skip_dtor.i80, label %call_dtor.i88

call_dtor.i88:                                    ; preds = %read_dtor.i85
  tail call void %dtor.i87(ptr nonnull %72)
  br label %skip_dtor.i80

skip_dtor.i80:                                    ; preds = %call_dtor.i88, %read_dtor.i85, %lookup_desc.i81, %do_free.i77
  tail call void @bucle_pool_free(ptr %hdr.i74)
  br label %bucle_arc_release.exit89

bucle_arc_release.exit89:                         ; preds = %bucle_arc_release.exit72, %skip_dtor.i80
  %hdr.i91 = getelementptr i8, ptr %59, i64 -16
  %rc.i92 = load i64, ptr %hdr.i91, align 4
  %rc1.i93 = add i64 %rc.i92, -1
  store i64 %rc1.i93, ptr %hdr.i91, align 4
  %115 = icmp eq i64 %rc1.i93, 0
  br i1 %115, label %do_free.i94, label %bucle_arc_release.exit106

do_free.i94:                                      ; preds = %bucle_arc_release.exit89
  %tidp.i95 = getelementptr i8, ptr %59, i64 -8
  %tid.i96 = load i32, ptr %tidp.i95, align 4
  %116 = add i32 %tid.i96, -1
  %117 = icmp ult i32 %116, 63
  br i1 %117, label %lookup_desc.i98, label %skip_dtor.i97

lookup_desc.i98:                                  ; preds = %do_free.i94
  %idx.i99 = zext nneg i32 %tid.i96 to i64
  %slot.i100 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i99
  %desc.i101 = load ptr, ptr %slot.i100, align 8
  %118 = icmp eq ptr %desc.i101, null
  br i1 %118, label %skip_dtor.i97, label %read_dtor.i102

read_dtor.i102:                                   ; preds = %lookup_desc.i98
  %dtorp.i103 = getelementptr inbounds nuw i8, ptr %desc.i101, i64 16
  %dtor.i104 = load ptr, ptr %dtorp.i103, align 8
  %119 = icmp eq ptr %dtor.i104, null
  br i1 %119, label %skip_dtor.i97, label %call_dtor.i105

call_dtor.i105:                                   ; preds = %read_dtor.i102
  tail call void %dtor.i104(ptr nonnull %59)
  br label %skip_dtor.i97

skip_dtor.i97:                                    ; preds = %call_dtor.i105, %read_dtor.i102, %lookup_desc.i98, %do_free.i94
  tail call void @bucle_pool_free(ptr %hdr.i91)
  br label %bucle_arc_release.exit106

bucle_arc_release.exit106:                        ; preds = %bucle_arc_release.exit89, %skip_dtor.i97
  store i64 120, ptr @__bucle.src.1.c, align 8
  store i64 121, ptr @__bucle.src.1.d, align 8
  %120 = tail call dereferenceable_or_null(3) ptr @bucle_pool_malloc(i64 noundef 3) #30
  %121 = icmp eq ptr %120, null
  br i1 %121, label %122, label %bucle_string_view_concat.exit

122:                                              ; preds = %bucle_arc_release.exit106
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.17) #29
  unreachable

bucle_string_view_concat.exit:                    ; preds = %bucle_arc_release.exit106
  store i8 120, ptr %120, align 1
  %123 = getelementptr inbounds nuw i8, ptr %120, i64 1
  store i8 121, ptr %123, align 1
  %124 = getelementptr inbounds nuw i8, ptr %120, i64 2
  store i8 0, ptr %124, align 1, !tbaa !23
  %125 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 2)
  %126 = getelementptr inbounds nuw i8, ptr %125, i64 16
  %127 = load ptr, ptr %126, align 8, !tbaa !18
  %128 = load i16, ptr %120, align 1
  store i16 %128, ptr %127, align 1
  %129 = load ptr, ptr %126, align 8, !tbaa !18
  %130 = getelementptr inbounds nuw i8, ptr %129, i64 2
  store i8 0, ptr %130, align 1, !tbaa !23
  store i64 2, ptr %125, align 8, !tbaa !24
  tail call void @bucle_pool_free(ptr noundef nonnull %120)
  %hdr.i107 = getelementptr i8, ptr %125, i64 -16
  %rc.i108 = load i64, ptr %hdr.i107, align 8
  %131 = add i64 %rc.i108, 1
  store i64 %131, ptr %hdr.i107, align 8
  %132 = load ptr, ptr @__bucle.src.1.t, align 8
  %133 = icmp eq ptr %132, null
  br i1 %133, label %bucle_arc_release.exit125, label %do_release.i109

do_release.i109:                                  ; preds = %bucle_string_view_concat.exit
  %hdr.i110 = getelementptr i8, ptr %132, i64 -16
  %rc.i111 = load i64, ptr %hdr.i110, align 4
  %rc1.i112 = add i64 %rc.i111, -1
  store i64 %rc1.i112, ptr %hdr.i110, align 4
  %134 = icmp eq i64 %rc1.i112, 0
  br i1 %134, label %do_free.i113, label %bucle_arc_release.exit125

do_free.i113:                                     ; preds = %do_release.i109
  %tidp.i114 = getelementptr i8, ptr %132, i64 -8
  %tid.i115 = load i32, ptr %tidp.i114, align 4
  %135 = add i32 %tid.i115, -1
  %136 = icmp ult i32 %135, 63
  br i1 %136, label %lookup_desc.i117, label %skip_dtor.i116

lookup_desc.i117:                                 ; preds = %do_free.i113
  %idx.i118 = zext nneg i32 %tid.i115 to i64
  %slot.i119 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i118
  %desc.i120 = load ptr, ptr %slot.i119, align 8
  %137 = icmp eq ptr %desc.i120, null
  br i1 %137, label %skip_dtor.i116, label %read_dtor.i121

read_dtor.i121:                                   ; preds = %lookup_desc.i117
  %dtorp.i122 = getelementptr inbounds nuw i8, ptr %desc.i120, i64 16
  %dtor.i123 = load ptr, ptr %dtorp.i122, align 8
  %138 = icmp eq ptr %dtor.i123, null
  br i1 %138, label %skip_dtor.i116, label %call_dtor.i124

call_dtor.i124:                                   ; preds = %read_dtor.i121
  tail call void %dtor.i123(ptr nonnull %132)
  br label %skip_dtor.i116

skip_dtor.i116:                                   ; preds = %call_dtor.i124, %read_dtor.i121, %lookup_desc.i117, %do_free.i113
  tail call void @bucle_pool_free(ptr %hdr.i110)
  br label %bucle_arc_release.exit125

bucle_arc_release.exit125:                        ; preds = %bucle_string_view_concat.exit, %do_release.i109, %skip_dtor.i116
  store ptr %125, ptr @__bucle.src.1.t, align 8
  %rc.i128 = load i64, ptr %hdr.i107, align 4
  %rc1.i129 = add i64 %rc.i128, -1
  store i64 %rc1.i129, ptr %hdr.i107, align 4
  %139 = icmp eq i64 %rc1.i129, 0
  br i1 %139, label %do_free.i130, label %bucle_arc_release.exit142

do_free.i130:                                     ; preds = %bucle_arc_release.exit125
  %tidp.i131 = getelementptr i8, ptr %125, i64 -8
  %tid.i132 = load i32, ptr %tidp.i131, align 4
  %140 = add i32 %tid.i132, -1
  %141 = icmp ult i32 %140, 63
  br i1 %141, label %lookup_desc.i134, label %skip_dtor.i133

lookup_desc.i134:                                 ; preds = %do_free.i130
  %idx.i135 = zext nneg i32 %tid.i132 to i64
  %slot.i136 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i135
  %desc.i137 = load ptr, ptr %slot.i136, align 8
  %142 = icmp eq ptr %desc.i137, null
  br i1 %142, label %skip_dtor.i133, label %read_dtor.i138

read_dtor.i138:                                   ; preds = %lookup_desc.i134
  %dtorp.i139 = getelementptr inbounds nuw i8, ptr %desc.i137, i64 16
  %dtor.i140 = load ptr, ptr %dtorp.i139, align 8
  %143 = icmp eq ptr %dtor.i140, null
  br i1 %143, label %skip_dtor.i133, label %call_dtor.i141

call_dtor.i141:                                   ; preds = %read_dtor.i138
  tail call void %dtor.i140(ptr nonnull %125)
  br label %skip_dtor.i133

skip_dtor.i133:                                   ; preds = %call_dtor.i141, %read_dtor.i138, %lookup_desc.i134, %do_free.i130
  tail call void @bucle_pool_free(ptr %hdr.i107)
  br label %bucle_arc_release.exit142

bucle_arc_release.exit142:                        ; preds = %bucle_arc_release.exit125, %skip_dtor.i133
  %144 = load ptr, ptr @__bucle.src.1.t, align 8
  %145 = icmp eq ptr %144, null
  br i1 %145, label %write_cstr.exit143, label %146

146:                                              ; preds = %bucle_arc_release.exit142
  %147 = getelementptr inbounds nuw i8, ptr %144, i64 16
  %148 = load ptr, ptr %147, align 8, !tbaa !18
  br label %write_cstr.exit143

write_cstr.exit143:                               ; preds = %bucle_arc_release.exit142, %146
  %149 = phi ptr [ %148, %146 ], [ @kPascalEmptyStringData, %bucle_arc_release.exit142 ]
  %150 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.47, ptr noundef %149) #29
  %151 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %152 = getelementptr inbounds nuw i8, ptr %151, i64 16
  %153 = load ptr, ptr %152, align 8, !tbaa !18
  store i8 32, ptr %153, align 1
  %154 = load ptr, ptr %152, align 8, !tbaa !18
  %155 = getelementptr inbounds nuw i8, ptr %154, i64 1
  store i8 0, ptr %155, align 1, !tbaa !23
  store i64 1, ptr %151, align 8, !tbaa !24
  %156 = load ptr, ptr %152, align 8, !tbaa !18
  %157 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.47, ptr noundef %156) #29
  %158 = load ptr, ptr @__bucle.src.1.t, align 8
  %159 = icmp eq ptr %158, null
  br i1 %159, label %pascal_string_length.exit, label %160

160:                                              ; preds = %write_cstr.exit143
  %161 = load i64, ptr %158, align 8, !tbaa !24
  br label %pascal_string_length.exit

pascal_string_length.exit:                        ; preds = %write_cstr.exit143, %160
  %162 = phi i64 [ %161, %160 ], [ 0, %write_cstr.exit143 ]
  %163 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %162)
  %putchar.i144 = tail call i32 @putchar(i32 10)
  %hdr.i146 = getelementptr i8, ptr %151, i64 -16
  %rc.i147 = load i64, ptr %hdr.i146, align 4
  %rc1.i148 = add i64 %rc.i147, -1
  store i64 %rc1.i148, ptr %hdr.i146, align 4
  %164 = icmp eq i64 %rc1.i148, 0
  br i1 %164, label %do_free.i149, label %bucle_arc_release.exit161

do_free.i149:                                     ; preds = %pascal_string_length.exit
  %tidp.i150 = getelementptr i8, ptr %151, i64 -8
  %tid.i151 = load i32, ptr %tidp.i150, align 4
  %165 = add i32 %tid.i151, -1
  %166 = icmp ult i32 %165, 63
  br i1 %166, label %lookup_desc.i153, label %skip_dtor.i152

lookup_desc.i153:                                 ; preds = %do_free.i149
  %idx.i154 = zext nneg i32 %tid.i151 to i64
  %slot.i155 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i154
  %desc.i156 = load ptr, ptr %slot.i155, align 8
  %167 = icmp eq ptr %desc.i156, null
  br i1 %167, label %skip_dtor.i152, label %read_dtor.i157

read_dtor.i157:                                   ; preds = %lookup_desc.i153
  %dtorp.i158 = getelementptr inbounds nuw i8, ptr %desc.i156, i64 16
  %dtor.i159 = load ptr, ptr %dtorp.i158, align 8
  %168 = icmp eq ptr %dtor.i159, null
  br i1 %168, label %skip_dtor.i152, label %call_dtor.i160

call_dtor.i160:                                   ; preds = %read_dtor.i157
  tail call void %dtor.i159(ptr nonnull %151)
  br label %skip_dtor.i152

skip_dtor.i152:                                   ; preds = %call_dtor.i160, %read_dtor.i157, %lookup_desc.i153, %do_free.i149
  tail call void @bucle_pool_free(ptr %hdr.i146)
  br label %bucle_arc_release.exit161

bucle_arc_release.exit161:                        ; preds = %pascal_string_length.exit, %skip_dtor.i152
  %169 = load ptr, ptr @__bucle.src.1.s, align 8
  %170 = load i64, ptr @__bucle.src.1.c, align 8
  %171 = trunc i64 %170 to i8
  %172 = icmp eq ptr %169, null
  br i1 %172, label %bucle_string_arc_length.exit.thread, label %bucle_string_arc_length.exit

bucle_string_arc_length.exit:                     ; preds = %bucle_arc_release.exit161
  %173 = getelementptr inbounds nuw i8, ptr %169, i64 16
  %174 = load ptr, ptr %173, align 8, !tbaa !18
  %175 = load i64, ptr %169, align 8, !tbaa !24
  %176 = add nsw i64 %175, 1
  %177 = add i64 %175, 2
  %178 = icmp slt i64 %177, 0
  br i1 %178, label %179, label %bucle_string_arc_length.exit.thread

179:                                              ; preds = %bucle_string_arc_length.exit
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.17, i64 noundef %177) #29
  unreachable

bucle_string_arc_length.exit.thread:              ; preds = %bucle_arc_release.exit161, %bucle_string_arc_length.exit
  %180 = phi i64 [ %177, %bucle_string_arc_length.exit ], [ 2, %bucle_arc_release.exit161 ]
  %181 = phi i64 [ %176, %bucle_string_arc_length.exit ], [ 1, %bucle_arc_release.exit161 ]
  %182 = phi i64 [ %175, %bucle_string_arc_length.exit ], [ 0, %bucle_arc_release.exit161 ]
  %183 = phi ptr [ %174, %bucle_string_arc_length.exit ], [ @kPascalEmptyStringData, %bucle_arc_release.exit161 ]
  %184 = tail call i64 @llvm.umax.i64(i64 %180, i64 1)
  %185 = tail call ptr @bucle_pool_malloc(i64 noundef %184) #30
  %186 = icmp eq ptr %185, null
  br i1 %186, label %187, label %bucle_string_view_concat.exit162

187:                                              ; preds = %bucle_string_arc_length.exit.thread
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.17) #29
  unreachable

bucle_string_view_concat.exit162:                 ; preds = %bucle_string_arc_length.exit.thread
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %185, ptr readonly align 1 %183, i64 %182, i1 false)
  %188 = getelementptr inbounds i8, ptr %185, i64 %182
  store i8 %171, ptr %188, align 1
  %189 = getelementptr inbounds i8, ptr %185, i64 %181
  store i8 0, ptr %189, align 1, !tbaa !23
  %190 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %181)
  %191 = getelementptr inbounds nuw i8, ptr %190, i64 16
  %192 = load ptr, ptr %191, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %192, ptr nonnull readonly align 1 %185, i64 %181, i1 false)
  %193 = load ptr, ptr %191, align 8, !tbaa !18
  %194 = getelementptr inbounds i8, ptr %193, i64 %181
  store i8 0, ptr %194, align 1, !tbaa !23
  store i64 %181, ptr %190, align 8, !tbaa !24
  tail call void @bucle_pool_free(ptr noundef nonnull %185)
  %195 = load ptr, ptr %191, align 8, !tbaa !18
  %196 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.47, ptr noundef %195) #29
  %197 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %198 = getelementptr inbounds nuw i8, ptr %197, i64 16
  %199 = load ptr, ptr %198, align 8, !tbaa !18
  store i8 32, ptr %199, align 1
  %200 = load ptr, ptr %198, align 8, !tbaa !18
  %201 = getelementptr inbounds nuw i8, ptr %200, i64 1
  store i8 0, ptr %201, align 1, !tbaa !23
  store i64 1, ptr %197, align 8, !tbaa !24
  %202 = load ptr, ptr %198, align 8, !tbaa !18
  %203 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.47, ptr noundef %202) #29
  %204 = load i64, ptr @__bucle.src.1.d, align 8
  %205 = load ptr, ptr @__bucle.src.1.s, align 8
  %206 = trunc i64 %204 to i8
  %207 = icmp eq ptr %205, null
  br i1 %207, label %bucle_string_arc_length.exit164.thread, label %bucle_string_arc_length.exit164

bucle_string_arc_length.exit164:                  ; preds = %bucle_string_view_concat.exit162
  %208 = getelementptr inbounds nuw i8, ptr %205, i64 16
  %209 = load ptr, ptr %208, align 8, !tbaa !18
  %210 = load i64, ptr %205, align 8, !tbaa !24
  %211 = add nsw i64 %210, 1
  %212 = add i64 %210, 2
  %213 = icmp slt i64 %212, 0
  br i1 %213, label %214, label %bucle_string_arc_length.exit164.thread

214:                                              ; preds = %bucle_string_arc_length.exit164
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.17, i64 noundef %212) #29
  unreachable

bucle_string_arc_length.exit164.thread:           ; preds = %bucle_string_view_concat.exit162, %bucle_string_arc_length.exit164
  %215 = phi i64 [ %212, %bucle_string_arc_length.exit164 ], [ 2, %bucle_string_view_concat.exit162 ]
  %216 = phi i64 [ %211, %bucle_string_arc_length.exit164 ], [ 1, %bucle_string_view_concat.exit162 ]
  %217 = phi i64 [ %210, %bucle_string_arc_length.exit164 ], [ 0, %bucle_string_view_concat.exit162 ]
  %218 = phi ptr [ %209, %bucle_string_arc_length.exit164 ], [ @kPascalEmptyStringData, %bucle_string_view_concat.exit162 ]
  %219 = tail call i64 @llvm.umax.i64(i64 %215, i64 1)
  %220 = tail call ptr @bucle_pool_malloc(i64 noundef %219) #30
  %221 = icmp eq ptr %220, null
  br i1 %221, label %222, label %223

222:                                              ; preds = %bucle_string_arc_length.exit164.thread
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.17) #29
  unreachable

223:                                              ; preds = %bucle_string_arc_length.exit164.thread
  store i8 %206, ptr %220, align 1
  %224 = getelementptr inbounds nuw i8, ptr %220, i64 1
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %224, ptr readonly align 1 %218, i64 %217, i1 false)
  %225 = getelementptr inbounds i8, ptr %220, i64 %216
  store i8 0, ptr %225, align 1, !tbaa !23
  %226 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %216)
  %227 = getelementptr inbounds nuw i8, ptr %226, i64 16
  %228 = load ptr, ptr %227, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %228, ptr nonnull readonly align 1 %220, i64 %216, i1 false)
  %229 = load ptr, ptr %227, align 8, !tbaa !18
  %230 = getelementptr inbounds i8, ptr %229, i64 %216
  store i8 0, ptr %230, align 1, !tbaa !23
  store i64 %216, ptr %226, align 8, !tbaa !24
  tail call void @bucle_pool_free(ptr noundef nonnull %220)
  %231 = load ptr, ptr %227, align 8, !tbaa !18
  %232 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.47, ptr noundef %231) #29
  %233 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %234 = getelementptr inbounds nuw i8, ptr %233, i64 16
  %235 = load ptr, ptr %234, align 8, !tbaa !18
  store i8 32, ptr %235, align 1
  %236 = load ptr, ptr %234, align 8, !tbaa !18
  %237 = getelementptr inbounds nuw i8, ptr %236, i64 1
  store i8 0, ptr %237, align 1, !tbaa !23
  store i64 1, ptr %233, align 8, !tbaa !24
  %238 = load ptr, ptr %234, align 8, !tbaa !18
  %239 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.47, ptr noundef %238) #29
  %240 = load i64, ptr @__bucle.src.1.c, align 8
  %241 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %242 = getelementptr inbounds nuw i8, ptr %241, i64 16
  %243 = load ptr, ptr %242, align 8, !tbaa !18
  store i8 122, ptr %243, align 1
  %244 = load ptr, ptr %242, align 8, !tbaa !18
  %245 = getelementptr inbounds nuw i8, ptr %244, i64 1
  store i8 0, ptr %245, align 1, !tbaa !23
  store i64 1, ptr %241, align 8, !tbaa !24
  %246 = load ptr, ptr %242, align 8, !tbaa !18
  %247 = tail call dereferenceable_or_null(3) ptr @bucle_pool_malloc(i64 noundef 3) #30
  %248 = icmp eq ptr %247, null
  br i1 %248, label %249, label %bucle_string_view_concat.exit166

249:                                              ; preds = %223
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.17) #29
  unreachable

bucle_string_view_concat.exit166:                 ; preds = %223
  %250 = trunc i64 %240 to i8
  store i8 %250, ptr %247, align 1
  %251 = getelementptr inbounds nuw i8, ptr %247, i64 1
  %252 = load i8, ptr %246, align 1
  store i8 %252, ptr %251, align 1
  %253 = getelementptr inbounds nuw i8, ptr %247, i64 2
  store i8 0, ptr %253, align 1, !tbaa !23
  %254 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 2)
  %255 = getelementptr inbounds nuw i8, ptr %254, i64 16
  %256 = load ptr, ptr %255, align 8, !tbaa !18
  %257 = load i16, ptr %247, align 1
  store i16 %257, ptr %256, align 1
  %258 = load ptr, ptr %255, align 8, !tbaa !18
  %259 = getelementptr inbounds nuw i8, ptr %258, i64 2
  store i8 0, ptr %259, align 1, !tbaa !23
  store i64 2, ptr %254, align 8, !tbaa !24
  tail call void @bucle_pool_free(ptr noundef nonnull %247)
  %260 = load i64, ptr @__bucle.src.1.d, align 8
  %261 = trunc i64 %260 to i8
  %262 = load ptr, ptr %255, align 8, !tbaa !18
  %263 = load i64, ptr %254, align 8, !tbaa !24
  %264 = add i64 %263, 1
  %265 = add i64 %263, 2
  %266 = icmp slt i64 %265, 0
  br i1 %266, label %267, label %268

267:                                              ; preds = %bucle_string_view_concat.exit166
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.17, i64 noundef %265) #29
  unreachable

268:                                              ; preds = %bucle_string_view_concat.exit166
  %269 = tail call i64 @llvm.umax.i64(i64 %265, i64 1)
  %270 = tail call ptr @bucle_pool_malloc(i64 noundef %269) #30
  %271 = icmp eq ptr %270, null
  br i1 %271, label %272, label %bucle_string_view_concat.exit167

272:                                              ; preds = %268
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.17) #29
  unreachable

bucle_string_view_concat.exit167:                 ; preds = %268
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %270, ptr readonly align 1 %262, i64 %263, i1 false)
  %273 = getelementptr inbounds i8, ptr %270, i64 %263
  store i8 %261, ptr %273, align 1
  %274 = getelementptr inbounds i8, ptr %270, i64 %264
  store i8 0, ptr %274, align 1, !tbaa !23
  %275 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %264)
  %276 = getelementptr inbounds nuw i8, ptr %275, i64 16
  %277 = load ptr, ptr %276, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %277, ptr nonnull readonly align 1 %270, i64 %264, i1 false)
  %278 = load ptr, ptr %276, align 8, !tbaa !18
  %279 = getelementptr inbounds i8, ptr %278, i64 %264
  store i8 0, ptr %279, align 1, !tbaa !23
  store i64 %264, ptr %275, align 8, !tbaa !24
  tail call void @bucle_pool_free(ptr noundef nonnull %270)
  %280 = load ptr, ptr %276, align 8, !tbaa !18
  %281 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.47, ptr noundef %280) #29
  %putchar.i168 = tail call i32 @putchar(i32 10)
  %hdr.i170 = getelementptr i8, ptr %275, i64 -16
  %rc.i171 = load i64, ptr %hdr.i170, align 8
  %rc1.i172 = add i64 %rc.i171, -1
  store i64 %rc1.i172, ptr %hdr.i170, align 8
  %282 = icmp eq i64 %rc1.i172, 0
  br i1 %282, label %do_free.i173, label %bucle_arc_release.exit185

do_free.i173:                                     ; preds = %bucle_string_view_concat.exit167
  %tidp.i174 = getelementptr i8, ptr %275, i64 -8
  %tid.i175 = load i32, ptr %tidp.i174, align 4
  %283 = add i32 %tid.i175, -1
  %284 = icmp ult i32 %283, 63
  br i1 %284, label %lookup_desc.i177, label %skip_dtor.i176

lookup_desc.i177:                                 ; preds = %do_free.i173
  %idx.i178 = zext nneg i32 %tid.i175 to i64
  %slot.i179 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i178
  %desc.i180 = load ptr, ptr %slot.i179, align 8
  %285 = icmp eq ptr %desc.i180, null
  br i1 %285, label %skip_dtor.i176, label %read_dtor.i181

read_dtor.i181:                                   ; preds = %lookup_desc.i177
  %dtorp.i182 = getelementptr inbounds nuw i8, ptr %desc.i180, i64 16
  %dtor.i183 = load ptr, ptr %dtorp.i182, align 8
  %286 = icmp eq ptr %dtor.i183, null
  br i1 %286, label %skip_dtor.i176, label %call_dtor.i184

call_dtor.i184:                                   ; preds = %read_dtor.i181
  tail call void %dtor.i183(ptr nonnull %275)
  br label %skip_dtor.i176

skip_dtor.i176:                                   ; preds = %call_dtor.i184, %read_dtor.i181, %lookup_desc.i177, %do_free.i173
  tail call void @bucle_pool_free(ptr %hdr.i170)
  br label %bucle_arc_release.exit185

bucle_arc_release.exit185:                        ; preds = %bucle_string_view_concat.exit167, %skip_dtor.i176
  %hdr.i187 = getelementptr i8, ptr %254, i64 -16
  %rc.i188 = load i64, ptr %hdr.i187, align 4
  %rc1.i189 = add i64 %rc.i188, -1
  store i64 %rc1.i189, ptr %hdr.i187, align 4
  %287 = icmp eq i64 %rc1.i189, 0
  br i1 %287, label %do_free.i190, label %bucle_arc_release.exit202

do_free.i190:                                     ; preds = %bucle_arc_release.exit185
  %tidp.i191 = getelementptr i8, ptr %254, i64 -8
  %tid.i192 = load i32, ptr %tidp.i191, align 4
  %288 = add i32 %tid.i192, -1
  %289 = icmp ult i32 %288, 63
  br i1 %289, label %lookup_desc.i194, label %skip_dtor.i193

lookup_desc.i194:                                 ; preds = %do_free.i190
  %idx.i195 = zext nneg i32 %tid.i192 to i64
  %slot.i196 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i195
  %desc.i197 = load ptr, ptr %slot.i196, align 8
  %290 = icmp eq ptr %desc.i197, null
  br i1 %290, label %skip_dtor.i193, label %read_dtor.i198

read_dtor.i198:                                   ; preds = %lookup_desc.i194
  %dtorp.i199 = getelementptr inbounds nuw i8, ptr %desc.i197, i64 16
  %dtor.i200 = load ptr, ptr %dtorp.i199, align 8
  %291 = icmp eq ptr %dtor.i200, null
  br i1 %291, label %skip_dtor.i193, label %call_dtor.i201

call_dtor.i201:                                   ; preds = %read_dtor.i198
  tail call void %dtor.i200(ptr nonnull %254)
  br label %skip_dtor.i193

skip_dtor.i193:                                   ; preds = %call_dtor.i201, %read_dtor.i198, %lookup_desc.i194, %do_free.i190
  tail call void @bucle_pool_free(ptr %hdr.i187)
  br label %bucle_arc_release.exit202

bucle_arc_release.exit202:                        ; preds = %bucle_arc_release.exit185, %skip_dtor.i193
  %hdr.i204 = getelementptr i8, ptr %241, i64 -16
  %rc.i205 = load i64, ptr %hdr.i204, align 4
  %rc1.i206 = add i64 %rc.i205, -1
  store i64 %rc1.i206, ptr %hdr.i204, align 4
  %292 = icmp eq i64 %rc1.i206, 0
  br i1 %292, label %do_free.i207, label %bucle_arc_release.exit219

do_free.i207:                                     ; preds = %bucle_arc_release.exit202
  %tidp.i208 = getelementptr i8, ptr %241, i64 -8
  %tid.i209 = load i32, ptr %tidp.i208, align 4
  %293 = add i32 %tid.i209, -1
  %294 = icmp ult i32 %293, 63
  br i1 %294, label %lookup_desc.i211, label %skip_dtor.i210

lookup_desc.i211:                                 ; preds = %do_free.i207
  %idx.i212 = zext nneg i32 %tid.i209 to i64
  %slot.i213 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i212
  %desc.i214 = load ptr, ptr %slot.i213, align 8
  %295 = icmp eq ptr %desc.i214, null
  br i1 %295, label %skip_dtor.i210, label %read_dtor.i215

read_dtor.i215:                                   ; preds = %lookup_desc.i211
  %dtorp.i216 = getelementptr inbounds nuw i8, ptr %desc.i214, i64 16
  %dtor.i217 = load ptr, ptr %dtorp.i216, align 8
  %296 = icmp eq ptr %dtor.i217, null
  br i1 %296, label %skip_dtor.i210, label %call_dtor.i218

call_dtor.i218:                                   ; preds = %read_dtor.i215
  tail call void %dtor.i217(ptr nonnull %241)
  br label %skip_dtor.i210

skip_dtor.i210:                                   ; preds = %call_dtor.i218, %read_dtor.i215, %lookup_desc.i211, %do_free.i207
  tail call void @bucle_pool_free(ptr %hdr.i204)
  br label %bucle_arc_release.exit219

bucle_arc_release.exit219:                        ; preds = %bucle_arc_release.exit202, %skip_dtor.i210
  %hdr.i221 = getelementptr i8, ptr %233, i64 -16
  %rc.i222 = load i64, ptr %hdr.i221, align 4
  %rc1.i223 = add i64 %rc.i222, -1
  store i64 %rc1.i223, ptr %hdr.i221, align 4
  %297 = icmp eq i64 %rc1.i223, 0
  br i1 %297, label %do_free.i224, label %bucle_arc_release.exit236

do_free.i224:                                     ; preds = %bucle_arc_release.exit219
  %tidp.i225 = getelementptr i8, ptr %233, i64 -8
  %tid.i226 = load i32, ptr %tidp.i225, align 4
  %298 = add i32 %tid.i226, -1
  %299 = icmp ult i32 %298, 63
  br i1 %299, label %lookup_desc.i228, label %skip_dtor.i227

lookup_desc.i228:                                 ; preds = %do_free.i224
  %idx.i229 = zext nneg i32 %tid.i226 to i64
  %slot.i230 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i229
  %desc.i231 = load ptr, ptr %slot.i230, align 8
  %300 = icmp eq ptr %desc.i231, null
  br i1 %300, label %skip_dtor.i227, label %read_dtor.i232

read_dtor.i232:                                   ; preds = %lookup_desc.i228
  %dtorp.i233 = getelementptr inbounds nuw i8, ptr %desc.i231, i64 16
  %dtor.i234 = load ptr, ptr %dtorp.i233, align 8
  %301 = icmp eq ptr %dtor.i234, null
  br i1 %301, label %skip_dtor.i227, label %call_dtor.i235

call_dtor.i235:                                   ; preds = %read_dtor.i232
  tail call void %dtor.i234(ptr nonnull %233)
  br label %skip_dtor.i227

skip_dtor.i227:                                   ; preds = %call_dtor.i235, %read_dtor.i232, %lookup_desc.i228, %do_free.i224
  tail call void @bucle_pool_free(ptr %hdr.i221)
  br label %bucle_arc_release.exit236

bucle_arc_release.exit236:                        ; preds = %bucle_arc_release.exit219, %skip_dtor.i227
  %hdr.i238 = getelementptr i8, ptr %226, i64 -16
  %rc.i239 = load i64, ptr %hdr.i238, align 4
  %rc1.i240 = add i64 %rc.i239, -1
  store i64 %rc1.i240, ptr %hdr.i238, align 4
  %302 = icmp eq i64 %rc1.i240, 0
  br i1 %302, label %do_free.i241, label %bucle_arc_release.exit253

do_free.i241:                                     ; preds = %bucle_arc_release.exit236
  %tidp.i242 = getelementptr i8, ptr %226, i64 -8
  %tid.i243 = load i32, ptr %tidp.i242, align 4
  %303 = add i32 %tid.i243, -1
  %304 = icmp ult i32 %303, 63
  br i1 %304, label %lookup_desc.i245, label %skip_dtor.i244

lookup_desc.i245:                                 ; preds = %do_free.i241
  %idx.i246 = zext nneg i32 %tid.i243 to i64
  %slot.i247 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i246
  %desc.i248 = load ptr, ptr %slot.i247, align 8
  %305 = icmp eq ptr %desc.i248, null
  br i1 %305, label %skip_dtor.i244, label %read_dtor.i249

read_dtor.i249:                                   ; preds = %lookup_desc.i245
  %dtorp.i250 = getelementptr inbounds nuw i8, ptr %desc.i248, i64 16
  %dtor.i251 = load ptr, ptr %dtorp.i250, align 8
  %306 = icmp eq ptr %dtor.i251, null
  br i1 %306, label %skip_dtor.i244, label %call_dtor.i252

call_dtor.i252:                                   ; preds = %read_dtor.i249
  tail call void %dtor.i251(ptr nonnull %226)
  br label %skip_dtor.i244

skip_dtor.i244:                                   ; preds = %call_dtor.i252, %read_dtor.i249, %lookup_desc.i245, %do_free.i241
  tail call void @bucle_pool_free(ptr %hdr.i238)
  br label %bucle_arc_release.exit253

bucle_arc_release.exit253:                        ; preds = %bucle_arc_release.exit236, %skip_dtor.i244
  %hdr.i255 = getelementptr i8, ptr %197, i64 -16
  %rc.i256 = load i64, ptr %hdr.i255, align 4
  %rc1.i257 = add i64 %rc.i256, -1
  store i64 %rc1.i257, ptr %hdr.i255, align 4
  %307 = icmp eq i64 %rc1.i257, 0
  br i1 %307, label %do_free.i258, label %bucle_arc_release.exit270

do_free.i258:                                     ; preds = %bucle_arc_release.exit253
  %tidp.i259 = getelementptr i8, ptr %197, i64 -8
  %tid.i260 = load i32, ptr %tidp.i259, align 4
  %308 = add i32 %tid.i260, -1
  %309 = icmp ult i32 %308, 63
  br i1 %309, label %lookup_desc.i262, label %skip_dtor.i261

lookup_desc.i262:                                 ; preds = %do_free.i258
  %idx.i263 = zext nneg i32 %tid.i260 to i64
  %slot.i264 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i263
  %desc.i265 = load ptr, ptr %slot.i264, align 8
  %310 = icmp eq ptr %desc.i265, null
  br i1 %310, label %skip_dtor.i261, label %read_dtor.i266

read_dtor.i266:                                   ; preds = %lookup_desc.i262
  %dtorp.i267 = getelementptr inbounds nuw i8, ptr %desc.i265, i64 16
  %dtor.i268 = load ptr, ptr %dtorp.i267, align 8
  %311 = icmp eq ptr %dtor.i268, null
  br i1 %311, label %skip_dtor.i261, label %call_dtor.i269

call_dtor.i269:                                   ; preds = %read_dtor.i266
  tail call void %dtor.i268(ptr nonnull %197)
  br label %skip_dtor.i261

skip_dtor.i261:                                   ; preds = %call_dtor.i269, %read_dtor.i266, %lookup_desc.i262, %do_free.i258
  tail call void @bucle_pool_free(ptr %hdr.i255)
  br label %bucle_arc_release.exit270

bucle_arc_release.exit270:                        ; preds = %bucle_arc_release.exit253, %skip_dtor.i261
  %hdr.i272 = getelementptr i8, ptr %190, i64 -16
  %rc.i273 = load i64, ptr %hdr.i272, align 4
  %rc1.i274 = add i64 %rc.i273, -1
  store i64 %rc1.i274, ptr %hdr.i272, align 4
  %312 = icmp eq i64 %rc1.i274, 0
  br i1 %312, label %do_free.i275, label %bucle_arc_release.exit287

do_free.i275:                                     ; preds = %bucle_arc_release.exit270
  %tidp.i276 = getelementptr i8, ptr %190, i64 -8
  %tid.i277 = load i32, ptr %tidp.i276, align 4
  %313 = add i32 %tid.i277, -1
  %314 = icmp ult i32 %313, 63
  br i1 %314, label %lookup_desc.i279, label %skip_dtor.i278

lookup_desc.i279:                                 ; preds = %do_free.i275
  %idx.i280 = zext nneg i32 %tid.i277 to i64
  %slot.i281 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i280
  %desc.i282 = load ptr, ptr %slot.i281, align 8
  %315 = icmp eq ptr %desc.i282, null
  br i1 %315, label %skip_dtor.i278, label %read_dtor.i283

read_dtor.i283:                                   ; preds = %lookup_desc.i279
  %dtorp.i284 = getelementptr inbounds nuw i8, ptr %desc.i282, i64 16
  %dtor.i285 = load ptr, ptr %dtorp.i284, align 8
  %316 = icmp eq ptr %dtor.i285, null
  br i1 %316, label %skip_dtor.i278, label %call_dtor.i286

call_dtor.i286:                                   ; preds = %read_dtor.i283
  tail call void %dtor.i285(ptr nonnull %190)
  br label %skip_dtor.i278

skip_dtor.i278:                                   ; preds = %call_dtor.i286, %read_dtor.i283, %lookup_desc.i279, %do_free.i275
  tail call void @bucle_pool_free(ptr %hdr.i272)
  br label %bucle_arc_release.exit287

bucle_arc_release.exit287:                        ; preds = %bucle_arc_release.exit270, %skip_dtor.i278
  %317 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 2)
  %318 = getelementptr inbounds nuw i8, ptr %317, i64 16
  %319 = load ptr, ptr %318, align 8, !tbaa !18
  store i16 29040, ptr %319, align 1
  %320 = load ptr, ptr %318, align 8, !tbaa !18
  %321 = getelementptr inbounds nuw i8, ptr %320, i64 2
  store i8 0, ptr %321, align 1, !tbaa !23
  store i64 2, ptr %317, align 8, !tbaa !24
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(3) getelementptr inbounds nuw (i8, ptr @__bucle.src.1.f, i64 4), ptr noundef nonnull align 1 dereferenceable(3) @.str.lit.137, i64 3, i1 false)
  store i32 2, ptr @__bucle.src.1.f, align 8, !tbaa !9
  %hdr.i289 = getelementptr i8, ptr %317, i64 -16
  %rc.i290 = load i64, ptr %hdr.i289, align 8
  %rc1.i291 = add i64 %rc.i290, -1
  store i64 %rc1.i291, ptr %hdr.i289, align 8
  %322 = icmp eq i64 %rc1.i291, 0
  br i1 %322, label %do_free.i292, label %bucle_arc_release.exit304

do_free.i292:                                     ; preds = %bucle_arc_release.exit287
  %tidp.i293 = getelementptr i8, ptr %317, i64 -8
  %tid.i294 = load i32, ptr %tidp.i293, align 4
  %323 = add i32 %tid.i294, -1
  %324 = icmp ult i32 %323, 63
  br i1 %324, label %lookup_desc.i296, label %skip_dtor.i295

lookup_desc.i296:                                 ; preds = %do_free.i292
  %idx.i297 = zext nneg i32 %tid.i294 to i64
  %slot.i298 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i297
  %desc.i299 = load ptr, ptr %slot.i298, align 8
  %325 = icmp eq ptr %desc.i299, null
  br i1 %325, label %skip_dtor.i295, label %read_dtor.i300

read_dtor.i300:                                   ; preds = %lookup_desc.i296
  %dtorp.i301 = getelementptr inbounds nuw i8, ptr %desc.i299, i64 16
  %dtor.i302 = load ptr, ptr %dtorp.i301, align 8
  %326 = icmp eq ptr %dtor.i302, null
  br i1 %326, label %skip_dtor.i295, label %call_dtor.i303

call_dtor.i303:                                   ; preds = %read_dtor.i300
  tail call void %dtor.i302(ptr nonnull %317)
  br label %skip_dtor.i295

skip_dtor.i295:                                   ; preds = %call_dtor.i303, %read_dtor.i300, %lookup_desc.i296, %do_free.i292
  tail call void @bucle_pool_free(ptr %hdr.i289)
  br label %bucle_arc_release.exit304

bucle_arc_release.exit304:                        ; preds = %bucle_arc_release.exit287, %skip_dtor.i295
  %327 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 2)
  %328 = getelementptr inbounds nuw i8, ptr %327, i64 16
  %329 = load ptr, ptr %328, align 8, !tbaa !18
  store i16 29554, ptr %329, align 1
  %330 = load ptr, ptr %328, align 8, !tbaa !18
  %331 = getelementptr inbounds nuw i8, ptr %330, i64 2
  store i8 0, ptr %331, align 1, !tbaa !23
  store i64 2, ptr %327, align 8, !tbaa !24
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(3) getelementptr inbounds nuw (i8, ptr @__bucle.src.1.g, i64 4), ptr noundef nonnull align 1 dereferenceable(3) @.str.lit.143, i64 3, i1 false)
  store i32 2, ptr @__bucle.src.1.g, align 8, !tbaa !9
  %hdr.i306 = getelementptr i8, ptr %327, i64 -16
  %rc.i307 = load i64, ptr %hdr.i306, align 8
  %rc1.i308 = add i64 %rc.i307, -1
  store i64 %rc1.i308, ptr %hdr.i306, align 8
  %332 = icmp eq i64 %rc1.i308, 0
  br i1 %332, label %do_free.i309, label %bucle_arc_release.exit321

do_free.i309:                                     ; preds = %bucle_arc_release.exit304
  %tidp.i310 = getelementptr i8, ptr %327, i64 -8
  %tid.i311 = load i32, ptr %tidp.i310, align 4
  %333 = add i32 %tid.i311, -1
  %334 = icmp ult i32 %333, 63
  br i1 %334, label %lookup_desc.i313, label %skip_dtor.i312

lookup_desc.i313:                                 ; preds = %do_free.i309
  %idx.i314 = zext nneg i32 %tid.i311 to i64
  %slot.i315 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i314
  %desc.i316 = load ptr, ptr %slot.i315, align 8
  %335 = icmp eq ptr %desc.i316, null
  br i1 %335, label %skip_dtor.i312, label %read_dtor.i317

read_dtor.i317:                                   ; preds = %lookup_desc.i313
  %dtorp.i318 = getelementptr inbounds nuw i8, ptr %desc.i316, i64 16
  %dtor.i319 = load ptr, ptr %dtorp.i318, align 8
  %336 = icmp eq ptr %dtor.i319, null
  br i1 %336, label %skip_dtor.i312, label %call_dtor.i320

call_dtor.i320:                                   ; preds = %read_dtor.i317
  tail call void %dtor.i319(ptr nonnull %327)
  br label %skip_dtor.i312

skip_dtor.i312:                                   ; preds = %call_dtor.i320, %read_dtor.i317, %lookup_desc.i313, %do_free.i309
  tail call void @bucle_pool_free(ptr %hdr.i306)
  br label %bucle_arc_release.exit321

bucle_arc_release.exit321:                        ; preds = %bucle_arc_release.exit304, %skip_dtor.i312
  %337 = load i32, ptr @__bucle.src.1.f, align 8, !tbaa !9
  %338 = zext i32 %337 to i64
  %339 = load i32, ptr @__bucle.src.1.g, align 8, !tbaa !9
  %340 = zext i32 %339 to i64
  %341 = add nuw nsw i64 %340, %338
  %342 = add nuw nsw i64 %341, 1
  %343 = tail call ptr @bucle_pool_malloc(i64 noundef %342) #30
  %344 = icmp eq ptr %343, null
  br i1 %344, label %345, label %bucle_string_view_concat.exit322

345:                                              ; preds = %bucle_arc_release.exit321
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.17) #29
  unreachable

bucle_string_view_concat.exit322:                 ; preds = %bucle_arc_release.exit321
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %343, ptr nonnull readonly align 4 getelementptr inbounds nuw (i8, ptr @__bucle.src.1.f, i64 4), i64 %338, i1 false)
  %346 = getelementptr inbounds nuw i8, ptr %343, i64 %338
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %346, ptr nonnull readonly align 4 getelementptr inbounds nuw (i8, ptr @__bucle.src.1.g, i64 4), i64 %340, i1 false)
  %347 = getelementptr inbounds nuw i8, ptr %343, i64 %341
  store i8 0, ptr %347, align 1, !tbaa !23
  %348 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %341)
  %349 = getelementptr inbounds nuw i8, ptr %348, i64 16
  %350 = load ptr, ptr %349, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %350, ptr nonnull readonly align 1 %343, i64 %341, i1 false)
  %351 = load ptr, ptr %349, align 8, !tbaa !18
  %352 = getelementptr inbounds nuw i8, ptr %351, i64 %341
  store i8 0, ptr %352, align 1, !tbaa !23
  store i64 %341, ptr %348, align 8, !tbaa !24
  tail call void @bucle_pool_free(ptr noundef nonnull %343)
  %353 = load ptr, ptr %349, align 8, !tbaa !18
  %354 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.47, ptr noundef %353) #29
  %355 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %356 = getelementptr inbounds nuw i8, ptr %355, i64 16
  %357 = load ptr, ptr %356, align 8, !tbaa !18
  store i8 32, ptr %357, align 1
  %358 = load ptr, ptr %356, align 8, !tbaa !18
  %359 = getelementptr inbounds nuw i8, ptr %358, i64 1
  store i8 0, ptr %359, align 1, !tbaa !23
  store i64 1, ptr %355, align 8, !tbaa !24
  %360 = load ptr, ptr %356, align 8, !tbaa !18
  %361 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.47, ptr noundef %360) #29
  %362 = load ptr, ptr @__bucle.src.1.s, align 8
  %363 = load i32, ptr @__bucle.src.1.f, align 8, !tbaa !9
  %364 = zext i32 %363 to i64
  %365 = icmp eq ptr %362, null
  br i1 %365, label %bucle_string_arc_length.exit324, label %366

366:                                              ; preds = %bucle_string_view_concat.exit322
  %367 = getelementptr inbounds nuw i8, ptr %362, i64 16
  %368 = load ptr, ptr %367, align 8, !tbaa !18
  %369 = load i64, ptr %362, align 8, !tbaa !24
  br label %bucle_string_arc_length.exit324

bucle_string_arc_length.exit324:                  ; preds = %bucle_string_view_concat.exit322, %366
  %370 = phi ptr [ %368, %366 ], [ @kPascalEmptyStringData, %bucle_string_view_concat.exit322 ]
  %371 = phi i64 [ %369, %366 ], [ 0, %bucle_string_view_concat.exit322 ]
  %372 = add i64 %371, %364
  %373 = add i64 %372, 1
  %374 = icmp slt i64 %373, 0
  br i1 %374, label %375, label %376

375:                                              ; preds = %bucle_string_arc_length.exit324
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.17, i64 noundef %373) #29
  unreachable

376:                                              ; preds = %bucle_string_arc_length.exit324
  %377 = tail call i64 @llvm.umax.i64(i64 %373, i64 1)
  %378 = tail call ptr @bucle_pool_malloc(i64 noundef %377) #30
  %379 = icmp eq ptr %378, null
  br i1 %379, label %380, label %bucle_string_view_concat.exit325

380:                                              ; preds = %376
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.17) #29
  unreachable

bucle_string_view_concat.exit325:                 ; preds = %376
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %378, ptr nonnull readonly align 4 getelementptr inbounds nuw (i8, ptr @__bucle.src.1.f, i64 4), i64 %364, i1 false)
  %381 = getelementptr inbounds nuw i8, ptr %378, i64 %364
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %381, ptr readonly align 1 %370, i64 %371, i1 false)
  %382 = getelementptr inbounds i8, ptr %378, i64 %372
  store i8 0, ptr %382, align 1, !tbaa !23
  %383 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %372)
  %384 = getelementptr inbounds nuw i8, ptr %383, i64 16
  %385 = load ptr, ptr %384, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %385, ptr nonnull readonly align 1 %378, i64 %372, i1 false)
  %386 = load ptr, ptr %384, align 8, !tbaa !18
  %387 = getelementptr inbounds i8, ptr %386, i64 %372
  store i8 0, ptr %387, align 1, !tbaa !23
  store i64 %372, ptr %383, align 8, !tbaa !24
  tail call void @bucle_pool_free(ptr noundef nonnull %378)
  %388 = load ptr, ptr %384, align 8, !tbaa !18
  %389 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.47, ptr noundef %388) #29
  %390 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %391 = getelementptr inbounds nuw i8, ptr %390, i64 16
  %392 = load ptr, ptr %391, align 8, !tbaa !18
  store i8 32, ptr %392, align 1
  %393 = load ptr, ptr %391, align 8, !tbaa !18
  %394 = getelementptr inbounds nuw i8, ptr %393, i64 1
  store i8 0, ptr %394, align 1, !tbaa !23
  store i64 1, ptr %390, align 8, !tbaa !24
  %395 = load ptr, ptr %391, align 8, !tbaa !18
  %396 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.47, ptr noundef %395) #29
  %397 = load ptr, ptr @__bucle.src.1.s, align 8
  %398 = icmp eq ptr %397, null
  br i1 %398, label %bucle_string_arc_length.exit327, label %399

399:                                              ; preds = %bucle_string_view_concat.exit325
  %400 = getelementptr inbounds nuw i8, ptr %397, i64 16
  %401 = load ptr, ptr %400, align 8, !tbaa !18
  %402 = load i64, ptr %397, align 8, !tbaa !24
  br label %bucle_string_arc_length.exit327

bucle_string_arc_length.exit327:                  ; preds = %bucle_string_view_concat.exit325, %399
  %403 = phi ptr [ %401, %399 ], [ @kPascalEmptyStringData, %bucle_string_view_concat.exit325 ]
  %404 = phi i64 [ %402, %399 ], [ 0, %bucle_string_view_concat.exit325 ]
  %405 = load i32, ptr @__bucle.src.1.g, align 8, !tbaa !9
  %406 = zext i32 %405 to i64
  %407 = add i64 %404, %406
  %408 = add i64 %407, 1
  %409 = icmp slt i64 %408, 0
  br i1 %409, label %410, label %411

410:                                              ; preds = %bucle_string_arc_length.exit327
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.17, i64 noundef %408) #29
  unreachable

411:                                              ; preds = %bucle_string_arc_length.exit327
  %412 = tail call i64 @llvm.umax.i64(i64 %408, i64 1)
  %413 = tail call ptr @bucle_pool_malloc(i64 noundef %412) #30
  %414 = icmp eq ptr %413, null
  br i1 %414, label %415, label %bucle_string_view_concat.exit328

415:                                              ; preds = %411
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.17) #29
  unreachable

bucle_string_view_concat.exit328:                 ; preds = %411
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %413, ptr readonly align 1 %403, i64 %404, i1 false)
  %416 = getelementptr inbounds i8, ptr %413, i64 %404
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %416, ptr nonnull readonly align 4 getelementptr inbounds nuw (i8, ptr @__bucle.src.1.g, i64 4), i64 %406, i1 false)
  %417 = getelementptr inbounds i8, ptr %413, i64 %407
  store i8 0, ptr %417, align 1, !tbaa !23
  %418 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %407)
  %419 = getelementptr inbounds nuw i8, ptr %418, i64 16
  %420 = load ptr, ptr %419, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %420, ptr nonnull readonly align 1 %413, i64 %407, i1 false)
  %421 = load ptr, ptr %419, align 8, !tbaa !18
  %422 = getelementptr inbounds i8, ptr %421, i64 %407
  store i8 0, ptr %422, align 1, !tbaa !23
  store i64 %407, ptr %418, align 8, !tbaa !24
  tail call void @bucle_pool_free(ptr noundef nonnull %413)
  %423 = load ptr, ptr %419, align 8, !tbaa !18
  %424 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.47, ptr noundef %423) #29
  %425 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %426 = getelementptr inbounds nuw i8, ptr %425, i64 16
  %427 = load ptr, ptr %426, align 8, !tbaa !18
  store i8 32, ptr %427, align 1
  %428 = load ptr, ptr %426, align 8, !tbaa !18
  %429 = getelementptr inbounds nuw i8, ptr %428, i64 1
  store i8 0, ptr %429, align 1, !tbaa !23
  store i64 1, ptr %425, align 8, !tbaa !24
  %430 = load ptr, ptr %426, align 8, !tbaa !18
  %431 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.47, ptr noundef %430) #29
  %432 = load i64, ptr @__bucle.src.1.c, align 8
  %433 = load i32, ptr @__bucle.src.1.g, align 8, !tbaa !9
  %434 = zext i32 %433 to i64
  %435 = add nuw nsw i64 %434, 2
  %436 = tail call ptr @bucle_pool_malloc(i64 noundef %435) #30
  %437 = icmp eq ptr %436, null
  br i1 %437, label %438, label %bucle_string_view_concat.exit329

438:                                              ; preds = %bucle_string_view_concat.exit328
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.17) #29
  unreachable

bucle_string_view_concat.exit329:                 ; preds = %bucle_string_view_concat.exit328
  %439 = trunc i64 %432 to i8
  %440 = add nuw nsw i64 %434, 1
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %436, ptr nonnull readonly align 4 getelementptr inbounds nuw (i8, ptr @__bucle.src.1.g, i64 4), i64 %434, i1 false)
  %441 = getelementptr inbounds nuw i8, ptr %436, i64 %434
  store i8 %439, ptr %441, align 1
  %442 = getelementptr inbounds nuw i8, ptr %436, i64 %440
  store i8 0, ptr %442, align 1, !tbaa !23
  %443 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %440)
  %444 = getelementptr inbounds nuw i8, ptr %443, i64 16
  %445 = load ptr, ptr %444, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(1) %445, ptr noundef nonnull readonly align 1 dereferenceable(1) %436, i64 %440, i1 false)
  %446 = load ptr, ptr %444, align 8, !tbaa !18
  %447 = getelementptr inbounds nuw i8, ptr %446, i64 %440
  store i8 0, ptr %447, align 1, !tbaa !23
  store i64 %440, ptr %443, align 8, !tbaa !24
  tail call void @bucle_pool_free(ptr noundef nonnull %436)
  %448 = load ptr, ptr %444, align 8, !tbaa !18
  %449 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.47, ptr noundef %448) #29
  %putchar.i330 = tail call i32 @putchar(i32 10)
  %hdr.i332 = getelementptr i8, ptr %443, i64 -16
  %rc.i333 = load i64, ptr %hdr.i332, align 8
  %rc1.i334 = add i64 %rc.i333, -1
  store i64 %rc1.i334, ptr %hdr.i332, align 8
  %450 = icmp eq i64 %rc1.i334, 0
  br i1 %450, label %do_free.i335, label %bucle_arc_release.exit347

do_free.i335:                                     ; preds = %bucle_string_view_concat.exit329
  %tidp.i336 = getelementptr i8, ptr %443, i64 -8
  %tid.i337 = load i32, ptr %tidp.i336, align 4
  %451 = add i32 %tid.i337, -1
  %452 = icmp ult i32 %451, 63
  br i1 %452, label %lookup_desc.i339, label %skip_dtor.i338

lookup_desc.i339:                                 ; preds = %do_free.i335
  %idx.i340 = zext nneg i32 %tid.i337 to i64
  %slot.i341 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i340
  %desc.i342 = load ptr, ptr %slot.i341, align 8
  %453 = icmp eq ptr %desc.i342, null
  br i1 %453, label %skip_dtor.i338, label %read_dtor.i343

read_dtor.i343:                                   ; preds = %lookup_desc.i339
  %dtorp.i344 = getelementptr inbounds nuw i8, ptr %desc.i342, i64 16
  %dtor.i345 = load ptr, ptr %dtorp.i344, align 8
  %454 = icmp eq ptr %dtor.i345, null
  br i1 %454, label %skip_dtor.i338, label %call_dtor.i346

call_dtor.i346:                                   ; preds = %read_dtor.i343
  tail call void %dtor.i345(ptr nonnull %443)
  br label %skip_dtor.i338

skip_dtor.i338:                                   ; preds = %call_dtor.i346, %read_dtor.i343, %lookup_desc.i339, %do_free.i335
  tail call void @bucle_pool_free(ptr %hdr.i332)
  br label %bucle_arc_release.exit347

bucle_arc_release.exit347:                        ; preds = %bucle_string_view_concat.exit329, %skip_dtor.i338
  %hdr.i349 = getelementptr i8, ptr %425, i64 -16
  %rc.i350 = load i64, ptr %hdr.i349, align 4
  %rc1.i351 = add i64 %rc.i350, -1
  store i64 %rc1.i351, ptr %hdr.i349, align 4
  %455 = icmp eq i64 %rc1.i351, 0
  br i1 %455, label %do_free.i352, label %bucle_arc_release.exit364

do_free.i352:                                     ; preds = %bucle_arc_release.exit347
  %tidp.i353 = getelementptr i8, ptr %425, i64 -8
  %tid.i354 = load i32, ptr %tidp.i353, align 4
  %456 = add i32 %tid.i354, -1
  %457 = icmp ult i32 %456, 63
  br i1 %457, label %lookup_desc.i356, label %skip_dtor.i355

lookup_desc.i356:                                 ; preds = %do_free.i352
  %idx.i357 = zext nneg i32 %tid.i354 to i64
  %slot.i358 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i357
  %desc.i359 = load ptr, ptr %slot.i358, align 8
  %458 = icmp eq ptr %desc.i359, null
  br i1 %458, label %skip_dtor.i355, label %read_dtor.i360

read_dtor.i360:                                   ; preds = %lookup_desc.i356
  %dtorp.i361 = getelementptr inbounds nuw i8, ptr %desc.i359, i64 16
  %dtor.i362 = load ptr, ptr %dtorp.i361, align 8
  %459 = icmp eq ptr %dtor.i362, null
  br i1 %459, label %skip_dtor.i355, label %call_dtor.i363

call_dtor.i363:                                   ; preds = %read_dtor.i360
  tail call void %dtor.i362(ptr nonnull %425)
  br label %skip_dtor.i355

skip_dtor.i355:                                   ; preds = %call_dtor.i363, %read_dtor.i360, %lookup_desc.i356, %do_free.i352
  tail call void @bucle_pool_free(ptr %hdr.i349)
  br label %bucle_arc_release.exit364

bucle_arc_release.exit364:                        ; preds = %bucle_arc_release.exit347, %skip_dtor.i355
  %hdr.i366 = getelementptr i8, ptr %418, i64 -16
  %rc.i367 = load i64, ptr %hdr.i366, align 4
  %rc1.i368 = add i64 %rc.i367, -1
  store i64 %rc1.i368, ptr %hdr.i366, align 4
  %460 = icmp eq i64 %rc1.i368, 0
  br i1 %460, label %do_free.i369, label %bucle_arc_release.exit381

do_free.i369:                                     ; preds = %bucle_arc_release.exit364
  %tidp.i370 = getelementptr i8, ptr %418, i64 -8
  %tid.i371 = load i32, ptr %tidp.i370, align 4
  %461 = add i32 %tid.i371, -1
  %462 = icmp ult i32 %461, 63
  br i1 %462, label %lookup_desc.i373, label %skip_dtor.i372

lookup_desc.i373:                                 ; preds = %do_free.i369
  %idx.i374 = zext nneg i32 %tid.i371 to i64
  %slot.i375 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i374
  %desc.i376 = load ptr, ptr %slot.i375, align 8
  %463 = icmp eq ptr %desc.i376, null
  br i1 %463, label %skip_dtor.i372, label %read_dtor.i377

read_dtor.i377:                                   ; preds = %lookup_desc.i373
  %dtorp.i378 = getelementptr inbounds nuw i8, ptr %desc.i376, i64 16
  %dtor.i379 = load ptr, ptr %dtorp.i378, align 8
  %464 = icmp eq ptr %dtor.i379, null
  br i1 %464, label %skip_dtor.i372, label %call_dtor.i380

call_dtor.i380:                                   ; preds = %read_dtor.i377
  tail call void %dtor.i379(ptr nonnull %418)
  br label %skip_dtor.i372

skip_dtor.i372:                                   ; preds = %call_dtor.i380, %read_dtor.i377, %lookup_desc.i373, %do_free.i369
  tail call void @bucle_pool_free(ptr %hdr.i366)
  br label %bucle_arc_release.exit381

bucle_arc_release.exit381:                        ; preds = %bucle_arc_release.exit364, %skip_dtor.i372
  %hdr.i383 = getelementptr i8, ptr %390, i64 -16
  %rc.i384 = load i64, ptr %hdr.i383, align 4
  %rc1.i385 = add i64 %rc.i384, -1
  store i64 %rc1.i385, ptr %hdr.i383, align 4
  %465 = icmp eq i64 %rc1.i385, 0
  br i1 %465, label %do_free.i386, label %bucle_arc_release.exit398

do_free.i386:                                     ; preds = %bucle_arc_release.exit381
  %tidp.i387 = getelementptr i8, ptr %390, i64 -8
  %tid.i388 = load i32, ptr %tidp.i387, align 4
  %466 = add i32 %tid.i388, -1
  %467 = icmp ult i32 %466, 63
  br i1 %467, label %lookup_desc.i390, label %skip_dtor.i389

lookup_desc.i390:                                 ; preds = %do_free.i386
  %idx.i391 = zext nneg i32 %tid.i388 to i64
  %slot.i392 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i391
  %desc.i393 = load ptr, ptr %slot.i392, align 8
  %468 = icmp eq ptr %desc.i393, null
  br i1 %468, label %skip_dtor.i389, label %read_dtor.i394

read_dtor.i394:                                   ; preds = %lookup_desc.i390
  %dtorp.i395 = getelementptr inbounds nuw i8, ptr %desc.i393, i64 16
  %dtor.i396 = load ptr, ptr %dtorp.i395, align 8
  %469 = icmp eq ptr %dtor.i396, null
  br i1 %469, label %skip_dtor.i389, label %call_dtor.i397

call_dtor.i397:                                   ; preds = %read_dtor.i394
  tail call void %dtor.i396(ptr nonnull %390)
  br label %skip_dtor.i389

skip_dtor.i389:                                   ; preds = %call_dtor.i397, %read_dtor.i394, %lookup_desc.i390, %do_free.i386
  tail call void @bucle_pool_free(ptr %hdr.i383)
  br label %bucle_arc_release.exit398

bucle_arc_release.exit398:                        ; preds = %bucle_arc_release.exit381, %skip_dtor.i389
  %hdr.i400 = getelementptr i8, ptr %383, i64 -16
  %rc.i401 = load i64, ptr %hdr.i400, align 4
  %rc1.i402 = add i64 %rc.i401, -1
  store i64 %rc1.i402, ptr %hdr.i400, align 4
  %470 = icmp eq i64 %rc1.i402, 0
  br i1 %470, label %do_free.i403, label %bucle_arc_release.exit415

do_free.i403:                                     ; preds = %bucle_arc_release.exit398
  %tidp.i404 = getelementptr i8, ptr %383, i64 -8
  %tid.i405 = load i32, ptr %tidp.i404, align 4
  %471 = add i32 %tid.i405, -1
  %472 = icmp ult i32 %471, 63
  br i1 %472, label %lookup_desc.i407, label %skip_dtor.i406

lookup_desc.i407:                                 ; preds = %do_free.i403
  %idx.i408 = zext nneg i32 %tid.i405 to i64
  %slot.i409 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i408
  %desc.i410 = load ptr, ptr %slot.i409, align 8
  %473 = icmp eq ptr %desc.i410, null
  br i1 %473, label %skip_dtor.i406, label %read_dtor.i411

read_dtor.i411:                                   ; preds = %lookup_desc.i407
  %dtorp.i412 = getelementptr inbounds nuw i8, ptr %desc.i410, i64 16
  %dtor.i413 = load ptr, ptr %dtorp.i412, align 8
  %474 = icmp eq ptr %dtor.i413, null
  br i1 %474, label %skip_dtor.i406, label %call_dtor.i414

call_dtor.i414:                                   ; preds = %read_dtor.i411
  tail call void %dtor.i413(ptr nonnull %383)
  br label %skip_dtor.i406

skip_dtor.i406:                                   ; preds = %call_dtor.i414, %read_dtor.i411, %lookup_desc.i407, %do_free.i403
  tail call void @bucle_pool_free(ptr %hdr.i400)
  br label %bucle_arc_release.exit415

bucle_arc_release.exit415:                        ; preds = %bucle_arc_release.exit398, %skip_dtor.i406
  %hdr.i417 = getelementptr i8, ptr %355, i64 -16
  %rc.i418 = load i64, ptr %hdr.i417, align 4
  %rc1.i419 = add i64 %rc.i418, -1
  store i64 %rc1.i419, ptr %hdr.i417, align 4
  %475 = icmp eq i64 %rc1.i419, 0
  br i1 %475, label %do_free.i420, label %bucle_arc_release.exit432

do_free.i420:                                     ; preds = %bucle_arc_release.exit415
  %tidp.i421 = getelementptr i8, ptr %355, i64 -8
  %tid.i422 = load i32, ptr %tidp.i421, align 4
  %476 = add i32 %tid.i422, -1
  %477 = icmp ult i32 %476, 63
  br i1 %477, label %lookup_desc.i424, label %skip_dtor.i423

lookup_desc.i424:                                 ; preds = %do_free.i420
  %idx.i425 = zext nneg i32 %tid.i422 to i64
  %slot.i426 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i425
  %desc.i427 = load ptr, ptr %slot.i426, align 8
  %478 = icmp eq ptr %desc.i427, null
  br i1 %478, label %skip_dtor.i423, label %read_dtor.i428

read_dtor.i428:                                   ; preds = %lookup_desc.i424
  %dtorp.i429 = getelementptr inbounds nuw i8, ptr %desc.i427, i64 16
  %dtor.i430 = load ptr, ptr %dtorp.i429, align 8
  %479 = icmp eq ptr %dtor.i430, null
  br i1 %479, label %skip_dtor.i423, label %call_dtor.i431

call_dtor.i431:                                   ; preds = %read_dtor.i428
  tail call void %dtor.i430(ptr nonnull %355)
  br label %skip_dtor.i423

skip_dtor.i423:                                   ; preds = %call_dtor.i431, %read_dtor.i428, %lookup_desc.i424, %do_free.i420
  tail call void @bucle_pool_free(ptr %hdr.i417)
  br label %bucle_arc_release.exit432

bucle_arc_release.exit432:                        ; preds = %bucle_arc_release.exit415, %skip_dtor.i423
  %hdr.i434 = getelementptr i8, ptr %348, i64 -16
  %rc.i435 = load i64, ptr %hdr.i434, align 4
  %rc1.i436 = add i64 %rc.i435, -1
  store i64 %rc1.i436, ptr %hdr.i434, align 4
  %480 = icmp eq i64 %rc1.i436, 0
  br i1 %480, label %do_free.i437, label %bucle_arc_release.exit449

do_free.i437:                                     ; preds = %bucle_arc_release.exit432
  %tidp.i438 = getelementptr i8, ptr %348, i64 -8
  %tid.i439 = load i32, ptr %tidp.i438, align 4
  %481 = add i32 %tid.i439, -1
  %482 = icmp ult i32 %481, 63
  br i1 %482, label %lookup_desc.i441, label %skip_dtor.i440

lookup_desc.i441:                                 ; preds = %do_free.i437
  %idx.i442 = zext nneg i32 %tid.i439 to i64
  %slot.i443 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i442
  %desc.i444 = load ptr, ptr %slot.i443, align 8
  %483 = icmp eq ptr %desc.i444, null
  br i1 %483, label %skip_dtor.i440, label %read_dtor.i445

read_dtor.i445:                                   ; preds = %lookup_desc.i441
  %dtorp.i446 = getelementptr inbounds nuw i8, ptr %desc.i444, i64 16
  %dtor.i447 = load ptr, ptr %dtorp.i446, align 8
  %484 = icmp eq ptr %dtor.i447, null
  br i1 %484, label %skip_dtor.i440, label %call_dtor.i448

call_dtor.i448:                                   ; preds = %read_dtor.i445
  tail call void %dtor.i447(ptr nonnull %348)
  br label %skip_dtor.i440

skip_dtor.i440:                                   ; preds = %call_dtor.i448, %read_dtor.i445, %lookup_desc.i441, %do_free.i437
  tail call void @bucle_pool_free(ptr %hdr.i434)
  br label %bucle_arc_release.exit449

bucle_arc_release.exit449:                        ; preds = %bucle_arc_release.exit432, %skip_dtor.i440
  %485 = load i64, ptr @__bucle.src.1.d, align 8
  %486 = load i32, ptr @__bucle.src.1.g, align 8, !tbaa !9
  %487 = zext i32 %486 to i64
  %488 = add nuw nsw i64 %487, 2
  %489 = tail call ptr @bucle_pool_malloc(i64 noundef %488) #30
  %490 = icmp eq ptr %489, null
  br i1 %490, label %491, label %bucle_string_view_concat.exit450

491:                                              ; preds = %bucle_arc_release.exit449
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.17) #29
  unreachable

bucle_string_view_concat.exit450:                 ; preds = %bucle_arc_release.exit449
  %492 = trunc i64 %485 to i8
  %493 = add nuw nsw i64 %487, 1
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %489, ptr nonnull readonly align 4 getelementptr inbounds nuw (i8, ptr @__bucle.src.1.g, i64 4), i64 %487, i1 false)
  %494 = getelementptr inbounds nuw i8, ptr %489, i64 %487
  store i8 %492, ptr %494, align 1
  %495 = getelementptr inbounds nuw i8, ptr %489, i64 %493
  store i8 0, ptr %495, align 1, !tbaa !23
  %496 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %493)
  %497 = getelementptr inbounds nuw i8, ptr %496, i64 16
  %498 = load ptr, ptr %497, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(1) %498, ptr noundef nonnull readonly align 1 dereferenceable(1) %489, i64 %493, i1 false)
  %499 = load ptr, ptr %497, align 8, !tbaa !18
  %500 = getelementptr inbounds nuw i8, ptr %499, i64 %493
  store i8 0, ptr %500, align 1, !tbaa !23
  store i64 %493, ptr %496, align 8, !tbaa !24
  tail call void @bucle_pool_free(ptr noundef nonnull %489)
  %501 = load i64, ptr %496, align 8, !tbaa !24
  %502 = icmp sgt i64 %501, 8
  br i1 %502, label %503, label %bucle_fixed_string_from_arc.exit

503:                                              ; preds = %bucle_string_view_concat.exit450
  tail call fastcc void @bucle_fixed_string_capacity_error(i64 noundef %501, i64 noundef 8)
  unreachable

bucle_fixed_string_from_arc.exit:                 ; preds = %bucle_string_view_concat.exit450
  %504 = load ptr, ptr %497, align 8, !tbaa !18
  %505 = add nsw i64 %501, 1
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 4 getelementptr inbounds nuw (i8, ptr @__bucle.src.1.f, i64 4), ptr align 1 %504, i64 %505, i1 false)
  %506 = trunc i64 %501 to i32
  store i32 %506, ptr @__bucle.src.1.f, align 8, !tbaa !9
  %hdr.i452 = getelementptr i8, ptr %496, i64 -16
  %rc.i453 = load i64, ptr %hdr.i452, align 8
  %rc1.i454 = add i64 %rc.i453, -1
  store i64 %rc1.i454, ptr %hdr.i452, align 8
  %507 = icmp eq i64 %rc1.i454, 0
  br i1 %507, label %do_free.i455, label %bucle_arc_release.exit467

do_free.i455:                                     ; preds = %bucle_fixed_string_from_arc.exit
  %tidp.i456 = getelementptr i8, ptr %496, i64 -8
  %tid.i457 = load i32, ptr %tidp.i456, align 4
  %508 = add i32 %tid.i457, -1
  %509 = icmp ult i32 %508, 63
  br i1 %509, label %lookup_desc.i459, label %skip_dtor.i458

lookup_desc.i459:                                 ; preds = %do_free.i455
  %idx.i460 = zext nneg i32 %tid.i457 to i64
  %slot.i461 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i460
  %desc.i462 = load ptr, ptr %slot.i461, align 8
  %510 = icmp eq ptr %desc.i462, null
  br i1 %510, label %skip_dtor.i458, label %read_dtor.i463

read_dtor.i463:                                   ; preds = %lookup_desc.i459
  %dtorp.i464 = getelementptr inbounds nuw i8, ptr %desc.i462, i64 16
  %dtor.i465 = load ptr, ptr %dtorp.i464, align 8
  %511 = icmp eq ptr %dtor.i465, null
  br i1 %511, label %skip_dtor.i458, label %call_dtor.i466

call_dtor.i466:                                   ; preds = %read_dtor.i463
  tail call void %dtor.i465(ptr nonnull %496)
  br label %skip_dtor.i458

skip_dtor.i458:                                   ; preds = %call_dtor.i466, %read_dtor.i463, %lookup_desc.i459, %do_free.i455
  tail call void @bucle_pool_free(ptr %hdr.i452)
  br label %bucle_arc_release.exit467

bucle_arc_release.exit467:                        ; preds = %bucle_fixed_string_from_arc.exit, %skip_dtor.i458
  %512 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.47, ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @__bucle.src.1.f, i64 4)) #29
  %513 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %514 = getelementptr inbounds nuw i8, ptr %513, i64 16
  %515 = load ptr, ptr %514, align 8, !tbaa !18
  store i8 32, ptr %515, align 1
  %516 = load ptr, ptr %514, align 8, !tbaa !18
  %517 = getelementptr inbounds nuw i8, ptr %516, i64 1
  store i8 0, ptr %517, align 1, !tbaa !23
  store i64 1, ptr %513, align 8, !tbaa !24
  %518 = load ptr, ptr %514, align 8, !tbaa !18
  %519 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.47, ptr noundef %518) #29
  %520 = load i32, ptr @__bucle.src.1.f, align 8, !tbaa !9
  %521 = zext i32 %520 to i64
  %522 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %521)
  %putchar.i468 = tail call i32 @putchar(i32 10)
  %hdr.i470 = getelementptr i8, ptr %513, i64 -16
  %rc.i471 = load i64, ptr %hdr.i470, align 8
  %rc1.i472 = add i64 %rc.i471, -1
  store i64 %rc1.i472, ptr %hdr.i470, align 8
  %523 = icmp eq i64 %rc1.i472, 0
  br i1 %523, label %do_free.i473, label %bucle_arc_release.exit485

do_free.i473:                                     ; preds = %bucle_arc_release.exit467
  %tidp.i474 = getelementptr i8, ptr %513, i64 -8
  %tid.i475 = load i32, ptr %tidp.i474, align 4
  %524 = add i32 %tid.i475, -1
  %525 = icmp ult i32 %524, 63
  br i1 %525, label %lookup_desc.i477, label %skip_dtor.i476

lookup_desc.i477:                                 ; preds = %do_free.i473
  %idx.i478 = zext nneg i32 %tid.i475 to i64
  %slot.i479 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i478
  %desc.i480 = load ptr, ptr %slot.i479, align 8
  %526 = icmp eq ptr %desc.i480, null
  br i1 %526, label %skip_dtor.i476, label %read_dtor.i481

read_dtor.i481:                                   ; preds = %lookup_desc.i477
  %dtorp.i482 = getelementptr inbounds nuw i8, ptr %desc.i480, i64 16
  %dtor.i483 = load ptr, ptr %dtorp.i482, align 8
  %527 = icmp eq ptr %dtor.i483, null
  br i1 %527, label %skip_dtor.i476, label %call_dtor.i484

call_dtor.i484:                                   ; preds = %read_dtor.i481
  tail call void %dtor.i483(ptr nonnull %513)
  br label %skip_dtor.i476

skip_dtor.i476:                                   ; preds = %call_dtor.i484, %read_dtor.i481, %lookup_desc.i477, %do_free.i473
  tail call void @bucle_pool_free(ptr %hdr.i470)
  br label %bucle_arc_release.exit485

bucle_arc_release.exit485:                        ; preds = %bucle_arc_release.exit467, %skip_dtor.i476
  %528 = load ptr, ptr @__bucle.src.1.s, align 8
  %529 = icmp eq ptr %528, null
  br i1 %529, label %bucle_string_arc_length.exit487, label %530

530:                                              ; preds = %bucle_arc_release.exit485
  %531 = getelementptr inbounds nuw i8, ptr %528, i64 16
  %532 = load ptr, ptr %531, align 8, !tbaa !18
  %533 = load i64, ptr %528, align 8, !tbaa !24
  br label %bucle_string_arc_length.exit487

bucle_string_arc_length.exit487:                  ; preds = %bucle_arc_release.exit485, %530
  %534 = phi ptr [ %532, %530 ], [ @kPascalEmptyStringData, %bucle_arc_release.exit485 ]
  %535 = phi i64 [ %533, %530 ], [ 0, %bucle_arc_release.exit485 ]
  %536 = load i32, ptr @__bucle.src.1.f, align 8, !tbaa !9
  %537 = zext i32 %536 to i64
  %538 = add i64 %535, %537
  %539 = add i64 %538, 1
  %540 = icmp slt i64 %539, 0
  br i1 %540, label %541, label %542

541:                                              ; preds = %bucle_string_arc_length.exit487
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.17, i64 noundef %539) #29
  unreachable

542:                                              ; preds = %bucle_string_arc_length.exit487
  %543 = tail call i64 @llvm.umax.i64(i64 %539, i64 1)
  %544 = tail call ptr @bucle_pool_malloc(i64 noundef %543) #30
  %545 = icmp eq ptr %544, null
  br i1 %545, label %546, label %bucle_string_view_concat.exit488

546:                                              ; preds = %542
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.17) #29
  unreachable

bucle_string_view_concat.exit488:                 ; preds = %542
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %544, ptr readonly align 1 %534, i64 %535, i1 false)
  %547 = getelementptr inbounds i8, ptr %544, i64 %535
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %547, ptr nonnull readonly align 4 getelementptr inbounds nuw (i8, ptr @__bucle.src.1.f, i64 4), i64 %537, i1 false)
  %548 = getelementptr inbounds i8, ptr %544, i64 %538
  store i8 0, ptr %548, align 1, !tbaa !23
  %549 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %538)
  %550 = getelementptr inbounds nuw i8, ptr %549, i64 16
  %551 = load ptr, ptr %550, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %551, ptr nonnull readonly align 1 %544, i64 %538, i1 false)
  %552 = load ptr, ptr %550, align 8, !tbaa !18
  %553 = getelementptr inbounds i8, ptr %552, i64 %538
  store i8 0, ptr %553, align 1, !tbaa !23
  store i64 %538, ptr %549, align 8, !tbaa !24
  tail call void @bucle_pool_free(ptr noundef nonnull %544)
  %554 = tail call fastcc ptr @__bucle.src.4.wrap(ptr nonnull %549)
  %555 = getelementptr inbounds nuw i8, ptr %554, i64 16
  %556 = load ptr, ptr %555, align 8, !tbaa !18
  %557 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.47, ptr noundef %556) #29
  %putchar.i489 = tail call i32 @putchar(i32 10)
  %hdr.i491 = getelementptr i8, ptr %554, i64 -16
  %rc.i492 = load i64, ptr %hdr.i491, align 8
  %rc1.i493 = add i64 %rc.i492, -1
  store i64 %rc1.i493, ptr %hdr.i491, align 8
  %558 = icmp eq i64 %rc1.i493, 0
  br i1 %558, label %do_free.i494, label %bucle_arc_release.exit506

do_free.i494:                                     ; preds = %bucle_string_view_concat.exit488
  %tidp.i495 = getelementptr i8, ptr %554, i64 -8
  %tid.i496 = load i32, ptr %tidp.i495, align 4
  %559 = add i32 %tid.i496, -1
  %560 = icmp ult i32 %559, 63
  br i1 %560, label %lookup_desc.i498, label %skip_dtor.i497

lookup_desc.i498:                                 ; preds = %do_free.i494
  %idx.i499 = zext nneg i32 %tid.i496 to i64
  %slot.i500 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i499
  %desc.i501 = load ptr, ptr %slot.i500, align 8
  %561 = icmp eq ptr %desc.i501, null
  br i1 %561, label %skip_dtor.i497, label %read_dtor.i502

read_dtor.i502:                                   ; preds = %lookup_desc.i498
  %dtorp.i503 = getelementptr inbounds nuw i8, ptr %desc.i501, i64 16
  %dtor.i504 = load ptr, ptr %dtorp.i503, align 8
  %562 = icmp eq ptr %dtor.i504, null
  br i1 %562, label %skip_dtor.i497, label %call_dtor.i505

call_dtor.i505:                                   ; preds = %read_dtor.i502
  tail call void %dtor.i504(ptr nonnull %554)
  br label %skip_dtor.i497

skip_dtor.i497:                                   ; preds = %call_dtor.i505, %read_dtor.i502, %lookup_desc.i498, %do_free.i494
  tail call void @bucle_pool_free(ptr %hdr.i491)
  br label %bucle_arc_release.exit506

bucle_arc_release.exit506:                        ; preds = %bucle_string_view_concat.exit488, %skip_dtor.i497
  %hdr.i508 = getelementptr i8, ptr %549, i64 -16
  %rc.i509 = load i64, ptr %hdr.i508, align 4
  %rc1.i510 = add i64 %rc.i509, -1
  store i64 %rc1.i510, ptr %hdr.i508, align 4
  %563 = icmp eq i64 %rc1.i510, 0
  br i1 %563, label %do_free.i511, label %bucle_arc_release.exit523

do_free.i511:                                     ; preds = %bucle_arc_release.exit506
  %tidp.i512 = getelementptr i8, ptr %549, i64 -8
  %tid.i513 = load i32, ptr %tidp.i512, align 4
  %564 = add i32 %tid.i513, -1
  %565 = icmp ult i32 %564, 63
  br i1 %565, label %lookup_desc.i515, label %skip_dtor.i514

lookup_desc.i515:                                 ; preds = %do_free.i511
  %idx.i516 = zext nneg i32 %tid.i513 to i64
  %slot.i517 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i516
  %desc.i518 = load ptr, ptr %slot.i517, align 8
  %566 = icmp eq ptr %desc.i518, null
  br i1 %566, label %skip_dtor.i514, label %read_dtor.i519

read_dtor.i519:                                   ; preds = %lookup_desc.i515
  %dtorp.i520 = getelementptr inbounds nuw i8, ptr %desc.i518, i64 16
  %dtor.i521 = load ptr, ptr %dtorp.i520, align 8
  %567 = icmp eq ptr %dtor.i521, null
  br i1 %567, label %skip_dtor.i514, label %call_dtor.i522

call_dtor.i522:                                   ; preds = %read_dtor.i519
  tail call void %dtor.i521(ptr nonnull %549)
  br label %skip_dtor.i514

skip_dtor.i514:                                   ; preds = %call_dtor.i522, %read_dtor.i519, %lookup_desc.i515, %do_free.i511
  tail call void @bucle_pool_free(ptr %hdr.i508)
  br label %bucle_arc_release.exit523

bucle_arc_release.exit523:                        ; preds = %bucle_arc_release.exit506, %skip_dtor.i514
  %568 = load ptr, ptr @__bucle.src.1.s, align 8
  %569 = icmp eq ptr %568, null
  br i1 %569, label %.thread992, label %572

.thread992:                                       ; preds = %bucle_arc_release.exit523
  %570 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 0)
  %571 = getelementptr inbounds nuw i8, ptr %570, i64 16
  br label %pascal_string_concat.exit524

572:                                              ; preds = %bucle_arc_release.exit523
  %573 = load i64, ptr %568, align 8, !tbaa !24
  %574 = shl i64 %573, 1
  %575 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %574)
  %576 = getelementptr inbounds nuw i8, ptr %575, i64 16
  %577 = load ptr, ptr %576, align 8, !tbaa !18
  %578 = getelementptr inbounds nuw i8, ptr %568, i64 16
  %579 = load ptr, ptr %578, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %577, ptr align 1 %579, i64 %573, i1 false)
  %580 = load ptr, ptr %578, align 8, !tbaa !18
  br label %pascal_string_concat.exit524

pascal_string_concat.exit524:                     ; preds = %.thread992, %572
  %581 = phi i64 [ %573, %572 ], [ 0, %.thread992 ]
  %582 = phi i64 [ %574, %572 ], [ 0, %.thread992 ]
  %583 = phi ptr [ %575, %572 ], [ %570, %.thread992 ]
  %584 = phi ptr [ %576, %572 ], [ %571, %.thread992 ]
  %585 = phi ptr [ %580, %572 ], [ @kPascalEmptyStringData, %.thread992 ]
  %586 = load ptr, ptr %584, align 8, !tbaa !18
  %587 = getelementptr inbounds i8, ptr %586, i64 %581
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %587, ptr align 1 %585, i64 %581, i1 false)
  %588 = load ptr, ptr %584, align 8, !tbaa !18
  %589 = getelementptr inbounds i8, ptr %588, i64 %582
  store i8 0, ptr %589, align 1, !tbaa !23
  store i64 %582, ptr %583, align 8, !tbaa !24
  %590 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %582)
  %putchar.i525 = tail call i32 @putchar(i32 10)
  %hdr.i527 = getelementptr i8, ptr %583, i64 -16
  %rc.i528 = load i64, ptr %hdr.i527, align 8
  %rc1.i529 = add i64 %rc.i528, -1
  store i64 %rc1.i529, ptr %hdr.i527, align 8
  %591 = icmp eq i64 %rc1.i529, 0
  br i1 %591, label %do_free.i530, label %bucle_arc_release.exit542

do_free.i530:                                     ; preds = %pascal_string_concat.exit524
  %tidp.i531 = getelementptr i8, ptr %583, i64 -8
  %tid.i532 = load i32, ptr %tidp.i531, align 4
  %592 = add i32 %tid.i532, -1
  %593 = icmp ult i32 %592, 63
  br i1 %593, label %lookup_desc.i534, label %skip_dtor.i533

lookup_desc.i534:                                 ; preds = %do_free.i530
  %idx.i535 = zext nneg i32 %tid.i532 to i64
  %slot.i536 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i535
  %desc.i537 = load ptr, ptr %slot.i536, align 8
  %594 = icmp eq ptr %desc.i537, null
  br i1 %594, label %skip_dtor.i533, label %read_dtor.i538

read_dtor.i538:                                   ; preds = %lookup_desc.i534
  %dtorp.i539 = getelementptr inbounds nuw i8, ptr %desc.i537, i64 16
  %dtor.i540 = load ptr, ptr %dtorp.i539, align 8
  %595 = icmp eq ptr %dtor.i540, null
  br i1 %595, label %skip_dtor.i533, label %call_dtor.i541

call_dtor.i541:                                   ; preds = %read_dtor.i538
  tail call void %dtor.i540(ptr nonnull %583)
  br label %skip_dtor.i533

skip_dtor.i533:                                   ; preds = %call_dtor.i541, %read_dtor.i538, %lookup_desc.i534, %do_free.i530
  tail call void @bucle_pool_free(ptr %hdr.i527)
  br label %bucle_arc_release.exit542

bucle_arc_release.exit542:                        ; preds = %pascal_string_concat.exit524, %skip_dtor.i533
  %596 = load ptr, ptr @__bucle.src.1.s, align 8
  %597 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %598 = getelementptr inbounds nuw i8, ptr %597, i64 16
  %599 = load ptr, ptr %598, align 8, !tbaa !18
  store i8 49, ptr %599, align 1
  %600 = load ptr, ptr %598, align 8, !tbaa !18
  %601 = getelementptr inbounds nuw i8, ptr %600, i64 1
  store i8 0, ptr %601, align 1, !tbaa !23
  store i64 1, ptr %597, align 8, !tbaa !24
  %602 = icmp eq ptr %596, null
  br i1 %602, label %.thread993, label %604

.thread993:                                       ; preds = %bucle_arc_release.exit542
  %603 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  br label %pascal_string_concat.exit543

604:                                              ; preds = %bucle_arc_release.exit542
  %605 = load i64, ptr %596, align 8, !tbaa !24
  %606 = add i64 %605, 1
  %607 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %606)
  %608 = getelementptr inbounds nuw i8, ptr %596, i64 16
  %609 = load ptr, ptr %608, align 8, !tbaa !18
  br label %pascal_string_concat.exit543

pascal_string_concat.exit543:                     ; preds = %.thread993, %604
  %610 = phi ptr [ %607, %604 ], [ %603, %.thread993 ]
  %611 = phi i64 [ %606, %604 ], [ 1, %.thread993 ]
  %612 = phi i64 [ %605, %604 ], [ 0, %.thread993 ]
  %613 = phi ptr [ %609, %604 ], [ @kPascalEmptyStringData, %.thread993 ]
  %614 = getelementptr inbounds nuw i8, ptr %610, i64 16
  %615 = load ptr, ptr %614, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %615, ptr align 1 %613, i64 %612, i1 false)
  %616 = load ptr, ptr %614, align 8, !tbaa !18
  %617 = load ptr, ptr %598, align 8, !tbaa !18
  %618 = getelementptr inbounds i8, ptr %616, i64 %612
  %619 = load i8, ptr %617, align 1
  store i8 %619, ptr %618, align 1
  %620 = load ptr, ptr %614, align 8, !tbaa !18
  %621 = getelementptr inbounds i8, ptr %620, i64 %611
  store i8 0, ptr %621, align 1, !tbaa !23
  store i64 %611, ptr %610, align 8, !tbaa !24
  %622 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %623 = getelementptr inbounds nuw i8, ptr %622, i64 16
  %624 = load ptr, ptr %623, align 8, !tbaa !18
  store i8 50, ptr %624, align 1
  %625 = load ptr, ptr %623, align 8, !tbaa !18
  %626 = getelementptr inbounds nuw i8, ptr %625, i64 1
  store i8 0, ptr %626, align 1, !tbaa !23
  store i64 1, ptr %622, align 8, !tbaa !24
  %627 = load ptr, ptr @__bucle.src.1.s, align 8
  %628 = icmp eq ptr %627, null
  br i1 %628, label %631, label %629

629:                                              ; preds = %pascal_string_concat.exit543
  %630 = load i64, ptr %627, align 8, !tbaa !24
  br label %631

631:                                              ; preds = %629, %pascal_string_concat.exit543
  %632 = phi i64 [ %630, %629 ], [ 0, %pascal_string_concat.exit543 ]
  %633 = add i64 %632, 1
  %634 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %633)
  %635 = getelementptr inbounds nuw i8, ptr %634, i64 16
  %636 = load ptr, ptr %635, align 8, !tbaa !18
  %637 = load ptr, ptr %623, align 8, !tbaa !18
  %638 = load i8, ptr %637, align 1
  store i8 %638, ptr %636, align 1
  %639 = load ptr, ptr %635, align 8, !tbaa !18
  br i1 %628, label %pascal_string_concat.exit544, label %640

640:                                              ; preds = %631
  %641 = getelementptr inbounds nuw i8, ptr %627, i64 16
  %642 = load ptr, ptr %641, align 8, !tbaa !18
  br label %pascal_string_concat.exit544

pascal_string_concat.exit544:                     ; preds = %631, %640
  %643 = phi ptr [ %642, %640 ], [ @kPascalEmptyStringData, %631 ]
  %644 = getelementptr inbounds nuw i8, ptr %639, i64 1
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %644, ptr align 1 %643, i64 %632, i1 false)
  %645 = load ptr, ptr %635, align 8, !tbaa !18
  %646 = getelementptr inbounds i8, ptr %645, i64 %633
  store i8 0, ptr %646, align 1, !tbaa !23
  store i64 %633, ptr %634, align 8, !tbaa !24
  %647 = load i64, ptr %610, align 8, !tbaa !24
  %648 = add i64 %647, %633
  %649 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %648)
  %650 = getelementptr inbounds nuw i8, ptr %649, i64 16
  %651 = load ptr, ptr %650, align 8, !tbaa !18
  %652 = load ptr, ptr %614, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %651, ptr align 1 %652, i64 %647, i1 false)
  %653 = load ptr, ptr %650, align 8, !tbaa !18
  %654 = load ptr, ptr %635, align 8, !tbaa !18
  %655 = getelementptr inbounds i8, ptr %653, i64 %647
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %655, ptr align 1 %654, i64 %633, i1 false)
  %656 = load ptr, ptr %650, align 8, !tbaa !18
  %657 = getelementptr inbounds i8, ptr %656, i64 %648
  store i8 0, ptr %657, align 1, !tbaa !23
  store i64 %648, ptr %649, align 8, !tbaa !24
  %658 = load ptr, ptr %650, align 8, !tbaa !18
  %659 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.47, ptr noundef %658) #29
  %putchar.i545 = tail call i32 @putchar(i32 10)
  %hdr.i547 = getelementptr i8, ptr %649, i64 -16
  %rc.i548 = load i64, ptr %hdr.i547, align 8
  %rc1.i549 = add i64 %rc.i548, -1
  store i64 %rc1.i549, ptr %hdr.i547, align 8
  %660 = icmp eq i64 %rc1.i549, 0
  br i1 %660, label %do_free.i550, label %bucle_arc_release.exit562

do_free.i550:                                     ; preds = %pascal_string_concat.exit544
  %tidp.i551 = getelementptr i8, ptr %649, i64 -8
  %tid.i552 = load i32, ptr %tidp.i551, align 4
  %661 = add i32 %tid.i552, -1
  %662 = icmp ult i32 %661, 63
  br i1 %662, label %lookup_desc.i554, label %skip_dtor.i553

lookup_desc.i554:                                 ; preds = %do_free.i550
  %idx.i555 = zext nneg i32 %tid.i552 to i64
  %slot.i556 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i555
  %desc.i557 = load ptr, ptr %slot.i556, align 8
  %663 = icmp eq ptr %desc.i557, null
  br i1 %663, label %skip_dtor.i553, label %read_dtor.i558

read_dtor.i558:                                   ; preds = %lookup_desc.i554
  %dtorp.i559 = getelementptr inbounds nuw i8, ptr %desc.i557, i64 16
  %dtor.i560 = load ptr, ptr %dtorp.i559, align 8
  %664 = icmp eq ptr %dtor.i560, null
  br i1 %664, label %skip_dtor.i553, label %call_dtor.i561

call_dtor.i561:                                   ; preds = %read_dtor.i558
  tail call void %dtor.i560(ptr nonnull %649)
  br label %skip_dtor.i553

skip_dtor.i553:                                   ; preds = %call_dtor.i561, %read_dtor.i558, %lookup_desc.i554, %do_free.i550
  tail call void @bucle_pool_free(ptr %hdr.i547)
  br label %bucle_arc_release.exit562

bucle_arc_release.exit562:                        ; preds = %pascal_string_concat.exit544, %skip_dtor.i553
  %hdr.i564 = getelementptr i8, ptr %634, i64 -16
  %rc.i565 = load i64, ptr %hdr.i564, align 4
  %rc1.i566 = add i64 %rc.i565, -1
  store i64 %rc1.i566, ptr %hdr.i564, align 4
  %665 = icmp eq i64 %rc1.i566, 0
  br i1 %665, label %do_free.i567, label %bucle_arc_release.exit579

do_free.i567:                                     ; preds = %bucle_arc_release.exit562
  %tidp.i568 = getelementptr i8, ptr %634, i64 -8
  %tid.i569 = load i32, ptr %tidp.i568, align 4
  %666 = add i32 %tid.i569, -1
  %667 = icmp ult i32 %666, 63
  br i1 %667, label %lookup_desc.i571, label %skip_dtor.i570

lookup_desc.i571:                                 ; preds = %do_free.i567
  %idx.i572 = zext nneg i32 %tid.i569 to i64
  %slot.i573 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i572
  %desc.i574 = load ptr, ptr %slot.i573, align 8
  %668 = icmp eq ptr %desc.i574, null
  br i1 %668, label %skip_dtor.i570, label %read_dtor.i575

read_dtor.i575:                                   ; preds = %lookup_desc.i571
  %dtorp.i576 = getelementptr inbounds nuw i8, ptr %desc.i574, i64 16
  %dtor.i577 = load ptr, ptr %dtorp.i576, align 8
  %669 = icmp eq ptr %dtor.i577, null
  br i1 %669, label %skip_dtor.i570, label %call_dtor.i578

call_dtor.i578:                                   ; preds = %read_dtor.i575
  tail call void %dtor.i577(ptr nonnull %634)
  br label %skip_dtor.i570

skip_dtor.i570:                                   ; preds = %call_dtor.i578, %read_dtor.i575, %lookup_desc.i571, %do_free.i567
  tail call void @bucle_pool_free(ptr %hdr.i564)
  br label %bucle_arc_release.exit579

bucle_arc_release.exit579:                        ; preds = %bucle_arc_release.exit562, %skip_dtor.i570
  %hdr.i581 = getelementptr i8, ptr %622, i64 -16
  %rc.i582 = load i64, ptr %hdr.i581, align 4
  %rc1.i583 = add i64 %rc.i582, -1
  store i64 %rc1.i583, ptr %hdr.i581, align 4
  %670 = icmp eq i64 %rc1.i583, 0
  br i1 %670, label %do_free.i584, label %bucle_arc_release.exit596

do_free.i584:                                     ; preds = %bucle_arc_release.exit579
  %tidp.i585 = getelementptr i8, ptr %622, i64 -8
  %tid.i586 = load i32, ptr %tidp.i585, align 4
  %671 = add i32 %tid.i586, -1
  %672 = icmp ult i32 %671, 63
  br i1 %672, label %lookup_desc.i588, label %skip_dtor.i587

lookup_desc.i588:                                 ; preds = %do_free.i584
  %idx.i589 = zext nneg i32 %tid.i586 to i64
  %slot.i590 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i589
  %desc.i591 = load ptr, ptr %slot.i590, align 8
  %673 = icmp eq ptr %desc.i591, null
  br i1 %673, label %skip_dtor.i587, label %read_dtor.i592

read_dtor.i592:                                   ; preds = %lookup_desc.i588
  %dtorp.i593 = getelementptr inbounds nuw i8, ptr %desc.i591, i64 16
  %dtor.i594 = load ptr, ptr %dtorp.i593, align 8
  %674 = icmp eq ptr %dtor.i594, null
  br i1 %674, label %skip_dtor.i587, label %call_dtor.i595

call_dtor.i595:                                   ; preds = %read_dtor.i592
  tail call void %dtor.i594(ptr nonnull %622)
  br label %skip_dtor.i587

skip_dtor.i587:                                   ; preds = %call_dtor.i595, %read_dtor.i592, %lookup_desc.i588, %do_free.i584
  tail call void @bucle_pool_free(ptr %hdr.i581)
  br label %bucle_arc_release.exit596

bucle_arc_release.exit596:                        ; preds = %bucle_arc_release.exit579, %skip_dtor.i587
  %hdr.i598 = getelementptr i8, ptr %610, i64 -16
  %rc.i599 = load i64, ptr %hdr.i598, align 4
  %rc1.i600 = add i64 %rc.i599, -1
  store i64 %rc1.i600, ptr %hdr.i598, align 4
  %675 = icmp eq i64 %rc1.i600, 0
  br i1 %675, label %do_free.i601, label %bucle_arc_release.exit613

do_free.i601:                                     ; preds = %bucle_arc_release.exit596
  %tidp.i602 = getelementptr i8, ptr %610, i64 -8
  %tid.i603 = load i32, ptr %tidp.i602, align 4
  %676 = add i32 %tid.i603, -1
  %677 = icmp ult i32 %676, 63
  br i1 %677, label %lookup_desc.i605, label %skip_dtor.i604

lookup_desc.i605:                                 ; preds = %do_free.i601
  %idx.i606 = zext nneg i32 %tid.i603 to i64
  %slot.i607 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i606
  %desc.i608 = load ptr, ptr %slot.i607, align 8
  %678 = icmp eq ptr %desc.i608, null
  br i1 %678, label %skip_dtor.i604, label %read_dtor.i609

read_dtor.i609:                                   ; preds = %lookup_desc.i605
  %dtorp.i610 = getelementptr inbounds nuw i8, ptr %desc.i608, i64 16
  %dtor.i611 = load ptr, ptr %dtorp.i610, align 8
  %679 = icmp eq ptr %dtor.i611, null
  br i1 %679, label %skip_dtor.i604, label %call_dtor.i612

call_dtor.i612:                                   ; preds = %read_dtor.i609
  tail call void %dtor.i611(ptr nonnull %610)
  br label %skip_dtor.i604

skip_dtor.i604:                                   ; preds = %call_dtor.i612, %read_dtor.i609, %lookup_desc.i605, %do_free.i601
  tail call void @bucle_pool_free(ptr %hdr.i598)
  br label %bucle_arc_release.exit613

bucle_arc_release.exit613:                        ; preds = %bucle_arc_release.exit596, %skip_dtor.i604
  %hdr.i615 = getelementptr i8, ptr %597, i64 -16
  %rc.i616 = load i64, ptr %hdr.i615, align 4
  %rc1.i617 = add i64 %rc.i616, -1
  store i64 %rc1.i617, ptr %hdr.i615, align 4
  %680 = icmp eq i64 %rc1.i617, 0
  br i1 %680, label %do_free.i618, label %bucle_arc_release.exit630

do_free.i618:                                     ; preds = %bucle_arc_release.exit613
  %tidp.i619 = getelementptr i8, ptr %597, i64 -8
  %tid.i620 = load i32, ptr %tidp.i619, align 4
  %681 = add i32 %tid.i620, -1
  %682 = icmp ult i32 %681, 63
  br i1 %682, label %lookup_desc.i622, label %skip_dtor.i621

lookup_desc.i622:                                 ; preds = %do_free.i618
  %idx.i623 = zext nneg i32 %tid.i620 to i64
  %slot.i624 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i623
  %desc.i625 = load ptr, ptr %slot.i624, align 8
  %683 = icmp eq ptr %desc.i625, null
  br i1 %683, label %skip_dtor.i621, label %read_dtor.i626

read_dtor.i626:                                   ; preds = %lookup_desc.i622
  %dtorp.i627 = getelementptr inbounds nuw i8, ptr %desc.i625, i64 16
  %dtor.i628 = load ptr, ptr %dtorp.i627, align 8
  %684 = icmp eq ptr %dtor.i628, null
  br i1 %684, label %skip_dtor.i621, label %call_dtor.i629

call_dtor.i629:                                   ; preds = %read_dtor.i626
  tail call void %dtor.i628(ptr nonnull %597)
  br label %skip_dtor.i621

skip_dtor.i621:                                   ; preds = %call_dtor.i629, %read_dtor.i626, %lookup_desc.i622, %do_free.i618
  tail call void @bucle_pool_free(ptr %hdr.i615)
  br label %bucle_arc_release.exit630

bucle_arc_release.exit630:                        ; preds = %bucle_arc_release.exit613, %skip_dtor.i621
  %685 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %686 = getelementptr inbounds nuw i8, ptr %685, i64 16
  %687 = load ptr, ptr %686, align 8, !tbaa !18
  store i8 62, ptr %687, align 1
  %688 = load ptr, ptr %686, align 8, !tbaa !18
  %689 = getelementptr inbounds nuw i8, ptr %688, i64 1
  store i8 0, ptr %689, align 1, !tbaa !23
  store i64 1, ptr %685, align 8, !tbaa !24
  %hdr.i.i = getelementptr i8, ptr %685, i64 -16
  %rc.i.i = load i64, ptr %hdr.i.i, align 8
  %690 = icmp eq i64 %rc.i.i, 0
  br i1 %690, label %do_free.i.i, label %__bucle.src.4.tail.exit

do_free.i.i:                                      ; preds = %bucle_arc_release.exit630
  %tidp.i.i = getelementptr i8, ptr %685, i64 -8
  %tid.i.i = load i32, ptr %tidp.i.i, align 4
  %691 = add i32 %tid.i.i, -1
  %692 = icmp ult i32 %691, 63
  br i1 %692, label %lookup_desc.i.i, label %skip_dtor.i.i

lookup_desc.i.i:                                  ; preds = %do_free.i.i
  %idx.i.i631 = zext nneg i32 %tid.i.i to i64
  %slot.i.i632 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i631
  %desc.i.i = load ptr, ptr %slot.i.i632, align 8
  %693 = icmp eq ptr %desc.i.i, null
  br i1 %693, label %skip_dtor.i.i, label %read_dtor.i.i

read_dtor.i.i:                                    ; preds = %lookup_desc.i.i
  %dtorp.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i, i64 16
  %dtor.i.i = load ptr, ptr %dtorp.i.i, align 8
  %694 = icmp eq ptr %dtor.i.i, null
  br i1 %694, label %skip_dtor.i.i, label %call_dtor.i.i

call_dtor.i.i:                                    ; preds = %read_dtor.i.i
  tail call void %dtor.i.i(ptr nonnull %685)
  br label %skip_dtor.i.i

skip_dtor.i.i:                                    ; preds = %call_dtor.i.i, %read_dtor.i.i, %lookup_desc.i.i, %do_free.i.i
  tail call void @bucle_pool_free(ptr %hdr.i.i)
  %.pre = load i64, ptr %685, align 8, !tbaa !24
  br label %__bucle.src.4.tail.exit

__bucle.src.4.tail.exit:                          ; preds = %bucle_arc_release.exit630, %skip_dtor.i.i
  %695 = phi i64 [ 1, %bucle_arc_release.exit630 ], [ %.pre, %skip_dtor.i.i ]
  %696 = load ptr, ptr @__bucle.src.1.s, align 8
  %697 = icmp eq ptr %696, null
  br i1 %697, label %700, label %698

698:                                              ; preds = %__bucle.src.4.tail.exit
  %699 = load i64, ptr %696, align 8, !tbaa !24
  br label %700

700:                                              ; preds = %698, %__bucle.src.4.tail.exit
  %701 = phi i64 [ %699, %698 ], [ 0, %__bucle.src.4.tail.exit ]
  %702 = add i64 %701, %695
  %703 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %702)
  %704 = getelementptr inbounds nuw i8, ptr %703, i64 16
  %705 = load ptr, ptr %704, align 8, !tbaa !18
  %706 = load ptr, ptr %686, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %705, ptr align 1 %706, i64 %695, i1 false)
  %707 = load ptr, ptr %704, align 8, !tbaa !18
  br i1 %697, label %pascal_string_concat.exit633, label %708

708:                                              ; preds = %700
  %709 = getelementptr inbounds nuw i8, ptr %696, i64 16
  %710 = load ptr, ptr %709, align 8, !tbaa !18
  br label %pascal_string_concat.exit633

pascal_string_concat.exit633:                     ; preds = %700, %708
  %711 = phi ptr [ %710, %708 ], [ @kPascalEmptyStringData, %700 ]
  %712 = getelementptr inbounds i8, ptr %707, i64 %695
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %712, ptr align 1 %711, i64 %701, i1 false)
  %713 = load ptr, ptr %704, align 8, !tbaa !18
  %714 = getelementptr inbounds i8, ptr %713, i64 %702
  store i8 0, ptr %714, align 1, !tbaa !23
  store i64 %702, ptr %703, align 8, !tbaa !24
  %715 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %716 = getelementptr inbounds nuw i8, ptr %715, i64 16
  %717 = load ptr, ptr %716, align 8, !tbaa !18
  store i8 62, ptr %717, align 1
  %718 = load ptr, ptr %716, align 8, !tbaa !18
  %719 = getelementptr inbounds nuw i8, ptr %718, i64 1
  store i8 0, ptr %719, align 1, !tbaa !23
  store i64 1, ptr %715, align 8, !tbaa !24
  %hdr.i.i634 = getelementptr i8, ptr %715, i64 -16
  %rc.i.i635 = load i64, ptr %hdr.i.i634, align 8
  %720 = icmp eq i64 %rc.i.i635, 0
  br i1 %720, label %do_free.i.i636, label %__bucle.src.4.tail.exit648

do_free.i.i636:                                   ; preds = %pascal_string_concat.exit633
  %tidp.i.i637 = getelementptr i8, ptr %715, i64 -8
  %tid.i.i638 = load i32, ptr %tidp.i.i637, align 4
  %721 = add i32 %tid.i.i638, -1
  %722 = icmp ult i32 %721, 63
  br i1 %722, label %lookup_desc.i.i640, label %skip_dtor.i.i639

lookup_desc.i.i640:                               ; preds = %do_free.i.i636
  %idx.i.i641 = zext nneg i32 %tid.i.i638 to i64
  %slot.i.i642 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i641
  %desc.i.i643 = load ptr, ptr %slot.i.i642, align 8
  %723 = icmp eq ptr %desc.i.i643, null
  br i1 %723, label %skip_dtor.i.i639, label %read_dtor.i.i644

read_dtor.i.i644:                                 ; preds = %lookup_desc.i.i640
  %dtorp.i.i645 = getelementptr inbounds nuw i8, ptr %desc.i.i643, i64 16
  %dtor.i.i646 = load ptr, ptr %dtorp.i.i645, align 8
  %724 = icmp eq ptr %dtor.i.i646, null
  br i1 %724, label %skip_dtor.i.i639, label %call_dtor.i.i647

call_dtor.i.i647:                                 ; preds = %read_dtor.i.i644
  tail call void %dtor.i.i646(ptr nonnull %715)
  br label %skip_dtor.i.i639

skip_dtor.i.i639:                                 ; preds = %call_dtor.i.i647, %read_dtor.i.i644, %lookup_desc.i.i640, %do_free.i.i636
  tail call void @bucle_pool_free(ptr %hdr.i.i634)
  %.pre1001 = load i64, ptr %715, align 8, !tbaa !24
  br label %__bucle.src.4.tail.exit648

__bucle.src.4.tail.exit648:                       ; preds = %pascal_string_concat.exit633, %skip_dtor.i.i639
  %725 = phi i64 [ 1, %pascal_string_concat.exit633 ], [ %.pre1001, %skip_dtor.i.i639 ]
  %726 = load i64, ptr %703, align 8, !tbaa !24
  %727 = add i64 %725, %726
  %728 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %727)
  %729 = getelementptr inbounds nuw i8, ptr %728, i64 16
  %730 = load ptr, ptr %729, align 8, !tbaa !18
  %731 = load ptr, ptr %704, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %730, ptr align 1 %731, i64 %726, i1 false)
  %732 = load ptr, ptr %729, align 8, !tbaa !18
  %733 = load ptr, ptr %716, align 8, !tbaa !18
  %734 = getelementptr inbounds i8, ptr %732, i64 %726
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %734, ptr align 1 %733, i64 %725, i1 false)
  %735 = load ptr, ptr %729, align 8, !tbaa !18
  %736 = getelementptr inbounds i8, ptr %735, i64 %727
  store i8 0, ptr %736, align 1, !tbaa !23
  store i64 %727, ptr %728, align 8, !tbaa !24
  %737 = load ptr, ptr %729, align 8, !tbaa !18
  %738 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.47, ptr noundef %737) #29
  %putchar.i649 = tail call i32 @putchar(i32 10)
  %hdr.i651 = getelementptr i8, ptr %728, i64 -16
  %rc.i652 = load i64, ptr %hdr.i651, align 8
  %rc1.i653 = add i64 %rc.i652, -1
  store i64 %rc1.i653, ptr %hdr.i651, align 8
  %739 = icmp eq i64 %rc1.i653, 0
  br i1 %739, label %do_free.i654, label %bucle_arc_release.exit666

do_free.i654:                                     ; preds = %__bucle.src.4.tail.exit648
  %tidp.i655 = getelementptr i8, ptr %728, i64 -8
  %tid.i656 = load i32, ptr %tidp.i655, align 4
  %740 = add i32 %tid.i656, -1
  %741 = icmp ult i32 %740, 63
  br i1 %741, label %lookup_desc.i658, label %skip_dtor.i657

lookup_desc.i658:                                 ; preds = %do_free.i654
  %idx.i659 = zext nneg i32 %tid.i656 to i64
  %slot.i660 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i659
  %desc.i661 = load ptr, ptr %slot.i660, align 8
  %742 = icmp eq ptr %desc.i661, null
  br i1 %742, label %skip_dtor.i657, label %read_dtor.i662

read_dtor.i662:                                   ; preds = %lookup_desc.i658
  %dtorp.i663 = getelementptr inbounds nuw i8, ptr %desc.i661, i64 16
  %dtor.i664 = load ptr, ptr %dtorp.i663, align 8
  %743 = icmp eq ptr %dtor.i664, null
  br i1 %743, label %skip_dtor.i657, label %call_dtor.i665

call_dtor.i665:                                   ; preds = %read_dtor.i662
  tail call void %dtor.i664(ptr nonnull %728)
  br label %skip_dtor.i657

skip_dtor.i657:                                   ; preds = %call_dtor.i665, %read_dtor.i662, %lookup_desc.i658, %do_free.i654
  tail call void @bucle_pool_free(ptr %hdr.i651)
  br label %bucle_arc_release.exit666

bucle_arc_release.exit666:                        ; preds = %__bucle.src.4.tail.exit648, %skip_dtor.i657
  %rc.i669 = load i64, ptr %hdr.i.i634, align 4
  %rc1.i670 = add i64 %rc.i669, -1
  store i64 %rc1.i670, ptr %hdr.i.i634, align 4
  %744 = icmp eq i64 %rc1.i670, 0
  br i1 %744, label %do_free.i671, label %bucle_arc_release.exit683

do_free.i671:                                     ; preds = %bucle_arc_release.exit666
  %tidp.i672 = getelementptr i8, ptr %715, i64 -8
  %tid.i673 = load i32, ptr %tidp.i672, align 4
  %745 = add i32 %tid.i673, -1
  %746 = icmp ult i32 %745, 63
  br i1 %746, label %lookup_desc.i675, label %skip_dtor.i674

lookup_desc.i675:                                 ; preds = %do_free.i671
  %idx.i676 = zext nneg i32 %tid.i673 to i64
  %slot.i677 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i676
  %desc.i678 = load ptr, ptr %slot.i677, align 8
  %747 = icmp eq ptr %desc.i678, null
  br i1 %747, label %skip_dtor.i674, label %read_dtor.i679

read_dtor.i679:                                   ; preds = %lookup_desc.i675
  %dtorp.i680 = getelementptr inbounds nuw i8, ptr %desc.i678, i64 16
  %dtor.i681 = load ptr, ptr %dtorp.i680, align 8
  %748 = icmp eq ptr %dtor.i681, null
  br i1 %748, label %skip_dtor.i674, label %call_dtor.i682

call_dtor.i682:                                   ; preds = %read_dtor.i679
  tail call void %dtor.i681(ptr nonnull %715)
  br label %skip_dtor.i674

skip_dtor.i674:                                   ; preds = %call_dtor.i682, %read_dtor.i679, %lookup_desc.i675, %do_free.i671
  tail call void @bucle_pool_free(ptr %hdr.i.i634)
  br label %bucle_arc_release.exit683

bucle_arc_release.exit683:                        ; preds = %bucle_arc_release.exit666, %skip_dtor.i674
  %hdr.i685 = getelementptr i8, ptr %703, i64 -16
  %rc.i686 = load i64, ptr %hdr.i685, align 4
  %rc1.i687 = add i64 %rc.i686, -1
  store i64 %rc1.i687, ptr %hdr.i685, align 4
  %749 = icmp eq i64 %rc1.i687, 0
  br i1 %749, label %do_free.i688, label %bucle_arc_release.exit700

do_free.i688:                                     ; preds = %bucle_arc_release.exit683
  %tidp.i689 = getelementptr i8, ptr %703, i64 -8
  %tid.i690 = load i32, ptr %tidp.i689, align 4
  %750 = add i32 %tid.i690, -1
  %751 = icmp ult i32 %750, 63
  br i1 %751, label %lookup_desc.i692, label %skip_dtor.i691

lookup_desc.i692:                                 ; preds = %do_free.i688
  %idx.i693 = zext nneg i32 %tid.i690 to i64
  %slot.i694 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i693
  %desc.i695 = load ptr, ptr %slot.i694, align 8
  %752 = icmp eq ptr %desc.i695, null
  br i1 %752, label %skip_dtor.i691, label %read_dtor.i696

read_dtor.i696:                                   ; preds = %lookup_desc.i692
  %dtorp.i697 = getelementptr inbounds nuw i8, ptr %desc.i695, i64 16
  %dtor.i698 = load ptr, ptr %dtorp.i697, align 8
  %753 = icmp eq ptr %dtor.i698, null
  br i1 %753, label %skip_dtor.i691, label %call_dtor.i699

call_dtor.i699:                                   ; preds = %read_dtor.i696
  tail call void %dtor.i698(ptr nonnull %703)
  br label %skip_dtor.i691

skip_dtor.i691:                                   ; preds = %call_dtor.i699, %read_dtor.i696, %lookup_desc.i692, %do_free.i688
  tail call void @bucle_pool_free(ptr %hdr.i685)
  br label %bucle_arc_release.exit700

bucle_arc_release.exit700:                        ; preds = %bucle_arc_release.exit683, %skip_dtor.i691
  %rc.i703 = load i64, ptr %hdr.i.i, align 4
  %rc1.i704 = add i64 %rc.i703, -1
  store i64 %rc1.i704, ptr %hdr.i.i, align 4
  %754 = icmp eq i64 %rc1.i704, 0
  br i1 %754, label %do_free.i705, label %bucle_arc_release.exit717

do_free.i705:                                     ; preds = %bucle_arc_release.exit700
  %tidp.i706 = getelementptr i8, ptr %685, i64 -8
  %tid.i707 = load i32, ptr %tidp.i706, align 4
  %755 = add i32 %tid.i707, -1
  %756 = icmp ult i32 %755, 63
  br i1 %756, label %lookup_desc.i709, label %skip_dtor.i708

lookup_desc.i709:                                 ; preds = %do_free.i705
  %idx.i710 = zext nneg i32 %tid.i707 to i64
  %slot.i711 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i710
  %desc.i712 = load ptr, ptr %slot.i711, align 8
  %757 = icmp eq ptr %desc.i712, null
  br i1 %757, label %skip_dtor.i708, label %read_dtor.i713

read_dtor.i713:                                   ; preds = %lookup_desc.i709
  %dtorp.i714 = getelementptr inbounds nuw i8, ptr %desc.i712, i64 16
  %dtor.i715 = load ptr, ptr %dtorp.i714, align 8
  %758 = icmp eq ptr %dtor.i715, null
  br i1 %758, label %skip_dtor.i708, label %call_dtor.i716

call_dtor.i716:                                   ; preds = %read_dtor.i713
  tail call void %dtor.i715(ptr nonnull %685)
  br label %skip_dtor.i708

skip_dtor.i708:                                   ; preds = %call_dtor.i716, %read_dtor.i713, %lookup_desc.i709, %do_free.i705
  tail call void @bucle_pool_free(ptr %hdr.i.i)
  br label %bucle_arc_release.exit717

bucle_arc_release.exit717:                        ; preds = %bucle_arc_release.exit700, %skip_dtor.i708
  %759 = load ptr, ptr @__bucle.src.1.s, align 8
  %760 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %761 = getelementptr inbounds nuw i8, ptr %760, i64 16
  %762 = load ptr, ptr %761, align 8, !tbaa !18
  store i8 101, ptr %762, align 1
  %763 = load ptr, ptr %761, align 8, !tbaa !18
  %764 = getelementptr inbounds nuw i8, ptr %763, i64 1
  store i8 0, ptr %764, align 1, !tbaa !23
  store i64 1, ptr %760, align 8, !tbaa !24
  %765 = icmp eq ptr %759, null
  br i1 %765, label %.thread994, label %767

.thread994:                                       ; preds = %bucle_arc_release.exit717
  %766 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  br label %pascal_string_concat.exit718

767:                                              ; preds = %bucle_arc_release.exit717
  %768 = load i64, ptr %759, align 8, !tbaa !24
  %769 = add i64 %768, 1
  %770 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %769)
  %771 = getelementptr inbounds nuw i8, ptr %759, i64 16
  %772 = load ptr, ptr %771, align 8, !tbaa !18
  br label %pascal_string_concat.exit718

pascal_string_concat.exit718:                     ; preds = %.thread994, %767
  %773 = phi ptr [ %770, %767 ], [ %766, %.thread994 ]
  %774 = phi i64 [ %769, %767 ], [ 1, %.thread994 ]
  %775 = phi i64 [ %768, %767 ], [ 0, %.thread994 ]
  %776 = phi ptr [ %772, %767 ], [ @kPascalEmptyStringData, %.thread994 ]
  %777 = getelementptr inbounds nuw i8, ptr %773, i64 16
  %778 = load ptr, ptr %777, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %778, ptr align 1 %776, i64 %775, i1 false)
  %779 = load ptr, ptr %777, align 8, !tbaa !18
  %780 = load ptr, ptr %761, align 8, !tbaa !18
  %781 = getelementptr inbounds i8, ptr %779, i64 %775
  %782 = load i8, ptr %780, align 1
  store i8 %782, ptr %781, align 1
  %783 = load ptr, ptr %777, align 8, !tbaa !18
  %784 = getelementptr inbounds i8, ptr %783, i64 %774
  store i8 0, ptr %784, align 1, !tbaa !23
  store i64 %774, ptr %773, align 8, !tbaa !24
  %785 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 5)
  %786 = getelementptr inbounds nuw i8, ptr %785, i64 16
  %787 = load ptr, ptr %786, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(5) %787, ptr noundef nonnull align 1 dereferenceable(5) @.str.lit.231, i64 5, i1 false)
  %788 = load ptr, ptr %786, align 8, !tbaa !18
  %789 = getelementptr inbounds nuw i8, ptr %788, i64 5
  store i8 0, ptr %789, align 1, !tbaa !23
  store i64 5, ptr %785, align 8, !tbaa !24
  %790 = load i64, ptr %773, align 8, !tbaa !24
  %791 = icmp eq i64 %790, 5
  br i1 %791, label %792, label %pascal_string_eq.exit

792:                                              ; preds = %pascal_string_concat.exit718
  %793 = load ptr, ptr %777, align 8, !tbaa !18
  %794 = load ptr, ptr %786, align 8, !tbaa !18
  %795 = tail call i32 @memcmp(ptr noundef nonnull dereferenceable(5) %793, ptr noundef nonnull dereferenceable(5) %794, i64 noundef 5)
  %796 = icmp ne i32 %795, 0
  br label %pascal_string_eq.exit

pascal_string_eq.exit:                            ; preds = %pascal_string_concat.exit718, %792
  %.not = phi i1 [ %796, %792 ], [ true, %pascal_string_concat.exit718 ]
  %hdr.i720 = getelementptr i8, ptr %785, i64 -16
  %rc.i721 = load i64, ptr %hdr.i720, align 4
  %rc1.i722 = add i64 %rc.i721, -1
  store i64 %rc1.i722, ptr %hdr.i720, align 4
  %797 = icmp eq i64 %rc1.i722, 0
  br i1 %797, label %do_free.i723, label %bucle_arc_release.exit735

do_free.i723:                                     ; preds = %pascal_string_eq.exit
  %tidp.i724 = getelementptr i8, ptr %785, i64 -8
  %tid.i725 = load i32, ptr %tidp.i724, align 4
  %798 = add i32 %tid.i725, -1
  %799 = icmp ult i32 %798, 63
  br i1 %799, label %lookup_desc.i727, label %skip_dtor.i726

lookup_desc.i727:                                 ; preds = %do_free.i723
  %idx.i728 = zext nneg i32 %tid.i725 to i64
  %slot.i729 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i728
  %desc.i730 = load ptr, ptr %slot.i729, align 8
  %800 = icmp eq ptr %desc.i730, null
  br i1 %800, label %skip_dtor.i726, label %read_dtor.i731

read_dtor.i731:                                   ; preds = %lookup_desc.i727
  %dtorp.i732 = getelementptr inbounds nuw i8, ptr %desc.i730, i64 16
  %dtor.i733 = load ptr, ptr %dtorp.i732, align 8
  %801 = icmp eq ptr %dtor.i733, null
  br i1 %801, label %skip_dtor.i726, label %call_dtor.i734

call_dtor.i734:                                   ; preds = %read_dtor.i731
  tail call void %dtor.i733(ptr nonnull %785)
  br label %skip_dtor.i726

skip_dtor.i726:                                   ; preds = %call_dtor.i734, %read_dtor.i731, %lookup_desc.i727, %do_free.i723
  tail call void @bucle_pool_free(ptr %hdr.i720)
  br label %bucle_arc_release.exit735

bucle_arc_release.exit735:                        ; preds = %pascal_string_eq.exit, %skip_dtor.i726
  %hdr.i737 = getelementptr i8, ptr %773, i64 -16
  %rc.i738 = load i64, ptr %hdr.i737, align 4
  %rc1.i739 = add i64 %rc.i738, -1
  store i64 %rc1.i739, ptr %hdr.i737, align 4
  %802 = icmp eq i64 %rc1.i739, 0
  br i1 %802, label %do_free.i740, label %bucle_arc_release.exit752

do_free.i740:                                     ; preds = %bucle_arc_release.exit735
  %tidp.i741 = getelementptr i8, ptr %773, i64 -8
  %tid.i742 = load i32, ptr %tidp.i741, align 4
  %803 = add i32 %tid.i742, -1
  %804 = icmp ult i32 %803, 63
  br i1 %804, label %lookup_desc.i744, label %skip_dtor.i743

lookup_desc.i744:                                 ; preds = %do_free.i740
  %idx.i745 = zext nneg i32 %tid.i742 to i64
  %slot.i746 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i745
  %desc.i747 = load ptr, ptr %slot.i746, align 8
  %805 = icmp eq ptr %desc.i747, null
  br i1 %805, label %skip_dtor.i743, label %read_dtor.i748

read_dtor.i748:                                   ; preds = %lookup_desc.i744
  %dtorp.i749 = getelementptr inbounds nuw i8, ptr %desc.i747, i64 16
  %dtor.i750 = load ptr, ptr %dtorp.i749, align 8
  %806 = icmp eq ptr %dtor.i750, null
  br i1 %806, label %skip_dtor.i743, label %call_dtor.i751

call_dtor.i751:                                   ; preds = %read_dtor.i748
  tail call void %dtor.i750(ptr nonnull %773)
  br label %skip_dtor.i743

skip_dtor.i743:                                   ; preds = %call_dtor.i751, %read_dtor.i748, %lookup_desc.i744, %do_free.i740
  tail call void @bucle_pool_free(ptr %hdr.i737)
  br label %bucle_arc_release.exit752

bucle_arc_release.exit752:                        ; preds = %bucle_arc_release.exit735, %skip_dtor.i743
  %hdr.i754 = getelementptr i8, ptr %760, i64 -16
  %rc.i755 = load i64, ptr %hdr.i754, align 4
  %rc1.i756 = add i64 %rc.i755, -1
  store i64 %rc1.i756, ptr %hdr.i754, align 4
  %807 = icmp eq i64 %rc1.i756, 0
  br i1 %807, label %do_free.i757, label %bucle_arc_release.exit769

do_free.i757:                                     ; preds = %bucle_arc_release.exit752
  %tidp.i758 = getelementptr i8, ptr %760, i64 -8
  %tid.i759 = load i32, ptr %tidp.i758, align 4
  %808 = add i32 %tid.i759, -1
  %809 = icmp ult i32 %808, 63
  br i1 %809, label %lookup_desc.i761, label %skip_dtor.i760

lookup_desc.i761:                                 ; preds = %do_free.i757
  %idx.i762 = zext nneg i32 %tid.i759 to i64
  %slot.i763 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i762
  %desc.i764 = load ptr, ptr %slot.i763, align 8
  %810 = icmp eq ptr %desc.i764, null
  br i1 %810, label %skip_dtor.i760, label %read_dtor.i765

read_dtor.i765:                                   ; preds = %lookup_desc.i761
  %dtorp.i766 = getelementptr inbounds nuw i8, ptr %desc.i764, i64 16
  %dtor.i767 = load ptr, ptr %dtorp.i766, align 8
  %811 = icmp eq ptr %dtor.i767, null
  br i1 %811, label %skip_dtor.i760, label %call_dtor.i768

call_dtor.i768:                                   ; preds = %read_dtor.i765
  tail call void %dtor.i767(ptr nonnull %760)
  br label %skip_dtor.i760

skip_dtor.i760:                                   ; preds = %call_dtor.i768, %read_dtor.i765, %lookup_desc.i761, %do_free.i757
  tail call void @bucle_pool_free(ptr %hdr.i754)
  br label %bucle_arc_release.exit769

bucle_arc_release.exit769:                        ; preds = %bucle_arc_release.exit752, %skip_dtor.i760
  br i1 %.not, label %if.merge1, label %if.then0

if.then0:                                         ; preds = %bucle_arc_release.exit769
  %812 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 5)
  %813 = getelementptr inbounds nuw i8, ptr %812, i64 16
  %814 = load ptr, ptr %813, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(5) %814, ptr noundef nonnull align 1 dereferenceable(5) @.str.lit.237, i64 5, i1 false)
  %815 = load ptr, ptr %813, align 8, !tbaa !18
  %816 = getelementptr inbounds nuw i8, ptr %815, i64 5
  store i8 0, ptr %816, align 1, !tbaa !23
  store i64 5, ptr %812, align 8, !tbaa !24
  %817 = load ptr, ptr %813, align 8, !tbaa !18
  %818 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.47, ptr noundef %817) #29
  %putchar.i770 = tail call i32 @putchar(i32 10)
  %hdr.i772 = getelementptr i8, ptr %812, i64 -16
  %rc.i773 = load i64, ptr %hdr.i772, align 8
  %rc1.i774 = add i64 %rc.i773, -1
  store i64 %rc1.i774, ptr %hdr.i772, align 8
  %819 = icmp eq i64 %rc1.i774, 0
  br i1 %819, label %do_free.i775, label %if.merge1

do_free.i775:                                     ; preds = %if.then0
  %tidp.i776 = getelementptr i8, ptr %812, i64 -8
  %tid.i777 = load i32, ptr %tidp.i776, align 4
  %820 = add i32 %tid.i777, -1
  %821 = icmp ult i32 %820, 63
  br i1 %821, label %lookup_desc.i779, label %skip_dtor.i778

lookup_desc.i779:                                 ; preds = %do_free.i775
  %idx.i780 = zext nneg i32 %tid.i777 to i64
  %slot.i781 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i780
  %desc.i782 = load ptr, ptr %slot.i781, align 8
  %822 = icmp eq ptr %desc.i782, null
  br i1 %822, label %skip_dtor.i778, label %read_dtor.i783

read_dtor.i783:                                   ; preds = %lookup_desc.i779
  %dtorp.i784 = getelementptr inbounds nuw i8, ptr %desc.i782, i64 16
  %dtor.i785 = load ptr, ptr %dtorp.i784, align 8
  %823 = icmp eq ptr %dtor.i785, null
  br i1 %823, label %skip_dtor.i778, label %call_dtor.i786

call_dtor.i786:                                   ; preds = %read_dtor.i783
  tail call void %dtor.i785(ptr nonnull %812)
  br label %skip_dtor.i778

skip_dtor.i778:                                   ; preds = %call_dtor.i786, %read_dtor.i783, %lookup_desc.i779, %do_free.i775
  tail call void @bucle_pool_free(ptr %hdr.i772)
  br label %if.merge1

if.merge1:                                        ; preds = %skip_dtor.i778, %if.then0, %bucle_arc_release.exit769
  %824 = load i64, ptr @__bucle.src.1.c, align 8
  %825 = load i64, ptr @__bucle.src.1.d, align 8
  %826 = tail call dereferenceable_or_null(3) ptr @bucle_pool_malloc(i64 noundef 3) #30
  %827 = icmp eq ptr %826, null
  br i1 %827, label %828, label %bucle_string_view_concat.exit788

828:                                              ; preds = %if.merge1
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.17) #29
  unreachable

bucle_string_view_concat.exit788:                 ; preds = %if.merge1
  %829 = trunc i64 %825 to i8
  %830 = trunc i64 %824 to i8
  store i8 %830, ptr %826, align 1
  %831 = getelementptr inbounds nuw i8, ptr %826, i64 1
  store i8 %829, ptr %831, align 1
  %832 = getelementptr inbounds nuw i8, ptr %826, i64 2
  store i8 0, ptr %832, align 1, !tbaa !23
  %833 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 2)
  %834 = getelementptr inbounds nuw i8, ptr %833, i64 16
  %835 = load ptr, ptr %834, align 8, !tbaa !18
  %836 = load i16, ptr %826, align 1
  store i16 %836, ptr %835, align 1
  %837 = load ptr, ptr %834, align 8, !tbaa !18
  %838 = getelementptr inbounds nuw i8, ptr %837, i64 2
  store i8 0, ptr %838, align 1, !tbaa !23
  store i64 2, ptr %833, align 8, !tbaa !24
  tail call void @bucle_pool_free(ptr noundef nonnull %826)
  %839 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 2)
  %840 = getelementptr inbounds nuw i8, ptr %839, i64 16
  %841 = load ptr, ptr %840, align 8, !tbaa !18
  store i16 31096, ptr %841, align 1
  %842 = load ptr, ptr %840, align 8, !tbaa !18
  %843 = getelementptr inbounds nuw i8, ptr %842, i64 2
  store i8 0, ptr %843, align 1, !tbaa !23
  store i64 2, ptr %839, align 8, !tbaa !24
  %844 = load i64, ptr %833, align 8, !tbaa !24
  %845 = icmp eq i64 %844, 2
  br i1 %845, label %846, label %pascal_string_eq.exit789

846:                                              ; preds = %bucle_string_view_concat.exit788
  %847 = load ptr, ptr %834, align 8, !tbaa !18
  %848 = load ptr, ptr %840, align 8, !tbaa !18
  %849 = tail call i32 @memcmp(ptr noundef nonnull dereferenceable(2) %847, ptr noundef nonnull dereferenceable(2) %848, i64 noundef 2)
  %850 = icmp ne i32 %849, 0
  br label %pascal_string_eq.exit789

pascal_string_eq.exit789:                         ; preds = %bucle_string_view_concat.exit788, %846
  %851 = phi i1 [ %850, %846 ], [ true, %bucle_string_view_concat.exit788 ]
  %hdr.i791 = getelementptr i8, ptr %839, i64 -16
  %rc.i792 = load i64, ptr %hdr.i791, align 4
  %rc1.i793 = add i64 %rc.i792, -1
  store i64 %rc1.i793, ptr %hdr.i791, align 4
  %852 = icmp eq i64 %rc1.i793, 0
  br i1 %852, label %do_free.i794, label %bucle_arc_release.exit806

do_free.i794:                                     ; preds = %pascal_string_eq.exit789
  %tidp.i795 = getelementptr i8, ptr %839, i64 -8
  %tid.i796 = load i32, ptr %tidp.i795, align 4
  %853 = add i32 %tid.i796, -1
  %854 = icmp ult i32 %853, 63
  br i1 %854, label %lookup_desc.i798, label %skip_dtor.i797

lookup_desc.i798:                                 ; preds = %do_free.i794
  %idx.i799 = zext nneg i32 %tid.i796 to i64
  %slot.i800 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i799
  %desc.i801 = load ptr, ptr %slot.i800, align 8
  %855 = icmp eq ptr %desc.i801, null
  br i1 %855, label %skip_dtor.i797, label %read_dtor.i802

read_dtor.i802:                                   ; preds = %lookup_desc.i798
  %dtorp.i803 = getelementptr inbounds nuw i8, ptr %desc.i801, i64 16
  %dtor.i804 = load ptr, ptr %dtorp.i803, align 8
  %856 = icmp eq ptr %dtor.i804, null
  br i1 %856, label %skip_dtor.i797, label %call_dtor.i805

call_dtor.i805:                                   ; preds = %read_dtor.i802
  tail call void %dtor.i804(ptr nonnull %839)
  br label %skip_dtor.i797

skip_dtor.i797:                                   ; preds = %call_dtor.i805, %read_dtor.i802, %lookup_desc.i798, %do_free.i794
  tail call void @bucle_pool_free(ptr %hdr.i791)
  br label %bucle_arc_release.exit806

bucle_arc_release.exit806:                        ; preds = %pascal_string_eq.exit789, %skip_dtor.i797
  %hdr.i808 = getelementptr i8, ptr %833, i64 -16
  %rc.i809 = load i64, ptr %hdr.i808, align 4
  %rc1.i810 = add i64 %rc.i809, -1
  store i64 %rc1.i810, ptr %hdr.i808, align 4
  %857 = icmp eq i64 %rc1.i810, 0
  br i1 %857, label %do_free.i811, label %bucle_arc_release.exit823

do_free.i811:                                     ; preds = %bucle_arc_release.exit806
  %tidp.i812 = getelementptr i8, ptr %833, i64 -8
  %tid.i813 = load i32, ptr %tidp.i812, align 4
  %858 = add i32 %tid.i813, -1
  %859 = icmp ult i32 %858, 63
  br i1 %859, label %lookup_desc.i815, label %skip_dtor.i814

lookup_desc.i815:                                 ; preds = %do_free.i811
  %idx.i816 = zext nneg i32 %tid.i813 to i64
  %slot.i817 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i816
  %desc.i818 = load ptr, ptr %slot.i817, align 8
  %860 = icmp eq ptr %desc.i818, null
  br i1 %860, label %skip_dtor.i814, label %read_dtor.i819

read_dtor.i819:                                   ; preds = %lookup_desc.i815
  %dtorp.i820 = getelementptr inbounds nuw i8, ptr %desc.i818, i64 16
  %dtor.i821 = load ptr, ptr %dtorp.i820, align 8
  %861 = icmp eq ptr %dtor.i821, null
  br i1 %861, label %skip_dtor.i814, label %call_dtor.i822

call_dtor.i822:                                   ; preds = %read_dtor.i819
  tail call void %dtor.i821(ptr nonnull %833)
  br label %skip_dtor.i814

skip_dtor.i814:                                   ; preds = %call_dtor.i822, %read_dtor.i819, %lookup_desc.i815, %do_free.i811
  tail call void @bucle_pool_free(ptr %hdr.i808)
  br label %bucle_arc_release.exit823

bucle_arc_release.exit823:                        ; preds = %bucle_arc_release.exit806, %skip_dtor.i814
  br i1 %851, label %if.then2, label %if.else4

if.then2:                                         ; preds = %bucle_arc_release.exit823
  %862 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 5)
  %863 = getelementptr inbounds nuw i8, ptr %862, i64 16
  %864 = load ptr, ptr %863, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(5) %864, ptr noundef nonnull align 1 dereferenceable(5) @.str.lit.263, i64 5, i1 false)
  %865 = load ptr, ptr %863, align 8, !tbaa !18
  %866 = getelementptr inbounds nuw i8, ptr %865, i64 5
  store i8 0, ptr %866, align 1, !tbaa !23
  store i64 5, ptr %862, align 8, !tbaa !24
  %867 = load ptr, ptr %863, align 8, !tbaa !18
  %868 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.47, ptr noundef %867) #29
  %putchar.i824 = tail call i32 @putchar(i32 10)
  %hdr.i826 = getelementptr i8, ptr %862, i64 -16
  %rc.i827 = load i64, ptr %hdr.i826, align 8
  %rc1.i828 = add i64 %rc.i827, -1
  store i64 %rc1.i828, ptr %hdr.i826, align 8
  %869 = icmp eq i64 %rc1.i828, 0
  br i1 %869, label %do_free.i829, label %if.merge3

do_free.i829:                                     ; preds = %if.then2
  %tidp.i830 = getelementptr i8, ptr %862, i64 -8
  %tid.i831 = load i32, ptr %tidp.i830, align 4
  %870 = add i32 %tid.i831, -1
  %871 = icmp ult i32 %870, 63
  br i1 %871, label %lookup_desc.i833, label %if.merge3.sink.split

lookup_desc.i833:                                 ; preds = %do_free.i829
  %idx.i834 = zext nneg i32 %tid.i831 to i64
  %slot.i835 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i834
  %desc.i836 = load ptr, ptr %slot.i835, align 8
  %872 = icmp eq ptr %desc.i836, null
  br i1 %872, label %if.merge3.sink.split, label %read_dtor.i837

read_dtor.i837:                                   ; preds = %lookup_desc.i833
  %dtorp.i838 = getelementptr inbounds nuw i8, ptr %desc.i836, i64 16
  %dtor.i839 = load ptr, ptr %dtorp.i838, align 8
  %873 = icmp eq ptr %dtor.i839, null
  br i1 %873, label %if.merge3.sink.split, label %call_dtor.i840

call_dtor.i840:                                   ; preds = %read_dtor.i837
  tail call void %dtor.i839(ptr nonnull %862)
  br label %if.merge3.sink.split

if.merge3.sink.split:                             ; preds = %do_free.i829, %lookup_desc.i833, %read_dtor.i837, %call_dtor.i840, %do_free.i883, %lookup_desc.i887, %read_dtor.i891, %call_dtor.i894
  %hdr.i880.sink = phi ptr [ %hdr.i880, %do_free.i883 ], [ %hdr.i880, %call_dtor.i894 ], [ %hdr.i880, %read_dtor.i891 ], [ %hdr.i880, %lookup_desc.i887 ], [ %hdr.i826, %call_dtor.i840 ], [ %hdr.i826, %read_dtor.i837 ], [ %hdr.i826, %lookup_desc.i833 ], [ %hdr.i826, %do_free.i829 ]
  tail call void @bucle_pool_free(ptr %hdr.i880.sink)
  br label %if.merge3

if.merge3:                                        ; preds = %if.merge3.sink.split, %if.else4, %if.then2
  %874 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 0)
  %875 = getelementptr inbounds nuw i8, ptr %874, i64 16
  %876 = load ptr, ptr %875, align 8, !tbaa !18
  store i8 0, ptr %876, align 1, !tbaa !23
  store i64 0, ptr %874, align 8, !tbaa !24
  %hdr.i842 = getelementptr i8, ptr %874, i64 -16
  %rc.i843 = load i64, ptr %hdr.i842, align 8
  %877 = add i64 %rc.i843, 1
  store i64 %877, ptr %hdr.i842, align 8
  %878 = load ptr, ptr @__bucle.src.1.t, align 8
  %879 = icmp eq ptr %878, null
  br i1 %879, label %bucle_arc_release.exit860, label %do_release.i844

do_release.i844:                                  ; preds = %if.merge3
  %hdr.i845 = getelementptr i8, ptr %878, i64 -16
  %rc.i846 = load i64, ptr %hdr.i845, align 4
  %rc1.i847 = add i64 %rc.i846, -1
  store i64 %rc1.i847, ptr %hdr.i845, align 4
  %880 = icmp eq i64 %rc1.i847, 0
  br i1 %880, label %do_free.i848, label %bucle_arc_release.exit860

do_free.i848:                                     ; preds = %do_release.i844
  %tidp.i849 = getelementptr i8, ptr %878, i64 -8
  %tid.i850 = load i32, ptr %tidp.i849, align 4
  %881 = add i32 %tid.i850, -1
  %882 = icmp ult i32 %881, 63
  br i1 %882, label %lookup_desc.i852, label %skip_dtor.i851

lookup_desc.i852:                                 ; preds = %do_free.i848
  %idx.i853 = zext nneg i32 %tid.i850 to i64
  %slot.i854 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i853
  %desc.i855 = load ptr, ptr %slot.i854, align 8
  %883 = icmp eq ptr %desc.i855, null
  br i1 %883, label %skip_dtor.i851, label %read_dtor.i856

read_dtor.i856:                                   ; preds = %lookup_desc.i852
  %dtorp.i857 = getelementptr inbounds nuw i8, ptr %desc.i855, i64 16
  %dtor.i858 = load ptr, ptr %dtorp.i857, align 8
  %884 = icmp eq ptr %dtor.i858, null
  br i1 %884, label %skip_dtor.i851, label %call_dtor.i859

call_dtor.i859:                                   ; preds = %read_dtor.i856
  tail call void %dtor.i858(ptr nonnull %878)
  br label %skip_dtor.i851

skip_dtor.i851:                                   ; preds = %call_dtor.i859, %read_dtor.i856, %lookup_desc.i852, %do_free.i848
  tail call void @bucle_pool_free(ptr %hdr.i845)
  br label %bucle_arc_release.exit860

bucle_arc_release.exit860:                        ; preds = %if.merge3, %do_release.i844, %skip_dtor.i851
  store ptr %874, ptr @__bucle.src.1.t, align 8
  %rc.i863 = load i64, ptr %hdr.i842, align 4
  %rc1.i864 = add i64 %rc.i863, -1
  store i64 %rc1.i864, ptr %hdr.i842, align 4
  %885 = icmp eq i64 %rc1.i864, 0
  br i1 %885, label %do_free.i865, label %bucle_arc_release.exit877

do_free.i865:                                     ; preds = %bucle_arc_release.exit860
  %tidp.i866 = getelementptr i8, ptr %874, i64 -8
  %tid.i867 = load i32, ptr %tidp.i866, align 4
  %886 = add i32 %tid.i867, -1
  %887 = icmp ult i32 %886, 63
  br i1 %887, label %lookup_desc.i869, label %skip_dtor.i868

lookup_desc.i869:                                 ; preds = %do_free.i865
  %idx.i870 = zext nneg i32 %tid.i867 to i64
  %slot.i871 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i870
  %desc.i872 = load ptr, ptr %slot.i871, align 8
  %888 = icmp eq ptr %desc.i872, null
  br i1 %888, label %skip_dtor.i868, label %read_dtor.i873

read_dtor.i873:                                   ; preds = %lookup_desc.i869
  %dtorp.i874 = getelementptr inbounds nuw i8, ptr %desc.i872, i64 16
  %dtor.i875 = load ptr, ptr %dtorp.i874, align 8
  %889 = icmp eq ptr %dtor.i875, null
  br i1 %889, label %skip_dtor.i868, label %call_dtor.i876

call_dtor.i876:                                   ; preds = %read_dtor.i873
  tail call void %dtor.i875(ptr nonnull %874)
  br label %skip_dtor.i868

skip_dtor.i868:                                   ; preds = %call_dtor.i876, %read_dtor.i873, %lookup_desc.i869, %do_free.i865
  tail call void @bucle_pool_free(ptr %hdr.i842)
  br label %bucle_arc_release.exit877

bucle_arc_release.exit877:                        ; preds = %bucle_arc_release.exit860, %skip_dtor.i868
  store i64 1, ptr @__bucle.src.1.i, align 8
  br label %for.body6

if.else4:                                         ; preds = %bucle_arc_release.exit823
  %890 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 4)
  %891 = getelementptr inbounds nuw i8, ptr %890, i64 16
  %892 = load ptr, ptr %891, align 8, !tbaa !18
  store i32 1919508848, ptr %892, align 1
  %893 = load ptr, ptr %891, align 8, !tbaa !18
  %894 = getelementptr inbounds nuw i8, ptr %893, i64 4
  store i8 0, ptr %894, align 1, !tbaa !23
  store i64 4, ptr %890, align 8, !tbaa !24
  %895 = load ptr, ptr %891, align 8, !tbaa !18
  %896 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.47, ptr noundef %895) #29
  %putchar.i878 = tail call i32 @putchar(i32 10)
  %hdr.i880 = getelementptr i8, ptr %890, i64 -16
  %rc.i881 = load i64, ptr %hdr.i880, align 8
  %rc1.i882 = add i64 %rc.i881, -1
  store i64 %rc1.i882, ptr %hdr.i880, align 8
  %897 = icmp eq i64 %rc1.i882, 0
  br i1 %897, label %do_free.i883, label %if.merge3

do_free.i883:                                     ; preds = %if.else4
  %tidp.i884 = getelementptr i8, ptr %890, i64 -8
  %tid.i885 = load i32, ptr %tidp.i884, align 4
  %898 = add i32 %tid.i885, -1
  %899 = icmp ult i32 %898, 63
  br i1 %899, label %lookup_desc.i887, label %if.merge3.sink.split

lookup_desc.i887:                                 ; preds = %do_free.i883
  %idx.i888 = zext nneg i32 %tid.i885 to i64
  %slot.i889 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i888
  %desc.i890 = load ptr, ptr %slot.i889, align 8
  %900 = icmp eq ptr %desc.i890, null
  br i1 %900, label %if.merge3.sink.split, label %read_dtor.i891

read_dtor.i891:                                   ; preds = %lookup_desc.i887
  %dtorp.i892 = getelementptr inbounds nuw i8, ptr %desc.i890, i64 16
  %dtor.i893 = load ptr, ptr %dtorp.i892, align 8
  %901 = icmp eq ptr %dtor.i893, null
  br i1 %901, label %if.merge3.sink.split, label %call_dtor.i894

call_dtor.i894:                                   ; preds = %read_dtor.i891
  tail call void %dtor.i893(ptr nonnull %890)
  br label %if.merge3.sink.split

for.body6:                                        ; preds = %bucle_arc_release.exit877, %bucle_arc_release.exit949
  %902 = load ptr, ptr @__bucle.src.1.t, align 8
  %903 = tail call fastcc ptr @__bucle.src.4.wrap(ptr %902)
  %904 = load i64, ptr @__bucle.src.1.c, align 8
  %905 = trunc i64 %904 to i8
  %906 = getelementptr inbounds nuw i8, ptr %903, i64 16
  %907 = load ptr, ptr %906, align 8, !tbaa !18
  %908 = load i64, ptr %903, align 8, !tbaa !24
  %909 = add i64 %908, 1
  %910 = add i64 %908, 2
  %911 = icmp sgt i64 %910, -1
  br i1 %911, label %913, label %912

912:                                              ; preds = %for.body6
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.17, i64 noundef %910) #29
  unreachable

913:                                              ; preds = %for.body6
  %914 = tail call i64 @llvm.umax.i64(i64 %910, i64 1)
  %915 = tail call ptr @bucle_pool_malloc(i64 noundef %914) #30
  %.not998.not.not = icmp eq ptr %915, null
  br i1 %.not998.not.not, label %916, label %bucle_string_view_concat.exit896

916:                                              ; preds = %913
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.17) #29
  unreachable

bucle_string_view_concat.exit896:                 ; preds = %913
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %915, ptr readonly align 1 %907, i64 %908, i1 false)
  %917 = getelementptr inbounds i8, ptr %915, i64 %908
  store i8 %905, ptr %917, align 1
  %918 = getelementptr inbounds i8, ptr %915, i64 %909
  store i8 0, ptr %918, align 1, !tbaa !23
  %919 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %909)
  %920 = getelementptr inbounds nuw i8, ptr %919, i64 16
  %921 = load ptr, ptr %920, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %921, ptr nonnull readonly align 1 %915, i64 %909, i1 false)
  %922 = load ptr, ptr %920, align 8, !tbaa !18
  %923 = getelementptr inbounds i8, ptr %922, i64 %909
  store i8 0, ptr %923, align 1, !tbaa !23
  store i64 %909, ptr %919, align 8, !tbaa !24
  tail call void @bucle_pool_free(ptr noundef nonnull %915)
  %hdr.i897 = getelementptr i8, ptr %919, i64 -16
  %rc.i898 = load i64, ptr %hdr.i897, align 8
  %924 = add i64 %rc.i898, 1
  store i64 %924, ptr %hdr.i897, align 8
  %925 = load ptr, ptr @__bucle.src.1.t, align 8
  %926 = icmp eq ptr %925, null
  br i1 %926, label %bucle_arc_release.exit915, label %do_release.i899

do_release.i899:                                  ; preds = %bucle_string_view_concat.exit896
  %hdr.i900 = getelementptr i8, ptr %925, i64 -16
  %rc.i901 = load i64, ptr %hdr.i900, align 4
  %rc1.i902 = add i64 %rc.i901, -1
  store i64 %rc1.i902, ptr %hdr.i900, align 4
  %927 = icmp eq i64 %rc1.i902, 0
  br i1 %927, label %do_free.i903, label %bucle_arc_release.exit915

do_free.i903:                                     ; preds = %do_release.i899
  %tidp.i904 = getelementptr i8, ptr %925, i64 -8
  %tid.i905 = load i32, ptr %tidp.i904, align 4
  %928 = add i32 %tid.i905, -1
  %929 = icmp ult i32 %928, 63
  br i1 %929, label %lookup_desc.i907, label %skip_dtor.i906

lookup_desc.i907:                                 ; preds = %do_free.i903
  %idx.i908 = zext nneg i32 %tid.i905 to i64
  %slot.i909 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i908
  %desc.i910 = load ptr, ptr %slot.i909, align 8
  %930 = icmp eq ptr %desc.i910, null
  br i1 %930, label %skip_dtor.i906, label %read_dtor.i911

read_dtor.i911:                                   ; preds = %lookup_desc.i907
  %dtorp.i912 = getelementptr inbounds nuw i8, ptr %desc.i910, i64 16
  %dtor.i913 = load ptr, ptr %dtorp.i912, align 8
  %931 = icmp eq ptr %dtor.i913, null
  br i1 %931, label %skip_dtor.i906, label %call_dtor.i914

call_dtor.i914:                                   ; preds = %read_dtor.i911
  tail call void %dtor.i913(ptr nonnull %925)
  br label %skip_dtor.i906

skip_dtor.i906:                                   ; preds = %call_dtor.i914, %read_dtor.i911, %lookup_desc.i907, %do_free.i903
  tail call void @bucle_pool_free(ptr %hdr.i900)
  br label %bucle_arc_release.exit915

bucle_arc_release.exit915:                        ; preds = %bucle_string_view_concat.exit896, %do_release.i899, %skip_dtor.i906
  store ptr %919, ptr @__bucle.src.1.t, align 8
  %rc.i918 = load i64, ptr %hdr.i897, align 4
  %rc1.i919 = add i64 %rc.i918, -1
  store i64 %rc1.i919, ptr %hdr.i897, align 4
  %932 = icmp eq i64 %rc1.i919, 0
  br i1 %932, label %do_free.i920, label %bucle_arc_release.exit932

do_free.i920:                                     ; preds = %bucle_arc_release.exit915
  %tidp.i921 = getelementptr i8, ptr %919, i64 -8
  %tid.i922 = load i32, ptr %tidp.i921, align 4
  %933 = add i32 %tid.i922, -1
  %934 = icmp ult i32 %933, 63
  br i1 %934, label %lookup_desc.i924, label %skip_dtor.i923

lookup_desc.i924:                                 ; preds = %do_free.i920
  %idx.i925 = zext nneg i32 %tid.i922 to i64
  %slot.i926 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i925
  %desc.i927 = load ptr, ptr %slot.i926, align 8
  %935 = icmp eq ptr %desc.i927, null
  br i1 %935, label %skip_dtor.i923, label %read_dtor.i928

read_dtor.i928:                                   ; preds = %lookup_desc.i924
  %dtorp.i929 = getelementptr inbounds nuw i8, ptr %desc.i927, i64 16
  %dtor.i930 = load ptr, ptr %dtorp.i929, align 8
  %936 = icmp eq ptr %dtor.i930, null
  br i1 %936, label %skip_dtor.i923, label %call_dtor.i931

call_dtor.i931:                                   ; preds = %read_dtor.i928
  tail call void %dtor.i930(ptr nonnull %919)
  br label %skip_dtor.i923

skip_dtor.i923:                                   ; preds = %call_dtor.i931, %read_dtor.i928, %lookup_desc.i924, %do_free.i920
  tail call void @bucle_pool_free(ptr %hdr.i897)
  br label %bucle_arc_release.exit932

bucle_arc_release.exit932:                        ; preds = %bucle_arc_release.exit915, %skip_dtor.i923
  %hdr.i934 = getelementptr i8, ptr %903, i64 -16
  %rc.i935 = load i64, ptr %hdr.i934, align 4
  %rc1.i936 = add i64 %rc.i935, -1
  store i64 %rc1.i936, ptr %hdr.i934, align 4
  %937 = icmp eq i64 %rc1.i936, 0
  br i1 %937, label %do_free.i937, label %bucle_arc_release.exit949

do_free.i937:                                     ; preds = %bucle_arc_release.exit932
  %tidp.i938 = getelementptr i8, ptr %903, i64 -8
  %tid.i939 = load i32, ptr %tidp.i938, align 4
  %938 = add i32 %tid.i939, -1
  %939 = icmp ult i32 %938, 63
  br i1 %939, label %lookup_desc.i941, label %skip_dtor.i940

lookup_desc.i941:                                 ; preds = %do_free.i937
  %idx.i942 = zext nneg i32 %tid.i939 to i64
  %slot.i943 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i942
  %desc.i944 = load ptr, ptr %slot.i943, align 8
  %940 = icmp eq ptr %desc.i944, null
  br i1 %940, label %skip_dtor.i940, label %read_dtor.i945

read_dtor.i945:                                   ; preds = %lookup_desc.i941
  %dtorp.i946 = getelementptr inbounds nuw i8, ptr %desc.i944, i64 16
  %dtor.i947 = load ptr, ptr %dtorp.i946, align 8
  %941 = icmp eq ptr %dtor.i947, null
  br i1 %941, label %skip_dtor.i940, label %call_dtor.i948

call_dtor.i948:                                   ; preds = %read_dtor.i945
  tail call void %dtor.i947(ptr nonnull %903)
  br label %skip_dtor.i940

skip_dtor.i940:                                   ; preds = %call_dtor.i948, %read_dtor.i945, %lookup_desc.i941, %do_free.i937
  tail call void @bucle_pool_free(ptr %hdr.i934)
  br label %bucle_arc_release.exit949

bucle_arc_release.exit949:                        ; preds = %bucle_arc_release.exit932, %skip_dtor.i940
  %942 = load i64, ptr @__bucle.src.1.i, align 8
  %943 = add i64 %942, 1
  store i64 %943, ptr @__bucle.src.1.i, align 8
  %944 = icmp slt i64 %943, 4
  br i1 %944, label %for.body6, label %for.exit8

for.exit8:                                        ; preds = %bucle_arc_release.exit949
  %945 = load ptr, ptr @__bucle.src.1.t, align 8
  %946 = icmp eq ptr %945, null
  br i1 %946, label %write_cstr.exit950, label %947

947:                                              ; preds = %for.exit8
  %948 = getelementptr inbounds nuw i8, ptr %945, i64 16
  %949 = load ptr, ptr %948, align 8, !tbaa !18
  br label %write_cstr.exit950

write_cstr.exit950:                               ; preds = %for.exit8, %947
  %950 = phi ptr [ %949, %947 ], [ @kPascalEmptyStringData, %for.exit8 ]
  %951 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.47, ptr noundef %950) #29
  %putchar.i951 = tail call i32 @putchar(i32 10)
  %952 = load ptr, ptr @__bucle.src.1.s, align 8
  %953 = icmp eq ptr %952, null
  br i1 %953, label %bucle_arc_release.exit968, label %do_release.i952

do_release.i952:                                  ; preds = %write_cstr.exit950
  %hdr.i953 = getelementptr i8, ptr %952, i64 -16
  %rc.i954 = load i64, ptr %hdr.i953, align 4
  %rc1.i955 = add i64 %rc.i954, -1
  store i64 %rc1.i955, ptr %hdr.i953, align 4
  %954 = icmp eq i64 %rc1.i955, 0
  br i1 %954, label %do_free.i956, label %bucle_arc_release.exit968

do_free.i956:                                     ; preds = %do_release.i952
  %tidp.i957 = getelementptr i8, ptr %952, i64 -8
  %tid.i958 = load i32, ptr %tidp.i957, align 4
  %955 = add i32 %tid.i958, -1
  %956 = icmp ult i32 %955, 63
  br i1 %956, label %lookup_desc.i960, label %skip_dtor.i959

lookup_desc.i960:                                 ; preds = %do_free.i956
  %idx.i961 = zext nneg i32 %tid.i958 to i64
  %slot.i962 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i961
  %desc.i963 = load ptr, ptr %slot.i962, align 8
  %957 = icmp eq ptr %desc.i963, null
  br i1 %957, label %skip_dtor.i959, label %read_dtor.i964

read_dtor.i964:                                   ; preds = %lookup_desc.i960
  %dtorp.i965 = getelementptr inbounds nuw i8, ptr %desc.i963, i64 16
  %dtor.i966 = load ptr, ptr %dtorp.i965, align 8
  %958 = icmp eq ptr %dtor.i966, null
  br i1 %958, label %skip_dtor.i959, label %call_dtor.i967

call_dtor.i967:                                   ; preds = %read_dtor.i964
  tail call void %dtor.i966(ptr nonnull %952)
  br label %skip_dtor.i959

skip_dtor.i959:                                   ; preds = %call_dtor.i967, %read_dtor.i964, %lookup_desc.i960, %do_free.i956
  tail call void @bucle_pool_free(ptr %hdr.i953)
  br label %bucle_arc_release.exit968

bucle_arc_release.exit968:                        ; preds = %write_cstr.exit950, %do_release.i952, %skip_dtor.i959
  %959 = load ptr, ptr @__bucle.src.1.t, align 8
  %960 = icmp eq ptr %959, null
  br i1 %960, label %bucle_arc_release.exit985, label %do_release.i969

do_release.i969:                                  ; preds = %bucle_arc_release.exit968
  %hdr.i970 = getelementptr i8, ptr %959, i64 -16
  %rc.i971 = load i64, ptr %hdr.i970, align 4
  %rc1.i972 = add i64 %rc.i971, -1
  store i64 %rc1.i972, ptr %hdr.i970, align 4
  %961 = icmp eq i64 %rc1.i972, 0
  br i1 %961, label %do_free.i973, label %bucle_arc_release.exit985

do_free.i973:                                     ; preds = %do_release.i969
  %tidp.i974 = getelementptr i8, ptr %959, i64 -8
  %tid.i975 = load i32, ptr %tidp.i974, align 4
  %962 = add i32 %tid.i975, -1
  %963 = icmp ult i32 %962, 63
  br i1 %963, label %lookup_desc.i977, label %skip_dtor.i976

lookup_desc.i977:                                 ; preds = %do_free.i973
  %idx.i978 = zext nneg i32 %tid.i975 to i64
  %slot.i979 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i978
  %desc.i980 = load ptr, ptr %slot.i979, align 8
  %964 = icmp eq ptr %desc.i980, null
  br i1 %964, label %skip_dtor.i976, label %read_dtor.i981

read_dtor.i981:                                   ; preds = %lookup_desc.i977
  %dtorp.i982 = getelementptr inbounds nuw i8, ptr %desc.i980, i64 16
  %dtor.i983 = load ptr, ptr %dtorp.i982, align 8
  %965 = icmp eq ptr %dtor.i983, null
  br i1 %965, label %skip_dtor.i976, label %call_dtor.i984

call_dtor.i984:                                   ; preds = %read_dtor.i981
  tail call void %dtor.i983(ptr nonnull %959)
  br label %skip_dtor.i976

skip_dtor.i976:                                   ; preds = %call_dtor.i984, %read_dtor.i981, %lookup_desc.i977, %do_free.i973
  tail call void @bucle_pool_free(ptr %hdr.i970)
  br label %bucle_arc_release.exit985

bucle_arc_release.exit985:                        ; preds = %bucle_arc_release.exit968, %do_release.i969, %skip_dtor.i976
  ret i32 0
}

; Function Attrs: uwtable
define internal fastcc noundef nonnull ptr @__bucle.src.4.wrap(ptr %0) unnamed_addr #0 {
entry:
  %1 = icmp eq ptr %0, null
  br i1 %1, label %bucle_arc_retain.exit, label %do_retain.i

do_retain.i:                                      ; preds = %entry
  %hdr.i = getelementptr i8, ptr %0, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 4
  %2 = add i64 %rc.i, 1
  store i64 %2, ptr %hdr.i, align 4
  br label %bucle_arc_retain.exit

bucle_arc_retain.exit:                            ; preds = %entry, %do_retain.i
  %3 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 16
  %5 = load ptr, ptr %4, align 8, !tbaa !18
  store i8 91, ptr %5, align 1
  %6 = load ptr, ptr %4, align 8, !tbaa !18
  %7 = getelementptr inbounds nuw i8, ptr %6, i64 1
  store i8 0, ptr %7, align 1, !tbaa !23
  store i64 1, ptr %3, align 8, !tbaa !24
  br i1 %1, label %10, label %8

8:                                                ; preds = %bucle_arc_retain.exit
  %9 = load i64, ptr %0, align 8, !tbaa !24
  br label %10

10:                                               ; preds = %8, %bucle_arc_retain.exit
  %11 = phi i64 [ %9, %8 ], [ 0, %bucle_arc_retain.exit ]
  %12 = add i64 %11, 1
  %13 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %12)
  %14 = getelementptr inbounds nuw i8, ptr %13, i64 16
  %15 = load ptr, ptr %14, align 8, !tbaa !18
  %16 = load ptr, ptr %4, align 8, !tbaa !18
  %17 = load i8, ptr %16, align 1
  store i8 %17, ptr %15, align 1
  %18 = load ptr, ptr %14, align 8, !tbaa !18
  br i1 %1, label %pascal_string_concat.exit, label %19

19:                                               ; preds = %10
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %21 = load ptr, ptr %20, align 8, !tbaa !18
  br label %pascal_string_concat.exit

pascal_string_concat.exit:                        ; preds = %10, %19
  %22 = phi ptr [ %21, %19 ], [ @kPascalEmptyStringData, %10 ]
  %23 = getelementptr inbounds nuw i8, ptr %18, i64 1
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %23, ptr align 1 %22, i64 %11, i1 false)
  %24 = load ptr, ptr %14, align 8, !tbaa !18
  %25 = getelementptr inbounds i8, ptr %24, i64 %12
  store i8 0, ptr %25, align 1, !tbaa !23
  store i64 %12, ptr %13, align 8, !tbaa !24
  %26 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %27 = getelementptr inbounds nuw i8, ptr %26, i64 16
  %28 = load ptr, ptr %27, align 8, !tbaa !18
  store i8 93, ptr %28, align 1
  %29 = load ptr, ptr %27, align 8, !tbaa !18
  %30 = getelementptr inbounds nuw i8, ptr %29, i64 1
  store i8 0, ptr %30, align 1, !tbaa !23
  store i64 1, ptr %26, align 8, !tbaa !24
  %31 = load i64, ptr %13, align 8, !tbaa !24
  %32 = add i64 %31, 1
  %33 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %32)
  %34 = getelementptr inbounds nuw i8, ptr %33, i64 16
  %35 = load ptr, ptr %34, align 8, !tbaa !18
  %36 = load ptr, ptr %14, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %35, ptr align 1 %36, i64 %31, i1 false)
  %37 = load ptr, ptr %34, align 8, !tbaa !18
  %38 = load ptr, ptr %27, align 8, !tbaa !18
  %39 = getelementptr inbounds i8, ptr %37, i64 %31
  %40 = load i8, ptr %38, align 1
  store i8 %40, ptr %39, align 1
  %41 = load ptr, ptr %34, align 8, !tbaa !18
  %42 = getelementptr inbounds i8, ptr %41, i64 %32
  store i8 0, ptr %42, align 1, !tbaa !23
  store i64 %32, ptr %33, align 8, !tbaa !24
  %hdr.i5 = getelementptr i8, ptr %33, i64 -16
  %rc.i6 = load i64, ptr %hdr.i5, align 8
  %43 = icmp eq i64 %rc.i6, 0
  br i1 %43, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %pascal_string_concat.exit
  %tidp.i = getelementptr i8, ptr %33, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %44 = add i32 %tid.i, -1
  %45 = icmp ult i32 %44, 63
  br i1 %45, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %46 = icmp eq ptr %desc.i, null
  br i1 %46, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %47 = icmp eq ptr %dtor.i, null
  br i1 %47, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %33)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @bucle_pool_free(ptr %hdr.i5)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %pascal_string_concat.exit, %skip_dtor.i
  %hdr.i9 = getelementptr i8, ptr %26, i64 -16
  %rc.i10 = load i64, ptr %hdr.i9, align 4
  %rc1.i11 = add i64 %rc.i10, -1
  store i64 %rc1.i11, ptr %hdr.i9, align 4
  %48 = icmp eq i64 %rc1.i11, 0
  br i1 %48, label %do_free.i12, label %bucle_arc_release.exit24

do_free.i12:                                      ; preds = %bucle_arc_release.exit
  %tidp.i13 = getelementptr i8, ptr %26, i64 -8
  %tid.i14 = load i32, ptr %tidp.i13, align 4
  %49 = add i32 %tid.i14, -1
  %50 = icmp ult i32 %49, 63
  br i1 %50, label %lookup_desc.i16, label %skip_dtor.i15

lookup_desc.i16:                                  ; preds = %do_free.i12
  %idx.i17 = zext nneg i32 %tid.i14 to i64
  %slot.i18 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i17
  %desc.i19 = load ptr, ptr %slot.i18, align 8
  %51 = icmp eq ptr %desc.i19, null
  br i1 %51, label %skip_dtor.i15, label %read_dtor.i20

read_dtor.i20:                                    ; preds = %lookup_desc.i16
  %dtorp.i21 = getelementptr inbounds nuw i8, ptr %desc.i19, i64 16
  %dtor.i22 = load ptr, ptr %dtorp.i21, align 8
  %52 = icmp eq ptr %dtor.i22, null
  br i1 %52, label %skip_dtor.i15, label %call_dtor.i23

call_dtor.i23:                                    ; preds = %read_dtor.i20
  tail call void %dtor.i22(ptr nonnull %26)
  br label %skip_dtor.i15

skip_dtor.i15:                                    ; preds = %call_dtor.i23, %read_dtor.i20, %lookup_desc.i16, %do_free.i12
  tail call void @bucle_pool_free(ptr %hdr.i9)
  br label %bucle_arc_release.exit24

bucle_arc_release.exit24:                         ; preds = %bucle_arc_release.exit, %skip_dtor.i15
  %hdr.i25 = getelementptr i8, ptr %13, i64 -16
  %rc.i26 = load i64, ptr %hdr.i25, align 4
  %rc1.i27 = add i64 %rc.i26, -1
  store i64 %rc1.i27, ptr %hdr.i25, align 4
  %53 = icmp eq i64 %rc1.i27, 0
  br i1 %53, label %do_free.i28, label %bucle_arc_release.exit40

do_free.i28:                                      ; preds = %bucle_arc_release.exit24
  %tidp.i29 = getelementptr i8, ptr %13, i64 -8
  %tid.i30 = load i32, ptr %tidp.i29, align 4
  %54 = add i32 %tid.i30, -1
  %55 = icmp ult i32 %54, 63
  br i1 %55, label %lookup_desc.i32, label %skip_dtor.i31

lookup_desc.i32:                                  ; preds = %do_free.i28
  %idx.i33 = zext nneg i32 %tid.i30 to i64
  %slot.i34 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i33
  %desc.i35 = load ptr, ptr %slot.i34, align 8
  %56 = icmp eq ptr %desc.i35, null
  br i1 %56, label %skip_dtor.i31, label %read_dtor.i36

read_dtor.i36:                                    ; preds = %lookup_desc.i32
  %dtorp.i37 = getelementptr inbounds nuw i8, ptr %desc.i35, i64 16
  %dtor.i38 = load ptr, ptr %dtorp.i37, align 8
  %57 = icmp eq ptr %dtor.i38, null
  br i1 %57, label %skip_dtor.i31, label %call_dtor.i39

call_dtor.i39:                                    ; preds = %read_dtor.i36
  tail call void %dtor.i38(ptr nonnull %13)
  br label %skip_dtor.i31

skip_dtor.i31:                                    ; preds = %call_dtor.i39, %read_dtor.i36, %lookup_desc.i32, %do_free.i28
  tail call void @bucle_pool_free(ptr %hdr.i25)
  br label %bucle_arc_release.exit40

bucle_arc_release.exit40:                         ; preds = %bucle_arc_release.exit24, %skip_dtor.i31
  %hdr.i41 = getelementptr i8, ptr %3, i64 -16
  %rc.i42 = load i64, ptr %hdr.i41, align 4
  %rc1.i43 = add i64 %rc.i42, -1
  store i64 %rc1.i43, ptr %hdr.i41, align 4
  %58 = icmp eq i64 %rc1.i43, 0
  br i1 %58, label %do_free.i44, label %bucle_arc_release.exit56

do_free.i44:                                      ; preds = %bucle_arc_release.exit40
  %tidp.i45 = getelementptr i8, ptr %3, i64 -8
  %tid.i46 = load i32, ptr %tidp.i45, align 4
  %59 = add i32 %tid.i46, -1
  %60 = icmp ult i32 %59, 63
  br i1 %60, label %lookup_desc.i48, label %skip_dtor.i47

lookup_desc.i48:                                  ; preds = %do_free.i44
  %idx.i49 = zext nneg i32 %tid.i46 to i64
  %slot.i50 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i49
  %desc.i51 = load ptr, ptr %slot.i50, align 8
  %61 = icmp eq ptr %desc.i51, null
  br i1 %61, label %skip_dtor.i47, label %read_dtor.i52

read_dtor.i52:                                    ; preds = %lookup_desc.i48
  %dtorp.i53 = getelementptr inbounds nuw i8, ptr %desc.i51, i64 16
  %dtor.i54 = load ptr, ptr %dtorp.i53, align 8
  %62 = icmp eq ptr %dtor.i54, null
  br i1 %62, label %skip_dtor.i47, label %call_dtor.i55

call_dtor.i55:                                    ; preds = %read_dtor.i52
  tail call void %dtor.i54(ptr nonnull %3)
  br label %skip_dtor.i47

skip_dtor.i47:                                    ; preds = %call_dtor.i55, %read_dtor.i52, %lookup_desc.i48, %do_free.i44
  tail call void @bucle_pool_free(ptr %hdr.i41)
  br label %bucle_arc_release.exit56

bucle_arc_release.exit56:                         ; preds = %bucle_arc_release.exit40, %skip_dtor.i47
  br i1 %1, label %bucle_arc_release.exit72, label %do_release.i

do_release.i:                                     ; preds = %bucle_arc_release.exit56
  %hdr.i57 = getelementptr i8, ptr %0, i64 -16
  %rc.i58 = load i64, ptr %hdr.i57, align 4
  %rc1.i59 = add i64 %rc.i58, -1
  store i64 %rc1.i59, ptr %hdr.i57, align 4
  %63 = icmp eq i64 %rc1.i59, 0
  br i1 %63, label %do_free.i60, label %bucle_arc_release.exit72

do_free.i60:                                      ; preds = %do_release.i
  %tidp.i61 = getelementptr i8, ptr %0, i64 -8
  %tid.i62 = load i32, ptr %tidp.i61, align 4
  %64 = add i32 %tid.i62, -1
  %65 = icmp ult i32 %64, 63
  br i1 %65, label %lookup_desc.i64, label %skip_dtor.i63

lookup_desc.i64:                                  ; preds = %do_free.i60
  %idx.i65 = zext nneg i32 %tid.i62 to i64
  %slot.i66 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i65
  %desc.i67 = load ptr, ptr %slot.i66, align 8
  %66 = icmp eq ptr %desc.i67, null
  br i1 %66, label %skip_dtor.i63, label %read_dtor.i68

read_dtor.i68:                                    ; preds = %lookup_desc.i64
  %dtorp.i69 = getelementptr inbounds nuw i8, ptr %desc.i67, i64 16
  %dtor.i70 = load ptr, ptr %dtorp.i69, align 8
  %67 = icmp eq ptr %dtor.i70, null
  br i1 %67, label %skip_dtor.i63, label %call_dtor.i71

call_dtor.i71:                                    ; preds = %read_dtor.i68
  tail call void %dtor.i70(ptr nonnull %0)
  br label %skip_dtor.i63

skip_dtor.i63:                                    ; preds = %call_dtor.i71, %read_dtor.i68, %lookup_desc.i64, %do_free.i60
  tail call void @bucle_pool_free(ptr %hdr.i57)
  br label %bucle_arc_release.exit72

bucle_arc_release.exit72:                         ; preds = %bucle_arc_release.exit56, %do_release.i, %skip_dtor.i63
  ret ptr %33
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
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str, i64 noundef %0) #29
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #29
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

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @pascal_string_length(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #9 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %5, label %3

3:                                                ; preds = %1
  %4 = load i64, ptr %0, align 8, !tbaa !24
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
  %13 = icmp eq i64 %7, %12
  br i1 %13, label %14, label %28

14:                                               ; preds = %11
  br i1 %3, label %18, label %15

15:                                               ; preds = %14
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %17 = load ptr, ptr %16, align 8, !tbaa !18
  br label %18

18:                                               ; preds = %14, %15
  %19 = phi ptr [ %17, %15 ], [ @kPascalEmptyStringData, %14 ]
  br i1 %8, label %23, label %20

20:                                               ; preds = %18
  %21 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %22 = load ptr, ptr %21, align 8, !tbaa !18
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

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local ptr @bucle_string_arc_data(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #9 {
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
define dso_local i64 @bucle_string_arc_length(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #9 {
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
define dso_local i64 @bucle_string_arc_capacity(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #9 {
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
define dso_local void @bucle_string_arc_reserve(ptr noundef captures(address) %0, i64 noundef %1) local_unnamed_addr #13 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load i64, ptr %3, align 8, !tbaa !25
  %5 = icmp ugt i64 %1, %4
  br i1 %5, label %6, label %31

6:                                                ; preds = %2
  %7 = icmp ugt i64 %1, 9223372036854775791
  br i1 %7, label %8, label %9

8:                                                ; preds = %6
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str, i64 noundef %1) #29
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
  %17 = tail call ptr @bucle_pool_malloc(i64 noundef range(i64 0, -15) %11) #30
  %18 = icmp eq ptr %17, null
  br i1 %18, label %19, label %20

19:                                               ; preds = %16
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #29
  unreachable

20:                                               ; preds = %16
  %21 = load ptr, ptr %12, align 8, !tbaa !18
  %22 = load i64, ptr %0, align 8, !tbaa !24
  %23 = add i64 %22, 1
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %17, ptr align 1 %21, i64 %23, i1 false)
  br label %28

24:                                               ; preds = %9
  %25 = tail call ptr @bucle_pool_realloc(ptr noundef %13, i64 noundef range(i64 0, -15) %11) #31
  %26 = icmp eq ptr %25, null
  br i1 %26, label %27, label %28

27:                                               ; preds = %24
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #29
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

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #15

; Function Attrs: mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @realloc(ptr allocptr noundef captures(none), i64 noundef) local_unnamed_addr #16

; Function Attrs: nofree nounwind uwtable
define dso_local nonnull ptr @pascal_string_concat(ptr noundef readonly captures(address_is_null) %0, ptr noundef readonly captures(address_is_null) %1) local_unnamed_addr #7 {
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
define dso_local void @write_cstr(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #7 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %6, label %3

3:                                                ; preds = %1
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %5 = load ptr, ptr %4, align 8, !tbaa !18
  br label %6

6:                                                ; preds = %1, %3
  %7 = phi ptr [ %5, %3 ], [ @kPascalEmptyStringData, %1 ]
  %8 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.47, ptr noundef %7) #29
  ret void
}

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #17

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local nonnull ptr @bucle_fixed_string_data(ptr noundef readnone captures(ret: address, provenance) %0) local_unnamed_addr #12 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 4
  ret ptr %2
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i64 0, 4294967296) i64 @bucle_fixed_string_length(ptr noundef readonly captures(none) %0) local_unnamed_addr #9 {
  %2 = load i32, ptr %0, align 4, !tbaa !9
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
  store i32 %10, ptr %0, align 4, !tbaa !9
  ret void
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define internal fastcc void @bucle_fixed_string_capacity_error(i64 noundef %0, i64 noundef %1) unnamed_addr #18 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.47, ptr noundef nonnull @.str.3) #29
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %0) #29
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.47, ptr noundef nonnull @.str.4) #29
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %1) #29
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #32
  unreachable
}

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #19

; Function Attrs: nofree nounwind uwtable
define dso_local void @bucle_fixed_string_from_arc(ptr noundef writeonly captures(none) %0, i64 noundef %1, ptr noundef readonly captures(address_is_null) %2) local_unnamed_addr #7 {
  %4 = icmp eq ptr %2, null
  br i1 %4, label %bucle_string_arc_length.exit, label %bucle_string_arc_length.exit.thread

bucle_string_arc_length.exit:                     ; preds = %3
  %5 = icmp slt i64 %1, 0
  br i1 %5, label %8, label %bucle_string_arc_data.exit

bucle_string_arc_length.exit.thread:              ; preds = %3
  %6 = load i64, ptr %2, align 8, !tbaa !24
  %7 = icmp sgt i64 %6, %1
  br i1 %7, label %8, label %10

8:                                                ; preds = %bucle_string_arc_length.exit.thread, %bucle_string_arc_length.exit
  %9 = phi i64 [ %6, %bucle_string_arc_length.exit.thread ], [ 0, %bucle_string_arc_length.exit ]
  tail call fastcc void @bucle_fixed_string_capacity_error(i64 noundef %9, i64 noundef %1)
  unreachable

10:                                               ; preds = %bucle_string_arc_length.exit.thread
  %11 = getelementptr inbounds nuw i8, ptr %2, i64 16
  %12 = load ptr, ptr %11, align 8, !tbaa !18
  br label %bucle_string_arc_data.exit

bucle_string_arc_data.exit:                       ; preds = %bucle_string_arc_length.exit, %10
  %13 = phi i64 [ %6, %10 ], [ 0, %bucle_string_arc_length.exit ]
  %14 = phi ptr [ %12, %10 ], [ @kPascalEmptyStringData, %bucle_string_arc_length.exit ]
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 4
  %16 = add i64 %13, 1
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %15, ptr align 1 %14, i64 %16, i1 false)
  %17 = trunc i64 %13 to i32
  store i32 %17, ptr %0, align 4, !tbaa !9
  ret void
}

; Function Attrs: nounwind uwtable
define dso_local noundef nonnull ptr @bucle_string_view_concat(ptr noundef readonly captures(none) %0, i64 noundef %1, ptr noundef readonly captures(none) %2, i64 noundef %3) local_unnamed_addr #13 {
  %5 = add i64 %3, %1
  %6 = add i64 %5, 1
  %7 = icmp slt i64 %6, 0
  br i1 %7, label %8, label %9

8:                                                ; preds = %4
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.17, i64 noundef %6) #29
  unreachable

9:                                                ; preds = %4
  %10 = tail call i64 @llvm.umax.i64(i64 %6, i64 1)
  %11 = tail call ptr @bucle_pool_malloc(i64 noundef %10) #30
  %12 = icmp eq ptr %11, null
  br i1 %12, label %13, label %14

13:                                               ; preds = %9
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.17) #29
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

; Function Attrs: nofree nounwind uwtable
define dso_local void @bucle_fixed_string_print(ptr noundef %0) local_unnamed_addr #7 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 4
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.47, ptr noundef nonnull %2) #29
  ret void
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #18 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.47, ptr noundef nonnull @.str.32) #29
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.47, ptr noundef %0) #29
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.56)
  tail call void @exit(i32 noundef 1) #32
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #18 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.47, ptr noundef nonnull @.str.2.45) #29
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.47, ptr noundef %0) #29
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.47, ptr noundef nonnull @.str.3.35) #29
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %1) #29
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.57)
  tail call void @exit(i32 noundef 1) #32
  unreachable
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias ptr @bucle_pool_malloc(i64 noundef %0) local_unnamed_addr #21 {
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
  %52 = tail call dereferenceable_or_null(65536) ptr @malloc(i64 noundef 65536) #30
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
  %91 = tail call ptr @malloc(i64 noundef range(i64 273, 0) %90) #30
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
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #22

; Function Attrs: nounwind allockind("free") uwtable
define dso_local void @bucle_pool_free(ptr allocptr noundef %0) local_unnamed_addr #23 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %64, label %3

3:                                                ; preds = %1
  %4 = getelementptr inbounds i8, ptr %0, i64 -8
  %5 = load i64, ptr %4, align 8, !tbaa !42
  %6 = icmp eq i64 %5, 5498700876338124098
  br i1 %6, label %8, label %7, !prof !43

7:                                                ; preds = %3
  tail call fastcc void @pool_foreign_block(ptr noundef nonnull @.str.43) #33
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
define internal fastcc void @pool_foreign_block(ptr noundef %0) unnamed_addr #24 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.47, ptr noundef nonnull @.str.2.45) #29
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.47, ptr noundef %0) #29
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.58)
  tail call void @exit(i32 noundef 1) #32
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
  %18 = tail call ptr @calloc(i64 noundef 1, i64 noundef range(i64 273, 0) %17) #34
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
  %8 = load i64, ptr %7, align 8, !tbaa !42
  %9 = icmp eq i64 %8, 5498700876338124098
  br i1 %9, label %11, label %10, !prof !43

10:                                               ; preds = %6
  tail call fastcc void @pool_foreign_block(ptr noundef nonnull @.str.1.44) #33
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
  %22 = tail call ptr @realloc(ptr noundef nonnull %12, i64 noundef range(i64 17, 0) %21) #31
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
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #28

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #28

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
attributes #18 = { cold nofree noreturn nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #19 = { nofree noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #20 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #21 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(readwrite, target_mem0: none, target_mem1: none) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #22 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #23 = { nounwind allockind("free") uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #24 = { cold nofree noinline noreturn nounwind optsize uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #25 = { mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(readwrite, target_mem0: none, target_mem1: none) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #26 = { mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #27 = { nounwind allockind("realloc") allocsize(1) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #28 = { nofree nounwind }
attributes #29 = { nounwind }
attributes #30 = { allocsize(0) }
attributes #31 = { allocsize(1) }
attributes #32 = { cold noreturn nounwind }
attributes #33 = { cold noreturn }
attributes #34 = { allocsize(0,1) }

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
