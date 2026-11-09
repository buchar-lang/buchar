; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@__bucle.src.1.s = local_unnamed_addr global ptr null
@__bucle.src.1.t = local_unnamed_addr global ptr null
@__bucle.src.1.p = local_unnamed_addr global ptr null
@__bucle.src.1.q = local_unnamed_addr global ptr null
@__bucle.src.4.only = local_unnamed_addr global ptr null
@__bucle.src.1.a = local_unnamed_addr global [2 x ptr] zeroinitializer
@.str.lit.15 = private unnamed_addr constant [4 x i8] c"abc\00", align 1
@kPascalStringTypeId = internal unnamed_addr global i32 0, align 4
@kPascalStringDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str, i64 24, ptr @pascal_string_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str = private unnamed_addr constant [7 x i8] c"string\00", align 1
@.str.1 = private unnamed_addr constant [14 x i8] c"string.insert\00", align 1
@kPascalEmptyStringData = internal global [1 x i8] zeroinitializer, align 1
@.str.18 = private unnamed_addr constant [34 x i8] c"runtime error: out of memory in '\00", align 1
@.str.3.21 = private unnamed_addr constant [15 x i8] c"' cannot hold \00", align 1
@.str.6.24 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat
@.bucle_arc_site = private unnamed_addr constant [18 x i8] c"ARC type registry\00", align 1
@pool_current_page = internal unnamed_addr global [17 x ptr] zeroinitializer, align 16
@.str.29 = private unnamed_addr constant [5 x i8] c"free\00", align 1
@pool_empty_count = internal unnamed_addr global i32 0, align 4
@pool_empty_pages = internal unnamed_addr global ptr null, align 8
@.str.1.30 = private unnamed_addr constant [8 x i8] c"realloc\00", align 1
@pool_partial_pages = internal unnamed_addr global [17 x ptr] zeroinitializer, align 16
@.str.2.31 = private unnamed_addr constant [17 x i8] c"runtime error: '\00", align 1
@.str.4.33 = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@str = private unnamed_addr constant [2 x i8] c"'\00", align 1
@str.42 = private unnamed_addr constant [10 x i8] c" elements\00", align 1
@str.43 = private unnamed_addr constant [52 x i8] c"' of a block the program allocator did not allocate\00", align 1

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
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(3) %8, ptr noundef nonnull align 1 dereferenceable(3) @.str.lit.15, i64 3, i1 false)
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
  %24 = load ptr, ptr @__bucle.src.1.s, align 8
  %25 = icmp eq ptr %24, null
  br i1 %25, label %bucle_arc_retain.exit, label %do_retain.i

do_retain.i:                                      ; preds = %bucle_arc_release.exit19
  %hdr.i20 = getelementptr i8, ptr %24, i64 -16
  %rc.i21 = load i64, ptr %hdr.i20, align 4
  %26 = add i64 %rc.i21, 1
  store i64 %26, ptr %hdr.i20, align 4
  br label %bucle_arc_retain.exit

bucle_arc_retain.exit:                            ; preds = %bucle_arc_release.exit19, %do_retain.i
  %27 = load ptr, ptr @__bucle.src.1.t, align 8
  %28 = icmp eq ptr %27, null
  br i1 %28, label %bucle_arc_release.exit38, label %do_release.i22

do_release.i22:                                   ; preds = %bucle_arc_retain.exit
  %hdr.i23 = getelementptr i8, ptr %27, i64 -16
  %rc.i24 = load i64, ptr %hdr.i23, align 4
  %rc1.i25 = add i64 %rc.i24, -1
  store i64 %rc1.i25, ptr %hdr.i23, align 4
  %29 = icmp eq i64 %rc1.i25, 0
  br i1 %29, label %do_free.i26, label %bucle_arc_release.exit38

do_free.i26:                                      ; preds = %do_release.i22
  %tidp.i27 = getelementptr i8, ptr %27, i64 -8
  %tid.i28 = load i32, ptr %tidp.i27, align 4
  %30 = add i32 %tid.i28, -1
  %31 = icmp ult i32 %30, 63
  br i1 %31, label %lookup_desc.i30, label %skip_dtor.i29

lookup_desc.i30:                                  ; preds = %do_free.i26
  %idx.i31 = zext nneg i32 %tid.i28 to i64
  %slot.i32 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i31
  %desc.i33 = load ptr, ptr %slot.i32, align 8
  %32 = icmp eq ptr %desc.i33, null
  br i1 %32, label %skip_dtor.i29, label %read_dtor.i34

read_dtor.i34:                                    ; preds = %lookup_desc.i30
  %dtorp.i35 = getelementptr inbounds nuw i8, ptr %desc.i33, i64 16
  %dtor.i36 = load ptr, ptr %dtorp.i35, align 8
  %33 = icmp eq ptr %dtor.i36, null
  br i1 %33, label %skip_dtor.i29, label %call_dtor.i37

call_dtor.i37:                                    ; preds = %read_dtor.i34
  tail call void %dtor.i36(ptr nonnull %27)
  br label %skip_dtor.i29

skip_dtor.i29:                                    ; preds = %call_dtor.i37, %read_dtor.i34, %lookup_desc.i30, %do_free.i26
  tail call void @bucle_pool_free(ptr %hdr.i23)
  br label %bucle_arc_release.exit38

bucle_arc_release.exit38:                         ; preds = %bucle_arc_retain.exit, %do_release.i22, %skip_dtor.i29
  store ptr %24, ptr @__bucle.src.1.t, align 8
  %34 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %35 = getelementptr inbounds nuw i8, ptr %34, i64 16
  %36 = load ptr, ptr %35, align 8, !tbaa !18
  store i8 33, ptr %36, align 1
  %37 = load ptr, ptr %35, align 8, !tbaa !18
  %38 = getelementptr inbounds nuw i8, ptr %37, i64 1
  store i8 0, ptr %38, align 1, !tbaa !23
  store i64 1, ptr %34, align 8, !tbaa !24
  %39 = load ptr, ptr @__bucle.src.1.s, align 8
  %40 = tail call ptr @pascal_string_ensure(ptr %39)
  %hdr.i.i = getelementptr i8, ptr %40, i64 -16
  %41 = load i64, ptr %hdr.i.i, align 4
  %42 = icmp eq i64 %41, 1
  br i1 %42, label %bucle_string_arc_unique.exit, label %do_release.i.i

do_release.i.i:                                   ; preds = %bucle_arc_release.exit38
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
  %idx.i.i39 = zext nneg i32 %tid.i.i to i64
  %slot.i.i40 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i39
  %desc.i.i = load ptr, ptr %slot.i.i40, align 8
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

bucle_string_arc_unique.exit:                     ; preds = %bucle_arc_release.exit38, %do_release.i.i, %skip_dtor.i.i
  %56 = phi ptr [ %46, %skip_dtor.i.i ], [ %40, %bucle_arc_release.exit38 ], [ %46, %do_release.i.i ]
  store ptr %56, ptr @__bucle.src.1.s, align 8
  tail call void @pascal_string_insert(ptr nonnull %34, ptr nonnull %56, i64 1)
  %hdr.i42 = getelementptr i8, ptr %34, i64 -16
  %rc.i43 = load i64, ptr %hdr.i42, align 4
  %rc1.i44 = add i64 %rc.i43, -1
  store i64 %rc1.i44, ptr %hdr.i42, align 4
  %57 = icmp eq i64 %rc1.i44, 0
  br i1 %57, label %do_free.i45, label %bucle_arc_release.exit57

do_free.i45:                                      ; preds = %bucle_string_arc_unique.exit
  %tidp.i46 = getelementptr i8, ptr %34, i64 -8
  %tid.i47 = load i32, ptr %tidp.i46, align 4
  %58 = add i32 %tid.i47, -1
  %59 = icmp ult i32 %58, 63
  br i1 %59, label %lookup_desc.i49, label %skip_dtor.i48

lookup_desc.i49:                                  ; preds = %do_free.i45
  %idx.i50 = zext nneg i32 %tid.i47 to i64
  %slot.i51 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i50
  %desc.i52 = load ptr, ptr %slot.i51, align 8
  %60 = icmp eq ptr %desc.i52, null
  br i1 %60, label %skip_dtor.i48, label %read_dtor.i53

read_dtor.i53:                                    ; preds = %lookup_desc.i49
  %dtorp.i54 = getelementptr inbounds nuw i8, ptr %desc.i52, i64 16
  %dtor.i55 = load ptr, ptr %dtorp.i54, align 8
  %61 = icmp eq ptr %dtor.i55, null
  br i1 %61, label %skip_dtor.i48, label %call_dtor.i56

call_dtor.i56:                                    ; preds = %read_dtor.i53
  tail call void %dtor.i55(ptr nonnull %34)
  br label %skip_dtor.i48

skip_dtor.i48:                                    ; preds = %call_dtor.i56, %read_dtor.i53, %lookup_desc.i49, %do_free.i45
  tail call void @bucle_pool_free(ptr %hdr.i42)
  br label %bucle_arc_release.exit57

bucle_arc_release.exit57:                         ; preds = %bucle_string_arc_unique.exit, %skip_dtor.i48
  %62 = load ptr, ptr @__bucle.src.1.s, align 8
  %63 = icmp eq ptr %62, null
  br i1 %63, label %write_cstr.exit, label %64

64:                                               ; preds = %bucle_arc_release.exit57
  %65 = getelementptr inbounds nuw i8, ptr %62, i64 16
  %66 = load ptr, ptr %65, align 8, !tbaa !18
  br label %write_cstr.exit

write_cstr.exit:                                  ; preds = %bucle_arc_release.exit57, %64
  %67 = phi ptr [ %66, %64 ], [ @kPascalEmptyStringData, %bucle_arc_release.exit57 ]
  %68 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.33, ptr noundef %67) #30
  %69 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %70 = getelementptr inbounds nuw i8, ptr %69, i64 16
  %71 = load ptr, ptr %70, align 8, !tbaa !18
  store i8 32, ptr %71, align 1
  %72 = load ptr, ptr %70, align 8, !tbaa !18
  %73 = getelementptr inbounds nuw i8, ptr %72, i64 1
  store i8 0, ptr %73, align 1, !tbaa !23
  store i64 1, ptr %69, align 8, !tbaa !24
  %74 = load ptr, ptr %70, align 8, !tbaa !18
  %75 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.33, ptr noundef %74) #30
  %76 = load ptr, ptr @__bucle.src.1.t, align 8
  %77 = icmp eq ptr %76, null
  br i1 %77, label %write_cstr.exit58, label %78

78:                                               ; preds = %write_cstr.exit
  %79 = getelementptr inbounds nuw i8, ptr %76, i64 16
  %80 = load ptr, ptr %79, align 8, !tbaa !18
  br label %write_cstr.exit58

write_cstr.exit58:                                ; preds = %write_cstr.exit, %78
  %81 = phi ptr [ %80, %78 ], [ @kPascalEmptyStringData, %write_cstr.exit ]
  %82 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.33, ptr noundef %81) #30
  %putchar.i = tail call i32 @putchar(i32 10)
  %hdr.i60 = getelementptr i8, ptr %69, i64 -16
  %rc.i61 = load i64, ptr %hdr.i60, align 4
  %rc1.i62 = add i64 %rc.i61, -1
  store i64 %rc1.i62, ptr %hdr.i60, align 4
  %83 = icmp eq i64 %rc1.i62, 0
  br i1 %83, label %do_free.i63, label %bucle_arc_release.exit75

do_free.i63:                                      ; preds = %write_cstr.exit58
  %tidp.i64 = getelementptr i8, ptr %69, i64 -8
  %tid.i65 = load i32, ptr %tidp.i64, align 4
  %84 = add i32 %tid.i65, -1
  %85 = icmp ult i32 %84, 63
  br i1 %85, label %lookup_desc.i67, label %skip_dtor.i66

