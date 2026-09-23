; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@.str.lit.12 = private unnamed_addr constant [6 x i8] c"Hello\00", align 1
@.str.lit.15 = private unnamed_addr constant [8 x i8] c", world\00", align 1
@.str.lit.40 = private unnamed_addr constant [6 x i8] c"world\00", align 1
@.str.lit.48 = private unnamed_addr constant [4 x i8] c"xyz\00", align 1
@.str.lit.51 = private unnamed_addr constant [13 x i8] c"Hello, world\00", align 1
@kPascalStringTypeId = internal unnamed_addr global i32 0, align 4
@kPascalStringDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str, i64 24, ptr @pascal_string_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str = private unnamed_addr constant [7 x i8] c"string\00", align 1
@kPascalEmptyStringData = internal global [1 x i8] zeroinitializer, align 1
@.str.15 = private unnamed_addr constant [34 x i8] c"runtime error: out of memory in '\00", align 1
@.str.2.17 = private unnamed_addr constant [17 x i8] c"runtime error: '\00", align 1
@.str.3 = private unnamed_addr constant [15 x i8] c"' cannot hold \00", align 1
@.str.5 = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@.fmt.i64 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat
@.bucle_arc_site = private unnamed_addr constant [18 x i8] c"ARC type registry\00", align 1
@str = private unnamed_addr constant [2 x i8] c"'\00", align 1
@str.22 = private unnamed_addr constant [10 x i8] c" elements\00", align 1

define noundef i32 @main() local_unnamed_addr {
entry:
  %0 = load i32, ptr @kPascalStringTypeId, align 4, !tbaa !5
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
  store i32 %count.i.i, ptr @kPascalStringTypeId, align 4, !tbaa !5
  br label %pascal_strings_init.exit

pascal_strings_init.exit:                         ; preds = %entry, %bucle_arc_register_type.exit.i
  %6 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 5)
  %7 = getelementptr inbounds nuw i8, ptr %6, i64 16
  %8 = load ptr, ptr %7, align 8, !tbaa !14
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(5) %8, ptr noundef nonnull align 1 dereferenceable(5) @.str.lit.12, i64 5, i1 false)
  %9 = load ptr, ptr %7, align 8, !tbaa !14
  %10 = getelementptr inbounds nuw i8, ptr %9, i64 5
  store i8 0, ptr %10, align 1, !tbaa !19
  store i64 5, ptr %6, align 8, !tbaa !20
  %hdr.i = getelementptr i8, ptr %6, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 8
  %11 = icmp eq i64 %rc.i, 0
  br i1 %11, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %pascal_strings_init.exit
  %tidp.i = getelementptr i8, ptr %6, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %12 = add i32 %tid.i, -1
  %13 = icmp ult i32 %12, 63
  br i1 %13, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %14 = icmp eq ptr %desc.i, null
  br i1 %14, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %15 = icmp eq ptr %dtor.i, null
  br i1 %15, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %6)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @free(ptr %hdr.i)
  %.pre = load i64, ptr %6, align 8, !tbaa !20
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %pascal_strings_init.exit, %skip_dtor.i
  %16 = phi i64 [ 5, %pascal_strings_init.exit ], [ %.pre, %skip_dtor.i ]
  %17 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %16)
  %putchar.i = tail call i32 @putchar(i32 10)
  %18 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 5)
  %19 = getelementptr inbounds nuw i8, ptr %18, i64 16
  %20 = load ptr, ptr %19, align 8, !tbaa !14
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(5) %20, ptr noundef nonnull align 1 dereferenceable(5) @.str.lit.12, i64 5, i1 false)
  %21 = load ptr, ptr %19, align 8, !tbaa !14
  %22 = getelementptr inbounds nuw i8, ptr %21, i64 5
  store i8 0, ptr %22, align 1, !tbaa !19
  store i64 5, ptr %18, align 8, !tbaa !20
  %23 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 7)
  %24 = getelementptr inbounds nuw i8, ptr %23, i64 16
  %25 = load ptr, ptr %24, align 8, !tbaa !14
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(7) %25, ptr noundef nonnull align 1 dereferenceable(7) @.str.lit.15, i64 7, i1 false)
  %26 = load ptr, ptr %24, align 8, !tbaa !14
  %27 = getelementptr inbounds nuw i8, ptr %26, i64 7
  store i8 0, ptr %27, align 1, !tbaa !19
  store i64 7, ptr %23, align 8, !tbaa !20
  %28 = load i64, ptr %18, align 8, !tbaa !20
  %29 = add i64 %28, 7
  %30 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %29)
  %31 = getelementptr inbounds nuw i8, ptr %30, i64 16
  %32 = load ptr, ptr %31, align 8, !tbaa !14
  %33 = load ptr, ptr %19, align 8, !tbaa !14
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %32, ptr align 1 %33, i64 %28, i1 false)
  %34 = load ptr, ptr %31, align 8, !tbaa !14
  %35 = load ptr, ptr %24, align 8, !tbaa !14
  %36 = getelementptr inbounds i8, ptr %34, i64 %28
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(7) %36, ptr noundef nonnull align 1 dereferenceable(7) %35, i64 7, i1 false)
  %37 = load ptr, ptr %31, align 8, !tbaa !14
  %38 = getelementptr inbounds i8, ptr %37, i64 %29
  store i8 0, ptr %38, align 1, !tbaa !19
  store i64 %29, ptr %30, align 8, !tbaa !20
  %hdr.i13 = getelementptr i8, ptr %30, i64 -16
  %rc.i14 = load i64, ptr %hdr.i13, align 8
  %39 = add i64 %rc.i14, 1
  store i64 %39, ptr %hdr.i13, align 8
  %rc.i16 = load i64, ptr %hdr.i, align 4
  %rc1.i17 = add i64 %rc.i16, -1
  store i64 %rc1.i17, ptr %hdr.i, align 4
  %40 = icmp eq i64 %rc1.i17, 0
  br i1 %40, label %do_free.i18, label %bucle_arc_release.exit30

do_free.i18:                                      ; preds = %bucle_arc_release.exit
  %tidp.i19 = getelementptr i8, ptr %6, i64 -8
  %tid.i20 = load i32, ptr %tidp.i19, align 4
  %41 = add i32 %tid.i20, -1
  %42 = icmp ult i32 %41, 63
  br i1 %42, label %lookup_desc.i22, label %skip_dtor.i21

lookup_desc.i22:                                  ; preds = %do_free.i18
  %idx.i23 = zext nneg i32 %tid.i20 to i64
  %slot.i24 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i23
  %desc.i25 = load ptr, ptr %slot.i24, align 8
  %43 = icmp eq ptr %desc.i25, null
  br i1 %43, label %skip_dtor.i21, label %read_dtor.i26

read_dtor.i26:                                    ; preds = %lookup_desc.i22
  %dtorp.i27 = getelementptr inbounds nuw i8, ptr %desc.i25, i64 16
  %dtor.i28 = load ptr, ptr %dtorp.i27, align 8
  %44 = icmp eq ptr %dtor.i28, null
  br i1 %44, label %skip_dtor.i21, label %call_dtor.i29

call_dtor.i29:                                    ; preds = %read_dtor.i26
  tail call void %dtor.i28(ptr nonnull %6)
  br label %skip_dtor.i21

skip_dtor.i21:                                    ; preds = %call_dtor.i29, %read_dtor.i26, %lookup_desc.i22, %do_free.i18
  tail call void @free(ptr %hdr.i)
  br label %bucle_arc_release.exit30

