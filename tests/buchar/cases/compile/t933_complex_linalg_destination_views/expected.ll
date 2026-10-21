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
@.str.1.43 = private unnamed_addr constant [3 x i8] c"%g\00", align 1
@.str.2.44 = private unnamed_addr constant [4 x i8] c"%+g\00", align 1
@kBucharDynArrayTypeId = internal unnamed_addr global i32 0, align 4
@kBucharDynArrayDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str.48, i64 40, ptr @buchar_dynarray_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str.48 = private unnamed_addr constant [9 x i8] c"dynarray\00", align 1
@.str.2.50 = private unnamed_addr constant [16 x i8] c"dynarray index \00", align 1
@.str.3.51 = private unnamed_addr constant [19 x i8] c" out of range [0, \00", align 1
@.str.100 = private unnamed_addr constant [34 x i8] c"runtime error: out of memory in '\00", align 1
@.str.2.102 = private unnamed_addr constant [17 x i8] c"runtime error: '\00", align 1
@.str.3.103 = private unnamed_addr constant [15 x i8] c"' cannot hold \00", align 1
@.str.6.106 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@kBucharStringTypeId = internal unnamed_addr global i32 0, align 4
@kBucharStringDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str.111, i64 24, ptr @buchar_string_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str.111 = private unnamed_addr constant [7 x i8] c"string\00", align 1
@.str.15.126 = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat
@.bucle_arc_site = private unnamed_addr constant [18 x i8] c"ARC type registry\00", align 1
@str = private unnamed_addr constant [2 x i8] c")\00", align 1
@str.147 = private unnamed_addr constant [2 x i8] c"'\00", align 1
@str.148 = private unnamed_addr constant [10 x i8] c" elements\00", align 1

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
  %9 = call noundef nonnull align 8 dereferenceable(48) ptr @buchar_dynarray_new_shaped(i64 1, i64 8, ptr nonnull %0)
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
  %19 = call noundef nonnull align 8 dereferenceable(48) ptr @buchar_dynarray_new_shaped(i64 1, i64 8, ptr nonnull %1)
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
  %29 = call noundef nonnull align 8 dereferenceable(48) ptr @buchar_dynarray_new_shaped(i64 1, i64 16, ptr nonnull %2)
  %30 = load ptr, ptr %29, align 8, !tbaa !24
  %31 = getelementptr inbounds nuw i8, ptr %29, i64 24
  store <2 x double> splat (double 1.000000e+00), ptr %30, align 8
  %32 = load ptr, ptr %29, align 8, !tbaa !24
  %33 = load i64, ptr %31, align 8, !tbaa !26
  %34 = getelementptr inbounds i8, ptr %32, i64 %33
  store <2 x double> <double 2.000000e+00, double -1.000000e+00>, ptr %34, align 8
  %35 = load ptr, ptr %29, align 8, !tbaa !24
  %36 = load i64, ptr %31, align 8, !tbaa !26
  %37 = shl i64 %36, 1
  %38 = getelementptr inbounds i8, ptr %35, i64 %37
  store <2 x double> <double 0.000000e+00, double 1.000000e+00>, ptr %38, align 8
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
  %44 = call noundef nonnull align 8 dereferenceable(48) ptr @buchar_dynarray_new_shaped(i64 1, i64 16, ptr nonnull %3)
  %45 = load ptr, ptr %44, align 8, !tbaa !24
  %46 = load ptr, ptr %39, align 8, !tbaa !24
  %47 = load ptr, ptr %29, align 8, !tbaa !24
  %48 = icmp sgt i64 %41, 0
  br i1 %48, label %.preheader.i, label %buchar_linalg_hadamard_c128.exit

.preheader.i:                                     ; preds = %linalg.extent.ok1, %.preheader.i
  %49 = phi i64 [ %63, %.preheader.i ], [ 0, %linalg.extent.ok1 ]
  %50 = getelementptr inbounds nuw { double, double }, ptr %45, i64 %49
  %51 = getelementptr inbounds nuw double, ptr %46, i64 %49
  %52 = load double, ptr %51, align 8, !tbaa !28, !noalias !30
  %53 = getelementptr inbounds nuw { double, double }, ptr %47, i64 %49
  %54 = load <2 x double>, ptr %53, align 8, !tbaa !28
  %55 = insertelement <2 x double> poison, double %52, i64 0
  %56 = shufflevector <2 x double> %55, <2 x double> poison, <2 x i32> zeroinitializer
  %57 = fmul <2 x double> %56, %54
  %58 = fmul <2 x double> %54, zeroinitializer
  %59 = shufflevector <2 x double> %58, <2 x double> poison, <2 x i32> <i32 1, i32 0>
  %60 = fsub <2 x double> %57, %59
  %61 = fadd <2 x double> %57, %59
  %62 = shufflevector <2 x double> %60, <2 x double> %61, <2 x i32> <i32 0, i32 3>
  store <2 x double> %62, ptr %50, align 8, !tbaa !28
  %63 = add nuw nsw i64 %49, 1
  %64 = icmp eq i64 %63, %41
  br i1 %64, label %buchar_linalg_hadamard_c128.exit, label %.preheader.i, !llvm.loop !33

buchar_linalg_hadamard_c128.exit:                 ; preds = %.preheader.i, %linalg.extent.ok1
  store ptr %44, ptr @__bucle.src.11.elementwise, align 8
  %65 = load ptr, ptr @__bucle.src.8.integers, align 8
  %66 = getelementptr inbounds nuw i8, ptr %65, i64 40
  %67 = load i64, ptr %66, align 8, !tbaa !26
  store i64 %67, ptr %4, align 8
  %68 = call noundef nonnull align 8 dereferenceable(48) ptr @buchar_dynarray_new_shaped(i64 1, i64 16, ptr nonnull %4)
  %69 = load ptr, ptr %68, align 8, !tbaa !24
  %70 = load ptr, ptr %65, align 8, !tbaa !24
  %71 = icmp sgt i64 %67, 0
  br i1 %71, label %72, label %buchar_linalg_scale_c128.exit

72:                                               ; preds = %buchar_linalg_hadamard_c128.exit
  %73 = and i64 %67, 1
  %74 = icmp eq i64 %67, 1
  br i1 %74, label %79, label %75

75:                                               ; preds = %72
  %76 = and i64 %67, 9223372036854775806
  br label %87

77:                                               ; preds = %87
  %78 = icmp eq i64 %73, 0
  br i1 %78, label %buchar_linalg_scale_c128.exit, label %79

79:                                               ; preds = %77, %72
  %80 = phi i64 [ 0, %72 ], [ %76, %77 ]
  %81 = getelementptr inbounds nuw { double, double }, ptr %69, i64 %80
  %82 = getelementptr inbounds nuw i64, ptr %70, i64 %80
  %83 = load i64, ptr %82, align 8, !tbaa !38, !noalias !40
  %84 = sitofp i64 %83 to double
  %85 = tail call double @llvm.copysign.f64(double 0.000000e+00, double %84)
  store double %85, ptr %81, align 8, !tbaa !28
  %86 = getelementptr inbounds nuw i8, ptr %81, i64 8
  store double %84, ptr %86, align 8, !tbaa !28
  br label %buchar_linalg_scale_c128.exit

87:                                               ; preds = %87, %75
  %88 = phi i64 [ 0, %75 ], [ %102, %87 ]
  %89 = getelementptr inbounds { double, double }, ptr %69, i64 %88
  %90 = getelementptr inbounds i64, ptr %70, i64 %88
  %91 = load i64, ptr %90, align 8, !tbaa !38, !noalias !40
  %92 = sitofp i64 %91 to double
  %93 = tail call double @llvm.copysign.f64(double 0.000000e+00, double %92)
  store double %93, ptr %89, align 8, !tbaa !28
  %94 = getelementptr inbounds nuw i8, ptr %89, i64 8
  store double %92, ptr %94, align 8, !tbaa !28
  %95 = or disjoint i64 %88, 1
  %96 = getelementptr inbounds { double, double }, ptr %69, i64 %95
  %97 = getelementptr inbounds i64, ptr %70, i64 %95
  %98 = load i64, ptr %97, align 8, !tbaa !38, !noalias !40
  %99 = sitofp i64 %98 to double
  %100 = tail call double @llvm.copysign.f64(double 0.000000e+00, double %99)
  store double %100, ptr %96, align 8, !tbaa !28
  %101 = getelementptr inbounds nuw i8, ptr %96, i64 8
  store double %99, ptr %101, align 8, !tbaa !28
  %102 = add nuw i64 %88, 2
  %103 = icmp eq i64 %102, %76
  br i1 %103, label %77, label %87, !llvm.loop !43

buchar_linalg_scale_c128.exit:                    ; preds = %buchar_linalg_hadamard_c128.exit, %77, %79
  store ptr %68, ptr @__bucle.src.6.scaled, align 8
  %104 = load ptr, ptr @__bucle.src.6.values, align 8
  %105 = getelementptr inbounds nuw i8, ptr %104, i64 40
  %106 = load i64, ptr %105, align 8, !tbaa !26
  store i64 %106, ptr %5, align 8
  %107 = call noundef nonnull align 8 dereferenceable(48) ptr @buchar_dynarray_new_shaped(i64 1, i64 16, ptr nonnull %5)
  %108 = load ptr, ptr %107, align 8, !tbaa !24
  %109 = load ptr, ptr %104, align 8, !tbaa !24
  %110 = icmp sgt i64 %106, 0
  br i1 %110, label %.preheader397, label %buchar_linalg_divide_c128.exit

.preheader397:                                    ; preds = %buchar_linalg_scale_c128.exit, %.preheader397
  %111 = phi i64 [ %122, %.preheader397 ], [ 0, %buchar_linalg_scale_c128.exit ]
  %112 = getelementptr inbounds nuw { double, double }, ptr %108, i64 %111
  %113 = getelementptr inbounds nuw { double, double }, ptr %109, i64 %111
  %114 = getelementptr inbounds nuw i8, ptr %113, i64 8
  %115 = load double, ptr %114, align 8, !tbaa !28
  %116 = load double, ptr %113, align 8, !tbaa !28
  %117 = fsub double %115, %116
  %118 = fadd double %115, %116
  %119 = insertelement <2 x double> poison, double %118, i64 0
  %120 = insertelement <2 x double> %119, double %117, i64 1
  %121 = fmul <2 x double> %120, splat (double 5.000000e-01)
  store <2 x double> %121, ptr %112, align 8, !tbaa !28
  %122 = add nuw nsw i64 %111, 1
  %123 = icmp eq i64 %122, %106
  br i1 %123, label %buchar_linalg_divide_c128.exit, label %.preheader397, !llvm.loop !44

buchar_linalg_divide_c128.exit:                   ; preds = %.preheader397, %buchar_linalg_scale_c128.exit
  store ptr %107, ptr @__bucle.src.7.divided, align 8
  %124 = load ptr, ptr @__bucle.src.11.elementwise, align 8, !tbaa !24, !nonnull !45, !dereferenceable !46, !align !47, !noundef !45
  %125 = getelementptr inbounds nuw i8, ptr %124, i64 40
  %126 = load i64, ptr %125, align 8, !tbaa !26
  %127 = icmp sgt i64 %126, 0
  br i1 %127, label %buchar_dynarray_addr1.exit, label %128

128:                                              ; preds = %buchar_linalg_divide_c128.exit
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 0, i64 noundef %126)
  unreachable

buchar_dynarray_addr1.exit:                       ; preds = %buchar_linalg_divide_c128.exit
  %129 = load ptr, ptr %124, align 8, !tbaa !24
  %.unpack = load double, ptr %129, align 8
  %.elt69 = getelementptr inbounds nuw i8, ptr %129, i64 8
  %.unpack70 = load double, ptr %.elt69, align 8
  %130 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.43, double noundef %.unpack) #26
  %131 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.44, double noundef %.unpack70) #26
  %putchar.i = tail call i32 @putchar(i32 105)
  %putchar.i204 = tail call i32 @putchar(i32 10)
  %132 = load ptr, ptr @__bucle.src.11.elementwise, align 8, !tbaa !24, !nonnull !45, !dereferenceable !46, !align !47, !noundef !45
  %133 = getelementptr inbounds nuw i8, ptr %132, i64 40
  %134 = load i64, ptr %133, align 8, !tbaa !26
  %135 = icmp sgt i64 %134, 2
  br i1 %135, label %buchar_dynarray_addr1.exit205, label %136

136:                                              ; preds = %buchar_dynarray_addr1.exit
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 2, i64 noundef %134)
  unreachable

buchar_dynarray_addr1.exit205:                    ; preds = %buchar_dynarray_addr1.exit
  %137 = load ptr, ptr %132, align 8, !tbaa !24
  %138 = getelementptr inbounds nuw i8, ptr %132, i64 24
  %139 = load i64, ptr %138, align 8, !tbaa !26
  %140 = shl i64 %139, 1
  %141 = getelementptr inbounds i8, ptr %137, i64 %140
  %.unpack73 = load double, ptr %141, align 8
  %.elt74 = getelementptr inbounds nuw i8, ptr %141, i64 8
  %.unpack75 = load double, ptr %.elt74, align 8
  %142 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.43, double noundef %.unpack73) #26
  %143 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.44, double noundef %.unpack75) #26
  %putchar.i206 = tail call i32 @putchar(i32 105)
  %putchar.i207 = tail call i32 @putchar(i32 10)
  %144 = load ptr, ptr @__bucle.src.6.scaled, align 8, !tbaa !24, !nonnull !45, !dereferenceable !46, !align !47, !noundef !45
  %145 = getelementptr inbounds nuw i8, ptr %144, i64 40
  %146 = load i64, ptr %145, align 8, !tbaa !26
  %147 = icmp sgt i64 %146, 2
  br i1 %147, label %buchar_dynarray_addr1.exit208, label %148

148:                                              ; preds = %buchar_dynarray_addr1.exit205
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 2, i64 noundef %146)
  unreachable

