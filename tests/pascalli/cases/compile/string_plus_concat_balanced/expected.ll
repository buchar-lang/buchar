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
@.str.2.34 = private unnamed_addr constant [17 x i8] c"runtime error: '\00", align 1
@.str.3.35 = private unnamed_addr constant [15 x i8] c"' cannot hold \00", align 1
@.str.5.37 = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@.fmt.i64 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat
@.bucle_arc_site = private unnamed_addr constant [18 x i8] c"ARC type registry\00", align 1
@str = private unnamed_addr constant [2 x i8] c")\00", align 1
@str.43 = private unnamed_addr constant [2 x i8] c"'\00", align 1
@str.44 = private unnamed_addr constant [10 x i8] c" elements\00", align 1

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
  %6 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 2)
  %7 = getelementptr inbounds nuw i8, ptr %6, i64 16
  %8 = load ptr, ptr %7, align 8, !tbaa !16
  store i16 25185, ptr %8, align 1
  %9 = load ptr, ptr %7, align 8, !tbaa !16
  %10 = getelementptr inbounds nuw i8, ptr %9, i64 2
  store i8 0, ptr %10, align 1, !tbaa !21
  store i64 2, ptr %6, align 8, !tbaa !22
  %11 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 2)
  %12 = getelementptr inbounds nuw i8, ptr %11, i64 16
  %13 = load ptr, ptr %12, align 8, !tbaa !16
  store i16 25699, ptr %13, align 1
  %14 = load ptr, ptr %12, align 8, !tbaa !16
  %15 = getelementptr inbounds nuw i8, ptr %14, i64 2
  store i8 0, ptr %15, align 1, !tbaa !21
  store i64 2, ptr %11, align 8, !tbaa !22
  %16 = load i64, ptr %6, align 8, !tbaa !22
  %17 = add i64 %16, 2
  %18 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %17)
  %19 = getelementptr inbounds nuw i8, ptr %18, i64 16
  %20 = load ptr, ptr %19, align 8, !tbaa !16
  %21 = load ptr, ptr %7, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %20, ptr align 1 %21, i64 %16, i1 false)
  %22 = load ptr, ptr %19, align 8, !tbaa !16
  %23 = load ptr, ptr %12, align 8, !tbaa !16
  %24 = getelementptr inbounds i8, ptr %22, i64 %16
  %25 = load i16, ptr %23, align 1
  store i16 %25, ptr %24, align 1
  %26 = load ptr, ptr %19, align 8, !tbaa !16
  %27 = getelementptr inbounds i8, ptr %26, i64 %17
  store i8 0, ptr %27, align 1, !tbaa !21
  store i64 %17, ptr %18, align 8, !tbaa !22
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
  tail call void @free(ptr %hdr.i1)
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
  tail call void @free(ptr %hdr.i)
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
  tail call void @free(ptr %hdr.i21)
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
  tail call void @free(ptr %hdr.i38)
  br label %bucle_arc_release.exit53

bucle_arc_release.exit53:                         ; preds = %bucle_arc_release.exit36, %skip_dtor.i44
  %51 = load ptr, ptr @__bucle.src.1.s, align 8
  %52 = icmp eq ptr %51, null
  br i1 %52, label %write_cstr.exit, label %53

53:                                               ; preds = %bucle_arc_release.exit53
  %54 = getelementptr inbounds nuw i8, ptr %51, i64 16
  %55 = load ptr, ptr %54, align 8, !tbaa !16
  br label %write_cstr.exit

write_cstr.exit:                                  ; preds = %bucle_arc_release.exit53, %53
  %56 = phi ptr [ %55, %53 ], [ @kPascalEmptyStringData, %bucle_arc_release.exit53 ]
  %57 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.37, ptr noundef %56) #22
  %putchar.i = tail call i32 @putchar(i32 10)
  %58 = load ptr, ptr @__bucle.src.1.s, align 8
  %59 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %60 = getelementptr inbounds nuw i8, ptr %59, i64 16
  %61 = load ptr, ptr %60, align 8, !tbaa !16
  store i8 45, ptr %61, align 1
  %62 = load ptr, ptr %60, align 8, !tbaa !16
  %63 = getelementptr inbounds nuw i8, ptr %62, i64 1
  store i8 0, ptr %63, align 1, !tbaa !21
  store i64 1, ptr %59, align 8, !tbaa !22
  %64 = icmp eq ptr %58, null
  br i1 %64, label %.thread, label %66

.thread:                                          ; preds = %write_cstr.exit
  %65 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  br label %pascal_string_concat.exit

66:                                               ; preds = %write_cstr.exit
  %67 = load i64, ptr %58, align 8, !tbaa !22
  %68 = add i64 %67, 1
  %69 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %68)
  %70 = getelementptr inbounds nuw i8, ptr %58, i64 16
  %71 = load ptr, ptr %70, align 8, !tbaa !16
  br label %pascal_string_concat.exit

pascal_string_concat.exit:                        ; preds = %.thread, %66
  %72 = phi ptr [ %69, %66 ], [ %65, %.thread ]
  %73 = phi i64 [ %68, %66 ], [ 1, %.thread ]
  %74 = phi i64 [ %67, %66 ], [ 0, %.thread ]
  %75 = phi ptr [ %71, %66 ], [ @kPascalEmptyStringData, %.thread ]
  %76 = getelementptr inbounds nuw i8, ptr %72, i64 16
  %77 = load ptr, ptr %76, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %77, ptr align 1 %75, i64 %74, i1 false)
  %78 = load ptr, ptr %76, align 8, !tbaa !16
  %79 = load ptr, ptr %60, align 8, !tbaa !16
  %80 = getelementptr inbounds i8, ptr %78, i64 %74
  %81 = load i8, ptr %79, align 1
  store i8 %81, ptr %80, align 1
  %82 = load ptr, ptr %76, align 8, !tbaa !16
  %83 = getelementptr inbounds i8, ptr %82, i64 %73
  store i8 0, ptr %83, align 1, !tbaa !21
  store i64 %73, ptr %72, align 8, !tbaa !22
  %84 = load ptr, ptr @__bucle.src.1.s, align 8
  %85 = icmp eq ptr %84, null
  br i1 %85, label %88, label %86

86:                                               ; preds = %pascal_string_concat.exit
  %87 = load i64, ptr %84, align 8, !tbaa !22
  br label %88

88:                                               ; preds = %86, %pascal_string_concat.exit
  %89 = phi i64 [ %87, %86 ], [ 0, %pascal_string_concat.exit ]
  %90 = add i64 %89, %73
  %91 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %90)
  %92 = getelementptr inbounds nuw i8, ptr %91, i64 16
  %93 = load ptr, ptr %92, align 8, !tbaa !16
  %94 = load ptr, ptr %76, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %93, ptr align 1 %94, i64 %73, i1 false)
  %95 = load ptr, ptr %92, align 8, !tbaa !16
  br i1 %85, label %pascal_string_concat.exit54, label %96

96:                                               ; preds = %88
  %97 = getelementptr inbounds nuw i8, ptr %84, i64 16
  %98 = load ptr, ptr %97, align 8, !tbaa !16
  br label %pascal_string_concat.exit54

pascal_string_concat.exit54:                      ; preds = %88, %96
  %99 = phi ptr [ %98, %96 ], [ @kPascalEmptyStringData, %88 ]
  %100 = getelementptr inbounds i8, ptr %95, i64 %73
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %100, ptr align 1 %99, i64 %89, i1 false)
  %101 = load ptr, ptr %92, align 8, !tbaa !16
  %102 = getelementptr inbounds i8, ptr %101, i64 %90
  store i8 0, ptr %102, align 1, !tbaa !21
  store i64 %90, ptr %91, align 8, !tbaa !22
  %103 = load ptr, ptr %92, align 8, !tbaa !16
  %104 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.37, ptr noundef %103) #22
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
  tail call void @free(ptr %hdr.i57)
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
  tail call void @free(ptr %hdr.i74)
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
  tail call void @free(ptr %hdr.i91)
  br label %bucle_arc_release.exit106

bucle_arc_release.exit106:                        ; preds = %bucle_arc_release.exit89, %skip_dtor.i97
  store i64 120, ptr @__bucle.src.1.c, align 8
  store i64 121, ptr @__bucle.src.1.d, align 8
  %120 = tail call dereferenceable_or_null(3) ptr @malloc(i64 noundef 3) #23
  %121 = icmp eq ptr %120, null
  br i1 %121, label %122, label %bucle_string_view_concat.exit

122:                                              ; preds = %bucle_arc_release.exit106
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.17) #22
  unreachable

bucle_string_view_concat.exit:                    ; preds = %bucle_arc_release.exit106
  store i8 120, ptr %120, align 1
  %123 = getelementptr inbounds nuw i8, ptr %120, i64 1
  store i8 121, ptr %123, align 1
  %124 = getelementptr inbounds nuw i8, ptr %120, i64 2
  store i8 0, ptr %124, align 1, !tbaa !21
  %125 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 2)
  %126 = getelementptr inbounds nuw i8, ptr %125, i64 16
  %127 = load ptr, ptr %126, align 8, !tbaa !16
  %128 = load i16, ptr %120, align 1
  store i16 %128, ptr %127, align 1
  %129 = load ptr, ptr %126, align 8, !tbaa !16
  %130 = getelementptr inbounds nuw i8, ptr %129, i64 2
  store i8 0, ptr %130, align 1, !tbaa !21
  store i64 2, ptr %125, align 8, !tbaa !22
  tail call void @free(ptr noundef nonnull %120)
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
  tail call void @free(ptr %hdr.i110)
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
  tail call void @free(ptr %hdr.i107)
  br label %bucle_arc_release.exit142

bucle_arc_release.exit142:                        ; preds = %bucle_arc_release.exit125, %skip_dtor.i133
  %144 = load ptr, ptr @__bucle.src.1.t, align 8
  %145 = icmp eq ptr %144, null
  br i1 %145, label %write_cstr.exit143, label %146

146:                                              ; preds = %bucle_arc_release.exit142
  %147 = getelementptr inbounds nuw i8, ptr %144, i64 16
  %148 = load ptr, ptr %147, align 8, !tbaa !16
  br label %write_cstr.exit143

write_cstr.exit143:                               ; preds = %bucle_arc_release.exit142, %146
  %149 = phi ptr [ %148, %146 ], [ @kPascalEmptyStringData, %bucle_arc_release.exit142 ]
  %150 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.37, ptr noundef %149) #22
  %151 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %152 = getelementptr inbounds nuw i8, ptr %151, i64 16
  %153 = load ptr, ptr %152, align 8, !tbaa !16
  store i8 32, ptr %153, align 1
  %154 = load ptr, ptr %152, align 8, !tbaa !16
  %155 = getelementptr inbounds nuw i8, ptr %154, i64 1
  store i8 0, ptr %155, align 1, !tbaa !21
  store i64 1, ptr %151, align 8, !tbaa !22
  %156 = load ptr, ptr %152, align 8, !tbaa !16
  %157 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.37, ptr noundef %156) #22
  %158 = load ptr, ptr @__bucle.src.1.t, align 8
  %159 = icmp eq ptr %158, null
  br i1 %159, label %pascal_string_length.exit, label %160

160:                                              ; preds = %write_cstr.exit143
  %161 = load i64, ptr %158, align 8, !tbaa !22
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
  tail call void @free(ptr %hdr.i146)
  br label %bucle_arc_release.exit161

bucle_arc_release.exit161:                        ; preds = %pascal_string_length.exit, %skip_dtor.i152
  %169 = load ptr, ptr @__bucle.src.1.s, align 8
  %170 = load i64, ptr @__bucle.src.1.c, align 8
  %171 = trunc i64 %170 to i8
  %172 = icmp eq ptr %169, null
  br i1 %172, label %bucle_string_arc_length.exit.thread, label %bucle_string_arc_length.exit

bucle_string_arc_length.exit:                     ; preds = %bucle_arc_release.exit161
  %173 = getelementptr inbounds nuw i8, ptr %169, i64 16
  %174 = load ptr, ptr %173, align 8, !tbaa !16
  %175 = load i64, ptr %169, align 8, !tbaa !22
  %176 = add nsw i64 %175, 1
  %177 = add i64 %175, 2
  %178 = icmp slt i64 %177, 0
  br i1 %178, label %179, label %bucle_string_arc_length.exit.thread

179:                                              ; preds = %bucle_string_arc_length.exit
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.17, i64 noundef %177) #22
  unreachable

bucle_string_arc_length.exit.thread:              ; preds = %bucle_arc_release.exit161, %bucle_string_arc_length.exit
  %180 = phi i64 [ %177, %bucle_string_arc_length.exit ], [ 2, %bucle_arc_release.exit161 ]
  %181 = phi i64 [ %176, %bucle_string_arc_length.exit ], [ 1, %bucle_arc_release.exit161 ]
  %182 = phi i64 [ %175, %bucle_string_arc_length.exit ], [ 0, %bucle_arc_release.exit161 ]
  %183 = phi ptr [ %174, %bucle_string_arc_length.exit ], [ @kPascalEmptyStringData, %bucle_arc_release.exit161 ]
  %184 = tail call i64 @llvm.umax.i64(i64 %180, i64 1)
  %185 = tail call ptr @malloc(i64 noundef %184) #23
  %186 = icmp eq ptr %185, null
  br i1 %186, label %187, label %bucle_string_view_concat.exit162

187:                                              ; preds = %bucle_string_arc_length.exit.thread
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.17) #22
  unreachable

bucle_string_view_concat.exit162:                 ; preds = %bucle_string_arc_length.exit.thread
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %185, ptr readonly align 1 %183, i64 %182, i1 false)
  %188 = getelementptr inbounds i8, ptr %185, i64 %182
  store i8 %171, ptr %188, align 1
  %189 = getelementptr inbounds i8, ptr %185, i64 %181
  store i8 0, ptr %189, align 1, !tbaa !21
  %190 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %181)
  %191 = getelementptr inbounds nuw i8, ptr %190, i64 16
  %192 = load ptr, ptr %191, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %192, ptr nonnull readonly align 1 %185, i64 %181, i1 false)
  %193 = load ptr, ptr %191, align 8, !tbaa !16
  %194 = getelementptr inbounds i8, ptr %193, i64 %181
  store i8 0, ptr %194, align 1, !tbaa !21
  store i64 %181, ptr %190, align 8, !tbaa !22
  tail call void @free(ptr noundef nonnull %185)
  %195 = load ptr, ptr %191, align 8, !tbaa !16
  %196 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.37, ptr noundef %195) #22
  %197 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %198 = getelementptr inbounds nuw i8, ptr %197, i64 16
  %199 = load ptr, ptr %198, align 8, !tbaa !16
  store i8 32, ptr %199, align 1
  %200 = load ptr, ptr %198, align 8, !tbaa !16
  %201 = getelementptr inbounds nuw i8, ptr %200, i64 1
  store i8 0, ptr %201, align 1, !tbaa !21
  store i64 1, ptr %197, align 8, !tbaa !22
  %202 = load ptr, ptr %198, align 8, !tbaa !16
  %203 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.37, ptr noundef %202) #22
  %204 = load i64, ptr @__bucle.src.1.d, align 8
  %205 = load ptr, ptr @__bucle.src.1.s, align 8
  %206 = trunc i64 %204 to i8
  %207 = icmp eq ptr %205, null
  br i1 %207, label %bucle_string_arc_length.exit164.thread, label %bucle_string_arc_length.exit164

bucle_string_arc_length.exit164:                  ; preds = %bucle_string_view_concat.exit162
  %208 = getelementptr inbounds nuw i8, ptr %205, i64 16
  %209 = load ptr, ptr %208, align 8, !tbaa !16
  %210 = load i64, ptr %205, align 8, !tbaa !22
  %211 = add nsw i64 %210, 1
  %212 = add i64 %210, 2
  %213 = icmp slt i64 %212, 0
  br i1 %213, label %214, label %bucle_string_arc_length.exit164.thread

214:                                              ; preds = %bucle_string_arc_length.exit164
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.17, i64 noundef %212) #22
  unreachable

bucle_string_arc_length.exit164.thread:           ; preds = %bucle_string_view_concat.exit162, %bucle_string_arc_length.exit164
  %215 = phi i64 [ %212, %bucle_string_arc_length.exit164 ], [ 2, %bucle_string_view_concat.exit162 ]
  %216 = phi i64 [ %211, %bucle_string_arc_length.exit164 ], [ 1, %bucle_string_view_concat.exit162 ]
  %217 = phi i64 [ %210, %bucle_string_arc_length.exit164 ], [ 0, %bucle_string_view_concat.exit162 ]
  %218 = phi ptr [ %209, %bucle_string_arc_length.exit164 ], [ @kPascalEmptyStringData, %bucle_string_view_concat.exit162 ]
  %219 = tail call i64 @llvm.umax.i64(i64 %215, i64 1)
  %220 = tail call ptr @malloc(i64 noundef %219) #23
  %221 = icmp eq ptr %220, null
  br i1 %221, label %222, label %223

222:                                              ; preds = %bucle_string_arc_length.exit164.thread
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.17) #22
  unreachable

223:                                              ; preds = %bucle_string_arc_length.exit164.thread
  store i8 %206, ptr %220, align 1
  %224 = getelementptr inbounds nuw i8, ptr %220, i64 1
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %224, ptr readonly align 1 %218, i64 %217, i1 false)
  %225 = getelementptr inbounds i8, ptr %220, i64 %216
  store i8 0, ptr %225, align 1, !tbaa !21
  %226 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %216)
  %227 = getelementptr inbounds nuw i8, ptr %226, i64 16
  %228 = load ptr, ptr %227, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %228, ptr nonnull readonly align 1 %220, i64 %216, i1 false)
  %229 = load ptr, ptr %227, align 8, !tbaa !16
  %230 = getelementptr inbounds i8, ptr %229, i64 %216
  store i8 0, ptr %230, align 1, !tbaa !21
  store i64 %216, ptr %226, align 8, !tbaa !22
  tail call void @free(ptr noundef nonnull %220)
  %231 = load ptr, ptr %227, align 8, !tbaa !16
  %232 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.37, ptr noundef %231) #22
  %233 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %234 = getelementptr inbounds nuw i8, ptr %233, i64 16
  %235 = load ptr, ptr %234, align 8, !tbaa !16
  store i8 32, ptr %235, align 1
  %236 = load ptr, ptr %234, align 8, !tbaa !16
  %237 = getelementptr inbounds nuw i8, ptr %236, i64 1
  store i8 0, ptr %237, align 1, !tbaa !21
  store i64 1, ptr %233, align 8, !tbaa !22
  %238 = load ptr, ptr %234, align 8, !tbaa !16
  %239 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.37, ptr noundef %238) #22
  %240 = load i64, ptr @__bucle.src.1.c, align 8
  %241 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %242 = getelementptr inbounds nuw i8, ptr %241, i64 16
  %243 = load ptr, ptr %242, align 8, !tbaa !16
  store i8 122, ptr %243, align 1
  %244 = load ptr, ptr %242, align 8, !tbaa !16
  %245 = getelementptr inbounds nuw i8, ptr %244, i64 1
  store i8 0, ptr %245, align 1, !tbaa !21
  store i64 1, ptr %241, align 8, !tbaa !22
  %246 = load ptr, ptr %242, align 8, !tbaa !16
  %247 = tail call dereferenceable_or_null(3) ptr @malloc(i64 noundef 3) #23
  %248 = icmp eq ptr %247, null
  br i1 %248, label %249, label %250

249:                                              ; preds = %223
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.17) #22
  unreachable

250:                                              ; preds = %223
  %251 = trunc i64 %240 to i8
  store i8 %251, ptr %247, align 1
  %252 = getelementptr inbounds nuw i8, ptr %247, i64 1
  %253 = load i8, ptr %246, align 1
  store i8 %253, ptr %252, align 1
  %254 = getelementptr inbounds nuw i8, ptr %247, i64 2
  store i8 0, ptr %254, align 1, !tbaa !21
  %255 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 2)
  %256 = getelementptr inbounds nuw i8, ptr %255, i64 16
  %257 = load ptr, ptr %256, align 8, !tbaa !16
  %258 = load i16, ptr %247, align 1
  store i16 %258, ptr %257, align 1
  %259 = load ptr, ptr %256, align 8, !tbaa !16
  %260 = getelementptr inbounds nuw i8, ptr %259, i64 2
  store i8 0, ptr %260, align 1, !tbaa !21
  store i64 2, ptr %255, align 8, !tbaa !22
  tail call void @free(ptr noundef nonnull %247)
  %261 = load i64, ptr @__bucle.src.1.d, align 8
  %262 = load ptr, ptr %256, align 8, !tbaa !16
  %263 = tail call dereferenceable_or_null(4) ptr @malloc(i64 noundef 4) #23
  %264 = icmp eq ptr %263, null
  br i1 %264, label %265, label %bucle_string_view_concat.exit167

265:                                              ; preds = %250
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.17) #22
  unreachable

