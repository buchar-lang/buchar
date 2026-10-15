; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@__bucle.src.5.total = local_unnamed_addr global double 0.000000e+00
@__bucle.src.5.count = local_unnamed_addr global i64 0
@__bucle.src.3.out = local_unnamed_addr global double 0.000000e+00
@__bucle.src.5.steps = local_unnamed_addr global i64 0
@__bucle.src.4.word = local_unnamed_addr global ptr null
@__bucle.src.3.two = local_unnamed_addr global { i64, i64 } zeroinitializer
@__bucle.src.3.vec = local_unnamed_addr global ptr null
@__bucle.src.3.tag = local_unnamed_addr global ptr null
@.str.lit.187 = private unnamed_addr constant [4 x i8] c"old\00", align 1
@.str.lit.112 = private unnamed_addr constant [4 x i8] c"new\00", align 1
@.str.1.41 = private unnamed_addr constant [3 x i8] c"%g\00", align 1
@.str.2.42 = private unnamed_addr constant [4 x i8] c"%+g\00", align 1
@kBucharStringTypeId = internal unnamed_addr global i32 0, align 4
@kBucharStringDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str.46, i64 24, ptr @buchar_string_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str.46 = private unnamed_addr constant [7 x i8] c"string\00", align 1
@kBucharDynArrayTypeId = internal unnamed_addr global i32 0, align 4
@kBucharDynArrayDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str.77, i64 40, ptr @buchar_dynarray_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str.77 = private unnamed_addr constant [9 x i8] c"dynarray\00", align 1
@.str.2.79 = private unnamed_addr constant [16 x i8] c"dynarray index \00", align 1
@.str.3.80 = private unnamed_addr constant [19 x i8] c" out of range [0, \00", align 1
@.str.5.82 = private unnamed_addr constant [15 x i8] c"dynarray.clone\00", align 1
@.str.111 = private unnamed_addr constant [14 x i8] c"string.concat\00", align 1
@.str.122 = private unnamed_addr constant [34 x i8] c"runtime error: out of memory in '\00", align 1
@.str.2.124 = private unnamed_addr constant [17 x i8] c"runtime error: '\00", align 1
@.str.3.125 = private unnamed_addr constant [15 x i8] c"' cannot hold \00", align 1
@.str.5.127 = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@.str.6.128 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat
@.bucle_arc_site = private unnamed_addr constant [18 x i8] c"ARC type registry\00", align 1
@str = private unnamed_addr constant [2 x i8] c")\00", align 1
@str.144 = private unnamed_addr constant [2 x i8] c"'\00", align 1
@str.145 = private unnamed_addr constant [10 x i8] c" elements\00", align 1

; Function Attrs: uwtable
define noundef i64 @main() local_unnamed_addr #0 {
entry:
  %0 = alloca i64, align 8
  store ptr null, ptr @__bucle.src.4.word, align 8
  store ptr null, ptr @__bucle.src.3.vec, align 8
  %1 = alloca i64, align 8
  store ptr null, ptr @__bucle.src.3.tag, align 8
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef 1.750000e+00) #27
  %putchar.i = tail call i32 @putchar(i32 10)
  store i64 3, ptr @__bucle.src.5.count, align 8
  store double 4.000000e+00, ptr @__bucle.src.5.total, align 8
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef 5.000000e-01) #27
  %putchar.i59 = tail call i32 @putchar(i32 10)
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef 3.000000e+00) #27
  %putchar.i60 = tail call i32 @putchar(i32 10)
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef 1.000000e+00) #27
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef 0.000000e+00) #27
  %putchar.i61 = tail call i32 @putchar(i32 105)
  %putchar.i62 = tail call i32 @putchar(i32 32)
  %7 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.128, i64 noundef 2) #27
  %putchar.i63 = tail call i32 @putchar(i32 10)
  store i64 2, ptr @__bucle.src.5.steps, align 8
  store double 4.500000e+00, ptr @__bucle.src.3.out, align 8
  %8 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef 4.500000e+00) #27
  %putchar.i64 = tail call i32 @putchar(i32 32)
  %9 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.128, i64 noundef 2) #27
  %putchar.i65 = tail call i32 @putchar(i32 10)
  %10 = tail call fastcc ptr @buchar_string_alloc(i64 noundef 3)
  %11 = getelementptr inbounds nuw i8, ptr %10, i64 16
  %12 = load ptr, ptr %11, align 8, !tbaa !24
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(3) %12, ptr noundef nonnull align 1 dereferenceable(3) @.str.lit.187, i64 3, i1 false)
  %13 = load ptr, ptr %11, align 8, !tbaa !24
  %14 = getelementptr inbounds nuw i8, ptr %13, i64 3
  store i8 0, ptr %14, align 1, !tbaa !29
  store i64 3, ptr %10, align 8, !tbaa !30
  store ptr %10, ptr @__bucle.src.4.word, align 8
  store i64 1, ptr @__bucle.src.3.two, align 8
  store i64 2, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.3.two, i64 8), align 8
  store i64 2, ptr %1, align 8
  %15 = call noundef nonnull align 8 dereferenceable(48) ptr @buchar_dynarray_new_shaped(i64 1, i64 8, ptr nonnull %1)
  %16 = load ptr, ptr %15, align 8, !tbaa !31
  %17 = getelementptr inbounds nuw i8, ptr %15, i64 24
  store i64 3, ptr %16, align 4
  %18 = load ptr, ptr %15, align 8, !tbaa !31
  %19 = load i64, ptr %17, align 8, !tbaa !32
  %20 = getelementptr inbounds i8, ptr %18, i64 %19
  store i64 4, ptr %20, align 4
  store ptr %15, ptr @__bucle.src.3.vec, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %0)
  %21 = tail call fastcc ptr @buchar_string_alloc(i64 noundef 3)
  %22 = getelementptr inbounds nuw i8, ptr %21, i64 16
  %23 = load ptr, ptr %22, align 8, !tbaa !24
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(3) %23, ptr noundef nonnull align 1 dereferenceable(3) @.str.lit.112, i64 3, i1 false)
  %24 = load ptr, ptr %22, align 8, !tbaa !24
  %25 = getelementptr inbounds nuw i8, ptr %24, i64 3
  store i8 0, ptr %25, align 1, !tbaa !29
  store i64 3, ptr %21, align 8, !tbaa !30
  %26 = load ptr, ptr @__bucle.src.4.word, align 8
  %27 = load ptr, ptr %22, align 8, !tbaa !24
  %28 = getelementptr inbounds nuw i8, ptr %26, i64 16
  %29 = load ptr, ptr %28, align 8, !tbaa !24
  %30 = load i64, ptr %26, align 8, !tbaa !30
  %31 = add i64 %30, 3
  %32 = add i64 %30, 4
  %33 = icmp slt i64 %32, 0
  br i1 %33, label %34, label %35

34:                                               ; preds = %entry
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.111, i64 noundef %32) #27
  unreachable

35:                                               ; preds = %entry
  %36 = tail call i64 @llvm.umax.i64(i64 %32, i64 1)
  %37 = tail call ptr @malloc(i64 noundef %36) #28
  %38 = icmp eq ptr %37, null
  br i1 %38, label %39, label %bucle_string_view_concat.exit.i

39:                                               ; preds = %35
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.111) #27
  unreachable

bucle_string_view_concat.exit.i:                  ; preds = %35
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(3) %37, ptr noundef nonnull readonly align 1 dereferenceable(3) %27, i64 3, i1 false)
  %40 = getelementptr inbounds nuw i8, ptr %37, i64 3
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %40, ptr readonly align 1 %29, i64 %30, i1 false)
  %41 = getelementptr inbounds i8, ptr %37, i64 %31
  store i8 0, ptr %41, align 1, !tbaa !29
  %42 = tail call fastcc ptr @buchar_string_alloc(i64 noundef %31)
  %43 = getelementptr inbounds nuw i8, ptr %42, i64 16
  %44 = load ptr, ptr %43, align 8, !tbaa !24
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %44, ptr nonnull readonly align 1 %37, i64 %31, i1 false)
  %45 = load ptr, ptr %43, align 8, !tbaa !24
  %46 = getelementptr inbounds i8, ptr %45, i64 %31
  store i8 0, ptr %46, align 1, !tbaa !29
  store i64 %31, ptr %42, align 8, !tbaa !30
  tail call void @free(ptr noundef nonnull %37)
  store i64 2, ptr %0, align 8
  %47 = call ptr @buchar_dynarray_new_shaped(i64 1, i64 8, ptr nonnull %0)
  %48 = load ptr, ptr %47, align 8, !tbaa !31
  %49 = getelementptr inbounds nuw i8, ptr %47, i64 24
  store i64 7, ptr %48, align 4
  %50 = load ptr, ptr %47, align 8, !tbaa !31
  %51 = load i64, ptr %49, align 8, !tbaa !32
  %52 = getelementptr inbounds i8, ptr %50, i64 %51
  store i64 8, ptr %52, align 4
  %53 = load ptr, ptr @__bucle.src.4.word, align 8
  %54 = icmp eq ptr %53, null
  br i1 %54, label %bucle_arc_release.exit.i, label %do_release.i.i

do_release.i.i:                                   ; preds = %bucle_string_view_concat.exit.i
  %hdr.i.i = getelementptr i8, ptr %53, i64 -16
  %rc.i.i = load i64, ptr %hdr.i.i, align 4
  %rc1.i.i = add i64 %rc.i.i, -1
  store i64 %rc1.i.i, ptr %hdr.i.i, align 4
  %55 = icmp eq i64 %rc1.i.i, 0
  br i1 %55, label %do_free.i.i, label %bucle_arc_release.exit.i

