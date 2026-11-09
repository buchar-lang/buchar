; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@__bucle.src.1.g = local_unnamed_addr global ptr null
@__bucle.src.6.holder = local_unnamed_addr global { ptr } zeroinitializer
@__bucle.src.8.greeters = local_unnamed_addr global [2 x ptr] zeroinitializer
@__bucle.src.1.s = local_unnamed_addr global ptr null
@.str.lit.44 = private unnamed_addr constant [4 x i8] c"ann\00", align 1
@.str.lit.57 = private unnamed_addr constant [4 x i8] c"bob\00", align 1
@.str.lit.10 = private unnamed_addr constant [7 x i8] c"hello \00", align 1
@kPascalStringTypeId = internal unnamed_addr global i32 0, align 4
@kPascalStringDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str, i64 24, ptr @pascal_string_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str = private unnamed_addr constant [7 x i8] c"string\00", align 1
@kPascalEmptyStringData = internal global [1 x i8] zeroinitializer, align 1
@.str.9 = private unnamed_addr constant [34 x i8] c"runtime error: out of memory in '\00", align 1
@.str.3 = private unnamed_addr constant [15 x i8] c"' cannot hold \00", align 1
@.str.6 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat
@.bucle_arc_site = private unnamed_addr constant [18 x i8] c"ARC type registry\00", align 1
@pool_current_page = internal unnamed_addr global [17 x ptr] zeroinitializer, align 16
@.str.16 = private unnamed_addr constant [5 x i8] c"free\00", align 1
@pool_empty_count = internal unnamed_addr global i32 0, align 4
@pool_empty_pages = internal unnamed_addr global ptr null, align 8
@.str.1.17 = private unnamed_addr constant [8 x i8] c"realloc\00", align 1
@pool_partial_pages = internal unnamed_addr global [17 x ptr] zeroinitializer, align 16
@.str.2.18 = private unnamed_addr constant [17 x i8] c"runtime error: '\00", align 1
@.str.4.20 = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@str = private unnamed_addr constant [2 x i8] c"'\00", align 1
@str.29 = private unnamed_addr constant [10 x i8] c" elements\00", align 1
@str.30 = private unnamed_addr constant [52 x i8] c"' of a block the program allocator did not allocate\00", align 1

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
  store ptr @__bucle.src.5.greet, ptr @__bucle.src.1.g, align 8
  %6 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 3)
  %7 = getelementptr inbounds nuw i8, ptr %6, i64 16
  %8 = load ptr, ptr %7, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(3) %8, ptr noundef nonnull align 1 dereferenceable(3) @.str.lit.44, i64 3, i1 false)
  %9 = load ptr, ptr %7, align 8, !tbaa !16
  %10 = getelementptr inbounds nuw i8, ptr %9, i64 3
  store i8 0, ptr %10, align 1, !tbaa !21
  store i64 3, ptr %6, align 8, !tbaa !22
  %11 = load ptr, ptr @__bucle.src.1.g, align 8
  %12 = tail call ptr %11(ptr nonnull %6)
  %13 = icmp eq ptr %12, null
  br i1 %13, label %bucle_arc_retain.exit, label %do_retain.i

do_retain.i:                                      ; preds = %pascal_strings_init.exit
  %hdr.i = getelementptr i8, ptr %12, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 4
  %14 = add i64 %rc.i, 1
  store i64 %14, ptr %hdr.i, align 4
  br label %bucle_arc_retain.exit

bucle_arc_retain.exit:                            ; preds = %pascal_strings_init.exit, %do_retain.i
  %15 = load ptr, ptr @__bucle.src.1.s, align 8
  %16 = icmp eq ptr %15, null
  br i1 %16, label %bucle_arc_release.exit, label %do_release.i

do_release.i:                                     ; preds = %bucle_arc_retain.exit
  %hdr.i1 = getelementptr i8, ptr %15, i64 -16
  %rc.i2 = load i64, ptr %hdr.i1, align 4
  %rc1.i = add i64 %rc.i2, -1
  store i64 %rc1.i, ptr %hdr.i1, align 4
  %17 = icmp eq i64 %rc1.i, 0
  br i1 %17, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %do_release.i
  %tidp.i = getelementptr i8, ptr %15, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %18 = add i32 %tid.i, -1
  %19 = icmp ult i32 %18, 63
  br i1 %19, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %20 = icmp eq ptr %desc.i, null
  br i1 %20, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %21 = icmp eq ptr %dtor.i, null
  br i1 %21, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %15)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @bucle_pool_free(ptr %hdr.i1)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %bucle_arc_retain.exit, %do_release.i, %skip_dtor.i
  store ptr %12, ptr @__bucle.src.1.s, align 8
  br i1 %13, label %bucle_arc_release.exit19, label %do_release.i3

do_release.i3:                                    ; preds = %bucle_arc_release.exit
  %hdr.i4 = getelementptr i8, ptr %12, i64 -16
  %rc.i5 = load i64, ptr %hdr.i4, align 4
  %rc1.i6 = add i64 %rc.i5, -1
  store i64 %rc1.i6, ptr %hdr.i4, align 4
  %22 = icmp eq i64 %rc1.i6, 0
  br i1 %22, label %do_free.i7, label %bucle_arc_release.exit19

do_free.i7:                                       ; preds = %do_release.i3
  %tidp.i8 = getelementptr i8, ptr %12, i64 -8
  %tid.i9 = load i32, ptr %tidp.i8, align 4
  %23 = add i32 %tid.i9, -1
  %24 = icmp ult i32 %23, 63
  br i1 %24, label %lookup_desc.i11, label %skip_dtor.i10

lookup_desc.i11:                                  ; preds = %do_free.i7
  %idx.i12 = zext nneg i32 %tid.i9 to i64
  %slot.i13 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i12
  %desc.i14 = load ptr, ptr %slot.i13, align 8
  %25 = icmp eq ptr %desc.i14, null
  br i1 %25, label %skip_dtor.i10, label %read_dtor.i15

read_dtor.i15:                                    ; preds = %lookup_desc.i11
  %dtorp.i16 = getelementptr inbounds nuw i8, ptr %desc.i14, i64 16
  %dtor.i17 = load ptr, ptr %dtorp.i16, align 8
  %26 = icmp eq ptr %dtor.i17, null
  br i1 %26, label %skip_dtor.i10, label %call_dtor.i18

call_dtor.i18:                                    ; preds = %read_dtor.i15
  tail call void %dtor.i17(ptr nonnull %12)
  br label %skip_dtor.i10

skip_dtor.i10:                                    ; preds = %call_dtor.i18, %read_dtor.i15, %lookup_desc.i11, %do_free.i7
  tail call void @bucle_pool_free(ptr %hdr.i4)
  br label %bucle_arc_release.exit19

