; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@__bucle.src.1.b = local_unnamed_addr global i64 0
@__bucle.src.2.si = local_unnamed_addr global i64 0
@__bucle.src.1.w = local_unnamed_addr global i64 0
@__bucle.src.2.lw = local_unnamed_addr global i64 0
@__bucle.src.1.t = local_unnamed_addr global i64 0
@__bucle.src.1.r = local_unnamed_addr global double 0.000000e+00
@__bucle.src.1.i = local_unnamed_addr global i64 0
@__bucle.src.1.j = local_unnamed_addr global i64 0
@.str.lit.260 = private unnamed_addr constant [2 x i8] c" \00", align 1
@kPascalStringTypeId = internal unnamed_addr global i32 0, align 4
@kPascalStringDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str, i64 24, ptr @pascal_string_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str = private unnamed_addr constant [7 x i8] c"string\00", align 1
@kPascalEmptyStringData = internal global [1 x i8] zeroinitializer, align 1
@.str.11 = private unnamed_addr constant [34 x i8] c"runtime error: out of memory in '\00", align 1
@.str.3 = private unnamed_addr constant [15 x i8] c"' cannot hold \00", align 1
@.fmt.i64 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@.fmt.f64 = private unnamed_addr constant [3 x i8] c"%g\00", align 1
@.str.true = private unnamed_addr constant [5 x i8] c"true\00", align 1
@.str.false = private unnamed_addr constant [6 x i8] c"false\00", align 1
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
  store i64 4, ptr @__bucle.src.1.b, align 8
  store i64 -3, ptr @__bucle.src.2.si, align 8
  store i64 6, ptr @__bucle.src.1.w, align 8
  store i64 8, ptr @__bucle.src.2.lw, align 8
  store i64 5, ptr @__bucle.src.1.t, align 8
  store double 5.000000e-01, ptr @__bucle.src.1.r, align 8
  store i64 7, ptr @__bucle.src.1.i, align 8
  store i64 2, ptr @__bucle.src.1.j, align 8
  %6 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.f64, double 4.500000e+00)
  %7 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.260, i64 1)
  %8 = getelementptr inbounds nuw i8, ptr %7, i64 16
  %9 = load ptr, ptr %8, align 8, !tbaa !18
  %10 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef %9) #25
  %11 = load i64, ptr @__bucle.src.1.b, align 8
  %12 = load double, ptr @__bucle.src.1.r, align 8
  %13 = sitofp i64 %11 to double
  %14 = fsub double %13, %12
  %15 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.f64, double %14)
  %16 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.260, i64 1)
  %17 = getelementptr inbounds nuw i8, ptr %16, i64 16
  %18 = load ptr, ptr %17, align 8, !tbaa !18
  %19 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef %18) #25
  %20 = load i64, ptr @__bucle.src.2.si, align 8
  %21 = load double, ptr @__bucle.src.1.r, align 8
  %22 = sitofp i64 %20 to double
  %23 = fmul double %21, %22
  %24 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.f64, double %23)
  %25 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.260, i64 1)
  %26 = getelementptr inbounds nuw i8, ptr %25, i64 16
  %27 = load ptr, ptr %26, align 8, !tbaa !18
  %28 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef %27) #25
  %29 = load i64, ptr @__bucle.src.2.lw, align 8
  %30 = load double, ptr @__bucle.src.1.r, align 8
  %31 = sitofp i64 %29 to double
  %32 = fadd double %30, %31
  %33 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.f64, double %32)
  %34 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.260, i64 1)
  %35 = getelementptr inbounds nuw i8, ptr %34, i64 16
  %36 = load ptr, ptr %35, align 8, !tbaa !18
  %37 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef %36) #25
  %38 = load i64, ptr @__bucle.src.1.t, align 8
  %39 = load double, ptr @__bucle.src.1.r, align 8
  %40 = sitofp i64 %38 to double
  %41 = fadd double %39, %40
  %42 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.f64, double %41)
  %putchar.i = tail call i32 @putchar(i32 10)
  %hdr.i = getelementptr i8, ptr %34, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 8
  %rc1.i = add i64 %rc.i, -1
  store i64 %rc1.i, ptr %hdr.i, align 8
  %43 = icmp eq i64 %rc1.i, 0
  br i1 %43, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %pascal_strings_init.exit
  %tidp.i = getelementptr i8, ptr %34, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %44 = add i32 %tid.i, -1
  %45 = icmp ult i32 %44, 63
  br i1 %45, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %46 = icmp eq ptr %desc.i, null
  br i1 %46, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %47 = icmp eq ptr %dtor.i, null
  br i1 %47, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %34)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @bucle_pool_free(ptr %hdr.i)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %pascal_strings_init.exit, %skip_dtor.i
  %hdr.i1 = getelementptr i8, ptr %25, i64 -16
  %rc.i2 = load i64, ptr %hdr.i1, align 4
  %rc1.i3 = add i64 %rc.i2, -1
  store i64 %rc1.i3, ptr %hdr.i1, align 4
  %48 = icmp eq i64 %rc1.i3, 0
  br i1 %48, label %do_free.i4, label %bucle_arc_release.exit16

do_free.i4:                                       ; preds = %bucle_arc_release.exit
  %tidp.i5 = getelementptr i8, ptr %25, i64 -8
  %tid.i6 = load i32, ptr %tidp.i5, align 4
  %49 = add i32 %tid.i6, -1
  %50 = icmp ult i32 %49, 63
  br i1 %50, label %lookup_desc.i8, label %skip_dtor.i7

lookup_desc.i8:                                   ; preds = %do_free.i4
  %idx.i9 = zext nneg i32 %tid.i6 to i64
  %slot.i10 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i9
  %desc.i11 = load ptr, ptr %slot.i10, align 8
  %51 = icmp eq ptr %desc.i11, null
  br i1 %51, label %skip_dtor.i7, label %read_dtor.i12

read_dtor.i12:                                    ; preds = %lookup_desc.i8
  %dtorp.i13 = getelementptr inbounds nuw i8, ptr %desc.i11, i64 16
  %dtor.i14 = load ptr, ptr %dtorp.i13, align 8
  %52 = icmp eq ptr %dtor.i14, null
  br i1 %52, label %skip_dtor.i7, label %call_dtor.i15

call_dtor.i15:                                    ; preds = %read_dtor.i12
  tail call void %dtor.i14(ptr nonnull %25)
  br label %skip_dtor.i7

skip_dtor.i7:                                     ; preds = %call_dtor.i15, %read_dtor.i12, %lookup_desc.i8, %do_free.i4
  tail call void @bucle_pool_free(ptr %hdr.i1)
  br label %bucle_arc_release.exit16

bucle_arc_release.exit16:                         ; preds = %bucle_arc_release.exit, %skip_dtor.i7
  %hdr.i17 = getelementptr i8, ptr %16, i64 -16
  %rc.i18 = load i64, ptr %hdr.i17, align 4
  %rc1.i19 = add i64 %rc.i18, -1
  store i64 %rc1.i19, ptr %hdr.i17, align 4
  %53 = icmp eq i64 %rc1.i19, 0
  br i1 %53, label %do_free.i20, label %bucle_arc_release.exit32

do_free.i20:                                      ; preds = %bucle_arc_release.exit16
  %tidp.i21 = getelementptr i8, ptr %16, i64 -8
  %tid.i22 = load i32, ptr %tidp.i21, align 4
  %54 = add i32 %tid.i22, -1
  %55 = icmp ult i32 %54, 63
  br i1 %55, label %lookup_desc.i24, label %skip_dtor.i23

lookup_desc.i24:                                  ; preds = %do_free.i20
  %idx.i25 = zext nneg i32 %tid.i22 to i64
  %slot.i26 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i25
  %desc.i27 = load ptr, ptr %slot.i26, align 8
  %56 = icmp eq ptr %desc.i27, null
  br i1 %56, label %skip_dtor.i23, label %read_dtor.i28

read_dtor.i28:                                    ; preds = %lookup_desc.i24
  %dtorp.i29 = getelementptr inbounds nuw i8, ptr %desc.i27, i64 16
  %dtor.i30 = load ptr, ptr %dtorp.i29, align 8
  %57 = icmp eq ptr %dtor.i30, null
  br i1 %57, label %skip_dtor.i23, label %call_dtor.i31

call_dtor.i31:                                    ; preds = %read_dtor.i28
  tail call void %dtor.i30(ptr nonnull %16)
  br label %skip_dtor.i23

skip_dtor.i23:                                    ; preds = %call_dtor.i31, %read_dtor.i28, %lookup_desc.i24, %do_free.i20
  tail call void @bucle_pool_free(ptr %hdr.i17)
  br label %bucle_arc_release.exit32

bucle_arc_release.exit32:                         ; preds = %bucle_arc_release.exit16, %skip_dtor.i23
  %hdr.i33 = getelementptr i8, ptr %7, i64 -16
  %rc.i34 = load i64, ptr %hdr.i33, align 4
  %rc1.i35 = add i64 %rc.i34, -1
  store i64 %rc1.i35, ptr %hdr.i33, align 4
  %58 = icmp eq i64 %rc1.i35, 0
  br i1 %58, label %do_free.i36, label %bucle_arc_release.exit48

do_free.i36:                                      ; preds = %bucle_arc_release.exit32
  %tidp.i37 = getelementptr i8, ptr %7, i64 -8
  %tid.i38 = load i32, ptr %tidp.i37, align 4
  %59 = add i32 %tid.i38, -1
  %60 = icmp ult i32 %59, 63
  br i1 %60, label %lookup_desc.i40, label %skip_dtor.i39

lookup_desc.i40:                                  ; preds = %do_free.i36
  %idx.i41 = zext nneg i32 %tid.i38 to i64
  %slot.i42 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i41
  %desc.i43 = load ptr, ptr %slot.i42, align 8
  %61 = icmp eq ptr %desc.i43, null
  br i1 %61, label %skip_dtor.i39, label %read_dtor.i44

read_dtor.i44:                                    ; preds = %lookup_desc.i40
  %dtorp.i45 = getelementptr inbounds nuw i8, ptr %desc.i43, i64 16
  %dtor.i46 = load ptr, ptr %dtorp.i45, align 8
  %62 = icmp eq ptr %dtor.i46, null
  br i1 %62, label %skip_dtor.i39, label %call_dtor.i47

call_dtor.i47:                                    ; preds = %read_dtor.i44
  tail call void %dtor.i46(ptr nonnull %7)
  br label %skip_dtor.i39

skip_dtor.i39:                                    ; preds = %call_dtor.i47, %read_dtor.i44, %lookup_desc.i40, %do_free.i36
  tail call void @bucle_pool_free(ptr %hdr.i33)
  br label %bucle_arc_release.exit48

