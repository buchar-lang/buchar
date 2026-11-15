; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@__bucle.src.1.c = local_unnamed_addr global ptr null
@__bucle.src.1.a = local_unnamed_addr global [2 x ptr] zeroinitializer
@__bucle.src.1.r = local_unnamed_addr global { ptr, ptr, ptr, ptr } zeroinitializer
@__bucle.src.2.pp = local_unnamed_addr global ptr null
@__bucle.src.2.hs = local_unnamed_addr global [2 x { ptr, ptr, ptr, ptr }] zeroinitializer
@__bucle.src.1.i = local_unnamed_addr global i64 0
@.str.lit.44 = private unnamed_addr constant [6 x i8] c"third\00", align 1
@.str.lit.75 = private unnamed_addr constant [7 x i8] c"second\00", align 1
@.str.lit.165 = private unnamed_addr constant [7 x i8] c"eleven\00", align 1
@.str.lit.244 = private unnamed_addr constant [5 x i8] c"held\00", align 1
@.str.lit.284 = private unnamed_addr constant [7 x i8] c"record\00", align 1
@.str.lit.334 = private unnamed_addr constant [2 x i8] c" \00", align 1
@.str.lit.367 = private unnamed_addr constant [4 x i8] c"new\00", align 1
@kPascalStringTypeId = internal unnamed_addr global i32 0, align 4
@kPascalStringDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str, i64 24, ptr @pascal_string_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str = private unnamed_addr constant [7 x i8] c"string\00", align 1
@kPascalEmptyStringData = internal global [1 x i8] zeroinitializer, align 1
@.str.6 = private unnamed_addr constant [13 x i8] c"array index \00", align 1
@.str.7.10 = private unnamed_addr constant [16 x i8] c" out of range [\00", align 1
@.str.8 = private unnamed_addr constant [3 x i8] c", \00", align 1
@.str.13 = private unnamed_addr constant [34 x i8] c"runtime error: out of memory in '\00", align 1
@.str.3.16 = private unnamed_addr constant [15 x i8] c"' cannot hold \00", align 1
@.fmt.i64 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat
@.bucle_arc_site = private unnamed_addr constant [18 x i8] c"ARC type registry\00", align 1
@pool_current_page = internal unnamed_addr global [17 x ptr] zeroinitializer, align 16
@.str.24 = private unnamed_addr constant [5 x i8] c"free\00", align 1
@pool_empty_count = internal unnamed_addr global i32 0, align 4
@pool_empty_pages = internal unnamed_addr global ptr null, align 8
@.str.1.25 = private unnamed_addr constant [8 x i8] c"realloc\00", align 1
@pool_partial_pages = internal unnamed_addr global [17 x ptr] zeroinitializer, align 16
@.str.2.26 = private unnamed_addr constant [17 x i8] c"runtime error: '\00", align 1
@.str.4.28 = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@str = private unnamed_addr constant [2 x i8] c")\00", align 1
@str.37 = private unnamed_addr constant [2 x i8] c"'\00", align 1
@str.38 = private unnamed_addr constant [10 x i8] c" elements\00", align 1
@str.39 = private unnamed_addr constant [52 x i8] c"' of a block the program allocator did not allocate\00", align 1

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
  %6 = tail call dereferenceable_or_null(24) ptr @bucle_pool_malloc(i64 24)
  %7 = icmp eq ptr %6, null
  br i1 %7, label %oom.err0, label %oom.ok1

oom.err0:                                         ; preds = %pascal_strings_init.exit
  tail call void @bucle_rt_out_of_memory(ptr nonnull @.str.lit.367)
  unreachable

oom.ok1:                                          ; preds = %pascal_strings_init.exit
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(24) %6, i8 0, i64 24, i1 false)
  store ptr %6, ptr @__bucle.src.1.c, align 8
  %8 = tail call dereferenceable_or_null(24) ptr @bucle_pool_malloc(i64 24)
  %9 = icmp eq ptr %8, null
  br i1 %9, label %oom.err2, label %oom.ok3

oom.err2:                                         ; preds = %oom.ok1
  tail call void @bucle_rt_out_of_memory(ptr nonnull @.str.lit.367)
  unreachable

oom.ok3:                                          ; preds = %oom.ok1
  %10 = getelementptr inbounds nuw i8, ptr %6, i64 16
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(24) %8, i8 0, i64 24, i1 false)
  store ptr %8, ptr %10, align 8
  %11 = load ptr, ptr @__bucle.src.1.c, align 8
  %12 = getelementptr inbounds nuw i8, ptr %11, i64 16
  %13 = load ptr, ptr %12, align 8
  %14 = tail call dereferenceable_or_null(24) ptr @bucle_pool_malloc(i64 24)
  %15 = icmp eq ptr %14, null
  br i1 %15, label %oom.err4, label %oom.ok5

oom.err4:                                         ; preds = %oom.ok3
  tail call void @bucle_rt_out_of_memory(ptr nonnull @.str.lit.367)
  unreachable

oom.ok5:                                          ; preds = %oom.ok3
  %16 = getelementptr inbounds nuw i8, ptr %13, i64 16
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(24) %14, i8 0, i64 24, i1 false)
  store ptr %14, ptr %16, align 8
  %17 = load ptr, ptr @__bucle.src.1.c, align 8
  %18 = getelementptr inbounds nuw i8, ptr %17, i64 16
  %19 = load ptr, ptr %18, align 8
  %20 = getelementptr inbounds nuw i8, ptr %19, i64 16
  %21 = load ptr, ptr %20, align 8
  store i64 3, ptr %21, align 4
  %22 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.44, i64 5)
  %23 = load ptr, ptr @__bucle.src.1.c, align 8
  %24 = getelementptr inbounds nuw i8, ptr %23, i64 16
  %25 = load ptr, ptr %24, align 8
  %26 = getelementptr inbounds nuw i8, ptr %25, i64 16
  %27 = load ptr, ptr %26, align 8
  %28 = getelementptr inbounds nuw i8, ptr %27, i64 8
  %hdr.i = getelementptr i8, ptr %22, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 4
  %29 = add i64 %rc.i, 1
  store i64 %29, ptr %hdr.i, align 4
  %30 = load ptr, ptr %28, align 8
  %31 = icmp eq ptr %30, null
  br i1 %31, label %bucle_arc_release.exit, label %do_release.i

do_release.i:                                     ; preds = %oom.ok5
  %hdr.i20 = getelementptr i8, ptr %30, i64 -16
  %rc.i21 = load i64, ptr %hdr.i20, align 4
  %rc1.i = add i64 %rc.i21, -1
  store i64 %rc1.i, ptr %hdr.i20, align 4
  %32 = icmp eq i64 %rc1.i, 0
  br i1 %32, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %do_release.i
  %tidp.i = getelementptr i8, ptr %30, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %33 = add i32 %tid.i, -1
  %34 = icmp ult i32 %33, 63
  br i1 %34, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %35 = icmp eq ptr %desc.i, null
  br i1 %35, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %36 = icmp eq ptr %dtor.i, null
  br i1 %36, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %30)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @bucle_pool_free(ptr %hdr.i20)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %oom.ok5, %do_release.i, %skip_dtor.i
  store ptr %22, ptr %28, align 8
  %rc.i24 = load i64, ptr %hdr.i, align 4
  %rc1.i25 = add i64 %rc.i24, -1
  store i64 %rc1.i25, ptr %hdr.i, align 4
  %37 = icmp eq i64 %rc1.i25, 0
  br i1 %37, label %do_free.i26, label %bucle_arc_release.exit38

do_free.i26:                                      ; preds = %bucle_arc_release.exit
  %tidp.i27 = getelementptr i8, ptr %22, i64 -8
  %tid.i28 = load i32, ptr %tidp.i27, align 4
  %38 = add i32 %tid.i28, -1
  %39 = icmp ult i32 %38, 63
  br i1 %39, label %lookup_desc.i30, label %skip_dtor.i29

lookup_desc.i30:                                  ; preds = %do_free.i26
  %idx.i31 = zext nneg i32 %tid.i28 to i64
  %slot.i32 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i31
  %desc.i33 = load ptr, ptr %slot.i32, align 8
  %40 = icmp eq ptr %desc.i33, null
  br i1 %40, label %skip_dtor.i29, label %read_dtor.i34

read_dtor.i34:                                    ; preds = %lookup_desc.i30
  %dtorp.i35 = getelementptr inbounds nuw i8, ptr %desc.i33, i64 16
  %dtor.i36 = load ptr, ptr %dtorp.i35, align 8
  %41 = icmp eq ptr %dtor.i36, null
  br i1 %41, label %skip_dtor.i29, label %call_dtor.i37

call_dtor.i37:                                    ; preds = %read_dtor.i34
  tail call void %dtor.i36(ptr nonnull %22)
  br label %skip_dtor.i29

skip_dtor.i29:                                    ; preds = %call_dtor.i37, %read_dtor.i34, %lookup_desc.i30, %do_free.i26
  tail call void @bucle_pool_free(ptr %hdr.i)
  br label %bucle_arc_release.exit38

