; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@__bucle.src.1.a = local_unnamed_addr global [3 x i64] zeroinitializer
@__bucle.src.1.m = local_unnamed_addr global [6 x i64] zeroinitializer
@__bucle.src.1.r = local_unnamed_addr global { i64, ptr } zeroinitializer
@__bucle.src.2.ra = global [2 x { i64, ptr }] zeroinitializer
@__bucle.src.1.b = global { [3 x i64], { i64, ptr } } zeroinitializer
@__bucle.src.1.p = local_unnamed_addr global ptr null
@__bucle.src.2.pn = local_unnamed_addr global ptr null
@__bucle.src.1.i = local_unnamed_addr global i64 0
@.str.lit.239 = private unnamed_addr constant [4 x i8] c"new\00", align 1
@.str.lit.88 = private unnamed_addr constant [6 x i8] c"copy \00", align 1
@kPascalStringTypeId = internal unnamed_addr global i32 0, align 4
@kPascalStringDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str, i64 24, ptr @pascal_string_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str = private unnamed_addr constant [7 x i8] c"string\00", align 1
@kPascalEmptyStringData = internal global [1 x i8] zeroinitializer, align 1
@.str.13 = private unnamed_addr constant [14 x i8] c"string.concat\00", align 1
@.str.1.14 = private unnamed_addr constant [1 x i8] zeroinitializer, align 1
@.str.6.24 = private unnamed_addr constant [13 x i8] c"array index \00", align 1
@.str.7.25 = private unnamed_addr constant [16 x i8] c" out of range [\00", align 1
@.str.8.26 = private unnamed_addr constant [3 x i8] c", \00", align 1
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
  %0 = load i32, ptr @kPascalStringTypeId, align 4, !tbaa !11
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
  store i32 %count.i.i, ptr @kPascalStringTypeId, align 4, !tbaa !11
  br label %pascal_strings_init.exit

pascal_strings_init.exit:                         ; preds = %entry, %bucle_arc_register_type.exit.i
  store i64 1, ptr @__bucle.src.1.a, align 16
  store i64 2, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.a, i64 8), align 8
  store i64 3, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.a, i64 16), align 16
  store i64 20, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.m, i64 24), align 8
  store i64 5, ptr @__bucle.src.1.r, align 8
  %6 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %7 = getelementptr inbounds nuw i8, ptr %6, i64 16
  %8 = load ptr, ptr %7, align 8, !tbaa !20
  store i8 114, ptr %8, align 1
  %9 = load ptr, ptr %7, align 8, !tbaa !20
  %10 = getelementptr inbounds nuw i8, ptr %9, i64 1
  store i8 0, ptr %10, align 1, !tbaa !25
  store i64 1, ptr %6, align 8, !tbaa !26
  %hdr.i = getelementptr i8, ptr %6, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 8
  %11 = add i64 %rc.i, 1
  store i64 %11, ptr %hdr.i, align 8
  %12 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 8), align 8
  %13 = icmp eq ptr %12, null
  br i1 %13, label %bucle_arc_release.exit, label %do_release.i

do_release.i:                                     ; preds = %pascal_strings_init.exit
  %hdr.i3 = getelementptr i8, ptr %12, i64 -16
  %rc.i4 = load i64, ptr %hdr.i3, align 4
  %rc1.i = add i64 %rc.i4, -1
  store i64 %rc1.i, ptr %hdr.i3, align 4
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
  tail call void @bucle_pool_free(ptr %hdr.i3)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %pascal_strings_init.exit, %do_release.i, %skip_dtor.i
  store ptr %6, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 8), align 8
  %rc.i7 = load i64, ptr %hdr.i, align 4
  %rc1.i8 = add i64 %rc.i7, -1
  store i64 %rc1.i8, ptr %hdr.i, align 4
  %19 = icmp eq i64 %rc1.i8, 0
  br i1 %19, label %do_free.i9, label %bucle_arc_release.exit21

do_free.i9:                                       ; preds = %bucle_arc_release.exit
  %tidp.i10 = getelementptr i8, ptr %6, i64 -8
  %tid.i11 = load i32, ptr %tidp.i10, align 4
  %20 = add i32 %tid.i11, -1
  %21 = icmp ult i32 %20, 63
  br i1 %21, label %lookup_desc.i13, label %skip_dtor.i12

lookup_desc.i13:                                  ; preds = %do_free.i9
  %idx.i14 = zext nneg i32 %tid.i11 to i64
  %slot.i15 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i14
  %desc.i16 = load ptr, ptr %slot.i15, align 8
  %22 = icmp eq ptr %desc.i16, null
  br i1 %22, label %skip_dtor.i12, label %read_dtor.i17

read_dtor.i17:                                    ; preds = %lookup_desc.i13
  %dtorp.i18 = getelementptr inbounds nuw i8, ptr %desc.i16, i64 16
  %dtor.i19 = load ptr, ptr %dtorp.i18, align 8
  %23 = icmp eq ptr %dtor.i19, null
  br i1 %23, label %skip_dtor.i12, label %call_dtor.i20

call_dtor.i20:                                    ; preds = %read_dtor.i17
  tail call void %dtor.i19(ptr nonnull %6)
  br label %skip_dtor.i12

skip_dtor.i12:                                    ; preds = %call_dtor.i20, %read_dtor.i17, %lookup_desc.i13, %do_free.i9
  tail call void @bucle_pool_free(ptr %hdr.i)
  br label %bucle_arc_release.exit21

bucle_arc_release.exit21:                         ; preds = %bucle_arc_release.exit, %skip_dtor.i12
  store i64 7, ptr @__bucle.src.2.ra, align 16
  %24 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %25 = getelementptr inbounds nuw i8, ptr %24, i64 16
  %26 = load ptr, ptr %25, align 8, !tbaa !20
  store i8 120, ptr %26, align 1
  %27 = load ptr, ptr %25, align 8, !tbaa !20
  %28 = getelementptr inbounds nuw i8, ptr %27, i64 1
  store i8 0, ptr %28, align 1, !tbaa !25
  store i64 1, ptr %24, align 8, !tbaa !26
  %hdr.i22 = getelementptr i8, ptr %24, i64 -16
  %rc.i23 = load i64, ptr %hdr.i22, align 8
  %29 = add i64 %rc.i23, 1
  store i64 %29, ptr %hdr.i22, align 8
  %30 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.2.ra, i64 8), align 8
  %31 = icmp eq ptr %30, null
  br i1 %31, label %bucle_arc_release.exit40, label %do_release.i24

do_release.i24:                                   ; preds = %bucle_arc_release.exit21
  %hdr.i25 = getelementptr i8, ptr %30, i64 -16
  %rc.i26 = load i64, ptr %hdr.i25, align 4
  %rc1.i27 = add i64 %rc.i26, -1
  store i64 %rc1.i27, ptr %hdr.i25, align 4
  %32 = icmp eq i64 %rc1.i27, 0
  br i1 %32, label %do_free.i28, label %bucle_arc_release.exit40

do_free.i28:                                      ; preds = %do_release.i24
  %tidp.i29 = getelementptr i8, ptr %30, i64 -8
  %tid.i30 = load i32, ptr %tidp.i29, align 4
  %33 = add i32 %tid.i30, -1
  %34 = icmp ult i32 %33, 63
  br i1 %34, label %lookup_desc.i32, label %skip_dtor.i31

lookup_desc.i32:                                  ; preds = %do_free.i28
  %idx.i33 = zext nneg i32 %tid.i30 to i64
  %slot.i34 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i33
  %desc.i35 = load ptr, ptr %slot.i34, align 8
  %35 = icmp eq ptr %desc.i35, null
  br i1 %35, label %skip_dtor.i31, label %read_dtor.i36

read_dtor.i36:                                    ; preds = %lookup_desc.i32
  %dtorp.i37 = getelementptr inbounds nuw i8, ptr %desc.i35, i64 16
  %dtor.i38 = load ptr, ptr %dtorp.i37, align 8
  %36 = icmp eq ptr %dtor.i38, null
  br i1 %36, label %skip_dtor.i31, label %call_dtor.i39

call_dtor.i39:                                    ; preds = %read_dtor.i36
  tail call void %dtor.i38(ptr nonnull %30)
  br label %skip_dtor.i31

skip_dtor.i31:                                    ; preds = %call_dtor.i39, %read_dtor.i36, %lookup_desc.i32, %do_free.i28
  tail call void @bucle_pool_free(ptr %hdr.i25)
  br label %bucle_arc_release.exit40

bucle_arc_release.exit40:                         ; preds = %bucle_arc_release.exit21, %do_release.i24, %skip_dtor.i31
  store ptr %24, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.2.ra, i64 8), align 8
  %rc.i43 = load i64, ptr %hdr.i22, align 4
  %rc1.i44 = add i64 %rc.i43, -1
  store i64 %rc1.i44, ptr %hdr.i22, align 4
  %37 = icmp eq i64 %rc1.i44, 0
  br i1 %37, label %do_free.i45, label %bucle_arc_release.exit57

do_free.i45:                                      ; preds = %bucle_arc_release.exit40
  %tidp.i46 = getelementptr i8, ptr %24, i64 -8
  %tid.i47 = load i32, ptr %tidp.i46, align 4
  %38 = add i32 %tid.i47, -1
  %39 = icmp ult i32 %38, 63
  br i1 %39, label %lookup_desc.i49, label %skip_dtor.i48

lookup_desc.i49:                                  ; preds = %do_free.i45
  %idx.i50 = zext nneg i32 %tid.i47 to i64
  %slot.i51 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i50
  %desc.i52 = load ptr, ptr %slot.i51, align 8
  %40 = icmp eq ptr %desc.i52, null
  br i1 %40, label %skip_dtor.i48, label %read_dtor.i53

read_dtor.i53:                                    ; preds = %lookup_desc.i49
  %dtorp.i54 = getelementptr inbounds nuw i8, ptr %desc.i52, i64 16
  %dtor.i55 = load ptr, ptr %dtorp.i54, align 8
  %41 = icmp eq ptr %dtor.i55, null
  br i1 %41, label %skip_dtor.i48, label %call_dtor.i56

call_dtor.i56:                                    ; preds = %read_dtor.i53
  tail call void %dtor.i55(ptr nonnull %24)
  br label %skip_dtor.i48

skip_dtor.i48:                                    ; preds = %call_dtor.i56, %read_dtor.i53, %lookup_desc.i49, %do_free.i45
  tail call void @bucle_pool_free(ptr %hdr.i22)
  br label %bucle_arc_release.exit57

bucle_arc_release.exit57:                         ; preds = %bucle_arc_release.exit40, %skip_dtor.i48
  store i64 8, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.2.ra, i64 16), align 16
  %42 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %43 = getelementptr inbounds nuw i8, ptr %42, i64 16
  %44 = load ptr, ptr %43, align 8, !tbaa !20
  store i8 121, ptr %44, align 1
  %45 = load ptr, ptr %43, align 8, !tbaa !20
  %46 = getelementptr inbounds nuw i8, ptr %45, i64 1
  store i8 0, ptr %46, align 1, !tbaa !25
  store i64 1, ptr %42, align 8, !tbaa !26
  %hdr.i58 = getelementptr i8, ptr %42, i64 -16
  %rc.i59 = load i64, ptr %hdr.i58, align 8
  %47 = add i64 %rc.i59, 1
  store i64 %47, ptr %hdr.i58, align 8
  %48 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.2.ra, i64 24), align 8
  %49 = icmp eq ptr %48, null
  br i1 %49, label %bucle_arc_release.exit76, label %do_release.i60

do_release.i60:                                   ; preds = %bucle_arc_release.exit57
  %hdr.i61 = getelementptr i8, ptr %48, i64 -16
  %rc.i62 = load i64, ptr %hdr.i61, align 4
  %rc1.i63 = add i64 %rc.i62, -1
  store i64 %rc1.i63, ptr %hdr.i61, align 4
  %50 = icmp eq i64 %rc1.i63, 0
  br i1 %50, label %do_free.i64, label %bucle_arc_release.exit76

do_free.i64:                                      ; preds = %do_release.i60
  %tidp.i65 = getelementptr i8, ptr %48, i64 -8
  %tid.i66 = load i32, ptr %tidp.i65, align 4
  %51 = add i32 %tid.i66, -1
  %52 = icmp ult i32 %51, 63
  br i1 %52, label %lookup_desc.i68, label %skip_dtor.i67

lookup_desc.i68:                                  ; preds = %do_free.i64
  %idx.i69 = zext nneg i32 %tid.i66 to i64
  %slot.i70 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i69
  %desc.i71 = load ptr, ptr %slot.i70, align 8
  %53 = icmp eq ptr %desc.i71, null
  br i1 %53, label %skip_dtor.i67, label %read_dtor.i72

read_dtor.i72:                                    ; preds = %lookup_desc.i68
  %dtorp.i73 = getelementptr inbounds nuw i8, ptr %desc.i71, i64 16
  %dtor.i74 = load ptr, ptr %dtorp.i73, align 8
  %54 = icmp eq ptr %dtor.i74, null
  br i1 %54, label %skip_dtor.i67, label %call_dtor.i75

call_dtor.i75:                                    ; preds = %read_dtor.i72
  tail call void %dtor.i74(ptr nonnull %48)
  br label %skip_dtor.i67

skip_dtor.i67:                                    ; preds = %call_dtor.i75, %read_dtor.i72, %lookup_desc.i68, %do_free.i64
  tail call void @bucle_pool_free(ptr %hdr.i61)
  br label %bucle_arc_release.exit76

bucle_arc_release.exit76:                         ; preds = %bucle_arc_release.exit57, %do_release.i60, %skip_dtor.i67
  store ptr %42, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.2.ra, i64 24), align 8
  %rc.i79 = load i64, ptr %hdr.i58, align 4
  %rc1.i80 = add i64 %rc.i79, -1
  store i64 %rc1.i80, ptr %hdr.i58, align 4
  %55 = icmp eq i64 %rc1.i80, 0
  br i1 %55, label %do_free.i81, label %bucle_arc_release.exit93

do_free.i81:                                      ; preds = %bucle_arc_release.exit76
  %tidp.i82 = getelementptr i8, ptr %42, i64 -8
  %tid.i83 = load i32, ptr %tidp.i82, align 4
  %56 = add i32 %tid.i83, -1
  %57 = icmp ult i32 %56, 63
  br i1 %57, label %lookup_desc.i85, label %skip_dtor.i84

lookup_desc.i85:                                  ; preds = %do_free.i81
  %idx.i86 = zext nneg i32 %tid.i83 to i64
  %slot.i87 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i86
  %desc.i88 = load ptr, ptr %slot.i87, align 8
  %58 = icmp eq ptr %desc.i88, null
  br i1 %58, label %skip_dtor.i84, label %read_dtor.i89

read_dtor.i89:                                    ; preds = %lookup_desc.i85
  %dtorp.i90 = getelementptr inbounds nuw i8, ptr %desc.i88, i64 16
  %dtor.i91 = load ptr, ptr %dtorp.i90, align 8
  %59 = icmp eq ptr %dtor.i91, null
  br i1 %59, label %skip_dtor.i84, label %call_dtor.i92

call_dtor.i92:                                    ; preds = %read_dtor.i89
  tail call void %dtor.i91(ptr nonnull %42)
  br label %skip_dtor.i84

skip_dtor.i84:                                    ; preds = %call_dtor.i92, %read_dtor.i89, %lookup_desc.i85, %do_free.i81
  tail call void @bucle_pool_free(ptr %hdr.i58)
  br label %bucle_arc_release.exit93

