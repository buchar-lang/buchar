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
@.str.5.23 = private unnamed_addr constant [13 x i8] c"array index \00", align 1
@.str.6.24 = private unnamed_addr constant [16 x i8] c" out of range [\00", align 1
@.str.7.25 = private unnamed_addr constant [3 x i8] c", \00", align 1
@.str.32 = private unnamed_addr constant [34 x i8] c"runtime error: out of memory in '\00", align 1
@.str.2.34 = private unnamed_addr constant [17 x i8] c"runtime error: '\00", align 1
@.str.3.35 = private unnamed_addr constant [15 x i8] c"' cannot hold \00", align 1
@.str.5.37 = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@.fmt.i64 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat
@.bucle_arc_site = private unnamed_addr constant [18 x i8] c"ARC type registry\00", align 1
@str = private unnamed_addr constant [2 x i8] c")\00", align 1
@str.43 = private unnamed_addr constant [2 x i8] c"'\00", align 1
@str.44 = private unnamed_addr constant [10 x i8] c" elements\00", align 1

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
  store i64 1, ptr @__bucle.src.1.a, align 16
  store i64 2, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.a, i64 8), align 8
  store i64 3, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.a, i64 16), align 16
  store i64 20, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.m, i64 24), align 8
  store i64 5, ptr @__bucle.src.1.r, align 8
  %6 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %7 = getelementptr inbounds nuw i8, ptr %6, i64 16
  %8 = load ptr, ptr %7, align 8, !tbaa !18
  store i8 114, ptr %8, align 1
  %9 = load ptr, ptr %7, align 8, !tbaa !18
  %10 = getelementptr inbounds nuw i8, ptr %9, i64 1
  store i8 0, ptr %10, align 1, !tbaa !23
  store i64 1, ptr %6, align 8, !tbaa !24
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
  tail call void @free(ptr %hdr.i3)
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
  tail call void @free(ptr %hdr.i)
  br label %bucle_arc_release.exit21

bucle_arc_release.exit21:                         ; preds = %bucle_arc_release.exit, %skip_dtor.i12
  store i64 7, ptr @__bucle.src.2.ra, align 16
  %24 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %25 = getelementptr inbounds nuw i8, ptr %24, i64 16
  %26 = load ptr, ptr %25, align 8, !tbaa !18
  store i8 120, ptr %26, align 1
  %27 = load ptr, ptr %25, align 8, !tbaa !18
  %28 = getelementptr inbounds nuw i8, ptr %27, i64 1
  store i8 0, ptr %28, align 1, !tbaa !23
  store i64 1, ptr %24, align 8, !tbaa !24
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
  tail call void @free(ptr %hdr.i25)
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
  tail call void @free(ptr %hdr.i22)
  br label %bucle_arc_release.exit57

bucle_arc_release.exit57:                         ; preds = %bucle_arc_release.exit40, %skip_dtor.i48
  store i64 8, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.2.ra, i64 16), align 16
  %42 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %43 = getelementptr inbounds nuw i8, ptr %42, i64 16
  %44 = load ptr, ptr %43, align 8, !tbaa !18
  store i8 121, ptr %44, align 1
  %45 = load ptr, ptr %43, align 8, !tbaa !18
  %46 = getelementptr inbounds nuw i8, ptr %45, i64 1
  store i8 0, ptr %46, align 1, !tbaa !23
  store i64 1, ptr %42, align 8, !tbaa !24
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
  tail call void @free(ptr %hdr.i61)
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
  tail call void @free(ptr %hdr.i58)
  br label %bucle_arc_release.exit93

bucle_arc_release.exit93:                         ; preds = %bucle_arc_release.exit76, %skip_dtor.i84
  store i64 0, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.b, i64 8), align 8
  store i64 30, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.b, i64 16), align 16
  store i64 40, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.b, i64 24), align 8
  %60 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %61 = getelementptr inbounds nuw i8, ptr %60, i64 16
  %62 = load ptr, ptr %61, align 8, !tbaa !18
  store i8 98, ptr %62, align 1
  %63 = load ptr, ptr %61, align 8, !tbaa !18
  %64 = getelementptr inbounds nuw i8, ptr %63, i64 1
  store i8 0, ptr %64, align 1, !tbaa !23
  store i64 1, ptr %60, align 8, !tbaa !24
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
  tail call void @free(ptr %hdr.i97)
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
  tail call void @free(ptr %hdr.i94)
  br label %bucle_arc_release.exit129

bucle_arc_release.exit129:                        ; preds = %bucle_arc_release.exit112, %skip_dtor.i120
  %calloc = tail call dereferenceable_or_null(16) ptr @calloc(i64 1, i64 16)
  %78 = icmp eq ptr %calloc, null
  br i1 %78, label %oom.err0, label %oom.ok1

oom.err0:                                         ; preds = %bucle_arc_release.exit129
  tail call void @bucle_rt_out_of_memory(ptr nonnull @.str.lit.239)
  unreachable

oom.ok1:                                          ; preds = %bucle_arc_release.exit129
  store ptr %calloc, ptr @__bucle.src.1.p, align 8
  store i64 50, ptr %calloc, align 4
  %79 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %80 = getelementptr inbounds nuw i8, ptr %79, i64 16
  %81 = load ptr, ptr %80, align 8, !tbaa !18
  store i8 112, ptr %81, align 1
  %82 = load ptr, ptr %80, align 8, !tbaa !18
  %83 = getelementptr inbounds nuw i8, ptr %82, i64 1
  store i8 0, ptr %83, align 1, !tbaa !23
  store i64 1, ptr %79, align 8, !tbaa !24
  %84 = load ptr, ptr @__bucle.src.1.p, align 8
  %85 = getelementptr inbounds nuw i8, ptr %84, i64 8
  %hdr.i130 = getelementptr i8, ptr %79, i64 -16
  %rc.i131 = load i64, ptr %hdr.i130, align 8
  %86 = add i64 %rc.i131, 1
  store i64 %86, ptr %hdr.i130, align 8
  %87 = load ptr, ptr %85, align 8
  %88 = icmp eq ptr %87, null
  br i1 %88, label %bucle_arc_release.exit148, label %do_release.i132

do_release.i132:                                  ; preds = %oom.ok1
  %hdr.i133 = getelementptr i8, ptr %87, i64 -16
  %rc.i134 = load i64, ptr %hdr.i133, align 4
  %rc1.i135 = add i64 %rc.i134, -1
  store i64 %rc1.i135, ptr %hdr.i133, align 4
  %89 = icmp eq i64 %rc1.i135, 0
  br i1 %89, label %do_free.i136, label %bucle_arc_release.exit148

do_free.i136:                                     ; preds = %do_release.i132
  %tidp.i137 = getelementptr i8, ptr %87, i64 -8
  %tid.i138 = load i32, ptr %tidp.i137, align 4
  %90 = add i32 %tid.i138, -1
  %91 = icmp ult i32 %90, 63
  br i1 %91, label %lookup_desc.i140, label %skip_dtor.i139

lookup_desc.i140:                                 ; preds = %do_free.i136
  %idx.i141 = zext nneg i32 %tid.i138 to i64
  %slot.i142 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i141
  %desc.i143 = load ptr, ptr %slot.i142, align 8
  %92 = icmp eq ptr %desc.i143, null
  br i1 %92, label %skip_dtor.i139, label %read_dtor.i144

read_dtor.i144:                                   ; preds = %lookup_desc.i140
  %dtorp.i145 = getelementptr inbounds nuw i8, ptr %desc.i143, i64 16
  %dtor.i146 = load ptr, ptr %dtorp.i145, align 8
  %93 = icmp eq ptr %dtor.i146, null
  br i1 %93, label %skip_dtor.i139, label %call_dtor.i147

call_dtor.i147:                                   ; preds = %read_dtor.i144
  tail call void %dtor.i146(ptr nonnull %87)
  br label %skip_dtor.i139

skip_dtor.i139:                                   ; preds = %call_dtor.i147, %read_dtor.i144, %lookup_desc.i140, %do_free.i136
  tail call void @free(ptr %hdr.i133)
  br label %bucle_arc_release.exit148

bucle_arc_release.exit148:                        ; preds = %oom.ok1, %do_release.i132, %skip_dtor.i139
  store ptr %79, ptr %85, align 8
  %rc.i151 = load i64, ptr %hdr.i130, align 4
  %rc1.i152 = add i64 %rc.i151, -1
  store i64 %rc1.i152, ptr %hdr.i130, align 4
  %94 = icmp eq i64 %rc1.i152, 0
  br i1 %94, label %do_free.i153, label %bucle_arc_release.exit165

do_free.i153:                                     ; preds = %bucle_arc_release.exit148
  %tidp.i154 = getelementptr i8, ptr %79, i64 -8
  %tid.i155 = load i32, ptr %tidp.i154, align 4
  %95 = add i32 %tid.i155, -1
  %96 = icmp ult i32 %95, 63
  br i1 %96, label %lookup_desc.i157, label %skip_dtor.i156

lookup_desc.i157:                                 ; preds = %do_free.i153
  %idx.i158 = zext nneg i32 %tid.i155 to i64
  %slot.i159 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i158
  %desc.i160 = load ptr, ptr %slot.i159, align 8
  %97 = icmp eq ptr %desc.i160, null
  br i1 %97, label %skip_dtor.i156, label %read_dtor.i161

read_dtor.i161:                                   ; preds = %lookup_desc.i157
  %dtorp.i162 = getelementptr inbounds nuw i8, ptr %desc.i160, i64 16
  %dtor.i163 = load ptr, ptr %dtorp.i162, align 8
  %98 = icmp eq ptr %dtor.i163, null
  br i1 %98, label %skip_dtor.i156, label %call_dtor.i164

call_dtor.i164:                                   ; preds = %read_dtor.i161
  tail call void %dtor.i163(ptr nonnull %79)
  br label %skip_dtor.i156

skip_dtor.i156:                                   ; preds = %call_dtor.i164, %read_dtor.i161, %lookup_desc.i157, %do_free.i153
  tail call void @free(ptr %hdr.i130)
  br label %bucle_arc_release.exit165

bucle_arc_release.exit165:                        ; preds = %bucle_arc_release.exit148, %skip_dtor.i156
  %99 = tail call dereferenceable_or_null(8) ptr @malloc(i64 8)
  %100 = icmp eq ptr %99, null
  br i1 %100, label %oom.err2, label %bucle_array_index.exit

oom.err2:                                         ; preds = %bucle_arc_release.exit165
  tail call void @bucle_rt_out_of_memory(ptr nonnull @.str.lit.239)
  unreachable