bucle_arc_release.exit38:                         ; preds = %bucle_arc_release.exit, %skip_dtor.i29
  %42 = load ptr, ptr @__bucle.src.1.c, align 8
  %43 = getelementptr inbounds nuw i8, ptr %42, i64 16
  %44 = load ptr, ptr %43, align 8
  %45 = getelementptr inbounds nuw i8, ptr %44, i64 16
  %46 = load ptr, ptr %45, align 8
  %47 = getelementptr inbounds nuw i8, ptr %46, i64 16
  store ptr null, ptr %47, align 8
  %48 = load ptr, ptr %43, align 8
  store i64 2, ptr %48, align 4
  %49 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.75, i64 6)
  %50 = load ptr, ptr @__bucle.src.1.c, align 8
  %51 = getelementptr inbounds nuw i8, ptr %50, i64 16
  %52 = load ptr, ptr %51, align 8
  %53 = getelementptr inbounds nuw i8, ptr %52, i64 8
  %hdr.i39 = getelementptr i8, ptr %49, i64 -16
  %rc.i40 = load i64, ptr %hdr.i39, align 4
  %54 = add i64 %rc.i40, 1
  store i64 %54, ptr %hdr.i39, align 4
  %55 = load ptr, ptr %53, align 8
  %56 = icmp eq ptr %55, null
  br i1 %56, label %bucle_arc_release.exit57, label %do_release.i41

do_release.i41:                                   ; preds = %bucle_arc_release.exit38
  %hdr.i42 = getelementptr i8, ptr %55, i64 -16
  %rc.i43 = load i64, ptr %hdr.i42, align 4
  %rc1.i44 = add i64 %rc.i43, -1
  store i64 %rc1.i44, ptr %hdr.i42, align 4
  %57 = icmp eq i64 %rc1.i44, 0
  br i1 %57, label %do_free.i45, label %bucle_arc_release.exit57

do_free.i45:                                      ; preds = %do_release.i41
  %tidp.i46 = getelementptr i8, ptr %55, i64 -8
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
  tail call void %dtor.i55(ptr nonnull %55)
  br label %skip_dtor.i48

skip_dtor.i48:                                    ; preds = %call_dtor.i56, %read_dtor.i53, %lookup_desc.i49, %do_free.i45
  tail call void @bucle_pool_free(ptr %hdr.i42)
  br label %bucle_arc_release.exit57

bucle_arc_release.exit57:                         ; preds = %bucle_arc_release.exit38, %do_release.i41, %skip_dtor.i48
  store ptr %49, ptr %53, align 8
  %rc.i60 = load i64, ptr %hdr.i39, align 4
  %rc1.i61 = add i64 %rc.i60, -1
  store i64 %rc1.i61, ptr %hdr.i39, align 4
  %62 = icmp eq i64 %rc1.i61, 0
  br i1 %62, label %do_free.i62, label %bucle_arc_release.exit74

do_free.i62:                                      ; preds = %bucle_arc_release.exit57
  %tidp.i63 = getelementptr i8, ptr %49, i64 -8
  %tid.i64 = load i32, ptr %tidp.i63, align 4
  %63 = add i32 %tid.i64, -1
  %64 = icmp ult i32 %63, 63
  br i1 %64, label %lookup_desc.i66, label %skip_dtor.i65

lookup_desc.i66:                                  ; preds = %do_free.i62
  %idx.i67 = zext nneg i32 %tid.i64 to i64
  %slot.i68 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i67
  %desc.i69 = load ptr, ptr %slot.i68, align 8
  %65 = icmp eq ptr %desc.i69, null
  br i1 %65, label %skip_dtor.i65, label %read_dtor.i70

read_dtor.i70:                                    ; preds = %lookup_desc.i66
  %dtorp.i71 = getelementptr inbounds nuw i8, ptr %desc.i69, i64 16
  %dtor.i72 = load ptr, ptr %dtorp.i71, align 8
  %66 = icmp eq ptr %dtor.i72, null
  br i1 %66, label %skip_dtor.i65, label %call_dtor.i73

call_dtor.i73:                                    ; preds = %read_dtor.i70
  tail call void %dtor.i72(ptr nonnull %49)
  br label %skip_dtor.i65

skip_dtor.i65:                                    ; preds = %call_dtor.i73, %read_dtor.i70, %lookup_desc.i66, %do_free.i62
  tail call void @bucle_pool_free(ptr %hdr.i39)
  br label %bucle_arc_release.exit74

bucle_arc_release.exit74:                         ; preds = %bucle_arc_release.exit57, %skip_dtor.i65
  %67 = load ptr, ptr @__bucle.src.1.c, align 8
  %68 = getelementptr inbounds nuw i8, ptr %67, i64 16
  %69 = load ptr, ptr %68, align 8
  %70 = load i64, ptr %69, align 4
  %71 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %70)
  %72 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.334, i64 1)
  %73 = getelementptr inbounds nuw i8, ptr %72, i64 16
  %74 = load ptr, ptr %73, align 8, !tbaa !18
  %75 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.28, ptr noundef %74) #23
  %76 = load ptr, ptr @__bucle.src.1.c, align 8
  %77 = getelementptr inbounds nuw i8, ptr %76, i64 16
  %78 = load ptr, ptr %77, align 8
  %79 = getelementptr inbounds nuw i8, ptr %78, i64 16
  %80 = load ptr, ptr %79, align 8
  %81 = load i64, ptr %80, align 4
  %82 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %81)
  %83 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.334, i64 1)
  %84 = getelementptr inbounds nuw i8, ptr %83, i64 16
  %85 = load ptr, ptr %84, align 8, !tbaa !18
  %86 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.28, ptr noundef %85) #23
  %87 = load ptr, ptr @__bucle.src.1.c, align 8
  %88 = getelementptr inbounds nuw i8, ptr %87, i64 16
  %89 = load ptr, ptr %88, align 8
  %90 = getelementptr inbounds nuw i8, ptr %89, i64 16
  %91 = load ptr, ptr %90, align 8
  %92 = getelementptr inbounds nuw i8, ptr %91, i64 8
  %93 = load ptr, ptr %92, align 8
  %94 = icmp eq ptr %93, null
  br i1 %94, label %write_cstr.exit, label %95

95:                                               ; preds = %bucle_arc_release.exit74
  %96 = getelementptr inbounds nuw i8, ptr %93, i64 16
  %97 = load ptr, ptr %96, align 8, !tbaa !18
  br label %write_cstr.exit

write_cstr.exit:                                  ; preds = %bucle_arc_release.exit74, %95
  %98 = phi ptr [ %97, %95 ], [ @kPascalEmptyStringData, %bucle_arc_release.exit74 ]
  %99 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.28, ptr noundef %98) #23
  %putchar.i = tail call i32 @putchar(i32 10)
  %hdr.i76 = getelementptr i8, ptr %83, i64 -16
  %rc.i77 = load i64, ptr %hdr.i76, align 4
  %rc1.i78 = add i64 %rc.i77, -1
  store i64 %rc1.i78, ptr %hdr.i76, align 4
  %100 = icmp eq i64 %rc1.i78, 0
  br i1 %100, label %do_free.i79, label %bucle_arc_release.exit91

do_free.i79:                                      ; preds = %write_cstr.exit
  %tidp.i80 = getelementptr i8, ptr %83, i64 -8
  %tid.i81 = load i32, ptr %tidp.i80, align 4
  %101 = add i32 %tid.i81, -1
  %102 = icmp ult i32 %101, 63
  br i1 %102, label %lookup_desc.i83, label %skip_dtor.i82

lookup_desc.i83:                                  ; preds = %do_free.i79
  %idx.i84 = zext nneg i32 %tid.i81 to i64
  %slot.i85 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i84
  %desc.i86 = load ptr, ptr %slot.i85, align 8
  %103 = icmp eq ptr %desc.i86, null
  br i1 %103, label %skip_dtor.i82, label %read_dtor.i87

read_dtor.i87:                                    ; preds = %lookup_desc.i83
  %dtorp.i88 = getelementptr inbounds nuw i8, ptr %desc.i86, i64 16
  %dtor.i89 = load ptr, ptr %dtorp.i88, align 8
  %104 = icmp eq ptr %dtor.i89, null
  br i1 %104, label %skip_dtor.i82, label %call_dtor.i90

call_dtor.i90:                                    ; preds = %read_dtor.i87
  tail call void %dtor.i89(ptr nonnull %83)
  br label %skip_dtor.i82

skip_dtor.i82:                                    ; preds = %call_dtor.i90, %read_dtor.i87, %lookup_desc.i83, %do_free.i79
  tail call void @bucle_pool_free(ptr %hdr.i76)
  br label %bucle_arc_release.exit91

bucle_arc_release.exit91:                         ; preds = %write_cstr.exit, %skip_dtor.i82
  %hdr.i93 = getelementptr i8, ptr %72, i64 -16
  %rc.i94 = load i64, ptr %hdr.i93, align 4
  %rc1.i95 = add i64 %rc.i94, -1
  store i64 %rc1.i95, ptr %hdr.i93, align 4
  %105 = icmp eq i64 %rc1.i95, 0
  br i1 %105, label %do_free.i96, label %bucle_arc_release.exit108

do_free.i96:                                      ; preds = %bucle_arc_release.exit91
  %tidp.i97 = getelementptr i8, ptr %72, i64 -8
  %tid.i98 = load i32, ptr %tidp.i97, align 4
  %106 = add i32 %tid.i98, -1
  %107 = icmp ult i32 %106, 63
  br i1 %107, label %lookup_desc.i100, label %skip_dtor.i99

lookup_desc.i100:                                 ; preds = %do_free.i96
  %idx.i101 = zext nneg i32 %tid.i98 to i64
  %slot.i102 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i101
  %desc.i103 = load ptr, ptr %slot.i102, align 8
  %108 = icmp eq ptr %desc.i103, null
  br i1 %108, label %skip_dtor.i99, label %read_dtor.i104

read_dtor.i104:                                   ; preds = %lookup_desc.i100
  %dtorp.i105 = getelementptr inbounds nuw i8, ptr %desc.i103, i64 16
  %dtor.i106 = load ptr, ptr %dtorp.i105, align 8
  %109 = icmp eq ptr %dtor.i106, null
  br i1 %109, label %skip_dtor.i99, label %call_dtor.i107

call_dtor.i107:                                   ; preds = %read_dtor.i104
  tail call void %dtor.i106(ptr nonnull %72)
  br label %skip_dtor.i99