bucle_arc_release.exit93:                         ; preds = %bucle_arc_release.exit76, %skip_dtor.i84
  store i64 0, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.b, i64 8), align 8
  store i64 30, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.b, i64 16), align 16
  store i64 40, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.b, i64 24), align 8
  %60 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %61 = getelementptr inbounds nuw i8, ptr %60, i64 16
  %62 = load ptr, ptr %61, align 8, !tbaa !20
  store i8 98, ptr %62, align 1
  %63 = load ptr, ptr %61, align 8, !tbaa !20
  %64 = getelementptr inbounds nuw i8, ptr %63, i64 1
  store i8 0, ptr %64, align 1, !tbaa !25
  store i64 1, ptr %60, align 8, !tbaa !26
  %hdr.i94 = getelementptr i8, ptr %60, i64 -16
  %rc.i95 = load i64, ptr %hdr.i94, align 8
  %65 = add i64 %rc.i95, 1
  store i64 %65, ptr %hdr.i94, align 8
  %66 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.b, i64 32), align 16
  %67 = icmp eq ptr %66, null
  br i1 %67, label %bucle_arc_release.exit112, label %do_release.i96

do_release.i96:                                   ; preds = %bucle_arc_release.exit93
  %hdr.i97 = getelementptr i8, ptr %66, i64 -16
  %rc.i98 = load i64, ptr %hdr.i97, align 4
  %rc1.i99 = add i64 %rc.i98, -1
  store i64 %rc1.i99, ptr %hdr.i97, align 4
  %68 = icmp eq i64 %rc1.i99, 0
  br i1 %68, label %do_free.i100, label %bucle_arc_release.exit112

do_free.i100:                                     ; preds = %do_release.i96
  %tidp.i101 = getelementptr i8, ptr %66, i64 -8
  %tid.i102 = load i32, ptr %tidp.i101, align 4
  %69 = add i32 %tid.i102, -1
  %70 = icmp ult i32 %69, 63
  br i1 %70, label %lookup_desc.i104, label %skip_dtor.i103

lookup_desc.i104:                                 ; preds = %do_free.i100
  %idx.i105 = zext nneg i32 %tid.i102 to i64
  %slot.i106 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i105
  %desc.i107 = load ptr, ptr %slot.i106, align 8
  %71 = icmp eq ptr %desc.i107, null
  br i1 %71, label %skip_dtor.i103, label %read_dtor.i108

read_dtor.i108:                                   ; preds = %lookup_desc.i104
  %dtorp.i109 = getelementptr inbounds nuw i8, ptr %desc.i107, i64 16
  %dtor.i110 = load ptr, ptr %dtorp.i109, align 8
  %72 = icmp eq ptr %dtor.i110, null
  br i1 %72, label %skip_dtor.i103, label %call_dtor.i111

call_dtor.i111:                                   ; preds = %read_dtor.i108
  tail call void %dtor.i110(ptr nonnull %66)
  br label %skip_dtor.i103

skip_dtor.i103:                                   ; preds = %call_dtor.i111, %read_dtor.i108, %lookup_desc.i104, %do_free.i100
  tail call void @bucle_pool_free(ptr %hdr.i97)
  br label %bucle_arc_release.exit112

bucle_arc_release.exit112:                        ; preds = %bucle_arc_release.exit93, %do_release.i96, %skip_dtor.i103
  store ptr %60, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.b, i64 32), align 16
  %rc.i115 = load i64, ptr %hdr.i94, align 4
  %rc1.i116 = add i64 %rc.i115, -1
  store i64 %rc1.i116, ptr %hdr.i94, align 4
  %73 = icmp eq i64 %rc1.i116, 0
  br i1 %73, label %do_free.i117, label %bucle_arc_release.exit129

do_free.i117:                                     ; preds = %bucle_arc_release.exit112
  %tidp.i118 = getelementptr i8, ptr %60, i64 -8
  %tid.i119 = load i32, ptr %tidp.i118, align 4
  %74 = add i32 %tid.i119, -1
  %75 = icmp ult i32 %74, 63
  br i1 %75, label %lookup_desc.i121, label %skip_dtor.i120

lookup_desc.i121:                                 ; preds = %do_free.i117
  %idx.i122 = zext nneg i32 %tid.i119 to i64
  %slot.i123 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i122
  %desc.i124 = load ptr, ptr %slot.i123, align 8
  %76 = icmp eq ptr %desc.i124, null
  br i1 %76, label %skip_dtor.i120, label %read_dtor.i125

read_dtor.i125:                                   ; preds = %lookup_desc.i121
  %dtorp.i126 = getelementptr inbounds nuw i8, ptr %desc.i124, i64 16
  %dtor.i127 = load ptr, ptr %dtorp.i126, align 8
  %77 = icmp eq ptr %dtor.i127, null
  br i1 %77, label %skip_dtor.i120, label %call_dtor.i128

call_dtor.i128:                                   ; preds = %read_dtor.i125
  tail call void %dtor.i127(ptr nonnull %60)
  br label %skip_dtor.i120

skip_dtor.i120:                                   ; preds = %call_dtor.i128, %read_dtor.i125, %lookup_desc.i121, %do_free.i117
  tail call void @bucle_pool_free(ptr %hdr.i94)
  br label %bucle_arc_release.exit129

bucle_arc_release.exit129:                        ; preds = %bucle_arc_release.exit112, %skip_dtor.i120
  %78 = tail call dereferenceable_or_null(16) ptr @bucle_pool_malloc(i64 16)
  %79 = icmp eq ptr %78, null
  br i1 %79, label %oom.err0, label %oom.ok1

oom.err0:                                         ; preds = %bucle_arc_release.exit129
  tail call void @bucle_rt_out_of_memory(ptr nonnull @.str.lit.239)
  unreachable

oom.ok1:                                          ; preds = %bucle_arc_release.exit129
  %80 = getelementptr inbounds nuw i8, ptr %78, i64 8
  store i64 0, ptr %80, align 1
  store ptr %78, ptr @__bucle.src.1.p, align 8
  store i64 50, ptr %78, align 4
  %81 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %82 = getelementptr inbounds nuw i8, ptr %81, i64 16
  %83 = load ptr, ptr %82, align 8, !tbaa !20
  store i8 112, ptr %83, align 1
  %84 = load ptr, ptr %82, align 8, !tbaa !20
  %85 = getelementptr inbounds nuw i8, ptr %84, i64 1
  store i8 0, ptr %85, align 1, !tbaa !25
  store i64 1, ptr %81, align 8, !tbaa !26
  %86 = load ptr, ptr @__bucle.src.1.p, align 8
  %87 = getelementptr inbounds nuw i8, ptr %86, i64 8
  %hdr.i130 = getelementptr i8, ptr %81, i64 -16
  %rc.i131 = load i64, ptr %hdr.i130, align 8
  %88 = add i64 %rc.i131, 1
  store i64 %88, ptr %hdr.i130, align 8
  %89 = load ptr, ptr %87, align 8
  %90 = icmp eq ptr %89, null
  br i1 %90, label %bucle_arc_release.exit148, label %do_release.i132

do_release.i132:                                  ; preds = %oom.ok1
  %hdr.i133 = getelementptr i8, ptr %89, i64 -16
  %rc.i134 = load i64, ptr %hdr.i133, align 4
  %rc1.i135 = add i64 %rc.i134, -1
  store i64 %rc1.i135, ptr %hdr.i133, align 4
  %91 = icmp eq i64 %rc1.i135, 0
  br i1 %91, label %do_free.i136, label %bucle_arc_release.exit148

do_free.i136:                                     ; preds = %do_release.i132
  %tidp.i137 = getelementptr i8, ptr %89, i64 -8
  %tid.i138 = load i32, ptr %tidp.i137, align 4
  %92 = add i32 %tid.i138, -1
  %93 = icmp ult i32 %92, 63
  br i1 %93, label %lookup_desc.i140, label %skip_dtor.i139

lookup_desc.i140:                                 ; preds = %do_free.i136
  %idx.i141 = zext nneg i32 %tid.i138 to i64
  %slot.i142 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i141
  %desc.i143 = load ptr, ptr %slot.i142, align 8
  %94 = icmp eq ptr %desc.i143, null
  br i1 %94, label %skip_dtor.i139, label %read_dtor.i144

read_dtor.i144:                                   ; preds = %lookup_desc.i140
  %dtorp.i145 = getelementptr inbounds nuw i8, ptr %desc.i143, i64 16
  %dtor.i146 = load ptr, ptr %dtorp.i145, align 8
  %95 = icmp eq ptr %dtor.i146, null
  br i1 %95, label %skip_dtor.i139, label %call_dtor.i147

call_dtor.i147:                                   ; preds = %read_dtor.i144
  tail call void %dtor.i146(ptr nonnull %89)
  br label %skip_dtor.i139

skip_dtor.i139:                                   ; preds = %call_dtor.i147, %read_dtor.i144, %lookup_desc.i140, %do_free.i136
  tail call void @bucle_pool_free(ptr %hdr.i133)
  br label %bucle_arc_release.exit148

bucle_arc_release.exit148:                        ; preds = %oom.ok1, %do_release.i132, %skip_dtor.i139
  store ptr %81, ptr %87, align 8
  %rc.i151 = load i64, ptr %hdr.i130, align 4
  %rc1.i152 = add i64 %rc.i151, -1
  store i64 %rc1.i152, ptr %hdr.i130, align 4
  %96 = icmp eq i64 %rc1.i152, 0
  br i1 %96, label %do_free.i153, label %bucle_arc_release.exit165

do_free.i153:                                     ; preds = %bucle_arc_release.exit148
  %tidp.i154 = getelementptr i8, ptr %81, i64 -8
  %tid.i155 = load i32, ptr %tidp.i154, align 4
  %97 = add i32 %tid.i155, -1
  %98 = icmp ult i32 %97, 63
  br i1 %98, label %lookup_desc.i157, label %skip_dtor.i156

lookup_desc.i157:                                 ; preds = %do_free.i153
  %idx.i158 = zext nneg i32 %tid.i155 to i64
  %slot.i159 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i158
  %desc.i160 = load ptr, ptr %slot.i159, align 8
  %99 = icmp eq ptr %desc.i160, null
  br i1 %99, label %skip_dtor.i156, label %read_dtor.i161

read_dtor.i161:                                   ; preds = %lookup_desc.i157
  %dtorp.i162 = getelementptr inbounds nuw i8, ptr %desc.i160, i64 16
  %dtor.i163 = load ptr, ptr %dtorp.i162, align 8
  %100 = icmp eq ptr %dtor.i163, null
  br i1 %100, label %skip_dtor.i156, label %call_dtor.i164

call_dtor.i164:                                   ; preds = %read_dtor.i161
  tail call void %dtor.i163(ptr nonnull %81)
  br label %skip_dtor.i156

skip_dtor.i156:                                   ; preds = %call_dtor.i164, %read_dtor.i161, %lookup_desc.i157, %do_free.i153
  tail call void @bucle_pool_free(ptr %hdr.i130)
  br label %bucle_arc_release.exit165

bucle_arc_release.exit165:                        ; preds = %bucle_arc_release.exit148, %skip_dtor.i156
  %101 = tail call dereferenceable_or_null(8) ptr @bucle_pool_malloc(i64 8)
  %102 = icmp eq ptr %101, null
  br i1 %102, label %oom.err2, label %bucle_array_index.exit

oom.err2:                                         ; preds = %bucle_arc_release.exit165
  tail call void @bucle_rt_out_of_memory(ptr nonnull @.str.lit.239)
  unreachable

bucle_array_index.exit:                           ; preds = %bucle_arc_release.exit165
  store ptr %101, ptr @__bucle.src.2.pn, align 8
  store i64 60, ptr %101, align 4
  store i64 2, ptr @__bucle.src.1.i, align 8
  %103 = load <2 x i64>, ptr @__bucle.src.1.a, align 16
  %104 = add <2 x i64> %103, splat (i64 1)
  store <2 x i64> %104, ptr @__bucle.src.1.a, align 16
  %105 = load i64, ptr @__bucle.src.1.r, align 8
  %106 = add i64 %105, 1
  store i64 %106, ptr @__bucle.src.1.r, align 8
  %107 = load i64, ptr @__bucle.src.2.ra, align 16
  %108 = add i64 %107, 1
  store i64 %108, ptr @__bucle.src.2.ra, align 16
  tail call fastcc void @__bucle.src.4.incr(ptr nonnull @__bucle.src.2.ra)
  %109 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.m, i64 24), align 8
  %110 = add i64 %109, 1
  store i64 %110, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.m, i64 24), align 8
  %111 = load <2 x i64>, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.b, i64 16), align 16
  %112 = add <2 x i64> %111, splat (i64 1)
  store <2 x i64> %112, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.b, i64 16), align 16
  tail call fastcc void @__bucle.src.4.incr(ptr nonnull getelementptr inbounds nuw (i8, ptr @__bucle.src.1.b, i64 24))
  %113 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.b, i64 8), align 8
  %114 = add i64 %113, 100
  store i64 %114, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.b, i64 8), align 8
  %115 = load ptr, ptr @__bucle.src.1.p, align 8
  %116 = load i64, ptr %115, align 4
  %117 = add i64 %116, 1
  store i64 %117, ptr %115, align 4
  %118 = load ptr, ptr @__bucle.src.1.p, align 8
  tail call fastcc void @__bucle.src.4.incr(ptr %118)
  %119 = load ptr, ptr @__bucle.src.2.pn, align 8
  %120 = load i64, ptr %119, align 4
  %121 = add i64 %120, 1
  store i64 %121, ptr %119, align 4
  %122 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %123 = getelementptr inbounds nuw i8, ptr %122, i64 16
  %124 = load ptr, ptr %123, align 8, !tbaa !20
  store i8 63, ptr %124, align 1
  %125 = load ptr, ptr %123, align 8, !tbaa !20
  %126 = getelementptr inbounds nuw i8, ptr %125, i64 1
  store i8 0, ptr %126, align 1, !tbaa !25
  store i64 1, ptr %122, align 8, !tbaa !26
  %127 = load ptr, ptr %123, align 8, !tbaa !20
  %128 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 8), align 8
  %129 = tail call ptr @bucle_string_arc_append(ptr %128, ptr %127, i64 1)
  store ptr %129, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 8), align 8
  %hdr.i.i = getelementptr i8, ptr %122, i64 -16
  %rc.i.i = load i64, ptr %hdr.i.i, align 8
  %rc1.i.i = add i64 %rc.i.i, -1
  store i64 %rc1.i.i, ptr %hdr.i.i, align 8
  %130 = icmp eq i64 %rc1.i.i, 0
  br i1 %130, label %do_free.i.i, label %__bucle.src.4.mark.exit

do_free.i.i:                                      ; preds = %bucle_array_index.exit
  %tidp.i.i = getelementptr i8, ptr %122, i64 -8
  %tid.i.i = load i32, ptr %tidp.i.i, align 4
  %131 = add i32 %tid.i.i, -1
  %132 = icmp ult i32 %131, 63
  br i1 %132, label %lookup_desc.i.i, label %skip_dtor.i.i

lookup_desc.i.i:                                  ; preds = %do_free.i.i
  %idx.i.i166 = zext nneg i32 %tid.i.i to i64
  %slot.i.i167 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i166
  %desc.i.i = load ptr, ptr %slot.i.i167, align 8
  %133 = icmp eq ptr %desc.i.i, null
  br i1 %133, label %skip_dtor.i.i, label %read_dtor.i.i

