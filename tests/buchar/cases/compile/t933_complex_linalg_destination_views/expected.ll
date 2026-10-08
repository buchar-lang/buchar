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
@.str.98 = private unnamed_addr constant [34 x i8] c"runtime error: out of memory in '\00", align 1
@.str.2.100 = private unnamed_addr constant [17 x i8] c"runtime error: '\00", align 1
@.str.3.101 = private unnamed_addr constant [15 x i8] c"' cannot hold \00", align 1
@.str.6.104 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@kBucharStringTypeId = internal unnamed_addr global i32 0, align 4
@kBucharStringDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str.109, i64 24, ptr @buchar_string_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str.109 = private unnamed_addr constant [7 x i8] c"string\00", align 1
@.str.13.122 = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat
@.bucle_arc_site = private unnamed_addr constant [18 x i8] c"ARC type registry\00", align 1
@str = private unnamed_addr constant [2 x i8] c")\00", align 1
@str.140 = private unnamed_addr constant [2 x i8] c"'\00", align 1
@str.141 = private unnamed_addr constant [10 x i8] c" elements\00", align 1

; Function Attrs: uwtable
define noundef i64 @main() local_unnamed_addr #0 {
entry:
  store ptr null, ptr @__bucle.src.8.integers, align 8
  %0 = alloca i64, align 8
  store ptr null, ptr @__bucle.src.5.reals, align 8
  %1 = alloca i64, align 8
  store ptr null, ptr @__bucle.src.6.values, align 8
  %2 = alloca i64, align 8
  store ptr null, ptr @__bucle.src.11.elementwise, align 8
  %3 = alloca i64, align 8
  store ptr null, ptr @__bucle.src.6.scaled, align 8
  %4 = alloca i64, align 8
  store ptr null, ptr @__bucle.src.7.divided, align 8
  %5 = alloca i64, align 8
  store ptr null, ptr @__bucle.src.11.destination, align 8
  %6 = alloca i64, align 8
  store ptr null, ptr @__bucle.src.7.backing, align 8
  %7 = alloca [2 x i64], align 8
  store ptr null, ptr @__bucle.src.4.twos, align 8
  %8 = alloca i64, align 8
  store i64 3, ptr %0, align 8
  %9 = call ptr @buchar_dynarray_new_shaped(i64 1, i64 8, ptr nonnull %0)
  %10 = load ptr, ptr %9, align 8, !tbaa !24
  %11 = getelementptr inbounds nuw i8, ptr %9, i64 24
  store i64 1, ptr %10, align 4
  %12 = load ptr, ptr %9, align 8, !tbaa !24
  %13 = load i64, ptr %11, align 8, !tbaa !26
  %14 = getelementptr inbounds i8, ptr %12, i64 %13
  store i64 2, ptr %14, align 4
  %15 = load ptr, ptr %9, align 8, !tbaa !24
  %16 = load i64, ptr %11, align 8, !tbaa !26
  %17 = shl i64 %16, 1
  %18 = getelementptr inbounds i8, ptr %15, i64 %17
  store i64 3, ptr %18, align 4
  store ptr %9, ptr @__bucle.src.8.integers, align 8
  store i64 3, ptr %1, align 8
  %19 = call ptr @buchar_dynarray_new_shaped(i64 1, i64 8, ptr nonnull %1)
  %20 = load ptr, ptr %19, align 8, !tbaa !24
  %21 = getelementptr inbounds nuw i8, ptr %19, i64 24
  store double 5.000000e-01, ptr %20, align 8
  %22 = load ptr, ptr %19, align 8, !tbaa !24
  %23 = load i64, ptr %21, align 8, !tbaa !26
  %24 = getelementptr inbounds i8, ptr %22, i64 %23
  store double 1.500000e+00, ptr %24, align 8
  %25 = load ptr, ptr %19, align 8, !tbaa !24
  %26 = load i64, ptr %21, align 8, !tbaa !26
  %27 = shl i64 %26, 1
  %28 = getelementptr inbounds i8, ptr %25, i64 %27
  store double 2.500000e+00, ptr %28, align 8
  store ptr %19, ptr @__bucle.src.5.reals, align 8
  store i64 3, ptr %2, align 8
  %29 = call ptr @buchar_dynarray_new_shaped(i64 1, i64 16, ptr nonnull %2)
  %30 = load ptr, ptr %29, align 8, !tbaa !24
  %31 = getelementptr inbounds nuw i8, ptr %29, i64 24
  store double 1.000000e+00, ptr %30, align 8
  %.repack60 = getelementptr inbounds nuw i8, ptr %30, i64 8
  store double 1.000000e+00, ptr %.repack60, align 8
  %32 = load ptr, ptr %29, align 8, !tbaa !24
  %33 = load i64, ptr %31, align 8, !tbaa !26
  %34 = getelementptr inbounds i8, ptr %32, i64 %33
  store double 2.000000e+00, ptr %34, align 8
  %.repack61 = getelementptr inbounds nuw i8, ptr %34, i64 8
  store double -1.000000e+00, ptr %.repack61, align 8
  %35 = load ptr, ptr %29, align 8, !tbaa !24
  %36 = load i64, ptr %31, align 8, !tbaa !26
  %37 = shl i64 %36, 1
  %38 = getelementptr inbounds i8, ptr %35, i64 %37
  store double 0.000000e+00, ptr %38, align 8
  %.repack62 = getelementptr inbounds nuw i8, ptr %38, i64 8
  store double 1.000000e+00, ptr %.repack62, align 8
  store ptr %29, ptr @__bucle.src.6.values, align 8
  %39 = load ptr, ptr @__bucle.src.5.reals, align 8
  %40 = getelementptr inbounds nuw i8, ptr %39, i64 40
  %41 = load i64, ptr %40, align 8, !tbaa !26
  %42 = getelementptr inbounds nuw i8, ptr %29, i64 40
  %43 = load i64, ptr %42, align 8, !tbaa !26
  %.not = icmp eq i64 %43, %41
  br i1 %.not, label %linalg.extent.ok1, label %linalg.extent.err0

linalg.extent.err0:                               ; preds = %entry
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.81, ptr nonnull @.str.lit.606, i64 %41, i64 %43)
  unreachable

linalg.extent.ok1:                                ; preds = %entry
  store i64 %41, ptr %3, align 8
  %44 = call ptr @buchar_dynarray_new_shaped(i64 1, i64 16, ptr nonnull %3)
  %45 = load ptr, ptr %44, align 8, !tbaa !24
  %46 = load ptr, ptr %39, align 8, !tbaa !24
  %47 = load ptr, ptr %29, align 8, !tbaa !24
  %48 = icmp sgt i64 %41, 0
  br i1 %48, label %.preheader.i, label %buchar_linalg_hadamard_c128.exit

.preheader.i:                                     ; preds = %linalg.extent.ok1, %.preheader.i
  %49 = phi i64 [ %64, %.preheader.i ], [ 0, %linalg.extent.ok1 ]
  %50 = getelementptr inbounds nuw { double, double }, ptr %45, i64 %49
  %51 = getelementptr inbounds nuw double, ptr %46, i64 %49
  %52 = load double, ptr %51, align 8, !tbaa !28, !noalias !30
  %53 = getelementptr inbounds nuw { double, double }, ptr %47, i64 %49
  %54 = load double, ptr %53, align 8, !tbaa !28
  %55 = getelementptr inbounds nuw i8, ptr %53, i64 8
  %56 = load double, ptr %55, align 8, !tbaa !28
  %57 = fmul double %52, %54
  %58 = fmul double %56, 0.000000e+00
  %59 = fsub double %57, %58
  %60 = fmul double %52, %56
  %61 = fmul double %54, 0.000000e+00
  %62 = fadd double %61, %60
  store double %59, ptr %50, align 8, !tbaa !28
  %63 = getelementptr inbounds nuw i8, ptr %50, i64 8
  store double %62, ptr %63, align 8, !tbaa !28
  %64 = add nuw nsw i64 %49, 1
  %65 = icmp eq i64 %64, %41
  br i1 %65, label %buchar_linalg_hadamard_c128.exit, label %.preheader.i, !llvm.loop !33

buchar_linalg_hadamard_c128.exit:                 ; preds = %.preheader.i, %linalg.extent.ok1
  store ptr %44, ptr @__bucle.src.11.elementwise, align 8
  %66 = load ptr, ptr @__bucle.src.8.integers, align 8
  %67 = getelementptr inbounds nuw i8, ptr %66, i64 40
  %68 = load i64, ptr %67, align 8, !tbaa !26
  store i64 %68, ptr %4, align 8
  %69 = call ptr @buchar_dynarray_new_shaped(i64 1, i64 16, ptr nonnull %4)
  %70 = load ptr, ptr %69, align 8, !tbaa !24
  %71 = load ptr, ptr %66, align 8, !tbaa !24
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
  %84 = load i64, ptr %83, align 8, !tbaa !26, !noalias !35
  %85 = sitofp i64 %84 to double
  %86 = tail call double @llvm.copysign.f64(double 0.000000e+00, double %85)
  store double %86, ptr %82, align 8, !tbaa !28
  %87 = getelementptr inbounds nuw i8, ptr %82, i64 8
  store double %85, ptr %87, align 8, !tbaa !28
  br label %buchar_linalg_scale_c128.exit

88:                                               ; preds = %88, %76
  %89 = phi i64 [ 0, %76 ], [ %103, %88 ]
  %90 = getelementptr inbounds { double, double }, ptr %70, i64 %89
  %91 = getelementptr inbounds i64, ptr %71, i64 %89
  %92 = load i64, ptr %91, align 8, !tbaa !26, !noalias !35
  %93 = sitofp i64 %92 to double
  %94 = tail call double @llvm.copysign.f64(double 0.000000e+00, double %93)
  store double %94, ptr %90, align 8, !tbaa !28
  %95 = getelementptr inbounds nuw i8, ptr %90, i64 8
  store double %93, ptr %95, align 8, !tbaa !28
  %96 = or disjoint i64 %89, 1
  %97 = getelementptr inbounds { double, double }, ptr %70, i64 %96
  %98 = getelementptr inbounds i64, ptr %71, i64 %96
  %99 = load i64, ptr %98, align 8, !tbaa !26, !noalias !35
  %100 = sitofp i64 %99 to double
  %101 = tail call double @llvm.copysign.f64(double 0.000000e+00, double %100)
  store double %101, ptr %97, align 8, !tbaa !28
  %102 = getelementptr inbounds nuw i8, ptr %97, i64 8
  store double %100, ptr %102, align 8, !tbaa !28
  %103 = add nuw i64 %89, 2
  %104 = icmp eq i64 %103, %77
  br i1 %104, label %78, label %88, !llvm.loop !38

buchar_linalg_scale_c128.exit:                    ; preds = %buchar_linalg_hadamard_c128.exit, %78, %80
  store ptr %69, ptr @__bucle.src.6.scaled, align 8
  %105 = load ptr, ptr @__bucle.src.6.values, align 8
  %106 = getelementptr inbounds nuw i8, ptr %105, i64 40
  %107 = load i64, ptr %106, align 8, !tbaa !26
  store i64 %107, ptr %5, align 8
  %108 = call ptr @buchar_dynarray_new_shaped(i64 1, i64 16, ptr nonnull %5)
  %109 = load ptr, ptr %108, align 8, !tbaa !24
  %110 = load ptr, ptr %105, align 8, !tbaa !24
  %111 = icmp sgt i64 %107, 0
  br i1 %111, label %.preheader389, label %buchar_linalg_divide_c128.exit

.preheader389:                                    ; preds = %buchar_linalg_scale_c128.exit, %.preheader389
  %112 = phi i64 [ %123, %.preheader389 ], [ 0, %buchar_linalg_scale_c128.exit ]
  %113 = getelementptr inbounds nuw { double, double }, ptr %109, i64 %112
  %114 = getelementptr inbounds nuw { double, double }, ptr %110, i64 %112
  %115 = getelementptr inbounds nuw i8, ptr %114, i64 8
  %116 = load double, ptr %115, align 8, !tbaa !28
  %117 = load double, ptr %114, align 8, !tbaa !28
  %118 = fsub double %116, %117
  %119 = fadd double %116, %117
  %120 = insertelement <2 x double> poison, double %119, i64 0
  %121 = insertelement <2 x double> %120, double %118, i64 1
  %122 = fmul <2 x double> %121, splat (double 5.000000e-01)
  store <2 x double> %122, ptr %113, align 8, !tbaa !28
  %123 = add nuw nsw i64 %112, 1
  %124 = icmp eq i64 %123, %107
  br i1 %124, label %buchar_linalg_divide_c128.exit, label %.preheader389, !llvm.loop !39

buchar_linalg_divide_c128.exit:                   ; preds = %.preheader389, %buchar_linalg_scale_c128.exit
  store ptr %108, ptr @__bucle.src.7.divided, align 8
  %125 = load ptr, ptr @__bucle.src.11.elementwise, align 8
  %126 = getelementptr inbounds nuw i8, ptr %125, i64 40
  %127 = load i64, ptr %126, align 8, !tbaa !26
  %128 = icmp sgt i64 %127, 0
  br i1 %128, label %buchar_dynarray_addr1.exit, label %129

129:                                              ; preds = %buchar_linalg_divide_c128.exit
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 0, i64 noundef %127)
  unreachable

buchar_dynarray_addr1.exit:                       ; preds = %buchar_linalg_divide_c128.exit
  %130 = load ptr, ptr %125, align 8, !tbaa !24
  %.unpack = load double, ptr %130, align 8
  %.elt69 = getelementptr inbounds nuw i8, ptr %130, i64 8
  %.unpack70 = load double, ptr %.elt69, align 8
  %131 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack) #25
  %132 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack70) #25
  %putchar.i = tail call i32 @putchar(i32 105)
  %putchar.i203 = tail call i32 @putchar(i32 10)
  %133 = load ptr, ptr @__bucle.src.11.elementwise, align 8
  %134 = getelementptr inbounds nuw i8, ptr %133, i64 40
  %135 = load i64, ptr %134, align 8, !tbaa !26
  %136 = icmp sgt i64 %135, 2
  br i1 %136, label %buchar_dynarray_addr1.exit204, label %137

137:                                              ; preds = %buchar_dynarray_addr1.exit
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 2, i64 noundef %135)
  unreachable

buchar_dynarray_addr1.exit204:                    ; preds = %buchar_dynarray_addr1.exit
  %138 = load ptr, ptr %133, align 8, !tbaa !24
  %139 = getelementptr inbounds nuw i8, ptr %133, i64 24
  %140 = load i64, ptr %139, align 8, !tbaa !26
  %141 = shl i64 %140, 1
  %142 = getelementptr inbounds i8, ptr %138, i64 %141
  %.unpack73 = load double, ptr %142, align 8
  %.elt74 = getelementptr inbounds nuw i8, ptr %142, i64 8
  %.unpack75 = load double, ptr %.elt74, align 8
  %143 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack73) #25
  %144 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack75) #25
  %putchar.i205 = tail call i32 @putchar(i32 105)
  %putchar.i206 = tail call i32 @putchar(i32 10)
  %145 = load ptr, ptr @__bucle.src.6.scaled, align 8
  %146 = getelementptr inbounds nuw i8, ptr %145, i64 40
  %147 = load i64, ptr %146, align 8, !tbaa !26
  %148 = icmp sgt i64 %147, 2
  br i1 %148, label %buchar_dynarray_addr1.exit207, label %149

149:                                              ; preds = %buchar_dynarray_addr1.exit204
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 2, i64 noundef %147)
  unreachable

buchar_dynarray_addr1.exit207:                    ; preds = %buchar_dynarray_addr1.exit204
  %150 = load ptr, ptr %145, align 8, !tbaa !24
  %151 = getelementptr inbounds nuw i8, ptr %145, i64 24
  %152 = load i64, ptr %151, align 8, !tbaa !26
  %153 = shl i64 %152, 1
  %154 = getelementptr inbounds i8, ptr %150, i64 %153
  %.unpack78 = load double, ptr %154, align 8
  %.elt79 = getelementptr inbounds nuw i8, ptr %154, i64 8
  %.unpack80 = load double, ptr %.elt79, align 8
  %155 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack78) #25
  %156 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack80) #25
  %putchar.i208 = tail call i32 @putchar(i32 105)
  %putchar.i209 = tail call i32 @putchar(i32 10)
  %157 = load ptr, ptr @__bucle.src.7.divided, align 8
  %158 = getelementptr inbounds nuw i8, ptr %157, i64 40
  %159 = load i64, ptr %158, align 8, !tbaa !26
  %160 = icmp sgt i64 %159, 0
  br i1 %160, label %buchar_dynarray_addr1.exit210, label %161

161:                                              ; preds = %buchar_dynarray_addr1.exit207
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 0, i64 noundef %159)
  unreachable

buchar_dynarray_addr1.exit210:                    ; preds = %buchar_dynarray_addr1.exit207
  %162 = load ptr, ptr %157, align 8, !tbaa !24
  %.unpack83 = load double, ptr %162, align 8
  %.elt84 = getelementptr inbounds nuw i8, ptr %162, i64 8
  %.unpack85 = load double, ptr %.elt84, align 8
  %163 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack83) #25
  %164 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack85) #25
  %putchar.i211 = tail call i32 @putchar(i32 105)
  %putchar.i212 = tail call i32 @putchar(i32 10)
  store i64 3, ptr %6, align 8
  %165 = call ptr @buchar_dynarray_new_shaped(i64 1, i64 16, ptr nonnull %6)
  %166 = load ptr, ptr %165, align 8, !tbaa !24
  %167 = getelementptr inbounds nuw i8, ptr %165, i64 24
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %166, i8 0, i64 16, i1 false)
  %168 = load ptr, ptr %165, align 8, !tbaa !24
  %169 = load i64, ptr %167, align 8, !tbaa !26
  %170 = getelementptr inbounds i8, ptr %168, i64 %169
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %170, i8 0, i64 16, i1 false)
  %171 = load ptr, ptr %165, align 8, !tbaa !24
  %172 = load i64, ptr %167, align 8, !tbaa !26
  %173 = shl i64 %172, 1
  %174 = getelementptr inbounds i8, ptr %171, i64 %173
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %174, i8 0, i64 16, i1 false)
  store ptr %165, ptr @__bucle.src.11.destination, align 8
  %175 = load ptr, ptr @__bucle.src.8.integers, align 8
  %176 = getelementptr inbounds nuw i8, ptr %175, i64 40
  %177 = load i64, ptr %176, align 8, !tbaa !26
  %178 = getelementptr inbounds nuw i8, ptr %165, i64 40
  %179 = load i64, ptr %178, align 8, !tbaa !26
  %.not103 = icmp eq i64 %179, %177
  br i1 %.not103, label %linalg.extent.ok3, label %linalg.extent.err2

