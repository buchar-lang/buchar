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
@.str.1.18 = private unnamed_addr constant [20 x i8] c"fixed string.insert\00", align 1
@.str.2.19 = private unnamed_addr constant [55 x i8] c"runtime error: fixed-string capacity exceeded (length=\00", align 1
@.str.3 = private unnamed_addr constant [12 x i8] c", capacity=\00", align 1
@.str.42 = private unnamed_addr constant [34 x i8] c"runtime error: out of memory in '\00", align 1
@.str.2.44 = private unnamed_addr constant [17 x i8] c"runtime error: '\00", align 1
@.str.3.45 = private unnamed_addr constant [15 x i8] c"' cannot hold \00", align 1
@.fmt.i64 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@.fmt.bool = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@.str.true = private unnamed_addr constant [5 x i8] c"true\00", align 1
@.str.false = private unnamed_addr constant [6 x i8] c"false\00", align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat
@.bucle_arc_site = private unnamed_addr constant [18 x i8] c"ARC type registry\00", align 1
@str = private unnamed_addr constant [2 x i8] c")\00", align 1
@str.53 = private unnamed_addr constant [2 x i8] c"'\00", align 1
@str.54 = private unnamed_addr constant [10 x i8] c" elements\00", align 1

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
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(5) %8, ptr noundef nonnull align 1 dereferenceable(5) @.str.lit.13, i64 5, i1 false)
  %9 = load ptr, ptr %7, align 8, !tbaa !16
  %10 = getelementptr inbounds nuw i8, ptr %9, i64 5
  store i8 0, ptr %10, align 1, !tbaa !21
  store i64 5, ptr %6, align 8, !tbaa !22
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(6) getelementptr inbounds nuw (i8, ptr @__bucle.src.5.fixed, i64 4), ptr noundef nonnull align 1 dereferenceable(6) @.str.lit.13, i64 6, i1 false)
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
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(5) %18, ptr noundef nonnull align 1 dereferenceable(5) @.str.lit.13, i64 5, i1 false)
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
  %34 = load i32, ptr @__bucle.src.5.fixed, align 16, !tbaa !7
  %35 = zext i32 %34 to i64
  %36 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %35)
  %putchar.i = tail call i32 @putchar(i32 10)
  %37 = load ptr, ptr @__bucle.src.8.arcvalue, align 8
  %38 = load i32, ptr @__bucle.src.5.fixed, align 16, !tbaa !7
  %39 = zext i32 %38 to i64
  %40 = icmp eq ptr %37, null
  br i1 %40, label %bucle_string_arc_length.exit, label %41

41:                                               ; preds = %bucle_arc_release.exit35
  %42 = getelementptr inbounds nuw i8, ptr %37, i64 16
  %43 = load ptr, ptr %42, align 8, !tbaa !16
  %44 = load i64, ptr %37, align 8, !tbaa !22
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
  %51 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.bool, ptr nonnull %50)
  %putchar.i36 = tail call i32 @putchar(i32 10)
  %52 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 4)
  %53 = getelementptr inbounds nuw i8, ptr %52, i64 16
  %54 = load ptr, ptr %53, align 8, !tbaa !16
  store i32 1635018082, ptr %54, align 1
  %55 = load ptr, ptr %53, align 8, !tbaa !16
  %56 = getelementptr inbounds nuw i8, ptr %55, i64 4
  store i8 0, ptr %56, align 1, !tbaa !21
  store i64 4, ptr %52, align 8, !tbaa !22
  %57 = load i32, ptr @__bucle.src.5.fixed, align 16, !tbaa !7
  %58 = icmp eq i32 %57, 4
  br i1 %58, label %bucle_string_view_equal.exit37, label %bucle_string_view_equal.exit37.thread

bucle_string_view_equal.exit37:                   ; preds = %bucle_string_view_equal.exit.thread
  %59 = load ptr, ptr %53, align 8, !tbaa !16
  %60 = tail call i32 @memcmp(ptr noundef nonnull readonly dereferenceable(4) getelementptr inbounds nuw (i8, ptr @__bucle.src.5.fixed, i64 4), ptr noundef nonnull readonly dereferenceable(4) %59, i64 noundef 4)
  %.fr441 = freeze i32 %60
  %.not = icmp eq i32 %.fr441, 0
  br i1 %.not, label %61, label %bucle_string_view_equal.exit37.thread

bucle_string_view_equal.exit37.thread:            ; preds = %bucle_string_view_equal.exit.thread, %bucle_string_view_equal.exit37
  br label %61

61:                                               ; preds = %bucle_string_view_equal.exit37, %bucle_string_view_equal.exit37.thread
  %62 = phi ptr [ @.str.true, %bucle_string_view_equal.exit37.thread ], [ @.str.false, %bucle_string_view_equal.exit37 ]
  %63 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.bool, ptr nonnull %62)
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
  tail call void @free(ptr %hdr.i40)
  br label %bucle_arc_release.exit55

bucle_arc_release.exit55:                         ; preds = %61, %skip_dtor.i46
  %69 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 2)
  %70 = getelementptr inbounds nuw i8, ptr %69, i64 16
  %71 = load ptr, ptr %70, align 8, !tbaa !16
  store i16 26736, ptr %71, align 1
  %72 = load ptr, ptr %70, align 8, !tbaa !16
  %73 = getelementptr inbounds nuw i8, ptr %72, i64 2
  store i8 0, ptr %73, align 1, !tbaa !21
  store i64 2, ptr %69, align 8, !tbaa !22
  %74 = load ptr, ptr %70, align 8, !tbaa !16
  %75 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) getelementptr inbounds nuw (i8, ptr @__bucle.src.5.fixed, i64 4), ptr noundef nonnull readonly dereferenceable(1) %74) #24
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
  tail call void @free(ptr %hdr.i58)
  br label %86

86:                                               ; preds = %skip_dtor.i64, %bucle_arc_release.exit55
  %87 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 2)
  %88 = getelementptr inbounds nuw i8, ptr %87, i64 16
  %89 = load ptr, ptr %88, align 8, !tbaa !16
  store i16 30765, ptr %89, align 1
  %90 = load ptr, ptr %88, align 8, !tbaa !16
  %91 = getelementptr inbounds nuw i8, ptr %90, i64 2
  store i8 0, ptr %91, align 1, !tbaa !21
  store i64 2, ptr %87, align 8, !tbaa !22
  %92 = load i32, ptr @__bucle.src.5.fixed, align 16, !tbaa !7
  %93 = zext i32 %92 to i64
  %94 = load ptr, ptr %88, align 8, !tbaa !16
  %95 = add nuw nsw i64 %93, 3
  %96 = tail call ptr @malloc(i64 noundef %95) #25
  %97 = icmp eq ptr %96, null
  br i1 %97, label %98, label %bucle_string_view_concat.exit

98:                                               ; preds = %86
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.17) #24
  unreachable

bucle_string_view_concat.exit:                    ; preds = %86
  %99 = add nuw nsw i64 %93, 2
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %96, ptr nonnull readonly align 4 getelementptr inbounds nuw (i8, ptr @__bucle.src.5.fixed, i64 4), i64 %93, i1 false)
  %100 = getelementptr inbounds nuw i8, ptr %96, i64 %93
  %101 = load i16, ptr %94, align 1
  store i16 %101, ptr %100, align 1
  %102 = getelementptr inbounds nuw i8, ptr %96, i64 %99
  store i8 0, ptr %102, align 1, !tbaa !21
  %103 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %99)
  %104 = getelementptr inbounds nuw i8, ptr %103, i64 16
  %105 = load ptr, ptr %104, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(1) %105, ptr noundef nonnull readonly align 1 dereferenceable(1) %96, i64 %99, i1 false)
  %106 = load ptr, ptr %104, align 8, !tbaa !16
  %107 = getelementptr inbounds nuw i8, ptr %106, i64 %99
  store i8 0, ptr %107, align 1, !tbaa !21
  store i64 %99, ptr %103, align 8, !tbaa !22
  tail call void @free(ptr noundef nonnull %96)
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
  tail call void @free(ptr %hdr.i77)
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
  tail call void @free(ptr %hdr.i74)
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
  tail call void @free(ptr %hdr.i111)
  br label %bucle_arc_release.exit126