bucle_arc_release.exit30:                         ; preds = %bucle_arc_release.exit, %skip_dtor.i21
  %rc.i32 = load i64, ptr %hdr.i13, align 4
  %rc1.i33 = add i64 %rc.i32, -1
  store i64 %rc1.i33, ptr %hdr.i13, align 4
  %45 = icmp eq i64 %rc1.i33, 0
  br i1 %45, label %do_free.i34, label %bucle_arc_release.exit46

do_free.i34:                                      ; preds = %bucle_arc_release.exit30
  %tidp.i35 = getelementptr i8, ptr %30, i64 -8
  %tid.i36 = load i32, ptr %tidp.i35, align 4
  %46 = add i32 %tid.i36, -1
  %47 = icmp ult i32 %46, 63
  br i1 %47, label %lookup_desc.i38, label %skip_dtor.i37

lookup_desc.i38:                                  ; preds = %do_free.i34
  %idx.i39 = zext nneg i32 %tid.i36 to i64
  %slot.i40 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i39
  %desc.i41 = load ptr, ptr %slot.i40, align 8
  %48 = icmp eq ptr %desc.i41, null
  br i1 %48, label %skip_dtor.i37, label %read_dtor.i42

read_dtor.i42:                                    ; preds = %lookup_desc.i38
  %dtorp.i43 = getelementptr inbounds nuw i8, ptr %desc.i41, i64 16
  %dtor.i44 = load ptr, ptr %dtorp.i43, align 8
  %49 = icmp eq ptr %dtor.i44, null
  br i1 %49, label %skip_dtor.i37, label %call_dtor.i45

call_dtor.i45:                                    ; preds = %read_dtor.i42
  tail call void %dtor.i44(ptr nonnull %30)
  br label %skip_dtor.i37

skip_dtor.i37:                                    ; preds = %call_dtor.i45, %read_dtor.i42, %lookup_desc.i38, %do_free.i34
  tail call void @free(ptr %hdr.i13)
  br label %bucle_arc_release.exit46

bucle_arc_release.exit46:                         ; preds = %bucle_arc_release.exit30, %skip_dtor.i37
  %hdr.i47 = getelementptr i8, ptr %23, i64 -16
  %rc.i48 = load i64, ptr %hdr.i47, align 4
  %rc1.i49 = add i64 %rc.i48, -1
  store i64 %rc1.i49, ptr %hdr.i47, align 4
  %50 = icmp eq i64 %rc1.i49, 0
  br i1 %50, label %do_free.i50, label %bucle_arc_release.exit62

do_free.i50:                                      ; preds = %bucle_arc_release.exit46
  %tidp.i51 = getelementptr i8, ptr %23, i64 -8
  %tid.i52 = load i32, ptr %tidp.i51, align 4
  %51 = add i32 %tid.i52, -1
  %52 = icmp ult i32 %51, 63
  br i1 %52, label %lookup_desc.i54, label %skip_dtor.i53

lookup_desc.i54:                                  ; preds = %do_free.i50
  %idx.i55 = zext nneg i32 %tid.i52 to i64
  %slot.i56 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i55
  %desc.i57 = load ptr, ptr %slot.i56, align 8
  %53 = icmp eq ptr %desc.i57, null
  br i1 %53, label %skip_dtor.i53, label %read_dtor.i58

read_dtor.i58:                                    ; preds = %lookup_desc.i54
  %dtorp.i59 = getelementptr inbounds nuw i8, ptr %desc.i57, i64 16
  %dtor.i60 = load ptr, ptr %dtorp.i59, align 8
  %54 = icmp eq ptr %dtor.i60, null
  br i1 %54, label %skip_dtor.i53, label %call_dtor.i61

call_dtor.i61:                                    ; preds = %read_dtor.i58
  tail call void %dtor.i60(ptr nonnull %23)
  br label %skip_dtor.i53

skip_dtor.i53:                                    ; preds = %call_dtor.i61, %read_dtor.i58, %lookup_desc.i54, %do_free.i50
  tail call void @free(ptr %hdr.i47)
  br label %bucle_arc_release.exit62

bucle_arc_release.exit62:                         ; preds = %bucle_arc_release.exit46, %skip_dtor.i53
  %hdr.i63 = getelementptr i8, ptr %18, i64 -16
  %rc.i64 = load i64, ptr %hdr.i63, align 4
  %rc1.i65 = add i64 %rc.i64, -1
  store i64 %rc1.i65, ptr %hdr.i63, align 4
  %55 = icmp eq i64 %rc1.i65, 0
  br i1 %55, label %do_free.i66, label %bucle_arc_release.exit78

do_free.i66:                                      ; preds = %bucle_arc_release.exit62
  %tidp.i67 = getelementptr i8, ptr %18, i64 -8
  %tid.i68 = load i32, ptr %tidp.i67, align 4
  %56 = add i32 %tid.i68, -1
  %57 = icmp ult i32 %56, 63
  br i1 %57, label %lookup_desc.i70, label %skip_dtor.i69

lookup_desc.i70:                                  ; preds = %do_free.i66
  %idx.i71 = zext nneg i32 %tid.i68 to i64
  %slot.i72 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i71
  %desc.i73 = load ptr, ptr %slot.i72, align 8
  %58 = icmp eq ptr %desc.i73, null
  br i1 %58, label %skip_dtor.i69, label %read_dtor.i74

read_dtor.i74:                                    ; preds = %lookup_desc.i70
  %dtorp.i75 = getelementptr inbounds nuw i8, ptr %desc.i73, i64 16
  %dtor.i76 = load ptr, ptr %dtorp.i75, align 8
  %59 = icmp eq ptr %dtor.i76, null
  br i1 %59, label %skip_dtor.i69, label %call_dtor.i77

call_dtor.i77:                                    ; preds = %read_dtor.i74
  tail call void %dtor.i76(ptr nonnull %18)
  br label %skip_dtor.i69

skip_dtor.i69:                                    ; preds = %call_dtor.i77, %read_dtor.i74, %lookup_desc.i70, %do_free.i66
  tail call void @free(ptr %hdr.i63)
  br label %bucle_arc_release.exit78

bucle_arc_release.exit78:                         ; preds = %bucle_arc_release.exit62, %skip_dtor.i69
  %60 = load ptr, ptr %31, align 8, !tbaa !14
  %61 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %60) #16
  %putchar.i79 = tail call i32 @putchar(i32 10)
  %62 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 12)
  %63 = getelementptr inbounds nuw i8, ptr %62, i64 16
  %64 = load ptr, ptr %63, align 8, !tbaa !14
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(12) %64, ptr noundef nonnull align 1 dereferenceable(12) @.str.lit.51, i64 12, i1 false)
  %65 = load ptr, ptr %63, align 8, !tbaa !14
  %66 = getelementptr inbounds nuw i8, ptr %65, i64 12
  store i8 0, ptr %66, align 1, !tbaa !19
  store i64 12, ptr %62, align 8, !tbaa !20
  %67 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 5)
  %68 = getelementptr inbounds nuw i8, ptr %67, i64 16
  %69 = load ptr, ptr %68, align 8, !tbaa !14
  %70 = load ptr, ptr %63, align 8, !tbaa !14
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(5) %69, ptr noundef nonnull align 1 dereferenceable(5) %70, i64 5, i1 false)
  %71 = load ptr, ptr %68, align 8, !tbaa !14
  %72 = getelementptr inbounds nuw i8, ptr %71, i64 5
  store i8 0, ptr %72, align 1, !tbaa !19
  store i64 5, ptr %67, align 8, !tbaa !20
  %hdr.i80 = getelementptr i8, ptr %67, i64 -16
  %rc.i81 = load i64, ptr %hdr.i80, align 8
  %73 = add i64 %rc.i81, 1
  store i64 %73, ptr %hdr.i80, align 8
  %rc.i83 = load i64, ptr %hdr.i13, align 8
  %rc1.i84 = add i64 %rc.i83, -1
  store i64 %rc1.i84, ptr %hdr.i13, align 8
  %74 = icmp eq i64 %rc1.i84, 0
  br i1 %74, label %do_free.i85, label %bucle_arc_release.exit97