bucle_arc_release.exit48:                         ; preds = %bucle_arc_release.exit32, %skip_dtor.i39
  %63 = load i64, ptr @__bucle.src.1.b, align 8
  %64 = sitofp i64 %63 to double
  %65 = fmul double %64, 5.000000e-01
  %66 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.f64, double %65)
  %67 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.260, i64 1)
  %68 = getelementptr inbounds nuw i8, ptr %67, i64 16
  %69 = load ptr, ptr %68, align 8, !tbaa !18
  %70 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef %69) #25
  %71 = load i64, ptr @__bucle.src.1.w, align 8
  %72 = sitofp i64 %71 to double
  %73 = fdiv double 2.000000e+00, %72
  %74 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.f64, double %73)
  %75 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.260, i64 1)
  %76 = getelementptr inbounds nuw i8, ptr %75, i64 16
  %77 = load ptr, ptr %76, align 8, !tbaa !18
  %78 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef %77) #25
  %79 = load i64, ptr @__bucle.src.1.t, align 8
  %80 = sitofp i64 %79 to double
  %81 = fdiv double %80, %80
  %82 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.f64, double %81)
  %83 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.260, i64 1)
  %84 = getelementptr inbounds nuw i8, ptr %83, i64 16
  %85 = load ptr, ptr %84, align 8, !tbaa !18
  %86 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef %85) #25
  %87 = load i64, ptr @__bucle.src.1.b, align 8
  %88 = load double, ptr @__bucle.src.1.r, align 8
  %89 = sitofp i64 %87 to double
  %90 = fdiv double %89, %88
  %91 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.f64, double %90)
  %92 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.260, i64 1)
  %93 = getelementptr inbounds nuw i8, ptr %92, i64 16
  %94 = load ptr, ptr %93, align 8, !tbaa !18
  %95 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef %94) #25
  %96 = load i64, ptr @__bucle.src.1.j, align 8
  %97 = load i64, ptr @__bucle.src.1.t, align 8
  %98 = sitofp i64 %96 to double
  %99 = sitofp i64 %97 to double
  %100 = fdiv double %98, %99
  %101 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.f64, double %100)
  %102 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.260, i64 1)
  %103 = getelementptr inbounds nuw i8, ptr %102, i64 16
  %104 = load ptr, ptr %103, align 8, !tbaa !18
  %105 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef %104) #25
  %106 = load double, ptr @__bucle.src.1.r, align 8
  %107 = load i64, ptr @__bucle.src.1.t, align 8
  %108 = sitofp i64 %107 to double
  %109 = fdiv double %106, %108
  %110 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.f64, double %109)
  %111 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.260, i64 1)
  %112 = getelementptr inbounds nuw i8, ptr %111, i64 16
  %113 = load ptr, ptr %112, align 8, !tbaa !18
  %114 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef %113) #25
  %115 = load i64, ptr @__bucle.src.1.t, align 8
  %116 = sitofp i64 %115 to double
  %117 = fmul double %116, 5.000000e-01
  %118 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.f64, double %117)
  %putchar.i49 = tail call i32 @putchar(i32 10)
  %hdr.i50 = getelementptr i8, ptr %111, i64 -16
  %rc.i51 = load i64, ptr %hdr.i50, align 8
  %rc1.i52 = add i64 %rc.i51, -1
  store i64 %rc1.i52, ptr %hdr.i50, align 8
  %119 = icmp eq i64 %rc1.i52, 0
  br i1 %119, label %do_free.i53, label %bucle_arc_release.exit65

do_free.i53:                                      ; preds = %bucle_arc_release.exit48
  %tidp.i54 = getelementptr i8, ptr %111, i64 -8
  %tid.i55 = load i32, ptr %tidp.i54, align 4
  %120 = add i32 %tid.i55, -1
  %121 = icmp ult i32 %120, 63
  br i1 %121, label %lookup_desc.i57, label %skip_dtor.i56

lookup_desc.i57:                                  ; preds = %do_free.i53
  %idx.i58 = zext nneg i32 %tid.i55 to i64
  %slot.i59 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i58
  %desc.i60 = load ptr, ptr %slot.i59, align 8
  %122 = icmp eq ptr %desc.i60, null
  br i1 %122, label %skip_dtor.i56, label %read_dtor.i61

read_dtor.i61:                                    ; preds = %lookup_desc.i57
  %dtorp.i62 = getelementptr inbounds nuw i8, ptr %desc.i60, i64 16
  %dtor.i63 = load ptr, ptr %dtorp.i62, align 8
  %123 = icmp eq ptr %dtor.i63, null
  br i1 %123, label %skip_dtor.i56, label %call_dtor.i64

call_dtor.i64:                                    ; preds = %read_dtor.i61
  tail call void %dtor.i63(ptr nonnull %111)
  br label %skip_dtor.i56

skip_dtor.i56:                                    ; preds = %call_dtor.i64, %read_dtor.i61, %lookup_desc.i57, %do_free.i53
  tail call void @bucle_pool_free(ptr %hdr.i50)
  br label %bucle_arc_release.exit65

bucle_arc_release.exit65:                         ; preds = %bucle_arc_release.exit48, %skip_dtor.i56
  %hdr.i66 = getelementptr i8, ptr %102, i64 -16
  %rc.i67 = load i64, ptr %hdr.i66, align 4
  %rc1.i68 = add i64 %rc.i67, -1
  store i64 %rc1.i68, ptr %hdr.i66, align 4
  %124 = icmp eq i64 %rc1.i68, 0
  br i1 %124, label %do_free.i69, label %bucle_arc_release.exit81

do_free.i69:                                      ; preds = %bucle_arc_release.exit65
  %tidp.i70 = getelementptr i8, ptr %102, i64 -8
  %tid.i71 = load i32, ptr %tidp.i70, align 4
  %125 = add i32 %tid.i71, -1
  %126 = icmp ult i32 %125, 63
  br i1 %126, label %lookup_desc.i73, label %skip_dtor.i72

lookup_desc.i73:                                  ; preds = %do_free.i69
  %idx.i74 = zext nneg i32 %tid.i71 to i64
  %slot.i75 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i74
  %desc.i76 = load ptr, ptr %slot.i75, align 8
  %127 = icmp eq ptr %desc.i76, null
  br i1 %127, label %skip_dtor.i72, label %read_dtor.i77

read_dtor.i77:                                    ; preds = %lookup_desc.i73
  %dtorp.i78 = getelementptr inbounds nuw i8, ptr %desc.i76, i64 16
  %dtor.i79 = load ptr, ptr %dtorp.i78, align 8
  %128 = icmp eq ptr %dtor.i79, null
  br i1 %128, label %skip_dtor.i72, label %call_dtor.i80

call_dtor.i80:                                    ; preds = %read_dtor.i77
  tail call void %dtor.i79(ptr nonnull %102)
  br label %skip_dtor.i72

skip_dtor.i72:                                    ; preds = %call_dtor.i80, %read_dtor.i77, %lookup_desc.i73, %do_free.i69
  tail call void @bucle_pool_free(ptr %hdr.i66)
  br label %bucle_arc_release.exit81

bucle_arc_release.exit81:                         ; preds = %bucle_arc_release.exit65, %skip_dtor.i72
  %hdr.i82 = getelementptr i8, ptr %92, i64 -16
  %rc.i83 = load i64, ptr %hdr.i82, align 4
  %rc1.i84 = add i64 %rc.i83, -1
  store i64 %rc1.i84, ptr %hdr.i82, align 4
  %129 = icmp eq i64 %rc1.i84, 0
  br i1 %129, label %do_free.i85, label %bucle_arc_release.exit97

do_free.i85:                                      ; preds = %bucle_arc_release.exit81
  %tidp.i86 = getelementptr i8, ptr %92, i64 -8
  %tid.i87 = load i32, ptr %tidp.i86, align 4
  %130 = add i32 %tid.i87, -1
  %131 = icmp ult i32 %130, 63
  br i1 %131, label %lookup_desc.i89, label %skip_dtor.i88

lookup_desc.i89:                                  ; preds = %do_free.i85
  %idx.i90 = zext nneg i32 %tid.i87 to i64
  %slot.i91 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i90
  %desc.i92 = load ptr, ptr %slot.i91, align 8
  %132 = icmp eq ptr %desc.i92, null
  br i1 %132, label %skip_dtor.i88, label %read_dtor.i93

read_dtor.i93:                                    ; preds = %lookup_desc.i89
  %dtorp.i94 = getelementptr inbounds nuw i8, ptr %desc.i92, i64 16
  %dtor.i95 = load ptr, ptr %dtorp.i94, align 8
  %133 = icmp eq ptr %dtor.i95, null
  br i1 %133, label %skip_dtor.i88, label %call_dtor.i96

call_dtor.i96:                                    ; preds = %read_dtor.i93
  tail call void %dtor.i95(ptr nonnull %92)
  br label %skip_dtor.i88

skip_dtor.i88:                                    ; preds = %call_dtor.i96, %read_dtor.i93, %lookup_desc.i89, %do_free.i85
  tail call void @bucle_pool_free(ptr %hdr.i82)
  br label %bucle_arc_release.exit97

bucle_arc_release.exit97:                         ; preds = %bucle_arc_release.exit81, %skip_dtor.i88
  %hdr.i98 = getelementptr i8, ptr %83, i64 -16
  %rc.i99 = load i64, ptr %hdr.i98, align 4
  %rc1.i100 = add i64 %rc.i99, -1
  store i64 %rc1.i100, ptr %hdr.i98, align 4
  %134 = icmp eq i64 %rc1.i100, 0
  br i1 %134, label %do_free.i101, label %bucle_arc_release.exit113

do_free.i101:                                     ; preds = %bucle_arc_release.exit97
  %tidp.i102 = getelementptr i8, ptr %83, i64 -8
  %tid.i103 = load i32, ptr %tidp.i102, align 4
  %135 = add i32 %tid.i103, -1
  %136 = icmp ult i32 %135, 63
  br i1 %136, label %lookup_desc.i105, label %skip_dtor.i104

lookup_desc.i105:                                 ; preds = %do_free.i101
  %idx.i106 = zext nneg i32 %tid.i103 to i64
  %slot.i107 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i106
  %desc.i108 = load ptr, ptr %slot.i107, align 8
  %137 = icmp eq ptr %desc.i108, null
  br i1 %137, label %skip_dtor.i104, label %read_dtor.i109

read_dtor.i109:                                   ; preds = %lookup_desc.i105
  %dtorp.i110 = getelementptr inbounds nuw i8, ptr %desc.i108, i64 16
  %dtor.i111 = load ptr, ptr %dtorp.i110, align 8
  %138 = icmp eq ptr %dtor.i111, null
  br i1 %138, label %skip_dtor.i104, label %call_dtor.i112

