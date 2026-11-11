; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@__bucle.src.1.s = local_unnamed_addr global ptr null
@__bucle.src.1.h = local_unnamed_addr global { ptr, [2 x ptr], ptr } zeroinitializer
@__bucle.src.1.q = local_unnamed_addr global ptr null
@__bucle.src.3.arr = local_unnamed_addr global [2 x ptr] zeroinitializer
@.str.lit.104 = private unnamed_addr constant [4 x i8] c"abc\00", align 1
@.str.lit.109 = private unnamed_addr constant [7 x i8] c"record\00", align 1
@.str.lit.115 = private unnamed_addr constant [4 x i8] c"one\00", align 1
@.str.lit.127 = private unnamed_addr constant [4 x i8] c"two\00", align 1
@.str.lit.145 = private unnamed_addr constant [4 x i8] c"ptr\00", align 1
@.str.lit.194 = private unnamed_addr constant [4 x i8] c"new\00", align 1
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
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(3) %8, ptr noundef nonnull align 1 dereferenceable(3) @.str.lit.104, i64 3, i1 false)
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
  %hdr.i8 = getelementptr i8, ptr %12, i64 -16
  %rc.i9 = load i64, ptr %hdr.i8, align 4
  %rc1.i = add i64 %rc.i9, -1
  store i64 %rc1.i, ptr %hdr.i8, align 4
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
  tail call void @bucle_pool_free(ptr %hdr.i8)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %pascal_strings_init.exit, %do_release.i, %skip_dtor.i
  store ptr %6, ptr @__bucle.src.1.s, align 8
  %rc.i12 = load i64, ptr %hdr.i, align 4
  %rc1.i13 = add i64 %rc.i12, -1
  store i64 %rc1.i13, ptr %hdr.i, align 4
  %19 = icmp eq i64 %rc1.i13, 0
  br i1 %19, label %do_free.i14, label %bucle_arc_release.exit26

do_free.i14:                                      ; preds = %bucle_arc_release.exit
  %tidp.i15 = getelementptr i8, ptr %6, i64 -8
  %tid.i16 = load i32, ptr %tidp.i15, align 4
  %20 = add i32 %tid.i16, -1
  %21 = icmp ult i32 %20, 63
  br i1 %21, label %lookup_desc.i18, label %skip_dtor.i17

lookup_desc.i18:                                  ; preds = %do_free.i14
  %idx.i19 = zext nneg i32 %tid.i16 to i64
  %slot.i20 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i19
  %desc.i21 = load ptr, ptr %slot.i20, align 8
  %22 = icmp eq ptr %desc.i21, null
  br i1 %22, label %skip_dtor.i17, label %read_dtor.i22

read_dtor.i22:                                    ; preds = %lookup_desc.i18
  %dtorp.i23 = getelementptr inbounds nuw i8, ptr %desc.i21, i64 16
  %dtor.i24 = load ptr, ptr %dtorp.i23, align 8
  %23 = icmp eq ptr %dtor.i24, null
  br i1 %23, label %skip_dtor.i17, label %call_dtor.i25

call_dtor.i25:                                    ; preds = %read_dtor.i22
  tail call void %dtor.i24(ptr nonnull %6)
  br label %skip_dtor.i17

skip_dtor.i17:                                    ; preds = %call_dtor.i25, %read_dtor.i22, %lookup_desc.i18, %do_free.i14
  tail call void @bucle_pool_free(ptr %hdr.i)
  br label %bucle_arc_release.exit26

bucle_arc_release.exit26:                         ; preds = %bucle_arc_release.exit, %skip_dtor.i17
  %24 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 6)
  %25 = getelementptr inbounds nuw i8, ptr %24, i64 16
  %26 = load ptr, ptr %25, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(6) %26, ptr noundef nonnull align 1 dereferenceable(6) @.str.lit.109, i64 6, i1 false)
  %27 = load ptr, ptr %25, align 8, !tbaa !18
  %28 = getelementptr inbounds nuw i8, ptr %27, i64 6
  store i8 0, ptr %28, align 1, !tbaa !23
  store i64 6, ptr %24, align 8, !tbaa !24
  %hdr.i27 = getelementptr i8, ptr %24, i64 -16
  %rc.i28 = load i64, ptr %hdr.i27, align 8
  %29 = add i64 %rc.i28, 1
  store i64 %29, ptr %hdr.i27, align 8
  %30 = load ptr, ptr @__bucle.src.1.h, align 16
  %31 = icmp eq ptr %30, null
  br i1 %31, label %bucle_arc_release.exit45, label %do_release.i29

do_release.i29:                                   ; preds = %bucle_arc_release.exit26
  %hdr.i30 = getelementptr i8, ptr %30, i64 -16
  %rc.i31 = load i64, ptr %hdr.i30, align 4
  %rc1.i32 = add i64 %rc.i31, -1
  store i64 %rc1.i32, ptr %hdr.i30, align 4
  %32 = icmp eq i64 %rc1.i32, 0
  br i1 %32, label %do_free.i33, label %bucle_arc_release.exit45

do_free.i33:                                      ; preds = %do_release.i29
  %tidp.i34 = getelementptr i8, ptr %30, i64 -8
  %tid.i35 = load i32, ptr %tidp.i34, align 4
  %33 = add i32 %tid.i35, -1
  %34 = icmp ult i32 %33, 63
  br i1 %34, label %lookup_desc.i37, label %skip_dtor.i36

lookup_desc.i37:                                  ; preds = %do_free.i33
  %idx.i38 = zext nneg i32 %tid.i35 to i64
  %slot.i39 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i38
  %desc.i40 = load ptr, ptr %slot.i39, align 8
  %35 = icmp eq ptr %desc.i40, null
  br i1 %35, label %skip_dtor.i36, label %read_dtor.i41

read_dtor.i41:                                    ; preds = %lookup_desc.i37
  %dtorp.i42 = getelementptr inbounds nuw i8, ptr %desc.i40, i64 16
  %dtor.i43 = load ptr, ptr %dtorp.i42, align 8
  %36 = icmp eq ptr %dtor.i43, null
  br i1 %36, label %skip_dtor.i36, label %call_dtor.i44

call_dtor.i44:                                    ; preds = %read_dtor.i41
  tail call void %dtor.i43(ptr nonnull %30)
  br label %skip_dtor.i36

skip_dtor.i36:                                    ; preds = %call_dtor.i44, %read_dtor.i41, %lookup_desc.i37, %do_free.i33
  tail call void @bucle_pool_free(ptr %hdr.i30)
  br label %bucle_arc_release.exit45

bucle_arc_release.exit45:                         ; preds = %bucle_arc_release.exit26, %do_release.i29, %skip_dtor.i36
  store ptr %24, ptr @__bucle.src.1.h, align 16
  %rc.i48 = load i64, ptr %hdr.i27, align 4
  %rc1.i49 = add i64 %rc.i48, -1
  store i64 %rc1.i49, ptr %hdr.i27, align 4
  %37 = icmp eq i64 %rc1.i49, 0
  br i1 %37, label %do_free.i50, label %bucle_arc_release.exit62

do_free.i50:                                      ; preds = %bucle_arc_release.exit45
  %tidp.i51 = getelementptr i8, ptr %24, i64 -8
  %tid.i52 = load i32, ptr %tidp.i51, align 4
  %38 = add i32 %tid.i52, -1
  %39 = icmp ult i32 %38, 63
  br i1 %39, label %lookup_desc.i54, label %skip_dtor.i53

lookup_desc.i54:                                  ; preds = %do_free.i50
  %idx.i55 = zext nneg i32 %tid.i52 to i64
  %slot.i56 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i55
  %desc.i57 = load ptr, ptr %slot.i56, align 8
  %40 = icmp eq ptr %desc.i57, null
  br i1 %40, label %skip_dtor.i53, label %read_dtor.i58

read_dtor.i58:                                    ; preds = %lookup_desc.i54
  %dtorp.i59 = getelementptr inbounds nuw i8, ptr %desc.i57, i64 16
  %dtor.i60 = load ptr, ptr %dtorp.i59, align 8
  %41 = icmp eq ptr %dtor.i60, null
  br i1 %41, label %skip_dtor.i53, label %call_dtor.i61

call_dtor.i61:                                    ; preds = %read_dtor.i58
  tail call void %dtor.i60(ptr nonnull %24)
  br label %skip_dtor.i53

skip_dtor.i53:                                    ; preds = %call_dtor.i61, %read_dtor.i58, %lookup_desc.i54, %do_free.i50
  tail call void @bucle_pool_free(ptr %hdr.i27)
  br label %bucle_arc_release.exit62

bucle_arc_release.exit62:                         ; preds = %bucle_arc_release.exit45, %skip_dtor.i53
  %42 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 3)
  %43 = getelementptr inbounds nuw i8, ptr %42, i64 16
  %44 = load ptr, ptr %43, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(3) %44, ptr noundef nonnull align 1 dereferenceable(3) @.str.lit.115, i64 3, i1 false)
  %45 = load ptr, ptr %43, align 8, !tbaa !18
  %46 = getelementptr inbounds nuw i8, ptr %45, i64 3
  store i8 0, ptr %46, align 1, !tbaa !23
  store i64 3, ptr %42, align 8, !tbaa !24
  %hdr.i63 = getelementptr i8, ptr %42, i64 -16
  %rc.i64 = load i64, ptr %hdr.i63, align 8
  %47 = add i64 %rc.i64, 1
  store i64 %47, ptr %hdr.i63, align 8
  %48 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.h, i64 8), align 8
  %49 = icmp eq ptr %48, null
  br i1 %49, label %bucle_arc_release.exit81, label %do_release.i65

do_release.i65:                                   ; preds = %bucle_arc_release.exit62
  %hdr.i66 = getelementptr i8, ptr %48, i64 -16
  %rc.i67 = load i64, ptr %hdr.i66, align 4
  %rc1.i68 = add i64 %rc.i67, -1
  store i64 %rc1.i68, ptr %hdr.i66, align 4
  %50 = icmp eq i64 %rc1.i68, 0
  br i1 %50, label %do_free.i69, label %bucle_arc_release.exit81

do_free.i69:                                      ; preds = %do_release.i65
  %tidp.i70 = getelementptr i8, ptr %48, i64 -8
  %tid.i71 = load i32, ptr %tidp.i70, align 4
  %51 = add i32 %tid.i71, -1
  %52 = icmp ult i32 %51, 63
  br i1 %52, label %lookup_desc.i73, label %skip_dtor.i72

lookup_desc.i73:                                  ; preds = %do_free.i69
  %idx.i74 = zext nneg i32 %tid.i71 to i64
  %slot.i75 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i74
  %desc.i76 = load ptr, ptr %slot.i75, align 8
  %53 = icmp eq ptr %desc.i76, null
  br i1 %53, label %skip_dtor.i72, label %read_dtor.i77

read_dtor.i77:                                    ; preds = %lookup_desc.i73
  %dtorp.i78 = getelementptr inbounds nuw i8, ptr %desc.i76, i64 16
  %dtor.i79 = load ptr, ptr %dtorp.i78, align 8
  %54 = icmp eq ptr %dtor.i79, null
  br i1 %54, label %skip_dtor.i72, label %call_dtor.i80

call_dtor.i80:                                    ; preds = %read_dtor.i77
  tail call void %dtor.i79(ptr nonnull %48)
  br label %skip_dtor.i72

skip_dtor.i72:                                    ; preds = %call_dtor.i80, %read_dtor.i77, %lookup_desc.i73, %do_free.i69
  tail call void @bucle_pool_free(ptr %hdr.i66)
  br label %bucle_arc_release.exit81

bucle_arc_release.exit81:                         ; preds = %bucle_arc_release.exit62, %do_release.i65, %skip_dtor.i72
  store ptr %42, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.h, i64 8), align 8
  %rc.i84 = load i64, ptr %hdr.i63, align 4
  %rc1.i85 = add i64 %rc.i84, -1
  store i64 %rc1.i85, ptr %hdr.i63, align 4
  %55 = icmp eq i64 %rc1.i85, 0
  br i1 %55, label %do_free.i86, label %bucle_arc_release.exit98

do_free.i86:                                      ; preds = %bucle_arc_release.exit81
  %tidp.i87 = getelementptr i8, ptr %42, i64 -8
  %tid.i88 = load i32, ptr %tidp.i87, align 4
  %56 = add i32 %tid.i88, -1
  %57 = icmp ult i32 %56, 63
  br i1 %57, label %lookup_desc.i90, label %skip_dtor.i89

lookup_desc.i90:                                  ; preds = %do_free.i86
  %idx.i91 = zext nneg i32 %tid.i88 to i64
  %slot.i92 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i91
  %desc.i93 = load ptr, ptr %slot.i92, align 8
  %58 = icmp eq ptr %desc.i93, null
  br i1 %58, label %skip_dtor.i89, label %read_dtor.i94

read_dtor.i94:                                    ; preds = %lookup_desc.i90
  %dtorp.i95 = getelementptr inbounds nuw i8, ptr %desc.i93, i64 16
  %dtor.i96 = load ptr, ptr %dtorp.i95, align 8
  %59 = icmp eq ptr %dtor.i96, null
  br i1 %59, label %skip_dtor.i89, label %call_dtor.i97

call_dtor.i97:                                    ; preds = %read_dtor.i94
  tail call void %dtor.i96(ptr nonnull %42)
  br label %skip_dtor.i89

skip_dtor.i89:                                    ; preds = %call_dtor.i97, %read_dtor.i94, %lookup_desc.i90, %do_free.i86
  tail call void @bucle_pool_free(ptr %hdr.i63)
  br label %bucle_arc_release.exit98

bucle_arc_release.exit98:                         ; preds = %bucle_arc_release.exit81, %skip_dtor.i89
  %60 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 3)
  %61 = getelementptr inbounds nuw i8, ptr %60, i64 16
  %62 = load ptr, ptr %61, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(3) %62, ptr noundef nonnull align 1 dereferenceable(3) @.str.lit.127, i64 3, i1 false)
  %63 = load ptr, ptr %61, align 8, !tbaa !18
  %64 = getelementptr inbounds nuw i8, ptr %63, i64 3
  store i8 0, ptr %64, align 1, !tbaa !23
  store i64 3, ptr %60, align 8, !tbaa !24
  %hdr.i99 = getelementptr i8, ptr %60, i64 -16
  %rc.i100 = load i64, ptr %hdr.i99, align 8
  %65 = add i64 %rc.i100, 1
  store i64 %65, ptr %hdr.i99, align 8
  %66 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.h, i64 16), align 16
  %67 = icmp eq ptr %66, null
  br i1 %67, label %bucle_arc_release.exit117, label %do_release.i101

do_release.i101:                                  ; preds = %bucle_arc_release.exit98
  %hdr.i102 = getelementptr i8, ptr %66, i64 -16
  %rc.i103 = load i64, ptr %hdr.i102, align 4
  %rc1.i104 = add i64 %rc.i103, -1
  store i64 %rc1.i104, ptr %hdr.i102, align 4
  %68 = icmp eq i64 %rc1.i104, 0
  br i1 %68, label %do_free.i105, label %bucle_arc_release.exit117

do_free.i105:                                     ; preds = %do_release.i101
  %tidp.i106 = getelementptr i8, ptr %66, i64 -8
  %tid.i107 = load i32, ptr %tidp.i106, align 4
  %69 = add i32 %tid.i107, -1
  %70 = icmp ult i32 %69, 63
  br i1 %70, label %lookup_desc.i109, label %skip_dtor.i108

lookup_desc.i109:                                 ; preds = %do_free.i105
  %idx.i110 = zext nneg i32 %tid.i107 to i64
  %slot.i111 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i110
  %desc.i112 = load ptr, ptr %slot.i111, align 8
  %71 = icmp eq ptr %desc.i112, null
  br i1 %71, label %skip_dtor.i108, label %read_dtor.i113

read_dtor.i113:                                   ; preds = %lookup_desc.i109
  %dtorp.i114 = getelementptr inbounds nuw i8, ptr %desc.i112, i64 16
  %dtor.i115 = load ptr, ptr %dtorp.i114, align 8
  %72 = icmp eq ptr %dtor.i115, null
  br i1 %72, label %skip_dtor.i108, label %call_dtor.i116

call_dtor.i116:                                   ; preds = %read_dtor.i113
  tail call void %dtor.i115(ptr nonnull %66)
  br label %skip_dtor.i108

skip_dtor.i108:                                   ; preds = %call_dtor.i116, %read_dtor.i113, %lookup_desc.i109, %do_free.i105
  tail call void @bucle_pool_free(ptr %hdr.i102)
  br label %bucle_arc_release.exit117

bucle_arc_release.exit117:                        ; preds = %bucle_arc_release.exit98, %do_release.i101, %skip_dtor.i108
  store ptr %60, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.h, i64 16), align 16
  %rc.i120 = load i64, ptr %hdr.i99, align 4
  %rc1.i121 = add i64 %rc.i120, -1
  store i64 %rc1.i121, ptr %hdr.i99, align 4
  %73 = icmp eq i64 %rc1.i121, 0
  br i1 %73, label %do_free.i122, label %bucle_arc_release.exit134

do_free.i122:                                     ; preds = %bucle_arc_release.exit117
  %tidp.i123 = getelementptr i8, ptr %60, i64 -8
  %tid.i124 = load i32, ptr %tidp.i123, align 4
  %74 = add i32 %tid.i124, -1
  %75 = icmp ult i32 %74, 63
  br i1 %75, label %lookup_desc.i126, label %skip_dtor.i125

lookup_desc.i126:                                 ; preds = %do_free.i122
  %idx.i127 = zext nneg i32 %tid.i124 to i64
  %slot.i128 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i127
  %desc.i129 = load ptr, ptr %slot.i128, align 8
  %76 = icmp eq ptr %desc.i129, null
  br i1 %76, label %skip_dtor.i125, label %read_dtor.i130

read_dtor.i130:                                   ; preds = %lookup_desc.i126
  %dtorp.i131 = getelementptr inbounds nuw i8, ptr %desc.i129, i64 16
  %dtor.i132 = load ptr, ptr %dtorp.i131, align 8
  %77 = icmp eq ptr %dtor.i132, null
  br i1 %77, label %skip_dtor.i125, label %call_dtor.i133

