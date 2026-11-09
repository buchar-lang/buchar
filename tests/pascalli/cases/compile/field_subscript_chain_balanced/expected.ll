; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@__bucle.src.1.r = global { ptr, { i32, [5 x i8] }, [3 x i64], [4 x i64] } zeroinitializer
@__bucle.src.1.s = local_unnamed_addr global { ptr, { i32, [5 x i8] }, [3 x i64], [4 x i64] } zeroinitializer
@__bucle.src.1.a = local_unnamed_addr global [2 x { i64, [2 x ptr] }] zeroinitializer
@__bucle.src.1.p = local_unnamed_addr global ptr null
@__bucle.src.1.c = local_unnamed_addr global i64 0
@__bucle.src.1.n = local_unnamed_addr global i64 0
@__bucle.src.1.i = local_unnamed_addr global i64 0
@.str.lit.8 = private unnamed_addr constant [4 x i8] c"abc\00", align 1
@.str.lit.71 = private unnamed_addr constant [5 x i8] c"wxyz\00", align 1
@.str.lit.285 = private unnamed_addr constant [4 x i8] c"tag\00", align 1
@.str.lit.410 = private unnamed_addr constant [4 x i8] c"new\00", align 1
@kPascalStringTypeId = internal unnamed_addr global i32 0, align 4
@kPascalStringDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str, i64 24, ptr @pascal_string_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str = private unnamed_addr constant [7 x i8] c"string\00", align 1
@kPascalEmptyStringData = internal global [1 x i8] zeroinitializer, align 1
@.str.3 = private unnamed_addr constant [55 x i8] c"runtime error: fixed-string capacity exceeded (length=\00", align 1
@.str.4 = private unnamed_addr constant [12 x i8] c", capacity=\00", align 1
@.str.6 = private unnamed_addr constant [29 x i8] c"runtime error: string index \00", align 1
@.str.7 = private unnamed_addr constant [38 x i8] c" out of range for a string of length \00", align 1
@.str.5.34 = private unnamed_addr constant [13 x i8] c"array index \00", align 1
@.str.6.35 = private unnamed_addr constant [16 x i8] c" out of range [\00", align 1
@.str.7.36 = private unnamed_addr constant [3 x i8] c", \00", align 1
@.str.43 = private unnamed_addr constant [34 x i8] c"runtime error: out of memory in '\00", align 1
@.str.3.46 = private unnamed_addr constant [15 x i8] c"' cannot hold \00", align 1
@.fmt.i64 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat
@.bucle_arc_site = private unnamed_addr constant [18 x i8] c"ARC type registry\00", align 1
@pool_current_page = internal unnamed_addr global [17 x ptr] zeroinitializer, align 16
@.str.54 = private unnamed_addr constant [5 x i8] c"free\00", align 1
@pool_empty_count = internal unnamed_addr global i32 0, align 4
@pool_empty_pages = internal unnamed_addr global ptr null, align 8
@.str.1.55 = private unnamed_addr constant [8 x i8] c"realloc\00", align 1
@pool_partial_pages = internal unnamed_addr global [17 x ptr] zeroinitializer, align 16
@.str.2.56 = private unnamed_addr constant [17 x i8] c"runtime error: '\00", align 1
@.str.4.58 = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@str.67 = private unnamed_addr constant [2 x i8] c")\00", align 1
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
  %6 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 3)
  %7 = getelementptr inbounds nuw i8, ptr %6, i64 16
  %8 = load ptr, ptr %7, align 8, !tbaa !20
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(3) %8, ptr noundef nonnull align 1 dereferenceable(3) @.str.lit.8, i64 3, i1 false)
  %9 = load ptr, ptr %7, align 8, !tbaa !20
  %10 = getelementptr inbounds nuw i8, ptr %9, i64 3
  store i8 0, ptr %10, align 1, !tbaa !25
  store i64 3, ptr %6, align 8, !tbaa !26
  %hdr.i = getelementptr i8, ptr %6, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 8
  %11 = add i64 %rc.i, 1
  store i64 %11, ptr %hdr.i, align 8
  %12 = load ptr, ptr @__bucle.src.1.r, align 16
  %13 = icmp eq ptr %12, null
  br i1 %13, label %bucle_arc_release.exit, label %do_release.i

do_release.i:                                     ; preds = %pascal_strings_init.exit
  %hdr.i2 = getelementptr i8, ptr %12, i64 -16
  %rc.i3 = load i64, ptr %hdr.i2, align 4
  %rc1.i = add i64 %rc.i3, -1
  store i64 %rc1.i, ptr %hdr.i2, align 4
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
  tail call void @bucle_pool_free(ptr %hdr.i2)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %pascal_strings_init.exit, %do_release.i, %skip_dtor.i
  store ptr %6, ptr @__bucle.src.1.r, align 16
  %rc.i6 = load i64, ptr %hdr.i, align 4
  %rc1.i7 = add i64 %rc.i6, -1
  store i64 %rc1.i7, ptr %hdr.i, align 4
  %19 = icmp eq i64 %rc1.i7, 0
  br i1 %19, label %do_free.i8, label %bucle_arc_release.exit20

do_free.i8:                                       ; preds = %bucle_arc_release.exit
  %tidp.i9 = getelementptr i8, ptr %6, i64 -8
  %tid.i10 = load i32, ptr %tidp.i9, align 4
  %20 = add i32 %tid.i10, -1
  %21 = icmp ult i32 %20, 63
  br i1 %21, label %lookup_desc.i12, label %skip_dtor.i11

lookup_desc.i12:                                  ; preds = %do_free.i8
  %idx.i13 = zext nneg i32 %tid.i10 to i64
  %slot.i14 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i13
  %desc.i15 = load ptr, ptr %slot.i14, align 8
  %22 = icmp eq ptr %desc.i15, null
  br i1 %22, label %skip_dtor.i11, label %read_dtor.i16

read_dtor.i16:                                    ; preds = %lookup_desc.i12
  %dtorp.i17 = getelementptr inbounds nuw i8, ptr %desc.i15, i64 16
  %dtor.i18 = load ptr, ptr %dtorp.i17, align 8
  %23 = icmp eq ptr %dtor.i18, null
  br i1 %23, label %skip_dtor.i11, label %call_dtor.i19

call_dtor.i19:                                    ; preds = %read_dtor.i16
  tail call void %dtor.i18(ptr nonnull %6)
  br label %skip_dtor.i11

skip_dtor.i11:                                    ; preds = %call_dtor.i19, %read_dtor.i16, %lookup_desc.i12, %do_free.i8
  tail call void @bucle_pool_free(ptr %hdr.i)
  br label %bucle_arc_release.exit20

bucle_arc_release.exit20:                         ; preds = %bucle_arc_release.exit, %skip_dtor.i11
  %24 = load ptr, ptr @__bucle.src.1.s, align 16
  %25 = icmp eq ptr %24, null
  br i1 %25, label %bucle_arc_release.exit37, label %do_release.i21

do_release.i21:                                   ; preds = %bucle_arc_release.exit20
  %hdr.i22 = getelementptr i8, ptr %24, i64 -16
  %rc.i23 = load i64, ptr %hdr.i22, align 4
  %rc1.i24 = add i64 %rc.i23, -1
  store i64 %rc1.i24, ptr %hdr.i22, align 4
  %26 = icmp eq i64 %rc1.i24, 0
  br i1 %26, label %do_free.i25, label %bucle_arc_release.exit37

do_free.i25:                                      ; preds = %do_release.i21
  %tidp.i26 = getelementptr i8, ptr %24, i64 -8
  %tid.i27 = load i32, ptr %tidp.i26, align 4
  %27 = add i32 %tid.i27, -1
  %28 = icmp ult i32 %27, 63
  br i1 %28, label %lookup_desc.i29, label %skip_dtor.i28

lookup_desc.i29:                                  ; preds = %do_free.i25
  %idx.i30 = zext nneg i32 %tid.i27 to i64
  %slot.i31 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i30
  %desc.i32 = load ptr, ptr %slot.i31, align 8
  %29 = icmp eq ptr %desc.i32, null
  br i1 %29, label %skip_dtor.i28, label %read_dtor.i33

read_dtor.i33:                                    ; preds = %lookup_desc.i29
  %dtorp.i34 = getelementptr inbounds nuw i8, ptr %desc.i32, i64 16
  %dtor.i35 = load ptr, ptr %dtorp.i34, align 8
  %30 = icmp eq ptr %dtor.i35, null
  br i1 %30, label %skip_dtor.i28, label %call_dtor.i36

call_dtor.i36:                                    ; preds = %read_dtor.i33
  tail call void %dtor.i35(ptr nonnull %24)
  br label %skip_dtor.i28

skip_dtor.i28:                                    ; preds = %call_dtor.i36, %read_dtor.i33, %lookup_desc.i29, %do_free.i25
  tail call void @bucle_pool_free(ptr %hdr.i22)
  br label %bucle_arc_release.exit37

bucle_arc_release.exit37:                         ; preds = %bucle_arc_release.exit20, %do_release.i21, %skip_dtor.i28
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(80) @__bucle.src.1.s, ptr noundef nonnull align 16 dereferenceable(80) @__bucle.src.1.r, i64 80, i1 false)
  %31 = load ptr, ptr @__bucle.src.1.s, align 16
  %32 = icmp eq ptr %31, null
  br i1 %32, label %bucle_arc_retain.exit, label %do_retain.i

do_retain.i:                                      ; preds = %bucle_arc_release.exit37
  %hdr.i38 = getelementptr i8, ptr %31, i64 -16
  %rc.i39 = load i64, ptr %hdr.i38, align 4
  %33 = add i64 %rc.i39, 1
  store i64 %33, ptr %hdr.i38, align 4
  br label %bucle_arc_retain.exit

bucle_arc_retain.exit:                            ; preds = %bucle_arc_release.exit37, %do_retain.i
  %34 = load ptr, ptr @__bucle.src.1.r, align 16
  %35 = icmp eq ptr %34, null
  br i1 %35, label %bucle_string_arc_length.exit.thread, label %bucle_arc_refcount.exit.i

bucle_arc_refcount.exit.i:                        ; preds = %bucle_arc_retain.exit
  %hdr.i.i = getelementptr i8, ptr %34, i64 -16
  %36 = load i64, ptr %hdr.i.i, align 4
  %37 = icmp eq i64 %36, 1
  br i1 %37, label %bucle_string_arc_length.exit, label %do_release.i.i

do_release.i.i:                                   ; preds = %bucle_arc_refcount.exit.i
  %38 = getelementptr inbounds nuw i8, ptr %34, i64 16
  %39 = load ptr, ptr %38, align 8, !tbaa !20
  %40 = load i64, ptr %34, align 8, !tbaa !26
  %41 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %40)
  %42 = getelementptr inbounds nuw i8, ptr %41, i64 16
  %43 = load ptr, ptr %42, align 8, !tbaa !20
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %43, ptr readonly align 1 %39, i64 %40, i1 false)
  %44 = load ptr, ptr %42, align 8, !tbaa !20
  %45 = getelementptr inbounds i8, ptr %44, i64 %40
  store i8 0, ptr %45, align 1, !tbaa !25
  store i64 %40, ptr %41, align 8, !tbaa !26
  %rc.i.i = load i64, ptr %hdr.i.i, align 8
  %rc1.i.i = add i64 %rc.i.i, -1
  store i64 %rc1.i.i, ptr %hdr.i.i, align 8
  %46 = icmp eq i64 %rc1.i.i, 0
  br i1 %46, label %do_free.i.i, label %bucle_string_arc_length.exit

do_free.i.i:                                      ; preds = %do_release.i.i
  %tidp.i.i = getelementptr i8, ptr %34, i64 -8
  %tid.i.i = load i32, ptr %tidp.i.i, align 4
  %47 = add i32 %tid.i.i, -1
  %48 = icmp ult i32 %47, 63
  br i1 %48, label %lookup_desc.i.i, label %skip_dtor.i.i

lookup_desc.i.i:                                  ; preds = %do_free.i.i
  %idx.i.i40 = zext nneg i32 %tid.i.i to i64
  %slot.i.i41 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i40
  %desc.i.i = load ptr, ptr %slot.i.i41, align 8
  %49 = icmp eq ptr %desc.i.i, null
  br i1 %49, label %skip_dtor.i.i, label %read_dtor.i.i

read_dtor.i.i:                                    ; preds = %lookup_desc.i.i
  %dtorp.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i, i64 16
  %dtor.i.i = load ptr, ptr %dtorp.i.i, align 8
  %50 = icmp eq ptr %dtor.i.i, null
  br i1 %50, label %skip_dtor.i.i, label %call_dtor.i.i

call_dtor.i.i:                                    ; preds = %read_dtor.i.i
  tail call void %dtor.i.i(ptr nonnull %34) #28
  br label %skip_dtor.i.i