do_free.i.i:                                      ; preds = %do_release.i.i
  %tidp.i.i = getelementptr i8, ptr %53, i64 -8
  %tid.i.i = load i32, ptr %tidp.i.i, align 4
  %56 = add i32 %tid.i.i, -1
  %57 = icmp ult i32 %56, 63
  br i1 %57, label %lookup_desc.i.i, label %skip_dtor.i.i

lookup_desc.i.i:                                  ; preds = %do_free.i.i
  %idx.i.i = zext nneg i32 %tid.i.i to i64
  %slot.i.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i
  %desc.i.i = load ptr, ptr %slot.i.i, align 8
  %58 = icmp eq ptr %desc.i.i, null
  br i1 %58, label %skip_dtor.i.i, label %read_dtor.i.i

read_dtor.i.i:                                    ; preds = %lookup_desc.i.i
  %dtorp.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i, i64 16
  %dtor.i.i = load ptr, ptr %dtorp.i.i, align 8
  %59 = icmp eq ptr %dtor.i.i, null
  br i1 %59, label %skip_dtor.i.i, label %call_dtor.i.i

call_dtor.i.i:                                    ; preds = %read_dtor.i.i
  tail call void %dtor.i.i(ptr nonnull %53)
  br label %skip_dtor.i.i

skip_dtor.i.i:                                    ; preds = %call_dtor.i.i, %read_dtor.i.i, %lookup_desc.i.i, %do_free.i.i
  tail call void @free(ptr %hdr.i.i)
  br label %bucle_arc_release.exit.i

bucle_arc_release.exit.i:                         ; preds = %skip_dtor.i.i, %do_release.i.i, %bucle_string_view_concat.exit.i
  store ptr %42, ptr @__bucle.src.4.word, align 8
  store i64 5, ptr @__bucle.src.3.two, align 8
  store i64 6, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.3.two, i64 8), align 8
  %60 = load ptr, ptr @__bucle.src.3.vec, align 8
  %61 = icmp eq ptr %60, null
  br i1 %61, label %bucle_arc_release.exit27.i, label %do_release.i11.i

do_release.i11.i:                                 ; preds = %bucle_arc_release.exit.i
  %hdr.i12.i = getelementptr i8, ptr %60, i64 -16
  %rc.i13.i = load i64, ptr %hdr.i12.i, align 4
  %rc1.i14.i = add i64 %rc.i13.i, -1
  store i64 %rc1.i14.i, ptr %hdr.i12.i, align 4
  %62 = icmp eq i64 %rc1.i14.i, 0
  br i1 %62, label %do_free.i15.i, label %bucle_arc_release.exit27.i

do_free.i15.i:                                    ; preds = %do_release.i11.i
  %tidp.i16.i = getelementptr i8, ptr %60, i64 -8
  %tid.i17.i = load i32, ptr %tidp.i16.i, align 4
  %63 = add i32 %tid.i17.i, -1
  %64 = icmp ult i32 %63, 63
  br i1 %64, label %lookup_desc.i19.i, label %skip_dtor.i18.i

lookup_desc.i19.i:                                ; preds = %do_free.i15.i
  %idx.i20.i = zext nneg i32 %tid.i17.i to i64
  %slot.i21.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i20.i
  %desc.i22.i = load ptr, ptr %slot.i21.i, align 8
  %65 = icmp eq ptr %desc.i22.i, null
  br i1 %65, label %skip_dtor.i18.i, label %read_dtor.i23.i

read_dtor.i23.i:                                  ; preds = %lookup_desc.i19.i
  %dtorp.i24.i = getelementptr inbounds nuw i8, ptr %desc.i22.i, i64 16
  %dtor.i25.i = load ptr, ptr %dtorp.i24.i, align 8
  %66 = icmp eq ptr %dtor.i25.i, null
  br i1 %66, label %skip_dtor.i18.i, label %call_dtor.i26.i

call_dtor.i26.i:                                  ; preds = %read_dtor.i23.i
  tail call void %dtor.i25.i(ptr nonnull %60)
  br label %skip_dtor.i18.i

skip_dtor.i18.i:                                  ; preds = %call_dtor.i26.i, %read_dtor.i23.i, %lookup_desc.i19.i, %do_free.i15.i
  tail call void @free(ptr %hdr.i12.i)
  br label %bucle_arc_release.exit27.i

bucle_arc_release.exit27.i:                       ; preds = %skip_dtor.i18.i, %do_release.i11.i, %bucle_arc_release.exit.i
  store ptr %47, ptr @__bucle.src.3.vec, align 8
  %hdr.i29.i = getelementptr i8, ptr %21, i64 -16
  %rc.i30.i = load i64, ptr %hdr.i29.i, align 4
  %rc1.i31.i = add i64 %rc.i30.i, -1
  store i64 %rc1.i31.i, ptr %hdr.i29.i, align 4
  %67 = icmp eq i64 %rc1.i31.i, 0
  br i1 %67, label %do_free.i32.i, label %__bucle.src.6.refill.exit

do_free.i32.i:                                    ; preds = %bucle_arc_release.exit27.i
  %tidp.i33.i = getelementptr i8, ptr %21, i64 -8
  %tid.i34.i = load i32, ptr %tidp.i33.i, align 4
  %68 = add i32 %tid.i34.i, -1
  %69 = icmp ult i32 %68, 63
  br i1 %69, label %lookup_desc.i36.i, label %skip_dtor.i35.i

lookup_desc.i36.i:                                ; preds = %do_free.i32.i
  %idx.i37.i = zext nneg i32 %tid.i34.i to i64
  %slot.i38.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i37.i
  %desc.i39.i = load ptr, ptr %slot.i38.i, align 8
  %70 = icmp eq ptr %desc.i39.i, null
  br i1 %70, label %skip_dtor.i35.i, label %read_dtor.i40.i

read_dtor.i40.i:                                  ; preds = %lookup_desc.i36.i
  %dtorp.i41.i = getelementptr inbounds nuw i8, ptr %desc.i39.i, i64 16
  %dtor.i42.i = load ptr, ptr %dtorp.i41.i, align 8
  %71 = icmp eq ptr %dtor.i42.i, null
  br i1 %71, label %skip_dtor.i35.i, label %call_dtor.i43.i

call_dtor.i43.i:                                  ; preds = %read_dtor.i40.i
  tail call void %dtor.i42.i(ptr nonnull %21)
  br label %skip_dtor.i35.i

skip_dtor.i35.i:                                  ; preds = %call_dtor.i43.i, %read_dtor.i40.i, %lookup_desc.i36.i, %do_free.i32.i
  tail call void @free(ptr %hdr.i29.i)
  br label %__bucle.src.6.refill.exit

__bucle.src.6.refill.exit:                        ; preds = %bucle_arc_release.exit27.i, %skip_dtor.i35.i
  call void @llvm.lifetime.end.p0(ptr nonnull %0)
  %72 = load ptr, ptr @__bucle.src.3.vec, align 8, !tbaa !31, !nonnull !34, !dereferenceable !35, !align !36, !noundef !34
  %73 = getelementptr inbounds nuw i8, ptr %72, i64 40
  %74 = load i64, ptr %73, align 8, !tbaa !32
  %75 = icmp sgt i64 %74, 1
  br i1 %75, label %buchar_dynarray_addr1.exit, label %76

76:                                               ; preds = %__bucle.src.6.refill.exit
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 1, i64 noundef %74)
  unreachable

buchar_dynarray_addr1.exit:                       ; preds = %__bucle.src.6.refill.exit
  %77 = load ptr, ptr @__bucle.src.4.word, align 8
  %.unpack58 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.3.two, i64 8), align 8
  %.unpack = load i64, ptr @__bucle.src.3.two, align 8
  %78 = load ptr, ptr %72, align 8, !tbaa !31
  %79 = getelementptr inbounds nuw i8, ptr %72, i64 24
  %80 = load i64, ptr %79, align 8, !tbaa !32
  %81 = getelementptr inbounds i8, ptr %78, i64 %80
  %82 = load i64, ptr %81, align 4, !tbaa !37
  %83 = getelementptr inbounds nuw i8, ptr %77, i64 16
  %84 = load ptr, ptr %83, align 8, !tbaa !24
  %85 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.127, ptr noundef %84) #27
  %putchar.i66 = tail call i32 @putchar(i32 32)
  %86 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.128, i64 noundef %.unpack) #27
  %putchar.i67 = tail call i32 @putchar(i32 32)
  %87 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.128, i64 noundef %.unpack58) #27
  %putchar.i68 = tail call i32 @putchar(i32 32)
  %88 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.128, i64 noundef %82) #27
  %putchar.i69 = tail call i32 @putchar(i32 10)
  %89 = tail call fastcc ptr @buchar_string_alloc(i64 noundef 1)
  %90 = getelementptr inbounds nuw i8, ptr %89, i64 16
  %91 = load ptr, ptr %90, align 8, !tbaa !24
  store i8 119, ptr %91, align 1
  %92 = load ptr, ptr %90, align 8, !tbaa !24
  %93 = getelementptr inbounds nuw i8, ptr %92, i64 1
  store i8 0, ptr %93, align 1, !tbaa !29
  store i64 1, ptr %89, align 8, !tbaa !30
  %94 = load ptr, ptr %90, align 8, !tbaa !24
  %95 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.127, ptr noundef %94) #27
  %putchar.i70 = tail call i32 @putchar(i32 32)
  %96 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef 1.500000e+00) #27
  %putchar.i71 = tail call i32 @putchar(i32 10)
  %97 = tail call fastcc ptr @buchar_string_alloc(i64 noundef 0)
  %98 = getelementptr inbounds nuw i8, ptr %97, i64 16
  %99 = load ptr, ptr %98, align 8, !tbaa !24
  store i8 0, ptr %99, align 1, !tbaa !29
  store i64 0, ptr %97, align 8, !tbaa !30
  store ptr %97, ptr @__bucle.src.3.tag, align 8
  %100 = tail call fastcc ptr @buchar_string_alloc(i64 noundef 1)
  %101 = getelementptr inbounds nuw i8, ptr %100, i64 16
  %102 = load ptr, ptr %101, align 8, !tbaa !24
  store i8 115, ptr %102, align 1
  %103 = load ptr, ptr %101, align 8, !tbaa !24
  %104 = getelementptr inbounds nuw i8, ptr %103, i64 1
  store i8 0, ptr %104, align 1, !tbaa !29
  store i64 1, ptr %100, align 8, !tbaa !30
  %105 = load ptr, ptr %101, align 8, !tbaa !24
  %106 = load ptr, ptr %90, align 8, !tbaa !24
  %107 = load i64, ptr %89, align 8, !tbaa !30
  %108 = add i64 %107, 1
  %109 = add i64 %107, 2
  %110 = icmp slt i64 %109, 0
  br i1 %110, label %111, label %112

