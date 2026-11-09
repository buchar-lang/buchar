; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@__bucle.src.4.head = local_unnamed_addr global ptr null
@__bucle.src.1.m = local_unnamed_addr global ptr null
@__bucle.src.1.t = local_unnamed_addr global ptr null
@__bucle.src.1.a = local_unnamed_addr global [2 x ptr] zeroinitializer
@__bucle.src.1.r = local_unnamed_addr global { ptr } zeroinitializer
@__bucle.src.2.q1 = local_unnamed_addr global ptr null
@__bucle.src.2.q2 = local_unnamed_addr global ptr null
@__bucle.src.2.q3 = local_unnamed_addr global ptr null
@__bucle.src.2.pp = local_unnamed_addr global ptr null
@.str.lit.47 = private unnamed_addr constant [7 x i8] c"middle\00", align 1
@.str.lit.75 = private unnamed_addr constant [5 x i8] c"tail\00", align 1
@.str.lit.232 = private unnamed_addr constant [2 x i8] c" \00", align 1
@.str.lit.258 = private unnamed_addr constant [4 x i8] c"new\00", align 1
@kPascalStringTypeId = internal unnamed_addr global i32 0, align 4
@kPascalStringDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str, i64 24, ptr @pascal_string_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str = private unnamed_addr constant [7 x i8] c"string\00", align 1
@kPascalEmptyStringData = internal global [1 x i8] zeroinitializer, align 1
@.str.7 = private unnamed_addr constant [34 x i8] c"runtime error: out of memory in '\00", align 1
@.str.3 = private unnamed_addr constant [15 x i8] c"' cannot hold \00", align 1
@.fmt.i64 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@.str.true = private unnamed_addr constant [5 x i8] c"true\00", align 1
@.str.false = private unnamed_addr constant [6 x i8] c"false\00", align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat
@.bucle_arc_site = private unnamed_addr constant [18 x i8] c"ARC type registry\00", align 1
@pool_current_page = internal unnamed_addr global [17 x ptr] zeroinitializer, align 16
@.str.14 = private unnamed_addr constant [5 x i8] c"free\00", align 1
@pool_empty_count = internal unnamed_addr global i32 0, align 4
@pool_empty_pages = internal unnamed_addr global ptr null, align 8
@.str.1.15 = private unnamed_addr constant [8 x i8] c"realloc\00", align 1
@pool_partial_pages = internal unnamed_addr global [17 x ptr] zeroinitializer, align 16
@.str.2.16 = private unnamed_addr constant [17 x i8] c"runtime error: '\00", align 1
@.str.4.18 = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@str = private unnamed_addr constant [2 x i8] c"'\00", align 1
@str.27 = private unnamed_addr constant [10 x i8] c" elements\00", align 1
@str.28 = private unnamed_addr constant [52 x i8] c"' of a block the program allocator did not allocate\00", align 1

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
  %6 = tail call dereferenceable_or_null(24) ptr @bucle_pool_malloc(i64 24)
  %7 = icmp eq ptr %6, null
  br i1 %7, label %oom.err0, label %oom.ok1

oom.err0:                                         ; preds = %pascal_strings_init.exit
  tail call void @bucle_rt_out_of_memory(ptr nonnull @.str.lit.258)
  unreachable

oom.ok1:                                          ; preds = %pascal_strings_init.exit
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(24) %6, i8 0, i64 24, i1 false)
  store ptr %6, ptr @__bucle.src.4.head, align 8
  %8 = tail call dereferenceable_or_null(24) ptr @bucle_pool_malloc(i64 24)
  %9 = icmp eq ptr %8, null
  br i1 %9, label %oom.err2, label %oom.ok3

oom.err2:                                         ; preds = %oom.ok1
  tail call void @bucle_rt_out_of_memory(ptr nonnull @.str.lit.258)
  unreachable

oom.ok3:                                          ; preds = %oom.ok1
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(24) %8, i8 0, i64 24, i1 false)
  store ptr %8, ptr @__bucle.src.1.m, align 8
  %10 = tail call dereferenceable_or_null(24) ptr @bucle_pool_malloc(i64 24)
  %11 = icmp eq ptr %10, null
  br i1 %11, label %oom.err4, label %oom.ok5

oom.err4:                                         ; preds = %oom.ok3
  tail call void @bucle_rt_out_of_memory(ptr nonnull @.str.lit.258)
  unreachable

oom.ok5:                                          ; preds = %oom.ok3
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(24) %10, i8 0, i64 24, i1 false)
  store ptr %10, ptr @__bucle.src.1.t, align 8
  %12 = load ptr, ptr @__bucle.src.4.head, align 8
  store i64 1, ptr %12, align 4
  %13 = load ptr, ptr @__bucle.src.1.m, align 8
  %14 = load ptr, ptr @__bucle.src.4.head, align 8
  %15 = getelementptr inbounds nuw i8, ptr %14, i64 16
  store ptr %13, ptr %15, align 8
  store i64 2, ptr %13, align 4
  %16 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.47, i64 6)
  %17 = load ptr, ptr @__bucle.src.4.head, align 8
  %18 = getelementptr inbounds nuw i8, ptr %17, i64 16
  %19 = load ptr, ptr %18, align 8
  %20 = getelementptr inbounds nuw i8, ptr %19, i64 8
  %hdr.i = getelementptr i8, ptr %16, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 4
  %21 = add i64 %rc.i, 1
  store i64 %21, ptr %hdr.i, align 4
  %22 = load ptr, ptr %20, align 8
  %23 = icmp eq ptr %22, null
  br i1 %23, label %bucle_arc_release.exit, label %do_release.i

do_release.i:                                     ; preds = %oom.ok5
  %hdr.i10 = getelementptr i8, ptr %22, i64 -16
  %rc.i11 = load i64, ptr %hdr.i10, align 4
  %rc1.i = add i64 %rc.i11, -1
  store i64 %rc1.i, ptr %hdr.i10, align 4
  %24 = icmp eq i64 %rc1.i, 0
  br i1 %24, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %do_release.i
  %tidp.i = getelementptr i8, ptr %22, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %25 = add i32 %tid.i, -1
  %26 = icmp ult i32 %25, 63
  br i1 %26, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %27 = icmp eq ptr %desc.i, null
  br i1 %27, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %28 = icmp eq ptr %dtor.i, null
  br i1 %28, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %22)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @bucle_pool_free(ptr %hdr.i10)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %oom.ok5, %do_release.i, %skip_dtor.i
  store ptr %16, ptr %20, align 8
  %rc.i14 = load i64, ptr %hdr.i, align 4
  %rc1.i15 = add i64 %rc.i14, -1
  store i64 %rc1.i15, ptr %hdr.i, align 4
  %29 = icmp eq i64 %rc1.i15, 0
  br i1 %29, label %do_free.i16, label %bucle_arc_release.exit28