buchar_dynarray_addr1.exit208:                    ; preds = %buchar_dynarray_addr1.exit205
  %149 = load ptr, ptr %144, align 8, !tbaa !24
  %150 = getelementptr inbounds nuw i8, ptr %144, i64 24
  %151 = load i64, ptr %150, align 8, !tbaa !26
  %152 = shl i64 %151, 1
  %153 = getelementptr inbounds i8, ptr %149, i64 %152
  %.unpack78 = load double, ptr %153, align 8
  %.elt79 = getelementptr inbounds nuw i8, ptr %153, i64 8
  %.unpack80 = load double, ptr %.elt79, align 8
  %154 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.43, double noundef %.unpack78) #26
  %155 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.44, double noundef %.unpack80) #26
  %putchar.i209 = tail call i32 @putchar(i32 105)
  %putchar.i210 = tail call i32 @putchar(i32 10)
  %156 = load ptr, ptr @__bucle.src.7.divided, align 8, !tbaa !24, !nonnull !45, !dereferenceable !46, !align !47, !noundef !45
  %157 = getelementptr inbounds nuw i8, ptr %156, i64 40
  %158 = load i64, ptr %157, align 8, !tbaa !26
  %159 = icmp sgt i64 %158, 0
  br i1 %159, label %buchar_dynarray_addr1.exit211, label %160

160:                                              ; preds = %buchar_dynarray_addr1.exit208
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 0, i64 noundef %158)
  unreachable

buchar_dynarray_addr1.exit211:                    ; preds = %buchar_dynarray_addr1.exit208
  %161 = load ptr, ptr %156, align 8, !tbaa !24
  %.unpack83 = load double, ptr %161, align 8
  %.elt84 = getelementptr inbounds nuw i8, ptr %161, i64 8
  %.unpack85 = load double, ptr %.elt84, align 8
  %162 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.43, double noundef %.unpack83) #26
  %163 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.44, double noundef %.unpack85) #26
  %putchar.i212 = tail call i32 @putchar(i32 105)
  %putchar.i213 = tail call i32 @putchar(i32 10)
  store i64 3, ptr %6, align 8
  %164 = call noundef nonnull align 8 dereferenceable(48) ptr @buchar_dynarray_new_shaped(i64 1, i64 16, ptr nonnull %6)
  %165 = load ptr, ptr %164, align 8, !tbaa !24
  %166 = getelementptr inbounds nuw i8, ptr %164, i64 24
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %165, i8 0, i64 16, i1 false)
  %167 = load ptr, ptr %164, align 8, !tbaa !24
  %168 = load i64, ptr %166, align 8, !tbaa !26
  %169 = getelementptr inbounds i8, ptr %167, i64 %168
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %169, i8 0, i64 16, i1 false)
  %170 = load ptr, ptr %164, align 8, !tbaa !24
  %171 = load i64, ptr %166, align 8, !tbaa !26
  %172 = shl i64 %171, 1
  %173 = getelementptr inbounds i8, ptr %170, i64 %172
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %173, i8 0, i64 16, i1 false)
  store ptr %164, ptr @__bucle.src.11.destination, align 8
  %174 = load ptr, ptr @__bucle.src.8.integers, align 8
  %175 = getelementptr inbounds nuw i8, ptr %174, i64 40
  %176 = load i64, ptr %175, align 8, !tbaa !26
  %177 = getelementptr inbounds nuw i8, ptr %164, i64 40
  %178 = load i64, ptr %177, align 8, !tbaa !26
  %.not103 = icmp eq i64 %178, %176
  br i1 %.not103, label %linalg.extent.ok3, label %linalg.extent.err2

linalg.extent.err2:                               ; preds = %buchar_dynarray_addr1.exit211
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.656, ptr nonnull @.str.lit.657, i64 %176, i64 %178)
  unreachable

linalg.extent.ok3:                                ; preds = %buchar_dynarray_addr1.exit211
  %179 = load ptr, ptr %164, align 8, !tbaa !24
  %180 = load ptr, ptr %174, align 8, !tbaa !24
  %181 = icmp sgt i64 %176, 0
  br i1 %181, label %182, label %buchar_linalg_axpy_c128.exit.thread

182:                                              ; preds = %linalg.extent.ok3, %182
  %183 = phi i64 [ %194, %182 ], [ 0, %linalg.extent.ok3 ]
  %184 = getelementptr inbounds nuw { double, double }, ptr %179, i64 %183
  %185 = getelementptr inbounds nuw i64, ptr %180, i64 %183
  %186 = load i64, ptr %185, align 8, !tbaa !38, !noalias !48
  %187 = sitofp i64 %186 to double
  %188 = insertelement <2 x double> poison, double %187, i64 0
  %189 = shufflevector <2 x double> %188, <2 x double> poison, <2 x i32> zeroinitializer
  %190 = fmul <2 x double> %189, <double 0.000000e+00, double 1.000000e+00>
  %191 = fadd <2 x double> %190, <double -0.000000e+00, double 0.000000e+00>
  %192 = load <2 x double>, ptr %184, align 8, !tbaa !28
  %193 = fadd <2 x double> %192, %191
  store <2 x double> %193, ptr %184, align 8, !tbaa !28
  %194 = add nuw nsw i64 %183, 1
  %195 = icmp eq i64 %194, %176
  br i1 %195, label %buchar_linalg_axpy_c128.exit, label %182, !llvm.loop !51

buchar_linalg_axpy_c128.exit:                     ; preds = %182
  %196 = icmp samesign ugt i64 %176, 2
  br i1 %196, label %buchar_dynarray_addr1.exit215, label %buchar_linalg_axpy_c128.exit.thread

buchar_linalg_axpy_c128.exit.thread:              ; preds = %linalg.extent.ok3, %buchar_linalg_axpy_c128.exit
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 2, i64 noundef %176)
  unreachable

buchar_dynarray_addr1.exit215:                    ; preds = %buchar_linalg_axpy_c128.exit
  %197 = load i64, ptr %166, align 8, !tbaa !26
  %198 = shl i64 %197, 1
  %199 = getelementptr inbounds i8, ptr %179, i64 %198
  %.unpack106 = load double, ptr %199, align 8
  %.elt107 = getelementptr inbounds nuw i8, ptr %199, i64 8
  %.unpack108 = load double, ptr %.elt107, align 8
  %200 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.43, double noundef %.unpack106) #26
  %201 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.44, double noundef %.unpack108) #26
  %putchar.i216 = tail call i32 @putchar(i32 105)
  %putchar.i217 = tail call i32 @putchar(i32 10)
  %202 = load ptr, ptr @__bucle.src.5.reals, align 8
  %203 = load ptr, ptr @__bucle.src.11.destination, align 8, !tbaa !24
  %204 = getelementptr inbounds nuw i8, ptr %202, i64 40
  %205 = load i64, ptr %204, align 8, !tbaa !26
  %206 = getelementptr inbounds nuw i8, ptr %203, i64 40
  %207 = load i64, ptr %206, align 8, !tbaa !26
  %.not114 = icmp eq i64 %207, %205
  br i1 %.not114, label %linalg.extent.ok5, label %linalg.extent.err4

linalg.extent.err4:                               ; preds = %buchar_dynarray_addr1.exit215
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.276, ptr nonnull @.str.lit.657, i64 %205, i64 %207)
  unreachable

linalg.extent.ok5:                                ; preds = %buchar_dynarray_addr1.exit215
  %208 = load ptr, ptr %203, align 8, !tbaa !24
  %209 = getelementptr inbounds nuw i8, ptr %203, i64 24
  %210 = load ptr, ptr %202, align 8, !tbaa !24
  %211 = icmp sgt i64 %205, 0
  br i1 %211, label %212, label %buchar_linalg_scale_c128.exit218.thread449

212:                                              ; preds = %linalg.extent.ok5
  %213 = and i64 %205, 1
  %214 = icmp eq i64 %205, 1
  br i1 %214, label %buchar_linalg_scale_c128.exit218.thread449.critedge, label %215

215:                                              ; preds = %212
  %216 = and i64 %205, 9223372036854775806
  br label %219

217:                                              ; preds = %219
  %218 = icmp eq i64 %213, 0
  br i1 %218, label %buchar_dynarray_addr1.exit219, label %buchar_linalg_scale_c128.exit218

219:                                              ; preds = %219, %215
  %220 = phi i64 [ 0, %215 ], [ %234, %219 ]
  %221 = getelementptr inbounds { double, double }, ptr %208, i64 %220
  %222 = getelementptr inbounds double, ptr %210, i64 %220
  %223 = load double, ptr %222, align 8, !tbaa !28, !noalias !52
  %224 = fmul double %223, 0.000000e+00
  %225 = fadd double %223, 0.000000e+00
  store double %224, ptr %221, align 8, !tbaa !28
  %226 = getelementptr inbounds nuw i8, ptr %221, i64 8
  store double %225, ptr %226, align 8, !tbaa !28
  %227 = or disjoint i64 %220, 1
  %228 = getelementptr inbounds { double, double }, ptr %208, i64 %227
  %229 = getelementptr inbounds double, ptr %210, i64 %227
  %230 = load double, ptr %229, align 8, !tbaa !28, !noalias !52
  %231 = fmul double %230, 0.000000e+00
  %232 = fadd double %230, 0.000000e+00
  store double %231, ptr %228, align 8, !tbaa !28
  %233 = getelementptr inbounds nuw i8, ptr %228, i64 8
  store double %232, ptr %233, align 8, !tbaa !28
  %234 = add nuw i64 %220, 2
  %235 = icmp eq i64 %234, %216
  br i1 %235, label %217, label %219, !llvm.loop !43

buchar_linalg_scale_c128.exit218:                 ; preds = %217
  %236 = getelementptr inbounds nuw { double, double }, ptr %208, i64 %216
  %237 = getelementptr inbounds nuw double, ptr %210, i64 %216
  %238 = load double, ptr %237, align 8, !tbaa !28, !noalias !52
  %239 = fmul double %238, 0.000000e+00
  %240 = fadd double %238, 0.000000e+00
  store double %239, ptr %236, align 8, !tbaa !28
  %241 = getelementptr inbounds nuw i8, ptr %236, i64 8
  store double %240, ptr %241, align 8, !tbaa !28
  br label %buchar_dynarray_addr1.exit219

buchar_linalg_scale_c128.exit218.thread449.critedge: ; preds = %212
  %242 = load double, ptr %210, align 8, !tbaa !28, !noalias !52
  %243 = fmul double %242, 0.000000e+00
  %244 = fadd double %242, 0.000000e+00
  store double %243, ptr %208, align 8, !tbaa !28
  %245 = getelementptr inbounds nuw i8, ptr %208, i64 8
  store double %244, ptr %245, align 8, !tbaa !28
  br label %buchar_linalg_scale_c128.exit218.thread449

buchar_linalg_scale_c128.exit218.thread449:       ; preds = %buchar_linalg_scale_c128.exit218.thread449.critedge, %linalg.extent.ok5
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 1, i64 noundef %205)
  unreachable

buchar_dynarray_addr1.exit219:                    ; preds = %buchar_linalg_scale_c128.exit218, %217
  %246 = load i64, ptr %209, align 8, !tbaa !26
  %247 = getelementptr inbounds i8, ptr %208, i64 %246
  %.unpack117 = load double, ptr %247, align 8
  %.elt118 = getelementptr inbounds nuw i8, ptr %247, i64 8
  %.unpack119 = load double, ptr %.elt118, align 8
  %248 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.43, double noundef %.unpack117) #26
  %249 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.44, double noundef %.unpack119) #26
  %putchar.i220 = tail call i32 @putchar(i32 105)
  %putchar.i221 = tail call i32 @putchar(i32 10)
  %250 = load ptr, ptr @__bucle.src.6.values, align 8
  %251 = load ptr, ptr @__bucle.src.11.destination, align 8, !tbaa !24
  %252 = getelementptr inbounds nuw i8, ptr %250, i64 40
  %253 = load i64, ptr %252, align 8, !tbaa !26
  %254 = getelementptr inbounds nuw i8, ptr %251, i64 40
  %255 = load i64, ptr %254, align 8, !tbaa !26
  %.not122 = icmp eq i64 %255, %253
  br i1 %.not122, label %linalg.extent.ok7, label %linalg.extent.err6

linalg.extent.err6:                               ; preds = %buchar_dynarray_addr1.exit219
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.307, ptr nonnull @.str.lit.657, i64 %253, i64 %255)
  unreachable

linalg.extent.ok7:                                ; preds = %buchar_dynarray_addr1.exit219
  %256 = load ptr, ptr %251, align 8, !tbaa !24
  %257 = getelementptr inbounds nuw i8, ptr %251, i64 24
  %258 = load ptr, ptr %250, align 8, !tbaa !24
  %259 = icmp sgt i64 %253, 0
  br i1 %259, label %.preheader, label %buchar_linalg_divide_c128.exit226.thread

.preheader:                                       ; preds = %linalg.extent.ok7, %.preheader
  %260 = phi i64 [ %270, %.preheader ], [ 0, %linalg.extent.ok7 ]
  %261 = getelementptr inbounds nuw { double, double }, ptr %256, i64 %260
  %262 = getelementptr inbounds nuw { double, double }, ptr %258, i64 %260
  %263 = load <2 x double>, ptr %262, align 8, !tbaa !28
  %264 = fmul <2 x double> %263, zeroinitializer
  %265 = shufflevector <2 x double> %264, <2 x double> poison, <2 x i32> <i32 1, i32 0>
  %266 = fadd <2 x double> %263, %265
  %267 = fsub <2 x double> %263, %265
  %268 = shufflevector <2 x double> %266, <2 x double> %267, <2 x i32> <i32 0, i32 3>
  %269 = fmul <2 x double> %268, splat (double 5.000000e-01)
  store <2 x double> %269, ptr %261, align 8, !tbaa !28
  %270 = add nuw nsw i64 %260, 1
  %271 = icmp eq i64 %270, %253
  br i1 %271, label %buchar_linalg_divide_c128.exit226, label %.preheader, !llvm.loop !44

buchar_linalg_divide_c128.exit226:                ; preds = %.preheader
  %.not453 = icmp eq i64 %253, 1
  br i1 %.not453, label %buchar_linalg_divide_c128.exit226.thread, label %buchar_dynarray_addr1.exit227

buchar_linalg_divide_c128.exit226.thread:         ; preds = %linalg.extent.ok7, %buchar_linalg_divide_c128.exit226
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 1, i64 noundef %253)
  unreachable

