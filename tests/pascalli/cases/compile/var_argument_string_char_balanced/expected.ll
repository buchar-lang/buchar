; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@__bucle.src.1.s = local_unnamed_addr global ptr null
@__bucle.src.1.t = local_unnamed_addr global ptr null
@__bucle.src.1.f = global { i32, [5 x i8] } zeroinitializer
@__bucle.src.1.r = local_unnamed_addr global { i64, ptr } zeroinitializer
@__bucle.src.2.sa = local_unnamed_addr global [2 x ptr] zeroinitializer
@__bucle.src.2.ps = local_unnamed_addr global ptr null
@__bucle.src.6.setter = local_unnamed_addr global ptr null
@__bucle.src.6.marker = local_unnamed_addr global ptr null
@__bucle.src.5.calls = local_unnamed_addr global i64 0
@__bucle.src.1.n = local_unnamed_addr global i64 0
@.str.lit.86 = private unnamed_addr constant [6 x i8] c"abcde\00", align 1
@.str.lit.208 = private unnamed_addr constant [5 x i8] c"pqrs\00", align 1
@.str.lit.242 = private unnamed_addr constant [6 x i8] c"field\00", align 1
@.str.lit.263 = private unnamed_addr constant [4 x i8] c"one\00", align 1
@.str.lit.273 = private unnamed_addr constant [4 x i8] c"two\00", align 1
@.str.lit.325 = private unnamed_addr constant [4 x i8] c"new\00", align 1
@.str.lit.67 = private unnamed_addr constant [6 x i8] c"copy \00", align 1
@kPascalStringTypeId = internal unnamed_addr global i32 0, align 4
@kPascalStringDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str, i64 24, ptr @pascal_string_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str = private unnamed_addr constant [7 x i8] c"string\00", align 1
@kPascalEmptyStringData = internal global [1 x i8] zeroinitializer, align 1
@.str.3 = private unnamed_addr constant [55 x i8] c"runtime error: fixed-string capacity exceeded (length=\00", align 1
@.str.4 = private unnamed_addr constant [12 x i8] c", capacity=\00", align 1
@.str.6 = private unnamed_addr constant [29 x i8] c"runtime error: string index \00", align 1
@.str.7 = private unnamed_addr constant [38 x i8] c" out of range for a string of length \00", align 1
@.str.29 = private unnamed_addr constant [34 x i8] c"runtime error: out of memory in '\00", align 1
@.str.3.32 = private unnamed_addr constant [15 x i8] c"' cannot hold \00", align 1
@.fmt.i64 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat
@.bucle_arc_site = private unnamed_addr constant [18 x i8] c"ARC type registry\00", align 1
@pool_current_page = internal unnamed_addr global [17 x ptr] zeroinitializer, align 16
@.str.40 = private unnamed_addr constant [5 x i8] c"free\00", align 1
@pool_empty_count = internal unnamed_addr global i32 0, align 4
@pool_empty_pages = internal unnamed_addr global ptr null, align 8
@.str.1.41 = private unnamed_addr constant [8 x i8] c"realloc\00", align 1
@pool_partial_pages = internal unnamed_addr global [17 x ptr] zeroinitializer, align 16
@.str.2.42 = private unnamed_addr constant [17 x i8] c"runtime error: '\00", align 1
@.str.4.44 = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@str = private unnamed_addr constant [2 x i8] c")\00", align 1
@str.53 = private unnamed_addr constant [2 x i8] c"'\00", align 1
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
  %6 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 5)
  %7 = getelementptr inbounds nuw i8, ptr %6, i64 16
  %8 = load ptr, ptr %7, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(5) %8, ptr noundef nonnull align 1 dereferenceable(5) @.str.lit.86, i64 5, i1 false)
  %9 = load ptr, ptr %7, align 8, !tbaa !18
  %10 = getelementptr inbounds nuw i8, ptr %9, i64 5
  store i8 0, ptr %10, align 1, !tbaa !23
  store i64 5, ptr %6, align 8, !tbaa !24
  %hdr.i = getelementptr i8, ptr %6, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 8
  %11 = add i64 %rc.i, 1
  store i64 %11, ptr %hdr.i, align 8
  %12 = load ptr, ptr @__bucle.src.1.s, align 8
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
  store ptr %6, ptr @__bucle.src.1.s, align 8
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
  %24 = load ptr, ptr @__bucle.src.1.s, align 8
  %25 = icmp eq ptr %24, null
  br i1 %25, label %bucle_string_arc_length.exit.thread, label %bucle_string_arc_length.exit

bucle_string_arc_length.exit:                     ; preds = %bucle_arc_release.exit20
  %26 = load i64, ptr %24, align 8, !tbaa !24
  %27 = icmp sgt i64 %26, 0
  br i1 %27, label %bucle_arc_refcount.exit.i, label %bucle_string_arc_length.exit.thread

bucle_string_arc_length.exit.thread:              ; preds = %bucle_arc_release.exit20, %bucle_string_arc_length.exit
  %28 = phi i64 [ %26, %bucle_string_arc_length.exit ], [ 0, %bucle_arc_release.exit20 ]
  tail call fastcc void @string_index_error(i64 noundef 1, i64 noundef %28)
  unreachable

bucle_arc_refcount.exit.i:                        ; preds = %bucle_string_arc_length.exit
  %hdr.i.i = getelementptr i8, ptr %24, i64 -16
  %29 = load i64, ptr %hdr.i.i, align 4
  %30 = icmp eq i64 %29, 1
  br i1 %30, label %bucle_string_arc_length.exit24, label %do_release.i.i

do_release.i.i:                                   ; preds = %bucle_arc_refcount.exit.i
  %31 = getelementptr inbounds nuw i8, ptr %24, i64 16
  %32 = load ptr, ptr %31, align 8, !tbaa !18
  %33 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %26)
  %34 = getelementptr inbounds nuw i8, ptr %33, i64 16
  %35 = load ptr, ptr %34, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %35, ptr readonly align 1 %32, i64 %26, i1 false)
  %36 = load ptr, ptr %34, align 8, !tbaa !18
  %37 = getelementptr inbounds nuw i8, ptr %36, i64 %26
  store i8 0, ptr %37, align 1, !tbaa !23
  store i64 %26, ptr %33, align 8, !tbaa !24
  %rc.i.i = load i64, ptr %hdr.i.i, align 8
  %rc1.i.i = add i64 %rc.i.i, -1
  store i64 %rc1.i.i, ptr %hdr.i.i, align 8
  %38 = icmp eq i64 %rc1.i.i, 0
  br i1 %38, label %do_free.i.i, label %bucle_string_arc_length.exit24

do_free.i.i:                                      ; preds = %do_release.i.i
  %tidp.i.i = getelementptr i8, ptr %24, i64 -8
  %tid.i.i = load i32, ptr %tidp.i.i, align 4
  %39 = add i32 %tid.i.i, -1
  %40 = icmp ult i32 %39, 63
  br i1 %40, label %lookup_desc.i.i, label %skip_dtor.i.i

lookup_desc.i.i:                                  ; preds = %do_free.i.i
  %idx.i.i21 = zext nneg i32 %tid.i.i to i64
  %slot.i.i22 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i21
  %desc.i.i = load ptr, ptr %slot.i.i22, align 8
  %41 = icmp eq ptr %desc.i.i, null
  br i1 %41, label %skip_dtor.i.i, label %read_dtor.i.i

read_dtor.i.i:                                    ; preds = %lookup_desc.i.i
  %dtorp.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i, i64 16
  %dtor.i.i = load ptr, ptr %dtorp.i.i, align 8
  %42 = icmp eq ptr %dtor.i.i, null
  br i1 %42, label %skip_dtor.i.i, label %call_dtor.i.i

call_dtor.i.i:                                    ; preds = %read_dtor.i.i
  tail call void %dtor.i.i(ptr nonnull %24) #29
  br label %skip_dtor.i.i

skip_dtor.i.i:                                    ; preds = %call_dtor.i.i, %read_dtor.i.i, %lookup_desc.i.i, %do_free.i.i
  tail call void @bucle_pool_free(ptr %hdr.i.i)
  br label %bucle_string_arc_length.exit24

bucle_string_arc_length.exit24:                   ; preds = %bucle_arc_refcount.exit.i, %do_release.i.i, %skip_dtor.i.i
  %43 = phi ptr [ %33, %skip_dtor.i.i ], [ %24, %bucle_arc_refcount.exit.i ], [ %33, %do_release.i.i ]
  store ptr %43, ptr @__bucle.src.1.s, align 8
  %44 = load i64, ptr %43, align 8, !tbaa !24
  %45 = icmp sgt i64 %44, 0
  br i1 %45, label %bucle_string_view_set_index.exit, label %46

46:                                               ; preds = %bucle_string_arc_length.exit24
  tail call fastcc void @string_index_error(i64 noundef 1, i64 noundef %44)
  unreachable

bucle_string_view_set_index.exit:                 ; preds = %bucle_string_arc_length.exit24
  %47 = getelementptr inbounds nuw i8, ptr %43, i64 16
  %48 = load ptr, ptr %47, align 8, !tbaa !18
  store i8 88, ptr %48, align 1, !tbaa !23
  %49 = load ptr, ptr @__bucle.src.1.s, align 8
  %50 = icmp eq ptr %49, null
  br i1 %50, label %write_cstr.exit, label %51

51:                                               ; preds = %bucle_string_view_set_index.exit
  %52 = getelementptr inbounds nuw i8, ptr %49, i64 16
  %53 = load ptr, ptr %52, align 8, !tbaa !18
  br label %write_cstr.exit

write_cstr.exit:                                  ; preds = %bucle_string_view_set_index.exit, %51
  %54 = phi ptr [ %53, %51 ], [ @kPascalEmptyStringData, %bucle_string_view_set_index.exit ]
  %55 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.44, ptr noundef %54) #29
  %putchar.i = tail call i32 @putchar(i32 10)
  %56 = load ptr, ptr @__bucle.src.1.s, align 8
  %57 = icmp eq ptr %56, null
  br i1 %57, label %bucle_arc_retain.exit, label %do_retain.i

do_retain.i:                                      ; preds = %write_cstr.exit
  %hdr.i25 = getelementptr i8, ptr %56, i64 -16
  %rc.i26 = load i64, ptr %hdr.i25, align 4
  %58 = add i64 %rc.i26, 1
  store i64 %58, ptr %hdr.i25, align 4
  br label %bucle_arc_retain.exit

bucle_arc_retain.exit:                            ; preds = %write_cstr.exit, %do_retain.i
  %59 = load ptr, ptr @__bucle.src.1.t, align 8
  %60 = icmp eq ptr %59, null
  br i1 %60, label %bucle_arc_release.exit43, label %do_release.i27

do_release.i27:                                   ; preds = %bucle_arc_retain.exit
  %hdr.i28 = getelementptr i8, ptr %59, i64 -16
  %rc.i29 = load i64, ptr %hdr.i28, align 4
  %rc1.i30 = add i64 %rc.i29, -1
  store i64 %rc1.i30, ptr %hdr.i28, align 4
  %61 = icmp eq i64 %rc1.i30, 0
  br i1 %61, label %do_free.i31, label %bucle_arc_release.exit43

do_free.i31:                                      ; preds = %do_release.i27
  %tidp.i32 = getelementptr i8, ptr %59, i64 -8
  %tid.i33 = load i32, ptr %tidp.i32, align 4
  %62 = add i32 %tid.i33, -1
  %63 = icmp ult i32 %62, 63
  br i1 %63, label %lookup_desc.i35, label %skip_dtor.i34

lookup_desc.i35:                                  ; preds = %do_free.i31
  %idx.i36 = zext nneg i32 %tid.i33 to i64
  %slot.i37 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i36
  %desc.i38 = load ptr, ptr %slot.i37, align 8
  %64 = icmp eq ptr %desc.i38, null
  br i1 %64, label %skip_dtor.i34, label %read_dtor.i39

read_dtor.i39:                                    ; preds = %lookup_desc.i35
  %dtorp.i40 = getelementptr inbounds nuw i8, ptr %desc.i38, i64 16
  %dtor.i41 = load ptr, ptr %dtorp.i40, align 8
  %65 = icmp eq ptr %dtor.i41, null
  br i1 %65, label %skip_dtor.i34, label %call_dtor.i42

call_dtor.i42:                                    ; preds = %read_dtor.i39
  tail call void %dtor.i41(ptr nonnull %59)
  br label %skip_dtor.i34

skip_dtor.i34:                                    ; preds = %call_dtor.i42, %read_dtor.i39, %lookup_desc.i35, %do_free.i31
  tail call void @bucle_pool_free(ptr %hdr.i28)
  br label %bucle_arc_release.exit43

bucle_arc_release.exit43:                         ; preds = %bucle_arc_retain.exit, %do_release.i27, %skip_dtor.i34
  store ptr %56, ptr @__bucle.src.1.t, align 8
  %66 = load ptr, ptr @__bucle.src.1.s, align 8
  %67 = icmp eq ptr %66, null
  br i1 %67, label %bucle_string_arc_length.exit45.thread, label %bucle_string_arc_length.exit45

bucle_string_arc_length.exit45:                   ; preds = %bucle_arc_release.exit43
  %68 = load i64, ptr %66, align 8, !tbaa !24
  %69 = icmp sgt i64 %68, 1
  br i1 %69, label %bucle_arc_refcount.exit.i47, label %bucle_string_arc_length.exit45.thread

bucle_string_arc_length.exit45.thread:            ; preds = %bucle_arc_release.exit43, %bucle_string_arc_length.exit45
  %70 = phi i64 [ %68, %bucle_string_arc_length.exit45 ], [ 0, %bucle_arc_release.exit43 ]
  tail call fastcc void @string_index_error(i64 noundef 2, i64 noundef %70)
  unreachable

bucle_arc_refcount.exit.i47:                      ; preds = %bucle_string_arc_length.exit45
  %71 = getelementptr inbounds nuw i8, ptr %66, i64 16
  %72 = load ptr, ptr %71, align 8, !tbaa !18
  %73 = getelementptr inbounds nuw i8, ptr %72, i64 1
  %74 = load i8, ptr %73, align 1, !tbaa !23
  %75 = add i8 %74, 1
  %hdr.i.i48 = getelementptr i8, ptr %66, i64 -16
  %76 = load i64, ptr %hdr.i.i48, align 8
  %77 = icmp eq i64 %76, 1
  br i1 %77, label %bucle_string_arc_length.exit66, label %do_release.i.i49

do_release.i.i49:                                 ; preds = %bucle_arc_refcount.exit.i47
  %78 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %68)
  %79 = getelementptr inbounds nuw i8, ptr %78, i64 16
  %80 = load ptr, ptr %79, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %80, ptr nonnull readonly align 1 %72, i64 %68, i1 false)
  %81 = load ptr, ptr %79, align 8, !tbaa !18
  %82 = getelementptr inbounds nuw i8, ptr %81, i64 %68
  store i8 0, ptr %82, align 1, !tbaa !23
  store i64 %68, ptr %78, align 8, !tbaa !24
  %rc.i.i50 = load i64, ptr %hdr.i.i48, align 4
  %rc1.i.i51 = add i64 %rc.i.i50, -1
  store i64 %rc1.i.i51, ptr %hdr.i.i48, align 4
  %83 = icmp eq i64 %rc1.i.i51, 0
  br i1 %83, label %do_free.i.i52, label %bucle_string_arc_length.exit66

do_free.i.i52:                                    ; preds = %do_release.i.i49
  %tidp.i.i53 = getelementptr i8, ptr %66, i64 -8
  %tid.i.i54 = load i32, ptr %tidp.i.i53, align 4
  %84 = add i32 %tid.i.i54, -1
  %85 = icmp ult i32 %84, 63
  br i1 %85, label %lookup_desc.i.i56, label %skip_dtor.i.i55

lookup_desc.i.i56:                                ; preds = %do_free.i.i52
  %idx.i.i57 = zext nneg i32 %tid.i.i54 to i64
  %slot.i.i58 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i57
  %desc.i.i59 = load ptr, ptr %slot.i.i58, align 8
  %86 = icmp eq ptr %desc.i.i59, null
  br i1 %86, label %skip_dtor.i.i55, label %read_dtor.i.i60

read_dtor.i.i60:                                  ; preds = %lookup_desc.i.i56
  %dtorp.i.i61 = getelementptr inbounds nuw i8, ptr %desc.i.i59, i64 16
  %dtor.i.i62 = load ptr, ptr %dtorp.i.i61, align 8
  %87 = icmp eq ptr %dtor.i.i62, null
  br i1 %87, label %skip_dtor.i.i55, label %call_dtor.i.i63

call_dtor.i.i63:                                  ; preds = %read_dtor.i.i60
  tail call void %dtor.i.i62(ptr nonnull %66) #29
  br label %skip_dtor.i.i55

skip_dtor.i.i55:                                  ; preds = %call_dtor.i.i63, %read_dtor.i.i60, %lookup_desc.i.i56, %do_free.i.i52
  tail call void @bucle_pool_free(ptr %hdr.i.i48)
  br label %bucle_string_arc_length.exit66

bucle_string_arc_length.exit66:                   ; preds = %bucle_arc_refcount.exit.i47, %do_release.i.i49, %skip_dtor.i.i55
  %88 = phi ptr [ %78, %skip_dtor.i.i55 ], [ %66, %bucle_arc_refcount.exit.i47 ], [ %78, %do_release.i.i49 ]
  store ptr %88, ptr @__bucle.src.1.s, align 8
  %89 = load i64, ptr %88, align 8, !tbaa !24
  %90 = icmp sgt i64 %89, 1
  br i1 %90, label %bucle_string_view_set_index.exit67, label %91

91:                                               ; preds = %bucle_string_arc_length.exit66
  tail call fastcc void @string_index_error(i64 noundef 2, i64 noundef %89)
  unreachable

bucle_string_view_set_index.exit67:               ; preds = %bucle_string_arc_length.exit66
  %92 = getelementptr inbounds nuw i8, ptr %88, i64 16
  %93 = load ptr, ptr %92, align 8, !tbaa !18
  %94 = getelementptr inbounds nuw i8, ptr %93, i64 1
  store i8 %75, ptr %94, align 1, !tbaa !23
  %95 = load ptr, ptr @__bucle.src.1.s, align 8
  %96 = icmp eq ptr %95, null
  br i1 %96, label %write_cstr.exit68, label %97

97:                                               ; preds = %bucle_string_view_set_index.exit67
  %98 = getelementptr inbounds nuw i8, ptr %95, i64 16
  %99 = load ptr, ptr %98, align 8, !tbaa !18
  br label %write_cstr.exit68

write_cstr.exit68:                                ; preds = %bucle_string_view_set_index.exit67, %97
  %100 = phi ptr [ %99, %97 ], [ @kPascalEmptyStringData, %bucle_string_view_set_index.exit67 ]
  %101 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.44, ptr noundef %100) #29
  %102 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %103 = getelementptr inbounds nuw i8, ptr %102, i64 16
  %104 = load ptr, ptr %103, align 8, !tbaa !18
  store i8 32, ptr %104, align 1
  %105 = load ptr, ptr %103, align 8, !tbaa !18
  %106 = getelementptr inbounds nuw i8, ptr %105, i64 1
  store i8 0, ptr %106, align 1, !tbaa !23
  store i64 1, ptr %102, align 8, !tbaa !24
  %107 = load ptr, ptr %103, align 8, !tbaa !18
  %108 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.44, ptr noundef %107) #29
  %109 = load ptr, ptr @__bucle.src.1.t, align 8
  %110 = icmp eq ptr %109, null
  br i1 %110, label %write_cstr.exit69, label %111

111:                                              ; preds = %write_cstr.exit68
  %112 = getelementptr inbounds nuw i8, ptr %109, i64 16
  %113 = load ptr, ptr %112, align 8, !tbaa !18
  br label %write_cstr.exit69