bucle_array_index.exit:                           ; preds = %bucle_arc_release.exit165
  store ptr %99, ptr @__bucle.src.2.pn, align 8
  store i64 60, ptr %99, align 4
  store i64 2, ptr @__bucle.src.1.i, align 8
  %101 = load <2 x i64>, ptr @__bucle.src.1.a, align 16
  %102 = add <2 x i64> %101, splat (i64 1)
  store <2 x i64> %102, ptr @__bucle.src.1.a, align 16
  %103 = load i64, ptr @__bucle.src.1.r, align 8
  %104 = add i64 %103, 1
  store i64 %104, ptr @__bucle.src.1.r, align 8
  %105 = load i64, ptr @__bucle.src.2.ra, align 16
  %106 = add i64 %105, 1
  store i64 %106, ptr @__bucle.src.2.ra, align 16
  tail call fastcc void @__bucle.src.4.incr(ptr nonnull @__bucle.src.2.ra)
  %107 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.m, i64 24), align 8
  %108 = add i64 %107, 1
  store i64 %108, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.m, i64 24), align 8
  %109 = load <2 x i64>, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.b, i64 16), align 16
  %110 = add <2 x i64> %109, splat (i64 1)
  store <2 x i64> %110, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.b, i64 16), align 16
  tail call fastcc void @__bucle.src.4.incr(ptr nonnull getelementptr inbounds nuw (i8, ptr @__bucle.src.1.b, i64 24))
  %111 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.b, i64 8), align 8
  %112 = add i64 %111, 100
  store i64 %112, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.b, i64 8), align 8
  %113 = load ptr, ptr @__bucle.src.1.p, align 8
  %114 = load i64, ptr %113, align 4
  %115 = add i64 %114, 1
  store i64 %115, ptr %113, align 4
  %116 = load ptr, ptr @__bucle.src.1.p, align 8
  tail call fastcc void @__bucle.src.4.incr(ptr %116)
  %117 = load ptr, ptr @__bucle.src.2.pn, align 8
  %118 = load i64, ptr %117, align 4
  %119 = add i64 %118, 1
  store i64 %119, ptr %117, align 4
  %120 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %121 = getelementptr inbounds nuw i8, ptr %120, i64 16
  %122 = load ptr, ptr %121, align 8, !tbaa !18
  store i8 63, ptr %122, align 1
  %123 = load ptr, ptr %121, align 8, !tbaa !18
  %124 = getelementptr inbounds nuw i8, ptr %123, i64 1
  store i8 0, ptr %124, align 1, !tbaa !23
  store i64 1, ptr %120, align 8, !tbaa !24
  %125 = load ptr, ptr %121, align 8, !tbaa !18
  %126 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 8), align 8
  %127 = tail call ptr @bucle_string_arc_append(ptr %126, ptr %125, i64 1)
  store ptr %127, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 8), align 8
  %hdr.i.i = getelementptr i8, ptr %120, i64 -16
  %rc.i.i = load i64, ptr %hdr.i.i, align 8
  %rc1.i.i = add i64 %rc.i.i, -1
  store i64 %rc1.i.i, ptr %hdr.i.i, align 8
  %128 = icmp eq i64 %rc1.i.i, 0
  br i1 %128, label %do_free.i.i, label %__bucle.src.4.mark.exit

do_free.i.i:                                      ; preds = %bucle_array_index.exit
  %tidp.i.i = getelementptr i8, ptr %120, i64 -8
  %tid.i.i = load i32, ptr %tidp.i.i, align 4
  %129 = add i32 %tid.i.i, -1
  %130 = icmp ult i32 %129, 63
  br i1 %130, label %lookup_desc.i.i, label %skip_dtor.i.i

lookup_desc.i.i:                                  ; preds = %do_free.i.i
  %idx.i.i166 = zext nneg i32 %tid.i.i to i64
  %slot.i.i167 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i166
  %desc.i.i = load ptr, ptr %slot.i.i167, align 8
  %131 = icmp eq ptr %desc.i.i, null
  br i1 %131, label %skip_dtor.i.i, label %read_dtor.i.i

read_dtor.i.i:                                    ; preds = %lookup_desc.i.i
  %dtorp.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i, i64 16
  %dtor.i.i = load ptr, ptr %dtorp.i.i, align 8
  %132 = icmp eq ptr %dtor.i.i, null
  br i1 %132, label %skip_dtor.i.i, label %call_dtor.i.i

call_dtor.i.i:                                    ; preds = %read_dtor.i.i
  tail call void %dtor.i.i(ptr nonnull %120)
  br label %skip_dtor.i.i

skip_dtor.i.i:                                    ; preds = %call_dtor.i.i, %read_dtor.i.i, %lookup_desc.i.i, %do_free.i.i
  tail call void @free(ptr %hdr.i.i)
  br label %__bucle.src.4.mark.exit

__bucle.src.4.mark.exit:                          ; preds = %bucle_array_index.exit, %skip_dtor.i.i
  %133 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %134 = getelementptr inbounds nuw i8, ptr %133, i64 16
  %135 = load ptr, ptr %134, align 8, !tbaa !18
  store i8 63, ptr %135, align 1
  %136 = load ptr, ptr %134, align 8, !tbaa !18
  %137 = getelementptr inbounds nuw i8, ptr %136, i64 1
  store i8 0, ptr %137, align 1, !tbaa !23
  store i64 1, ptr %133, align 8, !tbaa !24
  %138 = load ptr, ptr %134, align 8, !tbaa !18
  %139 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.2.ra, i64 24), align 8
  %140 = tail call ptr @bucle_string_arc_append(ptr %139, ptr %138, i64 1)
  store ptr %140, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.2.ra, i64 24), align 8
  %hdr.i.i168 = getelementptr i8, ptr %133, i64 -16
  %rc.i.i169 = load i64, ptr %hdr.i.i168, align 8
  %rc1.i.i170 = add i64 %rc.i.i169, -1
  store i64 %rc1.i.i170, ptr %hdr.i.i168, align 8
  %141 = icmp eq i64 %rc1.i.i170, 0
  br i1 %141, label %do_free.i.i171, label %__bucle.src.4.mark.exit183

do_free.i.i171:                                   ; preds = %__bucle.src.4.mark.exit
  %tidp.i.i172 = getelementptr i8, ptr %133, i64 -8
  %tid.i.i173 = load i32, ptr %tidp.i.i172, align 4
  %142 = add i32 %tid.i.i173, -1
  %143 = icmp ult i32 %142, 63
  br i1 %143, label %lookup_desc.i.i175, label %skip_dtor.i.i174

lookup_desc.i.i175:                               ; preds = %do_free.i.i171
  %idx.i.i176 = zext nneg i32 %tid.i.i173 to i64
  %slot.i.i177 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i176
  %desc.i.i178 = load ptr, ptr %slot.i.i177, align 8
  %144 = icmp eq ptr %desc.i.i178, null
  br i1 %144, label %skip_dtor.i.i174, label %read_dtor.i.i179

read_dtor.i.i179:                                 ; preds = %lookup_desc.i.i175
  %dtorp.i.i180 = getelementptr inbounds nuw i8, ptr %desc.i.i178, i64 16
  %dtor.i.i181 = load ptr, ptr %dtorp.i.i180, align 8
  %145 = icmp eq ptr %dtor.i.i181, null
  br i1 %145, label %skip_dtor.i.i174, label %call_dtor.i.i182

call_dtor.i.i182:                                 ; preds = %read_dtor.i.i179
  tail call void %dtor.i.i181(ptr nonnull %133)
  br label %skip_dtor.i.i174

skip_dtor.i.i174:                                 ; preds = %call_dtor.i.i182, %read_dtor.i.i179, %lookup_desc.i.i175, %do_free.i.i171
  tail call void @free(ptr %hdr.i.i168)
  br label %__bucle.src.4.mark.exit183

__bucle.src.4.mark.exit183:                       ; preds = %__bucle.src.4.mark.exit, %skip_dtor.i.i174
  store i64 0, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.m, i64 32), align 16
  %146 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.a, i64 16), align 16
  %147 = add i64 %146, 1
  store i64 %147, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.a, i64 16), align 16
  %148 = shl i64 %147, 1
  %149 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %148)
  %putchar.i = tail call i32 @putchar(i32 10)
  %150 = load <2 x i64>, ptr @__bucle.src.1.a, align 16
  %151 = shufflevector <2 x i64> %150, <2 x i64> poison, <2 x i32> <i32 1, i32 0>
  store <2 x i64> %151, ptr @__bucle.src.1.a, align 16
  %152 = load i64, ptr @__bucle.src.2.ra, align 16
  %153 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.2.ra, i64 16), align 16
  store i64 %153, ptr @__bucle.src.2.ra, align 16
  %154 = add i64 %152, 1
  store i64 %154, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.2.ra, i64 16), align 16
  %155 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %156 = getelementptr inbounds nuw i8, ptr %155, i64 16
  %157 = load ptr, ptr %156, align 8, !tbaa !18
  store i8 63, ptr %157, align 1
  %158 = load ptr, ptr %156, align 8, !tbaa !18
  %159 = getelementptr inbounds nuw i8, ptr %158, i64 1
  store i8 0, ptr %159, align 1, !tbaa !23
  store i64 1, ptr %155, align 8, !tbaa !24
  %160 = load ptr, ptr %156, align 8, !tbaa !18
  %161 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.2.ra, i64 24), align 8
  %162 = tail call ptr @bucle_string_arc_append(ptr %161, ptr %160, i64 1)
  store ptr %162, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.2.ra, i64 24), align 8
  %hdr.i.i.i = getelementptr i8, ptr %155, i64 -16
  %rc.i.i.i = load i64, ptr %hdr.i.i.i, align 8
  %rc1.i.i.i = add i64 %rc.i.i.i, -1
  store i64 %rc1.i.i.i, ptr %hdr.i.i.i, align 8
  %163 = icmp eq i64 %rc1.i.i.i, 0
  br i1 %163, label %do_free.i.i.i, label %__bucle.src.10.throughvar.exit

do_free.i.i.i:                                    ; preds = %__bucle.src.4.mark.exit183
  %tidp.i.i.i = getelementptr i8, ptr %155, i64 -8
  %tid.i.i.i = load i32, ptr %tidp.i.i.i, align 4
  %164 = add i32 %tid.i.i.i, -1
  %165 = icmp ult i32 %164, 63
  br i1 %165, label %lookup_desc.i.i.i, label %skip_dtor.i.i.i

lookup_desc.i.i.i:                                ; preds = %do_free.i.i.i
  %idx.i.i.i = zext nneg i32 %tid.i.i.i to i64
  %slot.i.i.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i
  %desc.i.i.i = load ptr, ptr %slot.i.i.i, align 8
  %166 = icmp eq ptr %desc.i.i.i, null
  br i1 %166, label %skip_dtor.i.i.i, label %read_dtor.i.i.i

read_dtor.i.i.i:                                  ; preds = %lookup_desc.i.i.i
  %dtorp.i.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i.i, i64 16
  %dtor.i.i.i = load ptr, ptr %dtorp.i.i.i, align 8
  %167 = icmp eq ptr %dtor.i.i.i, null
  br i1 %167, label %skip_dtor.i.i.i, label %call_dtor.i.i.i

call_dtor.i.i.i:                                  ; preds = %read_dtor.i.i.i
  tail call void %dtor.i.i.i(ptr nonnull %155)
  br label %skip_dtor.i.i.i

skip_dtor.i.i.i:                                  ; preds = %call_dtor.i.i.i, %read_dtor.i.i.i, %lookup_desc.i.i.i, %do_free.i.i.i
  tail call void @free(ptr %hdr.i.i.i)
  br label %__bucle.src.10.throughvar.exit