do_free.i85:                                      ; preds = %bucle_arc_release.exit78
  %tidp.i86 = getelementptr i8, ptr %30, i64 -8
  %tid.i87 = load i32, ptr %tidp.i86, align 4
  %75 = add i32 %tid.i87, -1
  %76 = icmp ult i32 %75, 63
  br i1 %76, label %lookup_desc.i89, label %skip_dtor.i88

lookup_desc.i89:                                  ; preds = %do_free.i85
  %idx.i90 = zext nneg i32 %tid.i87 to i64
  %slot.i91 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i90
  %desc.i92 = load ptr, ptr %slot.i91, align 8
  %77 = icmp eq ptr %desc.i92, null
  br i1 %77, label %skip_dtor.i88, label %read_dtor.i93

read_dtor.i93:                                    ; preds = %lookup_desc.i89
  %dtorp.i94 = getelementptr inbounds nuw i8, ptr %desc.i92, i64 16
  %dtor.i95 = load ptr, ptr %dtorp.i94, align 8
  %78 = icmp eq ptr %dtor.i95, null
  br i1 %78, label %skip_dtor.i88, label %call_dtor.i96

call_dtor.i96:                                    ; preds = %read_dtor.i93
  tail call void %dtor.i95(ptr nonnull %30)
  br label %skip_dtor.i88

skip_dtor.i88:                                    ; preds = %call_dtor.i96, %read_dtor.i93, %lookup_desc.i89, %do_free.i85
  tail call void @free(ptr %hdr.i13)
  br label %bucle_arc_release.exit97

bucle_arc_release.exit97:                         ; preds = %bucle_arc_release.exit78, %skip_dtor.i88
  %rc.i99 = load i64, ptr %hdr.i80, align 4
  %rc1.i100 = add i64 %rc.i99, -1
  store i64 %rc1.i100, ptr %hdr.i80, align 4
  %79 = icmp eq i64 %rc1.i100, 0
  br i1 %79, label %do_free.i101, label %bucle_arc_release.exit113

do_free.i101:                                     ; preds = %bucle_arc_release.exit97
  %tidp.i102 = getelementptr i8, ptr %67, i64 -8
  %tid.i103 = load i32, ptr %tidp.i102, align 4
  %80 = add i32 %tid.i103, -1
  %81 = icmp ult i32 %80, 63
  br i1 %81, label %lookup_desc.i105, label %skip_dtor.i104

lookup_desc.i105:                                 ; preds = %do_free.i101
  %idx.i106 = zext nneg i32 %tid.i103 to i64
  %slot.i107 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i106
  %desc.i108 = load ptr, ptr %slot.i107, align 8
  %82 = icmp eq ptr %desc.i108, null
  br i1 %82, label %skip_dtor.i104, label %read_dtor.i109

read_dtor.i109:                                   ; preds = %lookup_desc.i105
  %dtorp.i110 = getelementptr inbounds nuw i8, ptr %desc.i108, i64 16
  %dtor.i111 = load ptr, ptr %dtorp.i110, align 8
  %83 = icmp eq ptr %dtor.i111, null
  br i1 %83, label %skip_dtor.i104, label %call_dtor.i112

call_dtor.i112:                                   ; preds = %read_dtor.i109
  tail call void %dtor.i111(ptr nonnull %67)
  br label %skip_dtor.i104

skip_dtor.i104:                                   ; preds = %call_dtor.i112, %read_dtor.i109, %lookup_desc.i105, %do_free.i101
  tail call void @free(ptr %hdr.i80)
  br label %bucle_arc_release.exit113

bucle_arc_release.exit113:                        ; preds = %bucle_arc_release.exit97, %skip_dtor.i104
  %hdr.i114 = getelementptr i8, ptr %62, i64 -16
  %rc.i115 = load i64, ptr %hdr.i114, align 4
  %rc1.i116 = add i64 %rc.i115, -1
  store i64 %rc1.i116, ptr %hdr.i114, align 4
  %84 = icmp eq i64 %rc1.i116, 0
  br i1 %84, label %do_free.i117, label %bucle_arc_release.exit129

do_free.i117:                                     ; preds = %bucle_arc_release.exit113
  %tidp.i118 = getelementptr i8, ptr %62, i64 -8
  %tid.i119 = load i32, ptr %tidp.i118, align 4
  %85 = add i32 %tid.i119, -1
  %86 = icmp ult i32 %85, 63
  br i1 %86, label %lookup_desc.i121, label %skip_dtor.i120

lookup_desc.i121:                                 ; preds = %do_free.i117
  %idx.i122 = zext nneg i32 %tid.i119 to i64
  %slot.i123 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i122
  %desc.i124 = load ptr, ptr %slot.i123, align 8
  %87 = icmp eq ptr %desc.i124, null
  br i1 %87, label %skip_dtor.i120, label %read_dtor.i125

read_dtor.i125:                                   ; preds = %lookup_desc.i121
  %dtorp.i126 = getelementptr inbounds nuw i8, ptr %desc.i124, i64 16
  %dtor.i127 = load ptr, ptr %dtorp.i126, align 8
  %88 = icmp eq ptr %dtor.i127, null
  br i1 %88, label %skip_dtor.i120, label %call_dtor.i128

call_dtor.i128:                                   ; preds = %read_dtor.i125
  tail call void %dtor.i127(ptr nonnull %62)
  br label %skip_dtor.i120

skip_dtor.i120:                                   ; preds = %call_dtor.i128, %read_dtor.i125, %lookup_desc.i121, %do_free.i117
  tail call void @free(ptr %hdr.i114)
  br label %bucle_arc_release.exit129

bucle_arc_release.exit129:                        ; preds = %bucle_arc_release.exit113, %skip_dtor.i120
  %89 = load ptr, ptr %68, align 8, !tbaa !14
  %90 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %89) #16
  %putchar.i130 = tail call i32 @putchar(i32 10)
  %91 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 12)
  %92 = getelementptr inbounds nuw i8, ptr %91, i64 16
  %93 = load ptr, ptr %92, align 8, !tbaa !14
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(12) %93, ptr noundef nonnull align 1 dereferenceable(12) @.str.lit.51, i64 12, i1 false)
  %94 = load ptr, ptr %92, align 8, !tbaa !14
  %95 = getelementptr inbounds nuw i8, ptr %94, i64 12
  store i8 0, ptr %95, align 1, !tbaa !19
  store i64 12, ptr %91, align 8, !tbaa !20
  %96 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 5)
  %97 = getelementptr inbounds nuw i8, ptr %96, i64 16
  %98 = load ptr, ptr %97, align 8, !tbaa !14
  %99 = load ptr, ptr %92, align 8, !tbaa !14
  %100 = getelementptr inbounds nuw i8, ptr %99, i64 7
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(5) %98, ptr noundef nonnull align 1 dereferenceable(5) %100, i64 5, i1 false)
  %101 = load ptr, ptr %97, align 8, !tbaa !14
  %102 = getelementptr inbounds nuw i8, ptr %101, i64 5
  store i8 0, ptr %102, align 1, !tbaa !19
  store i64 5, ptr %96, align 8, !tbaa !20
  %hdr.i131 = getelementptr i8, ptr %96, i64 -16
  %rc.i132 = load i64, ptr %hdr.i131, align 8
  %103 = add i64 %rc.i132, 1
  store i64 %103, ptr %hdr.i131, align 8
  %rc.i134 = load i64, ptr %hdr.i80, align 8
  %rc1.i135 = add i64 %rc.i134, -1
  store i64 %rc1.i135, ptr %hdr.i80, align 8
  %104 = icmp eq i64 %rc1.i135, 0
  br i1 %104, label %do_free.i136, label %bucle_arc_release.exit148