do_free.i16:                                      ; preds = %bucle_arc_release.exit
  %tidp.i17 = getelementptr i8, ptr %16, i64 -8
  %tid.i18 = load i32, ptr %tidp.i17, align 4
  %30 = add i32 %tid.i18, -1
  %31 = icmp ult i32 %30, 63
  br i1 %31, label %lookup_desc.i20, label %skip_dtor.i19

lookup_desc.i20:                                  ; preds = %do_free.i16
  %idx.i21 = zext nneg i32 %tid.i18 to i64
  %slot.i22 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i21
  %desc.i23 = load ptr, ptr %slot.i22, align 8
  %32 = icmp eq ptr %desc.i23, null
  br i1 %32, label %skip_dtor.i19, label %read_dtor.i24

read_dtor.i24:                                    ; preds = %lookup_desc.i20
  %dtorp.i25 = getelementptr inbounds nuw i8, ptr %desc.i23, i64 16
  %dtor.i26 = load ptr, ptr %dtorp.i25, align 8
  %33 = icmp eq ptr %dtor.i26, null
  br i1 %33, label %skip_dtor.i19, label %call_dtor.i27

call_dtor.i27:                                    ; preds = %read_dtor.i24
  tail call void %dtor.i26(ptr nonnull %16)
  br label %skip_dtor.i19

skip_dtor.i19:                                    ; preds = %call_dtor.i27, %read_dtor.i24, %lookup_desc.i20, %do_free.i16
  tail call void @bucle_pool_free(ptr %hdr.i)
  br label %bucle_arc_release.exit28

bucle_arc_release.exit28:                         ; preds = %bucle_arc_release.exit, %skip_dtor.i19
  %34 = load ptr, ptr @__bucle.src.1.t, align 8
  %35 = load ptr, ptr @__bucle.src.4.head, align 8
  %36 = getelementptr inbounds nuw i8, ptr %35, i64 16
  %37 = load ptr, ptr %36, align 8
  %38 = getelementptr inbounds nuw i8, ptr %37, i64 16
  store ptr %34, ptr %38, align 8
  %39 = load ptr, ptr %36, align 8
  %40 = getelementptr inbounds nuw i8, ptr %39, i64 16
  %41 = load ptr, ptr %40, align 8
  store i64 3, ptr %41, align 4
  %42 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.75, i64 4)
  %43 = load ptr, ptr @__bucle.src.4.head, align 8
  %44 = getelementptr inbounds nuw i8, ptr %43, i64 16
  %45 = load ptr, ptr %44, align 8
  %46 = getelementptr inbounds nuw i8, ptr %45, i64 16
  %47 = load ptr, ptr %46, align 8
  %48 = getelementptr inbounds nuw i8, ptr %47, i64 8
  %hdr.i29 = getelementptr i8, ptr %42, i64 -16
  %rc.i30 = load i64, ptr %hdr.i29, align 4
  %49 = add i64 %rc.i30, 1
  store i64 %49, ptr %hdr.i29, align 4
  %50 = load ptr, ptr %48, align 8
  %51 = icmp eq ptr %50, null
  br i1 %51, label %bucle_arc_release.exit47, label %do_release.i31

do_release.i31:                                   ; preds = %bucle_arc_release.exit28
  %hdr.i32 = getelementptr i8, ptr %50, i64 -16
  %rc.i33 = load i64, ptr %hdr.i32, align 4
  %rc1.i34 = add i64 %rc.i33, -1
  store i64 %rc1.i34, ptr %hdr.i32, align 4
  %52 = icmp eq i64 %rc1.i34, 0
  br i1 %52, label %do_free.i35, label %bucle_arc_release.exit47

do_free.i35:                                      ; preds = %do_release.i31
  %tidp.i36 = getelementptr i8, ptr %50, i64 -8
  %tid.i37 = load i32, ptr %tidp.i36, align 4
  %53 = add i32 %tid.i37, -1
  %54 = icmp ult i32 %53, 63
  br i1 %54, label %lookup_desc.i39, label %skip_dtor.i38

lookup_desc.i39:                                  ; preds = %do_free.i35
  %idx.i40 = zext nneg i32 %tid.i37 to i64
  %slot.i41 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i40
  %desc.i42 = load ptr, ptr %slot.i41, align 8
  %55 = icmp eq ptr %desc.i42, null
  br i1 %55, label %skip_dtor.i38, label %read_dtor.i43

read_dtor.i43:                                    ; preds = %lookup_desc.i39
  %dtorp.i44 = getelementptr inbounds nuw i8, ptr %desc.i42, i64 16
  %dtor.i45 = load ptr, ptr %dtorp.i44, align 8
  %56 = icmp eq ptr %dtor.i45, null
  br i1 %56, label %skip_dtor.i38, label %call_dtor.i46

call_dtor.i46:                                    ; preds = %read_dtor.i43
  tail call void %dtor.i45(ptr nonnull %50)
  br label %skip_dtor.i38

skip_dtor.i38:                                    ; preds = %call_dtor.i46, %read_dtor.i43, %lookup_desc.i39, %do_free.i35
  tail call void @bucle_pool_free(ptr %hdr.i32)
  br label %bucle_arc_release.exit47

bucle_arc_release.exit47:                         ; preds = %bucle_arc_release.exit28, %do_release.i31, %skip_dtor.i38
  store ptr %42, ptr %48, align 8
  %rc.i50 = load i64, ptr %hdr.i29, align 4
  %rc1.i51 = add i64 %rc.i50, -1
  store i64 %rc1.i51, ptr %hdr.i29, align 4
  %57 = icmp eq i64 %rc1.i51, 0
  br i1 %57, label %do_free.i52, label %bucle_arc_release.exit64

do_free.i52:                                      ; preds = %bucle_arc_release.exit47
  %tidp.i53 = getelementptr i8, ptr %42, i64 -8
  %tid.i54 = load i32, ptr %tidp.i53, align 4
  %58 = add i32 %tid.i54, -1
  %59 = icmp ult i32 %58, 63
  br i1 %59, label %lookup_desc.i56, label %skip_dtor.i55

lookup_desc.i56:                                  ; preds = %do_free.i52
  %idx.i57 = zext nneg i32 %tid.i54 to i64
  %slot.i58 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i57
  %desc.i59 = load ptr, ptr %slot.i58, align 8
  %60 = icmp eq ptr %desc.i59, null
  br i1 %60, label %skip_dtor.i55, label %read_dtor.i60

read_dtor.i60:                                    ; preds = %lookup_desc.i56
  %dtorp.i61 = getelementptr inbounds nuw i8, ptr %desc.i59, i64 16
  %dtor.i62 = load ptr, ptr %dtorp.i61, align 8
  %61 = icmp eq ptr %dtor.i62, null
  br i1 %61, label %skip_dtor.i55, label %call_dtor.i63

call_dtor.i63:                                    ; preds = %read_dtor.i60
  tail call void %dtor.i62(ptr nonnull %42)
  br label %skip_dtor.i55

