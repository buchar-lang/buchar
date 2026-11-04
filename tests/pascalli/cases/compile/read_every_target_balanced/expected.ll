; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@__bucle.src.1.n = local_unnamed_addr global i64 0
@__bucle.src.1.b = local_unnamed_addr global i64 0
@__bucle.src.1.w = local_unnamed_addr global i64 0
@__bucle.src.1.k = local_unnamed_addr global i64 0
@__bucle.src.1.r = local_unnamed_addr global { i64, ptr } zeroinitializer
@__bucle.src.1.p = local_unnamed_addr global ptr null
@__bucle.src.1.a = local_unnamed_addr global [2 x i64] zeroinitializer
@__bucle.src.2.ca = local_unnamed_addr global [2 x i64] zeroinitializer
@__bucle.src.1.c = local_unnamed_addr global i64 0
@__bucle.src.1.d = local_unnamed_addr global i64 0
@__bucle.src.1.x = local_unnamed_addr global double 0.000000e+00
@__bucle.src.1.s = local_unnamed_addr global ptr null
@__bucle.src.1.t = local_unnamed_addr global ptr null
@__bucle.src.1.u = local_unnamed_addr global ptr null
@__bucle.src.1.f = global { i32, [9 x i8] } zeroinitializer
@__bucle.src.5.names = local_unnamed_addr global [2 x ptr] zeroinitializer
@.str.lit.30 = private unnamed_addr constant [4 x i8] c"new\00", align 1
@.str.lit.130 = private unnamed_addr constant [4 x i8] c"abc\00", align 1
@kPascalStringTypeId = internal unnamed_addr global i32 0, align 4
@kPascalStringDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str, i64 24, ptr @pascal_string_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str = private unnamed_addr constant [7 x i8] c"string\00", align 1
@kPascalEmptyStringData = internal global [1 x i8] zeroinitializer, align 1
@.str.3 = private unnamed_addr constant [55 x i8] c"runtime error: fixed-string capacity exceeded (length=\00", align 1
@.str.4 = private unnamed_addr constant [12 x i8] c", capacity=\00", align 1
@.str.6 = private unnamed_addr constant [29 x i8] c"runtime error: string index \00", align 1
@.str.7 = private unnamed_addr constant [38 x i8] c" out of range for a string of length \00", align 1
@.str.32 = private unnamed_addr constant [34 x i8] c"runtime error: out of memory in '\00", align 1
@.str.2.34 = private unnamed_addr constant [17 x i8] c"runtime error: '\00", align 1
@.str.3.35 = private unnamed_addr constant [15 x i8] c"' cannot hold \00", align 1
@.str.5.37 = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@.str.43 = private unnamed_addr constant [3 x i8] c"%c\00", align 1
@.str.1.44 = private unnamed_addr constant [7 x i8] c"%*[^\0A]\00", align 1
@_read_line_buf = private global [256 x i8] zeroinitializer, align 1
@.fmt.rd.str = private unnamed_addr constant [9 x i8] c"%255[^\0A]\00", align 1
@.fmt.skip.nl = private unnamed_addr constant [4 x i8] c"%*c\00", align 1
@.fmt.rd.i64 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@.fmt.rd.f64 = private unnamed_addr constant [4 x i8] c"%lf\00", align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat
@.bucle_arc_site = private unnamed_addr constant [18 x i8] c"ARC type registry\00", align 1
@str = private unnamed_addr constant [2 x i8] c")\00", align 1
@str.50 = private unnamed_addr constant [2 x i8] c"'\00", align 1
@str.51 = private unnamed_addr constant [10 x i8] c" elements\00", align 1

; Function Attrs: uwtable
define noundef i32 @main() local_unnamed_addr #0 {
entry:
  %val.i1.i = alloca i64, align 8
  %val.i.i = alloca i64, align 8
  %0 = alloca i8, align 1
  %1 = alloca i8, align 1
  %2 = alloca i8, align 1
  %3 = alloca i8, align 1
  %val.i7 = alloca double, align 8
  %val.i6 = alloca i64, align 8
  %val.i5 = alloca i64, align 8
  %val.i4 = alloca i64, align 8
  %val.i3 = alloca i64, align 8
  %val.i2 = alloca i64, align 8
  %val.i1 = alloca i64, align 8
  %val.i = alloca i64, align 8
  %4 = load i32, ptr @kPascalStringTypeId, align 4, !tbaa !11
  %5 = icmp eq i32 %4, 0
  br i1 %5, label %6, label %pascal_strings_init.exit

6:                                                ; preds = %entry
  %count.i.i = load i32, ptr @bucle_arc_count, align 4
  %7 = icmp ugt i32 %count.i.i, 63
  br i1 %7, label %registry_full.i.i, label %bucle_arc_register_type.exit.i

registry_full.i.i:                                ; preds = %6
  %8 = sext i32 %count.i.i to i64
  tail call void @bucle_rt_extent_error(ptr nonnull @.bucle_arc_site, i64 %8)
  unreachable

bucle_arc_register_type.exit.i:                   ; preds = %6
  %idx.i.i = zext nneg i32 %count.i.i to i64
  %slot.i.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i
  store ptr @kPascalStringDesc, ptr %slot.i.i, align 8
  %9 = add nuw nsw i32 %count.i.i, 1
  store i32 %9, ptr @bucle_arc_count, align 4
  store i32 %count.i.i, ptr @kPascalStringTypeId, align 4, !tbaa !11
  br label %pascal_strings_init.exit

pascal_strings_init.exit:                         ; preds = %entry, %bucle_arc_register_type.exit.i
  %10 = tail call dereferenceable_or_null(8) ptr @malloc(i64 8)
  %11 = icmp eq ptr %10, null
  br i1 %11, label %oom.err0, label %oom.ok1

oom.err0:                                         ; preds = %pascal_strings_init.exit
  tail call void @bucle_rt_out_of_memory(ptr nonnull @.str.lit.30)
  unreachable

oom.ok1:                                          ; preds = %pascal_strings_init.exit
  store ptr %10, ptr @__bucle.src.1.p, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %val.i)
  %12 = call i32 (ptr, ...) @scanf(ptr nonnull @.fmt.rd.i64, ptr nonnull %val.i)
  %13 = load i64, ptr %val.i, align 8
  call void @llvm.lifetime.end.p0(ptr nonnull %val.i)
  store i64 %13, ptr @__bucle.src.1.n, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %val.i1)
  %14 = call i32 (ptr, ...) @scanf(ptr nonnull @.fmt.rd.i64, ptr nonnull %val.i1)
  %15 = load i64, ptr %val.i1, align 8
  call void @llvm.lifetime.end.p0(ptr nonnull %val.i1)
  store i64 %15, ptr @__bucle.src.1.b, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %val.i2)
  %16 = call i32 (ptr, ...) @scanf(ptr nonnull @.fmt.rd.i64, ptr nonnull %val.i2)
  %17 = load i64, ptr %val.i2, align 8
  call void @llvm.lifetime.end.p0(ptr nonnull %val.i2)
  store i64 %17, ptr @__bucle.src.1.w, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %val.i3)
  %18 = call i32 (ptr, ...) @scanf(ptr nonnull @.fmt.rd.i64, ptr nonnull %val.i3)
  %19 = load i64, ptr %val.i3, align 8
  call void @llvm.lifetime.end.p0(ptr nonnull %val.i3)
  store i64 %19, ptr @__bucle.src.1.k, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %val.i4)
  %20 = call i32 (ptr, ...) @scanf(ptr nonnull @.fmt.rd.i64, ptr nonnull %val.i4)
  %21 = load i64, ptr %val.i4, align 8
  call void @llvm.lifetime.end.p0(ptr nonnull %val.i4)
  store i64 %21, ptr @__bucle.src.1.r, align 8
  %22 = load ptr, ptr @__bucle.src.1.p, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %val.i5)
  %23 = call i32 (ptr, ...) @scanf(ptr nonnull @.fmt.rd.i64, ptr nonnull %val.i5)
  %24 = load i64, ptr %val.i5, align 8
  call void @llvm.lifetime.end.p0(ptr nonnull %val.i5)
  store i64 %24, ptr %22, align 4
  call void @llvm.lifetime.start.p0(ptr nonnull %val.i6)
  %25 = call i32 (ptr, ...) @scanf(ptr nonnull @.fmt.rd.i64, ptr nonnull %val.i6)
  %26 = load i64, ptr %val.i6, align 8
  call void @llvm.lifetime.end.p0(ptr nonnull %val.i6)
  store i64 %26, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.a, i64 8), align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %val.i7)
  %27 = call i32 (ptr, ...) @scanf(ptr nonnull @.fmt.rd.f64, ptr nonnull %val.i7)
  %28 = load double, ptr %val.i7, align 8
  call void @llvm.lifetime.end.p0(ptr nonnull %val.i7)
  store double %28, ptr @__bucle.src.1.x, align 8
  %29 = load i64, ptr @__bucle.src.1.n, align 8
  %30 = call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.rd.i64, i64 %29)
  %31 = call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %32 = getelementptr inbounds nuw i8, ptr %31, i64 16
  %33 = load ptr, ptr %32, align 8, !tbaa !20
  store i8 32, ptr %33, align 1
  %34 = load ptr, ptr %32, align 8, !tbaa !20
  %35 = getelementptr inbounds nuw i8, ptr %34, i64 1
  store i8 0, ptr %35, align 1, !tbaa !25
  store i64 1, ptr %31, align 8, !tbaa !26
  %36 = load ptr, ptr %32, align 8, !tbaa !20
  %37 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.37, ptr noundef %36) #24
  %38 = load i64, ptr @__bucle.src.1.b, align 8
  %39 = call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.rd.i64, i64 %38)
  %40 = call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %41 = getelementptr inbounds nuw i8, ptr %40, i64 16
  %42 = load ptr, ptr %41, align 8, !tbaa !20
  store i8 32, ptr %42, align 1
  %43 = load ptr, ptr %41, align 8, !tbaa !20
  %44 = getelementptr inbounds nuw i8, ptr %43, i64 1
  store i8 0, ptr %44, align 1, !tbaa !25
  store i64 1, ptr %40, align 8, !tbaa !26
  %45 = load ptr, ptr %41, align 8, !tbaa !20
  %46 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.37, ptr noundef %45) #24
  %47 = load i64, ptr @__bucle.src.1.w, align 8
  %48 = call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.rd.i64, i64 %47)
  %49 = call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %50 = getelementptr inbounds nuw i8, ptr %49, i64 16
  %51 = load ptr, ptr %50, align 8, !tbaa !20
  store i8 32, ptr %51, align 1
  %52 = load ptr, ptr %50, align 8, !tbaa !20
  %53 = getelementptr inbounds nuw i8, ptr %52, i64 1
  store i8 0, ptr %53, align 1, !tbaa !25
  store i64 1, ptr %49, align 8, !tbaa !26
  %54 = load ptr, ptr %50, align 8, !tbaa !20
  %55 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.37, ptr noundef %54) #24
  %56 = load i64, ptr @__bucle.src.1.k, align 8
  %57 = call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.rd.i64, i64 %56)
  %58 = call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %59 = getelementptr inbounds nuw i8, ptr %58, i64 16
  %60 = load ptr, ptr %59, align 8, !tbaa !20
  store i8 32, ptr %60, align 1
  %61 = load ptr, ptr %59, align 8, !tbaa !20
  %62 = getelementptr inbounds nuw i8, ptr %61, i64 1
  store i8 0, ptr %62, align 1, !tbaa !25
  store i64 1, ptr %58, align 8, !tbaa !26
  %63 = load ptr, ptr %59, align 8, !tbaa !20
  %64 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.37, ptr noundef %63) #24
  %65 = load i64, ptr @__bucle.src.1.r, align 8
  %66 = call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.rd.i64, i64 %65)
  %67 = call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %68 = getelementptr inbounds nuw i8, ptr %67, i64 16
  %69 = load ptr, ptr %68, align 8, !tbaa !20
  store i8 32, ptr %69, align 1
  %70 = load ptr, ptr %68, align 8, !tbaa !20
  %71 = getelementptr inbounds nuw i8, ptr %70, i64 1
  store i8 0, ptr %71, align 1, !tbaa !25
  store i64 1, ptr %67, align 8, !tbaa !26
  %72 = load ptr, ptr %68, align 8, !tbaa !20
  %73 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.37, ptr noundef %72) #24
  %74 = load ptr, ptr @__bucle.src.1.p, align 8
  %75 = load i64, ptr %74, align 4
  %76 = call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.rd.i64, i64 %75)
  %77 = call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %78 = getelementptr inbounds nuw i8, ptr %77, i64 16
  %79 = load ptr, ptr %78, align 8, !tbaa !20
  store i8 32, ptr %79, align 1
  %80 = load ptr, ptr %78, align 8, !tbaa !20
  %81 = getelementptr inbounds nuw i8, ptr %80, i64 1
  store i8 0, ptr %81, align 1, !tbaa !25
  store i64 1, ptr %77, align 8, !tbaa !26
  %82 = load ptr, ptr %78, align 8, !tbaa !20
  %83 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.37, ptr noundef %82) #24
  %84 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.a, i64 8), align 8
  %85 = call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.rd.i64, i64 %84)
  %86 = call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %87 = getelementptr inbounds nuw i8, ptr %86, i64 16
  %88 = load ptr, ptr %87, align 8, !tbaa !20
  store i8 32, ptr %88, align 1
  %89 = load ptr, ptr %87, align 8, !tbaa !20
  %90 = getelementptr inbounds nuw i8, ptr %89, i64 1
  store i8 0, ptr %90, align 1, !tbaa !25
  store i64 1, ptr %86, align 8, !tbaa !26
  %91 = load ptr, ptr %87, align 8, !tbaa !20
  %92 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.37, ptr noundef %91) #24
  %93 = load double, ptr @__bucle.src.1.x, align 8
  %94 = fmul double %93, 1.000000e+01
  %95 = call double @llvm.round.f64(double %94)
  %96 = fptosi double %95 to i64
  %97 = call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.rd.i64, i64 %96)
  %putchar.i = call i32 @putchar(i32 10)
  %hdr.i = getelementptr i8, ptr %86, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 8
  %rc1.i = add i64 %rc.i, -1
  store i64 %rc1.i, ptr %hdr.i, align 8
  %98 = icmp eq i64 %rc1.i, 0
  br i1 %98, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %oom.ok1
  %tidp.i = getelementptr i8, ptr %86, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %99 = add i32 %tid.i, -1
  %100 = icmp ult i32 %99, 63
  br i1 %100, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %101 = icmp eq ptr %desc.i, null
  br i1 %101, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %102 = icmp eq ptr %dtor.i, null
  br i1 %102, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  call void %dtor.i(ptr nonnull %86)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  call void @free(ptr %hdr.i)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %oom.ok1, %skip_dtor.i
  %hdr.i8 = getelementptr i8, ptr %77, i64 -16
  %rc.i9 = load i64, ptr %hdr.i8, align 4
  %rc1.i10 = add i64 %rc.i9, -1
  store i64 %rc1.i10, ptr %hdr.i8, align 4
  %103 = icmp eq i64 %rc1.i10, 0
  br i1 %103, label %do_free.i11, label %bucle_arc_release.exit23