do_free.i136:                                     ; preds = %bucle_arc_release.exit129
  %tidp.i137 = getelementptr i8, ptr %67, i64 -8
  %tid.i138 = load i32, ptr %tidp.i137, align 4
  %105 = add i32 %tid.i138, -1
  %106 = icmp ult i32 %105, 63
  br i1 %106, label %lookup_desc.i140, label %skip_dtor.i139

lookup_desc.i140:                                 ; preds = %do_free.i136
  %idx.i141 = zext nneg i32 %tid.i138 to i64
  %slot.i142 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i141
  %desc.i143 = load ptr, ptr %slot.i142, align 8
  %107 = icmp eq ptr %desc.i143, null
  br i1 %107, label %skip_dtor.i139, label %read_dtor.i144

read_dtor.i144:                                   ; preds = %lookup_desc.i140
  %dtorp.i145 = getelementptr inbounds nuw i8, ptr %desc.i143, i64 16
  %dtor.i146 = load ptr, ptr %dtorp.i145, align 8
  %108 = icmp eq ptr %dtor.i146, null
  br i1 %108, label %skip_dtor.i139, label %call_dtor.i147

call_dtor.i147:                                   ; preds = %read_dtor.i144
  tail call void %dtor.i146(ptr nonnull %67)
  br label %skip_dtor.i139

skip_dtor.i139:                                   ; preds = %call_dtor.i147, %read_dtor.i144, %lookup_desc.i140, %do_free.i136
  tail call void @free(ptr %hdr.i80)
  br label %bucle_arc_release.exit148

bucle_arc_release.exit148:                        ; preds = %bucle_arc_release.exit129, %skip_dtor.i139
  %rc.i150 = load i64, ptr %hdr.i131, align 4
  %rc1.i151 = add i64 %rc.i150, -1
  store i64 %rc1.i151, ptr %hdr.i131, align 4
  %109 = icmp eq i64 %rc1.i151, 0
  br i1 %109, label %do_free.i152, label %bucle_arc_release.exit164

do_free.i152:                                     ; preds = %bucle_arc_release.exit148
  %tidp.i153 = getelementptr i8, ptr %96, i64 -8
  %tid.i154 = load i32, ptr %tidp.i153, align 4
  %110 = add i32 %tid.i154, -1
  %111 = icmp ult i32 %110, 63
  br i1 %111, label %lookup_desc.i156, label %skip_dtor.i155

lookup_desc.i156:                                 ; preds = %do_free.i152
  %idx.i157 = zext nneg i32 %tid.i154 to i64
  %slot.i158 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i157
  %desc.i159 = load ptr, ptr %slot.i158, align 8
  %112 = icmp eq ptr %desc.i159, null
  br i1 %112, label %skip_dtor.i155, label %read_dtor.i160

read_dtor.i160:                                   ; preds = %lookup_desc.i156
  %dtorp.i161 = getelementptr inbounds nuw i8, ptr %desc.i159, i64 16
  %dtor.i162 = load ptr, ptr %dtorp.i161, align 8
  %113 = icmp eq ptr %dtor.i162, null
  br i1 %113, label %skip_dtor.i155, label %call_dtor.i163

call_dtor.i163:                                   ; preds = %read_dtor.i160
  tail call void %dtor.i162(ptr nonnull %96)
  br label %skip_dtor.i155

skip_dtor.i155:                                   ; preds = %call_dtor.i163, %read_dtor.i160, %lookup_desc.i156, %do_free.i152
  tail call void @free(ptr %hdr.i131)
  br label %bucle_arc_release.exit164

bucle_arc_release.exit164:                        ; preds = %bucle_arc_release.exit148, %skip_dtor.i155
  %hdr.i165 = getelementptr i8, ptr %91, i64 -16
  %rc.i166 = load i64, ptr %hdr.i165, align 4
  %rc1.i167 = add i64 %rc.i166, -1
  store i64 %rc1.i167, ptr %hdr.i165, align 4
  %114 = icmp eq i64 %rc1.i167, 0
  br i1 %114, label %do_free.i168, label %bucle_arc_release.exit180

do_free.i168:                                     ; preds = %bucle_arc_release.exit164
  %tidp.i169 = getelementptr i8, ptr %91, i64 -8
  %tid.i170 = load i32, ptr %tidp.i169, align 4
  %115 = add i32 %tid.i170, -1
  %116 = icmp ult i32 %115, 63
  br i1 %116, label %lookup_desc.i172, label %skip_dtor.i171

lookup_desc.i172:                                 ; preds = %do_free.i168
  %idx.i173 = zext nneg i32 %tid.i170 to i64
  %slot.i174 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i173
  %desc.i175 = load ptr, ptr %slot.i174, align 8
  %117 = icmp eq ptr %desc.i175, null
  br i1 %117, label %skip_dtor.i171, label %read_dtor.i176

read_dtor.i176:                                   ; preds = %lookup_desc.i172
  %dtorp.i177 = getelementptr inbounds nuw i8, ptr %desc.i175, i64 16
  %dtor.i178 = load ptr, ptr %dtorp.i177, align 8
  %118 = icmp eq ptr %dtor.i178, null
  br i1 %118, label %skip_dtor.i171, label %call_dtor.i179

call_dtor.i179:                                   ; preds = %read_dtor.i176
  tail call void %dtor.i178(ptr nonnull %91)
  br label %skip_dtor.i171

skip_dtor.i171:                                   ; preds = %call_dtor.i179, %read_dtor.i176, %lookup_desc.i172, %do_free.i168
  tail call void @free(ptr %hdr.i165)
  br label %bucle_arc_release.exit180