skip_dtor.i55:                                    ; preds = %call_dtor.i63, %read_dtor.i60, %lookup_desc.i56, %do_free.i52
  tail call void @bucle_pool_free(ptr %hdr.i29)
  br label %bucle_arc_release.exit64

bucle_arc_release.exit64:                         ; preds = %bucle_arc_release.exit47, %skip_dtor.i55
  %62 = load ptr, ptr @__bucle.src.4.head, align 8
  %63 = getelementptr inbounds nuw i8, ptr %62, i64 16
  %64 = load ptr, ptr %63, align 8
  %65 = getelementptr inbounds nuw i8, ptr %64, i64 16
  %66 = load ptr, ptr %65, align 8
  %67 = getelementptr inbounds nuw i8, ptr %66, i64 16
  store ptr null, ptr %67, align 8
  %68 = load i64, ptr %62, align 8
  %69 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %68)
  %70 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.232, i64 1)
  %71 = getelementptr inbounds nuw i8, ptr %70, i64 16
  %72 = load ptr, ptr %71, align 8, !tbaa !16
  %73 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.18, ptr noundef %72) #23
  %74 = load ptr, ptr @__bucle.src.4.head, align 8
  %75 = getelementptr inbounds nuw i8, ptr %74, i64 16
  %76 = load ptr, ptr %75, align 8
  %77 = load i64, ptr %76, align 4
  %78 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %77)
  %79 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.232, i64 1)
  %80 = getelementptr inbounds nuw i8, ptr %79, i64 16
  %81 = load ptr, ptr %80, align 8, !tbaa !16
  %82 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.18, ptr noundef %81) #23
  %83 = load ptr, ptr @__bucle.src.4.head, align 8
  %84 = getelementptr inbounds nuw i8, ptr %83, i64 16
  %85 = load ptr, ptr %84, align 8
  %86 = getelementptr inbounds nuw i8, ptr %85, i64 16
  %87 = load ptr, ptr %86, align 8
  %88 = load i64, ptr %87, align 4
  %89 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %88)
  %putchar.i = tail call i32 @putchar(i32 10)
  %hdr.i66 = getelementptr i8, ptr %79, i64 -16
  %rc.i67 = load i64, ptr %hdr.i66, align 8
  %rc1.i68 = add i64 %rc.i67, -1
  store i64 %rc1.i68, ptr %hdr.i66, align 8
  %90 = icmp eq i64 %rc1.i68, 0
  br i1 %90, label %do_free.i69, label %bucle_arc_release.exit81

do_free.i69:                                      ; preds = %bucle_arc_release.exit64
  %tidp.i70 = getelementptr i8, ptr %79, i64 -8
  %tid.i71 = load i32, ptr %tidp.i70, align 4
  %91 = add i32 %tid.i71, -1
  %92 = icmp ult i32 %91, 63
  br i1 %92, label %lookup_desc.i73, label %skip_dtor.i72

lookup_desc.i73:                                  ; preds = %do_free.i69
  %idx.i74 = zext nneg i32 %tid.i71 to i64
  %slot.i75 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i74
  %desc.i76 = load ptr, ptr %slot.i75, align 8
  %93 = icmp eq ptr %desc.i76, null
  br i1 %93, label %skip_dtor.i72, label %read_dtor.i77

read_dtor.i77:                                    ; preds = %lookup_desc.i73
  %dtorp.i78 = getelementptr inbounds nuw i8, ptr %desc.i76, i64 16
  %dtor.i79 = load ptr, ptr %dtorp.i78, align 8
  %94 = icmp eq ptr %dtor.i79, null
  br i1 %94, label %skip_dtor.i72, label %call_dtor.i80

call_dtor.i80:                                    ; preds = %read_dtor.i77
  tail call void %dtor.i79(ptr nonnull %79)
  br label %skip_dtor.i72

skip_dtor.i72:                                    ; preds = %call_dtor.i80, %read_dtor.i77, %lookup_desc.i73, %do_free.i69
  tail call void @bucle_pool_free(ptr %hdr.i66)
  br label %bucle_arc_release.exit81

bucle_arc_release.exit81:                         ; preds = %bucle_arc_release.exit64, %skip_dtor.i72
  %hdr.i83 = getelementptr i8, ptr %70, i64 -16
  %rc.i84 = load i64, ptr %hdr.i83, align 4
  %rc1.i85 = add i64 %rc.i84, -1
  store i64 %rc1.i85, ptr %hdr.i83, align 4
  %95 = icmp eq i64 %rc1.i85, 0
  br i1 %95, label %do_free.i86, label %bucle_arc_release.exit98

do_free.i86:                                      ; preds = %bucle_arc_release.exit81
  %tidp.i87 = getelementptr i8, ptr %70, i64 -8
  %tid.i88 = load i32, ptr %tidp.i87, align 4
  %96 = add i32 %tid.i88, -1
  %97 = icmp ult i32 %96, 63
  br i1 %97, label %lookup_desc.i90, label %skip_dtor.i89

lookup_desc.i90:                                  ; preds = %do_free.i86
  %idx.i91 = zext nneg i32 %tid.i88 to i64
  %slot.i92 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i91
  %desc.i93 = load ptr, ptr %slot.i92, align 8
  %98 = icmp eq ptr %desc.i93, null
  br i1 %98, label %skip_dtor.i89, label %read_dtor.i94

read_dtor.i94:                                    ; preds = %lookup_desc.i90
  %dtorp.i95 = getelementptr inbounds nuw i8, ptr %desc.i93, i64 16
  %dtor.i96 = load ptr, ptr %dtorp.i95, align 8
  %99 = icmp eq ptr %dtor.i96, null
  br i1 %99, label %skip_dtor.i89, label %call_dtor.i97

call_dtor.i97:                                    ; preds = %read_dtor.i94
  tail call void %dtor.i96(ptr nonnull %70)
  br label %skip_dtor.i89

skip_dtor.i89:                                    ; preds = %call_dtor.i97, %read_dtor.i94, %lookup_desc.i90, %do_free.i86
  tail call void @bucle_pool_free(ptr %hdr.i83)
  br label %bucle_arc_release.exit98

bucle_arc_release.exit98:                         ; preds = %bucle_arc_release.exit81, %skip_dtor.i89
  %100 = load ptr, ptr @__bucle.src.4.head, align 8
  %101 = getelementptr inbounds nuw i8, ptr %100, i64 16
  %102 = load ptr, ptr %101, align 8
  %103 = getelementptr inbounds nuw i8, ptr %102, i64 8
  %104 = load ptr, ptr %103, align 8
  %105 = icmp eq ptr %104, null
  br i1 %105, label %write_cstr.exit, label %106

106:                                              ; preds = %bucle_arc_release.exit98
  %107 = getelementptr inbounds nuw i8, ptr %104, i64 16
  %108 = load ptr, ptr %107, align 8, !tbaa !16
  br label %write_cstr.exit

