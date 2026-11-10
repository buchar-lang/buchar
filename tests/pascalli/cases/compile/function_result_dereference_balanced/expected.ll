; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@__bucle.src.6.stored = global i64 0
@__bucle.src.4.slot = local_unnamed_addr global ptr null
@__bucle.src.4.text = global ptr null
@__bucle.src.4.node = local_unnamed_addr global { i64, ptr } zeroinitializer
@__bucle.src.1.f = local_unnamed_addr global ptr null
@__bucle.src.2.fs = local_unnamed_addr global ptr null
@__bucle.src.1.i = local_unnamed_addr global ptr null
@.str.lit.69 = private unnamed_addr constant [4 x i8] c"abc\00", align 1
@.str.lit.124 = private unnamed_addr constant [4 x i8] c"def\00", align 1
@kPascalStringTypeId = internal unnamed_addr global i32 0, align 4
@kPascalStringDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str, i64 24, ptr @pascal_string_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str = private unnamed_addr constant [7 x i8] c"string\00", align 1
@kPascalEmptyStringData = internal global [1 x i8] zeroinitializer, align 1
@.str.11 = private unnamed_addr constant [34 x i8] c"runtime error: out of memory in '\00", align 1
@.str.3 = private unnamed_addr constant [15 x i8] c"' cannot hold \00", align 1
@.fmt.i64 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat
@.bucle_arc_site = private unnamed_addr constant [18 x i8] c"ARC type registry\00", align 1
@pool_current_page = internal unnamed_addr global [17 x ptr] zeroinitializer, align 16
@.str.18 = private unnamed_addr constant [5 x i8] c"free\00", align 1
@pool_empty_count = internal unnamed_addr global i32 0, align 4
@pool_empty_pages = internal unnamed_addr global ptr null, align 8
@.str.1.19 = private unnamed_addr constant [8 x i8] c"realloc\00", align 1
@pool_partial_pages = internal unnamed_addr global [17 x ptr] zeroinitializer, align 16
@.str.2.20 = private unnamed_addr constant [17 x i8] c"runtime error: '\00", align 1
@.str.4.22 = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@str = private unnamed_addr constant [2 x i8] c"'\00", align 1
@str.31 = private unnamed_addr constant [10 x i8] c" elements\00", align 1
@str.32 = private unnamed_addr constant [52 x i8] c"' of a block the program allocator did not allocate\00", align 1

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
  store i64 1, ptr @__bucle.src.6.stored, align 8
  %6 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 3)
  %7 = getelementptr inbounds nuw i8, ptr %6, i64 16
  %8 = load ptr, ptr %7, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(3) %8, ptr noundef nonnull align 1 dereferenceable(3) @.str.lit.69, i64 3, i1 false)
  %9 = load ptr, ptr %7, align 8, !tbaa !16
  %10 = getelementptr inbounds nuw i8, ptr %9, i64 3
  store i8 0, ptr %10, align 1, !tbaa !21
  store i64 3, ptr %6, align 8, !tbaa !22
  %hdr.i = getelementptr i8, ptr %6, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 8
  %11 = add i64 %rc.i, 1
  store i64 %11, ptr %hdr.i, align 8
  %12 = load ptr, ptr @__bucle.src.4.text, align 8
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
  store ptr %6, ptr @__bucle.src.4.text, align 8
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
  %24 = load i64, ptr @__bucle.src.6.stored, align 8
  %25 = add i64 %24, 100
  store i64 %25, ptr @__bucle.src.6.stored, align 8
  %26 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %25)
  %putchar.i = tail call i32 @putchar(i32 10)
  %27 = load i64, ptr @__bucle.src.6.stored, align 8
  %28 = add i64 %27, 101
  store i64 %28, ptr @__bucle.src.6.stored, align 8
  %29 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %28)
  %putchar.i20 = tail call i32 @putchar(i32 10)
  store ptr @__bucle.src.6.stored, ptr @__bucle.src.4.slot, align 8
  %30 = load i64, ptr @__bucle.src.6.stored, align 8
  %31 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %30)
  %putchar.i21 = tail call i32 @putchar(i32 10)
  store ptr @__bucle.src.6.stored, ptr @__bucle.src.4.slot, align 8
  store i64 5, ptr @__bucle.src.6.stored, align 8
  %32 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 5)
  %putchar.i22 = tail call i32 @putchar(i32 10)
  store i64 9, ptr @__bucle.src.4.node, align 8
  %33 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 4)
  %34 = getelementptr inbounds nuw i8, ptr %33, i64 16
  %35 = load ptr, ptr %34, align 8, !tbaa !16
  store i32 1701080942, ptr %35, align 1
  %36 = load ptr, ptr %34, align 8, !tbaa !16
  %37 = getelementptr inbounds nuw i8, ptr %36, i64 4
  store i8 0, ptr %37, align 1, !tbaa !21
  store i64 4, ptr %33, align 8, !tbaa !22
  %hdr.i23 = getelementptr i8, ptr %33, i64 -16
  %rc.i24 = load i64, ptr %hdr.i23, align 8
  %38 = add i64 %rc.i24, 1
  store i64 %38, ptr %hdr.i23, align 8
  %39 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.4.node, i64 8), align 8
  %40 = icmp eq ptr %39, null
  br i1 %40, label %bucle_arc_release.exit41, label %do_release.i25

