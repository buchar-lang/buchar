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
@.str.lit.75 = private unnamed_addr constant [9 x i8] c"hadamard\00", align 1
@.str.lit.262 = private unnamed_addr constant [11 x i8] c"scale_into\00", align 1
@.str.lit.293 = private unnamed_addr constant [12 x i8] c"divide_into\00", align 1
@.str.lit.329 = private unnamed_addr constant [14 x i8] c"hadamard_into\00", align 1
@.str.lit.382 = private unnamed_addr constant [10 x i8] c"copy_into\00", align 1
@.str.lit.422 = private unnamed_addr constant [11 x i8] c"axpby_into\00", align 1
@.str.lit.588 = private unnamed_addr constant [4 x i8] c"dot\00", align 1
@.str.lit.589 = private unnamed_addr constant [15 x i8] c"second operand\00", align 1
@.str.lit.637 = private unnamed_addr constant [5 x i8] c"axpy\00", align 1
@.str.lit.638 = private unnamed_addr constant [12 x i8] c"destination\00", align 1
@.str.17 = private unnamed_addr constant [3 x i8] c"' \00", align 1
@.str.18 = private unnamed_addr constant [9 x i8] c" length \00", align 1
@.str.19 = private unnamed_addr constant [37 x i8] c" does not match the required length \00", align 1
@.str.1.41 = private unnamed_addr constant [3 x i8] c"%g\00", align 1
@.str.2.42 = private unnamed_addr constant [4 x i8] c"%+g\00", align 1
@kBucharDynArrayTypeId = internal unnamed_addr global i32 0, align 4
@kBucharDynArrayDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str.46, i64 48, ptr @buchar_dynarray_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str.46 = private unnamed_addr constant [9 x i8] c"dynarray\00", align 1
@.str.2.48 = private unnamed_addr constant [16 x i8] c"dynarray index \00", align 1
@.str.3.49 = private unnamed_addr constant [19 x i8] c" out of range [0, \00", align 1
@.str.102 = private unnamed_addr constant [34 x i8] c"runtime error: out of memory in '\00", align 1
@.str.2.104 = private unnamed_addr constant [17 x i8] c"runtime error: '\00", align 1
@.str.3.105 = private unnamed_addr constant [15 x i8] c"' cannot hold \00", align 1
@.str.6.108 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@kBucharStringTypeId = internal unnamed_addr global i32 0, align 4
@kBucharStringDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str.113, i64 24, ptr @buchar_string_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str.113 = private unnamed_addr constant [7 x i8] c"string\00", align 1
@.str.13.126 = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat
@.bucle_arc_site = private unnamed_addr constant [18 x i8] c"ARC type registry\00", align 1
@str = private unnamed_addr constant [2 x i8] c")\00", align 1
@str.144 = private unnamed_addr constant [2 x i8] c"'\00", align 1
@str.145 = private unnamed_addr constant [10 x i8] c" elements\00", align 1

; Function Attrs: uwtable
define noundef i64 @main() local_unnamed_addr #0 {
entry:
  store ptr null, ptr @__bucle.src.8.integers, align 8
  store ptr null, ptr @__bucle.src.5.reals, align 8
  store ptr null, ptr @__bucle.src.6.values, align 8
  store ptr null, ptr @__bucle.src.11.elementwise, align 8
  store ptr null, ptr @__bucle.src.6.scaled, align 8
  store ptr null, ptr @__bucle.src.7.divided, align 8
  store ptr null, ptr @__bucle.src.11.destination, align 8
  store ptr null, ptr @__bucle.src.7.backing, align 8
  store ptr null, ptr @__bucle.src.4.twos, align 8
  %0 = tail call ptr @buchar_dynarray_new(i64 1, i64 8)
  %1 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %2 = load ptr, ptr %1, align 8, !tbaa !24
  store i64 3, ptr %2, align 8, !tbaa !29
  tail call void @buchar_dynarray_commit(ptr nonnull %0)
  %3 = load ptr, ptr %0, align 8, !tbaa !30
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 32
  store i64 1, ptr %3, align 4
  %5 = load ptr, ptr %0, align 8, !tbaa !30
  %6 = load i64, ptr %4, align 8, !tbaa !31
  %7 = getelementptr inbounds i8, ptr %5, i64 %6
  store i64 2, ptr %7, align 4
  %8 = load ptr, ptr %0, align 8, !tbaa !30
  %9 = load i64, ptr %4, align 8, !tbaa !31
  %10 = shl i64 %9, 1
  %11 = getelementptr inbounds i8, ptr %8, i64 %10
  store i64 3, ptr %11, align 4
  store ptr %0, ptr @__bucle.src.8.integers, align 8
  %12 = tail call ptr @buchar_dynarray_new(i64 1, i64 8)
  %13 = getelementptr inbounds nuw i8, ptr %12, i64 8
  %14 = load ptr, ptr %13, align 8, !tbaa !24
  store i64 3, ptr %14, align 8, !tbaa !29
  tail call void @buchar_dynarray_commit(ptr nonnull %12)
  %15 = load ptr, ptr %12, align 8, !tbaa !30
  %16 = getelementptr inbounds nuw i8, ptr %12, i64 32
  store double 5.000000e-01, ptr %15, align 8
  %17 = load ptr, ptr %12, align 8, !tbaa !30
  %18 = load i64, ptr %16, align 8, !tbaa !31
  %19 = getelementptr inbounds i8, ptr %17, i64 %18
  store double 1.500000e+00, ptr %19, align 8
  %20 = load ptr, ptr %12, align 8, !tbaa !30
  %21 = load i64, ptr %16, align 8, !tbaa !31
  %22 = shl i64 %21, 1
  %23 = getelementptr inbounds i8, ptr %20, i64 %22
  store double 2.500000e+00, ptr %23, align 8
  store ptr %12, ptr @__bucle.src.5.reals, align 8
  %24 = tail call ptr @buchar_dynarray_new(i64 1, i64 16)
  %25 = getelementptr inbounds nuw i8, ptr %24, i64 8
  %26 = load ptr, ptr %25, align 8, !tbaa !24
  store i64 3, ptr %26, align 8, !tbaa !29
  tail call void @buchar_dynarray_commit(ptr nonnull %24)
  %27 = load ptr, ptr %24, align 8, !tbaa !30
  %28 = getelementptr inbounds nuw i8, ptr %24, i64 32
  store double 1.000000e+00, ptr %27, align 8
  %.repack60 = getelementptr inbounds nuw i8, ptr %27, i64 8
  store double 1.000000e+00, ptr %.repack60, align 8
  %29 = load ptr, ptr %24, align 8, !tbaa !30
  %30 = load i64, ptr %28, align 8, !tbaa !31
  %31 = getelementptr inbounds i8, ptr %29, i64 %30
  store double 2.000000e+00, ptr %31, align 8
  %.repack61 = getelementptr inbounds nuw i8, ptr %31, i64 8
  store double -1.000000e+00, ptr %.repack61, align 8
  %32 = load ptr, ptr %24, align 8, !tbaa !30
  %33 = load i64, ptr %28, align 8, !tbaa !31
  %34 = shl i64 %33, 1
  %35 = getelementptr inbounds i8, ptr %32, i64 %34
  store double 0.000000e+00, ptr %35, align 8
  %.repack62 = getelementptr inbounds nuw i8, ptr %35, i64 8
  store double 1.000000e+00, ptr %.repack62, align 8
  store ptr %24, ptr @__bucle.src.6.values, align 8
  %36 = load ptr, ptr @__bucle.src.5.reals, align 8
  %37 = getelementptr inbounds nuw i8, ptr %36, i64 8
  %38 = load ptr, ptr %37, align 8, !tbaa !24
  %39 = load i64, ptr %38, align 8, !tbaa !29
  %40 = load ptr, ptr %25, align 8, !tbaa !24
  %41 = load i64, ptr %40, align 8, !tbaa !29
  %.not = icmp eq i64 %41, %39
  br i1 %.not, label %linalg.extent.ok1, label %linalg.extent.err0

linalg.extent.err0:                               ; preds = %entry
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.75, ptr nonnull @.str.lit.589, i64 %39, i64 %41)
  unreachable

linalg.extent.ok1:                                ; preds = %entry
  %42 = tail call ptr @buchar_dynarray_new(i64 1, i64 16)
  %43 = getelementptr inbounds nuw i8, ptr %42, i64 8
  %44 = load ptr, ptr %43, align 8, !tbaa !24
  store i64 %39, ptr %44, align 8, !tbaa !29
  tail call void @buchar_dynarray_commit(ptr nonnull %42)
  %45 = load ptr, ptr %42, align 8, !tbaa !30
  %46 = load ptr, ptr %36, align 8, !tbaa !30
  %47 = load ptr, ptr %24, align 8, !tbaa !30
  %48 = icmp sgt i64 %39, 0
  br i1 %48, label %.preheader.i, label %buchar_linalg_hadamard_c128.exit

.preheader.i:                                     ; preds = %linalg.extent.ok1, %.preheader.i
  %49 = phi i64 [ %64, %.preheader.i ], [ 0, %linalg.extent.ok1 ]
  %50 = getelementptr inbounds nuw { double, double }, ptr %45, i64 %49
  %51 = getelementptr inbounds nuw double, ptr %46, i64 %49
  %52 = load double, ptr %51, align 8, !tbaa !32, !noalias !34
  %53 = getelementptr inbounds nuw { double, double }, ptr %47, i64 %49
  %54 = load double, ptr %53, align 8, !tbaa !32
  %55 = getelementptr inbounds nuw i8, ptr %53, i64 8
  %56 = load double, ptr %55, align 8, !tbaa !32
  %57 = fmul double %52, %54
  %58 = fmul double %56, 0.000000e+00
  %59 = fsub double %57, %58
  %60 = fmul double %52, %56
  %61 = fmul double %54, 0.000000e+00
  %62 = fadd double %61, %60
  store double %59, ptr %50, align 8, !tbaa !32
  %63 = getelementptr inbounds nuw i8, ptr %50, i64 8
  store double %62, ptr %63, align 8, !tbaa !32
  %64 = add nuw nsw i64 %49, 1
  %65 = icmp eq i64 %64, %39
  br i1 %65, label %buchar_linalg_hadamard_c128.exit, label %.preheader.i, !llvm.loop !37

buchar_linalg_hadamard_c128.exit:                 ; preds = %.preheader.i, %linalg.extent.ok1
  store ptr %42, ptr @__bucle.src.11.elementwise, align 8
  %66 = load ptr, ptr @__bucle.src.8.integers, align 8
  %67 = getelementptr inbounds nuw i8, ptr %66, i64 8
  %68 = load ptr, ptr %67, align 8, !tbaa !24
  %69 = load i64, ptr %68, align 8, !tbaa !29
  %70 = tail call ptr @buchar_dynarray_new(i64 1, i64 16)
  %71 = getelementptr inbounds nuw i8, ptr %70, i64 8
  %72 = load ptr, ptr %71, align 8, !tbaa !24
  store i64 %69, ptr %72, align 8, !tbaa !29
  tail call void @buchar_dynarray_commit(ptr nonnull %70)
  %73 = load ptr, ptr %70, align 8, !tbaa !30
  %74 = load ptr, ptr %66, align 8, !tbaa !30
  %75 = icmp sgt i64 %69, 0
  br i1 %75, label %76, label %buchar_linalg_scale_c128.exit

76:                                               ; preds = %buchar_linalg_hadamard_c128.exit
  %77 = and i64 %69, 1
  %78 = icmp eq i64 %69, 1
  br i1 %78, label %83, label %79

79:                                               ; preds = %76
  %80 = and i64 %69, 9223372036854775806
  br label %91

81:                                               ; preds = %91
  %82 = icmp eq i64 %77, 0
  br i1 %82, label %buchar_linalg_scale_c128.exit, label %83

83:                                               ; preds = %81, %76
  %84 = phi i64 [ 0, %76 ], [ %80, %81 ]
  %85 = getelementptr inbounds nuw { double, double }, ptr %73, i64 %84
  %86 = getelementptr inbounds nuw i64, ptr %74, i64 %84
  %87 = load i64, ptr %86, align 8, !tbaa !29, !noalias !39
  %88 = sitofp i64 %87 to double
  %89 = tail call double @llvm.copysign.f64(double 0.000000e+00, double %88)
  store double %89, ptr %85, align 8, !tbaa !32
  %90 = getelementptr inbounds nuw i8, ptr %85, i64 8
  store double %88, ptr %90, align 8, !tbaa !32
  br label %buchar_linalg_scale_c128.exit

91:                                               ; preds = %91, %79
  %92 = phi i64 [ 0, %79 ], [ %106, %91 ]
  %93 = getelementptr inbounds { double, double }, ptr %73, i64 %92
  %94 = getelementptr inbounds i64, ptr %74, i64 %92
  %95 = load i64, ptr %94, align 8, !tbaa !29, !noalias !39
  %96 = sitofp i64 %95 to double
  %97 = tail call double @llvm.copysign.f64(double 0.000000e+00, double %96)
  store double %97, ptr %93, align 8, !tbaa !32
  %98 = getelementptr inbounds nuw i8, ptr %93, i64 8
  store double %96, ptr %98, align 8, !tbaa !32
  %99 = or disjoint i64 %92, 1
  %100 = getelementptr inbounds { double, double }, ptr %73, i64 %99
  %101 = getelementptr inbounds i64, ptr %74, i64 %99
  %102 = load i64, ptr %101, align 8, !tbaa !29, !noalias !39
  %103 = sitofp i64 %102 to double
  %104 = tail call double @llvm.copysign.f64(double 0.000000e+00, double %103)
  store double %104, ptr %100, align 8, !tbaa !32
  %105 = getelementptr inbounds nuw i8, ptr %100, i64 8
  store double %103, ptr %105, align 8, !tbaa !32
  %106 = add nuw i64 %92, 2
  %107 = icmp eq i64 %106, %80
  br i1 %107, label %81, label %91, !llvm.loop !42

buchar_linalg_scale_c128.exit:                    ; preds = %buchar_linalg_hadamard_c128.exit, %81, %83
  store ptr %70, ptr @__bucle.src.6.scaled, align 8
  %108 = load ptr, ptr @__bucle.src.6.values, align 8
  %109 = getelementptr inbounds nuw i8, ptr %108, i64 8
  %110 = load ptr, ptr %109, align 8, !tbaa !24
  %111 = load i64, ptr %110, align 8, !tbaa !29
  %112 = tail call ptr @buchar_dynarray_new(i64 1, i64 16)
  %113 = getelementptr inbounds nuw i8, ptr %112, i64 8
  %114 = load ptr, ptr %113, align 8, !tbaa !24
  store i64 %111, ptr %114, align 8, !tbaa !29
  tail call void @buchar_dynarray_commit(ptr nonnull %112)
  %115 = load ptr, ptr %112, align 8, !tbaa !30
  %116 = load ptr, ptr %108, align 8, !tbaa !30
  %117 = icmp sgt i64 %111, 0
  br i1 %117, label %.preheader389, label %buchar_linalg_divide_c128.exit

.preheader389:                                    ; preds = %buchar_linalg_scale_c128.exit, %.preheader389
  %118 = phi i64 [ %129, %.preheader389 ], [ 0, %buchar_linalg_scale_c128.exit ]
  %119 = getelementptr inbounds nuw { double, double }, ptr %115, i64 %118
  %120 = getelementptr inbounds nuw { double, double }, ptr %116, i64 %118
  %121 = getelementptr inbounds nuw i8, ptr %120, i64 8
  %122 = load double, ptr %121, align 8, !tbaa !32
  %123 = load double, ptr %120, align 8, !tbaa !32
  %124 = fsub double %122, %123
  %125 = fadd double %122, %123
  %126 = insertelement <2 x double> poison, double %125, i64 0
  %127 = insertelement <2 x double> %126, double %124, i64 1
  %128 = fmul <2 x double> %127, splat (double 5.000000e-01)
  store <2 x double> %128, ptr %119, align 8, !tbaa !32
  %129 = add nuw nsw i64 %118, 1
  %130 = icmp eq i64 %129, %111
  br i1 %130, label %buchar_linalg_divide_c128.exit, label %.preheader389, !llvm.loop !43

buchar_linalg_divide_c128.exit:                   ; preds = %.preheader389, %buchar_linalg_scale_c128.exit
  store ptr %112, ptr @__bucle.src.7.divided, align 8
  %131 = load ptr, ptr @__bucle.src.11.elementwise, align 8
  %132 = getelementptr inbounds nuw i8, ptr %131, i64 8
  %133 = load ptr, ptr %132, align 8, !tbaa !24
  %134 = load i64, ptr %133, align 8, !tbaa !29
  %135 = icmp sgt i64 %134, 0
  br i1 %135, label %buchar_dynarray_addr1.exit, label %136