do_free.i11:                                      ; preds = %bucle_arc_release.exit
  %tidp.i12 = getelementptr i8, ptr %77, i64 -8
  %tid.i13 = load i32, ptr %tidp.i12, align 4
  %104 = add i32 %tid.i13, -1
  %105 = icmp ult i32 %104, 63
  br i1 %105, label %lookup_desc.i15, label %skip_dtor.i14

lookup_desc.i15:                                  ; preds = %do_free.i11
  %idx.i16 = zext nneg i32 %tid.i13 to i64
  %slot.i17 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i16
  %desc.i18 = load ptr, ptr %slot.i17, align 8
  %106 = icmp eq ptr %desc.i18, null
  br i1 %106, label %skip_dtor.i14, label %read_dtor.i19

read_dtor.i19:                                    ; preds = %lookup_desc.i15
  %dtorp.i20 = getelementptr inbounds nuw i8, ptr %desc.i18, i64 16
  %dtor.i21 = load ptr, ptr %dtorp.i20, align 8
  %107 = icmp eq ptr %dtor.i21, null
  br i1 %107, label %skip_dtor.i14, label %call_dtor.i22

call_dtor.i22:                                    ; preds = %read_dtor.i19
  call void %dtor.i21(ptr nonnull %77)
  br label %skip_dtor.i14

skip_dtor.i14:                                    ; preds = %call_dtor.i22, %read_dtor.i19, %lookup_desc.i15, %do_free.i11
  call void @free(ptr %hdr.i8)
  br label %bucle_arc_release.exit23

bucle_arc_release.exit23:                         ; preds = %bucle_arc_release.exit, %skip_dtor.i14
  %hdr.i24 = getelementptr i8, ptr %67, i64 -16
  %rc.i25 = load i64, ptr %hdr.i24, align 4
  %rc1.i26 = add i64 %rc.i25, -1
  store i64 %rc1.i26, ptr %hdr.i24, align 4
  %108 = icmp eq i64 %rc1.i26, 0
  br i1 %108, label %do_free.i27, label %bucle_arc_release.exit39

do_free.i27:                                      ; preds = %bucle_arc_release.exit23
  %tidp.i28 = getelementptr i8, ptr %67, i64 -8
  %tid.i29 = load i32, ptr %tidp.i28, align 4
  %109 = add i32 %tid.i29, -1
  %110 = icmp ult i32 %109, 63
  br i1 %110, label %lookup_desc.i31, label %skip_dtor.i30

lookup_desc.i31:                                  ; preds = %do_free.i27
  %idx.i32 = zext nneg i32 %tid.i29 to i64
  %slot.i33 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i32
  %desc.i34 = load ptr, ptr %slot.i33, align 8
  %111 = icmp eq ptr %desc.i34, null
  br i1 %111, label %skip_dtor.i30, label %read_dtor.i35

read_dtor.i35:                                    ; preds = %lookup_desc.i31
  %dtorp.i36 = getelementptr inbounds nuw i8, ptr %desc.i34, i64 16
  %dtor.i37 = load ptr, ptr %dtorp.i36, align 8
  %112 = icmp eq ptr %dtor.i37, null
  br i1 %112, label %skip_dtor.i30, label %call_dtor.i38

call_dtor.i38:                                    ; preds = %read_dtor.i35
  call void %dtor.i37(ptr nonnull %67)
  br label %skip_dtor.i30

skip_dtor.i30:                                    ; preds = %call_dtor.i38, %read_dtor.i35, %lookup_desc.i31, %do_free.i27
  call void @free(ptr %hdr.i24)
  br label %bucle_arc_release.exit39

bucle_arc_release.exit39:                         ; preds = %bucle_arc_release.exit23, %skip_dtor.i30
  %hdr.i40 = getelementptr i8, ptr %58, i64 -16
  %rc.i41 = load i64, ptr %hdr.i40, align 4
  %rc1.i42 = add i64 %rc.i41, -1
  store i64 %rc1.i42, ptr %hdr.i40, align 4
  %113 = icmp eq i64 %rc1.i42, 0
  br i1 %113, label %do_free.i43, label %bucle_arc_release.exit55

do_free.i43:                                      ; preds = %bucle_arc_release.exit39
  %tidp.i44 = getelementptr i8, ptr %58, i64 -8
  %tid.i45 = load i32, ptr %tidp.i44, align 4
  %114 = add i32 %tid.i45, -1
  %115 = icmp ult i32 %114, 63
  br i1 %115, label %lookup_desc.i47, label %skip_dtor.i46

lookup_desc.i47:                                  ; preds = %do_free.i43
  %idx.i48 = zext nneg i32 %tid.i45 to i64
  %slot.i49 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i48
  %desc.i50 = load ptr, ptr %slot.i49, align 8
  %116 = icmp eq ptr %desc.i50, null
  br i1 %116, label %skip_dtor.i46, label %read_dtor.i51

read_dtor.i51:                                    ; preds = %lookup_desc.i47
  %dtorp.i52 = getelementptr inbounds nuw i8, ptr %desc.i50, i64 16
  %dtor.i53 = load ptr, ptr %dtorp.i52, align 8
  %117 = icmp eq ptr %dtor.i53, null
  br i1 %117, label %skip_dtor.i46, label %call_dtor.i54

call_dtor.i54:                                    ; preds = %read_dtor.i51
  call void %dtor.i53(ptr nonnull %58)
  br label %skip_dtor.i46

skip_dtor.i46:                                    ; preds = %call_dtor.i54, %read_dtor.i51, %lookup_desc.i47, %do_free.i43
  call void @free(ptr %hdr.i40)
  br label %bucle_arc_release.exit55

bucle_arc_release.exit55:                         ; preds = %bucle_arc_release.exit39, %skip_dtor.i46
  %hdr.i56 = getelementptr i8, ptr %49, i64 -16
  %rc.i57 = load i64, ptr %hdr.i56, align 4
  %rc1.i58 = add i64 %rc.i57, -1
  store i64 %rc1.i58, ptr %hdr.i56, align 4
  %118 = icmp eq i64 %rc1.i58, 0
  br i1 %118, label %do_free.i59, label %bucle_arc_release.exit71

do_free.i59:                                      ; preds = %bucle_arc_release.exit55
  %tidp.i60 = getelementptr i8, ptr %49, i64 -8
  %tid.i61 = load i32, ptr %tidp.i60, align 4
  %119 = add i32 %tid.i61, -1
  %120 = icmp ult i32 %119, 63
  br i1 %120, label %lookup_desc.i63, label %skip_dtor.i62

lookup_desc.i63:                                  ; preds = %do_free.i59
  %idx.i64 = zext nneg i32 %tid.i61 to i64
  %slot.i65 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i64
  %desc.i66 = load ptr, ptr %slot.i65, align 8
  %121 = icmp eq ptr %desc.i66, null
  br i1 %121, label %skip_dtor.i62, label %read_dtor.i67

read_dtor.i67:                                    ; preds = %lookup_desc.i63
  %dtorp.i68 = getelementptr inbounds nuw i8, ptr %desc.i66, i64 16
  %dtor.i69 = load ptr, ptr %dtorp.i68, align 8
  %122 = icmp eq ptr %dtor.i69, null
  br i1 %122, label %skip_dtor.i62, label %call_dtor.i70

call_dtor.i70:                                    ; preds = %read_dtor.i67
  call void %dtor.i69(ptr nonnull %49)
  br label %skip_dtor.i62

skip_dtor.i62:                                    ; preds = %call_dtor.i70, %read_dtor.i67, %lookup_desc.i63, %do_free.i59
  call void @free(ptr %hdr.i56)
  br label %bucle_arc_release.exit71

bucle_arc_release.exit71:                         ; preds = %bucle_arc_release.exit55, %skip_dtor.i62
  %hdr.i72 = getelementptr i8, ptr %40, i64 -16
  %rc.i73 = load i64, ptr %hdr.i72, align 4
  %rc1.i74 = add i64 %rc.i73, -1
  store i64 %rc1.i74, ptr %hdr.i72, align 4
  %123 = icmp eq i64 %rc1.i74, 0
  br i1 %123, label %do_free.i75, label %bucle_arc_release.exit87

do_free.i75:                                      ; preds = %bucle_arc_release.exit71
  %tidp.i76 = getelementptr i8, ptr %40, i64 -8
  %tid.i77 = load i32, ptr %tidp.i76, align 4
  %124 = add i32 %tid.i77, -1
  %125 = icmp ult i32 %124, 63
  br i1 %125, label %lookup_desc.i79, label %skip_dtor.i78

lookup_desc.i79:                                  ; preds = %do_free.i75
  %idx.i80 = zext nneg i32 %tid.i77 to i64
  %slot.i81 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i80
  %desc.i82 = load ptr, ptr %slot.i81, align 8
  %126 = icmp eq ptr %desc.i82, null
  br i1 %126, label %skip_dtor.i78, label %read_dtor.i83

read_dtor.i83:                                    ; preds = %lookup_desc.i79
  %dtorp.i84 = getelementptr inbounds nuw i8, ptr %desc.i82, i64 16
  %dtor.i85 = load ptr, ptr %dtorp.i84, align 8
  %127 = icmp eq ptr %dtor.i85, null
  br i1 %127, label %skip_dtor.i78, label %call_dtor.i86

call_dtor.i86:                                    ; preds = %read_dtor.i83
  call void %dtor.i85(ptr nonnull %40)
  br label %skip_dtor.i78

skip_dtor.i78:                                    ; preds = %call_dtor.i86, %read_dtor.i83, %lookup_desc.i79, %do_free.i75
  call void @free(ptr %hdr.i72)
  br label %bucle_arc_release.exit87

bucle_arc_release.exit87:                         ; preds = %bucle_arc_release.exit71, %skip_dtor.i78
  %hdr.i88 = getelementptr i8, ptr %31, i64 -16
  %rc.i89 = load i64, ptr %hdr.i88, align 4
  %rc1.i90 = add i64 %rc.i89, -1
  store i64 %rc1.i90, ptr %hdr.i88, align 4
  %128 = icmp eq i64 %rc1.i90, 0
  br i1 %128, label %do_free.i91, label %bucle_arc_release.exit103

do_free.i91:                                      ; preds = %bucle_arc_release.exit87
  %tidp.i92 = getelementptr i8, ptr %31, i64 -8
  %tid.i93 = load i32, ptr %tidp.i92, align 4
  %129 = add i32 %tid.i93, -1
  %130 = icmp ult i32 %129, 63
  br i1 %130, label %lookup_desc.i95, label %skip_dtor.i94

lookup_desc.i95:                                  ; preds = %do_free.i91
  %idx.i96 = zext nneg i32 %tid.i93 to i64
  %slot.i97 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i96
  %desc.i98 = load ptr, ptr %slot.i97, align 8
  %131 = icmp eq ptr %desc.i98, null
  br i1 %131, label %skip_dtor.i94, label %read_dtor.i99

