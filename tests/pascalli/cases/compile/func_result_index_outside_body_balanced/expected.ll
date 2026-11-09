; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@__bucle.src.1.s = local_unnamed_addr global ptr null
@__bucle.src.1.c = local_unnamed_addr global i64 0
@__bucle.src.1.n = local_unnamed_addr global i64 0
@__bucle.src.1.i = local_unnamed_addr global i64 0
@__bucle.src.1.h = local_unnamed_addr global ptr null
@__bucle.src.1.w = local_unnamed_addr global ptr null
@.str.lit.27 = private unnamed_addr constant [4 x i8] c"ght\00", align 1
@kPascalStringTypeId = internal unnamed_addr global i32 0, align 4
@kPascalStringDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str, i64 24, ptr @pascal_string_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str = private unnamed_addr constant [7 x i8] c"string\00", align 1
@kPascalEmptyStringData = internal global [1 x i8] zeroinitializer, align 1
@.str.6 = private unnamed_addr constant [29 x i8] c"runtime error: string index \00", align 1
@.str.7 = private unnamed_addr constant [38 x i8] c" out of range for a string of length \00", align 1
@.str.5.23 = private unnamed_addr constant [13 x i8] c"array index \00", align 1
@.str.6.24 = private unnamed_addr constant [16 x i8] c" out of range [\00", align 1
@.str.7.25 = private unnamed_addr constant [3 x i8] c", \00", align 1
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
  %0 = alloca [2 x ptr], align 8
  %1 = alloca [2 x ptr], align 8
  %2 = alloca [2 x ptr], align 8
  %3 = alloca [3 x i64], align 8
  %4 = alloca [4 x i64], align 8
  %5 = alloca [2 x ptr], align 8
  %6 = alloca [2 x ptr], align 8
  %7 = load i32, ptr @kPascalStringTypeId, align 4, !tbaa !11
  %8 = icmp eq i32 %7, 0
  br i1 %8, label %9, label %pascal_strings_init.exit

9:                                                ; preds = %entry
  %count.i.i = load i32, ptr @bucle_arc_count, align 4
  %10 = icmp ugt i32 %count.i.i, 63
  br i1 %10, label %registry_full.i.i, label %bucle_arc_register_type.exit.i

registry_full.i.i:                                ; preds = %9
  %11 = sext i32 %count.i.i to i64
  tail call void @bucle_rt_extent_error(ptr nonnull @.bucle_arc_site, i64 %11)
  unreachable

bucle_arc_register_type.exit.i:                   ; preds = %9
  %idx.i.i = zext nneg i32 %count.i.i to i64
  %slot.i.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i
  store ptr @kPascalStringDesc, ptr %slot.i.i, align 8
  %12 = add nuw nsw i32 %count.i.i, 1
  store i32 %12, ptr @bucle_arc_count, align 4
  store i32 %count.i.i, ptr @kPascalStringTypeId, align 4, !tbaa !11
  br label %pascal_strings_init.exit

pascal_strings_init.exit:                         ; preds = %entry, %bucle_arc_register_type.exit.i
  store ptr @__bucle.src.4.pair, ptr @__bucle.src.1.h, align 8
  store ptr @__bucle.src.5.word3, ptr @__bucle.src.1.w, align 8
  store i64 1, ptr @__bucle.src.1.i, align 8
  %13 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %14 = getelementptr inbounds nuw i8, ptr %2, i64 8
  %15 = getelementptr inbounds nuw i8, ptr %3, i64 8
  %16 = getelementptr inbounds nuw i8, ptr %3, i64 16
  %17 = getelementptr inbounds nuw i8, ptr %5, i64 8
  %18 = getelementptr inbounds nuw i8, ptr %6, i64 8
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 8
  br label %for.body1

for.body1:                                        ; preds = %pascal_strings_init.exit, %__bucle.src.6.nested.exit
  call void @__bucle.src.4.pair(ptr nonnull %1)
  %20 = load ptr, ptr %13, align 8
  %21 = icmp eq ptr %20, null
  br i1 %21, label %bucle_arc_retain.exit, label %do_retain.i

do_retain.i:                                      ; preds = %for.body1
  %hdr.i = getelementptr i8, ptr %20, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 4
  %22 = add i64 %rc.i, 1
  store i64 %22, ptr %hdr.i, align 4
  br label %bucle_arc_retain.exit

bucle_arc_retain.exit:                            ; preds = %for.body1, %do_retain.i
  %23 = load ptr, ptr @__bucle.src.1.s, align 8
  %24 = icmp eq ptr %23, null
  br i1 %24, label %bucle_arc_release.exit, label %do_release.i

do_release.i:                                     ; preds = %bucle_arc_retain.exit
  %hdr.i3 = getelementptr i8, ptr %23, i64 -16
  %rc.i4 = load i64, ptr %hdr.i3, align 4
  %rc1.i = add i64 %rc.i4, -1
  store i64 %rc1.i, ptr %hdr.i3, align 4
  %25 = icmp eq i64 %rc1.i, 0
  br i1 %25, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %do_release.i
  %tidp.i = getelementptr i8, ptr %23, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %26 = add i32 %tid.i, -1
  %27 = icmp ult i32 %26, 63
  br i1 %27, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %28 = icmp eq ptr %desc.i, null
  br i1 %28, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %29 = icmp eq ptr %dtor.i, null
  br i1 %29, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  call void %dtor.i(ptr nonnull %23)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  call void @bucle_pool_free(ptr %hdr.i3)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %bucle_arc_retain.exit, %do_release.i, %skip_dtor.i
  store ptr %20, ptr @__bucle.src.1.s, align 8
  %30 = load ptr, ptr %1, align 8
  %31 = icmp eq ptr %30, null
  br i1 %31, label %bucle_arc_release.exit21, label %do_release.i5

do_release.i5:                                    ; preds = %bucle_arc_release.exit
  %hdr.i6 = getelementptr i8, ptr %30, i64 -16
  %rc.i7 = load i64, ptr %hdr.i6, align 4
  %rc1.i8 = add i64 %rc.i7, -1
  store i64 %rc1.i8, ptr %hdr.i6, align 4
  %32 = icmp eq i64 %rc1.i8, 0
  br i1 %32, label %do_free.i9, label %bucle_arc_release.exit21

do_free.i9:                                       ; preds = %do_release.i5
  %tidp.i10 = getelementptr i8, ptr %30, i64 -8
  %tid.i11 = load i32, ptr %tidp.i10, align 4
  %33 = add i32 %tid.i11, -1
  %34 = icmp ult i32 %33, 63
  br i1 %34, label %lookup_desc.i13, label %skip_dtor.i12

lookup_desc.i13:                                  ; preds = %do_free.i9
  %idx.i14 = zext nneg i32 %tid.i11 to i64
  %slot.i15 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i14
  %desc.i16 = load ptr, ptr %slot.i15, align 8
  %35 = icmp eq ptr %desc.i16, null
  br i1 %35, label %skip_dtor.i12, label %read_dtor.i17

read_dtor.i17:                                    ; preds = %lookup_desc.i13
  %dtorp.i18 = getelementptr inbounds nuw i8, ptr %desc.i16, i64 16
  %dtor.i19 = load ptr, ptr %dtorp.i18, align 8
  %36 = icmp eq ptr %dtor.i19, null
  br i1 %36, label %skip_dtor.i12, label %call_dtor.i20

call_dtor.i20:                                    ; preds = %read_dtor.i17
  call void %dtor.i19(ptr nonnull %30)
  br label %skip_dtor.i12

skip_dtor.i12:                                    ; preds = %call_dtor.i20, %read_dtor.i17, %lookup_desc.i13, %do_free.i9
  call void @bucle_pool_free(ptr %hdr.i6)
  br label %bucle_arc_release.exit21

bucle_arc_release.exit21:                         ; preds = %bucle_arc_release.exit, %do_release.i5, %skip_dtor.i12
  br i1 %21, label %bucle_arc_release.exit38, label %do_release.i22

do_release.i22:                                   ; preds = %bucle_arc_release.exit21
  %hdr.i23 = getelementptr i8, ptr %20, i64 -16
  %rc.i24 = load i64, ptr %hdr.i23, align 4
  %rc1.i25 = add i64 %rc.i24, -1
  store i64 %rc1.i25, ptr %hdr.i23, align 4
  %37 = icmp eq i64 %rc1.i25, 0
  br i1 %37, label %do_free.i26, label %bucle_arc_release.exit38

do_free.i26:                                      ; preds = %do_release.i22
  %tidp.i27 = getelementptr i8, ptr %20, i64 -8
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
  call void %dtor.i36(ptr nonnull %20)
  br label %skip_dtor.i29

skip_dtor.i29:                                    ; preds = %call_dtor.i37, %read_dtor.i34, %lookup_desc.i30, %do_free.i26
  call void @bucle_pool_free(ptr %hdr.i23)
  br label %bucle_arc_release.exit38

bucle_arc_release.exit38:                         ; preds = %bucle_arc_release.exit21, %do_release.i22, %skip_dtor.i29
  %42 = load ptr, ptr @__bucle.src.1.s, align 8
  %43 = icmp eq ptr %42, null
  br i1 %43, label %write_cstr.exit, label %44

44:                                               ; preds = %bucle_arc_release.exit38
  %45 = getelementptr inbounds nuw i8, ptr %42, i64 16
  %46 = load ptr, ptr %45, align 8, !tbaa !20
  br label %write_cstr.exit

write_cstr.exit:                                  ; preds = %bucle_arc_release.exit38, %44
  %47 = phi ptr [ %46, %44 ], [ @kPascalEmptyStringData, %bucle_arc_release.exit38 ]
  %48 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.47, ptr noundef %47) #28
  %49 = call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %50 = getelementptr inbounds nuw i8, ptr %49, i64 16
  %51 = load ptr, ptr %50, align 8, !tbaa !20
  store i8 32, ptr %51, align 1
  %52 = load ptr, ptr %50, align 8, !tbaa !20
  %53 = getelementptr inbounds nuw i8, ptr %52, i64 1
  store i8 0, ptr %53, align 1, !tbaa !25
  store i64 1, ptr %49, align 8, !tbaa !26
  %54 = load ptr, ptr %50, align 8, !tbaa !20
  %55 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.47, ptr noundef %54) #28
  call void @__bucle.src.4.pair(ptr nonnull %2)
  %56 = load ptr, ptr %2, align 8
  %57 = icmp eq ptr %56, null
  br i1 %57, label %bucle_arc_release.exit56.critedge, label %write_cstr.exit39

write_cstr.exit39:                                ; preds = %write_cstr.exit
  %58 = getelementptr inbounds nuw i8, ptr %56, i64 16
  %59 = load ptr, ptr %58, align 8, !tbaa !20
  %60 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.47, ptr noundef %59) #28
  %putchar.i = call i32 @putchar(i32 10)
  %hdr.i41 = getelementptr i8, ptr %56, i64 -16
  %rc.i42 = load i64, ptr %hdr.i41, align 8
  %rc1.i43 = add i64 %rc.i42, -1
  store i64 %rc1.i43, ptr %hdr.i41, align 8
  %61 = icmp eq i64 %rc1.i43, 0
  br i1 %61, label %do_free.i44, label %bucle_arc_release.exit56

do_free.i44:                                      ; preds = %write_cstr.exit39
  %tidp.i45 = getelementptr i8, ptr %56, i64 -8
  %tid.i46 = load i32, ptr %tidp.i45, align 4
  %62 = add i32 %tid.i46, -1
  %63 = icmp ult i32 %62, 63
  br i1 %63, label %lookup_desc.i48, label %skip_dtor.i47

lookup_desc.i48:                                  ; preds = %do_free.i44
  %idx.i49 = zext nneg i32 %tid.i46 to i64
  %slot.i50 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i49
  %desc.i51 = load ptr, ptr %slot.i50, align 8
  %64 = icmp eq ptr %desc.i51, null
  br i1 %64, label %skip_dtor.i47, label %read_dtor.i52

read_dtor.i52:                                    ; preds = %lookup_desc.i48
  %dtorp.i53 = getelementptr inbounds nuw i8, ptr %desc.i51, i64 16
  %dtor.i54 = load ptr, ptr %dtorp.i53, align 8
  %65 = icmp eq ptr %dtor.i54, null
  br i1 %65, label %skip_dtor.i47, label %call_dtor.i55

call_dtor.i55:                                    ; preds = %read_dtor.i52
  call void %dtor.i54(ptr nonnull %56)
  br label %skip_dtor.i47

skip_dtor.i47:                                    ; preds = %call_dtor.i55, %read_dtor.i52, %lookup_desc.i48, %do_free.i44
  call void @bucle_pool_free(ptr %hdr.i41)
  br label %bucle_arc_release.exit56

bucle_arc_release.exit56.critedge:                ; preds = %write_cstr.exit
  %66 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.47, ptr noundef nonnull @kPascalEmptyStringData) #28
  %putchar.i.c = call i32 @putchar(i32 10)
  br label %bucle_arc_release.exit56

bucle_arc_release.exit56:                         ; preds = %bucle_arc_release.exit56.critedge, %write_cstr.exit39, %skip_dtor.i47
  %67 = load ptr, ptr %14, align 8
  %68 = icmp eq ptr %67, null
  br i1 %68, label %bucle_arc_release.exit73, label %do_release.i57

do_release.i57:                                   ; preds = %bucle_arc_release.exit56
  %hdr.i58 = getelementptr i8, ptr %67, i64 -16
  %rc.i59 = load i64, ptr %hdr.i58, align 4
  %rc1.i60 = add i64 %rc.i59, -1
  store i64 %rc1.i60, ptr %hdr.i58, align 4
  %69 = icmp eq i64 %rc1.i60, 0
  br i1 %69, label %do_free.i61, label %bucle_arc_release.exit73

do_free.i61:                                      ; preds = %do_release.i57
  %tidp.i62 = getelementptr i8, ptr %67, i64 -8
  %tid.i63 = load i32, ptr %tidp.i62, align 4
  %70 = add i32 %tid.i63, -1
  %71 = icmp ult i32 %70, 63
  br i1 %71, label %lookup_desc.i65, label %skip_dtor.i64