read_dtor.i.i:                                    ; preds = %lookup_desc.i.i
  %dtorp.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i, i64 16
  %dtor.i.i = load ptr, ptr %dtorp.i.i, align 8
  %134 = icmp eq ptr %dtor.i.i, null
  br i1 %134, label %skip_dtor.i.i, label %call_dtor.i.i

call_dtor.i.i:                                    ; preds = %read_dtor.i.i
  tail call void %dtor.i.i(ptr nonnull %122)
  br label %skip_dtor.i.i

skip_dtor.i.i:                                    ; preds = %call_dtor.i.i, %read_dtor.i.i, %lookup_desc.i.i, %do_free.i.i
  tail call void @bucle_pool_free(ptr %hdr.i.i)
  br label %__bucle.src.4.mark.exit

__bucle.src.4.mark.exit:                          ; preds = %bucle_array_index.exit, %skip_dtor.i.i
  %135 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %136 = getelementptr inbounds nuw i8, ptr %135, i64 16
  %137 = load ptr, ptr %136, align 8, !tbaa !20
  store i8 63, ptr %137, align 1
  %138 = load ptr, ptr %136, align 8, !tbaa !20
  %139 = getelementptr inbounds nuw i8, ptr %138, i64 1
  store i8 0, ptr %139, align 1, !tbaa !25
  store i64 1, ptr %135, align 8, !tbaa !26
  %140 = load ptr, ptr %136, align 8, !tbaa !20
  %141 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.2.ra, i64 24), align 8
  %142 = tail call ptr @bucle_string_arc_append(ptr %141, ptr %140, i64 1)
  store ptr %142, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.2.ra, i64 24), align 8
  %hdr.i.i168 = getelementptr i8, ptr %135, i64 -16
  %rc.i.i169 = load i64, ptr %hdr.i.i168, align 8
  %rc1.i.i170 = add i64 %rc.i.i169, -1
  store i64 %rc1.i.i170, ptr %hdr.i.i168, align 8
  %143 = icmp eq i64 %rc1.i.i170, 0
  br i1 %143, label %do_free.i.i171, label %__bucle.src.4.mark.exit183

do_free.i.i171:                                   ; preds = %__bucle.src.4.mark.exit
  %tidp.i.i172 = getelementptr i8, ptr %135, i64 -8
  %tid.i.i173 = load i32, ptr %tidp.i.i172, align 4
  %144 = add i32 %tid.i.i173, -1
  %145 = icmp ult i32 %144, 63
  br i1 %145, label %lookup_desc.i.i175, label %skip_dtor.i.i174

lookup_desc.i.i175:                               ; preds = %do_free.i.i171
  %idx.i.i176 = zext nneg i32 %tid.i.i173 to i64
  %slot.i.i177 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i176
  %desc.i.i178 = load ptr, ptr %slot.i.i177, align 8
  %146 = icmp eq ptr %desc.i.i178, null
  br i1 %146, label %skip_dtor.i.i174, label %read_dtor.i.i179

read_dtor.i.i179:                                 ; preds = %lookup_desc.i.i175
  %dtorp.i.i180 = getelementptr inbounds nuw i8, ptr %desc.i.i178, i64 16
  %dtor.i.i181 = load ptr, ptr %dtorp.i.i180, align 8
  %147 = icmp eq ptr %dtor.i.i181, null
  br i1 %147, label %skip_dtor.i.i174, label %call_dtor.i.i182

call_dtor.i.i182:                                 ; preds = %read_dtor.i.i179
  tail call void %dtor.i.i181(ptr nonnull %135)
  br label %skip_dtor.i.i174

skip_dtor.i.i174:                                 ; preds = %call_dtor.i.i182, %read_dtor.i.i179, %lookup_desc.i.i175, %do_free.i.i171
  tail call void @bucle_pool_free(ptr %hdr.i.i168)
  br label %__bucle.src.4.mark.exit183

__bucle.src.4.mark.exit183:                       ; preds = %__bucle.src.4.mark.exit, %skip_dtor.i.i174
  store i64 0, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.m, i64 32), align 16
  %148 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.a, i64 16), align 16
  %149 = add i64 %148, 1
  store i64 %149, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.a, i64 16), align 16
  %150 = shl i64 %149, 1
  %151 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %150)
  %putchar.i = tail call i32 @putchar(i32 10)
  %152 = load <2 x i64>, ptr @__bucle.src.1.a, align 16
  %153 = shufflevector <2 x i64> %152, <2 x i64> poison, <2 x i32> <i32 1, i32 0>
  store <2 x i64> %153, ptr @__bucle.src.1.a, align 16
  %154 = load i64, ptr @__bucle.src.2.ra, align 16
  %155 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.2.ra, i64 16), align 16
  store i64 %155, ptr @__bucle.src.2.ra, align 16
  %156 = add i64 %154, 1
  store i64 %156, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.2.ra, i64 16), align 16
  %157 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %158 = getelementptr inbounds nuw i8, ptr %157, i64 16
  %159 = load ptr, ptr %158, align 8, !tbaa !20
  store i8 63, ptr %159, align 1
  %160 = load ptr, ptr %158, align 8, !tbaa !20
  %161 = getelementptr inbounds nuw i8, ptr %160, i64 1
  store i8 0, ptr %161, align 1, !tbaa !25
  store i64 1, ptr %157, align 8, !tbaa !26
  %162 = load ptr, ptr %158, align 8, !tbaa !20
  %163 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.2.ra, i64 24), align 8
  %164 = tail call ptr @bucle_string_arc_append(ptr %163, ptr %162, i64 1)
  store ptr %164, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.2.ra, i64 24), align 8
  %hdr.i.i.i = getelementptr i8, ptr %157, i64 -16
  %rc.i.i.i = load i64, ptr %hdr.i.i.i, align 8
  %rc1.i.i.i = add i64 %rc.i.i.i, -1
  store i64 %rc1.i.i.i, ptr %hdr.i.i.i, align 8
  %165 = icmp eq i64 %rc1.i.i.i, 0
  br i1 %165, label %do_free.i.i.i, label %__bucle.src.10.throughvar.exit

do_free.i.i.i:                                    ; preds = %__bucle.src.4.mark.exit183
  %tidp.i.i.i = getelementptr i8, ptr %157, i64 -8
  %tid.i.i.i = load i32, ptr %tidp.i.i.i, align 4
  %166 = add i32 %tid.i.i.i, -1
  %167 = icmp ult i32 %166, 63
  br i1 %167, label %lookup_desc.i.i.i, label %skip_dtor.i.i.i

lookup_desc.i.i.i:                                ; preds = %do_free.i.i.i
  %idx.i.i.i = zext nneg i32 %tid.i.i.i to i64
  %slot.i.i.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i
  %desc.i.i.i = load ptr, ptr %slot.i.i.i, align 8
  %168 = icmp eq ptr %desc.i.i.i, null
  br i1 %168, label %skip_dtor.i.i.i, label %read_dtor.i.i.i

read_dtor.i.i.i:                                  ; preds = %lookup_desc.i.i.i
  %dtorp.i.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i.i, i64 16
  %dtor.i.i.i = load ptr, ptr %dtorp.i.i.i, align 8
  %169 = icmp eq ptr %dtor.i.i.i, null
  br i1 %169, label %skip_dtor.i.i.i, label %call_dtor.i.i.i

call_dtor.i.i.i:                                  ; preds = %read_dtor.i.i.i
  tail call void %dtor.i.i.i(ptr nonnull %157)
  br label %skip_dtor.i.i.i

skip_dtor.i.i.i:                                  ; preds = %call_dtor.i.i.i, %read_dtor.i.i.i, %lookup_desc.i.i.i, %do_free.i.i.i
  tail call void @bucle_pool_free(ptr %hdr.i.i.i)
  br label %__bucle.src.10.throughvar.exit

__bucle.src.10.throughvar.exit:                   ; preds = %__bucle.src.4.mark.exit183, %skip_dtor.i.i.i
  %170 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.b, i64 16), align 16
  %171 = add i64 %170, 1
  store i64 %171, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.b, i64 16), align 16
  %.sroa.0.0.copyload.i = load i64, ptr @__bucle.src.1.a, align 16
  %172 = add i64 %.sroa.0.0.copyload.i, 1
  %173 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 5)
  %174 = getelementptr inbounds nuw i8, ptr %173, i64 16
  %175 = load ptr, ptr %174, align 8, !tbaa !20
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(5) %175, ptr noundef nonnull align 1 dereferenceable(5) @.str.lit.88, i64 5, i1 false)
  %176 = load ptr, ptr %174, align 8, !tbaa !20
  %177 = getelementptr inbounds nuw i8, ptr %176, i64 5
  store i8 0, ptr %177, align 1, !tbaa !25
  store i64 5, ptr %173, align 8, !tbaa !26
  %178 = load ptr, ptr %174, align 8, !tbaa !20
  %179 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.47, ptr noundef %178) #28
  %180 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %172)
  %putchar.i.i = tail call i32 @putchar(i32 10)
  %hdr.i.i184 = getelementptr i8, ptr %173, i64 -16
  %rc.i.i185 = load i64, ptr %hdr.i.i184, align 8
  %rc1.i.i186 = add i64 %rc.i.i185, -1
  store i64 %rc1.i.i186, ptr %hdr.i.i184, align 8
  %181 = icmp eq i64 %rc1.i.i186, 0
  br i1 %181, label %do_free.i.i187, label %__bucle.src.12.throughvalue.exit

do_free.i.i187:                                   ; preds = %__bucle.src.10.throughvar.exit
  %tidp.i.i188 = getelementptr i8, ptr %173, i64 -8
  %tid.i.i189 = load i32, ptr %tidp.i.i188, align 4
  %182 = add i32 %tid.i.i189, -1
  %183 = icmp ult i32 %182, 63
  br i1 %183, label %lookup_desc.i.i191, label %skip_dtor.i.i190

lookup_desc.i.i191:                               ; preds = %do_free.i.i187
  %idx.i.i192 = zext nneg i32 %tid.i.i189 to i64
  %slot.i.i193 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i192
  %desc.i.i194 = load ptr, ptr %slot.i.i193, align 8
  %184 = icmp eq ptr %desc.i.i194, null
  br i1 %184, label %skip_dtor.i.i190, label %read_dtor.i.i195

read_dtor.i.i195:                                 ; preds = %lookup_desc.i.i191
  %dtorp.i.i196 = getelementptr inbounds nuw i8, ptr %desc.i.i194, i64 16
  %dtor.i.i197 = load ptr, ptr %dtorp.i.i196, align 8
  %185 = icmp eq ptr %dtor.i.i197, null
  br i1 %185, label %skip_dtor.i.i190, label %call_dtor.i.i198

call_dtor.i.i198:                                 ; preds = %read_dtor.i.i195
  tail call void %dtor.i.i197(ptr nonnull %173)
  br label %skip_dtor.i.i190

skip_dtor.i.i190:                                 ; preds = %call_dtor.i.i198, %read_dtor.i.i195, %lookup_desc.i.i191, %do_free.i.i187
  tail call void @bucle_pool_free(ptr %hdr.i.i184)
  br label %__bucle.src.12.throughvalue.exit

__bucle.src.12.throughvalue.exit:                 ; preds = %__bucle.src.10.throughvar.exit, %skip_dtor.i.i190
  %186 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.a, i64 16), align 16
  %187 = add i64 %186, 1
  store i64 %187, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.a, i64 16), align 16
  %188 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.2.ra, i64 16), align 16
  %189 = add i64 %188, 1
  store i64 %189, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.2.ra, i64 16), align 16
  %190 = load i64, ptr @__bucle.src.1.a, align 16
  %191 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %190)
  %192 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %193 = getelementptr inbounds nuw i8, ptr %192, i64 16
  %194 = load ptr, ptr %193, align 8, !tbaa !20
  store i8 32, ptr %194, align 1
  %195 = load ptr, ptr %193, align 8, !tbaa !20
  %196 = getelementptr inbounds nuw i8, ptr %195, i64 1
  store i8 0, ptr %196, align 1, !tbaa !25
  store i64 1, ptr %192, align 8, !tbaa !26
  %197 = load ptr, ptr %193, align 8, !tbaa !20
  %198 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.47, ptr noundef %197) #28
  %199 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.a, i64 8), align 8
  %200 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %199)
  %201 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %202 = getelementptr inbounds nuw i8, ptr %201, i64 16
  %203 = load ptr, ptr %202, align 8, !tbaa !20
  store i8 32, ptr %203, align 1
  %204 = load ptr, ptr %202, align 8, !tbaa !20
  %205 = getelementptr inbounds nuw i8, ptr %204, i64 1
  store i8 0, ptr %205, align 1, !tbaa !25
  store i64 1, ptr %201, align 8, !tbaa !26
  %206 = load ptr, ptr %202, align 8, !tbaa !20
  %207 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.47, ptr noundef %206) #28
  %208 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.a, i64 16), align 16
  %209 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %208)
  %putchar.i199 = tail call i32 @putchar(i32 10)
  %hdr.i201 = getelementptr i8, ptr %201, i64 -16
  %rc.i202 = load i64, ptr %hdr.i201, align 8
  %rc1.i203 = add i64 %rc.i202, -1
  store i64 %rc1.i203, ptr %hdr.i201, align 8
  %210 = icmp eq i64 %rc1.i203, 0
  br i1 %210, label %do_free.i204, label %bucle_arc_release.exit216

do_free.i204:                                     ; preds = %__bucle.src.12.throughvalue.exit
  %tidp.i205 = getelementptr i8, ptr %201, i64 -8
  %tid.i206 = load i32, ptr %tidp.i205, align 4
  %211 = add i32 %tid.i206, -1
  %212 = icmp ult i32 %211, 63
  br i1 %212, label %lookup_desc.i208, label %skip_dtor.i207

lookup_desc.i208:                                 ; preds = %do_free.i204
  %idx.i209 = zext nneg i32 %tid.i206 to i64
  %slot.i210 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i209
  %desc.i211 = load ptr, ptr %slot.i210, align 8
  %213 = icmp eq ptr %desc.i211, null
  br i1 %213, label %skip_dtor.i207, label %read_dtor.i212

read_dtor.i212:                                   ; preds = %lookup_desc.i208
  %dtorp.i213 = getelementptr inbounds nuw i8, ptr %desc.i211, i64 16
  %dtor.i214 = load ptr, ptr %dtorp.i213, align 8
  %214 = icmp eq ptr %dtor.i214, null
  br i1 %214, label %skip_dtor.i207, label %call_dtor.i215

call_dtor.i215:                                   ; preds = %read_dtor.i212
  tail call void %dtor.i214(ptr nonnull %201)
  br label %skip_dtor.i207

skip_dtor.i207:                                   ; preds = %call_dtor.i215, %read_dtor.i212, %lookup_desc.i208, %do_free.i204
  tail call void @bucle_pool_free(ptr %hdr.i201)
  br label %bucle_arc_release.exit216

bucle_arc_release.exit216:                        ; preds = %__bucle.src.12.throughvalue.exit, %skip_dtor.i207
  %hdr.i218 = getelementptr i8, ptr %192, i64 -16
  %rc.i219 = load i64, ptr %hdr.i218, align 4
  %rc1.i220 = add i64 %rc.i219, -1
  store i64 %rc1.i220, ptr %hdr.i218, align 4
  %215 = icmp eq i64 %rc1.i220, 0
  br i1 %215, label %do_free.i221, label %bucle_arc_release.exit233