call_dtor.i133:                                   ; preds = %read_dtor.i130
  tail call void %dtor.i132(ptr nonnull %60)
  br label %skip_dtor.i125

skip_dtor.i125:                                   ; preds = %call_dtor.i133, %read_dtor.i130, %lookup_desc.i126, %do_free.i122
  tail call void @bucle_pool_free(ptr %hdr.i99)
  br label %bucle_arc_release.exit134

bucle_arc_release.exit134:                        ; preds = %bucle_arc_release.exit117, %skip_dtor.i125
  %78 = tail call dereferenceable_or_null(8) ptr @bucle_pool_malloc(i64 8)
  %79 = icmp eq ptr %78, null
  br i1 %79, label %oom.err0, label %oom.ok1

oom.err0:                                         ; preds = %bucle_arc_release.exit134
  tail call void @bucle_rt_out_of_memory(ptr nonnull @.str.lit.194)
  unreachable

oom.ok1:                                          ; preds = %bucle_arc_release.exit134
  store ptr null, ptr %78, align 8
  store ptr %78, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.h, i64 24), align 8
  %80 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 3)
  %81 = getelementptr inbounds nuw i8, ptr %80, i64 16
  %82 = load ptr, ptr %81, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(3) %82, ptr noundef nonnull align 1 dereferenceable(3) @.str.lit.145, i64 3, i1 false)
  %83 = load ptr, ptr %81, align 8, !tbaa !18
  %84 = getelementptr inbounds nuw i8, ptr %83, i64 3
  store i8 0, ptr %84, align 1, !tbaa !23
  store i64 3, ptr %80, align 8, !tbaa !24
  %85 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.h, i64 24), align 8
  %hdr.i135 = getelementptr i8, ptr %80, i64 -16
  %rc.i136 = load i64, ptr %hdr.i135, align 8
  %86 = add i64 %rc.i136, 1
  store i64 %86, ptr %hdr.i135, align 8
  %87 = load ptr, ptr %85, align 8
  %88 = icmp eq ptr %87, null
  br i1 %88, label %bucle_arc_release.exit153, label %do_release.i137

do_release.i137:                                  ; preds = %oom.ok1
  %hdr.i138 = getelementptr i8, ptr %87, i64 -16
  %rc.i139 = load i64, ptr %hdr.i138, align 4
  %rc1.i140 = add i64 %rc.i139, -1
  store i64 %rc1.i140, ptr %hdr.i138, align 4
  %89 = icmp eq i64 %rc1.i140, 0
  br i1 %89, label %do_free.i141, label %bucle_arc_release.exit153

do_free.i141:                                     ; preds = %do_release.i137
  %tidp.i142 = getelementptr i8, ptr %87, i64 -8
  %tid.i143 = load i32, ptr %tidp.i142, align 4
  %90 = add i32 %tid.i143, -1
  %91 = icmp ult i32 %90, 63
  br i1 %91, label %lookup_desc.i145, label %skip_dtor.i144

lookup_desc.i145:                                 ; preds = %do_free.i141
  %idx.i146 = zext nneg i32 %tid.i143 to i64
  %slot.i147 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i146
  %desc.i148 = load ptr, ptr %slot.i147, align 8
  %92 = icmp eq ptr %desc.i148, null
  br i1 %92, label %skip_dtor.i144, label %read_dtor.i149

read_dtor.i149:                                   ; preds = %lookup_desc.i145
  %dtorp.i150 = getelementptr inbounds nuw i8, ptr %desc.i148, i64 16
  %dtor.i151 = load ptr, ptr %dtorp.i150, align 8
  %93 = icmp eq ptr %dtor.i151, null
  br i1 %93, label %skip_dtor.i144, label %call_dtor.i152

call_dtor.i152:                                   ; preds = %read_dtor.i149
  tail call void %dtor.i151(ptr nonnull %87)
  br label %skip_dtor.i144

skip_dtor.i144:                                   ; preds = %call_dtor.i152, %read_dtor.i149, %lookup_desc.i145, %do_free.i141
  tail call void @bucle_pool_free(ptr %hdr.i138)
  br label %bucle_arc_release.exit153

bucle_arc_release.exit153:                        ; preds = %oom.ok1, %do_release.i137, %skip_dtor.i144
  store ptr %80, ptr %85, align 8
  %rc.i156 = load i64, ptr %hdr.i135, align 4
  %rc1.i157 = add i64 %rc.i156, -1
  store i64 %rc1.i157, ptr %hdr.i135, align 4
  %94 = icmp eq i64 %rc1.i157, 0
  br i1 %94, label %do_free.i158, label %bucle_arc_release.exit170

do_free.i158:                                     ; preds = %bucle_arc_release.exit153
  %tidp.i159 = getelementptr i8, ptr %80, i64 -8
  %tid.i160 = load i32, ptr %tidp.i159, align 4
  %95 = add i32 %tid.i160, -1
  %96 = icmp ult i32 %95, 63
  br i1 %96, label %lookup_desc.i162, label %skip_dtor.i161

lookup_desc.i162:                                 ; preds = %do_free.i158
  %idx.i163 = zext nneg i32 %tid.i160 to i64
  %slot.i164 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i163
  %desc.i165 = load ptr, ptr %slot.i164, align 8
  %97 = icmp eq ptr %desc.i165, null
  br i1 %97, label %skip_dtor.i161, label %read_dtor.i166

read_dtor.i166:                                   ; preds = %lookup_desc.i162
  %dtorp.i167 = getelementptr inbounds nuw i8, ptr %desc.i165, i64 16
  %dtor.i168 = load ptr, ptr %dtorp.i167, align 8
  %98 = icmp eq ptr %dtor.i168, null
  br i1 %98, label %skip_dtor.i161, label %call_dtor.i169

call_dtor.i169:                                   ; preds = %read_dtor.i166
  tail call void %dtor.i168(ptr nonnull %80)
  br label %skip_dtor.i161

skip_dtor.i161:                                   ; preds = %call_dtor.i169, %read_dtor.i166, %lookup_desc.i162, %do_free.i158
  tail call void @bucle_pool_free(ptr %hdr.i135)
  br label %bucle_arc_release.exit170

bucle_arc_release.exit170:                        ; preds = %bucle_arc_release.exit153, %skip_dtor.i161
  %99 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %100 = getelementptr inbounds nuw i8, ptr %99, i64 16
  %101 = load ptr, ptr %100, align 8, !tbaa !18
  store i8 120, ptr %101, align 1
  %102 = load ptr, ptr %100, align 8, !tbaa !18
  %103 = getelementptr inbounds nuw i8, ptr %102, i64 1
  store i8 0, ptr %103, align 1, !tbaa !23
  store i64 1, ptr %99, align 8, !tbaa !24
  %hdr.i171 = getelementptr i8, ptr %99, i64 -16
  %rc.i172 = load i64, ptr %hdr.i171, align 8
  %104 = add i64 %rc.i172, 1
  store i64 %104, ptr %hdr.i171, align 8
  %105 = load ptr, ptr @__bucle.src.3.arr, align 8
  %106 = icmp eq ptr %105, null
  br i1 %106, label %bucle_arc_release.exit189, label %do_release.i173

do_release.i173:                                  ; preds = %bucle_arc_release.exit170
  %hdr.i174 = getelementptr i8, ptr %105, i64 -16
  %rc.i175 = load i64, ptr %hdr.i174, align 4
  %rc1.i176 = add i64 %rc.i175, -1
  store i64 %rc1.i176, ptr %hdr.i174, align 4
  %107 = icmp eq i64 %rc1.i176, 0
  br i1 %107, label %do_free.i177, label %bucle_arc_release.exit189

do_free.i177:                                     ; preds = %do_release.i173
  %tidp.i178 = getelementptr i8, ptr %105, i64 -8
  %tid.i179 = load i32, ptr %tidp.i178, align 4
  %108 = add i32 %tid.i179, -1
  %109 = icmp ult i32 %108, 63
  br i1 %109, label %lookup_desc.i181, label %skip_dtor.i180

lookup_desc.i181:                                 ; preds = %do_free.i177
  %idx.i182 = zext nneg i32 %tid.i179 to i64
  %slot.i183 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i182
  %desc.i184 = load ptr, ptr %slot.i183, align 8
  %110 = icmp eq ptr %desc.i184, null
  br i1 %110, label %skip_dtor.i180, label %read_dtor.i185

read_dtor.i185:                                   ; preds = %lookup_desc.i181
  %dtorp.i186 = getelementptr inbounds nuw i8, ptr %desc.i184, i64 16
  %dtor.i187 = load ptr, ptr %dtorp.i186, align 8
  %111 = icmp eq ptr %dtor.i187, null
  br i1 %111, label %skip_dtor.i180, label %call_dtor.i188

call_dtor.i188:                                   ; preds = %read_dtor.i185
  tail call void %dtor.i187(ptr nonnull %105)
  br label %skip_dtor.i180

skip_dtor.i180:                                   ; preds = %call_dtor.i188, %read_dtor.i185, %lookup_desc.i181, %do_free.i177
  tail call void @bucle_pool_free(ptr %hdr.i174)
  br label %bucle_arc_release.exit189

bucle_arc_release.exit189:                        ; preds = %bucle_arc_release.exit170, %do_release.i173, %skip_dtor.i180
  store ptr %99, ptr @__bucle.src.3.arr, align 8
  %rc.i192 = load i64, ptr %hdr.i171, align 4
  %rc1.i193 = add i64 %rc.i192, -1
  store i64 %rc1.i193, ptr %hdr.i171, align 4
  %112 = icmp eq i64 %rc1.i193, 0
  br i1 %112, label %do_free.i194, label %bucle_arc_release.exit206

do_free.i194:                                     ; preds = %bucle_arc_release.exit189
  %tidp.i195 = getelementptr i8, ptr %99, i64 -8
  %tid.i196 = load i32, ptr %tidp.i195, align 4
  %113 = add i32 %tid.i196, -1
  %114 = icmp ult i32 %113, 63
  br i1 %114, label %lookup_desc.i198, label %skip_dtor.i197

lookup_desc.i198:                                 ; preds = %do_free.i194
  %idx.i199 = zext nneg i32 %tid.i196 to i64
  %slot.i200 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i199
  %desc.i201 = load ptr, ptr %slot.i200, align 8
  %115 = icmp eq ptr %desc.i201, null
  br i1 %115, label %skip_dtor.i197, label %read_dtor.i202

read_dtor.i202:                                   ; preds = %lookup_desc.i198
  %dtorp.i203 = getelementptr inbounds nuw i8, ptr %desc.i201, i64 16
  %dtor.i204 = load ptr, ptr %dtorp.i203, align 8
  %116 = icmp eq ptr %dtor.i204, null
  br i1 %116, label %skip_dtor.i197, label %call_dtor.i205

call_dtor.i205:                                   ; preds = %read_dtor.i202
  tail call void %dtor.i204(ptr nonnull %99)
  br label %skip_dtor.i197

skip_dtor.i197:                                   ; preds = %call_dtor.i205, %read_dtor.i202, %lookup_desc.i198, %do_free.i194
  tail call void @bucle_pool_free(ptr %hdr.i171)
  br label %bucle_arc_release.exit206

bucle_arc_release.exit206:                        ; preds = %bucle_arc_release.exit189, %skip_dtor.i197
  %117 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 2)
  %118 = getelementptr inbounds nuw i8, ptr %117, i64 16
  %119 = load ptr, ptr %118, align 8, !tbaa !18
  store i16 31353, ptr %119, align 1
  %120 = load ptr, ptr %118, align 8, !tbaa !18
  %121 = getelementptr inbounds nuw i8, ptr %120, i64 2
  store i8 0, ptr %121, align 1, !tbaa !23
  store i64 2, ptr %117, align 8, !tbaa !24
  %hdr.i207 = getelementptr i8, ptr %117, i64 -16
  %rc.i208 = load i64, ptr %hdr.i207, align 8
  %122 = add i64 %rc.i208, 1
  store i64 %122, ptr %hdr.i207, align 8
  %123 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.3.arr, i64 8), align 8
  %124 = icmp eq ptr %123, null
  br i1 %124, label %bucle_arc_release.exit225, label %do_release.i209

do_release.i209:                                  ; preds = %bucle_arc_release.exit206
  %hdr.i210 = getelementptr i8, ptr %123, i64 -16
  %rc.i211 = load i64, ptr %hdr.i210, align 4
  %rc1.i212 = add i64 %rc.i211, -1
  store i64 %rc1.i212, ptr %hdr.i210, align 4
  %125 = icmp eq i64 %rc1.i212, 0
  br i1 %125, label %do_free.i213, label %bucle_arc_release.exit225

do_free.i213:                                     ; preds = %do_release.i209
  %tidp.i214 = getelementptr i8, ptr %123, i64 -8
  %tid.i215 = load i32, ptr %tidp.i214, align 4
  %126 = add i32 %tid.i215, -1
  %127 = icmp ult i32 %126, 63
  br i1 %127, label %lookup_desc.i217, label %skip_dtor.i216

lookup_desc.i217:                                 ; preds = %do_free.i213
  %idx.i218 = zext nneg i32 %tid.i215 to i64
  %slot.i219 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i218
  %desc.i220 = load ptr, ptr %slot.i219, align 8
  %128 = icmp eq ptr %desc.i220, null
  br i1 %128, label %skip_dtor.i216, label %read_dtor.i221

read_dtor.i221:                                   ; preds = %lookup_desc.i217
  %dtorp.i222 = getelementptr inbounds nuw i8, ptr %desc.i220, i64 16
  %dtor.i223 = load ptr, ptr %dtorp.i222, align 8
  %129 = icmp eq ptr %dtor.i223, null
  br i1 %129, label %skip_dtor.i216, label %call_dtor.i224

call_dtor.i224:                                   ; preds = %read_dtor.i221
  tail call void %dtor.i223(ptr nonnull %123)
  br label %skip_dtor.i216

skip_dtor.i216:                                   ; preds = %call_dtor.i224, %read_dtor.i221, %lookup_desc.i217, %do_free.i213
  tail call void @bucle_pool_free(ptr %hdr.i210)
  br label %bucle_arc_release.exit225

bucle_arc_release.exit225:                        ; preds = %bucle_arc_release.exit206, %do_release.i209, %skip_dtor.i216
  store ptr %117, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.3.arr, i64 8), align 8
  %rc.i228 = load i64, ptr %hdr.i207, align 4
  %rc1.i229 = add i64 %rc.i228, -1
  store i64 %rc1.i229, ptr %hdr.i207, align 4
  %130 = icmp eq i64 %rc1.i229, 0
  br i1 %130, label %do_free.i230, label %bucle_arc_release.exit242

do_free.i230:                                     ; preds = %bucle_arc_release.exit225
  %tidp.i231 = getelementptr i8, ptr %117, i64 -8
  %tid.i232 = load i32, ptr %tidp.i231, align 4
  %131 = add i32 %tid.i232, -1
  %132 = icmp ult i32 %131, 63
  br i1 %132, label %lookup_desc.i234, label %skip_dtor.i233

lookup_desc.i234:                                 ; preds = %do_free.i230
  %idx.i235 = zext nneg i32 %tid.i232 to i64
  %slot.i236 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i235
  %desc.i237 = load ptr, ptr %slot.i236, align 8
  %133 = icmp eq ptr %desc.i237, null
  br i1 %133, label %skip_dtor.i233, label %read_dtor.i238

read_dtor.i238:                                   ; preds = %lookup_desc.i234
  %dtorp.i239 = getelementptr inbounds nuw i8, ptr %desc.i237, i64 16
  %dtor.i240 = load ptr, ptr %dtorp.i239, align 8
  %134 = icmp eq ptr %dtor.i240, null
  br i1 %134, label %skip_dtor.i233, label %call_dtor.i241

call_dtor.i241:                                   ; preds = %read_dtor.i238
  tail call void %dtor.i240(ptr nonnull %117)
  br label %skip_dtor.i233

skip_dtor.i233:                                   ; preds = %call_dtor.i241, %read_dtor.i238, %lookup_desc.i234, %do_free.i230
  tail call void @bucle_pool_free(ptr %hdr.i207)
  br label %bucle_arc_release.exit242

bucle_arc_release.exit242:                        ; preds = %bucle_arc_release.exit225, %skip_dtor.i233
  %135 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %136 = getelementptr inbounds nuw i8, ptr %135, i64 16
  %137 = load ptr, ptr %136, align 8, !tbaa !18
  store i8 49, ptr %137, align 1
  %138 = load ptr, ptr %136, align 8, !tbaa !18
  %139 = getelementptr inbounds nuw i8, ptr %138, i64 1
  store i8 0, ptr %139, align 1, !tbaa !23
  store i64 1, ptr %135, align 8, !tbaa !24
  %140 = load ptr, ptr @__bucle.src.1.s, align 8
  %141 = tail call ptr @pascal_string_ensure(ptr %140)
  %hdr.i.i = getelementptr i8, ptr %141, i64 -16
  %142 = load i64, ptr %hdr.i.i, align 4
  %143 = icmp eq i64 %142, 1
  br i1 %143, label %bucle_string_arc_unique.exit, label %do_release.i.i

do_release.i.i:                                   ; preds = %bucle_arc_release.exit242
  %144 = getelementptr inbounds nuw i8, ptr %141, i64 16
  %145 = load ptr, ptr %144, align 8, !tbaa !18
  %146 = load i64, ptr %141, align 8, !tbaa !24
  %147 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %146)
  %148 = getelementptr inbounds nuw i8, ptr %147, i64 16
  %149 = load ptr, ptr %148, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %149, ptr readonly align 1 %145, i64 %146, i1 false)
  %150 = load ptr, ptr %148, align 8, !tbaa !18
  %151 = getelementptr inbounds i8, ptr %150, i64 %146
  store i8 0, ptr %151, align 1, !tbaa !23
  store i64 %146, ptr %147, align 8, !tbaa !24
  %rc.i.i = load i64, ptr %hdr.i.i, align 8
  %rc1.i.i = add i64 %rc.i.i, -1
  store i64 %rc1.i.i, ptr %hdr.i.i, align 8
  %152 = icmp eq i64 %rc1.i.i, 0
  br i1 %152, label %do_free.i.i, label %bucle_string_arc_unique.exit