lookup_desc.i67:                                  ; preds = %do_free.i63
  %idx.i68 = zext nneg i32 %tid.i65 to i64
  %slot.i69 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i68
  %desc.i70 = load ptr, ptr %slot.i69, align 8
  %86 = icmp eq ptr %desc.i70, null
  br i1 %86, label %skip_dtor.i66, label %read_dtor.i71

read_dtor.i71:                                    ; preds = %lookup_desc.i67
  %dtorp.i72 = getelementptr inbounds nuw i8, ptr %desc.i70, i64 16
  %dtor.i73 = load ptr, ptr %dtorp.i72, align 8
  %87 = icmp eq ptr %dtor.i73, null
  br i1 %87, label %skip_dtor.i66, label %call_dtor.i74

call_dtor.i74:                                    ; preds = %read_dtor.i71
  tail call void %dtor.i73(ptr nonnull %69)
  br label %skip_dtor.i66

skip_dtor.i66:                                    ; preds = %call_dtor.i74, %read_dtor.i71, %lookup_desc.i67, %do_free.i63
  tail call void @bucle_pool_free(ptr %hdr.i60)
  br label %bucle_arc_release.exit75

bucle_arc_release.exit75:                         ; preds = %write_cstr.exit58, %skip_dtor.i66
  %88 = load ptr, ptr @__bucle.src.1.s, align 8
  %89 = icmp eq ptr %88, null
  br i1 %89, label %write_cstr.exit93, label %bucle_arc_refcount.exit.i

bucle_arc_refcount.exit.i:                        ; preds = %bucle_arc_release.exit75
  %hdr.i.i76 = getelementptr i8, ptr %88, i64 -16
  %90 = load i64, ptr %hdr.i.i76, align 4
  %91 = icmp eq i64 %90, 1
  br i1 %91, label %105, label %do_release.i.i77

do_release.i.i77:                                 ; preds = %bucle_arc_refcount.exit.i
  %92 = getelementptr inbounds nuw i8, ptr %88, i64 16
  %93 = load ptr, ptr %92, align 8, !tbaa !18
  %94 = load i64, ptr %88, align 8, !tbaa !24
  %95 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %94)
  %96 = getelementptr inbounds nuw i8, ptr %95, i64 16
  %97 = load ptr, ptr %96, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %97, ptr readonly align 1 %93, i64 %94, i1 false)
  %98 = load ptr, ptr %96, align 8, !tbaa !18
  %99 = getelementptr inbounds i8, ptr %98, i64 %94
  store i8 0, ptr %99, align 1, !tbaa !23
  store i64 %94, ptr %95, align 8, !tbaa !24
  %rc.i.i78 = load i64, ptr %hdr.i.i76, align 8
  %rc1.i.i79 = add i64 %rc.i.i78, -1
  store i64 %rc1.i.i79, ptr %hdr.i.i76, align 8
  %100 = icmp eq i64 %rc1.i.i79, 0
  br i1 %100, label %do_free.i.i80, label %105

do_free.i.i80:                                    ; preds = %do_release.i.i77
  %tidp.i.i81 = getelementptr i8, ptr %88, i64 -8
  %tid.i.i82 = load i32, ptr %tidp.i.i81, align 4
  %101 = add i32 %tid.i.i82, -1
  %102 = icmp ult i32 %101, 63
  br i1 %102, label %lookup_desc.i.i84, label %skip_dtor.i.i83

lookup_desc.i.i84:                                ; preds = %do_free.i.i80
  %idx.i.i85 = zext nneg i32 %tid.i.i82 to i64
  %slot.i.i86 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i85
  %desc.i.i87 = load ptr, ptr %slot.i.i86, align 8
  %103 = icmp eq ptr %desc.i.i87, null
  br i1 %103, label %skip_dtor.i.i83, label %read_dtor.i.i88

read_dtor.i.i88:                                  ; preds = %lookup_desc.i.i84
  %dtorp.i.i89 = getelementptr inbounds nuw i8, ptr %desc.i.i87, i64 16
  %dtor.i.i90 = load ptr, ptr %dtorp.i.i89, align 8
  %104 = icmp eq ptr %dtor.i.i90, null
  br i1 %104, label %skip_dtor.i.i83, label %call_dtor.i.i91

call_dtor.i.i91:                                  ; preds = %read_dtor.i.i88
  tail call void %dtor.i.i90(ptr nonnull %88) #30
  br label %skip_dtor.i.i83

skip_dtor.i.i83:                                  ; preds = %call_dtor.i.i91, %read_dtor.i.i88, %lookup_desc.i.i84, %do_free.i.i80
  tail call void @bucle_pool_free(ptr %hdr.i.i76)
  br label %105

105:                                              ; preds = %bucle_arc_refcount.exit.i, %do_release.i.i77, %skip_dtor.i.i83
  %.ph = phi ptr [ %95, %skip_dtor.i.i83 ], [ %95, %do_release.i.i77 ], [ %88, %bucle_arc_refcount.exit.i ]
  store ptr %.ph, ptr @__bucle.src.1.s, align 8
  %106 = load i64, ptr %.ph, align 8, !tbaa !24
  %107 = icmp slt i64 %106, 1
  br i1 %107, label %pascal_string_delete.exit.thread517, label %pascal_string_delete.exit

pascal_string_delete.exit:                        ; preds = %105
  %108 = tail call i64 @llvm.umin.i64(i64 %106, i64 2)
  %109 = sub nsw i64 %106, %108
  %110 = getelementptr inbounds nuw i8, ptr %.ph, i64 16
  %111 = load ptr, ptr %110, align 8, !tbaa !18
  %112 = getelementptr inbounds nuw i8, ptr %111, i64 %108
  tail call void @llvm.memmove.p0.p0.i64(ptr align 1 %111, ptr nonnull align 1 %112, i64 %109, i1 false)
  %113 = load ptr, ptr %110, align 8, !tbaa !18
  %114 = getelementptr inbounds i8, ptr %113, i64 %109
  store i8 0, ptr %114, align 1, !tbaa !23
  store i64 %109, ptr %.ph, align 8, !tbaa !24
  %.pr = load ptr, ptr @__bucle.src.1.s, align 8
  %115 = icmp eq ptr %.pr, null
  br i1 %115, label %write_cstr.exit93, label %pascal_string_delete.exit.thread517

pascal_string_delete.exit.thread517:              ; preds = %105, %pascal_string_delete.exit
  %116 = phi ptr [ %.pr, %pascal_string_delete.exit ], [ %.ph, %105 ]
  %117 = getelementptr inbounds nuw i8, ptr %116, i64 16
  %118 = load ptr, ptr %117, align 8, !tbaa !18
  br label %write_cstr.exit93

write_cstr.exit93:                                ; preds = %bucle_arc_release.exit75, %pascal_string_delete.exit, %pascal_string_delete.exit.thread517
  %119 = phi ptr [ %118, %pascal_string_delete.exit.thread517 ], [ @kPascalEmptyStringData, %pascal_string_delete.exit ], [ @kPascalEmptyStringData, %bucle_arc_release.exit75 ]
  %120 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.33, ptr noundef %119) #30
  %121 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %122 = getelementptr inbounds nuw i8, ptr %121, i64 16
  %123 = load ptr, ptr %122, align 8, !tbaa !18
  store i8 32, ptr %123, align 1
  %124 = load ptr, ptr %122, align 8, !tbaa !18
  %125 = getelementptr inbounds nuw i8, ptr %124, i64 1
  store i8 0, ptr %125, align 1, !tbaa !23
  store i64 1, ptr %121, align 8, !tbaa !24
  %126 = load ptr, ptr %122, align 8, !tbaa !18
  %127 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.33, ptr noundef %126) #30
  %128 = load ptr, ptr @__bucle.src.1.t, align 8
  %129 = icmp eq ptr %128, null
  br i1 %129, label %write_cstr.exit94, label %130

130:                                              ; preds = %write_cstr.exit93
  %131 = getelementptr inbounds nuw i8, ptr %128, i64 16
  %132 = load ptr, ptr %131, align 8, !tbaa !18
  br label %write_cstr.exit94

write_cstr.exit94:                                ; preds = %write_cstr.exit93, %130
  %133 = phi ptr [ %132, %130 ], [ @kPascalEmptyStringData, %write_cstr.exit93 ]
  %134 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.33, ptr noundef %133) #30
  %putchar.i95 = tail call i32 @putchar(i32 10)
  %hdr.i97 = getelementptr i8, ptr %121, i64 -16
  %rc.i98 = load i64, ptr %hdr.i97, align 4
  %rc1.i99 = add i64 %rc.i98, -1
  store i64 %rc1.i99, ptr %hdr.i97, align 4
  %135 = icmp eq i64 %rc1.i99, 0
  br i1 %135, label %do_free.i100, label %bucle_arc_release.exit112

do_free.i100:                                     ; preds = %write_cstr.exit94
  %tidp.i101 = getelementptr i8, ptr %121, i64 -8
  %tid.i102 = load i32, ptr %tidp.i101, align 4
  %136 = add i32 %tid.i102, -1
  %137 = icmp ult i32 %136, 63
  br i1 %137, label %lookup_desc.i104, label %skip_dtor.i103

lookup_desc.i104:                                 ; preds = %do_free.i100
  %idx.i105 = zext nneg i32 %tid.i102 to i64
  %slot.i106 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i105
  %desc.i107 = load ptr, ptr %slot.i106, align 8
  %138 = icmp eq ptr %desc.i107, null
  br i1 %138, label %skip_dtor.i103, label %read_dtor.i108

read_dtor.i108:                                   ; preds = %lookup_desc.i104
  %dtorp.i109 = getelementptr inbounds nuw i8, ptr %desc.i107, i64 16
  %dtor.i110 = load ptr, ptr %dtorp.i109, align 8
  %139 = icmp eq ptr %dtor.i110, null
  br i1 %139, label %skip_dtor.i103, label %call_dtor.i111

call_dtor.i111:                                   ; preds = %read_dtor.i108
  tail call void %dtor.i110(ptr nonnull %121)
  br label %skip_dtor.i103

skip_dtor.i103:                                   ; preds = %call_dtor.i111, %read_dtor.i108, %lookup_desc.i104, %do_free.i100
  tail call void @bucle_pool_free(ptr %hdr.i97)
  br label %bucle_arc_release.exit112

bucle_arc_release.exit112:                        ; preds = %write_cstr.exit94, %skip_dtor.i103
  %140 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 2)
  %141 = getelementptr inbounds nuw i8, ptr %140, i64 16
  %142 = load ptr, ptr %141, align 8, !tbaa !18
  store i16 29040, ptr %142, align 1
  %143 = load ptr, ptr %141, align 8, !tbaa !18
  %144 = getelementptr inbounds nuw i8, ptr %143, i64 2
  store i8 0, ptr %144, align 1, !tbaa !23
  store i64 2, ptr %140, align 8, !tbaa !24
  %hdr.i114 = getelementptr i8, ptr %140, i64 -16
  %rc.i115 = load i64, ptr %hdr.i114, align 8
  %145 = add i64 %rc.i115, 1
  store i64 %145, ptr %hdr.i114, align 8
  %146 = load ptr, ptr @__bucle.src.1.p, align 8
  %147 = icmp eq ptr %146, null
  br i1 %147, label %bucle_arc_release.exit132, label %do_release.i116

do_release.i116:                                  ; preds = %bucle_arc_release.exit112
  %hdr.i117 = getelementptr i8, ptr %146, i64 -16
  %rc.i118 = load i64, ptr %hdr.i117, align 4
  %rc1.i119 = add i64 %rc.i118, -1
  store i64 %rc1.i119, ptr %hdr.i117, align 4
  %148 = icmp eq i64 %rc1.i119, 0
  br i1 %148, label %do_free.i120, label %bucle_arc_release.exit132