do_free.i221:                                     ; preds = %bucle_arc_release.exit216
  %tidp.i222 = getelementptr i8, ptr %192, i64 -8
  %tid.i223 = load i32, ptr %tidp.i222, align 4
  %216 = add i32 %tid.i223, -1
  %217 = icmp ult i32 %216, 63
  br i1 %217, label %lookup_desc.i225, label %skip_dtor.i224

lookup_desc.i225:                                 ; preds = %do_free.i221
  %idx.i226 = zext nneg i32 %tid.i223 to i64
  %slot.i227 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i226
  %desc.i228 = load ptr, ptr %slot.i227, align 8
  %218 = icmp eq ptr %desc.i228, null
  br i1 %218, label %skip_dtor.i224, label %read_dtor.i229

read_dtor.i229:                                   ; preds = %lookup_desc.i225
  %dtorp.i230 = getelementptr inbounds nuw i8, ptr %desc.i228, i64 16
  %dtor.i231 = load ptr, ptr %dtorp.i230, align 8
  %219 = icmp eq ptr %dtor.i231, null
  br i1 %219, label %skip_dtor.i224, label %call_dtor.i232

call_dtor.i232:                                   ; preds = %read_dtor.i229
  tail call void %dtor.i231(ptr nonnull %192)
  br label %skip_dtor.i224

skip_dtor.i224:                                   ; preds = %call_dtor.i232, %read_dtor.i229, %lookup_desc.i225, %do_free.i221
  tail call void @bucle_pool_free(ptr %hdr.i218)
  br label %bucle_arc_release.exit233

bucle_arc_release.exit233:                        ; preds = %bucle_arc_release.exit216, %skip_dtor.i224
  %220 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.m, i64 24), align 8
  %221 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %220)
  %222 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %223 = getelementptr inbounds nuw i8, ptr %222, i64 16
  %224 = load ptr, ptr %223, align 8, !tbaa !20
  store i8 32, ptr %224, align 1
  %225 = load ptr, ptr %223, align 8, !tbaa !20
  %226 = getelementptr inbounds nuw i8, ptr %225, i64 1
  store i8 0, ptr %226, align 1, !tbaa !25
  store i64 1, ptr %222, align 8, !tbaa !26
  %227 = load ptr, ptr %223, align 8, !tbaa !20
  %228 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.47, ptr noundef %227) #28
  %229 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.m, i64 32), align 16
  %230 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %229)
  %putchar.i234 = tail call i32 @putchar(i32 10)
  %hdr.i236 = getelementptr i8, ptr %222, i64 -16
  %rc.i237 = load i64, ptr %hdr.i236, align 8
  %rc1.i238 = add i64 %rc.i237, -1
  store i64 %rc1.i238, ptr %hdr.i236, align 8
  %231 = icmp eq i64 %rc1.i238, 0
  br i1 %231, label %do_free.i239, label %bucle_arc_release.exit251

do_free.i239:                                     ; preds = %bucle_arc_release.exit233
  %tidp.i240 = getelementptr i8, ptr %222, i64 -8
  %tid.i241 = load i32, ptr %tidp.i240, align 4
  %232 = add i32 %tid.i241, -1
  %233 = icmp ult i32 %232, 63
  br i1 %233, label %lookup_desc.i243, label %skip_dtor.i242

lookup_desc.i243:                                 ; preds = %do_free.i239
  %idx.i244 = zext nneg i32 %tid.i241 to i64
  %slot.i245 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i244
  %desc.i246 = load ptr, ptr %slot.i245, align 8
  %234 = icmp eq ptr %desc.i246, null
  br i1 %234, label %skip_dtor.i242, label %read_dtor.i247

read_dtor.i247:                                   ; preds = %lookup_desc.i243
  %dtorp.i248 = getelementptr inbounds nuw i8, ptr %desc.i246, i64 16
  %dtor.i249 = load ptr, ptr %dtorp.i248, align 8
  %235 = icmp eq ptr %dtor.i249, null
  br i1 %235, label %skip_dtor.i242, label %call_dtor.i250

call_dtor.i250:                                   ; preds = %read_dtor.i247
  tail call void %dtor.i249(ptr nonnull %222)
  br label %skip_dtor.i242

skip_dtor.i242:                                   ; preds = %call_dtor.i250, %read_dtor.i247, %lookup_desc.i243, %do_free.i239
  tail call void @bucle_pool_free(ptr %hdr.i236)
  br label %bucle_arc_release.exit251

bucle_arc_release.exit251:                        ; preds = %bucle_arc_release.exit233, %skip_dtor.i242
  %236 = load i64, ptr @__bucle.src.1.r, align 8
  %237 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %236)
  %238 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %239 = getelementptr inbounds nuw i8, ptr %238, i64 16
  %240 = load ptr, ptr %239, align 8, !tbaa !20
  store i8 32, ptr %240, align 1
  %241 = load ptr, ptr %239, align 8, !tbaa !20
  %242 = getelementptr inbounds nuw i8, ptr %241, i64 1
  store i8 0, ptr %242, align 1, !tbaa !25
  store i64 1, ptr %238, align 8, !tbaa !26
  %243 = load ptr, ptr %239, align 8, !tbaa !20
  %244 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.47, ptr noundef %243) #28
  %245 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 8), align 8
  %246 = icmp eq ptr %245, null
  br i1 %246, label %write_cstr.exit, label %247

247:                                              ; preds = %bucle_arc_release.exit251
  %248 = getelementptr inbounds nuw i8, ptr %245, i64 16
  %249 = load ptr, ptr %248, align 8, !tbaa !20
  br label %write_cstr.exit

write_cstr.exit:                                  ; preds = %bucle_arc_release.exit251, %247
  %250 = phi ptr [ %249, %247 ], [ @kPascalEmptyStringData, %bucle_arc_release.exit251 ]
  %251 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.47, ptr noundef %250) #28
  %putchar.i252 = tail call i32 @putchar(i32 10)
  %hdr.i254 = getelementptr i8, ptr %238, i64 -16
  %rc.i255 = load i64, ptr %hdr.i254, align 4
  %rc1.i256 = add i64 %rc.i255, -1
  store i64 %rc1.i256, ptr %hdr.i254, align 4
  %252 = icmp eq i64 %rc1.i256, 0
  br i1 %252, label %do_free.i257, label %bucle_arc_release.exit269

do_free.i257:                                     ; preds = %write_cstr.exit
  %tidp.i258 = getelementptr i8, ptr %238, i64 -8
  %tid.i259 = load i32, ptr %tidp.i258, align 4
  %253 = add i32 %tid.i259, -1
  %254 = icmp ult i32 %253, 63
  br i1 %254, label %lookup_desc.i261, label %skip_dtor.i260

lookup_desc.i261:                                 ; preds = %do_free.i257
  %idx.i262 = zext nneg i32 %tid.i259 to i64
  %slot.i263 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i262
  %desc.i264 = load ptr, ptr %slot.i263, align 8
  %255 = icmp eq ptr %desc.i264, null
  br i1 %255, label %skip_dtor.i260, label %read_dtor.i265

read_dtor.i265:                                   ; preds = %lookup_desc.i261
  %dtorp.i266 = getelementptr inbounds nuw i8, ptr %desc.i264, i64 16
  %dtor.i267 = load ptr, ptr %dtorp.i266, align 8
  %256 = icmp eq ptr %dtor.i267, null
  br i1 %256, label %skip_dtor.i260, label %call_dtor.i268

call_dtor.i268:                                   ; preds = %read_dtor.i265
  tail call void %dtor.i267(ptr nonnull %238)
  br label %skip_dtor.i260

skip_dtor.i260:                                   ; preds = %call_dtor.i268, %read_dtor.i265, %lookup_desc.i261, %do_free.i257
  tail call void @bucle_pool_free(ptr %hdr.i254)
  br label %bucle_arc_release.exit269

bucle_arc_release.exit269:                        ; preds = %write_cstr.exit, %skip_dtor.i260
  %257 = load i64, ptr @__bucle.src.2.ra, align 16
  %258 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %257)
  %259 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %260 = getelementptr inbounds nuw i8, ptr %259, i64 16
  %261 = load ptr, ptr %260, align 8, !tbaa !20
  store i8 32, ptr %261, align 1
  %262 = load ptr, ptr %260, align 8, !tbaa !20
  %263 = getelementptr inbounds nuw i8, ptr %262, i64 1
  store i8 0, ptr %263, align 1, !tbaa !25
  store i64 1, ptr %259, align 8, !tbaa !26
  %264 = load ptr, ptr %260, align 8, !tbaa !20
  %265 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.47, ptr noundef %264) #28
  %266 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.2.ra, i64 8), align 8
  %267 = icmp eq ptr %266, null
  br i1 %267, label %write_cstr.exit270, label %268

268:                                              ; preds = %bucle_arc_release.exit269
  %269 = getelementptr inbounds nuw i8, ptr %266, i64 16
  %270 = load ptr, ptr %269, align 8, !tbaa !20
  br label %write_cstr.exit270

write_cstr.exit270:                               ; preds = %bucle_arc_release.exit269, %268
  %271 = phi ptr [ %270, %268 ], [ @kPascalEmptyStringData, %bucle_arc_release.exit269 ]
  %272 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.47, ptr noundef %271) #28
  %273 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %274 = getelementptr inbounds nuw i8, ptr %273, i64 16
  %275 = load ptr, ptr %274, align 8, !tbaa !20
  store i8 32, ptr %275, align 1
  %276 = load ptr, ptr %274, align 8, !tbaa !20
  %277 = getelementptr inbounds nuw i8, ptr %276, i64 1
  store i8 0, ptr %277, align 1, !tbaa !25
  store i64 1, ptr %273, align 8, !tbaa !26
  %278 = load ptr, ptr %274, align 8, !tbaa !20
  %279 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.47, ptr noundef %278) #28
  %280 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.2.ra, i64 16), align 16
  %281 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %280)
  %282 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %283 = getelementptr inbounds nuw i8, ptr %282, i64 16
  %284 = load ptr, ptr %283, align 8, !tbaa !20
  store i8 32, ptr %284, align 1
  %285 = load ptr, ptr %283, align 8, !tbaa !20
  %286 = getelementptr inbounds nuw i8, ptr %285, i64 1
  store i8 0, ptr %286, align 1, !tbaa !25
  store i64 1, ptr %282, align 8, !tbaa !26
  %287 = load ptr, ptr %283, align 8, !tbaa !20
  %288 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.47, ptr noundef %287) #28
  %289 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.2.ra, i64 24), align 8
  %290 = icmp eq ptr %289, null
  br i1 %290, label %write_cstr.exit271, label %291

291:                                              ; preds = %write_cstr.exit270
  %292 = getelementptr inbounds nuw i8, ptr %289, i64 16
  %293 = load ptr, ptr %292, align 8, !tbaa !20
  br label %write_cstr.exit271

write_cstr.exit271:                               ; preds = %write_cstr.exit270, %291
  %294 = phi ptr [ %293, %291 ], [ @kPascalEmptyStringData, %write_cstr.exit270 ]
  %295 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.47, ptr noundef %294) #28
  %putchar.i272 = tail call i32 @putchar(i32 10)
  %hdr.i274 = getelementptr i8, ptr %282, i64 -16
  %rc.i275 = load i64, ptr %hdr.i274, align 4
  %rc1.i276 = add i64 %rc.i275, -1
  store i64 %rc1.i276, ptr %hdr.i274, align 4
  %296 = icmp eq i64 %rc1.i276, 0
  br i1 %296, label %do_free.i277, label %bucle_arc_release.exit289

do_free.i277:                                     ; preds = %write_cstr.exit271
  %tidp.i278 = getelementptr i8, ptr %282, i64 -8
  %tid.i279 = load i32, ptr %tidp.i278, align 4
  %297 = add i32 %tid.i279, -1
  %298 = icmp ult i32 %297, 63
  br i1 %298, label %lookup_desc.i281, label %skip_dtor.i280

lookup_desc.i281:                                 ; preds = %do_free.i277
  %idx.i282 = zext nneg i32 %tid.i279 to i64
  %slot.i283 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i282
  %desc.i284 = load ptr, ptr %slot.i283, align 8
  %299 = icmp eq ptr %desc.i284, null
  br i1 %299, label %skip_dtor.i280, label %read_dtor.i285

read_dtor.i285:                                   ; preds = %lookup_desc.i281
  %dtorp.i286 = getelementptr inbounds nuw i8, ptr %desc.i284, i64 16
  %dtor.i287 = load ptr, ptr %dtorp.i286, align 8
  %300 = icmp eq ptr %dtor.i287, null
  br i1 %300, label %skip_dtor.i280, label %call_dtor.i288

call_dtor.i288:                                   ; preds = %read_dtor.i285
  tail call void %dtor.i287(ptr nonnull %282)
  br label %skip_dtor.i280

skip_dtor.i280:                                   ; preds = %call_dtor.i288, %read_dtor.i285, %lookup_desc.i281, %do_free.i277
  tail call void @bucle_pool_free(ptr %hdr.i274)
  br label %bucle_arc_release.exit289

bucle_arc_release.exit289:                        ; preds = %write_cstr.exit271, %skip_dtor.i280
  %hdr.i291 = getelementptr i8, ptr %273, i64 -16
  %rc.i292 = load i64, ptr %hdr.i291, align 4
  %rc1.i293 = add i64 %rc.i292, -1
  store i64 %rc1.i293, ptr %hdr.i291, align 4
  %301 = icmp eq i64 %rc1.i293, 0
  br i1 %301, label %do_free.i294, label %bucle_arc_release.exit306

do_free.i294:                                     ; preds = %bucle_arc_release.exit289
  %tidp.i295 = getelementptr i8, ptr %273, i64 -8
  %tid.i296 = load i32, ptr %tidp.i295, align 4
  %302 = add i32 %tid.i296, -1
  %303 = icmp ult i32 %302, 63
  br i1 %303, label %lookup_desc.i298, label %skip_dtor.i297

lookup_desc.i298:                                 ; preds = %do_free.i294
  %idx.i299 = zext nneg i32 %tid.i296 to i64
  %slot.i300 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i299
  %desc.i301 = load ptr, ptr %slot.i300, align 8
  %304 = icmp eq ptr %desc.i301, null
  br i1 %304, label %skip_dtor.i297, label %read_dtor.i302

read_dtor.i302:                                   ; preds = %lookup_desc.i298
  %dtorp.i303 = getelementptr inbounds nuw i8, ptr %desc.i301, i64 16
  %dtor.i304 = load ptr, ptr %dtorp.i303, align 8
  %305 = icmp eq ptr %dtor.i304, null
  br i1 %305, label %skip_dtor.i297, label %call_dtor.i305

call_dtor.i305:                                   ; preds = %read_dtor.i302
  tail call void %dtor.i304(ptr nonnull %273)
  br label %skip_dtor.i297

skip_dtor.i297:                                   ; preds = %call_dtor.i305, %read_dtor.i302, %lookup_desc.i298, %do_free.i294
  tail call void @bucle_pool_free(ptr %hdr.i291)
  br label %bucle_arc_release.exit306