do_free.i.i:                                      ; preds = %do_release.i.i
  %tidp.i.i = getelementptr i8, ptr %141, i64 -8
  %tid.i.i = load i32, ptr %tidp.i.i, align 4
  %153 = add i32 %tid.i.i, -1
  %154 = icmp ult i32 %153, 63
  br i1 %154, label %lookup_desc.i.i, label %skip_dtor.i.i

lookup_desc.i.i:                                  ; preds = %do_free.i.i
  %idx.i.i243 = zext nneg i32 %tid.i.i to i64
  %slot.i.i244 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i243
  %desc.i.i = load ptr, ptr %slot.i.i244, align 8
  %155 = icmp eq ptr %desc.i.i, null
  br i1 %155, label %skip_dtor.i.i, label %read_dtor.i.i

read_dtor.i.i:                                    ; preds = %lookup_desc.i.i
  %dtorp.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i, i64 16
  %dtor.i.i = load ptr, ptr %dtorp.i.i, align 8
  %156 = icmp eq ptr %dtor.i.i, null
  br i1 %156, label %skip_dtor.i.i, label %call_dtor.i.i

call_dtor.i.i:                                    ; preds = %read_dtor.i.i
  tail call void %dtor.i.i(ptr nonnull %141) #29
  br label %skip_dtor.i.i

skip_dtor.i.i:                                    ; preds = %call_dtor.i.i, %read_dtor.i.i, %lookup_desc.i.i, %do_free.i.i
  tail call void @bucle_pool_free(ptr %hdr.i.i)
  br label %bucle_string_arc_unique.exit

bucle_string_arc_unique.exit:                     ; preds = %bucle_arc_release.exit242, %do_release.i.i, %skip_dtor.i.i
  %157 = phi ptr [ %147, %skip_dtor.i.i ], [ %141, %bucle_arc_release.exit242 ], [ %147, %do_release.i.i ]
  store ptr %157, ptr @__bucle.src.1.s, align 8
  tail call void @pascal_string_insert(ptr nonnull %135, ptr nonnull %157, i64 1)
  %hdr.i246 = getelementptr i8, ptr %135, i64 -16
  %rc.i247 = load i64, ptr %hdr.i246, align 4
  %rc1.i248 = add i64 %rc.i247, -1
  store i64 %rc1.i248, ptr %hdr.i246, align 4
  %158 = icmp eq i64 %rc1.i248, 0
  br i1 %158, label %do_free.i249, label %bucle_arc_release.exit261

do_free.i249:                                     ; preds = %bucle_string_arc_unique.exit
  %tidp.i250 = getelementptr i8, ptr %135, i64 -8
  %tid.i251 = load i32, ptr %tidp.i250, align 4
  %159 = add i32 %tid.i251, -1
  %160 = icmp ult i32 %159, 63
  br i1 %160, label %lookup_desc.i253, label %skip_dtor.i252

lookup_desc.i253:                                 ; preds = %do_free.i249
  %idx.i254 = zext nneg i32 %tid.i251 to i64
  %slot.i255 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i254
  %desc.i256 = load ptr, ptr %slot.i255, align 8
  %161 = icmp eq ptr %desc.i256, null
  br i1 %161, label %skip_dtor.i252, label %read_dtor.i257

read_dtor.i257:                                   ; preds = %lookup_desc.i253
  %dtorp.i258 = getelementptr inbounds nuw i8, ptr %desc.i256, i64 16
  %dtor.i259 = load ptr, ptr %dtorp.i258, align 8
  %162 = icmp eq ptr %dtor.i259, null
  br i1 %162, label %skip_dtor.i252, label %call_dtor.i260

call_dtor.i260:                                   ; preds = %read_dtor.i257
  tail call void %dtor.i259(ptr nonnull %135)
  br label %skip_dtor.i252

skip_dtor.i252:                                   ; preds = %call_dtor.i260, %read_dtor.i257, %lookup_desc.i253, %do_free.i249
  tail call void @bucle_pool_free(ptr %hdr.i246)
  br label %bucle_arc_release.exit261

bucle_arc_release.exit261:                        ; preds = %bucle_string_arc_unique.exit, %skip_dtor.i252
  %163 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.3.arr, i64 8), align 8
  %164 = icmp eq ptr %163, null
  br i1 %164, label %pascal_string_delete.exit, label %bucle_arc_refcount.exit.i

bucle_arc_refcount.exit.i:                        ; preds = %bucle_arc_release.exit261
  %hdr.i.i262 = getelementptr i8, ptr %163, i64 -16
  %165 = load i64, ptr %hdr.i.i262, align 4
  %166 = icmp eq i64 %165, 1
  br i1 %166, label %180, label %do_release.i.i263

do_release.i.i263:                                ; preds = %bucle_arc_refcount.exit.i
  %167 = getelementptr inbounds nuw i8, ptr %163, i64 16
  %168 = load ptr, ptr %167, align 8, !tbaa !18
  %169 = load i64, ptr %163, align 8, !tbaa !24
  %170 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %169)
  %171 = getelementptr inbounds nuw i8, ptr %170, i64 16
  %172 = load ptr, ptr %171, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %172, ptr readonly align 1 %168, i64 %169, i1 false)
  %173 = load ptr, ptr %171, align 8, !tbaa !18
  %174 = getelementptr inbounds i8, ptr %173, i64 %169
  store i8 0, ptr %174, align 1, !tbaa !23
  store i64 %169, ptr %170, align 8, !tbaa !24
  %rc.i.i264 = load i64, ptr %hdr.i.i262, align 8
  %rc1.i.i265 = add i64 %rc.i.i264, -1
  store i64 %rc1.i.i265, ptr %hdr.i.i262, align 8
  %175 = icmp eq i64 %rc1.i.i265, 0
  br i1 %175, label %do_free.i.i266, label %180

do_free.i.i266:                                   ; preds = %do_release.i.i263
  %tidp.i.i267 = getelementptr i8, ptr %163, i64 -8
  %tid.i.i268 = load i32, ptr %tidp.i.i267, align 4
  %176 = add i32 %tid.i.i268, -1
  %177 = icmp ult i32 %176, 63
  br i1 %177, label %lookup_desc.i.i270, label %skip_dtor.i.i269

lookup_desc.i.i270:                               ; preds = %do_free.i.i266
  %idx.i.i271 = zext nneg i32 %tid.i.i268 to i64
  %slot.i.i272 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i271
  %desc.i.i273 = load ptr, ptr %slot.i.i272, align 8
  %178 = icmp eq ptr %desc.i.i273, null
  br i1 %178, label %skip_dtor.i.i269, label %read_dtor.i.i274

read_dtor.i.i274:                                 ; preds = %lookup_desc.i.i270
  %dtorp.i.i275 = getelementptr inbounds nuw i8, ptr %desc.i.i273, i64 16
  %dtor.i.i276 = load ptr, ptr %dtorp.i.i275, align 8
  %179 = icmp eq ptr %dtor.i.i276, null
  br i1 %179, label %skip_dtor.i.i269, label %call_dtor.i.i277

call_dtor.i.i277:                                 ; preds = %read_dtor.i.i274
  tail call void %dtor.i.i276(ptr nonnull %163) #29
  br label %skip_dtor.i.i269

skip_dtor.i.i269:                                 ; preds = %call_dtor.i.i277, %read_dtor.i.i274, %lookup_desc.i.i270, %do_free.i.i266
  tail call void @bucle_pool_free(ptr %hdr.i.i262)
  br label %180

180:                                              ; preds = %bucle_arc_refcount.exit.i, %do_release.i.i263, %skip_dtor.i.i269
  %.ph = phi ptr [ %170, %skip_dtor.i.i269 ], [ %170, %do_release.i.i263 ], [ %163, %bucle_arc_refcount.exit.i ]
  store ptr %.ph, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.3.arr, i64 8), align 8
  %181 = load i64, ptr %.ph, align 8, !tbaa !24
  %182 = icmp slt i64 %181, 1
  br i1 %182, label %pascal_string_delete.exit, label %183

183:                                              ; preds = %180
  %184 = add nsw i64 %181, -1
  %185 = getelementptr inbounds nuw i8, ptr %.ph, i64 16
  %186 = load ptr, ptr %185, align 8, !tbaa !18
  %187 = getelementptr inbounds nuw i8, ptr %186, i64 1
  tail call void @llvm.memmove.p0.p0.i64(ptr align 1 %186, ptr nonnull align 1 %187, i64 %184, i1 false)
  %188 = load ptr, ptr %185, align 8, !tbaa !18
  %189 = getelementptr inbounds nuw i8, ptr %188, i64 %184
  store i8 0, ptr %189, align 1, !tbaa !23
  store i64 %184, ptr %.ph, align 8, !tbaa !24
  br label %pascal_string_delete.exit

pascal_string_delete.exit:                        ; preds = %bucle_arc_release.exit261, %180, %183
  %190 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %191 = getelementptr inbounds nuw i8, ptr %190, i64 16
  %192 = load ptr, ptr %191, align 8, !tbaa !18
  store i8 86, ptr %192, align 1
  %193 = load ptr, ptr %191, align 8, !tbaa !18
  %194 = getelementptr inbounds nuw i8, ptr %193, i64 1
  store i8 0, ptr %194, align 1, !tbaa !23
  store i64 1, ptr %190, align 8, !tbaa !24
  %195 = load ptr, ptr @__bucle.src.1.s, align 8
  %196 = tail call ptr @pascal_string_ensure(ptr %195)
  %hdr.i.i.i = getelementptr i8, ptr %196, i64 -16
  %197 = load i64, ptr %hdr.i.i.i, align 4
  %198 = icmp eq i64 %197, 1
  br i1 %198, label %bucle_string_arc_unique.exit.i, label %do_release.i.i.i

do_release.i.i.i:                                 ; preds = %pascal_string_delete.exit
  %199 = getelementptr inbounds nuw i8, ptr %196, i64 16
  %200 = load ptr, ptr %199, align 8, !tbaa !18
  %201 = load i64, ptr %196, align 8, !tbaa !24
  %202 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %201)
  %203 = getelementptr inbounds nuw i8, ptr %202, i64 16
  %204 = load ptr, ptr %203, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %204, ptr readonly align 1 %200, i64 %201, i1 false)
  %205 = load ptr, ptr %203, align 8, !tbaa !18
  %206 = getelementptr inbounds i8, ptr %205, i64 %201
  store i8 0, ptr %206, align 1, !tbaa !23
  store i64 %201, ptr %202, align 8, !tbaa !24
  %rc.i.i.i = load i64, ptr %hdr.i.i.i, align 8
  %rc1.i.i.i = add i64 %rc.i.i.i, -1
  store i64 %rc1.i.i.i, ptr %hdr.i.i.i, align 8
  %207 = icmp eq i64 %rc1.i.i.i, 0
  br i1 %207, label %do_free.i.i.i, label %bucle_string_arc_unique.exit.i

do_free.i.i.i:                                    ; preds = %do_release.i.i.i
  %tidp.i.i.i = getelementptr i8, ptr %196, i64 -8
  %tid.i.i.i = load i32, ptr %tidp.i.i.i, align 4
  %208 = add i32 %tid.i.i.i, -1
  %209 = icmp ult i32 %208, 63
  br i1 %209, label %lookup_desc.i.i.i, label %skip_dtor.i.i.i

lookup_desc.i.i.i:                                ; preds = %do_free.i.i.i
  %idx.i.i.i = zext nneg i32 %tid.i.i.i to i64
  %slot.i.i.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i
  %desc.i.i.i = load ptr, ptr %slot.i.i.i, align 8
  %210 = icmp eq ptr %desc.i.i.i, null
  br i1 %210, label %skip_dtor.i.i.i, label %read_dtor.i.i.i

read_dtor.i.i.i:                                  ; preds = %lookup_desc.i.i.i
  %dtorp.i.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i.i, i64 16
  %dtor.i.i.i = load ptr, ptr %dtorp.i.i.i, align 8
  %211 = icmp eq ptr %dtor.i.i.i, null
  br i1 %211, label %skip_dtor.i.i.i, label %call_dtor.i.i.i

call_dtor.i.i.i:                                  ; preds = %read_dtor.i.i.i
  tail call void %dtor.i.i.i(ptr nonnull %196) #29
  br label %skip_dtor.i.i.i

skip_dtor.i.i.i:                                  ; preds = %call_dtor.i.i.i, %read_dtor.i.i.i, %lookup_desc.i.i.i, %do_free.i.i.i
  tail call void @bucle_pool_free(ptr %hdr.i.i.i)
  br label %bucle_string_arc_unique.exit.i

bucle_string_arc_unique.exit.i:                   ; preds = %skip_dtor.i.i.i, %do_release.i.i.i, %pascal_string_delete.exit
  %212 = phi ptr [ %202, %skip_dtor.i.i.i ], [ %196, %pascal_string_delete.exit ], [ %202, %do_release.i.i.i ]
  store ptr %212, ptr @__bucle.src.1.s, align 8
  tail call void @pascal_string_insert(ptr nonnull %190, ptr nonnull %212, i64 1)
  %hdr.i.i279 = getelementptr i8, ptr %190, i64 -16
  %rc.i.i280 = load i64, ptr %hdr.i.i279, align 4
  %rc1.i.i281 = add i64 %rc.i.i280, -1
  store i64 %rc1.i.i281, ptr %hdr.i.i279, align 4
  %213 = icmp eq i64 %rc1.i.i281, 0
  br i1 %213, label %do_free.i.i282, label %bucle_arc_release.exit.i

do_free.i.i282:                                   ; preds = %bucle_string_arc_unique.exit.i
  %tidp.i.i283 = getelementptr i8, ptr %190, i64 -8
  %tid.i.i284 = load i32, ptr %tidp.i.i283, align 4
  %214 = add i32 %tid.i.i284, -1
  %215 = icmp ult i32 %214, 63
  br i1 %215, label %lookup_desc.i.i286, label %skip_dtor.i.i285

lookup_desc.i.i286:                               ; preds = %do_free.i.i282
  %idx.i.i287 = zext nneg i32 %tid.i.i284 to i64
  %slot.i.i288 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i287
  %desc.i.i289 = load ptr, ptr %slot.i.i288, align 8
  %216 = icmp eq ptr %desc.i.i289, null
  br i1 %216, label %skip_dtor.i.i285, label %read_dtor.i.i290

read_dtor.i.i290:                                 ; preds = %lookup_desc.i.i286
  %dtorp.i.i291 = getelementptr inbounds nuw i8, ptr %desc.i.i289, i64 16
  %dtor.i.i292 = load ptr, ptr %dtorp.i.i291, align 8
  %217 = icmp eq ptr %dtor.i.i292, null
  br i1 %217, label %skip_dtor.i.i285, label %call_dtor.i.i293

call_dtor.i.i293:                                 ; preds = %read_dtor.i.i290
  tail call void %dtor.i.i292(ptr nonnull %190)
  br label %skip_dtor.i.i285

skip_dtor.i.i285:                                 ; preds = %call_dtor.i.i293, %read_dtor.i.i290, %lookup_desc.i.i286, %do_free.i.i282
  tail call void @bucle_pool_free(ptr %hdr.i.i279)
  br label %bucle_arc_release.exit.i

bucle_arc_release.exit.i:                         ; preds = %skip_dtor.i.i285, %bucle_string_arc_unique.exit.i
  %218 = load ptr, ptr @__bucle.src.1.h, align 16
  %219 = icmp eq ptr %218, null
  br i1 %219, label %pascal_string_delete.exit.i, label %bucle_arc_refcount.exit.i.i

bucle_arc_refcount.exit.i.i:                      ; preds = %bucle_arc_release.exit.i
  %hdr.i.i1.i = getelementptr i8, ptr %218, i64 -16
  %220 = load i64, ptr %hdr.i.i1.i, align 4
  %221 = icmp eq i64 %220, 1
  br i1 %221, label %235, label %do_release.i.i2.i

do_release.i.i2.i:                                ; preds = %bucle_arc_refcount.exit.i.i
  %222 = getelementptr inbounds nuw i8, ptr %218, i64 16
  %223 = load ptr, ptr %222, align 8, !tbaa !18
  %224 = load i64, ptr %218, align 8, !tbaa !24
  %225 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %224)
  %226 = getelementptr inbounds nuw i8, ptr %225, i64 16
  %227 = load ptr, ptr %226, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %227, ptr readonly align 1 %223, i64 %224, i1 false)
  %228 = load ptr, ptr %226, align 8, !tbaa !18
  %229 = getelementptr inbounds i8, ptr %228, i64 %224
  store i8 0, ptr %229, align 1, !tbaa !23
  store i64 %224, ptr %225, align 8, !tbaa !24
  %rc.i.i3.i = load i64, ptr %hdr.i.i1.i, align 8
  %rc1.i.i4.i = add i64 %rc.i.i3.i, -1
  store i64 %rc1.i.i4.i, ptr %hdr.i.i1.i, align 8
  %230 = icmp eq i64 %rc1.i.i4.i, 0
  br i1 %230, label %do_free.i.i5.i, label %235

do_free.i.i5.i:                                   ; preds = %do_release.i.i2.i
  %tidp.i.i6.i = getelementptr i8, ptr %218, i64 -8
  %tid.i.i7.i = load i32, ptr %tidp.i.i6.i, align 4
  %231 = add i32 %tid.i.i7.i, -1
  %232 = icmp ult i32 %231, 63
  br i1 %232, label %lookup_desc.i.i9.i, label %skip_dtor.i.i8.i

lookup_desc.i.i9.i:                               ; preds = %do_free.i.i5.i
  %idx.i.i10.i = zext nneg i32 %tid.i.i7.i to i64
  %slot.i.i11.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i10.i
  %desc.i.i12.i = load ptr, ptr %slot.i.i11.i, align 8
  %233 = icmp eq ptr %desc.i.i12.i, null
  br i1 %233, label %skip_dtor.i.i8.i, label %read_dtor.i.i13.i