do_release.i25:                                   ; preds = %bucle_arc_release.exit19
  %hdr.i26 = getelementptr i8, ptr %39, i64 -16
  %rc.i27 = load i64, ptr %hdr.i26, align 4
  %rc1.i28 = add i64 %rc.i27, -1
  store i64 %rc1.i28, ptr %hdr.i26, align 4
  %41 = icmp eq i64 %rc1.i28, 0
  br i1 %41, label %do_free.i29, label %bucle_arc_release.exit41

do_free.i29:                                      ; preds = %do_release.i25
  %tidp.i30 = getelementptr i8, ptr %39, i64 -8
  %tid.i31 = load i32, ptr %tidp.i30, align 4
  %42 = add i32 %tid.i31, -1
  %43 = icmp ult i32 %42, 63
  br i1 %43, label %lookup_desc.i33, label %skip_dtor.i32

lookup_desc.i33:                                  ; preds = %do_free.i29
  %idx.i34 = zext nneg i32 %tid.i31 to i64
  %slot.i35 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i34
  %desc.i36 = load ptr, ptr %slot.i35, align 8
  %44 = icmp eq ptr %desc.i36, null
  br i1 %44, label %skip_dtor.i32, label %read_dtor.i37

read_dtor.i37:                                    ; preds = %lookup_desc.i33
  %dtorp.i38 = getelementptr inbounds nuw i8, ptr %desc.i36, i64 16
  %dtor.i39 = load ptr, ptr %dtorp.i38, align 8
  %45 = icmp eq ptr %dtor.i39, null
  br i1 %45, label %skip_dtor.i32, label %call_dtor.i40

call_dtor.i40:                                    ; preds = %read_dtor.i37
  tail call void %dtor.i39(ptr nonnull %39)
  br label %skip_dtor.i32

skip_dtor.i32:                                    ; preds = %call_dtor.i40, %read_dtor.i37, %lookup_desc.i33, %do_free.i29
  tail call void @bucle_pool_free(ptr %hdr.i26)
  br label %bucle_arc_release.exit41

bucle_arc_release.exit41:                         ; preds = %bucle_arc_release.exit19, %do_release.i25, %skip_dtor.i32
  store ptr %33, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.4.node, i64 8), align 8
  %rc.i44 = load i64, ptr %hdr.i23, align 4
  %rc1.i45 = add i64 %rc.i44, -1
  store i64 %rc1.i45, ptr %hdr.i23, align 4
  %46 = icmp eq i64 %rc1.i45, 0
  br i1 %46, label %do_free.i46, label %bucle_arc_release.exit58

do_free.i46:                                      ; preds = %bucle_arc_release.exit41
  %tidp.i47 = getelementptr i8, ptr %33, i64 -8
  %tid.i48 = load i32, ptr %tidp.i47, align 4
  %47 = add i32 %tid.i48, -1
  %48 = icmp ult i32 %47, 63
  br i1 %48, label %lookup_desc.i50, label %skip_dtor.i49

lookup_desc.i50:                                  ; preds = %do_free.i46
  %idx.i51 = zext nneg i32 %tid.i48 to i64
  %slot.i52 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i51
  %desc.i53 = load ptr, ptr %slot.i52, align 8
  %49 = icmp eq ptr %desc.i53, null
  br i1 %49, label %skip_dtor.i49, label %read_dtor.i54

read_dtor.i54:                                    ; preds = %lookup_desc.i50
  %dtorp.i55 = getelementptr inbounds nuw i8, ptr %desc.i53, i64 16
  %dtor.i56 = load ptr, ptr %dtorp.i55, align 8
  %50 = icmp eq ptr %dtor.i56, null
  br i1 %50, label %skip_dtor.i49, label %call_dtor.i57

call_dtor.i57:                                    ; preds = %read_dtor.i54
  tail call void %dtor.i56(ptr nonnull %33)
  br label %skip_dtor.i49

skip_dtor.i49:                                    ; preds = %call_dtor.i57, %read_dtor.i54, %lookup_desc.i50, %do_free.i46
  tail call void @bucle_pool_free(ptr %hdr.i23)
  br label %bucle_arc_release.exit58

bucle_arc_release.exit58:                         ; preds = %bucle_arc_release.exit41, %skip_dtor.i49
  %51 = load i64, ptr @__bucle.src.4.node, align 8
  %52 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %51)
  %53 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %54 = getelementptr inbounds nuw i8, ptr %53, i64 16
  %55 = load ptr, ptr %54, align 8, !tbaa !16
  store i8 32, ptr %55, align 1
  %56 = load ptr, ptr %54, align 8, !tbaa !16
  %57 = getelementptr inbounds nuw i8, ptr %56, i64 1
  store i8 0, ptr %57, align 1, !tbaa !21
  store i64 1, ptr %53, align 8, !tbaa !22
  %58 = load ptr, ptr %54, align 8, !tbaa !16
  %59 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef %58) #26
  %60 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.4.node, i64 8), align 8
  %61 = icmp eq ptr %60, null
  br i1 %61, label %write_cstr.exit, label %62

