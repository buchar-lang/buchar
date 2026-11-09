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
@__bucle.src.1.c = local_unnamed_addr global i64 0
@__bucle.src.1.i = local_unnamed_addr global i64 0
@__bucle.src.1.k = local_unnamed_addr global i64 0
@__bucle.src.5.names = local_unnamed_addr global [2 x ptr] zeroinitializer
@.str.lit.88 = private unnamed_addr constant [5 x i8] c"wxyz\00", align 1
@.str.lit.161 = private unnamed_addr constant [4 x i8] c"one\00", align 1
@.str.lit.65 = private unnamed_addr constant [4 x i8] c"abc\00", align 1
@kPascalStringTypeId = internal unnamed_addr global i32 0, align 4
@kPascalStringDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str, i64 24, ptr @pascal_string_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str = private unnamed_addr constant [7 x i8] c"string\00", align 1
@kPascalEmptyStringData = internal global [1 x i8] zeroinitializer, align 1
@.str.15 = private unnamed_addr constant [14 x i8] c"string.concat\00", align 1
@.str.3 = private unnamed_addr constant [55 x i8] c"runtime error: fixed-string capacity exceeded (length=\00", align 1
@.str.4 = private unnamed_addr constant [12 x i8] c", capacity=\00", align 1
@.str.6 = private unnamed_addr constant [29 x i8] c"runtime error: string index \00", align 1
@.str.7 = private unnamed_addr constant [38 x i8] c" out of range for a string of length \00", align 1
@.str.34 = private unnamed_addr constant [34 x i8] c"runtime error: out of memory in '\00", align 1
@.str.3.37 = private unnamed_addr constant [15 x i8] c"' cannot hold \00", align 1
@.fmt.i64 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat
@.bucle_arc_site = private unnamed_addr constant [18 x i8] c"ARC type registry\00", align 1
@pool_current_page = internal unnamed_addr global [17 x ptr] zeroinitializer, align 16
@.str.45 = private unnamed_addr constant [5 x i8] c"free\00", align 1
@pool_empty_count = internal unnamed_addr global i32 0, align 4
@pool_empty_pages = internal unnamed_addr global ptr null, align 8
@.str.1.46 = private unnamed_addr constant [8 x i8] c"realloc\00", align 1
@pool_partial_pages = internal unnamed_addr global [17 x ptr] zeroinitializer, align 16
@.str.2.47 = private unnamed_addr constant [17 x i8] c"runtime error: '\00", align 1
@.str.4.49 = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@str = private unnamed_addr constant [2 x i8] c")\00", align 1
@str.58 = private unnamed_addr constant [2 x i8] c"'\00", align 1
@str.59 = private unnamed_addr constant [10 x i8] c" elements\00", align 1
@str.60 = private unnamed_addr constant [52 x i8] c"' of a block the program allocator did not allocate\00", align 1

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
  %6 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 4)
  %7 = getelementptr inbounds nuw i8, ptr %6, i64 16
  %8 = load ptr, ptr %7, align 8, !tbaa !18
  store i32 1684234849, ptr %8, align 1
  %9 = load ptr, ptr %7, align 8, !tbaa !18
  %10 = getelementptr inbounds nuw i8, ptr %9, i64 4
  store i8 0, ptr %10, align 1, !tbaa !23
  store i64 4, ptr %6, align 8, !tbaa !24
  %hdr.i = getelementptr i8, ptr %6, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 8
  %11 = add i64 %rc.i, 1
  store i64 %11, ptr %hdr.i, align 8
  %12 = load ptr, ptr @__bucle.src.1.s, align 8
  %13 = icmp eq ptr %12, null
  br i1 %13, label %bucle_arc_release.exit, label %do_release.i

do_release.i:                                     ; preds = %pascal_strings_init.exit
  %hdr.i1 = getelementptr i8, ptr %12, i64 -16
  %rc.i2 = load i64, ptr %hdr.i1, align 4
  %rc1.i = add i64 %rc.i2, -1
  store i64 %rc1.i, ptr %hdr.i1, align 4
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
  tail call void @bucle_pool_free(ptr %hdr.i1)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %pascal_strings_init.exit, %do_release.i, %skip_dtor.i
  store ptr %6, ptr @__bucle.src.1.s, align 8
  %rc.i5 = load i64, ptr %hdr.i, align 4
  %rc1.i6 = add i64 %rc.i5, -1
  store i64 %rc1.i6, ptr %hdr.i, align 4
  %19 = icmp eq i64 %rc1.i6, 0
  br i1 %19, label %do_free.i7, label %bucle_arc_release.exit19

do_free.i7:                                       ; preds = %bucle_arc_release.exit
  %tidp.i8 = getelementptr i8, ptr %6, i64 -8
  %tid.i9 = load i32, ptr %tidp.i8, align 4
  %20 = add i32 %tid.i9, -1
  %21 = icmp ult i32 %20, 63
  br i1 %21, label %lookup_desc.i11, label %skip_dtor.i10

lookup_desc.i11:                                  ; preds = %do_free.i7
  %idx.i12 = zext nneg i32 %tid.i9 to i64
  %slot.i13 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i12
  %desc.i14 = load ptr, ptr %slot.i13, align 8
  %22 = icmp eq ptr %desc.i14, null
  br i1 %22, label %skip_dtor.i10, label %read_dtor.i15

read_dtor.i15:                                    ; preds = %lookup_desc.i11
  %dtorp.i16 = getelementptr inbounds nuw i8, ptr %desc.i14, i64 16
  %dtor.i17 = load ptr, ptr %dtorp.i16, align 8
  %23 = icmp eq ptr %dtor.i17, null
  br i1 %23, label %skip_dtor.i10, label %call_dtor.i18

call_dtor.i18:                                    ; preds = %read_dtor.i15
  tail call void %dtor.i17(ptr nonnull %6)
  br label %skip_dtor.i10

skip_dtor.i10:                                    ; preds = %call_dtor.i18, %read_dtor.i15, %lookup_desc.i11, %do_free.i7
  tail call void @bucle_pool_free(ptr %hdr.i)
  br label %bucle_arc_release.exit19

bucle_arc_release.exit19:                         ; preds = %bucle_arc_release.exit, %skip_dtor.i10
  %24 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 4)
  %25 = getelementptr inbounds nuw i8, ptr %24, i64 16
  %26 = load ptr, ptr %25, align 8, !tbaa !18
  store i32 2054781047, ptr %26, align 1
  %27 = load ptr, ptr %25, align 8, !tbaa !18
  %28 = getelementptr inbounds nuw i8, ptr %27, i64 4
  store i8 0, ptr %28, align 1, !tbaa !23
  store i64 4, ptr %24, align 8, !tbaa !24
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(5) getelementptr inbounds nuw (i8, ptr @__bucle.src.1.f, i64 4), ptr noundef nonnull align 1 dereferenceable(5) @.str.lit.88, i64 5, i1 false)
  store i32 4, ptr @__bucle.src.1.f, align 8, !tbaa !9
  %hdr.i21 = getelementptr i8, ptr %24, i64 -16
  %rc.i22 = load i64, ptr %hdr.i21, align 8
  %rc1.i23 = add i64 %rc.i22, -1
  store i64 %rc1.i23, ptr %hdr.i21, align 8
  %29 = icmp eq i64 %rc1.i23, 0
  br i1 %29, label %do_free.i24, label %bucle_arc_release.exit36

do_free.i24:                                      ; preds = %bucle_arc_release.exit19
  %tidp.i25 = getelementptr i8, ptr %24, i64 -8
  %tid.i26 = load i32, ptr %tidp.i25, align 4
  %30 = add i32 %tid.i26, -1
  %31 = icmp ult i32 %30, 63
  br i1 %31, label %lookup_desc.i28, label %skip_dtor.i27

lookup_desc.i28:                                  ; preds = %do_free.i24
  %idx.i29 = zext nneg i32 %tid.i26 to i64
  %slot.i30 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i29
  %desc.i31 = load ptr, ptr %slot.i30, align 8
  %32 = icmp eq ptr %desc.i31, null
  br i1 %32, label %skip_dtor.i27, label %read_dtor.i32

read_dtor.i32:                                    ; preds = %lookup_desc.i28
  %dtorp.i33 = getelementptr inbounds nuw i8, ptr %desc.i31, i64 16
  %dtor.i34 = load ptr, ptr %dtorp.i33, align 8
  %33 = icmp eq ptr %dtor.i34, null
  br i1 %33, label %skip_dtor.i27, label %call_dtor.i35

call_dtor.i35:                                    ; preds = %read_dtor.i32
  tail call void %dtor.i34(ptr nonnull %24)
  br label %skip_dtor.i27

skip_dtor.i27:                                    ; preds = %call_dtor.i35, %read_dtor.i32, %lookup_desc.i28, %do_free.i24
  tail call void @bucle_pool_free(ptr %hdr.i21)
  br label %bucle_arc_release.exit36

bucle_arc_release.exit36:                         ; preds = %bucle_arc_release.exit19, %skip_dtor.i27
  %34 = load ptr, ptr @__bucle.src.1.s, align 8
  %35 = icmp eq ptr %34, null
  br i1 %35, label %bucle_string_arc_length.exit.thread, label %bucle_string_arc_length.exit

bucle_string_arc_length.exit:                     ; preds = %bucle_arc_release.exit36
  %36 = load i64, ptr %34, align 8, !tbaa !24
  %37 = icmp sgt i64 %36, 1
  br i1 %37, label %bucle_string_view_index.exit, label %bucle_string_arc_length.exit.thread

bucle_string_arc_length.exit.thread:              ; preds = %bucle_arc_release.exit36, %bucle_string_arc_length.exit
  %38 = phi i64 [ %36, %bucle_string_arc_length.exit ], [ 0, %bucle_arc_release.exit36 ]
  tail call fastcc void @string_index_error(i64 noundef 2, i64 noundef %38)
  unreachable

bucle_string_view_index.exit:                     ; preds = %bucle_string_arc_length.exit
  %39 = getelementptr inbounds nuw i8, ptr %34, i64 16
  %40 = load ptr, ptr %39, align 8, !tbaa !18
  %41 = getelementptr inbounds nuw i8, ptr %40, i64 1
  %42 = load i8, ptr %41, align 1, !tbaa !23
  %43 = zext i8 %42 to i64
  store i64 %43, ptr @__bucle.src.1.c, align 8
  %44 = zext i8 %42 to i32
  %putchar.i = tail call i32 @putchar(i32 %44)
  %45 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %46 = getelementptr inbounds nuw i8, ptr %45, i64 16
  %47 = load ptr, ptr %46, align 8, !tbaa !18
  store i8 32, ptr %47, align 1
  %48 = load ptr, ptr %46, align 8, !tbaa !18
  %49 = getelementptr inbounds nuw i8, ptr %48, i64 1
  store i8 0, ptr %49, align 1, !tbaa !23
  store i64 1, ptr %45, align 8, !tbaa !24
  %50 = load ptr, ptr %46, align 8, !tbaa !18
  %51 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.49, ptr noundef %50) #28
  %52 = load i64, ptr @__bucle.src.1.c, align 8
  %53 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %52)
  %54 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %55 = getelementptr inbounds nuw i8, ptr %54, i64 16
  %56 = load ptr, ptr %55, align 8, !tbaa !18
  store i8 32, ptr %56, align 1
  %57 = load ptr, ptr %55, align 8, !tbaa !18
  %58 = getelementptr inbounds nuw i8, ptr %57, i64 1
  store i8 0, ptr %58, align 1, !tbaa !23
  store i64 1, ptr %54, align 8, !tbaa !24
  %59 = load ptr, ptr %55, align 8, !tbaa !18
  %60 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.49, ptr noundef %59) #28
  %61 = load i32, ptr @__bucle.src.1.f, align 8, !tbaa !9
  %62 = icmp ugt i32 %61, 2
  br i1 %62, label %bucle_string_view_index.exit37, label %63

63:                                               ; preds = %bucle_string_view_index.exit
  %64 = zext nneg i32 %61 to i64
  tail call fastcc void @string_index_error(i64 noundef 3, i64 noundef %64)
  unreachable

bucle_string_view_index.exit37:                   ; preds = %bucle_string_view_index.exit
  %65 = load i8, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.f, i64 6), align 2, !tbaa !23
  %66 = zext i8 %65 to i32
  %putchar.i38 = tail call i32 @putchar(i32 %66)
  %67 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %68 = getelementptr inbounds nuw i8, ptr %67, i64 16
  %69 = load ptr, ptr %68, align 8, !tbaa !18
  store i8 32, ptr %69, align 1
  %70 = load ptr, ptr %68, align 8, !tbaa !18
  %71 = getelementptr inbounds nuw i8, ptr %70, i64 1
  store i8 0, ptr %71, align 1, !tbaa !23
  store i64 1, ptr %67, align 8, !tbaa !24
  %72 = load ptr, ptr %68, align 8, !tbaa !18
  %73 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.49, ptr noundef %72) #28
  %74 = load ptr, ptr @__bucle.src.1.s, align 8
  %75 = icmp eq ptr %74, null
  br i1 %75, label %bucle_string_arc_length.exit40.thread, label %bucle_string_arc_length.exit40

bucle_string_arc_length.exit40:                   ; preds = %bucle_string_view_index.exit37
  %76 = load i64, ptr %74, align 8, !tbaa !24
  %77 = icmp sgt i64 %76, 0
  br i1 %77, label %bucle_string_view_index.exit41, label %bucle_string_arc_length.exit40.thread

bucle_string_arc_length.exit40.thread:            ; preds = %bucle_string_view_index.exit37, %bucle_string_arc_length.exit40
  %78 = phi i64 [ %76, %bucle_string_arc_length.exit40 ], [ 0, %bucle_string_view_index.exit37 ]
  tail call fastcc void @string_index_error(i64 noundef %78, i64 noundef %78)
  unreachable

bucle_string_view_index.exit41:                   ; preds = %bucle_string_arc_length.exit40
  %79 = getelementptr inbounds nuw i8, ptr %74, i64 16
  %80 = load ptr, ptr %79, align 8, !tbaa !18
  %81 = getelementptr i8, ptr %80, i64 %76
  %82 = getelementptr i8, ptr %81, i64 -1
  %83 = load i8, ptr %82, align 1, !tbaa !23
  %84 = zext i8 %83 to i32
  %putchar.i42 = tail call i32 @putchar(i32 %84)
  %putchar.i43 = tail call i32 @putchar(i32 10)
  %hdr.i45 = getelementptr i8, ptr %67, i64 -16
  %rc.i46 = load i64, ptr %hdr.i45, align 4
  %rc1.i47 = add i64 %rc.i46, -1
  store i64 %rc1.i47, ptr %hdr.i45, align 4
  %85 = icmp eq i64 %rc1.i47, 0
  br i1 %85, label %do_free.i48, label %bucle_arc_release.exit60

do_free.i48:                                      ; preds = %bucle_string_view_index.exit41
  %tidp.i49 = getelementptr i8, ptr %67, i64 -8
  %tid.i50 = load i32, ptr %tidp.i49, align 4
  %86 = add i32 %tid.i50, -1
  %87 = icmp ult i32 %86, 63
  br i1 %87, label %lookup_desc.i52, label %skip_dtor.i51

lookup_desc.i52:                                  ; preds = %do_free.i48
  %idx.i53 = zext nneg i32 %tid.i50 to i64
  %slot.i54 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i53
  %desc.i55 = load ptr, ptr %slot.i54, align 8
  %88 = icmp eq ptr %desc.i55, null
  br i1 %88, label %skip_dtor.i51, label %read_dtor.i56