write_cstr.exit69:                                ; preds = %write_cstr.exit68, %111
  %114 = phi ptr [ %113, %111 ], [ @kPascalEmptyStringData, %write_cstr.exit68 ]
  %115 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.44, ptr noundef %114) #29
  %putchar.i70 = tail call i32 @putchar(i32 10)
  %hdr.i72 = getelementptr i8, ptr %102, i64 -16
  %rc.i73 = load i64, ptr %hdr.i72, align 4
  %rc1.i74 = add i64 %rc.i73, -1
  store i64 %rc1.i74, ptr %hdr.i72, align 4
  %116 = icmp eq i64 %rc1.i74, 0
  br i1 %116, label %do_free.i75, label %bucle_arc_release.exit87

do_free.i75:                                      ; preds = %write_cstr.exit69
  %tidp.i76 = getelementptr i8, ptr %102, i64 -8
  %tid.i77 = load i32, ptr %tidp.i76, align 4
  %117 = add i32 %tid.i77, -1
  %118 = icmp ult i32 %117, 63
  br i1 %118, label %lookup_desc.i79, label %skip_dtor.i78

lookup_desc.i79:                                  ; preds = %do_free.i75
  %idx.i80 = zext nneg i32 %tid.i77 to i64
  %slot.i81 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i80
  %desc.i82 = load ptr, ptr %slot.i81, align 8
  %119 = icmp eq ptr %desc.i82, null
  br i1 %119, label %skip_dtor.i78, label %read_dtor.i83

read_dtor.i83:                                    ; preds = %lookup_desc.i79
  %dtorp.i84 = getelementptr inbounds nuw i8, ptr %desc.i82, i64 16
  %dtor.i85 = load ptr, ptr %dtorp.i84, align 8
  %120 = icmp eq ptr %dtor.i85, null
  br i1 %120, label %skip_dtor.i78, label %call_dtor.i86

call_dtor.i86:                                    ; preds = %read_dtor.i83
  tail call void %dtor.i85(ptr nonnull %102)
  br label %skip_dtor.i78

skip_dtor.i78:                                    ; preds = %call_dtor.i86, %read_dtor.i83, %lookup_desc.i79, %do_free.i75
  tail call void @bucle_pool_free(ptr %hdr.i72)
  br label %bucle_arc_release.exit87

bucle_arc_release.exit87:                         ; preds = %write_cstr.exit69, %skip_dtor.i78
  %121 = load ptr, ptr @__bucle.src.1.s, align 8
  %122 = icmp eq ptr %121, null
  br i1 %122, label %bucle_string_arc_length.exit89.thread, label %bucle_string_arc_length.exit89

bucle_string_arc_length.exit89:                   ; preds = %bucle_arc_release.exit87
  %123 = load i64, ptr %121, align 8, !tbaa !24
  %124 = icmp sgt i64 %123, 0
  br i1 %124, label %bucle_string_arc_length.exit92, label %bucle_string_arc_length.exit89.thread

bucle_string_arc_length.exit89.thread:            ; preds = %bucle_arc_release.exit87, %bucle_string_arc_length.exit89
  %125 = phi i64 [ %123, %bucle_string_arc_length.exit89 ], [ 0, %bucle_arc_release.exit87 ]
  tail call fastcc void @string_index_error(i64 noundef 1, i64 noundef %125)
  unreachable

bucle_string_arc_length.exit92:                   ; preds = %bucle_string_arc_length.exit89
  %126 = getelementptr inbounds nuw i8, ptr %121, i64 16
  %127 = load ptr, ptr %126, align 8, !tbaa !18
  %128 = load i8, ptr %127, align 1, !tbaa !23
  %129 = icmp samesign ugt i64 %123, 4
  br i1 %129, label %bucle_arc_refcount.exit.i94, label %130

130:                                              ; preds = %bucle_string_arc_length.exit92
  tail call fastcc void @string_index_error(i64 noundef 5, i64 noundef %123)
  unreachable

bucle_arc_refcount.exit.i94:                      ; preds = %bucle_string_arc_length.exit92
  %131 = getelementptr inbounds nuw i8, ptr %127, i64 4
  %132 = load i8, ptr %131, align 1, !tbaa !23
  %hdr.i.i95 = getelementptr i8, ptr %121, i64 -16
  %133 = load i64, ptr %hdr.i.i95, align 4
  %134 = icmp eq i64 %133, 1
  br i1 %134, label %bucle_string_arc_length.exit113, label %do_release.i.i96

do_release.i.i96:                                 ; preds = %bucle_arc_refcount.exit.i94
  %135 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %123)
  %136 = getelementptr inbounds nuw i8, ptr %135, i64 16
  %137 = load ptr, ptr %136, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %137, ptr nonnull readonly align 1 %127, i64 %123, i1 false)
  %138 = load ptr, ptr %136, align 8, !tbaa !18
  %139 = getelementptr inbounds nuw i8, ptr %138, i64 %123
  store i8 0, ptr %139, align 1, !tbaa !23
  store i64 %123, ptr %135, align 8, !tbaa !24
  %rc.i.i97 = load i64, ptr %hdr.i.i95, align 4
  %rc1.i.i98 = add i64 %rc.i.i97, -1
  store i64 %rc1.i.i98, ptr %hdr.i.i95, align 4
  %140 = icmp eq i64 %rc1.i.i98, 0
  br i1 %140, label %do_free.i.i99, label %bucle_string_arc_length.exit113

do_free.i.i99:                                    ; preds = %do_release.i.i96
  %tidp.i.i100 = getelementptr i8, ptr %121, i64 -8
  %tid.i.i101 = load i32, ptr %tidp.i.i100, align 4
  %141 = add i32 %tid.i.i101, -1
  %142 = icmp ult i32 %141, 63
  br i1 %142, label %lookup_desc.i.i103, label %skip_dtor.i.i102

lookup_desc.i.i103:                               ; preds = %do_free.i.i99
  %idx.i.i104 = zext nneg i32 %tid.i.i101 to i64
  %slot.i.i105 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i104
  %desc.i.i106 = load ptr, ptr %slot.i.i105, align 8
  %143 = icmp eq ptr %desc.i.i106, null
  br i1 %143, label %skip_dtor.i.i102, label %read_dtor.i.i107

read_dtor.i.i107:                                 ; preds = %lookup_desc.i.i103
  %dtorp.i.i108 = getelementptr inbounds nuw i8, ptr %desc.i.i106, i64 16
  %dtor.i.i109 = load ptr, ptr %dtorp.i.i108, align 8
  %144 = icmp eq ptr %dtor.i.i109, null
  br i1 %144, label %skip_dtor.i.i102, label %call_dtor.i.i110

call_dtor.i.i110:                                 ; preds = %read_dtor.i.i107
  tail call void %dtor.i.i109(ptr nonnull %121) #29
  br label %skip_dtor.i.i102

skip_dtor.i.i102:                                 ; preds = %call_dtor.i.i110, %read_dtor.i.i107, %lookup_desc.i.i103, %do_free.i.i99
  tail call void @bucle_pool_free(ptr %hdr.i.i95)
  br label %bucle_string_arc_length.exit113

bucle_string_arc_length.exit113:                  ; preds = %bucle_arc_refcount.exit.i94, %do_release.i.i96, %skip_dtor.i.i102
  %145 = phi ptr [ %135, %skip_dtor.i.i102 ], [ %121, %bucle_arc_refcount.exit.i94 ], [ %135, %do_release.i.i96 ]
  store ptr %145, ptr @__bucle.src.1.s, align 8
  %146 = load i64, ptr %145, align 8, !tbaa !24
  %147 = icmp sgt i64 %146, 0
  br i1 %147, label %bucle_string_view_set_index.exit114, label %148

148:                                              ; preds = %bucle_string_arc_length.exit113
  tail call fastcc void @string_index_error(i64 noundef 1, i64 noundef %146)
  unreachable

bucle_string_view_set_index.exit114:              ; preds = %bucle_string_arc_length.exit113
  %149 = getelementptr inbounds nuw i8, ptr %145, i64 16
  %150 = load ptr, ptr %149, align 8, !tbaa !18
  store i8 %132, ptr %150, align 1, !tbaa !23
  %151 = load ptr, ptr @__bucle.src.1.s, align 8
  %152 = icmp eq ptr %151, null
  br i1 %152, label %bucle_string_arc_length.exit134.thread, label %bucle_arc_refcount.exit.i115

bucle_arc_refcount.exit.i115:                     ; preds = %bucle_string_view_set_index.exit114
  %hdr.i.i116 = getelementptr i8, ptr %151, i64 -16
  %153 = load i64, ptr %hdr.i.i116, align 4
  %154 = icmp eq i64 %153, 1
  br i1 %154, label %bucle_string_arc_length.exit134, label %do_release.i.i117

do_release.i.i117:                                ; preds = %bucle_arc_refcount.exit.i115
  %155 = getelementptr inbounds nuw i8, ptr %151, i64 16
  %156 = load ptr, ptr %155, align 8, !tbaa !18
  %157 = load i64, ptr %151, align 8, !tbaa !24
  %158 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %157)
  %159 = getelementptr inbounds nuw i8, ptr %158, i64 16
  %160 = load ptr, ptr %159, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %160, ptr readonly align 1 %156, i64 %157, i1 false)
  %161 = load ptr, ptr %159, align 8, !tbaa !18
  %162 = getelementptr inbounds i8, ptr %161, i64 %157
  store i8 0, ptr %162, align 1, !tbaa !23
  store i64 %157, ptr %158, align 8, !tbaa !24
  %rc.i.i118 = load i64, ptr %hdr.i.i116, align 8
  %rc1.i.i119 = add i64 %rc.i.i118, -1
  store i64 %rc1.i.i119, ptr %hdr.i.i116, align 8
  %163 = icmp eq i64 %rc1.i.i119, 0
  br i1 %163, label %do_free.i.i120, label %bucle_string_arc_length.exit134

do_free.i.i120:                                   ; preds = %do_release.i.i117
  %tidp.i.i121 = getelementptr i8, ptr %151, i64 -8
  %tid.i.i122 = load i32, ptr %tidp.i.i121, align 4
  %164 = add i32 %tid.i.i122, -1
  %165 = icmp ult i32 %164, 63
  br i1 %165, label %lookup_desc.i.i124, label %skip_dtor.i.i123

lookup_desc.i.i124:                               ; preds = %do_free.i.i120
  %idx.i.i125 = zext nneg i32 %tid.i.i122 to i64
  %slot.i.i126 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i125
  %desc.i.i127 = load ptr, ptr %slot.i.i126, align 8
  %166 = icmp eq ptr %desc.i.i127, null
  br i1 %166, label %skip_dtor.i.i123, label %read_dtor.i.i128

read_dtor.i.i128:                                 ; preds = %lookup_desc.i.i124
  %dtorp.i.i129 = getelementptr inbounds nuw i8, ptr %desc.i.i127, i64 16
  %dtor.i.i130 = load ptr, ptr %dtorp.i.i129, align 8
  %167 = icmp eq ptr %dtor.i.i130, null
  br i1 %167, label %skip_dtor.i.i123, label %call_dtor.i.i131

call_dtor.i.i131:                                 ; preds = %read_dtor.i.i128
  tail call void %dtor.i.i130(ptr nonnull %151) #29
  br label %skip_dtor.i.i123

skip_dtor.i.i123:                                 ; preds = %call_dtor.i.i131, %read_dtor.i.i128, %lookup_desc.i.i124, %do_free.i.i120
  tail call void @bucle_pool_free(ptr %hdr.i.i116)
  br label %bucle_string_arc_length.exit134

bucle_string_arc_length.exit134:                  ; preds = %skip_dtor.i.i123, %do_release.i.i117, %bucle_arc_refcount.exit.i115
  %.ph = phi ptr [ %158, %skip_dtor.i.i123 ], [ %158, %do_release.i.i117 ], [ %151, %bucle_arc_refcount.exit.i115 ]
  store ptr %.ph, ptr @__bucle.src.1.s, align 8
  %168 = load i64, ptr %.ph, align 8, !tbaa !24
  %169 = icmp sgt i64 %168, 4
  br i1 %169, label %bucle_string_view_set_index.exit135, label %bucle_string_arc_length.exit134.thread

bucle_string_arc_length.exit134.thread:           ; preds = %bucle_string_view_set_index.exit114, %bucle_string_arc_length.exit134
  %170 = phi i64 [ %168, %bucle_string_arc_length.exit134 ], [ 0, %bucle_string_view_set_index.exit114 ]
  tail call fastcc void @string_index_error(i64 noundef 5, i64 noundef %170)
  unreachable

bucle_string_view_set_index.exit135:              ; preds = %bucle_string_arc_length.exit134
  %171 = getelementptr inbounds nuw i8, ptr %.ph, i64 16
  %172 = load ptr, ptr %171, align 8, !tbaa !18
  %173 = getelementptr inbounds nuw i8, ptr %172, i64 4
  store i8 %128, ptr %173, align 1, !tbaa !23
  %174 = load ptr, ptr @__bucle.src.1.s, align 8
  %175 = icmp eq ptr %174, null
  br i1 %175, label %bucle_string_arc_length.exit137.thread, label %bucle_string_arc_length.exit137

bucle_string_arc_length.exit137:                  ; preds = %bucle_string_view_set_index.exit135
  %176 = load i64, ptr %174, align 8, !tbaa !24
  %177 = icmp sgt i64 %176, 2
  br i1 %177, label %bucle_arc_refcount.exit.i139, label %bucle_string_arc_length.exit137.thread

bucle_string_arc_length.exit137.thread:           ; preds = %bucle_string_view_set_index.exit135, %bucle_string_arc_length.exit137
  %178 = phi i64 [ %176, %bucle_string_arc_length.exit137 ], [ 0, %bucle_string_view_set_index.exit135 ]
  tail call fastcc void @string_index_error(i64 noundef 3, i64 noundef %178)
  unreachable

bucle_arc_refcount.exit.i139:                     ; preds = %bucle_string_arc_length.exit137
  %hdr.i.i140 = getelementptr i8, ptr %174, i64 -16
  %179 = load i64, ptr %hdr.i.i140, align 4
  %180 = icmp eq i64 %179, 1
  br i1 %180, label %bucle_string_arc_length.exit158, label %do_release.i.i141

do_release.i.i141:                                ; preds = %bucle_arc_refcount.exit.i139
  %181 = getelementptr inbounds nuw i8, ptr %174, i64 16
  %182 = load ptr, ptr %181, align 8, !tbaa !18
  %183 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %176)
  %184 = getelementptr inbounds nuw i8, ptr %183, i64 16
  %185 = load ptr, ptr %184, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %185, ptr readonly align 1 %182, i64 %176, i1 false)
  %186 = load ptr, ptr %184, align 8, !tbaa !18
  %187 = getelementptr inbounds nuw i8, ptr %186, i64 %176
  store i8 0, ptr %187, align 1, !tbaa !23
  store i64 %176, ptr %183, align 8, !tbaa !24
  %rc.i.i142 = load i64, ptr %hdr.i.i140, align 8
  %rc1.i.i143 = add i64 %rc.i.i142, -1
  store i64 %rc1.i.i143, ptr %hdr.i.i140, align 8
  %188 = icmp eq i64 %rc1.i.i143, 0
  br i1 %188, label %do_free.i.i144, label %bucle_string_arc_length.exit158

do_free.i.i144:                                   ; preds = %do_release.i.i141
  %tidp.i.i145 = getelementptr i8, ptr %174, i64 -8
  %tid.i.i146 = load i32, ptr %tidp.i.i145, align 4
  %189 = add i32 %tid.i.i146, -1
  %190 = icmp ult i32 %189, 63
  br i1 %190, label %lookup_desc.i.i148, label %skip_dtor.i.i147

lookup_desc.i.i148:                               ; preds = %do_free.i.i144
  %idx.i.i149 = zext nneg i32 %tid.i.i146 to i64
  %slot.i.i150 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i149
  %desc.i.i151 = load ptr, ptr %slot.i.i150, align 8
  %191 = icmp eq ptr %desc.i.i151, null
  br i1 %191, label %skip_dtor.i.i147, label %read_dtor.i.i152

read_dtor.i.i152:                                 ; preds = %lookup_desc.i.i148
  %dtorp.i.i153 = getelementptr inbounds nuw i8, ptr %desc.i.i151, i64 16
  %dtor.i.i154 = load ptr, ptr %dtorp.i.i153, align 8
  %192 = icmp eq ptr %dtor.i.i154, null
  br i1 %192, label %skip_dtor.i.i147, label %call_dtor.i.i155

call_dtor.i.i155:                                 ; preds = %read_dtor.i.i152
  tail call void %dtor.i.i154(ptr nonnull %174) #29
  br label %skip_dtor.i.i147

skip_dtor.i.i147:                                 ; preds = %call_dtor.i.i155, %read_dtor.i.i152, %lookup_desc.i.i148, %do_free.i.i144
  tail call void @bucle_pool_free(ptr %hdr.i.i140)
  br label %bucle_string_arc_length.exit158

bucle_string_arc_length.exit158:                  ; preds = %bucle_arc_refcount.exit.i139, %do_release.i.i141, %skip_dtor.i.i147
  %193 = phi ptr [ %183, %skip_dtor.i.i147 ], [ %174, %bucle_arc_refcount.exit.i139 ], [ %183, %do_release.i.i141 ]
  store ptr %193, ptr @__bucle.src.1.s, align 8
  %194 = load i64, ptr %193, align 8, !tbaa !24
  %195 = icmp sgt i64 %194, 2
  br i1 %195, label %bucle_string_view_set_index.exit159, label %196

196:                                              ; preds = %bucle_string_arc_length.exit158
  tail call fastcc void @string_index_error(i64 noundef 3, i64 noundef %194)
  unreachable

bucle_string_view_set_index.exit159:              ; preds = %bucle_string_arc_length.exit158
  %197 = getelementptr inbounds nuw i8, ptr %193, i64 16
  %198 = load ptr, ptr %197, align 8, !tbaa !18
  %199 = getelementptr inbounds nuw i8, ptr %198, i64 2
  store i8 45, ptr %199, align 1, !tbaa !23
  %200 = load ptr, ptr @__bucle.src.1.s, align 8
  %201 = icmp eq ptr %200, null
  br i1 %201, label %write_cstr.exit160, label %202

202:                                              ; preds = %bucle_string_view_set_index.exit159
  %203 = getelementptr inbounds nuw i8, ptr %200, i64 16
  %204 = load ptr, ptr %203, align 8, !tbaa !18
  br label %write_cstr.exit160

write_cstr.exit160:                               ; preds = %bucle_string_view_set_index.exit159, %202
  %205 = phi ptr [ %204, %202 ], [ @kPascalEmptyStringData, %bucle_string_view_set_index.exit159 ]
  %206 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.44, ptr noundef %205) #29
  %putchar.i161 = tail call i32 @putchar(i32 10)
  store i64 1, ptr @__bucle.src.5.calls, align 8
  %207 = load ptr, ptr @__bucle.src.1.s, align 8
  %208 = icmp eq ptr %207, null
  br i1 %208, label %bucle_string_arc_length.exit163.thread, label %bucle_string_arc_length.exit163

bucle_string_arc_length.exit163:                  ; preds = %write_cstr.exit160
  %209 = load i64, ptr %207, align 8, !tbaa !24
  %210 = icmp sgt i64 %209, 0
  br i1 %210, label %bucle_arc_refcount.exit.i165, label %bucle_string_arc_length.exit163.thread

bucle_string_arc_length.exit163.thread:           ; preds = %write_cstr.exit160, %bucle_string_arc_length.exit163
  %211 = phi i64 [ %209, %bucle_string_arc_length.exit163 ], [ 0, %write_cstr.exit160 ]
  tail call fastcc void @string_index_error(i64 noundef 1, i64 noundef %211)
  unreachable

bucle_arc_refcount.exit.i165:                     ; preds = %bucle_string_arc_length.exit163
  %212 = getelementptr inbounds nuw i8, ptr %207, i64 16
  %213 = load ptr, ptr %212, align 8, !tbaa !18
  %214 = load i8, ptr %213, align 1, !tbaa !23
  %215 = add i8 %214, 1
  %hdr.i.i166 = getelementptr i8, ptr %207, i64 -16
  %216 = load i64, ptr %hdr.i.i166, align 8
  %217 = icmp eq i64 %216, 1
  br i1 %217, label %bucle_string_arc_length.exit184, label %do_release.i.i167