136:                                              ; preds = %buchar_linalg_divide_c128.exit
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 0, i64 noundef %134)
  unreachable

buchar_dynarray_addr1.exit:                       ; preds = %buchar_linalg_divide_c128.exit
  %137 = load ptr, ptr %131, align 8, !tbaa !30
  %.unpack = load double, ptr %137, align 8
  %.elt69 = getelementptr inbounds nuw i8, ptr %137, i64 8
  %.unpack70 = load double, ptr %.elt69, align 8
  %138 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack) #27
  %139 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack70) #27
  %putchar.i = tail call i32 @putchar(i32 105)
  %putchar.i203 = tail call i32 @putchar(i32 10)
  %140 = load ptr, ptr @__bucle.src.11.elementwise, align 8
  %141 = getelementptr inbounds nuw i8, ptr %140, i64 8
  %142 = load ptr, ptr %141, align 8, !tbaa !24
  %143 = load i64, ptr %142, align 8, !tbaa !29
  %144 = icmp sgt i64 %143, 2
  br i1 %144, label %buchar_dynarray_addr1.exit204, label %145

145:                                              ; preds = %buchar_dynarray_addr1.exit
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 2, i64 noundef %143)
  unreachable

buchar_dynarray_addr1.exit204:                    ; preds = %buchar_dynarray_addr1.exit
  %146 = load ptr, ptr %140, align 8, !tbaa !30
  %147 = getelementptr inbounds nuw i8, ptr %140, i64 32
  %148 = load i64, ptr %147, align 8, !tbaa !31
  %149 = shl i64 %148, 1
  %150 = getelementptr inbounds i8, ptr %146, i64 %149
  %.unpack73 = load double, ptr %150, align 8
  %.elt74 = getelementptr inbounds nuw i8, ptr %150, i64 8
  %.unpack75 = load double, ptr %.elt74, align 8
  %151 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack73) #27
  %152 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack75) #27
  %putchar.i205 = tail call i32 @putchar(i32 105)
  %putchar.i206 = tail call i32 @putchar(i32 10)
  %153 = load ptr, ptr @__bucle.src.6.scaled, align 8
  %154 = getelementptr inbounds nuw i8, ptr %153, i64 8
  %155 = load ptr, ptr %154, align 8, !tbaa !24
  %156 = load i64, ptr %155, align 8, !tbaa !29
  %157 = icmp sgt i64 %156, 2
  br i1 %157, label %buchar_dynarray_addr1.exit207, label %158

158:                                              ; preds = %buchar_dynarray_addr1.exit204
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 2, i64 noundef %156)
  unreachable

buchar_dynarray_addr1.exit207:                    ; preds = %buchar_dynarray_addr1.exit204
  %159 = load ptr, ptr %153, align 8, !tbaa !30
  %160 = getelementptr inbounds nuw i8, ptr %153, i64 32
  %161 = load i64, ptr %160, align 8, !tbaa !31
  %162 = shl i64 %161, 1
  %163 = getelementptr inbounds i8, ptr %159, i64 %162
  %.unpack78 = load double, ptr %163, align 8
  %.elt79 = getelementptr inbounds nuw i8, ptr %163, i64 8
  %.unpack80 = load double, ptr %.elt79, align 8
  %164 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack78) #27
  %165 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack80) #27
  %putchar.i208 = tail call i32 @putchar(i32 105)
  %putchar.i209 = tail call i32 @putchar(i32 10)
  %166 = load ptr, ptr @__bucle.src.7.divided, align 8
  %167 = getelementptr inbounds nuw i8, ptr %166, i64 8
  %168 = load ptr, ptr %167, align 8, !tbaa !24
  %169 = load i64, ptr %168, align 8, !tbaa !29
  %170 = icmp sgt i64 %169, 0
  br i1 %170, label %buchar_dynarray_addr1.exit210, label %171

171:                                              ; preds = %buchar_dynarray_addr1.exit207
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 0, i64 noundef %169)
  unreachable

buchar_dynarray_addr1.exit210:                    ; preds = %buchar_dynarray_addr1.exit207
  %172 = load ptr, ptr %166, align 8, !tbaa !30
  %.unpack83 = load double, ptr %172, align 8
  %.elt84 = getelementptr inbounds nuw i8, ptr %172, i64 8
  %.unpack85 = load double, ptr %.elt84, align 8
  %173 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack83) #27
  %174 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack85) #27
  %putchar.i211 = tail call i32 @putchar(i32 105)
  %putchar.i212 = tail call i32 @putchar(i32 10)
  %175 = tail call ptr @buchar_dynarray_new(i64 1, i64 16)
  %176 = getelementptr inbounds nuw i8, ptr %175, i64 8
  %177 = load ptr, ptr %176, align 8, !tbaa !24
  store i64 3, ptr %177, align 8, !tbaa !29
  tail call void @buchar_dynarray_commit(ptr nonnull %175)
  %178 = load ptr, ptr %175, align 8, !tbaa !30
  %179 = getelementptr inbounds nuw i8, ptr %175, i64 32
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %178, i8 0, i64 16, i1 false)
  %180 = load ptr, ptr %175, align 8, !tbaa !30
  %181 = load i64, ptr %179, align 8, !tbaa !31
  %182 = getelementptr inbounds i8, ptr %180, i64 %181
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %182, i8 0, i64 16, i1 false)
  %183 = load ptr, ptr %175, align 8, !tbaa !30
  %184 = load i64, ptr %179, align 8, !tbaa !31
  %185 = shl i64 %184, 1
  %186 = getelementptr inbounds i8, ptr %183, i64 %185
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %186, i8 0, i64 16, i1 false)
  store ptr %175, ptr @__bucle.src.11.destination, align 8
  %187 = load ptr, ptr @__bucle.src.8.integers, align 8
  %188 = getelementptr inbounds nuw i8, ptr %187, i64 8
  %189 = load ptr, ptr %188, align 8, !tbaa !24
  %190 = load i64, ptr %189, align 8, !tbaa !29
  %191 = load ptr, ptr %176, align 8, !tbaa !24
  %192 = load i64, ptr %191, align 8, !tbaa !29
  %.not103 = icmp eq i64 %192, %190
  br i1 %.not103, label %linalg.extent.ok3, label %linalg.extent.err2

linalg.extent.err2:                               ; preds = %buchar_dynarray_addr1.exit210
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.637, ptr nonnull @.str.lit.638, i64 %190, i64 %192)
  unreachable

linalg.extent.ok3:                                ; preds = %buchar_dynarray_addr1.exit210
  %193 = alloca { double, double }, align 16
  store double 0.000000e+00, ptr %193, align 16
  %.repack104 = getelementptr inbounds nuw i8, ptr %193, i64 8
  store double 1.000000e+00, ptr %.repack104, align 8
  %194 = load ptr, ptr %175, align 8, !tbaa !30
  %195 = load ptr, ptr %187, align 8, !tbaa !30
  %196 = load <2 x double>, ptr %193, align 16, !tbaa !32
  %197 = icmp sgt i64 %190, 0
  br i1 %197, label %.preheader388, label %buchar_linalg_axpy_c128.exit.thread

.preheader388:                                    ; preds = %linalg.extent.ok3
  %198 = fmul <2 x double> %196, zeroinitializer
  %199 = shufflevector <2 x double> %198, <2 x double> poison, <2 x i32> <i32 1, i32 0>
  br label %200

200:                                              ; preds = %.preheader388, %200
  %201 = phi i64 [ %214, %200 ], [ 0, %.preheader388 ]
  %202 = getelementptr inbounds nuw { double, double }, ptr %194, i64 %201
  %203 = getelementptr inbounds nuw i64, ptr %195, i64 %201
  %204 = load i64, ptr %203, align 8, !tbaa !29, !noalias !44
  %205 = sitofp i64 %204 to double
  %206 = insertelement <2 x double> poison, double %205, i64 0
  %207 = shufflevector <2 x double> %206, <2 x double> poison, <2 x i32> zeroinitializer
  %208 = fmul <2 x double> %196, %207
  %209 = fsub <2 x double> %208, %199
  %210 = fadd <2 x double> %199, %208
  %211 = shufflevector <2 x double> %209, <2 x double> %210, <2 x i32> <i32 0, i32 3>
  %212 = load <2 x double>, ptr %202, align 8, !tbaa !32
  %213 = fadd <2 x double> %212, %211
  store <2 x double> %213, ptr %202, align 8, !tbaa !32
  %214 = add nuw nsw i64 %201, 1
  %215 = icmp eq i64 %214, %190
  br i1 %215, label %buchar_linalg_axpy_c128.exit, label %200, !llvm.loop !47

buchar_linalg_axpy_c128.exit:                     ; preds = %200
  %216 = icmp samesign ugt i64 %190, 2
  br i1 %216, label %buchar_dynarray_addr1.exit213, label %buchar_linalg_axpy_c128.exit.thread

buchar_linalg_axpy_c128.exit.thread:              ; preds = %linalg.extent.ok3, %buchar_linalg_axpy_c128.exit
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 2, i64 noundef %190)
  unreachable

buchar_dynarray_addr1.exit213:                    ; preds = %buchar_linalg_axpy_c128.exit
  %217 = load i64, ptr %179, align 8, !tbaa !31
  %218 = shl i64 %217, 1
  %219 = getelementptr inbounds i8, ptr %194, i64 %218
  %.unpack106 = load double, ptr %219, align 8
  %.elt107 = getelementptr inbounds nuw i8, ptr %219, i64 8
  %.unpack108 = load double, ptr %.elt107, align 8
  %220 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack106) #27
  %221 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack108) #27
  %putchar.i214 = tail call i32 @putchar(i32 105)
  %putchar.i215 = tail call i32 @putchar(i32 10)
  %222 = load ptr, ptr @__bucle.src.5.reals, align 8
  %223 = load ptr, ptr @__bucle.src.11.destination, align 8
  %224 = getelementptr inbounds nuw i8, ptr %222, i64 8
  %225 = load ptr, ptr %224, align 8, !tbaa !24
  %226 = load i64, ptr %225, align 8, !tbaa !29
  %227 = getelementptr inbounds nuw i8, ptr %223, i64 8
  %228 = load ptr, ptr %227, align 8, !tbaa !24
  %229 = load i64, ptr %228, align 8, !tbaa !29
  %.not114 = icmp eq i64 %229, %226
  br i1 %.not114, label %linalg.extent.ok5, label %linalg.extent.err4

linalg.extent.err4:                               ; preds = %buchar_dynarray_addr1.exit213
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.262, ptr nonnull @.str.lit.638, i64 %226, i64 %229)
  unreachable

linalg.extent.ok5:                                ; preds = %buchar_dynarray_addr1.exit213
  %230 = load ptr, ptr %223, align 8, !tbaa !30
  %231 = load ptr, ptr %222, align 8, !tbaa !30
  %232 = icmp sgt i64 %226, 0
  br i1 %232, label %233, label %buchar_linalg_scale_c128.exit216

233:                                              ; preds = %linalg.extent.ok5
  %234 = and i64 %226, 1
  %235 = icmp eq i64 %226, 1
  br i1 %235, label %240, label %236

236:                                              ; preds = %233
  %237 = and i64 %226, 9223372036854775806
  br label %248

238:                                              ; preds = %248
  %239 = icmp eq i64 %234, 0
  br i1 %239, label %buchar_linalg_scale_c128.exit216, label %240

240:                                              ; preds = %238, %233
  %241 = phi i64 [ 0, %233 ], [ %237, %238 ]
  %242 = getelementptr inbounds nuw { double, double }, ptr %230, i64 %241
  %243 = getelementptr inbounds nuw double, ptr %231, i64 %241
  %244 = load double, ptr %243, align 8, !tbaa !32, !noalias !48
  %245 = fmul double %244, 0.000000e+00
  %246 = fadd double %244, 0.000000e+00
  store double %245, ptr %242, align 8, !tbaa !32
  %247 = getelementptr inbounds nuw i8, ptr %242, i64 8
  store double %246, ptr %247, align 8, !tbaa !32
  br label %buchar_linalg_scale_c128.exit216

248:                                              ; preds = %248, %236
  %249 = phi i64 [ 0, %236 ], [ %263, %248 ]
  %250 = getelementptr inbounds { double, double }, ptr %230, i64 %249
  %251 = getelementptr inbounds double, ptr %231, i64 %249
  %252 = load double, ptr %251, align 8, !tbaa !32, !noalias !48
  %253 = fmul double %252, 0.000000e+00
  %254 = fadd double %252, 0.000000e+00
  store double %253, ptr %250, align 8, !tbaa !32
  %255 = getelementptr inbounds nuw i8, ptr %250, i64 8
  store double %254, ptr %255, align 8, !tbaa !32
  %256 = or disjoint i64 %249, 1
  %257 = getelementptr inbounds { double, double }, ptr %230, i64 %256
  %258 = getelementptr inbounds double, ptr %231, i64 %256
  %259 = load double, ptr %258, align 8, !tbaa !32, !noalias !48
  %260 = fmul double %259, 0.000000e+00
  %261 = fadd double %259, 0.000000e+00
  store double %260, ptr %257, align 8, !tbaa !32
  %262 = getelementptr inbounds nuw i8, ptr %257, i64 8
  store double %261, ptr %262, align 8, !tbaa !32
  %263 = add nuw i64 %249, 2
  %264 = icmp eq i64 %263, %237
  br i1 %264, label %238, label %248, !llvm.loop !42

buchar_linalg_scale_c128.exit216:                 ; preds = %linalg.extent.ok5, %238, %240
  %265 = load ptr, ptr @__bucle.src.11.destination, align 8
  %266 = getelementptr inbounds nuw i8, ptr %265, i64 8
  %267 = load ptr, ptr %266, align 8, !tbaa !24
  %268 = load i64, ptr %267, align 8, !tbaa !29
  %269 = icmp sgt i64 %268, 1
  br i1 %269, label %buchar_dynarray_addr1.exit217, label %270

270:                                              ; preds = %buchar_linalg_scale_c128.exit216
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 1, i64 noundef %268)
  unreachable

buchar_dynarray_addr1.exit217:                    ; preds = %buchar_linalg_scale_c128.exit216
  %271 = load ptr, ptr %265, align 8, !tbaa !30
  %272 = getelementptr inbounds nuw i8, ptr %265, i64 32
  %273 = load i64, ptr %272, align 8, !tbaa !31
  %274 = getelementptr inbounds i8, ptr %271, i64 %273
  %.unpack117 = load double, ptr %274, align 8
  %.elt118 = getelementptr inbounds nuw i8, ptr %274, i64 8
  %.unpack119 = load double, ptr %.elt118, align 8
  %275 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack117) #27
  %276 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack119) #27
  %putchar.i218 = tail call i32 @putchar(i32 105)
  %putchar.i219 = tail call i32 @putchar(i32 10)
  %277 = load ptr, ptr @__bucle.src.6.values, align 8
  %278 = load ptr, ptr @__bucle.src.11.destination, align 8
  %279 = getelementptr inbounds nuw i8, ptr %277, i64 8
  %280 = load ptr, ptr %279, align 8, !tbaa !24
  %281 = load i64, ptr %280, align 8, !tbaa !29
  %282 = getelementptr inbounds nuw i8, ptr %278, i64 8
  %283 = load ptr, ptr %282, align 8, !tbaa !24
  %284 = load i64, ptr %283, align 8, !tbaa !29
  %.not122 = icmp eq i64 %284, %281
  br i1 %.not122, label %linalg.extent.ok7, label %linalg.extent.err6

linalg.extent.err6:                               ; preds = %buchar_dynarray_addr1.exit217
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.293, ptr nonnull @.str.lit.638, i64 %281, i64 %284)
  unreachable

linalg.extent.ok7:                                ; preds = %buchar_dynarray_addr1.exit217
  %285 = load ptr, ptr %278, align 8, !tbaa !30
  %286 = getelementptr inbounds nuw i8, ptr %278, i64 32
  %287 = load ptr, ptr %277, align 8, !tbaa !30
  %288 = icmp sgt i64 %281, 0
  br i1 %288, label %.preheader387, label %buchar_linalg_divide_c128.exit223.thread