buchar_dynarray_addr1.exit227:                    ; preds = %buchar_linalg_divide_c128.exit226
  %272 = load i64, ptr %257, align 8, !tbaa !26
  %273 = getelementptr inbounds i8, ptr %256, i64 %272
  %.unpack123 = load double, ptr %273, align 8
  %.elt124 = getelementptr inbounds nuw i8, ptr %273, i64 8
  %.unpack125 = load double, ptr %.elt124, align 8
  %274 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.43, double noundef %.unpack123) #26
  %275 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.44, double noundef %.unpack125) #26
  %putchar.i228 = tail call i32 @putchar(i32 105)
  %putchar.i229 = tail call i32 @putchar(i32 10)
  %276 = load ptr, ptr @__bucle.src.8.integers, align 8
  %277 = load ptr, ptr @__bucle.src.6.values, align 8
  %278 = load ptr, ptr @__bucle.src.11.destination, align 8, !tbaa !24
  %279 = getelementptr inbounds nuw i8, ptr %276, i64 40
  %280 = load i64, ptr %279, align 8, !tbaa !26
  %281 = getelementptr inbounds nuw i8, ptr %277, i64 40
  %282 = load i64, ptr %281, align 8, !tbaa !26
  %.not128 = icmp eq i64 %282, %280
  br i1 %.not128, label %linalg.extent.ok9, label %linalg.extent.err8

linalg.extent.err8:                               ; preds = %buchar_dynarray_addr1.exit227
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.343, ptr nonnull @.str.lit.606, i64 %280, i64 %282)
  unreachable

linalg.extent.ok9:                                ; preds = %buchar_dynarray_addr1.exit227
  %283 = getelementptr inbounds nuw i8, ptr %278, i64 40
  %284 = load i64, ptr %283, align 8, !tbaa !26
  %.not129 = icmp eq i64 %284, %280
  br i1 %.not129, label %linalg.extent.ok11, label %linalg.extent.err10

linalg.extent.err10:                              ; preds = %linalg.extent.ok9
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.343, ptr nonnull @.str.lit.657, i64 %280, i64 %284)
  unreachable

linalg.extent.ok11:                               ; preds = %linalg.extent.ok9
  %285 = load ptr, ptr %278, align 8, !tbaa !24
  %286 = getelementptr inbounds nuw i8, ptr %278, i64 24
  %287 = load ptr, ptr %276, align 8, !tbaa !24
  %288 = load ptr, ptr %277, align 8, !tbaa !24
  %289 = icmp sgt i64 %280, 0
  br i1 %289, label %.preheader.i231, label %buchar_linalg_hadamard_c128.exit233.thread

.preheader.i231:                                  ; preds = %linalg.extent.ok11, %.preheader.i231
  %290 = phi i64 [ %305, %.preheader.i231 ], [ 0, %linalg.extent.ok11 ]
  %291 = getelementptr inbounds nuw { double, double }, ptr %285, i64 %290
  %292 = getelementptr inbounds nuw i64, ptr %287, i64 %290
  %293 = load i64, ptr %292, align 8, !tbaa !38, !noalias !55
  %294 = sitofp i64 %293 to double
  %295 = getelementptr inbounds nuw { double, double }, ptr %288, i64 %290
  %296 = load <2 x double>, ptr %295, align 8, !tbaa !28
  %297 = insertelement <2 x double> poison, double %294, i64 0
  %298 = shufflevector <2 x double> %297, <2 x double> poison, <2 x i32> zeroinitializer
  %299 = fmul <2 x double> %296, %298
  %300 = fmul <2 x double> %296, zeroinitializer
  %301 = shufflevector <2 x double> %300, <2 x double> poison, <2 x i32> <i32 1, i32 0>
  %302 = fsub <2 x double> %299, %301
  %303 = fadd <2 x double> %299, %301
  %304 = shufflevector <2 x double> %302, <2 x double> %303, <2 x i32> <i32 0, i32 3>
  store <2 x double> %304, ptr %291, align 8, !tbaa !28
  %305 = add nuw nsw i64 %290, 1
  %306 = icmp eq i64 %305, %280
  br i1 %306, label %buchar_linalg_hadamard_c128.exit233, label %.preheader.i231, !llvm.loop !33

buchar_linalg_hadamard_c128.exit233:              ; preds = %.preheader.i231
  %307 = icmp samesign ugt i64 %280, 2
  br i1 %307, label %buchar_dynarray_addr1.exit234, label %buchar_linalg_hadamard_c128.exit233.thread

buchar_linalg_hadamard_c128.exit233.thread:       ; preds = %linalg.extent.ok11, %buchar_linalg_hadamard_c128.exit233
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 2, i64 noundef %280)
  unreachable

buchar_dynarray_addr1.exit234:                    ; preds = %buchar_linalg_hadamard_c128.exit233
  %308 = load i64, ptr %286, align 8, !tbaa !26
  %309 = shl i64 %308, 1
  %310 = getelementptr inbounds i8, ptr %285, i64 %309
  %.unpack130 = load double, ptr %310, align 8
  %.elt131 = getelementptr inbounds nuw i8, ptr %310, i64 8
  %.unpack132 = load double, ptr %.elt131, align 8
  %311 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.43, double noundef %.unpack130) #26
  %312 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.44, double noundef %.unpack132) #26
  %putchar.i235 = tail call i32 @putchar(i32 105)
  %putchar.i236 = tail call i32 @putchar(i32 10)
  %313 = load ptr, ptr @__bucle.src.11.destination, align 8, !tbaa !24
  %314 = getelementptr inbounds nuw i8, ptr %313, i64 40
  %315 = load i64, ptr %314, align 8, !tbaa !26
  %316 = alloca double, align 8
  store double 2.500000e+00, ptr %316, align 8
  %317 = load ptr, ptr %313, align 8, !tbaa !24
  call void @buchar_linalg_fill_c128(ptr %317, i64 1, ptr nonnull %316, i64 1, i64 %315)
  %318 = load ptr, ptr @__bucle.src.11.destination, align 8, !tbaa !24, !nonnull !45, !dereferenceable !46, !align !47, !noundef !45
  %319 = getelementptr inbounds nuw i8, ptr %318, i64 40
  %320 = load i64, ptr %319, align 8, !tbaa !26
  %321 = icmp sgt i64 %320, 0
  br i1 %321, label %buchar_dynarray_addr1.exit237, label %322

322:                                              ; preds = %buchar_dynarray_addr1.exit234
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 0, i64 noundef %320)
  unreachable

buchar_dynarray_addr1.exit237:                    ; preds = %buchar_dynarray_addr1.exit234
  %323 = load ptr, ptr %318, align 8, !tbaa !24
  %.unpack135 = load double, ptr %323, align 8
  %.elt136 = getelementptr inbounds nuw i8, ptr %323, i64 8
  %.unpack137 = load double, ptr %.elt136, align 8
  %324 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.43, double noundef %.unpack135) #26
  %325 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.44, double noundef %.unpack137) #26
  %putchar.i238 = tail call i32 @putchar(i32 105)
  %putchar.i239 = tail call i32 @putchar(i32 10)
  %326 = load ptr, ptr @__bucle.src.8.integers, align 8
  %327 = load ptr, ptr @__bucle.src.11.destination, align 8, !tbaa !24
  %328 = getelementptr inbounds nuw i8, ptr %326, i64 40
  %329 = load i64, ptr %328, align 8, !tbaa !26
  %330 = getelementptr inbounds nuw i8, ptr %327, i64 40
  %331 = load i64, ptr %330, align 8, !tbaa !26
  %.not140 = icmp eq i64 %331, %329
  br i1 %.not140, label %linalg.extent.ok13, label %linalg.extent.err12

linalg.extent.err12:                              ; preds = %buchar_dynarray_addr1.exit237
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.396, ptr nonnull @.str.lit.657, i64 %329, i64 %331)
  unreachable

linalg.extent.ok13:                               ; preds = %buchar_dynarray_addr1.exit237
  %332 = load ptr, ptr %327, align 8, !tbaa !24
  %333 = getelementptr inbounds nuw i8, ptr %327, i64 24
  %334 = load ptr, ptr %326, align 8, !tbaa !24
  %335 = icmp sgt i64 %329, 0
  br i1 %335, label %336, label %buchar_linalg_copy_c128.exit.thread450

336:                                              ; preds = %linalg.extent.ok13
  %337 = and i64 %329, 1
  %338 = icmp eq i64 %329, 1
  br i1 %338, label %buchar_linalg_copy_c128.exit, label %339

339:                                              ; preds = %336
  %340 = and i64 %329, 9223372036854775806
  br label %348

341:                                              ; preds = %348
  %342 = icmp eq i64 %337, 0
  br i1 %342, label %buchar_dynarray_addr1.exit240, label %buchar_linalg_copy_c128.exit.thread451

buchar_linalg_copy_c128.exit.thread451:           ; preds = %341
  %343 = getelementptr inbounds nuw { double, double }, ptr %332, i64 %340
  %344 = getelementptr inbounds nuw i64, ptr %334, i64 %340
  %345 = load i64, ptr %344, align 8, !tbaa !38, !noalias !58
  %346 = sitofp i64 %345 to double
  store double %346, ptr %343, align 8, !tbaa !28
  %347 = getelementptr inbounds nuw i8, ptr %343, i64 8
  store double 0.000000e+00, ptr %347, align 8, !tbaa !28
  br label %buchar_dynarray_addr1.exit240

348:                                              ; preds = %348, %339
  %349 = phi i64 [ 0, %339 ], [ %361, %348 ]
  %350 = getelementptr inbounds { double, double }, ptr %332, i64 %349
  %351 = getelementptr inbounds i64, ptr %334, i64 %349
  %352 = load i64, ptr %351, align 8, !tbaa !38, !noalias !58
  %353 = sitofp i64 %352 to double
  store double %353, ptr %350, align 8, !tbaa !28
  %354 = getelementptr inbounds nuw i8, ptr %350, i64 8
  store double 0.000000e+00, ptr %354, align 8, !tbaa !28
  %355 = or disjoint i64 %349, 1
  %356 = getelementptr inbounds { double, double }, ptr %332, i64 %355
  %357 = getelementptr inbounds i64, ptr %334, i64 %355
  %358 = load i64, ptr %357, align 8, !tbaa !38, !noalias !58
  %359 = sitofp i64 %358 to double
  store double %359, ptr %356, align 8, !tbaa !28
  %360 = getelementptr inbounds nuw i8, ptr %356, i64 8
  store double 0.000000e+00, ptr %360, align 8, !tbaa !28
  %361 = add nuw i64 %349, 2
  %362 = icmp eq i64 %361, %340
  br i1 %362, label %341, label %348, !llvm.loop !61

buchar_linalg_copy_c128.exit:                     ; preds = %336
  %363 = load i64, ptr %334, align 8, !tbaa !38, !noalias !58
  %364 = sitofp i64 %363 to double
  store double %364, ptr %332, align 8, !tbaa !28
  %365 = getelementptr inbounds nuw i8, ptr %332, i64 8
  store double 0.000000e+00, ptr %365, align 8, !tbaa !28
  br label %buchar_linalg_copy_c128.exit.thread450

buchar_linalg_copy_c128.exit.thread450:           ; preds = %linalg.extent.ok13, %buchar_linalg_copy_c128.exit
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 1, i64 noundef %329)
  unreachable

buchar_dynarray_addr1.exit240:                    ; preds = %341, %buchar_linalg_copy_c128.exit.thread451
  %366 = load i64, ptr %333, align 8, !tbaa !26
  %367 = getelementptr inbounds i8, ptr %332, i64 %366
  %.unpack141 = load double, ptr %367, align 8
  %.elt142 = getelementptr inbounds nuw i8, ptr %367, i64 8
  %.unpack143 = load double, ptr %.elt142, align 8
  %368 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.43, double noundef %.unpack141) #26
  %369 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.44, double noundef %.unpack143) #26
  %putchar.i241 = tail call i32 @putchar(i32 105)
  %putchar.i242 = tail call i32 @putchar(i32 10)
  %370 = load ptr, ptr @__bucle.src.8.integers, align 8
  %371 = load ptr, ptr @__bucle.src.5.reals, align 8
  %372 = load ptr, ptr @__bucle.src.11.destination, align 8, !tbaa !24
  %373 = getelementptr inbounds nuw i8, ptr %370, i64 40
  %374 = load i64, ptr %373, align 8, !tbaa !26
  %375 = getelementptr inbounds nuw i8, ptr %371, i64 40
  %376 = load i64, ptr %375, align 8, !tbaa !26
  %.not149 = icmp eq i64 %376, %374
  br i1 %.not149, label %linalg.extent.ok15, label %linalg.extent.err14

linalg.extent.err14:                              ; preds = %buchar_dynarray_addr1.exit240
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.436, ptr nonnull @.str.lit.606, i64 %374, i64 %376)
  unreachable

linalg.extent.ok15:                               ; preds = %buchar_dynarray_addr1.exit240
  %377 = getelementptr inbounds nuw i8, ptr %372, i64 40
  %378 = load i64, ptr %377, align 8, !tbaa !26
  %.not150 = icmp eq i64 %378, %374
  br i1 %.not150, label %linalg.extent.ok17, label %linalg.extent.err16

linalg.extent.err16:                              ; preds = %linalg.extent.ok15
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.436, ptr nonnull @.str.lit.657, i64 %374, i64 %378)
  unreachable

linalg.extent.ok17:                               ; preds = %linalg.extent.ok15
  %379 = load ptr, ptr %372, align 8, !tbaa !24
  %380 = getelementptr inbounds nuw i8, ptr %372, i64 24
  %381 = load ptr, ptr %370, align 8, !tbaa !24
  %382 = load ptr, ptr %371, align 8, !tbaa !24
  %383 = icmp sgt i64 %374, 0
  br i1 %383, label %.preheader.i244, label %buchar_linalg_axpby_c128.exit.thread

.preheader.i244:                                  ; preds = %linalg.extent.ok17, %.preheader.i244
  %384 = phi i64 [ %395, %.preheader.i244 ], [ 0, %linalg.extent.ok17 ]
  %385 = getelementptr inbounds nuw { double, double }, ptr %379, i64 %384
  %386 = getelementptr inbounds nuw i64, ptr %381, i64 %384
  %387 = load i64, ptr %386, align 8, !tbaa !38, !noalias !62
  %388 = sitofp i64 %387 to double
  %389 = getelementptr inbounds nuw double, ptr %382, i64 %384
  %390 = load double, ptr %389, align 8, !tbaa !28, !noalias !65
  %391 = fmul double %390, 0.000000e+00
  %392 = fadd double %390, 0.000000e+00
  %393 = fadd double %391, %388
  store double %393, ptr %385, align 8, !tbaa !28
  %394 = getelementptr inbounds nuw i8, ptr %385, i64 8
  store double %392, ptr %394, align 8, !tbaa !28
  %395 = add nuw nsw i64 %384, 1
  %396 = icmp eq i64 %395, %374
  br i1 %396, label %buchar_linalg_axpby_c128.exit, label %.preheader.i244, !llvm.loop !68