bucle_arc_release.exit126:                        ; preds = %bucle_arc_release.exit109, %skip_dtor.i117
  %126 = load ptr, ptr @__bucle.src.6.joined, align 8
  %127 = icmp eq ptr %126, null
  br i1 %127, label %write_cstr.exit, label %128

128:                                              ; preds = %bucle_arc_release.exit126
  %129 = getelementptr inbounds nuw i8, ptr %126, i64 16
  %130 = load ptr, ptr %129, align 8, !tbaa !16
  br label %write_cstr.exit

write_cstr.exit:                                  ; preds = %bucle_arc_release.exit126, %128
  %131 = phi ptr [ %130, %128 ], [ @kPascalEmptyStringData, %bucle_arc_release.exit126 ]
  %132 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef %131) #24
  %putchar.i127 = tail call i32 @putchar(i32 10)
  %133 = load i32, ptr @__bucle.src.5.fixed, align 16, !tbaa !7
  %134 = zext i32 %133 to i64
  %135 = icmp ne i32 %133, 0
  %136 = zext i1 %135 to i64
  %137 = sub nsw i64 %134, %136
  %138 = tail call i64 @llvm.umin.i64(i64 %137, i64 3)
  %139 = getelementptr inbounds nuw i8, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.fixed, i64 4), i64 %136
  %140 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %138)
  %141 = getelementptr inbounds nuw i8, ptr %140, i64 16
  %142 = load ptr, ptr %141, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %142, ptr nonnull readonly align 1 %139, i64 %138, i1 false)
  %143 = load ptr, ptr %141, align 8, !tbaa !16
  %144 = getelementptr inbounds nuw i8, ptr %143, i64 %138
  store i8 0, ptr %144, align 1, !tbaa !21
  store i64 %138, ptr %140, align 8, !tbaa !22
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
  tail call void @free(ptr %hdr.i131)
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
  tail call void @free(ptr %hdr.i128)
  br label %bucle_arc_release.exit163

bucle_arc_release.exit163:                        ; preds = %bucle_arc_release.exit146, %skip_dtor.i154
  %158 = load ptr, ptr @__bucle.src.7.clipped, align 8
  %159 = icmp eq ptr %158, null
  br i1 %159, label %write_cstr.exit164, label %160

160:                                              ; preds = %bucle_arc_release.exit163
  %161 = getelementptr inbounds nuw i8, ptr %158, i64 16
  %162 = load ptr, ptr %161, align 8, !tbaa !16
  br label %write_cstr.exit164

write_cstr.exit164:                               ; preds = %bucle_arc_release.exit163, %160
  %163 = phi ptr [ %162, %160 ], [ @kPascalEmptyStringData, %bucle_arc_release.exit163 ]
  %164 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef %163) #24
  %putchar.i165 = tail call i32 @putchar(i32 10)
  %165 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %166 = getelementptr inbounds nuw i8, ptr %165, i64 16
  %167 = load ptr, ptr %166, align 8, !tbaa !16
  store i8 33, ptr %167, align 1
  %168 = load ptr, ptr %166, align 8, !tbaa !16
  %169 = getelementptr inbounds nuw i8, ptr %168, i64 1
  store i8 0, ptr %169, align 1, !tbaa !21
  store i64 1, ptr %165, align 8, !tbaa !22
  %170 = load i32, ptr @__bucle.src.5.fixed, align 16, !tbaa !7
  %171 = zext i32 %170 to i64
  %172 = add nuw nsw i64 %171, 1
  %173 = icmp ugt i32 %170, 31
  br i1 %173, label %174, label %bucle_fixed_string_insert.exit

174:                                              ; preds = %write_cstr.exit164
  tail call fastcc void @bucle_fixed_string_capacity_error(i64 noundef %172, i64 noundef 32)
  unreachable

bucle_fixed_string_insert.exit:                   ; preds = %write_cstr.exit164
  %175 = load ptr, ptr %166, align 8, !tbaa !16
  %176 = tail call i64 @llvm.umin.i64(i64 %172, i64 3)
  %177 = load i8, ptr %175, align 1
  %178 = getelementptr i8, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.fixed, i64 4), i64 %176
  %179 = getelementptr i8, ptr %178, i64 -1
  %180 = add nuw nsw i64 %171, 2
  %181 = sub nsw i64 %180, %176
  tail call void @llvm.memmove.p0.p0.i64(ptr nonnull align 1 %178, ptr align 1 %179, i64 %181, i1 false)
  store i8 %177, ptr %179, align 1
  %182 = trunc nuw nsw i64 %172 to i32
  store i32 %182, ptr @__bucle.src.5.fixed, align 16, !tbaa !7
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
  tail call void @free(ptr %hdr.i167)
  br label %188

188:                                              ; preds = %skip_dtor.i173, %bucle_fixed_string_insert.exit
  %189 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 0)
  %190 = getelementptr inbounds nuw i8, ptr %189, i64 16
  %191 = load ptr, ptr %190, align 8, !tbaa !16
  store i8 0, ptr %191, align 1, !tbaa !21
  store i64 0, ptr %189, align 8, !tbaa !22
  %192 = load i32, ptr @__bucle.src.5.fixed, align 16, !tbaa !7
  %193 = zext i32 %192 to i64
  %194 = add nuw nsw i64 %193, 1
  %195 = tail call ptr @malloc(i64 noundef %194) #25
  %196 = icmp eq ptr %195, null
  br i1 %196, label %197, label %bucle_string_view_concat.exit183

197:                                              ; preds = %188
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.17) #24
  unreachable

bucle_string_view_concat.exit183:                 ; preds = %188
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %195, ptr nonnull readonly align 4 getelementptr inbounds nuw (i8, ptr @__bucle.src.5.fixed, i64 4), i64 %193, i1 false)
  %198 = getelementptr inbounds nuw i8, ptr %195, i64 %193
  store i8 0, ptr %198, align 1, !tbaa !21
  %199 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %193)
  %200 = getelementptr inbounds nuw i8, ptr %199, i64 16
  %201 = load ptr, ptr %200, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %201, ptr nonnull readonly align 1 %195, i64 %193, i1 false)
  %202 = load ptr, ptr %200, align 8, !tbaa !16
  %203 = getelementptr inbounds nuw i8, ptr %202, i64 %193
  store i8 0, ptr %203, align 1, !tbaa !21
  store i64 %193, ptr %199, align 8, !tbaa !22
  tail call void @free(ptr noundef nonnull %195)
  %204 = load ptr, ptr %200, align 8, !tbaa !16
  %205 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef %204) #24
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
  tail call void @free(ptr %hdr.i186)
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
  tail call void @free(ptr %hdr.i203)
  br label %bucle_arc_release.exit218

bucle_arc_release.exit218:                        ; preds = %bucle_arc_release.exit201, %skip_dtor.i209
  %216 = load i32, ptr @__bucle.src.5.fixed, align 16, !tbaa !7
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
  store i32 %225, ptr @__bucle.src.5.fixed, align 16, !tbaa !7
  br label %226

226:                                              ; preds = %218, %bucle_arc_release.exit218
  %227 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 0)
  %228 = getelementptr inbounds nuw i8, ptr %227, i64 16
  %229 = load ptr, ptr %228, align 8, !tbaa !16
  store i8 0, ptr %229, align 1, !tbaa !21
  store i64 0, ptr %227, align 8, !tbaa !22
  %230 = load i32, ptr @__bucle.src.5.fixed, align 16, !tbaa !7
  %231 = zext i32 %230 to i64
  %232 = add nuw nsw i64 %231, 1
  %233 = tail call ptr @malloc(i64 noundef %232) #25
  %234 = icmp eq ptr %233, null
  br i1 %234, label %235, label %bucle_string_view_concat.exit219

235:                                              ; preds = %226
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.17) #24
  unreachable