do_free.i120:                                     ; preds = %do_release.i116
  %tidp.i121 = getelementptr i8, ptr %146, i64 -8
  %tid.i122 = load i32, ptr %tidp.i121, align 4
  %149 = add i32 %tid.i122, -1
  %150 = icmp ult i32 %149, 63
  br i1 %150, label %lookup_desc.i124, label %skip_dtor.i123

lookup_desc.i124:                                 ; preds = %do_free.i120
  %idx.i125 = zext nneg i32 %tid.i122 to i64
  %slot.i126 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i125
  %desc.i127 = load ptr, ptr %slot.i126, align 8
  %151 = icmp eq ptr %desc.i127, null
  br i1 %151, label %skip_dtor.i123, label %read_dtor.i128

read_dtor.i128:                                   ; preds = %lookup_desc.i124
  %dtorp.i129 = getelementptr inbounds nuw i8, ptr %desc.i127, i64 16
  %dtor.i130 = load ptr, ptr %dtorp.i129, align 8
  %152 = icmp eq ptr %dtor.i130, null
  br i1 %152, label %skip_dtor.i123, label %call_dtor.i131

call_dtor.i131:                                   ; preds = %read_dtor.i128
  tail call void %dtor.i130(ptr nonnull %146)
  br label %skip_dtor.i123

skip_dtor.i123:                                   ; preds = %call_dtor.i131, %read_dtor.i128, %lookup_desc.i124, %do_free.i120
  tail call void @bucle_pool_free(ptr %hdr.i117)
  br label %bucle_arc_release.exit132

bucle_arc_release.exit132:                        ; preds = %bucle_arc_release.exit112, %do_release.i116, %skip_dtor.i123
  store ptr %140, ptr @__bucle.src.1.p, align 8
  %rc.i135 = load i64, ptr %hdr.i114, align 4
  %rc1.i136 = add i64 %rc.i135, -1
  store i64 %rc1.i136, ptr %hdr.i114, align 4
  %153 = icmp eq i64 %rc1.i136, 0
  br i1 %153, label %do_free.i137, label %bucle_arc_release.exit149

do_free.i137:                                     ; preds = %bucle_arc_release.exit132
  %tidp.i138 = getelementptr i8, ptr %140, i64 -8
  %tid.i139 = load i32, ptr %tidp.i138, align 4
  %154 = add i32 %tid.i139, -1
  %155 = icmp ult i32 %154, 63
  br i1 %155, label %lookup_desc.i141, label %skip_dtor.i140

lookup_desc.i141:                                 ; preds = %do_free.i137
  %idx.i142 = zext nneg i32 %tid.i139 to i64
  %slot.i143 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i142
  %desc.i144 = load ptr, ptr %slot.i143, align 8
  %156 = icmp eq ptr %desc.i144, null
  br i1 %156, label %skip_dtor.i140, label %read_dtor.i145

read_dtor.i145:                                   ; preds = %lookup_desc.i141
  %dtorp.i146 = getelementptr inbounds nuw i8, ptr %desc.i144, i64 16
  %dtor.i147 = load ptr, ptr %dtorp.i146, align 8
  %157 = icmp eq ptr %dtor.i147, null
  br i1 %157, label %skip_dtor.i140, label %call_dtor.i148

call_dtor.i148:                                   ; preds = %read_dtor.i145
  tail call void %dtor.i147(ptr nonnull %140)
  br label %skip_dtor.i140

skip_dtor.i140:                                   ; preds = %call_dtor.i148, %read_dtor.i145, %lookup_desc.i141, %do_free.i137
  tail call void @bucle_pool_free(ptr %hdr.i114)
  br label %bucle_arc_release.exit149

bucle_arc_release.exit149:                        ; preds = %bucle_arc_release.exit132, %skip_dtor.i140
  %158 = load ptr, ptr @__bucle.src.1.p, align 8
  %159 = icmp eq ptr %158, null
  br i1 %159, label %bucle_arc_retain.exit153, label %do_retain.i150

do_retain.i150:                                   ; preds = %bucle_arc_release.exit149
  %hdr.i151 = getelementptr i8, ptr %158, i64 -16
  %rc.i152 = load i64, ptr %hdr.i151, align 4
  %160 = add i64 %rc.i152, 1
  store i64 %160, ptr %hdr.i151, align 4
  br label %bucle_arc_retain.exit153

bucle_arc_retain.exit153:                         ; preds = %bucle_arc_release.exit149, %do_retain.i150
  %161 = load ptr, ptr @__bucle.src.1.q, align 8
  %162 = icmp eq ptr %161, null
  br i1 %162, label %bucle_arc_release.exit170, label %do_release.i154

do_release.i154:                                  ; preds = %bucle_arc_retain.exit153
  %hdr.i155 = getelementptr i8, ptr %161, i64 -16
  %rc.i156 = load i64, ptr %hdr.i155, align 4
  %rc1.i157 = add i64 %rc.i156, -1
  store i64 %rc1.i157, ptr %hdr.i155, align 4
  %163 = icmp eq i64 %rc1.i157, 0
  br i1 %163, label %do_free.i158, label %bucle_arc_release.exit170

do_free.i158:                                     ; preds = %do_release.i154
  %tidp.i159 = getelementptr i8, ptr %161, i64 -8
  %tid.i160 = load i32, ptr %tidp.i159, align 4
  %164 = add i32 %tid.i160, -1
  %165 = icmp ult i32 %164, 63
  br i1 %165, label %lookup_desc.i162, label %skip_dtor.i161

lookup_desc.i162:                                 ; preds = %do_free.i158
  %idx.i163 = zext nneg i32 %tid.i160 to i64
  %slot.i164 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i163
  %desc.i165 = load ptr, ptr %slot.i164, align 8
  %166 = icmp eq ptr %desc.i165, null
  br i1 %166, label %skip_dtor.i161, label %read_dtor.i166

read_dtor.i166:                                   ; preds = %lookup_desc.i162
  %dtorp.i167 = getelementptr inbounds nuw i8, ptr %desc.i165, i64 16
  %dtor.i168 = load ptr, ptr %dtorp.i167, align 8
  %167 = icmp eq ptr %dtor.i168, null
  br i1 %167, label %skip_dtor.i161, label %call_dtor.i169

call_dtor.i169:                                   ; preds = %read_dtor.i166
  tail call void %dtor.i168(ptr nonnull %161)
  br label %skip_dtor.i161

skip_dtor.i161:                                   ; preds = %call_dtor.i169, %read_dtor.i166, %lookup_desc.i162, %do_free.i158
  tail call void @bucle_pool_free(ptr %hdr.i155)
  br label %bucle_arc_release.exit170

bucle_arc_release.exit170:                        ; preds = %bucle_arc_retain.exit153, %do_release.i154, %skip_dtor.i161
  store ptr %158, ptr @__bucle.src.1.q, align 8
  %168 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %169 = getelementptr inbounds nuw i8, ptr %168, i64 16
  %170 = load ptr, ptr %169, align 8, !tbaa !18
  store i8 60, ptr %170, align 1
  %171 = load ptr, ptr %169, align 8, !tbaa !18
  %172 = getelementptr inbounds nuw i8, ptr %171, i64 1
  store i8 0, ptr %172, align 1, !tbaa !23
  store i64 1, ptr %168, align 8, !tbaa !24
  %173 = load ptr, ptr @__bucle.src.1.p, align 8
  %174 = tail call ptr @pascal_string_ensure(ptr %173)
  %hdr.i.i.i = getelementptr i8, ptr %174, i64 -16
  %175 = load i64, ptr %hdr.i.i.i, align 4
  %176 = icmp eq i64 %175, 1
  br i1 %176, label %bucle_string_arc_unique.exit.i, label %do_release.i.i.i

do_release.i.i.i:                                 ; preds = %bucle_arc_release.exit170
  %177 = getelementptr inbounds nuw i8, ptr %174, i64 16
  %178 = load ptr, ptr %177, align 8, !tbaa !18
  %179 = load i64, ptr %174, align 8, !tbaa !24
  %180 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %179)
  %181 = getelementptr inbounds nuw i8, ptr %180, i64 16
  %182 = load ptr, ptr %181, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %182, ptr readonly align 1 %178, i64 %179, i1 false)
  %183 = load ptr, ptr %181, align 8, !tbaa !18
  %184 = getelementptr inbounds i8, ptr %183, i64 %179
  store i8 0, ptr %184, align 1, !tbaa !23
  store i64 %179, ptr %180, align 8, !tbaa !24
  %rc.i.i.i = load i64, ptr %hdr.i.i.i, align 8
  %rc1.i.i.i = add i64 %rc.i.i.i, -1
  store i64 %rc1.i.i.i, ptr %hdr.i.i.i, align 8
  %185 = icmp eq i64 %rc1.i.i.i, 0
  br i1 %185, label %do_free.i.i.i, label %bucle_string_arc_unique.exit.i

do_free.i.i.i:                                    ; preds = %do_release.i.i.i
  %tidp.i.i.i = getelementptr i8, ptr %174, i64 -8
  %tid.i.i.i = load i32, ptr %tidp.i.i.i, align 4
  %186 = add i32 %tid.i.i.i, -1
  %187 = icmp ult i32 %186, 63
  br i1 %187, label %lookup_desc.i.i.i, label %skip_dtor.i.i.i

lookup_desc.i.i.i:                                ; preds = %do_free.i.i.i
  %idx.i.i.i = zext nneg i32 %tid.i.i.i to i64
  %slot.i.i.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i
  %desc.i.i.i = load ptr, ptr %slot.i.i.i, align 8
  %188 = icmp eq ptr %desc.i.i.i, null
  br i1 %188, label %skip_dtor.i.i.i, label %read_dtor.i.i.i

read_dtor.i.i.i:                                  ; preds = %lookup_desc.i.i.i
  %dtorp.i.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i.i, i64 16
  %dtor.i.i.i = load ptr, ptr %dtorp.i.i.i, align 8
  %189 = icmp eq ptr %dtor.i.i.i, null
  br i1 %189, label %skip_dtor.i.i.i, label %call_dtor.i.i.i

call_dtor.i.i.i:                                  ; preds = %read_dtor.i.i.i
  tail call void %dtor.i.i.i(ptr nonnull %174) #30
  br label %skip_dtor.i.i.i

skip_dtor.i.i.i:                                  ; preds = %call_dtor.i.i.i, %read_dtor.i.i.i, %lookup_desc.i.i.i, %do_free.i.i.i
  tail call void @bucle_pool_free(ptr %hdr.i.i.i)
  br label %bucle_string_arc_unique.exit.i

bucle_string_arc_unique.exit.i:                   ; preds = %skip_dtor.i.i.i, %do_release.i.i.i, %bucle_arc_release.exit170
  %190 = phi ptr [ %180, %skip_dtor.i.i.i ], [ %174, %bucle_arc_release.exit170 ], [ %180, %do_release.i.i.i ]
  store ptr %190, ptr @__bucle.src.1.p, align 8
  tail call void @pascal_string_insert(ptr nonnull %168, ptr nonnull %190, i64 1)
  %hdr.i.i171 = getelementptr i8, ptr %168, i64 -16
  %rc.i.i172 = load i64, ptr %hdr.i.i171, align 4
  %rc1.i.i173 = add i64 %rc.i.i172, -1
  store i64 %rc1.i.i173, ptr %hdr.i.i171, align 4
  %191 = icmp eq i64 %rc1.i.i173, 0
  br i1 %191, label %do_free.i.i174, label %__bucle.src.4.bump.exit

do_free.i.i174:                                   ; preds = %bucle_string_arc_unique.exit.i
  %tidp.i.i175 = getelementptr i8, ptr %168, i64 -8
  %tid.i.i176 = load i32, ptr %tidp.i.i175, align 4
  %192 = add i32 %tid.i.i176, -1
  %193 = icmp ult i32 %192, 63
  br i1 %193, label %lookup_desc.i.i178, label %skip_dtor.i.i177