bucle_arc_release.exit306:                        ; preds = %bucle_arc_release.exit289, %skip_dtor.i297
  %hdr.i308 = getelementptr i8, ptr %259, i64 -16
  %rc.i309 = load i64, ptr %hdr.i308, align 4
  %rc1.i310 = add i64 %rc.i309, -1
  store i64 %rc1.i310, ptr %hdr.i308, align 4
  %306 = icmp eq i64 %rc1.i310, 0
  br i1 %306, label %do_free.i311, label %bucle_arc_release.exit323

do_free.i311:                                     ; preds = %bucle_arc_release.exit306
  %tidp.i312 = getelementptr i8, ptr %259, i64 -8
  %tid.i313 = load i32, ptr %tidp.i312, align 4
  %307 = add i32 %tid.i313, -1
  %308 = icmp ult i32 %307, 63
  br i1 %308, label %lookup_desc.i315, label %skip_dtor.i314

lookup_desc.i315:                                 ; preds = %do_free.i311
  %idx.i316 = zext nneg i32 %tid.i313 to i64
  %slot.i317 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i316
  %desc.i318 = load ptr, ptr %slot.i317, align 8
  %309 = icmp eq ptr %desc.i318, null
  br i1 %309, label %skip_dtor.i314, label %read_dtor.i319

read_dtor.i319:                                   ; preds = %lookup_desc.i315
  %dtorp.i320 = getelementptr inbounds nuw i8, ptr %desc.i318, i64 16
  %dtor.i321 = load ptr, ptr %dtorp.i320, align 8
  %310 = icmp eq ptr %dtor.i321, null
  br i1 %310, label %skip_dtor.i314, label %call_dtor.i322

call_dtor.i322:                                   ; preds = %read_dtor.i319
  tail call void %dtor.i321(ptr nonnull %259)
  br label %skip_dtor.i314

skip_dtor.i314:                                   ; preds = %call_dtor.i322, %read_dtor.i319, %lookup_desc.i315, %do_free.i311
  tail call void @bucle_pool_free(ptr %hdr.i308)
  br label %bucle_arc_release.exit323

bucle_arc_release.exit323:                        ; preds = %bucle_arc_release.exit306, %skip_dtor.i314
  %311 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.b, i64 8), align 8
  %312 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %311)
  %313 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %314 = getelementptr inbounds nuw i8, ptr %313, i64 16
  %315 = load ptr, ptr %314, align 8, !tbaa !20
  store i8 32, ptr %315, align 1
  %316 = load ptr, ptr %314, align 8, !tbaa !20
  %317 = getelementptr inbounds nuw i8, ptr %316, i64 1
  store i8 0, ptr %317, align 1, !tbaa !25
  store i64 1, ptr %313, align 8, !tbaa !26
  %318 = load ptr, ptr %314, align 8, !tbaa !20
  %319 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.47, ptr noundef %318) #28
  %320 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.b, i64 16), align 16
  %321 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %320)
  %322 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %323 = getelementptr inbounds nuw i8, ptr %322, i64 16
  %324 = load ptr, ptr %323, align 8, !tbaa !20
  store i8 32, ptr %324, align 1
  %325 = load ptr, ptr %323, align 8, !tbaa !20
  %326 = getelementptr inbounds nuw i8, ptr %325, i64 1
  store i8 0, ptr %326, align 1, !tbaa !25
  store i64 1, ptr %322, align 8, !tbaa !26
  %327 = load ptr, ptr %323, align 8, !tbaa !20
  %328 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.47, ptr noundef %327) #28
  %329 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.b, i64 24), align 8
  %330 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %329)
  %331 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %332 = getelementptr inbounds nuw i8, ptr %331, i64 16
  %333 = load ptr, ptr %332, align 8, !tbaa !20
  store i8 32, ptr %333, align 1
  %334 = load ptr, ptr %332, align 8, !tbaa !20
  %335 = getelementptr inbounds nuw i8, ptr %334, i64 1
  store i8 0, ptr %335, align 1, !tbaa !25
  store i64 1, ptr %331, align 8, !tbaa !26
  %336 = load ptr, ptr %332, align 8, !tbaa !20
  %337 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.47, ptr noundef %336) #28
  %338 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.b, i64 32), align 16
  %339 = icmp eq ptr %338, null
  br i1 %339, label %write_cstr.exit324, label %340

340:                                              ; preds = %bucle_arc_release.exit323
  %341 = getelementptr inbounds nuw i8, ptr %338, i64 16
  %342 = load ptr, ptr %341, align 8, !tbaa !20
  br label %write_cstr.exit324

write_cstr.exit324:                               ; preds = %bucle_arc_release.exit323, %340
  %343 = phi ptr [ %342, %340 ], [ @kPascalEmptyStringData, %bucle_arc_release.exit323 ]
  %344 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.47, ptr noundef %343) #28
  %putchar.i325 = tail call i32 @putchar(i32 10)
  %hdr.i327 = getelementptr i8, ptr %331, i64 -16
  %rc.i328 = load i64, ptr %hdr.i327, align 4
  %rc1.i329 = add i64 %rc.i328, -1
  store i64 %rc1.i329, ptr %hdr.i327, align 4
  %345 = icmp eq i64 %rc1.i329, 0
  br i1 %345, label %do_free.i330, label %bucle_arc_release.exit342

do_free.i330:                                     ; preds = %write_cstr.exit324
  %tidp.i331 = getelementptr i8, ptr %331, i64 -8
  %tid.i332 = load i32, ptr %tidp.i331, align 4
  %346 = add i32 %tid.i332, -1
  %347 = icmp ult i32 %346, 63
  br i1 %347, label %lookup_desc.i334, label %skip_dtor.i333

lookup_desc.i334:                                 ; preds = %do_free.i330
  %idx.i335 = zext nneg i32 %tid.i332 to i64
  %slot.i336 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i335
  %desc.i337 = load ptr, ptr %slot.i336, align 8
  %348 = icmp eq ptr %desc.i337, null
  br i1 %348, label %skip_dtor.i333, label %read_dtor.i338

read_dtor.i338:                                   ; preds = %lookup_desc.i334
  %dtorp.i339 = getelementptr inbounds nuw i8, ptr %desc.i337, i64 16
  %dtor.i340 = load ptr, ptr %dtorp.i339, align 8
  %349 = icmp eq ptr %dtor.i340, null
  br i1 %349, label %skip_dtor.i333, label %call_dtor.i341

call_dtor.i341:                                   ; preds = %read_dtor.i338
  tail call void %dtor.i340(ptr nonnull %331)
  br label %skip_dtor.i333

skip_dtor.i333:                                   ; preds = %call_dtor.i341, %read_dtor.i338, %lookup_desc.i334, %do_free.i330
  tail call void @bucle_pool_free(ptr %hdr.i327)
  br label %bucle_arc_release.exit342

bucle_arc_release.exit342:                        ; preds = %write_cstr.exit324, %skip_dtor.i333
  %hdr.i344 = getelementptr i8, ptr %322, i64 -16
  %rc.i345 = load i64, ptr %hdr.i344, align 4
  %rc1.i346 = add i64 %rc.i345, -1
  store i64 %rc1.i346, ptr %hdr.i344, align 4
  %350 = icmp eq i64 %rc1.i346, 0
  br i1 %350, label %do_free.i347, label %bucle_arc_release.exit359

do_free.i347:                                     ; preds = %bucle_arc_release.exit342
  %tidp.i348 = getelementptr i8, ptr %322, i64 -8
  %tid.i349 = load i32, ptr %tidp.i348, align 4
  %351 = add i32 %tid.i349, -1
  %352 = icmp ult i32 %351, 63
  br i1 %352, label %lookup_desc.i351, label %skip_dtor.i350

lookup_desc.i351:                                 ; preds = %do_free.i347
  %idx.i352 = zext nneg i32 %tid.i349 to i64
  %slot.i353 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i352
  %desc.i354 = load ptr, ptr %slot.i353, align 8
  %353 = icmp eq ptr %desc.i354, null
  br i1 %353, label %skip_dtor.i350, label %read_dtor.i355

read_dtor.i355:                                   ; preds = %lookup_desc.i351
  %dtorp.i356 = getelementptr inbounds nuw i8, ptr %desc.i354, i64 16
  %dtor.i357 = load ptr, ptr %dtorp.i356, align 8
  %354 = icmp eq ptr %dtor.i357, null
  br i1 %354, label %skip_dtor.i350, label %call_dtor.i358

call_dtor.i358:                                   ; preds = %read_dtor.i355
  tail call void %dtor.i357(ptr nonnull %322)
  br label %skip_dtor.i350

skip_dtor.i350:                                   ; preds = %call_dtor.i358, %read_dtor.i355, %lookup_desc.i351, %do_free.i347
  tail call void @bucle_pool_free(ptr %hdr.i344)
  br label %bucle_arc_release.exit359

bucle_arc_release.exit359:                        ; preds = %bucle_arc_release.exit342, %skip_dtor.i350
  %hdr.i361 = getelementptr i8, ptr %313, i64 -16
  %rc.i362 = load i64, ptr %hdr.i361, align 4
  %rc1.i363 = add i64 %rc.i362, -1
  store i64 %rc1.i363, ptr %hdr.i361, align 4
  %355 = icmp eq i64 %rc1.i363, 0
  br i1 %355, label %do_free.i364, label %bucle_arc_release.exit376

do_free.i364:                                     ; preds = %bucle_arc_release.exit359
  %tidp.i365 = getelementptr i8, ptr %313, i64 -8
  %tid.i366 = load i32, ptr %tidp.i365, align 4
  %356 = add i32 %tid.i366, -1
  %357 = icmp ult i32 %356, 63
  br i1 %357, label %lookup_desc.i368, label %skip_dtor.i367

lookup_desc.i368:                                 ; preds = %do_free.i364
  %idx.i369 = zext nneg i32 %tid.i366 to i64
  %slot.i370 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i369
  %desc.i371 = load ptr, ptr %slot.i370, align 8
  %358 = icmp eq ptr %desc.i371, null
  br i1 %358, label %skip_dtor.i367, label %read_dtor.i372

read_dtor.i372:                                   ; preds = %lookup_desc.i368
  %dtorp.i373 = getelementptr inbounds nuw i8, ptr %desc.i371, i64 16
  %dtor.i374 = load ptr, ptr %dtorp.i373, align 8
  %359 = icmp eq ptr %dtor.i374, null
  br i1 %359, label %skip_dtor.i367, label %call_dtor.i375

call_dtor.i375:                                   ; preds = %read_dtor.i372
  tail call void %dtor.i374(ptr nonnull %313)
  br label %skip_dtor.i367

skip_dtor.i367:                                   ; preds = %call_dtor.i375, %read_dtor.i372, %lookup_desc.i368, %do_free.i364
  tail call void @bucle_pool_free(ptr %hdr.i361)
  br label %bucle_arc_release.exit376

bucle_arc_release.exit376:                        ; preds = %bucle_arc_release.exit359, %skip_dtor.i367
  %360 = load ptr, ptr @__bucle.src.1.p, align 8
  %361 = load i64, ptr %360, align 4
  %362 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %361)
  %363 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %364 = getelementptr inbounds nuw i8, ptr %363, i64 16
  %365 = load ptr, ptr %364, align 8, !tbaa !20
  store i8 32, ptr %365, align 1
  %366 = load ptr, ptr %364, align 8, !tbaa !20
  %367 = getelementptr inbounds nuw i8, ptr %366, i64 1
  store i8 0, ptr %367, align 1, !tbaa !25
  store i64 1, ptr %363, align 8, !tbaa !26
  %368 = load ptr, ptr %364, align 8, !tbaa !20
  %369 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.47, ptr noundef %368) #28
  %370 = load ptr, ptr @__bucle.src.1.p, align 8
  %371 = getelementptr inbounds nuw i8, ptr %370, i64 8
  %372 = load ptr, ptr %371, align 8
  %373 = icmp eq ptr %372, null
  br i1 %373, label %write_cstr.exit377, label %374

374:                                              ; preds = %bucle_arc_release.exit376
  %375 = getelementptr inbounds nuw i8, ptr %372, i64 16
  %376 = load ptr, ptr %375, align 8, !tbaa !20
  br label %write_cstr.exit377

write_cstr.exit377:                               ; preds = %bucle_arc_release.exit376, %374
  %377 = phi ptr [ %376, %374 ], [ @kPascalEmptyStringData, %bucle_arc_release.exit376 ]
  %378 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.47, ptr noundef %377) #28
  %379 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %380 = getelementptr inbounds nuw i8, ptr %379, i64 16
  %381 = load ptr, ptr %380, align 8, !tbaa !20
  store i8 32, ptr %381, align 1
  %382 = load ptr, ptr %380, align 8, !tbaa !20
  %383 = getelementptr inbounds nuw i8, ptr %382, i64 1
  store i8 0, ptr %383, align 1, !tbaa !25
  store i64 1, ptr %379, align 8, !tbaa !26
  %384 = load ptr, ptr %380, align 8, !tbaa !20
  %385 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.47, ptr noundef %384) #28
  %386 = load ptr, ptr @__bucle.src.2.pn, align 8
  %387 = load i64, ptr %386, align 4
  %388 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %387)
  %putchar.i378 = tail call i32 @putchar(i32 10)
  %hdr.i380 = getelementptr i8, ptr %379, i64 -16
  %rc.i381 = load i64, ptr %hdr.i380, align 8
  %rc1.i382 = add i64 %rc.i381, -1
  store i64 %rc1.i382, ptr %hdr.i380, align 8
  %389 = icmp eq i64 %rc1.i382, 0
  br i1 %389, label %do_free.i383, label %bucle_arc_release.exit395

do_free.i383:                                     ; preds = %write_cstr.exit377
  %tidp.i384 = getelementptr i8, ptr %379, i64 -8
  %tid.i385 = load i32, ptr %tidp.i384, align 4
  %390 = add i32 %tid.i385, -1
  %391 = icmp ult i32 %390, 63
  br i1 %391, label %lookup_desc.i387, label %skip_dtor.i386

lookup_desc.i387:                                 ; preds = %do_free.i383
  %idx.i388 = zext nneg i32 %tid.i385 to i64
  %slot.i389 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i388
  %desc.i390 = load ptr, ptr %slot.i389, align 8
  %392 = icmp eq ptr %desc.i390, null
  br i1 %392, label %skip_dtor.i386, label %read_dtor.i391

read_dtor.i391:                                   ; preds = %lookup_desc.i387
  %dtorp.i392 = getelementptr inbounds nuw i8, ptr %desc.i390, i64 16
  %dtor.i393 = load ptr, ptr %dtorp.i392, align 8
  %393 = icmp eq ptr %dtor.i393, null
  br i1 %393, label %skip_dtor.i386, label %call_dtor.i394

call_dtor.i394:                                   ; preds = %read_dtor.i391
  tail call void %dtor.i393(ptr nonnull %379)
  br label %skip_dtor.i386

skip_dtor.i386:                                   ; preds = %call_dtor.i394, %read_dtor.i391, %lookup_desc.i387, %do_free.i383
  tail call void @bucle_pool_free(ptr %hdr.i380)
  br label %bucle_arc_release.exit395

bucle_arc_release.exit395:                        ; preds = %write_cstr.exit377, %skip_dtor.i386
  %hdr.i397 = getelementptr i8, ptr %363, i64 -16
  %rc.i398 = load i64, ptr %hdr.i397, align 4
  %rc1.i399 = add i64 %rc.i398, -1
  store i64 %rc1.i399, ptr %hdr.i397, align 4
  %394 = icmp eq i64 %rc1.i399, 0
  br i1 %394, label %do_free.i400, label %bucle_arc_release.exit412