linalg.extent.err2:                               ; preds = %buchar_dynarray_addr1.exit210
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.656, ptr nonnull @.str.lit.657, i64 %177, i64 %179)
  unreachable

linalg.extent.ok3:                                ; preds = %buchar_dynarray_addr1.exit210
  %180 = alloca { double, double }, align 16
  store double 0.000000e+00, ptr %180, align 16
  %.repack104 = getelementptr inbounds nuw i8, ptr %180, i64 8
  store double 1.000000e+00, ptr %.repack104, align 8
  %181 = load ptr, ptr %165, align 8, !tbaa !24
  %182 = load ptr, ptr %175, align 8, !tbaa !24
  %183 = load <2 x double>, ptr %180, align 16, !tbaa !28
  %184 = icmp sgt i64 %177, 0
  br i1 %184, label %.preheader388, label %buchar_linalg_axpy_c128.exit.thread

.preheader388:                                    ; preds = %linalg.extent.ok3
  %185 = fmul <2 x double> %183, zeroinitializer
  %186 = shufflevector <2 x double> %185, <2 x double> poison, <2 x i32> <i32 1, i32 0>
  br label %187

187:                                              ; preds = %.preheader388, %187
  %188 = phi i64 [ %201, %187 ], [ 0, %.preheader388 ]
  %189 = getelementptr inbounds nuw { double, double }, ptr %181, i64 %188
  %190 = getelementptr inbounds nuw i64, ptr %182, i64 %188
  %191 = load i64, ptr %190, align 8, !tbaa !26, !noalias !40
  %192 = sitofp i64 %191 to double
  %193 = insertelement <2 x double> poison, double %192, i64 0
  %194 = shufflevector <2 x double> %193, <2 x double> poison, <2 x i32> zeroinitializer
  %195 = fmul <2 x double> %183, %194
  %196 = fsub <2 x double> %195, %186
  %197 = fadd <2 x double> %186, %195
  %198 = shufflevector <2 x double> %196, <2 x double> %197, <2 x i32> <i32 0, i32 3>
  %199 = load <2 x double>, ptr %189, align 8, !tbaa !28
  %200 = fadd <2 x double> %199, %198
  store <2 x double> %200, ptr %189, align 8, !tbaa !28
  %201 = add nuw nsw i64 %188, 1
  %202 = icmp eq i64 %201, %177
  br i1 %202, label %buchar_linalg_axpy_c128.exit, label %187, !llvm.loop !43

buchar_linalg_axpy_c128.exit:                     ; preds = %187
  %203 = icmp samesign ugt i64 %177, 2
  br i1 %203, label %buchar_dynarray_addr1.exit213, label %buchar_linalg_axpy_c128.exit.thread

buchar_linalg_axpy_c128.exit.thread:              ; preds = %linalg.extent.ok3, %buchar_linalg_axpy_c128.exit
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 2, i64 noundef %177)
  unreachable

buchar_dynarray_addr1.exit213:                    ; preds = %buchar_linalg_axpy_c128.exit
  %204 = load i64, ptr %167, align 8, !tbaa !26
  %205 = shl i64 %204, 1
  %206 = getelementptr inbounds i8, ptr %181, i64 %205
  %.unpack106 = load double, ptr %206, align 8
  %.elt107 = getelementptr inbounds nuw i8, ptr %206, i64 8
  %.unpack108 = load double, ptr %.elt107, align 8
  %207 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack106) #25
  %208 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack108) #25
  %putchar.i214 = tail call i32 @putchar(i32 105)
  %putchar.i215 = tail call i32 @putchar(i32 10)
  %209 = load ptr, ptr @__bucle.src.5.reals, align 8
  %210 = load ptr, ptr @__bucle.src.11.destination, align 8
  %211 = getelementptr inbounds nuw i8, ptr %209, i64 40
  %212 = load i64, ptr %211, align 8, !tbaa !26
  %213 = getelementptr inbounds nuw i8, ptr %210, i64 40
  %214 = load i64, ptr %213, align 8, !tbaa !26
  %.not114 = icmp eq i64 %214, %212
  br i1 %.not114, label %linalg.extent.ok5, label %linalg.extent.err4

linalg.extent.err4:                               ; preds = %buchar_dynarray_addr1.exit213
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.276, ptr nonnull @.str.lit.657, i64 %212, i64 %214)
  unreachable

linalg.extent.ok5:                                ; preds = %buchar_dynarray_addr1.exit213
  %215 = load ptr, ptr %210, align 8, !tbaa !24
  %216 = load ptr, ptr %209, align 8, !tbaa !24
  %217 = icmp sgt i64 %212, 0
  br i1 %217, label %218, label %buchar_linalg_scale_c128.exit216

218:                                              ; preds = %linalg.extent.ok5
  %219 = and i64 %212, 1
  %220 = icmp eq i64 %212, 1
  br i1 %220, label %225, label %221

221:                                              ; preds = %218
  %222 = and i64 %212, 9223372036854775806
  br label %233

223:                                              ; preds = %233
  %224 = icmp eq i64 %219, 0
  br i1 %224, label %buchar_linalg_scale_c128.exit216, label %225

225:                                              ; preds = %223, %218
  %226 = phi i64 [ 0, %218 ], [ %222, %223 ]
  %227 = getelementptr inbounds nuw { double, double }, ptr %215, i64 %226
  %228 = getelementptr inbounds nuw double, ptr %216, i64 %226
  %229 = load double, ptr %228, align 8, !tbaa !28, !noalias !44
  %230 = fmul double %229, 0.000000e+00
  %231 = fadd double %229, 0.000000e+00
  store double %230, ptr %227, align 8, !tbaa !28
  %232 = getelementptr inbounds nuw i8, ptr %227, i64 8
  store double %231, ptr %232, align 8, !tbaa !28
  br label %buchar_linalg_scale_c128.exit216

233:                                              ; preds = %233, %221
  %234 = phi i64 [ 0, %221 ], [ %248, %233 ]
  %235 = getelementptr inbounds { double, double }, ptr %215, i64 %234
  %236 = getelementptr inbounds double, ptr %216, i64 %234
  %237 = load double, ptr %236, align 8, !tbaa !28, !noalias !44
  %238 = fmul double %237, 0.000000e+00
  %239 = fadd double %237, 0.000000e+00
  store double %238, ptr %235, align 8, !tbaa !28
  %240 = getelementptr inbounds nuw i8, ptr %235, i64 8
  store double %239, ptr %240, align 8, !tbaa !28
  %241 = or disjoint i64 %234, 1
  %242 = getelementptr inbounds { double, double }, ptr %215, i64 %241
  %243 = getelementptr inbounds double, ptr %216, i64 %241
  %244 = load double, ptr %243, align 8, !tbaa !28, !noalias !44
  %245 = fmul double %244, 0.000000e+00
  %246 = fadd double %244, 0.000000e+00
  store double %245, ptr %242, align 8, !tbaa !28
  %247 = getelementptr inbounds nuw i8, ptr %242, i64 8
  store double %246, ptr %247, align 8, !tbaa !28
  %248 = add nuw i64 %234, 2
  %249 = icmp eq i64 %248, %222
  br i1 %249, label %223, label %233, !llvm.loop !38

buchar_linalg_scale_c128.exit216:                 ; preds = %linalg.extent.ok5, %223, %225
  %250 = load ptr, ptr @__bucle.src.11.destination, align 8
  %251 = getelementptr inbounds nuw i8, ptr %250, i64 40
  %252 = load i64, ptr %251, align 8, !tbaa !26
  %253 = icmp sgt i64 %252, 1
  br i1 %253, label %buchar_dynarray_addr1.exit217, label %254

254:                                              ; preds = %buchar_linalg_scale_c128.exit216
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 1, i64 noundef %252)
  unreachable

buchar_dynarray_addr1.exit217:                    ; preds = %buchar_linalg_scale_c128.exit216
  %255 = load ptr, ptr %250, align 8, !tbaa !24
  %256 = getelementptr inbounds nuw i8, ptr %250, i64 24
  %257 = load i64, ptr %256, align 8, !tbaa !26
  %258 = getelementptr inbounds i8, ptr %255, i64 %257
  %.unpack117 = load double, ptr %258, align 8
  %.elt118 = getelementptr inbounds nuw i8, ptr %258, i64 8
  %.unpack119 = load double, ptr %.elt118, align 8
  %259 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack117) #25
  %260 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack119) #25
  %putchar.i218 = tail call i32 @putchar(i32 105)
  %putchar.i219 = tail call i32 @putchar(i32 10)
  %261 = load ptr, ptr @__bucle.src.6.values, align 8
  %262 = load ptr, ptr @__bucle.src.11.destination, align 8
  %263 = getelementptr inbounds nuw i8, ptr %261, i64 40
  %264 = load i64, ptr %263, align 8, !tbaa !26
  %265 = getelementptr inbounds nuw i8, ptr %262, i64 40
  %266 = load i64, ptr %265, align 8, !tbaa !26
  %.not122 = icmp eq i64 %266, %264
  br i1 %.not122, label %linalg.extent.ok7, label %linalg.extent.err6

linalg.extent.err6:                               ; preds = %buchar_dynarray_addr1.exit217
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.307, ptr nonnull @.str.lit.657, i64 %264, i64 %266)
  unreachable

linalg.extent.ok7:                                ; preds = %buchar_dynarray_addr1.exit217
  %267 = load ptr, ptr %262, align 8, !tbaa !24
  %268 = getelementptr inbounds nuw i8, ptr %262, i64 24
  %269 = load ptr, ptr %261, align 8, !tbaa !24
  %270 = icmp sgt i64 %264, 0
  br i1 %270, label %.preheader387, label %buchar_linalg_divide_c128.exit223.thread

.preheader387:                                    ; preds = %linalg.extent.ok7, %.preheader387
  %271 = phi i64 [ %284, %.preheader387 ], [ 0, %linalg.extent.ok7 ]
  %272 = getelementptr inbounds nuw { double, double }, ptr %267, i64 %271
  %273 = getelementptr inbounds nuw { double, double }, ptr %269, i64 %271
  %274 = getelementptr inbounds nuw i8, ptr %273, i64 8
  %275 = load double, ptr %274, align 8, !tbaa !28
  %276 = load double, ptr %273, align 8, !tbaa !28
  %277 = fmul double %275, 0.000000e+00
  %278 = fmul double %276, 0.000000e+00
  %279 = fsub double %275, %278
  %280 = fadd double %276, %277
  %281 = insertelement <2 x double> poison, double %280, i64 0
  %282 = insertelement <2 x double> %281, double %279, i64 1
  %283 = fmul <2 x double> %282, splat (double 5.000000e-01)
  store <2 x double> %283, ptr %272, align 8, !tbaa !28
  %284 = add nuw nsw i64 %271, 1
  %285 = icmp eq i64 %284, %264
  br i1 %285, label %buchar_linalg_divide_c128.exit223, label %.preheader387, !llvm.loop !39

buchar_linalg_divide_c128.exit223:                ; preds = %.preheader387
  %.not450 = icmp eq i64 %264, 1
  br i1 %.not450, label %buchar_linalg_divide_c128.exit223.thread, label %buchar_dynarray_addr1.exit224

buchar_linalg_divide_c128.exit223.thread:         ; preds = %linalg.extent.ok7, %buchar_linalg_divide_c128.exit223
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 1, i64 noundef %264)
  unreachable

buchar_dynarray_addr1.exit224:                    ; preds = %buchar_linalg_divide_c128.exit223
  %286 = load i64, ptr %268, align 8, !tbaa !26
  %287 = getelementptr inbounds i8, ptr %267, i64 %286
  %.unpack123 = load double, ptr %287, align 8
  %.elt124 = getelementptr inbounds nuw i8, ptr %287, i64 8
  %.unpack125 = load double, ptr %.elt124, align 8
  %288 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack123) #25
  %289 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack125) #25
  %putchar.i225 = tail call i32 @putchar(i32 105)
  %putchar.i226 = tail call i32 @putchar(i32 10)
  %290 = load ptr, ptr @__bucle.src.8.integers, align 8
  %291 = load ptr, ptr @__bucle.src.6.values, align 8
  %292 = load ptr, ptr @__bucle.src.11.destination, align 8
  %293 = getelementptr inbounds nuw i8, ptr %290, i64 40
  %294 = load i64, ptr %293, align 8, !tbaa !26
  %295 = getelementptr inbounds nuw i8, ptr %291, i64 40
  %296 = load i64, ptr %295, align 8, !tbaa !26
  %.not128 = icmp eq i64 %296, %294
  br i1 %.not128, label %linalg.extent.ok9, label %linalg.extent.err8

linalg.extent.err8:                               ; preds = %buchar_dynarray_addr1.exit224
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.343, ptr nonnull @.str.lit.606, i64 %294, i64 %296)
  unreachable

linalg.extent.ok9:                                ; preds = %buchar_dynarray_addr1.exit224
  %297 = getelementptr inbounds nuw i8, ptr %292, i64 40
  %298 = load i64, ptr %297, align 8, !tbaa !26
  %.not129 = icmp eq i64 %298, %294
  br i1 %.not129, label %linalg.extent.ok11, label %linalg.extent.err10

linalg.extent.err10:                              ; preds = %linalg.extent.ok9
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.343, ptr nonnull @.str.lit.657, i64 %294, i64 %298)
  unreachable

linalg.extent.ok11:                               ; preds = %linalg.extent.ok9
  %299 = load ptr, ptr %292, align 8, !tbaa !24
  %300 = load ptr, ptr %290, align 8, !tbaa !24
  %301 = load ptr, ptr %291, align 8, !tbaa !24
  %302 = icmp sgt i64 %294, 0
  br i1 %302, label %.preheader.i227, label %buchar_linalg_hadamard_c128.exit228.thread

.preheader.i227:                                  ; preds = %linalg.extent.ok11, %.preheader.i227
  %303 = phi i64 [ %319, %.preheader.i227 ], [ 0, %linalg.extent.ok11 ]
  %304 = getelementptr inbounds nuw { double, double }, ptr %299, i64 %303
  %305 = getelementptr inbounds nuw i64, ptr %300, i64 %303
  %306 = load i64, ptr %305, align 8, !tbaa !26, !noalias !47
  %307 = sitofp i64 %306 to double
  %308 = getelementptr inbounds nuw { double, double }, ptr %301, i64 %303
  %309 = load double, ptr %308, align 8, !tbaa !28
  %310 = getelementptr inbounds nuw i8, ptr %308, i64 8
  %311 = load double, ptr %310, align 8, !tbaa !28
  %312 = fmul double %309, %307
  %313 = fmul double %311, 0.000000e+00
  %314 = fsub double %312, %313
  %315 = fmul double %311, %307
  %316 = fmul double %309, 0.000000e+00
  %317 = fadd double %316, %315
  store double %314, ptr %304, align 8, !tbaa !28
  %318 = getelementptr inbounds nuw i8, ptr %304, i64 8
  store double %317, ptr %318, align 8, !tbaa !28
  %319 = add nuw nsw i64 %303, 1
  %320 = icmp eq i64 %319, %294
  br i1 %320, label %buchar_linalg_hadamard_c128.exit228, label %.preheader.i227, !llvm.loop !33

buchar_linalg_hadamard_c128.exit228:              ; preds = %.preheader.i227
  %.pre = load ptr, ptr @__bucle.src.11.destination, align 8
  %.phi.trans.insert = getelementptr inbounds nuw i8, ptr %.pre, i64 40
  %.pre390 = load i64, ptr %.phi.trans.insert, align 8, !tbaa !26
  %321 = icmp sgt i64 %.pre390, 2
  br i1 %321, label %buchar_dynarray_addr1.exit229, label %buchar_linalg_hadamard_c128.exit228.thread

buchar_linalg_hadamard_c128.exit228.thread:       ; preds = %linalg.extent.ok11, %buchar_linalg_hadamard_c128.exit228
  %322 = phi i64 [ %.pre390, %buchar_linalg_hadamard_c128.exit228 ], [ %294, %linalg.extent.ok11 ]
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 2, i64 noundef %322)
  unreachable

buchar_dynarray_addr1.exit229:                    ; preds = %buchar_linalg_hadamard_c128.exit228
  %323 = load ptr, ptr %.pre, align 8, !tbaa !24
  %324 = getelementptr inbounds nuw i8, ptr %.pre, i64 24
  %325 = load i64, ptr %324, align 8, !tbaa !26
  %326 = shl i64 %325, 1
  %327 = getelementptr inbounds i8, ptr %323, i64 %326
  %.unpack130 = load double, ptr %327, align 8
  %.elt131 = getelementptr inbounds nuw i8, ptr %327, i64 8
  %.unpack132 = load double, ptr %.elt131, align 8
  %328 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack130) #25
  %329 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack132) #25
  %putchar.i230 = tail call i32 @putchar(i32 105)
  %putchar.i231 = tail call i32 @putchar(i32 10)
  %330 = load ptr, ptr @__bucle.src.11.destination, align 8
  %331 = getelementptr inbounds nuw i8, ptr %330, i64 40
  %332 = load i64, ptr %331, align 8, !tbaa !26
  %333 = alloca double, align 8
  store double 2.500000e+00, ptr %333, align 8
  %334 = load ptr, ptr %330, align 8, !tbaa !24
  call void @buchar_linalg_fill_c128(ptr %334, i64 1, ptr nonnull %333, i64 1, i64 %332)
  %335 = load ptr, ptr @__bucle.src.11.destination, align 8
  %336 = getelementptr inbounds nuw i8, ptr %335, i64 40
  %337 = load i64, ptr %336, align 8, !tbaa !26
  %338 = icmp sgt i64 %337, 0
  br i1 %338, label %buchar_dynarray_addr1.exit232, label %339