call_dtor.i112:                                   ; preds = %read_dtor.i109
  tail call void %dtor.i111(ptr nonnull %83)
  br label %skip_dtor.i104

skip_dtor.i104:                                   ; preds = %call_dtor.i112, %read_dtor.i109, %lookup_desc.i105, %do_free.i101
  tail call void @bucle_pool_free(ptr %hdr.i98)
  br label %bucle_arc_release.exit113

bucle_arc_release.exit113:                        ; preds = %bucle_arc_release.exit97, %skip_dtor.i104
  %hdr.i114 = getelementptr i8, ptr %75, i64 -16
  %rc.i115 = load i64, ptr %hdr.i114, align 4
  %rc1.i116 = add i64 %rc.i115, -1
  store i64 %rc1.i116, ptr %hdr.i114, align 4
  %139 = icmp eq i64 %rc1.i116, 0
  br i1 %139, label %do_free.i117, label %bucle_arc_release.exit129

do_free.i117:                                     ; preds = %bucle_arc_release.exit113
  %tidp.i118 = getelementptr i8, ptr %75, i64 -8
  %tid.i119 = load i32, ptr %tidp.i118, align 4
  %140 = add i32 %tid.i119, -1
  %141 = icmp ult i32 %140, 63
  br i1 %141, label %lookup_desc.i121, label %skip_dtor.i120

lookup_desc.i121:                                 ; preds = %do_free.i117
  %idx.i122 = zext nneg i32 %tid.i119 to i64
  %slot.i123 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i122
  %desc.i124 = load ptr, ptr %slot.i123, align 8
  %142 = icmp eq ptr %desc.i124, null
  br i1 %142, label %skip_dtor.i120, label %read_dtor.i125

read_dtor.i125:                                   ; preds = %lookup_desc.i121
  %dtorp.i126 = getelementptr inbounds nuw i8, ptr %desc.i124, i64 16
  %dtor.i127 = load ptr, ptr %dtorp.i126, align 8
  %143 = icmp eq ptr %dtor.i127, null
  br i1 %143, label %skip_dtor.i120, label %call_dtor.i128

call_dtor.i128:                                   ; preds = %read_dtor.i125
  tail call void %dtor.i127(ptr nonnull %75)
  br label %skip_dtor.i120

skip_dtor.i120:                                   ; preds = %call_dtor.i128, %read_dtor.i125, %lookup_desc.i121, %do_free.i117
  tail call void @bucle_pool_free(ptr %hdr.i114)
  br label %bucle_arc_release.exit129

bucle_arc_release.exit129:                        ; preds = %bucle_arc_release.exit113, %skip_dtor.i120
  %hdr.i130 = getelementptr i8, ptr %67, i64 -16
  %rc.i131 = load i64, ptr %hdr.i130, align 4
  %rc1.i132 = add i64 %rc.i131, -1
  store i64 %rc1.i132, ptr %hdr.i130, align 4
  %144 = icmp eq i64 %rc1.i132, 0
  br i1 %144, label %do_free.i133, label %bucle_arc_release.exit145

do_free.i133:                                     ; preds = %bucle_arc_release.exit129
  %tidp.i134 = getelementptr i8, ptr %67, i64 -8
  %tid.i135 = load i32, ptr %tidp.i134, align 4
  %145 = add i32 %tid.i135, -1
  %146 = icmp ult i32 %145, 63
  br i1 %146, label %lookup_desc.i137, label %skip_dtor.i136

lookup_desc.i137:                                 ; preds = %do_free.i133
  %idx.i138 = zext nneg i32 %tid.i135 to i64
  %slot.i139 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i138
  %desc.i140 = load ptr, ptr %slot.i139, align 8
  %147 = icmp eq ptr %desc.i140, null
  br i1 %147, label %skip_dtor.i136, label %read_dtor.i141

read_dtor.i141:                                   ; preds = %lookup_desc.i137
  %dtorp.i142 = getelementptr inbounds nuw i8, ptr %desc.i140, i64 16
  %dtor.i143 = load ptr, ptr %dtorp.i142, align 8
  %148 = icmp eq ptr %dtor.i143, null
  br i1 %148, label %skip_dtor.i136, label %call_dtor.i144

call_dtor.i144:                                   ; preds = %read_dtor.i141
  tail call void %dtor.i143(ptr nonnull %67)
  br label %skip_dtor.i136

skip_dtor.i136:                                   ; preds = %call_dtor.i144, %read_dtor.i141, %lookup_desc.i137, %do_free.i133
  tail call void @bucle_pool_free(ptr %hdr.i130)
  br label %bucle_arc_release.exit145

bucle_arc_release.exit145:                        ; preds = %bucle_arc_release.exit129, %skip_dtor.i136
  %149 = load i64, ptr @__bucle.src.1.i, align 8
  %150 = load i64, ptr @__bucle.src.1.j, align 8
  %151 = sitofp i64 %149 to double
  %152 = sitofp i64 %150 to double
  %153 = fdiv double %151, %152
  %154 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.f64, double %153)
  %155 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.260, i64 1)
  %156 = getelementptr inbounds nuw i8, ptr %155, i64 16
  %157 = load ptr, ptr %156, align 8, !tbaa !18
  %158 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef %157) #25
  %159 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.f64, double 3.500000e+00)
  %160 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.260, i64 1)
  %161 = getelementptr inbounds nuw i8, ptr %160, i64 16
  %162 = load ptr, ptr %161, align 8, !tbaa !18
  %163 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef %162) #25
  %164 = load i64, ptr @__bucle.src.2.lw, align 8
  %165 = sitofp i64 %164 to double
  %166 = fmul double %165, 6.250000e-02
  %167 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.f64, double %166)
  %168 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.260, i64 1)
  %169 = getelementptr inbounds nuw i8, ptr %168, i64 16
  %170 = load ptr, ptr %169, align 8, !tbaa !18
  %171 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef %170) #25
  %172 = load i64, ptr @__bucle.src.2.si, align 8
  %173 = sitofp i64 %172 to double
  %174 = fmul double %173, 5.000000e-01
  %175 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.f64, double %174)
  %putchar.i146 = tail call i32 @putchar(i32 10)
  %hdr.i147 = getelementptr i8, ptr %168, i64 -16
  %rc.i148 = load i64, ptr %hdr.i147, align 8
  %rc1.i149 = add i64 %rc.i148, -1
  store i64 %rc1.i149, ptr %hdr.i147, align 8
  %176 = icmp eq i64 %rc1.i149, 0
  br i1 %176, label %do_free.i150, label %bucle_arc_release.exit162

do_free.i150:                                     ; preds = %bucle_arc_release.exit145
  %tidp.i151 = getelementptr i8, ptr %168, i64 -8
  %tid.i152 = load i32, ptr %tidp.i151, align 4
  %177 = add i32 %tid.i152, -1
  %178 = icmp ult i32 %177, 63
  br i1 %178, label %lookup_desc.i154, label %skip_dtor.i153

lookup_desc.i154:                                 ; preds = %do_free.i150
  %idx.i155 = zext nneg i32 %tid.i152 to i64
  %slot.i156 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i155
  %desc.i157 = load ptr, ptr %slot.i156, align 8
  %179 = icmp eq ptr %desc.i157, null
  br i1 %179, label %skip_dtor.i153, label %read_dtor.i158

read_dtor.i158:                                   ; preds = %lookup_desc.i154
  %dtorp.i159 = getelementptr inbounds nuw i8, ptr %desc.i157, i64 16
  %dtor.i160 = load ptr, ptr %dtorp.i159, align 8
  %180 = icmp eq ptr %dtor.i160, null
  br i1 %180, label %skip_dtor.i153, label %call_dtor.i161

call_dtor.i161:                                   ; preds = %read_dtor.i158
  tail call void %dtor.i160(ptr nonnull %168)
  br label %skip_dtor.i153

skip_dtor.i153:                                   ; preds = %call_dtor.i161, %read_dtor.i158, %lookup_desc.i154, %do_free.i150
  tail call void @bucle_pool_free(ptr %hdr.i147)
  br label %bucle_arc_release.exit162

bucle_arc_release.exit162:                        ; preds = %bucle_arc_release.exit145, %skip_dtor.i153
  %hdr.i163 = getelementptr i8, ptr %160, i64 -16
  %rc.i164 = load i64, ptr %hdr.i163, align 4
  %rc1.i165 = add i64 %rc.i164, -1
  store i64 %rc1.i165, ptr %hdr.i163, align 4
  %181 = icmp eq i64 %rc1.i165, 0
  br i1 %181, label %do_free.i166, label %bucle_arc_release.exit178

do_free.i166:                                     ; preds = %bucle_arc_release.exit162
  %tidp.i167 = getelementptr i8, ptr %160, i64 -8
  %tid.i168 = load i32, ptr %tidp.i167, align 4
  %182 = add i32 %tid.i168, -1
  %183 = icmp ult i32 %182, 63
  br i1 %183, label %lookup_desc.i170, label %skip_dtor.i169

lookup_desc.i170:                                 ; preds = %do_free.i166
  %idx.i171 = zext nneg i32 %tid.i168 to i64
  %slot.i172 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i171
  %desc.i173 = load ptr, ptr %slot.i172, align 8
  %184 = icmp eq ptr %desc.i173, null
  br i1 %184, label %skip_dtor.i169, label %read_dtor.i174

read_dtor.i174:                                   ; preds = %lookup_desc.i170
  %dtorp.i175 = getelementptr inbounds nuw i8, ptr %desc.i173, i64 16
  %dtor.i176 = load ptr, ptr %dtorp.i175, align 8
  %185 = icmp eq ptr %dtor.i176, null
  br i1 %185, label %skip_dtor.i169, label %call_dtor.i177

call_dtor.i177:                                   ; preds = %read_dtor.i174
  tail call void %dtor.i176(ptr nonnull %160)
  br label %skip_dtor.i169

skip_dtor.i169:                                   ; preds = %call_dtor.i177, %read_dtor.i174, %lookup_desc.i170, %do_free.i166
  tail call void @bucle_pool_free(ptr %hdr.i163)
  br label %bucle_arc_release.exit178

bucle_arc_release.exit178:                        ; preds = %bucle_arc_release.exit162, %skip_dtor.i169
  %hdr.i179 = getelementptr i8, ptr %155, i64 -16
  %rc.i180 = load i64, ptr %hdr.i179, align 4
  %rc1.i181 = add i64 %rc.i180, -1
  store i64 %rc1.i181, ptr %hdr.i179, align 4
  %186 = icmp eq i64 %rc1.i181, 0
  br i1 %186, label %do_free.i182, label %bucle_arc_release.exit194

do_free.i182:                                     ; preds = %bucle_arc_release.exit178
  %tidp.i183 = getelementptr i8, ptr %155, i64 -8
  %tid.i184 = load i32, ptr %tidp.i183, align 4
  %187 = add i32 %tid.i184, -1
  %188 = icmp ult i32 %187, 63
  br i1 %188, label %lookup_desc.i186, label %skip_dtor.i185