111:                                              ; preds = %buchar_dynarray_addr1.exit
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.111, i64 noundef %109) #27
  unreachable

112:                                              ; preds = %buchar_dynarray_addr1.exit
  %113 = tail call i64 @llvm.umax.i64(i64 %109, i64 1)
  %114 = tail call ptr @malloc(i64 noundef %113) #28
  %115 = icmp eq ptr %114, null
  br i1 %115, label %116, label %bucle_string_view_concat.exit

116:                                              ; preds = %112
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.111) #27
  unreachable

bucle_string_view_concat.exit:                    ; preds = %112
  %117 = load i8, ptr %105, align 1
  store i8 %117, ptr %114, align 1
  %118 = getelementptr inbounds nuw i8, ptr %114, i64 1
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %118, ptr readonly align 1 %106, i64 %107, i1 false)
  %119 = getelementptr inbounds i8, ptr %114, i64 %108
  store i8 0, ptr %119, align 1, !tbaa !29
  %120 = tail call fastcc ptr @buchar_string_alloc(i64 noundef %108)
  %121 = getelementptr inbounds nuw i8, ptr %120, i64 16
  %122 = load ptr, ptr %121, align 8, !tbaa !24
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %122, ptr nonnull readonly align 1 %114, i64 %108, i1 false)
  %123 = load ptr, ptr %121, align 8, !tbaa !24
  %124 = getelementptr inbounds i8, ptr %123, i64 %108
  store i8 0, ptr %124, align 1, !tbaa !29
  store i64 %108, ptr %120, align 8, !tbaa !30
  tail call void @free(ptr noundef nonnull %114)
  %125 = load ptr, ptr @__bucle.src.3.tag, align 8
  %126 = icmp eq ptr %125, null
  br i1 %126, label %bucle_arc_release.exit, label %do_release.i

do_release.i:                                     ; preds = %bucle_string_view_concat.exit
  %hdr.i = getelementptr i8, ptr %125, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 4
  %rc1.i = add i64 %rc.i, -1
  store i64 %rc1.i, ptr %hdr.i, align 4
  %127 = icmp eq i64 %rc1.i, 0
  br i1 %127, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %do_release.i
  %tidp.i = getelementptr i8, ptr %125, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %128 = add i32 %tid.i, -1
  %129 = icmp ult i32 %128, 63
  br i1 %129, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %130 = icmp eq ptr %desc.i, null
  br i1 %130, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %131 = icmp eq ptr %dtor.i, null
  br i1 %131, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %125)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @free(ptr %hdr.i)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %bucle_string_view_concat.exit, %do_release.i, %skip_dtor.i
  store ptr %120, ptr @__bucle.src.3.tag, align 8
  %hdr.i73 = getelementptr i8, ptr %100, i64 -16
  %rc.i74 = load i64, ptr %hdr.i73, align 4
  %rc1.i75 = add i64 %rc.i74, -1
  store i64 %rc1.i75, ptr %hdr.i73, align 4
  %132 = icmp eq i64 %rc1.i75, 0
  br i1 %132, label %do_free.i76, label %bucle_arc_release.exit88

do_free.i76:                                      ; preds = %bucle_arc_release.exit
  %tidp.i77 = getelementptr i8, ptr %100, i64 -8
  %tid.i78 = load i32, ptr %tidp.i77, align 4
  %133 = add i32 %tid.i78, -1
  %134 = icmp ult i32 %133, 63
  br i1 %134, label %lookup_desc.i80, label %skip_dtor.i79

lookup_desc.i80:                                  ; preds = %do_free.i76
  %idx.i81 = zext nneg i32 %tid.i78 to i64
  %slot.i82 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i81
  %desc.i83 = load ptr, ptr %slot.i82, align 8
  %135 = icmp eq ptr %desc.i83, null
  br i1 %135, label %skip_dtor.i79, label %read_dtor.i84

read_dtor.i84:                                    ; preds = %lookup_desc.i80
  %dtorp.i85 = getelementptr inbounds nuw i8, ptr %desc.i83, i64 16
  %dtor.i86 = load ptr, ptr %dtorp.i85, align 8
  %136 = icmp eq ptr %dtor.i86, null
  br i1 %136, label %skip_dtor.i79, label %call_dtor.i87

call_dtor.i87:                                    ; preds = %read_dtor.i84
  tail call void %dtor.i86(ptr nonnull %100)
  br label %skip_dtor.i79

skip_dtor.i79:                                    ; preds = %call_dtor.i87, %read_dtor.i84, %lookup_desc.i80, %do_free.i76
  tail call void @free(ptr %hdr.i73)
  br label %bucle_arc_release.exit88

bucle_arc_release.exit88:                         ; preds = %bucle_arc_release.exit, %skip_dtor.i79
  %137 = load ptr, ptr @__bucle.src.3.tag, align 8
  %138 = getelementptr inbounds nuw i8, ptr %137, i64 16
  %139 = load ptr, ptr %138, align 8, !tbaa !24
  %140 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.127, ptr noundef %139) #27
  %putchar.i89 = tail call i32 @putchar(i32 32)
  %141 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef 2.500000e+00) #27
  %putchar.i90 = tail call i32 @putchar(i32 10)
  %142 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.128, i64 noundef 6) #27
  %putchar.i91 = tail call i32 @putchar(i32 10)
  %hdr.i93 = getelementptr i8, ptr %89, i64 -16
  %rc.i94 = load i64, ptr %hdr.i93, align 4
  %rc1.i95 = add i64 %rc.i94, -1
  store i64 %rc1.i95, ptr %hdr.i93, align 4
  %143 = icmp eq i64 %rc1.i95, 0
  br i1 %143, label %do_free.i96, label %bucle_arc_release.exit108

do_free.i96:                                      ; preds = %bucle_arc_release.exit88
  %tidp.i97 = getelementptr i8, ptr %89, i64 -8
  %tid.i98 = load i32, ptr %tidp.i97, align 4
  %144 = add i32 %tid.i98, -1
  %145 = icmp ult i32 %144, 63
  br i1 %145, label %lookup_desc.i100, label %skip_dtor.i99

lookup_desc.i100:                                 ; preds = %do_free.i96
  %idx.i101 = zext nneg i32 %tid.i98 to i64
  %slot.i102 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i101
  %desc.i103 = load ptr, ptr %slot.i102, align 8
  %146 = icmp eq ptr %desc.i103, null
  br i1 %146, label %skip_dtor.i99, label %read_dtor.i104

read_dtor.i104:                                   ; preds = %lookup_desc.i100
  %dtorp.i105 = getelementptr inbounds nuw i8, ptr %desc.i103, i64 16
  %dtor.i106 = load ptr, ptr %dtorp.i105, align 8
  %147 = icmp eq ptr %dtor.i106, null
  br i1 %147, label %skip_dtor.i99, label %call_dtor.i107

call_dtor.i107:                                   ; preds = %read_dtor.i104
  tail call void %dtor.i106(ptr nonnull %89)
  br label %skip_dtor.i99

skip_dtor.i99:                                    ; preds = %call_dtor.i107, %read_dtor.i104, %lookup_desc.i100, %do_free.i96
  tail call void @free(ptr %hdr.i93)
  br label %bucle_arc_release.exit108

bucle_arc_release.exit108:                        ; preds = %bucle_arc_release.exit88, %skip_dtor.i99
  %148 = load ptr, ptr @__bucle.src.4.word, align 8
  %149 = icmp eq ptr %148, null
  br i1 %149, label %bucle_arc_release.exit125, label %do_release.i109

do_release.i109:                                  ; preds = %bucle_arc_release.exit108
  %hdr.i110 = getelementptr i8, ptr %148, i64 -16
  %rc.i111 = load i64, ptr %hdr.i110, align 4
  %rc1.i112 = add i64 %rc.i111, -1
  store i64 %rc1.i112, ptr %hdr.i110, align 4
  %150 = icmp eq i64 %rc1.i112, 0
  br i1 %150, label %do_free.i113, label %bucle_arc_release.exit125

do_free.i113:                                     ; preds = %do_release.i109
  %tidp.i114 = getelementptr i8, ptr %148, i64 -8
  %tid.i115 = load i32, ptr %tidp.i114, align 4
  %151 = add i32 %tid.i115, -1
  %152 = icmp ult i32 %151, 63
  br i1 %152, label %lookup_desc.i117, label %skip_dtor.i116

lookup_desc.i117:                                 ; preds = %do_free.i113
  %idx.i118 = zext nneg i32 %tid.i115 to i64
  %slot.i119 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i118
  %desc.i120 = load ptr, ptr %slot.i119, align 8
  %153 = icmp eq ptr %desc.i120, null
  br i1 %153, label %skip_dtor.i116, label %read_dtor.i121

read_dtor.i121:                                   ; preds = %lookup_desc.i117
  %dtorp.i122 = getelementptr inbounds nuw i8, ptr %desc.i120, i64 16
  %dtor.i123 = load ptr, ptr %dtorp.i122, align 8
  %154 = icmp eq ptr %dtor.i123, null
  br i1 %154, label %skip_dtor.i116, label %call_dtor.i124