read_dtor.i56:                                    ; preds = %lookup_desc.i52
  %dtorp.i57 = getelementptr inbounds nuw i8, ptr %desc.i55, i64 16
  %dtor.i58 = load ptr, ptr %dtorp.i57, align 8
  %89 = icmp eq ptr %dtor.i58, null
  br i1 %89, label %skip_dtor.i51, label %call_dtor.i59

call_dtor.i59:                                    ; preds = %read_dtor.i56
  tail call void %dtor.i58(ptr nonnull %67)
  br label %skip_dtor.i51

skip_dtor.i51:                                    ; preds = %call_dtor.i59, %read_dtor.i56, %lookup_desc.i52, %do_free.i48
  tail call void @bucle_pool_free(ptr %hdr.i45)
  br label %bucle_arc_release.exit60

bucle_arc_release.exit60:                         ; preds = %bucle_string_view_index.exit41, %skip_dtor.i51
  %hdr.i62 = getelementptr i8, ptr %54, i64 -16
  %rc.i63 = load i64, ptr %hdr.i62, align 4
  %rc1.i64 = add i64 %rc.i63, -1
  store i64 %rc1.i64, ptr %hdr.i62, align 4
  %90 = icmp eq i64 %rc1.i64, 0
  br i1 %90, label %do_free.i65, label %bucle_arc_release.exit77

do_free.i65:                                      ; preds = %bucle_arc_release.exit60
  %tidp.i66 = getelementptr i8, ptr %54, i64 -8
  %tid.i67 = load i32, ptr %tidp.i66, align 4
  %91 = add i32 %tid.i67, -1
  %92 = icmp ult i32 %91, 63
  br i1 %92, label %lookup_desc.i69, label %skip_dtor.i68

lookup_desc.i69:                                  ; preds = %do_free.i65
  %idx.i70 = zext nneg i32 %tid.i67 to i64
  %slot.i71 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i70
  %desc.i72 = load ptr, ptr %slot.i71, align 8
  %93 = icmp eq ptr %desc.i72, null
  br i1 %93, label %skip_dtor.i68, label %read_dtor.i73

read_dtor.i73:                                    ; preds = %lookup_desc.i69
  %dtorp.i74 = getelementptr inbounds nuw i8, ptr %desc.i72, i64 16
  %dtor.i75 = load ptr, ptr %dtorp.i74, align 8
  %94 = icmp eq ptr %dtor.i75, null
  br i1 %94, label %skip_dtor.i68, label %call_dtor.i76

call_dtor.i76:                                    ; preds = %read_dtor.i73
  tail call void %dtor.i75(ptr nonnull %54)
  br label %skip_dtor.i68

skip_dtor.i68:                                    ; preds = %call_dtor.i76, %read_dtor.i73, %lookup_desc.i69, %do_free.i65
  tail call void @bucle_pool_free(ptr %hdr.i62)
  br label %bucle_arc_release.exit77

bucle_arc_release.exit77:                         ; preds = %bucle_arc_release.exit60, %skip_dtor.i68
  %hdr.i79 = getelementptr i8, ptr %45, i64 -16
  %rc.i80 = load i64, ptr %hdr.i79, align 4
  %rc1.i81 = add i64 %rc.i80, -1
  store i64 %rc1.i81, ptr %hdr.i79, align 4
  %95 = icmp eq i64 %rc1.i81, 0
  br i1 %95, label %do_free.i82, label %bucle_arc_release.exit94

do_free.i82:                                      ; preds = %bucle_arc_release.exit77
  %tidp.i83 = getelementptr i8, ptr %45, i64 -8
  %tid.i84 = load i32, ptr %tidp.i83, align 4
  %96 = add i32 %tid.i84, -1
  %97 = icmp ult i32 %96, 63
  br i1 %97, label %lookup_desc.i86, label %skip_dtor.i85

lookup_desc.i86:                                  ; preds = %do_free.i82
  %idx.i87 = zext nneg i32 %tid.i84 to i64
  %slot.i88 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i87
  %desc.i89 = load ptr, ptr %slot.i88, align 8
  %98 = icmp eq ptr %desc.i89, null
  br i1 %98, label %skip_dtor.i85, label %read_dtor.i90

read_dtor.i90:                                    ; preds = %lookup_desc.i86
  %dtorp.i91 = getelementptr inbounds nuw i8, ptr %desc.i89, i64 16
  %dtor.i92 = load ptr, ptr %dtorp.i91, align 8
  %99 = icmp eq ptr %dtor.i92, null
  br i1 %99, label %skip_dtor.i85, label %call_dtor.i93

call_dtor.i93:                                    ; preds = %read_dtor.i90
  tail call void %dtor.i92(ptr nonnull %45)
  br label %skip_dtor.i85

skip_dtor.i85:                                    ; preds = %call_dtor.i93, %read_dtor.i90, %lookup_desc.i86, %do_free.i82
  tail call void @bucle_pool_free(ptr %hdr.i79)
  br label %bucle_arc_release.exit94

bucle_arc_release.exit94:                         ; preds = %bucle_arc_release.exit77, %skip_dtor.i85
  %100 = load ptr, ptr @__bucle.src.1.s, align 8
  %101 = icmp eq ptr %100, null
  br i1 %101, label %bucle_arc_retain.exit, label %do_retain.i

do_retain.i:                                      ; preds = %bucle_arc_release.exit94
  %hdr.i95 = getelementptr i8, ptr %100, i64 -16
  %rc.i96 = load i64, ptr %hdr.i95, align 4
  %102 = add i64 %rc.i96, 1
  store i64 %102, ptr %hdr.i95, align 4
  br label %bucle_arc_retain.exit

bucle_arc_retain.exit:                            ; preds = %bucle_arc_release.exit94, %do_retain.i
  %103 = load ptr, ptr @__bucle.src.1.t, align 8
  %104 = icmp eq ptr %103, null
  br i1 %104, label %bucle_arc_release.exit113, label %do_release.i97

do_release.i97:                                   ; preds = %bucle_arc_retain.exit
  %hdr.i98 = getelementptr i8, ptr %103, i64 -16
  %rc.i99 = load i64, ptr %hdr.i98, align 4
  %rc1.i100 = add i64 %rc.i99, -1
  store i64 %rc1.i100, ptr %hdr.i98, align 4
  %105 = icmp eq i64 %rc1.i100, 0
  br i1 %105, label %do_free.i101, label %bucle_arc_release.exit113

do_free.i101:                                     ; preds = %do_release.i97
  %tidp.i102 = getelementptr i8, ptr %103, i64 -8
  %tid.i103 = load i32, ptr %tidp.i102, align 4
  %106 = add i32 %tid.i103, -1
  %107 = icmp ult i32 %106, 63
  br i1 %107, label %lookup_desc.i105, label %skip_dtor.i104

lookup_desc.i105:                                 ; preds = %do_free.i101
  %idx.i106 = zext nneg i32 %tid.i103 to i64
  %slot.i107 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i106
  %desc.i108 = load ptr, ptr %slot.i107, align 8
  %108 = icmp eq ptr %desc.i108, null
  br i1 %108, label %skip_dtor.i104, label %read_dtor.i109

read_dtor.i109:                                   ; preds = %lookup_desc.i105
  %dtorp.i110 = getelementptr inbounds nuw i8, ptr %desc.i108, i64 16
  %dtor.i111 = load ptr, ptr %dtorp.i110, align 8
  %109 = icmp eq ptr %dtor.i111, null
  br i1 %109, label %skip_dtor.i104, label %call_dtor.i112

call_dtor.i112:                                   ; preds = %read_dtor.i109
  tail call void %dtor.i111(ptr nonnull %103)
  br label %skip_dtor.i104

skip_dtor.i104:                                   ; preds = %call_dtor.i112, %read_dtor.i109, %lookup_desc.i105, %do_free.i101
  tail call void @bucle_pool_free(ptr %hdr.i98)
  br label %bucle_arc_release.exit113

bucle_arc_release.exit113:                        ; preds = %bucle_arc_retain.exit, %do_release.i97, %skip_dtor.i104
  store ptr %100, ptr @__bucle.src.1.t, align 8
  %110 = load ptr, ptr @__bucle.src.1.s, align 8
  %111 = icmp eq ptr %110, null
  br i1 %111, label %bucle_string_arc_length.exit117.thread, label %bucle_arc_refcount.exit.i

bucle_arc_refcount.exit.i:                        ; preds = %bucle_arc_release.exit113
  %hdr.i.i = getelementptr i8, ptr %110, i64 -16
  %112 = load i64, ptr %hdr.i.i, align 4
  %113 = icmp eq i64 %112, 1
  br i1 %113, label %bucle_string_arc_length.exit117, label %do_release.i.i

do_release.i.i:                                   ; preds = %bucle_arc_refcount.exit.i
  %114 = getelementptr inbounds nuw i8, ptr %110, i64 16
  %115 = load ptr, ptr %114, align 8, !tbaa !18
  %116 = load i64, ptr %110, align 8, !tbaa !24
  %117 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %116)
  %118 = getelementptr inbounds nuw i8, ptr %117, i64 16
  %119 = load ptr, ptr %118, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %119, ptr readonly align 1 %115, i64 %116, i1 false)
  %120 = load ptr, ptr %118, align 8, !tbaa !18
  %121 = getelementptr inbounds i8, ptr %120, i64 %116
  store i8 0, ptr %121, align 1, !tbaa !23
  store i64 %116, ptr %117, align 8, !tbaa !24
  %rc.i.i = load i64, ptr %hdr.i.i, align 8
  %rc1.i.i = add i64 %rc.i.i, -1
  store i64 %rc1.i.i, ptr %hdr.i.i, align 8
  %122 = icmp eq i64 %rc1.i.i, 0
  br i1 %122, label %do_free.i.i, label %bucle_string_arc_length.exit117

do_free.i.i:                                      ; preds = %do_release.i.i
  %tidp.i.i = getelementptr i8, ptr %110, i64 -8
  %tid.i.i = load i32, ptr %tidp.i.i, align 4
  %123 = add i32 %tid.i.i, -1
  %124 = icmp ult i32 %123, 63
  br i1 %124, label %lookup_desc.i.i, label %skip_dtor.i.i

lookup_desc.i.i:                                  ; preds = %do_free.i.i
  %idx.i.i114 = zext nneg i32 %tid.i.i to i64
  %slot.i.i115 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i114
  %desc.i.i = load ptr, ptr %slot.i.i115, align 8
  %125 = icmp eq ptr %desc.i.i, null
  br i1 %125, label %skip_dtor.i.i, label %read_dtor.i.i

read_dtor.i.i:                                    ; preds = %lookup_desc.i.i
  %dtorp.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i, i64 16
  %dtor.i.i = load ptr, ptr %dtorp.i.i, align 8
  %126 = icmp eq ptr %dtor.i.i, null
  br i1 %126, label %skip_dtor.i.i, label %call_dtor.i.i

call_dtor.i.i:                                    ; preds = %read_dtor.i.i
  tail call void %dtor.i.i(ptr nonnull %110) #28
  br label %skip_dtor.i.i

skip_dtor.i.i:                                    ; preds = %call_dtor.i.i, %read_dtor.i.i, %lookup_desc.i.i, %do_free.i.i
  tail call void @bucle_pool_free(ptr %hdr.i.i)
  br label %bucle_string_arc_length.exit117

bucle_string_arc_length.exit117:                  ; preds = %skip_dtor.i.i, %do_release.i.i, %bucle_arc_refcount.exit.i
  %.ph = phi ptr [ %117, %skip_dtor.i.i ], [ %117, %do_release.i.i ], [ %110, %bucle_arc_refcount.exit.i ]
  store ptr %.ph, ptr @__bucle.src.1.s, align 8
  %127 = load i64, ptr %.ph, align 8, !tbaa !24
  %128 = icmp sgt i64 %127, 0
  br i1 %128, label %bucle_string_view_set_index.exit, label %bucle_string_arc_length.exit117.thread

bucle_string_arc_length.exit117.thread:           ; preds = %bucle_arc_release.exit113, %bucle_string_arc_length.exit117
  %129 = phi i64 [ %127, %bucle_string_arc_length.exit117 ], [ 0, %bucle_arc_release.exit113 ]
  tail call fastcc void @string_index_error(i64 noundef 1, i64 noundef %129)
  unreachable

bucle_string_view_set_index.exit:                 ; preds = %bucle_string_arc_length.exit117
  %130 = getelementptr inbounds nuw i8, ptr %.ph, i64 16
  %131 = load ptr, ptr %130, align 8, !tbaa !18
  store i8 65, ptr %131, align 1, !tbaa !23
  %132 = load ptr, ptr @__bucle.src.1.s, align 8
  %133 = icmp eq ptr %132, null
  br i1 %133, label %write_cstr.exit, label %134

134:                                              ; preds = %bucle_string_view_set_index.exit
  %135 = getelementptr inbounds nuw i8, ptr %132, i64 16
  %136 = load ptr, ptr %135, align 8, !tbaa !18
  br label %write_cstr.exit

write_cstr.exit:                                  ; preds = %bucle_string_view_set_index.exit, %134
  %137 = phi ptr [ %136, %134 ], [ @kPascalEmptyStringData, %bucle_string_view_set_index.exit ]
  %138 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.49, ptr noundef %137) #28
  %139 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %140 = getelementptr inbounds nuw i8, ptr %139, i64 16
  %141 = load ptr, ptr %140, align 8, !tbaa !18
  store i8 32, ptr %141, align 1
  %142 = load ptr, ptr %140, align 8, !tbaa !18
  %143 = getelementptr inbounds nuw i8, ptr %142, i64 1
  store i8 0, ptr %143, align 1, !tbaa !23
  store i64 1, ptr %139, align 8, !tbaa !24
  %144 = load ptr, ptr %140, align 8, !tbaa !18
  %145 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.49, ptr noundef %144) #28
  %146 = load ptr, ptr @__bucle.src.1.t, align 8
  %147 = icmp eq ptr %146, null
  br i1 %147, label %write_cstr.exit118, label %148

148:                                              ; preds = %write_cstr.exit
  %149 = getelementptr inbounds nuw i8, ptr %146, i64 16
  %150 = load ptr, ptr %149, align 8, !tbaa !18
  br label %write_cstr.exit118

write_cstr.exit118:                               ; preds = %write_cstr.exit, %148
  %151 = phi ptr [ %150, %148 ], [ @kPascalEmptyStringData, %write_cstr.exit ]
  %152 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.49, ptr noundef %151) #28
  %putchar.i119 = tail call i32 @putchar(i32 10)
  %hdr.i121 = getelementptr i8, ptr %139, i64 -16
  %rc.i122 = load i64, ptr %hdr.i121, align 4
  %rc1.i123 = add i64 %rc.i122, -1
  store i64 %rc1.i123, ptr %hdr.i121, align 4
  %153 = icmp eq i64 %rc1.i123, 0
  br i1 %153, label %do_free.i124, label %bucle_arc_release.exit136

do_free.i124:                                     ; preds = %write_cstr.exit118
  %tidp.i125 = getelementptr i8, ptr %139, i64 -8
  %tid.i126 = load i32, ptr %tidp.i125, align 4
  %154 = add i32 %tid.i126, -1
  %155 = icmp ult i32 %154, 63
  br i1 %155, label %lookup_desc.i128, label %skip_dtor.i127

lookup_desc.i128:                                 ; preds = %do_free.i124
  %idx.i129 = zext nneg i32 %tid.i126 to i64
  %slot.i130 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i129
  %desc.i131 = load ptr, ptr %slot.i130, align 8
  %156 = icmp eq ptr %desc.i131, null
  br i1 %156, label %skip_dtor.i127, label %read_dtor.i132