bucle_arc_release.exit180:                        ; preds = %bucle_arc_release.exit164, %skip_dtor.i171
  %119 = load ptr, ptr %97, align 8, !tbaa !14
  %120 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %119) #16
  %putchar.i181 = tail call i32 @putchar(i32 10)
  %121 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 5)
  %122 = getelementptr inbounds nuw i8, ptr %121, i64 16
  %123 = load ptr, ptr %122, align 8, !tbaa !14
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(5) %123, ptr noundef nonnull align 1 dereferenceable(5) @.str.lit.40, i64 5, i1 false)
  %124 = load ptr, ptr %122, align 8, !tbaa !14
  %125 = getelementptr inbounds nuw i8, ptr %124, i64 5
  store i8 0, ptr %125, align 1, !tbaa !19
  store i64 5, ptr %121, align 8, !tbaa !20
  %126 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 12)
  %127 = getelementptr inbounds nuw i8, ptr %126, i64 16
  %128 = load ptr, ptr %127, align 8, !tbaa !14
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(12) %128, ptr noundef nonnull align 1 dereferenceable(12) @.str.lit.51, i64 12, i1 false)
  %129 = load ptr, ptr %127, align 8, !tbaa !14
  %130 = getelementptr inbounds nuw i8, ptr %129, i64 12
  store i8 0, ptr %130, align 1, !tbaa !19
  store i64 12, ptr %126, align 8, !tbaa !20
  %131 = load ptr, ptr %127, align 8, !tbaa !14
  %132 = load ptr, ptr %122, align 8, !tbaa !14
  %133 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %131, ptr noundef nonnull dereferenceable(1) %132) #16
  %134 = icmp eq ptr %133, null
  %135 = ptrtoint ptr %133 to i64
  %136 = ptrtoint ptr %131 to i64
  %reass.sub = sub i64 %135, %136
  %137 = add i64 %reass.sub, 1
  %138 = select i1 %134, i64 0, i64 %137
  %hdr.i182 = getelementptr i8, ptr %126, i64 -16
  %rc.i183 = load i64, ptr %hdr.i182, align 8
  %rc1.i184 = add i64 %rc.i183, -1
  store i64 %rc1.i184, ptr %hdr.i182, align 8
  %139 = icmp eq i64 %rc1.i184, 0
  br i1 %139, label %do_free.i185, label %bucle_arc_release.exit197

do_free.i185:                                     ; preds = %bucle_arc_release.exit180
  %tidp.i186 = getelementptr i8, ptr %126, i64 -8
  %tid.i187 = load i32, ptr %tidp.i186, align 4
  %140 = add i32 %tid.i187, -1
  %141 = icmp ult i32 %140, 63
  br i1 %141, label %lookup_desc.i189, label %skip_dtor.i188

lookup_desc.i189:                                 ; preds = %do_free.i185
  %idx.i190 = zext nneg i32 %tid.i187 to i64
  %slot.i191 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i190
  %desc.i192 = load ptr, ptr %slot.i191, align 8
  %142 = icmp eq ptr %desc.i192, null
  br i1 %142, label %skip_dtor.i188, label %read_dtor.i193

read_dtor.i193:                                   ; preds = %lookup_desc.i189
  %dtorp.i194 = getelementptr inbounds nuw i8, ptr %desc.i192, i64 16
  %dtor.i195 = load ptr, ptr %dtorp.i194, align 8
  %143 = icmp eq ptr %dtor.i195, null
  br i1 %143, label %skip_dtor.i188, label %call_dtor.i196

call_dtor.i196:                                   ; preds = %read_dtor.i193
  tail call void %dtor.i195(ptr nonnull %126)
  br label %skip_dtor.i188

skip_dtor.i188:                                   ; preds = %call_dtor.i196, %read_dtor.i193, %lookup_desc.i189, %do_free.i185
  tail call void @free(ptr %hdr.i182)
  br label %bucle_arc_release.exit197

bucle_arc_release.exit197:                        ; preds = %bucle_arc_release.exit180, %skip_dtor.i188
  %hdr.i198 = getelementptr i8, ptr %121, i64 -16
  %rc.i199 = load i64, ptr %hdr.i198, align 4
  %rc1.i200 = add i64 %rc.i199, -1
  store i64 %rc1.i200, ptr %hdr.i198, align 4
  %144 = icmp eq i64 %rc1.i200, 0
  br i1 %144, label %do_free.i201, label %bucle_arc_release.exit213

do_free.i201:                                     ; preds = %bucle_arc_release.exit197
  %tidp.i202 = getelementptr i8, ptr %121, i64 -8
  %tid.i203 = load i32, ptr %tidp.i202, align 4
  %145 = add i32 %tid.i203, -1
  %146 = icmp ult i32 %145, 63
  br i1 %146, label %lookup_desc.i205, label %skip_dtor.i204

lookup_desc.i205:                                 ; preds = %do_free.i201
  %idx.i206 = zext nneg i32 %tid.i203 to i64
  %slot.i207 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i206
  %desc.i208 = load ptr, ptr %slot.i207, align 8
  %147 = icmp eq ptr %desc.i208, null
  br i1 %147, label %skip_dtor.i204, label %read_dtor.i209

read_dtor.i209:                                   ; preds = %lookup_desc.i205
  %dtorp.i210 = getelementptr inbounds nuw i8, ptr %desc.i208, i64 16
  %dtor.i211 = load ptr, ptr %dtorp.i210, align 8
  %148 = icmp eq ptr %dtor.i211, null
  br i1 %148, label %skip_dtor.i204, label %call_dtor.i212

call_dtor.i212:                                   ; preds = %read_dtor.i209
  tail call void %dtor.i211(ptr nonnull %121)
  br label %skip_dtor.i204

skip_dtor.i204:                                   ; preds = %call_dtor.i212, %read_dtor.i209, %lookup_desc.i205, %do_free.i201
  tail call void @free(ptr %hdr.i198)
  br label %bucle_arc_release.exit213

bucle_arc_release.exit213:                        ; preds = %bucle_arc_release.exit197, %skip_dtor.i204
  %149 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %138)
  %putchar.i214 = tail call i32 @putchar(i32 10)
  %150 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 3)
  %151 = getelementptr inbounds nuw i8, ptr %150, i64 16
  %152 = load ptr, ptr %151, align 8, !tbaa !14
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(3) %152, ptr noundef nonnull align 1 dereferenceable(3) @.str.lit.48, i64 3, i1 false)
  %153 = load ptr, ptr %151, align 8, !tbaa !14
  %154 = getelementptr inbounds nuw i8, ptr %153, i64 3
  store i8 0, ptr %154, align 1, !tbaa !19
  store i64 3, ptr %150, align 8, !tbaa !20
  %155 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 12)
  %156 = getelementptr inbounds nuw i8, ptr %155, i64 16
  %157 = load ptr, ptr %156, align 8, !tbaa !14
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(12) %157, ptr noundef nonnull align 1 dereferenceable(12) @.str.lit.51, i64 12, i1 false)
  %158 = load ptr, ptr %156, align 8, !tbaa !14
  %159 = getelementptr inbounds nuw i8, ptr %158, i64 12
  store i8 0, ptr %159, align 1, !tbaa !19
  store i64 12, ptr %155, align 8, !tbaa !20
  %160 = load ptr, ptr %156, align 8, !tbaa !14
  %161 = load ptr, ptr %151, align 8, !tbaa !14
  %162 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %160, ptr noundef nonnull dereferenceable(1) %161) #16
  %163 = icmp eq ptr %162, null
  %164 = ptrtoint ptr %162 to i64
  %165 = ptrtoint ptr %160 to i64
  %reass.sub266 = sub i64 %164, %165
  %166 = add i64 %reass.sub266, 1
  %167 = select i1 %163, i64 0, i64 %166
  %hdr.i216 = getelementptr i8, ptr %155, i64 -16
  %rc.i217 = load i64, ptr %hdr.i216, align 8
  %rc1.i218 = add i64 %rc.i217, -1
  store i64 %rc1.i218, ptr %hdr.i216, align 8
  %168 = icmp eq i64 %rc1.i218, 0
  br i1 %168, label %do_free.i219, label %bucle_arc_release.exit231