skip_dtor.i99:                                    ; preds = %call_dtor.i107, %read_dtor.i104, %lookup_desc.i100, %do_free.i96
  tail call void @bucle_pool_free(ptr %hdr.i93)
  br label %bucle_arc_release.exit108

bucle_arc_release.exit108:                        ; preds = %bucle_arc_release.exit91, %skip_dtor.i99
  %110 = tail call dereferenceable_or_null(24) ptr @bucle_pool_malloc(i64 24)
  %111 = icmp eq ptr %110, null
  br i1 %111, label %oom.err6, label %oom.ok7

oom.err6:                                         ; preds = %bucle_arc_release.exit108
  tail call void @bucle_rt_out_of_memory(ptr nonnull @.str.lit.367)
  unreachable

oom.ok7:                                          ; preds = %bucle_arc_release.exit108
  %112 = getelementptr inbounds nuw i8, ptr %110, i64 8
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %112, i8 0, i64 16, i1 false)
  store ptr %110, ptr @__bucle.src.1.a, align 8
  store i64 10, ptr %110, align 4
  %113 = tail call dereferenceable_or_null(24) ptr @bucle_pool_malloc(i64 24)
  %114 = icmp eq ptr %113, null
  br i1 %114, label %oom.err8, label %oom.ok9

oom.err8:                                         ; preds = %oom.ok7
  tail call void @bucle_rt_out_of_memory(ptr nonnull @.str.lit.367)
  unreachable

oom.ok9:                                          ; preds = %oom.ok7
  %115 = getelementptr inbounds nuw i8, ptr %110, i64 16
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(24) %113, i8 0, i64 24, i1 false)
  store ptr %113, ptr %115, align 8
  %116 = load ptr, ptr @__bucle.src.1.a, align 8
  %117 = getelementptr inbounds nuw i8, ptr %116, i64 16
  %118 = load ptr, ptr %117, align 8
  store i64 11, ptr %118, align 4
  %119 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.165, i64 6)
  %120 = load ptr, ptr @__bucle.src.1.a, align 8
  %121 = getelementptr inbounds nuw i8, ptr %120, i64 16
  %122 = load ptr, ptr %121, align 8
  %123 = getelementptr inbounds nuw i8, ptr %122, i64 8
  %hdr.i109 = getelementptr i8, ptr %119, i64 -16
  %rc.i110 = load i64, ptr %hdr.i109, align 4
  %124 = add i64 %rc.i110, 1
  store i64 %124, ptr %hdr.i109, align 4
  %125 = load ptr, ptr %123, align 8
  %126 = icmp eq ptr %125, null
  br i1 %126, label %bucle_arc_release.exit127, label %do_release.i111

do_release.i111:                                  ; preds = %oom.ok9
  %hdr.i112 = getelementptr i8, ptr %125, i64 -16
  %rc.i113 = load i64, ptr %hdr.i112, align 4
  %rc1.i114 = add i64 %rc.i113, -1
  store i64 %rc1.i114, ptr %hdr.i112, align 4
  %127 = icmp eq i64 %rc1.i114, 0
  br i1 %127, label %do_free.i115, label %bucle_arc_release.exit127

do_free.i115:                                     ; preds = %do_release.i111
  %tidp.i116 = getelementptr i8, ptr %125, i64 -8
  %tid.i117 = load i32, ptr %tidp.i116, align 4
  %128 = add i32 %tid.i117, -1
  %129 = icmp ult i32 %128, 63
  br i1 %129, label %lookup_desc.i119, label %skip_dtor.i118

lookup_desc.i119:                                 ; preds = %do_free.i115
  %idx.i120 = zext nneg i32 %tid.i117 to i64
  %slot.i121 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i120
  %desc.i122 = load ptr, ptr %slot.i121, align 8
  %130 = icmp eq ptr %desc.i122, null
  br i1 %130, label %skip_dtor.i118, label %read_dtor.i123

read_dtor.i123:                                   ; preds = %lookup_desc.i119
  %dtorp.i124 = getelementptr inbounds nuw i8, ptr %desc.i122, i64 16
  %dtor.i125 = load ptr, ptr %dtorp.i124, align 8
  %131 = icmp eq ptr %dtor.i125, null
  br i1 %131, label %skip_dtor.i118, label %call_dtor.i126

call_dtor.i126:                                   ; preds = %read_dtor.i123
  tail call void %dtor.i125(ptr nonnull %125)
  br label %skip_dtor.i118

skip_dtor.i118:                                   ; preds = %call_dtor.i126, %read_dtor.i123, %lookup_desc.i119, %do_free.i115
  tail call void @bucle_pool_free(ptr %hdr.i112)
  br label %bucle_arc_release.exit127

bucle_arc_release.exit127:                        ; preds = %oom.ok9, %do_release.i111, %skip_dtor.i118
  store ptr %119, ptr %123, align 8
  %rc.i130 = load i64, ptr %hdr.i109, align 4
  %rc1.i131 = add i64 %rc.i130, -1
  store i64 %rc1.i131, ptr %hdr.i109, align 4
  %132 = icmp eq i64 %rc1.i131, 0
  br i1 %132, label %do_free.i132, label %bucle_arc_release.exit144

do_free.i132:                                     ; preds = %bucle_arc_release.exit127
  %tidp.i133 = getelementptr i8, ptr %119, i64 -8
  %tid.i134 = load i32, ptr %tidp.i133, align 4
  %133 = add i32 %tid.i134, -1
  %134 = icmp ult i32 %133, 63
  br i1 %134, label %lookup_desc.i136, label %skip_dtor.i135

lookup_desc.i136:                                 ; preds = %do_free.i132
  %idx.i137 = zext nneg i32 %tid.i134 to i64
  %slot.i138 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i137
  %desc.i139 = load ptr, ptr %slot.i138, align 8
  %135 = icmp eq ptr %desc.i139, null
  br i1 %135, label %skip_dtor.i135, label %read_dtor.i140

read_dtor.i140:                                   ; preds = %lookup_desc.i136
  %dtorp.i141 = getelementptr inbounds nuw i8, ptr %desc.i139, i64 16
  %dtor.i142 = load ptr, ptr %dtorp.i141, align 8
  %136 = icmp eq ptr %dtor.i142, null
  br i1 %136, label %skip_dtor.i135, label %call_dtor.i143

call_dtor.i143:                                   ; preds = %read_dtor.i140
  tail call void %dtor.i142(ptr nonnull %119)
  br label %skip_dtor.i135

skip_dtor.i135:                                   ; preds = %call_dtor.i143, %read_dtor.i140, %lookup_desc.i136, %do_free.i132
  tail call void @bucle_pool_free(ptr %hdr.i109)
  br label %bucle_arc_release.exit144

bucle_arc_release.exit144:                        ; preds = %bucle_arc_release.exit127, %skip_dtor.i135
  %137 = load ptr, ptr @__bucle.src.1.a, align 8
  %138 = getelementptr inbounds nuw i8, ptr %137, i64 16
  %139 = load ptr, ptr %138, align 8
  %140 = getelementptr inbounds nuw i8, ptr %139, i64 16
  store ptr null, ptr %140, align 8
  %141 = load i64, ptr %137, align 8
  %142 = load ptr, ptr %138, align 8
  %143 = load i64, ptr %142, align 4
  %144 = add i64 %143, %141
  %145 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %144)
  %146 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.334, i64 1)
  %147 = getelementptr inbounds nuw i8, ptr %146, i64 16
  %148 = load ptr, ptr %147, align 8, !tbaa !18
  %149 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.28, ptr noundef %148) #23
  %150 = load ptr, ptr @__bucle.src.1.a, align 8
  %151 = getelementptr inbounds nuw i8, ptr %150, i64 16
  %152 = load ptr, ptr %151, align 8
  %153 = getelementptr inbounds nuw i8, ptr %152, i64 8
  %154 = load ptr, ptr %153, align 8
  %155 = icmp eq ptr %154, null
  br i1 %155, label %write_cstr.exit145, label %156

156:                                              ; preds = %bucle_arc_release.exit144
  %157 = getelementptr inbounds nuw i8, ptr %154, i64 16
  %158 = load ptr, ptr %157, align 8, !tbaa !18
  br label %write_cstr.exit145

write_cstr.exit145:                               ; preds = %bucle_arc_release.exit144, %156
  %159 = phi ptr [ %158, %156 ], [ @kPascalEmptyStringData, %bucle_arc_release.exit144 ]
  %160 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.28, ptr noundef %159) #23
  %putchar.i146 = tail call i32 @putchar(i32 10)
  %hdr.i148 = getelementptr i8, ptr %146, i64 -16
  %rc.i149 = load i64, ptr %hdr.i148, align 4
  %rc1.i150 = add i64 %rc.i149, -1
  store i64 %rc1.i150, ptr %hdr.i148, align 4
  %161 = icmp eq i64 %rc1.i150, 0
  br i1 %161, label %do_free.i151, label %bucle_arc_release.exit163

do_free.i151:                                     ; preds = %write_cstr.exit145
  %tidp.i152 = getelementptr i8, ptr %146, i64 -8
  %tid.i153 = load i32, ptr %tidp.i152, align 4
  %162 = add i32 %tid.i153, -1
  %163 = icmp ult i32 %162, 63
  br i1 %163, label %lookup_desc.i155, label %skip_dtor.i154

lookup_desc.i155:                                 ; preds = %do_free.i151
  %idx.i156 = zext nneg i32 %tid.i153 to i64
  %slot.i157 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i156
  %desc.i158 = load ptr, ptr %slot.i157, align 8
  %164 = icmp eq ptr %desc.i158, null
  br i1 %164, label %skip_dtor.i154, label %read_dtor.i159