339:                                              ; preds = %buchar_dynarray_addr1.exit229
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 0, i64 noundef %337)
  unreachable

buchar_dynarray_addr1.exit232:                    ; preds = %buchar_dynarray_addr1.exit229
  %340 = load ptr, ptr %335, align 8, !tbaa !24
  %.unpack135 = load double, ptr %340, align 8
  %.elt136 = getelementptr inbounds nuw i8, ptr %340, i64 8
  %.unpack137 = load double, ptr %.elt136, align 8
  %341 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack135) #25
  %342 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack137) #25
  %putchar.i233 = tail call i32 @putchar(i32 105)
  %putchar.i234 = tail call i32 @putchar(i32 10)
  %343 = load ptr, ptr @__bucle.src.8.integers, align 8
  %344 = load ptr, ptr @__bucle.src.11.destination, align 8
  %345 = getelementptr inbounds nuw i8, ptr %343, i64 40
  %346 = load i64, ptr %345, align 8, !tbaa !26
  %347 = getelementptr inbounds nuw i8, ptr %344, i64 40
  %348 = load i64, ptr %347, align 8, !tbaa !26
  %.not140 = icmp eq i64 %348, %346
  br i1 %.not140, label %linalg.extent.ok13, label %linalg.extent.err12

linalg.extent.err12:                              ; preds = %buchar_dynarray_addr1.exit232
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.396, ptr nonnull @.str.lit.657, i64 %346, i64 %348)
  unreachable

linalg.extent.ok13:                               ; preds = %buchar_dynarray_addr1.exit232
  %349 = load ptr, ptr %344, align 8, !tbaa !24
  %350 = load ptr, ptr %343, align 8, !tbaa !24
  %351 = icmp sgt i64 %346, 0
  br i1 %351, label %352, label %buchar_linalg_copy_c128.exit

352:                                              ; preds = %linalg.extent.ok13
  %353 = and i64 %346, 1
  %354 = icmp eq i64 %346, 1
  br i1 %354, label %359, label %355

355:                                              ; preds = %352
  %356 = and i64 %346, 9223372036854775806
  br label %366

357:                                              ; preds = %366
  %358 = icmp eq i64 %353, 0
  br i1 %358, label %buchar_linalg_copy_c128.exit, label %359

359:                                              ; preds = %357, %352
  %360 = phi i64 [ 0, %352 ], [ %356, %357 ]
  %361 = getelementptr inbounds nuw { double, double }, ptr %349, i64 %360
  %362 = getelementptr inbounds nuw i64, ptr %350, i64 %360
  %363 = load i64, ptr %362, align 8, !tbaa !26, !noalias !50
  %364 = sitofp i64 %363 to double
  store double %364, ptr %361, align 8, !tbaa !28
  %365 = getelementptr inbounds nuw i8, ptr %361, i64 8
  store double 0.000000e+00, ptr %365, align 8, !tbaa !28
  br label %buchar_linalg_copy_c128.exit

366:                                              ; preds = %366, %355
  %367 = phi i64 [ 0, %355 ], [ %379, %366 ]
  %368 = getelementptr inbounds { double, double }, ptr %349, i64 %367
  %369 = getelementptr inbounds i64, ptr %350, i64 %367
  %370 = load i64, ptr %369, align 8, !tbaa !26, !noalias !50
  %371 = sitofp i64 %370 to double
  store double %371, ptr %368, align 8, !tbaa !28
  %372 = getelementptr inbounds nuw i8, ptr %368, i64 8
  store double 0.000000e+00, ptr %372, align 8, !tbaa !28
  %373 = or disjoint i64 %367, 1
  %374 = getelementptr inbounds { double, double }, ptr %349, i64 %373
  %375 = getelementptr inbounds i64, ptr %350, i64 %373
  %376 = load i64, ptr %375, align 8, !tbaa !26, !noalias !50
  %377 = sitofp i64 %376 to double
  store double %377, ptr %374, align 8, !tbaa !28
  %378 = getelementptr inbounds nuw i8, ptr %374, i64 8
  store double 0.000000e+00, ptr %378, align 8, !tbaa !28
  %379 = add nuw i64 %367, 2
  %380 = icmp eq i64 %379, %356
  br i1 %380, label %357, label %366, !llvm.loop !53

buchar_linalg_copy_c128.exit:                     ; preds = %linalg.extent.ok13, %357, %359
  %381 = load ptr, ptr @__bucle.src.11.destination, align 8
  %382 = getelementptr inbounds nuw i8, ptr %381, i64 40
  %383 = load i64, ptr %382, align 8, !tbaa !26
  %384 = icmp sgt i64 %383, 1
  br i1 %384, label %buchar_dynarray_addr1.exit235, label %385

385:                                              ; preds = %buchar_linalg_copy_c128.exit
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 1, i64 noundef %383)
  unreachable

buchar_dynarray_addr1.exit235:                    ; preds = %buchar_linalg_copy_c128.exit
  %386 = load ptr, ptr %381, align 8, !tbaa !24
  %387 = getelementptr inbounds nuw i8, ptr %381, i64 24
  %388 = load i64, ptr %387, align 8, !tbaa !26
  %389 = getelementptr inbounds i8, ptr %386, i64 %388
  %.unpack141 = load double, ptr %389, align 8
  %.elt142 = getelementptr inbounds nuw i8, ptr %389, i64 8
  %.unpack143 = load double, ptr %.elt142, align 8
  %390 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack141) #25
  %391 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack143) #25
  %putchar.i236 = tail call i32 @putchar(i32 105)
  %putchar.i237 = tail call i32 @putchar(i32 10)
  %392 = load ptr, ptr @__bucle.src.8.integers, align 8
  %393 = load ptr, ptr @__bucle.src.5.reals, align 8
  %394 = load ptr, ptr @__bucle.src.11.destination, align 8
  %395 = getelementptr inbounds nuw i8, ptr %392, i64 40
  %396 = load i64, ptr %395, align 8, !tbaa !26
  %397 = getelementptr inbounds nuw i8, ptr %393, i64 40
  %398 = load i64, ptr %397, align 8, !tbaa !26
  %.not149 = icmp eq i64 %398, %396
  br i1 %.not149, label %linalg.extent.ok15, label %linalg.extent.err14

linalg.extent.err14:                              ; preds = %buchar_dynarray_addr1.exit235
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.436, ptr nonnull @.str.lit.606, i64 %396, i64 %398)
  unreachable

linalg.extent.ok15:                               ; preds = %buchar_dynarray_addr1.exit235
  %399 = getelementptr inbounds nuw i8, ptr %394, i64 40
  %400 = load i64, ptr %399, align 8, !tbaa !26
  %.not150 = icmp eq i64 %400, %396
  br i1 %.not150, label %linalg.extent.ok17, label %linalg.extent.err16

linalg.extent.err16:                              ; preds = %linalg.extent.ok15
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.436, ptr nonnull @.str.lit.657, i64 %396, i64 %400)
  unreachable

linalg.extent.ok17:                               ; preds = %linalg.extent.ok15
  %401 = load ptr, ptr %394, align 8, !tbaa !24
  %402 = load ptr, ptr %392, align 8, !tbaa !24
  %403 = load ptr, ptr %393, align 8, !tbaa !24
  %404 = icmp sgt i64 %396, 0
  br i1 %404, label %.preheader.i238, label %buchar_linalg_axpby_c128.exit.thread

.preheader.i238:                                  ; preds = %linalg.extent.ok17, %.preheader.i238
  %405 = phi i64 [ %416, %.preheader.i238 ], [ 0, %linalg.extent.ok17 ]
  %406 = getelementptr inbounds nuw { double, double }, ptr %401, i64 %405
  %407 = getelementptr inbounds nuw i64, ptr %402, i64 %405
  %408 = load i64, ptr %407, align 8, !tbaa !26, !noalias !54
  %409 = sitofp i64 %408 to double
  %410 = getelementptr inbounds nuw double, ptr %403, i64 %405
  %411 = load double, ptr %410, align 8, !tbaa !28, !noalias !57
  %412 = fmul double %411, 0.000000e+00
  %413 = fadd double %411, 0.000000e+00
  %414 = fadd double %412, %409
  store double %414, ptr %406, align 8, !tbaa !28
  %415 = getelementptr inbounds nuw i8, ptr %406, i64 8
  store double %413, ptr %415, align 8, !tbaa !28
  %416 = add nuw nsw i64 %405, 1
  %417 = icmp eq i64 %416, %396
  br i1 %417, label %buchar_linalg_axpby_c128.exit, label %.preheader.i238, !llvm.loop !60

buchar_linalg_axpby_c128.exit:                    ; preds = %.preheader.i238
  %.pre391 = load ptr, ptr @__bucle.src.11.destination, align 8
  %.phi.trans.insert392 = getelementptr inbounds nuw i8, ptr %.pre391, i64 40
  %.pre393 = load i64, ptr %.phi.trans.insert392, align 8, !tbaa !26
  %418 = icmp sgt i64 %.pre393, 2
  br i1 %418, label %buchar_dynarray_addr1.exit239, label %buchar_linalg_axpby_c128.exit.thread

buchar_linalg_axpby_c128.exit.thread:             ; preds = %linalg.extent.ok17, %buchar_linalg_axpby_c128.exit
  %419 = phi i64 [ %.pre393, %buchar_linalg_axpby_c128.exit ], [ %396, %linalg.extent.ok17 ]
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 2, i64 noundef %419)
  unreachable

buchar_dynarray_addr1.exit239:                    ; preds = %buchar_linalg_axpby_c128.exit
  %420 = load ptr, ptr %.pre391, align 8, !tbaa !24
  %421 = getelementptr inbounds nuw i8, ptr %.pre391, i64 24
  %422 = load i64, ptr %421, align 8, !tbaa !26
  %423 = shl i64 %422, 1
  %424 = getelementptr inbounds i8, ptr %420, i64 %423
  %.unpack152 = load double, ptr %424, align 8
  %.elt153 = getelementptr inbounds nuw i8, ptr %424, i64 8
  %.unpack154 = load double, ptr %.elt153, align 8
  %425 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack152) #25
  %426 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack154) #25
  %putchar.i240 = tail call i32 @putchar(i32 105)
  %putchar.i241 = tail call i32 @putchar(i32 10)
  store i64 2, ptr %7, align 8
  %427 = getelementptr inbounds nuw i8, ptr %7, i64 8
  store i64 3, ptr %427, align 8
  %428 = call ptr @buchar_dynarray_new_shaped(i64 2, i64 16, ptr nonnull %7)
  %429 = load ptr, ptr %428, align 8, !tbaa !24
  %430 = getelementptr inbounds nuw i8, ptr %428, i64 24
  store double 1.000000e+00, ptr %429, align 8
  %.repack160 = getelementptr inbounds nuw i8, ptr %429, i64 8
  store double 1.000000e+00, ptr %.repack160, align 8
  %431 = load ptr, ptr %428, align 8, !tbaa !24
  %432 = load i64, ptr %430, align 8, !tbaa !26
  %433 = getelementptr inbounds i8, ptr %431, i64 %432
  store double 2.000000e+00, ptr %433, align 8
  %.repack164 = getelementptr inbounds nuw i8, ptr %433, i64 8
  store double 0.000000e+00, ptr %.repack164, align 8
  %434 = load ptr, ptr %428, align 8, !tbaa !24
  %435 = load i64, ptr %430, align 8, !tbaa !26
  %436 = shl i64 %435, 1
  %437 = getelementptr inbounds i8, ptr %434, i64 %436
  store double 3.000000e+00, ptr %437, align 8
  %.repack168 = getelementptr inbounds nuw i8, ptr %437, i64 8
  store double 0.000000e+00, ptr %.repack168, align 8
  %438 = load ptr, ptr %428, align 8, !tbaa !24
  %439 = load i64, ptr %430, align 8, !tbaa !26
  %440 = mul i64 %439, 3
  %441 = getelementptr inbounds i8, ptr %438, i64 %440
  store double 4.000000e+00, ptr %441, align 8
  %.repack172 = getelementptr inbounds nuw i8, ptr %441, i64 8
  store double -1.000000e+00, ptr %.repack172, align 8
  %442 = load ptr, ptr %428, align 8, !tbaa !24
  %443 = load i64, ptr %430, align 8, !tbaa !26
  %444 = shl i64 %443, 2
  %445 = getelementptr inbounds i8, ptr %442, i64 %444
  store double 5.000000e+00, ptr %445, align 8
  %.repack176 = getelementptr inbounds nuw i8, ptr %445, i64 8
  store double 0.000000e+00, ptr %.repack176, align 8
  %446 = load ptr, ptr %428, align 8, !tbaa !24
  %447 = load i64, ptr %430, align 8, !tbaa !26
  %448 = mul i64 %447, 5
  %449 = getelementptr inbounds i8, ptr %446, i64 %448
  store double 6.000000e+00, ptr %449, align 8
  %.repack180 = getelementptr inbounds nuw i8, ptr %449, i64 8
  store double 0.000000e+00, ptr %.repack180, align 8
  store ptr %428, ptr @__bucle.src.7.backing, align 8
  %450 = load ptr, ptr %428, align 8, !tbaa !24
  %451 = getelementptr inbounds nuw i8, ptr %428, i64 40
  %452 = getelementptr inbounds nuw i8, ptr %428, i64 48
  %453 = load i64, ptr %452, align 8, !tbaa !26
  %454 = load i64, ptr %451, align 8, !tbaa !26
  %455 = load ptr, ptr @__bucle.src.8.integers, align 8
  %456 = getelementptr inbounds nuw i8, ptr %455, i64 40
  %457 = load i64, ptr %456, align 8, !tbaa !26
  %.not181 = icmp eq i64 %453, %457
  br i1 %.not181, label %linalg.extent.ok19, label %linalg.extent.err18

linalg.extent.err18:                              ; preds = %buchar_dynarray_addr1.exit239
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.605, ptr nonnull @.str.lit.606, i64 %457, i64 %453)
  unreachable

linalg.extent.ok19:                               ; preds = %buchar_dynarray_addr1.exit239
  %458 = load ptr, ptr %455, align 8, !tbaa !24
  %459 = icmp sgt i64 %453, 0
  br i1 %459, label %.preheader.i242, label %buchar_linalg_dot_c128.exit

.preheader.i242:                                  ; preds = %linalg.extent.ok19, %.preheader.i242
  %460 = phi i64 [ %478, %.preheader.i242 ], [ 0, %linalg.extent.ok19 ]
  %461 = phi <2 x double> [ %477, %.preheader.i242 ], [ zeroinitializer, %linalg.extent.ok19 ]
  %462 = getelementptr inbounds nuw i64, ptr %458, i64 %460
  %463 = load i64, ptr %462, align 8, !tbaa !26, !noalias !61
  %464 = sitofp i64 %463 to double
  %465 = getelementptr inbounds nuw { double, double }, ptr %450, i64 %460
  %466 = load double, ptr %465, align 8, !tbaa !28
  %467 = getelementptr inbounds nuw i8, ptr %465, i64 8
  %468 = load double, ptr %467, align 8, !tbaa !28
  %469 = fmul double %466, %464
  %470 = fmul double %468, 0.000000e+00
  %471 = fmul double %468, %464
  %472 = fmul double %466, 0.000000e+00
  %473 = fsub double %471, %472
  %474 = fadd double %469, %470
  %475 = insertelement <2 x double> poison, double %474, i64 0
  %476 = insertelement <2 x double> %475, double %473, i64 1
  %477 = fadd <2 x double> %461, %476
  %478 = add nuw nsw i64 %460, 1
  %479 = icmp eq i64 %478, %453
  br i1 %479, label %buchar_linalg_dot_c128.exit.loopexit, label %.preheader.i242, !llvm.loop !64

buchar_linalg_dot_c128.exit.loopexit:             ; preds = %.preheader.i242
  %480 = extractelement <2 x double> %477, i64 0
  %481 = extractelement <2 x double> %477, i64 1
  br label %buchar_linalg_dot_c128.exit

buchar_linalg_dot_c128.exit:                      ; preds = %buchar_linalg_dot_c128.exit.loopexit, %linalg.extent.ok19
  %.off0 = phi double [ 0.000000e+00, %linalg.extent.ok19 ], [ %480, %buchar_linalg_dot_c128.exit.loopexit ]
  %.off64 = phi double [ 0.000000e+00, %linalg.extent.ok19 ], [ %481, %buchar_linalg_dot_c128.exit.loopexit ]
  %482 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.off0) #25
  %483 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.off64) #25
  %putchar.i243 = tail call i32 @putchar(i32 105)
  %putchar.i244 = tail call i32 @putchar(i32 10)
  store i64 2, ptr %8, align 8
  %484 = call ptr @buchar_dynarray_new_shaped(i64 1, i64 8, ptr nonnull %8)
  %485 = load ptr, ptr %484, align 8, !tbaa !24
  %486 = getelementptr inbounds nuw i8, ptr %484, i64 24
  store i64 2, ptr %485, align 4
  %487 = load ptr, ptr %484, align 8, !tbaa !24
  %488 = load i64, ptr %486, align 8, !tbaa !26
  %489 = getelementptr inbounds i8, ptr %487, i64 %488
  store i64 2, ptr %489, align 4
  store ptr %484, ptr @__bucle.src.4.twos, align 8
  %490 = getelementptr inbounds nuw i8, ptr %484, i64 40
  %491 = load i64, ptr %490, align 8, !tbaa !26
  %.not190 = icmp eq i64 %454, %491
  br i1 %.not190, label %linalg.extent.ok21, label %linalg.extent.err20