read_dtor.i99:                                    ; preds = %lookup_desc.i95
  %dtorp.i100 = getelementptr inbounds nuw i8, ptr %desc.i98, i64 16
  %dtor.i101 = load ptr, ptr %dtorp.i100, align 8
  %132 = icmp eq ptr %dtor.i101, null
  br i1 %132, label %skip_dtor.i94, label %call_dtor.i102

call_dtor.i102:                                   ; preds = %read_dtor.i99
  call void %dtor.i101(ptr nonnull %31)
  br label %skip_dtor.i94

skip_dtor.i94:                                    ; preds = %call_dtor.i102, %read_dtor.i99, %lookup_desc.i95, %do_free.i91
  call void @free(ptr %hdr.i88)
  br label %bucle_arc_release.exit103

bucle_arc_release.exit103:                        ; preds = %bucle_arc_release.exit87, %skip_dtor.i94
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #24
  store i8 0, ptr %3, align 1, !tbaa !25
  %133 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @.str.43, ptr noundef nonnull %3)
  %134 = load i8, ptr %3, align 1, !tbaa !25
  %135 = zext i8 %134 to i64
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #24
  store i64 %135, ptr @__bucle.src.1.c, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #24
  store i8 0, ptr %2, align 1, !tbaa !25
  %136 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @.str.43, ptr noundef nonnull %2)
  %137 = load i8, ptr %2, align 1, !tbaa !25
  %138 = zext i8 %137 to i64
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #24
  store i64 %138, ptr @__bucle.src.1.d, align 8
  %139 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @.str.1.44)
  %140 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @.fmt.skip.nl)
  %141 = load i64, ptr @__bucle.src.1.c, align 8
  %142 = call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.rd.i64, i64 %141)
  %143 = call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %144 = getelementptr inbounds nuw i8, ptr %143, i64 16
  %145 = load ptr, ptr %144, align 8, !tbaa !20
  store i8 32, ptr %145, align 1
  %146 = load ptr, ptr %144, align 8, !tbaa !20
  %147 = getelementptr inbounds nuw i8, ptr %146, i64 1
  store i8 0, ptr %147, align 1, !tbaa !25
  store i64 1, ptr %143, align 8, !tbaa !26
  %148 = load ptr, ptr %144, align 8, !tbaa !20
  %149 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.37, ptr noundef %148) #24
  %150 = load i64, ptr @__bucle.src.1.d, align 8
  %151 = trunc i64 %150 to i32
  %putchar.i104 = call i32 @putchar(i32 %151)
  %putchar.i105 = call i32 @putchar(i32 10)
  %hdr.i106 = getelementptr i8, ptr %143, i64 -16
  %rc.i107 = load i64, ptr %hdr.i106, align 8
  %rc1.i108 = add i64 %rc.i107, -1
  store i64 %rc1.i108, ptr %hdr.i106, align 8
  %152 = icmp eq i64 %rc1.i108, 0
  br i1 %152, label %do_free.i109, label %bucle_arc_release.exit121

do_free.i109:                                     ; preds = %bucle_arc_release.exit103
  %tidp.i110 = getelementptr i8, ptr %143, i64 -8
  %tid.i111 = load i32, ptr %tidp.i110, align 4
  %153 = add i32 %tid.i111, -1
  %154 = icmp ult i32 %153, 63
  br i1 %154, label %lookup_desc.i113, label %skip_dtor.i112

lookup_desc.i113:                                 ; preds = %do_free.i109
  %idx.i114 = zext nneg i32 %tid.i111 to i64
  %slot.i115 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i114
  %desc.i116 = load ptr, ptr %slot.i115, align 8
  %155 = icmp eq ptr %desc.i116, null
  br i1 %155, label %skip_dtor.i112, label %read_dtor.i117

read_dtor.i117:                                   ; preds = %lookup_desc.i113
  %dtorp.i118 = getelementptr inbounds nuw i8, ptr %desc.i116, i64 16
  %dtor.i119 = load ptr, ptr %dtorp.i118, align 8
  %156 = icmp eq ptr %dtor.i119, null
  br i1 %156, label %skip_dtor.i112, label %call_dtor.i120

call_dtor.i120:                                   ; preds = %read_dtor.i117
  call void %dtor.i119(ptr nonnull %143)
  br label %skip_dtor.i112

skip_dtor.i112:                                   ; preds = %call_dtor.i120, %read_dtor.i117, %lookup_desc.i113, %do_free.i109
  call void @free(ptr %hdr.i106)
  br label %bucle_arc_release.exit121

bucle_arc_release.exit121:                        ; preds = %bucle_arc_release.exit103, %skip_dtor.i112
  %157 = call i32 (ptr, ...) @scanf(ptr nonnull @.fmt.rd.str, ptr nonnull @_read_line_buf)
  %158 = call i32 (ptr, ...) @scanf(ptr nonnull @.fmt.skip.nl)
  %159 = call i64 @strlen(ptr noundef nonnull dereferenceable(1) @_read_line_buf)
  %160 = call fastcc ptr @pascal_string_alloc(i64 noundef %159)
  %161 = getelementptr inbounds nuw i8, ptr %160, i64 16
  %162 = load ptr, ptr %161, align 8, !tbaa !20
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %162, ptr nonnull readonly align 1 @_read_line_buf, i64 %159, i1 false)
  %163 = load ptr, ptr %161, align 8, !tbaa !20
  %164 = getelementptr inbounds i8, ptr %163, i64 %159
  store i8 0, ptr %164, align 1, !tbaa !25
  store i64 %159, ptr %160, align 8, !tbaa !26
  %165 = load ptr, ptr @__bucle.src.1.s, align 8
  %166 = icmp eq ptr %165, null
  br i1 %166, label %bucle_arc_release.exit137, label %do_release.i

do_release.i:                                     ; preds = %bucle_arc_release.exit121
  %hdr.i122 = getelementptr i8, ptr %165, i64 -16
  %rc.i123 = load i64, ptr %hdr.i122, align 4
  %rc1.i124 = add i64 %rc.i123, -1
  store i64 %rc1.i124, ptr %hdr.i122, align 4
  %167 = icmp eq i64 %rc1.i124, 0
  br i1 %167, label %do_free.i125, label %bucle_arc_release.exit137

do_free.i125:                                     ; preds = %do_release.i
  %tidp.i126 = getelementptr i8, ptr %165, i64 -8
  %tid.i127 = load i32, ptr %tidp.i126, align 4
  %168 = add i32 %tid.i127, -1
  %169 = icmp ult i32 %168, 63
  br i1 %169, label %lookup_desc.i129, label %skip_dtor.i128

lookup_desc.i129:                                 ; preds = %do_free.i125
  %idx.i130 = zext nneg i32 %tid.i127 to i64
  %slot.i131 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i130
  %desc.i132 = load ptr, ptr %slot.i131, align 8
  %170 = icmp eq ptr %desc.i132, null
  br i1 %170, label %skip_dtor.i128, label %read_dtor.i133

read_dtor.i133:                                   ; preds = %lookup_desc.i129
  %dtorp.i134 = getelementptr inbounds nuw i8, ptr %desc.i132, i64 16
  %dtor.i135 = load ptr, ptr %dtorp.i134, align 8
  %171 = icmp eq ptr %dtor.i135, null
  br i1 %171, label %skip_dtor.i128, label %call_dtor.i136

call_dtor.i136:                                   ; preds = %read_dtor.i133
  call void %dtor.i135(ptr nonnull %165)
  br label %skip_dtor.i128

skip_dtor.i128:                                   ; preds = %call_dtor.i136, %read_dtor.i133, %lookup_desc.i129, %do_free.i125
  call void @free(ptr %hdr.i122)
  br label %bucle_arc_release.exit137

bucle_arc_release.exit137:                        ; preds = %bucle_arc_release.exit121, %do_release.i, %skip_dtor.i128
  store ptr %160, ptr @__bucle.src.1.s, align 8
  %172 = call i32 (ptr, ...) @scanf(ptr nonnull @.fmt.rd.str, ptr nonnull @_read_line_buf)
  %173 = call i32 (ptr, ...) @scanf(ptr nonnull @.fmt.skip.nl)
  %174 = call i64 @strlen(ptr noundef nonnull dereferenceable(1) @_read_line_buf)
  %175 = call fastcc ptr @pascal_string_alloc(i64 noundef %174)
  %176 = getelementptr inbounds nuw i8, ptr %175, i64 16
  %177 = load ptr, ptr %176, align 8, !tbaa !20
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %177, ptr nonnull readonly align 1 @_read_line_buf, i64 %174, i1 false)
  %178 = load ptr, ptr %176, align 8, !tbaa !20
  %179 = getelementptr inbounds i8, ptr %178, i64 %174
  store i8 0, ptr %179, align 1, !tbaa !25
  store i64 %174, ptr %175, align 8, !tbaa !26
  %180 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.names, i64 8), align 8
  %181 = icmp eq ptr %180, null
  br i1 %181, label %bucle_arc_release.exit154, label %do_release.i138

do_release.i138:                                  ; preds = %bucle_arc_release.exit137
  %hdr.i139 = getelementptr i8, ptr %180, i64 -16
  %rc.i140 = load i64, ptr %hdr.i139, align 4
  %rc1.i141 = add i64 %rc.i140, -1
  store i64 %rc1.i141, ptr %hdr.i139, align 4
  %182 = icmp eq i64 %rc1.i141, 0
  br i1 %182, label %do_free.i142, label %bucle_arc_release.exit154

do_free.i142:                                     ; preds = %do_release.i138
  %tidp.i143 = getelementptr i8, ptr %180, i64 -8
  %tid.i144 = load i32, ptr %tidp.i143, align 4
  %183 = add i32 %tid.i144, -1
  %184 = icmp ult i32 %183, 63
  br i1 %184, label %lookup_desc.i146, label %skip_dtor.i145

lookup_desc.i146:                                 ; preds = %do_free.i142
  %idx.i147 = zext nneg i32 %tid.i144 to i64
  %slot.i148 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i147
  %desc.i149 = load ptr, ptr %slot.i148, align 8
  %185 = icmp eq ptr %desc.i149, null
  br i1 %185, label %skip_dtor.i145, label %read_dtor.i150

read_dtor.i150:                                   ; preds = %lookup_desc.i146
  %dtorp.i151 = getelementptr inbounds nuw i8, ptr %desc.i149, i64 16
  %dtor.i152 = load ptr, ptr %dtorp.i151, align 8
  %186 = icmp eq ptr %dtor.i152, null
  br i1 %186, label %skip_dtor.i145, label %call_dtor.i153

call_dtor.i153:                                   ; preds = %read_dtor.i150
  call void %dtor.i152(ptr nonnull %180)
  br label %skip_dtor.i145

skip_dtor.i145:                                   ; preds = %call_dtor.i153, %read_dtor.i150, %lookup_desc.i146, %do_free.i142
  call void @free(ptr %hdr.i139)
  br label %bucle_arc_release.exit154

bucle_arc_release.exit154:                        ; preds = %bucle_arc_release.exit137, %do_release.i138, %skip_dtor.i145
  store ptr %175, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.names, i64 8), align 8
  %187 = call i32 (ptr, ...) @scanf(ptr nonnull @.fmt.rd.str, ptr nonnull @_read_line_buf)
  %188 = call i32 (ptr, ...) @scanf(ptr nonnull @.fmt.skip.nl)
  %189 = call i64 @strlen(ptr noundef nonnull dereferenceable(1) @_read_line_buf)
  %190 = call fastcc ptr @pascal_string_alloc(i64 noundef %189)
  %191 = getelementptr inbounds nuw i8, ptr %190, i64 16
  %192 = load ptr, ptr %191, align 8, !tbaa !20
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %192, ptr nonnull readonly align 1 @_read_line_buf, i64 %189, i1 false)
  %193 = load ptr, ptr %191, align 8, !tbaa !20
  %194 = getelementptr inbounds i8, ptr %193, i64 %189
  store i8 0, ptr %194, align 1, !tbaa !25
  store i64 %189, ptr %190, align 8, !tbaa !26
  %195 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 8), align 8
  %196 = icmp eq ptr %195, null
  br i1 %196, label %bucle_arc_release.exit171, label %do_release.i155

do_release.i155:                                  ; preds = %bucle_arc_release.exit154
  %hdr.i156 = getelementptr i8, ptr %195, i64 -16
  %rc.i157 = load i64, ptr %hdr.i156, align 4
  %rc1.i158 = add i64 %rc.i157, -1
  store i64 %rc1.i158, ptr %hdr.i156, align 4
  %197 = icmp eq i64 %rc1.i158, 0
  br i1 %197, label %do_free.i159, label %bucle_arc_release.exit171

do_free.i159:                                     ; preds = %do_release.i155
  %tidp.i160 = getelementptr i8, ptr %195, i64 -8
  %tid.i161 = load i32, ptr %tidp.i160, align 4
  %198 = add i32 %tid.i161, -1
  %199 = icmp ult i32 %198, 63
  br i1 %199, label %lookup_desc.i163, label %skip_dtor.i162

