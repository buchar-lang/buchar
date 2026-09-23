; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@.str.lit.24 = private unnamed_addr constant [6 x i8] c"alpha\00", align 1
@.str.lit.106 = private unnamed_addr constant [4 x i8] c"abc\00", align 1
@kPascalStringTypeId = internal unnamed_addr global i32 0, align 4
@kPascalStringDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str, i64 24, ptr @pascal_string_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str = private unnamed_addr constant [7 x i8] c"string\00", align 1
@.str.1 = private unnamed_addr constant [14 x i8] c"string.insert\00", align 1
@kPascalEmptyStringData = internal global [1 x i8] zeroinitializer, align 1
@.str.17 = private unnamed_addr constant [14 x i8] c"string.concat\00", align 1
@.str.1.18 = private unnamed_addr constant [20 x i8] c"fixed string.insert\00", align 1
@.str.2.19 = private unnamed_addr constant [55 x i8] c"runtime error: fixed-string capacity exceeded (length=\00", align 1
@.str.3 = private unnamed_addr constant [12 x i8] c", capacity=\00", align 1
@.str.42 = private unnamed_addr constant [34 x i8] c"runtime error: out of memory in '\00", align 1
@.str.2.44 = private unnamed_addr constant [17 x i8] c"runtime error: '\00", align 1
@.str.3.45 = private unnamed_addr constant [15 x i8] c"' cannot hold \00", align 1
@.fmt.i64 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@.fmt.bool = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@.str.true = private unnamed_addr constant [5 x i8] c"true\00", align 1
@.str.false = private unnamed_addr constant [6 x i8] c"false\00", align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat
@.bucle_arc_site = private unnamed_addr constant [18 x i8] c"ARC type registry\00", align 1
@str = private unnamed_addr constant [2 x i8] c")\00", align 1
@str.53 = private unnamed_addr constant [2 x i8] c"'\00", align 1
@str.54 = private unnamed_addr constant [10 x i8] c" elements\00", align 1

define noundef i32 @main() local_unnamed_addr {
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
  %6 = alloca { i32, [33 x i8] }, align 8
  %7 = getelementptr inbounds nuw i8, ptr %6, i64 4
  %8 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 5)
  %9 = getelementptr inbounds nuw i8, ptr %8, i64 16
  %10 = load ptr, ptr %9, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(5) %10, ptr noundef nonnull align 1 dereferenceable(5) @.str.lit.24, i64 5, i1 false)
  %11 = load ptr, ptr %9, align 8, !tbaa !16
  %12 = getelementptr inbounds nuw i8, ptr %11, i64 5
  store i8 0, ptr %12, align 1, !tbaa !21
  store i64 5, ptr %8, align 8, !tbaa !22
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(6) %7, ptr noundef nonnull align 1 dereferenceable(6) @.str.lit.24, i64 6, i1 false)
  store i32 5, ptr %6, align 8, !tbaa !7
  %hdr.i = getelementptr i8, ptr %8, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 8
  %rc1.i = add i64 %rc.i, -1
  store i64 %rc1.i, ptr %hdr.i, align 8
  %13 = icmp eq i64 %rc1.i, 0
  br i1 %13, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %pascal_strings_init.exit
  %tidp.i = getelementptr i8, ptr %8, i64 -8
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
  tail call void %dtor.i(ptr nonnull %8)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @free(ptr %hdr.i)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %pascal_strings_init.exit, %skip_dtor.i
  %18 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 5)
  %19 = getelementptr inbounds nuw i8, ptr %18, i64 16
  %20 = load ptr, ptr %19, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(5) %20, ptr noundef nonnull align 1 dereferenceable(5) @.str.lit.24, i64 5, i1 false)
  %21 = load ptr, ptr %19, align 8, !tbaa !16
  %22 = getelementptr inbounds nuw i8, ptr %21, i64 5
  store i8 0, ptr %22, align 1, !tbaa !21
  store i64 5, ptr %18, align 8, !tbaa !22
  %hdr.i20 = getelementptr i8, ptr %18, i64 -16
  %rc.i21 = load i64, ptr %hdr.i20, align 8
  %23 = icmp eq i64 %rc.i21, 0
  br i1 %23, label %do_free.i25, label %bucle_arc_release.exit37

do_free.i25:                                      ; preds = %bucle_arc_release.exit
  %tidp.i26 = getelementptr i8, ptr %18, i64 -8
  %tid.i27 = load i32, ptr %tidp.i26, align 4
  %24 = add i32 %tid.i27, -1
  %25 = icmp ult i32 %24, 63
  br i1 %25, label %lookup_desc.i29, label %skip_dtor.i28

lookup_desc.i29:                                  ; preds = %do_free.i25
  %idx.i30 = zext nneg i32 %tid.i27 to i64
  %slot.i31 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i30
  %desc.i32 = load ptr, ptr %slot.i31, align 8
  %26 = icmp eq ptr %desc.i32, null
  br i1 %26, label %skip_dtor.i28, label %read_dtor.i33

read_dtor.i33:                                    ; preds = %lookup_desc.i29
  %dtorp.i34 = getelementptr inbounds nuw i8, ptr %desc.i32, i64 16
  %dtor.i35 = load ptr, ptr %dtorp.i34, align 8
  %27 = icmp eq ptr %dtor.i35, null
  br i1 %27, label %skip_dtor.i28, label %call_dtor.i36

call_dtor.i36:                                    ; preds = %read_dtor.i33
  tail call void %dtor.i35(ptr nonnull %18)
  br label %skip_dtor.i28

skip_dtor.i28:                                    ; preds = %call_dtor.i36, %read_dtor.i33, %lookup_desc.i29, %do_free.i25
  tail call void @free(ptr %hdr.i20)
  br label %bucle_arc_release.exit37

bucle_arc_release.exit37:                         ; preds = %bucle_arc_release.exit, %skip_dtor.i28
  %28 = load i32, ptr %6, align 8, !tbaa !7
  %29 = zext i32 %28 to i64
  %30 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %29)
  %putchar.i = tail call i32 @putchar(i32 10)
  %31 = load i64, ptr %18, align 8, !tbaa !22
  %32 = icmp eq i64 %31, %29
  br i1 %32, label %bucle_string_view_equal.exit, label %bucle_string_view_equal.exit.thread

bucle_string_view_equal.exit:                     ; preds = %bucle_arc_release.exit37
  %33 = load ptr, ptr %19, align 8, !tbaa !16
  %34 = call i32 @memcmp(ptr noundef nonnull readonly %7, ptr noundef readonly %33, i64 noundef %29)
  %.fr = freeze i32 %34
  %35 = icmp eq i32 %.fr, 0
  %spec.select = select i1 %35, ptr @.str.true, ptr @.str.false
  br label %bucle_string_view_equal.exit.thread

bucle_string_view_equal.exit.thread:              ; preds = %bucle_string_view_equal.exit, %bucle_arc_release.exit37
  %36 = phi ptr [ @.str.false, %bucle_arc_release.exit37 ], [ %spec.select, %bucle_string_view_equal.exit ]
  %37 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.bool, ptr nonnull %36)
  %putchar.i38 = tail call i32 @putchar(i32 10)
  %38 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 4)
  %39 = getelementptr inbounds nuw i8, ptr %38, i64 16
  %40 = load ptr, ptr %39, align 8, !tbaa !16
  store i32 1635018082, ptr %40, align 1
  %41 = load ptr, ptr %39, align 8, !tbaa !16
  %42 = getelementptr inbounds nuw i8, ptr %41, i64 4
  store i8 0, ptr %42, align 1, !tbaa !21
  store i64 4, ptr %38, align 8, !tbaa !22
  %43 = load i32, ptr %6, align 8, !tbaa !7
  %44 = icmp eq i32 %43, 4
  br i1 %44, label %bucle_string_view_equal.exit39, label %bucle_string_view_equal.exit39.thread

bucle_string_view_equal.exit39:                   ; preds = %bucle_string_view_equal.exit.thread
  %45 = load ptr, ptr %39, align 8, !tbaa !16
  %46 = call i32 @memcmp(ptr noundef nonnull readonly dereferenceable(4) %7, ptr noundef nonnull readonly dereferenceable(4) %45, i64 noundef 4)
  %.fr351 = freeze i32 %46
  %.not = icmp eq i32 %.fr351, 0
  br i1 %.not, label %47, label %bucle_string_view_equal.exit39.thread

bucle_string_view_equal.exit39.thread:            ; preds = %bucle_string_view_equal.exit.thread, %bucle_string_view_equal.exit39
  br label %47

47:                                               ; preds = %bucle_string_view_equal.exit39, %bucle_string_view_equal.exit39.thread
  %48 = phi ptr [ @.str.true, %bucle_string_view_equal.exit39.thread ], [ @.str.false, %bucle_string_view_equal.exit39 ]
  %49 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.bool, ptr nonnull %48)
  %putchar.i40 = tail call i32 @putchar(i32 10)
  %hdr.i41 = getelementptr i8, ptr %38, i64 -16
  %rc.i42 = load i64, ptr %hdr.i41, align 4
  %rc1.i43 = add i64 %rc.i42, -1
  store i64 %rc1.i43, ptr %hdr.i41, align 4
  %50 = icmp eq i64 %rc1.i43, 0
  br i1 %50, label %do_free.i44, label %bucle_arc_release.exit56

do_free.i44:                                      ; preds = %47
  %tidp.i45 = getelementptr i8, ptr %38, i64 -8
  %tid.i46 = load i32, ptr %tidp.i45, align 4
  %51 = add i32 %tid.i46, -1
  %52 = icmp ult i32 %51, 63
  br i1 %52, label %lookup_desc.i48, label %skip_dtor.i47

lookup_desc.i48:                                  ; preds = %do_free.i44
  %idx.i49 = zext nneg i32 %tid.i46 to i64
  %slot.i50 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i49
  %desc.i51 = load ptr, ptr %slot.i50, align 8
  %53 = icmp eq ptr %desc.i51, null
  br i1 %53, label %skip_dtor.i47, label %read_dtor.i52

read_dtor.i52:                                    ; preds = %lookup_desc.i48
  %dtorp.i53 = getelementptr inbounds nuw i8, ptr %desc.i51, i64 16
  %dtor.i54 = load ptr, ptr %dtorp.i53, align 8
  %54 = icmp eq ptr %dtor.i54, null
  br i1 %54, label %skip_dtor.i47, label %call_dtor.i55

call_dtor.i55:                                    ; preds = %read_dtor.i52
  tail call void %dtor.i54(ptr nonnull %38)
  br label %skip_dtor.i47

skip_dtor.i47:                                    ; preds = %call_dtor.i55, %read_dtor.i52, %lookup_desc.i48, %do_free.i44
  tail call void @free(ptr %hdr.i41)
  br label %bucle_arc_release.exit56