read_dtor.i.i13.i:                                ; preds = %lookup_desc.i.i9.i
  %dtorp.i.i14.i = getelementptr inbounds nuw i8, ptr %desc.i.i12.i, i64 16
  %dtor.i.i15.i = load ptr, ptr %dtorp.i.i14.i, align 8
  %234 = icmp eq ptr %dtor.i.i15.i, null
  br i1 %234, label %skip_dtor.i.i8.i, label %call_dtor.i.i16.i

call_dtor.i.i16.i:                                ; preds = %read_dtor.i.i13.i
  tail call void %dtor.i.i15.i(ptr nonnull %218) #29
  br label %skip_dtor.i.i8.i

skip_dtor.i.i8.i:                                 ; preds = %call_dtor.i.i16.i, %read_dtor.i.i13.i, %lookup_desc.i.i9.i, %do_free.i.i5.i
  tail call void @bucle_pool_free(ptr %hdr.i.i1.i)
  br label %235

235:                                              ; preds = %skip_dtor.i.i8.i, %do_release.i.i2.i, %bucle_arc_refcount.exit.i.i
  %.ph.i = phi ptr [ %225, %skip_dtor.i.i8.i ], [ %225, %do_release.i.i2.i ], [ %218, %bucle_arc_refcount.exit.i.i ]
  store ptr %.ph.i, ptr @__bucle.src.1.h, align 16
  %236 = load i64, ptr %.ph.i, align 8, !tbaa !24
  %237 = icmp slt i64 %236, 1
  br i1 %237, label %pascal_string_delete.exit.i, label %238

238:                                              ; preds = %235
  %239 = add nsw i64 %236, -1
  %240 = getelementptr inbounds nuw i8, ptr %.ph.i, i64 16
  %241 = load ptr, ptr %240, align 8, !tbaa !18
  %242 = getelementptr inbounds nuw i8, ptr %241, i64 1
  tail call void @llvm.memmove.p0.p0.i64(ptr align 1 %241, ptr nonnull align 1 %242, i64 %239, i1 false)
  %243 = load ptr, ptr %240, align 8, !tbaa !18
  %244 = getelementptr inbounds nuw i8, ptr %243, i64 %239
  store i8 0, ptr %244, align 1, !tbaa !23
  store i64 %239, ptr %.ph.i, align 8, !tbaa !24
  br label %pascal_string_delete.exit.i

pascal_string_delete.exit.i:                      ; preds = %238, %235, %bucle_arc_release.exit.i
  %245 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %246 = getelementptr inbounds nuw i8, ptr %245, i64 16
  %247 = load ptr, ptr %246, align 8, !tbaa !18
  store i8 87, ptr %247, align 1
  %248 = load ptr, ptr %246, align 8, !tbaa !18
  %249 = getelementptr inbounds nuw i8, ptr %248, i64 1
  store i8 0, ptr %249, align 1, !tbaa !23
  store i64 1, ptr %245, align 8, !tbaa !24
  %250 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.h, i64 8), align 8
  %251 = tail call ptr @pascal_string_ensure(ptr %250)
  %hdr.i.i19.i = getelementptr i8, ptr %251, i64 -16
  %252 = load i64, ptr %hdr.i.i19.i, align 4
  %253 = icmp eq i64 %252, 1
  br i1 %253, label %bucle_string_arc_unique.exit35.i, label %do_release.i.i20.i

do_release.i.i20.i:                               ; preds = %pascal_string_delete.exit.i
  %254 = getelementptr inbounds nuw i8, ptr %251, i64 16
  %255 = load ptr, ptr %254, align 8, !tbaa !18
  %256 = load i64, ptr %251, align 8, !tbaa !24
  %257 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %256)
  %258 = getelementptr inbounds nuw i8, ptr %257, i64 16
  %259 = load ptr, ptr %258, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %259, ptr readonly align 1 %255, i64 %256, i1 false)
  %260 = load ptr, ptr %258, align 8, !tbaa !18
  %261 = getelementptr inbounds i8, ptr %260, i64 %256
  store i8 0, ptr %261, align 1, !tbaa !23
  store i64 %256, ptr %257, align 8, !tbaa !24
  %rc.i.i21.i = load i64, ptr %hdr.i.i19.i, align 8
  %rc1.i.i22.i = add i64 %rc.i.i21.i, -1
  store i64 %rc1.i.i22.i, ptr %hdr.i.i19.i, align 8
  %262 = icmp eq i64 %rc1.i.i22.i, 0
  br i1 %262, label %do_free.i.i23.i, label %bucle_string_arc_unique.exit35.i

do_free.i.i23.i:                                  ; preds = %do_release.i.i20.i
  %tidp.i.i24.i = getelementptr i8, ptr %251, i64 -8
  %tid.i.i25.i = load i32, ptr %tidp.i.i24.i, align 4
  %263 = add i32 %tid.i.i25.i, -1
  %264 = icmp ult i32 %263, 63
  br i1 %264, label %lookup_desc.i.i27.i, label %skip_dtor.i.i26.i

lookup_desc.i.i27.i:                              ; preds = %do_free.i.i23.i
  %idx.i.i28.i = zext nneg i32 %tid.i.i25.i to i64
  %slot.i.i29.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i28.i
  %desc.i.i30.i = load ptr, ptr %slot.i.i29.i, align 8
  %265 = icmp eq ptr %desc.i.i30.i, null
  br i1 %265, label %skip_dtor.i.i26.i, label %read_dtor.i.i31.i

read_dtor.i.i31.i:                                ; preds = %lookup_desc.i.i27.i
  %dtorp.i.i32.i = getelementptr inbounds nuw i8, ptr %desc.i.i30.i, i64 16
  %dtor.i.i33.i = load ptr, ptr %dtorp.i.i32.i, align 8
  %266 = icmp eq ptr %dtor.i.i33.i, null
  br i1 %266, label %skip_dtor.i.i26.i, label %call_dtor.i.i34.i

call_dtor.i.i34.i:                                ; preds = %read_dtor.i.i31.i
  tail call void %dtor.i.i33.i(ptr nonnull %251) #29
  br label %skip_dtor.i.i26.i

skip_dtor.i.i26.i:                                ; preds = %call_dtor.i.i34.i, %read_dtor.i.i31.i, %lookup_desc.i.i27.i, %do_free.i.i23.i
  tail call void @bucle_pool_free(ptr %hdr.i.i19.i)
  br label %bucle_string_arc_unique.exit35.i

bucle_string_arc_unique.exit35.i:                 ; preds = %skip_dtor.i.i26.i, %do_release.i.i20.i, %pascal_string_delete.exit.i
  %267 = phi ptr [ %257, %skip_dtor.i.i26.i ], [ %251, %pascal_string_delete.exit.i ], [ %257, %do_release.i.i20.i ]
  store ptr %267, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.h, i64 8), align 8
  tail call void @pascal_string_insert(ptr nonnull %245, ptr nonnull %267, i64 1)
  %hdr.i36.i = getelementptr i8, ptr %245, i64 -16
  %rc.i37.i = load i64, ptr %hdr.i36.i, align 4
  %rc1.i38.i = add i64 %rc.i37.i, -1
  store i64 %rc1.i38.i, ptr %hdr.i36.i, align 4
  %268 = icmp eq i64 %rc1.i38.i, 0
  br i1 %268, label %do_free.i39.i, label %__bucle.src.5.byvar.exit

do_free.i39.i:                                    ; preds = %bucle_string_arc_unique.exit35.i
  %tidp.i40.i = getelementptr i8, ptr %245, i64 -8
  %tid.i41.i = load i32, ptr %tidp.i40.i, align 4
  %269 = add i32 %tid.i41.i, -1
  %270 = icmp ult i32 %269, 63
  br i1 %270, label %lookup_desc.i43.i, label %skip_dtor.i42.i

lookup_desc.i43.i:                                ; preds = %do_free.i39.i
  %idx.i44.i = zext nneg i32 %tid.i41.i to i64
  %slot.i45.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i44.i
  %desc.i46.i = load ptr, ptr %slot.i45.i, align 8
  %271 = icmp eq ptr %desc.i46.i, null
  br i1 %271, label %skip_dtor.i42.i, label %read_dtor.i47.i

read_dtor.i47.i:                                  ; preds = %lookup_desc.i43.i
  %dtorp.i48.i = getelementptr inbounds nuw i8, ptr %desc.i46.i, i64 16
  %dtor.i49.i = load ptr, ptr %dtorp.i48.i, align 8
  %272 = icmp eq ptr %dtor.i49.i, null
  br i1 %272, label %skip_dtor.i42.i, label %call_dtor.i50.i

call_dtor.i50.i:                                  ; preds = %read_dtor.i47.i
  tail call void %dtor.i49.i(ptr nonnull %245)
  br label %skip_dtor.i42.i

skip_dtor.i42.i:                                  ; preds = %call_dtor.i50.i, %read_dtor.i47.i, %lookup_desc.i43.i, %do_free.i39.i
  tail call void @bucle_pool_free(ptr %hdr.i36.i)
  br label %__bucle.src.5.byvar.exit

__bucle.src.5.byvar.exit:                         ; preds = %bucle_string_arc_unique.exit35.i, %skip_dtor.i42.i
  %273 = load ptr, ptr @__bucle.src.1.s, align 8
  %274 = icmp eq ptr %273, null
  br i1 %274, label %bucle_arc_retain.exit.i, label %do_retain.i.i

do_retain.i.i:                                    ; preds = %__bucle.src.5.byvar.exit
  %hdr.i.i294 = getelementptr i8, ptr %273, i64 -16
  %rc.i.i295 = load i64, ptr %hdr.i.i294, align 4
  %275 = add i64 %rc.i.i295, 1
  store i64 %275, ptr %hdr.i.i294, align 4
  br label %bucle_arc_retain.exit.i

bucle_arc_retain.exit.i:                          ; preds = %do_retain.i.i, %__bucle.src.5.byvar.exit
  %276 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %277 = getelementptr inbounds nuw i8, ptr %276, i64 16
  %278 = load ptr, ptr %277, align 8, !tbaa !18
  store i8 88, ptr %278, align 1
  %279 = load ptr, ptr %277, align 8, !tbaa !18
  %280 = getelementptr inbounds nuw i8, ptr %279, i64 1
  store i8 0, ptr %280, align 1, !tbaa !23
  store i64 1, ptr %276, align 8, !tbaa !24
  %281 = tail call ptr @pascal_string_ensure(ptr %273)
  %hdr.i.i.i296 = getelementptr i8, ptr %281, i64 -16
  %282 = load i64, ptr %hdr.i.i.i296, align 4
  %283 = icmp eq i64 %282, 1
  br i1 %283, label %bucle_string_arc_unique.exit.i300, label %do_release.i.i.i297

do_release.i.i.i297:                              ; preds = %bucle_arc_retain.exit.i
  %284 = getelementptr inbounds nuw i8, ptr %281, i64 16
  %285 = load ptr, ptr %284, align 8, !tbaa !18
  %286 = load i64, ptr %281, align 8, !tbaa !24
  %287 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %286)
  %288 = getelementptr inbounds nuw i8, ptr %287, i64 16
  %289 = load ptr, ptr %288, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %289, ptr readonly align 1 %285, i64 %286, i1 false)
  %290 = load ptr, ptr %288, align 8, !tbaa !18
  %291 = getelementptr inbounds i8, ptr %290, i64 %286
  store i8 0, ptr %291, align 1, !tbaa !23
  store i64 %286, ptr %287, align 8, !tbaa !24
  %rc.i.i.i298 = load i64, ptr %hdr.i.i.i296, align 8
  %rc1.i.i.i299 = add i64 %rc.i.i.i298, -1
  store i64 %rc1.i.i.i299, ptr %hdr.i.i.i296, align 8
  %292 = icmp eq i64 %rc1.i.i.i299, 0
  br i1 %292, label %do_free.i.i.i315, label %bucle_string_arc_unique.exit.i300

do_free.i.i.i315:                                 ; preds = %do_release.i.i.i297
  %tidp.i.i.i316 = getelementptr i8, ptr %281, i64 -8
  %tid.i.i.i317 = load i32, ptr %tidp.i.i.i316, align 4
  %293 = add i32 %tid.i.i.i317, -1
  %294 = icmp ult i32 %293, 63
  br i1 %294, label %lookup_desc.i.i.i319, label %skip_dtor.i.i.i318

lookup_desc.i.i.i319:                             ; preds = %do_free.i.i.i315
  %idx.i.i.i320 = zext nneg i32 %tid.i.i.i317 to i64
  %slot.i.i.i321 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i320
  %desc.i.i.i322 = load ptr, ptr %slot.i.i.i321, align 8
  %295 = icmp eq ptr %desc.i.i.i322, null
  br i1 %295, label %skip_dtor.i.i.i318, label %read_dtor.i.i.i323

read_dtor.i.i.i323:                               ; preds = %lookup_desc.i.i.i319
  %dtorp.i.i.i324 = getelementptr inbounds nuw i8, ptr %desc.i.i.i322, i64 16
  %dtor.i.i.i325 = load ptr, ptr %dtorp.i.i.i324, align 8
  %296 = icmp eq ptr %dtor.i.i.i325, null
  br i1 %296, label %skip_dtor.i.i.i318, label %call_dtor.i.i.i326

call_dtor.i.i.i326:                               ; preds = %read_dtor.i.i.i323
  tail call void %dtor.i.i.i325(ptr nonnull %281) #29
  br label %skip_dtor.i.i.i318

skip_dtor.i.i.i318:                               ; preds = %call_dtor.i.i.i326, %read_dtor.i.i.i323, %lookup_desc.i.i.i319, %do_free.i.i.i315
  tail call void @bucle_pool_free(ptr %hdr.i.i.i296)
  br label %bucle_string_arc_unique.exit.i300

bucle_string_arc_unique.exit.i300:                ; preds = %skip_dtor.i.i.i318, %do_release.i.i.i297, %bucle_arc_retain.exit.i
  %297 = phi ptr [ %287, %skip_dtor.i.i.i318 ], [ %281, %bucle_arc_retain.exit.i ], [ %287, %do_release.i.i.i297 ]
  tail call void @pascal_string_insert(ptr nonnull %276, ptr nonnull %297, i64 1)
  %hdr.i3.i = getelementptr i8, ptr %276, i64 -16
  %rc.i4.i = load i64, ptr %hdr.i3.i, align 4
  %rc1.i.i301 = add i64 %rc.i4.i, -1
  store i64 %rc1.i.i301, ptr %hdr.i3.i, align 4
  %298 = icmp eq i64 %rc1.i.i301, 0
  br i1 %298, label %do_free.i.i303, label %bucle_arc_release.exit.i302

do_free.i.i303:                                   ; preds = %bucle_string_arc_unique.exit.i300
  %tidp.i.i304 = getelementptr i8, ptr %276, i64 -8
  %tid.i.i305 = load i32, ptr %tidp.i.i304, align 4
  %299 = add i32 %tid.i.i305, -1
  %300 = icmp ult i32 %299, 63
  br i1 %300, label %lookup_desc.i.i307, label %skip_dtor.i.i306

lookup_desc.i.i307:                               ; preds = %do_free.i.i303
  %idx.i.i308 = zext nneg i32 %tid.i.i305 to i64
  %slot.i.i309 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i308
  %desc.i.i310 = load ptr, ptr %slot.i.i309, align 8
  %301 = icmp eq ptr %desc.i.i310, null
  br i1 %301, label %skip_dtor.i.i306, label %read_dtor.i.i311

read_dtor.i.i311:                                 ; preds = %lookup_desc.i.i307
  %dtorp.i.i312 = getelementptr inbounds nuw i8, ptr %desc.i.i310, i64 16
  %dtor.i.i313 = load ptr, ptr %dtorp.i.i312, align 8
  %302 = icmp eq ptr %dtor.i.i313, null
  br i1 %302, label %skip_dtor.i.i306, label %call_dtor.i.i314

call_dtor.i.i314:                                 ; preds = %read_dtor.i.i311
  tail call void %dtor.i.i313(ptr nonnull %276)
  br label %skip_dtor.i.i306

skip_dtor.i.i306:                                 ; preds = %call_dtor.i.i314, %read_dtor.i.i311, %lookup_desc.i.i307, %do_free.i.i303
  tail call void @bucle_pool_free(ptr %hdr.i3.i)
  br label %bucle_arc_release.exit.i302

bucle_arc_release.exit.i302:                      ; preds = %skip_dtor.i.i306, %bucle_string_arc_unique.exit.i300
  %303 = getelementptr inbounds nuw i8, ptr %297, i64 16
  %304 = load ptr, ptr %303, align 8, !tbaa !18
  %305 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.33, ptr noundef %304) #29
  %putchar.i.i = tail call i32 @putchar(i32 10)
  %hdr.i5.i = getelementptr i8, ptr %297, i64 -16
  %rc.i6.i = load i64, ptr %hdr.i5.i, align 8
  %rc1.i7.i = add i64 %rc.i6.i, -1
  store i64 %rc1.i7.i, ptr %hdr.i5.i, align 8
  %306 = icmp eq i64 %rc1.i7.i, 0
  br i1 %306, label %do_free.i8.i, label %__bucle.src.7.byvalue.exit

do_free.i8.i:                                     ; preds = %bucle_arc_release.exit.i302
  %tidp.i9.i = getelementptr i8, ptr %297, i64 -8
  %tid.i10.i = load i32, ptr %tidp.i9.i, align 4
  %307 = add i32 %tid.i10.i, -1
  %308 = icmp ult i32 %307, 63
  br i1 %308, label %lookup_desc.i12.i, label %skip_dtor.i11.i

lookup_desc.i12.i:                                ; preds = %do_free.i8.i
  %idx.i13.i = zext nneg i32 %tid.i10.i to i64
  %slot.i14.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i13.i
  %desc.i15.i = load ptr, ptr %slot.i14.i, align 8
  %309 = icmp eq ptr %desc.i15.i, null
  br i1 %309, label %skip_dtor.i11.i, label %read_dtor.i16.i