lookup_desc.i.i178:                               ; preds = %do_free.i.i174
  %idx.i.i179 = zext nneg i32 %tid.i.i176 to i64
  %slot.i.i180 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i179
  %desc.i.i181 = load ptr, ptr %slot.i.i180, align 8
  %194 = icmp eq ptr %desc.i.i181, null
  br i1 %194, label %skip_dtor.i.i177, label %read_dtor.i.i182

read_dtor.i.i182:                                 ; preds = %lookup_desc.i.i178
  %dtorp.i.i183 = getelementptr inbounds nuw i8, ptr %desc.i.i181, i64 16
  %dtor.i.i184 = load ptr, ptr %dtorp.i.i183, align 8
  %195 = icmp eq ptr %dtor.i.i184, null
  br i1 %195, label %skip_dtor.i.i177, label %call_dtor.i.i185

call_dtor.i.i185:                                 ; preds = %read_dtor.i.i182
  tail call void %dtor.i.i184(ptr nonnull %168)
  br label %skip_dtor.i.i177

skip_dtor.i.i177:                                 ; preds = %call_dtor.i.i185, %read_dtor.i.i182, %lookup_desc.i.i178, %do_free.i.i174
  tail call void @bucle_pool_free(ptr %hdr.i.i171)
  br label %__bucle.src.4.bump.exit

__bucle.src.4.bump.exit:                          ; preds = %bucle_string_arc_unique.exit.i, %skip_dtor.i.i177
  %196 = load ptr, ptr @__bucle.src.1.p, align 8
  %197 = icmp eq ptr %196, null
  br i1 %197, label %write_cstr.exit186, label %198

198:                                              ; preds = %__bucle.src.4.bump.exit
  %199 = getelementptr inbounds nuw i8, ptr %196, i64 16
  %200 = load ptr, ptr %199, align 8, !tbaa !18
  br label %write_cstr.exit186

write_cstr.exit186:                               ; preds = %__bucle.src.4.bump.exit, %198
  %201 = phi ptr [ %200, %198 ], [ @kPascalEmptyStringData, %__bucle.src.4.bump.exit ]
  %202 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.33, ptr noundef %201) #30
  %203 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %204 = getelementptr inbounds nuw i8, ptr %203, i64 16
  %205 = load ptr, ptr %204, align 8, !tbaa !18
  store i8 32, ptr %205, align 1
  %206 = load ptr, ptr %204, align 8, !tbaa !18
  %207 = getelementptr inbounds nuw i8, ptr %206, i64 1
  store i8 0, ptr %207, align 1, !tbaa !23
  store i64 1, ptr %203, align 8, !tbaa !24
  %208 = load ptr, ptr %204, align 8, !tbaa !18
  %209 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.33, ptr noundef %208) #30
  %210 = load ptr, ptr @__bucle.src.1.q, align 8
  %211 = icmp eq ptr %210, null
  br i1 %211, label %write_cstr.exit187, label %212

212:                                              ; preds = %write_cstr.exit186
  %213 = getelementptr inbounds nuw i8, ptr %210, i64 16
  %214 = load ptr, ptr %213, align 8, !tbaa !18
  br label %write_cstr.exit187

write_cstr.exit187:                               ; preds = %write_cstr.exit186, %212
  %215 = phi ptr [ %214, %212 ], [ @kPascalEmptyStringData, %write_cstr.exit186 ]
  %216 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.33, ptr noundef %215) #30
  %putchar.i188 = tail call i32 @putchar(i32 10)
  %hdr.i190 = getelementptr i8, ptr %203, i64 -16
  %rc.i191 = load i64, ptr %hdr.i190, align 4
  %rc1.i192 = add i64 %rc.i191, -1
  store i64 %rc1.i192, ptr %hdr.i190, align 4
  %217 = icmp eq i64 %rc1.i192, 0
  br i1 %217, label %do_free.i193, label %bucle_arc_release.exit205

do_free.i193:                                     ; preds = %write_cstr.exit187
  %tidp.i194 = getelementptr i8, ptr %203, i64 -8
  %tid.i195 = load i32, ptr %tidp.i194, align 4
  %218 = add i32 %tid.i195, -1
  %219 = icmp ult i32 %218, 63
  br i1 %219, label %lookup_desc.i197, label %skip_dtor.i196

lookup_desc.i197:                                 ; preds = %do_free.i193
  %idx.i198 = zext nneg i32 %tid.i195 to i64
  %slot.i199 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i198
  %desc.i200 = load ptr, ptr %slot.i199, align 8
  %220 = icmp eq ptr %desc.i200, null
  br i1 %220, label %skip_dtor.i196, label %read_dtor.i201

read_dtor.i201:                                   ; preds = %lookup_desc.i197
  %dtorp.i202 = getelementptr inbounds nuw i8, ptr %desc.i200, i64 16
  %dtor.i203 = load ptr, ptr %dtorp.i202, align 8
  %221 = icmp eq ptr %dtor.i203, null
  br i1 %221, label %skip_dtor.i196, label %call_dtor.i204

call_dtor.i204:                                   ; preds = %read_dtor.i201
  tail call void %dtor.i203(ptr nonnull %203)
  br label %skip_dtor.i196

skip_dtor.i196:                                   ; preds = %call_dtor.i204, %read_dtor.i201, %lookup_desc.i197, %do_free.i193
  tail call void @bucle_pool_free(ptr %hdr.i190)
  br label %bucle_arc_release.exit205

bucle_arc_release.exit205:                        ; preds = %write_cstr.exit187, %skip_dtor.i196
  %222 = load ptr, ptr @__bucle.src.1.t, align 8
  %223 = icmp eq ptr %222, null
  br i1 %223, label %bucle_arc_retain.exit209, label %do_retain.i206

do_retain.i206:                                   ; preds = %bucle_arc_release.exit205
  %hdr.i207 = getelementptr i8, ptr %222, i64 -16
  %rc.i208 = load i64, ptr %hdr.i207, align 4
  %224 = add i64 %rc.i208, 1
  store i64 %224, ptr %hdr.i207, align 4
  br label %bucle_arc_retain.exit209

bucle_arc_retain.exit209:                         ; preds = %bucle_arc_release.exit205, %do_retain.i206
  %225 = load ptr, ptr @__bucle.src.1.a, align 8
  %226 = icmp eq ptr %225, null
  br i1 %226, label %bucle_arc_release.exit226, label %do_release.i210

do_release.i210:                                  ; preds = %bucle_arc_retain.exit209
  %hdr.i211 = getelementptr i8, ptr %225, i64 -16
  %rc.i212 = load i64, ptr %hdr.i211, align 4
  %rc1.i213 = add i64 %rc.i212, -1
  store i64 %rc1.i213, ptr %hdr.i211, align 4
  %227 = icmp eq i64 %rc1.i213, 0
  br i1 %227, label %do_free.i214, label %bucle_arc_release.exit226

do_free.i214:                                     ; preds = %do_release.i210
  %tidp.i215 = getelementptr i8, ptr %225, i64 -8
  %tid.i216 = load i32, ptr %tidp.i215, align 4
  %228 = add i32 %tid.i216, -1
  %229 = icmp ult i32 %228, 63
  br i1 %229, label %lookup_desc.i218, label %skip_dtor.i217

lookup_desc.i218:                                 ; preds = %do_free.i214
  %idx.i219 = zext nneg i32 %tid.i216 to i64
  %slot.i220 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i219
  %desc.i221 = load ptr, ptr %slot.i220, align 8
  %230 = icmp eq ptr %desc.i221, null
  br i1 %230, label %skip_dtor.i217, label %read_dtor.i222

read_dtor.i222:                                   ; preds = %lookup_desc.i218
  %dtorp.i223 = getelementptr inbounds nuw i8, ptr %desc.i221, i64 16
  %dtor.i224 = load ptr, ptr %dtorp.i223, align 8
  %231 = icmp eq ptr %dtor.i224, null
  br i1 %231, label %skip_dtor.i217, label %call_dtor.i225

call_dtor.i225:                                   ; preds = %read_dtor.i222
  tail call void %dtor.i224(ptr nonnull %225)
  br label %skip_dtor.i217

skip_dtor.i217:                                   ; preds = %call_dtor.i225, %read_dtor.i222, %lookup_desc.i218, %do_free.i214
  tail call void @bucle_pool_free(ptr %hdr.i211)
  br label %bucle_arc_release.exit226

bucle_arc_release.exit226:                        ; preds = %bucle_arc_retain.exit209, %do_release.i210, %skip_dtor.i217
  store ptr %222, ptr @__bucle.src.1.a, align 8
  %232 = load ptr, ptr @__bucle.src.1.t, align 8
  %233 = icmp eq ptr %232, null
  br i1 %233, label %bucle_arc_retain.exit230, label %do_retain.i227

do_retain.i227:                                   ; preds = %bucle_arc_release.exit226
  %hdr.i228 = getelementptr i8, ptr %232, i64 -16
  %rc.i229 = load i64, ptr %hdr.i228, align 4
  %234 = add i64 %rc.i229, 1
  store i64 %234, ptr %hdr.i228, align 4
  br label %bucle_arc_retain.exit230

bucle_arc_retain.exit230:                         ; preds = %bucle_arc_release.exit226, %do_retain.i227
  %235 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.a, i64 8), align 8
  %236 = icmp eq ptr %235, null
  br i1 %236, label %bucle_arc_release.exit247, label %do_release.i231

do_release.i231:                                  ; preds = %bucle_arc_retain.exit230
  %hdr.i232 = getelementptr i8, ptr %235, i64 -16
  %rc.i233 = load i64, ptr %hdr.i232, align 4
  %rc1.i234 = add i64 %rc.i233, -1
  store i64 %rc1.i234, ptr %hdr.i232, align 4
  %237 = icmp eq i64 %rc1.i234, 0
  br i1 %237, label %do_free.i235, label %bucle_arc_release.exit247

do_free.i235:                                     ; preds = %do_release.i231
  %tidp.i236 = getelementptr i8, ptr %235, i64 -8
  %tid.i237 = load i32, ptr %tidp.i236, align 4
  %238 = add i32 %tid.i237, -1
  %239 = icmp ult i32 %238, 63
  br i1 %239, label %lookup_desc.i239, label %skip_dtor.i238

lookup_desc.i239:                                 ; preds = %do_free.i235
  %idx.i240 = zext nneg i32 %tid.i237 to i64
  %slot.i241 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i240
  %desc.i242 = load ptr, ptr %slot.i241, align 8
  %240 = icmp eq ptr %desc.i242, null
  br i1 %240, label %skip_dtor.i238, label %read_dtor.i243

read_dtor.i243:                                   ; preds = %lookup_desc.i239
  %dtorp.i244 = getelementptr inbounds nuw i8, ptr %desc.i242, i64 16
  %dtor.i245 = load ptr, ptr %dtorp.i244, align 8
  %241 = icmp eq ptr %dtor.i245, null
  br i1 %241, label %skip_dtor.i238, label %call_dtor.i246

call_dtor.i246:                                   ; preds = %read_dtor.i243
  tail call void %dtor.i245(ptr nonnull %235)
  br label %skip_dtor.i238

skip_dtor.i238:                                   ; preds = %call_dtor.i246, %read_dtor.i243, %lookup_desc.i239, %do_free.i235
  tail call void @bucle_pool_free(ptr %hdr.i232)
  br label %bucle_arc_release.exit247

bucle_arc_release.exit247:                        ; preds = %bucle_arc_retain.exit230, %do_release.i231, %skip_dtor.i238
  store ptr %232, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.a, i64 8), align 8
  %242 = load ptr, ptr @__bucle.src.1.t, align 8
  %243 = icmp eq ptr %242, null
  br i1 %243, label %write_cstr.exit267, label %bucle_arc_refcount.exit.i248

bucle_arc_refcount.exit.i248:                     ; preds = %bucle_arc_release.exit247
  %hdr.i.i249 = getelementptr i8, ptr %242, i64 -16
  %244 = load i64, ptr %hdr.i.i249, align 4
  %245 = icmp eq i64 %244, 1
  br i1 %245, label %259, label %do_release.i.i250