call_dtor.i124:                                   ; preds = %read_dtor.i121
  tail call void %dtor.i123(ptr nonnull %148)
  br label %skip_dtor.i116

skip_dtor.i116:                                   ; preds = %call_dtor.i124, %read_dtor.i121, %lookup_desc.i117, %do_free.i113
  tail call void @free(ptr %hdr.i110)
  br label %bucle_arc_release.exit125

bucle_arc_release.exit125:                        ; preds = %bucle_arc_release.exit108, %do_release.i109, %skip_dtor.i116
  %155 = load ptr, ptr @__bucle.src.3.vec, align 8
  %156 = icmp eq ptr %155, null
  br i1 %156, label %bucle_arc_release.exit142, label %do_release.i126

do_release.i126:                                  ; preds = %bucle_arc_release.exit125
  %hdr.i127 = getelementptr i8, ptr %155, i64 -16
  %rc.i128 = load i64, ptr %hdr.i127, align 4
  %rc1.i129 = add i64 %rc.i128, -1
  store i64 %rc1.i129, ptr %hdr.i127, align 4
  %157 = icmp eq i64 %rc1.i129, 0
  br i1 %157, label %do_free.i130, label %bucle_arc_release.exit142

do_free.i130:                                     ; preds = %do_release.i126
  %tidp.i131 = getelementptr i8, ptr %155, i64 -8
  %tid.i132 = load i32, ptr %tidp.i131, align 4
  %158 = add i32 %tid.i132, -1
  %159 = icmp ult i32 %158, 63
  br i1 %159, label %lookup_desc.i134, label %skip_dtor.i133

lookup_desc.i134:                                 ; preds = %do_free.i130
  %idx.i135 = zext nneg i32 %tid.i132 to i64
  %slot.i136 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i135
  %desc.i137 = load ptr, ptr %slot.i136, align 8
  %160 = icmp eq ptr %desc.i137, null
  br i1 %160, label %skip_dtor.i133, label %read_dtor.i138

read_dtor.i138:                                   ; preds = %lookup_desc.i134
  %dtorp.i139 = getelementptr inbounds nuw i8, ptr %desc.i137, i64 16
  %dtor.i140 = load ptr, ptr %dtorp.i139, align 8
  %161 = icmp eq ptr %dtor.i140, null
  br i1 %161, label %skip_dtor.i133, label %call_dtor.i141

call_dtor.i141:                                   ; preds = %read_dtor.i138
  tail call void %dtor.i140(ptr nonnull %155)
  br label %skip_dtor.i133

skip_dtor.i133:                                   ; preds = %call_dtor.i141, %read_dtor.i138, %lookup_desc.i134, %do_free.i130
  tail call void @free(ptr %hdr.i127)
  br label %bucle_arc_release.exit142

bucle_arc_release.exit142:                        ; preds = %bucle_arc_release.exit125, %do_release.i126, %skip_dtor.i133
  %162 = load ptr, ptr @__bucle.src.3.tag, align 8
  %163 = icmp eq ptr %162, null
  br i1 %163, label %bucle_arc_release.exit159, label %do_release.i143

do_release.i143:                                  ; preds = %bucle_arc_release.exit142
  %hdr.i144 = getelementptr i8, ptr %162, i64 -16
  %rc.i145 = load i64, ptr %hdr.i144, align 4
  %rc1.i146 = add i64 %rc.i145, -1
  store i64 %rc1.i146, ptr %hdr.i144, align 4
  %164 = icmp eq i64 %rc1.i146, 0
  br i1 %164, label %do_free.i147, label %bucle_arc_release.exit159

do_free.i147:                                     ; preds = %do_release.i143
  %tidp.i148 = getelementptr i8, ptr %162, i64 -8
  %tid.i149 = load i32, ptr %tidp.i148, align 4
  %165 = add i32 %tid.i149, -1
  %166 = icmp ult i32 %165, 63
  br i1 %166, label %lookup_desc.i151, label %skip_dtor.i150

lookup_desc.i151:                                 ; preds = %do_free.i147
  %idx.i152 = zext nneg i32 %tid.i149 to i64
  %slot.i153 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i152
  %desc.i154 = load ptr, ptr %slot.i153, align 8
  %167 = icmp eq ptr %desc.i154, null
  br i1 %167, label %skip_dtor.i150, label %read_dtor.i155

read_dtor.i155:                                   ; preds = %lookup_desc.i151
  %dtorp.i156 = getelementptr inbounds nuw i8, ptr %desc.i154, i64 16
  %dtor.i157 = load ptr, ptr %dtorp.i156, align 8
  %168 = icmp eq ptr %dtor.i157, null
  br i1 %168, label %skip_dtor.i150, label %call_dtor.i158

call_dtor.i158:                                   ; preds = %read_dtor.i155
  tail call void %dtor.i157(ptr nonnull %162)
  br label %skip_dtor.i150

skip_dtor.i150:                                   ; preds = %call_dtor.i158, %read_dtor.i155, %lookup_desc.i151, %do_free.i147
  tail call void @free(ptr %hdr.i144)
  br label %bucle_arc_release.exit159

bucle_arc_release.exit159:                        ; preds = %bucle_arc_release.exit142, %do_release.i143, %skip_dtor.i150
  ret i64 0
}

; Function Attrs: nofree nounwind uwtable
define void @write_newline() local_unnamed_addr #1 {
entry:
  %putchar = tail call i32 @putchar(i32 10)
  ret void
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #2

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
define ptr @bucle_arc_retain(ptr returned captures(address_is_null, ret: address, provenance) %0) local_unnamed_addr #3 {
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

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #4

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_i64_noeol(i64 noundef %0) local_unnamed_addr #5 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.128, i64 noundef %0) #27
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_f64_noeol(double noundef %0) local_unnamed_addr #5 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %0) #27
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_sep() local_unnamed_addr #5 {
  %putchar = tail call i32 @putchar(i32 32)
  ret void
}

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #6

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_complex_noeol(double noundef %0, double noundef %1) local_unnamed_addr #5 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %0) #27
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %1) #27
  %putchar = tail call i32 @putchar(i32 105)
  ret void
}

; Function Attrs: mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define internal void @buchar_string_arc_destructor(ptr noundef readonly captures(none) %0) #7 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !24
  tail call void @free(ptr noundef %3)
  ret void
}

; Function Attrs: mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local void @free(ptr allocptr noundef captures(none)) local_unnamed_addr #8

; Function Attrs: nofree nounwind uwtable
define dso_local range(i32 0, 64) i32 @bucle_arc_register_type(ptr noundef %0) local_unnamed_addr #9 {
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
define internal fastcc nonnull ptr @buchar_string_alloc(i64 noundef %0) unnamed_addr #9 {
  %2 = load i32, ptr @kBucharStringTypeId, align 4, !tbaa !15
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
  store ptr @kBucharStringDesc, ptr %slot.i, align 8
  %7 = add nuw nsw i32 %count.i4.pre, 1
  store i32 %7, ptr @bucle_arc_count, align 4
  store i32 %count.i4.pre, ptr @kBucharStringTypeId, align 4, !tbaa !15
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.46) #27
  unreachable

18:                                               ; preds = %bucle_arc_alloc.exit
  store i64 0, ptr %payload.i, align 8, !tbaa !30
  %19 = getelementptr i8, ptr %hdr.i, i64 24
  store i64 %0, ptr %19, align 8, !tbaa !38
  %20 = add i64 %0, 1
  %21 = icmp slt i64 %20, 0
  br i1 %21, label %22, label %23

22:                                               ; preds = %18
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.46, i64 noundef %20) #27
  unreachable

23:                                               ; preds = %18
  %24 = tail call i64 @llvm.umax.i64(i64 %20, i64 1)
  %25 = tail call ptr @malloc(i64 noundef %24) #28
  %26 = icmp eq ptr %25, null
  br i1 %26, label %27, label %28

27:                                               ; preds = %23
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.46) #27
  unreachable

28:                                               ; preds = %23
  %29 = getelementptr i8, ptr %hdr.i, i64 32
  store ptr %25, ptr %29, align 8, !tbaa !24
  store i8 0, ptr %25, align 1, !tbaa !29
  ret ptr %payload.i
}

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias noundef ptr @bucle_arc_alloc(i32 noundef %0) local_unnamed_addr #10 {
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
declare i64 @llvm.umax.i64(i64, i64) #11

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #12

; Function Attrs: nofree nounwind uwtable
define dso_local noundef nonnull ptr @buchar_string_from_literal(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #5 {
  %3 = tail call fastcc ptr @buchar_string_alloc(i64 noundef %1)
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 16
  %5 = load ptr, ptr %4, align 8, !tbaa !24
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %5, ptr align 1 %0, i64 %1, i1 false)
  %6 = load ptr, ptr %4, align 8, !tbaa !24
  %7 = getelementptr inbounds i8, ptr %6, i64 %1
  store i8 0, ptr %7, align 1, !tbaa !29
  store i64 %1, ptr %3, align 8, !tbaa !30
  ret ptr %3
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i64 0, 2) i64 @buchar_string_eq(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #13 {
  %3 = load i64, ptr %0, align 8, !tbaa !30
  %4 = load i64, ptr %1, align 8, !tbaa !30
  %5 = icmp eq i64 %3, %4
  br i1 %5, label %6, label %14

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %8 = load ptr, ptr %7, align 8, !tbaa !24
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %10 = load ptr, ptr %9, align 8, !tbaa !24
  %11 = tail call i32 @memcmp(ptr noundef %8, ptr noundef %10, i64 noundef %3)
  %12 = icmp eq i32 %11, 0
  %13 = zext i1 %12 to i64
  br label %14

14:                                               ; preds = %2, %6
  %15 = phi i64 [ %13, %6 ], [ 0, %2 ]
  ret i64 %15
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare dso_local i32 @memcmp(ptr noundef captures(none), ptr noundef captures(none), i64 noundef) local_unnamed_addr #14

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write)
declare void @llvm.assume(i1 noundef) #15

