; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@__bucle.src.1.s = local_unnamed_addr global ptr null
@__bucle.src.1.n = local_unnamed_addr global i64 0
@.str.lit.11 = private unnamed_addr constant [6 x i8] c"Hello\00", align 1
@.str.lit.14 = private unnamed_addr constant [8 x i8] c", world\00", align 1
@.str.lit.39 = private unnamed_addr constant [6 x i8] c"world\00", align 1
@.str.lit.47 = private unnamed_addr constant [4 x i8] c"xyz\00", align 1
@.str.lit.50 = private unnamed_addr constant [13 x i8] c"Hello, world\00", align 1
@kPascalStringTypeId = internal unnamed_addr global i32 0, align 4
@kPascalStringDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str, i64 24, ptr @pascal_string_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str = private unnamed_addr constant [7 x i8] c"string\00", align 1
@kPascalEmptyStringData = internal global [1 x i8] zeroinitializer, align 1
@.str.15 = private unnamed_addr constant [34 x i8] c"runtime error: out of memory in '\00", align 1
@.str.3 = private unnamed_addr constant [15 x i8] c"' cannot hold \00", align 1
@.fmt.i64 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat
@.bucle_arc_site = private unnamed_addr constant [18 x i8] c"ARC type registry\00", align 1
@pool_current_page = internal unnamed_addr global [17 x ptr] zeroinitializer, align 16
@.str.22 = private unnamed_addr constant [5 x i8] c"free\00", align 1
@pool_empty_count = internal unnamed_addr global i32 0, align 4
@pool_empty_pages = internal unnamed_addr global ptr null, align 8
@.str.1.23 = private unnamed_addr constant [8 x i8] c"realloc\00", align 1
@pool_partial_pages = internal unnamed_addr global [17 x ptr] zeroinitializer, align 16
@.str.2.24 = private unnamed_addr constant [17 x i8] c"runtime error: '\00", align 1
@.str.4.26 = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@str = private unnamed_addr constant [2 x i8] c"'\00", align 1
@str.35 = private unnamed_addr constant [10 x i8] c" elements\00", align 1
@str.36 = private unnamed_addr constant [52 x i8] c"' of a block the program allocator did not allocate\00", align 1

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
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(5) %8, ptr noundef nonnull align 1 dereferenceable(5) @.str.lit.11, i64 5, i1 false)
  %9 = load ptr, ptr %7, align 8, !tbaa !16
  %10 = getelementptr inbounds nuw i8, ptr %9, i64 5
  store i8 0, ptr %10, align 1, !tbaa !21
  store i64 5, ptr %6, align 8, !tbaa !22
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
  br i1 %25, label %pascal_string_length.exit, label %26

26:                                               ; preds = %bucle_arc_release.exit19
  %27 = load i64, ptr %24, align 8, !tbaa !22
  br label %pascal_string_length.exit

pascal_string_length.exit:                        ; preds = %bucle_arc_release.exit19, %26
  %28 = phi i64 [ %27, %26 ], [ 0, %bucle_arc_release.exit19 ]
  store i64 %28, ptr @__bucle.src.1.n, align 8
  %29 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %28)
  %putchar.i = tail call i32 @putchar(i32 10)
  %30 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 5)
  %31 = getelementptr inbounds nuw i8, ptr %30, i64 16
  %32 = load ptr, ptr %31, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(5) %32, ptr noundef nonnull align 1 dereferenceable(5) @.str.lit.11, i64 5, i1 false)
  %33 = load ptr, ptr %31, align 8, !tbaa !16
  %34 = getelementptr inbounds nuw i8, ptr %33, i64 5
  store i8 0, ptr %34, align 1, !tbaa !21
  store i64 5, ptr %30, align 8, !tbaa !22
  %35 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 7)
  %36 = getelementptr inbounds nuw i8, ptr %35, i64 16
  %37 = load ptr, ptr %36, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(7) %37, ptr noundef nonnull align 1 dereferenceable(7) @.str.lit.14, i64 7, i1 false)
  %38 = load ptr, ptr %36, align 8, !tbaa !16
  %39 = getelementptr inbounds nuw i8, ptr %38, i64 7
  store i8 0, ptr %39, align 1, !tbaa !21
  store i64 7, ptr %35, align 8, !tbaa !22
  %40 = load i64, ptr %30, align 8, !tbaa !22
  %41 = add i64 %40, 7
  %42 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %41)
  %43 = getelementptr inbounds nuw i8, ptr %42, i64 16
  %44 = load ptr, ptr %43, align 8, !tbaa !16
  %45 = load ptr, ptr %31, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %44, ptr align 1 %45, i64 %40, i1 false)
  %46 = load ptr, ptr %43, align 8, !tbaa !16
  %47 = load ptr, ptr %36, align 8, !tbaa !16
  %48 = getelementptr inbounds i8, ptr %46, i64 %40
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(7) %48, ptr noundef nonnull align 1 dereferenceable(7) %47, i64 7, i1 false)
  %49 = load ptr, ptr %43, align 8, !tbaa !16
  %50 = getelementptr inbounds i8, ptr %49, i64 %41
  store i8 0, ptr %50, align 1, !tbaa !21
  store i64 %41, ptr %42, align 8, !tbaa !22
  %hdr.i20 = getelementptr i8, ptr %42, i64 -16
  %rc.i21 = load i64, ptr %hdr.i20, align 8
  %51 = add i64 %rc.i21, 1
  store i64 %51, ptr %hdr.i20, align 8
  %52 = load ptr, ptr @__bucle.src.1.s, align 8
  %53 = icmp eq ptr %52, null
  br i1 %53, label %bucle_arc_release.exit38, label %do_release.i22

do_release.i22:                                   ; preds = %pascal_string_length.exit
  %hdr.i23 = getelementptr i8, ptr %52, i64 -16
  %rc.i24 = load i64, ptr %hdr.i23, align 4
  %rc1.i25 = add i64 %rc.i24, -1
  store i64 %rc1.i25, ptr %hdr.i23, align 4
  %54 = icmp eq i64 %rc1.i25, 0
  br i1 %54, label %do_free.i26, label %bucle_arc_release.exit38

do_free.i26:                                      ; preds = %do_release.i22
  %tidp.i27 = getelementptr i8, ptr %52, i64 -8
  %tid.i28 = load i32, ptr %tidp.i27, align 4
  %55 = add i32 %tid.i28, -1
  %56 = icmp ult i32 %55, 63
  br i1 %56, label %lookup_desc.i30, label %skip_dtor.i29