bucle_arc_release.exit19:                         ; preds = %bucle_arc_release.exit, %do_release.i3, %skip_dtor.i10
  %hdr.i21 = getelementptr i8, ptr %6, i64 -16
  %rc.i22 = load i64, ptr %hdr.i21, align 4
  %rc1.i23 = add i64 %rc.i22, -1
  store i64 %rc1.i23, ptr %hdr.i21, align 4
  %27 = icmp eq i64 %rc1.i23, 0
  br i1 %27, label %do_free.i24, label %bucle_arc_release.exit36

do_free.i24:                                      ; preds = %bucle_arc_release.exit19
  %tidp.i25 = getelementptr i8, ptr %6, i64 -8
  %tid.i26 = load i32, ptr %tidp.i25, align 4
  %28 = add i32 %tid.i26, -1
  %29 = icmp ult i32 %28, 63
  br i1 %29, label %lookup_desc.i28, label %skip_dtor.i27

lookup_desc.i28:                                  ; preds = %do_free.i24
  %idx.i29 = zext nneg i32 %tid.i26 to i64
  %slot.i30 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i29
  %desc.i31 = load ptr, ptr %slot.i30, align 8
  %30 = icmp eq ptr %desc.i31, null
  br i1 %30, label %skip_dtor.i27, label %read_dtor.i32

read_dtor.i32:                                    ; preds = %lookup_desc.i28
  %dtorp.i33 = getelementptr inbounds nuw i8, ptr %desc.i31, i64 16
  %dtor.i34 = load ptr, ptr %dtorp.i33, align 8
  %31 = icmp eq ptr %dtor.i34, null
  br i1 %31, label %skip_dtor.i27, label %call_dtor.i35

call_dtor.i35:                                    ; preds = %read_dtor.i32
  tail call void %dtor.i34(ptr nonnull %6)
  br label %skip_dtor.i27

skip_dtor.i27:                                    ; preds = %call_dtor.i35, %read_dtor.i32, %lookup_desc.i28, %do_free.i24
  tail call void @bucle_pool_free(ptr %hdr.i21)
  br label %bucle_arc_release.exit36

bucle_arc_release.exit36:                         ; preds = %bucle_arc_release.exit19, %skip_dtor.i27
  %32 = load ptr, ptr @__bucle.src.1.s, align 8
  %33 = icmp eq ptr %32, null
  br i1 %33, label %write_cstr.exit, label %34

34:                                               ; preds = %bucle_arc_release.exit36
  %35 = getelementptr inbounds nuw i8, ptr %32, i64 16
  %36 = load ptr, ptr %35, align 8, !tbaa !16
  br label %write_cstr.exit

write_cstr.exit:                                  ; preds = %bucle_arc_release.exit36, %34
  %37 = phi ptr [ %36, %34 ], [ @kPascalEmptyStringData, %bucle_arc_release.exit36 ]
  %38 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.20, ptr noundef %37) #23
  %putchar.i = tail call i32 @putchar(i32 10)
  store ptr @__bucle.src.5.greet, ptr @__bucle.src.6.holder, align 8
  store ptr @__bucle.src.5.greet, ptr @__bucle.src.1.g, align 8
  %39 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 3)
  %40 = getelementptr inbounds nuw i8, ptr %39, i64 16
  %41 = load ptr, ptr %40, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(3) %41, ptr noundef nonnull align 1 dereferenceable(3) @.str.lit.57, i64 3, i1 false)
  %42 = load ptr, ptr %40, align 8, !tbaa !16
  %43 = getelementptr inbounds nuw i8, ptr %42, i64 3
  store i8 0, ptr %43, align 1, !tbaa !21
  store i64 3, ptr %39, align 8, !tbaa !22
  %44 = load ptr, ptr @__bucle.src.1.g, align 8
  %45 = tail call ptr %44(ptr nonnull %39)
  %46 = icmp eq ptr %45, null
  br i1 %46, label %bucle_arc_release.exit55.critedge, label %write_cstr.exit37

write_cstr.exit37:                                ; preds = %write_cstr.exit
  %47 = getelementptr inbounds nuw i8, ptr %45, i64 16
  %48 = load ptr, ptr %47, align 8, !tbaa !16
  %49 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.20, ptr noundef %48) #23
  %putchar.i38 = tail call i32 @putchar(i32 10)
  %hdr.i40 = getelementptr i8, ptr %45, i64 -16
  %rc.i41 = load i64, ptr %hdr.i40, align 8
  %rc1.i42 = add i64 %rc.i41, -1
  store i64 %rc1.i42, ptr %hdr.i40, align 8
  %50 = icmp eq i64 %rc1.i42, 0
  br i1 %50, label %do_free.i43, label %bucle_arc_release.exit55

do_free.i43:                                      ; preds = %write_cstr.exit37
  %tidp.i44 = getelementptr i8, ptr %45, i64 -8
  %tid.i45 = load i32, ptr %tidp.i44, align 4
  %51 = add i32 %tid.i45, -1
  %52 = icmp ult i32 %51, 63
  br i1 %52, label %lookup_desc.i47, label %skip_dtor.i46

lookup_desc.i47:                                  ; preds = %do_free.i43
  %idx.i48 = zext nneg i32 %tid.i45 to i64
  %slot.i49 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i48
  %desc.i50 = load ptr, ptr %slot.i49, align 8
  %53 = icmp eq ptr %desc.i50, null
  br i1 %53, label %skip_dtor.i46, label %read_dtor.i51

read_dtor.i51:                                    ; preds = %lookup_desc.i47
  %dtorp.i52 = getelementptr inbounds nuw i8, ptr %desc.i50, i64 16
  %dtor.i53 = load ptr, ptr %dtorp.i52, align 8
  %54 = icmp eq ptr %dtor.i53, null
  br i1 %54, label %skip_dtor.i46, label %call_dtor.i54

call_dtor.i54:                                    ; preds = %read_dtor.i51
  tail call void %dtor.i53(ptr nonnull %45)
  br label %skip_dtor.i46

skip_dtor.i46:                                    ; preds = %call_dtor.i54, %read_dtor.i51, %lookup_desc.i47, %do_free.i43
  tail call void @bucle_pool_free(ptr %hdr.i40)
  br label %bucle_arc_release.exit55

bucle_arc_release.exit55.critedge:                ; preds = %write_cstr.exit
  %55 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.20, ptr noundef nonnull @kPascalEmptyStringData) #23
  %putchar.i38.c = tail call i32 @putchar(i32 10)
  br label %bucle_arc_release.exit55

bucle_arc_release.exit55:                         ; preds = %bucle_arc_release.exit55.critedge, %write_cstr.exit37, %skip_dtor.i46
  %hdr.i57 = getelementptr i8, ptr %39, i64 -16
  %rc.i58 = load i64, ptr %hdr.i57, align 4
  %rc1.i59 = add i64 %rc.i58, -1
  store i64 %rc1.i59, ptr %hdr.i57, align 4
  %56 = icmp eq i64 %rc1.i59, 0
  br i1 %56, label %do_free.i60, label %bucle_arc_release.exit72