lookup_desc.i163:                                 ; preds = %do_free.i159
  %idx.i164 = zext nneg i32 %tid.i161 to i64
  %slot.i165 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i164
  %desc.i166 = load ptr, ptr %slot.i165, align 8
  %200 = icmp eq ptr %desc.i166, null
  br i1 %200, label %skip_dtor.i162, label %read_dtor.i167

read_dtor.i167:                                   ; preds = %lookup_desc.i163
  %dtorp.i168 = getelementptr inbounds nuw i8, ptr %desc.i166, i64 16
  %dtor.i169 = load ptr, ptr %dtorp.i168, align 8
  %201 = icmp eq ptr %dtor.i169, null
  br i1 %201, label %skip_dtor.i162, label %call_dtor.i170

call_dtor.i170:                                   ; preds = %read_dtor.i167
  call void %dtor.i169(ptr nonnull %195)
  br label %skip_dtor.i162

skip_dtor.i162:                                   ; preds = %call_dtor.i170, %read_dtor.i167, %lookup_desc.i163, %do_free.i159
  call void @free(ptr %hdr.i156)
  br label %bucle_arc_release.exit171

bucle_arc_release.exit171:                        ; preds = %bucle_arc_release.exit154, %do_release.i155, %skip_dtor.i162
  store ptr %190, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 8), align 8
  %202 = load ptr, ptr @__bucle.src.1.s, align 8
  %203 = icmp eq ptr %202, null
  br i1 %203, label %write_cstr.exit, label %204

204:                                              ; preds = %bucle_arc_release.exit171
  %205 = getelementptr inbounds nuw i8, ptr %202, i64 16
  %206 = load ptr, ptr %205, align 8, !tbaa !20
  br label %write_cstr.exit

write_cstr.exit:                                  ; preds = %bucle_arc_release.exit171, %204
  %207 = phi ptr [ %206, %204 ], [ @kPascalEmptyStringData, %bucle_arc_release.exit171 ]
  %208 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.37, ptr noundef %207) #24
  %209 = call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %210 = getelementptr inbounds nuw i8, ptr %209, i64 16
  %211 = load ptr, ptr %210, align 8, !tbaa !20
  store i8 124, ptr %211, align 1
  %212 = load ptr, ptr %210, align 8, !tbaa !20
  %213 = getelementptr inbounds nuw i8, ptr %212, i64 1
  store i8 0, ptr %213, align 1, !tbaa !25
  store i64 1, ptr %209, align 8, !tbaa !26
  %214 = load ptr, ptr %210, align 8, !tbaa !20
  %215 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.37, ptr noundef %214) #24
  %216 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.names, i64 8), align 8
  %217 = icmp eq ptr %216, null
  br i1 %217, label %write_cstr.exit172, label %218

218:                                              ; preds = %write_cstr.exit
  %219 = getelementptr inbounds nuw i8, ptr %216, i64 16
  %220 = load ptr, ptr %219, align 8, !tbaa !20
  br label %write_cstr.exit172

write_cstr.exit172:                               ; preds = %write_cstr.exit, %218
  %221 = phi ptr [ %220, %218 ], [ @kPascalEmptyStringData, %write_cstr.exit ]
  %222 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.37, ptr noundef %221) #24
  %223 = call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %224 = getelementptr inbounds nuw i8, ptr %223, i64 16
  %225 = load ptr, ptr %224, align 8, !tbaa !20
  store i8 124, ptr %225, align 1
  %226 = load ptr, ptr %224, align 8, !tbaa !20
  %227 = getelementptr inbounds nuw i8, ptr %226, i64 1
  store i8 0, ptr %227, align 1, !tbaa !25
  store i64 1, ptr %223, align 8, !tbaa !26
  %228 = load ptr, ptr %224, align 8, !tbaa !20
  %229 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.37, ptr noundef %228) #24
  %230 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 8), align 8
  %231 = icmp eq ptr %230, null
  br i1 %231, label %write_cstr.exit173, label %232

232:                                              ; preds = %write_cstr.exit172
  %233 = getelementptr inbounds nuw i8, ptr %230, i64 16
  %234 = load ptr, ptr %233, align 8, !tbaa !20
  br label %write_cstr.exit173

write_cstr.exit173:                               ; preds = %write_cstr.exit172, %232
  %235 = phi ptr [ %234, %232 ], [ @kPascalEmptyStringData, %write_cstr.exit172 ]
  %236 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.37, ptr noundef %235) #24
  %putchar.i174 = call i32 @putchar(i32 10)
  %hdr.i176 = getelementptr i8, ptr %223, i64 -16
  %rc.i177 = load i64, ptr %hdr.i176, align 4
  %rc1.i178 = add i64 %rc.i177, -1
  store i64 %rc1.i178, ptr %hdr.i176, align 4
  %237 = icmp eq i64 %rc1.i178, 0
  br i1 %237, label %do_free.i179, label %bucle_arc_release.exit191

do_free.i179:                                     ; preds = %write_cstr.exit173
  %tidp.i180 = getelementptr i8, ptr %223, i64 -8
  %tid.i181 = load i32, ptr %tidp.i180, align 4
  %238 = add i32 %tid.i181, -1
  %239 = icmp ult i32 %238, 63
  br i1 %239, label %lookup_desc.i183, label %skip_dtor.i182

lookup_desc.i183:                                 ; preds = %do_free.i179
  %idx.i184 = zext nneg i32 %tid.i181 to i64
  %slot.i185 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i184
  %desc.i186 = load ptr, ptr %slot.i185, align 8
  %240 = icmp eq ptr %desc.i186, null
  br i1 %240, label %skip_dtor.i182, label %read_dtor.i187

read_dtor.i187:                                   ; preds = %lookup_desc.i183
  %dtorp.i188 = getelementptr inbounds nuw i8, ptr %desc.i186, i64 16
  %dtor.i189 = load ptr, ptr %dtorp.i188, align 8
  %241 = icmp eq ptr %dtor.i189, null
  br i1 %241, label %skip_dtor.i182, label %call_dtor.i190

call_dtor.i190:                                   ; preds = %read_dtor.i187
  call void %dtor.i189(ptr nonnull %223)
  br label %skip_dtor.i182

skip_dtor.i182:                                   ; preds = %call_dtor.i190, %read_dtor.i187, %lookup_desc.i183, %do_free.i179
  call void @free(ptr %hdr.i176)
  br label %bucle_arc_release.exit191

bucle_arc_release.exit191:                        ; preds = %write_cstr.exit173, %skip_dtor.i182
  %hdr.i193 = getelementptr i8, ptr %209, i64 -16
  %rc.i194 = load i64, ptr %hdr.i193, align 4
  %rc1.i195 = add i64 %rc.i194, -1
  store i64 %rc1.i195, ptr %hdr.i193, align 4
  %242 = icmp eq i64 %rc1.i195, 0
  br i1 %242, label %do_free.i196, label %bucle_arc_release.exit208

do_free.i196:                                     ; preds = %bucle_arc_release.exit191
  %tidp.i197 = getelementptr i8, ptr %209, i64 -8
  %tid.i198 = load i32, ptr %tidp.i197, align 4
  %243 = add i32 %tid.i198, -1
  %244 = icmp ult i32 %243, 63
  br i1 %244, label %lookup_desc.i200, label %skip_dtor.i199

lookup_desc.i200:                                 ; preds = %do_free.i196
  %idx.i201 = zext nneg i32 %tid.i198 to i64
  %slot.i202 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i201
  %desc.i203 = load ptr, ptr %slot.i202, align 8
  %245 = icmp eq ptr %desc.i203, null
  br i1 %245, label %skip_dtor.i199, label %read_dtor.i204

read_dtor.i204:                                   ; preds = %lookup_desc.i200
  %dtorp.i205 = getelementptr inbounds nuw i8, ptr %desc.i203, i64 16
  %dtor.i206 = load ptr, ptr %dtorp.i205, align 8
  %246 = icmp eq ptr %dtor.i206, null
  br i1 %246, label %skip_dtor.i199, label %call_dtor.i207

call_dtor.i207:                                   ; preds = %read_dtor.i204
  call void %dtor.i206(ptr nonnull %209)
  br label %skip_dtor.i199

skip_dtor.i199:                                   ; preds = %call_dtor.i207, %read_dtor.i204, %lookup_desc.i200, %do_free.i196
  call void @free(ptr %hdr.i193)
  br label %bucle_arc_release.exit208

bucle_arc_release.exit208:                        ; preds = %bucle_arc_release.exit191, %skip_dtor.i199
  %247 = call fastcc ptr @pascal_string_alloc(i64 noundef 3)
  %248 = getelementptr inbounds nuw i8, ptr %247, i64 16
  %249 = load ptr, ptr %248, align 8, !tbaa !20
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(3) %249, ptr noundef nonnull align 1 dereferenceable(3) @.str.lit.130, i64 3, i1 false)
  %250 = load ptr, ptr %248, align 8, !tbaa !20
  %251 = getelementptr inbounds nuw i8, ptr %250, i64 3
  store i8 0, ptr %251, align 1, !tbaa !25
  store i64 3, ptr %247, align 8, !tbaa !26
  %hdr.i209 = getelementptr i8, ptr %247, i64 -16
  %rc.i210 = load i64, ptr %hdr.i209, align 8
  %252 = add i64 %rc.i210, 1
  store i64 %252, ptr %hdr.i209, align 8
  %253 = load ptr, ptr @__bucle.src.1.t, align 8
  %254 = icmp eq ptr %253, null
  br i1 %254, label %bucle_arc_release.exit227, label %do_release.i211

do_release.i211:                                  ; preds = %bucle_arc_release.exit208
  %hdr.i212 = getelementptr i8, ptr %253, i64 -16
  %rc.i213 = load i64, ptr %hdr.i212, align 4
  %rc1.i214 = add i64 %rc.i213, -1
  store i64 %rc1.i214, ptr %hdr.i212, align 4
  %255 = icmp eq i64 %rc1.i214, 0
  br i1 %255, label %do_free.i215, label %bucle_arc_release.exit227

do_free.i215:                                     ; preds = %do_release.i211
  %tidp.i216 = getelementptr i8, ptr %253, i64 -8
  %tid.i217 = load i32, ptr %tidp.i216, align 4
  %256 = add i32 %tid.i217, -1
  %257 = icmp ult i32 %256, 63
  br i1 %257, label %lookup_desc.i219, label %skip_dtor.i218

lookup_desc.i219:                                 ; preds = %do_free.i215
  %idx.i220 = zext nneg i32 %tid.i217 to i64
  %slot.i221 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i220
  %desc.i222 = load ptr, ptr %slot.i221, align 8
  %258 = icmp eq ptr %desc.i222, null
  br i1 %258, label %skip_dtor.i218, label %read_dtor.i223

read_dtor.i223:                                   ; preds = %lookup_desc.i219
  %dtorp.i224 = getelementptr inbounds nuw i8, ptr %desc.i222, i64 16
  %dtor.i225 = load ptr, ptr %dtorp.i224, align 8
  %259 = icmp eq ptr %dtor.i225, null
  br i1 %259, label %skip_dtor.i218, label %call_dtor.i226

call_dtor.i226:                                   ; preds = %read_dtor.i223
  call void %dtor.i225(ptr nonnull %253)
  br label %skip_dtor.i218

skip_dtor.i218:                                   ; preds = %call_dtor.i226, %read_dtor.i223, %lookup_desc.i219, %do_free.i215
  call void @free(ptr %hdr.i212)
  br label %bucle_arc_release.exit227

bucle_arc_release.exit227:                        ; preds = %bucle_arc_release.exit208, %do_release.i211, %skip_dtor.i218
  store ptr %247, ptr @__bucle.src.1.t, align 8
  %rc.i230 = load i64, ptr %hdr.i209, align 4
  %rc1.i231 = add i64 %rc.i230, -1
  store i64 %rc1.i231, ptr %hdr.i209, align 4
  %260 = icmp eq i64 %rc1.i231, 0
  br i1 %260, label %do_free.i232, label %bucle_arc_release.exit244

do_free.i232:                                     ; preds = %bucle_arc_release.exit227
  %tidp.i233 = getelementptr i8, ptr %247, i64 -8
  %tid.i234 = load i32, ptr %tidp.i233, align 4
  %261 = add i32 %tid.i234, -1
  %262 = icmp ult i32 %261, 63
  br i1 %262, label %lookup_desc.i236, label %skip_dtor.i235

lookup_desc.i236:                                 ; preds = %do_free.i232
  %idx.i237 = zext nneg i32 %tid.i234 to i64
  %slot.i238 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i237
  %desc.i239 = load ptr, ptr %slot.i238, align 8
  %263 = icmp eq ptr %desc.i239, null
  br i1 %263, label %skip_dtor.i235, label %read_dtor.i240

