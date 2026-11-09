; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@__bucle.src.1.x = local_unnamed_addr global { i64, [3 x i64], [3 x i64], [2 x ptr] } zeroinitializer, align 32
@__bucle.src.1.y = local_unnamed_addr global { i64, [3 x i64], [3 x i64], [2 x ptr] } zeroinitializer
@__bucle.src.4.bags = local_unnamed_addr global [2 x { i64, [3 x i64], [3 x i64], [2 x ptr] }] zeroinitializer
@__bucle.src.6.copies = local_unnamed_addr global [2 x { i64, [3 x i64], [3 x i64], [2 x ptr] }] zeroinitializer
@__bucle.src.5.flags = local_unnamed_addr global [2 x [3 x i64]] zeroinitializer
@__bucle.src.2.fp = local_unnamed_addr global ptr null
@__bucle.src.1.w = local_unnamed_addr global [3 x i64] zeroinitializer
@__bucle.src.1.t = local_unnamed_addr global [2 x ptr] zeroinitializer
@__bucle.src.5.guard = local_unnamed_addr global i64 0
@.str.lit.610 = private unnamed_addr constant [8 x i8] c"changed\00", align 1
@.str.lit.845 = private unnamed_addr constant [4 x i8] c"new\00", align 1
@.str.lit.69 = private unnamed_addr constant [2 x i8] c" \00", align 1
@.str.lit.80 = private unnamed_addr constant [2 x i8] c"/\00", align 1
@.str.lit.189 = private unnamed_addr constant [7 x i8] c"bumped\00", align 1
@.str.lit.279 = private unnamed_addr constant [5 x i8] c"made\00", align 1
@.str.lit.291 = private unnamed_addr constant [6 x i8] c"fresh\00", align 1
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
  store i64 77, ptr @__bucle.src.5.guard, align 8
  %6 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.279, i64 4)
  %hdr.i.i = getelementptr i8, ptr %6, i64 -16
  %rc.i.i = load i64, ptr %hdr.i.i, align 4
  %7 = icmp eq i64 %rc.i.i, 0
  br i1 %7, label %do_free.i.i, label %bucle_arc_release.exit.i

do_free.i.i:                                      ; preds = %pascal_strings_init.exit
  %tidp.i.i = getelementptr i8, ptr %6, i64 -8
  %tid.i.i = load i32, ptr %tidp.i.i, align 4
  %8 = add i32 %tid.i.i, -1
  %9 = icmp ult i32 %8, 63
  br i1 %9, label %lookup_desc.i.i, label %skip_dtor.i.i

lookup_desc.i.i:                                  ; preds = %do_free.i.i
  %idx.i.i32 = zext nneg i32 %tid.i.i to i64
  %slot.i.i33 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i32
  %desc.i.i = load ptr, ptr %slot.i.i33, align 8
  %10 = icmp eq ptr %desc.i.i, null
  br i1 %10, label %skip_dtor.i.i, label %read_dtor.i.i

read_dtor.i.i:                                    ; preds = %lookup_desc.i.i
  %dtorp.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i, i64 16
  %dtor.i.i = load ptr, ptr %dtorp.i.i, align 8
  %11 = icmp eq ptr %dtor.i.i, null
  br i1 %11, label %skip_dtor.i.i, label %call_dtor.i.i

call_dtor.i.i:                                    ; preds = %read_dtor.i.i
  tail call void %dtor.i.i(ptr nonnull %6)
  br label %skip_dtor.i.i

skip_dtor.i.i:                                    ; preds = %call_dtor.i.i, %read_dtor.i.i, %lookup_desc.i.i, %do_free.i.i
  tail call void @bucle_pool_free(ptr %hdr.i.i)
  br label %bucle_arc_release.exit.i

bucle_arc_release.exit.i:                         ; preds = %skip_dtor.i.i, %pascal_strings_init.exit
  %12 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.291, i64 5)
  %hdr.i39.i = getelementptr i8, ptr %12, i64 -16
  %rc.i40.i = load i64, ptr %hdr.i39.i, align 4
  %13 = icmp eq i64 %rc.i40.i, 0
  br i1 %13, label %do_free.i44.i, label %bucle_arc_release.exit56.i

do_free.i44.i:                                    ; preds = %bucle_arc_release.exit.i
  %tidp.i45.i = getelementptr i8, ptr %12, i64 -8
  %tid.i46.i = load i32, ptr %tidp.i45.i, align 4
  %14 = add i32 %tid.i46.i, -1
  %15 = icmp ult i32 %14, 63
  br i1 %15, label %lookup_desc.i48.i, label %skip_dtor.i47.i

lookup_desc.i48.i:                                ; preds = %do_free.i44.i
  %idx.i49.i = zext nneg i32 %tid.i46.i to i64
  %slot.i50.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i49.i
  %desc.i51.i = load ptr, ptr %slot.i50.i, align 8
  %16 = icmp eq ptr %desc.i51.i, null
  br i1 %16, label %skip_dtor.i47.i, label %read_dtor.i52.i

read_dtor.i52.i:                                  ; preds = %lookup_desc.i48.i
  %dtorp.i53.i = getelementptr inbounds nuw i8, ptr %desc.i51.i, i64 16
  %dtor.i54.i = load ptr, ptr %dtorp.i53.i, align 8
  %17 = icmp eq ptr %dtor.i54.i, null
  br i1 %17, label %skip_dtor.i47.i, label %call_dtor.i55.i

call_dtor.i55.i:                                  ; preds = %read_dtor.i52.i
  tail call void %dtor.i54.i(ptr nonnull %12)
  br label %skip_dtor.i47.i

skip_dtor.i47.i:                                  ; preds = %call_dtor.i55.i, %read_dtor.i52.i, %lookup_desc.i48.i, %do_free.i44.i
  tail call void @bucle_pool_free(ptr %hdr.i39.i)
  br label %bucle_arc_release.exit56.i

bucle_arc_release.exit56.i:                       ; preds = %skip_dtor.i47.i, %bucle_arc_release.exit.i
  %rc.i58.i = load i64, ptr %hdr.i.i, align 4
  %18 = add i64 %rc.i58.i, 1
  store i64 %18, ptr %hdr.i.i, align 4
  %rc.i60.i = load i64, ptr %hdr.i39.i, align 4
  %19 = add i64 %rc.i60.i, 1
  store i64 %19, ptr %hdr.i39.i, align 4
  %rc.i62.i = load i64, ptr %hdr.i.i, align 4
  %rc1.i63.i = add i64 %rc.i62.i, -1
  store i64 %rc1.i63.i, ptr %hdr.i.i, align 4
  %20 = icmp eq i64 %rc1.i63.i, 0
  br i1 %20, label %do_free.i64.i, label %bucle_arc_release.exit76.i

do_free.i64.i:                                    ; preds = %bucle_arc_release.exit56.i
  %tidp.i65.i = getelementptr i8, ptr %6, i64 -8
  %tid.i66.i = load i32, ptr %tidp.i65.i, align 4
  %21 = add i32 %tid.i66.i, -1
  %22 = icmp ult i32 %21, 63
  br i1 %22, label %lookup_desc.i68.i, label %skip_dtor.i67.i

lookup_desc.i68.i:                                ; preds = %do_free.i64.i
  %idx.i69.i = zext nneg i32 %tid.i66.i to i64
  %slot.i70.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i69.i
  %desc.i71.i = load ptr, ptr %slot.i70.i, align 8
  %23 = icmp eq ptr %desc.i71.i, null
  br i1 %23, label %skip_dtor.i67.i, label %read_dtor.i72.i

read_dtor.i72.i:                                  ; preds = %lookup_desc.i68.i
  %dtorp.i73.i = getelementptr inbounds nuw i8, ptr %desc.i71.i, i64 16
  %dtor.i74.i = load ptr, ptr %dtorp.i73.i, align 8
  %24 = icmp eq ptr %dtor.i74.i, null
  br i1 %24, label %skip_dtor.i67.i, label %call_dtor.i75.i

call_dtor.i75.i:                                  ; preds = %read_dtor.i72.i
  tail call void %dtor.i74.i(ptr nonnull %6)
  br label %skip_dtor.i67.i

skip_dtor.i67.i:                                  ; preds = %call_dtor.i75.i, %read_dtor.i72.i, %lookup_desc.i68.i, %do_free.i64.i
  tail call void @bucle_pool_free(ptr %hdr.i.i)
  br label %bucle_arc_release.exit76.i

bucle_arc_release.exit76.i:                       ; preds = %skip_dtor.i67.i, %bucle_arc_release.exit56.i
  %rc.i78.i = load i64, ptr %hdr.i39.i, align 4
  %rc1.i79.i = add i64 %rc.i78.i, -1
  store i64 %rc1.i79.i, ptr %hdr.i39.i, align 4
  %25 = icmp eq i64 %rc1.i79.i, 0
  br i1 %25, label %do_free.i80.i, label %__bucle.src.4.make.exit

do_free.i80.i:                                    ; preds = %bucle_arc_release.exit76.i
  %tidp.i81.i = getelementptr i8, ptr %12, i64 -8
  %tid.i82.i = load i32, ptr %tidp.i81.i, align 4
  %26 = add i32 %tid.i82.i, -1
  %27 = icmp ult i32 %26, 63
  br i1 %27, label %lookup_desc.i84.i, label %skip_dtor.i83.i

lookup_desc.i84.i:                                ; preds = %do_free.i80.i
  %idx.i85.i = zext nneg i32 %tid.i82.i to i64
  %slot.i86.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i85.i
  %desc.i87.i = load ptr, ptr %slot.i86.i, align 8
  %28 = icmp eq ptr %desc.i87.i, null
  br i1 %28, label %skip_dtor.i83.i, label %read_dtor.i88.i

read_dtor.i88.i:                                  ; preds = %lookup_desc.i84.i
  %dtorp.i89.i = getelementptr inbounds nuw i8, ptr %desc.i87.i, i64 16
  %dtor.i90.i = load ptr, ptr %dtorp.i89.i, align 8
  %29 = icmp eq ptr %dtor.i90.i, null
  br i1 %29, label %skip_dtor.i83.i, label %call_dtor.i91.i

call_dtor.i91.i:                                  ; preds = %read_dtor.i88.i
  tail call void %dtor.i90.i(ptr nonnull %12)
  br label %skip_dtor.i83.i

skip_dtor.i83.i:                                  ; preds = %call_dtor.i91.i, %read_dtor.i88.i, %lookup_desc.i84.i, %do_free.i80.i
  tail call void @bucle_pool_free(ptr %hdr.i39.i)
  br label %__bucle.src.4.make.exit

__bucle.src.4.make.exit:                          ; preds = %bucle_arc_release.exit76.i, %skip_dtor.i83.i
  %.fca.3.0.insert.i = insertvalue { i64, [3 x i64], [3 x i64], [2 x ptr] } { i64 4, [3 x i64] [i64 4, i64 5, i64 6], [3 x i64] [i64 0, i64 0, i64 2], [2 x ptr] undef }, ptr %6, 3, 0
  %.fca.3.1.insert25.i = insertvalue { i64, [3 x i64], [3 x i64], [2 x ptr] } %.fca.3.0.insert.i, ptr %12, 3, 1
  %30 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.x, i64 56), align 8
  %31 = icmp eq ptr %30, null
  br i1 %31, label %bucle_arc_release.exit, label %do_release.i

do_release.i:                                     ; preds = %__bucle.src.4.make.exit
  %hdr.i = getelementptr i8, ptr %30, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 4
  %rc1.i = add i64 %rc.i, -1
  store i64 %rc1.i, ptr %hdr.i, align 4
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
  tail call void @bucle_pool_free(ptr %hdr.i)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %__bucle.src.4.make.exit, %do_release.i, %skip_dtor.i
  %37 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.x, i64 64), align 32
  %38 = icmp eq ptr %37, null
  br i1 %38, label %bucle_arc_release.exit50, label %do_release.i34

do_release.i34:                                   ; preds = %bucle_arc_release.exit
  %hdr.i35 = getelementptr i8, ptr %37, i64 -16
  %rc.i36 = load i64, ptr %hdr.i35, align 4
  %rc1.i37 = add i64 %rc.i36, -1
  store i64 %rc1.i37, ptr %hdr.i35, align 4
  %39 = icmp eq i64 %rc1.i37, 0
  br i1 %39, label %do_free.i38, label %bucle_arc_release.exit50

do_free.i38:                                      ; preds = %do_release.i34
  %tidp.i39 = getelementptr i8, ptr %37, i64 -8
  %tid.i40 = load i32, ptr %tidp.i39, align 4
  %40 = add i32 %tid.i40, -1
  %41 = icmp ult i32 %40, 63
  br i1 %41, label %lookup_desc.i42, label %skip_dtor.i41

lookup_desc.i42:                                  ; preds = %do_free.i38
  %idx.i43 = zext nneg i32 %tid.i40 to i64
  %slot.i44 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i43
  %desc.i45 = load ptr, ptr %slot.i44, align 8
  %42 = icmp eq ptr %desc.i45, null
  br i1 %42, label %skip_dtor.i41, label %read_dtor.i46

read_dtor.i46:                                    ; preds = %lookup_desc.i42
  %dtorp.i47 = getelementptr inbounds nuw i8, ptr %desc.i45, i64 16
  %dtor.i48 = load ptr, ptr %dtorp.i47, align 8
  %43 = icmp eq ptr %dtor.i48, null
  br i1 %43, label %skip_dtor.i41, label %call_dtor.i49

call_dtor.i49:                                    ; preds = %read_dtor.i46
  tail call void %dtor.i48(ptr nonnull %37)
  br label %skip_dtor.i41

skip_dtor.i41:                                    ; preds = %call_dtor.i49, %read_dtor.i46, %lookup_desc.i42, %do_free.i38
  tail call void @bucle_pool_free(ptr %hdr.i35)
  br label %bucle_arc_release.exit50

bucle_arc_release.exit50:                         ; preds = %bucle_arc_release.exit, %do_release.i34, %skip_dtor.i41
  store <4 x i64> <i64 4, i64 4, i64 5, i64 6>, ptr @__bucle.src.1.x, align 32
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) getelementptr inbounds nuw (i8, ptr @__bucle.src.1.x, i64 32), i8 0, i64 16, i1 false)
  store i64 2, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.x, i64 48), align 16
  store ptr %6, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.x, i64 56), align 8
  store ptr %12, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.x, i64 64), align 32
  tail call fastcc void @__bucle.src.7.showbag({ i64, [3 x i64], [3 x i64], [2 x ptr] } %.fca.3.1.insert25.i)
  %44 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.y, i64 56), align 8
  %45 = icmp eq ptr %44, null
  br i1 %45, label %bucle_arc_release.exit67, label %do_release.i51

do_release.i51:                                   ; preds = %bucle_arc_release.exit50
  %hdr.i52 = getelementptr i8, ptr %44, i64 -16
  %rc.i53 = load i64, ptr %hdr.i52, align 4
  %rc1.i54 = add i64 %rc.i53, -1
  store i64 %rc1.i54, ptr %hdr.i52, align 4
  %46 = icmp eq i64 %rc1.i54, 0
  br i1 %46, label %do_free.i55, label %bucle_arc_release.exit67

do_free.i55:                                      ; preds = %do_release.i51
  %tidp.i56 = getelementptr i8, ptr %44, i64 -8
  %tid.i57 = load i32, ptr %tidp.i56, align 4
  %47 = add i32 %tid.i57, -1
  %48 = icmp ult i32 %47, 63
  br i1 %48, label %lookup_desc.i59, label %skip_dtor.i58

lookup_desc.i59:                                  ; preds = %do_free.i55
  %idx.i60 = zext nneg i32 %tid.i57 to i64
  %slot.i61 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i60
  %desc.i62 = load ptr, ptr %slot.i61, align 8
  %49 = icmp eq ptr %desc.i62, null
  br i1 %49, label %skip_dtor.i58, label %read_dtor.i63

read_dtor.i63:                                    ; preds = %lookup_desc.i59
  %dtorp.i64 = getelementptr inbounds nuw i8, ptr %desc.i62, i64 16
  %dtor.i65 = load ptr, ptr %dtorp.i64, align 8
  %50 = icmp eq ptr %dtor.i65, null
  br i1 %50, label %skip_dtor.i58, label %call_dtor.i66

call_dtor.i66:                                    ; preds = %read_dtor.i63
  tail call void %dtor.i65(ptr nonnull %44)
  br label %skip_dtor.i58

skip_dtor.i58:                                    ; preds = %call_dtor.i66, %read_dtor.i63, %lookup_desc.i59, %do_free.i55
  tail call void @bucle_pool_free(ptr %hdr.i52)
  br label %bucle_arc_release.exit67

bucle_arc_release.exit67:                         ; preds = %bucle_arc_release.exit50, %do_release.i51, %skip_dtor.i58
  %51 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.y, i64 64), align 16
  %52 = icmp eq ptr %51, null
  br i1 %52, label %bucle_arc_release.exit84, label %do_release.i68

do_release.i68:                                   ; preds = %bucle_arc_release.exit67
  %hdr.i69 = getelementptr i8, ptr %51, i64 -16
  %rc.i70 = load i64, ptr %hdr.i69, align 4
  %rc1.i71 = add i64 %rc.i70, -1
  store i64 %rc1.i71, ptr %hdr.i69, align 4
  %53 = icmp eq i64 %rc1.i71, 0
  br i1 %53, label %do_free.i72, label %bucle_arc_release.exit84

do_free.i72:                                      ; preds = %do_release.i68
  %tidp.i73 = getelementptr i8, ptr %51, i64 -8
  %tid.i74 = load i32, ptr %tidp.i73, align 4
  %54 = add i32 %tid.i74, -1
  %55 = icmp ult i32 %54, 63
  br i1 %55, label %lookup_desc.i76, label %skip_dtor.i75

lookup_desc.i76:                                  ; preds = %do_free.i72
  %idx.i77 = zext nneg i32 %tid.i74 to i64
  %slot.i78 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i77
  %desc.i79 = load ptr, ptr %slot.i78, align 8
  %56 = icmp eq ptr %desc.i79, null
  br i1 %56, label %skip_dtor.i75, label %read_dtor.i80