do_free.i60:                                      ; preds = %bucle_arc_release.exit55
  %tidp.i61 = getelementptr i8, ptr %39, i64 -8
  %tid.i62 = load i32, ptr %tidp.i61, align 4
  %57 = add i32 %tid.i62, -1
  %58 = icmp ult i32 %57, 63
  br i1 %58, label %lookup_desc.i64, label %skip_dtor.i63

lookup_desc.i64:                                  ; preds = %do_free.i60
  %idx.i65 = zext nneg i32 %tid.i62 to i64
  %slot.i66 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i65
  %desc.i67 = load ptr, ptr %slot.i66, align 8
  %59 = icmp eq ptr %desc.i67, null
  br i1 %59, label %skip_dtor.i63, label %read_dtor.i68

read_dtor.i68:                                    ; preds = %lookup_desc.i64
  %dtorp.i69 = getelementptr inbounds nuw i8, ptr %desc.i67, i64 16
  %dtor.i70 = load ptr, ptr %dtorp.i69, align 8
  %60 = icmp eq ptr %dtor.i70, null
  br i1 %60, label %skip_dtor.i63, label %call_dtor.i71

call_dtor.i71:                                    ; preds = %read_dtor.i68
  tail call void %dtor.i70(ptr nonnull %39)
  br label %skip_dtor.i63

skip_dtor.i63:                                    ; preds = %call_dtor.i71, %read_dtor.i68, %lookup_desc.i64, %do_free.i60
  tail call void @bucle_pool_free(ptr %hdr.i57)
  br label %bucle_arc_release.exit72

bucle_arc_release.exit72:                         ; preds = %bucle_arc_release.exit55, %skip_dtor.i63
  store ptr @__bucle.src.5.greet, ptr @__bucle.src.8.greeters, align 8
  store ptr @__bucle.src.5.twice, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.8.greeters, i64 8), align 8
  store ptr @__bucle.src.5.twice, ptr @__bucle.src.1.g, align 8
  %61 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 2)
  %62 = getelementptr inbounds nuw i8, ptr %61, i64 16
  %63 = load ptr, ptr %62, align 8, !tbaa !16
  store i16 25185, ptr %63, align 1
  %64 = load ptr, ptr %62, align 8, !tbaa !16
  %65 = getelementptr inbounds nuw i8, ptr %64, i64 2
  store i8 0, ptr %65, align 1, !tbaa !21
  store i64 2, ptr %61, align 8, !tbaa !22
  %66 = load ptr, ptr @__bucle.src.1.g, align 8
  %67 = tail call ptr %66(ptr nonnull %61)
  %68 = icmp eq ptr %67, null
  br i1 %68, label %bucle_arc_retain.exit76, label %do_retain.i73

do_retain.i73:                                    ; preds = %bucle_arc_release.exit72
  %hdr.i74 = getelementptr i8, ptr %67, i64 -16
  %rc.i75 = load i64, ptr %hdr.i74, align 4
  %69 = add i64 %rc.i75, 1
  store i64 %69, ptr %hdr.i74, align 4
  br label %bucle_arc_retain.exit76

bucle_arc_retain.exit76:                          ; preds = %bucle_arc_release.exit72, %do_retain.i73
  %70 = load ptr, ptr @__bucle.src.1.s, align 8
  %71 = icmp eq ptr %70, null
  br i1 %71, label %bucle_arc_release.exit93, label %do_release.i77

do_release.i77:                                   ; preds = %bucle_arc_retain.exit76
  %hdr.i78 = getelementptr i8, ptr %70, i64 -16
  %rc.i79 = load i64, ptr %hdr.i78, align 4
  %rc1.i80 = add i64 %rc.i79, -1
  store i64 %rc1.i80, ptr %hdr.i78, align 4
  %72 = icmp eq i64 %rc1.i80, 0
  br i1 %72, label %do_free.i81, label %bucle_arc_release.exit93

do_free.i81:                                      ; preds = %do_release.i77
  %tidp.i82 = getelementptr i8, ptr %70, i64 -8
  %tid.i83 = load i32, ptr %tidp.i82, align 4
  %73 = add i32 %tid.i83, -1
  %74 = icmp ult i32 %73, 63
  br i1 %74, label %lookup_desc.i85, label %skip_dtor.i84

lookup_desc.i85:                                  ; preds = %do_free.i81
  %idx.i86 = zext nneg i32 %tid.i83 to i64
  %slot.i87 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i86
  %desc.i88 = load ptr, ptr %slot.i87, align 8
  %75 = icmp eq ptr %desc.i88, null
  br i1 %75, label %skip_dtor.i84, label %read_dtor.i89

read_dtor.i89:                                    ; preds = %lookup_desc.i85
  %dtorp.i90 = getelementptr inbounds nuw i8, ptr %desc.i88, i64 16
  %dtor.i91 = load ptr, ptr %dtorp.i90, align 8
  %76 = icmp eq ptr %dtor.i91, null
  br i1 %76, label %skip_dtor.i84, label %call_dtor.i92

call_dtor.i92:                                    ; preds = %read_dtor.i89
  tail call void %dtor.i91(ptr nonnull %70)
  br label %skip_dtor.i84

skip_dtor.i84:                                    ; preds = %call_dtor.i92, %read_dtor.i89, %lookup_desc.i85, %do_free.i81
  tail call void @bucle_pool_free(ptr %hdr.i78)
  br label %bucle_arc_release.exit93

bucle_arc_release.exit93:                         ; preds = %bucle_arc_retain.exit76, %do_release.i77, %skip_dtor.i84
  store ptr %67, ptr @__bucle.src.1.s, align 8
  br i1 %68, label %bucle_arc_release.exit110, label %do_release.i94

do_release.i94:                                   ; preds = %bucle_arc_release.exit93
  %hdr.i95 = getelementptr i8, ptr %67, i64 -16
  %rc.i96 = load i64, ptr %hdr.i95, align 4
  %rc1.i97 = add i64 %rc.i96, -1
  store i64 %rc1.i97, ptr %hdr.i95, align 4
  %77 = icmp eq i64 %rc1.i97, 0
  br i1 %77, label %do_free.i98, label %bucle_arc_release.exit110

do_free.i98:                                      ; preds = %do_release.i94
  %tidp.i99 = getelementptr i8, ptr %67, i64 -8
  %tid.i100 = load i32, ptr %tidp.i99, align 4
  %78 = add i32 %tid.i100, -1
  %79 = icmp ult i32 %78, 63
  br i1 %79, label %lookup_desc.i102, label %skip_dtor.i101

lookup_desc.i102:                                 ; preds = %do_free.i98
  %idx.i103 = zext nneg i32 %tid.i100 to i64
  %slot.i104 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i103
  %desc.i105 = load ptr, ptr %slot.i104, align 8
  %80 = icmp eq ptr %desc.i105, null
  br i1 %80, label %skip_dtor.i101, label %read_dtor.i106

read_dtor.i106:                                   ; preds = %lookup_desc.i102
  %dtorp.i107 = getelementptr inbounds nuw i8, ptr %desc.i105, i64 16
  %dtor.i108 = load ptr, ptr %dtorp.i107, align 8
  %81 = icmp eq ptr %dtor.i108, null
  br i1 %81, label %skip_dtor.i101, label %call_dtor.i109

