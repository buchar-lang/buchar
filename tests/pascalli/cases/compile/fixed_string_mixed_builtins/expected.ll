; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@.str.lit.54 = private unnamed_addr constant [6 x i8] c"hello\00", align 1
@.str.lit.72 = private unnamed_addr constant [6 x i8] c"world\00", align 1
@.str.lit.82 = private unnamed_addr constant [14 x i8] c"say hello now\00", align 1
@.str.lit.90 = private unnamed_addr constant [4 x i8] c"ell\00", align 1
@kPascalStringTypeId = internal unnamed_addr global i32 0, align 4
@kPascalStringDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str, i64 24, ptr @pascal_string_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str = private unnamed_addr constant [7 x i8] c"string\00", align 1
@kPascalEmptyStringData = internal global [1 x i8] zeroinitializer, align 1
@.str.11 = private unnamed_addr constant [14 x i8] c"string.concat\00", align 1
@.str.2.13 = private unnamed_addr constant [55 x i8] c"runtime error: fixed-string capacity exceeded (length=\00", align 1
@.str.3 = private unnamed_addr constant [12 x i8] c", capacity=\00", align 1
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

define noundef i32 @main() local_unnamed_addr {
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
  %6 = alloca { i32, [17 x i8] }, align 8
  %7 = getelementptr inbounds nuw i8, ptr %6, i64 4
  %8 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 5)
  %9 = getelementptr inbounds nuw i8, ptr %8, i64 16
  %10 = load ptr, ptr %9, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(5) %10, ptr noundef nonnull align 1 dereferenceable(5) @.str.lit.54, i64 5, i1 false)
  %11 = load ptr, ptr %9, align 8, !tbaa !16
  %12 = getelementptr inbounds nuw i8, ptr %11, i64 5
  store i8 0, ptr %12, align 1, !tbaa !21
  store i64 5, ptr %8, align 8, !tbaa !22
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(6) %7, ptr noundef nonnull align 1 dereferenceable(6) @.str.lit.54, i64 6, i1 false)
  store i32 5, ptr %6, align 8, !tbaa !7
  %hdr.i = getelementptr i8, ptr %8, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 8
  %rc1.i = add i64 %rc.i, -1
  store i64 %rc1.i, ptr %hdr.i, align 8
  %13 = icmp eq i64 %rc1.i, 0
  br i1 %13, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %pascal_strings_init.exit
  %tidp.i = getelementptr i8, ptr %8, i64 -8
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
  tail call void %dtor.i(ptr nonnull %8)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @free(ptr %hdr.i)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %pascal_strings_init.exit, %skip_dtor.i
  %18 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 5)
  %19 = getelementptr inbounds nuw i8, ptr %18, i64 16
  %20 = load ptr, ptr %19, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(5) %20, ptr noundef nonnull align 1 dereferenceable(5) @.str.lit.54, i64 5, i1 false)
  %21 = load ptr, ptr %19, align 8, !tbaa !16
  %22 = getelementptr inbounds nuw i8, ptr %21, i64 5
  store i8 0, ptr %22, align 1, !tbaa !21
  store i64 5, ptr %18, align 8, !tbaa !22
  %hdr.i8 = getelementptr i8, ptr %18, i64 -16
  %rc.i9 = load i64, ptr %hdr.i8, align 8
  %23 = icmp eq i64 %rc.i9, 0
  br i1 %23, label %do_free.i13, label %bucle_arc_release.exit25

do_free.i13:                                      ; preds = %bucle_arc_release.exit
  %tidp.i14 = getelementptr i8, ptr %18, i64 -8
  %tid.i15 = load i32, ptr %tidp.i14, align 4
  %24 = add i32 %tid.i15, -1
  %25 = icmp ult i32 %24, 63
  br i1 %25, label %lookup_desc.i17, label %skip_dtor.i16

lookup_desc.i17:                                  ; preds = %do_free.i13
  %idx.i18 = zext nneg i32 %tid.i15 to i64
  %slot.i19 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i18
  %desc.i20 = load ptr, ptr %slot.i19, align 8
  %26 = icmp eq ptr %desc.i20, null
  br i1 %26, label %skip_dtor.i16, label %read_dtor.i21

read_dtor.i21:                                    ; preds = %lookup_desc.i17
  %dtorp.i22 = getelementptr inbounds nuw i8, ptr %desc.i20, i64 16
  %dtor.i23 = load ptr, ptr %dtorp.i22, align 8
  %27 = icmp eq ptr %dtor.i23, null
  br i1 %27, label %skip_dtor.i16, label %call_dtor.i24

call_dtor.i24:                                    ; preds = %read_dtor.i21
  tail call void %dtor.i23(ptr nonnull %18)
  br label %skip_dtor.i16

skip_dtor.i16:                                    ; preds = %call_dtor.i24, %read_dtor.i21, %lookup_desc.i17, %do_free.i13
  tail call void @free(ptr %hdr.i8)
  %.pre = load i64, ptr %18, align 8, !tbaa !22
  br label %bucle_arc_release.exit25

bucle_arc_release.exit25:                         ; preds = %bucle_arc_release.exit, %skip_dtor.i16
  %28 = phi i64 [ 5, %bucle_arc_release.exit ], [ %.pre, %skip_dtor.i16 ]
  %29 = load i32, ptr %6, align 8, !tbaa !7
  %30 = zext i32 %29 to i64
  %31 = icmp eq i64 %28, %30
  br i1 %31, label %bucle_string_view_equal.exit, label %bucle_string_view_equal.exit.thread

bucle_string_view_equal.exit:                     ; preds = %bucle_arc_release.exit25
  %32 = load ptr, ptr %19, align 8, !tbaa !16
  %33 = call i32 @memcmp(ptr noundef nonnull readonly %7, ptr noundef readonly %32, i64 noundef %28)
  %.fr = freeze i32 %33
  %34 = icmp eq i32 %.fr, 0
  %spec.select = select i1 %34, ptr @.str.true, ptr @.str.false
  br label %bucle_string_view_equal.exit.thread