lookup_desc.i65:                                  ; preds = %do_free.i61
  %idx.i66 = zext nneg i32 %tid.i63 to i64
  %slot.i67 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i66
  %desc.i68 = load ptr, ptr %slot.i67, align 8
  %72 = icmp eq ptr %desc.i68, null
  br i1 %72, label %skip_dtor.i64, label %read_dtor.i69

read_dtor.i69:                                    ; preds = %lookup_desc.i65
  %dtorp.i70 = getelementptr inbounds nuw i8, ptr %desc.i68, i64 16
  %dtor.i71 = load ptr, ptr %dtorp.i70, align 8
  %73 = icmp eq ptr %dtor.i71, null
  br i1 %73, label %skip_dtor.i64, label %call_dtor.i72

call_dtor.i72:                                    ; preds = %read_dtor.i69
  call void %dtor.i71(ptr nonnull %67)
  br label %skip_dtor.i64

skip_dtor.i64:                                    ; preds = %call_dtor.i72, %read_dtor.i69, %lookup_desc.i65, %do_free.i61
  call void @bucle_pool_free(ptr %hdr.i58)
  br label %bucle_arc_release.exit73

bucle_arc_release.exit73:                         ; preds = %bucle_arc_release.exit56, %do_release.i57, %skip_dtor.i64
  %hdr.i75 = getelementptr i8, ptr %49, i64 -16
  %rc.i76 = load i64, ptr %hdr.i75, align 4
  %rc1.i77 = add i64 %rc.i76, -1
  store i64 %rc1.i77, ptr %hdr.i75, align 4
  %74 = icmp eq i64 %rc1.i77, 0
  br i1 %74, label %do_free.i78, label %bucle_arc_release.exit90

do_free.i78:                                      ; preds = %bucle_arc_release.exit73
  %tidp.i79 = getelementptr i8, ptr %49, i64 -8
  %tid.i80 = load i32, ptr %tidp.i79, align 4
  %75 = add i32 %tid.i80, -1
  %76 = icmp ult i32 %75, 63
  br i1 %76, label %lookup_desc.i82, label %skip_dtor.i81

lookup_desc.i82:                                  ; preds = %do_free.i78
  %idx.i83 = zext nneg i32 %tid.i80 to i64
  %slot.i84 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i83
  %desc.i85 = load ptr, ptr %slot.i84, align 8
  %77 = icmp eq ptr %desc.i85, null
  br i1 %77, label %skip_dtor.i81, label %read_dtor.i86

read_dtor.i86:                                    ; preds = %lookup_desc.i82
  %dtorp.i87 = getelementptr inbounds nuw i8, ptr %desc.i85, i64 16
  %dtor.i88 = load ptr, ptr %dtorp.i87, align 8
  %78 = icmp eq ptr %dtor.i88, null
  br i1 %78, label %skip_dtor.i81, label %call_dtor.i89

call_dtor.i89:                                    ; preds = %read_dtor.i86
  call void %dtor.i88(ptr nonnull %49)
  br label %skip_dtor.i81

skip_dtor.i81:                                    ; preds = %call_dtor.i89, %read_dtor.i86, %lookup_desc.i82, %do_free.i78
  call void @bucle_pool_free(ptr %hdr.i75)
  br label %bucle_arc_release.exit90

bucle_arc_release.exit90:                         ; preds = %bucle_arc_release.exit73, %skip_dtor.i81
  store i64 20, ptr @__bucle.src.1.n, align 8
  %79 = call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 20)
  %80 = call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %81 = getelementptr inbounds nuw i8, ptr %80, i64 16
  %82 = load ptr, ptr %81, align 8, !tbaa !20
  store i8 32, ptr %82, align 1
  %83 = load ptr, ptr %81, align 8, !tbaa !20
  %84 = getelementptr inbounds nuw i8, ptr %83, i64 1
  store i8 0, ptr %84, align 1, !tbaa !25
  store i64 1, ptr %80, align 8, !tbaa !26
  %85 = load ptr, ptr %81, align 8, !tbaa !20
  %86 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.47, ptr noundef %85) #28
  store i64 10, ptr %3, align 8
  store i64 20, ptr %15, align 8
  store i64 30, ptr %16, align 8
  %87 = load i64, ptr @__bucle.src.1.i, align 8
  %88 = add i64 %87, -1
  %89 = icmp ult i64 %88, 3
  br i1 %89, label %bucle_array_index.exit, label %90

90:                                               ; preds = %bucle_arc_release.exit90
  call fastcc void @array_index_error(i64 noundef %87, i64 noundef 1, i64 noundef 3)
  unreachable

bucle_array_index.exit:                           ; preds = %bucle_arc_release.exit90
  %91 = getelementptr inbounds nuw i64, ptr %3, i64 %88
  %92 = load i64, ptr %91, align 8
  %93 = add i64 %92, 30
  %94 = call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %93)
  %putchar.i91 = call i32 @putchar(i32 10)
  %hdr.i93 = getelementptr i8, ptr %80, i64 -16
  %rc.i94 = load i64, ptr %hdr.i93, align 4
  %rc1.i95 = add i64 %rc.i94, -1
  store i64 %rc1.i95, ptr %hdr.i93, align 4
  %95 = icmp eq i64 %rc1.i95, 0
  br i1 %95, label %do_free.i96, label %bucle_arc_release.exit108

do_free.i96:                                      ; preds = %bucle_array_index.exit
  %tidp.i97 = getelementptr i8, ptr %80, i64 -8
  %tid.i98 = load i32, ptr %tidp.i97, align 4
  %96 = add i32 %tid.i98, -1
  %97 = icmp ult i32 %96, 63
  br i1 %97, label %lookup_desc.i100, label %skip_dtor.i99

lookup_desc.i100:                                 ; preds = %do_free.i96
  %idx.i101 = zext nneg i32 %tid.i98 to i64
  %slot.i102 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i101
  %desc.i103 = load ptr, ptr %slot.i102, align 8
  %98 = icmp eq ptr %desc.i103, null
  br i1 %98, label %skip_dtor.i99, label %read_dtor.i104

read_dtor.i104:                                   ; preds = %lookup_desc.i100
  %dtorp.i105 = getelementptr inbounds nuw i8, ptr %desc.i103, i64 16
  %dtor.i106 = load ptr, ptr %dtorp.i105, align 8
  %99 = icmp eq ptr %dtor.i106, null
  br i1 %99, label %skip_dtor.i99, label %call_dtor.i107

call_dtor.i107:                                   ; preds = %read_dtor.i104
  call void %dtor.i106(ptr nonnull %80)
  br label %skip_dtor.i99

skip_dtor.i99:                                    ; preds = %call_dtor.i107, %read_dtor.i104, %lookup_desc.i100, %do_free.i96
  call void @bucle_pool_free(ptr %hdr.i93)
  br label %bucle_arc_release.exit108

bucle_arc_release.exit108:                        ; preds = %bucle_array_index.exit, %skip_dtor.i99
  %100 = call ptr @__bucle.src.5.word3()
  %101 = load i64, ptr %100, align 8, !tbaa !26
  %102 = icmp sgt i64 %101, 1
  br i1 %102, label %bucle_string_view_index.exit, label %103

103:                                              ; preds = %bucle_arc_release.exit108
  call fastcc void @string_index_error(i64 noundef 2, i64 noundef %101)
  unreachable

bucle_string_view_index.exit:                     ; preds = %bucle_arc_release.exit108
  %104 = getelementptr inbounds nuw i8, ptr %100, i64 16
  %105 = load ptr, ptr %104, align 8, !tbaa !20
  %106 = getelementptr inbounds nuw i8, ptr %105, i64 1
  %107 = load i8, ptr %106, align 1, !tbaa !25
  %108 = zext i8 %107 to i64
  store i64 %108, ptr @__bucle.src.1.c, align 8
  %hdr.i110 = getelementptr i8, ptr %100, i64 -16
  %rc.i111 = load i64, ptr %hdr.i110, align 8
  %rc1.i112 = add i64 %rc.i111, -1
  store i64 %rc1.i112, ptr %hdr.i110, align 8
  %109 = icmp eq i64 %rc1.i112, 0
  br i1 %109, label %do_free.i113, label %bucle_arc_release.exit125

do_free.i113:                                     ; preds = %bucle_string_view_index.exit
  %tidp.i114 = getelementptr i8, ptr %100, i64 -8
  %tid.i115 = load i32, ptr %tidp.i114, align 4
  %110 = add i32 %tid.i115, -1
  %111 = icmp ult i32 %110, 63
  br i1 %111, label %lookup_desc.i117, label %skip_dtor.i116

lookup_desc.i117:                                 ; preds = %do_free.i113
  %idx.i118 = zext nneg i32 %tid.i115 to i64
  %slot.i119 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i118
  %desc.i120 = load ptr, ptr %slot.i119, align 8
  %112 = icmp eq ptr %desc.i120, null
  br i1 %112, label %skip_dtor.i116, label %read_dtor.i121

read_dtor.i121:                                   ; preds = %lookup_desc.i117
  %dtorp.i122 = getelementptr inbounds nuw i8, ptr %desc.i120, i64 16
  %dtor.i123 = load ptr, ptr %dtorp.i122, align 8
  %113 = icmp eq ptr %dtor.i123, null
  br i1 %113, label %skip_dtor.i116, label %call_dtor.i124

call_dtor.i124:                                   ; preds = %read_dtor.i121
  call void %dtor.i123(ptr nonnull %100)
  br label %skip_dtor.i116

skip_dtor.i116:                                   ; preds = %call_dtor.i124, %read_dtor.i121, %lookup_desc.i117, %do_free.i113
  call void @bucle_pool_free(ptr %hdr.i110)
  br label %bucle_arc_release.exit125

bucle_arc_release.exit125:                        ; preds = %bucle_string_view_index.exit, %skip_dtor.i116
  %114 = load i64, ptr @__bucle.src.1.c, align 8
  %115 = trunc i64 %114 to i32
  %putchar.i126 = call i32 @putchar(i32 %115)
  %116 = call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %117 = getelementptr inbounds nuw i8, ptr %116, i64 16
  %118 = load ptr, ptr %117, align 8, !tbaa !20
  store i8 32, ptr %118, align 1
  %119 = load ptr, ptr %117, align 8, !tbaa !20
  %120 = getelementptr inbounds nuw i8, ptr %119, i64 1
  store i8 0, ptr %120, align 1, !tbaa !25
  store i64 1, ptr %116, align 8, !tbaa !26
  %121 = load ptr, ptr %117, align 8, !tbaa !20
  %122 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.47, ptr noundef %121) #28
  %123 = call ptr @__bucle.src.5.word3()
  %124 = load i64, ptr @__bucle.src.1.i, align 8
  %125 = load i64, ptr %123, align 8, !tbaa !26
  %126 = add i64 %124, -1
  %127 = icmp sgt i64 %126, -1
  %128 = icmp slt i64 %126, %125
  %129 = and i1 %127, %128
  br i1 %129, label %bucle_string_view_index.exit127, label %130

130:                                              ; preds = %bucle_arc_release.exit125
  call fastcc void @string_index_error(i64 noundef %124, i64 noundef %125)
  unreachable

bucle_string_view_index.exit127:                  ; preds = %bucle_arc_release.exit125
  %131 = getelementptr inbounds nuw i8, ptr %123, i64 16
  %132 = load ptr, ptr %131, align 8, !tbaa !20
  %133 = getelementptr inbounds nuw i8, ptr %132, i64 %126
  %134 = load i8, ptr %133, align 1, !tbaa !25
  %135 = zext i8 %134 to i32
  %putchar.i128 = call i32 @putchar(i32 %135)
  %putchar.i129 = call i32 @putchar(i32 10)
  %hdr.i131 = getelementptr i8, ptr %123, i64 -16
  %rc.i132 = load i64, ptr %hdr.i131, align 8
  %rc1.i133 = add i64 %rc.i132, -1
  store i64 %rc1.i133, ptr %hdr.i131, align 8
  %136 = icmp eq i64 %rc1.i133, 0
  br i1 %136, label %do_free.i134, label %bucle_arc_release.exit146

do_free.i134:                                     ; preds = %bucle_string_view_index.exit127
  %tidp.i135 = getelementptr i8, ptr %123, i64 -8
  %tid.i136 = load i32, ptr %tidp.i135, align 4
  %137 = add i32 %tid.i136, -1
  %138 = icmp ult i32 %137, 63
  br i1 %138, label %lookup_desc.i138, label %skip_dtor.i137

lookup_desc.i138:                                 ; preds = %do_free.i134
  %idx.i139 = zext nneg i32 %tid.i136 to i64
  %slot.i140 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i139
  %desc.i141 = load ptr, ptr %slot.i140, align 8
  %139 = icmp eq ptr %desc.i141, null
  br i1 %139, label %skip_dtor.i137, label %read_dtor.i142

read_dtor.i142:                                   ; preds = %lookup_desc.i138
  %dtorp.i143 = getelementptr inbounds nuw i8, ptr %desc.i141, i64 16
  %dtor.i144 = load ptr, ptr %dtorp.i143, align 8
  %140 = icmp eq ptr %dtor.i144, null
  br i1 %140, label %skip_dtor.i137, label %call_dtor.i145

call_dtor.i145:                                   ; preds = %read_dtor.i142
  call void %dtor.i144(ptr nonnull %123)
  br label %skip_dtor.i137

skip_dtor.i137:                                   ; preds = %call_dtor.i145, %read_dtor.i142, %lookup_desc.i138, %do_free.i134
  call void @bucle_pool_free(ptr %hdr.i131)
  br label %bucle_arc_release.exit146

bucle_arc_release.exit146:                        ; preds = %bucle_string_view_index.exit127, %skip_dtor.i137
  %hdr.i148 = getelementptr i8, ptr %116, i64 -16
  %rc.i149 = load i64, ptr %hdr.i148, align 4
  %rc1.i150 = add i64 %rc.i149, -1
  store i64 %rc1.i150, ptr %hdr.i148, align 4
  %141 = icmp eq i64 %rc1.i150, 0
  br i1 %141, label %do_free.i151, label %bucle_arc_release.exit163