__bucle.src.10.throughvar.exit:                   ; preds = %__bucle.src.4.mark.exit183, %skip_dtor.i.i.i
  %168 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.b, i64 16), align 16
  %169 = add i64 %168, 1
  store i64 %169, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.b, i64 16), align 16
  %.sroa.0.0.copyload.i = load i64, ptr @__bucle.src.1.a, align 16
  %170 = add i64 %.sroa.0.0.copyload.i, 1
  %171 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 5)
  %172 = getelementptr inbounds nuw i8, ptr %171, i64 16
  %173 = load ptr, ptr %172, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(5) %173, ptr noundef nonnull align 1 dereferenceable(5) @.str.lit.88, i64 5, i1 false)
  %174 = load ptr, ptr %172, align 8, !tbaa !18
  %175 = getelementptr inbounds nuw i8, ptr %174, i64 5
  store i8 0, ptr %175, align 1, !tbaa !23
  store i64 5, ptr %171, align 8, !tbaa !24
  %176 = load ptr, ptr %172, align 8, !tbaa !18
  %177 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.37, ptr noundef %176) #22
  %178 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %170)
  %putchar.i.i = tail call i32 @putchar(i32 10)
  %hdr.i.i184 = getelementptr i8, ptr %171, i64 -16
  %rc.i.i185 = load i64, ptr %hdr.i.i184, align 8
  %rc1.i.i186 = add i64 %rc.i.i185, -1
  store i64 %rc1.i.i186, ptr %hdr.i.i184, align 8
  %179 = icmp eq i64 %rc1.i.i186, 0
  br i1 %179, label %do_free.i.i187, label %__bucle.src.12.throughvalue.exit

do_free.i.i187:                                   ; preds = %__bucle.src.10.throughvar.exit
  %tidp.i.i188 = getelementptr i8, ptr %171, i64 -8
  %tid.i.i189 = load i32, ptr %tidp.i.i188, align 4
  %180 = add i32 %tid.i.i189, -1
  %181 = icmp ult i32 %180, 63
  br i1 %181, label %lookup_desc.i.i191, label %skip_dtor.i.i190

lookup_desc.i.i191:                               ; preds = %do_free.i.i187
  %idx.i.i192 = zext nneg i32 %tid.i.i189 to i64
  %slot.i.i193 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i192
  %desc.i.i194 = load ptr, ptr %slot.i.i193, align 8
  %182 = icmp eq ptr %desc.i.i194, null
  br i1 %182, label %skip_dtor.i.i190, label %read_dtor.i.i195

read_dtor.i.i195:                                 ; preds = %lookup_desc.i.i191
  %dtorp.i.i196 = getelementptr inbounds nuw i8, ptr %desc.i.i194, i64 16
  %dtor.i.i197 = load ptr, ptr %dtorp.i.i196, align 8
  %183 = icmp eq ptr %dtor.i.i197, null
  br i1 %183, label %skip_dtor.i.i190, label %call_dtor.i.i198

call_dtor.i.i198:                                 ; preds = %read_dtor.i.i195
  tail call void %dtor.i.i197(ptr nonnull %171)
  br label %skip_dtor.i.i190

skip_dtor.i.i190:                                 ; preds = %call_dtor.i.i198, %read_dtor.i.i195, %lookup_desc.i.i191, %do_free.i.i187
  tail call void @free(ptr %hdr.i.i184)
  br label %__bucle.src.12.throughvalue.exit

__bucle.src.12.throughvalue.exit:                 ; preds = %__bucle.src.10.throughvar.exit, %skip_dtor.i.i190
  %184 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.a, i64 16), align 16
  %185 = add i64 %184, 1
  store i64 %185, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.a, i64 16), align 16
  %186 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.2.ra, i64 16), align 16
  %187 = add i64 %186, 1
  store i64 %187, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.2.ra, i64 16), align 16
  %188 = load i64, ptr @__bucle.src.1.a, align 16
  %189 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %188)
  %190 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %191 = getelementptr inbounds nuw i8, ptr %190, i64 16
  %192 = load ptr, ptr %191, align 8, !tbaa !18
  store i8 32, ptr %192, align 1
  %193 = load ptr, ptr %191, align 8, !tbaa !18
  %194 = getelementptr inbounds nuw i8, ptr %193, i64 1
  store i8 0, ptr %194, align 1, !tbaa !23
  store i64 1, ptr %190, align 8, !tbaa !24
  %195 = load ptr, ptr %191, align 8, !tbaa !18
  %196 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.37, ptr noundef %195) #22
  %197 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.a, i64 8), align 8
  %198 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %197)
  %199 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %200 = getelementptr inbounds nuw i8, ptr %199, i64 16
  %201 = load ptr, ptr %200, align 8, !tbaa !18
  store i8 32, ptr %201, align 1
  %202 = load ptr, ptr %200, align 8, !tbaa !18
  %203 = getelementptr inbounds nuw i8, ptr %202, i64 1
  store i8 0, ptr %203, align 1, !tbaa !23
  store i64 1, ptr %199, align 8, !tbaa !24
  %204 = load ptr, ptr %200, align 8, !tbaa !18
  %205 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.37, ptr noundef %204) #22
  %206 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.a, i64 16), align 16
  %207 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %206)
  %putchar.i199 = tail call i32 @putchar(i32 10)
  %hdr.i201 = getelementptr i8, ptr %199, i64 -16
  %rc.i202 = load i64, ptr %hdr.i201, align 8
  %rc1.i203 = add i64 %rc.i202, -1
  store i64 %rc1.i203, ptr %hdr.i201, align 8
  %208 = icmp eq i64 %rc1.i203, 0
  br i1 %208, label %do_free.i204, label %bucle_arc_release.exit216

do_free.i204:                                     ; preds = %__bucle.src.12.throughvalue.exit
  %tidp.i205 = getelementptr i8, ptr %199, i64 -8
  %tid.i206 = load i32, ptr %tidp.i205, align 4
  %209 = add i32 %tid.i206, -1
  %210 = icmp ult i32 %209, 63
  br i1 %210, label %lookup_desc.i208, label %skip_dtor.i207

lookup_desc.i208:                                 ; preds = %do_free.i204
  %idx.i209 = zext nneg i32 %tid.i206 to i64
  %slot.i210 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i209
  %desc.i211 = load ptr, ptr %slot.i210, align 8
  %211 = icmp eq ptr %desc.i211, null
  br i1 %211, label %skip_dtor.i207, label %read_dtor.i212

read_dtor.i212:                                   ; preds = %lookup_desc.i208
  %dtorp.i213 = getelementptr inbounds nuw i8, ptr %desc.i211, i64 16
  %dtor.i214 = load ptr, ptr %dtorp.i213, align 8
  %212 = icmp eq ptr %dtor.i214, null
  br i1 %212, label %skip_dtor.i207, label %call_dtor.i215

call_dtor.i215:                                   ; preds = %read_dtor.i212
  tail call void %dtor.i214(ptr nonnull %199)
  br label %skip_dtor.i207

skip_dtor.i207:                                   ; preds = %call_dtor.i215, %read_dtor.i212, %lookup_desc.i208, %do_free.i204
  tail call void @free(ptr %hdr.i201)
  br label %bucle_arc_release.exit216

bucle_arc_release.exit216:                        ; preds = %__bucle.src.12.throughvalue.exit, %skip_dtor.i207
  %hdr.i218 = getelementptr i8, ptr %190, i64 -16
  %rc.i219 = load i64, ptr %hdr.i218, align 4
  %rc1.i220 = add i64 %rc.i219, -1
  store i64 %rc1.i220, ptr %hdr.i218, align 4
  %213 = icmp eq i64 %rc1.i220, 0
  br i1 %213, label %do_free.i221, label %bucle_arc_release.exit233

do_free.i221:                                     ; preds = %bucle_arc_release.exit216
  %tidp.i222 = getelementptr i8, ptr %190, i64 -8
  %tid.i223 = load i32, ptr %tidp.i222, align 4
  %214 = add i32 %tid.i223, -1
  %215 = icmp ult i32 %214, 63
  br i1 %215, label %lookup_desc.i225, label %skip_dtor.i224

lookup_desc.i225:                                 ; preds = %do_free.i221
  %idx.i226 = zext nneg i32 %tid.i223 to i64
  %slot.i227 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i226
  %desc.i228 = load ptr, ptr %slot.i227, align 8
  %216 = icmp eq ptr %desc.i228, null
  br i1 %216, label %skip_dtor.i224, label %read_dtor.i229

read_dtor.i229:                                   ; preds = %lookup_desc.i225
  %dtorp.i230 = getelementptr inbounds nuw i8, ptr %desc.i228, i64 16
  %dtor.i231 = load ptr, ptr %dtorp.i230, align 8
  %217 = icmp eq ptr %dtor.i231, null
  br i1 %217, label %skip_dtor.i224, label %call_dtor.i232

call_dtor.i232:                                   ; preds = %read_dtor.i229
  tail call void %dtor.i231(ptr nonnull %190)
  br label %skip_dtor.i224

skip_dtor.i224:                                   ; preds = %call_dtor.i232, %read_dtor.i229, %lookup_desc.i225, %do_free.i221
  tail call void @free(ptr %hdr.i218)
  br label %bucle_arc_release.exit233

bucle_arc_release.exit233:                        ; preds = %bucle_arc_release.exit216, %skip_dtor.i224
  %218 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.m, i64 24), align 8
  %219 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %218)
  %220 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %221 = getelementptr inbounds nuw i8, ptr %220, i64 16
  %222 = load ptr, ptr %221, align 8, !tbaa !18
  store i8 32, ptr %222, align 1
  %223 = load ptr, ptr %221, align 8, !tbaa !18
  %224 = getelementptr inbounds nuw i8, ptr %223, i64 1
  store i8 0, ptr %224, align 1, !tbaa !23
  store i64 1, ptr %220, align 8, !tbaa !24
  %225 = load ptr, ptr %221, align 8, !tbaa !18
  %226 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.37, ptr noundef %225) #22
  %227 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.m, i64 32), align 16
  %228 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %227)
  %putchar.i234 = tail call i32 @putchar(i32 10)
  %hdr.i236 = getelementptr i8, ptr %220, i64 -16
  %rc.i237 = load i64, ptr %hdr.i236, align 8
  %rc1.i238 = add i64 %rc.i237, -1
  store i64 %rc1.i238, ptr %hdr.i236, align 8
  %229 = icmp eq i64 %rc1.i238, 0
  br i1 %229, label %do_free.i239, label %bucle_arc_release.exit251

do_free.i239:                                     ; preds = %bucle_arc_release.exit233
  %tidp.i240 = getelementptr i8, ptr %220, i64 -8
  %tid.i241 = load i32, ptr %tidp.i240, align 4
  %230 = add i32 %tid.i241, -1
  %231 = icmp ult i32 %230, 63
  br i1 %231, label %lookup_desc.i243, label %skip_dtor.i242

lookup_desc.i243:                                 ; preds = %do_free.i239
  %idx.i244 = zext nneg i32 %tid.i241 to i64
  %slot.i245 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i244
  %desc.i246 = load ptr, ptr %slot.i245, align 8
  %232 = icmp eq ptr %desc.i246, null
  br i1 %232, label %skip_dtor.i242, label %read_dtor.i247

read_dtor.i247:                                   ; preds = %lookup_desc.i243
  %dtorp.i248 = getelementptr inbounds nuw i8, ptr %desc.i246, i64 16
  %dtor.i249 = load ptr, ptr %dtorp.i248, align 8
  %233 = icmp eq ptr %dtor.i249, null
  br i1 %233, label %skip_dtor.i242, label %call_dtor.i250

call_dtor.i250:                                   ; preds = %read_dtor.i247
  tail call void %dtor.i249(ptr nonnull %220)
  br label %skip_dtor.i242

skip_dtor.i242:                                   ; preds = %call_dtor.i250, %read_dtor.i247, %lookup_desc.i243, %do_free.i239
  tail call void @free(ptr %hdr.i236)
  br label %bucle_arc_release.exit251