bucle_arc_release.exit56:                         ; preds = %47, %skip_dtor.i47
  %55 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 2)
  %56 = getelementptr inbounds nuw i8, ptr %55, i64 16
  %57 = load ptr, ptr %56, align 8, !tbaa !16
  store i16 26736, ptr %57, align 1
  %58 = load ptr, ptr %56, align 8, !tbaa !16
  %59 = getelementptr inbounds nuw i8, ptr %58, i64 2
  store i8 0, ptr %59, align 1, !tbaa !21
  store i64 2, ptr %55, align 8, !tbaa !22
  %60 = load ptr, ptr %56, align 8, !tbaa !16
  %61 = call ptr @strstr(ptr noundef nonnull dereferenceable(1) %7, ptr noundef nonnull readonly dereferenceable(1) %60) #22
  %62 = icmp eq ptr %61, null
  %63 = ptrtoint ptr %61 to i64
  %64 = ptrtoint ptr %7 to i64
  %reass.sub = sub i64 %63, %64
  %65 = add i64 %reass.sub, 1
  %66 = select i1 %62, i64 0, i64 %65
  %67 = call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %66)
  %putchar.i57 = call i32 @putchar(i32 10)
  %hdr.i58 = getelementptr i8, ptr %55, i64 -16
  %rc.i59 = load i64, ptr %hdr.i58, align 8
  %rc1.i60 = add i64 %rc.i59, -1
  store i64 %rc1.i60, ptr %hdr.i58, align 8
  %68 = icmp eq i64 %rc1.i60, 0
  br i1 %68, label %do_free.i61, label %73

do_free.i61:                                      ; preds = %bucle_arc_release.exit56
  %tidp.i62 = getelementptr i8, ptr %55, i64 -8
  %tid.i63 = load i32, ptr %tidp.i62, align 4
  %69 = add i32 %tid.i63, -1
  %70 = icmp ult i32 %69, 63
  br i1 %70, label %lookup_desc.i65, label %skip_dtor.i64

lookup_desc.i65:                                  ; preds = %do_free.i61
  %idx.i66 = zext nneg i32 %tid.i63 to i64
  %slot.i67 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i66
  %desc.i68 = load ptr, ptr %slot.i67, align 8
  %71 = icmp eq ptr %desc.i68, null
  br i1 %71, label %skip_dtor.i64, label %read_dtor.i69

read_dtor.i69:                                    ; preds = %lookup_desc.i65
  %dtorp.i70 = getelementptr inbounds nuw i8, ptr %desc.i68, i64 16
  %dtor.i71 = load ptr, ptr %dtorp.i70, align 8
  %72 = icmp eq ptr %dtor.i71, null
  br i1 %72, label %skip_dtor.i64, label %call_dtor.i72

call_dtor.i72:                                    ; preds = %read_dtor.i69
  call void %dtor.i71(ptr nonnull %55)
  br label %skip_dtor.i64

skip_dtor.i64:                                    ; preds = %call_dtor.i72, %read_dtor.i69, %lookup_desc.i65, %do_free.i61
  call void @free(ptr %hdr.i58)
  br label %73

73:                                               ; preds = %skip_dtor.i64, %bucle_arc_release.exit56
  %74 = call fastcc ptr @pascal_string_alloc(i64 noundef 2)
  %75 = getelementptr inbounds nuw i8, ptr %74, i64 16
  %76 = load ptr, ptr %75, align 8, !tbaa !16
  store i16 30765, ptr %76, align 1
  %77 = load ptr, ptr %75, align 8, !tbaa !16
  %78 = getelementptr inbounds nuw i8, ptr %77, i64 2
  store i8 0, ptr %78, align 1, !tbaa !21
  store i64 2, ptr %74, align 8, !tbaa !22
  %79 = load i32, ptr %6, align 8, !tbaa !7
  %80 = zext i32 %79 to i64
  %81 = load ptr, ptr %75, align 8, !tbaa !16
  %82 = add nuw nsw i64 %80, 3
  %83 = call ptr @malloc(i64 noundef %82) #23
  %84 = icmp eq ptr %83, null
  br i1 %84, label %85, label %bucle_string_view_concat.exit

85:                                               ; preds = %73
  call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.17) #22
  unreachable

bucle_string_view_concat.exit:                    ; preds = %73
  %86 = add nuw nsw i64 %80, 2
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %83, ptr nonnull readonly align 4 %7, i64 %80, i1 false)
  %87 = getelementptr inbounds nuw i8, ptr %83, i64 %80
  %88 = load i16, ptr %81, align 1
  store i16 %88, ptr %87, align 1
  %89 = getelementptr inbounds nuw i8, ptr %83, i64 %86
  store i8 0, ptr %89, align 1, !tbaa !21
  %90 = call fastcc ptr @pascal_string_alloc(i64 noundef %86)
  %91 = getelementptr inbounds nuw i8, ptr %90, i64 16
  %92 = load ptr, ptr %91, align 8, !tbaa !16
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(1) %92, ptr noundef nonnull readonly align 1 dereferenceable(1) %83, i64 %86, i1 false)
  %93 = load ptr, ptr %91, align 8, !tbaa !16
  %94 = getelementptr inbounds nuw i8, ptr %93, i64 %86
  store i8 0, ptr %94, align 1, !tbaa !21
  store i64 %86, ptr %90, align 8, !tbaa !22
  call void @free(ptr noundef nonnull %83)
  %hdr.i74 = getelementptr i8, ptr %90, i64 -16
  %rc.i75 = load i64, ptr %hdr.i74, align 8
  %95 = icmp eq i64 %rc.i75, 0
  br i1 %95, label %do_free.i79, label %bucle_arc_release.exit91

do_free.i79:                                      ; preds = %bucle_string_view_concat.exit
  %tidp.i80 = getelementptr i8, ptr %90, i64 -8
  %tid.i81 = load i32, ptr %tidp.i80, align 4
  %96 = add i32 %tid.i81, -1
  %97 = icmp ult i32 %96, 63
  br i1 %97, label %lookup_desc.i83, label %skip_dtor.i82

lookup_desc.i83:                                  ; preds = %do_free.i79
  %idx.i84 = zext nneg i32 %tid.i81 to i64
  %slot.i85 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i84
  %desc.i86 = load ptr, ptr %slot.i85, align 8
  %98 = icmp eq ptr %desc.i86, null
  br i1 %98, label %skip_dtor.i82, label %read_dtor.i87

read_dtor.i87:                                    ; preds = %lookup_desc.i83
  %dtorp.i88 = getelementptr inbounds nuw i8, ptr %desc.i86, i64 16
  %dtor.i89 = load ptr, ptr %dtorp.i88, align 8
  %99 = icmp eq ptr %dtor.i89, null
  br i1 %99, label %skip_dtor.i82, label %call_dtor.i90

call_dtor.i90:                                    ; preds = %read_dtor.i87
  call void %dtor.i89(ptr nonnull %90)
  br label %skip_dtor.i82

skip_dtor.i82:                                    ; preds = %call_dtor.i90, %read_dtor.i87, %lookup_desc.i83, %do_free.i79
  call void @free(ptr %hdr.i74)
  br label %bucle_arc_release.exit91

bucle_arc_release.exit91:                         ; preds = %bucle_string_view_concat.exit, %skip_dtor.i82
  %hdr.i92 = getelementptr i8, ptr %74, i64 -16
  %rc.i93 = load i64, ptr %hdr.i92, align 4
  %rc1.i94 = add i64 %rc.i93, -1
  store i64 %rc1.i94, ptr %hdr.i92, align 4
  %100 = icmp eq i64 %rc1.i94, 0
  br i1 %100, label %do_free.i95, label %bucle_arc_release.exit107

do_free.i95:                                      ; preds = %bucle_arc_release.exit91
  %tidp.i96 = getelementptr i8, ptr %74, i64 -8
  %tid.i97 = load i32, ptr %tidp.i96, align 4
  %101 = add i32 %tid.i97, -1
  %102 = icmp ult i32 %101, 63
  br i1 %102, label %lookup_desc.i99, label %skip_dtor.i98

lookup_desc.i99:                                  ; preds = %do_free.i95
  %idx.i100 = zext nneg i32 %tid.i97 to i64
  %slot.i101 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i100
  %desc.i102 = load ptr, ptr %slot.i101, align 8
  %103 = icmp eq ptr %desc.i102, null
  br i1 %103, label %skip_dtor.i98, label %read_dtor.i103

read_dtor.i103:                                   ; preds = %lookup_desc.i99
  %dtorp.i104 = getelementptr inbounds nuw i8, ptr %desc.i102, i64 16
  %dtor.i105 = load ptr, ptr %dtorp.i104, align 8
  %104 = icmp eq ptr %dtor.i105, null
  br i1 %104, label %skip_dtor.i98, label %call_dtor.i106

call_dtor.i106:                                   ; preds = %read_dtor.i103
  call void %dtor.i105(ptr nonnull %74)
  br label %skip_dtor.i98

skip_dtor.i98:                                    ; preds = %call_dtor.i106, %read_dtor.i103, %lookup_desc.i99, %do_free.i95
  call void @free(ptr %hdr.i92)
  br label %bucle_arc_release.exit107

bucle_arc_release.exit107:                        ; preds = %bucle_arc_release.exit91, %skip_dtor.i98
  %105 = load ptr, ptr %91, align 8, !tbaa !16
  %106 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef %105) #22
  %putchar.i108 = call i32 @putchar(i32 10)
  %107 = load i32, ptr %6, align 8, !tbaa !7
  %108 = zext i32 %107 to i64
  %109 = icmp ne i32 %107, 0
  %110 = zext i1 %109 to i64
  %111 = sub nsw i64 %108, %110
  %112 = call i64 @llvm.umin.i64(i64 %111, i64 3)
  %113 = getelementptr inbounds nuw i8, ptr %7, i64 %110
  %114 = call fastcc ptr @pascal_string_alloc(i64 noundef %112)
  %115 = getelementptr inbounds nuw i8, ptr %114, i64 16
  %116 = load ptr, ptr %115, align 8, !tbaa !16
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %116, ptr nonnull readonly align 1 %113, i64 %112, i1 false)
  %117 = load ptr, ptr %115, align 8, !tbaa !16
  %118 = getelementptr inbounds nuw i8, ptr %117, i64 %112
  store i8 0, ptr %118, align 1, !tbaa !21
  store i64 %112, ptr %114, align 8, !tbaa !22
  %hdr.i109 = getelementptr i8, ptr %114, i64 -16
  %rc.i110 = load i64, ptr %hdr.i109, align 8
  %119 = icmp eq i64 %rc.i110, 0
  br i1 %119, label %do_free.i114, label %bucle_arc_release.exit126

do_free.i114:                                     ; preds = %bucle_arc_release.exit107
  %tidp.i115 = getelementptr i8, ptr %114, i64 -8
  %tid.i116 = load i32, ptr %tidp.i115, align 4
  %120 = add i32 %tid.i116, -1
  %121 = icmp ult i32 %120, 63
  br i1 %121, label %lookup_desc.i118, label %skip_dtor.i117

lookup_desc.i118:                                 ; preds = %do_free.i114
  %idx.i119 = zext nneg i32 %tid.i116 to i64
  %slot.i120 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i119
  %desc.i121 = load ptr, ptr %slot.i120, align 8
  %122 = icmp eq ptr %desc.i121, null
  br i1 %122, label %skip_dtor.i117, label %read_dtor.i122