read_dtor.i132:                                   ; preds = %lookup_desc.i128
  %dtorp.i133 = getelementptr inbounds nuw i8, ptr %desc.i131, i64 16
  %dtor.i134 = load ptr, ptr %dtorp.i133, align 8
  %157 = icmp eq ptr %dtor.i134, null
  br i1 %157, label %skip_dtor.i127, label %call_dtor.i135

call_dtor.i135:                                   ; preds = %read_dtor.i132
  tail call void %dtor.i134(ptr nonnull %139)
  br label %skip_dtor.i127

skip_dtor.i127:                                   ; preds = %call_dtor.i135, %read_dtor.i132, %lookup_desc.i128, %do_free.i124
  tail call void @bucle_pool_free(ptr %hdr.i121)
  br label %bucle_arc_release.exit136

bucle_arc_release.exit136:                        ; preds = %write_cstr.exit118, %skip_dtor.i127
  %158 = load ptr, ptr @__bucle.src.1.s, align 8
  %159 = icmp eq ptr %158, null
  br i1 %159, label %bucle_string_arc_length.exit138.thread, label %bucle_string_arc_length.exit138

bucle_string_arc_length.exit138:                  ; preds = %bucle_arc_release.exit136
  %160 = load i64, ptr %158, align 8, !tbaa !24
  %161 = icmp sgt i64 %160, 0
  br i1 %161, label %bucle_string_view_index.exit139, label %bucle_string_arc_length.exit138.thread

bucle_string_arc_length.exit138.thread:           ; preds = %bucle_arc_release.exit136, %bucle_string_arc_length.exit138
  %162 = phi i64 [ %160, %bucle_string_arc_length.exit138 ], [ 0, %bucle_arc_release.exit136 ]
  tail call fastcc void @string_index_error(i64 noundef 1, i64 noundef %162)
  unreachable

bucle_string_view_index.exit139:                  ; preds = %bucle_string_arc_length.exit138
  %163 = load i32, ptr @__bucle.src.1.f, align 8, !tbaa !9
  %.not571 = icmp eq i32 %163, 0
  br i1 %.not571, label %164, label %bucle_string_view_set_index.exit140

164:                                              ; preds = %bucle_string_view_index.exit139
  tail call fastcc void @string_index_error(i64 noundef 1, i64 noundef 0)
  unreachable

bucle_string_view_set_index.exit140:              ; preds = %bucle_string_view_index.exit139
  %165 = getelementptr inbounds nuw i8, ptr %158, i64 16
  %166 = load ptr, ptr %165, align 8, !tbaa !18
  %167 = load i8, ptr %166, align 1, !tbaa !23
  store i8 %167, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.f, i64 4), align 4, !tbaa !23
  %168 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.49, ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @__bucle.src.1.f, i64 4)) #28
  %putchar.i141 = tail call i32 @putchar(i32 10)
  %169 = load ptr, ptr @__bucle.src.1.t, align 8
  %170 = icmp eq ptr %169, null
  br i1 %170, label %write_cstr.exit142, label %pascal_string_length.exit.i

pascal_string_length.exit.i:                      ; preds = %bucle_string_view_set_index.exit140
  %171 = load i64, ptr %169, align 8, !tbaa !24
  %.not13.i = icmp slt i64 %171, 1
  br i1 %.not13.i, label %__bucle.src.2.up.exit.thread569, label %for.body1.i

for.body1.i:                                      ; preds = %pascal_string_length.exit.i, %bucle_string_view_set_index.exit.i
  %.014.i = phi i64 [ %200, %bucle_string_view_set_index.exit.i ], [ 1, %pascal_string_length.exit.i ]
  %172 = load ptr, ptr @__bucle.src.1.t, align 8
  %.not23.not.i.not.not.not.not = icmp eq ptr %172, null
  br i1 %.not23.not.i.not.not.not.not, label %bucle_string_arc_length.exit.i, label %bucle_string_arc_length.exit.thread.i

bucle_string_arc_length.exit.thread.i:            ; preds = %for.body1.i
  %173 = load i64, ptr %172, align 8, !tbaa !24
  %174 = add i64 %.014.i, -1
  %175 = icmp slt i64 %174, %173
  br i1 %175, label %bucle_arc_refcount.exit.i.i, label %bucle_string_arc_length.exit.i

bucle_string_arc_length.exit.i:                   ; preds = %bucle_string_arc_length.exit.thread.i, %for.body1.i
  %176 = phi i64 [ 0, %for.body1.i ], [ %173, %bucle_string_arc_length.exit.thread.i ]
  tail call fastcc void @string_index_error(i64 noundef %.014.i, i64 noundef %176)
  unreachable

bucle_arc_refcount.exit.i.i:                      ; preds = %bucle_string_arc_length.exit.thread.i
  %177 = getelementptr inbounds nuw i8, ptr %172, i64 16
  %178 = load ptr, ptr %177, align 8, !tbaa !18
  %179 = getelementptr inbounds nuw i8, ptr %178, i64 %174
  %180 = load i8, ptr %179, align 1, !tbaa !23
  %181 = add i8 %180, -32
  %hdr.i.i.i = getelementptr i8, ptr %172, i64 -16
  %182 = load i64, ptr %hdr.i.i.i, align 8
  %183 = icmp eq i64 %182, 1
  br i1 %183, label %bucle_string_arc_length.exit6.i, label %do_release.i.i.i

do_release.i.i.i:                                 ; preds = %bucle_arc_refcount.exit.i.i
  %184 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %173)
  %185 = getelementptr inbounds nuw i8, ptr %184, i64 16
  %186 = load ptr, ptr %185, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %186, ptr nonnull readonly align 1 %178, i64 %173, i1 false)
  %187 = load ptr, ptr %185, align 8, !tbaa !18
  %188 = getelementptr inbounds i8, ptr %187, i64 %173
  store i8 0, ptr %188, align 1, !tbaa !23
  store i64 %173, ptr %184, align 8, !tbaa !24
  %rc.i.i.i = load i64, ptr %hdr.i.i.i, align 4
  %rc1.i.i.i = add i64 %rc.i.i.i, -1
  store i64 %rc1.i.i.i, ptr %hdr.i.i.i, align 4
  %189 = icmp eq i64 %rc1.i.i.i, 0
  br i1 %189, label %do_free.i.i.i, label %bucle_string_arc_length.exit6.i

do_free.i.i.i:                                    ; preds = %do_release.i.i.i
  %tidp.i.i.i = getelementptr i8, ptr %172, i64 -8
  %tid.i.i.i = load i32, ptr %tidp.i.i.i, align 4
  %190 = add i32 %tid.i.i.i, -1
  %191 = icmp ult i32 %190, 63
  br i1 %191, label %lookup_desc.i.i.i, label %skip_dtor.i.i.i

lookup_desc.i.i.i:                                ; preds = %do_free.i.i.i
  %idx.i.i.i = zext nneg i32 %tid.i.i.i to i64
  %slot.i.i.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i
  %desc.i.i.i = load ptr, ptr %slot.i.i.i, align 8
  %192 = icmp eq ptr %desc.i.i.i, null
  br i1 %192, label %skip_dtor.i.i.i, label %read_dtor.i.i.i

read_dtor.i.i.i:                                  ; preds = %lookup_desc.i.i.i
  %dtorp.i.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i.i, i64 16
  %dtor.i.i.i = load ptr, ptr %dtorp.i.i.i, align 8
  %193 = icmp eq ptr %dtor.i.i.i, null
  br i1 %193, label %skip_dtor.i.i.i, label %call_dtor.i.i.i

call_dtor.i.i.i:                                  ; preds = %read_dtor.i.i.i
  tail call void %dtor.i.i.i(ptr nonnull %172) #28
  br label %skip_dtor.i.i.i

skip_dtor.i.i.i:                                  ; preds = %call_dtor.i.i.i, %read_dtor.i.i.i, %lookup_desc.i.i.i, %do_free.i.i.i
  tail call void @bucle_pool_free(ptr %hdr.i.i.i)
  br label %bucle_string_arc_length.exit6.i

bucle_string_arc_length.exit6.i:                  ; preds = %skip_dtor.i.i.i, %do_release.i.i.i, %bucle_arc_refcount.exit.i.i
  %.ph.i = phi ptr [ %184, %skip_dtor.i.i.i ], [ %184, %do_release.i.i.i ], [ %172, %bucle_arc_refcount.exit.i.i ]
  store ptr %.ph.i, ptr @__bucle.src.1.t, align 8
  %194 = load i64, ptr %.ph.i, align 8, !tbaa !24
  %195 = icmp slt i64 %174, %194
  br i1 %195, label %bucle_string_view_set_index.exit.i, label %196

196:                                              ; preds = %bucle_string_arc_length.exit6.i
  tail call fastcc void @string_index_error(i64 noundef %.014.i, i64 noundef %194)
  unreachable

bucle_string_view_set_index.exit.i:               ; preds = %bucle_string_arc_length.exit6.i
  %197 = getelementptr inbounds nuw i8, ptr %.ph.i, i64 16
  %198 = load ptr, ptr %197, align 8, !tbaa !18
  %199 = getelementptr inbounds nuw i8, ptr %198, i64 %174
  store i8 %181, ptr %199, align 1, !tbaa !23
  %200 = add nuw i64 %.014.i, 1
  %.not.i = icmp sgt i64 %200, %171
  br i1 %.not.i, label %__bucle.src.2.up.exit, label %for.body1.i

__bucle.src.2.up.exit:                            ; preds = %bucle_string_view_set_index.exit.i
  %.pr = load ptr, ptr @__bucle.src.1.t, align 8
  %201 = icmp eq ptr %.pr, null
  br i1 %201, label %write_cstr.exit142, label %__bucle.src.2.up.exit.thread569

__bucle.src.2.up.exit.thread569:                  ; preds = %pascal_string_length.exit.i, %__bucle.src.2.up.exit
  %202 = phi ptr [ %.pr, %__bucle.src.2.up.exit ], [ %169, %pascal_string_length.exit.i ]
  %203 = getelementptr inbounds nuw i8, ptr %202, i64 16
  %204 = load ptr, ptr %203, align 8, !tbaa !18
  br label %write_cstr.exit142

write_cstr.exit142:                               ; preds = %bucle_string_view_set_index.exit140, %__bucle.src.2.up.exit, %__bucle.src.2.up.exit.thread569
  %205 = phi ptr [ %204, %__bucle.src.2.up.exit.thread569 ], [ @kPascalEmptyStringData, %__bucle.src.2.up.exit ], [ @kPascalEmptyStringData, %bucle_string_view_set_index.exit140 ]
  %206 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.49, ptr noundef %205) #28
  %207 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %208 = getelementptr inbounds nuw i8, ptr %207, i64 16
  %209 = load ptr, ptr %208, align 8, !tbaa !18
  store i8 32, ptr %209, align 1
  %210 = load ptr, ptr %208, align 8, !tbaa !18
  %211 = getelementptr inbounds nuw i8, ptr %210, i64 1
  store i8 0, ptr %211, align 1, !tbaa !23
  store i64 1, ptr %207, align 8, !tbaa !24
  %212 = load ptr, ptr %208, align 8, !tbaa !18
  %213 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.49, ptr noundef %212) #28
  %214 = load ptr, ptr @__bucle.src.1.s, align 8
  %215 = icmp eq ptr %214, null
  br i1 %215, label %write_cstr.exit143, label %216

216:                                              ; preds = %write_cstr.exit142
  %217 = getelementptr inbounds nuw i8, ptr %214, i64 16
  %218 = load ptr, ptr %217, align 8, !tbaa !18
  br label %write_cstr.exit143

write_cstr.exit143:                               ; preds = %write_cstr.exit142, %216
  %219 = phi ptr [ %218, %216 ], [ @kPascalEmptyStringData, %write_cstr.exit142 ]
  %220 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.49, ptr noundef %219) #28
  %putchar.i144 = tail call i32 @putchar(i32 10)
  %hdr.i146 = getelementptr i8, ptr %207, i64 -16
  %rc.i147 = load i64, ptr %hdr.i146, align 4
  %rc1.i148 = add i64 %rc.i147, -1
  store i64 %rc1.i148, ptr %hdr.i146, align 4
  %221 = icmp eq i64 %rc1.i148, 0
  br i1 %221, label %do_free.i149, label %bucle_arc_release.exit161

do_free.i149:                                     ; preds = %write_cstr.exit143
  %tidp.i150 = getelementptr i8, ptr %207, i64 -8
  %tid.i151 = load i32, ptr %tidp.i150, align 4
  %222 = add i32 %tid.i151, -1
  %223 = icmp ult i32 %222, 63
  br i1 %223, label %lookup_desc.i153, label %skip_dtor.i152

lookup_desc.i153:                                 ; preds = %do_free.i149
  %idx.i154 = zext nneg i32 %tid.i151 to i64
  %slot.i155 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i154
  %desc.i156 = load ptr, ptr %slot.i155, align 8
  %224 = icmp eq ptr %desc.i156, null
  br i1 %224, label %skip_dtor.i152, label %read_dtor.i157

read_dtor.i157:                                   ; preds = %lookup_desc.i153
  %dtorp.i158 = getelementptr inbounds nuw i8, ptr %desc.i156, i64 16
  %dtor.i159 = load ptr, ptr %dtorp.i158, align 8
  %225 = icmp eq ptr %dtor.i159, null
  br i1 %225, label %skip_dtor.i152, label %call_dtor.i160

call_dtor.i160:                                   ; preds = %read_dtor.i157
  tail call void %dtor.i159(ptr nonnull %207)
  br label %skip_dtor.i152

skip_dtor.i152:                                   ; preds = %call_dtor.i160, %read_dtor.i157, %lookup_desc.i153, %do_free.i149
  tail call void @bucle_pool_free(ptr %hdr.i146)
  br label %bucle_arc_release.exit161

bucle_arc_release.exit161:                        ; preds = %write_cstr.exit143, %skip_dtor.i152
  %226 = load ptr, ptr @__bucle.src.1.t, align 8
  %227 = icmp eq ptr %226, null
  br i1 %227, label %bucle_string_arc_length.exit.thread.i165, label %bucle_string_arc_length.exit.i162

bucle_string_arc_length.exit.i162:                ; preds = %bucle_arc_release.exit161
  %hdr.i.i163 = getelementptr i8, ptr %226, i64 -16
  %rc.i.i164 = load i64, ptr %hdr.i.i163, align 4
  %228 = add i64 %rc.i.i164, 1
  store i64 %228, ptr %hdr.i.i163, align 4
  %229 = load i64, ptr %226, align 8, !tbaa !24
  %230 = icmp sgt i64 %229, 0
  br i1 %230, label %do_release.i.i166, label %bucle_string_arc_length.exit.thread.i165

bucle_string_arc_length.exit.thread.i165:         ; preds = %bucle_string_arc_length.exit.i162, %bucle_arc_release.exit161
  %231 = phi i64 [ %229, %bucle_string_arc_length.exit.i162 ], [ 0, %bucle_arc_release.exit161 ]
  tail call fastcc void @string_index_error(i64 noundef 1, i64 noundef %231)
  unreachable

do_release.i.i166:                                ; preds = %bucle_string_arc_length.exit.i162
  %232 = getelementptr inbounds nuw i8, ptr %226, i64 16
  %233 = load ptr, ptr %232, align 8, !tbaa !18
  %234 = load i8, ptr %233, align 1, !tbaa !23
  store i64 %rc.i.i164, ptr %hdr.i.i163, align 8
  %235 = icmp eq i64 %rc.i.i164, 0
  br i1 %235, label %do_free.i.i167, label %__bucle.src.7.firstof.exit

