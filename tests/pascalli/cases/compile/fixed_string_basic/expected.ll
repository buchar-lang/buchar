; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@.str.lit.21 = private unnamed_addr constant [6 x i8] c"hello\00", align 1
@.str.lit.42 = private unnamed_addr constant [4 x i8] c"ell\00", align 1
@.str.lit.72 = private unnamed_addr constant [6 x i8] c"other\00", align 1
@kPascalStringTypeId = internal unnamed_addr global i32 0, align 4
@kPascalStringDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str, i64 24, ptr @pascal_string_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str = private unnamed_addr constant [7 x i8] c"string\00", align 1
@kPascalEmptyStringData = internal global [1 x i8] zeroinitializer, align 1
@.str.11 = private unnamed_addr constant [14 x i8] c"string.concat\00", align 1
@.str.1.12 = private unnamed_addr constant [20 x i8] c"fixed string.insert\00", align 1
@.str.2.13 = private unnamed_addr constant [55 x i8] c"runtime error: fixed-string capacity exceeded (length=\00", align 1
@.str.3 = private unnamed_addr constant [12 x i8] c", capacity=\00", align 1
@.str.40 = private unnamed_addr constant [34 x i8] c"runtime error: out of memory in '\00", align 1
@.str.2.42 = private unnamed_addr constant [17 x i8] c"runtime error: '\00", align 1
@.str.3.43 = private unnamed_addr constant [15 x i8] c"' cannot hold \00", align 1
@.fmt.i64 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@.fmt.bool = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@.str.true = private unnamed_addr constant [5 x i8] c"true\00", align 1
@.str.false = private unnamed_addr constant [6 x i8] c"false\00", align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat
@.bucle_arc_site = private unnamed_addr constant [18 x i8] c"ARC type registry\00", align 1
@str = private unnamed_addr constant [2 x i8] c")\00", align 1
@str.51 = private unnamed_addr constant [2 x i8] c"'\00", align 1
@str.52 = private unnamed_addr constant [10 x i8] c" elements\00", align 1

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
  %6 = alloca { i32, [9 x i8] }, align 8
  %7 = getelementptr inbounds nuw i8, ptr %6, i64 4
  %8 = alloca { i32, [17 x i8] }, align 8
  store i32 0, ptr %8, align 8
  %9 = getelementptr inbounds nuw i8, ptr %8, i64 4
  store i8 0, ptr %9, align 4
  %10 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 5)
  %11 = getelementptr inbounds nuw i8, ptr %10, i64 16
  %12 = load ptr, ptr %11, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(5) %12, ptr noundef nonnull align 1 dereferenceable(5) @.str.lit.21, i64 5, i1 false)
  %13 = load ptr, ptr %11, align 8, !tbaa !16
  %14 = getelementptr inbounds nuw i8, ptr %13, i64 5
  store i8 0, ptr %14, align 1, !tbaa !21
  store i64 5, ptr %10, align 8, !tbaa !22
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(6) %7, ptr noundef nonnull align 1 dereferenceable(6) @.str.lit.21, i64 6, i1 false)
  store i32 5, ptr %6, align 8, !tbaa !7
  %hdr.i = getelementptr i8, ptr %10, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 8
  %rc1.i = add i64 %rc.i, -1
  store i64 %rc1.i, ptr %hdr.i, align 8
  %15 = icmp eq i64 %rc1.i, 0
  br i1 %15, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %pascal_strings_init.exit
  %tidp.i = getelementptr i8, ptr %10, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %16 = add i32 %tid.i, -1
  %17 = icmp ult i32 %16, 63
  br i1 %17, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %18 = icmp eq ptr %desc.i, null
  br i1 %18, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %19 = icmp eq ptr %dtor.i, null
  br i1 %19, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %10)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @free(ptr %hdr.i)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %pascal_strings_init.exit, %skip_dtor.i
  %20 = load i32, ptr %6, align 8, !tbaa !7
  %21 = zext i32 %20 to i64
  %22 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %21)
  %23 = getelementptr inbounds nuw i8, ptr %22, i64 16
  %24 = load ptr, ptr %23, align 8, !tbaa !16
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %24, ptr nonnull readonly align 4 %7, i64 %21, i1 false)
  %25 = load ptr, ptr %23, align 8, !tbaa !16
  %26 = getelementptr inbounds nuw i8, ptr %25, i64 %21
  store i8 0, ptr %26, align 1, !tbaa !21
  store i64 %21, ptr %22, align 8, !tbaa !22
  %27 = icmp ugt i32 %20, 16
  br i1 %27, label %28, label %29

28:                                               ; preds = %bucle_arc_release.exit
  tail call fastcc void @bucle_fixed_string_capacity_error(i64 noundef %21, i64 noundef 16)
  unreachable