.preheader387:                                    ; preds = %linalg.extent.ok7, %.preheader387
  %289 = phi i64 [ %302, %.preheader387 ], [ 0, %linalg.extent.ok7 ]
  %290 = getelementptr inbounds nuw { double, double }, ptr %285, i64 %289
  %291 = getelementptr inbounds nuw { double, double }, ptr %287, i64 %289
  %292 = getelementptr inbounds nuw i8, ptr %291, i64 8
  %293 = load double, ptr %292, align 8, !tbaa !32
  %294 = load double, ptr %291, align 8, !tbaa !32
  %295 = fmul double %293, 0.000000e+00
  %296 = fmul double %294, 0.000000e+00
  %297 = fsub double %293, %296
  %298 = fadd double %294, %295
  %299 = insertelement <2 x double> poison, double %298, i64 0
  %300 = insertelement <2 x double> %299, double %297, i64 1
  %301 = fmul <2 x double> %300, splat (double 5.000000e-01)
  store <2 x double> %301, ptr %290, align 8, !tbaa !32
  %302 = add nuw nsw i64 %289, 1
  %303 = icmp eq i64 %302, %281
  br i1 %303, label %buchar_linalg_divide_c128.exit223, label %.preheader387, !llvm.loop !43

buchar_linalg_divide_c128.exit223:                ; preds = %.preheader387
  %.not452 = icmp eq i64 %281, 1
  br i1 %.not452, label %buchar_linalg_divide_c128.exit223.thread, label %buchar_dynarray_addr1.exit224

buchar_linalg_divide_c128.exit223.thread:         ; preds = %linalg.extent.ok7, %buchar_linalg_divide_c128.exit223
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 1, i64 noundef %281)
  unreachable

buchar_dynarray_addr1.exit224:                    ; preds = %buchar_linalg_divide_c128.exit223
  %304 = load i64, ptr %286, align 8, !tbaa !31
  %305 = getelementptr inbounds i8, ptr %285, i64 %304
  %.unpack123 = load double, ptr %305, align 8
  %.elt124 = getelementptr inbounds nuw i8, ptr %305, i64 8
  %.unpack125 = load double, ptr %.elt124, align 8
  %306 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack123) #27
  %307 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack125) #27
  %putchar.i225 = tail call i32 @putchar(i32 105)
  %putchar.i226 = tail call i32 @putchar(i32 10)
  %308 = load ptr, ptr @__bucle.src.8.integers, align 8
  %309 = load ptr, ptr @__bucle.src.6.values, align 8
  %310 = load ptr, ptr @__bucle.src.11.destination, align 8
  %311 = getelementptr inbounds nuw i8, ptr %308, i64 8
  %312 = load ptr, ptr %311, align 8, !tbaa !24
  %313 = load i64, ptr %312, align 8, !tbaa !29
  %314 = getelementptr inbounds nuw i8, ptr %309, i64 8
  %315 = load ptr, ptr %314, align 8, !tbaa !24
  %316 = load i64, ptr %315, align 8, !tbaa !29
  %.not128 = icmp eq i64 %316, %313
  br i1 %.not128, label %linalg.extent.ok9, label %linalg.extent.err8

linalg.extent.err8:                               ; preds = %buchar_dynarray_addr1.exit224
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.329, ptr nonnull @.str.lit.589, i64 %313, i64 %316)
  unreachable

linalg.extent.ok9:                                ; preds = %buchar_dynarray_addr1.exit224
  %317 = getelementptr inbounds nuw i8, ptr %310, i64 8
  %318 = load ptr, ptr %317, align 8, !tbaa !24
  %319 = load i64, ptr %318, align 8, !tbaa !29
  %.not129 = icmp eq i64 %319, %313
  br i1 %.not129, label %linalg.extent.ok11, label %linalg.extent.err10

linalg.extent.err10:                              ; preds = %linalg.extent.ok9
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.329, ptr nonnull @.str.lit.638, i64 %313, i64 %319)
  unreachable

linalg.extent.ok11:                               ; preds = %linalg.extent.ok9
  %320 = load ptr, ptr %310, align 8, !tbaa !30
  %321 = load ptr, ptr %308, align 8, !tbaa !30
  %322 = load ptr, ptr %309, align 8, !tbaa !30
  %323 = icmp sgt i64 %313, 0
  br i1 %323, label %.preheader.i227, label %buchar_linalg_hadamard_c128.exit228.thread

.preheader.i227:                                  ; preds = %linalg.extent.ok11, %.preheader.i227
  %324 = phi i64 [ %340, %.preheader.i227 ], [ 0, %linalg.extent.ok11 ]
  %325 = getelementptr inbounds nuw { double, double }, ptr %320, i64 %324
  %326 = getelementptr inbounds nuw i64, ptr %321, i64 %324
  %327 = load i64, ptr %326, align 8, !tbaa !29, !noalias !51
  %328 = sitofp i64 %327 to double
  %329 = getelementptr inbounds nuw { double, double }, ptr %322, i64 %324
  %330 = load double, ptr %329, align 8, !tbaa !32
  %331 = getelementptr inbounds nuw i8, ptr %329, i64 8
  %332 = load double, ptr %331, align 8, !tbaa !32
  %333 = fmul double %330, %328
  %334 = fmul double %332, 0.000000e+00
  %335 = fsub double %333, %334
  %336 = fmul double %332, %328
  %337 = fmul double %330, 0.000000e+00
  %338 = fadd double %337, %336
  store double %335, ptr %325, align 8, !tbaa !32
  %339 = getelementptr inbounds nuw i8, ptr %325, i64 8
  store double %338, ptr %339, align 8, !tbaa !32
  %340 = add nuw nsw i64 %324, 1
  %341 = icmp eq i64 %340, %313
  br i1 %341, label %buchar_linalg_hadamard_c128.exit228, label %.preheader.i227, !llvm.loop !37

buchar_linalg_hadamard_c128.exit228:              ; preds = %.preheader.i227
  %.pre = load ptr, ptr @__bucle.src.11.destination, align 8
  %.phi.trans.insert = getelementptr inbounds nuw i8, ptr %.pre, i64 8
  %.pre390 = load ptr, ptr %.phi.trans.insert, align 8, !tbaa !24
  %.pre391 = load i64, ptr %.pre390, align 8, !tbaa !29
  %342 = icmp sgt i64 %.pre391, 2
  br i1 %342, label %buchar_dynarray_addr1.exit229, label %buchar_linalg_hadamard_c128.exit228.thread

buchar_linalg_hadamard_c128.exit228.thread:       ; preds = %linalg.extent.ok11, %buchar_linalg_hadamard_c128.exit228
  %343 = phi i64 [ %.pre391, %buchar_linalg_hadamard_c128.exit228 ], [ %313, %linalg.extent.ok11 ]
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 2, i64 noundef %343)
  unreachable

buchar_dynarray_addr1.exit229:                    ; preds = %buchar_linalg_hadamard_c128.exit228
  %344 = load ptr, ptr %.pre, align 8, !tbaa !30
  %345 = getelementptr inbounds nuw i8, ptr %.pre, i64 32
  %346 = load i64, ptr %345, align 8, !tbaa !31
  %347 = shl i64 %346, 1
  %348 = getelementptr inbounds i8, ptr %344, i64 %347
  %.unpack130 = load double, ptr %348, align 8
  %.elt131 = getelementptr inbounds nuw i8, ptr %348, i64 8
  %.unpack132 = load double, ptr %.elt131, align 8
  %349 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack130) #27
  %350 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack132) #27
  %putchar.i230 = tail call i32 @putchar(i32 105)
  %putchar.i231 = tail call i32 @putchar(i32 10)
  %351 = load ptr, ptr @__bucle.src.11.destination, align 8
  %352 = getelementptr inbounds nuw i8, ptr %351, i64 8
  %353 = load ptr, ptr %352, align 8, !tbaa !24
  %354 = load i64, ptr %353, align 8, !tbaa !29
  %355 = alloca double, align 8
  store double 2.500000e+00, ptr %355, align 8
  %356 = load ptr, ptr %351, align 8, !tbaa !30
  call void @buchar_linalg_fill_c128(ptr %356, i64 1, ptr nonnull %355, i64 1, i64 %354)
  %357 = load ptr, ptr @__bucle.src.11.destination, align 8
  %358 = getelementptr inbounds nuw i8, ptr %357, i64 8
  %359 = load ptr, ptr %358, align 8, !tbaa !24
  %360 = load i64, ptr %359, align 8, !tbaa !29
  %361 = icmp sgt i64 %360, 0
  br i1 %361, label %buchar_dynarray_addr1.exit232, label %362

362:                                              ; preds = %buchar_dynarray_addr1.exit229
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 0, i64 noundef %360)
  unreachable

buchar_dynarray_addr1.exit232:                    ; preds = %buchar_dynarray_addr1.exit229
  %363 = load ptr, ptr %357, align 8, !tbaa !30
  %.unpack135 = load double, ptr %363, align 8
  %.elt136 = getelementptr inbounds nuw i8, ptr %363, i64 8
  %.unpack137 = load double, ptr %.elt136, align 8
  %364 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack135) #27
  %365 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack137) #27
  %putchar.i233 = tail call i32 @putchar(i32 105)
  %putchar.i234 = tail call i32 @putchar(i32 10)
  %366 = load ptr, ptr @__bucle.src.8.integers, align 8
  %367 = load ptr, ptr @__bucle.src.11.destination, align 8
  %368 = getelementptr inbounds nuw i8, ptr %366, i64 8
  %369 = load ptr, ptr %368, align 8, !tbaa !24
  %370 = load i64, ptr %369, align 8, !tbaa !29
  %371 = getelementptr inbounds nuw i8, ptr %367, i64 8
  %372 = load ptr, ptr %371, align 8, !tbaa !24
  %373 = load i64, ptr %372, align 8, !tbaa !29
  %.not140 = icmp eq i64 %373, %370
  br i1 %.not140, label %linalg.extent.ok13, label %linalg.extent.err12

linalg.extent.err12:                              ; preds = %buchar_dynarray_addr1.exit232
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.382, ptr nonnull @.str.lit.638, i64 %370, i64 %373)
  unreachable

linalg.extent.ok13:                               ; preds = %buchar_dynarray_addr1.exit232
  %374 = load ptr, ptr %367, align 8, !tbaa !30
  %375 = load ptr, ptr %366, align 8, !tbaa !30
  %376 = icmp sgt i64 %370, 0
  br i1 %376, label %377, label %buchar_linalg_copy_c128.exit

377:                                              ; preds = %linalg.extent.ok13
  %378 = and i64 %370, 1
  %379 = icmp eq i64 %370, 1
  br i1 %379, label %384, label %380

380:                                              ; preds = %377
  %381 = and i64 %370, 9223372036854775806
  br label %391

382:                                              ; preds = %391
  %383 = icmp eq i64 %378, 0
  br i1 %383, label %buchar_linalg_copy_c128.exit, label %384

384:                                              ; preds = %382, %377
  %385 = phi i64 [ 0, %377 ], [ %381, %382 ]
  %386 = getelementptr inbounds nuw { double, double }, ptr %374, i64 %385
  %387 = getelementptr inbounds nuw i64, ptr %375, i64 %385
  %388 = load i64, ptr %387, align 8, !tbaa !29, !noalias !54
  %389 = sitofp i64 %388 to double
  store double %389, ptr %386, align 8, !tbaa !32
  %390 = getelementptr inbounds nuw i8, ptr %386, i64 8
  store double 0.000000e+00, ptr %390, align 8, !tbaa !32
  br label %buchar_linalg_copy_c128.exit

391:                                              ; preds = %391, %380
  %392 = phi i64 [ 0, %380 ], [ %404, %391 ]
  %393 = getelementptr inbounds { double, double }, ptr %374, i64 %392
  %394 = getelementptr inbounds i64, ptr %375, i64 %392
  %395 = load i64, ptr %394, align 8, !tbaa !29, !noalias !54
  %396 = sitofp i64 %395 to double
  store double %396, ptr %393, align 8, !tbaa !32
  %397 = getelementptr inbounds nuw i8, ptr %393, i64 8
  store double 0.000000e+00, ptr %397, align 8, !tbaa !32
  %398 = or disjoint i64 %392, 1
  %399 = getelementptr inbounds { double, double }, ptr %374, i64 %398
  %400 = getelementptr inbounds i64, ptr %375, i64 %398
  %401 = load i64, ptr %400, align 8, !tbaa !29, !noalias !54
  %402 = sitofp i64 %401 to double
  store double %402, ptr %399, align 8, !tbaa !32
  %403 = getelementptr inbounds nuw i8, ptr %399, i64 8
  store double 0.000000e+00, ptr %403, align 8, !tbaa !32
  %404 = add nuw i64 %392, 2
  %405 = icmp eq i64 %404, %381
  br i1 %405, label %382, label %391, !llvm.loop !57

buchar_linalg_copy_c128.exit:                     ; preds = %linalg.extent.ok13, %382, %384
  %406 = load ptr, ptr @__bucle.src.11.destination, align 8
  %407 = getelementptr inbounds nuw i8, ptr %406, i64 8
  %408 = load ptr, ptr %407, align 8, !tbaa !24
  %409 = load i64, ptr %408, align 8, !tbaa !29
  %410 = icmp sgt i64 %409, 1
  br i1 %410, label %buchar_dynarray_addr1.exit235, label %411

411:                                              ; preds = %buchar_linalg_copy_c128.exit
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 1, i64 noundef %409)
  unreachable

buchar_dynarray_addr1.exit235:                    ; preds = %buchar_linalg_copy_c128.exit
  %412 = load ptr, ptr %406, align 8, !tbaa !30
  %413 = getelementptr inbounds nuw i8, ptr %406, i64 32
  %414 = load i64, ptr %413, align 8, !tbaa !31
  %415 = getelementptr inbounds i8, ptr %412, i64 %414
  %.unpack141 = load double, ptr %415, align 8
  %.elt142 = getelementptr inbounds nuw i8, ptr %415, i64 8
  %.unpack143 = load double, ptr %.elt142, align 8
  %416 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack141) #27
  %417 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack143) #27
  %putchar.i236 = tail call i32 @putchar(i32 105)
  %putchar.i237 = tail call i32 @putchar(i32 10)
  %418 = load ptr, ptr @__bucle.src.8.integers, align 8
  %419 = load ptr, ptr @__bucle.src.5.reals, align 8
  %420 = load ptr, ptr @__bucle.src.11.destination, align 8
  %421 = getelementptr inbounds nuw i8, ptr %418, i64 8
  %422 = load ptr, ptr %421, align 8, !tbaa !24
  %423 = load i64, ptr %422, align 8, !tbaa !29
  %424 = getelementptr inbounds nuw i8, ptr %419, i64 8
  %425 = load ptr, ptr %424, align 8, !tbaa !24
  %426 = load i64, ptr %425, align 8, !tbaa !29
  %.not149 = icmp eq i64 %426, %423
  br i1 %.not149, label %linalg.extent.ok15, label %linalg.extent.err14

linalg.extent.err14:                              ; preds = %buchar_dynarray_addr1.exit235
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.422, ptr nonnull @.str.lit.589, i64 %423, i64 %426)
  unreachable

linalg.extent.ok15:                               ; preds = %buchar_dynarray_addr1.exit235
  %427 = getelementptr inbounds nuw i8, ptr %420, i64 8
  %428 = load ptr, ptr %427, align 8, !tbaa !24
  %429 = load i64, ptr %428, align 8, !tbaa !29
  %.not150 = icmp eq i64 %429, %423
  br i1 %.not150, label %linalg.extent.ok17, label %linalg.extent.err16

linalg.extent.err16:                              ; preds = %linalg.extent.ok15
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.422, ptr nonnull @.str.lit.638, i64 %423, i64 %429)
  unreachable

linalg.extent.ok17:                               ; preds = %linalg.extent.ok15
  %430 = load ptr, ptr %420, align 8, !tbaa !30
  %431 = load ptr, ptr %418, align 8, !tbaa !30
  %432 = load ptr, ptr %419, align 8, !tbaa !30
  %433 = icmp sgt i64 %423, 0
  br i1 %433, label %.preheader.i238, label %buchar_linalg_axpby_c128.exit.thread

.preheader.i238:                                  ; preds = %linalg.extent.ok17, %.preheader.i238
  %434 = phi i64 [ %445, %.preheader.i238 ], [ 0, %linalg.extent.ok17 ]
  %435 = getelementptr inbounds nuw { double, double }, ptr %430, i64 %434
  %436 = getelementptr inbounds nuw i64, ptr %431, i64 %434
  %437 = load i64, ptr %436, align 8, !tbaa !29, !noalias !58
  %438 = sitofp i64 %437 to double
  %439 = getelementptr inbounds nuw double, ptr %432, i64 %434
  %440 = load double, ptr %439, align 8, !tbaa !32, !noalias !61
  %441 = fmul double %440, 0.000000e+00
  %442 = fadd double %440, 0.000000e+00
  %443 = fadd double %441, %438
  store double %443, ptr %435, align 8, !tbaa !32
  %444 = getelementptr inbounds nuw i8, ptr %435, i64 8
  store double %442, ptr %444, align 8, !tbaa !32
  %445 = add nuw nsw i64 %434, 1
  %446 = icmp eq i64 %445, %423
  br i1 %446, label %buchar_linalg_axpby_c128.exit, label %.preheader.i238, !llvm.loop !64

