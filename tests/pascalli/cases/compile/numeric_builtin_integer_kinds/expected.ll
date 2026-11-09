; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@__bucle.src.1.i = local_unnamed_addr global i64 0
@__bucle.src.1.b = local_unnamed_addr global i64 0
@__bucle.src.2.si = local_unnamed_addr global i64 0
@__bucle.src.1.w = local_unnamed_addr global i64 0
@__bucle.src.2.lw = local_unnamed_addr global i64 0
@__bucle.src.1.t = local_unnamed_addr global i64 0
@__bucle.src.1.r = local_unnamed_addr global double 0.000000e+00
@__bucle.src.1.g = local_unnamed_addr global ptr null
@.str.lit.215 = private unnamed_addr constant [2 x i8] c" \00", align 1
@kPascalStringTypeId = internal unnamed_addr global i32 0, align 4
@kPascalStringDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str, i64 24, ptr @pascal_string_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str = private unnamed_addr constant [7 x i8] c"string\00", align 1
@kPascalEmptyStringData = internal global [1 x i8] zeroinitializer, align 1
@.str.17 = private unnamed_addr constant [34 x i8] c"runtime error: out of memory in '\00", align 1
@.str.3 = private unnamed_addr constant [15 x i8] c"' cannot hold \00", align 1
@.fmt.i64 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@.fmt.f64 = private unnamed_addr constant [3 x i8] c"%g\00", align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat
@.bucle_arc_site = private unnamed_addr constant [18 x i8] c"ARC type registry\00", align 1
@pool_current_page = internal unnamed_addr global [17 x ptr] zeroinitializer, align 16
@.str.24 = private unnamed_addr constant [5 x i8] c"free\00", align 1
@pool_empty_count = internal unnamed_addr global i32 0, align 4
@pool_empty_pages = internal unnamed_addr global ptr null, align 8
@.str.1.25 = private unnamed_addr constant [8 x i8] c"realloc\00", align 1
@pool_partial_pages = internal unnamed_addr global [17 x ptr] zeroinitializer, align 16
@.str.2.26 = private unnamed_addr constant [17 x i8] c"runtime error: '\00", align 1
@.str.4.28 = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@str = private unnamed_addr constant [2 x i8] c"'\00", align 1
@str.37 = private unnamed_addr constant [10 x i8] c" elements\00", align 1
@str.38 = private unnamed_addr constant [52 x i8] c"' of a block the program allocator did not allocate\00", align 1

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
  store i64 -7, ptr @__bucle.src.1.i, align 8
  store i64 9, ptr @__bucle.src.1.b, align 8
  store i64 -5, ptr @__bucle.src.2.si, align 8
  store i64 300, ptr @__bucle.src.1.w, align 8
  store i64 70000, ptr @__bucle.src.2.lw, align 8
  store i64 16, ptr @__bucle.src.1.t, align 8
  store double -2.700000e+00, ptr @__bucle.src.1.r, align 8
  store ptr @__bucle.src.7.quarter, ptr @__bucle.src.1.g, align 8
  %6 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 7)
  %7 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.215, i64 1)
  %8 = getelementptr inbounds nuw i8, ptr %7, i64 16
  %9 = load ptr, ptr %8, align 8, !tbaa !18
  %10 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.28, ptr noundef %9) #27
  %11 = load i64, ptr @__bucle.src.1.b, align 8
  %12 = tail call noundef range(i64 0, -9223372036854775807) i64 @llvm.abs.i64(i64 %11, i1 false)
  %13 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %12)
  %14 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.215, i64 1)
  %15 = getelementptr inbounds nuw i8, ptr %14, i64 16
  %16 = load ptr, ptr %15, align 8, !tbaa !18
  %17 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.28, ptr noundef %16) #27
  %18 = load i64, ptr @__bucle.src.2.si, align 8
  %19 = tail call noundef range(i64 0, -9223372036854775807) i64 @llvm.abs.i64(i64 %18, i1 false)
  %20 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %19)
  %21 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.215, i64 1)
  %22 = getelementptr inbounds nuw i8, ptr %21, i64 16
  %23 = load ptr, ptr %22, align 8, !tbaa !18
  %24 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.28, ptr noundef %23) #27
  %25 = load i64, ptr @__bucle.src.1.w, align 8
  %26 = tail call noundef range(i64 0, -9223372036854775807) i64 @llvm.abs.i64(i64 %25, i1 false)
  %27 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %26)
  %28 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.215, i64 1)
  %29 = getelementptr inbounds nuw i8, ptr %28, i64 16
  %30 = load ptr, ptr %29, align 8, !tbaa !18
  %31 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.28, ptr noundef %30) #27
  %32 = load i64, ptr @__bucle.src.2.lw, align 8
  %33 = tail call noundef range(i64 0, -9223372036854775807) i64 @llvm.abs.i64(i64 %32, i1 false)
  %34 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %33)
  %35 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.215, i64 1)
  %36 = getelementptr inbounds nuw i8, ptr %35, i64 16
  %37 = load ptr, ptr %36, align 8, !tbaa !18
  %38 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.28, ptr noundef %37) #27
  %39 = load i64, ptr @__bucle.src.1.t, align 8
  %40 = tail call noundef range(i64 0, -9223372036854775807) i64 @llvm.abs.i64(i64 %39, i1 false)
  %41 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %40)
  %42 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.215, i64 1)
  %43 = getelementptr inbounds nuw i8, ptr %42, i64 16
  %44 = load ptr, ptr %43, align 8, !tbaa !18
  %45 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.28, ptr noundef %44) #27
  %46 = load double, ptr @__bucle.src.1.r, align 8
  %47 = fcmp olt double %46, 0.000000e+00
  %48 = fneg double %46
  %49 = select i1 %47, double %48, double %46
  %50 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.f64, double %49)
  %putchar.i = tail call i32 @putchar(i32 10)
  %hdr.i = getelementptr i8, ptr %42, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 8
  %rc1.i = add i64 %rc.i, -1
  store i64 %rc1.i, ptr %hdr.i, align 8
  %51 = icmp eq i64 %rc1.i, 0
  br i1 %51, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %pascal_strings_init.exit
  %tidp.i = getelementptr i8, ptr %42, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %52 = add i32 %tid.i, -1
  %53 = icmp ult i32 %52, 63
  br i1 %53, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %54 = icmp eq ptr %desc.i, null
  br i1 %54, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %55 = icmp eq ptr %dtor.i, null
  br i1 %55, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %42)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @bucle_pool_free(ptr %hdr.i)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %pascal_strings_init.exit, %skip_dtor.i
  %hdr.i1 = getelementptr i8, ptr %35, i64 -16
  %rc.i2 = load i64, ptr %hdr.i1, align 4
  %rc1.i3 = add i64 %rc.i2, -1
  store i64 %rc1.i3, ptr %hdr.i1, align 4
  %56 = icmp eq i64 %rc1.i3, 0
  br i1 %56, label %do_free.i4, label %bucle_arc_release.exit16

do_free.i4:                                       ; preds = %bucle_arc_release.exit
  %tidp.i5 = getelementptr i8, ptr %35, i64 -8
  %tid.i6 = load i32, ptr %tidp.i5, align 4
  %57 = add i32 %tid.i6, -1
  %58 = icmp ult i32 %57, 63
  br i1 %58, label %lookup_desc.i8, label %skip_dtor.i7

lookup_desc.i8:                                   ; preds = %do_free.i4
  %idx.i9 = zext nneg i32 %tid.i6 to i64
  %slot.i10 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i9
  %desc.i11 = load ptr, ptr %slot.i10, align 8
  %59 = icmp eq ptr %desc.i11, null
  br i1 %59, label %skip_dtor.i7, label %read_dtor.i12

read_dtor.i12:                                    ; preds = %lookup_desc.i8
  %dtorp.i13 = getelementptr inbounds nuw i8, ptr %desc.i11, i64 16
  %dtor.i14 = load ptr, ptr %dtorp.i13, align 8
  %60 = icmp eq ptr %dtor.i14, null
  br i1 %60, label %skip_dtor.i7, label %call_dtor.i15

call_dtor.i15:                                    ; preds = %read_dtor.i12
  tail call void %dtor.i14(ptr nonnull %35)
  br label %skip_dtor.i7

skip_dtor.i7:                                     ; preds = %call_dtor.i15, %read_dtor.i12, %lookup_desc.i8, %do_free.i4
  tail call void @bucle_pool_free(ptr %hdr.i1)
  br label %bucle_arc_release.exit16

bucle_arc_release.exit16:                         ; preds = %bucle_arc_release.exit, %skip_dtor.i7
  %hdr.i17 = getelementptr i8, ptr %28, i64 -16
  %rc.i18 = load i64, ptr %hdr.i17, align 4
  %rc1.i19 = add i64 %rc.i18, -1
  store i64 %rc1.i19, ptr %hdr.i17, align 4
  %61 = icmp eq i64 %rc1.i19, 0
  br i1 %61, label %do_free.i20, label %bucle_arc_release.exit32

do_free.i20:                                      ; preds = %bucle_arc_release.exit16
  %tidp.i21 = getelementptr i8, ptr %28, i64 -8
  %tid.i22 = load i32, ptr %tidp.i21, align 4
  %62 = add i32 %tid.i22, -1
  %63 = icmp ult i32 %62, 63
  br i1 %63, label %lookup_desc.i24, label %skip_dtor.i23

lookup_desc.i24:                                  ; preds = %do_free.i20
  %idx.i25 = zext nneg i32 %tid.i22 to i64
  %slot.i26 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i25
  %desc.i27 = load ptr, ptr %slot.i26, align 8
  %64 = icmp eq ptr %desc.i27, null
  br i1 %64, label %skip_dtor.i23, label %read_dtor.i28

read_dtor.i28:                                    ; preds = %lookup_desc.i24
  %dtorp.i29 = getelementptr inbounds nuw i8, ptr %desc.i27, i64 16
  %dtor.i30 = load ptr, ptr %dtorp.i29, align 8
  %65 = icmp eq ptr %dtor.i30, null
  br i1 %65, label %skip_dtor.i23, label %call_dtor.i31

call_dtor.i31:                                    ; preds = %read_dtor.i28
  tail call void %dtor.i30(ptr nonnull %28)
  br label %skip_dtor.i23

skip_dtor.i23:                                    ; preds = %call_dtor.i31, %read_dtor.i28, %lookup_desc.i24, %do_free.i20
  tail call void @bucle_pool_free(ptr %hdr.i17)
  br label %bucle_arc_release.exit32