read_dtor.i16.i:                                  ; preds = %lookup_desc.i12.i
  %dtorp.i17.i = getelementptr inbounds nuw i8, ptr %desc.i15.i, i64 16
  %dtor.i18.i = load ptr, ptr %dtorp.i17.i, align 8
  %310 = icmp eq ptr %dtor.i18.i, null
  br i1 %310, label %skip_dtor.i11.i, label %call_dtor.i19.i

call_dtor.i19.i:                                  ; preds = %read_dtor.i16.i
  tail call void %dtor.i18.i(ptr nonnull %297)
  br label %skip_dtor.i11.i

skip_dtor.i11.i:                                  ; preds = %call_dtor.i19.i, %read_dtor.i16.i, %lookup_desc.i12.i, %do_free.i8.i
  tail call void @bucle_pool_free(ptr %hdr.i5.i)
  br label %__bucle.src.7.byvalue.exit

__bucle.src.7.byvalue.exit:                       ; preds = %bucle_arc_release.exit.i302, %skip_dtor.i11.i
  %311 = tail call dereferenceable_or_null(32) ptr @bucle_pool_malloc(i64 32)
  %312 = icmp eq ptr %311, null
  br i1 %312, label %oom.err2, label %oom.ok3

oom.err2:                                         ; preds = %__bucle.src.7.byvalue.exit
  tail call void @bucle_rt_out_of_memory(ptr nonnull @.str.lit.194)
  unreachable

oom.ok3:                                          ; preds = %__bucle.src.7.byvalue.exit
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(32) %311, i8 0, i64 32, i1 false)
  store ptr %311, ptr @__bucle.src.1.q, align 8
  %313 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 2)
  %314 = getelementptr inbounds nuw i8, ptr %313, i64 16
  %315 = load ptr, ptr %314, align 8, !tbaa !18
  store i16 29553, ptr %315, align 1
  %316 = load ptr, ptr %314, align 8, !tbaa !18
  %317 = getelementptr inbounds nuw i8, ptr %316, i64 2
  store i8 0, ptr %317, align 1, !tbaa !23
  store i64 2, ptr %313, align 8, !tbaa !24
  %318 = load ptr, ptr @__bucle.src.1.q, align 8
  %hdr.i327 = getelementptr i8, ptr %313, i64 -16
  %rc.i328 = load i64, ptr %hdr.i327, align 8
  %319 = add i64 %rc.i328, 1
  store i64 %319, ptr %hdr.i327, align 8
  %320 = load ptr, ptr %318, align 8
  %321 = icmp eq ptr %320, null
  br i1 %321, label %bucle_arc_release.exit345, label %do_release.i329

do_release.i329:                                  ; preds = %oom.ok3
  %hdr.i330 = getelementptr i8, ptr %320, i64 -16
  %rc.i331 = load i64, ptr %hdr.i330, align 4
  %rc1.i332 = add i64 %rc.i331, -1
  store i64 %rc1.i332, ptr %hdr.i330, align 4
  %322 = icmp eq i64 %rc1.i332, 0
  br i1 %322, label %do_free.i333, label %bucle_arc_release.exit345

do_free.i333:                                     ; preds = %do_release.i329
  %tidp.i334 = getelementptr i8, ptr %320, i64 -8
  %tid.i335 = load i32, ptr %tidp.i334, align 4
  %323 = add i32 %tid.i335, -1
  %324 = icmp ult i32 %323, 63
  br i1 %324, label %lookup_desc.i337, label %skip_dtor.i336

lookup_desc.i337:                                 ; preds = %do_free.i333
  %idx.i338 = zext nneg i32 %tid.i335 to i64
  %slot.i339 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i338
  %desc.i340 = load ptr, ptr %slot.i339, align 8
  %325 = icmp eq ptr %desc.i340, null
  br i1 %325, label %skip_dtor.i336, label %read_dtor.i341

read_dtor.i341:                                   ; preds = %lookup_desc.i337
  %dtorp.i342 = getelementptr inbounds nuw i8, ptr %desc.i340, i64 16
  %dtor.i343 = load ptr, ptr %dtorp.i342, align 8
  %326 = icmp eq ptr %dtor.i343, null
  br i1 %326, label %skip_dtor.i336, label %call_dtor.i344

call_dtor.i344:                                   ; preds = %read_dtor.i341
  tail call void %dtor.i343(ptr nonnull %320)
  br label %skip_dtor.i336

skip_dtor.i336:                                   ; preds = %call_dtor.i344, %read_dtor.i341, %lookup_desc.i337, %do_free.i333
  tail call void @bucle_pool_free(ptr %hdr.i330)
  br label %bucle_arc_release.exit345

bucle_arc_release.exit345:                        ; preds = %oom.ok3, %do_release.i329, %skip_dtor.i336
  store ptr %313, ptr %318, align 8
  %rc.i348 = load i64, ptr %hdr.i327, align 4
  %rc1.i349 = add i64 %rc.i348, -1
  store i64 %rc1.i349, ptr %hdr.i327, align 4
  %327 = icmp eq i64 %rc1.i349, 0
  br i1 %327, label %do_free.i350, label %bucle_arc_release.exit362

do_free.i350:                                     ; preds = %bucle_arc_release.exit345
  %tidp.i351 = getelementptr i8, ptr %313, i64 -8
  %tid.i352 = load i32, ptr %tidp.i351, align 4
  %328 = add i32 %tid.i352, -1
  %329 = icmp ult i32 %328, 63
  br i1 %329, label %lookup_desc.i354, label %skip_dtor.i353

lookup_desc.i354:                                 ; preds = %do_free.i350
  %idx.i355 = zext nneg i32 %tid.i352 to i64
  %slot.i356 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i355
  %desc.i357 = load ptr, ptr %slot.i356, align 8
  %330 = icmp eq ptr %desc.i357, null
  br i1 %330, label %skip_dtor.i353, label %read_dtor.i358

read_dtor.i358:                                   ; preds = %lookup_desc.i354
  %dtorp.i359 = getelementptr inbounds nuw i8, ptr %desc.i357, i64 16
  %dtor.i360 = load ptr, ptr %dtorp.i359, align 8
  %331 = icmp eq ptr %dtor.i360, null
  br i1 %331, label %skip_dtor.i353, label %call_dtor.i361

call_dtor.i361:                                   ; preds = %read_dtor.i358
  tail call void %dtor.i360(ptr nonnull %313)
  br label %skip_dtor.i353

skip_dtor.i353:                                   ; preds = %call_dtor.i361, %read_dtor.i358, %lookup_desc.i354, %do_free.i350
  tail call void @bucle_pool_free(ptr %hdr.i327)
  br label %bucle_arc_release.exit362

bucle_arc_release.exit362:                        ; preds = %bucle_arc_release.exit345, %skip_dtor.i353
  %332 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 2)
  %333 = getelementptr inbounds nuw i8, ptr %332, i64 16
  %334 = load ptr, ptr %333, align 8, !tbaa !18
  store i16 24945, ptr %334, align 1
  %335 = load ptr, ptr %333, align 8, !tbaa !18
  %336 = getelementptr inbounds nuw i8, ptr %335, i64 2
  store i8 0, ptr %336, align 1, !tbaa !23
  store i64 2, ptr %332, align 8, !tbaa !24
  %337 = load ptr, ptr @__bucle.src.1.q, align 8
  %338 = getelementptr inbounds nuw i8, ptr %337, i64 16
  %hdr.i363 = getelementptr i8, ptr %332, i64 -16
  %rc.i364 = load i64, ptr %hdr.i363, align 8
  %339 = add i64 %rc.i364, 1
  store i64 %339, ptr %hdr.i363, align 8
  %340 = load ptr, ptr %338, align 8
  %341 = icmp eq ptr %340, null
  br i1 %341, label %bucle_arc_release.exit381, label %do_release.i365

do_release.i365:                                  ; preds = %bucle_arc_release.exit362
  %hdr.i366 = getelementptr i8, ptr %340, i64 -16
  %rc.i367 = load i64, ptr %hdr.i366, align 4
  %rc1.i368 = add i64 %rc.i367, -1
  store i64 %rc1.i368, ptr %hdr.i366, align 4
  %342 = icmp eq i64 %rc1.i368, 0
  br i1 %342, label %do_free.i369, label %bucle_arc_release.exit381

do_free.i369:                                     ; preds = %do_release.i365
  %tidp.i370 = getelementptr i8, ptr %340, i64 -8
  %tid.i371 = load i32, ptr %tidp.i370, align 4
  %343 = add i32 %tid.i371, -1
  %344 = icmp ult i32 %343, 63
  br i1 %344, label %lookup_desc.i373, label %skip_dtor.i372

lookup_desc.i373:                                 ; preds = %do_free.i369
  %idx.i374 = zext nneg i32 %tid.i371 to i64
  %slot.i375 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i374
  %desc.i376 = load ptr, ptr %slot.i375, align 8
  %345 = icmp eq ptr %desc.i376, null
  br i1 %345, label %skip_dtor.i372, label %read_dtor.i377

read_dtor.i377:                                   ; preds = %lookup_desc.i373
  %dtorp.i378 = getelementptr inbounds nuw i8, ptr %desc.i376, i64 16
  %dtor.i379 = load ptr, ptr %dtorp.i378, align 8
  %346 = icmp eq ptr %dtor.i379, null
  br i1 %346, label %skip_dtor.i372, label %call_dtor.i380

call_dtor.i380:                                   ; preds = %read_dtor.i377
  tail call void %dtor.i379(ptr nonnull %340)
  br label %skip_dtor.i372

skip_dtor.i372:                                   ; preds = %call_dtor.i380, %read_dtor.i377, %lookup_desc.i373, %do_free.i369
  tail call void @bucle_pool_free(ptr %hdr.i366)
  br label %bucle_arc_release.exit381

bucle_arc_release.exit381:                        ; preds = %bucle_arc_release.exit362, %do_release.i365, %skip_dtor.i372
  store ptr %332, ptr %338, align 8
  %rc.i384 = load i64, ptr %hdr.i363, align 4
  %rc1.i385 = add i64 %rc.i384, -1
  store i64 %rc1.i385, ptr %hdr.i363, align 4
  %347 = icmp eq i64 %rc1.i385, 0
  br i1 %347, label %do_free.i386, label %bucle_arc_release.exit398

do_free.i386:                                     ; preds = %bucle_arc_release.exit381
  %tidp.i387 = getelementptr i8, ptr %332, i64 -8
  %tid.i388 = load i32, ptr %tidp.i387, align 4
  %348 = add i32 %tid.i388, -1
  %349 = icmp ult i32 %348, 63
  br i1 %349, label %lookup_desc.i390, label %skip_dtor.i389

lookup_desc.i390:                                 ; preds = %do_free.i386
  %idx.i391 = zext nneg i32 %tid.i388 to i64
  %slot.i392 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i391
  %desc.i393 = load ptr, ptr %slot.i392, align 8
  %350 = icmp eq ptr %desc.i393, null
  br i1 %350, label %skip_dtor.i389, label %read_dtor.i394

read_dtor.i394:                                   ; preds = %lookup_desc.i390
  %dtorp.i395 = getelementptr inbounds nuw i8, ptr %desc.i393, i64 16
  %dtor.i396 = load ptr, ptr %dtorp.i395, align 8
  %351 = icmp eq ptr %dtor.i396, null
  br i1 %351, label %skip_dtor.i389, label %call_dtor.i397

call_dtor.i397:                                   ; preds = %read_dtor.i394
  tail call void %dtor.i396(ptr nonnull %332)
  br label %skip_dtor.i389

skip_dtor.i389:                                   ; preds = %call_dtor.i397, %read_dtor.i394, %lookup_desc.i390, %do_free.i386
  tail call void @bucle_pool_free(ptr %hdr.i363)
  br label %bucle_arc_release.exit398

bucle_arc_release.exit398:                        ; preds = %bucle_arc_release.exit381, %skip_dtor.i389
  %352 = load ptr, ptr @__bucle.src.1.q, align 8
  %.unpack = load ptr, ptr @__bucle.src.1.h, align 16
  %.unpack4.unpack = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.h, i64 8), align 8
  %.unpack4.unpack6 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.h, i64 16), align 16
  %.unpack5 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.h, i64 24), align 8
  %353 = icmp eq ptr %.unpack, null
  br i1 %353, label %bucle_arc_retain.exit.i402, label %do_retain.i.i399

do_retain.i.i399:                                 ; preds = %bucle_arc_release.exit398
  %hdr.i.i400 = getelementptr i8, ptr %.unpack, i64 -16
  %rc.i.i401 = load i64, ptr %hdr.i.i400, align 4
  %354 = add i64 %rc.i.i401, 1
  store i64 %354, ptr %hdr.i.i400, align 4
  br label %bucle_arc_retain.exit.i402

bucle_arc_retain.exit.i402:                       ; preds = %do_retain.i.i399, %bucle_arc_release.exit398
  %355 = icmp eq ptr %.unpack4.unpack, null
  br i1 %355, label %bucle_arc_retain.exit8.i, label %do_retain.i5.i

do_retain.i5.i:                                   ; preds = %bucle_arc_retain.exit.i402
  %hdr.i6.i = getelementptr i8, ptr %.unpack4.unpack, i64 -16
  %rc.i7.i = load i64, ptr %hdr.i6.i, align 4
  %356 = add i64 %rc.i7.i, 1
  store i64 %356, ptr %hdr.i6.i, align 4
  br label %bucle_arc_retain.exit8.i

bucle_arc_retain.exit8.i:                         ; preds = %do_retain.i5.i, %bucle_arc_retain.exit.i402
  %357 = icmp eq ptr %.unpack4.unpack6, null
  br i1 %357, label %bucle_arc_retain.exit12.i, label %do_retain.i9.i

do_retain.i9.i:                                   ; preds = %bucle_arc_retain.exit8.i
  %hdr.i10.i = getelementptr i8, ptr %.unpack4.unpack6, i64 -16
  %rc.i11.i = load i64, ptr %hdr.i10.i, align 4
  %358 = add i64 %rc.i11.i, 1
  store i64 %358, ptr %hdr.i10.i, align 4
  br label %bucle_arc_retain.exit12.i

bucle_arc_retain.exit12.i:                        ; preds = %do_retain.i9.i, %bucle_arc_retain.exit8.i
  %359 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %360 = getelementptr inbounds nuw i8, ptr %359, i64 16
  %361 = load ptr, ptr %360, align 8, !tbaa !18
  store i8 80, ptr %361, align 1
  %362 = load ptr, ptr %360, align 8, !tbaa !18
  %363 = getelementptr inbounds nuw i8, ptr %362, i64 1
  store i8 0, ptr %363, align 1, !tbaa !23
  store i64 1, ptr %359, align 8, !tbaa !24
  %364 = load ptr, ptr %352, align 8
  %365 = tail call ptr @pascal_string_ensure(ptr %364)
  %hdr.i.i.i403 = getelementptr i8, ptr %365, i64 -16
  %366 = load i64, ptr %hdr.i.i.i403, align 4
  %367 = icmp eq i64 %366, 1
  br i1 %367, label %bucle_string_arc_unique.exit.i407, label %do_release.i.i.i404

do_release.i.i.i404:                              ; preds = %bucle_arc_retain.exit12.i
  %368 = getelementptr inbounds nuw i8, ptr %365, i64 16
  %369 = load ptr, ptr %368, align 8, !tbaa !18
  %370 = load i64, ptr %365, align 8, !tbaa !24
  %371 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %370)
  %372 = getelementptr inbounds nuw i8, ptr %371, i64 16
  %373 = load ptr, ptr %372, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %373, ptr readonly align 1 %369, i64 %370, i1 false)
  %374 = load ptr, ptr %372, align 8, !tbaa !18
  %375 = getelementptr inbounds i8, ptr %374, i64 %370
  store i8 0, ptr %375, align 1, !tbaa !23
  store i64 %370, ptr %371, align 8, !tbaa !24
  %rc.i.i.i405 = load i64, ptr %hdr.i.i.i403, align 8
  %rc1.i.i.i406 = add i64 %rc.i.i.i405, -1
  store i64 %rc1.i.i.i406, ptr %hdr.i.i.i403, align 8
  %376 = icmp eq i64 %rc1.i.i.i406, 0
  br i1 %376, label %do_free.i.i.i426, label %bucle_string_arc_unique.exit.i407

do_free.i.i.i426:                                 ; preds = %do_release.i.i.i404
  %tidp.i.i.i427 = getelementptr i8, ptr %365, i64 -8
  %tid.i.i.i428 = load i32, ptr %tidp.i.i.i427, align 4
  %377 = add i32 %tid.i.i.i428, -1
  %378 = icmp ult i32 %377, 63
  br i1 %378, label %lookup_desc.i.i.i430, label %skip_dtor.i.i.i429

lookup_desc.i.i.i430:                             ; preds = %do_free.i.i.i426
  %idx.i.i.i431 = zext nneg i32 %tid.i.i.i428 to i64
  %slot.i.i.i432 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i431
  %desc.i.i.i433 = load ptr, ptr %slot.i.i.i432, align 8
  %379 = icmp eq ptr %desc.i.i.i433, null
  br i1 %379, label %skip_dtor.i.i.i429, label %read_dtor.i.i.i434

read_dtor.i.i.i434:                               ; preds = %lookup_desc.i.i.i430
  %dtorp.i.i.i435 = getelementptr inbounds nuw i8, ptr %desc.i.i.i433, i64 16
  %dtor.i.i.i436 = load ptr, ptr %dtorp.i.i.i435, align 8
  %380 = icmp eq ptr %dtor.i.i.i436, null
  br i1 %380, label %skip_dtor.i.i.i429, label %call_dtor.i.i.i437

call_dtor.i.i.i437:                               ; preds = %read_dtor.i.i.i434
  tail call void %dtor.i.i.i436(ptr nonnull %365) #29
  br label %skip_dtor.i.i.i429

skip_dtor.i.i.i429:                               ; preds = %call_dtor.i.i.i437, %read_dtor.i.i.i434, %lookup_desc.i.i.i430, %do_free.i.i.i426
  tail call void @bucle_pool_free(ptr %hdr.i.i.i403)
  br label %bucle_string_arc_unique.exit.i407