buchar_linalg_axpby_c128.exit:                    ; preds = %.preheader.i238
  %.pre392 = load ptr, ptr @__bucle.src.11.destination, align 8
  %.phi.trans.insert393 = getelementptr inbounds nuw i8, ptr %.pre392, i64 8
  %.pre394 = load ptr, ptr %.phi.trans.insert393, align 8, !tbaa !24
  %.pre395 = load i64, ptr %.pre394, align 8, !tbaa !29
  %447 = icmp sgt i64 %.pre395, 2
  br i1 %447, label %buchar_dynarray_addr1.exit239, label %buchar_linalg_axpby_c128.exit.thread

buchar_linalg_axpby_c128.exit.thread:             ; preds = %linalg.extent.ok17, %buchar_linalg_axpby_c128.exit
  %448 = phi i64 [ %.pre395, %buchar_linalg_axpby_c128.exit ], [ %423, %linalg.extent.ok17 ]
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 2, i64 noundef %448)
  unreachable

buchar_dynarray_addr1.exit239:                    ; preds = %buchar_linalg_axpby_c128.exit
  %449 = load ptr, ptr %.pre392, align 8, !tbaa !30
  %450 = getelementptr inbounds nuw i8, ptr %.pre392, i64 32
  %451 = load i64, ptr %450, align 8, !tbaa !31
  %452 = shl i64 %451, 1
  %453 = getelementptr inbounds i8, ptr %449, i64 %452
  %.unpack152 = load double, ptr %453, align 8
  %.elt153 = getelementptr inbounds nuw i8, ptr %453, i64 8
  %.unpack154 = load double, ptr %.elt153, align 8
  %454 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack152) #27
  %455 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack154) #27
  %putchar.i240 = tail call i32 @putchar(i32 105)
  %putchar.i241 = tail call i32 @putchar(i32 10)
  %456 = tail call ptr @buchar_dynarray_new(i64 2, i64 16)
  %457 = getelementptr inbounds nuw i8, ptr %456, i64 8
  %458 = load ptr, ptr %457, align 8, !tbaa !24
  store i64 2, ptr %458, align 8, !tbaa !29
  %459 = getelementptr inbounds nuw i8, ptr %458, i64 8
  store i64 3, ptr %459, align 8, !tbaa !29
  tail call void @buchar_dynarray_commit(ptr nonnull %456)
  %460 = load ptr, ptr %456, align 8, !tbaa !30
  %461 = getelementptr inbounds nuw i8, ptr %456, i64 32
  store double 1.000000e+00, ptr %460, align 8
  %.repack160 = getelementptr inbounds nuw i8, ptr %460, i64 8
  store double 1.000000e+00, ptr %.repack160, align 8
  %462 = load ptr, ptr %456, align 8, !tbaa !30
  %463 = load i64, ptr %461, align 8, !tbaa !31
  %464 = getelementptr inbounds i8, ptr %462, i64 %463
  store double 2.000000e+00, ptr %464, align 8
  %.repack164 = getelementptr inbounds nuw i8, ptr %464, i64 8
  store double 0.000000e+00, ptr %.repack164, align 8
  %465 = load ptr, ptr %456, align 8, !tbaa !30
  %466 = load i64, ptr %461, align 8, !tbaa !31
  %467 = shl i64 %466, 1
  %468 = getelementptr inbounds i8, ptr %465, i64 %467
  store double 3.000000e+00, ptr %468, align 8
  %.repack168 = getelementptr inbounds nuw i8, ptr %468, i64 8
  store double 0.000000e+00, ptr %.repack168, align 8
  %469 = load ptr, ptr %456, align 8, !tbaa !30
  %470 = load i64, ptr %461, align 8, !tbaa !31
  %471 = mul i64 %470, 3
  %472 = getelementptr inbounds i8, ptr %469, i64 %471
  store double 4.000000e+00, ptr %472, align 8
  %.repack172 = getelementptr inbounds nuw i8, ptr %472, i64 8
  store double -1.000000e+00, ptr %.repack172, align 8
  %473 = load ptr, ptr %456, align 8, !tbaa !30
  %474 = load i64, ptr %461, align 8, !tbaa !31
  %475 = shl i64 %474, 2
  %476 = getelementptr inbounds i8, ptr %473, i64 %475
  store double 5.000000e+00, ptr %476, align 8
  %.repack176 = getelementptr inbounds nuw i8, ptr %476, i64 8
  store double 0.000000e+00, ptr %.repack176, align 8
  %477 = load ptr, ptr %456, align 8, !tbaa !30
  %478 = load i64, ptr %461, align 8, !tbaa !31
  %479 = mul i64 %478, 5
  %480 = getelementptr inbounds i8, ptr %477, i64 %479
  store double 6.000000e+00, ptr %480, align 8
  %.repack180 = getelementptr inbounds nuw i8, ptr %480, i64 8
  store double 0.000000e+00, ptr %.repack180, align 8
  store ptr %456, ptr @__bucle.src.7.backing, align 8
  %481 = load ptr, ptr %456, align 8, !tbaa !30
  %482 = load ptr, ptr %457, align 8, !tbaa !24
  %483 = getelementptr inbounds nuw i8, ptr %482, i64 8
  %484 = load i64, ptr %483, align 8, !tbaa !29
  %485 = load i64, ptr %482, align 8, !tbaa !29
  %486 = load ptr, ptr @__bucle.src.8.integers, align 8
  %487 = getelementptr inbounds nuw i8, ptr %486, i64 8
  %488 = load ptr, ptr %487, align 8, !tbaa !24
  %489 = load i64, ptr %488, align 8, !tbaa !29
  %.not181 = icmp eq i64 %484, %489
  br i1 %.not181, label %linalg.extent.ok19, label %linalg.extent.err18

linalg.extent.err18:                              ; preds = %buchar_dynarray_addr1.exit239
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.588, ptr nonnull @.str.lit.589, i64 %489, i64 %484)
  unreachable

linalg.extent.ok19:                               ; preds = %buchar_dynarray_addr1.exit239
  %490 = load ptr, ptr %486, align 8, !tbaa !30
  %491 = icmp sgt i64 %484, 0
  br i1 %491, label %.preheader.i242, label %buchar_linalg_dot_c128.exit

.preheader.i242:                                  ; preds = %linalg.extent.ok19, %.preheader.i242
  %492 = phi i64 [ %510, %.preheader.i242 ], [ 0, %linalg.extent.ok19 ]
  %493 = phi <2 x double> [ %509, %.preheader.i242 ], [ zeroinitializer, %linalg.extent.ok19 ]
  %494 = getelementptr inbounds nuw i64, ptr %490, i64 %492
  %495 = load i64, ptr %494, align 8, !tbaa !29, !noalias !65
  %496 = sitofp i64 %495 to double
  %497 = getelementptr inbounds nuw { double, double }, ptr %481, i64 %492
  %498 = load double, ptr %497, align 8, !tbaa !32
  %499 = getelementptr inbounds nuw i8, ptr %497, i64 8
  %500 = load double, ptr %499, align 8, !tbaa !32
  %501 = fmul double %498, %496
  %502 = fmul double %500, 0.000000e+00
  %503 = fmul double %500, %496
  %504 = fmul double %498, 0.000000e+00
  %505 = fsub double %503, %504
  %506 = fadd double %501, %502
  %507 = insertelement <2 x double> poison, double %506, i64 0
  %508 = insertelement <2 x double> %507, double %505, i64 1
  %509 = fadd <2 x double> %493, %508
  %510 = add nuw nsw i64 %492, 1
  %511 = icmp eq i64 %510, %484
  br i1 %511, label %buchar_linalg_dot_c128.exit.loopexit, label %.preheader.i242, !llvm.loop !68

buchar_linalg_dot_c128.exit.loopexit:             ; preds = %.preheader.i242
  %512 = extractelement <2 x double> %509, i64 0
  %513 = extractelement <2 x double> %509, i64 1
  br label %buchar_linalg_dot_c128.exit

buchar_linalg_dot_c128.exit:                      ; preds = %buchar_linalg_dot_c128.exit.loopexit, %linalg.extent.ok19
  %.off0 = phi double [ 0.000000e+00, %linalg.extent.ok19 ], [ %512, %buchar_linalg_dot_c128.exit.loopexit ]
  %.off64 = phi double [ 0.000000e+00, %linalg.extent.ok19 ], [ %513, %buchar_linalg_dot_c128.exit.loopexit ]
  %514 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.off0) #27
  %515 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.off64) #27
  %putchar.i243 = tail call i32 @putchar(i32 105)
  %putchar.i244 = tail call i32 @putchar(i32 10)
  %516 = tail call ptr @buchar_dynarray_new(i64 1, i64 8)
  %517 = getelementptr inbounds nuw i8, ptr %516, i64 8
  %518 = load ptr, ptr %517, align 8, !tbaa !24
  store i64 2, ptr %518, align 8, !tbaa !29
  tail call void @buchar_dynarray_commit(ptr nonnull %516)
  %519 = load ptr, ptr %516, align 8, !tbaa !30
  %520 = getelementptr inbounds nuw i8, ptr %516, i64 32
  store i64 2, ptr %519, align 4
  %521 = load ptr, ptr %516, align 8, !tbaa !30
  %522 = load i64, ptr %520, align 8, !tbaa !31
  %523 = getelementptr inbounds i8, ptr %521, i64 %522
  store i64 2, ptr %523, align 4
  store ptr %516, ptr @__bucle.src.4.twos, align 8
  %524 = load ptr, ptr %517, align 8, !tbaa !24
  %525 = load i64, ptr %524, align 8, !tbaa !29
  %.not190 = icmp eq i64 %485, %525
  br i1 %.not190, label %linalg.extent.ok21, label %linalg.extent.err20

linalg.extent.err20:                              ; preds = %buchar_linalg_dot_c128.exit
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.637, ptr nonnull @.str.lit.638, i64 %525, i64 %485)
  unreachable

linalg.extent.ok21:                               ; preds = %buchar_linalg_dot_c128.exit
  %526 = alloca { double, double }, align 16
  store double 0.000000e+00, ptr %526, align 16
  %.repack191 = getelementptr inbounds nuw i8, ptr %526, i64 8
  store double 1.000000e+00, ptr %.repack191, align 8
  %527 = load ptr, ptr %516, align 8, !tbaa !30
  %528 = load <2 x double>, ptr %526, align 16, !tbaa !32
  %529 = icmp sgt i64 %485, 0
  br i1 %529, label %.preheader, label %buchar_linalg_axpy_c128.exit245

.preheader:                                       ; preds = %linalg.extent.ok21
  %530 = fmul <2 x double> %528, zeroinitializer
  %531 = shufflevector <2 x double> %530, <2 x double> poison, <2 x i32> <i32 1, i32 0>
  br label %532

532:                                              ; preds = %.preheader, %532
  %533 = phi i64 [ %547, %532 ], [ 0, %.preheader ]
  %534 = mul i64 %533, %484
  %535 = getelementptr inbounds { double, double }, ptr %481, i64 %534
  %536 = getelementptr inbounds nuw i64, ptr %527, i64 %533
  %537 = load i64, ptr %536, align 8, !tbaa !29, !noalias !69
  %538 = sitofp i64 %537 to double
  %539 = insertelement <2 x double> poison, double %538, i64 0
  %540 = shufflevector <2 x double> %539, <2 x double> poison, <2 x i32> zeroinitializer
  %541 = fmul <2 x double> %528, %540
  %542 = fsub <2 x double> %541, %531
  %543 = fadd <2 x double> %531, %541
  %544 = shufflevector <2 x double> %542, <2 x double> %543, <2 x i32> <i32 0, i32 3>
  %545 = load <2 x double>, ptr %535, align 8, !tbaa !32
  %546 = fadd <2 x double> %545, %544
  store <2 x double> %546, ptr %535, align 8, !tbaa !32
  %547 = add nuw nsw i64 %533, 1
  %548 = icmp eq i64 %547, %485
  br i1 %548, label %buchar_linalg_axpy_c128.exit245, label %532, !llvm.loop !47

buchar_linalg_axpy_c128.exit245:                  ; preds = %532, %linalg.extent.ok21
  %549 = load ptr, ptr @__bucle.src.7.backing, align 8
  %550 = getelementptr inbounds nuw i8, ptr %549, i64 8
  %551 = load ptr, ptr %550, align 8, !tbaa !24
  %552 = load i64, ptr %551, align 8, !tbaa !29
  %553 = icmp sgt i64 %552, 0
  br i1 %553, label %556, label %554

554:                                              ; preds = %556, %buchar_linalg_axpy_c128.exit245
  %555 = phi i64 [ %552, %buchar_linalg_axpy_c128.exit245 ], [ %558, %556 ]
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 0, i64 noundef %555)
  unreachable

556:                                              ; preds = %buchar_linalg_axpy_c128.exit245
  %557 = getelementptr inbounds nuw i8, ptr %551, i64 8
  %558 = load i64, ptr %557, align 8, !tbaa !29
  %559 = icmp sgt i64 %558, 0
  br i1 %559, label %buchar_dynarray_addr2.exit, label %554

buchar_dynarray_addr2.exit:                       ; preds = %556
  %560 = load ptr, ptr %549, align 8, !tbaa !30
  %.unpack193 = load double, ptr %560, align 8
  %.elt194 = getelementptr inbounds nuw i8, ptr %560, i64 8
  %.unpack195 = load double, ptr %.elt194, align 8
  %561 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack193) #27
  %562 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack195) #27
  %putchar.i246 = tail call i32 @putchar(i32 105)
  %putchar.i247 = tail call i32 @putchar(i32 10)
  %563 = load ptr, ptr @__bucle.src.7.backing, align 8
  %564 = getelementptr inbounds nuw i8, ptr %563, i64 8
  %565 = load ptr, ptr %564, align 8, !tbaa !24
  %566 = load i64, ptr %565, align 8, !tbaa !29
  %567 = icmp sgt i64 %566, 1
  br i1 %567, label %571, label %568

568:                                              ; preds = %571, %buchar_dynarray_addr2.exit
  %569 = phi i64 [ %566, %buchar_dynarray_addr2.exit ], [ %573, %571 ]
  %570 = phi i64 [ 1, %buchar_dynarray_addr2.exit ], [ 0, %571 ]
  tail call fastcc void @buchar_dynarray_oob(i64 noundef %570, i64 noundef %569)
  unreachable

571:                                              ; preds = %buchar_dynarray_addr2.exit
  %572 = getelementptr inbounds nuw i8, ptr %565, i64 8
  %573 = load i64, ptr %572, align 8, !tbaa !29
  %574 = icmp sgt i64 %573, 0
  br i1 %574, label %buchar_dynarray_addr2.exit248, label %568

buchar_dynarray_addr2.exit248:                    ; preds = %571
  %575 = load ptr, ptr %563, align 8, !tbaa !30
  %576 = getelementptr inbounds nuw i8, ptr %563, i64 32
  %577 = load i64, ptr %576, align 8, !tbaa !31
  %578 = mul i64 %577, %573
  %579 = getelementptr inbounds i8, ptr %575, i64 %578
  %.unpack198 = load double, ptr %579, align 8
  %.elt199 = getelementptr inbounds nuw i8, ptr %579, i64 8
  %.unpack200 = load double, ptr %.elt199, align 8
  %580 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack198) #27
  %581 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack200) #27
  %putchar.i249 = tail call i32 @putchar(i32 105)
  %putchar.i250 = tail call i32 @putchar(i32 10)
  %582 = load ptr, ptr @__bucle.src.8.integers, align 8
  %583 = icmp eq ptr %582, null
  br i1 %583, label %bucle_arc_release.exit, label %do_release.i

do_release.i:                                     ; preds = %buchar_dynarray_addr2.exit248
  %hdr.i = getelementptr i8, ptr %582, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 4
  %rc1.i = add i64 %rc.i, -1
  store i64 %rc1.i, ptr %hdr.i, align 4
  %584 = icmp eq i64 %rc1.i, 0
  br i1 %584, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %do_release.i
  %tidp.i = getelementptr i8, ptr %582, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %585 = add i32 %tid.i, -1
  %586 = icmp ult i32 %585, 63
  br i1 %586, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %587 = icmp eq ptr %desc.i, null
  br i1 %587, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %588 = icmp eq ptr %dtor.i, null
  br i1 %588, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %582)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @free(ptr %hdr.i)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %buchar_dynarray_addr2.exit248, %do_release.i, %skip_dtor.i
  %589 = load ptr, ptr @__bucle.src.5.reals, align 8
  %590 = icmp eq ptr %589, null
  br i1 %590, label %bucle_arc_release.exit267, label %do_release.i251