bucle_string_view_concat.exit167:                 ; preds = %250
  %266 = trunc i64 %261 to i8
  %267 = load i16, ptr %262, align 1
  store i16 %267, ptr %263, align 1
  %268 = getelementptr inbounds nuw i8, ptr %263, i64 2
  store i8 %266, ptr %268, align 1
  %269 = getelementptr inbounds nuw i8, ptr %263, i64 3
  store i8 0, ptr %269, align 1, !tbaa !21
  %270 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 3)
  %271 = getelementptr inbounds nuw i8, ptr %270, i64 16
  %272 = load ptr, ptr %271, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(3) %272, ptr noundef nonnull readonly align 1 dereferenceable(3) %263, i64 3, i1 false)
  %273 = load ptr, ptr %271, align 8, !tbaa !16
  %274 = getelementptr inbounds nuw i8, ptr %273, i64 3
  store i8 0, ptr %274, align 1, !tbaa !21
  store i64 3, ptr %270, align 8, !tbaa !22
  tail call void @free(ptr noundef nonnull %263)
  %275 = load ptr, ptr %271, align 8, !tbaa !16
  %276 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.37, ptr noundef %275) #22
  %putchar.i168 = tail call i32 @putchar(i32 10)
  %hdr.i170 = getelementptr i8, ptr %270, i64 -16
  %rc.i171 = load i64, ptr %hdr.i170, align 8
  %rc1.i172 = add i64 %rc.i171, -1
  store i64 %rc1.i172, ptr %hdr.i170, align 8
  %277 = icmp eq i64 %rc1.i172, 0
  br i1 %277, label %do_free.i173, label %bucle_arc_release.exit185

do_free.i173:                                     ; preds = %bucle_string_view_concat.exit167
  %tidp.i174 = getelementptr i8, ptr %270, i64 -8
  %tid.i175 = load i32, ptr %tidp.i174, align 4
  %278 = add i32 %tid.i175, -1
  %279 = icmp ult i32 %278, 63
  br i1 %279, label %lookup_desc.i177, label %skip_dtor.i176

lookup_desc.i177:                                 ; preds = %do_free.i173
  %idx.i178 = zext nneg i32 %tid.i175 to i64
  %slot.i179 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i178
  %desc.i180 = load ptr, ptr %slot.i179, align 8
  %280 = icmp eq ptr %desc.i180, null
  br i1 %280, label %skip_dtor.i176, label %read_dtor.i181

read_dtor.i181:                                   ; preds = %lookup_desc.i177
  %dtorp.i182 = getelementptr inbounds nuw i8, ptr %desc.i180, i64 16
  %dtor.i183 = load ptr, ptr %dtorp.i182, align 8
  %281 = icmp eq ptr %dtor.i183, null
  br i1 %281, label %skip_dtor.i176, label %call_dtor.i184

call_dtor.i184:                                   ; preds = %read_dtor.i181
  tail call void %dtor.i183(ptr nonnull %270)
  br label %skip_dtor.i176

skip_dtor.i176:                                   ; preds = %call_dtor.i184, %read_dtor.i181, %lookup_desc.i177, %do_free.i173
  tail call void @free(ptr %hdr.i170)
  br label %bucle_arc_release.exit185

bucle_arc_release.exit185:                        ; preds = %bucle_string_view_concat.exit167, %skip_dtor.i176
  %hdr.i187 = getelementptr i8, ptr %255, i64 -16
  %rc.i188 = load i64, ptr %hdr.i187, align 4
  %rc1.i189 = add i64 %rc.i188, -1
  store i64 %rc1.i189, ptr %hdr.i187, align 4
  %282 = icmp eq i64 %rc1.i189, 0
  br i1 %282, label %do_free.i190, label %bucle_arc_release.exit202

do_free.i190:                                     ; preds = %bucle_arc_release.exit185
  %tidp.i191 = getelementptr i8, ptr %255, i64 -8
  %tid.i192 = load i32, ptr %tidp.i191, align 4
  %283 = add i32 %tid.i192, -1
  %284 = icmp ult i32 %283, 63
  br i1 %284, label %lookup_desc.i194, label %skip_dtor.i193

lookup_desc.i194:                                 ; preds = %do_free.i190
  %idx.i195 = zext nneg i32 %tid.i192 to i64
  %slot.i196 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i195
  %desc.i197 = load ptr, ptr %slot.i196, align 8
  %285 = icmp eq ptr %desc.i197, null
  br i1 %285, label %skip_dtor.i193, label %read_dtor.i198

read_dtor.i198:                                   ; preds = %lookup_desc.i194
  %dtorp.i199 = getelementptr inbounds nuw i8, ptr %desc.i197, i64 16
  %dtor.i200 = load ptr, ptr %dtorp.i199, align 8
  %286 = icmp eq ptr %dtor.i200, null
  br i1 %286, label %skip_dtor.i193, label %call_dtor.i201

call_dtor.i201:                                   ; preds = %read_dtor.i198
  tail call void %dtor.i200(ptr nonnull %255)
  br label %skip_dtor.i193

skip_dtor.i193:                                   ; preds = %call_dtor.i201, %read_dtor.i198, %lookup_desc.i194, %do_free.i190
  tail call void @free(ptr %hdr.i187)
  br label %bucle_arc_release.exit202

bucle_arc_release.exit202:                        ; preds = %bucle_arc_release.exit185, %skip_dtor.i193
  %hdr.i204 = getelementptr i8, ptr %241, i64 -16
  %rc.i205 = load i64, ptr %hdr.i204, align 4
  %rc1.i206 = add i64 %rc.i205, -1
  store i64 %rc1.i206, ptr %hdr.i204, align 4
  %287 = icmp eq i64 %rc1.i206, 0
  br i1 %287, label %do_free.i207, label %bucle_arc_release.exit219

do_free.i207:                                     ; preds = %bucle_arc_release.exit202
  %tidp.i208 = getelementptr i8, ptr %241, i64 -8
  %tid.i209 = load i32, ptr %tidp.i208, align 4
  %288 = add i32 %tid.i209, -1
  %289 = icmp ult i32 %288, 63
  br i1 %289, label %lookup_desc.i211, label %skip_dtor.i210

lookup_desc.i211:                                 ; preds = %do_free.i207
  %idx.i212 = zext nneg i32 %tid.i209 to i64
  %slot.i213 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i212
  %desc.i214 = load ptr, ptr %slot.i213, align 8
  %290 = icmp eq ptr %desc.i214, null
  br i1 %290, label %skip_dtor.i210, label %read_dtor.i215

read_dtor.i215:                                   ; preds = %lookup_desc.i211
  %dtorp.i216 = getelementptr inbounds nuw i8, ptr %desc.i214, i64 16
  %dtor.i217 = load ptr, ptr %dtorp.i216, align 8
  %291 = icmp eq ptr %dtor.i217, null
  br i1 %291, label %skip_dtor.i210, label %call_dtor.i218

call_dtor.i218:                                   ; preds = %read_dtor.i215
  tail call void %dtor.i217(ptr nonnull %241)
  br label %skip_dtor.i210

skip_dtor.i210:                                   ; preds = %call_dtor.i218, %read_dtor.i215, %lookup_desc.i211, %do_free.i207
  tail call void @free(ptr %hdr.i204)
  br label %bucle_arc_release.exit219

bucle_arc_release.exit219:                        ; preds = %bucle_arc_release.exit202, %skip_dtor.i210
  %hdr.i221 = getelementptr i8, ptr %233, i64 -16
  %rc.i222 = load i64, ptr %hdr.i221, align 4
  %rc1.i223 = add i64 %rc.i222, -1
  store i64 %rc1.i223, ptr %hdr.i221, align 4
  %292 = icmp eq i64 %rc1.i223, 0
  br i1 %292, label %do_free.i224, label %bucle_arc_release.exit236

do_free.i224:                                     ; preds = %bucle_arc_release.exit219
  %tidp.i225 = getelementptr i8, ptr %233, i64 -8
  %tid.i226 = load i32, ptr %tidp.i225, align 4
  %293 = add i32 %tid.i226, -1
  %294 = icmp ult i32 %293, 63
  br i1 %294, label %lookup_desc.i228, label %skip_dtor.i227

lookup_desc.i228:                                 ; preds = %do_free.i224
  %idx.i229 = zext nneg i32 %tid.i226 to i64
  %slot.i230 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i229
  %desc.i231 = load ptr, ptr %slot.i230, align 8
  %295 = icmp eq ptr %desc.i231, null
  br i1 %295, label %skip_dtor.i227, label %read_dtor.i232

read_dtor.i232:                                   ; preds = %lookup_desc.i228
  %dtorp.i233 = getelementptr inbounds nuw i8, ptr %desc.i231, i64 16
  %dtor.i234 = load ptr, ptr %dtorp.i233, align 8
  %296 = icmp eq ptr %dtor.i234, null
  br i1 %296, label %skip_dtor.i227, label %call_dtor.i235

call_dtor.i235:                                   ; preds = %read_dtor.i232
  tail call void %dtor.i234(ptr nonnull %233)
  br label %skip_dtor.i227

skip_dtor.i227:                                   ; preds = %call_dtor.i235, %read_dtor.i232, %lookup_desc.i228, %do_free.i224
  tail call void @free(ptr %hdr.i221)
  br label %bucle_arc_release.exit236

bucle_arc_release.exit236:                        ; preds = %bucle_arc_release.exit219, %skip_dtor.i227
  %hdr.i238 = getelementptr i8, ptr %226, i64 -16
  %rc.i239 = load i64, ptr %hdr.i238, align 4
  %rc1.i240 = add i64 %rc.i239, -1
  store i64 %rc1.i240, ptr %hdr.i238, align 4
  %297 = icmp eq i64 %rc1.i240, 0
  br i1 %297, label %do_free.i241, label %bucle_arc_release.exit253

do_free.i241:                                     ; preds = %bucle_arc_release.exit236
  %tidp.i242 = getelementptr i8, ptr %226, i64 -8
  %tid.i243 = load i32, ptr %tidp.i242, align 4
  %298 = add i32 %tid.i243, -1
  %299 = icmp ult i32 %298, 63
  br i1 %299, label %lookup_desc.i245, label %skip_dtor.i244

lookup_desc.i245:                                 ; preds = %do_free.i241
  %idx.i246 = zext nneg i32 %tid.i243 to i64
  %slot.i247 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i246
  %desc.i248 = load ptr, ptr %slot.i247, align 8
  %300 = icmp eq ptr %desc.i248, null
  br i1 %300, label %skip_dtor.i244, label %read_dtor.i249

read_dtor.i249:                                   ; preds = %lookup_desc.i245
  %dtorp.i250 = getelementptr inbounds nuw i8, ptr %desc.i248, i64 16
  %dtor.i251 = load ptr, ptr %dtorp.i250, align 8
  %301 = icmp eq ptr %dtor.i251, null
  br i1 %301, label %skip_dtor.i244, label %call_dtor.i252

call_dtor.i252:                                   ; preds = %read_dtor.i249
  tail call void %dtor.i251(ptr nonnull %226)
  br label %skip_dtor.i244

skip_dtor.i244:                                   ; preds = %call_dtor.i252, %read_dtor.i249, %lookup_desc.i245, %do_free.i241
  tail call void @free(ptr %hdr.i238)
  br label %bucle_arc_release.exit253

bucle_arc_release.exit253:                        ; preds = %bucle_arc_release.exit236, %skip_dtor.i244
  %hdr.i255 = getelementptr i8, ptr %197, i64 -16
  %rc.i256 = load i64, ptr %hdr.i255, align 4
  %rc1.i257 = add i64 %rc.i256, -1
  store i64 %rc1.i257, ptr %hdr.i255, align 4
  %302 = icmp eq i64 %rc1.i257, 0
  br i1 %302, label %do_free.i258, label %bucle_arc_release.exit270

do_free.i258:                                     ; preds = %bucle_arc_release.exit253
  %tidp.i259 = getelementptr i8, ptr %197, i64 -8
  %tid.i260 = load i32, ptr %tidp.i259, align 4
  %303 = add i32 %tid.i260, -1
  %304 = icmp ult i32 %303, 63
  br i1 %304, label %lookup_desc.i262, label %skip_dtor.i261

lookup_desc.i262:                                 ; preds = %do_free.i258
  %idx.i263 = zext nneg i32 %tid.i260 to i64
  %slot.i264 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i263
  %desc.i265 = load ptr, ptr %slot.i264, align 8
  %305 = icmp eq ptr %desc.i265, null
  br i1 %305, label %skip_dtor.i261, label %read_dtor.i266

read_dtor.i266:                                   ; preds = %lookup_desc.i262
  %dtorp.i267 = getelementptr inbounds nuw i8, ptr %desc.i265, i64 16
  %dtor.i268 = load ptr, ptr %dtorp.i267, align 8
  %306 = icmp eq ptr %dtor.i268, null
  br i1 %306, label %skip_dtor.i261, label %call_dtor.i269

call_dtor.i269:                                   ; preds = %read_dtor.i266
  tail call void %dtor.i268(ptr nonnull %197)
  br label %skip_dtor.i261

skip_dtor.i261:                                   ; preds = %call_dtor.i269, %read_dtor.i266, %lookup_desc.i262, %do_free.i258
  tail call void @free(ptr %hdr.i255)
  br label %bucle_arc_release.exit270

bucle_arc_release.exit270:                        ; preds = %bucle_arc_release.exit253, %skip_dtor.i261
  %hdr.i272 = getelementptr i8, ptr %190, i64 -16
  %rc.i273 = load i64, ptr %hdr.i272, align 4
  %rc1.i274 = add i64 %rc.i273, -1
  store i64 %rc1.i274, ptr %hdr.i272, align 4
  %307 = icmp eq i64 %rc1.i274, 0
  br i1 %307, label %do_free.i275, label %bucle_arc_release.exit287

do_free.i275:                                     ; preds = %bucle_arc_release.exit270
  %tidp.i276 = getelementptr i8, ptr %190, i64 -8
  %tid.i277 = load i32, ptr %tidp.i276, align 4
  %308 = add i32 %tid.i277, -1
  %309 = icmp ult i32 %308, 63
  br i1 %309, label %lookup_desc.i279, label %skip_dtor.i278

lookup_desc.i279:                                 ; preds = %do_free.i275
  %idx.i280 = zext nneg i32 %tid.i277 to i64
  %slot.i281 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i280
  %desc.i282 = load ptr, ptr %slot.i281, align 8
  %310 = icmp eq ptr %desc.i282, null
  br i1 %310, label %skip_dtor.i278, label %read_dtor.i283

read_dtor.i283:                                   ; preds = %lookup_desc.i279
  %dtorp.i284 = getelementptr inbounds nuw i8, ptr %desc.i282, i64 16
  %dtor.i285 = load ptr, ptr %dtorp.i284, align 8
  %311 = icmp eq ptr %dtor.i285, null
  br i1 %311, label %skip_dtor.i278, label %call_dtor.i286

call_dtor.i286:                                   ; preds = %read_dtor.i283
  tail call void %dtor.i285(ptr nonnull %190)
  br label %skip_dtor.i278

skip_dtor.i278:                                   ; preds = %call_dtor.i286, %read_dtor.i283, %lookup_desc.i279, %do_free.i275
  tail call void @free(ptr %hdr.i272)
  br label %bucle_arc_release.exit287

bucle_arc_release.exit287:                        ; preds = %bucle_arc_release.exit270, %skip_dtor.i278
  %312 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 2)
  %313 = getelementptr inbounds nuw i8, ptr %312, i64 16
  %314 = load ptr, ptr %313, align 8, !tbaa !16
  store i16 29040, ptr %314, align 1
  %315 = load ptr, ptr %313, align 8, !tbaa !16
  %316 = getelementptr inbounds nuw i8, ptr %315, i64 2
  store i8 0, ptr %316, align 1, !tbaa !21
  store i64 2, ptr %312, align 8, !tbaa !22
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(3) getelementptr inbounds nuw (i8, ptr @__bucle.src.1.f, i64 4), ptr noundef nonnull align 1 dereferenceable(3) @.str.lit.137, i64 3, i1 false)
  store i32 2, ptr @__bucle.src.1.f, align 8, !tbaa !7
  %hdr.i289 = getelementptr i8, ptr %312, i64 -16
  %rc.i290 = load i64, ptr %hdr.i289, align 8
  %rc1.i291 = add i64 %rc.i290, -1
  store i64 %rc1.i291, ptr %hdr.i289, align 8
  %317 = icmp eq i64 %rc1.i291, 0
  br i1 %317, label %do_free.i292, label %bucle_arc_release.exit304

do_free.i292:                                     ; preds = %bucle_arc_release.exit287
  %tidp.i293 = getelementptr i8, ptr %312, i64 -8
  %tid.i294 = load i32, ptr %tidp.i293, align 4
  %318 = add i32 %tid.i294, -1
  %319 = icmp ult i32 %318, 63
  br i1 %319, label %lookup_desc.i296, label %skip_dtor.i295

lookup_desc.i296:                                 ; preds = %do_free.i292
  %idx.i297 = zext nneg i32 %tid.i294 to i64
  %slot.i298 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i297
  %desc.i299 = load ptr, ptr %slot.i298, align 8
  %320 = icmp eq ptr %desc.i299, null
  br i1 %320, label %skip_dtor.i295, label %read_dtor.i300

read_dtor.i300:                                   ; preds = %lookup_desc.i296
  %dtorp.i301 = getelementptr inbounds nuw i8, ptr %desc.i299, i64 16
  %dtor.i302 = load ptr, ptr %dtorp.i301, align 8
  %321 = icmp eq ptr %dtor.i302, null
  br i1 %321, label %skip_dtor.i295, label %call_dtor.i303

call_dtor.i303:                                   ; preds = %read_dtor.i300
  tail call void %dtor.i302(ptr nonnull %312)
  br label %skip_dtor.i295

skip_dtor.i295:                                   ; preds = %call_dtor.i303, %read_dtor.i300, %lookup_desc.i296, %do_free.i292
  tail call void @free(ptr %hdr.i289)
  br label %bucle_arc_release.exit304

bucle_arc_release.exit304:                        ; preds = %bucle_arc_release.exit287, %skip_dtor.i295
  %322 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 2)
  %323 = getelementptr inbounds nuw i8, ptr %322, i64 16
  %324 = load ptr, ptr %323, align 8, !tbaa !16
  store i16 29554, ptr %324, align 1
  %325 = load ptr, ptr %323, align 8, !tbaa !16
  %326 = getelementptr inbounds nuw i8, ptr %325, i64 2
  store i8 0, ptr %326, align 1, !tbaa !21
  store i64 2, ptr %322, align 8, !tbaa !22
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(3) getelementptr inbounds nuw (i8, ptr @__bucle.src.1.g, i64 4), ptr noundef nonnull align 1 dereferenceable(3) @.str.lit.143, i64 3, i1 false)
  store i32 2, ptr @__bucle.src.1.g, align 8, !tbaa !7
  %hdr.i306 = getelementptr i8, ptr %322, i64 -16
  %rc.i307 = load i64, ptr %hdr.i306, align 8
  %rc1.i308 = add i64 %rc.i307, -1
  store i64 %rc1.i308, ptr %hdr.i306, align 8
  %327 = icmp eq i64 %rc1.i308, 0
  br i1 %327, label %do_free.i309, label %bucle_arc_release.exit321

do_free.i309:                                     ; preds = %bucle_arc_release.exit304
  %tidp.i310 = getelementptr i8, ptr %322, i64 -8
  %tid.i311 = load i32, ptr %tidp.i310, align 4
  %328 = add i32 %tid.i311, -1
  %329 = icmp ult i32 %328, 63
  br i1 %329, label %lookup_desc.i313, label %skip_dtor.i312

lookup_desc.i313:                                 ; preds = %do_free.i309
  %idx.i314 = zext nneg i32 %tid.i311 to i64
  %slot.i315 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i314
  %desc.i316 = load ptr, ptr %slot.i315, align 8
  %330 = icmp eq ptr %desc.i316, null
  br i1 %330, label %skip_dtor.i312, label %read_dtor.i317

read_dtor.i317:                                   ; preds = %lookup_desc.i313
  %dtorp.i318 = getelementptr inbounds nuw i8, ptr %desc.i316, i64 16
  %dtor.i319 = load ptr, ptr %dtorp.i318, align 8
  %331 = icmp eq ptr %dtor.i319, null
  br i1 %331, label %skip_dtor.i312, label %call_dtor.i320

call_dtor.i320:                                   ; preds = %read_dtor.i317
  tail call void %dtor.i319(ptr nonnull %322)
  br label %skip_dtor.i312

skip_dtor.i312:                                   ; preds = %call_dtor.i320, %read_dtor.i317, %lookup_desc.i313, %do_free.i309
  tail call void @free(ptr %hdr.i306)
  br label %bucle_arc_release.exit321

bucle_arc_release.exit321:                        ; preds = %bucle_arc_release.exit304, %skip_dtor.i312
  %332 = load i32, ptr @__bucle.src.1.f, align 8, !tbaa !7
  %333 = zext i32 %332 to i64
  %334 = load i32, ptr @__bucle.src.1.g, align 8, !tbaa !7
  %335 = zext i32 %334 to i64
  %336 = add nuw nsw i64 %335, %333
  %337 = add nuw nsw i64 %336, 1
  %338 = tail call ptr @malloc(i64 noundef %337) #23
  %339 = icmp eq ptr %338, null
  br i1 %339, label %340, label %bucle_string_view_concat.exit322

340:                                              ; preds = %bucle_arc_release.exit321
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.17) #22
  unreachable

