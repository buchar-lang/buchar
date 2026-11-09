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
@.str.lit.133 = private unnamed_addr constant [4 x i8] c"abc\00", align 1
@kPascalStringTypeId = internal unnamed_addr global i32 0, align 4
@kPascalStringDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str, i64 24, ptr @pascal_string_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str = private unnamed_addr constant [7 x i8] c"string\00", align 1
@kPascalEmptyStringData = internal global [1 x i8] zeroinitializer, align 1
@.str.3 = private unnamed_addr constant [55 x i8] c"runtime error: fixed-string capacity exceeded (length=\00", align 1
@.str.4 = private unnamed_addr constant [12 x i8] c", capacity=\00", align 1
@.str.6 = private unnamed_addr constant [29 x i8] c"runtime error: string index \00", align 1
@.str.7 = private unnamed_addr constant [38 x i8] c" out of range for a string of length \00", align 1
@.str.6.38 = private unnamed_addr constant [16 x i8] c" out of range [\00", align 1
@.str.7.39 = private unnamed_addr constant [3 x i8] c", \00", align 1
@.str.10.42 = private unnamed_addr constant [16 x i8] c"subrange value \00", align 1
@.str.46 = private unnamed_addr constant [34 x i8] c"runtime error: out of memory in '\00", align 1
@.str.3.49 = private unnamed_addr constant [15 x i8] c"' cannot hold \00", align 1
@.str.57 = private unnamed_addr constant [3 x i8] c"%c\00", align 1
@.str.1.58 = private unnamed_addr constant [7 x i8] c"%*[^\0A]\00", align 1
@_read_line_buf = private global [256 x i8] zeroinitializer, align 1
@.fmt.rd.str = private unnamed_addr constant [9 x i8] c"%255[^\0A]\00", align 1
@.fmt.skip.nl = private unnamed_addr constant [4 x i8] c"%*c\00", align 1
@.fmt.rd.i64 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@.fmt.rd.f64 = private unnamed_addr constant [4 x i8] c"%lf\00", align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat
@.bucle_arc_site = private unnamed_addr constant [18 x i8] c"ARC type registry\00", align 1
@pool_current_page = internal unnamed_addr global [17 x ptr] zeroinitializer, align 16
@.str.64 = private unnamed_addr constant [5 x i8] c"free\00", align 1
@pool_empty_count = internal unnamed_addr global i32 0, align 4
@pool_empty_pages = internal unnamed_addr global ptr null, align 8
@.str.1.65 = private unnamed_addr constant [8 x i8] c"realloc\00", align 1
@pool_partial_pages = internal unnamed_addr global [17 x ptr] zeroinitializer, align 16
@.str.2.66 = private unnamed_addr constant [17 x i8] c"runtime error: '\00", align 1
@.str.4.68 = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@str = private unnamed_addr constant [2 x i8] c")\00", align 1
@str.77 = private unnamed_addr constant [2 x i8] c"]\00", align 1
@str.78 = private unnamed_addr constant [2 x i8] c"'\00", align 1
@str.79 = private unnamed_addr constant [10 x i8] c" elements\00", align 1
@str.80 = private unnamed_addr constant [52 x i8] c"' of a block the program allocator did not allocate\00", align 1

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
  %4 = load i32, ptr @kPascalStringTypeId, align 4, !tbaa !15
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
  store i32 %count.i.i, ptr @kPascalStringTypeId, align 4, !tbaa !15
  br label %pascal_strings_init.exit

pascal_strings_init.exit:                         ; preds = %entry, %bucle_arc_register_type.exit.i
  %10 = tail call dereferenceable_or_null(8) ptr @bucle_pool_malloc(i64 8)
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
  %20 = add i64 %19, -10
  %21 = icmp ult i64 %20, -9
  br i1 %21, label %22, label %bucle_range_check.exit

22:                                               ; preds = %oom.ok1
  call fastcc void @range_check_error(i64 noundef %19, i64 noundef 1, i64 noundef 9)
  unreachable

bucle_range_check.exit:                           ; preds = %oom.ok1
  store i64 %19, ptr @__bucle.src.1.k, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %val.i4)
  %23 = call i32 (ptr, ...) @scanf(ptr nonnull @.fmt.rd.i64, ptr nonnull %val.i4)
  %24 = load i64, ptr %val.i4, align 8
  call void @llvm.lifetime.end.p0(ptr nonnull %val.i4)
  store i64 %24, ptr @__bucle.src.1.r, align 8
  %25 = load ptr, ptr @__bucle.src.1.p, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %val.i5)
  %26 = call i32 (ptr, ...) @scanf(ptr nonnull @.fmt.rd.i64, ptr nonnull %val.i5)
  %27 = load i64, ptr %val.i5, align 8
  call void @llvm.lifetime.end.p0(ptr nonnull %val.i5)
  store i64 %27, ptr %25, align 4
  call void @llvm.lifetime.start.p0(ptr nonnull %val.i6)
  %28 = call i32 (ptr, ...) @scanf(ptr nonnull @.fmt.rd.i64, ptr nonnull %val.i6)
  %29 = load i64, ptr %val.i6, align 8
  call void @llvm.lifetime.end.p0(ptr nonnull %val.i6)
  store i64 %29, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.a, i64 8), align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %val.i7)
  %30 = call i32 (ptr, ...) @scanf(ptr nonnull @.fmt.rd.f64, ptr nonnull %val.i7)
  %31 = load double, ptr %val.i7, align 8
  call void @llvm.lifetime.end.p0(ptr nonnull %val.i7)
  store double %31, ptr @__bucle.src.1.x, align 8
  %32 = load i64, ptr @__bucle.src.1.n, align 8
  %33 = call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.rd.i64, i64 %32)
  %34 = call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %35 = getelementptr inbounds nuw i8, ptr %34, i64 16
  %36 = load ptr, ptr %35, align 8, !tbaa !24
  store i8 32, ptr %36, align 1
  %37 = load ptr, ptr %35, align 8, !tbaa !24
  %38 = getelementptr inbounds nuw i8, ptr %37, i64 1
  store i8 0, ptr %38, align 1, !tbaa !29
  store i64 1, ptr %34, align 8, !tbaa !30
  %39 = load ptr, ptr %35, align 8, !tbaa !24
  %40 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.68, ptr noundef %39) #31
  %41 = load i64, ptr @__bucle.src.1.b, align 8
  %42 = call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.rd.i64, i64 %41)
  %43 = call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %44 = getelementptr inbounds nuw i8, ptr %43, i64 16
  %45 = load ptr, ptr %44, align 8, !tbaa !24
  store i8 32, ptr %45, align 1
  %46 = load ptr, ptr %44, align 8, !tbaa !24
  %47 = getelementptr inbounds nuw i8, ptr %46, i64 1
  store i8 0, ptr %47, align 1, !tbaa !29
  store i64 1, ptr %43, align 8, !tbaa !30
  %48 = load ptr, ptr %44, align 8, !tbaa !24
  %49 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.68, ptr noundef %48) #31
  %50 = load i64, ptr @__bucle.src.1.w, align 8
  %51 = call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.rd.i64, i64 %50)
  %52 = call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %53 = getelementptr inbounds nuw i8, ptr %52, i64 16
  %54 = load ptr, ptr %53, align 8, !tbaa !24
  store i8 32, ptr %54, align 1
  %55 = load ptr, ptr %53, align 8, !tbaa !24
  %56 = getelementptr inbounds nuw i8, ptr %55, i64 1
  store i8 0, ptr %56, align 1, !tbaa !29
  store i64 1, ptr %52, align 8, !tbaa !30
  %57 = load ptr, ptr %53, align 8, !tbaa !24
  %58 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.68, ptr noundef %57) #31
  %59 = load i64, ptr @__bucle.src.1.k, align 8
  %60 = call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.rd.i64, i64 %59)
  %61 = call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %62 = getelementptr inbounds nuw i8, ptr %61, i64 16
  %63 = load ptr, ptr %62, align 8, !tbaa !24
  store i8 32, ptr %63, align 1
  %64 = load ptr, ptr %62, align 8, !tbaa !24
  %65 = getelementptr inbounds nuw i8, ptr %64, i64 1
  store i8 0, ptr %65, align 1, !tbaa !29
  store i64 1, ptr %61, align 8, !tbaa !30
  %66 = load ptr, ptr %62, align 8, !tbaa !24
  %67 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.68, ptr noundef %66) #31
  %68 = load i64, ptr @__bucle.src.1.r, align 8
  %69 = call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.rd.i64, i64 %68)
  %70 = call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %71 = getelementptr inbounds nuw i8, ptr %70, i64 16
  %72 = load ptr, ptr %71, align 8, !tbaa !24
  store i8 32, ptr %72, align 1
  %73 = load ptr, ptr %71, align 8, !tbaa !24
  %74 = getelementptr inbounds nuw i8, ptr %73, i64 1
  store i8 0, ptr %74, align 1, !tbaa !29
  store i64 1, ptr %70, align 8, !tbaa !30
  %75 = load ptr, ptr %71, align 8, !tbaa !24
  %76 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.68, ptr noundef %75) #31
  %77 = load ptr, ptr @__bucle.src.1.p, align 8
  %78 = load i64, ptr %77, align 4
  %79 = call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.rd.i64, i64 %78)
  %80 = call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %81 = getelementptr inbounds nuw i8, ptr %80, i64 16
  %82 = load ptr, ptr %81, align 8, !tbaa !24
  store i8 32, ptr %82, align 1
  %83 = load ptr, ptr %81, align 8, !tbaa !24
  %84 = getelementptr inbounds nuw i8, ptr %83, i64 1
  store i8 0, ptr %84, align 1, !tbaa !29
  store i64 1, ptr %80, align 8, !tbaa !30
  %85 = load ptr, ptr %81, align 8, !tbaa !24
  %86 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.68, ptr noundef %85) #31
  %87 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.a, i64 8), align 8
  %88 = call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.rd.i64, i64 %87)
  %89 = call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %90 = getelementptr inbounds nuw i8, ptr %89, i64 16
  %91 = load ptr, ptr %90, align 8, !tbaa !24
  store i8 32, ptr %91, align 1
  %92 = load ptr, ptr %90, align 8, !tbaa !24
  %93 = getelementptr inbounds nuw i8, ptr %92, i64 1
  store i8 0, ptr %93, align 1, !tbaa !29
  store i64 1, ptr %89, align 8, !tbaa !30
  %94 = load ptr, ptr %90, align 8, !tbaa !24
  %95 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.68, ptr noundef %94) #31
  %96 = load double, ptr @__bucle.src.1.x, align 8
  %97 = fmul double %96, 1.000000e+01
  %98 = call double @llvm.round.f64(double %97)
  %99 = fptosi double %98 to i64
  %100 = call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.rd.i64, i64 %99)
  %putchar.i = call i32 @putchar(i32 10)
  %hdr.i = getelementptr i8, ptr %89, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 8
  %rc1.i = add i64 %rc.i, -1
  store i64 %rc1.i, ptr %hdr.i, align 8
  %101 = icmp eq i64 %rc1.i, 0
  br i1 %101, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %bucle_range_check.exit
  %tidp.i = getelementptr i8, ptr %89, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %102 = add i32 %tid.i, -1
  %103 = icmp ult i32 %102, 63
  br i1 %103, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %104 = icmp eq ptr %desc.i, null
  br i1 %104, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %105 = icmp eq ptr %dtor.i, null
  br i1 %105, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  call void %dtor.i(ptr nonnull %89)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  call void @bucle_pool_free(ptr %hdr.i)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %bucle_range_check.exit, %skip_dtor.i
  %hdr.i8 = getelementptr i8, ptr %80, i64 -16
  %rc.i9 = load i64, ptr %hdr.i8, align 4
  %rc1.i10 = add i64 %rc.i9, -1
  store i64 %rc1.i10, ptr %hdr.i8, align 4
  %106 = icmp eq i64 %rc1.i10, 0
  br i1 %106, label %do_free.i11, label %bucle_arc_release.exit23

do_free.i11:                                      ; preds = %bucle_arc_release.exit
  %tidp.i12 = getelementptr i8, ptr %80, i64 -8
  %tid.i13 = load i32, ptr %tidp.i12, align 4
  %107 = add i32 %tid.i13, -1
  %108 = icmp ult i32 %107, 63
  br i1 %108, label %lookup_desc.i15, label %skip_dtor.i14

lookup_desc.i15:                                  ; preds = %do_free.i11
  %idx.i16 = zext nneg i32 %tid.i13 to i64
  %slot.i17 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i16
  %desc.i18 = load ptr, ptr %slot.i17, align 8
  %109 = icmp eq ptr %desc.i18, null
  br i1 %109, label %skip_dtor.i14, label %read_dtor.i19

read_dtor.i19:                                    ; preds = %lookup_desc.i15
  %dtorp.i20 = getelementptr inbounds nuw i8, ptr %desc.i18, i64 16
  %dtor.i21 = load ptr, ptr %dtorp.i20, align 8
  %110 = icmp eq ptr %dtor.i21, null
  br i1 %110, label %skip_dtor.i14, label %call_dtor.i22

call_dtor.i22:                                    ; preds = %read_dtor.i19
  call void %dtor.i21(ptr nonnull %80)
  br label %skip_dtor.i14

skip_dtor.i14:                                    ; preds = %call_dtor.i22, %read_dtor.i19, %lookup_desc.i15, %do_free.i11
  call void @bucle_pool_free(ptr %hdr.i8)
  br label %bucle_arc_release.exit23

bucle_arc_release.exit23:                         ; preds = %bucle_arc_release.exit, %skip_dtor.i14
  %hdr.i24 = getelementptr i8, ptr %70, i64 -16
  %rc.i25 = load i64, ptr %hdr.i24, align 4
  %rc1.i26 = add i64 %rc.i25, -1
  store i64 %rc1.i26, ptr %hdr.i24, align 4
  %111 = icmp eq i64 %rc1.i26, 0
  br i1 %111, label %do_free.i27, label %bucle_arc_release.exit39

do_free.i27:                                      ; preds = %bucle_arc_release.exit23
  %tidp.i28 = getelementptr i8, ptr %70, i64 -8
  %tid.i29 = load i32, ptr %tidp.i28, align 4
  %112 = add i32 %tid.i29, -1
  %113 = icmp ult i32 %112, 63
  br i1 %113, label %lookup_desc.i31, label %skip_dtor.i30

lookup_desc.i31:                                  ; preds = %do_free.i27
  %idx.i32 = zext nneg i32 %tid.i29 to i64
  %slot.i33 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i32
  %desc.i34 = load ptr, ptr %slot.i33, align 8
  %114 = icmp eq ptr %desc.i34, null
  br i1 %114, label %skip_dtor.i30, label %read_dtor.i35

read_dtor.i35:                                    ; preds = %lookup_desc.i31
  %dtorp.i36 = getelementptr inbounds nuw i8, ptr %desc.i34, i64 16
  %dtor.i37 = load ptr, ptr %dtorp.i36, align 8
  %115 = icmp eq ptr %dtor.i37, null
  br i1 %115, label %skip_dtor.i30, label %call_dtor.i38