bucle_arc_release.exit32:                         ; preds = %bucle_arc_release.exit16, %skip_dtor.i23
  %hdr.i33 = getelementptr i8, ptr %21, i64 -16
  %rc.i34 = load i64, ptr %hdr.i33, align 4
  %rc1.i35 = add i64 %rc.i34, -1
  store i64 %rc1.i35, ptr %hdr.i33, align 4
  %66 = icmp eq i64 %rc1.i35, 0
  br i1 %66, label %do_free.i36, label %bucle_arc_release.exit48

do_free.i36:                                      ; preds = %bucle_arc_release.exit32
  %tidp.i37 = getelementptr i8, ptr %21, i64 -8
  %tid.i38 = load i32, ptr %tidp.i37, align 4
  %67 = add i32 %tid.i38, -1
  %68 = icmp ult i32 %67, 63
  br i1 %68, label %lookup_desc.i40, label %skip_dtor.i39

lookup_desc.i40:                                  ; preds = %do_free.i36
  %idx.i41 = zext nneg i32 %tid.i38 to i64
  %slot.i42 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i41
  %desc.i43 = load ptr, ptr %slot.i42, align 8
  %69 = icmp eq ptr %desc.i43, null
  br i1 %69, label %skip_dtor.i39, label %read_dtor.i44

read_dtor.i44:                                    ; preds = %lookup_desc.i40
  %dtorp.i45 = getelementptr inbounds nuw i8, ptr %desc.i43, i64 16
  %dtor.i46 = load ptr, ptr %dtorp.i45, align 8
  %70 = icmp eq ptr %dtor.i46, null
  br i1 %70, label %skip_dtor.i39, label %call_dtor.i47

call_dtor.i47:                                    ; preds = %read_dtor.i44
  tail call void %dtor.i46(ptr nonnull %21)
  br label %skip_dtor.i39

skip_dtor.i39:                                    ; preds = %call_dtor.i47, %read_dtor.i44, %lookup_desc.i40, %do_free.i36
  tail call void @bucle_pool_free(ptr %hdr.i33)
  br label %bucle_arc_release.exit48

bucle_arc_release.exit48:                         ; preds = %bucle_arc_release.exit32, %skip_dtor.i39
  %hdr.i49 = getelementptr i8, ptr %14, i64 -16
  %rc.i50 = load i64, ptr %hdr.i49, align 4
  %rc1.i51 = add i64 %rc.i50, -1
  store i64 %rc1.i51, ptr %hdr.i49, align 4
  %71 = icmp eq i64 %rc1.i51, 0
  br i1 %71, label %do_free.i52, label %bucle_arc_release.exit64

do_free.i52:                                      ; preds = %bucle_arc_release.exit48
  %tidp.i53 = getelementptr i8, ptr %14, i64 -8
  %tid.i54 = load i32, ptr %tidp.i53, align 4
  %72 = add i32 %tid.i54, -1
  %73 = icmp ult i32 %72, 63
  br i1 %73, label %lookup_desc.i56, label %skip_dtor.i55

lookup_desc.i56:                                  ; preds = %do_free.i52
  %idx.i57 = zext nneg i32 %tid.i54 to i64
  %slot.i58 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i57
  %desc.i59 = load ptr, ptr %slot.i58, align 8
  %74 = icmp eq ptr %desc.i59, null
  br i1 %74, label %skip_dtor.i55, label %read_dtor.i60

read_dtor.i60:                                    ; preds = %lookup_desc.i56
  %dtorp.i61 = getelementptr inbounds nuw i8, ptr %desc.i59, i64 16
  %dtor.i62 = load ptr, ptr %dtorp.i61, align 8
  %75 = icmp eq ptr %dtor.i62, null
  br i1 %75, label %skip_dtor.i55, label %call_dtor.i63

call_dtor.i63:                                    ; preds = %read_dtor.i60
  tail call void %dtor.i62(ptr nonnull %14)
  br label %skip_dtor.i55

skip_dtor.i55:                                    ; preds = %call_dtor.i63, %read_dtor.i60, %lookup_desc.i56, %do_free.i52
  tail call void @bucle_pool_free(ptr %hdr.i49)
  br label %bucle_arc_release.exit64

bucle_arc_release.exit64:                         ; preds = %bucle_arc_release.exit48, %skip_dtor.i55
  %hdr.i65 = getelementptr i8, ptr %7, i64 -16
  %rc.i66 = load i64, ptr %hdr.i65, align 4
  %rc1.i67 = add i64 %rc.i66, -1
  store i64 %rc1.i67, ptr %hdr.i65, align 4
  %76 = icmp eq i64 %rc1.i67, 0
  br i1 %76, label %do_free.i68, label %bucle_arc_release.exit80

do_free.i68:                                      ; preds = %bucle_arc_release.exit64
  %tidp.i69 = getelementptr i8, ptr %7, i64 -8
  %tid.i70 = load i32, ptr %tidp.i69, align 4
  %77 = add i32 %tid.i70, -1
  %78 = icmp ult i32 %77, 63
  br i1 %78, label %lookup_desc.i72, label %skip_dtor.i71

lookup_desc.i72:                                  ; preds = %do_free.i68
  %idx.i73 = zext nneg i32 %tid.i70 to i64
  %slot.i74 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i73
  %desc.i75 = load ptr, ptr %slot.i74, align 8
  %79 = icmp eq ptr %desc.i75, null
  br i1 %79, label %skip_dtor.i71, label %read_dtor.i76

read_dtor.i76:                                    ; preds = %lookup_desc.i72
  %dtorp.i77 = getelementptr inbounds nuw i8, ptr %desc.i75, i64 16
  %dtor.i78 = load ptr, ptr %dtorp.i77, align 8
  %80 = icmp eq ptr %dtor.i78, null
  br i1 %80, label %skip_dtor.i71, label %call_dtor.i79

call_dtor.i79:                                    ; preds = %read_dtor.i76
  tail call void %dtor.i78(ptr nonnull %7)
  br label %skip_dtor.i71

skip_dtor.i71:                                    ; preds = %call_dtor.i79, %read_dtor.i76, %lookup_desc.i72, %do_free.i68
  tail call void @bucle_pool_free(ptr %hdr.i65)
  br label %bucle_arc_release.exit80

bucle_arc_release.exit80:                         ; preds = %bucle_arc_release.exit64, %skip_dtor.i71
  %81 = load i64, ptr @__bucle.src.1.i, align 8
  %82 = mul i64 %81, %81
  %83 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %82)
  %84 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.215, i64 1)
  %85 = getelementptr inbounds nuw i8, ptr %84, i64 16
  %86 = load ptr, ptr %85, align 8, !tbaa !18
  %87 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.28, ptr noundef %86) #27
  %88 = load i64, ptr @__bucle.src.1.b, align 8
  %89 = mul i64 %88, %88
  %90 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %89)
  %91 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.215, i64 1)
  %92 = getelementptr inbounds nuw i8, ptr %91, i64 16
  %93 = load ptr, ptr %92, align 8, !tbaa !18
  %94 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.28, ptr noundef %93) #27
  %95 = load i64, ptr @__bucle.src.2.si, align 8
  %96 = mul i64 %95, %95
  %97 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %96)
  %98 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.215, i64 1)
  %99 = getelementptr inbounds nuw i8, ptr %98, i64 16
  %100 = load ptr, ptr %99, align 8, !tbaa !18
  %101 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.28, ptr noundef %100) #27
  %102 = load i64, ptr @__bucle.src.1.w, align 8
  %103 = mul i64 %102, %102
  %104 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %103)
  %105 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.215, i64 1)
  %106 = getelementptr inbounds nuw i8, ptr %105, i64 16
  %107 = load ptr, ptr %106, align 8, !tbaa !18
  %108 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.28, ptr noundef %107) #27
  %109 = load i64, ptr @__bucle.src.2.lw, align 8
  %110 = mul i64 %109, %109
  %111 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %110)
  %112 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.215, i64 1)
  %113 = getelementptr inbounds nuw i8, ptr %112, i64 16
  %114 = load ptr, ptr %113, align 8, !tbaa !18
  %115 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.28, ptr noundef %114) #27
  %116 = load i64, ptr @__bucle.src.1.t, align 8
  %117 = mul i64 %116, %116
  %118 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %117)
  %119 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.215, i64 1)
  %120 = getelementptr inbounds nuw i8, ptr %119, i64 16
  %121 = load ptr, ptr %120, align 8, !tbaa !18
  %122 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.28, ptr noundef %121) #27
  %123 = load double, ptr @__bucle.src.1.r, align 8
  %124 = fmul double %123, %123
  %125 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.f64, double %124)
  %putchar.i81 = tail call i32 @putchar(i32 10)
  %hdr.i82 = getelementptr i8, ptr %119, i64 -16
  %rc.i83 = load i64, ptr %hdr.i82, align 8
  %rc1.i84 = add i64 %rc.i83, -1
  store i64 %rc1.i84, ptr %hdr.i82, align 8
  %126 = icmp eq i64 %rc1.i84, 0
  br i1 %126, label %do_free.i85, label %bucle_arc_release.exit97

do_free.i85:                                      ; preds = %bucle_arc_release.exit80
  %tidp.i86 = getelementptr i8, ptr %119, i64 -8
  %tid.i87 = load i32, ptr %tidp.i86, align 4
  %127 = add i32 %tid.i87, -1
  %128 = icmp ult i32 %127, 63
  br i1 %128, label %lookup_desc.i89, label %skip_dtor.i88

lookup_desc.i89:                                  ; preds = %do_free.i85
  %idx.i90 = zext nneg i32 %tid.i87 to i64
  %slot.i91 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i90
  %desc.i92 = load ptr, ptr %slot.i91, align 8
  %129 = icmp eq ptr %desc.i92, null
  br i1 %129, label %skip_dtor.i88, label %read_dtor.i93

read_dtor.i93:                                    ; preds = %lookup_desc.i89
  %dtorp.i94 = getelementptr inbounds nuw i8, ptr %desc.i92, i64 16
  %dtor.i95 = load ptr, ptr %dtorp.i94, align 8
  %130 = icmp eq ptr %dtor.i95, null
  br i1 %130, label %skip_dtor.i88, label %call_dtor.i96

call_dtor.i96:                                    ; preds = %read_dtor.i93
  tail call void %dtor.i95(ptr nonnull %119)
  br label %skip_dtor.i88