bucle_string_view_equal.exit.thread:              ; preds = %bucle_string_view_equal.exit, %bucle_arc_release.exit25
  %35 = phi ptr [ @.str.false, %bucle_arc_release.exit25 ], [ %spec.select, %bucle_string_view_equal.exit ]
  %36 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.bool, ptr nonnull %35)
  %putchar.i = tail call i32 @putchar(i32 10)
  %37 = load i64, ptr %18, align 8, !tbaa !22
  %38 = icmp eq i64 %37, %30
  br i1 %38, label %bucle_string_view_equal.exit26, label %bucle_string_view_equal.exit26.thread

bucle_string_view_equal.exit26:                   ; preds = %bucle_string_view_equal.exit.thread
  %39 = load ptr, ptr %19, align 8, !tbaa !16
  %40 = call i32 @memcmp(ptr noundef readonly %39, ptr noundef nonnull readonly %7, i64 noundef %30)
  %.fr226 = freeze i32 %40
  %41 = icmp eq i32 %.fr226, 0
  %spec.select222 = select i1 %41, ptr @.str.true, ptr @.str.false
  br label %bucle_string_view_equal.exit26.thread

bucle_string_view_equal.exit26.thread:            ; preds = %bucle_string_view_equal.exit26, %bucle_string_view_equal.exit.thread
  %42 = phi ptr [ @.str.false, %bucle_string_view_equal.exit.thread ], [ %spec.select222, %bucle_string_view_equal.exit26 ]
  %43 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.bool, ptr nonnull %42)
  %putchar.i27 = tail call i32 @putchar(i32 10)
  %44 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 5)
  %45 = getelementptr inbounds nuw i8, ptr %44, i64 16
  %46 = load ptr, ptr %45, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(5) %46, ptr noundef nonnull align 1 dereferenceable(5) @.str.lit.54, i64 5, i1 false)
  %47 = load ptr, ptr %45, align 8, !tbaa !16
  %48 = getelementptr inbounds nuw i8, ptr %47, i64 5
  store i8 0, ptr %48, align 1, !tbaa !21
  store i64 5, ptr %44, align 8, !tbaa !22
  %49 = icmp eq i32 %29, 5
  br i1 %49, label %bucle_string_view_equal.exit28, label %bucle_string_view_equal.exit28.thread

bucle_string_view_equal.exit28:                   ; preds = %bucle_string_view_equal.exit26.thread
  %50 = load ptr, ptr %45, align 8, !tbaa !16
  %51 = call i32 @memcmp(ptr noundef nonnull readonly dereferenceable(5) %7, ptr noundef nonnull readonly dereferenceable(5) %50, i64 noundef 5)
  %.fr227 = freeze i32 %51
  %52 = icmp eq i32 %.fr227, 0
  %spec.select223 = select i1 %52, ptr @.str.true, ptr @.str.false
  br label %bucle_string_view_equal.exit28.thread

bucle_string_view_equal.exit28.thread:            ; preds = %bucle_string_view_equal.exit28, %bucle_string_view_equal.exit26.thread
  %53 = phi ptr [ @.str.false, %bucle_string_view_equal.exit26.thread ], [ %spec.select223, %bucle_string_view_equal.exit28 ]
  %54 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.bool, ptr nonnull %53)
  %putchar.i29 = tail call i32 @putchar(i32 10)
  %hdr.i30 = getelementptr i8, ptr %44, i64 -16
  %rc.i31 = load i64, ptr %hdr.i30, align 4
  %rc1.i32 = add i64 %rc.i31, -1
  store i64 %rc1.i32, ptr %hdr.i30, align 4
  %55 = icmp eq i64 %rc1.i32, 0
  br i1 %55, label %do_free.i33, label %bucle_arc_release.exit45

do_free.i33:                                      ; preds = %bucle_string_view_equal.exit28.thread
  %tidp.i34 = getelementptr i8, ptr %44, i64 -8
  %tid.i35 = load i32, ptr %tidp.i34, align 4
  %56 = add i32 %tid.i35, -1
  %57 = icmp ult i32 %56, 63
  br i1 %57, label %lookup_desc.i37, label %skip_dtor.i36

lookup_desc.i37:                                  ; preds = %do_free.i33
  %idx.i38 = zext nneg i32 %tid.i35 to i64
  %slot.i39 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i38
  %desc.i40 = load ptr, ptr %slot.i39, align 8
  %58 = icmp eq ptr %desc.i40, null
  br i1 %58, label %skip_dtor.i36, label %read_dtor.i41

read_dtor.i41:                                    ; preds = %lookup_desc.i37
  %dtorp.i42 = getelementptr inbounds nuw i8, ptr %desc.i40, i64 16
  %dtor.i43 = load ptr, ptr %dtorp.i42, align 8
  %59 = icmp eq ptr %dtor.i43, null
  br i1 %59, label %skip_dtor.i36, label %call_dtor.i44

call_dtor.i44:                                    ; preds = %read_dtor.i41
  tail call void %dtor.i43(ptr nonnull %44)
  br label %skip_dtor.i36

skip_dtor.i36:                                    ; preds = %call_dtor.i44, %read_dtor.i41, %lookup_desc.i37, %do_free.i33
  tail call void @free(ptr %hdr.i30)
  br label %bucle_arc_release.exit45

bucle_arc_release.exit45:                         ; preds = %bucle_string_view_equal.exit28.thread, %skip_dtor.i36
  %60 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 5)
  %61 = getelementptr inbounds nuw i8, ptr %60, i64 16
  %62 = load ptr, ptr %61, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(5) %62, ptr noundef nonnull align 1 dereferenceable(5) @.str.lit.54, i64 5, i1 false)
  %63 = load ptr, ptr %61, align 8, !tbaa !16
  %64 = getelementptr inbounds nuw i8, ptr %63, i64 5
  store i8 0, ptr %64, align 1, !tbaa !21
  store i64 5, ptr %60, align 8, !tbaa !22
  %65 = load i32, ptr %6, align 8, !tbaa !7
  %66 = icmp eq i32 %65, 5
  br i1 %66, label %bucle_string_view_equal.exit46, label %bucle_string_view_equal.exit46.thread

bucle_string_view_equal.exit46:                   ; preds = %bucle_arc_release.exit45
  %67 = load ptr, ptr %61, align 8, !tbaa !16
  %68 = call i32 @memcmp(ptr noundef nonnull readonly dereferenceable(5) %67, ptr noundef nonnull readonly dereferenceable(5) %7, i64 noundef 5)
  %.fr228 = freeze i32 %68
  %69 = icmp eq i32 %.fr228, 0
  %spec.select224 = select i1 %69, ptr @.str.true, ptr @.str.false
  br label %bucle_string_view_equal.exit46.thread