read_dtor.i122:                                   ; preds = %lookup_desc.i118
  %dtorp.i123 = getelementptr inbounds nuw i8, ptr %desc.i121, i64 16
  %dtor.i124 = load ptr, ptr %dtorp.i123, align 8
  %123 = icmp eq ptr %dtor.i124, null
  br i1 %123, label %skip_dtor.i117, label %call_dtor.i125

call_dtor.i125:                                   ; preds = %read_dtor.i122
  call void %dtor.i124(ptr nonnull %114)
  br label %skip_dtor.i117

skip_dtor.i117:                                   ; preds = %call_dtor.i125, %read_dtor.i122, %lookup_desc.i118, %do_free.i114
  call void @free(ptr %hdr.i109)
  br label %bucle_arc_release.exit126

bucle_arc_release.exit126:                        ; preds = %bucle_arc_release.exit107, %skip_dtor.i117
  %124 = load ptr, ptr %115, align 8, !tbaa !16
  %125 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef %124) #22
  %putchar.i127 = call i32 @putchar(i32 10)
  %126 = call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %127 = getelementptr inbounds nuw i8, ptr %126, i64 16
  %128 = load ptr, ptr %127, align 8, !tbaa !16
  store i8 33, ptr %128, align 1
  %129 = load ptr, ptr %127, align 8, !tbaa !16
  %130 = getelementptr inbounds nuw i8, ptr %129, i64 1
  store i8 0, ptr %130, align 1, !tbaa !21
  store i64 1, ptr %126, align 8, !tbaa !22
  %131 = load i32, ptr %6, align 8, !tbaa !7
  %132 = zext i32 %131 to i64
  %133 = add nuw nsw i64 %132, 1
  %134 = icmp ugt i32 %131, 31
  br i1 %134, label %135, label %bucle_fixed_string_insert.exit

135:                                              ; preds = %bucle_arc_release.exit126
  call fastcc void @bucle_fixed_string_capacity_error(i64 noundef %133, i64 noundef 32)
  unreachable

bucle_fixed_string_insert.exit:                   ; preds = %bucle_arc_release.exit126
  %136 = load ptr, ptr %127, align 8, !tbaa !16
  %137 = call i64 @llvm.umin.i64(i64 %133, i64 3)
  %138 = load i8, ptr %136, align 1
  %139 = getelementptr i8, ptr %7, i64 %137
  %140 = getelementptr i8, ptr %139, i64 -1
  %141 = add nuw nsw i64 %132, 2
  %142 = sub nsw i64 %141, %137
  call void @llvm.memmove.p0.p0.i64(ptr nonnull align 1 %139, ptr align 1 %140, i64 %142, i1 false)
  store i8 %138, ptr %140, align 1
  %143 = trunc nuw nsw i64 %133 to i32
  store i32 %143, ptr %6, align 8, !tbaa !7
  %hdr.i128 = getelementptr i8, ptr %126, i64 -16
  %rc.i129 = load i64, ptr %hdr.i128, align 8
  %rc1.i130 = add i64 %rc.i129, -1
  store i64 %rc1.i130, ptr %hdr.i128, align 8
  %144 = icmp eq i64 %rc1.i130, 0
  br i1 %144, label %do_free.i131, label %149

do_free.i131:                                     ; preds = %bucle_fixed_string_insert.exit
  %tidp.i132 = getelementptr i8, ptr %126, i64 -8
  %tid.i133 = load i32, ptr %tidp.i132, align 4
  %145 = add i32 %tid.i133, -1
  %146 = icmp ult i32 %145, 63
  br i1 %146, label %lookup_desc.i135, label %skip_dtor.i134

lookup_desc.i135:                                 ; preds = %do_free.i131
  %idx.i136 = zext nneg i32 %tid.i133 to i64
  %slot.i137 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i136
  %desc.i138 = load ptr, ptr %slot.i137, align 8
  %147 = icmp eq ptr %desc.i138, null
  br i1 %147, label %skip_dtor.i134, label %read_dtor.i139

read_dtor.i139:                                   ; preds = %lookup_desc.i135
  %dtorp.i140 = getelementptr inbounds nuw i8, ptr %desc.i138, i64 16
  %dtor.i141 = load ptr, ptr %dtorp.i140, align 8
  %148 = icmp eq ptr %dtor.i141, null
  br i1 %148, label %skip_dtor.i134, label %call_dtor.i142

call_dtor.i142:                                   ; preds = %read_dtor.i139
  call void %dtor.i141(ptr nonnull %126)
  br label %skip_dtor.i134

skip_dtor.i134:                                   ; preds = %call_dtor.i142, %read_dtor.i139, %lookup_desc.i135, %do_free.i131
  call void @free(ptr %hdr.i128)
  br label %149

149:                                              ; preds = %skip_dtor.i134, %bucle_fixed_string_insert.exit
  %150 = call fastcc ptr @pascal_string_alloc(i64 noundef 0)
  %151 = getelementptr inbounds nuw i8, ptr %150, i64 16
  %152 = load ptr, ptr %151, align 8, !tbaa !16
  store i8 0, ptr %152, align 1, !tbaa !21
  store i64 0, ptr %150, align 8, !tbaa !22
  %153 = load i32, ptr %6, align 8, !tbaa !7
  %154 = zext i32 %153 to i64
  %155 = add nuw nsw i64 %154, 1
  %156 = call ptr @malloc(i64 noundef %155) #23
  %157 = icmp eq ptr %156, null
  br i1 %157, label %158, label %bucle_string_view_concat.exit144

158:                                              ; preds = %149
  call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.17) #22
  unreachable

bucle_string_view_concat.exit144:                 ; preds = %149
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %156, ptr nonnull readonly align 4 %7, i64 %154, i1 false)
  %159 = getelementptr inbounds nuw i8, ptr %156, i64 %154
  store i8 0, ptr %159, align 1, !tbaa !21
  %160 = call fastcc ptr @pascal_string_alloc(i64 noundef %154)
  %161 = getelementptr inbounds nuw i8, ptr %160, i64 16
  %162 = load ptr, ptr %161, align 8, !tbaa !16
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %162, ptr nonnull readonly align 1 %156, i64 %154, i1 false)
  %163 = load ptr, ptr %161, align 8, !tbaa !16
  %164 = getelementptr inbounds nuw i8, ptr %163, i64 %154
  store i8 0, ptr %164, align 1, !tbaa !21
  store i64 %154, ptr %160, align 8, !tbaa !22
  call void @free(ptr noundef nonnull %156)
  %165 = load ptr, ptr %161, align 8, !tbaa !16
  %166 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef %165) #22
  %putchar.i145 = call i32 @putchar(i32 10)
  %hdr.i146 = getelementptr i8, ptr %160, i64 -16
  %rc.i147 = load i64, ptr %hdr.i146, align 8
  %rc1.i148 = add i64 %rc.i147, -1
  store i64 %rc1.i148, ptr %hdr.i146, align 8
  %167 = icmp eq i64 %rc1.i148, 0
  br i1 %167, label %do_free.i149, label %bucle_arc_release.exit161

do_free.i149:                                     ; preds = %bucle_string_view_concat.exit144
  %tidp.i150 = getelementptr i8, ptr %160, i64 -8
  %tid.i151 = load i32, ptr %tidp.i150, align 4
  %168 = add i32 %tid.i151, -1
  %169 = icmp ult i32 %168, 63
  br i1 %169, label %lookup_desc.i153, label %skip_dtor.i152

lookup_desc.i153:                                 ; preds = %do_free.i149
  %idx.i154 = zext nneg i32 %tid.i151 to i64
  %slot.i155 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i154
  %desc.i156 = load ptr, ptr %slot.i155, align 8
  %170 = icmp eq ptr %desc.i156, null
  br i1 %170, label %skip_dtor.i152, label %read_dtor.i157

read_dtor.i157:                                   ; preds = %lookup_desc.i153
  %dtorp.i158 = getelementptr inbounds nuw i8, ptr %desc.i156, i64 16
  %dtor.i159 = load ptr, ptr %dtorp.i158, align 8
  %171 = icmp eq ptr %dtor.i159, null
  br i1 %171, label %skip_dtor.i152, label %call_dtor.i160

call_dtor.i160:                                   ; preds = %read_dtor.i157
  call void %dtor.i159(ptr nonnull %160)
  br label %skip_dtor.i152

skip_dtor.i152:                                   ; preds = %call_dtor.i160, %read_dtor.i157, %lookup_desc.i153, %do_free.i149
  call void @free(ptr %hdr.i146)
  br label %bucle_arc_release.exit161

bucle_arc_release.exit161:                        ; preds = %bucle_string_view_concat.exit144, %skip_dtor.i152
  %hdr.i162 = getelementptr i8, ptr %150, i64 -16
  %rc.i163 = load i64, ptr %hdr.i162, align 4
  %rc1.i164 = add i64 %rc.i163, -1
  store i64 %rc1.i164, ptr %hdr.i162, align 4
  %172 = icmp eq i64 %rc1.i164, 0
  br i1 %172, label %do_free.i165, label %bucle_arc_release.exit177

do_free.i165:                                     ; preds = %bucle_arc_release.exit161
  %tidp.i166 = getelementptr i8, ptr %150, i64 -8
  %tid.i167 = load i32, ptr %tidp.i166, align 4
  %173 = add i32 %tid.i167, -1
  %174 = icmp ult i32 %173, 63
  br i1 %174, label %lookup_desc.i169, label %skip_dtor.i168

lookup_desc.i169:                                 ; preds = %do_free.i165
  %idx.i170 = zext nneg i32 %tid.i167 to i64
  %slot.i171 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i170
  %desc.i172 = load ptr, ptr %slot.i171, align 8
  %175 = icmp eq ptr %desc.i172, null
  br i1 %175, label %skip_dtor.i168, label %read_dtor.i173

read_dtor.i173:                                   ; preds = %lookup_desc.i169
  %dtorp.i174 = getelementptr inbounds nuw i8, ptr %desc.i172, i64 16
  %dtor.i175 = load ptr, ptr %dtorp.i174, align 8
  %176 = icmp eq ptr %dtor.i175, null
  br i1 %176, label %skip_dtor.i168, label %call_dtor.i176

call_dtor.i176:                                   ; preds = %read_dtor.i173
  call void %dtor.i175(ptr nonnull %150)
  br label %skip_dtor.i168

skip_dtor.i168:                                   ; preds = %call_dtor.i176, %read_dtor.i173, %lookup_desc.i169, %do_free.i165
  call void @free(ptr %hdr.i162)
  br label %bucle_arc_release.exit177

bucle_arc_release.exit177:                        ; preds = %bucle_arc_release.exit161, %skip_dtor.i168
  %177 = load i32, ptr %6, align 8, !tbaa !7
  %178 = icmp ult i32 %177, 2
  br i1 %178, label %188, label %179

