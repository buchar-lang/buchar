; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@__bucle.src.8.integers = local_unnamed_addr global ptr null
@__bucle.src.5.reals = local_unnamed_addr global ptr null
@__bucle.src.6.values = local_unnamed_addr global ptr null
@__bucle.src.11.elementwise = local_unnamed_addr global ptr null
@__bucle.src.6.scaled = local_unnamed_addr global ptr null
@__bucle.src.7.divided = local_unnamed_addr global ptr null
@__bucle.src.11.destination = local_unnamed_addr global ptr null
@__bucle.src.7.backing = local_unnamed_addr global ptr null
@__bucle.src.4.twos = local_unnamed_addr global ptr null
@.str.lit.81 = private unnamed_addr constant [9 x i8] c"hadamard\00", align 1
@.str.lit.276 = private unnamed_addr constant [11 x i8] c"scale_into\00", align 1
@.str.lit.307 = private unnamed_addr constant [12 x i8] c"divide_into\00", align 1
@.str.lit.343 = private unnamed_addr constant [14 x i8] c"hadamard_into\00", align 1
@.str.lit.396 = private unnamed_addr constant [10 x i8] c"copy_into\00", align 1
@.str.lit.436 = private unnamed_addr constant [11 x i8] c"axpby_into\00", align 1
@.str.lit.605 = private unnamed_addr constant [4 x i8] c"dot\00", align 1
@.str.lit.606 = private unnamed_addr constant [15 x i8] c"second operand\00", align 1
@.str.lit.656 = private unnamed_addr constant [5 x i8] c"axpy\00", align 1
@.str.lit.657 = private unnamed_addr constant [12 x i8] c"destination\00", align 1
@.str.17 = private unnamed_addr constant [3 x i8] c"' \00", align 1
@.str.18 = private unnamed_addr constant [9 x i8] c" length \00", align 1
@.str.19 = private unnamed_addr constant [37 x i8] c" does not match the required length \00", align 1
@.str.1.41 = private unnamed_addr constant [3 x i8] c"%g\00", align 1
@.str.2.42 = private unnamed_addr constant [4 x i8] c"%+g\00", align 1
@kBucharDynArrayTypeId = internal unnamed_addr global i32 0, align 4
@kBucharDynArrayDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str.46, i64 40, ptr @buchar_dynarray_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str.46 = private unnamed_addr constant [9 x i8] c"dynarray\00", align 1
@.str.2.48 = private unnamed_addr constant [16 x i8] c"dynarray index \00", align 1
@.str.3.49 = private unnamed_addr constant [19 x i8] c" out of range [0, \00", align 1
@.str.129 = private unnamed_addr constant [34 x i8] c"runtime error: out of memory in '\00", align 1
@.str.3.132 = private unnamed_addr constant [15 x i8] c"' cannot hold \00", align 1
@.str.6.135 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat
@.bucle_arc_site = private unnamed_addr constant [18 x i8] c"ARC type registry\00", align 1
@pool_current_page = internal unnamed_addr global [17 x ptr] zeroinitializer, align 16
@.str.174 = private unnamed_addr constant [5 x i8] c"free\00", align 1
@pool_empty_count = internal unnamed_addr global i32 0, align 4
@pool_empty_pages = internal unnamed_addr global ptr null, align 8
@.str.1.175 = private unnamed_addr constant [8 x i8] c"realloc\00", align 1
@pool_partial_pages = internal unnamed_addr global [17 x ptr] zeroinitializer, align 16
@.str.2.176 = private unnamed_addr constant [17 x i8] c"runtime error: '\00", align 1
@.str.4.178 = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@str = private unnamed_addr constant [2 x i8] c")\00", align 1
@str.187 = private unnamed_addr constant [2 x i8] c"'\00", align 1
@str.188 = private unnamed_addr constant [10 x i8] c" elements\00", align 1
@str.189 = private unnamed_addr constant [52 x i8] c"' of a block the program allocator did not allocate\00", align 1

; Function Attrs: uwtable
define noundef i64 @main() local_unnamed_addr #0 {
entry:
  %0 = alloca double, align 8
  store ptr null, ptr @__bucle.src.8.integers, align 8
  %1 = alloca i64, align 8
  store ptr null, ptr @__bucle.src.5.reals, align 8
  %2 = alloca i64, align 8
  store ptr null, ptr @__bucle.src.6.values, align 8
  %3 = alloca i64, align 8
  store ptr null, ptr @__bucle.src.11.elementwise, align 8
  %4 = alloca i64, align 8
  store ptr null, ptr @__bucle.src.6.scaled, align 8
  %5 = alloca i64, align 8
  store ptr null, ptr @__bucle.src.7.divided, align 8
  %6 = alloca i64, align 8
  store ptr null, ptr @__bucle.src.11.destination, align 8
  %7 = alloca i64, align 8
  store ptr null, ptr @__bucle.src.7.backing, align 8
  %8 = alloca [2 x i64], align 8
  store ptr null, ptr @__bucle.src.4.twos, align 8
  %9 = alloca i64, align 8
  store i64 3, ptr %1, align 8
  %10 = call noundef nonnull align 8 dereferenceable(48) ptr @buchar_dynarray_new_shaped(i64 1, i64 8, ptr nonnull %1)
  %11 = load ptr, ptr %10, align 8, !tbaa !44
  %12 = getelementptr inbounds nuw i8, ptr %10, i64 24
  store i64 1, ptr %11, align 4
  %13 = load ptr, ptr %10, align 8, !tbaa !44
  %14 = load i64, ptr %12, align 8, !tbaa !46
  %15 = getelementptr inbounds i8, ptr %13, i64 %14
  store i64 2, ptr %15, align 4
  %16 = load ptr, ptr %10, align 8, !tbaa !44
  %17 = load i64, ptr %12, align 8, !tbaa !46
  %18 = shl i64 %17, 1
  %19 = getelementptr inbounds i8, ptr %16, i64 %18
  store i64 3, ptr %19, align 4
  store ptr %10, ptr @__bucle.src.8.integers, align 8
  store i64 3, ptr %2, align 8
  %20 = call noundef nonnull align 8 dereferenceable(48) ptr @buchar_dynarray_new_shaped(i64 1, i64 8, ptr nonnull %2)
  %21 = load ptr, ptr %20, align 8, !tbaa !44
  %22 = getelementptr inbounds nuw i8, ptr %20, i64 24
  store double 5.000000e-01, ptr %21, align 8
  %23 = load ptr, ptr %20, align 8, !tbaa !44
  %24 = load i64, ptr %22, align 8, !tbaa !46
  %25 = getelementptr inbounds i8, ptr %23, i64 %24
  store double 1.500000e+00, ptr %25, align 8
  %26 = load ptr, ptr %20, align 8, !tbaa !44
  %27 = load i64, ptr %22, align 8, !tbaa !46
  %28 = shl i64 %27, 1
  %29 = getelementptr inbounds i8, ptr %26, i64 %28
  store double 2.500000e+00, ptr %29, align 8
  store ptr %20, ptr @__bucle.src.5.reals, align 8
  store i64 3, ptr %3, align 8
  %30 = call noundef nonnull align 8 dereferenceable(48) ptr @buchar_dynarray_new_shaped(i64 1, i64 16, ptr nonnull %3)
  %31 = load ptr, ptr %30, align 8, !tbaa !44
  %32 = getelementptr inbounds nuw i8, ptr %30, i64 24
  store <2 x double> splat (double 1.000000e+00), ptr %31, align 8
  %33 = load ptr, ptr %30, align 8, !tbaa !44
  %34 = load i64, ptr %32, align 8, !tbaa !46
  %35 = getelementptr inbounds i8, ptr %33, i64 %34
  store <2 x double> <double 2.000000e+00, double -1.000000e+00>, ptr %35, align 8
  %36 = load ptr, ptr %30, align 8, !tbaa !44
  %37 = load i64, ptr %32, align 8, !tbaa !46
  %38 = shl i64 %37, 1
  %39 = getelementptr inbounds i8, ptr %36, i64 %38
  store <2 x double> <double 0.000000e+00, double 1.000000e+00>, ptr %39, align 8
  store ptr %30, ptr @__bucle.src.6.values, align 8
  %40 = load ptr, ptr @__bucle.src.5.reals, align 8
  %41 = getelementptr inbounds nuw i8, ptr %40, i64 40
  %42 = load i64, ptr %41, align 8, !tbaa !46
  %43 = getelementptr inbounds nuw i8, ptr %30, i64 40
  %44 = load i64, ptr %43, align 8, !tbaa !46
  %.not = icmp eq i64 %44, %42
  br i1 %.not, label %linalg.extent.ok1, label %linalg.extent.err0

linalg.extent.err0:                               ; preds = %entry
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.81, ptr nonnull @.str.lit.606, i64 %42, i64 %44)
  unreachable

linalg.extent.ok1:                                ; preds = %entry
  store i64 %42, ptr %4, align 8
  %45 = call noundef nonnull align 8 dereferenceable(48) ptr @buchar_dynarray_new_shaped(i64 1, i64 16, ptr nonnull %4)
  %46 = load ptr, ptr %45, align 8, !tbaa !44
  %47 = load ptr, ptr %40, align 8, !tbaa !44
  %48 = load ptr, ptr %30, align 8, !tbaa !44
  %49 = icmp sgt i64 %42, 0
  br i1 %49, label %.preheader.i, label %buchar_linalg_hadamard_c128.exit

.preheader.i:                                     ; preds = %linalg.extent.ok1, %.preheader.i
  %50 = phi i64 [ %64, %.preheader.i ], [ 0, %linalg.extent.ok1 ]
  %51 = getelementptr inbounds nuw { double, double }, ptr %46, i64 %50
  %52 = getelementptr inbounds nuw double, ptr %47, i64 %50
  %53 = load double, ptr %52, align 8, !tbaa !48, !noalias !50
  %54 = getelementptr inbounds nuw { double, double }, ptr %48, i64 %50
  %55 = load <2 x double>, ptr %54, align 8, !tbaa !48
  %56 = insertelement <2 x double> poison, double %53, i64 0
  %57 = shufflevector <2 x double> %56, <2 x double> poison, <2 x i32> zeroinitializer
  %58 = fmul <2 x double> %57, %55
  %59 = fmul <2 x double> %55, zeroinitializer
  %60 = shufflevector <2 x double> %59, <2 x double> poison, <2 x i32> <i32 1, i32 0>
  %61 = fsub <2 x double> %58, %60
  %62 = fadd <2 x double> %58, %60
  %63 = shufflevector <2 x double> %61, <2 x double> %62, <2 x i32> <i32 0, i32 3>
  store <2 x double> %63, ptr %51, align 8, !tbaa !48
  %64 = add nuw nsw i64 %50, 1
  %65 = icmp eq i64 %64, %42
  br i1 %65, label %buchar_linalg_hadamard_c128.exit, label %.preheader.i, !llvm.loop !53

buchar_linalg_hadamard_c128.exit:                 ; preds = %.preheader.i, %linalg.extent.ok1
  store ptr %45, ptr @__bucle.src.11.elementwise, align 8
  %66 = load ptr, ptr @__bucle.src.8.integers, align 8
  %67 = getelementptr inbounds nuw i8, ptr %66, i64 40
  %68 = load i64, ptr %67, align 8, !tbaa !46
  store i64 %68, ptr %5, align 8
  %69 = call noundef nonnull align 8 dereferenceable(48) ptr @buchar_dynarray_new_shaped(i64 1, i64 16, ptr nonnull %5)
  %70 = load ptr, ptr %69, align 8, !tbaa !44
  %71 = load ptr, ptr %66, align 8, !tbaa !44
  %72 = icmp sgt i64 %68, 0
  br i1 %72, label %73, label %buchar_linalg_scale_c128.exit

73:                                               ; preds = %buchar_linalg_hadamard_c128.exit
  %74 = and i64 %68, 1
  %75 = icmp eq i64 %68, 1
  br i1 %75, label %80, label %76

76:                                               ; preds = %73
  %77 = and i64 %68, 9223372036854775806
  br label %88

78:                                               ; preds = %88
  %79 = icmp eq i64 %74, 0
  br i1 %79, label %buchar_linalg_scale_c128.exit, label %80

80:                                               ; preds = %78, %73
  %81 = phi i64 [ 0, %73 ], [ %77, %78 ]
  %82 = getelementptr inbounds nuw { double, double }, ptr %70, i64 %81
  %83 = getelementptr inbounds nuw i64, ptr %71, i64 %81
  %84 = load i64, ptr %83, align 8, !tbaa !58, !noalias !60
  %85 = sitofp i64 %84 to double
  %86 = tail call double @llvm.copysign.f64(double 0.000000e+00, double %85)
  store double %86, ptr %82, align 8, !tbaa !48
  %87 = getelementptr inbounds nuw i8, ptr %82, i64 8
  store double %85, ptr %87, align 8, !tbaa !48
  br label %buchar_linalg_scale_c128.exit

88:                                               ; preds = %88, %76
  %89 = phi i64 [ 0, %76 ], [ %103, %88 ]
  %90 = getelementptr inbounds { double, double }, ptr %70, i64 %89
  %91 = getelementptr inbounds i64, ptr %71, i64 %89
  %92 = load i64, ptr %91, align 8, !tbaa !58, !noalias !60
  %93 = sitofp i64 %92 to double
  %94 = tail call double @llvm.copysign.f64(double 0.000000e+00, double %93)
  store double %94, ptr %90, align 8, !tbaa !48
  %95 = getelementptr inbounds nuw i8, ptr %90, i64 8
  store double %93, ptr %95, align 8, !tbaa !48
  %96 = or disjoint i64 %89, 1
  %97 = getelementptr inbounds { double, double }, ptr %70, i64 %96
  %98 = getelementptr inbounds i64, ptr %71, i64 %96
  %99 = load i64, ptr %98, align 8, !tbaa !58, !noalias !60
  %100 = sitofp i64 %99 to double
  %101 = tail call double @llvm.copysign.f64(double 0.000000e+00, double %100)
  store double %101, ptr %97, align 8, !tbaa !48
  %102 = getelementptr inbounds nuw i8, ptr %97, i64 8
  store double %100, ptr %102, align 8, !tbaa !48
  %103 = add nuw i64 %89, 2
  %104 = icmp eq i64 %103, %77
  br i1 %104, label %78, label %88, !llvm.loop !63

buchar_linalg_scale_c128.exit:                    ; preds = %buchar_linalg_hadamard_c128.exit, %78, %80
  store ptr %69, ptr @__bucle.src.6.scaled, align 8
  %105 = load ptr, ptr @__bucle.src.6.values, align 8
  %106 = getelementptr inbounds nuw i8, ptr %105, i64 40
  %107 = load i64, ptr %106, align 8, !tbaa !46
  store i64 %107, ptr %6, align 8
  %108 = call noundef nonnull align 8 dereferenceable(48) ptr @buchar_dynarray_new_shaped(i64 1, i64 16, ptr nonnull %6)
  %109 = load ptr, ptr %108, align 8, !tbaa !44
  %110 = load ptr, ptr %105, align 8, !tbaa !44
  %111 = icmp sgt i64 %107, 0
  br i1 %111, label %.preheader549, label %buchar_linalg_divide_c128.exit

.preheader549:                                    ; preds = %buchar_linalg_scale_c128.exit, %.preheader549
  %112 = phi i64 [ %123, %.preheader549 ], [ 0, %buchar_linalg_scale_c128.exit ]
  %113 = getelementptr inbounds nuw { double, double }, ptr %109, i64 %112
  %114 = getelementptr inbounds nuw { double, double }, ptr %110, i64 %112
  %115 = getelementptr inbounds nuw i8, ptr %114, i64 8
  %116 = load double, ptr %115, align 8, !tbaa !48
  %117 = load double, ptr %114, align 8, !tbaa !48
  %118 = fsub double %116, %117
  %119 = fadd double %116, %117
  %120 = insertelement <2 x double> poison, double %119, i64 0
  %121 = insertelement <2 x double> %120, double %118, i64 1
  %122 = fmul <2 x double> %121, splat (double 5.000000e-01)
  store <2 x double> %122, ptr %113, align 8, !tbaa !48
  %123 = add nuw nsw i64 %112, 1
  %124 = icmp eq i64 %123, %107
  br i1 %124, label %buchar_linalg_divide_c128.exit, label %.preheader549, !llvm.loop !64

buchar_linalg_divide_c128.exit:                   ; preds = %.preheader549, %buchar_linalg_scale_c128.exit
  store ptr %108, ptr @__bucle.src.7.divided, align 8
  %125 = load ptr, ptr @__bucle.src.11.elementwise, align 8, !tbaa !44, !nonnull !65, !dereferenceable !66, !align !67, !noundef !65
  %126 = getelementptr inbounds nuw i8, ptr %125, i64 40
  %127 = load i64, ptr %126, align 8, !tbaa !46
  %128 = icmp sgt i64 %127, 0
  br i1 %128, label %buchar_dynarray_addr1.exit, label %129

129:                                              ; preds = %buchar_linalg_divide_c128.exit
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 0, i64 noundef %127)
  unreachable

buchar_dynarray_addr1.exit:                       ; preds = %buchar_linalg_divide_c128.exit
  %130 = load ptr, ptr %125, align 8, !tbaa !44
  %.unpack = load double, ptr %130, align 8
  %.elt285 = getelementptr inbounds nuw i8, ptr %130, i64 8
  %.unpack286 = load double, ptr %.elt285, align 8
  %131 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack) #26
  %132 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack286) #26
  %putchar.i = tail call i32 @putchar(i32 105)
  %putchar.i343 = tail call i32 @putchar(i32 10)
  %133 = load ptr, ptr @__bucle.src.11.elementwise, align 8, !tbaa !44, !nonnull !65, !dereferenceable !66, !align !67, !noundef !65
  %134 = getelementptr inbounds nuw i8, ptr %133, i64 40
  %135 = load i64, ptr %134, align 8, !tbaa !46
  %136 = icmp sgt i64 %135, 2
  br i1 %136, label %buchar_dynarray_addr1.exit344, label %137

137:                                              ; preds = %buchar_dynarray_addr1.exit
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 2, i64 noundef %135)
  unreachable

buchar_dynarray_addr1.exit344:                    ; preds = %buchar_dynarray_addr1.exit
  %138 = load ptr, ptr %133, align 8, !tbaa !44
  %139 = getelementptr inbounds nuw i8, ptr %133, i64 24
  %140 = load i64, ptr %139, align 8, !tbaa !46
  %141 = shl i64 %140, 1
  %142 = getelementptr inbounds i8, ptr %138, i64 %141
  %.unpack287 = load double, ptr %142, align 8
  %.elt288 = getelementptr inbounds nuw i8, ptr %142, i64 8
  %.unpack289 = load double, ptr %.elt288, align 8
  %143 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack287) #26
  %144 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack289) #26
  %putchar.i345 = tail call i32 @putchar(i32 105)
  %putchar.i346 = tail call i32 @putchar(i32 10)
  %145 = load ptr, ptr @__bucle.src.6.scaled, align 8, !tbaa !44, !nonnull !65, !dereferenceable !66, !align !67, !noundef !65
  %146 = getelementptr inbounds nuw i8, ptr %145, i64 40
  %147 = load i64, ptr %146, align 8, !tbaa !46
  %148 = icmp sgt i64 %147, 2
  br i1 %148, label %buchar_dynarray_addr1.exit347, label %149

149:                                              ; preds = %buchar_dynarray_addr1.exit344
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 2, i64 noundef %147)
  unreachable

buchar_dynarray_addr1.exit347:                    ; preds = %buchar_dynarray_addr1.exit344
  %150 = load ptr, ptr %145, align 8, !tbaa !44
  %151 = getelementptr inbounds nuw i8, ptr %145, i64 24
  %152 = load i64, ptr %151, align 8, !tbaa !46
  %153 = shl i64 %152, 1
  %154 = getelementptr inbounds i8, ptr %150, i64 %153
  %.unpack290 = load double, ptr %154, align 8
  %.elt291 = getelementptr inbounds nuw i8, ptr %154, i64 8
  %.unpack292 = load double, ptr %.elt291, align 8
  %155 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack290) #26
  %156 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack292) #26
  %putchar.i348 = tail call i32 @putchar(i32 105)
  %putchar.i349 = tail call i32 @putchar(i32 10)
  %157 = load ptr, ptr @__bucle.src.7.divided, align 8, !tbaa !44, !nonnull !65, !dereferenceable !66, !align !67, !noundef !65
  %158 = getelementptr inbounds nuw i8, ptr %157, i64 40
  %159 = load i64, ptr %158, align 8, !tbaa !46
  %160 = icmp sgt i64 %159, 0
  br i1 %160, label %buchar_dynarray_addr1.exit350, label %161

161:                                              ; preds = %buchar_dynarray_addr1.exit347
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 0, i64 noundef %159)
  unreachable