call_dtor.i38:                                    ; preds = %read_dtor.i35
  call void %dtor.i37(ptr nonnull %70)
  br label %skip_dtor.i30

skip_dtor.i30:                                    ; preds = %call_dtor.i38, %read_dtor.i35, %lookup_desc.i31, %do_free.i27
  call void @bucle_pool_free(ptr %hdr.i24)
  br label %bucle_arc_release.exit39

bucle_arc_release.exit39:                         ; preds = %bucle_arc_release.exit23, %skip_dtor.i30
  %hdr.i40 = getelementptr i8, ptr %61, i64 -16
  %rc.i41 = load i64, ptr %hdr.i40, align 4
  %rc1.i42 = add i64 %rc.i41, -1
  store i64 %rc1.i42, ptr %hdr.i40, align 4
  %116 = icmp eq i64 %rc1.i42, 0
  br i1 %116, label %do_free.i43, label %bucle_arc_release.exit55

do_free.i43:                                      ; preds = %bucle_arc_release.exit39
  %tidp.i44 = getelementptr i8, ptr %61, i64 -8
  %tid.i45 = load i32, ptr %tidp.i44, align 4
  %117 = add i32 %tid.i45, -1
  %118 = icmp ult i32 %117, 63
  br i1 %118, label %lookup_desc.i47, label %skip_dtor.i46

lookup_desc.i47:                                  ; preds = %do_free.i43
  %idx.i48 = zext nneg i32 %tid.i45 to i64
  %slot.i49 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i48
  %desc.i50 = load ptr, ptr %slot.i49, align 8
  %119 = icmp eq ptr %desc.i50, null
  br i1 %119, label %skip_dtor.i46, label %read_dtor.i51

read_dtor.i51:                                    ; preds = %lookup_desc.i47
  %dtorp.i52 = getelementptr inbounds nuw i8, ptr %desc.i50, i64 16
  %dtor.i53 = load ptr, ptr %dtorp.i52, align 8
  %120 = icmp eq ptr %dtor.i53, null
  br i1 %120, label %skip_dtor.i46, label %call_dtor.i54

call_dtor.i54:                                    ; preds = %read_dtor.i51
  call void %dtor.i53(ptr nonnull %61)
  br label %skip_dtor.i46

skip_dtor.i46:                                    ; preds = %call_dtor.i54, %read_dtor.i51, %lookup_desc.i47, %do_free.i43
  call void @bucle_pool_free(ptr %hdr.i40)
  br label %bucle_arc_release.exit55

bucle_arc_release.exit55:                         ; preds = %bucle_arc_release.exit39, %skip_dtor.i46
  %hdr.i56 = getelementptr i8, ptr %52, i64 -16
  %rc.i57 = load i64, ptr %hdr.i56, align 4
  %rc1.i58 = add i64 %rc.i57, -1
  store i64 %rc1.i58, ptr %hdr.i56, align 4
  %121 = icmp eq i64 %rc1.i58, 0
  br i1 %121, label %do_free.i59, label %bucle_arc_release.exit71

do_free.i59:                                      ; preds = %bucle_arc_release.exit55
  %tidp.i60 = getelementptr i8, ptr %52, i64 -8
  %tid.i61 = load i32, ptr %tidp.i60, align 4
  %122 = add i32 %tid.i61, -1
  %123 = icmp ult i32 %122, 63
  br i1 %123, label %lookup_desc.i63, label %skip_dtor.i62

lookup_desc.i63:                                  ; preds = %do_free.i59
  %idx.i64 = zext nneg i32 %tid.i61 to i64
  %slot.i65 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i64
  %desc.i66 = load ptr, ptr %slot.i65, align 8
  %124 = icmp eq ptr %desc.i66, null
  br i1 %124, label %skip_dtor.i62, label %read_dtor.i67

read_dtor.i67:                                    ; preds = %lookup_desc.i63
  %dtorp.i68 = getelementptr inbounds nuw i8, ptr %desc.i66, i64 16
  %dtor.i69 = load ptr, ptr %dtorp.i68, align 8
  %125 = icmp eq ptr %dtor.i69, null
  br i1 %125, label %skip_dtor.i62, label %call_dtor.i70

call_dtor.i70:                                    ; preds = %read_dtor.i67
  call void %dtor.i69(ptr nonnull %52)
  br label %skip_dtor.i62

skip_dtor.i62:                                    ; preds = %call_dtor.i70, %read_dtor.i67, %lookup_desc.i63, %do_free.i59
  call void @bucle_pool_free(ptr %hdr.i56)
  br label %bucle_arc_release.exit71

bucle_arc_release.exit71:                         ; preds = %bucle_arc_release.exit55, %skip_dtor.i62
  %hdr.i72 = getelementptr i8, ptr %43, i64 -16
  %rc.i73 = load i64, ptr %hdr.i72, align 4
  %rc1.i74 = add i64 %rc.i73, -1
  store i64 %rc1.i74, ptr %hdr.i72, align 4
  %126 = icmp eq i64 %rc1.i74, 0
  br i1 %126, label %do_free.i75, label %bucle_arc_release.exit87

do_free.i75:                                      ; preds = %bucle_arc_release.exit71
  %tidp.i76 = getelementptr i8, ptr %43, i64 -8
  %tid.i77 = load i32, ptr %tidp.i76, align 4
  %127 = add i32 %tid.i77, -1
  %128 = icmp ult i32 %127, 63
  br i1 %128, label %lookup_desc.i79, label %skip_dtor.i78

lookup_desc.i79:                                  ; preds = %do_free.i75
  %idx.i80 = zext nneg i32 %tid.i77 to i64
  %slot.i81 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i80
  %desc.i82 = load ptr, ptr %slot.i81, align 8
  %129 = icmp eq ptr %desc.i82, null
  br i1 %129, label %skip_dtor.i78, label %read_dtor.i83

read_dtor.i83:                                    ; preds = %lookup_desc.i79
  %dtorp.i84 = getelementptr inbounds nuw i8, ptr %desc.i82, i64 16
  %dtor.i85 = load ptr, ptr %dtorp.i84, align 8
  %130 = icmp eq ptr %dtor.i85, null
  br i1 %130, label %skip_dtor.i78, label %call_dtor.i86

call_dtor.i86:                                    ; preds = %read_dtor.i83
  call void %dtor.i85(ptr nonnull %43)
  br label %skip_dtor.i78

skip_dtor.i78:                                    ; preds = %call_dtor.i86, %read_dtor.i83, %lookup_desc.i79, %do_free.i75
  call void @bucle_pool_free(ptr %hdr.i72)
  br label %bucle_arc_release.exit87

bucle_arc_release.exit87:                         ; preds = %bucle_arc_release.exit71, %skip_dtor.i78
  %hdr.i88 = getelementptr i8, ptr %34, i64 -16
  %rc.i89 = load i64, ptr %hdr.i88, align 4
  %rc1.i90 = add i64 %rc.i89, -1
  store i64 %rc1.i90, ptr %hdr.i88, align 4
  %131 = icmp eq i64 %rc1.i90, 0
  br i1 %131, label %do_free.i91, label %bucle_arc_release.exit103

do_free.i91:                                      ; preds = %bucle_arc_release.exit87
  %tidp.i92 = getelementptr i8, ptr %34, i64 -8
  %tid.i93 = load i32, ptr %tidp.i92, align 4
  %132 = add i32 %tid.i93, -1
  %133 = icmp ult i32 %132, 63
  br i1 %133, label %lookup_desc.i95, label %skip_dtor.i94

lookup_desc.i95:                                  ; preds = %do_free.i91
  %idx.i96 = zext nneg i32 %tid.i93 to i64
  %slot.i97 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i96
  %desc.i98 = load ptr, ptr %slot.i97, align 8
  %134 = icmp eq ptr %desc.i98, null
  br i1 %134, label %skip_dtor.i94, label %read_dtor.i99

read_dtor.i99:                                    ; preds = %lookup_desc.i95
  %dtorp.i100 = getelementptr inbounds nuw i8, ptr %desc.i98, i64 16
  %dtor.i101 = load ptr, ptr %dtorp.i100, align 8
  %135 = icmp eq ptr %dtor.i101, null
  br i1 %135, label %skip_dtor.i94, label %call_dtor.i102

call_dtor.i102:                                   ; preds = %read_dtor.i99
  call void %dtor.i101(ptr nonnull %34)
  br label %skip_dtor.i94

skip_dtor.i94:                                    ; preds = %call_dtor.i102, %read_dtor.i99, %lookup_desc.i95, %do_free.i91
  call void @bucle_pool_free(ptr %hdr.i88)
  br label %bucle_arc_release.exit103

bucle_arc_release.exit103:                        ; preds = %bucle_arc_release.exit87, %skip_dtor.i94
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #31
  store i8 0, ptr %3, align 1, !tbaa !29
  %136 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @.str.57, ptr noundef nonnull %3)
  %137 = load i8, ptr %3, align 1, !tbaa !29
  %138 = zext i8 %137 to i64
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #31
  store i64 %138, ptr @__bucle.src.1.c, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #31
  store i8 0, ptr %2, align 1, !tbaa !29
  %139 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @.str.57, ptr noundef nonnull %2)
  %140 = load i8, ptr %2, align 1, !tbaa !29
  %141 = zext i8 %140 to i64
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #31
  store i64 %141, ptr @__bucle.src.1.d, align 8
  %142 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @.str.1.58)
  %143 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @.fmt.skip.nl)
  %144 = load i64, ptr @__bucle.src.1.c, align 8
  %145 = call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.rd.i64, i64 %144)
  %146 = call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %147 = getelementptr inbounds nuw i8, ptr %146, i64 16
  %148 = load ptr, ptr %147, align 8, !tbaa !24
  store i8 32, ptr %148, align 1
  %149 = load ptr, ptr %147, align 8, !tbaa !24
  %150 = getelementptr inbounds nuw i8, ptr %149, i64 1
  store i8 0, ptr %150, align 1, !tbaa !29
  store i64 1, ptr %146, align 8, !tbaa !30
  %151 = load ptr, ptr %147, align 8, !tbaa !24
  %152 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.68, ptr noundef %151) #31
  %153 = load i64, ptr @__bucle.src.1.d, align 8
  %154 = trunc i64 %153 to i32
  %putchar.i104 = call i32 @putchar(i32 %154)
  %putchar.i105 = call i32 @putchar(i32 10)
  %hdr.i106 = getelementptr i8, ptr %146, i64 -16
  %rc.i107 = load i64, ptr %hdr.i106, align 8
  %rc1.i108 = add i64 %rc.i107, -1
  store i64 %rc1.i108, ptr %hdr.i106, align 8
  %155 = icmp eq i64 %rc1.i108, 0
  br i1 %155, label %do_free.i109, label %bucle_arc_release.exit121

do_free.i109:                                     ; preds = %bucle_arc_release.exit103
  %tidp.i110 = getelementptr i8, ptr %146, i64 -8
  %tid.i111 = load i32, ptr %tidp.i110, align 4
  %156 = add i32 %tid.i111, -1
  %157 = icmp ult i32 %156, 63
  br i1 %157, label %lookup_desc.i113, label %skip_dtor.i112

lookup_desc.i113:                                 ; preds = %do_free.i109
  %idx.i114 = zext nneg i32 %tid.i111 to i64
  %slot.i115 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i114
  %desc.i116 = load ptr, ptr %slot.i115, align 8
  %158 = icmp eq ptr %desc.i116, null
  br i1 %158, label %skip_dtor.i112, label %read_dtor.i117

read_dtor.i117:                                   ; preds = %lookup_desc.i113
  %dtorp.i118 = getelementptr inbounds nuw i8, ptr %desc.i116, i64 16
  %dtor.i119 = load ptr, ptr %dtorp.i118, align 8
  %159 = icmp eq ptr %dtor.i119, null
  br i1 %159, label %skip_dtor.i112, label %call_dtor.i120

call_dtor.i120:                                   ; preds = %read_dtor.i117
  call void %dtor.i119(ptr nonnull %146)
  br label %skip_dtor.i112

skip_dtor.i112:                                   ; preds = %call_dtor.i120, %read_dtor.i117, %lookup_desc.i113, %do_free.i109
  call void @bucle_pool_free(ptr %hdr.i106)
  br label %bucle_arc_release.exit121

bucle_arc_release.exit121:                        ; preds = %bucle_arc_release.exit103, %skip_dtor.i112
  %160 = call i32 (ptr, ...) @scanf(ptr nonnull @.fmt.rd.str, ptr nonnull @_read_line_buf)
  %161 = call i32 (ptr, ...) @scanf(ptr nonnull @.fmt.skip.nl)
  %162 = call i64 @strlen(ptr noundef nonnull dereferenceable(1) @_read_line_buf)
  %163 = call fastcc ptr @pascal_string_alloc(i64 noundef %162)
  %164 = getelementptr inbounds nuw i8, ptr %163, i64 16
  %165 = load ptr, ptr %164, align 8, !tbaa !24
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %165, ptr nonnull readonly align 1 @_read_line_buf, i64 %162, i1 false)
  %166 = load ptr, ptr %164, align 8, !tbaa !24
  %167 = getelementptr inbounds i8, ptr %166, i64 %162
  store i8 0, ptr %167, align 1, !tbaa !29
  store i64 %162, ptr %163, align 8, !tbaa !30
  %168 = load ptr, ptr @__bucle.src.1.s, align 8
  %169 = icmp eq ptr %168, null
  br i1 %169, label %bucle_arc_release.exit137, label %do_release.i

do_release.i:                                     ; preds = %bucle_arc_release.exit121
  %hdr.i122 = getelementptr i8, ptr %168, i64 -16
  %rc.i123 = load i64, ptr %hdr.i122, align 4
  %rc1.i124 = add i64 %rc.i123, -1
  store i64 %rc1.i124, ptr %hdr.i122, align 4
  %170 = icmp eq i64 %rc1.i124, 0
  br i1 %170, label %do_free.i125, label %bucle_arc_release.exit137

do_free.i125:                                     ; preds = %do_release.i
  %tidp.i126 = getelementptr i8, ptr %168, i64 -8
  %tid.i127 = load i32, ptr %tidp.i126, align 4
  %171 = add i32 %tid.i127, -1
  %172 = icmp ult i32 %171, 63
  br i1 %172, label %lookup_desc.i129, label %skip_dtor.i128

lookup_desc.i129:                                 ; preds = %do_free.i125
  %idx.i130 = zext nneg i32 %tid.i127 to i64
  %slot.i131 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i130
  %desc.i132 = load ptr, ptr %slot.i131, align 8
  %173 = icmp eq ptr %desc.i132, null
  br i1 %173, label %skip_dtor.i128, label %read_dtor.i133

read_dtor.i133:                                   ; preds = %lookup_desc.i129
  %dtorp.i134 = getelementptr inbounds nuw i8, ptr %desc.i132, i64 16
  %dtor.i135 = load ptr, ptr %dtorp.i134, align 8
  %174 = icmp eq ptr %dtor.i135, null
  br i1 %174, label %skip_dtor.i128, label %call_dtor.i136