skip_dtor.i88:                                    ; preds = %call_dtor.i96, %read_dtor.i93, %lookup_desc.i89, %do_free.i85
  tail call void @bucle_pool_free(ptr %hdr.i82)
  br label %bucle_arc_release.exit97

bucle_arc_release.exit97:                         ; preds = %bucle_arc_release.exit80, %skip_dtor.i88
  %hdr.i98 = getelementptr i8, ptr %112, i64 -16
  %rc.i99 = load i64, ptr %hdr.i98, align 4
  %rc1.i100 = add i64 %rc.i99, -1
  store i64 %rc1.i100, ptr %hdr.i98, align 4
  %131 = icmp eq i64 %rc1.i100, 0
  br i1 %131, label %do_free.i101, label %bucle_arc_release.exit113

do_free.i101:                                     ; preds = %bucle_arc_release.exit97
  %tidp.i102 = getelementptr i8, ptr %112, i64 -8
  %tid.i103 = load i32, ptr %tidp.i102, align 4
  %132 = add i32 %tid.i103, -1
  %133 = icmp ult i32 %132, 63
  br i1 %133, label %lookup_desc.i105, label %skip_dtor.i104

lookup_desc.i105:                                 ; preds = %do_free.i101
  %idx.i106 = zext nneg i32 %tid.i103 to i64
  %slot.i107 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i106
  %desc.i108 = load ptr, ptr %slot.i107, align 8
  %134 = icmp eq ptr %desc.i108, null
  br i1 %134, label %skip_dtor.i104, label %read_dtor.i109

read_dtor.i109:                                   ; preds = %lookup_desc.i105
  %dtorp.i110 = getelementptr inbounds nuw i8, ptr %desc.i108, i64 16
  %dtor.i111 = load ptr, ptr %dtorp.i110, align 8
  %135 = icmp eq ptr %dtor.i111, null
  br i1 %135, label %skip_dtor.i104, label %call_dtor.i112

call_dtor.i112:                                   ; preds = %read_dtor.i109
  tail call void %dtor.i111(ptr nonnull %112)
  br label %skip_dtor.i104

skip_dtor.i104:                                   ; preds = %call_dtor.i112, %read_dtor.i109, %lookup_desc.i105, %do_free.i101
  tail call void @bucle_pool_free(ptr %hdr.i98)
  br label %bucle_arc_release.exit113

bucle_arc_release.exit113:                        ; preds = %bucle_arc_release.exit97, %skip_dtor.i104
  %hdr.i114 = getelementptr i8, ptr %105, i64 -16
  %rc.i115 = load i64, ptr %hdr.i114, align 4
  %rc1.i116 = add i64 %rc.i115, -1
  store i64 %rc1.i116, ptr %hdr.i114, align 4
  %136 = icmp eq i64 %rc1.i116, 0
  br i1 %136, label %do_free.i117, label %bucle_arc_release.exit129

do_free.i117:                                     ; preds = %bucle_arc_release.exit113
  %tidp.i118 = getelementptr i8, ptr %105, i64 -8
  %tid.i119 = load i32, ptr %tidp.i118, align 4
  %137 = add i32 %tid.i119, -1
  %138 = icmp ult i32 %137, 63
  br i1 %138, label %lookup_desc.i121, label %skip_dtor.i120

lookup_desc.i121:                                 ; preds = %do_free.i117
  %idx.i122 = zext nneg i32 %tid.i119 to i64
  %slot.i123 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i122
  %desc.i124 = load ptr, ptr %slot.i123, align 8
  %139 = icmp eq ptr %desc.i124, null
  br i1 %139, label %skip_dtor.i120, label %read_dtor.i125

read_dtor.i125:                                   ; preds = %lookup_desc.i121
  %dtorp.i126 = getelementptr inbounds nuw i8, ptr %desc.i124, i64 16
  %dtor.i127 = load ptr, ptr %dtorp.i126, align 8
  %140 = icmp eq ptr %dtor.i127, null
  br i1 %140, label %skip_dtor.i120, label %call_dtor.i128

call_dtor.i128:                                   ; preds = %read_dtor.i125
  tail call void %dtor.i127(ptr nonnull %105)
  br label %skip_dtor.i120

skip_dtor.i120:                                   ; preds = %call_dtor.i128, %read_dtor.i125, %lookup_desc.i121, %do_free.i117
  tail call void @bucle_pool_free(ptr %hdr.i114)
  br label %bucle_arc_release.exit129

bucle_arc_release.exit129:                        ; preds = %bucle_arc_release.exit113, %skip_dtor.i120
  %hdr.i130 = getelementptr i8, ptr %98, i64 -16
  %rc.i131 = load i64, ptr %hdr.i130, align 4
  %rc1.i132 = add i64 %rc.i131, -1
  store i64 %rc1.i132, ptr %hdr.i130, align 4
  %141 = icmp eq i64 %rc1.i132, 0
  br i1 %141, label %do_free.i133, label %bucle_arc_release.exit145

do_free.i133:                                     ; preds = %bucle_arc_release.exit129
  %tidp.i134 = getelementptr i8, ptr %98, i64 -8
  %tid.i135 = load i32, ptr %tidp.i134, align 4
  %142 = add i32 %tid.i135, -1
  %143 = icmp ult i32 %142, 63
  br i1 %143, label %lookup_desc.i137, label %skip_dtor.i136

lookup_desc.i137:                                 ; preds = %do_free.i133
  %idx.i138 = zext nneg i32 %tid.i135 to i64
  %slot.i139 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i138
  %desc.i140 = load ptr, ptr %slot.i139, align 8
  %144 = icmp eq ptr %desc.i140, null
  br i1 %144, label %skip_dtor.i136, label %read_dtor.i141

read_dtor.i141:                                   ; preds = %lookup_desc.i137
  %dtorp.i142 = getelementptr inbounds nuw i8, ptr %desc.i140, i64 16
  %dtor.i143 = load ptr, ptr %dtorp.i142, align 8
  %145 = icmp eq ptr %dtor.i143, null
  br i1 %145, label %skip_dtor.i136, label %call_dtor.i144

call_dtor.i144:                                   ; preds = %read_dtor.i141
  tail call void %dtor.i143(ptr nonnull %98)
  br label %skip_dtor.i136

skip_dtor.i136:                                   ; preds = %call_dtor.i144, %read_dtor.i141, %lookup_desc.i137, %do_free.i133
  tail call void @bucle_pool_free(ptr %hdr.i130)
  br label %bucle_arc_release.exit145

bucle_arc_release.exit145:                        ; preds = %bucle_arc_release.exit129, %skip_dtor.i136
  %hdr.i146 = getelementptr i8, ptr %91, i64 -16
  %rc.i147 = load i64, ptr %hdr.i146, align 4
  %rc1.i148 = add i64 %rc.i147, -1
  store i64 %rc1.i148, ptr %hdr.i146, align 4
  %146 = icmp eq i64 %rc1.i148, 0
  br i1 %146, label %do_free.i149, label %bucle_arc_release.exit161

do_free.i149:                                     ; preds = %bucle_arc_release.exit145
  %tidp.i150 = getelementptr i8, ptr %91, i64 -8
  %tid.i151 = load i32, ptr %tidp.i150, align 4
  %147 = add i32 %tid.i151, -1
  %148 = icmp ult i32 %147, 63
  br i1 %148, label %lookup_desc.i153, label %skip_dtor.i152

lookup_desc.i153:                                 ; preds = %do_free.i149
  %idx.i154 = zext nneg i32 %tid.i151 to i64
  %slot.i155 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i154
  %desc.i156 = load ptr, ptr %slot.i155, align 8
  %149 = icmp eq ptr %desc.i156, null
  br i1 %149, label %skip_dtor.i152, label %read_dtor.i157

read_dtor.i157:                                   ; preds = %lookup_desc.i153
  %dtorp.i158 = getelementptr inbounds nuw i8, ptr %desc.i156, i64 16
  %dtor.i159 = load ptr, ptr %dtorp.i158, align 8
  %150 = icmp eq ptr %dtor.i159, null
  br i1 %150, label %skip_dtor.i152, label %call_dtor.i160

call_dtor.i160:                                   ; preds = %read_dtor.i157
  tail call void %dtor.i159(ptr nonnull %91)
  br label %skip_dtor.i152

skip_dtor.i152:                                   ; preds = %call_dtor.i160, %read_dtor.i157, %lookup_desc.i153, %do_free.i149
  tail call void @bucle_pool_free(ptr %hdr.i146)
  br label %bucle_arc_release.exit161

bucle_arc_release.exit161:                        ; preds = %bucle_arc_release.exit145, %skip_dtor.i152
  %hdr.i162 = getelementptr i8, ptr %84, i64 -16
  %rc.i163 = load i64, ptr %hdr.i162, align 4
  %rc1.i164 = add i64 %rc.i163, -1
  store i64 %rc1.i164, ptr %hdr.i162, align 4
  %151 = icmp eq i64 %rc1.i164, 0
  br i1 %151, label %do_free.i165, label %bucle_arc_release.exit177

do_free.i165:                                     ; preds = %bucle_arc_release.exit161
  %tidp.i166 = getelementptr i8, ptr %84, i64 -8
  %tid.i167 = load i32, ptr %tidp.i166, align 4
  %152 = add i32 %tid.i167, -1
  %153 = icmp ult i32 %152, 63
  br i1 %153, label %lookup_desc.i169, label %skip_dtor.i168

lookup_desc.i169:                                 ; preds = %do_free.i165
  %idx.i170 = zext nneg i32 %tid.i167 to i64
  %slot.i171 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i170
  %desc.i172 = load ptr, ptr %slot.i171, align 8
  %154 = icmp eq ptr %desc.i172, null
  br i1 %154, label %skip_dtor.i168, label %read_dtor.i173

read_dtor.i173:                                   ; preds = %lookup_desc.i169
  %dtorp.i174 = getelementptr inbounds nuw i8, ptr %desc.i172, i64 16
  %dtor.i175 = load ptr, ptr %dtorp.i174, align 8
  %155 = icmp eq ptr %dtor.i175, null
  br i1 %155, label %skip_dtor.i168, label %call_dtor.i176

call_dtor.i176:                                   ; preds = %read_dtor.i173
  tail call void %dtor.i175(ptr nonnull %84)
  br label %skip_dtor.i168