bucle_string_view_equal.exit46.thread:            ; preds = %bucle_string_view_equal.exit46, %bucle_arc_release.exit45
  %70 = phi ptr [ @.str.false, %bucle_arc_release.exit45 ], [ %spec.select224, %bucle_string_view_equal.exit46 ]
  %71 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.bool, ptr nonnull %70)
  %putchar.i47 = tail call i32 @putchar(i32 10)
  %hdr.i48 = getelementptr i8, ptr %60, i64 -16
  %rc.i49 = load i64, ptr %hdr.i48, align 4
  %rc1.i50 = add i64 %rc.i49, -1
  store i64 %rc1.i50, ptr %hdr.i48, align 4
  %72 = icmp eq i64 %rc1.i50, 0
  br i1 %72, label %do_free.i51, label %bucle_arc_release.exit63

do_free.i51:                                      ; preds = %bucle_string_view_equal.exit46.thread
  %tidp.i52 = getelementptr i8, ptr %60, i64 -8
  %tid.i53 = load i32, ptr %tidp.i52, align 4
  %73 = add i32 %tid.i53, -1
  %74 = icmp ult i32 %73, 63
  br i1 %74, label %lookup_desc.i55, label %skip_dtor.i54

lookup_desc.i55:                                  ; preds = %do_free.i51
  %idx.i56 = zext nneg i32 %tid.i53 to i64
  %slot.i57 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i56
  %desc.i58 = load ptr, ptr %slot.i57, align 8
  %75 = icmp eq ptr %desc.i58, null
  br i1 %75, label %skip_dtor.i54, label %read_dtor.i59

read_dtor.i59:                                    ; preds = %lookup_desc.i55
  %dtorp.i60 = getelementptr inbounds nuw i8, ptr %desc.i58, i64 16
  %dtor.i61 = load ptr, ptr %dtorp.i60, align 8
  %76 = icmp eq ptr %dtor.i61, null
  br i1 %76, label %skip_dtor.i54, label %call_dtor.i62

call_dtor.i62:                                    ; preds = %read_dtor.i59
  tail call void %dtor.i61(ptr nonnull %60)
  br label %skip_dtor.i54

skip_dtor.i54:                                    ; preds = %call_dtor.i62, %read_dtor.i59, %lookup_desc.i55, %do_free.i51
  tail call void @free(ptr %hdr.i48)
  br label %bucle_arc_release.exit63

bucle_arc_release.exit63:                         ; preds = %bucle_string_view_equal.exit46.thread, %skip_dtor.i54
  %77 = load i32, ptr %6, align 8, !tbaa !7
  %78 = zext i32 %77 to i64
  %79 = load i64, ptr %18, align 8, !tbaa !22
  %80 = icmp eq i64 %79, %78
  br i1 %80, label %bucle_string_view_equal.exit64, label %bucle_string_view_equal.exit64.thread

bucle_string_view_equal.exit64:                   ; preds = %bucle_arc_release.exit63
  %81 = load ptr, ptr %19, align 8, !tbaa !16
  %82 = call i32 @memcmp(ptr noundef nonnull readonly %7, ptr noundef readonly %81, i64 noundef %78)
  %.fr229 = freeze i32 %82
  %.not = icmp eq i32 %.fr229, 0
  br i1 %.not, label %83, label %bucle_string_view_equal.exit64.thread

bucle_string_view_equal.exit64.thread:            ; preds = %bucle_arc_release.exit63, %bucle_string_view_equal.exit64
  br label %83

83:                                               ; preds = %bucle_string_view_equal.exit64, %bucle_string_view_equal.exit64.thread
  %84 = phi ptr [ @.str.true, %bucle_string_view_equal.exit64.thread ], [ @.str.false, %bucle_string_view_equal.exit64 ]
  %85 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.bool, ptr nonnull %84)
  %putchar.i65 = tail call i32 @putchar(i32 10)
  %86 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 5)
  %87 = getelementptr inbounds nuw i8, ptr %86, i64 16
  %88 = load ptr, ptr %87, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(5) %88, ptr noundef nonnull align 1 dereferenceable(5) @.str.lit.72, i64 5, i1 false)
  %89 = load ptr, ptr %87, align 8, !tbaa !16
  %90 = getelementptr inbounds nuw i8, ptr %89, i64 5
  store i8 0, ptr %90, align 1, !tbaa !21
  store i64 5, ptr %86, align 8, !tbaa !22
  %91 = icmp eq i32 %77, 5
  br i1 %91, label %bucle_string_view_equal.exit66, label %bucle_string_view_equal.exit66.thread

bucle_string_view_equal.exit66:                   ; preds = %83
  %92 = load ptr, ptr %87, align 8, !tbaa !16
  %93 = call i32 @memcmp(ptr noundef nonnull readonly dereferenceable(5) %7, ptr noundef nonnull readonly dereferenceable(5) %92, i64 noundef 5)
  %.fr230 = freeze i32 %93
  %.not231 = icmp eq i32 %.fr230, 0
  br i1 %.not231, label %94, label %bucle_string_view_equal.exit66.thread

bucle_string_view_equal.exit66.thread:            ; preds = %83, %bucle_string_view_equal.exit66
  br label %94

94:                                               ; preds = %bucle_string_view_equal.exit66, %bucle_string_view_equal.exit66.thread
  %95 = phi ptr [ @.str.true, %bucle_string_view_equal.exit66.thread ], [ @.str.false, %bucle_string_view_equal.exit66 ]
  %96 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.bool, ptr nonnull %95)
  %putchar.i67 = tail call i32 @putchar(i32 10)
  %hdr.i68 = getelementptr i8, ptr %86, i64 -16
  %rc.i69 = load i64, ptr %hdr.i68, align 4
  %rc1.i70 = add i64 %rc.i69, -1
  store i64 %rc1.i70, ptr %hdr.i68, align 4
  %97 = icmp eq i64 %rc1.i70, 0
  br i1 %97, label %do_free.i71, label %bucle_arc_release.exit83