62:                                               ; preds = %bucle_arc_release.exit58
  %63 = getelementptr inbounds nuw i8, ptr %60, i64 16
  %64 = load ptr, ptr %63, align 8, !tbaa !16
  br label %write_cstr.exit

write_cstr.exit:                                  ; preds = %bucle_arc_release.exit58, %62
  %65 = phi ptr [ %64, %62 ], [ @kPascalEmptyStringData, %bucle_arc_release.exit58 ]
  %66 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef %65) #26
  %putchar.i59 = tail call i32 @putchar(i32 10)
  %hdr.i61 = getelementptr i8, ptr %53, i64 -16
  %rc.i62 = load i64, ptr %hdr.i61, align 4
  %rc1.i63 = add i64 %rc.i62, -1
  store i64 %rc1.i63, ptr %hdr.i61, align 4
  %67 = icmp eq i64 %rc1.i63, 0
  br i1 %67, label %do_free.i64, label %bucle_arc_release.exit76

do_free.i64:                                      ; preds = %write_cstr.exit
  %tidp.i65 = getelementptr i8, ptr %53, i64 -8
  %tid.i66 = load i32, ptr %tidp.i65, align 4
  %68 = add i32 %tid.i66, -1
  %69 = icmp ult i32 %68, 63
  br i1 %69, label %lookup_desc.i68, label %skip_dtor.i67

lookup_desc.i68:                                  ; preds = %do_free.i64
  %idx.i69 = zext nneg i32 %tid.i66 to i64
  %slot.i70 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i69
  %desc.i71 = load ptr, ptr %slot.i70, align 8
  %70 = icmp eq ptr %desc.i71, null
  br i1 %70, label %skip_dtor.i67, label %read_dtor.i72

read_dtor.i72:                                    ; preds = %lookup_desc.i68
  %dtorp.i73 = getelementptr inbounds nuw i8, ptr %desc.i71, i64 16
  %dtor.i74 = load ptr, ptr %dtorp.i73, align 8
  %71 = icmp eq ptr %dtor.i74, null
  br i1 %71, label %skip_dtor.i67, label %call_dtor.i75

call_dtor.i75:                                    ; preds = %read_dtor.i72
  tail call void %dtor.i74(ptr nonnull %53)
  br label %skip_dtor.i67

skip_dtor.i67:                                    ; preds = %call_dtor.i75, %read_dtor.i72, %lookup_desc.i68, %do_free.i64
  tail call void @bucle_pool_free(ptr %hdr.i61)
  br label %bucle_arc_release.exit76

bucle_arc_release.exit76:                         ; preds = %write_cstr.exit, %skip_dtor.i67
  store ptr @__bucle.src.4.getp, ptr @__bucle.src.1.f, align 8
  store ptr @__bucle.src.4.gets, ptr @__bucle.src.2.fs, align 8
  store i64 3, ptr @__bucle.src.6.stored, align 8
  %72 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 3)
  %73 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %74 = getelementptr inbounds nuw i8, ptr %73, i64 16
  %75 = load ptr, ptr %74, align 8, !tbaa !16
  store i8 32, ptr %75, align 1
  %76 = load ptr, ptr %74, align 8, !tbaa !16
  %77 = getelementptr inbounds nuw i8, ptr %76, i64 1
  store i8 0, ptr %77, align 1, !tbaa !21
  store i64 1, ptr %73, align 8, !tbaa !22
  %78 = load ptr, ptr %74, align 8, !tbaa !16
  %79 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef %78) #26
  %80 = load ptr, ptr @__bucle.src.1.f, align 8
  %81 = tail call ptr %80()
  %82 = load i64, ptr %81, align 4
  %83 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %82)
  %putchar.i77 = tail call i32 @putchar(i32 10)
  %hdr.i79 = getelementptr i8, ptr %73, i64 -16
  %rc.i80 = load i64, ptr %hdr.i79, align 8
  %rc1.i81 = add i64 %rc.i80, -1
  store i64 %rc1.i81, ptr %hdr.i79, align 8
  %84 = icmp eq i64 %rc1.i81, 0
  br i1 %84, label %do_free.i82, label %bucle_arc_release.exit94

do_free.i82:                                      ; preds = %bucle_arc_release.exit76
  %tidp.i83 = getelementptr i8, ptr %73, i64 -8
  %tid.i84 = load i32, ptr %tidp.i83, align 4
  %85 = add i32 %tid.i84, -1
  %86 = icmp ult i32 %85, 63
  br i1 %86, label %lookup_desc.i86, label %skip_dtor.i85

lookup_desc.i86:                                  ; preds = %do_free.i82
  %idx.i87 = zext nneg i32 %tid.i84 to i64
  %slot.i88 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i87
  %desc.i89 = load ptr, ptr %slot.i88, align 8
  %87 = icmp eq ptr %desc.i89, null
  br i1 %87, label %skip_dtor.i85, label %read_dtor.i90

read_dtor.i90:                                    ; preds = %lookup_desc.i86
  %dtorp.i91 = getelementptr inbounds nuw i8, ptr %desc.i89, i64 16
  %dtor.i92 = load ptr, ptr %dtorp.i91, align 8
  %88 = icmp eq ptr %dtor.i92, null
  br i1 %88, label %skip_dtor.i85, label %call_dtor.i93