read_dtor.i159:                                   ; preds = %lookup_desc.i155
  %dtorp.i160 = getelementptr inbounds nuw i8, ptr %desc.i158, i64 16
  %dtor.i161 = load ptr, ptr %dtorp.i160, align 8
  %165 = icmp eq ptr %dtor.i161, null
  br i1 %165, label %skip_dtor.i154, label %call_dtor.i162

call_dtor.i162:                                   ; preds = %read_dtor.i159
  tail call void %dtor.i161(ptr nonnull %146)
  br label %skip_dtor.i154

skip_dtor.i154:                                   ; preds = %call_dtor.i162, %read_dtor.i159, %lookup_desc.i155, %do_free.i151
  tail call void @bucle_pool_free(ptr %hdr.i148)
  br label %bucle_arc_release.exit163

bucle_arc_release.exit163:                        ; preds = %write_cstr.exit145, %skip_dtor.i154
  %166 = tail call dereferenceable_or_null(8) ptr @bucle_pool_malloc(i64 8)
  %167 = icmp eq ptr %166, null
  br i1 %167, label %oom.err10, label %oom.ok11

oom.err10:                                        ; preds = %bucle_arc_release.exit163
  tail call void @bucle_rt_out_of_memory(ptr nonnull @.str.lit.367)
  unreachable

oom.ok11:                                         ; preds = %bucle_arc_release.exit163
  store ptr %166, ptr @__bucle.src.1.r, align 16
  store i64 7, ptr %166, align 4
  %168 = tail call dereferenceable_or_null(8) ptr @bucle_pool_malloc(i64 8)
  %169 = icmp eq ptr %168, null
  br i1 %169, label %oom.err12, label %oom.ok13

oom.err12:                                        ; preds = %oom.ok11
  tail call void @bucle_rt_out_of_memory(ptr nonnull @.str.lit.367)
  unreachable

oom.ok13:                                         ; preds = %oom.ok11
  store ptr null, ptr %168, align 8
  store ptr %168, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 8), align 8
  %170 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.244, i64 4)
  %171 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 8), align 8
  %hdr.i164 = getelementptr i8, ptr %170, i64 -16
  %rc.i165 = load i64, ptr %hdr.i164, align 4
  %172 = add i64 %rc.i165, 1
  store i64 %172, ptr %hdr.i164, align 4
  %173 = load ptr, ptr %171, align 8
  %174 = icmp eq ptr %173, null
  br i1 %174, label %bucle_arc_release.exit182, label %do_release.i166

do_release.i166:                                  ; preds = %oom.ok13
  %hdr.i167 = getelementptr i8, ptr %173, i64 -16
  %rc.i168 = load i64, ptr %hdr.i167, align 4
  %rc1.i169 = add i64 %rc.i168, -1
  store i64 %rc1.i169, ptr %hdr.i167, align 4
  %175 = icmp eq i64 %rc1.i169, 0
  br i1 %175, label %do_free.i170, label %bucle_arc_release.exit182

do_free.i170:                                     ; preds = %do_release.i166
  %tidp.i171 = getelementptr i8, ptr %173, i64 -8
  %tid.i172 = load i32, ptr %tidp.i171, align 4
  %176 = add i32 %tid.i172, -1
  %177 = icmp ult i32 %176, 63
  br i1 %177, label %lookup_desc.i174, label %skip_dtor.i173

lookup_desc.i174:                                 ; preds = %do_free.i170
  %idx.i175 = zext nneg i32 %tid.i172 to i64
  %slot.i176 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i175
  %desc.i177 = load ptr, ptr %slot.i176, align 8
  %178 = icmp eq ptr %desc.i177, null
  br i1 %178, label %skip_dtor.i173, label %read_dtor.i178

read_dtor.i178:                                   ; preds = %lookup_desc.i174
  %dtorp.i179 = getelementptr inbounds nuw i8, ptr %desc.i177, i64 16
  %dtor.i180 = load ptr, ptr %dtorp.i179, align 8
  %179 = icmp eq ptr %dtor.i180, null
  br i1 %179, label %skip_dtor.i173, label %call_dtor.i181

call_dtor.i181:                                   ; preds = %read_dtor.i178
  tail call void %dtor.i180(ptr nonnull %173)
  br label %skip_dtor.i173

skip_dtor.i173:                                   ; preds = %call_dtor.i181, %read_dtor.i178, %lookup_desc.i174, %do_free.i170
  tail call void @bucle_pool_free(ptr %hdr.i167)
  br label %bucle_arc_release.exit182

bucle_arc_release.exit182:                        ; preds = %oom.ok13, %do_release.i166, %skip_dtor.i173
  store ptr %170, ptr %171, align 8
  %rc.i185 = load i64, ptr %hdr.i164, align 4
  %rc1.i186 = add i64 %rc.i185, -1
  store i64 %rc1.i186, ptr %hdr.i164, align 4
  %180 = icmp eq i64 %rc1.i186, 0
  br i1 %180, label %do_free.i187, label %bucle_arc_release.exit199

do_free.i187:                                     ; preds = %bucle_arc_release.exit182
  %tidp.i188 = getelementptr i8, ptr %170, i64 -8
  %tid.i189 = load i32, ptr %tidp.i188, align 4
  %181 = add i32 %tid.i189, -1
  %182 = icmp ult i32 %181, 63
  br i1 %182, label %lookup_desc.i191, label %skip_dtor.i190

lookup_desc.i191:                                 ; preds = %do_free.i187
  %idx.i192 = zext nneg i32 %tid.i189 to i64
  %slot.i193 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i192
  %desc.i194 = load ptr, ptr %slot.i193, align 8
  %183 = icmp eq ptr %desc.i194, null
  br i1 %183, label %skip_dtor.i190, label %read_dtor.i195

read_dtor.i195:                                   ; preds = %lookup_desc.i191
  %dtorp.i196 = getelementptr inbounds nuw i8, ptr %desc.i194, i64 16
  %dtor.i197 = load ptr, ptr %dtorp.i196, align 8
  %184 = icmp eq ptr %dtor.i197, null
  br i1 %184, label %skip_dtor.i190, label %call_dtor.i198

call_dtor.i198:                                   ; preds = %read_dtor.i195
  tail call void %dtor.i197(ptr nonnull %170)
  br label %skip_dtor.i190

skip_dtor.i190:                                   ; preds = %call_dtor.i198, %read_dtor.i195, %lookup_desc.i191, %do_free.i187
  tail call void @bucle_pool_free(ptr %hdr.i164)
  br label %bucle_arc_release.exit199

bucle_arc_release.exit199:                        ; preds = %bucle_arc_release.exit182, %skip_dtor.i190
  %185 = tail call dereferenceable_or_null(24) ptr @bucle_pool_malloc(i64 24)
  %186 = icmp eq ptr %185, null
  br i1 %186, label %oom.err14, label %oom.ok15

oom.err14:                                        ; preds = %bucle_arc_release.exit199
  tail call void @bucle_rt_out_of_memory(ptr nonnull @.str.lit.367)
  unreachable

oom.ok15:                                         ; preds = %bucle_arc_release.exit199
  store ptr %185, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 16), align 16
  store i64 1, ptr @__bucle.src.1.i, align 8
  br label %for.body17

for.body17:                                       ; preds = %oom.ok15, %bucle_array_index.exit
  %storemerge412 = phi i64 [ 1, %oom.ok15 ], [ %194, %bucle_array_index.exit ]
  %187 = add i64 %storemerge412, -1
  %188 = icmp ult i64 %187, 3
  br i1 %188, label %bucle_array_index.exit, label %189

189:                                              ; preds = %for.body17
  tail call fastcc void @array_index_error(i64 noundef %storemerge412, i64 noundef 1, i64 noundef 3)
  unreachable

bucle_array_index.exit:                           ; preds = %for.body17
  %190 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 16), align 16
  %191 = mul nuw nsw i64 %storemerge412, %storemerge412
  %192 = getelementptr inbounds nuw i64, ptr %190, i64 %187
  store i64 %191, ptr %192, align 4
  %193 = load i64, ptr @__bucle.src.1.i, align 8
  %194 = add i64 %193, 1
  store i64 %194, ptr @__bucle.src.1.i, align 8
  %195 = icmp slt i64 %194, 4
  br i1 %195, label %for.body17, label %for.exit19

for.exit19:                                       ; preds = %bucle_array_index.exit
  %196 = tail call dereferenceable_or_null(24) ptr @bucle_pool_malloc(i64 24)
  %197 = icmp eq ptr %196, null
  br i1 %197, label %oom.err20, label %oom.ok21

oom.err20:                                        ; preds = %for.exit19
  tail call void @bucle_rt_out_of_memory(ptr nonnull @.str.lit.367)
  unreachable

oom.ok21:                                         ; preds = %for.exit19
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(24) %196, i8 0, i64 24, i1 false)
  store ptr %196, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 24), align 8
  %198 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.284, i64 6)
  %199 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 24), align 8
  %200 = getelementptr inbounds nuw i8, ptr %199, i64 8
  %hdr.i200 = getelementptr i8, ptr %198, i64 -16
  %rc.i201 = load i64, ptr %hdr.i200, align 4
  %201 = add i64 %rc.i201, 1
  store i64 %201, ptr %hdr.i200, align 4
  %202 = load ptr, ptr %200, align 8
  %203 = icmp eq ptr %202, null
  br i1 %203, label %bucle_arc_release.exit218, label %do_release.i202

do_release.i202:                                  ; preds = %oom.ok21
  %hdr.i203 = getelementptr i8, ptr %202, i64 -16
  %rc.i204 = load i64, ptr %hdr.i203, align 4
  %rc1.i205 = add i64 %rc.i204, -1
  store i64 %rc1.i205, ptr %hdr.i203, align 4
  %204 = icmp eq i64 %rc1.i205, 0
  br i1 %204, label %do_free.i206, label %bucle_arc_release.exit218