lookup_desc.i30:                                  ; preds = %do_free.i26
  %idx.i31 = zext nneg i32 %tid.i28 to i64
  %slot.i32 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i31
  %desc.i33 = load ptr, ptr %slot.i32, align 8
  %57 = icmp eq ptr %desc.i33, null
  br i1 %57, label %skip_dtor.i29, label %read_dtor.i34

read_dtor.i34:                                    ; preds = %lookup_desc.i30
  %dtorp.i35 = getelementptr inbounds nuw i8, ptr %desc.i33, i64 16
  %dtor.i36 = load ptr, ptr %dtorp.i35, align 8
  %58 = icmp eq ptr %dtor.i36, null
  br i1 %58, label %skip_dtor.i29, label %call_dtor.i37

call_dtor.i37:                                    ; preds = %read_dtor.i34
  tail call void %dtor.i36(ptr nonnull %52)
  br label %skip_dtor.i29

skip_dtor.i29:                                    ; preds = %call_dtor.i37, %read_dtor.i34, %lookup_desc.i30, %do_free.i26
  tail call void @bucle_pool_free(ptr %hdr.i23)
  br label %bucle_arc_release.exit38

bucle_arc_release.exit38:                         ; preds = %pascal_string_length.exit, %do_release.i22, %skip_dtor.i29
  store ptr %42, ptr @__bucle.src.1.s, align 8
  %rc.i41 = load i64, ptr %hdr.i20, align 4
  %rc1.i42 = add i64 %rc.i41, -1
  store i64 %rc1.i42, ptr %hdr.i20, align 4
  %59 = icmp eq i64 %rc1.i42, 0
  br i1 %59, label %do_free.i43, label %bucle_arc_release.exit55

do_free.i43:                                      ; preds = %bucle_arc_release.exit38
  %tidp.i44 = getelementptr i8, ptr %42, i64 -8
  %tid.i45 = load i32, ptr %tidp.i44, align 4
  %60 = add i32 %tid.i45, -1
  %61 = icmp ult i32 %60, 63
  br i1 %61, label %lookup_desc.i47, label %skip_dtor.i46

lookup_desc.i47:                                  ; preds = %do_free.i43
  %idx.i48 = zext nneg i32 %tid.i45 to i64
  %slot.i49 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i48
  %desc.i50 = load ptr, ptr %slot.i49, align 8
  %62 = icmp eq ptr %desc.i50, null
  br i1 %62, label %skip_dtor.i46, label %read_dtor.i51

read_dtor.i51:                                    ; preds = %lookup_desc.i47
  %dtorp.i52 = getelementptr inbounds nuw i8, ptr %desc.i50, i64 16
  %dtor.i53 = load ptr, ptr %dtorp.i52, align 8
  %63 = icmp eq ptr %dtor.i53, null
  br i1 %63, label %skip_dtor.i46, label %call_dtor.i54

call_dtor.i54:                                    ; preds = %read_dtor.i51
  tail call void %dtor.i53(ptr nonnull %42)
  br label %skip_dtor.i46

skip_dtor.i46:                                    ; preds = %call_dtor.i54, %read_dtor.i51, %lookup_desc.i47, %do_free.i43
  tail call void @bucle_pool_free(ptr %hdr.i20)
  br label %bucle_arc_release.exit55

bucle_arc_release.exit55:                         ; preds = %bucle_arc_release.exit38, %skip_dtor.i46
  %hdr.i57 = getelementptr i8, ptr %35, i64 -16
  %rc.i58 = load i64, ptr %hdr.i57, align 4
  %rc1.i59 = add i64 %rc.i58, -1
  store i64 %rc1.i59, ptr %hdr.i57, align 4
  %64 = icmp eq i64 %rc1.i59, 0
  br i1 %64, label %do_free.i60, label %bucle_arc_release.exit72

do_free.i60:                                      ; preds = %bucle_arc_release.exit55
  %tidp.i61 = getelementptr i8, ptr %35, i64 -8
  %tid.i62 = load i32, ptr %tidp.i61, align 4
  %65 = add i32 %tid.i62, -1
  %66 = icmp ult i32 %65, 63
  br i1 %66, label %lookup_desc.i64, label %skip_dtor.i63

lookup_desc.i64:                                  ; preds = %do_free.i60
  %idx.i65 = zext nneg i32 %tid.i62 to i64
  %slot.i66 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i65
  %desc.i67 = load ptr, ptr %slot.i66, align 8
  %67 = icmp eq ptr %desc.i67, null
  br i1 %67, label %skip_dtor.i63, label %read_dtor.i68

read_dtor.i68:                                    ; preds = %lookup_desc.i64
  %dtorp.i69 = getelementptr inbounds nuw i8, ptr %desc.i67, i64 16
  %dtor.i70 = load ptr, ptr %dtorp.i69, align 8
  %68 = icmp eq ptr %dtor.i70, null
  br i1 %68, label %skip_dtor.i63, label %call_dtor.i71

call_dtor.i71:                                    ; preds = %read_dtor.i68
  tail call void %dtor.i70(ptr nonnull %35)
  br label %skip_dtor.i63

skip_dtor.i63:                                    ; preds = %call_dtor.i71, %read_dtor.i68, %lookup_desc.i64, %do_free.i60
  tail call void @bucle_pool_free(ptr %hdr.i57)
  br label %bucle_arc_release.exit72

bucle_arc_release.exit72:                         ; preds = %bucle_arc_release.exit55, %skip_dtor.i63
  %hdr.i74 = getelementptr i8, ptr %30, i64 -16
  %rc.i75 = load i64, ptr %hdr.i74, align 4
  %rc1.i76 = add i64 %rc.i75, -1
  store i64 %rc1.i76, ptr %hdr.i74, align 4
  %69 = icmp eq i64 %rc1.i76, 0
  br i1 %69, label %do_free.i77, label %bucle_arc_release.exit89

do_free.i77:                                      ; preds = %bucle_arc_release.exit72
  %tidp.i78 = getelementptr i8, ptr %30, i64 -8
  %tid.i79 = load i32, ptr %tidp.i78, align 4
  %70 = add i32 %tid.i79, -1
  %71 = icmp ult i32 %70, 63
  br i1 %71, label %lookup_desc.i81, label %skip_dtor.i80

lookup_desc.i81:                                  ; preds = %do_free.i77
  %idx.i82 = zext nneg i32 %tid.i79 to i64
  %slot.i83 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i82
  %desc.i84 = load ptr, ptr %slot.i83, align 8
  %72 = icmp eq ptr %desc.i84, null
  br i1 %72, label %skip_dtor.i80, label %read_dtor.i85