lookup_desc.i186:                                 ; preds = %do_free.i182
  %idx.i187 = zext nneg i32 %tid.i184 to i64
  %slot.i188 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i187
  %desc.i189 = load ptr, ptr %slot.i188, align 8
  %189 = icmp eq ptr %desc.i189, null
  br i1 %189, label %skip_dtor.i185, label %read_dtor.i190

read_dtor.i190:                                   ; preds = %lookup_desc.i186
  %dtorp.i191 = getelementptr inbounds nuw i8, ptr %desc.i189, i64 16
  %dtor.i192 = load ptr, ptr %dtorp.i191, align 8
  %190 = icmp eq ptr %dtor.i192, null
  br i1 %190, label %skip_dtor.i185, label %call_dtor.i193

call_dtor.i193:                                   ; preds = %read_dtor.i190
  tail call void %dtor.i192(ptr nonnull %155)
  br label %skip_dtor.i185

skip_dtor.i185:                                   ; preds = %call_dtor.i193, %read_dtor.i190, %lookup_desc.i186, %do_free.i182
  tail call void @bucle_pool_free(ptr %hdr.i179)
  br label %bucle_arc_release.exit194

bucle_arc_release.exit194:                        ; preds = %bucle_arc_release.exit178, %skip_dtor.i185
  %191 = load i64, ptr @__bucle.src.1.i, align 8
  %192 = load i64, ptr @__bucle.src.1.j, align 8
  %193 = sitofp i64 %191 to double
  %194 = sitofp i64 %192 to double
  %195 = fdiv double %193, %194
  store double %195, ptr @__bucle.src.1.r, align 8
  %196 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.f64, double %195)
  %putchar.i195 = tail call i32 @putchar(i32 10)
  %197 = load i64, ptr @__bucle.src.1.b, align 8
  %198 = load double, ptr @__bucle.src.1.r, align 8
  %199 = sitofp i64 %197 to double
  %200 = fcmp ogt double %198, %199
  %201 = select i1 %200, ptr @.str.true, ptr @.str.false
  %202 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.str.4.22, ptr nonnull %201)
  %203 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.260, i64 1)
  %204 = getelementptr inbounds nuw i8, ptr %203, i64 16
  %205 = load ptr, ptr %204, align 8, !tbaa !18
  %206 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef %205) #25
  %207 = load double, ptr @__bucle.src.1.r, align 8
  %208 = load i64, ptr @__bucle.src.1.t, align 8
  %209 = sitofp i64 %208 to double
  %210 = fcmp oeq double %207, %209
  %211 = select i1 %210, ptr @.str.true, ptr @.str.false
  %212 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.str.4.22, ptr nonnull %211)
  %213 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.260, i64 1)
  %214 = getelementptr inbounds nuw i8, ptr %213, i64 16
  %215 = load ptr, ptr %214, align 8, !tbaa !18
  %216 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef %215) #25
  %217 = load i64, ptr @__bucle.src.2.si, align 8
  %218 = icmp sgt i64 %217, 1
  %219 = select i1 %218, ptr @.str.true, ptr @.str.false
  %220 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.str.4.22, ptr nonnull %219)
  %221 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.260, i64 1)
  %222 = getelementptr inbounds nuw i8, ptr %221, i64 16
  %223 = load ptr, ptr %222, align 8, !tbaa !18
  %224 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef %223) #25
  %225 = load i64, ptr @__bucle.src.1.t, align 8
  %226 = load double, ptr @__bucle.src.1.r, align 8
  %227 = sitofp i64 %225 to double
  %228 = fcmp olt double %226, %227
  %229 = select i1 %228, ptr @.str.true, ptr @.str.false
  %230 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.str.4.22, ptr nonnull %229)
  %231 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.260, i64 1)
  %232 = getelementptr inbounds nuw i8, ptr %231, i64 16
  %233 = load ptr, ptr %232, align 8, !tbaa !18
  %234 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef %233) #25
  %235 = load double, ptr @__bucle.src.1.r, align 8
  %236 = load i64, ptr @__bucle.src.2.lw, align 8
  %237 = sitofp i64 %236 to double
  %238 = fcmp olt double %235, %237
  %239 = select i1 %238, ptr @.str.true, ptr @.str.false
  %240 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.str.4.22, ptr nonnull %239)
  %241 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.260, i64 1)
  %242 = getelementptr inbounds nuw i8, ptr %241, i64 16
  %243 = load ptr, ptr %242, align 8, !tbaa !18
  %244 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef %243) #25
  %245 = load i64, ptr @__bucle.src.1.w, align 8
  %.not = icmp eq i64 %245, 6
  %246 = select i1 %.not, ptr @.str.false, ptr @.str.true
  %247 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.str.4.22, ptr nonnull %246)
  %putchar.i196 = tail call i32 @putchar(i32 10)
  %hdr.i197 = getelementptr i8, ptr %241, i64 -16
  %rc.i198 = load i64, ptr %hdr.i197, align 8
  %rc1.i199 = add i64 %rc.i198, -1
  store i64 %rc1.i199, ptr %hdr.i197, align 8
  %248 = icmp eq i64 %rc1.i199, 0
  br i1 %248, label %do_free.i200, label %bucle_arc_release.exit212

do_free.i200:                                     ; preds = %bucle_arc_release.exit194
  %tidp.i201 = getelementptr i8, ptr %241, i64 -8
  %tid.i202 = load i32, ptr %tidp.i201, align 4
  %249 = add i32 %tid.i202, -1
  %250 = icmp ult i32 %249, 63
  br i1 %250, label %lookup_desc.i204, label %skip_dtor.i203

lookup_desc.i204:                                 ; preds = %do_free.i200
  %idx.i205 = zext nneg i32 %tid.i202 to i64
  %slot.i206 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i205
  %desc.i207 = load ptr, ptr %slot.i206, align 8
  %251 = icmp eq ptr %desc.i207, null
  br i1 %251, label %skip_dtor.i203, label %read_dtor.i208

read_dtor.i208:                                   ; preds = %lookup_desc.i204
  %dtorp.i209 = getelementptr inbounds nuw i8, ptr %desc.i207, i64 16
  %dtor.i210 = load ptr, ptr %dtorp.i209, align 8
  %252 = icmp eq ptr %dtor.i210, null
  br i1 %252, label %skip_dtor.i203, label %call_dtor.i211

call_dtor.i211:                                   ; preds = %read_dtor.i208
  tail call void %dtor.i210(ptr nonnull %241)
  br label %skip_dtor.i203

skip_dtor.i203:                                   ; preds = %call_dtor.i211, %read_dtor.i208, %lookup_desc.i204, %do_free.i200
  tail call void @bucle_pool_free(ptr %hdr.i197)
  br label %bucle_arc_release.exit212

bucle_arc_release.exit212:                        ; preds = %bucle_arc_release.exit194, %skip_dtor.i203
  %hdr.i213 = getelementptr i8, ptr %231, i64 -16
  %rc.i214 = load i64, ptr %hdr.i213, align 4
  %rc1.i215 = add i64 %rc.i214, -1
  store i64 %rc1.i215, ptr %hdr.i213, align 4
  %253 = icmp eq i64 %rc1.i215, 0
  br i1 %253, label %do_free.i216, label %bucle_arc_release.exit228

do_free.i216:                                     ; preds = %bucle_arc_release.exit212
  %tidp.i217 = getelementptr i8, ptr %231, i64 -8
  %tid.i218 = load i32, ptr %tidp.i217, align 4
  %254 = add i32 %tid.i218, -1
  %255 = icmp ult i32 %254, 63
  br i1 %255, label %lookup_desc.i220, label %skip_dtor.i219

lookup_desc.i220:                                 ; preds = %do_free.i216
  %idx.i221 = zext nneg i32 %tid.i218 to i64
  %slot.i222 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i221
  %desc.i223 = load ptr, ptr %slot.i222, align 8
  %256 = icmp eq ptr %desc.i223, null
  br i1 %256, label %skip_dtor.i219, label %read_dtor.i224

read_dtor.i224:                                   ; preds = %lookup_desc.i220
  %dtorp.i225 = getelementptr inbounds nuw i8, ptr %desc.i223, i64 16
  %dtor.i226 = load ptr, ptr %dtorp.i225, align 8
  %257 = icmp eq ptr %dtor.i226, null
  br i1 %257, label %skip_dtor.i219, label %call_dtor.i227

call_dtor.i227:                                   ; preds = %read_dtor.i224
  tail call void %dtor.i226(ptr nonnull %231)
  br label %skip_dtor.i219

skip_dtor.i219:                                   ; preds = %call_dtor.i227, %read_dtor.i224, %lookup_desc.i220, %do_free.i216
  tail call void @bucle_pool_free(ptr %hdr.i213)
  br label %bucle_arc_release.exit228

bucle_arc_release.exit228:                        ; preds = %bucle_arc_release.exit212, %skip_dtor.i219
  %hdr.i229 = getelementptr i8, ptr %221, i64 -16
  %rc.i230 = load i64, ptr %hdr.i229, align 4
  %rc1.i231 = add i64 %rc.i230, -1
  store i64 %rc1.i231, ptr %hdr.i229, align 4
  %258 = icmp eq i64 %rc1.i231, 0
  br i1 %258, label %do_free.i232, label %bucle_arc_release.exit244

do_free.i232:                                     ; preds = %bucle_arc_release.exit228
  %tidp.i233 = getelementptr i8, ptr %221, i64 -8
  %tid.i234 = load i32, ptr %tidp.i233, align 4
  %259 = add i32 %tid.i234, -1
  %260 = icmp ult i32 %259, 63
  br i1 %260, label %lookup_desc.i236, label %skip_dtor.i235

lookup_desc.i236:                                 ; preds = %do_free.i232
  %idx.i237 = zext nneg i32 %tid.i234 to i64
  %slot.i238 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i237
  %desc.i239 = load ptr, ptr %slot.i238, align 8
  %261 = icmp eq ptr %desc.i239, null
  br i1 %261, label %skip_dtor.i235, label %read_dtor.i240

read_dtor.i240:                                   ; preds = %lookup_desc.i236
  %dtorp.i241 = getelementptr inbounds nuw i8, ptr %desc.i239, i64 16
  %dtor.i242 = load ptr, ptr %dtorp.i241, align 8
  %262 = icmp eq ptr %dtor.i242, null
  br i1 %262, label %skip_dtor.i235, label %call_dtor.i243

call_dtor.i243:                                   ; preds = %read_dtor.i240
  tail call void %dtor.i242(ptr nonnull %221)
  br label %skip_dtor.i235