read_dtor.i80:                                    ; preds = %lookup_desc.i76
  %dtorp.i81 = getelementptr inbounds nuw i8, ptr %desc.i79, i64 16
  %dtor.i82 = load ptr, ptr %dtorp.i81, align 8
  %57 = icmp eq ptr %dtor.i82, null
  br i1 %57, label %skip_dtor.i75, label %call_dtor.i83

call_dtor.i83:                                    ; preds = %read_dtor.i80
  tail call void %dtor.i82(ptr nonnull %51)
  br label %skip_dtor.i75

skip_dtor.i75:                                    ; preds = %call_dtor.i83, %read_dtor.i80, %lookup_desc.i76, %do_free.i72
  tail call void @bucle_pool_free(ptr %hdr.i69)
  br label %bucle_arc_release.exit84

bucle_arc_release.exit84:                         ; preds = %bucle_arc_release.exit67, %do_release.i68, %skip_dtor.i75
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(72) @__bucle.src.1.y, ptr noundef nonnull align 16 dereferenceable(72) @__bucle.src.1.x, i64 72, i1 false)
  %58 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.y, i64 56), align 8
  %59 = icmp eq ptr %58, null
  br i1 %59, label %bucle_arc_retain.exit, label %do_retain.i

do_retain.i:                                      ; preds = %bucle_arc_release.exit84
  %hdr.i85 = getelementptr i8, ptr %58, i64 -16
  %rc.i86 = load i64, ptr %hdr.i85, align 4
  %60 = add i64 %rc.i86, 1
  store i64 %60, ptr %hdr.i85, align 4
  br label %bucle_arc_retain.exit

bucle_arc_retain.exit:                            ; preds = %bucle_arc_release.exit84, %do_retain.i
  %61 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.y, i64 64), align 16
  %62 = icmp eq ptr %61, null
  br i1 %62, label %bucle_arc_retain.exit90, label %do_retain.i87

do_retain.i87:                                    ; preds = %bucle_arc_retain.exit
  %hdr.i88 = getelementptr i8, ptr %61, i64 -16
  %rc.i89 = load i64, ptr %hdr.i88, align 4
  %63 = add i64 %rc.i89, 1
  store i64 %63, ptr %hdr.i88, align 4
  br label %bucle_arc_retain.exit90

bucle_arc_retain.exit90:                          ; preds = %bucle_arc_retain.exit, %do_retain.i87
  %64 = load <2 x i64>, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.y, i64 24), align 8
  %65 = add <2 x i64> %64, <i64 100, i64 poison>
  %66 = or <2 x i64> %64, <i64 poison, i64 32>
  %67 = shufflevector <2 x i64> %65, <2 x i64> %66, <2 x i32> <i32 0, i32 3>
  store <2 x i64> %67, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.y, i64 24), align 8
  %68 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.189, i64 6)
  %hdr.i.i91 = getelementptr i8, ptr %68, i64 -16
  %rc.i.i92 = load i64, ptr %hdr.i.i91, align 4
  %69 = add i64 %rc.i.i92, 1
  store i64 %69, ptr %hdr.i.i91, align 4
  %70 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.y, i64 64), align 16
  %71 = icmp eq ptr %70, null
  br i1 %71, label %bucle_arc_release.exit.i93, label %do_release.i.i

do_release.i.i:                                   ; preds = %bucle_arc_retain.exit90
  %hdr.i1.i = getelementptr i8, ptr %70, i64 -16
  %rc.i2.i = load i64, ptr %hdr.i1.i, align 4
  %rc1.i.i = add i64 %rc.i2.i, -1
  store i64 %rc1.i.i, ptr %hdr.i1.i, align 4
  %72 = icmp eq i64 %rc1.i.i, 0
  br i1 %72, label %do_free.i.i94, label %bucle_arc_release.exit.i93

do_free.i.i94:                                    ; preds = %do_release.i.i
  %tidp.i.i95 = getelementptr i8, ptr %70, i64 -8
  %tid.i.i96 = load i32, ptr %tidp.i.i95, align 4
  %73 = add i32 %tid.i.i96, -1
  %74 = icmp ult i32 %73, 63
  br i1 %74, label %lookup_desc.i.i98, label %skip_dtor.i.i97

lookup_desc.i.i98:                                ; preds = %do_free.i.i94
  %idx.i.i99 = zext nneg i32 %tid.i.i96 to i64
  %slot.i.i100 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i99
  %desc.i.i101 = load ptr, ptr %slot.i.i100, align 8
  %75 = icmp eq ptr %desc.i.i101, null
  br i1 %75, label %skip_dtor.i.i97, label %read_dtor.i.i102

read_dtor.i.i102:                                 ; preds = %lookup_desc.i.i98
  %dtorp.i.i103 = getelementptr inbounds nuw i8, ptr %desc.i.i101, i64 16
  %dtor.i.i104 = load ptr, ptr %dtorp.i.i103, align 8
  %76 = icmp eq ptr %dtor.i.i104, null
  br i1 %76, label %skip_dtor.i.i97, label %call_dtor.i.i105

call_dtor.i.i105:                                 ; preds = %read_dtor.i.i102
  tail call void %dtor.i.i104(ptr nonnull %70)
  br label %skip_dtor.i.i97

skip_dtor.i.i97:                                  ; preds = %call_dtor.i.i105, %read_dtor.i.i102, %lookup_desc.i.i98, %do_free.i.i94
  tail call void @bucle_pool_free(ptr %hdr.i1.i)
  br label %bucle_arc_release.exit.i93

bucle_arc_release.exit.i93:                       ; preds = %skip_dtor.i.i97, %do_release.i.i, %bucle_arc_retain.exit90
  store ptr %68, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.y, i64 64), align 16
  %rc.i5.i = load i64, ptr %hdr.i.i91, align 4
  %rc1.i6.i = add i64 %rc.i5.i, -1
  store i64 %rc1.i6.i, ptr %hdr.i.i91, align 4
  %77 = icmp eq i64 %rc1.i6.i, 0
  br i1 %77, label %do_free.i7.i, label %__bucle.src.4.bump.exit

do_free.i7.i:                                     ; preds = %bucle_arc_release.exit.i93
  %tidp.i8.i = getelementptr i8, ptr %68, i64 -8
  %tid.i9.i = load i32, ptr %tidp.i8.i, align 4
  %78 = add i32 %tid.i9.i, -1
  %79 = icmp ult i32 %78, 63
  br i1 %79, label %lookup_desc.i11.i, label %skip_dtor.i10.i

lookup_desc.i11.i:                                ; preds = %do_free.i7.i
  %idx.i12.i = zext nneg i32 %tid.i9.i to i64
  %slot.i13.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i12.i
  %desc.i14.i = load ptr, ptr %slot.i13.i, align 8
  %80 = icmp eq ptr %desc.i14.i, null
  br i1 %80, label %skip_dtor.i10.i, label %read_dtor.i15.i

read_dtor.i15.i:                                  ; preds = %lookup_desc.i11.i
  %dtorp.i16.i = getelementptr inbounds nuw i8, ptr %desc.i14.i, i64 16
  %dtor.i17.i = load ptr, ptr %dtorp.i16.i, align 8
  %81 = icmp eq ptr %dtor.i17.i, null
  br i1 %81, label %skip_dtor.i10.i, label %call_dtor.i18.i

call_dtor.i18.i:                                  ; preds = %read_dtor.i15.i
  tail call void %dtor.i17.i(ptr nonnull %68)
  br label %skip_dtor.i10.i

skip_dtor.i10.i:                                  ; preds = %call_dtor.i18.i, %read_dtor.i15.i, %lookup_desc.i11.i, %do_free.i7.i
  tail call void @bucle_pool_free(ptr %hdr.i.i91)
  br label %__bucle.src.4.bump.exit

__bucle.src.4.bump.exit:                          ; preds = %bucle_arc_release.exit.i93, %skip_dtor.i10.i
  %.unpack = load i64, ptr @__bucle.src.1.y, align 16
  %82 = insertvalue { i64, [3 x i64], [3 x i64], [2 x ptr] } poison, i64 %.unpack, 0
  %.unpack9.unpack = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.y, i64 8), align 8
  %83 = insertvalue [3 x i64] poison, i64 %.unpack9.unpack, 0
  %.unpack9.unpack12 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.y, i64 16), align 16
  %84 = insertvalue [3 x i64] %83, i64 %.unpack9.unpack12, 1
  %.unpack9.unpack13 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.y, i64 24), align 8
  %.unpack914 = insertvalue [3 x i64] %84, i64 %.unpack9.unpack13, 2
  %85 = insertvalue { i64, [3 x i64], [3 x i64], [2 x ptr] } %82, [3 x i64] %.unpack914, 1
  %.unpack10.unpack = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.y, i64 32), align 16
  %86 = insertvalue [3 x i64] poison, i64 %.unpack10.unpack, 0
  %.unpack10.unpack15 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.y, i64 40), align 8
  %87 = insertvalue [3 x i64] %86, i64 %.unpack10.unpack15, 1
  %.unpack10.unpack16 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.y, i64 48), align 16
  %.unpack1017 = insertvalue [3 x i64] %87, i64 %.unpack10.unpack16, 2
  %88 = insertvalue { i64, [3 x i64], [3 x i64], [2 x ptr] } %85, [3 x i64] %.unpack1017, 2
  %.unpack11.unpack = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.y, i64 56), align 8
  %89 = insertvalue [2 x ptr] poison, ptr %.unpack11.unpack, 0
  %.unpack11.unpack18 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.y, i64 64), align 16
  %.unpack1119 = insertvalue [2 x ptr] %89, ptr %.unpack11.unpack18, 1
  %90 = insertvalue { i64, [3 x i64], [3 x i64], [2 x ptr] } %88, [2 x ptr] %.unpack1119, 3
  tail call fastcc void @__bucle.src.7.showbag({ i64, [3 x i64], [3 x i64], [2 x ptr] } %90)
  %.unpack20 = load i64, ptr @__bucle.src.1.x, align 32
  %91 = insertvalue { i64, [3 x i64], [3 x i64], [2 x ptr] } poison, i64 %.unpack20, 0
  %.unpack21.unpack = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.x, i64 8), align 8
  %92 = insertvalue [3 x i64] poison, i64 %.unpack21.unpack, 0
  %.unpack21.unpack24 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.x, i64 16), align 16
  %93 = insertvalue [3 x i64] %92, i64 %.unpack21.unpack24, 1
  %.unpack21.unpack25 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.x, i64 24), align 8
  %.unpack2126 = insertvalue [3 x i64] %93, i64 %.unpack21.unpack25, 2
  %94 = insertvalue { i64, [3 x i64], [3 x i64], [2 x ptr] } %91, [3 x i64] %.unpack2126, 1
  %.unpack22.unpack = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.x, i64 32), align 32
  %95 = insertvalue [3 x i64] poison, i64 %.unpack22.unpack, 0
  %.unpack22.unpack27 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.x, i64 40), align 8
  %96 = insertvalue [3 x i64] %95, i64 %.unpack22.unpack27, 1
  %.unpack22.unpack28 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.x, i64 48), align 16
  %.unpack2229 = insertvalue [3 x i64] %96, i64 %.unpack22.unpack28, 2
  %97 = insertvalue { i64, [3 x i64], [3 x i64], [2 x ptr] } %94, [3 x i64] %.unpack2229, 2
  %.unpack23.unpack = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.x, i64 56), align 8
  %98 = insertvalue [2 x ptr] poison, ptr %.unpack23.unpack, 0
  %.unpack23.unpack30 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.x, i64 64), align 32
  %.unpack2331 = insertvalue [2 x ptr] %98, ptr %.unpack23.unpack30, 1
  %99 = insertvalue { i64, [3 x i64], [3 x i64], [2 x ptr] } %97, [2 x ptr] %.unpack2331, 3
  tail call fastcc void @__bucle.src.7.showbag({ i64, [3 x i64], [3 x i64], [2 x ptr] } %99)
  %100 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.y, i64 32), align 16
  %101 = and i64 %100, 32
  %.not = icmp eq i64 %101, 0
  %102 = select i1 %.not, ptr @.str.false, ptr @.str.true
  %103 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.str.4.18, ptr nonnull %102)
  %104 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.69, i64 1)
  %105 = getelementptr inbounds nuw i8, ptr %104, i64 16
  %106 = load ptr, ptr %105, align 8, !tbaa !16
  %107 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.18, ptr noundef %106) #23
  %108 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.x, i64 32), align 32
  %109 = and i64 %108, 32
  %.not785 = icmp eq i64 %109, 0
  %110 = select i1 %.not785, ptr @.str.false, ptr @.str.true
  %111 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.str.4.18, ptr nonnull %110)
  %112 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.69, i64 1)
  %113 = getelementptr inbounds nuw i8, ptr %112, i64 16
  %114 = load ptr, ptr %113, align 8, !tbaa !16
  %115 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.18, ptr noundef %114) #23
  %116 = load i64, ptr @__bucle.src.5.guard, align 8
  %117 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %116)
  %putchar.i = tail call i32 @putchar(i32 10)
  %hdr.i107 = getelementptr i8, ptr %112, i64 -16
  %rc.i108 = load i64, ptr %hdr.i107, align 8
  %rc1.i109 = add i64 %rc.i108, -1
  store i64 %rc1.i109, ptr %hdr.i107, align 8
  %118 = icmp eq i64 %rc1.i109, 0
  br i1 %118, label %do_free.i110, label %bucle_arc_release.exit122

do_free.i110:                                     ; preds = %__bucle.src.4.bump.exit
  %tidp.i111 = getelementptr i8, ptr %112, i64 -8
  %tid.i112 = load i32, ptr %tidp.i111, align 4
  %119 = add i32 %tid.i112, -1
  %120 = icmp ult i32 %119, 63
  br i1 %120, label %lookup_desc.i114, label %skip_dtor.i113

lookup_desc.i114:                                 ; preds = %do_free.i110
  %idx.i115 = zext nneg i32 %tid.i112 to i64
  %slot.i116 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i115
  %desc.i117 = load ptr, ptr %slot.i116, align 8
  %121 = icmp eq ptr %desc.i117, null
  br i1 %121, label %skip_dtor.i113, label %read_dtor.i118

read_dtor.i118:                                   ; preds = %lookup_desc.i114
  %dtorp.i119 = getelementptr inbounds nuw i8, ptr %desc.i117, i64 16
  %dtor.i120 = load ptr, ptr %dtorp.i119, align 8
  %122 = icmp eq ptr %dtor.i120, null
  br i1 %122, label %skip_dtor.i113, label %call_dtor.i121

call_dtor.i121:                                   ; preds = %read_dtor.i118
  tail call void %dtor.i120(ptr nonnull %112)
  br label %skip_dtor.i113

skip_dtor.i113:                                   ; preds = %call_dtor.i121, %read_dtor.i118, %lookup_desc.i114, %do_free.i110
  tail call void @bucle_pool_free(ptr %hdr.i107)
  br label %bucle_arc_release.exit122

bucle_arc_release.exit122:                        ; preds = %__bucle.src.4.bump.exit, %skip_dtor.i113
  %hdr.i124 = getelementptr i8, ptr %104, i64 -16
  %rc.i125 = load i64, ptr %hdr.i124, align 4
  %rc1.i126 = add i64 %rc.i125, -1
  store i64 %rc1.i126, ptr %hdr.i124, align 4
  %123 = icmp eq i64 %rc1.i126, 0
  br i1 %123, label %do_free.i127, label %bucle_arc_release.exit139

do_free.i127:                                     ; preds = %bucle_arc_release.exit122
  %tidp.i128 = getelementptr i8, ptr %104, i64 -8
  %tid.i129 = load i32, ptr %tidp.i128, align 4
  %124 = add i32 %tid.i129, -1
  %125 = icmp ult i32 %124, 63
  br i1 %125, label %lookup_desc.i131, label %skip_dtor.i130

lookup_desc.i131:                                 ; preds = %do_free.i127
  %idx.i132 = zext nneg i32 %tid.i129 to i64
  %slot.i133 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i132
  %desc.i134 = load ptr, ptr %slot.i133, align 8
  %126 = icmp eq ptr %desc.i134, null
  br i1 %126, label %skip_dtor.i130, label %read_dtor.i135

read_dtor.i135:                                   ; preds = %lookup_desc.i131
  %dtorp.i136 = getelementptr inbounds nuw i8, ptr %desc.i134, i64 16
  %dtor.i137 = load ptr, ptr %dtorp.i136, align 8
  %127 = icmp eq ptr %dtor.i137, null
  br i1 %127, label %skip_dtor.i130, label %call_dtor.i138

call_dtor.i138:                                   ; preds = %read_dtor.i135
  tail call void %dtor.i137(ptr nonnull %104)
  br label %skip_dtor.i130

skip_dtor.i130:                                   ; preds = %call_dtor.i138, %read_dtor.i135, %lookup_desc.i131, %do_free.i127
  tail call void @bucle_pool_free(ptr %hdr.i124)
  br label %bucle_arc_release.exit139

bucle_arc_release.exit139:                        ; preds = %bucle_arc_release.exit122, %skip_dtor.i130
  store i64 10, ptr @__bucle.src.1.w, align 16
  store i64 20, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.w, i64 8), align 8
  store i64 30, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.w, i64 16), align 16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__bucle.src.1.x, i64 8), ptr noundef nonnull align 16 dereferenceable(24) @__bucle.src.1.w, i64 24, i1 false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(24) @__bucle.src.1.w, ptr noundef nonnull align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__bucle.src.1.y, i64 8), i64 24, i1 false)
  %128 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.x, i64 8), align 8
  %129 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.x, i64 16), align 16
  %130 = add i64 %129, %128
  %131 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.x, i64 24), align 8
  %132 = add i64 %130, %131
  %133 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %132)
  %134 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.69, i64 1)
  %135 = getelementptr inbounds nuw i8, ptr %134, i64 16
  %136 = load ptr, ptr %135, align 8, !tbaa !16
  %137 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.18, ptr noundef %136) #23
  %138 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.w, i64 16), align 16
  %139 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %138)
  %140 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.69, i64 1)
  %141 = getelementptr inbounds nuw i8, ptr %140, i64 16
  %142 = load ptr, ptr %141, align 8, !tbaa !16
  %143 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.18, ptr noundef %142) #23
  %144 = load i64, ptr @__bucle.src.5.guard, align 8
  %145 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %144)
  %putchar.i140 = tail call i32 @putchar(i32 10)
  %hdr.i142 = getelementptr i8, ptr %140, i64 -16
  %rc.i143 = load i64, ptr %hdr.i142, align 8
  %rc1.i144 = add i64 %rc.i143, -1
  store i64 %rc1.i144, ptr %hdr.i142, align 8
  %146 = icmp eq i64 %rc1.i144, 0
  br i1 %146, label %do_free.i145, label %bucle_arc_release.exit157