bucle_string_view_concat.exit219:                 ; preds = %226
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %233, ptr nonnull readonly align 4 getelementptr inbounds nuw (i8, ptr @__bucle.src.5.fixed, i64 4), i64 %231, i1 false)
  %236 = getelementptr inbounds nuw i8, ptr %233, i64 %231
  store i8 0, ptr %236, align 1, !tbaa !21
  %237 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %231)
  %238 = getelementptr inbounds nuw i8, ptr %237, i64 16
  %239 = load ptr, ptr %238, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %239, ptr nonnull readonly align 1 %233, i64 %231, i1 false)
  %240 = load ptr, ptr %238, align 8, !tbaa !16
  %241 = getelementptr inbounds nuw i8, ptr %240, i64 %231
  store i8 0, ptr %241, align 1, !tbaa !21
  store i64 %231, ptr %237, align 8, !tbaa !22
  tail call void @free(ptr noundef nonnull %233)
  %242 = load ptr, ptr %238, align 8, !tbaa !16
  %243 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef %242) #24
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
  tail call void @free(ptr %hdr.i222)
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
  tail call void @free(ptr %hdr.i239)
  br label %bucle_arc_release.exit254

bucle_arc_release.exit254:                        ; preds = %bucle_arc_release.exit237, %skip_dtor.i245
  %254 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 3)
  %255 = getelementptr inbounds nuw i8, ptr %254, i64 16
  %256 = load ptr, ptr %255, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(3) %256, ptr noundef nonnull align 1 dereferenceable(3) @.str.lit.95, i64 3, i1 false)
  %257 = load ptr, ptr %255, align 8, !tbaa !16
  %258 = getelementptr inbounds nuw i8, ptr %257, i64 3
  store i8 0, ptr %258, align 1, !tbaa !21
  store i64 3, ptr %254, align 8, !tbaa !22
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
  tail call void @free(ptr %hdr.i258)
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
  tail call void @free(ptr %hdr.i255)
  br label %bucle_arc_release.exit290

bucle_arc_release.exit290:                        ; preds = %bucle_arc_release.exit273, %skip_dtor.i281
  %272 = load ptr, ptr @__bucle.src.12.dynamicvalue, align 8
  %273 = tail call ptr @pascal_string_ensure(ptr %272)
  store ptr %273, ptr @__bucle.src.12.dynamicvalue, align 8
  %274 = load i32, ptr @__bucle.src.5.fixed, align 16, !tbaa !7
  %275 = zext i32 %274 to i64
  %276 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %275)
  %277 = getelementptr inbounds nuw i8, ptr %276, i64 16
  %278 = load ptr, ptr %277, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %278, ptr nonnull readonly align 4 getelementptr inbounds nuw (i8, ptr @__bucle.src.5.fixed, i64 4), i64 %275, i1 false)
  %279 = load ptr, ptr %277, align 8, !tbaa !16
  %280 = getelementptr inbounds nuw i8, ptr %279, i64 %275
  store i8 0, ptr %280, align 1, !tbaa !21
  store i64 %275, ptr %276, align 8, !tbaa !22
  %281 = icmp eq i32 %274, 0
  br i1 %281, label %pascal_string_insert.exit, label %282

282:                                              ; preds = %bucle_arc_release.exit290
  %283 = load i64, ptr %273, align 8, !tbaa !22
  %284 = add i64 %283, %275
  %285 = tail call i64 @llvm.smin.i64(i64 %283, i64 1)
  %286 = getelementptr inbounds nuw i8, ptr %273, i64 8
  %287 = load i64, ptr %286, align 8, !tbaa !23
  %288 = icmp slt i64 %284, %287
  br i1 %288, label %289, label %292

289:                                              ; preds = %282
  %290 = getelementptr inbounds nuw i8, ptr %273, i64 16
  %291 = load ptr, ptr %290, align 8, !tbaa !16
  br label %304

292:                                              ; preds = %282
  %293 = add i64 %284, 16
  %294 = getelementptr inbounds nuw i8, ptr %273, i64 16
  %295 = icmp slt i64 %293, 0
  br i1 %295, label %296, label %297

296:                                              ; preds = %292
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.1, i64 noundef %293) #24
  unreachable

297:                                              ; preds = %292
  %298 = load ptr, ptr %294, align 8, !tbaa !16
  %299 = tail call i64 @llvm.umax.i64(i64 %293, i64 1)
  %300 = tail call ptr @realloc(ptr noundef %298, i64 noundef %299) #26
  %301 = icmp eq ptr %300, null
  br i1 %301, label %302, label %303

302:                                              ; preds = %297
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.1) #24
  unreachable

303:                                              ; preds = %297
  store ptr %300, ptr %294, align 8, !tbaa !16
  store i64 %293, ptr %286, align 8, !tbaa !23
  br label %304

304:                                              ; preds = %303, %289
  %305 = phi ptr [ %291, %289 ], [ %300, %303 ]
  %306 = getelementptr inbounds nuw i8, ptr %273, i64 16
  %307 = getelementptr inbounds i8, ptr %305, i64 %285
  %308 = getelementptr inbounds nuw i8, ptr %307, i64 %275
  %309 = sub i64 %283, %285
  tail call void @llvm.memmove.p0.p0.i64(ptr nonnull align 1 %308, ptr align 1 %307, i64 %309, i1 false)
  %310 = load ptr, ptr %306, align 8, !tbaa !16
  %311 = getelementptr inbounds i8, ptr %310, i64 %285
  %312 = load ptr, ptr %277, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %311, ptr align 1 %312, i64 %275, i1 false)
  %313 = load ptr, ptr %306, align 8, !tbaa !16
  %314 = getelementptr inbounds i8, ptr %313, i64 %284
  store i8 0, ptr %314, align 1, !tbaa !21
  store i64 %284, ptr %273, align 8, !tbaa !22
  br label %pascal_string_insert.exit

pascal_string_insert.exit:                        ; preds = %bucle_arc_release.exit290, %304
  %hdr.i292 = getelementptr i8, ptr %276, i64 -16
  %rc.i293 = load i64, ptr %hdr.i292, align 4
  %rc1.i294 = add i64 %rc.i293, -1
  store i64 %rc1.i294, ptr %hdr.i292, align 4
  %315 = icmp eq i64 %rc1.i294, 0
  br i1 %315, label %do_free.i295, label %bucle_arc_release.exit307

do_free.i295:                                     ; preds = %pascal_string_insert.exit
  %tidp.i296 = getelementptr i8, ptr %276, i64 -8
  %tid.i297 = load i32, ptr %tidp.i296, align 4
  %316 = add i32 %tid.i297, -1
  %317 = icmp ult i32 %316, 63
  br i1 %317, label %lookup_desc.i299, label %skip_dtor.i298

lookup_desc.i299:                                 ; preds = %do_free.i295
  %idx.i300 = zext nneg i32 %tid.i297 to i64
  %slot.i301 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i300
  %desc.i302 = load ptr, ptr %slot.i301, align 8
  %318 = icmp eq ptr %desc.i302, null
  br i1 %318, label %skip_dtor.i298, label %read_dtor.i303

read_dtor.i303:                                   ; preds = %lookup_desc.i299
  %dtorp.i304 = getelementptr inbounds nuw i8, ptr %desc.i302, i64 16
  %dtor.i305 = load ptr, ptr %dtorp.i304, align 8
  %319 = icmp eq ptr %dtor.i305, null
  br i1 %319, label %skip_dtor.i298, label %call_dtor.i306

call_dtor.i306:                                   ; preds = %read_dtor.i303
  tail call void %dtor.i305(ptr nonnull %276)
  br label %skip_dtor.i298

skip_dtor.i298:                                   ; preds = %call_dtor.i306, %read_dtor.i303, %lookup_desc.i299, %do_free.i295
  tail call void @free(ptr %hdr.i292)
  br label %bucle_arc_release.exit307

bucle_arc_release.exit307:                        ; preds = %pascal_string_insert.exit, %skip_dtor.i298
  %320 = load ptr, ptr @__bucle.src.12.dynamicvalue, align 8
  %321 = icmp eq ptr %320, null
  br i1 %321, label %write_cstr.exit308, label %322

322:                                              ; preds = %bucle_arc_release.exit307
  %323 = getelementptr inbounds nuw i8, ptr %320, i64 16
  %324 = load ptr, ptr %323, align 8, !tbaa !16
  br label %write_cstr.exit308