call_dtor.i109:                                   ; preds = %read_dtor.i106
  tail call void %dtor.i108(ptr nonnull %67)
  br label %skip_dtor.i101

skip_dtor.i101:                                   ; preds = %call_dtor.i109, %read_dtor.i106, %lookup_desc.i102, %do_free.i98
  tail call void @bucle_pool_free(ptr %hdr.i95)
  br label %bucle_arc_release.exit110

bucle_arc_release.exit110:                        ; preds = %bucle_arc_release.exit93, %do_release.i94, %skip_dtor.i101
  %hdr.i112 = getelementptr i8, ptr %61, i64 -16
  %rc.i113 = load i64, ptr %hdr.i112, align 4
  %rc1.i114 = add i64 %rc.i113, -1
  store i64 %rc1.i114, ptr %hdr.i112, align 4
  %82 = icmp eq i64 %rc1.i114, 0
  br i1 %82, label %do_free.i115, label %bucle_arc_release.exit127

do_free.i115:                                     ; preds = %bucle_arc_release.exit110
  %tidp.i116 = getelementptr i8, ptr %61, i64 -8
  %tid.i117 = load i32, ptr %tidp.i116, align 4
  %83 = add i32 %tid.i117, -1
  %84 = icmp ult i32 %83, 63
  br i1 %84, label %lookup_desc.i119, label %skip_dtor.i118

lookup_desc.i119:                                 ; preds = %do_free.i115
  %idx.i120 = zext nneg i32 %tid.i117 to i64
  %slot.i121 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i120
  %desc.i122 = load ptr, ptr %slot.i121, align 8
  %85 = icmp eq ptr %desc.i122, null
  br i1 %85, label %skip_dtor.i118, label %read_dtor.i123

read_dtor.i123:                                   ; preds = %lookup_desc.i119
  %dtorp.i124 = getelementptr inbounds nuw i8, ptr %desc.i122, i64 16
  %dtor.i125 = load ptr, ptr %dtorp.i124, align 8
  %86 = icmp eq ptr %dtor.i125, null
  br i1 %86, label %skip_dtor.i118, label %call_dtor.i126

call_dtor.i126:                                   ; preds = %read_dtor.i123
  tail call void %dtor.i125(ptr nonnull %61)
  br label %skip_dtor.i118

skip_dtor.i118:                                   ; preds = %call_dtor.i126, %read_dtor.i123, %lookup_desc.i119, %do_free.i115
  tail call void @bucle_pool_free(ptr %hdr.i112)
  br label %bucle_arc_release.exit127

bucle_arc_release.exit127:                        ; preds = %bucle_arc_release.exit110, %skip_dtor.i118
  %87 = load ptr, ptr @__bucle.src.1.s, align 8
  %88 = icmp eq ptr %87, null
  br i1 %88, label %write_cstr.exit128, label %89

89:                                               ; preds = %bucle_arc_release.exit127
  %90 = getelementptr inbounds nuw i8, ptr %87, i64 16
  %91 = load ptr, ptr %90, align 8, !tbaa !16
  br label %write_cstr.exit128

write_cstr.exit128:                               ; preds = %bucle_arc_release.exit127, %89
  %92 = phi ptr [ %91, %89 ], [ @kPascalEmptyStringData, %bucle_arc_release.exit127 ]
  %93 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.20, ptr noundef %92) #23
  %putchar.i129 = tail call i32 @putchar(i32 10)
  %94 = load ptr, ptr @__bucle.src.8.greeters, align 8
  store ptr %94, ptr @__bucle.src.1.g, align 8
  %95 = load ptr, ptr @__bucle.src.1.s, align 8
  %96 = tail call ptr %94(ptr %95)
  %97 = icmp eq ptr %96, null
  br i1 %97, label %bucle_arc_release.exit148.critedge, label %write_cstr.exit130

write_cstr.exit130:                               ; preds = %write_cstr.exit128
  %98 = getelementptr inbounds nuw i8, ptr %96, i64 16
  %99 = load ptr, ptr %98, align 8, !tbaa !16
  %100 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.20, ptr noundef %99) #23
  %putchar.i131 = tail call i32 @putchar(i32 10)
  %hdr.i133 = getelementptr i8, ptr %96, i64 -16
  %rc.i134 = load i64, ptr %hdr.i133, align 8
  %rc1.i135 = add i64 %rc.i134, -1
  store i64 %rc1.i135, ptr %hdr.i133, align 8
  %101 = icmp eq i64 %rc1.i135, 0
  br i1 %101, label %do_free.i136, label %bucle_arc_release.exit148

do_free.i136:                                     ; preds = %write_cstr.exit130
  %tidp.i137 = getelementptr i8, ptr %96, i64 -8
  %tid.i138 = load i32, ptr %tidp.i137, align 4
  %102 = add i32 %tid.i138, -1
  %103 = icmp ult i32 %102, 63
  br i1 %103, label %lookup_desc.i140, label %skip_dtor.i139

lookup_desc.i140:                                 ; preds = %do_free.i136
  %idx.i141 = zext nneg i32 %tid.i138 to i64
  %slot.i142 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i141
  %desc.i143 = load ptr, ptr %slot.i142, align 8
  %104 = icmp eq ptr %desc.i143, null
  br i1 %104, label %skip_dtor.i139, label %read_dtor.i144

read_dtor.i144:                                   ; preds = %lookup_desc.i140
  %dtorp.i145 = getelementptr inbounds nuw i8, ptr %desc.i143, i64 16
  %dtor.i146 = load ptr, ptr %dtorp.i145, align 8
  %105 = icmp eq ptr %dtor.i146, null
  br i1 %105, label %skip_dtor.i139, label %call_dtor.i147

call_dtor.i147:                                   ; preds = %read_dtor.i144
  tail call void %dtor.i146(ptr nonnull %96)
  br label %skip_dtor.i139

skip_dtor.i139:                                   ; preds = %call_dtor.i147, %read_dtor.i144, %lookup_desc.i140, %do_free.i136
  tail call void @bucle_pool_free(ptr %hdr.i133)
  br label %bucle_arc_release.exit148

bucle_arc_release.exit148.critedge:               ; preds = %write_cstr.exit128
  %106 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.20, ptr noundef nonnull @kPascalEmptyStringData) #23
  %putchar.i131.c = tail call i32 @putchar(i32 10)
  br label %bucle_arc_release.exit148

bucle_arc_release.exit148:                        ; preds = %bucle_arc_release.exit148.critedge, %write_cstr.exit130, %skip_dtor.i139
  %107 = load ptr, ptr @__bucle.src.1.s, align 8
  %108 = icmp eq ptr %107, null
  br i1 %108, label %bucle_arc_release.exit165, label %do_release.i149