do_free.i145:                                     ; preds = %bucle_arc_release.exit139
  %tidp.i146 = getelementptr i8, ptr %140, i64 -8
  %tid.i147 = load i32, ptr %tidp.i146, align 4
  %147 = add i32 %tid.i147, -1
  %148 = icmp ult i32 %147, 63
  br i1 %148, label %lookup_desc.i149, label %skip_dtor.i148

lookup_desc.i149:                                 ; preds = %do_free.i145
  %idx.i150 = zext nneg i32 %tid.i147 to i64
  %slot.i151 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i150
  %desc.i152 = load ptr, ptr %slot.i151, align 8
  %149 = icmp eq ptr %desc.i152, null
  br i1 %149, label %skip_dtor.i148, label %read_dtor.i153

read_dtor.i153:                                   ; preds = %lookup_desc.i149
  %dtorp.i154 = getelementptr inbounds nuw i8, ptr %desc.i152, i64 16
  %dtor.i155 = load ptr, ptr %dtorp.i154, align 8
  %150 = icmp eq ptr %dtor.i155, null
  br i1 %150, label %skip_dtor.i148, label %call_dtor.i156

call_dtor.i156:                                   ; preds = %read_dtor.i153
  tail call void %dtor.i155(ptr nonnull %140)
  br label %skip_dtor.i148

skip_dtor.i148:                                   ; preds = %call_dtor.i156, %read_dtor.i153, %lookup_desc.i149, %do_free.i145
  tail call void @bucle_pool_free(ptr %hdr.i142)
  br label %bucle_arc_release.exit157

bucle_arc_release.exit157:                        ; preds = %bucle_arc_release.exit139, %skip_dtor.i148
  %hdr.i159 = getelementptr i8, ptr %134, i64 -16
  %rc.i160 = load i64, ptr %hdr.i159, align 4
  %rc1.i161 = add i64 %rc.i160, -1
  store i64 %rc1.i161, ptr %hdr.i159, align 4
  %151 = icmp eq i64 %rc1.i161, 0
  br i1 %151, label %do_free.i162, label %bucle_arc_release.exit174

do_free.i162:                                     ; preds = %bucle_arc_release.exit157
  %tidp.i163 = getelementptr i8, ptr %134, i64 -8
  %tid.i164 = load i32, ptr %tidp.i163, align 4
  %152 = add i32 %tid.i164, -1
  %153 = icmp ult i32 %152, 63
  br i1 %153, label %lookup_desc.i166, label %skip_dtor.i165

lookup_desc.i166:                                 ; preds = %do_free.i162
  %idx.i167 = zext nneg i32 %tid.i164 to i64
  %slot.i168 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i167
  %desc.i169 = load ptr, ptr %slot.i168, align 8
  %154 = icmp eq ptr %desc.i169, null
  br i1 %154, label %skip_dtor.i165, label %read_dtor.i170

read_dtor.i170:                                   ; preds = %lookup_desc.i166
  %dtorp.i171 = getelementptr inbounds nuw i8, ptr %desc.i169, i64 16
  %dtor.i172 = load ptr, ptr %dtorp.i171, align 8
  %155 = icmp eq ptr %dtor.i172, null
  br i1 %155, label %skip_dtor.i165, label %call_dtor.i173

call_dtor.i173:                                   ; preds = %read_dtor.i170
  tail call void %dtor.i172(ptr nonnull %134)
  br label %skip_dtor.i165

skip_dtor.i165:                                   ; preds = %call_dtor.i173, %read_dtor.i170, %lookup_desc.i166, %do_free.i162
  tail call void @bucle_pool_free(ptr %hdr.i159)
  br label %bucle_arc_release.exit174

bucle_arc_release.exit174:                        ; preds = %bucle_arc_release.exit157, %skip_dtor.i165
  %156 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.4.bags, i64 128), align 16
  %157 = icmp eq ptr %156, null
  br i1 %157, label %bucle_arc_release.exit191, label %do_release.i175

do_release.i175:                                  ; preds = %bucle_arc_release.exit174
  %hdr.i176 = getelementptr i8, ptr %156, i64 -16
  %rc.i177 = load i64, ptr %hdr.i176, align 4
  %rc1.i178 = add i64 %rc.i177, -1
  store i64 %rc1.i178, ptr %hdr.i176, align 4
  %158 = icmp eq i64 %rc1.i178, 0
  br i1 %158, label %do_free.i179, label %bucle_arc_release.exit191

do_free.i179:                                     ; preds = %do_release.i175
  %tidp.i180 = getelementptr i8, ptr %156, i64 -8
  %tid.i181 = load i32, ptr %tidp.i180, align 4
  %159 = add i32 %tid.i181, -1
  %160 = icmp ult i32 %159, 63
  br i1 %160, label %lookup_desc.i183, label %skip_dtor.i182

lookup_desc.i183:                                 ; preds = %do_free.i179
  %idx.i184 = zext nneg i32 %tid.i181 to i64
  %slot.i185 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i184
  %desc.i186 = load ptr, ptr %slot.i185, align 8
  %161 = icmp eq ptr %desc.i186, null
  br i1 %161, label %skip_dtor.i182, label %read_dtor.i187

read_dtor.i187:                                   ; preds = %lookup_desc.i183
  %dtorp.i188 = getelementptr inbounds nuw i8, ptr %desc.i186, i64 16
  %dtor.i189 = load ptr, ptr %dtorp.i188, align 8
  %162 = icmp eq ptr %dtor.i189, null
  br i1 %162, label %skip_dtor.i182, label %call_dtor.i190

call_dtor.i190:                                   ; preds = %read_dtor.i187
  tail call void %dtor.i189(ptr nonnull %156)
  br label %skip_dtor.i182

skip_dtor.i182:                                   ; preds = %call_dtor.i190, %read_dtor.i187, %lookup_desc.i183, %do_free.i179
  tail call void @bucle_pool_free(ptr %hdr.i176)
  br label %bucle_arc_release.exit191

bucle_arc_release.exit191:                        ; preds = %bucle_arc_release.exit174, %do_release.i175, %skip_dtor.i182
  %163 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.4.bags, i64 136), align 8
  %164 = icmp eq ptr %163, null
  br i1 %164, label %bucle_arc_release.exit208, label %do_release.i192

do_release.i192:                                  ; preds = %bucle_arc_release.exit191
  %hdr.i193 = getelementptr i8, ptr %163, i64 -16
  %rc.i194 = load i64, ptr %hdr.i193, align 4
  %rc1.i195 = add i64 %rc.i194, -1
  store i64 %rc1.i195, ptr %hdr.i193, align 4
  %165 = icmp eq i64 %rc1.i195, 0
  br i1 %165, label %do_free.i196, label %bucle_arc_release.exit208

do_free.i196:                                     ; preds = %do_release.i192
  %tidp.i197 = getelementptr i8, ptr %163, i64 -8
  %tid.i198 = load i32, ptr %tidp.i197, align 4
  %166 = add i32 %tid.i198, -1
  %167 = icmp ult i32 %166, 63
  br i1 %167, label %lookup_desc.i200, label %skip_dtor.i199

lookup_desc.i200:                                 ; preds = %do_free.i196
  %idx.i201 = zext nneg i32 %tid.i198 to i64
  %slot.i202 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i201
  %desc.i203 = load ptr, ptr %slot.i202, align 8
  %168 = icmp eq ptr %desc.i203, null
  br i1 %168, label %skip_dtor.i199, label %read_dtor.i204

read_dtor.i204:                                   ; preds = %lookup_desc.i200
  %dtorp.i205 = getelementptr inbounds nuw i8, ptr %desc.i203, i64 16
  %dtor.i206 = load ptr, ptr %dtorp.i205, align 8
  %169 = icmp eq ptr %dtor.i206, null
  br i1 %169, label %skip_dtor.i199, label %call_dtor.i207

call_dtor.i207:                                   ; preds = %read_dtor.i204
  tail call void %dtor.i206(ptr nonnull %163)
  br label %skip_dtor.i199

skip_dtor.i199:                                   ; preds = %call_dtor.i207, %read_dtor.i204, %lookup_desc.i200, %do_free.i196
  tail call void @bucle_pool_free(ptr %hdr.i193)
  br label %bucle_arc_release.exit208

bucle_arc_release.exit208:                        ; preds = %bucle_arc_release.exit191, %do_release.i192, %skip_dtor.i199
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(72) getelementptr inbounds nuw (i8, ptr @__bucle.src.4.bags, i64 72), ptr noundef nonnull align 16 dereferenceable(72) @__bucle.src.1.y, i64 72, i1 false)
  %170 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.4.bags, i64 128), align 16
  %171 = icmp eq ptr %170, null
  br i1 %171, label %bucle_arc_retain.exit212, label %do_retain.i209

do_retain.i209:                                   ; preds = %bucle_arc_release.exit208
  %hdr.i210 = getelementptr i8, ptr %170, i64 -16
  %rc.i211 = load i64, ptr %hdr.i210, align 4
  %172 = add i64 %rc.i211, 1
  store i64 %172, ptr %hdr.i210, align 4
  br label %bucle_arc_retain.exit212

bucle_arc_retain.exit212:                         ; preds = %bucle_arc_release.exit208, %do_retain.i209
  %173 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.4.bags, i64 136), align 8
  %174 = icmp eq ptr %173, null
  br i1 %174, label %bucle_arc_retain.exit216, label %do_retain.i213

do_retain.i213:                                   ; preds = %bucle_arc_retain.exit212
  %hdr.i214 = getelementptr i8, ptr %173, i64 -16
  %rc.i215 = load i64, ptr %hdr.i214, align 4
  %175 = add i64 %rc.i215, 1
  store i64 %175, ptr %hdr.i214, align 4
  br label %bucle_arc_retain.exit216

bucle_arc_retain.exit216:                         ; preds = %bucle_arc_retain.exit212, %do_retain.i213
  %176 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.6.copies, i64 56), align 8
  %177 = icmp eq ptr %176, null
  br i1 %177, label %bucle_arc_release.exit233, label %do_release.i217

do_release.i217:                                  ; preds = %bucle_arc_retain.exit216
  %hdr.i218 = getelementptr i8, ptr %176, i64 -16
  %rc.i219 = load i64, ptr %hdr.i218, align 4
  %rc1.i220 = add i64 %rc.i219, -1
  store i64 %rc1.i220, ptr %hdr.i218, align 4
  %178 = icmp eq i64 %rc1.i220, 0
  br i1 %178, label %do_free.i221, label %bucle_arc_release.exit233

do_free.i221:                                     ; preds = %do_release.i217
  %tidp.i222 = getelementptr i8, ptr %176, i64 -8
  %tid.i223 = load i32, ptr %tidp.i222, align 4
  %179 = add i32 %tid.i223, -1
  %180 = icmp ult i32 %179, 63
  br i1 %180, label %lookup_desc.i225, label %skip_dtor.i224

lookup_desc.i225:                                 ; preds = %do_free.i221
  %idx.i226 = zext nneg i32 %tid.i223 to i64
  %slot.i227 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i226
  %desc.i228 = load ptr, ptr %slot.i227, align 8
  %181 = icmp eq ptr %desc.i228, null
  br i1 %181, label %skip_dtor.i224, label %read_dtor.i229

read_dtor.i229:                                   ; preds = %lookup_desc.i225
  %dtorp.i230 = getelementptr inbounds nuw i8, ptr %desc.i228, i64 16
  %dtor.i231 = load ptr, ptr %dtorp.i230, align 8
  %182 = icmp eq ptr %dtor.i231, null
  br i1 %182, label %skip_dtor.i224, label %call_dtor.i232

call_dtor.i232:                                   ; preds = %read_dtor.i229
  tail call void %dtor.i231(ptr nonnull %176)
  br label %skip_dtor.i224

skip_dtor.i224:                                   ; preds = %call_dtor.i232, %read_dtor.i229, %lookup_desc.i225, %do_free.i221
  tail call void @bucle_pool_free(ptr %hdr.i218)
  br label %bucle_arc_release.exit233

bucle_arc_release.exit233:                        ; preds = %bucle_arc_retain.exit216, %do_release.i217, %skip_dtor.i224
  %183 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.6.copies, i64 64), align 16
  %184 = icmp eq ptr %183, null
  br i1 %184, label %bucle_arc_release.exit250, label %do_release.i234

do_release.i234:                                  ; preds = %bucle_arc_release.exit233
  %hdr.i235 = getelementptr i8, ptr %183, i64 -16
  %rc.i236 = load i64, ptr %hdr.i235, align 4
  %rc1.i237 = add i64 %rc.i236, -1
  store i64 %rc1.i237, ptr %hdr.i235, align 4
  %185 = icmp eq i64 %rc1.i237, 0
  br i1 %185, label %do_free.i238, label %bucle_arc_release.exit250

do_free.i238:                                     ; preds = %do_release.i234
  %tidp.i239 = getelementptr i8, ptr %183, i64 -8
  %tid.i240 = load i32, ptr %tidp.i239, align 4
  %186 = add i32 %tid.i240, -1
  %187 = icmp ult i32 %186, 63
  br i1 %187, label %lookup_desc.i242, label %skip_dtor.i241

lookup_desc.i242:                                 ; preds = %do_free.i238
  %idx.i243 = zext nneg i32 %tid.i240 to i64
  %slot.i244 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i243
  %desc.i245 = load ptr, ptr %slot.i244, align 8
  %188 = icmp eq ptr %desc.i245, null
  br i1 %188, label %skip_dtor.i241, label %read_dtor.i246

read_dtor.i246:                                   ; preds = %lookup_desc.i242
  %dtorp.i247 = getelementptr inbounds nuw i8, ptr %desc.i245, i64 16
  %dtor.i248 = load ptr, ptr %dtorp.i247, align 8
  %189 = icmp eq ptr %dtor.i248, null
  br i1 %189, label %skip_dtor.i241, label %call_dtor.i249

call_dtor.i249:                                   ; preds = %read_dtor.i246
  tail call void %dtor.i248(ptr nonnull %183)
  br label %skip_dtor.i241

skip_dtor.i241:                                   ; preds = %call_dtor.i249, %read_dtor.i246, %lookup_desc.i242, %do_free.i238
  tail call void @bucle_pool_free(ptr %hdr.i235)
  br label %bucle_arc_release.exit250

bucle_arc_release.exit250:                        ; preds = %bucle_arc_release.exit233, %do_release.i234, %skip_dtor.i241
  %190 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.6.copies, i64 128), align 16
  %191 = icmp eq ptr %190, null
  br i1 %191, label %bucle_arc_release.exit267, label %do_release.i251

do_release.i251:                                  ; preds = %bucle_arc_release.exit250
  %hdr.i252 = getelementptr i8, ptr %190, i64 -16
  %rc.i253 = load i64, ptr %hdr.i252, align 4
  %rc1.i254 = add i64 %rc.i253, -1
  store i64 %rc1.i254, ptr %hdr.i252, align 4
  %192 = icmp eq i64 %rc1.i254, 0
  br i1 %192, label %do_free.i255, label %bucle_arc_release.exit267

do_free.i255:                                     ; preds = %do_release.i251
  %tidp.i256 = getelementptr i8, ptr %190, i64 -8
  %tid.i257 = load i32, ptr %tidp.i256, align 4
  %193 = add i32 %tid.i257, -1
  %194 = icmp ult i32 %193, 63
  br i1 %194, label %lookup_desc.i259, label %skip_dtor.i258

lookup_desc.i259:                                 ; preds = %do_free.i255
  %idx.i260 = zext nneg i32 %tid.i257 to i64
  %slot.i261 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i260
  %desc.i262 = load ptr, ptr %slot.i261, align 8
  %195 = icmp eq ptr %desc.i262, null
  br i1 %195, label %skip_dtor.i258, label %read_dtor.i263

read_dtor.i263:                                   ; preds = %lookup_desc.i259
  %dtorp.i264 = getelementptr inbounds nuw i8, ptr %desc.i262, i64 16
  %dtor.i265 = load ptr, ptr %dtorp.i264, align 8
  %196 = icmp eq ptr %dtor.i265, null
  br i1 %196, label %skip_dtor.i258, label %call_dtor.i266

call_dtor.i266:                                   ; preds = %read_dtor.i263
  tail call void %dtor.i265(ptr nonnull %190)
  br label %skip_dtor.i258

skip_dtor.i258:                                   ; preds = %call_dtor.i266, %read_dtor.i263, %lookup_desc.i259, %do_free.i255
  tail call void @bucle_pool_free(ptr %hdr.i252)
  br label %bucle_arc_release.exit267

bucle_arc_release.exit267:                        ; preds = %bucle_arc_release.exit250, %do_release.i251, %skip_dtor.i258
  %197 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.6.copies, i64 136), align 8
  %198 = icmp eq ptr %197, null
  br i1 %198, label %bucle_arc_release.exit284, label %do_release.i268

do_release.i268:                                  ; preds = %bucle_arc_release.exit267
  %hdr.i269 = getelementptr i8, ptr %197, i64 -16
  %rc.i270 = load i64, ptr %hdr.i269, align 4
  %rc1.i271 = add i64 %rc.i270, -1
  store i64 %rc1.i271, ptr %hdr.i269, align 4
  %199 = icmp eq i64 %rc1.i271, 0
  br i1 %199, label %do_free.i272, label %bucle_arc_release.exit284

do_free.i272:                                     ; preds = %do_release.i268
  %tidp.i273 = getelementptr i8, ptr %197, i64 -8
  %tid.i274 = load i32, ptr %tidp.i273, align 4
  %200 = add i32 %tid.i274, -1
  %201 = icmp ult i32 %200, 63
  br i1 %201, label %lookup_desc.i276, label %skip_dtor.i275