do_free.i206:                                     ; preds = %do_release.i202
  %tidp.i207 = getelementptr i8, ptr %202, i64 -8
  %tid.i208 = load i32, ptr %tidp.i207, align 4
  %205 = add i32 %tid.i208, -1
  %206 = icmp ult i32 %205, 63
  br i1 %206, label %lookup_desc.i210, label %skip_dtor.i209

lookup_desc.i210:                                 ; preds = %do_free.i206
  %idx.i211 = zext nneg i32 %tid.i208 to i64
  %slot.i212 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i211
  %desc.i213 = load ptr, ptr %slot.i212, align 8
  %207 = icmp eq ptr %desc.i213, null
  br i1 %207, label %skip_dtor.i209, label %read_dtor.i214

read_dtor.i214:                                   ; preds = %lookup_desc.i210
  %dtorp.i215 = getelementptr inbounds nuw i8, ptr %desc.i213, i64 16
  %dtor.i216 = load ptr, ptr %dtorp.i215, align 8
  %208 = icmp eq ptr %dtor.i216, null
  br i1 %208, label %skip_dtor.i209, label %call_dtor.i217

call_dtor.i217:                                   ; preds = %read_dtor.i214
  tail call void %dtor.i216(ptr nonnull %202)
  br label %skip_dtor.i209

skip_dtor.i209:                                   ; preds = %call_dtor.i217, %read_dtor.i214, %lookup_desc.i210, %do_free.i206
  tail call void @bucle_pool_free(ptr %hdr.i203)
  br label %bucle_arc_release.exit218

bucle_arc_release.exit218:                        ; preds = %oom.ok21, %do_release.i202, %skip_dtor.i209
  store ptr %198, ptr %200, align 8
  %rc.i221 = load i64, ptr %hdr.i200, align 4
  %rc1.i222 = add i64 %rc.i221, -1
  store i64 %rc1.i222, ptr %hdr.i200, align 4
  %209 = icmp eq i64 %rc1.i222, 0
  br i1 %209, label %do_free.i223, label %bucle_arc_release.exit235

do_free.i223:                                     ; preds = %bucle_arc_release.exit218
  %tidp.i224 = getelementptr i8, ptr %198, i64 -8
  %tid.i225 = load i32, ptr %tidp.i224, align 4
  %210 = add i32 %tid.i225, -1
  %211 = icmp ult i32 %210, 63
  br i1 %211, label %lookup_desc.i227, label %skip_dtor.i226

lookup_desc.i227:                                 ; preds = %do_free.i223
  %idx.i228 = zext nneg i32 %tid.i225 to i64
  %slot.i229 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i228
  %desc.i230 = load ptr, ptr %slot.i229, align 8
  %212 = icmp eq ptr %desc.i230, null
  br i1 %212, label %skip_dtor.i226, label %read_dtor.i231

read_dtor.i231:                                   ; preds = %lookup_desc.i227
  %dtorp.i232 = getelementptr inbounds nuw i8, ptr %desc.i230, i64 16
  %dtor.i233 = load ptr, ptr %dtorp.i232, align 8
  %213 = icmp eq ptr %dtor.i233, null
  br i1 %213, label %skip_dtor.i226, label %call_dtor.i234

call_dtor.i234:                                   ; preds = %read_dtor.i231
  tail call void %dtor.i233(ptr nonnull %198)
  br label %skip_dtor.i226

skip_dtor.i226:                                   ; preds = %call_dtor.i234, %read_dtor.i231, %lookup_desc.i227, %do_free.i223
  tail call void @bucle_pool_free(ptr %hdr.i200)
  br label %bucle_arc_release.exit235

bucle_arc_release.exit235:                        ; preds = %bucle_arc_release.exit218, %skip_dtor.i226
  %214 = load ptr, ptr @__bucle.src.1.r, align 16
  %215 = load i64, ptr %214, align 4
  %216 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %215)
  %217 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.334, i64 1)
  %218 = getelementptr inbounds nuw i8, ptr %217, i64 16
  %219 = load ptr, ptr %218, align 8, !tbaa !18
  %220 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.28, ptr noundef %219) #23
  %221 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 8), align 8
  %222 = load ptr, ptr %221, align 8
  %223 = icmp eq ptr %222, null
  br i1 %223, label %write_cstr.exit236, label %224

224:                                              ; preds = %bucle_arc_release.exit235
  %225 = getelementptr inbounds nuw i8, ptr %222, i64 16
  %226 = load ptr, ptr %225, align 8, !tbaa !18
  br label %write_cstr.exit236

write_cstr.exit236:                               ; preds = %bucle_arc_release.exit235, %224
  %227 = phi ptr [ %226, %224 ], [ @kPascalEmptyStringData, %bucle_arc_release.exit235 ]
  %228 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.28, ptr noundef %227) #23
  %229 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.334, i64 1)
  %230 = getelementptr inbounds nuw i8, ptr %229, i64 16
  %231 = load ptr, ptr %230, align 8, !tbaa !18
  %232 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.28, ptr noundef %231) #23
  %233 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 16), align 16
  %234 = load i64, ptr %233, align 4
  %235 = getelementptr inbounds nuw i8, ptr %233, i64 8
  %236 = load i64, ptr %235, align 4
  %237 = add i64 %236, %234
  %238 = getelementptr inbounds nuw i8, ptr %233, i64 16
  %239 = load i64, ptr %238, align 4
  %240 = add i64 %237, %239
  %241 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %240)
  %242 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.334, i64 1)
  %243 = getelementptr inbounds nuw i8, ptr %242, i64 16
  %244 = load ptr, ptr %243, align 8, !tbaa !18
  %245 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.28, ptr noundef %244) #23
  %246 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 24), align 8
  %247 = getelementptr inbounds nuw i8, ptr %246, i64 8
  %248 = load ptr, ptr %247, align 8
  %249 = icmp eq ptr %248, null
  br i1 %249, label %write_cstr.exit237, label %250

250:                                              ; preds = %write_cstr.exit236
  %251 = getelementptr inbounds nuw i8, ptr %248, i64 16
  %252 = load ptr, ptr %251, align 8, !tbaa !18
  br label %write_cstr.exit237

write_cstr.exit237:                               ; preds = %write_cstr.exit236, %250
  %253 = phi ptr [ %252, %250 ], [ @kPascalEmptyStringData, %write_cstr.exit236 ]
  %254 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.28, ptr noundef %253) #23
  %putchar.i238 = tail call i32 @putchar(i32 10)
  %hdr.i240 = getelementptr i8, ptr %242, i64 -16
  %rc.i241 = load i64, ptr %hdr.i240, align 4
  %rc1.i242 = add i64 %rc.i241, -1
  store i64 %rc1.i242, ptr %hdr.i240, align 4
  %255 = icmp eq i64 %rc1.i242, 0
  br i1 %255, label %do_free.i243, label %bucle_arc_release.exit255

do_free.i243:                                     ; preds = %write_cstr.exit237
  %tidp.i244 = getelementptr i8, ptr %242, i64 -8
  %tid.i245 = load i32, ptr %tidp.i244, align 4
  %256 = add i32 %tid.i245, -1
  %257 = icmp ult i32 %256, 63
  br i1 %257, label %lookup_desc.i247, label %skip_dtor.i246

lookup_desc.i247:                                 ; preds = %do_free.i243
  %idx.i248 = zext nneg i32 %tid.i245 to i64
  %slot.i249 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i248
  %desc.i250 = load ptr, ptr %slot.i249, align 8
  %258 = icmp eq ptr %desc.i250, null
  br i1 %258, label %skip_dtor.i246, label %read_dtor.i251

read_dtor.i251:                                   ; preds = %lookup_desc.i247
  %dtorp.i252 = getelementptr inbounds nuw i8, ptr %desc.i250, i64 16
  %dtor.i253 = load ptr, ptr %dtorp.i252, align 8
  %259 = icmp eq ptr %dtor.i253, null
  br i1 %259, label %skip_dtor.i246, label %call_dtor.i254

call_dtor.i254:                                   ; preds = %read_dtor.i251
  tail call void %dtor.i253(ptr nonnull %242)
  br label %skip_dtor.i246

skip_dtor.i246:                                   ; preds = %call_dtor.i254, %read_dtor.i251, %lookup_desc.i247, %do_free.i243
  tail call void @bucle_pool_free(ptr %hdr.i240)
  br label %bucle_arc_release.exit255

bucle_arc_release.exit255:                        ; preds = %write_cstr.exit237, %skip_dtor.i246
  %hdr.i257 = getelementptr i8, ptr %229, i64 -16
  %rc.i258 = load i64, ptr %hdr.i257, align 4
  %rc1.i259 = add i64 %rc.i258, -1
  store i64 %rc1.i259, ptr %hdr.i257, align 4
  %260 = icmp eq i64 %rc1.i259, 0
  br i1 %260, label %do_free.i260, label %bucle_arc_release.exit272

do_free.i260:                                     ; preds = %bucle_arc_release.exit255
  %tidp.i261 = getelementptr i8, ptr %229, i64 -8
  %tid.i262 = load i32, ptr %tidp.i261, align 4
  %261 = add i32 %tid.i262, -1
  %262 = icmp ult i32 %261, 63
  br i1 %262, label %lookup_desc.i264, label %skip_dtor.i263

lookup_desc.i264:                                 ; preds = %do_free.i260
  %idx.i265 = zext nneg i32 %tid.i262 to i64
  %slot.i266 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i265
  %desc.i267 = load ptr, ptr %slot.i266, align 8
  %263 = icmp eq ptr %desc.i267, null
  br i1 %263, label %skip_dtor.i263, label %read_dtor.i268