buchar_dynarray_addr1.exit350:                    ; preds = %buchar_dynarray_addr1.exit347
  %162 = load ptr, ptr %157, align 8, !tbaa !44
  %.unpack293 = load double, ptr %162, align 8
  %.elt294 = getelementptr inbounds nuw i8, ptr %162, i64 8
  %.unpack295 = load double, ptr %.elt294, align 8
  %163 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack293) #26
  %164 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack295) #26
  %putchar.i351 = tail call i32 @putchar(i32 105)
  %putchar.i352 = tail call i32 @putchar(i32 10)
  store i64 3, ptr %7, align 8
  %165 = call noundef nonnull align 8 dereferenceable(48) ptr @buchar_dynarray_new_shaped(i64 1, i64 16, ptr nonnull %7)
  %166 = load ptr, ptr %165, align 8, !tbaa !44
  %167 = getelementptr inbounds nuw i8, ptr %165, i64 24
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %166, i8 0, i64 16, i1 false)
  %168 = load ptr, ptr %165, align 8, !tbaa !44
  %169 = load i64, ptr %167, align 8, !tbaa !46
  %170 = getelementptr inbounds i8, ptr %168, i64 %169
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %170, i8 0, i64 16, i1 false)
  %171 = load ptr, ptr %165, align 8, !tbaa !44
  %172 = load i64, ptr %167, align 8, !tbaa !46
  %173 = shl i64 %172, 1
  %174 = getelementptr inbounds i8, ptr %171, i64 %173
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %174, i8 0, i64 16, i1 false)
  store ptr %165, ptr @__bucle.src.11.destination, align 8
  %175 = load ptr, ptr @__bucle.src.8.integers, align 8
  %176 = getelementptr inbounds nuw i8, ptr %175, i64 40
  %177 = load i64, ptr %176, align 8, !tbaa !46
  %178 = getelementptr inbounds nuw i8, ptr %165, i64 40
  %179 = load i64, ptr %178, align 8, !tbaa !46
  %.not299 = icmp eq i64 %179, %177
  br i1 %.not299, label %linalg.extent.ok3, label %linalg.extent.err2

linalg.extent.err2:                               ; preds = %buchar_dynarray_addr1.exit350
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.656, ptr nonnull @.str.lit.657, i64 %177, i64 %179)
  unreachable

linalg.extent.ok3:                                ; preds = %buchar_dynarray_addr1.exit350
  %180 = load ptr, ptr %165, align 8, !tbaa !44
  %181 = load ptr, ptr %175, align 8, !tbaa !44
  %182 = icmp sgt i64 %177, 0
  br i1 %182, label %.preheader548, label %buchar_linalg_axpy_c128.exit.thread

.preheader548:                                    ; preds = %linalg.extent.ok3, %.preheader548
  %183 = phi i64 [ %194, %.preheader548 ], [ 0, %linalg.extent.ok3 ]
  %184 = getelementptr inbounds nuw { double, double }, ptr %180, i64 %183
  %185 = getelementptr inbounds nuw i64, ptr %181, i64 %183
  %186 = load i64, ptr %185, align 8, !tbaa !58, !noalias !68
  %187 = sitofp i64 %186 to double
  %188 = insertelement <2 x double> poison, double %187, i64 0
  %189 = shufflevector <2 x double> %188, <2 x double> poison, <2 x i32> zeroinitializer
  %190 = fmul <2 x double> %189, <double 0.000000e+00, double 1.000000e+00>
  %191 = fadd <2 x double> %190, <double -0.000000e+00, double 0.000000e+00>
  %192 = load <2 x double>, ptr %184, align 8, !tbaa !48
  %193 = fadd <2 x double> %192, %191
  store <2 x double> %193, ptr %184, align 8, !tbaa !48
  %194 = add nuw nsw i64 %183, 1
  %195 = icmp eq i64 %194, %177
  br i1 %195, label %buchar_linalg_axpy_c128.exit, label %.preheader548, !llvm.loop !71

buchar_linalg_axpy_c128.exit:                     ; preds = %.preheader548
  %196 = icmp samesign ugt i64 %177, 2
  br i1 %196, label %buchar_dynarray_addr1.exit354, label %buchar_linalg_axpy_c128.exit.thread

buchar_linalg_axpy_c128.exit.thread:              ; preds = %linalg.extent.ok3, %buchar_linalg_axpy_c128.exit
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 2, i64 noundef %177)
  unreachable

buchar_dynarray_addr1.exit354:                    ; preds = %buchar_linalg_axpy_c128.exit
  %197 = load i64, ptr %167, align 8, !tbaa !46
  %198 = shl i64 %197, 1
  %199 = getelementptr inbounds i8, ptr %180, i64 %198
  %.unpack300 = load double, ptr %199, align 8
  %.elt301 = getelementptr inbounds nuw i8, ptr %199, i64 8
  %.unpack302 = load double, ptr %.elt301, align 8
  %200 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack300) #26
  %201 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack302) #26
  %putchar.i355 = tail call i32 @putchar(i32 105)
  %putchar.i356 = tail call i32 @putchar(i32 10)
  %202 = load ptr, ptr @__bucle.src.5.reals, align 8
  %203 = load ptr, ptr @__bucle.src.11.destination, align 8, !tbaa !44
  %204 = getelementptr inbounds nuw i8, ptr %202, i64 40
  %205 = load i64, ptr %204, align 8, !tbaa !46
  %206 = getelementptr inbounds nuw i8, ptr %203, i64 40
  %207 = load i64, ptr %206, align 8, !tbaa !46
  %.not303 = icmp eq i64 %207, %205
  br i1 %.not303, label %linalg.extent.ok5, label %linalg.extent.err4

linalg.extent.err4:                               ; preds = %buchar_dynarray_addr1.exit354
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.276, ptr nonnull @.str.lit.657, i64 %205, i64 %207)
  unreachable

linalg.extent.ok5:                                ; preds = %buchar_dynarray_addr1.exit354
  %208 = load ptr, ptr %203, align 8, !tbaa !44
  %209 = getelementptr inbounds nuw i8, ptr %203, i64 24
  %210 = load ptr, ptr %202, align 8, !tbaa !44
  %211 = icmp sgt i64 %205, 0
  br i1 %211, label %212, label %buchar_linalg_scale_c128.exit357.thread597

212:                                              ; preds = %linalg.extent.ok5
  %213 = and i64 %205, 1
  %214 = icmp eq i64 %205, 1
  br i1 %214, label %buchar_linalg_scale_c128.exit357.thread597.critedge, label %215

215:                                              ; preds = %212
  %216 = and i64 %205, 9223372036854775806
  br label %219

217:                                              ; preds = %219
  %218 = icmp eq i64 %213, 0
  br i1 %218, label %buchar_dynarray_addr1.exit358, label %buchar_linalg_scale_c128.exit357

219:                                              ; preds = %219, %215
  %220 = phi i64 [ 0, %215 ], [ %234, %219 ]
  %221 = getelementptr inbounds { double, double }, ptr %208, i64 %220
  %222 = getelementptr inbounds double, ptr %210, i64 %220
  %223 = load double, ptr %222, align 8, !tbaa !48, !noalias !72
  %224 = fmul double %223, 0.000000e+00
  %225 = fadd double %223, 0.000000e+00
  store double %224, ptr %221, align 8, !tbaa !48
  %226 = getelementptr inbounds nuw i8, ptr %221, i64 8
  store double %225, ptr %226, align 8, !tbaa !48
  %227 = or disjoint i64 %220, 1
  %228 = getelementptr inbounds { double, double }, ptr %208, i64 %227
  %229 = getelementptr inbounds double, ptr %210, i64 %227
  %230 = load double, ptr %229, align 8, !tbaa !48, !noalias !72
  %231 = fmul double %230, 0.000000e+00
  %232 = fadd double %230, 0.000000e+00
  store double %231, ptr %228, align 8, !tbaa !48
  %233 = getelementptr inbounds nuw i8, ptr %228, i64 8
  store double %232, ptr %233, align 8, !tbaa !48
  %234 = add nuw i64 %220, 2
  %235 = icmp eq i64 %234, %216
  br i1 %235, label %217, label %219, !llvm.loop !63

buchar_linalg_scale_c128.exit357:                 ; preds = %217
  %236 = getelementptr inbounds nuw { double, double }, ptr %208, i64 %216
  %237 = getelementptr inbounds nuw double, ptr %210, i64 %216
  %238 = load double, ptr %237, align 8, !tbaa !48, !noalias !72
  %239 = fmul double %238, 0.000000e+00
  %240 = fadd double %238, 0.000000e+00
  store double %239, ptr %236, align 8, !tbaa !48
  %241 = getelementptr inbounds nuw i8, ptr %236, i64 8
  store double %240, ptr %241, align 8, !tbaa !48
  br label %buchar_dynarray_addr1.exit358

buchar_linalg_scale_c128.exit357.thread597.critedge: ; preds = %212
  %242 = load double, ptr %210, align 8, !tbaa !48, !noalias !72
  %243 = fmul double %242, 0.000000e+00
  %244 = fadd double %242, 0.000000e+00
  store double %243, ptr %208, align 8, !tbaa !48
  %245 = getelementptr inbounds nuw i8, ptr %208, i64 8
  store double %244, ptr %245, align 8, !tbaa !48
  br label %buchar_linalg_scale_c128.exit357.thread597

buchar_linalg_scale_c128.exit357.thread597:       ; preds = %buchar_linalg_scale_c128.exit357.thread597.critedge, %linalg.extent.ok5
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 1, i64 noundef %205)
  unreachable

buchar_dynarray_addr1.exit358:                    ; preds = %buchar_linalg_scale_c128.exit357, %217
  %246 = load i64, ptr %209, align 8, !tbaa !46
  %247 = getelementptr inbounds i8, ptr %208, i64 %246
  %.unpack304 = load double, ptr %247, align 8
  %.elt305 = getelementptr inbounds nuw i8, ptr %247, i64 8
  %.unpack306 = load double, ptr %.elt305, align 8
  %248 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack304) #26
  %249 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack306) #26
  %putchar.i359 = tail call i32 @putchar(i32 105)
  %putchar.i360 = tail call i32 @putchar(i32 10)
  %250 = load ptr, ptr @__bucle.src.6.values, align 8
  %251 = load ptr, ptr @__bucle.src.11.destination, align 8, !tbaa !44
  %252 = getelementptr inbounds nuw i8, ptr %250, i64 40
  %253 = load i64, ptr %252, align 8, !tbaa !46
  %254 = getelementptr inbounds nuw i8, ptr %251, i64 40
  %255 = load i64, ptr %254, align 8, !tbaa !46
  %.not307 = icmp eq i64 %255, %253
  br i1 %.not307, label %linalg.extent.ok7, label %linalg.extent.err6

linalg.extent.err6:                               ; preds = %buchar_dynarray_addr1.exit358
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.307, ptr nonnull @.str.lit.657, i64 %253, i64 %255)
  unreachable

linalg.extent.ok7:                                ; preds = %buchar_dynarray_addr1.exit358
  %256 = load ptr, ptr %251, align 8, !tbaa !44
  %257 = getelementptr inbounds nuw i8, ptr %251, i64 24
  %258 = load ptr, ptr %250, align 8, !tbaa !44
  %259 = icmp sgt i64 %253, 0
  br i1 %259, label %.preheader547, label %buchar_linalg_divide_c128.exit365.thread

.preheader547:                                    ; preds = %linalg.extent.ok7, %.preheader547
  %260 = phi i64 [ %270, %.preheader547 ], [ 0, %linalg.extent.ok7 ]
  %261 = getelementptr inbounds nuw { double, double }, ptr %256, i64 %260
  %262 = getelementptr inbounds nuw { double, double }, ptr %258, i64 %260
  %263 = load <2 x double>, ptr %262, align 8, !tbaa !48
  %264 = fmul <2 x double> %263, zeroinitializer
  %265 = shufflevector <2 x double> %264, <2 x double> poison, <2 x i32> <i32 1, i32 0>
  %266 = fadd <2 x double> %263, %265
  %267 = fsub <2 x double> %263, %265
  %268 = shufflevector <2 x double> %266, <2 x double> %267, <2 x i32> <i32 0, i32 3>
  %269 = fmul <2 x double> %268, splat (double 5.000000e-01)
  store <2 x double> %269, ptr %261, align 8, !tbaa !48
  %270 = add nuw nsw i64 %260, 1
  %271 = icmp eq i64 %270, %253
  br i1 %271, label %buchar_linalg_divide_c128.exit365, label %.preheader547, !llvm.loop !64

buchar_linalg_divide_c128.exit365:                ; preds = %.preheader547
  %.not601 = icmp eq i64 %253, 1
  br i1 %.not601, label %buchar_linalg_divide_c128.exit365.thread, label %buchar_dynarray_addr1.exit366

buchar_linalg_divide_c128.exit365.thread:         ; preds = %linalg.extent.ok7, %buchar_linalg_divide_c128.exit365
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 1, i64 noundef %253)
  unreachable

buchar_dynarray_addr1.exit366:                    ; preds = %buchar_linalg_divide_c128.exit365
  %272 = load i64, ptr %257, align 8, !tbaa !46
  %273 = getelementptr inbounds i8, ptr %256, i64 %272
  %.unpack308 = load double, ptr %273, align 8
  %.elt309 = getelementptr inbounds nuw i8, ptr %273, i64 8
  %.unpack310 = load double, ptr %.elt309, align 8
  %274 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack308) #26
  %275 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack310) #26
  %putchar.i367 = tail call i32 @putchar(i32 105)
  %putchar.i368 = tail call i32 @putchar(i32 10)
  %276 = load ptr, ptr @__bucle.src.8.integers, align 8
  %277 = load ptr, ptr @__bucle.src.6.values, align 8
  %278 = load ptr, ptr @__bucle.src.11.destination, align 8, !tbaa !44
  %279 = getelementptr inbounds nuw i8, ptr %276, i64 40
  %280 = load i64, ptr %279, align 8, !tbaa !46
  %281 = getelementptr inbounds nuw i8, ptr %277, i64 40
  %282 = load i64, ptr %281, align 8, !tbaa !46
  %.not311 = icmp eq i64 %282, %280
  br i1 %.not311, label %linalg.extent.ok9, label %linalg.extent.err8

linalg.extent.err8:                               ; preds = %buchar_dynarray_addr1.exit366
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.343, ptr nonnull @.str.lit.606, i64 %280, i64 %282)
  unreachable

linalg.extent.ok9:                                ; preds = %buchar_dynarray_addr1.exit366
  %283 = getelementptr inbounds nuw i8, ptr %278, i64 40
  %284 = load i64, ptr %283, align 8, !tbaa !46
  %.not312 = icmp eq i64 %284, %280
  br i1 %.not312, label %linalg.extent.ok11, label %linalg.extent.err10

linalg.extent.err10:                              ; preds = %linalg.extent.ok9
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.343, ptr nonnull @.str.lit.657, i64 %280, i64 %284)
  unreachable

linalg.extent.ok11:                               ; preds = %linalg.extent.ok9
  %285 = load ptr, ptr %278, align 8, !tbaa !44
  %286 = getelementptr inbounds nuw i8, ptr %278, i64 24
  %287 = load ptr, ptr %276, align 8, !tbaa !44
  %288 = load ptr, ptr %277, align 8, !tbaa !44
  %289 = icmp sgt i64 %280, 0
  br i1 %289, label %.preheader.i370, label %buchar_linalg_hadamard_c128.exit372.thread

.preheader.i370:                                  ; preds = %linalg.extent.ok11, %.preheader.i370
  %290 = phi i64 [ %305, %.preheader.i370 ], [ 0, %linalg.extent.ok11 ]
  %291 = getelementptr inbounds nuw { double, double }, ptr %285, i64 %290
  %292 = getelementptr inbounds nuw i64, ptr %287, i64 %290
  %293 = load i64, ptr %292, align 8, !tbaa !58, !noalias !75
  %294 = sitofp i64 %293 to double
  %295 = getelementptr inbounds nuw { double, double }, ptr %288, i64 %290
  %296 = load <2 x double>, ptr %295, align 8, !tbaa !48
  %297 = insertelement <2 x double> poison, double %294, i64 0
  %298 = shufflevector <2 x double> %297, <2 x double> poison, <2 x i32> zeroinitializer
  %299 = fmul <2 x double> %296, %298
  %300 = fmul <2 x double> %296, zeroinitializer
  %301 = shufflevector <2 x double> %300, <2 x double> poison, <2 x i32> <i32 1, i32 0>
  %302 = fsub <2 x double> %299, %301
  %303 = fadd <2 x double> %299, %301
  %304 = shufflevector <2 x double> %302, <2 x double> %303, <2 x i32> <i32 0, i32 3>
  store <2 x double> %304, ptr %291, align 8, !tbaa !48
  %305 = add nuw nsw i64 %290, 1
  %306 = icmp eq i64 %305, %280
  br i1 %306, label %buchar_linalg_hadamard_c128.exit372, label %.preheader.i370, !llvm.loop !53

buchar_linalg_hadamard_c128.exit372:              ; preds = %.preheader.i370
  %307 = icmp samesign ugt i64 %280, 2
  br i1 %307, label %buchar_dynarray_addr1.exit373, label %buchar_linalg_hadamard_c128.exit372.thread

buchar_linalg_hadamard_c128.exit372.thread:       ; preds = %linalg.extent.ok11, %buchar_linalg_hadamard_c128.exit372
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 2, i64 noundef %280)
  unreachable

buchar_dynarray_addr1.exit373:                    ; preds = %buchar_linalg_hadamard_c128.exit372
  %308 = load i64, ptr %286, align 8, !tbaa !46
  %309 = shl i64 %308, 1
  %310 = getelementptr inbounds i8, ptr %285, i64 %309
  %.unpack313 = load double, ptr %310, align 8
  %.elt314 = getelementptr inbounds nuw i8, ptr %310, i64 8
  %.unpack315 = load double, ptr %.elt314, align 8
  %311 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack313) #26
  %312 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack315) #26
  %putchar.i374 = tail call i32 @putchar(i32 105)
  %putchar.i375 = tail call i32 @putchar(i32 10)
  %313 = load ptr, ptr @__bucle.src.11.destination, align 8, !tbaa !44
  %314 = getelementptr inbounds nuw i8, ptr %313, i64 40
  %315 = load i64, ptr %314, align 8, !tbaa !46
  store double 2.500000e+00, ptr %0, align 8
  %316 = load ptr, ptr %313, align 8, !tbaa !44
  call void @buchar_linalg_fill_c128(ptr %316, i64 1, ptr nonnull %0, i64 1, i64 %315)
  %317 = load ptr, ptr @__bucle.src.11.destination, align 8, !tbaa !44, !nonnull !65, !dereferenceable !66, !align !67, !noundef !65
  %318 = getelementptr inbounds nuw i8, ptr %317, i64 40
  %319 = load i64, ptr %318, align 8, !tbaa !46
  %320 = icmp sgt i64 %319, 0
  br i1 %320, label %buchar_dynarray_addr1.exit376, label %321

321:                                              ; preds = %buchar_dynarray_addr1.exit373
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 0, i64 noundef %319)
  unreachable

buchar_dynarray_addr1.exit376:                    ; preds = %buchar_dynarray_addr1.exit373
  %322 = load ptr, ptr %317, align 8, !tbaa !44
  %.unpack316 = load double, ptr %322, align 8
  %.elt317 = getelementptr inbounds nuw i8, ptr %322, i64 8
  %.unpack318 = load double, ptr %.elt317, align 8
  %323 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack316) #26
  %324 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack318) #26
  %putchar.i377 = tail call i32 @putchar(i32 105)
  %putchar.i378 = tail call i32 @putchar(i32 10)
  %325 = load ptr, ptr @__bucle.src.8.integers, align 8
  %326 = load ptr, ptr @__bucle.src.11.destination, align 8, !tbaa !44
  %327 = getelementptr inbounds nuw i8, ptr %325, i64 40
  %328 = load i64, ptr %327, align 8, !tbaa !46
  %329 = getelementptr inbounds nuw i8, ptr %326, i64 40
  %330 = load i64, ptr %329, align 8, !tbaa !46
  %.not319 = icmp eq i64 %330, %328
  br i1 %.not319, label %linalg.extent.ok13, label %linalg.extent.err12

linalg.extent.err12:                              ; preds = %buchar_dynarray_addr1.exit376
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.396, ptr nonnull @.str.lit.657, i64 %328, i64 %330)
  unreachable

linalg.extent.ok13:                               ; preds = %buchar_dynarray_addr1.exit376
  %331 = load ptr, ptr %326, align 8, !tbaa !44
  %332 = getelementptr inbounds nuw i8, ptr %326, i64 24
  %333 = load ptr, ptr %325, align 8, !tbaa !44
  %334 = icmp sgt i64 %328, 0
  br i1 %334, label %335, label %buchar_linalg_copy_c128.exit.thread598

335:                                              ; preds = %linalg.extent.ok13
  %336 = and i64 %328, 1
  %337 = icmp eq i64 %328, 1
  br i1 %337, label %buchar_linalg_copy_c128.exit, label %338

338:                                              ; preds = %335
  %339 = and i64 %328, 9223372036854775806
  br label %347

340:                                              ; preds = %347
  %341 = icmp eq i64 %336, 0
  br i1 %341, label %buchar_dynarray_addr1.exit379, label %buchar_linalg_copy_c128.exit.thread599

buchar_linalg_copy_c128.exit.thread599:           ; preds = %340
  %342 = getelementptr inbounds nuw { double, double }, ptr %331, i64 %339
  %343 = getelementptr inbounds nuw i64, ptr %333, i64 %339
  %344 = load i64, ptr %343, align 8, !tbaa !58, !noalias !78
  %345 = sitofp i64 %344 to double
  store double %345, ptr %342, align 8, !tbaa !48
  %346 = getelementptr inbounds nuw i8, ptr %342, i64 8
  store double 0.000000e+00, ptr %346, align 8, !tbaa !48
  br label %buchar_dynarray_addr1.exit379