write_cstr.exit:                                  ; preds = %bucle_arc_release.exit98, %106
  %109 = phi ptr [ %108, %106 ], [ @kPascalEmptyStringData, %bucle_arc_release.exit98 ]
  %110 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.18, ptr noundef %109) #23
  %111 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.232, i64 1)
  %112 = getelementptr inbounds nuw i8, ptr %111, i64 16
  %113 = load ptr, ptr %112, align 8, !tbaa !16
  %114 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.18, ptr noundef %113) #23
  %115 = load ptr, ptr @__bucle.src.4.head, align 8
  %116 = getelementptr inbounds nuw i8, ptr %115, i64 16
  %117 = load ptr, ptr %116, align 8
  %118 = getelementptr inbounds nuw i8, ptr %117, i64 16
  %119 = load ptr, ptr %118, align 8
  %120 = getelementptr inbounds nuw i8, ptr %119, i64 8
  %121 = load ptr, ptr %120, align 8
  %122 = icmp eq ptr %121, null
  br i1 %122, label %write_cstr.exit99, label %123

123:                                              ; preds = %write_cstr.exit
  %124 = getelementptr inbounds nuw i8, ptr %121, i64 16
  %125 = load ptr, ptr %124, align 8, !tbaa !16
  br label %write_cstr.exit99

write_cstr.exit99:                                ; preds = %write_cstr.exit, %123
  %126 = phi ptr [ %125, %123 ], [ @kPascalEmptyStringData, %write_cstr.exit ]
  %127 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.18, ptr noundef %126) #23
  %putchar.i100 = tail call i32 @putchar(i32 10)
  %hdr.i102 = getelementptr i8, ptr %111, i64 -16
  %rc.i103 = load i64, ptr %hdr.i102, align 4
  %rc1.i104 = add i64 %rc.i103, -1
  store i64 %rc1.i104, ptr %hdr.i102, align 4
  %128 = icmp eq i64 %rc1.i104, 0
  br i1 %128, label %do_free.i105, label %bucle_arc_release.exit117

do_free.i105:                                     ; preds = %write_cstr.exit99
  %tidp.i106 = getelementptr i8, ptr %111, i64 -8
  %tid.i107 = load i32, ptr %tidp.i106, align 4
  %129 = add i32 %tid.i107, -1
  %130 = icmp ult i32 %129, 63
  br i1 %130, label %lookup_desc.i109, label %skip_dtor.i108

lookup_desc.i109:                                 ; preds = %do_free.i105
  %idx.i110 = zext nneg i32 %tid.i107 to i64
  %slot.i111 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i110
  %desc.i112 = load ptr, ptr %slot.i111, align 8
  %131 = icmp eq ptr %desc.i112, null
  br i1 %131, label %skip_dtor.i108, label %read_dtor.i113

read_dtor.i113:                                   ; preds = %lookup_desc.i109
  %dtorp.i114 = getelementptr inbounds nuw i8, ptr %desc.i112, i64 16
  %dtor.i115 = load ptr, ptr %dtorp.i114, align 8
  %132 = icmp eq ptr %dtor.i115, null
  br i1 %132, label %skip_dtor.i108, label %call_dtor.i116

call_dtor.i116:                                   ; preds = %read_dtor.i113
  tail call void %dtor.i115(ptr nonnull %111)
  br label %skip_dtor.i108

skip_dtor.i108:                                   ; preds = %call_dtor.i116, %read_dtor.i113, %lookup_desc.i109, %do_free.i105
  tail call void @bucle_pool_free(ptr %hdr.i102)
  br label %bucle_arc_release.exit117

bucle_arc_release.exit117:                        ; preds = %write_cstr.exit99, %skip_dtor.i108
  %133 = load ptr, ptr @__bucle.src.4.head, align 8
  %134 = getelementptr inbounds nuw i8, ptr %133, i64 16
  %135 = load ptr, ptr %134, align 8
  %136 = load i64, ptr %135, align 4
  %137 = add i64 %136, 10
  store i64 %137, ptr %135, align 4
  %138 = load ptr, ptr @__bucle.src.1.m, align 8
  %139 = load i64, ptr %138, align 4
  %140 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %139)
  %putchar.i118 = tail call i32 @putchar(i32 10)
  %141 = load ptr, ptr @__bucle.src.1.t, align 8
  %142 = load ptr, ptr @__bucle.src.4.head, align 8
  %143 = getelementptr inbounds nuw i8, ptr %142, i64 16
  %144 = load ptr, ptr %143, align 8
  %145 = getelementptr inbounds nuw i8, ptr %144, i64 8
  %146 = load ptr, ptr %145, align 8
  %147 = icmp eq ptr %146, null
  br i1 %147, label %bucle_arc_release.exit135, label %do_release.i119

do_release.i119:                                  ; preds = %bucle_arc_release.exit117
  %hdr.i120 = getelementptr i8, ptr %146, i64 -16
  %rc.i121 = load i64, ptr %hdr.i120, align 4
  %rc1.i122 = add i64 %rc.i121, -1
  store i64 %rc1.i122, ptr %hdr.i120, align 4
  %148 = icmp eq i64 %rc1.i122, 0
  br i1 %148, label %do_free.i123, label %bucle_arc_release.exit135

do_free.i123:                                     ; preds = %do_release.i119
  %tidp.i124 = getelementptr i8, ptr %146, i64 -8
  %tid.i125 = load i32, ptr %tidp.i124, align 4
  %149 = add i32 %tid.i125, -1
  %150 = icmp ult i32 %149, 63
  br i1 %150, label %lookup_desc.i127, label %skip_dtor.i126

lookup_desc.i127:                                 ; preds = %do_free.i123
  %idx.i128 = zext nneg i32 %tid.i125 to i64
  %slot.i129 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i128
  %desc.i130 = load ptr, ptr %slot.i129, align 8
  %151 = icmp eq ptr %desc.i130, null
  br i1 %151, label %skip_dtor.i126, label %read_dtor.i131

read_dtor.i131:                                   ; preds = %lookup_desc.i127
  %dtorp.i132 = getelementptr inbounds nuw i8, ptr %desc.i130, i64 16
  %dtor.i133 = load ptr, ptr %dtorp.i132, align 8
  %152 = icmp eq ptr %dtor.i133, null
  br i1 %152, label %skip_dtor.i126, label %call_dtor.i134

call_dtor.i134:                                   ; preds = %read_dtor.i131
  tail call void %dtor.i133(ptr nonnull %146)
  br label %skip_dtor.i126

skip_dtor.i126:                                   ; preds = %call_dtor.i134, %read_dtor.i131, %lookup_desc.i127, %do_free.i123
  tail call void @bucle_pool_free(ptr %hdr.i120)
  br label %bucle_arc_release.exit135