do_free.i400:                                     ; preds = %bucle_arc_release.exit395
  %tidp.i401 = getelementptr i8, ptr %363, i64 -8
  %tid.i402 = load i32, ptr %tidp.i401, align 4
  %395 = add i32 %tid.i402, -1
  %396 = icmp ult i32 %395, 63
  br i1 %396, label %lookup_desc.i404, label %skip_dtor.i403

lookup_desc.i404:                                 ; preds = %do_free.i400
  %idx.i405 = zext nneg i32 %tid.i402 to i64
  %slot.i406 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i405
  %desc.i407 = load ptr, ptr %slot.i406, align 8
  %397 = icmp eq ptr %desc.i407, null
  br i1 %397, label %skip_dtor.i403, label %read_dtor.i408

read_dtor.i408:                                   ; preds = %lookup_desc.i404
  %dtorp.i409 = getelementptr inbounds nuw i8, ptr %desc.i407, i64 16
  %dtor.i410 = load ptr, ptr %dtorp.i409, align 8
  %398 = icmp eq ptr %dtor.i410, null
  br i1 %398, label %skip_dtor.i403, label %call_dtor.i411

call_dtor.i411:                                   ; preds = %read_dtor.i408
  tail call void %dtor.i410(ptr nonnull %363)
  br label %skip_dtor.i403

skip_dtor.i403:                                   ; preds = %call_dtor.i411, %read_dtor.i408, %lookup_desc.i404, %do_free.i400
  tail call void @bucle_pool_free(ptr %hdr.i397)
  br label %bucle_arc_release.exit412

bucle_arc_release.exit412:                        ; preds = %bucle_arc_release.exit395, %skip_dtor.i403
  %399 = load ptr, ptr @__bucle.src.1.p, align 8
  %400 = icmp eq ptr %399, null
  br i1 %400, label %dispose.done5, label %dispose.release4

dispose.release4:                                 ; preds = %bucle_arc_release.exit412
  %401 = getelementptr inbounds nuw i8, ptr %399, i64 8
  %402 = load ptr, ptr %401, align 8
  %403 = icmp eq ptr %402, null
  br i1 %403, label %dispose.done5, label %do_release.i413

do_release.i413:                                  ; preds = %dispose.release4
  %hdr.i414 = getelementptr i8, ptr %402, i64 -16
  %rc.i415 = load i64, ptr %hdr.i414, align 4
  %rc1.i416 = add i64 %rc.i415, -1
  store i64 %rc1.i416, ptr %hdr.i414, align 4
  %404 = icmp eq i64 %rc1.i416, 0
  br i1 %404, label %do_free.i417, label %dispose.done5

do_free.i417:                                     ; preds = %do_release.i413
  %tidp.i418 = getelementptr i8, ptr %402, i64 -8
  %tid.i419 = load i32, ptr %tidp.i418, align 4
  %405 = add i32 %tid.i419, -1
  %406 = icmp ult i32 %405, 63
  br i1 %406, label %lookup_desc.i421, label %skip_dtor.i420

lookup_desc.i421:                                 ; preds = %do_free.i417
  %idx.i422 = zext nneg i32 %tid.i419 to i64
  %slot.i423 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i422
  %desc.i424 = load ptr, ptr %slot.i423, align 8
  %407 = icmp eq ptr %desc.i424, null
  br i1 %407, label %skip_dtor.i420, label %read_dtor.i425

read_dtor.i425:                                   ; preds = %lookup_desc.i421
  %dtorp.i426 = getelementptr inbounds nuw i8, ptr %desc.i424, i64 16
  %dtor.i427 = load ptr, ptr %dtorp.i426, align 8
  %408 = icmp eq ptr %dtor.i427, null
  br i1 %408, label %skip_dtor.i420, label %call_dtor.i428

call_dtor.i428:                                   ; preds = %read_dtor.i425
  tail call void %dtor.i427(ptr nonnull %402)
  br label %skip_dtor.i420

skip_dtor.i420:                                   ; preds = %call_dtor.i428, %read_dtor.i425, %lookup_desc.i421, %do_free.i417
  tail call void @bucle_pool_free(ptr %hdr.i414)
  br label %dispose.done5

dispose.done5:                                    ; preds = %skip_dtor.i420, %do_release.i413, %dispose.release4, %bucle_arc_release.exit412
  tail call void @bucle_pool_free(ptr %399)
  %409 = load ptr, ptr @__bucle.src.2.pn, align 8
  tail call void @bucle_pool_free(ptr %409)
  %410 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 8), align 8
  %411 = icmp eq ptr %410, null
  br i1 %411, label %bucle_arc_release.exit446, label %do_release.i430

do_release.i430:                                  ; preds = %dispose.done5
  %hdr.i431 = getelementptr i8, ptr %410, i64 -16
  %rc.i432 = load i64, ptr %hdr.i431, align 4
  %rc1.i433 = add i64 %rc.i432, -1
  store i64 %rc1.i433, ptr %hdr.i431, align 4
  %412 = icmp eq i64 %rc1.i433, 0
  br i1 %412, label %do_free.i434, label %bucle_arc_release.exit446

do_free.i434:                                     ; preds = %do_release.i430
  %tidp.i435 = getelementptr i8, ptr %410, i64 -8
  %tid.i436 = load i32, ptr %tidp.i435, align 4
  %413 = add i32 %tid.i436, -1
  %414 = icmp ult i32 %413, 63
  br i1 %414, label %lookup_desc.i438, label %skip_dtor.i437

lookup_desc.i438:                                 ; preds = %do_free.i434
  %idx.i439 = zext nneg i32 %tid.i436 to i64
  %slot.i440 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i439
  %desc.i441 = load ptr, ptr %slot.i440, align 8
  %415 = icmp eq ptr %desc.i441, null
  br i1 %415, label %skip_dtor.i437, label %read_dtor.i442

read_dtor.i442:                                   ; preds = %lookup_desc.i438
  %dtorp.i443 = getelementptr inbounds nuw i8, ptr %desc.i441, i64 16
  %dtor.i444 = load ptr, ptr %dtorp.i443, align 8
  %416 = icmp eq ptr %dtor.i444, null
  br i1 %416, label %skip_dtor.i437, label %call_dtor.i445

call_dtor.i445:                                   ; preds = %read_dtor.i442
  tail call void %dtor.i444(ptr nonnull %410)
  br label %skip_dtor.i437

skip_dtor.i437:                                   ; preds = %call_dtor.i445, %read_dtor.i442, %lookup_desc.i438, %do_free.i434
  tail call void @bucle_pool_free(ptr %hdr.i431)
  br label %bucle_arc_release.exit446

bucle_arc_release.exit446:                        ; preds = %dispose.done5, %do_release.i430, %skip_dtor.i437
  %417 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.2.ra, i64 8), align 8
  %418 = icmp eq ptr %417, null
  br i1 %418, label %bucle_arc_release.exit463, label %do_release.i447

do_release.i447:                                  ; preds = %bucle_arc_release.exit446
  %hdr.i448 = getelementptr i8, ptr %417, i64 -16
  %rc.i449 = load i64, ptr %hdr.i448, align 4
  %rc1.i450 = add i64 %rc.i449, -1
  store i64 %rc1.i450, ptr %hdr.i448, align 4
  %419 = icmp eq i64 %rc1.i450, 0
  br i1 %419, label %do_free.i451, label %bucle_arc_release.exit463

do_free.i451:                                     ; preds = %do_release.i447
  %tidp.i452 = getelementptr i8, ptr %417, i64 -8
  %tid.i453 = load i32, ptr %tidp.i452, align 4
  %420 = add i32 %tid.i453, -1
  %421 = icmp ult i32 %420, 63
  br i1 %421, label %lookup_desc.i455, label %skip_dtor.i454

lookup_desc.i455:                                 ; preds = %do_free.i451
  %idx.i456 = zext nneg i32 %tid.i453 to i64
  %slot.i457 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i456
  %desc.i458 = load ptr, ptr %slot.i457, align 8
  %422 = icmp eq ptr %desc.i458, null
  br i1 %422, label %skip_dtor.i454, label %read_dtor.i459

read_dtor.i459:                                   ; preds = %lookup_desc.i455
  %dtorp.i460 = getelementptr inbounds nuw i8, ptr %desc.i458, i64 16
  %dtor.i461 = load ptr, ptr %dtorp.i460, align 8
  %423 = icmp eq ptr %dtor.i461, null
  br i1 %423, label %skip_dtor.i454, label %call_dtor.i462

call_dtor.i462:                                   ; preds = %read_dtor.i459
  tail call void %dtor.i461(ptr nonnull %417)
  br label %skip_dtor.i454

skip_dtor.i454:                                   ; preds = %call_dtor.i462, %read_dtor.i459, %lookup_desc.i455, %do_free.i451
  tail call void @bucle_pool_free(ptr %hdr.i448)
  br label %bucle_arc_release.exit463

bucle_arc_release.exit463:                        ; preds = %bucle_arc_release.exit446, %do_release.i447, %skip_dtor.i454
  %424 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.2.ra, i64 24), align 8
  %425 = icmp eq ptr %424, null
  br i1 %425, label %bucle_arc_release.exit480, label %do_release.i464

do_release.i464:                                  ; preds = %bucle_arc_release.exit463
  %hdr.i465 = getelementptr i8, ptr %424, i64 -16
  %rc.i466 = load i64, ptr %hdr.i465, align 4
  %rc1.i467 = add i64 %rc.i466, -1
  store i64 %rc1.i467, ptr %hdr.i465, align 4
  %426 = icmp eq i64 %rc1.i467, 0
  br i1 %426, label %do_free.i468, label %bucle_arc_release.exit480

do_free.i468:                                     ; preds = %do_release.i464
  %tidp.i469 = getelementptr i8, ptr %424, i64 -8
  %tid.i470 = load i32, ptr %tidp.i469, align 4
  %427 = add i32 %tid.i470, -1
  %428 = icmp ult i32 %427, 63
  br i1 %428, label %lookup_desc.i472, label %skip_dtor.i471

lookup_desc.i472:                                 ; preds = %do_free.i468
  %idx.i473 = zext nneg i32 %tid.i470 to i64
  %slot.i474 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i473
  %desc.i475 = load ptr, ptr %slot.i474, align 8
  %429 = icmp eq ptr %desc.i475, null
  br i1 %429, label %skip_dtor.i471, label %read_dtor.i476

read_dtor.i476:                                   ; preds = %lookup_desc.i472
  %dtorp.i477 = getelementptr inbounds nuw i8, ptr %desc.i475, i64 16
  %dtor.i478 = load ptr, ptr %dtorp.i477, align 8
  %430 = icmp eq ptr %dtor.i478, null
  br i1 %430, label %skip_dtor.i471, label %call_dtor.i479

call_dtor.i479:                                   ; preds = %read_dtor.i476
  tail call void %dtor.i478(ptr nonnull %424)
  br label %skip_dtor.i471

skip_dtor.i471:                                   ; preds = %call_dtor.i479, %read_dtor.i476, %lookup_desc.i472, %do_free.i468
  tail call void @bucle_pool_free(ptr %hdr.i465)
  br label %bucle_arc_release.exit480

bucle_arc_release.exit480:                        ; preds = %bucle_arc_release.exit463, %do_release.i464, %skip_dtor.i471
  %431 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.b, i64 32), align 16
  %432 = icmp eq ptr %431, null
  br i1 %432, label %bucle_arc_release.exit497, label %do_release.i481

do_release.i481:                                  ; preds = %bucle_arc_release.exit480
  %hdr.i482 = getelementptr i8, ptr %431, i64 -16
  %rc.i483 = load i64, ptr %hdr.i482, align 4
  %rc1.i484 = add i64 %rc.i483, -1
  store i64 %rc1.i484, ptr %hdr.i482, align 4
  %433 = icmp eq i64 %rc1.i484, 0
  br i1 %433, label %do_free.i485, label %bucle_arc_release.exit497

do_free.i485:                                     ; preds = %do_release.i481
  %tidp.i486 = getelementptr i8, ptr %431, i64 -8
  %tid.i487 = load i32, ptr %tidp.i486, align 4
  %434 = add i32 %tid.i487, -1
  %435 = icmp ult i32 %434, 63
  br i1 %435, label %lookup_desc.i489, label %skip_dtor.i488

lookup_desc.i489:                                 ; preds = %do_free.i485
  %idx.i490 = zext nneg i32 %tid.i487 to i64
  %slot.i491 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i490
  %desc.i492 = load ptr, ptr %slot.i491, align 8
  %436 = icmp eq ptr %desc.i492, null
  br i1 %436, label %skip_dtor.i488, label %read_dtor.i493

read_dtor.i493:                                   ; preds = %lookup_desc.i489
  %dtorp.i494 = getelementptr inbounds nuw i8, ptr %desc.i492, i64 16
  %dtor.i495 = load ptr, ptr %dtorp.i494, align 8
  %437 = icmp eq ptr %dtor.i495, null
  br i1 %437, label %skip_dtor.i488, label %call_dtor.i496

call_dtor.i496:                                   ; preds = %read_dtor.i493
  tail call void %dtor.i495(ptr nonnull %431)
  br label %skip_dtor.i488

skip_dtor.i488:                                   ; preds = %call_dtor.i496, %read_dtor.i493, %lookup_desc.i489, %do_free.i485
  tail call void @bucle_pool_free(ptr %hdr.i482)
  br label %bucle_arc_release.exit497

bucle_arc_release.exit497:                        ; preds = %bucle_arc_release.exit480, %do_release.i481, %skip_dtor.i488
  ret i32 0
}

; Function Attrs: uwtable
define internal fastcc void @__bucle.src.4.incr(ptr captures(none) %0) unnamed_addr #0 {
entry:
  %1 = load i64, ptr %0, align 4
  %2 = add i64 %1, 10
  store i64 %2, ptr %0, align 4
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load ptr, ptr %3, align 8
  %5 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %6 = getelementptr inbounds nuw i8, ptr %5, i64 16
  %7 = load ptr, ptr %6, align 8, !tbaa !20
  store i8 33, ptr %7, align 1
  %8 = load ptr, ptr %6, align 8, !tbaa !20
  %9 = getelementptr inbounds nuw i8, ptr %8, i64 1
  store i8 0, ptr %9, align 1, !tbaa !25
  store i64 1, ptr %5, align 8, !tbaa !26
  %10 = icmp eq ptr %4, null
  br i1 %10, label %.thread, label %12

.thread:                                          ; preds = %entry
  %11 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  br label %pascal_string_concat.exit

12:                                               ; preds = %entry
  %13 = load i64, ptr %4, align 8, !tbaa !26
  %14 = add i64 %13, 1
  %15 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %14)
  %16 = getelementptr inbounds nuw i8, ptr %4, i64 16
  %17 = load ptr, ptr %16, align 8, !tbaa !20
  br label %pascal_string_concat.exit