do_free.i151:                                     ; preds = %bucle_arc_release.exit146
  %tidp.i152 = getelementptr i8, ptr %116, i64 -8
  %tid.i153 = load i32, ptr %tidp.i152, align 4
  %142 = add i32 %tid.i153, -1
  %143 = icmp ult i32 %142, 63
  br i1 %143, label %lookup_desc.i155, label %skip_dtor.i154

lookup_desc.i155:                                 ; preds = %do_free.i151
  %idx.i156 = zext nneg i32 %tid.i153 to i64
  %slot.i157 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i156
  %desc.i158 = load ptr, ptr %slot.i157, align 8
  %144 = icmp eq ptr %desc.i158, null
  br i1 %144, label %skip_dtor.i154, label %read_dtor.i159

read_dtor.i159:                                   ; preds = %lookup_desc.i155
  %dtorp.i160 = getelementptr inbounds nuw i8, ptr %desc.i158, i64 16
  %dtor.i161 = load ptr, ptr %dtorp.i160, align 8
  %145 = icmp eq ptr %dtor.i161, null
  br i1 %145, label %skip_dtor.i154, label %call_dtor.i162

call_dtor.i162:                                   ; preds = %read_dtor.i159
  call void %dtor.i161(ptr nonnull %116)
  br label %skip_dtor.i154

skip_dtor.i154:                                   ; preds = %call_dtor.i162, %read_dtor.i159, %lookup_desc.i155, %do_free.i151
  call void @bucle_pool_free(ptr %hdr.i148)
  br label %bucle_arc_release.exit163

bucle_arc_release.exit163:                        ; preds = %bucle_arc_release.exit146, %skip_dtor.i154
  %146 = call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 3)
  %147 = call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %148 = getelementptr inbounds nuw i8, ptr %147, i64 16
  %149 = load ptr, ptr %148, align 8, !tbaa !20
  store i8 32, ptr %149, align 1
  %150 = load ptr, ptr %148, align 8, !tbaa !20
  %151 = getelementptr inbounds nuw i8, ptr %150, i64 1
  store i8 0, ptr %151, align 1, !tbaa !25
  store i64 1, ptr %147, align 8, !tbaa !26
  %152 = load ptr, ptr %148, align 8, !tbaa !20
  %153 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.47, ptr noundef %152) #28
  store <4 x i64> <i64 1, i64 2, i64 3, i64 4>, ptr %4, align 8
  %154 = load i64, ptr @__bucle.src.1.i, align 8
  %155 = srem i64 %154, 2
  %156 = icmp sgt i64 %155, -1
  br i1 %156, label %bucle_array_index.exit164, label %157

157:                                              ; preds = %bucle_arc_release.exit163
  call fastcc void @array_index_error(i64 noundef 0, i64 noundef 1, i64 noundef 2)
  unreachable

bucle_array_index.exit164:                        ; preds = %bucle_arc_release.exit163
  %.idx = shl nuw nsw i64 %155, 4
  %158 = getelementptr inbounds nuw i8, ptr %4, i64 %.idx
  %159 = getelementptr inbounds nuw i8, ptr %158, i64 8
  %160 = load i64, ptr %159, align 8
  %161 = call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %160)
  %putchar.i165 = call i32 @putchar(i32 10)
  %hdr.i167 = getelementptr i8, ptr %147, i64 -16
  %rc.i168 = load i64, ptr %hdr.i167, align 4
  %rc1.i169 = add i64 %rc.i168, -1
  store i64 %rc1.i169, ptr %hdr.i167, align 4
  %162 = icmp eq i64 %rc1.i169, 0
  br i1 %162, label %do_free.i170, label %bucle_arc_release.exit182

do_free.i170:                                     ; preds = %bucle_array_index.exit164
  %tidp.i171 = getelementptr i8, ptr %147, i64 -8
  %tid.i172 = load i32, ptr %tidp.i171, align 4
  %163 = add i32 %tid.i172, -1
  %164 = icmp ult i32 %163, 63
  br i1 %164, label %lookup_desc.i174, label %skip_dtor.i173

lookup_desc.i174:                                 ; preds = %do_free.i170
  %idx.i175 = zext nneg i32 %tid.i172 to i64
  %slot.i176 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i175
  %desc.i177 = load ptr, ptr %slot.i176, align 8
  %165 = icmp eq ptr %desc.i177, null
  br i1 %165, label %skip_dtor.i173, label %read_dtor.i178

read_dtor.i178:                                   ; preds = %lookup_desc.i174
  %dtorp.i179 = getelementptr inbounds nuw i8, ptr %desc.i177, i64 16
  %dtor.i180 = load ptr, ptr %dtorp.i179, align 8
  %166 = icmp eq ptr %dtor.i180, null
  br i1 %166, label %skip_dtor.i173, label %call_dtor.i181

call_dtor.i181:                                   ; preds = %read_dtor.i178
  call void %dtor.i180(ptr nonnull %147)
  br label %skip_dtor.i173

skip_dtor.i173:                                   ; preds = %call_dtor.i181, %read_dtor.i178, %lookup_desc.i174, %do_free.i170
  call void @bucle_pool_free(ptr %hdr.i167)
  br label %bucle_arc_release.exit182

bucle_arc_release.exit182:                        ; preds = %bucle_array_index.exit164, %skip_dtor.i173
  %167 = load ptr, ptr @__bucle.src.1.h, align 8
  call void %167(ptr nonnull %5)
  %168 = load ptr, ptr %5, align 8
  %169 = icmp eq ptr %168, null
  br i1 %169, label %bucle_arc_retain.exit186, label %do_retain.i183

do_retain.i183:                                   ; preds = %bucle_arc_release.exit182
  %hdr.i184 = getelementptr i8, ptr %168, i64 -16
  %rc.i185 = load i64, ptr %hdr.i184, align 4
  %170 = add i64 %rc.i185, 1
  store i64 %170, ptr %hdr.i184, align 4
  br label %bucle_arc_retain.exit186

bucle_arc_retain.exit186:                         ; preds = %bucle_arc_release.exit182, %do_retain.i183
  %171 = load ptr, ptr @__bucle.src.1.s, align 8
  %172 = icmp eq ptr %171, null
  br i1 %172, label %bucle_arc_release.exit203, label %do_release.i187

do_release.i187:                                  ; preds = %bucle_arc_retain.exit186
  %hdr.i188 = getelementptr i8, ptr %171, i64 -16
  %rc.i189 = load i64, ptr %hdr.i188, align 4
  %rc1.i190 = add i64 %rc.i189, -1
  store i64 %rc1.i190, ptr %hdr.i188, align 4
  %173 = icmp eq i64 %rc1.i190, 0
  br i1 %173, label %do_free.i191, label %bucle_arc_release.exit203

do_free.i191:                                     ; preds = %do_release.i187
  %tidp.i192 = getelementptr i8, ptr %171, i64 -8
  %tid.i193 = load i32, ptr %tidp.i192, align 4
  %174 = add i32 %tid.i193, -1
  %175 = icmp ult i32 %174, 63
  br i1 %175, label %lookup_desc.i195, label %skip_dtor.i194

lookup_desc.i195:                                 ; preds = %do_free.i191
  %idx.i196 = zext nneg i32 %tid.i193 to i64
  %slot.i197 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i196
  %desc.i198 = load ptr, ptr %slot.i197, align 8
  %176 = icmp eq ptr %desc.i198, null
  br i1 %176, label %skip_dtor.i194, label %read_dtor.i199

read_dtor.i199:                                   ; preds = %lookup_desc.i195
  %dtorp.i200 = getelementptr inbounds nuw i8, ptr %desc.i198, i64 16
  %dtor.i201 = load ptr, ptr %dtorp.i200, align 8
  %177 = icmp eq ptr %dtor.i201, null
  br i1 %177, label %skip_dtor.i194, label %call_dtor.i202

call_dtor.i202:                                   ; preds = %read_dtor.i199
  call void %dtor.i201(ptr nonnull %171)
  br label %skip_dtor.i194

skip_dtor.i194:                                   ; preds = %call_dtor.i202, %read_dtor.i199, %lookup_desc.i195, %do_free.i191
  call void @bucle_pool_free(ptr %hdr.i188)
  br label %bucle_arc_release.exit203

bucle_arc_release.exit203:                        ; preds = %bucle_arc_retain.exit186, %do_release.i187, %skip_dtor.i194
  store ptr %168, ptr @__bucle.src.1.s, align 8
  %178 = load ptr, ptr %5, align 8
  %179 = icmp eq ptr %178, null
  br i1 %179, label %bucle_arc_release.exit220, label %do_release.i204

do_release.i204:                                  ; preds = %bucle_arc_release.exit203
  %hdr.i205 = getelementptr i8, ptr %178, i64 -16
  %rc.i206 = load i64, ptr %hdr.i205, align 4
  %rc1.i207 = add i64 %rc.i206, -1
  store i64 %rc1.i207, ptr %hdr.i205, align 4
  %180 = icmp eq i64 %rc1.i207, 0
  br i1 %180, label %do_free.i208, label %bucle_arc_release.exit220

do_free.i208:                                     ; preds = %do_release.i204
  %tidp.i209 = getelementptr i8, ptr %178, i64 -8
  %tid.i210 = load i32, ptr %tidp.i209, align 4
  %181 = add i32 %tid.i210, -1
  %182 = icmp ult i32 %181, 63
  br i1 %182, label %lookup_desc.i212, label %skip_dtor.i211

lookup_desc.i212:                                 ; preds = %do_free.i208
  %idx.i213 = zext nneg i32 %tid.i210 to i64
  %slot.i214 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i213
  %desc.i215 = load ptr, ptr %slot.i214, align 8
  %183 = icmp eq ptr %desc.i215, null
  br i1 %183, label %skip_dtor.i211, label %read_dtor.i216

read_dtor.i216:                                   ; preds = %lookup_desc.i212
  %dtorp.i217 = getelementptr inbounds nuw i8, ptr %desc.i215, i64 16
  %dtor.i218 = load ptr, ptr %dtorp.i217, align 8
  %184 = icmp eq ptr %dtor.i218, null
  br i1 %184, label %skip_dtor.i211, label %call_dtor.i219

call_dtor.i219:                                   ; preds = %read_dtor.i216
  call void %dtor.i218(ptr nonnull %178)
  br label %skip_dtor.i211

skip_dtor.i211:                                   ; preds = %call_dtor.i219, %read_dtor.i216, %lookup_desc.i212, %do_free.i208
  call void @bucle_pool_free(ptr %hdr.i205)
  br label %bucle_arc_release.exit220

bucle_arc_release.exit220:                        ; preds = %bucle_arc_release.exit203, %do_release.i204, %skip_dtor.i211
  %185 = load ptr, ptr %17, align 8
  %186 = icmp eq ptr %185, null
  br i1 %186, label %bucle_arc_release.exit237, label %do_release.i221

do_release.i221:                                  ; preds = %bucle_arc_release.exit220
  %hdr.i222 = getelementptr i8, ptr %185, i64 -16
  %rc.i223 = load i64, ptr %hdr.i222, align 4
  %rc1.i224 = add i64 %rc.i223, -1
  store i64 %rc1.i224, ptr %hdr.i222, align 4
  %187 = icmp eq i64 %rc1.i224, 0
  br i1 %187, label %do_free.i225, label %bucle_arc_release.exit237

do_free.i225:                                     ; preds = %do_release.i221
  %tidp.i226 = getelementptr i8, ptr %185, i64 -8
  %tid.i227 = load i32, ptr %tidp.i226, align 4
  %188 = add i32 %tid.i227, -1
  %189 = icmp ult i32 %188, 63
  br i1 %189, label %lookup_desc.i229, label %skip_dtor.i228

lookup_desc.i229:                                 ; preds = %do_free.i225
  %idx.i230 = zext nneg i32 %tid.i227 to i64
  %slot.i231 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i230
  %desc.i232 = load ptr, ptr %slot.i231, align 8
  %190 = icmp eq ptr %desc.i232, null
  br i1 %190, label %skip_dtor.i228, label %read_dtor.i233

read_dtor.i233:                                   ; preds = %lookup_desc.i229
  %dtorp.i234 = getelementptr inbounds nuw i8, ptr %desc.i232, i64 16
  %dtor.i235 = load ptr, ptr %dtorp.i234, align 8
  %191 = icmp eq ptr %dtor.i235, null
  br i1 %191, label %skip_dtor.i228, label %call_dtor.i236

call_dtor.i236:                                   ; preds = %read_dtor.i233
  call void %dtor.i235(ptr nonnull %185)
  br label %skip_dtor.i228

skip_dtor.i228:                                   ; preds = %call_dtor.i236, %read_dtor.i233, %lookup_desc.i229, %do_free.i225
  call void @bucle_pool_free(ptr %hdr.i222)
  br label %bucle_arc_release.exit237

bucle_arc_release.exit237:                        ; preds = %bucle_arc_release.exit220, %do_release.i221, %skip_dtor.i228
  %192 = load ptr, ptr @__bucle.src.1.s, align 8
  %193 = icmp eq ptr %192, null
  br i1 %193, label %write_cstr.exit238, label %194

194:                                              ; preds = %bucle_arc_release.exit237
  %195 = getelementptr inbounds nuw i8, ptr %192, i64 16
  %196 = load ptr, ptr %195, align 8, !tbaa !20
  br label %write_cstr.exit238

write_cstr.exit238:                               ; preds = %bucle_arc_release.exit237, %194
  %197 = phi ptr [ %196, %194 ], [ @kPascalEmptyStringData, %bucle_arc_release.exit237 ]
  %198 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.47, ptr noundef %197) #28
  %199 = call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %200 = getelementptr inbounds nuw i8, ptr %199, i64 16
  %201 = load ptr, ptr %200, align 8, !tbaa !20
  store i8 32, ptr %201, align 1
  %202 = load ptr, ptr %200, align 8, !tbaa !20
  %203 = getelementptr inbounds nuw i8, ptr %202, i64 1
  store i8 0, ptr %203, align 1, !tbaa !25
  store i64 1, ptr %199, align 8, !tbaa !26
  %204 = load ptr, ptr %200, align 8, !tbaa !20
  %205 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.47, ptr noundef %204) #28
  %206 = load ptr, ptr @__bucle.src.1.h, align 8
  call void %206(ptr nonnull %6)
  %207 = load ptr, ptr %18, align 8
  %208 = icmp eq ptr %207, null
  br i1 %208, label %write_cstr.exit239, label %209