bucle_arc_release.exit135:                        ; preds = %bucle_arc_release.exit117, %do_release.i119, %skip_dtor.i126
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(24) %144, ptr noundef nonnull align 1 dereferenceable(24) %141, i64 24, i1 false)
  %153 = load ptr, ptr %145, align 8
  %154 = icmp eq ptr %153, null
  br i1 %154, label %bucle_arc_retain.exit, label %do_retain.i

do_retain.i:                                      ; preds = %bucle_arc_release.exit135
  %hdr.i136 = getelementptr i8, ptr %153, i64 -16
  %rc.i137 = load i64, ptr %hdr.i136, align 4
  %155 = add i64 %rc.i137, 1
  store i64 %155, ptr %hdr.i136, align 4
  br label %bucle_arc_retain.exit

bucle_arc_retain.exit:                            ; preds = %bucle_arc_release.exit135, %do_retain.i
  %156 = load ptr, ptr @__bucle.src.1.m, align 8
  %157 = load i64, ptr %156, align 4
  %158 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %157)
  %159 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.232, i64 1)
  %160 = getelementptr inbounds nuw i8, ptr %159, i64 16
  %161 = load ptr, ptr %160, align 8, !tbaa !16
  %162 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.18, ptr noundef %161) #23
  %163 = load ptr, ptr @__bucle.src.1.m, align 8
  %164 = getelementptr inbounds nuw i8, ptr %163, i64 8
  %165 = load ptr, ptr %164, align 8
  %166 = icmp eq ptr %165, null
  br i1 %166, label %write_cstr.exit138, label %167

167:                                              ; preds = %bucle_arc_retain.exit
  %168 = getelementptr inbounds nuw i8, ptr %165, i64 16
  %169 = load ptr, ptr %168, align 8, !tbaa !16
  br label %write_cstr.exit138

write_cstr.exit138:                               ; preds = %bucle_arc_retain.exit, %167
  %170 = phi ptr [ %169, %167 ], [ @kPascalEmptyStringData, %bucle_arc_retain.exit ]
  %171 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.18, ptr noundef %170) #23
  %172 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.232, i64 1)
  %173 = getelementptr inbounds nuw i8, ptr %172, i64 16
  %174 = load ptr, ptr %173, align 8, !tbaa !16
  %175 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.18, ptr noundef %174) #23
  %176 = load ptr, ptr @__bucle.src.1.m, align 8
  %177 = getelementptr inbounds nuw i8, ptr %176, i64 16
  %178 = load ptr, ptr %177, align 8
  %179 = icmp eq ptr %178, null
  %180 = select i1 %179, ptr @.str.true, ptr @.str.false
  %181 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.str.4.18, ptr nonnull %180)
  %putchar.i139 = tail call i32 @putchar(i32 10)
  %hdr.i141 = getelementptr i8, ptr %172, i64 -16
  %rc.i142 = load i64, ptr %hdr.i141, align 8
  %rc1.i143 = add i64 %rc.i142, -1
  store i64 %rc1.i143, ptr %hdr.i141, align 8
  %182 = icmp eq i64 %rc1.i143, 0
  br i1 %182, label %do_free.i144, label %bucle_arc_release.exit156

do_free.i144:                                     ; preds = %write_cstr.exit138
  %tidp.i145 = getelementptr i8, ptr %172, i64 -8
  %tid.i146 = load i32, ptr %tidp.i145, align 4
  %183 = add i32 %tid.i146, -1
  %184 = icmp ult i32 %183, 63
  br i1 %184, label %lookup_desc.i148, label %skip_dtor.i147

lookup_desc.i148:                                 ; preds = %do_free.i144
  %idx.i149 = zext nneg i32 %tid.i146 to i64
  %slot.i150 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i149
  %desc.i151 = load ptr, ptr %slot.i150, align 8
  %185 = icmp eq ptr %desc.i151, null
  br i1 %185, label %skip_dtor.i147, label %read_dtor.i152

read_dtor.i152:                                   ; preds = %lookup_desc.i148
  %dtorp.i153 = getelementptr inbounds nuw i8, ptr %desc.i151, i64 16
  %dtor.i154 = load ptr, ptr %dtorp.i153, align 8
  %186 = icmp eq ptr %dtor.i154, null
  br i1 %186, label %skip_dtor.i147, label %call_dtor.i155

call_dtor.i155:                                   ; preds = %read_dtor.i152
  tail call void %dtor.i154(ptr nonnull %172)
  br label %skip_dtor.i147

skip_dtor.i147:                                   ; preds = %call_dtor.i155, %read_dtor.i152, %lookup_desc.i148, %do_free.i144
  tail call void @bucle_pool_free(ptr %hdr.i141)
  br label %bucle_arc_release.exit156

bucle_arc_release.exit156:                        ; preds = %write_cstr.exit138, %skip_dtor.i147
  %hdr.i158 = getelementptr i8, ptr %159, i64 -16
  %rc.i159 = load i64, ptr %hdr.i158, align 4
  %rc1.i160 = add i64 %rc.i159, -1
  store i64 %rc1.i160, ptr %hdr.i158, align 4
  %187 = icmp eq i64 %rc1.i160, 0
  br i1 %187, label %do_free.i161, label %bucle_arc_release.exit173

do_free.i161:                                     ; preds = %bucle_arc_release.exit156
  %tidp.i162 = getelementptr i8, ptr %159, i64 -8
  %tid.i163 = load i32, ptr %tidp.i162, align 4
  %188 = add i32 %tid.i163, -1
  %189 = icmp ult i32 %188, 63
  br i1 %189, label %lookup_desc.i165, label %skip_dtor.i164

lookup_desc.i165:                                 ; preds = %do_free.i161
  %idx.i166 = zext nneg i32 %tid.i163 to i64
  %slot.i167 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i166
  %desc.i168 = load ptr, ptr %slot.i167, align 8
  %190 = icmp eq ptr %desc.i168, null
  br i1 %190, label %skip_dtor.i164, label %read_dtor.i169

read_dtor.i169:                                   ; preds = %lookup_desc.i165
  %dtorp.i170 = getelementptr inbounds nuw i8, ptr %desc.i168, i64 16
  %dtor.i171 = load ptr, ptr %dtorp.i170, align 8
  %191 = icmp eq ptr %dtor.i171, null
  br i1 %191, label %skip_dtor.i164, label %call_dtor.i172

call_dtor.i172:                                   ; preds = %read_dtor.i169
  tail call void %dtor.i171(ptr nonnull %159)
  br label %skip_dtor.i164

skip_dtor.i164:                                   ; preds = %call_dtor.i172, %read_dtor.i169, %lookup_desc.i165, %do_free.i161
  tail call void @bucle_pool_free(ptr %hdr.i158)
  br label %bucle_arc_release.exit173

bucle_arc_release.exit173:                        ; preds = %bucle_arc_release.exit156, %skip_dtor.i164
  %192 = tail call dereferenceable_or_null(8) ptr @bucle_pool_malloc(i64 8)
  %193 = icmp eq ptr %192, null
  br i1 %193, label %oom.err6, label %oom.ok7