call_dtor.i93:                                    ; preds = %read_dtor.i90
  tail call void %dtor.i92(ptr nonnull %73)
  br label %skip_dtor.i85

skip_dtor.i85:                                    ; preds = %call_dtor.i93, %read_dtor.i90, %lookup_desc.i86, %do_free.i82
  tail call void @bucle_pool_free(ptr %hdr.i79)
  br label %bucle_arc_release.exit94

bucle_arc_release.exit94:                         ; preds = %bucle_arc_release.exit76, %skip_dtor.i85
  %89 = load ptr, ptr @__bucle.src.2.fs, align 8
  %90 = tail call ptr %89()
  %91 = load ptr, ptr %90, align 8
  %92 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 3)
  %93 = getelementptr inbounds nuw i8, ptr %92, i64 16
  %94 = load ptr, ptr %93, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(3) %94, ptr noundef nonnull align 1 dereferenceable(3) @.str.lit.124, i64 3, i1 false)
  %95 = load ptr, ptr %93, align 8, !tbaa !16
  %96 = getelementptr inbounds nuw i8, ptr %95, i64 3
  store i8 0, ptr %96, align 1, !tbaa !21
  store i64 3, ptr %92, align 8, !tbaa !22
  %97 = icmp eq ptr %91, null
  br i1 %97, label %.thread, label %99

.thread:                                          ; preds = %bucle_arc_release.exit94
  %98 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 3)
  br label %pascal_string_concat.exit

99:                                               ; preds = %bucle_arc_release.exit94
  %100 = load i64, ptr %91, align 8, !tbaa !22
  %101 = add i64 %100, 3
  %102 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %101)
  %103 = getelementptr inbounds nuw i8, ptr %91, i64 16
  %104 = load ptr, ptr %103, align 8, !tbaa !16
  br label %pascal_string_concat.exit

pascal_string_concat.exit:                        ; preds = %.thread, %99
  %105 = phi ptr [ %102, %99 ], [ %98, %.thread ]
  %106 = phi i64 [ %101, %99 ], [ 3, %.thread ]
  %107 = phi i64 [ %100, %99 ], [ 0, %.thread ]
  %108 = phi ptr [ %104, %99 ], [ @kPascalEmptyStringData, %.thread ]
  %109 = getelementptr inbounds nuw i8, ptr %105, i64 16
  %110 = load ptr, ptr %109, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %110, ptr align 1 %108, i64 %107, i1 false)
  %111 = load ptr, ptr %109, align 8, !tbaa !16
  %112 = load ptr, ptr %93, align 8, !tbaa !16
  %113 = getelementptr inbounds i8, ptr %111, i64 %107
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(3) %113, ptr noundef nonnull align 1 dereferenceable(3) %112, i64 3, i1 false)
  %114 = load ptr, ptr %109, align 8, !tbaa !16
  %115 = getelementptr inbounds i8, ptr %114, i64 %106
  store i8 0, ptr %115, align 1, !tbaa !21
  store i64 %106, ptr %105, align 8, !tbaa !22
  %116 = load ptr, ptr @__bucle.src.2.fs, align 8
  %117 = tail call ptr %116()
  %hdr.i95 = getelementptr i8, ptr %105, i64 -16
  %rc.i96 = load i64, ptr %hdr.i95, align 8
  %118 = add i64 %rc.i96, 1
  store i64 %118, ptr %hdr.i95, align 8
  %119 = load ptr, ptr %117, align 8
  %120 = icmp eq ptr %119, null
  br i1 %120, label %bucle_arc_release.exit113, label %do_release.i97

do_release.i97:                                   ; preds = %pascal_string_concat.exit
  %hdr.i98 = getelementptr i8, ptr %119, i64 -16
  %rc.i99 = load i64, ptr %hdr.i98, align 4
  %rc1.i100 = add i64 %rc.i99, -1
  store i64 %rc1.i100, ptr %hdr.i98, align 4
  %121 = icmp eq i64 %rc1.i100, 0
  br i1 %121, label %do_free.i101, label %bucle_arc_release.exit113

do_free.i101:                                     ; preds = %do_release.i97
  %tidp.i102 = getelementptr i8, ptr %119, i64 -8
  %tid.i103 = load i32, ptr %tidp.i102, align 4
  %122 = add i32 %tid.i103, -1
  %123 = icmp ult i32 %122, 63
  br i1 %123, label %lookup_desc.i105, label %skip_dtor.i104

lookup_desc.i105:                                 ; preds = %do_free.i101
  %idx.i106 = zext nneg i32 %tid.i103 to i64
  %slot.i107 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i106
  %desc.i108 = load ptr, ptr %slot.i107, align 8
  %124 = icmp eq ptr %desc.i108, null
  br i1 %124, label %skip_dtor.i104, label %read_dtor.i109

read_dtor.i109:                                   ; preds = %lookup_desc.i105
  %dtorp.i110 = getelementptr inbounds nuw i8, ptr %desc.i108, i64 16
  %dtor.i111 = load ptr, ptr %dtorp.i110, align 8
  %125 = icmp eq ptr %dtor.i111, null
  br i1 %125, label %skip_dtor.i104, label %call_dtor.i112