do_release.i.i167:                                ; preds = %bucle_arc_refcount.exit.i165
  %218 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %209)
  %219 = getelementptr inbounds nuw i8, ptr %218, i64 16
  %220 = load ptr, ptr %219, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %220, ptr nonnull readonly align 1 %213, i64 %209, i1 false)
  %221 = load ptr, ptr %219, align 8, !tbaa !18
  %222 = getelementptr inbounds nuw i8, ptr %221, i64 %209
  store i8 0, ptr %222, align 1, !tbaa !23
  store i64 %209, ptr %218, align 8, !tbaa !24
  %rc.i.i168 = load i64, ptr %hdr.i.i166, align 4
  %rc1.i.i169 = add i64 %rc.i.i168, -1
  store i64 %rc1.i.i169, ptr %hdr.i.i166, align 4
  %223 = icmp eq i64 %rc1.i.i169, 0
  br i1 %223, label %do_free.i.i170, label %bucle_string_arc_length.exit184

do_free.i.i170:                                   ; preds = %do_release.i.i167
  %tidp.i.i171 = getelementptr i8, ptr %207, i64 -8
  %tid.i.i172 = load i32, ptr %tidp.i.i171, align 4
  %224 = add i32 %tid.i.i172, -1
  %225 = icmp ult i32 %224, 63
  br i1 %225, label %lookup_desc.i.i174, label %skip_dtor.i.i173

lookup_desc.i.i174:                               ; preds = %do_free.i.i170
  %idx.i.i175 = zext nneg i32 %tid.i.i172 to i64
  %slot.i.i176 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i175
  %desc.i.i177 = load ptr, ptr %slot.i.i176, align 8
  %226 = icmp eq ptr %desc.i.i177, null
  br i1 %226, label %skip_dtor.i.i173, label %read_dtor.i.i178

read_dtor.i.i178:                                 ; preds = %lookup_desc.i.i174
  %dtorp.i.i179 = getelementptr inbounds nuw i8, ptr %desc.i.i177, i64 16
  %dtor.i.i180 = load ptr, ptr %dtorp.i.i179, align 8
  %227 = icmp eq ptr %dtor.i.i180, null
  br i1 %227, label %skip_dtor.i.i173, label %call_dtor.i.i181

call_dtor.i.i181:                                 ; preds = %read_dtor.i.i178
  tail call void %dtor.i.i180(ptr nonnull %207) #29
  br label %skip_dtor.i.i173

skip_dtor.i.i173:                                 ; preds = %call_dtor.i.i181, %read_dtor.i.i178, %lookup_desc.i.i174, %do_free.i.i170
  tail call void @bucle_pool_free(ptr %hdr.i.i166)
  br label %bucle_string_arc_length.exit184

bucle_string_arc_length.exit184:                  ; preds = %bucle_arc_refcount.exit.i165, %do_release.i.i167, %skip_dtor.i.i173
  %228 = phi ptr [ %218, %skip_dtor.i.i173 ], [ %207, %bucle_arc_refcount.exit.i165 ], [ %218, %do_release.i.i167 ]
  store ptr %228, ptr @__bucle.src.1.s, align 8
  %229 = load i64, ptr %228, align 8, !tbaa !24
  %230 = icmp sgt i64 %229, 0
  br i1 %230, label %bucle_string_view_set_index.exit185, label %231

231:                                              ; preds = %bucle_string_arc_length.exit184
  tail call fastcc void @string_index_error(i64 noundef 1, i64 noundef %229)
  unreachable

bucle_string_view_set_index.exit185:              ; preds = %bucle_string_arc_length.exit184
  %232 = getelementptr inbounds nuw i8, ptr %228, i64 16
  %233 = load ptr, ptr %232, align 8, !tbaa !18
  store i8 %215, ptr %233, align 1, !tbaa !23
  %234 = load ptr, ptr @__bucle.src.1.s, align 8
  %235 = icmp eq ptr %234, null
  br i1 %235, label %write_cstr.exit186, label %236

236:                                              ; preds = %bucle_string_view_set_index.exit185
  %237 = getelementptr inbounds nuw i8, ptr %234, i64 16
  %238 = load ptr, ptr %237, align 8, !tbaa !18
  br label %write_cstr.exit186

write_cstr.exit186:                               ; preds = %bucle_string_view_set_index.exit185, %236
  %239 = phi ptr [ %238, %236 ], [ @kPascalEmptyStringData, %bucle_string_view_set_index.exit185 ]
  %240 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.44, ptr noundef %239) #29
  %241 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %242 = getelementptr inbounds nuw i8, ptr %241, i64 16
  %243 = load ptr, ptr %242, align 8, !tbaa !18
  store i8 32, ptr %243, align 1
  %244 = load ptr, ptr %242, align 8, !tbaa !18
  %245 = getelementptr inbounds nuw i8, ptr %244, i64 1
  store i8 0, ptr %245, align 1, !tbaa !23
  store i64 1, ptr %241, align 8, !tbaa !24
  %246 = load ptr, ptr %242, align 8, !tbaa !18
  %247 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.44, ptr noundef %246) #29
  %248 = load i64, ptr @__bucle.src.5.calls, align 8
  %249 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %248)
  %putchar.i187 = tail call i32 @putchar(i32 10)
  %hdr.i189 = getelementptr i8, ptr %241, i64 -16
  %rc.i190 = load i64, ptr %hdr.i189, align 8
  %rc1.i191 = add i64 %rc.i190, -1
  store i64 %rc1.i191, ptr %hdr.i189, align 8
  %250 = icmp eq i64 %rc1.i191, 0
  br i1 %250, label %do_free.i192, label %bucle_arc_release.exit204

do_free.i192:                                     ; preds = %write_cstr.exit186
  %tidp.i193 = getelementptr i8, ptr %241, i64 -8
  %tid.i194 = load i32, ptr %tidp.i193, align 4
  %251 = add i32 %tid.i194, -1
  %252 = icmp ult i32 %251, 63
  br i1 %252, label %lookup_desc.i196, label %skip_dtor.i195

lookup_desc.i196:                                 ; preds = %do_free.i192
  %idx.i197 = zext nneg i32 %tid.i194 to i64
  %slot.i198 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i197
  %desc.i199 = load ptr, ptr %slot.i198, align 8
  %253 = icmp eq ptr %desc.i199, null
  br i1 %253, label %skip_dtor.i195, label %read_dtor.i200

read_dtor.i200:                                   ; preds = %lookup_desc.i196
  %dtorp.i201 = getelementptr inbounds nuw i8, ptr %desc.i199, i64 16
  %dtor.i202 = load ptr, ptr %dtorp.i201, align 8
  %254 = icmp eq ptr %dtor.i202, null
  br i1 %254, label %skip_dtor.i195, label %call_dtor.i203

call_dtor.i203:                                   ; preds = %read_dtor.i200
  tail call void %dtor.i202(ptr nonnull %241)
  br label %skip_dtor.i195

skip_dtor.i195:                                   ; preds = %call_dtor.i203, %read_dtor.i200, %lookup_desc.i196, %do_free.i192
  tail call void @bucle_pool_free(ptr %hdr.i189)
  br label %bucle_arc_release.exit204

bucle_arc_release.exit204:                        ; preds = %write_cstr.exit186, %skip_dtor.i195
  %255 = load ptr, ptr @__bucle.src.1.s, align 8
  %256 = icmp eq ptr %255, null
  br i1 %256, label %bucle_string_arc_length.exit206.thread, label %bucle_string_arc_length.exit206

bucle_string_arc_length.exit206:                  ; preds = %bucle_arc_release.exit204
  %257 = load i64, ptr %255, align 8, !tbaa !24
  %258 = icmp sgt i64 %257, 3
  br i1 %258, label %bucle_arc_refcount.exit.i208, label %bucle_string_arc_length.exit206.thread

bucle_string_arc_length.exit206.thread:           ; preds = %bucle_arc_release.exit204, %bucle_string_arc_length.exit206
  %259 = phi i64 [ %257, %bucle_string_arc_length.exit206 ], [ 0, %bucle_arc_release.exit204 ]
  tail call fastcc void @string_index_error(i64 noundef 4, i64 noundef %259)
  unreachable

bucle_arc_refcount.exit.i208:                     ; preds = %bucle_string_arc_length.exit206
  %260 = getelementptr inbounds nuw i8, ptr %255, i64 16
  %261 = load ptr, ptr %260, align 8, !tbaa !18
  %262 = getelementptr inbounds nuw i8, ptr %261, i64 3
  %263 = load i8, ptr %262, align 1, !tbaa !23
  %264 = zext i8 %263 to i64
  %hdr.i.i209 = getelementptr i8, ptr %255, i64 -16
  %265 = load i64, ptr %hdr.i.i209, align 8
  %266 = icmp eq i64 %265, 1
  br i1 %266, label %bucle_string_arc_length.exit227, label %do_release.i.i210

do_release.i.i210:                                ; preds = %bucle_arc_refcount.exit.i208
  %267 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %257)
  %268 = getelementptr inbounds nuw i8, ptr %267, i64 16
  %269 = load ptr, ptr %268, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %269, ptr nonnull readonly align 1 %261, i64 %257, i1 false)
  %270 = load ptr, ptr %268, align 8, !tbaa !18
  %271 = getelementptr inbounds nuw i8, ptr %270, i64 %257
  store i8 0, ptr %271, align 1, !tbaa !23
  store i64 %257, ptr %267, align 8, !tbaa !24
  %rc.i.i211 = load i64, ptr %hdr.i.i209, align 4
  %rc1.i.i212 = add i64 %rc.i.i211, -1
  store i64 %rc1.i.i212, ptr %hdr.i.i209, align 4
  %272 = icmp eq i64 %rc1.i.i212, 0
  br i1 %272, label %do_free.i.i213, label %bucle_string_arc_length.exit227

do_free.i.i213:                                   ; preds = %do_release.i.i210
  %tidp.i.i214 = getelementptr i8, ptr %255, i64 -8
  %tid.i.i215 = load i32, ptr %tidp.i.i214, align 4
  %273 = add i32 %tid.i.i215, -1
  %274 = icmp ult i32 %273, 63
  br i1 %274, label %lookup_desc.i.i217, label %skip_dtor.i.i216

lookup_desc.i.i217:                               ; preds = %do_free.i.i213
  %idx.i.i218 = zext nneg i32 %tid.i.i215 to i64
  %slot.i.i219 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i218
  %desc.i.i220 = load ptr, ptr %slot.i.i219, align 8
  %275 = icmp eq ptr %desc.i.i220, null
  br i1 %275, label %skip_dtor.i.i216, label %read_dtor.i.i221

read_dtor.i.i221:                                 ; preds = %lookup_desc.i.i217
  %dtorp.i.i222 = getelementptr inbounds nuw i8, ptr %desc.i.i220, i64 16
  %dtor.i.i223 = load ptr, ptr %dtorp.i.i222, align 8
  %276 = icmp eq ptr %dtor.i.i223, null
  br i1 %276, label %skip_dtor.i.i216, label %call_dtor.i.i224

call_dtor.i.i224:                                 ; preds = %read_dtor.i.i221
  tail call void %dtor.i.i223(ptr nonnull %255) #29
  br label %skip_dtor.i.i216

skip_dtor.i.i216:                                 ; preds = %call_dtor.i.i224, %read_dtor.i.i221, %lookup_desc.i.i217, %do_free.i.i213
  tail call void @bucle_pool_free(ptr %hdr.i.i209)
  br label %bucle_string_arc_length.exit227

bucle_string_arc_length.exit227:                  ; preds = %bucle_arc_refcount.exit.i208, %do_release.i.i210, %skip_dtor.i.i216
  %277 = phi ptr [ %267, %skip_dtor.i.i216 ], [ %255, %bucle_arc_refcount.exit.i208 ], [ %267, %do_release.i.i210 ]
  store ptr %277, ptr @__bucle.src.1.s, align 8
  %278 = load i64, ptr %277, align 8, !tbaa !24
  %279 = icmp sgt i64 %278, 3
  br i1 %279, label %bucle_string_view_set_index.exit228, label %280

280:                                              ; preds = %bucle_string_arc_length.exit227
  tail call fastcc void @string_index_error(i64 noundef 4, i64 noundef %278)
  unreachable

bucle_string_view_set_index.exit228:              ; preds = %bucle_string_arc_length.exit227
  %281 = getelementptr inbounds nuw i8, ptr %277, i64 16
  %282 = load ptr, ptr %281, align 8, !tbaa !18
  %283 = getelementptr inbounds nuw i8, ptr %282, i64 3
  store i8 35, ptr %283, align 1, !tbaa !23
  store i64 %264, ptr @__bucle.src.1.n, align 8
  %284 = load ptr, ptr @__bucle.src.1.s, align 8
  %285 = icmp eq ptr %284, null
  br i1 %285, label %write_cstr.exit229, label %286

286:                                              ; preds = %bucle_string_view_set_index.exit228
  %287 = getelementptr inbounds nuw i8, ptr %284, i64 16
  %288 = load ptr, ptr %287, align 8, !tbaa !18
  br label %write_cstr.exit229

write_cstr.exit229:                               ; preds = %bucle_string_view_set_index.exit228, %286
  %289 = phi ptr [ %288, %286 ], [ @kPascalEmptyStringData, %bucle_string_view_set_index.exit228 ]
  %290 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.44, ptr noundef %289) #29
  %291 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %292 = getelementptr inbounds nuw i8, ptr %291, i64 16
  %293 = load ptr, ptr %292, align 8, !tbaa !18
  store i8 32, ptr %293, align 1
  %294 = load ptr, ptr %292, align 8, !tbaa !18
  %295 = getelementptr inbounds nuw i8, ptr %294, i64 1
  store i8 0, ptr %295, align 1, !tbaa !23
  store i64 1, ptr %291, align 8, !tbaa !24
  %296 = load ptr, ptr %292, align 8, !tbaa !18
  %297 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.44, ptr noundef %296) #29
  %298 = load i64, ptr @__bucle.src.1.n, align 8
  %299 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %298)
  %putchar.i230 = tail call i32 @putchar(i32 10)
  %hdr.i232 = getelementptr i8, ptr %291, i64 -16
  %rc.i233 = load i64, ptr %hdr.i232, align 8
  %rc1.i234 = add i64 %rc.i233, -1
  store i64 %rc1.i234, ptr %hdr.i232, align 8
  %300 = icmp eq i64 %rc1.i234, 0
  br i1 %300, label %do_free.i235, label %bucle_arc_release.exit247

do_free.i235:                                     ; preds = %write_cstr.exit229
  %tidp.i236 = getelementptr i8, ptr %291, i64 -8
  %tid.i237 = load i32, ptr %tidp.i236, align 4
  %301 = add i32 %tid.i237, -1
  %302 = icmp ult i32 %301, 63
  br i1 %302, label %lookup_desc.i239, label %skip_dtor.i238

lookup_desc.i239:                                 ; preds = %do_free.i235
  %idx.i240 = zext nneg i32 %tid.i237 to i64
  %slot.i241 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i240
  %desc.i242 = load ptr, ptr %slot.i241, align 8
  %303 = icmp eq ptr %desc.i242, null
  br i1 %303, label %skip_dtor.i238, label %read_dtor.i243

read_dtor.i243:                                   ; preds = %lookup_desc.i239
  %dtorp.i244 = getelementptr inbounds nuw i8, ptr %desc.i242, i64 16
  %dtor.i245 = load ptr, ptr %dtorp.i244, align 8
  %304 = icmp eq ptr %dtor.i245, null
  br i1 %304, label %skip_dtor.i238, label %call_dtor.i246

call_dtor.i246:                                   ; preds = %read_dtor.i243
  tail call void %dtor.i245(ptr nonnull %291)
  br label %skip_dtor.i238

skip_dtor.i238:                                   ; preds = %call_dtor.i246, %read_dtor.i243, %lookup_desc.i239, %do_free.i235
  tail call void @bucle_pool_free(ptr %hdr.i232)
  br label %bucle_arc_release.exit247

bucle_arc_release.exit247:                        ; preds = %write_cstr.exit229, %skip_dtor.i238
  %305 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 4)
  %306 = getelementptr inbounds nuw i8, ptr %305, i64 16
  %307 = load ptr, ptr %306, align 8, !tbaa !18
  store i32 1936879984, ptr %307, align 1
  %308 = load ptr, ptr %306, align 8, !tbaa !18
  %309 = getelementptr inbounds nuw i8, ptr %308, i64 4
  store i8 0, ptr %309, align 1, !tbaa !23
  store i64 4, ptr %305, align 8, !tbaa !24
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(5) getelementptr inbounds nuw (i8, ptr @__bucle.src.1.f, i64 4), ptr noundef nonnull align 1 dereferenceable(5) @.str.lit.208, i64 5, i1 false)
  store i32 4, ptr @__bucle.src.1.f, align 8, !tbaa !9
  %hdr.i249 = getelementptr i8, ptr %305, i64 -16
  %rc.i250 = load i64, ptr %hdr.i249, align 8
  %rc1.i251 = add i64 %rc.i250, -1
  store i64 %rc1.i251, ptr %hdr.i249, align 8
  %310 = icmp eq i64 %rc1.i251, 0
  br i1 %310, label %do_free.i252, label %bucle_arc_release.exit264

do_free.i252:                                     ; preds = %bucle_arc_release.exit247
  %tidp.i253 = getelementptr i8, ptr %305, i64 -8
  %tid.i254 = load i32, ptr %tidp.i253, align 4
  %311 = add i32 %tid.i254, -1
  %312 = icmp ult i32 %311, 63
  br i1 %312, label %lookup_desc.i256, label %skip_dtor.i255

lookup_desc.i256:                                 ; preds = %do_free.i252
  %idx.i257 = zext nneg i32 %tid.i254 to i64
  %slot.i258 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i257
  %desc.i259 = load ptr, ptr %slot.i258, align 8
  %313 = icmp eq ptr %desc.i259, null
  br i1 %313, label %skip_dtor.i255, label %read_dtor.i260

read_dtor.i260:                                   ; preds = %lookup_desc.i256
  %dtorp.i261 = getelementptr inbounds nuw i8, ptr %desc.i259, i64 16
  %dtor.i262 = load ptr, ptr %dtorp.i261, align 8
  %314 = icmp eq ptr %dtor.i262, null
  br i1 %314, label %skip_dtor.i255, label %call_dtor.i263

call_dtor.i263:                                   ; preds = %read_dtor.i260
  tail call void %dtor.i262(ptr nonnull %305)
  br label %skip_dtor.i255

skip_dtor.i255:                                   ; preds = %call_dtor.i263, %read_dtor.i260, %lookup_desc.i256, %do_free.i252
  tail call void @bucle_pool_free(ptr %hdr.i249)
  br label %bucle_arc_release.exit264

bucle_arc_release.exit264:                        ; preds = %bucle_arc_release.exit247, %skip_dtor.i255
  %315 = load i32, ptr @__bucle.src.1.f, align 8, !tbaa !9
  %316 = zext i32 %315 to i64
  %317 = icmp ugt i32 %315, 1
  br i1 %317, label %bucle_string_view_index.exit267, label %318

318:                                              ; preds = %bucle_arc_release.exit264
  tail call fastcc void @string_index_error(i64 noundef 2, i64 noundef %316)
  unreachable

bucle_string_view_index.exit267:                  ; preds = %bucle_arc_release.exit264
  store i8 88, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.f, i64 5), align 1, !tbaa !23
  %319 = icmp ugt i32 %315, 3
  br i1 %319, label %bucle_string_view_set_index.exit270, label %320

320:                                              ; preds = %bucle_string_view_index.exit267
  tail call fastcc void @string_index_error(i64 noundef 4, i64 noundef %316)
  unreachable