oom.err6:                                         ; preds = %bucle_arc_release.exit173
  tail call void @bucle_rt_out_of_memory(ptr nonnull @.str.lit.258)
  unreachable

oom.ok7:                                          ; preds = %bucle_arc_release.exit173
  store ptr %192, ptr @__bucle.src.2.q1, align 8
  store ptr %192, ptr @__bucle.src.1.a, align 8
  store i64 5, ptr %192, align 4
  %194 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 5)
  %195 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.232, i64 1)
  %196 = getelementptr inbounds nuw i8, ptr %195, i64 16
  %197 = load ptr, ptr %196, align 8, !tbaa !16
  %198 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.18, ptr noundef %197) #23
  %199 = load ptr, ptr @__bucle.src.2.q1, align 8
  %200 = load i64, ptr %199, align 4
  %201 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %200)
  %putchar.i174 = tail call i32 @putchar(i32 10)
  %hdr.i176 = getelementptr i8, ptr %195, i64 -16
  %rc.i177 = load i64, ptr %hdr.i176, align 8
  %rc1.i178 = add i64 %rc.i177, -1
  store i64 %rc1.i178, ptr %hdr.i176, align 8
  %202 = icmp eq i64 %rc1.i178, 0
  br i1 %202, label %do_free.i179, label %bucle_arc_release.exit191

do_free.i179:                                     ; preds = %oom.ok7
  %tidp.i180 = getelementptr i8, ptr %195, i64 -8
  %tid.i181 = load i32, ptr %tidp.i180, align 4
  %203 = add i32 %tid.i181, -1
  %204 = icmp ult i32 %203, 63
  br i1 %204, label %lookup_desc.i183, label %skip_dtor.i182

lookup_desc.i183:                                 ; preds = %do_free.i179
  %idx.i184 = zext nneg i32 %tid.i181 to i64
  %slot.i185 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i184
  %desc.i186 = load ptr, ptr %slot.i185, align 8
  %205 = icmp eq ptr %desc.i186, null
  br i1 %205, label %skip_dtor.i182, label %read_dtor.i187

read_dtor.i187:                                   ; preds = %lookup_desc.i183
  %dtorp.i188 = getelementptr inbounds nuw i8, ptr %desc.i186, i64 16
  %dtor.i189 = load ptr, ptr %dtorp.i188, align 8
  %206 = icmp eq ptr %dtor.i189, null
  br i1 %206, label %skip_dtor.i182, label %call_dtor.i190

call_dtor.i190:                                   ; preds = %read_dtor.i187
  tail call void %dtor.i189(ptr nonnull %195)
  br label %skip_dtor.i182

skip_dtor.i182:                                   ; preds = %call_dtor.i190, %read_dtor.i187, %lookup_desc.i183, %do_free.i179
  tail call void @bucle_pool_free(ptr %hdr.i176)
  br label %bucle_arc_release.exit191

bucle_arc_release.exit191:                        ; preds = %oom.ok7, %skip_dtor.i182
  %207 = tail call dereferenceable_or_null(8) ptr @bucle_pool_malloc(i64 8)
  %208 = icmp eq ptr %207, null
  br i1 %208, label %oom.err8, label %oom.ok9

oom.err8:                                         ; preds = %bucle_arc_release.exit191
  tail call void @bucle_rt_out_of_memory(ptr nonnull @.str.lit.258)
  unreachable

oom.ok9:                                          ; preds = %bucle_arc_release.exit191
  store ptr %207, ptr @__bucle.src.2.q2, align 8
  store ptr %207, ptr @__bucle.src.1.r, align 8
  store i64 6, ptr %207, align 4
  %209 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 12)
  %putchar.i192 = tail call i32 @putchar(i32 10)
  %210 = tail call dereferenceable_or_null(8) ptr @bucle_pool_malloc(i64 8)
  %211 = icmp eq ptr %210, null
  br i1 %211, label %oom.err10, label %oom.ok11

oom.err10:                                        ; preds = %oom.ok9
  tail call void @bucle_rt_out_of_memory(ptr nonnull @.str.lit.258)
  unreachable

oom.ok11:                                         ; preds = %oom.ok9
  store ptr %210, ptr @__bucle.src.2.q3, align 8
  %212 = tail call dereferenceable_or_null(8) ptr @bucle_pool_malloc(i64 8)
  %213 = icmp eq ptr %212, null
  br i1 %213, label %oom.err12, label %oom.ok13

oom.err12:                                        ; preds = %oom.ok11
  tail call void @bucle_rt_out_of_memory(ptr nonnull @.str.lit.258)
  unreachable

oom.ok13:                                         ; preds = %oom.ok11
  store ptr %212, ptr @__bucle.src.2.pp, align 8
  %214 = load ptr, ptr @__bucle.src.2.q3, align 8
  store ptr %214, ptr %212, align 8
  store i64 7, ptr %214, align 4
  %215 = load ptr, ptr @__bucle.src.2.pp, align 8
  %216 = load ptr, ptr %215, align 8
  %217 = load i64, ptr %216, align 4
  %218 = load ptr, ptr @__bucle.src.2.q3, align 8
  %219 = load i64, ptr %218, align 4
  %220 = add i64 %219, %217
  %221 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %220)
  %putchar.i193 = tail call i32 @putchar(i32 10)
  %222 = load ptr, ptr @__bucle.src.2.pp, align 8
  tail call void @bucle_pool_free(ptr %222)
  %223 = load ptr, ptr @__bucle.src.2.q3, align 8
  tail call void @bucle_pool_free(ptr %223)
  %224 = load ptr, ptr @__bucle.src.2.q2, align 8
  tail call void @bucle_pool_free(ptr %224)
  %225 = load ptr, ptr @__bucle.src.2.q1, align 8
  tail call void @bucle_pool_free(ptr %225)
  %226 = load ptr, ptr @__bucle.src.1.t, align 8
  %227 = icmp eq ptr %226, null
  br i1 %227, label %dispose.done15, label %dispose.release14

dispose.release14:                                ; preds = %oom.ok13
  %228 = getelementptr inbounds nuw i8, ptr %226, i64 8
  %229 = load ptr, ptr %228, align 8
  %230 = icmp eq ptr %229, null
  br i1 %230, label %dispose.done15, label %do_release.i194

do_release.i194:                                  ; preds = %dispose.release14
  %hdr.i195 = getelementptr i8, ptr %229, i64 -16
  %rc.i196 = load i64, ptr %hdr.i195, align 4
  %rc1.i197 = add i64 %rc.i196, -1
  store i64 %rc1.i197, ptr %hdr.i195, align 4
  %231 = icmp eq i64 %rc1.i197, 0
  br i1 %231, label %do_free.i198, label %dispose.done15