skip_dtor.i235:                                   ; preds = %call_dtor.i243, %read_dtor.i240, %lookup_desc.i236, %do_free.i232
  tail call void @bucle_pool_free(ptr %hdr.i229)
  br label %bucle_arc_release.exit244

bucle_arc_release.exit244:                        ; preds = %bucle_arc_release.exit228, %skip_dtor.i235
  %hdr.i245 = getelementptr i8, ptr %213, i64 -16
  %rc.i246 = load i64, ptr %hdr.i245, align 4
  %rc1.i247 = add i64 %rc.i246, -1
  store i64 %rc1.i247, ptr %hdr.i245, align 4
  %263 = icmp eq i64 %rc1.i247, 0
  br i1 %263, label %do_free.i248, label %bucle_arc_release.exit260

do_free.i248:                                     ; preds = %bucle_arc_release.exit244
  %tidp.i249 = getelementptr i8, ptr %213, i64 -8
  %tid.i250 = load i32, ptr %tidp.i249, align 4
  %264 = add i32 %tid.i250, -1
  %265 = icmp ult i32 %264, 63
  br i1 %265, label %lookup_desc.i252, label %skip_dtor.i251

lookup_desc.i252:                                 ; preds = %do_free.i248
  %idx.i253 = zext nneg i32 %tid.i250 to i64
  %slot.i254 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i253
  %desc.i255 = load ptr, ptr %slot.i254, align 8
  %266 = icmp eq ptr %desc.i255, null
  br i1 %266, label %skip_dtor.i251, label %read_dtor.i256

read_dtor.i256:                                   ; preds = %lookup_desc.i252
  %dtorp.i257 = getelementptr inbounds nuw i8, ptr %desc.i255, i64 16
  %dtor.i258 = load ptr, ptr %dtorp.i257, align 8
  %267 = icmp eq ptr %dtor.i258, null
  br i1 %267, label %skip_dtor.i251, label %call_dtor.i259

call_dtor.i259:                                   ; preds = %read_dtor.i256
  tail call void %dtor.i258(ptr nonnull %213)
  br label %skip_dtor.i251

skip_dtor.i251:                                   ; preds = %call_dtor.i259, %read_dtor.i256, %lookup_desc.i252, %do_free.i248
  tail call void @bucle_pool_free(ptr %hdr.i245)
  br label %bucle_arc_release.exit260

bucle_arc_release.exit260:                        ; preds = %bucle_arc_release.exit244, %skip_dtor.i251
  %hdr.i261 = getelementptr i8, ptr %203, i64 -16
  %rc.i262 = load i64, ptr %hdr.i261, align 4
  %rc1.i263 = add i64 %rc.i262, -1
  store i64 %rc1.i263, ptr %hdr.i261, align 4
  %268 = icmp eq i64 %rc1.i263, 0
  br i1 %268, label %do_free.i264, label %bucle_arc_release.exit276

do_free.i264:                                     ; preds = %bucle_arc_release.exit260
  %tidp.i265 = getelementptr i8, ptr %203, i64 -8
  %tid.i266 = load i32, ptr %tidp.i265, align 4
  %269 = add i32 %tid.i266, -1
  %270 = icmp ult i32 %269, 63
  br i1 %270, label %lookup_desc.i268, label %skip_dtor.i267

lookup_desc.i268:                                 ; preds = %do_free.i264
  %idx.i269 = zext nneg i32 %tid.i266 to i64
  %slot.i270 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i269
  %desc.i271 = load ptr, ptr %slot.i270, align 8
  %271 = icmp eq ptr %desc.i271, null
  br i1 %271, label %skip_dtor.i267, label %read_dtor.i272

read_dtor.i272:                                   ; preds = %lookup_desc.i268
  %dtorp.i273 = getelementptr inbounds nuw i8, ptr %desc.i271, i64 16
  %dtor.i274 = load ptr, ptr %dtorp.i273, align 8
  %272 = icmp eq ptr %dtor.i274, null
  br i1 %272, label %skip_dtor.i267, label %call_dtor.i275

call_dtor.i275:                                   ; preds = %read_dtor.i272
  tail call void %dtor.i274(ptr nonnull %203)
  br label %skip_dtor.i267

skip_dtor.i267:                                   ; preds = %call_dtor.i275, %read_dtor.i272, %lookup_desc.i268, %do_free.i264
  tail call void @bucle_pool_free(ptr %hdr.i261)
  br label %bucle_arc_release.exit276

bucle_arc_release.exit276:                        ; preds = %bucle_arc_release.exit260, %skip_dtor.i267
  %273 = load i64, ptr @__bucle.src.1.b, align 8
  %274 = sub i64 0, %273
  %275 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %274)
  %276 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.260, i64 1)
  %277 = getelementptr inbounds nuw i8, ptr %276, i64 16
  %278 = load ptr, ptr %277, align 8, !tbaa !18
  %279 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef %278) #25
  %280 = load i64, ptr @__bucle.src.1.t, align 8
  %281 = sub i64 0, %280
  %282 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %281)
  %283 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.260, i64 1)
  %284 = getelementptr inbounds nuw i8, ptr %283, i64 16
  %285 = load ptr, ptr %284, align 8, !tbaa !18
  %286 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef %285) #25
  %287 = load i64, ptr @__bucle.src.1.t, align 8
  %288 = sub i64 0, %287
  %289 = sitofp i64 %288 to double
  %290 = fadd double %289, 5.000000e-01
  %291 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.f64, double %290)
  %292 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.260, i64 1)
  %293 = getelementptr inbounds nuw i8, ptr %292, i64 16
  %294 = load ptr, ptr %293, align 8, !tbaa !18
  %295 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef %294) #25
  %296 = load i64, ptr @__bucle.src.1.w, align 8
  %297 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %296)
  %298 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.260, i64 1)
  %299 = getelementptr inbounds nuw i8, ptr %298, i64 16
  %300 = load ptr, ptr %299, align 8, !tbaa !18
  %301 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef %300) #25
  %302 = load i64, ptr @__bucle.src.2.si, align 8
  %303 = sub i64 0, %302
  %304 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %303)
  %305 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.260, i64 1)
  %306 = getelementptr inbounds nuw i8, ptr %305, i64 16
  %307 = load ptr, ptr %306, align 8, !tbaa !18
  %308 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef %307) #25
  %309 = load i64, ptr @__bucle.src.1.b, align 8
  %310 = xor i64 %309, -1
  %311 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %310)
  %312 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.260, i64 1)
  %313 = getelementptr inbounds nuw i8, ptr %312, i64 16
  %314 = load ptr, ptr %313, align 8, !tbaa !18
  %315 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef %314) #25
  %316 = load i64, ptr @__bucle.src.1.t, align 8
  %317 = xor i64 %316, -1
  %318 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %317)
  %putchar.i277 = tail call i32 @putchar(i32 10)
  %hdr.i278 = getelementptr i8, ptr %312, i64 -16
  %rc.i279 = load i64, ptr %hdr.i278, align 8
  %rc1.i280 = add i64 %rc.i279, -1
  store i64 %rc1.i280, ptr %hdr.i278, align 8
  %319 = icmp eq i64 %rc1.i280, 0
  br i1 %319, label %do_free.i281, label %bucle_arc_release.exit293

do_free.i281:                                     ; preds = %bucle_arc_release.exit276
  %tidp.i282 = getelementptr i8, ptr %312, i64 -8
  %tid.i283 = load i32, ptr %tidp.i282, align 4
  %320 = add i32 %tid.i283, -1
  %321 = icmp ult i32 %320, 63
  br i1 %321, label %lookup_desc.i285, label %skip_dtor.i284

lookup_desc.i285:                                 ; preds = %do_free.i281
  %idx.i286 = zext nneg i32 %tid.i283 to i64
  %slot.i287 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i286
  %desc.i288 = load ptr, ptr %slot.i287, align 8
  %322 = icmp eq ptr %desc.i288, null
  br i1 %322, label %skip_dtor.i284, label %read_dtor.i289

read_dtor.i289:                                   ; preds = %lookup_desc.i285
  %dtorp.i290 = getelementptr inbounds nuw i8, ptr %desc.i288, i64 16
  %dtor.i291 = load ptr, ptr %dtorp.i290, align 8
  %323 = icmp eq ptr %dtor.i291, null
  br i1 %323, label %skip_dtor.i284, label %call_dtor.i292

call_dtor.i292:                                   ; preds = %read_dtor.i289
  tail call void %dtor.i291(ptr nonnull %312)
  br label %skip_dtor.i284

skip_dtor.i284:                                   ; preds = %call_dtor.i292, %read_dtor.i289, %lookup_desc.i285, %do_free.i281
  tail call void @bucle_pool_free(ptr %hdr.i278)
  br label %bucle_arc_release.exit293

bucle_arc_release.exit293:                        ; preds = %bucle_arc_release.exit276, %skip_dtor.i284
  %hdr.i294 = getelementptr i8, ptr %305, i64 -16
  %rc.i295 = load i64, ptr %hdr.i294, align 4
  %rc1.i296 = add i64 %rc.i295, -1
  store i64 %rc1.i296, ptr %hdr.i294, align 4
  %324 = icmp eq i64 %rc1.i296, 0
  br i1 %324, label %do_free.i297, label %bucle_arc_release.exit309

do_free.i297:                                     ; preds = %bucle_arc_release.exit293
  %tidp.i298 = getelementptr i8, ptr %305, i64 -8
  %tid.i299 = load i32, ptr %tidp.i298, align 4
  %325 = add i32 %tid.i299, -1
  %326 = icmp ult i32 %325, 63
  br i1 %326, label %lookup_desc.i301, label %skip_dtor.i300

lookup_desc.i301:                                 ; preds = %do_free.i297
  %idx.i302 = zext nneg i32 %tid.i299 to i64
  %slot.i303 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i302
  %desc.i304 = load ptr, ptr %slot.i303, align 8
  %327 = icmp eq ptr %desc.i304, null
  br i1 %327, label %skip_dtor.i300, label %read_dtor.i305

read_dtor.i305:                                   ; preds = %lookup_desc.i301
  %dtorp.i306 = getelementptr inbounds nuw i8, ptr %desc.i304, i64 16
  %dtor.i307 = load ptr, ptr %dtorp.i306, align 8
  %328 = icmp eq ptr %dtor.i307, null
  br i1 %328, label %skip_dtor.i300, label %call_dtor.i308

call_dtor.i308:                                   ; preds = %read_dtor.i305
  tail call void %dtor.i307(ptr nonnull %305)
  br label %skip_dtor.i300

skip_dtor.i300:                                   ; preds = %call_dtor.i308, %read_dtor.i305, %lookup_desc.i301, %do_free.i297
  tail call void @bucle_pool_free(ptr %hdr.i294)
  br label %bucle_arc_release.exit309