call_dtor.i136:                                   ; preds = %read_dtor.i133
  call void %dtor.i135(ptr nonnull %168)
  br label %skip_dtor.i128

skip_dtor.i128:                                   ; preds = %call_dtor.i136, %read_dtor.i133, %lookup_desc.i129, %do_free.i125
  call void @bucle_pool_free(ptr %hdr.i122)
  br label %bucle_arc_release.exit137

bucle_arc_release.exit137:                        ; preds = %bucle_arc_release.exit121, %do_release.i, %skip_dtor.i128
  store ptr %163, ptr @__bucle.src.1.s, align 8
  %175 = call i32 (ptr, ...) @scanf(ptr nonnull @.fmt.rd.str, ptr nonnull @_read_line_buf)
  %176 = call i32 (ptr, ...) @scanf(ptr nonnull @.fmt.skip.nl)
  %177 = call i64 @strlen(ptr noundef nonnull dereferenceable(1) @_read_line_buf)
  %178 = call fastcc ptr @pascal_string_alloc(i64 noundef %177)
  %179 = getelementptr inbounds nuw i8, ptr %178, i64 16
  %180 = load ptr, ptr %179, align 8, !tbaa !24
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %180, ptr nonnull readonly align 1 @_read_line_buf, i64 %177, i1 false)
  %181 = load ptr, ptr %179, align 8, !tbaa !24
  %182 = getelementptr inbounds i8, ptr %181, i64 %177
  store i8 0, ptr %182, align 1, !tbaa !29
  store i64 %177, ptr %178, align 8, !tbaa !30
  %183 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.names, i64 8), align 8
  %184 = icmp eq ptr %183, null
  br i1 %184, label %bucle_arc_release.exit154, label %do_release.i138

do_release.i138:                                  ; preds = %bucle_arc_release.exit137
  %hdr.i139 = getelementptr i8, ptr %183, i64 -16
  %rc.i140 = load i64, ptr %hdr.i139, align 4
  %rc1.i141 = add i64 %rc.i140, -1
  store i64 %rc1.i141, ptr %hdr.i139, align 4
  %185 = icmp eq i64 %rc1.i141, 0
  br i1 %185, label %do_free.i142, label %bucle_arc_release.exit154

do_free.i142:                                     ; preds = %do_release.i138
  %tidp.i143 = getelementptr i8, ptr %183, i64 -8
  %tid.i144 = load i32, ptr %tidp.i143, align 4
  %186 = add i32 %tid.i144, -1
  %187 = icmp ult i32 %186, 63
  br i1 %187, label %lookup_desc.i146, label %skip_dtor.i145

lookup_desc.i146:                                 ; preds = %do_free.i142
  %idx.i147 = zext nneg i32 %tid.i144 to i64
  %slot.i148 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i147
  %desc.i149 = load ptr, ptr %slot.i148, align 8
  %188 = icmp eq ptr %desc.i149, null
  br i1 %188, label %skip_dtor.i145, label %read_dtor.i150

read_dtor.i150:                                   ; preds = %lookup_desc.i146
  %dtorp.i151 = getelementptr inbounds nuw i8, ptr %desc.i149, i64 16
  %dtor.i152 = load ptr, ptr %dtorp.i151, align 8
  %189 = icmp eq ptr %dtor.i152, null
  br i1 %189, label %skip_dtor.i145, label %call_dtor.i153

call_dtor.i153:                                   ; preds = %read_dtor.i150
  call void %dtor.i152(ptr nonnull %183)
  br label %skip_dtor.i145

skip_dtor.i145:                                   ; preds = %call_dtor.i153, %read_dtor.i150, %lookup_desc.i146, %do_free.i142
  call void @bucle_pool_free(ptr %hdr.i139)
  br label %bucle_arc_release.exit154

bucle_arc_release.exit154:                        ; preds = %bucle_arc_release.exit137, %do_release.i138, %skip_dtor.i145
  store ptr %178, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.names, i64 8), align 8
  %190 = call i32 (ptr, ...) @scanf(ptr nonnull @.fmt.rd.str, ptr nonnull @_read_line_buf)
  %191 = call i32 (ptr, ...) @scanf(ptr nonnull @.fmt.skip.nl)
  %192 = call i64 @strlen(ptr noundef nonnull dereferenceable(1) @_read_line_buf)
  %193 = call fastcc ptr @pascal_string_alloc(i64 noundef %192)
  %194 = getelementptr inbounds nuw i8, ptr %193, i64 16
  %195 = load ptr, ptr %194, align 8, !tbaa !24
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %195, ptr nonnull readonly align 1 @_read_line_buf, i64 %192, i1 false)
  %196 = load ptr, ptr %194, align 8, !tbaa !24
  %197 = getelementptr inbounds i8, ptr %196, i64 %192
  store i8 0, ptr %197, align 1, !tbaa !29
  store i64 %192, ptr %193, align 8, !tbaa !30
  %198 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 8), align 8
  %199 = icmp eq ptr %198, null
  br i1 %199, label %bucle_arc_release.exit171, label %do_release.i155

do_release.i155:                                  ; preds = %bucle_arc_release.exit154
  %hdr.i156 = getelementptr i8, ptr %198, i64 -16
  %rc.i157 = load i64, ptr %hdr.i156, align 4
  %rc1.i158 = add i64 %rc.i157, -1
  store i64 %rc1.i158, ptr %hdr.i156, align 4
  %200 = icmp eq i64 %rc1.i158, 0
  br i1 %200, label %do_free.i159, label %bucle_arc_release.exit171

do_free.i159:                                     ; preds = %do_release.i155
  %tidp.i160 = getelementptr i8, ptr %198, i64 -8
  %tid.i161 = load i32, ptr %tidp.i160, align 4
  %201 = add i32 %tid.i161, -1
  %202 = icmp ult i32 %201, 63
  br i1 %202, label %lookup_desc.i163, label %skip_dtor.i162

lookup_desc.i163:                                 ; preds = %do_free.i159
  %idx.i164 = zext nneg i32 %tid.i161 to i64
  %slot.i165 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i164
  %desc.i166 = load ptr, ptr %slot.i165, align 8
  %203 = icmp eq ptr %desc.i166, null
  br i1 %203, label %skip_dtor.i162, label %read_dtor.i167

read_dtor.i167:                                   ; preds = %lookup_desc.i163
  %dtorp.i168 = getelementptr inbounds nuw i8, ptr %desc.i166, i64 16
  %dtor.i169 = load ptr, ptr %dtorp.i168, align 8
  %204 = icmp eq ptr %dtor.i169, null
  br i1 %204, label %skip_dtor.i162, label %call_dtor.i170

call_dtor.i170:                                   ; preds = %read_dtor.i167
  call void %dtor.i169(ptr nonnull %198)
  br label %skip_dtor.i162

skip_dtor.i162:                                   ; preds = %call_dtor.i170, %read_dtor.i167, %lookup_desc.i163, %do_free.i159
  call void @bucle_pool_free(ptr %hdr.i156)
  br label %bucle_arc_release.exit171

bucle_arc_release.exit171:                        ; preds = %bucle_arc_release.exit154, %do_release.i155, %skip_dtor.i162
  store ptr %193, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 8), align 8
  %205 = load ptr, ptr @__bucle.src.1.s, align 8
  %206 = icmp eq ptr %205, null
  br i1 %206, label %write_cstr.exit, label %207

207:                                              ; preds = %bucle_arc_release.exit171
  %208 = getelementptr inbounds nuw i8, ptr %205, i64 16
  %209 = load ptr, ptr %208, align 8, !tbaa !24
  br label %write_cstr.exit

write_cstr.exit:                                  ; preds = %bucle_arc_release.exit171, %207
  %210 = phi ptr [ %209, %207 ], [ @kPascalEmptyStringData, %bucle_arc_release.exit171 ]
  %211 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.68, ptr noundef %210) #31
  %212 = call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %213 = getelementptr inbounds nuw i8, ptr %212, i64 16
  %214 = load ptr, ptr %213, align 8, !tbaa !24
  store i8 124, ptr %214, align 1
  %215 = load ptr, ptr %213, align 8, !tbaa !24
  %216 = getelementptr inbounds nuw i8, ptr %215, i64 1
  store i8 0, ptr %216, align 1, !tbaa !29
  store i64 1, ptr %212, align 8, !tbaa !30
  %217 = load ptr, ptr %213, align 8, !tbaa !24
  %218 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.68, ptr noundef %217) #31
  %219 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.names, i64 8), align 8
  %220 = icmp eq ptr %219, null
  br i1 %220, label %write_cstr.exit172, label %221

221:                                              ; preds = %write_cstr.exit
  %222 = getelementptr inbounds nuw i8, ptr %219, i64 16
  %223 = load ptr, ptr %222, align 8, !tbaa !24
  br label %write_cstr.exit172

write_cstr.exit172:                               ; preds = %write_cstr.exit, %221
  %224 = phi ptr [ %223, %221 ], [ @kPascalEmptyStringData, %write_cstr.exit ]
  %225 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.68, ptr noundef %224) #31
  %226 = call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %227 = getelementptr inbounds nuw i8, ptr %226, i64 16
  %228 = load ptr, ptr %227, align 8, !tbaa !24
  store i8 124, ptr %228, align 1
  %229 = load ptr, ptr %227, align 8, !tbaa !24
  %230 = getelementptr inbounds nuw i8, ptr %229, i64 1
  store i8 0, ptr %230, align 1, !tbaa !29
  store i64 1, ptr %226, align 8, !tbaa !30
  %231 = load ptr, ptr %227, align 8, !tbaa !24
  %232 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.68, ptr noundef %231) #31
  %233 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 8), align 8
  %234 = icmp eq ptr %233, null
  br i1 %234, label %write_cstr.exit173, label %235

235:                                              ; preds = %write_cstr.exit172
  %236 = getelementptr inbounds nuw i8, ptr %233, i64 16
  %237 = load ptr, ptr %236, align 8, !tbaa !24
  br label %write_cstr.exit173

write_cstr.exit173:                               ; preds = %write_cstr.exit172, %235
  %238 = phi ptr [ %237, %235 ], [ @kPascalEmptyStringData, %write_cstr.exit172 ]
  %239 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.68, ptr noundef %238) #31
  %putchar.i174 = call i32 @putchar(i32 10)
  %hdr.i176 = getelementptr i8, ptr %226, i64 -16
  %rc.i177 = load i64, ptr %hdr.i176, align 4
  %rc1.i178 = add i64 %rc.i177, -1
  store i64 %rc1.i178, ptr %hdr.i176, align 4
  %240 = icmp eq i64 %rc1.i178, 0
  br i1 %240, label %do_free.i179, label %bucle_arc_release.exit191

do_free.i179:                                     ; preds = %write_cstr.exit173
  %tidp.i180 = getelementptr i8, ptr %226, i64 -8
  %tid.i181 = load i32, ptr %tidp.i180, align 4
  %241 = add i32 %tid.i181, -1
  %242 = icmp ult i32 %241, 63
  br i1 %242, label %lookup_desc.i183, label %skip_dtor.i182

lookup_desc.i183:                                 ; preds = %do_free.i179
  %idx.i184 = zext nneg i32 %tid.i181 to i64
  %slot.i185 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i184
  %desc.i186 = load ptr, ptr %slot.i185, align 8
  %243 = icmp eq ptr %desc.i186, null
  br i1 %243, label %skip_dtor.i182, label %read_dtor.i187

read_dtor.i187:                                   ; preds = %lookup_desc.i183
  %dtorp.i188 = getelementptr inbounds nuw i8, ptr %desc.i186, i64 16
  %dtor.i189 = load ptr, ptr %dtorp.i188, align 8
  %244 = icmp eq ptr %dtor.i189, null
  br i1 %244, label %skip_dtor.i182, label %call_dtor.i190

call_dtor.i190:                                   ; preds = %read_dtor.i187
  call void %dtor.i189(ptr nonnull %226)
  br label %skip_dtor.i182

skip_dtor.i182:                                   ; preds = %call_dtor.i190, %read_dtor.i187, %lookup_desc.i183, %do_free.i179
  call void @bucle_pool_free(ptr %hdr.i176)
  br label %bucle_arc_release.exit191

bucle_arc_release.exit191:                        ; preds = %write_cstr.exit173, %skip_dtor.i182
  %hdr.i193 = getelementptr i8, ptr %212, i64 -16
  %rc.i194 = load i64, ptr %hdr.i193, align 4
  %rc1.i195 = add i64 %rc.i194, -1
  store i64 %rc1.i195, ptr %hdr.i193, align 4
  %245 = icmp eq i64 %rc1.i195, 0
  br i1 %245, label %do_free.i196, label %bucle_arc_release.exit208

do_free.i196:                                     ; preds = %bucle_arc_release.exit191
  %tidp.i197 = getelementptr i8, ptr %212, i64 -8
  %tid.i198 = load i32, ptr %tidp.i197, align 4
  %246 = add i32 %tid.i198, -1
  %247 = icmp ult i32 %246, 63
  br i1 %247, label %lookup_desc.i200, label %skip_dtor.i199

lookup_desc.i200:                                 ; preds = %do_free.i196
  %idx.i201 = zext nneg i32 %tid.i198 to i64
  %slot.i202 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i201
  %desc.i203 = load ptr, ptr %slot.i202, align 8
  %248 = icmp eq ptr %desc.i203, null
  br i1 %248, label %skip_dtor.i199, label %read_dtor.i204

read_dtor.i204:                                   ; preds = %lookup_desc.i200
  %dtorp.i205 = getelementptr inbounds nuw i8, ptr %desc.i203, i64 16
  %dtor.i206 = load ptr, ptr %dtorp.i205, align 8
  %249 = icmp eq ptr %dtor.i206, null
  br i1 %249, label %skip_dtor.i199, label %call_dtor.i207

call_dtor.i207:                                   ; preds = %read_dtor.i204
  call void %dtor.i206(ptr nonnull %212)
  br label %skip_dtor.i199

skip_dtor.i199:                                   ; preds = %call_dtor.i207, %read_dtor.i204, %lookup_desc.i200, %do_free.i196
  call void @bucle_pool_free(ptr %hdr.i193)
  br label %bucle_arc_release.exit208

bucle_arc_release.exit208:                        ; preds = %bucle_arc_release.exit191, %skip_dtor.i199
  %250 = call fastcc ptr @pascal_string_alloc(i64 noundef 3)
  %251 = getelementptr inbounds nuw i8, ptr %250, i64 16
  %252 = load ptr, ptr %251, align 8, !tbaa !24
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(3) %252, ptr noundef nonnull align 1 dereferenceable(3) @.str.lit.133, i64 3, i1 false)
  %253 = load ptr, ptr %251, align 8, !tbaa !24
  %254 = getelementptr inbounds nuw i8, ptr %253, i64 3
  store i8 0, ptr %254, align 1, !tbaa !29
  store i64 3, ptr %250, align 8, !tbaa !30
  %hdr.i209 = getelementptr i8, ptr %250, i64 -16
  %rc.i210 = load i64, ptr %hdr.i209, align 8
  %255 = add i64 %rc.i210, 1
  store i64 %255, ptr %hdr.i209, align 8
  %256 = load ptr, ptr @__bucle.src.1.t, align 8
  %257 = icmp eq ptr %256, null
  br i1 %257, label %bucle_arc_release.exit227, label %do_release.i211