29:                                               ; preds = %bucle_arc_release.exit
  %30 = load ptr, ptr %23, align 8, !tbaa !16
  %31 = add nuw nsw i64 %21, 1
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(1) %9, ptr noundef nonnull align 1 dereferenceable(1) %30, i64 %31, i1 false)
  store i32 %20, ptr %8, align 8, !tbaa !7
  %32 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef nonnull %7) #19
  %putchar.i = call i32 @putchar(i32 10)
  %33 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef nonnull %9) #19
  %putchar.i4 = call i32 @putchar(i32 10)
  %34 = load i32, ptr %6, align 8, !tbaa !7
  %35 = zext i32 %34 to i64
  %36 = call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %35)
  %putchar.i5 = call i32 @putchar(i32 10)
  %37 = call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %38 = getelementptr inbounds nuw i8, ptr %37, i64 16
  %39 = load ptr, ptr %38, align 8, !tbaa !16
  store i8 33, ptr %39, align 1
  %40 = load ptr, ptr %38, align 8, !tbaa !16
  %41 = getelementptr inbounds nuw i8, ptr %40, i64 1
  store i8 0, ptr %41, align 1, !tbaa !21
  store i64 1, ptr %37, align 8, !tbaa !22
  %42 = load i32, ptr %6, align 8, !tbaa !7
  %43 = zext i32 %42 to i64
  %44 = load ptr, ptr %38, align 8, !tbaa !16
  %45 = add nuw nsw i64 %43, 2
  %46 = call ptr @malloc(i64 noundef %45) #20
  %47 = icmp eq ptr %46, null
  br i1 %47, label %48, label %bucle_string_view_concat.exit

48:                                               ; preds = %29
  call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.11) #19
  unreachable

bucle_string_view_concat.exit:                    ; preds = %29
  %49 = add nuw nsw i64 %43, 1
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %46, ptr nonnull readonly align 4 %7, i64 %43, i1 false)
  %50 = getelementptr inbounds nuw i8, ptr %46, i64 %43
  %51 = load i8, ptr %44, align 1
  store i8 %51, ptr %50, align 1
  %52 = getelementptr inbounds nuw i8, ptr %46, i64 %49
  store i8 0, ptr %52, align 1, !tbaa !21
  %53 = call fastcc ptr @pascal_string_alloc(i64 noundef %49)
  %54 = getelementptr inbounds nuw i8, ptr %53, i64 16
  %55 = load ptr, ptr %54, align 8, !tbaa !16
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(1) %55, ptr noundef nonnull readonly align 1 dereferenceable(1) %46, i64 %49, i1 false)
  %56 = load ptr, ptr %54, align 8, !tbaa !16
  %57 = getelementptr inbounds nuw i8, ptr %56, i64 %49
  store i8 0, ptr %57, align 1, !tbaa !21
  store i64 %49, ptr %53, align 8, !tbaa !22
  call void @free(ptr noundef nonnull %46)
  %58 = load ptr, ptr %54, align 8, !tbaa !16
  %59 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef %58) #19
  %putchar.i6 = call i32 @putchar(i32 10)
  %hdr.i7 = getelementptr i8, ptr %53, i64 -16
  %rc.i8 = load i64, ptr %hdr.i7, align 8
  %rc1.i9 = add i64 %rc.i8, -1
  store i64 %rc1.i9, ptr %hdr.i7, align 8
  %60 = icmp eq i64 %rc1.i9, 0
  br i1 %60, label %do_free.i10, label %bucle_arc_release.exit22

do_free.i10:                                      ; preds = %bucle_string_view_concat.exit
  %tidp.i11 = getelementptr i8, ptr %53, i64 -8
  %tid.i12 = load i32, ptr %tidp.i11, align 4
  %61 = add i32 %tid.i12, -1
  %62 = icmp ult i32 %61, 63
  br i1 %62, label %lookup_desc.i14, label %skip_dtor.i13

lookup_desc.i14:                                  ; preds = %do_free.i10
  %idx.i15 = zext nneg i32 %tid.i12 to i64
  %slot.i16 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i15
  %desc.i17 = load ptr, ptr %slot.i16, align 8
  %63 = icmp eq ptr %desc.i17, null
  br i1 %63, label %skip_dtor.i13, label %read_dtor.i18

read_dtor.i18:                                    ; preds = %lookup_desc.i14
  %dtorp.i19 = getelementptr inbounds nuw i8, ptr %desc.i17, i64 16
  %dtor.i20 = load ptr, ptr %dtorp.i19, align 8
  %64 = icmp eq ptr %dtor.i20, null
  br i1 %64, label %skip_dtor.i13, label %call_dtor.i21

call_dtor.i21:                                    ; preds = %read_dtor.i18
  call void %dtor.i20(ptr nonnull %53)
  br label %skip_dtor.i13

skip_dtor.i13:                                    ; preds = %call_dtor.i21, %read_dtor.i18, %lookup_desc.i14, %do_free.i10
  call void @free(ptr %hdr.i7)
  br label %bucle_arc_release.exit22

bucle_arc_release.exit22:                         ; preds = %bucle_string_view_concat.exit, %skip_dtor.i13
  %hdr.i23 = getelementptr i8, ptr %37, i64 -16
  %rc.i24 = load i64, ptr %hdr.i23, align 4
  %rc1.i25 = add i64 %rc.i24, -1
  store i64 %rc1.i25, ptr %hdr.i23, align 4
  %65 = icmp eq i64 %rc1.i25, 0
  br i1 %65, label %do_free.i26, label %bucle_arc_release.exit38