buchar_linalg_axpby_c128.exit:                    ; preds = %.preheader.i244
  %397 = icmp samesign ugt i64 %374, 2
  br i1 %397, label %buchar_dynarray_addr1.exit246, label %buchar_linalg_axpby_c128.exit.thread

buchar_linalg_axpby_c128.exit.thread:             ; preds = %linalg.extent.ok17, %buchar_linalg_axpby_c128.exit
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 2, i64 noundef %374)
  unreachable

buchar_dynarray_addr1.exit246:                    ; preds = %buchar_linalg_axpby_c128.exit
  %398 = load i64, ptr %380, align 8, !tbaa !26
  %399 = shl i64 %398, 1
  %400 = getelementptr inbounds i8, ptr %379, i64 %399
  %.unpack152 = load double, ptr %400, align 8
  %.elt153 = getelementptr inbounds nuw i8, ptr %400, i64 8
  %.unpack154 = load double, ptr %.elt153, align 8
  %401 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.43, double noundef %.unpack152) #26
  %402 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.44, double noundef %.unpack154) #26
  %putchar.i247 = tail call i32 @putchar(i32 105)
  %putchar.i248 = tail call i32 @putchar(i32 10)
  store i64 2, ptr %7, align 8
  %403 = getelementptr inbounds nuw i8, ptr %7, i64 8
  store i64 3, ptr %403, align 8
  %404 = call noundef nonnull align 8 dereferenceable(56) ptr @buchar_dynarray_new_shaped(i64 2, i64 16, ptr nonnull %7)
  %405 = load ptr, ptr %404, align 8, !tbaa !24
  %406 = getelementptr inbounds nuw i8, ptr %404, i64 24
  store <2 x double> splat (double 1.000000e+00), ptr %405, align 8
  %407 = load ptr, ptr %404, align 8, !tbaa !24
  %408 = load i64, ptr %406, align 8, !tbaa !26
  %409 = getelementptr inbounds i8, ptr %407, i64 %408
  store <2 x double> <double 2.000000e+00, double 0.000000e+00>, ptr %409, align 8
  %410 = load ptr, ptr %404, align 8, !tbaa !24
  %411 = load i64, ptr %406, align 8, !tbaa !26
  %412 = shl i64 %411, 1
  %413 = getelementptr inbounds i8, ptr %410, i64 %412
  store <2 x double> <double 3.000000e+00, double 0.000000e+00>, ptr %413, align 8
  %414 = load ptr, ptr %404, align 8, !tbaa !24
  %415 = load i64, ptr %406, align 8, !tbaa !26
  %416 = mul i64 %415, 3
  %417 = getelementptr inbounds i8, ptr %414, i64 %416
  store <2 x double> <double 4.000000e+00, double -1.000000e+00>, ptr %417, align 8
  %418 = load ptr, ptr %404, align 8, !tbaa !24
  %419 = load i64, ptr %406, align 8, !tbaa !26
  %420 = shl i64 %419, 2
  %421 = getelementptr inbounds i8, ptr %418, i64 %420
  store <2 x double> <double 5.000000e+00, double 0.000000e+00>, ptr %421, align 8
  %422 = load ptr, ptr %404, align 8, !tbaa !24
  %423 = load i64, ptr %406, align 8, !tbaa !26
  %424 = mul i64 %423, 5
  %425 = getelementptr inbounds i8, ptr %422, i64 %424
  store <2 x double> <double 6.000000e+00, double 0.000000e+00>, ptr %425, align 8
  store ptr %404, ptr @__bucle.src.7.backing, align 8
  %426 = load ptr, ptr %404, align 8, !tbaa !24
  %427 = getelementptr inbounds nuw i8, ptr %404, i64 40
  %428 = getelementptr inbounds nuw i8, ptr %404, i64 48
  %429 = load i64, ptr %428, align 8, !tbaa !26
  %430 = load i64, ptr %427, align 8, !tbaa !26
  %431 = load ptr, ptr @__bucle.src.8.integers, align 8
  %432 = getelementptr inbounds nuw i8, ptr %431, i64 40
  %433 = load i64, ptr %432, align 8, !tbaa !26
  %.not181 = icmp eq i64 %429, %433
  br i1 %.not181, label %linalg.extent.ok19, label %linalg.extent.err18

linalg.extent.err18:                              ; preds = %buchar_dynarray_addr1.exit246
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.605, ptr nonnull @.str.lit.606, i64 %433, i64 %429)
  unreachable

linalg.extent.ok19:                               ; preds = %buchar_dynarray_addr1.exit246
  %434 = load ptr, ptr %431, align 8, !tbaa !24
  %435 = icmp sgt i64 %429, 0
  br i1 %435, label %.preheader.i250, label %buchar_linalg_dot_c128.exit

.preheader.i250:                                  ; preds = %linalg.extent.ok19, %.preheader.i250
  %436 = phi i64 [ %452, %.preheader.i250 ], [ 0, %linalg.extent.ok19 ]
  %437 = phi <2 x double> [ %451, %.preheader.i250 ], [ zeroinitializer, %linalg.extent.ok19 ]
  %438 = getelementptr inbounds nuw i64, ptr %434, i64 %436
  %439 = load i64, ptr %438, align 8, !tbaa !38, !noalias !69
  %440 = sitofp i64 %439 to double
  %441 = getelementptr inbounds nuw { double, double }, ptr %426, i64 %436
  %442 = load <2 x double>, ptr %441, align 8, !tbaa !28
  %443 = insertelement <2 x double> poison, double %440, i64 0
  %444 = shufflevector <2 x double> %443, <2 x double> poison, <2 x i32> zeroinitializer
  %445 = fmul <2 x double> %442, %444
  %446 = fmul <2 x double> %442, zeroinitializer
  %447 = shufflevector <2 x double> %446, <2 x double> poison, <2 x i32> <i32 1, i32 0>
  %448 = fadd <2 x double> %445, %447
  %449 = fsub <2 x double> %445, %447
  %450 = shufflevector <2 x double> %448, <2 x double> %449, <2 x i32> <i32 0, i32 3>
  %451 = fadd <2 x double> %437, %450
  %452 = add nuw nsw i64 %436, 1
  %453 = icmp eq i64 %452, %429
  br i1 %453, label %buchar_linalg_dot_c128.exit.loopexit, label %.preheader.i250, !llvm.loop !72

buchar_linalg_dot_c128.exit.loopexit:             ; preds = %.preheader.i250
  %454 = extractelement <2 x double> %451, i64 0
  %455 = extractelement <2 x double> %451, i64 1
  br label %buchar_linalg_dot_c128.exit

buchar_linalg_dot_c128.exit:                      ; preds = %buchar_linalg_dot_c128.exit.loopexit, %linalg.extent.ok19
  %.off0 = phi double [ 0.000000e+00, %linalg.extent.ok19 ], [ %454, %buchar_linalg_dot_c128.exit.loopexit ]
  %.off64 = phi double [ 0.000000e+00, %linalg.extent.ok19 ], [ %455, %buchar_linalg_dot_c128.exit.loopexit ]
  %456 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.43, double noundef %.off0) #26
  %457 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.44, double noundef %.off64) #26
  %putchar.i252 = tail call i32 @putchar(i32 105)
  %putchar.i253 = tail call i32 @putchar(i32 10)
  store i64 2, ptr %8, align 8
  %458 = call noundef nonnull align 8 dereferenceable(48) ptr @buchar_dynarray_new_shaped(i64 1, i64 8, ptr nonnull %8)
  %459 = load ptr, ptr %458, align 8, !tbaa !24
  %460 = getelementptr inbounds nuw i8, ptr %458, i64 24
  store i64 2, ptr %459, align 4
  %461 = load ptr, ptr %458, align 8, !tbaa !24
  %462 = load i64, ptr %460, align 8, !tbaa !26
  %463 = getelementptr inbounds i8, ptr %461, i64 %462
  store i64 2, ptr %463, align 4
  store ptr %458, ptr @__bucle.src.4.twos, align 8
  %464 = getelementptr inbounds nuw i8, ptr %458, i64 40
  %465 = load i64, ptr %464, align 8, !tbaa !26
  %.not190 = icmp eq i64 %430, %465
  br i1 %.not190, label %linalg.extent.ok21, label %linalg.extent.err20

linalg.extent.err20:                              ; preds = %buchar_linalg_dot_c128.exit
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.656, ptr nonnull @.str.lit.657, i64 %465, i64 %430)
  unreachable

linalg.extent.ok21:                               ; preds = %buchar_linalg_dot_c128.exit
  %466 = load ptr, ptr %458, align 8, !tbaa !24
  %467 = icmp sgt i64 %430, 0
  br i1 %467, label %468, label %buchar_linalg_axpy_c128.exit255

468:                                              ; preds = %linalg.extent.ok21, %468
  %469 = phi i64 [ %481, %468 ], [ 0, %linalg.extent.ok21 ]
  %470 = mul i64 %469, %429
  %471 = getelementptr inbounds { double, double }, ptr %426, i64 %470
  %472 = getelementptr inbounds nuw i64, ptr %466, i64 %469
  %473 = load i64, ptr %472, align 8, !tbaa !38, !noalias !73
  %474 = sitofp i64 %473 to double
  %475 = insertelement <2 x double> poison, double %474, i64 0
  %476 = shufflevector <2 x double> %475, <2 x double> poison, <2 x i32> zeroinitializer
  %477 = fmul <2 x double> %476, <double 0.000000e+00, double 1.000000e+00>
  %478 = fadd <2 x double> %477, <double -0.000000e+00, double 0.000000e+00>
  %479 = load <2 x double>, ptr %471, align 8, !tbaa !28
  %480 = fadd <2 x double> %479, %478
  store <2 x double> %480, ptr %471, align 8, !tbaa !28
  %481 = add nuw nsw i64 %469, 1
  %482 = icmp eq i64 %481, %430
  br i1 %482, label %buchar_linalg_axpy_c128.exit255, label %468, !llvm.loop !51

buchar_linalg_axpy_c128.exit255:                  ; preds = %468, %linalg.extent.ok21
  %483 = load ptr, ptr @__bucle.src.7.backing, align 8, !tbaa !24, !nonnull !45, !dereferenceable !76, !align !47, !noundef !45
  %484 = getelementptr inbounds nuw i8, ptr %483, i64 40
  %485 = load i64, ptr %484, align 8, !tbaa !26
  %486 = icmp sgt i64 %485, 0
  br i1 %486, label %489, label %487

487:                                              ; preds = %489, %buchar_linalg_axpy_c128.exit255
  %488 = phi i64 [ %485, %buchar_linalg_axpy_c128.exit255 ], [ %491, %489 ]
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 0, i64 noundef %488)
  unreachable

489:                                              ; preds = %buchar_linalg_axpy_c128.exit255
  %490 = getelementptr inbounds nuw i8, ptr %483, i64 48
  %491 = load i64, ptr %490, align 8, !tbaa !26
  %492 = icmp sgt i64 %491, 0
  br i1 %492, label %buchar_dynarray_addr2.exit, label %487

buchar_dynarray_addr2.exit:                       ; preds = %489
  %493 = load ptr, ptr %483, align 8, !tbaa !24
  %.unpack193 = load double, ptr %493, align 8
  %.elt194 = getelementptr inbounds nuw i8, ptr %493, i64 8
  %.unpack195 = load double, ptr %.elt194, align 8
  %494 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.43, double noundef %.unpack193) #26
  %495 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.44, double noundef %.unpack195) #26
  %putchar.i256 = tail call i32 @putchar(i32 105)
  %putchar.i257 = tail call i32 @putchar(i32 10)
  %496 = load ptr, ptr @__bucle.src.7.backing, align 8, !tbaa !24, !nonnull !45, !dereferenceable !76, !align !47, !noundef !45
  %497 = getelementptr inbounds nuw i8, ptr %496, i64 40
  %498 = load i64, ptr %497, align 8, !tbaa !26
  %499 = icmp sgt i64 %498, 1
  br i1 %499, label %503, label %500

500:                                              ; preds = %503, %buchar_dynarray_addr2.exit
  %501 = phi i64 [ %498, %buchar_dynarray_addr2.exit ], [ %505, %503 ]
  %502 = phi i64 [ 1, %buchar_dynarray_addr2.exit ], [ 0, %503 ]
  tail call fastcc void @buchar_dynarray_oob(i64 noundef %502, i64 noundef %501)
  unreachable

503:                                              ; preds = %buchar_dynarray_addr2.exit
  %504 = getelementptr inbounds nuw i8, ptr %496, i64 48
  %505 = load i64, ptr %504, align 8, !tbaa !26
  %506 = icmp sgt i64 %505, 0
  br i1 %506, label %buchar_dynarray_addr2.exit258, label %500

buchar_dynarray_addr2.exit258:                    ; preds = %503
  %507 = load ptr, ptr %496, align 8, !tbaa !24
  %508 = getelementptr inbounds nuw i8, ptr %496, i64 24
  %509 = load i64, ptr %508, align 8, !tbaa !26
  %510 = mul i64 %509, %505
  %511 = getelementptr inbounds i8, ptr %507, i64 %510
  %.unpack198 = load double, ptr %511, align 8
  %.elt199 = getelementptr inbounds nuw i8, ptr %511, i64 8
  %.unpack200 = load double, ptr %.elt199, align 8
  %512 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.43, double noundef %.unpack198) #26
  %513 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.44, double noundef %.unpack200) #26
  %putchar.i259 = tail call i32 @putchar(i32 105)
  %putchar.i260 = tail call i32 @putchar(i32 10)
  %514 = load ptr, ptr @__bucle.src.8.integers, align 8
  %515 = icmp eq ptr %514, null
  br i1 %515, label %bucle_arc_release.exit, label %do_release.i

do_release.i:                                     ; preds = %buchar_dynarray_addr2.exit258
  %hdr.i = getelementptr i8, ptr %514, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 4
  %rc1.i = add i64 %rc.i, -1
  store i64 %rc1.i, ptr %hdr.i, align 4
  %516 = icmp eq i64 %rc1.i, 0
  br i1 %516, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %do_release.i
  %tidp.i = getelementptr i8, ptr %514, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %517 = add i32 %tid.i, -1
  %518 = icmp ult i32 %517, 63
  br i1 %518, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %519 = icmp eq ptr %desc.i, null
  br i1 %519, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %520 = icmp eq ptr %dtor.i, null
  br i1 %520, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %514)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @free(ptr %hdr.i)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %buchar_dynarray_addr2.exit258, %do_release.i, %skip_dtor.i
  %521 = load ptr, ptr @__bucle.src.5.reals, align 8
  %522 = icmp eq ptr %521, null
  br i1 %522, label %bucle_arc_release.exit277, label %do_release.i261