do_release.i251:                                  ; preds = %bucle_arc_release.exit
  %hdr.i252 = getelementptr i8, ptr %589, i64 -16
  %rc.i253 = load i64, ptr %hdr.i252, align 4
  %rc1.i254 = add i64 %rc.i253, -1
  store i64 %rc1.i254, ptr %hdr.i252, align 4
  %591 = icmp eq i64 %rc1.i254, 0
  br i1 %591, label %do_free.i255, label %bucle_arc_release.exit267

do_free.i255:                                     ; preds = %do_release.i251
  %tidp.i256 = getelementptr i8, ptr %589, i64 -8
  %tid.i257 = load i32, ptr %tidp.i256, align 4
  %592 = add i32 %tid.i257, -1
  %593 = icmp ult i32 %592, 63
  br i1 %593, label %lookup_desc.i259, label %skip_dtor.i258

lookup_desc.i259:                                 ; preds = %do_free.i255
  %idx.i260 = zext nneg i32 %tid.i257 to i64
  %slot.i261 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i260
  %desc.i262 = load ptr, ptr %slot.i261, align 8
  %594 = icmp eq ptr %desc.i262, null
  br i1 %594, label %skip_dtor.i258, label %read_dtor.i263

read_dtor.i263:                                   ; preds = %lookup_desc.i259
  %dtorp.i264 = getelementptr inbounds nuw i8, ptr %desc.i262, i64 16
  %dtor.i265 = load ptr, ptr %dtorp.i264, align 8
  %595 = icmp eq ptr %dtor.i265, null
  br i1 %595, label %skip_dtor.i258, label %call_dtor.i266

call_dtor.i266:                                   ; preds = %read_dtor.i263
  tail call void %dtor.i265(ptr nonnull %589)
  br label %skip_dtor.i258

skip_dtor.i258:                                   ; preds = %call_dtor.i266, %read_dtor.i263, %lookup_desc.i259, %do_free.i255
  tail call void @free(ptr %hdr.i252)
  br label %bucle_arc_release.exit267

bucle_arc_release.exit267:                        ; preds = %bucle_arc_release.exit, %do_release.i251, %skip_dtor.i258
  %596 = load ptr, ptr @__bucle.src.6.values, align 8
  %597 = icmp eq ptr %596, null
  br i1 %597, label %bucle_arc_release.exit284, label %do_release.i268

do_release.i268:                                  ; preds = %bucle_arc_release.exit267
  %hdr.i269 = getelementptr i8, ptr %596, i64 -16
  %rc.i270 = load i64, ptr %hdr.i269, align 4
  %rc1.i271 = add i64 %rc.i270, -1
  store i64 %rc1.i271, ptr %hdr.i269, align 4
  %598 = icmp eq i64 %rc1.i271, 0
  br i1 %598, label %do_free.i272, label %bucle_arc_release.exit284

do_free.i272:                                     ; preds = %do_release.i268
  %tidp.i273 = getelementptr i8, ptr %596, i64 -8
  %tid.i274 = load i32, ptr %tidp.i273, align 4
  %599 = add i32 %tid.i274, -1
  %600 = icmp ult i32 %599, 63
  br i1 %600, label %lookup_desc.i276, label %skip_dtor.i275

lookup_desc.i276:                                 ; preds = %do_free.i272
  %idx.i277 = zext nneg i32 %tid.i274 to i64
  %slot.i278 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i277
  %desc.i279 = load ptr, ptr %slot.i278, align 8
  %601 = icmp eq ptr %desc.i279, null
  br i1 %601, label %skip_dtor.i275, label %read_dtor.i280

read_dtor.i280:                                   ; preds = %lookup_desc.i276
  %dtorp.i281 = getelementptr inbounds nuw i8, ptr %desc.i279, i64 16
  %dtor.i282 = load ptr, ptr %dtorp.i281, align 8
  %602 = icmp eq ptr %dtor.i282, null
  br i1 %602, label %skip_dtor.i275, label %call_dtor.i283

call_dtor.i283:                                   ; preds = %read_dtor.i280
  tail call void %dtor.i282(ptr nonnull %596)
  br label %skip_dtor.i275

skip_dtor.i275:                                   ; preds = %call_dtor.i283, %read_dtor.i280, %lookup_desc.i276, %do_free.i272
  tail call void @free(ptr %hdr.i269)
  br label %bucle_arc_release.exit284

bucle_arc_release.exit284:                        ; preds = %bucle_arc_release.exit267, %do_release.i268, %skip_dtor.i275
  %603 = load ptr, ptr @__bucle.src.11.elementwise, align 8
  %604 = icmp eq ptr %603, null
  br i1 %604, label %bucle_arc_release.exit301, label %do_release.i285

do_release.i285:                                  ; preds = %bucle_arc_release.exit284
  %hdr.i286 = getelementptr i8, ptr %603, i64 -16
  %rc.i287 = load i64, ptr %hdr.i286, align 4
  %rc1.i288 = add i64 %rc.i287, -1
  store i64 %rc1.i288, ptr %hdr.i286, align 4
  %605 = icmp eq i64 %rc1.i288, 0
  br i1 %605, label %do_free.i289, label %bucle_arc_release.exit301

do_free.i289:                                     ; preds = %do_release.i285
  %tidp.i290 = getelementptr i8, ptr %603, i64 -8
  %tid.i291 = load i32, ptr %tidp.i290, align 4
  %606 = add i32 %tid.i291, -1
  %607 = icmp ult i32 %606, 63
  br i1 %607, label %lookup_desc.i293, label %skip_dtor.i292

lookup_desc.i293:                                 ; preds = %do_free.i289
  %idx.i294 = zext nneg i32 %tid.i291 to i64
  %slot.i295 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i294
  %desc.i296 = load ptr, ptr %slot.i295, align 8
  %608 = icmp eq ptr %desc.i296, null
  br i1 %608, label %skip_dtor.i292, label %read_dtor.i297

read_dtor.i297:                                   ; preds = %lookup_desc.i293
  %dtorp.i298 = getelementptr inbounds nuw i8, ptr %desc.i296, i64 16
  %dtor.i299 = load ptr, ptr %dtorp.i298, align 8
  %609 = icmp eq ptr %dtor.i299, null
  br i1 %609, label %skip_dtor.i292, label %call_dtor.i300

call_dtor.i300:                                   ; preds = %read_dtor.i297
  tail call void %dtor.i299(ptr nonnull %603)
  br label %skip_dtor.i292

skip_dtor.i292:                                   ; preds = %call_dtor.i300, %read_dtor.i297, %lookup_desc.i293, %do_free.i289
  tail call void @free(ptr %hdr.i286)
  br label %bucle_arc_release.exit301

bucle_arc_release.exit301:                        ; preds = %bucle_arc_release.exit284, %do_release.i285, %skip_dtor.i292
  %610 = load ptr, ptr @__bucle.src.6.scaled, align 8
  %611 = icmp eq ptr %610, null
  br i1 %611, label %bucle_arc_release.exit318, label %do_release.i302

do_release.i302:                                  ; preds = %bucle_arc_release.exit301
  %hdr.i303 = getelementptr i8, ptr %610, i64 -16
  %rc.i304 = load i64, ptr %hdr.i303, align 4
  %rc1.i305 = add i64 %rc.i304, -1
  store i64 %rc1.i305, ptr %hdr.i303, align 4
  %612 = icmp eq i64 %rc1.i305, 0
  br i1 %612, label %do_free.i306, label %bucle_arc_release.exit318

do_free.i306:                                     ; preds = %do_release.i302
  %tidp.i307 = getelementptr i8, ptr %610, i64 -8
  %tid.i308 = load i32, ptr %tidp.i307, align 4
  %613 = add i32 %tid.i308, -1
  %614 = icmp ult i32 %613, 63
  br i1 %614, label %lookup_desc.i310, label %skip_dtor.i309

lookup_desc.i310:                                 ; preds = %do_free.i306
  %idx.i311 = zext nneg i32 %tid.i308 to i64
  %slot.i312 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i311
  %desc.i313 = load ptr, ptr %slot.i312, align 8
  %615 = icmp eq ptr %desc.i313, null
  br i1 %615, label %skip_dtor.i309, label %read_dtor.i314

read_dtor.i314:                                   ; preds = %lookup_desc.i310
  %dtorp.i315 = getelementptr inbounds nuw i8, ptr %desc.i313, i64 16
  %dtor.i316 = load ptr, ptr %dtorp.i315, align 8
  %616 = icmp eq ptr %dtor.i316, null
  br i1 %616, label %skip_dtor.i309, label %call_dtor.i317

call_dtor.i317:                                   ; preds = %read_dtor.i314
  tail call void %dtor.i316(ptr nonnull %610)
  br label %skip_dtor.i309

skip_dtor.i309:                                   ; preds = %call_dtor.i317, %read_dtor.i314, %lookup_desc.i310, %do_free.i306
  tail call void @free(ptr %hdr.i303)
  br label %bucle_arc_release.exit318

bucle_arc_release.exit318:                        ; preds = %bucle_arc_release.exit301, %do_release.i302, %skip_dtor.i309
  %617 = load ptr, ptr @__bucle.src.7.divided, align 8
  %618 = icmp eq ptr %617, null
  br i1 %618, label %bucle_arc_release.exit335, label %do_release.i319

do_release.i319:                                  ; preds = %bucle_arc_release.exit318
  %hdr.i320 = getelementptr i8, ptr %617, i64 -16
  %rc.i321 = load i64, ptr %hdr.i320, align 4
  %rc1.i322 = add i64 %rc.i321, -1
  store i64 %rc1.i322, ptr %hdr.i320, align 4
  %619 = icmp eq i64 %rc1.i322, 0
  br i1 %619, label %do_free.i323, label %bucle_arc_release.exit335

do_free.i323:                                     ; preds = %do_release.i319
  %tidp.i324 = getelementptr i8, ptr %617, i64 -8
  %tid.i325 = load i32, ptr %tidp.i324, align 4
  %620 = add i32 %tid.i325, -1
  %621 = icmp ult i32 %620, 63
  br i1 %621, label %lookup_desc.i327, label %skip_dtor.i326

lookup_desc.i327:                                 ; preds = %do_free.i323
  %idx.i328 = zext nneg i32 %tid.i325 to i64
  %slot.i329 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i328
  %desc.i330 = load ptr, ptr %slot.i329, align 8
  %622 = icmp eq ptr %desc.i330, null
  br i1 %622, label %skip_dtor.i326, label %read_dtor.i331

read_dtor.i331:                                   ; preds = %lookup_desc.i327
  %dtorp.i332 = getelementptr inbounds nuw i8, ptr %desc.i330, i64 16
  %dtor.i333 = load ptr, ptr %dtorp.i332, align 8
  %623 = icmp eq ptr %dtor.i333, null
  br i1 %623, label %skip_dtor.i326, label %call_dtor.i334

call_dtor.i334:                                   ; preds = %read_dtor.i331
  tail call void %dtor.i333(ptr nonnull %617)
  br label %skip_dtor.i326

skip_dtor.i326:                                   ; preds = %call_dtor.i334, %read_dtor.i331, %lookup_desc.i327, %do_free.i323
  tail call void @free(ptr %hdr.i320)
  br label %bucle_arc_release.exit335

bucle_arc_release.exit335:                        ; preds = %bucle_arc_release.exit318, %do_release.i319, %skip_dtor.i326
  %624 = load ptr, ptr @__bucle.src.11.destination, align 8
  %625 = icmp eq ptr %624, null
  br i1 %625, label %bucle_arc_release.exit352, label %do_release.i336

do_release.i336:                                  ; preds = %bucle_arc_release.exit335
  %hdr.i337 = getelementptr i8, ptr %624, i64 -16
  %rc.i338 = load i64, ptr %hdr.i337, align 4
  %rc1.i339 = add i64 %rc.i338, -1
  store i64 %rc1.i339, ptr %hdr.i337, align 4
  %626 = icmp eq i64 %rc1.i339, 0
  br i1 %626, label %do_free.i340, label %bucle_arc_release.exit352

do_free.i340:                                     ; preds = %do_release.i336
  %tidp.i341 = getelementptr i8, ptr %624, i64 -8
  %tid.i342 = load i32, ptr %tidp.i341, align 4
  %627 = add i32 %tid.i342, -1
  %628 = icmp ult i32 %627, 63
  br i1 %628, label %lookup_desc.i344, label %skip_dtor.i343

lookup_desc.i344:                                 ; preds = %do_free.i340
  %idx.i345 = zext nneg i32 %tid.i342 to i64
  %slot.i346 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i345
  %desc.i347 = load ptr, ptr %slot.i346, align 8
  %629 = icmp eq ptr %desc.i347, null
  br i1 %629, label %skip_dtor.i343, label %read_dtor.i348

read_dtor.i348:                                   ; preds = %lookup_desc.i344
  %dtorp.i349 = getelementptr inbounds nuw i8, ptr %desc.i347, i64 16
  %dtor.i350 = load ptr, ptr %dtorp.i349, align 8
  %630 = icmp eq ptr %dtor.i350, null
  br i1 %630, label %skip_dtor.i343, label %call_dtor.i351

call_dtor.i351:                                   ; preds = %read_dtor.i348
  tail call void %dtor.i350(ptr nonnull %624)
  br label %skip_dtor.i343

skip_dtor.i343:                                   ; preds = %call_dtor.i351, %read_dtor.i348, %lookup_desc.i344, %do_free.i340
  tail call void @free(ptr %hdr.i337)
  br label %bucle_arc_release.exit352

bucle_arc_release.exit352:                        ; preds = %bucle_arc_release.exit335, %do_release.i336, %skip_dtor.i343
  %631 = load ptr, ptr @__bucle.src.7.backing, align 8
  %632 = icmp eq ptr %631, null
  br i1 %632, label %bucle_arc_release.exit369, label %do_release.i353

do_release.i353:                                  ; preds = %bucle_arc_release.exit352
  %hdr.i354 = getelementptr i8, ptr %631, i64 -16
  %rc.i355 = load i64, ptr %hdr.i354, align 4
  %rc1.i356 = add i64 %rc.i355, -1
  store i64 %rc1.i356, ptr %hdr.i354, align 4
  %633 = icmp eq i64 %rc1.i356, 0
  br i1 %633, label %do_free.i357, label %bucle_arc_release.exit369

do_free.i357:                                     ; preds = %do_release.i353
  %tidp.i358 = getelementptr i8, ptr %631, i64 -8
  %tid.i359 = load i32, ptr %tidp.i358, align 4
  %634 = add i32 %tid.i359, -1
  %635 = icmp ult i32 %634, 63
  br i1 %635, label %lookup_desc.i361, label %skip_dtor.i360

lookup_desc.i361:                                 ; preds = %do_free.i357
  %idx.i362 = zext nneg i32 %tid.i359 to i64
  %slot.i363 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i362
  %desc.i364 = load ptr, ptr %slot.i363, align 8
  %636 = icmp eq ptr %desc.i364, null
  br i1 %636, label %skip_dtor.i360, label %read_dtor.i365

read_dtor.i365:                                   ; preds = %lookup_desc.i361
  %dtorp.i366 = getelementptr inbounds nuw i8, ptr %desc.i364, i64 16
  %dtor.i367 = load ptr, ptr %dtorp.i366, align 8
  %637 = icmp eq ptr %dtor.i367, null
  br i1 %637, label %skip_dtor.i360, label %call_dtor.i368

call_dtor.i368:                                   ; preds = %read_dtor.i365
  tail call void %dtor.i367(ptr nonnull %631)
  br label %skip_dtor.i360

skip_dtor.i360:                                   ; preds = %call_dtor.i368, %read_dtor.i365, %lookup_desc.i361, %do_free.i357
  tail call void @free(ptr %hdr.i354)
  br label %bucle_arc_release.exit369

bucle_arc_release.exit369:                        ; preds = %bucle_arc_release.exit352, %do_release.i353, %skip_dtor.i360
  %638 = load ptr, ptr @__bucle.src.4.twos, align 8
  %639 = icmp eq ptr %638, null
  br i1 %639, label %bucle_arc_release.exit386, label %do_release.i370

do_release.i370:                                  ; preds = %bucle_arc_release.exit369
  %hdr.i371 = getelementptr i8, ptr %638, i64 -16
  %rc.i372 = load i64, ptr %hdr.i371, align 4
  %rc1.i373 = add i64 %rc.i372, -1
  store i64 %rc1.i373, ptr %hdr.i371, align 4
  %640 = icmp eq i64 %rc1.i373, 0
  br i1 %640, label %do_free.i374, label %bucle_arc_release.exit386