209:                                              ; preds = %write_cstr.exit238
  %210 = getelementptr inbounds nuw i8, ptr %207, i64 16
  %211 = load ptr, ptr %210, align 8, !tbaa !20
  br label %write_cstr.exit239

write_cstr.exit239:                               ; preds = %write_cstr.exit238, %209
  %212 = phi ptr [ %211, %209 ], [ @kPascalEmptyStringData, %write_cstr.exit238 ]
  %213 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.47, ptr noundef %212) #28
  %214 = call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %215 = getelementptr inbounds nuw i8, ptr %214, i64 16
  %216 = load ptr, ptr %215, align 8, !tbaa !20
  store i8 32, ptr %216, align 1
  %217 = load ptr, ptr %215, align 8, !tbaa !20
  %218 = getelementptr inbounds nuw i8, ptr %217, i64 1
  store i8 0, ptr %218, align 1, !tbaa !25
  store i64 1, ptr %214, align 8, !tbaa !26
  %219 = load ptr, ptr %215, align 8, !tbaa !20
  %220 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.47, ptr noundef %219) #28
  %221 = load ptr, ptr @__bucle.src.1.w, align 8
  %222 = call ptr %221()
  %223 = icmp eq ptr %222, null
  br i1 %223, label %bucle_string_arc_length.exit.thread, label %bucle_string_arc_length.exit

bucle_string_arc_length.exit:                     ; preds = %write_cstr.exit239
  %224 = load i64, ptr %222, align 8, !tbaa !26
  %225 = icmp sgt i64 %224, 2
  br i1 %225, label %bucle_string_view_index.exit240, label %bucle_string_arc_length.exit.thread

bucle_string_arc_length.exit.thread:              ; preds = %write_cstr.exit239, %bucle_string_arc_length.exit
  %226 = phi i64 [ %224, %bucle_string_arc_length.exit ], [ 0, %write_cstr.exit239 ]
  call fastcc void @string_index_error(i64 noundef 3, i64 noundef %226)
  unreachable

bucle_string_view_index.exit240:                  ; preds = %bucle_string_arc_length.exit
  %227 = getelementptr inbounds nuw i8, ptr %222, i64 16
  %228 = load ptr, ptr %227, align 8, !tbaa !20
  %229 = getelementptr inbounds nuw i8, ptr %228, i64 2
  %230 = load i8, ptr %229, align 1, !tbaa !25
  %231 = zext i8 %230 to i32
  %putchar.i241 = call i32 @putchar(i32 %231)
  %232 = call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %233 = getelementptr inbounds nuw i8, ptr %232, i64 16
  %234 = load ptr, ptr %233, align 8, !tbaa !20
  store i8 32, ptr %234, align 1
  %235 = load ptr, ptr %233, align 8, !tbaa !20
  %236 = getelementptr inbounds nuw i8, ptr %235, i64 1
  store i8 0, ptr %236, align 1, !tbaa !25
  store i64 1, ptr %232, align 8, !tbaa !26
  %237 = load ptr, ptr %233, align 8, !tbaa !20
  %238 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.47, ptr noundef %237) #28
  %239 = call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 15)
  %putchar.i242 = call i32 @putchar(i32 10)
  %240 = load ptr, ptr %6, align 8
  %241 = icmp eq ptr %240, null
  br i1 %241, label %bucle_arc_release.exit259, label %do_release.i243

do_release.i243:                                  ; preds = %bucle_string_view_index.exit240
  %hdr.i244 = getelementptr i8, ptr %240, i64 -16
  %rc.i245 = load i64, ptr %hdr.i244, align 4
  %rc1.i246 = add i64 %rc.i245, -1
  store i64 %rc1.i246, ptr %hdr.i244, align 4
  %242 = icmp eq i64 %rc1.i246, 0
  br i1 %242, label %do_free.i247, label %bucle_arc_release.exit259

do_free.i247:                                     ; preds = %do_release.i243
  %tidp.i248 = getelementptr i8, ptr %240, i64 -8
  %tid.i249 = load i32, ptr %tidp.i248, align 4
  %243 = add i32 %tid.i249, -1
  %244 = icmp ult i32 %243, 63
  br i1 %244, label %lookup_desc.i251, label %skip_dtor.i250

lookup_desc.i251:                                 ; preds = %do_free.i247
  %idx.i252 = zext nneg i32 %tid.i249 to i64
  %slot.i253 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i252
  %desc.i254 = load ptr, ptr %slot.i253, align 8
  %245 = icmp eq ptr %desc.i254, null
  br i1 %245, label %skip_dtor.i250, label %read_dtor.i255

read_dtor.i255:                                   ; preds = %lookup_desc.i251
  %dtorp.i256 = getelementptr inbounds nuw i8, ptr %desc.i254, i64 16
  %dtor.i257 = load ptr, ptr %dtorp.i256, align 8
  %246 = icmp eq ptr %dtor.i257, null
  br i1 %246, label %skip_dtor.i250, label %call_dtor.i258

call_dtor.i258:                                   ; preds = %read_dtor.i255
  call void %dtor.i257(ptr nonnull %240)
  br label %skip_dtor.i250

skip_dtor.i250:                                   ; preds = %call_dtor.i258, %read_dtor.i255, %lookup_desc.i251, %do_free.i247
  call void @bucle_pool_free(ptr %hdr.i244)
  br label %bucle_arc_release.exit259

bucle_arc_release.exit259:                        ; preds = %bucle_string_view_index.exit240, %do_release.i243, %skip_dtor.i250
  %247 = load ptr, ptr %18, align 8
  %248 = icmp eq ptr %247, null
  br i1 %248, label %bucle_arc_release.exit276, label %do_release.i260

do_release.i260:                                  ; preds = %bucle_arc_release.exit259
  %hdr.i261 = getelementptr i8, ptr %247, i64 -16
  %rc.i262 = load i64, ptr %hdr.i261, align 4
  %rc1.i263 = add i64 %rc.i262, -1
  store i64 %rc1.i263, ptr %hdr.i261, align 4
  %249 = icmp eq i64 %rc1.i263, 0
  br i1 %249, label %do_free.i264, label %bucle_arc_release.exit276

do_free.i264:                                     ; preds = %do_release.i260
  %tidp.i265 = getelementptr i8, ptr %247, i64 -8
  %tid.i266 = load i32, ptr %tidp.i265, align 4
  %250 = add i32 %tid.i266, -1
  %251 = icmp ult i32 %250, 63
  br i1 %251, label %lookup_desc.i268, label %skip_dtor.i267

lookup_desc.i268:                                 ; preds = %do_free.i264
  %idx.i269 = zext nneg i32 %tid.i266 to i64
  %slot.i270 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i269
  %desc.i271 = load ptr, ptr %slot.i270, align 8
  %252 = icmp eq ptr %desc.i271, null
  br i1 %252, label %skip_dtor.i267, label %read_dtor.i272

read_dtor.i272:                                   ; preds = %lookup_desc.i268
  %dtorp.i273 = getelementptr inbounds nuw i8, ptr %desc.i271, i64 16
  %dtor.i274 = load ptr, ptr %dtorp.i273, align 8
  %253 = icmp eq ptr %dtor.i274, null
  br i1 %253, label %skip_dtor.i267, label %call_dtor.i275

call_dtor.i275:                                   ; preds = %read_dtor.i272
  call void %dtor.i274(ptr nonnull %247)
  br label %skip_dtor.i267

skip_dtor.i267:                                   ; preds = %call_dtor.i275, %read_dtor.i272, %lookup_desc.i268, %do_free.i264
  call void @bucle_pool_free(ptr %hdr.i261)
  br label %bucle_arc_release.exit276

bucle_arc_release.exit276:                        ; preds = %bucle_arc_release.exit259, %do_release.i260, %skip_dtor.i267
  %hdr.i278 = getelementptr i8, ptr %232, i64 -16
  %rc.i279 = load i64, ptr %hdr.i278, align 4
  %rc1.i280 = add i64 %rc.i279, -1
  store i64 %rc1.i280, ptr %hdr.i278, align 4
  %254 = icmp eq i64 %rc1.i280, 0
  br i1 %254, label %do_free.i281, label %do_release.i294

do_free.i281:                                     ; preds = %bucle_arc_release.exit276
  %tidp.i282 = getelementptr i8, ptr %232, i64 -8
  %tid.i283 = load i32, ptr %tidp.i282, align 4
  %255 = add i32 %tid.i283, -1
  %256 = icmp ult i32 %255, 63
  br i1 %256, label %lookup_desc.i285, label %skip_dtor.i284

lookup_desc.i285:                                 ; preds = %do_free.i281
  %idx.i286 = zext nneg i32 %tid.i283 to i64
  %slot.i287 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i286
  %desc.i288 = load ptr, ptr %slot.i287, align 8
  %257 = icmp eq ptr %desc.i288, null
  br i1 %257, label %skip_dtor.i284, label %read_dtor.i289

read_dtor.i289:                                   ; preds = %lookup_desc.i285
  %dtorp.i290 = getelementptr inbounds nuw i8, ptr %desc.i288, i64 16
  %dtor.i291 = load ptr, ptr %dtorp.i290, align 8
  %258 = icmp eq ptr %dtor.i291, null
  br i1 %258, label %skip_dtor.i284, label %call_dtor.i292

call_dtor.i292:                                   ; preds = %read_dtor.i289
  call void %dtor.i291(ptr nonnull %232)
  br label %skip_dtor.i284

skip_dtor.i284:                                   ; preds = %call_dtor.i292, %read_dtor.i289, %lookup_desc.i285, %do_free.i281
  call void @bucle_pool_free(ptr %hdr.i278)
  br label %do_release.i294

do_release.i294:                                  ; preds = %skip_dtor.i284, %bucle_arc_release.exit276
  %hdr.i295 = getelementptr i8, ptr %222, i64 -16
  %rc.i296 = load i64, ptr %hdr.i295, align 4
  %rc1.i297 = add i64 %rc.i296, -1
  store i64 %rc1.i297, ptr %hdr.i295, align 4
  %259 = icmp eq i64 %rc1.i297, 0
  br i1 %259, label %do_free.i298, label %bucle_arc_release.exit310

do_free.i298:                                     ; preds = %do_release.i294
  %tidp.i299 = getelementptr i8, ptr %222, i64 -8
  %tid.i300 = load i32, ptr %tidp.i299, align 4
  %260 = add i32 %tid.i300, -1
  %261 = icmp ult i32 %260, 63
  br i1 %261, label %lookup_desc.i302, label %skip_dtor.i301

lookup_desc.i302:                                 ; preds = %do_free.i298
  %idx.i303 = zext nneg i32 %tid.i300 to i64
  %slot.i304 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i303
  %desc.i305 = load ptr, ptr %slot.i304, align 8
  %262 = icmp eq ptr %desc.i305, null
  br i1 %262, label %skip_dtor.i301, label %read_dtor.i306

read_dtor.i306:                                   ; preds = %lookup_desc.i302
  %dtorp.i307 = getelementptr inbounds nuw i8, ptr %desc.i305, i64 16
  %dtor.i308 = load ptr, ptr %dtorp.i307, align 8
  %263 = icmp eq ptr %dtor.i308, null
  br i1 %263, label %skip_dtor.i301, label %call_dtor.i309

call_dtor.i309:                                   ; preds = %read_dtor.i306
  call void %dtor.i308(ptr nonnull %222)
  br label %skip_dtor.i301

skip_dtor.i301:                                   ; preds = %call_dtor.i309, %read_dtor.i306, %lookup_desc.i302, %do_free.i298
  call void @bucle_pool_free(ptr %hdr.i295)
  br label %bucle_arc_release.exit310

bucle_arc_release.exit310:                        ; preds = %do_release.i294, %skip_dtor.i301
  %hdr.i312 = getelementptr i8, ptr %214, i64 -16
  %rc.i313 = load i64, ptr %hdr.i312, align 4
  %rc1.i314 = add i64 %rc.i313, -1
  store i64 %rc1.i314, ptr %hdr.i312, align 4
  %264 = icmp eq i64 %rc1.i314, 0
  br i1 %264, label %do_free.i315, label %bucle_arc_release.exit327

do_free.i315:                                     ; preds = %bucle_arc_release.exit310
  %tidp.i316 = getelementptr i8, ptr %214, i64 -8
  %tid.i317 = load i32, ptr %tidp.i316, align 4
  %265 = add i32 %tid.i317, -1
  %266 = icmp ult i32 %265, 63
  br i1 %266, label %lookup_desc.i319, label %skip_dtor.i318

lookup_desc.i319:                                 ; preds = %do_free.i315
  %idx.i320 = zext nneg i32 %tid.i317 to i64
  %slot.i321 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i320
  %desc.i322 = load ptr, ptr %slot.i321, align 8
  %267 = icmp eq ptr %desc.i322, null
  br i1 %267, label %skip_dtor.i318, label %read_dtor.i323

read_dtor.i323:                                   ; preds = %lookup_desc.i319
  %dtorp.i324 = getelementptr inbounds nuw i8, ptr %desc.i322, i64 16
  %dtor.i325 = load ptr, ptr %dtorp.i324, align 8
  %268 = icmp eq ptr %dtor.i325, null
  br i1 %268, label %skip_dtor.i318, label %call_dtor.i326

call_dtor.i326:                                   ; preds = %read_dtor.i323
  call void %dtor.i325(ptr nonnull %214)
  br label %skip_dtor.i318

skip_dtor.i318:                                   ; preds = %call_dtor.i326, %read_dtor.i323, %lookup_desc.i319, %do_free.i315
  call void @bucle_pool_free(ptr %hdr.i312)
  br label %bucle_arc_release.exit327