bucle_arc_release.exit251:                        ; preds = %bucle_arc_release.exit233, %skip_dtor.i242
  %234 = load i64, ptr @__bucle.src.1.r, align 8
  %235 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %234)
  %236 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %237 = getelementptr inbounds nuw i8, ptr %236, i64 16
  %238 = load ptr, ptr %237, align 8, !tbaa !18
  store i8 32, ptr %238, align 1
  %239 = load ptr, ptr %237, align 8, !tbaa !18
  %240 = getelementptr inbounds nuw i8, ptr %239, i64 1
  store i8 0, ptr %240, align 1, !tbaa !23
  store i64 1, ptr %236, align 8, !tbaa !24
  %241 = load ptr, ptr %237, align 8, !tbaa !18
  %242 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.37, ptr noundef %241) #22
  %243 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 8), align 8
  %244 = icmp eq ptr %243, null
  br i1 %244, label %write_cstr.exit, label %245

245:                                              ; preds = %bucle_arc_release.exit251
  %246 = getelementptr inbounds nuw i8, ptr %243, i64 16
  %247 = load ptr, ptr %246, align 8, !tbaa !18
  br label %write_cstr.exit

write_cstr.exit:                                  ; preds = %bucle_arc_release.exit251, %245
  %248 = phi ptr [ %247, %245 ], [ @kPascalEmptyStringData, %bucle_arc_release.exit251 ]
  %249 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.37, ptr noundef %248) #22
  %putchar.i252 = tail call i32 @putchar(i32 10)
  %hdr.i254 = getelementptr i8, ptr %236, i64 -16
  %rc.i255 = load i64, ptr %hdr.i254, align 4
  %rc1.i256 = add i64 %rc.i255, -1
  store i64 %rc1.i256, ptr %hdr.i254, align 4
  %250 = icmp eq i64 %rc1.i256, 0
  br i1 %250, label %do_free.i257, label %bucle_arc_release.exit269

do_free.i257:                                     ; preds = %write_cstr.exit
  %tidp.i258 = getelementptr i8, ptr %236, i64 -8
  %tid.i259 = load i32, ptr %tidp.i258, align 4
  %251 = add i32 %tid.i259, -1
  %252 = icmp ult i32 %251, 63
  br i1 %252, label %lookup_desc.i261, label %skip_dtor.i260

lookup_desc.i261:                                 ; preds = %do_free.i257
  %idx.i262 = zext nneg i32 %tid.i259 to i64
  %slot.i263 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i262
  %desc.i264 = load ptr, ptr %slot.i263, align 8
  %253 = icmp eq ptr %desc.i264, null
  br i1 %253, label %skip_dtor.i260, label %read_dtor.i265

read_dtor.i265:                                   ; preds = %lookup_desc.i261
  %dtorp.i266 = getelementptr inbounds nuw i8, ptr %desc.i264, i64 16
  %dtor.i267 = load ptr, ptr %dtorp.i266, align 8
  %254 = icmp eq ptr %dtor.i267, null
  br i1 %254, label %skip_dtor.i260, label %call_dtor.i268

call_dtor.i268:                                   ; preds = %read_dtor.i265
  tail call void %dtor.i267(ptr nonnull %236)
  br label %skip_dtor.i260

skip_dtor.i260:                                   ; preds = %call_dtor.i268, %read_dtor.i265, %lookup_desc.i261, %do_free.i257
  tail call void @free(ptr %hdr.i254)
  br label %bucle_arc_release.exit269

bucle_arc_release.exit269:                        ; preds = %write_cstr.exit, %skip_dtor.i260
  %255 = load i64, ptr @__bucle.src.2.ra, align 16
  %256 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %255)
  %257 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %258 = getelementptr inbounds nuw i8, ptr %257, i64 16
  %259 = load ptr, ptr %258, align 8, !tbaa !18
  store i8 32, ptr %259, align 1
  %260 = load ptr, ptr %258, align 8, !tbaa !18
  %261 = getelementptr inbounds nuw i8, ptr %260, i64 1
  store i8 0, ptr %261, align 1, !tbaa !23
  store i64 1, ptr %257, align 8, !tbaa !24
  %262 = load ptr, ptr %258, align 8, !tbaa !18
  %263 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.37, ptr noundef %262) #22
  %264 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.2.ra, i64 8), align 8
  %265 = icmp eq ptr %264, null
  br i1 %265, label %write_cstr.exit270, label %266

266:                                              ; preds = %bucle_arc_release.exit269
  %267 = getelementptr inbounds nuw i8, ptr %264, i64 16
  %268 = load ptr, ptr %267, align 8, !tbaa !18
  br label %write_cstr.exit270

write_cstr.exit270:                               ; preds = %bucle_arc_release.exit269, %266
  %269 = phi ptr [ %268, %266 ], [ @kPascalEmptyStringData, %bucle_arc_release.exit269 ]
  %270 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.37, ptr noundef %269) #22
  %271 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %272 = getelementptr inbounds nuw i8, ptr %271, i64 16
  %273 = load ptr, ptr %272, align 8, !tbaa !18
  store i8 32, ptr %273, align 1
  %274 = load ptr, ptr %272, align 8, !tbaa !18
  %275 = getelementptr inbounds nuw i8, ptr %274, i64 1
  store i8 0, ptr %275, align 1, !tbaa !23
  store i64 1, ptr %271, align 8, !tbaa !24
  %276 = load ptr, ptr %272, align 8, !tbaa !18
  %277 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.37, ptr noundef %276) #22
  %278 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.2.ra, i64 16), align 16
  %279 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %278)
  %280 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %281 = getelementptr inbounds nuw i8, ptr %280, i64 16
  %282 = load ptr, ptr %281, align 8, !tbaa !18
  store i8 32, ptr %282, align 1
  %283 = load ptr, ptr %281, align 8, !tbaa !18
  %284 = getelementptr inbounds nuw i8, ptr %283, i64 1
  store i8 0, ptr %284, align 1, !tbaa !23
  store i64 1, ptr %280, align 8, !tbaa !24
  %285 = load ptr, ptr %281, align 8, !tbaa !18
  %286 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.37, ptr noundef %285) #22
  %287 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.2.ra, i64 24), align 8
  %288 = icmp eq ptr %287, null
  br i1 %288, label %write_cstr.exit271, label %289

289:                                              ; preds = %write_cstr.exit270
  %290 = getelementptr inbounds nuw i8, ptr %287, i64 16
  %291 = load ptr, ptr %290, align 8, !tbaa !18
  br label %write_cstr.exit271

write_cstr.exit271:                               ; preds = %write_cstr.exit270, %289
  %292 = phi ptr [ %291, %289 ], [ @kPascalEmptyStringData, %write_cstr.exit270 ]
  %293 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.37, ptr noundef %292) #22
  %putchar.i272 = tail call i32 @putchar(i32 10)
  %hdr.i274 = getelementptr i8, ptr %280, i64 -16
  %rc.i275 = load i64, ptr %hdr.i274, align 4
  %rc1.i276 = add i64 %rc.i275, -1
  store i64 %rc1.i276, ptr %hdr.i274, align 4
  %294 = icmp eq i64 %rc1.i276, 0
  br i1 %294, label %do_free.i277, label %bucle_arc_release.exit289

do_free.i277:                                     ; preds = %write_cstr.exit271
  %tidp.i278 = getelementptr i8, ptr %280, i64 -8
  %tid.i279 = load i32, ptr %tidp.i278, align 4
  %295 = add i32 %tid.i279, -1
  %296 = icmp ult i32 %295, 63
  br i1 %296, label %lookup_desc.i281, label %skip_dtor.i280

lookup_desc.i281:                                 ; preds = %do_free.i277
  %idx.i282 = zext nneg i32 %tid.i279 to i64
  %slot.i283 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i282
  %desc.i284 = load ptr, ptr %slot.i283, align 8
  %297 = icmp eq ptr %desc.i284, null
  br i1 %297, label %skip_dtor.i280, label %read_dtor.i285

read_dtor.i285:                                   ; preds = %lookup_desc.i281
  %dtorp.i286 = getelementptr inbounds nuw i8, ptr %desc.i284, i64 16
  %dtor.i287 = load ptr, ptr %dtorp.i286, align 8
  %298 = icmp eq ptr %dtor.i287, null
  br i1 %298, label %skip_dtor.i280, label %call_dtor.i288

call_dtor.i288:                                   ; preds = %read_dtor.i285
  tail call void %dtor.i287(ptr nonnull %280)
  br label %skip_dtor.i280

skip_dtor.i280:                                   ; preds = %call_dtor.i288, %read_dtor.i285, %lookup_desc.i281, %do_free.i277
  tail call void @free(ptr %hdr.i274)
  br label %bucle_arc_release.exit289

bucle_arc_release.exit289:                        ; preds = %write_cstr.exit271, %skip_dtor.i280
  %hdr.i291 = getelementptr i8, ptr %271, i64 -16
  %rc.i292 = load i64, ptr %hdr.i291, align 4
  %rc1.i293 = add i64 %rc.i292, -1
  store i64 %rc1.i293, ptr %hdr.i291, align 4
  %299 = icmp eq i64 %rc1.i293, 0
  br i1 %299, label %do_free.i294, label %bucle_arc_release.exit306

do_free.i294:                                     ; preds = %bucle_arc_release.exit289
  %tidp.i295 = getelementptr i8, ptr %271, i64 -8
  %tid.i296 = load i32, ptr %tidp.i295, align 4
  %300 = add i32 %tid.i296, -1
  %301 = icmp ult i32 %300, 63
  br i1 %301, label %lookup_desc.i298, label %skip_dtor.i297

lookup_desc.i298:                                 ; preds = %do_free.i294
  %idx.i299 = zext nneg i32 %tid.i296 to i64
  %slot.i300 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i299
  %desc.i301 = load ptr, ptr %slot.i300, align 8
  %302 = icmp eq ptr %desc.i301, null
  br i1 %302, label %skip_dtor.i297, label %read_dtor.i302

read_dtor.i302:                                   ; preds = %lookup_desc.i298
  %dtorp.i303 = getelementptr inbounds nuw i8, ptr %desc.i301, i64 16
  %dtor.i304 = load ptr, ptr %dtorp.i303, align 8
  %303 = icmp eq ptr %dtor.i304, null
  br i1 %303, label %skip_dtor.i297, label %call_dtor.i305

call_dtor.i305:                                   ; preds = %read_dtor.i302
  tail call void %dtor.i304(ptr nonnull %271)
  br label %skip_dtor.i297

skip_dtor.i297:                                   ; preds = %call_dtor.i305, %read_dtor.i302, %lookup_desc.i298, %do_free.i294
  tail call void @free(ptr %hdr.i291)
  br label %bucle_arc_release.exit306

bucle_arc_release.exit306:                        ; preds = %bucle_arc_release.exit289, %skip_dtor.i297
  %hdr.i308 = getelementptr i8, ptr %257, i64 -16
  %rc.i309 = load i64, ptr %hdr.i308, align 4
  %rc1.i310 = add i64 %rc.i309, -1
  store i64 %rc1.i310, ptr %hdr.i308, align 4
  %304 = icmp eq i64 %rc1.i310, 0
  br i1 %304, label %do_free.i311, label %bucle_arc_release.exit323