bucle_string_view_concat.exit322:                 ; preds = %bucle_arc_release.exit321
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %338, ptr nonnull readonly align 4 getelementptr inbounds nuw (i8, ptr @__bucle.src.1.f, i64 4), i64 %333, i1 false)
  %341 = getelementptr inbounds nuw i8, ptr %338, i64 %333
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %341, ptr nonnull readonly align 4 getelementptr inbounds nuw (i8, ptr @__bucle.src.1.g, i64 4), i64 %335, i1 false)
  %342 = getelementptr inbounds nuw i8, ptr %338, i64 %336
  store i8 0, ptr %342, align 1, !tbaa !21
  %343 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %336)
  %344 = getelementptr inbounds nuw i8, ptr %343, i64 16
  %345 = load ptr, ptr %344, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %345, ptr nonnull readonly align 1 %338, i64 %336, i1 false)
  %346 = load ptr, ptr %344, align 8, !tbaa !16
  %347 = getelementptr inbounds nuw i8, ptr %346, i64 %336
  store i8 0, ptr %347, align 1, !tbaa !21
  store i64 %336, ptr %343, align 8, !tbaa !22
  tail call void @free(ptr noundef nonnull %338)
  %348 = load ptr, ptr %344, align 8, !tbaa !16
  %349 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.37, ptr noundef %348) #22
  %350 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %351 = getelementptr inbounds nuw i8, ptr %350, i64 16
  %352 = load ptr, ptr %351, align 8, !tbaa !16
  store i8 32, ptr %352, align 1
  %353 = load ptr, ptr %351, align 8, !tbaa !16
  %354 = getelementptr inbounds nuw i8, ptr %353, i64 1
  store i8 0, ptr %354, align 1, !tbaa !21
  store i64 1, ptr %350, align 8, !tbaa !22
  %355 = load ptr, ptr %351, align 8, !tbaa !16
  %356 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.37, ptr noundef %355) #22
  %357 = load ptr, ptr @__bucle.src.1.s, align 8
  %358 = load i32, ptr @__bucle.src.1.f, align 8, !tbaa !7
  %359 = zext i32 %358 to i64
  %360 = icmp eq ptr %357, null
  br i1 %360, label %bucle_string_arc_length.exit324, label %361

361:                                              ; preds = %bucle_string_view_concat.exit322
  %362 = getelementptr inbounds nuw i8, ptr %357, i64 16
  %363 = load ptr, ptr %362, align 8, !tbaa !16
  %364 = load i64, ptr %357, align 8, !tbaa !22
  br label %bucle_string_arc_length.exit324

bucle_string_arc_length.exit324:                  ; preds = %bucle_string_view_concat.exit322, %361
  %365 = phi ptr [ %363, %361 ], [ @kPascalEmptyStringData, %bucle_string_view_concat.exit322 ]
  %366 = phi i64 [ %364, %361 ], [ 0, %bucle_string_view_concat.exit322 ]
  %367 = add i64 %366, %359
  %368 = add i64 %367, 1
  %369 = icmp slt i64 %368, 0
  br i1 %369, label %370, label %371

370:                                              ; preds = %bucle_string_arc_length.exit324
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.17, i64 noundef %368) #22
  unreachable

371:                                              ; preds = %bucle_string_arc_length.exit324
  %372 = tail call i64 @llvm.umax.i64(i64 %368, i64 1)
  %373 = tail call ptr @malloc(i64 noundef %372) #23
  %374 = icmp eq ptr %373, null
  br i1 %374, label %375, label %bucle_string_view_concat.exit325

375:                                              ; preds = %371
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.17) #22
  unreachable

bucle_string_view_concat.exit325:                 ; preds = %371
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %373, ptr nonnull readonly align 4 getelementptr inbounds nuw (i8, ptr @__bucle.src.1.f, i64 4), i64 %359, i1 false)
  %376 = getelementptr inbounds nuw i8, ptr %373, i64 %359
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %376, ptr readonly align 1 %365, i64 %366, i1 false)
  %377 = getelementptr inbounds i8, ptr %373, i64 %367
  store i8 0, ptr %377, align 1, !tbaa !21
  %378 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %367)
  %379 = getelementptr inbounds nuw i8, ptr %378, i64 16
  %380 = load ptr, ptr %379, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %380, ptr nonnull readonly align 1 %373, i64 %367, i1 false)
  %381 = load ptr, ptr %379, align 8, !tbaa !16
  %382 = getelementptr inbounds i8, ptr %381, i64 %367
  store i8 0, ptr %382, align 1, !tbaa !21
  store i64 %367, ptr %378, align 8, !tbaa !22
  tail call void @free(ptr noundef nonnull %373)
  %383 = load ptr, ptr %379, align 8, !tbaa !16
  %384 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.37, ptr noundef %383) #22
  %385 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %386 = getelementptr inbounds nuw i8, ptr %385, i64 16
  %387 = load ptr, ptr %386, align 8, !tbaa !16
  store i8 32, ptr %387, align 1
  %388 = load ptr, ptr %386, align 8, !tbaa !16
  %389 = getelementptr inbounds nuw i8, ptr %388, i64 1
  store i8 0, ptr %389, align 1, !tbaa !21
  store i64 1, ptr %385, align 8, !tbaa !22
  %390 = load ptr, ptr %386, align 8, !tbaa !16
  %391 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.37, ptr noundef %390) #22
  %392 = load ptr, ptr @__bucle.src.1.s, align 8
  %393 = icmp eq ptr %392, null
  br i1 %393, label %bucle_string_arc_length.exit327, label %394

394:                                              ; preds = %bucle_string_view_concat.exit325
  %395 = getelementptr inbounds nuw i8, ptr %392, i64 16
  %396 = load ptr, ptr %395, align 8, !tbaa !16
  %397 = load i64, ptr %392, align 8, !tbaa !22
  br label %bucle_string_arc_length.exit327

bucle_string_arc_length.exit327:                  ; preds = %bucle_string_view_concat.exit325, %394
  %398 = phi ptr [ %396, %394 ], [ @kPascalEmptyStringData, %bucle_string_view_concat.exit325 ]
  %399 = phi i64 [ %397, %394 ], [ 0, %bucle_string_view_concat.exit325 ]
  %400 = load i32, ptr @__bucle.src.1.g, align 8, !tbaa !7
  %401 = zext i32 %400 to i64
  %402 = add i64 %399, %401
  %403 = add i64 %402, 1
  %404 = icmp slt i64 %403, 0
  br i1 %404, label %405, label %406

405:                                              ; preds = %bucle_string_arc_length.exit327
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.17, i64 noundef %403) #22
  unreachable

406:                                              ; preds = %bucle_string_arc_length.exit327
  %407 = tail call i64 @llvm.umax.i64(i64 %403, i64 1)
  %408 = tail call ptr @malloc(i64 noundef %407) #23
  %409 = icmp eq ptr %408, null
  br i1 %409, label %410, label %bucle_string_view_concat.exit328

410:                                              ; preds = %406
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.17) #22
  unreachable

bucle_string_view_concat.exit328:                 ; preds = %406
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %408, ptr readonly align 1 %398, i64 %399, i1 false)
  %411 = getelementptr inbounds i8, ptr %408, i64 %399
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %411, ptr nonnull readonly align 4 getelementptr inbounds nuw (i8, ptr @__bucle.src.1.g, i64 4), i64 %401, i1 false)
  %412 = getelementptr inbounds i8, ptr %408, i64 %402
  store i8 0, ptr %412, align 1, !tbaa !21
  %413 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %402)
  %414 = getelementptr inbounds nuw i8, ptr %413, i64 16
  %415 = load ptr, ptr %414, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %415, ptr nonnull readonly align 1 %408, i64 %402, i1 false)
  %416 = load ptr, ptr %414, align 8, !tbaa !16
  %417 = getelementptr inbounds i8, ptr %416, i64 %402
  store i8 0, ptr %417, align 1, !tbaa !21
  store i64 %402, ptr %413, align 8, !tbaa !22
  tail call void @free(ptr noundef nonnull %408)
  %418 = load ptr, ptr %414, align 8, !tbaa !16
  %419 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.37, ptr noundef %418) #22
  %420 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %421 = getelementptr inbounds nuw i8, ptr %420, i64 16
  %422 = load ptr, ptr %421, align 8, !tbaa !16
  store i8 32, ptr %422, align 1
  %423 = load ptr, ptr %421, align 8, !tbaa !16
  %424 = getelementptr inbounds nuw i8, ptr %423, i64 1
  store i8 0, ptr %424, align 1, !tbaa !21
  store i64 1, ptr %420, align 8, !tbaa !22
  %425 = load ptr, ptr %421, align 8, !tbaa !16
  %426 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.37, ptr noundef %425) #22
  %427 = load i64, ptr @__bucle.src.1.c, align 8
  %428 = load i32, ptr @__bucle.src.1.g, align 8, !tbaa !7
  %429 = zext i32 %428 to i64
  %430 = add nuw nsw i64 %429, 2
  %431 = tail call ptr @malloc(i64 noundef %430) #23
  %432 = icmp eq ptr %431, null
  br i1 %432, label %433, label %bucle_string_view_concat.exit329

433:                                              ; preds = %bucle_string_view_concat.exit328
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.17) #22
  unreachable

bucle_string_view_concat.exit329:                 ; preds = %bucle_string_view_concat.exit328
  %434 = trunc i64 %427 to i8
  %435 = add nuw nsw i64 %429, 1
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %431, ptr nonnull readonly align 4 getelementptr inbounds nuw (i8, ptr @__bucle.src.1.g, i64 4), i64 %429, i1 false)
  %436 = getelementptr inbounds nuw i8, ptr %431, i64 %429
  store i8 %434, ptr %436, align 1
  %437 = getelementptr inbounds nuw i8, ptr %431, i64 %435
  store i8 0, ptr %437, align 1, !tbaa !21
  %438 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %435)
  %439 = getelementptr inbounds nuw i8, ptr %438, i64 16
  %440 = load ptr, ptr %439, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(1) %440, ptr noundef nonnull readonly align 1 dereferenceable(1) %431, i64 %435, i1 false)
  %441 = load ptr, ptr %439, align 8, !tbaa !16
  %442 = getelementptr inbounds nuw i8, ptr %441, i64 %435
  store i8 0, ptr %442, align 1, !tbaa !21
  store i64 %435, ptr %438, align 8, !tbaa !22
  tail call void @free(ptr noundef nonnull %431)
  %443 = load ptr, ptr %439, align 8, !tbaa !16
  %444 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.37, ptr noundef %443) #22
  %putchar.i330 = tail call i32 @putchar(i32 10)
  %hdr.i332 = getelementptr i8, ptr %438, i64 -16
  %rc.i333 = load i64, ptr %hdr.i332, align 8
  %rc1.i334 = add i64 %rc.i333, -1
  store i64 %rc1.i334, ptr %hdr.i332, align 8
  %445 = icmp eq i64 %rc1.i334, 0
  br i1 %445, label %do_free.i335, label %bucle_arc_release.exit347

do_free.i335:                                     ; preds = %bucle_string_view_concat.exit329
  %tidp.i336 = getelementptr i8, ptr %438, i64 -8
  %tid.i337 = load i32, ptr %tidp.i336, align 4
  %446 = add i32 %tid.i337, -1
  %447 = icmp ult i32 %446, 63
  br i1 %447, label %lookup_desc.i339, label %skip_dtor.i338

lookup_desc.i339:                                 ; preds = %do_free.i335
  %idx.i340 = zext nneg i32 %tid.i337 to i64
  %slot.i341 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i340
  %desc.i342 = load ptr, ptr %slot.i341, align 8
  %448 = icmp eq ptr %desc.i342, null
  br i1 %448, label %skip_dtor.i338, label %read_dtor.i343

read_dtor.i343:                                   ; preds = %lookup_desc.i339
  %dtorp.i344 = getelementptr inbounds nuw i8, ptr %desc.i342, i64 16
  %dtor.i345 = load ptr, ptr %dtorp.i344, align 8
  %449 = icmp eq ptr %dtor.i345, null
  br i1 %449, label %skip_dtor.i338, label %call_dtor.i346

call_dtor.i346:                                   ; preds = %read_dtor.i343
  tail call void %dtor.i345(ptr nonnull %438)
  br label %skip_dtor.i338

skip_dtor.i338:                                   ; preds = %call_dtor.i346, %read_dtor.i343, %lookup_desc.i339, %do_free.i335
  tail call void @free(ptr %hdr.i332)
  br label %bucle_arc_release.exit347

bucle_arc_release.exit347:                        ; preds = %bucle_string_view_concat.exit329, %skip_dtor.i338
  %hdr.i349 = getelementptr i8, ptr %420, i64 -16
  %rc.i350 = load i64, ptr %hdr.i349, align 4
  %rc1.i351 = add i64 %rc.i350, -1
  store i64 %rc1.i351, ptr %hdr.i349, align 4
  %450 = icmp eq i64 %rc1.i351, 0
  br i1 %450, label %do_free.i352, label %bucle_arc_release.exit364

do_free.i352:                                     ; preds = %bucle_arc_release.exit347
  %tidp.i353 = getelementptr i8, ptr %420, i64 -8
  %tid.i354 = load i32, ptr %tidp.i353, align 4
  %451 = add i32 %tid.i354, -1
  %452 = icmp ult i32 %451, 63
  br i1 %452, label %lookup_desc.i356, label %skip_dtor.i355

lookup_desc.i356:                                 ; preds = %do_free.i352
  %idx.i357 = zext nneg i32 %tid.i354 to i64
  %slot.i358 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i357
  %desc.i359 = load ptr, ptr %slot.i358, align 8
  %453 = icmp eq ptr %desc.i359, null
  br i1 %453, label %skip_dtor.i355, label %read_dtor.i360

read_dtor.i360:                                   ; preds = %lookup_desc.i356
  %dtorp.i361 = getelementptr inbounds nuw i8, ptr %desc.i359, i64 16
  %dtor.i362 = load ptr, ptr %dtorp.i361, align 8
  %454 = icmp eq ptr %dtor.i362, null
  br i1 %454, label %skip_dtor.i355, label %call_dtor.i363

call_dtor.i363:                                   ; preds = %read_dtor.i360
  tail call void %dtor.i362(ptr nonnull %420)
  br label %skip_dtor.i355

skip_dtor.i355:                                   ; preds = %call_dtor.i363, %read_dtor.i360, %lookup_desc.i356, %do_free.i352
  tail call void @free(ptr %hdr.i349)
  br label %bucle_arc_release.exit364

bucle_arc_release.exit364:                        ; preds = %bucle_arc_release.exit347, %skip_dtor.i355
  %hdr.i366 = getelementptr i8, ptr %413, i64 -16
  %rc.i367 = load i64, ptr %hdr.i366, align 4
  %rc1.i368 = add i64 %rc.i367, -1
  store i64 %rc1.i368, ptr %hdr.i366, align 4
  %455 = icmp eq i64 %rc1.i368, 0
  br i1 %455, label %do_free.i369, label %bucle_arc_release.exit381

do_free.i369:                                     ; preds = %bucle_arc_release.exit364
  %tidp.i370 = getelementptr i8, ptr %413, i64 -8
  %tid.i371 = load i32, ptr %tidp.i370, align 4
  %456 = add i32 %tid.i371, -1
  %457 = icmp ult i32 %456, 63
  br i1 %457, label %lookup_desc.i373, label %skip_dtor.i372

lookup_desc.i373:                                 ; preds = %do_free.i369
  %idx.i374 = zext nneg i32 %tid.i371 to i64
  %slot.i375 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i374
  %desc.i376 = load ptr, ptr %slot.i375, align 8
  %458 = icmp eq ptr %desc.i376, null
  br i1 %458, label %skip_dtor.i372, label %read_dtor.i377

read_dtor.i377:                                   ; preds = %lookup_desc.i373
  %dtorp.i378 = getelementptr inbounds nuw i8, ptr %desc.i376, i64 16
  %dtor.i379 = load ptr, ptr %dtorp.i378, align 8
  %459 = icmp eq ptr %dtor.i379, null
  br i1 %459, label %skip_dtor.i372, label %call_dtor.i380

call_dtor.i380:                                   ; preds = %read_dtor.i377
  tail call void %dtor.i379(ptr nonnull %413)
  br label %skip_dtor.i372

skip_dtor.i372:                                   ; preds = %call_dtor.i380, %read_dtor.i377, %lookup_desc.i373, %do_free.i369
  tail call void @free(ptr %hdr.i366)
  br label %bucle_arc_release.exit381

bucle_arc_release.exit381:                        ; preds = %bucle_arc_release.exit364, %skip_dtor.i372
  %hdr.i383 = getelementptr i8, ptr %385, i64 -16
  %rc.i384 = load i64, ptr %hdr.i383, align 4
  %rc1.i385 = add i64 %rc.i384, -1
  store i64 %rc1.i385, ptr %hdr.i383, align 4
  %460 = icmp eq i64 %rc1.i385, 0
  br i1 %460, label %do_free.i386, label %bucle_arc_release.exit398

do_free.i386:                                     ; preds = %bucle_arc_release.exit381
  %tidp.i387 = getelementptr i8, ptr %385, i64 -8
  %tid.i388 = load i32, ptr %tidp.i387, align 4
  %461 = add i32 %tid.i388, -1
  %462 = icmp ult i32 %461, 63
  br i1 %462, label %lookup_desc.i390, label %skip_dtor.i389

lookup_desc.i390:                                 ; preds = %do_free.i386
  %idx.i391 = zext nneg i32 %tid.i388 to i64
  %slot.i392 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i391
  %desc.i393 = load ptr, ptr %slot.i392, align 8
  %463 = icmp eq ptr %desc.i393, null
  br i1 %463, label %skip_dtor.i389, label %read_dtor.i394

read_dtor.i394:                                   ; preds = %lookup_desc.i390
  %dtorp.i395 = getelementptr inbounds nuw i8, ptr %desc.i393, i64 16
  %dtor.i396 = load ptr, ptr %dtorp.i395, align 8
  %464 = icmp eq ptr %dtor.i396, null
  br i1 %464, label %skip_dtor.i389, label %call_dtor.i397

call_dtor.i397:                                   ; preds = %read_dtor.i394
  tail call void %dtor.i396(ptr nonnull %385)
  br label %skip_dtor.i389

skip_dtor.i389:                                   ; preds = %call_dtor.i397, %read_dtor.i394, %lookup_desc.i390, %do_free.i386
  tail call void @free(ptr %hdr.i383)
  br label %bucle_arc_release.exit398

bucle_arc_release.exit398:                        ; preds = %bucle_arc_release.exit381, %skip_dtor.i389
  %hdr.i400 = getelementptr i8, ptr %378, i64 -16
  %rc.i401 = load i64, ptr %hdr.i400, align 4
  %rc1.i402 = add i64 %rc.i401, -1
  store i64 %rc1.i402, ptr %hdr.i400, align 4
  %465 = icmp eq i64 %rc1.i402, 0
  br i1 %465, label %do_free.i403, label %bucle_arc_release.exit415

do_free.i403:                                     ; preds = %bucle_arc_release.exit398
  %tidp.i404 = getelementptr i8, ptr %378, i64 -8
  %tid.i405 = load i32, ptr %tidp.i404, align 4
  %466 = add i32 %tid.i405, -1
  %467 = icmp ult i32 %466, 63
  br i1 %467, label %lookup_desc.i407, label %skip_dtor.i406

lookup_desc.i407:                                 ; preds = %do_free.i403
  %idx.i408 = zext nneg i32 %tid.i405 to i64
  %slot.i409 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i408
  %desc.i410 = load ptr, ptr %slot.i409, align 8
  %468 = icmp eq ptr %desc.i410, null
  br i1 %468, label %skip_dtor.i406, label %read_dtor.i411

read_dtor.i411:                                   ; preds = %lookup_desc.i407
  %dtorp.i412 = getelementptr inbounds nuw i8, ptr %desc.i410, i64 16
  %dtor.i413 = load ptr, ptr %dtorp.i412, align 8
  %469 = icmp eq ptr %dtor.i413, null
  br i1 %469, label %skip_dtor.i406, label %call_dtor.i414

call_dtor.i414:                                   ; preds = %read_dtor.i411
  tail call void %dtor.i413(ptr nonnull %378)
  br label %skip_dtor.i406

skip_dtor.i406:                                   ; preds = %call_dtor.i414, %read_dtor.i411, %lookup_desc.i407, %do_free.i403
  tail call void @free(ptr %hdr.i400)
  br label %bucle_arc_release.exit415

bucle_arc_release.exit415:                        ; preds = %bucle_arc_release.exit398, %skip_dtor.i406
  %hdr.i417 = getelementptr i8, ptr %350, i64 -16
  %rc.i418 = load i64, ptr %hdr.i417, align 4
  %rc1.i419 = add i64 %rc.i418, -1
  store i64 %rc1.i419, ptr %hdr.i417, align 4
  %470 = icmp eq i64 %rc1.i419, 0
  br i1 %470, label %do_free.i420, label %bucle_arc_release.exit432

do_free.i420:                                     ; preds = %bucle_arc_release.exit415
  %tidp.i421 = getelementptr i8, ptr %350, i64 -8
  %tid.i422 = load i32, ptr %tidp.i421, align 4
  %471 = add i32 %tid.i422, -1
  %472 = icmp ult i32 %471, 63
  br i1 %472, label %lookup_desc.i424, label %skip_dtor.i423

lookup_desc.i424:                                 ; preds = %do_free.i420
  %idx.i425 = zext nneg i32 %tid.i422 to i64
  %slot.i426 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i425
  %desc.i427 = load ptr, ptr %slot.i426, align 8
  %473 = icmp eq ptr %desc.i427, null
  br i1 %473, label %skip_dtor.i423, label %read_dtor.i428