179:                                              ; preds = %bucle_arc_release.exit177
  %180 = zext i32 %177 to i64
  %181 = add nsw i64 %180, -1
  %182 = call i64 @llvm.umin.i64(i64 %181, i64 2)
  %183 = getelementptr inbounds nuw i8, ptr %6, i64 5
  %184 = getelementptr inbounds nuw i8, ptr %183, i64 %182
  %185 = sub nuw nsw i64 %180, %182
  call void @llvm.memmove.p0.p0.i64(ptr nonnull align 1 %183, ptr nonnull align 1 %184, i64 %185, i1 false)
  %186 = trunc nuw nsw i64 %182 to i32
  %187 = sub nuw i32 %177, %186
  store i32 %187, ptr %6, align 8, !tbaa !7
  br label %188

188:                                              ; preds = %179, %bucle_arc_release.exit177
  %189 = call fastcc ptr @pascal_string_alloc(i64 noundef 0)
  %190 = getelementptr inbounds nuw i8, ptr %189, i64 16
  %191 = load ptr, ptr %190, align 8, !tbaa !16
  store i8 0, ptr %191, align 1, !tbaa !21
  store i64 0, ptr %189, align 8, !tbaa !22
  %192 = load i32, ptr %6, align 8, !tbaa !7
  %193 = zext i32 %192 to i64
  %194 = add nuw nsw i64 %193, 1
  %195 = call ptr @malloc(i64 noundef %194) #23
  %196 = icmp eq ptr %195, null
  br i1 %196, label %197, label %bucle_string_view_concat.exit178

197:                                              ; preds = %188
  call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.17) #22
  unreachable

bucle_string_view_concat.exit178:                 ; preds = %188
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %195, ptr nonnull readonly align 4 %7, i64 %193, i1 false)
  %198 = getelementptr inbounds nuw i8, ptr %195, i64 %193
  store i8 0, ptr %198, align 1, !tbaa !21
  %199 = call fastcc ptr @pascal_string_alloc(i64 noundef %193)
  %200 = getelementptr inbounds nuw i8, ptr %199, i64 16
  %201 = load ptr, ptr %200, align 8, !tbaa !16
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %201, ptr nonnull readonly align 1 %195, i64 %193, i1 false)
  %202 = load ptr, ptr %200, align 8, !tbaa !16
  %203 = getelementptr inbounds nuw i8, ptr %202, i64 %193
  store i8 0, ptr %203, align 1, !tbaa !21
  store i64 %193, ptr %199, align 8, !tbaa !22
  call void @free(ptr noundef nonnull %195)
  %204 = load ptr, ptr %200, align 8, !tbaa !16
  %205 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef %204) #22
  %putchar.i179 = call i32 @putchar(i32 10)
  %hdr.i180 = getelementptr i8, ptr %199, i64 -16
  %rc.i181 = load i64, ptr %hdr.i180, align 8
  %rc1.i182 = add i64 %rc.i181, -1
  store i64 %rc1.i182, ptr %hdr.i180, align 8
  %206 = icmp eq i64 %rc1.i182, 0
  br i1 %206, label %do_free.i183, label %bucle_arc_release.exit195

do_free.i183:                                     ; preds = %bucle_string_view_concat.exit178
  %tidp.i184 = getelementptr i8, ptr %199, i64 -8
  %tid.i185 = load i32, ptr %tidp.i184, align 4
  %207 = add i32 %tid.i185, -1
  %208 = icmp ult i32 %207, 63
  br i1 %208, label %lookup_desc.i187, label %skip_dtor.i186

lookup_desc.i187:                                 ; preds = %do_free.i183
  %idx.i188 = zext nneg i32 %tid.i185 to i64
  %slot.i189 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i188
  %desc.i190 = load ptr, ptr %slot.i189, align 8
  %209 = icmp eq ptr %desc.i190, null
  br i1 %209, label %skip_dtor.i186, label %read_dtor.i191

read_dtor.i191:                                   ; preds = %lookup_desc.i187
  %dtorp.i192 = getelementptr inbounds nuw i8, ptr %desc.i190, i64 16
  %dtor.i193 = load ptr, ptr %dtorp.i192, align 8
  %210 = icmp eq ptr %dtor.i193, null
  br i1 %210, label %skip_dtor.i186, label %call_dtor.i194

call_dtor.i194:                                   ; preds = %read_dtor.i191
  call void %dtor.i193(ptr nonnull %199)
  br label %skip_dtor.i186

skip_dtor.i186:                                   ; preds = %call_dtor.i194, %read_dtor.i191, %lookup_desc.i187, %do_free.i183
  call void @free(ptr %hdr.i180)
  br label %bucle_arc_release.exit195

bucle_arc_release.exit195:                        ; preds = %bucle_string_view_concat.exit178, %skip_dtor.i186
  %hdr.i196 = getelementptr i8, ptr %189, i64 -16
  %rc.i197 = load i64, ptr %hdr.i196, align 4
  %rc1.i198 = add i64 %rc.i197, -1
  store i64 %rc1.i198, ptr %hdr.i196, align 4
  %211 = icmp eq i64 %rc1.i198, 0
  br i1 %211, label %do_free.i199, label %bucle_arc_release.exit211

do_free.i199:                                     ; preds = %bucle_arc_release.exit195
  %tidp.i200 = getelementptr i8, ptr %189, i64 -8
  %tid.i201 = load i32, ptr %tidp.i200, align 4
  %212 = add i32 %tid.i201, -1
  %213 = icmp ult i32 %212, 63
  br i1 %213, label %lookup_desc.i203, label %skip_dtor.i202

lookup_desc.i203:                                 ; preds = %do_free.i199
  %idx.i204 = zext nneg i32 %tid.i201 to i64
  %slot.i205 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i204
  %desc.i206 = load ptr, ptr %slot.i205, align 8
  %214 = icmp eq ptr %desc.i206, null
  br i1 %214, label %skip_dtor.i202, label %read_dtor.i207

read_dtor.i207:                                   ; preds = %lookup_desc.i203
  %dtorp.i208 = getelementptr inbounds nuw i8, ptr %desc.i206, i64 16
  %dtor.i209 = load ptr, ptr %dtorp.i208, align 8
  %215 = icmp eq ptr %dtor.i209, null
  br i1 %215, label %skip_dtor.i202, label %call_dtor.i210

call_dtor.i210:                                   ; preds = %read_dtor.i207
  call void %dtor.i209(ptr nonnull %189)
  br label %skip_dtor.i202

skip_dtor.i202:                                   ; preds = %call_dtor.i210, %read_dtor.i207, %lookup_desc.i203, %do_free.i199
  call void @free(ptr %hdr.i196)
  br label %bucle_arc_release.exit211

bucle_arc_release.exit211:                        ; preds = %bucle_arc_release.exit195, %skip_dtor.i202
  %216 = call fastcc ptr @pascal_string_alloc(i64 noundef 3)
  %217 = getelementptr inbounds nuw i8, ptr %216, i64 16
  %218 = load ptr, ptr %217, align 8, !tbaa !16
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(3) %218, ptr noundef nonnull align 1 dereferenceable(3) @.str.lit.106, i64 3, i1 false)
  %219 = load ptr, ptr %217, align 8, !tbaa !16
  %220 = getelementptr inbounds nuw i8, ptr %219, i64 3
  store i8 0, ptr %220, align 1, !tbaa !21
  store i64 3, ptr %216, align 8, !tbaa !22
  %hdr.i212 = getelementptr i8, ptr %216, i64 -16
  %rc.i213 = load i64, ptr %hdr.i212, align 8
  %221 = icmp eq i64 %rc.i213, 0
  br i1 %221, label %do_free.i217, label %bucle_arc_release.exit229

do_free.i217:                                     ; preds = %bucle_arc_release.exit211
  %tidp.i218 = getelementptr i8, ptr %216, i64 -8
  %tid.i219 = load i32, ptr %tidp.i218, align 4
  %222 = add i32 %tid.i219, -1
  %223 = icmp ult i32 %222, 63
  br i1 %223, label %lookup_desc.i221, label %skip_dtor.i220

lookup_desc.i221:                                 ; preds = %do_free.i217
  %idx.i222 = zext nneg i32 %tid.i219 to i64
  %slot.i223 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i222
  %desc.i224 = load ptr, ptr %slot.i223, align 8
  %224 = icmp eq ptr %desc.i224, null
  br i1 %224, label %skip_dtor.i220, label %read_dtor.i225

read_dtor.i225:                                   ; preds = %lookup_desc.i221
  %dtorp.i226 = getelementptr inbounds nuw i8, ptr %desc.i224, i64 16
  %dtor.i227 = load ptr, ptr %dtorp.i226, align 8
  %225 = icmp eq ptr %dtor.i227, null
  br i1 %225, label %skip_dtor.i220, label %call_dtor.i228

call_dtor.i228:                                   ; preds = %read_dtor.i225
  call void %dtor.i227(ptr nonnull %216)
  br label %skip_dtor.i220

skip_dtor.i220:                                   ; preds = %call_dtor.i228, %read_dtor.i225, %lookup_desc.i221, %do_free.i217
  call void @free(ptr %hdr.i212)
  br label %bucle_arc_release.exit229

bucle_arc_release.exit229:                        ; preds = %bucle_arc_release.exit211, %skip_dtor.i220
  %226 = call ptr @pascal_string_ensure(ptr nonnull %216)
  %227 = load i32, ptr %6, align 8, !tbaa !7
  %228 = zext i32 %227 to i64
  %229 = call fastcc ptr @pascal_string_alloc(i64 noundef %228)
  %230 = getelementptr inbounds nuw i8, ptr %229, i64 16
  %231 = load ptr, ptr %230, align 8, !tbaa !16
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %231, ptr nonnull readonly align 4 %7, i64 %228, i1 false)
  %232 = load ptr, ptr %230, align 8, !tbaa !16
  %233 = getelementptr inbounds nuw i8, ptr %232, i64 %228
  store i8 0, ptr %233, align 1, !tbaa !21
  store i64 %228, ptr %229, align 8, !tbaa !22
  %234 = icmp eq i32 %227, 0
  br i1 %234, label %pascal_string_insert.exit, label %235

235:                                              ; preds = %bucle_arc_release.exit229
  %236 = load i64, ptr %226, align 8, !tbaa !22
  %237 = add i64 %236, %228
  %238 = call i64 @llvm.smin.i64(i64 %236, i64 1)
  %239 = getelementptr inbounds nuw i8, ptr %226, i64 8
  %240 = load i64, ptr %239, align 8, !tbaa !23
  %241 = icmp slt i64 %237, %240
  br i1 %241, label %242, label %245

242:                                              ; preds = %235
  %243 = getelementptr inbounds nuw i8, ptr %226, i64 16
  %244 = load ptr, ptr %243, align 8, !tbaa !16
  br label %257

245:                                              ; preds = %235
  %246 = add i64 %237, 16
  %247 = getelementptr inbounds nuw i8, ptr %226, i64 16
  %248 = icmp slt i64 %246, 0
  br i1 %248, label %249, label %250

249:                                              ; preds = %245
  call void @bucle_rt_extent_error(ptr noundef nonnull @.str.1, i64 noundef %246) #22
  unreachable