read_dtor.i85:                                    ; preds = %lookup_desc.i81
  %dtorp.i86 = getelementptr inbounds nuw i8, ptr %desc.i84, i64 16
  %dtor.i87 = load ptr, ptr %dtorp.i86, align 8
  %73 = icmp eq ptr %dtor.i87, null
  br i1 %73, label %skip_dtor.i80, label %call_dtor.i88

call_dtor.i88:                                    ; preds = %read_dtor.i85
  tail call void %dtor.i87(ptr nonnull %30)
  br label %skip_dtor.i80

skip_dtor.i80:                                    ; preds = %call_dtor.i88, %read_dtor.i85, %lookup_desc.i81, %do_free.i77
  tail call void @bucle_pool_free(ptr %hdr.i74)
  br label %bucle_arc_release.exit89

bucle_arc_release.exit89:                         ; preds = %bucle_arc_release.exit72, %skip_dtor.i80
  %74 = load ptr, ptr @__bucle.src.1.s, align 8
  %75 = icmp eq ptr %74, null
  br i1 %75, label %write_cstr.exit, label %76

76:                                               ; preds = %bucle_arc_release.exit89
  %77 = getelementptr inbounds nuw i8, ptr %74, i64 16
  %78 = load ptr, ptr %77, align 8, !tbaa !16
  br label %write_cstr.exit

write_cstr.exit:                                  ; preds = %bucle_arc_release.exit89, %76
  %79 = phi ptr [ %78, %76 ], [ @kPascalEmptyStringData, %bucle_arc_release.exit89 ]
  %80 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.26, ptr noundef %79) #26
  %putchar.i90 = tail call i32 @putchar(i32 10)
  %81 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 12)
  %82 = getelementptr inbounds nuw i8, ptr %81, i64 16
  %83 = load ptr, ptr %82, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(12) %83, ptr noundef nonnull align 1 dereferenceable(12) @.str.lit.50, i64 12, i1 false)
  %84 = load ptr, ptr %82, align 8, !tbaa !16
  %85 = getelementptr inbounds nuw i8, ptr %84, i64 12
  store i8 0, ptr %85, align 1, !tbaa !21
  store i64 12, ptr %81, align 8, !tbaa !22
  %86 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 5)
  %87 = getelementptr inbounds nuw i8, ptr %86, i64 16
  %88 = load ptr, ptr %87, align 8, !tbaa !16
  %89 = load ptr, ptr %82, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(5) %88, ptr noundef nonnull align 1 dereferenceable(5) %89, i64 5, i1 false)
  %90 = load ptr, ptr %87, align 8, !tbaa !16
  %91 = getelementptr inbounds nuw i8, ptr %90, i64 5
  store i8 0, ptr %91, align 1, !tbaa !21
  store i64 5, ptr %86, align 8, !tbaa !22
  %hdr.i91 = getelementptr i8, ptr %86, i64 -16
  %rc.i92 = load i64, ptr %hdr.i91, align 8
  %92 = add i64 %rc.i92, 1
  store i64 %92, ptr %hdr.i91, align 8
  %93 = load ptr, ptr @__bucle.src.1.s, align 8
  %94 = icmp eq ptr %93, null
  br i1 %94, label %bucle_arc_release.exit109, label %do_release.i93

do_release.i93:                                   ; preds = %write_cstr.exit
  %hdr.i94 = getelementptr i8, ptr %93, i64 -16
  %rc.i95 = load i64, ptr %hdr.i94, align 4
  %rc1.i96 = add i64 %rc.i95, -1
  store i64 %rc1.i96, ptr %hdr.i94, align 4
  %95 = icmp eq i64 %rc1.i96, 0
  br i1 %95, label %do_free.i97, label %bucle_arc_release.exit109

do_free.i97:                                      ; preds = %do_release.i93
  %tidp.i98 = getelementptr i8, ptr %93, i64 -8
  %tid.i99 = load i32, ptr %tidp.i98, align 4
  %96 = add i32 %tid.i99, -1
  %97 = icmp ult i32 %96, 63
  br i1 %97, label %lookup_desc.i101, label %skip_dtor.i100

lookup_desc.i101:                                 ; preds = %do_free.i97
  %idx.i102 = zext nneg i32 %tid.i99 to i64
  %slot.i103 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i102
  %desc.i104 = load ptr, ptr %slot.i103, align 8
  %98 = icmp eq ptr %desc.i104, null
  br i1 %98, label %skip_dtor.i100, label %read_dtor.i105

read_dtor.i105:                                   ; preds = %lookup_desc.i101
  %dtorp.i106 = getelementptr inbounds nuw i8, ptr %desc.i104, i64 16
  %dtor.i107 = load ptr, ptr %dtorp.i106, align 8
  %99 = icmp eq ptr %dtor.i107, null
  br i1 %99, label %skip_dtor.i100, label %call_dtor.i108

call_dtor.i108:                                   ; preds = %read_dtor.i105
  tail call void %dtor.i107(ptr nonnull %93)
  br label %skip_dtor.i100

skip_dtor.i100:                                   ; preds = %call_dtor.i108, %read_dtor.i105, %lookup_desc.i101, %do_free.i97
  tail call void @bucle_pool_free(ptr %hdr.i94)
  br label %bucle_arc_release.exit109

bucle_arc_release.exit109:                        ; preds = %write_cstr.exit, %do_release.i93, %skip_dtor.i100
  store ptr %86, ptr @__bucle.src.1.s, align 8
  %rc.i112 = load i64, ptr %hdr.i91, align 4
  %rc1.i113 = add i64 %rc.i112, -1
  store i64 %rc1.i113, ptr %hdr.i91, align 4
  %100 = icmp eq i64 %rc1.i113, 0
  br i1 %100, label %do_free.i114, label %bucle_arc_release.exit126

do_free.i114:                                     ; preds = %bucle_arc_release.exit109
  %tidp.i115 = getelementptr i8, ptr %86, i64 -8
  %tid.i116 = load i32, ptr %tidp.i115, align 4
  %101 = add i32 %tid.i116, -1
  %102 = icmp ult i32 %101, 63
  br i1 %102, label %lookup_desc.i118, label %skip_dtor.i117

lookup_desc.i118:                                 ; preds = %do_free.i114
  %idx.i119 = zext nneg i32 %tid.i116 to i64
  %slot.i120 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i119
  %desc.i121 = load ptr, ptr %slot.i120, align 8
  %103 = icmp eq ptr %desc.i121, null
  br i1 %103, label %skip_dtor.i117, label %read_dtor.i122

read_dtor.i122:                                   ; preds = %lookup_desc.i118
  %dtorp.i123 = getelementptr inbounds nuw i8, ptr %desc.i121, i64 16
  %dtor.i124 = load ptr, ptr %dtorp.i123, align 8
  %104 = icmp eq ptr %dtor.i124, null
  br i1 %104, label %skip_dtor.i117, label %call_dtor.i125