bucle_string_view_set_index.exit270:              ; preds = %bucle_string_view_index.exit267
  %321 = load i8, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.f, i64 4), align 4, !tbaa !23
  %322 = load i8, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.f, i64 7), align 1, !tbaa !23
  store i8 %322, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.f, i64 4), align 4, !tbaa !23
  store i8 %321, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.f, i64 7), align 1, !tbaa !23
  %323 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.44, ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @__bucle.src.1.f, i64 4)) #29
  %putchar.i271 = tail call i32 @putchar(i32 10)
  store i64 0, ptr @__bucle.src.1.r, align 8
  %324 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 5)
  %325 = getelementptr inbounds nuw i8, ptr %324, i64 16
  %326 = load ptr, ptr %325, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(5) %326, ptr noundef nonnull align 1 dereferenceable(5) @.str.lit.242, i64 5, i1 false)
  %327 = load ptr, ptr %325, align 8, !tbaa !18
  %328 = getelementptr inbounds nuw i8, ptr %327, i64 5
  store i8 0, ptr %328, align 1, !tbaa !23
  store i64 5, ptr %324, align 8, !tbaa !24
  %hdr.i273 = getelementptr i8, ptr %324, i64 -16
  %rc.i274 = load i64, ptr %hdr.i273, align 8
  %329 = add i64 %rc.i274, 1
  store i64 %329, ptr %hdr.i273, align 8
  %330 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 8), align 8
  %331 = icmp eq ptr %330, null
  br i1 %331, label %bucle_arc_release.exit291, label %do_release.i275

do_release.i275:                                  ; preds = %bucle_string_view_set_index.exit270
  %hdr.i276 = getelementptr i8, ptr %330, i64 -16
  %rc.i277 = load i64, ptr %hdr.i276, align 4
  %rc1.i278 = add i64 %rc.i277, -1
  store i64 %rc1.i278, ptr %hdr.i276, align 4
  %332 = icmp eq i64 %rc1.i278, 0
  br i1 %332, label %do_free.i279, label %bucle_arc_release.exit291

do_free.i279:                                     ; preds = %do_release.i275
  %tidp.i280 = getelementptr i8, ptr %330, i64 -8
  %tid.i281 = load i32, ptr %tidp.i280, align 4
  %333 = add i32 %tid.i281, -1
  %334 = icmp ult i32 %333, 63
  br i1 %334, label %lookup_desc.i283, label %skip_dtor.i282

lookup_desc.i283:                                 ; preds = %do_free.i279
  %idx.i284 = zext nneg i32 %tid.i281 to i64
  %slot.i285 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i284
  %desc.i286 = load ptr, ptr %slot.i285, align 8
  %335 = icmp eq ptr %desc.i286, null
  br i1 %335, label %skip_dtor.i282, label %read_dtor.i287

read_dtor.i287:                                   ; preds = %lookup_desc.i283
  %dtorp.i288 = getelementptr inbounds nuw i8, ptr %desc.i286, i64 16
  %dtor.i289 = load ptr, ptr %dtorp.i288, align 8
  %336 = icmp eq ptr %dtor.i289, null
  br i1 %336, label %skip_dtor.i282, label %call_dtor.i290

call_dtor.i290:                                   ; preds = %read_dtor.i287
  tail call void %dtor.i289(ptr nonnull %330)
  br label %skip_dtor.i282

skip_dtor.i282:                                   ; preds = %call_dtor.i290, %read_dtor.i287, %lookup_desc.i283, %do_free.i279
  tail call void @bucle_pool_free(ptr %hdr.i276)
  br label %bucle_arc_release.exit291

bucle_arc_release.exit291:                        ; preds = %bucle_string_view_set_index.exit270, %do_release.i275, %skip_dtor.i282
  store ptr %324, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 8), align 8
  %rc.i294 = load i64, ptr %hdr.i273, align 4
  %rc1.i295 = add i64 %rc.i294, -1
  store i64 %rc1.i295, ptr %hdr.i273, align 4
  %337 = icmp eq i64 %rc1.i295, 0
  br i1 %337, label %do_free.i296, label %bucle_arc_release.exit308

do_free.i296:                                     ; preds = %bucle_arc_release.exit291
  %tidp.i297 = getelementptr i8, ptr %324, i64 -8
  %tid.i298 = load i32, ptr %tidp.i297, align 4
  %338 = add i32 %tid.i298, -1
  %339 = icmp ult i32 %338, 63
  br i1 %339, label %lookup_desc.i300, label %skip_dtor.i299

lookup_desc.i300:                                 ; preds = %do_free.i296
  %idx.i301 = zext nneg i32 %tid.i298 to i64
  %slot.i302 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i301
  %desc.i303 = load ptr, ptr %slot.i302, align 8
  %340 = icmp eq ptr %desc.i303, null
  br i1 %340, label %skip_dtor.i299, label %read_dtor.i304

read_dtor.i304:                                   ; preds = %lookup_desc.i300
  %dtorp.i305 = getelementptr inbounds nuw i8, ptr %desc.i303, i64 16
  %dtor.i306 = load ptr, ptr %dtorp.i305, align 8
  %341 = icmp eq ptr %dtor.i306, null
  br i1 %341, label %skip_dtor.i299, label %call_dtor.i307

call_dtor.i307:                                   ; preds = %read_dtor.i304
  tail call void %dtor.i306(ptr nonnull %324)
  br label %skip_dtor.i299

skip_dtor.i299:                                   ; preds = %call_dtor.i307, %read_dtor.i304, %lookup_desc.i300, %do_free.i296
  tail call void @bucle_pool_free(ptr %hdr.i273)
  br label %bucle_arc_release.exit308

bucle_arc_release.exit308:                        ; preds = %bucle_arc_release.exit291, %skip_dtor.i299
  %342 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 8), align 8
  %343 = icmp eq ptr %342, null
  br i1 %343, label %bucle_string_arc_length.exit310.thread, label %bucle_string_arc_length.exit310

bucle_string_arc_length.exit310:                  ; preds = %bucle_arc_release.exit308
  %344 = load i64, ptr %342, align 8, !tbaa !24
  %345 = icmp sgt i64 %344, 0
  br i1 %345, label %bucle_arc_refcount.exit.i312, label %bucle_string_arc_length.exit310.thread

bucle_string_arc_length.exit310.thread:           ; preds = %bucle_arc_release.exit308, %bucle_string_arc_length.exit310
  %346 = phi i64 [ %344, %bucle_string_arc_length.exit310 ], [ 0, %bucle_arc_release.exit308 ]
  tail call fastcc void @string_index_error(i64 noundef 1, i64 noundef %346)
  unreachable

bucle_arc_refcount.exit.i312:                     ; preds = %bucle_string_arc_length.exit310
  %hdr.i.i313 = getelementptr i8, ptr %342, i64 -16
  %347 = load i64, ptr %hdr.i.i313, align 4
  %348 = icmp eq i64 %347, 1
  br i1 %348, label %bucle_string_arc_length.exit331, label %do_release.i.i314

do_release.i.i314:                                ; preds = %bucle_arc_refcount.exit.i312
  %349 = getelementptr inbounds nuw i8, ptr %342, i64 16
  %350 = load ptr, ptr %349, align 8, !tbaa !18
  %351 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %344)
  %352 = getelementptr inbounds nuw i8, ptr %351, i64 16
  %353 = load ptr, ptr %352, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %353, ptr readonly align 1 %350, i64 %344, i1 false)
  %354 = load ptr, ptr %352, align 8, !tbaa !18
  %355 = getelementptr inbounds nuw i8, ptr %354, i64 %344
  store i8 0, ptr %355, align 1, !tbaa !23
  store i64 %344, ptr %351, align 8, !tbaa !24
  %rc.i.i315 = load i64, ptr %hdr.i.i313, align 8
  %rc1.i.i316 = add i64 %rc.i.i315, -1
  store i64 %rc1.i.i316, ptr %hdr.i.i313, align 8
  %356 = icmp eq i64 %rc1.i.i316, 0
  br i1 %356, label %do_free.i.i317, label %bucle_string_arc_length.exit331

do_free.i.i317:                                   ; preds = %do_release.i.i314
  %tidp.i.i318 = getelementptr i8, ptr %342, i64 -8
  %tid.i.i319 = load i32, ptr %tidp.i.i318, align 4
  %357 = add i32 %tid.i.i319, -1
  %358 = icmp ult i32 %357, 63
  br i1 %358, label %lookup_desc.i.i321, label %skip_dtor.i.i320

lookup_desc.i.i321:                               ; preds = %do_free.i.i317
  %idx.i.i322 = zext nneg i32 %tid.i.i319 to i64
  %slot.i.i323 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i322
  %desc.i.i324 = load ptr, ptr %slot.i.i323, align 8
  %359 = icmp eq ptr %desc.i.i324, null
  br i1 %359, label %skip_dtor.i.i320, label %read_dtor.i.i325

read_dtor.i.i325:                                 ; preds = %lookup_desc.i.i321
  %dtorp.i.i326 = getelementptr inbounds nuw i8, ptr %desc.i.i324, i64 16
  %dtor.i.i327 = load ptr, ptr %dtorp.i.i326, align 8
  %360 = icmp eq ptr %dtor.i.i327, null
  br i1 %360, label %skip_dtor.i.i320, label %call_dtor.i.i328

call_dtor.i.i328:                                 ; preds = %read_dtor.i.i325
  tail call void %dtor.i.i327(ptr nonnull %342) #29
  br label %skip_dtor.i.i320

skip_dtor.i.i320:                                 ; preds = %call_dtor.i.i328, %read_dtor.i.i325, %lookup_desc.i.i321, %do_free.i.i317
  tail call void @bucle_pool_free(ptr %hdr.i.i313)
  br label %bucle_string_arc_length.exit331

bucle_string_arc_length.exit331:                  ; preds = %bucle_arc_refcount.exit.i312, %do_release.i.i314, %skip_dtor.i.i320
  %361 = phi ptr [ %351, %skip_dtor.i.i320 ], [ %342, %bucle_arc_refcount.exit.i312 ], [ %351, %do_release.i.i314 ]
  store ptr %361, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 8), align 8
  %362 = load i64, ptr %361, align 8, !tbaa !24
  %363 = icmp sgt i64 %362, 0
  br i1 %363, label %bucle_string_view_set_index.exit332, label %364

364:                                              ; preds = %bucle_string_arc_length.exit331
  tail call fastcc void @string_index_error(i64 noundef 1, i64 noundef %362)
  unreachable

bucle_string_view_set_index.exit332:              ; preds = %bucle_string_arc_length.exit331
  %365 = getelementptr inbounds nuw i8, ptr %361, i64 16
  %366 = load ptr, ptr %365, align 8, !tbaa !18
  store i8 88, ptr %366, align 1, !tbaa !23
  %367 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 3)
  %368 = getelementptr inbounds nuw i8, ptr %367, i64 16
  %369 = load ptr, ptr %368, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(3) %369, ptr noundef nonnull align 1 dereferenceable(3) @.str.lit.263, i64 3, i1 false)
  %370 = load ptr, ptr %368, align 8, !tbaa !18
  %371 = getelementptr inbounds nuw i8, ptr %370, i64 3
  store i8 0, ptr %371, align 1, !tbaa !23
  store i64 3, ptr %367, align 8, !tbaa !24
  %hdr.i334 = getelementptr i8, ptr %367, i64 -16
  %rc.i335 = load i64, ptr %hdr.i334, align 8
  %372 = add i64 %rc.i335, 1
  store i64 %372, ptr %hdr.i334, align 8
  %373 = load ptr, ptr @__bucle.src.2.sa, align 8
  %374 = icmp eq ptr %373, null
  br i1 %374, label %bucle_arc_release.exit352, label %do_release.i336

do_release.i336:                                  ; preds = %bucle_string_view_set_index.exit332
  %hdr.i337 = getelementptr i8, ptr %373, i64 -16
  %rc.i338 = load i64, ptr %hdr.i337, align 4
  %rc1.i339 = add i64 %rc.i338, -1
  store i64 %rc1.i339, ptr %hdr.i337, align 4
  %375 = icmp eq i64 %rc1.i339, 0
  br i1 %375, label %do_free.i340, label %bucle_arc_release.exit352

do_free.i340:                                     ; preds = %do_release.i336
  %tidp.i341 = getelementptr i8, ptr %373, i64 -8
  %tid.i342 = load i32, ptr %tidp.i341, align 4
  %376 = add i32 %tid.i342, -1
  %377 = icmp ult i32 %376, 63
  br i1 %377, label %lookup_desc.i344, label %skip_dtor.i343

lookup_desc.i344:                                 ; preds = %do_free.i340
  %idx.i345 = zext nneg i32 %tid.i342 to i64
  %slot.i346 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i345
  %desc.i347 = load ptr, ptr %slot.i346, align 8
  %378 = icmp eq ptr %desc.i347, null
  br i1 %378, label %skip_dtor.i343, label %read_dtor.i348

read_dtor.i348:                                   ; preds = %lookup_desc.i344
  %dtorp.i349 = getelementptr inbounds nuw i8, ptr %desc.i347, i64 16
  %dtor.i350 = load ptr, ptr %dtorp.i349, align 8
  %379 = icmp eq ptr %dtor.i350, null
  br i1 %379, label %skip_dtor.i343, label %call_dtor.i351

call_dtor.i351:                                   ; preds = %read_dtor.i348
  tail call void %dtor.i350(ptr nonnull %373)
  br label %skip_dtor.i343

skip_dtor.i343:                                   ; preds = %call_dtor.i351, %read_dtor.i348, %lookup_desc.i344, %do_free.i340
  tail call void @bucle_pool_free(ptr %hdr.i337)
  br label %bucle_arc_release.exit352

bucle_arc_release.exit352:                        ; preds = %bucle_string_view_set_index.exit332, %do_release.i336, %skip_dtor.i343
  store ptr %367, ptr @__bucle.src.2.sa, align 8
  %rc.i355 = load i64, ptr %hdr.i334, align 4
  %rc1.i356 = add i64 %rc.i355, -1
  store i64 %rc1.i356, ptr %hdr.i334, align 4
  %380 = icmp eq i64 %rc1.i356, 0
  br i1 %380, label %do_free.i357, label %bucle_arc_release.exit369

do_free.i357:                                     ; preds = %bucle_arc_release.exit352
  %tidp.i358 = getelementptr i8, ptr %367, i64 -8
  %tid.i359 = load i32, ptr %tidp.i358, align 4
  %381 = add i32 %tid.i359, -1
  %382 = icmp ult i32 %381, 63
  br i1 %382, label %lookup_desc.i361, label %skip_dtor.i360

lookup_desc.i361:                                 ; preds = %do_free.i357
  %idx.i362 = zext nneg i32 %tid.i359 to i64
  %slot.i363 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i362
  %desc.i364 = load ptr, ptr %slot.i363, align 8
  %383 = icmp eq ptr %desc.i364, null
  br i1 %383, label %skip_dtor.i360, label %read_dtor.i365

read_dtor.i365:                                   ; preds = %lookup_desc.i361
  %dtorp.i366 = getelementptr inbounds nuw i8, ptr %desc.i364, i64 16
  %dtor.i367 = load ptr, ptr %dtorp.i366, align 8
  %384 = icmp eq ptr %dtor.i367, null
  br i1 %384, label %skip_dtor.i360, label %call_dtor.i368

call_dtor.i368:                                   ; preds = %read_dtor.i365
  tail call void %dtor.i367(ptr nonnull %367)
  br label %skip_dtor.i360

skip_dtor.i360:                                   ; preds = %call_dtor.i368, %read_dtor.i365, %lookup_desc.i361, %do_free.i357
  tail call void @bucle_pool_free(ptr %hdr.i334)
  br label %bucle_arc_release.exit369

bucle_arc_release.exit369:                        ; preds = %bucle_arc_release.exit352, %skip_dtor.i360
  %385 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 3)
  %386 = getelementptr inbounds nuw i8, ptr %385, i64 16
  %387 = load ptr, ptr %386, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(3) %387, ptr noundef nonnull align 1 dereferenceable(3) @.str.lit.273, i64 3, i1 false)
  %388 = load ptr, ptr %386, align 8, !tbaa !18
  %389 = getelementptr inbounds nuw i8, ptr %388, i64 3
  store i8 0, ptr %389, align 1, !tbaa !23
  store i64 3, ptr %385, align 8, !tbaa !24
  %hdr.i371 = getelementptr i8, ptr %385, i64 -16
  %rc.i372 = load i64, ptr %hdr.i371, align 8
  %390 = add i64 %rc.i372, 1
  store i64 %390, ptr %hdr.i371, align 8
  %391 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.2.sa, i64 8), align 8
  %392 = icmp eq ptr %391, null
  br i1 %392, label %bucle_arc_release.exit389, label %do_release.i373

do_release.i373:                                  ; preds = %bucle_arc_release.exit369
  %hdr.i374 = getelementptr i8, ptr %391, i64 -16
  %rc.i375 = load i64, ptr %hdr.i374, align 4
  %rc1.i376 = add i64 %rc.i375, -1
  store i64 %rc1.i376, ptr %hdr.i374, align 4
  %393 = icmp eq i64 %rc1.i376, 0
  br i1 %393, label %do_free.i377, label %bucle_arc_release.exit389

do_free.i377:                                     ; preds = %do_release.i373
  %tidp.i378 = getelementptr i8, ptr %391, i64 -8
  %tid.i379 = load i32, ptr %tidp.i378, align 4
  %394 = add i32 %tid.i379, -1
  %395 = icmp ult i32 %394, 63
  br i1 %395, label %lookup_desc.i381, label %skip_dtor.i380

lookup_desc.i381:                                 ; preds = %do_free.i377
  %idx.i382 = zext nneg i32 %tid.i379 to i64
  %slot.i383 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i382
  %desc.i384 = load ptr, ptr %slot.i383, align 8
  %396 = icmp eq ptr %desc.i384, null
  br i1 %396, label %skip_dtor.i380, label %read_dtor.i385

read_dtor.i385:                                   ; preds = %lookup_desc.i381
  %dtorp.i386 = getelementptr inbounds nuw i8, ptr %desc.i384, i64 16
  %dtor.i387 = load ptr, ptr %dtorp.i386, align 8
  %397 = icmp eq ptr %dtor.i387, null
  br i1 %397, label %skip_dtor.i380, label %call_dtor.i388

call_dtor.i388:                                   ; preds = %read_dtor.i385
  tail call void %dtor.i387(ptr nonnull %391)
  br label %skip_dtor.i380

skip_dtor.i380:                                   ; preds = %call_dtor.i388, %read_dtor.i385, %lookup_desc.i381, %do_free.i377
  tail call void @bucle_pool_free(ptr %hdr.i374)
  br label %bucle_arc_release.exit389

bucle_arc_release.exit389:                        ; preds = %bucle_arc_release.exit369, %do_release.i373, %skip_dtor.i380
  store ptr %385, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.2.sa, i64 8), align 8
  %rc.i392 = load i64, ptr %hdr.i371, align 4
  %rc1.i393 = add i64 %rc.i392, -1
  store i64 %rc1.i393, ptr %hdr.i371, align 4
  %398 = icmp eq i64 %rc1.i393, 0
  br i1 %398, label %do_free.i394, label %bucle_arc_release.exit406

do_free.i394:                                     ; preds = %bucle_arc_release.exit389
  %tidp.i395 = getelementptr i8, ptr %385, i64 -8
  %tid.i396 = load i32, ptr %tidp.i395, align 4
  %399 = add i32 %tid.i396, -1
  %400 = icmp ult i32 %399, 63
  br i1 %400, label %lookup_desc.i398, label %skip_dtor.i397

lookup_desc.i398:                                 ; preds = %do_free.i394
  %idx.i399 = zext nneg i32 %tid.i396 to i64
  %slot.i400 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i399
  %desc.i401 = load ptr, ptr %slot.i400, align 8
  %401 = icmp eq ptr %desc.i401, null
  br i1 %401, label %skip_dtor.i397, label %read_dtor.i402