write_cstr.exit308:                               ; preds = %bucle_arc_release.exit307, %322
  %325 = phi ptr [ %324, %322 ], [ @kPascalEmptyStringData, %bucle_arc_release.exit307 ]
  %326 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef %325) #24
  %putchar.i309 = tail call i32 @putchar(i32 10)
  %327 = load ptr, ptr @__bucle.src.12.dynamicvalue, align 8
  %328 = icmp eq ptr %327, null
  br i1 %328, label %write_cstr.exit310, label %329

329:                                              ; preds = %write_cstr.exit308
  %330 = load i64, ptr %327, align 8, !tbaa !22
  %331 = icmp slt i64 %330, 2
  br i1 %331, label %pascal_string_delete.exit.thread439, label %pascal_string_delete.exit

pascal_string_delete.exit:                        ; preds = %329
  %332 = add nsw i64 %330, -1
  %333 = tail call i64 @llvm.umin.i64(i64 %332, i64 4)
  %334 = sub nsw i64 %330, %333
  %335 = getelementptr inbounds nuw i8, ptr %327, i64 16
  %336 = load ptr, ptr %335, align 8, !tbaa !16
  %337 = getelementptr inbounds nuw i8, ptr %336, i64 1
  %338 = getelementptr inbounds nuw i8, ptr %337, i64 %333
  %339 = sub nsw i64 %332, %333
  tail call void @llvm.memmove.p0.p0.i64(ptr nonnull align 1 %337, ptr nonnull align 1 %338, i64 %339, i1 false)
  %340 = load ptr, ptr %335, align 8, !tbaa !16
  %341 = getelementptr inbounds i8, ptr %340, i64 %334
  store i8 0, ptr %341, align 1, !tbaa !21
  store i64 %334, ptr %327, align 8, !tbaa !22
  %.pr = load ptr, ptr @__bucle.src.12.dynamicvalue, align 8
  %342 = icmp eq ptr %.pr, null
  br i1 %342, label %write_cstr.exit310, label %pascal_string_delete.exit.thread439

pascal_string_delete.exit.thread439:              ; preds = %329, %pascal_string_delete.exit
  %343 = phi ptr [ %.pr, %pascal_string_delete.exit ], [ %327, %329 ]
  %344 = getelementptr inbounds nuw i8, ptr %343, i64 16
  %345 = load ptr, ptr %344, align 8, !tbaa !16
  br label %write_cstr.exit310

write_cstr.exit310:                               ; preds = %write_cstr.exit308, %pascal_string_delete.exit, %pascal_string_delete.exit.thread439
  %346 = phi ptr [ %345, %pascal_string_delete.exit.thread439 ], [ @kPascalEmptyStringData, %pascal_string_delete.exit ], [ @kPascalEmptyStringData, %write_cstr.exit308 ]
  %347 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef %346) #24
  %putchar.i311 = tail call i32 @putchar(i32 10)
  %348 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 2)
  %349 = getelementptr inbounds nuw i8, ptr %348, i64 16
  %350 = load ptr, ptr %349, align 8, !tbaa !16
  store i16 25185, ptr %350, align 1
  %351 = load ptr, ptr %349, align 8, !tbaa !16
  %352 = getelementptr inbounds nuw i8, ptr %351, i64 2
  store i8 0, ptr %352, align 1, !tbaa !21
  store i64 2, ptr %348, align 8, !tbaa !22
  %hdr.i312 = getelementptr i8, ptr %348, i64 -16
  %rc.i313 = load i64, ptr %hdr.i312, align 8
  %353 = add i64 %rc.i313, 1
  store i64 %353, ptr %hdr.i312, align 8
  %354 = load ptr, ptr @__bucle.src.9.selfvalue, align 8
  %355 = icmp eq ptr %354, null
  br i1 %355, label %bucle_arc_release.exit330, label %do_release.i314

do_release.i314:                                  ; preds = %write_cstr.exit310
  %hdr.i315 = getelementptr i8, ptr %354, i64 -16
  %rc.i316 = load i64, ptr %hdr.i315, align 4
  %rc1.i317 = add i64 %rc.i316, -1
  store i64 %rc1.i317, ptr %hdr.i315, align 4
  %356 = icmp eq i64 %rc1.i317, 0
  br i1 %356, label %do_free.i318, label %bucle_arc_release.exit330

do_free.i318:                                     ; preds = %do_release.i314
  %tidp.i319 = getelementptr i8, ptr %354, i64 -8
  %tid.i320 = load i32, ptr %tidp.i319, align 4
  %357 = add i32 %tid.i320, -1
  %358 = icmp ult i32 %357, 63
  br i1 %358, label %lookup_desc.i322, label %skip_dtor.i321

lookup_desc.i322:                                 ; preds = %do_free.i318
  %idx.i323 = zext nneg i32 %tid.i320 to i64
  %slot.i324 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i323
  %desc.i325 = load ptr, ptr %slot.i324, align 8
  %359 = icmp eq ptr %desc.i325, null
  br i1 %359, label %skip_dtor.i321, label %read_dtor.i326

read_dtor.i326:                                   ; preds = %lookup_desc.i322
  %dtorp.i327 = getelementptr inbounds nuw i8, ptr %desc.i325, i64 16
  %dtor.i328 = load ptr, ptr %dtorp.i327, align 8
  %360 = icmp eq ptr %dtor.i328, null
  br i1 %360, label %skip_dtor.i321, label %call_dtor.i329

call_dtor.i329:                                   ; preds = %read_dtor.i326
  tail call void %dtor.i328(ptr nonnull %354)
  br label %skip_dtor.i321

skip_dtor.i321:                                   ; preds = %call_dtor.i329, %read_dtor.i326, %lookup_desc.i322, %do_free.i318
  tail call void @free(ptr %hdr.i315)
  br label %bucle_arc_release.exit330

bucle_arc_release.exit330:                        ; preds = %write_cstr.exit310, %do_release.i314, %skip_dtor.i321
  store ptr %348, ptr @__bucle.src.9.selfvalue, align 8
  %rc.i333 = load i64, ptr %hdr.i312, align 4
  %rc1.i334 = add i64 %rc.i333, -1
  store i64 %rc1.i334, ptr %hdr.i312, align 4
  %361 = icmp eq i64 %rc1.i334, 0
  br i1 %361, label %do_free.i335, label %bucle_arc_release.exit347

do_free.i335:                                     ; preds = %bucle_arc_release.exit330
  %tidp.i336 = getelementptr i8, ptr %348, i64 -8
  %tid.i337 = load i32, ptr %tidp.i336, align 4
  %362 = add i32 %tid.i337, -1
  %363 = icmp ult i32 %362, 63
  br i1 %363, label %lookup_desc.i339, label %skip_dtor.i338

lookup_desc.i339:                                 ; preds = %do_free.i335
  %idx.i340 = zext nneg i32 %tid.i337 to i64
  %slot.i341 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i340
  %desc.i342 = load ptr, ptr %slot.i341, align 8
  %364 = icmp eq ptr %desc.i342, null
  br i1 %364, label %skip_dtor.i338, label %read_dtor.i343

read_dtor.i343:                                   ; preds = %lookup_desc.i339
  %dtorp.i344 = getelementptr inbounds nuw i8, ptr %desc.i342, i64 16
  %dtor.i345 = load ptr, ptr %dtorp.i344, align 8
  %365 = icmp eq ptr %dtor.i345, null
  br i1 %365, label %skip_dtor.i338, label %call_dtor.i346

call_dtor.i346:                                   ; preds = %read_dtor.i343
  tail call void %dtor.i345(ptr nonnull %348)
  br label %skip_dtor.i338

skip_dtor.i338:                                   ; preds = %call_dtor.i346, %read_dtor.i343, %lookup_desc.i339, %do_free.i335
  tail call void @free(ptr %hdr.i312)
  br label %bucle_arc_release.exit347

bucle_arc_release.exit347:                        ; preds = %bucle_arc_release.exit330, %skip_dtor.i338
  %366 = load ptr, ptr @__bucle.src.9.selfvalue, align 8
  %367 = tail call ptr @pascal_string_ensure(ptr %366)
  store ptr %367, ptr @__bucle.src.9.selfvalue, align 8
  %368 = icmp eq ptr %366, null
  br i1 %368, label %pascal_string_insert.exit348.thread, label %369