do_release.i.i250:                                ; preds = %bucle_arc_refcount.exit.i248
  %246 = getelementptr inbounds nuw i8, ptr %242, i64 16
  %247 = load ptr, ptr %246, align 8, !tbaa !18
  %248 = load i64, ptr %242, align 8, !tbaa !24
  %249 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %248)
  %250 = getelementptr inbounds nuw i8, ptr %249, i64 16
  %251 = load ptr, ptr %250, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %251, ptr readonly align 1 %247, i64 %248, i1 false)
  %252 = load ptr, ptr %250, align 8, !tbaa !18
  %253 = getelementptr inbounds i8, ptr %252, i64 %248
  store i8 0, ptr %253, align 1, !tbaa !23
  store i64 %248, ptr %249, align 8, !tbaa !24
  %rc.i.i251 = load i64, ptr %hdr.i.i249, align 8
  %rc1.i.i252 = add i64 %rc.i.i251, -1
  store i64 %rc1.i.i252, ptr %hdr.i.i249, align 8
  %254 = icmp eq i64 %rc1.i.i252, 0
  br i1 %254, label %do_free.i.i253, label %259

do_free.i.i253:                                   ; preds = %do_release.i.i250
  %tidp.i.i254 = getelementptr i8, ptr %242, i64 -8
  %tid.i.i255 = load i32, ptr %tidp.i.i254, align 4
  %255 = add i32 %tid.i.i255, -1
  %256 = icmp ult i32 %255, 63
  br i1 %256, label %lookup_desc.i.i257, label %skip_dtor.i.i256

lookup_desc.i.i257:                               ; preds = %do_free.i.i253
  %idx.i.i258 = zext nneg i32 %tid.i.i255 to i64
  %slot.i.i259 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i258
  %desc.i.i260 = load ptr, ptr %slot.i.i259, align 8
  %257 = icmp eq ptr %desc.i.i260, null
  br i1 %257, label %skip_dtor.i.i256, label %read_dtor.i.i261

read_dtor.i.i261:                                 ; preds = %lookup_desc.i.i257
  %dtorp.i.i262 = getelementptr inbounds nuw i8, ptr %desc.i.i260, i64 16
  %dtor.i.i263 = load ptr, ptr %dtorp.i.i262, align 8
  %258 = icmp eq ptr %dtor.i.i263, null
  br i1 %258, label %skip_dtor.i.i256, label %call_dtor.i.i264

call_dtor.i.i264:                                 ; preds = %read_dtor.i.i261
  tail call void %dtor.i.i263(ptr nonnull %242) #30
  br label %skip_dtor.i.i256

skip_dtor.i.i256:                                 ; preds = %call_dtor.i.i264, %read_dtor.i.i261, %lookup_desc.i.i257, %do_free.i.i253
  tail call void @bucle_pool_free(ptr %hdr.i.i249)
  br label %259

259:                                              ; preds = %bucle_arc_refcount.exit.i248, %do_release.i.i250, %skip_dtor.i.i256
  %.ph518 = phi ptr [ %249, %skip_dtor.i.i256 ], [ %249, %do_release.i.i250 ], [ %242, %bucle_arc_refcount.exit.i248 ]
  store ptr %.ph518, ptr @__bucle.src.1.t, align 8
  %260 = load i64, ptr %.ph518, align 8, !tbaa !24
  %261 = icmp slt i64 %260, 1
  br i1 %261, label %pascal_string_delete.exit266.thread520, label %pascal_string_delete.exit266

pascal_string_delete.exit266:                     ; preds = %259
  %262 = add nsw i64 %260, -1
  %263 = getelementptr inbounds nuw i8, ptr %.ph518, i64 16
  %264 = load ptr, ptr %263, align 8, !tbaa !18
  %265 = getelementptr inbounds nuw i8, ptr %264, i64 1
  tail call void @llvm.memmove.p0.p0.i64(ptr align 1 %264, ptr nonnull align 1 %265, i64 %262, i1 false)
  %266 = load ptr, ptr %263, align 8, !tbaa !18
  %267 = getelementptr inbounds nuw i8, ptr %266, i64 %262
  store i8 0, ptr %267, align 1, !tbaa !23
  store i64 %262, ptr %.ph518, align 8, !tbaa !24
  %.pr519 = load ptr, ptr @__bucle.src.1.t, align 8
  %268 = icmp eq ptr %.pr519, null
  br i1 %268, label %write_cstr.exit267, label %pascal_string_delete.exit266.thread520

pascal_string_delete.exit266.thread520:           ; preds = %259, %pascal_string_delete.exit266
  %269 = phi ptr [ %.pr519, %pascal_string_delete.exit266 ], [ %.ph518, %259 ]
  %270 = getelementptr inbounds nuw i8, ptr %269, i64 16
  %271 = load ptr, ptr %270, align 8, !tbaa !18
  br label %write_cstr.exit267

write_cstr.exit267:                               ; preds = %bucle_arc_release.exit247, %pascal_string_delete.exit266, %pascal_string_delete.exit266.thread520
  %272 = phi ptr [ %271, %pascal_string_delete.exit266.thread520 ], [ @kPascalEmptyStringData, %pascal_string_delete.exit266 ], [ @kPascalEmptyStringData, %bucle_arc_release.exit247 ]
  %273 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.33, ptr noundef %272) #30
  %274 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %275 = getelementptr inbounds nuw i8, ptr %274, i64 16
  %276 = load ptr, ptr %275, align 8, !tbaa !18
  store i8 32, ptr %276, align 1
  %277 = load ptr, ptr %275, align 8, !tbaa !18
  %278 = getelementptr inbounds nuw i8, ptr %277, i64 1
  store i8 0, ptr %278, align 1, !tbaa !23
  store i64 1, ptr %274, align 8, !tbaa !24
  %279 = load ptr, ptr %275, align 8, !tbaa !18
  %280 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.33, ptr noundef %279) #30
  %281 = load ptr, ptr @__bucle.src.1.a, align 8
  %282 = icmp eq ptr %281, null
  br i1 %282, label %write_cstr.exit268, label %283

283:                                              ; preds = %write_cstr.exit267
  %284 = getelementptr inbounds nuw i8, ptr %281, i64 16
  %285 = load ptr, ptr %284, align 8, !tbaa !18
  br label %write_cstr.exit268

write_cstr.exit268:                               ; preds = %write_cstr.exit267, %283
  %286 = phi ptr [ %285, %283 ], [ @kPascalEmptyStringData, %write_cstr.exit267 ]
  %287 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.33, ptr noundef %286) #30
  %288 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %289 = getelementptr inbounds nuw i8, ptr %288, i64 16
  %290 = load ptr, ptr %289, align 8, !tbaa !18
  store i8 32, ptr %290, align 1
  %291 = load ptr, ptr %289, align 8, !tbaa !18
  %292 = getelementptr inbounds nuw i8, ptr %291, i64 1
  store i8 0, ptr %292, align 1, !tbaa !23
  store i64 1, ptr %288, align 8, !tbaa !24
  %293 = load ptr, ptr %289, align 8, !tbaa !18
  %294 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.33, ptr noundef %293) #30
  %295 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.a, i64 8), align 8
  %296 = icmp eq ptr %295, null
  br i1 %296, label %write_cstr.exit269, label %297

297:                                              ; preds = %write_cstr.exit268
  %298 = getelementptr inbounds nuw i8, ptr %295, i64 16
  %299 = load ptr, ptr %298, align 8, !tbaa !18
  br label %write_cstr.exit269

write_cstr.exit269:                               ; preds = %write_cstr.exit268, %297
  %300 = phi ptr [ %299, %297 ], [ @kPascalEmptyStringData, %write_cstr.exit268 ]
  %301 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.33, ptr noundef %300) #30
  %putchar.i270 = tail call i32 @putchar(i32 10)
  %hdr.i272 = getelementptr i8, ptr %288, i64 -16
  %rc.i273 = load i64, ptr %hdr.i272, align 4
  %rc1.i274 = add i64 %rc.i273, -1
  store i64 %rc1.i274, ptr %hdr.i272, align 4
  %302 = icmp eq i64 %rc1.i274, 0
  br i1 %302, label %do_free.i275, label %bucle_arc_release.exit287

do_free.i275:                                     ; preds = %write_cstr.exit269
  %tidp.i276 = getelementptr i8, ptr %288, i64 -8
  %tid.i277 = load i32, ptr %tidp.i276, align 4
  %303 = add i32 %tid.i277, -1
  %304 = icmp ult i32 %303, 63
  br i1 %304, label %lookup_desc.i279, label %skip_dtor.i278

lookup_desc.i279:                                 ; preds = %do_free.i275
  %idx.i280 = zext nneg i32 %tid.i277 to i64
  %slot.i281 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i280
  %desc.i282 = load ptr, ptr %slot.i281, align 8
  %305 = icmp eq ptr %desc.i282, null
  br i1 %305, label %skip_dtor.i278, label %read_dtor.i283

read_dtor.i283:                                   ; preds = %lookup_desc.i279
  %dtorp.i284 = getelementptr inbounds nuw i8, ptr %desc.i282, i64 16
  %dtor.i285 = load ptr, ptr %dtorp.i284, align 8
  %306 = icmp eq ptr %dtor.i285, null
  br i1 %306, label %skip_dtor.i278, label %call_dtor.i286

call_dtor.i286:                                   ; preds = %read_dtor.i283
  tail call void %dtor.i285(ptr nonnull %288)
  br label %skip_dtor.i278

skip_dtor.i278:                                   ; preds = %call_dtor.i286, %read_dtor.i283, %lookup_desc.i279, %do_free.i275
  tail call void @bucle_pool_free(ptr %hdr.i272)
  br label %bucle_arc_release.exit287

bucle_arc_release.exit287:                        ; preds = %write_cstr.exit269, %skip_dtor.i278
  %hdr.i289 = getelementptr i8, ptr %274, i64 -16
  %rc.i290 = load i64, ptr %hdr.i289, align 4
  %rc1.i291 = add i64 %rc.i290, -1
  store i64 %rc1.i291, ptr %hdr.i289, align 4
  %307 = icmp eq i64 %rc1.i291, 0
  br i1 %307, label %do_free.i292, label %bucle_arc_release.exit304

do_free.i292:                                     ; preds = %bucle_arc_release.exit287
  %tidp.i293 = getelementptr i8, ptr %274, i64 -8
  %tid.i294 = load i32, ptr %tidp.i293, align 4
  %308 = add i32 %tid.i294, -1
  %309 = icmp ult i32 %308, 63
  br i1 %309, label %lookup_desc.i296, label %skip_dtor.i295

lookup_desc.i296:                                 ; preds = %do_free.i292
  %idx.i297 = zext nneg i32 %tid.i294 to i64
  %slot.i298 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i297
  %desc.i299 = load ptr, ptr %slot.i298, align 8
  %310 = icmp eq ptr %desc.i299, null
  br i1 %310, label %skip_dtor.i295, label %read_dtor.i300

read_dtor.i300:                                   ; preds = %lookup_desc.i296
  %dtorp.i301 = getelementptr inbounds nuw i8, ptr %desc.i299, i64 16
  %dtor.i302 = load ptr, ptr %dtorp.i301, align 8
  %311 = icmp eq ptr %dtor.i302, null
  br i1 %311, label %skip_dtor.i295, label %call_dtor.i303

call_dtor.i303:                                   ; preds = %read_dtor.i300
  tail call void %dtor.i302(ptr nonnull %274)
  br label %skip_dtor.i295

skip_dtor.i295:                                   ; preds = %call_dtor.i303, %read_dtor.i300, %lookup_desc.i296, %do_free.i292
  tail call void @bucle_pool_free(ptr %hdr.i289)
  br label %bucle_arc_release.exit304