bucle_string_arc_unique.exit.i407:                ; preds = %skip_dtor.i.i.i429, %do_release.i.i.i404, %bucle_arc_retain.exit12.i
  %381 = phi ptr [ %371, %skip_dtor.i.i.i429 ], [ %365, %bucle_arc_retain.exit12.i ], [ %371, %do_release.i.i.i404 ]
  store ptr %381, ptr %352, align 8
  tail call void @pascal_string_insert(ptr nonnull %359, ptr nonnull %381, i64 1)
  %hdr.i13.i = getelementptr i8, ptr %359, i64 -16
  %rc.i14.i = load i64, ptr %hdr.i13.i, align 4
  %rc1.i.i408 = add i64 %rc.i14.i, -1
  store i64 %rc1.i.i408, ptr %hdr.i13.i, align 4
  %382 = icmp eq i64 %rc1.i.i408, 0
  br i1 %382, label %do_free.i.i414, label %bucle_arc_release.exit.i409

do_free.i.i414:                                   ; preds = %bucle_string_arc_unique.exit.i407
  %tidp.i.i415 = getelementptr i8, ptr %359, i64 -8
  %tid.i.i416 = load i32, ptr %tidp.i.i415, align 4
  %383 = add i32 %tid.i.i416, -1
  %384 = icmp ult i32 %383, 63
  br i1 %384, label %lookup_desc.i.i418, label %skip_dtor.i.i417

lookup_desc.i.i418:                               ; preds = %do_free.i.i414
  %idx.i.i419 = zext nneg i32 %tid.i.i416 to i64
  %slot.i.i420 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i419
  %desc.i.i421 = load ptr, ptr %slot.i.i420, align 8
  %385 = icmp eq ptr %desc.i.i421, null
  br i1 %385, label %skip_dtor.i.i417, label %read_dtor.i.i422

read_dtor.i.i422:                                 ; preds = %lookup_desc.i.i418
  %dtorp.i.i423 = getelementptr inbounds nuw i8, ptr %desc.i.i421, i64 16
  %dtor.i.i424 = load ptr, ptr %dtorp.i.i423, align 8
  %386 = icmp eq ptr %dtor.i.i424, null
  br i1 %386, label %skip_dtor.i.i417, label %call_dtor.i.i425

call_dtor.i.i425:                                 ; preds = %read_dtor.i.i422
  tail call void %dtor.i.i424(ptr nonnull %359)
  br label %skip_dtor.i.i417

skip_dtor.i.i417:                                 ; preds = %call_dtor.i.i425, %read_dtor.i.i422, %lookup_desc.i.i418, %do_free.i.i414
  tail call void @bucle_pool_free(ptr %hdr.i13.i)
  br label %bucle_arc_release.exit.i409

bucle_arc_release.exit.i409:                      ; preds = %skip_dtor.i.i417, %bucle_string_arc_unique.exit.i407
  %387 = getelementptr inbounds nuw i8, ptr %352, i64 16
  %388 = load ptr, ptr %387, align 8
  %389 = icmp eq ptr %388, null
  br i1 %389, label %pascal_string_delete.exit.i412, label %bucle_arc_refcount.exit.i.i410

bucle_arc_refcount.exit.i.i410:                   ; preds = %bucle_arc_release.exit.i409
  %hdr.i.i15.i = getelementptr i8, ptr %388, i64 -16
  %390 = load i64, ptr %hdr.i.i15.i, align 4
  %391 = icmp eq i64 %390, 1
  br i1 %391, label %405, label %do_release.i.i16.i

do_release.i.i16.i:                               ; preds = %bucle_arc_refcount.exit.i.i410
  %392 = getelementptr inbounds nuw i8, ptr %388, i64 16
  %393 = load ptr, ptr %392, align 8, !tbaa !18
  %394 = load i64, ptr %388, align 8, !tbaa !24
  %395 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %394)
  %396 = getelementptr inbounds nuw i8, ptr %395, i64 16
  %397 = load ptr, ptr %396, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %397, ptr readonly align 1 %393, i64 %394, i1 false)
  %398 = load ptr, ptr %396, align 8, !tbaa !18
  %399 = getelementptr inbounds i8, ptr %398, i64 %394
  store i8 0, ptr %399, align 1, !tbaa !23
  store i64 %394, ptr %395, align 8, !tbaa !24
  %rc.i.i17.i = load i64, ptr %hdr.i.i15.i, align 8
  %rc1.i.i18.i = add i64 %rc.i.i17.i, -1
  store i64 %rc1.i.i18.i, ptr %hdr.i.i15.i, align 8
  %400 = icmp eq i64 %rc1.i.i18.i, 0
  br i1 %400, label %do_free.i.i19.i, label %405

do_free.i.i19.i:                                  ; preds = %do_release.i.i16.i
  %tidp.i.i20.i = getelementptr i8, ptr %388, i64 -8
  %tid.i.i21.i = load i32, ptr %tidp.i.i20.i, align 4
  %401 = add i32 %tid.i.i21.i, -1
  %402 = icmp ult i32 %401, 63
  br i1 %402, label %lookup_desc.i.i23.i, label %skip_dtor.i.i22.i

lookup_desc.i.i23.i:                              ; preds = %do_free.i.i19.i
  %idx.i.i24.i = zext nneg i32 %tid.i.i21.i to i64
  %slot.i.i25.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i24.i
  %desc.i.i26.i = load ptr, ptr %slot.i.i25.i, align 8
  %403 = icmp eq ptr %desc.i.i26.i, null
  br i1 %403, label %skip_dtor.i.i22.i, label %read_dtor.i.i27.i

read_dtor.i.i27.i:                                ; preds = %lookup_desc.i.i23.i
  %dtorp.i.i28.i = getelementptr inbounds nuw i8, ptr %desc.i.i26.i, i64 16
  %dtor.i.i29.i = load ptr, ptr %dtorp.i.i28.i, align 8
  %404 = icmp eq ptr %dtor.i.i29.i, null
  br i1 %404, label %skip_dtor.i.i22.i, label %call_dtor.i.i30.i

call_dtor.i.i30.i:                                ; preds = %read_dtor.i.i27.i
  tail call void %dtor.i.i29.i(ptr nonnull %388) #29
  br label %skip_dtor.i.i22.i

skip_dtor.i.i22.i:                                ; preds = %call_dtor.i.i30.i, %read_dtor.i.i27.i, %lookup_desc.i.i23.i, %do_free.i.i19.i
  tail call void @bucle_pool_free(ptr %hdr.i.i15.i)
  br label %405

405:                                              ; preds = %skip_dtor.i.i22.i, %do_release.i.i16.i, %bucle_arc_refcount.exit.i.i410
  %.ph.i411 = phi ptr [ %395, %skip_dtor.i.i22.i ], [ %395, %do_release.i.i16.i ], [ %388, %bucle_arc_refcount.exit.i.i410 ]
  store ptr %.ph.i411, ptr %387, align 8
  %406 = load i64, ptr %.ph.i411, align 8, !tbaa !24
  %407 = icmp slt i64 %406, 1
  br i1 %407, label %pascal_string_delete.exit.i412, label %408

408:                                              ; preds = %405
  %409 = add nsw i64 %406, -1
  %410 = getelementptr inbounds nuw i8, ptr %.ph.i411, i64 16
  %411 = load ptr, ptr %410, align 8, !tbaa !18
  %412 = getelementptr inbounds nuw i8, ptr %411, i64 1
  tail call void @llvm.memmove.p0.p0.i64(ptr align 1 %411, ptr nonnull align 1 %412, i64 %409, i1 false)
  %413 = load ptr, ptr %410, align 8, !tbaa !18
  %414 = getelementptr inbounds nuw i8, ptr %413, i64 %409
  store i8 0, ptr %414, align 1, !tbaa !23
  store i64 %409, ptr %.ph.i411, align 8, !tbaa !24
  br label %pascal_string_delete.exit.i412

pascal_string_delete.exit.i412:                   ; preds = %408, %405, %bucle_arc_release.exit.i409
  %415 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %416 = getelementptr inbounds nuw i8, ptr %415, i64 16
  %417 = load ptr, ptr %416, align 8, !tbaa !18
  store i8 81, ptr %417, align 1
  %418 = load ptr, ptr %416, align 8, !tbaa !18
  %419 = getelementptr inbounds nuw i8, ptr %418, i64 1
  store i8 0, ptr %419, align 1, !tbaa !23
  store i64 1, ptr %415, align 8, !tbaa !24
  %420 = load ptr, ptr %.unpack5, align 8
  %421 = tail call ptr @pascal_string_ensure(ptr %420)
  %hdr.i.i33.i = getelementptr i8, ptr %421, i64 -16
  %422 = load i64, ptr %hdr.i.i33.i, align 4
  %423 = icmp eq i64 %422, 1
  br i1 %423, label %bucle_string_arc_unique.exit49.i, label %do_release.i.i34.i

do_release.i.i34.i:                               ; preds = %pascal_string_delete.exit.i412
  %424 = getelementptr inbounds nuw i8, ptr %421, i64 16
  %425 = load ptr, ptr %424, align 8, !tbaa !18
  %426 = load i64, ptr %421, align 8, !tbaa !24
  %427 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %426)
  %428 = getelementptr inbounds nuw i8, ptr %427, i64 16
  %429 = load ptr, ptr %428, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %429, ptr readonly align 1 %425, i64 %426, i1 false)
  %430 = load ptr, ptr %428, align 8, !tbaa !18
  %431 = getelementptr inbounds i8, ptr %430, i64 %426
  store i8 0, ptr %431, align 1, !tbaa !23
  store i64 %426, ptr %427, align 8, !tbaa !24
  %rc.i.i35.i = load i64, ptr %hdr.i.i33.i, align 8
  %rc1.i.i36.i = add i64 %rc.i.i35.i, -1
  store i64 %rc1.i.i36.i, ptr %hdr.i.i33.i, align 8
  %432 = icmp eq i64 %rc1.i.i36.i, 0
  br i1 %432, label %do_free.i.i37.i, label %bucle_string_arc_unique.exit49.i

do_free.i.i37.i:                                  ; preds = %do_release.i.i34.i
  %tidp.i.i38.i = getelementptr i8, ptr %421, i64 -8
  %tid.i.i39.i = load i32, ptr %tidp.i.i38.i, align 4
  %433 = add i32 %tid.i.i39.i, -1
  %434 = icmp ult i32 %433, 63
  br i1 %434, label %lookup_desc.i.i41.i, label %skip_dtor.i.i40.i

lookup_desc.i.i41.i:                              ; preds = %do_free.i.i37.i
  %idx.i.i42.i = zext nneg i32 %tid.i.i39.i to i64
  %slot.i.i43.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i42.i
  %desc.i.i44.i = load ptr, ptr %slot.i.i43.i, align 8
  %435 = icmp eq ptr %desc.i.i44.i, null
  br i1 %435, label %skip_dtor.i.i40.i, label %read_dtor.i.i45.i

read_dtor.i.i45.i:                                ; preds = %lookup_desc.i.i41.i
  %dtorp.i.i46.i = getelementptr inbounds nuw i8, ptr %desc.i.i44.i, i64 16
  %dtor.i.i47.i = load ptr, ptr %dtorp.i.i46.i, align 8
  %436 = icmp eq ptr %dtor.i.i47.i, null
  br i1 %436, label %skip_dtor.i.i40.i, label %call_dtor.i.i48.i

call_dtor.i.i48.i:                                ; preds = %read_dtor.i.i45.i
  tail call void %dtor.i.i47.i(ptr nonnull %421) #29
  br label %skip_dtor.i.i40.i

skip_dtor.i.i40.i:                                ; preds = %call_dtor.i.i48.i, %read_dtor.i.i45.i, %lookup_desc.i.i41.i, %do_free.i.i37.i
  tail call void @bucle_pool_free(ptr %hdr.i.i33.i)
  br label %bucle_string_arc_unique.exit49.i

bucle_string_arc_unique.exit49.i:                 ; preds = %skip_dtor.i.i40.i, %do_release.i.i34.i, %pascal_string_delete.exit.i412
  %437 = phi ptr [ %427, %skip_dtor.i.i40.i ], [ %421, %pascal_string_delete.exit.i412 ], [ %427, %do_release.i.i34.i ]
  store ptr %437, ptr %.unpack5, align 8
  tail call void @pascal_string_insert(ptr nonnull %415, ptr nonnull %437, i64 1)
  %hdr.i50.i = getelementptr i8, ptr %415, i64 -16
  %rc.i51.i = load i64, ptr %hdr.i50.i, align 4
  %rc1.i52.i = add i64 %rc.i51.i, -1
  store i64 %rc1.i52.i, ptr %hdr.i50.i, align 4
  %438 = icmp eq i64 %rc1.i52.i, 0
  br i1 %438, label %do_free.i53.i, label %bucle_arc_release.exit65.i

do_free.i53.i:                                    ; preds = %bucle_string_arc_unique.exit49.i
  %tidp.i54.i = getelementptr i8, ptr %415, i64 -8
  %tid.i55.i = load i32, ptr %tidp.i54.i, align 4
  %439 = add i32 %tid.i55.i, -1
  %440 = icmp ult i32 %439, 63
  br i1 %440, label %lookup_desc.i57.i, label %skip_dtor.i56.i

lookup_desc.i57.i:                                ; preds = %do_free.i53.i
  %idx.i58.i = zext nneg i32 %tid.i55.i to i64
  %slot.i59.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i58.i
  %desc.i60.i = load ptr, ptr %slot.i59.i, align 8
  %441 = icmp eq ptr %desc.i60.i, null
  br i1 %441, label %skip_dtor.i56.i, label %read_dtor.i61.i

read_dtor.i61.i:                                  ; preds = %lookup_desc.i57.i
  %dtorp.i62.i = getelementptr inbounds nuw i8, ptr %desc.i60.i, i64 16
  %dtor.i63.i = load ptr, ptr %dtorp.i62.i, align 8
  %442 = icmp eq ptr %dtor.i63.i, null
  br i1 %442, label %skip_dtor.i56.i, label %call_dtor.i64.i

call_dtor.i64.i:                                  ; preds = %read_dtor.i61.i
  tail call void %dtor.i63.i(ptr nonnull %415)
  br label %skip_dtor.i56.i

skip_dtor.i56.i:                                  ; preds = %call_dtor.i64.i, %read_dtor.i61.i, %lookup_desc.i57.i, %do_free.i53.i
  tail call void @bucle_pool_free(ptr %hdr.i50.i)
  br label %bucle_arc_release.exit65.i

bucle_arc_release.exit65.i:                       ; preds = %skip_dtor.i56.i, %bucle_string_arc_unique.exit49.i
  br i1 %353, label %bucle_arc_release.exit81.i, label %do_release.i.i413

do_release.i.i413:                                ; preds = %bucle_arc_release.exit65.i
  %hdr.i66.i = getelementptr i8, ptr %.unpack, i64 -16
  %rc.i67.i = load i64, ptr %hdr.i66.i, align 4
  %rc1.i68.i = add i64 %rc.i67.i, -1
  store i64 %rc1.i68.i, ptr %hdr.i66.i, align 4
  %443 = icmp eq i64 %rc1.i68.i, 0
  br i1 %443, label %do_free.i69.i, label %bucle_arc_release.exit81.i

do_free.i69.i:                                    ; preds = %do_release.i.i413
  %tidp.i70.i = getelementptr i8, ptr %.unpack, i64 -8
  %tid.i71.i = load i32, ptr %tidp.i70.i, align 4
  %444 = add i32 %tid.i71.i, -1
  %445 = icmp ult i32 %444, 63
  br i1 %445, label %lookup_desc.i73.i, label %skip_dtor.i72.i

lookup_desc.i73.i:                                ; preds = %do_free.i69.i
  %idx.i74.i = zext nneg i32 %tid.i71.i to i64
  %slot.i75.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i74.i
  %desc.i76.i = load ptr, ptr %slot.i75.i, align 8
  %446 = icmp eq ptr %desc.i76.i, null
  br i1 %446, label %skip_dtor.i72.i, label %read_dtor.i77.i

read_dtor.i77.i:                                  ; preds = %lookup_desc.i73.i
  %dtorp.i78.i = getelementptr inbounds nuw i8, ptr %desc.i76.i, i64 16
  %dtor.i79.i = load ptr, ptr %dtorp.i78.i, align 8
  %447 = icmp eq ptr %dtor.i79.i, null
  br i1 %447, label %skip_dtor.i72.i, label %call_dtor.i80.i

call_dtor.i80.i:                                  ; preds = %read_dtor.i77.i
  tail call void %dtor.i79.i(ptr nonnull %.unpack)
  br label %skip_dtor.i72.i

skip_dtor.i72.i:                                  ; preds = %call_dtor.i80.i, %read_dtor.i77.i, %lookup_desc.i73.i, %do_free.i69.i
  tail call void @bucle_pool_free(ptr %hdr.i66.i)
  br label %bucle_arc_release.exit81.i

bucle_arc_release.exit81.i:                       ; preds = %skip_dtor.i72.i, %do_release.i.i413, %bucle_arc_release.exit65.i
  br i1 %355, label %bucle_arc_release.exit98.i, label %do_release.i82.i

do_release.i82.i:                                 ; preds = %bucle_arc_release.exit81.i
  %hdr.i83.i = getelementptr i8, ptr %.unpack4.unpack, i64 -16
  %rc.i84.i = load i64, ptr %hdr.i83.i, align 4
  %rc1.i85.i = add i64 %rc.i84.i, -1
  store i64 %rc1.i85.i, ptr %hdr.i83.i, align 4
  %448 = icmp eq i64 %rc1.i85.i, 0
  br i1 %448, label %do_free.i86.i, label %bucle_arc_release.exit98.i

do_free.i86.i:                                    ; preds = %do_release.i82.i
  %tidp.i87.i = getelementptr i8, ptr %.unpack4.unpack, i64 -8
  %tid.i88.i = load i32, ptr %tidp.i87.i, align 4
  %449 = add i32 %tid.i88.i, -1
  %450 = icmp ult i32 %449, 63
  br i1 %450, label %lookup_desc.i90.i, label %skip_dtor.i89.i