read_dtor.i428:                                   ; preds = %lookup_desc.i424
  %dtorp.i429 = getelementptr inbounds nuw i8, ptr %desc.i427, i64 16
  %dtor.i430 = load ptr, ptr %dtorp.i429, align 8
  %474 = icmp eq ptr %dtor.i430, null
  br i1 %474, label %skip_dtor.i423, label %call_dtor.i431

call_dtor.i431:                                   ; preds = %read_dtor.i428
  tail call void %dtor.i430(ptr nonnull %350)
  br label %skip_dtor.i423

skip_dtor.i423:                                   ; preds = %call_dtor.i431, %read_dtor.i428, %lookup_desc.i424, %do_free.i420
  tail call void @free(ptr %hdr.i417)
  br label %bucle_arc_release.exit432

bucle_arc_release.exit432:                        ; preds = %bucle_arc_release.exit415, %skip_dtor.i423
  %hdr.i434 = getelementptr i8, ptr %343, i64 -16
  %rc.i435 = load i64, ptr %hdr.i434, align 4
  %rc1.i436 = add i64 %rc.i435, -1
  store i64 %rc1.i436, ptr %hdr.i434, align 4
  %475 = icmp eq i64 %rc1.i436, 0
  br i1 %475, label %do_free.i437, label %bucle_arc_release.exit449

do_free.i437:                                     ; preds = %bucle_arc_release.exit432
  %tidp.i438 = getelementptr i8, ptr %343, i64 -8
  %tid.i439 = load i32, ptr %tidp.i438, align 4
  %476 = add i32 %tid.i439, -1
  %477 = icmp ult i32 %476, 63
  br i1 %477, label %lookup_desc.i441, label %skip_dtor.i440

lookup_desc.i441:                                 ; preds = %do_free.i437
  %idx.i442 = zext nneg i32 %tid.i439 to i64
  %slot.i443 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i442
  %desc.i444 = load ptr, ptr %slot.i443, align 8
  %478 = icmp eq ptr %desc.i444, null
  br i1 %478, label %skip_dtor.i440, label %read_dtor.i445

read_dtor.i445:                                   ; preds = %lookup_desc.i441
  %dtorp.i446 = getelementptr inbounds nuw i8, ptr %desc.i444, i64 16
  %dtor.i447 = load ptr, ptr %dtorp.i446, align 8
  %479 = icmp eq ptr %dtor.i447, null
  br i1 %479, label %skip_dtor.i440, label %call_dtor.i448

call_dtor.i448:                                   ; preds = %read_dtor.i445
  tail call void %dtor.i447(ptr nonnull %343)
  br label %skip_dtor.i440

skip_dtor.i440:                                   ; preds = %call_dtor.i448, %read_dtor.i445, %lookup_desc.i441, %do_free.i437
  tail call void @free(ptr %hdr.i434)
  br label %bucle_arc_release.exit449

bucle_arc_release.exit449:                        ; preds = %bucle_arc_release.exit432, %skip_dtor.i440
  %480 = load i64, ptr @__bucle.src.1.d, align 8
  %481 = load i32, ptr @__bucle.src.1.g, align 8, !tbaa !7
  %482 = zext i32 %481 to i64
  %483 = add nuw nsw i64 %482, 1
  %484 = add nuw nsw i64 %482, 2
  %485 = tail call ptr @malloc(i64 noundef %484) #23
  %486 = icmp eq ptr %485, null
  br i1 %486, label %487, label %bucle_string_view_concat.exit450

487:                                              ; preds = %bucle_arc_release.exit449
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.17) #22
  unreachable

bucle_string_view_concat.exit450:                 ; preds = %bucle_arc_release.exit449
  %488 = trunc i64 %480 to i8
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %485, ptr nonnull readonly align 4 getelementptr inbounds nuw (i8, ptr @__bucle.src.1.g, i64 4), i64 %482, i1 false)
  %489 = getelementptr inbounds nuw i8, ptr %485, i64 %482
  store i8 %488, ptr %489, align 1
  %490 = getelementptr inbounds nuw i8, ptr %485, i64 %483
  store i8 0, ptr %490, align 1, !tbaa !21
  %491 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %483)
  %492 = getelementptr inbounds nuw i8, ptr %491, i64 16
  %493 = load ptr, ptr %492, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(1) %493, ptr noundef nonnull readonly align 1 dereferenceable(1) %485, i64 %483, i1 false)
  %494 = load ptr, ptr %492, align 8, !tbaa !16
  %495 = getelementptr inbounds nuw i8, ptr %494, i64 %483
  store i8 0, ptr %495, align 1, !tbaa !21
  store i64 %483, ptr %491, align 8, !tbaa !22
  tail call void @free(ptr noundef nonnull %485)
  %496 = icmp ugt i32 %481, 7
  br i1 %496, label %497, label %bucle_fixed_string_from_arc.exit

497:                                              ; preds = %bucle_string_view_concat.exit450
  tail call fastcc void @bucle_fixed_string_capacity_error(i64 noundef %483, i64 noundef 8)
  unreachable

bucle_fixed_string_from_arc.exit:                 ; preds = %bucle_string_view_concat.exit450
  %498 = load ptr, ptr %492, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(1) getelementptr inbounds nuw (i8, ptr @__bucle.src.1.f, i64 4), ptr noundef nonnull align 1 dereferenceable(1) %498, i64 %484, i1 false)
  %499 = trunc nuw nsw i64 %483 to i32
  store i32 %499, ptr @__bucle.src.1.f, align 8, !tbaa !7
  %hdr.i452 = getelementptr i8, ptr %491, i64 -16
  %rc.i453 = load i64, ptr %hdr.i452, align 8
  %rc1.i454 = add i64 %rc.i453, -1
  store i64 %rc1.i454, ptr %hdr.i452, align 8
  %500 = icmp eq i64 %rc1.i454, 0
  br i1 %500, label %do_free.i455, label %bucle_arc_release.exit467

do_free.i455:                                     ; preds = %bucle_fixed_string_from_arc.exit
  %tidp.i456 = getelementptr i8, ptr %491, i64 -8
  %tid.i457 = load i32, ptr %tidp.i456, align 4
  %501 = add i32 %tid.i457, -1
  %502 = icmp ult i32 %501, 63
  br i1 %502, label %lookup_desc.i459, label %skip_dtor.i458

lookup_desc.i459:                                 ; preds = %do_free.i455
  %idx.i460 = zext nneg i32 %tid.i457 to i64
  %slot.i461 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i460
  %desc.i462 = load ptr, ptr %slot.i461, align 8
  %503 = icmp eq ptr %desc.i462, null
  br i1 %503, label %skip_dtor.i458, label %read_dtor.i463

read_dtor.i463:                                   ; preds = %lookup_desc.i459
  %dtorp.i464 = getelementptr inbounds nuw i8, ptr %desc.i462, i64 16
  %dtor.i465 = load ptr, ptr %dtorp.i464, align 8
  %504 = icmp eq ptr %dtor.i465, null
  br i1 %504, label %skip_dtor.i458, label %call_dtor.i466

call_dtor.i466:                                   ; preds = %read_dtor.i463
  tail call void %dtor.i465(ptr nonnull %491)
  br label %skip_dtor.i458

skip_dtor.i458:                                   ; preds = %call_dtor.i466, %read_dtor.i463, %lookup_desc.i459, %do_free.i455
  tail call void @free(ptr %hdr.i452)
  br label %bucle_arc_release.exit467

bucle_arc_release.exit467:                        ; preds = %bucle_fixed_string_from_arc.exit, %skip_dtor.i458
  %505 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.37, ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @__bucle.src.1.f, i64 4)) #22
  %506 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %507 = getelementptr inbounds nuw i8, ptr %506, i64 16
  %508 = load ptr, ptr %507, align 8, !tbaa !16
  store i8 32, ptr %508, align 1
  %509 = load ptr, ptr %507, align 8, !tbaa !16
  %510 = getelementptr inbounds nuw i8, ptr %509, i64 1
  store i8 0, ptr %510, align 1, !tbaa !21
  store i64 1, ptr %506, align 8, !tbaa !22
  %511 = load ptr, ptr %507, align 8, !tbaa !16
  %512 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.37, ptr noundef %511) #22
  %513 = load i32, ptr @__bucle.src.1.f, align 8, !tbaa !7
  %514 = zext i32 %513 to i64
  %515 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %514)
  %putchar.i468 = tail call i32 @putchar(i32 10)
  %hdr.i470 = getelementptr i8, ptr %506, i64 -16
  %rc.i471 = load i64, ptr %hdr.i470, align 8
  %rc1.i472 = add i64 %rc.i471, -1
  store i64 %rc1.i472, ptr %hdr.i470, align 8
  %516 = icmp eq i64 %rc1.i472, 0
  br i1 %516, label %do_free.i473, label %bucle_arc_release.exit485

do_free.i473:                                     ; preds = %bucle_arc_release.exit467
  %tidp.i474 = getelementptr i8, ptr %506, i64 -8
  %tid.i475 = load i32, ptr %tidp.i474, align 4
  %517 = add i32 %tid.i475, -1
  %518 = icmp ult i32 %517, 63
  br i1 %518, label %lookup_desc.i477, label %skip_dtor.i476

lookup_desc.i477:                                 ; preds = %do_free.i473
  %idx.i478 = zext nneg i32 %tid.i475 to i64
  %slot.i479 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i478
  %desc.i480 = load ptr, ptr %slot.i479, align 8
  %519 = icmp eq ptr %desc.i480, null
  br i1 %519, label %skip_dtor.i476, label %read_dtor.i481

read_dtor.i481:                                   ; preds = %lookup_desc.i477
  %dtorp.i482 = getelementptr inbounds nuw i8, ptr %desc.i480, i64 16
  %dtor.i483 = load ptr, ptr %dtorp.i482, align 8
  %520 = icmp eq ptr %dtor.i483, null
  br i1 %520, label %skip_dtor.i476, label %call_dtor.i484

call_dtor.i484:                                   ; preds = %read_dtor.i481
  tail call void %dtor.i483(ptr nonnull %506)
  br label %skip_dtor.i476

skip_dtor.i476:                                   ; preds = %call_dtor.i484, %read_dtor.i481, %lookup_desc.i477, %do_free.i473
  tail call void @free(ptr %hdr.i470)
  br label %bucle_arc_release.exit485

bucle_arc_release.exit485:                        ; preds = %bucle_arc_release.exit467, %skip_dtor.i476
  %521 = load ptr, ptr @__bucle.src.1.s, align 8
  %522 = icmp eq ptr %521, null
  br i1 %522, label %bucle_string_arc_length.exit487, label %523

523:                                              ; preds = %bucle_arc_release.exit485
  %524 = getelementptr inbounds nuw i8, ptr %521, i64 16
  %525 = load ptr, ptr %524, align 8, !tbaa !16
  %526 = load i64, ptr %521, align 8, !tbaa !22
  br label %bucle_string_arc_length.exit487

bucle_string_arc_length.exit487:                  ; preds = %bucle_arc_release.exit485, %523
  %527 = phi ptr [ %525, %523 ], [ @kPascalEmptyStringData, %bucle_arc_release.exit485 ]
  %528 = phi i64 [ %526, %523 ], [ 0, %bucle_arc_release.exit485 ]
  %529 = load i32, ptr @__bucle.src.1.f, align 8, !tbaa !7
  %530 = zext i32 %529 to i64
  %531 = add i64 %528, %530
  %532 = add i64 %531, 1
  %533 = icmp slt i64 %532, 0
  br i1 %533, label %534, label %535

534:                                              ; preds = %bucle_string_arc_length.exit487
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.17, i64 noundef %532) #22
  unreachable

535:                                              ; preds = %bucle_string_arc_length.exit487
  %536 = tail call i64 @llvm.umax.i64(i64 %532, i64 1)
  %537 = tail call ptr @malloc(i64 noundef %536) #23
  %538 = icmp eq ptr %537, null
  br i1 %538, label %539, label %bucle_string_view_concat.exit488

539:                                              ; preds = %535
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.17) #22
  unreachable

bucle_string_view_concat.exit488:                 ; preds = %535
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %537, ptr readonly align 1 %527, i64 %528, i1 false)
  %540 = getelementptr inbounds i8, ptr %537, i64 %528
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %540, ptr nonnull readonly align 4 getelementptr inbounds nuw (i8, ptr @__bucle.src.1.f, i64 4), i64 %530, i1 false)
  %541 = getelementptr inbounds i8, ptr %537, i64 %531
  store i8 0, ptr %541, align 1, !tbaa !21
  %542 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %531)
  %543 = getelementptr inbounds nuw i8, ptr %542, i64 16
  %544 = load ptr, ptr %543, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %544, ptr nonnull readonly align 1 %537, i64 %531, i1 false)
  %545 = load ptr, ptr %543, align 8, !tbaa !16
  %546 = getelementptr inbounds i8, ptr %545, i64 %531
  store i8 0, ptr %546, align 1, !tbaa !21
  store i64 %531, ptr %542, align 8, !tbaa !22
  tail call void @free(ptr noundef nonnull %537)
  %547 = tail call fastcc ptr @__bucle.src.4.wrap(ptr nonnull %542)
  %548 = getelementptr inbounds nuw i8, ptr %547, i64 16
  %549 = load ptr, ptr %548, align 8, !tbaa !16
  %550 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.37, ptr noundef %549) #22
  %putchar.i489 = tail call i32 @putchar(i32 10)
  %hdr.i491 = getelementptr i8, ptr %547, i64 -16
  %rc.i492 = load i64, ptr %hdr.i491, align 8
  %rc1.i493 = add i64 %rc.i492, -1
  store i64 %rc1.i493, ptr %hdr.i491, align 8
  %551 = icmp eq i64 %rc1.i493, 0
  br i1 %551, label %do_free.i494, label %bucle_arc_release.exit506

do_free.i494:                                     ; preds = %bucle_string_view_concat.exit488
  %tidp.i495 = getelementptr i8, ptr %547, i64 -8
  %tid.i496 = load i32, ptr %tidp.i495, align 4
  %552 = add i32 %tid.i496, -1
  %553 = icmp ult i32 %552, 63
  br i1 %553, label %lookup_desc.i498, label %skip_dtor.i497

lookup_desc.i498:                                 ; preds = %do_free.i494
  %idx.i499 = zext nneg i32 %tid.i496 to i64
  %slot.i500 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i499
  %desc.i501 = load ptr, ptr %slot.i500, align 8
  %554 = icmp eq ptr %desc.i501, null
  br i1 %554, label %skip_dtor.i497, label %read_dtor.i502

read_dtor.i502:                                   ; preds = %lookup_desc.i498
  %dtorp.i503 = getelementptr inbounds nuw i8, ptr %desc.i501, i64 16
  %dtor.i504 = load ptr, ptr %dtorp.i503, align 8
  %555 = icmp eq ptr %dtor.i504, null
  br i1 %555, label %skip_dtor.i497, label %call_dtor.i505

call_dtor.i505:                                   ; preds = %read_dtor.i502
  tail call void %dtor.i504(ptr nonnull %547)
  br label %skip_dtor.i497

skip_dtor.i497:                                   ; preds = %call_dtor.i505, %read_dtor.i502, %lookup_desc.i498, %do_free.i494
  tail call void @free(ptr %hdr.i491)
  br label %bucle_arc_release.exit506

bucle_arc_release.exit506:                        ; preds = %bucle_string_view_concat.exit488, %skip_dtor.i497
  %hdr.i508 = getelementptr i8, ptr %542, i64 -16
  %rc.i509 = load i64, ptr %hdr.i508, align 4
  %rc1.i510 = add i64 %rc.i509, -1
  store i64 %rc1.i510, ptr %hdr.i508, align 4
  %556 = icmp eq i64 %rc1.i510, 0
  br i1 %556, label %do_free.i511, label %bucle_arc_release.exit523

do_free.i511:                                     ; preds = %bucle_arc_release.exit506
  %tidp.i512 = getelementptr i8, ptr %542, i64 -8
  %tid.i513 = load i32, ptr %tidp.i512, align 4
  %557 = add i32 %tid.i513, -1
  %558 = icmp ult i32 %557, 63
  br i1 %558, label %lookup_desc.i515, label %skip_dtor.i514

lookup_desc.i515:                                 ; preds = %do_free.i511
  %idx.i516 = zext nneg i32 %tid.i513 to i64
  %slot.i517 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i516
  %desc.i518 = load ptr, ptr %slot.i517, align 8
  %559 = icmp eq ptr %desc.i518, null
  br i1 %559, label %skip_dtor.i514, label %read_dtor.i519

read_dtor.i519:                                   ; preds = %lookup_desc.i515
  %dtorp.i520 = getelementptr inbounds nuw i8, ptr %desc.i518, i64 16
  %dtor.i521 = load ptr, ptr %dtorp.i520, align 8
  %560 = icmp eq ptr %dtor.i521, null
  br i1 %560, label %skip_dtor.i514, label %call_dtor.i522

call_dtor.i522:                                   ; preds = %read_dtor.i519
  tail call void %dtor.i521(ptr nonnull %542)
  br label %skip_dtor.i514

skip_dtor.i514:                                   ; preds = %call_dtor.i522, %read_dtor.i519, %lookup_desc.i515, %do_free.i511
  tail call void @free(ptr %hdr.i508)
  br label %bucle_arc_release.exit523

bucle_arc_release.exit523:                        ; preds = %bucle_arc_release.exit506, %skip_dtor.i514
  %561 = load ptr, ptr @__bucle.src.1.s, align 8
  %562 = icmp eq ptr %561, null
  br i1 %562, label %.thread992, label %565

.thread992:                                       ; preds = %bucle_arc_release.exit523
  %563 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 0)
  %564 = getelementptr inbounds nuw i8, ptr %563, i64 16
  br label %pascal_string_concat.exit524

565:                                              ; preds = %bucle_arc_release.exit523
  %566 = load i64, ptr %561, align 8, !tbaa !22
  %567 = shl i64 %566, 1
  %568 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %567)
  %569 = getelementptr inbounds nuw i8, ptr %568, i64 16
  %570 = load ptr, ptr %569, align 8, !tbaa !16
  %571 = getelementptr inbounds nuw i8, ptr %561, i64 16
  %572 = load ptr, ptr %571, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %570, ptr align 1 %572, i64 %566, i1 false)
  %573 = load ptr, ptr %571, align 8, !tbaa !16
  br label %pascal_string_concat.exit524

pascal_string_concat.exit524:                     ; preds = %.thread992, %565
  %574 = phi i64 [ %566, %565 ], [ 0, %.thread992 ]
  %575 = phi i64 [ %567, %565 ], [ 0, %.thread992 ]
  %576 = phi ptr [ %568, %565 ], [ %563, %.thread992 ]
  %577 = phi ptr [ %569, %565 ], [ %564, %.thread992 ]
  %578 = phi ptr [ %573, %565 ], [ @kPascalEmptyStringData, %.thread992 ]
  %579 = load ptr, ptr %577, align 8, !tbaa !16
  %580 = getelementptr inbounds i8, ptr %579, i64 %574
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %580, ptr align 1 %578, i64 %574, i1 false)
  %581 = load ptr, ptr %577, align 8, !tbaa !16
  %582 = getelementptr inbounds i8, ptr %581, i64 %575
  store i8 0, ptr %582, align 1, !tbaa !21
  store i64 %575, ptr %576, align 8, !tbaa !22
  %583 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %575)
  %putchar.i525 = tail call i32 @putchar(i32 10)
  %hdr.i527 = getelementptr i8, ptr %576, i64 -16
  %rc.i528 = load i64, ptr %hdr.i527, align 8
  %rc1.i529 = add i64 %rc.i528, -1
  store i64 %rc1.i529, ptr %hdr.i527, align 8
  %584 = icmp eq i64 %rc1.i529, 0
  br i1 %584, label %do_free.i530, label %bucle_arc_release.exit542

do_free.i530:                                     ; preds = %pascal_string_concat.exit524
  %tidp.i531 = getelementptr i8, ptr %576, i64 -8
  %tid.i532 = load i32, ptr %tidp.i531, align 4
  %585 = add i32 %tid.i532, -1
  %586 = icmp ult i32 %585, 63
  br i1 %586, label %lookup_desc.i534, label %skip_dtor.i533

lookup_desc.i534:                                 ; preds = %do_free.i530
  %idx.i535 = zext nneg i32 %tid.i532 to i64
  %slot.i536 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i535
  %desc.i537 = load ptr, ptr %slot.i536, align 8
  %587 = icmp eq ptr %desc.i537, null
  br i1 %587, label %skip_dtor.i533, label %read_dtor.i538

read_dtor.i538:                                   ; preds = %lookup_desc.i534
  %dtorp.i539 = getelementptr inbounds nuw i8, ptr %desc.i537, i64 16
  %dtor.i540 = load ptr, ptr %dtorp.i539, align 8
  %588 = icmp eq ptr %dtor.i540, null
  br i1 %588, label %skip_dtor.i533, label %call_dtor.i541

call_dtor.i541:                                   ; preds = %read_dtor.i538
  tail call void %dtor.i540(ptr nonnull %576)
  br label %skip_dtor.i533

skip_dtor.i533:                                   ; preds = %call_dtor.i541, %read_dtor.i538, %lookup_desc.i534, %do_free.i530
  tail call void @free(ptr %hdr.i527)
  br label %bucle_arc_release.exit542