call_dtor.i125:                                   ; preds = %read_dtor.i122
  tail call void %dtor.i124(ptr nonnull %86)
  br label %skip_dtor.i117

skip_dtor.i117:                                   ; preds = %call_dtor.i125, %read_dtor.i122, %lookup_desc.i118, %do_free.i114
  tail call void @bucle_pool_free(ptr %hdr.i91)
  br label %bucle_arc_release.exit126

bucle_arc_release.exit126:                        ; preds = %bucle_arc_release.exit109, %skip_dtor.i117
  %hdr.i128 = getelementptr i8, ptr %81, i64 -16
  %rc.i129 = load i64, ptr %hdr.i128, align 4
  %rc1.i130 = add i64 %rc.i129, -1
  store i64 %rc1.i130, ptr %hdr.i128, align 4
  %105 = icmp eq i64 %rc1.i130, 0
  br i1 %105, label %do_free.i131, label %bucle_arc_release.exit143

do_free.i131:                                     ; preds = %bucle_arc_release.exit126
  %tidp.i132 = getelementptr i8, ptr %81, i64 -8
  %tid.i133 = load i32, ptr %tidp.i132, align 4
  %106 = add i32 %tid.i133, -1
  %107 = icmp ult i32 %106, 63
  br i1 %107, label %lookup_desc.i135, label %skip_dtor.i134

lookup_desc.i135:                                 ; preds = %do_free.i131
  %idx.i136 = zext nneg i32 %tid.i133 to i64
  %slot.i137 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i136
  %desc.i138 = load ptr, ptr %slot.i137, align 8
  %108 = icmp eq ptr %desc.i138, null
  br i1 %108, label %skip_dtor.i134, label %read_dtor.i139

read_dtor.i139:                                   ; preds = %lookup_desc.i135
  %dtorp.i140 = getelementptr inbounds nuw i8, ptr %desc.i138, i64 16
  %dtor.i141 = load ptr, ptr %dtorp.i140, align 8
  %109 = icmp eq ptr %dtor.i141, null
  br i1 %109, label %skip_dtor.i134, label %call_dtor.i142

call_dtor.i142:                                   ; preds = %read_dtor.i139
  tail call void %dtor.i141(ptr nonnull %81)
  br label %skip_dtor.i134

skip_dtor.i134:                                   ; preds = %call_dtor.i142, %read_dtor.i139, %lookup_desc.i135, %do_free.i131
  tail call void @bucle_pool_free(ptr %hdr.i128)
  br label %bucle_arc_release.exit143

bucle_arc_release.exit143:                        ; preds = %bucle_arc_release.exit126, %skip_dtor.i134
  %110 = load ptr, ptr @__bucle.src.1.s, align 8
  %111 = icmp eq ptr %110, null
  br i1 %111, label %write_cstr.exit144, label %112

112:                                              ; preds = %bucle_arc_release.exit143
  %113 = getelementptr inbounds nuw i8, ptr %110, i64 16
  %114 = load ptr, ptr %113, align 8, !tbaa !16
  br label %write_cstr.exit144

write_cstr.exit144:                               ; preds = %bucle_arc_release.exit143, %112
  %115 = phi ptr [ %114, %112 ], [ @kPascalEmptyStringData, %bucle_arc_release.exit143 ]
  %116 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.26, ptr noundef %115) #26
  %putchar.i145 = tail call i32 @putchar(i32 10)
  %117 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 12)
  %118 = getelementptr inbounds nuw i8, ptr %117, i64 16
  %119 = load ptr, ptr %118, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(12) %119, ptr noundef nonnull align 1 dereferenceable(12) @.str.lit.50, i64 12, i1 false)
  %120 = load ptr, ptr %118, align 8, !tbaa !16
  %121 = getelementptr inbounds nuw i8, ptr %120, i64 12
  store i8 0, ptr %121, align 1, !tbaa !21
  store i64 12, ptr %117, align 8, !tbaa !22
  %122 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 5)
  %123 = getelementptr inbounds nuw i8, ptr %122, i64 16
  %124 = load ptr, ptr %123, align 8, !tbaa !16
  %125 = load ptr, ptr %118, align 8, !tbaa !16
  %126 = getelementptr inbounds nuw i8, ptr %125, i64 7
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(5) %124, ptr noundef nonnull align 1 dereferenceable(5) %126, i64 5, i1 false)
  %127 = load ptr, ptr %123, align 8, !tbaa !16
  %128 = getelementptr inbounds nuw i8, ptr %127, i64 5
  store i8 0, ptr %128, align 1, !tbaa !21
  store i64 5, ptr %122, align 8, !tbaa !22
  %hdr.i146 = getelementptr i8, ptr %122, i64 -16
  %rc.i147 = load i64, ptr %hdr.i146, align 8
  %129 = add i64 %rc.i147, 1
  store i64 %129, ptr %hdr.i146, align 8
  %130 = load ptr, ptr @__bucle.src.1.s, align 8
  %131 = icmp eq ptr %130, null
  br i1 %131, label %bucle_arc_release.exit164, label %do_release.i148

do_release.i148:                                  ; preds = %write_cstr.exit144
  %hdr.i149 = getelementptr i8, ptr %130, i64 -16
  %rc.i150 = load i64, ptr %hdr.i149, align 4
  %rc1.i151 = add i64 %rc.i150, -1
  store i64 %rc1.i151, ptr %hdr.i149, align 4
  %132 = icmp eq i64 %rc1.i151, 0
  br i1 %132, label %do_free.i152, label %bucle_arc_release.exit164

do_free.i152:                                     ; preds = %do_release.i148
  %tidp.i153 = getelementptr i8, ptr %130, i64 -8
  %tid.i154 = load i32, ptr %tidp.i153, align 4
  %133 = add i32 %tid.i154, -1
  %134 = icmp ult i32 %133, 63
  br i1 %134, label %lookup_desc.i156, label %skip_dtor.i155

lookup_desc.i156:                                 ; preds = %do_free.i152
  %idx.i157 = zext nneg i32 %tid.i154 to i64
  %slot.i158 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i157
  %desc.i159 = load ptr, ptr %slot.i158, align 8
  %135 = icmp eq ptr %desc.i159, null
  br i1 %135, label %skip_dtor.i155, label %read_dtor.i160

read_dtor.i160:                                   ; preds = %lookup_desc.i156
  %dtorp.i161 = getelementptr inbounds nuw i8, ptr %desc.i159, i64 16
  %dtor.i162 = load ptr, ptr %dtorp.i161, align 8
  %136 = icmp eq ptr %dtor.i162, null
  br i1 %136, label %skip_dtor.i155, label %call_dtor.i163