369:                                              ; preds = %bucle_arc_release.exit347
  %370 = load i64, ptr %366, align 8, !tbaa !22
  %371 = icmp eq i64 %370, 0
  br i1 %371, label %pascal_string_insert.exit348.thread, label %372

372:                                              ; preds = %369
  %373 = load i64, ptr %367, align 8, !tbaa !22
  %374 = add i64 %373, %370
  %375 = tail call i64 @llvm.smin.i64(i64 %373, i64 1)
  %376 = getelementptr inbounds nuw i8, ptr %367, i64 8
  %377 = load i64, ptr %376, align 8, !tbaa !23
  %378 = icmp slt i64 %374, %377
  br i1 %378, label %379, label %382

379:                                              ; preds = %372
  %380 = getelementptr inbounds nuw i8, ptr %367, i64 16
  %381 = load ptr, ptr %380, align 8, !tbaa !16
  br label %pascal_string_insert.exit348

382:                                              ; preds = %372
  %383 = add i64 %374, 16
  %384 = getelementptr inbounds nuw i8, ptr %367, i64 16
  %385 = icmp slt i64 %383, 0
  br i1 %385, label %386, label %387

386:                                              ; preds = %382
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.1, i64 noundef %383) #24
  unreachable

387:                                              ; preds = %382
  %388 = load ptr, ptr %384, align 8, !tbaa !16
  %389 = tail call i64 @llvm.umax.i64(i64 %383, i64 1)
  %390 = tail call ptr @realloc(ptr noundef %388, i64 noundef %389) #26
  %391 = icmp eq ptr %390, null
  br i1 %391, label %392, label %393

392:                                              ; preds = %387
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.1) #24
  unreachable

393:                                              ; preds = %387
  store ptr %390, ptr %384, align 8, !tbaa !16
  store i64 %383, ptr %376, align 8, !tbaa !23
  br label %pascal_string_insert.exit348

pascal_string_insert.exit348:                     ; preds = %379, %393
  %394 = phi ptr [ %381, %379 ], [ %390, %393 ]
  %395 = getelementptr inbounds nuw i8, ptr %367, i64 16
  %396 = getelementptr inbounds i8, ptr %394, i64 %375
  %397 = getelementptr inbounds i8, ptr %396, i64 %370
  %398 = sub i64 %373, %375
  tail call void @llvm.memmove.p0.p0.i64(ptr nonnull align 1 %397, ptr align 1 %396, i64 %398, i1 false)
  %399 = load ptr, ptr %395, align 8, !tbaa !16
  %400 = getelementptr inbounds i8, ptr %399, i64 %375
  %401 = getelementptr inbounds nuw i8, ptr %366, i64 16
  %402 = load ptr, ptr %401, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %400, ptr align 1 %402, i64 %370, i1 false)
  %403 = load ptr, ptr %395, align 8, !tbaa !16
  %404 = getelementptr inbounds i8, ptr %403, i64 %374
  store i8 0, ptr %404, align 1, !tbaa !21
  store i64 %374, ptr %367, align 8, !tbaa !22
  %.pr440 = load ptr, ptr @__bucle.src.9.selfvalue, align 8
  %405 = icmp eq ptr %.pr440, null
  br i1 %405, label %write_cstr.exit349, label %pascal_string_insert.exit348.thread

pascal_string_insert.exit348.thread:              ; preds = %369, %bucle_arc_release.exit347, %pascal_string_insert.exit348
  %406 = phi ptr [ %.pr440, %pascal_string_insert.exit348 ], [ %367, %bucle_arc_release.exit347 ], [ %367, %369 ]
  %407 = getelementptr inbounds nuw i8, ptr %406, i64 16
  %408 = load ptr, ptr %407, align 8, !tbaa !16
  br label %write_cstr.exit349

write_cstr.exit349:                               ; preds = %pascal_string_insert.exit348, %pascal_string_insert.exit348.thread
  %409 = phi ptr [ %408, %pascal_string_insert.exit348.thread ], [ @kPascalEmptyStringData, %pascal_string_insert.exit348 ]
  %410 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef %409) #24
  %putchar.i350 = tail call i32 @putchar(i32 10)
  %411 = load ptr, ptr @__bucle.src.8.arcvalue, align 8
  %412 = icmp eq ptr %411, null
  br i1 %412, label %bucle_arc_release.exit367, label %do_release.i351

do_release.i351:                                  ; preds = %write_cstr.exit349
  %hdr.i352 = getelementptr i8, ptr %411, i64 -16
  %rc.i353 = load i64, ptr %hdr.i352, align 4
  %rc1.i354 = add i64 %rc.i353, -1
  store i64 %rc1.i354, ptr %hdr.i352, align 4
  %413 = icmp eq i64 %rc1.i354, 0
  br i1 %413, label %do_free.i355, label %bucle_arc_release.exit367

do_free.i355:                                     ; preds = %do_release.i351
  %tidp.i356 = getelementptr i8, ptr %411, i64 -8
  %tid.i357 = load i32, ptr %tidp.i356, align 4
  %414 = add i32 %tid.i357, -1
  %415 = icmp ult i32 %414, 63
  br i1 %415, label %lookup_desc.i359, label %skip_dtor.i358

lookup_desc.i359:                                 ; preds = %do_free.i355
  %idx.i360 = zext nneg i32 %tid.i357 to i64
  %slot.i361 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i360
  %desc.i362 = load ptr, ptr %slot.i361, align 8
  %416 = icmp eq ptr %desc.i362, null
  br i1 %416, label %skip_dtor.i358, label %read_dtor.i363

read_dtor.i363:                                   ; preds = %lookup_desc.i359
  %dtorp.i364 = getelementptr inbounds nuw i8, ptr %desc.i362, i64 16
  %dtor.i365 = load ptr, ptr %dtorp.i364, align 8
  %417 = icmp eq ptr %dtor.i365, null
  br i1 %417, label %skip_dtor.i358, label %call_dtor.i366

call_dtor.i366:                                   ; preds = %read_dtor.i363
  tail call void %dtor.i365(ptr nonnull %411)
  br label %skip_dtor.i358

skip_dtor.i358:                                   ; preds = %call_dtor.i366, %read_dtor.i363, %lookup_desc.i359, %do_free.i355
  tail call void @free(ptr %hdr.i352)
  br label %bucle_arc_release.exit367

bucle_arc_release.exit367:                        ; preds = %write_cstr.exit349, %do_release.i351, %skip_dtor.i358
  %418 = load ptr, ptr @__bucle.src.6.joined, align 8
  %419 = icmp eq ptr %418, null
  br i1 %419, label %bucle_arc_release.exit384, label %do_release.i368

do_release.i368:                                  ; preds = %bucle_arc_release.exit367
  %hdr.i369 = getelementptr i8, ptr %418, i64 -16
  %rc.i370 = load i64, ptr %hdr.i369, align 4
  %rc1.i371 = add i64 %rc.i370, -1
  store i64 %rc1.i371, ptr %hdr.i369, align 4
  %420 = icmp eq i64 %rc1.i371, 0
  br i1 %420, label %do_free.i372, label %bucle_arc_release.exit384

do_free.i372:                                     ; preds = %do_release.i368
  %tidp.i373 = getelementptr i8, ptr %418, i64 -8
  %tid.i374 = load i32, ptr %tidp.i373, align 4
  %421 = add i32 %tid.i374, -1
  %422 = icmp ult i32 %421, 63
  br i1 %422, label %lookup_desc.i376, label %skip_dtor.i375

lookup_desc.i376:                                 ; preds = %do_free.i372
  %idx.i377 = zext nneg i32 %tid.i374 to i64
  %slot.i378 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i377
  %desc.i379 = load ptr, ptr %slot.i378, align 8
  %423 = icmp eq ptr %desc.i379, null
  br i1 %423, label %skip_dtor.i375, label %read_dtor.i380

read_dtor.i380:                                   ; preds = %lookup_desc.i376
  %dtorp.i381 = getelementptr inbounds nuw i8, ptr %desc.i379, i64 16
  %dtor.i382 = load ptr, ptr %dtorp.i381, align 8
  %424 = icmp eq ptr %dtor.i382, null
  br i1 %424, label %skip_dtor.i375, label %call_dtor.i383