read_dtor.i240:                                   ; preds = %lookup_desc.i236
  %dtorp.i241 = getelementptr inbounds nuw i8, ptr %desc.i239, i64 16
  %dtor.i242 = load ptr, ptr %dtorp.i241, align 8
  %264 = icmp eq ptr %dtor.i242, null
  br i1 %264, label %skip_dtor.i235, label %call_dtor.i243

call_dtor.i243:                                   ; preds = %read_dtor.i240
  call void %dtor.i242(ptr nonnull %247)
  br label %skip_dtor.i235

skip_dtor.i235:                                   ; preds = %call_dtor.i243, %read_dtor.i240, %lookup_desc.i236, %do_free.i232
  call void @free(ptr %hdr.i209)
  br label %bucle_arc_release.exit244

bucle_arc_release.exit244:                        ; preds = %bucle_arc_release.exit227, %skip_dtor.i235
  %265 = load ptr, ptr @__bucle.src.1.t, align 8
  %266 = icmp eq ptr %265, null
  br i1 %266, label %bucle_arc_retain.exit, label %do_retain.i

do_retain.i:                                      ; preds = %bucle_arc_release.exit244
  %hdr.i245 = getelementptr i8, ptr %265, i64 -16
  %rc.i246 = load i64, ptr %hdr.i245, align 4
  %267 = add i64 %rc.i246, 1
  store i64 %267, ptr %hdr.i245, align 4
  br label %bucle_arc_retain.exit

bucle_arc_retain.exit:                            ; preds = %bucle_arc_release.exit244, %do_retain.i
  %268 = load ptr, ptr @__bucle.src.1.u, align 8
  %269 = icmp eq ptr %268, null
  br i1 %269, label %bucle_arc_release.exit263, label %do_release.i247

do_release.i247:                                  ; preds = %bucle_arc_retain.exit
  %hdr.i248 = getelementptr i8, ptr %268, i64 -16
  %rc.i249 = load i64, ptr %hdr.i248, align 4
  %rc1.i250 = add i64 %rc.i249, -1
  store i64 %rc1.i250, ptr %hdr.i248, align 4
  %270 = icmp eq i64 %rc1.i250, 0
  br i1 %270, label %do_free.i251, label %bucle_arc_release.exit263

do_free.i251:                                     ; preds = %do_release.i247
  %tidp.i252 = getelementptr i8, ptr %268, i64 -8
  %tid.i253 = load i32, ptr %tidp.i252, align 4
  %271 = add i32 %tid.i253, -1
  %272 = icmp ult i32 %271, 63
  br i1 %272, label %lookup_desc.i255, label %skip_dtor.i254

lookup_desc.i255:                                 ; preds = %do_free.i251
  %idx.i256 = zext nneg i32 %tid.i253 to i64
  %slot.i257 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i256
  %desc.i258 = load ptr, ptr %slot.i257, align 8
  %273 = icmp eq ptr %desc.i258, null
  br i1 %273, label %skip_dtor.i254, label %read_dtor.i259

read_dtor.i259:                                   ; preds = %lookup_desc.i255
  %dtorp.i260 = getelementptr inbounds nuw i8, ptr %desc.i258, i64 16
  %dtor.i261 = load ptr, ptr %dtorp.i260, align 8
  %274 = icmp eq ptr %dtor.i261, null
  br i1 %274, label %skip_dtor.i254, label %call_dtor.i262

call_dtor.i262:                                   ; preds = %read_dtor.i259
  call void %dtor.i261(ptr nonnull %268)
  br label %skip_dtor.i254

skip_dtor.i254:                                   ; preds = %call_dtor.i262, %read_dtor.i259, %lookup_desc.i255, %do_free.i251
  call void @free(ptr %hdr.i248)
  br label %bucle_arc_release.exit263

bucle_arc_release.exit263:                        ; preds = %bucle_arc_retain.exit, %do_release.i247, %skip_dtor.i254
  store ptr %265, ptr @__bucle.src.1.u, align 8
  %275 = load ptr, ptr @__bucle.src.1.t, align 8
  %276 = icmp eq ptr %275, null
  br i1 %276, label %bucle_string_arc_length.exit.thread, label %bucle_string_arc_length.exit

bucle_string_arc_length.exit:                     ; preds = %bucle_arc_release.exit263
  %277 = load i64, ptr %275, align 8, !tbaa !26
  %278 = icmp sgt i64 %277, 1
  br i1 %278, label %bucle_string_view_index.exit, label %bucle_string_arc_length.exit.thread

bucle_string_arc_length.exit.thread:              ; preds = %bucle_arc_release.exit263, %bucle_string_arc_length.exit
  %279 = phi i64 [ %277, %bucle_string_arc_length.exit ], [ 0, %bucle_arc_release.exit263 ]
  call fastcc void @string_index_error(i64 noundef 2, i64 noundef %279)
  unreachable

bucle_string_view_index.exit:                     ; preds = %bucle_string_arc_length.exit
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #24
  store i8 0, ptr %1, align 1, !tbaa !25
  %280 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @.str.43, ptr noundef nonnull %1)
  %281 = load i8, ptr %1, align 1, !tbaa !25
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #24
  %282 = load ptr, ptr @__bucle.src.1.t, align 8
  %283 = icmp eq ptr %282, null
  br i1 %283, label %bucle_string_arc_length.exit267.thread, label %bucle_arc_refcount.exit.i

bucle_arc_refcount.exit.i:                        ; preds = %bucle_string_view_index.exit
  %hdr.i.i = getelementptr i8, ptr %282, i64 -16
  %284 = load i64, ptr %hdr.i.i, align 4
  %285 = icmp eq i64 %284, 1
  br i1 %285, label %bucle_string_arc_length.exit267, label %do_release.i.i

do_release.i.i:                                   ; preds = %bucle_arc_refcount.exit.i
  %286 = getelementptr inbounds nuw i8, ptr %282, i64 16
  %287 = load ptr, ptr %286, align 8, !tbaa !20
  %288 = load i64, ptr %282, align 8, !tbaa !26
  %289 = call fastcc ptr @pascal_string_alloc(i64 noundef %288)
  %290 = getelementptr inbounds nuw i8, ptr %289, i64 16
  %291 = load ptr, ptr %290, align 8, !tbaa !20
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %291, ptr readonly align 1 %287, i64 %288, i1 false)
  %292 = load ptr, ptr %290, align 8, !tbaa !20
  %293 = getelementptr inbounds i8, ptr %292, i64 %288
  store i8 0, ptr %293, align 1, !tbaa !25
  store i64 %288, ptr %289, align 8, !tbaa !26
  %rc.i.i = load i64, ptr %hdr.i.i, align 8
  %rc1.i.i = add i64 %rc.i.i, -1
  store i64 %rc1.i.i, ptr %hdr.i.i, align 8
  %294 = icmp eq i64 %rc1.i.i, 0
  br i1 %294, label %do_free.i.i, label %bucle_string_arc_length.exit267

do_free.i.i:                                      ; preds = %do_release.i.i
  %tidp.i.i = getelementptr i8, ptr %282, i64 -8
  %tid.i.i = load i32, ptr %tidp.i.i, align 4
  %295 = add i32 %tid.i.i, -1
  %296 = icmp ult i32 %295, 63
  br i1 %296, label %lookup_desc.i.i, label %skip_dtor.i.i

lookup_desc.i.i:                                  ; preds = %do_free.i.i
  %idx.i.i264 = zext nneg i32 %tid.i.i to i64
  %slot.i.i265 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i264
  %desc.i.i = load ptr, ptr %slot.i.i265, align 8
  %297 = icmp eq ptr %desc.i.i, null
  br i1 %297, label %skip_dtor.i.i, label %read_dtor.i.i

read_dtor.i.i:                                    ; preds = %lookup_desc.i.i
  %dtorp.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i, i64 16
  %dtor.i.i = load ptr, ptr %dtorp.i.i, align 8
  %298 = icmp eq ptr %dtor.i.i, null
  br i1 %298, label %skip_dtor.i.i, label %call_dtor.i.i

call_dtor.i.i:                                    ; preds = %read_dtor.i.i
  call void %dtor.i.i(ptr nonnull %282) #24
  br label %skip_dtor.i.i

skip_dtor.i.i:                                    ; preds = %call_dtor.i.i, %read_dtor.i.i, %lookup_desc.i.i, %do_free.i.i
  call void @free(ptr %hdr.i.i)
  br label %bucle_string_arc_length.exit267

bucle_string_arc_length.exit267:                  ; preds = %skip_dtor.i.i, %do_release.i.i, %bucle_arc_refcount.exit.i
  %.ph = phi ptr [ %289, %skip_dtor.i.i ], [ %289, %do_release.i.i ], [ %282, %bucle_arc_refcount.exit.i ]
  store ptr %.ph, ptr @__bucle.src.1.t, align 8
  %299 = load i64, ptr %.ph, align 8, !tbaa !26
  %300 = icmp sgt i64 %299, 1
  br i1 %300, label %bucle_string_view_set_index.exit, label %bucle_string_arc_length.exit267.thread

bucle_string_arc_length.exit267.thread:           ; preds = %bucle_string_view_index.exit, %bucle_string_arc_length.exit267
  %301 = phi i64 [ %299, %bucle_string_arc_length.exit267 ], [ 0, %bucle_string_view_index.exit ]
  call fastcc void @string_index_error(i64 noundef 2, i64 noundef %301)
  unreachable

bucle_string_view_set_index.exit:                 ; preds = %bucle_string_arc_length.exit267
  %302 = getelementptr inbounds nuw i8, ptr %.ph, i64 16
  %303 = load ptr, ptr %302, align 8, !tbaa !20
  %304 = getelementptr inbounds nuw i8, ptr %303, i64 1
  store i8 %281, ptr %304, align 1, !tbaa !25
  call void @llvm.lifetime.start.p0(ptr nonnull %0) #24
  store i8 0, ptr %0, align 1, !tbaa !25
  %305 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @.str.43, ptr noundef nonnull %0)
  %306 = load i8, ptr %0, align 1, !tbaa !25
  %307 = zext i8 %306 to i64
  call void @llvm.lifetime.end.p0(ptr nonnull %0) #24
  store i64 %307, ptr @__bucle.src.2.ca, align 8
  %308 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @.str.1.44)
  %309 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @.fmt.skip.nl)
  %310 = load ptr, ptr @__bucle.src.1.t, align 8
  %311 = icmp eq ptr %310, null
  br i1 %311, label %write_cstr.exit268, label %312

312:                                              ; preds = %bucle_string_view_set_index.exit
  %313 = getelementptr inbounds nuw i8, ptr %310, i64 16
  %314 = load ptr, ptr %313, align 8, !tbaa !20
  br label %write_cstr.exit268

write_cstr.exit268:                               ; preds = %bucle_string_view_set_index.exit, %312
  %315 = phi ptr [ %314, %312 ], [ @kPascalEmptyStringData, %bucle_string_view_set_index.exit ]
  %316 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.37, ptr noundef %315) #24
  %317 = call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %318 = getelementptr inbounds nuw i8, ptr %317, i64 16
  %319 = load ptr, ptr %318, align 8, !tbaa !20
  store i8 32, ptr %319, align 1
  %320 = load ptr, ptr %318, align 8, !tbaa !20
  %321 = getelementptr inbounds nuw i8, ptr %320, i64 1
  store i8 0, ptr %321, align 1, !tbaa !25
  store i64 1, ptr %317, align 8, !tbaa !26
  %322 = load ptr, ptr %318, align 8, !tbaa !20
  %323 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.37, ptr noundef %322) #24
  %324 = load ptr, ptr @__bucle.src.1.u, align 8
  %325 = icmp eq ptr %324, null
  br i1 %325, label %write_cstr.exit269, label %326

326:                                              ; preds = %write_cstr.exit268
  %327 = getelementptr inbounds nuw i8, ptr %324, i64 16
  %328 = load ptr, ptr %327, align 8, !tbaa !20
  br label %write_cstr.exit269

write_cstr.exit269:                               ; preds = %write_cstr.exit268, %326
  %329 = phi ptr [ %328, %326 ], [ @kPascalEmptyStringData, %write_cstr.exit268 ]
  %330 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.37, ptr noundef %329) #24
  %331 = call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %332 = getelementptr inbounds nuw i8, ptr %331, i64 16
  %333 = load ptr, ptr %332, align 8, !tbaa !20
  store i8 32, ptr %333, align 1
  %334 = load ptr, ptr %332, align 8, !tbaa !20
  %335 = getelementptr inbounds nuw i8, ptr %334, i64 1
  store i8 0, ptr %335, align 1, !tbaa !25
  store i64 1, ptr %331, align 8, !tbaa !26
  %336 = load ptr, ptr %332, align 8, !tbaa !20
  %337 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.37, ptr noundef %336) #24
  %338 = load i64, ptr @__bucle.src.2.ca, align 8
  %339 = trunc i64 %338 to i32
  %putchar.i270 = call i32 @putchar(i32 %339)
  %putchar.i271 = call i32 @putchar(i32 10)
  %hdr.i273 = getelementptr i8, ptr %331, i64 -16
  %rc.i274 = load i64, ptr %hdr.i273, align 8
  %rc1.i275 = add i64 %rc.i274, -1
  store i64 %rc1.i275, ptr %hdr.i273, align 8
  %340 = icmp eq i64 %rc1.i275, 0
  br i1 %340, label %do_free.i276, label %bucle_arc_release.exit288