347:                                              ; preds = %347, %338
  %348 = phi i64 [ 0, %338 ], [ %360, %347 ]
  %349 = getelementptr inbounds { double, double }, ptr %331, i64 %348
  %350 = getelementptr inbounds i64, ptr %333, i64 %348
  %351 = load i64, ptr %350, align 8, !tbaa !58, !noalias !78
  %352 = sitofp i64 %351 to double
  store double %352, ptr %349, align 8, !tbaa !48
  %353 = getelementptr inbounds nuw i8, ptr %349, i64 8
  store double 0.000000e+00, ptr %353, align 8, !tbaa !48
  %354 = or disjoint i64 %348, 1
  %355 = getelementptr inbounds { double, double }, ptr %331, i64 %354
  %356 = getelementptr inbounds i64, ptr %333, i64 %354
  %357 = load i64, ptr %356, align 8, !tbaa !58, !noalias !78
  %358 = sitofp i64 %357 to double
  store double %358, ptr %355, align 8, !tbaa !48
  %359 = getelementptr inbounds nuw i8, ptr %355, i64 8
  store double 0.000000e+00, ptr %359, align 8, !tbaa !48
  %360 = add nuw i64 %348, 2
  %361 = icmp eq i64 %360, %339
  br i1 %361, label %340, label %347, !llvm.loop !81

buchar_linalg_copy_c128.exit:                     ; preds = %335
  %362 = load i64, ptr %333, align 8, !tbaa !58, !noalias !78
  %363 = sitofp i64 %362 to double
  store double %363, ptr %331, align 8, !tbaa !48
  %364 = getelementptr inbounds nuw i8, ptr %331, i64 8
  store double 0.000000e+00, ptr %364, align 8, !tbaa !48
  br label %buchar_linalg_copy_c128.exit.thread598

buchar_linalg_copy_c128.exit.thread598:           ; preds = %linalg.extent.ok13, %buchar_linalg_copy_c128.exit
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 1, i64 noundef %328)
  unreachable

buchar_dynarray_addr1.exit379:                    ; preds = %340, %buchar_linalg_copy_c128.exit.thread599
  %365 = load i64, ptr %332, align 8, !tbaa !46
  %366 = getelementptr inbounds i8, ptr %331, i64 %365
  %.unpack320 = load double, ptr %366, align 8
  %.elt321 = getelementptr inbounds nuw i8, ptr %366, i64 8
  %.unpack322 = load double, ptr %.elt321, align 8
  %367 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack320) #26
  %368 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack322) #26
  %putchar.i380 = tail call i32 @putchar(i32 105)
  %putchar.i381 = tail call i32 @putchar(i32 10)
  %369 = load ptr, ptr @__bucle.src.8.integers, align 8
  %370 = load ptr, ptr @__bucle.src.5.reals, align 8
  %371 = load ptr, ptr @__bucle.src.11.destination, align 8, !tbaa !44
  %372 = getelementptr inbounds nuw i8, ptr %369, i64 40
  %373 = load i64, ptr %372, align 8, !tbaa !46
  %374 = getelementptr inbounds nuw i8, ptr %370, i64 40
  %375 = load i64, ptr %374, align 8, !tbaa !46
  %.not323 = icmp eq i64 %375, %373
  br i1 %.not323, label %linalg.extent.ok15, label %linalg.extent.err14

linalg.extent.err14:                              ; preds = %buchar_dynarray_addr1.exit379
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.436, ptr nonnull @.str.lit.606, i64 %373, i64 %375)
  unreachable

linalg.extent.ok15:                               ; preds = %buchar_dynarray_addr1.exit379
  %376 = getelementptr inbounds nuw i8, ptr %371, i64 40
  %377 = load i64, ptr %376, align 8, !tbaa !46
  %.not324 = icmp eq i64 %377, %373
  br i1 %.not324, label %linalg.extent.ok17, label %linalg.extent.err16

linalg.extent.err16:                              ; preds = %linalg.extent.ok15
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.436, ptr nonnull @.str.lit.657, i64 %373, i64 %377)
  unreachable

linalg.extent.ok17:                               ; preds = %linalg.extent.ok15
  %378 = load ptr, ptr %371, align 8, !tbaa !44
  %379 = getelementptr inbounds nuw i8, ptr %371, i64 24
  %380 = load ptr, ptr %369, align 8, !tbaa !44
  %381 = load ptr, ptr %370, align 8, !tbaa !44
  %382 = icmp sgt i64 %373, 0
  br i1 %382, label %.preheader.i383, label %buchar_linalg_axpby_c128.exit.thread

.preheader.i383:                                  ; preds = %linalg.extent.ok17, %.preheader.i383
  %383 = phi i64 [ %394, %.preheader.i383 ], [ 0, %linalg.extent.ok17 ]
  %384 = getelementptr inbounds nuw { double, double }, ptr %378, i64 %383
  %385 = getelementptr inbounds nuw i64, ptr %380, i64 %383
  %386 = load i64, ptr %385, align 8, !tbaa !58, !noalias !82
  %387 = sitofp i64 %386 to double
  %388 = getelementptr inbounds nuw double, ptr %381, i64 %383
  %389 = load double, ptr %388, align 8, !tbaa !48, !noalias !85
  %390 = fmul double %389, 0.000000e+00
  %391 = fadd double %389, 0.000000e+00
  %392 = fadd double %390, %387
  store double %392, ptr %384, align 8, !tbaa !48
  %393 = getelementptr inbounds nuw i8, ptr %384, i64 8
  store double %391, ptr %393, align 8, !tbaa !48
  %394 = add nuw nsw i64 %383, 1
  %395 = icmp eq i64 %394, %373
  br i1 %395, label %buchar_linalg_axpby_c128.exit, label %.preheader.i383, !llvm.loop !88

buchar_linalg_axpby_c128.exit:                    ; preds = %.preheader.i383
  %396 = icmp samesign ugt i64 %373, 2
  br i1 %396, label %buchar_dynarray_addr1.exit385, label %buchar_linalg_axpby_c128.exit.thread

buchar_linalg_axpby_c128.exit.thread:             ; preds = %linalg.extent.ok17, %buchar_linalg_axpby_c128.exit
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 2, i64 noundef %373)
  unreachable

buchar_dynarray_addr1.exit385:                    ; preds = %buchar_linalg_axpby_c128.exit
  %397 = load i64, ptr %379, align 8, !tbaa !46
  %398 = shl i64 %397, 1
  %399 = getelementptr inbounds i8, ptr %378, i64 %398
  %.unpack325 = load double, ptr %399, align 8
  %.elt326 = getelementptr inbounds nuw i8, ptr %399, i64 8
  %.unpack327 = load double, ptr %.elt326, align 8
  %400 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack325) #26
  %401 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack327) #26
  %putchar.i386 = tail call i32 @putchar(i32 105)
  %putchar.i387 = tail call i32 @putchar(i32 10)
  store i64 2, ptr %8, align 8
  %402 = getelementptr inbounds nuw i8, ptr %8, i64 8
  store i64 3, ptr %402, align 8
  %403 = call noundef nonnull align 8 dereferenceable(56) ptr @buchar_dynarray_new_shaped(i64 2, i64 16, ptr nonnull %8)
  %404 = load ptr, ptr %403, align 8, !tbaa !44
  %405 = getelementptr inbounds nuw i8, ptr %403, i64 24
  store <2 x double> splat (double 1.000000e+00), ptr %404, align 8
  %406 = load ptr, ptr %403, align 8, !tbaa !44
  %407 = load i64, ptr %405, align 8, !tbaa !46
  %408 = getelementptr inbounds i8, ptr %406, i64 %407
  store <2 x double> <double 2.000000e+00, double 0.000000e+00>, ptr %408, align 8
  %409 = load ptr, ptr %403, align 8, !tbaa !44
  %410 = load i64, ptr %405, align 8, !tbaa !46
  %411 = shl i64 %410, 1
  %412 = getelementptr inbounds i8, ptr %409, i64 %411
  store <2 x double> <double 3.000000e+00, double 0.000000e+00>, ptr %412, align 8
  %413 = load ptr, ptr %403, align 8, !tbaa !44
  %414 = load i64, ptr %405, align 8, !tbaa !46
  %415 = mul i64 %414, 3
  %416 = getelementptr inbounds i8, ptr %413, i64 %415
  store <2 x double> <double 4.000000e+00, double -1.000000e+00>, ptr %416, align 8
  %417 = load ptr, ptr %403, align 8, !tbaa !44
  %418 = load i64, ptr %405, align 8, !tbaa !46
  %419 = shl i64 %418, 2
  %420 = getelementptr inbounds i8, ptr %417, i64 %419
  store <2 x double> <double 5.000000e+00, double 0.000000e+00>, ptr %420, align 8
  %421 = load ptr, ptr %403, align 8, !tbaa !44
  %422 = load i64, ptr %405, align 8, !tbaa !46
  %423 = mul i64 %422, 5
  %424 = getelementptr inbounds i8, ptr %421, i64 %423
  store <2 x double> <double 6.000000e+00, double 0.000000e+00>, ptr %424, align 8
  store ptr %403, ptr @__bucle.src.7.backing, align 8
  %425 = load ptr, ptr %403, align 8, !tbaa !44
  %426 = getelementptr inbounds nuw i8, ptr %403, i64 40
  %427 = getelementptr inbounds nuw i8, ptr %403, i64 48
  %428 = load i64, ptr %427, align 8, !tbaa !46
  %429 = load i64, ptr %426, align 8, !tbaa !46
  %430 = load ptr, ptr @__bucle.src.8.integers, align 8
  %431 = getelementptr inbounds nuw i8, ptr %430, i64 40
  %432 = load i64, ptr %431, align 8, !tbaa !46
  %.not334 = icmp eq i64 %428, %432
  br i1 %.not334, label %linalg.extent.ok19, label %linalg.extent.err18

linalg.extent.err18:                              ; preds = %buchar_dynarray_addr1.exit385
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.605, ptr nonnull @.str.lit.606, i64 %432, i64 %428)
  unreachable

linalg.extent.ok19:                               ; preds = %buchar_dynarray_addr1.exit385
  %433 = load ptr, ptr %430, align 8, !tbaa !44
  %434 = icmp sgt i64 %428, 0
  br i1 %434, label %.preheader.i389, label %buchar_linalg_dot_c128.exit

.preheader.i389:                                  ; preds = %linalg.extent.ok19, %.preheader.i389
  %435 = phi i64 [ %451, %.preheader.i389 ], [ 0, %linalg.extent.ok19 ]
  %436 = phi <2 x double> [ %450, %.preheader.i389 ], [ zeroinitializer, %linalg.extent.ok19 ]
  %437 = getelementptr inbounds nuw i64, ptr %433, i64 %435
  %438 = load i64, ptr %437, align 8, !tbaa !58, !noalias !89
  %439 = sitofp i64 %438 to double
  %440 = getelementptr inbounds nuw { double, double }, ptr %425, i64 %435
  %441 = load <2 x double>, ptr %440, align 8, !tbaa !48
  %442 = insertelement <2 x double> poison, double %439, i64 0
  %443 = shufflevector <2 x double> %442, <2 x double> poison, <2 x i32> zeroinitializer
  %444 = fmul <2 x double> %441, %443
  %445 = fmul <2 x double> %441, zeroinitializer
  %446 = shufflevector <2 x double> %445, <2 x double> poison, <2 x i32> <i32 1, i32 0>
  %447 = fadd <2 x double> %444, %446
  %448 = fsub <2 x double> %444, %446
  %449 = shufflevector <2 x double> %447, <2 x double> %448, <2 x i32> <i32 0, i32 3>
  %450 = fadd <2 x double> %436, %449
  %451 = add nuw nsw i64 %435, 1
  %452 = icmp eq i64 %451, %428
  br i1 %452, label %buchar_linalg_dot_c128.exit, label %.preheader.i389, !llvm.loop !92

buchar_linalg_dot_c128.exit:                      ; preds = %.preheader.i389, %linalg.extent.ok19
  %453 = phi <2 x double> [ zeroinitializer, %linalg.extent.ok19 ], [ %450, %.preheader.i389 ]
  %.sroa.0537.0.vec.extract = extractelement <2 x double> %453, i64 0
  %.sroa.0537.8.vec.extract = extractelement <2 x double> %453, i64 1
  %454 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.sroa.0537.0.vec.extract) #26
  %455 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.sroa.0537.8.vec.extract) #26
  %putchar.i391 = tail call i32 @putchar(i32 105)
  %putchar.i392 = tail call i32 @putchar(i32 10)
  store i64 2, ptr %9, align 8
  %456 = call noundef nonnull align 8 dereferenceable(48) ptr @buchar_dynarray_new_shaped(i64 1, i64 8, ptr nonnull %9)
  %457 = load ptr, ptr %456, align 8, !tbaa !44
  %458 = getelementptr inbounds nuw i8, ptr %456, i64 24
  store i64 2, ptr %457, align 4
  %459 = load ptr, ptr %456, align 8, !tbaa !44
  %460 = load i64, ptr %458, align 8, !tbaa !46
  %461 = getelementptr inbounds i8, ptr %459, i64 %460
  store i64 2, ptr %461, align 4
  store ptr %456, ptr @__bucle.src.4.twos, align 8
  %462 = getelementptr inbounds nuw i8, ptr %456, i64 40
  %463 = load i64, ptr %462, align 8, !tbaa !46
  %.not335 = icmp eq i64 %429, %463
  br i1 %.not335, label %linalg.extent.ok21, label %linalg.extent.err20

linalg.extent.err20:                              ; preds = %buchar_linalg_dot_c128.exit
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.656, ptr nonnull @.str.lit.657, i64 %463, i64 %429)
  unreachable

linalg.extent.ok21:                               ; preds = %buchar_linalg_dot_c128.exit
  %464 = load ptr, ptr %456, align 8, !tbaa !44
  %465 = icmp sgt i64 %429, 0
  br i1 %465, label %.preheader, label %buchar_linalg_axpy_c128.exit394

.preheader:                                       ; preds = %linalg.extent.ok21, %.preheader
  %466 = phi i64 [ %478, %.preheader ], [ 0, %linalg.extent.ok21 ]
  %467 = mul i64 %466, %428
  %468 = getelementptr inbounds { double, double }, ptr %425, i64 %467
  %469 = getelementptr inbounds nuw i64, ptr %464, i64 %466
  %470 = load i64, ptr %469, align 8, !tbaa !58, !noalias !93
  %471 = sitofp i64 %470 to double
  %472 = insertelement <2 x double> poison, double %471, i64 0
  %473 = shufflevector <2 x double> %472, <2 x double> poison, <2 x i32> zeroinitializer
  %474 = fmul <2 x double> %473, <double 0.000000e+00, double 1.000000e+00>
  %475 = fadd <2 x double> %474, <double -0.000000e+00, double 0.000000e+00>
  %476 = load <2 x double>, ptr %468, align 8, !tbaa !48
  %477 = fadd <2 x double> %476, %475
  store <2 x double> %477, ptr %468, align 8, !tbaa !48
  %478 = add nuw nsw i64 %466, 1
  %479 = icmp eq i64 %478, %429
  br i1 %479, label %buchar_linalg_axpy_c128.exit394, label %.preheader, !llvm.loop !71

buchar_linalg_axpy_c128.exit394:                  ; preds = %.preheader, %linalg.extent.ok21
  %480 = load ptr, ptr @__bucle.src.7.backing, align 8, !tbaa !44, !nonnull !65, !dereferenceable !96, !align !67, !noundef !65
  %481 = getelementptr inbounds nuw i8, ptr %480, i64 40
  %482 = load i64, ptr %481, align 8, !tbaa !46
  %483 = icmp sgt i64 %482, 0
  br i1 %483, label %486, label %484

484:                                              ; preds = %486, %buchar_linalg_axpy_c128.exit394
  %485 = phi i64 [ %482, %buchar_linalg_axpy_c128.exit394 ], [ %488, %486 ]
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 0, i64 noundef %485)
  unreachable

486:                                              ; preds = %buchar_linalg_axpy_c128.exit394
  %487 = getelementptr inbounds nuw i8, ptr %480, i64 48
  %488 = load i64, ptr %487, align 8, !tbaa !46
  %489 = icmp sgt i64 %488, 0
  br i1 %489, label %buchar_dynarray_addr2.exit, label %484

buchar_dynarray_addr2.exit:                       ; preds = %486
  %490 = load ptr, ptr %480, align 8, !tbaa !44
  %.unpack336 = load double, ptr %490, align 8
  %.elt337 = getelementptr inbounds nuw i8, ptr %490, i64 8
  %.unpack338 = load double, ptr %.elt337, align 8
  %491 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack336) #26
  %492 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack338) #26
  %putchar.i395 = tail call i32 @putchar(i32 105)
  %putchar.i396 = tail call i32 @putchar(i32 10)
  %493 = load ptr, ptr @__bucle.src.7.backing, align 8, !tbaa !44, !nonnull !65, !dereferenceable !96, !align !67, !noundef !65
  %494 = getelementptr inbounds nuw i8, ptr %493, i64 40
  %495 = load i64, ptr %494, align 8, !tbaa !46
  %496 = icmp sgt i64 %495, 1
  br i1 %496, label %500, label %497

497:                                              ; preds = %500, %buchar_dynarray_addr2.exit
  %498 = phi i64 [ %495, %buchar_dynarray_addr2.exit ], [ %502, %500 ]
  %499 = phi i64 [ 1, %buchar_dynarray_addr2.exit ], [ 0, %500 ]
  tail call fastcc void @buchar_dynarray_oob(i64 noundef %499, i64 noundef %498)
  unreachable

500:                                              ; preds = %buchar_dynarray_addr2.exit
  %501 = getelementptr inbounds nuw i8, ptr %493, i64 48
  %502 = load i64, ptr %501, align 8, !tbaa !46
  %503 = icmp sgt i64 %502, 0
  br i1 %503, label %buchar_dynarray_addr2.exit397, label %497

buchar_dynarray_addr2.exit397:                    ; preds = %500
  %504 = load ptr, ptr %493, align 8, !tbaa !44
  %505 = getelementptr inbounds nuw i8, ptr %493, i64 24
  %506 = load i64, ptr %505, align 8, !tbaa !46
  %507 = mul i64 %506, %502
  %508 = getelementptr inbounds i8, ptr %504, i64 %507
  %.unpack339 = load double, ptr %508, align 8
  %.elt340 = getelementptr inbounds nuw i8, ptr %508, i64 8
  %.unpack341 = load double, ptr %.elt340, align 8
  %509 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack339) #26
  %510 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack341) #26
  %putchar.i398 = tail call i32 @putchar(i32 105)
  %putchar.i399 = tail call i32 @putchar(i32 10)
  %511 = load ptr, ptr @__bucle.src.8.integers, align 8
  %512 = icmp eq ptr %511, null
  br i1 %512, label %bucle_arc_release.exit, label %do_release.i

do_release.i:                                     ; preds = %buchar_dynarray_addr2.exit397
  %hdr.i = getelementptr i8, ptr %511, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 4
  %rc1.i = add i64 %rc.i, -1
  store i64 %rc1.i, ptr %hdr.i, align 4
  %513 = icmp eq i64 %rc1.i, 0
  br i1 %513, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %do_release.i
  %tidp.i = getelementptr i8, ptr %511, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %514 = add i32 %tid.i, -1
  %515 = icmp ult i32 %514, 63
  br i1 %515, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %516 = icmp eq ptr %desc.i, null
  br i1 %516, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %517 = icmp eq ptr %dtor.i, null
  br i1 %517, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %511)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @bucle_pool_free(ptr %hdr.i)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %buchar_dynarray_addr2.exit397, %do_release.i, %skip_dtor.i
  %518 = load ptr, ptr @__bucle.src.5.reals, align 8
  %519 = icmp eq ptr %518, null
  br i1 %519, label %bucle_arc_release.exit416, label %do_release.i400

do_release.i400:                                  ; preds = %bucle_arc_release.exit
  %hdr.i401 = getelementptr i8, ptr %518, i64 -16
  %rc.i402 = load i64, ptr %hdr.i401, align 4
  %rc1.i403 = add i64 %rc.i402, -1
  store i64 %rc1.i403, ptr %hdr.i401, align 4
  %520 = icmp eq i64 %rc1.i403, 0
  br i1 %520, label %do_free.i404, label %bucle_arc_release.exit416

do_free.i404:                                     ; preds = %do_release.i400
  %tidp.i405 = getelementptr i8, ptr %518, i64 -8
  %tid.i406 = load i32, ptr %tidp.i405, align 4
  %521 = add i32 %tid.i406, -1
  %522 = icmp ult i32 %521, 63
  br i1 %522, label %lookup_desc.i408, label %skip_dtor.i407

lookup_desc.i408:                                 ; preds = %do_free.i404
  %idx.i409 = zext nneg i32 %tid.i406 to i64
  %slot.i410 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i409
  %desc.i411 = load ptr, ptr %slot.i410, align 8
  %523 = icmp eq ptr %desc.i411, null
  br i1 %523, label %skip_dtor.i407, label %read_dtor.i412

read_dtor.i412:                                   ; preds = %lookup_desc.i408
  %dtorp.i413 = getelementptr inbounds nuw i8, ptr %desc.i411, i64 16
  %dtor.i414 = load ptr, ptr %dtorp.i413, align 8
  %524 = icmp eq ptr %dtor.i414, null
  br i1 %524, label %skip_dtor.i407, label %call_dtor.i415

call_dtor.i415:                                   ; preds = %read_dtor.i412
  tail call void %dtor.i414(ptr nonnull %518)
  br label %skip_dtor.i407

skip_dtor.i407:                                   ; preds = %call_dtor.i415, %read_dtor.i412, %lookup_desc.i408, %do_free.i404
  tail call void @bucle_pool_free(ptr %hdr.i401)
  br label %bucle_arc_release.exit416

bucle_arc_release.exit416:                        ; preds = %bucle_arc_release.exit, %do_release.i400, %skip_dtor.i407
  %525 = load ptr, ptr @__bucle.src.6.values, align 8
  %526 = icmp eq ptr %525, null
  br i1 %526, label %bucle_arc_release.exit433, label %do_release.i417