read_dtor.i268:                                   ; preds = %lookup_desc.i264
  %dtorp.i269 = getelementptr inbounds nuw i8, ptr %desc.i267, i64 16
  %dtor.i270 = load ptr, ptr %dtorp.i269, align 8
  %264 = icmp eq ptr %dtor.i270, null
  br i1 %264, label %skip_dtor.i263, label %call_dtor.i271

call_dtor.i271:                                   ; preds = %read_dtor.i268
  tail call void %dtor.i270(ptr nonnull %229)
  br label %skip_dtor.i263

skip_dtor.i263:                                   ; preds = %call_dtor.i271, %read_dtor.i268, %lookup_desc.i264, %do_free.i260
  tail call void @bucle_pool_free(ptr %hdr.i257)
  br label %bucle_arc_release.exit272

bucle_arc_release.exit272:                        ; preds = %bucle_arc_release.exit255, %skip_dtor.i263
  %hdr.i274 = getelementptr i8, ptr %217, i64 -16
  %rc.i275 = load i64, ptr %hdr.i274, align 4
  %rc1.i276 = add i64 %rc.i275, -1
  store i64 %rc1.i276, ptr %hdr.i274, align 4
  %265 = icmp eq i64 %rc1.i276, 0
  br i1 %265, label %do_free.i277, label %bucle_arc_release.exit289

do_free.i277:                                     ; preds = %bucle_arc_release.exit272
  %tidp.i278 = getelementptr i8, ptr %217, i64 -8
  %tid.i279 = load i32, ptr %tidp.i278, align 4
  %266 = add i32 %tid.i279, -1
  %267 = icmp ult i32 %266, 63
  br i1 %267, label %lookup_desc.i281, label %skip_dtor.i280

lookup_desc.i281:                                 ; preds = %do_free.i277
  %idx.i282 = zext nneg i32 %tid.i279 to i64
  %slot.i283 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i282
  %desc.i284 = load ptr, ptr %slot.i283, align 8
  %268 = icmp eq ptr %desc.i284, null
  br i1 %268, label %skip_dtor.i280, label %read_dtor.i285

read_dtor.i285:                                   ; preds = %lookup_desc.i281
  %dtorp.i286 = getelementptr inbounds nuw i8, ptr %desc.i284, i64 16
  %dtor.i287 = load ptr, ptr %dtorp.i286, align 8
  %269 = icmp eq ptr %dtor.i287, null
  br i1 %269, label %skip_dtor.i280, label %call_dtor.i288

call_dtor.i288:                                   ; preds = %read_dtor.i285
  tail call void %dtor.i287(ptr nonnull %217)
  br label %skip_dtor.i280

skip_dtor.i280:                                   ; preds = %call_dtor.i288, %read_dtor.i285, %lookup_desc.i281, %do_free.i277
  tail call void @bucle_pool_free(ptr %hdr.i274)
  br label %bucle_arc_release.exit289

bucle_arc_release.exit289:                        ; preds = %bucle_arc_release.exit272, %skip_dtor.i280
  %270 = tail call dereferenceable_or_null(8) ptr @bucle_pool_malloc(i64 8)
  %271 = icmp eq ptr %270, null
  br i1 %271, label %oom.err22, label %oom.ok23

oom.err22:                                        ; preds = %bucle_arc_release.exit289
  tail call void @bucle_rt_out_of_memory(ptr nonnull @.str.lit.367)
  unreachable

oom.ok23:                                         ; preds = %bucle_arc_release.exit289
  store ptr %270, ptr @__bucle.src.2.pp, align 8
  %272 = tail call dereferenceable_or_null(8) ptr @bucle_pool_malloc(i64 8)
  %273 = icmp eq ptr %272, null
  br i1 %273, label %oom.err24, label %oom.ok25

oom.err24:                                        ; preds = %oom.ok23
  tail call void @bucle_rt_out_of_memory(ptr nonnull @.str.lit.367)
  unreachable

oom.ok25:                                         ; preds = %oom.ok23
  store ptr %272, ptr %270, align 8
  %274 = load ptr, ptr @__bucle.src.2.pp, align 8
  %275 = load ptr, ptr %274, align 8
  store i64 5, ptr %275, align 4
  %276 = load ptr, ptr @__bucle.src.2.pp, align 8
  %277 = load ptr, ptr %276, align 8
  %278 = load i64, ptr %277, align 4
  %279 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %278)
  %putchar.i290 = tail call i32 @putchar(i32 10)
  %280 = tail call dereferenceable_or_null(8) ptr @bucle_pool_malloc(i64 8)
  %281 = icmp eq ptr %280, null
  br i1 %281, label %oom.err26, label %oom.ok27

oom.err26:                                        ; preds = %oom.ok25
  tail call void @bucle_rt_out_of_memory(ptr nonnull @.str.lit.367)
  unreachable

oom.ok27:                                         ; preds = %oom.ok25
  store ptr %280, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.2.hs, i64 32), align 16
  store i64 9, ptr %280, align 4
  %282 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 9)
  %putchar.i291 = tail call i32 @putchar(i32 10)
  store ptr null, ptr @__bucle.src.2.hs, align 16
  %283 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.2.hs, i64 32), align 16
  tail call void @bucle_pool_free(ptr %283)
  %284 = load ptr, ptr @__bucle.src.2.pp, align 8
  %285 = load ptr, ptr %284, align 8
  tail call void @bucle_pool_free(ptr %285)
  %286 = load ptr, ptr @__bucle.src.2.pp, align 8
  tail call void @bucle_pool_free(ptr %286)
  %287 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 24), align 8
  %288 = icmp eq ptr %287, null
  br i1 %288, label %dispose.done29, label %dispose.release28

dispose.release28:                                ; preds = %oom.ok27
  %289 = getelementptr inbounds nuw i8, ptr %287, i64 8
  %290 = load ptr, ptr %289, align 8
  %291 = icmp eq ptr %290, null
  br i1 %291, label %dispose.done29, label %do_release.i292

do_release.i292:                                  ; preds = %dispose.release28
  %hdr.i293 = getelementptr i8, ptr %290, i64 -16
  %rc.i294 = load i64, ptr %hdr.i293, align 4
  %rc1.i295 = add i64 %rc.i294, -1
  store i64 %rc1.i295, ptr %hdr.i293, align 4
  %292 = icmp eq i64 %rc1.i295, 0
  br i1 %292, label %do_free.i296, label %dispose.done29

do_free.i296:                                     ; preds = %do_release.i292
  %tidp.i297 = getelementptr i8, ptr %290, i64 -8
  %tid.i298 = load i32, ptr %tidp.i297, align 4
  %293 = add i32 %tid.i298, -1
  %294 = icmp ult i32 %293, 63
  br i1 %294, label %lookup_desc.i300, label %skip_dtor.i299

lookup_desc.i300:                                 ; preds = %do_free.i296
  %idx.i301 = zext nneg i32 %tid.i298 to i64
  %slot.i302 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i301
  %desc.i303 = load ptr, ptr %slot.i302, align 8
  %295 = icmp eq ptr %desc.i303, null
  br i1 %295, label %skip_dtor.i299, label %read_dtor.i304

read_dtor.i304:                                   ; preds = %lookup_desc.i300
  %dtorp.i305 = getelementptr inbounds nuw i8, ptr %desc.i303, i64 16
  %dtor.i306 = load ptr, ptr %dtorp.i305, align 8
  %296 = icmp eq ptr %dtor.i306, null
  br i1 %296, label %skip_dtor.i299, label %call_dtor.i307

call_dtor.i307:                                   ; preds = %read_dtor.i304
  tail call void %dtor.i306(ptr nonnull %290)
  br label %skip_dtor.i299

skip_dtor.i299:                                   ; preds = %call_dtor.i307, %read_dtor.i304, %lookup_desc.i300, %do_free.i296
  tail call void @bucle_pool_free(ptr %hdr.i293)
  br label %dispose.done29

dispose.done29:                                   ; preds = %skip_dtor.i299, %do_release.i292, %dispose.release28, %oom.ok27
  tail call void @bucle_pool_free(ptr %287)
  %297 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 16), align 16
  tail call void @bucle_pool_free(ptr %297)
  %298 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 8), align 8
  %299 = icmp eq ptr %298, null
  br i1 %299, label %dispose.done31, label %dispose.release30

dispose.release30:                                ; preds = %dispose.done29
  %300 = load ptr, ptr %298, align 8
  %301 = icmp eq ptr %300, null
  br i1 %301, label %dispose.done31, label %do_release.i309

do_release.i309:                                  ; preds = %dispose.release30
  %hdr.i310 = getelementptr i8, ptr %300, i64 -16
  %rc.i311 = load i64, ptr %hdr.i310, align 4
  %rc1.i312 = add i64 %rc.i311, -1
  store i64 %rc1.i312, ptr %hdr.i310, align 4
  %302 = icmp eq i64 %rc1.i312, 0
  br i1 %302, label %do_free.i313, label %dispose.done31

do_free.i313:                                     ; preds = %do_release.i309
  %tidp.i314 = getelementptr i8, ptr %300, i64 -8
  %tid.i315 = load i32, ptr %tidp.i314, align 4
  %303 = add i32 %tid.i315, -1
  %304 = icmp ult i32 %303, 63
  br i1 %304, label %lookup_desc.i317, label %skip_dtor.i316

lookup_desc.i317:                                 ; preds = %do_free.i313
  %idx.i318 = zext nneg i32 %tid.i315 to i64
  %slot.i319 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i318
  %desc.i320 = load ptr, ptr %slot.i319, align 8
  %305 = icmp eq ptr %desc.i320, null
  br i1 %305, label %skip_dtor.i316, label %read_dtor.i321