skip_dtor.i.i:                                    ; preds = %call_dtor.i.i, %read_dtor.i.i, %lookup_desc.i.i, %do_free.i.i
  tail call void @bucle_pool_free(ptr %hdr.i.i)
  br label %bucle_string_arc_length.exit

bucle_string_arc_length.exit:                     ; preds = %skip_dtor.i.i, %do_release.i.i, %bucle_arc_refcount.exit.i
  %.ph = phi ptr [ %41, %skip_dtor.i.i ], [ %41, %do_release.i.i ], [ %34, %bucle_arc_refcount.exit.i ]
  store ptr %.ph, ptr @__bucle.src.1.r, align 16
  %51 = load i64, ptr %.ph, align 8, !tbaa !26
  %52 = icmp sgt i64 %51, 0
  br i1 %52, label %bucle_string_view_set_index.exit, label %bucle_string_arc_length.exit.thread

bucle_string_arc_length.exit.thread:              ; preds = %bucle_arc_retain.exit, %bucle_string_arc_length.exit
  %53 = phi i64 [ %51, %bucle_string_arc_length.exit ], [ 0, %bucle_arc_retain.exit ]
  tail call fastcc void @string_index_error(i64 noundef 1, i64 noundef %53)
  unreachable

bucle_string_view_set_index.exit:                 ; preds = %bucle_string_arc_length.exit
  %54 = getelementptr inbounds nuw i8, ptr %.ph, i64 16
  %55 = load ptr, ptr %54, align 8, !tbaa !20
  store i8 65, ptr %55, align 1, !tbaa !25
  %56 = load ptr, ptr @__bucle.src.1.r, align 16
  %57 = icmp eq ptr %56, null
  br i1 %57, label %bucle_string_arc_length.exit43.thread, label %bucle_string_arc_length.exit43

bucle_string_arc_length.exit43:                   ; preds = %bucle_string_view_set_index.exit
  %58 = load i64, ptr %56, align 8, !tbaa !26
  %59 = icmp sgt i64 %58, 1
  br i1 %59, label %write_cstr.exit, label %bucle_string_arc_length.exit43.thread

bucle_string_arc_length.exit43.thread:            ; preds = %bucle_string_view_set_index.exit, %bucle_string_arc_length.exit43
  %60 = phi i64 [ %58, %bucle_string_arc_length.exit43 ], [ 0, %bucle_string_view_set_index.exit ]
  tail call fastcc void @string_index_error(i64 noundef 2, i64 noundef %60)
  unreachable

write_cstr.exit:                                  ; preds = %bucle_string_arc_length.exit43
  %61 = getelementptr inbounds nuw i8, ptr %56, i64 16
  %62 = load ptr, ptr %61, align 8, !tbaa !20
  %63 = getelementptr inbounds nuw i8, ptr %62, i64 1
  %64 = load i8, ptr %63, align 1, !tbaa !25
  %65 = zext i8 %64 to i64
  store i64 %65, ptr @__bucle.src.1.c, align 8
  %66 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.58, ptr noundef %62) #28
  %67 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %68 = getelementptr inbounds nuw i8, ptr %67, i64 16
  %69 = load ptr, ptr %68, align 8, !tbaa !20
  store i8 32, ptr %69, align 1
  %70 = load ptr, ptr %68, align 8, !tbaa !20
  %71 = getelementptr inbounds nuw i8, ptr %70, i64 1
  store i8 0, ptr %71, align 1, !tbaa !25
  store i64 1, ptr %67, align 8, !tbaa !26
  %72 = load ptr, ptr %68, align 8, !tbaa !20
  %73 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.58, ptr noundef %72) #28
  %74 = load ptr, ptr @__bucle.src.1.s, align 16
  %75 = icmp eq ptr %74, null
  br i1 %75, label %write_cstr.exit44, label %76

76:                                               ; preds = %write_cstr.exit
  %77 = getelementptr inbounds nuw i8, ptr %74, i64 16
  %78 = load ptr, ptr %77, align 8, !tbaa !20
  br label %write_cstr.exit44

write_cstr.exit44:                                ; preds = %write_cstr.exit, %76
  %79 = phi ptr [ %78, %76 ], [ @kPascalEmptyStringData, %write_cstr.exit ]
  %80 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.58, ptr noundef %79) #28
  %81 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %82 = getelementptr inbounds nuw i8, ptr %81, i64 16
  %83 = load ptr, ptr %82, align 8, !tbaa !20
  store i8 32, ptr %83, align 1
  %84 = load ptr, ptr %82, align 8, !tbaa !20
  %85 = getelementptr inbounds nuw i8, ptr %84, i64 1
  store i8 0, ptr %85, align 1, !tbaa !25
  store i64 1, ptr %81, align 8, !tbaa !26
  %86 = load ptr, ptr %82, align 8, !tbaa !20
  %87 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.58, ptr noundef %86) #28
  %88 = load i64, ptr @__bucle.src.1.c, align 8
  %89 = trunc i64 %88 to i32
  %putchar.i = tail call i32 @putchar(i32 %89)
  %90 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %91 = getelementptr inbounds nuw i8, ptr %90, i64 16
  %92 = load ptr, ptr %91, align 8, !tbaa !20
  store i8 32, ptr %92, align 1
  %93 = load ptr, ptr %91, align 8, !tbaa !20
  %94 = getelementptr inbounds nuw i8, ptr %93, i64 1
  store i8 0, ptr %94, align 1, !tbaa !25
  store i64 1, ptr %90, align 8, !tbaa !26
  %95 = load ptr, ptr %91, align 8, !tbaa !20
  %96 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.58, ptr noundef %95) #28
  %97 = load ptr, ptr @__bucle.src.1.r, align 16
  %98 = icmp eq ptr %97, null
  br i1 %98, label %bucle_string_arc_length.exit46.thread, label %bucle_string_arc_length.exit46

bucle_string_arc_length.exit46:                   ; preds = %write_cstr.exit44
  %99 = load i64, ptr %97, align 8, !tbaa !26
  %100 = icmp sgt i64 %99, 2
  br i1 %100, label %bucle_string_view_index.exit47, label %bucle_string_arc_length.exit46.thread

bucle_string_arc_length.exit46.thread:            ; preds = %write_cstr.exit44, %bucle_string_arc_length.exit46
  %101 = phi i64 [ %99, %bucle_string_arc_length.exit46 ], [ 0, %write_cstr.exit44 ]
  tail call fastcc void @string_index_error(i64 noundef 3, i64 noundef %101)
  unreachable

bucle_string_view_index.exit47:                   ; preds = %bucle_string_arc_length.exit46
  %102 = getelementptr inbounds nuw i8, ptr %97, i64 16
  %103 = load ptr, ptr %102, align 8, !tbaa !20
  %104 = getelementptr inbounds nuw i8, ptr %103, i64 2
  %105 = load i8, ptr %104, align 1, !tbaa !25
  %106 = zext i8 %105 to i32
  %putchar.i48 = tail call i32 @putchar(i32 %106)
  %putchar.i49 = tail call i32 @putchar(i32 10)
  %hdr.i51 = getelementptr i8, ptr %90, i64 -16
  %rc.i52 = load i64, ptr %hdr.i51, align 4
  %rc1.i53 = add i64 %rc.i52, -1
  store i64 %rc1.i53, ptr %hdr.i51, align 4
  %107 = icmp eq i64 %rc1.i53, 0
  br i1 %107, label %do_free.i54, label %bucle_arc_release.exit66

do_free.i54:                                      ; preds = %bucle_string_view_index.exit47
  %tidp.i55 = getelementptr i8, ptr %90, i64 -8
  %tid.i56 = load i32, ptr %tidp.i55, align 4
  %108 = add i32 %tid.i56, -1
  %109 = icmp ult i32 %108, 63
  br i1 %109, label %lookup_desc.i58, label %skip_dtor.i57

lookup_desc.i58:                                  ; preds = %do_free.i54
  %idx.i59 = zext nneg i32 %tid.i56 to i64
  %slot.i60 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i59
  %desc.i61 = load ptr, ptr %slot.i60, align 8
  %110 = icmp eq ptr %desc.i61, null
  br i1 %110, label %skip_dtor.i57, label %read_dtor.i62

read_dtor.i62:                                    ; preds = %lookup_desc.i58
  %dtorp.i63 = getelementptr inbounds nuw i8, ptr %desc.i61, i64 16
  %dtor.i64 = load ptr, ptr %dtorp.i63, align 8
  %111 = icmp eq ptr %dtor.i64, null
  br i1 %111, label %skip_dtor.i57, label %call_dtor.i65

call_dtor.i65:                                    ; preds = %read_dtor.i62
  tail call void %dtor.i64(ptr nonnull %90)
  br label %skip_dtor.i57

skip_dtor.i57:                                    ; preds = %call_dtor.i65, %read_dtor.i62, %lookup_desc.i58, %do_free.i54
  tail call void @bucle_pool_free(ptr %hdr.i51)
  br label %bucle_arc_release.exit66

bucle_arc_release.exit66:                         ; preds = %bucle_string_view_index.exit47, %skip_dtor.i57
  %hdr.i68 = getelementptr i8, ptr %81, i64 -16
  %rc.i69 = load i64, ptr %hdr.i68, align 4
  %rc1.i70 = add i64 %rc.i69, -1
  store i64 %rc1.i70, ptr %hdr.i68, align 4
  %112 = icmp eq i64 %rc1.i70, 0
  br i1 %112, label %do_free.i71, label %bucle_arc_release.exit83

do_free.i71:                                      ; preds = %bucle_arc_release.exit66
  %tidp.i72 = getelementptr i8, ptr %81, i64 -8
  %tid.i73 = load i32, ptr %tidp.i72, align 4
  %113 = add i32 %tid.i73, -1
  %114 = icmp ult i32 %113, 63
  br i1 %114, label %lookup_desc.i75, label %skip_dtor.i74

lookup_desc.i75:                                  ; preds = %do_free.i71
  %idx.i76 = zext nneg i32 %tid.i73 to i64
  %slot.i77 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i76
  %desc.i78 = load ptr, ptr %slot.i77, align 8
  %115 = icmp eq ptr %desc.i78, null
  br i1 %115, label %skip_dtor.i74, label %read_dtor.i79

read_dtor.i79:                                    ; preds = %lookup_desc.i75
  %dtorp.i80 = getelementptr inbounds nuw i8, ptr %desc.i78, i64 16
  %dtor.i81 = load ptr, ptr %dtorp.i80, align 8
  %116 = icmp eq ptr %dtor.i81, null
  br i1 %116, label %skip_dtor.i74, label %call_dtor.i82

call_dtor.i82:                                    ; preds = %read_dtor.i79
  tail call void %dtor.i81(ptr nonnull %81)
  br label %skip_dtor.i74

skip_dtor.i74:                                    ; preds = %call_dtor.i82, %read_dtor.i79, %lookup_desc.i75, %do_free.i71
  tail call void @bucle_pool_free(ptr %hdr.i68)
  br label %bucle_arc_release.exit83

bucle_arc_release.exit83:                         ; preds = %bucle_arc_release.exit66, %skip_dtor.i74
  %hdr.i85 = getelementptr i8, ptr %67, i64 -16
  %rc.i86 = load i64, ptr %hdr.i85, align 4
  %rc1.i87 = add i64 %rc.i86, -1
  store i64 %rc1.i87, ptr %hdr.i85, align 4
  %117 = icmp eq i64 %rc1.i87, 0
  br i1 %117, label %do_free.i88, label %bucle_arc_release.exit100

do_free.i88:                                      ; preds = %bucle_arc_release.exit83
  %tidp.i89 = getelementptr i8, ptr %67, i64 -8
  %tid.i90 = load i32, ptr %tidp.i89, align 4
  %118 = add i32 %tid.i90, -1
  %119 = icmp ult i32 %118, 63
  br i1 %119, label %lookup_desc.i92, label %skip_dtor.i91

lookup_desc.i92:                                  ; preds = %do_free.i88
  %idx.i93 = zext nneg i32 %tid.i90 to i64
  %slot.i94 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i93
  %desc.i95 = load ptr, ptr %slot.i94, align 8
  %120 = icmp eq ptr %desc.i95, null
  br i1 %120, label %skip_dtor.i91, label %read_dtor.i96

read_dtor.i96:                                    ; preds = %lookup_desc.i92
  %dtorp.i97 = getelementptr inbounds nuw i8, ptr %desc.i95, i64 16
  %dtor.i98 = load ptr, ptr %dtorp.i97, align 8
  %121 = icmp eq ptr %dtor.i98, null
  br i1 %121, label %skip_dtor.i91, label %call_dtor.i99

call_dtor.i99:                                    ; preds = %read_dtor.i96
  tail call void %dtor.i98(ptr nonnull %67)
  br label %skip_dtor.i91

skip_dtor.i91:                                    ; preds = %call_dtor.i99, %read_dtor.i96, %lookup_desc.i92, %do_free.i88
  tail call void @bucle_pool_free(ptr %hdr.i85)
  br label %bucle_arc_release.exit100