; Function Attrs: mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @realloc(ptr allocptr noundef captures(none), i64 noundef) local_unnamed_addr #16

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_string_noeol(ptr noundef readonly captures(none) %0) local_unnamed_addr #5 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !24
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.127, ptr noundef %3) #27
  ret void
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local ptr @bucle_string_arc_data(ptr noundef readonly captures(none) %0) local_unnamed_addr #17 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !24
  ret ptr %3
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @bucle_string_arc_length(ptr noundef readonly captures(none) %0) local_unnamed_addr #17 {
  %2 = load i64, ptr %0, align 8, !tbaa !30
  ret i64 %2
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef ptr @bucle_string_arc_length_address(ptr noundef readnone returned captures(ret: address, provenance) %0) local_unnamed_addr #18 {
  ret ptr %0
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @bucle_string_arc_capacity(ptr noundef readonly captures(none) %0) local_unnamed_addr #17 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %3 = load i64, ptr %2, align 8, !tbaa !38
  ret i64 %3
}

; Function Attrs: nofree nounwind uwtable
define dso_local noundef nonnull ptr @bucle_string_arc_from_bytes(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #5 {
  %3 = tail call fastcc ptr @buchar_string_alloc(i64 noundef %1)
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
define dso_local void @bucle_string_arc_reserve(ptr noundef captures(none) %0, i64 noundef %1) local_unnamed_addr #19 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load i64, ptr %3, align 8, !tbaa !38
  %5 = icmp ugt i64 %1, %4
  br i1 %5, label %6, label %18

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %8 = add i64 %1, 1
  %9 = icmp slt i64 %8, 0
  br i1 %9, label %10, label %11

10:                                               ; preds = %6
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.46, i64 noundef %8) #27
  unreachable

11:                                               ; preds = %6
  %12 = load ptr, ptr %7, align 8, !tbaa !24
  %13 = tail call i64 @llvm.umax.i64(i64 %8, i64 1)
  %14 = tail call ptr @realloc(ptr noundef %12, i64 noundef %13) #29
  %15 = icmp eq ptr %14, null
  br i1 %15, label %16, label %17

16:                                               ; preds = %11
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.46) #27
  unreachable

17:                                               ; preds = %11
  store ptr %14, ptr %7, align 8, !tbaa !24
  store i64 %1, ptr %3, align 8, !tbaa !38
  br label %18

18:                                               ; preds = %2, %17
  ret void
}

; Function Attrs: nounwind uwtable
define internal void @buchar_dynarray_arc_destructor(ptr noundef readonly %0) #20 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %3 = load ptr, ptr %2, align 8, !tbaa !31
  %4 = load ptr, ptr %0, align 8, !tbaa !31
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %6 = load i64, ptr %5, align 8, !tbaa !32
  %7 = icmp sgt i64 %6, 0
  br i1 %7, label %8, label %.loopexit

8:                                                ; preds = %1
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %10 = and i64 %6, 7
  %11 = icmp samesign ult i64 %6, 8
  br i1 %11, label %45, label %12

12:                                               ; preds = %8
  %13 = and i64 %6, 9223372036854775800
  br label %14

14:                                               ; preds = %14, %12
  %15 = phi i64 [ 0, %12 ], [ %41, %14 ]
  %16 = phi i64 [ 1, %12 ], [ %40, %14 ]
  %17 = getelementptr inbounds nuw i64, ptr %9, i64 %15
  %18 = load i64, ptr %17, align 8, !tbaa !32
  %19 = mul i64 %18, %16
  %20 = getelementptr inbounds nuw i8, ptr %17, i64 8
  %21 = load i64, ptr %20, align 8, !tbaa !32
  %22 = mul i64 %19, %21
  %23 = getelementptr inbounds nuw i8, ptr %17, i64 16
  %24 = load i64, ptr %23, align 8, !tbaa !32
  %25 = mul i64 %22, %24
  %26 = getelementptr inbounds nuw i8, ptr %17, i64 24
  %27 = load i64, ptr %26, align 8, !tbaa !32
  %28 = mul i64 %25, %27
  %29 = getelementptr inbounds nuw i8, ptr %17, i64 32
  %30 = load i64, ptr %29, align 8, !tbaa !32
  %31 = mul i64 %28, %30
  %32 = getelementptr inbounds nuw i8, ptr %17, i64 40
  %33 = load i64, ptr %32, align 8, !tbaa !32
  %34 = mul i64 %31, %33
  %35 = getelementptr inbounds nuw i8, ptr %17, i64 48
  %36 = load i64, ptr %35, align 8, !tbaa !32
  %37 = mul i64 %34, %36
  %38 = getelementptr inbounds nuw i8, ptr %17, i64 56
  %39 = load i64, ptr %38, align 8, !tbaa !32
  %40 = mul i64 %37, %39
  %41 = add nuw nsw i64 %15, 8
  %42 = icmp eq i64 %41, %13
  br i1 %42, label %43, label %14, !llvm.loop !39

43:                                               ; preds = %14
  %44 = icmp eq i64 %10, 0
  br i1 %44, label %.loopexit, label %45

45:                                               ; preds = %43, %8
  %46 = phi i64 [ 0, %8 ], [ %13, %43 ]
  %47 = phi i64 [ 1, %8 ], [ %40, %43 ]
  %48 = icmp ne i64 %10, 0
  tail call void @llvm.assume(i1 %48)
  br label %49

49:                                               ; preds = %49, %45
  %50 = phi i64 [ %46, %45 ], [ %56, %49 ]
  %51 = phi i64 [ %47, %45 ], [ %55, %49 ]
  %52 = phi i64 [ 0, %45 ], [ %57, %49 ]
  %53 = getelementptr inbounds nuw i64, ptr %9, i64 %50
  %54 = load i64, ptr %53, align 8, !tbaa !32
  %55 = mul i64 %54, %51
  %56 = add nuw nsw i64 %50, 1
  %57 = add nuw nsw i64 %52, 1
  %58 = icmp eq i64 %57, %10
  br i1 %58, label %.loopexit, label %49, !llvm.loop !44

.loopexit:                                        ; preds = %49, %43, %1
  %59 = phi i64 [ 1, %1 ], [ %40, %43 ], [ %55, %49 ]
  %60 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %61 = load i64, ptr %60, align 8, !tbaa !32
  %.not.i = icmp ne ptr %3, null
  %62 = icmp sgt i64 %59, 0
  %or.cond.i = and i1 %.not.i, %62
  br i1 %or.cond.i, label %body.i, label %buchar_arc_elems_release_n.exit

body.i:                                           ; preds = %.loopexit, %body.i
  %j1.i = phi i64 [ %64, %body.i ], [ 0, %.loopexit ]
  %63 = mul i64 %j1.i, %61
  %slot.i = getelementptr i8, ptr %4, i64 %63
  tail call void %3(i64 2, ptr %slot.i) #27
  %64 = add nuw nsw i64 %j1.i, 1
  %exitcond.not.i = icmp eq i64 %64, %59
  br i1 %exitcond.not.i, label %buchar_arc_elems_release_n.exit.loopexit, label %body.i

buchar_arc_elems_release_n.exit.loopexit:         ; preds = %body.i
  %.pre = load ptr, ptr %0, align 8, !tbaa !31
  %.pre8 = load i64, ptr %5, align 8, !tbaa !32
  br label %buchar_arc_elems_release_n.exit

buchar_arc_elems_release_n.exit:                  ; preds = %buchar_arc_elems_release_n.exit.loopexit, %.loopexit
  %65 = phi i64 [ %.pre8, %buchar_arc_elems_release_n.exit.loopexit ], [ %6, %.loopexit ]
  %66 = phi ptr [ %.pre, %buchar_arc_elems_release_n.exit.loopexit ], [ %4, %.loopexit ]
  %67 = shl i64 %65, 3
  %68 = getelementptr i8, ptr %0, i64 %67
  %69 = getelementptr i8, ptr %68, i64 71
  %70 = tail call align 32 ptr @llvm.ptrmask.p0.i64(ptr readonly %69, i64 -32)
  %71 = icmp eq ptr %66, %70
  br i1 %71, label %73, label %72

72:                                               ; preds = %buchar_arc_elems_release_n.exit
  tail call void @free(ptr noundef %66)
  br label %73

73:                                               ; preds = %buchar_arc_elems_release_n.exit, %72
  ret void
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare ptr @llvm.ptrmask.p0.i64(ptr, i64) #11

; Function Attrs: nofree nounwind uwtable
define internal fastcc nonnull ptr @dynarray_alloc(i64 noundef %0, i64 noundef %1, i64 noundef range(i64 1, 0) %2) unnamed_addr #9 {
  %4 = load i32, ptr @kBucharDynArrayTypeId, align 4, !tbaa !15
  %5 = icmp eq i32 %4, 0
  br i1 %5, label %6, label %10

6:                                                ; preds = %3
  %count.i = load i32, ptr @bucle_arc_count, align 4
  %7 = icmp ugt i32 %count.i, 63
  br i1 %7, label %registry_full.i, label %bucle_arc_register_type.exit

registry_full.i:                                  ; preds = %6
  %8 = sext i32 %count.i to i64
  tail call void @bucle_rt_extent_error(ptr nonnull @.bucle_arc_site, i64 %8)
  unreachable

bucle_arc_register_type.exit:                     ; preds = %6
  %idx.i = zext nneg i32 %count.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  store ptr @kBucharDynArrayDesc, ptr %slot.i, align 8
  %9 = add nuw nsw i32 %count.i, 1
  store i32 %9, ptr @bucle_arc_count, align 4
  store i32 %count.i, ptr @kBucharDynArrayTypeId, align 4, !tbaa !15
  br label %10