bucle_arc_release.exit542:                        ; preds = %pascal_string_concat.exit524, %skip_dtor.i533
  %589 = load ptr, ptr @__bucle.src.1.s, align 8
  %590 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %591 = getelementptr inbounds nuw i8, ptr %590, i64 16
  %592 = load ptr, ptr %591, align 8, !tbaa !16
  store i8 49, ptr %592, align 1
  %593 = load ptr, ptr %591, align 8, !tbaa !16
  %594 = getelementptr inbounds nuw i8, ptr %593, i64 1
  store i8 0, ptr %594, align 1, !tbaa !21
  store i64 1, ptr %590, align 8, !tbaa !22
  %595 = icmp eq ptr %589, null
  br i1 %595, label %.thread993, label %597

.thread993:                                       ; preds = %bucle_arc_release.exit542
  %596 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  br label %pascal_string_concat.exit543

597:                                              ; preds = %bucle_arc_release.exit542
  %598 = load i64, ptr %589, align 8, !tbaa !22
  %599 = add i64 %598, 1
  %600 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %599)
  %601 = getelementptr inbounds nuw i8, ptr %589, i64 16
  %602 = load ptr, ptr %601, align 8, !tbaa !16
  br label %pascal_string_concat.exit543

pascal_string_concat.exit543:                     ; preds = %.thread993, %597
  %603 = phi ptr [ %600, %597 ], [ %596, %.thread993 ]
  %604 = phi i64 [ %599, %597 ], [ 1, %.thread993 ]
  %605 = phi i64 [ %598, %597 ], [ 0, %.thread993 ]
  %606 = phi ptr [ %602, %597 ], [ @kPascalEmptyStringData, %.thread993 ]
  %607 = getelementptr inbounds nuw i8, ptr %603, i64 16
  %608 = load ptr, ptr %607, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %608, ptr align 1 %606, i64 %605, i1 false)
  %609 = load ptr, ptr %607, align 8, !tbaa !16
  %610 = load ptr, ptr %591, align 8, !tbaa !16
  %611 = getelementptr inbounds i8, ptr %609, i64 %605
  %612 = load i8, ptr %610, align 1
  store i8 %612, ptr %611, align 1
  %613 = load ptr, ptr %607, align 8, !tbaa !16
  %614 = getelementptr inbounds i8, ptr %613, i64 %604
  store i8 0, ptr %614, align 1, !tbaa !21
  store i64 %604, ptr %603, align 8, !tbaa !22
  %615 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %616 = getelementptr inbounds nuw i8, ptr %615, i64 16
  %617 = load ptr, ptr %616, align 8, !tbaa !16
  store i8 50, ptr %617, align 1
  %618 = load ptr, ptr %616, align 8, !tbaa !16
  %619 = getelementptr inbounds nuw i8, ptr %618, i64 1
  store i8 0, ptr %619, align 1, !tbaa !21
  store i64 1, ptr %615, align 8, !tbaa !22
  %620 = load ptr, ptr @__bucle.src.1.s, align 8
  %621 = icmp eq ptr %620, null
  br i1 %621, label %624, label %622

622:                                              ; preds = %pascal_string_concat.exit543
  %623 = load i64, ptr %620, align 8, !tbaa !22
  br label %624

624:                                              ; preds = %622, %pascal_string_concat.exit543
  %625 = phi i64 [ %623, %622 ], [ 0, %pascal_string_concat.exit543 ]
  %626 = add i64 %625, 1
  %627 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %626)
  %628 = getelementptr inbounds nuw i8, ptr %627, i64 16
  %629 = load ptr, ptr %628, align 8, !tbaa !16
  %630 = load ptr, ptr %616, align 8, !tbaa !16
  %631 = load i8, ptr %630, align 1
  store i8 %631, ptr %629, align 1
  %632 = load ptr, ptr %628, align 8, !tbaa !16
  br i1 %621, label %pascal_string_concat.exit544, label %633

633:                                              ; preds = %624
  %634 = getelementptr inbounds nuw i8, ptr %620, i64 16
  %635 = load ptr, ptr %634, align 8, !tbaa !16
  br label %pascal_string_concat.exit544

pascal_string_concat.exit544:                     ; preds = %624, %633
  %636 = phi ptr [ %635, %633 ], [ @kPascalEmptyStringData, %624 ]
  %637 = getelementptr inbounds nuw i8, ptr %632, i64 1
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %637, ptr align 1 %636, i64 %625, i1 false)
  %638 = load ptr, ptr %628, align 8, !tbaa !16
  %639 = getelementptr inbounds i8, ptr %638, i64 %626
  store i8 0, ptr %639, align 1, !tbaa !21
  store i64 %626, ptr %627, align 8, !tbaa !22
  %640 = load i64, ptr %603, align 8, !tbaa !22
  %641 = add i64 %640, %626
  %642 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %641)
  %643 = getelementptr inbounds nuw i8, ptr %642, i64 16
  %644 = load ptr, ptr %643, align 8, !tbaa !16
  %645 = load ptr, ptr %607, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %644, ptr align 1 %645, i64 %640, i1 false)
  %646 = load ptr, ptr %643, align 8, !tbaa !16
  %647 = load ptr, ptr %628, align 8, !tbaa !16
  %648 = getelementptr inbounds i8, ptr %646, i64 %640
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %648, ptr align 1 %647, i64 %626, i1 false)
  %649 = load ptr, ptr %643, align 8, !tbaa !16
  %650 = getelementptr inbounds i8, ptr %649, i64 %641
  store i8 0, ptr %650, align 1, !tbaa !21
  store i64 %641, ptr %642, align 8, !tbaa !22
  %651 = load ptr, ptr %643, align 8, !tbaa !16
  %652 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.37, ptr noundef %651) #22
  %putchar.i545 = tail call i32 @putchar(i32 10)
  %hdr.i547 = getelementptr i8, ptr %642, i64 -16
  %rc.i548 = load i64, ptr %hdr.i547, align 8
  %rc1.i549 = add i64 %rc.i548, -1
  store i64 %rc1.i549, ptr %hdr.i547, align 8
  %653 = icmp eq i64 %rc1.i549, 0
  br i1 %653, label %do_free.i550, label %bucle_arc_release.exit562

do_free.i550:                                     ; preds = %pascal_string_concat.exit544
  %tidp.i551 = getelementptr i8, ptr %642, i64 -8
  %tid.i552 = load i32, ptr %tidp.i551, align 4
  %654 = add i32 %tid.i552, -1
  %655 = icmp ult i32 %654, 63
  br i1 %655, label %lookup_desc.i554, label %skip_dtor.i553

lookup_desc.i554:                                 ; preds = %do_free.i550
  %idx.i555 = zext nneg i32 %tid.i552 to i64
  %slot.i556 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i555
  %desc.i557 = load ptr, ptr %slot.i556, align 8
  %656 = icmp eq ptr %desc.i557, null
  br i1 %656, label %skip_dtor.i553, label %read_dtor.i558

read_dtor.i558:                                   ; preds = %lookup_desc.i554
  %dtorp.i559 = getelementptr inbounds nuw i8, ptr %desc.i557, i64 16
  %dtor.i560 = load ptr, ptr %dtorp.i559, align 8
  %657 = icmp eq ptr %dtor.i560, null
  br i1 %657, label %skip_dtor.i553, label %call_dtor.i561

call_dtor.i561:                                   ; preds = %read_dtor.i558
  tail call void %dtor.i560(ptr nonnull %642)
  br label %skip_dtor.i553

skip_dtor.i553:                                   ; preds = %call_dtor.i561, %read_dtor.i558, %lookup_desc.i554, %do_free.i550
  tail call void @free(ptr %hdr.i547)
  br label %bucle_arc_release.exit562

bucle_arc_release.exit562:                        ; preds = %pascal_string_concat.exit544, %skip_dtor.i553
  %hdr.i564 = getelementptr i8, ptr %627, i64 -16
  %rc.i565 = load i64, ptr %hdr.i564, align 4
  %rc1.i566 = add i64 %rc.i565, -1
  store i64 %rc1.i566, ptr %hdr.i564, align 4
  %658 = icmp eq i64 %rc1.i566, 0
  br i1 %658, label %do_free.i567, label %bucle_arc_release.exit579

do_free.i567:                                     ; preds = %bucle_arc_release.exit562
  %tidp.i568 = getelementptr i8, ptr %627, i64 -8
  %tid.i569 = load i32, ptr %tidp.i568, align 4
  %659 = add i32 %tid.i569, -1
  %660 = icmp ult i32 %659, 63
  br i1 %660, label %lookup_desc.i571, label %skip_dtor.i570

lookup_desc.i571:                                 ; preds = %do_free.i567
  %idx.i572 = zext nneg i32 %tid.i569 to i64
  %slot.i573 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i572
  %desc.i574 = load ptr, ptr %slot.i573, align 8
  %661 = icmp eq ptr %desc.i574, null
  br i1 %661, label %skip_dtor.i570, label %read_dtor.i575

read_dtor.i575:                                   ; preds = %lookup_desc.i571
  %dtorp.i576 = getelementptr inbounds nuw i8, ptr %desc.i574, i64 16
  %dtor.i577 = load ptr, ptr %dtorp.i576, align 8
  %662 = icmp eq ptr %dtor.i577, null
  br i1 %662, label %skip_dtor.i570, label %call_dtor.i578

call_dtor.i578:                                   ; preds = %read_dtor.i575
  tail call void %dtor.i577(ptr nonnull %627)
  br label %skip_dtor.i570

skip_dtor.i570:                                   ; preds = %call_dtor.i578, %read_dtor.i575, %lookup_desc.i571, %do_free.i567
  tail call void @free(ptr %hdr.i564)
  br label %bucle_arc_release.exit579

bucle_arc_release.exit579:                        ; preds = %bucle_arc_release.exit562, %skip_dtor.i570
  %hdr.i581 = getelementptr i8, ptr %615, i64 -16
  %rc.i582 = load i64, ptr %hdr.i581, align 4
  %rc1.i583 = add i64 %rc.i582, -1
  store i64 %rc1.i583, ptr %hdr.i581, align 4
  %663 = icmp eq i64 %rc1.i583, 0
  br i1 %663, label %do_free.i584, label %bucle_arc_release.exit596

do_free.i584:                                     ; preds = %bucle_arc_release.exit579
  %tidp.i585 = getelementptr i8, ptr %615, i64 -8
  %tid.i586 = load i32, ptr %tidp.i585, align 4
  %664 = add i32 %tid.i586, -1
  %665 = icmp ult i32 %664, 63
  br i1 %665, label %lookup_desc.i588, label %skip_dtor.i587

lookup_desc.i588:                                 ; preds = %do_free.i584
  %idx.i589 = zext nneg i32 %tid.i586 to i64
  %slot.i590 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i589
  %desc.i591 = load ptr, ptr %slot.i590, align 8
  %666 = icmp eq ptr %desc.i591, null
  br i1 %666, label %skip_dtor.i587, label %read_dtor.i592

read_dtor.i592:                                   ; preds = %lookup_desc.i588
  %dtorp.i593 = getelementptr inbounds nuw i8, ptr %desc.i591, i64 16
  %dtor.i594 = load ptr, ptr %dtorp.i593, align 8
  %667 = icmp eq ptr %dtor.i594, null
  br i1 %667, label %skip_dtor.i587, label %call_dtor.i595

call_dtor.i595:                                   ; preds = %read_dtor.i592
  tail call void %dtor.i594(ptr nonnull %615)
  br label %skip_dtor.i587

skip_dtor.i587:                                   ; preds = %call_dtor.i595, %read_dtor.i592, %lookup_desc.i588, %do_free.i584
  tail call void @free(ptr %hdr.i581)
  br label %bucle_arc_release.exit596

bucle_arc_release.exit596:                        ; preds = %bucle_arc_release.exit579, %skip_dtor.i587
  %hdr.i598 = getelementptr i8, ptr %603, i64 -16
  %rc.i599 = load i64, ptr %hdr.i598, align 4
  %rc1.i600 = add i64 %rc.i599, -1
  store i64 %rc1.i600, ptr %hdr.i598, align 4
  %668 = icmp eq i64 %rc1.i600, 0
  br i1 %668, label %do_free.i601, label %bucle_arc_release.exit613

do_free.i601:                                     ; preds = %bucle_arc_release.exit596
  %tidp.i602 = getelementptr i8, ptr %603, i64 -8
  %tid.i603 = load i32, ptr %tidp.i602, align 4
  %669 = add i32 %tid.i603, -1
  %670 = icmp ult i32 %669, 63
  br i1 %670, label %lookup_desc.i605, label %skip_dtor.i604

lookup_desc.i605:                                 ; preds = %do_free.i601
  %idx.i606 = zext nneg i32 %tid.i603 to i64
  %slot.i607 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i606
  %desc.i608 = load ptr, ptr %slot.i607, align 8
  %671 = icmp eq ptr %desc.i608, null
  br i1 %671, label %skip_dtor.i604, label %read_dtor.i609

read_dtor.i609:                                   ; preds = %lookup_desc.i605
  %dtorp.i610 = getelementptr inbounds nuw i8, ptr %desc.i608, i64 16
  %dtor.i611 = load ptr, ptr %dtorp.i610, align 8
  %672 = icmp eq ptr %dtor.i611, null
  br i1 %672, label %skip_dtor.i604, label %call_dtor.i612

call_dtor.i612:                                   ; preds = %read_dtor.i609
  tail call void %dtor.i611(ptr nonnull %603)
  br label %skip_dtor.i604

skip_dtor.i604:                                   ; preds = %call_dtor.i612, %read_dtor.i609, %lookup_desc.i605, %do_free.i601
  tail call void @free(ptr %hdr.i598)
  br label %bucle_arc_release.exit613

bucle_arc_release.exit613:                        ; preds = %bucle_arc_release.exit596, %skip_dtor.i604
  %hdr.i615 = getelementptr i8, ptr %590, i64 -16
  %rc.i616 = load i64, ptr %hdr.i615, align 4
  %rc1.i617 = add i64 %rc.i616, -1
  store i64 %rc1.i617, ptr %hdr.i615, align 4
  %673 = icmp eq i64 %rc1.i617, 0
  br i1 %673, label %do_free.i618, label %bucle_arc_release.exit630

do_free.i618:                                     ; preds = %bucle_arc_release.exit613
  %tidp.i619 = getelementptr i8, ptr %590, i64 -8
  %tid.i620 = load i32, ptr %tidp.i619, align 4
  %674 = add i32 %tid.i620, -1
  %675 = icmp ult i32 %674, 63
  br i1 %675, label %lookup_desc.i622, label %skip_dtor.i621

lookup_desc.i622:                                 ; preds = %do_free.i618
  %idx.i623 = zext nneg i32 %tid.i620 to i64
  %slot.i624 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i623
  %desc.i625 = load ptr, ptr %slot.i624, align 8
  %676 = icmp eq ptr %desc.i625, null
  br i1 %676, label %skip_dtor.i621, label %read_dtor.i626

read_dtor.i626:                                   ; preds = %lookup_desc.i622
  %dtorp.i627 = getelementptr inbounds nuw i8, ptr %desc.i625, i64 16
  %dtor.i628 = load ptr, ptr %dtorp.i627, align 8
  %677 = icmp eq ptr %dtor.i628, null
  br i1 %677, label %skip_dtor.i621, label %call_dtor.i629

call_dtor.i629:                                   ; preds = %read_dtor.i626
  tail call void %dtor.i628(ptr nonnull %590)
  br label %skip_dtor.i621

skip_dtor.i621:                                   ; preds = %call_dtor.i629, %read_dtor.i626, %lookup_desc.i622, %do_free.i618
  tail call void @free(ptr %hdr.i615)
  br label %bucle_arc_release.exit630

bucle_arc_release.exit630:                        ; preds = %bucle_arc_release.exit613, %skip_dtor.i621
  %678 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %679 = getelementptr inbounds nuw i8, ptr %678, i64 16
  %680 = load ptr, ptr %679, align 8, !tbaa !16
  store i8 62, ptr %680, align 1
  %681 = load ptr, ptr %679, align 8, !tbaa !16
  %682 = getelementptr inbounds nuw i8, ptr %681, i64 1
  store i8 0, ptr %682, align 1, !tbaa !21
  store i64 1, ptr %678, align 8, !tbaa !22
  %hdr.i.i = getelementptr i8, ptr %678, i64 -16
  %rc.i.i = load i64, ptr %hdr.i.i, align 8
  %683 = icmp eq i64 %rc.i.i, 0
  br i1 %683, label %do_free.i.i, label %__bucle.src.4.tail.exit

do_free.i.i:                                      ; preds = %bucle_arc_release.exit630
  %tidp.i.i = getelementptr i8, ptr %678, i64 -8
  %tid.i.i = load i32, ptr %tidp.i.i, align 4
  %684 = add i32 %tid.i.i, -1
  %685 = icmp ult i32 %684, 63
  br i1 %685, label %lookup_desc.i.i, label %skip_dtor.i.i

lookup_desc.i.i:                                  ; preds = %do_free.i.i
  %idx.i.i631 = zext nneg i32 %tid.i.i to i64
  %slot.i.i632 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i631
  %desc.i.i = load ptr, ptr %slot.i.i632, align 8
  %686 = icmp eq ptr %desc.i.i, null
  br i1 %686, label %skip_dtor.i.i, label %read_dtor.i.i

read_dtor.i.i:                                    ; preds = %lookup_desc.i.i
  %dtorp.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i, i64 16
  %dtor.i.i = load ptr, ptr %dtorp.i.i, align 8
  %687 = icmp eq ptr %dtor.i.i, null
  br i1 %687, label %skip_dtor.i.i, label %call_dtor.i.i

call_dtor.i.i:                                    ; preds = %read_dtor.i.i
  tail call void %dtor.i.i(ptr nonnull %678)
  br label %skip_dtor.i.i

skip_dtor.i.i:                                    ; preds = %call_dtor.i.i, %read_dtor.i.i, %lookup_desc.i.i, %do_free.i.i
  tail call void @free(ptr %hdr.i.i)
  %.pre = load i64, ptr %678, align 8, !tbaa !22
  br label %__bucle.src.4.tail.exit

__bucle.src.4.tail.exit:                          ; preds = %bucle_arc_release.exit630, %skip_dtor.i.i
  %688 = phi i64 [ 1, %bucle_arc_release.exit630 ], [ %.pre, %skip_dtor.i.i ]
  %689 = load ptr, ptr @__bucle.src.1.s, align 8
  %690 = icmp eq ptr %689, null
  br i1 %690, label %693, label %691

691:                                              ; preds = %__bucle.src.4.tail.exit
  %692 = load i64, ptr %689, align 8, !tbaa !22
  br label %693

693:                                              ; preds = %691, %__bucle.src.4.tail.exit
  %694 = phi i64 [ %692, %691 ], [ 0, %__bucle.src.4.tail.exit ]
  %695 = add i64 %694, %688
  %696 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %695)
  %697 = getelementptr inbounds nuw i8, ptr %696, i64 16
  %698 = load ptr, ptr %697, align 8, !tbaa !16
  %699 = load ptr, ptr %679, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %698, ptr align 1 %699, i64 %688, i1 false)
  %700 = load ptr, ptr %697, align 8, !tbaa !16
  br i1 %690, label %pascal_string_concat.exit633, label %701

701:                                              ; preds = %693
  %702 = getelementptr inbounds nuw i8, ptr %689, i64 16
  %703 = load ptr, ptr %702, align 8, !tbaa !16
  br label %pascal_string_concat.exit633

pascal_string_concat.exit633:                     ; preds = %693, %701
  %704 = phi ptr [ %703, %701 ], [ @kPascalEmptyStringData, %693 ]
  %705 = getelementptr inbounds i8, ptr %700, i64 %688
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %705, ptr align 1 %704, i64 %694, i1 false)
  %706 = load ptr, ptr %697, align 8, !tbaa !16
  %707 = getelementptr inbounds i8, ptr %706, i64 %695
  store i8 0, ptr %707, align 1, !tbaa !21
  store i64 %695, ptr %696, align 8, !tbaa !22
  %708 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %709 = getelementptr inbounds nuw i8, ptr %708, i64 16
  %710 = load ptr, ptr %709, align 8, !tbaa !16
  store i8 62, ptr %710, align 1
  %711 = load ptr, ptr %709, align 8, !tbaa !16
  %712 = getelementptr inbounds nuw i8, ptr %711, i64 1
  store i8 0, ptr %712, align 1, !tbaa !21
  store i64 1, ptr %708, align 8, !tbaa !22
  %hdr.i.i634 = getelementptr i8, ptr %708, i64 -16
  %rc.i.i635 = load i64, ptr %hdr.i.i634, align 8
  %713 = icmp eq i64 %rc.i.i635, 0
  br i1 %713, label %do_free.i.i636, label %__bucle.src.4.tail.exit648

do_free.i.i636:                                   ; preds = %pascal_string_concat.exit633
  %tidp.i.i637 = getelementptr i8, ptr %708, i64 -8
  %tid.i.i638 = load i32, ptr %tidp.i.i637, align 4
  %714 = add i32 %tid.i.i638, -1
  %715 = icmp ult i32 %714, 63
  br i1 %715, label %lookup_desc.i.i640, label %skip_dtor.i.i639

lookup_desc.i.i640:                               ; preds = %do_free.i.i636
  %idx.i.i641 = zext nneg i32 %tid.i.i638 to i64
  %slot.i.i642 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i641
  %desc.i.i643 = load ptr, ptr %slot.i.i642, align 8
  %716 = icmp eq ptr %desc.i.i643, null
  br i1 %716, label %skip_dtor.i.i639, label %read_dtor.i.i644