do_release.i211:                                  ; preds = %bucle_arc_release.exit208
  %hdr.i212 = getelementptr i8, ptr %256, i64 -16
  %rc.i213 = load i64, ptr %hdr.i212, align 4
  %rc1.i214 = add i64 %rc.i213, -1
  store i64 %rc1.i214, ptr %hdr.i212, align 4
  %258 = icmp eq i64 %rc1.i214, 0
  br i1 %258, label %do_free.i215, label %bucle_arc_release.exit227

do_free.i215:                                     ; preds = %do_release.i211
  %tidp.i216 = getelementptr i8, ptr %256, i64 -8
  %tid.i217 = load i32, ptr %tidp.i216, align 4
  %259 = add i32 %tid.i217, -1
  %260 = icmp ult i32 %259, 63
  br i1 %260, label %lookup_desc.i219, label %skip_dtor.i218

lookup_desc.i219:                                 ; preds = %do_free.i215
  %idx.i220 = zext nneg i32 %tid.i217 to i64
  %slot.i221 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i220
  %desc.i222 = load ptr, ptr %slot.i221, align 8
  %261 = icmp eq ptr %desc.i222, null
  br i1 %261, label %skip_dtor.i218, label %read_dtor.i223

read_dtor.i223:                                   ; preds = %lookup_desc.i219
  %dtorp.i224 = getelementptr inbounds nuw i8, ptr %desc.i222, i64 16
  %dtor.i225 = load ptr, ptr %dtorp.i224, align 8
  %262 = icmp eq ptr %dtor.i225, null
  br i1 %262, label %skip_dtor.i218, label %call_dtor.i226

call_dtor.i226:                                   ; preds = %read_dtor.i223
  call void %dtor.i225(ptr nonnull %256)
  br label %skip_dtor.i218

skip_dtor.i218:                                   ; preds = %call_dtor.i226, %read_dtor.i223, %lookup_desc.i219, %do_free.i215
  call void @bucle_pool_free(ptr %hdr.i212)
  br label %bucle_arc_release.exit227

bucle_arc_release.exit227:                        ; preds = %bucle_arc_release.exit208, %do_release.i211, %skip_dtor.i218
  store ptr %250, ptr @__bucle.src.1.t, align 8
  %rc.i230 = load i64, ptr %hdr.i209, align 4
  %rc1.i231 = add i64 %rc.i230, -1
  store i64 %rc1.i231, ptr %hdr.i209, align 4
  %263 = icmp eq i64 %rc1.i231, 0
  br i1 %263, label %do_free.i232, label %bucle_arc_release.exit244

do_free.i232:                                     ; preds = %bucle_arc_release.exit227
  %tidp.i233 = getelementptr i8, ptr %250, i64 -8
  %tid.i234 = load i32, ptr %tidp.i233, align 4
  %264 = add i32 %tid.i234, -1
  %265 = icmp ult i32 %264, 63
  br i1 %265, label %lookup_desc.i236, label %skip_dtor.i235

lookup_desc.i236:                                 ; preds = %do_free.i232
  %idx.i237 = zext nneg i32 %tid.i234 to i64
  %slot.i238 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i237
  %desc.i239 = load ptr, ptr %slot.i238, align 8
  %266 = icmp eq ptr %desc.i239, null
  br i1 %266, label %skip_dtor.i235, label %read_dtor.i240

read_dtor.i240:                                   ; preds = %lookup_desc.i236
  %dtorp.i241 = getelementptr inbounds nuw i8, ptr %desc.i239, i64 16
  %dtor.i242 = load ptr, ptr %dtorp.i241, align 8
  %267 = icmp eq ptr %dtor.i242, null
  br i1 %267, label %skip_dtor.i235, label %call_dtor.i243

call_dtor.i243:                                   ; preds = %read_dtor.i240
  call void %dtor.i242(ptr nonnull %250)
  br label %skip_dtor.i235

skip_dtor.i235:                                   ; preds = %call_dtor.i243, %read_dtor.i240, %lookup_desc.i236, %do_free.i232
  call void @bucle_pool_free(ptr %hdr.i209)
  br label %bucle_arc_release.exit244

bucle_arc_release.exit244:                        ; preds = %bucle_arc_release.exit227, %skip_dtor.i235
  %268 = load ptr, ptr @__bucle.src.1.t, align 8
  %269 = icmp eq ptr %268, null
  br i1 %269, label %bucle_arc_retain.exit, label %do_retain.i

do_retain.i:                                      ; preds = %bucle_arc_release.exit244
  %hdr.i245 = getelementptr i8, ptr %268, i64 -16
  %rc.i246 = load i64, ptr %hdr.i245, align 4
  %270 = add i64 %rc.i246, 1
  store i64 %270, ptr %hdr.i245, align 4
  br label %bucle_arc_retain.exit

bucle_arc_retain.exit:                            ; preds = %bucle_arc_release.exit244, %do_retain.i
  %271 = load ptr, ptr @__bucle.src.1.u, align 8
  %272 = icmp eq ptr %271, null
  br i1 %272, label %bucle_arc_release.exit263, label %do_release.i247

do_release.i247:                                  ; preds = %bucle_arc_retain.exit
  %hdr.i248 = getelementptr i8, ptr %271, i64 -16
  %rc.i249 = load i64, ptr %hdr.i248, align 4
  %rc1.i250 = add i64 %rc.i249, -1
  store i64 %rc1.i250, ptr %hdr.i248, align 4
  %273 = icmp eq i64 %rc1.i250, 0
  br i1 %273, label %do_free.i251, label %bucle_arc_release.exit263

do_free.i251:                                     ; preds = %do_release.i247
  %tidp.i252 = getelementptr i8, ptr %271, i64 -8
  %tid.i253 = load i32, ptr %tidp.i252, align 4
  %274 = add i32 %tid.i253, -1
  %275 = icmp ult i32 %274, 63
  br i1 %275, label %lookup_desc.i255, label %skip_dtor.i254

lookup_desc.i255:                                 ; preds = %do_free.i251
  %idx.i256 = zext nneg i32 %tid.i253 to i64
  %slot.i257 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i256
  %desc.i258 = load ptr, ptr %slot.i257, align 8
  %276 = icmp eq ptr %desc.i258, null
  br i1 %276, label %skip_dtor.i254, label %read_dtor.i259

read_dtor.i259:                                   ; preds = %lookup_desc.i255
  %dtorp.i260 = getelementptr inbounds nuw i8, ptr %desc.i258, i64 16
  %dtor.i261 = load ptr, ptr %dtorp.i260, align 8
  %277 = icmp eq ptr %dtor.i261, null
  br i1 %277, label %skip_dtor.i254, label %call_dtor.i262

call_dtor.i262:                                   ; preds = %read_dtor.i259
  call void %dtor.i261(ptr nonnull %271)
  br label %skip_dtor.i254

skip_dtor.i254:                                   ; preds = %call_dtor.i262, %read_dtor.i259, %lookup_desc.i255, %do_free.i251
  call void @bucle_pool_free(ptr %hdr.i248)
  br label %bucle_arc_release.exit263

bucle_arc_release.exit263:                        ; preds = %bucle_arc_retain.exit, %do_release.i247, %skip_dtor.i254
  store ptr %268, ptr @__bucle.src.1.u, align 8
  %278 = load ptr, ptr @__bucle.src.1.t, align 8
  %279 = icmp eq ptr %278, null
  br i1 %279, label %bucle_string_arc_length.exit.thread, label %bucle_string_arc_length.exit

bucle_string_arc_length.exit:                     ; preds = %bucle_arc_release.exit263
  %280 = load i64, ptr %278, align 8, !tbaa !30
  %281 = icmp sgt i64 %280, 1
  br i1 %281, label %bucle_string_view_index.exit, label %bucle_string_arc_length.exit.thread

bucle_string_arc_length.exit.thread:              ; preds = %bucle_arc_release.exit263, %bucle_string_arc_length.exit
  %282 = phi i64 [ %280, %bucle_string_arc_length.exit ], [ 0, %bucle_arc_release.exit263 ]
  call fastcc void @string_index_error(i64 noundef 2, i64 noundef %282)
  unreachable

bucle_string_view_index.exit:                     ; preds = %bucle_string_arc_length.exit
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #31
  store i8 0, ptr %1, align 1, !tbaa !29
  %283 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @.str.57, ptr noundef nonnull %1)
  %284 = load i8, ptr %1, align 1, !tbaa !29
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #31
  %285 = load ptr, ptr @__bucle.src.1.t, align 8
  %286 = icmp eq ptr %285, null
  br i1 %286, label %bucle_string_arc_length.exit267.thread, label %bucle_arc_refcount.exit.i

bucle_arc_refcount.exit.i:                        ; preds = %bucle_string_view_index.exit
  %hdr.i.i = getelementptr i8, ptr %285, i64 -16
  %287 = load i64, ptr %hdr.i.i, align 4
  %288 = icmp eq i64 %287, 1
  br i1 %288, label %bucle_string_arc_length.exit267, label %do_release.i.i

do_release.i.i:                                   ; preds = %bucle_arc_refcount.exit.i
  %289 = getelementptr inbounds nuw i8, ptr %285, i64 16
  %290 = load ptr, ptr %289, align 8, !tbaa !24
  %291 = load i64, ptr %285, align 8, !tbaa !30
  %292 = call fastcc ptr @pascal_string_alloc(i64 noundef %291)
  %293 = getelementptr inbounds nuw i8, ptr %292, i64 16
  %294 = load ptr, ptr %293, align 8, !tbaa !24
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %294, ptr readonly align 1 %290, i64 %291, i1 false)
  %295 = load ptr, ptr %293, align 8, !tbaa !24
  %296 = getelementptr inbounds i8, ptr %295, i64 %291
  store i8 0, ptr %296, align 1, !tbaa !29
  store i64 %291, ptr %292, align 8, !tbaa !30
  %rc.i.i = load i64, ptr %hdr.i.i, align 8
  %rc1.i.i = add i64 %rc.i.i, -1
  store i64 %rc1.i.i, ptr %hdr.i.i, align 8
  %297 = icmp eq i64 %rc1.i.i, 0
  br i1 %297, label %do_free.i.i, label %bucle_string_arc_length.exit267

do_free.i.i:                                      ; preds = %do_release.i.i
  %tidp.i.i = getelementptr i8, ptr %285, i64 -8
  %tid.i.i = load i32, ptr %tidp.i.i, align 4
  %298 = add i32 %tid.i.i, -1
  %299 = icmp ult i32 %298, 63
  br i1 %299, label %lookup_desc.i.i, label %skip_dtor.i.i

lookup_desc.i.i:                                  ; preds = %do_free.i.i
  %idx.i.i264 = zext nneg i32 %tid.i.i to i64
  %slot.i.i265 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i264
  %desc.i.i = load ptr, ptr %slot.i.i265, align 8
  %300 = icmp eq ptr %desc.i.i, null
  br i1 %300, label %skip_dtor.i.i, label %read_dtor.i.i

read_dtor.i.i:                                    ; preds = %lookup_desc.i.i
  %dtorp.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i, i64 16
  %dtor.i.i = load ptr, ptr %dtorp.i.i, align 8
  %301 = icmp eq ptr %dtor.i.i, null
  br i1 %301, label %skip_dtor.i.i, label %call_dtor.i.i

call_dtor.i.i:                                    ; preds = %read_dtor.i.i
  call void %dtor.i.i(ptr nonnull %285) #31
  br label %skip_dtor.i.i

skip_dtor.i.i:                                    ; preds = %call_dtor.i.i, %read_dtor.i.i, %lookup_desc.i.i, %do_free.i.i
  call void @bucle_pool_free(ptr %hdr.i.i)
  br label %bucle_string_arc_length.exit267

bucle_string_arc_length.exit267:                  ; preds = %skip_dtor.i.i, %do_release.i.i, %bucle_arc_refcount.exit.i
  %.ph = phi ptr [ %292, %skip_dtor.i.i ], [ %292, %do_release.i.i ], [ %285, %bucle_arc_refcount.exit.i ]
  store ptr %.ph, ptr @__bucle.src.1.t, align 8
  %302 = load i64, ptr %.ph, align 8, !tbaa !30
  %303 = icmp sgt i64 %302, 1
  br i1 %303, label %bucle_string_view_set_index.exit, label %bucle_string_arc_length.exit267.thread

bucle_string_arc_length.exit267.thread:           ; preds = %bucle_string_view_index.exit, %bucle_string_arc_length.exit267
  %304 = phi i64 [ %302, %bucle_string_arc_length.exit267 ], [ 0, %bucle_string_view_index.exit ]
  call fastcc void @string_index_error(i64 noundef 2, i64 noundef %304)
  unreachable

bucle_string_view_set_index.exit:                 ; preds = %bucle_string_arc_length.exit267
  %305 = getelementptr inbounds nuw i8, ptr %.ph, i64 16
  %306 = load ptr, ptr %305, align 8, !tbaa !24
  %307 = getelementptr inbounds nuw i8, ptr %306, i64 1
  store i8 %284, ptr %307, align 1, !tbaa !29
  call void @llvm.lifetime.start.p0(ptr nonnull %0) #31
  store i8 0, ptr %0, align 1, !tbaa !29
  %308 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @.str.57, ptr noundef nonnull %0)
  %309 = load i8, ptr %0, align 1, !tbaa !29
  %310 = zext i8 %309 to i64
  call void @llvm.lifetime.end.p0(ptr nonnull %0) #31
  store i64 %310, ptr @__bucle.src.2.ca, align 8
  %311 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @.str.1.58)
  %312 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @.fmt.skip.nl)
  %313 = load ptr, ptr @__bucle.src.1.t, align 8
  %314 = icmp eq ptr %313, null
  br i1 %314, label %write_cstr.exit268, label %315

315:                                              ; preds = %bucle_string_view_set_index.exit
  %316 = getelementptr inbounds nuw i8, ptr %313, i64 16
  %317 = load ptr, ptr %316, align 8, !tbaa !24
  br label %write_cstr.exit268

write_cstr.exit268:                               ; preds = %bucle_string_view_set_index.exit, %315
  %318 = phi ptr [ %317, %315 ], [ @kPascalEmptyStringData, %bucle_string_view_set_index.exit ]
  %319 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.68, ptr noundef %318) #31
  %320 = call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %321 = getelementptr inbounds nuw i8, ptr %320, i64 16
  %322 = load ptr, ptr %321, align 8, !tbaa !24
  store i8 32, ptr %322, align 1
  %323 = load ptr, ptr %321, align 8, !tbaa !24
  %324 = getelementptr inbounds nuw i8, ptr %323, i64 1
  store i8 0, ptr %324, align 1, !tbaa !29
  store i64 1, ptr %320, align 8, !tbaa !30
  %325 = load ptr, ptr %321, align 8, !tbaa !24
  %326 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.68, ptr noundef %325) #31
  %327 = load ptr, ptr @__bucle.src.1.u, align 8
  %328 = icmp eq ptr %327, null
  br i1 %328, label %write_cstr.exit269, label %329