read_dtor.i321:                                   ; preds = %lookup_desc.i317
  %dtorp.i322 = getelementptr inbounds nuw i8, ptr %desc.i320, i64 16
  %dtor.i323 = load ptr, ptr %dtorp.i322, align 8
  %306 = icmp eq ptr %dtor.i323, null
  br i1 %306, label %skip_dtor.i316, label %call_dtor.i324

call_dtor.i324:                                   ; preds = %read_dtor.i321
  tail call void %dtor.i323(ptr nonnull %300)
  br label %skip_dtor.i316

skip_dtor.i316:                                   ; preds = %call_dtor.i324, %read_dtor.i321, %lookup_desc.i317, %do_free.i313
  tail call void @bucle_pool_free(ptr %hdr.i310)
  br label %dispose.done31

dispose.done31:                                   ; preds = %skip_dtor.i316, %do_release.i309, %dispose.release30, %dispose.done29
  tail call void @bucle_pool_free(ptr %298)
  %307 = load ptr, ptr @__bucle.src.1.r, align 16
  tail call void @bucle_pool_free(ptr %307)
  %308 = load ptr, ptr @__bucle.src.1.a, align 8
  %309 = getelementptr inbounds nuw i8, ptr %308, i64 16
  %310 = load ptr, ptr %309, align 8
  %311 = icmp eq ptr %310, null
  br i1 %311, label %dispose.done33, label %dispose.release32

dispose.release32:                                ; preds = %dispose.done31
  %312 = getelementptr inbounds nuw i8, ptr %310, i64 8
  %313 = load ptr, ptr %312, align 8
  %314 = icmp eq ptr %313, null
  br i1 %314, label %dispose.done33, label %do_release.i326

do_release.i326:                                  ; preds = %dispose.release32
  %hdr.i327 = getelementptr i8, ptr %313, i64 -16
  %rc.i328 = load i64, ptr %hdr.i327, align 4
  %rc1.i329 = add i64 %rc.i328, -1
  store i64 %rc1.i329, ptr %hdr.i327, align 4
  %315 = icmp eq i64 %rc1.i329, 0
  br i1 %315, label %do_free.i330, label %dispose.done33

do_free.i330:                                     ; preds = %do_release.i326
  %tidp.i331 = getelementptr i8, ptr %313, i64 -8
  %tid.i332 = load i32, ptr %tidp.i331, align 4
  %316 = add i32 %tid.i332, -1
  %317 = icmp ult i32 %316, 63
  br i1 %317, label %lookup_desc.i334, label %skip_dtor.i333

lookup_desc.i334:                                 ; preds = %do_free.i330
  %idx.i335 = zext nneg i32 %tid.i332 to i64
  %slot.i336 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i335
  %desc.i337 = load ptr, ptr %slot.i336, align 8
  %318 = icmp eq ptr %desc.i337, null
  br i1 %318, label %skip_dtor.i333, label %read_dtor.i338

read_dtor.i338:                                   ; preds = %lookup_desc.i334
  %dtorp.i339 = getelementptr inbounds nuw i8, ptr %desc.i337, i64 16
  %dtor.i340 = load ptr, ptr %dtorp.i339, align 8
  %319 = icmp eq ptr %dtor.i340, null
  br i1 %319, label %skip_dtor.i333, label %call_dtor.i341

call_dtor.i341:                                   ; preds = %read_dtor.i338
  tail call void %dtor.i340(ptr nonnull %313)
  br label %skip_dtor.i333

skip_dtor.i333:                                   ; preds = %call_dtor.i341, %read_dtor.i338, %lookup_desc.i334, %do_free.i330
  tail call void @bucle_pool_free(ptr %hdr.i327)
  br label %dispose.done33

dispose.done33:                                   ; preds = %skip_dtor.i333, %do_release.i326, %dispose.release32, %dispose.done31
  tail call void @bucle_pool_free(ptr %310)
  %320 = load ptr, ptr @__bucle.src.1.a, align 8
  %321 = icmp eq ptr %320, null
  br i1 %321, label %dispose.done35, label %dispose.release34

dispose.release34:                                ; preds = %dispose.done33
  %322 = getelementptr inbounds nuw i8, ptr %320, i64 8
  %323 = load ptr, ptr %322, align 8
  %324 = icmp eq ptr %323, null
  br i1 %324, label %dispose.done35, label %do_release.i343

do_release.i343:                                  ; preds = %dispose.release34
  %hdr.i344 = getelementptr i8, ptr %323, i64 -16
  %rc.i345 = load i64, ptr %hdr.i344, align 4
  %rc1.i346 = add i64 %rc.i345, -1
  store i64 %rc1.i346, ptr %hdr.i344, align 4
  %325 = icmp eq i64 %rc1.i346, 0
  br i1 %325, label %do_free.i347, label %dispose.done35

do_free.i347:                                     ; preds = %do_release.i343
  %tidp.i348 = getelementptr i8, ptr %323, i64 -8
  %tid.i349 = load i32, ptr %tidp.i348, align 4
  %326 = add i32 %tid.i349, -1
  %327 = icmp ult i32 %326, 63
  br i1 %327, label %lookup_desc.i351, label %skip_dtor.i350

lookup_desc.i351:                                 ; preds = %do_free.i347
  %idx.i352 = zext nneg i32 %tid.i349 to i64
  %slot.i353 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i352
  %desc.i354 = load ptr, ptr %slot.i353, align 8
  %328 = icmp eq ptr %desc.i354, null
  br i1 %328, label %skip_dtor.i350, label %read_dtor.i355

read_dtor.i355:                                   ; preds = %lookup_desc.i351
  %dtorp.i356 = getelementptr inbounds nuw i8, ptr %desc.i354, i64 16
  %dtor.i357 = load ptr, ptr %dtorp.i356, align 8
  %329 = icmp eq ptr %dtor.i357, null
  br i1 %329, label %skip_dtor.i350, label %call_dtor.i358

call_dtor.i358:                                   ; preds = %read_dtor.i355
  tail call void %dtor.i357(ptr nonnull %323)
  br label %skip_dtor.i350

skip_dtor.i350:                                   ; preds = %call_dtor.i358, %read_dtor.i355, %lookup_desc.i351, %do_free.i347
  tail call void @bucle_pool_free(ptr %hdr.i344)
  br label %dispose.done35

dispose.done35:                                   ; preds = %skip_dtor.i350, %do_release.i343, %dispose.release34, %dispose.done33
  tail call void @bucle_pool_free(ptr %320)
  %330 = load ptr, ptr @__bucle.src.1.c, align 8
  %331 = getelementptr inbounds nuw i8, ptr %330, i64 16
  %332 = load ptr, ptr %331, align 8
  %333 = getelementptr inbounds nuw i8, ptr %332, i64 16
  %334 = load ptr, ptr %333, align 8
  %335 = icmp eq ptr %334, null
  br i1 %335, label %dispose.done37, label %dispose.release36

dispose.release36:                                ; preds = %dispose.done35
  %336 = getelementptr inbounds nuw i8, ptr %334, i64 8
  %337 = load ptr, ptr %336, align 8
  %338 = icmp eq ptr %337, null
  br i1 %338, label %dispose.done37, label %do_release.i360

do_release.i360:                                  ; preds = %dispose.release36
  %hdr.i361 = getelementptr i8, ptr %337, i64 -16
  %rc.i362 = load i64, ptr %hdr.i361, align 4
  %rc1.i363 = add i64 %rc.i362, -1
  store i64 %rc1.i363, ptr %hdr.i361, align 4
  %339 = icmp eq i64 %rc1.i363, 0
  br i1 %339, label %do_free.i364, label %dispose.done37

do_free.i364:                                     ; preds = %do_release.i360
  %tidp.i365 = getelementptr i8, ptr %337, i64 -8
  %tid.i366 = load i32, ptr %tidp.i365, align 4
  %340 = add i32 %tid.i366, -1
  %341 = icmp ult i32 %340, 63
  br i1 %341, label %lookup_desc.i368, label %skip_dtor.i367

lookup_desc.i368:                                 ; preds = %do_free.i364
  %idx.i369 = zext nneg i32 %tid.i366 to i64
  %slot.i370 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i369
  %desc.i371 = load ptr, ptr %slot.i370, align 8
  %342 = icmp eq ptr %desc.i371, null
  br i1 %342, label %skip_dtor.i367, label %read_dtor.i372

read_dtor.i372:                                   ; preds = %lookup_desc.i368
  %dtorp.i373 = getelementptr inbounds nuw i8, ptr %desc.i371, i64 16
  %dtor.i374 = load ptr, ptr %dtorp.i373, align 8
  %343 = icmp eq ptr %dtor.i374, null
  br i1 %343, label %skip_dtor.i367, label %call_dtor.i375

call_dtor.i375:                                   ; preds = %read_dtor.i372
  tail call void %dtor.i374(ptr nonnull %337)
  br label %skip_dtor.i367

skip_dtor.i367:                                   ; preds = %call_dtor.i375, %read_dtor.i372, %lookup_desc.i368, %do_free.i364
  tail call void @bucle_pool_free(ptr %hdr.i361)
  br label %dispose.done37

dispose.done37:                                   ; preds = %skip_dtor.i367, %do_release.i360, %dispose.release36, %dispose.done35
  tail call void @bucle_pool_free(ptr %334)
  %344 = load ptr, ptr @__bucle.src.1.c, align 8
  %345 = getelementptr inbounds nuw i8, ptr %344, i64 16
  %346 = load ptr, ptr %345, align 8
  %347 = icmp eq ptr %346, null
  br i1 %347, label %dispose.done39, label %dispose.release38