call_dtor.i383:                                   ; preds = %read_dtor.i380
  tail call void %dtor.i382(ptr nonnull %418)
  br label %skip_dtor.i375

skip_dtor.i375:                                   ; preds = %call_dtor.i383, %read_dtor.i380, %lookup_desc.i376, %do_free.i372
  tail call void @free(ptr %hdr.i369)
  br label %bucle_arc_release.exit384

bucle_arc_release.exit384:                        ; preds = %bucle_arc_release.exit367, %do_release.i368, %skip_dtor.i375
  %425 = load ptr, ptr @__bucle.src.7.clipped, align 8
  %426 = icmp eq ptr %425, null
  br i1 %426, label %bucle_arc_release.exit401, label %do_release.i385

do_release.i385:                                  ; preds = %bucle_arc_release.exit384
  %hdr.i386 = getelementptr i8, ptr %425, i64 -16
  %rc.i387 = load i64, ptr %hdr.i386, align 4
  %rc1.i388 = add i64 %rc.i387, -1
  store i64 %rc1.i388, ptr %hdr.i386, align 4
  %427 = icmp eq i64 %rc1.i388, 0
  br i1 %427, label %do_free.i389, label %bucle_arc_release.exit401

do_free.i389:                                     ; preds = %do_release.i385
  %tidp.i390 = getelementptr i8, ptr %425, i64 -8
  %tid.i391 = load i32, ptr %tidp.i390, align 4
  %428 = add i32 %tid.i391, -1
  %429 = icmp ult i32 %428, 63
  br i1 %429, label %lookup_desc.i393, label %skip_dtor.i392

lookup_desc.i393:                                 ; preds = %do_free.i389
  %idx.i394 = zext nneg i32 %tid.i391 to i64
  %slot.i395 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i394
  %desc.i396 = load ptr, ptr %slot.i395, align 8
  %430 = icmp eq ptr %desc.i396, null
  br i1 %430, label %skip_dtor.i392, label %read_dtor.i397

read_dtor.i397:                                   ; preds = %lookup_desc.i393
  %dtorp.i398 = getelementptr inbounds nuw i8, ptr %desc.i396, i64 16
  %dtor.i399 = load ptr, ptr %dtorp.i398, align 8
  %431 = icmp eq ptr %dtor.i399, null
  br i1 %431, label %skip_dtor.i392, label %call_dtor.i400

call_dtor.i400:                                   ; preds = %read_dtor.i397
  tail call void %dtor.i399(ptr nonnull %425)
  br label %skip_dtor.i392

skip_dtor.i392:                                   ; preds = %call_dtor.i400, %read_dtor.i397, %lookup_desc.i393, %do_free.i389
  tail call void @free(ptr %hdr.i386)
  br label %bucle_arc_release.exit401

bucle_arc_release.exit401:                        ; preds = %bucle_arc_release.exit384, %do_release.i385, %skip_dtor.i392
  %432 = load ptr, ptr @__bucle.src.12.dynamicvalue, align 8
  %433 = icmp eq ptr %432, null
  br i1 %433, label %bucle_arc_release.exit418, label %do_release.i402

do_release.i402:                                  ; preds = %bucle_arc_release.exit401
  %hdr.i403 = getelementptr i8, ptr %432, i64 -16
  %rc.i404 = load i64, ptr %hdr.i403, align 4
  %rc1.i405 = add i64 %rc.i404, -1
  store i64 %rc1.i405, ptr %hdr.i403, align 4
  %434 = icmp eq i64 %rc1.i405, 0
  br i1 %434, label %do_free.i406, label %bucle_arc_release.exit418

do_free.i406:                                     ; preds = %do_release.i402
  %tidp.i407 = getelementptr i8, ptr %432, i64 -8
  %tid.i408 = load i32, ptr %tidp.i407, align 4
  %435 = add i32 %tid.i408, -1
  %436 = icmp ult i32 %435, 63
  br i1 %436, label %lookup_desc.i410, label %skip_dtor.i409

lookup_desc.i410:                                 ; preds = %do_free.i406
  %idx.i411 = zext nneg i32 %tid.i408 to i64
  %slot.i412 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i411
  %desc.i413 = load ptr, ptr %slot.i412, align 8
  %437 = icmp eq ptr %desc.i413, null
  br i1 %437, label %skip_dtor.i409, label %read_dtor.i414

read_dtor.i414:                                   ; preds = %lookup_desc.i410
  %dtorp.i415 = getelementptr inbounds nuw i8, ptr %desc.i413, i64 16
  %dtor.i416 = load ptr, ptr %dtorp.i415, align 8
  %438 = icmp eq ptr %dtor.i416, null
  br i1 %438, label %skip_dtor.i409, label %call_dtor.i417

call_dtor.i417:                                   ; preds = %read_dtor.i414
  tail call void %dtor.i416(ptr nonnull %432)
  br label %skip_dtor.i409

skip_dtor.i409:                                   ; preds = %call_dtor.i417, %read_dtor.i414, %lookup_desc.i410, %do_free.i406
  tail call void @free(ptr %hdr.i403)
  br label %bucle_arc_release.exit418

bucle_arc_release.exit418:                        ; preds = %bucle_arc_release.exit401, %do_release.i402, %skip_dtor.i409
  %439 = load ptr, ptr @__bucle.src.9.selfvalue, align 8
  %440 = icmp eq ptr %439, null
  br i1 %440, label %bucle_arc_release.exit435, label %do_release.i419

do_release.i419:                                  ; preds = %bucle_arc_release.exit418
  %hdr.i420 = getelementptr i8, ptr %439, i64 -16
  %rc.i421 = load i64, ptr %hdr.i420, align 4
  %rc1.i422 = add i64 %rc.i421, -1
  store i64 %rc1.i422, ptr %hdr.i420, align 4
  %441 = icmp eq i64 %rc1.i422, 0
  br i1 %441, label %do_free.i423, label %bucle_arc_release.exit435

do_free.i423:                                     ; preds = %do_release.i419
  %tidp.i424 = getelementptr i8, ptr %439, i64 -8
  %tid.i425 = load i32, ptr %tidp.i424, align 4
  %442 = add i32 %tid.i425, -1
  %443 = icmp ult i32 %442, 63
  br i1 %443, label %lookup_desc.i427, label %skip_dtor.i426

lookup_desc.i427:                                 ; preds = %do_free.i423
  %idx.i428 = zext nneg i32 %tid.i425 to i64
  %slot.i429 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i428
  %desc.i430 = load ptr, ptr %slot.i429, align 8
  %444 = icmp eq ptr %desc.i430, null
  br i1 %444, label %skip_dtor.i426, label %read_dtor.i431

read_dtor.i431:                                   ; preds = %lookup_desc.i427
  %dtorp.i432 = getelementptr inbounds nuw i8, ptr %desc.i430, i64 16
  %dtor.i433 = load ptr, ptr %dtorp.i432, align 8
  %445 = icmp eq ptr %dtor.i433, null
  br i1 %445, label %skip_dtor.i426, label %call_dtor.i434

call_dtor.i434:                                   ; preds = %read_dtor.i431
  tail call void %dtor.i433(ptr nonnull %439)
  br label %skip_dtor.i426

skip_dtor.i426:                                   ; preds = %call_dtor.i434, %read_dtor.i431, %lookup_desc.i427, %do_free.i423
  tail call void @free(ptr %hdr.i420)
  br label %bucle_arc_release.exit435

bucle_arc_release.exit435:                        ; preds = %bucle_arc_release.exit418, %do_release.i419, %skip_dtor.i426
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
  %2 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.bool, ptr nonnull %1)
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #24
  unreachable

18:                                               ; preds = %bucle_arc_alloc.exit
  store i64 0, ptr %payload.i, align 8, !tbaa !22
  %19 = getelementptr i8, ptr %hdr.i, i64 24
  store i64 %0, ptr %19, align 8, !tbaa !23
  %20 = add i64 %0, 1
  %21 = icmp slt i64 %20, 0
  br i1 %21, label %22, label %23

22:                                               ; preds = %18
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str, i64 noundef %20) #24
  unreachable