do_free.i26:                                      ; preds = %bucle_arc_release.exit22
  %tidp.i27 = getelementptr i8, ptr %37, i64 -8
  %tid.i28 = load i32, ptr %tidp.i27, align 4
  %66 = add i32 %tid.i28, -1
  %67 = icmp ult i32 %66, 63
  br i1 %67, label %lookup_desc.i30, label %skip_dtor.i29

lookup_desc.i30:                                  ; preds = %do_free.i26
  %idx.i31 = zext nneg i32 %tid.i28 to i64
  %slot.i32 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i31
  %desc.i33 = load ptr, ptr %slot.i32, align 8
  %68 = icmp eq ptr %desc.i33, null
  br i1 %68, label %skip_dtor.i29, label %read_dtor.i34

read_dtor.i34:                                    ; preds = %lookup_desc.i30
  %dtorp.i35 = getelementptr inbounds nuw i8, ptr %desc.i33, i64 16
  %dtor.i36 = load ptr, ptr %dtorp.i35, align 8
  %69 = icmp eq ptr %dtor.i36, null
  br i1 %69, label %skip_dtor.i29, label %call_dtor.i37

call_dtor.i37:                                    ; preds = %read_dtor.i34
  call void %dtor.i36(ptr nonnull %37)
  br label %skip_dtor.i29

skip_dtor.i29:                                    ; preds = %call_dtor.i37, %read_dtor.i34, %lookup_desc.i30, %do_free.i26
  call void @free(ptr %hdr.i23)
  br label %bucle_arc_release.exit38

bucle_arc_release.exit38:                         ; preds = %bucle_arc_release.exit22, %skip_dtor.i29
  %70 = load i32, ptr %8, align 8, !tbaa !7
  %71 = zext i32 %70 to i64
  %72 = icmp ne i32 %70, 0
  %73 = zext i1 %72 to i64
  %74 = sub nsw i64 %71, %73
  %75 = call i64 @llvm.umin.i64(i64 %74, i64 3)
  %76 = getelementptr inbounds nuw i8, ptr %9, i64 %73
  %77 = call fastcc ptr @pascal_string_alloc(i64 noundef %75)
  %78 = getelementptr inbounds nuw i8, ptr %77, i64 16
  %79 = load ptr, ptr %78, align 8, !tbaa !16
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %79, ptr nonnull readonly align 1 %76, i64 %75, i1 false)
  %80 = load ptr, ptr %78, align 8, !tbaa !16
  %81 = getelementptr inbounds nuw i8, ptr %80, i64 %75
  store i8 0, ptr %81, align 1, !tbaa !21
  store i64 %75, ptr %77, align 8, !tbaa !22
  %82 = load ptr, ptr %78, align 8, !tbaa !16
  %83 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef %82) #19
  %putchar.i39 = call i32 @putchar(i32 10)
  %hdr.i40 = getelementptr i8, ptr %77, i64 -16
  %rc.i41 = load i64, ptr %hdr.i40, align 8
  %rc1.i42 = add i64 %rc.i41, -1
  store i64 %rc1.i42, ptr %hdr.i40, align 8
  %84 = icmp eq i64 %rc1.i42, 0
  br i1 %84, label %do_free.i43, label %bucle_arc_release.exit55

do_free.i43:                                      ; preds = %bucle_arc_release.exit38
  %tidp.i44 = getelementptr i8, ptr %77, i64 -8
  %tid.i45 = load i32, ptr %tidp.i44, align 4
  %85 = add i32 %tid.i45, -1
  %86 = icmp ult i32 %85, 63
  br i1 %86, label %lookup_desc.i47, label %skip_dtor.i46

lookup_desc.i47:                                  ; preds = %do_free.i43
  %idx.i48 = zext nneg i32 %tid.i45 to i64
  %slot.i49 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i48
  %desc.i50 = load ptr, ptr %slot.i49, align 8
  %87 = icmp eq ptr %desc.i50, null
  br i1 %87, label %skip_dtor.i46, label %read_dtor.i51

read_dtor.i51:                                    ; preds = %lookup_desc.i47
  %dtorp.i52 = getelementptr inbounds nuw i8, ptr %desc.i50, i64 16
  %dtor.i53 = load ptr, ptr %dtorp.i52, align 8
  %88 = icmp eq ptr %dtor.i53, null
  br i1 %88, label %skip_dtor.i46, label %call_dtor.i54

call_dtor.i54:                                    ; preds = %read_dtor.i51
  call void %dtor.i53(ptr nonnull %77)
  br label %skip_dtor.i46

skip_dtor.i46:                                    ; preds = %call_dtor.i54, %read_dtor.i51, %lookup_desc.i47, %do_free.i43
  call void @free(ptr %hdr.i40)
  br label %bucle_arc_release.exit55