10:                                               ; preds = %3, %bucle_arc_register_type.exit
  %11 = phi i32 [ %4, %3 ], [ %count.i, %bucle_arc_register_type.exit ]
  %12 = shl i64 %0, 3
  %13 = sub i64 9223372036854775736, %12
  %14 = icmp sgt i64 %2, %13
  br i1 %14, label %15, label %16

15:                                               ; preds = %10
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.77, i64 noundef %2) #27
  unreachable

16:                                               ; preds = %10
  %17 = add i64 %12, 71
  %18 = add i64 %17, %2
  %19 = icmp slt i64 %18, 0
  br i1 %19, label %20, label %21

20:                                               ; preds = %16
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.77, i64 noundef %18) #27
  unreachable

21:                                               ; preds = %16
  %count.i5 = load i32, ptr @bucle_arc_count, align 4
  %22 = icmp eq i32 %11, 0
  %23 = icmp uge i32 %11, %count.i5
  %24 = or i1 %22, %23
  %25 = icmp samesign ugt i64 %18, 9223372036854775791
  %26 = or i1 %25, %24
  br i1 %26, label %bucle_arc_alloc_zeroed.exit.thread, label %lookup.i

lookup.i:                                         ; preds = %21
  %idx.i6 = sext i32 %11 to i64
  %slot.i7 = getelementptr inbounds ptr, ptr @bucle_arc_registry, i64 %idx.i6
  %desc.i = load ptr, ptr %slot.i7, align 8
  %27 = icmp eq ptr %desc.i, null
  br i1 %27, label %bucle_arc_alloc_zeroed.exit.thread, label %alloc.i

alloc.i:                                          ; preds = %lookup.i
  %total.i = add nuw nsw i64 %18, 16
  %hdr.i = tail call ptr @calloc(i64 1, i64 %total.i)
  %28 = icmp eq ptr %hdr.i, null
  br i1 %28, label %bucle_arc_alloc_zeroed.exit.thread, label %bucle_arc_alloc_zeroed.exit

bucle_arc_alloc_zeroed.exit:                      ; preds = %alloc.i
  store i64 1, ptr %hdr.i, align 4
  %29 = getelementptr inbounds nuw i8, ptr %hdr.i, i64 8
  store i32 %11, ptr %29, align 4
  %payload.i = getelementptr i8, ptr %hdr.i, i64 16
  %30 = icmp eq ptr %payload.i, null
  br i1 %30, label %bucle_arc_alloc_zeroed.exit.thread, label %31

bucle_arc_alloc_zeroed.exit.thread:               ; preds = %21, %lookup.i, %alloc.i, %bucle_arc_alloc_zeroed.exit
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.77) #27
  unreachable

31:                                               ; preds = %bucle_arc_alloc_zeroed.exit
  %32 = getelementptr i8, ptr %hdr.i, i64 24
  store i64 %0, ptr %32, align 8, !tbaa !32
  %33 = getelementptr i8, ptr %hdr.i, i64 40
  store i64 %1, ptr %33, align 8, !tbaa !32
  ret ptr %payload.i
}

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, argmem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias noundef ptr @bucle_arc_alloc_zeroed(i32 noundef %0, i64 noundef %1) local_unnamed_addr #21 {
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
  %hdr = tail call ptr @calloc(i64 1, i64 %total)
  %8 = icmp eq ptr %hdr, null
  br i1 %8, label %common.ret, label %init

common.ret:                                       ; preds = %entry, %lookup, %alloc, %init
  %common.ret.op = phi ptr [ %payload, %init ], [ null, %alloc ], [ null, %lookup ], [ null, %entry ]
  ret ptr %common.ret.op

init:                                             ; preds = %alloc
  store i64 1, ptr %hdr, align 4
  %9 = getelementptr inbounds nuw i8, ptr %hdr, i64 8
  store i32 %0, ptr %9, align 4
  %payload = getelementptr i8, ptr %hdr, i64 16
  br label %common.ret
}

; Function Attrs: nofree nounwind uwtable
define dso_local nonnull ptr @buchar_dynarray_new_shaped(i64 noundef %0, i64 noundef %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #5 {
  %4 = icmp sgt i64 %0, 0
  br i1 %4, label %.preheader15, label %.loopexit14

5:                                                ; preds = %20
  %6 = icmp eq i32 %15, 0
  br i1 %6, label %36, label %.loopexit14

.preheader:                                       ; preds = %32, %34
  %7 = phi i64 [ %35, %34 ], [ %33, %32 ]
  %8 = getelementptr inbounds nuw i64, ptr %2, i64 %7
  %9 = load i64, ptr %8, align 8, !tbaa !37
  %10 = icmp sgt i64 %9, -1
  br i1 %10, label %12, label %.loopexit12

.loopexit12:                                      ; preds = %.preheader15, %.preheader
  %11 = phi i64 [ %9, %.preheader ], [ %28, %.preheader15 ]
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.77, i64 noundef %11) #27
  unreachable

12:                                               ; preds = %.preheader
  %13 = icmp eq i64 %9, 0
  br i1 %13, label %34, label %.loopexit13

.loopexit13:                                      ; preds = %12, %30
  %14 = phi i64 [ %25, %30 ], [ %7, %12 ]
  %15 = phi i32 [ %26, %30 ], [ 1, %12 ]
  %16 = phi i64 [ %28, %30 ], [ %9, %12 ]
  %17 = tail call { i64, i1 } @llvm.smul.with.overflow.i64(i64 %24, i64 %16)
  %18 = extractvalue { i64, i1 } %17, 1
  br i1 %18, label %19, label %20

19:                                               ; preds = %.loopexit13
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.77) #27
  unreachable

20:                                               ; preds = %.loopexit13
  %21 = extractvalue { i64, i1 } %17, 0
  %22 = add nuw nsw i64 %14, 1
  %23 = icmp eq i64 %22, %0
  br i1 %23, label %5, label %.preheader15, !llvm.loop !46

.preheader15:                                     ; preds = %3, %20
  %24 = phi i64 [ %21, %20 ], [ 1, %3 ]
  %25 = phi i64 [ %22, %20 ], [ 0, %3 ]
  %26 = phi i32 [ %15, %20 ], [ 0, %3 ]
  %27 = getelementptr inbounds nuw i64, ptr %2, i64 %25
  %28 = load i64, ptr %27, align 8, !tbaa !37
  %29 = icmp sgt i64 %28, -1
  br i1 %29, label %30, label %.loopexit12

30:                                               ; preds = %.preheader15
  %31 = icmp eq i64 %28, 0
  br i1 %31, label %32, label %.loopexit13

32:                                               ; preds = %30
  %33 = add nuw nsw i64 %25, 1
  %.not61.not.not = icmp eq i64 %33, %0
  br i1 %.not61.not.not, label %.loopexit14, label %.preheader

34:                                               ; preds = %12
  %35 = add nuw nsw i64 %7, 1
  %.not.not.not = icmp eq i64 %35, %0
  br i1 %.not.not.not, label %.loopexit14, label %.preheader, !llvm.loop !47

36:                                               ; preds = %5
  %37 = icmp slt i64 %21, 0
  br i1 %37, label %38, label %.loopexit14

38:                                               ; preds = %36
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.77, i64 noundef %21) #27
  unreachable

.loopexit14:                                      ; preds = %32, %34, %5, %3, %36
  %39 = phi i64 [ %21, %36 ], [ 0, %34 ], [ 0, %5 ], [ 1, %3 ], [ 0, %32 ]
  %40 = icmp eq i64 %1, 0
  br i1 %40, label %45, label %41

41:                                               ; preds = %.loopexit14
  %42 = tail call { i64, i1 } @llvm.umul.with.overflow.i64(i64 %1, i64 %39)
  %43 = extractvalue { i64, i1 } %42, 1
  br i1 %43, label %44, label %45

44:                                               ; preds = %41
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.77, i64 noundef %39) #27
  unreachable

45:                                               ; preds = %.loopexit14, %41
  %46 = mul i64 %39, %1
  %47 = tail call i64 @llvm.umax.i64(i64 %46, i64 1)
  %48 = shl i64 %0, 3
  %49 = sub i64 9223372036854775736, %48
  %50 = icmp ugt i64 %47, %49
  br i1 %50, label %51, label %52

51:                                               ; preds = %45
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.77, i64 noundef %39) #27
  unreachable

52:                                               ; preds = %45
  %53 = tail call fastcc ptr @dynarray_alloc(i64 noundef %0, i64 noundef %1, i64 noundef %47)
  br i1 %4, label %54, label %.loopexit

54:                                               ; preds = %52
  %55 = getelementptr inbounds nuw i8, ptr %53, i64 40
  %56 = icmp samesign ult i64 %0, 4
  br i1 %56, label %.preheader165, label %57

57:                                               ; preds = %54
  %58 = and i64 %0, 9223372036854775804
  br label %59

59:                                               ; preds = %59, %57
  %60 = phi i64 [ 0, %57 ], [ %67, %59 ]
  %61 = getelementptr inbounds nuw i64, ptr %2, i64 %60
  %62 = getelementptr inbounds nuw i8, ptr %61, i64 16
  %63 = load <2 x i64>, ptr %61, align 8, !tbaa !37
  %64 = load <2 x i64>, ptr %62, align 8, !tbaa !37
  %65 = getelementptr inbounds nuw i64, ptr %55, i64 %60
  %66 = getelementptr inbounds nuw i8, ptr %65, i64 16
  store <2 x i64> %63, ptr %65, align 8, !tbaa !32
  store <2 x i64> %64, ptr %66, align 8, !tbaa !32
  %67 = add nuw nsw i64 %60, 4
  %68 = icmp eq i64 %67, %58
  br i1 %68, label %69, label %59, !llvm.loop !49