250:                                              ; preds = %245
  %251 = load ptr, ptr %247, align 8, !tbaa !16
  %252 = call i64 @llvm.umax.i64(i64 %246, i64 1)
  %253 = call ptr @realloc(ptr noundef %251, i64 noundef %252) #24
  %254 = icmp eq ptr %253, null
  br i1 %254, label %255, label %256

255:                                              ; preds = %250
  call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.1) #22
  unreachable

256:                                              ; preds = %250
  store ptr %253, ptr %247, align 8, !tbaa !16
  store i64 %246, ptr %239, align 8, !tbaa !23
  br label %257

257:                                              ; preds = %256, %242
  %258 = phi ptr [ %244, %242 ], [ %253, %256 ]
  %259 = getelementptr inbounds nuw i8, ptr %226, i64 16
  %260 = getelementptr inbounds i8, ptr %258, i64 %238
  %261 = getelementptr inbounds nuw i8, ptr %260, i64 %228
  %262 = sub i64 %236, %238
  call void @llvm.memmove.p0.p0.i64(ptr nonnull align 1 %261, ptr align 1 %260, i64 %262, i1 false)
  %263 = load ptr, ptr %259, align 8, !tbaa !16
  %264 = getelementptr inbounds i8, ptr %263, i64 %238
  %265 = load ptr, ptr %230, align 8, !tbaa !16
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %264, ptr align 1 %265, i64 %228, i1 false)
  %266 = load ptr, ptr %259, align 8, !tbaa !16
  %267 = getelementptr inbounds i8, ptr %266, i64 %237
  store i8 0, ptr %267, align 1, !tbaa !21
  store i64 %237, ptr %226, align 8, !tbaa !22
  br label %pascal_string_insert.exit

pascal_string_insert.exit:                        ; preds = %bucle_arc_release.exit229, %257
  %hdr.i230 = getelementptr i8, ptr %229, i64 -16
  %rc.i231 = load i64, ptr %hdr.i230, align 4
  %rc1.i232 = add i64 %rc.i231, -1
  store i64 %rc1.i232, ptr %hdr.i230, align 4
  %268 = icmp eq i64 %rc1.i232, 0
  br i1 %268, label %do_free.i233, label %bucle_arc_release.exit245

do_free.i233:                                     ; preds = %pascal_string_insert.exit
  %tidp.i234 = getelementptr i8, ptr %229, i64 -8
  %tid.i235 = load i32, ptr %tidp.i234, align 4
  %269 = add i32 %tid.i235, -1
  %270 = icmp ult i32 %269, 63
  br i1 %270, label %lookup_desc.i237, label %skip_dtor.i236

lookup_desc.i237:                                 ; preds = %do_free.i233
  %idx.i238 = zext nneg i32 %tid.i235 to i64
  %slot.i239 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i238
  %desc.i240 = load ptr, ptr %slot.i239, align 8
  %271 = icmp eq ptr %desc.i240, null
  br i1 %271, label %skip_dtor.i236, label %read_dtor.i241

read_dtor.i241:                                   ; preds = %lookup_desc.i237
  %dtorp.i242 = getelementptr inbounds nuw i8, ptr %desc.i240, i64 16
  %dtor.i243 = load ptr, ptr %dtorp.i242, align 8
  %272 = icmp eq ptr %dtor.i243, null
  br i1 %272, label %skip_dtor.i236, label %call_dtor.i244

call_dtor.i244:                                   ; preds = %read_dtor.i241
  call void %dtor.i243(ptr nonnull %229)
  br label %skip_dtor.i236

skip_dtor.i236:                                   ; preds = %call_dtor.i244, %read_dtor.i241, %lookup_desc.i237, %do_free.i233
  call void @free(ptr %hdr.i230)
  br label %bucle_arc_release.exit245

bucle_arc_release.exit245:                        ; preds = %pascal_string_insert.exit, %skip_dtor.i236
  %273 = getelementptr inbounds nuw i8, ptr %226, i64 16
  %274 = load ptr, ptr %273, align 8, !tbaa !16
  %275 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef %274) #22
  %putchar.i246 = call i32 @putchar(i32 10)
  %276 = load i64, ptr %226, align 8, !tbaa !22
  %277 = icmp slt i64 %276, 2
  br i1 %277, label %pascal_string_delete.exit, label %278

278:                                              ; preds = %bucle_arc_release.exit245
  %279 = add nsw i64 %276, -1
  %280 = call i64 @llvm.umin.i64(i64 %279, i64 4)
  %281 = sub nsw i64 %276, %280
  %282 = load ptr, ptr %273, align 8, !tbaa !16
  %283 = getelementptr inbounds nuw i8, ptr %282, i64 1
  %284 = getelementptr inbounds nuw i8, ptr %283, i64 %280
  %285 = sub nsw i64 %279, %280
  call void @llvm.memmove.p0.p0.i64(ptr nonnull align 1 %283, ptr nonnull align 1 %284, i64 %285, i1 false)
  %286 = load ptr, ptr %273, align 8, !tbaa !16
  %287 = getelementptr inbounds i8, ptr %286, i64 %281
  store i8 0, ptr %287, align 1, !tbaa !21
  store i64 %281, ptr %226, align 8, !tbaa !22
  br label %pascal_string_delete.exit

pascal_string_delete.exit:                        ; preds = %bucle_arc_release.exit245, %278
  %288 = load ptr, ptr %273, align 8, !tbaa !16
  %289 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef %288) #22
  %putchar.i247 = call i32 @putchar(i32 10)
  %290 = call fastcc ptr @pascal_string_alloc(i64 noundef 2)
  %291 = getelementptr inbounds nuw i8, ptr %290, i64 16
  %292 = load ptr, ptr %291, align 8, !tbaa !16
  store i16 25185, ptr %292, align 1
  %293 = load ptr, ptr %291, align 8, !tbaa !16
  %294 = getelementptr inbounds nuw i8, ptr %293, i64 2
  store i8 0, ptr %294, align 1, !tbaa !21
  store i64 2, ptr %290, align 8, !tbaa !22
  %hdr.i248 = getelementptr i8, ptr %290, i64 -16
  %rc.i249 = load i64, ptr %hdr.i248, align 8
  %295 = icmp eq i64 %rc.i249, 0
  br i1 %295, label %do_free.i253, label %bucle_arc_release.exit265

do_free.i253:                                     ; preds = %pascal_string_delete.exit
  %tidp.i254 = getelementptr i8, ptr %290, i64 -8
  %tid.i255 = load i32, ptr %tidp.i254, align 4
  %296 = add i32 %tid.i255, -1
  %297 = icmp ult i32 %296, 63
  br i1 %297, label %lookup_desc.i257, label %skip_dtor.i256

lookup_desc.i257:                                 ; preds = %do_free.i253
  %idx.i258 = zext nneg i32 %tid.i255 to i64
  %slot.i259 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i258
  %desc.i260 = load ptr, ptr %slot.i259, align 8
  %298 = icmp eq ptr %desc.i260, null
  br i1 %298, label %skip_dtor.i256, label %read_dtor.i261

read_dtor.i261:                                   ; preds = %lookup_desc.i257
  %dtorp.i262 = getelementptr inbounds nuw i8, ptr %desc.i260, i64 16
  %dtor.i263 = load ptr, ptr %dtorp.i262, align 8
  %299 = icmp eq ptr %dtor.i263, null
  br i1 %299, label %skip_dtor.i256, label %call_dtor.i264

call_dtor.i264:                                   ; preds = %read_dtor.i261
  call void %dtor.i263(ptr nonnull %290)
  br label %skip_dtor.i256

skip_dtor.i256:                                   ; preds = %call_dtor.i264, %read_dtor.i261, %lookup_desc.i257, %do_free.i253
  call void @free(ptr %hdr.i248)
  br label %bucle_arc_release.exit265

bucle_arc_release.exit265:                        ; preds = %pascal_string_delete.exit, %skip_dtor.i256
  %300 = call ptr @pascal_string_ensure(ptr nonnull %290)
  %301 = load i64, ptr %290, align 8, !tbaa !22
  %302 = icmp eq i64 %301, 0
  br i1 %302, label %pascal_string_insert.exit266, label %303

303:                                              ; preds = %bucle_arc_release.exit265
  %304 = load i64, ptr %300, align 8, !tbaa !22
  %305 = add i64 %304, %301
  %306 = call i64 @llvm.smin.i64(i64 %304, i64 1)
  %307 = getelementptr inbounds nuw i8, ptr %300, i64 8
  %308 = load i64, ptr %307, align 8, !tbaa !23
  %309 = icmp slt i64 %305, %308
  br i1 %309, label %310, label %313

310:                                              ; preds = %303
  %311 = getelementptr inbounds nuw i8, ptr %300, i64 16
  %312 = load ptr, ptr %311, align 8, !tbaa !16
  br label %325

313:                                              ; preds = %303
  %314 = add i64 %305, 16
  %315 = getelementptr inbounds nuw i8, ptr %300, i64 16
  %316 = icmp slt i64 %314, 0
  br i1 %316, label %317, label %318

317:                                              ; preds = %313
  call void @bucle_rt_extent_error(ptr noundef nonnull @.str.1, i64 noundef %314) #22
  unreachable

318:                                              ; preds = %313
  %319 = load ptr, ptr %315, align 8, !tbaa !16
  %320 = call i64 @llvm.umax.i64(i64 %314, i64 1)
  %321 = call ptr @realloc(ptr noundef %319, i64 noundef %320) #24
  %322 = icmp eq ptr %321, null
  br i1 %322, label %323, label %324

323:                                              ; preds = %318
  call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.1) #22
  unreachable

324:                                              ; preds = %318
  store ptr %321, ptr %315, align 8, !tbaa !16
  store i64 %314, ptr %307, align 8, !tbaa !23
  br label %325

325:                                              ; preds = %324, %310
  %326 = phi ptr [ %312, %310 ], [ %321, %324 ]
  %327 = getelementptr inbounds nuw i8, ptr %300, i64 16
  %328 = getelementptr inbounds i8, ptr %326, i64 %306
  %329 = getelementptr inbounds i8, ptr %328, i64 %301
  %330 = sub i64 %304, %306
  call void @llvm.memmove.p0.p0.i64(ptr nonnull align 1 %329, ptr align 1 %328, i64 %330, i1 false)
  %331 = load ptr, ptr %327, align 8, !tbaa !16
  %332 = getelementptr inbounds i8, ptr %331, i64 %306
  %333 = load ptr, ptr %291, align 8, !tbaa !16
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %332, ptr align 1 %333, i64 %301, i1 false)
  %334 = load ptr, ptr %327, align 8, !tbaa !16
  %335 = getelementptr inbounds i8, ptr %334, i64 %305
  store i8 0, ptr %335, align 1, !tbaa !21
  store i64 %305, ptr %300, align 8, !tbaa !22
  br label %pascal_string_insert.exit266

pascal_string_insert.exit266:                     ; preds = %bucle_arc_release.exit265, %325
  %336 = getelementptr inbounds nuw i8, ptr %300, i64 16
  %337 = load ptr, ptr %336, align 8, !tbaa !16
  %338 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef %337) #22
  %putchar.i267 = call i32 @putchar(i32 10)
  %rc.i269 = load i64, ptr %hdr.i20, align 4
  %rc1.i270 = add i64 %rc.i269, -1
  store i64 %rc1.i270, ptr %hdr.i20, align 4
  %339 = icmp eq i64 %rc1.i270, 0
  br i1 %339, label %do_free.i271, label %bucle_arc_release.exit283