bucle_arc_release.exit55:                         ; preds = %bucle_arc_release.exit38, %skip_dtor.i46
  %89 = call fastcc ptr @pascal_string_alloc(i64 noundef 3)
  %90 = getelementptr inbounds nuw i8, ptr %89, i64 16
  %91 = load ptr, ptr %90, align 8, !tbaa !16
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(3) %91, ptr noundef nonnull align 1 dereferenceable(3) @.str.lit.42, i64 3, i1 false)
  %92 = load ptr, ptr %90, align 8, !tbaa !16
  %93 = getelementptr inbounds nuw i8, ptr %92, i64 3
  store i8 0, ptr %93, align 1, !tbaa !21
  store i64 3, ptr %89, align 8, !tbaa !22
  %94 = load ptr, ptr %90, align 8, !tbaa !16
  %95 = call ptr @strstr(ptr noundef nonnull dereferenceable(1) %7, ptr noundef nonnull readonly dereferenceable(1) %94) #19
  %96 = icmp eq ptr %95, null
  %97 = ptrtoint ptr %95 to i64
  %98 = ptrtoint ptr %7 to i64
  %reass.sub = sub i64 %97, %98
  %99 = add i64 %reass.sub, 1
  %100 = select i1 %96, i64 0, i64 %99
  %101 = call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %100)
  %putchar.i56 = call i32 @putchar(i32 10)
  %hdr.i57 = getelementptr i8, ptr %89, i64 -16
  %rc.i58 = load i64, ptr %hdr.i57, align 8
  %rc1.i59 = add i64 %rc.i58, -1
  store i64 %rc1.i59, ptr %hdr.i57, align 8
  %102 = icmp eq i64 %rc1.i59, 0
  br i1 %102, label %do_free.i60, label %bucle_arc_release.exit72

do_free.i60:                                      ; preds = %bucle_arc_release.exit55
  %tidp.i61 = getelementptr i8, ptr %89, i64 -8
  %tid.i62 = load i32, ptr %tidp.i61, align 4
  %103 = add i32 %tid.i62, -1
  %104 = icmp ult i32 %103, 63
  br i1 %104, label %lookup_desc.i64, label %skip_dtor.i63

lookup_desc.i64:                                  ; preds = %do_free.i60
  %idx.i65 = zext nneg i32 %tid.i62 to i64
  %slot.i66 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i65
  %desc.i67 = load ptr, ptr %slot.i66, align 8
  %105 = icmp eq ptr %desc.i67, null
  br i1 %105, label %skip_dtor.i63, label %read_dtor.i68

read_dtor.i68:                                    ; preds = %lookup_desc.i64
  %dtorp.i69 = getelementptr inbounds nuw i8, ptr %desc.i67, i64 16
  %dtor.i70 = load ptr, ptr %dtorp.i69, align 8
  %106 = icmp eq ptr %dtor.i70, null
  br i1 %106, label %skip_dtor.i63, label %call_dtor.i71

call_dtor.i71:                                    ; preds = %read_dtor.i68
  call void %dtor.i70(ptr nonnull %89)
  br label %skip_dtor.i63

skip_dtor.i63:                                    ; preds = %call_dtor.i71, %read_dtor.i68, %lookup_desc.i64, %do_free.i60
  call void @free(ptr %hdr.i57)
  br label %bucle_arc_release.exit72

bucle_arc_release.exit72:                         ; preds = %bucle_arc_release.exit55, %skip_dtor.i63
  %107 = call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %108 = getelementptr inbounds nuw i8, ptr %107, i64 16
  %109 = load ptr, ptr %108, align 8, !tbaa !16
  store i8 88, ptr %109, align 1
  %110 = load ptr, ptr %108, align 8, !tbaa !16
  %111 = getelementptr inbounds nuw i8, ptr %110, i64 1
  store i8 0, ptr %111, align 1, !tbaa !21
  store i64 1, ptr %107, align 8, !tbaa !22
  %112 = load i32, ptr %8, align 8, !tbaa !7
  %113 = zext i32 %112 to i64
  %114 = add nuw nsw i64 %113, 1
  %115 = icmp ugt i32 %112, 15
  br i1 %115, label %116, label %bucle_fixed_string_insert.exit

116:                                              ; preds = %bucle_arc_release.exit72
  call fastcc void @bucle_fixed_string_capacity_error(i64 noundef %114, i64 noundef 16)
  unreachable

bucle_fixed_string_insert.exit:                   ; preds = %bucle_arc_release.exit72
  %117 = load ptr, ptr %108, align 8, !tbaa !16
  %118 = call i64 @llvm.umin.i64(i64 %114, i64 2)
  %119 = load i8, ptr %117, align 1
  %120 = getelementptr i8, ptr %9, i64 %118
  %121 = getelementptr i8, ptr %120, i64 -1
  %122 = add nuw nsw i64 %113, 2
  %123 = sub nuw nsw i64 %122, %118
  call void @llvm.memmove.p0.p0.i64(ptr nonnull align 1 %120, ptr align 1 %121, i64 %123, i1 false)
  store i8 %119, ptr %121, align 1
  %124 = trunc nuw nsw i64 %114 to i32
  store i32 %124, ptr %8, align 8, !tbaa !7
  %hdr.i73 = getelementptr i8, ptr %107, i64 -16
  %rc.i74 = load i64, ptr %hdr.i73, align 8
  %rc1.i75 = add i64 %rc.i74, -1
  store i64 %rc1.i75, ptr %hdr.i73, align 8
  %125 = icmp eq i64 %rc1.i75, 0
  br i1 %125, label %do_free.i76, label %bucle_arc_release.exit88

do_free.i76:                                      ; preds = %bucle_fixed_string_insert.exit
  %tidp.i77 = getelementptr i8, ptr %107, i64 -8
  %tid.i78 = load i32, ptr %tidp.i77, align 4
  %126 = add i32 %tid.i78, -1
  %127 = icmp ult i32 %126, 63
  br i1 %127, label %lookup_desc.i80, label %skip_dtor.i79