329:                                              ; preds = %write_cstr.exit268
  %330 = getelementptr inbounds nuw i8, ptr %327, i64 16
  %331 = load ptr, ptr %330, align 8, !tbaa !24
  br label %write_cstr.exit269

write_cstr.exit269:                               ; preds = %write_cstr.exit268, %329
  %332 = phi ptr [ %331, %329 ], [ @kPascalEmptyStringData, %write_cstr.exit268 ]
  %333 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.68, ptr noundef %332) #31
  %334 = call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %335 = getelementptr inbounds nuw i8, ptr %334, i64 16
  %336 = load ptr, ptr %335, align 8, !tbaa !24
  store i8 32, ptr %336, align 1
  %337 = load ptr, ptr %335, align 8, !tbaa !24
  %338 = getelementptr inbounds nuw i8, ptr %337, i64 1
  store i8 0, ptr %338, align 1, !tbaa !29
  store i64 1, ptr %334, align 8, !tbaa !30
  %339 = load ptr, ptr %335, align 8, !tbaa !24
  %340 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.68, ptr noundef %339) #31
  %341 = load i64, ptr @__bucle.src.2.ca, align 8
  %342 = trunc i64 %341 to i32
  %putchar.i270 = call i32 @putchar(i32 %342)
  %putchar.i271 = call i32 @putchar(i32 10)
  %hdr.i273 = getelementptr i8, ptr %334, i64 -16
  %rc.i274 = load i64, ptr %hdr.i273, align 8
  %rc1.i275 = add i64 %rc.i274, -1
  store i64 %rc1.i275, ptr %hdr.i273, align 8
  %343 = icmp eq i64 %rc1.i275, 0
  br i1 %343, label %do_free.i276, label %bucle_arc_release.exit288

do_free.i276:                                     ; preds = %write_cstr.exit269
  %tidp.i277 = getelementptr i8, ptr %334, i64 -8
  %tid.i278 = load i32, ptr %tidp.i277, align 4
  %344 = add i32 %tid.i278, -1
  %345 = icmp ult i32 %344, 63
  br i1 %345, label %lookup_desc.i280, label %skip_dtor.i279

lookup_desc.i280:                                 ; preds = %do_free.i276
  %idx.i281 = zext nneg i32 %tid.i278 to i64
  %slot.i282 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i281
  %desc.i283 = load ptr, ptr %slot.i282, align 8
  %346 = icmp eq ptr %desc.i283, null
  br i1 %346, label %skip_dtor.i279, label %read_dtor.i284

read_dtor.i284:                                   ; preds = %lookup_desc.i280
  %dtorp.i285 = getelementptr inbounds nuw i8, ptr %desc.i283, i64 16
  %dtor.i286 = load ptr, ptr %dtorp.i285, align 8
  %347 = icmp eq ptr %dtor.i286, null
  br i1 %347, label %skip_dtor.i279, label %call_dtor.i287

call_dtor.i287:                                   ; preds = %read_dtor.i284
  call void %dtor.i286(ptr nonnull %334)
  br label %skip_dtor.i279

skip_dtor.i279:                                   ; preds = %call_dtor.i287, %read_dtor.i284, %lookup_desc.i280, %do_free.i276
  call void @bucle_pool_free(ptr %hdr.i273)
  br label %bucle_arc_release.exit288

bucle_arc_release.exit288:                        ; preds = %write_cstr.exit269, %skip_dtor.i279
  %hdr.i290 = getelementptr i8, ptr %320, i64 -16
  %rc.i291 = load i64, ptr %hdr.i290, align 4
  %rc1.i292 = add i64 %rc.i291, -1
  store i64 %rc1.i292, ptr %hdr.i290, align 4
  %348 = icmp eq i64 %rc1.i292, 0
  br i1 %348, label %do_free.i293, label %bucle_arc_release.exit305

do_free.i293:                                     ; preds = %bucle_arc_release.exit288
  %tidp.i294 = getelementptr i8, ptr %320, i64 -8
  %tid.i295 = load i32, ptr %tidp.i294, align 4
  %349 = add i32 %tid.i295, -1
  %350 = icmp ult i32 %349, 63
  br i1 %350, label %lookup_desc.i297, label %skip_dtor.i296

lookup_desc.i297:                                 ; preds = %do_free.i293
  %idx.i298 = zext nneg i32 %tid.i295 to i64
  %slot.i299 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i298
  %desc.i300 = load ptr, ptr %slot.i299, align 8
  %351 = icmp eq ptr %desc.i300, null
  br i1 %351, label %skip_dtor.i296, label %read_dtor.i301

read_dtor.i301:                                   ; preds = %lookup_desc.i297
  %dtorp.i302 = getelementptr inbounds nuw i8, ptr %desc.i300, i64 16
  %dtor.i303 = load ptr, ptr %dtorp.i302, align 8
  %352 = icmp eq ptr %dtor.i303, null
  br i1 %352, label %skip_dtor.i296, label %call_dtor.i304

call_dtor.i304:                                   ; preds = %read_dtor.i301
  call void %dtor.i303(ptr nonnull %320)
  br label %skip_dtor.i296

skip_dtor.i296:                                   ; preds = %call_dtor.i304, %read_dtor.i301, %lookup_desc.i297, %do_free.i293
  call void @bucle_pool_free(ptr %hdr.i290)
  br label %bucle_arc_release.exit305

bucle_arc_release.exit305:                        ; preds = %bucle_arc_release.exit288, %skip_dtor.i296
  %353 = call i32 (ptr, ...) @scanf(ptr nonnull @.fmt.rd.str, ptr nonnull @_read_line_buf)
  %354 = call i32 (ptr, ...) @scanf(ptr nonnull @.fmt.skip.nl)
  %355 = call i64 @strlen(ptr noundef nonnull dereferenceable(1) @_read_line_buf)
  %356 = icmp sgt i64 %355, 8
  br i1 %356, label %357, label %bucle_fixed_string_init_literal.exit

357:                                              ; preds = %bucle_arc_release.exit305
  call fastcc void @bucle_fixed_string_capacity_error(i64 noundef %355, i64 noundef 8)
  unreachable

bucle_fixed_string_init_literal.exit:             ; preds = %bucle_arc_release.exit305
  %358 = add nsw i64 %355, 1
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 4 getelementptr inbounds nuw (i8, ptr @__bucle.src.1.f, i64 4), ptr nonnull align 1 @_read_line_buf, i64 %358, i1 false)
  %359 = trunc i64 %355 to i32
  store i32 %359, ptr @__bucle.src.1.f, align 8, !tbaa !15
  %360 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.68, ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @__bucle.src.1.f, i64 4)) #31
  %361 = call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %362 = getelementptr inbounds nuw i8, ptr %361, i64 16
  %363 = load ptr, ptr %362, align 8, !tbaa !24
  store i8 32, ptr %363, align 1
  %364 = load ptr, ptr %362, align 8, !tbaa !24
  %365 = getelementptr inbounds nuw i8, ptr %364, i64 1
  store i8 0, ptr %365, align 1, !tbaa !29
  store i64 1, ptr %361, align 8, !tbaa !30
  %366 = load ptr, ptr %362, align 8, !tbaa !24
  %367 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.68, ptr noundef %366) #31
  %368 = load i32, ptr @__bucle.src.1.f, align 8, !tbaa !15
  %369 = zext i32 %368 to i64
  %370 = call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.rd.i64, i64 %369)
  %putchar.i306 = call i32 @putchar(i32 10)
  %hdr.i308 = getelementptr i8, ptr %361, i64 -16
  %rc.i309 = load i64, ptr %hdr.i308, align 8
  %rc1.i310 = add i64 %rc.i309, -1
  store i64 %rc1.i310, ptr %hdr.i308, align 8
  %371 = icmp eq i64 %rc1.i310, 0
  br i1 %371, label %do_free.i311, label %bucle_arc_release.exit323

do_free.i311:                                     ; preds = %bucle_fixed_string_init_literal.exit
  %tidp.i312 = getelementptr i8, ptr %361, i64 -8
  %tid.i313 = load i32, ptr %tidp.i312, align 4
  %372 = add i32 %tid.i313, -1
  %373 = icmp ult i32 %372, 63
  br i1 %373, label %lookup_desc.i315, label %skip_dtor.i314

lookup_desc.i315:                                 ; preds = %do_free.i311
  %idx.i316 = zext nneg i32 %tid.i313 to i64
  %slot.i317 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i316
  %desc.i318 = load ptr, ptr %slot.i317, align 8
  %374 = icmp eq ptr %desc.i318, null
  br i1 %374, label %skip_dtor.i314, label %read_dtor.i319

read_dtor.i319:                                   ; preds = %lookup_desc.i315
  %dtorp.i320 = getelementptr inbounds nuw i8, ptr %desc.i318, i64 16
  %dtor.i321 = load ptr, ptr %dtorp.i320, align 8
  %375 = icmp eq ptr %dtor.i321, null
  br i1 %375, label %skip_dtor.i314, label %call_dtor.i322

call_dtor.i322:                                   ; preds = %read_dtor.i319
  call void %dtor.i321(ptr nonnull %361)
  br label %skip_dtor.i314

skip_dtor.i314:                                   ; preds = %call_dtor.i322, %read_dtor.i319, %lookup_desc.i315, %do_free.i311
  call void @bucle_pool_free(ptr %hdr.i308)
  br label %bucle_arc_release.exit323

bucle_arc_release.exit323:                        ; preds = %bucle_fixed_string_init_literal.exit, %skip_dtor.i314
  call void @llvm.lifetime.start.p0(ptr nonnull %val.i.i)
  %376 = call i32 (ptr, ...) @scanf(ptr nonnull @.fmt.rd.i64, ptr nonnull %val.i.i)
  %377 = load i64, ptr %val.i.i, align 8
  call void @llvm.lifetime.end.p0(ptr nonnull %val.i.i)
  call void @llvm.lifetime.start.p0(ptr nonnull %val.i1.i)
  %378 = call i32 (ptr, ...) @scanf(ptr nonnull @.fmt.rd.i64, ptr nonnull %val.i1.i)
  %379 = load i64, ptr %val.i1.i, align 8
  call void @llvm.lifetime.end.p0(ptr nonnull %val.i1.i)
  store i64 %379, ptr @__bucle.src.1.n, align 8
  %380 = call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.rd.i64, i64 %377)
  %381 = call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %382 = getelementptr inbounds nuw i8, ptr %381, i64 16
  %383 = load ptr, ptr %382, align 8, !tbaa !24
  store i8 32, ptr %383, align 1
  %384 = load ptr, ptr %382, align 8, !tbaa !24
  %385 = getelementptr inbounds nuw i8, ptr %384, i64 1
  store i8 0, ptr %385, align 1, !tbaa !29
  store i64 1, ptr %381, align 8, !tbaa !30
  %386 = load ptr, ptr %382, align 8, !tbaa !24
  %387 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.68, ptr noundef %386) #31
  %388 = load i64, ptr @__bucle.src.1.n, align 8
  %389 = call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.rd.i64, i64 %388)
  %putchar.i.i = call i32 @putchar(i32 10)
  %hdr.i.i324 = getelementptr i8, ptr %381, i64 -16
  %rc.i.i325 = load i64, ptr %hdr.i.i324, align 8
  %rc1.i.i326 = add i64 %rc.i.i325, -1
  store i64 %rc1.i.i326, ptr %hdr.i.i324, align 8
  %390 = icmp eq i64 %rc1.i.i326, 0
  br i1 %390, label %do_free.i.i327, label %__bucle.src.4.fill.exit

do_free.i.i327:                                   ; preds = %bucle_arc_release.exit323
  %tidp.i.i328 = getelementptr i8, ptr %381, i64 -8
  %tid.i.i329 = load i32, ptr %tidp.i.i328, align 4
  %391 = add i32 %tid.i.i329, -1
  %392 = icmp ult i32 %391, 63
  br i1 %392, label %lookup_desc.i.i331, label %skip_dtor.i.i330

lookup_desc.i.i331:                               ; preds = %do_free.i.i327
  %idx.i.i332 = zext nneg i32 %tid.i.i329 to i64
  %slot.i.i333 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i332
  %desc.i.i334 = load ptr, ptr %slot.i.i333, align 8
  %393 = icmp eq ptr %desc.i.i334, null
  br i1 %393, label %skip_dtor.i.i330, label %read_dtor.i.i335

read_dtor.i.i335:                                 ; preds = %lookup_desc.i.i331
  %dtorp.i.i336 = getelementptr inbounds nuw i8, ptr %desc.i.i334, i64 16
  %dtor.i.i337 = load ptr, ptr %dtorp.i.i336, align 8
  %394 = icmp eq ptr %dtor.i.i337, null
  br i1 %394, label %skip_dtor.i.i330, label %call_dtor.i.i338

call_dtor.i.i338:                                 ; preds = %read_dtor.i.i335
  call void %dtor.i.i337(ptr nonnull %381)
  br label %skip_dtor.i.i330

skip_dtor.i.i330:                                 ; preds = %call_dtor.i.i338, %read_dtor.i.i335, %lookup_desc.i.i331, %do_free.i.i327
  call void @bucle_pool_free(ptr %hdr.i.i324)
  br label %__bucle.src.4.fill.exit

__bucle.src.4.fill.exit:                          ; preds = %bucle_arc_release.exit323, %skip_dtor.i.i330
  %395 = load i64, ptr @__bucle.src.1.n, align 8
  %396 = call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.rd.i64, i64 %395)
  %putchar.i339 = call i32 @putchar(i32 10)
  %397 = load ptr, ptr @__bucle.src.1.p, align 8
  call void @bucle_pool_free(ptr %397)
  %398 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 8), align 8
  %399 = icmp eq ptr %398, null
  br i1 %399, label %bucle_arc_release.exit356, label %do_release.i340

do_release.i340:                                  ; preds = %__bucle.src.4.fill.exit
  %hdr.i341 = getelementptr i8, ptr %398, i64 -16
  %rc.i342 = load i64, ptr %hdr.i341, align 4
  %rc1.i343 = add i64 %rc.i342, -1
  store i64 %rc1.i343, ptr %hdr.i341, align 4
  %400 = icmp eq i64 %rc1.i343, 0
  br i1 %400, label %do_free.i344, label %bucle_arc_release.exit356

do_free.i344:                                     ; preds = %do_release.i340
  %tidp.i345 = getelementptr i8, ptr %398, i64 -8
  %tid.i346 = load i32, ptr %tidp.i345, align 4
  %401 = add i32 %tid.i346, -1
  %402 = icmp ult i32 %401, 63
  br i1 %402, label %lookup_desc.i348, label %skip_dtor.i347