do_release.i149:                                  ; preds = %bucle_arc_release.exit148
  %hdr.i150 = getelementptr i8, ptr %107, i64 -16
  %rc.i151 = load i64, ptr %hdr.i150, align 4
  %rc1.i152 = add i64 %rc.i151, -1
  store i64 %rc1.i152, ptr %hdr.i150, align 4
  %109 = icmp eq i64 %rc1.i152, 0
  br i1 %109, label %do_free.i153, label %bucle_arc_release.exit165

do_free.i153:                                     ; preds = %do_release.i149
  %tidp.i154 = getelementptr i8, ptr %107, i64 -8
  %tid.i155 = load i32, ptr %tidp.i154, align 4
  %110 = add i32 %tid.i155, -1
  %111 = icmp ult i32 %110, 63
  br i1 %111, label %lookup_desc.i157, label %skip_dtor.i156

lookup_desc.i157:                                 ; preds = %do_free.i153
  %idx.i158 = zext nneg i32 %tid.i155 to i64
  %slot.i159 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i158
  %desc.i160 = load ptr, ptr %slot.i159, align 8
  %112 = icmp eq ptr %desc.i160, null
  br i1 %112, label %skip_dtor.i156, label %read_dtor.i161

read_dtor.i161:                                   ; preds = %lookup_desc.i157
  %dtorp.i162 = getelementptr inbounds nuw i8, ptr %desc.i160, i64 16
  %dtor.i163 = load ptr, ptr %dtorp.i162, align 8
  %113 = icmp eq ptr %dtor.i163, null
  br i1 %113, label %skip_dtor.i156, label %call_dtor.i164

call_dtor.i164:                                   ; preds = %read_dtor.i161
  tail call void %dtor.i163(ptr nonnull %107)
  br label %skip_dtor.i156

skip_dtor.i156:                                   ; preds = %call_dtor.i164, %read_dtor.i161, %lookup_desc.i157, %do_free.i153
  tail call void @bucle_pool_free(ptr %hdr.i150)
  br label %bucle_arc_release.exit165

bucle_arc_release.exit165:                        ; preds = %bucle_arc_release.exit148, %do_release.i149, %skip_dtor.i156
  ret i32 0
}

; Function Attrs: uwtable
define internal noundef nonnull ptr @__bucle.src.5.twice(ptr %0) #0 {
entry:
  %1 = icmp eq ptr %0, null
  br i1 %1, label %.thread51, label %4

.thread51:                                        ; preds = %entry
  %2 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 0)
  %3 = getelementptr inbounds nuw i8, ptr %2, i64 16
  br label %pascal_string_concat.exit

4:                                                ; preds = %entry
  %hdr.i = getelementptr i8, ptr %0, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 4
  %5 = add i64 %rc.i, 2
  store i64 %5, ptr %hdr.i, align 4
  %6 = load i64, ptr %0, align 8, !tbaa !22
  %7 = shl i64 %6, 1
  %8 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %7)
  %9 = getelementptr inbounds nuw i8, ptr %8, i64 16
  %10 = load ptr, ptr %9, align 8, !tbaa !16
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %12 = load ptr, ptr %11, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %10, ptr align 1 %12, i64 %6, i1 false)
  %13 = load ptr, ptr %11, align 8, !tbaa !16
  br label %pascal_string_concat.exit

pascal_string_concat.exit:                        ; preds = %.thread51, %4
  %14 = phi i64 [ %6, %4 ], [ 0, %.thread51 ]
  %15 = phi i64 [ %7, %4 ], [ 0, %.thread51 ]
  %16 = phi ptr [ %8, %4 ], [ %2, %.thread51 ]
  %17 = phi ptr [ %9, %4 ], [ %3, %.thread51 ]
  %18 = phi ptr [ %13, %4 ], [ @kPascalEmptyStringData, %.thread51 ]
  %19 = load ptr, ptr %17, align 8, !tbaa !16
  %20 = getelementptr inbounds i8, ptr %19, i64 %14
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %20, ptr align 1 %18, i64 %14, i1 false)
  %21 = load ptr, ptr %17, align 8, !tbaa !16
  %22 = getelementptr inbounds i8, ptr %21, i64 %15
  store i8 0, ptr %22, align 1, !tbaa !21
  store i64 %15, ptr %16, align 8, !tbaa !22
  %hdr.i12 = getelementptr i8, ptr %16, i64 -16
  %rc.i13 = load i64, ptr %hdr.i12, align 8
  %23 = add i64 %rc.i13, 1
  store i64 %23, ptr %hdr.i12, align 8
  br i1 %1, label %bucle_arc_release.exit, label %do_release.i

do_release.i:                                     ; preds = %pascal_string_concat.exit
  %hdr.i14 = getelementptr i8, ptr %0, i64 -16
  %rc.i15 = load i64, ptr %hdr.i14, align 4
  %rc1.i = add i64 %rc.i15, -1
  store i64 %rc1.i, ptr %hdr.i14, align 4
  %24 = icmp eq i64 %rc1.i, 0
  br i1 %24, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %do_release.i
  %tidp.i = getelementptr i8, ptr %0, i64 -8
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
  tail call void %dtor.i(ptr nonnull %0)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @bucle_pool_free(ptr %hdr.i14)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %pascal_string_concat.exit, %do_release.i, %skip_dtor.i
  %rc.i18 = load i64, ptr %hdr.i12, align 4
  %rc1.i19 = add i64 %rc.i18, -1
  store i64 %rc1.i19, ptr %hdr.i12, align 4
  %29 = icmp eq i64 %rc1.i19, 0
  br i1 %29, label %do_free.i20, label %bucle_arc_release.exit32

do_free.i20:                                      ; preds = %bucle_arc_release.exit
  %tidp.i21 = getelementptr i8, ptr %16, i64 -8
  %tid.i22 = load i32, ptr %tidp.i21, align 4
  %30 = add i32 %tid.i22, -1
  %31 = icmp ult i32 %30, 63
  br i1 %31, label %lookup_desc.i24, label %skip_dtor.i23

lookup_desc.i24:                                  ; preds = %do_free.i20
  %idx.i25 = zext nneg i32 %tid.i22 to i64
  %slot.i26 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i25
  %desc.i27 = load ptr, ptr %slot.i26, align 8
  %32 = icmp eq ptr %desc.i27, null
  br i1 %32, label %skip_dtor.i23, label %read_dtor.i28

read_dtor.i28:                                    ; preds = %lookup_desc.i24
  %dtorp.i29 = getelementptr inbounds nuw i8, ptr %desc.i27, i64 16
  %dtor.i30 = load ptr, ptr %dtorp.i29, align 8
  %33 = icmp eq ptr %dtor.i30, null
  br i1 %33, label %skip_dtor.i23, label %call_dtor.i31

call_dtor.i31:                                    ; preds = %read_dtor.i28
  tail call void %dtor.i30(ptr nonnull %16)
  br label %skip_dtor.i23

skip_dtor.i23:                                    ; preds = %call_dtor.i31, %read_dtor.i28, %lookup_desc.i24, %do_free.i20
  tail call void @bucle_pool_free(ptr %hdr.i12)
  br label %bucle_arc_release.exit32