do_free.i.i167:                                   ; preds = %do_release.i.i166
  %tidp.i.i168 = getelementptr i8, ptr %226, i64 -8
  %tid.i.i169 = load i32, ptr %tidp.i.i168, align 4
  %236 = add i32 %tid.i.i169, -1
  %237 = icmp ult i32 %236, 63
  br i1 %237, label %lookup_desc.i.i171, label %skip_dtor.i.i170

lookup_desc.i.i171:                               ; preds = %do_free.i.i167
  %idx.i.i172 = zext nneg i32 %tid.i.i169 to i64
  %slot.i.i173 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i172
  %desc.i.i174 = load ptr, ptr %slot.i.i173, align 8
  %238 = icmp eq ptr %desc.i.i174, null
  br i1 %238, label %skip_dtor.i.i170, label %read_dtor.i.i175

read_dtor.i.i175:                                 ; preds = %lookup_desc.i.i171
  %dtorp.i.i176 = getelementptr inbounds nuw i8, ptr %desc.i.i174, i64 16
  %dtor.i.i177 = load ptr, ptr %dtorp.i.i176, align 8
  %239 = icmp eq ptr %dtor.i.i177, null
  br i1 %239, label %skip_dtor.i.i170, label %call_dtor.i.i178

call_dtor.i.i178:                                 ; preds = %read_dtor.i.i175
  tail call void %dtor.i.i177(ptr nonnull %226)
  br label %skip_dtor.i.i170

skip_dtor.i.i170:                                 ; preds = %call_dtor.i.i178, %read_dtor.i.i175, %lookup_desc.i.i171, %do_free.i.i167
  tail call void @bucle_pool_free(ptr %hdr.i.i163)
  br label %__bucle.src.7.firstof.exit

__bucle.src.7.firstof.exit:                       ; preds = %do_release.i.i166, %skip_dtor.i.i170
  %240 = zext i8 %234 to i32
  %putchar.i179 = tail call i32 @putchar(i32 %240)
  %241 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %242 = getelementptr inbounds nuw i8, ptr %241, i64 16
  %243 = load ptr, ptr %242, align 8, !tbaa !18
  store i8 32, ptr %243, align 1
  %244 = load ptr, ptr %242, align 8, !tbaa !18
  %245 = getelementptr inbounds nuw i8, ptr %244, i64 1
  store i8 0, ptr %245, align 1, !tbaa !23
  store i64 1, ptr %241, align 8, !tbaa !24
  %246 = load ptr, ptr %242, align 8, !tbaa !18
  %247 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.49, ptr noundef %246) #28
  %248 = load ptr, ptr @__bucle.src.1.s, align 8
  %249 = icmp eq ptr %248, null
  br i1 %249, label %bucle_string_arc_length.exit.thread.i188, label %bucle_arc_refcount.exit.i.i180

bucle_arc_refcount.exit.i.i180:                   ; preds = %__bucle.src.7.firstof.exit
  %hdr.i.i181 = getelementptr i8, ptr %248, i64 -16
  %rc.i.i182 = load i64, ptr %hdr.i.i181, align 4
  %250 = add i64 %rc.i.i182, 1
  store i64 %250, ptr %hdr.i.i181, align 4
  %251 = icmp eq i64 %rc.i.i182, 0
  br i1 %251, label %bucle_string_arc_length.exit.i186, label %do_release.i.i.i183

do_release.i.i.i183:                              ; preds = %bucle_arc_refcount.exit.i.i180
  %252 = getelementptr inbounds nuw i8, ptr %248, i64 16
  %253 = load ptr, ptr %252, align 8, !tbaa !18
  %254 = load i64, ptr %248, align 8, !tbaa !24
  %255 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %254)
  %256 = getelementptr inbounds nuw i8, ptr %255, i64 16
  %257 = load ptr, ptr %256, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %257, ptr readonly align 1 %253, i64 %254, i1 false)
  %258 = load ptr, ptr %256, align 8, !tbaa !18
  %259 = getelementptr inbounds i8, ptr %258, i64 %254
  store i8 0, ptr %259, align 1, !tbaa !23
  store i64 %254, ptr %255, align 8, !tbaa !24
  %rc.i.i.i184 = load i64, ptr %hdr.i.i181, align 8
  %rc1.i.i.i185 = add i64 %rc.i.i.i184, -1
  store i64 %rc1.i.i.i185, ptr %hdr.i.i181, align 8
  %260 = icmp eq i64 %rc1.i.i.i185, 0
  br i1 %260, label %do_free.i.i.i202, label %bucle_string_arc_length.exit.i186

do_free.i.i.i202:                                 ; preds = %do_release.i.i.i183
  %tidp.i.i.i203 = getelementptr i8, ptr %248, i64 -8
  %tid.i.i.i204 = load i32, ptr %tidp.i.i.i203, align 4
  %261 = add i32 %tid.i.i.i204, -1
  %262 = icmp ult i32 %261, 63
  br i1 %262, label %lookup_desc.i.i.i206, label %skip_dtor.i.i.i205

lookup_desc.i.i.i206:                             ; preds = %do_free.i.i.i202
  %idx.i.i.i207 = zext nneg i32 %tid.i.i.i204 to i64
  %slot.i.i.i208 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i207
  %desc.i.i.i209 = load ptr, ptr %slot.i.i.i208, align 8
  %263 = icmp eq ptr %desc.i.i.i209, null
  br i1 %263, label %skip_dtor.i.i.i205, label %read_dtor.i.i.i210

read_dtor.i.i.i210:                               ; preds = %lookup_desc.i.i.i206
  %dtorp.i.i.i211 = getelementptr inbounds nuw i8, ptr %desc.i.i.i209, i64 16
  %dtor.i.i.i212 = load ptr, ptr %dtorp.i.i.i211, align 8
  %264 = icmp eq ptr %dtor.i.i.i212, null
  br i1 %264, label %skip_dtor.i.i.i205, label %call_dtor.i.i.i213

call_dtor.i.i.i213:                               ; preds = %read_dtor.i.i.i210
  tail call void %dtor.i.i.i212(ptr nonnull %248) #28
  br label %skip_dtor.i.i.i205

skip_dtor.i.i.i205:                               ; preds = %call_dtor.i.i.i213, %read_dtor.i.i.i210, %lookup_desc.i.i.i206, %do_free.i.i.i202
  tail call void @bucle_pool_free(ptr %hdr.i.i181)
  br label %bucle_string_arc_length.exit.i186

bucle_string_arc_length.exit.i186:                ; preds = %skip_dtor.i.i.i205, %do_release.i.i.i183, %bucle_arc_refcount.exit.i.i180
  %.ph.i187 = phi ptr [ %255, %skip_dtor.i.i.i205 ], [ %255, %do_release.i.i.i183 ], [ %248, %bucle_arc_refcount.exit.i.i180 ]
  %265 = load i64, ptr %.ph.i187, align 8, !tbaa !24
  %266 = icmp sgt i64 %265, 0
  br i1 %266, label %do_release.i.i189, label %bucle_string_arc_length.exit.thread.i188

bucle_string_arc_length.exit.thread.i188:         ; preds = %bucle_string_arc_length.exit.i186, %__bucle.src.7.firstof.exit
  %267 = phi i64 [ %265, %bucle_string_arc_length.exit.i186 ], [ 0, %__bucle.src.7.firstof.exit ]
  tail call fastcc void @string_index_error(i64 noundef 1, i64 noundef %267)
  unreachable

do_release.i.i189:                                ; preds = %bucle_string_arc_length.exit.i186
  %268 = getelementptr inbounds nuw i8, ptr %.ph.i187, i64 16
  %269 = load ptr, ptr %268, align 8, !tbaa !18
  store i8 33, ptr %269, align 1, !tbaa !23
  %hdr.i6.i = getelementptr i8, ptr %.ph.i187, i64 -16
  %rc.i7.i = load i64, ptr %hdr.i6.i, align 8
  %270 = icmp eq i64 %rc.i7.i, 0
  br i1 %270, label %do_free.i.i190, label %__bucle.src.5.shout.exit

do_free.i.i190:                                   ; preds = %do_release.i.i189
  %tidp.i.i191 = getelementptr i8, ptr %.ph.i187, i64 -8
  %tid.i.i192 = load i32, ptr %tidp.i.i191, align 4
  %271 = add i32 %tid.i.i192, -1
  %272 = icmp ult i32 %271, 63
  br i1 %272, label %lookup_desc.i.i194, label %skip_dtor.i.i193

lookup_desc.i.i194:                               ; preds = %do_free.i.i190
  %idx.i.i195 = zext nneg i32 %tid.i.i192 to i64
  %slot.i.i196 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i195
  %desc.i.i197 = load ptr, ptr %slot.i.i196, align 8
  %273 = icmp eq ptr %desc.i.i197, null
  br i1 %273, label %skip_dtor.i.i193, label %read_dtor.i.i198

read_dtor.i.i198:                                 ; preds = %lookup_desc.i.i194
  %dtorp.i.i199 = getelementptr inbounds nuw i8, ptr %desc.i.i197, i64 16
  %dtor.i.i200 = load ptr, ptr %dtorp.i.i199, align 8
  %274 = icmp eq ptr %dtor.i.i200, null
  br i1 %274, label %skip_dtor.i.i193, label %call_dtor.i.i201

call_dtor.i.i201:                                 ; preds = %read_dtor.i.i198
  tail call void %dtor.i.i200(ptr nonnull %.ph.i187)
  br label %skip_dtor.i.i193

skip_dtor.i.i193:                                 ; preds = %call_dtor.i.i201, %read_dtor.i.i198, %lookup_desc.i.i194, %do_free.i.i190
  tail call void @bucle_pool_free(ptr %hdr.i6.i)
  br label %__bucle.src.5.shout.exit

__bucle.src.5.shout.exit:                         ; preds = %do_release.i.i189, %skip_dtor.i.i193
  %275 = load ptr, ptr %268, align 8, !tbaa !18
  %276 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.49, ptr noundef %275) #28
  %277 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %278 = getelementptr inbounds nuw i8, ptr %277, i64 16
  %279 = load ptr, ptr %278, align 8, !tbaa !18
  store i8 32, ptr %279, align 1
  %280 = load ptr, ptr %278, align 8, !tbaa !18
  %281 = getelementptr inbounds nuw i8, ptr %280, i64 1
  store i8 0, ptr %281, align 1, !tbaa !23
  store i64 1, ptr %277, align 8, !tbaa !24
  %282 = load ptr, ptr %278, align 8, !tbaa !18
  %283 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.49, ptr noundef %282) #28
  %284 = load ptr, ptr @__bucle.src.1.s, align 8
  %285 = icmp eq ptr %284, null
  br i1 %285, label %write_cstr.exit214, label %286

286:                                              ; preds = %__bucle.src.5.shout.exit
  %287 = getelementptr inbounds nuw i8, ptr %284, i64 16
  %288 = load ptr, ptr %287, align 8, !tbaa !18
  br label %write_cstr.exit214

write_cstr.exit214:                               ; preds = %__bucle.src.5.shout.exit, %286
  %289 = phi ptr [ %288, %286 ], [ @kPascalEmptyStringData, %__bucle.src.5.shout.exit ]
  %290 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.49, ptr noundef %289) #28
  %putchar.i215 = tail call i32 @putchar(i32 10)
  %hdr.i217 = getelementptr i8, ptr %277, i64 -16
  %rc.i218 = load i64, ptr %hdr.i217, align 4
  %rc1.i219 = add i64 %rc.i218, -1
  store i64 %rc1.i219, ptr %hdr.i217, align 4
  %291 = icmp eq i64 %rc1.i219, 0
  br i1 %291, label %do_free.i220, label %bucle_arc_release.exit232

do_free.i220:                                     ; preds = %write_cstr.exit214
  %tidp.i221 = getelementptr i8, ptr %277, i64 -8
  %tid.i222 = load i32, ptr %tidp.i221, align 4
  %292 = add i32 %tid.i222, -1
  %293 = icmp ult i32 %292, 63
  br i1 %293, label %lookup_desc.i224, label %skip_dtor.i223

lookup_desc.i224:                                 ; preds = %do_free.i220
  %idx.i225 = zext nneg i32 %tid.i222 to i64
  %slot.i226 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i225
  %desc.i227 = load ptr, ptr %slot.i226, align 8
  %294 = icmp eq ptr %desc.i227, null
  br i1 %294, label %skip_dtor.i223, label %read_dtor.i228

read_dtor.i228:                                   ; preds = %lookup_desc.i224
  %dtorp.i229 = getelementptr inbounds nuw i8, ptr %desc.i227, i64 16
  %dtor.i230 = load ptr, ptr %dtorp.i229, align 8
  %295 = icmp eq ptr %dtor.i230, null
  br i1 %295, label %skip_dtor.i223, label %call_dtor.i231

call_dtor.i231:                                   ; preds = %read_dtor.i228
  tail call void %dtor.i230(ptr nonnull %277)
  br label %skip_dtor.i223

skip_dtor.i223:                                   ; preds = %call_dtor.i231, %read_dtor.i228, %lookup_desc.i224, %do_free.i220
  tail call void @bucle_pool_free(ptr %hdr.i217)
  br label %bucle_arc_release.exit232

bucle_arc_release.exit232:                        ; preds = %write_cstr.exit214, %skip_dtor.i223
  %rc.i235 = load i64, ptr %hdr.i6.i, align 4
  %rc1.i236 = add i64 %rc.i235, -1
  store i64 %rc1.i236, ptr %hdr.i6.i, align 4
  %296 = icmp eq i64 %rc1.i236, 0
  br i1 %296, label %do_free.i237, label %bucle_arc_release.exit249

do_free.i237:                                     ; preds = %bucle_arc_release.exit232
  %tidp.i238 = getelementptr i8, ptr %.ph.i187, i64 -8
  %tid.i239 = load i32, ptr %tidp.i238, align 4
  %297 = add i32 %tid.i239, -1
  %298 = icmp ult i32 %297, 63
  br i1 %298, label %lookup_desc.i241, label %skip_dtor.i240

lookup_desc.i241:                                 ; preds = %do_free.i237
  %idx.i242 = zext nneg i32 %tid.i239 to i64
  %slot.i243 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i242
  %desc.i244 = load ptr, ptr %slot.i243, align 8
  %299 = icmp eq ptr %desc.i244, null
  br i1 %299, label %skip_dtor.i240, label %read_dtor.i245

read_dtor.i245:                                   ; preds = %lookup_desc.i241
  %dtorp.i246 = getelementptr inbounds nuw i8, ptr %desc.i244, i64 16
  %dtor.i247 = load ptr, ptr %dtorp.i246, align 8
  %300 = icmp eq ptr %dtor.i247, null
  br i1 %300, label %skip_dtor.i240, label %call_dtor.i248

call_dtor.i248:                                   ; preds = %read_dtor.i245
  tail call void %dtor.i247(ptr nonnull %.ph.i187)
  br label %skip_dtor.i240

skip_dtor.i240:                                   ; preds = %call_dtor.i248, %read_dtor.i245, %lookup_desc.i241, %do_free.i237
  tail call void @bucle_pool_free(ptr %hdr.i6.i)
  br label %bucle_arc_release.exit249