lookup_desc.i90.i:                                ; preds = %do_free.i86.i
  %idx.i91.i = zext nneg i32 %tid.i88.i to i64
  %slot.i92.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i91.i
  %desc.i93.i = load ptr, ptr %slot.i92.i, align 8
  %451 = icmp eq ptr %desc.i93.i, null
  br i1 %451, label %skip_dtor.i89.i, label %read_dtor.i94.i

read_dtor.i94.i:                                  ; preds = %lookup_desc.i90.i
  %dtorp.i95.i = getelementptr inbounds nuw i8, ptr %desc.i93.i, i64 16
  %dtor.i96.i = load ptr, ptr %dtorp.i95.i, align 8
  %452 = icmp eq ptr %dtor.i96.i, null
  br i1 %452, label %skip_dtor.i89.i, label %call_dtor.i97.i

call_dtor.i97.i:                                  ; preds = %read_dtor.i94.i
  tail call void %dtor.i96.i(ptr nonnull %.unpack4.unpack)
  br label %skip_dtor.i89.i

skip_dtor.i89.i:                                  ; preds = %call_dtor.i97.i, %read_dtor.i94.i, %lookup_desc.i90.i, %do_free.i86.i
  tail call void @bucle_pool_free(ptr %hdr.i83.i)
  br label %bucle_arc_release.exit98.i

bucle_arc_release.exit98.i:                       ; preds = %skip_dtor.i89.i, %do_release.i82.i, %bucle_arc_release.exit81.i
  br i1 %357, label %__bucle.src.14.byconstpointer.exit, label %do_release.i99.i

do_release.i99.i:                                 ; preds = %bucle_arc_release.exit98.i
  %hdr.i100.i = getelementptr i8, ptr %.unpack4.unpack6, i64 -16
  %rc.i101.i = load i64, ptr %hdr.i100.i, align 4
  %rc1.i102.i = add i64 %rc.i101.i, -1
  store i64 %rc1.i102.i, ptr %hdr.i100.i, align 4
  %453 = icmp eq i64 %rc1.i102.i, 0
  br i1 %453, label %do_free.i103.i, label %__bucle.src.14.byconstpointer.exit

do_free.i103.i:                                   ; preds = %do_release.i99.i
  %tidp.i104.i = getelementptr i8, ptr %.unpack4.unpack6, i64 -8
  %tid.i105.i = load i32, ptr %tidp.i104.i, align 4
  %454 = add i32 %tid.i105.i, -1
  %455 = icmp ult i32 %454, 63
  br i1 %455, label %lookup_desc.i107.i, label %skip_dtor.i106.i

lookup_desc.i107.i:                               ; preds = %do_free.i103.i
  %idx.i108.i = zext nneg i32 %tid.i105.i to i64
  %slot.i109.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i108.i
  %desc.i110.i = load ptr, ptr %slot.i109.i, align 8
  %456 = icmp eq ptr %desc.i110.i, null
  br i1 %456, label %skip_dtor.i106.i, label %read_dtor.i111.i

read_dtor.i111.i:                                 ; preds = %lookup_desc.i107.i
  %dtorp.i112.i = getelementptr inbounds nuw i8, ptr %desc.i110.i, i64 16
  %dtor.i113.i = load ptr, ptr %dtorp.i112.i, align 8
  %457 = icmp eq ptr %dtor.i113.i, null
  br i1 %457, label %skip_dtor.i106.i, label %call_dtor.i114.i

call_dtor.i114.i:                                 ; preds = %read_dtor.i111.i
  tail call void %dtor.i113.i(ptr nonnull %.unpack4.unpack6)
  br label %skip_dtor.i106.i

skip_dtor.i106.i:                                 ; preds = %call_dtor.i114.i, %read_dtor.i111.i, %lookup_desc.i107.i, %do_free.i103.i
  tail call void @bucle_pool_free(ptr %hdr.i100.i)
  br label %__bucle.src.14.byconstpointer.exit

__bucle.src.14.byconstpointer.exit:               ; preds = %bucle_arc_release.exit98.i, %do_release.i99.i, %skip_dtor.i106.i
  %458 = load ptr, ptr @__bucle.src.1.s, align 8
  %459 = icmp eq ptr %458, null
  br i1 %459, label %write_cstr.exit, label %460

460:                                              ; preds = %__bucle.src.14.byconstpointer.exit
  %461 = getelementptr inbounds nuw i8, ptr %458, i64 16
  %462 = load ptr, ptr %461, align 8, !tbaa !18
  br label %write_cstr.exit

write_cstr.exit:                                  ; preds = %__bucle.src.14.byconstpointer.exit, %460
  %463 = phi ptr [ %462, %460 ], [ @kPascalEmptyStringData, %__bucle.src.14.byconstpointer.exit ]
  %464 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.33, ptr noundef %463) #29
  %putchar.i = tail call i32 @putchar(i32 10)
  %465 = load ptr, ptr @__bucle.src.1.h, align 16
  %466 = icmp eq ptr %465, null
  br i1 %466, label %write_cstr.exit438, label %467

467:                                              ; preds = %write_cstr.exit
  %468 = getelementptr inbounds nuw i8, ptr %465, i64 16
  %469 = load ptr, ptr %468, align 8, !tbaa !18
  br label %write_cstr.exit438

write_cstr.exit438:                               ; preds = %write_cstr.exit, %467
  %470 = phi ptr [ %469, %467 ], [ @kPascalEmptyStringData, %write_cstr.exit ]
  %471 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.33, ptr noundef %470) #29
  %putchar.i439 = tail call i32 @putchar(i32 10)
  %472 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.h, i64 8), align 8
  %473 = icmp eq ptr %472, null
  br i1 %473, label %write_cstr.exit440, label %474

474:                                              ; preds = %write_cstr.exit438
  %475 = getelementptr inbounds nuw i8, ptr %472, i64 16
  %476 = load ptr, ptr %475, align 8, !tbaa !18
  br label %write_cstr.exit440

write_cstr.exit440:                               ; preds = %write_cstr.exit438, %474
  %477 = phi ptr [ %476, %474 ], [ @kPascalEmptyStringData, %write_cstr.exit438 ]
  %478 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.33, ptr noundef %477) #29
  %putchar.i441 = tail call i32 @putchar(i32 10)
  %479 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.3.arr, i64 8), align 8
  %480 = icmp eq ptr %479, null
  br i1 %480, label %write_cstr.exit442, label %481

481:                                              ; preds = %write_cstr.exit440
  %482 = getelementptr inbounds nuw i8, ptr %479, i64 16
  %483 = load ptr, ptr %482, align 8, !tbaa !18
  br label %write_cstr.exit442

write_cstr.exit442:                               ; preds = %write_cstr.exit440, %481
  %484 = phi ptr [ %483, %481 ], [ @kPascalEmptyStringData, %write_cstr.exit440 ]
  %485 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.33, ptr noundef %484) #29
  %putchar.i443 = tail call i32 @putchar(i32 10)
  %486 = load ptr, ptr @__bucle.src.1.q, align 8
  %487 = load ptr, ptr %486, align 8
  %488 = icmp eq ptr %487, null
  br i1 %488, label %write_cstr.exit444, label %489

489:                                              ; preds = %write_cstr.exit442
  %490 = getelementptr inbounds nuw i8, ptr %487, i64 16
  %491 = load ptr, ptr %490, align 8, !tbaa !18
  br label %write_cstr.exit444

write_cstr.exit444:                               ; preds = %write_cstr.exit442, %489
  %492 = phi ptr [ %491, %489 ], [ @kPascalEmptyStringData, %write_cstr.exit442 ]
  %493 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.33, ptr noundef %492) #29
  %putchar.i445 = tail call i32 @putchar(i32 10)
  %494 = load ptr, ptr @__bucle.src.1.q, align 8
  %495 = getelementptr inbounds nuw i8, ptr %494, i64 16
  %496 = load ptr, ptr %495, align 8
  %497 = icmp eq ptr %496, null
  br i1 %497, label %write_cstr.exit446, label %498

498:                                              ; preds = %write_cstr.exit444
  %499 = getelementptr inbounds nuw i8, ptr %496, i64 16
  %500 = load ptr, ptr %499, align 8, !tbaa !18
  br label %write_cstr.exit446

write_cstr.exit446:                               ; preds = %write_cstr.exit444, %498
  %501 = phi ptr [ %500, %498 ], [ @kPascalEmptyStringData, %write_cstr.exit444 ]
  %502 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.33, ptr noundef %501) #29
  %putchar.i447 = tail call i32 @putchar(i32 10)
  %503 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.h, i64 24), align 8
  %504 = load ptr, ptr %503, align 8
  %505 = icmp eq ptr %504, null
  br i1 %505, label %write_cstr.exit448, label %506

506:                                              ; preds = %write_cstr.exit446
  %507 = getelementptr inbounds nuw i8, ptr %504, i64 16
  %508 = load ptr, ptr %507, align 8, !tbaa !18
  br label %write_cstr.exit448

write_cstr.exit448:                               ; preds = %write_cstr.exit446, %506
  %509 = phi ptr [ %508, %506 ], [ @kPascalEmptyStringData, %write_cstr.exit446 ]
  %510 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.33, ptr noundef %509) #29
  %putchar.i449 = tail call i32 @putchar(i32 10)
  %511 = load ptr, ptr @__bucle.src.1.q, align 8
  %512 = icmp eq ptr %511, null
  br i1 %512, label %dispose.done5, label %dispose.release4

dispose.release4:                                 ; preds = %write_cstr.exit448
  %513 = load ptr, ptr %511, align 8
  %514 = icmp eq ptr %513, null
  br i1 %514, label %bucle_arc_release.exit466, label %do_release.i450

do_release.i450:                                  ; preds = %dispose.release4
  %hdr.i451 = getelementptr i8, ptr %513, i64 -16
  %rc.i452 = load i64, ptr %hdr.i451, align 4
  %rc1.i453 = add i64 %rc.i452, -1
  store i64 %rc1.i453, ptr %hdr.i451, align 4
  %515 = icmp eq i64 %rc1.i453, 0
  br i1 %515, label %do_free.i454, label %bucle_arc_release.exit466

do_free.i454:                                     ; preds = %do_release.i450
  %tidp.i455 = getelementptr i8, ptr %513, i64 -8
  %tid.i456 = load i32, ptr %tidp.i455, align 4
  %516 = add i32 %tid.i456, -1
  %517 = icmp ult i32 %516, 63
  br i1 %517, label %lookup_desc.i458, label %skip_dtor.i457

lookup_desc.i458:                                 ; preds = %do_free.i454
  %idx.i459 = zext nneg i32 %tid.i456 to i64
  %slot.i460 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i459
  %desc.i461 = load ptr, ptr %slot.i460, align 8
  %518 = icmp eq ptr %desc.i461, null
  br i1 %518, label %skip_dtor.i457, label %read_dtor.i462

read_dtor.i462:                                   ; preds = %lookup_desc.i458
  %dtorp.i463 = getelementptr inbounds nuw i8, ptr %desc.i461, i64 16
  %dtor.i464 = load ptr, ptr %dtorp.i463, align 8
  %519 = icmp eq ptr %dtor.i464, null
  br i1 %519, label %skip_dtor.i457, label %call_dtor.i465

call_dtor.i465:                                   ; preds = %read_dtor.i462
  tail call void %dtor.i464(ptr nonnull %513)
  br label %skip_dtor.i457

skip_dtor.i457:                                   ; preds = %call_dtor.i465, %read_dtor.i462, %lookup_desc.i458, %do_free.i454
  tail call void @bucle_pool_free(ptr %hdr.i451)
  br label %bucle_arc_release.exit466

bucle_arc_release.exit466:                        ; preds = %dispose.release4, %do_release.i450, %skip_dtor.i457
  %520 = getelementptr inbounds nuw i8, ptr %511, i64 8
  %521 = load ptr, ptr %520, align 8
  %522 = icmp eq ptr %521, null
  br i1 %522, label %bucle_arc_release.exit483, label %do_release.i467

do_release.i467:                                  ; preds = %bucle_arc_release.exit466
  %hdr.i468 = getelementptr i8, ptr %521, i64 -16
  %rc.i469 = load i64, ptr %hdr.i468, align 4
  %rc1.i470 = add i64 %rc.i469, -1
  store i64 %rc1.i470, ptr %hdr.i468, align 4
  %523 = icmp eq i64 %rc1.i470, 0
  br i1 %523, label %do_free.i471, label %bucle_arc_release.exit483

do_free.i471:                                     ; preds = %do_release.i467
  %tidp.i472 = getelementptr i8, ptr %521, i64 -8
  %tid.i473 = load i32, ptr %tidp.i472, align 4
  %524 = add i32 %tid.i473, -1
  %525 = icmp ult i32 %524, 63
  br i1 %525, label %lookup_desc.i475, label %skip_dtor.i474

lookup_desc.i475:                                 ; preds = %do_free.i471
  %idx.i476 = zext nneg i32 %tid.i473 to i64
  %slot.i477 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i476
  %desc.i478 = load ptr, ptr %slot.i477, align 8
  %526 = icmp eq ptr %desc.i478, null
  br i1 %526, label %skip_dtor.i474, label %read_dtor.i479

read_dtor.i479:                                   ; preds = %lookup_desc.i475
  %dtorp.i480 = getelementptr inbounds nuw i8, ptr %desc.i478, i64 16
  %dtor.i481 = load ptr, ptr %dtorp.i480, align 8
  %527 = icmp eq ptr %dtor.i481, null
  br i1 %527, label %skip_dtor.i474, label %call_dtor.i482

call_dtor.i482:                                   ; preds = %read_dtor.i479
  tail call void %dtor.i481(ptr nonnull %521)
  br label %skip_dtor.i474

skip_dtor.i474:                                   ; preds = %call_dtor.i482, %read_dtor.i479, %lookup_desc.i475, %do_free.i471
  tail call void @bucle_pool_free(ptr %hdr.i468)
  br label %bucle_arc_release.exit483

bucle_arc_release.exit483:                        ; preds = %bucle_arc_release.exit466, %do_release.i467, %skip_dtor.i474
  %528 = getelementptr inbounds nuw i8, ptr %511, i64 16
  %529 = load ptr, ptr %528, align 8
  %530 = icmp eq ptr %529, null
  br i1 %530, label %dispose.done5, label %do_release.i484

do_release.i484:                                  ; preds = %bucle_arc_release.exit483
  %hdr.i485 = getelementptr i8, ptr %529, i64 -16
  %rc.i486 = load i64, ptr %hdr.i485, align 4
  %rc1.i487 = add i64 %rc.i486, -1
  store i64 %rc1.i487, ptr %hdr.i485, align 4
  %531 = icmp eq i64 %rc1.i487, 0
  br i1 %531, label %do_free.i488, label %dispose.done5

do_free.i488:                                     ; preds = %do_release.i484
  %tidp.i489 = getelementptr i8, ptr %529, i64 -8
  %tid.i490 = load i32, ptr %tidp.i489, align 4
  %532 = add i32 %tid.i490, -1
  %533 = icmp ult i32 %532, 63
  br i1 %533, label %lookup_desc.i492, label %skip_dtor.i491

lookup_desc.i492:                                 ; preds = %do_free.i488
  %idx.i493 = zext nneg i32 %tid.i490 to i64
  %slot.i494 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i493
  %desc.i495 = load ptr, ptr %slot.i494, align 8
  %534 = icmp eq ptr %desc.i495, null
  br i1 %534, label %skip_dtor.i491, label %read_dtor.i496

read_dtor.i496:                                   ; preds = %lookup_desc.i492
  %dtorp.i497 = getelementptr inbounds nuw i8, ptr %desc.i495, i64 16
  %dtor.i498 = load ptr, ptr %dtorp.i497, align 8
  %535 = icmp eq ptr %dtor.i498, null
  br i1 %535, label %skip_dtor.i491, label %call_dtor.i499

call_dtor.i499:                                   ; preds = %read_dtor.i496
  tail call void %dtor.i498(ptr nonnull %529)
  br label %skip_dtor.i491

skip_dtor.i491:                                   ; preds = %call_dtor.i499, %read_dtor.i496, %lookup_desc.i492, %do_free.i488
  tail call void @bucle_pool_free(ptr %hdr.i485)
  br label %dispose.done5

dispose.done5:                                    ; preds = %skip_dtor.i491, %do_release.i484, %bucle_arc_release.exit483, %write_cstr.exit448
  tail call void @bucle_pool_free(ptr %511)
  %536 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.h, i64 24), align 8
  %537 = icmp eq ptr %536, null
  br i1 %537, label %dispose.done7, label %dispose.release6

dispose.release6:                                 ; preds = %dispose.done5
  %538 = load ptr, ptr %536, align 8
  %539 = icmp eq ptr %538, null
  br i1 %539, label %dispose.done7, label %do_release.i501

do_release.i501:                                  ; preds = %dispose.release6
  %hdr.i502 = getelementptr i8, ptr %538, i64 -16
  %rc.i503 = load i64, ptr %hdr.i502, align 4
  %rc1.i504 = add i64 %rc.i503, -1
  store i64 %rc1.i504, ptr %hdr.i502, align 4
  %540 = icmp eq i64 %rc1.i504, 0
  br i1 %540, label %do_free.i505, label %dispose.done7

do_free.i505:                                     ; preds = %do_release.i501
  %tidp.i506 = getelementptr i8, ptr %538, i64 -8
  %tid.i507 = load i32, ptr %tidp.i506, align 4
  %541 = add i32 %tid.i507, -1
  %542 = icmp ult i32 %541, 63
  br i1 %542, label %lookup_desc.i509, label %skip_dtor.i508

lookup_desc.i509:                                 ; preds = %do_free.i505
  %idx.i510 = zext nneg i32 %tid.i507 to i64
  %slot.i511 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i510
  %desc.i512 = load ptr, ptr %slot.i511, align 8
  %543 = icmp eq ptr %desc.i512, null
  br i1 %543, label %skip_dtor.i508, label %read_dtor.i513