bucle_arc_release.exit100:                        ; preds = %bucle_arc_release.exit83, %skip_dtor.i91
  %122 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 4)
  %123 = getelementptr inbounds nuw i8, ptr %122, i64 16
  %124 = load ptr, ptr %123, align 8, !tbaa !20
  store i32 2054781047, ptr %124, align 1
  %125 = load ptr, ptr %123, align 8, !tbaa !20
  %126 = getelementptr inbounds nuw i8, ptr %125, i64 4
  store i8 0, ptr %126, align 1, !tbaa !25
  store i64 4, ptr %122, align 8, !tbaa !26
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(5) getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 12), ptr noundef nonnull align 1 dereferenceable(5) @.str.lit.71, i64 5, i1 false)
  store i32 4, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 8), align 8, !tbaa !11
  %hdr.i102 = getelementptr i8, ptr %122, i64 -16
  %rc.i103 = load i64, ptr %hdr.i102, align 8
  %rc1.i104 = add i64 %rc.i103, -1
  store i64 %rc1.i104, ptr %hdr.i102, align 8
  %127 = icmp eq i64 %rc1.i104, 0
  br i1 %127, label %do_free.i105, label %bucle_arc_release.exit117

do_free.i105:                                     ; preds = %bucle_arc_release.exit100
  %tidp.i106 = getelementptr i8, ptr %122, i64 -8
  %tid.i107 = load i32, ptr %tidp.i106, align 4
  %128 = add i32 %tid.i107, -1
  %129 = icmp ult i32 %128, 63
  br i1 %129, label %lookup_desc.i109, label %skip_dtor.i108

lookup_desc.i109:                                 ; preds = %do_free.i105
  %idx.i110 = zext nneg i32 %tid.i107 to i64
  %slot.i111 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i110
  %desc.i112 = load ptr, ptr %slot.i111, align 8
  %130 = icmp eq ptr %desc.i112, null
  br i1 %130, label %skip_dtor.i108, label %read_dtor.i113

read_dtor.i113:                                   ; preds = %lookup_desc.i109
  %dtorp.i114 = getelementptr inbounds nuw i8, ptr %desc.i112, i64 16
  %dtor.i115 = load ptr, ptr %dtorp.i114, align 8
  %131 = icmp eq ptr %dtor.i115, null
  br i1 %131, label %skip_dtor.i108, label %call_dtor.i116

call_dtor.i116:                                   ; preds = %read_dtor.i113
  tail call void %dtor.i115(ptr nonnull %122)
  br label %skip_dtor.i108

skip_dtor.i108:                                   ; preds = %call_dtor.i116, %read_dtor.i113, %lookup_desc.i109, %do_free.i105
  tail call void @bucle_pool_free(ptr %hdr.i102)
  br label %bucle_arc_release.exit117

bucle_arc_release.exit117:                        ; preds = %bucle_arc_release.exit100, %skip_dtor.i108
  %132 = load ptr, ptr @__bucle.src.1.r, align 16
  %133 = icmp eq ptr %132, null
  br i1 %133, label %bucle_string_arc_length.exit119.thread, label %bucle_string_arc_length.exit119

bucle_string_arc_length.exit119:                  ; preds = %bucle_arc_release.exit117
  %134 = load i64, ptr %132, align 8, !tbaa !26
  %135 = icmp sgt i64 %134, 0
  br i1 %135, label %bucle_string_view_index.exit120, label %bucle_string_arc_length.exit119.thread

bucle_string_arc_length.exit119.thread:           ; preds = %bucle_arc_release.exit117, %bucle_string_arc_length.exit119
  %136 = phi i64 [ %134, %bucle_string_arc_length.exit119 ], [ 0, %bucle_arc_release.exit117 ]
  tail call fastcc void @string_index_error(i64 noundef 1, i64 noundef %136)
  unreachable

bucle_string_view_index.exit120:                  ; preds = %bucle_string_arc_length.exit119
  %137 = load i32, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 8), align 8, !tbaa !11
  %138 = icmp ugt i32 %137, 3
  br i1 %138, label %bucle_string_view_set_index.exit121, label %139

139:                                              ; preds = %bucle_string_view_index.exit120
  %140 = zext nneg i32 %137 to i64
  tail call fastcc void @string_index_error(i64 noundef 4, i64 noundef %140)
  unreachable

bucle_string_view_set_index.exit121:              ; preds = %bucle_string_view_index.exit120
  %141 = getelementptr inbounds nuw i8, ptr %132, i64 16
  %142 = load ptr, ptr %141, align 8, !tbaa !20
  %143 = load i8, ptr %142, align 1, !tbaa !25
  store i8 %143, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 15), align 1, !tbaa !25
  %144 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.58, ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 12)) #28
  %145 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %146 = getelementptr inbounds nuw i8, ptr %145, i64 16
  %147 = load ptr, ptr %146, align 8, !tbaa !20
  store i8 32, ptr %147, align 1
  %148 = load ptr, ptr %146, align 8, !tbaa !20
  %149 = getelementptr inbounds nuw i8, ptr %148, i64 1
  store i8 0, ptr %149, align 1, !tbaa !25
  store i64 1, ptr %145, align 8, !tbaa !26
  %150 = load ptr, ptr %146, align 8, !tbaa !20
  %151 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.58, ptr noundef %150) #28
  %152 = load i32, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 8), align 8, !tbaa !11
  %.not = icmp eq i32 %152, 0
  br i1 %.not, label %153, label %bucle_string_view_index.exit122

153:                                              ; preds = %bucle_string_view_set_index.exit121
  tail call fastcc void @string_index_error(i64 noundef 1, i64 noundef 0)
  unreachable

bucle_string_view_index.exit122:                  ; preds = %bucle_string_view_set_index.exit121
  %154 = load i8, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 12), align 4, !tbaa !25
  %155 = zext i8 %154 to i32
  %putchar.i123 = tail call i32 @putchar(i32 %155)
  %putchar.i124 = tail call i32 @putchar(i32 10)
  %hdr.i126 = getelementptr i8, ptr %145, i64 -16
  %rc.i127 = load i64, ptr %hdr.i126, align 4
  %rc1.i128 = add i64 %rc.i127, -1
  store i64 %rc1.i128, ptr %hdr.i126, align 4
  %156 = icmp eq i64 %rc1.i128, 0
  br i1 %156, label %do_free.i129, label %bucle_arc_release.exit141

do_free.i129:                                     ; preds = %bucle_string_view_index.exit122
  %tidp.i130 = getelementptr i8, ptr %145, i64 -8
  %tid.i131 = load i32, ptr %tidp.i130, align 4
  %157 = add i32 %tid.i131, -1
  %158 = icmp ult i32 %157, 63
  br i1 %158, label %lookup_desc.i133, label %skip_dtor.i132

lookup_desc.i133:                                 ; preds = %do_free.i129
  %idx.i134 = zext nneg i32 %tid.i131 to i64
  %slot.i135 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i134
  %desc.i136 = load ptr, ptr %slot.i135, align 8
  %159 = icmp eq ptr %desc.i136, null
  br i1 %159, label %skip_dtor.i132, label %read_dtor.i137

read_dtor.i137:                                   ; preds = %lookup_desc.i133
  %dtorp.i138 = getelementptr inbounds nuw i8, ptr %desc.i136, i64 16
  %dtor.i139 = load ptr, ptr %dtorp.i138, align 8
  %160 = icmp eq ptr %dtor.i139, null
  br i1 %160, label %skip_dtor.i132, label %call_dtor.i140

call_dtor.i140:                                   ; preds = %read_dtor.i137
  tail call void %dtor.i139(ptr nonnull %145)
  br label %skip_dtor.i132

skip_dtor.i132:                                   ; preds = %call_dtor.i140, %read_dtor.i137, %lookup_desc.i133, %do_free.i129
  tail call void @bucle_pool_free(ptr %hdr.i126)
  br label %bucle_arc_release.exit141

bucle_arc_release.exit141:                        ; preds = %bucle_string_view_index.exit122, %skip_dtor.i132
  %161 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 24), align 8
  %162 = add i64 %161, 1
  store i64 %162, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 24), align 8
  store i64 9, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 32), align 16
  %163 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 40), align 8
  %164 = add i64 %163, 3
  store i64 %164, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 40), align 8
  store i64 4, ptr @__bucle.src.1.i, align 8
  store i64 9, ptr @__bucle.src.1.n, align 8
  %165 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 9)
  %166 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %167 = getelementptr inbounds nuw i8, ptr %166, i64 16
  %168 = load ptr, ptr %167, align 8, !tbaa !20
  store i8 32, ptr %168, align 1
  %169 = load ptr, ptr %167, align 8, !tbaa !20
  %170 = getelementptr inbounds nuw i8, ptr %169, i64 1
  store i8 0, ptr %170, align 1, !tbaa !25
  store i64 1, ptr %166, align 8, !tbaa !26
  %171 = load ptr, ptr %167, align 8, !tbaa !20
  %172 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.58, ptr noundef %171) #28
  %173 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 24), align 8
  %174 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %173)
  %175 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %176 = getelementptr inbounds nuw i8, ptr %175, i64 16
  %177 = load ptr, ptr %176, align 8, !tbaa !20
  store i8 32, ptr %177, align 1
  %178 = load ptr, ptr %176, align 8, !tbaa !20
  %179 = getelementptr inbounds nuw i8, ptr %178, i64 1
  store i8 0, ptr %179, align 1, !tbaa !25
  store i64 1, ptr %175, align 8, !tbaa !26
  %180 = load ptr, ptr %176, align 8, !tbaa !20
  %181 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.58, ptr noundef %180) #28
  %182 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 40), align 8
  %183 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %182)
  %putchar.i143 = tail call i32 @putchar(i32 10)
  %hdr.i145 = getelementptr i8, ptr %175, i64 -16
  %rc.i146 = load i64, ptr %hdr.i145, align 8
  %rc1.i147 = add i64 %rc.i146, -1
  store i64 %rc1.i147, ptr %hdr.i145, align 8
  %184 = icmp eq i64 %rc1.i147, 0
  br i1 %184, label %do_free.i148, label %bucle_arc_release.exit160

do_free.i148:                                     ; preds = %bucle_arc_release.exit141
  %tidp.i149 = getelementptr i8, ptr %175, i64 -8
  %tid.i150 = load i32, ptr %tidp.i149, align 4
  %185 = add i32 %tid.i150, -1
  %186 = icmp ult i32 %185, 63
  br i1 %186, label %lookup_desc.i152, label %skip_dtor.i151

lookup_desc.i152:                                 ; preds = %do_free.i148
  %idx.i153 = zext nneg i32 %tid.i150 to i64
  %slot.i154 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i153
  %desc.i155 = load ptr, ptr %slot.i154, align 8
  %187 = icmp eq ptr %desc.i155, null
  br i1 %187, label %skip_dtor.i151, label %read_dtor.i156

read_dtor.i156:                                   ; preds = %lookup_desc.i152
  %dtorp.i157 = getelementptr inbounds nuw i8, ptr %desc.i155, i64 16
  %dtor.i158 = load ptr, ptr %dtorp.i157, align 8
  %188 = icmp eq ptr %dtor.i158, null
  br i1 %188, label %skip_dtor.i151, label %call_dtor.i159

call_dtor.i159:                                   ; preds = %read_dtor.i156
  tail call void %dtor.i158(ptr nonnull %175)
  br label %skip_dtor.i151

skip_dtor.i151:                                   ; preds = %call_dtor.i159, %read_dtor.i156, %lookup_desc.i152, %do_free.i148
  tail call void @bucle_pool_free(ptr %hdr.i145)
  br label %bucle_arc_release.exit160

bucle_arc_release.exit160:                        ; preds = %bucle_arc_release.exit141, %skip_dtor.i151
  %hdr.i162 = getelementptr i8, ptr %166, i64 -16
  %rc.i163 = load i64, ptr %hdr.i162, align 4
  %rc1.i164 = add i64 %rc.i163, -1
  store i64 %rc1.i164, ptr %hdr.i162, align 4
  %189 = icmp eq i64 %rc1.i164, 0
  br i1 %189, label %do_free.i165, label %bucle_arc_release.exit177

do_free.i165:                                     ; preds = %bucle_arc_release.exit160
  %tidp.i166 = getelementptr i8, ptr %166, i64 -8
  %tid.i167 = load i32, ptr %tidp.i166, align 4
  %190 = add i32 %tid.i167, -1
  %191 = icmp ult i32 %190, 63
  br i1 %191, label %lookup_desc.i169, label %skip_dtor.i168

lookup_desc.i169:                                 ; preds = %do_free.i165
  %idx.i170 = zext nneg i32 %tid.i167 to i64
  %slot.i171 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i170
  %desc.i172 = load ptr, ptr %slot.i171, align 8
  %192 = icmp eq ptr %desc.i172, null
  br i1 %192, label %skip_dtor.i168, label %read_dtor.i173