bucle_arc_release.exit309:                        ; preds = %bucle_arc_release.exit293, %skip_dtor.i300
  %hdr.i310 = getelementptr i8, ptr %298, i64 -16
  %rc.i311 = load i64, ptr %hdr.i310, align 4
  %rc1.i312 = add i64 %rc.i311, -1
  store i64 %rc1.i312, ptr %hdr.i310, align 4
  %329 = icmp eq i64 %rc1.i312, 0
  br i1 %329, label %do_free.i313, label %bucle_arc_release.exit325

do_free.i313:                                     ; preds = %bucle_arc_release.exit309
  %tidp.i314 = getelementptr i8, ptr %298, i64 -8
  %tid.i315 = load i32, ptr %tidp.i314, align 4
  %330 = add i32 %tid.i315, -1
  %331 = icmp ult i32 %330, 63
  br i1 %331, label %lookup_desc.i317, label %skip_dtor.i316

lookup_desc.i317:                                 ; preds = %do_free.i313
  %idx.i318 = zext nneg i32 %tid.i315 to i64
  %slot.i319 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i318
  %desc.i320 = load ptr, ptr %slot.i319, align 8
  %332 = icmp eq ptr %desc.i320, null
  br i1 %332, label %skip_dtor.i316, label %read_dtor.i321

read_dtor.i321:                                   ; preds = %lookup_desc.i317
  %dtorp.i322 = getelementptr inbounds nuw i8, ptr %desc.i320, i64 16
  %dtor.i323 = load ptr, ptr %dtorp.i322, align 8
  %333 = icmp eq ptr %dtor.i323, null
  br i1 %333, label %skip_dtor.i316, label %call_dtor.i324

call_dtor.i324:                                   ; preds = %read_dtor.i321
  tail call void %dtor.i323(ptr nonnull %298)
  br label %skip_dtor.i316

skip_dtor.i316:                                   ; preds = %call_dtor.i324, %read_dtor.i321, %lookup_desc.i317, %do_free.i313
  tail call void @bucle_pool_free(ptr %hdr.i310)
  br label %bucle_arc_release.exit325

bucle_arc_release.exit325:                        ; preds = %bucle_arc_release.exit309, %skip_dtor.i316
  %hdr.i326 = getelementptr i8, ptr %292, i64 -16
  %rc.i327 = load i64, ptr %hdr.i326, align 4
  %rc1.i328 = add i64 %rc.i327, -1
  store i64 %rc1.i328, ptr %hdr.i326, align 4
  %334 = icmp eq i64 %rc1.i328, 0
  br i1 %334, label %do_free.i329, label %bucle_arc_release.exit341

do_free.i329:                                     ; preds = %bucle_arc_release.exit325
  %tidp.i330 = getelementptr i8, ptr %292, i64 -8
  %tid.i331 = load i32, ptr %tidp.i330, align 4
  %335 = add i32 %tid.i331, -1
  %336 = icmp ult i32 %335, 63
  br i1 %336, label %lookup_desc.i333, label %skip_dtor.i332

lookup_desc.i333:                                 ; preds = %do_free.i329
  %idx.i334 = zext nneg i32 %tid.i331 to i64
  %slot.i335 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i334
  %desc.i336 = load ptr, ptr %slot.i335, align 8
  %337 = icmp eq ptr %desc.i336, null
  br i1 %337, label %skip_dtor.i332, label %read_dtor.i337

read_dtor.i337:                                   ; preds = %lookup_desc.i333
  %dtorp.i338 = getelementptr inbounds nuw i8, ptr %desc.i336, i64 16
  %dtor.i339 = load ptr, ptr %dtorp.i338, align 8
  %338 = icmp eq ptr %dtor.i339, null
  br i1 %338, label %skip_dtor.i332, label %call_dtor.i340

call_dtor.i340:                                   ; preds = %read_dtor.i337
  tail call void %dtor.i339(ptr nonnull %292)
  br label %skip_dtor.i332

skip_dtor.i332:                                   ; preds = %call_dtor.i340, %read_dtor.i337, %lookup_desc.i333, %do_free.i329
  tail call void @bucle_pool_free(ptr %hdr.i326)
  br label %bucle_arc_release.exit341

bucle_arc_release.exit341:                        ; preds = %bucle_arc_release.exit325, %skip_dtor.i332
  %hdr.i342 = getelementptr i8, ptr %283, i64 -16
  %rc.i343 = load i64, ptr %hdr.i342, align 4
  %rc1.i344 = add i64 %rc.i343, -1
  store i64 %rc1.i344, ptr %hdr.i342, align 4
  %339 = icmp eq i64 %rc1.i344, 0
  br i1 %339, label %do_free.i345, label %bucle_arc_release.exit357

do_free.i345:                                     ; preds = %bucle_arc_release.exit341
  %tidp.i346 = getelementptr i8, ptr %283, i64 -8
  %tid.i347 = load i32, ptr %tidp.i346, align 4
  %340 = add i32 %tid.i347, -1
  %341 = icmp ult i32 %340, 63
  br i1 %341, label %lookup_desc.i349, label %skip_dtor.i348

lookup_desc.i349:                                 ; preds = %do_free.i345
  %idx.i350 = zext nneg i32 %tid.i347 to i64
  %slot.i351 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i350
  %desc.i352 = load ptr, ptr %slot.i351, align 8
  %342 = icmp eq ptr %desc.i352, null
  br i1 %342, label %skip_dtor.i348, label %read_dtor.i353

read_dtor.i353:                                   ; preds = %lookup_desc.i349
  %dtorp.i354 = getelementptr inbounds nuw i8, ptr %desc.i352, i64 16
  %dtor.i355 = load ptr, ptr %dtorp.i354, align 8
  %343 = icmp eq ptr %dtor.i355, null
  br i1 %343, label %skip_dtor.i348, label %call_dtor.i356

call_dtor.i356:                                   ; preds = %read_dtor.i353
  tail call void %dtor.i355(ptr nonnull %283)
  br label %skip_dtor.i348

skip_dtor.i348:                                   ; preds = %call_dtor.i356, %read_dtor.i353, %lookup_desc.i349, %do_free.i345
  tail call void @bucle_pool_free(ptr %hdr.i342)
  br label %bucle_arc_release.exit357

bucle_arc_release.exit357:                        ; preds = %bucle_arc_release.exit341, %skip_dtor.i348
  %hdr.i358 = getelementptr i8, ptr %276, i64 -16
  %rc.i359 = load i64, ptr %hdr.i358, align 4
  %rc1.i360 = add i64 %rc.i359, -1
  store i64 %rc1.i360, ptr %hdr.i358, align 4
  %344 = icmp eq i64 %rc1.i360, 0
  br i1 %344, label %do_free.i361, label %bucle_arc_release.exit373

do_free.i361:                                     ; preds = %bucle_arc_release.exit357
  %tidp.i362 = getelementptr i8, ptr %276, i64 -8
  %tid.i363 = load i32, ptr %tidp.i362, align 4
  %345 = add i32 %tid.i363, -1
  %346 = icmp ult i32 %345, 63
  br i1 %346, label %lookup_desc.i365, label %skip_dtor.i364

lookup_desc.i365:                                 ; preds = %do_free.i361
  %idx.i366 = zext nneg i32 %tid.i363 to i64
  %slot.i367 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i366
  %desc.i368 = load ptr, ptr %slot.i367, align 8
  %347 = icmp eq ptr %desc.i368, null
  br i1 %347, label %skip_dtor.i364, label %read_dtor.i369

read_dtor.i369:                                   ; preds = %lookup_desc.i365
  %dtorp.i370 = getelementptr inbounds nuw i8, ptr %desc.i368, i64 16
  %dtor.i371 = load ptr, ptr %dtorp.i370, align 8
  %348 = icmp eq ptr %dtor.i371, null
  br i1 %348, label %skip_dtor.i364, label %call_dtor.i372

call_dtor.i372:                                   ; preds = %read_dtor.i369
  tail call void %dtor.i371(ptr nonnull %276)
  br label %skip_dtor.i364

skip_dtor.i364:                                   ; preds = %call_dtor.i372, %read_dtor.i369, %lookup_desc.i365, %do_free.i361
  tail call void @bucle_pool_free(ptr %hdr.i358)
  br label %bucle_arc_release.exit373

bucle_arc_release.exit373:                        ; preds = %bucle_arc_release.exit357, %skip_dtor.i364
  %349 = load i64, ptr @__bucle.src.1.b, align 8
  %350 = and i64 %349, 3
  %351 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %350)
  %352 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.260, i64 1)
  %353 = getelementptr inbounds nuw i8, ptr %352, i64 16
  %354 = load ptr, ptr %353, align 8, !tbaa !18
  %355 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef %354) #25
  %356 = load i64, ptr @__bucle.src.1.w, align 8
  %357 = shl i64 %356, 1
  %358 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %357)
  %359 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.260, i64 1)
  %360 = getelementptr inbounds nuw i8, ptr %359, i64 16
  %361 = load ptr, ptr %360, align 8, !tbaa !18
  %362 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef %361) #25
  %363 = load i64, ptr @__bucle.src.1.t, align 8
  %364 = xor i64 %363, 1
  %365 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %364)
  %366 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.260, i64 1)
  %367 = getelementptr inbounds nuw i8, ptr %366, i64 16
  %368 = load ptr, ptr %367, align 8, !tbaa !18
  %369 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef %368) #25
  %370 = load i64, ptr @__bucle.src.1.b, align 8
  %371 = load i64, ptr @__bucle.src.1.t, align 8
  %372 = or i64 %371, %370
  %373 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %372)
  %374 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.260, i64 1)
  %375 = getelementptr inbounds nuw i8, ptr %374, i64 16
  %376 = load ptr, ptr %375, align 8, !tbaa !18
  %377 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef %376) #25
  %378 = load i64, ptr @__bucle.src.2.lw, align 8
  %379 = lshr i64 %378, 2
  %380 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %379)
  %381 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.260, i64 1)
  %382 = getelementptr inbounds nuw i8, ptr %381, i64 16
  %383 = load ptr, ptr %382, align 8, !tbaa !18
  %384 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef %383) #25
  %385 = load i64, ptr @__bucle.src.2.si, align 8
  %386 = and i64 %385, 7
  %387 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %386)
  %putchar.i374 = tail call i32 @putchar(i32 10)
  %hdr.i375 = getelementptr i8, ptr %381, i64 -16
  %rc.i376 = load i64, ptr %hdr.i375, align 8
  %rc1.i377 = add i64 %rc.i376, -1
  store i64 %rc1.i377, ptr %hdr.i375, align 8
  %388 = icmp eq i64 %rc1.i377, 0
  br i1 %388, label %do_free.i378, label %bucle_arc_release.exit390