do_release.i261:                                  ; preds = %bucle_arc_release.exit
  %hdr.i262 = getelementptr i8, ptr %521, i64 -16
  %rc.i263 = load i64, ptr %hdr.i262, align 4
  %rc1.i264 = add i64 %rc.i263, -1
  store i64 %rc1.i264, ptr %hdr.i262, align 4
  %523 = icmp eq i64 %rc1.i264, 0
  br i1 %523, label %do_free.i265, label %bucle_arc_release.exit277

do_free.i265:                                     ; preds = %do_release.i261
  %tidp.i266 = getelementptr i8, ptr %521, i64 -8
  %tid.i267 = load i32, ptr %tidp.i266, align 4
  %524 = add i32 %tid.i267, -1
  %525 = icmp ult i32 %524, 63
  br i1 %525, label %lookup_desc.i269, label %skip_dtor.i268

lookup_desc.i269:                                 ; preds = %do_free.i265
  %idx.i270 = zext nneg i32 %tid.i267 to i64
  %slot.i271 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i270
  %desc.i272 = load ptr, ptr %slot.i271, align 8
  %526 = icmp eq ptr %desc.i272, null
  br i1 %526, label %skip_dtor.i268, label %read_dtor.i273

read_dtor.i273:                                   ; preds = %lookup_desc.i269
  %dtorp.i274 = getelementptr inbounds nuw i8, ptr %desc.i272, i64 16
  %dtor.i275 = load ptr, ptr %dtorp.i274, align 8
  %527 = icmp eq ptr %dtor.i275, null
  br i1 %527, label %skip_dtor.i268, label %call_dtor.i276

call_dtor.i276:                                   ; preds = %read_dtor.i273
  tail call void %dtor.i275(ptr nonnull %521)
  br label %skip_dtor.i268

skip_dtor.i268:                                   ; preds = %call_dtor.i276, %read_dtor.i273, %lookup_desc.i269, %do_free.i265
  tail call void @free(ptr %hdr.i262)
  br label %bucle_arc_release.exit277

bucle_arc_release.exit277:                        ; preds = %bucle_arc_release.exit, %do_release.i261, %skip_dtor.i268
  %528 = load ptr, ptr @__bucle.src.6.values, align 8
  %529 = icmp eq ptr %528, null
  br i1 %529, label %bucle_arc_release.exit294, label %do_release.i278

do_release.i278:                                  ; preds = %bucle_arc_release.exit277
  %hdr.i279 = getelementptr i8, ptr %528, i64 -16
  %rc.i280 = load i64, ptr %hdr.i279, align 4
  %rc1.i281 = add i64 %rc.i280, -1
  store i64 %rc1.i281, ptr %hdr.i279, align 4
  %530 = icmp eq i64 %rc1.i281, 0
  br i1 %530, label %do_free.i282, label %bucle_arc_release.exit294

do_free.i282:                                     ; preds = %do_release.i278
  %tidp.i283 = getelementptr i8, ptr %528, i64 -8
  %tid.i284 = load i32, ptr %tidp.i283, align 4
  %531 = add i32 %tid.i284, -1
  %532 = icmp ult i32 %531, 63
  br i1 %532, label %lookup_desc.i286, label %skip_dtor.i285

lookup_desc.i286:                                 ; preds = %do_free.i282
  %idx.i287 = zext nneg i32 %tid.i284 to i64
  %slot.i288 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i287
  %desc.i289 = load ptr, ptr %slot.i288, align 8
  %533 = icmp eq ptr %desc.i289, null
  br i1 %533, label %skip_dtor.i285, label %read_dtor.i290

read_dtor.i290:                                   ; preds = %lookup_desc.i286
  %dtorp.i291 = getelementptr inbounds nuw i8, ptr %desc.i289, i64 16
  %dtor.i292 = load ptr, ptr %dtorp.i291, align 8
  %534 = icmp eq ptr %dtor.i292, null
  br i1 %534, label %skip_dtor.i285, label %call_dtor.i293

call_dtor.i293:                                   ; preds = %read_dtor.i290
  tail call void %dtor.i292(ptr nonnull %528)
  br label %skip_dtor.i285

skip_dtor.i285:                                   ; preds = %call_dtor.i293, %read_dtor.i290, %lookup_desc.i286, %do_free.i282
  tail call void @free(ptr %hdr.i279)
  br label %bucle_arc_release.exit294

bucle_arc_release.exit294:                        ; preds = %bucle_arc_release.exit277, %do_release.i278, %skip_dtor.i285
  %535 = load ptr, ptr @__bucle.src.11.elementwise, align 8
  %536 = icmp eq ptr %535, null
  br i1 %536, label %bucle_arc_release.exit311, label %do_release.i295

do_release.i295:                                  ; preds = %bucle_arc_release.exit294
  %hdr.i296 = getelementptr i8, ptr %535, i64 -16
  %rc.i297 = load i64, ptr %hdr.i296, align 4
  %rc1.i298 = add i64 %rc.i297, -1
  store i64 %rc1.i298, ptr %hdr.i296, align 4
  %537 = icmp eq i64 %rc1.i298, 0
  br i1 %537, label %do_free.i299, label %bucle_arc_release.exit311

do_free.i299:                                     ; preds = %do_release.i295
  %tidp.i300 = getelementptr i8, ptr %535, i64 -8
  %tid.i301 = load i32, ptr %tidp.i300, align 4
  %538 = add i32 %tid.i301, -1
  %539 = icmp ult i32 %538, 63
  br i1 %539, label %lookup_desc.i303, label %skip_dtor.i302

lookup_desc.i303:                                 ; preds = %do_free.i299
  %idx.i304 = zext nneg i32 %tid.i301 to i64
  %slot.i305 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i304
  %desc.i306 = load ptr, ptr %slot.i305, align 8
  %540 = icmp eq ptr %desc.i306, null
  br i1 %540, label %skip_dtor.i302, label %read_dtor.i307

read_dtor.i307:                                   ; preds = %lookup_desc.i303
  %dtorp.i308 = getelementptr inbounds nuw i8, ptr %desc.i306, i64 16
  %dtor.i309 = load ptr, ptr %dtorp.i308, align 8
  %541 = icmp eq ptr %dtor.i309, null
  br i1 %541, label %skip_dtor.i302, label %call_dtor.i310

call_dtor.i310:                                   ; preds = %read_dtor.i307
  tail call void %dtor.i309(ptr nonnull %535)
  br label %skip_dtor.i302

skip_dtor.i302:                                   ; preds = %call_dtor.i310, %read_dtor.i307, %lookup_desc.i303, %do_free.i299
  tail call void @free(ptr %hdr.i296)
  br label %bucle_arc_release.exit311

bucle_arc_release.exit311:                        ; preds = %bucle_arc_release.exit294, %do_release.i295, %skip_dtor.i302
  %542 = load ptr, ptr @__bucle.src.6.scaled, align 8
  %543 = icmp eq ptr %542, null
  br i1 %543, label %bucle_arc_release.exit328, label %do_release.i312

do_release.i312:                                  ; preds = %bucle_arc_release.exit311
  %hdr.i313 = getelementptr i8, ptr %542, i64 -16
  %rc.i314 = load i64, ptr %hdr.i313, align 4
  %rc1.i315 = add i64 %rc.i314, -1
  store i64 %rc1.i315, ptr %hdr.i313, align 4
  %544 = icmp eq i64 %rc1.i315, 0
  br i1 %544, label %do_free.i316, label %bucle_arc_release.exit328

do_free.i316:                                     ; preds = %do_release.i312
  %tidp.i317 = getelementptr i8, ptr %542, i64 -8
  %tid.i318 = load i32, ptr %tidp.i317, align 4
  %545 = add i32 %tid.i318, -1
  %546 = icmp ult i32 %545, 63
  br i1 %546, label %lookup_desc.i320, label %skip_dtor.i319

lookup_desc.i320:                                 ; preds = %do_free.i316
  %idx.i321 = zext nneg i32 %tid.i318 to i64
  %slot.i322 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i321
  %desc.i323 = load ptr, ptr %slot.i322, align 8
  %547 = icmp eq ptr %desc.i323, null
  br i1 %547, label %skip_dtor.i319, label %read_dtor.i324

read_dtor.i324:                                   ; preds = %lookup_desc.i320
  %dtorp.i325 = getelementptr inbounds nuw i8, ptr %desc.i323, i64 16
  %dtor.i326 = load ptr, ptr %dtorp.i325, align 8
  %548 = icmp eq ptr %dtor.i326, null
  br i1 %548, label %skip_dtor.i319, label %call_dtor.i327

call_dtor.i327:                                   ; preds = %read_dtor.i324
  tail call void %dtor.i326(ptr nonnull %542)
  br label %skip_dtor.i319

skip_dtor.i319:                                   ; preds = %call_dtor.i327, %read_dtor.i324, %lookup_desc.i320, %do_free.i316
  tail call void @free(ptr %hdr.i313)
  br label %bucle_arc_release.exit328

bucle_arc_release.exit328:                        ; preds = %bucle_arc_release.exit311, %do_release.i312, %skip_dtor.i319
  %549 = load ptr, ptr @__bucle.src.7.divided, align 8
  %550 = icmp eq ptr %549, null
  br i1 %550, label %bucle_arc_release.exit345, label %do_release.i329

do_release.i329:                                  ; preds = %bucle_arc_release.exit328
  %hdr.i330 = getelementptr i8, ptr %549, i64 -16
  %rc.i331 = load i64, ptr %hdr.i330, align 4
  %rc1.i332 = add i64 %rc.i331, -1
  store i64 %rc1.i332, ptr %hdr.i330, align 4
  %551 = icmp eq i64 %rc1.i332, 0
  br i1 %551, label %do_free.i333, label %bucle_arc_release.exit345

do_free.i333:                                     ; preds = %do_release.i329
  %tidp.i334 = getelementptr i8, ptr %549, i64 -8
  %tid.i335 = load i32, ptr %tidp.i334, align 4
  %552 = add i32 %tid.i335, -1
  %553 = icmp ult i32 %552, 63
  br i1 %553, label %lookup_desc.i337, label %skip_dtor.i336

lookup_desc.i337:                                 ; preds = %do_free.i333
  %idx.i338 = zext nneg i32 %tid.i335 to i64
  %slot.i339 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i338
  %desc.i340 = load ptr, ptr %slot.i339, align 8
  %554 = icmp eq ptr %desc.i340, null
  br i1 %554, label %skip_dtor.i336, label %read_dtor.i341

read_dtor.i341:                                   ; preds = %lookup_desc.i337
  %dtorp.i342 = getelementptr inbounds nuw i8, ptr %desc.i340, i64 16
  %dtor.i343 = load ptr, ptr %dtorp.i342, align 8
  %555 = icmp eq ptr %dtor.i343, null
  br i1 %555, label %skip_dtor.i336, label %call_dtor.i344

call_dtor.i344:                                   ; preds = %read_dtor.i341
  tail call void %dtor.i343(ptr nonnull %549)
  br label %skip_dtor.i336

skip_dtor.i336:                                   ; preds = %call_dtor.i344, %read_dtor.i341, %lookup_desc.i337, %do_free.i333
  tail call void @free(ptr %hdr.i330)
  br label %bucle_arc_release.exit345

bucle_arc_release.exit345:                        ; preds = %bucle_arc_release.exit328, %do_release.i329, %skip_dtor.i336
  %556 = load ptr, ptr @__bucle.src.11.destination, align 8
  %557 = icmp eq ptr %556, null
  br i1 %557, label %bucle_arc_release.exit362, label %do_release.i346

do_release.i346:                                  ; preds = %bucle_arc_release.exit345
  %hdr.i347 = getelementptr i8, ptr %556, i64 -16
  %rc.i348 = load i64, ptr %hdr.i347, align 4
  %rc1.i349 = add i64 %rc.i348, -1
  store i64 %rc1.i349, ptr %hdr.i347, align 4
  %558 = icmp eq i64 %rc1.i349, 0
  br i1 %558, label %do_free.i350, label %bucle_arc_release.exit362

do_free.i350:                                     ; preds = %do_release.i346
  %tidp.i351 = getelementptr i8, ptr %556, i64 -8
  %tid.i352 = load i32, ptr %tidp.i351, align 4
  %559 = add i32 %tid.i352, -1
  %560 = icmp ult i32 %559, 63
  br i1 %560, label %lookup_desc.i354, label %skip_dtor.i353

lookup_desc.i354:                                 ; preds = %do_free.i350
  %idx.i355 = zext nneg i32 %tid.i352 to i64
  %slot.i356 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i355
  %desc.i357 = load ptr, ptr %slot.i356, align 8
  %561 = icmp eq ptr %desc.i357, null
  br i1 %561, label %skip_dtor.i353, label %read_dtor.i358

read_dtor.i358:                                   ; preds = %lookup_desc.i354
  %dtorp.i359 = getelementptr inbounds nuw i8, ptr %desc.i357, i64 16
  %dtor.i360 = load ptr, ptr %dtorp.i359, align 8
  %562 = icmp eq ptr %dtor.i360, null
  br i1 %562, label %skip_dtor.i353, label %call_dtor.i361

call_dtor.i361:                                   ; preds = %read_dtor.i358
  tail call void %dtor.i360(ptr nonnull %556)
  br label %skip_dtor.i353

skip_dtor.i353:                                   ; preds = %call_dtor.i361, %read_dtor.i358, %lookup_desc.i354, %do_free.i350
  tail call void @free(ptr %hdr.i347)
  br label %bucle_arc_release.exit362

bucle_arc_release.exit362:                        ; preds = %bucle_arc_release.exit345, %do_release.i346, %skip_dtor.i353
  %563 = load ptr, ptr @__bucle.src.7.backing, align 8
  %564 = icmp eq ptr %563, null
  br i1 %564, label %bucle_arc_release.exit379, label %do_release.i363

do_release.i363:                                  ; preds = %bucle_arc_release.exit362
  %hdr.i364 = getelementptr i8, ptr %563, i64 -16
  %rc.i365 = load i64, ptr %hdr.i364, align 4
  %rc1.i366 = add i64 %rc.i365, -1
  store i64 %rc1.i366, ptr %hdr.i364, align 4
  %565 = icmp eq i64 %rc1.i366, 0
  br i1 %565, label %do_free.i367, label %bucle_arc_release.exit379