69:                                               ; preds = %59
  %70 = icmp eq i64 %0, %58
  br i1 %70, label %.loopexit, label %.preheader165

.preheader165:                                    ; preds = %54, %69
  %.ph = phi i64 [ %58, %69 ], [ 0, %54 ]
  br label %78

.loopexit:                                        ; preds = %78, %69, %52
  %71 = getelementptr inbounds nuw i8, ptr %53, i64 8
  %72 = load i64, ptr %71, align 8, !tbaa !32
  %73 = shl i64 %72, 3
  %74 = getelementptr i8, ptr %53, i64 %73
  %75 = getelementptr i8, ptr %74, i64 71
  %76 = tail call align 32 ptr @llvm.ptrmask.p0.i64(ptr readonly %75, i64 -32)
  store ptr %76, ptr %53, align 8, !tbaa !31
  %77 = getelementptr inbounds nuw i8, ptr %53, i64 16
  store i64 %39, ptr %77, align 8, !tbaa !32
  ret ptr %53

78:                                               ; preds = %.preheader165, %78
  %79 = phi i64 [ %83, %78 ], [ %.ph, %.preheader165 ]
  %80 = getelementptr inbounds nuw i64, ptr %2, i64 %79
  %81 = load i64, ptr %80, align 8, !tbaa !37
  %82 = getelementptr inbounds nuw i64, ptr %55, i64 %79
  store i64 %81, ptr %82, align 8, !tbaa !32
  %83 = add nuw nsw i64 %79, 1
  %84 = icmp eq i64 %83, %0
  br i1 %84, label %.loopexit, label %78, !llvm.loop !51
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare { i64, i1 } @llvm.smul.with.overflow.i64(i64, i64) #11

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare { i64, i1 } @llvm.umul.with.overflow.i64(i64, i64) #11

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @calloc(i64 noundef, i64 noundef) local_unnamed_addr #22

; Function Attrs: cold nofree noreturn nounwind uwtable
define internal fastcc void @buchar_dynarray_oob(i64 noundef %0, i64 noundef %1) unnamed_addr #23 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.127, ptr noundef nonnull @.str.2.79) #27
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.128, i64 noundef %0) #27
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.127, ptr noundef nonnull @.str.3.80) #27
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.128, i64 noundef %1) #27
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #30
  unreachable
}

; Function Attrs: nofree nounwind uwtable
define dso_local ptr @buchar_dynarray_addr1(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #5 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %4 = icmp sgt i64 %1, -1
  %5 = load i64, ptr %3, align 8, !tbaa !32
  %6 = icmp slt i64 %1, %5
  %7 = select i1 %4, i1 %6, i1 false
  br i1 %7, label %9, label %8

8:                                                ; preds = %2
  tail call fastcc void @buchar_dynarray_oob(i64 noundef %1, i64 noundef %5)
  unreachable

9:                                                ; preds = %2
  %10 = load ptr, ptr %0, align 8, !tbaa !31
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %12 = load i64, ptr %11, align 8, !tbaa !32
  %13 = mul i64 %12, %1
  %14 = getelementptr inbounds i8, ptr %10, i64 %13
  ret ptr %14
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local ptr @buchar_dynarray_flat_addr(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #17 {
  %3 = load ptr, ptr %0, align 8, !tbaa !31
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %5 = load i64, ptr %4, align 8, !tbaa !32
  %6 = mul i64 %5, %1
  %7 = getelementptr inbounds i8, ptr %3, i64 %6
  ret ptr %7
}

; Function Attrs: nounwind uwtable
define dso_local noundef nonnull ptr @buchar_dynarray_clone(ptr noundef readonly captures(none) %0) local_unnamed_addr #20 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %3 = load i64, ptr %2, align 8, !tbaa !32
  %4 = icmp sgt i64 %3, 0
  br i1 %4, label %5, label %59

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %7 = and i64 %3, 7
  %8 = icmp samesign ult i64 %3, 8
  br i1 %8, label %42, label %9

9:                                                ; preds = %5
  %10 = and i64 %3, 9223372036854775800
  br label %11

11:                                               ; preds = %11, %9
  %12 = phi i64 [ 0, %9 ], [ %38, %11 ]
  %13 = phi i64 [ 1, %9 ], [ %37, %11 ]
  %14 = getelementptr inbounds nuw i64, ptr %6, i64 %12
  %15 = load i64, ptr %14, align 8, !tbaa !32
  %16 = mul i64 %15, %13
  %17 = getelementptr inbounds nuw i8, ptr %14, i64 8
  %18 = load i64, ptr %17, align 8, !tbaa !32
  %19 = mul i64 %16, %18
  %20 = getelementptr inbounds nuw i8, ptr %14, i64 16
  %21 = load i64, ptr %20, align 8, !tbaa !32
  %22 = mul i64 %19, %21
  %23 = getelementptr inbounds nuw i8, ptr %14, i64 24
  %24 = load i64, ptr %23, align 8, !tbaa !32
  %25 = mul i64 %22, %24
  %26 = getelementptr inbounds nuw i8, ptr %14, i64 32
  %27 = load i64, ptr %26, align 8, !tbaa !32
  %28 = mul i64 %25, %27
  %29 = getelementptr inbounds nuw i8, ptr %14, i64 40
  %30 = load i64, ptr %29, align 8, !tbaa !32
  %31 = mul i64 %28, %30
  %32 = getelementptr inbounds nuw i8, ptr %14, i64 48
  %33 = load i64, ptr %32, align 8, !tbaa !32
  %34 = mul i64 %31, %33
  %35 = getelementptr inbounds nuw i8, ptr %14, i64 56
  %36 = load i64, ptr %35, align 8, !tbaa !32
  %37 = mul i64 %34, %36
  %38 = add nuw nsw i64 %12, 8
  %39 = icmp eq i64 %38, %10
  br i1 %39, label %40, label %11, !llvm.loop !52

40:                                               ; preds = %11
  %41 = icmp eq i64 %7, 0
  br i1 %41, label %.loopexit, label %42

42:                                               ; preds = %40, %5
  %43 = phi i64 [ 0, %5 ], [ %10, %40 ]
  %44 = phi i64 [ 1, %5 ], [ %37, %40 ]
  %45 = icmp ne i64 %7, 0
  tail call void @llvm.assume(i1 %45)
  br label %46

46:                                               ; preds = %46, %42
  %47 = phi i64 [ %43, %42 ], [ %53, %46 ]
  %48 = phi i64 [ %44, %42 ], [ %52, %46 ]
  %49 = phi i64 [ 0, %42 ], [ %54, %46 ]
  %50 = getelementptr inbounds nuw i64, ptr %6, i64 %47
  %51 = load i64, ptr %50, align 8, !tbaa !32
  %52 = mul i64 %51, %48
  %53 = add nuw nsw i64 %47, 1
  %54 = add nuw nsw i64 %49, 1
  %55 = icmp eq i64 %54, %7
  br i1 %55, label %.loopexit, label %46, !llvm.loop !53

.loopexit:                                        ; preds = %46, %40
  %56 = phi i64 [ %37, %40 ], [ %52, %46 ]
  %57 = icmp slt i64 %56, 0
  br i1 %57, label %58, label %59

58:                                               ; preds = %.loopexit
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.5.82, i64 noundef %56) #27
  unreachable

59:                                               ; preds = %1, %.loopexit
  %60 = phi i64 [ %56, %.loopexit ], [ 1, %1 ]
  %61 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %62 = load i64, ptr %61, align 8, !tbaa !32
  %63 = icmp eq i64 %62, 0
  br i1 %63, label %68, label %64

64:                                               ; preds = %59
  %65 = tail call { i64, i1 } @llvm.umul.with.overflow.i64(i64 %62, i64 %60)
  %66 = extractvalue { i64, i1 } %65, 1
  br i1 %66, label %67, label %68

67:                                               ; preds = %64
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.5.82, i64 noundef %60) #27
  unreachable

68:                                               ; preds = %59, %64
  %69 = mul i64 %62, %60
  %70 = tail call i64 @llvm.umax.i64(i64 %69, i64 1)
  %71 = tail call fastcc ptr @dynarray_alloc(i64 noundef %3, i64 noundef %62, i64 noundef %70)
  %72 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %73 = load ptr, ptr %72, align 8, !tbaa !31
  %74 = getelementptr inbounds nuw i8, ptr %71, i64 32
  store ptr %73, ptr %74, align 8, !tbaa !31
  %75 = getelementptr inbounds nuw i8, ptr %71, i64 40
  %76 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %77 = load i64, ptr %2, align 8, !tbaa !32
  %78 = shl i64 %77, 3
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %75, ptr nonnull align 1 %76, i64 %78, i1 false)
  %79 = getelementptr inbounds nuw i8, ptr %71, i64 8
  %80 = load i64, ptr %79, align 8, !tbaa !32
  %81 = shl i64 %80, 3
  %82 = getelementptr i8, ptr %71, i64 %81
  %83 = getelementptr i8, ptr %82, i64 71
  %84 = tail call align 32 ptr @llvm.ptrmask.p0.i64(ptr readonly %83, i64 -32)
  store ptr %84, ptr %71, align 8, !tbaa !31
  %85 = getelementptr inbounds nuw i8, ptr %71, i64 16
  store i64 %60, ptr %85, align 8, !tbaa !32
  %.not = icmp eq i64 %60, 0
  br i1 %.not, label %buchar_arc_elems_copyin_n.exit, label %86

86:                                               ; preds = %68
  %87 = load ptr, ptr %0, align 8, !tbaa !31
  %88 = load i64, ptr %61, align 8, !tbaa !32
  %89 = mul i64 %88, %60
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 32 %84, ptr align 1 %87, i64 %89, i1 false)
  %90 = load ptr, ptr %72, align 8, !tbaa !31
  %91 = load ptr, ptr %71, align 8, !tbaa !31
  %92 = load i64, ptr %61, align 8, !tbaa !32
  %.not.i = icmp eq ptr %90, null
  br i1 %.not.i, label %buchar_arc_elems_copyin_n.exit, label %body.i