do_free.i71:                                      ; preds = %94
  %tidp.i72 = getelementptr i8, ptr %86, i64 -8
  %tid.i73 = load i32, ptr %tidp.i72, align 4
  %98 = add i32 %tid.i73, -1
  %99 = icmp ult i32 %98, 63
  br i1 %99, label %lookup_desc.i75, label %skip_dtor.i74

lookup_desc.i75:                                  ; preds = %do_free.i71
  %idx.i76 = zext nneg i32 %tid.i73 to i64
  %slot.i77 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i76
  %desc.i78 = load ptr, ptr %slot.i77, align 8
  %100 = icmp eq ptr %desc.i78, null
  br i1 %100, label %skip_dtor.i74, label %read_dtor.i79

read_dtor.i79:                                    ; preds = %lookup_desc.i75
  %dtorp.i80 = getelementptr inbounds nuw i8, ptr %desc.i78, i64 16
  %dtor.i81 = load ptr, ptr %dtorp.i80, align 8
  %101 = icmp eq ptr %dtor.i81, null
  br i1 %101, label %skip_dtor.i74, label %call_dtor.i82

call_dtor.i82:                                    ; preds = %read_dtor.i79
  tail call void %dtor.i81(ptr nonnull %86)
  br label %skip_dtor.i74

skip_dtor.i74:                                    ; preds = %call_dtor.i82, %read_dtor.i79, %lookup_desc.i75, %do_free.i71
  tail call void @free(ptr %hdr.i68)
  br label %bucle_arc_release.exit83

bucle_arc_release.exit83:                         ; preds = %94, %skip_dtor.i74
  %102 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 13)
  %103 = getelementptr inbounds nuw i8, ptr %102, i64 16
  %104 = load ptr, ptr %103, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(13) %104, ptr noundef nonnull align 1 dereferenceable(13) @.str.lit.82, i64 13, i1 false)
  %105 = load ptr, ptr %103, align 8, !tbaa !16
  %106 = getelementptr inbounds nuw i8, ptr %105, i64 13
  store i8 0, ptr %106, align 1, !tbaa !21
  store i64 13, ptr %102, align 8, !tbaa !22
  %107 = load ptr, ptr %103, align 8, !tbaa !16
  %108 = call ptr @strstr(ptr noundef nonnull dereferenceable(1) %107, ptr noundef nonnull readonly dereferenceable(1) %7) #18
  %109 = icmp eq ptr %108, null
  %110 = ptrtoint ptr %108 to i64
  %111 = ptrtoint ptr %107 to i64
  %reass.sub = sub i64 %110, %111
  %112 = add i64 %reass.sub, 1
  %113 = select i1 %109, i64 0, i64 %112
  %114 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %113)
  %putchar.i84 = tail call i32 @putchar(i32 10)
  %hdr.i85 = getelementptr i8, ptr %102, i64 -16
  %rc.i86 = load i64, ptr %hdr.i85, align 8
  %rc1.i87 = add i64 %rc.i86, -1
  store i64 %rc1.i87, ptr %hdr.i85, align 8
  %115 = icmp eq i64 %rc1.i87, 0
  br i1 %115, label %do_free.i88, label %bucle_arc_release.exit100

do_free.i88:                                      ; preds = %bucle_arc_release.exit83
  %tidp.i89 = getelementptr i8, ptr %102, i64 -8
  %tid.i90 = load i32, ptr %tidp.i89, align 4
  %116 = add i32 %tid.i90, -1
  %117 = icmp ult i32 %116, 63
  br i1 %117, label %lookup_desc.i92, label %skip_dtor.i91

lookup_desc.i92:                                  ; preds = %do_free.i88
  %idx.i93 = zext nneg i32 %tid.i90 to i64
  %slot.i94 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i93
  %desc.i95 = load ptr, ptr %slot.i94, align 8
  %118 = icmp eq ptr %desc.i95, null
  br i1 %118, label %skip_dtor.i91, label %read_dtor.i96

read_dtor.i96:                                    ; preds = %lookup_desc.i92
  %dtorp.i97 = getelementptr inbounds nuw i8, ptr %desc.i95, i64 16
  %dtor.i98 = load ptr, ptr %dtorp.i97, align 8
  %119 = icmp eq ptr %dtor.i98, null
  br i1 %119, label %skip_dtor.i91, label %call_dtor.i99

call_dtor.i99:                                    ; preds = %read_dtor.i96
  tail call void %dtor.i98(ptr nonnull %102)
  br label %skip_dtor.i91

skip_dtor.i91:                                    ; preds = %call_dtor.i99, %read_dtor.i96, %lookup_desc.i92, %do_free.i88
  tail call void @free(ptr %hdr.i85)
  br label %bucle_arc_release.exit100

bucle_arc_release.exit100:                        ; preds = %bucle_arc_release.exit83, %skip_dtor.i91
  %120 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 3)
  %121 = getelementptr inbounds nuw i8, ptr %120, i64 16
  %122 = load ptr, ptr %121, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(3) %122, ptr noundef nonnull align 1 dereferenceable(3) @.str.lit.90, i64 3, i1 false)
  %123 = load ptr, ptr %121, align 8, !tbaa !16
  %124 = getelementptr inbounds nuw i8, ptr %123, i64 3
  store i8 0, ptr %124, align 1, !tbaa !21
  store i64 3, ptr %120, align 8, !tbaa !22
  %125 = load ptr, ptr %121, align 8, !tbaa !16
  %126 = call ptr @strstr(ptr noundef nonnull dereferenceable(1) %7, ptr noundef nonnull readonly dereferenceable(1) %125) #18
  %127 = icmp eq ptr %126, null
  %128 = ptrtoint ptr %126 to i64
  %129 = ptrtoint ptr %7 to i64
  %reass.sub235 = sub i64 %128, %129
  %130 = add i64 %reass.sub235, 1
  %131 = select i1 %127, i64 0, i64 %130
  %132 = call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %131)
  %putchar.i102 = call i32 @putchar(i32 10)
  %hdr.i103 = getelementptr i8, ptr %120, i64 -16
  %rc.i104 = load i64, ptr %hdr.i103, align 8
  %rc1.i105 = add i64 %rc.i104, -1
  store i64 %rc1.i105, ptr %hdr.i103, align 8
  %133 = icmp eq i64 %rc1.i105, 0
  br i1 %133, label %do_free.i106, label %bucle_arc_release.exit118