do_free.i276:                                     ; preds = %write_cstr.exit269
  %tidp.i277 = getelementptr i8, ptr %331, i64 -8
  %tid.i278 = load i32, ptr %tidp.i277, align 4
  %341 = add i32 %tid.i278, -1
  %342 = icmp ult i32 %341, 63
  br i1 %342, label %lookup_desc.i280, label %skip_dtor.i279

lookup_desc.i280:                                 ; preds = %do_free.i276
  %idx.i281 = zext nneg i32 %tid.i278 to i64
  %slot.i282 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i281
  %desc.i283 = load ptr, ptr %slot.i282, align 8
  %343 = icmp eq ptr %desc.i283, null
  br i1 %343, label %skip_dtor.i279, label %read_dtor.i284

read_dtor.i284:                                   ; preds = %lookup_desc.i280
  %dtorp.i285 = getelementptr inbounds nuw i8, ptr %desc.i283, i64 16
  %dtor.i286 = load ptr, ptr %dtorp.i285, align 8
  %344 = icmp eq ptr %dtor.i286, null
  br i1 %344, label %skip_dtor.i279, label %call_dtor.i287

call_dtor.i287:                                   ; preds = %read_dtor.i284
  call void %dtor.i286(ptr nonnull %331)
  br label %skip_dtor.i279

skip_dtor.i279:                                   ; preds = %call_dtor.i287, %read_dtor.i284, %lookup_desc.i280, %do_free.i276
  call void @free(ptr %hdr.i273)
  br label %bucle_arc_release.exit288

bucle_arc_release.exit288:                        ; preds = %write_cstr.exit269, %skip_dtor.i279
  %hdr.i290 = getelementptr i8, ptr %317, i64 -16
  %rc.i291 = load i64, ptr %hdr.i290, align 4
  %rc1.i292 = add i64 %rc.i291, -1
  store i64 %rc1.i292, ptr %hdr.i290, align 4
  %345 = icmp eq i64 %rc1.i292, 0
  br i1 %345, label %do_free.i293, label %bucle_arc_release.exit305

do_free.i293:                                     ; preds = %bucle_arc_release.exit288
  %tidp.i294 = getelementptr i8, ptr %317, i64 -8
  %tid.i295 = load i32, ptr %tidp.i294, align 4
  %346 = add i32 %tid.i295, -1
  %347 = icmp ult i32 %346, 63
  br i1 %347, label %lookup_desc.i297, label %skip_dtor.i296

lookup_desc.i297:                                 ; preds = %do_free.i293
  %idx.i298 = zext nneg i32 %tid.i295 to i64
  %slot.i299 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i298
  %desc.i300 = load ptr, ptr %slot.i299, align 8
  %348 = icmp eq ptr %desc.i300, null
  br i1 %348, label %skip_dtor.i296, label %read_dtor.i301

read_dtor.i301:                                   ; preds = %lookup_desc.i297
  %dtorp.i302 = getelementptr inbounds nuw i8, ptr %desc.i300, i64 16
  %dtor.i303 = load ptr, ptr %dtorp.i302, align 8
  %349 = icmp eq ptr %dtor.i303, null
  br i1 %349, label %skip_dtor.i296, label %call_dtor.i304

call_dtor.i304:                                   ; preds = %read_dtor.i301
  call void %dtor.i303(ptr nonnull %317)
  br label %skip_dtor.i296

skip_dtor.i296:                                   ; preds = %call_dtor.i304, %read_dtor.i301, %lookup_desc.i297, %do_free.i293
  call void @free(ptr %hdr.i290)
  br label %bucle_arc_release.exit305

bucle_arc_release.exit305:                        ; preds = %bucle_arc_release.exit288, %skip_dtor.i296
  %350 = call i32 (ptr, ...) @scanf(ptr nonnull @.fmt.rd.str, ptr nonnull @_read_line_buf)
  %351 = call i32 (ptr, ...) @scanf(ptr nonnull @.fmt.skip.nl)
  %352 = call i64 @strlen(ptr noundef nonnull dereferenceable(1) @_read_line_buf)
  %353 = icmp sgt i64 %352, 8
  br i1 %353, label %354, label %bucle_fixed_string_init_literal.exit

354:                                              ; preds = %bucle_arc_release.exit305
  call fastcc void @bucle_fixed_string_capacity_error(i64 noundef %352, i64 noundef 8)
  unreachable

bucle_fixed_string_init_literal.exit:             ; preds = %bucle_arc_release.exit305
  %355 = add nsw i64 %352, 1
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 4 getelementptr inbounds nuw (i8, ptr @__bucle.src.1.f, i64 4), ptr nonnull align 1 @_read_line_buf, i64 %355, i1 false)
  %356 = trunc i64 %352 to i32
  store i32 %356, ptr @__bucle.src.1.f, align 8, !tbaa !11
  %357 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.37, ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @__bucle.src.1.f, i64 4)) #24
  %358 = call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %359 = getelementptr inbounds nuw i8, ptr %358, i64 16
  %360 = load ptr, ptr %359, align 8, !tbaa !20
  store i8 32, ptr %360, align 1
  %361 = load ptr, ptr %359, align 8, !tbaa !20
  %362 = getelementptr inbounds nuw i8, ptr %361, i64 1
  store i8 0, ptr %362, align 1, !tbaa !25
  store i64 1, ptr %358, align 8, !tbaa !26
  %363 = load ptr, ptr %359, align 8, !tbaa !20
  %364 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.37, ptr noundef %363) #24
  %365 = load i32, ptr @__bucle.src.1.f, align 8, !tbaa !11
  %366 = zext i32 %365 to i64
  %367 = call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.rd.i64, i64 %366)
  %putchar.i306 = call i32 @putchar(i32 10)
  %hdr.i308 = getelementptr i8, ptr %358, i64 -16
  %rc.i309 = load i64, ptr %hdr.i308, align 8
  %rc1.i310 = add i64 %rc.i309, -1
  store i64 %rc1.i310, ptr %hdr.i308, align 8
  %368 = icmp eq i64 %rc1.i310, 0
  br i1 %368, label %do_free.i311, label %bucle_arc_release.exit323

do_free.i311:                                     ; preds = %bucle_fixed_string_init_literal.exit
  %tidp.i312 = getelementptr i8, ptr %358, i64 -8
  %tid.i313 = load i32, ptr %tidp.i312, align 4
  %369 = add i32 %tid.i313, -1
  %370 = icmp ult i32 %369, 63
  br i1 %370, label %lookup_desc.i315, label %skip_dtor.i314

lookup_desc.i315:                                 ; preds = %do_free.i311
  %idx.i316 = zext nneg i32 %tid.i313 to i64
  %slot.i317 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i316
  %desc.i318 = load ptr, ptr %slot.i317, align 8
  %371 = icmp eq ptr %desc.i318, null
  br i1 %371, label %skip_dtor.i314, label %read_dtor.i319

read_dtor.i319:                                   ; preds = %lookup_desc.i315
  %dtorp.i320 = getelementptr inbounds nuw i8, ptr %desc.i318, i64 16
  %dtor.i321 = load ptr, ptr %dtorp.i320, align 8
  %372 = icmp eq ptr %dtor.i321, null
  br i1 %372, label %skip_dtor.i314, label %call_dtor.i322

call_dtor.i322:                                   ; preds = %read_dtor.i319
  call void %dtor.i321(ptr nonnull %358)
  br label %skip_dtor.i314

skip_dtor.i314:                                   ; preds = %call_dtor.i322, %read_dtor.i319, %lookup_desc.i315, %do_free.i311
  call void @free(ptr %hdr.i308)
  br label %bucle_arc_release.exit323

bucle_arc_release.exit323:                        ; preds = %bucle_fixed_string_init_literal.exit, %skip_dtor.i314
  call void @llvm.lifetime.start.p0(ptr nonnull %val.i.i)
  %373 = call i32 (ptr, ...) @scanf(ptr nonnull @.fmt.rd.i64, ptr nonnull %val.i.i)
  %374 = load i64, ptr %val.i.i, align 8
  call void @llvm.lifetime.end.p0(ptr nonnull %val.i.i)
  call void @llvm.lifetime.start.p0(ptr nonnull %val.i1.i)
  %375 = call i32 (ptr, ...) @scanf(ptr nonnull @.fmt.rd.i64, ptr nonnull %val.i1.i)
  %376 = load i64, ptr %val.i1.i, align 8
  call void @llvm.lifetime.end.p0(ptr nonnull %val.i1.i)
  store i64 %376, ptr @__bucle.src.1.n, align 8
  %377 = call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.rd.i64, i64 %374)
  %378 = call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %379 = getelementptr inbounds nuw i8, ptr %378, i64 16
  %380 = load ptr, ptr %379, align 8, !tbaa !20
  store i8 32, ptr %380, align 1
  %381 = load ptr, ptr %379, align 8, !tbaa !20
  %382 = getelementptr inbounds nuw i8, ptr %381, i64 1
  store i8 0, ptr %382, align 1, !tbaa !25
  store i64 1, ptr %378, align 8, !tbaa !26
  %383 = load ptr, ptr %379, align 8, !tbaa !20
  %384 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.37, ptr noundef %383) #24
  %385 = load i64, ptr @__bucle.src.1.n, align 8
  %386 = call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.rd.i64, i64 %385)
  %putchar.i.i = call i32 @putchar(i32 10)
  %hdr.i.i324 = getelementptr i8, ptr %378, i64 -16
  %rc.i.i325 = load i64, ptr %hdr.i.i324, align 8
  %rc1.i.i326 = add i64 %rc.i.i325, -1
  store i64 %rc1.i.i326, ptr %hdr.i.i324, align 8
  %387 = icmp eq i64 %rc1.i.i326, 0
  br i1 %387, label %do_free.i.i327, label %__bucle.src.4.fill.exit

do_free.i.i327:                                   ; preds = %bucle_arc_release.exit323
  %tidp.i.i328 = getelementptr i8, ptr %378, i64 -8
  %tid.i.i329 = load i32, ptr %tidp.i.i328, align 4
  %388 = add i32 %tid.i.i329, -1
  %389 = icmp ult i32 %388, 63
  br i1 %389, label %lookup_desc.i.i331, label %skip_dtor.i.i330

lookup_desc.i.i331:                               ; preds = %do_free.i.i327
  %idx.i.i332 = zext nneg i32 %tid.i.i329 to i64
  %slot.i.i333 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i332
  %desc.i.i334 = load ptr, ptr %slot.i.i333, align 8
  %390 = icmp eq ptr %desc.i.i334, null
  br i1 %390, label %skip_dtor.i.i330, label %read_dtor.i.i335

read_dtor.i.i335:                                 ; preds = %lookup_desc.i.i331
  %dtorp.i.i336 = getelementptr inbounds nuw i8, ptr %desc.i.i334, i64 16
  %dtor.i.i337 = load ptr, ptr %dtorp.i.i336, align 8
  %391 = icmp eq ptr %dtor.i.i337, null
  br i1 %391, label %skip_dtor.i.i330, label %call_dtor.i.i338

call_dtor.i.i338:                                 ; preds = %read_dtor.i.i335
  call void %dtor.i.i337(ptr nonnull %378)
  br label %skip_dtor.i.i330

skip_dtor.i.i330:                                 ; preds = %call_dtor.i.i338, %read_dtor.i.i335, %lookup_desc.i.i331, %do_free.i.i327
  call void @free(ptr %hdr.i.i324)
  br label %__bucle.src.4.fill.exit

__bucle.src.4.fill.exit:                          ; preds = %bucle_arc_release.exit323, %skip_dtor.i.i330
  %392 = load i64, ptr @__bucle.src.1.n, align 8
  %393 = call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.rd.i64, i64 %392)
  %putchar.i339 = call i32 @putchar(i32 10)
  %394 = load ptr, ptr @__bucle.src.1.p, align 8
  call void @free(ptr %394)
  %395 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 8), align 8
  %396 = icmp eq ptr %395, null
  br i1 %396, label %bucle_arc_release.exit356, label %do_release.i340

do_release.i340:                                  ; preds = %__bucle.src.4.fill.exit
  %hdr.i341 = getelementptr i8, ptr %395, i64 -16
  %rc.i342 = load i64, ptr %hdr.i341, align 4
  %rc1.i343 = add i64 %rc.i342, -1
  store i64 %rc1.i343, ptr %hdr.i341, align 4
  %397 = icmp eq i64 %rc1.i343, 0
  br i1 %397, label %do_free.i344, label %bucle_arc_release.exit356

do_free.i344:                                     ; preds = %do_release.i340
  %tidp.i345 = getelementptr i8, ptr %395, i64 -8
  %tid.i346 = load i32, ptr %tidp.i345, align 4
  %398 = add i32 %tid.i346, -1
  %399 = icmp ult i32 %398, 63
  br i1 %399, label %lookup_desc.i348, label %skip_dtor.i347