linalg.extent.err20:                              ; preds = %buchar_linalg_dot_c128.exit
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.656, ptr nonnull @.str.lit.657, i64 %491, i64 %454)
  unreachable

linalg.extent.ok21:                               ; preds = %buchar_linalg_dot_c128.exit
  %492 = alloca { double, double }, align 16
  store double 0.000000e+00, ptr %492, align 16
  %.repack191 = getelementptr inbounds nuw i8, ptr %492, i64 8
  store double 1.000000e+00, ptr %.repack191, align 8
  %493 = load ptr, ptr %484, align 8, !tbaa !24
  %494 = load <2 x double>, ptr %492, align 16, !tbaa !28
  %495 = icmp sgt i64 %454, 0
  br i1 %495, label %.preheader, label %buchar_linalg_axpy_c128.exit245

.preheader:                                       ; preds = %linalg.extent.ok21
  %496 = fmul <2 x double> %494, zeroinitializer
  %497 = shufflevector <2 x double> %496, <2 x double> poison, <2 x i32> <i32 1, i32 0>
  br label %498

498:                                              ; preds = %.preheader, %498
  %499 = phi i64 [ %513, %498 ], [ 0, %.preheader ]
  %500 = mul i64 %499, %453
  %501 = getelementptr inbounds { double, double }, ptr %450, i64 %500
  %502 = getelementptr inbounds nuw i64, ptr %493, i64 %499
  %503 = load i64, ptr %502, align 8, !tbaa !26, !noalias !65
  %504 = sitofp i64 %503 to double
  %505 = insertelement <2 x double> poison, double %504, i64 0
  %506 = shufflevector <2 x double> %505, <2 x double> poison, <2 x i32> zeroinitializer
  %507 = fmul <2 x double> %494, %506
  %508 = fsub <2 x double> %507, %497
  %509 = fadd <2 x double> %497, %507
  %510 = shufflevector <2 x double> %508, <2 x double> %509, <2 x i32> <i32 0, i32 3>
  %511 = load <2 x double>, ptr %501, align 8, !tbaa !28
  %512 = fadd <2 x double> %511, %510
  store <2 x double> %512, ptr %501, align 8, !tbaa !28
  %513 = add nuw nsw i64 %499, 1
  %514 = icmp eq i64 %513, %454
  br i1 %514, label %buchar_linalg_axpy_c128.exit245, label %498, !llvm.loop !43

buchar_linalg_axpy_c128.exit245:                  ; preds = %498, %linalg.extent.ok21
  %515 = load ptr, ptr @__bucle.src.7.backing, align 8
  %516 = getelementptr inbounds nuw i8, ptr %515, i64 40
  %517 = load i64, ptr %516, align 8, !tbaa !26
  %518 = icmp sgt i64 %517, 0
  br i1 %518, label %521, label %519

519:                                              ; preds = %521, %buchar_linalg_axpy_c128.exit245
  %520 = phi i64 [ %517, %buchar_linalg_axpy_c128.exit245 ], [ %523, %521 ]
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 0, i64 noundef %520)
  unreachable

521:                                              ; preds = %buchar_linalg_axpy_c128.exit245
  %522 = getelementptr inbounds nuw i8, ptr %515, i64 48
  %523 = load i64, ptr %522, align 8, !tbaa !26
  %524 = icmp sgt i64 %523, 0
  br i1 %524, label %buchar_dynarray_addr2.exit, label %519

buchar_dynarray_addr2.exit:                       ; preds = %521
  %525 = load ptr, ptr %515, align 8, !tbaa !24
  %.unpack193 = load double, ptr %525, align 8
  %.elt194 = getelementptr inbounds nuw i8, ptr %525, i64 8
  %.unpack195 = load double, ptr %.elt194, align 8
  %526 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack193) #25
  %527 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack195) #25
  %putchar.i246 = tail call i32 @putchar(i32 105)
  %putchar.i247 = tail call i32 @putchar(i32 10)
  %528 = load ptr, ptr @__bucle.src.7.backing, align 8
  %529 = getelementptr inbounds nuw i8, ptr %528, i64 40
  %530 = load i64, ptr %529, align 8, !tbaa !26
  %531 = icmp sgt i64 %530, 1
  br i1 %531, label %535, label %532

532:                                              ; preds = %535, %buchar_dynarray_addr2.exit
  %533 = phi i64 [ %530, %buchar_dynarray_addr2.exit ], [ %537, %535 ]
  %534 = phi i64 [ 1, %buchar_dynarray_addr2.exit ], [ 0, %535 ]
  tail call fastcc void @buchar_dynarray_oob(i64 noundef %534, i64 noundef %533)
  unreachable

535:                                              ; preds = %buchar_dynarray_addr2.exit
  %536 = getelementptr inbounds nuw i8, ptr %528, i64 48
  %537 = load i64, ptr %536, align 8, !tbaa !26
  %538 = icmp sgt i64 %537, 0
  br i1 %538, label %buchar_dynarray_addr2.exit248, label %532

buchar_dynarray_addr2.exit248:                    ; preds = %535
  %539 = load ptr, ptr %528, align 8, !tbaa !24
  %540 = getelementptr inbounds nuw i8, ptr %528, i64 24
  %541 = load i64, ptr %540, align 8, !tbaa !26
  %542 = mul i64 %541, %537
  %543 = getelementptr inbounds i8, ptr %539, i64 %542
  %.unpack198 = load double, ptr %543, align 8
  %.elt199 = getelementptr inbounds nuw i8, ptr %543, i64 8
  %.unpack200 = load double, ptr %.elt199, align 8
  %544 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack198) #25
  %545 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack200) #25
  %putchar.i249 = tail call i32 @putchar(i32 105)
  %putchar.i250 = tail call i32 @putchar(i32 10)
  %546 = load ptr, ptr @__bucle.src.8.integers, align 8
  %547 = icmp eq ptr %546, null
  br i1 %547, label %bucle_arc_release.exit, label %do_release.i

do_release.i:                                     ; preds = %buchar_dynarray_addr2.exit248
  %hdr.i = getelementptr i8, ptr %546, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 4
  %rc1.i = add i64 %rc.i, -1
  store i64 %rc1.i, ptr %hdr.i, align 4
  %548 = icmp eq i64 %rc1.i, 0
  br i1 %548, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %do_release.i
  %tidp.i = getelementptr i8, ptr %546, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %549 = add i32 %tid.i, -1
  %550 = icmp ult i32 %549, 63
  br i1 %550, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %551 = icmp eq ptr %desc.i, null
  br i1 %551, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %552 = icmp eq ptr %dtor.i, null
  br i1 %552, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %546)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @free(ptr %hdr.i)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %buchar_dynarray_addr2.exit248, %do_release.i, %skip_dtor.i
  %553 = load ptr, ptr @__bucle.src.5.reals, align 8
  %554 = icmp eq ptr %553, null
  br i1 %554, label %bucle_arc_release.exit267, label %do_release.i251

do_release.i251:                                  ; preds = %bucle_arc_release.exit
  %hdr.i252 = getelementptr i8, ptr %553, i64 -16
  %rc.i253 = load i64, ptr %hdr.i252, align 4
  %rc1.i254 = add i64 %rc.i253, -1
  store i64 %rc1.i254, ptr %hdr.i252, align 4
  %555 = icmp eq i64 %rc1.i254, 0
  br i1 %555, label %do_free.i255, label %bucle_arc_release.exit267

do_free.i255:                                     ; preds = %do_release.i251
  %tidp.i256 = getelementptr i8, ptr %553, i64 -8
  %tid.i257 = load i32, ptr %tidp.i256, align 4
  %556 = add i32 %tid.i257, -1
  %557 = icmp ult i32 %556, 63
  br i1 %557, label %lookup_desc.i259, label %skip_dtor.i258

lookup_desc.i259:                                 ; preds = %do_free.i255
  %idx.i260 = zext nneg i32 %tid.i257 to i64
  %slot.i261 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i260
  %desc.i262 = load ptr, ptr %slot.i261, align 8
  %558 = icmp eq ptr %desc.i262, null
  br i1 %558, label %skip_dtor.i258, label %read_dtor.i263

read_dtor.i263:                                   ; preds = %lookup_desc.i259
  %dtorp.i264 = getelementptr inbounds nuw i8, ptr %desc.i262, i64 16
  %dtor.i265 = load ptr, ptr %dtorp.i264, align 8
  %559 = icmp eq ptr %dtor.i265, null
  br i1 %559, label %skip_dtor.i258, label %call_dtor.i266

call_dtor.i266:                                   ; preds = %read_dtor.i263
  tail call void %dtor.i265(ptr nonnull %553)
  br label %skip_dtor.i258

skip_dtor.i258:                                   ; preds = %call_dtor.i266, %read_dtor.i263, %lookup_desc.i259, %do_free.i255
  tail call void @free(ptr %hdr.i252)
  br label %bucle_arc_release.exit267

bucle_arc_release.exit267:                        ; preds = %bucle_arc_release.exit, %do_release.i251, %skip_dtor.i258
  %560 = load ptr, ptr @__bucle.src.6.values, align 8
  %561 = icmp eq ptr %560, null
  br i1 %561, label %bucle_arc_release.exit284, label %do_release.i268

do_release.i268:                                  ; preds = %bucle_arc_release.exit267
  %hdr.i269 = getelementptr i8, ptr %560, i64 -16
  %rc.i270 = load i64, ptr %hdr.i269, align 4
  %rc1.i271 = add i64 %rc.i270, -1
  store i64 %rc1.i271, ptr %hdr.i269, align 4
  %562 = icmp eq i64 %rc1.i271, 0
  br i1 %562, label %do_free.i272, label %bucle_arc_release.exit284

do_free.i272:                                     ; preds = %do_release.i268
  %tidp.i273 = getelementptr i8, ptr %560, i64 -8
  %tid.i274 = load i32, ptr %tidp.i273, align 4
  %563 = add i32 %tid.i274, -1
  %564 = icmp ult i32 %563, 63
  br i1 %564, label %lookup_desc.i276, label %skip_dtor.i275

lookup_desc.i276:                                 ; preds = %do_free.i272
  %idx.i277 = zext nneg i32 %tid.i274 to i64
  %slot.i278 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i277
  %desc.i279 = load ptr, ptr %slot.i278, align 8
  %565 = icmp eq ptr %desc.i279, null
  br i1 %565, label %skip_dtor.i275, label %read_dtor.i280

read_dtor.i280:                                   ; preds = %lookup_desc.i276
  %dtorp.i281 = getelementptr inbounds nuw i8, ptr %desc.i279, i64 16
  %dtor.i282 = load ptr, ptr %dtorp.i281, align 8
  %566 = icmp eq ptr %dtor.i282, null
  br i1 %566, label %skip_dtor.i275, label %call_dtor.i283

call_dtor.i283:                                   ; preds = %read_dtor.i280
  tail call void %dtor.i282(ptr nonnull %560)
  br label %skip_dtor.i275

skip_dtor.i275:                                   ; preds = %call_dtor.i283, %read_dtor.i280, %lookup_desc.i276, %do_free.i272
  tail call void @free(ptr %hdr.i269)
  br label %bucle_arc_release.exit284

bucle_arc_release.exit284:                        ; preds = %bucle_arc_release.exit267, %do_release.i268, %skip_dtor.i275
  %567 = load ptr, ptr @__bucle.src.11.elementwise, align 8
  %568 = icmp eq ptr %567, null
  br i1 %568, label %bucle_arc_release.exit301, label %do_release.i285

do_release.i285:                                  ; preds = %bucle_arc_release.exit284
  %hdr.i286 = getelementptr i8, ptr %567, i64 -16
  %rc.i287 = load i64, ptr %hdr.i286, align 4
  %rc1.i288 = add i64 %rc.i287, -1
  store i64 %rc1.i288, ptr %hdr.i286, align 4
  %569 = icmp eq i64 %rc1.i288, 0
  br i1 %569, label %do_free.i289, label %bucle_arc_release.exit301

do_free.i289:                                     ; preds = %do_release.i285
  %tidp.i290 = getelementptr i8, ptr %567, i64 -8
  %tid.i291 = load i32, ptr %tidp.i290, align 4
  %570 = add i32 %tid.i291, -1
  %571 = icmp ult i32 %570, 63
  br i1 %571, label %lookup_desc.i293, label %skip_dtor.i292

lookup_desc.i293:                                 ; preds = %do_free.i289
  %idx.i294 = zext nneg i32 %tid.i291 to i64
  %slot.i295 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i294
  %desc.i296 = load ptr, ptr %slot.i295, align 8
  %572 = icmp eq ptr %desc.i296, null
  br i1 %572, label %skip_dtor.i292, label %read_dtor.i297

read_dtor.i297:                                   ; preds = %lookup_desc.i293
  %dtorp.i298 = getelementptr inbounds nuw i8, ptr %desc.i296, i64 16
  %dtor.i299 = load ptr, ptr %dtorp.i298, align 8
  %573 = icmp eq ptr %dtor.i299, null
  br i1 %573, label %skip_dtor.i292, label %call_dtor.i300

call_dtor.i300:                                   ; preds = %read_dtor.i297
  tail call void %dtor.i299(ptr nonnull %567)
  br label %skip_dtor.i292

skip_dtor.i292:                                   ; preds = %call_dtor.i300, %read_dtor.i297, %lookup_desc.i293, %do_free.i289
  tail call void @free(ptr %hdr.i286)
  br label %bucle_arc_release.exit301

bucle_arc_release.exit301:                        ; preds = %bucle_arc_release.exit284, %do_release.i285, %skip_dtor.i292
  %574 = load ptr, ptr @__bucle.src.6.scaled, align 8
  %575 = icmp eq ptr %574, null
  br i1 %575, label %bucle_arc_release.exit318, label %do_release.i302

do_release.i302:                                  ; preds = %bucle_arc_release.exit301
  %hdr.i303 = getelementptr i8, ptr %574, i64 -16
  %rc.i304 = load i64, ptr %hdr.i303, align 4
  %rc1.i305 = add i64 %rc.i304, -1
  store i64 %rc1.i305, ptr %hdr.i303, align 4
  %576 = icmp eq i64 %rc1.i305, 0
  br i1 %576, label %do_free.i306, label %bucle_arc_release.exit318

do_free.i306:                                     ; preds = %do_release.i302
  %tidp.i307 = getelementptr i8, ptr %574, i64 -8
  %tid.i308 = load i32, ptr %tidp.i307, align 4
  %577 = add i32 %tid.i308, -1
  %578 = icmp ult i32 %577, 63
  br i1 %578, label %lookup_desc.i310, label %skip_dtor.i309

lookup_desc.i310:                                 ; preds = %do_free.i306
  %idx.i311 = zext nneg i32 %tid.i308 to i64
  %slot.i312 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i311
  %desc.i313 = load ptr, ptr %slot.i312, align 8
  %579 = icmp eq ptr %desc.i313, null
  br i1 %579, label %skip_dtor.i309, label %read_dtor.i314

read_dtor.i314:                                   ; preds = %lookup_desc.i310
  %dtorp.i315 = getelementptr inbounds nuw i8, ptr %desc.i313, i64 16
  %dtor.i316 = load ptr, ptr %dtorp.i315, align 8
  %580 = icmp eq ptr %dtor.i316, null
  br i1 %580, label %skip_dtor.i309, label %call_dtor.i317

call_dtor.i317:                                   ; preds = %read_dtor.i314
  tail call void %dtor.i316(ptr nonnull %574)
  br label %skip_dtor.i309

skip_dtor.i309:                                   ; preds = %call_dtor.i317, %read_dtor.i314, %lookup_desc.i310, %do_free.i306
  tail call void @free(ptr %hdr.i303)
  br label %bucle_arc_release.exit318

bucle_arc_release.exit318:                        ; preds = %bucle_arc_release.exit301, %do_release.i302, %skip_dtor.i309
  %581 = load ptr, ptr @__bucle.src.7.divided, align 8
  %582 = icmp eq ptr %581, null
  br i1 %582, label %bucle_arc_release.exit335, label %do_release.i319

do_release.i319:                                  ; preds = %bucle_arc_release.exit318
  %hdr.i320 = getelementptr i8, ptr %581, i64 -16
  %rc.i321 = load i64, ptr %hdr.i320, align 4
  %rc1.i322 = add i64 %rc.i321, -1
  store i64 %rc1.i322, ptr %hdr.i320, align 4
  %583 = icmp eq i64 %rc1.i322, 0
  br i1 %583, label %do_free.i323, label %bucle_arc_release.exit335

do_free.i323:                                     ; preds = %do_release.i319
  %tidp.i324 = getelementptr i8, ptr %581, i64 -8
  %tid.i325 = load i32, ptr %tidp.i324, align 4
  %584 = add i32 %tid.i325, -1
  %585 = icmp ult i32 %584, 63
  br i1 %585, label %lookup_desc.i327, label %skip_dtor.i326

lookup_desc.i327:                                 ; preds = %do_free.i323
  %idx.i328 = zext nneg i32 %tid.i325 to i64
  %slot.i329 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i328
  %desc.i330 = load ptr, ptr %slot.i329, align 8
  %586 = icmp eq ptr %desc.i330, null
  br i1 %586, label %skip_dtor.i326, label %read_dtor.i331