read_dtor.i402:                                   ; preds = %lookup_desc.i398
  %dtorp.i403 = getelementptr inbounds nuw i8, ptr %desc.i401, i64 16
  %dtor.i404 = load ptr, ptr %dtorp.i403, align 8
  %402 = icmp eq ptr %dtor.i404, null
  br i1 %402, label %skip_dtor.i397, label %call_dtor.i405

call_dtor.i405:                                   ; preds = %read_dtor.i402
  tail call void %dtor.i404(ptr nonnull %385)
  br label %skip_dtor.i397

skip_dtor.i397:                                   ; preds = %call_dtor.i405, %read_dtor.i402, %lookup_desc.i398, %do_free.i394
  tail call void @bucle_pool_free(ptr %hdr.i371)
  br label %bucle_arc_release.exit406

bucle_arc_release.exit406:                        ; preds = %bucle_arc_release.exit389, %skip_dtor.i397
  %403 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.2.sa, i64 8), align 8
  %404 = icmp eq ptr %403, null
  br i1 %404, label %bucle_string_arc_length.exit408.thread, label %bucle_string_arc_length.exit408

bucle_string_arc_length.exit408:                  ; preds = %bucle_arc_release.exit406
  %405 = load i64, ptr %403, align 8, !tbaa !24
  %406 = icmp sgt i64 %405, 2
  br i1 %406, label %bucle_arc_refcount.exit.i410, label %bucle_string_arc_length.exit408.thread

bucle_string_arc_length.exit408.thread:           ; preds = %bucle_arc_release.exit406, %bucle_string_arc_length.exit408
  %407 = phi i64 [ %405, %bucle_string_arc_length.exit408 ], [ 0, %bucle_arc_release.exit406 ]
  tail call fastcc void @string_index_error(i64 noundef 3, i64 noundef %407)
  unreachable

bucle_arc_refcount.exit.i410:                     ; preds = %bucle_string_arc_length.exit408
  %408 = getelementptr inbounds nuw i8, ptr %403, i64 16
  %409 = load ptr, ptr %408, align 8, !tbaa !18
  %410 = getelementptr inbounds nuw i8, ptr %409, i64 2
  %411 = load i8, ptr %410, align 1, !tbaa !23
  %412 = add i8 %411, 1
  %hdr.i.i411 = getelementptr i8, ptr %403, i64 -16
  %413 = load i64, ptr %hdr.i.i411, align 8
  %414 = icmp eq i64 %413, 1
  br i1 %414, label %bucle_string_arc_length.exit429, label %do_release.i.i412

do_release.i.i412:                                ; preds = %bucle_arc_refcount.exit.i410
  %415 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %405)
  %416 = getelementptr inbounds nuw i8, ptr %415, i64 16
  %417 = load ptr, ptr %416, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %417, ptr nonnull readonly align 1 %409, i64 %405, i1 false)
  %418 = load ptr, ptr %416, align 8, !tbaa !18
  %419 = getelementptr inbounds nuw i8, ptr %418, i64 %405
  store i8 0, ptr %419, align 1, !tbaa !23
  store i64 %405, ptr %415, align 8, !tbaa !24
  %rc.i.i413 = load i64, ptr %hdr.i.i411, align 4
  %rc1.i.i414 = add i64 %rc.i.i413, -1
  store i64 %rc1.i.i414, ptr %hdr.i.i411, align 4
  %420 = icmp eq i64 %rc1.i.i414, 0
  br i1 %420, label %do_free.i.i415, label %bucle_string_arc_length.exit429

do_free.i.i415:                                   ; preds = %do_release.i.i412
  %tidp.i.i416 = getelementptr i8, ptr %403, i64 -8
  %tid.i.i417 = load i32, ptr %tidp.i.i416, align 4
  %421 = add i32 %tid.i.i417, -1
  %422 = icmp ult i32 %421, 63
  br i1 %422, label %lookup_desc.i.i419, label %skip_dtor.i.i418

lookup_desc.i.i419:                               ; preds = %do_free.i.i415
  %idx.i.i420 = zext nneg i32 %tid.i.i417 to i64
  %slot.i.i421 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i420
  %desc.i.i422 = load ptr, ptr %slot.i.i421, align 8
  %423 = icmp eq ptr %desc.i.i422, null
  br i1 %423, label %skip_dtor.i.i418, label %read_dtor.i.i423

read_dtor.i.i423:                                 ; preds = %lookup_desc.i.i419
  %dtorp.i.i424 = getelementptr inbounds nuw i8, ptr %desc.i.i422, i64 16
  %dtor.i.i425 = load ptr, ptr %dtorp.i.i424, align 8
  %424 = icmp eq ptr %dtor.i.i425, null
  br i1 %424, label %skip_dtor.i.i418, label %call_dtor.i.i426

call_dtor.i.i426:                                 ; preds = %read_dtor.i.i423
  tail call void %dtor.i.i425(ptr nonnull %403) #29
  br label %skip_dtor.i.i418

skip_dtor.i.i418:                                 ; preds = %call_dtor.i.i426, %read_dtor.i.i423, %lookup_desc.i.i419, %do_free.i.i415
  tail call void @bucle_pool_free(ptr %hdr.i.i411)
  br label %bucle_string_arc_length.exit429

bucle_string_arc_length.exit429:                  ; preds = %bucle_arc_refcount.exit.i410, %do_release.i.i412, %skip_dtor.i.i418
  %425 = phi ptr [ %415, %skip_dtor.i.i418 ], [ %403, %bucle_arc_refcount.exit.i410 ], [ %415, %do_release.i.i412 ]
  store ptr %425, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.2.sa, i64 8), align 8
  %426 = load i64, ptr %425, align 8, !tbaa !24
  %427 = icmp sgt i64 %426, 2
  br i1 %427, label %bucle_string_view_set_index.exit430, label %428

428:                                              ; preds = %bucle_string_arc_length.exit429
  tail call fastcc void @string_index_error(i64 noundef 3, i64 noundef %426)
  unreachable

bucle_string_view_set_index.exit430:              ; preds = %bucle_string_arc_length.exit429
  %429 = getelementptr inbounds nuw i8, ptr %425, i64 16
  %430 = load ptr, ptr %429, align 8, !tbaa !18
  %431 = getelementptr inbounds nuw i8, ptr %430, i64 2
  store i8 %412, ptr %431, align 1, !tbaa !23
  %432 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 8), align 8
  %433 = icmp eq ptr %432, null
  br i1 %433, label %write_cstr.exit431, label %434

434:                                              ; preds = %bucle_string_view_set_index.exit430
  %435 = getelementptr inbounds nuw i8, ptr %432, i64 16
  %436 = load ptr, ptr %435, align 8, !tbaa !18
  br label %write_cstr.exit431

write_cstr.exit431:                               ; preds = %bucle_string_view_set_index.exit430, %434
  %437 = phi ptr [ %436, %434 ], [ @kPascalEmptyStringData, %bucle_string_view_set_index.exit430 ]
  %438 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.44, ptr noundef %437) #29
  %439 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %440 = getelementptr inbounds nuw i8, ptr %439, i64 16
  %441 = load ptr, ptr %440, align 8, !tbaa !18
  store i8 32, ptr %441, align 1
  %442 = load ptr, ptr %440, align 8, !tbaa !18
  %443 = getelementptr inbounds nuw i8, ptr %442, i64 1
  store i8 0, ptr %443, align 1, !tbaa !23
  store i64 1, ptr %439, align 8, !tbaa !24
  %444 = load ptr, ptr %440, align 8, !tbaa !18
  %445 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.44, ptr noundef %444) #29
  %446 = load ptr, ptr @__bucle.src.2.sa, align 8
  %447 = icmp eq ptr %446, null
  br i1 %447, label %write_cstr.exit432, label %448

448:                                              ; preds = %write_cstr.exit431
  %449 = getelementptr inbounds nuw i8, ptr %446, i64 16
  %450 = load ptr, ptr %449, align 8, !tbaa !18
  br label %write_cstr.exit432

write_cstr.exit432:                               ; preds = %write_cstr.exit431, %448
  %451 = phi ptr [ %450, %448 ], [ @kPascalEmptyStringData, %write_cstr.exit431 ]
  %452 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.44, ptr noundef %451) #29
  %453 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %454 = getelementptr inbounds nuw i8, ptr %453, i64 16
  %455 = load ptr, ptr %454, align 8, !tbaa !18
  store i8 32, ptr %455, align 1
  %456 = load ptr, ptr %454, align 8, !tbaa !18
  %457 = getelementptr inbounds nuw i8, ptr %456, i64 1
  store i8 0, ptr %457, align 1, !tbaa !23
  store i64 1, ptr %453, align 8, !tbaa !24
  %458 = load ptr, ptr %454, align 8, !tbaa !18
  %459 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.44, ptr noundef %458) #29
  %460 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.2.sa, i64 8), align 8
  %461 = icmp eq ptr %460, null
  br i1 %461, label %write_cstr.exit433, label %462

462:                                              ; preds = %write_cstr.exit432
  %463 = getelementptr inbounds nuw i8, ptr %460, i64 16
  %464 = load ptr, ptr %463, align 8, !tbaa !18
  br label %write_cstr.exit433

write_cstr.exit433:                               ; preds = %write_cstr.exit432, %462
  %465 = phi ptr [ %464, %462 ], [ @kPascalEmptyStringData, %write_cstr.exit432 ]
  %466 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.44, ptr noundef %465) #29
  %putchar.i434 = tail call i32 @putchar(i32 10)
  %hdr.i436 = getelementptr i8, ptr %453, i64 -16
  %rc.i437 = load i64, ptr %hdr.i436, align 4
  %rc1.i438 = add i64 %rc.i437, -1
  store i64 %rc1.i438, ptr %hdr.i436, align 4
  %467 = icmp eq i64 %rc1.i438, 0
  br i1 %467, label %do_free.i439, label %bucle_arc_release.exit451

do_free.i439:                                     ; preds = %write_cstr.exit433
  %tidp.i440 = getelementptr i8, ptr %453, i64 -8
  %tid.i441 = load i32, ptr %tidp.i440, align 4
  %468 = add i32 %tid.i441, -1
  %469 = icmp ult i32 %468, 63
  br i1 %469, label %lookup_desc.i443, label %skip_dtor.i442

lookup_desc.i443:                                 ; preds = %do_free.i439
  %idx.i444 = zext nneg i32 %tid.i441 to i64
  %slot.i445 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i444
  %desc.i446 = load ptr, ptr %slot.i445, align 8
  %470 = icmp eq ptr %desc.i446, null
  br i1 %470, label %skip_dtor.i442, label %read_dtor.i447

read_dtor.i447:                                   ; preds = %lookup_desc.i443
  %dtorp.i448 = getelementptr inbounds nuw i8, ptr %desc.i446, i64 16
  %dtor.i449 = load ptr, ptr %dtorp.i448, align 8
  %471 = icmp eq ptr %dtor.i449, null
  br i1 %471, label %skip_dtor.i442, label %call_dtor.i450

call_dtor.i450:                                   ; preds = %read_dtor.i447
  tail call void %dtor.i449(ptr nonnull %453)
  br label %skip_dtor.i442

skip_dtor.i442:                                   ; preds = %call_dtor.i450, %read_dtor.i447, %lookup_desc.i443, %do_free.i439
  tail call void @bucle_pool_free(ptr %hdr.i436)
  br label %bucle_arc_release.exit451

bucle_arc_release.exit451:                        ; preds = %write_cstr.exit433, %skip_dtor.i442
  %hdr.i453 = getelementptr i8, ptr %439, i64 -16
  %rc.i454 = load i64, ptr %hdr.i453, align 4
  %rc1.i455 = add i64 %rc.i454, -1
  store i64 %rc1.i455, ptr %hdr.i453, align 4
  %472 = icmp eq i64 %rc1.i455, 0
  br i1 %472, label %do_free.i456, label %bucle_arc_release.exit468

do_free.i456:                                     ; preds = %bucle_arc_release.exit451
  %tidp.i457 = getelementptr i8, ptr %439, i64 -8
  %tid.i458 = load i32, ptr %tidp.i457, align 4
  %473 = add i32 %tid.i458, -1
  %474 = icmp ult i32 %473, 63
  br i1 %474, label %lookup_desc.i460, label %skip_dtor.i459

lookup_desc.i460:                                 ; preds = %do_free.i456
  %idx.i461 = zext nneg i32 %tid.i458 to i64
  %slot.i462 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i461
  %desc.i463 = load ptr, ptr %slot.i462, align 8
  %475 = icmp eq ptr %desc.i463, null
  br i1 %475, label %skip_dtor.i459, label %read_dtor.i464

read_dtor.i464:                                   ; preds = %lookup_desc.i460
  %dtorp.i465 = getelementptr inbounds nuw i8, ptr %desc.i463, i64 16
  %dtor.i466 = load ptr, ptr %dtorp.i465, align 8
  %476 = icmp eq ptr %dtor.i466, null
  br i1 %476, label %skip_dtor.i459, label %call_dtor.i467

call_dtor.i467:                                   ; preds = %read_dtor.i464
  tail call void %dtor.i466(ptr nonnull %439)
  br label %skip_dtor.i459

skip_dtor.i459:                                   ; preds = %call_dtor.i467, %read_dtor.i464, %lookup_desc.i460, %do_free.i456
  tail call void @bucle_pool_free(ptr %hdr.i453)
  br label %bucle_arc_release.exit468

bucle_arc_release.exit468:                        ; preds = %bucle_arc_release.exit451, %skip_dtor.i459
  %477 = tail call dereferenceable_or_null(8) ptr @bucle_pool_malloc(i64 8)
  %478 = icmp eq ptr %477, null
  br i1 %478, label %oom.err0, label %oom.ok1

oom.err0:                                         ; preds = %bucle_arc_release.exit468
  tail call void @bucle_rt_out_of_memory(ptr nonnull @.str.lit.325)
  unreachable

oom.ok1:                                          ; preds = %bucle_arc_release.exit468
  store ptr null, ptr %477, align 8
  store ptr %477, ptr @__bucle.src.2.ps, align 8
  %479 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 4)
  %480 = getelementptr inbounds nuw i8, ptr %479, i64 16
  %481 = load ptr, ptr %480, align 8, !tbaa !18
  store i32 1885431144, ptr %481, align 1
  %482 = load ptr, ptr %480, align 8, !tbaa !18
  %483 = getelementptr inbounds nuw i8, ptr %482, i64 4
  store i8 0, ptr %483, align 1, !tbaa !23
  store i64 4, ptr %479, align 8, !tbaa !24
  %484 = load ptr, ptr @__bucle.src.2.ps, align 8
  %hdr.i470 = getelementptr i8, ptr %479, i64 -16
  %rc.i471 = load i64, ptr %hdr.i470, align 8
  %485 = add i64 %rc.i471, 1
  store i64 %485, ptr %hdr.i470, align 8
  %486 = load ptr, ptr %484, align 8
  %487 = icmp eq ptr %486, null
  br i1 %487, label %bucle_arc_release.exit488, label %do_release.i472

do_release.i472:                                  ; preds = %oom.ok1
  %hdr.i473 = getelementptr i8, ptr %486, i64 -16
  %rc.i474 = load i64, ptr %hdr.i473, align 4
  %rc1.i475 = add i64 %rc.i474, -1
  store i64 %rc1.i475, ptr %hdr.i473, align 4
  %488 = icmp eq i64 %rc1.i475, 0
  br i1 %488, label %do_free.i476, label %bucle_arc_release.exit488

do_free.i476:                                     ; preds = %do_release.i472
  %tidp.i477 = getelementptr i8, ptr %486, i64 -8
  %tid.i478 = load i32, ptr %tidp.i477, align 4
  %489 = add i32 %tid.i478, -1
  %490 = icmp ult i32 %489, 63
  br i1 %490, label %lookup_desc.i480, label %skip_dtor.i479

lookup_desc.i480:                                 ; preds = %do_free.i476
  %idx.i481 = zext nneg i32 %tid.i478 to i64
  %slot.i482 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i481
  %desc.i483 = load ptr, ptr %slot.i482, align 8
  %491 = icmp eq ptr %desc.i483, null
  br i1 %491, label %skip_dtor.i479, label %read_dtor.i484

read_dtor.i484:                                   ; preds = %lookup_desc.i480
  %dtorp.i485 = getelementptr inbounds nuw i8, ptr %desc.i483, i64 16
  %dtor.i486 = load ptr, ptr %dtorp.i485, align 8
  %492 = icmp eq ptr %dtor.i486, null
  br i1 %492, label %skip_dtor.i479, label %call_dtor.i487

call_dtor.i487:                                   ; preds = %read_dtor.i484
  tail call void %dtor.i486(ptr nonnull %486)
  br label %skip_dtor.i479

skip_dtor.i479:                                   ; preds = %call_dtor.i487, %read_dtor.i484, %lookup_desc.i480, %do_free.i476
  tail call void @bucle_pool_free(ptr %hdr.i473)
  br label %bucle_arc_release.exit488

bucle_arc_release.exit488:                        ; preds = %oom.ok1, %do_release.i472, %skip_dtor.i479
  store ptr %479, ptr %484, align 8
  %rc.i491 = load i64, ptr %hdr.i470, align 4
  %rc1.i492 = add i64 %rc.i491, -1
  store i64 %rc1.i492, ptr %hdr.i470, align 4
  %493 = icmp eq i64 %rc1.i492, 0
  br i1 %493, label %do_free.i493, label %bucle_arc_release.exit505

do_free.i493:                                     ; preds = %bucle_arc_release.exit488
  %tidp.i494 = getelementptr i8, ptr %479, i64 -8
  %tid.i495 = load i32, ptr %tidp.i494, align 4
  %494 = add i32 %tid.i495, -1
  %495 = icmp ult i32 %494, 63
  br i1 %495, label %lookup_desc.i497, label %skip_dtor.i496

lookup_desc.i497:                                 ; preds = %do_free.i493
  %idx.i498 = zext nneg i32 %tid.i495 to i64
  %slot.i499 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i498
  %desc.i500 = load ptr, ptr %slot.i499, align 8
  %496 = icmp eq ptr %desc.i500, null
  br i1 %496, label %skip_dtor.i496, label %read_dtor.i501

read_dtor.i501:                                   ; preds = %lookup_desc.i497
  %dtorp.i502 = getelementptr inbounds nuw i8, ptr %desc.i500, i64 16
  %dtor.i503 = load ptr, ptr %dtorp.i502, align 8
  %497 = icmp eq ptr %dtor.i503, null
  br i1 %497, label %skip_dtor.i496, label %call_dtor.i504

call_dtor.i504:                                   ; preds = %read_dtor.i501
  tail call void %dtor.i503(ptr nonnull %479)
  br label %skip_dtor.i496

skip_dtor.i496:                                   ; preds = %call_dtor.i504, %read_dtor.i501, %lookup_desc.i497, %do_free.i493
  tail call void @bucle_pool_free(ptr %hdr.i470)
  br label %bucle_arc_release.exit505

bucle_arc_release.exit505:                        ; preds = %bucle_arc_release.exit488, %skip_dtor.i496
  %498 = load ptr, ptr @__bucle.src.2.ps, align 8
  %499 = load ptr, ptr %498, align 8
  %500 = icmp eq ptr %499, null
  br i1 %500, label %bucle_string_arc_length.exit507.thread, label %bucle_string_arc_length.exit507

bucle_string_arc_length.exit507:                  ; preds = %bucle_arc_release.exit505
  %501 = load i64, ptr %499, align 8, !tbaa !24
  %502 = icmp sgt i64 %501, 3
  br i1 %502, label %bucle_arc_refcount.exit.i509, label %bucle_string_arc_length.exit507.thread

bucle_string_arc_length.exit507.thread:           ; preds = %bucle_arc_release.exit505, %bucle_string_arc_length.exit507
  %503 = phi i64 [ %501, %bucle_string_arc_length.exit507 ], [ 0, %bucle_arc_release.exit505 ]
  tail call fastcc void @string_index_error(i64 noundef 4, i64 noundef %503)
  unreachable