pascal_string_concat.exit:                        ; preds = %.thread, %12
  %18 = phi ptr [ %15, %12 ], [ %11, %.thread ]
  %19 = phi i64 [ %14, %12 ], [ 1, %.thread ]
  %20 = phi i64 [ %13, %12 ], [ 0, %.thread ]
  %21 = phi ptr [ %17, %12 ], [ @kPascalEmptyStringData, %.thread ]
  %22 = getelementptr inbounds nuw i8, ptr %18, i64 16
  %23 = load ptr, ptr %22, align 8, !tbaa !20
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %23, ptr align 1 %21, i64 %20, i1 false)
  %24 = load ptr, ptr %22, align 8, !tbaa !20
  %25 = load ptr, ptr %6, align 8, !tbaa !20
  %26 = getelementptr inbounds i8, ptr %24, i64 %20
  %27 = load i8, ptr %25, align 1
  store i8 %27, ptr %26, align 1
  %28 = load ptr, ptr %22, align 8, !tbaa !20
  %29 = getelementptr inbounds i8, ptr %28, i64 %19
  store i8 0, ptr %29, align 1, !tbaa !25
  store i64 %19, ptr %18, align 8, !tbaa !26
  %hdr.i = getelementptr i8, ptr %18, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 8
  %30 = add i64 %rc.i, 1
  store i64 %30, ptr %hdr.i, align 8
  %31 = load ptr, ptr %3, align 8
  %32 = icmp eq ptr %31, null
  br i1 %32, label %bucle_arc_release.exit, label %do_release.i

do_release.i:                                     ; preds = %pascal_string_concat.exit
  %hdr.i1 = getelementptr i8, ptr %31, i64 -16
  %rc.i2 = load i64, ptr %hdr.i1, align 4
  %rc1.i = add i64 %rc.i2, -1
  store i64 %rc1.i, ptr %hdr.i1, align 4
  %33 = icmp eq i64 %rc1.i, 0
  br i1 %33, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %do_release.i
  %tidp.i = getelementptr i8, ptr %31, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %34 = add i32 %tid.i, -1
  %35 = icmp ult i32 %34, 63
  br i1 %35, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %36 = icmp eq ptr %desc.i, null
  br i1 %36, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %37 = icmp eq ptr %dtor.i, null
  br i1 %37, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %31)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @bucle_pool_free(ptr %hdr.i1)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %pascal_string_concat.exit, %do_release.i, %skip_dtor.i
  store ptr %18, ptr %3, align 8
  %rc.i5 = load i64, ptr %hdr.i, align 4
  %rc1.i6 = add i64 %rc.i5, -1
  store i64 %rc1.i6, ptr %hdr.i, align 4
  %38 = icmp eq i64 %rc1.i6, 0
  br i1 %38, label %do_free.i7, label %bucle_arc_release.exit19

do_free.i7:                                       ; preds = %bucle_arc_release.exit
  %tidp.i8 = getelementptr i8, ptr %18, i64 -8
  %tid.i9 = load i32, ptr %tidp.i8, align 4
  %39 = add i32 %tid.i9, -1
  %40 = icmp ult i32 %39, 63
  br i1 %40, label %lookup_desc.i11, label %skip_dtor.i10

lookup_desc.i11:                                  ; preds = %do_free.i7
  %idx.i12 = zext nneg i32 %tid.i9 to i64
  %slot.i13 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i12
  %desc.i14 = load ptr, ptr %slot.i13, align 8
  %41 = icmp eq ptr %desc.i14, null
  br i1 %41, label %skip_dtor.i10, label %read_dtor.i15

read_dtor.i15:                                    ; preds = %lookup_desc.i11
  %dtorp.i16 = getelementptr inbounds nuw i8, ptr %desc.i14, i64 16
  %dtor.i17 = load ptr, ptr %dtorp.i16, align 8
  %42 = icmp eq ptr %dtor.i17, null
  br i1 %42, label %skip_dtor.i10, label %call_dtor.i18

call_dtor.i18:                                    ; preds = %read_dtor.i15
  tail call void %dtor.i17(ptr nonnull %18)
  br label %skip_dtor.i10

skip_dtor.i10:                                    ; preds = %call_dtor.i18, %read_dtor.i15, %lookup_desc.i11, %do_free.i7
  tail call void @bucle_pool_free(ptr %hdr.i)
  br label %bucle_arc_release.exit19

bucle_arc_release.exit19:                         ; preds = %bucle_arc_release.exit, %skip_dtor.i10
  %hdr.i21 = getelementptr i8, ptr %5, i64 -16
  %rc.i22 = load i64, ptr %hdr.i21, align 4
  %rc1.i23 = add i64 %rc.i22, -1
  store i64 %rc1.i23, ptr %hdr.i21, align 4
  %43 = icmp eq i64 %rc1.i23, 0
  br i1 %43, label %do_free.i24, label %bucle_arc_release.exit36

do_free.i24:                                      ; preds = %bucle_arc_release.exit19
  %tidp.i25 = getelementptr i8, ptr %5, i64 -8
  %tid.i26 = load i32, ptr %tidp.i25, align 4
  %44 = add i32 %tid.i26, -1
  %45 = icmp ult i32 %44, 63
  br i1 %45, label %lookup_desc.i28, label %skip_dtor.i27

lookup_desc.i28:                                  ; preds = %do_free.i24
  %idx.i29 = zext nneg i32 %tid.i26 to i64
  %slot.i30 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i29
  %desc.i31 = load ptr, ptr %slot.i30, align 8
  %46 = icmp eq ptr %desc.i31, null
  br i1 %46, label %skip_dtor.i27, label %read_dtor.i32

read_dtor.i32:                                    ; preds = %lookup_desc.i28
  %dtorp.i33 = getelementptr inbounds nuw i8, ptr %desc.i31, i64 16
  %dtor.i34 = load ptr, ptr %dtorp.i33, align 8
  %47 = icmp eq ptr %dtor.i34, null
  br i1 %47, label %skip_dtor.i27, label %call_dtor.i35

call_dtor.i35:                                    ; preds = %read_dtor.i32
  tail call void %dtor.i34(ptr nonnull %5)
  br label %skip_dtor.i27

skip_dtor.i27:                                    ; preds = %call_dtor.i35, %read_dtor.i32, %lookup_desc.i28, %do_free.i24
  tail call void @bucle_pool_free(ptr %hdr.i21)
  br label %bucle_arc_release.exit36

bucle_arc_release.exit36:                         ; preds = %bucle_arc_release.exit19, %skip_dtor.i27
  ret void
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

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #4

; Function Attrs: mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite)
declare void @free(ptr allocptr noundef captures(none)) local_unnamed_addr #5

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #6

; Function Attrs: mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define internal void @pascal_string_arc_destructor(ptr noundef readonly captures(address) %0) #7 {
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

; Function Attrs: nofree nounwind uwtable
define dso_local void @pascal_strings_init() local_unnamed_addr #8 {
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

; Function Attrs: nofree nounwind uwtable
define internal fastcc nonnull ptr @pascal_string_alloc(i64 noundef %0) unnamed_addr #8 {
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
define dso_local noundef nonnull ptr @pascal_string_from_literal(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #10 {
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

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local ptr @bucle_string_arc_data(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #11 {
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
define dso_local i64 @bucle_string_arc_length(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #11 {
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
define dso_local noundef ptr @bucle_string_arc_length_address(ptr noundef readnone returned captures(ret: address, provenance) %0) local_unnamed_addr #12 {
  ret ptr %0
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @bucle_string_arc_capacity(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #11 {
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
define dso_local noundef nonnull ptr @bucle_string_arc_from_bytes(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #10 {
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
define dso_local void @bucle_string_arc_reserve(ptr noundef captures(address) %0, i64 noundef %1) local_unnamed_addr #13 {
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
declare i64 @llvm.umax.i64(i64, i64) #14

; Function Attrs: mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @realloc(ptr allocptr noundef captures(none), i64 noundef) local_unnamed_addr #15

; Function Attrs: nofree nounwind uwtable
define dso_local nonnull ptr @pascal_string_concat(ptr noundef readonly captures(address_is_null) %0, ptr noundef readonly captures(address_is_null) %1) local_unnamed_addr #10 {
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

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smax.i64(i64, i64) #14

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memmove.p0.p0.i64(ptr writeonly captures(none), ptr readonly captures(none), i64, i1 immarg) #6

; Function Attrs: nofree nounwind uwtable
define dso_local void @write_cstr(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #10 {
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

; Function Attrs: nounwind uwtable
define dso_local nonnull ptr @bucle_string_arc_append(ptr noundef %0, ptr noundef %1, i64 noundef %2) local_unnamed_addr #18 {
  %4 = icmp eq ptr %0, null
  br i1 %4, label %10, label %bucle_arc_refcount.exit

bucle_arc_refcount.exit:                          ; preds = %3
  %hdr.i = getelementptr i8, ptr %0, i64 -16
  %5 = load i64, ptr %hdr.i, align 4
  %6 = icmp eq i64 %5, 1
  br i1 %6, label %bucle_string_arc_capacity.exit, label %bucle_string_arc_length.exit

bucle_string_arc_length.exit:                     ; preds = %bucle_arc_refcount.exit
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %8 = load ptr, ptr %7, align 8, !tbaa !20
  %9 = load i64, ptr %0, align 8, !tbaa !26
  br label %10

10:                                               ; preds = %3, %bucle_string_arc_length.exit
  %11 = phi ptr [ %8, %bucle_string_arc_length.exit ], [ @.str.1.14, %3 ]
  %12 = phi i64 [ %9, %bucle_string_arc_length.exit ], [ 0, %3 ]
  %13 = add i64 %12, %2
  %14 = add i64 %13, 1
  %15 = icmp slt i64 %14, 0
  br i1 %15, label %16, label %17

16:                                               ; preds = %10
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.13, i64 noundef %14) #28
  unreachable

17:                                               ; preds = %10
  %18 = tail call i64 @llvm.umax.i64(i64 %14, i64 1)
  %19 = tail call ptr @bucle_pool_malloc(i64 noundef %18) #29
  %20 = icmp eq ptr %19, null
  br i1 %20, label %21, label %22

21:                                               ; preds = %17
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.13) #28
  unreachable

22:                                               ; preds = %17
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %19, ptr readonly align 1 %11, i64 %12, i1 false)
  %23 = getelementptr inbounds i8, ptr %19, i64 %12
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %23, ptr readonly align 1 %1, i64 %2, i1 false)
  %24 = getelementptr inbounds i8, ptr %19, i64 %13
  store i8 0, ptr %24, align 1, !tbaa !25
  %25 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %13)
  %26 = getelementptr inbounds nuw i8, ptr %25, i64 16
  %27 = load ptr, ptr %26, align 8, !tbaa !20
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %27, ptr nonnull readonly align 1 %19, i64 %13, i1 false)
  %28 = load ptr, ptr %26, align 8, !tbaa !20
  %29 = getelementptr inbounds i8, ptr %28, i64 %13
  store i8 0, ptr %29, align 1, !tbaa !25
  store i64 %13, ptr %25, align 8, !tbaa !26
  tail call void @bucle_pool_free(ptr noundef nonnull %19)
  br i1 %4, label %bucle_arc_release.exit, label %do_release.i

do_release.i:                                     ; preds = %22
  %hdr.i7 = getelementptr i8, ptr %0, i64 -16
  %rc.i = load i64, ptr %hdr.i7, align 4
  %rc1.i = add i64 %rc.i, -1
  store i64 %rc1.i, ptr %hdr.i7, align 4
  %30 = icmp eq i64 %rc1.i, 0
  br i1 %30, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %do_release.i
  %tidp.i = getelementptr i8, ptr %0, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %31 = add i32 %tid.i, -1
  %32 = icmp ult i32 %31, 63
  br i1 %32, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %33 = icmp eq ptr %desc.i, null
  br i1 %33, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %34 = icmp eq ptr %dtor.i, null
  br i1 %34, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %0) #28
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @bucle_pool_free(ptr %hdr.i7)
  br label %bucle_arc_release.exit

bucle_string_arc_capacity.exit:                   ; preds = %bucle_arc_refcount.exit
  %35 = load i64, ptr %0, align 8, !tbaa !26
  %36 = add i64 %35, %2
  %37 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %38 = load i64, ptr %37, align 8, !tbaa !27
  %39 = icmp sgt i64 %36, %38
  br i1 %39, label %bucle_string_arc_data.exit9, label %bucle_string_arc_data.exit11

bucle_string_arc_data.exit9:                      ; preds = %bucle_string_arc_capacity.exit
  %40 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %41 = load ptr, ptr %40, align 8, !tbaa !20
  %42 = ptrtoint ptr %1 to i64
  %43 = ptrtoint ptr %41 to i64
  %44 = sub i64 %42, %43
  %45 = icmp ugt i64 %44, %38
  %46 = icmp sgt i64 %38, 4611686018427387903
  %47 = shl i64 %38, 1
  %48 = tail call i64 @llvm.smax.i64(i64 %47, i64 %36)
  %49 = select i1 %46, i64 %36, i64 %48
  tail call void @bucle_string_arc_reserve(ptr noundef nonnull %0, i64 noundef %49) #28
  br i1 %45, label %bucle_string_arc_data.exit11, label %bucle_string_arc_data.exit10

bucle_string_arc_data.exit10:                     ; preds = %bucle_string_arc_data.exit9
  %50 = load ptr, ptr %40, align 8, !tbaa !20
  %51 = getelementptr inbounds i8, ptr %50, i64 %44
  br label %bucle_string_arc_data.exit11

bucle_string_arc_data.exit11:                     ; preds = %bucle_string_arc_data.exit9, %bucle_string_arc_data.exit10, %bucle_string_arc_capacity.exit
  %52 = phi ptr [ %1, %bucle_string_arc_capacity.exit ], [ %51, %bucle_string_arc_data.exit10 ], [ %1, %bucle_string_arc_data.exit9 ]
  %53 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %54 = load ptr, ptr %53, align 8, !tbaa !20
  %55 = getelementptr inbounds i8, ptr %54, i64 %35
  tail call void @llvm.memmove.p0.p0.i64(ptr align 1 %55, ptr align 1 %52, i64 %2, i1 false)
  %56 = getelementptr inbounds i8, ptr %54, i64 %36
  store i8 0, ptr %56, align 1, !tbaa !25
  store i64 %36, ptr %0, align 8, !tbaa !28
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %skip_dtor.i, %do_release.i, %22, %bucle_string_arc_data.exit11
  %57 = phi ptr [ %0, %bucle_string_arc_data.exit11 ], [ %25, %22 ], [ %25, %do_release.i ], [ %25, %skip_dtor.i ]
  ret ptr %57
}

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

; Function Attrs: nofree nounwind uwtable
define dso_local range(i64 0, -1) i64 @bucle_array_index(i64 noundef %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #10 {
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
define internal fastcc void @array_index_error(i64 noundef %0, i64 noundef %1, i64 noundef %2) unnamed_addr #20 {
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.47, ptr noundef nonnull @.str.6.24) #28
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %0) #28
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.47, ptr noundef nonnull @.str.7.25) #28
  %7 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %1) #28
  %8 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.47, ptr noundef nonnull @.str.8.26) #28
  %9 = add i64 %2, %1
  %10 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %9) #28
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #31
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #20 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.47, ptr noundef nonnull @.str.32) #28
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.47, ptr noundef %0) #28
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.56)
  tail call void @exit(i32 noundef 1) #31
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #20 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.47, ptr noundef nonnull @.str.2.45) #28
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.47, ptr noundef %0) #28
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.47, ptr noundef nonnull @.str.3.35) #28
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %1) #28
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.57)
  tail call void @exit(i32 noundef 1) #31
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
  %10 = load ptr, ptr %9, align 8, !tbaa !29
  %11 = icmp eq ptr %10, null
  br i1 %11, label %25, label %12