read_dtor.i331:                                   ; preds = %lookup_desc.i327
  %dtorp.i332 = getelementptr inbounds nuw i8, ptr %desc.i330, i64 16
  %dtor.i333 = load ptr, ptr %dtorp.i332, align 8
  %587 = icmp eq ptr %dtor.i333, null
  br i1 %587, label %skip_dtor.i326, label %call_dtor.i334

call_dtor.i334:                                   ; preds = %read_dtor.i331
  tail call void %dtor.i333(ptr nonnull %581)
  br label %skip_dtor.i326

skip_dtor.i326:                                   ; preds = %call_dtor.i334, %read_dtor.i331, %lookup_desc.i327, %do_free.i323
  tail call void @free(ptr %hdr.i320)
  br label %bucle_arc_release.exit335

bucle_arc_release.exit335:                        ; preds = %bucle_arc_release.exit318, %do_release.i319, %skip_dtor.i326
  %588 = load ptr, ptr @__bucle.src.11.destination, align 8
  %589 = icmp eq ptr %588, null
  br i1 %589, label %bucle_arc_release.exit352, label %do_release.i336

do_release.i336:                                  ; preds = %bucle_arc_release.exit335
  %hdr.i337 = getelementptr i8, ptr %588, i64 -16
  %rc.i338 = load i64, ptr %hdr.i337, align 4
  %rc1.i339 = add i64 %rc.i338, -1
  store i64 %rc1.i339, ptr %hdr.i337, align 4
  %590 = icmp eq i64 %rc1.i339, 0
  br i1 %590, label %do_free.i340, label %bucle_arc_release.exit352

do_free.i340:                                     ; preds = %do_release.i336
  %tidp.i341 = getelementptr i8, ptr %588, i64 -8
  %tid.i342 = load i32, ptr %tidp.i341, align 4
  %591 = add i32 %tid.i342, -1
  %592 = icmp ult i32 %591, 63
  br i1 %592, label %lookup_desc.i344, label %skip_dtor.i343

lookup_desc.i344:                                 ; preds = %do_free.i340
  %idx.i345 = zext nneg i32 %tid.i342 to i64
  %slot.i346 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i345
  %desc.i347 = load ptr, ptr %slot.i346, align 8
  %593 = icmp eq ptr %desc.i347, null
  br i1 %593, label %skip_dtor.i343, label %read_dtor.i348

read_dtor.i348:                                   ; preds = %lookup_desc.i344
  %dtorp.i349 = getelementptr inbounds nuw i8, ptr %desc.i347, i64 16
  %dtor.i350 = load ptr, ptr %dtorp.i349, align 8
  %594 = icmp eq ptr %dtor.i350, null
  br i1 %594, label %skip_dtor.i343, label %call_dtor.i351

call_dtor.i351:                                   ; preds = %read_dtor.i348
  tail call void %dtor.i350(ptr nonnull %588)
  br label %skip_dtor.i343

skip_dtor.i343:                                   ; preds = %call_dtor.i351, %read_dtor.i348, %lookup_desc.i344, %do_free.i340
  tail call void @free(ptr %hdr.i337)
  br label %bucle_arc_release.exit352

bucle_arc_release.exit352:                        ; preds = %bucle_arc_release.exit335, %do_release.i336, %skip_dtor.i343
  %595 = load ptr, ptr @__bucle.src.7.backing, align 8
  %596 = icmp eq ptr %595, null
  br i1 %596, label %bucle_arc_release.exit369, label %do_release.i353

do_release.i353:                                  ; preds = %bucle_arc_release.exit352
  %hdr.i354 = getelementptr i8, ptr %595, i64 -16
  %rc.i355 = load i64, ptr %hdr.i354, align 4
  %rc1.i356 = add i64 %rc.i355, -1
  store i64 %rc1.i356, ptr %hdr.i354, align 4
  %597 = icmp eq i64 %rc1.i356, 0
  br i1 %597, label %do_free.i357, label %bucle_arc_release.exit369

do_free.i357:                                     ; preds = %do_release.i353
  %tidp.i358 = getelementptr i8, ptr %595, i64 -8
  %tid.i359 = load i32, ptr %tidp.i358, align 4
  %598 = add i32 %tid.i359, -1
  %599 = icmp ult i32 %598, 63
  br i1 %599, label %lookup_desc.i361, label %skip_dtor.i360

lookup_desc.i361:                                 ; preds = %do_free.i357
  %idx.i362 = zext nneg i32 %tid.i359 to i64
  %slot.i363 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i362
  %desc.i364 = load ptr, ptr %slot.i363, align 8
  %600 = icmp eq ptr %desc.i364, null
  br i1 %600, label %skip_dtor.i360, label %read_dtor.i365

read_dtor.i365:                                   ; preds = %lookup_desc.i361
  %dtorp.i366 = getelementptr inbounds nuw i8, ptr %desc.i364, i64 16
  %dtor.i367 = load ptr, ptr %dtorp.i366, align 8
  %601 = icmp eq ptr %dtor.i367, null
  br i1 %601, label %skip_dtor.i360, label %call_dtor.i368

call_dtor.i368:                                   ; preds = %read_dtor.i365
  tail call void %dtor.i367(ptr nonnull %595)
  br label %skip_dtor.i360

skip_dtor.i360:                                   ; preds = %call_dtor.i368, %read_dtor.i365, %lookup_desc.i361, %do_free.i357
  tail call void @free(ptr %hdr.i354)
  br label %bucle_arc_release.exit369

bucle_arc_release.exit369:                        ; preds = %bucle_arc_release.exit352, %do_release.i353, %skip_dtor.i360
  %602 = load ptr, ptr @__bucle.src.4.twos, align 8
  %603 = icmp eq ptr %602, null
  br i1 %603, label %bucle_arc_release.exit386, label %do_release.i370

do_release.i370:                                  ; preds = %bucle_arc_release.exit369
  %hdr.i371 = getelementptr i8, ptr %602, i64 -16
  %rc.i372 = load i64, ptr %hdr.i371, align 4
  %rc1.i373 = add i64 %rc.i372, -1
  store i64 %rc1.i373, ptr %hdr.i371, align 4
  %604 = icmp eq i64 %rc1.i373, 0
  br i1 %604, label %do_free.i374, label %bucle_arc_release.exit386

do_free.i374:                                     ; preds = %do_release.i370
  %tidp.i375 = getelementptr i8, ptr %602, i64 -8
  %tid.i376 = load i32, ptr %tidp.i375, align 4
  %605 = add i32 %tid.i376, -1
  %606 = icmp ult i32 %605, 63
  br i1 %606, label %lookup_desc.i378, label %skip_dtor.i377

lookup_desc.i378:                                 ; preds = %do_free.i374
  %idx.i379 = zext nneg i32 %tid.i376 to i64
  %slot.i380 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i379
  %desc.i381 = load ptr, ptr %slot.i380, align 8
  %607 = icmp eq ptr %desc.i381, null
  br i1 %607, label %skip_dtor.i377, label %read_dtor.i382

read_dtor.i382:                                   ; preds = %lookup_desc.i378
  %dtorp.i383 = getelementptr inbounds nuw i8, ptr %desc.i381, i64 16
  %dtor.i384 = load ptr, ptr %dtorp.i383, align 8
  %608 = icmp eq ptr %dtor.i384, null
  br i1 %608, label %skip_dtor.i377, label %call_dtor.i385

call_dtor.i385:                                   ; preds = %read_dtor.i382
  tail call void %dtor.i384(ptr nonnull %602)
  br label %skip_dtor.i377

skip_dtor.i377:                                   ; preds = %call_dtor.i385, %read_dtor.i382, %lookup_desc.i378, %do_free.i374
  tail call void @free(ptr %hdr.i371)
  br label %bucle_arc_release.exit386

bucle_arc_release.exit386:                        ; preds = %bucle_arc_release.exit369, %do_release.i370, %skip_dtor.i377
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
  tail call void @free(ptr %hdr)
  br label %exit

exit:                                             ; preds = %skip_dtor, %do_release, %entry
  ret void
}

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #2

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_i64_noeol(i64 noundef %0) local_unnamed_addr #3 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.104, i64 noundef %0) #25
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_f64_noeol(double noundef %0) local_unnamed_addr #3 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %0) #25
  ret void
}

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #4

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @buchar_linalg_extent_error(ptr noundef %0, ptr noundef %1, i64 noundef %2, i64 noundef %3) local_unnamed_addr #5 {
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.122, ptr noundef nonnull @.str.2.100) #25
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.122, ptr noundef %0) #25
  %7 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.122, ptr noundef nonnull @.str.17) #25
  %8 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.122, ptr noundef %1) #25
  %9 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.122, ptr noundef nonnull @.str.18) #25
  %10 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.104, i64 noundef %3) #25
  %11 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.122, ptr noundef nonnull @.str.19) #25
  %12 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.104, i64 noundef %2) #25
  %putchar = tail call i32 @putchar(i32 10)
  tail call void @exit(i32 noundef 1) #26
  unreachable
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_complex_noeol(double noundef %0, double noundef %1) local_unnamed_addr #3 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %0) #25
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %1) #25
  %putchar = tail call i32 @putchar(i32 105)
  ret void
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.fabs.f64(double) #6

; Function Attrs: nounwind uwtable
define internal void @buchar_dynarray_arc_destructor(ptr noundef readonly captures(address) %0) #7 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %3 = load ptr, ptr %2, align 8, !tbaa !24
  %4 = load ptr, ptr %0, align 8, !tbaa !24
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %6 = load i64, ptr %5, align 8, !tbaa !26
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %8 = load i64, ptr %7, align 8, !tbaa !26
  %.not.i = icmp ne ptr %3, null
  %9 = icmp sgt i64 %6, 0
  %or.cond.i = and i1 %.not.i, %9
  br i1 %or.cond.i, label %body.i, label %buchar_arc_elems_release_n.exit

body.i:                                           ; preds = %1, %body.i
  %j1.i = phi i64 [ %11, %body.i ], [ 0, %1 ]
  %10 = mul i64 %j1.i, %8
  %slot.i = getelementptr i8, ptr %4, i64 %10
  tail call void %3(i64 2, ptr %slot.i) #25
  %11 = add nuw nsw i64 %j1.i, 1
  %exitcond.not.i = icmp eq i64 %11, %6
  br i1 %exitcond.not.i, label %buchar_arc_elems_release_n.exit.loopexit, label %body.i

buchar_arc_elems_release_n.exit.loopexit:         ; preds = %body.i
  %.pre = load ptr, ptr %0, align 8, !tbaa !24
  br label %buchar_arc_elems_release_n.exit

buchar_arc_elems_release_n.exit:                  ; preds = %buchar_arc_elems_release_n.exit.loopexit, %1
  %12 = phi ptr [ %.pre, %buchar_arc_elems_release_n.exit.loopexit ], [ %4, %1 ]
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %14 = load i64, ptr %13, align 8, !tbaa !26
  %15 = shl i64 %14, 3
  %16 = add i64 %15, 55
  %17 = and i64 %16, -16
  %18 = getelementptr inbounds i8, ptr %0, i64 %17
  %19 = icmp eq ptr %12, %18
  br i1 %19, label %21, label %20

20:                                               ; preds = %buchar_arc_elems_release_n.exit
  tail call void @free(ptr noundef %12)
  br label %21

21:                                               ; preds = %buchar_arc_elems_release_n.exit, %20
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

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, argmem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias noundef ptr @bucle_arc_alloc_zeroed(i32 noundef %0, i64 noundef %1) local_unnamed_addr #10 {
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
define dso_local nonnull ptr @buchar_dynarray_new_shaped(i64 noundef %0, i64 noundef %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #9 {
  %4 = ptrtoint ptr %2 to i64
  %5 = icmp sgt i64 %0, 0
  br i1 %5, label %6, label %30

6:                                                ; preds = %3
  %7 = and i64 %0, 7
  %8 = icmp samesign ult i64 %0, 8
  br i1 %8, label %13, label %9

9:                                                ; preds = %6
  %10 = and i64 %0, 9223372036854775800
  br label %102

11:                                               ; preds = %102
  %12 = icmp eq i64 %7, 0
  br i1 %12, label %.loopexit6, label %13

13:                                               ; preds = %11, %6
  %14 = phi i64 [ 1, %6 ], [ %128, %11 ]
  %15 = phi i64 [ 0, %6 ], [ %10, %11 ]
  %16 = icmp ne i64 %7, 0
  tail call void @llvm.assume(i1 %16)
  br label %17

17:                                               ; preds = %17, %13
  %18 = phi i64 [ %23, %17 ], [ %14, %13 ]
  %19 = phi i64 [ %24, %17 ], [ %15, %13 ]
  %20 = phi i64 [ %25, %17 ], [ 0, %13 ]
  %21 = getelementptr inbounds nuw i64, ptr %2, i64 %19
  %22 = load i64, ptr %21, align 8, !tbaa !26
  %23 = mul i64 %22, %18
  %24 = add nuw nsw i64 %19, 1
  %25 = add nuw nsw i64 %20, 1
  %26 = icmp eq i64 %25, %7
  br i1 %26, label %.loopexit6, label %17, !llvm.loop !68

.loopexit6:                                       ; preds = %17, %11
  %27 = phi i64 [ %128, %11 ], [ %23, %17 ]
  %28 = icmp slt i64 %27, 0
  br i1 %28, label %29, label %30

29:                                               ; preds = %.loopexit6
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.46, i64 noundef %27) #25
  unreachable

30:                                               ; preds = %3, %.loopexit6
  %31 = phi i64 [ %27, %.loopexit6 ], [ 1, %3 ]
  %32 = icmp eq i64 %1, 0
  br i1 %32, label %37, label %33

33:                                               ; preds = %30
  %34 = tail call { i64, i1 } @llvm.umul.with.overflow.i64(i64 %1, i64 %31)
  %35 = extractvalue { i64, i1 } %34, 1
  br i1 %35, label %36, label %37

36:                                               ; preds = %33
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.46, i64 noundef %31) #25
  unreachable

37:                                               ; preds = %30, %33
  %38 = mul i64 %31, %1
  %39 = tail call i64 @llvm.umax.i64(i64 %38, i64 1)
  %40 = load i32, ptr @kBucharDynArrayTypeId, align 4, !tbaa !15
  %41 = icmp eq i32 %40, 0
  br i1 %41, label %42, label %46

42:                                               ; preds = %37
  %count.i.i = load i32, ptr @bucle_arc_count, align 4
  %43 = icmp ugt i32 %count.i.i, 63
  br i1 %43, label %registry_full.i.i, label %bucle_arc_register_type.exit.i

registry_full.i.i:                                ; preds = %42
  %44 = sext i32 %count.i.i to i64
  tail call void @bucle_rt_extent_error(ptr nonnull @.bucle_arc_site, i64 %44)
  unreachable

bucle_arc_register_type.exit.i:                   ; preds = %42
  %idx.i.i = zext nneg i32 %count.i.i to i64
  %slot.i.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i
  store ptr @kBucharDynArrayDesc, ptr %slot.i.i, align 8
  %45 = add nuw nsw i32 %count.i.i, 1
  store i32 %45, ptr @bucle_arc_count, align 4
  store i32 %count.i.i, ptr @kBucharDynArrayTypeId, align 4, !tbaa !15
  br label %46

46:                                               ; preds = %bucle_arc_register_type.exit.i, %37
  %47 = phi i32 [ %40, %37 ], [ %count.i.i, %bucle_arc_register_type.exit.i ]
  %48 = shl i64 %0, 3
  %49 = add i64 %48, 55
  %50 = and i64 %49, -16
  %51 = sub i64 9223372036854775807, %50
  %52 = icmp sgt i64 %39, %51
  br i1 %52, label %53, label %54

53:                                               ; preds = %46
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.46, i64 noundef range(i64 1, 0) %39) #25
  unreachable

54:                                               ; preds = %46
  %55 = add i64 %39, %50
  %56 = icmp slt i64 %55, 0
  br i1 %56, label %57, label %58

57:                                               ; preds = %54
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.46, i64 noundef %55) #25
  unreachable

58:                                               ; preds = %54
  %count.i5.i = load i32, ptr @bucle_arc_count, align 4
  %59 = icmp eq i32 %47, 0
  %60 = icmp uge i32 %47, %count.i5.i
  %61 = or i1 %59, %60
  %62 = icmp samesign ugt i64 %55, 9223372036854775791
  %63 = or i1 %62, %61
  br i1 %63, label %bucle_arc_alloc_zeroed.exit.thread.i, label %lookup.i.i

lookup.i.i:                                       ; preds = %58
  %idx.i6.i = sext i32 %47 to i64
  %slot.i7.i = getelementptr inbounds ptr, ptr @bucle_arc_registry, i64 %idx.i6.i
  %desc.i.i = load ptr, ptr %slot.i7.i, align 8
  %64 = icmp eq ptr %desc.i.i, null
  br i1 %64, label %bucle_arc_alloc_zeroed.exit.thread.i, label %alloc.i.i

alloc.i.i:                                        ; preds = %lookup.i.i
  %total.i.i = add nuw nsw i64 %55, 16
  %hdr.i.i = tail call ptr @calloc(i64 1, i64 %total.i.i)
  %65 = icmp eq ptr %hdr.i.i, null
  br i1 %65, label %bucle_arc_alloc_zeroed.exit.thread.i, label %bucle_arc_alloc_zeroed.exit.i

bucle_arc_alloc_zeroed.exit.i:                    ; preds = %alloc.i.i
  store i64 1, ptr %hdr.i.i, align 4
  %66 = getelementptr inbounds nuw i8, ptr %hdr.i.i, i64 8
  store i32 %47, ptr %66, align 4
  %payload.i.i = getelementptr i8, ptr %hdr.i.i, i64 16
  %67 = icmp eq ptr %payload.i.i, null
  br i1 %67, label %bucle_arc_alloc_zeroed.exit.thread.i, label %dynarray_alloc.exit