do_free.i311:                                     ; preds = %bucle_arc_release.exit306
  %tidp.i312 = getelementptr i8, ptr %257, i64 -8
  %tid.i313 = load i32, ptr %tidp.i312, align 4
  %305 = add i32 %tid.i313, -1
  %306 = icmp ult i32 %305, 63
  br i1 %306, label %lookup_desc.i315, label %skip_dtor.i314

lookup_desc.i315:                                 ; preds = %do_free.i311
  %idx.i316 = zext nneg i32 %tid.i313 to i64
  %slot.i317 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i316
  %desc.i318 = load ptr, ptr %slot.i317, align 8
  %307 = icmp eq ptr %desc.i318, null
  br i1 %307, label %skip_dtor.i314, label %read_dtor.i319

read_dtor.i319:                                   ; preds = %lookup_desc.i315
  %dtorp.i320 = getelementptr inbounds nuw i8, ptr %desc.i318, i64 16
  %dtor.i321 = load ptr, ptr %dtorp.i320, align 8
  %308 = icmp eq ptr %dtor.i321, null
  br i1 %308, label %skip_dtor.i314, label %call_dtor.i322

call_dtor.i322:                                   ; preds = %read_dtor.i319
  tail call void %dtor.i321(ptr nonnull %257)
  br label %skip_dtor.i314

skip_dtor.i314:                                   ; preds = %call_dtor.i322, %read_dtor.i319, %lookup_desc.i315, %do_free.i311
  tail call void @free(ptr %hdr.i308)
  br label %bucle_arc_release.exit323

bucle_arc_release.exit323:                        ; preds = %bucle_arc_release.exit306, %skip_dtor.i314
  %309 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.b, i64 8), align 8
  %310 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %309)
  %311 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %312 = getelementptr inbounds nuw i8, ptr %311, i64 16
  %313 = load ptr, ptr %312, align 8, !tbaa !18
  store i8 32, ptr %313, align 1
  %314 = load ptr, ptr %312, align 8, !tbaa !18
  %315 = getelementptr inbounds nuw i8, ptr %314, i64 1
  store i8 0, ptr %315, align 1, !tbaa !23
  store i64 1, ptr %311, align 8, !tbaa !24
  %316 = load ptr, ptr %312, align 8, !tbaa !18
  %317 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.37, ptr noundef %316) #22
  %318 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.b, i64 16), align 16
  %319 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %318)
  %320 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %321 = getelementptr inbounds nuw i8, ptr %320, i64 16
  %322 = load ptr, ptr %321, align 8, !tbaa !18
  store i8 32, ptr %322, align 1
  %323 = load ptr, ptr %321, align 8, !tbaa !18
  %324 = getelementptr inbounds nuw i8, ptr %323, i64 1
  store i8 0, ptr %324, align 1, !tbaa !23
  store i64 1, ptr %320, align 8, !tbaa !24
  %325 = load ptr, ptr %321, align 8, !tbaa !18
  %326 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.37, ptr noundef %325) #22
  %327 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.b, i64 24), align 8
  %328 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %327)
  %329 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %330 = getelementptr inbounds nuw i8, ptr %329, i64 16
  %331 = load ptr, ptr %330, align 8, !tbaa !18
  store i8 32, ptr %331, align 1
  %332 = load ptr, ptr %330, align 8, !tbaa !18
  %333 = getelementptr inbounds nuw i8, ptr %332, i64 1
  store i8 0, ptr %333, align 1, !tbaa !23
  store i64 1, ptr %329, align 8, !tbaa !24
  %334 = load ptr, ptr %330, align 8, !tbaa !18
  %335 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.37, ptr noundef %334) #22
  %336 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.b, i64 32), align 16
  %337 = icmp eq ptr %336, null
  br i1 %337, label %write_cstr.exit324, label %338

338:                                              ; preds = %bucle_arc_release.exit323
  %339 = getelementptr inbounds nuw i8, ptr %336, i64 16
  %340 = load ptr, ptr %339, align 8, !tbaa !18
  br label %write_cstr.exit324

write_cstr.exit324:                               ; preds = %bucle_arc_release.exit323, %338
  %341 = phi ptr [ %340, %338 ], [ @kPascalEmptyStringData, %bucle_arc_release.exit323 ]
  %342 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.37, ptr noundef %341) #22
  %putchar.i325 = tail call i32 @putchar(i32 10)
  %hdr.i327 = getelementptr i8, ptr %329, i64 -16
  %rc.i328 = load i64, ptr %hdr.i327, align 4
  %rc1.i329 = add i64 %rc.i328, -1
  store i64 %rc1.i329, ptr %hdr.i327, align 4
  %343 = icmp eq i64 %rc1.i329, 0
  br i1 %343, label %do_free.i330, label %bucle_arc_release.exit342

do_free.i330:                                     ; preds = %write_cstr.exit324
  %tidp.i331 = getelementptr i8, ptr %329, i64 -8
  %tid.i332 = load i32, ptr %tidp.i331, align 4
  %344 = add i32 %tid.i332, -1
  %345 = icmp ult i32 %344, 63
  br i1 %345, label %lookup_desc.i334, label %skip_dtor.i333

lookup_desc.i334:                                 ; preds = %do_free.i330
  %idx.i335 = zext nneg i32 %tid.i332 to i64
  %slot.i336 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i335
  %desc.i337 = load ptr, ptr %slot.i336, align 8
  %346 = icmp eq ptr %desc.i337, null
  br i1 %346, label %skip_dtor.i333, label %read_dtor.i338

read_dtor.i338:                                   ; preds = %lookup_desc.i334
  %dtorp.i339 = getelementptr inbounds nuw i8, ptr %desc.i337, i64 16
  %dtor.i340 = load ptr, ptr %dtorp.i339, align 8
  %347 = icmp eq ptr %dtor.i340, null
  br i1 %347, label %skip_dtor.i333, label %call_dtor.i341

call_dtor.i341:                                   ; preds = %read_dtor.i338
  tail call void %dtor.i340(ptr nonnull %329)
  br label %skip_dtor.i333

skip_dtor.i333:                                   ; preds = %call_dtor.i341, %read_dtor.i338, %lookup_desc.i334, %do_free.i330
  tail call void @free(ptr %hdr.i327)
  br label %bucle_arc_release.exit342

bucle_arc_release.exit342:                        ; preds = %write_cstr.exit324, %skip_dtor.i333
  %hdr.i344 = getelementptr i8, ptr %320, i64 -16
  %rc.i345 = load i64, ptr %hdr.i344, align 4
  %rc1.i346 = add i64 %rc.i345, -1
  store i64 %rc1.i346, ptr %hdr.i344, align 4
  %348 = icmp eq i64 %rc1.i346, 0
  br i1 %348, label %do_free.i347, label %bucle_arc_release.exit359

do_free.i347:                                     ; preds = %bucle_arc_release.exit342
  %tidp.i348 = getelementptr i8, ptr %320, i64 -8
  %tid.i349 = load i32, ptr %tidp.i348, align 4
  %349 = add i32 %tid.i349, -1
  %350 = icmp ult i32 %349, 63
  br i1 %350, label %lookup_desc.i351, label %skip_dtor.i350

lookup_desc.i351:                                 ; preds = %do_free.i347
  %idx.i352 = zext nneg i32 %tid.i349 to i64
  %slot.i353 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i352
  %desc.i354 = load ptr, ptr %slot.i353, align 8
  %351 = icmp eq ptr %desc.i354, null
  br i1 %351, label %skip_dtor.i350, label %read_dtor.i355

read_dtor.i355:                                   ; preds = %lookup_desc.i351
  %dtorp.i356 = getelementptr inbounds nuw i8, ptr %desc.i354, i64 16
  %dtor.i357 = load ptr, ptr %dtorp.i356, align 8
  %352 = icmp eq ptr %dtor.i357, null
  br i1 %352, label %skip_dtor.i350, label %call_dtor.i358

call_dtor.i358:                                   ; preds = %read_dtor.i355
  tail call void %dtor.i357(ptr nonnull %320)
  br label %skip_dtor.i350

skip_dtor.i350:                                   ; preds = %call_dtor.i358, %read_dtor.i355, %lookup_desc.i351, %do_free.i347
  tail call void @free(ptr %hdr.i344)
  br label %bucle_arc_release.exit359

bucle_arc_release.exit359:                        ; preds = %bucle_arc_release.exit342, %skip_dtor.i350
  %hdr.i361 = getelementptr i8, ptr %311, i64 -16
  %rc.i362 = load i64, ptr %hdr.i361, align 4
  %rc1.i363 = add i64 %rc.i362, -1
  store i64 %rc1.i363, ptr %hdr.i361, align 4
  %353 = icmp eq i64 %rc1.i363, 0
  br i1 %353, label %do_free.i364, label %bucle_arc_release.exit376

do_free.i364:                                     ; preds = %bucle_arc_release.exit359
  %tidp.i365 = getelementptr i8, ptr %311, i64 -8
  %tid.i366 = load i32, ptr %tidp.i365, align 4
  %354 = add i32 %tid.i366, -1
  %355 = icmp ult i32 %354, 63
  br i1 %355, label %lookup_desc.i368, label %skip_dtor.i367

lookup_desc.i368:                                 ; preds = %do_free.i364
  %idx.i369 = zext nneg i32 %tid.i366 to i64
  %slot.i370 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i369
  %desc.i371 = load ptr, ptr %slot.i370, align 8
  %356 = icmp eq ptr %desc.i371, null
  br i1 %356, label %skip_dtor.i367, label %read_dtor.i372

read_dtor.i372:                                   ; preds = %lookup_desc.i368
  %dtorp.i373 = getelementptr inbounds nuw i8, ptr %desc.i371, i64 16
  %dtor.i374 = load ptr, ptr %dtorp.i373, align 8
  %357 = icmp eq ptr %dtor.i374, null
  br i1 %357, label %skip_dtor.i367, label %call_dtor.i375

call_dtor.i375:                                   ; preds = %read_dtor.i372
  tail call void %dtor.i374(ptr nonnull %311)
  br label %skip_dtor.i367

skip_dtor.i367:                                   ; preds = %call_dtor.i375, %read_dtor.i372, %lookup_desc.i368, %do_free.i364
  tail call void @free(ptr %hdr.i361)
  br label %bucle_arc_release.exit376

bucle_arc_release.exit376:                        ; preds = %bucle_arc_release.exit359, %skip_dtor.i367
  %358 = load ptr, ptr @__bucle.src.1.p, align 8
  %359 = load i64, ptr %358, align 4
  %360 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %359)
  %361 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %362 = getelementptr inbounds nuw i8, ptr %361, i64 16
  %363 = load ptr, ptr %362, align 8, !tbaa !18
  store i8 32, ptr %363, align 1
  %364 = load ptr, ptr %362, align 8, !tbaa !18
  %365 = getelementptr inbounds nuw i8, ptr %364, i64 1
  store i8 0, ptr %365, align 1, !tbaa !23
  store i64 1, ptr %361, align 8, !tbaa !24
  %366 = load ptr, ptr %362, align 8, !tbaa !18
  %367 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.37, ptr noundef %366) #22
  %368 = load ptr, ptr @__bucle.src.1.p, align 8
  %369 = getelementptr inbounds nuw i8, ptr %368, i64 8
  %370 = load ptr, ptr %369, align 8
  %371 = icmp eq ptr %370, null
  br i1 %371, label %write_cstr.exit377, label %372