lookup_desc.i348:                                 ; preds = %do_free.i344
  %idx.i349 = zext nneg i32 %tid.i346 to i64
  %slot.i350 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i349
  %desc.i351 = load ptr, ptr %slot.i350, align 8
  %403 = icmp eq ptr %desc.i351, null
  br i1 %403, label %skip_dtor.i347, label %read_dtor.i352

read_dtor.i352:                                   ; preds = %lookup_desc.i348
  %dtorp.i353 = getelementptr inbounds nuw i8, ptr %desc.i351, i64 16
  %dtor.i354 = load ptr, ptr %dtorp.i353, align 8
  %404 = icmp eq ptr %dtor.i354, null
  br i1 %404, label %skip_dtor.i347, label %call_dtor.i355

call_dtor.i355:                                   ; preds = %read_dtor.i352
  call void %dtor.i354(ptr nonnull %398)
  br label %skip_dtor.i347

skip_dtor.i347:                                   ; preds = %call_dtor.i355, %read_dtor.i352, %lookup_desc.i348, %do_free.i344
  call void @bucle_pool_free(ptr %hdr.i341)
  br label %bucle_arc_release.exit356

bucle_arc_release.exit356:                        ; preds = %__bucle.src.4.fill.exit, %do_release.i340, %skip_dtor.i347
  %405 = load ptr, ptr @__bucle.src.1.s, align 8
  %406 = icmp eq ptr %405, null
  br i1 %406, label %bucle_arc_release.exit373, label %do_release.i357

do_release.i357:                                  ; preds = %bucle_arc_release.exit356
  %hdr.i358 = getelementptr i8, ptr %405, i64 -16
  %rc.i359 = load i64, ptr %hdr.i358, align 4
  %rc1.i360 = add i64 %rc.i359, -1
  store i64 %rc1.i360, ptr %hdr.i358, align 4
  %407 = icmp eq i64 %rc1.i360, 0
  br i1 %407, label %do_free.i361, label %bucle_arc_release.exit373

do_free.i361:                                     ; preds = %do_release.i357
  %tidp.i362 = getelementptr i8, ptr %405, i64 -8
  %tid.i363 = load i32, ptr %tidp.i362, align 4
  %408 = add i32 %tid.i363, -1
  %409 = icmp ult i32 %408, 63
  br i1 %409, label %lookup_desc.i365, label %skip_dtor.i364

lookup_desc.i365:                                 ; preds = %do_free.i361
  %idx.i366 = zext nneg i32 %tid.i363 to i64
  %slot.i367 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i366
  %desc.i368 = load ptr, ptr %slot.i367, align 8
  %410 = icmp eq ptr %desc.i368, null
  br i1 %410, label %skip_dtor.i364, label %read_dtor.i369

read_dtor.i369:                                   ; preds = %lookup_desc.i365
  %dtorp.i370 = getelementptr inbounds nuw i8, ptr %desc.i368, i64 16
  %dtor.i371 = load ptr, ptr %dtorp.i370, align 8
  %411 = icmp eq ptr %dtor.i371, null
  br i1 %411, label %skip_dtor.i364, label %call_dtor.i372

call_dtor.i372:                                   ; preds = %read_dtor.i369
  call void %dtor.i371(ptr nonnull %405)
  br label %skip_dtor.i364

skip_dtor.i364:                                   ; preds = %call_dtor.i372, %read_dtor.i369, %lookup_desc.i365, %do_free.i361
  call void @bucle_pool_free(ptr %hdr.i358)
  br label %bucle_arc_release.exit373

bucle_arc_release.exit373:                        ; preds = %bucle_arc_release.exit356, %do_release.i357, %skip_dtor.i364
  %412 = load ptr, ptr @__bucle.src.1.t, align 8
  %413 = icmp eq ptr %412, null
  br i1 %413, label %bucle_arc_release.exit390, label %do_release.i374

do_release.i374:                                  ; preds = %bucle_arc_release.exit373
  %hdr.i375 = getelementptr i8, ptr %412, i64 -16
  %rc.i376 = load i64, ptr %hdr.i375, align 4
  %rc1.i377 = add i64 %rc.i376, -1
  store i64 %rc1.i377, ptr %hdr.i375, align 4
  %414 = icmp eq i64 %rc1.i377, 0
  br i1 %414, label %do_free.i378, label %bucle_arc_release.exit390

do_free.i378:                                     ; preds = %do_release.i374
  %tidp.i379 = getelementptr i8, ptr %412, i64 -8
  %tid.i380 = load i32, ptr %tidp.i379, align 4
  %415 = add i32 %tid.i380, -1
  %416 = icmp ult i32 %415, 63
  br i1 %416, label %lookup_desc.i382, label %skip_dtor.i381

lookup_desc.i382:                                 ; preds = %do_free.i378
  %idx.i383 = zext nneg i32 %tid.i380 to i64
  %slot.i384 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i383
  %desc.i385 = load ptr, ptr %slot.i384, align 8
  %417 = icmp eq ptr %desc.i385, null
  br i1 %417, label %skip_dtor.i381, label %read_dtor.i386

read_dtor.i386:                                   ; preds = %lookup_desc.i382
  %dtorp.i387 = getelementptr inbounds nuw i8, ptr %desc.i385, i64 16
  %dtor.i388 = load ptr, ptr %dtorp.i387, align 8
  %418 = icmp eq ptr %dtor.i388, null
  br i1 %418, label %skip_dtor.i381, label %call_dtor.i389

call_dtor.i389:                                   ; preds = %read_dtor.i386
  call void %dtor.i388(ptr nonnull %412)
  br label %skip_dtor.i381

skip_dtor.i381:                                   ; preds = %call_dtor.i389, %read_dtor.i386, %lookup_desc.i382, %do_free.i378
  call void @bucle_pool_free(ptr %hdr.i375)
  br label %bucle_arc_release.exit390

bucle_arc_release.exit390:                        ; preds = %bucle_arc_release.exit373, %do_release.i374, %skip_dtor.i381
  %419 = load ptr, ptr @__bucle.src.1.u, align 8
  %420 = icmp eq ptr %419, null
  br i1 %420, label %bucle_arc_release.exit407, label %do_release.i391

do_release.i391:                                  ; preds = %bucle_arc_release.exit390
  %hdr.i392 = getelementptr i8, ptr %419, i64 -16
  %rc.i393 = load i64, ptr %hdr.i392, align 4
  %rc1.i394 = add i64 %rc.i393, -1
  store i64 %rc1.i394, ptr %hdr.i392, align 4
  %421 = icmp eq i64 %rc1.i394, 0
  br i1 %421, label %do_free.i395, label %bucle_arc_release.exit407

do_free.i395:                                     ; preds = %do_release.i391
  %tidp.i396 = getelementptr i8, ptr %419, i64 -8
  %tid.i397 = load i32, ptr %tidp.i396, align 4
  %422 = add i32 %tid.i397, -1
  %423 = icmp ult i32 %422, 63
  br i1 %423, label %lookup_desc.i399, label %skip_dtor.i398

lookup_desc.i399:                                 ; preds = %do_free.i395
  %idx.i400 = zext nneg i32 %tid.i397 to i64
  %slot.i401 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i400
  %desc.i402 = load ptr, ptr %slot.i401, align 8
  %424 = icmp eq ptr %desc.i402, null
  br i1 %424, label %skip_dtor.i398, label %read_dtor.i403

read_dtor.i403:                                   ; preds = %lookup_desc.i399
  %dtorp.i404 = getelementptr inbounds nuw i8, ptr %desc.i402, i64 16
  %dtor.i405 = load ptr, ptr %dtorp.i404, align 8
  %425 = icmp eq ptr %dtor.i405, null
  br i1 %425, label %skip_dtor.i398, label %call_dtor.i406

call_dtor.i406:                                   ; preds = %read_dtor.i403
  call void %dtor.i405(ptr nonnull %419)
  br label %skip_dtor.i398

skip_dtor.i398:                                   ; preds = %call_dtor.i406, %read_dtor.i403, %lookup_desc.i399, %do_free.i395
  call void @bucle_pool_free(ptr %hdr.i392)
  br label %bucle_arc_release.exit407

bucle_arc_release.exit407:                        ; preds = %bucle_arc_release.exit390, %do_release.i391, %skip_dtor.i398
  %426 = load ptr, ptr @__bucle.src.5.names, align 8
  %427 = icmp eq ptr %426, null
  br i1 %427, label %bucle_arc_release.exit424, label %do_release.i408

do_release.i408:                                  ; preds = %bucle_arc_release.exit407
  %hdr.i409 = getelementptr i8, ptr %426, i64 -16
  %rc.i410 = load i64, ptr %hdr.i409, align 4
  %rc1.i411 = add i64 %rc.i410, -1
  store i64 %rc1.i411, ptr %hdr.i409, align 4
  %428 = icmp eq i64 %rc1.i411, 0
  br i1 %428, label %do_free.i412, label %bucle_arc_release.exit424

do_free.i412:                                     ; preds = %do_release.i408
  %tidp.i413 = getelementptr i8, ptr %426, i64 -8
  %tid.i414 = load i32, ptr %tidp.i413, align 4
  %429 = add i32 %tid.i414, -1
  %430 = icmp ult i32 %429, 63
  br i1 %430, label %lookup_desc.i416, label %skip_dtor.i415

lookup_desc.i416:                                 ; preds = %do_free.i412
  %idx.i417 = zext nneg i32 %tid.i414 to i64
  %slot.i418 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i417
  %desc.i419 = load ptr, ptr %slot.i418, align 8
  %431 = icmp eq ptr %desc.i419, null
  br i1 %431, label %skip_dtor.i415, label %read_dtor.i420

read_dtor.i420:                                   ; preds = %lookup_desc.i416
  %dtorp.i421 = getelementptr inbounds nuw i8, ptr %desc.i419, i64 16
  %dtor.i422 = load ptr, ptr %dtorp.i421, align 8
  %432 = icmp eq ptr %dtor.i422, null
  br i1 %432, label %skip_dtor.i415, label %call_dtor.i423

call_dtor.i423:                                   ; preds = %read_dtor.i420
  call void %dtor.i422(ptr nonnull %426)
  br label %skip_dtor.i415

skip_dtor.i415:                                   ; preds = %call_dtor.i423, %read_dtor.i420, %lookup_desc.i416, %do_free.i412
  call void @bucle_pool_free(ptr %hdr.i409)
  br label %bucle_arc_release.exit424

bucle_arc_release.exit424:                        ; preds = %bucle_arc_release.exit407, %do_release.i408, %skip_dtor.i415
  %433 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.names, i64 8), align 8
  %434 = icmp eq ptr %433, null
  br i1 %434, label %bucle_arc_release.exit441, label %do_release.i425

do_release.i425:                                  ; preds = %bucle_arc_release.exit424
  %hdr.i426 = getelementptr i8, ptr %433, i64 -16
  %rc.i427 = load i64, ptr %hdr.i426, align 4
  %rc1.i428 = add i64 %rc.i427, -1
  store i64 %rc1.i428, ptr %hdr.i426, align 4
  %435 = icmp eq i64 %rc1.i428, 0
  br i1 %435, label %do_free.i429, label %bucle_arc_release.exit441

do_free.i429:                                     ; preds = %do_release.i425
  %tidp.i430 = getelementptr i8, ptr %433, i64 -8
  %tid.i431 = load i32, ptr %tidp.i430, align 4
  %436 = add i32 %tid.i431, -1
  %437 = icmp ult i32 %436, 63
  br i1 %437, label %lookup_desc.i433, label %skip_dtor.i432

lookup_desc.i433:                                 ; preds = %do_free.i429
  %idx.i434 = zext nneg i32 %tid.i431 to i64
  %slot.i435 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i434
  %desc.i436 = load ptr, ptr %slot.i435, align 8
  %438 = icmp eq ptr %desc.i436, null
  br i1 %438, label %skip_dtor.i432, label %read_dtor.i437

read_dtor.i437:                                   ; preds = %lookup_desc.i433
  %dtorp.i438 = getelementptr inbounds nuw i8, ptr %desc.i436, i64 16
  %dtor.i439 = load ptr, ptr %dtorp.i438, align 8
  %439 = icmp eq ptr %dtor.i439, null
  br i1 %439, label %skip_dtor.i432, label %call_dtor.i440

call_dtor.i440:                                   ; preds = %read_dtor.i437
  call void %dtor.i439(ptr nonnull %433)
  br label %skip_dtor.i432

skip_dtor.i432:                                   ; preds = %call_dtor.i440, %read_dtor.i437, %lookup_desc.i433, %do_free.i429
  call void @bucle_pool_free(ptr %hdr.i426)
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
  tail call void @bucle_pool_free(ptr %hdr)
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
define internal void @pascal_string_arc_destructor(ptr noundef readonly captures(address) %0) #6 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !24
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
  %1 = load i32, ptr @kPascalStringTypeId, align 4, !tbaa !15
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
  store i32 %count.i, ptr @kPascalStringTypeId, align 4, !tbaa !15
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
  %2 = load i32, ptr @kPascalStringTypeId, align 4, !tbaa !15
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
  store i32 %count.i, ptr @kPascalStringTypeId, align 4, !tbaa !15
  br label %8

8:                                                ; preds = %1, %bucle_arc_register_type.exit
  %9 = phi i32 [ %2, %1 ], [ %count.i, %bucle_arc_register_type.exit ]
  %10 = icmp ugt i64 %0, 9223372036854775750
  br i1 %10, label %11, label %12

11:                                               ; preds = %8
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str, i64 noundef %0) #31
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #31
  unreachable

23:                                               ; preds = %bucle_arc_alloc_sized.exit
  store i64 0, ptr %payload.i, align 8, !tbaa !30
  %24 = add nsw i64 %14, -41
  %25 = getelementptr i8, ptr %hdr.i, i64 24
  store i64 %24, ptr %25, align 8, !tbaa !31
  %26 = getelementptr i8, ptr %hdr.i, i64 40
  %27 = getelementptr i8, ptr %hdr.i, i64 32
  store ptr %26, ptr %27, align 8, !tbaa !24
  store i8 0, ptr %26, align 8, !tbaa !29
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
  %5 = load ptr, ptr %4, align 8, !tbaa !24
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %5, ptr align 1 %0, i64 %1, i1 false)
  %6 = load ptr, ptr %4, align 8, !tbaa !24
  %7 = getelementptr inbounds i8, ptr %6, i64 %1
  store i8 0, ptr %7, align 1, !tbaa !29
  store i64 %1, ptr %3, align 8, !tbaa !30
  ret ptr %3
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #10

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local ptr @bucle_string_arc_data(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #11 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %6, label %3

3:                                                ; preds = %1
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %5 = load ptr, ptr %4, align 8, !tbaa !24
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
  %4 = load i64, ptr %0, align 8, !tbaa !30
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
  %5 = load i64, ptr %4, align 8, !tbaa !31
  br label %6

6:                                                ; preds = %1, %3
  %7 = phi i64 [ %5, %3 ], [ 0, %1 ]
  ret i64 %7
}