bucle_arc_refcount.exit.i509:                     ; preds = %bucle_string_arc_length.exit507
  %hdr.i.i510 = getelementptr i8, ptr %499, i64 -16
  %504 = load i64, ptr %hdr.i.i510, align 4
  %505 = icmp eq i64 %504, 1
  br i1 %505, label %bucle_string_arc_length.exit528, label %do_release.i.i511

do_release.i.i511:                                ; preds = %bucle_arc_refcount.exit.i509
  %506 = getelementptr inbounds nuw i8, ptr %499, i64 16
  %507 = load ptr, ptr %506, align 8, !tbaa !18
  %508 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %501)
  %509 = getelementptr inbounds nuw i8, ptr %508, i64 16
  %510 = load ptr, ptr %509, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %510, ptr readonly align 1 %507, i64 %501, i1 false)
  %511 = load ptr, ptr %509, align 8, !tbaa !18
  %512 = getelementptr inbounds nuw i8, ptr %511, i64 %501
  store i8 0, ptr %512, align 1, !tbaa !23
  store i64 %501, ptr %508, align 8, !tbaa !24
  %rc.i.i512 = load i64, ptr %hdr.i.i510, align 8
  %rc1.i.i513 = add i64 %rc.i.i512, -1
  store i64 %rc1.i.i513, ptr %hdr.i.i510, align 8
  %513 = icmp eq i64 %rc1.i.i513, 0
  br i1 %513, label %do_free.i.i514, label %bucle_string_arc_length.exit528

do_free.i.i514:                                   ; preds = %do_release.i.i511
  %tidp.i.i515 = getelementptr i8, ptr %499, i64 -8
  %tid.i.i516 = load i32, ptr %tidp.i.i515, align 4
  %514 = add i32 %tid.i.i516, -1
  %515 = icmp ult i32 %514, 63
  br i1 %515, label %lookup_desc.i.i518, label %skip_dtor.i.i517

lookup_desc.i.i518:                               ; preds = %do_free.i.i514
  %idx.i.i519 = zext nneg i32 %tid.i.i516 to i64
  %slot.i.i520 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i519
  %desc.i.i521 = load ptr, ptr %slot.i.i520, align 8
  %516 = icmp eq ptr %desc.i.i521, null
  br i1 %516, label %skip_dtor.i.i517, label %read_dtor.i.i522

read_dtor.i.i522:                                 ; preds = %lookup_desc.i.i518
  %dtorp.i.i523 = getelementptr inbounds nuw i8, ptr %desc.i.i521, i64 16
  %dtor.i.i524 = load ptr, ptr %dtorp.i.i523, align 8
  %517 = icmp eq ptr %dtor.i.i524, null
  br i1 %517, label %skip_dtor.i.i517, label %call_dtor.i.i525

call_dtor.i.i525:                                 ; preds = %read_dtor.i.i522
  tail call void %dtor.i.i524(ptr nonnull %499) #29
  br label %skip_dtor.i.i517

skip_dtor.i.i517:                                 ; preds = %call_dtor.i.i525, %read_dtor.i.i522, %lookup_desc.i.i518, %do_free.i.i514
  tail call void @bucle_pool_free(ptr %hdr.i.i510)
  br label %bucle_string_arc_length.exit528

bucle_string_arc_length.exit528:                  ; preds = %bucle_arc_refcount.exit.i509, %do_release.i.i511, %skip_dtor.i.i517
  %518 = phi ptr [ %508, %skip_dtor.i.i517 ], [ %499, %bucle_arc_refcount.exit.i509 ], [ %508, %do_release.i.i511 ]
  store ptr %518, ptr %498, align 8
  %519 = load i64, ptr %518, align 8, !tbaa !24
  %520 = icmp sgt i64 %519, 3
  br i1 %520, label %bucle_string_view_set_index.exit529, label %521

521:                                              ; preds = %bucle_string_arc_length.exit528
  tail call fastcc void @string_index_error(i64 noundef 4, i64 noundef %519)
  unreachable

bucle_string_view_set_index.exit529:              ; preds = %bucle_string_arc_length.exit528
  %522 = getelementptr inbounds nuw i8, ptr %518, i64 16
  %523 = load ptr, ptr %522, align 8, !tbaa !18
  %524 = getelementptr inbounds nuw i8, ptr %523, i64 3
  store i8 88, ptr %524, align 1, !tbaa !23
  %525 = load ptr, ptr @__bucle.src.2.ps, align 8
  %526 = load ptr, ptr %525, align 8
  %527 = icmp eq ptr %526, null
  br i1 %527, label %write_cstr.exit530, label %528

528:                                              ; preds = %bucle_string_view_set_index.exit529
  %529 = getelementptr inbounds nuw i8, ptr %526, i64 16
  %530 = load ptr, ptr %529, align 8, !tbaa !18
  br label %write_cstr.exit530

write_cstr.exit530:                               ; preds = %bucle_string_view_set_index.exit529, %528
  %531 = phi ptr [ %530, %528 ], [ @kPascalEmptyStringData, %bucle_string_view_set_index.exit529 ]
  %532 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.44, ptr noundef %531) #29
  %putchar.i531 = tail call i32 @putchar(i32 10)
  %533 = load ptr, ptr @__bucle.src.2.ps, align 8
  %534 = icmp eq ptr %533, null
  br i1 %534, label %dispose.done3, label %dispose.release2

dispose.release2:                                 ; preds = %write_cstr.exit530
  %535 = load ptr, ptr %533, align 8
  %536 = icmp eq ptr %535, null
  br i1 %536, label %dispose.done3, label %do_release.i532

do_release.i532:                                  ; preds = %dispose.release2
  %hdr.i533 = getelementptr i8, ptr %535, i64 -16
  %rc.i534 = load i64, ptr %hdr.i533, align 4
  %rc1.i535 = add i64 %rc.i534, -1
  store i64 %rc1.i535, ptr %hdr.i533, align 4
  %537 = icmp eq i64 %rc1.i535, 0
  br i1 %537, label %do_free.i536, label %dispose.done3

do_free.i536:                                     ; preds = %do_release.i532
  %tidp.i537 = getelementptr i8, ptr %535, i64 -8
  %tid.i538 = load i32, ptr %tidp.i537, align 4
  %538 = add i32 %tid.i538, -1
  %539 = icmp ult i32 %538, 63
  br i1 %539, label %lookup_desc.i540, label %skip_dtor.i539

lookup_desc.i540:                                 ; preds = %do_free.i536
  %idx.i541 = zext nneg i32 %tid.i538 to i64
  %slot.i542 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i541
  %desc.i543 = load ptr, ptr %slot.i542, align 8
  %540 = icmp eq ptr %desc.i543, null
  br i1 %540, label %skip_dtor.i539, label %read_dtor.i544

read_dtor.i544:                                   ; preds = %lookup_desc.i540
  %dtorp.i545 = getelementptr inbounds nuw i8, ptr %desc.i543, i64 16
  %dtor.i546 = load ptr, ptr %dtorp.i545, align 8
  %541 = icmp eq ptr %dtor.i546, null
  br i1 %541, label %skip_dtor.i539, label %call_dtor.i547

call_dtor.i547:                                   ; preds = %read_dtor.i544
  tail call void %dtor.i546(ptr nonnull %535)
  br label %skip_dtor.i539

skip_dtor.i539:                                   ; preds = %call_dtor.i547, %read_dtor.i544, %lookup_desc.i540, %do_free.i536
  tail call void @bucle_pool_free(ptr %hdr.i533)
  br label %dispose.done3

dispose.done3:                                    ; preds = %skip_dtor.i539, %do_release.i532, %dispose.release2, %write_cstr.exit530
  tail call void @bucle_pool_free(ptr %533)
  %542 = load ptr, ptr @__bucle.src.1.s, align 8
  %543 = icmp eq ptr %542, null
  br i1 %543, label %bucle_string_arc_length.exit.thread.i, label %bucle_string_arc_length.exit.i

bucle_string_arc_length.exit.i:                   ; preds = %dispose.done3
  %544 = load i64, ptr %542, align 8, !tbaa !24
  %545 = icmp sgt i64 %544, 1
  br i1 %545, label %bucle_arc_refcount.exit.i.i, label %bucle_string_arc_length.exit.thread.i

bucle_string_arc_length.exit.thread.i:            ; preds = %bucle_string_arc_length.exit.i, %dispose.done3
  %546 = phi i64 [ %544, %bucle_string_arc_length.exit.i ], [ 0, %dispose.done3 ]
  tail call fastcc void @string_index_error(i64 noundef 2, i64 noundef %546)
  unreachable

bucle_arc_refcount.exit.i.i:                      ; preds = %bucle_string_arc_length.exit.i
  %547 = getelementptr inbounds nuw i8, ptr %542, i64 16
  %548 = load ptr, ptr %547, align 8, !tbaa !18
  %549 = getelementptr inbounds nuw i8, ptr %548, i64 1
  %550 = load i8, ptr %549, align 1, !tbaa !23
  %hdr.i.i.i = getelementptr i8, ptr %542, i64 -16
  %551 = load i64, ptr %hdr.i.i.i, align 8
  %552 = icmp eq i64 %551, 1
  br i1 %552, label %bucle_string_arc_length.exit2.i, label %do_release.i.i.i

do_release.i.i.i:                                 ; preds = %bucle_arc_refcount.exit.i.i
  %553 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %544)
  %554 = getelementptr inbounds nuw i8, ptr %553, i64 16
  %555 = load ptr, ptr %554, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %555, ptr nonnull readonly align 1 %548, i64 %544, i1 false)
  %556 = load ptr, ptr %554, align 8, !tbaa !18
  %557 = getelementptr inbounds nuw i8, ptr %556, i64 %544
  store i8 0, ptr %557, align 1, !tbaa !23
  store i64 %544, ptr %553, align 8, !tbaa !24
  %rc.i.i.i = load i64, ptr %hdr.i.i.i, align 4
  %rc1.i.i.i = add i64 %rc.i.i.i, -1
  store i64 %rc1.i.i.i, ptr %hdr.i.i.i, align 4
  %558 = icmp eq i64 %rc1.i.i.i, 0
  br i1 %558, label %do_free.i.i.i, label %bucle_string_arc_length.exit2.i

do_free.i.i.i:                                    ; preds = %do_release.i.i.i
  %tidp.i.i.i = getelementptr i8, ptr %542, i64 -8
  %tid.i.i.i = load i32, ptr %tidp.i.i.i, align 4
  %559 = add i32 %tid.i.i.i, -1
  %560 = icmp ult i32 %559, 63
  br i1 %560, label %lookup_desc.i.i.i, label %skip_dtor.i.i.i

lookup_desc.i.i.i:                                ; preds = %do_free.i.i.i
  %idx.i.i.i = zext nneg i32 %tid.i.i.i to i64
  %slot.i.i.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i
  %desc.i.i.i = load ptr, ptr %slot.i.i.i, align 8
  %561 = icmp eq ptr %desc.i.i.i, null
  br i1 %561, label %skip_dtor.i.i.i, label %read_dtor.i.i.i

read_dtor.i.i.i:                                  ; preds = %lookup_desc.i.i.i
  %dtorp.i.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i.i, i64 16
  %dtor.i.i.i = load ptr, ptr %dtorp.i.i.i, align 8
  %562 = icmp eq ptr %dtor.i.i.i, null
  br i1 %562, label %skip_dtor.i.i.i, label %call_dtor.i.i.i

call_dtor.i.i.i:                                  ; preds = %read_dtor.i.i.i
  tail call void %dtor.i.i.i(ptr nonnull %542) #29
  br label %skip_dtor.i.i.i

skip_dtor.i.i.i:                                  ; preds = %call_dtor.i.i.i, %read_dtor.i.i.i, %lookup_desc.i.i.i, %do_free.i.i.i
  tail call void @bucle_pool_free(ptr %hdr.i.i.i)
  br label %bucle_string_arc_length.exit2.i

bucle_string_arc_length.exit2.i:                  ; preds = %skip_dtor.i.i.i, %do_release.i.i.i, %bucle_arc_refcount.exit.i.i
  %563 = phi ptr [ %553, %skip_dtor.i.i.i ], [ %542, %bucle_arc_refcount.exit.i.i ], [ %553, %do_release.i.i.i ]
  store ptr %563, ptr @__bucle.src.1.s, align 8
  %564 = load i64, ptr %563, align 8, !tbaa !24
  %565 = icmp sgt i64 %564, 1
  br i1 %565, label %__bucle.src.7.inplace.exit, label %566

566:                                              ; preds = %bucle_string_arc_length.exit2.i
  tail call fastcc void @string_index_error(i64 noundef 2, i64 noundef %564)
  unreachable

__bucle.src.7.inplace.exit:                       ; preds = %bucle_string_arc_length.exit2.i
  %567 = getelementptr inbounds nuw i8, ptr %563, i64 16
  %568 = load ptr, ptr %567, align 8, !tbaa !18
  %569 = add i8 %550, 1
  %570 = getelementptr inbounds nuw i8, ptr %568, i64 1
  store i8 %569, ptr %570, align 1, !tbaa !23
  %571 = load ptr, ptr @__bucle.src.1.s, align 8
  %572 = icmp eq ptr %571, null
  br i1 %572, label %bucle_string_arc_length.exit.thread.i552, label %bucle_string_arc_length.exit.i549

bucle_string_arc_length.exit.i549:                ; preds = %__bucle.src.7.inplace.exit
  %hdr.i.i550 = getelementptr i8, ptr %571, i64 -16
  %rc.i.i551 = load i64, ptr %hdr.i.i550, align 4
  %573 = add i64 %rc.i.i551, 1
  store i64 %573, ptr %hdr.i.i550, align 4
  %574 = load i64, ptr %571, align 8, !tbaa !24
  %575 = icmp sgt i64 %574, 0
  br i1 %575, label %bucle_arc_refcount.exit.i.i553, label %bucle_string_arc_length.exit.thread.i552

bucle_string_arc_length.exit.thread.i552:         ; preds = %bucle_string_arc_length.exit.i549, %__bucle.src.7.inplace.exit
  %576 = phi i64 [ %574, %bucle_string_arc_length.exit.i549 ], [ 0, %__bucle.src.7.inplace.exit ]
  tail call fastcc void @string_index_error(i64 noundef 1, i64 noundef %576)
  unreachable

bucle_arc_refcount.exit.i.i553:                   ; preds = %bucle_string_arc_length.exit.i549
  %577 = icmp eq i64 %rc.i.i551, 0
  br i1 %577, label %write_cstr.exit.i, label %do_release.i.i.i554

do_release.i.i.i554:                              ; preds = %bucle_arc_refcount.exit.i.i553
  %578 = getelementptr inbounds nuw i8, ptr %571, i64 16
  %579 = load ptr, ptr %578, align 8, !tbaa !18
  %580 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %574)
  %581 = getelementptr inbounds nuw i8, ptr %580, i64 16
  %582 = load ptr, ptr %581, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %582, ptr readonly align 1 %579, i64 %574, i1 false)
  %583 = load ptr, ptr %581, align 8, !tbaa !18
  %584 = getelementptr inbounds nuw i8, ptr %583, i64 %574
  store i8 0, ptr %584, align 1, !tbaa !23
  store i64 %574, ptr %580, align 8, !tbaa !24
  %rc.i.i.i555 = load i64, ptr %hdr.i.i550, align 8
  %rc1.i.i.i556 = add i64 %rc.i.i.i555, -1
  store i64 %rc1.i.i.i556, ptr %hdr.i.i550, align 8
  %585 = icmp eq i64 %rc1.i.i.i556, 0
  br i1 %585, label %do_free.i.i.i571, label %bucle_string_arc_length.exit5.i

do_free.i.i.i571:                                 ; preds = %do_release.i.i.i554
  %tidp.i.i.i572 = getelementptr i8, ptr %571, i64 -8
  %tid.i.i.i573 = load i32, ptr %tidp.i.i.i572, align 4
  %586 = add i32 %tid.i.i.i573, -1
  %587 = icmp ult i32 %586, 63
  br i1 %587, label %lookup_desc.i.i.i575, label %skip_dtor.i.i.i574

lookup_desc.i.i.i575:                             ; preds = %do_free.i.i.i571
  %idx.i.i.i576 = zext nneg i32 %tid.i.i.i573 to i64
  %slot.i.i.i577 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i576
  %desc.i.i.i578 = load ptr, ptr %slot.i.i.i577, align 8
  %588 = icmp eq ptr %desc.i.i.i578, null
  br i1 %588, label %skip_dtor.i.i.i574, label %read_dtor.i.i.i579

read_dtor.i.i.i579:                               ; preds = %lookup_desc.i.i.i575
  %dtorp.i.i.i580 = getelementptr inbounds nuw i8, ptr %desc.i.i.i578, i64 16
  %dtor.i.i.i581 = load ptr, ptr %dtorp.i.i.i580, align 8
  %589 = icmp eq ptr %dtor.i.i.i581, null
  br i1 %589, label %skip_dtor.i.i.i574, label %call_dtor.i.i.i582

call_dtor.i.i.i582:                               ; preds = %read_dtor.i.i.i579
  tail call void %dtor.i.i.i581(ptr nonnull %571) #29
  br label %skip_dtor.i.i.i574

skip_dtor.i.i.i574:                               ; preds = %call_dtor.i.i.i582, %read_dtor.i.i.i579, %lookup_desc.i.i.i575, %do_free.i.i.i571
  tail call void @bucle_pool_free(ptr %hdr.i.i550)
  br label %bucle_string_arc_length.exit5.i

bucle_string_arc_length.exit5.i:                  ; preds = %skip_dtor.i.i.i574, %do_release.i.i.i554
  %.pr.i = load i64, ptr %580, align 8, !tbaa !24
  %590 = icmp sgt i64 %.pr.i, 0
  br i1 %590, label %write_cstr.exit.i, label %591

591:                                              ; preds = %bucle_string_arc_length.exit5.i
  tail call fastcc void @string_index_error(i64 noundef 1, i64 noundef %.pr.i)
  unreachable

write_cstr.exit.i:                                ; preds = %bucle_string_arc_length.exit5.i, %bucle_arc_refcount.exit.i.i553
  %592 = phi ptr [ %580, %bucle_string_arc_length.exit5.i ], [ %571, %bucle_arc_refcount.exit.i.i553 ]
  %593 = getelementptr inbounds nuw i8, ptr %592, i64 16
  %594 = load ptr, ptr %593, align 8, !tbaa !18
  store i8 88, ptr %594, align 1, !tbaa !23
  %595 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 5)
  %596 = getelementptr inbounds nuw i8, ptr %595, i64 16
  %597 = load ptr, ptr %596, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(5) %597, ptr noundef nonnull align 1 dereferenceable(5) @.str.lit.67, i64 5, i1 false)
  %598 = load ptr, ptr %596, align 8, !tbaa !18
  %599 = getelementptr inbounds nuw i8, ptr %598, i64 5
  store i8 0, ptr %599, align 1, !tbaa !23
  store i64 5, ptr %595, align 8, !tbaa !24
  %600 = load ptr, ptr %596, align 8, !tbaa !18
  %601 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.44, ptr noundef %600) #29
  %602 = load ptr, ptr %593, align 8, !tbaa !18
  %603 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.44, ptr noundef %602) #29
  %putchar.i.i = tail call i32 @putchar(i32 10)
  %hdr.i6.i = getelementptr i8, ptr %595, i64 -16
  %rc.i7.i = load i64, ptr %hdr.i6.i, align 8
  %rc1.i.i557 = add i64 %rc.i7.i, -1
  store i64 %rc1.i.i557, ptr %hdr.i6.i, align 8
  %604 = icmp eq i64 %rc1.i.i557, 0
  br i1 %604, label %do_free.i.i559, label %do_release.i.i558

do_free.i.i559:                                   ; preds = %write_cstr.exit.i
  %tidp.i.i560 = getelementptr i8, ptr %595, i64 -8
  %tid.i.i561 = load i32, ptr %tidp.i.i560, align 4
  %605 = add i32 %tid.i.i561, -1
  %606 = icmp ult i32 %605, 63
  br i1 %606, label %lookup_desc.i.i563, label %skip_dtor.i.i562