bucle_arc_release.exit327:                        ; preds = %bucle_arc_release.exit310, %skip_dtor.i318
  %hdr.i329 = getelementptr i8, ptr %199, i64 -16
  %rc.i330 = load i64, ptr %hdr.i329, align 4
  %rc1.i331 = add i64 %rc.i330, -1
  store i64 %rc1.i331, ptr %hdr.i329, align 4
  %269 = icmp eq i64 %rc1.i331, 0
  br i1 %269, label %do_free.i332, label %bucle_arc_release.exit344

do_free.i332:                                     ; preds = %bucle_arc_release.exit327
  %tidp.i333 = getelementptr i8, ptr %199, i64 -8
  %tid.i334 = load i32, ptr %tidp.i333, align 4
  %270 = add i32 %tid.i334, -1
  %271 = icmp ult i32 %270, 63
  br i1 %271, label %lookup_desc.i336, label %skip_dtor.i335

lookup_desc.i336:                                 ; preds = %do_free.i332
  %idx.i337 = zext nneg i32 %tid.i334 to i64
  %slot.i338 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i337
  %desc.i339 = load ptr, ptr %slot.i338, align 8
  %272 = icmp eq ptr %desc.i339, null
  br i1 %272, label %skip_dtor.i335, label %read_dtor.i340

read_dtor.i340:                                   ; preds = %lookup_desc.i336
  %dtorp.i341 = getelementptr inbounds nuw i8, ptr %desc.i339, i64 16
  %dtor.i342 = load ptr, ptr %dtorp.i341, align 8
  %273 = icmp eq ptr %dtor.i342, null
  br i1 %273, label %skip_dtor.i335, label %call_dtor.i343

call_dtor.i343:                                   ; preds = %read_dtor.i340
  call void %dtor.i342(ptr nonnull %199)
  br label %skip_dtor.i335

skip_dtor.i335:                                   ; preds = %call_dtor.i343, %read_dtor.i340, %lookup_desc.i336, %do_free.i332
  call void @bucle_pool_free(ptr %hdr.i329)
  br label %bucle_arc_release.exit344

bucle_arc_release.exit344:                        ; preds = %bucle_arc_release.exit327, %skip_dtor.i335
  call void @llvm.lifetime.start.p0(ptr nonnull %0)
  call void @__bucle.src.4.pair(ptr nonnull %0)
  %274 = load ptr, ptr %0, align 8
  %275 = icmp eq ptr %274, null
  br i1 %275, label %write_cstr.exit.i, label %276

276:                                              ; preds = %bucle_arc_release.exit344
  %277 = getelementptr inbounds nuw i8, ptr %274, i64 16
  %278 = load ptr, ptr %277, align 8, !tbaa !20
  br label %write_cstr.exit.i

write_cstr.exit.i:                                ; preds = %276, %bucle_arc_release.exit344
  %279 = phi ptr [ %278, %276 ], [ @kPascalEmptyStringData, %bucle_arc_release.exit344 ]
  %280 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.47, ptr noundef %279) #28
  %281 = call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %282 = getelementptr inbounds nuw i8, ptr %281, i64 16
  %283 = load ptr, ptr %282, align 8, !tbaa !20
  store i8 32, ptr %283, align 1
  %284 = load ptr, ptr %282, align 8, !tbaa !20
  %285 = getelementptr inbounds nuw i8, ptr %284, i64 1
  store i8 0, ptr %285, align 1, !tbaa !25
  store i64 1, ptr %281, align 8, !tbaa !26
  %286 = load ptr, ptr %282, align 8, !tbaa !20
  %287 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.47, ptr noundef %286) #28
  %288 = call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 30)
  %289 = call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %290 = getelementptr inbounds nuw i8, ptr %289, i64 16
  %291 = load ptr, ptr %290, align 8, !tbaa !20
  store i8 32, ptr %291, align 1
  %292 = load ptr, ptr %290, align 8, !tbaa !20
  %293 = getelementptr inbounds nuw i8, ptr %292, i64 1
  store i8 0, ptr %293, align 1, !tbaa !25
  store i64 1, ptr %289, align 8, !tbaa !26
  %294 = load ptr, ptr %290, align 8, !tbaa !20
  %295 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.47, ptr noundef %294) #28
  %296 = call ptr @__bucle.src.5.word3()
  %297 = load i64, ptr %296, align 8, !tbaa !26
  %298 = icmp sgt i64 %297, 2
  br i1 %298, label %bucle_string_view_index.exit.i, label %299

299:                                              ; preds = %write_cstr.exit.i
  call fastcc void @string_index_error(i64 noundef 3, i64 noundef %297)
  unreachable

bucle_string_view_index.exit.i:                   ; preds = %write_cstr.exit.i
  %300 = getelementptr inbounds nuw i8, ptr %296, i64 16
  %301 = load ptr, ptr %300, align 8, !tbaa !20
  %302 = getelementptr inbounds nuw i8, ptr %301, i64 2
  %303 = load i8, ptr %302, align 1, !tbaa !25
  %304 = zext i8 %303 to i32
  %putchar.i.i = call i32 @putchar(i32 %304)
  %305 = call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %306 = getelementptr inbounds nuw i8, ptr %305, i64 16
  %307 = load ptr, ptr %306, align 8, !tbaa !20
  store i8 32, ptr %307, align 1
  %308 = load ptr, ptr %306, align 8, !tbaa !20
  %309 = getelementptr inbounds nuw i8, ptr %308, i64 1
  store i8 0, ptr %309, align 1, !tbaa !25
  store i64 1, ptr %305, align 8, !tbaa !26
  %310 = load ptr, ptr %306, align 8, !tbaa !20
  %311 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.47, ptr noundef %310) #28
  %312 = call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 8)
  %putchar.i1.i = call i32 @putchar(i32 10)
  br i1 %275, label %bucle_arc_release.exit.i, label %do_release.i.i

do_release.i.i:                                   ; preds = %bucle_string_view_index.exit.i
  %hdr.i.i = getelementptr i8, ptr %274, i64 -16
  %rc.i.i = load i64, ptr %hdr.i.i, align 4
  %rc1.i.i = add i64 %rc.i.i, -1
  store i64 %rc1.i.i, ptr %hdr.i.i, align 4
  %313 = icmp eq i64 %rc1.i.i, 0
  br i1 %313, label %do_free.i.i, label %bucle_arc_release.exit.i

do_free.i.i:                                      ; preds = %do_release.i.i
  %tidp.i.i = getelementptr i8, ptr %274, i64 -8
  %tid.i.i = load i32, ptr %tidp.i.i, align 4
  %314 = add i32 %tid.i.i, -1
  %315 = icmp ult i32 %314, 63
  br i1 %315, label %lookup_desc.i.i, label %skip_dtor.i.i

lookup_desc.i.i:                                  ; preds = %do_free.i.i
  %idx.i.i345 = zext nneg i32 %tid.i.i to i64
  %slot.i.i346 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i345
  %desc.i.i = load ptr, ptr %slot.i.i346, align 8
  %316 = icmp eq ptr %desc.i.i, null
  br i1 %316, label %skip_dtor.i.i, label %read_dtor.i.i

read_dtor.i.i:                                    ; preds = %lookup_desc.i.i
  %dtorp.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i, i64 16
  %dtor.i.i = load ptr, ptr %dtorp.i.i, align 8
  %317 = icmp eq ptr %dtor.i.i, null
  br i1 %317, label %skip_dtor.i.i, label %call_dtor.i.i

call_dtor.i.i:                                    ; preds = %read_dtor.i.i
  call void %dtor.i.i(ptr nonnull %274)
  br label %skip_dtor.i.i

skip_dtor.i.i:                                    ; preds = %call_dtor.i.i, %read_dtor.i.i, %lookup_desc.i.i, %do_free.i.i
  call void @bucle_pool_free(ptr %hdr.i.i)
  br label %bucle_arc_release.exit.i

bucle_arc_release.exit.i:                         ; preds = %skip_dtor.i.i, %do_release.i.i, %bucle_string_view_index.exit.i
  %318 = load ptr, ptr %19, align 8
  %319 = icmp eq ptr %318, null
  br i1 %319, label %bucle_arc_release.exit18.i, label %do_release.i2.i

do_release.i2.i:                                  ; preds = %bucle_arc_release.exit.i
  %hdr.i3.i = getelementptr i8, ptr %318, i64 -16
  %rc.i4.i = load i64, ptr %hdr.i3.i, align 4
  %rc1.i5.i = add i64 %rc.i4.i, -1
  store i64 %rc1.i5.i, ptr %hdr.i3.i, align 4
  %320 = icmp eq i64 %rc1.i5.i, 0
  br i1 %320, label %do_free.i6.i, label %bucle_arc_release.exit18.i

do_free.i6.i:                                     ; preds = %do_release.i2.i
  %tidp.i7.i = getelementptr i8, ptr %318, i64 -8
  %tid.i8.i = load i32, ptr %tidp.i7.i, align 4
  %321 = add i32 %tid.i8.i, -1
  %322 = icmp ult i32 %321, 63
  br i1 %322, label %lookup_desc.i10.i, label %skip_dtor.i9.i

lookup_desc.i10.i:                                ; preds = %do_free.i6.i
  %idx.i11.i = zext nneg i32 %tid.i8.i to i64
  %slot.i12.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i11.i
  %desc.i13.i = load ptr, ptr %slot.i12.i, align 8
  %323 = icmp eq ptr %desc.i13.i, null
  br i1 %323, label %skip_dtor.i9.i, label %read_dtor.i14.i

read_dtor.i14.i:                                  ; preds = %lookup_desc.i10.i
  %dtorp.i15.i = getelementptr inbounds nuw i8, ptr %desc.i13.i, i64 16
  %dtor.i16.i = load ptr, ptr %dtorp.i15.i, align 8
  %324 = icmp eq ptr %dtor.i16.i, null
  br i1 %324, label %skip_dtor.i9.i, label %call_dtor.i17.i

call_dtor.i17.i:                                  ; preds = %read_dtor.i14.i
  call void %dtor.i16.i(ptr nonnull %318)
  br label %skip_dtor.i9.i

skip_dtor.i9.i:                                   ; preds = %call_dtor.i17.i, %read_dtor.i14.i, %lookup_desc.i10.i, %do_free.i6.i
  call void @bucle_pool_free(ptr %hdr.i3.i)
  br label %bucle_arc_release.exit18.i

bucle_arc_release.exit18.i:                       ; preds = %skip_dtor.i9.i, %do_release.i2.i, %bucle_arc_release.exit.i
  %hdr.i20.i = getelementptr i8, ptr %305, i64 -16
  %rc.i21.i = load i64, ptr %hdr.i20.i, align 4
  %rc1.i22.i = add i64 %rc.i21.i, -1
  store i64 %rc1.i22.i, ptr %hdr.i20.i, align 4
  %325 = icmp eq i64 %rc1.i22.i, 0
  br i1 %325, label %do_free.i23.i, label %bucle_arc_release.exit35.i

do_free.i23.i:                                    ; preds = %bucle_arc_release.exit18.i
  %tidp.i24.i = getelementptr i8, ptr %305, i64 -8
  %tid.i25.i = load i32, ptr %tidp.i24.i, align 4
  %326 = add i32 %tid.i25.i, -1
  %327 = icmp ult i32 %326, 63
  br i1 %327, label %lookup_desc.i27.i, label %skip_dtor.i26.i

lookup_desc.i27.i:                                ; preds = %do_free.i23.i
  %idx.i28.i = zext nneg i32 %tid.i25.i to i64
  %slot.i29.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i28.i
  %desc.i30.i = load ptr, ptr %slot.i29.i, align 8
  %328 = icmp eq ptr %desc.i30.i, null
  br i1 %328, label %skip_dtor.i26.i, label %read_dtor.i31.i

read_dtor.i31.i:                                  ; preds = %lookup_desc.i27.i
  %dtorp.i32.i = getelementptr inbounds nuw i8, ptr %desc.i30.i, i64 16
  %dtor.i33.i = load ptr, ptr %dtorp.i32.i, align 8
  %329 = icmp eq ptr %dtor.i33.i, null
  br i1 %329, label %skip_dtor.i26.i, label %call_dtor.i34.i

call_dtor.i34.i:                                  ; preds = %read_dtor.i31.i
  call void %dtor.i33.i(ptr nonnull %305)
  br label %skip_dtor.i26.i

skip_dtor.i26.i:                                  ; preds = %call_dtor.i34.i, %read_dtor.i31.i, %lookup_desc.i27.i, %do_free.i23.i
  call void @bucle_pool_free(ptr %hdr.i20.i)
  br label %bucle_arc_release.exit35.i

bucle_arc_release.exit35.i:                       ; preds = %skip_dtor.i26.i, %bucle_arc_release.exit18.i
  %hdr.i37.i = getelementptr i8, ptr %296, i64 -16
  %rc.i38.i = load i64, ptr %hdr.i37.i, align 4
  %rc1.i39.i = add i64 %rc.i38.i, -1
  store i64 %rc1.i39.i, ptr %hdr.i37.i, align 4
  %330 = icmp eq i64 %rc1.i39.i, 0
  br i1 %330, label %do_free.i40.i, label %bucle_arc_release.exit52.i

do_free.i40.i:                                    ; preds = %bucle_arc_release.exit35.i
  %tidp.i41.i = getelementptr i8, ptr %296, i64 -8
  %tid.i42.i = load i32, ptr %tidp.i41.i, align 4
  %331 = add i32 %tid.i42.i, -1
  %332 = icmp ult i32 %331, 63
  br i1 %332, label %lookup_desc.i44.i, label %skip_dtor.i43.i

lookup_desc.i44.i:                                ; preds = %do_free.i40.i
  %idx.i45.i = zext nneg i32 %tid.i42.i to i64
  %slot.i46.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i45.i
  %desc.i47.i = load ptr, ptr %slot.i46.i, align 8
  %333 = icmp eq ptr %desc.i47.i, null
  br i1 %333, label %skip_dtor.i43.i, label %read_dtor.i48.i