lookup_desc.i80:                                  ; preds = %do_free.i76
  %idx.i81 = zext nneg i32 %tid.i78 to i64
  %slot.i82 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i81
  %desc.i83 = load ptr, ptr %slot.i82, align 8
  %128 = icmp eq ptr %desc.i83, null
  br i1 %128, label %skip_dtor.i79, label %read_dtor.i84

read_dtor.i84:                                    ; preds = %lookup_desc.i80
  %dtorp.i85 = getelementptr inbounds nuw i8, ptr %desc.i83, i64 16
  %dtor.i86 = load ptr, ptr %dtorp.i85, align 8
  %129 = icmp eq ptr %dtor.i86, null
  br i1 %129, label %skip_dtor.i79, label %call_dtor.i87

call_dtor.i87:                                    ; preds = %read_dtor.i84
  call void %dtor.i86(ptr nonnull %107)
  br label %skip_dtor.i79

skip_dtor.i79:                                    ; preds = %call_dtor.i87, %read_dtor.i84, %lookup_desc.i80, %do_free.i76
  call void @free(ptr %hdr.i73)
  br label %bucle_arc_release.exit88

bucle_arc_release.exit88:                         ; preds = %bucle_fixed_string_insert.exit, %skip_dtor.i79
  %130 = load i32, ptr %8, align 8, !tbaa !7
  %131 = icmp ult i32 %130, 3
  br i1 %131, label %bucle_fixed_string_delete.exit, label %132

132:                                              ; preds = %bucle_arc_release.exit88
  %133 = zext i32 %130 to i64
  %134 = add nsw i64 %133, -2
  %135 = call i64 @llvm.umin.i64(i64 %134, i64 2)
  %136 = getelementptr inbounds nuw i8, ptr %8, i64 6
  %137 = getelementptr inbounds nuw i8, ptr %136, i64 %135
  %138 = xor i64 %135, -1
  %139 = add nsw i64 %138, %133
  call void @llvm.memmove.p0.p0.i64(ptr nonnull align 2 %136, ptr nonnull align 1 %137, i64 %139, i1 false)
  %140 = trunc nuw nsw i64 %135 to i32
  %141 = sub nuw i32 %130, %140
  store i32 %141, ptr %8, align 8, !tbaa !7
  br label %bucle_fixed_string_delete.exit

bucle_fixed_string_delete.exit:                   ; preds = %bucle_arc_release.exit88, %132
  %142 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef nonnull %9) #19
  %putchar.i89 = call i32 @putchar(i32 10)
  %143 = load i32, ptr %6, align 8, !tbaa !7
  %144 = zext i32 %143 to i64
  %145 = load i64, ptr %22, align 8, !tbaa !22
  %146 = icmp eq i64 %145, %144
  br i1 %146, label %bucle_string_view_equal.exit, label %bucle_string_view_equal.exit.thread

bucle_string_view_equal.exit:                     ; preds = %bucle_fixed_string_delete.exit
  %147 = load ptr, ptr %23, align 8, !tbaa !16
  %148 = call i32 @memcmp(ptr noundef nonnull readonly %7, ptr noundef readonly %147, i64 noundef %144)
  %.fr = freeze i32 %148
  %149 = icmp eq i32 %.fr, 0
  %spec.select = select i1 %149, ptr @.str.true, ptr @.str.false
  br label %bucle_string_view_equal.exit.thread

bucle_string_view_equal.exit.thread:              ; preds = %bucle_string_view_equal.exit, %bucle_fixed_string_delete.exit
  %150 = phi ptr [ @.str.false, %bucle_fixed_string_delete.exit ], [ %spec.select, %bucle_string_view_equal.exit ]
  %151 = call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.bool, ptr nonnull %150)
  %putchar.i90 = call i32 @putchar(i32 10)
  %152 = call fastcc ptr @pascal_string_alloc(i64 noundef 5)
  %153 = getelementptr inbounds nuw i8, ptr %152, i64 16
  %154 = load ptr, ptr %153, align 8, !tbaa !16
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(5) %154, ptr noundef nonnull align 1 dereferenceable(5) @.str.lit.72, i64 5, i1 false)
  %155 = load ptr, ptr %153, align 8, !tbaa !16
  %156 = getelementptr inbounds nuw i8, ptr %155, i64 5
  store i8 0, ptr %156, align 1, !tbaa !21
  store i64 5, ptr %152, align 8, !tbaa !22
  %157 = load i32, ptr %6, align 8, !tbaa !7
  %158 = icmp eq i32 %157, 5
  br i1 %158, label %bucle_string_view_equal.exit91, label %bucle_string_view_equal.exit91.thread

bucle_string_view_equal.exit91:                   ; preds = %bucle_string_view_equal.exit.thread
  %159 = load ptr, ptr %153, align 8, !tbaa !16
  %160 = call i32 @memcmp(ptr noundef nonnull readonly dereferenceable(5) %7, ptr noundef nonnull readonly dereferenceable(5) %159, i64 noundef 5)
  %.fr128 = freeze i32 %160
  %.not = icmp eq i32 %.fr128, 0
  br i1 %.not, label %161, label %bucle_string_view_equal.exit91.thread