lookup_desc.i.i563:                               ; preds = %do_free.i.i559
  %idx.i.i564 = zext nneg i32 %tid.i.i561 to i64
  %slot.i.i565 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i564
  %desc.i.i566 = load ptr, ptr %slot.i.i565, align 8
  %607 = icmp eq ptr %desc.i.i566, null
  br i1 %607, label %skip_dtor.i.i562, label %read_dtor.i.i567

read_dtor.i.i567:                                 ; preds = %lookup_desc.i.i563
  %dtorp.i.i568 = getelementptr inbounds nuw i8, ptr %desc.i.i566, i64 16
  %dtor.i.i569 = load ptr, ptr %dtorp.i.i568, align 8
  %608 = icmp eq ptr %dtor.i.i569, null
  br i1 %608, label %skip_dtor.i.i562, label %call_dtor.i.i570

call_dtor.i.i570:                                 ; preds = %read_dtor.i.i567
  tail call void %dtor.i.i569(ptr nonnull %595)
  br label %skip_dtor.i.i562

skip_dtor.i.i562:                                 ; preds = %call_dtor.i.i570, %read_dtor.i.i567, %lookup_desc.i.i563, %do_free.i.i559
  tail call void @bucle_pool_free(ptr %hdr.i6.i)
  br label %do_release.i.i558

do_release.i.i558:                                ; preds = %skip_dtor.i.i562, %write_cstr.exit.i
  %hdr.i8.i = getelementptr i8, ptr %592, i64 -16
  %rc.i9.i = load i64, ptr %hdr.i8.i, align 4
  %rc1.i10.i = add i64 %rc.i9.i, -1
  store i64 %rc1.i10.i, ptr %hdr.i8.i, align 4
  %609 = icmp eq i64 %rc1.i10.i, 0
  br i1 %609, label %do_free.i11.i, label %__bucle.src.6.oncopy.exit

do_free.i11.i:                                    ; preds = %do_release.i.i558
  %tidp.i12.i = getelementptr i8, ptr %592, i64 -8
  %tid.i13.i = load i32, ptr %tidp.i12.i, align 4
  %610 = add i32 %tid.i13.i, -1
  %611 = icmp ult i32 %610, 63
  br i1 %611, label %lookup_desc.i15.i, label %skip_dtor.i14.i

lookup_desc.i15.i:                                ; preds = %do_free.i11.i
  %idx.i16.i = zext nneg i32 %tid.i13.i to i64
  %slot.i17.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i16.i
  %desc.i18.i = load ptr, ptr %slot.i17.i, align 8
  %612 = icmp eq ptr %desc.i18.i, null
  br i1 %612, label %skip_dtor.i14.i, label %read_dtor.i19.i

read_dtor.i19.i:                                  ; preds = %lookup_desc.i15.i
  %dtorp.i20.i = getelementptr inbounds nuw i8, ptr %desc.i18.i, i64 16
  %dtor.i21.i = load ptr, ptr %dtorp.i20.i, align 8
  %613 = icmp eq ptr %dtor.i21.i, null
  br i1 %613, label %skip_dtor.i14.i, label %call_dtor.i22.i

call_dtor.i22.i:                                  ; preds = %read_dtor.i19.i
  tail call void %dtor.i21.i(ptr nonnull %592)
  br label %skip_dtor.i14.i

skip_dtor.i14.i:                                  ; preds = %call_dtor.i22.i, %read_dtor.i19.i, %lookup_desc.i15.i, %do_free.i11.i
  tail call void @bucle_pool_free(ptr %hdr.i8.i)
  br label %__bucle.src.6.oncopy.exit

__bucle.src.6.oncopy.exit:                        ; preds = %do_release.i.i558, %skip_dtor.i14.i
  %614 = load ptr, ptr @__bucle.src.1.s, align 8
  %615 = icmp eq ptr %614, null
  br i1 %615, label %write_cstr.exit583, label %616

616:                                              ; preds = %__bucle.src.6.oncopy.exit
  %617 = getelementptr inbounds nuw i8, ptr %614, i64 16
  %618 = load ptr, ptr %617, align 8, !tbaa !18
  br label %write_cstr.exit583

write_cstr.exit583:                               ; preds = %__bucle.src.6.oncopy.exit, %616
  %619 = phi ptr [ %618, %616 ], [ @kPascalEmptyStringData, %__bucle.src.6.oncopy.exit ]
  %620 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.44, ptr noundef %619) #29
  %putchar.i584 = tail call i32 @putchar(i32 10)
  %621 = load ptr, ptr @__bucle.src.1.s, align 8
  %622 = icmp eq ptr %621, null
  br i1 %622, label %bucle_string_arc_length.exit.thread.i.i, label %bucle_string_arc_length.exit.i.i

bucle_string_arc_length.exit.i.i:                 ; preds = %write_cstr.exit583
  %623 = load i64, ptr %621, align 8, !tbaa !24
  %624 = icmp sgt i64 %623, 2
  br i1 %624, label %bucle_arc_refcount.exit.i.i.i, label %bucle_string_arc_length.exit.thread.i.i

bucle_string_arc_length.exit.thread.i.i:          ; preds = %bucle_string_arc_length.exit.i.i, %write_cstr.exit583
  %625 = phi i64 [ %623, %bucle_string_arc_length.exit.i.i ], [ 0, %write_cstr.exit583 ]
  tail call fastcc void @string_index_error(i64 noundef 3, i64 noundef %625)
  unreachable

bucle_arc_refcount.exit.i.i.i:                    ; preds = %bucle_string_arc_length.exit.i.i
  %hdr.i.i.i.i = getelementptr i8, ptr %621, i64 -16
  %626 = load i64, ptr %hdr.i.i.i.i, align 4
  %627 = icmp eq i64 %626, 1
  br i1 %627, label %bucle_string_arc_length.exit2.i.i, label %do_release.i.i.i.i

do_release.i.i.i.i:                               ; preds = %bucle_arc_refcount.exit.i.i.i
  %628 = getelementptr inbounds nuw i8, ptr %621, i64 16
  %629 = load ptr, ptr %628, align 8, !tbaa !18
  %630 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %623)
  %631 = getelementptr inbounds nuw i8, ptr %630, i64 16
  %632 = load ptr, ptr %631, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %632, ptr readonly align 1 %629, i64 %623, i1 false)
  %633 = load ptr, ptr %631, align 8, !tbaa !18
  %634 = getelementptr inbounds nuw i8, ptr %633, i64 %623
  store i8 0, ptr %634, align 1, !tbaa !23
  store i64 %623, ptr %630, align 8, !tbaa !24
  %rc.i.i.i.i = load i64, ptr %hdr.i.i.i.i, align 8
  %rc1.i.i.i.i = add i64 %rc.i.i.i.i, -1
  store i64 %rc1.i.i.i.i, ptr %hdr.i.i.i.i, align 8
  %635 = icmp eq i64 %rc1.i.i.i.i, 0
  br i1 %635, label %do_free.i.i.i.i, label %bucle_string_arc_length.exit2.i.i

do_free.i.i.i.i:                                  ; preds = %do_release.i.i.i.i
  %tidp.i.i.i.i = getelementptr i8, ptr %621, i64 -8
  %tid.i.i.i.i = load i32, ptr %tidp.i.i.i.i, align 4
  %636 = add i32 %tid.i.i.i.i, -1
  %637 = icmp ult i32 %636, 63
  br i1 %637, label %lookup_desc.i.i.i.i, label %skip_dtor.i.i.i.i

lookup_desc.i.i.i.i:                              ; preds = %do_free.i.i.i.i
  %idx.i.i.i.i = zext nneg i32 %tid.i.i.i.i to i64
  %slot.i.i.i.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i.i
  %desc.i.i.i.i = load ptr, ptr %slot.i.i.i.i, align 8
  %638 = icmp eq ptr %desc.i.i.i.i, null
  br i1 %638, label %skip_dtor.i.i.i.i, label %read_dtor.i.i.i.i

read_dtor.i.i.i.i:                                ; preds = %lookup_desc.i.i.i.i
  %dtorp.i.i.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i.i.i, i64 16
  %dtor.i.i.i.i = load ptr, ptr %dtorp.i.i.i.i, align 8
  %639 = icmp eq ptr %dtor.i.i.i.i, null
  br i1 %639, label %skip_dtor.i.i.i.i, label %call_dtor.i.i.i.i

call_dtor.i.i.i.i:                                ; preds = %read_dtor.i.i.i.i
  tail call void %dtor.i.i.i.i(ptr nonnull %621) #29
  br label %skip_dtor.i.i.i.i

skip_dtor.i.i.i.i:                                ; preds = %call_dtor.i.i.i.i, %read_dtor.i.i.i.i, %lookup_desc.i.i.i.i, %do_free.i.i.i.i
  tail call void @bucle_pool_free(ptr %hdr.i.i.i.i)
  br label %bucle_string_arc_length.exit2.i.i

bucle_string_arc_length.exit2.i.i:                ; preds = %skip_dtor.i.i.i.i, %do_release.i.i.i.i, %bucle_arc_refcount.exit.i.i.i
  %640 = phi ptr [ %630, %skip_dtor.i.i.i.i ], [ %621, %bucle_arc_refcount.exit.i.i.i ], [ %630, %do_release.i.i.i.i ]
  store ptr %640, ptr @__bucle.src.1.s, align 8
  %641 = load i64, ptr %640, align 8, !tbaa !24
  %642 = icmp sgt i64 %641, 2
  br i1 %642, label %__bucle.src.5.outer.exit, label %643

643:                                              ; preds = %bucle_string_arc_length.exit2.i.i
  tail call fastcc void @string_index_error(i64 noundef 3, i64 noundef %641)
  unreachable

__bucle.src.5.outer.exit:                         ; preds = %bucle_string_arc_length.exit2.i.i
  %644 = getelementptr inbounds nuw i8, ptr %640, i64 16
  %645 = load ptr, ptr %644, align 8, !tbaa !18
  %646 = getelementptr inbounds nuw i8, ptr %645, i64 2
  store i8 88, ptr %646, align 1, !tbaa !23
  %647 = load ptr, ptr @__bucle.src.1.s, align 8
  %648 = icmp eq ptr %647, null
  br i1 %648, label %write_cstr.exit585, label %649

649:                                              ; preds = %__bucle.src.5.outer.exit
  %650 = getelementptr inbounds nuw i8, ptr %647, i64 16
  %651 = load ptr, ptr %650, align 8, !tbaa !18
  br label %write_cstr.exit585

write_cstr.exit585:                               ; preds = %__bucle.src.5.outer.exit, %649
  %652 = phi ptr [ %651, %649 ], [ @kPascalEmptyStringData, %__bucle.src.5.outer.exit ]
  %653 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.44, ptr noundef %652) #29
  %putchar.i586 = tail call i32 @putchar(i32 10)
  store ptr @__bucle.src.4.setc, ptr @__bucle.src.6.setter, align 8
  %654 = load ptr, ptr @__bucle.src.1.t, align 8
  %655 = icmp eq ptr %654, null
  br i1 %655, label %bucle_string_arc_length.exit588.thread, label %bucle_string_arc_length.exit588

bucle_string_arc_length.exit588:                  ; preds = %write_cstr.exit585
  %656 = load i64, ptr %654, align 8, !tbaa !24
  %657 = icmp sgt i64 %656, 1
  br i1 %657, label %bucle_arc_refcount.exit.i590, label %bucle_string_arc_length.exit588.thread

bucle_string_arc_length.exit588.thread:           ; preds = %write_cstr.exit585, %bucle_string_arc_length.exit588
  %658 = phi i64 [ %656, %bucle_string_arc_length.exit588 ], [ 0, %write_cstr.exit585 ]
  tail call fastcc void @string_index_error(i64 noundef 2, i64 noundef %658)
  unreachable

bucle_arc_refcount.exit.i590:                     ; preds = %bucle_string_arc_length.exit588
  %hdr.i.i591 = getelementptr i8, ptr %654, i64 -16
  %659 = load i64, ptr %hdr.i.i591, align 4
  %660 = icmp eq i64 %659, 1
  br i1 %660, label %bucle_string_arc_length.exit609, label %do_release.i.i592

do_release.i.i592:                                ; preds = %bucle_arc_refcount.exit.i590
  %661 = getelementptr inbounds nuw i8, ptr %654, i64 16
  %662 = load ptr, ptr %661, align 8, !tbaa !18
  %663 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %656)
  %664 = getelementptr inbounds nuw i8, ptr %663, i64 16
  %665 = load ptr, ptr %664, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %665, ptr readonly align 1 %662, i64 %656, i1 false)
  %666 = load ptr, ptr %664, align 8, !tbaa !18
  %667 = getelementptr inbounds nuw i8, ptr %666, i64 %656
  store i8 0, ptr %667, align 1, !tbaa !23
  store i64 %656, ptr %663, align 8, !tbaa !24
  %rc.i.i593 = load i64, ptr %hdr.i.i591, align 8
  %rc1.i.i594 = add i64 %rc.i.i593, -1
  store i64 %rc1.i.i594, ptr %hdr.i.i591, align 8
  %668 = icmp eq i64 %rc1.i.i594, 0
  br i1 %668, label %do_free.i.i595, label %bucle_string_arc_length.exit609

do_free.i.i595:                                   ; preds = %do_release.i.i592
  %tidp.i.i596 = getelementptr i8, ptr %654, i64 -8
  %tid.i.i597 = load i32, ptr %tidp.i.i596, align 4
  %669 = add i32 %tid.i.i597, -1
  %670 = icmp ult i32 %669, 63
  br i1 %670, label %lookup_desc.i.i599, label %skip_dtor.i.i598

lookup_desc.i.i599:                               ; preds = %do_free.i.i595
  %idx.i.i600 = zext nneg i32 %tid.i.i597 to i64
  %slot.i.i601 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i600
  %desc.i.i602 = load ptr, ptr %slot.i.i601, align 8
  %671 = icmp eq ptr %desc.i.i602, null
  br i1 %671, label %skip_dtor.i.i598, label %read_dtor.i.i603

read_dtor.i.i603:                                 ; preds = %lookup_desc.i.i599
  %dtorp.i.i604 = getelementptr inbounds nuw i8, ptr %desc.i.i602, i64 16
  %dtor.i.i605 = load ptr, ptr %dtorp.i.i604, align 8
  %672 = icmp eq ptr %dtor.i.i605, null
  br i1 %672, label %skip_dtor.i.i598, label %call_dtor.i.i606

call_dtor.i.i606:                                 ; preds = %read_dtor.i.i603
  tail call void %dtor.i.i605(ptr nonnull %654) #29
  br label %skip_dtor.i.i598

skip_dtor.i.i598:                                 ; preds = %call_dtor.i.i606, %read_dtor.i.i603, %lookup_desc.i.i599, %do_free.i.i595
  tail call void @bucle_pool_free(ptr %hdr.i.i591)
  br label %bucle_string_arc_length.exit609

bucle_string_arc_length.exit609:                  ; preds = %bucle_arc_refcount.exit.i590, %do_release.i.i592, %skip_dtor.i.i598
  %673 = phi ptr [ %663, %skip_dtor.i.i598 ], [ %654, %bucle_arc_refcount.exit.i590 ], [ %663, %do_release.i.i592 ]
  store ptr %673, ptr @__bucle.src.1.t, align 8
  %674 = load i64, ptr %673, align 8, !tbaa !24
  %675 = icmp sgt i64 %674, 1
  br i1 %675, label %bucle_string_view_set_index.exit610, label %676

676:                                              ; preds = %bucle_string_arc_length.exit609
  tail call fastcc void @string_index_error(i64 noundef 2, i64 noundef %674)
  unreachable

bucle_string_view_set_index.exit610:              ; preds = %bucle_string_arc_length.exit609
  %677 = getelementptr inbounds nuw i8, ptr %673, i64 16
  %678 = load ptr, ptr %677, align 8, !tbaa !18
  %679 = getelementptr inbounds nuw i8, ptr %678, i64 1
  store i8 88, ptr %679, align 1, !tbaa !23
  store ptr @__bucle.src.4.mark, ptr @__bucle.src.6.marker, align 8
  %680 = load ptr, ptr @__bucle.src.1.t, align 8
  %681 = icmp eq ptr %680, null
  br i1 %681, label %bucle_string_arc_length.exit612.thread, label %bucle_string_arc_length.exit612

bucle_string_arc_length.exit612:                  ; preds = %bucle_string_view_set_index.exit610
  %682 = load i64, ptr %680, align 8, !tbaa !24
  %683 = icmp sgt i64 %682, 2
  br i1 %683, label %bucle_arc_refcount.exit.i614, label %bucle_string_arc_length.exit612.thread

bucle_string_arc_length.exit612.thread:           ; preds = %bucle_string_view_set_index.exit610, %bucle_string_arc_length.exit612
  %684 = phi i64 [ %682, %bucle_string_arc_length.exit612 ], [ 0, %bucle_string_view_set_index.exit610 ]
  tail call fastcc void @string_index_error(i64 noundef 3, i64 noundef %684)
  unreachable

bucle_arc_refcount.exit.i614:                     ; preds = %bucle_string_arc_length.exit612
  %685 = getelementptr inbounds nuw i8, ptr %680, i64 16
  %686 = load ptr, ptr %685, align 8, !tbaa !18
  %687 = getelementptr inbounds nuw i8, ptr %686, i64 2
  %688 = load i8, ptr %687, align 1, !tbaa !23
  %689 = zext i8 %688 to i64
  %hdr.i.i615 = getelementptr i8, ptr %680, i64 -16
  %690 = load i64, ptr %hdr.i.i615, align 8
  %691 = icmp eq i64 %690, 1
  br i1 %691, label %bucle_string_arc_length.exit633, label %do_release.i.i616

do_release.i.i616:                                ; preds = %bucle_arc_refcount.exit.i614
  %692 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %682)
  %693 = getelementptr inbounds nuw i8, ptr %692, i64 16
  %694 = load ptr, ptr %693, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %694, ptr nonnull readonly align 1 %686, i64 %682, i1 false)
  %695 = load ptr, ptr %693, align 8, !tbaa !18
  %696 = getelementptr inbounds nuw i8, ptr %695, i64 %682
  store i8 0, ptr %696, align 1, !tbaa !23
  store i64 %682, ptr %692, align 8, !tbaa !24
  %rc.i.i617 = load i64, ptr %hdr.i.i615, align 4
  %rc1.i.i618 = add i64 %rc.i.i617, -1
  store i64 %rc1.i.i618, ptr %hdr.i.i615, align 4
  %697 = icmp eq i64 %rc1.i.i618, 0
  br i1 %697, label %do_free.i.i619, label %bucle_string_arc_length.exit633

do_free.i.i619:                                   ; preds = %do_release.i.i616
  %tidp.i.i620 = getelementptr i8, ptr %680, i64 -8
  %tid.i.i621 = load i32, ptr %tidp.i.i620, align 4
  %698 = add i32 %tid.i.i621, -1
  %699 = icmp ult i32 %698, 63
  br i1 %699, label %lookup_desc.i.i623, label %skip_dtor.i.i622

lookup_desc.i.i623:                               ; preds = %do_free.i.i619
  %idx.i.i624 = zext nneg i32 %tid.i.i621 to i64
  %slot.i.i625 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i624
  %desc.i.i626 = load ptr, ptr %slot.i.i625, align 8
  %700 = icmp eq ptr %desc.i.i626, null
  br i1 %700, label %skip_dtor.i.i622, label %read_dtor.i.i627

read_dtor.i.i627:                                 ; preds = %lookup_desc.i.i623
  %dtorp.i.i628 = getelementptr inbounds nuw i8, ptr %desc.i.i626, i64 16
  %dtor.i.i629 = load ptr, ptr %dtorp.i.i628, align 8
  %701 = icmp eq ptr %dtor.i.i629, null
  br i1 %701, label %skip_dtor.i.i622, label %call_dtor.i.i630

call_dtor.i.i630:                                 ; preds = %read_dtor.i.i627
  tail call void %dtor.i.i629(ptr nonnull %680) #29
  br label %skip_dtor.i.i622