call_dtor.i163:                                   ; preds = %read_dtor.i160
  tail call void %dtor.i162(ptr nonnull %130)
  br label %skip_dtor.i155

skip_dtor.i155:                                   ; preds = %call_dtor.i163, %read_dtor.i160, %lookup_desc.i156, %do_free.i152
  tail call void @bucle_pool_free(ptr %hdr.i149)
  br label %bucle_arc_release.exit164

bucle_arc_release.exit164:                        ; preds = %write_cstr.exit144, %do_release.i148, %skip_dtor.i155
  store ptr %122, ptr @__bucle.src.1.s, align 8
  %rc.i167 = load i64, ptr %hdr.i146, align 4
  %rc1.i168 = add i64 %rc.i167, -1
  store i64 %rc1.i168, ptr %hdr.i146, align 4
  %137 = icmp eq i64 %rc1.i168, 0
  br i1 %137, label %do_free.i169, label %bucle_arc_release.exit181

do_free.i169:                                     ; preds = %bucle_arc_release.exit164
  %tidp.i170 = getelementptr i8, ptr %122, i64 -8
  %tid.i171 = load i32, ptr %tidp.i170, align 4
  %138 = add i32 %tid.i171, -1
  %139 = icmp ult i32 %138, 63
  br i1 %139, label %lookup_desc.i173, label %skip_dtor.i172

lookup_desc.i173:                                 ; preds = %do_free.i169
  %idx.i174 = zext nneg i32 %tid.i171 to i64
  %slot.i175 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i174
  %desc.i176 = load ptr, ptr %slot.i175, align 8
  %140 = icmp eq ptr %desc.i176, null
  br i1 %140, label %skip_dtor.i172, label %read_dtor.i177

read_dtor.i177:                                   ; preds = %lookup_desc.i173
  %dtorp.i178 = getelementptr inbounds nuw i8, ptr %desc.i176, i64 16
  %dtor.i179 = load ptr, ptr %dtorp.i178, align 8
  %141 = icmp eq ptr %dtor.i179, null
  br i1 %141, label %skip_dtor.i172, label %call_dtor.i180

call_dtor.i180:                                   ; preds = %read_dtor.i177
  tail call void %dtor.i179(ptr nonnull %122)
  br label %skip_dtor.i172

skip_dtor.i172:                                   ; preds = %call_dtor.i180, %read_dtor.i177, %lookup_desc.i173, %do_free.i169
  tail call void @bucle_pool_free(ptr %hdr.i146)
  br label %bucle_arc_release.exit181

bucle_arc_release.exit181:                        ; preds = %bucle_arc_release.exit164, %skip_dtor.i172
  %hdr.i183 = getelementptr i8, ptr %117, i64 -16
  %rc.i184 = load i64, ptr %hdr.i183, align 4
  %rc1.i185 = add i64 %rc.i184, -1
  store i64 %rc1.i185, ptr %hdr.i183, align 4
  %142 = icmp eq i64 %rc1.i185, 0
  br i1 %142, label %do_free.i186, label %bucle_arc_release.exit198

do_free.i186:                                     ; preds = %bucle_arc_release.exit181
  %tidp.i187 = getelementptr i8, ptr %117, i64 -8
  %tid.i188 = load i32, ptr %tidp.i187, align 4
  %143 = add i32 %tid.i188, -1
  %144 = icmp ult i32 %143, 63
  br i1 %144, label %lookup_desc.i190, label %skip_dtor.i189

lookup_desc.i190:                                 ; preds = %do_free.i186
  %idx.i191 = zext nneg i32 %tid.i188 to i64
  %slot.i192 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i191
  %desc.i193 = load ptr, ptr %slot.i192, align 8
  %145 = icmp eq ptr %desc.i193, null
  br i1 %145, label %skip_dtor.i189, label %read_dtor.i194

read_dtor.i194:                                   ; preds = %lookup_desc.i190
  %dtorp.i195 = getelementptr inbounds nuw i8, ptr %desc.i193, i64 16
  %dtor.i196 = load ptr, ptr %dtorp.i195, align 8
  %146 = icmp eq ptr %dtor.i196, null
  br i1 %146, label %skip_dtor.i189, label %call_dtor.i197

call_dtor.i197:                                   ; preds = %read_dtor.i194
  tail call void %dtor.i196(ptr nonnull %117)
  br label %skip_dtor.i189

skip_dtor.i189:                                   ; preds = %call_dtor.i197, %read_dtor.i194, %lookup_desc.i190, %do_free.i186
  tail call void @bucle_pool_free(ptr %hdr.i183)
  br label %bucle_arc_release.exit198

bucle_arc_release.exit198:                        ; preds = %bucle_arc_release.exit181, %skip_dtor.i189
  %147 = load ptr, ptr @__bucle.src.1.s, align 8
  %148 = icmp eq ptr %147, null
  br i1 %148, label %write_cstr.exit199, label %149

149:                                              ; preds = %bucle_arc_release.exit198
  %150 = getelementptr inbounds nuw i8, ptr %147, i64 16
  %151 = load ptr, ptr %150, align 8, !tbaa !16
  br label %write_cstr.exit199

write_cstr.exit199:                               ; preds = %bucle_arc_release.exit198, %149
  %152 = phi ptr [ %151, %149 ], [ @kPascalEmptyStringData, %bucle_arc_release.exit198 ]
  %153 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.26, ptr noundef %152) #26
  %putchar.i200 = tail call i32 @putchar(i32 10)
  %154 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 5)
  %155 = getelementptr inbounds nuw i8, ptr %154, i64 16
  %156 = load ptr, ptr %155, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(5) %156, ptr noundef nonnull align 1 dereferenceable(5) @.str.lit.39, i64 5, i1 false)
  %157 = load ptr, ptr %155, align 8, !tbaa !16
  %158 = getelementptr inbounds nuw i8, ptr %157, i64 5
  store i8 0, ptr %158, align 1, !tbaa !21
  store i64 5, ptr %154, align 8, !tbaa !22
  %159 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 12)
  %160 = getelementptr inbounds nuw i8, ptr %159, i64 16
  %161 = load ptr, ptr %160, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(12) %161, ptr noundef nonnull align 1 dereferenceable(12) @.str.lit.50, i64 12, i1 false)
  %162 = load ptr, ptr %160, align 8, !tbaa !16
  %163 = getelementptr inbounds nuw i8, ptr %162, i64 12
  store i8 0, ptr %163, align 1, !tbaa !21
  store i64 12, ptr %159, align 8, !tbaa !22
  %164 = load ptr, ptr %160, align 8, !tbaa !16
  %165 = load ptr, ptr %155, align 8, !tbaa !16
  %166 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %164, ptr noundef nonnull dereferenceable(1) %165) #26
  %167 = icmp eq ptr %166, null
  %168 = ptrtoint ptr %166 to i64
  %169 = ptrtoint ptr %164 to i64
  %reass.sub = sub i64 %168, %169
  %170 = add i64 %reass.sub, 1
  %171 = select i1 %167, i64 0, i64 %170
  store i64 %171, ptr @__bucle.src.1.n, align 8
  %hdr.i202 = getelementptr i8, ptr %159, i64 -16
  %rc.i203 = load i64, ptr %hdr.i202, align 8
  %rc1.i204 = add i64 %rc.i203, -1
  store i64 %rc1.i204, ptr %hdr.i202, align 8
  %172 = icmp eq i64 %rc1.i204, 0
  br i1 %172, label %do_free.i205, label %bucle_arc_release.exit217