lookup_desc.i276:                                 ; preds = %do_free.i272
  %idx.i277 = zext nneg i32 %tid.i274 to i64
  %slot.i278 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i277
  %desc.i279 = load ptr, ptr %slot.i278, align 8
  %202 = icmp eq ptr %desc.i279, null
  br i1 %202, label %skip_dtor.i275, label %read_dtor.i280

read_dtor.i280:                                   ; preds = %lookup_desc.i276
  %dtorp.i281 = getelementptr inbounds nuw i8, ptr %desc.i279, i64 16
  %dtor.i282 = load ptr, ptr %dtorp.i281, align 8
  %203 = icmp eq ptr %dtor.i282, null
  br i1 %203, label %skip_dtor.i275, label %call_dtor.i283

call_dtor.i283:                                   ; preds = %read_dtor.i280
  tail call void %dtor.i282(ptr nonnull %197)
  br label %skip_dtor.i275

skip_dtor.i275:                                   ; preds = %call_dtor.i283, %read_dtor.i280, %lookup_desc.i276, %do_free.i272
  tail call void @bucle_pool_free(ptr %hdr.i269)
  br label %bucle_arc_release.exit284

bucle_arc_release.exit284:                        ; preds = %bucle_arc_release.exit267, %do_release.i268, %skip_dtor.i275
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(144) @__bucle.src.6.copies, ptr noundef nonnull align 16 dereferenceable(144) @__bucle.src.4.bags, i64 144, i1 false)
  %204 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.6.copies, i64 56), align 8
  %205 = icmp eq ptr %204, null
  br i1 %205, label %bucle_arc_retain.exit288, label %do_retain.i285

do_retain.i285:                                   ; preds = %bucle_arc_release.exit284
  %hdr.i286 = getelementptr i8, ptr %204, i64 -16
  %rc.i287 = load i64, ptr %hdr.i286, align 4
  %206 = add i64 %rc.i287, 1
  store i64 %206, ptr %hdr.i286, align 4
  br label %bucle_arc_retain.exit288

bucle_arc_retain.exit288:                         ; preds = %bucle_arc_release.exit284, %do_retain.i285
  %207 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.6.copies, i64 64), align 16
  %208 = icmp eq ptr %207, null
  br i1 %208, label %bucle_arc_retain.exit292, label %do_retain.i289

do_retain.i289:                                   ; preds = %bucle_arc_retain.exit288
  %hdr.i290 = getelementptr i8, ptr %207, i64 -16
  %rc.i291 = load i64, ptr %hdr.i290, align 4
  %209 = add i64 %rc.i291, 1
  store i64 %209, ptr %hdr.i290, align 4
  br label %bucle_arc_retain.exit292

bucle_arc_retain.exit292:                         ; preds = %bucle_arc_retain.exit288, %do_retain.i289
  %210 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.6.copies, i64 128), align 16
  %211 = icmp eq ptr %210, null
  br i1 %211, label %bucle_arc_retain.exit296, label %do_retain.i293

do_retain.i293:                                   ; preds = %bucle_arc_retain.exit292
  %hdr.i294 = getelementptr i8, ptr %210, i64 -16
  %rc.i295 = load i64, ptr %hdr.i294, align 4
  %212 = add i64 %rc.i295, 1
  store i64 %212, ptr %hdr.i294, align 4
  br label %bucle_arc_retain.exit296

bucle_arc_retain.exit296:                         ; preds = %bucle_arc_retain.exit292, %do_retain.i293
  %213 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.6.copies, i64 136), align 8
  %214 = icmp eq ptr %213, null
  br i1 %214, label %bucle_arc_retain.exit300, label %do_retain.i297

do_retain.i297:                                   ; preds = %bucle_arc_retain.exit296
  %hdr.i298 = getelementptr i8, ptr %213, i64 -16
  %rc.i299 = load i64, ptr %hdr.i298, align 4
  %215 = add i64 %rc.i299, 1
  store i64 %215, ptr %hdr.i298, align 4
  br label %bucle_arc_retain.exit300

bucle_arc_retain.exit300:                         ; preds = %bucle_arc_retain.exit296, %do_retain.i297
  %216 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.y, i64 56), align 8
  %217 = icmp eq ptr %216, null
  br i1 %217, label %bucle_arc_release.exit317, label %do_release.i301

do_release.i301:                                  ; preds = %bucle_arc_retain.exit300
  %hdr.i302 = getelementptr i8, ptr %216, i64 -16
  %rc.i303 = load i64, ptr %hdr.i302, align 4
  %rc1.i304 = add i64 %rc.i303, -1
  store i64 %rc1.i304, ptr %hdr.i302, align 4
  %218 = icmp eq i64 %rc1.i304, 0
  br i1 %218, label %do_free.i305, label %bucle_arc_release.exit317

do_free.i305:                                     ; preds = %do_release.i301
  %tidp.i306 = getelementptr i8, ptr %216, i64 -8
  %tid.i307 = load i32, ptr %tidp.i306, align 4
  %219 = add i32 %tid.i307, -1
  %220 = icmp ult i32 %219, 63
  br i1 %220, label %lookup_desc.i309, label %skip_dtor.i308

lookup_desc.i309:                                 ; preds = %do_free.i305
  %idx.i310 = zext nneg i32 %tid.i307 to i64
  %slot.i311 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i310
  %desc.i312 = load ptr, ptr %slot.i311, align 8
  %221 = icmp eq ptr %desc.i312, null
  br i1 %221, label %skip_dtor.i308, label %read_dtor.i313

read_dtor.i313:                                   ; preds = %lookup_desc.i309
  %dtorp.i314 = getelementptr inbounds nuw i8, ptr %desc.i312, i64 16
  %dtor.i315 = load ptr, ptr %dtorp.i314, align 8
  %222 = icmp eq ptr %dtor.i315, null
  br i1 %222, label %skip_dtor.i308, label %call_dtor.i316

call_dtor.i316:                                   ; preds = %read_dtor.i313
  tail call void %dtor.i315(ptr nonnull %216)
  br label %skip_dtor.i308

skip_dtor.i308:                                   ; preds = %call_dtor.i316, %read_dtor.i313, %lookup_desc.i309, %do_free.i305
  tail call void @bucle_pool_free(ptr %hdr.i302)
  br label %bucle_arc_release.exit317

bucle_arc_release.exit317:                        ; preds = %bucle_arc_retain.exit300, %do_release.i301, %skip_dtor.i308
  %223 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.y, i64 64), align 16
  %224 = icmp eq ptr %223, null
  br i1 %224, label %bucle_arc_release.exit334, label %do_release.i318

do_release.i318:                                  ; preds = %bucle_arc_release.exit317
  %hdr.i319 = getelementptr i8, ptr %223, i64 -16
  %rc.i320 = load i64, ptr %hdr.i319, align 4
  %rc1.i321 = add i64 %rc.i320, -1
  store i64 %rc1.i321, ptr %hdr.i319, align 4
  %225 = icmp eq i64 %rc1.i321, 0
  br i1 %225, label %do_free.i322, label %bucle_arc_release.exit334

do_free.i322:                                     ; preds = %do_release.i318
  %tidp.i323 = getelementptr i8, ptr %223, i64 -8
  %tid.i324 = load i32, ptr %tidp.i323, align 4
  %226 = add i32 %tid.i324, -1
  %227 = icmp ult i32 %226, 63
  br i1 %227, label %lookup_desc.i326, label %skip_dtor.i325

lookup_desc.i326:                                 ; preds = %do_free.i322
  %idx.i327 = zext nneg i32 %tid.i324 to i64
  %slot.i328 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i327
  %desc.i329 = load ptr, ptr %slot.i328, align 8
  %228 = icmp eq ptr %desc.i329, null
  br i1 %228, label %skip_dtor.i325, label %read_dtor.i330

read_dtor.i330:                                   ; preds = %lookup_desc.i326
  %dtorp.i331 = getelementptr inbounds nuw i8, ptr %desc.i329, i64 16
  %dtor.i332 = load ptr, ptr %dtorp.i331, align 8
  %229 = icmp eq ptr %dtor.i332, null
  br i1 %229, label %skip_dtor.i325, label %call_dtor.i333

call_dtor.i333:                                   ; preds = %read_dtor.i330
  tail call void %dtor.i332(ptr nonnull %223)
  br label %skip_dtor.i325

skip_dtor.i325:                                   ; preds = %call_dtor.i333, %read_dtor.i330, %lookup_desc.i326, %do_free.i322
  tail call void @bucle_pool_free(ptr %hdr.i319)
  br label %bucle_arc_release.exit334

bucle_arc_release.exit334:                        ; preds = %bucle_arc_release.exit317, %do_release.i318, %skip_dtor.i325
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(72) @__bucle.src.1.y, ptr noundef nonnull align 8 dereferenceable(72) getelementptr inbounds nuw (i8, ptr @__bucle.src.6.copies, i64 72), i64 72, i1 false)
  %230 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.y, i64 56), align 8
  %231 = icmp eq ptr %230, null
  br i1 %231, label %bucle_arc_retain.exit338, label %do_retain.i335

do_retain.i335:                                   ; preds = %bucle_arc_release.exit334
  %hdr.i336 = getelementptr i8, ptr %230, i64 -16
  %rc.i337 = load i64, ptr %hdr.i336, align 4
  %232 = add i64 %rc.i337, 1
  store i64 %232, ptr %hdr.i336, align 4
  br label %bucle_arc_retain.exit338

bucle_arc_retain.exit338:                         ; preds = %bucle_arc_release.exit334, %do_retain.i335
  %233 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.y, i64 64), align 16
  %234 = icmp eq ptr %233, null
  br i1 %234, label %bucle_arc_retain.exit342, label %do_retain.i339

do_retain.i339:                                   ; preds = %bucle_arc_retain.exit338
  %hdr.i340 = getelementptr i8, ptr %233, i64 -16
  %rc.i341 = load i64, ptr %hdr.i340, align 4
  %235 = add i64 %rc.i341, 1
  store i64 %235, ptr %hdr.i340, align 4
  br label %bucle_arc_retain.exit342

bucle_arc_retain.exit342:                         ; preds = %bucle_arc_retain.exit338, %do_retain.i339
  %236 = load ptr, ptr @__bucle.src.1.t, align 8
  %237 = icmp eq ptr %236, null
  br i1 %237, label %bucle_arc_release.exit359, label %do_release.i343

do_release.i343:                                  ; preds = %bucle_arc_retain.exit342
  %hdr.i344 = getelementptr i8, ptr %236, i64 -16
  %rc.i345 = load i64, ptr %hdr.i344, align 4
  %rc1.i346 = add i64 %rc.i345, -1
  store i64 %rc1.i346, ptr %hdr.i344, align 4
  %238 = icmp eq i64 %rc1.i346, 0
  br i1 %238, label %do_free.i347, label %bucle_arc_release.exit359

do_free.i347:                                     ; preds = %do_release.i343
  %tidp.i348 = getelementptr i8, ptr %236, i64 -8
  %tid.i349 = load i32, ptr %tidp.i348, align 4
  %239 = add i32 %tid.i349, -1
  %240 = icmp ult i32 %239, 63
  br i1 %240, label %lookup_desc.i351, label %skip_dtor.i350

lookup_desc.i351:                                 ; preds = %do_free.i347
  %idx.i352 = zext nneg i32 %tid.i349 to i64
  %slot.i353 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i352
  %desc.i354 = load ptr, ptr %slot.i353, align 8
  %241 = icmp eq ptr %desc.i354, null
  br i1 %241, label %skip_dtor.i350, label %read_dtor.i355

read_dtor.i355:                                   ; preds = %lookup_desc.i351
  %dtorp.i356 = getelementptr inbounds nuw i8, ptr %desc.i354, i64 16
  %dtor.i357 = load ptr, ptr %dtorp.i356, align 8
  %242 = icmp eq ptr %dtor.i357, null
  br i1 %242, label %skip_dtor.i350, label %call_dtor.i358

call_dtor.i358:                                   ; preds = %read_dtor.i355
  tail call void %dtor.i357(ptr nonnull %236)
  br label %skip_dtor.i350

skip_dtor.i350:                                   ; preds = %call_dtor.i358, %read_dtor.i355, %lookup_desc.i351, %do_free.i347
  tail call void @bucle_pool_free(ptr %hdr.i344)
  br label %bucle_arc_release.exit359

bucle_arc_release.exit359:                        ; preds = %bucle_arc_retain.exit342, %do_release.i343, %skip_dtor.i350
  %243 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.t, i64 8), align 8
  %244 = icmp eq ptr %243, null
  br i1 %244, label %bucle_arc_release.exit376, label %do_release.i360

do_release.i360:                                  ; preds = %bucle_arc_release.exit359
  %hdr.i361 = getelementptr i8, ptr %243, i64 -16
  %rc.i362 = load i64, ptr %hdr.i361, align 4
  %rc1.i363 = add i64 %rc.i362, -1
  store i64 %rc1.i363, ptr %hdr.i361, align 4
  %245 = icmp eq i64 %rc1.i363, 0
  br i1 %245, label %do_free.i364, label %bucle_arc_release.exit376

do_free.i364:                                     ; preds = %do_release.i360
  %tidp.i365 = getelementptr i8, ptr %243, i64 -8
  %tid.i366 = load i32, ptr %tidp.i365, align 4
  %246 = add i32 %tid.i366, -1
  %247 = icmp ult i32 %246, 63
  br i1 %247, label %lookup_desc.i368, label %skip_dtor.i367

lookup_desc.i368:                                 ; preds = %do_free.i364
  %idx.i369 = zext nneg i32 %tid.i366 to i64
  %slot.i370 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i369
  %desc.i371 = load ptr, ptr %slot.i370, align 8
  %248 = icmp eq ptr %desc.i371, null
  br i1 %248, label %skip_dtor.i367, label %read_dtor.i372

read_dtor.i372:                                   ; preds = %lookup_desc.i368
  %dtorp.i373 = getelementptr inbounds nuw i8, ptr %desc.i371, i64 16
  %dtor.i374 = load ptr, ptr %dtorp.i373, align 8
  %249 = icmp eq ptr %dtor.i374, null
  br i1 %249, label %skip_dtor.i367, label %call_dtor.i375

call_dtor.i375:                                   ; preds = %read_dtor.i372
  tail call void %dtor.i374(ptr nonnull %243)
  br label %skip_dtor.i367

skip_dtor.i367:                                   ; preds = %call_dtor.i375, %read_dtor.i372, %lookup_desc.i368, %do_free.i364
  tail call void @bucle_pool_free(ptr %hdr.i361)
  br label %bucle_arc_release.exit376

bucle_arc_release.exit376:                        ; preds = %bucle_arc_release.exit359, %do_release.i360, %skip_dtor.i367
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) @__bucle.src.1.t, ptr noundef nonnull align 16 dereferenceable(16) getelementptr inbounds nuw (i8, ptr @__bucle.src.4.bags, i64 128), i64 16, i1 false)
  %250 = load ptr, ptr @__bucle.src.1.t, align 8
  %251 = icmp eq ptr %250, null
  br i1 %251, label %bucle_arc_retain.exit380, label %do_retain.i377

do_retain.i377:                                   ; preds = %bucle_arc_release.exit376
  %hdr.i378 = getelementptr i8, ptr %250, i64 -16
  %rc.i379 = load i64, ptr %hdr.i378, align 4
  %252 = add i64 %rc.i379, 1
  store i64 %252, ptr %hdr.i378, align 4
  br label %bucle_arc_retain.exit380

bucle_arc_retain.exit380:                         ; preds = %bucle_arc_release.exit376, %do_retain.i377
  %253 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.t, i64 8), align 8
  %254 = icmp eq ptr %253, null
  br i1 %254, label %bucle_arc_retain.exit384, label %do_retain.i381

do_retain.i381:                                   ; preds = %bucle_arc_retain.exit380
  %hdr.i382 = getelementptr i8, ptr %253, i64 -16
  %rc.i383 = load i64, ptr %hdr.i382, align 4
  %255 = add i64 %rc.i383, 1
  store i64 %255, ptr %hdr.i382, align 4
  br label %bucle_arc_retain.exit384

bucle_arc_retain.exit384:                         ; preds = %bucle_arc_retain.exit380, %do_retain.i381
  %256 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.610, i64 7)
  %hdr.i386 = getelementptr i8, ptr %256, i64 -16
  %rc.i387 = load i64, ptr %hdr.i386, align 4
  %257 = add i64 %rc.i387, 1
  store i64 %257, ptr %hdr.i386, align 4
  %258 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.4.bags, i64 128), align 16
  %259 = icmp eq ptr %258, null
  br i1 %259, label %bucle_arc_release.exit404, label %do_release.i388

do_release.i388:                                  ; preds = %bucle_arc_retain.exit384
  %hdr.i389 = getelementptr i8, ptr %258, i64 -16
  %rc.i390 = load i64, ptr %hdr.i389, align 4
  %rc1.i391 = add i64 %rc.i390, -1
  store i64 %rc1.i391, ptr %hdr.i389, align 4
  %260 = icmp eq i64 %rc1.i391, 0
  br i1 %260, label %do_free.i392, label %bucle_arc_release.exit404

do_free.i392:                                     ; preds = %do_release.i388
  %tidp.i393 = getelementptr i8, ptr %258, i64 -8
  %tid.i394 = load i32, ptr %tidp.i393, align 4
  %261 = add i32 %tid.i394, -1
  %262 = icmp ult i32 %261, 63
  br i1 %262, label %lookup_desc.i396, label %skip_dtor.i395

lookup_desc.i396:                                 ; preds = %do_free.i392
  %idx.i397 = zext nneg i32 %tid.i394 to i64
  %slot.i398 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i397
  %desc.i399 = load ptr, ptr %slot.i398, align 8
  %263 = icmp eq ptr %desc.i399, null
  br i1 %263, label %skip_dtor.i395, label %read_dtor.i400

read_dtor.i400:                                   ; preds = %lookup_desc.i396
  %dtorp.i401 = getelementptr inbounds nuw i8, ptr %desc.i399, i64 16
  %dtor.i402 = load ptr, ptr %dtorp.i401, align 8
  %264 = icmp eq ptr %dtor.i402, null
  br i1 %264, label %skip_dtor.i395, label %call_dtor.i403