bucle_arc_release.exit32:                         ; preds = %bucle_arc_release.exit, %skip_dtor.i23
  br i1 %1, label %bucle_arc_release.exit49, label %do_release.i33

do_release.i33:                                   ; preds = %bucle_arc_release.exit32
  %hdr.i34 = getelementptr i8, ptr %0, i64 -16
  %rc.i35 = load i64, ptr %hdr.i34, align 4
  %rc1.i36 = add i64 %rc.i35, -1
  store i64 %rc1.i36, ptr %hdr.i34, align 4
  %34 = icmp eq i64 %rc1.i36, 0
  br i1 %34, label %do_free.i37, label %bucle_arc_release.exit49

do_free.i37:                                      ; preds = %do_release.i33
  %tidp.i38 = getelementptr i8, ptr %0, i64 -8
  %tid.i39 = load i32, ptr %tidp.i38, align 4
  %35 = add i32 %tid.i39, -1
  %36 = icmp ult i32 %35, 63
  br i1 %36, label %lookup_desc.i41, label %skip_dtor.i40

lookup_desc.i41:                                  ; preds = %do_free.i37
  %idx.i42 = zext nneg i32 %tid.i39 to i64
  %slot.i43 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i42
  %desc.i44 = load ptr, ptr %slot.i43, align 8
  %37 = icmp eq ptr %desc.i44, null
  br i1 %37, label %skip_dtor.i40, label %read_dtor.i45

read_dtor.i45:                                    ; preds = %lookup_desc.i41
  %dtorp.i46 = getelementptr inbounds nuw i8, ptr %desc.i44, i64 16
  %dtor.i47 = load ptr, ptr %dtorp.i46, align 8
  %38 = icmp eq ptr %dtor.i47, null
  br i1 %38, label %skip_dtor.i40, label %call_dtor.i48

call_dtor.i48:                                    ; preds = %read_dtor.i45
  tail call void %dtor.i47(ptr nonnull %0)
  br label %skip_dtor.i40

skip_dtor.i40:                                    ; preds = %call_dtor.i48, %read_dtor.i45, %lookup_desc.i41, %do_free.i37
  tail call void @bucle_pool_free(ptr %hdr.i34)
  br label %bucle_arc_release.exit49

bucle_arc_release.exit49:                         ; preds = %bucle_arc_release.exit32, %do_release.i33, %skip_dtor.i40
  ret ptr %16
}

; Function Attrs: uwtable
define internal noundef nonnull ptr @__bucle.src.5.greet(ptr %0) #0 {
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
  %3 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 6)
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 16
  %5 = load ptr, ptr %4, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(6) %5, ptr noundef nonnull align 1 dereferenceable(6) @.str.lit.10, i64 6, i1 false)
  %6 = load ptr, ptr %4, align 8, !tbaa !16
  %7 = getelementptr inbounds nuw i8, ptr %6, i64 6
  store i8 0, ptr %7, align 1, !tbaa !21
  store i64 6, ptr %3, align 8, !tbaa !22
  br i1 %1, label %10, label %8

8:                                                ; preds = %bucle_arc_retain.exit
  %9 = load i64, ptr %0, align 8, !tbaa !22
  br label %10

10:                                               ; preds = %8, %bucle_arc_retain.exit
  %11 = phi i64 [ %9, %8 ], [ 0, %bucle_arc_retain.exit ]
  %12 = add i64 %11, 6
  %13 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %12)
  %14 = getelementptr inbounds nuw i8, ptr %13, i64 16
  %15 = load ptr, ptr %14, align 8, !tbaa !16
  %16 = load ptr, ptr %4, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(6) %15, ptr noundef nonnull align 1 dereferenceable(6) %16, i64 6, i1 false)
  %17 = load ptr, ptr %14, align 8, !tbaa !16
  br i1 %1, label %pascal_string_concat.exit, label %18

18:                                               ; preds = %10
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %20 = load ptr, ptr %19, align 8, !tbaa !16
  br label %pascal_string_concat.exit

pascal_string_concat.exit:                        ; preds = %10, %18
  %21 = phi ptr [ %20, %18 ], [ @kPascalEmptyStringData, %10 ]
  %22 = getelementptr inbounds nuw i8, ptr %17, i64 6
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %22, ptr align 1 %21, i64 %11, i1 false)
  %23 = load ptr, ptr %14, align 8, !tbaa !16
  %24 = getelementptr inbounds i8, ptr %23, i64 %12
  store i8 0, ptr %24, align 1, !tbaa !21
  store i64 %12, ptr %13, align 8, !tbaa !22
  %hdr.i8 = getelementptr i8, ptr %13, i64 -16
  %rc.i9 = load i64, ptr %hdr.i8, align 8
  %25 = icmp eq i64 %rc.i9, 0
  br i1 %25, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %pascal_string_concat.exit
  %tidp.i = getelementptr i8, ptr %13, i64 -8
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
  tail call void %dtor.i(ptr nonnull %13)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @bucle_pool_free(ptr %hdr.i8)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %pascal_string_concat.exit, %skip_dtor.i
  %hdr.i12 = getelementptr i8, ptr %3, i64 -16
  %rc.i13 = load i64, ptr %hdr.i12, align 4
  %rc1.i14 = add i64 %rc.i13, -1
  store i64 %rc1.i14, ptr %hdr.i12, align 4
  %30 = icmp eq i64 %rc1.i14, 0
  br i1 %30, label %do_free.i15, label %bucle_arc_release.exit27

do_free.i15:                                      ; preds = %bucle_arc_release.exit
  %tidp.i16 = getelementptr i8, ptr %3, i64 -8
  %tid.i17 = load i32, ptr %tidp.i16, align 4
  %31 = add i32 %tid.i17, -1
  %32 = icmp ult i32 %31, 63
  br i1 %32, label %lookup_desc.i19, label %skip_dtor.i18

lookup_desc.i19:                                  ; preds = %do_free.i15
  %idx.i20 = zext nneg i32 %tid.i17 to i64
  %slot.i21 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i20
  %desc.i22 = load ptr, ptr %slot.i21, align 8
  %33 = icmp eq ptr %desc.i22, null
  br i1 %33, label %skip_dtor.i18, label %read_dtor.i23

read_dtor.i23:                                    ; preds = %lookup_desc.i19
  %dtorp.i24 = getelementptr inbounds nuw i8, ptr %desc.i22, i64 16
  %dtor.i25 = load ptr, ptr %dtorp.i24, align 8
  %34 = icmp eq ptr %dtor.i25, null
  br i1 %34, label %skip_dtor.i18, label %call_dtor.i26

call_dtor.i26:                                    ; preds = %read_dtor.i23
  tail call void %dtor.i25(ptr nonnull %3)
  br label %skip_dtor.i18

skip_dtor.i18:                                    ; preds = %call_dtor.i26, %read_dtor.i23, %lookup_desc.i19, %do_free.i15
  tail call void @bucle_pool_free(ptr %hdr.i12)
  br label %bucle_arc_release.exit27