skip_dtor.i168:                                   ; preds = %call_dtor.i176, %read_dtor.i173, %lookup_desc.i169, %do_free.i165
  tail call void @bucle_pool_free(ptr %hdr.i162)
  br label %bucle_arc_release.exit177

bucle_arc_release.exit177:                        ; preds = %bucle_arc_release.exit161, %skip_dtor.i168
  %156 = load i64, ptr @__bucle.src.1.i, align 8
  %157 = sitofp i64 %156 to double
  %158 = fptosi double %157 to i64
  %159 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %158)
  %160 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.215, i64 1)
  %161 = getelementptr inbounds nuw i8, ptr %160, i64 16
  %162 = load ptr, ptr %161, align 8, !tbaa !18
  %163 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.28, ptr noundef %162) #27
  %164 = load i64, ptr @__bucle.src.1.b, align 8
  %165 = sitofp i64 %164 to double
  %166 = fptosi double %165 to i64
  %167 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %166)
  %168 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.215, i64 1)
  %169 = getelementptr inbounds nuw i8, ptr %168, i64 16
  %170 = load ptr, ptr %169, align 8, !tbaa !18
  %171 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.28, ptr noundef %170) #27
  %172 = load i64, ptr @__bucle.src.2.si, align 8
  %173 = sitofp i64 %172 to double
  %174 = fptosi double %173 to i64
  %175 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %174)
  %176 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.215, i64 1)
  %177 = getelementptr inbounds nuw i8, ptr %176, i64 16
  %178 = load ptr, ptr %177, align 8, !tbaa !18
  %179 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.28, ptr noundef %178) #27
  %180 = load i64, ptr @__bucle.src.1.w, align 8
  %181 = sitofp i64 %180 to double
  %182 = fptosi double %181 to i64
  %183 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %182)
  %184 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.215, i64 1)
  %185 = getelementptr inbounds nuw i8, ptr %184, i64 16
  %186 = load ptr, ptr %185, align 8, !tbaa !18
  %187 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.28, ptr noundef %186) #27
  %188 = load i64, ptr @__bucle.src.2.lw, align 8
  %189 = sitofp i64 %188 to double
  %190 = fptosi double %189 to i64
  %191 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %190)
  %192 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.215, i64 1)
  %193 = getelementptr inbounds nuw i8, ptr %192, i64 16
  %194 = load ptr, ptr %193, align 8, !tbaa !18
  %195 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.28, ptr noundef %194) #27
  %196 = load i64, ptr @__bucle.src.1.t, align 8
  %197 = sitofp i64 %196 to double
  %198 = fptosi double %197 to i64
  %199 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %198)
  %200 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.215, i64 1)
  %201 = getelementptr inbounds nuw i8, ptr %200, i64 16
  %202 = load ptr, ptr %201, align 8, !tbaa !18
  %203 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.28, ptr noundef %202) #27
  %204 = load double, ptr @__bucle.src.1.r, align 8
  %205 = fptosi double %204 to i64
  %206 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %205)
  %putchar.i178 = tail call i32 @putchar(i32 10)
  %hdr.i179 = getelementptr i8, ptr %200, i64 -16
  %rc.i180 = load i64, ptr %hdr.i179, align 8
  %rc1.i181 = add i64 %rc.i180, -1
  store i64 %rc1.i181, ptr %hdr.i179, align 8
  %207 = icmp eq i64 %rc1.i181, 0
  br i1 %207, label %do_free.i182, label %bucle_arc_release.exit194

do_free.i182:                                     ; preds = %bucle_arc_release.exit177
  %tidp.i183 = getelementptr i8, ptr %200, i64 -8
  %tid.i184 = load i32, ptr %tidp.i183, align 4
  %208 = add i32 %tid.i184, -1
  %209 = icmp ult i32 %208, 63
  br i1 %209, label %lookup_desc.i186, label %skip_dtor.i185

lookup_desc.i186:                                 ; preds = %do_free.i182
  %idx.i187 = zext nneg i32 %tid.i184 to i64
  %slot.i188 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i187
  %desc.i189 = load ptr, ptr %slot.i188, align 8
  %210 = icmp eq ptr %desc.i189, null
  br i1 %210, label %skip_dtor.i185, label %read_dtor.i190

read_dtor.i190:                                   ; preds = %lookup_desc.i186
  %dtorp.i191 = getelementptr inbounds nuw i8, ptr %desc.i189, i64 16
  %dtor.i192 = load ptr, ptr %dtorp.i191, align 8
  %211 = icmp eq ptr %dtor.i192, null
  br i1 %211, label %skip_dtor.i185, label %call_dtor.i193

call_dtor.i193:                                   ; preds = %read_dtor.i190
  tail call void %dtor.i192(ptr nonnull %200)
  br label %skip_dtor.i185

skip_dtor.i185:                                   ; preds = %call_dtor.i193, %read_dtor.i190, %lookup_desc.i186, %do_free.i182
  tail call void @bucle_pool_free(ptr %hdr.i179)
  br label %bucle_arc_release.exit194

bucle_arc_release.exit194:                        ; preds = %bucle_arc_release.exit177, %skip_dtor.i185
  %hdr.i195 = getelementptr i8, ptr %192, i64 -16
  %rc.i196 = load i64, ptr %hdr.i195, align 4
  %rc1.i197 = add i64 %rc.i196, -1
  store i64 %rc1.i197, ptr %hdr.i195, align 4
  %212 = icmp eq i64 %rc1.i197, 0
  br i1 %212, label %do_free.i198, label %bucle_arc_release.exit210

do_free.i198:                                     ; preds = %bucle_arc_release.exit194
  %tidp.i199 = getelementptr i8, ptr %192, i64 -8
  %tid.i200 = load i32, ptr %tidp.i199, align 4
  %213 = add i32 %tid.i200, -1
  %214 = icmp ult i32 %213, 63
  br i1 %214, label %lookup_desc.i202, label %skip_dtor.i201

lookup_desc.i202:                                 ; preds = %do_free.i198
  %idx.i203 = zext nneg i32 %tid.i200 to i64
  %slot.i204 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i203
  %desc.i205 = load ptr, ptr %slot.i204, align 8
  %215 = icmp eq ptr %desc.i205, null
  br i1 %215, label %skip_dtor.i201, label %read_dtor.i206

read_dtor.i206:                                   ; preds = %lookup_desc.i202
  %dtorp.i207 = getelementptr inbounds nuw i8, ptr %desc.i205, i64 16
  %dtor.i208 = load ptr, ptr %dtorp.i207, align 8
  %216 = icmp eq ptr %dtor.i208, null
  br i1 %216, label %skip_dtor.i201, label %call_dtor.i209

call_dtor.i209:                                   ; preds = %read_dtor.i206
  tail call void %dtor.i208(ptr nonnull %192)
  br label %skip_dtor.i201

skip_dtor.i201:                                   ; preds = %call_dtor.i209, %read_dtor.i206, %lookup_desc.i202, %do_free.i198
  tail call void @bucle_pool_free(ptr %hdr.i195)
  br label %bucle_arc_release.exit210

bucle_arc_release.exit210:                        ; preds = %bucle_arc_release.exit194, %skip_dtor.i201
  %hdr.i211 = getelementptr i8, ptr %184, i64 -16
  %rc.i212 = load i64, ptr %hdr.i211, align 4
  %rc1.i213 = add i64 %rc.i212, -1
  store i64 %rc1.i213, ptr %hdr.i211, align 4
  %217 = icmp eq i64 %rc1.i213, 0
  br i1 %217, label %do_free.i214, label %bucle_arc_release.exit226

do_free.i214:                                     ; preds = %bucle_arc_release.exit210
  %tidp.i215 = getelementptr i8, ptr %184, i64 -8
  %tid.i216 = load i32, ptr %tidp.i215, align 4
  %218 = add i32 %tid.i216, -1
  %219 = icmp ult i32 %218, 63
  br i1 %219, label %lookup_desc.i218, label %skip_dtor.i217

lookup_desc.i218:                                 ; preds = %do_free.i214
  %idx.i219 = zext nneg i32 %tid.i216 to i64
  %slot.i220 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i219
  %desc.i221 = load ptr, ptr %slot.i220, align 8
  %220 = icmp eq ptr %desc.i221, null
  br i1 %220, label %skip_dtor.i217, label %read_dtor.i222

read_dtor.i222:                                   ; preds = %lookup_desc.i218
  %dtorp.i223 = getelementptr inbounds nuw i8, ptr %desc.i221, i64 16
  %dtor.i224 = load ptr, ptr %dtorp.i223, align 8
  %221 = icmp eq ptr %dtor.i224, null
  br i1 %221, label %skip_dtor.i217, label %call_dtor.i225

call_dtor.i225:                                   ; preds = %read_dtor.i222
  tail call void %dtor.i224(ptr nonnull %184)
  br label %skip_dtor.i217

skip_dtor.i217:                                   ; preds = %call_dtor.i225, %read_dtor.i222, %lookup_desc.i218, %do_free.i214
  tail call void @bucle_pool_free(ptr %hdr.i211)
  br label %bucle_arc_release.exit226

bucle_arc_release.exit226:                        ; preds = %bucle_arc_release.exit210, %skip_dtor.i217
  %hdr.i227 = getelementptr i8, ptr %176, i64 -16
  %rc.i228 = load i64, ptr %hdr.i227, align 4
  %rc1.i229 = add i64 %rc.i228, -1
  store i64 %rc1.i229, ptr %hdr.i227, align 4
  %222 = icmp eq i64 %rc1.i229, 0
  br i1 %222, label %do_free.i230, label %bucle_arc_release.exit242

do_free.i230:                                     ; preds = %bucle_arc_release.exit226
  %tidp.i231 = getelementptr i8, ptr %176, i64 -8
  %tid.i232 = load i32, ptr %tidp.i231, align 4
  %223 = add i32 %tid.i232, -1
  %224 = icmp ult i32 %223, 63
  br i1 %224, label %lookup_desc.i234, label %skip_dtor.i233

lookup_desc.i234:                                 ; preds = %do_free.i230
  %idx.i235 = zext nneg i32 %tid.i232 to i64
  %slot.i236 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i235
  %desc.i237 = load ptr, ptr %slot.i236, align 8
  %225 = icmp eq ptr %desc.i237, null
  br i1 %225, label %skip_dtor.i233, label %read_dtor.i238