read_dtor.i513:                                   ; preds = %lookup_desc.i509
  %dtorp.i514 = getelementptr inbounds nuw i8, ptr %desc.i512, i64 16
  %dtor.i515 = load ptr, ptr %dtorp.i514, align 8
  %544 = icmp eq ptr %dtor.i515, null
  br i1 %544, label %skip_dtor.i508, label %call_dtor.i516

call_dtor.i516:                                   ; preds = %read_dtor.i513
  tail call void %dtor.i515(ptr nonnull %538)
  br label %skip_dtor.i508

skip_dtor.i508:                                   ; preds = %call_dtor.i516, %read_dtor.i513, %lookup_desc.i509, %do_free.i505
  tail call void @bucle_pool_free(ptr %hdr.i502)
  br label %dispose.done7

dispose.done7:                                    ; preds = %skip_dtor.i508, %do_release.i501, %dispose.release6, %dispose.done5
  tail call void @bucle_pool_free(ptr %536)
  %545 = load ptr, ptr @__bucle.src.1.s, align 8
  %546 = icmp eq ptr %545, null
  br i1 %546, label %bucle_arc_release.exit534, label %do_release.i518

do_release.i518:                                  ; preds = %dispose.done7
  %hdr.i519 = getelementptr i8, ptr %545, i64 -16
  %rc.i520 = load i64, ptr %hdr.i519, align 4
  %rc1.i521 = add i64 %rc.i520, -1
  store i64 %rc1.i521, ptr %hdr.i519, align 4
  %547 = icmp eq i64 %rc1.i521, 0
  br i1 %547, label %do_free.i522, label %bucle_arc_release.exit534

do_free.i522:                                     ; preds = %do_release.i518
  %tidp.i523 = getelementptr i8, ptr %545, i64 -8
  %tid.i524 = load i32, ptr %tidp.i523, align 4
  %548 = add i32 %tid.i524, -1
  %549 = icmp ult i32 %548, 63
  br i1 %549, label %lookup_desc.i526, label %skip_dtor.i525

lookup_desc.i526:                                 ; preds = %do_free.i522
  %idx.i527 = zext nneg i32 %tid.i524 to i64
  %slot.i528 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i527
  %desc.i529 = load ptr, ptr %slot.i528, align 8
  %550 = icmp eq ptr %desc.i529, null
  br i1 %550, label %skip_dtor.i525, label %read_dtor.i530

read_dtor.i530:                                   ; preds = %lookup_desc.i526
  %dtorp.i531 = getelementptr inbounds nuw i8, ptr %desc.i529, i64 16
  %dtor.i532 = load ptr, ptr %dtorp.i531, align 8
  %551 = icmp eq ptr %dtor.i532, null
  br i1 %551, label %skip_dtor.i525, label %call_dtor.i533

call_dtor.i533:                                   ; preds = %read_dtor.i530
  tail call void %dtor.i532(ptr nonnull %545)
  br label %skip_dtor.i525

skip_dtor.i525:                                   ; preds = %call_dtor.i533, %read_dtor.i530, %lookup_desc.i526, %do_free.i522
  tail call void @bucle_pool_free(ptr %hdr.i519)
  br label %bucle_arc_release.exit534

bucle_arc_release.exit534:                        ; preds = %dispose.done7, %do_release.i518, %skip_dtor.i525
  %552 = load ptr, ptr @__bucle.src.1.h, align 16
  %553 = icmp eq ptr %552, null
  br i1 %553, label %bucle_arc_release.exit551, label %do_release.i535

do_release.i535:                                  ; preds = %bucle_arc_release.exit534
  %hdr.i536 = getelementptr i8, ptr %552, i64 -16
  %rc.i537 = load i64, ptr %hdr.i536, align 4
  %rc1.i538 = add i64 %rc.i537, -1
  store i64 %rc1.i538, ptr %hdr.i536, align 4
  %554 = icmp eq i64 %rc1.i538, 0
  br i1 %554, label %do_free.i539, label %bucle_arc_release.exit551

do_free.i539:                                     ; preds = %do_release.i535
  %tidp.i540 = getelementptr i8, ptr %552, i64 -8
  %tid.i541 = load i32, ptr %tidp.i540, align 4
  %555 = add i32 %tid.i541, -1
  %556 = icmp ult i32 %555, 63
  br i1 %556, label %lookup_desc.i543, label %skip_dtor.i542

lookup_desc.i543:                                 ; preds = %do_free.i539
  %idx.i544 = zext nneg i32 %tid.i541 to i64
  %slot.i545 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i544
  %desc.i546 = load ptr, ptr %slot.i545, align 8
  %557 = icmp eq ptr %desc.i546, null
  br i1 %557, label %skip_dtor.i542, label %read_dtor.i547

read_dtor.i547:                                   ; preds = %lookup_desc.i543
  %dtorp.i548 = getelementptr inbounds nuw i8, ptr %desc.i546, i64 16
  %dtor.i549 = load ptr, ptr %dtorp.i548, align 8
  %558 = icmp eq ptr %dtor.i549, null
  br i1 %558, label %skip_dtor.i542, label %call_dtor.i550

call_dtor.i550:                                   ; preds = %read_dtor.i547
  tail call void %dtor.i549(ptr nonnull %552)
  br label %skip_dtor.i542

skip_dtor.i542:                                   ; preds = %call_dtor.i550, %read_dtor.i547, %lookup_desc.i543, %do_free.i539
  tail call void @bucle_pool_free(ptr %hdr.i536)
  br label %bucle_arc_release.exit551

bucle_arc_release.exit551:                        ; preds = %bucle_arc_release.exit534, %do_release.i535, %skip_dtor.i542
  %559 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.h, i64 8), align 8
  %560 = icmp eq ptr %559, null
  br i1 %560, label %bucle_arc_release.exit568, label %do_release.i552

do_release.i552:                                  ; preds = %bucle_arc_release.exit551
  %hdr.i553 = getelementptr i8, ptr %559, i64 -16
  %rc.i554 = load i64, ptr %hdr.i553, align 4
  %rc1.i555 = add i64 %rc.i554, -1
  store i64 %rc1.i555, ptr %hdr.i553, align 4
  %561 = icmp eq i64 %rc1.i555, 0
  br i1 %561, label %do_free.i556, label %bucle_arc_release.exit568

do_free.i556:                                     ; preds = %do_release.i552
  %tidp.i557 = getelementptr i8, ptr %559, i64 -8
  %tid.i558 = load i32, ptr %tidp.i557, align 4
  %562 = add i32 %tid.i558, -1
  %563 = icmp ult i32 %562, 63
  br i1 %563, label %lookup_desc.i560, label %skip_dtor.i559

lookup_desc.i560:                                 ; preds = %do_free.i556
  %idx.i561 = zext nneg i32 %tid.i558 to i64
  %slot.i562 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i561
  %desc.i563 = load ptr, ptr %slot.i562, align 8
  %564 = icmp eq ptr %desc.i563, null
  br i1 %564, label %skip_dtor.i559, label %read_dtor.i564

read_dtor.i564:                                   ; preds = %lookup_desc.i560
  %dtorp.i565 = getelementptr inbounds nuw i8, ptr %desc.i563, i64 16
  %dtor.i566 = load ptr, ptr %dtorp.i565, align 8
  %565 = icmp eq ptr %dtor.i566, null
  br i1 %565, label %skip_dtor.i559, label %call_dtor.i567

call_dtor.i567:                                   ; preds = %read_dtor.i564
  tail call void %dtor.i566(ptr nonnull %559)
  br label %skip_dtor.i559

skip_dtor.i559:                                   ; preds = %call_dtor.i567, %read_dtor.i564, %lookup_desc.i560, %do_free.i556
  tail call void @bucle_pool_free(ptr %hdr.i553)
  br label %bucle_arc_release.exit568

bucle_arc_release.exit568:                        ; preds = %bucle_arc_release.exit551, %do_release.i552, %skip_dtor.i559
  %566 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.h, i64 16), align 16
  %567 = icmp eq ptr %566, null
  br i1 %567, label %bucle_arc_release.exit585, label %do_release.i569

do_release.i569:                                  ; preds = %bucle_arc_release.exit568
  %hdr.i570 = getelementptr i8, ptr %566, i64 -16
  %rc.i571 = load i64, ptr %hdr.i570, align 4
  %rc1.i572 = add i64 %rc.i571, -1
  store i64 %rc1.i572, ptr %hdr.i570, align 4
  %568 = icmp eq i64 %rc1.i572, 0
  br i1 %568, label %do_free.i573, label %bucle_arc_release.exit585

do_free.i573:                                     ; preds = %do_release.i569
  %tidp.i574 = getelementptr i8, ptr %566, i64 -8
  %tid.i575 = load i32, ptr %tidp.i574, align 4
  %569 = add i32 %tid.i575, -1
  %570 = icmp ult i32 %569, 63
  br i1 %570, label %lookup_desc.i577, label %skip_dtor.i576

lookup_desc.i577:                                 ; preds = %do_free.i573
  %idx.i578 = zext nneg i32 %tid.i575 to i64
  %slot.i579 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i578
  %desc.i580 = load ptr, ptr %slot.i579, align 8
  %571 = icmp eq ptr %desc.i580, null
  br i1 %571, label %skip_dtor.i576, label %read_dtor.i581

read_dtor.i581:                                   ; preds = %lookup_desc.i577
  %dtorp.i582 = getelementptr inbounds nuw i8, ptr %desc.i580, i64 16
  %dtor.i583 = load ptr, ptr %dtorp.i582, align 8
  %572 = icmp eq ptr %dtor.i583, null
  br i1 %572, label %skip_dtor.i576, label %call_dtor.i584

call_dtor.i584:                                   ; preds = %read_dtor.i581
  tail call void %dtor.i583(ptr nonnull %566)
  br label %skip_dtor.i576

skip_dtor.i576:                                   ; preds = %call_dtor.i584, %read_dtor.i581, %lookup_desc.i577, %do_free.i573
  tail call void @bucle_pool_free(ptr %hdr.i570)
  br label %bucle_arc_release.exit585

bucle_arc_release.exit585:                        ; preds = %bucle_arc_release.exit568, %do_release.i569, %skip_dtor.i576
  %573 = load ptr, ptr @__bucle.src.3.arr, align 8
  %574 = icmp eq ptr %573, null
  br i1 %574, label %bucle_arc_release.exit602, label %do_release.i586

do_release.i586:                                  ; preds = %bucle_arc_release.exit585
  %hdr.i587 = getelementptr i8, ptr %573, i64 -16
  %rc.i588 = load i64, ptr %hdr.i587, align 4
  %rc1.i589 = add i64 %rc.i588, -1
  store i64 %rc1.i589, ptr %hdr.i587, align 4
  %575 = icmp eq i64 %rc1.i589, 0
  br i1 %575, label %do_free.i590, label %bucle_arc_release.exit602

do_free.i590:                                     ; preds = %do_release.i586
  %tidp.i591 = getelementptr i8, ptr %573, i64 -8
  %tid.i592 = load i32, ptr %tidp.i591, align 4
  %576 = add i32 %tid.i592, -1
  %577 = icmp ult i32 %576, 63
  br i1 %577, label %lookup_desc.i594, label %skip_dtor.i593

lookup_desc.i594:                                 ; preds = %do_free.i590
  %idx.i595 = zext nneg i32 %tid.i592 to i64
  %slot.i596 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i595
  %desc.i597 = load ptr, ptr %slot.i596, align 8
  %578 = icmp eq ptr %desc.i597, null
  br i1 %578, label %skip_dtor.i593, label %read_dtor.i598

read_dtor.i598:                                   ; preds = %lookup_desc.i594
  %dtorp.i599 = getelementptr inbounds nuw i8, ptr %desc.i597, i64 16
  %dtor.i600 = load ptr, ptr %dtorp.i599, align 8
  %579 = icmp eq ptr %dtor.i600, null
  br i1 %579, label %skip_dtor.i593, label %call_dtor.i601

call_dtor.i601:                                   ; preds = %read_dtor.i598
  tail call void %dtor.i600(ptr nonnull %573)
  br label %skip_dtor.i593

skip_dtor.i593:                                   ; preds = %call_dtor.i601, %read_dtor.i598, %lookup_desc.i594, %do_free.i590
  tail call void @bucle_pool_free(ptr %hdr.i587)
  br label %bucle_arc_release.exit602

bucle_arc_release.exit602:                        ; preds = %bucle_arc_release.exit585, %do_release.i586, %skip_dtor.i593
  %580 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.3.arr, i64 8), align 8
  %581 = icmp eq ptr %580, null
  br i1 %581, label %bucle_arc_release.exit619, label %do_release.i603

do_release.i603:                                  ; preds = %bucle_arc_release.exit602
  %hdr.i604 = getelementptr i8, ptr %580, i64 -16
  %rc.i605 = load i64, ptr %hdr.i604, align 4
  %rc1.i606 = add i64 %rc.i605, -1
  store i64 %rc1.i606, ptr %hdr.i604, align 4
  %582 = icmp eq i64 %rc1.i606, 0
  br i1 %582, label %do_free.i607, label %bucle_arc_release.exit619

do_free.i607:                                     ; preds = %do_release.i603
  %tidp.i608 = getelementptr i8, ptr %580, i64 -8
  %tid.i609 = load i32, ptr %tidp.i608, align 4
  %583 = add i32 %tid.i609, -1
  %584 = icmp ult i32 %583, 63
  br i1 %584, label %lookup_desc.i611, label %skip_dtor.i610

lookup_desc.i611:                                 ; preds = %do_free.i607
  %idx.i612 = zext nneg i32 %tid.i609 to i64
  %slot.i613 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i612
  %desc.i614 = load ptr, ptr %slot.i613, align 8
  %585 = icmp eq ptr %desc.i614, null
  br i1 %585, label %skip_dtor.i610, label %read_dtor.i615

read_dtor.i615:                                   ; preds = %lookup_desc.i611
  %dtorp.i616 = getelementptr inbounds nuw i8, ptr %desc.i614, i64 16
  %dtor.i617 = load ptr, ptr %dtorp.i616, align 8
  %586 = icmp eq ptr %dtor.i617, null
  br i1 %586, label %skip_dtor.i610, label %call_dtor.i618

call_dtor.i618:                                   ; preds = %read_dtor.i615
  tail call void %dtor.i617(ptr nonnull %580)
  br label %skip_dtor.i610

skip_dtor.i610:                                   ; preds = %call_dtor.i618, %read_dtor.i615, %lookup_desc.i611, %do_free.i607
  tail call void @bucle_pool_free(ptr %hdr.i604)
  br label %bucle_arc_release.exit619

bucle_arc_release.exit619:                        ; preds = %bucle_arc_release.exit602, %do_release.i603, %skip_dtor.i610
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

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #4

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

; Function Attrs: nofree nounwind uwtable
define dso_local nonnull ptr @pascal_string_ensure(ptr noundef readnone captures(address_is_null, ret: address, provenance) %0) local_unnamed_addr #7 {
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #29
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

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smax.i64(i64, i64) #14

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smin.i64(i64, i64) #14

; Function Attrs: nounwind uwtable
define dso_local void @pascal_string_insert(ptr noundef readonly captures(address_is_null) %0, ptr noundef captures(address) %1, i64 noundef %2) local_unnamed_addr #13 {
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
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.1, i64 noundef %23) #29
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
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.1, i64 noundef range(i64 0, -15) %28) #29
  unreachable

36:                                               ; preds = %34
  %37 = tail call i64 @llvm.umax.i64(i64 range(i64 0, -15) %28, i64 1)
  %38 = tail call ptr @bucle_pool_malloc(i64 noundef range(i64 0, -15) %37) #30
  %39 = icmp eq ptr %38, null
  br i1 %39, label %40, label %41

40:                                               ; preds = %36
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.1) #29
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
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.1, i64 noundef range(i64 0, -15) %28) #29
  unreachable

47:                                               ; preds = %45
  %48 = tail call range(i64 0, -15) i64 @llvm.umax.i64(i64 range(i64 0, -15) %28, i64 1)
  %49 = tail call ptr @bucle_pool_realloc(ptr noundef %30, i64 noundef range(i64 0, -15) %48) #31
  %50 = icmp eq ptr %49, null
  br i1 %50, label %51, label %52

51:                                               ; preds = %47
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.1) #29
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
declare void @llvm.memmove.p0.p0.i64(ptr writeonly captures(none), ptr readonly captures(none), i64, i1 immarg) #10

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @pascal_string_delete(ptr noundef captures(address_is_null) %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #16 {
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
define dso_local void @write_cstr(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #9 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %6, label %3

3:                                                ; preds = %1
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %5 = load ptr, ptr %4, align 8, !tbaa !18
  br label %6

6:                                                ; preds = %1, %3
  %7 = phi ptr [ %5, %3 ], [ @kPascalEmptyStringData, %1 ]
  %8 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.33, ptr noundef %7) #29
  ret void
}

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #17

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

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #21 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.33, ptr noundef nonnull @.str.18) #29
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.33, ptr noundef %0) #29
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #32
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #21 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.33, ptr noundef nonnull @.str.2.31) #29
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.33, ptr noundef %0) #29
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.33, ptr noundef nonnull @.str.3.21) #29
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.24, i64 noundef %1) #29
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.42)
  tail call void @exit(i32 noundef 1) #32
  unreachable
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias ptr @bucle_pool_malloc(i64 noundef %0) local_unnamed_addr #22 {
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
  tail call fastcc void @pool_foreign_block(ptr noundef nonnull @.str.29) #33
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
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.33, ptr noundef nonnull @.str.2.31) #29
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.33, ptr noundef %0) #29
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.43)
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
  tail call fastcc void @pool_foreign_block(ptr noundef nonnull @.str.1.30) #33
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
attributes #1 = { nofree nounwind uwtable }
attributes #2 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable }
attributes #3 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" }
attributes #4 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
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
attributes #16 = { mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #17 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #18 = { nofree noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #19 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #20 = { nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #21 = { cold nofree noreturn nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #22 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(readwrite, target_mem0: none, target_mem1: none) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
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