read_dtor.i173:                                   ; preds = %lookup_desc.i169
  %dtorp.i174 = getelementptr inbounds nuw i8, ptr %desc.i172, i64 16
  %dtor.i175 = load ptr, ptr %dtorp.i174, align 8
  %193 = icmp eq ptr %dtor.i175, null
  br i1 %193, label %skip_dtor.i168, label %call_dtor.i176

call_dtor.i176:                                   ; preds = %read_dtor.i173
  tail call void %dtor.i175(ptr nonnull %166)
  br label %skip_dtor.i168

skip_dtor.i168:                                   ; preds = %call_dtor.i176, %read_dtor.i173, %lookup_desc.i169, %do_free.i165
  tail call void @bucle_pool_free(ptr %hdr.i162)
  br label %bucle_arc_release.exit177

bucle_arc_release.exit177:                        ; preds = %bucle_arc_release.exit160, %skip_dtor.i168
  store i64 5, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 64), align 16
  store i64 10, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 56), align 8
  %194 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 15)
  %putchar.i178 = tail call i32 @putchar(i32 10)
  store i64 4, ptr @__bucle.src.1.a, align 16
  store i64 40, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.a, i64 24), align 8
  store i64 40, ptr @__bucle.src.1.n, align 8
  %195 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 4)
  %196 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %197 = getelementptr inbounds nuw i8, ptr %196, i64 16
  %198 = load ptr, ptr %197, align 8, !tbaa !20
  store i8 32, ptr %198, align 1
  %199 = load ptr, ptr %197, align 8, !tbaa !20
  %200 = getelementptr inbounds nuw i8, ptr %199, i64 1
  store i8 0, ptr %200, align 1, !tbaa !25
  store i64 1, ptr %196, align 8, !tbaa !26
  %201 = load ptr, ptr %197, align 8, !tbaa !20
  %202 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.58, ptr noundef %201) #28
  %203 = load i64, ptr @__bucle.src.1.n, align 8
  %204 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %203)
  %putchar.i179 = tail call i32 @putchar(i32 10)
  %hdr.i181 = getelementptr i8, ptr %196, i64 -16
  %rc.i182 = load i64, ptr %hdr.i181, align 8
  %rc1.i183 = add i64 %rc.i182, -1
  store i64 %rc1.i183, ptr %hdr.i181, align 8
  %205 = icmp eq i64 %rc1.i183, 0
  br i1 %205, label %do_free.i184, label %bucle_arc_release.exit196

do_free.i184:                                     ; preds = %bucle_arc_release.exit177
  %tidp.i185 = getelementptr i8, ptr %196, i64 -8
  %tid.i186 = load i32, ptr %tidp.i185, align 4
  %206 = add i32 %tid.i186, -1
  %207 = icmp ult i32 %206, 63
  br i1 %207, label %lookup_desc.i188, label %skip_dtor.i187

lookup_desc.i188:                                 ; preds = %do_free.i184
  %idx.i189 = zext nneg i32 %tid.i186 to i64
  %slot.i190 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i189
  %desc.i191 = load ptr, ptr %slot.i190, align 8
  %208 = icmp eq ptr %desc.i191, null
  br i1 %208, label %skip_dtor.i187, label %read_dtor.i192

read_dtor.i192:                                   ; preds = %lookup_desc.i188
  %dtorp.i193 = getelementptr inbounds nuw i8, ptr %desc.i191, i64 16
  %dtor.i194 = load ptr, ptr %dtorp.i193, align 8
  %209 = icmp eq ptr %dtor.i194, null
  br i1 %209, label %skip_dtor.i187, label %call_dtor.i195

call_dtor.i195:                                   ; preds = %read_dtor.i192
  tail call void %dtor.i194(ptr nonnull %196)
  br label %skip_dtor.i187

skip_dtor.i187:                                   ; preds = %call_dtor.i195, %read_dtor.i192, %lookup_desc.i188, %do_free.i184
  tail call void @bucle_pool_free(ptr %hdr.i181)
  br label %bucle_arc_release.exit196

bucle_arc_release.exit196:                        ; preds = %bucle_arc_release.exit177, %skip_dtor.i187
  %210 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 3)
  %211 = getelementptr inbounds nuw i8, ptr %210, i64 16
  %212 = load ptr, ptr %211, align 8, !tbaa !20
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(3) %212, ptr noundef nonnull align 1 dereferenceable(3) @.str.lit.285, i64 3, i1 false)
  %213 = load ptr, ptr %211, align 8, !tbaa !20
  %214 = getelementptr inbounds nuw i8, ptr %213, i64 3
  store i8 0, ptr %214, align 1, !tbaa !25
  store i64 3, ptr %210, align 8, !tbaa !26
  %hdr.i198 = getelementptr i8, ptr %210, i64 -16
  %rc.i199 = load i64, ptr %hdr.i198, align 8
  %215 = add i64 %rc.i199, 1
  store i64 %215, ptr %hdr.i198, align 8
  %216 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.a, i64 16), align 16
  %217 = icmp eq ptr %216, null
  br i1 %217, label %bucle_arc_release.exit216, label %do_release.i200

do_release.i200:                                  ; preds = %bucle_arc_release.exit196
  %hdr.i201 = getelementptr i8, ptr %216, i64 -16
  %rc.i202 = load i64, ptr %hdr.i201, align 4
  %rc1.i203 = add i64 %rc.i202, -1
  store i64 %rc1.i203, ptr %hdr.i201, align 4
  %218 = icmp eq i64 %rc1.i203, 0
  br i1 %218, label %do_free.i204, label %bucle_arc_release.exit216

do_free.i204:                                     ; preds = %do_release.i200
  %tidp.i205 = getelementptr i8, ptr %216, i64 -8
  %tid.i206 = load i32, ptr %tidp.i205, align 4
  %219 = add i32 %tid.i206, -1
  %220 = icmp ult i32 %219, 63
  br i1 %220, label %lookup_desc.i208, label %skip_dtor.i207

lookup_desc.i208:                                 ; preds = %do_free.i204
  %idx.i209 = zext nneg i32 %tid.i206 to i64
  %slot.i210 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i209
  %desc.i211 = load ptr, ptr %slot.i210, align 8
  %221 = icmp eq ptr %desc.i211, null
  br i1 %221, label %skip_dtor.i207, label %read_dtor.i212

read_dtor.i212:                                   ; preds = %lookup_desc.i208
  %dtorp.i213 = getelementptr inbounds nuw i8, ptr %desc.i211, i64 16
  %dtor.i214 = load ptr, ptr %dtorp.i213, align 8
  %222 = icmp eq ptr %dtor.i214, null
  br i1 %222, label %skip_dtor.i207, label %call_dtor.i215

call_dtor.i215:                                   ; preds = %read_dtor.i212
  tail call void %dtor.i214(ptr nonnull %216)
  br label %skip_dtor.i207

skip_dtor.i207:                                   ; preds = %call_dtor.i215, %read_dtor.i212, %lookup_desc.i208, %do_free.i204
  tail call void @bucle_pool_free(ptr %hdr.i201)
  br label %bucle_arc_release.exit216

bucle_arc_release.exit216:                        ; preds = %bucle_arc_release.exit196, %do_release.i200, %skip_dtor.i207
  store ptr %210, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.a, i64 16), align 16
  %rc.i219 = load i64, ptr %hdr.i198, align 4
  %rc1.i220 = add i64 %rc.i219, -1
  store i64 %rc1.i220, ptr %hdr.i198, align 4
  %223 = icmp eq i64 %rc1.i220, 0
  br i1 %223, label %do_free.i221, label %bucle_arc_release.exit233

do_free.i221:                                     ; preds = %bucle_arc_release.exit216
  %tidp.i222 = getelementptr i8, ptr %210, i64 -8
  %tid.i223 = load i32, ptr %tidp.i222, align 4
  %224 = add i32 %tid.i223, -1
  %225 = icmp ult i32 %224, 63
  br i1 %225, label %lookup_desc.i225, label %skip_dtor.i224

lookup_desc.i225:                                 ; preds = %do_free.i221
  %idx.i226 = zext nneg i32 %tid.i223 to i64
  %slot.i227 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i226
  %desc.i228 = load ptr, ptr %slot.i227, align 8
  %226 = icmp eq ptr %desc.i228, null
  br i1 %226, label %skip_dtor.i224, label %read_dtor.i229

read_dtor.i229:                                   ; preds = %lookup_desc.i225
  %dtorp.i230 = getelementptr inbounds nuw i8, ptr %desc.i228, i64 16
  %dtor.i231 = load ptr, ptr %dtorp.i230, align 8
  %227 = icmp eq ptr %dtor.i231, null
  br i1 %227, label %skip_dtor.i224, label %call_dtor.i232

call_dtor.i232:                                   ; preds = %read_dtor.i229
  tail call void %dtor.i231(ptr nonnull %210)
  br label %skip_dtor.i224

skip_dtor.i224:                                   ; preds = %call_dtor.i232, %read_dtor.i229, %lookup_desc.i225, %do_free.i221
  tail call void @bucle_pool_free(ptr %hdr.i198)
  br label %bucle_arc_release.exit233

bucle_arc_release.exit233:                        ; preds = %bucle_arc_release.exit216, %skip_dtor.i224
  %228 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.a, i64 16), align 16
  %229 = icmp eq ptr %228, null
  br i1 %229, label %bucle_string_arc_length.exit253.thread, label %bucle_arc_refcount.exit.i234

bucle_arc_refcount.exit.i234:                     ; preds = %bucle_arc_release.exit233
  %hdr.i.i235 = getelementptr i8, ptr %228, i64 -16
  %230 = load i64, ptr %hdr.i.i235, align 4
  %231 = icmp eq i64 %230, 1
  br i1 %231, label %bucle_string_arc_length.exit253, label %do_release.i.i236

do_release.i.i236:                                ; preds = %bucle_arc_refcount.exit.i234
  %232 = getelementptr inbounds nuw i8, ptr %228, i64 16
  %233 = load ptr, ptr %232, align 8, !tbaa !20
  %234 = load i64, ptr %228, align 8, !tbaa !26
  %235 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %234)
  %236 = getelementptr inbounds nuw i8, ptr %235, i64 16
  %237 = load ptr, ptr %236, align 8, !tbaa !20
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %237, ptr readonly align 1 %233, i64 %234, i1 false)
  %238 = load ptr, ptr %236, align 8, !tbaa !20
  %239 = getelementptr inbounds i8, ptr %238, i64 %234
  store i8 0, ptr %239, align 1, !tbaa !25
  store i64 %234, ptr %235, align 8, !tbaa !26
  %rc.i.i237 = load i64, ptr %hdr.i.i235, align 8
  %rc1.i.i238 = add i64 %rc.i.i237, -1
  store i64 %rc1.i.i238, ptr %hdr.i.i235, align 8
  %240 = icmp eq i64 %rc1.i.i238, 0
  br i1 %240, label %do_free.i.i239, label %bucle_string_arc_length.exit253

do_free.i.i239:                                   ; preds = %do_release.i.i236
  %tidp.i.i240 = getelementptr i8, ptr %228, i64 -8
  %tid.i.i241 = load i32, ptr %tidp.i.i240, align 4
  %241 = add i32 %tid.i.i241, -1
  %242 = icmp ult i32 %241, 63
  br i1 %242, label %lookup_desc.i.i243, label %skip_dtor.i.i242

lookup_desc.i.i243:                               ; preds = %do_free.i.i239
  %idx.i.i244 = zext nneg i32 %tid.i.i241 to i64
  %slot.i.i245 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i244
  %desc.i.i246 = load ptr, ptr %slot.i.i245, align 8
  %243 = icmp eq ptr %desc.i.i246, null
  br i1 %243, label %skip_dtor.i.i242, label %read_dtor.i.i247

read_dtor.i.i247:                                 ; preds = %lookup_desc.i.i243
  %dtorp.i.i248 = getelementptr inbounds nuw i8, ptr %desc.i.i246, i64 16
  %dtor.i.i249 = load ptr, ptr %dtorp.i.i248, align 8
  %244 = icmp eq ptr %dtor.i.i249, null
  br i1 %244, label %skip_dtor.i.i242, label %call_dtor.i.i250

call_dtor.i.i250:                                 ; preds = %read_dtor.i.i247
  tail call void %dtor.i.i249(ptr nonnull %228) #28
  br label %skip_dtor.i.i242

skip_dtor.i.i242:                                 ; preds = %call_dtor.i.i250, %read_dtor.i.i247, %lookup_desc.i.i243, %do_free.i.i239
  tail call void @bucle_pool_free(ptr %hdr.i.i235)
  br label %bucle_string_arc_length.exit253