read_dtor.i238:                                   ; preds = %lookup_desc.i234
  %dtorp.i239 = getelementptr inbounds nuw i8, ptr %desc.i237, i64 16
  %dtor.i240 = load ptr, ptr %dtorp.i239, align 8
  %226 = icmp eq ptr %dtor.i240, null
  br i1 %226, label %skip_dtor.i233, label %call_dtor.i241

call_dtor.i241:                                   ; preds = %read_dtor.i238
  tail call void %dtor.i240(ptr nonnull %176)
  br label %skip_dtor.i233

skip_dtor.i233:                                   ; preds = %call_dtor.i241, %read_dtor.i238, %lookup_desc.i234, %do_free.i230
  tail call void @bucle_pool_free(ptr %hdr.i227)
  br label %bucle_arc_release.exit242

bucle_arc_release.exit242:                        ; preds = %bucle_arc_release.exit226, %skip_dtor.i233
  %hdr.i243 = getelementptr i8, ptr %168, i64 -16
  %rc.i244 = load i64, ptr %hdr.i243, align 4
  %rc1.i245 = add i64 %rc.i244, -1
  store i64 %rc1.i245, ptr %hdr.i243, align 4
  %227 = icmp eq i64 %rc1.i245, 0
  br i1 %227, label %do_free.i246, label %bucle_arc_release.exit258

do_free.i246:                                     ; preds = %bucle_arc_release.exit242
  %tidp.i247 = getelementptr i8, ptr %168, i64 -8
  %tid.i248 = load i32, ptr %tidp.i247, align 4
  %228 = add i32 %tid.i248, -1
  %229 = icmp ult i32 %228, 63
  br i1 %229, label %lookup_desc.i250, label %skip_dtor.i249

lookup_desc.i250:                                 ; preds = %do_free.i246
  %idx.i251 = zext nneg i32 %tid.i248 to i64
  %slot.i252 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i251
  %desc.i253 = load ptr, ptr %slot.i252, align 8
  %230 = icmp eq ptr %desc.i253, null
  br i1 %230, label %skip_dtor.i249, label %read_dtor.i254

read_dtor.i254:                                   ; preds = %lookup_desc.i250
  %dtorp.i255 = getelementptr inbounds nuw i8, ptr %desc.i253, i64 16
  %dtor.i256 = load ptr, ptr %dtorp.i255, align 8
  %231 = icmp eq ptr %dtor.i256, null
  br i1 %231, label %skip_dtor.i249, label %call_dtor.i257

call_dtor.i257:                                   ; preds = %read_dtor.i254
  tail call void %dtor.i256(ptr nonnull %168)
  br label %skip_dtor.i249

skip_dtor.i249:                                   ; preds = %call_dtor.i257, %read_dtor.i254, %lookup_desc.i250, %do_free.i246
  tail call void @bucle_pool_free(ptr %hdr.i243)
  br label %bucle_arc_release.exit258

bucle_arc_release.exit258:                        ; preds = %bucle_arc_release.exit242, %skip_dtor.i249
  %hdr.i259 = getelementptr i8, ptr %160, i64 -16
  %rc.i260 = load i64, ptr %hdr.i259, align 4
  %rc1.i261 = add i64 %rc.i260, -1
  store i64 %rc1.i261, ptr %hdr.i259, align 4
  %232 = icmp eq i64 %rc1.i261, 0
  br i1 %232, label %do_free.i262, label %bucle_arc_release.exit274

do_free.i262:                                     ; preds = %bucle_arc_release.exit258
  %tidp.i263 = getelementptr i8, ptr %160, i64 -8
  %tid.i264 = load i32, ptr %tidp.i263, align 4
  %233 = add i32 %tid.i264, -1
  %234 = icmp ult i32 %233, 63
  br i1 %234, label %lookup_desc.i266, label %skip_dtor.i265

lookup_desc.i266:                                 ; preds = %do_free.i262
  %idx.i267 = zext nneg i32 %tid.i264 to i64
  %slot.i268 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i267
  %desc.i269 = load ptr, ptr %slot.i268, align 8
  %235 = icmp eq ptr %desc.i269, null
  br i1 %235, label %skip_dtor.i265, label %read_dtor.i270

read_dtor.i270:                                   ; preds = %lookup_desc.i266
  %dtorp.i271 = getelementptr inbounds nuw i8, ptr %desc.i269, i64 16
  %dtor.i272 = load ptr, ptr %dtorp.i271, align 8
  %236 = icmp eq ptr %dtor.i272, null
  br i1 %236, label %skip_dtor.i265, label %call_dtor.i273

call_dtor.i273:                                   ; preds = %read_dtor.i270
  tail call void %dtor.i272(ptr nonnull %160)
  br label %skip_dtor.i265

skip_dtor.i265:                                   ; preds = %call_dtor.i273, %read_dtor.i270, %lookup_desc.i266, %do_free.i262
  tail call void @bucle_pool_free(ptr %hdr.i259)
  br label %bucle_arc_release.exit274

bucle_arc_release.exit274:                        ; preds = %bucle_arc_release.exit258, %skip_dtor.i265
  %237 = load i64, ptr @__bucle.src.1.i, align 8
  %238 = sitofp i64 %237 to double
  %239 = fptosi double %238 to i64
  %240 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %239)
  %241 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.215, i64 1)
  %242 = getelementptr inbounds nuw i8, ptr %241, i64 16
  %243 = load ptr, ptr %242, align 8, !tbaa !18
  %244 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.28, ptr noundef %243) #27
  %245 = load i64, ptr @__bucle.src.1.b, align 8
  %246 = sitofp i64 %245 to double
  %247 = fptosi double %246 to i64
  %248 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %247)
  %249 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.215, i64 1)
  %250 = getelementptr inbounds nuw i8, ptr %249, i64 16
  %251 = load ptr, ptr %250, align 8, !tbaa !18
  %252 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.28, ptr noundef %251) #27
  %253 = load i64, ptr @__bucle.src.2.si, align 8
  %254 = sitofp i64 %253 to double
  %255 = fptosi double %254 to i64
  %256 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %255)
  %257 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.215, i64 1)
  %258 = getelementptr inbounds nuw i8, ptr %257, i64 16
  %259 = load ptr, ptr %258, align 8, !tbaa !18
  %260 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.28, ptr noundef %259) #27
  %261 = load i64, ptr @__bucle.src.1.w, align 8
  %262 = sitofp i64 %261 to double
  %263 = fptosi double %262 to i64
  %264 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %263)
  %265 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.215, i64 1)
  %266 = getelementptr inbounds nuw i8, ptr %265, i64 16
  %267 = load ptr, ptr %266, align 8, !tbaa !18
  %268 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.28, ptr noundef %267) #27
  %269 = load i64, ptr @__bucle.src.2.lw, align 8
  %270 = sitofp i64 %269 to double
  %271 = fptosi double %270 to i64
  %272 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %271)
  %273 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.215, i64 1)
  %274 = getelementptr inbounds nuw i8, ptr %273, i64 16
  %275 = load ptr, ptr %274, align 8, !tbaa !18
  %276 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.28, ptr noundef %275) #27
  %277 = load i64, ptr @__bucle.src.1.t, align 8
  %278 = sitofp i64 %277 to double
  %279 = fptosi double %278 to i64
  %280 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %279)
  %281 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.215, i64 1)
  %282 = getelementptr inbounds nuw i8, ptr %281, i64 16
  %283 = load ptr, ptr %282, align 8, !tbaa !18
  %284 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.28, ptr noundef %283) #27
  %285 = load double, ptr @__bucle.src.1.r, align 8
  %286 = tail call double @llvm.round.f64(double %285)
  %287 = fptosi double %286 to i64
  %288 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %287)
  %putchar.i275 = tail call i32 @putchar(i32 10)
  %hdr.i276 = getelementptr i8, ptr %281, i64 -16
  %rc.i277 = load i64, ptr %hdr.i276, align 8
  %rc1.i278 = add i64 %rc.i277, -1
  store i64 %rc1.i278, ptr %hdr.i276, align 8
  %289 = icmp eq i64 %rc1.i278, 0
  br i1 %289, label %do_free.i279, label %bucle_arc_release.exit291

do_free.i279:                                     ; preds = %bucle_arc_release.exit274
  %tidp.i280 = getelementptr i8, ptr %281, i64 -8
  %tid.i281 = load i32, ptr %tidp.i280, align 4
  %290 = add i32 %tid.i281, -1
  %291 = icmp ult i32 %290, 63
  br i1 %291, label %lookup_desc.i283, label %skip_dtor.i282

lookup_desc.i283:                                 ; preds = %do_free.i279
  %idx.i284 = zext nneg i32 %tid.i281 to i64
  %slot.i285 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i284
  %desc.i286 = load ptr, ptr %slot.i285, align 8
  %292 = icmp eq ptr %desc.i286, null
  br i1 %292, label %skip_dtor.i282, label %read_dtor.i287

read_dtor.i287:                                   ; preds = %lookup_desc.i283
  %dtorp.i288 = getelementptr inbounds nuw i8, ptr %desc.i286, i64 16
  %dtor.i289 = load ptr, ptr %dtorp.i288, align 8
  %293 = icmp eq ptr %dtor.i289, null
  br i1 %293, label %skip_dtor.i282, label %call_dtor.i290

call_dtor.i290:                                   ; preds = %read_dtor.i287
  tail call void %dtor.i289(ptr nonnull %281)
  br label %skip_dtor.i282

skip_dtor.i282:                                   ; preds = %call_dtor.i290, %read_dtor.i287, %lookup_desc.i283, %do_free.i279
  tail call void @bucle_pool_free(ptr %hdr.i276)
  br label %bucle_arc_release.exit291

bucle_arc_release.exit291:                        ; preds = %bucle_arc_release.exit274, %skip_dtor.i282
  %hdr.i292 = getelementptr i8, ptr %273, i64 -16
  %rc.i293 = load i64, ptr %hdr.i292, align 4
  %rc1.i294 = add i64 %rc.i293, -1
  store i64 %rc1.i294, ptr %hdr.i292, align 4
  %294 = icmp eq i64 %rc1.i294, 0
  br i1 %294, label %do_free.i295, label %bucle_arc_release.exit307

do_free.i295:                                     ; preds = %bucle_arc_release.exit291
  %tidp.i296 = getelementptr i8, ptr %273, i64 -8
  %tid.i297 = load i32, ptr %tidp.i296, align 4
  %295 = add i32 %tid.i297, -1
  %296 = icmp ult i32 %295, 63
  br i1 %296, label %lookup_desc.i299, label %skip_dtor.i298