do_free.i205:                                     ; preds = %write_cstr.exit199
  %tidp.i206 = getelementptr i8, ptr %159, i64 -8
  %tid.i207 = load i32, ptr %tidp.i206, align 4
  %173 = add i32 %tid.i207, -1
  %174 = icmp ult i32 %173, 63
  br i1 %174, label %lookup_desc.i209, label %skip_dtor.i208

lookup_desc.i209:                                 ; preds = %do_free.i205
  %idx.i210 = zext nneg i32 %tid.i207 to i64
  %slot.i211 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i210
  %desc.i212 = load ptr, ptr %slot.i211, align 8
  %175 = icmp eq ptr %desc.i212, null
  br i1 %175, label %skip_dtor.i208, label %read_dtor.i213

read_dtor.i213:                                   ; preds = %lookup_desc.i209
  %dtorp.i214 = getelementptr inbounds nuw i8, ptr %desc.i212, i64 16
  %dtor.i215 = load ptr, ptr %dtorp.i214, align 8
  %176 = icmp eq ptr %dtor.i215, null
  br i1 %176, label %skip_dtor.i208, label %call_dtor.i216

call_dtor.i216:                                   ; preds = %read_dtor.i213
  tail call void %dtor.i215(ptr nonnull %159)
  br label %skip_dtor.i208

skip_dtor.i208:                                   ; preds = %call_dtor.i216, %read_dtor.i213, %lookup_desc.i209, %do_free.i205
  tail call void @bucle_pool_free(ptr %hdr.i202)
  br label %bucle_arc_release.exit217

bucle_arc_release.exit217:                        ; preds = %write_cstr.exit199, %skip_dtor.i208
  %hdr.i219 = getelementptr i8, ptr %154, i64 -16
  %rc.i220 = load i64, ptr %hdr.i219, align 4
  %rc1.i221 = add i64 %rc.i220, -1
  store i64 %rc1.i221, ptr %hdr.i219, align 4
  %177 = icmp eq i64 %rc1.i221, 0
  br i1 %177, label %do_free.i222, label %bucle_arc_release.exit234

do_free.i222:                                     ; preds = %bucle_arc_release.exit217
  %tidp.i223 = getelementptr i8, ptr %154, i64 -8
  %tid.i224 = load i32, ptr %tidp.i223, align 4
  %178 = add i32 %tid.i224, -1
  %179 = icmp ult i32 %178, 63
  br i1 %179, label %lookup_desc.i226, label %skip_dtor.i225

lookup_desc.i226:                                 ; preds = %do_free.i222
  %idx.i227 = zext nneg i32 %tid.i224 to i64
  %slot.i228 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i227
  %desc.i229 = load ptr, ptr %slot.i228, align 8
  %180 = icmp eq ptr %desc.i229, null
  br i1 %180, label %skip_dtor.i225, label %read_dtor.i230

read_dtor.i230:                                   ; preds = %lookup_desc.i226
  %dtorp.i231 = getelementptr inbounds nuw i8, ptr %desc.i229, i64 16
  %dtor.i232 = load ptr, ptr %dtorp.i231, align 8
  %181 = icmp eq ptr %dtor.i232, null
  br i1 %181, label %skip_dtor.i225, label %call_dtor.i233

call_dtor.i233:                                   ; preds = %read_dtor.i230
  tail call void %dtor.i232(ptr nonnull %154)
  br label %skip_dtor.i225

skip_dtor.i225:                                   ; preds = %call_dtor.i233, %read_dtor.i230, %lookup_desc.i226, %do_free.i222
  tail call void @bucle_pool_free(ptr %hdr.i219)
  br label %bucle_arc_release.exit234

bucle_arc_release.exit234:                        ; preds = %bucle_arc_release.exit217, %skip_dtor.i225
  %182 = load i64, ptr @__bucle.src.1.n, align 8
  %183 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %182)
  %putchar.i235 = tail call i32 @putchar(i32 10)
  %184 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 3)
  %185 = getelementptr inbounds nuw i8, ptr %184, i64 16
  %186 = load ptr, ptr %185, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(3) %186, ptr noundef nonnull align 1 dereferenceable(3) @.str.lit.47, i64 3, i1 false)
  %187 = load ptr, ptr %185, align 8, !tbaa !16
  %188 = getelementptr inbounds nuw i8, ptr %187, i64 3
  store i8 0, ptr %188, align 1, !tbaa !21
  store i64 3, ptr %184, align 8, !tbaa !22
  %189 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 12)
  %190 = getelementptr inbounds nuw i8, ptr %189, i64 16
  %191 = load ptr, ptr %190, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(12) %191, ptr noundef nonnull align 1 dereferenceable(12) @.str.lit.50, i64 12, i1 false)
  %192 = load ptr, ptr %190, align 8, !tbaa !16
  %193 = getelementptr inbounds nuw i8, ptr %192, i64 12
  store i8 0, ptr %193, align 1, !tbaa !21
  store i64 12, ptr %189, align 8, !tbaa !22
  %194 = load ptr, ptr %190, align 8, !tbaa !16
  %195 = load ptr, ptr %185, align 8, !tbaa !16
  %196 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %194, ptr noundef nonnull dereferenceable(1) %195) #26
  %197 = icmp eq ptr %196, null
  %198 = ptrtoint ptr %196 to i64
  %199 = ptrtoint ptr %194 to i64
  %reass.sub290 = sub i64 %198, %199
  %200 = add i64 %reass.sub290, 1
  %201 = select i1 %197, i64 0, i64 %200
  store i64 %201, ptr @__bucle.src.1.n, align 8
  %hdr.i238 = getelementptr i8, ptr %189, i64 -16
  %rc.i239 = load i64, ptr %hdr.i238, align 8
  %rc1.i240 = add i64 %rc.i239, -1
  store i64 %rc1.i240, ptr %hdr.i238, align 8
  %202 = icmp eq i64 %rc1.i240, 0
  br i1 %202, label %do_free.i241, label %bucle_arc_release.exit253