do_free.i198:                                     ; preds = %do_release.i194
  %tidp.i199 = getelementptr i8, ptr %229, i64 -8
  %tid.i200 = load i32, ptr %tidp.i199, align 4
  %232 = add i32 %tid.i200, -1
  %233 = icmp ult i32 %232, 63
  br i1 %233, label %lookup_desc.i202, label %skip_dtor.i201

lookup_desc.i202:                                 ; preds = %do_free.i198
  %idx.i203 = zext nneg i32 %tid.i200 to i64
  %slot.i204 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i203
  %desc.i205 = load ptr, ptr %slot.i204, align 8
  %234 = icmp eq ptr %desc.i205, null
  br i1 %234, label %skip_dtor.i201, label %read_dtor.i206

read_dtor.i206:                                   ; preds = %lookup_desc.i202
  %dtorp.i207 = getelementptr inbounds nuw i8, ptr %desc.i205, i64 16
  %dtor.i208 = load ptr, ptr %dtorp.i207, align 8
  %235 = icmp eq ptr %dtor.i208, null
  br i1 %235, label %skip_dtor.i201, label %call_dtor.i209

call_dtor.i209:                                   ; preds = %read_dtor.i206
  tail call void %dtor.i208(ptr nonnull %229)
  br label %skip_dtor.i201

skip_dtor.i201:                                   ; preds = %call_dtor.i209, %read_dtor.i206, %lookup_desc.i202, %do_free.i198
  tail call void @bucle_pool_free(ptr %hdr.i195)
  br label %dispose.done15

dispose.done15:                                   ; preds = %skip_dtor.i201, %do_release.i194, %dispose.release14, %oom.ok13
  tail call void @bucle_pool_free(ptr %226)
  %236 = load ptr, ptr @__bucle.src.1.m, align 8
  %237 = icmp eq ptr %236, null
  br i1 %237, label %dispose.done17, label %dispose.release16

dispose.release16:                                ; preds = %dispose.done15
  %238 = getelementptr inbounds nuw i8, ptr %236, i64 8
  %239 = load ptr, ptr %238, align 8
  %240 = icmp eq ptr %239, null
  br i1 %240, label %dispose.done17, label %do_release.i211

do_release.i211:                                  ; preds = %dispose.release16
  %hdr.i212 = getelementptr i8, ptr %239, i64 -16
  %rc.i213 = load i64, ptr %hdr.i212, align 4
  %rc1.i214 = add i64 %rc.i213, -1
  store i64 %rc1.i214, ptr %hdr.i212, align 4
  %241 = icmp eq i64 %rc1.i214, 0
  br i1 %241, label %do_free.i215, label %dispose.done17

do_free.i215:                                     ; preds = %do_release.i211
  %tidp.i216 = getelementptr i8, ptr %239, i64 -8
  %tid.i217 = load i32, ptr %tidp.i216, align 4
  %242 = add i32 %tid.i217, -1
  %243 = icmp ult i32 %242, 63
  br i1 %243, label %lookup_desc.i219, label %skip_dtor.i218

lookup_desc.i219:                                 ; preds = %do_free.i215
  %idx.i220 = zext nneg i32 %tid.i217 to i64
  %slot.i221 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i220
  %desc.i222 = load ptr, ptr %slot.i221, align 8
  %244 = icmp eq ptr %desc.i222, null
  br i1 %244, label %skip_dtor.i218, label %read_dtor.i223

read_dtor.i223:                                   ; preds = %lookup_desc.i219
  %dtorp.i224 = getelementptr inbounds nuw i8, ptr %desc.i222, i64 16
  %dtor.i225 = load ptr, ptr %dtorp.i224, align 8
  %245 = icmp eq ptr %dtor.i225, null
  br i1 %245, label %skip_dtor.i218, label %call_dtor.i226

call_dtor.i226:                                   ; preds = %read_dtor.i223
  tail call void %dtor.i225(ptr nonnull %239)
  br label %skip_dtor.i218

skip_dtor.i218:                                   ; preds = %call_dtor.i226, %read_dtor.i223, %lookup_desc.i219, %do_free.i215
  tail call void @bucle_pool_free(ptr %hdr.i212)
  br label %dispose.done17

dispose.done17:                                   ; preds = %skip_dtor.i218, %do_release.i211, %dispose.release16, %dispose.done15
  tail call void @bucle_pool_free(ptr %236)
  %246 = load ptr, ptr @__bucle.src.4.head, align 8
  %247 = icmp eq ptr %246, null
  br i1 %247, label %dispose.done19, label %dispose.release18

dispose.release18:                                ; preds = %dispose.done17
  %248 = getelementptr inbounds nuw i8, ptr %246, i64 8
  %249 = load ptr, ptr %248, align 8
  %250 = icmp eq ptr %249, null
  br i1 %250, label %dispose.done19, label %do_release.i228

do_release.i228:                                  ; preds = %dispose.release18
  %hdr.i229 = getelementptr i8, ptr %249, i64 -16
  %rc.i230 = load i64, ptr %hdr.i229, align 4
  %rc1.i231 = add i64 %rc.i230, -1
  store i64 %rc1.i231, ptr %hdr.i229, align 4
  %251 = icmp eq i64 %rc1.i231, 0
  br i1 %251, label %do_free.i232, label %dispose.done19

do_free.i232:                                     ; preds = %do_release.i228
  %tidp.i233 = getelementptr i8, ptr %249, i64 -8
  %tid.i234 = load i32, ptr %tidp.i233, align 4
  %252 = add i32 %tid.i234, -1
  %253 = icmp ult i32 %252, 63
  br i1 %253, label %lookup_desc.i236, label %skip_dtor.i235

lookup_desc.i236:                                 ; preds = %do_free.i232
  %idx.i237 = zext nneg i32 %tid.i234 to i64
  %slot.i238 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i237
  %desc.i239 = load ptr, ptr %slot.i238, align 8
  %254 = icmp eq ptr %desc.i239, null
  br i1 %254, label %skip_dtor.i235, label %read_dtor.i240

read_dtor.i240:                                   ; preds = %lookup_desc.i236
  %dtorp.i241 = getelementptr inbounds nuw i8, ptr %desc.i239, i64 16
  %dtor.i242 = load ptr, ptr %dtorp.i241, align 8
  %255 = icmp eq ptr %dtor.i242, null
  br i1 %255, label %skip_dtor.i235, label %call_dtor.i243

call_dtor.i243:                                   ; preds = %read_dtor.i240
  tail call void %dtor.i242(ptr nonnull %249)
  br label %skip_dtor.i235

skip_dtor.i235:                                   ; preds = %call_dtor.i243, %read_dtor.i240, %lookup_desc.i236, %do_free.i232
  tail call void @bucle_pool_free(ptr %hdr.i229)
  br label %dispose.done19

dispose.done19:                                   ; preds = %skip_dtor.i235, %do_release.i228, %dispose.release18, %dispose.done17
  tail call void @bucle_pool_free(ptr %246)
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
  %2 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.str.4.18, ptr nonnull %1)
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

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #5