read_dtor.i48.i:                                  ; preds = %lookup_desc.i44.i
  %dtorp.i49.i = getelementptr inbounds nuw i8, ptr %desc.i47.i, i64 16
  %dtor.i50.i = load ptr, ptr %dtorp.i49.i, align 8
  %334 = icmp eq ptr %dtor.i50.i, null
  br i1 %334, label %skip_dtor.i43.i, label %call_dtor.i51.i

call_dtor.i51.i:                                  ; preds = %read_dtor.i48.i
  call void %dtor.i50.i(ptr nonnull %296)
  br label %skip_dtor.i43.i

skip_dtor.i43.i:                                  ; preds = %call_dtor.i51.i, %read_dtor.i48.i, %lookup_desc.i44.i, %do_free.i40.i
  call void @bucle_pool_free(ptr %hdr.i37.i)
  br label %bucle_arc_release.exit52.i

bucle_arc_release.exit52.i:                       ; preds = %skip_dtor.i43.i, %bucle_arc_release.exit35.i
  %hdr.i54.i = getelementptr i8, ptr %289, i64 -16
  %rc.i55.i = load i64, ptr %hdr.i54.i, align 4
  %rc1.i56.i = add i64 %rc.i55.i, -1
  store i64 %rc1.i56.i, ptr %hdr.i54.i, align 4
  %335 = icmp eq i64 %rc1.i56.i, 0
  br i1 %335, label %do_free.i57.i, label %bucle_arc_release.exit69.i

do_free.i57.i:                                    ; preds = %bucle_arc_release.exit52.i
  %tidp.i58.i = getelementptr i8, ptr %289, i64 -8
  %tid.i59.i = load i32, ptr %tidp.i58.i, align 4
  %336 = add i32 %tid.i59.i, -1
  %337 = icmp ult i32 %336, 63
  br i1 %337, label %lookup_desc.i61.i, label %skip_dtor.i60.i

lookup_desc.i61.i:                                ; preds = %do_free.i57.i
  %idx.i62.i = zext nneg i32 %tid.i59.i to i64
  %slot.i63.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i62.i
  %desc.i64.i = load ptr, ptr %slot.i63.i, align 8
  %338 = icmp eq ptr %desc.i64.i, null
  br i1 %338, label %skip_dtor.i60.i, label %read_dtor.i65.i

read_dtor.i65.i:                                  ; preds = %lookup_desc.i61.i
  %dtorp.i66.i = getelementptr inbounds nuw i8, ptr %desc.i64.i, i64 16
  %dtor.i67.i = load ptr, ptr %dtorp.i66.i, align 8
  %339 = icmp eq ptr %dtor.i67.i, null
  br i1 %339, label %skip_dtor.i60.i, label %call_dtor.i68.i

call_dtor.i68.i:                                  ; preds = %read_dtor.i65.i
  call void %dtor.i67.i(ptr nonnull %289)
  br label %skip_dtor.i60.i

skip_dtor.i60.i:                                  ; preds = %call_dtor.i68.i, %read_dtor.i65.i, %lookup_desc.i61.i, %do_free.i57.i
  call void @bucle_pool_free(ptr %hdr.i54.i)
  br label %bucle_arc_release.exit69.i

bucle_arc_release.exit69.i:                       ; preds = %skip_dtor.i60.i, %bucle_arc_release.exit52.i
  %hdr.i71.i = getelementptr i8, ptr %281, i64 -16
  %rc.i72.i = load i64, ptr %hdr.i71.i, align 4
  %rc1.i73.i = add i64 %rc.i72.i, -1
  store i64 %rc1.i73.i, ptr %hdr.i71.i, align 4
  %340 = icmp eq i64 %rc1.i73.i, 0
  br i1 %340, label %do_free.i74.i, label %__bucle.src.6.nested.exit

do_free.i74.i:                                    ; preds = %bucle_arc_release.exit69.i
  %tidp.i75.i = getelementptr i8, ptr %281, i64 -8
  %tid.i76.i = load i32, ptr %tidp.i75.i, align 4
  %341 = add i32 %tid.i76.i, -1
  %342 = icmp ult i32 %341, 63
  br i1 %342, label %lookup_desc.i78.i, label %skip_dtor.i77.i

lookup_desc.i78.i:                                ; preds = %do_free.i74.i
  %idx.i79.i = zext nneg i32 %tid.i76.i to i64
  %slot.i80.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i79.i
  %desc.i81.i = load ptr, ptr %slot.i80.i, align 8
  %343 = icmp eq ptr %desc.i81.i, null
  br i1 %343, label %skip_dtor.i77.i, label %read_dtor.i82.i

read_dtor.i82.i:                                  ; preds = %lookup_desc.i78.i
  %dtorp.i83.i = getelementptr inbounds nuw i8, ptr %desc.i81.i, i64 16
  %dtor.i84.i = load ptr, ptr %dtorp.i83.i, align 8
  %344 = icmp eq ptr %dtor.i84.i, null
  br i1 %344, label %skip_dtor.i77.i, label %call_dtor.i85.i

call_dtor.i85.i:                                  ; preds = %read_dtor.i82.i
  call void %dtor.i84.i(ptr nonnull %281)
  br label %skip_dtor.i77.i

skip_dtor.i77.i:                                  ; preds = %call_dtor.i85.i, %read_dtor.i82.i, %lookup_desc.i78.i, %do_free.i74.i
  call void @bucle_pool_free(ptr %hdr.i71.i)
  br label %__bucle.src.6.nested.exit

__bucle.src.6.nested.exit:                        ; preds = %bucle_arc_release.exit69.i, %skip_dtor.i77.i
  call void @llvm.lifetime.end.p0(ptr nonnull %0)
  %345 = load i64, ptr @__bucle.src.1.i, align 8
  %346 = add i64 %345, 1
  store i64 %346, ptr @__bucle.src.1.i, align 8
  %347 = icmp slt i64 %346, 4
  br i1 %347, label %for.body1, label %for.exit3

for.exit3:                                        ; preds = %__bucle.src.6.nested.exit
  %348 = load ptr, ptr @__bucle.src.1.s, align 8
  %349 = icmp eq ptr %348, null
  br i1 %349, label %bucle_arc_release.exit363, label %do_release.i347

do_release.i347:                                  ; preds = %for.exit3
  %hdr.i348 = getelementptr i8, ptr %348, i64 -16
  %rc.i349 = load i64, ptr %hdr.i348, align 4
  %rc1.i350 = add i64 %rc.i349, -1
  store i64 %rc1.i350, ptr %hdr.i348, align 4
  %350 = icmp eq i64 %rc1.i350, 0
  br i1 %350, label %do_free.i351, label %bucle_arc_release.exit363

do_free.i351:                                     ; preds = %do_release.i347
  %tidp.i352 = getelementptr i8, ptr %348, i64 -8
  %tid.i353 = load i32, ptr %tidp.i352, align 4
  %351 = add i32 %tid.i353, -1
  %352 = icmp ult i32 %351, 63
  br i1 %352, label %lookup_desc.i355, label %skip_dtor.i354

lookup_desc.i355:                                 ; preds = %do_free.i351
  %idx.i356 = zext nneg i32 %tid.i353 to i64
  %slot.i357 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i356
  %desc.i358 = load ptr, ptr %slot.i357, align 8
  %353 = icmp eq ptr %desc.i358, null
  br i1 %353, label %skip_dtor.i354, label %read_dtor.i359

read_dtor.i359:                                   ; preds = %lookup_desc.i355
  %dtorp.i360 = getelementptr inbounds nuw i8, ptr %desc.i358, i64 16
  %dtor.i361 = load ptr, ptr %dtorp.i360, align 8
  %354 = icmp eq ptr %dtor.i361, null
  br i1 %354, label %skip_dtor.i354, label %call_dtor.i362

call_dtor.i362:                                   ; preds = %read_dtor.i359
  call void %dtor.i361(ptr nonnull %348)
  br label %skip_dtor.i354

skip_dtor.i354:                                   ; preds = %call_dtor.i362, %read_dtor.i359, %lookup_desc.i355, %do_free.i351
  call void @bucle_pool_free(ptr %hdr.i348)
  br label %bucle_arc_release.exit363

bucle_arc_release.exit363:                        ; preds = %for.exit3, %do_release.i347, %skip_dtor.i354
  ret i32 0
}

; Function Attrs: uwtable
define internal void @__bucle.src.4.pair(ptr captures(none) initializes((0, 16)) %0) #0 {
entry:
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %0, i8 0, i64 16, i1 false)
  %1 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 2)
  %2 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !20
  store i16 25964, ptr %3, align 1
  %4 = load ptr, ptr %2, align 8, !tbaa !20
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 2
  store i8 0, ptr %5, align 1, !tbaa !25
  store i64 2, ptr %1, align 8, !tbaa !26
  %6 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 2)
  %7 = getelementptr inbounds nuw i8, ptr %6, i64 16
  %8 = load ptr, ptr %7, align 8, !tbaa !20
  store i16 29798, ptr %8, align 1
  %9 = load ptr, ptr %7, align 8, !tbaa !20
  %10 = getelementptr inbounds nuw i8, ptr %9, i64 2
  store i8 0, ptr %10, align 1, !tbaa !25
  store i64 2, ptr %6, align 8, !tbaa !26
  %11 = load i64, ptr %1, align 8, !tbaa !26
  %12 = add i64 %11, 2
  %13 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %12)
  %14 = getelementptr inbounds nuw i8, ptr %13, i64 16
  %15 = load ptr, ptr %14, align 8, !tbaa !20
  %16 = load ptr, ptr %2, align 8, !tbaa !20
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %15, ptr align 1 %16, i64 %11, i1 false)
  %17 = load ptr, ptr %14, align 8, !tbaa !20
  %18 = load ptr, ptr %7, align 8, !tbaa !20
  %19 = getelementptr inbounds i8, ptr %17, i64 %11
  %20 = load i16, ptr %18, align 1
  store i16 %20, ptr %19, align 1
  %21 = load ptr, ptr %14, align 8, !tbaa !20
  %22 = getelementptr inbounds i8, ptr %21, i64 %12
  store i8 0, ptr %22, align 1, !tbaa !25
  store i64 %12, ptr %13, align 8, !tbaa !26
  %hdr.i = getelementptr i8, ptr %13, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 8
  %23 = add i64 %rc.i, 1
  store i64 %23, ptr %hdr.i, align 8
  %24 = load ptr, ptr %0, align 8
  %25 = icmp eq ptr %24, null
  br i1 %25, label %bucle_arc_release.exit, label %do_release.i

do_release.i:                                     ; preds = %entry
  %hdr.i1 = getelementptr i8, ptr %24, i64 -16
  %rc.i2 = load i64, ptr %hdr.i1, align 4
  %rc1.i = add i64 %rc.i2, -1
  store i64 %rc1.i, ptr %hdr.i1, align 4
  %26 = icmp eq i64 %rc1.i, 0
  br i1 %26, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %do_release.i
  %tidp.i = getelementptr i8, ptr %24, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %27 = add i32 %tid.i, -1
  %28 = icmp ult i32 %27, 63
  br i1 %28, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %29 = icmp eq ptr %desc.i, null
  br i1 %29, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %30 = icmp eq ptr %dtor.i, null
  br i1 %30, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %24)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @bucle_pool_free(ptr %hdr.i1)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %entry, %do_release.i, %skip_dtor.i
  store ptr %13, ptr %0, align 8
  %rc.i5 = load i64, ptr %hdr.i, align 4
  %rc1.i6 = add i64 %rc.i5, -1
  store i64 %rc1.i6, ptr %hdr.i, align 4
  %31 = icmp eq i64 %rc1.i6, 0
  br i1 %31, label %do_free.i7, label %bucle_arc_release.exit19

do_free.i7:                                       ; preds = %bucle_arc_release.exit
  %tidp.i8 = getelementptr i8, ptr %13, i64 -8
  %tid.i9 = load i32, ptr %tidp.i8, align 4
  %32 = add i32 %tid.i9, -1
  %33 = icmp ult i32 %32, 63
  br i1 %33, label %lookup_desc.i11, label %skip_dtor.i10

lookup_desc.i11:                                  ; preds = %do_free.i7
  %idx.i12 = zext nneg i32 %tid.i9 to i64
  %slot.i13 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i12
  %desc.i14 = load ptr, ptr %slot.i13, align 8
  %34 = icmp eq ptr %desc.i14, null
  br i1 %34, label %skip_dtor.i10, label %read_dtor.i15

read_dtor.i15:                                    ; preds = %lookup_desc.i11
  %dtorp.i16 = getelementptr inbounds nuw i8, ptr %desc.i14, i64 16
  %dtor.i17 = load ptr, ptr %dtorp.i16, align 8
  %35 = icmp eq ptr %dtor.i17, null
  br i1 %35, label %skip_dtor.i10, label %call_dtor.i18

call_dtor.i18:                                    ; preds = %read_dtor.i15
  tail call void %dtor.i17(ptr nonnull %13)
  br label %skip_dtor.i10

skip_dtor.i10:                                    ; preds = %call_dtor.i18, %read_dtor.i15, %lookup_desc.i11, %do_free.i7
  tail call void @bucle_pool_free(ptr %hdr.i)
  br label %bucle_arc_release.exit19

bucle_arc_release.exit19:                         ; preds = %bucle_arc_release.exit, %skip_dtor.i10
  %hdr.i21 = getelementptr i8, ptr %6, i64 -16
  %rc.i22 = load i64, ptr %hdr.i21, align 4
  %rc1.i23 = add i64 %rc.i22, -1
  store i64 %rc1.i23, ptr %hdr.i21, align 4
  %36 = icmp eq i64 %rc1.i23, 0
  br i1 %36, label %do_free.i24, label %bucle_arc_release.exit36

do_free.i24:                                      ; preds = %bucle_arc_release.exit19
  %tidp.i25 = getelementptr i8, ptr %6, i64 -8
  %tid.i26 = load i32, ptr %tidp.i25, align 4
  %37 = add i32 %tid.i26, -1
  %38 = icmp ult i32 %37, 63
  br i1 %38, label %lookup_desc.i28, label %skip_dtor.i27