bucle_arc_alloc_zeroed.exit.thread.i:             ; preds = %bucle_arc_alloc_zeroed.exit.i, %alloc.i.i, %lookup.i.i, %58
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.46) #25
  unreachable

dynarray_alloc.exit:                              ; preds = %bucle_arc_alloc_zeroed.exit.i
  %68 = getelementptr i8, ptr %hdr.i.i, i64 24
  store i64 %0, ptr %68, align 8, !tbaa !26
  %69 = getelementptr i8, ptr %hdr.i.i, i64 40
  store i64 %1, ptr %69, align 8, !tbaa !26
  %70 = ptrtoint ptr %payload.i.i to i64
  br i1 %5, label %71, label %.loopexit

71:                                               ; preds = %dynarray_alloc.exit
  %72 = getelementptr i8, ptr %hdr.i.i, i64 56
  %73 = icmp samesign ult i64 %0, 8
  br i1 %73, label %91, label %74

74:                                               ; preds = %71
  %reass.sub = sub i64 %70, %4
  %75 = add i64 %reass.sub, 40
  %76 = icmp ult i64 %75, 32
  br i1 %76, label %91, label %77

77:                                               ; preds = %74
  %78 = and i64 %0, 9223372036854775804
  br label %79

79:                                               ; preds = %79, %77
  %80 = phi i64 [ 0, %77 ], [ %87, %79 ]
  %81 = getelementptr inbounds nuw i64, ptr %2, i64 %80
  %82 = getelementptr inbounds nuw i8, ptr %81, i64 16
  %83 = load <2 x i64>, ptr %81, align 8, !tbaa !26
  %84 = load <2 x i64>, ptr %82, align 8, !tbaa !26
  %85 = getelementptr inbounds nuw i64, ptr %72, i64 %80
  %86 = getelementptr inbounds nuw i8, ptr %85, i64 16
  store <2 x i64> %83, ptr %85, align 8, !tbaa !26
  store <2 x i64> %84, ptr %86, align 8, !tbaa !26
  %87 = add nuw nsw i64 %80, 4
  %88 = icmp eq i64 %87, %78
  br i1 %88, label %89, label %79, !llvm.loop !70

89:                                               ; preds = %79
  %90 = icmp eq i64 %0, %78
  br i1 %90, label %.loopexit, label %91

91:                                               ; preds = %74, %71, %89
  %92 = phi i64 [ 0, %74 ], [ 0, %71 ], [ %78, %89 ]
  %93 = and i64 %0, 3
  %94 = icmp eq i64 %93, 0
  br i1 %94, label %.loopexit5, label %.preheader4.preheader

.preheader4.preheader:                            ; preds = %91
  %95 = shl i64 %92, 3
  %96 = getelementptr i8, ptr %hdr.i.i, i64 %95
  %scevgep = getelementptr i8, ptr %96, i64 56
  %scevgep13 = getelementptr i8, ptr %2, i64 %95
  %97 = shl nuw nsw i64 %93, 3
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 8 %scevgep, ptr align 8 %scevgep13, i64 %97, i1 false), !tbaa !26
  %98 = or disjoint i64 %92, %93
  br label %.loopexit5

.loopexit5:                                       ; preds = %.preheader4.preheader, %91
  %99 = phi i64 [ %92, %91 ], [ %98, %.preheader4.preheader ]
  %100 = sub nsw i64 %92, %0
  %101 = icmp ugt i64 %100, -4
  br i1 %101, label %.loopexit, label %.preheader

102:                                              ; preds = %102, %9
  %103 = phi i64 [ 1, %9 ], [ %128, %102 ]
  %104 = phi i64 [ 0, %9 ], [ %129, %102 ]
  %105 = getelementptr inbounds nuw i64, ptr %2, i64 %104
  %106 = load i64, ptr %105, align 8, !tbaa !26
  %107 = mul i64 %106, %103
  %108 = getelementptr inbounds nuw i8, ptr %105, i64 8
  %109 = load i64, ptr %108, align 8, !tbaa !26
  %110 = mul i64 %107, %109
  %111 = getelementptr inbounds nuw i8, ptr %105, i64 16
  %112 = load i64, ptr %111, align 8, !tbaa !26
  %113 = mul i64 %110, %112
  %114 = getelementptr inbounds nuw i8, ptr %105, i64 24
  %115 = load i64, ptr %114, align 8, !tbaa !26
  %116 = mul i64 %113, %115
  %117 = getelementptr inbounds nuw i8, ptr %105, i64 32
  %118 = load i64, ptr %117, align 8, !tbaa !26
  %119 = mul i64 %116, %118
  %120 = getelementptr inbounds nuw i8, ptr %105, i64 40
  %121 = load i64, ptr %120, align 8, !tbaa !26
  %122 = mul i64 %119, %121
  %123 = getelementptr inbounds nuw i8, ptr %105, i64 48
  %124 = load i64, ptr %123, align 8, !tbaa !26
  %125 = mul i64 %122, %124
  %126 = getelementptr inbounds nuw i8, ptr %105, i64 56
  %127 = load i64, ptr %126, align 8, !tbaa !26
  %128 = mul i64 %125, %127
  %129 = add nuw nsw i64 %104, 8
  %130 = icmp eq i64 %129, %10
  br i1 %130, label %11, label %102, !llvm.loop !73

.loopexit:                                        ; preds = %.preheader, %.loopexit5, %89, %dynarray_alloc.exit
  %131 = load i64, ptr %68, align 8, !tbaa !26
  %132 = shl i64 %131, 3
  %133 = add i64 %132, 55
  %134 = and i64 %133, -16
  %135 = getelementptr inbounds i8, ptr %payload.i.i, i64 %134
  store ptr %135, ptr %payload.i.i, align 8, !tbaa !24
  %136 = getelementptr i8, ptr %hdr.i.i, i64 32
  store i64 %31, ptr %136, align 8, !tbaa !26
  ret ptr %payload.i.i

.preheader:                                       ; preds = %.loopexit5, %.preheader
  %137 = phi i64 [ %153, %.preheader ], [ %99, %.loopexit5 ]
  %138 = getelementptr inbounds nuw i64, ptr %2, i64 %137
  %139 = load i64, ptr %138, align 8, !tbaa !26
  %140 = getelementptr inbounds nuw i64, ptr %72, i64 %137
  store i64 %139, ptr %140, align 8, !tbaa !26
  %141 = add nuw nsw i64 %137, 1
  %142 = getelementptr inbounds nuw i64, ptr %2, i64 %141
  %143 = load i64, ptr %142, align 8, !tbaa !26
  %144 = getelementptr inbounds nuw i64, ptr %72, i64 %141
  store i64 %143, ptr %144, align 8, !tbaa !26
  %145 = add nuw nsw i64 %137, 2
  %146 = getelementptr inbounds nuw i64, ptr %2, i64 %145
  %147 = load i64, ptr %146, align 8, !tbaa !26
  %148 = getelementptr inbounds nuw i64, ptr %72, i64 %145
  store i64 %147, ptr %148, align 8, !tbaa !26
  %149 = add nuw nsw i64 %137, 3
  %150 = getelementptr inbounds nuw i64, ptr %2, i64 %149
  %151 = load i64, ptr %150, align 8, !tbaa !26
  %152 = getelementptr inbounds nuw i64, ptr %72, i64 %149
  store i64 %151, ptr %152, align 8, !tbaa !26
  %153 = add nuw nsw i64 %137, 4
  %154 = icmp eq i64 %153, %0
  br i1 %154, label %.loopexit, label %.preheader, !llvm.loop !74
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write)
declare void @llvm.assume(i1 noundef) #11

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare { i64, i1 } @llvm.umul.with.overflow.i64(i64, i64) #6

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umax.i64(i64, i64) #6

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @buchar_dynarray_dimension(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #12 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %4 = getelementptr inbounds i64, ptr %3, i64 %1
  %5 = load i64, ptr %4, align 8, !tbaa !26
  ret i64 %5
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #13

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #14

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @calloc(i64 noundef, i64 noundef) local_unnamed_addr #15

; Function Attrs: cold nofree noreturn nounwind uwtable
define internal fastcc void @buchar_dynarray_oob(i64 noundef %0, i64 noundef %1) unnamed_addr #5 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.122, ptr noundef nonnull @.str.2.48) #25
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.104, i64 noundef %0) #25
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.122, ptr noundef nonnull @.str.3.49) #25
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.104, i64 noundef %1) #25
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #26
  unreachable
}

; Function Attrs: nofree nounwind uwtable
define dso_local ptr @buchar_dynarray_addr1(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #3 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %4 = icmp sgt i64 %1, -1
  %5 = load i64, ptr %3, align 8, !tbaa !26
  %6 = icmp slt i64 %1, %5
  %7 = select i1 %4, i1 %6, i1 false
  br i1 %7, label %9, label %8

8:                                                ; preds = %2
  tail call fastcc void @buchar_dynarray_oob(i64 noundef %1, i64 noundef %5)
  unreachable

9:                                                ; preds = %2
  %10 = load ptr, ptr %0, align 8, !tbaa !24
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %12 = load i64, ptr %11, align 8, !tbaa !26
  %13 = mul i64 %12, %1
  %14 = getelementptr inbounds i8, ptr %10, i64 %13
  ret ptr %14
}