do_free.i241:                                     ; preds = %bucle_arc_release.exit234
  %tidp.i242 = getelementptr i8, ptr %189, i64 -8
  %tid.i243 = load i32, ptr %tidp.i242, align 4
  %203 = add i32 %tid.i243, -1
  %204 = icmp ult i32 %203, 63
  br i1 %204, label %lookup_desc.i245, label %skip_dtor.i244

lookup_desc.i245:                                 ; preds = %do_free.i241
  %idx.i246 = zext nneg i32 %tid.i243 to i64
  %slot.i247 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i246
  %desc.i248 = load ptr, ptr %slot.i247, align 8
  %205 = icmp eq ptr %desc.i248, null
  br i1 %205, label %skip_dtor.i244, label %read_dtor.i249

read_dtor.i249:                                   ; preds = %lookup_desc.i245
  %dtorp.i250 = getelementptr inbounds nuw i8, ptr %desc.i248, i64 16
  %dtor.i251 = load ptr, ptr %dtorp.i250, align 8
  %206 = icmp eq ptr %dtor.i251, null
  br i1 %206, label %skip_dtor.i244, label %call_dtor.i252

call_dtor.i252:                                   ; preds = %read_dtor.i249
  tail call void %dtor.i251(ptr nonnull %189)
  br label %skip_dtor.i244

skip_dtor.i244:                                   ; preds = %call_dtor.i252, %read_dtor.i249, %lookup_desc.i245, %do_free.i241
  tail call void @bucle_pool_free(ptr %hdr.i238)
  br label %bucle_arc_release.exit253

bucle_arc_release.exit253:                        ; preds = %bucle_arc_release.exit234, %skip_dtor.i244
  %hdr.i255 = getelementptr i8, ptr %184, i64 -16
  %rc.i256 = load i64, ptr %hdr.i255, align 4
  %rc1.i257 = add i64 %rc.i256, -1
  store i64 %rc1.i257, ptr %hdr.i255, align 4
  %207 = icmp eq i64 %rc1.i257, 0
  br i1 %207, label %do_free.i258, label %bucle_arc_release.exit270

do_free.i258:                                     ; preds = %bucle_arc_release.exit253
  %tidp.i259 = getelementptr i8, ptr %184, i64 -8
  %tid.i260 = load i32, ptr %tidp.i259, align 4
  %208 = add i32 %tid.i260, -1
  %209 = icmp ult i32 %208, 63
  br i1 %209, label %lookup_desc.i262, label %skip_dtor.i261

lookup_desc.i262:                                 ; preds = %do_free.i258
  %idx.i263 = zext nneg i32 %tid.i260 to i64
  %slot.i264 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i263
  %desc.i265 = load ptr, ptr %slot.i264, align 8
  %210 = icmp eq ptr %desc.i265, null
  br i1 %210, label %skip_dtor.i261, label %read_dtor.i266

read_dtor.i266:                                   ; preds = %lookup_desc.i262
  %dtorp.i267 = getelementptr inbounds nuw i8, ptr %desc.i265, i64 16
  %dtor.i268 = load ptr, ptr %dtorp.i267, align 8
  %211 = icmp eq ptr %dtor.i268, null
  br i1 %211, label %skip_dtor.i261, label %call_dtor.i269

call_dtor.i269:                                   ; preds = %read_dtor.i266
  tail call void %dtor.i268(ptr nonnull %184)
  br label %skip_dtor.i261

skip_dtor.i261:                                   ; preds = %call_dtor.i269, %read_dtor.i266, %lookup_desc.i262, %do_free.i258
  tail call void @bucle_pool_free(ptr %hdr.i255)
  br label %bucle_arc_release.exit270

bucle_arc_release.exit270:                        ; preds = %bucle_arc_release.exit253, %skip_dtor.i261
  %212 = load i64, ptr @__bucle.src.1.n, align 8
  %213 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %212)
  %putchar.i271 = tail call i32 @putchar(i32 10)
  %214 = load ptr, ptr @__bucle.src.1.s, align 8
  %215 = icmp eq ptr %214, null
  br i1 %215, label %bucle_arc_release.exit288, label %do_release.i272

do_release.i272:                                  ; preds = %bucle_arc_release.exit270
  %hdr.i273 = getelementptr i8, ptr %214, i64 -16
  %rc.i274 = load i64, ptr %hdr.i273, align 4
  %rc1.i275 = add i64 %rc.i274, -1
  store i64 %rc1.i275, ptr %hdr.i273, align 4
  %216 = icmp eq i64 %rc1.i275, 0
  br i1 %216, label %do_free.i276, label %bucle_arc_release.exit288

do_free.i276:                                     ; preds = %do_release.i272
  %tidp.i277 = getelementptr i8, ptr %214, i64 -8
  %tid.i278 = load i32, ptr %tidp.i277, align 4
  %217 = add i32 %tid.i278, -1
  %218 = icmp ult i32 %217, 63
  br i1 %218, label %lookup_desc.i280, label %skip_dtor.i279

lookup_desc.i280:                                 ; preds = %do_free.i276
  %idx.i281 = zext nneg i32 %tid.i278 to i64
  %slot.i282 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i281
  %desc.i283 = load ptr, ptr %slot.i282, align 8
  %219 = icmp eq ptr %desc.i283, null
  br i1 %219, label %skip_dtor.i279, label %read_dtor.i284

read_dtor.i284:                                   ; preds = %lookup_desc.i280
  %dtorp.i285 = getelementptr inbounds nuw i8, ptr %desc.i283, i64 16
  %dtor.i286 = load ptr, ptr %dtorp.i285, align 8
  %220 = icmp eq ptr %dtor.i286, null
  br i1 %220, label %skip_dtor.i279, label %call_dtor.i287

call_dtor.i287:                                   ; preds = %read_dtor.i284
  tail call void %dtor.i286(ptr nonnull %214)
  br label %skip_dtor.i279

skip_dtor.i279:                                   ; preds = %call_dtor.i287, %read_dtor.i284, %lookup_desc.i280, %do_free.i276
  tail call void @bucle_pool_free(ptr %hdr.i273)
  br label %bucle_arc_release.exit288