do_free.i367:                                     ; preds = %do_release.i363
  %tidp.i368 = getelementptr i8, ptr %563, i64 -8
  %tid.i369 = load i32, ptr %tidp.i368, align 4
  %566 = add i32 %tid.i369, -1
  %567 = icmp ult i32 %566, 63
  br i1 %567, label %lookup_desc.i371, label %skip_dtor.i370

lookup_desc.i371:                                 ; preds = %do_free.i367
  %idx.i372 = zext nneg i32 %tid.i369 to i64
  %slot.i373 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i372
  %desc.i374 = load ptr, ptr %slot.i373, align 8
  %568 = icmp eq ptr %desc.i374, null
  br i1 %568, label %skip_dtor.i370, label %read_dtor.i375

read_dtor.i375:                                   ; preds = %lookup_desc.i371
  %dtorp.i376 = getelementptr inbounds nuw i8, ptr %desc.i374, i64 16
  %dtor.i377 = load ptr, ptr %dtorp.i376, align 8
  %569 = icmp eq ptr %dtor.i377, null
  br i1 %569, label %skip_dtor.i370, label %call_dtor.i378

call_dtor.i378:                                   ; preds = %read_dtor.i375
  tail call void %dtor.i377(ptr nonnull %563)
  br label %skip_dtor.i370

skip_dtor.i370:                                   ; preds = %call_dtor.i378, %read_dtor.i375, %lookup_desc.i371, %do_free.i367
  tail call void @free(ptr %hdr.i364)
  br label %bucle_arc_release.exit379

bucle_arc_release.exit379:                        ; preds = %bucle_arc_release.exit362, %do_release.i363, %skip_dtor.i370
  %570 = load ptr, ptr @__bucle.src.4.twos, align 8
  %571 = icmp eq ptr %570, null
  br i1 %571, label %bucle_arc_release.exit396, label %do_release.i380

do_release.i380:                                  ; preds = %bucle_arc_release.exit379
  %hdr.i381 = getelementptr i8, ptr %570, i64 -16
  %rc.i382 = load i64, ptr %hdr.i381, align 4
  %rc1.i383 = add i64 %rc.i382, -1
  store i64 %rc1.i383, ptr %hdr.i381, align 4
  %572 = icmp eq i64 %rc1.i383, 0
  br i1 %572, label %do_free.i384, label %bucle_arc_release.exit396

do_free.i384:                                     ; preds = %do_release.i380
  %tidp.i385 = getelementptr i8, ptr %570, i64 -8
  %tid.i386 = load i32, ptr %tidp.i385, align 4
  %573 = add i32 %tid.i386, -1
  %574 = icmp ult i32 %573, 63
  br i1 %574, label %lookup_desc.i388, label %skip_dtor.i387

lookup_desc.i388:                                 ; preds = %do_free.i384
  %idx.i389 = zext nneg i32 %tid.i386 to i64
  %slot.i390 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i389
  %desc.i391 = load ptr, ptr %slot.i390, align 8
  %575 = icmp eq ptr %desc.i391, null
  br i1 %575, label %skip_dtor.i387, label %read_dtor.i392

read_dtor.i392:                                   ; preds = %lookup_desc.i388
  %dtorp.i393 = getelementptr inbounds nuw i8, ptr %desc.i391, i64 16
  %dtor.i394 = load ptr, ptr %dtorp.i393, align 8
  %576 = icmp eq ptr %dtor.i394, null
  br i1 %576, label %skip_dtor.i387, label %call_dtor.i395

call_dtor.i395:                                   ; preds = %read_dtor.i392
  tail call void %dtor.i394(ptr nonnull %570)
  br label %skip_dtor.i387

skip_dtor.i387:                                   ; preds = %call_dtor.i395, %read_dtor.i392, %lookup_desc.i388, %do_free.i384
  tail call void @free(ptr %hdr.i381)
  br label %bucle_arc_release.exit396

bucle_arc_release.exit396:                        ; preds = %bucle_arc_release.exit379, %do_release.i380, %skip_dtor.i387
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
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.106, i64 noundef %0) #26
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_f64_noeol(double noundef %0) local_unnamed_addr #3 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.43, double noundef %0) #26
  ret void
}

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #4

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @buchar_linalg_extent_error(ptr noundef %0, ptr noundef %1, i64 noundef %2, i64 noundef %3) local_unnamed_addr #5 {
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.15.126, ptr noundef nonnull @.str.2.102) #26
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.15.126, ptr noundef %0) #26
  %7 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.15.126, ptr noundef nonnull @.str.17) #26
  %8 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.15.126, ptr noundef %1) #26
  %9 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.15.126, ptr noundef nonnull @.str.18) #26
  %10 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.106, i64 noundef %3) #26
  %11 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.15.126, ptr noundef nonnull @.str.19) #26
  %12 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.106, i64 noundef %2) #26
  %putchar = tail call i32 @putchar(i32 10)
  tail call void @exit(i32 noundef 1) #27
  unreachable
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_complex_noeol(double noundef %0, double noundef %1) local_unnamed_addr #3 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.43, double noundef %0) #26
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.44, double noundef %1) #26
  %putchar = tail call i32 @putchar(i32 105)
  ret void
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.fabs.f64(double) #6

; Function Attrs: nounwind uwtable
define internal void @buchar_dynarray_arc_destructor(ptr noundef readonly %0) #7 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %3 = load ptr, ptr %2, align 8, !tbaa !24
  %4 = load ptr, ptr %0, align 8, !tbaa !24
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %6 = load i64, ptr %5, align 8, !tbaa !26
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
  %18 = load i64, ptr %17, align 8, !tbaa !26
  %19 = mul i64 %18, %16
  %20 = getelementptr inbounds nuw i8, ptr %17, i64 8
  %21 = load i64, ptr %20, align 8, !tbaa !26
  %22 = mul i64 %19, %21
  %23 = getelementptr inbounds nuw i8, ptr %17, i64 16
  %24 = load i64, ptr %23, align 8, !tbaa !26
  %25 = mul i64 %22, %24
  %26 = getelementptr inbounds nuw i8, ptr %17, i64 24
  %27 = load i64, ptr %26, align 8, !tbaa !26
  %28 = mul i64 %25, %27
  %29 = getelementptr inbounds nuw i8, ptr %17, i64 32
  %30 = load i64, ptr %29, align 8, !tbaa !26
  %31 = mul i64 %28, %30
  %32 = getelementptr inbounds nuw i8, ptr %17, i64 40
  %33 = load i64, ptr %32, align 8, !tbaa !26
  %34 = mul i64 %31, %33
  %35 = getelementptr inbounds nuw i8, ptr %17, i64 48
  %36 = load i64, ptr %35, align 8, !tbaa !26
  %37 = mul i64 %34, %36
  %38 = getelementptr inbounds nuw i8, ptr %17, i64 56
  %39 = load i64, ptr %38, align 8, !tbaa !26
  %40 = mul i64 %37, %39
  %41 = add nuw nsw i64 %15, 8
  %42 = icmp eq i64 %41, %13
  br i1 %42, label %43, label %14, !llvm.loop !77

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
  %54 = load i64, ptr %53, align 8, !tbaa !26
  %55 = mul i64 %54, %51
  %56 = add nuw nsw i64 %50, 1
  %57 = add nuw nsw i64 %52, 1
  %58 = icmp eq i64 %57, %10
  br i1 %58, label %.loopexit, label %49, !llvm.loop !78

.loopexit:                                        ; preds = %49, %43, %1
  %59 = phi i64 [ 1, %1 ], [ %40, %43 ], [ %55, %49 ]
  %60 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %61 = load i64, ptr %60, align 8, !tbaa !26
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
  %.pre = load ptr, ptr %0, align 8, !tbaa !24
  %.pre8 = load i64, ptr %5, align 8, !tbaa !26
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

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, argmem: none, target_mem0: none, target_mem1: none) uwtable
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
define dso_local nonnull ptr @buchar_dynarray_new_shaped(i64 noundef %0, i64 noundef %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #10 {
  %4 = icmp sgt i64 %0, 0
  br i1 %4, label %.preheader15, label %.loopexit14

5:                                                ; preds = %20
  %6 = icmp eq i32 %15, 0
  br i1 %6, label %36, label %.loopexit14

.preheader:                                       ; preds = %32, %34
  %7 = phi i64 [ %35, %34 ], [ %33, %32 ]
  %8 = getelementptr inbounds nuw i64, ptr %2, i64 %7
  %9 = load i64, ptr %8, align 8, !tbaa !38
  %10 = icmp sgt i64 %9, -1
  br i1 %10, label %12, label %.loopexit12

.loopexit12:                                      ; preds = %.preheader15, %.preheader
  %11 = phi i64 [ %9, %.preheader ], [ %28, %.preheader15 ]
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.48, i64 noundef %11) #26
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.48) #26
  unreachable

20:                                               ; preds = %.loopexit13
  %21 = extractvalue { i64, i1 } %17, 0
  %22 = add nuw nsw i64 %14, 1
  %23 = icmp eq i64 %22, %0
  br i1 %23, label %5, label %.preheader15, !llvm.loop !80

.preheader15:                                     ; preds = %3, %20
  %24 = phi i64 [ %21, %20 ], [ 1, %3 ]
  %25 = phi i64 [ %22, %20 ], [ 0, %3 ]
  %26 = phi i32 [ %15, %20 ], [ 0, %3 ]
  %27 = getelementptr inbounds nuw i64, ptr %2, i64 %25
  %28 = load i64, ptr %27, align 8, !tbaa !38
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
  br i1 %.not.not.not, label %.loopexit14, label %.preheader, !llvm.loop !81

36:                                               ; preds = %5
  %37 = icmp slt i64 %21, 0
  br i1 %37, label %38, label %.loopexit14

38:                                               ; preds = %36
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.48, i64 noundef %21) #26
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
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.48, i64 noundef %39) #26
  unreachable

45:                                               ; preds = %.loopexit14, %41
  %46 = mul i64 %39, %1
  %47 = tail call i64 @llvm.umax.i64(i64 %46, i64 1)
  %48 = shl i64 %0, 3
  %49 = sub i64 9223372036854775736, %48
  %50 = icmp ugt i64 %47, %49
  br i1 %50, label %51, label %52

51:                                               ; preds = %45
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.48, i64 noundef %39) #26
  unreachable

52:                                               ; preds = %45
  %53 = load i32, ptr @kBucharDynArrayTypeId, align 4, !tbaa !15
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
  store i32 %count.i.i, ptr @kBucharDynArrayTypeId, align 4, !tbaa !15
  br label %59

59:                                               ; preds = %bucle_arc_register_type.exit.i, %52
  %60 = phi i32 [ %53, %52 ], [ %count.i.i, %bucle_arc_register_type.exit.i ]
  %61 = icmp sgt i64 %47, %49
  br i1 %61, label %62, label %63

62:                                               ; preds = %59
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.48, i64 noundef range(i64 1, 0) %47) #26
  unreachable

63:                                               ; preds = %59
  %64 = add i64 %48, 71
  %65 = add i64 %64, %47
  %66 = icmp slt i64 %65, 0
  br i1 %66, label %67, label %68

67:                                               ; preds = %63
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.48, i64 noundef %65) #26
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
  %hdr.i.i = tail call ptr @calloc(i64 1, i64 %total.i.i)
  %75 = icmp eq ptr %hdr.i.i, null
  br i1 %75, label %bucle_arc_alloc_zeroed.exit.thread.i, label %bucle_arc_alloc_zeroed.exit.i

bucle_arc_alloc_zeroed.exit.i:                    ; preds = %alloc.i.i
  store i64 1, ptr %hdr.i.i, align 4
  %76 = getelementptr inbounds nuw i8, ptr %hdr.i.i, i64 8
  store i32 %60, ptr %76, align 4
  %payload.i.i = getelementptr i8, ptr %hdr.i.i, i64 16
  %77 = icmp eq ptr %payload.i.i, null
  br i1 %77, label %bucle_arc_alloc_zeroed.exit.thread.i, label %dynarray_alloc.exit

bucle_arc_alloc_zeroed.exit.thread.i:             ; preds = %bucle_arc_alloc_zeroed.exit.i, %alloc.i.i, %lookup.i.i, %68
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.48) #26
  unreachable

dynarray_alloc.exit:                              ; preds = %bucle_arc_alloc_zeroed.exit.i
  %78 = getelementptr i8, ptr %hdr.i.i, i64 24
  store i64 %0, ptr %78, align 8, !tbaa !26
  %79 = getelementptr i8, ptr %hdr.i.i, i64 40
  store i64 %1, ptr %79, align 8, !tbaa !26
  br i1 %4, label %80, label %.loopexit

80:                                               ; preds = %dynarray_alloc.exit
  %81 = getelementptr i8, ptr %hdr.i.i, i64 56
  %82 = icmp samesign ult i64 %0, 4
  br i1 %82, label %.loopexit.loopexit, label %83

83:                                               ; preds = %80
  %84 = and i64 %0, 9223372036854775804
  br label %85

85:                                               ; preds = %85, %83
  %86 = phi i64 [ 0, %83 ], [ %93, %85 ]
  %87 = getelementptr inbounds nuw i64, ptr %2, i64 %86
  %88 = getelementptr inbounds nuw i8, ptr %87, i64 16
  %89 = load <2 x i64>, ptr %87, align 8, !tbaa !38
  %90 = load <2 x i64>, ptr %88, align 8, !tbaa !38
  %91 = getelementptr inbounds nuw i64, ptr %81, i64 %86
  %92 = getelementptr inbounds nuw i8, ptr %91, i64 16
  store <2 x i64> %89, ptr %91, align 8, !tbaa !26
  store <2 x i64> %90, ptr %92, align 8, !tbaa !26
  %93 = add nuw nsw i64 %86, 4
  %94 = icmp eq i64 %93, %84
  br i1 %94, label %95, label %85, !llvm.loop !83

95:                                               ; preds = %85
  %96 = icmp eq i64 %0, %84
  br i1 %96, label %.loopexit, label %.loopexit.loopexit

.loopexit.loopexit:                               ; preds = %80, %95
  %97 = phi i64 [ 0, %80 ], [ %84, %95 ]
  %98 = shl i64 %97, 3
  %99 = getelementptr i8, ptr %hdr.i.i, i64 %98
  %scevgep = getelementptr i8, ptr %99, i64 56
  %scevgep78 = getelementptr nuw i8, ptr %2, i64 %98
  %100 = sub i64 %48, %98
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 8 %scevgep, ptr align 8 %scevgep78, i64 %100, i1 false), !tbaa !85
  %.pre = load i64, ptr %78, align 8, !tbaa !26
  %.pre79 = shl i64 %.pre, 3
  br label %.loopexit