call_dtor.i112:                                   ; preds = %read_dtor.i109
  tail call void %dtor.i111(ptr nonnull %119)
  br label %skip_dtor.i104

skip_dtor.i104:                                   ; preds = %call_dtor.i112, %read_dtor.i109, %lookup_desc.i105, %do_free.i101
  tail call void @bucle_pool_free(ptr %hdr.i98)
  br label %bucle_arc_release.exit113

bucle_arc_release.exit113:                        ; preds = %pascal_string_concat.exit, %do_release.i97, %skip_dtor.i104
  store ptr %105, ptr %117, align 8
  %rc.i116 = load i64, ptr %hdr.i95, align 4
  %rc1.i117 = add i64 %rc.i116, -1
  store i64 %rc1.i117, ptr %hdr.i95, align 4
  %126 = icmp eq i64 %rc1.i117, 0
  br i1 %126, label %do_free.i118, label %bucle_arc_release.exit130

do_free.i118:                                     ; preds = %bucle_arc_release.exit113
  %tidp.i119 = getelementptr i8, ptr %105, i64 -8
  %tid.i120 = load i32, ptr %tidp.i119, align 4
  %127 = add i32 %tid.i120, -1
  %128 = icmp ult i32 %127, 63
  br i1 %128, label %lookup_desc.i122, label %skip_dtor.i121

lookup_desc.i122:                                 ; preds = %do_free.i118
  %idx.i123 = zext nneg i32 %tid.i120 to i64
  %slot.i124 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i123
  %desc.i125 = load ptr, ptr %slot.i124, align 8
  %129 = icmp eq ptr %desc.i125, null
  br i1 %129, label %skip_dtor.i121, label %read_dtor.i126

read_dtor.i126:                                   ; preds = %lookup_desc.i122
  %dtorp.i127 = getelementptr inbounds nuw i8, ptr %desc.i125, i64 16
  %dtor.i128 = load ptr, ptr %dtorp.i127, align 8
  %130 = icmp eq ptr %dtor.i128, null
  br i1 %130, label %skip_dtor.i121, label %call_dtor.i129

call_dtor.i129:                                   ; preds = %read_dtor.i126
  tail call void %dtor.i128(ptr nonnull %105)
  br label %skip_dtor.i121

skip_dtor.i121:                                   ; preds = %call_dtor.i129, %read_dtor.i126, %lookup_desc.i122, %do_free.i118
  tail call void @bucle_pool_free(ptr %hdr.i95)
  br label %bucle_arc_release.exit130

bucle_arc_release.exit130:                        ; preds = %bucle_arc_release.exit113, %skip_dtor.i121
  %hdr.i132 = getelementptr i8, ptr %92, i64 -16
  %rc.i133 = load i64, ptr %hdr.i132, align 4
  %rc1.i134 = add i64 %rc.i133, -1
  store i64 %rc1.i134, ptr %hdr.i132, align 4
  %131 = icmp eq i64 %rc1.i134, 0
  br i1 %131, label %do_free.i135, label %bucle_arc_release.exit147

do_free.i135:                                     ; preds = %bucle_arc_release.exit130
  %tidp.i136 = getelementptr i8, ptr %92, i64 -8
  %tid.i137 = load i32, ptr %tidp.i136, align 4
  %132 = add i32 %tid.i137, -1
  %133 = icmp ult i32 %132, 63
  br i1 %133, label %lookup_desc.i139, label %skip_dtor.i138

lookup_desc.i139:                                 ; preds = %do_free.i135
  %idx.i140 = zext nneg i32 %tid.i137 to i64
  %slot.i141 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i140
  %desc.i142 = load ptr, ptr %slot.i141, align 8
  %134 = icmp eq ptr %desc.i142, null
  br i1 %134, label %skip_dtor.i138, label %read_dtor.i143

read_dtor.i143:                                   ; preds = %lookup_desc.i139
  %dtorp.i144 = getelementptr inbounds nuw i8, ptr %desc.i142, i64 16
  %dtor.i145 = load ptr, ptr %dtorp.i144, align 8
  %135 = icmp eq ptr %dtor.i145, null
  br i1 %135, label %skip_dtor.i138, label %call_dtor.i146

call_dtor.i146:                                   ; preds = %read_dtor.i143
  tail call void %dtor.i145(ptr nonnull %92)
  br label %skip_dtor.i138

skip_dtor.i138:                                   ; preds = %call_dtor.i146, %read_dtor.i143, %lookup_desc.i139, %do_free.i135
  tail call void @bucle_pool_free(ptr %hdr.i132)
  br label %bucle_arc_release.exit147

bucle_arc_release.exit147:                        ; preds = %bucle_arc_release.exit130, %skip_dtor.i138
  %136 = load ptr, ptr @__bucle.src.2.fs, align 8
  %137 = tail call ptr %136()
  %138 = load ptr, ptr %137, align 8
  %139 = icmp eq ptr %138, null
  br i1 %139, label %write_cstr.exit148, label %140

140:                                              ; preds = %bucle_arc_release.exit147
  %141 = getelementptr inbounds nuw i8, ptr %138, i64 16
  %142 = load ptr, ptr %141, align 8, !tbaa !16
  br label %write_cstr.exit148