do_free.i106:                                     ; preds = %bucle_arc_release.exit100
  %tidp.i107 = getelementptr i8, ptr %120, i64 -8
  %tid.i108 = load i32, ptr %tidp.i107, align 4
  %134 = add i32 %tid.i108, -1
  %135 = icmp ult i32 %134, 63
  br i1 %135, label %lookup_desc.i110, label %skip_dtor.i109

lookup_desc.i110:                                 ; preds = %do_free.i106
  %idx.i111 = zext nneg i32 %tid.i108 to i64
  %slot.i112 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i111
  %desc.i113 = load ptr, ptr %slot.i112, align 8
  %136 = icmp eq ptr %desc.i113, null
  br i1 %136, label %skip_dtor.i109, label %read_dtor.i114

read_dtor.i114:                                   ; preds = %lookup_desc.i110
  %dtorp.i115 = getelementptr inbounds nuw i8, ptr %desc.i113, i64 16
  %dtor.i116 = load ptr, ptr %dtorp.i115, align 8
  %137 = icmp eq ptr %dtor.i116, null
  br i1 %137, label %skip_dtor.i109, label %call_dtor.i117

call_dtor.i117:                                   ; preds = %read_dtor.i114
  call void %dtor.i116(ptr nonnull %120)
  br label %skip_dtor.i109

skip_dtor.i109:                                   ; preds = %call_dtor.i117, %read_dtor.i114, %lookup_desc.i110, %do_free.i106
  call void @free(ptr %hdr.i103)
  br label %bucle_arc_release.exit118

bucle_arc_release.exit118:                        ; preds = %bucle_arc_release.exit100, %skip_dtor.i109
  %138 = load ptr, ptr %19, align 8, !tbaa !16
  %139 = call ptr @strstr(ptr noundef nonnull dereferenceable(1) %138, ptr noundef nonnull readonly dereferenceable(1) %7) #18
  %140 = icmp eq ptr %139, null
  %141 = ptrtoint ptr %139 to i64
  %142 = ptrtoint ptr %138 to i64
  %reass.sub236 = sub i64 %141, %142
  %143 = add i64 %reass.sub236, 1
  %144 = select i1 %140, i64 0, i64 %143
  %145 = call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %144)
  %putchar.i120 = call i32 @putchar(i32 10)
  %146 = load i32, ptr %6, align 8, !tbaa !7
  %147 = zext i32 %146 to i64
  %148 = load ptr, ptr %19, align 8, !tbaa !16
  %149 = load i64, ptr %18, align 8, !tbaa !22
  %150 = add i64 %149, %147
  %151 = add i64 %150, 1
  %152 = icmp slt i64 %151, 0
  br i1 %152, label %153, label %154

153:                                              ; preds = %bucle_arc_release.exit118
  call void @bucle_rt_extent_error(ptr noundef nonnull @.str.11, i64 noundef %151) #18
  unreachable

154:                                              ; preds = %bucle_arc_release.exit118
  %155 = call i64 @llvm.umax.i64(i64 %151, i64 1)
  %156 = call ptr @malloc(i64 noundef %155) #19
  %157 = icmp eq ptr %156, null
  br i1 %157, label %158, label %bucle_string_view_concat.exit

158:                                              ; preds = %154
  call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.11) #18
  unreachable

bucle_string_view_concat.exit:                    ; preds = %154
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %156, ptr nonnull readonly align 4 %7, i64 %147, i1 false)
  %159 = getelementptr inbounds nuw i8, ptr %156, i64 %147
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %159, ptr readonly align 1 %148, i64 %149, i1 false)
  %160 = getelementptr inbounds i8, ptr %156, i64 %150
  store i8 0, ptr %160, align 1, !tbaa !21
  %161 = call fastcc ptr @pascal_string_alloc(i64 noundef %150)
  %162 = getelementptr inbounds nuw i8, ptr %161, i64 16
  %163 = load ptr, ptr %162, align 8, !tbaa !16
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %163, ptr nonnull readonly align 1 %156, i64 %150, i1 false)
  %164 = load ptr, ptr %162, align 8, !tbaa !16
  %165 = getelementptr inbounds i8, ptr %164, i64 %150
  store i8 0, ptr %165, align 1, !tbaa !21
  store i64 %150, ptr %161, align 8, !tbaa !22
  call void @free(ptr noundef nonnull %156)
  %166 = load ptr, ptr %162, align 8, !tbaa !16
  %167 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef %166) #18
  %putchar.i121 = call i32 @putchar(i32 10)
  %hdr.i122 = getelementptr i8, ptr %161, i64 -16
  %rc.i123 = load i64, ptr %hdr.i122, align 8
  %rc1.i124 = add i64 %rc.i123, -1
  store i64 %rc1.i124, ptr %hdr.i122, align 8
  %168 = icmp eq i64 %rc1.i124, 0
  br i1 %168, label %do_free.i125, label %bucle_arc_release.exit137

do_free.i125:                                     ; preds = %bucle_string_view_concat.exit
  %tidp.i126 = getelementptr i8, ptr %161, i64 -8
  %tid.i127 = load i32, ptr %tidp.i126, align 4
  %169 = add i32 %tid.i127, -1
  %170 = icmp ult i32 %169, 63
  br i1 %170, label %lookup_desc.i129, label %skip_dtor.i128

lookup_desc.i129:                                 ; preds = %do_free.i125
  %idx.i130 = zext nneg i32 %tid.i127 to i64
  %slot.i131 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i130
  %desc.i132 = load ptr, ptr %slot.i131, align 8
  %171 = icmp eq ptr %desc.i132, null
  br i1 %171, label %skip_dtor.i128, label %read_dtor.i133

read_dtor.i133:                                   ; preds = %lookup_desc.i129
  %dtorp.i134 = getelementptr inbounds nuw i8, ptr %desc.i132, i64 16
  %dtor.i135 = load ptr, ptr %dtorp.i134, align 8
  %172 = icmp eq ptr %dtor.i135, null
  br i1 %172, label %skip_dtor.i128, label %call_dtor.i136

call_dtor.i136:                                   ; preds = %read_dtor.i133
  call void %dtor.i135(ptr nonnull %161)
  br label %skip_dtor.i128

skip_dtor.i128:                                   ; preds = %call_dtor.i136, %read_dtor.i133, %lookup_desc.i129, %do_free.i125
  call void @free(ptr %hdr.i122)
  br label %bucle_arc_release.exit137