do_free.i374:                                     ; preds = %do_release.i370
  %tidp.i375 = getelementptr i8, ptr %638, i64 -8
  %tid.i376 = load i32, ptr %tidp.i375, align 4
  %641 = add i32 %tid.i376, -1
  %642 = icmp ult i32 %641, 63
  br i1 %642, label %lookup_desc.i378, label %skip_dtor.i377

lookup_desc.i378:                                 ; preds = %do_free.i374
  %idx.i379 = zext nneg i32 %tid.i376 to i64
  %slot.i380 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i379
  %desc.i381 = load ptr, ptr %slot.i380, align 8
  %643 = icmp eq ptr %desc.i381, null
  br i1 %643, label %skip_dtor.i377, label %read_dtor.i382

read_dtor.i382:                                   ; preds = %lookup_desc.i378
  %dtorp.i383 = getelementptr inbounds nuw i8, ptr %desc.i381, i64 16
  %dtor.i384 = load ptr, ptr %dtorp.i383, align 8
  %644 = icmp eq ptr %dtor.i384, null
  br i1 %644, label %skip_dtor.i377, label %call_dtor.i385

call_dtor.i385:                                   ; preds = %read_dtor.i382
  tail call void %dtor.i384(ptr nonnull %638)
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
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.108, i64 noundef %0) #27
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_f64_noeol(double noundef %0) local_unnamed_addr #3 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %0) #27
  ret void
}

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #4

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @buchar_linalg_extent_error(ptr noundef %0, ptr noundef %1, i64 noundef %2, i64 noundef %3) local_unnamed_addr #5 {
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.126, ptr noundef nonnull @.str.2.104) #27
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.126, ptr noundef %0) #27
  %7 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.126, ptr noundef nonnull @.str.17) #27
  %8 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.126, ptr noundef %1) #27
  %9 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.126, ptr noundef nonnull @.str.18) #27
  %10 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.108, i64 noundef %3) #27
  %11 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.126, ptr noundef nonnull @.str.19) #27
  %12 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.108, i64 noundef %2) #27
  %putchar = tail call i32 @putchar(i32 10)
  tail call void @exit(i32 noundef 1) #28
  unreachable
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_complex_noeol(double noundef %0, double noundef %1) local_unnamed_addr #3 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %0) #27
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %1) #27
  %putchar = tail call i32 @putchar(i32 105)
  ret void
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.fabs.f64(double) #6

; Function Attrs: nounwind uwtable
define internal void @buchar_dynarray_arc_destructor(ptr noundef readonly captures(none) %0) #7 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %3 = load ptr, ptr %2, align 8, !tbaa !72
  %4 = load ptr, ptr %0, align 8, !tbaa !30
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %6 = load i64, ptr %5, align 8, !tbaa !73
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %8 = load i64, ptr %7, align 8, !tbaa !31
  %.not.i = icmp ne ptr %3, null
  %9 = icmp sgt i64 %6, 0
  %or.cond.i = and i1 %.not.i, %9
  br i1 %or.cond.i, label %body.i, label %buchar_arc_elems_release_n.exit

body.i:                                           ; preds = %1, %body.i
  %j1.i = phi i64 [ %11, %body.i ], [ 0, %1 ]
  %10 = mul i64 %j1.i, %8
  %slot.i = getelementptr i8, ptr %4, i64 %10
  tail call void %3(i64 2, ptr %slot.i) #27
  %11 = add nuw nsw i64 %j1.i, 1
  %exitcond.not.i = icmp eq i64 %11, %6
  br i1 %exitcond.not.i, label %buchar_arc_elems_release_n.exit.loopexit, label %body.i

buchar_arc_elems_release_n.exit.loopexit:         ; preds = %body.i
  %.pre = load ptr, ptr %0, align 8, !tbaa !30
  br label %buchar_arc_elems_release_n.exit

buchar_arc_elems_release_n.exit:                  ; preds = %buchar_arc_elems_release_n.exit.loopexit, %1
  %12 = phi ptr [ %.pre, %buchar_arc_elems_release_n.exit.loopexit ], [ %4, %1 ]
  tail call void @free(ptr noundef %12)
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %14 = load ptr, ptr %13, align 8, !tbaa !24
  tail call void @free(ptr noundef %14)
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
define dso_local nonnull ptr @buchar_dynarray_new(i64 noundef %0, i64 noundef %1) local_unnamed_addr #9 {
  %3 = load i32, ptr @kBucharDynArrayTypeId, align 4, !tbaa !15
  %4 = icmp eq i32 %3, 0
  %count.i4.pre = load i32, ptr @bucle_arc_count, align 4
  br i1 %4, label %5, label %9

5:                                                ; preds = %2
  %6 = icmp ugt i32 %count.i4.pre, 63
  br i1 %6, label %registry_full.i, label %bucle_arc_register_type.exit

registry_full.i:                                  ; preds = %5
  %7 = sext i32 %count.i4.pre to i64
  tail call void @bucle_rt_extent_error(ptr nonnull @.bucle_arc_site, i64 %7)
  unreachable

bucle_arc_register_type.exit:                     ; preds = %5
  %idx.i = zext nneg i32 %count.i4.pre to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  store ptr @kBucharDynArrayDesc, ptr %slot.i, align 8
  %8 = add nuw nsw i32 %count.i4.pre, 1
  store i32 %8, ptr @bucle_arc_count, align 4
  store i32 %count.i4.pre, ptr @kBucharDynArrayTypeId, align 4, !tbaa !15
  br label %9

9:                                                ; preds = %2, %bucle_arc_register_type.exit
  %count.i4 = phi i32 [ %count.i4.pre, %2 ], [ %8, %bucle_arc_register_type.exit ]
  %10 = phi i32 [ %3, %2 ], [ %count.i4.pre, %bucle_arc_register_type.exit ]
  %11 = icmp eq i32 %10, 0
  %12 = icmp uge i32 %10, %count.i4
  %13 = or i1 %11, %12
  br i1 %13, label %bucle_arc_alloc.exit.thread, label %lookup.i

lookup.i:                                         ; preds = %9
  %idx.i5 = sext i32 %10 to i64
  %slot.i6 = getelementptr inbounds ptr, ptr @bucle_arc_registry, i64 %idx.i5
  %desc.i = load ptr, ptr %slot.i6, align 8
  %14 = icmp eq ptr %desc.i, null
  br i1 %14, label %bucle_arc_alloc.exit.thread, label %alloc.i

alloc.i:                                          ; preds = %lookup.i
  %szp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 8
  %psize.i = load i64, ptr %szp.i, align 4
  %total.i = add i64 %psize.i, 16
  %hdr.i = tail call ptr @malloc(i64 %total.i)
  %15 = icmp eq ptr %hdr.i, null
  br i1 %15, label %bucle_arc_alloc.exit.thread, label %bucle_arc_alloc.exit

bucle_arc_alloc.exit:                             ; preds = %alloc.i
  store i64 1, ptr %hdr.i, align 4
  %16 = getelementptr inbounds nuw i8, ptr %hdr.i, i64 8
  store i32 %10, ptr %16, align 4
  %17 = getelementptr inbounds nuw i8, ptr %hdr.i, i64 12
  store i32 0, ptr %17, align 4
  %payload.i = getelementptr i8, ptr %hdr.i, i64 16
  %18 = icmp eq ptr %payload.i, null
  br i1 %18, label %bucle_arc_alloc.exit.thread, label %19

bucle_arc_alloc.exit.thread:                      ; preds = %9, %lookup.i, %alloc.i, %bucle_arc_alloc.exit
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.46) #27
  unreachable

19:                                               ; preds = %bucle_arc_alloc.exit
  store ptr null, ptr %payload.i, align 8, !tbaa !30
  %20 = icmp slt i64 %0, 0
  br i1 %20, label %21, label %22

21:                                               ; preds = %19
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.46, i64 noundef %0) #27
  unreachable

22:                                               ; preds = %19
  %23 = icmp samesign ugt i64 %0, 2305843009213693951
  br i1 %23, label %24, label %25

24:                                               ; preds = %22
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.46, i64 noundef %0) #27
  unreachable

25:                                               ; preds = %22
  %26 = tail call i64 @llvm.umax.i64(i64 %0, i64 1)
  %27 = tail call ptr @calloc(i64 noundef %26, i64 noundef 8) #29
  %28 = icmp eq ptr %27, null
  br i1 %28, label %29, label %30

29:                                               ; preds = %25
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.46) #27
  unreachable

30:                                               ; preds = %25
  %31 = getelementptr i8, ptr %hdr.i, i64 24
  store ptr %27, ptr %31, align 8, !tbaa !24
  %32 = getelementptr i8, ptr %hdr.i, i64 32
  store i64 %0, ptr %32, align 8, !tbaa !74
  %33 = getelementptr i8, ptr %hdr.i, i64 40
  store i64 0, ptr %33, align 8, !tbaa !73
  %34 = getelementptr i8, ptr %hdr.i, i64 48
  store i64 %1, ptr %34, align 8, !tbaa !31
  %35 = getelementptr i8, ptr %hdr.i, i64 56
  store ptr null, ptr %35, align 8, !tbaa !72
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
declare i64 @llvm.umax.i64(i64, i64) #6

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @calloc(i64 noundef, i64 noundef) local_unnamed_addr #11

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(write, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @buchar_dynarray_set_extent(ptr noundef readonly captures(none) %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #12 {
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %5 = load ptr, ptr %4, align 8, !tbaa !24
  %6 = getelementptr inbounds i64, ptr %5, i64 %1
  store i64 %2, ptr %6, align 8, !tbaa !29
  ret void
}

; Function Attrs: nounwind uwtable
define dso_local void @buchar_dynarray_commit(ptr noundef captures(none) %0) local_unnamed_addr #13 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load i64, ptr %2, align 8, !tbaa !74
  %4 = icmp sgt i64 %3, 0
  br i1 %4, label %5, label %.loopexit

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %7 = load ptr, ptr %6, align 8, !tbaa !24
  %8 = and i64 %3, 7
  %9 = icmp samesign ult i64 %3, 8
  br i1 %9, label %43, label %10

10:                                               ; preds = %5
  %11 = and i64 %3, 9223372036854775800
  br label %12

12:                                               ; preds = %12, %10
  %13 = phi i64 [ 0, %10 ], [ %39, %12 ]
  %14 = phi i64 [ 1, %10 ], [ %38, %12 ]
  %15 = getelementptr inbounds nuw i64, ptr %7, i64 %13
  %16 = load i64, ptr %15, align 8, !tbaa !29
  %17 = mul i64 %16, %14
  %18 = getelementptr inbounds nuw i8, ptr %15, i64 8
  %19 = load i64, ptr %18, align 8, !tbaa !29
  %20 = mul i64 %17, %19
  %21 = getelementptr inbounds nuw i8, ptr %15, i64 16
  %22 = load i64, ptr %21, align 8, !tbaa !29
  %23 = mul i64 %20, %22
  %24 = getelementptr inbounds nuw i8, ptr %15, i64 24
  %25 = load i64, ptr %24, align 8, !tbaa !29
  %26 = mul i64 %23, %25
  %27 = getelementptr inbounds nuw i8, ptr %15, i64 32
  %28 = load i64, ptr %27, align 8, !tbaa !29
  %29 = mul i64 %26, %28
  %30 = getelementptr inbounds nuw i8, ptr %15, i64 40
  %31 = load i64, ptr %30, align 8, !tbaa !29
  %32 = mul i64 %29, %31
  %33 = getelementptr inbounds nuw i8, ptr %15, i64 48
  %34 = load i64, ptr %33, align 8, !tbaa !29
  %35 = mul i64 %32, %34
  %36 = getelementptr inbounds nuw i8, ptr %15, i64 56
  %37 = load i64, ptr %36, align 8, !tbaa !29
  %38 = mul i64 %35, %37
  %39 = add nuw nsw i64 %13, 8
  %40 = icmp eq i64 %39, %11
  br i1 %40, label %41, label %12, !llvm.loop !75

41:                                               ; preds = %12
  %42 = icmp eq i64 %8, 0
  br i1 %42, label %.loopexit, label %43

43:                                               ; preds = %41, %5
  %44 = phi i64 [ 0, %5 ], [ %11, %41 ]
  %45 = phi i64 [ 1, %5 ], [ %38, %41 ]
  %46 = icmp ne i64 %8, 0
  tail call void @llvm.assume(i1 %46)
  br label %47

47:                                               ; preds = %47, %43
  %48 = phi i64 [ %44, %43 ], [ %54, %47 ]
  %49 = phi i64 [ %45, %43 ], [ %53, %47 ]
  %50 = phi i64 [ 0, %43 ], [ %55, %47 ]
  %51 = getelementptr inbounds nuw i64, ptr %7, i64 %48
  %52 = load i64, ptr %51, align 8, !tbaa !29
  %53 = mul i64 %52, %49
  %54 = add nuw nsw i64 %48, 1
  %55 = add nuw nsw i64 %50, 1
  %56 = icmp eq i64 %55, %8
  br i1 %56, label %.loopexit, label %47, !llvm.loop !76

.loopexit:                                        ; preds = %47, %41, %1
  %57 = phi i64 [ 1, %1 ], [ %38, %41 ], [ %53, %47 ]
  %58 = load ptr, ptr %0, align 8, !tbaa !30
  tail call void @free(ptr noundef %58)
  %59 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %60 = load i64, ptr %59, align 8, !tbaa !31
  %61 = icmp slt i64 %57, 0
  br i1 %61, label %62, label %63

62:                                               ; preds = %.loopexit
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.46, i64 noundef %57) #27
  unreachable

63:                                               ; preds = %.loopexit
  %64 = icmp eq i64 %60, 0
  br i1 %64, label %69, label %65

65:                                               ; preds = %63
  %66 = tail call { i64, i1 } @llvm.umul.with.overflow.i64(i64 %60, i64 %57)
  %67 = extractvalue { i64, i1 } %66, 1
  br i1 %67, label %68, label %69

68:                                               ; preds = %65
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.46, i64 noundef %57) #27
  unreachable

69:                                               ; preds = %65, %63
  %70 = tail call i64 @llvm.umax.i64(i64 %57, i64 1)
  %71 = tail call i64 @llvm.umax.i64(i64 %60, i64 1)
  %72 = tail call ptr @calloc(i64 noundef %70, i64 noundef %71) #29
  %73 = icmp eq ptr %72, null
  br i1 %73, label %74, label %75

74:                                               ; preds = %69
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.46) #27
  unreachable

75:                                               ; preds = %69
  store ptr %72, ptr %0, align 8, !tbaa !30
  %76 = getelementptr inbounds nuw i8, ptr %0, i64 24
  store i64 %57, ptr %76, align 8, !tbaa !73
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write)
declare void @llvm.assume(i1 noundef) #14

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare { i64, i1 } @llvm.umul.with.overflow.i64(i64, i64) #6

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i64 @buchar_dynarray_dimension(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #15 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load ptr, ptr %3, align 8, !tbaa !24
  %5 = getelementptr inbounds i64, ptr %4, i64 %1
  %6 = load i64, ptr %5, align 8, !tbaa !29
  ret i64 %6
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #16

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #17

; Function Attrs: cold nofree noreturn nounwind uwtable
define internal fastcc void @buchar_dynarray_oob(i64 noundef %0, i64 noundef %1) unnamed_addr #5 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.126, ptr noundef nonnull @.str.2.48) #27
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.108, i64 noundef %0) #27
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.126, ptr noundef nonnull @.str.3.49) #27
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.108, i64 noundef %1) #27
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #28
  unreachable
}

; Function Attrs: nofree nounwind uwtable
define dso_local ptr @buchar_dynarray_addr1(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #3 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load ptr, ptr %3, align 8, !tbaa !24
  %5 = icmp sgt i64 %1, -1
  %6 = load i64, ptr %4, align 8, !tbaa !29
  %7 = icmp slt i64 %1, %6
  %8 = select i1 %5, i1 %7, i1 false
  br i1 %8, label %10, label %9

9:                                                ; preds = %2
  tail call fastcc void @buchar_dynarray_oob(i64 noundef %1, i64 noundef %6)
  unreachable

10:                                               ; preds = %2
  %11 = load ptr, ptr %0, align 8, !tbaa !30
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %13 = load i64, ptr %12, align 8, !tbaa !31
  %14 = mul i64 %13, %1
  %15 = getelementptr inbounds i8, ptr %11, i64 %14
  ret ptr %15
}