do_free.i219:                                     ; preds = %bucle_arc_release.exit213
  %tidp.i220 = getelementptr i8, ptr %155, i64 -8
  %tid.i221 = load i32, ptr %tidp.i220, align 4
  %169 = add i32 %tid.i221, -1
  %170 = icmp ult i32 %169, 63
  br i1 %170, label %lookup_desc.i223, label %skip_dtor.i222

lookup_desc.i223:                                 ; preds = %do_free.i219
  %idx.i224 = zext nneg i32 %tid.i221 to i64
  %slot.i225 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i224
  %desc.i226 = load ptr, ptr %slot.i225, align 8
  %171 = icmp eq ptr %desc.i226, null
  br i1 %171, label %skip_dtor.i222, label %read_dtor.i227

read_dtor.i227:                                   ; preds = %lookup_desc.i223
  %dtorp.i228 = getelementptr inbounds nuw i8, ptr %desc.i226, i64 16
  %dtor.i229 = load ptr, ptr %dtorp.i228, align 8
  %172 = icmp eq ptr %dtor.i229, null
  br i1 %172, label %skip_dtor.i222, label %call_dtor.i230

call_dtor.i230:                                   ; preds = %read_dtor.i227
  tail call void %dtor.i229(ptr nonnull %155)
  br label %skip_dtor.i222

skip_dtor.i222:                                   ; preds = %call_dtor.i230, %read_dtor.i227, %lookup_desc.i223, %do_free.i219
  tail call void @free(ptr %hdr.i216)
  br label %bucle_arc_release.exit231

bucle_arc_release.exit231:                        ; preds = %bucle_arc_release.exit213, %skip_dtor.i222
  %hdr.i232 = getelementptr i8, ptr %150, i64 -16
  %rc.i233 = load i64, ptr %hdr.i232, align 4
  %rc1.i234 = add i64 %rc.i233, -1
  store i64 %rc1.i234, ptr %hdr.i232, align 4
  %173 = icmp eq i64 %rc1.i234, 0
  br i1 %173, label %do_free.i235, label %bucle_arc_release.exit247

do_free.i235:                                     ; preds = %bucle_arc_release.exit231
  %tidp.i236 = getelementptr i8, ptr %150, i64 -8
  %tid.i237 = load i32, ptr %tidp.i236, align 4
  %174 = add i32 %tid.i237, -1
  %175 = icmp ult i32 %174, 63
  br i1 %175, label %lookup_desc.i239, label %skip_dtor.i238

lookup_desc.i239:                                 ; preds = %do_free.i235
  %idx.i240 = zext nneg i32 %tid.i237 to i64
  %slot.i241 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i240
  %desc.i242 = load ptr, ptr %slot.i241, align 8
  %176 = icmp eq ptr %desc.i242, null
  br i1 %176, label %skip_dtor.i238, label %read_dtor.i243

read_dtor.i243:                                   ; preds = %lookup_desc.i239
  %dtorp.i244 = getelementptr inbounds nuw i8, ptr %desc.i242, i64 16
  %dtor.i245 = load ptr, ptr %dtorp.i244, align 8
  %177 = icmp eq ptr %dtor.i245, null
  br i1 %177, label %skip_dtor.i238, label %call_dtor.i246

call_dtor.i246:                                   ; preds = %read_dtor.i243
  tail call void %dtor.i245(ptr nonnull %150)
  br label %skip_dtor.i238

skip_dtor.i238:                                   ; preds = %call_dtor.i246, %read_dtor.i243, %lookup_desc.i239, %do_free.i235
  tail call void @free(ptr %hdr.i232)
  br label %bucle_arc_release.exit247

bucle_arc_release.exit247:                        ; preds = %bucle_arc_release.exit231, %skip_dtor.i238
  %178 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %167)
  %putchar.i248 = tail call i32 @putchar(i32 10)
  %rc.i250 = load i64, ptr %hdr.i131, align 4
  %rc1.i251 = add i64 %rc.i250, -1
  store i64 %rc1.i251, ptr %hdr.i131, align 4
  %179 = icmp eq i64 %rc1.i251, 0
  br i1 %179, label %do_free.i252, label %bucle_arc_release.exit264

do_free.i252:                                     ; preds = %bucle_arc_release.exit247
  %tidp.i253 = getelementptr i8, ptr %96, i64 -8
  %tid.i254 = load i32, ptr %tidp.i253, align 4
  %180 = add i32 %tid.i254, -1
  %181 = icmp ult i32 %180, 63
  br i1 %181, label %lookup_desc.i256, label %skip_dtor.i255

lookup_desc.i256:                                 ; preds = %do_free.i252
  %idx.i257 = zext nneg i32 %tid.i254 to i64
  %slot.i258 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i257
  %desc.i259 = load ptr, ptr %slot.i258, align 8
  %182 = icmp eq ptr %desc.i259, null
  br i1 %182, label %skip_dtor.i255, label %read_dtor.i260

read_dtor.i260:                                   ; preds = %lookup_desc.i256
  %dtorp.i261 = getelementptr inbounds nuw i8, ptr %desc.i259, i64 16
  %dtor.i262 = load ptr, ptr %dtorp.i261, align 8
  %183 = icmp eq ptr %dtor.i262, null
  br i1 %183, label %skip_dtor.i255, label %call_dtor.i263

call_dtor.i263:                                   ; preds = %read_dtor.i260
  tail call void %dtor.i262(ptr nonnull %96)
  br label %skip_dtor.i255

skip_dtor.i255:                                   ; preds = %call_dtor.i263, %read_dtor.i260, %lookup_desc.i256, %do_free.i252
  tail call void @free(ptr %hdr.i131)
  br label %bucle_arc_release.exit264

bucle_arc_release.exit264:                        ; preds = %bucle_arc_release.exit247, %skip_dtor.i255
  ret i32 0
}

; Function Attrs: nofree nounwind
define void @write_i64(i64 %0) local_unnamed_addr #0 {
entry:
  %1 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %0)
  ret void
}

; Function Attrs: nofree nounwind
define void @write_newline() local_unnamed_addr #0 {
entry:
  %putchar = tail call i32 @putchar(i32 10)
  ret void
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define ptr @bucle_arc_retain(ptr returned captures(address_is_null, ret: address, provenance) %0) local_unnamed_addr #1 {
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

define void @bucle_arc_release(ptr %0) local_unnamed_addr {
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
  tail call void @free(ptr %hdr)
  br label %exit

exit:                                             ; preds = %skip_dtor, %do_release, %entry
  ret void
}

; Function Attrs: mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define internal void @pascal_string_arc_destructor(ptr noundef readonly captures(none) %0) #2 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !14
  tail call void @free(ptr noundef %3)
  ret void
}

; Function Attrs: mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local void @free(ptr allocptr noundef captures(none)) local_unnamed_addr #3

; Function Attrs: nofree nounwind uwtable
define dso_local void @pascal_strings_init() local_unnamed_addr #4 {
  %1 = load i32, ptr @kPascalStringTypeId, align 4, !tbaa !5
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
  store i32 %count.i, ptr @kPascalStringTypeId, align 4, !tbaa !5
  br label %7

7:                                                ; preds = %0, %bucle_arc_register_type.exit
  ret void
}

; Function Attrs: nofree nounwind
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
define internal fastcc nonnull ptr @pascal_string_alloc(i64 noundef %0) unnamed_addr #4 {
  %2 = load i32, ptr @kPascalStringTypeId, align 4, !tbaa !5
  %3 = icmp eq i32 %2, 0
  %count.i4.pre = load i32, ptr @bucle_arc_count, align 4
  br i1 %3, label %4, label %8