do_free.i271:                                     ; preds = %pascal_string_insert.exit266
  %tidp.i272 = getelementptr i8, ptr %18, i64 -8
  %tid.i273 = load i32, ptr %tidp.i272, align 4
  %340 = add i32 %tid.i273, -1
  %341 = icmp ult i32 %340, 63
  br i1 %341, label %lookup_desc.i275, label %skip_dtor.i274

lookup_desc.i275:                                 ; preds = %do_free.i271
  %idx.i276 = zext nneg i32 %tid.i273 to i64
  %slot.i277 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i276
  %desc.i278 = load ptr, ptr %slot.i277, align 8
  %342 = icmp eq ptr %desc.i278, null
  br i1 %342, label %skip_dtor.i274, label %read_dtor.i279

read_dtor.i279:                                   ; preds = %lookup_desc.i275
  %dtorp.i280 = getelementptr inbounds nuw i8, ptr %desc.i278, i64 16
  %dtor.i281 = load ptr, ptr %dtorp.i280, align 8
  %343 = icmp eq ptr %dtor.i281, null
  br i1 %343, label %skip_dtor.i274, label %call_dtor.i282

call_dtor.i282:                                   ; preds = %read_dtor.i279
  call void %dtor.i281(ptr nonnull %18)
  br label %skip_dtor.i274

skip_dtor.i274:                                   ; preds = %call_dtor.i282, %read_dtor.i279, %lookup_desc.i275, %do_free.i271
  call void @free(ptr %hdr.i20)
  br label %bucle_arc_release.exit283

bucle_arc_release.exit283:                        ; preds = %pascal_string_insert.exit266, %skip_dtor.i274
  %rc.i285 = load i64, ptr %hdr.i109, align 4
  %rc1.i286 = add i64 %rc.i285, -1
  store i64 %rc1.i286, ptr %hdr.i109, align 4
  %344 = icmp eq i64 %rc1.i286, 0
  br i1 %344, label %do_free.i287, label %bucle_arc_release.exit299

do_free.i287:                                     ; preds = %bucle_arc_release.exit283
  %tidp.i288 = getelementptr i8, ptr %114, i64 -8
  %tid.i289 = load i32, ptr %tidp.i288, align 4
  %345 = add i32 %tid.i289, -1
  %346 = icmp ult i32 %345, 63
  br i1 %346, label %lookup_desc.i291, label %skip_dtor.i290

lookup_desc.i291:                                 ; preds = %do_free.i287
  %idx.i292 = zext nneg i32 %tid.i289 to i64
  %slot.i293 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i292
  %desc.i294 = load ptr, ptr %slot.i293, align 8
  %347 = icmp eq ptr %desc.i294, null
  br i1 %347, label %skip_dtor.i290, label %read_dtor.i295

read_dtor.i295:                                   ; preds = %lookup_desc.i291
  %dtorp.i296 = getelementptr inbounds nuw i8, ptr %desc.i294, i64 16
  %dtor.i297 = load ptr, ptr %dtorp.i296, align 8
  %348 = icmp eq ptr %dtor.i297, null
  br i1 %348, label %skip_dtor.i290, label %call_dtor.i298

call_dtor.i298:                                   ; preds = %read_dtor.i295
  call void %dtor.i297(ptr nonnull %114)
  br label %skip_dtor.i290

skip_dtor.i290:                                   ; preds = %call_dtor.i298, %read_dtor.i295, %lookup_desc.i291, %do_free.i287
  call void @free(ptr %hdr.i109)
  br label %bucle_arc_release.exit299

bucle_arc_release.exit299:                        ; preds = %bucle_arc_release.exit283, %skip_dtor.i290
  %hdr.i300 = getelementptr i8, ptr %226, i64 -16
  %rc.i301 = load i64, ptr %hdr.i300, align 4
  %rc1.i302 = add i64 %rc.i301, -1
  store i64 %rc1.i302, ptr %hdr.i300, align 4
  %349 = icmp eq i64 %rc1.i302, 0
  br i1 %349, label %do_free.i303, label %bucle_arc_release.exit315

do_free.i303:                                     ; preds = %bucle_arc_release.exit299
  %tidp.i304 = getelementptr i8, ptr %226, i64 -8
  %tid.i305 = load i32, ptr %tidp.i304, align 4
  %350 = add i32 %tid.i305, -1
  %351 = icmp ult i32 %350, 63
  br i1 %351, label %lookup_desc.i307, label %skip_dtor.i306

lookup_desc.i307:                                 ; preds = %do_free.i303
  %idx.i308 = zext nneg i32 %tid.i305 to i64
  %slot.i309 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i308
  %desc.i310 = load ptr, ptr %slot.i309, align 8
  %352 = icmp eq ptr %desc.i310, null
  br i1 %352, label %skip_dtor.i306, label %read_dtor.i311

read_dtor.i311:                                   ; preds = %lookup_desc.i307
  %dtorp.i312 = getelementptr inbounds nuw i8, ptr %desc.i310, i64 16
  %dtor.i313 = load ptr, ptr %dtorp.i312, align 8
  %353 = icmp eq ptr %dtor.i313, null
  br i1 %353, label %skip_dtor.i306, label %call_dtor.i314

call_dtor.i314:                                   ; preds = %read_dtor.i311
  call void %dtor.i313(ptr nonnull %226)
  br label %skip_dtor.i306

skip_dtor.i306:                                   ; preds = %call_dtor.i314, %read_dtor.i311, %lookup_desc.i307, %do_free.i303
  call void @free(ptr %hdr.i300)
  br label %bucle_arc_release.exit315

bucle_arc_release.exit315:                        ; preds = %bucle_arc_release.exit299, %skip_dtor.i306
  %rc.i317 = load i64, ptr %hdr.i74, align 4
  %rc1.i318 = add i64 %rc.i317, -1
  store i64 %rc1.i318, ptr %hdr.i74, align 4
  %354 = icmp eq i64 %rc1.i318, 0
  br i1 %354, label %do_free.i319, label %bucle_arc_release.exit331

do_free.i319:                                     ; preds = %bucle_arc_release.exit315
  %tidp.i320 = getelementptr i8, ptr %90, i64 -8
  %tid.i321 = load i32, ptr %tidp.i320, align 4
  %355 = add i32 %tid.i321, -1
  %356 = icmp ult i32 %355, 63
  br i1 %356, label %lookup_desc.i323, label %skip_dtor.i322

lookup_desc.i323:                                 ; preds = %do_free.i319
  %idx.i324 = zext nneg i32 %tid.i321 to i64
  %slot.i325 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i324
  %desc.i326 = load ptr, ptr %slot.i325, align 8
  %357 = icmp eq ptr %desc.i326, null
  br i1 %357, label %skip_dtor.i322, label %read_dtor.i327

read_dtor.i327:                                   ; preds = %lookup_desc.i323
  %dtorp.i328 = getelementptr inbounds nuw i8, ptr %desc.i326, i64 16
  %dtor.i329 = load ptr, ptr %dtorp.i328, align 8
  %358 = icmp eq ptr %dtor.i329, null
  br i1 %358, label %skip_dtor.i322, label %call_dtor.i330

call_dtor.i330:                                   ; preds = %read_dtor.i327
  call void %dtor.i329(ptr nonnull %90)
  br label %skip_dtor.i322

skip_dtor.i322:                                   ; preds = %call_dtor.i330, %read_dtor.i327, %lookup_desc.i323, %do_free.i319
  call void @free(ptr %hdr.i74)
  br label %bucle_arc_release.exit331

bucle_arc_release.exit331:                        ; preds = %bucle_arc_release.exit315, %skip_dtor.i322
  %hdr.i332 = getelementptr i8, ptr %300, i64 -16
  %rc.i333 = load i64, ptr %hdr.i332, align 4
  %rc1.i334 = add i64 %rc.i333, -1
  store i64 %rc1.i334, ptr %hdr.i332, align 4
  %359 = icmp eq i64 %rc1.i334, 0
  br i1 %359, label %do_free.i335, label %bucle_arc_release.exit347

do_free.i335:                                     ; preds = %bucle_arc_release.exit331
  %tidp.i336 = getelementptr i8, ptr %300, i64 -8
  %tid.i337 = load i32, ptr %tidp.i336, align 4
  %360 = add i32 %tid.i337, -1
  %361 = icmp ult i32 %360, 63
  br i1 %361, label %lookup_desc.i339, label %skip_dtor.i338

lookup_desc.i339:                                 ; preds = %do_free.i335
  %idx.i340 = zext nneg i32 %tid.i337 to i64
  %slot.i341 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i340
  %desc.i342 = load ptr, ptr %slot.i341, align 8
  %362 = icmp eq ptr %desc.i342, null
  br i1 %362, label %skip_dtor.i338, label %read_dtor.i343

read_dtor.i343:                                   ; preds = %lookup_desc.i339
  %dtorp.i344 = getelementptr inbounds nuw i8, ptr %desc.i342, i64 16
  %dtor.i345 = load ptr, ptr %dtorp.i344, align 8
  %363 = icmp eq ptr %dtor.i345, null
  br i1 %363, label %skip_dtor.i338, label %call_dtor.i346

call_dtor.i346:                                   ; preds = %read_dtor.i343
  call void %dtor.i345(ptr nonnull %300)
  br label %skip_dtor.i338

skip_dtor.i338:                                   ; preds = %call_dtor.i346, %read_dtor.i343, %lookup_desc.i339, %do_free.i335
  call void @free(ptr %hdr.i332)
  br label %bucle_arc_release.exit347

bucle_arc_release.exit347:                        ; preds = %bucle_arc_release.exit331, %skip_dtor.i338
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

; Function Attrs: nofree nounwind
define void @write_bool(i1 %0) local_unnamed_addr #0 {
entry:
  %1 = select i1 %0, ptr @.str.true, ptr @.str.false
  %2 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.bool, ptr nonnull %1)
  ret void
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

; Function Attrs: mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define internal void @pascal_string_arc_destructor(ptr noundef readonly captures(none) %0) #2 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !16
  tail call void @free(ptr noundef %3)
  ret void
}

; Function Attrs: mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local void @free(ptr allocptr noundef captures(none)) local_unnamed_addr #3

; Function Attrs: nofree nounwind uwtable
define dso_local void @pascal_strings_init() local_unnamed_addr #4 {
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
  %2 = load i32, ptr @kPascalStringTypeId, align 4, !tbaa !7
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
  store i32 %count.i4.pre, ptr @kPascalStringTypeId, align 4, !tbaa !7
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
  store i64 0, ptr %payload.i, align 8, !tbaa !22
  %19 = getelementptr i8, ptr %hdr.i, i64 24
  store i64 %0, ptr %19, align 8, !tbaa !23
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
  store ptr %25, ptr %29, align 8, !tbaa !16
  store i8 0, ptr %25, align 1, !tbaa !21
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