; Function Attrs: mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite)
declare void @free(ptr allocptr noundef captures(none)) local_unnamed_addr #6

; Function Attrs: mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define internal void @pascal_string_arc_destructor(ptr noundef readonly captures(address) %0) #7 {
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
define dso_local void @pascal_strings_init() local_unnamed_addr #8 {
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
define dso_local range(i32 0, 64) i32 @bucle_arc_register_type(ptr noundef %0) local_unnamed_addr #8 {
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

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias ptr @bucle_arc_alloc_sized(i32 noundef %0, i64 noundef %1) local_unnamed_addr #9 {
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
define dso_local noundef nonnull ptr @pascal_string_from_literal(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #8 {
  %3 = load i32, ptr @kPascalStringTypeId, align 4, !tbaa !7
  %4 = icmp eq i32 %3, 0
  br i1 %4, label %5, label %9

5:                                                ; preds = %2
  %count.i.i = load i32, ptr @bucle_arc_count, align 4
  %6 = icmp ugt i32 %count.i.i, 63
  br i1 %6, label %registry_full.i.i, label %bucle_arc_register_type.exit.i

registry_full.i.i:                                ; preds = %5
  %7 = sext i32 %count.i.i to i64
  tail call void @bucle_rt_extent_error(ptr nonnull @.bucle_arc_site, i64 %7)
  unreachable

bucle_arc_register_type.exit.i:                   ; preds = %5
  %idx.i.i = zext nneg i32 %count.i.i to i64
  %slot.i.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i
  store ptr @kPascalStringDesc, ptr %slot.i.i, align 8
  %8 = add nuw nsw i32 %count.i.i, 1
  store i32 %8, ptr @bucle_arc_count, align 4
  store i32 %count.i.i, ptr @kPascalStringTypeId, align 4, !tbaa !7
  br label %9

9:                                                ; preds = %bucle_arc_register_type.exit.i, %2
  %10 = phi i32 [ %3, %2 ], [ %count.i.i, %bucle_arc_register_type.exit.i ]
  %11 = icmp ugt i64 %1, 9223372036854775750
  br i1 %11, label %12, label %13

12:                                               ; preds = %9
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str, i64 noundef %1) #23
  unreachable

13:                                               ; preds = %9
  %14 = add nuw nsw i64 %1, 56
  %15 = and i64 %14, 9223372036854775792
  %count.i5.i = load i32, ptr @bucle_arc_count, align 4
  %16 = icmp eq i32 %10, 0
  %17 = icmp uge i32 %10, %count.i5.i
  %18 = or i1 %16, %17
  br i1 %18, label %bucle_arc_alloc_sized.exit.thread.i, label %lookup.i.i

lookup.i.i:                                       ; preds = %13
  %idx.i6.i = sext i32 %10 to i64
  %slot.i7.i = getelementptr inbounds ptr, ptr @bucle_arc_registry, i64 %idx.i6.i
  %desc.i.i = load ptr, ptr %slot.i7.i, align 8
  %19 = icmp eq ptr %desc.i.i, null
  br i1 %19, label %bucle_arc_alloc_sized.exit.thread.i, label %alloc.i.i

alloc.i.i:                                        ; preds = %lookup.i.i
  %hdr.i.i = tail call ptr @bucle_pool_malloc(i64 %15)
  %20 = icmp eq ptr %hdr.i.i, null
  br i1 %20, label %bucle_arc_alloc_sized.exit.thread.i, label %bucle_arc_alloc_sized.exit.i

bucle_arc_alloc_sized.exit.i:                     ; preds = %alloc.i.i
  store i64 1, ptr %hdr.i.i, align 4
  %21 = getelementptr inbounds nuw i8, ptr %hdr.i.i, i64 8
  store i32 %10, ptr %21, align 4
  %22 = getelementptr inbounds nuw i8, ptr %hdr.i.i, i64 12
  store i32 0, ptr %22, align 4
  %payload.i.i = getelementptr i8, ptr %hdr.i.i, i64 16
  %23 = icmp eq ptr %payload.i.i, null
  br i1 %23, label %bucle_arc_alloc_sized.exit.thread.i, label %pascal_string_alloc.exit

bucle_arc_alloc_sized.exit.thread.i:              ; preds = %bucle_arc_alloc_sized.exit.i, %alloc.i.i, %lookup.i.i, %13
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #23
  unreachable

pascal_string_alloc.exit:                         ; preds = %bucle_arc_alloc_sized.exit.i
  %24 = add nsw i64 %15, -41
  %25 = getelementptr i8, ptr %hdr.i.i, i64 24
  store i64 %24, ptr %25, align 8, !tbaa !21
  %26 = getelementptr i8, ptr %hdr.i.i, i64 40
  %27 = getelementptr i8, ptr %hdr.i.i, i64 32
  store ptr %26, ptr %27, align 8, !tbaa !16
  store i8 0, ptr %26, align 8, !tbaa !22
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %26, ptr align 1 %0, i64 %1, i1 false)
  %28 = getelementptr inbounds nuw i8, ptr %26, i64 %1
  store i8 0, ptr %28, align 1, !tbaa !22
  store i64 %1, ptr %payload.i.i, align 8, !tbaa !23
  ret ptr %payload.i.i
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umax.i64(i64, i64) #10

; Function Attrs: mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @realloc(ptr allocptr noundef captures(none), i64 noundef) local_unnamed_addr #11

; Function Attrs: nofree nounwind uwtable
define dso_local void @write_cstr(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #12 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %6, label %3

3:                                                ; preds = %1
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %5 = load ptr, ptr %4, align 8, !tbaa !16
  br label %6

6:                                                ; preds = %1, %3
  %7 = phi ptr [ %5, %3 ], [ @kPascalEmptyStringData, %1 ]
  %8 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.18, ptr noundef %7) #23
  ret void
}

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #13

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #14 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.18, ptr noundef nonnull @.str.7) #23
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.18, ptr noundef %0) #23
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #24
  unreachable
}

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #15

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #14 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.18, ptr noundef nonnull @.str.2.16) #23
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.18, ptr noundef %0) #23
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.18, ptr noundef nonnull @.str.3) #23
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %1) #23
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.27)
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
  tail call fastcc void @pool_foreign_block(ptr noundef nonnull @.str.14) #26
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
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.18, ptr noundef nonnull @.str.2.16) #23
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.18, ptr noundef %0) #23
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.28)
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
declare { i64, i1 } @llvm.umul.with.overflow.i64(i64, i64) #10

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
  tail call fastcc void @pool_foreign_block(ptr noundef nonnull @.str.1.15) #26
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
attributes #5 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #6 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" }
attributes #7 = { mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #8 = { nofree nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #9 = { mustprogress nofree nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #10 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #11 = { mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #12 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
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
!21 = !{!17, !18, i64 8}
!22 = !{!9, !9, i64 0}
!23 = !{!17, !18, i64 0}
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