.loopexit:                                        ; preds = %.loopexit.loopexit, %95, %dynarray_alloc.exit
  %.pre-phi = phi i64 [ %.pre79, %.loopexit.loopexit ], [ %48, %95 ], [ %48, %dynarray_alloc.exit ]
  %101 = getelementptr i8, ptr %payload.i.i, i64 %.pre-phi
  %102 = getelementptr i8, ptr %101, i64 71
  %103 = tail call align 32 ptr @llvm.ptrmask.p0.i64(ptr readonly %102, i64 -32)
  store ptr %103, ptr %payload.i.i, align 8, !tbaa !24
  %104 = getelementptr i8, ptr %hdr.i.i, i64 32
  store i64 %39, ptr %104, align 8, !tbaa !26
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
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.15.126, ptr noundef nonnull @.str.2.50) #26
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.106, i64 noundef %0) #26
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.15.126, ptr noundef nonnull @.str.3.51) #26
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.106, i64 noundef %1) #26
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #27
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

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @bucle_arc_refcount(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #16 {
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

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare dso_local i32 @memcmp(ptr noundef captures(none), ptr noundef captures(none), i64 noundef) local_unnamed_addr #17

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias noundef ptr @bucle_arc_alloc(i32 noundef %0) local_unnamed_addr #18 {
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

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @buchar_linalg_axpby_c128(ptr noundef writeonly captures(none) %0, i64 noundef %1, ptr noundef readonly captures(none) %2, i64 noundef %3, i64 noundef %4, ptr noundef readonly captures(none) %5, i64 noundef %6, ptr noundef readonly captures(none) %7, i64 noundef %8, i64 noundef %9, i64 noundef %10) local_unnamed_addr #19 {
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
  %17 = load double, ptr %5, align 8, !tbaa !28, !noalias !86
  br label %21

18:                                               ; preds = %11
  %19 = load i64, ptr %5, align 8, !tbaa !38, !noalias !86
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
  %36 = load double, ptr %35, align 8, !tbaa !28, !noalias !89
  br label %41

37:                                               ; preds = %.preheader
  %38 = getelementptr inbounds i64, ptr %2, i64 %28
  %39 = load i64, ptr %38, align 8, !tbaa !38, !noalias !89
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
  %52 = load double, ptr %51, align 8, !tbaa !28, !noalias !92
  br label %57

53:                                               ; preds = %41
  %54 = getelementptr inbounds i64, ptr %7, i64 %44
  %55 = load i64, ptr %54, align 8, !tbaa !38, !noalias !92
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
  br i1 %70, label %.loopexit, label %.preheader, !llvm.loop !68
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @buchar_linalg_scale_c128(ptr noundef writeonly captures(none) %0, i64 noundef %1, ptr noundef readonly captures(none) %2, i64 noundef %3, i64 noundef %4, ptr noundef readonly captures(none) %5, i64 noundef %6, i64 noundef %7) local_unnamed_addr #19 {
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
  %14 = load double, ptr %5, align 8, !tbaa !28, !noalias !95
  br label %18

15:                                               ; preds = %8
  %16 = load i64, ptr %5, align 8, !tbaa !38, !noalias !95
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
  %38 = load double, ptr %37, align 8, !tbaa !28, !noalias !98
  br label %48

39:                                               ; preds = %31
  %40 = getelementptr inbounds { double, double }, ptr %2, i64 %35
  %41 = load double, ptr %40, align 8, !tbaa !28
  %42 = getelementptr inbounds nuw i8, ptr %40, i64 8
  %43 = load double, ptr %42, align 8, !tbaa !28
  br label %48

44:                                               ; preds = %31
  %45 = getelementptr inbounds i64, ptr %2, i64 %35
  %46 = load i64, ptr %45, align 8, !tbaa !38, !noalias !98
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
  store double %53, ptr %34, align 8, !tbaa !28
  %57 = getelementptr inbounds nuw i8, ptr %34, i64 8
  store double %56, ptr %57, align 8, !tbaa !28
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
  %65 = load double, ptr %64, align 8, !tbaa !28
  %66 = getelementptr inbounds nuw i8, ptr %64, i64 8
  %67 = load double, ptr %66, align 8, !tbaa !28
  %68 = fmul double %19, %65
  %69 = fmul double %20, %67
  %70 = fsub double %68, %69
  %71 = fmul double %20, %65
  %72 = fmul double %19, %67
  %73 = fadd double %71, %72
  store double %70, ptr %62, align 8, !tbaa !28
  %74 = getelementptr inbounds nuw i8, ptr %62, i64 8
  store double %73, ptr %74, align 8, !tbaa !28
  %75 = or disjoint i64 %60, 1
  %76 = mul i64 %75, %1
  %77 = getelementptr inbounds { double, double }, ptr %0, i64 %76
  %78 = mul i64 %75, %3
  %79 = getelementptr inbounds { double, double }, ptr %2, i64 %78
  %80 = load double, ptr %79, align 8, !tbaa !28
  %81 = getelementptr inbounds nuw i8, ptr %79, i64 8
  %82 = load double, ptr %81, align 8, !tbaa !28
  %.pre = fmul double %20, %82
  %.pre3 = fmul double %19, %82
  br label %112

.thread2:                                         ; preds = %59
  %83 = getelementptr inbounds double, ptr %2, i64 %63
  %84 = load double, ptr %83, align 8, !tbaa !28, !noalias !98
  %85 = fmul double %19, %84
  %86 = fsub double %85, %27
  %87 = fmul double %20, %84
  %88 = fadd double %28, %87
  store double %86, ptr %62, align 8, !tbaa !28
  %89 = getelementptr inbounds nuw i8, ptr %62, i64 8
  store double %88, ptr %89, align 8, !tbaa !28
  %90 = or disjoint i64 %60, 1
  %91 = mul i64 %90, %1
  %92 = getelementptr inbounds { double, double }, ptr %0, i64 %91
  %93 = mul i64 %90, %3
  %94 = getelementptr inbounds double, ptr %2, i64 %93
  %95 = load double, ptr %94, align 8, !tbaa !28, !noalias !98
  br label %112

96:                                               ; preds = %59
  %97 = getelementptr inbounds i64, ptr %2, i64 %63
  %98 = load i64, ptr %97, align 8, !tbaa !38, !noalias !98
  %99 = sitofp i64 %98 to double
  %100 = fmul double %19, %99
  %101 = fsub double %100, %27
  %102 = fmul double %20, %99
  %103 = fadd double %28, %102
  store double %101, ptr %62, align 8, !tbaa !28
  %104 = getelementptr inbounds nuw i8, ptr %62, i64 8
  store double %103, ptr %104, align 8, !tbaa !28
  %105 = or disjoint i64 %60, 1
  %106 = mul i64 %105, %1
  %107 = getelementptr inbounds { double, double }, ptr %0, i64 %106
  %108 = mul i64 %105, %3
  %109 = getelementptr inbounds i64, ptr %2, i64 %108
  %110 = load i64, ptr %109, align 8, !tbaa !38, !noalias !98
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
  store double %116, ptr %113, align 8, !tbaa !28
  %119 = getelementptr inbounds nuw i8, ptr %113, i64 8
  store double %118, ptr %119, align 8, !tbaa !28
  %120 = add nuw i64 %60, 2
  %121 = icmp eq i64 %120, %26
  br i1 %121, label %29, label %59, !llvm.loop !43
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @buchar_linalg_divide_c128(ptr noundef writeonly captures(none) %0, i64 noundef %1, ptr noundef readonly captures(none) %2, i64 noundef %3, i64 noundef %4, ptr noundef readonly captures(none) %5, i64 noundef %6, i64 noundef %7) local_unnamed_addr #19 {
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
  %14 = load double, ptr %5, align 8, !tbaa !28, !noalias !101
  br label %18

15:                                               ; preds = %8
  %16 = load i64, ptr %5, align 8, !tbaa !38, !noalias !101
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
  %48 = load double, ptr %47, align 8, !tbaa !28, !noalias !104
  br label %53

49:                                               ; preds = %36
  %50 = getelementptr inbounds i64, ptr %2, i64 %40
  %51 = load i64, ptr %50, align 8, !tbaa !38, !noalias !104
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
  br i1 %71, label %.loopexit, label %36, !llvm.loop !44
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @buchar_linalg_dot_c128(ptr noundef writeonly captures(none) %0, ptr noundef readonly captures(none) %1, i64 noundef %2, i64 noundef %3, ptr noundef readonly captures(none) %4, i64 noundef %5, i64 noundef %6, i64 noundef %7) local_unnamed_addr #19 {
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
  %21 = load double, ptr %20, align 8, !tbaa !28, !noalias !107
  br label %26

22:                                               ; preds = %.preheader
  %23 = getelementptr inbounds i64, ptr %1, i64 %13
  %24 = load i64, ptr %23, align 8, !tbaa !38, !noalias !107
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
  %37 = load double, ptr %36, align 8, !tbaa !28, !noalias !110
  br label %42

38:                                               ; preds = %26
  %39 = getelementptr inbounds i64, ptr %4, i64 %29
  %40 = load i64, ptr %39, align 8, !tbaa !38, !noalias !110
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
  br i1 %55, label %.loopexit, label %.preheader, !llvm.loop !72
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @buchar_linalg_hadamard_c128(ptr noundef writeonly captures(none) %0, i64 noundef %1, ptr noundef readonly captures(none) %2, i64 noundef %3, i64 noundef %4, ptr noundef readonly captures(none) %5, i64 noundef %6, i64 noundef %7, i64 noundef %8) local_unnamed_addr #19 {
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
  %22 = load double, ptr %21, align 8, !tbaa !28, !noalias !113
  br label %27

23:                                               ; preds = %.preheader
  %24 = getelementptr inbounds i64, ptr %2, i64 %14
  %25 = load i64, ptr %24, align 8, !tbaa !38, !noalias !113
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
  %38 = load double, ptr %37, align 8, !tbaa !28, !noalias !116
  br label %43

39:                                               ; preds = %27
  %40 = getelementptr inbounds i64, ptr %5, i64 %30
  %41 = load i64, ptr %40, align 8, !tbaa !38, !noalias !116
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
define dso_local void @buchar_linalg_axpy_c128(ptr noundef captures(none) %0, i64 noundef %1, ptr noundef readonly captures(none) %2, i64 noundef %3, ptr noundef readonly captures(none) %4, i64 noundef %5, i64 noundef %6, i64 noundef %7) local_unnamed_addr #19 {
  switch i64 %3, label %14 [
    i64 2, label %9
    i64 1, label %11
  ]

9:                                                ; preds = %8
  %10 = load <2 x double>, ptr %2, align 8, !tbaa !28
  br label %18

11:                                               ; preds = %8
  %12 = load double, ptr %2, align 8, !tbaa !28, !noalias !119
  %13 = insertelement <2 x double> <double poison, double 0.000000e+00>, double %12, i64 0
  br label %18

14:                                               ; preds = %8
  %15 = load i64, ptr %2, align 8, !tbaa !38, !noalias !119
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
  %35 = load double, ptr %34, align 8, !tbaa !28, !noalias !122
  br label %40

36:                                               ; preds = %23
  %37 = getelementptr inbounds i64, ptr %4, i64 %27
  %38 = load i64, ptr %37, align 8, !tbaa !38, !noalias !122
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
  br i1 %55, label %.loopexit, label %23, !llvm.loop !51
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @buchar_linalg_fill_c128(ptr noundef writeonly captures(none) %0, i64 noundef %1, ptr noundef readonly captures(none) %2, i64 noundef %3, i64 noundef %4) local_unnamed_addr #19 {
  switch i64 %3, label %11 [
    i64 2, label %6
    i64 1, label %8
  ]

6:                                                ; preds = %5
  %7 = load <2 x double>, ptr %2, align 8, !tbaa !28
  br label %15

8:                                                ; preds = %5
  %9 = load double, ptr %2, align 8, !tbaa !28, !noalias !125
  %10 = insertelement <2 x double> <double poison, double 0.000000e+00>, double %9, i64 0
  br label %15

11:                                               ; preds = %5
  %12 = load i64, ptr %2, align 8, !tbaa !38, !noalias !125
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
  br i1 %34, label %35, label %27, !llvm.loop !128

35:                                               ; preds = %27
  %36 = icmp eq i64 %4, %25
  br i1 %36, label %.loopexit, label %37

37:                                               ; preds = %35
  %38 = and i64 %4, 12
  %39 = icmp eq i64 %38, 0
  br i1 %39, label %50, label %40, !prof !129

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
  br i1 %47, label %48, label %43, !llvm.loop !130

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
  br i1 %61, label %.loopexit4, label %.preheader3, !llvm.loop !131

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
  br i1 %90, label %.loopexit, label %.preheader, !llvm.loop !132
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @buchar_linalg_copy_c128(ptr noundef writeonly captures(none) %0, i64 noundef %1, ptr noundef readonly captures(none) %2, i64 noundef %3, i64 noundef %4, i64 noundef %5) local_unnamed_addr #19 {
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
  %22 = load double, ptr %21, align 8, !tbaa !28, !noalias !133
  br label %32

23:                                               ; preds = %15
  %24 = getelementptr inbounds { double, double }, ptr %2, i64 %19
  %25 = load double, ptr %24, align 8, !tbaa !28
  %26 = getelementptr inbounds nuw i8, ptr %24, i64 8
  %27 = load double, ptr %26, align 8, !tbaa !28
  br label %32

28:                                               ; preds = %15
  %29 = getelementptr inbounds i64, ptr %2, i64 %19
  %30 = load i64, ptr %29, align 8, !tbaa !38, !noalias !133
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
  %43 = load <2 x double>, ptr %42, align 8, !tbaa !28
  store <2 x double> %43, ptr %40, align 8, !tbaa !28
  %44 = or disjoint i64 %38, 1
  %45 = mul i64 %44, %1
  %46 = getelementptr inbounds { double, double }, ptr %0, i64 %45
  %47 = mul i64 %44, %3
  %48 = getelementptr inbounds { double, double }, ptr %2, i64 %47
  %49 = load double, ptr %48, align 8, !tbaa !28
  %50 = getelementptr inbounds nuw i8, ptr %48, i64 8
  %51 = load double, ptr %50, align 8, !tbaa !28
  br label %73

.thread2:                                         ; preds = %37
  %52 = getelementptr inbounds double, ptr %2, i64 %41
  %53 = load double, ptr %52, align 8, !tbaa !28, !noalias !133
  %54 = insertelement <2 x double> <double poison, double 0.000000e+00>, double %53, i64 0
  store <2 x double> %54, ptr %40, align 8, !tbaa !28
  %55 = or disjoint i64 %38, 1
  %56 = mul i64 %55, %1
  %57 = getelementptr inbounds { double, double }, ptr %0, i64 %56
  %58 = mul i64 %55, %3
  %59 = getelementptr inbounds double, ptr %2, i64 %58
  %60 = load double, ptr %59, align 8, !tbaa !28, !noalias !133
  br label %73

61:                                               ; preds = %37
  %62 = getelementptr inbounds i64, ptr %2, i64 %41
  %63 = load i64, ptr %62, align 8, !tbaa !38, !noalias !133
  %64 = sitofp i64 %63 to double
  store double %64, ptr %40, align 8, !tbaa !28
  %65 = getelementptr inbounds nuw i8, ptr %40, i64 8
  store double 0.000000e+00, ptr %65, align 8, !tbaa !28
  %66 = or disjoint i64 %38, 1
  %67 = mul i64 %66, %1
  %68 = getelementptr inbounds { double, double }, ptr %0, i64 %67
  %69 = mul i64 %66, %3
  %70 = getelementptr inbounds i64, ptr %2, i64 %69
  %71 = load i64, ptr %70, align 8, !tbaa !38, !noalias !133
  %72 = sitofp i64 %71 to double
  br label %73

73:                                               ; preds = %61, %.thread, %.thread2
  %74 = phi ptr [ %68, %61 ], [ %46, %.thread ], [ %57, %.thread2 ]
  %75 = phi double [ 0.000000e+00, %61 ], [ %51, %.thread ], [ 0.000000e+00, %.thread2 ]
  %76 = phi double [ %72, %61 ], [ %49, %.thread ], [ %60, %.thread2 ]
  store double %76, ptr %74, align 8, !tbaa !28
  %77 = getelementptr inbounds nuw i8, ptr %74, i64 8
  store double %75, ptr %77, align 8, !tbaa !28
  %78 = add nuw i64 %38, 2
  %79 = icmp eq i64 %78, %12
  br i1 %79, label %13, label %37, !llvm.loop !61
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #5 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.15.126, ptr noundef nonnull @.str.100) #26
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.15.126, ptr noundef %0) #26
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.147)
  tail call void @exit(i32 noundef 1) #27
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #5 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.15.126, ptr noundef nonnull @.str.2.102) #26
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.15.126, ptr noundef %0) #26
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.15.126, ptr noundef nonnull @.str.3.103) #26
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.106, i64 noundef %1) #26
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.148)
  tail call void @exit(i32 noundef 1) #27
  unreachable
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define ptr @bucle_arc_retain(ptr returned captures(address_is_null, ret: address, provenance) %0) local_unnamed_addr #20 {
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
define internal void @buchar_string_arc_destructor(ptr noundef readonly captures(none) %0) #21 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !136
  tail call void @free(ptr noundef %3)
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local noundef nonnull ptr @buchar_string_from_literal(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #10 {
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.111) #26
  unreachable