bucle_string_view_equal.exit91.thread:            ; preds = %bucle_string_view_equal.exit.thread, %bucle_string_view_equal.exit91
  br label %161

161:                                              ; preds = %bucle_string_view_equal.exit91, %bucle_string_view_equal.exit91.thread
  %162 = phi ptr [ @.str.true, %bucle_string_view_equal.exit91.thread ], [ @.str.false, %bucle_string_view_equal.exit91 ]
  %163 = call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.bool, ptr nonnull %162)
  %putchar.i92 = call i32 @putchar(i32 10)
  %hdr.i93 = getelementptr i8, ptr %152, i64 -16
  %rc.i94 = load i64, ptr %hdr.i93, align 4
  %rc1.i95 = add i64 %rc.i94, -1
  store i64 %rc1.i95, ptr %hdr.i93, align 4
  %164 = icmp eq i64 %rc1.i95, 0
  br i1 %164, label %do_free.i96, label %bucle_arc_release.exit108

do_free.i96:                                      ; preds = %161
  %tidp.i97 = getelementptr i8, ptr %152, i64 -8
  %tid.i98 = load i32, ptr %tidp.i97, align 4
  %165 = add i32 %tid.i98, -1
  %166 = icmp ult i32 %165, 63
  br i1 %166, label %lookup_desc.i100, label %skip_dtor.i99

lookup_desc.i100:                                 ; preds = %do_free.i96
  %idx.i101 = zext nneg i32 %tid.i98 to i64
  %slot.i102 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i101
  %desc.i103 = load ptr, ptr %slot.i102, align 8
  %167 = icmp eq ptr %desc.i103, null
  br i1 %167, label %skip_dtor.i99, label %read_dtor.i104

read_dtor.i104:                                   ; preds = %lookup_desc.i100
  %dtorp.i105 = getelementptr inbounds nuw i8, ptr %desc.i103, i64 16
  %dtor.i106 = load ptr, ptr %dtorp.i105, align 8
  %168 = icmp eq ptr %dtor.i106, null
  br i1 %168, label %skip_dtor.i99, label %call_dtor.i107

call_dtor.i107:                                   ; preds = %read_dtor.i104
  call void %dtor.i106(ptr nonnull %152)
  br label %skip_dtor.i99

skip_dtor.i99:                                    ; preds = %call_dtor.i107, %read_dtor.i104, %lookup_desc.i100, %do_free.i96
  call void @free(ptr %hdr.i93)
  br label %bucle_arc_release.exit108

bucle_arc_release.exit108:                        ; preds = %161, %skip_dtor.i99
  %hdr.i109 = getelementptr i8, ptr %22, i64 -16
  %rc.i110 = load i64, ptr %hdr.i109, align 4
  %rc1.i111 = add i64 %rc.i110, -1
  store i64 %rc1.i111, ptr %hdr.i109, align 4
  %169 = icmp eq i64 %rc1.i111, 0
  br i1 %169, label %do_free.i112, label %bucle_arc_release.exit124

do_free.i112:                                     ; preds = %bucle_arc_release.exit108
  %tidp.i113 = getelementptr i8, ptr %22, i64 -8
  %tid.i114 = load i32, ptr %tidp.i113, align 4
  %170 = add i32 %tid.i114, -1
  %171 = icmp ult i32 %170, 63
  br i1 %171, label %lookup_desc.i116, label %skip_dtor.i115

lookup_desc.i116:                                 ; preds = %do_free.i112
  %idx.i117 = zext nneg i32 %tid.i114 to i64
  %slot.i118 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i117
  %desc.i119 = load ptr, ptr %slot.i118, align 8
  %172 = icmp eq ptr %desc.i119, null
  br i1 %172, label %skip_dtor.i115, label %read_dtor.i120

read_dtor.i120:                                   ; preds = %lookup_desc.i116
  %dtorp.i121 = getelementptr inbounds nuw i8, ptr %desc.i119, i64 16
  %dtor.i122 = load ptr, ptr %dtorp.i121, align 8
  %173 = icmp eq ptr %dtor.i122, null
  br i1 %173, label %skip_dtor.i115, label %call_dtor.i123

call_dtor.i123:                                   ; preds = %read_dtor.i120
  call void %dtor.i122(ptr nonnull %22)
  br label %skip_dtor.i115

skip_dtor.i115:                                   ; preds = %call_dtor.i123, %read_dtor.i120, %lookup_desc.i116, %do_free.i112
  call void @free(ptr %hdr.i109)
  br label %bucle_arc_release.exit124

bucle_arc_release.exit124:                        ; preds = %bucle_arc_release.exit108, %skip_dtor.i115
  ret i32 0
}

; Function Attrs: nofree nounwind
define void @write_newline() local_unnamed_addr #0 {
entry:
  %putchar = tail call i32 @putchar(i32 10)
  ret void
}

; Function Attrs: nofree nounwind
define void @write_i64(i64 %0) local_unnamed_addr #0 {
entry:
  %1 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %0)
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

; Function Attrs: mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define internal void @pascal_string_arc_destructor(ptr noundef readonly captures(none) %0) #1 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !16
  tail call void @free(ptr noundef %3)
  ret void
}