bucle_arc_release.exit137:                        ; preds = %bucle_string_view_concat.exit, %skip_dtor.i128
  %173 = load ptr, ptr %19, align 8, !tbaa !16
  %174 = load i64, ptr %18, align 8, !tbaa !22
  %175 = load i32, ptr %6, align 8, !tbaa !7
  %176 = zext i32 %175 to i64
  %177 = add i64 %174, %176
  %178 = add i64 %177, 1
  %179 = icmp slt i64 %178, 0
  br i1 %179, label %180, label %181

180:                                              ; preds = %bucle_arc_release.exit137
  call void @bucle_rt_extent_error(ptr noundef nonnull @.str.11, i64 noundef %178) #18
  unreachable

181:                                              ; preds = %bucle_arc_release.exit137
  %182 = call i64 @llvm.umax.i64(i64 %178, i64 1)
  %183 = call ptr @malloc(i64 noundef %182) #19
  %184 = icmp eq ptr %183, null
  br i1 %184, label %185, label %bucle_string_view_concat.exit138

185:                                              ; preds = %181
  call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.11) #18
  unreachable

bucle_string_view_concat.exit138:                 ; preds = %181
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %183, ptr readonly align 1 %173, i64 %174, i1 false)
  %186 = getelementptr inbounds i8, ptr %183, i64 %174
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %186, ptr nonnull readonly align 4 %7, i64 %176, i1 false)
  %187 = getelementptr inbounds i8, ptr %183, i64 %177
  store i8 0, ptr %187, align 1, !tbaa !21
  %188 = call fastcc ptr @pascal_string_alloc(i64 noundef %177)
  %189 = getelementptr inbounds nuw i8, ptr %188, i64 16
  %190 = load ptr, ptr %189, align 8, !tbaa !16
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %190, ptr nonnull readonly align 1 %183, i64 %177, i1 false)
  %191 = load ptr, ptr %189, align 8, !tbaa !16
  %192 = getelementptr inbounds i8, ptr %191, i64 %177
  store i8 0, ptr %192, align 1, !tbaa !21
  store i64 %177, ptr %188, align 8, !tbaa !22
  call void @free(ptr noundef nonnull %183)
  %193 = load ptr, ptr %189, align 8, !tbaa !16
  %194 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef %193) #18
  %putchar.i139 = call i32 @putchar(i32 10)
  %hdr.i140 = getelementptr i8, ptr %188, i64 -16
  %rc.i141 = load i64, ptr %hdr.i140, align 8
  %rc1.i142 = add i64 %rc.i141, -1
  store i64 %rc1.i142, ptr %hdr.i140, align 8
  %195 = icmp eq i64 %rc1.i142, 0
  br i1 %195, label %do_free.i143, label %bucle_string_view_equal.exit157.thread

do_free.i143:                                     ; preds = %bucle_string_view_concat.exit138
  %tidp.i144 = getelementptr i8, ptr %188, i64 -8
  %tid.i145 = load i32, ptr %tidp.i144, align 4
  %196 = add i32 %tid.i145, -1
  %197 = icmp ult i32 %196, 63
  br i1 %197, label %lookup_desc.i147, label %skip_dtor.i146

lookup_desc.i147:                                 ; preds = %do_free.i143
  %idx.i148 = zext nneg i32 %tid.i145 to i64
  %slot.i149 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i148
  %desc.i150 = load ptr, ptr %slot.i149, align 8
  %198 = icmp eq ptr %desc.i150, null
  br i1 %198, label %skip_dtor.i146, label %read_dtor.i151

read_dtor.i151:                                   ; preds = %lookup_desc.i147
  %dtorp.i152 = getelementptr inbounds nuw i8, ptr %desc.i150, i64 16
  %dtor.i153 = load ptr, ptr %dtorp.i152, align 8
  %199 = icmp eq ptr %dtor.i153, null
  br i1 %199, label %skip_dtor.i146, label %call_dtor.i154

call_dtor.i154:                                   ; preds = %read_dtor.i151
  call void %dtor.i153(ptr nonnull %188)
  br label %skip_dtor.i146

skip_dtor.i146:                                   ; preds = %call_dtor.i154, %read_dtor.i151, %lookup_desc.i147, %do_free.i143
  call void @free(ptr %hdr.i140)
  br label %bucle_string_view_equal.exit157.thread

bucle_string_view_equal.exit157.thread:           ; preds = %bucle_string_view_concat.exit138, %skip_dtor.i146
  %200 = call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 0)
  %putchar.i156 = call i32 @putchar(i32 10)
  %201 = call fastcc ptr @pascal_string_alloc(i64 noundef 0)
  %202 = getelementptr inbounds nuw i8, ptr %201, i64 16
  %203 = load ptr, ptr %202, align 8, !tbaa !16
  store i8 0, ptr %203, align 1, !tbaa !21
  store i64 0, ptr %201, align 8, !tbaa !22
  %204 = call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.bool, ptr nonnull @.str.true)
  %putchar.i158 = call i32 @putchar(i32 10)
  %hdr.i159 = getelementptr i8, ptr %201, i64 -16
  %rc.i160 = load i64, ptr %hdr.i159, align 8
  %rc1.i161 = add i64 %rc.i160, -1
  store i64 %rc1.i161, ptr %hdr.i159, align 8
  %205 = icmp eq i64 %rc1.i161, 0
  br i1 %205, label %do_free.i162, label %bucle_arc_release.exit174

do_free.i162:                                     ; preds = %bucle_string_view_equal.exit157.thread
  %tidp.i163 = getelementptr i8, ptr %201, i64 -8
  %tid.i164 = load i32, ptr %tidp.i163, align 4
  %206 = add i32 %tid.i164, -1
  %207 = icmp ult i32 %206, 63
  br i1 %207, label %lookup_desc.i166, label %skip_dtor.i165

lookup_desc.i166:                                 ; preds = %do_free.i162
  %idx.i167 = zext nneg i32 %tid.i164 to i64
  %slot.i168 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i167
  %desc.i169 = load ptr, ptr %slot.i168, align 8
  %208 = icmp eq ptr %desc.i169, null
  br i1 %208, label %skip_dtor.i165, label %read_dtor.i170