dispose.release38:                                ; preds = %dispose.done37
  %348 = getelementptr inbounds nuw i8, ptr %346, i64 8
  %349 = load ptr, ptr %348, align 8
  %350 = icmp eq ptr %349, null
  br i1 %350, label %dispose.done39, label %do_release.i377

do_release.i377:                                  ; preds = %dispose.release38
  %hdr.i378 = getelementptr i8, ptr %349, i64 -16
  %rc.i379 = load i64, ptr %hdr.i378, align 4
  %rc1.i380 = add i64 %rc.i379, -1
  store i64 %rc1.i380, ptr %hdr.i378, align 4
  %351 = icmp eq i64 %rc1.i380, 0
  br i1 %351, label %do_free.i381, label %dispose.done39

do_free.i381:                                     ; preds = %do_release.i377
  %tidp.i382 = getelementptr i8, ptr %349, i64 -8
  %tid.i383 = load i32, ptr %tidp.i382, align 4
  %352 = add i32 %tid.i383, -1
  %353 = icmp ult i32 %352, 63
  br i1 %353, label %lookup_desc.i385, label %skip_dtor.i384

lookup_desc.i385:                                 ; preds = %do_free.i381
  %idx.i386 = zext nneg i32 %tid.i383 to i64
  %slot.i387 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i386
  %desc.i388 = load ptr, ptr %slot.i387, align 8
  %354 = icmp eq ptr %desc.i388, null
  br i1 %354, label %skip_dtor.i384, label %read_dtor.i389

read_dtor.i389:                                   ; preds = %lookup_desc.i385
  %dtorp.i390 = getelementptr inbounds nuw i8, ptr %desc.i388, i64 16
  %dtor.i391 = load ptr, ptr %dtorp.i390, align 8
  %355 = icmp eq ptr %dtor.i391, null
  br i1 %355, label %skip_dtor.i384, label %call_dtor.i392

call_dtor.i392:                                   ; preds = %read_dtor.i389
  tail call void %dtor.i391(ptr nonnull %349)
  br label %skip_dtor.i384

skip_dtor.i384:                                   ; preds = %call_dtor.i392, %read_dtor.i389, %lookup_desc.i385, %do_free.i381
  tail call void @bucle_pool_free(ptr %hdr.i378)
  br label %dispose.done39

dispose.done39:                                   ; preds = %skip_dtor.i384, %do_release.i377, %dispose.release38, %dispose.done37
  tail call void @bucle_pool_free(ptr %346)
  %356 = load ptr, ptr @__bucle.src.1.c, align 8
  %357 = icmp eq ptr %356, null
  br i1 %357, label %dispose.done41, label %dispose.release40

dispose.release40:                                ; preds = %dispose.done39
  %358 = getelementptr inbounds nuw i8, ptr %356, i64 8
  %359 = load ptr, ptr %358, align 8
  %360 = icmp eq ptr %359, null
  br i1 %360, label %dispose.done41, label %do_release.i394

do_release.i394:                                  ; preds = %dispose.release40
  %hdr.i395 = getelementptr i8, ptr %359, i64 -16
  %rc.i396 = load i64, ptr %hdr.i395, align 4
  %rc1.i397 = add i64 %rc.i396, -1
  store i64 %rc1.i397, ptr %hdr.i395, align 4
  %361 = icmp eq i64 %rc1.i397, 0
  br i1 %361, label %do_free.i398, label %dispose.done41

do_free.i398:                                     ; preds = %do_release.i394
  %tidp.i399 = getelementptr i8, ptr %359, i64 -8
  %tid.i400 = load i32, ptr %tidp.i399, align 4
  %362 = add i32 %tid.i400, -1
  %363 = icmp ult i32 %362, 63
  br i1 %363, label %lookup_desc.i402, label %skip_dtor.i401

lookup_desc.i402:                                 ; preds = %do_free.i398
  %idx.i403 = zext nneg i32 %tid.i400 to i64
  %slot.i404 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i403
  %desc.i405 = load ptr, ptr %slot.i404, align 8
  %364 = icmp eq ptr %desc.i405, null
  br i1 %364, label %skip_dtor.i401, label %read_dtor.i406

read_dtor.i406:                                   ; preds = %lookup_desc.i402
  %dtorp.i407 = getelementptr inbounds nuw i8, ptr %desc.i405, i64 16
  %dtor.i408 = load ptr, ptr %dtorp.i407, align 8
  %365 = icmp eq ptr %dtor.i408, null
  br i1 %365, label %skip_dtor.i401, label %call_dtor.i409

call_dtor.i409:                                   ; preds = %read_dtor.i406
  tail call void %dtor.i408(ptr nonnull %359)
  br label %skip_dtor.i401

skip_dtor.i401:                                   ; preds = %call_dtor.i409, %read_dtor.i406, %lookup_desc.i402, %do_free.i398
  tail call void @bucle_pool_free(ptr %hdr.i395)
  br label %dispose.done41

dispose.done41:                                   ; preds = %skip_dtor.i401, %do_release.i394, %dispose.release40, %dispose.done39
  tail call void @bucle_pool_free(ptr %356)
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
define dso_local noundef nonnull ptr @pascal_string_from_literal(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #7 {
  %3 = load i32, ptr @kPascalStringTypeId, align 4, !tbaa !9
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
  store i32 %count.i.i, ptr @kPascalStringTypeId, align 4, !tbaa !9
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
  store i64 %24, ptr %25, align 8, !tbaa !23
  %26 = getelementptr i8, ptr %hdr.i.i, i64 40
  %27 = getelementptr i8, ptr %hdr.i.i, i64 32
  store ptr %26, ptr %27, align 8, !tbaa !18
  store i8 0, ptr %26, align 8, !tbaa !24
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %26, ptr align 1 %0, i64 %1, i1 false)
  %28 = getelementptr inbounds nuw i8, ptr %26, i64 %1
  store i8 0, ptr %28, align 1, !tbaa !24
  store i64 %1, ptr %payload.i.i, align 8, !tbaa !25
  ret ptr %payload.i.i
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #9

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
  %5 = load ptr, ptr %4, align 8, !tbaa !18
  br label %6

6:                                                ; preds = %1, %3
  %7 = phi ptr [ %5, %3 ], [ @kPascalEmptyStringData, %1 ]
  %8 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.28, ptr noundef %7) #23
  ret void
}

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #13

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #14

; Function Attrs: nofree nounwind uwtable
define dso_local range(i64 0, -1) i64 @bucle_array_index(i64 noundef %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #12 {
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
define internal fastcc void @array_index_error(i64 noundef %0, i64 noundef %1, i64 noundef %2) unnamed_addr #15 {
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.28, ptr noundef nonnull @.str.6) #23
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %0) #23
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.28, ptr noundef nonnull @.str.7.10) #23
  %7 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %1) #23
  %8 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.28, ptr noundef nonnull @.str.8) #23
  %9 = add i64 %2, %1
  %10 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %9) #23
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #24
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #15 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.28, ptr noundef nonnull @.str.13) #23
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.28, ptr noundef %0) #23
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.37)
  tail call void @exit(i32 noundef 1) #24
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #15 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.28, ptr noundef nonnull @.str.2.26) #23
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.28, ptr noundef %0) #23
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.28, ptr noundef nonnull @.str.3.16) #23
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %1) #23
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.38)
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
  %52 = tail call dereferenceable_or_null(65536) ptr @malloc(i64 noundef 65536) #25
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
  %91 = tail call ptr @malloc(i64 noundef range(i64 273, 0) %90) #25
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

; Function Attrs: nounwind allockind("free") uwtable
define dso_local void @bucle_pool_free(ptr allocptr noundef %0) local_unnamed_addr #17 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %64, label %3

3:                                                ; preds = %1
  %4 = getelementptr inbounds i8, ptr %0, i64 -8
  %5 = load i64, ptr %4, align 8, !tbaa !42
  %6 = icmp eq i64 %5, 5498700876338124098
  br i1 %6, label %8, label %7, !prof !43

7:                                                ; preds = %3
  tail call fastcc void @pool_foreign_block(ptr noundef nonnull @.str.24) #26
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
define internal fastcc void @pool_foreign_block(ptr noundef %0) unnamed_addr #18 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.28, ptr noundef nonnull @.str.2.26) #23
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.28, ptr noundef %0) #23
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.39)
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
  store i64 5498700876338124098, ptr %21, align 8, !tbaa !42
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
  %8 = load i64, ptr %7, align 8, !tbaa !42
  %9 = icmp eq i64 %8, 5498700876338124098
  br i1 %9, label %11, label %10, !prof !43

10:                                               ; preds = %6
  tail call fastcc void @pool_foreign_block(ptr noundef nonnull @.str.1.25) #26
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
  %22 = tail call ptr @realloc(ptr noundef nonnull %12, i64 noundef range(i64 17, 0) %21) #28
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
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #22

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #22

attributes #0 = { uwtable }
attributes #1 = { nofree nounwind uwtable }
attributes #2 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" }
attributes #3 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #4 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable }
attributes #5 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" }
attributes #6 = { mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #7 = { nofree nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #8 = { mustprogress nofree nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #9 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #10 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #11 = { mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #12 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #13 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #14 = { nofree noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #15 = { cold nofree noreturn nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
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

!llvm.dbg.cu = !{!0, !2, !4, !6}
!llvm.ident = !{!8}
!llvm.errno.tbaa = !{!9}
!llvm.module.flags = !{!13, !14, !15, !16, !17}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "languages/pascalli/runtime\\pascalli_string_rt.c", directory: ".")
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "src/compiler/backend/runtime/fragments\\bucle_arith_rt.c", directory: ".")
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
!23 = !{!19, !20, i64 8}
!24 = !{!11, !11, i64 0}
!25 = !{!19, !20, i64 0}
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