bucle_arc_release.exit304:                        ; preds = %bucle_arc_release.exit287, %skip_dtor.i295
  %312 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 4)
  %313 = getelementptr inbounds nuw i8, ptr %312, i64 16
  %314 = load ptr, ptr %313, align 8, !tbaa !18
  store i32 1869377395, ptr %314, align 1
  %315 = load ptr, ptr %313, align 8, !tbaa !18
  %316 = getelementptr inbounds nuw i8, ptr %315, i64 4
  store i8 0, ptr %316, align 1, !tbaa !23
  store i64 4, ptr %312, align 8, !tbaa !24
  %hdr.i306 = getelementptr i8, ptr %312, i64 -16
  %rc.i307 = load i64, ptr %hdr.i306, align 8
  %317 = add i64 %rc.i307, 1
  store i64 %317, ptr %hdr.i306, align 8
  %318 = load ptr, ptr @__bucle.src.4.only, align 8
  %319 = icmp eq ptr %318, null
  br i1 %319, label %bucle_arc_release.exit324, label %do_release.i308

do_release.i308:                                  ; preds = %bucle_arc_release.exit304
  %hdr.i309 = getelementptr i8, ptr %318, i64 -16
  %rc.i310 = load i64, ptr %hdr.i309, align 4
  %rc1.i311 = add i64 %rc.i310, -1
  store i64 %rc1.i311, ptr %hdr.i309, align 4
  %320 = icmp eq i64 %rc1.i311, 0
  br i1 %320, label %do_free.i312, label %bucle_arc_release.exit324

do_free.i312:                                     ; preds = %do_release.i308
  %tidp.i313 = getelementptr i8, ptr %318, i64 -8
  %tid.i314 = load i32, ptr %tidp.i313, align 4
  %321 = add i32 %tid.i314, -1
  %322 = icmp ult i32 %321, 63
  br i1 %322, label %lookup_desc.i316, label %skip_dtor.i315

lookup_desc.i316:                                 ; preds = %do_free.i312
  %idx.i317 = zext nneg i32 %tid.i314 to i64
  %slot.i318 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i317
  %desc.i319 = load ptr, ptr %slot.i318, align 8
  %323 = icmp eq ptr %desc.i319, null
  br i1 %323, label %skip_dtor.i315, label %read_dtor.i320

read_dtor.i320:                                   ; preds = %lookup_desc.i316
  %dtorp.i321 = getelementptr inbounds nuw i8, ptr %desc.i319, i64 16
  %dtor.i322 = load ptr, ptr %dtorp.i321, align 8
  %324 = icmp eq ptr %dtor.i322, null
  br i1 %324, label %skip_dtor.i315, label %call_dtor.i323

call_dtor.i323:                                   ; preds = %read_dtor.i320
  tail call void %dtor.i322(ptr nonnull %318)
  br label %skip_dtor.i315

skip_dtor.i315:                                   ; preds = %call_dtor.i323, %read_dtor.i320, %lookup_desc.i316, %do_free.i312
  tail call void @bucle_pool_free(ptr %hdr.i309)
  br label %bucle_arc_release.exit324

bucle_arc_release.exit324:                        ; preds = %bucle_arc_release.exit304, %do_release.i308, %skip_dtor.i315
  store ptr %312, ptr @__bucle.src.4.only, align 8
  %rc.i327 = load i64, ptr %hdr.i306, align 4
  %rc1.i328 = add i64 %rc.i327, -1
  store i64 %rc1.i328, ptr %hdr.i306, align 4
  %325 = icmp eq i64 %rc1.i328, 0
  br i1 %325, label %do_free.i329, label %bucle_arc_release.exit341

do_free.i329:                                     ; preds = %bucle_arc_release.exit324
  %tidp.i330 = getelementptr i8, ptr %312, i64 -8
  %tid.i331 = load i32, ptr %tidp.i330, align 4
  %326 = add i32 %tid.i331, -1
  %327 = icmp ult i32 %326, 63
  br i1 %327, label %lookup_desc.i333, label %skip_dtor.i332

lookup_desc.i333:                                 ; preds = %do_free.i329
  %idx.i334 = zext nneg i32 %tid.i331 to i64
  %slot.i335 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i334
  %desc.i336 = load ptr, ptr %slot.i335, align 8
  %328 = icmp eq ptr %desc.i336, null
  br i1 %328, label %skip_dtor.i332, label %read_dtor.i337

read_dtor.i337:                                   ; preds = %lookup_desc.i333
  %dtorp.i338 = getelementptr inbounds nuw i8, ptr %desc.i336, i64 16
  %dtor.i339 = load ptr, ptr %dtorp.i338, align 8
  %329 = icmp eq ptr %dtor.i339, null
  br i1 %329, label %skip_dtor.i332, label %call_dtor.i340

call_dtor.i340:                                   ; preds = %read_dtor.i337
  tail call void %dtor.i339(ptr nonnull %312)
  br label %skip_dtor.i332

skip_dtor.i332:                                   ; preds = %call_dtor.i340, %read_dtor.i337, %lookup_desc.i333, %do_free.i329
  tail call void @bucle_pool_free(ptr %hdr.i306)
  br label %bucle_arc_release.exit341

bucle_arc_release.exit341:                        ; preds = %bucle_arc_release.exit324, %skip_dtor.i332
  %330 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %331 = getelementptr inbounds nuw i8, ptr %330, i64 16
  %332 = load ptr, ptr %331, align 8, !tbaa !18
  store i8 43, ptr %332, align 1
  %333 = load ptr, ptr %331, align 8, !tbaa !18
  %334 = getelementptr inbounds nuw i8, ptr %333, i64 1
  store i8 0, ptr %334, align 1, !tbaa !23
  store i64 1, ptr %330, align 8, !tbaa !24
  %335 = load ptr, ptr @__bucle.src.4.only, align 8
  %336 = tail call ptr @pascal_string_ensure(ptr %335)
  %hdr.i.i343 = getelementptr i8, ptr %336, i64 -16
  %337 = load i64, ptr %hdr.i.i343, align 4
  %338 = icmp eq i64 %337, 1
  br i1 %338, label %bucle_string_arc_unique.exit359, label %do_release.i.i344

do_release.i.i344:                                ; preds = %bucle_arc_release.exit341
  %339 = getelementptr inbounds nuw i8, ptr %336, i64 16
  %340 = load ptr, ptr %339, align 8, !tbaa !18
  %341 = load i64, ptr %336, align 8, !tbaa !24
  %342 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %341)
  %343 = getelementptr inbounds nuw i8, ptr %342, i64 16
  %344 = load ptr, ptr %343, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %344, ptr readonly align 1 %340, i64 %341, i1 false)
  %345 = load ptr, ptr %343, align 8, !tbaa !18
  %346 = getelementptr inbounds i8, ptr %345, i64 %341
  store i8 0, ptr %346, align 1, !tbaa !23
  store i64 %341, ptr %342, align 8, !tbaa !24
  %rc.i.i345 = load i64, ptr %hdr.i.i343, align 8
  %rc1.i.i346 = add i64 %rc.i.i345, -1
  store i64 %rc1.i.i346, ptr %hdr.i.i343, align 8
  %347 = icmp eq i64 %rc1.i.i346, 0
  br i1 %347, label %do_free.i.i347, label %bucle_string_arc_unique.exit359

do_free.i.i347:                                   ; preds = %do_release.i.i344
  %tidp.i.i348 = getelementptr i8, ptr %336, i64 -8
  %tid.i.i349 = load i32, ptr %tidp.i.i348, align 4
  %348 = add i32 %tid.i.i349, -1
  %349 = icmp ult i32 %348, 63
  br i1 %349, label %lookup_desc.i.i351, label %skip_dtor.i.i350

lookup_desc.i.i351:                               ; preds = %do_free.i.i347
  %idx.i.i352 = zext nneg i32 %tid.i.i349 to i64
  %slot.i.i353 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i352
  %desc.i.i354 = load ptr, ptr %slot.i.i353, align 8
  %350 = icmp eq ptr %desc.i.i354, null
  br i1 %350, label %skip_dtor.i.i350, label %read_dtor.i.i355

read_dtor.i.i355:                                 ; preds = %lookup_desc.i.i351
  %dtorp.i.i356 = getelementptr inbounds nuw i8, ptr %desc.i.i354, i64 16
  %dtor.i.i357 = load ptr, ptr %dtorp.i.i356, align 8
  %351 = icmp eq ptr %dtor.i.i357, null
  br i1 %351, label %skip_dtor.i.i350, label %call_dtor.i.i358

call_dtor.i.i358:                                 ; preds = %read_dtor.i.i355
  tail call void %dtor.i.i357(ptr nonnull %336) #30
  br label %skip_dtor.i.i350

skip_dtor.i.i350:                                 ; preds = %call_dtor.i.i358, %read_dtor.i.i355, %lookup_desc.i.i351, %do_free.i.i347
  tail call void @bucle_pool_free(ptr %hdr.i.i343)
  br label %bucle_string_arc_unique.exit359

bucle_string_arc_unique.exit359:                  ; preds = %bucle_arc_release.exit341, %do_release.i.i344, %skip_dtor.i.i350
  %352 = phi ptr [ %342, %skip_dtor.i.i350 ], [ %336, %bucle_arc_release.exit341 ], [ %342, %do_release.i.i344 ]
  store ptr %352, ptr @__bucle.src.4.only, align 8
  tail call void @pascal_string_insert(ptr nonnull %330, ptr nonnull %352, i64 5)
  %hdr.i361 = getelementptr i8, ptr %330, i64 -16
  %rc.i362 = load i64, ptr %hdr.i361, align 4
  %rc1.i363 = add i64 %rc.i362, -1
  store i64 %rc1.i363, ptr %hdr.i361, align 4
  %353 = icmp eq i64 %rc1.i363, 0
  br i1 %353, label %do_free.i364, label %bucle_arc_release.exit376

do_free.i364:                                     ; preds = %bucle_string_arc_unique.exit359
  %tidp.i365 = getelementptr i8, ptr %330, i64 -8
  %tid.i366 = load i32, ptr %tidp.i365, align 4
  %354 = add i32 %tid.i366, -1
  %355 = icmp ult i32 %354, 63
  br i1 %355, label %lookup_desc.i368, label %skip_dtor.i367

lookup_desc.i368:                                 ; preds = %do_free.i364
  %idx.i369 = zext nneg i32 %tid.i366 to i64
  %slot.i370 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i369
  %desc.i371 = load ptr, ptr %slot.i370, align 8
  %356 = icmp eq ptr %desc.i371, null
  br i1 %356, label %skip_dtor.i367, label %read_dtor.i372

read_dtor.i372:                                   ; preds = %lookup_desc.i368
  %dtorp.i373 = getelementptr inbounds nuw i8, ptr %desc.i371, i64 16
  %dtor.i374 = load ptr, ptr %dtorp.i373, align 8
  %357 = icmp eq ptr %dtor.i374, null
  br i1 %357, label %skip_dtor.i367, label %call_dtor.i375

call_dtor.i375:                                   ; preds = %read_dtor.i372
  tail call void %dtor.i374(ptr nonnull %330)
  br label %skip_dtor.i367

skip_dtor.i367:                                   ; preds = %call_dtor.i375, %read_dtor.i372, %lookup_desc.i368, %do_free.i364
  tail call void @bucle_pool_free(ptr %hdr.i361)
  br label %bucle_arc_release.exit376

bucle_arc_release.exit376:                        ; preds = %bucle_string_arc_unique.exit359, %skip_dtor.i367
  %358 = load ptr, ptr @__bucle.src.4.only, align 8
  %359 = icmp eq ptr %358, null
  br i1 %359, label %write_cstr.exit396, label %bucle_arc_refcount.exit.i377

bucle_arc_refcount.exit.i377:                     ; preds = %bucle_arc_release.exit376
  %hdr.i.i378 = getelementptr i8, ptr %358, i64 -16
  %360 = load i64, ptr %hdr.i.i378, align 4
  %361 = icmp eq i64 %360, 1
  br i1 %361, label %375, label %do_release.i.i379