read_dtor.i170:                                   ; preds = %lookup_desc.i166
  %dtorp.i171 = getelementptr inbounds nuw i8, ptr %desc.i169, i64 16
  %dtor.i172 = load ptr, ptr %dtorp.i171, align 8
  %209 = icmp eq ptr %dtor.i172, null
  br i1 %209, label %skip_dtor.i165, label %call_dtor.i173

call_dtor.i173:                                   ; preds = %read_dtor.i170
  call void %dtor.i172(ptr nonnull %201)
  br label %skip_dtor.i165

skip_dtor.i165:                                   ; preds = %call_dtor.i173, %read_dtor.i170, %lookup_desc.i166, %do_free.i162
  call void @free(ptr %hdr.i159)
  br label %bucle_arc_release.exit174

bucle_arc_release.exit174:                        ; preds = %bucle_string_view_equal.exit157.thread, %skip_dtor.i165
  %210 = load i32, ptr %6, align 8, !tbaa !7
  %211 = zext i32 %210 to i64
  %212 = add nuw nsw i64 %211, 1
  %213 = call ptr @malloc(i64 noundef %212) #19
  %214 = icmp eq ptr %213, null
  br i1 %214, label %215, label %bucle_string_view_concat.exit175

215:                                              ; preds = %bucle_arc_release.exit174
  call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.11) #18
  unreachable

bucle_string_view_concat.exit175:                 ; preds = %bucle_arc_release.exit174
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %213, ptr nonnull readonly align 4 %7, i64 %211, i1 false)
  %216 = getelementptr inbounds nuw i8, ptr %213, i64 %211
  store i8 0, ptr %216, align 1, !tbaa !21
  %217 = call fastcc ptr @pascal_string_alloc(i64 noundef %211)
  %218 = getelementptr inbounds nuw i8, ptr %217, i64 16
  %219 = load ptr, ptr %218, align 8, !tbaa !16
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %219, ptr nonnull readonly align 1 %213, i64 %211, i1 false)
  %220 = load ptr, ptr %218, align 8, !tbaa !16
  %221 = getelementptr inbounds nuw i8, ptr %220, i64 %211
  store i8 0, ptr %221, align 1, !tbaa !21
  store i64 %211, ptr %217, align 8, !tbaa !22
  call void @free(ptr noundef nonnull %213)
  %222 = load ptr, ptr %218, align 8, !tbaa !16
  %223 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef %222) #18
  %putchar.i176 = call i32 @putchar(i32 10)
  %hdr.i177 = getelementptr i8, ptr %217, i64 -16
  %rc.i178 = load i64, ptr %hdr.i177, align 8
  %rc1.i179 = add i64 %rc.i178, -1
  store i64 %rc1.i179, ptr %hdr.i177, align 8
  %224 = icmp eq i64 %rc1.i179, 0
  br i1 %224, label %do_free.i180, label %bucle_arc_release.exit192

do_free.i180:                                     ; preds = %bucle_string_view_concat.exit175
  %tidp.i181 = getelementptr i8, ptr %217, i64 -8
  %tid.i182 = load i32, ptr %tidp.i181, align 4
  %225 = add i32 %tid.i182, -1
  %226 = icmp ult i32 %225, 63
  br i1 %226, label %lookup_desc.i184, label %skip_dtor.i183

lookup_desc.i184:                                 ; preds = %do_free.i180
  %idx.i185 = zext nneg i32 %tid.i182 to i64
  %slot.i186 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i185
  %desc.i187 = load ptr, ptr %slot.i186, align 8
  %227 = icmp eq ptr %desc.i187, null
  br i1 %227, label %skip_dtor.i183, label %read_dtor.i188

read_dtor.i188:                                   ; preds = %lookup_desc.i184
  %dtorp.i189 = getelementptr inbounds nuw i8, ptr %desc.i187, i64 16
  %dtor.i190 = load ptr, ptr %dtorp.i189, align 8
  %228 = icmp eq ptr %dtor.i190, null
  br i1 %228, label %skip_dtor.i183, label %call_dtor.i191

call_dtor.i191:                                   ; preds = %read_dtor.i188
  call void %dtor.i190(ptr nonnull %217)
  br label %skip_dtor.i183

skip_dtor.i183:                                   ; preds = %call_dtor.i191, %read_dtor.i188, %lookup_desc.i184, %do_free.i180
  call void @free(ptr %hdr.i177)
  br label %bucle_arc_release.exit192

bucle_arc_release.exit192:                        ; preds = %bucle_string_view_concat.exit175, %skip_dtor.i183
  %rc.i194 = load i64, ptr %hdr.i8, align 4
  %rc1.i195 = add i64 %rc.i194, -1
  store i64 %rc1.i195, ptr %hdr.i8, align 4
  %229 = icmp eq i64 %rc1.i195, 0
  br i1 %229, label %do_free.i196, label %bucle_arc_release.exit208

do_free.i196:                                     ; preds = %bucle_arc_release.exit192
  %tidp.i197 = getelementptr i8, ptr %18, i64 -8
  %tid.i198 = load i32, ptr %tidp.i197, align 4
  %230 = add i32 %tid.i198, -1
  %231 = icmp ult i32 %230, 63
  br i1 %231, label %lookup_desc.i200, label %skip_dtor.i199

lookup_desc.i200:                                 ; preds = %do_free.i196
  %idx.i201 = zext nneg i32 %tid.i198 to i64
  %slot.i202 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i201
  %desc.i203 = load ptr, ptr %slot.i202, align 8
  %232 = icmp eq ptr %desc.i203, null
  br i1 %232, label %skip_dtor.i199, label %read_dtor.i204

read_dtor.i204:                                   ; preds = %lookup_desc.i200
  %dtorp.i205 = getelementptr inbounds nuw i8, ptr %desc.i203, i64 16
  %dtor.i206 = load ptr, ptr %dtorp.i205, align 8
  %233 = icmp eq ptr %dtor.i206, null
  br i1 %233, label %skip_dtor.i199, label %call_dtor.i207

call_dtor.i207:                                   ; preds = %read_dtor.i204
  call void %dtor.i206(ptr nonnull %18)
  br label %skip_dtor.i199

skip_dtor.i199:                                   ; preds = %call_dtor.i207, %read_dtor.i204, %lookup_desc.i200, %do_free.i196
  call void @free(ptr %hdr.i8)
  br label %bucle_arc_release.exit208