; Function Attrs: mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local void @free(ptr allocptr noundef captures(none)) local_unnamed_addr #2

; Function Attrs: nofree nounwind uwtable
define dso_local void @pascal_strings_init() local_unnamed_addr #3 {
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
define dso_local range(i32 0, 64) i32 @bucle_arc_register_type(ptr noundef %0) local_unnamed_addr #4 {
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
define internal fastcc nonnull ptr @pascal_string_alloc(i64 noundef %0) unnamed_addr #3 {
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #19
  unreachable

18:                                               ; preds = %bucle_arc_alloc.exit
  store i64 0, ptr %payload.i, align 8, !tbaa !22
  %19 = getelementptr i8, ptr %hdr.i, i64 24
  store i64 %0, ptr %19, align 8, !tbaa !23
  %20 = add i64 %0, 1
  %21 = icmp slt i64 %20, 0
  br i1 %21, label %22, label %23

22:                                               ; preds = %18
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str, i64 noundef %20) #19
  unreachable

23:                                               ; preds = %18
  %24 = tail call i64 @llvm.umax.i64(i64 %20, i64 1)
  %25 = tail call ptr @malloc(i64 noundef %24) #20
  %26 = icmp eq ptr %25, null
  br i1 %26, label %27, label %28

27:                                               ; preds = %23
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #19
  unreachable

28:                                               ; preds = %23
  %29 = getelementptr i8, ptr %hdr.i, i64 32
  store ptr %25, ptr %29, align 8, !tbaa !16
  store i8 0, ptr %25, align 1, !tbaa !21
  ret ptr %payload.i
}

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem0: none, target_mem1: none)
define dso_local noalias noundef ptr @bucle_arc_alloc(i32 noundef %0) local_unnamed_addr #5 {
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
declare i64 @llvm.umax.i64(i64, i64) #6

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #7

; Function Attrs: nofree nounwind uwtable
define dso_local noundef nonnull ptr @pascal_string_from_literal(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #8 {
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
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #9

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define dso_local noundef ptr @bucle_arc_retain(ptr noundef returned captures(address_is_null, ret: address, provenance) %0) local_unnamed_addr #10 {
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

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare dso_local i32 @memcmp(ptr noundef captures(none), ptr noundef captures(none), i64 noundef) local_unnamed_addr #11

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare dso_local ptr @strstr(ptr noundef, ptr noundef captures(none)) local_unnamed_addr #11

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local ptr @bucle_string_arc_data(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #12 {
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
define dso_local i64 @bucle_string_arc_length(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #12 {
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
define dso_local noundef nonnull ptr @bucle_string_arc_from_bytes(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #8 {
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
declare i64 @llvm.smax.i64(i64, i64) #6

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memmove.p0.p0.i64(ptr writeonly captures(none), ptr readonly captures(none), i64, i1 immarg) #9

; Function Attrs: nofree nounwind uwtable
define dso_local void @write_cstr(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #8 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %6, label %3

3:                                                ; preds = %1
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %5 = load ptr, ptr %4, align 8, !tbaa !16
  br label %6

6:                                                ; preds = %1, %3
  %7 = phi ptr [ %5, %3 ], [ @kPascalEmptyStringData, %1 ]
  %8 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef %7) #19
  ret void
}

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #4

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local nonnull ptr @bucle_fixed_string_data(ptr noundef readnone captures(ret: address, provenance) %0) local_unnamed_addr #13 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 4
  ret ptr %2
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i64 0, 4294967296) i64 @bucle_fixed_string_length(ptr noundef readonly captures(none) %0) local_unnamed_addr #12 {
  %2 = load i32, ptr %0, align 4, !tbaa !7
  %3 = zext i32 %2 to i64
  ret i64 %3
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef ptr @bucle_fixed_string_length_address(ptr noundef readnone returned captures(ret: address, provenance) %0) local_unnamed_addr #13 {
  ret ptr %0
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @bucle_fixed_string_init_literal(ptr noundef writeonly captures(none) %0, i64 noundef %1, ptr noundef readonly captures(none) %2, i64 noundef %3) local_unnamed_addr #8 {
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
define internal fastcc void @bucle_fixed_string_capacity_error(i64 noundef %0, i64 noundef %1) unnamed_addr #14 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef nonnull @.str.2.13) #19
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %0) #19
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef nonnull @.str.3) #19
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %1) #19
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #21
  unreachable
}

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #15

; Function Attrs: nofree nounwind uwtable
define dso_local void @bucle_fixed_string_from_arc(ptr noundef writeonly captures(none) %0, i64 noundef %1, ptr noundef readonly captures(address_is_null) %2) local_unnamed_addr #8 {
  %4 = icmp eq ptr %2, null
  br i1 %4, label %bucle_string_arc_length.exit, label %bucle_string_arc_length.exit.thread

bucle_string_arc_length.exit:                     ; preds = %3
  %5 = icmp slt i64 %1, 0
  br i1 %5, label %8, label %bucle_string_arc_data.exit

bucle_string_arc_length.exit.thread:              ; preds = %3
  %6 = load i64, ptr %2, align 8, !tbaa !22
  %7 = icmp sgt i64 %6, %1
  br i1 %7, label %8, label %10