bucle_string_arc_length.exit253:                  ; preds = %skip_dtor.i.i242, %do_release.i.i236, %bucle_arc_refcount.exit.i234
  %.ph437 = phi ptr [ %235, %skip_dtor.i.i242 ], [ %235, %do_release.i.i236 ], [ %228, %bucle_arc_refcount.exit.i234 ]
  store ptr %.ph437, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.a, i64 16), align 16
  %245 = load i64, ptr %.ph437, align 8, !tbaa !26
  %246 = icmp sgt i64 %245, 0
  br i1 %246, label %bucle_string_view_set_index.exit254, label %bucle_string_arc_length.exit253.thread

bucle_string_arc_length.exit253.thread:           ; preds = %bucle_arc_release.exit233, %bucle_string_arc_length.exit253
  %247 = phi i64 [ %245, %bucle_string_arc_length.exit253 ], [ 0, %bucle_arc_release.exit233 ]
  tail call fastcc void @string_index_error(i64 noundef 1, i64 noundef %247)
  unreachable

bucle_string_view_set_index.exit254:              ; preds = %bucle_string_arc_length.exit253
  %248 = getelementptr inbounds nuw i8, ptr %.ph437, i64 16
  %249 = load ptr, ptr %248, align 8, !tbaa !20
  store i8 84, ptr %249, align 1, !tbaa !25
  %250 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.a, i64 16), align 16
  %251 = icmp eq ptr %250, null
  br i1 %251, label %bucle_arc_retain.exit258, label %do_retain.i255

do_retain.i255:                                   ; preds = %bucle_string_view_set_index.exit254
  %hdr.i256 = getelementptr i8, ptr %250, i64 -16
  %rc.i257 = load i64, ptr %hdr.i256, align 4
  %252 = add i64 %rc.i257, 1
  store i64 %252, ptr %hdr.i256, align 4
  br label %bucle_arc_retain.exit258

bucle_arc_retain.exit258:                         ; preds = %bucle_string_view_set_index.exit254, %do_retain.i255
  %253 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.a, i64 32), align 16
  %254 = icmp eq ptr %253, null
  br i1 %254, label %bucle_arc_release.exit275, label %do_release.i259

do_release.i259:                                  ; preds = %bucle_arc_retain.exit258
  %hdr.i260 = getelementptr i8, ptr %253, i64 -16
  %rc.i261 = load i64, ptr %hdr.i260, align 4
  %rc1.i262 = add i64 %rc.i261, -1
  store i64 %rc1.i262, ptr %hdr.i260, align 4
  %255 = icmp eq i64 %rc1.i262, 0
  br i1 %255, label %do_free.i263, label %bucle_arc_release.exit275

do_free.i263:                                     ; preds = %do_release.i259
  %tidp.i264 = getelementptr i8, ptr %253, i64 -8
  %tid.i265 = load i32, ptr %tidp.i264, align 4
  %256 = add i32 %tid.i265, -1
  %257 = icmp ult i32 %256, 63
  br i1 %257, label %lookup_desc.i267, label %skip_dtor.i266

lookup_desc.i267:                                 ; preds = %do_free.i263
  %idx.i268 = zext nneg i32 %tid.i265 to i64
  %slot.i269 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i268
  %desc.i270 = load ptr, ptr %slot.i269, align 8
  %258 = icmp eq ptr %desc.i270, null
  br i1 %258, label %skip_dtor.i266, label %read_dtor.i271

read_dtor.i271:                                   ; preds = %lookup_desc.i267
  %dtorp.i272 = getelementptr inbounds nuw i8, ptr %desc.i270, i64 16
  %dtor.i273 = load ptr, ptr %dtorp.i272, align 8
  %259 = icmp eq ptr %dtor.i273, null
  br i1 %259, label %skip_dtor.i266, label %call_dtor.i274

call_dtor.i274:                                   ; preds = %read_dtor.i271
  tail call void %dtor.i273(ptr nonnull %253)
  br label %skip_dtor.i266

skip_dtor.i266:                                   ; preds = %call_dtor.i274, %read_dtor.i271, %lookup_desc.i267, %do_free.i263
  tail call void @bucle_pool_free(ptr %hdr.i260)
  br label %bucle_arc_release.exit275

bucle_arc_release.exit275:                        ; preds = %bucle_arc_retain.exit258, %do_release.i259, %skip_dtor.i266
  store ptr %250, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.a, i64 32), align 16
  %260 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.a, i64 16), align 16
  %261 = icmp eq ptr %260, null
  br i1 %261, label %write_cstr.exit276, label %262

262:                                              ; preds = %bucle_arc_release.exit275
  %263 = getelementptr inbounds nuw i8, ptr %260, i64 16
  %264 = load ptr, ptr %263, align 8, !tbaa !20
  br label %write_cstr.exit276

write_cstr.exit276:                               ; preds = %bucle_arc_release.exit275, %262
  %265 = phi ptr [ %264, %262 ], [ @kPascalEmptyStringData, %bucle_arc_release.exit275 ]
  %266 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.58, ptr noundef %265) #28
  %267 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %268 = getelementptr inbounds nuw i8, ptr %267, i64 16
  %269 = load ptr, ptr %268, align 8, !tbaa !20
  store i8 32, ptr %269, align 1
  %270 = load ptr, ptr %268, align 8, !tbaa !20
  %271 = getelementptr inbounds nuw i8, ptr %270, i64 1
  store i8 0, ptr %271, align 1, !tbaa !25
  store i64 1, ptr %267, align 8, !tbaa !26
  %272 = load ptr, ptr %268, align 8, !tbaa !20
  %273 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.58, ptr noundef %272) #28
  %274 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.a, i64 16), align 16
  %275 = icmp eq ptr %274, null
  br i1 %275, label %bucle_string_arc_length.exit278.thread, label %bucle_string_arc_length.exit278

bucle_string_arc_length.exit278:                  ; preds = %write_cstr.exit276
  %276 = load i64, ptr %274, align 8, !tbaa !26
  %277 = icmp sgt i64 %276, 2
  br i1 %277, label %bucle_string_view_index.exit279, label %bucle_string_arc_length.exit278.thread

bucle_string_arc_length.exit278.thread:           ; preds = %write_cstr.exit276, %bucle_string_arc_length.exit278
  %278 = phi i64 [ %276, %bucle_string_arc_length.exit278 ], [ 0, %write_cstr.exit276 ]
  tail call fastcc void @string_index_error(i64 noundef 3, i64 noundef %278)
  unreachable

bucle_string_view_index.exit279:                  ; preds = %bucle_string_arc_length.exit278
  %279 = getelementptr inbounds nuw i8, ptr %274, i64 16
  %280 = load ptr, ptr %279, align 8, !tbaa !20
  %281 = getelementptr inbounds nuw i8, ptr %280, i64 2
  %282 = load i8, ptr %281, align 1, !tbaa !25
  %283 = zext i8 %282 to i32
  %putchar.i280 = tail call i32 @putchar(i32 %283)
  %284 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %285 = getelementptr inbounds nuw i8, ptr %284, i64 16
  %286 = load ptr, ptr %285, align 8, !tbaa !20
  store i8 32, ptr %286, align 1
  %287 = load ptr, ptr %285, align 8, !tbaa !20
  %288 = getelementptr inbounds nuw i8, ptr %287, i64 1
  store i8 0, ptr %288, align 1, !tbaa !25
  store i64 1, ptr %284, align 8, !tbaa !26
  %289 = load ptr, ptr %285, align 8, !tbaa !20
  %290 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.58, ptr noundef %289) #28
  %291 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.a, i64 32), align 16
  %292 = icmp eq ptr %291, null
  br i1 %292, label %write_cstr.exit281, label %293

293:                                              ; preds = %bucle_string_view_index.exit279
  %294 = getelementptr inbounds nuw i8, ptr %291, i64 16
  %295 = load ptr, ptr %294, align 8, !tbaa !20
  br label %write_cstr.exit281

write_cstr.exit281:                               ; preds = %bucle_string_view_index.exit279, %293
  %296 = phi ptr [ %295, %293 ], [ @kPascalEmptyStringData, %bucle_string_view_index.exit279 ]
  %297 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.58, ptr noundef %296) #28
  %putchar.i282 = tail call i32 @putchar(i32 10)
  %hdr.i284 = getelementptr i8, ptr %284, i64 -16
  %rc.i285 = load i64, ptr %hdr.i284, align 4
  %rc1.i286 = add i64 %rc.i285, -1
  store i64 %rc1.i286, ptr %hdr.i284, align 4
  %298 = icmp eq i64 %rc1.i286, 0
  br i1 %298, label %do_free.i287, label %bucle_arc_release.exit299

do_free.i287:                                     ; preds = %write_cstr.exit281
  %tidp.i288 = getelementptr i8, ptr %284, i64 -8
  %tid.i289 = load i32, ptr %tidp.i288, align 4
  %299 = add i32 %tid.i289, -1
  %300 = icmp ult i32 %299, 63
  br i1 %300, label %lookup_desc.i291, label %skip_dtor.i290

lookup_desc.i291:                                 ; preds = %do_free.i287
  %idx.i292 = zext nneg i32 %tid.i289 to i64
  %slot.i293 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i292
  %desc.i294 = load ptr, ptr %slot.i293, align 8
  %301 = icmp eq ptr %desc.i294, null
  br i1 %301, label %skip_dtor.i290, label %read_dtor.i295

read_dtor.i295:                                   ; preds = %lookup_desc.i291
  %dtorp.i296 = getelementptr inbounds nuw i8, ptr %desc.i294, i64 16
  %dtor.i297 = load ptr, ptr %dtorp.i296, align 8
  %302 = icmp eq ptr %dtor.i297, null
  br i1 %302, label %skip_dtor.i290, label %call_dtor.i298

call_dtor.i298:                                   ; preds = %read_dtor.i295
  tail call void %dtor.i297(ptr nonnull %284)
  br label %skip_dtor.i290

skip_dtor.i290:                                   ; preds = %call_dtor.i298, %read_dtor.i295, %lookup_desc.i291, %do_free.i287
  tail call void @bucle_pool_free(ptr %hdr.i284)
  br label %bucle_arc_release.exit299

bucle_arc_release.exit299:                        ; preds = %write_cstr.exit281, %skip_dtor.i290
  %hdr.i301 = getelementptr i8, ptr %267, i64 -16
  %rc.i302 = load i64, ptr %hdr.i301, align 4
  %rc1.i303 = add i64 %rc.i302, -1
  store i64 %rc1.i303, ptr %hdr.i301, align 4
  %303 = icmp eq i64 %rc1.i303, 0
  br i1 %303, label %do_free.i304, label %bucle_arc_release.exit316

do_free.i304:                                     ; preds = %bucle_arc_release.exit299
  %tidp.i305 = getelementptr i8, ptr %267, i64 -8
  %tid.i306 = load i32, ptr %tidp.i305, align 4
  %304 = add i32 %tid.i306, -1
  %305 = icmp ult i32 %304, 63
  br i1 %305, label %lookup_desc.i308, label %skip_dtor.i307

lookup_desc.i308:                                 ; preds = %do_free.i304
  %idx.i309 = zext nneg i32 %tid.i306 to i64
  %slot.i310 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i309
  %desc.i311 = load ptr, ptr %slot.i310, align 8
  %306 = icmp eq ptr %desc.i311, null
  br i1 %306, label %skip_dtor.i307, label %read_dtor.i312

read_dtor.i312:                                   ; preds = %lookup_desc.i308
  %dtorp.i313 = getelementptr inbounds nuw i8, ptr %desc.i311, i64 16
  %dtor.i314 = load ptr, ptr %dtorp.i313, align 8
  %307 = icmp eq ptr %dtor.i314, null
  br i1 %307, label %skip_dtor.i307, label %call_dtor.i315

call_dtor.i315:                                   ; preds = %read_dtor.i312
  tail call void %dtor.i314(ptr nonnull %267)
  br label %skip_dtor.i307

skip_dtor.i307:                                   ; preds = %call_dtor.i315, %read_dtor.i312, %lookup_desc.i308, %do_free.i304
  tail call void @bucle_pool_free(ptr %hdr.i301)
  br label %bucle_arc_release.exit316

bucle_arc_release.exit316:                        ; preds = %bucle_arc_release.exit299, %skip_dtor.i307
  %308 = tail call dereferenceable_or_null(32) ptr @bucle_pool_malloc(i64 32)
  %309 = icmp eq ptr %308, null
  br i1 %309, label %oom.err4, label %oom.ok5

oom.err4:                                         ; preds = %bucle_arc_release.exit316
  tail call void @bucle_rt_out_of_memory(ptr nonnull @.str.lit.410)
  unreachable