bucle_arc_release.exit208:                        ; preds = %bucle_arc_release.exit192, %skip_dtor.i199
  ret i32 0
}

; Function Attrs: nofree nounwind
define void @write_bool(i1 %0) local_unnamed_addr #0 {
entry:
  %1 = select i1 %0, ptr @.str.true, ptr @.str.false
  %2 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.bool, ptr nonnull %1)
  ret void
}

; Function Attrs: nofree nounwind
define void @write_newline() local_unnamed_addr #0 {
entry:
  %putchar = tail call i32 @putchar(i32 10)
  ret void
}

; Function Attrs: nofree nounwind
define void @write_i64(i64 %0) local_unnamed_addr #0 {
entry:
  %1 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %0)
  ret void
}

define void @bucle_arc_release(ptr %0) local_unnamed_addr {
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

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define ptr @bucle_arc_retain(ptr returned captures(address_is_null, ret: address, provenance) %0) local_unnamed_addr #1 {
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
define internal void @pascal_string_arc_destructor(ptr noundef readonly captures(none) %0) #2 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !16
  tail call void @free(ptr noundef %3)
  ret void
}

; Function Attrs: mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local void @free(ptr allocptr noundef captures(none)) local_unnamed_addr #3

; Function Attrs: nofree nounwind uwtable
define dso_local void @pascal_strings_init() local_unnamed_addr #4 {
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

; Function Attrs: nofree nounwind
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
define internal fastcc nonnull ptr @pascal_string_alloc(i64 noundef %0) unnamed_addr #4 {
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #18
  unreachable

18:                                               ; preds = %bucle_arc_alloc.exit
  store i64 0, ptr %payload.i, align 8, !tbaa !22
  %19 = getelementptr i8, ptr %hdr.i, i64 24
  store i64 %0, ptr %19, align 8, !tbaa !23
  %20 = add i64 %0, 1
  %21 = icmp slt i64 %20, 0
  br i1 %21, label %22, label %23

22:                                               ; preds = %18
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str, i64 noundef %20) #18
  unreachable

23:                                               ; preds = %18
  %24 = tail call i64 @llvm.umax.i64(i64 %20, i64 1)
  %25 = tail call ptr @malloc(i64 noundef %24) #19
  %26 = icmp eq ptr %25, null
  br i1 %26, label %27, label %28

27:                                               ; preds = %23
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #18
  unreachable

28:                                               ; preds = %23
  %29 = getelementptr i8, ptr %hdr.i, i64 32
  store ptr %25, ptr %29, align 8, !tbaa !16
  store i8 0, ptr %25, align 1, !tbaa !21
  ret ptr %payload.i
}

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem0: none, target_mem1: none)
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
  %8 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef %7) #18
  ret void
}

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #5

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
define internal fastcc void @bucle_fixed_string_capacity_error(i64 noundef %0, i64 noundef %1) unnamed_addr #14 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef nonnull @.str.2.13) #18
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %0) #18
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef nonnull @.str.3) #18
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %1) #18
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #20
  unreachable
}

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #15

; Function Attrs: nounwind uwtable
define dso_local noundef nonnull ptr @bucle_string_view_concat(ptr noundef readonly captures(none) %0, i64 noundef %1, ptr noundef readonly captures(none) %2, i64 noundef %3) local_unnamed_addr #16 {
  %5 = add i64 %3, %1
  %6 = add i64 %5, 1
  %7 = icmp slt i64 %6, 0
  br i1 %7, label %8, label %9

8:                                                ; preds = %4
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.11, i64 noundef %6) #18
  unreachable

9:                                                ; preds = %4
  %10 = tail call i64 @llvm.umax.i64(i64 %6, i64 1)
  %11 = tail call ptr @malloc(i64 noundef %10) #19
  %12 = icmp eq ptr %11, null
  br i1 %12, label %13, label %14

13:                                               ; preds = %9
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.11) #18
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

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i64 0, 2) i64 @bucle_string_view_equal(ptr noundef readonly captures(none) %0, i64 noundef %1, ptr noundef readonly captures(none) %2, i64 noundef %3) local_unnamed_addr #17 {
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
define dso_local i64 @bucle_string_view_pos(ptr noundef readonly captures(none) %0, i64 noundef %1, ptr noundef %2, i64 noundef %3) local_unnamed_addr #17 {
  %5 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %2, ptr noundef nonnull dereferenceable(1) %0) #18
  %6 = icmp eq ptr %5, null
  %7 = ptrtoint ptr %5 to i64
  %8 = ptrtoint ptr %2 to i64
  %reass.sub = sub i64 %7, %8
  %9 = add i64 %reass.sub, 1
  %10 = select i1 %6, i64 0, i64 %9
  ret i64 %10
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #14 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef nonnull @.str.26) #18
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef %0) #18
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.37)
  tail call void @exit(i32 noundef 1) #20
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #14 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef nonnull @.str.2.28) #18
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef %0) #18
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef nonnull @.str.3.29) #18
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %1) #18
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.38)
  tail call void @exit(i32 noundef 1) #20
  unreachable
}

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #0

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #0

attributes #0 = { nofree nounwind }
attributes #1 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #3 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #4 = { nofree nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #5 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #6 = { mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem0: none, target_mem1: none) "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #7 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #8 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #9 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #10 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #11 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: read) "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #12 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #13 = { mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #14 = { cold nofree noreturn nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #15 = { nofree noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #16 = { nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #17 = { mustprogress nofree norecurse nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #18 = { nounwind }
attributes #19 = { allocsize(0) }
attributes #20 = { cold noreturn nounwind }

!llvm.dbg.cu = !{!0, !2, !4}
!llvm.ident = !{!6}
!llvm.errno.tbaa = !{!7}
!llvm.module.flags = !{!11, !12, !13, !14, !15}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "<repo>/languages/pascalli/runtime/pascalli_string_rt.c", directory: "<build>")
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "<repo>/src/compiler/backend/runtime/fragments/bucle_string_rt.c", directory: "<build>")
!4 = distinct !DICompileUnit(language: DW_LANG_C11, file: !5, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!5 = !DIFile(filename: "<repo>/src/compiler/backend/runtime/fragments/bucle_oom_rt.c", directory: "<build>")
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