do_release.i417:                                  ; preds = %bucle_arc_release.exit416
  %hdr.i418 = getelementptr i8, ptr %525, i64 -16
  %rc.i419 = load i64, ptr %hdr.i418, align 4
  %rc1.i420 = add i64 %rc.i419, -1
  store i64 %rc1.i420, ptr %hdr.i418, align 4
  %527 = icmp eq i64 %rc1.i420, 0
  br i1 %527, label %do_free.i421, label %bucle_arc_release.exit433

do_free.i421:                                     ; preds = %do_release.i417
  %tidp.i422 = getelementptr i8, ptr %525, i64 -8
  %tid.i423 = load i32, ptr %tidp.i422, align 4
  %528 = add i32 %tid.i423, -1
  %529 = icmp ult i32 %528, 63
  br i1 %529, label %lookup_desc.i425, label %skip_dtor.i424

lookup_desc.i425:                                 ; preds = %do_free.i421
  %idx.i426 = zext nneg i32 %tid.i423 to i64
  %slot.i427 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i426
  %desc.i428 = load ptr, ptr %slot.i427, align 8
  %530 = icmp eq ptr %desc.i428, null
  br i1 %530, label %skip_dtor.i424, label %read_dtor.i429

read_dtor.i429:                                   ; preds = %lookup_desc.i425
  %dtorp.i430 = getelementptr inbounds nuw i8, ptr %desc.i428, i64 16
  %dtor.i431 = load ptr, ptr %dtorp.i430, align 8
  %531 = icmp eq ptr %dtor.i431, null
  br i1 %531, label %skip_dtor.i424, label %call_dtor.i432

call_dtor.i432:                                   ; preds = %read_dtor.i429
  tail call void %dtor.i431(ptr nonnull %525)
  br label %skip_dtor.i424

skip_dtor.i424:                                   ; preds = %call_dtor.i432, %read_dtor.i429, %lookup_desc.i425, %do_free.i421
  tail call void @bucle_pool_free(ptr %hdr.i418)
  br label %bucle_arc_release.exit433

bucle_arc_release.exit433:                        ; preds = %bucle_arc_release.exit416, %do_release.i417, %skip_dtor.i424
  %532 = load ptr, ptr @__bucle.src.11.elementwise, align 8
  %533 = icmp eq ptr %532, null
  br i1 %533, label %bucle_arc_release.exit450, label %do_release.i434

do_release.i434:                                  ; preds = %bucle_arc_release.exit433
  %hdr.i435 = getelementptr i8, ptr %532, i64 -16
  %rc.i436 = load i64, ptr %hdr.i435, align 4
  %rc1.i437 = add i64 %rc.i436, -1
  store i64 %rc1.i437, ptr %hdr.i435, align 4
  %534 = icmp eq i64 %rc1.i437, 0
  br i1 %534, label %do_free.i438, label %bucle_arc_release.exit450

do_free.i438:                                     ; preds = %do_release.i434
  %tidp.i439 = getelementptr i8, ptr %532, i64 -8
  %tid.i440 = load i32, ptr %tidp.i439, align 4
  %535 = add i32 %tid.i440, -1
  %536 = icmp ult i32 %535, 63
  br i1 %536, label %lookup_desc.i442, label %skip_dtor.i441

lookup_desc.i442:                                 ; preds = %do_free.i438
  %idx.i443 = zext nneg i32 %tid.i440 to i64
  %slot.i444 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i443
  %desc.i445 = load ptr, ptr %slot.i444, align 8
  %537 = icmp eq ptr %desc.i445, null
  br i1 %537, label %skip_dtor.i441, label %read_dtor.i446

read_dtor.i446:                                   ; preds = %lookup_desc.i442
  %dtorp.i447 = getelementptr inbounds nuw i8, ptr %desc.i445, i64 16
  %dtor.i448 = load ptr, ptr %dtorp.i447, align 8
  %538 = icmp eq ptr %dtor.i448, null
  br i1 %538, label %skip_dtor.i441, label %call_dtor.i449

call_dtor.i449:                                   ; preds = %read_dtor.i446
  tail call void %dtor.i448(ptr nonnull %532)
  br label %skip_dtor.i441

skip_dtor.i441:                                   ; preds = %call_dtor.i449, %read_dtor.i446, %lookup_desc.i442, %do_free.i438
  tail call void @bucle_pool_free(ptr %hdr.i435)
  br label %bucle_arc_release.exit450

bucle_arc_release.exit450:                        ; preds = %bucle_arc_release.exit433, %do_release.i434, %skip_dtor.i441
  %539 = load ptr, ptr @__bucle.src.6.scaled, align 8
  %540 = icmp eq ptr %539, null
  br i1 %540, label %bucle_arc_release.exit467, label %do_release.i451

do_release.i451:                                  ; preds = %bucle_arc_release.exit450
  %hdr.i452 = getelementptr i8, ptr %539, i64 -16
  %rc.i453 = load i64, ptr %hdr.i452, align 4
  %rc1.i454 = add i64 %rc.i453, -1
  store i64 %rc1.i454, ptr %hdr.i452, align 4
  %541 = icmp eq i64 %rc1.i454, 0
  br i1 %541, label %do_free.i455, label %bucle_arc_release.exit467

do_free.i455:                                     ; preds = %do_release.i451
  %tidp.i456 = getelementptr i8, ptr %539, i64 -8
  %tid.i457 = load i32, ptr %tidp.i456, align 4
  %542 = add i32 %tid.i457, -1
  %543 = icmp ult i32 %542, 63
  br i1 %543, label %lookup_desc.i459, label %skip_dtor.i458

lookup_desc.i459:                                 ; preds = %do_free.i455
  %idx.i460 = zext nneg i32 %tid.i457 to i64
  %slot.i461 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i460
  %desc.i462 = load ptr, ptr %slot.i461, align 8
  %544 = icmp eq ptr %desc.i462, null
  br i1 %544, label %skip_dtor.i458, label %read_dtor.i463

read_dtor.i463:                                   ; preds = %lookup_desc.i459
  %dtorp.i464 = getelementptr inbounds nuw i8, ptr %desc.i462, i64 16
  %dtor.i465 = load ptr, ptr %dtorp.i464, align 8
  %545 = icmp eq ptr %dtor.i465, null
  br i1 %545, label %skip_dtor.i458, label %call_dtor.i466

call_dtor.i466:                                   ; preds = %read_dtor.i463
  tail call void %dtor.i465(ptr nonnull %539)
  br label %skip_dtor.i458

skip_dtor.i458:                                   ; preds = %call_dtor.i466, %read_dtor.i463, %lookup_desc.i459, %do_free.i455
  tail call void @bucle_pool_free(ptr %hdr.i452)
  br label %bucle_arc_release.exit467

bucle_arc_release.exit467:                        ; preds = %bucle_arc_release.exit450, %do_release.i451, %skip_dtor.i458
  %546 = load ptr, ptr @__bucle.src.7.divided, align 8
  %547 = icmp eq ptr %546, null
  br i1 %547, label %bucle_arc_release.exit484, label %do_release.i468

do_release.i468:                                  ; preds = %bucle_arc_release.exit467
  %hdr.i469 = getelementptr i8, ptr %546, i64 -16
  %rc.i470 = load i64, ptr %hdr.i469, align 4
  %rc1.i471 = add i64 %rc.i470, -1
  store i64 %rc1.i471, ptr %hdr.i469, align 4
  %548 = icmp eq i64 %rc1.i471, 0
  br i1 %548, label %do_free.i472, label %bucle_arc_release.exit484

do_free.i472:                                     ; preds = %do_release.i468
  %tidp.i473 = getelementptr i8, ptr %546, i64 -8
  %tid.i474 = load i32, ptr %tidp.i473, align 4
  %549 = add i32 %tid.i474, -1
  %550 = icmp ult i32 %549, 63
  br i1 %550, label %lookup_desc.i476, label %skip_dtor.i475

lookup_desc.i476:                                 ; preds = %do_free.i472
  %idx.i477 = zext nneg i32 %tid.i474 to i64
  %slot.i478 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i477
  %desc.i479 = load ptr, ptr %slot.i478, align 8
  %551 = icmp eq ptr %desc.i479, null
  br i1 %551, label %skip_dtor.i475, label %read_dtor.i480

read_dtor.i480:                                   ; preds = %lookup_desc.i476
  %dtorp.i481 = getelementptr inbounds nuw i8, ptr %desc.i479, i64 16
  %dtor.i482 = load ptr, ptr %dtorp.i481, align 8
  %552 = icmp eq ptr %dtor.i482, null
  br i1 %552, label %skip_dtor.i475, label %call_dtor.i483

call_dtor.i483:                                   ; preds = %read_dtor.i480
  tail call void %dtor.i482(ptr nonnull %546)
  br label %skip_dtor.i475

skip_dtor.i475:                                   ; preds = %call_dtor.i483, %read_dtor.i480, %lookup_desc.i476, %do_free.i472
  tail call void @bucle_pool_free(ptr %hdr.i469)
  br label %bucle_arc_release.exit484

bucle_arc_release.exit484:                        ; preds = %bucle_arc_release.exit467, %do_release.i468, %skip_dtor.i475
  %553 = load ptr, ptr @__bucle.src.11.destination, align 8
  %554 = icmp eq ptr %553, null
  br i1 %554, label %bucle_arc_release.exit501, label %do_release.i485

do_release.i485:                                  ; preds = %bucle_arc_release.exit484
  %hdr.i486 = getelementptr i8, ptr %553, i64 -16
  %rc.i487 = load i64, ptr %hdr.i486, align 4
  %rc1.i488 = add i64 %rc.i487, -1
  store i64 %rc1.i488, ptr %hdr.i486, align 4
  %555 = icmp eq i64 %rc1.i488, 0
  br i1 %555, label %do_free.i489, label %bucle_arc_release.exit501

do_free.i489:                                     ; preds = %do_release.i485
  %tidp.i490 = getelementptr i8, ptr %553, i64 -8
  %tid.i491 = load i32, ptr %tidp.i490, align 4
  %556 = add i32 %tid.i491, -1
  %557 = icmp ult i32 %556, 63
  br i1 %557, label %lookup_desc.i493, label %skip_dtor.i492

lookup_desc.i493:                                 ; preds = %do_free.i489
  %idx.i494 = zext nneg i32 %tid.i491 to i64
  %slot.i495 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i494
  %desc.i496 = load ptr, ptr %slot.i495, align 8
  %558 = icmp eq ptr %desc.i496, null
  br i1 %558, label %skip_dtor.i492, label %read_dtor.i497

read_dtor.i497:                                   ; preds = %lookup_desc.i493
  %dtorp.i498 = getelementptr inbounds nuw i8, ptr %desc.i496, i64 16
  %dtor.i499 = load ptr, ptr %dtorp.i498, align 8
  %559 = icmp eq ptr %dtor.i499, null
  br i1 %559, label %skip_dtor.i492, label %call_dtor.i500

call_dtor.i500:                                   ; preds = %read_dtor.i497
  tail call void %dtor.i499(ptr nonnull %553)
  br label %skip_dtor.i492

skip_dtor.i492:                                   ; preds = %call_dtor.i500, %read_dtor.i497, %lookup_desc.i493, %do_free.i489
  tail call void @bucle_pool_free(ptr %hdr.i486)
  br label %bucle_arc_release.exit501

bucle_arc_release.exit501:                        ; preds = %bucle_arc_release.exit484, %do_release.i485, %skip_dtor.i492
  %560 = load ptr, ptr @__bucle.src.7.backing, align 8
  %561 = icmp eq ptr %560, null
  br i1 %561, label %bucle_arc_release.exit518, label %do_release.i502

do_release.i502:                                  ; preds = %bucle_arc_release.exit501
  %hdr.i503 = getelementptr i8, ptr %560, i64 -16
  %rc.i504 = load i64, ptr %hdr.i503, align 4
  %rc1.i505 = add i64 %rc.i504, -1
  store i64 %rc1.i505, ptr %hdr.i503, align 4
  %562 = icmp eq i64 %rc1.i505, 0
  br i1 %562, label %do_free.i506, label %bucle_arc_release.exit518

do_free.i506:                                     ; preds = %do_release.i502
  %tidp.i507 = getelementptr i8, ptr %560, i64 -8
  %tid.i508 = load i32, ptr %tidp.i507, align 4
  %563 = add i32 %tid.i508, -1
  %564 = icmp ult i32 %563, 63
  br i1 %564, label %lookup_desc.i510, label %skip_dtor.i509

lookup_desc.i510:                                 ; preds = %do_free.i506
  %idx.i511 = zext nneg i32 %tid.i508 to i64
  %slot.i512 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i511
  %desc.i513 = load ptr, ptr %slot.i512, align 8
  %565 = icmp eq ptr %desc.i513, null
  br i1 %565, label %skip_dtor.i509, label %read_dtor.i514

read_dtor.i514:                                   ; preds = %lookup_desc.i510
  %dtorp.i515 = getelementptr inbounds nuw i8, ptr %desc.i513, i64 16
  %dtor.i516 = load ptr, ptr %dtorp.i515, align 8
  %566 = icmp eq ptr %dtor.i516, null
  br i1 %566, label %skip_dtor.i509, label %call_dtor.i517

call_dtor.i517:                                   ; preds = %read_dtor.i514
  tail call void %dtor.i516(ptr nonnull %560)
  br label %skip_dtor.i509

skip_dtor.i509:                                   ; preds = %call_dtor.i517, %read_dtor.i514, %lookup_desc.i510, %do_free.i506
  tail call void @bucle_pool_free(ptr %hdr.i503)
  br label %bucle_arc_release.exit518

bucle_arc_release.exit518:                        ; preds = %bucle_arc_release.exit501, %do_release.i502, %skip_dtor.i509
  %567 = load ptr, ptr @__bucle.src.4.twos, align 8
  %568 = icmp eq ptr %567, null
  br i1 %568, label %bucle_arc_release.exit535, label %do_release.i519

do_release.i519:                                  ; preds = %bucle_arc_release.exit518
  %hdr.i520 = getelementptr i8, ptr %567, i64 -16
  %rc.i521 = load i64, ptr %hdr.i520, align 4
  %rc1.i522 = add i64 %rc.i521, -1
  store i64 %rc1.i522, ptr %hdr.i520, align 4
  %569 = icmp eq i64 %rc1.i522, 0
  br i1 %569, label %do_free.i523, label %bucle_arc_release.exit535

do_free.i523:                                     ; preds = %do_release.i519
  %tidp.i524 = getelementptr i8, ptr %567, i64 -8
  %tid.i525 = load i32, ptr %tidp.i524, align 4
  %570 = add i32 %tid.i525, -1
  %571 = icmp ult i32 %570, 63
  br i1 %571, label %lookup_desc.i527, label %skip_dtor.i526

lookup_desc.i527:                                 ; preds = %do_free.i523
  %idx.i528 = zext nneg i32 %tid.i525 to i64
  %slot.i529 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i528
  %desc.i530 = load ptr, ptr %slot.i529, align 8
  %572 = icmp eq ptr %desc.i530, null
  br i1 %572, label %skip_dtor.i526, label %read_dtor.i531

read_dtor.i531:                                   ; preds = %lookup_desc.i527
  %dtorp.i532 = getelementptr inbounds nuw i8, ptr %desc.i530, i64 16
  %dtor.i533 = load ptr, ptr %dtorp.i532, align 8
  %573 = icmp eq ptr %dtor.i533, null
  br i1 %573, label %skip_dtor.i526, label %call_dtor.i534

call_dtor.i534:                                   ; preds = %read_dtor.i531
  tail call void %dtor.i533(ptr nonnull %567)
  br label %skip_dtor.i526

skip_dtor.i526:                                   ; preds = %call_dtor.i534, %read_dtor.i531, %lookup_desc.i527, %do_free.i523
  tail call void @bucle_pool_free(ptr %hdr.i520)
  br label %bucle_arc_release.exit535

bucle_arc_release.exit535:                        ; preds = %bucle_arc_release.exit518, %do_release.i519, %skip_dtor.i526
  ret i64 0
}

; Function Attrs: nofree nounwind uwtable
define void @write_newline() local_unnamed_addr #1 {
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

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #2

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #3

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @buchar_linalg_extent_error(ptr noundef %0, ptr noundef %1, i64 noundef %2, i64 noundef %3) local_unnamed_addr #4 {
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.178, ptr noundef nonnull @.str.2.176) #26
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.178, ptr noundef %0) #26
  %7 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.178, ptr noundef nonnull @.str.17) #26
  %8 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.178, ptr noundef %1) #26
  %9 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.178, ptr noundef nonnull @.str.18) #26
  %10 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.135, i64 noundef %3) #26
  %11 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.178, ptr noundef nonnull @.str.19) #26
  %12 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.135, i64 noundef %2) #26
  %putchar = tail call i32 @putchar(i32 10)
  tail call void @exit(i32 noundef 1) #27
  unreachable
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_complex_noeol(double noundef %0, double noundef %1) local_unnamed_addr #5 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %0) #26
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %1) #26
  %putchar = tail call i32 @putchar(i32 105)
  ret void
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.fabs.f64(double) #6

; Function Attrs: nounwind uwtable
define internal void @buchar_dynarray_arc_destructor(ptr noundef readonly %0) #7 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %3 = load ptr, ptr %2, align 8, !tbaa !44
  %4 = load ptr, ptr %0, align 8, !tbaa !44
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %6 = load i64, ptr %5, align 8, !tbaa !46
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
  %18 = load i64, ptr %17, align 8, !tbaa !46
  %19 = mul i64 %18, %16
  %20 = getelementptr inbounds nuw i8, ptr %17, i64 8
  %21 = load i64, ptr %20, align 8, !tbaa !46
  %22 = mul i64 %19, %21
  %23 = getelementptr inbounds nuw i8, ptr %17, i64 16
  %24 = load i64, ptr %23, align 8, !tbaa !46
  %25 = mul i64 %22, %24
  %26 = getelementptr inbounds nuw i8, ptr %17, i64 24
  %27 = load i64, ptr %26, align 8, !tbaa !46
  %28 = mul i64 %25, %27
  %29 = getelementptr inbounds nuw i8, ptr %17, i64 32
  %30 = load i64, ptr %29, align 8, !tbaa !46
  %31 = mul i64 %28, %30
  %32 = getelementptr inbounds nuw i8, ptr %17, i64 40
  %33 = load i64, ptr %32, align 8, !tbaa !46
  %34 = mul i64 %31, %33
  %35 = getelementptr inbounds nuw i8, ptr %17, i64 48
  %36 = load i64, ptr %35, align 8, !tbaa !46
  %37 = mul i64 %34, %36
  %38 = getelementptr inbounds nuw i8, ptr %17, i64 56
  %39 = load i64, ptr %38, align 8, !tbaa !46
  %40 = mul i64 %37, %39
  %41 = add nuw nsw i64 %15, 8
  %42 = icmp eq i64 %41, %13
  br i1 %42, label %43, label %14, !llvm.loop !97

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
  %54 = load i64, ptr %53, align 8, !tbaa !46
  %55 = mul i64 %54, %51
  %56 = add nuw nsw i64 %50, 1
  %57 = add nuw nsw i64 %52, 1
  %58 = icmp eq i64 %57, %10
  br i1 %58, label %.loopexit, label %49, !llvm.loop !98

.loopexit:                                        ; preds = %49, %43, %1
  %59 = phi i64 [ 1, %1 ], [ %40, %43 ], [ %55, %49 ]
  %60 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %61 = load i64, ptr %60, align 8, !tbaa !46
  %.not.i = icmp ne ptr %3, null
  %62 = icmp sgt i64 %59, 0
  %or.cond.i = and i1 %.not.i, %62
  br i1 %or.cond.i, label %body.i, label %buchar_arc_elems_release_n.exit

body.i:                                           ; preds = %.loopexit, %body.i
  %j1.i = phi i64 [ %64, %body.i ], [ 0, %.loopexit ]
  %63 = mul i64 %j1.i, %61
  %slot.i = getelementptr i8, ptr %4, i64 %63
  tail call void %3(i64 2, ptr %slot.i) #26
  %64 = add nuw nsw i64 %j1.i, 1
  %exitcond.not.i = icmp eq i64 %64, %59
  br i1 %exitcond.not.i, label %buchar_arc_elems_release_n.exit.loopexit, label %body.i

buchar_arc_elems_release_n.exit.loopexit:         ; preds = %body.i
  %.pre = load ptr, ptr %0, align 8, !tbaa !44
  %.pre8 = load i64, ptr %5, align 8, !tbaa !46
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
  tail call void @bucle_pool_free(ptr noundef %66)
  br label %73

73:                                               ; preds = %buchar_arc_elems_release_n.exit, %72
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write)
declare void @llvm.assume(i1 noundef) #8

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare ptr @llvm.ptrmask.p0.i64(ptr, i64) #6

; Function Attrs: mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local void @free(ptr allocptr noundef captures(none)) local_unnamed_addr #9

; Function Attrs: nofree nounwind uwtable
define dso_local range(i32 0, 64) i32 @bucle_arc_register_type(ptr noundef %0) local_unnamed_addr #10 {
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
define dso_local noalias noundef ptr @bucle_arc_alloc_zeroed(i32 noundef %0, i64 noundef %1) local_unnamed_addr #11 {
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
  %8 = icmp samesign ult i64 %1, 241
  br i1 %8, label %9, label %13

9:                                                ; preds = %alloc
  %10 = tail call ptr @bucle_pool_malloc(i64 noundef %total)
  %11 = icmp eq ptr %10, null
  br i1 %11, label %common.ret, label %12

12:                                               ; preds = %9
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(1) %10, i8 0, i64 range(i64 0, 257) %total, i1 false)
  br label %init