call_dtor.i403:                                   ; preds = %read_dtor.i400
  tail call void %dtor.i402(ptr nonnull %258)
  br label %skip_dtor.i395

skip_dtor.i395:                                   ; preds = %call_dtor.i403, %read_dtor.i400, %lookup_desc.i396, %do_free.i392
  tail call void @bucle_pool_free(ptr %hdr.i389)
  br label %bucle_arc_release.exit404

bucle_arc_release.exit404:                        ; preds = %bucle_arc_retain.exit384, %do_release.i388, %skip_dtor.i395
  store ptr %256, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.4.bags, i64 128), align 16
  %rc.i407 = load i64, ptr %hdr.i386, align 4
  %rc1.i408 = add i64 %rc.i407, -1
  store i64 %rc1.i408, ptr %hdr.i386, align 4
  %265 = icmp eq i64 %rc1.i408, 0
  br i1 %265, label %do_free.i409, label %bucle_arc_release.exit421

do_free.i409:                                     ; preds = %bucle_arc_release.exit404
  %tidp.i410 = getelementptr i8, ptr %256, i64 -8
  %tid.i411 = load i32, ptr %tidp.i410, align 4
  %266 = add i32 %tid.i411, -1
  %267 = icmp ult i32 %266, 63
  br i1 %267, label %lookup_desc.i413, label %skip_dtor.i412

lookup_desc.i413:                                 ; preds = %do_free.i409
  %idx.i414 = zext nneg i32 %tid.i411 to i64
  %slot.i415 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i414
  %desc.i416 = load ptr, ptr %slot.i415, align 8
  %268 = icmp eq ptr %desc.i416, null
  br i1 %268, label %skip_dtor.i412, label %read_dtor.i417

read_dtor.i417:                                   ; preds = %lookup_desc.i413
  %dtorp.i418 = getelementptr inbounds nuw i8, ptr %desc.i416, i64 16
  %dtor.i419 = load ptr, ptr %dtorp.i418, align 8
  %269 = icmp eq ptr %dtor.i419, null
  br i1 %269, label %skip_dtor.i412, label %call_dtor.i420

call_dtor.i420:                                   ; preds = %read_dtor.i417
  tail call void %dtor.i419(ptr nonnull %256)
  br label %skip_dtor.i412

skip_dtor.i412:                                   ; preds = %call_dtor.i420, %read_dtor.i417, %lookup_desc.i413, %do_free.i409
  tail call void @bucle_pool_free(ptr %hdr.i386)
  br label %bucle_arc_release.exit421

bucle_arc_release.exit421:                        ; preds = %bucle_arc_release.exit404, %skip_dtor.i412
  %270 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.y, i64 56), align 8
  %271 = icmp eq ptr %270, null
  br i1 %271, label %write_cstr.exit, label %272

272:                                              ; preds = %bucle_arc_release.exit421
  %273 = getelementptr inbounds nuw i8, ptr %270, i64 16
  %274 = load ptr, ptr %273, align 8, !tbaa !16
  br label %write_cstr.exit

write_cstr.exit:                                  ; preds = %bucle_arc_release.exit421, %272
  %275 = phi ptr [ %274, %272 ], [ @kPascalEmptyStringData, %bucle_arc_release.exit421 ]
  %276 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.18, ptr noundef %275) #23
  %277 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.69, i64 1)
  %278 = getelementptr inbounds nuw i8, ptr %277, i64 16
  %279 = load ptr, ptr %278, align 8, !tbaa !16
  %280 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.18, ptr noundef %279) #23
  %281 = load ptr, ptr @__bucle.src.1.t, align 8
  %282 = icmp eq ptr %281, null
  br i1 %282, label %write_cstr.exit422, label %283

283:                                              ; preds = %write_cstr.exit
  %284 = getelementptr inbounds nuw i8, ptr %281, i64 16
  %285 = load ptr, ptr %284, align 8, !tbaa !16
  br label %write_cstr.exit422

write_cstr.exit422:                               ; preds = %write_cstr.exit, %283
  %286 = phi ptr [ %285, %283 ], [ @kPascalEmptyStringData, %write_cstr.exit ]
  %287 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.18, ptr noundef %286) #23
  %288 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.69, i64 1)
  %289 = getelementptr inbounds nuw i8, ptr %288, i64 16
  %290 = load ptr, ptr %289, align 8, !tbaa !16
  %291 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.18, ptr noundef %290) #23
  %292 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.6.copies, i64 136), align 8
  %293 = icmp eq ptr %292, null
  br i1 %293, label %write_cstr.exit423, label %294

294:                                              ; preds = %write_cstr.exit422
  %295 = getelementptr inbounds nuw i8, ptr %292, i64 16
  %296 = load ptr, ptr %295, align 8, !tbaa !16
  br label %write_cstr.exit423

write_cstr.exit423:                               ; preds = %write_cstr.exit422, %294
  %297 = phi ptr [ %296, %294 ], [ @kPascalEmptyStringData, %write_cstr.exit422 ]
  %298 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.18, ptr noundef %297) #23
  %299 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.69, i64 1)
  %300 = getelementptr inbounds nuw i8, ptr %299, i64 16
  %301 = load ptr, ptr %300, align 8, !tbaa !16
  %302 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.18, ptr noundef %301) #23
  %303 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.4.bags, i64 128), align 16
  %304 = icmp eq ptr %303, null
  br i1 %304, label %write_cstr.exit424, label %305

305:                                              ; preds = %write_cstr.exit423
  %306 = getelementptr inbounds nuw i8, ptr %303, i64 16
  %307 = load ptr, ptr %306, align 8, !tbaa !16
  br label %write_cstr.exit424

write_cstr.exit424:                               ; preds = %write_cstr.exit423, %305
  %308 = phi ptr [ %307, %305 ], [ @kPascalEmptyStringData, %write_cstr.exit423 ]
  %309 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.18, ptr noundef %308) #23
  %putchar.i425 = tail call i32 @putchar(i32 10)
  %hdr.i427 = getelementptr i8, ptr %299, i64 -16
  %rc.i428 = load i64, ptr %hdr.i427, align 4
  %rc1.i429 = add i64 %rc.i428, -1
  store i64 %rc1.i429, ptr %hdr.i427, align 4
  %310 = icmp eq i64 %rc1.i429, 0
  br i1 %310, label %do_free.i430, label %bucle_arc_release.exit442

do_free.i430:                                     ; preds = %write_cstr.exit424
  %tidp.i431 = getelementptr i8, ptr %299, i64 -8
  %tid.i432 = load i32, ptr %tidp.i431, align 4
  %311 = add i32 %tid.i432, -1
  %312 = icmp ult i32 %311, 63
  br i1 %312, label %lookup_desc.i434, label %skip_dtor.i433

lookup_desc.i434:                                 ; preds = %do_free.i430
  %idx.i435 = zext nneg i32 %tid.i432 to i64
  %slot.i436 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i435
  %desc.i437 = load ptr, ptr %slot.i436, align 8
  %313 = icmp eq ptr %desc.i437, null
  br i1 %313, label %skip_dtor.i433, label %read_dtor.i438

read_dtor.i438:                                   ; preds = %lookup_desc.i434
  %dtorp.i439 = getelementptr inbounds nuw i8, ptr %desc.i437, i64 16
  %dtor.i440 = load ptr, ptr %dtorp.i439, align 8
  %314 = icmp eq ptr %dtor.i440, null
  br i1 %314, label %skip_dtor.i433, label %call_dtor.i441

call_dtor.i441:                                   ; preds = %read_dtor.i438
  tail call void %dtor.i440(ptr nonnull %299)
  br label %skip_dtor.i433

skip_dtor.i433:                                   ; preds = %call_dtor.i441, %read_dtor.i438, %lookup_desc.i434, %do_free.i430
  tail call void @bucle_pool_free(ptr %hdr.i427)
  br label %bucle_arc_release.exit442

bucle_arc_release.exit442:                        ; preds = %write_cstr.exit424, %skip_dtor.i433
  %hdr.i444 = getelementptr i8, ptr %288, i64 -16
  %rc.i445 = load i64, ptr %hdr.i444, align 4
  %rc1.i446 = add i64 %rc.i445, -1
  store i64 %rc1.i446, ptr %hdr.i444, align 4
  %315 = icmp eq i64 %rc1.i446, 0
  br i1 %315, label %do_free.i447, label %bucle_arc_release.exit459

do_free.i447:                                     ; preds = %bucle_arc_release.exit442
  %tidp.i448 = getelementptr i8, ptr %288, i64 -8
  %tid.i449 = load i32, ptr %tidp.i448, align 4
  %316 = add i32 %tid.i449, -1
  %317 = icmp ult i32 %316, 63
  br i1 %317, label %lookup_desc.i451, label %skip_dtor.i450

lookup_desc.i451:                                 ; preds = %do_free.i447
  %idx.i452 = zext nneg i32 %tid.i449 to i64
  %slot.i453 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i452
  %desc.i454 = load ptr, ptr %slot.i453, align 8
  %318 = icmp eq ptr %desc.i454, null
  br i1 %318, label %skip_dtor.i450, label %read_dtor.i455

read_dtor.i455:                                   ; preds = %lookup_desc.i451
  %dtorp.i456 = getelementptr inbounds nuw i8, ptr %desc.i454, i64 16
  %dtor.i457 = load ptr, ptr %dtorp.i456, align 8
  %319 = icmp eq ptr %dtor.i457, null
  br i1 %319, label %skip_dtor.i450, label %call_dtor.i458

call_dtor.i458:                                   ; preds = %read_dtor.i455
  tail call void %dtor.i457(ptr nonnull %288)
  br label %skip_dtor.i450

skip_dtor.i450:                                   ; preds = %call_dtor.i458, %read_dtor.i455, %lookup_desc.i451, %do_free.i447
  tail call void @bucle_pool_free(ptr %hdr.i444)
  br label %bucle_arc_release.exit459

bucle_arc_release.exit459:                        ; preds = %bucle_arc_release.exit442, %skip_dtor.i450
  %hdr.i461 = getelementptr i8, ptr %277, i64 -16
  %rc.i462 = load i64, ptr %hdr.i461, align 4
  %rc1.i463 = add i64 %rc.i462, -1
  store i64 %rc1.i463, ptr %hdr.i461, align 4
  %320 = icmp eq i64 %rc1.i463, 0
  br i1 %320, label %do_free.i464, label %bucle_arc_release.exit476

do_free.i464:                                     ; preds = %bucle_arc_release.exit459
  %tidp.i465 = getelementptr i8, ptr %277, i64 -8
  %tid.i466 = load i32, ptr %tidp.i465, align 4
  %321 = add i32 %tid.i466, -1
  %322 = icmp ult i32 %321, 63
  br i1 %322, label %lookup_desc.i468, label %skip_dtor.i467

lookup_desc.i468:                                 ; preds = %do_free.i464
  %idx.i469 = zext nneg i32 %tid.i466 to i64
  %slot.i470 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i469
  %desc.i471 = load ptr, ptr %slot.i470, align 8
  %323 = icmp eq ptr %desc.i471, null
  br i1 %323, label %skip_dtor.i467, label %read_dtor.i472

read_dtor.i472:                                   ; preds = %lookup_desc.i468
  %dtorp.i473 = getelementptr inbounds nuw i8, ptr %desc.i471, i64 16
  %dtor.i474 = load ptr, ptr %dtorp.i473, align 8
  %324 = icmp eq ptr %dtor.i474, null
  br i1 %324, label %skip_dtor.i467, label %call_dtor.i475

call_dtor.i475:                                   ; preds = %read_dtor.i472
  tail call void %dtor.i474(ptr nonnull %277)
  br label %skip_dtor.i467

skip_dtor.i467:                                   ; preds = %call_dtor.i475, %read_dtor.i472, %lookup_desc.i468, %do_free.i464
  tail call void @bucle_pool_free(ptr %hdr.i461)
  br label %bucle_arc_release.exit476

bucle_arc_release.exit476:                        ; preds = %bucle_arc_release.exit459, %skip_dtor.i467
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) @__bucle.src.5.flags, i8 0, i64 16, i1 false)
  store <4 x i64> <i64 4, i64 8, i64 0, i64 4>, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.flags, i64 16), align 16
  %325 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.str.4.18, ptr nonnull @.str.true)
  %326 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.69, i64 1)
  %327 = getelementptr inbounds nuw i8, ptr %326, i64 16
  %328 = load ptr, ptr %327, align 8, !tbaa !16
  %329 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.18, ptr noundef %328) #23
  %330 = load i64, ptr @__bucle.src.5.flags, align 16
  %331 = and i64 %330, 8
  %.not786 = icmp eq i64 %331, 0
  %332 = select i1 %.not786, ptr @.str.false, ptr @.str.true
  %333 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.str.4.18, ptr nonnull %332)
  %334 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.69, i64 1)
  %335 = getelementptr inbounds nuw i8, ptr %334, i64 16
  %336 = load ptr, ptr %335, align 8, !tbaa !16
  %337 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.18, ptr noundef %336) #23
  %338 = load i64, ptr @__bucle.src.5.guard, align 8
  %339 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %338)
  %putchar.i477 = tail call i32 @putchar(i32 10)
  %hdr.i479 = getelementptr i8, ptr %334, i64 -16
  %rc.i480 = load i64, ptr %hdr.i479, align 8
  %rc1.i481 = add i64 %rc.i480, -1
  store i64 %rc1.i481, ptr %hdr.i479, align 8
  %340 = icmp eq i64 %rc1.i481, 0
  br i1 %340, label %do_free.i482, label %bucle_arc_release.exit494

do_free.i482:                                     ; preds = %bucle_arc_release.exit476
  %tidp.i483 = getelementptr i8, ptr %334, i64 -8
  %tid.i484 = load i32, ptr %tidp.i483, align 4
  %341 = add i32 %tid.i484, -1
  %342 = icmp ult i32 %341, 63
  br i1 %342, label %lookup_desc.i486, label %skip_dtor.i485

lookup_desc.i486:                                 ; preds = %do_free.i482
  %idx.i487 = zext nneg i32 %tid.i484 to i64
  %slot.i488 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i487
  %desc.i489 = load ptr, ptr %slot.i488, align 8
  %343 = icmp eq ptr %desc.i489, null
  br i1 %343, label %skip_dtor.i485, label %read_dtor.i490

read_dtor.i490:                                   ; preds = %lookup_desc.i486
  %dtorp.i491 = getelementptr inbounds nuw i8, ptr %desc.i489, i64 16
  %dtor.i492 = load ptr, ptr %dtorp.i491, align 8
  %344 = icmp eq ptr %dtor.i492, null
  br i1 %344, label %skip_dtor.i485, label %call_dtor.i493

call_dtor.i493:                                   ; preds = %read_dtor.i490
  tail call void %dtor.i492(ptr nonnull %334)
  br label %skip_dtor.i485

skip_dtor.i485:                                   ; preds = %call_dtor.i493, %read_dtor.i490, %lookup_desc.i486, %do_free.i482
  tail call void @bucle_pool_free(ptr %hdr.i479)
  br label %bucle_arc_release.exit494

bucle_arc_release.exit494:                        ; preds = %bucle_arc_release.exit476, %skip_dtor.i485
  %hdr.i496 = getelementptr i8, ptr %326, i64 -16
  %rc.i497 = load i64, ptr %hdr.i496, align 4
  %rc1.i498 = add i64 %rc.i497, -1
  store i64 %rc1.i498, ptr %hdr.i496, align 4
  %345 = icmp eq i64 %rc1.i498, 0
  br i1 %345, label %do_free.i499, label %bucle_arc_release.exit511

do_free.i499:                                     ; preds = %bucle_arc_release.exit494
  %tidp.i500 = getelementptr i8, ptr %326, i64 -8
  %tid.i501 = load i32, ptr %tidp.i500, align 4
  %346 = add i32 %tid.i501, -1
  %347 = icmp ult i32 %346, 63
  br i1 %347, label %lookup_desc.i503, label %skip_dtor.i502

lookup_desc.i503:                                 ; preds = %do_free.i499
  %idx.i504 = zext nneg i32 %tid.i501 to i64
  %slot.i505 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i504
  %desc.i506 = load ptr, ptr %slot.i505, align 8
  %348 = icmp eq ptr %desc.i506, null
  br i1 %348, label %skip_dtor.i502, label %read_dtor.i507

read_dtor.i507:                                   ; preds = %lookup_desc.i503
  %dtorp.i508 = getelementptr inbounds nuw i8, ptr %desc.i506, i64 16
  %dtor.i509 = load ptr, ptr %dtorp.i508, align 8
  %349 = icmp eq ptr %dtor.i509, null
  br i1 %349, label %skip_dtor.i502, label %call_dtor.i510

call_dtor.i510:                                   ; preds = %read_dtor.i507
  tail call void %dtor.i509(ptr nonnull %326)
  br label %skip_dtor.i502

skip_dtor.i502:                                   ; preds = %call_dtor.i510, %read_dtor.i507, %lookup_desc.i503, %do_free.i499
  tail call void @bucle_pool_free(ptr %hdr.i496)
  br label %bucle_arc_release.exit511

bucle_arc_release.exit511:                        ; preds = %bucle_arc_release.exit494, %skip_dtor.i502
  %350 = tail call dereferenceable_or_null(24) ptr @bucle_pool_malloc(i64 24)
  %351 = icmp eq ptr %350, null
  br i1 %351, label %oom.err0, label %oom.ok1

oom.err0:                                         ; preds = %bucle_arc_release.exit511
  tail call void @bucle_rt_out_of_memory(ptr nonnull @.str.lit.845)
  unreachable