; Function Attrs: nofree nounwind uwtable
define dso_local noundef nonnull ptr @bucle_string_arc_from_bytes(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #9 {
  %3 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %1)
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 16
  %5 = load ptr, ptr %4, align 8, !tbaa !24
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %5, ptr readonly align 1 %0, i64 %1, i1 false)
  %6 = load ptr, ptr %4, align 8, !tbaa !24
  %7 = getelementptr inbounds i8, ptr %6, i64 %1
  store i8 0, ptr %7, align 1, !tbaa !29
  store i64 %1, ptr %3, align 8, !tbaa !30
  ret ptr %3
}

; Function Attrs: nounwind uwtable
define dso_local void @bucle_string_arc_reserve(ptr noundef captures(address) %0, i64 noundef %1) local_unnamed_addr #13 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load i64, ptr %3, align 8, !tbaa !31
  %5 = icmp ugt i64 %1, %4
  br i1 %5, label %6, label %31

6:                                                ; preds = %2
  %7 = icmp ugt i64 %1, 9223372036854775791
  br i1 %7, label %8, label %9

8:                                                ; preds = %6
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str, i64 noundef %1) #31
  unreachable

9:                                                ; preds = %6
  %10 = and i64 %1, 9223372036854775792
  %11 = add nuw nsw i64 %10, 16
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %13 = load ptr, ptr %12, align 8, !tbaa !24
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %15 = icmp eq ptr %13, %14
  br i1 %15, label %16, label %24

16:                                               ; preds = %9
  %17 = tail call ptr @bucle_pool_malloc(i64 noundef range(i64 0, -15) %11) #32
  %18 = icmp eq ptr %17, null
  br i1 %18, label %19, label %20

19:                                               ; preds = %16
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #31
  unreachable

20:                                               ; preds = %16
  %21 = load ptr, ptr %12, align 8, !tbaa !24
  %22 = load i64, ptr %0, align 8, !tbaa !30
  %23 = add i64 %22, 1
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %17, ptr align 1 %21, i64 %23, i1 false)
  br label %28

24:                                               ; preds = %9
  %25 = tail call ptr @bucle_pool_realloc(ptr noundef %13, i64 noundef range(i64 0, -15) %11) #33
  %26 = icmp eq ptr %25, null
  br i1 %26, label %27, label %28

27:                                               ; preds = %24
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #31
  unreachable

28:                                               ; preds = %24, %20
  %29 = phi ptr [ %17, %20 ], [ %25, %24 ]
  store ptr %29, ptr %12, align 8, !tbaa !24
  %30 = or i64 %1, 15
  store i64 %30, ptr %3, align 8, !tbaa !31
  br label %31

31:                                               ; preds = %2, %28
  ret void
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umax.i64(i64, i64) #14

; Function Attrs: mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @realloc(ptr allocptr noundef captures(none), i64 noundef) local_unnamed_addr #15

; Function Attrs: nofree nounwind uwtable
define dso_local void @write_cstr(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #9 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %6, label %3

3:                                                ; preds = %1
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %5 = load ptr, ptr %4, align 8, !tbaa !24
  br label %6

6:                                                ; preds = %1, %3
  %7 = phi ptr [ %5, %3 ], [ @kPascalEmptyStringData, %1 ]
  %8 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.68, ptr noundef %7) #31
  ret void
}

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #16

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local i64 @pascal_round(double noundef %0) local_unnamed_addr #12 {
  %2 = tail call double @llvm.round.f64(double %0)
  %3 = fptosi double %2 to i64
  ret i64 %3
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local nonnull ptr @bucle_fixed_string_data(ptr noundef readnone captures(ret: address, provenance) %0) local_unnamed_addr #12 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 4
  ret ptr %2
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i64 0, 4294967296) i64 @bucle_fixed_string_length(ptr noundef readonly captures(none) %0) local_unnamed_addr #11 {
  %2 = load i32, ptr %0, align 4, !tbaa !15
  %3 = zext i32 %2 to i64
  ret i64 %3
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
  store i32 %10, ptr %0, align 4, !tbaa !15
  ret void
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define internal fastcc void @bucle_fixed_string_capacity_error(i64 noundef %0, i64 noundef %1) unnamed_addr #17 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.68, ptr noundef nonnull @.str.3) #31
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.rd.i64, i64 noundef %0) #31
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.68, ptr noundef nonnull @.str.4) #31
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.rd.i64, i64 noundef %1) #31
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #34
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
  %6 = load ptr, ptr %5, align 8, !tbaa !24
  %7 = load i64, ptr %0, align 8, !tbaa !30
  %8 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %7)
  %9 = getelementptr inbounds nuw i8, ptr %8, i64 16
  %10 = load ptr, ptr %9, align 8, !tbaa !24
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %10, ptr readonly align 1 %6, i64 %7, i1 false)
  %11 = load ptr, ptr %9, align 8, !tbaa !24
  %12 = getelementptr inbounds i8, ptr %11, i64 %7
  store i8 0, ptr %12, align 1, !tbaa !29
  store i64 %7, ptr %8, align 8, !tbaa !30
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
  tail call void %dtor.i(ptr nonnull %0) #31
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @bucle_pool_free(ptr %hdr.i)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %skip_dtor.i, %do_release.i, %1, %bucle_arc_refcount.exit
  %18 = phi ptr [ null, %1 ], [ %0, %bucle_arc_refcount.exit ], [ %8, %do_release.i ], [ %8, %skip_dtor.i ]
  ret ptr %18
}

; Function Attrs: nofree nounwind uwtable
define dso_local range(i64 0, 256) i64 @bucle_string_view_index(ptr noundef readonly captures(none) %0, i64 noundef %1, i64 noundef %2, i64 noundef %3) local_unnamed_addr #9 {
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
  %12 = load i8, ptr %11, align 1, !tbaa !29
  %13 = zext i8 %12 to i64
  ret i64 %13
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define internal fastcc void @string_index_error(i64 noundef %0, i64 noundef %1) unnamed_addr #17 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.68, ptr noundef nonnull @.str.6) #31
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.rd.i64, i64 noundef %0) #31
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.68, ptr noundef nonnull @.str.7) #31
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.rd.i64, i64 noundef %1) #31
  %putchar = tail call i32 @putchar(i32 10)
  tail call void @exit(i32 noundef 1) #34
  unreachable
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @bucle_string_view_set_index(ptr noundef writeonly captures(none) %0, i64 noundef %1, i64 noundef %2, i64 noundef %3, i64 noundef %4) local_unnamed_addr #9 {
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
  store i8 %12, ptr %13, align 1, !tbaa !29
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @bucle_fixed_string_print(ptr noundef %0) local_unnamed_addr #9 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 4
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.68, ptr noundef nonnull %2) #31
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #21

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #21

; Function Attrs: nofree nounwind uwtable
define dso_local noundef i64 @bucle_range_check(i64 noundef returned %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #9 {
  %4 = icmp slt i64 %0, %1
  %5 = icmp sgt i64 %0, %2
  %6 = or i1 %4, %5
  br i1 %6, label %7, label %8

7:                                                ; preds = %3
  tail call fastcc void @range_check_error(i64 noundef %0, i64 noundef %1, i64 noundef %2)
  unreachable

8:                                                ; preds = %3
  ret i64 %0
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define internal fastcc void @range_check_error(i64 noundef %0, i64 noundef %1, i64 noundef %2) unnamed_addr #17 {
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.68, ptr noundef nonnull @.str.10.42) #31
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.rd.i64, i64 noundef %0) #31
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.68, ptr noundef nonnull @.str.6.38) #31
  %7 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.rd.i64, i64 noundef %1) #31
  %8 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.68, ptr noundef nonnull @.str.7.39) #31
  %9 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.rd.i64, i64 noundef %2) #31
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.77)
  tail call void @exit(i32 noundef 1) #34
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #17 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.68, ptr noundef nonnull @.str.46) #31
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.68, ptr noundef %0) #31
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.78)
  tail call void @exit(i32 noundef 1) #34
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #17 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.68, ptr noundef nonnull @.str.2.66) #31
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.68, ptr noundef %0) #31
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.68, ptr noundef nonnull @.str.3.49) #31
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.rd.i64, i64 noundef %1) #31
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.79)
  tail call void @exit(i32 noundef 1) #34
  unreachable
}

; Function Attrs: nofree nounwind uwtable
define dso_local range(i64 0, 256) i64 @bucle_read_char() local_unnamed_addr #9 {
  %1 = alloca i8, align 1
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #31
  store i8 0, ptr %1, align 1, !tbaa !29
  %2 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @.str.57, ptr noundef nonnull %1)
  %3 = load i8, ptr %1, align 1, !tbaa !29
  %4 = zext i8 %3 to i64
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #31
  ret i64 %4
}

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @scanf(ptr noundef readonly captures(none), ...) local_unnamed_addr #16

; Function Attrs: nofree nounwind uwtable
define dso_local void @bucle_read_skip_line() local_unnamed_addr #9 {
  %1 = tail call i32 (ptr, ...) @scanf(ptr noundef nonnull @.str.1.58)
  %2 = tail call i32 (ptr, ...) @scanf(ptr noundef nonnull @.fmt.skip.nl)
  ret void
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
  %10 = load ptr, ptr %9, align 8, !tbaa !32
  %11 = icmp eq ptr %10, null
  br i1 %11, label %25, label %12

12:                                               ; preds = %3
  %13 = getelementptr inbounds nuw i8, ptr %10, i64 16
  %14 = load ptr, ptr %13, align 8, !tbaa !34
  %15 = icmp eq ptr %14, null
  br i1 %15, label %16, label %71

16:                                               ; preds = %12
  %17 = getelementptr inbounds nuw i8, ptr %10, i64 32
  %18 = load ptr, ptr %17, align 8, !tbaa !37
  %19 = getelementptr inbounds nuw i8, ptr %10, i64 24
  %20 = load ptr, ptr %19, align 8, !tbaa !38
  %21 = ptrtoint ptr %18 to i64
  %22 = ptrtoint ptr %20 to i64
  %23 = sub i64 %21, %22
  %24 = icmp ult i64 %23, %8
  br i1 %24, label %25, label %76

25:                                               ; preds = %16, %3
  %26 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %6
  %27 = load ptr, ptr %26, align 8, !tbaa !32
  %28 = icmp eq ptr %27, null
  br i1 %28, label %44, label %29

29:                                               ; preds = %25
  %30 = getelementptr inbounds nuw i8, ptr %27, i64 8
  %31 = load ptr, ptr %30, align 8, !tbaa !39
  %32 = icmp eq ptr %31, null
  %33 = load ptr, ptr %27, align 8, !tbaa !40
  br i1 %32, label %35, label %34

34:                                               ; preds = %29
  store ptr %33, ptr %31, align 8, !tbaa !40
  br label %40

35:                                               ; preds = %29
  %36 = getelementptr inbounds nuw i8, ptr %27, i64 44
  %37 = load i32, ptr %36, align 4, !tbaa !41
  %38 = zext i32 %37 to i64
  %39 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %38
  store ptr %33, ptr %39, align 8, !tbaa !32
  br label %40

40:                                               ; preds = %35, %34
  %41 = icmp eq ptr %33, null
  br i1 %41, label %66, label %42

42:                                               ; preds = %40
  %43 = getelementptr inbounds nuw i8, ptr %33, i64 8
  store ptr %31, ptr %43, align 8, !tbaa !39
  br label %66

44:                                               ; preds = %25
  %45 = load ptr, ptr @pool_empty_pages, align 8, !tbaa !32
  %46 = icmp eq ptr %45, null
  br i1 %46, label %51, label %47

47:                                               ; preds = %44
  %48 = load ptr, ptr %45, align 8, !tbaa !40
  store ptr %48, ptr @pool_empty_pages, align 8, !tbaa !32
  %49 = load i32, ptr @pool_empty_count, align 4, !tbaa !15
  %50 = add i32 %49, -1
  store i32 %50, ptr @pool_empty_count, align 4, !tbaa !15
  br label %57

51:                                               ; preds = %44
  %52 = tail call dereferenceable_or_null(65536) ptr @malloc(i64 noundef 65536) #32
  %53 = icmp eq ptr %52, null
  br i1 %53, label %98, label %54

54:                                               ; preds = %51
  %55 = getelementptr inbounds nuw i8, ptr %52, i64 65536
  %56 = getelementptr inbounds nuw i8, ptr %52, i64 32
  store ptr %55, ptr %56, align 8, !tbaa !37
  br label %57

57:                                               ; preds = %47, %54
  %58 = phi ptr [ %45, %47 ], [ %52, %54 ]
  %59 = getelementptr inbounds nuw i8, ptr %58, i64 48
  store i32 0, ptr %59, align 8, !tbaa !42
  %60 = trunc nuw nsw i64 %6 to i32
  %61 = getelementptr inbounds nuw i8, ptr %58, i64 44
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %58, i8 0, i64 16, i1 false)
  store i32 %60, ptr %61, align 4, !tbaa !41
  %62 = getelementptr inbounds nuw i8, ptr %58, i64 16
  store ptr null, ptr %62, align 8, !tbaa !34
  %63 = getelementptr inbounds nuw i8, ptr %58, i64 64
  %64 = getelementptr inbounds nuw i8, ptr %58, i64 24
  store ptr %63, ptr %64, align 8, !tbaa !38
  %65 = getelementptr inbounds nuw i8, ptr %58, i64 40
  store i32 0, ptr %65, align 8, !tbaa !43
  store ptr %58, ptr %9, align 8, !tbaa !32
  br label %76

66:                                               ; preds = %42, %40
  %67 = getelementptr inbounds nuw i8, ptr %27, i64 48
  store i32 0, ptr %67, align 8, !tbaa !42
  %68 = getelementptr inbounds nuw i8, ptr %27, i64 16
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %27, i8 0, i64 16, i1 false)
  %69 = load ptr, ptr %68, align 8, !tbaa !34
  store ptr %27, ptr %9, align 8, !tbaa !32
  %70 = icmp eq ptr %69, null
  br i1 %70, label %._crit_edge, label %71

._crit_edge:                                      ; preds = %66
  %.phi.trans.insert = getelementptr inbounds nuw i8, ptr %27, i64 24
  %.pre = load ptr, ptr %.phi.trans.insert, align 8, !tbaa !38
  br label %76

71:                                               ; preds = %12, %66
  %72 = phi ptr [ %27, %66 ], [ %10, %12 ]
  %73 = phi ptr [ %69, %66 ], [ %14, %12 ]
  %74 = getelementptr inbounds nuw i8, ptr %72, i64 16
  %75 = load ptr, ptr %73, align 8, !tbaa !44
  store ptr %75, ptr %74, align 8, !tbaa !34
  br label %81

76:                                               ; preds = %._crit_edge, %16, %57
  %77 = phi ptr [ %63, %57 ], [ %.pre, %._crit_edge ], [ %20, %16 ]
  %78 = phi ptr [ %58, %57 ], [ %27, %._crit_edge ], [ %10, %16 ]
  %79 = getelementptr inbounds nuw i8, ptr %78, i64 24
  %80 = getelementptr inbounds nuw i8, ptr %77, i64 %8
  store ptr %80, ptr %79, align 8, !tbaa !38
  br label %81