read_dtor.i.i644:                                 ; preds = %lookup_desc.i.i640
  %dtorp.i.i645 = getelementptr inbounds nuw i8, ptr %desc.i.i643, i64 16
  %dtor.i.i646 = load ptr, ptr %dtorp.i.i645, align 8
  %717 = icmp eq ptr %dtor.i.i646, null
  br i1 %717, label %skip_dtor.i.i639, label %call_dtor.i.i647

call_dtor.i.i647:                                 ; preds = %read_dtor.i.i644
  tail call void %dtor.i.i646(ptr nonnull %708)
  br label %skip_dtor.i.i639

skip_dtor.i.i639:                                 ; preds = %call_dtor.i.i647, %read_dtor.i.i644, %lookup_desc.i.i640, %do_free.i.i636
  tail call void @free(ptr %hdr.i.i634)
  %.pre1001 = load i64, ptr %708, align 8, !tbaa !22
  br label %__bucle.src.4.tail.exit648

__bucle.src.4.tail.exit648:                       ; preds = %pascal_string_concat.exit633, %skip_dtor.i.i639
  %718 = phi i64 [ 1, %pascal_string_concat.exit633 ], [ %.pre1001, %skip_dtor.i.i639 ]
  %719 = load i64, ptr %696, align 8, !tbaa !22
  %720 = add i64 %718, %719
  %721 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %720)
  %722 = getelementptr inbounds nuw i8, ptr %721, i64 16
  %723 = load ptr, ptr %722, align 8, !tbaa !16
  %724 = load ptr, ptr %697, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %723, ptr align 1 %724, i64 %719, i1 false)
  %725 = load ptr, ptr %722, align 8, !tbaa !16
  %726 = load ptr, ptr %709, align 8, !tbaa !16
  %727 = getelementptr inbounds i8, ptr %725, i64 %719
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %727, ptr align 1 %726, i64 %718, i1 false)
  %728 = load ptr, ptr %722, align 8, !tbaa !16
  %729 = getelementptr inbounds i8, ptr %728, i64 %720
  store i8 0, ptr %729, align 1, !tbaa !21
  store i64 %720, ptr %721, align 8, !tbaa !22
  %730 = load ptr, ptr %722, align 8, !tbaa !16
  %731 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.37, ptr noundef %730) #22
  %putchar.i649 = tail call i32 @putchar(i32 10)
  %hdr.i651 = getelementptr i8, ptr %721, i64 -16
  %rc.i652 = load i64, ptr %hdr.i651, align 8
  %rc1.i653 = add i64 %rc.i652, -1
  store i64 %rc1.i653, ptr %hdr.i651, align 8
  %732 = icmp eq i64 %rc1.i653, 0
  br i1 %732, label %do_free.i654, label %bucle_arc_release.exit666

do_free.i654:                                     ; preds = %__bucle.src.4.tail.exit648
  %tidp.i655 = getelementptr i8, ptr %721, i64 -8
  %tid.i656 = load i32, ptr %tidp.i655, align 4
  %733 = add i32 %tid.i656, -1
  %734 = icmp ult i32 %733, 63
  br i1 %734, label %lookup_desc.i658, label %skip_dtor.i657

lookup_desc.i658:                                 ; preds = %do_free.i654
  %idx.i659 = zext nneg i32 %tid.i656 to i64
  %slot.i660 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i659
  %desc.i661 = load ptr, ptr %slot.i660, align 8
  %735 = icmp eq ptr %desc.i661, null
  br i1 %735, label %skip_dtor.i657, label %read_dtor.i662

read_dtor.i662:                                   ; preds = %lookup_desc.i658
  %dtorp.i663 = getelementptr inbounds nuw i8, ptr %desc.i661, i64 16
  %dtor.i664 = load ptr, ptr %dtorp.i663, align 8
  %736 = icmp eq ptr %dtor.i664, null
  br i1 %736, label %skip_dtor.i657, label %call_dtor.i665

call_dtor.i665:                                   ; preds = %read_dtor.i662
  tail call void %dtor.i664(ptr nonnull %721)
  br label %skip_dtor.i657

skip_dtor.i657:                                   ; preds = %call_dtor.i665, %read_dtor.i662, %lookup_desc.i658, %do_free.i654
  tail call void @free(ptr %hdr.i651)
  br label %bucle_arc_release.exit666

bucle_arc_release.exit666:                        ; preds = %__bucle.src.4.tail.exit648, %skip_dtor.i657
  %rc.i669 = load i64, ptr %hdr.i.i634, align 4
  %rc1.i670 = add i64 %rc.i669, -1
  store i64 %rc1.i670, ptr %hdr.i.i634, align 4
  %737 = icmp eq i64 %rc1.i670, 0
  br i1 %737, label %do_free.i671, label %bucle_arc_release.exit683

do_free.i671:                                     ; preds = %bucle_arc_release.exit666
  %tidp.i672 = getelementptr i8, ptr %708, i64 -8
  %tid.i673 = load i32, ptr %tidp.i672, align 4
  %738 = add i32 %tid.i673, -1
  %739 = icmp ult i32 %738, 63
  br i1 %739, label %lookup_desc.i675, label %skip_dtor.i674

lookup_desc.i675:                                 ; preds = %do_free.i671
  %idx.i676 = zext nneg i32 %tid.i673 to i64
  %slot.i677 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i676
  %desc.i678 = load ptr, ptr %slot.i677, align 8
  %740 = icmp eq ptr %desc.i678, null
  br i1 %740, label %skip_dtor.i674, label %read_dtor.i679

read_dtor.i679:                                   ; preds = %lookup_desc.i675
  %dtorp.i680 = getelementptr inbounds nuw i8, ptr %desc.i678, i64 16
  %dtor.i681 = load ptr, ptr %dtorp.i680, align 8
  %741 = icmp eq ptr %dtor.i681, null
  br i1 %741, label %skip_dtor.i674, label %call_dtor.i682

call_dtor.i682:                                   ; preds = %read_dtor.i679
  tail call void %dtor.i681(ptr nonnull %708)
  br label %skip_dtor.i674

skip_dtor.i674:                                   ; preds = %call_dtor.i682, %read_dtor.i679, %lookup_desc.i675, %do_free.i671
  tail call void @free(ptr %hdr.i.i634)
  br label %bucle_arc_release.exit683

bucle_arc_release.exit683:                        ; preds = %bucle_arc_release.exit666, %skip_dtor.i674
  %hdr.i685 = getelementptr i8, ptr %696, i64 -16
  %rc.i686 = load i64, ptr %hdr.i685, align 4
  %rc1.i687 = add i64 %rc.i686, -1
  store i64 %rc1.i687, ptr %hdr.i685, align 4
  %742 = icmp eq i64 %rc1.i687, 0
  br i1 %742, label %do_free.i688, label %bucle_arc_release.exit700

do_free.i688:                                     ; preds = %bucle_arc_release.exit683
  %tidp.i689 = getelementptr i8, ptr %696, i64 -8
  %tid.i690 = load i32, ptr %tidp.i689, align 4
  %743 = add i32 %tid.i690, -1
  %744 = icmp ult i32 %743, 63
  br i1 %744, label %lookup_desc.i692, label %skip_dtor.i691

lookup_desc.i692:                                 ; preds = %do_free.i688
  %idx.i693 = zext nneg i32 %tid.i690 to i64
  %slot.i694 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i693
  %desc.i695 = load ptr, ptr %slot.i694, align 8
  %745 = icmp eq ptr %desc.i695, null
  br i1 %745, label %skip_dtor.i691, label %read_dtor.i696

read_dtor.i696:                                   ; preds = %lookup_desc.i692
  %dtorp.i697 = getelementptr inbounds nuw i8, ptr %desc.i695, i64 16
  %dtor.i698 = load ptr, ptr %dtorp.i697, align 8
  %746 = icmp eq ptr %dtor.i698, null
  br i1 %746, label %skip_dtor.i691, label %call_dtor.i699

call_dtor.i699:                                   ; preds = %read_dtor.i696
  tail call void %dtor.i698(ptr nonnull %696)
  br label %skip_dtor.i691

skip_dtor.i691:                                   ; preds = %call_dtor.i699, %read_dtor.i696, %lookup_desc.i692, %do_free.i688
  tail call void @free(ptr %hdr.i685)
  br label %bucle_arc_release.exit700

bucle_arc_release.exit700:                        ; preds = %bucle_arc_release.exit683, %skip_dtor.i691
  %rc.i703 = load i64, ptr %hdr.i.i, align 4
  %rc1.i704 = add i64 %rc.i703, -1
  store i64 %rc1.i704, ptr %hdr.i.i, align 4
  %747 = icmp eq i64 %rc1.i704, 0
  br i1 %747, label %do_free.i705, label %bucle_arc_release.exit717

do_free.i705:                                     ; preds = %bucle_arc_release.exit700
  %tidp.i706 = getelementptr i8, ptr %678, i64 -8
  %tid.i707 = load i32, ptr %tidp.i706, align 4
  %748 = add i32 %tid.i707, -1
  %749 = icmp ult i32 %748, 63
  br i1 %749, label %lookup_desc.i709, label %skip_dtor.i708

lookup_desc.i709:                                 ; preds = %do_free.i705
  %idx.i710 = zext nneg i32 %tid.i707 to i64
  %slot.i711 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i710
  %desc.i712 = load ptr, ptr %slot.i711, align 8
  %750 = icmp eq ptr %desc.i712, null
  br i1 %750, label %skip_dtor.i708, label %read_dtor.i713

read_dtor.i713:                                   ; preds = %lookup_desc.i709
  %dtorp.i714 = getelementptr inbounds nuw i8, ptr %desc.i712, i64 16
  %dtor.i715 = load ptr, ptr %dtorp.i714, align 8
  %751 = icmp eq ptr %dtor.i715, null
  br i1 %751, label %skip_dtor.i708, label %call_dtor.i716

call_dtor.i716:                                   ; preds = %read_dtor.i713
  tail call void %dtor.i715(ptr nonnull %678)
  br label %skip_dtor.i708

skip_dtor.i708:                                   ; preds = %call_dtor.i716, %read_dtor.i713, %lookup_desc.i709, %do_free.i705
  tail call void @free(ptr %hdr.i.i)
  br label %bucle_arc_release.exit717

bucle_arc_release.exit717:                        ; preds = %bucle_arc_release.exit700, %skip_dtor.i708
  %752 = load ptr, ptr @__bucle.src.1.s, align 8
  %753 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %754 = getelementptr inbounds nuw i8, ptr %753, i64 16
  %755 = load ptr, ptr %754, align 8, !tbaa !16
  store i8 101, ptr %755, align 1
  %756 = load ptr, ptr %754, align 8, !tbaa !16
  %757 = getelementptr inbounds nuw i8, ptr %756, i64 1
  store i8 0, ptr %757, align 1, !tbaa !21
  store i64 1, ptr %753, align 8, !tbaa !22
  %758 = icmp eq ptr %752, null
  br i1 %758, label %.thread994, label %760

.thread994:                                       ; preds = %bucle_arc_release.exit717
  %759 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  br label %pascal_string_concat.exit718

760:                                              ; preds = %bucle_arc_release.exit717
  %761 = load i64, ptr %752, align 8, !tbaa !22
  %762 = add i64 %761, 1
  %763 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %762)
  %764 = getelementptr inbounds nuw i8, ptr %752, i64 16
  %765 = load ptr, ptr %764, align 8, !tbaa !16
  br label %pascal_string_concat.exit718

pascal_string_concat.exit718:                     ; preds = %.thread994, %760
  %766 = phi ptr [ %763, %760 ], [ %759, %.thread994 ]
  %767 = phi i64 [ %762, %760 ], [ 1, %.thread994 ]
  %768 = phi i64 [ %761, %760 ], [ 0, %.thread994 ]
  %769 = phi ptr [ %765, %760 ], [ @kPascalEmptyStringData, %.thread994 ]
  %770 = getelementptr inbounds nuw i8, ptr %766, i64 16
  %771 = load ptr, ptr %770, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %771, ptr align 1 %769, i64 %768, i1 false)
  %772 = load ptr, ptr %770, align 8, !tbaa !16
  %773 = load ptr, ptr %754, align 8, !tbaa !16
  %774 = getelementptr inbounds i8, ptr %772, i64 %768
  %775 = load i8, ptr %773, align 1
  store i8 %775, ptr %774, align 1
  %776 = load ptr, ptr %770, align 8, !tbaa !16
  %777 = getelementptr inbounds i8, ptr %776, i64 %767
  store i8 0, ptr %777, align 1, !tbaa !21
  store i64 %767, ptr %766, align 8, !tbaa !22
  %778 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 5)
  %779 = getelementptr inbounds nuw i8, ptr %778, i64 16
  %780 = load ptr, ptr %779, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(5) %780, ptr noundef nonnull align 1 dereferenceable(5) @.str.lit.231, i64 5, i1 false)
  %781 = load ptr, ptr %779, align 8, !tbaa !16
  %782 = getelementptr inbounds nuw i8, ptr %781, i64 5
  store i8 0, ptr %782, align 1, !tbaa !21
  store i64 5, ptr %778, align 8, !tbaa !22
  %783 = load i64, ptr %766, align 8, !tbaa !22
  %784 = icmp eq i64 %783, 5
  br i1 %784, label %785, label %pascal_string_eq.exit

785:                                              ; preds = %pascal_string_concat.exit718
  %786 = load ptr, ptr %770, align 8, !tbaa !16
  %787 = load ptr, ptr %779, align 8, !tbaa !16
  %788 = tail call i32 @memcmp(ptr noundef nonnull dereferenceable(5) %786, ptr noundef nonnull dereferenceable(5) %787, i64 noundef 5)
  %789 = icmp ne i32 %788, 0
  br label %pascal_string_eq.exit

pascal_string_eq.exit:                            ; preds = %pascal_string_concat.exit718, %785
  %.not = phi i1 [ %789, %785 ], [ true, %pascal_string_concat.exit718 ]
  %hdr.i720 = getelementptr i8, ptr %778, i64 -16
  %rc.i721 = load i64, ptr %hdr.i720, align 4
  %rc1.i722 = add i64 %rc.i721, -1
  store i64 %rc1.i722, ptr %hdr.i720, align 4
  %790 = icmp eq i64 %rc1.i722, 0
  br i1 %790, label %do_free.i723, label %bucle_arc_release.exit735

do_free.i723:                                     ; preds = %pascal_string_eq.exit
  %tidp.i724 = getelementptr i8, ptr %778, i64 -8
  %tid.i725 = load i32, ptr %tidp.i724, align 4
  %791 = add i32 %tid.i725, -1
  %792 = icmp ult i32 %791, 63
  br i1 %792, label %lookup_desc.i727, label %skip_dtor.i726

lookup_desc.i727:                                 ; preds = %do_free.i723
  %idx.i728 = zext nneg i32 %tid.i725 to i64
  %slot.i729 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i728
  %desc.i730 = load ptr, ptr %slot.i729, align 8
  %793 = icmp eq ptr %desc.i730, null
  br i1 %793, label %skip_dtor.i726, label %read_dtor.i731

read_dtor.i731:                                   ; preds = %lookup_desc.i727
  %dtorp.i732 = getelementptr inbounds nuw i8, ptr %desc.i730, i64 16
  %dtor.i733 = load ptr, ptr %dtorp.i732, align 8
  %794 = icmp eq ptr %dtor.i733, null
  br i1 %794, label %skip_dtor.i726, label %call_dtor.i734

call_dtor.i734:                                   ; preds = %read_dtor.i731
  tail call void %dtor.i733(ptr nonnull %778)
  br label %skip_dtor.i726

skip_dtor.i726:                                   ; preds = %call_dtor.i734, %read_dtor.i731, %lookup_desc.i727, %do_free.i723
  tail call void @free(ptr %hdr.i720)
  br label %bucle_arc_release.exit735

bucle_arc_release.exit735:                        ; preds = %pascal_string_eq.exit, %skip_dtor.i726
  %hdr.i737 = getelementptr i8, ptr %766, i64 -16
  %rc.i738 = load i64, ptr %hdr.i737, align 4
  %rc1.i739 = add i64 %rc.i738, -1
  store i64 %rc1.i739, ptr %hdr.i737, align 4
  %795 = icmp eq i64 %rc1.i739, 0
  br i1 %795, label %do_free.i740, label %bucle_arc_release.exit752

do_free.i740:                                     ; preds = %bucle_arc_release.exit735
  %tidp.i741 = getelementptr i8, ptr %766, i64 -8
  %tid.i742 = load i32, ptr %tidp.i741, align 4
  %796 = add i32 %tid.i742, -1
  %797 = icmp ult i32 %796, 63
  br i1 %797, label %lookup_desc.i744, label %skip_dtor.i743

lookup_desc.i744:                                 ; preds = %do_free.i740
  %idx.i745 = zext nneg i32 %tid.i742 to i64
  %slot.i746 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i745
  %desc.i747 = load ptr, ptr %slot.i746, align 8
  %798 = icmp eq ptr %desc.i747, null
  br i1 %798, label %skip_dtor.i743, label %read_dtor.i748

read_dtor.i748:                                   ; preds = %lookup_desc.i744
  %dtorp.i749 = getelementptr inbounds nuw i8, ptr %desc.i747, i64 16
  %dtor.i750 = load ptr, ptr %dtorp.i749, align 8
  %799 = icmp eq ptr %dtor.i750, null
  br i1 %799, label %skip_dtor.i743, label %call_dtor.i751

call_dtor.i751:                                   ; preds = %read_dtor.i748
  tail call void %dtor.i750(ptr nonnull %766)
  br label %skip_dtor.i743

skip_dtor.i743:                                   ; preds = %call_dtor.i751, %read_dtor.i748, %lookup_desc.i744, %do_free.i740
  tail call void @free(ptr %hdr.i737)
  br label %bucle_arc_release.exit752

bucle_arc_release.exit752:                        ; preds = %bucle_arc_release.exit735, %skip_dtor.i743
  %hdr.i754 = getelementptr i8, ptr %753, i64 -16
  %rc.i755 = load i64, ptr %hdr.i754, align 4
  %rc1.i756 = add i64 %rc.i755, -1
  store i64 %rc1.i756, ptr %hdr.i754, align 4
  %800 = icmp eq i64 %rc1.i756, 0
  br i1 %800, label %do_free.i757, label %bucle_arc_release.exit769

do_free.i757:                                     ; preds = %bucle_arc_release.exit752
  %tidp.i758 = getelementptr i8, ptr %753, i64 -8
  %tid.i759 = load i32, ptr %tidp.i758, align 4
  %801 = add i32 %tid.i759, -1
  %802 = icmp ult i32 %801, 63
  br i1 %802, label %lookup_desc.i761, label %skip_dtor.i760

lookup_desc.i761:                                 ; preds = %do_free.i757
  %idx.i762 = zext nneg i32 %tid.i759 to i64
  %slot.i763 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i762
  %desc.i764 = load ptr, ptr %slot.i763, align 8
  %803 = icmp eq ptr %desc.i764, null
  br i1 %803, label %skip_dtor.i760, label %read_dtor.i765

read_dtor.i765:                                   ; preds = %lookup_desc.i761
  %dtorp.i766 = getelementptr inbounds nuw i8, ptr %desc.i764, i64 16
  %dtor.i767 = load ptr, ptr %dtorp.i766, align 8
  %804 = icmp eq ptr %dtor.i767, null
  br i1 %804, label %skip_dtor.i760, label %call_dtor.i768

call_dtor.i768:                                   ; preds = %read_dtor.i765
  tail call void %dtor.i767(ptr nonnull %753)
  br label %skip_dtor.i760

skip_dtor.i760:                                   ; preds = %call_dtor.i768, %read_dtor.i765, %lookup_desc.i761, %do_free.i757
  tail call void @free(ptr %hdr.i754)
  br label %bucle_arc_release.exit769

bucle_arc_release.exit769:                        ; preds = %bucle_arc_release.exit752, %skip_dtor.i760
  br i1 %.not, label %if.merge1, label %if.then0

if.then0:                                         ; preds = %bucle_arc_release.exit769
  %805 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 5)
  %806 = getelementptr inbounds nuw i8, ptr %805, i64 16
  %807 = load ptr, ptr %806, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(5) %807, ptr noundef nonnull align 1 dereferenceable(5) @.str.lit.237, i64 5, i1 false)
  %808 = load ptr, ptr %806, align 8, !tbaa !16
  %809 = getelementptr inbounds nuw i8, ptr %808, i64 5
  store i8 0, ptr %809, align 1, !tbaa !21
  store i64 5, ptr %805, align 8, !tbaa !22
  %810 = load ptr, ptr %806, align 8, !tbaa !16
  %811 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.37, ptr noundef %810) #22
  %putchar.i770 = tail call i32 @putchar(i32 10)
  %hdr.i772 = getelementptr i8, ptr %805, i64 -16
  %rc.i773 = load i64, ptr %hdr.i772, align 8
  %rc1.i774 = add i64 %rc.i773, -1
  store i64 %rc1.i774, ptr %hdr.i772, align 8
  %812 = icmp eq i64 %rc1.i774, 0
  br i1 %812, label %do_free.i775, label %if.merge1