oom.ok1:                                          ; preds = %bucle_arc_release.exit511
  store ptr %350, ptr @__bucle.src.2.fp, align 8
  store i64 128, ptr %350, align 4
  %352 = getelementptr inbounds nuw i8, ptr %350, i64 8
  store i64 1, ptr %352, align 4
  %353 = getelementptr inbounds nuw i8, ptr %350, i64 16
  store i64 0, ptr %353, align 4
  store i64 128, ptr @__bucle.src.5.flags, align 16
  store i64 1, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.flags, i64 8), align 8
  store i64 0, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.flags, i64 16), align 16
  %354 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.str.4.18, ptr nonnull @.str.true)
  %355 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.69, i64 1)
  %356 = getelementptr inbounds nuw i8, ptr %355, i64 16
  %357 = load ptr, ptr %356, align 8, !tbaa !16
  %358 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.18, ptr noundef %357) #23
  %359 = load i64, ptr @__bucle.src.5.flags, align 16
  %360 = and i64 %359, 128
  %.not787 = icmp eq i64 %360, 0
  %361 = select i1 %.not787, ptr @.str.false, ptr @.str.true
  %362 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.str.4.18, ptr nonnull %361)
  %363 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.69, i64 1)
  %364 = getelementptr inbounds nuw i8, ptr %363, i64 16
  %365 = load ptr, ptr %364, align 8, !tbaa !16
  %366 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.18, ptr noundef %365) #23
  %367 = load ptr, ptr @__bucle.src.2.fp, align 8
  %368 = load i64, ptr %367, align 4
  %369 = and i64 %368, 256
  %.not788 = icmp eq i64 %369, 0
  %370 = select i1 %.not788, ptr @.str.false, ptr @.str.true
  %371 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.str.4.18, ptr nonnull %370)
  %putchar.i512 = tail call i32 @putchar(i32 10)
  %hdr.i514 = getelementptr i8, ptr %363, i64 -16
  %rc.i515 = load i64, ptr %hdr.i514, align 8
  %rc1.i516 = add i64 %rc.i515, -1
  store i64 %rc1.i516, ptr %hdr.i514, align 8
  %372 = icmp eq i64 %rc1.i516, 0
  br i1 %372, label %do_free.i517, label %bucle_arc_release.exit529

do_free.i517:                                     ; preds = %oom.ok1
  %tidp.i518 = getelementptr i8, ptr %363, i64 -8
  %tid.i519 = load i32, ptr %tidp.i518, align 4
  %373 = add i32 %tid.i519, -1
  %374 = icmp ult i32 %373, 63
  br i1 %374, label %lookup_desc.i521, label %skip_dtor.i520

lookup_desc.i521:                                 ; preds = %do_free.i517
  %idx.i522 = zext nneg i32 %tid.i519 to i64
  %slot.i523 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i522
  %desc.i524 = load ptr, ptr %slot.i523, align 8
  %375 = icmp eq ptr %desc.i524, null
  br i1 %375, label %skip_dtor.i520, label %read_dtor.i525

read_dtor.i525:                                   ; preds = %lookup_desc.i521
  %dtorp.i526 = getelementptr inbounds nuw i8, ptr %desc.i524, i64 16
  %dtor.i527 = load ptr, ptr %dtorp.i526, align 8
  %376 = icmp eq ptr %dtor.i527, null
  br i1 %376, label %skip_dtor.i520, label %call_dtor.i528

call_dtor.i528:                                   ; preds = %read_dtor.i525
  tail call void %dtor.i527(ptr nonnull %363)
  br label %skip_dtor.i520

skip_dtor.i520:                                   ; preds = %call_dtor.i528, %read_dtor.i525, %lookup_desc.i521, %do_free.i517
  tail call void @bucle_pool_free(ptr %hdr.i514)
  br label %bucle_arc_release.exit529

bucle_arc_release.exit529:                        ; preds = %oom.ok1, %skip_dtor.i520
  %hdr.i531 = getelementptr i8, ptr %355, i64 -16
  %rc.i532 = load i64, ptr %hdr.i531, align 4
  %rc1.i533 = add i64 %rc.i532, -1
  store i64 %rc1.i533, ptr %hdr.i531, align 4
  %377 = icmp eq i64 %rc1.i533, 0
  br i1 %377, label %do_free.i534, label %bucle_arc_release.exit546

do_free.i534:                                     ; preds = %bucle_arc_release.exit529
  %tidp.i535 = getelementptr i8, ptr %355, i64 -8
  %tid.i536 = load i32, ptr %tidp.i535, align 4
  %378 = add i32 %tid.i536, -1
  %379 = icmp ult i32 %378, 63
  br i1 %379, label %lookup_desc.i538, label %skip_dtor.i537

lookup_desc.i538:                                 ; preds = %do_free.i534
  %idx.i539 = zext nneg i32 %tid.i536 to i64
  %slot.i540 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i539
  %desc.i541 = load ptr, ptr %slot.i540, align 8
  %380 = icmp eq ptr %desc.i541, null
  br i1 %380, label %skip_dtor.i537, label %read_dtor.i542

read_dtor.i542:                                   ; preds = %lookup_desc.i538
  %dtorp.i543 = getelementptr inbounds nuw i8, ptr %desc.i541, i64 16
  %dtor.i544 = load ptr, ptr %dtorp.i543, align 8
  %381 = icmp eq ptr %dtor.i544, null
  br i1 %381, label %skip_dtor.i537, label %call_dtor.i545

call_dtor.i545:                                   ; preds = %read_dtor.i542
  tail call void %dtor.i544(ptr nonnull %355)
  br label %skip_dtor.i537

skip_dtor.i537:                                   ; preds = %call_dtor.i545, %read_dtor.i542, %lookup_desc.i538, %do_free.i534
  tail call void @bucle_pool_free(ptr %hdr.i531)
  br label %bucle_arc_release.exit546

bucle_arc_release.exit546:                        ; preds = %bucle_arc_release.exit529, %skip_dtor.i537
  %382 = load ptr, ptr @__bucle.src.2.fp, align 8
  tail call void @bucle_pool_free(ptr %382)
  %383 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.x, i64 56), align 8
  %384 = icmp eq ptr %383, null
  br i1 %384, label %bucle_arc_release.exit563, label %do_release.i547

do_release.i547:                                  ; preds = %bucle_arc_release.exit546
  %hdr.i548 = getelementptr i8, ptr %383, i64 -16
  %rc.i549 = load i64, ptr %hdr.i548, align 4
  %rc1.i550 = add i64 %rc.i549, -1
  store i64 %rc1.i550, ptr %hdr.i548, align 4
  %385 = icmp eq i64 %rc1.i550, 0
  br i1 %385, label %do_free.i551, label %bucle_arc_release.exit563

do_free.i551:                                     ; preds = %do_release.i547
  %tidp.i552 = getelementptr i8, ptr %383, i64 -8
  %tid.i553 = load i32, ptr %tidp.i552, align 4
  %386 = add i32 %tid.i553, -1
  %387 = icmp ult i32 %386, 63
  br i1 %387, label %lookup_desc.i555, label %skip_dtor.i554

lookup_desc.i555:                                 ; preds = %do_free.i551
  %idx.i556 = zext nneg i32 %tid.i553 to i64
  %slot.i557 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i556
  %desc.i558 = load ptr, ptr %slot.i557, align 8
  %388 = icmp eq ptr %desc.i558, null
  br i1 %388, label %skip_dtor.i554, label %read_dtor.i559

read_dtor.i559:                                   ; preds = %lookup_desc.i555
  %dtorp.i560 = getelementptr inbounds nuw i8, ptr %desc.i558, i64 16
  %dtor.i561 = load ptr, ptr %dtorp.i560, align 8
  %389 = icmp eq ptr %dtor.i561, null
  br i1 %389, label %skip_dtor.i554, label %call_dtor.i562

call_dtor.i562:                                   ; preds = %read_dtor.i559
  tail call void %dtor.i561(ptr nonnull %383)
  br label %skip_dtor.i554

skip_dtor.i554:                                   ; preds = %call_dtor.i562, %read_dtor.i559, %lookup_desc.i555, %do_free.i551
  tail call void @bucle_pool_free(ptr %hdr.i548)
  br label %bucle_arc_release.exit563

bucle_arc_release.exit563:                        ; preds = %bucle_arc_release.exit546, %do_release.i547, %skip_dtor.i554
  %390 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.x, i64 64), align 32
  %391 = icmp eq ptr %390, null
  br i1 %391, label %bucle_arc_release.exit580, label %do_release.i564

do_release.i564:                                  ; preds = %bucle_arc_release.exit563
  %hdr.i565 = getelementptr i8, ptr %390, i64 -16
  %rc.i566 = load i64, ptr %hdr.i565, align 4
  %rc1.i567 = add i64 %rc.i566, -1
  store i64 %rc1.i567, ptr %hdr.i565, align 4
  %392 = icmp eq i64 %rc1.i567, 0
  br i1 %392, label %do_free.i568, label %bucle_arc_release.exit580

do_free.i568:                                     ; preds = %do_release.i564
  %tidp.i569 = getelementptr i8, ptr %390, i64 -8
  %tid.i570 = load i32, ptr %tidp.i569, align 4
  %393 = add i32 %tid.i570, -1
  %394 = icmp ult i32 %393, 63
  br i1 %394, label %lookup_desc.i572, label %skip_dtor.i571

lookup_desc.i572:                                 ; preds = %do_free.i568
  %idx.i573 = zext nneg i32 %tid.i570 to i64
  %slot.i574 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i573
  %desc.i575 = load ptr, ptr %slot.i574, align 8
  %395 = icmp eq ptr %desc.i575, null
  br i1 %395, label %skip_dtor.i571, label %read_dtor.i576

read_dtor.i576:                                   ; preds = %lookup_desc.i572
  %dtorp.i577 = getelementptr inbounds nuw i8, ptr %desc.i575, i64 16
  %dtor.i578 = load ptr, ptr %dtorp.i577, align 8
  %396 = icmp eq ptr %dtor.i578, null
  br i1 %396, label %skip_dtor.i571, label %call_dtor.i579

call_dtor.i579:                                   ; preds = %read_dtor.i576
  tail call void %dtor.i578(ptr nonnull %390)
  br label %skip_dtor.i571

skip_dtor.i571:                                   ; preds = %call_dtor.i579, %read_dtor.i576, %lookup_desc.i572, %do_free.i568
  tail call void @bucle_pool_free(ptr %hdr.i565)
  br label %bucle_arc_release.exit580

bucle_arc_release.exit580:                        ; preds = %bucle_arc_release.exit563, %do_release.i564, %skip_dtor.i571
  %397 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.y, i64 56), align 8
  %398 = icmp eq ptr %397, null
  br i1 %398, label %bucle_arc_release.exit597, label %do_release.i581

do_release.i581:                                  ; preds = %bucle_arc_release.exit580
  %hdr.i582 = getelementptr i8, ptr %397, i64 -16
  %rc.i583 = load i64, ptr %hdr.i582, align 4
  %rc1.i584 = add i64 %rc.i583, -1
  store i64 %rc1.i584, ptr %hdr.i582, align 4
  %399 = icmp eq i64 %rc1.i584, 0
  br i1 %399, label %do_free.i585, label %bucle_arc_release.exit597

do_free.i585:                                     ; preds = %do_release.i581
  %tidp.i586 = getelementptr i8, ptr %397, i64 -8
  %tid.i587 = load i32, ptr %tidp.i586, align 4
  %400 = add i32 %tid.i587, -1
  %401 = icmp ult i32 %400, 63
  br i1 %401, label %lookup_desc.i589, label %skip_dtor.i588

lookup_desc.i589:                                 ; preds = %do_free.i585
  %idx.i590 = zext nneg i32 %tid.i587 to i64
  %slot.i591 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i590
  %desc.i592 = load ptr, ptr %slot.i591, align 8
  %402 = icmp eq ptr %desc.i592, null
  br i1 %402, label %skip_dtor.i588, label %read_dtor.i593

read_dtor.i593:                                   ; preds = %lookup_desc.i589
  %dtorp.i594 = getelementptr inbounds nuw i8, ptr %desc.i592, i64 16
  %dtor.i595 = load ptr, ptr %dtorp.i594, align 8
  %403 = icmp eq ptr %dtor.i595, null
  br i1 %403, label %skip_dtor.i588, label %call_dtor.i596

call_dtor.i596:                                   ; preds = %read_dtor.i593
  tail call void %dtor.i595(ptr nonnull %397)
  br label %skip_dtor.i588

skip_dtor.i588:                                   ; preds = %call_dtor.i596, %read_dtor.i593, %lookup_desc.i589, %do_free.i585
  tail call void @bucle_pool_free(ptr %hdr.i582)
  br label %bucle_arc_release.exit597

bucle_arc_release.exit597:                        ; preds = %bucle_arc_release.exit580, %do_release.i581, %skip_dtor.i588
  %404 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.y, i64 64), align 16
  %405 = icmp eq ptr %404, null
  br i1 %405, label %bucle_arc_release.exit614, label %do_release.i598

do_release.i598:                                  ; preds = %bucle_arc_release.exit597
  %hdr.i599 = getelementptr i8, ptr %404, i64 -16
  %rc.i600 = load i64, ptr %hdr.i599, align 4
  %rc1.i601 = add i64 %rc.i600, -1
  store i64 %rc1.i601, ptr %hdr.i599, align 4
  %406 = icmp eq i64 %rc1.i601, 0
  br i1 %406, label %do_free.i602, label %bucle_arc_release.exit614

do_free.i602:                                     ; preds = %do_release.i598
  %tidp.i603 = getelementptr i8, ptr %404, i64 -8
  %tid.i604 = load i32, ptr %tidp.i603, align 4
  %407 = add i32 %tid.i604, -1
  %408 = icmp ult i32 %407, 63
  br i1 %408, label %lookup_desc.i606, label %skip_dtor.i605

lookup_desc.i606:                                 ; preds = %do_free.i602
  %idx.i607 = zext nneg i32 %tid.i604 to i64
  %slot.i608 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i607
  %desc.i609 = load ptr, ptr %slot.i608, align 8
  %409 = icmp eq ptr %desc.i609, null
  br i1 %409, label %skip_dtor.i605, label %read_dtor.i610

read_dtor.i610:                                   ; preds = %lookup_desc.i606
  %dtorp.i611 = getelementptr inbounds nuw i8, ptr %desc.i609, i64 16
  %dtor.i612 = load ptr, ptr %dtorp.i611, align 8
  %410 = icmp eq ptr %dtor.i612, null
  br i1 %410, label %skip_dtor.i605, label %call_dtor.i613

call_dtor.i613:                                   ; preds = %read_dtor.i610
  tail call void %dtor.i612(ptr nonnull %404)
  br label %skip_dtor.i605

skip_dtor.i605:                                   ; preds = %call_dtor.i613, %read_dtor.i610, %lookup_desc.i606, %do_free.i602
  tail call void @bucle_pool_free(ptr %hdr.i599)
  br label %bucle_arc_release.exit614

bucle_arc_release.exit614:                        ; preds = %bucle_arc_release.exit597, %do_release.i598, %skip_dtor.i605
  %411 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.4.bags, i64 56), align 8
  %412 = icmp eq ptr %411, null
  br i1 %412, label %bucle_arc_release.exit631, label %do_release.i615

do_release.i615:                                  ; preds = %bucle_arc_release.exit614
  %hdr.i616 = getelementptr i8, ptr %411, i64 -16
  %rc.i617 = load i64, ptr %hdr.i616, align 4
  %rc1.i618 = add i64 %rc.i617, -1
  store i64 %rc1.i618, ptr %hdr.i616, align 4
  %413 = icmp eq i64 %rc1.i618, 0
  br i1 %413, label %do_free.i619, label %bucle_arc_release.exit631

do_free.i619:                                     ; preds = %do_release.i615
  %tidp.i620 = getelementptr i8, ptr %411, i64 -8
  %tid.i621 = load i32, ptr %tidp.i620, align 4
  %414 = add i32 %tid.i621, -1
  %415 = icmp ult i32 %414, 63
  br i1 %415, label %lookup_desc.i623, label %skip_dtor.i622

lookup_desc.i623:                                 ; preds = %do_free.i619
  %idx.i624 = zext nneg i32 %tid.i621 to i64
  %slot.i625 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i624
  %desc.i626 = load ptr, ptr %slot.i625, align 8
  %416 = icmp eq ptr %desc.i626, null
  br i1 %416, label %skip_dtor.i622, label %read_dtor.i627

read_dtor.i627:                                   ; preds = %lookup_desc.i623
  %dtorp.i628 = getelementptr inbounds nuw i8, ptr %desc.i626, i64 16
  %dtor.i629 = load ptr, ptr %dtorp.i628, align 8
  %417 = icmp eq ptr %dtor.i629, null
  br i1 %417, label %skip_dtor.i622, label %call_dtor.i630

call_dtor.i630:                                   ; preds = %read_dtor.i627
  tail call void %dtor.i629(ptr nonnull %411)
  br label %skip_dtor.i622

skip_dtor.i622:                                   ; preds = %call_dtor.i630, %read_dtor.i627, %lookup_desc.i623, %do_free.i619
  tail call void @bucle_pool_free(ptr %hdr.i616)
  br label %bucle_arc_release.exit631

bucle_arc_release.exit631:                        ; preds = %bucle_arc_release.exit614, %do_release.i615, %skip_dtor.i622
  %418 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.4.bags, i64 64), align 16
  %419 = icmp eq ptr %418, null
  br i1 %419, label %bucle_arc_release.exit648, label %do_release.i632

do_release.i632:                                  ; preds = %bucle_arc_release.exit631
  %hdr.i633 = getelementptr i8, ptr %418, i64 -16
  %rc.i634 = load i64, ptr %hdr.i633, align 4
  %rc1.i635 = add i64 %rc.i634, -1
  store i64 %rc1.i635, ptr %hdr.i633, align 4
  %420 = icmp eq i64 %rc1.i635, 0
  br i1 %420, label %do_free.i636, label %bucle_arc_release.exit648

do_free.i636:                                     ; preds = %do_release.i632
  %tidp.i637 = getelementptr i8, ptr %418, i64 -8
  %tid.i638 = load i32, ptr %tidp.i637, align 4
  %421 = add i32 %tid.i638, -1
  %422 = icmp ult i32 %421, 63
  br i1 %422, label %lookup_desc.i640, label %skip_dtor.i639

lookup_desc.i640:                                 ; preds = %do_free.i636
  %idx.i641 = zext nneg i32 %tid.i638 to i64
  %slot.i642 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i641
  %desc.i643 = load ptr, ptr %slot.i642, align 8
  %423 = icmp eq ptr %desc.i643, null
  br i1 %423, label %skip_dtor.i639, label %read_dtor.i644