4:                                                ; preds = %1
  %5 = icmp ugt i32 %count.i4.pre, 63
  br i1 %5, label %registry_full.i, label %bucle_arc_register_type.exit

registry_full.i:                                  ; preds = %4
  %6 = sext i32 %count.i4.pre to i64
  tail call void @bucle_rt_extent_error(ptr nonnull @.bucle_arc_site, i64 %6)
  unreachable

bucle_arc_register_type.exit:                     ; preds = %4
  %idx.i = zext nneg i32 %count.i4.pre to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  store ptr @kPascalStringDesc, ptr %slot.i, align 8
  %7 = add nuw nsw i32 %count.i4.pre, 1
  store i32 %7, ptr @bucle_arc_count, align 4
  store i32 %count.i4.pre, ptr @kPascalStringTypeId, align 4, !tbaa !5
  br label %8

8:                                                ; preds = %1, %bucle_arc_register_type.exit
  %count.i4 = phi i32 [ %count.i4.pre, %1 ], [ %7, %bucle_arc_register_type.exit ]
  %9 = phi i32 [ %2, %1 ], [ %count.i4.pre, %bucle_arc_register_type.exit ]
  %10 = icmp eq i32 %9, 0
  %11 = icmp uge i32 %9, %count.i4
  %12 = or i1 %10, %11
  br i1 %12, label %bucle_arc_alloc.exit.thread, label %lookup.i

lookup.i:                                         ; preds = %8
  %idx.i5 = sext i32 %9 to i64
  %slot.i6 = getelementptr inbounds ptr, ptr @bucle_arc_registry, i64 %idx.i5
  %desc.i = load ptr, ptr %slot.i6, align 8
  %13 = icmp eq ptr %desc.i, null
  br i1 %13, label %bucle_arc_alloc.exit.thread, label %alloc.i

alloc.i:                                          ; preds = %lookup.i
  %szp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 8
  %psize.i = load i64, ptr %szp.i, align 4
  %total.i = add i64 %psize.i, 16
  %hdr.i = tail call ptr @malloc(i64 %total.i)
  %14 = icmp eq ptr %hdr.i, null
  br i1 %14, label %bucle_arc_alloc.exit.thread, label %bucle_arc_alloc.exit

bucle_arc_alloc.exit:                             ; preds = %alloc.i
  store i64 1, ptr %hdr.i, align 4
  %15 = getelementptr inbounds nuw i8, ptr %hdr.i, i64 8
  store i32 %9, ptr %15, align 4
  %16 = getelementptr inbounds nuw i8, ptr %hdr.i, i64 12
  store i32 0, ptr %16, align 4
  %payload.i = getelementptr i8, ptr %hdr.i, i64 16
  %17 = icmp eq ptr %payload.i, null
  br i1 %17, label %bucle_arc_alloc.exit.thread, label %18

bucle_arc_alloc.exit.thread:                      ; preds = %8, %lookup.i, %alloc.i, %bucle_arc_alloc.exit
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #16
  unreachable

18:                                               ; preds = %bucle_arc_alloc.exit
  store i64 0, ptr %payload.i, align 8, !tbaa !20
  %19 = getelementptr i8, ptr %hdr.i, i64 24
  store i64 %0, ptr %19, align 8, !tbaa !21
  %20 = add i64 %0, 1
  %21 = icmp slt i64 %20, 0
  br i1 %21, label %22, label %23

22:                                               ; preds = %18
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str, i64 noundef %20) #16
  unreachable

23:                                               ; preds = %18
  %24 = tail call i64 @llvm.umax.i64(i64 %20, i64 1)
  %25 = tail call ptr @malloc(i64 noundef %24) #17
  %26 = icmp eq ptr %25, null
  br i1 %26, label %27, label %28

27:                                               ; preds = %23
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #16
  unreachable

28:                                               ; preds = %23
  %29 = getelementptr i8, ptr %hdr.i, i64 32
  store ptr %25, ptr %29, align 8, !tbaa !14
  store i8 0, ptr %25, align 1, !tbaa !19
  ret ptr %payload.i
}

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem0: none, target_mem1: none)
define dso_local noalias noundef ptr @bucle_arc_alloc(i32 noundef %0) local_unnamed_addr #6 {
entry:
  %count = load i32, ptr @bucle_arc_count, align 4
  %1 = icmp eq i32 %0, 0
  %2 = icmp uge i32 %0, %count
  %3 = or i1 %1, %2
  br i1 %3, label %common.ret, label %lookup

lookup:                                           ; preds = %entry
  %idx = sext i32 %0 to i64
  %slot = getelementptr inbounds ptr, ptr @bucle_arc_registry, i64 %idx
  %desc = load ptr, ptr %slot, align 8
  %4 = icmp eq ptr %desc, null
  br i1 %4, label %common.ret, label %alloc

alloc:                                            ; preds = %lookup
  %szp = getelementptr inbounds nuw i8, ptr %desc, i64 8
  %psize = load i64, ptr %szp, align 4
  %total = add i64 %psize, 16
  %hdr = tail call ptr @malloc(i64 %total)
  %5 = icmp eq ptr %hdr, null
  br i1 %5, label %common.ret, label %init

common.ret:                                       ; preds = %entry, %lookup, %alloc, %init
  %common.ret.op = phi ptr [ %payload, %init ], [ null, %alloc ], [ null, %lookup ], [ null, %entry ]
  ret ptr %common.ret.op

init:                                             ; preds = %alloc
  store i64 1, ptr %hdr, align 4
  %6 = getelementptr inbounds nuw i8, ptr %hdr, i64 8
  store i32 %0, ptr %6, align 4
  %7 = getelementptr inbounds nuw i8, ptr %hdr, i64 12
  store i32 0, ptr %7, align 4
  %payload = getelementptr i8, ptr %hdr, i64 16
  br label %common.ret
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umax.i64(i64, i64) #7

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #8

; Function Attrs: nofree nounwind uwtable
define dso_local noundef nonnull ptr @pascal_string_from_literal(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #9 {
  %3 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %1)
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 16
  %5 = load ptr, ptr %4, align 8, !tbaa !14
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %5, ptr align 1 %0, i64 %1, i1 false)
  %6 = load ptr, ptr %4, align 8, !tbaa !14
  %7 = getelementptr inbounds i8, ptr %6, i64 %1
  store i8 0, ptr %7, align 1, !tbaa !19
  store i64 %1, ptr %3, align 8, !tbaa !20
  ret ptr %3
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #10

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @pascal_string_length(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #11 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %5, label %3

3:                                                ; preds = %1
  %4 = load i64, ptr %0, align 8, !tbaa !20
  br label %5

5:                                                ; preds = %1, %3
  %6 = phi i64 [ %4, %3 ], [ 0, %1 ]
  ret i64 %6
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i64 @pascal_string_pos(ptr noundef readonly captures(address_is_null) %0, ptr noundef readonly captures(address_is_null) %1) local_unnamed_addr #12 {
  %3 = icmp eq ptr %1, null
  br i1 %3, label %7, label %4

4:                                                ; preds = %2
  %5 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %6 = load ptr, ptr %5, align 8, !tbaa !14
  br label %7

7:                                                ; preds = %2, %4
  %8 = phi ptr [ %6, %4 ], [ @kPascalEmptyStringData, %2 ]
  %9 = icmp eq ptr %0, null
  br i1 %9, label %13, label %10

10:                                               ; preds = %7
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %12 = load ptr, ptr %11, align 8, !tbaa !14
  br label %13

13:                                               ; preds = %7, %10
  %14 = phi ptr [ %12, %10 ], [ @kPascalEmptyStringData, %7 ]
  %15 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %8, ptr noundef nonnull dereferenceable(1) %14) #16
  %16 = icmp eq ptr %15, null
  %17 = ptrtoint ptr %15 to i64
  %18 = ptrtoint ptr %8 to i64
  %reass.sub = sub i64 %17, %18
  %19 = add i64 %reass.sub, 1
  %20 = select i1 %16, i64 0, i64 %19
  ret i64 %20
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare dso_local ptr @strstr(ptr noundef, ptr noundef captures(none)) local_unnamed_addr #13