8:                                                ; preds = %bucle_string_arc_length.exit.thread, %bucle_string_arc_length.exit
  %9 = phi i64 [ %6, %bucle_string_arc_length.exit.thread ], [ 0, %bucle_string_arc_length.exit ]
  tail call fastcc void @bucle_fixed_string_capacity_error(i64 noundef %9, i64 noundef %1)
  unreachable

10:                                               ; preds = %bucle_string_arc_length.exit.thread
  %11 = getelementptr inbounds nuw i8, ptr %2, i64 16
  %12 = load ptr, ptr %11, align 8, !tbaa !16
  br label %bucle_string_arc_data.exit

bucle_string_arc_data.exit:                       ; preds = %bucle_string_arc_length.exit, %10
  %13 = phi i64 [ %6, %10 ], [ 0, %bucle_string_arc_length.exit ]
  %14 = phi ptr [ %12, %10 ], [ @kPascalEmptyStringData, %bucle_string_arc_length.exit ]
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 4
  %16 = add i64 %13, 1
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %15, ptr align 1 %14, i64 %16, i1 false)
  %17 = trunc i64 %13 to i32
  store i32 %17, ptr %0, align 4, !tbaa !7
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local noundef nonnull ptr @bucle_fixed_string_to_arc(ptr noundef readonly captures(none) %0) local_unnamed_addr #8 {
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
define dso_local noundef nonnull ptr @bucle_string_view_concat(ptr noundef readonly captures(none) %0, i64 noundef %1, ptr noundef readonly captures(none) %2, i64 noundef %3) local_unnamed_addr #16 {
  %5 = add i64 %3, %1
  %6 = add i64 %5, 1
  %7 = icmp slt i64 %6, 0
  br i1 %7, label %8, label %9

8:                                                ; preds = %4
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.11, i64 noundef %6) #19
  unreachable

9:                                                ; preds = %4
  %10 = tail call i64 @llvm.umax.i64(i64 %6, i64 1)
  %11 = tail call ptr @malloc(i64 noundef %10) #20
  %12 = icmp eq ptr %11, null
  br i1 %12, label %13, label %14

13:                                               ; preds = %9
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.11) #19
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
define dso_local noundef nonnull ptr @bucle_string_view_copy(ptr noundef readonly captures(none) %0, i64 noundef %1, i64 noundef %2, i64 noundef %3) local_unnamed_addr #8 {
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
declare i64 @llvm.umin.i64(i64, i64) #6

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i64 0, 2) i64 @bucle_string_view_equal(ptr noundef readonly captures(none) %0, i64 noundef %1, ptr noundef readonly captures(none) %2, i64 noundef %3) local_unnamed_addr #17 {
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
define dso_local i64 @bucle_string_view_pos(ptr noundef readonly captures(none) %0, i64 noundef %1, ptr noundef %2, i64 noundef %3) local_unnamed_addr #17 {
  %5 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %2, ptr noundef nonnull dereferenceable(1) %0) #19
  %6 = icmp eq ptr %5, null
  %7 = ptrtoint ptr %5 to i64
  %8 = ptrtoint ptr %2 to i64
  %reass.sub = sub i64 %7, %8
  %9 = add i64 %reass.sub, 1
  %10 = select i1 %6, i64 0, i64 %9
  ret i64 %10
}

; Function Attrs: nounwind uwtable
define dso_local void @bucle_fixed_string_insert(ptr noundef captures(none) %0, ptr noundef captures(none) %1, i64 noundef %2, ptr noundef readonly captures(none) %3, i64 noundef %4, i64 noundef %5) local_unnamed_addr #16 {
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
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.1.12, i64 noundef %4) #19
  unreachable

15:                                               ; preds = %12
  %16 = tail call i64 @llvm.umax.i64(i64 %4, i64 1)
  %17 = tail call ptr @malloc(i64 noundef %16) #20
  %18 = icmp eq ptr %17, null
  br i1 %18, label %19, label %20

19:                                               ; preds = %15
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.1.12) #19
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
define dso_local void @bucle_fixed_string_delete(ptr noundef captures(none) %0, ptr noundef captures(none) %1, i64 noundef %2, i64 noundef %3, i64 noundef %4) local_unnamed_addr #18 {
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

; Function Attrs: nofree nounwind uwtable
define dso_local void @bucle_fixed_string_print(ptr noundef %0) local_unnamed_addr #8 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 4
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef nonnull %2) #19
  ret void
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #14 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef nonnull @.str.40) #19
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef %0) #19
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.51)
  tail call void @exit(i32 noundef 1) #21
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #14 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef nonnull @.str.2.42) #19
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef %0) #19
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef nonnull @.str.3.43) #19
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %1) #19
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.52)
  tail call void @exit(i32 noundef 1) #21
  unreachable
}

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #0

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #0

attributes #0 = { nofree nounwind }
attributes #1 = { mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #2 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #3 = { nofree nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #4 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #5 = { mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem0: none, target_mem1: none) "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #6 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #7 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #8 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #9 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #10 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #11 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: read) "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #12 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #13 = { mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #14 = { cold nofree noreturn nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #15 = { nofree noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #16 = { nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #17 = { mustprogress nofree norecurse nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #18 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #19 = { nounwind }
attributes #20 = { allocsize(0) }
attributes #21 = { cold noreturn nounwind }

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