bucle_arc_release.exit27:                         ; preds = %bucle_arc_release.exit, %skip_dtor.i18
  %35 = load ptr, ptr %14, align 8, !tbaa !16
  %36 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.20, ptr noundef %35) #23
  %putchar.i = tail call i32 @putchar(i32 10)
  %37 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %38 = getelementptr inbounds nuw i8, ptr %37, i64 16
  %39 = load ptr, ptr %38, align 8, !tbaa !16
  store i8 33, ptr %39, align 1
  %40 = load ptr, ptr %38, align 8, !tbaa !16
  %41 = getelementptr inbounds nuw i8, ptr %40, i64 1
  store i8 0, ptr %41, align 1, !tbaa !21
  store i64 1, ptr %37, align 8, !tbaa !22
  %42 = load i64, ptr %13, align 8, !tbaa !22
  %43 = add i64 %42, 1
  %44 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %43)
  %45 = getelementptr inbounds nuw i8, ptr %44, i64 16
  %46 = load ptr, ptr %45, align 8, !tbaa !16
  %47 = load ptr, ptr %14, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %46, ptr align 1 %47, i64 %42, i1 false)
  %48 = load ptr, ptr %45, align 8, !tbaa !16
  %49 = load ptr, ptr %38, align 8, !tbaa !16
  %50 = getelementptr inbounds i8, ptr %48, i64 %42
  %51 = load i8, ptr %49, align 1
  store i8 %51, ptr %50, align 1
  %52 = load ptr, ptr %45, align 8, !tbaa !16
  %53 = getelementptr inbounds i8, ptr %52, i64 %43
  store i8 0, ptr %53, align 1, !tbaa !21
  store i64 %43, ptr %44, align 8, !tbaa !22
  %hdr.i29 = getelementptr i8, ptr %44, i64 -16
  %rc.i30 = load i64, ptr %hdr.i29, align 8
  %54 = add i64 %rc.i30, 1
  store i64 %54, ptr %hdr.i29, align 8
  %rc.i32 = load i64, ptr %hdr.i8, align 8
  %rc1.i33 = add i64 %rc.i32, -1
  store i64 %rc1.i33, ptr %hdr.i8, align 8
  %55 = icmp eq i64 %rc1.i33, 0
  br i1 %55, label %do_free.i34, label %bucle_arc_release.exit46

do_free.i34:                                      ; preds = %bucle_arc_release.exit27
  %tidp.i35 = getelementptr i8, ptr %13, i64 -8
  %tid.i36 = load i32, ptr %tidp.i35, align 4
  %56 = add i32 %tid.i36, -1
  %57 = icmp ult i32 %56, 63
  br i1 %57, label %lookup_desc.i38, label %skip_dtor.i37

lookup_desc.i38:                                  ; preds = %do_free.i34
  %idx.i39 = zext nneg i32 %tid.i36 to i64
  %slot.i40 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i39
  %desc.i41 = load ptr, ptr %slot.i40, align 8
  %58 = icmp eq ptr %desc.i41, null
  br i1 %58, label %skip_dtor.i37, label %read_dtor.i42

read_dtor.i42:                                    ; preds = %lookup_desc.i38
  %dtorp.i43 = getelementptr inbounds nuw i8, ptr %desc.i41, i64 16
  %dtor.i44 = load ptr, ptr %dtorp.i43, align 8
  %59 = icmp eq ptr %dtor.i44, null
  br i1 %59, label %skip_dtor.i37, label %call_dtor.i45

call_dtor.i45:                                    ; preds = %read_dtor.i42
  tail call void %dtor.i44(ptr nonnull %13)
  br label %skip_dtor.i37

skip_dtor.i37:                                    ; preds = %call_dtor.i45, %read_dtor.i42, %lookup_desc.i38, %do_free.i34
  tail call void @bucle_pool_free(ptr %hdr.i8)
  br label %bucle_arc_release.exit46

bucle_arc_release.exit46:                         ; preds = %bucle_arc_release.exit27, %skip_dtor.i37
  %rc.i48 = load i64, ptr %hdr.i29, align 4
  %rc1.i49 = add i64 %rc.i48, -1
  store i64 %rc1.i49, ptr %hdr.i29, align 4
  %60 = icmp eq i64 %rc1.i49, 0
  br i1 %60, label %do_free.i50, label %bucle_arc_release.exit62

do_free.i50:                                      ; preds = %bucle_arc_release.exit46
  %tidp.i51 = getelementptr i8, ptr %44, i64 -8
  %tid.i52 = load i32, ptr %tidp.i51, align 4
  %61 = add i32 %tid.i52, -1
  %62 = icmp ult i32 %61, 63
  br i1 %62, label %lookup_desc.i54, label %skip_dtor.i53

lookup_desc.i54:                                  ; preds = %do_free.i50
  %idx.i55 = zext nneg i32 %tid.i52 to i64
  %slot.i56 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i55
  %desc.i57 = load ptr, ptr %slot.i56, align 8
  %63 = icmp eq ptr %desc.i57, null
  br i1 %63, label %skip_dtor.i53, label %read_dtor.i58

read_dtor.i58:                                    ; preds = %lookup_desc.i54
  %dtorp.i59 = getelementptr inbounds nuw i8, ptr %desc.i57, i64 16
  %dtor.i60 = load ptr, ptr %dtorp.i59, align 8
  %64 = icmp eq ptr %dtor.i60, null
  br i1 %64, label %skip_dtor.i53, label %call_dtor.i61

call_dtor.i61:                                    ; preds = %read_dtor.i58
  tail call void %dtor.i60(ptr nonnull %44)
  br label %skip_dtor.i53

skip_dtor.i53:                                    ; preds = %call_dtor.i61, %read_dtor.i58, %lookup_desc.i54, %do_free.i50
  tail call void @bucle_pool_free(ptr %hdr.i29)
  br label %bucle_arc_release.exit62

bucle_arc_release.exit62:                         ; preds = %bucle_arc_release.exit46, %skip_dtor.i53
  %hdr.i63 = getelementptr i8, ptr %37, i64 -16
  %rc.i64 = load i64, ptr %hdr.i63, align 4
  %rc1.i65 = add i64 %rc.i64, -1
  store i64 %rc1.i65, ptr %hdr.i63, align 4
  %65 = icmp eq i64 %rc1.i65, 0
  br i1 %65, label %do_free.i66, label %bucle_arc_release.exit78

do_free.i66:                                      ; preds = %bucle_arc_release.exit62
  %tidp.i67 = getelementptr i8, ptr %37, i64 -8
  %tid.i68 = load i32, ptr %tidp.i67, align 4
  %66 = add i32 %tid.i68, -1
  %67 = icmp ult i32 %66, 63
  br i1 %67, label %lookup_desc.i70, label %skip_dtor.i69

lookup_desc.i70:                                  ; preds = %do_free.i66
  %idx.i71 = zext nneg i32 %tid.i68 to i64
  %slot.i72 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i71
  %desc.i73 = load ptr, ptr %slot.i72, align 8
  %68 = icmp eq ptr %desc.i73, null
  br i1 %68, label %skip_dtor.i69, label %read_dtor.i74