; Function Attrs: nofree nounwind uwtable
define dso_local ptr @buchar_dynarray_addr2(ptr noundef readonly captures(none) %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #3 {
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %5 = load i64, ptr %4, align 8, !tbaa !26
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
  %14 = load i64, ptr %13, align 8, !tbaa !26
  %15 = icmp sgt i64 %2, -1
  %16 = icmp slt i64 %2, %14
  %17 = select i1 %15, i1 %16, i1 false
  br i1 %17, label %18, label %9

18:                                               ; preds = %12
  %19 = mul i64 %14, %1
  %20 = add i64 %19, %2
  %21 = load ptr, ptr %0, align 8, !tbaa !24
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %23 = load i64, ptr %22, align 8, !tbaa !26
  %24 = mul i64 %23, %20
  %25 = getelementptr inbounds i8, ptr %21, i64 %24
  ret ptr %25
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local ptr @buchar_dynarray_flat_addr(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #12 {
  %3 = load ptr, ptr %0, align 8, !tbaa !24
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %5 = load i64, ptr %4, align 8, !tbaa !26
  %6 = mul i64 %5, %1
  %7 = getelementptr inbounds i8, ptr %3, i64 %6
  ret ptr %7
}

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias noundef ptr @bucle_arc_alloc(i32 noundef %0) local_unnamed_addr #16 {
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

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare dso_local i32 @memcmp(ptr noundef captures(none), ptr noundef captures(none), i64 noundef) local_unnamed_addr #17

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @buchar_linalg_axpby_c128(ptr noundef writeonly captures(none) %0, i64 noundef %1, ptr noundef readonly captures(none) %2, i64 noundef %3, i64 noundef %4, ptr noundef readonly captures(none) %5, i64 noundef %6, ptr noundef readonly captures(none) %7, i64 noundef %8, i64 noundef %9, i64 noundef %10) local_unnamed_addr #18 {
  switch i64 %6, label %18 [
    i64 2, label %12
    i64 1, label %16
  ]

12:                                               ; preds = %11
  %13 = load double, ptr %5, align 8, !tbaa !28
  %14 = getelementptr inbounds nuw i8, ptr %5, i64 8
  %15 = load double, ptr %14, align 8, !tbaa !28
  br label %21

16:                                               ; preds = %11
  %17 = load double, ptr %5, align 8, !tbaa !28, !noalias !75
  br label %21

18:                                               ; preds = %11
  %19 = load i64, ptr %5, align 8, !tbaa !26, !noalias !75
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
  %31 = load double, ptr %30, align 8, !tbaa !28
  %32 = getelementptr inbounds nuw i8, ptr %30, i64 8
  %33 = load double, ptr %32, align 8, !tbaa !28
  br label %41

34:                                               ; preds = %.preheader
  %35 = getelementptr inbounds double, ptr %2, i64 %28
  %36 = load double, ptr %35, align 8, !tbaa !28, !noalias !78
  br label %41

37:                                               ; preds = %.preheader
  %38 = getelementptr inbounds i64, ptr %2, i64 %28
  %39 = load i64, ptr %38, align 8, !tbaa !26, !noalias !78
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
  %47 = load double, ptr %46, align 8, !tbaa !28
  %48 = getelementptr inbounds nuw i8, ptr %46, i64 8
  %49 = load double, ptr %48, align 8, !tbaa !28
  br label %57

50:                                               ; preds = %41
  %51 = getelementptr inbounds double, ptr %7, i64 %44
  %52 = load double, ptr %51, align 8, !tbaa !28, !noalias !81
  br label %57

53:                                               ; preds = %41
  %54 = getelementptr inbounds i64, ptr %7, i64 %44
  %55 = load i64, ptr %54, align 8, !tbaa !26, !noalias !81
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
  store double %66, ptr %27, align 8, !tbaa !28
  %68 = getelementptr inbounds nuw i8, ptr %27, i64 8
  store double %67, ptr %68, align 8, !tbaa !28
  %69 = add nuw nsw i64 %25, 1
  %70 = icmp eq i64 %69, %10
  br i1 %70, label %.loopexit, label %.preheader, !llvm.loop !60
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @buchar_linalg_scale_c128(ptr noundef writeonly captures(none) %0, i64 noundef %1, ptr noundef readonly captures(none) %2, i64 noundef %3, i64 noundef %4, ptr noundef readonly captures(none) %5, i64 noundef %6, i64 noundef %7) local_unnamed_addr #18 {
  switch i64 %6, label %15 [
    i64 2, label %9
    i64 1, label %13
  ]

9:                                                ; preds = %8
  %10 = load double, ptr %5, align 8, !tbaa !28
  %11 = getelementptr inbounds nuw i8, ptr %5, i64 8
  %12 = load double, ptr %11, align 8, !tbaa !28
  br label %18

13:                                               ; preds = %8
  %14 = load double, ptr %5, align 8, !tbaa !28, !noalias !84
  br label %18

15:                                               ; preds = %8
  %16 = load i64, ptr %5, align 8, !tbaa !26, !noalias !84
  %17 = sitofp i64 %16 to double
  br label %18

18:                                               ; preds = %9, %13, %15
  %19 = phi double [ %17, %15 ], [ %10, %9 ], [ %14, %13 ]
  %20 = phi double [ 0.000000e+00, %15 ], [ %12, %9 ], [ 0.000000e+00, %13 ]
  %21 = icmp sgt i64 %7, 0
  br i1 %21, label %22, label %56

22:                                               ; preds = %18
  %23 = and i64 %7, 1
  %24 = icmp eq i64 %7, 1
  br i1 %24, label %29, label %25

25:                                               ; preds = %22
  %26 = and i64 %7, 9223372036854775806
  br label %57

27:                                               ; preds = %100
  %28 = icmp eq i64 %23, 0
  br i1 %28, label %56, label %29

29:                                               ; preds = %27, %22
  %30 = phi i64 [ 0, %22 ], [ %26, %27 ]
  %31 = mul i64 %30, %1
  %32 = getelementptr inbounds { double, double }, ptr %0, i64 %31
  %33 = mul i64 %30, %3
  switch i64 %4, label %42 [
    i64 2, label %37
    i64 1, label %34
  ]

34:                                               ; preds = %29
  %35 = getelementptr inbounds double, ptr %2, i64 %33
  %36 = load double, ptr %35, align 8, !tbaa !28, !noalias !87
  br label %46

37:                                               ; preds = %29
  %38 = getelementptr inbounds { double, double }, ptr %2, i64 %33
  %39 = load double, ptr %38, align 8, !tbaa !28
  %40 = getelementptr inbounds nuw i8, ptr %38, i64 8
  %41 = load double, ptr %40, align 8, !tbaa !28
  br label %46

42:                                               ; preds = %29
  %43 = getelementptr inbounds i64, ptr %2, i64 %33
  %44 = load i64, ptr %43, align 8, !tbaa !26, !noalias !87
  %45 = sitofp i64 %44 to double
  br label %46

46:                                               ; preds = %42, %37, %34
  %47 = phi double [ 0.000000e+00, %42 ], [ %41, %37 ], [ 0.000000e+00, %34 ]
  %48 = phi double [ %45, %42 ], [ %39, %37 ], [ %36, %34 ]
  %49 = fmul double %19, %48
  %50 = fmul double %20, %47
  %51 = fsub double %49, %50
  %52 = fmul double %20, %48
  %53 = fmul double %19, %47
  %54 = fadd double %53, %52
  store double %51, ptr %32, align 8, !tbaa !28
  %55 = getelementptr inbounds nuw i8, ptr %32, i64 8
  store double %54, ptr %55, align 8, !tbaa !28
  br label %56

56:                                               ; preds = %46, %27, %18
  ret void

57:                                               ; preds = %100, %25
  %58 = phi i64 [ 0, %25 ], [ %110, %100 ]
  %59 = mul i64 %58, %1
  %60 = getelementptr inbounds { double, double }, ptr %0, i64 %59
  %61 = mul i64 %58, %3
  switch i64 %4, label %70 [
    i64 2, label %62
    i64 1, label %67
  ]

62:                                               ; preds = %57
  %63 = getelementptr inbounds { double, double }, ptr %2, i64 %61
  %64 = load double, ptr %63, align 8, !tbaa !28
  %65 = getelementptr inbounds nuw i8, ptr %63, i64 8
  %66 = load double, ptr %65, align 8, !tbaa !28
  br label %74

67:                                               ; preds = %57
  %68 = getelementptr inbounds double, ptr %2, i64 %61
  %69 = load double, ptr %68, align 8, !tbaa !28, !noalias !87
  br label %74

70:                                               ; preds = %57
  %71 = getelementptr inbounds i64, ptr %2, i64 %61
  %72 = load i64, ptr %71, align 8, !tbaa !26, !noalias !87
  %73 = sitofp i64 %72 to double
  br label %74

74:                                               ; preds = %62, %67, %70
  %75 = phi double [ 0.000000e+00, %70 ], [ %66, %62 ], [ 0.000000e+00, %67 ]
  %76 = phi double [ %73, %70 ], [ %64, %62 ], [ %69, %67 ]
  %77 = fmul double %19, %76
  %78 = fmul double %20, %75
  %79 = fsub double %77, %78
  %80 = fmul double %20, %76
  %81 = fmul double %19, %75
  %82 = fadd double %81, %80
  store double %79, ptr %60, align 8, !tbaa !28
  %83 = getelementptr inbounds nuw i8, ptr %60, i64 8
  store double %82, ptr %83, align 8, !tbaa !28
  %84 = or disjoint i64 %58, 1
  %85 = mul i64 %84, %1
  %86 = getelementptr inbounds { double, double }, ptr %0, i64 %85
  %87 = mul i64 %84, %3
  switch i64 %4, label %96 [
    i64 2, label %91
    i64 1, label %88
  ]

88:                                               ; preds = %74
  %89 = getelementptr inbounds double, ptr %2, i64 %87
  %90 = load double, ptr %89, align 8, !tbaa !28, !noalias !87
  br label %100

91:                                               ; preds = %74
  %92 = getelementptr inbounds { double, double }, ptr %2, i64 %87
  %93 = load double, ptr %92, align 8, !tbaa !28
  %94 = getelementptr inbounds nuw i8, ptr %92, i64 8
  %95 = load double, ptr %94, align 8, !tbaa !28
  br label %100

96:                                               ; preds = %74
  %97 = getelementptr inbounds i64, ptr %2, i64 %87
  %98 = load i64, ptr %97, align 8, !tbaa !26, !noalias !87
  %99 = sitofp i64 %98 to double
  br label %100

100:                                              ; preds = %96, %91, %88
  %101 = phi double [ 0.000000e+00, %96 ], [ %95, %91 ], [ 0.000000e+00, %88 ]
  %102 = phi double [ %99, %96 ], [ %93, %91 ], [ %90, %88 ]
  %103 = fmul double %19, %102
  %104 = fmul double %20, %101
  %105 = fsub double %103, %104
  %106 = fmul double %20, %102
  %107 = fmul double %19, %101
  %108 = fadd double %107, %106
  store double %105, ptr %86, align 8, !tbaa !28
  %109 = getelementptr inbounds nuw i8, ptr %86, i64 8
  store double %108, ptr %109, align 8, !tbaa !28
  %110 = add nuw i64 %58, 2
  %111 = icmp eq i64 %110, %26
  br i1 %111, label %27, label %57, !llvm.loop !38
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @buchar_linalg_divide_c128(ptr noundef writeonly captures(none) %0, i64 noundef %1, ptr noundef readonly captures(none) %2, i64 noundef %3, i64 noundef %4, ptr noundef readonly captures(none) %5, i64 noundef %6, i64 noundef %7) local_unnamed_addr #18 {
  switch i64 %6, label %15 [
    i64 2, label %9
    i64 1, label %13
  ]

9:                                                ; preds = %8
  %10 = load double, ptr %5, align 8, !tbaa !28
  %11 = getelementptr inbounds nuw i8, ptr %5, i64 8
  %12 = load double, ptr %11, align 8, !tbaa !28
  br label %18

13:                                               ; preds = %8
  %14 = load double, ptr %5, align 8, !tbaa !28, !noalias !90
  br label %18

15:                                               ; preds = %8
  %16 = load i64, ptr %5, align 8, !tbaa !26, !noalias !90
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
  %44 = load double, ptr %43, align 8, !tbaa !28
  %45 = load double, ptr %42, align 8, !tbaa !28
  br label %53

46:                                               ; preds = %36
  %47 = getelementptr inbounds double, ptr %2, i64 %40
  %48 = load double, ptr %47, align 8, !tbaa !28, !noalias !93
  br label %53

49:                                               ; preds = %36
  %50 = getelementptr inbounds i64, ptr %2, i64 %40
  %51 = load i64, ptr %50, align 8, !tbaa !26, !noalias !93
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
  store <2 x double> %69, ptr %39, align 8, !tbaa !28
  %70 = add nuw nsw i64 %37, 1
  %71 = icmp eq i64 %70, %7
  br i1 %71, label %.loopexit, label %36, !llvm.loop !39
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @buchar_linalg_dot_c128(ptr noundef writeonly captures(none) %0, ptr noundef readonly captures(none) %1, i64 noundef %2, i64 noundef %3, ptr noundef readonly captures(none) %4, i64 noundef %5, i64 noundef %6, i64 noundef %7) local_unnamed_addr #18 {
  %9 = icmp sgt i64 %7, 0
  br i1 %9, label %.preheader, label %.loopexit

.loopexit:                                        ; preds = %42, %8
  %10 = phi <2 x double> [ zeroinitializer, %8 ], [ %53, %42 ]
  store <2 x double> %10, ptr %0, align 8, !tbaa !28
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
  %17 = load double, ptr %15, align 8, !tbaa !28
  %18 = load double, ptr %16, align 8, !tbaa !28
  br label %26

19:                                               ; preds = %.preheader
  %20 = getelementptr inbounds double, ptr %1, i64 %13
  %21 = load double, ptr %20, align 8, !tbaa !28, !noalias !96
  br label %26

22:                                               ; preds = %.preheader
  %23 = getelementptr inbounds i64, ptr %1, i64 %13
  %24 = load i64, ptr %23, align 8, !tbaa !26, !noalias !96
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
  %32 = load double, ptr %31, align 8, !tbaa !28
  %33 = getelementptr inbounds nuw i8, ptr %31, i64 8
  %34 = load double, ptr %33, align 8, !tbaa !28
  br label %42

35:                                               ; preds = %26
  %36 = getelementptr inbounds double, ptr %4, i64 %29
  %37 = load double, ptr %36, align 8, !tbaa !28, !noalias !99
  br label %42

38:                                               ; preds = %26
  %39 = getelementptr inbounds i64, ptr %4, i64 %29
  %40 = load i64, ptr %39, align 8, !tbaa !26, !noalias !99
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
  br i1 %55, label %.loopexit, label %.preheader, !llvm.loop !64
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
  %17 = load double, ptr %16, align 8, !tbaa !28
  %18 = getelementptr inbounds nuw i8, ptr %16, i64 8
  %19 = load double, ptr %18, align 8, !tbaa !28
  br label %27

20:                                               ; preds = %.preheader
  %21 = getelementptr inbounds double, ptr %2, i64 %14
  %22 = load double, ptr %21, align 8, !tbaa !28, !noalias !102
  br label %27

23:                                               ; preds = %.preheader
  %24 = getelementptr inbounds i64, ptr %2, i64 %14
  %25 = load i64, ptr %24, align 8, !tbaa !26, !noalias !102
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
  %33 = load double, ptr %32, align 8, !tbaa !28
  %34 = getelementptr inbounds nuw i8, ptr %32, i64 8
  %35 = load double, ptr %34, align 8, !tbaa !28
  br label %43

36:                                               ; preds = %27
  %37 = getelementptr inbounds double, ptr %5, i64 %30
  %38 = load double, ptr %37, align 8, !tbaa !28, !noalias !105
  br label %43

39:                                               ; preds = %27
  %40 = getelementptr inbounds i64, ptr %5, i64 %30
  %41 = load i64, ptr %40, align 8, !tbaa !26, !noalias !105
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
  store double %48, ptr %13, align 8, !tbaa !28
  %52 = getelementptr inbounds nuw i8, ptr %13, i64 8
  store double %51, ptr %52, align 8, !tbaa !28
  %53 = add nuw nsw i64 %11, 1
  %54 = icmp eq i64 %53, %8
  br i1 %54, label %.loopexit, label %.preheader, !llvm.loop !33
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @buchar_linalg_axpy_c128(ptr noundef captures(none) %0, i64 noundef %1, ptr noundef readonly captures(none) %2, i64 noundef %3, ptr noundef readonly captures(none) %4, i64 noundef %5, i64 noundef %6, i64 noundef %7) local_unnamed_addr #18 {
  switch i64 %3, label %14 [
    i64 2, label %9
    i64 1, label %11
  ]

9:                                                ; preds = %8
  %10 = load <2 x double>, ptr %2, align 8, !tbaa !28
  br label %18

11:                                               ; preds = %8
  %12 = load double, ptr %2, align 8, !tbaa !28, !noalias !108
  %13 = insertelement <2 x double> <double poison, double 0.000000e+00>, double %12, i64 0
  br label %18

14:                                               ; preds = %8
  %15 = load i64, ptr %2, align 8, !tbaa !26, !noalias !108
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
  %30 = load double, ptr %29, align 8, !tbaa !28
  %31 = getelementptr inbounds nuw i8, ptr %29, i64 8
  %32 = load double, ptr %31, align 8, !tbaa !28
  br label %40

33:                                               ; preds = %23
  %34 = getelementptr inbounds double, ptr %4, i64 %27
  %35 = load double, ptr %34, align 8, !tbaa !28, !noalias !111
  br label %40

36:                                               ; preds = %23
  %37 = getelementptr inbounds i64, ptr %4, i64 %27
  %38 = load i64, ptr %37, align 8, !tbaa !26, !noalias !111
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
  %52 = load <2 x double>, ptr %26, align 8, !tbaa !28
  %53 = fadd <2 x double> %52, %51
  store <2 x double> %53, ptr %26, align 8, !tbaa !28
  %54 = add nuw nsw i64 %24, 1
  %55 = icmp eq i64 %54, %7
  br i1 %55, label %.loopexit, label %23, !llvm.loop !43
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @buchar_linalg_fill_c128(ptr noundef writeonly captures(none) %0, i64 noundef %1, ptr noundef readonly captures(none) %2, i64 noundef %3, i64 noundef %4) local_unnamed_addr #18 {
  switch i64 %3, label %11 [
    i64 2, label %6
    i64 1, label %8
  ]

6:                                                ; preds = %5
  %7 = load <2 x double>, ptr %2, align 8, !tbaa !28
  br label %15

8:                                                ; preds = %5
  %9 = load double, ptr %2, align 8, !tbaa !28, !noalias !114
  %10 = insertelement <2 x double> <double poison, double 0.000000e+00>, double %9, i64 0
  br label %15

11:                                               ; preds = %5
  %12 = load i64, ptr %2, align 8, !tbaa !26, !noalias !114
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
  store <8 x double> %26, ptr %29, align 8, !tbaa !28
  store <8 x double> %26, ptr %30, align 8, !tbaa !28
  store <8 x double> %26, ptr %31, align 8, !tbaa !28
  store <8 x double> %26, ptr %32, align 8, !tbaa !28
  %33 = add nuw nsw i64 %28, 16
  %34 = icmp eq i64 %33, %25
  br i1 %34, label %35, label %27, !llvm.loop !117

35:                                               ; preds = %27
  %36 = icmp eq i64 %4, %25
  br i1 %36, label %.loopexit, label %37

37:                                               ; preds = %35
  %38 = and i64 %4, 12
  %39 = icmp eq i64 %38, 0
  br i1 %39, label %50, label %40, !prof !118

40:                                               ; preds = %._crit_edge, %37
  %.pre-phi = phi <8 x double> [ %.pre, %._crit_edge ], [ %26, %37 ]
  %41 = phi i64 [ 0, %._crit_edge ], [ %25, %37 ]
  %42 = and i64 %4, 9223372036854775804
  br label %43

43:                                               ; preds = %43, %40
  %44 = phi i64 [ %41, %40 ], [ %46, %43 ]
  %45 = getelementptr inbounds { double, double }, ptr %0, i64 %44
  store <8 x double> %.pre-phi, ptr %45, align 8, !tbaa !28
  %46 = add nuw i64 %44, 4
  %47 = icmp eq i64 %46, %42
  br i1 %47, label %48, label %43, !llvm.loop !119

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
  store <2 x double> %16, ptr %58, align 8, !tbaa !28
  %59 = add nuw nsw i64 %55, 1
  %60 = add nuw nsw i64 %56, 1
  %61 = icmp eq i64 %60, %53
  br i1 %61, label %.loopexit4, label %.preheader3, !llvm.loop !120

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
  store <2 x double> %16, ptr %67, align 8, !tbaa !28
  %68 = add nuw nsw i64 %65, 1
  %69 = mul i64 %68, %1
  %70 = getelementptr inbounds { double, double }, ptr %0, i64 %69
  store <2 x double> %16, ptr %70, align 8, !tbaa !28
  %71 = add nuw nsw i64 %65, 2
  %72 = mul i64 %71, %1
  %73 = getelementptr inbounds { double, double }, ptr %0, i64 %72
  store <2 x double> %16, ptr %73, align 8, !tbaa !28
  %74 = add nuw nsw i64 %65, 3
  %75 = mul i64 %74, %1
  %76 = getelementptr inbounds { double, double }, ptr %0, i64 %75
  store <2 x double> %16, ptr %76, align 8, !tbaa !28
  %77 = add nuw nsw i64 %65, 4
  %78 = mul i64 %77, %1
  %79 = getelementptr inbounds { double, double }, ptr %0, i64 %78
  store <2 x double> %16, ptr %79, align 8, !tbaa !28
  %80 = add nuw nsw i64 %65, 5
  %81 = mul i64 %80, %1
  %82 = getelementptr inbounds { double, double }, ptr %0, i64 %81
  store <2 x double> %16, ptr %82, align 8, !tbaa !28
  %83 = add nuw nsw i64 %65, 6
  %84 = mul i64 %83, %1
  %85 = getelementptr inbounds { double, double }, ptr %0, i64 %84
  store <2 x double> %16, ptr %85, align 8, !tbaa !28
  %86 = add nuw nsw i64 %65, 7
  %87 = mul i64 %86, %1
  %88 = getelementptr inbounds { double, double }, ptr %0, i64 %87
  store <2 x double> %16, ptr %88, align 8, !tbaa !28
  %89 = add nuw nsw i64 %65, 8
  %90 = icmp eq i64 %89, %4
  br i1 %90, label %.loopexit, label %.preheader, !llvm.loop !121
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

13:                                               ; preds = %76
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
  %22 = load double, ptr %21, align 8, !tbaa !28, !noalias !122
  br label %32

23:                                               ; preds = %15
  %24 = getelementptr inbounds { double, double }, ptr %2, i64 %19
  %25 = load double, ptr %24, align 8, !tbaa !28
  %26 = getelementptr inbounds nuw i8, ptr %24, i64 8
  %27 = load double, ptr %26, align 8, !tbaa !28
  br label %32

28:                                               ; preds = %15
  %29 = getelementptr inbounds i64, ptr %2, i64 %19
  %30 = load i64, ptr %29, align 8, !tbaa !26, !noalias !122
  %31 = sitofp i64 %30 to double
  br label %32

32:                                               ; preds = %28, %23, %20
  %33 = phi double [ 0.000000e+00, %28 ], [ %27, %23 ], [ 0.000000e+00, %20 ]
  %34 = phi double [ %31, %28 ], [ %25, %23 ], [ %22, %20 ]
  store double %34, ptr %18, align 8, !tbaa !28
  %35 = getelementptr inbounds nuw i8, ptr %18, i64 8
  store double %33, ptr %35, align 8, !tbaa !28
  br label %36

36:                                               ; preds = %32, %13, %6
  ret void

37:                                               ; preds = %76, %11
  %38 = phi i64 [ 0, %11 ], [ %81, %76 ]
  %39 = mul i64 %38, %1
  %40 = getelementptr inbounds { double, double }, ptr %0, i64 %39
  %41 = mul i64 %38, %3
  switch i64 %4, label %64 [
    i64 2, label %.thread
    i64 1, label %.thread2
  ]

.thread:                                          ; preds = %37
  %42 = getelementptr inbounds { double, double }, ptr %2, i64 %41
  %43 = load double, ptr %42, align 8, !tbaa !28
  %44 = getelementptr inbounds nuw i8, ptr %42, i64 8
  %45 = load double, ptr %44, align 8, !tbaa !28
  store double %43, ptr %40, align 8, !tbaa !28
  %46 = getelementptr inbounds nuw i8, ptr %40, i64 8
  store double %45, ptr %46, align 8, !tbaa !28
  %47 = or disjoint i64 %38, 1
  %48 = mul i64 %47, %1
  %49 = getelementptr inbounds { double, double }, ptr %0, i64 %48
  %50 = mul i64 %47, %3
  %51 = getelementptr inbounds { double, double }, ptr %2, i64 %50
  %52 = load double, ptr %51, align 8, !tbaa !28
  %53 = getelementptr inbounds nuw i8, ptr %51, i64 8
  %54 = load double, ptr %53, align 8, !tbaa !28
  br label %76

.thread2:                                         ; preds = %37
  %55 = getelementptr inbounds double, ptr %2, i64 %41
  %56 = load double, ptr %55, align 8, !tbaa !28, !noalias !122
  store double %56, ptr %40, align 8, !tbaa !28
  %57 = getelementptr inbounds nuw i8, ptr %40, i64 8
  store double 0.000000e+00, ptr %57, align 8, !tbaa !28
  %58 = or disjoint i64 %38, 1
  %59 = mul i64 %58, %1
  %60 = getelementptr inbounds { double, double }, ptr %0, i64 %59
  %61 = mul i64 %58, %3
  %62 = getelementptr inbounds double, ptr %2, i64 %61
  %63 = load double, ptr %62, align 8, !tbaa !28, !noalias !122
  br label %76

64:                                               ; preds = %37
  %65 = getelementptr inbounds i64, ptr %2, i64 %41
  %66 = load i64, ptr %65, align 8, !tbaa !26, !noalias !122
  %67 = sitofp i64 %66 to double
  store double %67, ptr %40, align 8, !tbaa !28
  %68 = getelementptr inbounds nuw i8, ptr %40, i64 8
  store double 0.000000e+00, ptr %68, align 8, !tbaa !28
  %69 = or disjoint i64 %38, 1
  %70 = mul i64 %69, %1
  %71 = getelementptr inbounds { double, double }, ptr %0, i64 %70
  %72 = mul i64 %69, %3
  %73 = getelementptr inbounds i64, ptr %2, i64 %72
  %74 = load i64, ptr %73, align 8, !tbaa !26, !noalias !122
  %75 = sitofp i64 %74 to double
  br label %76

76:                                               ; preds = %64, %.thread, %.thread2
  %77 = phi ptr [ %71, %64 ], [ %49, %.thread ], [ %60, %.thread2 ]
  %78 = phi double [ 0.000000e+00, %64 ], [ %54, %.thread ], [ 0.000000e+00, %.thread2 ]
  %79 = phi double [ %75, %64 ], [ %52, %.thread ], [ %63, %.thread2 ]
  store double %79, ptr %77, align 8, !tbaa !28
  %80 = getelementptr inbounds nuw i8, ptr %77, i64 8
  store double %78, ptr %80, align 8, !tbaa !28
  %81 = add nuw i64 %38, 2
  %82 = icmp eq i64 %81, %12
  br i1 %82, label %13, label %37, !llvm.loop !53
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #5 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.122, ptr noundef nonnull @.str.98) #25
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.122, ptr noundef %0) #25
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.140)
  tail call void @exit(i32 noundef 1) #26
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #5 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.122, ptr noundef nonnull @.str.2.100) #25
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.122, ptr noundef %0) #25
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.122, ptr noundef nonnull @.str.3.101) #25
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.104, i64 noundef %1) #25
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.141)
  tail call void @exit(i32 noundef 1) #26
  unreachable
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define ptr @bucle_arc_retain(ptr returned captures(address_is_null, ret: address, provenance) %0) local_unnamed_addr #19 {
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
define internal void @buchar_string_arc_destructor(ptr noundef readonly captures(none) %0) #20 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !125
  tail call void @free(ptr noundef %3)
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local noundef nonnull ptr @buchar_string_from_literal(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #9 {
  %3 = load i32, ptr @kBucharStringTypeId, align 4, !tbaa !15
  %4 = icmp eq i32 %3, 0
  %count.i4.pre.i = load i32, ptr @bucle_arc_count, align 4
  br i1 %4, label %5, label %9

5:                                                ; preds = %2
  %6 = icmp ugt i32 %count.i4.pre.i, 63
  br i1 %6, label %registry_full.i.i, label %bucle_arc_register_type.exit.i

registry_full.i.i:                                ; preds = %5
  %7 = sext i32 %count.i4.pre.i to i64
  tail call void @bucle_rt_extent_error(ptr nonnull @.bucle_arc_site, i64 %7)
  unreachable

bucle_arc_register_type.exit.i:                   ; preds = %5
  %idx.i.i = zext nneg i32 %count.i4.pre.i to i64
  %slot.i.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i
  store ptr @kBucharStringDesc, ptr %slot.i.i, align 8
  %8 = add nuw nsw i32 %count.i4.pre.i, 1
  store i32 %8, ptr @bucle_arc_count, align 4
  store i32 %count.i4.pre.i, ptr @kBucharStringTypeId, align 4, !tbaa !15
  br label %9

9:                                                ; preds = %bucle_arc_register_type.exit.i, %2
  %count.i4.i = phi i32 [ %count.i4.pre.i, %2 ], [ %8, %bucle_arc_register_type.exit.i ]
  %10 = phi i32 [ %3, %2 ], [ %count.i4.pre.i, %bucle_arc_register_type.exit.i ]
  %11 = icmp eq i32 %10, 0
  %12 = icmp uge i32 %10, %count.i4.i
  %13 = or i1 %11, %12
  br i1 %13, label %bucle_arc_alloc.exit.thread.i, label %lookup.i.i

lookup.i.i:                                       ; preds = %9
  %idx.i5.i = sext i32 %10 to i64
  %slot.i6.i = getelementptr inbounds ptr, ptr @bucle_arc_registry, i64 %idx.i5.i
  %desc.i.i = load ptr, ptr %slot.i6.i, align 8
  %14 = icmp eq ptr %desc.i.i, null
  br i1 %14, label %bucle_arc_alloc.exit.thread.i, label %alloc.i.i

alloc.i.i:                                        ; preds = %lookup.i.i
  %szp.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i, i64 8
  %psize.i.i = load i64, ptr %szp.i.i, align 4
  %total.i.i = add i64 %psize.i.i, 16
  %hdr.i.i = tail call ptr @malloc(i64 %total.i.i)
  %15 = icmp eq ptr %hdr.i.i, null
  br i1 %15, label %bucle_arc_alloc.exit.thread.i, label %bucle_arc_alloc.exit.i

bucle_arc_alloc.exit.i:                           ; preds = %alloc.i.i
  store i64 1, ptr %hdr.i.i, align 4
  %16 = getelementptr inbounds nuw i8, ptr %hdr.i.i, i64 8
  store i32 %10, ptr %16, align 4
  %17 = getelementptr inbounds nuw i8, ptr %hdr.i.i, i64 12
  store i32 0, ptr %17, align 4
  %payload.i.i = getelementptr i8, ptr %hdr.i.i, i64 16
  %18 = icmp eq ptr %payload.i.i, null
  br i1 %18, label %bucle_arc_alloc.exit.thread.i, label %19

bucle_arc_alloc.exit.thread.i:                    ; preds = %bucle_arc_alloc.exit.i, %alloc.i.i, %lookup.i.i, %9
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.109) #25
  unreachable