oom.ok5:                                          ; preds = %bucle_arc_release.exit316
  store ptr %308, ptr @__bucle.src.1.p, align 8
  %310 = getelementptr inbounds nuw i8, ptr %308, i64 16
  store i64 9, ptr %310, align 4
  %311 = getelementptr inbounds nuw i8, ptr %308, i64 24
  store i64 10, ptr %311, align 4
  %312 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 9)
  %313 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %314 = getelementptr inbounds nuw i8, ptr %313, i64 16
  %315 = load ptr, ptr %314, align 8, !tbaa !20
  store i8 32, ptr %315, align 1
  %316 = load ptr, ptr %314, align 8, !tbaa !20
  %317 = getelementptr inbounds nuw i8, ptr %316, i64 1
  store i8 0, ptr %317, align 1, !tbaa !25
  store i64 1, ptr %313, align 8, !tbaa !26
  %318 = load ptr, ptr %314, align 8, !tbaa !20
  %319 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.58, ptr noundef %318) #28
  %320 = load ptr, ptr @__bucle.src.1.p, align 8
  %321 = getelementptr inbounds nuw i8, ptr %320, i64 24
  %322 = load i64, ptr %321, align 4
  %323 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %322)
  %putchar.i317 = tail call i32 @putchar(i32 10)
  %hdr.i319 = getelementptr i8, ptr %313, i64 -16
  %rc.i320 = load i64, ptr %hdr.i319, align 8
  %rc1.i321 = add i64 %rc.i320, -1
  store i64 %rc1.i321, ptr %hdr.i319, align 8
  %324 = icmp eq i64 %rc1.i321, 0
  br i1 %324, label %do_free.i322, label %bucle_arc_release.exit334

do_free.i322:                                     ; preds = %oom.ok5
  %tidp.i323 = getelementptr i8, ptr %313, i64 -8
  %tid.i324 = load i32, ptr %tidp.i323, align 4
  %325 = add i32 %tid.i324, -1
  %326 = icmp ult i32 %325, 63
  br i1 %326, label %lookup_desc.i326, label %skip_dtor.i325

lookup_desc.i326:                                 ; preds = %do_free.i322
  %idx.i327 = zext nneg i32 %tid.i324 to i64
  %slot.i328 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i327
  %desc.i329 = load ptr, ptr %slot.i328, align 8
  %327 = icmp eq ptr %desc.i329, null
  br i1 %327, label %skip_dtor.i325, label %read_dtor.i330

read_dtor.i330:                                   ; preds = %lookup_desc.i326
  %dtorp.i331 = getelementptr inbounds nuw i8, ptr %desc.i329, i64 16
  %dtor.i332 = load ptr, ptr %dtorp.i331, align 8
  %328 = icmp eq ptr %dtor.i332, null
  br i1 %328, label %skip_dtor.i325, label %call_dtor.i333

call_dtor.i333:                                   ; preds = %read_dtor.i330
  tail call void %dtor.i332(ptr nonnull %313)
  br label %skip_dtor.i325

skip_dtor.i325:                                   ; preds = %call_dtor.i333, %read_dtor.i330, %lookup_desc.i326, %do_free.i322
  tail call void @bucle_pool_free(ptr %hdr.i319)
  br label %bucle_arc_release.exit334

bucle_arc_release.exit334:                        ; preds = %oom.ok5, %skip_dtor.i325
  %329 = load ptr, ptr @__bucle.src.1.p, align 8
  tail call void @bucle_pool_free(ptr %329)
  %330 = load ptr, ptr @__bucle.src.1.r, align 16
  %331 = icmp eq ptr %330, null
  br i1 %331, label %bucle_arc_release.exit351, label %do_release.i335

do_release.i335:                                  ; preds = %bucle_arc_release.exit334
  %hdr.i336 = getelementptr i8, ptr %330, i64 -16
  %rc.i337 = load i64, ptr %hdr.i336, align 4
  %rc1.i338 = add i64 %rc.i337, -1
  store i64 %rc1.i338, ptr %hdr.i336, align 4
  %332 = icmp eq i64 %rc1.i338, 0
  br i1 %332, label %do_free.i339, label %bucle_arc_release.exit351

do_free.i339:                                     ; preds = %do_release.i335
  %tidp.i340 = getelementptr i8, ptr %330, i64 -8
  %tid.i341 = load i32, ptr %tidp.i340, align 4
  %333 = add i32 %tid.i341, -1
  %334 = icmp ult i32 %333, 63
  br i1 %334, label %lookup_desc.i343, label %skip_dtor.i342

lookup_desc.i343:                                 ; preds = %do_free.i339
  %idx.i344 = zext nneg i32 %tid.i341 to i64
  %slot.i345 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i344
  %desc.i346 = load ptr, ptr %slot.i345, align 8
  %335 = icmp eq ptr %desc.i346, null
  br i1 %335, label %skip_dtor.i342, label %read_dtor.i347

read_dtor.i347:                                   ; preds = %lookup_desc.i343
  %dtorp.i348 = getelementptr inbounds nuw i8, ptr %desc.i346, i64 16
  %dtor.i349 = load ptr, ptr %dtorp.i348, align 8
  %336 = icmp eq ptr %dtor.i349, null
  br i1 %336, label %skip_dtor.i342, label %call_dtor.i350

call_dtor.i350:                                   ; preds = %read_dtor.i347
  tail call void %dtor.i349(ptr nonnull %330)
  br label %skip_dtor.i342

skip_dtor.i342:                                   ; preds = %call_dtor.i350, %read_dtor.i347, %lookup_desc.i343, %do_free.i339
  tail call void @bucle_pool_free(ptr %hdr.i336)
  br label %bucle_arc_release.exit351

bucle_arc_release.exit351:                        ; preds = %bucle_arc_release.exit334, %do_release.i335, %skip_dtor.i342
  %337 = load ptr, ptr @__bucle.src.1.s, align 16
  %338 = icmp eq ptr %337, null
  br i1 %338, label %bucle_arc_release.exit368, label %do_release.i352

do_release.i352:                                  ; preds = %bucle_arc_release.exit351
  %hdr.i353 = getelementptr i8, ptr %337, i64 -16
  %rc.i354 = load i64, ptr %hdr.i353, align 4
  %rc1.i355 = add i64 %rc.i354, -1
  store i64 %rc1.i355, ptr %hdr.i353, align 4
  %339 = icmp eq i64 %rc1.i355, 0
  br i1 %339, label %do_free.i356, label %bucle_arc_release.exit368

do_free.i356:                                     ; preds = %do_release.i352
  %tidp.i357 = getelementptr i8, ptr %337, i64 -8
  %tid.i358 = load i32, ptr %tidp.i357, align 4
  %340 = add i32 %tid.i358, -1
  %341 = icmp ult i32 %340, 63
  br i1 %341, label %lookup_desc.i360, label %skip_dtor.i359

lookup_desc.i360:                                 ; preds = %do_free.i356
  %idx.i361 = zext nneg i32 %tid.i358 to i64
  %slot.i362 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i361
  %desc.i363 = load ptr, ptr %slot.i362, align 8
  %342 = icmp eq ptr %desc.i363, null
  br i1 %342, label %skip_dtor.i359, label %read_dtor.i364

read_dtor.i364:                                   ; preds = %lookup_desc.i360
  %dtorp.i365 = getelementptr inbounds nuw i8, ptr %desc.i363, i64 16
  %dtor.i366 = load ptr, ptr %dtorp.i365, align 8
  %343 = icmp eq ptr %dtor.i366, null
  br i1 %343, label %skip_dtor.i359, label %call_dtor.i367

call_dtor.i367:                                   ; preds = %read_dtor.i364
  tail call void %dtor.i366(ptr nonnull %337)
  br label %skip_dtor.i359

skip_dtor.i359:                                   ; preds = %call_dtor.i367, %read_dtor.i364, %lookup_desc.i360, %do_free.i356
  tail call void @bucle_pool_free(ptr %hdr.i353)
  br label %bucle_arc_release.exit368

bucle_arc_release.exit368:                        ; preds = %bucle_arc_release.exit351, %do_release.i352, %skip_dtor.i359
  %344 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.a, i64 8), align 8
  %345 = icmp eq ptr %344, null
  br i1 %345, label %bucle_arc_release.exit385, label %do_release.i369

do_release.i369:                                  ; preds = %bucle_arc_release.exit368
  %hdr.i370 = getelementptr i8, ptr %344, i64 -16
  %rc.i371 = load i64, ptr %hdr.i370, align 4
  %rc1.i372 = add i64 %rc.i371, -1
  store i64 %rc1.i372, ptr %hdr.i370, align 4
  %346 = icmp eq i64 %rc1.i372, 0
  br i1 %346, label %do_free.i373, label %bucle_arc_release.exit385

do_free.i373:                                     ; preds = %do_release.i369
  %tidp.i374 = getelementptr i8, ptr %344, i64 -8
  %tid.i375 = load i32, ptr %tidp.i374, align 4
  %347 = add i32 %tid.i375, -1
  %348 = icmp ult i32 %347, 63
  br i1 %348, label %lookup_desc.i377, label %skip_dtor.i376

lookup_desc.i377:                                 ; preds = %do_free.i373
  %idx.i378 = zext nneg i32 %tid.i375 to i64
  %slot.i379 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i378
  %desc.i380 = load ptr, ptr %slot.i379, align 8
  %349 = icmp eq ptr %desc.i380, null
  br i1 %349, label %skip_dtor.i376, label %read_dtor.i381

read_dtor.i381:                                   ; preds = %lookup_desc.i377
  %dtorp.i382 = getelementptr inbounds nuw i8, ptr %desc.i380, i64 16
  %dtor.i383 = load ptr, ptr %dtorp.i382, align 8
  %350 = icmp eq ptr %dtor.i383, null
  br i1 %350, label %skip_dtor.i376, label %call_dtor.i384

call_dtor.i384:                                   ; preds = %read_dtor.i381
  tail call void %dtor.i383(ptr nonnull %344)
  br label %skip_dtor.i376

skip_dtor.i376:                                   ; preds = %call_dtor.i384, %read_dtor.i381, %lookup_desc.i377, %do_free.i373
  tail call void @bucle_pool_free(ptr %hdr.i370)
  br label %bucle_arc_release.exit385

bucle_arc_release.exit385:                        ; preds = %bucle_arc_release.exit368, %do_release.i369, %skip_dtor.i376
  %351 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.a, i64 16), align 16
  %352 = icmp eq ptr %351, null
  br i1 %352, label %bucle_arc_release.exit402, label %do_release.i386

do_release.i386:                                  ; preds = %bucle_arc_release.exit385
  %hdr.i387 = getelementptr i8, ptr %351, i64 -16
  %rc.i388 = load i64, ptr %hdr.i387, align 4
  %rc1.i389 = add i64 %rc.i388, -1
  store i64 %rc1.i389, ptr %hdr.i387, align 4
  %353 = icmp eq i64 %rc1.i389, 0
  br i1 %353, label %do_free.i390, label %bucle_arc_release.exit402

do_free.i390:                                     ; preds = %do_release.i386
  %tidp.i391 = getelementptr i8, ptr %351, i64 -8
  %tid.i392 = load i32, ptr %tidp.i391, align 4
  %354 = add i32 %tid.i392, -1
  %355 = icmp ult i32 %354, 63
  br i1 %355, label %lookup_desc.i394, label %skip_dtor.i393

lookup_desc.i394:                                 ; preds = %do_free.i390
  %idx.i395 = zext nneg i32 %tid.i392 to i64
  %slot.i396 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i395
  %desc.i397 = load ptr, ptr %slot.i396, align 8
  %356 = icmp eq ptr %desc.i397, null
  br i1 %356, label %skip_dtor.i393, label %read_dtor.i398

read_dtor.i398:                                   ; preds = %lookup_desc.i394
  %dtorp.i399 = getelementptr inbounds nuw i8, ptr %desc.i397, i64 16
  %dtor.i400 = load ptr, ptr %dtorp.i399, align 8
  %357 = icmp eq ptr %dtor.i400, null
  br i1 %357, label %skip_dtor.i393, label %call_dtor.i401

call_dtor.i401:                                   ; preds = %read_dtor.i398
  tail call void %dtor.i400(ptr nonnull %351)
  br label %skip_dtor.i393

skip_dtor.i393:                                   ; preds = %call_dtor.i401, %read_dtor.i398, %lookup_desc.i394, %do_free.i390
  tail call void @bucle_pool_free(ptr %hdr.i387)
  br label %bucle_arc_release.exit402

bucle_arc_release.exit402:                        ; preds = %bucle_arc_release.exit385, %do_release.i386, %skip_dtor.i393
  %358 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.a, i64 32), align 16
  %359 = icmp eq ptr %358, null
  br i1 %359, label %bucle_arc_release.exit419, label %do_release.i403

do_release.i403:                                  ; preds = %bucle_arc_release.exit402
  %hdr.i404 = getelementptr i8, ptr %358, i64 -16
  %rc.i405 = load i64, ptr %hdr.i404, align 4
  %rc1.i406 = add i64 %rc.i405, -1
  store i64 %rc1.i406, ptr %hdr.i404, align 4
  %360 = icmp eq i64 %rc1.i406, 0
  br i1 %360, label %do_free.i407, label %bucle_arc_release.exit419