lookup_desc.i299:                                 ; preds = %do_free.i295
  %idx.i300 = zext nneg i32 %tid.i297 to i64
  %slot.i301 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i300
  %desc.i302 = load ptr, ptr %slot.i301, align 8
  %297 = icmp eq ptr %desc.i302, null
  br i1 %297, label %skip_dtor.i298, label %read_dtor.i303

read_dtor.i303:                                   ; preds = %lookup_desc.i299
  %dtorp.i304 = getelementptr inbounds nuw i8, ptr %desc.i302, i64 16
  %dtor.i305 = load ptr, ptr %dtorp.i304, align 8
  %298 = icmp eq ptr %dtor.i305, null
  br i1 %298, label %skip_dtor.i298, label %call_dtor.i306

call_dtor.i306:                                   ; preds = %read_dtor.i303
  tail call void %dtor.i305(ptr nonnull %273)
  br label %skip_dtor.i298

skip_dtor.i298:                                   ; preds = %call_dtor.i306, %read_dtor.i303, %lookup_desc.i299, %do_free.i295
  tail call void @bucle_pool_free(ptr %hdr.i292)
  br label %bucle_arc_release.exit307

bucle_arc_release.exit307:                        ; preds = %bucle_arc_release.exit291, %skip_dtor.i298
  %hdr.i308 = getelementptr i8, ptr %265, i64 -16
  %rc.i309 = load i64, ptr %hdr.i308, align 4
  %rc1.i310 = add i64 %rc.i309, -1
  store i64 %rc1.i310, ptr %hdr.i308, align 4
  %299 = icmp eq i64 %rc1.i310, 0
  br i1 %299, label %do_free.i311, label %bucle_arc_release.exit323

do_free.i311:                                     ; preds = %bucle_arc_release.exit307
  %tidp.i312 = getelementptr i8, ptr %265, i64 -8
  %tid.i313 = load i32, ptr %tidp.i312, align 4
  %300 = add i32 %tid.i313, -1
  %301 = icmp ult i32 %300, 63
  br i1 %301, label %lookup_desc.i315, label %skip_dtor.i314

lookup_desc.i315:                                 ; preds = %do_free.i311
  %idx.i316 = zext nneg i32 %tid.i313 to i64
  %slot.i317 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i316
  %desc.i318 = load ptr, ptr %slot.i317, align 8
  %302 = icmp eq ptr %desc.i318, null
  br i1 %302, label %skip_dtor.i314, label %read_dtor.i319

read_dtor.i319:                                   ; preds = %lookup_desc.i315
  %dtorp.i320 = getelementptr inbounds nuw i8, ptr %desc.i318, i64 16
  %dtor.i321 = load ptr, ptr %dtorp.i320, align 8
  %303 = icmp eq ptr %dtor.i321, null
  br i1 %303, label %skip_dtor.i314, label %call_dtor.i322

call_dtor.i322:                                   ; preds = %read_dtor.i319
  tail call void %dtor.i321(ptr nonnull %265)
  br label %skip_dtor.i314

skip_dtor.i314:                                   ; preds = %call_dtor.i322, %read_dtor.i319, %lookup_desc.i315, %do_free.i311
  tail call void @bucle_pool_free(ptr %hdr.i308)
  br label %bucle_arc_release.exit323

bucle_arc_release.exit323:                        ; preds = %bucle_arc_release.exit307, %skip_dtor.i314
  %hdr.i324 = getelementptr i8, ptr %257, i64 -16
  %rc.i325 = load i64, ptr %hdr.i324, align 4
  %rc1.i326 = add i64 %rc.i325, -1
  store i64 %rc1.i326, ptr %hdr.i324, align 4
  %304 = icmp eq i64 %rc1.i326, 0
  br i1 %304, label %do_free.i327, label %bucle_arc_release.exit339

do_free.i327:                                     ; preds = %bucle_arc_release.exit323
  %tidp.i328 = getelementptr i8, ptr %257, i64 -8
  %tid.i329 = load i32, ptr %tidp.i328, align 4
  %305 = add i32 %tid.i329, -1
  %306 = icmp ult i32 %305, 63
  br i1 %306, label %lookup_desc.i331, label %skip_dtor.i330

lookup_desc.i331:                                 ; preds = %do_free.i327
  %idx.i332 = zext nneg i32 %tid.i329 to i64
  %slot.i333 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i332
  %desc.i334 = load ptr, ptr %slot.i333, align 8
  %307 = icmp eq ptr %desc.i334, null
  br i1 %307, label %skip_dtor.i330, label %read_dtor.i335

read_dtor.i335:                                   ; preds = %lookup_desc.i331
  %dtorp.i336 = getelementptr inbounds nuw i8, ptr %desc.i334, i64 16
  %dtor.i337 = load ptr, ptr %dtorp.i336, align 8
  %308 = icmp eq ptr %dtor.i337, null
  br i1 %308, label %skip_dtor.i330, label %call_dtor.i338

call_dtor.i338:                                   ; preds = %read_dtor.i335
  tail call void %dtor.i337(ptr nonnull %257)
  br label %skip_dtor.i330

skip_dtor.i330:                                   ; preds = %call_dtor.i338, %read_dtor.i335, %lookup_desc.i331, %do_free.i327
  tail call void @bucle_pool_free(ptr %hdr.i324)
  br label %bucle_arc_release.exit339

bucle_arc_release.exit339:                        ; preds = %bucle_arc_release.exit323, %skip_dtor.i330
  %hdr.i340 = getelementptr i8, ptr %249, i64 -16
  %rc.i341 = load i64, ptr %hdr.i340, align 4
  %rc1.i342 = add i64 %rc.i341, -1
  store i64 %rc1.i342, ptr %hdr.i340, align 4
  %309 = icmp eq i64 %rc1.i342, 0
  br i1 %309, label %do_free.i343, label %bucle_arc_release.exit355

do_free.i343:                                     ; preds = %bucle_arc_release.exit339
  %tidp.i344 = getelementptr i8, ptr %249, i64 -8
  %tid.i345 = load i32, ptr %tidp.i344, align 4
  %310 = add i32 %tid.i345, -1
  %311 = icmp ult i32 %310, 63
  br i1 %311, label %lookup_desc.i347, label %skip_dtor.i346

lookup_desc.i347:                                 ; preds = %do_free.i343
  %idx.i348 = zext nneg i32 %tid.i345 to i64
  %slot.i349 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i348
  %desc.i350 = load ptr, ptr %slot.i349, align 8
  %312 = icmp eq ptr %desc.i350, null
  br i1 %312, label %skip_dtor.i346, label %read_dtor.i351

read_dtor.i351:                                   ; preds = %lookup_desc.i347
  %dtorp.i352 = getelementptr inbounds nuw i8, ptr %desc.i350, i64 16
  %dtor.i353 = load ptr, ptr %dtorp.i352, align 8
  %313 = icmp eq ptr %dtor.i353, null
  br i1 %313, label %skip_dtor.i346, label %call_dtor.i354

call_dtor.i354:                                   ; preds = %read_dtor.i351
  tail call void %dtor.i353(ptr nonnull %249)
  br label %skip_dtor.i346

skip_dtor.i346:                                   ; preds = %call_dtor.i354, %read_dtor.i351, %lookup_desc.i347, %do_free.i343
  tail call void @bucle_pool_free(ptr %hdr.i340)
  br label %bucle_arc_release.exit355

bucle_arc_release.exit355:                        ; preds = %bucle_arc_release.exit339, %skip_dtor.i346
  %hdr.i356 = getelementptr i8, ptr %241, i64 -16
  %rc.i357 = load i64, ptr %hdr.i356, align 4
  %rc1.i358 = add i64 %rc.i357, -1
  store i64 %rc1.i358, ptr %hdr.i356, align 4
  %314 = icmp eq i64 %rc1.i358, 0
  br i1 %314, label %do_free.i359, label %bucle_arc_release.exit371

do_free.i359:                                     ; preds = %bucle_arc_release.exit355
  %tidp.i360 = getelementptr i8, ptr %241, i64 -8
  %tid.i361 = load i32, ptr %tidp.i360, align 4
  %315 = add i32 %tid.i361, -1
  %316 = icmp ult i32 %315, 63
  br i1 %316, label %lookup_desc.i363, label %skip_dtor.i362

lookup_desc.i363:                                 ; preds = %do_free.i359
  %idx.i364 = zext nneg i32 %tid.i361 to i64
  %slot.i365 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i364
  %desc.i366 = load ptr, ptr %slot.i365, align 8
  %317 = icmp eq ptr %desc.i366, null
  br i1 %317, label %skip_dtor.i362, label %read_dtor.i367

read_dtor.i367:                                   ; preds = %lookup_desc.i363
  %dtorp.i368 = getelementptr inbounds nuw i8, ptr %desc.i366, i64 16
  %dtor.i369 = load ptr, ptr %dtorp.i368, align 8
  %318 = icmp eq ptr %dtor.i369, null
  br i1 %318, label %skip_dtor.i362, label %call_dtor.i370

call_dtor.i370:                                   ; preds = %read_dtor.i367
  tail call void %dtor.i369(ptr nonnull %241)
  br label %skip_dtor.i362

skip_dtor.i362:                                   ; preds = %call_dtor.i370, %read_dtor.i367, %lookup_desc.i363, %do_free.i359
  tail call void @bucle_pool_free(ptr %hdr.i356)
  br label %bucle_arc_release.exit371