read_dtor.i644:                                   ; preds = %lookup_desc.i640
  %dtorp.i645 = getelementptr inbounds nuw i8, ptr %desc.i643, i64 16
  %dtor.i646 = load ptr, ptr %dtorp.i645, align 8
  %424 = icmp eq ptr %dtor.i646, null
  br i1 %424, label %skip_dtor.i639, label %call_dtor.i647

call_dtor.i647:                                   ; preds = %read_dtor.i644
  tail call void %dtor.i646(ptr nonnull %418)
  br label %skip_dtor.i639

skip_dtor.i639:                                   ; preds = %call_dtor.i647, %read_dtor.i644, %lookup_desc.i640, %do_free.i636
  tail call void @bucle_pool_free(ptr %hdr.i633)
  br label %bucle_arc_release.exit648

bucle_arc_release.exit648:                        ; preds = %bucle_arc_release.exit631, %do_release.i632, %skip_dtor.i639
  %425 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.4.bags, i64 128), align 16
  %426 = icmp eq ptr %425, null
  br i1 %426, label %bucle_arc_release.exit665, label %do_release.i649

do_release.i649:                                  ; preds = %bucle_arc_release.exit648
  %hdr.i650 = getelementptr i8, ptr %425, i64 -16
  %rc.i651 = load i64, ptr %hdr.i650, align 4
  %rc1.i652 = add i64 %rc.i651, -1
  store i64 %rc1.i652, ptr %hdr.i650, align 4
  %427 = icmp eq i64 %rc1.i652, 0
  br i1 %427, label %do_free.i653, label %bucle_arc_release.exit665

do_free.i653:                                     ; preds = %do_release.i649
  %tidp.i654 = getelementptr i8, ptr %425, i64 -8
  %tid.i655 = load i32, ptr %tidp.i654, align 4
  %428 = add i32 %tid.i655, -1
  %429 = icmp ult i32 %428, 63
  br i1 %429, label %lookup_desc.i657, label %skip_dtor.i656

lookup_desc.i657:                                 ; preds = %do_free.i653
  %idx.i658 = zext nneg i32 %tid.i655 to i64
  %slot.i659 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i658
  %desc.i660 = load ptr, ptr %slot.i659, align 8
  %430 = icmp eq ptr %desc.i660, null
  br i1 %430, label %skip_dtor.i656, label %read_dtor.i661

read_dtor.i661:                                   ; preds = %lookup_desc.i657
  %dtorp.i662 = getelementptr inbounds nuw i8, ptr %desc.i660, i64 16
  %dtor.i663 = load ptr, ptr %dtorp.i662, align 8
  %431 = icmp eq ptr %dtor.i663, null
  br i1 %431, label %skip_dtor.i656, label %call_dtor.i664

call_dtor.i664:                                   ; preds = %read_dtor.i661
  tail call void %dtor.i663(ptr nonnull %425)
  br label %skip_dtor.i656

skip_dtor.i656:                                   ; preds = %call_dtor.i664, %read_dtor.i661, %lookup_desc.i657, %do_free.i653
  tail call void @bucle_pool_free(ptr %hdr.i650)
  br label %bucle_arc_release.exit665

bucle_arc_release.exit665:                        ; preds = %bucle_arc_release.exit648, %do_release.i649, %skip_dtor.i656
  %432 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.4.bags, i64 136), align 8
  %433 = icmp eq ptr %432, null
  br i1 %433, label %bucle_arc_release.exit682, label %do_release.i666

do_release.i666:                                  ; preds = %bucle_arc_release.exit665
  %hdr.i667 = getelementptr i8, ptr %432, i64 -16
  %rc.i668 = load i64, ptr %hdr.i667, align 4
  %rc1.i669 = add i64 %rc.i668, -1
  store i64 %rc1.i669, ptr %hdr.i667, align 4
  %434 = icmp eq i64 %rc1.i669, 0
  br i1 %434, label %do_free.i670, label %bucle_arc_release.exit682

do_free.i670:                                     ; preds = %do_release.i666
  %tidp.i671 = getelementptr i8, ptr %432, i64 -8
  %tid.i672 = load i32, ptr %tidp.i671, align 4
  %435 = add i32 %tid.i672, -1
  %436 = icmp ult i32 %435, 63
  br i1 %436, label %lookup_desc.i674, label %skip_dtor.i673

lookup_desc.i674:                                 ; preds = %do_free.i670
  %idx.i675 = zext nneg i32 %tid.i672 to i64
  %slot.i676 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i675
  %desc.i677 = load ptr, ptr %slot.i676, align 8
  %437 = icmp eq ptr %desc.i677, null
  br i1 %437, label %skip_dtor.i673, label %read_dtor.i678

read_dtor.i678:                                   ; preds = %lookup_desc.i674
  %dtorp.i679 = getelementptr inbounds nuw i8, ptr %desc.i677, i64 16
  %dtor.i680 = load ptr, ptr %dtorp.i679, align 8
  %438 = icmp eq ptr %dtor.i680, null
  br i1 %438, label %skip_dtor.i673, label %call_dtor.i681

call_dtor.i681:                                   ; preds = %read_dtor.i678
  tail call void %dtor.i680(ptr nonnull %432)
  br label %skip_dtor.i673

skip_dtor.i673:                                   ; preds = %call_dtor.i681, %read_dtor.i678, %lookup_desc.i674, %do_free.i670
  tail call void @bucle_pool_free(ptr %hdr.i667)
  br label %bucle_arc_release.exit682

bucle_arc_release.exit682:                        ; preds = %bucle_arc_release.exit665, %do_release.i666, %skip_dtor.i673
  %439 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.6.copies, i64 56), align 8
  %440 = icmp eq ptr %439, null
  br i1 %440, label %bucle_arc_release.exit699, label %do_release.i683

do_release.i683:                                  ; preds = %bucle_arc_release.exit682
  %hdr.i684 = getelementptr i8, ptr %439, i64 -16
  %rc.i685 = load i64, ptr %hdr.i684, align 4
  %rc1.i686 = add i64 %rc.i685, -1
  store i64 %rc1.i686, ptr %hdr.i684, align 4
  %441 = icmp eq i64 %rc1.i686, 0
  br i1 %441, label %do_free.i687, label %bucle_arc_release.exit699

do_free.i687:                                     ; preds = %do_release.i683
  %tidp.i688 = getelementptr i8, ptr %439, i64 -8
  %tid.i689 = load i32, ptr %tidp.i688, align 4
  %442 = add i32 %tid.i689, -1
  %443 = icmp ult i32 %442, 63
  br i1 %443, label %lookup_desc.i691, label %skip_dtor.i690

lookup_desc.i691:                                 ; preds = %do_free.i687
  %idx.i692 = zext nneg i32 %tid.i689 to i64
  %slot.i693 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i692
  %desc.i694 = load ptr, ptr %slot.i693, align 8
  %444 = icmp eq ptr %desc.i694, null
  br i1 %444, label %skip_dtor.i690, label %read_dtor.i695

read_dtor.i695:                                   ; preds = %lookup_desc.i691
  %dtorp.i696 = getelementptr inbounds nuw i8, ptr %desc.i694, i64 16
  %dtor.i697 = load ptr, ptr %dtorp.i696, align 8
  %445 = icmp eq ptr %dtor.i697, null
  br i1 %445, label %skip_dtor.i690, label %call_dtor.i698

call_dtor.i698:                                   ; preds = %read_dtor.i695
  tail call void %dtor.i697(ptr nonnull %439)
  br label %skip_dtor.i690

skip_dtor.i690:                                   ; preds = %call_dtor.i698, %read_dtor.i695, %lookup_desc.i691, %do_free.i687
  tail call void @bucle_pool_free(ptr %hdr.i684)
  br label %bucle_arc_release.exit699

bucle_arc_release.exit699:                        ; preds = %bucle_arc_release.exit682, %do_release.i683, %skip_dtor.i690
  %446 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.6.copies, i64 64), align 16
  %447 = icmp eq ptr %446, null
  br i1 %447, label %bucle_arc_release.exit716, label %do_release.i700

do_release.i700:                                  ; preds = %bucle_arc_release.exit699
  %hdr.i701 = getelementptr i8, ptr %446, i64 -16
  %rc.i702 = load i64, ptr %hdr.i701, align 4
  %rc1.i703 = add i64 %rc.i702, -1
  store i64 %rc1.i703, ptr %hdr.i701, align 4
  %448 = icmp eq i64 %rc1.i703, 0
  br i1 %448, label %do_free.i704, label %bucle_arc_release.exit716

do_free.i704:                                     ; preds = %do_release.i700
  %tidp.i705 = getelementptr i8, ptr %446, i64 -8
  %tid.i706 = load i32, ptr %tidp.i705, align 4
  %449 = add i32 %tid.i706, -1
  %450 = icmp ult i32 %449, 63
  br i1 %450, label %lookup_desc.i708, label %skip_dtor.i707

lookup_desc.i708:                                 ; preds = %do_free.i704
  %idx.i709 = zext nneg i32 %tid.i706 to i64
  %slot.i710 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i709
  %desc.i711 = load ptr, ptr %slot.i710, align 8
  %451 = icmp eq ptr %desc.i711, null
  br i1 %451, label %skip_dtor.i707, label %read_dtor.i712

read_dtor.i712:                                   ; preds = %lookup_desc.i708
  %dtorp.i713 = getelementptr inbounds nuw i8, ptr %desc.i711, i64 16
  %dtor.i714 = load ptr, ptr %dtorp.i713, align 8
  %452 = icmp eq ptr %dtor.i714, null
  br i1 %452, label %skip_dtor.i707, label %call_dtor.i715

call_dtor.i715:                                   ; preds = %read_dtor.i712
  tail call void %dtor.i714(ptr nonnull %446)
  br label %skip_dtor.i707

skip_dtor.i707:                                   ; preds = %call_dtor.i715, %read_dtor.i712, %lookup_desc.i708, %do_free.i704
  tail call void @bucle_pool_free(ptr %hdr.i701)
  br label %bucle_arc_release.exit716

bucle_arc_release.exit716:                        ; preds = %bucle_arc_release.exit699, %do_release.i700, %skip_dtor.i707
  %453 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.6.copies, i64 128), align 16
  %454 = icmp eq ptr %453, null
  br i1 %454, label %bucle_arc_release.exit733, label %do_release.i717

do_release.i717:                                  ; preds = %bucle_arc_release.exit716
  %hdr.i718 = getelementptr i8, ptr %453, i64 -16
  %rc.i719 = load i64, ptr %hdr.i718, align 4
  %rc1.i720 = add i64 %rc.i719, -1
  store i64 %rc1.i720, ptr %hdr.i718, align 4
  %455 = icmp eq i64 %rc1.i720, 0
  br i1 %455, label %do_free.i721, label %bucle_arc_release.exit733

do_free.i721:                                     ; preds = %do_release.i717
  %tidp.i722 = getelementptr i8, ptr %453, i64 -8
  %tid.i723 = load i32, ptr %tidp.i722, align 4
  %456 = add i32 %tid.i723, -1
  %457 = icmp ult i32 %456, 63
  br i1 %457, label %lookup_desc.i725, label %skip_dtor.i724

lookup_desc.i725:                                 ; preds = %do_free.i721
  %idx.i726 = zext nneg i32 %tid.i723 to i64
  %slot.i727 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i726
  %desc.i728 = load ptr, ptr %slot.i727, align 8
  %458 = icmp eq ptr %desc.i728, null
  br i1 %458, label %skip_dtor.i724, label %read_dtor.i729

read_dtor.i729:                                   ; preds = %lookup_desc.i725
  %dtorp.i730 = getelementptr inbounds nuw i8, ptr %desc.i728, i64 16
  %dtor.i731 = load ptr, ptr %dtorp.i730, align 8
  %459 = icmp eq ptr %dtor.i731, null
  br i1 %459, label %skip_dtor.i724, label %call_dtor.i732

call_dtor.i732:                                   ; preds = %read_dtor.i729
  tail call void %dtor.i731(ptr nonnull %453)
  br label %skip_dtor.i724

skip_dtor.i724:                                   ; preds = %call_dtor.i732, %read_dtor.i729, %lookup_desc.i725, %do_free.i721
  tail call void @bucle_pool_free(ptr %hdr.i718)
  br label %bucle_arc_release.exit733

bucle_arc_release.exit733:                        ; preds = %bucle_arc_release.exit716, %do_release.i717, %skip_dtor.i724
  %460 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.6.copies, i64 136), align 8
  %461 = icmp eq ptr %460, null
  br i1 %461, label %bucle_arc_release.exit750, label %do_release.i734

do_release.i734:                                  ; preds = %bucle_arc_release.exit733
  %hdr.i735 = getelementptr i8, ptr %460, i64 -16
  %rc.i736 = load i64, ptr %hdr.i735, align 4
  %rc1.i737 = add i64 %rc.i736, -1
  store i64 %rc1.i737, ptr %hdr.i735, align 4
  %462 = icmp eq i64 %rc1.i737, 0
  br i1 %462, label %do_free.i738, label %bucle_arc_release.exit750

do_free.i738:                                     ; preds = %do_release.i734
  %tidp.i739 = getelementptr i8, ptr %460, i64 -8
  %tid.i740 = load i32, ptr %tidp.i739, align 4
  %463 = add i32 %tid.i740, -1
  %464 = icmp ult i32 %463, 63
  br i1 %464, label %lookup_desc.i742, label %skip_dtor.i741

lookup_desc.i742:                                 ; preds = %do_free.i738
  %idx.i743 = zext nneg i32 %tid.i740 to i64
  %slot.i744 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i743
  %desc.i745 = load ptr, ptr %slot.i744, align 8
  %465 = icmp eq ptr %desc.i745, null
  br i1 %465, label %skip_dtor.i741, label %read_dtor.i746

read_dtor.i746:                                   ; preds = %lookup_desc.i742
  %dtorp.i747 = getelementptr inbounds nuw i8, ptr %desc.i745, i64 16
  %dtor.i748 = load ptr, ptr %dtorp.i747, align 8
  %466 = icmp eq ptr %dtor.i748, null
  br i1 %466, label %skip_dtor.i741, label %call_dtor.i749

call_dtor.i749:                                   ; preds = %read_dtor.i746
  tail call void %dtor.i748(ptr nonnull %460)
  br label %skip_dtor.i741

skip_dtor.i741:                                   ; preds = %call_dtor.i749, %read_dtor.i746, %lookup_desc.i742, %do_free.i738
  tail call void @bucle_pool_free(ptr %hdr.i735)
  br label %bucle_arc_release.exit750

bucle_arc_release.exit750:                        ; preds = %bucle_arc_release.exit733, %do_release.i734, %skip_dtor.i741
  %467 = load ptr, ptr @__bucle.src.1.t, align 8
  %468 = icmp eq ptr %467, null
  br i1 %468, label %bucle_arc_release.exit767, label %do_release.i751

do_release.i751:                                  ; preds = %bucle_arc_release.exit750
  %hdr.i752 = getelementptr i8, ptr %467, i64 -16
  %rc.i753 = load i64, ptr %hdr.i752, align 4
  %rc1.i754 = add i64 %rc.i753, -1
  store i64 %rc1.i754, ptr %hdr.i752, align 4
  %469 = icmp eq i64 %rc1.i754, 0
  br i1 %469, label %do_free.i755, label %bucle_arc_release.exit767

do_free.i755:                                     ; preds = %do_release.i751
  %tidp.i756 = getelementptr i8, ptr %467, i64 -8
  %tid.i757 = load i32, ptr %tidp.i756, align 4
  %470 = add i32 %tid.i757, -1
  %471 = icmp ult i32 %470, 63
  br i1 %471, label %lookup_desc.i759, label %skip_dtor.i758

lookup_desc.i759:                                 ; preds = %do_free.i755
  %idx.i760 = zext nneg i32 %tid.i757 to i64
  %slot.i761 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i760
  %desc.i762 = load ptr, ptr %slot.i761, align 8
  %472 = icmp eq ptr %desc.i762, null
  br i1 %472, label %skip_dtor.i758, label %read_dtor.i763

read_dtor.i763:                                   ; preds = %lookup_desc.i759
  %dtorp.i764 = getelementptr inbounds nuw i8, ptr %desc.i762, i64 16
  %dtor.i765 = load ptr, ptr %dtorp.i764, align 8
  %473 = icmp eq ptr %dtor.i765, null
  br i1 %473, label %skip_dtor.i758, label %call_dtor.i766

call_dtor.i766:                                   ; preds = %read_dtor.i763
  tail call void %dtor.i765(ptr nonnull %467)
  br label %skip_dtor.i758

skip_dtor.i758:                                   ; preds = %call_dtor.i766, %read_dtor.i763, %lookup_desc.i759, %do_free.i755
  tail call void @bucle_pool_free(ptr %hdr.i752)
  br label %bucle_arc_release.exit767

bucle_arc_release.exit767:                        ; preds = %bucle_arc_release.exit750, %do_release.i751, %skip_dtor.i758
  %474 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.t, i64 8), align 8
  %475 = icmp eq ptr %474, null
  br i1 %475, label %bucle_arc_release.exit784, label %do_release.i768

do_release.i768:                                  ; preds = %bucle_arc_release.exit767
  %hdr.i769 = getelementptr i8, ptr %474, i64 -16
  %rc.i770 = load i64, ptr %hdr.i769, align 4
  %rc1.i771 = add i64 %rc.i770, -1
  store i64 %rc1.i771, ptr %hdr.i769, align 4
  %476 = icmp eq i64 %rc1.i771, 0
  br i1 %476, label %do_free.i772, label %bucle_arc_release.exit784

do_free.i772:                                     ; preds = %do_release.i768
  %tidp.i773 = getelementptr i8, ptr %474, i64 -8
  %tid.i774 = load i32, ptr %tidp.i773, align 4
  %477 = add i32 %tid.i774, -1
  %478 = icmp ult i32 %477, 63
  br i1 %478, label %lookup_desc.i776, label %skip_dtor.i775

lookup_desc.i776:                                 ; preds = %do_free.i772
  %idx.i777 = zext nneg i32 %tid.i774 to i64
  %slot.i778 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i777
  %desc.i779 = load ptr, ptr %slot.i778, align 8
  %479 = icmp eq ptr %desc.i779, null
  br i1 %479, label %skip_dtor.i775, label %read_dtor.i780