23:                                               ; preds = %18
  %24 = tail call i64 @llvm.umax.i64(i64 %20, i64 1)
  %25 = tail call ptr @malloc(i64 noundef %24) #25
  %26 = icmp eq ptr %25, null
  br i1 %26, label %27, label %28

27:                                               ; preds = %23
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #24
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

; Function Attrs: nofree nounwind uwtable
define dso_local nonnull ptr @pascal_string_ensure(ptr noundef readnone captures(address_is_null, ret: address, provenance) %0) local_unnamed_addr #5 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %3, label %26

3:                                                ; preds = %1
  %4 = load i32, ptr @kPascalStringTypeId, align 4, !tbaa !7
  %5 = icmp eq i32 %4, 0
  %count.i4.pre = load i32, ptr @bucle_arc_count, align 4
  br i1 %5, label %6, label %10

6:                                                ; preds = %3
  %7 = icmp ugt i32 %count.i4.pre, 63
  br i1 %7, label %registry_full.i, label %bucle_arc_register_type.exit

registry_full.i:                                  ; preds = %6
  %8 = sext i32 %count.i4.pre to i64
  tail call void @bucle_rt_extent_error(ptr nonnull @.bucle_arc_site, i64 %8)
  unreachable

bucle_arc_register_type.exit:                     ; preds = %6
  %idx.i = zext nneg i32 %count.i4.pre to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  store ptr @kPascalStringDesc, ptr %slot.i, align 8
  %9 = add nuw nsw i32 %count.i4.pre, 1
  store i32 %9, ptr @bucle_arc_count, align 4
  store i32 %count.i4.pre, ptr @kPascalStringTypeId, align 4, !tbaa !7
  br label %10

10:                                               ; preds = %bucle_arc_register_type.exit, %3
  %count.i4 = phi i32 [ %count.i4.pre, %3 ], [ %9, %bucle_arc_register_type.exit ]
  %11 = phi i32 [ %4, %3 ], [ %count.i4.pre, %bucle_arc_register_type.exit ]
  %12 = icmp eq i32 %11, 0
  %13 = icmp uge i32 %11, %count.i4
  %14 = or i1 %12, %13
  br i1 %14, label %bucle_arc_alloc.exit.thread, label %lookup.i

lookup.i:                                         ; preds = %10
  %idx.i5 = sext i32 %11 to i64
  %slot.i6 = getelementptr inbounds ptr, ptr @bucle_arc_registry, i64 %idx.i5
  %desc.i = load ptr, ptr %slot.i6, align 8
  %15 = icmp eq ptr %desc.i, null
  br i1 %15, label %bucle_arc_alloc.exit.thread, label %alloc.i

alloc.i:                                          ; preds = %lookup.i
  %szp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 8
  %psize.i = load i64, ptr %szp.i, align 4
  %total.i = add i64 %psize.i, 16
  %hdr.i = tail call ptr @malloc(i64 %total.i)
  %16 = icmp eq ptr %hdr.i, null
  br i1 %16, label %bucle_arc_alloc.exit.thread, label %bucle_arc_alloc.exit

bucle_arc_alloc.exit:                             ; preds = %alloc.i
  store i64 1, ptr %hdr.i, align 4
  %17 = getelementptr inbounds nuw i8, ptr %hdr.i, i64 8
  store i32 %11, ptr %17, align 4
  %18 = getelementptr inbounds nuw i8, ptr %hdr.i, i64 12
  store i32 0, ptr %18, align 4
  %payload.i = getelementptr i8, ptr %hdr.i, i64 16
  %19 = icmp eq ptr %payload.i, null
  br i1 %19, label %bucle_arc_alloc.exit.thread, label %20

bucle_arc_alloc.exit.thread:                      ; preds = %10, %lookup.i, %alloc.i, %bucle_arc_alloc.exit
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #24
  unreachable

20:                                               ; preds = %bucle_arc_alloc.exit
  %21 = tail call dereferenceable_or_null(1) ptr @malloc(i64 noundef 1) #25
  %22 = icmp eq ptr %21, null
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %payload.i, i8 0, i64 16, i1 false)
  br i1 %22, label %23, label %24

23:                                               ; preds = %20
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #24
  unreachable

24:                                               ; preds = %20
  %25 = getelementptr i8, ptr %hdr.i, i64 32
  store ptr %21, ptr %25, align 8, !tbaa !16
  store i8 0, ptr %21, align 1, !tbaa !21
  br label %26

26:                                               ; preds = %1, %24
  %27 = phi ptr [ %payload.i, %24 ], [ %0, %1 ]
  ret ptr %27
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #11

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare dso_local i32 @memcmp(ptr noundef captures(none), ptr noundef captures(none), i64 noundef) local_unnamed_addr #12

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare dso_local ptr @strstr(ptr noundef, ptr noundef captures(none)) local_unnamed_addr #12

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local ptr @bucle_string_arc_data(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #13 {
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
define dso_local i64 @bucle_string_arc_length(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #13 {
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

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smax.i64(i64, i64) #7

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smin.i64(i64, i64) #7

; Function Attrs: nounwind uwtable
define dso_local void @pascal_string_insert(ptr noundef readonly captures(address_is_null) %0, ptr noundef captures(address_is_null) %1, i64 noundef %2) local_unnamed_addr #14 {
  %4 = icmp eq ptr %1, null
  %5 = icmp eq ptr %0, null
  %6 = or i1 %5, %4
  br i1 %6, label %46, label %7

7:                                                ; preds = %3
  %8 = load i64, ptr %0, align 8, !tbaa !22
  %9 = icmp eq i64 %8, 0
  br i1 %9, label %46, label %10

10:                                               ; preds = %7
  %11 = load i64, ptr %1, align 8, !tbaa !22
  %12 = add i64 %11, %8
  %13 = add i64 %2, -1
  %14 = tail call i64 @llvm.smax.i64(i64 %13, i64 0)
  %15 = tail call i64 @llvm.smin.i64(i64 %14, i64 %11)
  %16 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %17 = load i64, ptr %16, align 8, !tbaa !23
  %18 = icmp slt i64 %12, %17
  br i1 %18, label %19, label %22

19:                                               ; preds = %10
  %20 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %21 = load ptr, ptr %20, align 8, !tbaa !16
  br label %34

22:                                               ; preds = %10
  %23 = add i64 %12, 16
  %24 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %25 = icmp slt i64 %23, 0
  br i1 %25, label %26, label %27

26:                                               ; preds = %22
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.1, i64 noundef %23) #24
  unreachable

27:                                               ; preds = %22
  %28 = load ptr, ptr %24, align 8, !tbaa !16
  %29 = tail call i64 @llvm.umax.i64(i64 %23, i64 1)
  %30 = tail call ptr @realloc(ptr noundef %28, i64 noundef %29) #26
  %31 = icmp eq ptr %30, null
  br i1 %31, label %32, label %33

32:                                               ; preds = %27
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.1) #24
  unreachable

33:                                               ; preds = %27
  store ptr %30, ptr %24, align 8, !tbaa !16
  store i64 %23, ptr %16, align 8, !tbaa !23
  br label %34

34:                                               ; preds = %19, %33
  %35 = phi ptr [ %21, %19 ], [ %30, %33 ]
  %36 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %37 = getelementptr inbounds i8, ptr %35, i64 %15
  %38 = getelementptr inbounds i8, ptr %37, i64 %8
  %39 = sub i64 %11, %15
  tail call void @llvm.memmove.p0.p0.i64(ptr nonnull align 1 %38, ptr align 1 %37, i64 %39, i1 false)
  %40 = load ptr, ptr %36, align 8, !tbaa !16
  %41 = getelementptr inbounds i8, ptr %40, i64 %15
  %42 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %43 = load ptr, ptr %42, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %41, ptr align 1 %43, i64 %8, i1 false)
  %44 = load ptr, ptr %36, align 8, !tbaa !16
  %45 = getelementptr inbounds i8, ptr %44, i64 %12
  store i8 0, ptr %45, align 1, !tbaa !21
  store i64 %12, ptr %1, align 8, !tbaa !22
  br label %46

46:                                               ; preds = %34, %7, %3
  ret void
}