12:                                               ; preds = %3
  %13 = getelementptr inbounds nuw i8, ptr %10, i64 16
  %14 = load ptr, ptr %13, align 8, !tbaa !31
  %15 = icmp eq ptr %14, null
  br i1 %15, label %16, label %71

16:                                               ; preds = %12
  %17 = getelementptr inbounds nuw i8, ptr %10, i64 32
  %18 = load ptr, ptr %17, align 8, !tbaa !34
  %19 = getelementptr inbounds nuw i8, ptr %10, i64 24
  %20 = load ptr, ptr %19, align 8, !tbaa !35
  %21 = ptrtoint ptr %18 to i64
  %22 = ptrtoint ptr %20 to i64
  %23 = sub i64 %21, %22
  %24 = icmp ult i64 %23, %8
  br i1 %24, label %25, label %76

25:                                               ; preds = %16, %3
  %26 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %6
  %27 = load ptr, ptr %26, align 8, !tbaa !29
  %28 = icmp eq ptr %27, null
  br i1 %28, label %44, label %29

29:                                               ; preds = %25
  %30 = getelementptr inbounds nuw i8, ptr %27, i64 8
  %31 = load ptr, ptr %30, align 8, !tbaa !36
  %32 = icmp eq ptr %31, null
  %33 = load ptr, ptr %27, align 8, !tbaa !37
  br i1 %32, label %35, label %34

34:                                               ; preds = %29
  store ptr %33, ptr %31, align 8, !tbaa !37
  br label %40

35:                                               ; preds = %29
  %36 = getelementptr inbounds nuw i8, ptr %27, i64 44
  %37 = load i32, ptr %36, align 4, !tbaa !38
  %38 = zext i32 %37 to i64
  %39 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %38
  store ptr %33, ptr %39, align 8, !tbaa !29
  br label %40

40:                                               ; preds = %35, %34
  %41 = icmp eq ptr %33, null
  br i1 %41, label %66, label %42

42:                                               ; preds = %40
  %43 = getelementptr inbounds nuw i8, ptr %33, i64 8
  store ptr %31, ptr %43, align 8, !tbaa !36
  br label %66

44:                                               ; preds = %25
  %45 = load ptr, ptr @pool_empty_pages, align 8, !tbaa !29
  %46 = icmp eq ptr %45, null
  br i1 %46, label %51, label %47

47:                                               ; preds = %44
  %48 = load ptr, ptr %45, align 8, !tbaa !37
  store ptr %48, ptr @pool_empty_pages, align 8, !tbaa !29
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
  store ptr %55, ptr %56, align 8, !tbaa !34
  br label %57

57:                                               ; preds = %47, %54
  %58 = phi ptr [ %45, %47 ], [ %52, %54 ]
  %59 = getelementptr inbounds nuw i8, ptr %58, i64 48
  store i32 0, ptr %59, align 8, !tbaa !39
  %60 = trunc nuw nsw i64 %6 to i32
  %61 = getelementptr inbounds nuw i8, ptr %58, i64 44
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %58, i8 0, i64 16, i1 false)
  store i32 %60, ptr %61, align 4, !tbaa !38
  %62 = getelementptr inbounds nuw i8, ptr %58, i64 16
  store ptr null, ptr %62, align 8, !tbaa !31
  %63 = getelementptr inbounds nuw i8, ptr %58, i64 64
  %64 = getelementptr inbounds nuw i8, ptr %58, i64 24
  store ptr %63, ptr %64, align 8, !tbaa !35
  %65 = getelementptr inbounds nuw i8, ptr %58, i64 40
  store i32 0, ptr %65, align 8, !tbaa !40
  store ptr %58, ptr %9, align 8, !tbaa !29
  br label %76

66:                                               ; preds = %42, %40
  %67 = getelementptr inbounds nuw i8, ptr %27, i64 48
  store i32 0, ptr %67, align 8, !tbaa !39
  %68 = getelementptr inbounds nuw i8, ptr %27, i64 16
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %27, i8 0, i64 16, i1 false)
  %69 = load ptr, ptr %68, align 8, !tbaa !31
  store ptr %27, ptr %9, align 8, !tbaa !29
  %70 = icmp eq ptr %69, null
  br i1 %70, label %._crit_edge, label %71

._crit_edge:                                      ; preds = %66
  %.phi.trans.insert = getelementptr inbounds nuw i8, ptr %27, i64 24
  %.pre = load ptr, ptr %.phi.trans.insert, align 8, !tbaa !35
  br label %76

71:                                               ; preds = %12, %66
  %72 = phi ptr [ %27, %66 ], [ %10, %12 ]
  %73 = phi ptr [ %69, %66 ], [ %14, %12 ]
  %74 = getelementptr inbounds nuw i8, ptr %72, i64 16
  %75 = load ptr, ptr %73, align 8, !tbaa !41
  store ptr %75, ptr %74, align 8, !tbaa !31
  br label %81

76:                                               ; preds = %._crit_edge, %16, %57
  %77 = phi ptr [ %63, %57 ], [ %.pre, %._crit_edge ], [ %20, %16 ]
  %78 = phi ptr [ %58, %57 ], [ %27, %._crit_edge ], [ %10, %16 ]
  %79 = getelementptr inbounds nuw i8, ptr %78, i64 24
  %80 = getelementptr inbounds nuw i8, ptr %77, i64 %8
  store ptr %80, ptr %79, align 8, !tbaa !35
  br label %81

81:                                               ; preds = %76, %71
  %82 = phi ptr [ %72, %71 ], [ %78, %76 ]
  %83 = phi ptr [ %73, %71 ], [ %77, %76 ]
  %84 = getelementptr inbounds nuw i8, ptr %82, i64 40
  %85 = load i32, ptr %84, align 8, !tbaa !40
  %86 = add i32 %85, 1
  store i32 %86, ptr %84, align 8, !tbaa !40
  store ptr %82, ptr %83, align 8, !tbaa !43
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
  store ptr null, ptr %91, align 8, !tbaa !43
  br label %94

94:                                               ; preds = %81, %93
  %95 = phi ptr [ %91, %93 ], [ %83, %81 ]
  %96 = getelementptr inbounds nuw i8, ptr %95, i64 8
  store i64 5498700876338124098, ptr %96, align 8, !tbaa !45
  %97 = getelementptr inbounds nuw i8, ptr %95, i64 16
  br label %98

98:                                               ; preds = %94, %51, %89, %87
  %99 = phi ptr [ null, %87 ], [ null, %89 ], [ null, %51 ], [ %97, %94 ]
  ret ptr %99
}

; Function Attrs: nounwind allockind("free") uwtable
define dso_local void @bucle_pool_free(ptr allocptr noundef %0) local_unnamed_addr #22 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %64, label %3

3:                                                ; preds = %1
  %4 = getelementptr inbounds i8, ptr %0, i64 -8
  %5 = load i64, ptr %4, align 8, !tbaa !45
  %6 = icmp eq i64 %5, 5498700876338124098
  br i1 %6, label %8, label %7, !prof !46

7:                                                ; preds = %3
  tail call fastcc void @pool_foreign_block(ptr noundef nonnull @.str.43) #32
  unreachable

8:                                                ; preds = %3
  %9 = getelementptr inbounds i8, ptr %0, i64 -16
  %10 = load ptr, ptr %9, align 8, !tbaa !43
  %11 = icmp eq ptr %10, null
  br i1 %11, label %12, label %13

12:                                               ; preds = %8
  tail call void @free(ptr noundef nonnull %9)
  br label %64

13:                                               ; preds = %8
  %14 = getelementptr inbounds nuw i8, ptr %10, i64 16
  %15 = load ptr, ptr %14, align 8, !tbaa !31
  store ptr %15, ptr %9, align 8, !tbaa !41
  store ptr %9, ptr %14, align 8, !tbaa !31
  %16 = getelementptr inbounds nuw i8, ptr %10, i64 40
  %17 = load i32, ptr %16, align 8, !tbaa !40
  %18 = add i32 %17, -1
  store i32 %18, ptr %16, align 8, !tbaa !40
  %19 = getelementptr inbounds nuw i8, ptr %10, i64 44
  %20 = load i32, ptr %19, align 4, !tbaa !38
  %21 = zext i32 %20 to i64
  %22 = getelementptr inbounds nuw ptr, ptr @pool_current_page, i64 %21
  %23 = load ptr, ptr %22, align 8, !tbaa !29
  %24 = icmp eq ptr %10, %23
  %25 = icmp eq i32 %18, 0
  br i1 %24, label %26, label %30

26:                                               ; preds = %13
  br i1 %25, label %27, label %64

27:                                               ; preds = %26
  store ptr null, ptr %14, align 8, !tbaa !31
  %28 = getelementptr inbounds nuw i8, ptr %10, i64 64
  %29 = getelementptr inbounds nuw i8, ptr %10, i64 24
  store ptr %28, ptr %29, align 8, !tbaa !35
  store i32 0, ptr %16, align 8, !tbaa !40
  br label %64

30:                                               ; preds = %13
  %31 = getelementptr inbounds nuw i8, ptr %10, i64 48
  %32 = load i32, ptr %31, align 8, !tbaa !39
  %33 = icmp eq i32 %32, 0
  br i1 %25, label %34, label %55

34:                                               ; preds = %30
  br i1 %33, label %48, label %35

35:                                               ; preds = %34
  %36 = getelementptr inbounds nuw i8, ptr %10, i64 8
  %37 = load ptr, ptr %36, align 8, !tbaa !36
  %38 = icmp eq ptr %37, null
  %39 = load ptr, ptr %10, align 8, !tbaa !37
  br i1 %38, label %41, label %40

40:                                               ; preds = %35
  store ptr %39, ptr %37, align 8, !tbaa !37
  br label %43

41:                                               ; preds = %35
  %42 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %21
  store ptr %39, ptr %42, align 8, !tbaa !29
  br label %43

43:                                               ; preds = %41, %40
  %44 = icmp eq ptr %39, null
  br i1 %44, label %47, label %45

45:                                               ; preds = %43
  %46 = getelementptr inbounds nuw i8, ptr %39, i64 8
  store ptr %37, ptr %46, align 8, !tbaa !36
  br label %47

47:                                               ; preds = %43, %45
  store i32 0, ptr %31, align 8, !tbaa !39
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
  %53 = load ptr, ptr @pool_empty_pages, align 8, !tbaa !29
  store ptr %53, ptr %10, align 8, !tbaa !37
  store ptr %10, ptr @pool_empty_pages, align 8, !tbaa !29
  %54 = add nuw nsw i32 %49, 1
  store i32 %54, ptr @pool_empty_count, align 4, !tbaa !11
  br label %64

55:                                               ; preds = %30
  br i1 %33, label %56, label %64

56:                                               ; preds = %55
  %57 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %21
  %58 = load ptr, ptr %57, align 8, !tbaa !29
  %59 = getelementptr inbounds nuw i8, ptr %10, i64 8
  store ptr null, ptr %59, align 8, !tbaa !36
  store ptr %58, ptr %10, align 8, !tbaa !37
  %60 = icmp eq ptr %58, null
  br i1 %60, label %63, label %61

61:                                               ; preds = %56
  %62 = getelementptr inbounds nuw i8, ptr %58, i64 8
  store ptr %10, ptr %62, align 8, !tbaa !36
  br label %63

63:                                               ; preds = %56, %61
  store ptr %10, ptr %57, align 8, !tbaa !29
  store i32 1, ptr %31, align 8, !tbaa !39
  br label %64

64:                                               ; preds = %12, %55, %63, %26, %27, %52, %51, %1
  ret void
}

; Function Attrs: cold nofree noinline noreturn nounwind optsize uwtable
define internal fastcc void @pool_foreign_block(ptr noundef %0) unnamed_addr #23 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.47, ptr noundef nonnull @.str.2.45) #28
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.47, ptr noundef %0) #28
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.58)
  tail call void @exit(i32 noundef 1) #31
  unreachable
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias ptr @bucle_pool_calloc(i64 noundef %0, i64 noundef %1) local_unnamed_addr #24 {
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
  store i64 5498700876338124098, ptr %21, align 8, !tbaa !45
  %22 = getelementptr inbounds nuw i8, ptr %18, i64 16
  br label %23

23:                                               ; preds = %13, %10, %14, %16, %20, %4
  %24 = phi ptr [ null, %4 ], [ null, %14 ], [ null, %10 ], [ %11, %13 ], [ %22, %20 ], [ null, %16 ]
  ret ptr %24
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare { i64, i1 } @llvm.umul.with.overflow.i64(i64, i64) #14

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @calloc(i64 noundef, i64 noundef) local_unnamed_addr #25

; Function Attrs: nounwind allockind("realloc") allocsize(1) uwtable
define dso_local noalias ptr @bucle_pool_realloc(ptr allocptr noundef %0, i64 noundef %1) local_unnamed_addr #26 {
  %3 = icmp eq ptr %0, null
  br i1 %3, label %4, label %6

4:                                                ; preds = %2
  %5 = tail call ptr @bucle_pool_malloc(i64 noundef %1)
  br label %36

6:                                                ; preds = %2
  %7 = getelementptr inbounds i8, ptr %0, i64 -8
  %8 = load i64, ptr %7, align 8, !tbaa !45
  %9 = icmp eq i64 %8, 5498700876338124098
  br i1 %9, label %11, label %10, !prof !46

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
  %16 = load ptr, ptr %12, align 8, !tbaa !43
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
  %28 = load i32, ptr %27, align 4, !tbaa !38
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
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #27

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #27

attributes #0 = { uwtable }
attributes #1 = { nofree nounwind uwtable }
attributes #2 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable }
attributes #3 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" }
attributes #4 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #5 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" }
attributes #6 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #7 = { mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #8 = { nofree nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #9 = { mustprogress nofree nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #10 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #11 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #12 = { mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #13 = { nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #14 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #15 = { mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #16 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #17 = { nofree noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #18 = { nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #19 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #20 = { cold nofree noreturn nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #21 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(readwrite, target_mem0: none, target_mem1: none) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #22 = { nounwind allockind("free") uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #23 = { cold nofree noinline noreturn nounwind optsize uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #24 = { mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(readwrite, target_mem0: none, target_mem1: none) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #25 = { mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #26 = { nounwind allockind("realloc") allocsize(1) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #27 = { nofree nounwind }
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
!28 = !{!22, !22, i64 0}
!29 = !{!30, !30, i64 0}
!30 = !{!"p1 _ZTS8PoolPage", !24, i64 0}
!31 = !{!32, !33, i64 16}
!32 = !{!"PoolPage", !30, i64 0, !30, i64 8, !33, i64 16, !23, i64 24, !23, i64 32, !12, i64 40, !12, i64 44, !12, i64 48}
!33 = !{!"p1 _ZTS8PoolFree", !24, i64 0}
!34 = !{!32, !23, i64 32}
!35 = !{!32, !23, i64 24}
!36 = !{!32, !30, i64 8}
!37 = !{!32, !30, i64 0}
!38 = !{!32, !12, i64 44}
!39 = !{!32, !12, i64 48}
!40 = !{!32, !12, i64 40}
!41 = !{!42, !33, i64 0}
!42 = !{!"PoolFree", !33, i64 0}
!43 = !{!44, !30, i64 0}
!44 = !{!"PoolHeader", !30, i64 0, !22, i64 8}
!45 = !{!44, !22, i64 8}
!46 = !{!"branch_weights", !"expected", i32 2000, i32 1}