bucle_arc_release.exit371:                        ; preds = %bucle_arc_release.exit355, %skip_dtor.i362
  %319 = load i64, ptr @__bucle.src.1.b, align 8
  %320 = sitofp i64 %319 to double
  %321 = tail call noundef double @llvm.sqrt.f64(double %320)
  %322 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.f64, double %321)
  %323 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.215, i64 1)
  %324 = getelementptr inbounds nuw i8, ptr %323, i64 16
  %325 = load ptr, ptr %324, align 8, !tbaa !18
  %326 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.28, ptr noundef %325) #27
  %327 = load i64, ptr @__bucle.src.1.w, align 8
  %328 = sitofp i64 %327 to double
  %329 = tail call noundef double @llvm.sqrt.f64(double %328)
  %330 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.f64, double %329)
  %331 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.215, i64 1)
  %332 = getelementptr inbounds nuw i8, ptr %331, i64 16
  %333 = load ptr, ptr %332, align 8, !tbaa !18
  %334 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.28, ptr noundef %333) #27
  %335 = load i64, ptr @__bucle.src.2.lw, align 8
  %336 = sitofp i64 %335 to double
  %337 = tail call noundef double @llvm.sqrt.f64(double %336)
  %338 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.f64, double %337)
  %339 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.215, i64 1)
  %340 = getelementptr inbounds nuw i8, ptr %339, i64 16
  %341 = load ptr, ptr %340, align 8, !tbaa !18
  %342 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.28, ptr noundef %341) #27
  %343 = load i64, ptr @__bucle.src.1.t, align 8
  %344 = sitofp i64 %343 to double
  %345 = tail call noundef double @llvm.sqrt.f64(double %344)
  %346 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.f64, double %345)
  %347 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.215, i64 1)
  %348 = getelementptr inbounds nuw i8, ptr %347, i64 16
  %349 = load ptr, ptr %348, align 8, !tbaa !18
  %350 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.28, ptr noundef %349) #27
  %351 = load ptr, ptr @__bucle.src.1.g, align 8
  %352 = tail call double %351()
  %353 = tail call noundef double @llvm.sqrt.f64(double %352)
  %354 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.f64, double %353)
  %putchar.i372 = tail call i32 @putchar(i32 10)
  %hdr.i373 = getelementptr i8, ptr %347, i64 -16
  %rc.i374 = load i64, ptr %hdr.i373, align 8
  %rc1.i375 = add i64 %rc.i374, -1
  store i64 %rc1.i375, ptr %hdr.i373, align 8
  %355 = icmp eq i64 %rc1.i375, 0
  br i1 %355, label %do_free.i376, label %bucle_arc_release.exit388

do_free.i376:                                     ; preds = %bucle_arc_release.exit371
  %tidp.i377 = getelementptr i8, ptr %347, i64 -8
  %tid.i378 = load i32, ptr %tidp.i377, align 4
  %356 = add i32 %tid.i378, -1
  %357 = icmp ult i32 %356, 63
  br i1 %357, label %lookup_desc.i380, label %skip_dtor.i379

lookup_desc.i380:                                 ; preds = %do_free.i376
  %idx.i381 = zext nneg i32 %tid.i378 to i64
  %slot.i382 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i381
  %desc.i383 = load ptr, ptr %slot.i382, align 8
  %358 = icmp eq ptr %desc.i383, null
  br i1 %358, label %skip_dtor.i379, label %read_dtor.i384

read_dtor.i384:                                   ; preds = %lookup_desc.i380
  %dtorp.i385 = getelementptr inbounds nuw i8, ptr %desc.i383, i64 16
  %dtor.i386 = load ptr, ptr %dtorp.i385, align 8
  %359 = icmp eq ptr %dtor.i386, null
  br i1 %359, label %skip_dtor.i379, label %call_dtor.i387

call_dtor.i387:                                   ; preds = %read_dtor.i384
  tail call void %dtor.i386(ptr nonnull %347)
  br label %skip_dtor.i379

skip_dtor.i379:                                   ; preds = %call_dtor.i387, %read_dtor.i384, %lookup_desc.i380, %do_free.i376
  tail call void @bucle_pool_free(ptr %hdr.i373)
  br label %bucle_arc_release.exit388

bucle_arc_release.exit388:                        ; preds = %bucle_arc_release.exit371, %skip_dtor.i379
  %hdr.i389 = getelementptr i8, ptr %339, i64 -16
  %rc.i390 = load i64, ptr %hdr.i389, align 4
  %rc1.i391 = add i64 %rc.i390, -1
  store i64 %rc1.i391, ptr %hdr.i389, align 4
  %360 = icmp eq i64 %rc1.i391, 0
  br i1 %360, label %do_free.i392, label %bucle_arc_release.exit404

do_free.i392:                                     ; preds = %bucle_arc_release.exit388
  %tidp.i393 = getelementptr i8, ptr %339, i64 -8
  %tid.i394 = load i32, ptr %tidp.i393, align 4
  %361 = add i32 %tid.i394, -1
  %362 = icmp ult i32 %361, 63
  br i1 %362, label %lookup_desc.i396, label %skip_dtor.i395

lookup_desc.i396:                                 ; preds = %do_free.i392
  %idx.i397 = zext nneg i32 %tid.i394 to i64
  %slot.i398 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i397
  %desc.i399 = load ptr, ptr %slot.i398, align 8
  %363 = icmp eq ptr %desc.i399, null
  br i1 %363, label %skip_dtor.i395, label %read_dtor.i400

read_dtor.i400:                                   ; preds = %lookup_desc.i396
  %dtorp.i401 = getelementptr inbounds nuw i8, ptr %desc.i399, i64 16
  %dtor.i402 = load ptr, ptr %dtorp.i401, align 8
  %364 = icmp eq ptr %dtor.i402, null
  br i1 %364, label %skip_dtor.i395, label %call_dtor.i403

call_dtor.i403:                                   ; preds = %read_dtor.i400
  tail call void %dtor.i402(ptr nonnull %339)
  br label %skip_dtor.i395

skip_dtor.i395:                                   ; preds = %call_dtor.i403, %read_dtor.i400, %lookup_desc.i396, %do_free.i392
  tail call void @bucle_pool_free(ptr %hdr.i389)
  br label %bucle_arc_release.exit404

bucle_arc_release.exit404:                        ; preds = %bucle_arc_release.exit388, %skip_dtor.i395
  %hdr.i405 = getelementptr i8, ptr %331, i64 -16
  %rc.i406 = load i64, ptr %hdr.i405, align 4
  %rc1.i407 = add i64 %rc.i406, -1
  store i64 %rc1.i407, ptr %hdr.i405, align 4
  %365 = icmp eq i64 %rc1.i407, 0
  br i1 %365, label %do_free.i408, label %bucle_arc_release.exit420

do_free.i408:                                     ; preds = %bucle_arc_release.exit404
  %tidp.i409 = getelementptr i8, ptr %331, i64 -8
  %tid.i410 = load i32, ptr %tidp.i409, align 4
  %366 = add i32 %tid.i410, -1
  %367 = icmp ult i32 %366, 63
  br i1 %367, label %lookup_desc.i412, label %skip_dtor.i411

lookup_desc.i412:                                 ; preds = %do_free.i408
  %idx.i413 = zext nneg i32 %tid.i410 to i64
  %slot.i414 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i413
  %desc.i415 = load ptr, ptr %slot.i414, align 8
  %368 = icmp eq ptr %desc.i415, null
  br i1 %368, label %skip_dtor.i411, label %read_dtor.i416

read_dtor.i416:                                   ; preds = %lookup_desc.i412
  %dtorp.i417 = getelementptr inbounds nuw i8, ptr %desc.i415, i64 16
  %dtor.i418 = load ptr, ptr %dtorp.i417, align 8
  %369 = icmp eq ptr %dtor.i418, null
  br i1 %369, label %skip_dtor.i411, label %call_dtor.i419

call_dtor.i419:                                   ; preds = %read_dtor.i416
  tail call void %dtor.i418(ptr nonnull %331)
  br label %skip_dtor.i411

skip_dtor.i411:                                   ; preds = %call_dtor.i419, %read_dtor.i416, %lookup_desc.i412, %do_free.i408
  tail call void @bucle_pool_free(ptr %hdr.i405)
  br label %bucle_arc_release.exit420

bucle_arc_release.exit420:                        ; preds = %bucle_arc_release.exit404, %skip_dtor.i411
  %hdr.i421 = getelementptr i8, ptr %323, i64 -16
  %rc.i422 = load i64, ptr %hdr.i421, align 4
  %rc1.i423 = add i64 %rc.i422, -1
  store i64 %rc1.i423, ptr %hdr.i421, align 4
  %370 = icmp eq i64 %rc1.i423, 0
  br i1 %370, label %do_free.i424, label %bucle_arc_release.exit436

do_free.i424:                                     ; preds = %bucle_arc_release.exit420
  %tidp.i425 = getelementptr i8, ptr %323, i64 -8
  %tid.i426 = load i32, ptr %tidp.i425, align 4
  %371 = add i32 %tid.i426, -1
  %372 = icmp ult i32 %371, 63
  br i1 %372, label %lookup_desc.i428, label %skip_dtor.i427

lookup_desc.i428:                                 ; preds = %do_free.i424
  %idx.i429 = zext nneg i32 %tid.i426 to i64
  %slot.i430 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i429
  %desc.i431 = load ptr, ptr %slot.i430, align 8
  %373 = icmp eq ptr %desc.i431, null
  br i1 %373, label %skip_dtor.i427, label %read_dtor.i432

read_dtor.i432:                                   ; preds = %lookup_desc.i428
  %dtorp.i433 = getelementptr inbounds nuw i8, ptr %desc.i431, i64 16
  %dtor.i434 = load ptr, ptr %dtorp.i433, align 8
  %374 = icmp eq ptr %dtor.i434, null
  br i1 %374, label %skip_dtor.i427, label %call_dtor.i435

call_dtor.i435:                                   ; preds = %read_dtor.i432
  tail call void %dtor.i434(ptr nonnull %323)
  br label %skip_dtor.i427

skip_dtor.i427:                                   ; preds = %call_dtor.i435, %read_dtor.i432, %lookup_desc.i428, %do_free.i424
  tail call void @bucle_pool_free(ptr %hdr.i421)
  br label %bucle_arc_release.exit436

bucle_arc_release.exit436:                        ; preds = %bucle_arc_release.exit420, %skip_dtor.i427
  %375 = load i64, ptr @__bucle.src.1.t, align 8
  %376 = tail call noundef range(i64 0, -9223372036854775807) i64 @llvm.abs.i64(i64 %375, i1 false)
  %377 = mul i64 %375, %375
  %378 = add i64 %377, %376
  %379 = load i64, ptr @__bucle.src.2.lw, align 8
  %380 = sitofp i64 %379 to double
  %381 = sitofp i64 %375 to double
  %382 = fptosi double %381 to i64
  %383 = shl i64 %382, 1
  %384 = add i64 %378, %383
  store i64 %384, ptr @__bucle.src.1.i, align 8
  %385 = insertelement <2 x double> poison, double %381, i64 0
  %386 = insertelement <2 x double> %385, double %380, i64 1
  %387 = tail call <2 x double> @llvm.sqrt.v2f64(<2 x double> %386)
  %shift = shufflevector <2 x double> %387, <2 x double> poison, <2 x i32> <i32 1, i32 poison>
  %foldExtExtBinop = fadd <2 x double> %387, %shift
  %388 = extractelement <2 x double> %foldExtExtBinop, i64 0
  store double %388, ptr @__bucle.src.1.r, align 8
  %389 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %384)
  %390 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.215, i64 1)
  %391 = getelementptr inbounds nuw i8, ptr %390, i64 16
  %392 = load ptr, ptr %391, align 8, !tbaa !18
  %393 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.28, ptr noundef %392) #27
  %394 = load double, ptr @__bucle.src.1.r, align 8
  %395 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.f64, double %394)
  %putchar.i437 = tail call i32 @putchar(i32 10)
  %hdr.i438 = getelementptr i8, ptr %390, i64 -16
  %rc.i439 = load i64, ptr %hdr.i438, align 8
  %rc1.i440 = add i64 %rc.i439, -1
  store i64 %rc1.i440, ptr %hdr.i438, align 8
  %396 = icmp eq i64 %rc1.i440, 0
  br i1 %396, label %do_free.i441, label %bucle_arc_release.exit453