do_free.i407:                                     ; preds = %do_release.i403
  %tidp.i408 = getelementptr i8, ptr %358, i64 -8
  %tid.i409 = load i32, ptr %tidp.i408, align 4
  %361 = add i32 %tid.i409, -1
  %362 = icmp ult i32 %361, 63
  br i1 %362, label %lookup_desc.i411, label %skip_dtor.i410

lookup_desc.i411:                                 ; preds = %do_free.i407
  %idx.i412 = zext nneg i32 %tid.i409 to i64
  %slot.i413 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i412
  %desc.i414 = load ptr, ptr %slot.i413, align 8
  %363 = icmp eq ptr %desc.i414, null
  br i1 %363, label %skip_dtor.i410, label %read_dtor.i415

read_dtor.i415:                                   ; preds = %lookup_desc.i411
  %dtorp.i416 = getelementptr inbounds nuw i8, ptr %desc.i414, i64 16
  %dtor.i417 = load ptr, ptr %dtorp.i416, align 8
  %364 = icmp eq ptr %dtor.i417, null
  br i1 %364, label %skip_dtor.i410, label %call_dtor.i418

call_dtor.i418:                                   ; preds = %read_dtor.i415
  tail call void %dtor.i417(ptr nonnull %358)
  br label %skip_dtor.i410

skip_dtor.i410:                                   ; preds = %call_dtor.i418, %read_dtor.i415, %lookup_desc.i411, %do_free.i407
  tail call void @bucle_pool_free(ptr %hdr.i404)
  br label %bucle_arc_release.exit419

bucle_arc_release.exit419:                        ; preds = %bucle_arc_release.exit402, %do_release.i403, %skip_dtor.i410
  %365 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.a, i64 40), align 8
  %366 = icmp eq ptr %365, null
  br i1 %366, label %bucle_arc_release.exit436, label %do_release.i420

do_release.i420:                                  ; preds = %bucle_arc_release.exit419
  %hdr.i421 = getelementptr i8, ptr %365, i64 -16
  %rc.i422 = load i64, ptr %hdr.i421, align 4
  %rc1.i423 = add i64 %rc.i422, -1
  store i64 %rc1.i423, ptr %hdr.i421, align 4
  %367 = icmp eq i64 %rc1.i423, 0
  br i1 %367, label %do_free.i424, label %bucle_arc_release.exit436

do_free.i424:                                     ; preds = %do_release.i420
  %tidp.i425 = getelementptr i8, ptr %365, i64 -8
  %tid.i426 = load i32, ptr %tidp.i425, align 4
  %368 = add i32 %tid.i426, -1
  %369 = icmp ult i32 %368, 63
  br i1 %369, label %lookup_desc.i428, label %skip_dtor.i427

lookup_desc.i428:                                 ; preds = %do_free.i424
  %idx.i429 = zext nneg i32 %tid.i426 to i64
  %slot.i430 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i429
  %desc.i431 = load ptr, ptr %slot.i430, align 8
  %370 = icmp eq ptr %desc.i431, null
  br i1 %370, label %skip_dtor.i427, label %read_dtor.i432

read_dtor.i432:                                   ; preds = %lookup_desc.i428
  %dtorp.i433 = getelementptr inbounds nuw i8, ptr %desc.i431, i64 16
  %dtor.i434 = load ptr, ptr %dtorp.i433, align 8
  %371 = icmp eq ptr %dtor.i434, null
  br i1 %371, label %skip_dtor.i427, label %call_dtor.i435

call_dtor.i435:                                   ; preds = %read_dtor.i432
  tail call void %dtor.i434(ptr nonnull %365)
  br label %skip_dtor.i427

skip_dtor.i427:                                   ; preds = %call_dtor.i435, %read_dtor.i432, %lookup_desc.i428, %do_free.i424
  tail call void @bucle_pool_free(ptr %hdr.i421)
  br label %bucle_arc_release.exit436

bucle_arc_release.exit436:                        ; preds = %bucle_arc_release.exit419, %do_release.i420, %skip_dtor.i427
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

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #3

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #4

; Function Attrs: mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite)
declare void @free(ptr allocptr noundef captures(none)) local_unnamed_addr #5

; Function Attrs: mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define internal void @pascal_string_arc_destructor(ptr noundef readonly captures(address) %0) #6 {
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

; Function Attrs: nofree nounwind uwtable
define dso_local void @pascal_strings_init() local_unnamed_addr #7 {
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
  store i64 0, ptr %payload.i, align 8, !tbaa !26
  %24 = add nsw i64 %14, -41
  %25 = getelementptr i8, ptr %hdr.i, i64 24
  store i64 %24, ptr %25, align 8, !tbaa !27
  %26 = getelementptr i8, ptr %hdr.i, i64 40
  %27 = getelementptr i8, ptr %hdr.i, i64 32
  store ptr %26, ptr %27, align 8, !tbaa !20
  store i8 0, ptr %26, align 8, !tbaa !25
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
  %5 = load ptr, ptr %4, align 8, !tbaa !20
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %5, ptr align 1 %0, i64 %1, i1 false)
  %6 = load ptr, ptr %4, align 8, !tbaa !20
  %7 = getelementptr inbounds i8, ptr %6, i64 %1
  store i8 0, ptr %7, align 1, !tbaa !25
  store i64 %1, ptr %3, align 8, !tbaa !26
  ret ptr %3
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local ptr @bucle_string_arc_data(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #10 {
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
define dso_local i64 @bucle_string_arc_length(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #10 {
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
define dso_local noundef ptr @bucle_string_arc_length_address(ptr noundef readnone returned captures(ret: address, provenance) %0) local_unnamed_addr #11 {
  ret ptr %0
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @bucle_string_arc_capacity(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #10 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %6, label %3

3:                                                ; preds = %1
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %5 = load i64, ptr %4, align 8, !tbaa !27
  br label %6

6:                                                ; preds = %1, %3
  %7 = phi i64 [ %5, %3 ], [ 0, %1 ]
  ret i64 %7
}

; Function Attrs: nofree nounwind uwtable
define dso_local noundef nonnull ptr @bucle_string_arc_from_bytes(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #9 {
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
define dso_local void @bucle_string_arc_reserve(ptr noundef captures(address) %0, i64 noundef %1) local_unnamed_addr #12 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load i64, ptr %3, align 8, !tbaa !27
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
  %13 = load ptr, ptr %12, align 8, !tbaa !20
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
  %21 = load ptr, ptr %12, align 8, !tbaa !20
  %22 = load i64, ptr %0, align 8, !tbaa !26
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
  store ptr %29, ptr %12, align 8, !tbaa !20
  %30 = or i64 %1, 15
  store i64 %30, ptr %3, align 8, !tbaa !27
  br label %31

31:                                               ; preds = %2, %28
  ret void
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umax.i64(i64, i64) #13

; Function Attrs: mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @realloc(ptr allocptr noundef captures(none), i64 noundef) local_unnamed_addr #14

; Function Attrs: nofree nounwind uwtable
define dso_local void @write_cstr(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #9 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %6, label %3

3:                                                ; preds = %1
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %5 = load ptr, ptr %4, align 8, !tbaa !20
  br label %6

6:                                                ; preds = %1, %3
  %7 = phi ptr [ %5, %3 ], [ @kPascalEmptyStringData, %1 ]
  %8 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.58, ptr noundef %7) #28
  ret void
}

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #15

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local nonnull ptr @bucle_fixed_string_data(ptr noundef readnone captures(ret: address, provenance) %0) local_unnamed_addr #11 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 4
  ret ptr %2
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i64 0, 4294967296) i64 @bucle_fixed_string_length(ptr noundef readonly captures(none) %0) local_unnamed_addr #10 {
  %2 = load i32, ptr %0, align 4, !tbaa !11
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
  store i32 %10, ptr %0, align 4, !tbaa !11
  ret void
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define internal fastcc void @bucle_fixed_string_capacity_error(i64 noundef %0, i64 noundef %1) unnamed_addr #16 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.58, ptr noundef nonnull @.str.3) #28
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %0) #28
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.58, ptr noundef nonnull @.str.4) #28
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %1) #28
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.67)
  tail call void @exit(i32 noundef 1) #31
  unreachable
}

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #17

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
define dso_local range(i64 0, 256) i64 @bucle_string_view_index(ptr noundef readonly captures(none) %0, i64 noundef %1, i64 noundef %2, i64 noundef %3) local_unnamed_addr #9 {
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
define internal fastcc void @string_index_error(i64 noundef %0, i64 noundef %1) unnamed_addr #16 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.58, ptr noundef nonnull @.str.6) #28
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %0) #28
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.58, ptr noundef nonnull @.str.7) #28
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %1) #28
  %putchar = tail call i32 @putchar(i32 10)
  tail call void @exit(i32 noundef 1) #31
  unreachable
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @bucle_string_view_set_index(ptr noundef writeonly captures(none) %0, i64 noundef %1, i64 noundef %2, i64 noundef %3, i64 noundef %4) local_unnamed_addr #9 {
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
define dso_local void @bucle_fixed_string_print(ptr noundef %0) local_unnamed_addr #9 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 4
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.58, ptr noundef nonnull %2) #28
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local range(i64 0, -1) i64 @bucle_array_index(i64 noundef %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #9 {
  %4 = sub i64 %0, %1
  %5 = icmp ult i64 %4, %2
  br i1 %5, label %7, label %6

6:                                                ; preds = %3
  tail call fastcc void @array_index_error(i64 noundef %0, i64 noundef %1, i64 noundef %2)
  unreachable

7:                                                ; preds = %3
  ret i64 %4
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define internal fastcc void @array_index_error(i64 noundef %0, i64 noundef %1, i64 noundef %2) unnamed_addr #16 {
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.58, ptr noundef nonnull @.str.5.34) #28
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %0) #28
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.58, ptr noundef nonnull @.str.6.35) #28
  %7 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %1) #28
  %8 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.58, ptr noundef nonnull @.str.7.36) #28
  %9 = add i64 %2, %1
  %10 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %9) #28
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.67)
  tail call void @exit(i32 noundef 1) #31
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #16 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.58, ptr noundef nonnull @.str.43) #28
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.58, ptr noundef %0) #28
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.68)
  tail call void @exit(i32 noundef 1) #31
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #16 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.58, ptr noundef nonnull @.str.2.56) #28
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.58, ptr noundef %0) #28
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.58, ptr noundef nonnull @.str.3.46) #28
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %1) #28
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.69)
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
  %10 = load ptr, ptr %9, align 8, !tbaa !28
  %11 = icmp eq ptr %10, null
  br i1 %11, label %25, label %12

12:                                               ; preds = %3
  %13 = getelementptr inbounds nuw i8, ptr %10, i64 16
  %14 = load ptr, ptr %13, align 8, !tbaa !30
  %15 = icmp eq ptr %14, null
  br i1 %15, label %16, label %71

16:                                               ; preds = %12
  %17 = getelementptr inbounds nuw i8, ptr %10, i64 32
  %18 = load ptr, ptr %17, align 8, !tbaa !33
  %19 = getelementptr inbounds nuw i8, ptr %10, i64 24
  %20 = load ptr, ptr %19, align 8, !tbaa !34
  %21 = ptrtoint ptr %18 to i64
  %22 = ptrtoint ptr %20 to i64
  %23 = sub i64 %21, %22
  %24 = icmp ult i64 %23, %8
  br i1 %24, label %25, label %76

25:                                               ; preds = %16, %3
  %26 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %6
  %27 = load ptr, ptr %26, align 8, !tbaa !28
  %28 = icmp eq ptr %27, null
  br i1 %28, label %44, label %29

29:                                               ; preds = %25
  %30 = getelementptr inbounds nuw i8, ptr %27, i64 8
  %31 = load ptr, ptr %30, align 8, !tbaa !35
  %32 = icmp eq ptr %31, null
  %33 = load ptr, ptr %27, align 8, !tbaa !36
  br i1 %32, label %35, label %34

34:                                               ; preds = %29
  store ptr %33, ptr %31, align 8, !tbaa !36
  br label %40

35:                                               ; preds = %29
  %36 = getelementptr inbounds nuw i8, ptr %27, i64 44
  %37 = load i32, ptr %36, align 4, !tbaa !37
  %38 = zext i32 %37 to i64
  %39 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %38
  store ptr %33, ptr %39, align 8, !tbaa !28
  br label %40

40:                                               ; preds = %35, %34
  %41 = icmp eq ptr %33, null
  br i1 %41, label %66, label %42

42:                                               ; preds = %40
  %43 = getelementptr inbounds nuw i8, ptr %33, i64 8
  store ptr %31, ptr %43, align 8, !tbaa !35
  br label %66

44:                                               ; preds = %25
  %45 = load ptr, ptr @pool_empty_pages, align 8, !tbaa !28
  %46 = icmp eq ptr %45, null
  br i1 %46, label %51, label %47