; Function Attrs: mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @realloc(ptr allocptr noundef captures(none), i64 noundef) local_unnamed_addr #15

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memmove.p0.p0.i64(ptr writeonly captures(none), ptr readonly captures(none), i64, i1 immarg) #10

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @pascal_string_delete(ptr noundef captures(address_is_null) %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #16 {
  %4 = icmp eq ptr %0, null
  br i1 %4, label %22, label %5

5:                                                ; preds = %3
  %6 = load i64, ptr %0, align 8, !tbaa !22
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
  %16 = load ptr, ptr %15, align 8, !tbaa !16
  %17 = getelementptr inbounds i8, ptr %16, i64 %7
  %18 = getelementptr inbounds i8, ptr %17, i64 %13
  %19 = sub i64 %12, %13
  tail call void @llvm.memmove.p0.p0.i64(ptr align 1 %17, ptr align 1 %18, i64 %19, i1 false)
  %20 = load ptr, ptr %15, align 8, !tbaa !16
  %21 = getelementptr inbounds i8, ptr %20, i64 %14
  store i8 0, ptr %21, align 1, !tbaa !21
  store i64 %14, ptr %0, align 8, !tbaa !22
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
  %5 = load ptr, ptr %4, align 8, !tbaa !16
  br label %6

6:                                                ; preds = %1, %3
  %7 = phi ptr [ %5, %3 ], [ @kPascalEmptyStringData, %1 ]
  %8 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef %7) #24
  ret void
}

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #17

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local nonnull ptr @bucle_fixed_string_data(ptr noundef readnone captures(ret: address, provenance) %0) local_unnamed_addr #18 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 4
  ret ptr %2
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i64 0, 4294967296) i64 @bucle_fixed_string_length(ptr noundef readonly captures(none) %0) local_unnamed_addr #13 {
  %2 = load i32, ptr %0, align 4, !tbaa !7
  %3 = zext i32 %2 to i64
  ret i64 %3
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef ptr @bucle_fixed_string_length_address(ptr noundef readnone returned captures(ret: address, provenance) %0) local_unnamed_addr #18 {
  ret ptr %0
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
define internal fastcc void @bucle_fixed_string_capacity_error(i64 noundef %0, i64 noundef %1) unnamed_addr #19 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef nonnull @.str.2.19) #24
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %0) #24
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef nonnull @.str.3) #24
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %1) #24
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #27
  unreachable
}

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #20

; Function Attrs: nofree nounwind uwtable
define dso_local noundef nonnull ptr @bucle_fixed_string_to_arc(ptr noundef readonly captures(none) %0) local_unnamed_addr #9 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 4
  %3 = load i32, ptr %0, align 4, !tbaa !7
  %4 = zext i32 %3 to i64
  %5 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %4)
  %6 = getelementptr inbounds nuw i8, ptr %5, i64 16
  %7 = load ptr, ptr %6, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %7, ptr nonnull readonly align 1 %2, i64 %4, i1 false)
  %8 = load ptr, ptr %6, align 8, !tbaa !16
  %9 = getelementptr inbounds nuw i8, ptr %8, i64 %4
  store i8 0, ptr %9, align 1, !tbaa !21
  store i64 %4, ptr %5, align 8, !tbaa !22
  ret ptr %5
}

; Function Attrs: nounwind uwtable
define dso_local noundef nonnull ptr @bucle_string_view_concat(ptr noundef readonly captures(none) %0, i64 noundef %1, ptr noundef readonly captures(none) %2, i64 noundef %3) local_unnamed_addr #14 {
  %5 = add i64 %3, %1
  %6 = add i64 %5, 1
  %7 = icmp slt i64 %6, 0
  br i1 %7, label %8, label %9

8:                                                ; preds = %4
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.17, i64 noundef %6) #24
  unreachable

9:                                                ; preds = %4
  %10 = tail call i64 @llvm.umax.i64(i64 %6, i64 1)
  %11 = tail call ptr @malloc(i64 noundef %10) #25
  %12 = icmp eq ptr %11, null
  br i1 %12, label %13, label %14

13:                                               ; preds = %9
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.17) #24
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

; Function Attrs: nofree nounwind uwtable
define dso_local noundef nonnull ptr @bucle_string_view_copy(ptr noundef readonly captures(none) %0, i64 noundef %1, i64 noundef %2, i64 noundef %3) local_unnamed_addr #9 {
  %5 = tail call i64 @llvm.smax.i64(i64 %2, i64 1)
  %6 = add nsw i64 %5, -1
  %7 = tail call i64 @llvm.umin.i64(i64 %6, i64 %1)
  %8 = sub i64 %1, %7
  %9 = tail call i64 @llvm.smax.i64(i64 %3, i64 0)
  %10 = tail call i64 @llvm.umin.i64(i64 %9, i64 %8)
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 %7
  %12 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %10)
  %13 = getelementptr inbounds nuw i8, ptr %12, i64 16
  %14 = load ptr, ptr %13, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %14, ptr readonly align 1 %11, i64 %10, i1 false)
  %15 = load ptr, ptr %13, align 8, !tbaa !16
  %16 = getelementptr inbounds nuw i8, ptr %15, i64 %10
  store i8 0, ptr %16, align 1, !tbaa !21
  store i64 %10, ptr %12, align 8, !tbaa !22
  ret ptr %12
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umin.i64(i64, i64) #7

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i64 0, 2) i64 @bucle_string_view_equal(ptr noundef readonly captures(none) %0, i64 noundef %1, ptr noundef readonly captures(none) %2, i64 noundef %3) local_unnamed_addr #21 {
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
define dso_local i64 @bucle_string_view_pos(ptr noundef readonly captures(none) %0, i64 noundef %1, ptr noundef %2, i64 noundef %3) local_unnamed_addr #21 {
  %5 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %2, ptr noundef nonnull dereferenceable(1) %0) #24
  %6 = icmp eq ptr %5, null
  %7 = ptrtoint ptr %5 to i64
  %8 = ptrtoint ptr %2 to i64
  %reass.sub = sub i64 %7, %8
  %9 = add i64 %reass.sub, 1
  %10 = select i1 %6, i64 0, i64 %9
  ret i64 %10
}

; Function Attrs: nounwind uwtable
define dso_local void @bucle_fixed_string_insert(ptr noundef captures(none) %0, ptr noundef captures(none) %1, i64 noundef %2, ptr noundef readonly captures(none) %3, i64 noundef %4, i64 noundef %5) local_unnamed_addr #14 {
  %7 = load i32, ptr %1, align 4, !tbaa !7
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
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.1.18, i64 noundef %4) #24
  unreachable

15:                                               ; preds = %12
  %16 = tail call i64 @llvm.umax.i64(i64 %4, i64 1)
  %17 = tail call ptr @malloc(i64 noundef %16) #25
  %18 = icmp eq ptr %17, null
  br i1 %18, label %19, label %20

19:                                               ; preds = %15
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.1.18) #24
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
  tail call void @free(ptr noundef nonnull %17)
  %29 = trunc i64 %9 to i32
  store i32 %29, ptr %1, align 4, !tbaa !7
  ret void
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @bucle_fixed_string_delete(ptr noundef captures(none) %0, ptr noundef captures(none) %1, i64 noundef %2, i64 noundef %3, i64 noundef %4) local_unnamed_addr #22 {
  %6 = load i32, ptr %1, align 4, !tbaa !7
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
  store i32 %23, ptr %1, align 4, !tbaa !7
  br label %24

24:                                               ; preds = %5, %13
  ret void
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #19 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef nonnull @.str.42) #24
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef %0) #24
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.53)
  tail call void @exit(i32 noundef 1) #27
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #19 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef nonnull @.str.2.44) #24
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef %0) #24
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef nonnull @.str.3.45) #24
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %1) #24
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.54)
  tail call void @exit(i32 noundef 1) #27
  unreachable
}

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #23

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #23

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
attributes #11 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #12 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: read) "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #13 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #14 = { nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #15 = { mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #16 = { mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #17 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #18 = { mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #19 = { cold nofree noreturn nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #20 = { nofree noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #21 = { mustprogress nofree norecurse nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #22 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #23 = { nofree nounwind }
attributes #24 = { nounwind }
attributes #25 = { allocsize(0) }
attributes #26 = { allocsize(1) }
attributes #27 = { cold noreturn nounwind }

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