bucle_arc_release.exit249:                        ; preds = %bucle_arc_release.exit232, %skip_dtor.i240
  %hdr.i251 = getelementptr i8, ptr %241, i64 -16
  %rc.i252 = load i64, ptr %hdr.i251, align 4
  %rc1.i253 = add i64 %rc.i252, -1
  store i64 %rc1.i253, ptr %hdr.i251, align 4
  %301 = icmp eq i64 %rc1.i253, 0
  br i1 %301, label %do_free.i254, label %bucle_arc_release.exit266

do_free.i254:                                     ; preds = %bucle_arc_release.exit249
  %tidp.i255 = getelementptr i8, ptr %241, i64 -8
  %tid.i256 = load i32, ptr %tidp.i255, align 4
  %302 = add i32 %tid.i256, -1
  %303 = icmp ult i32 %302, 63
  br i1 %303, label %lookup_desc.i258, label %skip_dtor.i257

lookup_desc.i258:                                 ; preds = %do_free.i254
  %idx.i259 = zext nneg i32 %tid.i256 to i64
  %slot.i260 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i259
  %desc.i261 = load ptr, ptr %slot.i260, align 8
  %304 = icmp eq ptr %desc.i261, null
  br i1 %304, label %skip_dtor.i257, label %read_dtor.i262

read_dtor.i262:                                   ; preds = %lookup_desc.i258
  %dtorp.i263 = getelementptr inbounds nuw i8, ptr %desc.i261, i64 16
  %dtor.i264 = load ptr, ptr %dtorp.i263, align 8
  %305 = icmp eq ptr %dtor.i264, null
  br i1 %305, label %skip_dtor.i257, label %call_dtor.i265

call_dtor.i265:                                   ; preds = %read_dtor.i262
  tail call void %dtor.i264(ptr nonnull %241)
  br label %skip_dtor.i257

skip_dtor.i257:                                   ; preds = %call_dtor.i265, %read_dtor.i262, %lookup_desc.i258, %do_free.i254
  tail call void @bucle_pool_free(ptr %hdr.i251)
  br label %bucle_arc_release.exit266

bucle_arc_release.exit266:                        ; preds = %bucle_arc_release.exit249, %skip_dtor.i257
  %306 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 3)
  %307 = getelementptr inbounds nuw i8, ptr %306, i64 16
  %308 = load ptr, ptr %307, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(3) %308, ptr noundef nonnull align 1 dereferenceable(3) @.str.lit.161, i64 3, i1 false)
  %309 = load ptr, ptr %307, align 8, !tbaa !18
  %310 = getelementptr inbounds nuw i8, ptr %309, i64 3
  store i8 0, ptr %310, align 1, !tbaa !23
  store i64 3, ptr %306, align 8, !tbaa !24
  %hdr.i268 = getelementptr i8, ptr %306, i64 -16
  %rc.i269 = load i64, ptr %hdr.i268, align 8
  %311 = add i64 %rc.i269, 1
  store i64 %311, ptr %hdr.i268, align 8
  %312 = load ptr, ptr @__bucle.src.5.names, align 8
  %313 = icmp eq ptr %312, null
  br i1 %313, label %bucle_arc_release.exit286, label %do_release.i270

do_release.i270:                                  ; preds = %bucle_arc_release.exit266
  %hdr.i271 = getelementptr i8, ptr %312, i64 -16
  %rc.i272 = load i64, ptr %hdr.i271, align 4
  %rc1.i273 = add i64 %rc.i272, -1
  store i64 %rc1.i273, ptr %hdr.i271, align 4
  %314 = icmp eq i64 %rc1.i273, 0
  br i1 %314, label %do_free.i274, label %bucle_arc_release.exit286

do_free.i274:                                     ; preds = %do_release.i270
  %tidp.i275 = getelementptr i8, ptr %312, i64 -8
  %tid.i276 = load i32, ptr %tidp.i275, align 4
  %315 = add i32 %tid.i276, -1
  %316 = icmp ult i32 %315, 63
  br i1 %316, label %lookup_desc.i278, label %skip_dtor.i277

lookup_desc.i278:                                 ; preds = %do_free.i274
  %idx.i279 = zext nneg i32 %tid.i276 to i64
  %slot.i280 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i279
  %desc.i281 = load ptr, ptr %slot.i280, align 8
  %317 = icmp eq ptr %desc.i281, null
  br i1 %317, label %skip_dtor.i277, label %read_dtor.i282

read_dtor.i282:                                   ; preds = %lookup_desc.i278
  %dtorp.i283 = getelementptr inbounds nuw i8, ptr %desc.i281, i64 16
  %dtor.i284 = load ptr, ptr %dtorp.i283, align 8
  %318 = icmp eq ptr %dtor.i284, null
  br i1 %318, label %skip_dtor.i277, label %call_dtor.i285

call_dtor.i285:                                   ; preds = %read_dtor.i282
  tail call void %dtor.i284(ptr nonnull %312)
  br label %skip_dtor.i277

skip_dtor.i277:                                   ; preds = %call_dtor.i285, %read_dtor.i282, %lookup_desc.i278, %do_free.i274
  tail call void @bucle_pool_free(ptr %hdr.i271)
  br label %bucle_arc_release.exit286

bucle_arc_release.exit286:                        ; preds = %bucle_arc_release.exit266, %do_release.i270, %skip_dtor.i277
  store ptr %306, ptr @__bucle.src.5.names, align 8
  %rc.i289 = load i64, ptr %hdr.i268, align 4
  %rc1.i290 = add i64 %rc.i289, -1
  store i64 %rc1.i290, ptr %hdr.i268, align 4
  %319 = icmp eq i64 %rc1.i290, 0
  br i1 %319, label %do_free.i291, label %bucle_arc_release.exit303

do_free.i291:                                     ; preds = %bucle_arc_release.exit286
  %tidp.i292 = getelementptr i8, ptr %306, i64 -8
  %tid.i293 = load i32, ptr %tidp.i292, align 4
  %320 = add i32 %tid.i293, -1
  %321 = icmp ult i32 %320, 63
  br i1 %321, label %lookup_desc.i295, label %skip_dtor.i294

lookup_desc.i295:                                 ; preds = %do_free.i291
  %idx.i296 = zext nneg i32 %tid.i293 to i64
  %slot.i297 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i296
  %desc.i298 = load ptr, ptr %slot.i297, align 8
  %322 = icmp eq ptr %desc.i298, null
  br i1 %322, label %skip_dtor.i294, label %read_dtor.i299

read_dtor.i299:                                   ; preds = %lookup_desc.i295
  %dtorp.i300 = getelementptr inbounds nuw i8, ptr %desc.i298, i64 16
  %dtor.i301 = load ptr, ptr %dtorp.i300, align 8
  %323 = icmp eq ptr %dtor.i301, null
  br i1 %323, label %skip_dtor.i294, label %call_dtor.i302

call_dtor.i302:                                   ; preds = %read_dtor.i299
  tail call void %dtor.i301(ptr nonnull %306)
  br label %skip_dtor.i294

skip_dtor.i294:                                   ; preds = %call_dtor.i302, %read_dtor.i299, %lookup_desc.i295, %do_free.i291
  tail call void @bucle_pool_free(ptr %hdr.i268)
  br label %bucle_arc_release.exit303

bucle_arc_release.exit303:                        ; preds = %bucle_arc_release.exit286, %skip_dtor.i294
  %324 = load ptr, ptr @__bucle.src.5.names, align 8
  %325 = icmp eq ptr %324, null
  br i1 %325, label %bucle_arc_retain.exit307, label %do_retain.i304

do_retain.i304:                                   ; preds = %bucle_arc_release.exit303
  %hdr.i305 = getelementptr i8, ptr %324, i64 -16
  %rc.i306 = load i64, ptr %hdr.i305, align 4
  %326 = add i64 %rc.i306, 1
  store i64 %326, ptr %hdr.i305, align 4
  br label %bucle_arc_retain.exit307

bucle_arc_retain.exit307:                         ; preds = %bucle_arc_release.exit303, %do_retain.i304
  %327 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.names, i64 8), align 8
  %328 = icmp eq ptr %327, null
  br i1 %328, label %bucle_arc_release.exit324, label %do_release.i308

do_release.i308:                                  ; preds = %bucle_arc_retain.exit307
  %hdr.i309 = getelementptr i8, ptr %327, i64 -16
  %rc.i310 = load i64, ptr %hdr.i309, align 4
  %rc1.i311 = add i64 %rc.i310, -1
  store i64 %rc1.i311, ptr %hdr.i309, align 4
  %329 = icmp eq i64 %rc1.i311, 0
  br i1 %329, label %do_free.i312, label %bucle_arc_release.exit324

do_free.i312:                                     ; preds = %do_release.i308
  %tidp.i313 = getelementptr i8, ptr %327, i64 -8
  %tid.i314 = load i32, ptr %tidp.i313, align 4
  %330 = add i32 %tid.i314, -1
  %331 = icmp ult i32 %330, 63
  br i1 %331, label %lookup_desc.i316, label %skip_dtor.i315

lookup_desc.i316:                                 ; preds = %do_free.i312
  %idx.i317 = zext nneg i32 %tid.i314 to i64
  %slot.i318 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i317
  %desc.i319 = load ptr, ptr %slot.i318, align 8
  %332 = icmp eq ptr %desc.i319, null
  br i1 %332, label %skip_dtor.i315, label %read_dtor.i320

read_dtor.i320:                                   ; preds = %lookup_desc.i316
  %dtorp.i321 = getelementptr inbounds nuw i8, ptr %desc.i319, i64 16
  %dtor.i322 = load ptr, ptr %dtorp.i321, align 8
  %333 = icmp eq ptr %dtor.i322, null
  br i1 %333, label %skip_dtor.i315, label %call_dtor.i323

call_dtor.i323:                                   ; preds = %read_dtor.i320
  tail call void %dtor.i322(ptr nonnull %327)
  br label %skip_dtor.i315

skip_dtor.i315:                                   ; preds = %call_dtor.i323, %read_dtor.i320, %lookup_desc.i316, %do_free.i312
  tail call void @bucle_pool_free(ptr %hdr.i309)
  br label %bucle_arc_release.exit324

bucle_arc_release.exit324:                        ; preds = %bucle_arc_retain.exit307, %do_release.i308, %skip_dtor.i315
  store ptr %324, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.names, i64 8), align 8
  br i1 %325, label %bucle_string_arc_length.exit344.thread, label %bucle_arc_refcount.exit.i325

bucle_arc_refcount.exit.i325:                     ; preds = %bucle_arc_release.exit324
  %hdr.i.i326 = getelementptr i8, ptr %324, i64 -16
  %334 = load i64, ptr %hdr.i.i326, align 4
  %335 = icmp eq i64 %334, 1
  br i1 %335, label %bucle_string_arc_length.exit344, label %do_release.i.i327

do_release.i.i327:                                ; preds = %bucle_arc_refcount.exit.i325
  %336 = getelementptr inbounds nuw i8, ptr %324, i64 16
  %337 = load ptr, ptr %336, align 8, !tbaa !18
  %338 = load i64, ptr %324, align 8, !tbaa !24
  %339 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %338)
  %340 = getelementptr inbounds nuw i8, ptr %339, i64 16
  %341 = load ptr, ptr %340, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %341, ptr readonly align 1 %337, i64 %338, i1 false)
  %342 = load ptr, ptr %340, align 8, !tbaa !18
  %343 = getelementptr inbounds i8, ptr %342, i64 %338
  store i8 0, ptr %343, align 1, !tbaa !23
  store i64 %338, ptr %339, align 8, !tbaa !24
  %rc.i.i328 = load i64, ptr %hdr.i.i326, align 8
  %rc1.i.i329 = add i64 %rc.i.i328, -1
  store i64 %rc1.i.i329, ptr %hdr.i.i326, align 8
  %344 = icmp eq i64 %rc1.i.i329, 0
  br i1 %344, label %do_free.i.i330, label %bucle_string_arc_length.exit344

do_free.i.i330:                                   ; preds = %do_release.i.i327
  %tidp.i.i331 = getelementptr i8, ptr %324, i64 -8
  %tid.i.i332 = load i32, ptr %tidp.i.i331, align 4
  %345 = add i32 %tid.i.i332, -1
  %346 = icmp ult i32 %345, 63
  br i1 %346, label %lookup_desc.i.i334, label %skip_dtor.i.i333

lookup_desc.i.i334:                               ; preds = %do_free.i.i330
  %idx.i.i335 = zext nneg i32 %tid.i.i332 to i64
  %slot.i.i336 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i335
  %desc.i.i337 = load ptr, ptr %slot.i.i336, align 8
  %347 = icmp eq ptr %desc.i.i337, null
  br i1 %347, label %skip_dtor.i.i333, label %read_dtor.i.i338

read_dtor.i.i338:                                 ; preds = %lookup_desc.i.i334
  %dtorp.i.i339 = getelementptr inbounds nuw i8, ptr %desc.i.i337, i64 16
  %dtor.i.i340 = load ptr, ptr %dtorp.i.i339, align 8
  %348 = icmp eq ptr %dtor.i.i340, null
  br i1 %348, label %skip_dtor.i.i333, label %call_dtor.i.i341

call_dtor.i.i341:                                 ; preds = %read_dtor.i.i338
  tail call void %dtor.i.i340(ptr nonnull %324) #28
  br label %skip_dtor.i.i333

skip_dtor.i.i333:                                 ; preds = %call_dtor.i.i341, %read_dtor.i.i338, %lookup_desc.i.i334, %do_free.i.i330
  tail call void @bucle_pool_free(ptr %hdr.i.i326)
  br label %bucle_string_arc_length.exit344

bucle_string_arc_length.exit344.thread:           ; preds = %bucle_arc_release.exit324
  store ptr null, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.names, i64 8), align 8
  br label %351

bucle_string_arc_length.exit344:                  ; preds = %skip_dtor.i.i333, %do_release.i.i327, %bucle_arc_refcount.exit.i325
  %.ph570 = phi ptr [ %339, %skip_dtor.i.i333 ], [ %339, %do_release.i.i327 ], [ %324, %bucle_arc_refcount.exit.i325 ]
  store ptr %.ph570, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.names, i64 8), align 8
  %349 = load i64, ptr %.ph570, align 8, !tbaa !24
  %350 = icmp sgt i64 %349, 0
  br i1 %350, label %bucle_string_view_set_index.exit345, label %351

351:                                              ; preds = %bucle_string_arc_length.exit344.thread, %bucle_string_arc_length.exit344
  %352 = phi i64 [ 0, %bucle_string_arc_length.exit344.thread ], [ %349, %bucle_string_arc_length.exit344 ]
  tail call fastcc void @string_index_error(i64 noundef 1, i64 noundef %352)
  unreachable

bucle_string_view_set_index.exit345:              ; preds = %bucle_string_arc_length.exit344
  %353 = getelementptr inbounds nuw i8, ptr %.ph570, i64 16
  %354 = load ptr, ptr %353, align 8, !tbaa !18
  store i8 79, ptr %354, align 1, !tbaa !23
  %355 = load ptr, ptr @__bucle.src.5.names, align 8
  %356 = icmp eq ptr %355, null
  br i1 %356, label %write_cstr.exit346, label %357

357:                                              ; preds = %bucle_string_view_set_index.exit345
  %358 = getelementptr inbounds nuw i8, ptr %355, i64 16
  %359 = load ptr, ptr %358, align 8, !tbaa !18
  br label %write_cstr.exit346