13:                                               ; preds = %alloc
  %14 = add nuw i64 %1, 32
  %15 = tail call ptr @calloc(i64 noundef 1, i64 noundef range(i64 273, 0) %14) #28
  %16 = icmp eq ptr %15, null
  br i1 %16, label %common.ret, label %17

17:                                               ; preds = %13
  %18 = getelementptr inbounds nuw i8, ptr %15, i64 8
  store i64 5498700876338124098, ptr %18, align 8, !tbaa !100
  %19 = getelementptr inbounds nuw i8, ptr %15, i64 16
  br label %init

common.ret:                                       ; preds = %9, %13, %entry, %lookup, %init
  %common.ret.op = phi ptr [ %payload, %init ], [ null, %entry ], [ null, %lookup ], [ null, %13 ], [ null, %9 ]
  ret ptr %common.ret.op

init:                                             ; preds = %17, %12
  %20 = phi ptr [ %10, %12 ], [ %19, %17 ]
  store i64 1, ptr %20, align 4
  %21 = getelementptr inbounds nuw i8, ptr %20, i64 8
  store i32 %0, ptr %21, align 4
  %payload = getelementptr i8, ptr %20, i64 16
  br label %common.ret
}

; Function Attrs: nofree nounwind uwtable
define dso_local nonnull ptr @buchar_dynarray_new_shaped(i64 noundef %0, i64 noundef %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #10 {
  %4 = icmp sgt i64 %0, 0
  br i1 %4, label %.preheader15, label %.loopexit14

5:                                                ; preds = %20
  %6 = icmp eq i32 %15, 0
  br i1 %6, label %36, label %.loopexit14

.preheader:                                       ; preds = %32, %34
  %7 = phi i64 [ %35, %34 ], [ %33, %32 ]
  %8 = getelementptr inbounds nuw i64, ptr %2, i64 %7
  %9 = load i64, ptr %8, align 8, !tbaa !58
  %10 = icmp sgt i64 %9, -1
  br i1 %10, label %12, label %.loopexit12

.loopexit12:                                      ; preds = %.preheader15, %.preheader
  %11 = phi i64 [ %9, %.preheader ], [ %28, %.preheader15 ]
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.46, i64 noundef %11) #26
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.46) #26
  unreachable

20:                                               ; preds = %.loopexit13
  %21 = extractvalue { i64, i1 } %17, 0
  %22 = add nuw nsw i64 %14, 1
  %23 = icmp eq i64 %22, %0
  br i1 %23, label %5, label %.preheader15, !llvm.loop !103

.preheader15:                                     ; preds = %3, %20
  %24 = phi i64 [ %21, %20 ], [ 1, %3 ]
  %25 = phi i64 [ %22, %20 ], [ 0, %3 ]
  %26 = phi i32 [ %15, %20 ], [ 0, %3 ]
  %27 = getelementptr inbounds nuw i64, ptr %2, i64 %25
  %28 = load i64, ptr %27, align 8, !tbaa !58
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
  br i1 %.not.not.not, label %.loopexit14, label %.preheader, !llvm.loop !104

36:                                               ; preds = %5
  %37 = icmp slt i64 %21, 0
  br i1 %37, label %38, label %.loopexit14

38:                                               ; preds = %36
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.46, i64 noundef %21) #26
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
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.46, i64 noundef %39) #26
  unreachable

45:                                               ; preds = %.loopexit14, %41
  %46 = mul i64 %39, %1
  %47 = tail call i64 @llvm.umax.i64(i64 %46, i64 1)
  %48 = shl i64 %0, 3
  %49 = sub i64 9223372036854775736, %48
  %50 = icmp ugt i64 %47, %49
  br i1 %50, label %51, label %52

51:                                               ; preds = %45
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.46, i64 noundef %39) #26
  unreachable

52:                                               ; preds = %45
  %53 = load i32, ptr @kBucharDynArrayTypeId, align 4, !tbaa !31
  %54 = icmp eq i32 %53, 0
  br i1 %54, label %55, label %59

55:                                               ; preds = %52
  %count.i.i = load i32, ptr @bucle_arc_count, align 4
  %56 = icmp ugt i32 %count.i.i, 63
  br i1 %56, label %registry_full.i.i, label %bucle_arc_register_type.exit.i

registry_full.i.i:                                ; preds = %55
  %57 = sext i32 %count.i.i to i64
  tail call void @bucle_rt_extent_error(ptr nonnull @.bucle_arc_site, i64 %57)
  unreachable

bucle_arc_register_type.exit.i:                   ; preds = %55
  %idx.i.i = zext nneg i32 %count.i.i to i64
  %slot.i.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i
  store ptr @kBucharDynArrayDesc, ptr %slot.i.i, align 8
  %58 = add nuw nsw i32 %count.i.i, 1
  store i32 %58, ptr @bucle_arc_count, align 4
  store i32 %count.i.i, ptr @kBucharDynArrayTypeId, align 4, !tbaa !31
  br label %59

59:                                               ; preds = %bucle_arc_register_type.exit.i, %52
  %60 = phi i32 [ %53, %52 ], [ %count.i.i, %bucle_arc_register_type.exit.i ]
  %61 = icmp sgt i64 %47, %49
  br i1 %61, label %62, label %63

62:                                               ; preds = %59
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.46, i64 noundef range(i64 1, 0) %47) #26
  unreachable

63:                                               ; preds = %59
  %64 = add i64 %48, 71
  %65 = add i64 %64, %47
  %66 = icmp slt i64 %65, 0
  br i1 %66, label %67, label %68

67:                                               ; preds = %63
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.46, i64 noundef %65) #26
  unreachable

68:                                               ; preds = %63
  %count.i5.i = load i32, ptr @bucle_arc_count, align 4
  %69 = icmp eq i32 %60, 0
  %70 = icmp uge i32 %60, %count.i5.i
  %71 = or i1 %69, %70
  %72 = icmp samesign ugt i64 %65, 9223372036854775791
  %73 = or i1 %72, %71
  br i1 %73, label %bucle_arc_alloc_zeroed.exit.thread.i, label %lookup.i.i

lookup.i.i:                                       ; preds = %68
  %idx.i6.i = sext i32 %60 to i64
  %slot.i7.i = getelementptr inbounds ptr, ptr @bucle_arc_registry, i64 %idx.i6.i
  %desc.i.i = load ptr, ptr %slot.i7.i, align 8
  %74 = icmp eq ptr %desc.i.i, null
  br i1 %74, label %bucle_arc_alloc_zeroed.exit.thread.i, label %alloc.i.i

alloc.i.i:                                        ; preds = %lookup.i.i
  %total.i.i = add nuw nsw i64 %65, 16
  %75 = icmp samesign ult i64 %65, 241
  br i1 %75, label %76, label %80

76:                                               ; preds = %alloc.i.i
  %77 = tail call ptr @bucle_pool_malloc(i64 noundef %total.i.i)
  %78 = icmp eq ptr %77, null
  br i1 %78, label %bucle_arc_alloc_zeroed.exit.thread.i, label %79

79:                                               ; preds = %76
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(1) %77, i8 0, i64 range(i64 0, 257) %total.i.i, i1 false)
  br label %bucle_arc_alloc_zeroed.exit.i

80:                                               ; preds = %alloc.i.i
  %81 = add nuw i64 %65, 32
  %82 = tail call ptr @calloc(i64 noundef 1, i64 noundef range(i64 273, 0) %81) #28
  %83 = icmp eq ptr %82, null
  br i1 %83, label %bucle_arc_alloc_zeroed.exit.thread.i, label %84

84:                                               ; preds = %80
  %85 = getelementptr inbounds nuw i8, ptr %82, i64 8
  store i64 5498700876338124098, ptr %85, align 8, !tbaa !100
  %86 = getelementptr inbounds nuw i8, ptr %82, i64 16
  br label %bucle_arc_alloc_zeroed.exit.i

bucle_arc_alloc_zeroed.exit.i:                    ; preds = %84, %79
  %87 = phi ptr [ %77, %79 ], [ %86, %84 ]
  store i64 1, ptr %87, align 4
  %88 = getelementptr inbounds nuw i8, ptr %87, i64 8
  store i32 %60, ptr %88, align 4
  %payload.i.i = getelementptr i8, ptr %87, i64 16
  %89 = icmp eq ptr %payload.i.i, null
  br i1 %89, label %bucle_arc_alloc_zeroed.exit.thread.i, label %dynarray_alloc.exit

bucle_arc_alloc_zeroed.exit.thread.i:             ; preds = %bucle_arc_alloc_zeroed.exit.i, %80, %76, %lookup.i.i, %68
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.46) #26
  unreachable

dynarray_alloc.exit:                              ; preds = %bucle_arc_alloc_zeroed.exit.i
  %90 = getelementptr i8, ptr %87, i64 24
  store i64 %0, ptr %90, align 8, !tbaa !46
  %91 = getelementptr i8, ptr %87, i64 40
  store i64 %1, ptr %91, align 8, !tbaa !46
  br i1 %4, label %92, label %.loopexit

92:                                               ; preds = %dynarray_alloc.exit
  %93 = getelementptr i8, ptr %87, i64 56
  %94 = icmp samesign ult i64 %0, 4
  br i1 %94, label %.loopexit.loopexit, label %95

95:                                               ; preds = %92
  %96 = and i64 %0, 9223372036854775804
  br label %97

97:                                               ; preds = %97, %95
  %98 = phi i64 [ 0, %95 ], [ %105, %97 ]
  %99 = getelementptr inbounds nuw i64, ptr %2, i64 %98
  %100 = getelementptr inbounds nuw i8, ptr %99, i64 16
  %101 = load <2 x i64>, ptr %99, align 8, !tbaa !58
  %102 = load <2 x i64>, ptr %100, align 8, !tbaa !58
  %103 = getelementptr inbounds nuw i64, ptr %93, i64 %98
  %104 = getelementptr inbounds nuw i8, ptr %103, i64 16
  store <2 x i64> %101, ptr %103, align 8, !tbaa !46
  store <2 x i64> %102, ptr %104, align 8, !tbaa !46
  %105 = add nuw nsw i64 %98, 4
  %106 = icmp eq i64 %105, %96
  br i1 %106, label %107, label %97, !llvm.loop !106

107:                                              ; preds = %97
  %108 = icmp eq i64 %0, %96
  br i1 %108, label %.loopexit, label %.loopexit.loopexit

.loopexit.loopexit:                               ; preds = %92, %107
  %109 = phi i64 [ 0, %92 ], [ %96, %107 ]
  %110 = shl i64 %109, 3
  %111 = getelementptr i8, ptr %87, i64 %110
  %scevgep = getelementptr i8, ptr %111, i64 56
  %scevgep78 = getelementptr nuw i8, ptr %2, i64 %110
  %112 = sub i64 %48, %110
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 8 %scevgep, ptr align 8 %scevgep78, i64 %112, i1 false), !tbaa !108
  %.pre = load i64, ptr %90, align 8, !tbaa !46
  %.pre79 = shl i64 %.pre, 3
  br label %.loopexit

.loopexit:                                        ; preds = %.loopexit.loopexit, %107, %dynarray_alloc.exit
  %.pre-phi = phi i64 [ %.pre79, %.loopexit.loopexit ], [ %48, %107 ], [ %48, %dynarray_alloc.exit ]
  %113 = getelementptr i8, ptr %payload.i.i, i64 %.pre-phi
  %114 = getelementptr i8, ptr %113, i64 71
  %115 = tail call align 32 ptr @llvm.ptrmask.p0.i64(ptr readonly %114, i64 -32)
  store ptr %115, ptr %payload.i.i, align 8, !tbaa !44
  %116 = getelementptr i8, ptr %87, i64 32
  store i64 %39, ptr %116, align 8, !tbaa !46
  ret ptr %payload.i.i
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare { i64, i1 } @llvm.smul.with.overflow.i64(i64, i64) #6

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare { i64, i1 } @llvm.umul.with.overflow.i64(i64, i64) #6

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umax.i64(i64, i64) #6

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @buchar_dynarray_dimension(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #12 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %4 = getelementptr inbounds i64, ptr %3, i64 %1
  %5 = load i64, ptr %4, align 8, !tbaa !46
  ret i64 %5
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #13

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #14

; Function Attrs: mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @realloc(ptr allocptr noundef captures(none), i64 noundef) local_unnamed_addr #15

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #16

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @calloc(i64 noundef, i64 noundef) local_unnamed_addr #17

; Function Attrs: cold nofree noreturn nounwind uwtable
define internal fastcc void @buchar_dynarray_oob(i64 noundef %0, i64 noundef %1) unnamed_addr #4 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.178, ptr noundef nonnull @.str.2.48) #26
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.135, i64 noundef %0) #26
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.178, ptr noundef nonnull @.str.3.49) #26
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.135, i64 noundef %1) #26
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #27
  unreachable
}

; Function Attrs: nofree nounwind uwtable
define dso_local ptr @buchar_dynarray_addr1(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #5 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %4 = icmp sgt i64 %1, -1
  %5 = load i64, ptr %3, align 8, !tbaa !46
  %6 = icmp slt i64 %1, %5
  %7 = select i1 %4, i1 %6, i1 false
  br i1 %7, label %9, label %8

8:                                                ; preds = %2
  tail call fastcc void @buchar_dynarray_oob(i64 noundef %1, i64 noundef %5)
  unreachable

9:                                                ; preds = %2
  %10 = load ptr, ptr %0, align 8, !tbaa !44
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %12 = load i64, ptr %11, align 8, !tbaa !46
  %13 = mul i64 %12, %1
  %14 = getelementptr inbounds i8, ptr %10, i64 %13
  ret ptr %14
}