; Function Attrs: nofree nounwind uwtable
define dso_local nonnull ptr @pascal_string_concat(ptr noundef readonly captures(address_is_null) %0, ptr noundef readonly captures(address_is_null) %1) local_unnamed_addr #9 {
  %3 = icmp eq ptr %0, null
  br i1 %3, label %6, label %4

4:                                                ; preds = %2
  %5 = load i64, ptr %0, align 8, !tbaa !20
  br label %6

6:                                                ; preds = %2, %4
  %7 = phi i64 [ %5, %4 ], [ 0, %2 ]
  %8 = icmp eq ptr %1, null
  br i1 %8, label %11, label %9

9:                                                ; preds = %6
  %10 = load i64, ptr %1, align 8, !tbaa !20
  br label %11

11:                                               ; preds = %6, %9
  %12 = phi i64 [ %10, %9 ], [ 0, %6 ]
  %13 = add i64 %12, %7
  %14 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %13)
  %15 = getelementptr inbounds nuw i8, ptr %14, i64 16
  %16 = load ptr, ptr %15, align 8, !tbaa !14
  br i1 %3, label %20, label %17

17:                                               ; preds = %11
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %19 = load ptr, ptr %18, align 8, !tbaa !14
  br label %20

20:                                               ; preds = %11, %17
  %21 = phi ptr [ %19, %17 ], [ @kPascalEmptyStringData, %11 ]
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %16, ptr align 1 %21, i64 %7, i1 false)
  %22 = load ptr, ptr %15, align 8, !tbaa !14
  br i1 %8, label %26, label %23

23:                                               ; preds = %20
  %24 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %25 = load ptr, ptr %24, align 8, !tbaa !14
  br label %26

26:                                               ; preds = %20, %23
  %27 = phi ptr [ %25, %23 ], [ @kPascalEmptyStringData, %20 ]
  %28 = getelementptr inbounds i8, ptr %22, i64 %7
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %28, ptr align 1 %27, i64 %12, i1 false)
  %29 = load ptr, ptr %15, align 8, !tbaa !14
  %30 = getelementptr inbounds i8, ptr %29, i64 %13
  store i8 0, ptr %30, align 1, !tbaa !19
  store i64 %13, ptr %14, align 8, !tbaa !20
  ret ptr %14
}

; Function Attrs: nofree nounwind uwtable
define dso_local nonnull ptr @pascal_string_copy(ptr noundef readonly captures(address_is_null) %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #9 {
  %4 = tail call i64 @llvm.smax.i64(i64 %1, i64 1)
  %5 = add nsw i64 %4, -1
  %6 = icmp eq ptr %0, null
  br i1 %6, label %9, label %7

7:                                                ; preds = %3
  %8 = load i64, ptr %0, align 8, !tbaa !20
  br label %9

9:                                                ; preds = %3, %7
  %10 = phi i64 [ %8, %7 ], [ 0, %3 ]
  %11 = sub i64 %10, %5
  %12 = tail call i64 @llvm.smin.i64(i64 %2, i64 %11)
  %13 = tail call i64 @llvm.smax.i64(i64 %12, i64 0)
  %14 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %13)
  %15 = getelementptr inbounds nuw i8, ptr %14, i64 16
  %16 = load ptr, ptr %15, align 8, !tbaa !14
  br i1 %6, label %20, label %17

17:                                               ; preds = %9
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %19 = load ptr, ptr %18, align 8, !tbaa !14
  br label %20

20:                                               ; preds = %9, %17
  %21 = phi ptr [ %19, %17 ], [ @kPascalEmptyStringData, %9 ]
  %22 = getelementptr inbounds nuw i8, ptr %21, i64 %5
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %16, ptr align 1 %22, i64 %13, i1 false)
  %23 = load ptr, ptr %15, align 8, !tbaa !14
  %24 = getelementptr inbounds nuw i8, ptr %23, i64 %13
  store i8 0, ptr %24, align 1, !tbaa !19
  store i64 %13, ptr %14, align 8, !tbaa !20
  ret ptr %14
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smax.i64(i64, i64) #7

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smin.i64(i64, i64) #7

; Function Attrs: nofree nounwind uwtable
define dso_local void @write_cstr(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #9 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %6, label %3

3:                                                ; preds = %1
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %5 = load ptr, ptr %4, align 8, !tbaa !14
  br label %6

6:                                                ; preds = %1, %3
  %7 = phi ptr [ %5, %3 ], [ @kPascalEmptyStringData, %1 ]
  %8 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %7) #16
  ret void
}

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #5

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #14 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef nonnull @.str.15) #16
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %0) #16
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #18
  unreachable
}

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #15

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #14 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef nonnull @.str.2.17) #16
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %0) #16
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef nonnull @.str.3) #16
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %1) #16
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.22)
  tail call void @exit(i32 noundef 1) #18
  unreachable
}

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #0

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #0

attributes #0 = { nofree nounwind }
attributes #1 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #3 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #4 = { nofree nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #5 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #6 = { mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem0: none, target_mem1: none) "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #7 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #8 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #9 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #10 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #11 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #12 = { mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #13 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: read) "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #14 = { cold nofree noreturn nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #15 = { nofree noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #16 = { nounwind }
attributes #17 = { allocsize(0) }
attributes #18 = { cold noreturn nounwind }

!llvm.dbg.cu = !{!0, !2}
!llvm.ident = !{!4}
!llvm.errno.tbaa = !{!5}
!llvm.module.flags = !{!9, !10, !11, !12, !13}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "<repo>/languages/pascalli/runtime/pascalli_string_rt.c", directory: "<build>")
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "<repo>/src/compiler/backend/runtime/fragments/bucle_oom_rt.c", directory: "<build>")
!4 = !{!"clang version 22.1.8"}
!5 = !{!6, !6, i64 0}
!6 = !{!"int", !7, i64 0}
!7 = !{!"omnipotent char", !8, i64 0}
!8 = !{!"Simple C/C++ TBAA"}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 1, !"wchar_size", i32 2}
!11 = !{i32 8, !"PIC Level", i32 2}
!12 = !{i32 7, !"uwtable", i32 2}
!13 = !{i32 1, !"MaxTLSAlign", i32 65536}
!14 = !{!15, !17, i64 16}
!15 = !{!"BucleString", !16, i64 0, !16, i64 8, !17, i64 16}
!16 = !{!"long long", !7, i64 0}
!17 = !{!"p1 omnipotent char", !18, i64 0}
!18 = !{!"any pointer", !7, i64 0}
!19 = !{!7, !7, i64 0}
!20 = !{!15, !16, i64 0}
!21 = !{!15, !16, i64 8}