write_cstr.exit148:                               ; preds = %bucle_arc_release.exit147, %140
  %143 = phi ptr [ %142, %140 ], [ @kPascalEmptyStringData, %bucle_arc_release.exit147 ]
  %144 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef %143) #26
  %145 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %146 = getelementptr inbounds nuw i8, ptr %145, i64 16
  %147 = load ptr, ptr %146, align 8, !tbaa !16
  store i8 32, ptr %147, align 1
  %148 = load ptr, ptr %146, align 8, !tbaa !16
  %149 = getelementptr inbounds nuw i8, ptr %148, i64 1
  store i8 0, ptr %149, align 1, !tbaa !21
  store i64 1, ptr %145, align 8, !tbaa !22
  %150 = load ptr, ptr %146, align 8, !tbaa !16
  %151 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef %150) #26
  %152 = load ptr, ptr @__bucle.src.4.text, align 8
  %153 = icmp eq ptr %152, null
  br i1 %153, label %pascal_string_length.exit, label %154

154:                                              ; preds = %write_cstr.exit148
  %155 = load i64, ptr %152, align 8, !tbaa !22
  br label %pascal_string_length.exit

pascal_string_length.exit:                        ; preds = %write_cstr.exit148, %154
  %156 = phi i64 [ %155, %154 ], [ 0, %write_cstr.exit148 ]
  %157 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %156)
  %putchar.i149 = tail call i32 @putchar(i32 10)
  %hdr.i151 = getelementptr i8, ptr %145, i64 -16
  %rc.i152 = load i64, ptr %hdr.i151, align 4
  %rc1.i153 = add i64 %rc.i152, -1
  store i64 %rc1.i153, ptr %hdr.i151, align 4
  %158 = icmp eq i64 %rc1.i153, 0
  br i1 %158, label %do_free.i154, label %bucle_arc_release.exit166

do_free.i154:                                     ; preds = %pascal_string_length.exit
  %tidp.i155 = getelementptr i8, ptr %145, i64 -8
  %tid.i156 = load i32, ptr %tidp.i155, align 4
  %159 = add i32 %tid.i156, -1
  %160 = icmp ult i32 %159, 63
  br i1 %160, label %lookup_desc.i158, label %skip_dtor.i157

lookup_desc.i158:                                 ; preds = %do_free.i154
  %idx.i159 = zext nneg i32 %tid.i156 to i64
  %slot.i160 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i159
  %desc.i161 = load ptr, ptr %slot.i160, align 8
  %161 = icmp eq ptr %desc.i161, null
  br i1 %161, label %skip_dtor.i157, label %read_dtor.i162

read_dtor.i162:                                   ; preds = %lookup_desc.i158
  %dtorp.i163 = getelementptr inbounds nuw i8, ptr %desc.i161, i64 16
  %dtor.i164 = load ptr, ptr %dtorp.i163, align 8
  %162 = icmp eq ptr %dtor.i164, null
  br i1 %162, label %skip_dtor.i157, label %call_dtor.i165

call_dtor.i165:                                   ; preds = %read_dtor.i162
  tail call void %dtor.i164(ptr nonnull %145)
  br label %skip_dtor.i157

skip_dtor.i157:                                   ; preds = %call_dtor.i165, %read_dtor.i162, %lookup_desc.i158, %do_free.i154
  tail call void @bucle_pool_free(ptr %hdr.i151)
  br label %bucle_arc_release.exit166

bucle_arc_release.exit166:                        ; preds = %pascal_string_length.exit, %skip_dtor.i157
  %163 = load ptr, ptr @__bucle.src.1.f, align 8
  %164 = load ptr, ptr @__bucle.src.2.fs, align 8
  %165 = tail call ptr %163()
  %166 = load i64, ptr %165, align 4
  %167 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %166)
  %168 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %169 = getelementptr inbounds nuw i8, ptr %168, i64 16
  %170 = load ptr, ptr %169, align 8, !tbaa !16
  store i8 32, ptr %170, align 1
  %171 = load ptr, ptr %169, align 8, !tbaa !16
  %172 = getelementptr inbounds nuw i8, ptr %171, i64 1
  store i8 0, ptr %172, align 1, !tbaa !21
  store i64 1, ptr %168, align 8, !tbaa !22
  %173 = load ptr, ptr %169, align 8, !tbaa !16
  %174 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef %173) #26
  %175 = tail call ptr %164()
  %176 = load ptr, ptr %175, align 8
  %177 = icmp eq ptr %176, null
  br i1 %177, label %write_cstr.exit.i, label %178

178:                                              ; preds = %bucle_arc_release.exit166
  %179 = getelementptr inbounds nuw i8, ptr %176, i64 16
  %180 = load ptr, ptr %179, align 8, !tbaa !16
  br label %write_cstr.exit.i

write_cstr.exit.i:                                ; preds = %178, %bucle_arc_release.exit166
  %181 = phi ptr [ %180, %178 ], [ @kPascalEmptyStringData, %bucle_arc_release.exit166 ]
  %182 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef %181) #26
  %putchar.i.i = tail call i32 @putchar(i32 10)
  %hdr.i.i = getelementptr i8, ptr %168, i64 -16
  %rc.i.i = load i64, ptr %hdr.i.i, align 4
  %rc1.i.i = add i64 %rc.i.i, -1
  store i64 %rc1.i.i, ptr %hdr.i.i, align 4
  %183 = icmp eq i64 %rc1.i.i, 0
  br i1 %183, label %do_free.i.i, label %__bucle.src.4.show.exit