write_cstr.exit346:                               ; preds = %bucle_string_view_set_index.exit345, %357
  %360 = phi ptr [ %359, %357 ], [ @kPascalEmptyStringData, %bucle_string_view_set_index.exit345 ]
  %361 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.49, ptr noundef %360) #28
  %362 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %363 = getelementptr inbounds nuw i8, ptr %362, i64 16
  %364 = load ptr, ptr %363, align 8, !tbaa !18
  store i8 32, ptr %364, align 1
  %365 = load ptr, ptr %363, align 8, !tbaa !18
  %366 = getelementptr inbounds nuw i8, ptr %365, i64 1
  store i8 0, ptr %366, align 1, !tbaa !23
  store i64 1, ptr %362, align 8, !tbaa !24
  %367 = load ptr, ptr %363, align 8, !tbaa !18
  %368 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.49, ptr noundef %367) #28
  %369 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.names, i64 8), align 8
  %370 = icmp eq ptr %369, null
  br i1 %370, label %write_cstr.exit347, label %371

371:                                              ; preds = %write_cstr.exit346
  %372 = getelementptr inbounds nuw i8, ptr %369, i64 16
  %373 = load ptr, ptr %372, align 8, !tbaa !18
  br label %write_cstr.exit347

write_cstr.exit347:                               ; preds = %write_cstr.exit346, %371
  %374 = phi ptr [ %373, %371 ], [ @kPascalEmptyStringData, %write_cstr.exit346 ]
  %375 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.49, ptr noundef %374) #28
  %376 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %377 = getelementptr inbounds nuw i8, ptr %376, i64 16
  %378 = load ptr, ptr %377, align 8, !tbaa !18
  store i8 32, ptr %378, align 1
  %379 = load ptr, ptr %377, align 8, !tbaa !18
  %380 = getelementptr inbounds nuw i8, ptr %379, i64 1
  store i8 0, ptr %380, align 1, !tbaa !23
  store i64 1, ptr %376, align 8, !tbaa !24
  %381 = load ptr, ptr %377, align 8, !tbaa !18
  %382 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.49, ptr noundef %381) #28
  %383 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.names, i64 8), align 8
  %384 = icmp eq ptr %383, null
  br i1 %384, label %bucle_string_arc_length.exit349.thread, label %bucle_string_arc_length.exit349

bucle_string_arc_length.exit349:                  ; preds = %write_cstr.exit347
  %385 = load i64, ptr %383, align 8, !tbaa !24
  %386 = icmp sgt i64 %385, 2
  br i1 %386, label %bucle_string_view_index.exit350, label %bucle_string_arc_length.exit349.thread

bucle_string_arc_length.exit349.thread:           ; preds = %write_cstr.exit347, %bucle_string_arc_length.exit349
  %387 = phi i64 [ %385, %bucle_string_arc_length.exit349 ], [ 0, %write_cstr.exit347 ]
  tail call fastcc void @string_index_error(i64 noundef 3, i64 noundef %387)
  unreachable

bucle_string_view_index.exit350:                  ; preds = %bucle_string_arc_length.exit349
  %388 = getelementptr inbounds nuw i8, ptr %383, i64 16
  %389 = load ptr, ptr %388, align 8, !tbaa !18
  %390 = getelementptr inbounds nuw i8, ptr %389, i64 2
  %391 = load i8, ptr %390, align 1, !tbaa !23
  %392 = zext i8 %391 to i32
  %putchar.i351 = tail call i32 @putchar(i32 %392)
  %putchar.i352 = tail call i32 @putchar(i32 10)
  %hdr.i354 = getelementptr i8, ptr %376, i64 -16
  %rc.i355 = load i64, ptr %hdr.i354, align 4
  %rc1.i356 = add i64 %rc.i355, -1
  store i64 %rc1.i356, ptr %hdr.i354, align 4
  %393 = icmp eq i64 %rc1.i356, 0
  br i1 %393, label %do_free.i357, label %bucle_arc_release.exit369

do_free.i357:                                     ; preds = %bucle_string_view_index.exit350
  %tidp.i358 = getelementptr i8, ptr %376, i64 -8
  %tid.i359 = load i32, ptr %tidp.i358, align 4
  %394 = add i32 %tid.i359, -1
  %395 = icmp ult i32 %394, 63
  br i1 %395, label %lookup_desc.i361, label %skip_dtor.i360

lookup_desc.i361:                                 ; preds = %do_free.i357
  %idx.i362 = zext nneg i32 %tid.i359 to i64
  %slot.i363 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i362
  %desc.i364 = load ptr, ptr %slot.i363, align 8
  %396 = icmp eq ptr %desc.i364, null
  br i1 %396, label %skip_dtor.i360, label %read_dtor.i365

read_dtor.i365:                                   ; preds = %lookup_desc.i361
  %dtorp.i366 = getelementptr inbounds nuw i8, ptr %desc.i364, i64 16
  %dtor.i367 = load ptr, ptr %dtorp.i366, align 8
  %397 = icmp eq ptr %dtor.i367, null
  br i1 %397, label %skip_dtor.i360, label %call_dtor.i368

call_dtor.i368:                                   ; preds = %read_dtor.i365
  tail call void %dtor.i367(ptr nonnull %376)
  br label %skip_dtor.i360

skip_dtor.i360:                                   ; preds = %call_dtor.i368, %read_dtor.i365, %lookup_desc.i361, %do_free.i357
  tail call void @bucle_pool_free(ptr %hdr.i354)
  br label %bucle_arc_release.exit369

bucle_arc_release.exit369:                        ; preds = %bucle_string_view_index.exit350, %skip_dtor.i360
  %hdr.i371 = getelementptr i8, ptr %362, i64 -16
  %rc.i372 = load i64, ptr %hdr.i371, align 4
  %rc1.i373 = add i64 %rc.i372, -1
  store i64 %rc1.i373, ptr %hdr.i371, align 4
  %398 = icmp eq i64 %rc1.i373, 0
  br i1 %398, label %do_free.i374, label %bucle_arc_release.exit386

do_free.i374:                                     ; preds = %bucle_arc_release.exit369
  %tidp.i375 = getelementptr i8, ptr %362, i64 -8
  %tid.i376 = load i32, ptr %tidp.i375, align 4
  %399 = add i32 %tid.i376, -1
  %400 = icmp ult i32 %399, 63
  br i1 %400, label %lookup_desc.i378, label %skip_dtor.i377

lookup_desc.i378:                                 ; preds = %do_free.i374
  %idx.i379 = zext nneg i32 %tid.i376 to i64
  %slot.i380 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i379
  %desc.i381 = load ptr, ptr %slot.i380, align 8
  %401 = icmp eq ptr %desc.i381, null
  br i1 %401, label %skip_dtor.i377, label %read_dtor.i382

read_dtor.i382:                                   ; preds = %lookup_desc.i378
  %dtorp.i383 = getelementptr inbounds nuw i8, ptr %desc.i381, i64 16
  %dtor.i384 = load ptr, ptr %dtorp.i383, align 8
  %402 = icmp eq ptr %dtor.i384, null
  br i1 %402, label %skip_dtor.i377, label %call_dtor.i385

call_dtor.i385:                                   ; preds = %read_dtor.i382
  tail call void %dtor.i384(ptr nonnull %362)
  br label %skip_dtor.i377

skip_dtor.i377:                                   ; preds = %call_dtor.i385, %read_dtor.i382, %lookup_desc.i378, %do_free.i374
  tail call void @bucle_pool_free(ptr %hdr.i371)
  br label %bucle_arc_release.exit386

bucle_arc_release.exit386:                        ; preds = %bucle_arc_release.exit369, %skip_dtor.i377
  store i64 4, ptr @__bucle.src.1.k, align 8
  %403 = load ptr, ptr @__bucle.src.1.s, align 8
  %404 = icmp eq ptr %403, null
  br i1 %404, label %bucle_string_arc_length.exit388.thread, label %bucle_string_arc_length.exit388

bucle_string_arc_length.exit388:                  ; preds = %bucle_arc_release.exit386
  %405 = load i64, ptr %403, align 8, !tbaa !24
  %406 = icmp sgt i64 %405, 3
  br i1 %406, label %bucle_string_view_index.exit389, label %bucle_string_arc_length.exit388.thread

bucle_string_arc_length.exit388.thread:           ; preds = %bucle_arc_release.exit386, %bucle_string_arc_length.exit388
  %407 = phi i64 [ %405, %bucle_string_arc_length.exit388 ], [ 0, %bucle_arc_release.exit386 ]
  tail call fastcc void @string_index_error(i64 noundef 4, i64 noundef %407)
  unreachable

bucle_string_view_index.exit389:                  ; preds = %bucle_string_arc_length.exit388
  %408 = getelementptr inbounds nuw i8, ptr %403, i64 16
  %409 = load ptr, ptr %408, align 8, !tbaa !18
  %410 = getelementptr inbounds nuw i8, ptr %409, i64 3
  %411 = load i8, ptr %410, align 1, !tbaa !23
  %412 = zext i8 %411 to i32
  %putchar.i390 = tail call i32 @putchar(i32 %412)
  %putchar.i391 = tail call i32 @putchar(i32 10)
  %413 = load ptr, ptr @__bucle.src.1.s, align 8
  %414 = icmp eq ptr %413, null
  br i1 %414, label %pascal_string_length.exit392.thread, label %pascal_string_length.exit392

pascal_string_length.exit392.thread:              ; preds = %bucle_string_view_index.exit389
  store i64 1, ptr @__bucle.src.1.i, align 8
  br label %for.exit3

pascal_string_length.exit392:                     ; preds = %bucle_string_view_index.exit389
  %415 = load i64, ptr %413, align 8, !tbaa !24
  store i64 1, ptr @__bucle.src.1.i, align 8
  %.not585 = icmp slt i64 %415, 1
  br i1 %.not585, label %for.exit3, label %for.body1

for.body1:                                        ; preds = %pascal_string_length.exit392, %bucle_arc_release.exit449
  %storemerge586 = phi i64 [ %472, %bucle_arc_release.exit449 ], [ 1, %pascal_string_length.exit392 ]
  %416 = load ptr, ptr @__bucle.src.1.s, align 8
  %.not598.not.not = icmp eq ptr %416, null
  br i1 %.not598.not.not, label %bucle_string_arc_length.exit394, label %bucle_string_arc_length.exit394.thread

bucle_string_arc_length.exit394.thread:           ; preds = %for.body1
  %417 = load i64, ptr %416, align 8, !tbaa !24
  %418 = add i64 %storemerge586, -1
  %419 = icmp sgt i64 %418, -1
  %420 = icmp slt i64 %418, %417
  %421 = and i1 %419, %420
  br i1 %421, label %bucle_string_arc_length.exit397, label %bucle_string_arc_length.exit394

bucle_string_arc_length.exit394:                  ; preds = %bucle_string_arc_length.exit394.thread, %for.body1
  %422 = phi i64 [ 0, %for.body1 ], [ %417, %bucle_string_arc_length.exit394.thread ]
  tail call fastcc void @string_index_error(i64 noundef %storemerge586, i64 noundef %422)
  unreachable

bucle_string_arc_length.exit397:                  ; preds = %bucle_string_arc_length.exit394.thread
  %423 = getelementptr inbounds nuw i8, ptr %416, i64 16
  %424 = load ptr, ptr %423, align 8, !tbaa !18
  %425 = getelementptr inbounds nuw i8, ptr %424, i64 %418
  %426 = load i8, ptr %425, align 1, !tbaa !23
  %427 = tail call dereferenceable_or_null(3) ptr @bucle_pool_malloc(i64 noundef 3) #29
  %.not599.not.not = icmp eq ptr %427, null
  br i1 %.not599.not.not, label %428, label %bucle_string_view_concat.exit

428:                                              ; preds = %bucle_string_arc_length.exit397
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.15) #28
  unreachable

bucle_string_view_concat.exit:                    ; preds = %bucle_string_arc_length.exit397
  store i8 %426, ptr %427, align 1
  %429 = getelementptr inbounds nuw i8, ptr %427, i64 1
  store i8 %426, ptr %429, align 1
  %430 = getelementptr inbounds nuw i8, ptr %427, i64 2
  store i8 0, ptr %430, align 1, !tbaa !23
  %431 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 2)
  %432 = getelementptr inbounds nuw i8, ptr %431, i64 16
  %433 = load ptr, ptr %432, align 8, !tbaa !18
  %434 = load i16, ptr %427, align 1
  store i16 %434, ptr %433, align 1
  %435 = load ptr, ptr %432, align 8, !tbaa !18
  %436 = getelementptr inbounds nuw i8, ptr %435, i64 2
  store i8 0, ptr %436, align 1, !tbaa !23
  store i64 2, ptr %431, align 8, !tbaa !24
  tail call void @bucle_pool_free(ptr noundef nonnull %427)
  %437 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %438 = getelementptr inbounds nuw i8, ptr %437, i64 16
  %439 = load ptr, ptr %438, align 8, !tbaa !18
  store i8 46, ptr %439, align 1
  %440 = load ptr, ptr %438, align 8, !tbaa !18
  %441 = getelementptr inbounds nuw i8, ptr %440, i64 1
  store i8 0, ptr %441, align 1, !tbaa !23
  store i64 1, ptr %437, align 8, !tbaa !24
  %442 = load i64, ptr %431, align 8, !tbaa !24
  %443 = add i64 %442, 1
  %444 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %443)
  %445 = getelementptr inbounds nuw i8, ptr %444, i64 16
  %446 = load ptr, ptr %445, align 8, !tbaa !18
  %447 = load ptr, ptr %432, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %446, ptr align 1 %447, i64 %442, i1 false)
  %448 = load ptr, ptr %445, align 8, !tbaa !18
  %449 = load ptr, ptr %438, align 8, !tbaa !18
  %450 = getelementptr inbounds i8, ptr %448, i64 %442
  %451 = load i8, ptr %449, align 1
  store i8 %451, ptr %450, align 1
  %452 = load ptr, ptr %445, align 8, !tbaa !18
  %453 = getelementptr inbounds i8, ptr %452, i64 %443
  store i8 0, ptr %453, align 1, !tbaa !23
  store i64 %443, ptr %444, align 8, !tbaa !24
  %454 = load ptr, ptr %445, align 8, !tbaa !18
  %455 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.49, ptr noundef %454) #28
  %hdr.i400 = getelementptr i8, ptr %444, i64 -16
  %rc.i401 = load i64, ptr %hdr.i400, align 8
  %rc1.i402 = add i64 %rc.i401, -1
  store i64 %rc1.i402, ptr %hdr.i400, align 8
  %456 = icmp eq i64 %rc1.i402, 0
  br i1 %456, label %do_free.i403, label %bucle_arc_release.exit415

do_free.i403:                                     ; preds = %bucle_string_view_concat.exit
  %tidp.i404 = getelementptr i8, ptr %444, i64 -8
  %tid.i405 = load i32, ptr %tidp.i404, align 4
  %457 = add i32 %tid.i405, -1
  %458 = icmp ult i32 %457, 63
  br i1 %458, label %lookup_desc.i407, label %skip_dtor.i406

lookup_desc.i407:                                 ; preds = %do_free.i403
  %idx.i408 = zext nneg i32 %tid.i405 to i64
  %slot.i409 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i408
  %desc.i410 = load ptr, ptr %slot.i409, align 8
  %459 = icmp eq ptr %desc.i410, null
  br i1 %459, label %skip_dtor.i406, label %read_dtor.i411

read_dtor.i411:                                   ; preds = %lookup_desc.i407
  %dtorp.i412 = getelementptr inbounds nuw i8, ptr %desc.i410, i64 16
  %dtor.i413 = load ptr, ptr %dtorp.i412, align 8
  %460 = icmp eq ptr %dtor.i413, null
  br i1 %460, label %skip_dtor.i406, label %call_dtor.i414