lookup_desc.i28:                                  ; preds = %do_free.i24
  %idx.i29 = zext nneg i32 %tid.i26 to i64
  %slot.i30 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i29
  %desc.i31 = load ptr, ptr %slot.i30, align 8
  %39 = icmp eq ptr %desc.i31, null
  br i1 %39, label %skip_dtor.i27, label %read_dtor.i32

read_dtor.i32:                                    ; preds = %lookup_desc.i28
  %dtorp.i33 = getelementptr inbounds nuw i8, ptr %desc.i31, i64 16
  %dtor.i34 = load ptr, ptr %dtorp.i33, align 8
  %40 = icmp eq ptr %dtor.i34, null
  br i1 %40, label %skip_dtor.i27, label %call_dtor.i35

call_dtor.i35:                                    ; preds = %read_dtor.i32
  tail call void %dtor.i34(ptr nonnull %6)
  br label %skip_dtor.i27

skip_dtor.i27:                                    ; preds = %call_dtor.i35, %read_dtor.i32, %lookup_desc.i28, %do_free.i24
  tail call void @bucle_pool_free(ptr %hdr.i21)
  br label %bucle_arc_release.exit36

bucle_arc_release.exit36:                         ; preds = %bucle_arc_release.exit19, %skip_dtor.i27
  %hdr.i38 = getelementptr i8, ptr %1, i64 -16
  %rc.i39 = load i64, ptr %hdr.i38, align 4
  %rc1.i40 = add i64 %rc.i39, -1
  store i64 %rc1.i40, ptr %hdr.i38, align 4
  %41 = icmp eq i64 %rc1.i40, 0
  br i1 %41, label %do_free.i41, label %bucle_arc_release.exit53

do_free.i41:                                      ; preds = %bucle_arc_release.exit36
  %tidp.i42 = getelementptr i8, ptr %1, i64 -8
  %tid.i43 = load i32, ptr %tidp.i42, align 4
  %42 = add i32 %tid.i43, -1
  %43 = icmp ult i32 %42, 63
  br i1 %43, label %lookup_desc.i45, label %skip_dtor.i44

lookup_desc.i45:                                  ; preds = %do_free.i41
  %idx.i46 = zext nneg i32 %tid.i43 to i64
  %slot.i47 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i46
  %desc.i48 = load ptr, ptr %slot.i47, align 8
  %44 = icmp eq ptr %desc.i48, null
  br i1 %44, label %skip_dtor.i44, label %read_dtor.i49

read_dtor.i49:                                    ; preds = %lookup_desc.i45
  %dtorp.i50 = getelementptr inbounds nuw i8, ptr %desc.i48, i64 16
  %dtor.i51 = load ptr, ptr %dtorp.i50, align 8
  %45 = icmp eq ptr %dtor.i51, null
  br i1 %45, label %skip_dtor.i44, label %call_dtor.i52

call_dtor.i52:                                    ; preds = %read_dtor.i49
  tail call void %dtor.i51(ptr nonnull %1)
  br label %skip_dtor.i44

skip_dtor.i44:                                    ; preds = %call_dtor.i52, %read_dtor.i49, %lookup_desc.i45, %do_free.i41
  tail call void @bucle_pool_free(ptr %hdr.i38)
  br label %bucle_arc_release.exit53

bucle_arc_release.exit53:                         ; preds = %bucle_arc_release.exit36, %skip_dtor.i44
  %46 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 2)
  %47 = getelementptr inbounds nuw i8, ptr %46, i64 16
  %48 = load ptr, ptr %47, align 8, !tbaa !20
  store i16 26994, ptr %48, align 1
  %49 = load ptr, ptr %47, align 8, !tbaa !20
  %50 = getelementptr inbounds nuw i8, ptr %49, i64 2
  store i8 0, ptr %50, align 1, !tbaa !25
  store i64 2, ptr %46, align 8, !tbaa !26
  %51 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 3)
  %52 = getelementptr inbounds nuw i8, ptr %51, i64 16
  %53 = load ptr, ptr %52, align 8, !tbaa !20
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(3) %53, ptr noundef nonnull align 1 dereferenceable(3) @.str.lit.27, i64 3, i1 false)
  %54 = load ptr, ptr %52, align 8, !tbaa !20
  %55 = getelementptr inbounds nuw i8, ptr %54, i64 3
  store i8 0, ptr %55, align 1, !tbaa !25
  store i64 3, ptr %51, align 8, !tbaa !26
  %56 = load i64, ptr %46, align 8, !tbaa !26
  %57 = add i64 %56, 3
  %58 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %57)
  %59 = getelementptr inbounds nuw i8, ptr %58, i64 16
  %60 = load ptr, ptr %59, align 8, !tbaa !20
  %61 = load ptr, ptr %47, align 8, !tbaa !20
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %60, ptr align 1 %61, i64 %56, i1 false)
  %62 = load ptr, ptr %59, align 8, !tbaa !20
  %63 = load ptr, ptr %52, align 8, !tbaa !20
  %64 = getelementptr inbounds i8, ptr %62, i64 %56
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(3) %64, ptr noundef nonnull align 1 dereferenceable(3) %63, i64 3, i1 false)
  %65 = load ptr, ptr %59, align 8, !tbaa !20
  %66 = getelementptr inbounds i8, ptr %65, i64 %57
  store i8 0, ptr %66, align 1, !tbaa !25
  store i64 %57, ptr %58, align 8, !tbaa !26
  %67 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %hdr.i54 = getelementptr i8, ptr %58, i64 -16
  %rc.i55 = load i64, ptr %hdr.i54, align 8
  %68 = add i64 %rc.i55, 1
  store i64 %68, ptr %hdr.i54, align 8
  %69 = load ptr, ptr %67, align 8
  %70 = icmp eq ptr %69, null
  br i1 %70, label %bucle_arc_release.exit72, label %do_release.i56

do_release.i56:                                   ; preds = %bucle_arc_release.exit53
  %hdr.i57 = getelementptr i8, ptr %69, i64 -16
  %rc.i58 = load i64, ptr %hdr.i57, align 4
  %rc1.i59 = add i64 %rc.i58, -1
  store i64 %rc1.i59, ptr %hdr.i57, align 4
  %71 = icmp eq i64 %rc1.i59, 0
  br i1 %71, label %do_free.i60, label %bucle_arc_release.exit72

do_free.i60:                                      ; preds = %do_release.i56
  %tidp.i61 = getelementptr i8, ptr %69, i64 -8
  %tid.i62 = load i32, ptr %tidp.i61, align 4
  %72 = add i32 %tid.i62, -1
  %73 = icmp ult i32 %72, 63
  br i1 %73, label %lookup_desc.i64, label %skip_dtor.i63

lookup_desc.i64:                                  ; preds = %do_free.i60
  %idx.i65 = zext nneg i32 %tid.i62 to i64
  %slot.i66 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i65
  %desc.i67 = load ptr, ptr %slot.i66, align 8
  %74 = icmp eq ptr %desc.i67, null
  br i1 %74, label %skip_dtor.i63, label %read_dtor.i68

read_dtor.i68:                                    ; preds = %lookup_desc.i64
  %dtorp.i69 = getelementptr inbounds nuw i8, ptr %desc.i67, i64 16
  %dtor.i70 = load ptr, ptr %dtorp.i69, align 8
  %75 = icmp eq ptr %dtor.i70, null
  br i1 %75, label %skip_dtor.i63, label %call_dtor.i71

call_dtor.i71:                                    ; preds = %read_dtor.i68
  tail call void %dtor.i70(ptr nonnull %69)
  br label %skip_dtor.i63

skip_dtor.i63:                                    ; preds = %call_dtor.i71, %read_dtor.i68, %lookup_desc.i64, %do_free.i60
  tail call void @bucle_pool_free(ptr %hdr.i57)
  br label %bucle_arc_release.exit72

bucle_arc_release.exit72:                         ; preds = %bucle_arc_release.exit53, %do_release.i56, %skip_dtor.i63
  store ptr %58, ptr %67, align 8
  %rc.i75 = load i64, ptr %hdr.i54, align 4
  %rc1.i76 = add i64 %rc.i75, -1
  store i64 %rc1.i76, ptr %hdr.i54, align 4
  %76 = icmp eq i64 %rc1.i76, 0
  br i1 %76, label %do_free.i77, label %bucle_arc_release.exit89

do_free.i77:                                      ; preds = %bucle_arc_release.exit72
  %tidp.i78 = getelementptr i8, ptr %58, i64 -8
  %tid.i79 = load i32, ptr %tidp.i78, align 4
  %77 = add i32 %tid.i79, -1
  %78 = icmp ult i32 %77, 63
  br i1 %78, label %lookup_desc.i81, label %skip_dtor.i80

lookup_desc.i81:                                  ; preds = %do_free.i77
  %idx.i82 = zext nneg i32 %tid.i79 to i64
  %slot.i83 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i82
  %desc.i84 = load ptr, ptr %slot.i83, align 8
  %79 = icmp eq ptr %desc.i84, null
  br i1 %79, label %skip_dtor.i80, label %read_dtor.i85

read_dtor.i85:                                    ; preds = %lookup_desc.i81
  %dtorp.i86 = getelementptr inbounds nuw i8, ptr %desc.i84, i64 16
  %dtor.i87 = load ptr, ptr %dtorp.i86, align 8
  %80 = icmp eq ptr %dtor.i87, null
  br i1 %80, label %skip_dtor.i80, label %call_dtor.i88

call_dtor.i88:                                    ; preds = %read_dtor.i85
  tail call void %dtor.i87(ptr nonnull %58)
  br label %skip_dtor.i80

skip_dtor.i80:                                    ; preds = %call_dtor.i88, %read_dtor.i85, %lookup_desc.i81, %do_free.i77
  tail call void @bucle_pool_free(ptr %hdr.i54)
  br label %bucle_arc_release.exit89

bucle_arc_release.exit89:                         ; preds = %bucle_arc_release.exit72, %skip_dtor.i80
  %hdr.i91 = getelementptr i8, ptr %51, i64 -16
  %rc.i92 = load i64, ptr %hdr.i91, align 4
  %rc1.i93 = add i64 %rc.i92, -1
  store i64 %rc1.i93, ptr %hdr.i91, align 4
  %81 = icmp eq i64 %rc1.i93, 0
  br i1 %81, label %do_free.i94, label %bucle_arc_release.exit106

do_free.i94:                                      ; preds = %bucle_arc_release.exit89
  %tidp.i95 = getelementptr i8, ptr %51, i64 -8
  %tid.i96 = load i32, ptr %tidp.i95, align 4
  %82 = add i32 %tid.i96, -1
  %83 = icmp ult i32 %82, 63
  br i1 %83, label %lookup_desc.i98, label %skip_dtor.i97

lookup_desc.i98:                                  ; preds = %do_free.i94
  %idx.i99 = zext nneg i32 %tid.i96 to i64
  %slot.i100 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i99
  %desc.i101 = load ptr, ptr %slot.i100, align 8
  %84 = icmp eq ptr %desc.i101, null
  br i1 %84, label %skip_dtor.i97, label %read_dtor.i102

read_dtor.i102:                                   ; preds = %lookup_desc.i98
  %dtorp.i103 = getelementptr inbounds nuw i8, ptr %desc.i101, i64 16
  %dtor.i104 = load ptr, ptr %dtorp.i103, align 8
  %85 = icmp eq ptr %dtor.i104, null
  br i1 %85, label %skip_dtor.i97, label %call_dtor.i105

call_dtor.i105:                                   ; preds = %read_dtor.i102
  tail call void %dtor.i104(ptr nonnull %51)
  br label %skip_dtor.i97

skip_dtor.i97:                                    ; preds = %call_dtor.i105, %read_dtor.i102, %lookup_desc.i98, %do_free.i94
  tail call void @bucle_pool_free(ptr %hdr.i91)
  br label %bucle_arc_release.exit106

bucle_arc_release.exit106:                        ; preds = %bucle_arc_release.exit89, %skip_dtor.i97
  %hdr.i108 = getelementptr i8, ptr %46, i64 -16
  %rc.i109 = load i64, ptr %hdr.i108, align 4
  %rc1.i110 = add i64 %rc.i109, -1
  store i64 %rc1.i110, ptr %hdr.i108, align 4
  %86 = icmp eq i64 %rc1.i110, 0
  br i1 %86, label %do_free.i111, label %bucle_arc_release.exit123

do_free.i111:                                     ; preds = %bucle_arc_release.exit106
  %tidp.i112 = getelementptr i8, ptr %46, i64 -8
  %tid.i113 = load i32, ptr %tidp.i112, align 4
  %87 = add i32 %tid.i113, -1
  %88 = icmp ult i32 %87, 63
  br i1 %88, label %lookup_desc.i115, label %skip_dtor.i114

lookup_desc.i115:                                 ; preds = %do_free.i111
  %idx.i116 = zext nneg i32 %tid.i113 to i64
  %slot.i117 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i116
  %desc.i118 = load ptr, ptr %slot.i117, align 8
  %89 = icmp eq ptr %desc.i118, null
  br i1 %89, label %skip_dtor.i114, label %read_dtor.i119

read_dtor.i119:                                   ; preds = %lookup_desc.i115
  %dtorp.i120 = getelementptr inbounds nuw i8, ptr %desc.i118, i64 16
  %dtor.i121 = load ptr, ptr %dtorp.i120, align 8
  %90 = icmp eq ptr %dtor.i121, null
  br i1 %90, label %skip_dtor.i114, label %call_dtor.i122

call_dtor.i122:                                   ; preds = %read_dtor.i119
  tail call void %dtor.i121(ptr nonnull %46)
  br label %skip_dtor.i114

skip_dtor.i114:                                   ; preds = %call_dtor.i122, %read_dtor.i119, %lookup_desc.i115, %do_free.i111
  tail call void @bucle_pool_free(ptr %hdr.i108)
  br label %bucle_arc_release.exit123

bucle_arc_release.exit123:                        ; preds = %bucle_arc_release.exit106, %skip_dtor.i114
  ret void
}