do_free.i.i:                                      ; preds = %write_cstr.exit.i
  %tidp.i.i = getelementptr i8, ptr %168, i64 -8
  %tid.i.i = load i32, ptr %tidp.i.i, align 4
  %184 = add i32 %tid.i.i, -1
  %185 = icmp ult i32 %184, 63
  br i1 %185, label %lookup_desc.i.i, label %skip_dtor.i.i

lookup_desc.i.i:                                  ; preds = %do_free.i.i
  %idx.i.i167 = zext nneg i32 %tid.i.i to i64
  %slot.i.i168 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i167
  %desc.i.i = load ptr, ptr %slot.i.i168, align 8
  %186 = icmp eq ptr %desc.i.i, null
  br i1 %186, label %skip_dtor.i.i, label %read_dtor.i.i

read_dtor.i.i:                                    ; preds = %lookup_desc.i.i
  %dtorp.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i, i64 16
  %dtor.i.i = load ptr, ptr %dtorp.i.i, align 8
  %187 = icmp eq ptr %dtor.i.i, null
  br i1 %187, label %skip_dtor.i.i, label %call_dtor.i.i

call_dtor.i.i:                                    ; preds = %read_dtor.i.i
  tail call void %dtor.i.i(ptr nonnull %168)
  br label %skip_dtor.i.i

skip_dtor.i.i:                                    ; preds = %call_dtor.i.i, %read_dtor.i.i, %lookup_desc.i.i, %do_free.i.i
  tail call void @bucle_pool_free(ptr %hdr.i.i)
  br label %__bucle.src.4.show.exit

__bucle.src.4.show.exit:                          ; preds = %write_cstr.exit.i, %skip_dtor.i.i
  %188 = load i64, ptr @__bucle.src.6.stored, align 8
  %189 = add i64 %188, 10
  store i64 %189, ptr @__bucle.src.6.stored, align 8
  store ptr @__bucle.src.6.stored, ptr @__bucle.src.1.i, align 8
  %190 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %189)
  %putchar.i169 = tail call i32 @putchar(i32 10)
  %191 = load i64, ptr @__bucle.src.6.stored, align 8
  %192 = add i64 %191, 100
  store i64 %192, ptr @__bucle.src.6.stored, align 8
  %193 = shl i64 %192, 1
  %194 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %193)
  %putchar.i170 = tail call i32 @putchar(i32 10)
  %195 = load ptr, ptr @__bucle.src.4.text, align 8
  %196 = icmp eq ptr %195, null
  br i1 %196, label %bucle_arc_release.exit187, label %do_release.i171

do_release.i171:                                  ; preds = %__bucle.src.4.show.exit
  %hdr.i172 = getelementptr i8, ptr %195, i64 -16
  %rc.i173 = load i64, ptr %hdr.i172, align 4
  %rc1.i174 = add i64 %rc.i173, -1
  store i64 %rc1.i174, ptr %hdr.i172, align 4
  %197 = icmp eq i64 %rc1.i174, 0
  br i1 %197, label %do_free.i175, label %bucle_arc_release.exit187

do_free.i175:                                     ; preds = %do_release.i171
  %tidp.i176 = getelementptr i8, ptr %195, i64 -8
  %tid.i177 = load i32, ptr %tidp.i176, align 4
  %198 = add i32 %tid.i177, -1
  %199 = icmp ult i32 %198, 63
  br i1 %199, label %lookup_desc.i179, label %skip_dtor.i178

lookup_desc.i179:                                 ; preds = %do_free.i175
  %idx.i180 = zext nneg i32 %tid.i177 to i64
  %slot.i181 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i180
  %desc.i182 = load ptr, ptr %slot.i181, align 8
  %200 = icmp eq ptr %desc.i182, null
  br i1 %200, label %skip_dtor.i178, label %read_dtor.i183

read_dtor.i183:                                   ; preds = %lookup_desc.i179
  %dtorp.i184 = getelementptr inbounds nuw i8, ptr %desc.i182, i64 16
  %dtor.i185 = load ptr, ptr %dtorp.i184, align 8
  %201 = icmp eq ptr %dtor.i185, null
  br i1 %201, label %skip_dtor.i178, label %call_dtor.i186

call_dtor.i186:                                   ; preds = %read_dtor.i183
  tail call void %dtor.i185(ptr nonnull %195)
  br label %skip_dtor.i178

skip_dtor.i178:                                   ; preds = %call_dtor.i186, %read_dtor.i183, %lookup_desc.i179, %do_free.i175
  tail call void @bucle_pool_free(ptr %hdr.i172)
  br label %bucle_arc_release.exit187

bucle_arc_release.exit187:                        ; preds = %__bucle.src.4.show.exit, %do_release.i171, %skip_dtor.i178
  %202 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.4.node, i64 8), align 8
  %203 = icmp eq ptr %202, null
  br i1 %203, label %bucle_arc_release.exit204, label %do_release.i188