; Function Attrs: nofree nounwind uwtable
define dso_local ptr @buchar_dynarray_addr2(ptr noundef readonly captures(none) %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #5 {
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %5 = load i64, ptr %4, align 8, !tbaa !46
  %6 = icmp sgt i64 %1, -1
  %7 = icmp slt i64 %1, %5
  %8 = select i1 %6, i1 %7, i1 false
  br i1 %8, label %12, label %9

9:                                                ; preds = %12, %3
  %10 = phi i64 [ %5, %3 ], [ %14, %12 ]
  %11 = phi i64 [ %1, %3 ], [ %2, %12 ]
  tail call fastcc void @buchar_dynarray_oob(i64 noundef %11, i64 noundef %10)
  unreachable

12:                                               ; preds = %3
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %14 = load i64, ptr %13, align 8, !tbaa !46
  %15 = icmp sgt i64 %2, -1
  %16 = icmp slt i64 %2, %14
  %17 = select i1 %15, i1 %16, i1 false
  br i1 %17, label %18, label %9

18:                                               ; preds = %12
  %19 = mul i64 %14, %1
  %20 = add i64 %19, %2
  %21 = load ptr, ptr %0, align 8, !tbaa !44
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %23 = load i64, ptr %22, align 8, !tbaa !46
  %24 = mul i64 %23, %20
  %25 = getelementptr inbounds i8, ptr %21, i64 %24
  ret ptr %25
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local ptr @buchar_dynarray_flat_addr(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #12 {
  %3 = load ptr, ptr %0, align 8, !tbaa !44
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %5 = load i64, ptr %4, align 8, !tbaa !46
  %6 = mul i64 %5, %1
  %7 = getelementptr inbounds i8, ptr %3, i64 %6
  ret ptr %7
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @buchar_linalg_axpby_c128(ptr noundef writeonly captures(none) %0, i64 noundef %1, ptr noundef readonly captures(none) %2, i64 noundef %3, i64 noundef %4, ptr noundef readonly captures(none) %5, i64 noundef %6, ptr noundef readonly captures(none) %7, i64 noundef %8, i64 noundef %9, i64 noundef %10) local_unnamed_addr #18 {
  switch i64 %6, label %18 [
    i64 2, label %12
    i64 1, label %16
  ]

12:                                               ; preds = %11
  %13 = load double, ptr %5, align 8, !tbaa !48
  %14 = getelementptr inbounds nuw i8, ptr %5, i64 8
  %15 = load double, ptr %14, align 8, !tbaa !48
  br label %21

16:                                               ; preds = %11
  %17 = load double, ptr %5, align 8, !tbaa !48, !noalias !109
  br label %21

18:                                               ; preds = %11
  %19 = load i64, ptr %5, align 8, !tbaa !58, !noalias !109
  %20 = sitofp i64 %19 to double
  br label %21

21:                                               ; preds = %12, %16, %18
  %22 = phi double [ %20, %18 ], [ %13, %12 ], [ %17, %16 ]
  %23 = phi double [ 0.000000e+00, %18 ], [ %15, %12 ], [ 0.000000e+00, %16 ]
  %24 = icmp sgt i64 %10, 0
  br i1 %24, label %.preheader, label %.loopexit

.loopexit:                                        ; preds = %57, %21
  ret void

.preheader:                                       ; preds = %21, %57
  %25 = phi i64 [ %69, %57 ], [ 0, %21 ]
  %26 = mul i64 %25, %1
  %27 = getelementptr inbounds { double, double }, ptr %0, i64 %26
  %28 = mul i64 %25, %3
  switch i64 %4, label %37 [
    i64 2, label %29
    i64 1, label %34
  ]

29:                                               ; preds = %.preheader
  %30 = getelementptr inbounds { double, double }, ptr %2, i64 %28
  %31 = load double, ptr %30, align 8, !tbaa !48
  %32 = getelementptr inbounds nuw i8, ptr %30, i64 8
  %33 = load double, ptr %32, align 8, !tbaa !48
  br label %41

34:                                               ; preds = %.preheader
  %35 = getelementptr inbounds double, ptr %2, i64 %28
  %36 = load double, ptr %35, align 8, !tbaa !48, !noalias !112
  br label %41

37:                                               ; preds = %.preheader
  %38 = getelementptr inbounds i64, ptr %2, i64 %28
  %39 = load i64, ptr %38, align 8, !tbaa !58, !noalias !112
  %40 = sitofp i64 %39 to double
  br label %41

41:                                               ; preds = %29, %34, %37
  %42 = phi double [ %40, %37 ], [ %31, %29 ], [ %36, %34 ]
  %43 = phi double [ 0.000000e+00, %37 ], [ %33, %29 ], [ 0.000000e+00, %34 ]
  %44 = mul i64 %25, %8
  switch i64 %9, label %53 [
    i64 2, label %45
    i64 1, label %50
  ]

45:                                               ; preds = %41
  %46 = getelementptr inbounds { double, double }, ptr %7, i64 %44
  %47 = load double, ptr %46, align 8, !tbaa !48
  %48 = getelementptr inbounds nuw i8, ptr %46, i64 8
  %49 = load double, ptr %48, align 8, !tbaa !48
  br label %57

50:                                               ; preds = %41
  %51 = getelementptr inbounds double, ptr %7, i64 %44
  %52 = load double, ptr %51, align 8, !tbaa !48, !noalias !115
  br label %57

53:                                               ; preds = %41
  %54 = getelementptr inbounds i64, ptr %7, i64 %44
  %55 = load i64, ptr %54, align 8, !tbaa !58, !noalias !115
  %56 = sitofp i64 %55 to double
  br label %57

57:                                               ; preds = %45, %50, %53
  %58 = phi double [ 0.000000e+00, %53 ], [ %49, %45 ], [ 0.000000e+00, %50 ]
  %59 = phi double [ %56, %53 ], [ %47, %45 ], [ %52, %50 ]
  %60 = fmul double %22, %59
  %61 = fmul double %23, %58
  %62 = fsub double %60, %61
  %63 = fmul double %22, %58
  %64 = fmul double %23, %59
  %65 = fadd double %63, %64
  %66 = fadd double %42, %62
  %67 = fadd double %43, %65
  store double %66, ptr %27, align 8, !tbaa !48
  %68 = getelementptr inbounds nuw i8, ptr %27, i64 8
  store double %67, ptr %68, align 8, !tbaa !48
  %69 = add nuw nsw i64 %25, 1
  %70 = icmp eq i64 %69, %10
  br i1 %70, label %.loopexit, label %.preheader, !llvm.loop !88
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @buchar_linalg_scale_c128(ptr noundef writeonly captures(none) %0, i64 noundef %1, ptr noundef readonly captures(none) %2, i64 noundef %3, i64 noundef %4, ptr noundef readonly captures(none) %5, i64 noundef %6, i64 noundef %7) local_unnamed_addr #18 {
  switch i64 %6, label %15 [
    i64 2, label %9
    i64 1, label %13
  ]

9:                                                ; preds = %8
  %10 = load double, ptr %5, align 8, !tbaa !48
  %11 = getelementptr inbounds nuw i8, ptr %5, i64 8
  %12 = load double, ptr %11, align 8, !tbaa !48
  br label %18

13:                                               ; preds = %8
  %14 = load double, ptr %5, align 8, !tbaa !48, !noalias !118
  br label %18

15:                                               ; preds = %8
  %16 = load i64, ptr %5, align 8, !tbaa !58, !noalias !118
  %17 = sitofp i64 %16 to double
  br label %18

18:                                               ; preds = %9, %13, %15
  %19 = phi double [ %17, %15 ], [ %10, %9 ], [ %14, %13 ]
  %20 = phi double [ 0.000000e+00, %15 ], [ %12, %9 ], [ 0.000000e+00, %13 ]
  %21 = icmp sgt i64 %7, 0
  br i1 %21, label %22, label %58

22:                                               ; preds = %18
  %23 = and i64 %7, 1
  %24 = icmp eq i64 %7, 1
  br i1 %24, label %31, label %25

25:                                               ; preds = %22
  %26 = and i64 %7, 9223372036854775806
  %27 = fmul double %20, 0.000000e+00
  %28 = fmul double %19, 0.000000e+00
  br label %59

29:                                               ; preds = %112
  %30 = icmp eq i64 %23, 0
  br i1 %30, label %58, label %31

31:                                               ; preds = %29, %22
  %32 = phi i64 [ 0, %22 ], [ %26, %29 ]
  %33 = mul i64 %32, %1
  %34 = getelementptr inbounds { double, double }, ptr %0, i64 %33
  %35 = mul i64 %32, %3
  switch i64 %4, label %44 [
    i64 2, label %39
    i64 1, label %36
  ]

36:                                               ; preds = %31
  %37 = getelementptr inbounds double, ptr %2, i64 %35
  %38 = load double, ptr %37, align 8, !tbaa !48, !noalias !121
  br label %48

39:                                               ; preds = %31
  %40 = getelementptr inbounds { double, double }, ptr %2, i64 %35
  %41 = load double, ptr %40, align 8, !tbaa !48
  %42 = getelementptr inbounds nuw i8, ptr %40, i64 8
  %43 = load double, ptr %42, align 8, !tbaa !48
  br label %48

44:                                               ; preds = %31
  %45 = getelementptr inbounds i64, ptr %2, i64 %35
  %46 = load i64, ptr %45, align 8, !tbaa !58, !noalias !121
  %47 = sitofp i64 %46 to double
  br label %48

48:                                               ; preds = %44, %39, %36
  %49 = phi double [ 0.000000e+00, %44 ], [ %43, %39 ], [ 0.000000e+00, %36 ]
  %50 = phi double [ %47, %44 ], [ %41, %39 ], [ %38, %36 ]
  %51 = fmul double %19, %50
  %52 = fmul double %20, %49
  %53 = fsub double %51, %52
  %54 = fmul double %20, %50
  %55 = fmul double %19, %49
  %56 = fadd double %55, %54
  store double %53, ptr %34, align 8, !tbaa !48
  %57 = getelementptr inbounds nuw i8, ptr %34, i64 8
  store double %56, ptr %57, align 8, !tbaa !48
  br label %58

58:                                               ; preds = %48, %29, %18
  ret void

59:                                               ; preds = %112, %25
  %60 = phi i64 [ 0, %25 ], [ %120, %112 ]
  %61 = mul i64 %60, %1
  %62 = getelementptr inbounds { double, double }, ptr %0, i64 %61
  %63 = mul i64 %60, %3
  switch i64 %4, label %96 [
    i64 2, label %.thread
    i64 1, label %.thread2
  ]

.thread:                                          ; preds = %59
  %64 = getelementptr inbounds { double, double }, ptr %2, i64 %63
  %65 = load double, ptr %64, align 8, !tbaa !48
  %66 = getelementptr inbounds nuw i8, ptr %64, i64 8
  %67 = load double, ptr %66, align 8, !tbaa !48
  %68 = fmul double %19, %65
  %69 = fmul double %20, %67
  %70 = fsub double %68, %69
  %71 = fmul double %20, %65
  %72 = fmul double %19, %67
  %73 = fadd double %71, %72
  store double %70, ptr %62, align 8, !tbaa !48
  %74 = getelementptr inbounds nuw i8, ptr %62, i64 8
  store double %73, ptr %74, align 8, !tbaa !48
  %75 = or disjoint i64 %60, 1
  %76 = mul i64 %75, %1
  %77 = getelementptr inbounds { double, double }, ptr %0, i64 %76
  %78 = mul i64 %75, %3
  %79 = getelementptr inbounds { double, double }, ptr %2, i64 %78
  %80 = load double, ptr %79, align 8, !tbaa !48
  %81 = getelementptr inbounds nuw i8, ptr %79, i64 8
  %82 = load double, ptr %81, align 8, !tbaa !48
  %.pre = fmul double %20, %82
  %.pre3 = fmul double %19, %82
  br label %112

.thread2:                                         ; preds = %59
  %83 = getelementptr inbounds double, ptr %2, i64 %63
  %84 = load double, ptr %83, align 8, !tbaa !48, !noalias !121
  %85 = fmul double %19, %84
  %86 = fsub double %85, %27
  %87 = fmul double %20, %84
  %88 = fadd double %28, %87
  store double %86, ptr %62, align 8, !tbaa !48
  %89 = getelementptr inbounds nuw i8, ptr %62, i64 8
  store double %88, ptr %89, align 8, !tbaa !48
  %90 = or disjoint i64 %60, 1
  %91 = mul i64 %90, %1
  %92 = getelementptr inbounds { double, double }, ptr %0, i64 %91
  %93 = mul i64 %90, %3
  %94 = getelementptr inbounds double, ptr %2, i64 %93
  %95 = load double, ptr %94, align 8, !tbaa !48, !noalias !121
  br label %112

96:                                               ; preds = %59
  %97 = getelementptr inbounds i64, ptr %2, i64 %63
  %98 = load i64, ptr %97, align 8, !tbaa !58, !noalias !121
  %99 = sitofp i64 %98 to double
  %100 = fmul double %19, %99
  %101 = fsub double %100, %27
  %102 = fmul double %20, %99
  %103 = fadd double %28, %102
  store double %101, ptr %62, align 8, !tbaa !48
  %104 = getelementptr inbounds nuw i8, ptr %62, i64 8
  store double %103, ptr %104, align 8, !tbaa !48
  %105 = or disjoint i64 %60, 1
  %106 = mul i64 %105, %1
  %107 = getelementptr inbounds { double, double }, ptr %0, i64 %106
  %108 = mul i64 %105, %3
  %109 = getelementptr inbounds i64, ptr %2, i64 %108
  %110 = load i64, ptr %109, align 8, !tbaa !58, !noalias !121
  %111 = sitofp i64 %110 to double
  br label %112

112:                                              ; preds = %96, %.thread, %.thread2
  %.pre-phi4 = phi double [ %28, %96 ], [ %.pre3, %.thread ], [ %28, %.thread2 ]
  %.pre-phi = phi double [ %27, %96 ], [ %.pre, %.thread ], [ %27, %.thread2 ]
  %113 = phi ptr [ %107, %96 ], [ %77, %.thread ], [ %92, %.thread2 ]
  %114 = phi double [ %111, %96 ], [ %80, %.thread ], [ %95, %.thread2 ]
  %115 = fmul double %19, %114
  %116 = fsub double %115, %.pre-phi
  %117 = fmul double %20, %114
  %118 = fadd double %.pre-phi4, %117
  store double %116, ptr %113, align 8, !tbaa !48
  %119 = getelementptr inbounds nuw i8, ptr %113, i64 8
  store double %118, ptr %119, align 8, !tbaa !48
  %120 = add nuw i64 %60, 2
  %121 = icmp eq i64 %120, %26
  br i1 %121, label %29, label %59, !llvm.loop !63
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @buchar_linalg_divide_c128(ptr noundef writeonly captures(none) %0, i64 noundef %1, ptr noundef readonly captures(none) %2, i64 noundef %3, i64 noundef %4, ptr noundef readonly captures(none) %5, i64 noundef %6, i64 noundef %7) local_unnamed_addr #18 {
  switch i64 %6, label %15 [
    i64 2, label %9
    i64 1, label %13
  ]

9:                                                ; preds = %8
  %10 = load double, ptr %5, align 8, !tbaa !48
  %11 = getelementptr inbounds nuw i8, ptr %5, i64 8
  %12 = load double, ptr %11, align 8, !tbaa !48
  br label %18

13:                                               ; preds = %8
  %14 = load double, ptr %5, align 8, !tbaa !48, !noalias !124
  br label %18

15:                                               ; preds = %8
  %16 = load i64, ptr %5, align 8, !tbaa !58, !noalias !124
  %17 = sitofp i64 %16 to double
  br label %18

18:                                               ; preds = %9, %13, %15
  %19 = phi double [ %17, %15 ], [ %10, %9 ], [ %14, %13 ]
  %20 = phi double [ 0.000000e+00, %15 ], [ %12, %9 ], [ 0.000000e+00, %13 ]
  %21 = icmp sgt i64 %7, 0
  br i1 %21, label %22, label %.loopexit

22:                                               ; preds = %18
  %23 = tail call double @llvm.fabs.f64(double %19)
  %24 = tail call double @llvm.fabs.f64(double %20)
  %25 = fcmp ult double %23, %24
  %26 = fdiv double %20, %19
  %27 = fmul double %20, %26
  %28 = fadd double %19, %27
  %29 = fdiv double %19, %20
  %30 = fmul double %19, %29
  %31 = fadd double %20, %30
  %32 = insertelement <2 x double> poison, double %31, i64 0
  %33 = shufflevector <2 x double> %32, <2 x double> poison, <2 x i32> zeroinitializer
  %34 = insertelement <2 x double> poison, double %28, i64 0
  %35 = shufflevector <2 x double> %34, <2 x double> poison, <2 x i32> zeroinitializer
  br label %36

.loopexit:                                        ; preds = %66, %18
  ret void

36:                                               ; preds = %22, %66
  %37 = phi i64 [ 0, %22 ], [ %70, %66 ]
  %38 = mul i64 %37, %1
  %39 = getelementptr inbounds { double, double }, ptr %0, i64 %38
  %40 = mul i64 %37, %3
  switch i64 %4, label %49 [
    i64 2, label %41
    i64 1, label %46
  ]

41:                                               ; preds = %36
  %42 = getelementptr inbounds { double, double }, ptr %2, i64 %40
  %43 = getelementptr inbounds nuw i8, ptr %42, i64 8
  %44 = load double, ptr %43, align 8, !tbaa !48
  %45 = load double, ptr %42, align 8, !tbaa !48
  br label %53

46:                                               ; preds = %36
  %47 = getelementptr inbounds double, ptr %2, i64 %40
  %48 = load double, ptr %47, align 8, !tbaa !48, !noalias !127
  br label %53

49:                                               ; preds = %36
  %50 = getelementptr inbounds i64, ptr %2, i64 %40
  %51 = load i64, ptr %50, align 8, !tbaa !58, !noalias !127
  %52 = sitofp i64 %51 to double
  br label %53

53:                                               ; preds = %41, %46, %49
  %54 = phi double [ 0.000000e+00, %49 ], [ %44, %41 ], [ 0.000000e+00, %46 ]
  %55 = phi double [ %52, %49 ], [ %45, %41 ], [ %48, %46 ]
  br i1 %25, label %61, label %56

56:                                               ; preds = %53
  %57 = fmul double %26, %54
  %58 = fmul double %26, %55
  %59 = fsub double %54, %58
  %60 = fadd double %55, %57
  br label %66

61:                                               ; preds = %53
  %62 = fmul double %29, %55
  %63 = fmul double %29, %54
  %64 = fsub double %63, %55
  %65 = fadd double %54, %62
  br label %66

66:                                               ; preds = %56, %61
  %.sink = phi double [ %60, %56 ], [ %65, %61 ]
  %.sink5 = phi double [ %59, %56 ], [ %64, %61 ]
  %.sink3 = phi <2 x double> [ %35, %56 ], [ %33, %61 ]
  %67 = insertelement <2 x double> poison, double %.sink, i64 0
  %68 = insertelement <2 x double> %67, double %.sink5, i64 1
  %69 = fdiv <2 x double> %68, %.sink3
  store <2 x double> %69, ptr %39, align 8, !tbaa !48
  %70 = add nuw nsw i64 %37, 1
  %71 = icmp eq i64 %70, %7
  br i1 %71, label %.loopexit, label %36, !llvm.loop !64
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @buchar_linalg_dot_c128(ptr noundef writeonly captures(none) %0, ptr noundef readonly captures(none) %1, i64 noundef %2, i64 noundef %3, ptr noundef readonly captures(none) %4, i64 noundef %5, i64 noundef %6, i64 noundef %7) local_unnamed_addr #18 {
  %9 = icmp sgt i64 %7, 0
  br i1 %9, label %.preheader, label %.loopexit

.loopexit:                                        ; preds = %42, %8
  %10 = phi <2 x double> [ zeroinitializer, %8 ], [ %53, %42 ]
  store <2 x double> %10, ptr %0, align 8, !tbaa !48
  ret void

.preheader:                                       ; preds = %8, %42
  %11 = phi i64 [ %54, %42 ], [ 0, %8 ]
  %12 = phi <2 x double> [ %53, %42 ], [ zeroinitializer, %8 ]
  %13 = mul i64 %11, %2
  switch i64 %3, label %22 [
    i64 2, label %14
    i64 1, label %19
  ]

14:                                               ; preds = %.preheader
  %15 = getelementptr inbounds { double, double }, ptr %1, i64 %13
  %16 = getelementptr inbounds nuw i8, ptr %15, i64 8
  %17 = load double, ptr %15, align 8, !tbaa !48
  %18 = load double, ptr %16, align 8, !tbaa !48
  br label %26

19:                                               ; preds = %.preheader
  %20 = getelementptr inbounds double, ptr %1, i64 %13
  %21 = load double, ptr %20, align 8, !tbaa !48, !noalias !130
  br label %26

22:                                               ; preds = %.preheader
  %23 = getelementptr inbounds i64, ptr %1, i64 %13
  %24 = load i64, ptr %23, align 8, !tbaa !58, !noalias !130
  %25 = sitofp i64 %24 to double
  br label %26

26:                                               ; preds = %14, %19, %22
  %27 = phi double [ 0.000000e+00, %22 ], [ %18, %14 ], [ 0.000000e+00, %19 ]
  %28 = phi double [ %25, %22 ], [ %17, %14 ], [ %21, %19 ]
  %29 = mul i64 %11, %5
  switch i64 %6, label %38 [
    i64 2, label %30
    i64 1, label %35
  ]

30:                                               ; preds = %26
  %31 = getelementptr inbounds { double, double }, ptr %4, i64 %29
  %32 = load double, ptr %31, align 8, !tbaa !48
  %33 = getelementptr inbounds nuw i8, ptr %31, i64 8
  %34 = load double, ptr %33, align 8, !tbaa !48
  br label %42

35:                                               ; preds = %26
  %36 = getelementptr inbounds double, ptr %4, i64 %29
  %37 = load double, ptr %36, align 8, !tbaa !48, !noalias !133
  br label %42

38:                                               ; preds = %26
  %39 = getelementptr inbounds i64, ptr %4, i64 %29
  %40 = load i64, ptr %39, align 8, !tbaa !58, !noalias !133
  %41 = sitofp i64 %40 to double
  br label %42

42:                                               ; preds = %30, %35, %38
  %43 = phi double [ 0.000000e+00, %38 ], [ %34, %30 ], [ 0.000000e+00, %35 ]
  %44 = phi double [ %41, %38 ], [ %32, %30 ], [ %37, %35 ]
  %45 = fmul double %28, %44
  %46 = fmul double %27, %43
  %47 = fmul double %28, %43
  %48 = fmul double %27, %44
  %49 = fsub double %47, %48
  %50 = fadd double %46, %45
  %51 = insertelement <2 x double> poison, double %50, i64 0
  %52 = insertelement <2 x double> %51, double %49, i64 1
  %53 = fadd <2 x double> %12, %52
  %54 = add nuw nsw i64 %11, 1
  %55 = icmp eq i64 %54, %7
  br i1 %55, label %.loopexit, label %.preheader, !llvm.loop !92
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @buchar_linalg_hadamard_c128(ptr noundef writeonly captures(none) %0, i64 noundef %1, ptr noundef readonly captures(none) %2, i64 noundef %3, i64 noundef %4, ptr noundef readonly captures(none) %5, i64 noundef %6, i64 noundef %7, i64 noundef %8) local_unnamed_addr #18 {
  %10 = icmp sgt i64 %8, 0
  br i1 %10, label %.preheader, label %.loopexit

.loopexit:                                        ; preds = %43, %9
  ret void

.preheader:                                       ; preds = %9, %43
  %11 = phi i64 [ %53, %43 ], [ 0, %9 ]
  %12 = mul i64 %11, %1
  %13 = getelementptr inbounds { double, double }, ptr %0, i64 %12
  %14 = mul i64 %11, %3
  switch i64 %4, label %23 [
    i64 2, label %15
    i64 1, label %20
  ]

15:                                               ; preds = %.preheader
  %16 = getelementptr inbounds { double, double }, ptr %2, i64 %14
  %17 = load double, ptr %16, align 8, !tbaa !48
  %18 = getelementptr inbounds nuw i8, ptr %16, i64 8
  %19 = load double, ptr %18, align 8, !tbaa !48
  br label %27

20:                                               ; preds = %.preheader
  %21 = getelementptr inbounds double, ptr %2, i64 %14
  %22 = load double, ptr %21, align 8, !tbaa !48, !noalias !136
  br label %27

23:                                               ; preds = %.preheader
  %24 = getelementptr inbounds i64, ptr %2, i64 %14
  %25 = load i64, ptr %24, align 8, !tbaa !58, !noalias !136
  %26 = sitofp i64 %25 to double
  br label %27

27:                                               ; preds = %15, %20, %23
  %28 = phi double [ 0.000000e+00, %23 ], [ %19, %15 ], [ 0.000000e+00, %20 ]
  %29 = phi double [ %26, %23 ], [ %17, %15 ], [ %22, %20 ]
  %30 = mul i64 %11, %6
  switch i64 %7, label %39 [
    i64 2, label %31
    i64 1, label %36
  ]

31:                                               ; preds = %27
  %32 = getelementptr inbounds { double, double }, ptr %5, i64 %30
  %33 = load double, ptr %32, align 8, !tbaa !48
  %34 = getelementptr inbounds nuw i8, ptr %32, i64 8
  %35 = load double, ptr %34, align 8, !tbaa !48
  br label %43

36:                                               ; preds = %27
  %37 = getelementptr inbounds double, ptr %5, i64 %30
  %38 = load double, ptr %37, align 8, !tbaa !48, !noalias !139
  br label %43

39:                                               ; preds = %27
  %40 = getelementptr inbounds i64, ptr %5, i64 %30
  %41 = load i64, ptr %40, align 8, !tbaa !58, !noalias !139
  %42 = sitofp i64 %41 to double
  br label %43

43:                                               ; preds = %31, %36, %39
  %44 = phi double [ 0.000000e+00, %39 ], [ %35, %31 ], [ 0.000000e+00, %36 ]
  %45 = phi double [ %42, %39 ], [ %33, %31 ], [ %38, %36 ]
  %46 = fmul double %29, %45
  %47 = fmul double %28, %44
  %48 = fsub double %46, %47
  %49 = fmul double %29, %44
  %50 = fmul double %28, %45
  %51 = fadd double %49, %50
  store double %48, ptr %13, align 8, !tbaa !48
  %52 = getelementptr inbounds nuw i8, ptr %13, i64 8
  store double %51, ptr %52, align 8, !tbaa !48
  %53 = add nuw nsw i64 %11, 1
  %54 = icmp eq i64 %53, %8
  br i1 %54, label %.loopexit, label %.preheader, !llvm.loop !53
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @buchar_linalg_axpy_c128(ptr noundef captures(none) %0, i64 noundef %1, ptr noundef readonly captures(none) %2, i64 noundef %3, ptr noundef readonly captures(none) %4, i64 noundef %5, i64 noundef %6, i64 noundef %7) local_unnamed_addr #18 {
  switch i64 %3, label %14 [
    i64 2, label %9
    i64 1, label %11
  ]

9:                                                ; preds = %8
  %10 = load <2 x double>, ptr %2, align 8, !tbaa !48
  br label %18

11:                                               ; preds = %8
  %12 = load double, ptr %2, align 8, !tbaa !48, !noalias !142
  %13 = insertelement <2 x double> <double poison, double 0.000000e+00>, double %12, i64 0
  br label %18

14:                                               ; preds = %8
  %15 = load i64, ptr %2, align 8, !tbaa !58, !noalias !142
  %16 = sitofp i64 %15 to double
  %17 = insertelement <2 x double> <double poison, double 0.000000e+00>, double %16, i64 0
  br label %18

18:                                               ; preds = %9, %11, %14
  %19 = phi <2 x double> [ %17, %14 ], [ %10, %9 ], [ %13, %11 ]
  %20 = icmp sgt i64 %7, 0
  br i1 %20, label %21, label %.loopexit

21:                                               ; preds = %18
  %22 = shufflevector <2 x double> %19, <2 x double> poison, <2 x i32> <i32 1, i32 0>
  br label %23

.loopexit:                                        ; preds = %40, %18
  ret void

23:                                               ; preds = %21, %40
  %24 = phi i64 [ %54, %40 ], [ 0, %21 ]
  %25 = mul i64 %24, %1
  %26 = getelementptr inbounds { double, double }, ptr %0, i64 %25
  %27 = mul i64 %24, %5
  switch i64 %6, label %36 [
    i64 2, label %28
    i64 1, label %33
  ]

28:                                               ; preds = %23
  %29 = getelementptr inbounds { double, double }, ptr %4, i64 %27
  %30 = load double, ptr %29, align 8, !tbaa !48
  %31 = getelementptr inbounds nuw i8, ptr %29, i64 8
  %32 = load double, ptr %31, align 8, !tbaa !48
  br label %40

33:                                               ; preds = %23
  %34 = getelementptr inbounds double, ptr %4, i64 %27
  %35 = load double, ptr %34, align 8, !tbaa !48, !noalias !145
  br label %40

36:                                               ; preds = %23
  %37 = getelementptr inbounds i64, ptr %4, i64 %27
  %38 = load i64, ptr %37, align 8, !tbaa !58, !noalias !145
  %39 = sitofp i64 %38 to double
  br label %40

40:                                               ; preds = %28, %33, %36
  %41 = phi double [ %39, %36 ], [ %30, %28 ], [ %35, %33 ]
  %42 = phi double [ 0.000000e+00, %36 ], [ %32, %28 ], [ 0.000000e+00, %33 ]
  %43 = insertelement <2 x double> poison, double %41, i64 0
  %44 = shufflevector <2 x double> %43, <2 x double> poison, <2 x i32> zeroinitializer
  %45 = fmul <2 x double> %19, %44
  %46 = insertelement <2 x double> poison, double %42, i64 0
  %47 = shufflevector <2 x double> %46, <2 x double> poison, <2 x i32> zeroinitializer
  %48 = fmul <2 x double> %22, %47
  %49 = fsub <2 x double> %45, %48
  %50 = fadd <2 x double> %45, %48
  %51 = shufflevector <2 x double> %49, <2 x double> %50, <2 x i32> <i32 0, i32 3>
  %52 = load <2 x double>, ptr %26, align 8, !tbaa !48
  %53 = fadd <2 x double> %52, %51
  store <2 x double> %53, ptr %26, align 8, !tbaa !48
  %54 = add nuw nsw i64 %24, 1
  %55 = icmp eq i64 %54, %7
  br i1 %55, label %.loopexit, label %23, !llvm.loop !71
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @buchar_linalg_fill_c128(ptr noundef writeonly captures(none) %0, i64 noundef %1, ptr noundef readonly captures(none) %2, i64 noundef %3, i64 noundef %4) local_unnamed_addr #18 {
  switch i64 %3, label %11 [
    i64 2, label %6
    i64 1, label %8
  ]

6:                                                ; preds = %5
  %7 = load <2 x double>, ptr %2, align 8, !tbaa !48
  br label %15

8:                                                ; preds = %5
  %9 = load double, ptr %2, align 8, !tbaa !48, !noalias !148
  %10 = insertelement <2 x double> <double poison, double 0.000000e+00>, double %9, i64 0
  br label %15

11:                                               ; preds = %5
  %12 = load i64, ptr %2, align 8, !tbaa !58, !noalias !148
  %13 = sitofp i64 %12 to double
  %14 = insertelement <2 x double> <double poison, double 0.000000e+00>, double %13, i64 0
  br label %15

15:                                               ; preds = %6, %8, %11
  %16 = phi <2 x double> [ %14, %11 ], [ %7, %6 ], [ %10, %8 ]
  %17 = icmp sgt i64 %4, 0
  br i1 %17, label %18, label %.loopexit

18:                                               ; preds = %15
  %19 = icmp samesign ugt i64 %4, 3
  %20 = icmp eq i64 %1, 1
  %21 = and i1 %20, %19
  br i1 %21, label %22, label %50

22:                                               ; preds = %18
  %23 = icmp samesign ult i64 %4, 16
  br i1 %23, label %._crit_edge, label %24

._crit_edge:                                      ; preds = %22
  %.pre = shufflevector <2 x double> %16, <2 x double> poison, <8 x i32> <i32 0, i32 1, i32 0, i32 1, i32 0, i32 1, i32 0, i32 1>
  br label %40

24:                                               ; preds = %22
  %25 = and i64 %4, 9223372036854775792
  %26 = shufflevector <2 x double> %16, <2 x double> poison, <8 x i32> <i32 0, i32 1, i32 0, i32 1, i32 0, i32 1, i32 0, i32 1>
  br label %27

27:                                               ; preds = %27, %24
  %28 = phi i64 [ 0, %24 ], [ %33, %27 ]
  %29 = getelementptr inbounds nuw { double, double }, ptr %0, i64 %28
  %30 = getelementptr i8, ptr %29, i64 64
  %31 = getelementptr i8, ptr %29, i64 128
  %32 = getelementptr i8, ptr %29, i64 192
  store <8 x double> %26, ptr %29, align 8, !tbaa !48
  store <8 x double> %26, ptr %30, align 8, !tbaa !48
  store <8 x double> %26, ptr %31, align 8, !tbaa !48
  store <8 x double> %26, ptr %32, align 8, !tbaa !48
  %33 = add nuw nsw i64 %28, 16
  %34 = icmp eq i64 %33, %25
  br i1 %34, label %35, label %27, !llvm.loop !151

35:                                               ; preds = %27
  %36 = icmp eq i64 %4, %25
  br i1 %36, label %.loopexit, label %37

37:                                               ; preds = %35
  %38 = and i64 %4, 12
  %39 = icmp eq i64 %38, 0
  br i1 %39, label %50, label %40, !prof !152

40:                                               ; preds = %._crit_edge, %37
  %.pre-phi = phi <8 x double> [ %.pre, %._crit_edge ], [ %26, %37 ]
  %41 = phi i64 [ 0, %._crit_edge ], [ %25, %37 ]
  %42 = and i64 %4, 9223372036854775804
  br label %43

43:                                               ; preds = %43, %40
  %44 = phi i64 [ %41, %40 ], [ %46, %43 ]
  %45 = getelementptr inbounds { double, double }, ptr %0, i64 %44
  store <8 x double> %.pre-phi, ptr %45, align 8, !tbaa !48
  %46 = add nuw i64 %44, 4
  %47 = icmp eq i64 %46, %42
  br i1 %47, label %48, label %43, !llvm.loop !153

48:                                               ; preds = %43
  %49 = icmp eq i64 %4, %42
  br i1 %49, label %.loopexit, label %50

50:                                               ; preds = %18, %37, %48
  %51 = phi i64 [ 0, %18 ], [ %25, %37 ], [ %42, %48 ]
  %52 = sub nsw i64 %4, %51
  %53 = and i64 %52, 7
  %54 = icmp eq i64 %53, 0
  br i1 %54, label %.loopexit4, label %.preheader3

.preheader3:                                      ; preds = %50, %.preheader3
  %55 = phi i64 [ %59, %.preheader3 ], [ %51, %50 ]
  %56 = phi i64 [ %60, %.preheader3 ], [ 0, %50 ]
  %57 = mul i64 %55, %1
  %58 = getelementptr inbounds { double, double }, ptr %0, i64 %57
  store <2 x double> %16, ptr %58, align 8, !tbaa !48
  %59 = add nuw nsw i64 %55, 1
  %60 = add nuw nsw i64 %56, 1
  %61 = icmp eq i64 %60, %53
  br i1 %61, label %.loopexit4, label %.preheader3, !llvm.loop !154

.loopexit4:                                       ; preds = %.preheader3, %50
  %62 = phi i64 [ %51, %50 ], [ %59, %.preheader3 ]
  %63 = sub nsw i64 %51, %4
  %64 = icmp ugt i64 %63, -8
  br i1 %64, label %.loopexit, label %.preheader

.loopexit:                                        ; preds = %.preheader, %.loopexit4, %35, %48, %15
  ret void

.preheader:                                       ; preds = %.loopexit4, %.preheader
  %65 = phi i64 [ %89, %.preheader ], [ %62, %.loopexit4 ]
  %66 = mul i64 %65, %1
  %67 = getelementptr inbounds { double, double }, ptr %0, i64 %66
  store <2 x double> %16, ptr %67, align 8, !tbaa !48
  %68 = add nuw nsw i64 %65, 1
  %69 = mul i64 %68, %1
  %70 = getelementptr inbounds { double, double }, ptr %0, i64 %69
  store <2 x double> %16, ptr %70, align 8, !tbaa !48
  %71 = add nuw nsw i64 %65, 2
  %72 = mul i64 %71, %1
  %73 = getelementptr inbounds { double, double }, ptr %0, i64 %72
  store <2 x double> %16, ptr %73, align 8, !tbaa !48
  %74 = add nuw nsw i64 %65, 3
  %75 = mul i64 %74, %1
  %76 = getelementptr inbounds { double, double }, ptr %0, i64 %75
  store <2 x double> %16, ptr %76, align 8, !tbaa !48
  %77 = add nuw nsw i64 %65, 4
  %78 = mul i64 %77, %1
  %79 = getelementptr inbounds { double, double }, ptr %0, i64 %78
  store <2 x double> %16, ptr %79, align 8, !tbaa !48
  %80 = add nuw nsw i64 %65, 5
  %81 = mul i64 %80, %1
  %82 = getelementptr inbounds { double, double }, ptr %0, i64 %81
  store <2 x double> %16, ptr %82, align 8, !tbaa !48
  %83 = add nuw nsw i64 %65, 6
  %84 = mul i64 %83, %1
  %85 = getelementptr inbounds { double, double }, ptr %0, i64 %84
  store <2 x double> %16, ptr %85, align 8, !tbaa !48
  %86 = add nuw nsw i64 %65, 7
  %87 = mul i64 %86, %1
  %88 = getelementptr inbounds { double, double }, ptr %0, i64 %87
  store <2 x double> %16, ptr %88, align 8, !tbaa !48
  %89 = add nuw nsw i64 %65, 8
  %90 = icmp eq i64 %89, %4
  br i1 %90, label %.loopexit, label %.preheader, !llvm.loop !155
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @buchar_linalg_copy_c128(ptr noundef writeonly captures(none) %0, i64 noundef %1, ptr noundef readonly captures(none) %2, i64 noundef %3, i64 noundef %4, i64 noundef %5) local_unnamed_addr #18 {
  %7 = icmp sgt i64 %5, 0
  br i1 %7, label %8, label %36

8:                                                ; preds = %6
  %9 = and i64 %5, 1
  %10 = icmp eq i64 %5, 1
  br i1 %10, label %15, label %11

11:                                               ; preds = %8
  %12 = and i64 %5, 9223372036854775806
  br label %37

13:                                               ; preds = %73
  %14 = icmp eq i64 %9, 0
  br i1 %14, label %36, label %15

15:                                               ; preds = %13, %8
  %16 = phi i64 [ 0, %8 ], [ %12, %13 ]
  %17 = mul i64 %16, %1
  %18 = getelementptr inbounds { double, double }, ptr %0, i64 %17
  %19 = mul i64 %16, %3
  switch i64 %4, label %28 [
    i64 2, label %23
    i64 1, label %20
  ]

20:                                               ; preds = %15
  %21 = getelementptr inbounds double, ptr %2, i64 %19
  %22 = load double, ptr %21, align 8, !tbaa !48, !noalias !156
  br label %32

23:                                               ; preds = %15
  %24 = getelementptr inbounds { double, double }, ptr %2, i64 %19
  %25 = load double, ptr %24, align 8, !tbaa !48
  %26 = getelementptr inbounds nuw i8, ptr %24, i64 8
  %27 = load double, ptr %26, align 8, !tbaa !48
  br label %32

28:                                               ; preds = %15
  %29 = getelementptr inbounds i64, ptr %2, i64 %19
  %30 = load i64, ptr %29, align 8, !tbaa !58, !noalias !156
  %31 = sitofp i64 %30 to double
  br label %32

32:                                               ; preds = %28, %23, %20
  %33 = phi double [ 0.000000e+00, %28 ], [ %27, %23 ], [ 0.000000e+00, %20 ]
  %34 = phi double [ %31, %28 ], [ %25, %23 ], [ %22, %20 ]
  store double %34, ptr %18, align 8, !tbaa !48
  %35 = getelementptr inbounds nuw i8, ptr %18, i64 8
  store double %33, ptr %35, align 8, !tbaa !48
  br label %36

36:                                               ; preds = %32, %13, %6
  ret void

37:                                               ; preds = %73, %11
  %38 = phi i64 [ 0, %11 ], [ %78, %73 ]
  %39 = mul i64 %38, %1
  %40 = getelementptr inbounds { double, double }, ptr %0, i64 %39
  %41 = mul i64 %38, %3
  switch i64 %4, label %61 [
    i64 2, label %.thread
    i64 1, label %.thread2
  ]

.thread:                                          ; preds = %37
  %42 = getelementptr inbounds { double, double }, ptr %2, i64 %41
  %43 = load <2 x double>, ptr %42, align 8, !tbaa !48
  store <2 x double> %43, ptr %40, align 8, !tbaa !48
  %44 = or disjoint i64 %38, 1
  %45 = mul i64 %44, %1
  %46 = getelementptr inbounds { double, double }, ptr %0, i64 %45
  %47 = mul i64 %44, %3
  %48 = getelementptr inbounds { double, double }, ptr %2, i64 %47
  %49 = load double, ptr %48, align 8, !tbaa !48
  %50 = getelementptr inbounds nuw i8, ptr %48, i64 8
  %51 = load double, ptr %50, align 8, !tbaa !48
  br label %73

.thread2:                                         ; preds = %37
  %52 = getelementptr inbounds double, ptr %2, i64 %41
  %53 = load double, ptr %52, align 8, !tbaa !48, !noalias !156
  %54 = insertelement <2 x double> <double poison, double 0.000000e+00>, double %53, i64 0
  store <2 x double> %54, ptr %40, align 8, !tbaa !48
  %55 = or disjoint i64 %38, 1
  %56 = mul i64 %55, %1
  %57 = getelementptr inbounds { double, double }, ptr %0, i64 %56
  %58 = mul i64 %55, %3
  %59 = getelementptr inbounds double, ptr %2, i64 %58
  %60 = load double, ptr %59, align 8, !tbaa !48, !noalias !156
  br label %73

61:                                               ; preds = %37
  %62 = getelementptr inbounds i64, ptr %2, i64 %41
  %63 = load i64, ptr %62, align 8, !tbaa !58, !noalias !156
  %64 = sitofp i64 %63 to double
  store double %64, ptr %40, align 8, !tbaa !48
  %65 = getelementptr inbounds nuw i8, ptr %40, i64 8
  store double 0.000000e+00, ptr %65, align 8, !tbaa !48
  %66 = or disjoint i64 %38, 1
  %67 = mul i64 %66, %1
  %68 = getelementptr inbounds { double, double }, ptr %0, i64 %67
  %69 = mul i64 %66, %3
  %70 = getelementptr inbounds i64, ptr %2, i64 %69
  %71 = load i64, ptr %70, align 8, !tbaa !58, !noalias !156
  %72 = sitofp i64 %71 to double
  br label %73

73:                                               ; preds = %61, %.thread, %.thread2
  %74 = phi ptr [ %68, %61 ], [ %46, %.thread ], [ %57, %.thread2 ]
  %75 = phi double [ 0.000000e+00, %61 ], [ %51, %.thread ], [ 0.000000e+00, %.thread2 ]
  %76 = phi double [ %72, %61 ], [ %49, %.thread ], [ %60, %.thread2 ]
  store double %76, ptr %74, align 8, !tbaa !48
  %77 = getelementptr inbounds nuw i8, ptr %74, i64 8
  store double %75, ptr %77, align 8, !tbaa !48
  %78 = add nuw i64 %38, 2
  %79 = icmp eq i64 %78, %12
  br i1 %79, label %13, label %37, !llvm.loop !81
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #4 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.178, ptr noundef nonnull @.str.129) #26
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.178, ptr noundef %0) #26
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.187)
  tail call void @exit(i32 noundef 1) #27
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #4 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.178, ptr noundef nonnull @.str.2.176) #26
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.178, ptr noundef %0) #26
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.178, ptr noundef nonnull @.str.3.132) #26
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.135, i64 noundef %1) #26
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.188)
  tail call void @exit(i32 noundef 1) #27
  unreachable
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias ptr @bucle_pool_malloc(i64 noundef %0) local_unnamed_addr #19 {
  %2 = icmp ult i64 %0, 257
  br i1 %2, label %3, label %87