; Function Attrs: nofree nounwind uwtable
define dso_local nonnull ptr @pascal_string_ensure(ptr noundef readnone captures(address_is_null, ret: address, provenance) %0) local_unnamed_addr #4 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %3, label %26

3:                                                ; preds = %1
  %4 = load i32, ptr @kPascalStringTypeId, align 4, !tbaa !7
  %5 = icmp eq i32 %4, 0
  %count.i4.pre = load i32, ptr @bucle_arc_count, align 4
  br i1 %5, label %6, label %10

6:                                                ; preds = %3
  %7 = icmp ugt i32 %count.i4.pre, 63
  br i1 %7, label %registry_full.i, label %bucle_arc_register_type.exit

registry_full.i:                                  ; preds = %6
  %8 = sext i32 %count.i4.pre to i64
  tail call void @bucle_rt_extent_error(ptr nonnull @.bucle_arc_site, i64 %8)
  unreachable

bucle_arc_register_type.exit:                     ; preds = %6
  %idx.i = zext nneg i32 %count.i4.pre to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  store ptr @kPascalStringDesc, ptr %slot.i, align 8
  %9 = add nuw nsw i32 %count.i4.pre, 1
  store i32 %9, ptr @bucle_arc_count, align 4
  store i32 %count.i4.pre, ptr @kPascalStringTypeId, align 4, !tbaa !7
  br label %10

10:                                               ; preds = %bucle_arc_register_type.exit, %3
  %count.i4 = phi i32 [ %count.i4.pre, %3 ], [ %9, %bucle_arc_register_type.exit ]
  %11 = phi i32 [ %4, %3 ], [ %count.i4.pre, %bucle_arc_register_type.exit ]
  %12 = icmp eq i32 %11, 0
  %13 = icmp uge i32 %11, %count.i4
  %14 = or i1 %12, %13
  br i1 %14, label %bucle_arc_alloc.exit.thread, label %lookup.i

lookup.i:                                         ; preds = %10
  %idx.i5 = sext i32 %11 to i64
  %slot.i6 = getelementptr inbounds ptr, ptr @bucle_arc_registry, i64 %idx.i5
  %desc.i = load ptr, ptr %slot.i6, align 8
  %15 = icmp eq ptr %desc.i, null
  br i1 %15, label %bucle_arc_alloc.exit.thread, label %alloc.i

alloc.i:                                          ; preds = %lookup.i
  %szp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 8
  %psize.i = load i64, ptr %szp.i, align 4
  %total.i = add i64 %psize.i, 16
  %hdr.i = tail call ptr @malloc(i64 %total.i)
  %16 = icmp eq ptr %hdr.i, null
  br i1 %16, label %bucle_arc_alloc.exit.thread, label %bucle_arc_alloc.exit

bucle_arc_alloc.exit:                             ; preds = %alloc.i
  store i64 1, ptr %hdr.i, align 4
  %17 = getelementptr inbounds nuw i8, ptr %hdr.i, i64 8
  store i32 %11, ptr %17, align 4
  %18 = getelementptr inbounds nuw i8, ptr %hdr.i, i64 12
  store i32 0, ptr %18, align 4
  %payload.i = getelementptr i8, ptr %hdr.i, i64 16
  %19 = icmp eq ptr %payload.i, null
  br i1 %19, label %bucle_arc_alloc.exit.thread, label %20

bucle_arc_alloc.exit.thread:                      ; preds = %10, %lookup.i, %alloc.i, %bucle_arc_alloc.exit
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #22
  unreachable

20:                                               ; preds = %bucle_arc_alloc.exit
  %21 = tail call dereferenceable_or_null(1) ptr @malloc(i64 noundef 1) #23
  %22 = icmp eq ptr %21, null
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %payload.i, i8 0, i64 16, i1 false)
  br i1 %22, label %23, label %24

23:                                               ; preds = %20
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #22
  unreachable

24:                                               ; preds = %20
  %25 = getelementptr i8, ptr %hdr.i, i64 32
  store ptr %21, ptr %25, align 8, !tbaa !16
  store i8 0, ptr %21, align 1, !tbaa !21
  br label %26

26:                                               ; preds = %1, %24
  %27 = phi ptr [ %payload.i, %24 ], [ %0, %1 ]
  ret ptr %27
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #11

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare dso_local i32 @memcmp(ptr noundef captures(none), ptr noundef captures(none), i64 noundef) local_unnamed_addr #12

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare dso_local ptr @strstr(ptr noundef, ptr noundef captures(none)) local_unnamed_addr #12

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local ptr @bucle_string_arc_data(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #13 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %6, label %3

3:                                                ; preds = %1
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %5 = load ptr, ptr %4, align 8, !tbaa !16
  br label %6

6:                                                ; preds = %1, %3
  %7 = phi ptr [ %5, %3 ], [ @kPascalEmptyStringData, %1 ]
  ret ptr %7
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @bucle_string_arc_length(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #13 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %5, label %3

3:                                                ; preds = %1
  %4 = load i64, ptr %0, align 8, !tbaa !22
  br label %5

5:                                                ; preds = %1, %3
  %6 = phi i64 [ %4, %3 ], [ 0, %1 ]
  ret i64 %6
}

; Function Attrs: nofree nounwind uwtable
define dso_local noundef nonnull ptr @bucle_string_arc_from_bytes(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #9 {
  %3 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %1)
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 16
  %5 = load ptr, ptr %4, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %5, ptr readonly align 1 %0, i64 %1, i1 false)
  %6 = load ptr, ptr %4, align 8, !tbaa !16
  %7 = getelementptr inbounds i8, ptr %6, i64 %1
  store i8 0, ptr %7, align 1, !tbaa !21
  store i64 %1, ptr %3, align 8, !tbaa !22
  ret ptr %3
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smax.i64(i64, i64) #7

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smin.i64(i64, i64) #7

; Function Attrs: nounwind uwtable
define dso_local void @pascal_string_insert(ptr noundef readonly captures(address_is_null) %0, ptr noundef captures(address_is_null) %1, i64 noundef %2) local_unnamed_addr #14 {
  %4 = icmp eq ptr %1, null
  %5 = icmp eq ptr %0, null
  %6 = or i1 %5, %4
  br i1 %6, label %46, label %7

7:                                                ; preds = %3
  %8 = load i64, ptr %0, align 8, !tbaa !22
  %9 = icmp eq i64 %8, 0
  br i1 %9, label %46, label %10

10:                                               ; preds = %7
  %11 = load i64, ptr %1, align 8, !tbaa !22
  %12 = add i64 %11, %8
  %13 = add i64 %2, -1
  %14 = tail call i64 @llvm.smax.i64(i64 %13, i64 0)
  %15 = tail call i64 @llvm.smin.i64(i64 %14, i64 %11)
  %16 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %17 = load i64, ptr %16, align 8, !tbaa !23
  %18 = icmp slt i64 %12, %17
  br i1 %18, label %19, label %22

19:                                               ; preds = %10
  %20 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %21 = load ptr, ptr %20, align 8, !tbaa !16
  br label %34

22:                                               ; preds = %10
  %23 = add i64 %12, 16
  %24 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %25 = icmp slt i64 %23, 0
  br i1 %25, label %26, label %27

26:                                               ; preds = %22
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.1, i64 noundef %23) #22
  unreachable

27:                                               ; preds = %22
  %28 = load ptr, ptr %24, align 8, !tbaa !16
  %29 = tail call i64 @llvm.umax.i64(i64 %23, i64 1)
  %30 = tail call ptr @realloc(ptr noundef %28, i64 noundef %29) #24
  %31 = icmp eq ptr %30, null
  br i1 %31, label %32, label %33

32:                                               ; preds = %27
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.1) #22
  unreachable

33:                                               ; preds = %27
  store ptr %30, ptr %24, align 8, !tbaa !16
  store i64 %23, ptr %16, align 8, !tbaa !23
  br label %34

34:                                               ; preds = %19, %33
  %35 = phi ptr [ %21, %19 ], [ %30, %33 ]
  %36 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %37 = getelementptr inbounds i8, ptr %35, i64 %15
  %38 = getelementptr inbounds i8, ptr %37, i64 %8
  %39 = sub i64 %11, %15
  tail call void @llvm.memmove.p0.p0.i64(ptr nonnull align 1 %38, ptr align 1 %37, i64 %39, i1 false)
  %40 = load ptr, ptr %36, align 8, !tbaa !16
  %41 = getelementptr inbounds i8, ptr %40, i64 %15
  %42 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %43 = load ptr, ptr %42, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %41, ptr align 1 %43, i64 %8, i1 false)
  %44 = load ptr, ptr %36, align 8, !tbaa !16
  %45 = getelementptr inbounds i8, ptr %44, i64 %12
  store i8 0, ptr %45, align 1, !tbaa !21
  store i64 %12, ptr %1, align 8, !tbaa !22
  br label %46

46:                                               ; preds = %34, %7, %3
  ret void
}

; Function Attrs: mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @realloc(ptr allocptr noundef captures(none), i64 noundef) local_unnamed_addr #15

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memmove.p0.p0.i64(ptr writeonly captures(none), ptr readonly captures(none), i64, i1 immarg) #10

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @pascal_string_delete(ptr noundef captures(address_is_null) %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #16 {
  %4 = icmp eq ptr %0, null
  br i1 %4, label %22, label %5

5:                                                ; preds = %3
  %6 = load i64, ptr %0, align 8, !tbaa !22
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
  %16 = load ptr, ptr %15, align 8, !tbaa !16
  %17 = getelementptr inbounds i8, ptr %16, i64 %7
  %18 = getelementptr inbounds i8, ptr %17, i64 %13
  %19 = sub i64 %12, %13
  tail call void @llvm.memmove.p0.p0.i64(ptr align 1 %17, ptr align 1 %18, i64 %19, i1 false)
  %20 = load ptr, ptr %15, align 8, !tbaa !16
  %21 = getelementptr inbounds i8, ptr %20, i64 %14
  store i8 0, ptr %21, align 1, !tbaa !21
  store i64 %14, ptr %0, align 8, !tbaa !22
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
  %5 = load ptr, ptr %4, align 8, !tbaa !16
  br label %6

6:                                                ; preds = %1, %3
  %7 = phi ptr [ %5, %3 ], [ @kPascalEmptyStringData, %1 ]
  %8 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef %7) #22
  ret void
}

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #5

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local nonnull ptr @bucle_fixed_string_data(ptr noundef readnone captures(ret: address, provenance) %0) local_unnamed_addr #17 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 4
  ret ptr %2
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i64 0, 4294967296) i64 @bucle_fixed_string_length(ptr noundef readonly captures(none) %0) local_unnamed_addr #13 {
  %2 = load i32, ptr %0, align 4, !tbaa !7
  %3 = zext i32 %2 to i64
  ret i64 %3
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef ptr @bucle_fixed_string_length_address(ptr noundef readnone returned captures(ret: address, provenance) %0) local_unnamed_addr #17 {
  ret ptr %0
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @bucle_fixed_string_init_literal(ptr noundef writeonly captures(none) %0, i64 noundef %1, ptr noundef readonly captures(none) %2, i64 noundef %3) local_unnamed_addr #9 {
  %5 = icmp sgt i64 %3, %1
  br i1 %5, label %6, label %7