372:                                              ; preds = %bucle_arc_release.exit376
  %373 = getelementptr inbounds nuw i8, ptr %370, i64 16
  %374 = load ptr, ptr %373, align 8, !tbaa !18
  br label %write_cstr.exit377

write_cstr.exit377:                               ; preds = %bucle_arc_release.exit376, %372
  %375 = phi ptr [ %374, %372 ], [ @kPascalEmptyStringData, %bucle_arc_release.exit376 ]
  %376 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.37, ptr noundef %375) #22
  %377 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %378 = getelementptr inbounds nuw i8, ptr %377, i64 16
  %379 = load ptr, ptr %378, align 8, !tbaa !18
  store i8 32, ptr %379, align 1
  %380 = load ptr, ptr %378, align 8, !tbaa !18
  %381 = getelementptr inbounds nuw i8, ptr %380, i64 1
  store i8 0, ptr %381, align 1, !tbaa !23
  store i64 1, ptr %377, align 8, !tbaa !24
  %382 = load ptr, ptr %378, align 8, !tbaa !18
  %383 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.37, ptr noundef %382) #22
  %384 = load ptr, ptr @__bucle.src.2.pn, align 8
  %385 = load i64, ptr %384, align 4
  %386 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %385)
  %putchar.i378 = tail call i32 @putchar(i32 10)
  %hdr.i380 = getelementptr i8, ptr %377, i64 -16
  %rc.i381 = load i64, ptr %hdr.i380, align 8
  %rc1.i382 = add i64 %rc.i381, -1
  store i64 %rc1.i382, ptr %hdr.i380, align 8
  %387 = icmp eq i64 %rc1.i382, 0
  br i1 %387, label %do_free.i383, label %bucle_arc_release.exit395

do_free.i383:                                     ; preds = %write_cstr.exit377
  %tidp.i384 = getelementptr i8, ptr %377, i64 -8
  %tid.i385 = load i32, ptr %tidp.i384, align 4
  %388 = add i32 %tid.i385, -1
  %389 = icmp ult i32 %388, 63
  br i1 %389, label %lookup_desc.i387, label %skip_dtor.i386

lookup_desc.i387:                                 ; preds = %do_free.i383
  %idx.i388 = zext nneg i32 %tid.i385 to i64
  %slot.i389 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i388
  %desc.i390 = load ptr, ptr %slot.i389, align 8
  %390 = icmp eq ptr %desc.i390, null
  br i1 %390, label %skip_dtor.i386, label %read_dtor.i391

read_dtor.i391:                                   ; preds = %lookup_desc.i387
  %dtorp.i392 = getelementptr inbounds nuw i8, ptr %desc.i390, i64 16
  %dtor.i393 = load ptr, ptr %dtorp.i392, align 8
  %391 = icmp eq ptr %dtor.i393, null
  br i1 %391, label %skip_dtor.i386, label %call_dtor.i394

call_dtor.i394:                                   ; preds = %read_dtor.i391
  tail call void %dtor.i393(ptr nonnull %377)
  br label %skip_dtor.i386

skip_dtor.i386:                                   ; preds = %call_dtor.i394, %read_dtor.i391, %lookup_desc.i387, %do_free.i383
  tail call void @free(ptr %hdr.i380)
  br label %bucle_arc_release.exit395

bucle_arc_release.exit395:                        ; preds = %write_cstr.exit377, %skip_dtor.i386
  %hdr.i397 = getelementptr i8, ptr %361, i64 -16
  %rc.i398 = load i64, ptr %hdr.i397, align 4
  %rc1.i399 = add i64 %rc.i398, -1
  store i64 %rc1.i399, ptr %hdr.i397, align 4
  %392 = icmp eq i64 %rc1.i399, 0
  br i1 %392, label %do_free.i400, label %bucle_arc_release.exit412

do_free.i400:                                     ; preds = %bucle_arc_release.exit395
  %tidp.i401 = getelementptr i8, ptr %361, i64 -8
  %tid.i402 = load i32, ptr %tidp.i401, align 4
  %393 = add i32 %tid.i402, -1
  %394 = icmp ult i32 %393, 63
  br i1 %394, label %lookup_desc.i404, label %skip_dtor.i403

lookup_desc.i404:                                 ; preds = %do_free.i400
  %idx.i405 = zext nneg i32 %tid.i402 to i64
  %slot.i406 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i405
  %desc.i407 = load ptr, ptr %slot.i406, align 8
  %395 = icmp eq ptr %desc.i407, null
  br i1 %395, label %skip_dtor.i403, label %read_dtor.i408

read_dtor.i408:                                   ; preds = %lookup_desc.i404
  %dtorp.i409 = getelementptr inbounds nuw i8, ptr %desc.i407, i64 16
  %dtor.i410 = load ptr, ptr %dtorp.i409, align 8
  %396 = icmp eq ptr %dtor.i410, null
  br i1 %396, label %skip_dtor.i403, label %call_dtor.i411

call_dtor.i411:                                   ; preds = %read_dtor.i408
  tail call void %dtor.i410(ptr nonnull %361)
  br label %skip_dtor.i403

skip_dtor.i403:                                   ; preds = %call_dtor.i411, %read_dtor.i408, %lookup_desc.i404, %do_free.i400
  tail call void @free(ptr %hdr.i397)
  br label %bucle_arc_release.exit412

bucle_arc_release.exit412:                        ; preds = %bucle_arc_release.exit395, %skip_dtor.i403
  %397 = load ptr, ptr @__bucle.src.1.p, align 8
  %398 = icmp eq ptr %397, null
  br i1 %398, label %dispose.done5, label %dispose.release4

dispose.release4:                                 ; preds = %bucle_arc_release.exit412
  %399 = getelementptr inbounds nuw i8, ptr %397, i64 8
  %400 = load ptr, ptr %399, align 8
  %401 = icmp eq ptr %400, null
  br i1 %401, label %dispose.done5, label %do_release.i413

do_release.i413:                                  ; preds = %dispose.release4
  %hdr.i414 = getelementptr i8, ptr %400, i64 -16
  %rc.i415 = load i64, ptr %hdr.i414, align 4
  %rc1.i416 = add i64 %rc.i415, -1
  store i64 %rc1.i416, ptr %hdr.i414, align 4
  %402 = icmp eq i64 %rc1.i416, 0
  br i1 %402, label %do_free.i417, label %dispose.done5

do_free.i417:                                     ; preds = %do_release.i413
  %tidp.i418 = getelementptr i8, ptr %400, i64 -8
  %tid.i419 = load i32, ptr %tidp.i418, align 4
  %403 = add i32 %tid.i419, -1
  %404 = icmp ult i32 %403, 63
  br i1 %404, label %lookup_desc.i421, label %skip_dtor.i420

lookup_desc.i421:                                 ; preds = %do_free.i417
  %idx.i422 = zext nneg i32 %tid.i419 to i64
  %slot.i423 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i422
  %desc.i424 = load ptr, ptr %slot.i423, align 8
  %405 = icmp eq ptr %desc.i424, null
  br i1 %405, label %skip_dtor.i420, label %read_dtor.i425

read_dtor.i425:                                   ; preds = %lookup_desc.i421
  %dtorp.i426 = getelementptr inbounds nuw i8, ptr %desc.i424, i64 16
  %dtor.i427 = load ptr, ptr %dtorp.i426, align 8
  %406 = icmp eq ptr %dtor.i427, null
  br i1 %406, label %skip_dtor.i420, label %call_dtor.i428

call_dtor.i428:                                   ; preds = %read_dtor.i425
  tail call void %dtor.i427(ptr nonnull %400)
  br label %skip_dtor.i420

skip_dtor.i420:                                   ; preds = %call_dtor.i428, %read_dtor.i425, %lookup_desc.i421, %do_free.i417
  tail call void @free(ptr %hdr.i414)
  br label %dispose.done5

dispose.done5:                                    ; preds = %skip_dtor.i420, %do_release.i413, %dispose.release4, %bucle_arc_release.exit412
  tail call void @free(ptr %397)
  %407 = load ptr, ptr @__bucle.src.2.pn, align 8
  tail call void @free(ptr %407)
  %408 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 8), align 8
  %409 = icmp eq ptr %408, null
  br i1 %409, label %bucle_arc_release.exit446, label %do_release.i430

do_release.i430:                                  ; preds = %dispose.done5
  %hdr.i431 = getelementptr i8, ptr %408, i64 -16
  %rc.i432 = load i64, ptr %hdr.i431, align 4
  %rc1.i433 = add i64 %rc.i432, -1
  store i64 %rc1.i433, ptr %hdr.i431, align 4
  %410 = icmp eq i64 %rc1.i433, 0
  br i1 %410, label %do_free.i434, label %bucle_arc_release.exit446

do_free.i434:                                     ; preds = %do_release.i430
  %tidp.i435 = getelementptr i8, ptr %408, i64 -8
  %tid.i436 = load i32, ptr %tidp.i435, align 4
  %411 = add i32 %tid.i436, -1
  %412 = icmp ult i32 %411, 63
  br i1 %412, label %lookup_desc.i438, label %skip_dtor.i437

lookup_desc.i438:                                 ; preds = %do_free.i434
  %idx.i439 = zext nneg i32 %tid.i436 to i64
  %slot.i440 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i439
  %desc.i441 = load ptr, ptr %slot.i440, align 8
  %413 = icmp eq ptr %desc.i441, null
  br i1 %413, label %skip_dtor.i437, label %read_dtor.i442

read_dtor.i442:                                   ; preds = %lookup_desc.i438
  %dtorp.i443 = getelementptr inbounds nuw i8, ptr %desc.i441, i64 16
  %dtor.i444 = load ptr, ptr %dtorp.i443, align 8
  %414 = icmp eq ptr %dtor.i444, null
  br i1 %414, label %skip_dtor.i437, label %call_dtor.i445

call_dtor.i445:                                   ; preds = %read_dtor.i442
  tail call void %dtor.i444(ptr nonnull %408)
  br label %skip_dtor.i437

skip_dtor.i437:                                   ; preds = %call_dtor.i445, %read_dtor.i442, %lookup_desc.i438, %do_free.i434
  tail call void @free(ptr %hdr.i431)
  br label %bucle_arc_release.exit446

bucle_arc_release.exit446:                        ; preds = %dispose.done5, %do_release.i430, %skip_dtor.i437
  %415 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.2.ra, i64 8), align 8
  %416 = icmp eq ptr %415, null
  br i1 %416, label %bucle_arc_release.exit463, label %do_release.i447

do_release.i447:                                  ; preds = %bucle_arc_release.exit446
  %hdr.i448 = getelementptr i8, ptr %415, i64 -16
  %rc.i449 = load i64, ptr %hdr.i448, align 4
  %rc1.i450 = add i64 %rc.i449, -1
  store i64 %rc1.i450, ptr %hdr.i448, align 4
  %417 = icmp eq i64 %rc1.i450, 0
  br i1 %417, label %do_free.i451, label %bucle_arc_release.exit463

do_free.i451:                                     ; preds = %do_release.i447
  %tidp.i452 = getelementptr i8, ptr %415, i64 -8
  %tid.i453 = load i32, ptr %tidp.i452, align 4
  %418 = add i32 %tid.i453, -1
  %419 = icmp ult i32 %418, 63
  br i1 %419, label %lookup_desc.i455, label %skip_dtor.i454