body.i:                                           ; preds = %86, %body.i
  %j1.i = phi i64 [ %94, %body.i ], [ 0, %86 ]
  %93 = mul i64 %j1.i, %92
  %slot.i = getelementptr i8, ptr %91, i64 %93
  tail call void %90(i64 0, ptr %slot.i) #27
  %94 = add nuw nsw i64 %j1.i, 1
  %exitcond.not.i = icmp eq i64 %94, %60
  br i1 %exitcond.not.i, label %buchar_arc_elems_copyin_n.exit, label %body.i

buchar_arc_elems_copyin_n.exit:                   ; preds = %body.i, %86, %68
  ret ptr %71
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @bucle_arc_refcount(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #24 {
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
define dso_local noundef nonnull ptr @bucle_string_view_concat(ptr noundef readonly captures(none) %0, i64 noundef %1, ptr noundef readonly captures(none) %2, i64 noundef %3) local_unnamed_addr #19 {
  %5 = add i64 %3, %1
  %6 = add i64 %5, 1
  %7 = icmp slt i64 %6, 0
  br i1 %7, label %8, label %9

8:                                                ; preds = %4
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.111, i64 noundef %6) #27
  unreachable

9:                                                ; preds = %4
  %10 = tail call i64 @llvm.umax.i64(i64 %6, i64 1)
  %11 = tail call ptr @malloc(i64 noundef %10) #28
  %12 = icmp eq ptr %11, null
  br i1 %12, label %13, label %14

13:                                               ; preds = %9
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.111) #27
  unreachable

14:                                               ; preds = %9
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %11, ptr align 1 %0, i64 %1, i1 false)
  %15 = getelementptr inbounds i8, ptr %11, i64 %1
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %15, ptr align 1 %2, i64 %3, i1 false)
  %16 = getelementptr inbounds i8, ptr %11, i64 %5
  store i8 0, ptr %16, align 1, !tbaa !29
  %17 = tail call fastcc ptr @buchar_string_alloc(i64 noundef %5)
  %18 = getelementptr inbounds nuw i8, ptr %17, i64 16
  %19 = load ptr, ptr %18, align 8, !tbaa !24
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %19, ptr nonnull readonly align 1 %11, i64 %5, i1 false)
  %20 = load ptr, ptr %18, align 8, !tbaa !24
  %21 = getelementptr inbounds i8, ptr %20, i64 %5
  store i8 0, ptr %21, align 1, !tbaa !29
  store i64 %5, ptr %17, align 8, !tbaa !30
  tail call void @free(ptr noundef nonnull %11)
  ret ptr %17
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #23 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.127, ptr noundef nonnull @.str.122) #27
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.127, ptr noundef %0) #27
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.144)
  tail call void @exit(i32 noundef 1) #30
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #23 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.127, ptr noundef nonnull @.str.2.124) #27
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.127, ptr noundef %0) #27
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.127, ptr noundef nonnull @.str.3.125) #27
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.128, i64 noundef %1) #27
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.145)
  tail call void @exit(i32 noundef 1) #30
  unreachable
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i64 0, 2) i64 @buchar_variant_eq(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #13 {
  %3 = load i64, ptr %0, align 8, !tbaa !54
  %4 = load i64, ptr %1, align 8, !tbaa !54
  %5 = icmp eq i64 %3, %4
  br i1 %5, label %6, label %buchar_string_eq.exit

6:                                                ; preds = %2
  switch i64 %3, label %buchar_string_eq.exit [
    i64 0, label %7
    i64 1, label %13
    i64 2, label %19
    i64 3, label %31
  ]

7:                                                ; preds = %6
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %9 = load i64, ptr %8, align 8, !tbaa !37
  %10 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %11 = load i64, ptr %10, align 8, !tbaa !37
  %12 = icmp eq i64 %9, %11
  br label %buchar_string_eq.exit

13:                                               ; preds = %6
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %15 = load double, ptr %14, align 1
  %16 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %17 = load double, ptr %16, align 1
  %18 = fcmp oeq double %15, %17
  br label %buchar_string_eq.exit

19:                                               ; preds = %6
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %21 = load double, ptr %20, align 1
  %22 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %23 = load double, ptr %22, align 1
  %24 = fcmp oeq double %21, %23
  br i1 %24, label %25, label %buchar_string_eq.exit

25:                                               ; preds = %19
  %26 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %27 = load double, ptr %26, align 1
  %28 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %29 = load double, ptr %28, align 1
  %30 = fcmp oeq double %27, %29
  br label %buchar_string_eq.exit

31:                                               ; preds = %6
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %33 = load i64, ptr %32, align 8, !tbaa !37
  %34 = inttoptr i64 %33 to ptr
  %35 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %36 = load i64, ptr %35, align 8, !tbaa !37
  %37 = inttoptr i64 %36 to ptr
  %38 = load i64, ptr %34, align 8, !tbaa !30
  %39 = load i64, ptr %37, align 8, !tbaa !30
  %40 = icmp eq i64 %38, %39
  br i1 %40, label %41, label %buchar_string_eq.exit

41:                                               ; preds = %31
  %42 = getelementptr inbounds nuw i8, ptr %34, i64 16
  %43 = load ptr, ptr %42, align 8, !tbaa !24
  %44 = getelementptr inbounds nuw i8, ptr %37, i64 16
  %45 = load ptr, ptr %44, align 8, !tbaa !24
  %46 = tail call i32 @memcmp(ptr noundef %43, ptr noundef %45, i64 noundef %38)
  %47 = icmp eq i32 %46, 0
  br label %buchar_string_eq.exit

buchar_string_eq.exit:                            ; preds = %41, %31, %6, %19, %25, %2, %13, %7
  %.shrunk = phi i1 [ false, %6 ], [ %30, %25 ], [ %12, %7 ], [ %18, %13 ], [ false, %2 ], [ false, %19 ], [ %47, %41 ], [ false, %31 ]
  %48 = zext i1 %.shrunk to i64
  ret i64 %48
}

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #25

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #25

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #26

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #26

attributes #0 = { uwtable }
attributes #1 = { nofree nounwind uwtable }
attributes #2 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #3 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable }
attributes #4 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #5 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #6 = { nofree noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #7 = { mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #8 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #9 = { nofree nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #10 = { mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem0: none, target_mem1: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #11 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #12 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #13 = { mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #14 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: read) "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #15 = { mustprogress nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write) }
attributes #16 = { mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #17 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #18 = { mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #19 = { nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #20 = { nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #21 = { mustprogress nofree nounwind willreturn memory(readwrite, argmem: none, target_mem0: none, target_mem1: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #22 = { mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #23 = { cold nofree noreturn nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #24 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #25 = { nofree nounwind }
attributes #26 = { nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #27 = { nounwind }
attributes #28 = { allocsize(0) }
attributes #29 = { allocsize(1) }
attributes #30 = { cold noreturn nounwind }

!llvm.dbg.cu = !{!0, !2, !4, !6, !8, !10, !12}
!llvm.ident = !{!14}
!llvm.errno.tbaa = !{!15}
!llvm.module.flags = !{!19, !20, !21, !22, !23}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "languages/buchar/runtime\\buchar_rt.c", directory: ".")
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "languages/buchar/runtime\\buchar_complex_rt.c", directory: ".")
!4 = distinct !DICompileUnit(language: DW_LANG_C11, file: !5, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!5 = !DIFile(filename: "languages/buchar/runtime\\buchar_string_rt.c", directory: ".")
!6 = distinct !DICompileUnit(language: DW_LANG_C11, file: !7, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!7 = !DIFile(filename: "languages/buchar/runtime\\buchar_collections_rt.c", directory: ".")
!8 = distinct !DICompileUnit(language: DW_LANG_C11, file: !9, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!9 = !DIFile(filename: "src/compiler/backend/runtime/fragments\\bucle_string_rt.c", directory: ".")
!10 = distinct !DICompileUnit(language: DW_LANG_C11, file: !11, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!11 = !DIFile(filename: "src/compiler/backend/runtime/fragments\\bucle_oom_rt.c", directory: ".")
!12 = distinct !DICompileUnit(language: DW_LANG_C11, file: !13, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!13 = !DIFile(filename: "languages/buchar/runtime\\buchar_variant_rt.c", directory: ".")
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
!31 = !{!28, !28, i64 0}
!32 = !{!33, !33, i64 0}
!33 = !{!"_BitInt(64)", !17, i64 0}
!34 = !{}
!35 = !{i64 48}
!36 = !{i64 8}
!37 = !{!26, !26, i64 0}
!38 = !{!25, !26, i64 8}
!39 = distinct !{!39, !40, !41, !42, !43}
!40 = !{!"llvm.loop.mustprogress"}
!41 = !{!"llvm.loop.vectorize.width", i32 1}
!42 = !{!"llvm.loop.interleave.count", i32 1}
!43 = !{!"llvm.loop.unroll.runtime.disable"}
!44 = distinct !{!44, !45, !41, !42}
!45 = !{!"llvm.loop.unroll.disable"}
!46 = distinct !{!46, !40, !41, !42, !43}
!47 = distinct !{!47, !40, !48, !41, !42, !43}
!48 = !{!"llvm.loop.peeled.count", i32 1}
!49 = distinct !{!49, !40, !50, !43}
!50 = !{!"llvm.loop.isvectorized", i32 1}
!51 = distinct !{!51, !40, !43, !50}
!52 = distinct !{!52, !40, !41, !42, !43}
!53 = distinct !{!53, !45, !41, !42}
!54 = !{!55, !26, i64 0}
!55 = !{!"BucharVariant", !26, i64 0, !17, i64 8}