81:                                               ; preds = %76, %71
  %82 = phi ptr [ %72, %71 ], [ %78, %76 ]
  %83 = phi ptr [ %73, %71 ], [ %77, %76 ]
  %84 = getelementptr inbounds nuw i8, ptr %82, i64 40
  %85 = load i32, ptr %84, align 8, !tbaa !43
  %86 = add i32 %85, 1
  store i32 %86, ptr %84, align 8, !tbaa !43
  store ptr %82, ptr %83, align 8, !tbaa !46
  br label %94

87:                                               ; preds = %1
  %88 = icmp ugt i64 %0, -17
  br i1 %88, label %98, label %89

89:                                               ; preds = %87
  %90 = add nuw i64 %0, 16
  %91 = tail call ptr @malloc(i64 noundef range(i64 273, 0) %90) #32
  %92 = icmp eq ptr %91, null
  br i1 %92, label %98, label %93

93:                                               ; preds = %89
  store ptr null, ptr %91, align 8, !tbaa !46
  br label %94

94:                                               ; preds = %81, %93
  %95 = phi ptr [ %91, %93 ], [ %83, %81 ]
  %96 = getelementptr inbounds nuw i8, ptr %95, i64 8
  store i64 5498700876338124098, ptr %96, align 8, !tbaa !48
  %97 = getelementptr inbounds nuw i8, ptr %95, i64 16
  br label %98

98:                                               ; preds = %94, %51, %89, %87
  %99 = phi ptr [ null, %87 ], [ null, %89 ], [ null, %51 ], [ %97, %94 ]
  ret ptr %99
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #23

; Function Attrs: nounwind allockind("free") uwtable
define dso_local void @bucle_pool_free(ptr allocptr noundef %0) local_unnamed_addr #24 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %64, label %3

3:                                                ; preds = %1
  %4 = getelementptr inbounds i8, ptr %0, i64 -8
  %5 = load i64, ptr %4, align 8, !tbaa !48
  %6 = icmp eq i64 %5, 5498700876338124098
  br i1 %6, label %8, label %7, !prof !49

7:                                                ; preds = %3
  tail call fastcc void @pool_foreign_block(ptr noundef nonnull @.str.64) #35
  unreachable

8:                                                ; preds = %3
  %9 = getelementptr inbounds i8, ptr %0, i64 -16
  %10 = load ptr, ptr %9, align 8, !tbaa !46
  %11 = icmp eq ptr %10, null
  br i1 %11, label %12, label %13

12:                                               ; preds = %8
  tail call void @free(ptr noundef nonnull %9)
  br label %64

13:                                               ; preds = %8
  %14 = getelementptr inbounds nuw i8, ptr %10, i64 16
  %15 = load ptr, ptr %14, align 8, !tbaa !34
  store ptr %15, ptr %9, align 8, !tbaa !44
  store ptr %9, ptr %14, align 8, !tbaa !34
  %16 = getelementptr inbounds nuw i8, ptr %10, i64 40
  %17 = load i32, ptr %16, align 8, !tbaa !43
  %18 = add i32 %17, -1
  store i32 %18, ptr %16, align 8, !tbaa !43
  %19 = getelementptr inbounds nuw i8, ptr %10, i64 44
  %20 = load i32, ptr %19, align 4, !tbaa !41
  %21 = zext i32 %20 to i64
  %22 = getelementptr inbounds nuw ptr, ptr @pool_current_page, i64 %21
  %23 = load ptr, ptr %22, align 8, !tbaa !32
  %24 = icmp eq ptr %10, %23
  %25 = icmp eq i32 %18, 0
  br i1 %24, label %26, label %30

26:                                               ; preds = %13
  br i1 %25, label %27, label %64

27:                                               ; preds = %26
  store ptr null, ptr %14, align 8, !tbaa !34
  %28 = getelementptr inbounds nuw i8, ptr %10, i64 64
  %29 = getelementptr inbounds nuw i8, ptr %10, i64 24
  store ptr %28, ptr %29, align 8, !tbaa !38
  store i32 0, ptr %16, align 8, !tbaa !43
  br label %64

30:                                               ; preds = %13
  %31 = getelementptr inbounds nuw i8, ptr %10, i64 48
  %32 = load i32, ptr %31, align 8, !tbaa !42
  %33 = icmp eq i32 %32, 0
  br i1 %25, label %34, label %55

34:                                               ; preds = %30
  br i1 %33, label %48, label %35

35:                                               ; preds = %34
  %36 = getelementptr inbounds nuw i8, ptr %10, i64 8
  %37 = load ptr, ptr %36, align 8, !tbaa !39
  %38 = icmp eq ptr %37, null
  %39 = load ptr, ptr %10, align 8, !tbaa !40
  br i1 %38, label %41, label %40

40:                                               ; preds = %35
  store ptr %39, ptr %37, align 8, !tbaa !40
  br label %43

41:                                               ; preds = %35
  %42 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %21
  store ptr %39, ptr %42, align 8, !tbaa !32
  br label %43

43:                                               ; preds = %41, %40
  %44 = icmp eq ptr %39, null
  br i1 %44, label %47, label %45

45:                                               ; preds = %43
  %46 = getelementptr inbounds nuw i8, ptr %39, i64 8
  store ptr %37, ptr %46, align 8, !tbaa !39
  br label %47

47:                                               ; preds = %43, %45
  store i32 0, ptr %31, align 8, !tbaa !42
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %10, i8 0, i64 16, i1 false)
  br label %48

48:                                               ; preds = %47, %34
  %49 = load i32, ptr @pool_empty_count, align 4, !tbaa !15
  %50 = icmp ugt i32 %49, 15
  br i1 %50, label %51, label %52

51:                                               ; preds = %48
  tail call void @free(ptr noundef nonnull %10)
  br label %64

52:                                               ; preds = %48
  %53 = load ptr, ptr @pool_empty_pages, align 8, !tbaa !32
  store ptr %53, ptr %10, align 8, !tbaa !40
  store ptr %10, ptr @pool_empty_pages, align 8, !tbaa !32
  %54 = add nuw nsw i32 %49, 1
  store i32 %54, ptr @pool_empty_count, align 4, !tbaa !15
  br label %64

55:                                               ; preds = %30
  br i1 %33, label %56, label %64

56:                                               ; preds = %55
  %57 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %21
  %58 = load ptr, ptr %57, align 8, !tbaa !32
  %59 = getelementptr inbounds nuw i8, ptr %10, i64 8
  store ptr null, ptr %59, align 8, !tbaa !39
  store ptr %58, ptr %10, align 8, !tbaa !40
  %60 = icmp eq ptr %58, null
  br i1 %60, label %63, label %61

61:                                               ; preds = %56
  %62 = getelementptr inbounds nuw i8, ptr %58, i64 8
  store ptr %10, ptr %62, align 8, !tbaa !39
  br label %63

63:                                               ; preds = %56, %61
  store ptr %10, ptr %57, align 8, !tbaa !32
  store i32 1, ptr %31, align 8, !tbaa !42
  br label %64

64:                                               ; preds = %12, %55, %63, %26, %27, %52, %51, %1
  ret void
}

; Function Attrs: cold nofree noinline noreturn nounwind optsize uwtable
define internal fastcc void @pool_foreign_block(ptr noundef %0) unnamed_addr #25 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.68, ptr noundef nonnull @.str.2.66) #31
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.68, ptr noundef %0) #31
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.80)
  tail call void @exit(i32 noundef 1) #34
  unreachable
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias ptr @bucle_pool_calloc(i64 noundef %0, i64 noundef %1) local_unnamed_addr #26 {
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
  %18 = tail call ptr @calloc(i64 noundef 1, i64 noundef range(i64 273, 0) %17) #36
  %19 = icmp eq ptr %18, null
  br i1 %19, label %23, label %20

20:                                               ; preds = %16
  %21 = getelementptr inbounds nuw i8, ptr %18, i64 8
  store i64 5498700876338124098, ptr %21, align 8, !tbaa !48
  %22 = getelementptr inbounds nuw i8, ptr %18, i64 16
  br label %23

23:                                               ; preds = %13, %10, %14, %16, %20, %4
  %24 = phi ptr [ null, %4 ], [ null, %14 ], [ null, %10 ], [ %11, %13 ], [ %22, %20 ], [ null, %16 ]
  ret ptr %24
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare { i64, i1 } @llvm.umul.with.overflow.i64(i64, i64) #14

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @calloc(i64 noundef, i64 noundef) local_unnamed_addr #27

; Function Attrs: nounwind allockind("realloc") allocsize(1) uwtable
define dso_local noalias ptr @bucle_pool_realloc(ptr allocptr noundef %0, i64 noundef %1) local_unnamed_addr #28 {
  %3 = icmp eq ptr %0, null
  br i1 %3, label %4, label %6

4:                                                ; preds = %2
  %5 = tail call ptr @bucle_pool_malloc(i64 noundef %1)
  br label %36

6:                                                ; preds = %2
  %7 = getelementptr inbounds i8, ptr %0, i64 -8
  %8 = load i64, ptr %7, align 8, !tbaa !48
  %9 = icmp eq i64 %8, 5498700876338124098
  br i1 %9, label %11, label %10, !prof !49

10:                                               ; preds = %6
  tail call fastcc void @pool_foreign_block(ptr noundef nonnull @.str.1.65) #35
  unreachable

11:                                               ; preds = %6
  %12 = getelementptr inbounds i8, ptr %0, i64 -16
  %13 = icmp eq i64 %1, 0
  br i1 %13, label %14, label %15

14:                                               ; preds = %11
  tail call void @bucle_pool_free(ptr noundef nonnull %0)
  br label %36

15:                                               ; preds = %11
  %16 = load ptr, ptr %12, align 8, !tbaa !46
  %17 = icmp eq ptr %16, null
  br i1 %17, label %18, label %26

18:                                               ; preds = %15
  %19 = icmp ugt i64 %1, -17
  br i1 %19, label %36, label %20

20:                                               ; preds = %18
  %21 = add nuw i64 %1, 16
  %22 = tail call ptr @realloc(ptr noundef nonnull %12, i64 noundef range(i64 17, 0) %21) #33
  %23 = icmp eq ptr %22, null
  %24 = getelementptr inbounds nuw i8, ptr %22, i64 16
  %25 = select i1 %23, ptr null, ptr %24
  br label %36

26:                                               ; preds = %15
  %27 = getelementptr inbounds nuw i8, ptr %16, i64 44
  %28 = load i32, ptr %27, align 4, !tbaa !41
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
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #29

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.round.f64(double) #30

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #29

attributes #0 = { uwtable }
attributes #1 = { nofree nounwind uwtable }
attributes #2 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: read) }
attributes #3 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" }
attributes #4 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable }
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
attributes #16 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #17 = { cold nofree noreturn nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #18 = { nofree noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #19 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #20 = { nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #21 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #22 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(readwrite, target_mem0: none, target_mem1: none) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #23 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #24 = { nounwind allockind("free") uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #25 = { cold nofree noinline noreturn nounwind optsize uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #26 = { mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(readwrite, target_mem0: none, target_mem1: none) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #27 = { mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #28 = { nounwind allockind("realloc") allocsize(1) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #29 = { nofree nounwind }
attributes #30 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #31 = { nounwind }
attributes #32 = { allocsize(0) }
attributes #33 = { allocsize(1) }
attributes #34 = { cold noreturn nounwind }
attributes #35 = { cold noreturn }
attributes #36 = { allocsize(0,1) }

!llvm.dbg.cu = !{!0, !2, !4, !6, !8, !10, !12}
!llvm.ident = !{!14}
!llvm.errno.tbaa = !{!15}
!llvm.module.flags = !{!19, !20, !21, !22, !23}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "languages/pascalli/runtime\\pascalli_string_rt.c", directory: ".")
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "languages/pascalli/runtime\\pascalli_math_rt.c", directory: ".")
!4 = distinct !DICompileUnit(language: DW_LANG_C11, file: !5, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!5 = !DIFile(filename: "src/compiler/backend/runtime/fragments\\bucle_string_rt.c", directory: ".")
!6 = distinct !DICompileUnit(language: DW_LANG_C11, file: !7, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!7 = !DIFile(filename: "src/compiler/backend/runtime/fragments\\bucle_arith_rt.c", directory: ".")
!8 = distinct !DICompileUnit(language: DW_LANG_C11, file: !9, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!9 = !DIFile(filename: "src/compiler/backend/runtime/fragments\\bucle_oom_rt.c", directory: ".")
!10 = distinct !DICompileUnit(language: DW_LANG_C11, file: !11, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!11 = !DIFile(filename: "src/compiler/backend/runtime/fragments\\bucle_console_rt.c", directory: ".")
!12 = distinct !DICompileUnit(language: DW_LANG_C11, file: !13, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!13 = !DIFile(filename: "src/compiler/backend/runtime/fragments\\bucle_pool_rt.c", directory: ".")
!14 = !{!"clang version 22.1.8"}
!15 = !{!16, !16, i64 0}
!16 = !{!"int", !17, i64 0}
!17 = !{!"omnipotent char", !18, i64 0}
!18 = !{!"Simple C/C++ TBAA"}
!19 = !{i32 2, !"Debug Info Version", i32 3}
!20 = !{i32 1, !"wchar_size", i32 2}
!21 = !{i32 8, !"PIC Level", i32 2}
!22 = !{i32 7, !"uwtable", i32 2}
!23 = !{i32 1, !"MaxTLSAlign", i32 65536}
!24 = !{!25, !27, i64 16}
!25 = !{!"BucleString", !26, i64 0, !26, i64 8, !27, i64 16}
!26 = !{!"long long", !17, i64 0}
!27 = !{!"p1 omnipotent char", !28, i64 0}
!28 = !{!"any pointer", !17, i64 0}
!29 = !{!17, !17, i64 0}
!30 = !{!25, !26, i64 0}
!31 = !{!25, !26, i64 8}
!32 = !{!33, !33, i64 0}
!33 = !{!"p1 _ZTS8PoolPage", !28, i64 0}
!34 = !{!35, !36, i64 16}
!35 = !{!"PoolPage", !33, i64 0, !33, i64 8, !36, i64 16, !27, i64 24, !27, i64 32, !16, i64 40, !16, i64 44, !16, i64 48}
!36 = !{!"p1 _ZTS8PoolFree", !28, i64 0}
!37 = !{!35, !27, i64 32}
!38 = !{!35, !27, i64 24}
!39 = !{!35, !33, i64 8}
!40 = !{!35, !33, i64 0}
!41 = !{!35, !16, i64 44}
!42 = !{!35, !16, i64 48}
!43 = !{!35, !16, i64 40}
!44 = !{!45, !36, i64 0}
!45 = !{!"PoolFree", !36, i64 0}
!46 = !{!47, !33, i64 0}
!47 = !{!"PoolHeader", !33, i64 0, !26, i64 8}
!48 = !{!47, !26, i64 8}
!49 = !{!"branch_weights", !"expected", i32 2000, i32 1}