lookup_desc.i455:                                 ; preds = %do_free.i451
  %idx.i456 = zext nneg i32 %tid.i453 to i64
  %slot.i457 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i456
  %desc.i458 = load ptr, ptr %slot.i457, align 8
  %420 = icmp eq ptr %desc.i458, null
  br i1 %420, label %skip_dtor.i454, label %read_dtor.i459

read_dtor.i459:                                   ; preds = %lookup_desc.i455
  %dtorp.i460 = getelementptr inbounds nuw i8, ptr %desc.i458, i64 16
  %dtor.i461 = load ptr, ptr %dtorp.i460, align 8
  %421 = icmp eq ptr %dtor.i461, null
  br i1 %421, label %skip_dtor.i454, label %call_dtor.i462

call_dtor.i462:                                   ; preds = %read_dtor.i459
  tail call void %dtor.i461(ptr nonnull %415)
  br label %skip_dtor.i454

skip_dtor.i454:                                   ; preds = %call_dtor.i462, %read_dtor.i459, %lookup_desc.i455, %do_free.i451
  tail call void @free(ptr %hdr.i448)
  br label %bucle_arc_release.exit463

bucle_arc_release.exit463:                        ; preds = %bucle_arc_release.exit446, %do_release.i447, %skip_dtor.i454
  %422 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.2.ra, i64 24), align 8
  %423 = icmp eq ptr %422, null
  br i1 %423, label %bucle_arc_release.exit480, label %do_release.i464

do_release.i464:                                  ; preds = %bucle_arc_release.exit463
  %hdr.i465 = getelementptr i8, ptr %422, i64 -16
  %rc.i466 = load i64, ptr %hdr.i465, align 4
  %rc1.i467 = add i64 %rc.i466, -1
  store i64 %rc1.i467, ptr %hdr.i465, align 4
  %424 = icmp eq i64 %rc1.i467, 0
  br i1 %424, label %do_free.i468, label %bucle_arc_release.exit480

do_free.i468:                                     ; preds = %do_release.i464
  %tidp.i469 = getelementptr i8, ptr %422, i64 -8
  %tid.i470 = load i32, ptr %tidp.i469, align 4
  %425 = add i32 %tid.i470, -1
  %426 = icmp ult i32 %425, 63
  br i1 %426, label %lookup_desc.i472, label %skip_dtor.i471

lookup_desc.i472:                                 ; preds = %do_free.i468
  %idx.i473 = zext nneg i32 %tid.i470 to i64
  %slot.i474 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i473
  %desc.i475 = load ptr, ptr %slot.i474, align 8
  %427 = icmp eq ptr %desc.i475, null
  br i1 %427, label %skip_dtor.i471, label %read_dtor.i476

read_dtor.i476:                                   ; preds = %lookup_desc.i472
  %dtorp.i477 = getelementptr inbounds nuw i8, ptr %desc.i475, i64 16
  %dtor.i478 = load ptr, ptr %dtorp.i477, align 8
  %428 = icmp eq ptr %dtor.i478, null
  br i1 %428, label %skip_dtor.i471, label %call_dtor.i479

call_dtor.i479:                                   ; preds = %read_dtor.i476
  tail call void %dtor.i478(ptr nonnull %422)
  br label %skip_dtor.i471

skip_dtor.i471:                                   ; preds = %call_dtor.i479, %read_dtor.i476, %lookup_desc.i472, %do_free.i468
  tail call void @free(ptr %hdr.i465)
  br label %bucle_arc_release.exit480

bucle_arc_release.exit480:                        ; preds = %bucle_arc_release.exit463, %do_release.i464, %skip_dtor.i471
  %429 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.b, i64 32), align 16
  %430 = icmp eq ptr %429, null
  br i1 %430, label %bucle_arc_release.exit497, label %do_release.i481

do_release.i481:                                  ; preds = %bucle_arc_release.exit480
  %hdr.i482 = getelementptr i8, ptr %429, i64 -16
  %rc.i483 = load i64, ptr %hdr.i482, align 4
  %rc1.i484 = add i64 %rc.i483, -1
  store i64 %rc1.i484, ptr %hdr.i482, align 4
  %431 = icmp eq i64 %rc1.i484, 0
  br i1 %431, label %do_free.i485, label %bucle_arc_release.exit497

do_free.i485:                                     ; preds = %do_release.i481
  %tidp.i486 = getelementptr i8, ptr %429, i64 -8
  %tid.i487 = load i32, ptr %tidp.i486, align 4
  %432 = add i32 %tid.i487, -1
  %433 = icmp ult i32 %432, 63
  br i1 %433, label %lookup_desc.i489, label %skip_dtor.i488

lookup_desc.i489:                                 ; preds = %do_free.i485
  %idx.i490 = zext nneg i32 %tid.i487 to i64
  %slot.i491 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i490
  %desc.i492 = load ptr, ptr %slot.i491, align 8
  %434 = icmp eq ptr %desc.i492, null
  br i1 %434, label %skip_dtor.i488, label %read_dtor.i493

read_dtor.i493:                                   ; preds = %lookup_desc.i489
  %dtorp.i494 = getelementptr inbounds nuw i8, ptr %desc.i492, i64 16
  %dtor.i495 = load ptr, ptr %dtorp.i494, align 8
  %435 = icmp eq ptr %dtor.i495, null
  br i1 %435, label %skip_dtor.i488, label %call_dtor.i496

call_dtor.i496:                                   ; preds = %read_dtor.i493
  tail call void %dtor.i495(ptr nonnull %429)
  br label %skip_dtor.i488

skip_dtor.i488:                                   ; preds = %call_dtor.i496, %read_dtor.i493, %lookup_desc.i489, %do_free.i485
  tail call void @free(ptr %hdr.i482)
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
  %7 = load ptr, ptr %6, align 8, !tbaa !18
  store i8 33, ptr %7, align 1
  %8 = load ptr, ptr %6, align 8, !tbaa !18
  %9 = getelementptr inbounds nuw i8, ptr %8, i64 1
  store i8 0, ptr %9, align 1, !tbaa !23
  store i64 1, ptr %5, align 8, !tbaa !24
  %10 = icmp eq ptr %4, null
  br i1 %10, label %.thread, label %12

.thread:                                          ; preds = %entry
  %11 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  br label %pascal_string_concat.exit

12:                                               ; preds = %entry
  %13 = load i64, ptr %4, align 8, !tbaa !24
  %14 = add i64 %13, 1
  %15 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %14)
  %16 = getelementptr inbounds nuw i8, ptr %4, i64 16
  %17 = load ptr, ptr %16, align 8, !tbaa !18
  br label %pascal_string_concat.exit

pascal_string_concat.exit:                        ; preds = %.thread, %12
  %18 = phi ptr [ %15, %12 ], [ %11, %.thread ]
  %19 = phi i64 [ %14, %12 ], [ 1, %.thread ]
  %20 = phi i64 [ %13, %12 ], [ 0, %.thread ]
  %21 = phi ptr [ %17, %12 ], [ @kPascalEmptyStringData, %.thread ]
  %22 = getelementptr inbounds nuw i8, ptr %18, i64 16
  %23 = load ptr, ptr %22, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %23, ptr align 1 %21, i64 %20, i1 false)
  %24 = load ptr, ptr %22, align 8, !tbaa !18
  %25 = load ptr, ptr %6, align 8, !tbaa !18
  %26 = getelementptr inbounds i8, ptr %24, i64 %20
  %27 = load i8, ptr %25, align 1
  store i8 %27, ptr %26, align 1
  %28 = load ptr, ptr %22, align 8, !tbaa !18
  %29 = getelementptr inbounds i8, ptr %28, i64 %19
  store i8 0, ptr %29, align 1, !tbaa !23
  store i64 %19, ptr %18, align 8, !tbaa !24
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
  tail call void @free(ptr %hdr.i1)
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
  tail call void @free(ptr %hdr.i)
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
  tail call void @free(ptr %hdr.i21)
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
  tail call void @free(ptr %hdr)
  br label %exit

exit:                                             ; preds = %skip_dtor, %do_release, %entry
  ret void
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite)
declare void @free(ptr allocptr noundef captures(none)) local_unnamed_addr #4

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #5

; Function Attrs: mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define internal void @pascal_string_arc_destructor(ptr noundef readonly captures(none) %0) #6 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !18
  tail call void @free(ptr noundef %3)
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
  store i32 %count.i4.pre, ptr @kPascalStringTypeId, align 4, !tbaa !9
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #22
  unreachable

18:                                               ; preds = %bucle_arc_alloc.exit
  store i64 0, ptr %payload.i, align 8, !tbaa !24
  %19 = getelementptr i8, ptr %hdr.i, i64 24
  store i64 %0, ptr %19, align 8, !tbaa !25
  %20 = add i64 %0, 1
  %21 = icmp slt i64 %20, 0
  br i1 %21, label %22, label %23

22:                                               ; preds = %18
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str, i64 noundef %20) #22
  unreachable

23:                                               ; preds = %18
  %24 = tail call i64 @llvm.umax.i64(i64 %20, i64 1)
  %25 = tail call ptr @malloc(i64 noundef %24) #23
  %26 = icmp eq ptr %25, null
  br i1 %26, label %27, label %28

27:                                               ; preds = %23
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #22
  unreachable

28:                                               ; preds = %23
  %29 = getelementptr i8, ptr %hdr.i, i64 32
  store ptr %25, ptr %29, align 8, !tbaa !18
  store i8 0, ptr %25, align 1, !tbaa !23
  ret ptr %payload.i
}

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias noundef ptr @bucle_arc_alloc(i32 noundef %0) local_unnamed_addr #8 {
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
declare i64 @llvm.umax.i64(i64, i64) #9

; Function Attrs: nofree nounwind uwtable
define dso_local noundef nonnull ptr @pascal_string_from_literal(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #10 {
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
define dso_local noundef nonnull ptr @bucle_string_arc_from_bytes(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #10 {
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
define dso_local void @bucle_string_arc_reserve(ptr noundef captures(none) %0, i64 noundef %1) local_unnamed_addr #13 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load i64, ptr %3, align 8, !tbaa !25
  %5 = icmp ugt i64 %1, %4
  br i1 %5, label %6, label %18

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %8 = add i64 %1, 1
  %9 = icmp slt i64 %8, 0
  br i1 %9, label %10, label %11

10:                                               ; preds = %6
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str, i64 noundef %8) #22
  unreachable

11:                                               ; preds = %6
  %12 = load ptr, ptr %7, align 8, !tbaa !18
  %13 = tail call i64 @llvm.umax.i64(i64 %8, i64 1)
  %14 = tail call ptr @realloc(ptr noundef %12, i64 noundef %13) #24
  %15 = icmp eq ptr %14, null
  br i1 %15, label %16, label %17

16:                                               ; preds = %11
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #22
  unreachable

17:                                               ; preds = %11
  store ptr %14, ptr %7, align 8, !tbaa !18
  store i64 %1, ptr %3, align 8, !tbaa !25
  br label %18

18:                                               ; preds = %2, %17
  ret void
}

; Function Attrs: mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @realloc(ptr allocptr noundef captures(none), i64 noundef) local_unnamed_addr #14

; Function Attrs: nofree nounwind uwtable
define dso_local nonnull ptr @pascal_string_concat(ptr noundef readonly captures(address_is_null) %0, ptr noundef readonly captures(address_is_null) %1) local_unnamed_addr #10 {
  %3 = icmp eq ptr %0, null
  br i1 %3, label %6, label %4