47:                                               ; preds = %44
  %48 = load ptr, ptr %45, align 8, !tbaa !36
  store ptr %48, ptr @pool_empty_pages, align 8, !tbaa !28
  %49 = load i32, ptr @pool_empty_count, align 4, !tbaa !11
  %50 = add i32 %49, -1
  store i32 %50, ptr @pool_empty_count, align 4, !tbaa !11
  br label %57

51:                                               ; preds = %44
  %52 = tail call dereferenceable_or_null(65536) ptr @malloc(i64 noundef 65536) #29
  %53 = icmp eq ptr %52, null
  br i1 %53, label %98, label %54

54:                                               ; preds = %51
  %55 = getelementptr inbounds nuw i8, ptr %52, i64 65536
  %56 = getelementptr inbounds nuw i8, ptr %52, i64 32
  store ptr %55, ptr %56, align 8, !tbaa !33
  br label %57

57:                                               ; preds = %47, %54
  %58 = phi ptr [ %45, %47 ], [ %52, %54 ]
  %59 = getelementptr inbounds nuw i8, ptr %58, i64 48
  store i32 0, ptr %59, align 8, !tbaa !38
  %60 = trunc nuw nsw i64 %6 to i32
  %61 = getelementptr inbounds nuw i8, ptr %58, i64 44
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %58, i8 0, i64 16, i1 false)
  store i32 %60, ptr %61, align 4, !tbaa !37
  %62 = getelementptr inbounds nuw i8, ptr %58, i64 16
  store ptr null, ptr %62, align 8, !tbaa !30
  %63 = getelementptr inbounds nuw i8, ptr %58, i64 64
  %64 = getelementptr inbounds nuw i8, ptr %58, i64 24
  store ptr %63, ptr %64, align 8, !tbaa !34
  %65 = getelementptr inbounds nuw i8, ptr %58, i64 40
  store i32 0, ptr %65, align 8, !tbaa !39
  store ptr %58, ptr %9, align 8, !tbaa !28
  br label %76

66:                                               ; preds = %42, %40
  %67 = getelementptr inbounds nuw i8, ptr %27, i64 48
  store i32 0, ptr %67, align 8, !tbaa !38
  %68 = getelementptr inbounds nuw i8, ptr %27, i64 16
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %27, i8 0, i64 16, i1 false)
  %69 = load ptr, ptr %68, align 8, !tbaa !30
  store ptr %27, ptr %9, align 8, !tbaa !28
  %70 = icmp eq ptr %69, null
  br i1 %70, label %._crit_edge, label %71

._crit_edge:                                      ; preds = %66
  %.phi.trans.insert = getelementptr inbounds nuw i8, ptr %27, i64 24
  %.pre = load ptr, ptr %.phi.trans.insert, align 8, !tbaa !34
  br label %76

71:                                               ; preds = %12, %66
  %72 = phi ptr [ %27, %66 ], [ %10, %12 ]
  %73 = phi ptr [ %69, %66 ], [ %14, %12 ]
  %74 = getelementptr inbounds nuw i8, ptr %72, i64 16
  %75 = load ptr, ptr %73, align 8, !tbaa !40
  store ptr %75, ptr %74, align 8, !tbaa !30
  br label %81

76:                                               ; preds = %._crit_edge, %16, %57
  %77 = phi ptr [ %63, %57 ], [ %.pre, %._crit_edge ], [ %20, %16 ]
  %78 = phi ptr [ %58, %57 ], [ %27, %._crit_edge ], [ %10, %16 ]
  %79 = getelementptr inbounds nuw i8, ptr %78, i64 24
  %80 = getelementptr inbounds nuw i8, ptr %77, i64 %8
  store ptr %80, ptr %79, align 8, !tbaa !34
  br label %81

81:                                               ; preds = %76, %71
  %82 = phi ptr [ %72, %71 ], [ %78, %76 ]
  %83 = phi ptr [ %73, %71 ], [ %77, %76 ]
  %84 = getelementptr inbounds nuw i8, ptr %82, i64 40
  %85 = load i32, ptr %84, align 8, !tbaa !39
  %86 = add i32 %85, 1
  store i32 %86, ptr %84, align 8, !tbaa !39
  store ptr %82, ptr %83, align 8, !tbaa !42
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
  store ptr null, ptr %91, align 8, !tbaa !42
  br label %94

94:                                               ; preds = %81, %93
  %95 = phi ptr [ %91, %93 ], [ %83, %81 ]
  %96 = getelementptr inbounds nuw i8, ptr %95, i64 8
  store i64 5498700876338124098, ptr %96, align 8, !tbaa !44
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
  %5 = load i64, ptr %4, align 8, !tbaa !44
  %6 = icmp eq i64 %5, 5498700876338124098
  br i1 %6, label %8, label %7, !prof !45

7:                                                ; preds = %3
  tail call fastcc void @pool_foreign_block(ptr noundef nonnull @.str.54) #32
  unreachable

8:                                                ; preds = %3
  %9 = getelementptr inbounds i8, ptr %0, i64 -16
  %10 = load ptr, ptr %9, align 8, !tbaa !42
  %11 = icmp eq ptr %10, null
  br i1 %11, label %12, label %13

12:                                               ; preds = %8
  tail call void @free(ptr noundef nonnull %9)
  br label %64

13:                                               ; preds = %8
  %14 = getelementptr inbounds nuw i8, ptr %10, i64 16
  %15 = load ptr, ptr %14, align 8, !tbaa !30
  store ptr %15, ptr %9, align 8, !tbaa !40
  store ptr %9, ptr %14, align 8, !tbaa !30
  %16 = getelementptr inbounds nuw i8, ptr %10, i64 40
  %17 = load i32, ptr %16, align 8, !tbaa !39
  %18 = add i32 %17, -1
  store i32 %18, ptr %16, align 8, !tbaa !39
  %19 = getelementptr inbounds nuw i8, ptr %10, i64 44
  %20 = load i32, ptr %19, align 4, !tbaa !37
  %21 = zext i32 %20 to i64
  %22 = getelementptr inbounds nuw ptr, ptr @pool_current_page, i64 %21
  %23 = load ptr, ptr %22, align 8, !tbaa !28
  %24 = icmp eq ptr %10, %23
  %25 = icmp eq i32 %18, 0
  br i1 %24, label %26, label %30

26:                                               ; preds = %13
  br i1 %25, label %27, label %64

27:                                               ; preds = %26
  store ptr null, ptr %14, align 8, !tbaa !30
  %28 = getelementptr inbounds nuw i8, ptr %10, i64 64
  %29 = getelementptr inbounds nuw i8, ptr %10, i64 24
  store ptr %28, ptr %29, align 8, !tbaa !34
  store i32 0, ptr %16, align 8, !tbaa !39
  br label %64

30:                                               ; preds = %13
  %31 = getelementptr inbounds nuw i8, ptr %10, i64 48
  %32 = load i32, ptr %31, align 8, !tbaa !38
  %33 = icmp eq i32 %32, 0
  br i1 %25, label %34, label %55

34:                                               ; preds = %30
  br i1 %33, label %48, label %35

35:                                               ; preds = %34
  %36 = getelementptr inbounds nuw i8, ptr %10, i64 8
  %37 = load ptr, ptr %36, align 8, !tbaa !35
  %38 = icmp eq ptr %37, null
  %39 = load ptr, ptr %10, align 8, !tbaa !36
  br i1 %38, label %41, label %40

40:                                               ; preds = %35
  store ptr %39, ptr %37, align 8, !tbaa !36
  br label %43

41:                                               ; preds = %35
  %42 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %21
  store ptr %39, ptr %42, align 8, !tbaa !28
  br label %43

43:                                               ; preds = %41, %40
  %44 = icmp eq ptr %39, null
  br i1 %44, label %47, label %45

45:                                               ; preds = %43
  %46 = getelementptr inbounds nuw i8, ptr %39, i64 8
  store ptr %37, ptr %46, align 8, !tbaa !35
  br label %47

47:                                               ; preds = %43, %45
  store i32 0, ptr %31, align 8, !tbaa !38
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
  %53 = load ptr, ptr @pool_empty_pages, align 8, !tbaa !28
  store ptr %53, ptr %10, align 8, !tbaa !36
  store ptr %10, ptr @pool_empty_pages, align 8, !tbaa !28
  %54 = add nuw nsw i32 %49, 1
  store i32 %54, ptr @pool_empty_count, align 4, !tbaa !11
  br label %64

55:                                               ; preds = %30
  br i1 %33, label %56, label %64

56:                                               ; preds = %55
  %57 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %21
  %58 = load ptr, ptr %57, align 8, !tbaa !28
  %59 = getelementptr inbounds nuw i8, ptr %10, i64 8
  store ptr null, ptr %59, align 8, !tbaa !35
  store ptr %58, ptr %10, align 8, !tbaa !36
  %60 = icmp eq ptr %58, null
  br i1 %60, label %63, label %61

61:                                               ; preds = %56
  %62 = getelementptr inbounds nuw i8, ptr %58, i64 8
  store ptr %10, ptr %62, align 8, !tbaa !35
  br label %63

63:                                               ; preds = %56, %61
  store ptr %10, ptr %57, align 8, !tbaa !28
  store i32 1, ptr %31, align 8, !tbaa !38
  br label %64

64:                                               ; preds = %12, %55, %63, %26, %27, %52, %51, %1
  ret void
}

; Function Attrs: cold nofree noinline noreturn nounwind optsize uwtable
define internal fastcc void @pool_foreign_block(ptr noundef %0) unnamed_addr #23 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.58, ptr noundef nonnull @.str.2.56) #28
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.58, ptr noundef %0) #28
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.70)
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
  store i64 5498700876338124098, ptr %21, align 8, !tbaa !44
  %22 = getelementptr inbounds nuw i8, ptr %18, i64 16
  br label %23

23:                                               ; preds = %13, %10, %14, %16, %20, %4
  %24 = phi ptr [ null, %4 ], [ null, %14 ], [ null, %10 ], [ %11, %13 ], [ %22, %20 ], [ null, %16 ]
  ret ptr %24
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare { i64, i1 } @llvm.umul.with.overflow.i64(i64, i64) #13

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
  %8 = load i64, ptr %7, align 8, !tbaa !44
  %9 = icmp eq i64 %8, 5498700876338124098
  br i1 %9, label %11, label %10, !prof !45

10:                                               ; preds = %6
  tail call fastcc void @pool_foreign_block(ptr noundef nonnull @.str.1.55) #32
  unreachable

11:                                               ; preds = %6
  %12 = getelementptr inbounds i8, ptr %0, i64 -16
  %13 = icmp eq i64 %1, 0
  br i1 %13, label %14, label %15

14:                                               ; preds = %11
  tail call void @bucle_pool_free(ptr noundef nonnull %0)
  br label %36

15:                                               ; preds = %11
  %16 = load ptr, ptr %12, align 8, !tbaa !42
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
  %28 = load i32, ptr %27, align 4, !tbaa !37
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
attributes #3 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #4 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" }
attributes #5 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" }
attributes #6 = { mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #7 = { nofree nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #8 = { mustprogress nofree nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #9 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #10 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #11 = { mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #12 = { nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #13 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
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

!llvm.dbg.cu = !{!0, !2, !4, !6, !8}
!llvm.ident = !{!10}
!llvm.errno.tbaa = !{!11}
!llvm.module.flags = !{!15, !16, !17, !18, !19}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "languages/pascalli/runtime\\pascalli_string_rt.c", directory: ".")
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "src/compiler/backend/runtime/fragments\\bucle_string_rt.c", directory: ".")
!4 = distinct !DICompileUnit(language: DW_LANG_C11, file: !5, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!5 = !DIFile(filename: "src/compiler/backend/runtime/fragments\\bucle_arith_rt.c", directory: ".")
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
!27 = !{!21, !22, i64 8}
!28 = !{!29, !29, i64 0}
!29 = !{!"p1 _ZTS8PoolPage", !24, i64 0}
!30 = !{!31, !32, i64 16}
!31 = !{!"PoolPage", !29, i64 0, !29, i64 8, !32, i64 16, !23, i64 24, !23, i64 32, !12, i64 40, !12, i64 44, !12, i64 48}
!32 = !{!"p1 _ZTS8PoolFree", !24, i64 0}
!33 = !{!31, !23, i64 32}
!34 = !{!31, !23, i64 24}
!35 = !{!31, !29, i64 8}
!36 = !{!31, !29, i64 0}
!37 = !{!31, !12, i64 44}
!38 = !{!31, !12, i64 48}
!39 = !{!31, !12, i64 40}
!40 = !{!41, !32, i64 0}
!41 = !{!"PoolFree", !32, i64 0}
!42 = !{!43, !29, i64 0}
!43 = !{!"PoolHeader", !29, i64 0, !22, i64 8}
!44 = !{!43, !22, i64 8}
!45 = !{!"branch_weights", !"expected", i32 2000, i32 1}