bucle_arc_release.exit288:                        ; preds = %bucle_arc_release.exit270, %do_release.i272, %skip_dtor.i279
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
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str, i64 noundef %0) #26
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #26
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

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @pascal_string_length(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #9 {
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
define dso_local i64 @pascal_string_pos(ptr noundef readonly captures(address_is_null) %0, ptr noundef readonly captures(address_is_null) %1) local_unnamed_addr #10 {
  %3 = icmp eq ptr %1, null
  br i1 %3, label %7, label %4

4:                                                ; preds = %2
  %5 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %6 = load ptr, ptr %5, align 8, !tbaa !16
  br label %7

7:                                                ; preds = %2, %4
  %8 = phi ptr [ %6, %4 ], [ @kPascalEmptyStringData, %2 ]
  %9 = icmp eq ptr %0, null
  br i1 %9, label %13, label %10

10:                                               ; preds = %7
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %12 = load ptr, ptr %11, align 8, !tbaa !16
  br label %13

13:                                               ; preds = %7, %10
  %14 = phi ptr [ %12, %10 ], [ @kPascalEmptyStringData, %7 ]
  %15 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %8, ptr noundef nonnull dereferenceable(1) %14) #26
  %16 = icmp eq ptr %15, null
  %17 = ptrtoint ptr %15 to i64
  %18 = ptrtoint ptr %8 to i64
  %reass.sub = sub i64 %17, %18
  %19 = add i64 %reass.sub, 1
  %20 = select i1 %16, i64 0, i64 %19
  ret i64 %20
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare dso_local ptr @strstr(ptr noundef, ptr noundef captures(none)) local_unnamed_addr #11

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
define dso_local nonnull ptr @pascal_string_copy(ptr noundef readonly captures(address_is_null) %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #7 {
  %4 = tail call i64 @llvm.smax.i64(i64 %1, i64 1)
  %5 = add nsw i64 %4, -1
  %6 = icmp eq ptr %0, null
  br i1 %6, label %9, label %7

7:                                                ; preds = %3
  %8 = load i64, ptr %0, align 8, !tbaa !22
  br label %9

9:                                                ; preds = %3, %7
  %10 = phi i64 [ %8, %7 ], [ 0, %3 ]
  %11 = sub i64 %10, %5
  %12 = tail call i64 @llvm.smin.i64(i64 %2, i64 %11)
  %13 = tail call i64 @llvm.smax.i64(i64 %12, i64 0)
  %14 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %13)
  %15 = getelementptr inbounds nuw i8, ptr %14, i64 16
  %16 = load ptr, ptr %15, align 8, !tbaa !16
  br i1 %6, label %20, label %17

17:                                               ; preds = %9
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %19 = load ptr, ptr %18, align 8, !tbaa !16
  br label %20

20:                                               ; preds = %9, %17
  %21 = phi ptr [ %19, %17 ], [ @kPascalEmptyStringData, %9 ]
  %22 = getelementptr inbounds nuw i8, ptr %21, i64 %5
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %16, ptr align 1 %22, i64 %13, i1 false)
  %23 = load ptr, ptr %15, align 8, !tbaa !16
  %24 = getelementptr inbounds nuw i8, ptr %23, i64 %13
  store i8 0, ptr %24, align 1, !tbaa !21
  store i64 %13, ptr %14, align 8, !tbaa !22
  ret ptr %14
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smax.i64(i64, i64) #12

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smin.i64(i64, i64) #12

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
  %8 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.26, ptr noundef %7) #26
  ret void
}

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #15

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #16 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.26, ptr noundef nonnull @.str.15) #26
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.26, ptr noundef %0) #26
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #27
  unreachable
}

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #17

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #16 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.26, ptr noundef nonnull @.str.2.24) #26
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.26, ptr noundef %0) #26
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.26, ptr noundef nonnull @.str.3) #26
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %1) #26
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.35)
  tail call void @exit(i32 noundef 1) #27
  unreachable
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias ptr @bucle_pool_malloc(i64 noundef %0) local_unnamed_addr #18 {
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
  %52 = tail call dereferenceable_or_null(65536) ptr @malloc(i64 noundef 65536) #28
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
  %91 = tail call ptr @malloc(i64 noundef range(i64 273, 0) %90) #28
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
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #19

; Function Attrs: nounwind allockind("free") uwtable
define dso_local void @bucle_pool_free(ptr allocptr noundef %0) local_unnamed_addr #20 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %64, label %3

3:                                                ; preds = %1
  %4 = getelementptr inbounds i8, ptr %0, i64 -8
  %5 = load i64, ptr %4, align 8, !tbaa !40
  %6 = icmp eq i64 %5, 5498700876338124098
  br i1 %6, label %8, label %7, !prof !41

7:                                                ; preds = %3
  tail call fastcc void @pool_foreign_block(ptr noundef nonnull @.str.22) #29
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
define internal fastcc void @pool_foreign_block(ptr noundef %0) unnamed_addr #21 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.26, ptr noundef nonnull @.str.2.24) #26
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.26, ptr noundef %0) #26
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.36)
  tail call void @exit(i32 noundef 1) #27
  unreachable
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias ptr @bucle_pool_calloc(i64 noundef %0, i64 noundef %1) local_unnamed_addr #22 {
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
  %18 = tail call ptr @calloc(i64 noundef 1, i64 noundef range(i64 273, 0) %17) #30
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
declare { i64, i1 } @llvm.umul.with.overflow.i64(i64, i64) #12

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @calloc(i64 noundef, i64 noundef) local_unnamed_addr #23

; Function Attrs: nounwind allockind("realloc") allocsize(1) uwtable
define dso_local noalias ptr @bucle_pool_realloc(ptr allocptr noundef %0, i64 noundef %1) local_unnamed_addr #24 {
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
  tail call fastcc void @pool_foreign_block(ptr noundef nonnull @.str.1.23) #29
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
  %22 = tail call ptr @realloc(ptr noundef nonnull %12, i64 noundef range(i64 17, 0) %21) #31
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
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #25

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #25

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
attributes #10 = { mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #11 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: read) "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #12 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #13 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #14 = { mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #15 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #16 = { cold nofree noreturn nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #17 = { nofree noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #18 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(readwrite, target_mem0: none, target_mem1: none) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #19 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #20 = { nounwind allockind("free") uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #21 = { cold nofree noinline noreturn nounwind optsize uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #22 = { mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(readwrite, target_mem0: none, target_mem1: none) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #23 = { mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #24 = { nounwind allockind("realloc") allocsize(1) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #25 = { nofree nounwind }
attributes #26 = { nounwind }
attributes #27 = { cold noreturn nounwind }
attributes #28 = { allocsize(0) }
attributes #29 = { cold noreturn }
attributes #30 = { allocsize(0,1) }
attributes #31 = { allocsize(1) }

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