4:                                                ; preds = %2
  %5 = load i64, ptr %0, align 8, !tbaa !24
  br label %6

6:                                                ; preds = %2, %4
  %7 = phi i64 [ %5, %4 ], [ 0, %2 ]
  %8 = icmp eq ptr %1, null
  br i1 %8, label %11, label %9

9:                                                ; preds = %6
  %10 = load i64, ptr %1, align 8, !tbaa !24
  br label %11

11:                                               ; preds = %6, %9
  %12 = phi i64 [ %10, %9 ], [ 0, %6 ]
  %13 = add i64 %12, %7
  %14 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %13)
  %15 = getelementptr inbounds nuw i8, ptr %14, i64 16
  %16 = load ptr, ptr %15, align 8, !tbaa !18
  br i1 %3, label %20, label %17

17:                                               ; preds = %11
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %19 = load ptr, ptr %18, align 8, !tbaa !18
  br label %20

20:                                               ; preds = %11, %17
  %21 = phi ptr [ %19, %17 ], [ @kPascalEmptyStringData, %11 ]
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %16, ptr align 1 %21, i64 %7, i1 false)
  %22 = load ptr, ptr %15, align 8, !tbaa !18
  br i1 %8, label %26, label %23

23:                                               ; preds = %20
  %24 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %25 = load ptr, ptr %24, align 8, !tbaa !18
  br label %26

26:                                               ; preds = %20, %23
  %27 = phi ptr [ %25, %23 ], [ @kPascalEmptyStringData, %20 ]
  %28 = getelementptr inbounds i8, ptr %22, i64 %7
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %28, ptr align 1 %27, i64 %12, i1 false)
  %29 = load ptr, ptr %15, align 8, !tbaa !18
  %30 = getelementptr inbounds i8, ptr %29, i64 %13
  store i8 0, ptr %30, align 1, !tbaa !23
  store i64 %13, ptr %14, align 8, !tbaa !24
  ret ptr %14
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smax.i64(i64, i64) #9

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memmove.p0.p0.i64(ptr writeonly captures(none), ptr readonly captures(none), i64, i1 immarg) #5

; Function Attrs: nofree nounwind uwtable
define dso_local void @write_cstr(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #10 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %6, label %3

3:                                                ; preds = %1
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %5 = load ptr, ptr %4, align 8, !tbaa !18
  br label %6

6:                                                ; preds = %1, %3
  %7 = phi ptr [ %5, %3 ], [ @kPascalEmptyStringData, %1 ]
  %8 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.37, ptr noundef %7) #22
  ret void
}

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #15

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #16

; Function Attrs: nounwind uwtable
define dso_local nonnull ptr @bucle_string_arc_append(ptr noundef %0, ptr noundef %1, i64 noundef %2) local_unnamed_addr #17 {
  %4 = icmp eq ptr %0, null
  br i1 %4, label %10, label %bucle_arc_refcount.exit

bucle_arc_refcount.exit:                          ; preds = %3
  %hdr.i = getelementptr i8, ptr %0, i64 -16
  %5 = load i64, ptr %hdr.i, align 4
  %6 = icmp eq i64 %5, 1
  br i1 %6, label %bucle_string_arc_capacity.exit, label %bucle_string_arc_length.exit

bucle_string_arc_length.exit:                     ; preds = %bucle_arc_refcount.exit
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %8 = load ptr, ptr %7, align 8, !tbaa !18
  %9 = load i64, ptr %0, align 8, !tbaa !24
  br label %10

10:                                               ; preds = %3, %bucle_string_arc_length.exit
  %11 = phi ptr [ %8, %bucle_string_arc_length.exit ], [ @.str.1.14, %3 ]
  %12 = phi i64 [ %9, %bucle_string_arc_length.exit ], [ 0, %3 ]
  %13 = add i64 %12, %2
  %14 = add i64 %13, 1
  %15 = icmp slt i64 %14, 0
  br i1 %15, label %16, label %17

16:                                               ; preds = %10
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.13, i64 noundef %14) #22
  unreachable

17:                                               ; preds = %10
  %18 = tail call i64 @llvm.umax.i64(i64 %14, i64 1)
  %19 = tail call ptr @malloc(i64 noundef %18) #23
  %20 = icmp eq ptr %19, null
  br i1 %20, label %21, label %22

21:                                               ; preds = %17
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.13) #22
  unreachable

22:                                               ; preds = %17
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %19, ptr readonly align 1 %11, i64 %12, i1 false)
  %23 = getelementptr inbounds i8, ptr %19, i64 %12
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %23, ptr readonly align 1 %1, i64 %2, i1 false)
  %24 = getelementptr inbounds i8, ptr %19, i64 %13
  store i8 0, ptr %24, align 1, !tbaa !23
  %25 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %13)
  %26 = getelementptr inbounds nuw i8, ptr %25, i64 16
  %27 = load ptr, ptr %26, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %27, ptr nonnull readonly align 1 %19, i64 %13, i1 false)
  %28 = load ptr, ptr %26, align 8, !tbaa !18
  %29 = getelementptr inbounds i8, ptr %28, i64 %13
  store i8 0, ptr %29, align 1, !tbaa !23
  store i64 %13, ptr %25, align 8, !tbaa !24
  tail call void @free(ptr noundef nonnull %19)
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
  tail call void %dtor.i(ptr nonnull %0) #22
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @free(ptr %hdr.i7)
  br label %bucle_arc_release.exit

bucle_string_arc_capacity.exit:                   ; preds = %bucle_arc_refcount.exit
  %35 = load i64, ptr %0, align 8, !tbaa !24
  %36 = add i64 %35, %2
  %37 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %38 = load i64, ptr %37, align 8, !tbaa !25
  %39 = icmp sgt i64 %36, %38
  %40 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %41 = load ptr, ptr %40, align 8, !tbaa !18
  br i1 %39, label %bucle_string_arc_data.exit9, label %bucle_string_arc_data.exit11

bucle_string_arc_data.exit9:                      ; preds = %bucle_string_arc_capacity.exit
  %42 = ptrtoint ptr %1 to i64
  %43 = ptrtoint ptr %41 to i64
  %44 = sub i64 %42, %43
  %45 = icmp ugt i64 %44, %38
  %46 = icmp sgt i64 %38, 4611686018427387903
  %47 = shl i64 %38, 1
  %48 = tail call i64 @llvm.smax.i64(i64 %47, i64 %36)
  %49 = select i1 %46, i64 %36, i64 %48
  %50 = icmp ugt i64 %49, %38
  br i1 %50, label %51, label %bucle_string_arc_reserve.exit

51:                                               ; preds = %bucle_string_arc_data.exit9
  %52 = add i64 %49, 1
  %53 = icmp slt i64 %52, 0
  br i1 %53, label %54, label %55

54:                                               ; preds = %51
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str, i64 noundef %52) #22
  unreachable

55:                                               ; preds = %51
  %56 = tail call i64 @llvm.umax.i64(i64 %52, i64 1)
  %57 = tail call ptr @realloc(ptr noundef %41, i64 noundef %56) #24
  %58 = icmp eq ptr %57, null
  br i1 %58, label %59, label %60

59:                                               ; preds = %55
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #22
  unreachable

60:                                               ; preds = %55
  store ptr %57, ptr %40, align 8, !tbaa !18
  store i64 %49, ptr %37, align 8, !tbaa !25
  br label %bucle_string_arc_reserve.exit

bucle_string_arc_reserve.exit:                    ; preds = %bucle_string_arc_data.exit9, %60
  %61 = phi ptr [ %41, %bucle_string_arc_data.exit9 ], [ %57, %60 ]
  %62 = getelementptr inbounds i8, ptr %61, i64 %44
  %spec.select = select i1 %45, ptr %1, ptr %62
  br label %bucle_string_arc_data.exit11

bucle_string_arc_data.exit11:                     ; preds = %bucle_string_arc_reserve.exit, %bucle_string_arc_capacity.exit
  %63 = phi ptr [ %61, %bucle_string_arc_reserve.exit ], [ %41, %bucle_string_arc_capacity.exit ]
  %64 = phi ptr [ %spec.select, %bucle_string_arc_reserve.exit ], [ %1, %bucle_string_arc_capacity.exit ]
  %65 = getelementptr inbounds i8, ptr %63, i64 %35
  tail call void @llvm.memmove.p0.p0.i64(ptr align 1 %65, ptr align 1 %64, i64 %2, i1 false)
  %66 = getelementptr inbounds i8, ptr %63, i64 %36
  store i8 0, ptr %66, align 1, !tbaa !23
  store i64 %36, ptr %0, align 8, !tbaa !26
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %skip_dtor.i, %do_release.i, %22, %bucle_string_arc_data.exit11
  %67 = phi ptr [ %0, %bucle_string_arc_data.exit11 ], [ %25, %22 ], [ %25, %do_release.i ], [ %25, %skip_dtor.i ]
  ret ptr %67
}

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
define internal fastcc void @array_index_error(i64 noundef %0, i64 noundef %1, i64 noundef %2) unnamed_addr #19 {
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.37, ptr noundef nonnull @.str.5.23) #22
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %0) #22
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.37, ptr noundef nonnull @.str.6.24) #22
  %7 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %1) #22
  %8 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.37, ptr noundef nonnull @.str.7.25) #22
  %9 = add i64 %2, %1
  %10 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %9) #22
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #25
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #19 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.37, ptr noundef nonnull @.str.32) #22
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.37, ptr noundef %0) #22
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.43)
  tail call void @exit(i32 noundef 1) #25
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #19 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.37, ptr noundef nonnull @.str.2.34) #22
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.37, ptr noundef %0) #22
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.37, ptr noundef nonnull @.str.3.35) #22
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %1) #22
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.44)
  tail call void @exit(i32 noundef 1) #25
  unreachable
}

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #20

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #20

; Function Attrs: nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite)
declare noalias noundef ptr @calloc(i64 noundef, i64 noundef) local_unnamed_addr #21

attributes #0 = { uwtable }
attributes #1 = { nofree nounwind uwtable }
attributes #2 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable }
attributes #3 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" }
attributes #4 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" }
attributes #5 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #6 = { mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #7 = { nofree nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #8 = { mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem0: none, target_mem1: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #9 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #10 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #11 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #12 = { mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #13 = { nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #14 = { mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #15 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #16 = { nofree noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #17 = { nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #18 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #19 = { cold nofree noreturn nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #20 = { nofree nounwind }
attributes #21 = { nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" }
attributes #22 = { nounwind }
attributes #23 = { allocsize(0) }
attributes #24 = { allocsize(1) }
attributes #25 = { cold noreturn nounwind }

!llvm.dbg.cu = !{!0, !2, !4, !6}
!llvm.ident = !{!8}
!llvm.errno.tbaa = !{!9}
!llvm.module.flags = !{!13, !14, !15, !16, !17}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "languages/pascalli/runtime\\pascalli_string_rt.c", directory: ".")
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "src/compiler/backend/runtime/fragments\\bucle_string_rt.c", directory: ".")
!4 = distinct !DICompileUnit(language: DW_LANG_C11, file: !5, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!5 = !DIFile(filename: "src/compiler/backend/runtime/fragments\\bucle_arith_rt.c", directory: ".")
!6 = distinct !DICompileUnit(language: DW_LANG_C11, file: !7, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!7 = !DIFile(filename: "src/compiler/backend/runtime/fragments\\bucle_oom_rt.c", directory: ".")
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
!26 = !{!20, !20, i64 0}