read_dtor.i74:                                    ; preds = %lookup_desc.i70
  %dtorp.i75 = getelementptr inbounds nuw i8, ptr %desc.i73, i64 16
  %dtor.i76 = load ptr, ptr %dtorp.i75, align 8
  %69 = icmp eq ptr %dtor.i76, null
  br i1 %69, label %skip_dtor.i69, label %call_dtor.i77

call_dtor.i77:                                    ; preds = %read_dtor.i74
  tail call void %dtor.i76(ptr nonnull %37)
  br label %skip_dtor.i69

skip_dtor.i69:                                    ; preds = %call_dtor.i77, %read_dtor.i74, %lookup_desc.i70, %do_free.i66
  tail call void @bucle_pool_free(ptr %hdr.i63)
  br label %bucle_arc_release.exit78

bucle_arc_release.exit78:                         ; preds = %bucle_arc_release.exit62, %skip_dtor.i69
  br i1 %1, label %bucle_arc_release.exit94, label %do_release.i

do_release.i:                                     ; preds = %bucle_arc_release.exit78
  %hdr.i79 = getelementptr i8, ptr %0, i64 -16
  %rc.i80 = load i64, ptr %hdr.i79, align 4
  %rc1.i81 = add i64 %rc.i80, -1
  store i64 %rc1.i81, ptr %hdr.i79, align 4
  %70 = icmp eq i64 %rc1.i81, 0
  br i1 %70, label %do_free.i82, label %bucle_arc_release.exit94

do_free.i82:                                      ; preds = %do_release.i
  %tidp.i83 = getelementptr i8, ptr %0, i64 -8
  %tid.i84 = load i32, ptr %tidp.i83, align 4
  %71 = add i32 %tid.i84, -1
  %72 = icmp ult i32 %71, 63
  br i1 %72, label %lookup_desc.i86, label %skip_dtor.i85

lookup_desc.i86:                                  ; preds = %do_free.i82
  %idx.i87 = zext nneg i32 %tid.i84 to i64
  %slot.i88 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i87
  %desc.i89 = load ptr, ptr %slot.i88, align 8
  %73 = icmp eq ptr %desc.i89, null
  br i1 %73, label %skip_dtor.i85, label %read_dtor.i90

read_dtor.i90:                                    ; preds = %lookup_desc.i86
  %dtorp.i91 = getelementptr inbounds nuw i8, ptr %desc.i89, i64 16
  %dtor.i92 = load ptr, ptr %dtorp.i91, align 8
  %74 = icmp eq ptr %dtor.i92, null
  br i1 %74, label %skip_dtor.i85, label %call_dtor.i93

call_dtor.i93:                                    ; preds = %read_dtor.i90
  tail call void %dtor.i92(ptr nonnull %0)
  br label %skip_dtor.i85

skip_dtor.i85:                                    ; preds = %call_dtor.i93, %read_dtor.i90, %lookup_desc.i86, %do_free.i82
  tail call void @bucle_pool_free(ptr %hdr.i79)
  br label %bucle_arc_release.exit94

bucle_arc_release.exit94:                         ; preds = %bucle_arc_release.exit78, %do_release.i, %skip_dtor.i85
  ret ptr %44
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
  store i32 %count.i, ptr @kPascalStringTypeId, align 4, !tbaa !7
  br label %8

8:                                                ; preds = %1, %bucle_arc_register_type.exit
  %9 = phi i32 [ %2, %1 ], [ %count.i, %bucle_arc_register_type.exit ]
  %10 = icmp ugt i64 %0, 9223372036854775750
  br i1 %10, label %11, label %12

11:                                               ; preds = %8
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str, i64 noundef %0) #23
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #23
  unreachable

23:                                               ; preds = %bucle_arc_alloc_sized.exit
  store i64 0, ptr %payload.i, align 8, !tbaa !22
  %24 = add nsw i64 %14, -41
  %25 = getelementptr i8, ptr %hdr.i, i64 24
  store i64 %24, ptr %25, align 8, !tbaa !23
  %26 = getelementptr i8, ptr %hdr.i, i64 40
  %27 = getelementptr i8, ptr %hdr.i, i64 32
  store ptr %26, ptr %27, align 8, !tbaa !16
  store i8 0, ptr %26, align 8, !tbaa !21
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
  %5 = load ptr, ptr %4, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %5, ptr align 1 %0, i64 %1, i1 false)
  %6 = load ptr, ptr %4, align 8, !tbaa !16
  %7 = getelementptr inbounds i8, ptr %6, i64 %1
  store i8 0, ptr %7, align 1, !tbaa !21
  store i64 %1, ptr %3, align 8, !tbaa !22
  ret ptr %3
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #8

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umax.i64(i64, i64) #9

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #10

; Function Attrs: mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @realloc(ptr allocptr noundef captures(none), i64 noundef) local_unnamed_addr #11

; Function Attrs: nofree nounwind uwtable
define dso_local nonnull ptr @pascal_string_concat(ptr noundef readonly captures(address_is_null) %0, ptr noundef readonly captures(address_is_null) %1) local_unnamed_addr #7 {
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
define dso_local void @write_cstr(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #7 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %6, label %3

3:                                                ; preds = %1
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %5 = load ptr, ptr %4, align 8, !tbaa !16
  br label %6

6:                                                ; preds = %1, %3
  %7 = phi ptr [ %5, %3 ], [ @kPascalEmptyStringData, %1 ]
  %8 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.20, ptr noundef %7) #23
  ret void
}

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #12

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #13 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.20, ptr noundef nonnull @.str.9) #23
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.20, ptr noundef %0) #23
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #24
  unreachable
}

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #14

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #13 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.20, ptr noundef nonnull @.str.2.18) #23
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.20, ptr noundef %0) #23
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.20, ptr noundef nonnull @.str.3) #23
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6, i64 noundef %1) #23
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.29)
  tail call void @exit(i32 noundef 1) #24
  unreachable
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias ptr @bucle_pool_malloc(i64 noundef %0) local_unnamed_addr #15 {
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

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #16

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
  tail call fastcc void @pool_foreign_block(ptr noundef nonnull @.str.16) #26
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
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.20, ptr noundef nonnull @.str.2.18) #23
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.20, ptr noundef %0) #23
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.30)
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
declare { i64, i1 } @llvm.umul.with.overflow.i64(i64, i64) #9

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
  tail call fastcc void @pool_foreign_block(ptr noundef nonnull @.str.1.17) #26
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
attributes #2 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable }
attributes #3 = { mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #4 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #5 = { nofree nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #6 = { mustprogress nofree nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #7 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #8 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #9 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #10 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #11 = { mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #12 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #13 = { cold nofree noreturn nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #14 = { nofree noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #15 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(readwrite, target_mem0: none, target_mem1: none) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #16 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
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
!21 = !{!9, !9, i64 0}
!22 = !{!17, !18, i64 0}
!23 = !{!17, !18, i64 8}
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