call_dtor.i414:                                   ; preds = %read_dtor.i411
  tail call void %dtor.i413(ptr nonnull %444)
  br label %skip_dtor.i406

skip_dtor.i406:                                   ; preds = %call_dtor.i414, %read_dtor.i411, %lookup_desc.i407, %do_free.i403
  tail call void @bucle_pool_free(ptr %hdr.i400)
  br label %bucle_arc_release.exit415

bucle_arc_release.exit415:                        ; preds = %bucle_string_view_concat.exit, %skip_dtor.i406
  %hdr.i417 = getelementptr i8, ptr %437, i64 -16
  %rc.i418 = load i64, ptr %hdr.i417, align 4
  %rc1.i419 = add i64 %rc.i418, -1
  store i64 %rc1.i419, ptr %hdr.i417, align 4
  %461 = icmp eq i64 %rc1.i419, 0
  br i1 %461, label %do_free.i420, label %bucle_arc_release.exit432

do_free.i420:                                     ; preds = %bucle_arc_release.exit415
  %tidp.i421 = getelementptr i8, ptr %437, i64 -8
  %tid.i422 = load i32, ptr %tidp.i421, align 4
  %462 = add i32 %tid.i422, -1
  %463 = icmp ult i32 %462, 63
  br i1 %463, label %lookup_desc.i424, label %skip_dtor.i423

lookup_desc.i424:                                 ; preds = %do_free.i420
  %idx.i425 = zext nneg i32 %tid.i422 to i64
  %slot.i426 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i425
  %desc.i427 = load ptr, ptr %slot.i426, align 8
  %464 = icmp eq ptr %desc.i427, null
  br i1 %464, label %skip_dtor.i423, label %read_dtor.i428

read_dtor.i428:                                   ; preds = %lookup_desc.i424
  %dtorp.i429 = getelementptr inbounds nuw i8, ptr %desc.i427, i64 16
  %dtor.i430 = load ptr, ptr %dtorp.i429, align 8
  %465 = icmp eq ptr %dtor.i430, null
  br i1 %465, label %skip_dtor.i423, label %call_dtor.i431

call_dtor.i431:                                   ; preds = %read_dtor.i428
  tail call void %dtor.i430(ptr nonnull %437)
  br label %skip_dtor.i423

skip_dtor.i423:                                   ; preds = %call_dtor.i431, %read_dtor.i428, %lookup_desc.i424, %do_free.i420
  tail call void @bucle_pool_free(ptr %hdr.i417)
  br label %bucle_arc_release.exit432

bucle_arc_release.exit432:                        ; preds = %bucle_arc_release.exit415, %skip_dtor.i423
  %hdr.i434 = getelementptr i8, ptr %431, i64 -16
  %rc.i435 = load i64, ptr %hdr.i434, align 4
  %rc1.i436 = add i64 %rc.i435, -1
  store i64 %rc1.i436, ptr %hdr.i434, align 4
  %466 = icmp eq i64 %rc1.i436, 0
  br i1 %466, label %do_free.i437, label %bucle_arc_release.exit449

do_free.i437:                                     ; preds = %bucle_arc_release.exit432
  %tidp.i438 = getelementptr i8, ptr %431, i64 -8
  %tid.i439 = load i32, ptr %tidp.i438, align 4
  %467 = add i32 %tid.i439, -1
  %468 = icmp ult i32 %467, 63
  br i1 %468, label %lookup_desc.i441, label %skip_dtor.i440

lookup_desc.i441:                                 ; preds = %do_free.i437
  %idx.i442 = zext nneg i32 %tid.i439 to i64
  %slot.i443 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i442
  %desc.i444 = load ptr, ptr %slot.i443, align 8
  %469 = icmp eq ptr %desc.i444, null
  br i1 %469, label %skip_dtor.i440, label %read_dtor.i445

read_dtor.i445:                                   ; preds = %lookup_desc.i441
  %dtorp.i446 = getelementptr inbounds nuw i8, ptr %desc.i444, i64 16
  %dtor.i447 = load ptr, ptr %dtorp.i446, align 8
  %470 = icmp eq ptr %dtor.i447, null
  br i1 %470, label %skip_dtor.i440, label %call_dtor.i448

call_dtor.i448:                                   ; preds = %read_dtor.i445
  tail call void %dtor.i447(ptr nonnull %431)
  br label %skip_dtor.i440

skip_dtor.i440:                                   ; preds = %call_dtor.i448, %read_dtor.i445, %lookup_desc.i441, %do_free.i437
  tail call void @bucle_pool_free(ptr %hdr.i434)
  br label %bucle_arc_release.exit449

bucle_arc_release.exit449:                        ; preds = %bucle_arc_release.exit432, %skip_dtor.i440
  %471 = load i64, ptr @__bucle.src.1.i, align 8
  %472 = add i64 %471, 1
  store i64 %472, ptr @__bucle.src.1.i, align 8
  %.not = icmp sgt i64 %472, %415
  br i1 %.not, label %for.exit3, label %for.body1

for.exit3:                                        ; preds = %bucle_arc_release.exit449, %pascal_string_length.exit392.thread, %pascal_string_length.exit392
  %putchar.i450 = tail call i32 @putchar(i32 10)
  %473 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 3)
  %474 = getelementptr inbounds nuw i8, ptr %473, i64 16
  %475 = load ptr, ptr %474, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(3) %475, ptr noundef nonnull align 1 dereferenceable(3) @.str.lit.65, i64 3, i1 false)
  %476 = load ptr, ptr %474, align 8, !tbaa !18
  %477 = getelementptr inbounds nuw i8, ptr %476, i64 3
  store i8 0, ptr %477, align 1, !tbaa !23
  store i64 3, ptr %473, align 8, !tbaa !24
  %hdr.i.i451 = getelementptr i8, ptr %473, i64 -16
  %rc.i.i452 = load i64, ptr %hdr.i.i451, align 8
  %478 = icmp eq i64 %rc.i.i452, 0
  br i1 %478, label %do_free.i.i469, label %bucle_arc_release.exit.i

do_free.i.i469:                                   ; preds = %for.exit3
  %tidp.i.i470 = getelementptr i8, ptr %473, i64 -8
  %tid.i.i471 = load i32, ptr %tidp.i.i470, align 4
  %479 = add i32 %tid.i.i471, -1
  %480 = icmp ult i32 %479, 63
  br i1 %480, label %lookup_desc.i.i473, label %skip_dtor.i.i472

lookup_desc.i.i473:                               ; preds = %do_free.i.i469
  %idx.i.i474 = zext nneg i32 %tid.i.i471 to i64
  %slot.i.i475 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i474
  %desc.i.i476 = load ptr, ptr %slot.i.i475, align 8
  %481 = icmp eq ptr %desc.i.i476, null
  br i1 %481, label %skip_dtor.i.i472, label %read_dtor.i.i477

read_dtor.i.i477:                                 ; preds = %lookup_desc.i.i473
  %dtorp.i.i478 = getelementptr inbounds nuw i8, ptr %desc.i.i476, i64 16
  %dtor.i.i479 = load ptr, ptr %dtorp.i.i478, align 8
  %482 = icmp eq ptr %dtor.i.i479, null
  br i1 %482, label %skip_dtor.i.i472, label %call_dtor.i.i480

call_dtor.i.i480:                                 ; preds = %read_dtor.i.i477
  tail call void %dtor.i.i479(ptr nonnull %473)
  br label %skip_dtor.i.i472

skip_dtor.i.i472:                                 ; preds = %call_dtor.i.i480, %read_dtor.i.i477, %lookup_desc.i.i473, %do_free.i.i469
  tail call void @bucle_pool_free(ptr %hdr.i.i451)
  %.pr.i = load i64, ptr %hdr.i.i451, align 4
  br label %bucle_arc_release.exit.i

bucle_arc_release.exit.i:                         ; preds = %skip_dtor.i.i472, %for.exit3
  %483 = phi i64 [ %rc.i.i452, %for.exit3 ], [ %.pr.i, %skip_dtor.i.i472 ]
  %484 = icmp eq i64 %483, 1
  br i1 %484, label %bucle_string_arc_unique.exit.i, label %do_release.i.i.i453

do_release.i.i.i453:                              ; preds = %bucle_arc_release.exit.i
  %485 = load ptr, ptr %474, align 8, !tbaa !18
  %486 = load i64, ptr %473, align 8, !tbaa !24
  %487 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %486)
  %488 = getelementptr inbounds nuw i8, ptr %487, i64 16
  %489 = load ptr, ptr %488, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %489, ptr readonly align 1 %485, i64 %486, i1 false)
  %490 = load ptr, ptr %488, align 8, !tbaa !18
  %491 = getelementptr inbounds i8, ptr %490, i64 %486
  store i8 0, ptr %491, align 1, !tbaa !23
  store i64 %486, ptr %487, align 8, !tbaa !24
  %rc.i.i.i454 = load i64, ptr %hdr.i.i451, align 8
  %rc1.i.i.i455 = add i64 %rc.i.i.i454, -1
  store i64 %rc1.i.i.i455, ptr %hdr.i.i451, align 8
  %492 = icmp eq i64 %rc1.i.i.i455, 0
  br i1 %492, label %do_free.i.i.i457, label %bucle_string_arc_unique.exit.i

do_free.i.i.i457:                                 ; preds = %do_release.i.i.i453
  %tidp.i.i.i458 = getelementptr i8, ptr %473, i64 -8
  %tid.i.i.i459 = load i32, ptr %tidp.i.i.i458, align 4
  %493 = add i32 %tid.i.i.i459, -1
  %494 = icmp ult i32 %493, 63
  br i1 %494, label %lookup_desc.i.i.i461, label %skip_dtor.i.i.i460

lookup_desc.i.i.i461:                             ; preds = %do_free.i.i.i457
  %idx.i.i.i462 = zext nneg i32 %tid.i.i.i459 to i64
  %slot.i.i.i463 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i462
  %desc.i.i.i464 = load ptr, ptr %slot.i.i.i463, align 8
  %495 = icmp eq ptr %desc.i.i.i464, null
  br i1 %495, label %skip_dtor.i.i.i460, label %read_dtor.i.i.i465

read_dtor.i.i.i465:                               ; preds = %lookup_desc.i.i.i461
  %dtorp.i.i.i466 = getelementptr inbounds nuw i8, ptr %desc.i.i.i464, i64 16
  %dtor.i.i.i467 = load ptr, ptr %dtorp.i.i.i466, align 8
  %496 = icmp eq ptr %dtor.i.i.i467, null
  br i1 %496, label %skip_dtor.i.i.i460, label %call_dtor.i.i.i468

call_dtor.i.i.i468:                               ; preds = %read_dtor.i.i.i465
  tail call void %dtor.i.i.i467(ptr nonnull %473) #28
  br label %skip_dtor.i.i.i460

skip_dtor.i.i.i460:                               ; preds = %call_dtor.i.i.i468, %read_dtor.i.i.i465, %lookup_desc.i.i.i461, %do_free.i.i.i457
  tail call void @bucle_pool_free(ptr %hdr.i.i451)
  br label %bucle_string_arc_unique.exit.i

bucle_string_arc_unique.exit.i:                   ; preds = %skip_dtor.i.i.i460, %do_release.i.i.i453, %bucle_arc_release.exit.i
  %497 = phi ptr [ %487, %skip_dtor.i.i.i460 ], [ %473, %bucle_arc_release.exit.i ], [ %487, %do_release.i.i.i453 ]
  %498 = load i64, ptr %497, align 8, !tbaa !24
  %499 = icmp sgt i64 %498, 1
  br i1 %499, label %__bucle.src.5.built.exit, label %500

500:                                              ; preds = %bucle_string_arc_unique.exit.i
  tail call fastcc void @string_index_error(i64 noundef 2, i64 noundef %498)
  unreachable

__bucle.src.5.built.exit:                         ; preds = %bucle_string_arc_unique.exit.i
  %501 = getelementptr inbounds nuw i8, ptr %497, i64 16
  %502 = load ptr, ptr %501, align 8, !tbaa !18
  %503 = getelementptr inbounds nuw i8, ptr %502, i64 1
  store i8 66, ptr %503, align 1, !tbaa !23
  %504 = load ptr, ptr %501, align 8, !tbaa !18
  %505 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.49, ptr noundef %504) #28
  %putchar.i481 = tail call i32 @putchar(i32 10)
  %hdr.i483 = getelementptr i8, ptr %497, i64 -16
  %rc.i484 = load i64, ptr %hdr.i483, align 8
  %rc1.i485 = add i64 %rc.i484, -1
  store i64 %rc1.i485, ptr %hdr.i483, align 8
  %506 = icmp eq i64 %rc1.i485, 0
  br i1 %506, label %do_free.i486, label %bucle_arc_release.exit498

do_free.i486:                                     ; preds = %__bucle.src.5.built.exit
  %tidp.i487 = getelementptr i8, ptr %497, i64 -8
  %tid.i488 = load i32, ptr %tidp.i487, align 4
  %507 = add i32 %tid.i488, -1
  %508 = icmp ult i32 %507, 63
  br i1 %508, label %lookup_desc.i490, label %skip_dtor.i489

lookup_desc.i490:                                 ; preds = %do_free.i486
  %idx.i491 = zext nneg i32 %tid.i488 to i64
  %slot.i492 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i491
  %desc.i493 = load ptr, ptr %slot.i492, align 8
  %509 = icmp eq ptr %desc.i493, null
  br i1 %509, label %skip_dtor.i489, label %read_dtor.i494

read_dtor.i494:                                   ; preds = %lookup_desc.i490
  %dtorp.i495 = getelementptr inbounds nuw i8, ptr %desc.i493, i64 16
  %dtor.i496 = load ptr, ptr %dtorp.i495, align 8
  %510 = icmp eq ptr %dtor.i496, null
  br i1 %510, label %skip_dtor.i489, label %call_dtor.i497

call_dtor.i497:                                   ; preds = %read_dtor.i494
  tail call void %dtor.i496(ptr nonnull %497)
  br label %skip_dtor.i489

skip_dtor.i489:                                   ; preds = %call_dtor.i497, %read_dtor.i494, %lookup_desc.i490, %do_free.i486
  tail call void @bucle_pool_free(ptr %hdr.i483)
  br label %bucle_arc_release.exit498

bucle_arc_release.exit498:                        ; preds = %__bucle.src.5.built.exit, %skip_dtor.i489
  %511 = load ptr, ptr @__bucle.src.1.s, align 8
  %512 = icmp eq ptr %511, null
  br i1 %512, label %bucle_arc_release.exit515, label %do_release.i499

do_release.i499:                                  ; preds = %bucle_arc_release.exit498
  %hdr.i500 = getelementptr i8, ptr %511, i64 -16
  %rc.i501 = load i64, ptr %hdr.i500, align 4
  %rc1.i502 = add i64 %rc.i501, -1
  store i64 %rc1.i502, ptr %hdr.i500, align 4
  %513 = icmp eq i64 %rc1.i502, 0
  br i1 %513, label %do_free.i503, label %bucle_arc_release.exit515

do_free.i503:                                     ; preds = %do_release.i499
  %tidp.i504 = getelementptr i8, ptr %511, i64 -8
  %tid.i505 = load i32, ptr %tidp.i504, align 4
  %514 = add i32 %tid.i505, -1
  %515 = icmp ult i32 %514, 63
  br i1 %515, label %lookup_desc.i507, label %skip_dtor.i506

lookup_desc.i507:                                 ; preds = %do_free.i503
  %idx.i508 = zext nneg i32 %tid.i505 to i64
  %slot.i509 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i508
  %desc.i510 = load ptr, ptr %slot.i509, align 8
  %516 = icmp eq ptr %desc.i510, null
  br i1 %516, label %skip_dtor.i506, label %read_dtor.i511