do_free.i775:                                     ; preds = %if.then0
  %tidp.i776 = getelementptr i8, ptr %805, i64 -8
  %tid.i777 = load i32, ptr %tidp.i776, align 4
  %813 = add i32 %tid.i777, -1
  %814 = icmp ult i32 %813, 63
  br i1 %814, label %lookup_desc.i779, label %skip_dtor.i778

lookup_desc.i779:                                 ; preds = %do_free.i775
  %idx.i780 = zext nneg i32 %tid.i777 to i64
  %slot.i781 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i780
  %desc.i782 = load ptr, ptr %slot.i781, align 8
  %815 = icmp eq ptr %desc.i782, null
  br i1 %815, label %skip_dtor.i778, label %read_dtor.i783

read_dtor.i783:                                   ; preds = %lookup_desc.i779
  %dtorp.i784 = getelementptr inbounds nuw i8, ptr %desc.i782, i64 16
  %dtor.i785 = load ptr, ptr %dtorp.i784, align 8
  %816 = icmp eq ptr %dtor.i785, null
  br i1 %816, label %skip_dtor.i778, label %call_dtor.i786

call_dtor.i786:                                   ; preds = %read_dtor.i783
  tail call void %dtor.i785(ptr nonnull %805)
  br label %skip_dtor.i778

skip_dtor.i778:                                   ; preds = %call_dtor.i786, %read_dtor.i783, %lookup_desc.i779, %do_free.i775
  tail call void @free(ptr %hdr.i772)
  br label %if.merge1

if.merge1:                                        ; preds = %skip_dtor.i778, %if.then0, %bucle_arc_release.exit769
  %817 = load i64, ptr @__bucle.src.1.c, align 8
  %818 = load i64, ptr @__bucle.src.1.d, align 8
  %819 = tail call dereferenceable_or_null(3) ptr @malloc(i64 noundef 3) #23
  %820 = icmp eq ptr %819, null
  br i1 %820, label %821, label %bucle_string_view_concat.exit788

821:                                              ; preds = %if.merge1
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.17) #22
  unreachable

bucle_string_view_concat.exit788:                 ; preds = %if.merge1
  %822 = trunc i64 %818 to i8
  %823 = trunc i64 %817 to i8
  store i8 %823, ptr %819, align 1
  %824 = getelementptr inbounds nuw i8, ptr %819, i64 1
  store i8 %822, ptr %824, align 1
  %825 = getelementptr inbounds nuw i8, ptr %819, i64 2
  store i8 0, ptr %825, align 1, !tbaa !21
  %826 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 2)
  %827 = getelementptr inbounds nuw i8, ptr %826, i64 16
  %828 = load ptr, ptr %827, align 8, !tbaa !16
  %829 = load i16, ptr %819, align 1
  store i16 %829, ptr %828, align 1
  %830 = load ptr, ptr %827, align 8, !tbaa !16
  %831 = getelementptr inbounds nuw i8, ptr %830, i64 2
  store i8 0, ptr %831, align 1, !tbaa !21
  store i64 2, ptr %826, align 8, !tbaa !22
  tail call void @free(ptr noundef nonnull %819)
  %832 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 2)
  %833 = getelementptr inbounds nuw i8, ptr %832, i64 16
  %834 = load ptr, ptr %833, align 8, !tbaa !16
  store i16 31096, ptr %834, align 1
  %835 = load ptr, ptr %833, align 8, !tbaa !16
  %836 = getelementptr inbounds nuw i8, ptr %835, i64 2
  store i8 0, ptr %836, align 1, !tbaa !21
  store i64 2, ptr %832, align 8, !tbaa !22
  %837 = load i64, ptr %826, align 8, !tbaa !22
  %838 = icmp eq i64 %837, 2
  br i1 %838, label %839, label %pascal_string_eq.exit789

839:                                              ; preds = %bucle_string_view_concat.exit788
  %840 = load ptr, ptr %827, align 8, !tbaa !16
  %841 = load ptr, ptr %833, align 8, !tbaa !16
  %842 = tail call i32 @memcmp(ptr noundef nonnull dereferenceable(2) %840, ptr noundef nonnull dereferenceable(2) %841, i64 noundef 2)
  %843 = icmp ne i32 %842, 0
  br label %pascal_string_eq.exit789

pascal_string_eq.exit789:                         ; preds = %bucle_string_view_concat.exit788, %839
  %844 = phi i1 [ %843, %839 ], [ true, %bucle_string_view_concat.exit788 ]
  %hdr.i791 = getelementptr i8, ptr %832, i64 -16
  %rc.i792 = load i64, ptr %hdr.i791, align 4
  %rc1.i793 = add i64 %rc.i792, -1
  store i64 %rc1.i793, ptr %hdr.i791, align 4
  %845 = icmp eq i64 %rc1.i793, 0
  br i1 %845, label %do_free.i794, label %bucle_arc_release.exit806

do_free.i794:                                     ; preds = %pascal_string_eq.exit789
  %tidp.i795 = getelementptr i8, ptr %832, i64 -8
  %tid.i796 = load i32, ptr %tidp.i795, align 4
  %846 = add i32 %tid.i796, -1
  %847 = icmp ult i32 %846, 63
  br i1 %847, label %lookup_desc.i798, label %skip_dtor.i797

lookup_desc.i798:                                 ; preds = %do_free.i794
  %idx.i799 = zext nneg i32 %tid.i796 to i64
  %slot.i800 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i799
  %desc.i801 = load ptr, ptr %slot.i800, align 8
  %848 = icmp eq ptr %desc.i801, null
  br i1 %848, label %skip_dtor.i797, label %read_dtor.i802

read_dtor.i802:                                   ; preds = %lookup_desc.i798
  %dtorp.i803 = getelementptr inbounds nuw i8, ptr %desc.i801, i64 16
  %dtor.i804 = load ptr, ptr %dtorp.i803, align 8
  %849 = icmp eq ptr %dtor.i804, null
  br i1 %849, label %skip_dtor.i797, label %call_dtor.i805

call_dtor.i805:                                   ; preds = %read_dtor.i802
  tail call void %dtor.i804(ptr nonnull %832)
  br label %skip_dtor.i797

skip_dtor.i797:                                   ; preds = %call_dtor.i805, %read_dtor.i802, %lookup_desc.i798, %do_free.i794
  tail call void @free(ptr %hdr.i791)
  br label %bucle_arc_release.exit806

bucle_arc_release.exit806:                        ; preds = %pascal_string_eq.exit789, %skip_dtor.i797
  %hdr.i808 = getelementptr i8, ptr %826, i64 -16
  %rc.i809 = load i64, ptr %hdr.i808, align 4
  %rc1.i810 = add i64 %rc.i809, -1
  store i64 %rc1.i810, ptr %hdr.i808, align 4
  %850 = icmp eq i64 %rc1.i810, 0
  br i1 %850, label %do_free.i811, label %bucle_arc_release.exit823

do_free.i811:                                     ; preds = %bucle_arc_release.exit806
  %tidp.i812 = getelementptr i8, ptr %826, i64 -8
  %tid.i813 = load i32, ptr %tidp.i812, align 4
  %851 = add i32 %tid.i813, -1
  %852 = icmp ult i32 %851, 63
  br i1 %852, label %lookup_desc.i815, label %skip_dtor.i814

lookup_desc.i815:                                 ; preds = %do_free.i811
  %idx.i816 = zext nneg i32 %tid.i813 to i64
  %slot.i817 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i816
  %desc.i818 = load ptr, ptr %slot.i817, align 8
  %853 = icmp eq ptr %desc.i818, null
  br i1 %853, label %skip_dtor.i814, label %read_dtor.i819

read_dtor.i819:                                   ; preds = %lookup_desc.i815
  %dtorp.i820 = getelementptr inbounds nuw i8, ptr %desc.i818, i64 16
  %dtor.i821 = load ptr, ptr %dtorp.i820, align 8
  %854 = icmp eq ptr %dtor.i821, null
  br i1 %854, label %skip_dtor.i814, label %call_dtor.i822

call_dtor.i822:                                   ; preds = %read_dtor.i819
  tail call void %dtor.i821(ptr nonnull %826)
  br label %skip_dtor.i814

skip_dtor.i814:                                   ; preds = %call_dtor.i822, %read_dtor.i819, %lookup_desc.i815, %do_free.i811
  tail call void @free(ptr %hdr.i808)
  br label %bucle_arc_release.exit823

bucle_arc_release.exit823:                        ; preds = %bucle_arc_release.exit806, %skip_dtor.i814
  br i1 %844, label %if.then2, label %if.else4

if.then2:                                         ; preds = %bucle_arc_release.exit823
  %855 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 5)
  %856 = getelementptr inbounds nuw i8, ptr %855, i64 16
  %857 = load ptr, ptr %856, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(5) %857, ptr noundef nonnull align 1 dereferenceable(5) @.str.lit.263, i64 5, i1 false)
  %858 = load ptr, ptr %856, align 8, !tbaa !16
  %859 = getelementptr inbounds nuw i8, ptr %858, i64 5
  store i8 0, ptr %859, align 1, !tbaa !21
  store i64 5, ptr %855, align 8, !tbaa !22
  %860 = load ptr, ptr %856, align 8, !tbaa !16
  %861 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.37, ptr noundef %860) #22
  %putchar.i824 = tail call i32 @putchar(i32 10)
  %hdr.i826 = getelementptr i8, ptr %855, i64 -16
  %rc.i827 = load i64, ptr %hdr.i826, align 8
  %rc1.i828 = add i64 %rc.i827, -1
  store i64 %rc1.i828, ptr %hdr.i826, align 8
  %862 = icmp eq i64 %rc1.i828, 0
  br i1 %862, label %do_free.i829, label %if.merge3

do_free.i829:                                     ; preds = %if.then2
  %tidp.i830 = getelementptr i8, ptr %855, i64 -8
  %tid.i831 = load i32, ptr %tidp.i830, align 4
  %863 = add i32 %tid.i831, -1
  %864 = icmp ult i32 %863, 63
  br i1 %864, label %lookup_desc.i833, label %if.merge3.sink.split

lookup_desc.i833:                                 ; preds = %do_free.i829
  %idx.i834 = zext nneg i32 %tid.i831 to i64
  %slot.i835 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i834
  %desc.i836 = load ptr, ptr %slot.i835, align 8
  %865 = icmp eq ptr %desc.i836, null
  br i1 %865, label %if.merge3.sink.split, label %read_dtor.i837

read_dtor.i837:                                   ; preds = %lookup_desc.i833
  %dtorp.i838 = getelementptr inbounds nuw i8, ptr %desc.i836, i64 16
  %dtor.i839 = load ptr, ptr %dtorp.i838, align 8
  %866 = icmp eq ptr %dtor.i839, null
  br i1 %866, label %if.merge3.sink.split, label %call_dtor.i840

call_dtor.i840:                                   ; preds = %read_dtor.i837
  tail call void %dtor.i839(ptr nonnull %855)
  br label %if.merge3.sink.split

if.merge3.sink.split:                             ; preds = %do_free.i829, %lookup_desc.i833, %read_dtor.i837, %call_dtor.i840, %do_free.i883, %lookup_desc.i887, %read_dtor.i891, %call_dtor.i894
  %hdr.i880.sink = phi ptr [ %hdr.i880, %do_free.i883 ], [ %hdr.i880, %call_dtor.i894 ], [ %hdr.i880, %read_dtor.i891 ], [ %hdr.i880, %lookup_desc.i887 ], [ %hdr.i826, %call_dtor.i840 ], [ %hdr.i826, %read_dtor.i837 ], [ %hdr.i826, %lookup_desc.i833 ], [ %hdr.i826, %do_free.i829 ]
  tail call void @free(ptr %hdr.i880.sink)
  br label %if.merge3

if.merge3:                                        ; preds = %if.merge3.sink.split, %if.else4, %if.then2
  %867 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 0)
  %868 = getelementptr inbounds nuw i8, ptr %867, i64 16
  %869 = load ptr, ptr %868, align 8, !tbaa !16
  store i8 0, ptr %869, align 1, !tbaa !21
  store i64 0, ptr %867, align 8, !tbaa !22
  %hdr.i842 = getelementptr i8, ptr %867, i64 -16
  %rc.i843 = load i64, ptr %hdr.i842, align 8
  %870 = add i64 %rc.i843, 1
  store i64 %870, ptr %hdr.i842, align 8
  %871 = load ptr, ptr @__bucle.src.1.t, align 8
  %872 = icmp eq ptr %871, null
  br i1 %872, label %bucle_arc_release.exit860, label %do_release.i844

do_release.i844:                                  ; preds = %if.merge3
  %hdr.i845 = getelementptr i8, ptr %871, i64 -16
  %rc.i846 = load i64, ptr %hdr.i845, align 4
  %rc1.i847 = add i64 %rc.i846, -1
  store i64 %rc1.i847, ptr %hdr.i845, align 4
  %873 = icmp eq i64 %rc1.i847, 0
  br i1 %873, label %do_free.i848, label %bucle_arc_release.exit860

do_free.i848:                                     ; preds = %do_release.i844
  %tidp.i849 = getelementptr i8, ptr %871, i64 -8
  %tid.i850 = load i32, ptr %tidp.i849, align 4
  %874 = add i32 %tid.i850, -1
  %875 = icmp ult i32 %874, 63
  br i1 %875, label %lookup_desc.i852, label %skip_dtor.i851

lookup_desc.i852:                                 ; preds = %do_free.i848
  %idx.i853 = zext nneg i32 %tid.i850 to i64
  %slot.i854 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i853
  %desc.i855 = load ptr, ptr %slot.i854, align 8
  %876 = icmp eq ptr %desc.i855, null
  br i1 %876, label %skip_dtor.i851, label %read_dtor.i856

read_dtor.i856:                                   ; preds = %lookup_desc.i852
  %dtorp.i857 = getelementptr inbounds nuw i8, ptr %desc.i855, i64 16
  %dtor.i858 = load ptr, ptr %dtorp.i857, align 8
  %877 = icmp eq ptr %dtor.i858, null
  br i1 %877, label %skip_dtor.i851, label %call_dtor.i859

call_dtor.i859:                                   ; preds = %read_dtor.i856
  tail call void %dtor.i858(ptr nonnull %871)
  br label %skip_dtor.i851

skip_dtor.i851:                                   ; preds = %call_dtor.i859, %read_dtor.i856, %lookup_desc.i852, %do_free.i848
  tail call void @free(ptr %hdr.i845)
  br label %bucle_arc_release.exit860

bucle_arc_release.exit860:                        ; preds = %if.merge3, %do_release.i844, %skip_dtor.i851
  store ptr %867, ptr @__bucle.src.1.t, align 8
  %rc.i863 = load i64, ptr %hdr.i842, align 4
  %rc1.i864 = add i64 %rc.i863, -1
  store i64 %rc1.i864, ptr %hdr.i842, align 4
  %878 = icmp eq i64 %rc1.i864, 0
  br i1 %878, label %do_free.i865, label %bucle_arc_release.exit877

do_free.i865:                                     ; preds = %bucle_arc_release.exit860
  %tidp.i866 = getelementptr i8, ptr %867, i64 -8
  %tid.i867 = load i32, ptr %tidp.i866, align 4
  %879 = add i32 %tid.i867, -1
  %880 = icmp ult i32 %879, 63
  br i1 %880, label %lookup_desc.i869, label %skip_dtor.i868

lookup_desc.i869:                                 ; preds = %do_free.i865
  %idx.i870 = zext nneg i32 %tid.i867 to i64
  %slot.i871 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i870
  %desc.i872 = load ptr, ptr %slot.i871, align 8
  %881 = icmp eq ptr %desc.i872, null
  br i1 %881, label %skip_dtor.i868, label %read_dtor.i873

read_dtor.i873:                                   ; preds = %lookup_desc.i869
  %dtorp.i874 = getelementptr inbounds nuw i8, ptr %desc.i872, i64 16
  %dtor.i875 = load ptr, ptr %dtorp.i874, align 8
  %882 = icmp eq ptr %dtor.i875, null
  br i1 %882, label %skip_dtor.i868, label %call_dtor.i876

call_dtor.i876:                                   ; preds = %read_dtor.i873
  tail call void %dtor.i875(ptr nonnull %867)
  br label %skip_dtor.i868

skip_dtor.i868:                                   ; preds = %call_dtor.i876, %read_dtor.i873, %lookup_desc.i869, %do_free.i865
  tail call void @free(ptr %hdr.i842)
  br label %bucle_arc_release.exit877

bucle_arc_release.exit877:                        ; preds = %bucle_arc_release.exit860, %skip_dtor.i868
  store i64 1, ptr @__bucle.src.1.i, align 8
  br label %for.body6

if.else4:                                         ; preds = %bucle_arc_release.exit823
  %883 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 4)
  %884 = getelementptr inbounds nuw i8, ptr %883, i64 16
  %885 = load ptr, ptr %884, align 8, !tbaa !16
  store i32 1919508848, ptr %885, align 1
  %886 = load ptr, ptr %884, align 8, !tbaa !16
  %887 = getelementptr inbounds nuw i8, ptr %886, i64 4
  store i8 0, ptr %887, align 1, !tbaa !21
  store i64 4, ptr %883, align 8, !tbaa !22
  %888 = load ptr, ptr %884, align 8, !tbaa !16
  %889 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.37, ptr noundef %888) #22
  %putchar.i878 = tail call i32 @putchar(i32 10)
  %hdr.i880 = getelementptr i8, ptr %883, i64 -16
  %rc.i881 = load i64, ptr %hdr.i880, align 8
  %rc1.i882 = add i64 %rc.i881, -1
  store i64 %rc1.i882, ptr %hdr.i880, align 8
  %890 = icmp eq i64 %rc1.i882, 0
  br i1 %890, label %do_free.i883, label %if.merge3

do_free.i883:                                     ; preds = %if.else4
  %tidp.i884 = getelementptr i8, ptr %883, i64 -8
  %tid.i885 = load i32, ptr %tidp.i884, align 4
  %891 = add i32 %tid.i885, -1
  %892 = icmp ult i32 %891, 63
  br i1 %892, label %lookup_desc.i887, label %if.merge3.sink.split

lookup_desc.i887:                                 ; preds = %do_free.i883
  %idx.i888 = zext nneg i32 %tid.i885 to i64
  %slot.i889 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i888
  %desc.i890 = load ptr, ptr %slot.i889, align 8
  %893 = icmp eq ptr %desc.i890, null
  br i1 %893, label %if.merge3.sink.split, label %read_dtor.i891

read_dtor.i891:                                   ; preds = %lookup_desc.i887
  %dtorp.i892 = getelementptr inbounds nuw i8, ptr %desc.i890, i64 16
  %dtor.i893 = load ptr, ptr %dtorp.i892, align 8
  %894 = icmp eq ptr %dtor.i893, null
  br i1 %894, label %if.merge3.sink.split, label %call_dtor.i894

call_dtor.i894:                                   ; preds = %read_dtor.i891
  tail call void %dtor.i893(ptr nonnull %883)
  br label %if.merge3.sink.split

for.body6:                                        ; preds = %bucle_arc_release.exit877, %bucle_arc_release.exit949
  %895 = load ptr, ptr @__bucle.src.1.t, align 8
  %896 = tail call fastcc ptr @__bucle.src.4.wrap(ptr %895)
  %897 = load i64, ptr @__bucle.src.1.c, align 8
  %898 = trunc i64 %897 to i8
  %899 = getelementptr inbounds nuw i8, ptr %896, i64 16
  %900 = load ptr, ptr %899, align 8, !tbaa !16
  %901 = load i64, ptr %896, align 8, !tbaa !22
  %902 = add i64 %901, 1
  %903 = add i64 %901, 2
  %904 = icmp sgt i64 %903, -1
  br i1 %904, label %906, label %905

905:                                              ; preds = %for.body6
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.17, i64 noundef %903) #22
  unreachable

906:                                              ; preds = %for.body6
  %907 = tail call i64 @llvm.umax.i64(i64 %903, i64 1)
  %908 = tail call ptr @malloc(i64 noundef %907) #23
  %.not998.not.not = icmp eq ptr %908, null
  br i1 %.not998.not.not, label %909, label %bucle_string_view_concat.exit896

909:                                              ; preds = %906
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.17) #22
  unreachable

bucle_string_view_concat.exit896:                 ; preds = %906
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %908, ptr readonly align 1 %900, i64 %901, i1 false)
  %910 = getelementptr inbounds i8, ptr %908, i64 %901
  store i8 %898, ptr %910, align 1
  %911 = getelementptr inbounds i8, ptr %908, i64 %902
  store i8 0, ptr %911, align 1, !tbaa !21
  %912 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %902)
  %913 = getelementptr inbounds nuw i8, ptr %912, i64 16
  %914 = load ptr, ptr %913, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %914, ptr nonnull readonly align 1 %908, i64 %902, i1 false)
  %915 = load ptr, ptr %913, align 8, !tbaa !16
  %916 = getelementptr inbounds i8, ptr %915, i64 %902
  store i8 0, ptr %916, align 1, !tbaa !21
  store i64 %902, ptr %912, align 8, !tbaa !22
  tail call void @free(ptr noundef nonnull %908)
  %hdr.i897 = getelementptr i8, ptr %912, i64 -16
  %rc.i898 = load i64, ptr %hdr.i897, align 8
  %917 = add i64 %rc.i898, 1
  store i64 %917, ptr %hdr.i897, align 8
  %918 = load ptr, ptr @__bucle.src.1.t, align 8
  %919 = icmp eq ptr %918, null
  br i1 %919, label %bucle_arc_release.exit915, label %do_release.i899