; Function Attrs: nofree nounwind uwtable
define dso_local ptr @buchar_dynarray_addr2(ptr noundef readonly captures(none) %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #3 {
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %5 = load ptr, ptr %4, align 8, !tbaa !24
  %6 = load i64, ptr %5, align 8, !tbaa !29
  %7 = icmp sgt i64 %1, -1
  %8 = icmp slt i64 %1, %6
  %9 = select i1 %7, i1 %8, i1 false
  br i1 %9, label %13, label %10

10:                                               ; preds = %13, %3
  %11 = phi i64 [ %6, %3 ], [ %15, %13 ]
  %12 = phi i64 [ %1, %3 ], [ %2, %13 ]
  tail call fastcc void @buchar_dynarray_oob(i64 noundef %12, i64 noundef %11)
  unreachable

13:                                               ; preds = %3
  %14 = getelementptr inbounds nuw i8, ptr %5, i64 8
  %15 = load i64, ptr %14, align 8, !tbaa !29
  %16 = icmp sgt i64 %2, -1
  %17 = icmp slt i64 %2, %15
  %18 = select i1 %16, i1 %17, i1 false
  br i1 %18, label %19, label %10

19:                                               ; preds = %13
  %20 = mul i64 %15, %1
  %21 = add i64 %20, %2
  %22 = load ptr, ptr %0, align 8, !tbaa !30
  %23 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %24 = load i64, ptr %23, align 8, !tbaa !31
  %25 = mul i64 %24, %21
  %26 = getelementptr inbounds i8, ptr %22, i64 %25
  ret ptr %26
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local ptr @buchar_dynarray_flat_addr(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #18 {
  %3 = load ptr, ptr %0, align 8, !tbaa !30
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %5 = load i64, ptr %4, align 8, !tbaa !31
  %6 = mul i64 %5, %1
  %7 = getelementptr inbounds i8, ptr %3, i64 %6
  ret ptr %7
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare dso_local i32 @memcmp(ptr noundef captures(none), ptr noundef captures(none), i64 noundef) local_unnamed_addr #19

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @buchar_linalg_axpby_c128(ptr noundef writeonly captures(none) %0, i64 noundef %1, ptr noundef readonly captures(none) %2, i64 noundef %3, i64 noundef %4, ptr noundef readonly captures(none) %5, i64 noundef %6, ptr noundef readonly captures(none) %7, i64 noundef %8, i64 noundef %9, i64 noundef %10) local_unnamed_addr #20 {
  switch i64 %6, label %18 [
    i64 2, label %12
    i64 1, label %16
  ]

12:                                               ; preds = %11
  %13 = load double, ptr %5, align 8, !tbaa !32
  %14 = getelementptr inbounds nuw i8, ptr %5, i64 8
  %15 = load double, ptr %14, align 8, !tbaa !32
  br label %21

16:                                               ; preds = %11
  %17 = load double, ptr %5, align 8, !tbaa !32, !noalias !78
  br label %21

18:                                               ; preds = %11
  %19 = load i64, ptr %5, align 8, !tbaa !29, !noalias !78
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
  %31 = load double, ptr %30, align 8, !tbaa !32
  %32 = getelementptr inbounds nuw i8, ptr %30, i64 8
  %33 = load double, ptr %32, align 8, !tbaa !32
  br label %41

34:                                               ; preds = %.preheader
  %35 = getelementptr inbounds double, ptr %2, i64 %28
  %36 = load double, ptr %35, align 8, !tbaa !32, !noalias !81
  br label %41

37:                                               ; preds = %.preheader
  %38 = getelementptr inbounds i64, ptr %2, i64 %28
  %39 = load i64, ptr %38, align 8, !tbaa !29, !noalias !81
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
  %47 = load double, ptr %46, align 8, !tbaa !32
  %48 = getelementptr inbounds nuw i8, ptr %46, i64 8
  %49 = load double, ptr %48, align 8, !tbaa !32
  br label %57

50:                                               ; preds = %41
  %51 = getelementptr inbounds double, ptr %7, i64 %44
  %52 = load double, ptr %51, align 8, !tbaa !32, !noalias !84
  br label %57

53:                                               ; preds = %41
  %54 = getelementptr inbounds i64, ptr %7, i64 %44
  %55 = load i64, ptr %54, align 8, !tbaa !29, !noalias !84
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
  store double %66, ptr %27, align 8, !tbaa !32
  %68 = getelementptr inbounds nuw i8, ptr %27, i64 8
  store double %67, ptr %68, align 8, !tbaa !32
  %69 = add nuw nsw i64 %25, 1
  %70 = icmp eq i64 %69, %10
  br i1 %70, label %.loopexit, label %.preheader, !llvm.loop !64
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @buchar_linalg_scale_c128(ptr noundef writeonly captures(none) %0, i64 noundef %1, ptr noundef readonly captures(none) %2, i64 noundef %3, i64 noundef %4, ptr noundef readonly captures(none) %5, i64 noundef %6, i64 noundef %7) local_unnamed_addr #20 {
  switch i64 %6, label %15 [
    i64 2, label %9
    i64 1, label %13
  ]

9:                                                ; preds = %8
  %10 = load double, ptr %5, align 8, !tbaa !32
  %11 = getelementptr inbounds nuw i8, ptr %5, i64 8
  %12 = load double, ptr %11, align 8, !tbaa !32
  br label %18

13:                                               ; preds = %8
  %14 = load double, ptr %5, align 8, !tbaa !32, !noalias !87
  br label %18

15:                                               ; preds = %8
  %16 = load i64, ptr %5, align 8, !tbaa !29, !noalias !87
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
  %36 = load double, ptr %35, align 8, !tbaa !32, !noalias !90
  br label %46

37:                                               ; preds = %29
  %38 = getelementptr inbounds { double, double }, ptr %2, i64 %33
  %39 = load double, ptr %38, align 8, !tbaa !32
  %40 = getelementptr inbounds nuw i8, ptr %38, i64 8
  %41 = load double, ptr %40, align 8, !tbaa !32
  br label %46

42:                                               ; preds = %29
  %43 = getelementptr inbounds i64, ptr %2, i64 %33
  %44 = load i64, ptr %43, align 8, !tbaa !29, !noalias !90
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
  store double %51, ptr %32, align 8, !tbaa !32
  %55 = getelementptr inbounds nuw i8, ptr %32, i64 8
  store double %54, ptr %55, align 8, !tbaa !32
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
  %64 = load double, ptr %63, align 8, !tbaa !32
  %65 = getelementptr inbounds nuw i8, ptr %63, i64 8
  %66 = load double, ptr %65, align 8, !tbaa !32
  br label %74

67:                                               ; preds = %57
  %68 = getelementptr inbounds double, ptr %2, i64 %61
  %69 = load double, ptr %68, align 8, !tbaa !32, !noalias !90
  br label %74

70:                                               ; preds = %57
  %71 = getelementptr inbounds i64, ptr %2, i64 %61
  %72 = load i64, ptr %71, align 8, !tbaa !29, !noalias !90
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
  store double %79, ptr %60, align 8, !tbaa !32
  %83 = getelementptr inbounds nuw i8, ptr %60, i64 8
  store double %82, ptr %83, align 8, !tbaa !32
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
  %90 = load double, ptr %89, align 8, !tbaa !32, !noalias !90
  br label %100

91:                                               ; preds = %74
  %92 = getelementptr inbounds { double, double }, ptr %2, i64 %87
  %93 = load double, ptr %92, align 8, !tbaa !32
  %94 = getelementptr inbounds nuw i8, ptr %92, i64 8
  %95 = load double, ptr %94, align 8, !tbaa !32
  br label %100

96:                                               ; preds = %74
  %97 = getelementptr inbounds i64, ptr %2, i64 %87
  %98 = load i64, ptr %97, align 8, !tbaa !29, !noalias !90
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
  store double %105, ptr %86, align 8, !tbaa !32
  %109 = getelementptr inbounds nuw i8, ptr %86, i64 8
  store double %108, ptr %109, align 8, !tbaa !32
  %110 = add nuw i64 %58, 2
  %111 = icmp eq i64 %110, %26
  br i1 %111, label %27, label %57, !llvm.loop !42
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @buchar_linalg_divide_c128(ptr noundef writeonly captures(none) %0, i64 noundef %1, ptr noundef readonly captures(none) %2, i64 noundef %3, i64 noundef %4, ptr noundef readonly captures(none) %5, i64 noundef %6, i64 noundef %7) local_unnamed_addr #20 {
  switch i64 %6, label %15 [
    i64 2, label %9
    i64 1, label %13
  ]

9:                                                ; preds = %8
  %10 = load double, ptr %5, align 8, !tbaa !32
  %11 = getelementptr inbounds nuw i8, ptr %5, i64 8
  %12 = load double, ptr %11, align 8, !tbaa !32
  br label %18

13:                                               ; preds = %8
  %14 = load double, ptr %5, align 8, !tbaa !32, !noalias !93
  br label %18

15:                                               ; preds = %8
  %16 = load i64, ptr %5, align 8, !tbaa !29, !noalias !93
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
  %44 = load double, ptr %43, align 8, !tbaa !32
  %45 = load double, ptr %42, align 8, !tbaa !32
  br label %53

46:                                               ; preds = %36
  %47 = getelementptr inbounds double, ptr %2, i64 %40
  %48 = load double, ptr %47, align 8, !tbaa !32, !noalias !96
  br label %53

49:                                               ; preds = %36
  %50 = getelementptr inbounds i64, ptr %2, i64 %40
  %51 = load i64, ptr %50, align 8, !tbaa !29, !noalias !96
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
  store <2 x double> %69, ptr %39, align 8, !tbaa !32
  %70 = add nuw nsw i64 %37, 1
  %71 = icmp eq i64 %70, %7
  br i1 %71, label %.loopexit, label %36, !llvm.loop !43
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @buchar_linalg_dot_c128(ptr noundef writeonly captures(none) %0, ptr noundef readonly captures(none) %1, i64 noundef %2, i64 noundef %3, ptr noundef readonly captures(none) %4, i64 noundef %5, i64 noundef %6, i64 noundef %7) local_unnamed_addr #20 {
  %9 = icmp sgt i64 %7, 0
  br i1 %9, label %.preheader, label %.loopexit

.loopexit:                                        ; preds = %42, %8
  %10 = phi <2 x double> [ zeroinitializer, %8 ], [ %53, %42 ]
  store <2 x double> %10, ptr %0, align 8, !tbaa !32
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
  %17 = load double, ptr %15, align 8, !tbaa !32
  %18 = load double, ptr %16, align 8, !tbaa !32
  br label %26

19:                                               ; preds = %.preheader
  %20 = getelementptr inbounds double, ptr %1, i64 %13
  %21 = load double, ptr %20, align 8, !tbaa !32, !noalias !99
  br label %26

22:                                               ; preds = %.preheader
  %23 = getelementptr inbounds i64, ptr %1, i64 %13
  %24 = load i64, ptr %23, align 8, !tbaa !29, !noalias !99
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
  %32 = load double, ptr %31, align 8, !tbaa !32
  %33 = getelementptr inbounds nuw i8, ptr %31, i64 8
  %34 = load double, ptr %33, align 8, !tbaa !32
  br label %42

35:                                               ; preds = %26
  %36 = getelementptr inbounds double, ptr %4, i64 %29
  %37 = load double, ptr %36, align 8, !tbaa !32, !noalias !102
  br label %42

38:                                               ; preds = %26
  %39 = getelementptr inbounds i64, ptr %4, i64 %29
  %40 = load i64, ptr %39, align 8, !tbaa !29, !noalias !102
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
  br i1 %55, label %.loopexit, label %.preheader, !llvm.loop !68
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @buchar_linalg_hadamard_c128(ptr noundef writeonly captures(none) %0, i64 noundef %1, ptr noundef readonly captures(none) %2, i64 noundef %3, i64 noundef %4, ptr noundef readonly captures(none) %5, i64 noundef %6, i64 noundef %7, i64 noundef %8) local_unnamed_addr #20 {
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
  %17 = load double, ptr %16, align 8, !tbaa !32
  %18 = getelementptr inbounds nuw i8, ptr %16, i64 8
  %19 = load double, ptr %18, align 8, !tbaa !32
  br label %27

20:                                               ; preds = %.preheader
  %21 = getelementptr inbounds double, ptr %2, i64 %14
  %22 = load double, ptr %21, align 8, !tbaa !32, !noalias !105
  br label %27

23:                                               ; preds = %.preheader
  %24 = getelementptr inbounds i64, ptr %2, i64 %14
  %25 = load i64, ptr %24, align 8, !tbaa !29, !noalias !105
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
  %33 = load double, ptr %32, align 8, !tbaa !32
  %34 = getelementptr inbounds nuw i8, ptr %32, i64 8
  %35 = load double, ptr %34, align 8, !tbaa !32
  br label %43

36:                                               ; preds = %27
  %37 = getelementptr inbounds double, ptr %5, i64 %30
  %38 = load double, ptr %37, align 8, !tbaa !32, !noalias !108
  br label %43

39:                                               ; preds = %27
  %40 = getelementptr inbounds i64, ptr %5, i64 %30
  %41 = load i64, ptr %40, align 8, !tbaa !29, !noalias !108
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
  store double %48, ptr %13, align 8, !tbaa !32
  %52 = getelementptr inbounds nuw i8, ptr %13, i64 8
  store double %51, ptr %52, align 8, !tbaa !32
  %53 = add nuw nsw i64 %11, 1
  %54 = icmp eq i64 %53, %8
  br i1 %54, label %.loopexit, label %.preheader, !llvm.loop !37
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @buchar_linalg_axpy_c128(ptr noundef captures(none) %0, i64 noundef %1, ptr noundef readonly captures(none) %2, i64 noundef %3, ptr noundef readonly captures(none) %4, i64 noundef %5, i64 noundef %6, i64 noundef %7) local_unnamed_addr #20 {
  switch i64 %3, label %14 [
    i64 2, label %9
    i64 1, label %11
  ]

9:                                                ; preds = %8
  %10 = load <2 x double>, ptr %2, align 8, !tbaa !32
  br label %18

11:                                               ; preds = %8
  %12 = load double, ptr %2, align 8, !tbaa !32, !noalias !111
  %13 = insertelement <2 x double> <double poison, double 0.000000e+00>, double %12, i64 0
  br label %18

14:                                               ; preds = %8
  %15 = load i64, ptr %2, align 8, !tbaa !29, !noalias !111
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
  %30 = load double, ptr %29, align 8, !tbaa !32
  %31 = getelementptr inbounds nuw i8, ptr %29, i64 8
  %32 = load double, ptr %31, align 8, !tbaa !32
  br label %40

33:                                               ; preds = %23
  %34 = getelementptr inbounds double, ptr %4, i64 %27
  %35 = load double, ptr %34, align 8, !tbaa !32, !noalias !114
  br label %40

36:                                               ; preds = %23
  %37 = getelementptr inbounds i64, ptr %4, i64 %27
  %38 = load i64, ptr %37, align 8, !tbaa !29, !noalias !114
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
  %52 = load <2 x double>, ptr %26, align 8, !tbaa !32
  %53 = fadd <2 x double> %52, %51
  store <2 x double> %53, ptr %26, align 8, !tbaa !32
  %54 = add nuw nsw i64 %24, 1
  %55 = icmp eq i64 %54, %7
  br i1 %55, label %.loopexit, label %23, !llvm.loop !47
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @buchar_linalg_fill_c128(ptr noundef writeonly captures(none) %0, i64 noundef %1, ptr noundef readonly captures(none) %2, i64 noundef %3, i64 noundef %4) local_unnamed_addr #20 {
  switch i64 %3, label %11 [
    i64 2, label %6
    i64 1, label %8
  ]

6:                                                ; preds = %5
  %7 = load <2 x double>, ptr %2, align 8, !tbaa !32
  br label %15

8:                                                ; preds = %5
  %9 = load double, ptr %2, align 8, !tbaa !32, !noalias !117
  %10 = insertelement <2 x double> <double poison, double 0.000000e+00>, double %9, i64 0
  br label %15

11:                                               ; preds = %5
  %12 = load i64, ptr %2, align 8, !tbaa !29, !noalias !117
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
  store <8 x double> %26, ptr %29, align 8, !tbaa !32
  store <8 x double> %26, ptr %30, align 8, !tbaa !32
  store <8 x double> %26, ptr %31, align 8, !tbaa !32
  store <8 x double> %26, ptr %32, align 8, !tbaa !32
  %33 = add nuw nsw i64 %28, 16
  %34 = icmp eq i64 %33, %25
  br i1 %34, label %35, label %27, !llvm.loop !120

35:                                               ; preds = %27
  %36 = icmp eq i64 %4, %25
  br i1 %36, label %.loopexit, label %37

37:                                               ; preds = %35
  %38 = and i64 %4, 12
  %39 = icmp eq i64 %38, 0
  br i1 %39, label %50, label %40, !prof !123

40:                                               ; preds = %._crit_edge, %37
  %.pre-phi = phi <8 x double> [ %.pre, %._crit_edge ], [ %26, %37 ]
  %41 = phi i64 [ 0, %._crit_edge ], [ %25, %37 ]
  %42 = and i64 %4, 9223372036854775804
  br label %43

43:                                               ; preds = %43, %40
  %44 = phi i64 [ %41, %40 ], [ %46, %43 ]
  %45 = getelementptr inbounds { double, double }, ptr %0, i64 %44
  store <8 x double> %.pre-phi, ptr %45, align 8, !tbaa !32
  %46 = add nuw i64 %44, 4
  %47 = icmp eq i64 %46, %42
  br i1 %47, label %48, label %43, !llvm.loop !124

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
  store <2 x double> %16, ptr %58, align 8, !tbaa !32
  %59 = add nuw nsw i64 %55, 1
  %60 = add nuw nsw i64 %56, 1
  %61 = icmp eq i64 %60, %53
  br i1 %61, label %.loopexit4, label %.preheader3, !llvm.loop !125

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
  store <2 x double> %16, ptr %67, align 8, !tbaa !32
  %68 = add nuw nsw i64 %65, 1
  %69 = mul i64 %68, %1
  %70 = getelementptr inbounds { double, double }, ptr %0, i64 %69
  store <2 x double> %16, ptr %70, align 8, !tbaa !32
  %71 = add nuw nsw i64 %65, 2
  %72 = mul i64 %71, %1
  %73 = getelementptr inbounds { double, double }, ptr %0, i64 %72
  store <2 x double> %16, ptr %73, align 8, !tbaa !32
  %74 = add nuw nsw i64 %65, 3
  %75 = mul i64 %74, %1
  %76 = getelementptr inbounds { double, double }, ptr %0, i64 %75
  store <2 x double> %16, ptr %76, align 8, !tbaa !32
  %77 = add nuw nsw i64 %65, 4
  %78 = mul i64 %77, %1
  %79 = getelementptr inbounds { double, double }, ptr %0, i64 %78
  store <2 x double> %16, ptr %79, align 8, !tbaa !32
  %80 = add nuw nsw i64 %65, 5
  %81 = mul i64 %80, %1
  %82 = getelementptr inbounds { double, double }, ptr %0, i64 %81
  store <2 x double> %16, ptr %82, align 8, !tbaa !32
  %83 = add nuw nsw i64 %65, 6
  %84 = mul i64 %83, %1
  %85 = getelementptr inbounds { double, double }, ptr %0, i64 %84
  store <2 x double> %16, ptr %85, align 8, !tbaa !32
  %86 = add nuw nsw i64 %65, 7
  %87 = mul i64 %86, %1
  %88 = getelementptr inbounds { double, double }, ptr %0, i64 %87
  store <2 x double> %16, ptr %88, align 8, !tbaa !32
  %89 = add nuw nsw i64 %65, 8
  %90 = icmp eq i64 %89, %4
  br i1 %90, label %.loopexit, label %.preheader, !llvm.loop !126
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @buchar_linalg_copy_c128(ptr noundef writeonly captures(none) %0, i64 noundef %1, ptr noundef readonly captures(none) %2, i64 noundef %3, i64 noundef %4, i64 noundef %5) local_unnamed_addr #20 {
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
  %22 = load double, ptr %21, align 8, !tbaa !32, !noalias !127
  br label %32

23:                                               ; preds = %15
  %24 = getelementptr inbounds { double, double }, ptr %2, i64 %19
  %25 = load double, ptr %24, align 8, !tbaa !32
  %26 = getelementptr inbounds nuw i8, ptr %24, i64 8
  %27 = load double, ptr %26, align 8, !tbaa !32
  br label %32

28:                                               ; preds = %15
  %29 = getelementptr inbounds i64, ptr %2, i64 %19
  %30 = load i64, ptr %29, align 8, !tbaa !29, !noalias !127
  %31 = sitofp i64 %30 to double
  br label %32

32:                                               ; preds = %28, %23, %20
  %33 = phi double [ 0.000000e+00, %28 ], [ %27, %23 ], [ 0.000000e+00, %20 ]
  %34 = phi double [ %31, %28 ], [ %25, %23 ], [ %22, %20 ]
  store double %34, ptr %18, align 8, !tbaa !32
  %35 = getelementptr inbounds nuw i8, ptr %18, i64 8
  store double %33, ptr %35, align 8, !tbaa !32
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
  %43 = load double, ptr %42, align 8, !tbaa !32
  %44 = getelementptr inbounds nuw i8, ptr %42, i64 8
  %45 = load double, ptr %44, align 8, !tbaa !32
  store double %43, ptr %40, align 8, !tbaa !32
  %46 = getelementptr inbounds nuw i8, ptr %40, i64 8
  store double %45, ptr %46, align 8, !tbaa !32
  %47 = or disjoint i64 %38, 1
  %48 = mul i64 %47, %1
  %49 = getelementptr inbounds { double, double }, ptr %0, i64 %48
  %50 = mul i64 %47, %3
  %51 = getelementptr inbounds { double, double }, ptr %2, i64 %50
  %52 = load double, ptr %51, align 8, !tbaa !32
  %53 = getelementptr inbounds nuw i8, ptr %51, i64 8
  %54 = load double, ptr %53, align 8, !tbaa !32
  br label %76

.thread2:                                         ; preds = %37
  %55 = getelementptr inbounds double, ptr %2, i64 %41
  %56 = load double, ptr %55, align 8, !tbaa !32, !noalias !127
  store double %56, ptr %40, align 8, !tbaa !32
  %57 = getelementptr inbounds nuw i8, ptr %40, i64 8
  store double 0.000000e+00, ptr %57, align 8, !tbaa !32
  %58 = or disjoint i64 %38, 1
  %59 = mul i64 %58, %1
  %60 = getelementptr inbounds { double, double }, ptr %0, i64 %59
  %61 = mul i64 %58, %3
  %62 = getelementptr inbounds double, ptr %2, i64 %61
  %63 = load double, ptr %62, align 8, !tbaa !32, !noalias !127
  br label %76

64:                                               ; preds = %37
  %65 = getelementptr inbounds i64, ptr %2, i64 %41
  %66 = load i64, ptr %65, align 8, !tbaa !29, !noalias !127
  %67 = sitofp i64 %66 to double
  store double %67, ptr %40, align 8, !tbaa !32
  %68 = getelementptr inbounds nuw i8, ptr %40, i64 8
  store double 0.000000e+00, ptr %68, align 8, !tbaa !32
  %69 = or disjoint i64 %38, 1
  %70 = mul i64 %69, %1
  %71 = getelementptr inbounds { double, double }, ptr %0, i64 %70
  %72 = mul i64 %69, %3
  %73 = getelementptr inbounds i64, ptr %2, i64 %72
  %74 = load i64, ptr %73, align 8, !tbaa !29, !noalias !127
  %75 = sitofp i64 %74 to double
  br label %76

76:                                               ; preds = %64, %.thread, %.thread2
  %77 = phi ptr [ %71, %64 ], [ %49, %.thread ], [ %60, %.thread2 ]
  %78 = phi double [ 0.000000e+00, %64 ], [ %54, %.thread ], [ 0.000000e+00, %.thread2 ]
  %79 = phi double [ %75, %64 ], [ %52, %.thread ], [ %63, %.thread2 ]
  store double %79, ptr %77, align 8, !tbaa !32
  %80 = getelementptr inbounds nuw i8, ptr %77, i64 8
  store double %78, ptr %80, align 8, !tbaa !32
  %81 = add nuw i64 %38, 2
  %82 = icmp eq i64 %81, %12
  br i1 %82, label %13, label %37, !llvm.loop !57
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #5 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.126, ptr noundef nonnull @.str.102) #27
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.126, ptr noundef %0) #27
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.144)
  tail call void @exit(i32 noundef 1) #28
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #5 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.126, ptr noundef nonnull @.str.2.104) #27
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.126, ptr noundef %0) #27
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.126, ptr noundef nonnull @.str.3.105) #27
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.108, i64 noundef %1) #27
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.145)
  tail call void @exit(i32 noundef 1) #28
  unreachable
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define ptr @bucle_arc_retain(ptr returned captures(address_is_null, ret: address, provenance) %0) local_unnamed_addr #21 {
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
define internal void @buchar_string_arc_destructor(ptr noundef readonly captures(none) %0) #22 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !130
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.113) #27
  unreachable