do_release.i188:                                  ; preds = %bucle_arc_release.exit187
  %hdr.i189 = getelementptr i8, ptr %202, i64 -16
  %rc.i190 = load i64, ptr %hdr.i189, align 4
  %rc1.i191 = add i64 %rc.i190, -1
  store i64 %rc1.i191, ptr %hdr.i189, align 4
  %204 = icmp eq i64 %rc1.i191, 0
  br i1 %204, label %do_free.i192, label %bucle_arc_release.exit204

do_free.i192:                                     ; preds = %do_release.i188
  %tidp.i193 = getelementptr i8, ptr %202, i64 -8
  %tid.i194 = load i32, ptr %tidp.i193, align 4
  %205 = add i32 %tid.i194, -1
  %206 = icmp ult i32 %205, 63
  br i1 %206, label %lookup_desc.i196, label %skip_dtor.i195

lookup_desc.i196:                                 ; preds = %do_free.i192
  %idx.i197 = zext nneg i32 %tid.i194 to i64
  %slot.i198 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i197
  %desc.i199 = load ptr, ptr %slot.i198, align 8
  %207 = icmp eq ptr %desc.i199, null
  br i1 %207, label %skip_dtor.i195, label %read_dtor.i200

read_dtor.i200:                                   ; preds = %lookup_desc.i196
  %dtorp.i201 = getelementptr inbounds nuw i8, ptr %desc.i199, i64 16
  %dtor.i202 = load ptr, ptr %dtorp.i201, align 8
  %208 = icmp eq ptr %dtor.i202, null
  br i1 %208, label %skip_dtor.i195, label %call_dtor.i203

call_dtor.i203:                                   ; preds = %read_dtor.i200
  tail call void %dtor.i202(ptr nonnull %202)
  br label %skip_dtor.i195

skip_dtor.i195:                                   ; preds = %call_dtor.i203, %read_dtor.i200, %lookup_desc.i196, %do_free.i192
  tail call void @bucle_pool_free(ptr %hdr.i189)
  br label %bucle_arc_release.exit204

bucle_arc_release.exit204:                        ; preds = %bucle_arc_release.exit187, %do_release.i188, %skip_dtor.i195
  ret i32 0
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal noundef nonnull ptr @__bucle.src.4.getp() #1 {
entry:
  %0 = load i64, ptr @__bucle.src.6.stored, align 8
  %1 = add i64 %0, 100
  store i64 %1, ptr @__bucle.src.6.stored, align 8
  ret ptr @__bucle.src.6.stored
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define internal noundef nonnull ptr @__bucle.src.4.gets() #2 {
entry:
  ret ptr @__bucle.src.4.text
}

; Function Attrs: nofree nounwind uwtable
define void @write_i64(i64 %0) local_unnamed_addr #3 {
entry:
  %1 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %0)
  ret void
}

; Function Attrs: nofree nounwind uwtable
define void @write_newline() local_unnamed_addr #3 {
entry:
  %putchar = tail call i32 @putchar(i32 10)
  ret void
}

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

; Function Attrs: mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define internal void @pascal_string_arc_destructor(ptr noundef readonly captures(address) %0) #5 {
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
declare dso_local void @free(ptr allocptr noundef captures(none)) local_unnamed_addr #6

; Function Attrs: nofree nounwind uwtable
define dso_local void @pascal_strings_init() local_unnamed_addr #7 {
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

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @pascal_string_length(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #11 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %5, label %3

3:                                                ; preds = %1
  %4 = load i64, ptr %0, align 8, !tbaa !22
  br label %5

5:                                                ; preds = %1, %3
  %6 = phi i64 [ %4, %3 ], [ 0, %1 ]
  ret i64 %6
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umax.i64(i64, i64) #12

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #13

; Function Attrs: mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @realloc(ptr allocptr noundef captures(none), i64 noundef) local_unnamed_addr #14

; Function Attrs: nofree nounwind uwtable
define dso_local nonnull ptr @pascal_string_concat(ptr noundef readonly captures(address_is_null) %0, ptr noundef readonly captures(address_is_null) %1) local_unnamed_addr #9 {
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
define dso_local void @write_cstr(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #9 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %6, label %3

3:                                                ; preds = %1
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %5 = load ptr, ptr %4, align 8, !tbaa !16
  br label %6

6:                                                ; preds = %1, %3
  %7 = phi ptr [ %5, %3 ], [ @kPascalEmptyStringData, %1 ]
  %8 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef %7) #26
  ret void
}

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #15

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #16 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef nonnull @.str.11) #26
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef %0) #26
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #27
  unreachable
}

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #17

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #16 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef nonnull @.str.2.20) #26
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef %0) #26
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef nonnull @.str.3) #26
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %1) #26
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.31)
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
  tail call fastcc void @pool_foreign_block(ptr noundef nonnull @.str.18) #29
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
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef nonnull @.str.2.20) #26
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef %0) #26
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.32)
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
  tail call fastcc void @pool_foreign_block(ptr noundef nonnull @.str.1.19) #29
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
attributes #1 = { mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable }
attributes #2 = { mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable }
attributes #3 = { nofree nounwind uwtable }
attributes #4 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable }
attributes #5 = { mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #6 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #7 = { nofree nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #8 = { mustprogress nofree nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #9 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #10 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #11 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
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