skip_dtor.i.i622:                                 ; preds = %call_dtor.i.i630, %read_dtor.i.i627, %lookup_desc.i.i623, %do_free.i.i619
  tail call void @bucle_pool_free(ptr %hdr.i.i615)
  br label %bucle_string_arc_length.exit633

bucle_string_arc_length.exit633:                  ; preds = %bucle_arc_refcount.exit.i614, %do_release.i.i616, %skip_dtor.i.i622
  %702 = phi ptr [ %692, %skip_dtor.i.i622 ], [ %680, %bucle_arc_refcount.exit.i614 ], [ %692, %do_release.i.i616 ]
  store ptr %702, ptr @__bucle.src.1.t, align 8
  %703 = load i64, ptr %702, align 8, !tbaa !24
  %704 = icmp sgt i64 %703, 2
  br i1 %704, label %bucle_string_view_set_index.exit634, label %705

705:                                              ; preds = %bucle_string_arc_length.exit633
  tail call fastcc void @string_index_error(i64 noundef 3, i64 noundef %703)
  unreachable

bucle_string_view_set_index.exit634:              ; preds = %bucle_string_arc_length.exit633
  %706 = getelementptr inbounds nuw i8, ptr %702, i64 16
  %707 = load ptr, ptr %706, align 8, !tbaa !18
  %708 = getelementptr inbounds nuw i8, ptr %707, i64 2
  store i8 35, ptr %708, align 1, !tbaa !23
  store i64 %689, ptr @__bucle.src.1.n, align 8
  %709 = load ptr, ptr @__bucle.src.1.t, align 8
  %710 = icmp eq ptr %709, null
  br i1 %710, label %write_cstr.exit635, label %711

711:                                              ; preds = %bucle_string_view_set_index.exit634
  %712 = getelementptr inbounds nuw i8, ptr %709, i64 16
  %713 = load ptr, ptr %712, align 8, !tbaa !18
  br label %write_cstr.exit635

write_cstr.exit635:                               ; preds = %bucle_string_view_set_index.exit634, %711
  %714 = phi ptr [ %713, %711 ], [ @kPascalEmptyStringData, %bucle_string_view_set_index.exit634 ]
  %715 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.44, ptr noundef %714) #29
  %716 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %717 = getelementptr inbounds nuw i8, ptr %716, i64 16
  %718 = load ptr, ptr %717, align 8, !tbaa !18
  store i8 32, ptr %718, align 1
  %719 = load ptr, ptr %717, align 8, !tbaa !18
  %720 = getelementptr inbounds nuw i8, ptr %719, i64 1
  store i8 0, ptr %720, align 1, !tbaa !23
  store i64 1, ptr %716, align 8, !tbaa !24
  %721 = load ptr, ptr %717, align 8, !tbaa !18
  %722 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.44, ptr noundef %721) #29
  %723 = load i64, ptr @__bucle.src.1.n, align 8
  %724 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %723)
  %putchar.i636 = tail call i32 @putchar(i32 10)
  %hdr.i638 = getelementptr i8, ptr %716, i64 -16
  %rc.i639 = load i64, ptr %hdr.i638, align 8
  %rc1.i640 = add i64 %rc.i639, -1
  store i64 %rc1.i640, ptr %hdr.i638, align 8
  %725 = icmp eq i64 %rc1.i640, 0
  br i1 %725, label %do_free.i641, label %bucle_arc_release.exit653

do_free.i641:                                     ; preds = %write_cstr.exit635
  %tidp.i642 = getelementptr i8, ptr %716, i64 -8
  %tid.i643 = load i32, ptr %tidp.i642, align 4
  %726 = add i32 %tid.i643, -1
  %727 = icmp ult i32 %726, 63
  br i1 %727, label %lookup_desc.i645, label %skip_dtor.i644

lookup_desc.i645:                                 ; preds = %do_free.i641
  %idx.i646 = zext nneg i32 %tid.i643 to i64
  %slot.i647 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i646
  %desc.i648 = load ptr, ptr %slot.i647, align 8
  %728 = icmp eq ptr %desc.i648, null
  br i1 %728, label %skip_dtor.i644, label %read_dtor.i649

read_dtor.i649:                                   ; preds = %lookup_desc.i645
  %dtorp.i650 = getelementptr inbounds nuw i8, ptr %desc.i648, i64 16
  %dtor.i651 = load ptr, ptr %dtorp.i650, align 8
  %729 = icmp eq ptr %dtor.i651, null
  br i1 %729, label %skip_dtor.i644, label %call_dtor.i652

call_dtor.i652:                                   ; preds = %read_dtor.i649
  tail call void %dtor.i651(ptr nonnull %716)
  br label %skip_dtor.i644

skip_dtor.i644:                                   ; preds = %call_dtor.i652, %read_dtor.i649, %lookup_desc.i645, %do_free.i641
  tail call void @bucle_pool_free(ptr %hdr.i638)
  br label %bucle_arc_release.exit653

bucle_arc_release.exit653:                        ; preds = %write_cstr.exit635, %skip_dtor.i644
  %730 = load ptr, ptr @__bucle.src.1.s, align 8
  %731 = icmp eq ptr %730, null
  br i1 %731, label %bucle_arc_release.exit670, label %do_release.i654

do_release.i654:                                  ; preds = %bucle_arc_release.exit653
  %hdr.i655 = getelementptr i8, ptr %730, i64 -16
  %rc.i656 = load i64, ptr %hdr.i655, align 4
  %rc1.i657 = add i64 %rc.i656, -1
  store i64 %rc1.i657, ptr %hdr.i655, align 4
  %732 = icmp eq i64 %rc1.i657, 0
  br i1 %732, label %do_free.i658, label %bucle_arc_release.exit670

do_free.i658:                                     ; preds = %do_release.i654
  %tidp.i659 = getelementptr i8, ptr %730, i64 -8
  %tid.i660 = load i32, ptr %tidp.i659, align 4
  %733 = add i32 %tid.i660, -1
  %734 = icmp ult i32 %733, 63
  br i1 %734, label %lookup_desc.i662, label %skip_dtor.i661

lookup_desc.i662:                                 ; preds = %do_free.i658
  %idx.i663 = zext nneg i32 %tid.i660 to i64
  %slot.i664 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i663
  %desc.i665 = load ptr, ptr %slot.i664, align 8
  %735 = icmp eq ptr %desc.i665, null
  br i1 %735, label %skip_dtor.i661, label %read_dtor.i666

read_dtor.i666:                                   ; preds = %lookup_desc.i662
  %dtorp.i667 = getelementptr inbounds nuw i8, ptr %desc.i665, i64 16
  %dtor.i668 = load ptr, ptr %dtorp.i667, align 8
  %736 = icmp eq ptr %dtor.i668, null
  br i1 %736, label %skip_dtor.i661, label %call_dtor.i669

call_dtor.i669:                                   ; preds = %read_dtor.i666
  tail call void %dtor.i668(ptr nonnull %730)
  br label %skip_dtor.i661

skip_dtor.i661:                                   ; preds = %call_dtor.i669, %read_dtor.i666, %lookup_desc.i662, %do_free.i658
  tail call void @bucle_pool_free(ptr %hdr.i655)
  br label %bucle_arc_release.exit670

bucle_arc_release.exit670:                        ; preds = %bucle_arc_release.exit653, %do_release.i654, %skip_dtor.i661
  %737 = load ptr, ptr @__bucle.src.1.t, align 8
  %738 = icmp eq ptr %737, null
  br i1 %738, label %bucle_arc_release.exit687, label %do_release.i671

do_release.i671:                                  ; preds = %bucle_arc_release.exit670
  %hdr.i672 = getelementptr i8, ptr %737, i64 -16
  %rc.i673 = load i64, ptr %hdr.i672, align 4
  %rc1.i674 = add i64 %rc.i673, -1
  store i64 %rc1.i674, ptr %hdr.i672, align 4
  %739 = icmp eq i64 %rc1.i674, 0
  br i1 %739, label %do_free.i675, label %bucle_arc_release.exit687

do_free.i675:                                     ; preds = %do_release.i671
  %tidp.i676 = getelementptr i8, ptr %737, i64 -8
  %tid.i677 = load i32, ptr %tidp.i676, align 4
  %740 = add i32 %tid.i677, -1
  %741 = icmp ult i32 %740, 63
  br i1 %741, label %lookup_desc.i679, label %skip_dtor.i678

lookup_desc.i679:                                 ; preds = %do_free.i675
  %idx.i680 = zext nneg i32 %tid.i677 to i64
  %slot.i681 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i680
  %desc.i682 = load ptr, ptr %slot.i681, align 8
  %742 = icmp eq ptr %desc.i682, null
  br i1 %742, label %skip_dtor.i678, label %read_dtor.i683

read_dtor.i683:                                   ; preds = %lookup_desc.i679
  %dtorp.i684 = getelementptr inbounds nuw i8, ptr %desc.i682, i64 16
  %dtor.i685 = load ptr, ptr %dtorp.i684, align 8
  %743 = icmp eq ptr %dtor.i685, null
  br i1 %743, label %skip_dtor.i678, label %call_dtor.i686

call_dtor.i686:                                   ; preds = %read_dtor.i683
  tail call void %dtor.i685(ptr nonnull %737)
  br label %skip_dtor.i678

skip_dtor.i678:                                   ; preds = %call_dtor.i686, %read_dtor.i683, %lookup_desc.i679, %do_free.i675
  tail call void @bucle_pool_free(ptr %hdr.i672)
  br label %bucle_arc_release.exit687

bucle_arc_release.exit687:                        ; preds = %bucle_arc_release.exit670, %do_release.i671, %skip_dtor.i678
  %744 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 8), align 8
  %745 = icmp eq ptr %744, null
  br i1 %745, label %bucle_arc_release.exit704, label %do_release.i688

do_release.i688:                                  ; preds = %bucle_arc_release.exit687
  %hdr.i689 = getelementptr i8, ptr %744, i64 -16
  %rc.i690 = load i64, ptr %hdr.i689, align 4
  %rc1.i691 = add i64 %rc.i690, -1
  store i64 %rc1.i691, ptr %hdr.i689, align 4
  %746 = icmp eq i64 %rc1.i691, 0
  br i1 %746, label %do_free.i692, label %bucle_arc_release.exit704

do_free.i692:                                     ; preds = %do_release.i688
  %tidp.i693 = getelementptr i8, ptr %744, i64 -8
  %tid.i694 = load i32, ptr %tidp.i693, align 4
  %747 = add i32 %tid.i694, -1
  %748 = icmp ult i32 %747, 63
  br i1 %748, label %lookup_desc.i696, label %skip_dtor.i695

lookup_desc.i696:                                 ; preds = %do_free.i692
  %idx.i697 = zext nneg i32 %tid.i694 to i64
  %slot.i698 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i697
  %desc.i699 = load ptr, ptr %slot.i698, align 8
  %749 = icmp eq ptr %desc.i699, null
  br i1 %749, label %skip_dtor.i695, label %read_dtor.i700

read_dtor.i700:                                   ; preds = %lookup_desc.i696
  %dtorp.i701 = getelementptr inbounds nuw i8, ptr %desc.i699, i64 16
  %dtor.i702 = load ptr, ptr %dtorp.i701, align 8
  %750 = icmp eq ptr %dtor.i702, null
  br i1 %750, label %skip_dtor.i695, label %call_dtor.i703

call_dtor.i703:                                   ; preds = %read_dtor.i700
  tail call void %dtor.i702(ptr nonnull %744)
  br label %skip_dtor.i695

skip_dtor.i695:                                   ; preds = %call_dtor.i703, %read_dtor.i700, %lookup_desc.i696, %do_free.i692
  tail call void @bucle_pool_free(ptr %hdr.i689)
  br label %bucle_arc_release.exit704

bucle_arc_release.exit704:                        ; preds = %bucle_arc_release.exit687, %do_release.i688, %skip_dtor.i695
  %751 = load ptr, ptr @__bucle.src.2.sa, align 8
  %752 = icmp eq ptr %751, null
  br i1 %752, label %bucle_arc_release.exit721, label %do_release.i705

do_release.i705:                                  ; preds = %bucle_arc_release.exit704
  %hdr.i706 = getelementptr i8, ptr %751, i64 -16
  %rc.i707 = load i64, ptr %hdr.i706, align 4
  %rc1.i708 = add i64 %rc.i707, -1
  store i64 %rc1.i708, ptr %hdr.i706, align 4
  %753 = icmp eq i64 %rc1.i708, 0
  br i1 %753, label %do_free.i709, label %bucle_arc_release.exit721

do_free.i709:                                     ; preds = %do_release.i705
  %tidp.i710 = getelementptr i8, ptr %751, i64 -8
  %tid.i711 = load i32, ptr %tidp.i710, align 4
  %754 = add i32 %tid.i711, -1
  %755 = icmp ult i32 %754, 63
  br i1 %755, label %lookup_desc.i713, label %skip_dtor.i712

lookup_desc.i713:                                 ; preds = %do_free.i709
  %idx.i714 = zext nneg i32 %tid.i711 to i64
  %slot.i715 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i714
  %desc.i716 = load ptr, ptr %slot.i715, align 8
  %756 = icmp eq ptr %desc.i716, null
  br i1 %756, label %skip_dtor.i712, label %read_dtor.i717

read_dtor.i717:                                   ; preds = %lookup_desc.i713
  %dtorp.i718 = getelementptr inbounds nuw i8, ptr %desc.i716, i64 16
  %dtor.i719 = load ptr, ptr %dtorp.i718, align 8
  %757 = icmp eq ptr %dtor.i719, null
  br i1 %757, label %skip_dtor.i712, label %call_dtor.i720

call_dtor.i720:                                   ; preds = %read_dtor.i717
  tail call void %dtor.i719(ptr nonnull %751)
  br label %skip_dtor.i712

skip_dtor.i712:                                   ; preds = %call_dtor.i720, %read_dtor.i717, %lookup_desc.i713, %do_free.i709
  tail call void @bucle_pool_free(ptr %hdr.i706)
  br label %bucle_arc_release.exit721

bucle_arc_release.exit721:                        ; preds = %bucle_arc_release.exit704, %do_release.i705, %skip_dtor.i712
  %758 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.2.sa, i64 8), align 8
  %759 = icmp eq ptr %758, null
  br i1 %759, label %bucle_arc_release.exit738, label %do_release.i722

do_release.i722:                                  ; preds = %bucle_arc_release.exit721
  %hdr.i723 = getelementptr i8, ptr %758, i64 -16
  %rc.i724 = load i64, ptr %hdr.i723, align 4
  %rc1.i725 = add i64 %rc.i724, -1
  store i64 %rc1.i725, ptr %hdr.i723, align 4
  %760 = icmp eq i64 %rc1.i725, 0
  br i1 %760, label %do_free.i726, label %bucle_arc_release.exit738

do_free.i726:                                     ; preds = %do_release.i722
  %tidp.i727 = getelementptr i8, ptr %758, i64 -8
  %tid.i728 = load i32, ptr %tidp.i727, align 4
  %761 = add i32 %tid.i728, -1
  %762 = icmp ult i32 %761, 63
  br i1 %762, label %lookup_desc.i730, label %skip_dtor.i729

lookup_desc.i730:                                 ; preds = %do_free.i726
  %idx.i731 = zext nneg i32 %tid.i728 to i64
  %slot.i732 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i731
  %desc.i733 = load ptr, ptr %slot.i732, align 8
  %763 = icmp eq ptr %desc.i733, null
  br i1 %763, label %skip_dtor.i729, label %read_dtor.i734

read_dtor.i734:                                   ; preds = %lookup_desc.i730
  %dtorp.i735 = getelementptr inbounds nuw i8, ptr %desc.i733, i64 16
  %dtor.i736 = load ptr, ptr %dtorp.i735, align 8
  %764 = icmp eq ptr %dtor.i736, null
  br i1 %764, label %skip_dtor.i729, label %call_dtor.i737

call_dtor.i737:                                   ; preds = %read_dtor.i734
  tail call void %dtor.i736(ptr nonnull %758)
  br label %skip_dtor.i729

skip_dtor.i729:                                   ; preds = %call_dtor.i737, %read_dtor.i734, %lookup_desc.i730, %do_free.i726
  tail call void @bucle_pool_free(ptr %hdr.i723)
  br label %bucle_arc_release.exit738

bucle_arc_release.exit738:                        ; preds = %bucle_arc_release.exit721, %do_release.i722, %skip_dtor.i729
  ret i32 0
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: write) uwtable
define internal void @__bucle.src.4.setc(ptr writeonly captures(none) initializes((0, 8)) %0) #1 {
entry:
  store i64 88, ptr %0, align 4
  ret void
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define internal i64 @__bucle.src.4.mark(ptr captures(none) %0) #2 {
entry:
  %1 = load i64, ptr %0, align 4
  store i64 35, ptr %0, align 4
  ret i64 %1
}

; Function Attrs: nofree nounwind uwtable
define void @write_newline() local_unnamed_addr #3 {
entry:
  %putchar = tail call i32 @putchar(i32 10)
  ret void
}

; Function Attrs: nofree nounwind uwtable
define void @write_i64(i64 %0) local_unnamed_addr #3 {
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

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #4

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

; Function Attrs: mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @realloc(ptr allocptr noundef captures(none), i64 noundef) local_unnamed_addr #15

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
  %8 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.44, ptr noundef %7) #29
  ret void
}

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #16

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local nonnull ptr @bucle_fixed_string_data(ptr noundef readnone captures(ret: address, provenance) %0) local_unnamed_addr #12 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 4
  ret ptr %2
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i64 0, 4294967296) i64 @bucle_fixed_string_length(ptr noundef readonly captures(none) %0) local_unnamed_addr #11 {
  %2 = load i32, ptr %0, align 4, !tbaa !9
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
  store i32 %10, ptr %0, align 4, !tbaa !9
  ret void
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define internal fastcc void @bucle_fixed_string_capacity_error(i64 noundef %0, i64 noundef %1) unnamed_addr #17 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.44, ptr noundef nonnull @.str.3) #29
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %0) #29
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.44, ptr noundef nonnull @.str.4) #29
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %1) #29
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #32
  unreachable
}

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #18

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @bucle_arc_refcount(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #19 {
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
define dso_local noundef ptr @bucle_string_arc_unique(ptr noundef %0) local_unnamed_addr #20 {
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
  tail call void %dtor.i(ptr nonnull %0) #29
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
  %12 = load i8, ptr %11, align 1, !tbaa !23
  %13 = zext i8 %12 to i64
  ret i64 %13
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define internal fastcc void @string_index_error(i64 noundef %0, i64 noundef %1) unnamed_addr #17 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.44, ptr noundef nonnull @.str.6) #29
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %0) #29
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.44, ptr noundef nonnull @.str.7) #29
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %1) #29
  %putchar = tail call i32 @putchar(i32 10)
  tail call void @exit(i32 noundef 1) #32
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
  store i8 %12, ptr %13, align 1, !tbaa !23
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @bucle_fixed_string_print(ptr noundef %0) local_unnamed_addr #9 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 4
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.44, ptr noundef nonnull %2) #29
  ret void
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #17 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.44, ptr noundef nonnull @.str.29) #29
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.44, ptr noundef %0) #29
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.53)
  tail call void @exit(i32 noundef 1) #32
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #17 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.44, ptr noundef nonnull @.str.2.42) #29
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.44, ptr noundef %0) #29
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.44, ptr noundef nonnull @.str.3.32) #29
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %1) #29
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.54)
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
  tail call fastcc void @pool_foreign_block(ptr noundef nonnull @.str.40) #33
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
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.44, ptr noundef nonnull @.str.2.42) #29
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.44, ptr noundef %0) #29
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.55)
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
  tail call fastcc void @pool_foreign_block(ptr noundef nonnull @.str.1.41) #33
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
attributes #1 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: write) uwtable }
attributes #2 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable }
attributes #3 = { nofree nounwind uwtable }
attributes #4 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" }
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
attributes #16 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #17 = { cold nofree noreturn nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #18 = { nofree noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #19 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #20 = { nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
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