19:                                               ; preds = %bucle_arc_alloc.exit.i
  %20 = getelementptr i8, ptr %hdr.i.i, i64 24
  store i64 %1, ptr %20, align 8, !tbaa !128
  %21 = add i64 %1, 1
  %22 = icmp slt i64 %21, 0
  br i1 %22, label %23, label %24

23:                                               ; preds = %19
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.109, i64 noundef %21) #25
  unreachable

24:                                               ; preds = %19
  %25 = tail call i64 @llvm.umax.i64(i64 %21, i64 1)
  %26 = tail call ptr @malloc(i64 noundef %25) #27
  %27 = icmp eq ptr %26, null
  br i1 %27, label %28, label %buchar_string_alloc.exit

28:                                               ; preds = %24
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.109) #25
  unreachable

buchar_string_alloc.exit:                         ; preds = %24
  %29 = getelementptr i8, ptr %hdr.i.i, i64 32
  store ptr %26, ptr %29, align 8, !tbaa !125
  store i8 0, ptr %26, align 1, !tbaa !129
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %26, ptr align 1 %0, i64 %1, i1 false)
  %30 = getelementptr inbounds i8, ptr %26, i64 %1
  store i8 0, ptr %30, align 1, !tbaa !129
  store i64 %1, ptr %payload.i.i, align 8, !tbaa !130
  ret ptr %payload.i.i
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i64 0, 2) i64 @buchar_string_eq(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #21 {
  %3 = load i64, ptr %0, align 8, !tbaa !130
  %4 = load i64, ptr %1, align 8, !tbaa !130
  %5 = icmp eq i64 %3, %4
  br i1 %5, label %6, label %14

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %8 = load ptr, ptr %7, align 8, !tbaa !125
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %10 = load ptr, ptr %9, align 8, !tbaa !125
  %11 = tail call i32 @memcmp(ptr noundef %8, ptr noundef %10, i64 noundef %3)
  %12 = icmp eq i32 %11, 0
  %13 = zext i1 %12 to i64
  br label %14

14:                                               ; preds = %2, %6
  %15 = phi i64 [ %13, %6 ], [ 0, %2 ]
  ret i64 %15
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_string_noeol(ptr noundef readonly captures(none) %0) local_unnamed_addr #3 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !125
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.122, ptr noundef %3) #25
  ret void
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i64 0, 2) i64 @buchar_variant_eq(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #21 {
  %3 = load i64, ptr %0, align 8, !tbaa !131
  %4 = load i64, ptr %1, align 8, !tbaa !131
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
  %9 = load i64, ptr %8, align 8, !tbaa !26
  %10 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %11 = load i64, ptr %10, align 8, !tbaa !26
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
  %33 = load i64, ptr %32, align 8, !tbaa !26
  %34 = inttoptr i64 %33 to ptr
  %35 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %36 = load i64, ptr %35, align 8, !tbaa !26
  %37 = inttoptr i64 %36 to ptr
  %38 = load i64, ptr %34, align 8, !tbaa !130
  %39 = load i64, ptr %37, align 8, !tbaa !130
  %40 = icmp eq i64 %38, %39
  br i1 %40, label %41, label %buchar_string_eq.exit

41:                                               ; preds = %31
  %42 = getelementptr inbounds nuw i8, ptr %34, i64 16
  %43 = load ptr, ptr %42, align 8, !tbaa !125
  %44 = getelementptr inbounds nuw i8, ptr %37, i64 16
  %45 = load ptr, ptr %44, align 8, !tbaa !125
  %46 = tail call i32 @memcmp(ptr noundef %43, ptr noundef %45, i64 noundef %38)
  %47 = icmp eq i32 %46, 0
  br label %buchar_string_eq.exit

buchar_string_eq.exit:                            ; preds = %41, %31, %6, %19, %25, %2, %13, %7
  %.shrunk = phi i1 [ false, %6 ], [ %30, %25 ], [ %12, %7 ], [ %18, %13 ], [ false, %2 ], [ false, %19 ], [ %47, %41 ], [ false, %31 ]
  %48 = zext i1 %.shrunk to i64
  ret i64 %48
}

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #22

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #22

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.copysign.f64(double, double) #23

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #24

attributes #0 = { uwtable }
attributes #1 = { nofree nounwind uwtable }
attributes #2 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #3 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #4 = { nofree noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #5 = { cold nofree noreturn nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #6 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #7 = { nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #8 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #9 = { nofree nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #10 = { mustprogress nofree nounwind willreturn memory(readwrite, argmem: none, target_mem0: none, target_mem1: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #11 = { mustprogress nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write) }
attributes #12 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #13 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #14 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #15 = { mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #16 = { mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem0: none, target_mem1: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #17 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: read) "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #18 = { nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #19 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable }
attributes #20 = { mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #21 = { mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #22 = { nofree nounwind }
attributes #23 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #24 = { nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #25 = { nounwind }
attributes #26 = { cold noreturn nounwind }
attributes #27 = { allocsize(0) }

!llvm.dbg.cu = !{!0, !2, !4, !6, !8, !10, !12}
!llvm.ident = !{!14}
!llvm.errno.tbaa = !{!15}
!llvm.module.flags = !{!19, !20, !21, !22, !23}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "languages/buchar/runtime\\buchar_rt.c", directory: ".")
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "languages/buchar/runtime\\buchar_complex_rt.c", directory: ".")
!4 = distinct !DICompileUnit(language: DW_LANG_C11, file: !5, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!5 = !DIFile(filename: "languages/buchar/runtime\\buchar_collections_rt.c", directory: ".")
!6 = distinct !DICompileUnit(language: DW_LANG_C11, file: !7, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!7 = !DIFile(filename: "languages/buchar/lowering/runtime\\buchar_linalg_rt.c", directory: ".")
!8 = distinct !DICompileUnit(language: DW_LANG_C11, file: !9, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!9 = !DIFile(filename: "src/compiler/backend/runtime/fragments\\bucle_oom_rt.c", directory: ".")
!10 = distinct !DICompileUnit(language: DW_LANG_C11, file: !11, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!11 = !DIFile(filename: "languages/buchar/runtime\\buchar_string_rt.c", directory: ".")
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
!24 = !{!25, !25, i64 0}
!25 = !{!"any pointer", !17, i64 0}
!26 = !{!27, !27, i64 0}
!27 = !{!"long long", !17, i64 0}
!28 = !{!29, !29, i64 0}
!29 = !{!"double", !17, i64 0}
!30 = !{!31}
!31 = distinct !{!31, !32, !"buchar_linalg_load_number: argument 0"}
!32 = distinct !{!32, !"buchar_linalg_load_number"}
!33 = distinct !{!33, !34}
!34 = !{!"llvm.loop.mustprogress"}
!35 = !{!36}
!36 = distinct !{!36, !37, !"buchar_linalg_load_number: argument 0"}
!37 = distinct !{!37, !"buchar_linalg_load_number"}
!38 = distinct !{!38, !34}
!39 = distinct !{!39, !34}
!40 = !{!41}
!41 = distinct !{!41, !42, !"buchar_linalg_load_number: argument 0"}
!42 = distinct !{!42, !"buchar_linalg_load_number"}
!43 = distinct !{!43, !34}
!44 = !{!45}
!45 = distinct !{!45, !46, !"buchar_linalg_load_number: argument 0"}
!46 = distinct !{!46, !"buchar_linalg_load_number"}
!47 = !{!48}
!48 = distinct !{!48, !49, !"buchar_linalg_load_number: argument 0"}
!49 = distinct !{!49, !"buchar_linalg_load_number"}
!50 = !{!51}
!51 = distinct !{!51, !52, !"buchar_linalg_load_number: argument 0"}
!52 = distinct !{!52, !"buchar_linalg_load_number"}
!53 = distinct !{!53, !34}
!54 = !{!55}
!55 = distinct !{!55, !56, !"buchar_linalg_load_number: argument 0"}
!56 = distinct !{!56, !"buchar_linalg_load_number"}
!57 = !{!58}
!58 = distinct !{!58, !59, !"buchar_linalg_load_number: argument 0"}
!59 = distinct !{!59, !"buchar_linalg_load_number"}
!60 = distinct !{!60, !34}
!61 = !{!62}
!62 = distinct !{!62, !63, !"buchar_linalg_load_number: argument 0"}
!63 = distinct !{!63, !"buchar_linalg_load_number"}
!64 = distinct !{!64, !34}
!65 = !{!66}
!66 = distinct !{!66, !67, !"buchar_linalg_load_number: argument 0"}
!67 = distinct !{!67, !"buchar_linalg_load_number"}
!68 = distinct !{!68, !69}
!69 = !{!"llvm.loop.unroll.disable"}
!70 = distinct !{!70, !34, !71, !72}
!71 = !{!"llvm.loop.isvectorized", i32 1}
!72 = !{!"llvm.loop.unroll.runtime.disable"}
!73 = distinct !{!73, !34}
!74 = distinct !{!74, !34, !71}
!75 = !{!76}
!76 = distinct !{!76, !77, !"buchar_linalg_load_number: argument 0"}
!77 = distinct !{!77, !"buchar_linalg_load_number"}
!78 = !{!79}
!79 = distinct !{!79, !80, !"buchar_linalg_load_number: argument 0"}
!80 = distinct !{!80, !"buchar_linalg_load_number"}
!81 = !{!82}
!82 = distinct !{!82, !83, !"buchar_linalg_load_number: argument 0"}
!83 = distinct !{!83, !"buchar_linalg_load_number"}
!84 = !{!85}
!85 = distinct !{!85, !86, !"buchar_linalg_load_number: argument 0"}
!86 = distinct !{!86, !"buchar_linalg_load_number"}
!87 = !{!88}
!88 = distinct !{!88, !89, !"buchar_linalg_load_number: argument 0"}
!89 = distinct !{!89, !"buchar_linalg_load_number"}
!90 = !{!91}
!91 = distinct !{!91, !92, !"buchar_linalg_load_number: argument 0"}
!92 = distinct !{!92, !"buchar_linalg_load_number"}
!93 = !{!94}
!94 = distinct !{!94, !95, !"buchar_linalg_load_number: argument 0"}
!95 = distinct !{!95, !"buchar_linalg_load_number"}
!96 = !{!97}
!97 = distinct !{!97, !98, !"buchar_linalg_load_number: argument 0"}
!98 = distinct !{!98, !"buchar_linalg_load_number"}
!99 = !{!100}
!100 = distinct !{!100, !101, !"buchar_linalg_load_number: argument 0"}
!101 = distinct !{!101, !"buchar_linalg_load_number"}
!102 = !{!103}
!103 = distinct !{!103, !104, !"buchar_linalg_load_number: argument 0"}
!104 = distinct !{!104, !"buchar_linalg_load_number"}
!105 = !{!106}
!106 = distinct !{!106, !107, !"buchar_linalg_load_number: argument 0"}
!107 = distinct !{!107, !"buchar_linalg_load_number"}
!108 = !{!109}
!109 = distinct !{!109, !110, !"buchar_linalg_load_number: argument 0"}
!110 = distinct !{!110, !"buchar_linalg_load_number"}
!111 = !{!112}
!112 = distinct !{!112, !113, !"buchar_linalg_load_number: argument 0"}
!113 = distinct !{!113, !"buchar_linalg_load_number"}
!114 = !{!115}
!115 = distinct !{!115, !116, !"buchar_linalg_load_number: argument 0"}
!116 = distinct !{!116, !"buchar_linalg_load_number"}
!117 = distinct !{!117, !34, !71, !72}
!118 = !{!"branch_weights", i32 4, i32 12}
!119 = distinct !{!119, !34, !71, !72}
!120 = distinct !{!120, !69}
!121 = distinct !{!121, !34, !71}
!122 = !{!123}
!123 = distinct !{!123, !124, !"buchar_linalg_load_number: argument 0"}
!124 = distinct !{!124, !"buchar_linalg_load_number"}
!125 = !{!126, !127, i64 16}
!126 = !{!"BucleString", !27, i64 0, !27, i64 8, !127, i64 16}
!127 = !{!"p1 omnipotent char", !25, i64 0}
!128 = !{!126, !27, i64 8}
!129 = !{!17, !17, i64 0}
!130 = !{!126, !27, i64 0}
!131 = !{!132, !27, i64 0}
!132 = !{!"BucharVariant", !27, i64 0, !17, i64 8}