do_release.i899:                                  ; preds = %bucle_string_view_concat.exit896
  %hdr.i900 = getelementptr i8, ptr %918, i64 -16
  %rc.i901 = load i64, ptr %hdr.i900, align 4
  %rc1.i902 = add i64 %rc.i901, -1
  store i64 %rc1.i902, ptr %hdr.i900, align 4
  %920 = icmp eq i64 %rc1.i902, 0
  br i1 %920, label %do_free.i903, label %bucle_arc_release.exit915

do_free.i903:                                     ; preds = %do_release.i899
  %tidp.i904 = getelementptr i8, ptr %918, i64 -8
  %tid.i905 = load i32, ptr %tidp.i904, align 4
  %921 = add i32 %tid.i905, -1
  %922 = icmp ult i32 %921, 63
  br i1 %922, label %lookup_desc.i907, label %skip_dtor.i906

lookup_desc.i907:                                 ; preds = %do_free.i903
  %idx.i908 = zext nneg i32 %tid.i905 to i64
  %slot.i909 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i908
  %desc.i910 = load ptr, ptr %slot.i909, align 8
  %923 = icmp eq ptr %desc.i910, null
  br i1 %923, label %skip_dtor.i906, label %read_dtor.i911

read_dtor.i911:                                   ; preds = %lookup_desc.i907
  %dtorp.i912 = getelementptr inbounds nuw i8, ptr %desc.i910, i64 16
  %dtor.i913 = load ptr, ptr %dtorp.i912, align 8
  %924 = icmp eq ptr %dtor.i913, null
  br i1 %924, label %skip_dtor.i906, label %call_dtor.i914

call_dtor.i914:                                   ; preds = %read_dtor.i911
  tail call void %dtor.i913(ptr nonnull %918)
  br label %skip_dtor.i906

skip_dtor.i906:                                   ; preds = %call_dtor.i914, %read_dtor.i911, %lookup_desc.i907, %do_free.i903
  tail call void @free(ptr %hdr.i900)
  br label %bucle_arc_release.exit915

bucle_arc_release.exit915:                        ; preds = %bucle_string_view_concat.exit896, %do_release.i899, %skip_dtor.i906
  store ptr %912, ptr @__bucle.src.1.t, align 8
  %rc.i918 = load i64, ptr %hdr.i897, align 4
  %rc1.i919 = add i64 %rc.i918, -1
  store i64 %rc1.i919, ptr %hdr.i897, align 4
  %925 = icmp eq i64 %rc1.i919, 0
  br i1 %925, label %do_free.i920, label %bucle_arc_release.exit932

do_free.i920:                                     ; preds = %bucle_arc_release.exit915
  %tidp.i921 = getelementptr i8, ptr %912, i64 -8
  %tid.i922 = load i32, ptr %tidp.i921, align 4
  %926 = add i32 %tid.i922, -1
  %927 = icmp ult i32 %926, 63
  br i1 %927, label %lookup_desc.i924, label %skip_dtor.i923

lookup_desc.i924:                                 ; preds = %do_free.i920
  %idx.i925 = zext nneg i32 %tid.i922 to i64
  %slot.i926 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i925
  %desc.i927 = load ptr, ptr %slot.i926, align 8
  %928 = icmp eq ptr %desc.i927, null
  br i1 %928, label %skip_dtor.i923, label %read_dtor.i928

read_dtor.i928:                                   ; preds = %lookup_desc.i924
  %dtorp.i929 = getelementptr inbounds nuw i8, ptr %desc.i927, i64 16
  %dtor.i930 = load ptr, ptr %dtorp.i929, align 8
  %929 = icmp eq ptr %dtor.i930, null
  br i1 %929, label %skip_dtor.i923, label %call_dtor.i931

call_dtor.i931:                                   ; preds = %read_dtor.i928
  tail call void %dtor.i930(ptr nonnull %912)
  br label %skip_dtor.i923

skip_dtor.i923:                                   ; preds = %call_dtor.i931, %read_dtor.i928, %lookup_desc.i924, %do_free.i920
  tail call void @free(ptr %hdr.i897)
  br label %bucle_arc_release.exit932

bucle_arc_release.exit932:                        ; preds = %bucle_arc_release.exit915, %skip_dtor.i923
  %hdr.i934 = getelementptr i8, ptr %896, i64 -16
  %rc.i935 = load i64, ptr %hdr.i934, align 4
  %rc1.i936 = add i64 %rc.i935, -1
  store i64 %rc1.i936, ptr %hdr.i934, align 4
  %930 = icmp eq i64 %rc1.i936, 0
  br i1 %930, label %do_free.i937, label %bucle_arc_release.exit949

do_free.i937:                                     ; preds = %bucle_arc_release.exit932
  %tidp.i938 = getelementptr i8, ptr %896, i64 -8
  %tid.i939 = load i32, ptr %tidp.i938, align 4
  %931 = add i32 %tid.i939, -1
  %932 = icmp ult i32 %931, 63
  br i1 %932, label %lookup_desc.i941, label %skip_dtor.i940

lookup_desc.i941:                                 ; preds = %do_free.i937
  %idx.i942 = zext nneg i32 %tid.i939 to i64
  %slot.i943 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i942
  %desc.i944 = load ptr, ptr %slot.i943, align 8
  %933 = icmp eq ptr %desc.i944, null
  br i1 %933, label %skip_dtor.i940, label %read_dtor.i945

read_dtor.i945:                                   ; preds = %lookup_desc.i941
  %dtorp.i946 = getelementptr inbounds nuw i8, ptr %desc.i944, i64 16
  %dtor.i947 = load ptr, ptr %dtorp.i946, align 8
  %934 = icmp eq ptr %dtor.i947, null
  br i1 %934, label %skip_dtor.i940, label %call_dtor.i948

call_dtor.i948:                                   ; preds = %read_dtor.i945
  tail call void %dtor.i947(ptr nonnull %896)
  br label %skip_dtor.i940

skip_dtor.i940:                                   ; preds = %call_dtor.i948, %read_dtor.i945, %lookup_desc.i941, %do_free.i937
  tail call void @free(ptr %hdr.i934)
  br label %bucle_arc_release.exit949

bucle_arc_release.exit949:                        ; preds = %bucle_arc_release.exit932, %skip_dtor.i940
  %935 = load i64, ptr @__bucle.src.1.i, align 8
  %936 = add i64 %935, 1
  store i64 %936, ptr @__bucle.src.1.i, align 8
  %937 = icmp slt i64 %936, 4
  br i1 %937, label %for.body6, label %for.exit8

for.exit8:                                        ; preds = %bucle_arc_release.exit949
  %938 = load ptr, ptr @__bucle.src.1.t, align 8
  %939 = icmp eq ptr %938, null
  br i1 %939, label %write_cstr.exit950, label %940

940:                                              ; preds = %for.exit8
  %941 = getelementptr inbounds nuw i8, ptr %938, i64 16
  %942 = load ptr, ptr %941, align 8, !tbaa !16
  br label %write_cstr.exit950

write_cstr.exit950:                               ; preds = %for.exit8, %940
  %943 = phi ptr [ %942, %940 ], [ @kPascalEmptyStringData, %for.exit8 ]
  %944 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.37, ptr noundef %943) #22
  %putchar.i951 = tail call i32 @putchar(i32 10)
  %945 = load ptr, ptr @__bucle.src.1.s, align 8
  %946 = icmp eq ptr %945, null
  br i1 %946, label %bucle_arc_release.exit968, label %do_release.i952

do_release.i952:                                  ; preds = %write_cstr.exit950
  %hdr.i953 = getelementptr i8, ptr %945, i64 -16
  %rc.i954 = load i64, ptr %hdr.i953, align 4
  %rc1.i955 = add i64 %rc.i954, -1
  store i64 %rc1.i955, ptr %hdr.i953, align 4
  %947 = icmp eq i64 %rc1.i955, 0
  br i1 %947, label %do_free.i956, label %bucle_arc_release.exit968

do_free.i956:                                     ; preds = %do_release.i952
  %tidp.i957 = getelementptr i8, ptr %945, i64 -8
  %tid.i958 = load i32, ptr %tidp.i957, align 4
  %948 = add i32 %tid.i958, -1
  %949 = icmp ult i32 %948, 63
  br i1 %949, label %lookup_desc.i960, label %skip_dtor.i959

lookup_desc.i960:                                 ; preds = %do_free.i956
  %idx.i961 = zext nneg i32 %tid.i958 to i64
  %slot.i962 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i961
  %desc.i963 = load ptr, ptr %slot.i962, align 8
  %950 = icmp eq ptr %desc.i963, null
  br i1 %950, label %skip_dtor.i959, label %read_dtor.i964

read_dtor.i964:                                   ; preds = %lookup_desc.i960
  %dtorp.i965 = getelementptr inbounds nuw i8, ptr %desc.i963, i64 16
  %dtor.i966 = load ptr, ptr %dtorp.i965, align 8
  %951 = icmp eq ptr %dtor.i966, null
  br i1 %951, label %skip_dtor.i959, label %call_dtor.i967

call_dtor.i967:                                   ; preds = %read_dtor.i964
  tail call void %dtor.i966(ptr nonnull %945)
  br label %skip_dtor.i959

skip_dtor.i959:                                   ; preds = %call_dtor.i967, %read_dtor.i964, %lookup_desc.i960, %do_free.i956
  tail call void @free(ptr %hdr.i953)
  br label %bucle_arc_release.exit968

bucle_arc_release.exit968:                        ; preds = %write_cstr.exit950, %do_release.i952, %skip_dtor.i959
  %952 = load ptr, ptr @__bucle.src.1.t, align 8
  %953 = icmp eq ptr %952, null
  br i1 %953, label %bucle_arc_release.exit985, label %do_release.i969

do_release.i969:                                  ; preds = %bucle_arc_release.exit968
  %hdr.i970 = getelementptr i8, ptr %952, i64 -16
  %rc.i971 = load i64, ptr %hdr.i970, align 4
  %rc1.i972 = add i64 %rc.i971, -1
  store i64 %rc1.i972, ptr %hdr.i970, align 4
  %954 = icmp eq i64 %rc1.i972, 0
  br i1 %954, label %do_free.i973, label %bucle_arc_release.exit985

do_free.i973:                                     ; preds = %do_release.i969
  %tidp.i974 = getelementptr i8, ptr %952, i64 -8
  %tid.i975 = load i32, ptr %tidp.i974, align 4
  %955 = add i32 %tid.i975, -1
  %956 = icmp ult i32 %955, 63
  br i1 %956, label %lookup_desc.i977, label %skip_dtor.i976

lookup_desc.i977:                                 ; preds = %do_free.i973
  %idx.i978 = zext nneg i32 %tid.i975 to i64
  %slot.i979 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i978
  %desc.i980 = load ptr, ptr %slot.i979, align 8
  %957 = icmp eq ptr %desc.i980, null
  br i1 %957, label %skip_dtor.i976, label %read_dtor.i981

read_dtor.i981:                                   ; preds = %lookup_desc.i977
  %dtorp.i982 = getelementptr inbounds nuw i8, ptr %desc.i980, i64 16
  %dtor.i983 = load ptr, ptr %dtorp.i982, align 8
  %958 = icmp eq ptr %dtor.i983, null
  br i1 %958, label %skip_dtor.i976, label %call_dtor.i984

call_dtor.i984:                                   ; preds = %read_dtor.i981
  tail call void %dtor.i983(ptr nonnull %952)
  br label %skip_dtor.i976

skip_dtor.i976:                                   ; preds = %call_dtor.i984, %read_dtor.i981, %lookup_desc.i977, %do_free.i973
  tail call void @free(ptr %hdr.i970)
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
  %5 = load ptr, ptr %4, align 8, !tbaa !16
  store i8 91, ptr %5, align 1
  %6 = load ptr, ptr %4, align 8, !tbaa !16
  %7 = getelementptr inbounds nuw i8, ptr %6, i64 1
  store i8 0, ptr %7, align 1, !tbaa !21
  store i64 1, ptr %3, align 8, !tbaa !22
  br i1 %1, label %10, label %8

8:                                                ; preds = %bucle_arc_retain.exit
  %9 = load i64, ptr %0, align 8, !tbaa !22
  br label %10

10:                                               ; preds = %8, %bucle_arc_retain.exit
  %11 = phi i64 [ %9, %8 ], [ 0, %bucle_arc_retain.exit ]
  %12 = add i64 %11, 1
  %13 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %12)
  %14 = getelementptr inbounds nuw i8, ptr %13, i64 16
  %15 = load ptr, ptr %14, align 8, !tbaa !16
  %16 = load ptr, ptr %4, align 8, !tbaa !16
  %17 = load i8, ptr %16, align 1
  store i8 %17, ptr %15, align 1
  %18 = load ptr, ptr %14, align 8, !tbaa !16
  br i1 %1, label %pascal_string_concat.exit, label %19

19:                                               ; preds = %10
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %21 = load ptr, ptr %20, align 8, !tbaa !16
  br label %pascal_string_concat.exit

pascal_string_concat.exit:                        ; preds = %10, %19
  %22 = phi ptr [ %21, %19 ], [ @kPascalEmptyStringData, %10 ]
  %23 = getelementptr inbounds nuw i8, ptr %18, i64 1
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %23, ptr align 1 %22, i64 %11, i1 false)
  %24 = load ptr, ptr %14, align 8, !tbaa !16
  %25 = getelementptr inbounds i8, ptr %24, i64 %12
  store i8 0, ptr %25, align 1, !tbaa !21
  store i64 %12, ptr %13, align 8, !tbaa !22
  %26 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %27 = getelementptr inbounds nuw i8, ptr %26, i64 16
  %28 = load ptr, ptr %27, align 8, !tbaa !16
  store i8 93, ptr %28, align 1
  %29 = load ptr, ptr %27, align 8, !tbaa !16
  %30 = getelementptr inbounds nuw i8, ptr %29, i64 1
  store i8 0, ptr %30, align 1, !tbaa !21
  store i64 1, ptr %26, align 8, !tbaa !22
  %31 = load i64, ptr %13, align 8, !tbaa !22
  %32 = add i64 %31, 1
  %33 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %32)
  %34 = getelementptr inbounds nuw i8, ptr %33, i64 16
  %35 = load ptr, ptr %34, align 8, !tbaa !16
  %36 = load ptr, ptr %14, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %35, ptr align 1 %36, i64 %31, i1 false)
  %37 = load ptr, ptr %34, align 8, !tbaa !16
  %38 = load ptr, ptr %27, align 8, !tbaa !16
  %39 = getelementptr inbounds i8, ptr %37, i64 %31
  %40 = load i8, ptr %38, align 1
  store i8 %40, ptr %39, align 1
  %41 = load ptr, ptr %34, align 8, !tbaa !16
  %42 = getelementptr inbounds i8, ptr %41, i64 %32
  store i8 0, ptr %42, align 1, !tbaa !21
  store i64 %32, ptr %33, align 8, !tbaa !22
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
  tail call void @free(ptr %hdr.i5)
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
  tail call void @free(ptr %hdr.i9)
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
  tail call void @free(ptr %hdr.i25)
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
  tail call void @free(ptr %hdr.i41)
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
  tail call void @free(ptr %hdr.i57)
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
  tail call void @free(ptr %hdr)
  br label %exit

exit:                                             ; preds = %skip_dtor, %do_release, %entry
  ret void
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

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @pascal_string_length(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #11 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %5, label %3

3:                                                ; preds = %1
  %4 = load i64, ptr %0, align 8, !tbaa !22
  br label %5

5:                                                ; preds = %1, %3
  %6 = phi i64 [ %4, %3 ], [ 0, %1 ]
  ret i64 %6
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i64 0, 2) i64 @pascal_string_eq(ptr noundef readonly captures(address_is_null) %0, ptr noundef readonly captures(address_is_null) %1) local_unnamed_addr #12 {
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
  %13 = icmp eq i64 %7, %12
  br i1 %13, label %14, label %28

14:                                               ; preds = %11
  br i1 %3, label %18, label %15

15:                                               ; preds = %14
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %17 = load ptr, ptr %16, align 8, !tbaa !16
  br label %18

18:                                               ; preds = %14, %15
  %19 = phi ptr [ %17, %15 ], [ @kPascalEmptyStringData, %14 ]
  br i1 %8, label %23, label %20

20:                                               ; preds = %18
  %21 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %22 = load ptr, ptr %21, align 8, !tbaa !16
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
declare dso_local i32 @memcmp(ptr noundef captures(none), ptr noundef captures(none), i64 noundef) local_unnamed_addr #13

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local ptr @bucle_string_arc_data(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #11 {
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
define dso_local i64 @bucle_string_arc_length(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #11 {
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
define dso_local noundef ptr @bucle_string_arc_length_address(ptr noundef readnone returned captures(ret: address, provenance) %0) local_unnamed_addr #14 {
  ret ptr %0
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @bucle_string_arc_capacity(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #11 {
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
define dso_local void @bucle_string_arc_reserve(ptr noundef captures(none) %0, i64 noundef %1) local_unnamed_addr #15 {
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
declare dso_local noalias noundef ptr @realloc(ptr allocptr noundef captures(none), i64 noundef) local_unnamed_addr #16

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
  %8 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.37, ptr noundef %7) #22
  ret void
}

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #17

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local nonnull ptr @bucle_fixed_string_data(ptr noundef readnone captures(ret: address, provenance) %0) local_unnamed_addr #14 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 4
  ret ptr %2
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i64 0, 4294967296) i64 @bucle_fixed_string_length(ptr noundef readonly captures(none) %0) local_unnamed_addr #11 {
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
define internal fastcc void @bucle_fixed_string_capacity_error(i64 noundef %0, i64 noundef %1) unnamed_addr #18 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.37, ptr noundef nonnull @.str.3) #22
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %0) #22
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.37, ptr noundef nonnull @.str.4) #22
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %1) #22
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #25
  unreachable
}

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #19

; Function Attrs: nofree nounwind uwtable
define dso_local void @bucle_fixed_string_from_arc(ptr noundef writeonly captures(none) %0, i64 noundef %1, ptr noundef readonly captures(address_is_null) %2) local_unnamed_addr #9 {
  %4 = icmp eq ptr %2, null
  br i1 %4, label %bucle_string_arc_length.exit, label %bucle_string_arc_length.exit.thread

bucle_string_arc_length.exit:                     ; preds = %3
  %5 = icmp slt i64 %1, 0
  br i1 %5, label %8, label %bucle_string_arc_data.exit

bucle_string_arc_length.exit.thread:              ; preds = %3
  %6 = load i64, ptr %2, align 8, !tbaa !22
  %7 = icmp sgt i64 %6, %1
  br i1 %7, label %8, label %10

8:                                                ; preds = %bucle_string_arc_length.exit.thread, %bucle_string_arc_length.exit
  %9 = phi i64 [ %6, %bucle_string_arc_length.exit.thread ], [ 0, %bucle_string_arc_length.exit ]
  tail call fastcc void @bucle_fixed_string_capacity_error(i64 noundef %9, i64 noundef %1)
  unreachable

10:                                               ; preds = %bucle_string_arc_length.exit.thread
  %11 = getelementptr inbounds nuw i8, ptr %2, i64 16
  %12 = load ptr, ptr %11, align 8, !tbaa !16
  br label %bucle_string_arc_data.exit

bucle_string_arc_data.exit:                       ; preds = %bucle_string_arc_length.exit, %10
  %13 = phi i64 [ %6, %10 ], [ 0, %bucle_string_arc_length.exit ]
  %14 = phi ptr [ %12, %10 ], [ @kPascalEmptyStringData, %bucle_string_arc_length.exit ]
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 4
  %16 = add i64 %13, 1
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %15, ptr align 1 %14, i64 %16, i1 false)
  %17 = trunc i64 %13 to i32
  store i32 %17, ptr %0, align 4, !tbaa !7
  ret void
}

; Function Attrs: nounwind uwtable
define dso_local noundef nonnull ptr @bucle_string_view_concat(ptr noundef readonly captures(none) %0, i64 noundef %1, ptr noundef readonly captures(none) %2, i64 noundef %3) local_unnamed_addr #15 {
  %5 = add i64 %3, %1
  %6 = add i64 %5, 1
  %7 = icmp slt i64 %6, 0
  br i1 %7, label %8, label %9

8:                                                ; preds = %4
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.17, i64 noundef %6) #22
  unreachable

9:                                                ; preds = %4
  %10 = tail call i64 @llvm.umax.i64(i64 %6, i64 1)
  %11 = tail call ptr @malloc(i64 noundef %10) #23
  %12 = icmp eq ptr %11, null
  br i1 %12, label %13, label %14

13:                                               ; preds = %9
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.17) #22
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
define dso_local void @bucle_fixed_string_print(ptr noundef %0) local_unnamed_addr #9 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 4
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.37, ptr noundef nonnull %2) #22
  ret void
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #18 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.37, ptr noundef nonnull @.str.32) #22
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.37, ptr noundef %0) #22
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.43)
  tail call void @exit(i32 noundef 1) #25
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #18 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.37, ptr noundef nonnull @.str.2.34) #22
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.37, ptr noundef %0) #22
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.37, ptr noundef nonnull @.str.3.35) #22
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %1) #22
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.44)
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
attributes #11 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #12 = { mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #13 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: read) "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #14 = { mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #15 = { nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #16 = { mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #17 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #18 = { cold nofree noreturn nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #19 = { nofree noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #20 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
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