lookup_desc.i348:                                 ; preds = %do_free.i344
  %idx.i349 = zext nneg i32 %tid.i346 to i64
  %slot.i350 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i349
  %desc.i351 = load ptr, ptr %slot.i350, align 8
  %400 = icmp eq ptr %desc.i351, null
  br i1 %400, label %skip_dtor.i347, label %read_dtor.i352

read_dtor.i352:                                   ; preds = %lookup_desc.i348
  %dtorp.i353 = getelementptr inbounds nuw i8, ptr %desc.i351, i64 16
  %dtor.i354 = load ptr, ptr %dtorp.i353, align 8
  %401 = icmp eq ptr %dtor.i354, null
  br i1 %401, label %skip_dtor.i347, label %call_dtor.i355

call_dtor.i355:                                   ; preds = %read_dtor.i352
  call void %dtor.i354(ptr nonnull %395)
  br label %skip_dtor.i347

skip_dtor.i347:                                   ; preds = %call_dtor.i355, %read_dtor.i352, %lookup_desc.i348, %do_free.i344
  call void @free(ptr %hdr.i341)
  br label %bucle_arc_release.exit356

bucle_arc_release.exit356:                        ; preds = %__bucle.src.4.fill.exit, %do_release.i340, %skip_dtor.i347
  %402 = load ptr, ptr @__bucle.src.1.s, align 8
  %403 = icmp eq ptr %402, null
  br i1 %403, label %bucle_arc_release.exit373, label %do_release.i357

do_release.i357:                                  ; preds = %bucle_arc_release.exit356
  %hdr.i358 = getelementptr i8, ptr %402, i64 -16
  %rc.i359 = load i64, ptr %hdr.i358, align 4
  %rc1.i360 = add i64 %rc.i359, -1
  store i64 %rc1.i360, ptr %hdr.i358, align 4
  %404 = icmp eq i64 %rc1.i360, 0
  br i1 %404, label %do_free.i361, label %bucle_arc_release.exit373

do_free.i361:                                     ; preds = %do_release.i357
  %tidp.i362 = getelementptr i8, ptr %402, i64 -8
  %tid.i363 = load i32, ptr %tidp.i362, align 4
  %405 = add i32 %tid.i363, -1
  %406 = icmp ult i32 %405, 63
  br i1 %406, label %lookup_desc.i365, label %skip_dtor.i364

lookup_desc.i365:                                 ; preds = %do_free.i361
  %idx.i366 = zext nneg i32 %tid.i363 to i64
  %slot.i367 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i366
  %desc.i368 = load ptr, ptr %slot.i367, align 8
  %407 = icmp eq ptr %desc.i368, null
  br i1 %407, label %skip_dtor.i364, label %read_dtor.i369

read_dtor.i369:                                   ; preds = %lookup_desc.i365
  %dtorp.i370 = getelementptr inbounds nuw i8, ptr %desc.i368, i64 16
  %dtor.i371 = load ptr, ptr %dtorp.i370, align 8
  %408 = icmp eq ptr %dtor.i371, null
  br i1 %408, label %skip_dtor.i364, label %call_dtor.i372

call_dtor.i372:                                   ; preds = %read_dtor.i369
  call void %dtor.i371(ptr nonnull %402)
  br label %skip_dtor.i364

skip_dtor.i364:                                   ; preds = %call_dtor.i372, %read_dtor.i369, %lookup_desc.i365, %do_free.i361
  call void @free(ptr %hdr.i358)
  br label %bucle_arc_release.exit373

bucle_arc_release.exit373:                        ; preds = %bucle_arc_release.exit356, %do_release.i357, %skip_dtor.i364
  %409 = load ptr, ptr @__bucle.src.1.t, align 8
  %410 = icmp eq ptr %409, null
  br i1 %410, label %bucle_arc_release.exit390, label %do_release.i374

do_release.i374:                                  ; preds = %bucle_arc_release.exit373
  %hdr.i375 = getelementptr i8, ptr %409, i64 -16
  %rc.i376 = load i64, ptr %hdr.i375, align 4
  %rc1.i377 = add i64 %rc.i376, -1
  store i64 %rc1.i377, ptr %hdr.i375, align 4
  %411 = icmp eq i64 %rc1.i377, 0
  br i1 %411, label %do_free.i378, label %bucle_arc_release.exit390

do_free.i378:                                     ; preds = %do_release.i374
  %tidp.i379 = getelementptr i8, ptr %409, i64 -8
  %tid.i380 = load i32, ptr %tidp.i379, align 4
  %412 = add i32 %tid.i380, -1
  %413 = icmp ult i32 %412, 63
  br i1 %413, label %lookup_desc.i382, label %skip_dtor.i381

lookup_desc.i382:                                 ; preds = %do_free.i378
  %idx.i383 = zext nneg i32 %tid.i380 to i64
  %slot.i384 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i383
  %desc.i385 = load ptr, ptr %slot.i384, align 8
  %414 = icmp eq ptr %desc.i385, null
  br i1 %414, label %skip_dtor.i381, label %read_dtor.i386

read_dtor.i386:                                   ; preds = %lookup_desc.i382
  %dtorp.i387 = getelementptr inbounds nuw i8, ptr %desc.i385, i64 16
  %dtor.i388 = load ptr, ptr %dtorp.i387, align 8
  %415 = icmp eq ptr %dtor.i388, null
  br i1 %415, label %skip_dtor.i381, label %call_dtor.i389

call_dtor.i389:                                   ; preds = %read_dtor.i386
  call void %dtor.i388(ptr nonnull %409)
  br label %skip_dtor.i381

skip_dtor.i381:                                   ; preds = %call_dtor.i389, %read_dtor.i386, %lookup_desc.i382, %do_free.i378
  call void @free(ptr %hdr.i375)
  br label %bucle_arc_release.exit390

bucle_arc_release.exit390:                        ; preds = %bucle_arc_release.exit373, %do_release.i374, %skip_dtor.i381
  %416 = load ptr, ptr @__bucle.src.1.u, align 8
  %417 = icmp eq ptr %416, null
  br i1 %417, label %bucle_arc_release.exit407, label %do_release.i391

do_release.i391:                                  ; preds = %bucle_arc_release.exit390
  %hdr.i392 = getelementptr i8, ptr %416, i64 -16
  %rc.i393 = load i64, ptr %hdr.i392, align 4
  %rc1.i394 = add i64 %rc.i393, -1
  store i64 %rc1.i394, ptr %hdr.i392, align 4
  %418 = icmp eq i64 %rc1.i394, 0
  br i1 %418, label %do_free.i395, label %bucle_arc_release.exit407

do_free.i395:                                     ; preds = %do_release.i391
  %tidp.i396 = getelementptr i8, ptr %416, i64 -8
  %tid.i397 = load i32, ptr %tidp.i396, align 4
  %419 = add i32 %tid.i397, -1
  %420 = icmp ult i32 %419, 63
  br i1 %420, label %lookup_desc.i399, label %skip_dtor.i398

lookup_desc.i399:                                 ; preds = %do_free.i395
  %idx.i400 = zext nneg i32 %tid.i397 to i64
  %slot.i401 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i400
  %desc.i402 = load ptr, ptr %slot.i401, align 8
  %421 = icmp eq ptr %desc.i402, null
  br i1 %421, label %skip_dtor.i398, label %read_dtor.i403

read_dtor.i403:                                   ; preds = %lookup_desc.i399
  %dtorp.i404 = getelementptr inbounds nuw i8, ptr %desc.i402, i64 16
  %dtor.i405 = load ptr, ptr %dtorp.i404, align 8
  %422 = icmp eq ptr %dtor.i405, null
  br i1 %422, label %skip_dtor.i398, label %call_dtor.i406

call_dtor.i406:                                   ; preds = %read_dtor.i403
  call void %dtor.i405(ptr nonnull %416)
  br label %skip_dtor.i398

skip_dtor.i398:                                   ; preds = %call_dtor.i406, %read_dtor.i403, %lookup_desc.i399, %do_free.i395
  call void @free(ptr %hdr.i392)
  br label %bucle_arc_release.exit407

bucle_arc_release.exit407:                        ; preds = %bucle_arc_release.exit390, %do_release.i391, %skip_dtor.i398
  %423 = load ptr, ptr @__bucle.src.5.names, align 8
  %424 = icmp eq ptr %423, null
  br i1 %424, label %bucle_arc_release.exit424, label %do_release.i408

do_release.i408:                                  ; preds = %bucle_arc_release.exit407
  %hdr.i409 = getelementptr i8, ptr %423, i64 -16
  %rc.i410 = load i64, ptr %hdr.i409, align 4
  %rc1.i411 = add i64 %rc.i410, -1
  store i64 %rc1.i411, ptr %hdr.i409, align 4
  %425 = icmp eq i64 %rc1.i411, 0
  br i1 %425, label %do_free.i412, label %bucle_arc_release.exit424

do_free.i412:                                     ; preds = %do_release.i408
  %tidp.i413 = getelementptr i8, ptr %423, i64 -8
  %tid.i414 = load i32, ptr %tidp.i413, align 4
  %426 = add i32 %tid.i414, -1
  %427 = icmp ult i32 %426, 63
  br i1 %427, label %lookup_desc.i416, label %skip_dtor.i415

lookup_desc.i416:                                 ; preds = %do_free.i412
  %idx.i417 = zext nneg i32 %tid.i414 to i64
  %slot.i418 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i417
  %desc.i419 = load ptr, ptr %slot.i418, align 8
  %428 = icmp eq ptr %desc.i419, null
  br i1 %428, label %skip_dtor.i415, label %read_dtor.i420

read_dtor.i420:                                   ; preds = %lookup_desc.i416
  %dtorp.i421 = getelementptr inbounds nuw i8, ptr %desc.i419, i64 16
  %dtor.i422 = load ptr, ptr %dtorp.i421, align 8
  %429 = icmp eq ptr %dtor.i422, null
  br i1 %429, label %skip_dtor.i415, label %call_dtor.i423

call_dtor.i423:                                   ; preds = %read_dtor.i420
  call void %dtor.i422(ptr nonnull %423)
  br label %skip_dtor.i415

skip_dtor.i415:                                   ; preds = %call_dtor.i423, %read_dtor.i420, %lookup_desc.i416, %do_free.i412
  call void @free(ptr %hdr.i409)
  br label %bucle_arc_release.exit424

bucle_arc_release.exit424:                        ; preds = %bucle_arc_release.exit407, %do_release.i408, %skip_dtor.i415
  %430 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.names, i64 8), align 8
  %431 = icmp eq ptr %430, null
  br i1 %431, label %bucle_arc_release.exit441, label %do_release.i425

do_release.i425:                                  ; preds = %bucle_arc_release.exit424
  %hdr.i426 = getelementptr i8, ptr %430, i64 -16
  %rc.i427 = load i64, ptr %hdr.i426, align 4
  %rc1.i428 = add i64 %rc.i427, -1
  store i64 %rc1.i428, ptr %hdr.i426, align 4
  %432 = icmp eq i64 %rc1.i428, 0
  br i1 %432, label %do_free.i429, label %bucle_arc_release.exit441

do_free.i429:                                     ; preds = %do_release.i425
  %tidp.i430 = getelementptr i8, ptr %430, i64 -8
  %tid.i431 = load i32, ptr %tidp.i430, align 4
  %433 = add i32 %tid.i431, -1
  %434 = icmp ult i32 %433, 63
  br i1 %434, label %lookup_desc.i433, label %skip_dtor.i432

lookup_desc.i433:                                 ; preds = %do_free.i429
  %idx.i434 = zext nneg i32 %tid.i431 to i64
  %slot.i435 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i434
  %desc.i436 = load ptr, ptr %slot.i435, align 8
  %435 = icmp eq ptr %desc.i436, null
  br i1 %435, label %skip_dtor.i432, label %read_dtor.i437

read_dtor.i437:                                   ; preds = %lookup_desc.i433
  %dtorp.i438 = getelementptr inbounds nuw i8, ptr %desc.i436, i64 16
  %dtor.i439 = load ptr, ptr %dtorp.i438, align 8
  %436 = icmp eq ptr %dtor.i439, null
  br i1 %436, label %skip_dtor.i432, label %call_dtor.i440

call_dtor.i440:                                   ; preds = %read_dtor.i437
  call void %dtor.i439(ptr nonnull %430)
  br label %skip_dtor.i432

skip_dtor.i432:                                   ; preds = %call_dtor.i440, %read_dtor.i437, %lookup_desc.i433, %do_free.i429
  call void @free(ptr %hdr.i426)
  br label %bucle_arc_release.exit441

bucle_arc_release.exit441:                        ; preds = %bucle_arc_release.exit424, %do_release.i425, %skip_dtor.i432
  ret i32 0
}