read_dtor.i780:                                   ; preds = %lookup_desc.i776
  %dtorp.i781 = getelementptr inbounds nuw i8, ptr %desc.i779, i64 16
  %dtor.i782 = load ptr, ptr %dtorp.i781, align 8
  %480 = icmp eq ptr %dtor.i782, null
  br i1 %480, label %skip_dtor.i775, label %call_dtor.i783

call_dtor.i783:                                   ; preds = %read_dtor.i780
  tail call void %dtor.i782(ptr nonnull %474)
  br label %skip_dtor.i775

skip_dtor.i775:                                   ; preds = %call_dtor.i783, %read_dtor.i780, %lookup_desc.i776, %do_free.i772
  tail call void @bucle_pool_free(ptr %hdr.i769)
  br label %bucle_arc_release.exit784

bucle_arc_release.exit784:                        ; preds = %bucle_arc_release.exit767, %do_release.i768, %skip_dtor.i775
  ret i32 0
}

; Function Attrs: uwtable
define internal fastcc void @__bucle.src.7.showbag({ i64, [3 x i64], [3 x i64], [2 x ptr] } %0) unnamed_addr #0 {
entry:
  %.fca.0.extract = extractvalue { i64, [3 x i64], [3 x i64], [2 x ptr] } %0, 0
  %.fca.1.0.extract = extractvalue { i64, [3 x i64], [3 x i64], [2 x ptr] } %0, 1, 0
  %.fca.1.1.extract = extractvalue { i64, [3 x i64], [3 x i64], [2 x ptr] } %0, 1, 1
  %.fca.1.2.extract = extractvalue { i64, [3 x i64], [3 x i64], [2 x ptr] } %0, 1, 2
  %.fca.2.2.extract = extractvalue { i64, [3 x i64], [3 x i64], [2 x ptr] } %0, 2, 2
  %.fca.3.0.extract = extractvalue { i64, [3 x i64], [3 x i64], [2 x ptr] } %0, 3, 0
  %.fca.3.1.extract = extractvalue { i64, [3 x i64], [3 x i64], [2 x ptr] } %0, 3, 1
  %1 = icmp eq ptr %.fca.3.0.extract, null
  br i1 %1, label %bucle_arc_retain.exit, label %do_retain.i

do_retain.i:                                      ; preds = %entry
  %hdr.i = getelementptr i8, ptr %.fca.3.0.extract, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 4
  %2 = add i64 %rc.i, 1
  store i64 %2, ptr %hdr.i, align 4
  br label %bucle_arc_retain.exit

bucle_arc_retain.exit:                            ; preds = %entry, %do_retain.i
  %3 = icmp eq ptr %.fca.3.1.extract, null
  br i1 %3, label %bucle_arc_retain.exit12, label %do_retain.i9

do_retain.i9:                                     ; preds = %bucle_arc_retain.exit
  %hdr.i10 = getelementptr i8, ptr %.fca.3.1.extract, i64 -16
  %rc.i11 = load i64, ptr %hdr.i10, align 4
  %4 = add i64 %rc.i11, 1
  store i64 %4, ptr %hdr.i10, align 4
  br label %bucle_arc_retain.exit12

bucle_arc_retain.exit12:                          ; preds = %bucle_arc_retain.exit, %do_retain.i9
  %5 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %.fca.0.extract)
  %6 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.69, i64 1)
  %7 = getelementptr inbounds nuw i8, ptr %6, i64 16
  %8 = load ptr, ptr %7, align 8, !tbaa !16
  %9 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.18, ptr noundef %8) #23
  %10 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %.fca.1.0.extract)
  %11 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %.fca.1.1.extract)
  %12 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %.fca.1.2.extract)
  %13 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.69, i64 1)
  %14 = getelementptr inbounds nuw i8, ptr %13, i64 16
  %15 = load ptr, ptr %14, align 8, !tbaa !16
  %16 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.18, ptr noundef %15) #23
  %17 = and i64 %.fca.2.2.extract, 2
  %.not = icmp eq i64 %17, 0
  %18 = select i1 %.not, ptr @.str.false, ptr @.str.true
  %19 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.str.4.18, ptr nonnull %18)
  %20 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.69, i64 1)
  %21 = getelementptr inbounds nuw i8, ptr %20, i64 16
  %22 = load ptr, ptr %21, align 8, !tbaa !16
  %23 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.18, ptr noundef %22) #23
  br i1 %1, label %write_cstr.exit, label %24

24:                                               ; preds = %bucle_arc_retain.exit12
  %25 = getelementptr inbounds nuw i8, ptr %.fca.3.0.extract, i64 16
  %26 = load ptr, ptr %25, align 8, !tbaa !16
  br label %write_cstr.exit

write_cstr.exit:                                  ; preds = %bucle_arc_retain.exit12, %24
  %27 = phi ptr [ %26, %24 ], [ @kPascalEmptyStringData, %bucle_arc_retain.exit12 ]
  %28 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.18, ptr noundef %27) #23
  %29 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.80, i64 1)
  %30 = getelementptr inbounds nuw i8, ptr %29, i64 16
  %31 = load ptr, ptr %30, align 8, !tbaa !16
  %32 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.18, ptr noundef %31) #23
  br i1 %3, label %write_cstr.exit13, label %33

33:                                               ; preds = %write_cstr.exit
  %34 = getelementptr inbounds nuw i8, ptr %.fca.3.1.extract, i64 16
  %35 = load ptr, ptr %34, align 8, !tbaa !16
  br label %write_cstr.exit13

write_cstr.exit13:                                ; preds = %write_cstr.exit, %33
  %36 = phi ptr [ %35, %33 ], [ @kPascalEmptyStringData, %write_cstr.exit ]
  %37 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.18, ptr noundef %36) #23
  %putchar.i = tail call i32 @putchar(i32 10)
  %hdr.i14 = getelementptr i8, ptr %29, i64 -16
  %rc.i15 = load i64, ptr %hdr.i14, align 4
  %rc1.i = add i64 %rc.i15, -1
  store i64 %rc1.i, ptr %hdr.i14, align 4
  %38 = icmp eq i64 %rc1.i, 0
  br i1 %38, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %write_cstr.exit13
  %tidp.i = getelementptr i8, ptr %29, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %39 = add i32 %tid.i, -1
  %40 = icmp ult i32 %39, 63
  br i1 %40, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %41 = icmp eq ptr %desc.i, null
  br i1 %41, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %42 = icmp eq ptr %dtor.i, null
  br i1 %42, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %29)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @bucle_pool_free(ptr %hdr.i14)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %write_cstr.exit13, %skip_dtor.i
  %hdr.i16 = getelementptr i8, ptr %20, i64 -16
  %rc.i17 = load i64, ptr %hdr.i16, align 4
  %rc1.i18 = add i64 %rc.i17, -1
  store i64 %rc1.i18, ptr %hdr.i16, align 4
  %43 = icmp eq i64 %rc1.i18, 0
  br i1 %43, label %do_free.i19, label %bucle_arc_release.exit31

do_free.i19:                                      ; preds = %bucle_arc_release.exit
  %tidp.i20 = getelementptr i8, ptr %20, i64 -8
  %tid.i21 = load i32, ptr %tidp.i20, align 4
  %44 = add i32 %tid.i21, -1
  %45 = icmp ult i32 %44, 63
  br i1 %45, label %lookup_desc.i23, label %skip_dtor.i22

lookup_desc.i23:                                  ; preds = %do_free.i19
  %idx.i24 = zext nneg i32 %tid.i21 to i64
  %slot.i25 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i24
  %desc.i26 = load ptr, ptr %slot.i25, align 8
  %46 = icmp eq ptr %desc.i26, null
  br i1 %46, label %skip_dtor.i22, label %read_dtor.i27

read_dtor.i27:                                    ; preds = %lookup_desc.i23
  %dtorp.i28 = getelementptr inbounds nuw i8, ptr %desc.i26, i64 16
  %dtor.i29 = load ptr, ptr %dtorp.i28, align 8
  %47 = icmp eq ptr %dtor.i29, null
  br i1 %47, label %skip_dtor.i22, label %call_dtor.i30

call_dtor.i30:                                    ; preds = %read_dtor.i27
  tail call void %dtor.i29(ptr nonnull %20)
  br label %skip_dtor.i22

skip_dtor.i22:                                    ; preds = %call_dtor.i30, %read_dtor.i27, %lookup_desc.i23, %do_free.i19
  tail call void @bucle_pool_free(ptr %hdr.i16)
  br label %bucle_arc_release.exit31

bucle_arc_release.exit31:                         ; preds = %bucle_arc_release.exit, %skip_dtor.i22
  %hdr.i32 = getelementptr i8, ptr %13, i64 -16
  %rc.i33 = load i64, ptr %hdr.i32, align 4
  %rc1.i34 = add i64 %rc.i33, -1
  store i64 %rc1.i34, ptr %hdr.i32, align 4
  %48 = icmp eq i64 %rc1.i34, 0
  br i1 %48, label %do_free.i35, label %bucle_arc_release.exit47

do_free.i35:                                      ; preds = %bucle_arc_release.exit31
  %tidp.i36 = getelementptr i8, ptr %13, i64 -8
  %tid.i37 = load i32, ptr %tidp.i36, align 4
  %49 = add i32 %tid.i37, -1
  %50 = icmp ult i32 %49, 63
  br i1 %50, label %lookup_desc.i39, label %skip_dtor.i38

lookup_desc.i39:                                  ; preds = %do_free.i35
  %idx.i40 = zext nneg i32 %tid.i37 to i64
  %slot.i41 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i40
  %desc.i42 = load ptr, ptr %slot.i41, align 8
  %51 = icmp eq ptr %desc.i42, null
  br i1 %51, label %skip_dtor.i38, label %read_dtor.i43

read_dtor.i43:                                    ; preds = %lookup_desc.i39
  %dtorp.i44 = getelementptr inbounds nuw i8, ptr %desc.i42, i64 16
  %dtor.i45 = load ptr, ptr %dtorp.i44, align 8
  %52 = icmp eq ptr %dtor.i45, null
  br i1 %52, label %skip_dtor.i38, label %call_dtor.i46

call_dtor.i46:                                    ; preds = %read_dtor.i43
  tail call void %dtor.i45(ptr nonnull %13)
  br label %skip_dtor.i38

skip_dtor.i38:                                    ; preds = %call_dtor.i46, %read_dtor.i43, %lookup_desc.i39, %do_free.i35
  tail call void @bucle_pool_free(ptr %hdr.i32)
  br label %bucle_arc_release.exit47

bucle_arc_release.exit47:                         ; preds = %bucle_arc_release.exit31, %skip_dtor.i38
  %hdr.i48 = getelementptr i8, ptr %6, i64 -16
  %rc.i49 = load i64, ptr %hdr.i48, align 4
  %rc1.i50 = add i64 %rc.i49, -1
  store i64 %rc1.i50, ptr %hdr.i48, align 4
  %53 = icmp eq i64 %rc1.i50, 0
  br i1 %53, label %do_free.i51, label %bucle_arc_release.exit63

do_free.i51:                                      ; preds = %bucle_arc_release.exit47
  %tidp.i52 = getelementptr i8, ptr %6, i64 -8
  %tid.i53 = load i32, ptr %tidp.i52, align 4
  %54 = add i32 %tid.i53, -1
  %55 = icmp ult i32 %54, 63
  br i1 %55, label %lookup_desc.i55, label %skip_dtor.i54

lookup_desc.i55:                                  ; preds = %do_free.i51
  %idx.i56 = zext nneg i32 %tid.i53 to i64
  %slot.i57 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i56
  %desc.i58 = load ptr, ptr %slot.i57, align 8
  %56 = icmp eq ptr %desc.i58, null
  br i1 %56, label %skip_dtor.i54, label %read_dtor.i59

read_dtor.i59:                                    ; preds = %lookup_desc.i55
  %dtorp.i60 = getelementptr inbounds nuw i8, ptr %desc.i58, i64 16
  %dtor.i61 = load ptr, ptr %dtorp.i60, align 8
  %57 = icmp eq ptr %dtor.i61, null
  br i1 %57, label %skip_dtor.i54, label %call_dtor.i62

call_dtor.i62:                                    ; preds = %read_dtor.i59
  tail call void %dtor.i61(ptr nonnull %6)
  br label %skip_dtor.i54

skip_dtor.i54:                                    ; preds = %call_dtor.i62, %read_dtor.i59, %lookup_desc.i55, %do_free.i51
  tail call void @bucle_pool_free(ptr %hdr.i48)
  br label %bucle_arc_release.exit63

bucle_arc_release.exit63:                         ; preds = %bucle_arc_release.exit47, %skip_dtor.i54
  br i1 %1, label %bucle_arc_release.exit79, label %do_release.i

do_release.i:                                     ; preds = %bucle_arc_release.exit63
  %hdr.i64 = getelementptr i8, ptr %.fca.3.0.extract, i64 -16
  %rc.i65 = load i64, ptr %hdr.i64, align 4
  %rc1.i66 = add i64 %rc.i65, -1
  store i64 %rc1.i66, ptr %hdr.i64, align 4
  %58 = icmp eq i64 %rc1.i66, 0
  br i1 %58, label %do_free.i67, label %bucle_arc_release.exit79

do_free.i67:                                      ; preds = %do_release.i
  %tidp.i68 = getelementptr i8, ptr %.fca.3.0.extract, i64 -8
  %tid.i69 = load i32, ptr %tidp.i68, align 4
  %59 = add i32 %tid.i69, -1
  %60 = icmp ult i32 %59, 63
  br i1 %60, label %lookup_desc.i71, label %skip_dtor.i70

lookup_desc.i71:                                  ; preds = %do_free.i67
  %idx.i72 = zext nneg i32 %tid.i69 to i64
  %slot.i73 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i72
  %desc.i74 = load ptr, ptr %slot.i73, align 8
  %61 = icmp eq ptr %desc.i74, null
  br i1 %61, label %skip_dtor.i70, label %read_dtor.i75

read_dtor.i75:                                    ; preds = %lookup_desc.i71
  %dtorp.i76 = getelementptr inbounds nuw i8, ptr %desc.i74, i64 16
  %dtor.i77 = load ptr, ptr %dtorp.i76, align 8
  %62 = icmp eq ptr %dtor.i77, null
  br i1 %62, label %skip_dtor.i70, label %call_dtor.i78

call_dtor.i78:                                    ; preds = %read_dtor.i75
  tail call void %dtor.i77(ptr nonnull %.fca.3.0.extract)
  br label %skip_dtor.i70

skip_dtor.i70:                                    ; preds = %call_dtor.i78, %read_dtor.i75, %lookup_desc.i71, %do_free.i67
  tail call void @bucle_pool_free(ptr %hdr.i64)
  br label %bucle_arc_release.exit79

bucle_arc_release.exit79:                         ; preds = %bucle_arc_release.exit63, %do_release.i, %skip_dtor.i70
  br i1 %3, label %bucle_arc_release.exit96, label %do_release.i80

do_release.i80:                                   ; preds = %bucle_arc_release.exit79
  %hdr.i81 = getelementptr i8, ptr %.fca.3.1.extract, i64 -16
  %rc.i82 = load i64, ptr %hdr.i81, align 4
  %rc1.i83 = add i64 %rc.i82, -1
  store i64 %rc1.i83, ptr %hdr.i81, align 4
  %63 = icmp eq i64 %rc1.i83, 0
  br i1 %63, label %do_free.i84, label %bucle_arc_release.exit96

do_free.i84:                                      ; preds = %do_release.i80
  %tidp.i85 = getelementptr i8, ptr %.fca.3.1.extract, i64 -8
  %tid.i86 = load i32, ptr %tidp.i85, align 4
  %64 = add i32 %tid.i86, -1
  %65 = icmp ult i32 %64, 63
  br i1 %65, label %lookup_desc.i88, label %skip_dtor.i87

lookup_desc.i88:                                  ; preds = %do_free.i84
  %idx.i89 = zext nneg i32 %tid.i86 to i64
  %slot.i90 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i89
  %desc.i91 = load ptr, ptr %slot.i90, align 8
  %66 = icmp eq ptr %desc.i91, null
  br i1 %66, label %skip_dtor.i87, label %read_dtor.i92

read_dtor.i92:                                    ; preds = %lookup_desc.i88
  %dtorp.i93 = getelementptr inbounds nuw i8, ptr %desc.i91, i64 16
  %dtor.i94 = load ptr, ptr %dtorp.i93, align 8
  %67 = icmp eq ptr %dtor.i94, null
  br i1 %67, label %skip_dtor.i87, label %call_dtor.i95

call_dtor.i95:                                    ; preds = %read_dtor.i92
  tail call void %dtor.i94(ptr nonnull %.fca.3.1.extract)
  br label %skip_dtor.i87

skip_dtor.i87:                                    ; preds = %call_dtor.i95, %read_dtor.i92, %lookup_desc.i88, %do_free.i84
  tail call void @bucle_pool_free(ptr %hdr.i81)
  br label %bucle_arc_release.exit96

bucle_arc_release.exit96:                         ; preds = %bucle_arc_release.exit79, %do_release.i80, %skip_dtor.i87
  ret void
}

; Function Attrs: nofree nounwind uwtable
define void @write_i64(i64 %0) local_unnamed_addr #1 {
entry:
  %1 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %0)
  ret void
}

; Function Attrs: nofree nounwind uwtable
define void @write_bool(i1 %0) local_unnamed_addr #1 {
entry:
  %1 = select i1 %0, ptr @.str.true, ptr @.str.false
  %2 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.str.4.18, ptr nonnull %1)
  ret void
}

; Function Attrs: nofree nounwind uwtable
define void @write_newline() local_unnamed_addr #1 {
entry:
  %putchar = tail call i32 @putchar(i32 10)
  ret void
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
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #2

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define ptr @bucle_arc_retain(ptr returned captures(address_is_null, ret: address, provenance) %0) local_unnamed_addr #3 {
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

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #4

; Function Attrs: mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite)
declare void @free(ptr allocptr noundef captures(none)) local_unnamed_addr #5

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #6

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
attributes #2 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #3 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable }
attributes #4 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" }
attributes #5 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" }
attributes #6 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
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