do_release.i.i379:                                ; preds = %bucle_arc_refcount.exit.i377
  %362 = getelementptr inbounds nuw i8, ptr %358, i64 16
  %363 = load ptr, ptr %362, align 8, !tbaa !18
  %364 = load i64, ptr %358, align 8, !tbaa !24
  %365 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %364)
  %366 = getelementptr inbounds nuw i8, ptr %365, i64 16
  %367 = load ptr, ptr %366, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %367, ptr readonly align 1 %363, i64 %364, i1 false)
  %368 = load ptr, ptr %366, align 8, !tbaa !18
  %369 = getelementptr inbounds i8, ptr %368, i64 %364
  store i8 0, ptr %369, align 1, !tbaa !23
  store i64 %364, ptr %365, align 8, !tbaa !24
  %rc.i.i380 = load i64, ptr %hdr.i.i378, align 8
  %rc1.i.i381 = add i64 %rc.i.i380, -1
  store i64 %rc1.i.i381, ptr %hdr.i.i378, align 8
  %370 = icmp eq i64 %rc1.i.i381, 0
  br i1 %370, label %do_free.i.i382, label %375

do_free.i.i382:                                   ; preds = %do_release.i.i379
  %tidp.i.i383 = getelementptr i8, ptr %358, i64 -8
  %tid.i.i384 = load i32, ptr %tidp.i.i383, align 4
  %371 = add i32 %tid.i.i384, -1
  %372 = icmp ult i32 %371, 63
  br i1 %372, label %lookup_desc.i.i386, label %skip_dtor.i.i385

lookup_desc.i.i386:                               ; preds = %do_free.i.i382
  %idx.i.i387 = zext nneg i32 %tid.i.i384 to i64
  %slot.i.i388 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i387
  %desc.i.i389 = load ptr, ptr %slot.i.i388, align 8
  %373 = icmp eq ptr %desc.i.i389, null
  br i1 %373, label %skip_dtor.i.i385, label %read_dtor.i.i390

read_dtor.i.i390:                                 ; preds = %lookup_desc.i.i386
  %dtorp.i.i391 = getelementptr inbounds nuw i8, ptr %desc.i.i389, i64 16
  %dtor.i.i392 = load ptr, ptr %dtorp.i.i391, align 8
  %374 = icmp eq ptr %dtor.i.i392, null
  br i1 %374, label %skip_dtor.i.i385, label %call_dtor.i.i393

call_dtor.i.i393:                                 ; preds = %read_dtor.i.i390
  tail call void %dtor.i.i392(ptr nonnull %358) #30
  br label %skip_dtor.i.i385

skip_dtor.i.i385:                                 ; preds = %call_dtor.i.i393, %read_dtor.i.i390, %lookup_desc.i.i386, %do_free.i.i382
  tail call void @bucle_pool_free(ptr %hdr.i.i378)
  br label %375

375:                                              ; preds = %bucle_arc_refcount.exit.i377, %do_release.i.i379, %skip_dtor.i.i385
  %.ph521 = phi ptr [ %365, %skip_dtor.i.i385 ], [ %365, %do_release.i.i379 ], [ %358, %bucle_arc_refcount.exit.i377 ]
  store ptr %.ph521, ptr @__bucle.src.4.only, align 8
  %376 = load i64, ptr %.ph521, align 8, !tbaa !24
  %377 = icmp slt i64 %376, 1
  br i1 %377, label %pascal_string_delete.exit395.thread523, label %pascal_string_delete.exit395

pascal_string_delete.exit395:                     ; preds = %375
  %378 = add nsw i64 %376, -1
  %379 = getelementptr inbounds nuw i8, ptr %.ph521, i64 16
  %380 = load ptr, ptr %379, align 8, !tbaa !18
  %381 = getelementptr inbounds nuw i8, ptr %380, i64 1
  tail call void @llvm.memmove.p0.p0.i64(ptr align 1 %380, ptr nonnull align 1 %381, i64 %378, i1 false)
  %382 = load ptr, ptr %379, align 8, !tbaa !18
  %383 = getelementptr inbounds nuw i8, ptr %382, i64 %378
  store i8 0, ptr %383, align 1, !tbaa !23
  store i64 %378, ptr %.ph521, align 8, !tbaa !24
  %.pr522 = load ptr, ptr @__bucle.src.4.only, align 8
  %384 = icmp eq ptr %.pr522, null
  br i1 %384, label %write_cstr.exit396, label %pascal_string_delete.exit395.thread523

pascal_string_delete.exit395.thread523:           ; preds = %375, %pascal_string_delete.exit395
  %385 = phi ptr [ %.pr522, %pascal_string_delete.exit395 ], [ %.ph521, %375 ]
  %386 = getelementptr inbounds nuw i8, ptr %385, i64 16
  %387 = load ptr, ptr %386, align 8, !tbaa !18
  br label %write_cstr.exit396

write_cstr.exit396:                               ; preds = %bucle_arc_release.exit376, %pascal_string_delete.exit395, %pascal_string_delete.exit395.thread523
  %388 = phi ptr [ %387, %pascal_string_delete.exit395.thread523 ], [ @kPascalEmptyStringData, %pascal_string_delete.exit395 ], [ @kPascalEmptyStringData, %bucle_arc_release.exit376 ]
  %389 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.33, ptr noundef %388) #30
  %putchar.i397 = tail call i32 @putchar(i32 10)
  %390 = load ptr, ptr @__bucle.src.1.s, align 8
  %391 = icmp eq ptr %390, null
  br i1 %391, label %bucle_arc_release.exit414, label %do_release.i398

do_release.i398:                                  ; preds = %write_cstr.exit396
  %hdr.i399 = getelementptr i8, ptr %390, i64 -16
  %rc.i400 = load i64, ptr %hdr.i399, align 4
  %rc1.i401 = add i64 %rc.i400, -1
  store i64 %rc1.i401, ptr %hdr.i399, align 4
  %392 = icmp eq i64 %rc1.i401, 0
  br i1 %392, label %do_free.i402, label %bucle_arc_release.exit414

do_free.i402:                                     ; preds = %do_release.i398
  %tidp.i403 = getelementptr i8, ptr %390, i64 -8
  %tid.i404 = load i32, ptr %tidp.i403, align 4
  %393 = add i32 %tid.i404, -1
  %394 = icmp ult i32 %393, 63
  br i1 %394, label %lookup_desc.i406, label %skip_dtor.i405

lookup_desc.i406:                                 ; preds = %do_free.i402
  %idx.i407 = zext nneg i32 %tid.i404 to i64
  %slot.i408 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i407
  %desc.i409 = load ptr, ptr %slot.i408, align 8
  %395 = icmp eq ptr %desc.i409, null
  br i1 %395, label %skip_dtor.i405, label %read_dtor.i410

read_dtor.i410:                                   ; preds = %lookup_desc.i406
  %dtorp.i411 = getelementptr inbounds nuw i8, ptr %desc.i409, i64 16
  %dtor.i412 = load ptr, ptr %dtorp.i411, align 8
  %396 = icmp eq ptr %dtor.i412, null
  br i1 %396, label %skip_dtor.i405, label %call_dtor.i413

call_dtor.i413:                                   ; preds = %read_dtor.i410
  tail call void %dtor.i412(ptr nonnull %390)
  br label %skip_dtor.i405

skip_dtor.i405:                                   ; preds = %call_dtor.i413, %read_dtor.i410, %lookup_desc.i406, %do_free.i402
  tail call void @bucle_pool_free(ptr %hdr.i399)
  br label %bucle_arc_release.exit414

bucle_arc_release.exit414:                        ; preds = %write_cstr.exit396, %do_release.i398, %skip_dtor.i405
  %397 = load ptr, ptr @__bucle.src.1.t, align 8
  %398 = icmp eq ptr %397, null
  br i1 %398, label %bucle_arc_release.exit431, label %do_release.i415

do_release.i415:                                  ; preds = %bucle_arc_release.exit414
  %hdr.i416 = getelementptr i8, ptr %397, i64 -16
  %rc.i417 = load i64, ptr %hdr.i416, align 4
  %rc1.i418 = add i64 %rc.i417, -1
  store i64 %rc1.i418, ptr %hdr.i416, align 4
  %399 = icmp eq i64 %rc1.i418, 0
  br i1 %399, label %do_free.i419, label %bucle_arc_release.exit431

do_free.i419:                                     ; preds = %do_release.i415
  %tidp.i420 = getelementptr i8, ptr %397, i64 -8
  %tid.i421 = load i32, ptr %tidp.i420, align 4
  %400 = add i32 %tid.i421, -1
  %401 = icmp ult i32 %400, 63
  br i1 %401, label %lookup_desc.i423, label %skip_dtor.i422

lookup_desc.i423:                                 ; preds = %do_free.i419
  %idx.i424 = zext nneg i32 %tid.i421 to i64
  %slot.i425 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i424
  %desc.i426 = load ptr, ptr %slot.i425, align 8
  %402 = icmp eq ptr %desc.i426, null
  br i1 %402, label %skip_dtor.i422, label %read_dtor.i427

read_dtor.i427:                                   ; preds = %lookup_desc.i423
  %dtorp.i428 = getelementptr inbounds nuw i8, ptr %desc.i426, i64 16
  %dtor.i429 = load ptr, ptr %dtorp.i428, align 8
  %403 = icmp eq ptr %dtor.i429, null
  br i1 %403, label %skip_dtor.i422, label %call_dtor.i430

call_dtor.i430:                                   ; preds = %read_dtor.i427
  tail call void %dtor.i429(ptr nonnull %397)
  br label %skip_dtor.i422

skip_dtor.i422:                                   ; preds = %call_dtor.i430, %read_dtor.i427, %lookup_desc.i423, %do_free.i419
  tail call void @bucle_pool_free(ptr %hdr.i416)
  br label %bucle_arc_release.exit431

bucle_arc_release.exit431:                        ; preds = %bucle_arc_release.exit414, %do_release.i415, %skip_dtor.i422
  %404 = load ptr, ptr @__bucle.src.1.p, align 8
  %405 = icmp eq ptr %404, null
  br i1 %405, label %bucle_arc_release.exit448, label %do_release.i432

do_release.i432:                                  ; preds = %bucle_arc_release.exit431
  %hdr.i433 = getelementptr i8, ptr %404, i64 -16
  %rc.i434 = load i64, ptr %hdr.i433, align 4
  %rc1.i435 = add i64 %rc.i434, -1
  store i64 %rc1.i435, ptr %hdr.i433, align 4
  %406 = icmp eq i64 %rc1.i435, 0
  br i1 %406, label %do_free.i436, label %bucle_arc_release.exit448

do_free.i436:                                     ; preds = %do_release.i432
  %tidp.i437 = getelementptr i8, ptr %404, i64 -8
  %tid.i438 = load i32, ptr %tidp.i437, align 4
  %407 = add i32 %tid.i438, -1
  %408 = icmp ult i32 %407, 63
  br i1 %408, label %lookup_desc.i440, label %skip_dtor.i439

lookup_desc.i440:                                 ; preds = %do_free.i436
  %idx.i441 = zext nneg i32 %tid.i438 to i64
  %slot.i442 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i441
  %desc.i443 = load ptr, ptr %slot.i442, align 8
  %409 = icmp eq ptr %desc.i443, null
  br i1 %409, label %skip_dtor.i439, label %read_dtor.i444

read_dtor.i444:                                   ; preds = %lookup_desc.i440
  %dtorp.i445 = getelementptr inbounds nuw i8, ptr %desc.i443, i64 16
  %dtor.i446 = load ptr, ptr %dtorp.i445, align 8
  %410 = icmp eq ptr %dtor.i446, null
  br i1 %410, label %skip_dtor.i439, label %call_dtor.i447