6:                                                ; preds = %4
  tail call fastcc void @bucle_fixed_string_capacity_error(i64 noundef %3, i64 noundef %1)
  unreachable

7:                                                ; preds = %4
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 4
  %9 = add i64 %3, 1
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %8, ptr align 1 %2, i64 %9, i1 false)
  %10 = trunc i64 %3 to i32
  store i32 %10, ptr %0, align 4, !tbaa !7
  ret void
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define internal fastcc void @bucle_fixed_string_capacity_error(i64 noundef %0, i64 noundef %1) unnamed_addr #18 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef nonnull @.str.2.19) #22
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %0) #22
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef nonnull @.str.3) #22
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %1) #22
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #25
  unreachable
}

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #19

; Function Attrs: nofree nounwind uwtable
define dso_local noundef nonnull ptr @bucle_fixed_string_to_arc(ptr noundef readonly captures(none) %0) local_unnamed_addr #9 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 4
  %3 = load i32, ptr %0, align 4, !tbaa !7
  %4 = zext i32 %3 to i64
  %5 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %4)
  %6 = getelementptr inbounds nuw i8, ptr %5, i64 16
  %7 = load ptr, ptr %6, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %7, ptr nonnull readonly align 1 %2, i64 %4, i1 false)
  %8 = load ptr, ptr %6, align 8, !tbaa !16
  %9 = getelementptr inbounds nuw i8, ptr %8, i64 %4
  store i8 0, ptr %9, align 1, !tbaa !21
  store i64 %4, ptr %5, align 8, !tbaa !22
  ret ptr %5
}

; Function Attrs: nounwind uwtable
define dso_local noundef nonnull ptr @bucle_string_view_concat(ptr noundef readonly captures(none) %0, i64 noundef %1, ptr noundef readonly captures(none) %2, i64 noundef %3) local_unnamed_addr #14 {
  %5 = add i64 %3, %1
  %6 = add i64 %5, 1
  %7 = icmp slt i64 %6, 0
  br i1 %7, label %8, label %9

8:                                                ; preds = %4
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.17, i64 noundef %6) #22
  unreachable

9:                                                ; preds = %4
  %10 = tail call i64 @llvm.umax.i64(i64 %6, i64 1)
  %11 = tail call ptr @malloc(i64 noundef %10) #23
  %12 = icmp eq ptr %11, null
  br i1 %12, label %13, label %14

13:                                               ; preds = %9
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.17) #22
  unreachable

14:                                               ; preds = %9
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %11, ptr align 1 %0, i64 %1, i1 false)
  %15 = getelementptr inbounds i8, ptr %11, i64 %1
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %15, ptr align 1 %2, i64 %3, i1 false)
  %16 = getelementptr inbounds i8, ptr %11, i64 %5
  store i8 0, ptr %16, align 1, !tbaa !21
  %17 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %5)
  %18 = getelementptr inbounds nuw i8, ptr %17, i64 16
  %19 = load ptr, ptr %18, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %19, ptr nonnull readonly align 1 %11, i64 %5, i1 false)
  %20 = load ptr, ptr %18, align 8, !tbaa !16
  %21 = getelementptr inbounds i8, ptr %20, i64 %5
  store i8 0, ptr %21, align 1, !tbaa !21
  store i64 %5, ptr %17, align 8, !tbaa !22
  tail call void @free(ptr noundef nonnull %11)
  ret ptr %17
}

; Function Attrs: nofree nounwind uwtable
define dso_local noundef nonnull ptr @bucle_string_view_copy(ptr noundef readonly captures(none) %0, i64 noundef %1, i64 noundef %2, i64 noundef %3) local_unnamed_addr #9 {
  %5 = tail call i64 @llvm.smax.i64(i64 %2, i64 1)
  %6 = add nsw i64 %5, -1
  %7 = tail call i64 @llvm.umin.i64(i64 %6, i64 %1)
  %8 = sub i64 %1, %7
  %9 = tail call i64 @llvm.smax.i64(i64 %3, i64 0)
  %10 = tail call i64 @llvm.umin.i64(i64 %9, i64 %8)
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 %7
  %12 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %10)
  %13 = getelementptr inbounds nuw i8, ptr %12, i64 16
  %14 = load ptr, ptr %13, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %14, ptr readonly align 1 %11, i64 %10, i1 false)
  %15 = load ptr, ptr %13, align 8, !tbaa !16
  %16 = getelementptr inbounds nuw i8, ptr %15, i64 %10
  store i8 0, ptr %16, align 1, !tbaa !21
  store i64 %10, ptr %12, align 8, !tbaa !22
  ret ptr %12
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umin.i64(i64, i64) #7

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i64 0, 2) i64 @bucle_string_view_equal(ptr noundef readonly captures(none) %0, i64 noundef %1, ptr noundef readonly captures(none) %2, i64 noundef %3) local_unnamed_addr #20 {
  %5 = icmp eq i64 %1, %3
  br i1 %5, label %6, label %10

6:                                                ; preds = %4
  %7 = tail call i32 @memcmp(ptr noundef %0, ptr noundef %2, i64 noundef %1)
  %8 = icmp eq i32 %7, 0
  %9 = zext i1 %8 to i64
  br label %10

10:                                               ; preds = %4, %6
  %11 = phi i64 [ %9, %6 ], [ 0, %4 ]
  ret i64 %11
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @bucle_string_view_pos(ptr noundef readonly captures(none) %0, i64 noundef %1, ptr noundef %2, i64 noundef %3) local_unnamed_addr #20 {
  %5 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %2, ptr noundef nonnull dereferenceable(1) %0) #22
  %6 = icmp eq ptr %5, null
  %7 = ptrtoint ptr %5 to i64
  %8 = ptrtoint ptr %2 to i64
  %reass.sub = sub i64 %7, %8
  %9 = add i64 %reass.sub, 1
  %10 = select i1 %6, i64 0, i64 %9
  ret i64 %10
}

; Function Attrs: nounwind uwtable
define dso_local void @bucle_fixed_string_insert(ptr noundef captures(none) %0, ptr noundef captures(none) %1, i64 noundef %2, ptr noundef readonly captures(none) %3, i64 noundef %4, i64 noundef %5) local_unnamed_addr #14 {
  %7 = load i32, ptr %1, align 4, !tbaa !7
  %8 = zext i32 %7 to i64
  %9 = add i64 %4, %8
  %10 = icmp sgt i64 %9, %2
  br i1 %10, label %11, label %12

11:                                               ; preds = %6
  tail call fastcc void @bucle_fixed_string_capacity_error(i64 noundef %9, i64 noundef %2)
  unreachable

12:                                               ; preds = %6
  %13 = icmp slt i64 %4, 0
  br i1 %13, label %14, label %15

14:                                               ; preds = %12
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.1.18, i64 noundef %4) #22
  unreachable

15:                                               ; preds = %12
  %16 = tail call i64 @llvm.umax.i64(i64 %4, i64 1)
  %17 = tail call ptr @malloc(i64 noundef %16) #23
  %18 = icmp eq ptr %17, null
  br i1 %18, label %19, label %20

19:                                               ; preds = %15
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.1.18) #22
  unreachable

20:                                               ; preds = %15
  %21 = tail call i64 @llvm.smax.i64(i64 %5, i64 1)
  %22 = add nuw nsw i64 %8, 1
  %23 = tail call i64 @llvm.umin.i64(i64 %21, i64 %22)
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %17, ptr align 1 %3, i64 %4, i1 false)
  %24 = getelementptr i8, ptr %0, i64 %23
  %25 = getelementptr i8, ptr %24, i64 -1
  %26 = getelementptr inbounds nuw i8, ptr %25, i64 %4
  %27 = add nuw nsw i64 %8, 2
  %28 = sub nsw i64 %27, %23
  tail call void @llvm.memmove.p0.p0.i64(ptr align 1 %26, ptr align 1 %25, i64 %28, i1 false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %25, ptr nonnull align 1 %17, i64 %4, i1 false)
  tail call void @free(ptr noundef nonnull %17)
  %29 = trunc i64 %9 to i32
  store i32 %29, ptr %1, align 4, !tbaa !7
  ret void
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @bucle_fixed_string_delete(ptr noundef captures(none) %0, ptr noundef captures(none) %1, i64 noundef %2, i64 noundef %3, i64 noundef %4) local_unnamed_addr #21 {
  %6 = load i32, ptr %1, align 4, !tbaa !7
  %7 = zext i32 %6 to i64
  %8 = icmp slt i64 %3, 1
  %9 = icmp samesign ugt i64 %3, %7
  %10 = select i1 %8, i1 true, i1 %9
  %11 = icmp slt i64 %4, 1
  %12 = or i1 %11, %10
  br i1 %12, label %24, label %13

13:                                               ; preds = %5
  %14 = add nsw i64 %3, -1
  %15 = sub nsw i64 %7, %14
  %16 = tail call i64 @llvm.umin.i64(i64 %4, i64 %15)
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 %14
  %18 = getelementptr inbounds nuw i8, ptr %17, i64 %16
  %19 = add nuw nsw i64 %7, 2
  %20 = add nuw i64 %3, %16
  %21 = sub i64 %19, %20
  tail call void @llvm.memmove.p0.p0.i64(ptr align 1 %17, ptr align 1 %18, i64 %21, i1 false)
  %22 = trunc i64 %16 to i32
  %23 = sub i32 %6, %22
  store i32 %23, ptr %1, align 4, !tbaa !7
  br label %24

24:                                               ; preds = %5, %13
  ret void
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #18 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef nonnull @.str.42) #22
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef %0) #22
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.53)
  tail call void @exit(i32 noundef 1) #25
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #18 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef nonnull @.str.2.44) #22
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef %0) #22
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef nonnull @.str.3.45) #22
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %1) #22
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.54)
  tail call void @exit(i32 noundef 1) #25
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
attributes #11 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #12 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: read) "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #13 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #14 = { nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #15 = { mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #16 = { mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #17 = { mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #18 = { cold nofree noreturn nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #19 = { nofree noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #20 = { mustprogress nofree norecurse nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #21 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #22 = { nounwind }
attributes #23 = { allocsize(0) }
attributes #24 = { allocsize(1) }
attributes #25 = { cold noreturn nounwind }

!llvm.dbg.cu = !{!0, !2, !4}
!llvm.ident = !{!6}
!llvm.errno.tbaa = !{!7}
!llvm.module.flags = !{!11, !12, !13, !14, !15}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "<repo>/languages/pascalli/runtime/pascalli_string_rt.c", directory: "<build>")
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "<repo>/src/compiler/backend/runtime/fragments/bucle_string_rt.c", directory: "<build>")
!4 = distinct !DICompileUnit(language: DW_LANG_C11, file: !5, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!5 = !DIFile(filename: "<repo>/src/compiler/backend/runtime/fragments/bucle_oom_rt.c", directory: "<build>")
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