19:                                               ; preds = %bucle_arc_alloc.exit.i
  %20 = getelementptr i8, ptr %hdr.i.i, i64 24
  store i64 %1, ptr %20, align 8, !tbaa !133
  %21 = add i64 %1, 1
  %22 = icmp slt i64 %21, 0
  br i1 %22, label %23, label %24

23:                                               ; preds = %19
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.113, i64 noundef %21) #27
  unreachable

24:                                               ; preds = %19
  %25 = tail call i64 @llvm.umax.i64(i64 %21, i64 1)
  %26 = tail call ptr @malloc(i64 noundef %25) #30
  %27 = icmp eq ptr %26, null
  br i1 %27, label %28, label %buchar_string_alloc.exit

28:                                               ; preds = %24
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.113) #27
  unreachable

buchar_string_alloc.exit:                         ; preds = %24
  %29 = getelementptr i8, ptr %hdr.i.i, i64 32
  store ptr %26, ptr %29, align 8, !tbaa !130
  store i8 0, ptr %26, align 1, !tbaa !134
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %26, ptr align 1 %0, i64 %1, i1 false)
  %30 = getelementptr inbounds i8, ptr %26, i64 %1
  store i8 0, ptr %30, align 1, !tbaa !134
  store i64 %1, ptr %payload.i.i, align 8, !tbaa !135
  ret ptr %payload.i.i
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i64 0, 2) i64 @buchar_string_eq(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #23 {
  %3 = load i64, ptr %0, align 8, !tbaa !135
  %4 = load i64, ptr %1, align 8, !tbaa !135
  %5 = icmp eq i64 %3, %4
  br i1 %5, label %6, label %14

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %8 = load ptr, ptr %7, align 8, !tbaa !130
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %10 = load ptr, ptr %9, align 8, !tbaa !130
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
  %3 = load ptr, ptr %2, align 8, !tbaa !130
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.126, ptr noundef %3) #27
  ret void
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i64 0, 2) i64 @buchar_variant_eq(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #23 {
  %3 = load i64, ptr %0, align 8, !tbaa !136
  %4 = load i64, ptr %1, align 8, !tbaa !136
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
  %9 = load i64, ptr %8, align 8, !tbaa !29
  %10 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %11 = load i64, ptr %10, align 8, !tbaa !29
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
  %33 = load i64, ptr %32, align 8, !tbaa !29
  %34 = inttoptr i64 %33 to ptr
  %35 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %36 = load i64, ptr %35, align 8, !tbaa !29
  %37 = inttoptr i64 %36 to ptr
  %38 = load i64, ptr %34, align 8, !tbaa !135
  %39 = load i64, ptr %37, align 8, !tbaa !135
  %40 = icmp eq i64 %38, %39
  br i1 %40, label %41, label %buchar_string_eq.exit

41:                                               ; preds = %31
  %42 = getelementptr inbounds nuw i8, ptr %34, i64 16
  %43 = load ptr, ptr %42, align 8, !tbaa !130
  %44 = getelementptr inbounds nuw i8, ptr %37, i64 16
  %45 = load ptr, ptr %44, align 8, !tbaa !130
  %46 = tail call i32 @memcmp(ptr noundef %43, ptr noundef %45, i64 noundef %38)
  %47 = icmp eq i32 %46, 0
  br label %buchar_string_eq.exit

buchar_string_eq.exit:                            ; preds = %41, %31, %6, %19, %25, %2, %13, %7
  %.shrunk = phi i1 [ false, %6 ], [ %30, %25 ], [ %12, %7 ], [ %18, %13 ], [ false, %2 ], [ false, %19 ], [ %47, %41 ], [ false, %31 ]
  %48 = zext i1 %.shrunk to i64
  ret i64 %48
}

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #24

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #24

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.copysign.f64(double, double) #25

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #26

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
attributes #10 = { mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem0: none, target_mem1: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #11 = { mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #12 = { mustprogress nofree norecurse nosync nounwind willreturn memory(write, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #13 = { nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #14 = { mustprogress nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write) }
attributes #15 = { mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #16 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #17 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #18 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #19 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: read) "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #20 = { nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #21 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable }
attributes #22 = { mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #23 = { mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #24 = { nofree nounwind }
attributes #25 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #26 = { nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #27 = { nounwind }
attributes #28 = { cold noreturn nounwind }
attributes #29 = { allocsize(0,1) }
attributes #30 = { allocsize(0) }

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
!24 = !{!25, !27, i64 8}
!25 = !{!"BucharDynArray", !26, i64 0, !27, i64 8, !28, i64 16, !28, i64 24, !28, i64 32, !26, i64 40}
!26 = !{!"any pointer", !17, i64 0}
!27 = !{!"p1 long long", !26, i64 0}
!28 = !{!"long long", !17, i64 0}
!29 = !{!28, !28, i64 0}
!30 = !{!25, !26, i64 0}
!31 = !{!25, !28, i64 32}
!32 = !{!33, !33, i64 0}
!33 = !{!"double", !17, i64 0}
!34 = !{!35}
!35 = distinct !{!35, !36, !"buchar_linalg_load_number: argument 0"}
!36 = distinct !{!36, !"buchar_linalg_load_number"}
!37 = distinct !{!37, !38}
!38 = !{!"llvm.loop.mustprogress"}
!39 = !{!40}
!40 = distinct !{!40, !41, !"buchar_linalg_load_number: argument 0"}
!41 = distinct !{!41, !"buchar_linalg_load_number"}
!42 = distinct !{!42, !38}
!43 = distinct !{!43, !38}
!44 = !{!45}
!45 = distinct !{!45, !46, !"buchar_linalg_load_number: argument 0"}
!46 = distinct !{!46, !"buchar_linalg_load_number"}
!47 = distinct !{!47, !38}
!48 = !{!49}
!49 = distinct !{!49, !50, !"buchar_linalg_load_number: argument 0"}
!50 = distinct !{!50, !"buchar_linalg_load_number"}
!51 = !{!52}
!52 = distinct !{!52, !53, !"buchar_linalg_load_number: argument 0"}
!53 = distinct !{!53, !"buchar_linalg_load_number"}
!54 = !{!55}
!55 = distinct !{!55, !56, !"buchar_linalg_load_number: argument 0"}
!56 = distinct !{!56, !"buchar_linalg_load_number"}
!57 = distinct !{!57, !38}
!58 = !{!59}
!59 = distinct !{!59, !60, !"buchar_linalg_load_number: argument 0"}
!60 = distinct !{!60, !"buchar_linalg_load_number"}
!61 = !{!62}
!62 = distinct !{!62, !63, !"buchar_linalg_load_number: argument 0"}
!63 = distinct !{!63, !"buchar_linalg_load_number"}
!64 = distinct !{!64, !38}
!65 = !{!66}
!66 = distinct !{!66, !67, !"buchar_linalg_load_number: argument 0"}
!67 = distinct !{!67, !"buchar_linalg_load_number"}
!68 = distinct !{!68, !38}
!69 = !{!70}
!70 = distinct !{!70, !71, !"buchar_linalg_load_number: argument 0"}
!71 = distinct !{!71, !"buchar_linalg_load_number"}
!72 = !{!25, !26, i64 40}
!73 = !{!25, !28, i64 24}
!74 = !{!25, !28, i64 16}
!75 = distinct !{!75, !38}
!76 = distinct !{!76, !77}
!77 = !{!"llvm.loop.unroll.disable"}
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
!117 = !{!118}
!118 = distinct !{!118, !119, !"buchar_linalg_load_number: argument 0"}
!119 = distinct !{!119, !"buchar_linalg_load_number"}
!120 = distinct !{!120, !38, !121, !122}
!121 = !{!"llvm.loop.isvectorized", i32 1}
!122 = !{!"llvm.loop.unroll.runtime.disable"}
!123 = !{!"branch_weights", i32 4, i32 12}
!124 = distinct !{!124, !38, !121, !122}
!125 = distinct !{!125, !77}
!126 = distinct !{!126, !38, !121}
!127 = !{!128}
!128 = distinct !{!128, !129, !"buchar_linalg_load_number: argument 0"}
!129 = distinct !{!129, !"buchar_linalg_load_number"}
!130 = !{!131, !132, i64 16}
!131 = !{!"BucleString", !28, i64 0, !28, i64 8, !132, i64 16}
!132 = !{!"p1 omnipotent char", !26, i64 0}
!133 = !{!131, !28, i64 8}
!134 = !{!17, !17, i64 0}
!135 = !{!131, !28, i64 0}
!136 = !{!137, !28, i64 0}
!137 = !{!"BucharVariant", !28, i64 0, !17, i64 8}