read_dtor.i511:                                   ; preds = %lookup_desc.i507
  %dtorp.i512 = getelementptr inbounds nuw i8, ptr %desc.i510, i64 16
  %dtor.i513 = load ptr, ptr %dtorp.i512, align 8
  %517 = icmp eq ptr %dtor.i513, null
  br i1 %517, label %skip_dtor.i506, label %call_dtor.i514

call_dtor.i514:                                   ; preds = %read_dtor.i511
  tail call void %dtor.i513(ptr nonnull %511)
  br label %skip_dtor.i506

skip_dtor.i506:                                   ; preds = %call_dtor.i514, %read_dtor.i511, %lookup_desc.i507, %do_free.i503
  tail call void @bucle_pool_free(ptr %hdr.i500)
  br label %bucle_arc_release.exit515

bucle_arc_release.exit515:                        ; preds = %bucle_arc_release.exit498, %do_release.i499, %skip_dtor.i506
  %518 = load ptr, ptr @__bucle.src.1.t, align 8
  %519 = icmp eq ptr %518, null
  br i1 %519, label %bucle_arc_release.exit532, label %do_release.i516

do_release.i516:                                  ; preds = %bucle_arc_release.exit515
  %hdr.i517 = getelementptr i8, ptr %518, i64 -16
  %rc.i518 = load i64, ptr %hdr.i517, align 4
  %rc1.i519 = add i64 %rc.i518, -1
  store i64 %rc1.i519, ptr %hdr.i517, align 4
  %520 = icmp eq i64 %rc1.i519, 0
  br i1 %520, label %do_free.i520, label %bucle_arc_release.exit532

do_free.i520:                                     ; preds = %do_release.i516
  %tidp.i521 = getelementptr i8, ptr %518, i64 -8
  %tid.i522 = load i32, ptr %tidp.i521, align 4
  %521 = add i32 %tid.i522, -1
  %522 = icmp ult i32 %521, 63
  br i1 %522, label %lookup_desc.i524, label %skip_dtor.i523

lookup_desc.i524:                                 ; preds = %do_free.i520
  %idx.i525 = zext nneg i32 %tid.i522 to i64
  %slot.i526 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i525
  %desc.i527 = load ptr, ptr %slot.i526, align 8
  %523 = icmp eq ptr %desc.i527, null
  br i1 %523, label %skip_dtor.i523, label %read_dtor.i528

read_dtor.i528:                                   ; preds = %lookup_desc.i524
  %dtorp.i529 = getelementptr inbounds nuw i8, ptr %desc.i527, i64 16
  %dtor.i530 = load ptr, ptr %dtorp.i529, align 8
  %524 = icmp eq ptr %dtor.i530, null
  br i1 %524, label %skip_dtor.i523, label %call_dtor.i531

call_dtor.i531:                                   ; preds = %read_dtor.i528
  tail call void %dtor.i530(ptr nonnull %518)
  br label %skip_dtor.i523

skip_dtor.i523:                                   ; preds = %call_dtor.i531, %read_dtor.i528, %lookup_desc.i524, %do_free.i520
  tail call void @bucle_pool_free(ptr %hdr.i517)
  br label %bucle_arc_release.exit532

bucle_arc_release.exit532:                        ; preds = %bucle_arc_release.exit515, %do_release.i516, %skip_dtor.i523
  %525 = load ptr, ptr @__bucle.src.5.names, align 8
  %526 = icmp eq ptr %525, null
  br i1 %526, label %bucle_arc_release.exit549, label %do_release.i533

do_release.i533:                                  ; preds = %bucle_arc_release.exit532
  %hdr.i534 = getelementptr i8, ptr %525, i64 -16
  %rc.i535 = load i64, ptr %hdr.i534, align 4
  %rc1.i536 = add i64 %rc.i535, -1
  store i64 %rc1.i536, ptr %hdr.i534, align 4
  %527 = icmp eq i64 %rc1.i536, 0
  br i1 %527, label %do_free.i537, label %bucle_arc_release.exit549

do_free.i537:                                     ; preds = %do_release.i533
  %tidp.i538 = getelementptr i8, ptr %525, i64 -8
  %tid.i539 = load i32, ptr %tidp.i538, align 4
  %528 = add i32 %tid.i539, -1
  %529 = icmp ult i32 %528, 63
  br i1 %529, label %lookup_desc.i541, label %skip_dtor.i540

lookup_desc.i541:                                 ; preds = %do_free.i537
  %idx.i542 = zext nneg i32 %tid.i539 to i64
  %slot.i543 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i542
  %desc.i544 = load ptr, ptr %slot.i543, align 8
  %530 = icmp eq ptr %desc.i544, null
  br i1 %530, label %skip_dtor.i540, label %read_dtor.i545

read_dtor.i545:                                   ; preds = %lookup_desc.i541
  %dtorp.i546 = getelementptr inbounds nuw i8, ptr %desc.i544, i64 16
  %dtor.i547 = load ptr, ptr %dtorp.i546, align 8
  %531 = icmp eq ptr %dtor.i547, null
  br i1 %531, label %skip_dtor.i540, label %call_dtor.i548

call_dtor.i548:                                   ; preds = %read_dtor.i545
  tail call void %dtor.i547(ptr nonnull %525)
  br label %skip_dtor.i540

skip_dtor.i540:                                   ; preds = %call_dtor.i548, %read_dtor.i545, %lookup_desc.i541, %do_free.i537
  tail call void @bucle_pool_free(ptr %hdr.i534)
  br label %bucle_arc_release.exit549

bucle_arc_release.exit549:                        ; preds = %bucle_arc_release.exit532, %do_release.i533, %skip_dtor.i540
  %532 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.names, i64 8), align 8
  %533 = icmp eq ptr %532, null
  br i1 %533, label %bucle_arc_release.exit566, label %do_release.i550

do_release.i550:                                  ; preds = %bucle_arc_release.exit549
  %hdr.i551 = getelementptr i8, ptr %532, i64 -16
  %rc.i552 = load i64, ptr %hdr.i551, align 4
  %rc1.i553 = add i64 %rc.i552, -1
  store i64 %rc1.i553, ptr %hdr.i551, align 4
  %534 = icmp eq i64 %rc1.i553, 0
  br i1 %534, label %do_free.i554, label %bucle_arc_release.exit566

do_free.i554:                                     ; preds = %do_release.i550
  %tidp.i555 = getelementptr i8, ptr %532, i64 -8
  %tid.i556 = load i32, ptr %tidp.i555, align 4
  %535 = add i32 %tid.i556, -1
  %536 = icmp ult i32 %535, 63
  br i1 %536, label %lookup_desc.i558, label %skip_dtor.i557

lookup_desc.i558:                                 ; preds = %do_free.i554
  %idx.i559 = zext nneg i32 %tid.i556 to i64
  %slot.i560 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i559
  %desc.i561 = load ptr, ptr %slot.i560, align 8
  %537 = icmp eq ptr %desc.i561, null
  br i1 %537, label %skip_dtor.i557, label %read_dtor.i562

read_dtor.i562:                                   ; preds = %lookup_desc.i558
  %dtorp.i563 = getelementptr inbounds nuw i8, ptr %desc.i561, i64 16
  %dtor.i564 = load ptr, ptr %dtorp.i563, align 8
  %538 = icmp eq ptr %dtor.i564, null
  br i1 %538, label %skip_dtor.i557, label %call_dtor.i565

call_dtor.i565:                                   ; preds = %read_dtor.i562
  tail call void %dtor.i564(ptr nonnull %532)
  br label %skip_dtor.i557

skip_dtor.i557:                                   ; preds = %call_dtor.i565, %read_dtor.i562, %lookup_desc.i558, %do_free.i554
  tail call void @bucle_pool_free(ptr %hdr.i551)
  br label %bucle_arc_release.exit566

bucle_arc_release.exit566:                        ; preds = %bucle_arc_release.exit549, %do_release.i550, %skip_dtor.i557
  ret i32 0
}

; Function Attrs: nofree nounwind uwtable
define void @write_char_i64(i64 %0) local_unnamed_addr #1 {
entry:
  %1 = trunc i64 %0 to i32
  %putchar = tail call i32 @putchar(i32 %1)
  ret void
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
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str, i64 noundef %0) #28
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #28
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
define dso_local noundef ptr @bucle_string_arc_length_address(ptr noundef readnone returned captures(ret: address, provenance) %0) local_unnamed_addr #10 {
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
define dso_local void @bucle_string_arc_reserve(ptr noundef captures(address) %0, i64 noundef %1) local_unnamed_addr #11 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load i64, ptr %3, align 8, !tbaa !25
  %5 = icmp ugt i64 %1, %4
  br i1 %5, label %6, label %31

6:                                                ; preds = %2
  %7 = icmp ugt i64 %1, 9223372036854775791
  br i1 %7, label %8, label %9

8:                                                ; preds = %6
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str, i64 noundef %1) #28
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
  %17 = tail call ptr @bucle_pool_malloc(i64 noundef range(i64 0, -15) %11) #29
  %18 = icmp eq ptr %17, null
  br i1 %18, label %19, label %20

19:                                               ; preds = %16
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #28
  unreachable

20:                                               ; preds = %16
  %21 = load ptr, ptr %12, align 8, !tbaa !18
  %22 = load i64, ptr %0, align 8, !tbaa !24
  %23 = add i64 %22, 1
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %17, ptr align 1 %21, i64 %23, i1 false)
  br label %28

24:                                               ; preds = %9
  %25 = tail call ptr @bucle_pool_realloc(ptr noundef %13, i64 noundef range(i64 0, -15) %11) #30
  %26 = icmp eq ptr %25, null
  br i1 %26, label %27, label %28

27:                                               ; preds = %24
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #28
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
declare i64 @llvm.umax.i64(i64, i64) #12

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #13

; Function Attrs: mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @realloc(ptr allocptr noundef captures(none), i64 noundef) local_unnamed_addr #14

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
  %8 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.49, ptr noundef %7) #28
  ret void
}

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #15

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local nonnull ptr @bucle_fixed_string_data(ptr noundef readnone captures(ret: address, provenance) %0) local_unnamed_addr #10 {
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
define internal fastcc void @bucle_fixed_string_capacity_error(i64 noundef %0, i64 noundef %1) unnamed_addr #16 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.49, ptr noundef nonnull @.str.3) #28
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %0) #28
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.49, ptr noundef nonnull @.str.4) #28
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %1) #28
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #31
  unreachable
}

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #17

; Function Attrs: nounwind uwtable
define dso_local noundef nonnull ptr @bucle_string_view_concat(ptr noundef readonly captures(none) %0, i64 noundef %1, ptr noundef readonly captures(none) %2, i64 noundef %3) local_unnamed_addr #11 {
  %5 = add i64 %3, %1
  %6 = add i64 %5, 1
  %7 = icmp slt i64 %6, 0
  br i1 %7, label %8, label %9

8:                                                ; preds = %4
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.15, i64 noundef %6) #28
  unreachable

9:                                                ; preds = %4
  %10 = tail call i64 @llvm.umax.i64(i64 %6, i64 1)
  %11 = tail call ptr @bucle_pool_malloc(i64 noundef %10) #29
  %12 = icmp eq ptr %11, null
  br i1 %12, label %13, label %14

13:                                               ; preds = %9
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.15) #28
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
define dso_local i64 @bucle_arc_refcount(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #18 {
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
  tail call void %dtor.i(ptr nonnull %0) #28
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
  %12 = load i8, ptr %11, align 1, !tbaa !23
  %13 = zext i8 %12 to i64
  ret i64 %13
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define internal fastcc void @string_index_error(i64 noundef %0, i64 noundef %1) unnamed_addr #16 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.49, ptr noundef nonnull @.str.6) #28
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %0) #28
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.49, ptr noundef nonnull @.str.7) #28
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %1) #28
  %putchar = tail call i32 @putchar(i32 10)
  tail call void @exit(i32 noundef 1) #31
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
  store i8 %12, ptr %13, align 1, !tbaa !23
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @bucle_fixed_string_print(ptr noundef %0) local_unnamed_addr #7 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 4
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.49, ptr noundef nonnull %2) #28
  ret void
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #16 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.49, ptr noundef nonnull @.str.34) #28
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.49, ptr noundef %0) #28
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.58)
  tail call void @exit(i32 noundef 1) #31
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #16 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.49, ptr noundef nonnull @.str.2.47) #28
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.49, ptr noundef %0) #28
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.49, ptr noundef nonnull @.str.3.37) #28
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %1) #28
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.59)
  tail call void @exit(i32 noundef 1) #31
  unreachable
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias ptr @bucle_pool_malloc(i64 noundef %0) local_unnamed_addr #20 {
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
  %52 = tail call dereferenceable_or_null(65536) ptr @malloc(i64 noundef 65536) #29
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
  %91 = tail call ptr @malloc(i64 noundef range(i64 273, 0) %90) #29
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
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #21

; Function Attrs: nounwind allockind("free") uwtable
define dso_local void @bucle_pool_free(ptr allocptr noundef %0) local_unnamed_addr #22 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %64, label %3

3:                                                ; preds = %1
  %4 = getelementptr inbounds i8, ptr %0, i64 -8
  %5 = load i64, ptr %4, align 8, !tbaa !42
  %6 = icmp eq i64 %5, 5498700876338124098
  br i1 %6, label %8, label %7, !prof !43

7:                                                ; preds = %3
  tail call fastcc void @pool_foreign_block(ptr noundef nonnull @.str.45) #32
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
define internal fastcc void @pool_foreign_block(ptr noundef %0) unnamed_addr #23 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.49, ptr noundef nonnull @.str.2.47) #28
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.49, ptr noundef %0) #28
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.60)
  tail call void @exit(i32 noundef 1) #31
  unreachable
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias ptr @bucle_pool_calloc(i64 noundef %0, i64 noundef %1) local_unnamed_addr #24 {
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
  %18 = tail call ptr @calloc(i64 noundef 1, i64 noundef range(i64 273, 0) %17) #33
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
declare { i64, i1 } @llvm.umul.with.overflow.i64(i64, i64) #12

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @calloc(i64 noundef, i64 noundef) local_unnamed_addr #25

; Function Attrs: nounwind allockind("realloc") allocsize(1) uwtable
define dso_local noalias ptr @bucle_pool_realloc(ptr allocptr noundef %0, i64 noundef %1) local_unnamed_addr #26 {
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
  tail call fastcc void @pool_foreign_block(ptr noundef nonnull @.str.1.46) #32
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
  %22 = tail call ptr @realloc(ptr noundef nonnull %12, i64 noundef range(i64 17, 0) %21) #30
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
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #27

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #27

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
attributes #10 = { mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #11 = { nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #12 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #13 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #14 = { mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #15 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #16 = { cold nofree noreturn nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #17 = { nofree noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #18 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #19 = { nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #20 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(readwrite, target_mem0: none, target_mem1: none) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #21 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #22 = { nounwind allockind("free") uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #23 = { cold nofree noinline noreturn nounwind optsize uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #24 = { mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(readwrite, target_mem0: none, target_mem1: none) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #25 = { mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #26 = { nounwind allockind("realloc") allocsize(1) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #27 = { nofree nounwind }
attributes #28 = { nounwind }
attributes #29 = { allocsize(0) }
attributes #30 = { allocsize(1) }
attributes #31 = { cold noreturn nounwind }
attributes #32 = { cold noreturn }
attributes #33 = { allocsize(0,1) }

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