do_free.i378:                                     ; preds = %bucle_arc_release.exit373
  %tidp.i379 = getelementptr i8, ptr %381, i64 -8
  %tid.i380 = load i32, ptr %tidp.i379, align 4
  %389 = add i32 %tid.i380, -1
  %390 = icmp ult i32 %389, 63
  br i1 %390, label %lookup_desc.i382, label %skip_dtor.i381

lookup_desc.i382:                                 ; preds = %do_free.i378
  %idx.i383 = zext nneg i32 %tid.i380 to i64
  %slot.i384 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i383
  %desc.i385 = load ptr, ptr %slot.i384, align 8
  %391 = icmp eq ptr %desc.i385, null
  br i1 %391, label %skip_dtor.i381, label %read_dtor.i386

read_dtor.i386:                                   ; preds = %lookup_desc.i382
  %dtorp.i387 = getelementptr inbounds nuw i8, ptr %desc.i385, i64 16
  %dtor.i388 = load ptr, ptr %dtorp.i387, align 8
  %392 = icmp eq ptr %dtor.i388, null
  br i1 %392, label %skip_dtor.i381, label %call_dtor.i389

call_dtor.i389:                                   ; preds = %read_dtor.i386
  tail call void %dtor.i388(ptr nonnull %381)
  br label %skip_dtor.i381

skip_dtor.i381:                                   ; preds = %call_dtor.i389, %read_dtor.i386, %lookup_desc.i382, %do_free.i378
  tail call void @bucle_pool_free(ptr %hdr.i375)
  br label %bucle_arc_release.exit390

bucle_arc_release.exit390:                        ; preds = %bucle_arc_release.exit373, %skip_dtor.i381
  %hdr.i391 = getelementptr i8, ptr %374, i64 -16
  %rc.i392 = load i64, ptr %hdr.i391, align 4
  %rc1.i393 = add i64 %rc.i392, -1
  store i64 %rc1.i393, ptr %hdr.i391, align 4
  %393 = icmp eq i64 %rc1.i393, 0
  br i1 %393, label %do_free.i394, label %bucle_arc_release.exit406

do_free.i394:                                     ; preds = %bucle_arc_release.exit390
  %tidp.i395 = getelementptr i8, ptr %374, i64 -8
  %tid.i396 = load i32, ptr %tidp.i395, align 4
  %394 = add i32 %tid.i396, -1
  %395 = icmp ult i32 %394, 63
  br i1 %395, label %lookup_desc.i398, label %skip_dtor.i397

lookup_desc.i398:                                 ; preds = %do_free.i394
  %idx.i399 = zext nneg i32 %tid.i396 to i64
  %slot.i400 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i399
  %desc.i401 = load ptr, ptr %slot.i400, align 8
  %396 = icmp eq ptr %desc.i401, null
  br i1 %396, label %skip_dtor.i397, label %read_dtor.i402

read_dtor.i402:                                   ; preds = %lookup_desc.i398
  %dtorp.i403 = getelementptr inbounds nuw i8, ptr %desc.i401, i64 16
  %dtor.i404 = load ptr, ptr %dtorp.i403, align 8
  %397 = icmp eq ptr %dtor.i404, null
  br i1 %397, label %skip_dtor.i397, label %call_dtor.i405

call_dtor.i405:                                   ; preds = %read_dtor.i402
  tail call void %dtor.i404(ptr nonnull %374)
  br label %skip_dtor.i397

skip_dtor.i397:                                   ; preds = %call_dtor.i405, %read_dtor.i402, %lookup_desc.i398, %do_free.i394
  tail call void @bucle_pool_free(ptr %hdr.i391)
  br label %bucle_arc_release.exit406

bucle_arc_release.exit406:                        ; preds = %bucle_arc_release.exit390, %skip_dtor.i397
  %hdr.i407 = getelementptr i8, ptr %366, i64 -16
  %rc.i408 = load i64, ptr %hdr.i407, align 4
  %rc1.i409 = add i64 %rc.i408, -1
  store i64 %rc1.i409, ptr %hdr.i407, align 4
  %398 = icmp eq i64 %rc1.i409, 0
  br i1 %398, label %do_free.i410, label %bucle_arc_release.exit422

do_free.i410:                                     ; preds = %bucle_arc_release.exit406
  %tidp.i411 = getelementptr i8, ptr %366, i64 -8
  %tid.i412 = load i32, ptr %tidp.i411, align 4
  %399 = add i32 %tid.i412, -1
  %400 = icmp ult i32 %399, 63
  br i1 %400, label %lookup_desc.i414, label %skip_dtor.i413

lookup_desc.i414:                                 ; preds = %do_free.i410
  %idx.i415 = zext nneg i32 %tid.i412 to i64
  %slot.i416 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i415
  %desc.i417 = load ptr, ptr %slot.i416, align 8
  %401 = icmp eq ptr %desc.i417, null
  br i1 %401, label %skip_dtor.i413, label %read_dtor.i418

read_dtor.i418:                                   ; preds = %lookup_desc.i414
  %dtorp.i419 = getelementptr inbounds nuw i8, ptr %desc.i417, i64 16
  %dtor.i420 = load ptr, ptr %dtorp.i419, align 8
  %402 = icmp eq ptr %dtor.i420, null
  br i1 %402, label %skip_dtor.i413, label %call_dtor.i421

call_dtor.i421:                                   ; preds = %read_dtor.i418
  tail call void %dtor.i420(ptr nonnull %366)
  br label %skip_dtor.i413

skip_dtor.i413:                                   ; preds = %call_dtor.i421, %read_dtor.i418, %lookup_desc.i414, %do_free.i410
  tail call void @bucle_pool_free(ptr %hdr.i407)
  br label %bucle_arc_release.exit422

bucle_arc_release.exit422:                        ; preds = %bucle_arc_release.exit406, %skip_dtor.i413
  %hdr.i423 = getelementptr i8, ptr %359, i64 -16
  %rc.i424 = load i64, ptr %hdr.i423, align 4
  %rc1.i425 = add i64 %rc.i424, -1
  store i64 %rc1.i425, ptr %hdr.i423, align 4
  %403 = icmp eq i64 %rc1.i425, 0
  br i1 %403, label %do_free.i426, label %bucle_arc_release.exit438

do_free.i426:                                     ; preds = %bucle_arc_release.exit422
  %tidp.i427 = getelementptr i8, ptr %359, i64 -8
  %tid.i428 = load i32, ptr %tidp.i427, align 4
  %404 = add i32 %tid.i428, -1
  %405 = icmp ult i32 %404, 63
  br i1 %405, label %lookup_desc.i430, label %skip_dtor.i429

lookup_desc.i430:                                 ; preds = %do_free.i426
  %idx.i431 = zext nneg i32 %tid.i428 to i64
  %slot.i432 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i431
  %desc.i433 = load ptr, ptr %slot.i432, align 8
  %406 = icmp eq ptr %desc.i433, null
  br i1 %406, label %skip_dtor.i429, label %read_dtor.i434

read_dtor.i434:                                   ; preds = %lookup_desc.i430
  %dtorp.i435 = getelementptr inbounds nuw i8, ptr %desc.i433, i64 16
  %dtor.i436 = load ptr, ptr %dtorp.i435, align 8
  %407 = icmp eq ptr %dtor.i436, null
  br i1 %407, label %skip_dtor.i429, label %call_dtor.i437

call_dtor.i437:                                   ; preds = %read_dtor.i434
  tail call void %dtor.i436(ptr nonnull %359)
  br label %skip_dtor.i429

skip_dtor.i429:                                   ; preds = %call_dtor.i437, %read_dtor.i434, %lookup_desc.i430, %do_free.i426
  tail call void @bucle_pool_free(ptr %hdr.i423)
  br label %bucle_arc_release.exit438

bucle_arc_release.exit438:                        ; preds = %bucle_arc_release.exit422, %skip_dtor.i429
  %hdr.i439 = getelementptr i8, ptr %352, i64 -16
  %rc.i440 = load i64, ptr %hdr.i439, align 4
  %rc1.i441 = add i64 %rc.i440, -1
  store i64 %rc1.i441, ptr %hdr.i439, align 4
  %408 = icmp eq i64 %rc1.i441, 0
  br i1 %408, label %do_free.i442, label %bucle_arc_release.exit454

do_free.i442:                                     ; preds = %bucle_arc_release.exit438
  %tidp.i443 = getelementptr i8, ptr %352, i64 -8
  %tid.i444 = load i32, ptr %tidp.i443, align 4
  %409 = add i32 %tid.i444, -1
  %410 = icmp ult i32 %409, 63
  br i1 %410, label %lookup_desc.i446, label %skip_dtor.i445

lookup_desc.i446:                                 ; preds = %do_free.i442
  %idx.i447 = zext nneg i32 %tid.i444 to i64
  %slot.i448 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i447
  %desc.i449 = load ptr, ptr %slot.i448, align 8
  %411 = icmp eq ptr %desc.i449, null
  br i1 %411, label %skip_dtor.i445, label %read_dtor.i450

read_dtor.i450:                                   ; preds = %lookup_desc.i446
  %dtorp.i451 = getelementptr inbounds nuw i8, ptr %desc.i449, i64 16
  %dtor.i452 = load ptr, ptr %dtorp.i451, align 8
  %412 = icmp eq ptr %dtor.i452, null
  br i1 %412, label %skip_dtor.i445, label %call_dtor.i453

call_dtor.i453:                                   ; preds = %read_dtor.i450
  tail call void %dtor.i452(ptr nonnull %352)
  br label %skip_dtor.i445

skip_dtor.i445:                                   ; preds = %call_dtor.i453, %read_dtor.i450, %lookup_desc.i446, %do_free.i442
  tail call void @bucle_pool_free(ptr %hdr.i439)
  br label %bucle_arc_release.exit454

bucle_arc_release.exit454:                        ; preds = %bucle_arc_release.exit438, %skip_dtor.i445
  %413 = load i64, ptr @__bucle.src.1.t, align 8
  %414 = mul i64 %413, %413
  %415 = sitofp i64 %414 to double
  %416 = sitofp i64 %413 to double
  %417 = fdiv double %415, %416
  %418 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.f64, double %417)
  %419 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.260, i64 1)
  %420 = getelementptr inbounds nuw i8, ptr %419, i64 16
  %421 = load ptr, ptr %420, align 8, !tbaa !18
  %422 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef %421) #25
  %423 = load i64, ptr @__bucle.src.1.t, align 8
  %424 = sitofp i64 %423 to double
  %425 = tail call noundef double @llvm.sqrt.f64(double %424)
  %426 = fcmp olt double %425, %424
  %427 = select i1 %426, ptr @.str.true, ptr @.str.false
  %428 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.str.4.22, ptr nonnull %427)
  %429 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.260, i64 1)
  %430 = getelementptr inbounds nuw i8, ptr %429, i64 16
  %431 = load ptr, ptr %430, align 8, !tbaa !18
  %432 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef %431) #25
  %433 = load i64, ptr @__bucle.src.2.si, align 8
  %434 = tail call noundef range(i64 0, -9223372036854775807) i64 @llvm.abs.i64(i64 %433, i1 false)
  %435 = sitofp i64 %434 to double
  %436 = fmul double %435, 5.000000e-01
  %437 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.f64, double %436)
  %putchar.i455 = tail call i32 @putchar(i32 10)
  %hdr.i456 = getelementptr i8, ptr %429, i64 -16
  %rc.i457 = load i64, ptr %hdr.i456, align 8
  %rc1.i458 = add i64 %rc.i457, -1
  store i64 %rc1.i458, ptr %hdr.i456, align 8
  %438 = icmp eq i64 %rc1.i458, 0
  br i1 %438, label %do_free.i459, label %bucle_arc_release.exit471