call_dtor.i447:                                   ; preds = %read_dtor.i444
  tail call void %dtor.i446(ptr nonnull %404)
  br label %skip_dtor.i439

skip_dtor.i439:                                   ; preds = %call_dtor.i447, %read_dtor.i444, %lookup_desc.i440, %do_free.i436
  tail call void @bucle_pool_free(ptr %hdr.i433)
  br label %bucle_arc_release.exit448

bucle_arc_release.exit448:                        ; preds = %bucle_arc_release.exit431, %do_release.i432, %skip_dtor.i439
  %411 = load ptr, ptr @__bucle.src.1.q, align 8
  %412 = icmp eq ptr %411, null
  br i1 %412, label %bucle_arc_release.exit465, label %do_release.i449

do_release.i449:                                  ; preds = %bucle_arc_release.exit448
  %hdr.i450 = getelementptr i8, ptr %411, i64 -16
  %rc.i451 = load i64, ptr %hdr.i450, align 4
  %rc1.i452 = add i64 %rc.i451, -1
  store i64 %rc1.i452, ptr %hdr.i450, align 4
  %413 = icmp eq i64 %rc1.i452, 0
  br i1 %413, label %do_free.i453, label %bucle_arc_release.exit465

do_free.i453:                                     ; preds = %do_release.i449
  %tidp.i454 = getelementptr i8, ptr %411, i64 -8
  %tid.i455 = load i32, ptr %tidp.i454, align 4
  %414 = add i32 %tid.i455, -1
  %415 = icmp ult i32 %414, 63
  br i1 %415, label %lookup_desc.i457, label %skip_dtor.i456

lookup_desc.i457:                                 ; preds = %do_free.i453
  %idx.i458 = zext nneg i32 %tid.i455 to i64
  %slot.i459 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i458
  %desc.i460 = load ptr, ptr %slot.i459, align 8
  %416 = icmp eq ptr %desc.i460, null
  br i1 %416, label %skip_dtor.i456, label %read_dtor.i461

read_dtor.i461:                                   ; preds = %lookup_desc.i457
  %dtorp.i462 = getelementptr inbounds nuw i8, ptr %desc.i460, i64 16
  %dtor.i463 = load ptr, ptr %dtorp.i462, align 8
  %417 = icmp eq ptr %dtor.i463, null
  br i1 %417, label %skip_dtor.i456, label %call_dtor.i464

call_dtor.i464:                                   ; preds = %read_dtor.i461
  tail call void %dtor.i463(ptr nonnull %411)
  br label %skip_dtor.i456

skip_dtor.i456:                                   ; preds = %call_dtor.i464, %read_dtor.i461, %lookup_desc.i457, %do_free.i453
  tail call void @bucle_pool_free(ptr %hdr.i450)
  br label %bucle_arc_release.exit465

bucle_arc_release.exit465:                        ; preds = %bucle_arc_release.exit448, %do_release.i449, %skip_dtor.i456
  %418 = load ptr, ptr @__bucle.src.4.only, align 8
  %419 = icmp eq ptr %418, null
  br i1 %419, label %bucle_arc_release.exit482, label %do_release.i466

do_release.i466:                                  ; preds = %bucle_arc_release.exit465
  %hdr.i467 = getelementptr i8, ptr %418, i64 -16
  %rc.i468 = load i64, ptr %hdr.i467, align 4
  %rc1.i469 = add i64 %rc.i468, -1
  store i64 %rc1.i469, ptr %hdr.i467, align 4
  %420 = icmp eq i64 %rc1.i469, 0
  br i1 %420, label %do_free.i470, label %bucle_arc_release.exit482

do_free.i470:                                     ; preds = %do_release.i466
  %tidp.i471 = getelementptr i8, ptr %418, i64 -8
  %tid.i472 = load i32, ptr %tidp.i471, align 4
  %421 = add i32 %tid.i472, -1
  %422 = icmp ult i32 %421, 63
  br i1 %422, label %lookup_desc.i474, label %skip_dtor.i473

lookup_desc.i474:                                 ; preds = %do_free.i470
  %idx.i475 = zext nneg i32 %tid.i472 to i64
  %slot.i476 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i475
  %desc.i477 = load ptr, ptr %slot.i476, align 8
  %423 = icmp eq ptr %desc.i477, null
  br i1 %423, label %skip_dtor.i473, label %read_dtor.i478

read_dtor.i478:                                   ; preds = %lookup_desc.i474
  %dtorp.i479 = getelementptr inbounds nuw i8, ptr %desc.i477, i64 16
  %dtor.i480 = load ptr, ptr %dtorp.i479, align 8
  %424 = icmp eq ptr %dtor.i480, null
  br i1 %424, label %skip_dtor.i473, label %call_dtor.i481

call_dtor.i481:                                   ; preds = %read_dtor.i478
  tail call void %dtor.i480(ptr nonnull %418)
  br label %skip_dtor.i473

skip_dtor.i473:                                   ; preds = %call_dtor.i481, %read_dtor.i478, %lookup_desc.i474, %do_free.i470
  tail call void @bucle_pool_free(ptr %hdr.i467)
  br label %bucle_arc_release.exit482

bucle_arc_release.exit482:                        ; preds = %bucle_arc_release.exit465, %do_release.i466, %skip_dtor.i473
  %425 = load ptr, ptr @__bucle.src.1.a, align 8
  %426 = icmp eq ptr %425, null
  br i1 %426, label %bucle_arc_release.exit499, label %do_release.i483

do_release.i483:                                  ; preds = %bucle_arc_release.exit482
  %hdr.i484 = getelementptr i8, ptr %425, i64 -16
  %rc.i485 = load i64, ptr %hdr.i484, align 4
  %rc1.i486 = add i64 %rc.i485, -1
  store i64 %rc1.i486, ptr %hdr.i484, align 4
  %427 = icmp eq i64 %rc1.i486, 0
  br i1 %427, label %do_free.i487, label %bucle_arc_release.exit499

do_free.i487:                                     ; preds = %do_release.i483
  %tidp.i488 = getelementptr i8, ptr %425, i64 -8
  %tid.i489 = load i32, ptr %tidp.i488, align 4
  %428 = add i32 %tid.i489, -1
  %429 = icmp ult i32 %428, 63
  br i1 %429, label %lookup_desc.i491, label %skip_dtor.i490

lookup_desc.i491:                                 ; preds = %do_free.i487
  %idx.i492 = zext nneg i32 %tid.i489 to i64
  %slot.i493 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i492
  %desc.i494 = load ptr, ptr %slot.i493, align 8
  %430 = icmp eq ptr %desc.i494, null
  br i1 %430, label %skip_dtor.i490, label %read_dtor.i495

read_dtor.i495:                                   ; preds = %lookup_desc.i491
  %dtorp.i496 = getelementptr inbounds nuw i8, ptr %desc.i494, i64 16
  %dtor.i497 = load ptr, ptr %dtorp.i496, align 8
  %431 = icmp eq ptr %dtor.i497, null
  br i1 %431, label %skip_dtor.i490, label %call_dtor.i498

call_dtor.i498:                                   ; preds = %read_dtor.i495
  tail call void %dtor.i497(ptr nonnull %425)
  br label %skip_dtor.i490

skip_dtor.i490:                                   ; preds = %call_dtor.i498, %read_dtor.i495, %lookup_desc.i491, %do_free.i487
  tail call void @bucle_pool_free(ptr %hdr.i484)
  br label %bucle_arc_release.exit499

bucle_arc_release.exit499:                        ; preds = %bucle_arc_release.exit482, %do_release.i483, %skip_dtor.i490
  %432 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.a, i64 8), align 8
  %433 = icmp eq ptr %432, null
  br i1 %433, label %bucle_arc_release.exit516, label %do_release.i500

do_release.i500:                                  ; preds = %bucle_arc_release.exit499
  %hdr.i501 = getelementptr i8, ptr %432, i64 -16
  %rc.i502 = load i64, ptr %hdr.i501, align 4
  %rc1.i503 = add i64 %rc.i502, -1
  store i64 %rc1.i503, ptr %hdr.i501, align 4
  %434 = icmp eq i64 %rc1.i503, 0
  br i1 %434, label %do_free.i504, label %bucle_arc_release.exit516

do_free.i504:                                     ; preds = %do_release.i500
  %tidp.i505 = getelementptr i8, ptr %432, i64 -8
  %tid.i506 = load i32, ptr %tidp.i505, align 4
  %435 = add i32 %tid.i506, -1
  %436 = icmp ult i32 %435, 63
  br i1 %436, label %lookup_desc.i508, label %skip_dtor.i507

lookup_desc.i508:                                 ; preds = %do_free.i504
  %idx.i509 = zext nneg i32 %tid.i506 to i64
  %slot.i510 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i509
  %desc.i511 = load ptr, ptr %slot.i510, align 8
  %437 = icmp eq ptr %desc.i511, null
  br i1 %437, label %skip_dtor.i507, label %read_dtor.i512

read_dtor.i512:                                   ; preds = %lookup_desc.i508
  %dtorp.i513 = getelementptr inbounds nuw i8, ptr %desc.i511, i64 16
  %dtor.i514 = load ptr, ptr %dtorp.i513, align 8
  %438 = icmp eq ptr %dtor.i514, null
  br i1 %438, label %skip_dtor.i507, label %call_dtor.i515

call_dtor.i515:                                   ; preds = %read_dtor.i512
  tail call void %dtor.i514(ptr nonnull %432)
  br label %skip_dtor.i507

skip_dtor.i507:                                   ; preds = %call_dtor.i515, %read_dtor.i512, %lookup_desc.i508, %do_free.i504
  tail call void @bucle_pool_free(ptr %hdr.i501)
  br label %bucle_arc_release.exit516

bucle_arc_release.exit516:                        ; preds = %bucle_arc_release.exit499, %do_release.i500, %skip_dtor.i507
  ret i32 0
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
declare i64 @llvm.umax.i64(i64, i64) #12

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #13

; Function Attrs: mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @realloc(ptr allocptr noundef captures(none), i64 noundef) local_unnamed_addr #14

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smax.i64(i64, i64) #12

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smin.i64(i64, i64) #12

; Function Attrs: nounwind uwtable
define dso_local void @pascal_string_insert(ptr noundef readonly captures(address_is_null) %0, ptr noundef captures(address) %1, i64 noundef %2) local_unnamed_addr #11 {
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
declare void @llvm.memmove.p0.p0.i64(ptr writeonly captures(none), ptr readonly captures(none), i64, i1 immarg) #8

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @pascal_string_delete(ptr noundef captures(address_is_null) %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #15 {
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
  %8 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.33, ptr noundef %7) #30
  ret void
}

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #16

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
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #20 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.33, ptr noundef nonnull @.str.18) #30
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.33, ptr noundef %0) #30
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #33
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #20 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.33, ptr noundef nonnull @.str.2.31) #30
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.33, ptr noundef %0) #30
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.33, ptr noundef nonnull @.str.3.21) #30
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.24, i64 noundef %1) #30
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.42)
  tail call void @exit(i32 noundef 1) #33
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
  %52 = tail call dereferenceable_or_null(65536) ptr @malloc(i64 noundef 65536) #31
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
  %91 = tail call ptr @malloc(i64 noundef range(i64 273, 0) %90) #31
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
  tail call fastcc void @pool_foreign_block(ptr noundef nonnull @.str.29) #34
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
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.33, ptr noundef nonnull @.str.2.31) #30
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.33, ptr noundef %0) #30
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.43)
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
  tail call fastcc void @pool_foreign_block(ptr noundef nonnull @.str.1.30) #34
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
  %22 = tail call ptr @realloc(ptr noundef nonnull %12, i64 noundef range(i64 17, 0) %21) #32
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

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umin.i64(i64, i64) #29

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
attributes #15 = { mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #16 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #17 = { nofree noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #18 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #19 = { nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #20 = { cold nofree noreturn nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #21 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(readwrite, target_mem0: none, target_mem1: none) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #22 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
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