; Function Attrs: uwtable
define internal noundef nonnull ptr @__bucle.src.5.word3() #0 {
entry:
  %0 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 2)
  %1 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %2 = load ptr, ptr %1, align 8, !tbaa !20
  store i16 31096, ptr %2, align 1
  %3 = load ptr, ptr %1, align 8, !tbaa !20
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 2
  store i8 0, ptr %4, align 1, !tbaa !25
  store i64 2, ptr %0, align 8, !tbaa !26
  %5 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %6 = getelementptr inbounds nuw i8, ptr %5, i64 16
  %7 = load ptr, ptr %6, align 8, !tbaa !20
  store i8 122, ptr %7, align 1
  %8 = load ptr, ptr %6, align 8, !tbaa !20
  %9 = getelementptr inbounds nuw i8, ptr %8, i64 1
  store i8 0, ptr %9, align 1, !tbaa !25
  store i64 1, ptr %5, align 8, !tbaa !26
  %10 = load i64, ptr %0, align 8, !tbaa !26
  %11 = add i64 %10, 1
  %12 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %11)
  %13 = getelementptr inbounds nuw i8, ptr %12, i64 16
  %14 = load ptr, ptr %13, align 8, !tbaa !20
  %15 = load ptr, ptr %1, align 8, !tbaa !20
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %14, ptr align 1 %15, i64 %10, i1 false)
  %16 = load ptr, ptr %13, align 8, !tbaa !20
  %17 = load ptr, ptr %6, align 8, !tbaa !20
  %18 = getelementptr inbounds i8, ptr %16, i64 %10
  %19 = load i8, ptr %17, align 1
  store i8 %19, ptr %18, align 1
  %20 = load ptr, ptr %13, align 8, !tbaa !20
  %21 = getelementptr inbounds i8, ptr %20, i64 %11
  store i8 0, ptr %21, align 1, !tbaa !25
  store i64 %11, ptr %12, align 8, !tbaa !26
  %hdr.i = getelementptr i8, ptr %12, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 8
  %22 = icmp eq i64 %rc.i, 0
  br i1 %22, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %entry
  %tidp.i = getelementptr i8, ptr %12, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %23 = add i32 %tid.i, -1
  %24 = icmp ult i32 %23, 63
  br i1 %24, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %25 = icmp eq ptr %desc.i, null
  br i1 %25, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %26 = icmp eq ptr %dtor.i, null
  br i1 %26, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %12)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @bucle_pool_free(ptr %hdr.i)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %entry, %skip_dtor.i
  %hdr.i4 = getelementptr i8, ptr %5, i64 -16
  %rc.i5 = load i64, ptr %hdr.i4, align 4
  %rc1.i6 = add i64 %rc.i5, -1
  store i64 %rc1.i6, ptr %hdr.i4, align 4
  %27 = icmp eq i64 %rc1.i6, 0
  br i1 %27, label %do_free.i7, label %bucle_arc_release.exit19

do_free.i7:                                       ; preds = %bucle_arc_release.exit
  %tidp.i8 = getelementptr i8, ptr %5, i64 -8
  %tid.i9 = load i32, ptr %tidp.i8, align 4
  %28 = add i32 %tid.i9, -1
  %29 = icmp ult i32 %28, 63
  br i1 %29, label %lookup_desc.i11, label %skip_dtor.i10

lookup_desc.i11:                                  ; preds = %do_free.i7
  %idx.i12 = zext nneg i32 %tid.i9 to i64
  %slot.i13 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i12
  %desc.i14 = load ptr, ptr %slot.i13, align 8
  %30 = icmp eq ptr %desc.i14, null
  br i1 %30, label %skip_dtor.i10, label %read_dtor.i15

read_dtor.i15:                                    ; preds = %lookup_desc.i11
  %dtorp.i16 = getelementptr inbounds nuw i8, ptr %desc.i14, i64 16
  %dtor.i17 = load ptr, ptr %dtorp.i16, align 8
  %31 = icmp eq ptr %dtor.i17, null
  br i1 %31, label %skip_dtor.i10, label %call_dtor.i18

call_dtor.i18:                                    ; preds = %read_dtor.i15
  tail call void %dtor.i17(ptr nonnull %5)
  br label %skip_dtor.i10

skip_dtor.i10:                                    ; preds = %call_dtor.i18, %read_dtor.i15, %lookup_desc.i11, %do_free.i7
  tail call void @bucle_pool_free(ptr %hdr.i4)
  br label %bucle_arc_release.exit19

bucle_arc_release.exit19:                         ; preds = %bucle_arc_release.exit, %skip_dtor.i10
  %hdr.i20 = getelementptr i8, ptr %0, i64 -16
  %rc.i21 = load i64, ptr %hdr.i20, align 4
  %rc1.i22 = add i64 %rc.i21, -1
  store i64 %rc1.i22, ptr %hdr.i20, align 4
  %32 = icmp eq i64 %rc1.i22, 0
  br i1 %32, label %do_free.i23, label %bucle_arc_release.exit35

do_free.i23:                                      ; preds = %bucle_arc_release.exit19
  %tidp.i24 = getelementptr i8, ptr %0, i64 -8
  %tid.i25 = load i32, ptr %tidp.i24, align 4
  %33 = add i32 %tid.i25, -1
  %34 = icmp ult i32 %33, 63
  br i1 %34, label %lookup_desc.i27, label %skip_dtor.i26

lookup_desc.i27:                                  ; preds = %do_free.i23
  %idx.i28 = zext nneg i32 %tid.i25 to i64
  %slot.i29 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i28
  %desc.i30 = load ptr, ptr %slot.i29, align 8
  %35 = icmp eq ptr %desc.i30, null
  br i1 %35, label %skip_dtor.i26, label %read_dtor.i31

read_dtor.i31:                                    ; preds = %lookup_desc.i27
  %dtorp.i32 = getelementptr inbounds nuw i8, ptr %desc.i30, i64 16
  %dtor.i33 = load ptr, ptr %dtorp.i32, align 8
  %36 = icmp eq ptr %dtor.i33, null
  br i1 %36, label %skip_dtor.i26, label %call_dtor.i34

call_dtor.i34:                                    ; preds = %read_dtor.i31
  tail call void %dtor.i33(ptr nonnull %0)
  br label %skip_dtor.i26

skip_dtor.i26:                                    ; preds = %call_dtor.i34, %read_dtor.i31, %lookup_desc.i27, %do_free.i23
  tail call void @bucle_pool_free(ptr %hdr.i20)
  br label %bucle_arc_release.exit35

bucle_arc_release.exit35:                         ; preds = %bucle_arc_release.exit19, %skip_dtor.i26
  ret ptr %12
}

; Function Attrs: nofree nounwind uwtable
define void @write_i64(i64 %0) local_unnamed_addr #1 {
entry:
  %1 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %0)
  ret void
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

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #3

; Function Attrs: mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define internal void @pascal_string_arc_destructor(ptr noundef readonly captures(address) %0) #4 {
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

; Function Attrs: mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local void @free(ptr allocptr noundef captures(none)) local_unnamed_addr #5

; Function Attrs: nofree nounwind uwtable
define dso_local void @pascal_strings_init() local_unnamed_addr #6 {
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
define dso_local range(i32 0, 64) i32 @bucle_arc_register_type(ptr noundef %0) local_unnamed_addr #6 {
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
define internal fastcc nonnull ptr @pascal_string_alloc(i64 noundef %0) unnamed_addr #6 {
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
define dso_local noalias ptr @bucle_arc_alloc_sized(i32 noundef %0, i64 noundef %1) local_unnamed_addr #7 {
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

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #9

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
define dso_local noundef nonnull ptr @bucle_string_arc_from_bytes(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #8 {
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

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #14

; Function Attrs: mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @realloc(ptr allocptr noundef captures(none), i64 noundef) local_unnamed_addr #15

; Function Attrs: nofree nounwind uwtable
define dso_local nonnull ptr @pascal_string_concat(ptr noundef readonly captures(address_is_null) %0, ptr noundef readonly captures(address_is_null) %1) local_unnamed_addr #8 {
  %3 = icmp eq ptr %0, null
  br i1 %3, label %6, label %4

4:                                                ; preds = %2
  %5 = load i64, ptr %0, align 8, !tbaa !26
  br label %6

6:                                                ; preds = %2, %4
  %7 = phi i64 [ %5, %4 ], [ 0, %2 ]
  %8 = icmp eq ptr %1, null
  br i1 %8, label %11, label %9

9:                                                ; preds = %6
  %10 = load i64, ptr %1, align 8, !tbaa !26
  br label %11

11:                                               ; preds = %6, %9
  %12 = phi i64 [ %10, %9 ], [ 0, %6 ]
  %13 = add i64 %12, %7
  %14 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %13)
  %15 = getelementptr inbounds nuw i8, ptr %14, i64 16
  %16 = load ptr, ptr %15, align 8, !tbaa !20
  br i1 %3, label %20, label %17

17:                                               ; preds = %11
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %19 = load ptr, ptr %18, align 8, !tbaa !20
  br label %20

20:                                               ; preds = %11, %17
  %21 = phi ptr [ %19, %17 ], [ @kPascalEmptyStringData, %11 ]
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %16, ptr align 1 %21, i64 %7, i1 false)
  %22 = load ptr, ptr %15, align 8, !tbaa !20
  br i1 %8, label %26, label %23

23:                                               ; preds = %20
  %24 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %25 = load ptr, ptr %24, align 8, !tbaa !20
  br label %26

26:                                               ; preds = %20, %23
  %27 = phi ptr [ %25, %23 ], [ @kPascalEmptyStringData, %20 ]
  %28 = getelementptr inbounds i8, ptr %22, i64 %7
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %28, ptr align 1 %27, i64 %12, i1 false)
  %29 = load ptr, ptr %15, align 8, !tbaa !20
  %30 = getelementptr inbounds i8, ptr %29, i64 %13
  store i8 0, ptr %30, align 1, !tbaa !25
  store i64 %13, ptr %14, align 8, !tbaa !26
  ret ptr %14
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @write_cstr(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #8 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %6, label %3

3:                                                ; preds = %1
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %5 = load ptr, ptr %4, align 8, !tbaa !20
  br label %6

6:                                                ; preds = %1, %3
  %7 = phi ptr [ %5, %3 ], [ @kPascalEmptyStringData, %1 ]
  %8 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.47, ptr noundef %7) #28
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

; Function Attrs: nofree nounwind uwtable
define dso_local range(i64 0, 256) i64 @bucle_string_view_index(ptr noundef readonly captures(none) %0, i64 noundef %1, i64 noundef %2, i64 noundef %3) local_unnamed_addr #8 {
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
define internal fastcc void @string_index_error(i64 noundef %0, i64 noundef %1) unnamed_addr #19 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.47, ptr noundef nonnull @.str.6) #28
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %0) #28
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.47, ptr noundef nonnull @.str.7) #28
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %1) #28
  %putchar = tail call i32 @putchar(i32 10)
  tail call void @exit(i32 noundef 1) #31
  unreachable
}

; Function Attrs: nofree nounwind uwtable
define dso_local range(i64 0, -1) i64 @bucle_array_index(i64 noundef %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #8 {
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
define internal fastcc void @array_index_error(i64 noundef %0, i64 noundef %1, i64 noundef %2) unnamed_addr #19 {
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.47, ptr noundef nonnull @.str.5.23) #28
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %0) #28
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.47, ptr noundef nonnull @.str.6.24) #28
  %7 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %1) #28
  %8 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.47, ptr noundef nonnull @.str.7.25) #28
  %9 = add i64 %2, %1
  %10 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %9) #28
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #31
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #19 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.47, ptr noundef nonnull @.str.32) #28
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.47, ptr noundef %0) #28
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.56)
  tail call void @exit(i32 noundef 1) #31
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #19 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.47, ptr noundef nonnull @.str.2.45) #28
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.47, ptr noundef %0) #28
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.47, ptr noundef nonnull @.str.3.35) #28
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %1) #28
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.57)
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

; Function Attrs: nounwind allockind("free") uwtable
define dso_local void @bucle_pool_free(ptr allocptr noundef %0) local_unnamed_addr #21 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %64, label %3

3:                                                ; preds = %1
  %4 = getelementptr inbounds i8, ptr %0, i64 -8
  %5 = load i64, ptr %4, align 8, !tbaa !44
  %6 = icmp eq i64 %5, 5498700876338124098
  br i1 %6, label %8, label %7, !prof !45

7:                                                ; preds = %3
  tail call fastcc void @pool_foreign_block(ptr noundef nonnull @.str.43) #32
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
define internal fastcc void @pool_foreign_block(ptr noundef %0) unnamed_addr #22 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.47, ptr noundef nonnull @.str.2.45) #28
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.47, ptr noundef %0) #28
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.58)
  tail call void @exit(i32 noundef 1) #31
  unreachable
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias ptr @bucle_pool_calloc(i64 noundef %0, i64 noundef %1) local_unnamed_addr #23 {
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
declare dso_local noalias noundef ptr @calloc(i64 noundef, i64 noundef) local_unnamed_addr #24

; Function Attrs: nounwind allockind("realloc") allocsize(1) uwtable
define dso_local noalias ptr @bucle_pool_realloc(ptr allocptr noundef %0, i64 noundef %1) local_unnamed_addr #25 {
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
  tail call fastcc void @pool_foreign_block(ptr noundef nonnull @.str.1.44) #32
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
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #26

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #26

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #27

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #27

attributes #0 = { uwtable }
attributes #1 = { nofree nounwind uwtable }
attributes #2 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable }
attributes #3 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #4 = { mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #5 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #6 = { nofree nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #7 = { mustprogress nofree nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #8 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #9 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #10 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #11 = { mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #12 = { nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #13 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #14 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #15 = { mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #16 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #17 = { nofree noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #18 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #19 = { cold nofree noreturn nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #20 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(readwrite, target_mem0: none, target_mem1: none) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #21 = { nounwind allockind("free") uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #22 = { cold nofree noinline noreturn nounwind optsize uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #23 = { mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(readwrite, target_mem0: none, target_mem1: none) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #24 = { mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #25 = { nounwind allockind("realloc") allocsize(1) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #26 = { nofree nounwind }
attributes #27 = { nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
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