do_free.i441:                                     ; preds = %bucle_arc_release.exit436
  %tidp.i442 = getelementptr i8, ptr %390, i64 -8
  %tid.i443 = load i32, ptr %tidp.i442, align 4
  %397 = add i32 %tid.i443, -1
  %398 = icmp ult i32 %397, 63
  br i1 %398, label %lookup_desc.i445, label %skip_dtor.i444

lookup_desc.i445:                                 ; preds = %do_free.i441
  %idx.i446 = zext nneg i32 %tid.i443 to i64
  %slot.i447 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i446
  %desc.i448 = load ptr, ptr %slot.i447, align 8
  %399 = icmp eq ptr %desc.i448, null
  br i1 %399, label %skip_dtor.i444, label %read_dtor.i449

read_dtor.i449:                                   ; preds = %lookup_desc.i445
  %dtorp.i450 = getelementptr inbounds nuw i8, ptr %desc.i448, i64 16
  %dtor.i451 = load ptr, ptr %dtorp.i450, align 8
  %400 = icmp eq ptr %dtor.i451, null
  br i1 %400, label %skip_dtor.i444, label %call_dtor.i452

call_dtor.i452:                                   ; preds = %read_dtor.i449
  tail call void %dtor.i451(ptr nonnull %390)
  br label %skip_dtor.i444

skip_dtor.i444:                                   ; preds = %call_dtor.i452, %read_dtor.i449, %lookup_desc.i445, %do_free.i441
  tail call void @bucle_pool_free(ptr %hdr.i438)
  br label %bucle_arc_release.exit453

bucle_arc_release.exit453:                        ; preds = %bucle_arc_release.exit436, %skip_dtor.i444
  ret i32 0
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define internal noundef double @__bucle.src.7.quarter() #1 {
entry:
  ret double 6.250000e+00
}

; Function Attrs: nofree nounwind uwtable
define void @write_i64(i64 %0) local_unnamed_addr #2 {
entry:
  %1 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %0)
  ret void
}

; Function Attrs: nofree nounwind uwtable
define void @write_f64(double %0) local_unnamed_addr #2 {
entry:
  %1 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.f64, double %0)
  ret void
}

; Function Attrs: nofree nounwind uwtable
define void @write_newline() local_unnamed_addr #2 {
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

; Function Attrs: mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define internal void @pascal_string_arc_destructor(ptr noundef readonly captures(address) %0) #3 {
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

; Function Attrs: mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local void @free(ptr allocptr noundef captures(none)) local_unnamed_addr #4

; Function Attrs: nofree nounwind uwtable
define dso_local void @pascal_strings_init() local_unnamed_addr #5 {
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
define dso_local noundef nonnull ptr @pascal_string_from_literal(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #5 {
  %3 = load i32, ptr @kPascalStringTypeId, align 4, !tbaa !9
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
  store i32 %count.i.i, ptr @kPascalStringTypeId, align 4, !tbaa !9
  br label %9

9:                                                ; preds = %bucle_arc_register_type.exit.i, %2
  %10 = phi i32 [ %3, %2 ], [ %count.i.i, %bucle_arc_register_type.exit.i ]
  %11 = icmp ugt i64 %1, 9223372036854775750
  br i1 %11, label %12, label %13

12:                                               ; preds = %9
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str, i64 noundef %1) #27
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #27
  unreachable

pascal_string_alloc.exit:                         ; preds = %bucle_arc_alloc_sized.exit.i
  %24 = add nsw i64 %15, -41
  %25 = getelementptr i8, ptr %hdr.i.i, i64 24
  store i64 %24, ptr %25, align 8, !tbaa !23
  %26 = getelementptr i8, ptr %hdr.i.i, i64 40
  %27 = getelementptr i8, ptr %hdr.i.i, i64 32
  store ptr %26, ptr %27, align 8, !tbaa !18
  store i8 0, ptr %26, align 8, !tbaa !24
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %26, ptr align 1 %0, i64 %1, i1 false)
  %28 = getelementptr inbounds nuw i8, ptr %26, i64 %1
  store i8 0, ptr %28, align 1, !tbaa !24
  store i64 %1, ptr %payload.i.i, align 8, !tbaa !25
  ret ptr %payload.i.i
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #7

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local noundef ptr @bucle_arc_retain(ptr noundef returned captures(address_is_null, ret: address, provenance) %0) local_unnamed_addr #8 {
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

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umax.i64(i64, i64) #9

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #10

; Function Attrs: mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @realloc(ptr allocptr noundef captures(none), i64 noundef) local_unnamed_addr #11

; Function Attrs: nofree nounwind uwtable
define dso_local void @write_cstr(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #12 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %6, label %3

3:                                                ; preds = %1
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %5 = load ptr, ptr %4, align 8, !tbaa !18
  br label %6

6:                                                ; preds = %1, %3
  %7 = phi ptr [ %5, %3 ], [ @kPascalEmptyStringData, %1 ]
  %8 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.28, ptr noundef %7) #27
  ret void
}

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #13

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef range(i64 0, -9223372036854775807) i64 @pascal_abs_i64(i64 noundef %0) local_unnamed_addr #14 {
  %2 = tail call i64 @llvm.abs.i64(i64 %0, i1 false)
  ret i64 %2
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.abs.i64(i64, i1 immarg) #15

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef double @pascal_abs_f64(double noundef %0) local_unnamed_addr #14 {
  %2 = fcmp olt double %0, 0.000000e+00
  %3 = fneg double %0
  %4 = select i1 %2, double %3, double %0
  ret double %4
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef double @pascal_sqrt(double noundef %0) local_unnamed_addr #14 {
  %2 = tail call double @llvm.sqrt.f64(double %0)
  ret double %2
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.sqrt.f64(double) #9

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local i64 @pascal_trunc(double noundef %0) local_unnamed_addr #14 {
  %2 = fptosi double %0 to i64
  ret i64 %2
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local i64 @pascal_round(double noundef %0) local_unnamed_addr #14 {
  %2 = tail call double @llvm.round.f64(double %0)
  %3 = fptosi double %2 to i64
  ret i64 %3
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #16 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.28, ptr noundef nonnull @.str.17) #27
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.28, ptr noundef %0) #27
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #28
  unreachable
}

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #17

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #16 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.28, ptr noundef nonnull @.str.2.26) #27
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.28, ptr noundef %0) #27
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.28, ptr noundef nonnull @.str.3) #27
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %1) #27
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.37)
  tail call void @exit(i32 noundef 1) #28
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
  %52 = tail call dereferenceable_or_null(65536) ptr @malloc(i64 noundef 65536) #29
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
  %91 = tail call ptr @malloc(i64 noundef range(i64 273, 0) %90) #29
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

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #19

; Function Attrs: nounwind allockind("free") uwtable
define dso_local void @bucle_pool_free(ptr allocptr noundef %0) local_unnamed_addr #20 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %64, label %3

3:                                                ; preds = %1
  %4 = getelementptr inbounds i8, ptr %0, i64 -8
  %5 = load i64, ptr %4, align 8, !tbaa !42
  %6 = icmp eq i64 %5, 5498700876338124098
  br i1 %6, label %8, label %7, !prof !43

7:                                                ; preds = %3
  tail call fastcc void @pool_foreign_block(ptr noundef nonnull @.str.24) #30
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
define internal fastcc void @pool_foreign_block(ptr noundef %0) unnamed_addr #21 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.28, ptr noundef nonnull @.str.2.26) #27
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.28, ptr noundef %0) #27
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.38)
  tail call void @exit(i32 noundef 1) #28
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
  %18 = tail call ptr @calloc(i64 noundef 1, i64 noundef range(i64 273, 0) %17) #31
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
declare { i64, i1 } @llvm.umul.with.overflow.i64(i64, i64) #9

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
  %8 = load i64, ptr %7, align 8, !tbaa !42
  %9 = icmp eq i64 %8, 5498700876338124098
  br i1 %9, label %11, label %10, !prof !43

10:                                               ; preds = %6
  tail call fastcc void @pool_foreign_block(ptr noundef nonnull @.str.1.25) #30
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
  %22 = tail call ptr @realloc(ptr noundef nonnull %12, i64 noundef range(i64 17, 0) %21) #32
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
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #25

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.round.f64(double) #26

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #25

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare <2 x double> @llvm.sqrt.v2f64(<2 x double>) #26

attributes #0 = { uwtable }
attributes #1 = { mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable }
attributes #2 = { nofree nounwind uwtable }
attributes #3 = { mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #4 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #5 = { nofree nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #6 = { mustprogress nofree nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #7 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #8 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #9 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #10 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #11 = { mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #12 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #13 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #14 = { mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #15 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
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
attributes #26 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #27 = { nounwind }
attributes #28 = { cold noreturn nounwind }
attributes #29 = { allocsize(0) }
attributes #30 = { cold noreturn }
attributes #31 = { allocsize(0,1) }
attributes #32 = { allocsize(1) }

!llvm.dbg.cu = !{!0, !2, !4, !6}
!llvm.ident = !{!8}
!llvm.errno.tbaa = !{!9}
!llvm.module.flags = !{!13, !14, !15, !16, !17}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "languages/pascalli/runtime\\pascalli_string_rt.c", directory: ".")
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "languages/pascalli/runtime\\pascalli_math_rt.c", directory: ".")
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
!23 = !{!19, !20, i64 8}
!24 = !{!11, !11, i64 0}
!25 = !{!19, !20, i64 0}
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