19:                                               ; preds = %bucle_arc_alloc.exit.i
  %20 = getelementptr i8, ptr %hdr.i.i, i64 24
  store i64 %1, ptr %20, align 8, !tbaa !139
  %21 = add i64 %1, 1
  %22 = icmp slt i64 %21, 0
  br i1 %22, label %23, label %24

23:                                               ; preds = %19
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.111, i64 noundef %21) #26
  unreachable

24:                                               ; preds = %19
  %25 = tail call i64 @llvm.umax.i64(i64 %21, i64 1)
  %26 = tail call ptr @malloc(i64 noundef %25) #28
  %27 = icmp eq ptr %26, null
  br i1 %27, label %28, label %buchar_string_alloc.exit

28:                                               ; preds = %24
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.111) #26
  unreachable

buchar_string_alloc.exit:                         ; preds = %24
  %29 = getelementptr i8, ptr %hdr.i.i, i64 32
  store ptr %26, ptr %29, align 8, !tbaa !136
  store i8 0, ptr %26, align 1, !tbaa !85
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %26, ptr align 1 %0, i64 %1, i1 false)
  %30 = getelementptr inbounds i8, ptr %26, i64 %1
  store i8 0, ptr %30, align 1, !tbaa !85
  store i64 %1, ptr %payload.i.i, align 8, !tbaa !140
  ret ptr %payload.i.i
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i64 0, 2) i64 @buchar_string_eq(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #22 {
  %3 = load i64, ptr %0, align 8, !tbaa !140
  %4 = load i64, ptr %1, align 8, !tbaa !140
  %5 = icmp eq i64 %3, %4
  br i1 %5, label %6, label %14

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %8 = load ptr, ptr %7, align 8, !tbaa !136
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %10 = load ptr, ptr %9, align 8, !tbaa !136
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
  %3 = load ptr, ptr %2, align 8, !tbaa !136
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.15.126, ptr noundef %3) #26
  ret void
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i64 0, 2) i64 @buchar_variant_eq(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #22 {
  %3 = load i64, ptr %0, align 8, !tbaa !141
  %4 = load i64, ptr %1, align 8, !tbaa !141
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
  %9 = load i64, ptr %8, align 8, !tbaa !38
  %10 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %11 = load i64, ptr %10, align 8, !tbaa !38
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
  %33 = load i64, ptr %32, align 8, !tbaa !38
  %34 = inttoptr i64 %33 to ptr
  %35 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %36 = load i64, ptr %35, align 8, !tbaa !38
  %37 = inttoptr i64 %36 to ptr
  %38 = load i64, ptr %34, align 8, !tbaa !140
  %39 = load i64, ptr %37, align 8, !tbaa !140
  %40 = icmp eq i64 %38, %39
  br i1 %40, label %41, label %buchar_string_eq.exit

41:                                               ; preds = %31
  %42 = getelementptr inbounds nuw i8, ptr %34, i64 16
  %43 = load ptr, ptr %42, align 8, !tbaa !136
  %44 = getelementptr inbounds nuw i8, ptr %37, i64 16
  %45 = load ptr, ptr %44, align 8, !tbaa !136
  %46 = tail call i32 @memcmp(ptr noundef %43, ptr noundef %45, i64 noundef %38)
  %47 = icmp eq i32 %46, 0
  br label %buchar_string_eq.exit

buchar_string_eq.exit:                            ; preds = %41, %31, %6, %19, %25, %2, %13, %7
  %.shrunk = phi i1 [ false, %6 ], [ %30, %25 ], [ %12, %7 ], [ %18, %13 ], [ false, %2 ], [ false, %19 ], [ %47, %41 ], [ false, %31 ]
  %48 = zext i1 %.shrunk to i64
  ret i64 %48
}

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #23

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #23

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.copysign.f64(double, double) #24

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #25

attributes #0 = { uwtable }
attributes #1 = { nofree nounwind uwtable }
attributes #2 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #3 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #4 = { nofree noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #5 = { cold nofree noreturn nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #6 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #7 = { nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #8 = { mustprogress nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write) }
attributes #9 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #10 = { nofree nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #11 = { mustprogress nofree nounwind willreturn memory(readwrite, argmem: none, target_mem0: none, target_mem1: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #12 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #13 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #14 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #15 = { mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #16 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #17 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: read) "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #18 = { mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem0: none, target_mem1: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #19 = { nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #20 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable }
attributes #21 = { mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #22 = { mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #23 = { nofree nounwind }
attributes #24 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #25 = { nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #26 = { nounwind }
attributes #27 = { cold noreturn nounwind }
attributes #28 = { allocsize(0) }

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
!27 = !{!"_BitInt(64)", !17, i64 0}
!28 = !{!29, !29, i64 0}
!29 = !{!"double", !17, i64 0}
!30 = !{!31}
!31 = distinct !{!31, !32, !"buchar_linalg_load_number: argument 0"}
!32 = distinct !{!32, !"buchar_linalg_load_number"}
!33 = distinct !{!33, !34, !35, !36, !37}
!34 = !{!"llvm.loop.mustprogress"}
!35 = !{!"llvm.loop.vectorize.width", i32 1}
!36 = !{!"llvm.loop.interleave.count", i32 1}
!37 = !{!"llvm.loop.unroll.runtime.disable"}
!38 = !{!39, !39, i64 0}
!39 = !{!"long long", !17, i64 0}
!40 = !{!41}
!41 = distinct !{!41, !42, !"buchar_linalg_load_number: argument 0"}
!42 = distinct !{!42, !"buchar_linalg_load_number"}
!43 = distinct !{!43, !34, !35, !36, !37}
!44 = distinct !{!44, !34, !35, !36, !37}
!45 = !{}
!46 = !{i64 48}
!47 = !{i64 8}
!48 = !{!49}
!49 = distinct !{!49, !50, !"buchar_linalg_load_number: argument 0"}
!50 = distinct !{!50, !"buchar_linalg_load_number"}
!51 = distinct !{!51, !34, !35, !36, !37}
!52 = !{!53}
!53 = distinct !{!53, !54, !"buchar_linalg_load_number: argument 0"}
!54 = distinct !{!54, !"buchar_linalg_load_number"}
!55 = !{!56}
!56 = distinct !{!56, !57, !"buchar_linalg_load_number: argument 0"}
!57 = distinct !{!57, !"buchar_linalg_load_number"}
!58 = !{!59}
!59 = distinct !{!59, !60, !"buchar_linalg_load_number: argument 0"}
!60 = distinct !{!60, !"buchar_linalg_load_number"}
!61 = distinct !{!61, !34, !35, !36, !37}
!62 = !{!63}
!63 = distinct !{!63, !64, !"buchar_linalg_load_number: argument 0"}
!64 = distinct !{!64, !"buchar_linalg_load_number"}
!65 = !{!66}
!66 = distinct !{!66, !67, !"buchar_linalg_load_number: argument 0"}
!67 = distinct !{!67, !"buchar_linalg_load_number"}
!68 = distinct !{!68, !34, !35, !36, !37}
!69 = !{!70}
!70 = distinct !{!70, !71, !"buchar_linalg_load_number: argument 0"}
!71 = distinct !{!71, !"buchar_linalg_load_number"}
!72 = distinct !{!72, !34, !35, !36, !37}
!73 = !{!74}
!74 = distinct !{!74, !75, !"buchar_linalg_load_number: argument 0"}
!75 = distinct !{!75, !"buchar_linalg_load_number"}
!76 = !{i64 56}
!77 = distinct !{!77, !34, !35, !36, !37}
!78 = distinct !{!78, !79, !35, !36}
!79 = !{!"llvm.loop.unroll.disable"}
!80 = distinct !{!80, !34, !35, !36, !37}
!81 = distinct !{!81, !34, !82, !35, !36, !37}
!82 = !{!"llvm.loop.peeled.count", i32 1}
!83 = distinct !{!83, !34, !84, !37}
!84 = !{!"llvm.loop.isvectorized", i32 1}
!85 = !{!17, !17, i64 0}
!86 = !{!87}
!87 = distinct !{!87, !88, !"buchar_linalg_load_number: argument 0"}
!88 = distinct !{!88, !"buchar_linalg_load_number"}
!89 = !{!90}
!90 = distinct !{!90, !91, !"buchar_linalg_load_number: argument 0"}
!91 = distinct !{!91, !"buchar_linalg_load_number"}
!92 = !{!93}
!93 = distinct !{!93, !94, !"buchar_linalg_load_number: argument 0"}
!94 = distinct !{!94, !"buchar_linalg_load_number"}
!95 = !{!96}
!96 = distinct !{!96, !97, !"buchar_linalg_load_number: argument 0"}
!97 = distinct !{!97, !"buchar_linalg_load_number"}
!98 = !{!99}
!99 = distinct !{!99, !100, !"buchar_linalg_load_number: argument 0"}
!100 = distinct !{!100, !"buchar_linalg_load_number"}
!101 = !{!102}
!102 = distinct !{!102, !103, !"buchar_linalg_load_number: argument 0"}
!103 = distinct !{!103, !"buchar_linalg_load_number"}
!104 = !{!105}
!105 = distinct !{!105, !106, !"buchar_linalg_load_number: argument 0"}
!106 = distinct !{!106, !"buchar_linalg_load_number"}
!107 = !{!108}
!108 = distinct !{!108, !109, !"buchar_linalg_load_number: argument 0"}
!109 = distinct !{!109, !"buchar_linalg_load_number"}
!110 = !{!111}
!111 = distinct !{!111, !112, !"buchar_linalg_load_number: argument 0"}
!112 = distinct !{!112, !"buchar_linalg_load_number"}
!113 = !{!114}
!114 = distinct !{!114, !115, !"buchar_linalg_load_number: argument 0"}
!115 = distinct !{!115, !"buchar_linalg_load_number"}
!116 = !{!117}
!117 = distinct !{!117, !118, !"buchar_linalg_load_number: argument 0"}
!118 = distinct !{!118, !"buchar_linalg_load_number"}
!119 = !{!120}
!120 = distinct !{!120, !121, !"buchar_linalg_load_number: argument 0"}
!121 = distinct !{!121, !"buchar_linalg_load_number"}
!122 = !{!123}
!123 = distinct !{!123, !124, !"buchar_linalg_load_number: argument 0"}
!124 = distinct !{!124, !"buchar_linalg_load_number"}
!125 = !{!126}
!126 = distinct !{!126, !127, !"buchar_linalg_load_number: argument 0"}
!127 = distinct !{!127, !"buchar_linalg_load_number"}
!128 = distinct !{!128, !34, !84, !37}
!129 = !{!"branch_weights", i32 4, i32 12}
!130 = distinct !{!130, !34, !84, !37}
!131 = distinct !{!131, !79, !35, !36}
!132 = distinct !{!132, !34, !84, !37}
!133 = !{!134}
!134 = distinct !{!134, !135, !"buchar_linalg_load_number: argument 0"}
!135 = distinct !{!135, !"buchar_linalg_load_number"}
!136 = !{!137, !138, i64 16}
!137 = !{!"BucleString", !39, i64 0, !39, i64 8, !138, i64 16}
!138 = !{!"p1 omnipotent char", !25, i64 0}
!139 = !{!137, !39, i64 8}
!140 = !{!137, !39, i64 0}
!141 = !{!142, !39, i64 0}
!142 = !{!"BucharVariant", !39, i64 0, !17, i64 8}