3:                                                ; preds = %1
  %4 = add nuw nsw i64 %0, 15
  %5 = lshr i64 %4, 4
  %6 = tail call range(i64 0, 17) i64 @llvm.umax.i64(i64 %5, i64 1)
  %7 = shl nuw nsw i64 %6, 4
  %8 = add nuw nsw i64 %7, 16
  %9 = getelementptr inbounds nuw ptr, ptr @pool_current_page, i64 %6
  %10 = load ptr, ptr %9, align 8, !tbaa !159
  %11 = icmp eq ptr %10, null
  br i1 %11, label %25, label %12

12:                                               ; preds = %3
  %13 = getelementptr inbounds nuw i8, ptr %10, i64 16
  %14 = load ptr, ptr %13, align 8, !tbaa !160
  %15 = icmp eq ptr %14, null
  br i1 %15, label %16, label %71

16:                                               ; preds = %12
  %17 = getelementptr inbounds nuw i8, ptr %10, i64 32
  %18 = load ptr, ptr %17, align 8, !tbaa !164
  %19 = getelementptr inbounds nuw i8, ptr %10, i64 24
  %20 = load ptr, ptr %19, align 8, !tbaa !165
  %21 = ptrtoint ptr %18 to i64
  %22 = ptrtoint ptr %20 to i64
  %23 = sub i64 %21, %22
  %24 = icmp ult i64 %23, %8
  br i1 %24, label %25, label %76

25:                                               ; preds = %16, %3
  %26 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %6
  %27 = load ptr, ptr %26, align 8, !tbaa !159
  %28 = icmp eq ptr %27, null
  br i1 %28, label %44, label %29

29:                                               ; preds = %25
  %30 = getelementptr inbounds nuw i8, ptr %27, i64 8
  %31 = load ptr, ptr %30, align 8, !tbaa !166
  %32 = icmp eq ptr %31, null
  %33 = load ptr, ptr %27, align 8, !tbaa !167
  br i1 %32, label %35, label %34

34:                                               ; preds = %29
  store ptr %33, ptr %31, align 8, !tbaa !167
  br label %40

35:                                               ; preds = %29
  %36 = getelementptr inbounds nuw i8, ptr %27, i64 44
  %37 = load i32, ptr %36, align 4, !tbaa !168
  %38 = zext i32 %37 to i64
  %39 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %38
  store ptr %33, ptr %39, align 8, !tbaa !159
  br label %40

40:                                               ; preds = %35, %34
  %41 = icmp eq ptr %33, null
  br i1 %41, label %66, label %42

42:                                               ; preds = %40
  %43 = getelementptr inbounds nuw i8, ptr %33, i64 8
  store ptr %31, ptr %43, align 8, !tbaa !166
  br label %66

44:                                               ; preds = %25
  %45 = load ptr, ptr @pool_empty_pages, align 8, !tbaa !159
  %46 = icmp eq ptr %45, null
  br i1 %46, label %51, label %47

47:                                               ; preds = %44
  %48 = load ptr, ptr %45, align 8, !tbaa !167
  store ptr %48, ptr @pool_empty_pages, align 8, !tbaa !159
  %49 = load i32, ptr @pool_empty_count, align 4, !tbaa !31
  %50 = add i32 %49, -1
  store i32 %50, ptr @pool_empty_count, align 4, !tbaa !31
  br label %57

51:                                               ; preds = %44
  %52 = tail call dereferenceable_or_null(65536) ptr @malloc(i64 noundef 65536) #29
  %53 = icmp eq ptr %52, null
  br i1 %53, label %98, label %54

54:                                               ; preds = %51
  %55 = getelementptr inbounds nuw i8, ptr %52, i64 65536
  %56 = getelementptr inbounds nuw i8, ptr %52, i64 32
  store ptr %55, ptr %56, align 8, !tbaa !164
  br label %57

57:                                               ; preds = %47, %54
  %58 = phi ptr [ %45, %47 ], [ %52, %54 ]
  %59 = getelementptr inbounds nuw i8, ptr %58, i64 48
  store i32 0, ptr %59, align 8, !tbaa !169
  %60 = trunc nuw nsw i64 %6 to i32
  %61 = getelementptr inbounds nuw i8, ptr %58, i64 44
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %58, i8 0, i64 16, i1 false)
  store i32 %60, ptr %61, align 4, !tbaa !168
  %62 = getelementptr inbounds nuw i8, ptr %58, i64 16
  store ptr null, ptr %62, align 8, !tbaa !160
  %63 = getelementptr inbounds nuw i8, ptr %58, i64 64
  %64 = getelementptr inbounds nuw i8, ptr %58, i64 24
  store ptr %63, ptr %64, align 8, !tbaa !165
  %65 = getelementptr inbounds nuw i8, ptr %58, i64 40
  store i32 0, ptr %65, align 8, !tbaa !170
  store ptr %58, ptr %9, align 8, !tbaa !159
  br label %76

66:                                               ; preds = %42, %40
  %67 = getelementptr inbounds nuw i8, ptr %27, i64 48
  store i32 0, ptr %67, align 8, !tbaa !169
  %68 = getelementptr inbounds nuw i8, ptr %27, i64 16
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %27, i8 0, i64 16, i1 false)
  %69 = load ptr, ptr %68, align 8, !tbaa !160
  store ptr %27, ptr %9, align 8, !tbaa !159
  %70 = icmp eq ptr %69, null
  br i1 %70, label %._crit_edge, label %71

._crit_edge:                                      ; preds = %66
  %.phi.trans.insert = getelementptr inbounds nuw i8, ptr %27, i64 24
  %.pre = load ptr, ptr %.phi.trans.insert, align 8, !tbaa !165
  br label %76

71:                                               ; preds = %12, %66
  %72 = phi ptr [ %27, %66 ], [ %10, %12 ]
  %73 = phi ptr [ %69, %66 ], [ %14, %12 ]
  %74 = getelementptr inbounds nuw i8, ptr %72, i64 16
  %75 = load ptr, ptr %73, align 8, !tbaa !171
  store ptr %75, ptr %74, align 8, !tbaa !160
  br label %81

76:                                               ; preds = %._crit_edge, %16, %57
  %77 = phi ptr [ %63, %57 ], [ %.pre, %._crit_edge ], [ %20, %16 ]
  %78 = phi ptr [ %58, %57 ], [ %27, %._crit_edge ], [ %10, %16 ]
  %79 = getelementptr inbounds nuw i8, ptr %78, i64 24
  %80 = getelementptr inbounds nuw i8, ptr %77, i64 %8
  store ptr %80, ptr %79, align 8, !tbaa !165
  br label %81