do_free.i459:                                     ; preds = %bucle_arc_release.exit454
  %tidp.i460 = getelementptr i8, ptr %429, i64 -8
  %tid.i461 = load i32, ptr %tidp.i460, align 4
  %439 = add i32 %tid.i461, -1
  %440 = icmp ult i32 %439, 63
  br i1 %440, label %lookup_desc.i463, label %skip_dtor.i462

lookup_desc.i463:                                 ; preds = %do_free.i459
  %idx.i464 = zext nneg i32 %tid.i461 to i64
  %slot.i465 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i464
  %desc.i466 = load ptr, ptr %slot.i465, align 8
  %441 = icmp eq ptr %desc.i466, null
  br i1 %441, label %skip_dtor.i462, label %read_dtor.i467

read_dtor.i467:                                   ; preds = %lookup_desc.i463
  %dtorp.i468 = getelementptr inbounds nuw i8, ptr %desc.i466, i64 16
  %dtor.i469 = load ptr, ptr %dtorp.i468, align 8
  %442 = icmp eq ptr %dtor.i469, null
  br i1 %442, label %skip_dtor.i462, label %call_dtor.i470

call_dtor.i470:                                   ; preds = %read_dtor.i467
  tail call void %dtor.i469(ptr nonnull %429)
  br label %skip_dtor.i462

skip_dtor.i462:                                   ; preds = %call_dtor.i470, %read_dtor.i467, %lookup_desc.i463, %do_free.i459
  tail call void @bucle_pool_free(ptr %hdr.i456)
  br label %bucle_arc_release.exit471

bucle_arc_release.exit471:                        ; preds = %bucle_arc_release.exit454, %skip_dtor.i462
  %hdr.i472 = getelementptr i8, ptr %419, i64 -16
  %rc.i473 = load i64, ptr %hdr.i472, align 4
  %rc1.i474 = add i64 %rc.i473, -1
  store i64 %rc1.i474, ptr %hdr.i472, align 4
  %443 = icmp eq i64 %rc1.i474, 0
  br i1 %443, label %do_free.i475, label %bucle_arc_release.exit487

do_free.i475:                                     ; preds = %bucle_arc_release.exit471
  %tidp.i476 = getelementptr i8, ptr %419, i64 -8
  %tid.i477 = load i32, ptr %tidp.i476, align 4
  %444 = add i32 %tid.i477, -1
  %445 = icmp ult i32 %444, 63
  br i1 %445, label %lookup_desc.i479, label %skip_dtor.i478

lookup_desc.i479:                                 ; preds = %do_free.i475
  %idx.i480 = zext nneg i32 %tid.i477 to i64
  %slot.i481 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i480
  %desc.i482 = load ptr, ptr %slot.i481, align 8
  %446 = icmp eq ptr %desc.i482, null
  br i1 %446, label %skip_dtor.i478, label %read_dtor.i483

read_dtor.i483:                                   ; preds = %lookup_desc.i479
  %dtorp.i484 = getelementptr inbounds nuw i8, ptr %desc.i482, i64 16
  %dtor.i485 = load ptr, ptr %dtorp.i484, align 8
  %447 = icmp eq ptr %dtor.i485, null
  br i1 %447, label %skip_dtor.i478, label %call_dtor.i486

call_dtor.i486:                                   ; preds = %read_dtor.i483
  tail call void %dtor.i485(ptr nonnull %419)
  br label %skip_dtor.i478

skip_dtor.i478:                                   ; preds = %call_dtor.i486, %read_dtor.i483, %lookup_desc.i479, %do_free.i475
  tail call void @bucle_pool_free(ptr %hdr.i472)
  br label %bucle_arc_release.exit487

bucle_arc_release.exit487:                        ; preds = %bucle_arc_release.exit471, %skip_dtor.i478
  ret i32 0
}

; Function Attrs: nofree nounwind uwtable
define void @write_f64(double %0) local_unnamed_addr #1 {
entry:
  %1 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.f64, double %0)
  ret void
}

; Function Attrs: nofree nounwind uwtable
define void @write_newline() local_unnamed_addr #1 {
entry:
  %putchar = tail call i32 @putchar(i32 10)
  ret void
}

; Function Attrs: nofree nounwind uwtable
define void @write_bool(i1 %0) local_unnamed_addr #1 {
entry:
  %1 = select i1 %0, ptr @.str.true, ptr @.str.false
  %2 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.str.4.22, ptr nonnull %1)
  ret void
}

; Function Attrs: nofree nounwind uwtable
define void @write_i64(i64 %0) local_unnamed_addr #1 {
entry:
  %1 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %0)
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
define internal void @pascal_string_arc_destructor(ptr noundef readonly captures(address) %0) #2 {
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
declare dso_local void @free(ptr allocptr noundef captures(none)) local_unnamed_addr #3

; Function Attrs: nofree nounwind uwtable
define dso_local void @pascal_strings_init() local_unnamed_addr #4 {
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

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias ptr @bucle_arc_alloc_sized(i32 noundef %0, i64 noundef %1) local_unnamed_addr #5 {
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
define dso_local noundef nonnull ptr @pascal_string_from_literal(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #4 {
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
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str, i64 noundef %1) #25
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #25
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
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #6

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local noundef ptr @bucle_arc_retain(ptr noundef returned captures(address_is_null, ret: address, provenance) %0) local_unnamed_addr #7 {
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
declare i64 @llvm.umax.i64(i64, i64) #8

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #9

; Function Attrs: mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @realloc(ptr allocptr noundef captures(none), i64 noundef) local_unnamed_addr #10

; Function Attrs: nofree nounwind uwtable
define dso_local void @write_cstr(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #11 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %6, label %3

3:                                                ; preds = %1
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %5 = load ptr, ptr %4, align 8, !tbaa !18
  br label %6

6:                                                ; preds = %1, %3
  %7 = phi ptr [ %5, %3 ], [ @kPascalEmptyStringData, %1 ]
  %8 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef %7) #25
  ret void
}

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #12

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef range(i64 0, -9223372036854775807) i64 @pascal_abs_i64(i64 noundef %0) local_unnamed_addr #13 {
  %2 = tail call i64 @llvm.abs.i64(i64 %0, i1 false)
  ret i64 %2
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.abs.i64(i64, i1 immarg) #14

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef double @pascal_sqrt(double noundef %0) local_unnamed_addr #13 {
  %2 = tail call double @llvm.sqrt.f64(double %0)
  ret double %2
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.sqrt.f64(double) #8

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #15 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef nonnull @.str.11) #25
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef %0) #25
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #26
  unreachable
}

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #16

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #15 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef nonnull @.str.2.20) #25
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef %0) #25
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef nonnull @.str.3) #25
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %1) #25
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.31)
  tail call void @exit(i32 noundef 1) #26
  unreachable
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias ptr @bucle_pool_malloc(i64 noundef %0) local_unnamed_addr #17 {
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
  %52 = tail call dereferenceable_or_null(65536) ptr @malloc(i64 noundef 65536) #27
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
  %91 = tail call ptr @malloc(i64 noundef range(i64 273, 0) %90) #27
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
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #18

; Function Attrs: nounwind allockind("free") uwtable
define dso_local void @bucle_pool_free(ptr allocptr noundef %0) local_unnamed_addr #19 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %64, label %3

3:                                                ; preds = %1
  %4 = getelementptr inbounds i8, ptr %0, i64 -8
  %5 = load i64, ptr %4, align 8, !tbaa !42
  %6 = icmp eq i64 %5, 5498700876338124098
  br i1 %6, label %8, label %7, !prof !43

7:                                                ; preds = %3
  tail call fastcc void @pool_foreign_block(ptr noundef nonnull @.str.18) #28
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
define internal fastcc void @pool_foreign_block(ptr noundef %0) unnamed_addr #20 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef nonnull @.str.2.20) #25
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.22, ptr noundef %0) #25
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.32)
  tail call void @exit(i32 noundef 1) #26
  unreachable
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias ptr @bucle_pool_calloc(i64 noundef %0, i64 noundef %1) local_unnamed_addr #21 {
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
  %18 = tail call ptr @calloc(i64 noundef 1, i64 noundef range(i64 273, 0) %17) #29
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
declare { i64, i1 } @llvm.umul.with.overflow.i64(i64, i64) #8

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @calloc(i64 noundef, i64 noundef) local_unnamed_addr #22

; Function Attrs: nounwind allockind("realloc") allocsize(1) uwtable
define dso_local noalias ptr @bucle_pool_realloc(ptr allocptr noundef %0, i64 noundef %1) local_unnamed_addr #23 {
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
  tail call fastcc void @pool_foreign_block(ptr noundef nonnull @.str.1.19) #28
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
  %22 = tail call ptr @realloc(ptr noundef nonnull %12, i64 noundef range(i64 17, 0) %21) #30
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
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #24

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #24

attributes #0 = { uwtable }
attributes #1 = { nofree nounwind uwtable }
attributes #2 = { mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #3 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #4 = { nofree nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #5 = { mustprogress nofree nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #6 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #7 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #8 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #9 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #10 = { mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #11 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #12 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #13 = { mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #14 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #15 = { cold nofree noreturn nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #16 = { nofree noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #17 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(readwrite, target_mem0: none, target_mem1: none) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #18 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #19 = { nounwind allockind("free") uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #20 = { cold nofree noinline noreturn nounwind optsize uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #21 = { mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(readwrite, target_mem0: none, target_mem1: none) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #22 = { mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #23 = { nounwind allockind("realloc") allocsize(1) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #24 = { nofree nounwind }
attributes #25 = { nounwind }
attributes #26 = { cold noreturn nounwind }
attributes #27 = { allocsize(0) }
attributes #28 = { cold noreturn }
attributes #29 = { allocsize(0,1) }
attributes #30 = { allocsize(1) }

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