; Function Attrs: nofree nounwind uwtable
define i64 @read_i64() local_unnamed_addr #1 {
entry:
  %val = alloca i64, align 8
  %0 = call i32 (ptr, ...) @scanf(ptr nonnull @.fmt.rd.i64, ptr nonnull %val)
  %1 = load i64, ptr %val, align 8
  ret i64 %1
}

; Function Attrs: nofree nounwind uwtable
define void @write_i64(i64 %0) local_unnamed_addr #1 {
entry:
  %1 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.rd.i64, i64 %0)
  ret void
}

; Function Attrs: nofree nounwind uwtable
define void @write_newline() local_unnamed_addr #1 {
entry:
  %putchar = tail call i32 @putchar(i32 10)
  ret void
}

; Function Attrs: nofree nounwind uwtable
define double @read_f64() local_unnamed_addr #1 {
entry:
  %val = alloca double, align 8
  %0 = call i32 (ptr, ...) @scanf(ptr nonnull @.fmt.rd.f64, ptr nonnull %val)
  %1 = load double, ptr %val, align 8
  ret double %1
}

; Function Attrs: nofree nounwind uwtable
define void @write_char_i64(i64 %0) local_unnamed_addr #1 {
entry:
  %1 = trunc i64 %0 to i32
  %putchar = tail call i32 @putchar(i32 %1)
  ret void
}

; Function Attrs: nofree nounwind uwtable
define noundef nonnull ptr @read_line() local_unnamed_addr #1 {
entry:
  %0 = tail call i32 (ptr, ...) @scanf(ptr nonnull @.fmt.rd.str, ptr nonnull @_read_line_buf)
  %1 = tail call i32 (ptr, ...) @scanf(ptr nonnull @.fmt.skip.nl)
  ret ptr @_read_line_buf
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare i64 @strlen(ptr captures(none)) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #3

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

; Function Attrs: mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite)
declare void @free(ptr allocptr noundef captures(none)) local_unnamed_addr #5

; Function Attrs: mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define internal void @pascal_string_arc_destructor(ptr noundef readonly captures(none) %0) #6 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !20
  tail call void @free(ptr noundef %3)
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @pascal_strings_init() local_unnamed_addr #7 {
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
  %2 = load i32, ptr @kPascalStringTypeId, align 4, !tbaa !11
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
  store i32 %count.i4.pre, ptr @kPascalStringTypeId, align 4, !tbaa !11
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #24
  unreachable

18:                                               ; preds = %bucle_arc_alloc.exit
  store i64 0, ptr %payload.i, align 8, !tbaa !26
  %19 = getelementptr i8, ptr %hdr.i, i64 24
  store i64 %0, ptr %19, align 8, !tbaa !27
  %20 = add i64 %0, 1
  %21 = icmp slt i64 %20, 0
  br i1 %21, label %22, label %23

22:                                               ; preds = %18
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str, i64 noundef %20) #24
  unreachable

23:                                               ; preds = %18
  %24 = tail call i64 @llvm.umax.i64(i64 %20, i64 1)
  %25 = tail call ptr @malloc(i64 noundef %24) #25
  %26 = icmp eq ptr %25, null
  br i1 %26, label %27, label %28

27:                                               ; preds = %23
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #24
  unreachable

28:                                               ; preds = %23
  %29 = getelementptr i8, ptr %hdr.i, i64 32
  store ptr %25, ptr %29, align 8, !tbaa !20
  store i8 0, ptr %25, align 1, !tbaa !25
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
  %5 = load ptr, ptr %4, align 8, !tbaa !20
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %5, ptr align 1 %0, i64 %1, i1 false)
  %6 = load ptr, ptr %4, align 8, !tbaa !20
  %7 = getelementptr inbounds i8, ptr %6, i64 %1
  store i8 0, ptr %7, align 1, !tbaa !25
  store i64 %1, ptr %3, align 8, !tbaa !26
  ret ptr %3
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #11

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local ptr @bucle_string_arc_data(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #12 {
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
define dso_local i64 @bucle_string_arc_length(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #12 {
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
define dso_local noundef ptr @bucle_string_arc_length_address(ptr noundef readnone returned captures(ret: address, provenance) %0) local_unnamed_addr #13 {
  ret ptr %0
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @bucle_string_arc_capacity(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #12 {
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
define dso_local void @bucle_string_arc_reserve(ptr noundef captures(none) %0, i64 noundef %1) local_unnamed_addr #14 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load i64, ptr %3, align 8, !tbaa !27
  %5 = icmp ugt i64 %1, %4
  br i1 %5, label %6, label %18

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %8 = add i64 %1, 1
  %9 = icmp slt i64 %8, 0
  br i1 %9, label %10, label %11

10:                                               ; preds = %6
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str, i64 noundef %8) #24
  unreachable

11:                                               ; preds = %6
  %12 = load ptr, ptr %7, align 8, !tbaa !20
  %13 = tail call i64 @llvm.umax.i64(i64 %8, i64 1)
  %14 = tail call ptr @realloc(ptr noundef %12, i64 noundef %13) #26
  %15 = icmp eq ptr %14, null
  br i1 %15, label %16, label %17

16:                                               ; preds = %11
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #24
  unreachable

17:                                               ; preds = %11
  store ptr %14, ptr %7, align 8, !tbaa !20
  store i64 %1, ptr %3, align 8, !tbaa !27
  br label %18

18:                                               ; preds = %2, %17
  ret void
}

; Function Attrs: mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @realloc(ptr allocptr noundef captures(none), i64 noundef) local_unnamed_addr #15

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
  %8 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.37, ptr noundef %7) #24
  ret void
}

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #16

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local i64 @pascal_round(double noundef %0) local_unnamed_addr #13 {
  %2 = tail call double @llvm.round.f64(double %0)
  %3 = fptosi double %2 to i64
  ret i64 %3
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local nonnull ptr @bucle_fixed_string_data(ptr noundef readnone captures(ret: address, provenance) %0) local_unnamed_addr #13 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 4
  ret ptr %2
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i64 0, 4294967296) i64 @bucle_fixed_string_length(ptr noundef readonly captures(none) %0) local_unnamed_addr #12 {
  %2 = load i32, ptr %0, align 4, !tbaa !11
  %3 = zext i32 %2 to i64
  ret i64 %3
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @bucle_fixed_string_init_literal(ptr noundef writeonly captures(none) %0, i64 noundef %1, ptr noundef readonly captures(none) %2, i64 noundef %3) local_unnamed_addr #10 {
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
  store i32 %10, ptr %0, align 4, !tbaa !11
  ret void
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define internal fastcc void @bucle_fixed_string_capacity_error(i64 noundef %0, i64 noundef %1) unnamed_addr #17 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.37, ptr noundef nonnull @.str.3) #24
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.rd.i64, i64 noundef %0) #24
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.37, ptr noundef nonnull @.str.4) #24
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.rd.i64, i64 noundef %1) #24
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #27
  unreachable
}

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
  %6 = load ptr, ptr %5, align 8, !tbaa !20
  %7 = load i64, ptr %0, align 8, !tbaa !26
  %8 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %7)
  %9 = getelementptr inbounds nuw i8, ptr %8, i64 16
  %10 = load ptr, ptr %9, align 8, !tbaa !20
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %10, ptr readonly align 1 %6, i64 %7, i1 false)
  %11 = load ptr, ptr %9, align 8, !tbaa !20
  %12 = getelementptr inbounds i8, ptr %11, i64 %7
  store i8 0, ptr %12, align 1, !tbaa !25
  store i64 %7, ptr %8, align 8, !tbaa !26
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
  tail call void %dtor.i(ptr nonnull %0) #24
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @free(ptr %hdr.i)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %skip_dtor.i, %do_release.i, %1, %bucle_arc_refcount.exit
  %18 = phi ptr [ null, %1 ], [ %0, %bucle_arc_refcount.exit ], [ %8, %do_release.i ], [ %8, %skip_dtor.i ]
  ret ptr %18
}

; Function Attrs: nofree nounwind uwtable
define dso_local range(i64 0, 256) i64 @bucle_string_view_index(ptr noundef readonly captures(none) %0, i64 noundef %1, i64 noundef %2, i64 noundef %3) local_unnamed_addr #10 {
  %5 = sub i64 %2, %3
  %6 = icmp sgt i64 %5, -1
  %7 = icmp slt i64 %5, %1
  %8 = and i1 %6, %7
  br i1 %8, label %10, label %9

9:                                                ; preds = %4
  tail call fastcc void @string_index_error(i64 noundef %2, i64 noundef %1)
  unreachable

10:                                               ; preds = %4
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 %5
  %12 = load i8, ptr %11, align 1, !tbaa !25
  %13 = zext i8 %12 to i64
  ret i64 %13
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define internal fastcc void @string_index_error(i64 noundef %0, i64 noundef %1) unnamed_addr #17 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.37, ptr noundef nonnull @.str.6) #24
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.rd.i64, i64 noundef %0) #24
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.37, ptr noundef nonnull @.str.7) #24
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.rd.i64, i64 noundef %1) #24
  %putchar = tail call i32 @putchar(i32 10)
  tail call void @exit(i32 noundef 1) #27
  unreachable
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @bucle_string_view_set_index(ptr noundef writeonly captures(none) %0, i64 noundef %1, i64 noundef %2, i64 noundef %3, i64 noundef %4) local_unnamed_addr #10 {
  %6 = sub i64 %2, %3
  %7 = icmp sgt i64 %6, -1
  %8 = icmp slt i64 %6, %1
  %9 = and i1 %7, %8
  br i1 %9, label %11, label %10

10:                                               ; preds = %5
  tail call fastcc void @string_index_error(i64 noundef %2, i64 noundef %1)
  unreachable

11:                                               ; preds = %5
  %12 = trunc i64 %4 to i8
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 %6
  store i8 %12, ptr %13, align 1, !tbaa !25
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @bucle_fixed_string_print(ptr noundef %0) local_unnamed_addr #10 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 4
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.37, ptr noundef nonnull %2) #24
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #21

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #21

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #17 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.37, ptr noundef nonnull @.str.32) #24
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.37, ptr noundef %0) #24
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.50)
  tail call void @exit(i32 noundef 1) #27
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #17 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.37, ptr noundef nonnull @.str.2.34) #24
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.37, ptr noundef %0) #24
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.37, ptr noundef nonnull @.str.3.35) #24
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.rd.i64, i64 noundef %1) #24
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.51)
  tail call void @exit(i32 noundef 1) #27
  unreachable
}

; Function Attrs: nofree nounwind uwtable
define dso_local range(i64 0, 256) i64 @bucle_read_char() local_unnamed_addr #10 {
  %1 = alloca i8, align 1
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #24
  store i8 0, ptr %1, align 1, !tbaa !25
  %2 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @.str.43, ptr noundef nonnull %1)
  %3 = load i8, ptr %1, align 1, !tbaa !25
  %4 = zext i8 %3 to i64
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #24
  ret i64 %4
}

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @scanf(ptr noundef readonly captures(none), ...) local_unnamed_addr #16

; Function Attrs: nofree nounwind uwtable
define dso_local void @bucle_read_skip_line() local_unnamed_addr #10 {
  %1 = tail call i32 (ptr, ...) @scanf(ptr noundef nonnull @.str.1.44)
  %2 = tail call i32 (ptr, ...) @scanf(ptr noundef nonnull @.fmt.skip.nl)
  ret void
}

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #22

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.round.f64(double) #23

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #22

attributes #0 = { uwtable }
attributes #1 = { nofree nounwind uwtable }
attributes #2 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: read) }
attributes #3 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" }
attributes #4 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable }
attributes #5 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" }
attributes #6 = { mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #7 = { nofree nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #8 = { mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem0: none, target_mem1: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #9 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #10 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #11 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #12 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #13 = { mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #14 = { nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #15 = { mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #16 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #17 = { cold nofree noreturn nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #18 = { nofree noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #19 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #20 = { nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #21 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #22 = { nofree nounwind }
attributes #23 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #24 = { nounwind }
attributes #25 = { allocsize(0) }
attributes #26 = { allocsize(1) }
attributes #27 = { cold noreturn nounwind }

!llvm.dbg.cu = !{!0, !2, !4, !6, !8}
!llvm.ident = !{!10}
!llvm.errno.tbaa = !{!11}
!llvm.module.flags = !{!15, !16, !17, !18, !19}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "languages/pascalli/runtime\\pascalli_string_rt.c", directory: ".")
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "languages/pascalli/runtime\\pascalli_math_rt.c", directory: ".")
!4 = distinct !DICompileUnit(language: DW_LANG_C11, file: !5, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!5 = !DIFile(filename: "src/compiler/backend/runtime/fragments\\bucle_string_rt.c", directory: ".")
!6 = distinct !DICompileUnit(language: DW_LANG_C11, file: !7, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!7 = !DIFile(filename: "src/compiler/backend/runtime/fragments\\bucle_oom_rt.c", directory: ".")
!8 = distinct !DICompileUnit(language: DW_LANG_C11, file: !9, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!9 = !DIFile(filename: "src/compiler/backend/runtime/fragments\\bucle_console_rt.c", directory: ".")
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