81:                                               ; preds = %76, %71
  %82 = phi ptr [ %72, %71 ], [ %78, %76 ]
  %83 = phi ptr [ %73, %71 ], [ %77, %76 ]
  %84 = getelementptr inbounds nuw i8, ptr %82, i64 40
  %85 = load i32, ptr %84, align 8, !tbaa !170
  %86 = add i32 %85, 1
  store i32 %86, ptr %84, align 8, !tbaa !170
  store ptr %82, ptr %83, align 8, !tbaa !173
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
  store ptr null, ptr %91, align 8, !tbaa !173
  br label %94

94:                                               ; preds = %81, %93
  %95 = phi ptr [ %91, %93 ], [ %83, %81 ]
  %96 = getelementptr inbounds nuw i8, ptr %95, i64 8
  store i64 5498700876338124098, ptr %96, align 8, !tbaa !100
  %97 = getelementptr inbounds nuw i8, ptr %95, i64 16
  br label %98

98:                                               ; preds = %94, %51, %89, %87
  %99 = phi ptr [ null, %87 ], [ null, %89 ], [ null, %51 ], [ %97, %94 ]
  ret ptr %99
}

; Function Attrs: nounwind allockind("free") uwtable
define dso_local void @bucle_pool_free(ptr allocptr noundef %0) local_unnamed_addr #20 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %64, label %3

3:                                                ; preds = %1
  %4 = getelementptr inbounds i8, ptr %0, i64 -8
  %5 = load i64, ptr %4, align 8, !tbaa !100
  %6 = icmp eq i64 %5, 5498700876338124098
  br i1 %6, label %8, label %7, !prof !174

7:                                                ; preds = %3
  tail call fastcc void @pool_foreign_block(ptr noundef nonnull @.str.174) #30
  unreachable

8:                                                ; preds = %3
  %9 = getelementptr inbounds i8, ptr %0, i64 -16
  %10 = load ptr, ptr %9, align 8, !tbaa !173
  %11 = icmp eq ptr %10, null
  br i1 %11, label %12, label %13

12:                                               ; preds = %8
  tail call void @free(ptr noundef nonnull %9)
  br label %64

13:                                               ; preds = %8
  %14 = getelementptr inbounds nuw i8, ptr %10, i64 16
  %15 = load ptr, ptr %14, align 8, !tbaa !160
  store ptr %15, ptr %9, align 8, !tbaa !171
  store ptr %9, ptr %14, align 8, !tbaa !160
  %16 = getelementptr inbounds nuw i8, ptr %10, i64 40
  %17 = load i32, ptr %16, align 8, !tbaa !170
  %18 = add i32 %17, -1
  store i32 %18, ptr %16, align 8, !tbaa !170
  %19 = getelementptr inbounds nuw i8, ptr %10, i64 44
  %20 = load i32, ptr %19, align 4, !tbaa !168
  %21 = zext i32 %20 to i64
  %22 = getelementptr inbounds nuw ptr, ptr @pool_current_page, i64 %21
  %23 = load ptr, ptr %22, align 8, !tbaa !159
  %24 = icmp eq ptr %10, %23
  %25 = icmp eq i32 %18, 0
  br i1 %24, label %26, label %30

26:                                               ; preds = %13
  br i1 %25, label %27, label %64

27:                                               ; preds = %26
  store ptr null, ptr %14, align 8, !tbaa !160
  %28 = getelementptr inbounds nuw i8, ptr %10, i64 64
  %29 = getelementptr inbounds nuw i8, ptr %10, i64 24
  store ptr %28, ptr %29, align 8, !tbaa !165
  store i32 0, ptr %16, align 8, !tbaa !170
  br label %64

30:                                               ; preds = %13
  %31 = getelementptr inbounds nuw i8, ptr %10, i64 48
  %32 = load i32, ptr %31, align 8, !tbaa !169
  %33 = icmp eq i32 %32, 0
  br i1 %25, label %34, label %55

34:                                               ; preds = %30
  br i1 %33, label %48, label %35

35:                                               ; preds = %34
  %36 = getelementptr inbounds nuw i8, ptr %10, i64 8
  %37 = load ptr, ptr %36, align 8, !tbaa !166
  %38 = icmp eq ptr %37, null
  %39 = load ptr, ptr %10, align 8, !tbaa !167
  br i1 %38, label %41, label %40

40:                                               ; preds = %35
  store ptr %39, ptr %37, align 8, !tbaa !167
  br label %43

41:                                               ; preds = %35
  %42 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %21
  store ptr %39, ptr %42, align 8, !tbaa !159
  br label %43

43:                                               ; preds = %41, %40
  %44 = icmp eq ptr %39, null
  br i1 %44, label %47, label %45

45:                                               ; preds = %43
  %46 = getelementptr inbounds nuw i8, ptr %39, i64 8
  store ptr %37, ptr %46, align 8, !tbaa !166
  br label %47

47:                                               ; preds = %43, %45
  store i32 0, ptr %31, align 8, !tbaa !169
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %10, i8 0, i64 16, i1 false)
  br label %48

48:                                               ; preds = %47, %34
  %49 = load i32, ptr @pool_empty_count, align 4, !tbaa !31
  %50 = icmp ugt i32 %49, 15
  br i1 %50, label %51, label %52

51:                                               ; preds = %48
  tail call void @free(ptr noundef nonnull %10)
  br label %64

52:                                               ; preds = %48
  %53 = load ptr, ptr @pool_empty_pages, align 8, !tbaa !159
  store ptr %53, ptr %10, align 8, !tbaa !167
  store ptr %10, ptr @pool_empty_pages, align 8, !tbaa !159
  %54 = add nuw nsw i32 %49, 1
  store i32 %54, ptr @pool_empty_count, align 4, !tbaa !31
  br label %64

55:                                               ; preds = %30
  br i1 %33, label %56, label %64

56:                                               ; preds = %55
  %57 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %21
  %58 = load ptr, ptr %57, align 8, !tbaa !159
  %59 = getelementptr inbounds nuw i8, ptr %10, i64 8
  store ptr null, ptr %59, align 8, !tbaa !166
  store ptr %58, ptr %10, align 8, !tbaa !167
  %60 = icmp eq ptr %58, null
  br i1 %60, label %63, label %61

61:                                               ; preds = %56
  %62 = getelementptr inbounds nuw i8, ptr %58, i64 8
  store ptr %10, ptr %62, align 8, !tbaa !166
  br label %63

63:                                               ; preds = %56, %61
  store ptr %10, ptr %57, align 8, !tbaa !159
  store i32 1, ptr %31, align 8, !tbaa !169
  br label %64

64:                                               ; preds = %12, %55, %63, %26, %27, %52, %51, %1
  ret void
}

; Function Attrs: cold nofree noinline noreturn nounwind optsize uwtable
define internal fastcc void @pool_foreign_block(ptr noundef %0) unnamed_addr #21 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.178, ptr noundef nonnull @.str.2.176) #26
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.178, ptr noundef %0) #26
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.189)
  tail call void @exit(i32 noundef 1) #27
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
  %18 = tail call ptr @calloc(i64 noundef 1, i64 noundef range(i64 273, 0) %17) #28
  %19 = icmp eq ptr %18, null
  br i1 %19, label %23, label %20

20:                                               ; preds = %16
  %21 = getelementptr inbounds nuw i8, ptr %18, i64 8
  store i64 5498700876338124098, ptr %21, align 8, !tbaa !100
  %22 = getelementptr inbounds nuw i8, ptr %18, i64 16
  br label %23

23:                                               ; preds = %13, %10, %14, %16, %20, %4
  %24 = phi ptr [ null, %4 ], [ null, %14 ], [ null, %10 ], [ %11, %13 ], [ %22, %20 ], [ null, %16 ]
  ret ptr %24
}

; Function Attrs: nounwind allockind("realloc") allocsize(1) uwtable
define dso_local noalias ptr @bucle_pool_realloc(ptr allocptr noundef %0, i64 noundef %1) local_unnamed_addr #23 {
  %3 = icmp eq ptr %0, null
  br i1 %3, label %4, label %6

4:                                                ; preds = %2
  %5 = tail call ptr @bucle_pool_malloc(i64 noundef %1)
  br label %36

6:                                                ; preds = %2
  %7 = getelementptr inbounds i8, ptr %0, i64 -8
  %8 = load i64, ptr %7, align 8, !tbaa !100
  %9 = icmp eq i64 %8, 5498700876338124098
  br i1 %9, label %11, label %10, !prof !174

10:                                               ; preds = %6
  tail call fastcc void @pool_foreign_block(ptr noundef nonnull @.str.1.175) #30
  unreachable

11:                                               ; preds = %6
  %12 = getelementptr inbounds i8, ptr %0, i64 -16
  %13 = icmp eq i64 %1, 0
  br i1 %13, label %14, label %15

14:                                               ; preds = %11
  tail call void @bucle_pool_free(ptr noundef nonnull %0)
  br label %36

15:                                               ; preds = %11
  %16 = load ptr, ptr %12, align 8, !tbaa !173
  %17 = icmp eq ptr %16, null
  br i1 %17, label %18, label %26

18:                                               ; preds = %15
  %19 = icmp ugt i64 %1, -17
  br i1 %19, label %36, label %20

20:                                               ; preds = %18
  %21 = add nuw i64 %1, 16
  %22 = tail call ptr @realloc(ptr noundef nonnull %12, i64 noundef range(i64 17, 0) %21) #31
  %23 = icmp eq ptr %22, null
  %24 = getelementptr inbounds nuw i8, ptr %22, i64 16
  %25 = select i1 %23, ptr null, ptr %24
  br label %36

26:                                               ; preds = %15
  %27 = getelementptr inbounds nuw i8, ptr %16, i64 44
  %28 = load i32, ptr %27, align 4, !tbaa !168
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

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.copysign.f64(double, double) #25

attributes #0 = { uwtable }
attributes #1 = { nofree nounwind uwtable }
attributes #2 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #3 = { nofree noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #4 = { cold nofree noreturn nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #5 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #6 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #7 = { nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #8 = { mustprogress nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write) }
attributes #9 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #10 = { nofree nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #11 = { mustprogress nofree nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #12 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #13 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #14 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #15 = { mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #16 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #17 = { mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #18 = { nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #19 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(readwrite, target_mem0: none, target_mem1: none) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #20 = { nounwind allockind("free") uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #21 = { cold nofree noinline noreturn nounwind optsize uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #22 = { mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(readwrite, target_mem0: none, target_mem1: none) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #23 = { nounwind allockind("realloc") allocsize(1) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #24 = { nofree nounwind }
attributes #25 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #26 = { nounwind }
attributes #27 = { cold noreturn nounwind }
attributes #28 = { allocsize(0,1) }
attributes #29 = { allocsize(0) }
attributes #30 = { cold noreturn }
attributes #31 = { allocsize(1) }

!llvm.dbg.cu = !{!0, !2, !4, !6, !8, !10, !12, !14, !16, !18, !20, !22, !24, !26, !28}
!llvm.ident = !{!30}
!llvm.errno.tbaa = !{!31, !35}
!llvm.module.flags = !{!39, !40, !41, !42, !43}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "languages/buchar/runtime\\buchar_rt.c", directory: ".")
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "languages/buchar/runtime\\buchar_complex_rt.c", directory: ".")
!4 = distinct !DICompileUnit(language: DW_LANG_C11, file: !5, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!5 = !DIFile(filename: "languages/buchar/runtime\\buchar_collections_rt.c", directory: ".")
!6 = distinct !DICompileUnit(language: DW_LANG_C11, file: !7, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!7 = !DIFile(filename: "languages/buchar/lowering/runtime\\buchar_linalg_rt.c", directory: ".")
!8 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !9, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!9 = !DIFile(filename: "src/compiler/backend/runtime/fragments\\bucle_libm_rt.cpp", directory: ".")
!10 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !11, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!11 = !DIFile(filename: "third_party/llvm-libc/src/math/generic\\hypot.cpp", directory: ".")
!12 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !13, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!13 = !DIFile(filename: "third_party/llvm-libc/src/math/generic\\log10.cpp", directory: ".")
!14 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !15, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!15 = !DIFile(filename: "third_party/llvm-libc/src/math/generic\\log1p.cpp", directory: ".")
!16 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !17, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!17 = !DIFile(filename: "third_party/llvm-libc/src/math/generic\\log2.cpp", directory: ".")
!18 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !19, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!19 = !DIFile(filename: "third_party/llvm-libc/src/math/generic\\pow.cpp", directory: ".")
!20 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !21, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!21 = !DIFile(filename: "third_party/llvm-libc/src/math/generic\\tan.cpp", directory: ".")
!22 = distinct !DICompileUnit(language: DW_LANG_C11, file: !23, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!23 = !DIFile(filename: "src/compiler/backend/runtime/fragments\\bucle_oom_rt.c", directory: ".")
!24 = distinct !DICompileUnit(language: DW_LANG_C11, file: !25, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!25 = !DIFile(filename: "languages/buchar/runtime\\buchar_string_rt.c", directory: ".")
!26 = distinct !DICompileUnit(language: DW_LANG_C11, file: !27, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!27 = !DIFile(filename: "languages/buchar/runtime\\buchar_variant_rt.c", directory: ".")
!28 = distinct !DICompileUnit(language: DW_LANG_C11, file: !29, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!29 = !DIFile(filename: "src/compiler/backend/runtime/fragments\\bucle_pool_rt.c", directory: ".")
!30 = !{!"clang version 22.1.8"}
!31 = !{!32, !32, i64 0}
!32 = !{!"int", !33, i64 0}
!33 = !{!"omnipotent char", !34, i64 0}
!34 = !{!"Simple C/C++ TBAA"}
!35 = !{!36, !36, i64 0}
!36 = !{!"int", !37, i64 0}
!37 = !{!"omnipotent char", !38, i64 0}
!38 = !{!"Simple C++ TBAA"}
!39 = !{i32 2, !"Debug Info Version", i32 3}
!40 = !{i32 1, !"wchar_size", i32 2}
!41 = !{i32 8, !"PIC Level", i32 2}
!42 = !{i32 7, !"uwtable", i32 2}
!43 = !{i32 1, !"MaxTLSAlign", i32 65536}
!44 = !{!45, !45, i64 0}
!45 = !{!"any pointer", !33, i64 0}
!46 = !{!47, !47, i64 0}
!47 = !{!"_BitInt(64)", !33, i64 0}
!48 = !{!49, !49, i64 0}
!49 = !{!"double", !33, i64 0}
!50 = !{!51}
!51 = distinct !{!51, !52, !"buchar_linalg_load_number: argument 0"}
!52 = distinct !{!52, !"buchar_linalg_load_number"}
!53 = distinct !{!53, !54, !55, !56, !57}
!54 = !{!"llvm.loop.mustprogress"}
!55 = !{!"llvm.loop.vectorize.width", i32 1}
!56 = !{!"llvm.loop.interleave.count", i32 1}
!57 = !{!"llvm.loop.unroll.runtime.disable"}
!58 = !{!59, !59, i64 0}
!59 = !{!"long long", !33, i64 0}
!60 = !{!61}
!61 = distinct !{!61, !62, !"buchar_linalg_load_number: argument 0"}
!62 = distinct !{!62, !"buchar_linalg_load_number"}
!63 = distinct !{!63, !54, !55, !56, !57}
!64 = distinct !{!64, !54, !55, !56, !57}
!65 = !{}
!66 = !{i64 48}
!67 = !{i64 8}
!68 = !{!69}
!69 = distinct !{!69, !70, !"buchar_linalg_load_number: argument 0"}
!70 = distinct !{!70, !"buchar_linalg_load_number"}
!71 = distinct !{!71, !54, !55, !56, !57}
!72 = !{!73}
!73 = distinct !{!73, !74, !"buchar_linalg_load_number: argument 0"}
!74 = distinct !{!74, !"buchar_linalg_load_number"}
!75 = !{!76}
!76 = distinct !{!76, !77, !"buchar_linalg_load_number: argument 0"}
!77 = distinct !{!77, !"buchar_linalg_load_number"}
!78 = !{!79}
!79 = distinct !{!79, !80, !"buchar_linalg_load_number: argument 0"}
!80 = distinct !{!80, !"buchar_linalg_load_number"}
!81 = distinct !{!81, !54, !55, !56, !57}
!82 = !{!83}
!83 = distinct !{!83, !84, !"buchar_linalg_load_number: argument 0"}
!84 = distinct !{!84, !"buchar_linalg_load_number"}
!85 = !{!86}
!86 = distinct !{!86, !87, !"buchar_linalg_load_number: argument 0"}
!87 = distinct !{!87, !"buchar_linalg_load_number"}
!88 = distinct !{!88, !54, !55, !56, !57}
!89 = !{!90}
!90 = distinct !{!90, !91, !"buchar_linalg_load_number: argument 0"}
!91 = distinct !{!91, !"buchar_linalg_load_number"}
!92 = distinct !{!92, !54, !55, !56, !57}
!93 = !{!94}
!94 = distinct !{!94, !95, !"buchar_linalg_load_number: argument 0"}
!95 = distinct !{!95, !"buchar_linalg_load_number"}
!96 = !{i64 56}
!97 = distinct !{!97, !54, !55, !56, !57}
!98 = distinct !{!98, !99, !55, !56}
!99 = !{!"llvm.loop.unroll.disable"}
!100 = !{!101, !59, i64 8}
!101 = !{!"PoolHeader", !102, i64 0, !59, i64 8}
!102 = !{!"p1 _ZTS8PoolPage", !45, i64 0}
!103 = distinct !{!103, !54, !55, !56, !57}
!104 = distinct !{!104, !54, !105, !55, !56, !57}
!105 = !{!"llvm.loop.peeled.count", i32 1}
!106 = distinct !{!106, !54, !107, !57}
!107 = !{!"llvm.loop.isvectorized", i32 1}
!108 = !{!33, !33, i64 0}
!109 = !{!110}
!110 = distinct !{!110, !111, !"buchar_linalg_load_number: argument 0"}
!111 = distinct !{!111, !"buchar_linalg_load_number"}
!112 = !{!113}
!113 = distinct !{!113, !114, !"buchar_linalg_load_number: argument 0"}
!114 = distinct !{!114, !"buchar_linalg_load_number"}
!115 = !{!116}
!116 = distinct !{!116, !117, !"buchar_linalg_load_number: argument 0"}
!117 = distinct !{!117, !"buchar_linalg_load_number"}
!118 = !{!119}
!119 = distinct !{!119, !120, !"buchar_linalg_load_number: argument 0"}
!120 = distinct !{!120, !"buchar_linalg_load_number"}
!121 = !{!122}
!122 = distinct !{!122, !123, !"buchar_linalg_load_number: argument 0"}
!123 = distinct !{!123, !"buchar_linalg_load_number"}
!124 = !{!125}
!125 = distinct !{!125, !126, !"buchar_linalg_load_number: argument 0"}
!126 = distinct !{!126, !"buchar_linalg_load_number"}
!127 = !{!128}
!128 = distinct !{!128, !129, !"buchar_linalg_load_number: argument 0"}
!129 = distinct !{!129, !"buchar_linalg_load_number"}
!130 = !{!131}
!131 = distinct !{!131, !132, !"buchar_linalg_load_number: argument 0"}
!132 = distinct !{!132, !"buchar_linalg_load_number"}
!133 = !{!134}
!134 = distinct !{!134, !135, !"buchar_linalg_load_number: argument 0"}
!135 = distinct !{!135, !"buchar_linalg_load_number"}
!136 = !{!137}
!137 = distinct !{!137, !138, !"buchar_linalg_load_number: argument 0"}
!138 = distinct !{!138, !"buchar_linalg_load_number"}
!139 = !{!140}
!140 = distinct !{!140, !141, !"buchar_linalg_load_number: argument 0"}
!141 = distinct !{!141, !"buchar_linalg_load_number"}
!142 = !{!143}
!143 = distinct !{!143, !144, !"buchar_linalg_load_number: argument 0"}
!144 = distinct !{!144, !"buchar_linalg_load_number"}
!145 = !{!146}
!146 = distinct !{!146, !147, !"buchar_linalg_load_number: argument 0"}
!147 = distinct !{!147, !"buchar_linalg_load_number"}
!148 = !{!149}
!149 = distinct !{!149, !150, !"buchar_linalg_load_number: argument 0"}
!150 = distinct !{!150, !"buchar_linalg_load_number"}
!151 = distinct !{!151, !54, !107, !57}
!152 = !{!"branch_weights", i32 4, i32 12}
!153 = distinct !{!153, !54, !107, !57}
!154 = distinct !{!154, !99, !55, !56}
!155 = distinct !{!155, !54, !107, !57}
!156 = !{!157}
!157 = distinct !{!157, !158, !"buchar_linalg_load_number: argument 0"}
!158 = distinct !{!158, !"buchar_linalg_load_number"}
!159 = !{!102, !102, i64 0}
!160 = !{!161, !162, i64 16}
!161 = !{!"PoolPage", !102, i64 0, !102, i64 8, !162, i64 16, !163, i64 24, !163, i64 32, !32, i64 40, !32, i64 44, !32, i64 48}
!162 = !{!"p1 _ZTS8PoolFree", !45, i64 0}
!163 = !{!"p1 omnipotent char", !45, i64 0}
!164 = !{!161, !163, i64 32}
!165 = !{!161, !163, i64 24}
!166 = !{!161, !102, i64 8}
!167 = !{!161, !102, i64 0}
!168 = !{!161, !32, i64 44}
!169 = !{!161, !32, i64 48}
!170 = !{!161, !32, i64 40}
!171 = !{!172, !162, i64 0}
!172 = !{!"PoolFree", !162, i64 0}
!173 = !{!101, !102, i64 0}
!174 = !{!"branch_weights", !"expected", i32 2000, i32 1}
