; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@__bucle.src.4.left = local_unnamed_addr global ptr null
@__bucle.src.5.right = local_unnamed_addr global ptr null
@__bucle.src.11.outer_value = local_unnamed_addr global ptr null
@__bucle.src.12.matrix_value = local_unnamed_addr global ptr null
@__bucle.src.10.transposed = local_unnamed_addr global ptr null
@__bucle.src.9.adjointed = local_unnamed_addr global ptr null
@__bucle.src.8.integers = local_unnamed_addr global ptr null
@__bucle.src.12.mixed_vector = local_unnamed_addr global ptr null
@__bucle.src.12.mixed_matrix = local_unnamed_addr global ptr null
@__bucle.src.13.vector_matrix = local_unnamed_addr global ptr null
@__bucle.src.4.zero = local_unnamed_addr global double 0.000000e+00
@__bucle.src.3.nan = local_unnamed_addr global double 0.000000e+00
@__bucle.src.8.infinity = local_unnamed_addr global double 0.000000e+00
@__bucle.src.17.infinity_then_nan = local_unnamed_addr global ptr null
@__bucle.src.17.nan_then_infinity = local_unnamed_addr global ptr null
@__bucle.src.12.one_infinity = local_unnamed_addr global ptr null
@__bucle.src.6.finite = local_unnamed_addr global ptr null
@.str.lit.58 = private unnamed_addr constant [4 x i8] c"dot\00", align 1
@.str.lit.59 = private unnamed_addr constant [15 x i8] c"second operand\00", align 1
@.str.lit.391 = private unnamed_addr constant [2 x i8] c"*\00", align 1
@.str.lit.392 = private unnamed_addr constant [39 x i8] c"contracted extent of the right operand\00", align 1
@.str.3 = private unnamed_addr constant [5 x i8] c"true\00", align 1
@.str.4 = private unnamed_addr constant [6 x i8] c"false\00", align 1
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
  store ptr null, ptr @__bucle.src.4.left, align 8
  store ptr null, ptr @__bucle.src.5.right, align 8
  store ptr null, ptr @__bucle.src.11.outer_value, align 8
  store ptr null, ptr @__bucle.src.12.matrix_value, align 8
  store ptr null, ptr @__bucle.src.10.transposed, align 8
  store ptr null, ptr @__bucle.src.9.adjointed, align 8
  store ptr null, ptr @__bucle.src.8.integers, align 8
  store ptr null, ptr @__bucle.src.12.mixed_vector, align 8
  store ptr null, ptr @__bucle.src.12.mixed_matrix, align 8
  store ptr null, ptr @__bucle.src.13.vector_matrix, align 8
  store ptr null, ptr @__bucle.src.17.infinity_then_nan, align 8
  store ptr null, ptr @__bucle.src.17.nan_then_infinity, align 8
  store ptr null, ptr @__bucle.src.12.one_infinity, align 8
  store ptr null, ptr @__bucle.src.6.finite, align 8
  %0 = tail call ptr @buchar_dynarray_new(i64 1, i64 16)
  %1 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %2 = load ptr, ptr %1, align 8, !tbaa !24
  store i64 2, ptr %2, align 8, !tbaa !29
  tail call void @buchar_dynarray_commit(ptr nonnull %0)
  %3 = load ptr, ptr %0, align 8, !tbaa !30
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 32
  store double 1.000000e+00, ptr %3, align 8
  %.repack26 = getelementptr inbounds nuw i8, ptr %3, i64 8
  store double 1.000000e+00, ptr %.repack26, align 8
  %5 = load ptr, ptr %0, align 8, !tbaa !30
  %6 = load i64, ptr %4, align 8, !tbaa !31
  %7 = getelementptr inbounds i8, ptr %5, i64 %6
  store double 2.000000e+00, ptr %7, align 8
  %.repack27 = getelementptr inbounds nuw i8, ptr %7, i64 8
  store double 0.000000e+00, ptr %.repack27, align 8
  store ptr %0, ptr @__bucle.src.4.left, align 8
  %8 = tail call ptr @buchar_dynarray_new(i64 1, i64 16)
  %9 = getelementptr inbounds nuw i8, ptr %8, i64 8
  %10 = load ptr, ptr %9, align 8, !tbaa !24
  store i64 2, ptr %10, align 8, !tbaa !29
  tail call void @buchar_dynarray_commit(ptr nonnull %8)
  %11 = load ptr, ptr %8, align 8, !tbaa !30
  %12 = getelementptr inbounds nuw i8, ptr %8, i64 32
  store double 3.000000e+00, ptr %11, align 8
  %.repack28 = getelementptr inbounds nuw i8, ptr %11, i64 8
  store double 0.000000e+00, ptr %.repack28, align 8
  %13 = load ptr, ptr %8, align 8, !tbaa !30
  %14 = load i64, ptr %12, align 8, !tbaa !31
  %15 = getelementptr inbounds i8, ptr %13, i64 %14
  store double 4.000000e+00, ptr %15, align 8
  %.repack29 = getelementptr inbounds nuw i8, ptr %15, i64 8
  store double -1.000000e+00, ptr %.repack29, align 8
  store ptr %8, ptr @__bucle.src.5.right, align 8
  %16 = load ptr, ptr @__bucle.src.4.left, align 8
  %17 = getelementptr inbounds nuw i8, ptr %16, i64 8
  %18 = load ptr, ptr %17, align 8, !tbaa !24
  %19 = load i64, ptr %18, align 8, !tbaa !29
  %20 = load ptr, ptr %9, align 8, !tbaa !24
  %21 = load i64, ptr %20, align 8, !tbaa !29
  %.not = icmp eq i64 %21, %19
  br i1 %.not, label %linalg.extent.ok1, label %linalg.extent.err0

linalg.extent.err0:                               ; preds = %entry
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.58, ptr nonnull @.str.lit.59, i64 %19, i64 %21)
  unreachable

linalg.extent.ok1:                                ; preds = %entry
  %22 = load ptr, ptr %16, align 8, !tbaa !30
  %23 = load ptr, ptr %8, align 8, !tbaa !30
  %24 = icmp sgt i64 %19, 0
  br i1 %24, label %.preheader.i, label %buchar_linalg_dot_c128.exit

.preheader.i:                                     ; preds = %linalg.extent.ok1, %.preheader.i
  %25 = phi i64 [ %44, %.preheader.i ], [ 0, %linalg.extent.ok1 ]
  %26 = phi <2 x double> [ %43, %.preheader.i ], [ zeroinitializer, %linalg.extent.ok1 ]
  %27 = getelementptr inbounds nuw { double, double }, ptr %22, i64 %25
  %28 = getelementptr inbounds nuw i8, ptr %27, i64 8
  %29 = load double, ptr %27, align 8, !tbaa !32
  %30 = load double, ptr %28, align 8, !tbaa !32
  %31 = getelementptr inbounds nuw { double, double }, ptr %23, i64 %25
  %32 = load double, ptr %31, align 8, !tbaa !32
  %33 = getelementptr inbounds nuw i8, ptr %31, i64 8
  %34 = load double, ptr %33, align 8, !tbaa !32
  %35 = fmul double %29, %32
  %36 = fmul double %30, %34
  %37 = fmul double %29, %34
  %38 = fmul double %30, %32
  %39 = fsub double %37, %38
  %40 = fadd double %35, %36
  %41 = insertelement <2 x double> poison, double %40, i64 0
  %42 = insertelement <2 x double> %41, double %39, i64 1
  %43 = fadd <2 x double> %26, %42
  %44 = add nuw nsw i64 %25, 1
  %45 = icmp eq i64 %44, %19
  br i1 %45, label %buchar_linalg_dot_c128.exit.loopexit, label %.preheader.i, !llvm.loop !34

buchar_linalg_dot_c128.exit.loopexit:             ; preds = %.preheader.i
  %46 = extractelement <2 x double> %43, i64 0
  %47 = extractelement <2 x double> %43, i64 1
  br label %buchar_linalg_dot_c128.exit

buchar_linalg_dot_c128.exit:                      ; preds = %buchar_linalg_dot_c128.exit.loopexit, %linalg.extent.ok1
  %.off0 = phi double [ 0.000000e+00, %linalg.extent.ok1 ], [ %46, %buchar_linalg_dot_c128.exit.loopexit ]
  %.off64 = phi double [ 0.000000e+00, %linalg.extent.ok1 ], [ %47, %buchar_linalg_dot_c128.exit.loopexit ]
  %48 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.off0) #26
  %49 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.off64) #26
  %putchar.i = tail call i32 @putchar(i32 105)
  %putchar.i157 = tail call i32 @putchar(i32 10)
  %50 = load ptr, ptr @__bucle.src.4.left, align 8
  %51 = load ptr, ptr @__bucle.src.5.right, align 8
  %52 = getelementptr inbounds nuw i8, ptr %50, i64 8
  %53 = load ptr, ptr %52, align 8, !tbaa !24
  %54 = load i64, ptr %53, align 8, !tbaa !29
  %55 = getelementptr inbounds nuw i8, ptr %51, i64 8
  %56 = load ptr, ptr %55, align 8, !tbaa !24
  %57 = load i64, ptr %56, align 8, !tbaa !29
  %.not34 = icmp eq i64 %57, %54
  br i1 %.not34, label %linalg.extent.ok3, label %linalg.extent.err2

linalg.extent.err2:                               ; preds = %buchar_linalg_dot_c128.exit
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.391, ptr nonnull @.str.lit.392, i64 %54, i64 %57)
  unreachable

linalg.extent.ok3:                                ; preds = %buchar_linalg_dot_c128.exit
  %58 = load ptr, ptr %50, align 8, !tbaa !30
  %59 = load ptr, ptr %51, align 8, !tbaa !30
  %60 = icmp sgt i64 %54, 0
  br i1 %60, label %.preheader.i158, label %buchar_linalg_dot_c128.exit159

.preheader.i158:                                  ; preds = %linalg.extent.ok3, %.preheader.i158
  %61 = phi i64 [ %80, %.preheader.i158 ], [ 0, %linalg.extent.ok3 ]
  %62 = phi <2 x double> [ %79, %.preheader.i158 ], [ zeroinitializer, %linalg.extent.ok3 ]
  %63 = getelementptr inbounds nuw { double, double }, ptr %58, i64 %61
  %64 = getelementptr inbounds nuw i8, ptr %63, i64 8
  %65 = load double, ptr %63, align 8, !tbaa !32
  %66 = load double, ptr %64, align 8, !tbaa !32
  %67 = getelementptr inbounds nuw { double, double }, ptr %59, i64 %61
  %68 = load double, ptr %67, align 8, !tbaa !32
  %69 = getelementptr inbounds nuw i8, ptr %67, i64 8
  %70 = load double, ptr %69, align 8, !tbaa !32
  %71 = fmul double %65, %68
  %72 = fmul double %66, %70
  %73 = fmul double %65, %70
  %74 = fmul double %66, %68
  %75 = fsub double %73, %74
  %76 = fadd double %71, %72
  %77 = insertelement <2 x double> poison, double %76, i64 0
  %78 = insertelement <2 x double> %77, double %75, i64 1
  %79 = fadd <2 x double> %62, %78
  %80 = add nuw nsw i64 %61, 1
  %81 = icmp eq i64 %80, %54
  br i1 %81, label %buchar_linalg_dot_c128.exit159.loopexit, label %.preheader.i158, !llvm.loop !34

buchar_linalg_dot_c128.exit159.loopexit:          ; preds = %.preheader.i158
  %82 = extractelement <2 x double> %79, i64 0
  %83 = extractelement <2 x double> %79, i64 1
  br label %buchar_linalg_dot_c128.exit159

buchar_linalg_dot_c128.exit159:                   ; preds = %buchar_linalg_dot_c128.exit159.loopexit, %linalg.extent.ok3
  %.off0800 = phi double [ 0.000000e+00, %linalg.extent.ok3 ], [ %82, %buchar_linalg_dot_c128.exit159.loopexit ]
  %.off64801 = phi double [ 0.000000e+00, %linalg.extent.ok3 ], [ %83, %buchar_linalg_dot_c128.exit159.loopexit ]
  %84 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.off0800) #26
  %85 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.off64801) #26
  %putchar.i160 = tail call i32 @putchar(i32 105)
  %putchar.i161 = tail call i32 @putchar(i32 10)
  %86 = load ptr, ptr @__bucle.src.4.left, align 8
  %87 = getelementptr inbounds nuw i8, ptr %86, i64 8
  %88 = load ptr, ptr %87, align 8, !tbaa !24
  %89 = load i64, ptr %88, align 8, !tbaa !29
  %90 = load ptr, ptr %86, align 8, !tbaa !30
  %91 = icmp sgt i64 %89, 0
  br i1 %91, label %.preheader.i162, label %buchar_linalg_dot_c128.exit163

.preheader.i162:                                  ; preds = %buchar_linalg_dot_c128.exit159, %.preheader.i162
  %92 = phi i64 [ %106, %.preheader.i162 ], [ 0, %buchar_linalg_dot_c128.exit159 ]
  %93 = phi <2 x double> [ %105, %.preheader.i162 ], [ zeroinitializer, %buchar_linalg_dot_c128.exit159 ]
  %94 = getelementptr inbounds nuw { double, double }, ptr %90, i64 %92
  %95 = getelementptr inbounds nuw i8, ptr %94, i64 8
  %96 = load double, ptr %94, align 8, !tbaa !32
  %97 = load double, ptr %95, align 8, !tbaa !32
  %98 = fmul double %96, %96
  %99 = fmul double %97, %97
  %100 = fmul double %96, %97
  %101 = fsub double %100, %100
  %102 = fadd double %98, %99
  %103 = insertelement <2 x double> poison, double %102, i64 0
  %104 = insertelement <2 x double> %103, double %101, i64 1
  %105 = fadd <2 x double> %93, %104
  %106 = add nuw nsw i64 %92, 1
  %107 = icmp eq i64 %106, %89
  br i1 %107, label %buchar_linalg_dot_c128.exit163.loopexit, label %.preheader.i162, !llvm.loop !34

buchar_linalg_dot_c128.exit163.loopexit:          ; preds = %.preheader.i162
  %108 = extractelement <2 x double> %105, i64 0
  %109 = extractelement <2 x double> %105, i64 1
  br label %buchar_linalg_dot_c128.exit163

buchar_linalg_dot_c128.exit163:                   ; preds = %buchar_linalg_dot_c128.exit163.loopexit, %buchar_linalg_dot_c128.exit159
  %.off0806 = phi double [ 0.000000e+00, %buchar_linalg_dot_c128.exit159 ], [ %108, %buchar_linalg_dot_c128.exit163.loopexit ]
  %.off64807 = phi double [ 0.000000e+00, %buchar_linalg_dot_c128.exit159 ], [ %109, %buchar_linalg_dot_c128.exit163.loopexit ]
  %110 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.off0806) #26
  %111 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.off64807) #26
  %putchar.i164 = tail call i32 @putchar(i32 105)
  %putchar.i165 = tail call i32 @putchar(i32 10)
  %112 = load ptr, ptr @__bucle.src.4.left, align 8
  %113 = getelementptr inbounds nuw i8, ptr %112, i64 8
  %114 = load ptr, ptr %113, align 8, !tbaa !24
  %115 = load i64, ptr %114, align 8, !tbaa !29
  %116 = load ptr, ptr %112, align 8, !tbaa !30
  %117 = icmp sgt i64 %115, 0
  br i1 %117, label %.preheader.i166, label %buchar_linalg_norm_c128.exit

.preheader.i166:                                  ; preds = %buchar_linalg_dot_c128.exit163
  %118 = load double, ptr %116, align 8, !tbaa !32
  %119 = tail call double @llvm.fabs.f64(double %118)
  %120 = fcmp uno double %118, 0.000000e+00
  br i1 %120, label %buchar_linalg_norm_c128.exit, label %.lr.ph.i

.lr.ph.i:                                         ; preds = %.preheader.i166, %.backedge.i
  %121 = phi double [ %175, %.backedge.i ], [ %119, %.preheader.i166 ]
  %.pn.i = phi ptr [ %173, %.backedge.i ], [ %116, %.preheader.i166 ]
  %122 = phi double [ %174, %.backedge.i ], [ %118, %.preheader.i166 ]
  %123 = phi double [ %.be13.i, %.backedge.i ], [ 0.000000e+00, %.preheader.i166 ]
  %124 = phi i32 [ %.be12.i, %.backedge.i ], [ 0, %.preheader.i166 ]
  %125 = phi i32 [ %.be11.i, %.backedge.i ], [ 0, %.preheader.i166 ]
  %126 = phi i64 [ %.be10.i, %.backedge.i ], [ 0, %.preheader.i166 ]
  %127 = phi double [ %.be9.i, %.backedge.i ], [ 1.000000e+00, %.preheader.i166 ]
  %128 = phi double [ %.be.i, %.backedge.i ], [ 0.000000e+00, %.preheader.i166 ]
  %.in.i = getelementptr inbounds nuw i8, ptr %.pn.i, i64 8
  %129 = load double, ptr %.in.i, align 8, !tbaa !32
  %130 = fcmp une double %121, 0x7FF0000000000000
  br i1 %130, label %131, label %144

131:                                              ; preds = %.lr.ph.i
  %132 = fcmp oeq double %122, 0.000000e+00
  br i1 %132, label %144, label %133

133:                                              ; preds = %131
  %134 = fcmp olt double %128, %121
  br i1 %134, label %135, label %140

135:                                              ; preds = %133
  %136 = fdiv double %128, %121
  %137 = fmul double %127, %136
  %138 = fmul double %136, %137
  %139 = fadd double %138, 1.000000e+00
  br label %144

140:                                              ; preds = %133
  %141 = fdiv double %121, %128
  %142 = fmul double %141, %141
  %143 = fadd double %127, %142
  br label %144

144:                                              ; preds = %140, %135, %131, %.lr.ph.i
  %145 = phi double [ %123, %135 ], [ %123, %140 ], [ 0x7FF0000000000000, %.lr.ph.i ], [ %123, %131 ]
  %146 = phi i32 [ 1, %135 ], [ 1, %140 ], [ %124, %.lr.ph.i ], [ %124, %131 ]
  %147 = phi i32 [ %125, %135 ], [ %125, %140 ], [ 1, %.lr.ph.i ], [ %125, %131 ]
  %148 = phi double [ %139, %135 ], [ %143, %140 ], [ %127, %.lr.ph.i ], [ %127, %131 ]
  %149 = phi double [ %121, %135 ], [ %128, %140 ], [ %128, %.lr.ph.i ], [ %128, %131 ]
  %150 = tail call double @llvm.fabs.f64(double %129)
  %151 = fcmp uno double %129, 0.000000e+00
  br i1 %151, label %buchar_linalg_norm_c128.exit, label %152

152:                                              ; preds = %144
  %153 = fcmp une double %150, 0x7FF0000000000000
  br i1 %153, label %154, label %.thread.i

154:                                              ; preds = %152
  %155 = fcmp oeq double %129, 0.000000e+00
  br i1 %155, label %167, label %156

156:                                              ; preds = %154
  %157 = fcmp olt double %149, %150
  br i1 %157, label %162, label %158

158:                                              ; preds = %156
  %159 = fdiv double %150, %149
  %160 = fmul double %159, %159
  %161 = fadd double %148, %160
  br label %167

162:                                              ; preds = %156
  %163 = fdiv double %149, %150
  %164 = fmul double %148, %163
  %165 = fmul double %163, %164
  %166 = fadd double %165, 1.000000e+00
  br label %167

167:                                              ; preds = %162, %158, %154
  %168 = phi i32 [ 1, %162 ], [ 1, %158 ], [ %146, %154 ]
  %169 = phi double [ %166, %162 ], [ %161, %158 ], [ %148, %154 ]
  %170 = phi double [ %150, %162 ], [ %149, %158 ], [ %149, %154 ]
  %171 = add nuw nsw i64 %126, 1
  %172 = icmp eq i64 %171, %115
  br i1 %172, label %179, label %.backedge.i

.backedge.i:                                      ; preds = %.thread.i, %167
  %.be.i = phi double [ %170, %167 ], [ %149, %.thread.i ]
  %.be9.i = phi double [ %169, %167 ], [ %148, %.thread.i ]
  %.be10.i = phi i64 [ %171, %167 ], [ %177, %.thread.i ]
  %.be11.i = phi i32 [ %147, %167 ], [ 1, %.thread.i ]
  %.be12.i = phi i32 [ %168, %167 ], [ %146, %.thread.i ]
  %.be13.i = phi double [ %145, %167 ], [ 0x7FF0000000000000, %.thread.i ]
  %173 = getelementptr inbounds { double, double }, ptr %116, i64 %.be10.i
  %174 = load double, ptr %173, align 8, !tbaa !32
  %175 = tail call double @llvm.fabs.f64(double %174)
  %176 = fcmp uno double %174, 0.000000e+00
  br i1 %176, label %buchar_linalg_norm_c128.exit, label %.lr.ph.i, !llvm.loop !36

.thread.i:                                        ; preds = %152
  %177 = add nuw nsw i64 %126, 1
  %178 = icmp eq i64 %177, %115
  br i1 %178, label %buchar_linalg_norm_c128.exit, label %.backedge.i

179:                                              ; preds = %167
  %180 = icmp eq i32 %147, 0
  br i1 %180, label %181, label %buchar_linalg_norm_c128.exit

181:                                              ; preds = %179
  %182 = tail call double @llvm.sqrt.f64(double %169)
  %183 = fmul double %170, %182
  %184 = icmp eq i32 %168, 0
  %185 = select i1 %184, double 0.000000e+00, double %183
  br label %buchar_linalg_norm_c128.exit

buchar_linalg_norm_c128.exit:                     ; preds = %144, %.backedge.i, %.thread.i, %buchar_linalg_dot_c128.exit163, %.preheader.i166, %179, %181
  %186 = phi double [ 0.000000e+00, %buchar_linalg_dot_c128.exit163 ], [ %145, %179 ], [ %185, %181 ], [ %119, %.preheader.i166 ], [ 0x7FF0000000000000, %.thread.i ], [ %150, %144 ], [ %175, %.backedge.i ]
  %187 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %186) #26
  %putchar.i167 = tail call i32 @putchar(i32 10)
  %188 = load ptr, ptr @__bucle.src.4.left, align 8
  %189 = load ptr, ptr @__bucle.src.5.right, align 8
  %190 = getelementptr inbounds nuw i8, ptr %188, i64 8
  %191 = load ptr, ptr %190, align 8, !tbaa !24
  %192 = load i64, ptr %191, align 8, !tbaa !29
  %193 = getelementptr inbounds nuw i8, ptr %189, i64 8
  %194 = load ptr, ptr %193, align 8, !tbaa !24
  %195 = load i64, ptr %194, align 8, !tbaa !29
  %196 = tail call ptr @buchar_dynarray_new(i64 2, i64 16)
  %197 = getelementptr inbounds nuw i8, ptr %196, i64 8
  %198 = load ptr, ptr %197, align 8, !tbaa !24
  store i64 %192, ptr %198, align 8, !tbaa !29
  %199 = getelementptr inbounds nuw i8, ptr %198, i64 8
  store i64 %195, ptr %199, align 8, !tbaa !29
  tail call void @buchar_dynarray_commit(ptr nonnull %196)
  %200 = load ptr, ptr %196, align 8, !tbaa !30
  %201 = load ptr, ptr %188, align 8, !tbaa !30
  %202 = load ptr, ptr %189, align 8, !tbaa !30
  %203 = icmp sgt i64 %192, 0
  br i1 %203, label %204, label %buchar_linalg_outer_c128.exit

204:                                              ; preds = %buchar_linalg_norm_c128.exit
  %205 = icmp sgt i64 %195, 0
  br label %206

206:                                              ; preds = %.loopexit.i, %204
  %207 = phi i64 [ 0, %204 ], [ %213, %.loopexit.i ]
  br i1 %205, label %208, label %.loopexit.i

208:                                              ; preds = %206
  %209 = mul i64 %207, %195
  %210 = getelementptr { double, double }, ptr %200, i64 %209
  %211 = getelementptr inbounds nuw { double, double }, ptr %201, i64 %207
  %212 = getelementptr inbounds nuw i8, ptr %211, i64 8
  br label %215

.loopexit.i:                                      ; preds = %215, %206
  %213 = add nuw nsw i64 %207, 1
  %214 = icmp eq i64 %213, %192
  br i1 %214, label %buchar_linalg_outer_c128.exit, label %206, !llvm.loop !37

215:                                              ; preds = %215, %208
  %216 = phi i64 [ 0, %208 ], [ %231, %215 ]
  %217 = getelementptr { double, double }, ptr %210, i64 %216
  %218 = load double, ptr %211, align 8, !tbaa !32
  %219 = load double, ptr %212, align 8, !tbaa !32
  %220 = getelementptr inbounds nuw { double, double }, ptr %202, i64 %216
  %221 = load double, ptr %220, align 8, !tbaa !32
  %222 = getelementptr inbounds nuw i8, ptr %220, i64 8
  %223 = load double, ptr %222, align 8, !tbaa !32
  %224 = fmul double %218, %221
  %225 = fmul double %219, %223
  %226 = fsub double %224, %225
  %227 = fmul double %218, %223
  %228 = fmul double %219, %221
  %229 = fadd double %228, %227
  store double %226, ptr %217, align 8, !tbaa !32
  %230 = getelementptr inbounds nuw i8, ptr %217, i64 8
  store double %229, ptr %230, align 8, !tbaa !32
  %231 = add nuw nsw i64 %216, 1
  %232 = icmp eq i64 %231, %195
  br i1 %232, label %.loopexit.i, label %215, !llvm.loop !38

buchar_linalg_outer_c128.exit:                    ; preds = %.loopexit.i, %buchar_linalg_norm_c128.exit
  store ptr %196, ptr @__bucle.src.11.outer_value, align 8
  %233 = load ptr, ptr %197, align 8, !tbaa !24
  %234 = load i64, ptr %233, align 8, !tbaa !29
  %235 = icmp sgt i64 %234, 0
  br i1 %235, label %238, label %236

236:                                              ; preds = %238, %buchar_linalg_outer_c128.exit
  %237 = phi i64 [ %234, %buchar_linalg_outer_c128.exit ], [ %240, %238 ]
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 0, i64 noundef %237)
  unreachable

238:                                              ; preds = %buchar_linalg_outer_c128.exit
  %239 = getelementptr inbounds nuw i8, ptr %233, i64 8
  %240 = load i64, ptr %239, align 8, !tbaa !29
  %241 = icmp sgt i64 %240, 0
  br i1 %241, label %buchar_dynarray_addr2.exit, label %236

buchar_dynarray_addr2.exit:                       ; preds = %238
  %242 = load ptr, ptr %196, align 8, !tbaa !30
  %.unpack45 = load double, ptr %242, align 8
  %.elt46 = getelementptr inbounds nuw i8, ptr %242, i64 8
  %.unpack47 = load double, ptr %.elt46, align 8
  %243 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack45) #26
  %244 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack47) #26
  %putchar.i168 = tail call i32 @putchar(i32 105)
  %putchar.i169 = tail call i32 @putchar(i32 10)
  %245 = load ptr, ptr @__bucle.src.11.outer_value, align 8
  %246 = getelementptr inbounds nuw i8, ptr %245, i64 8
  %247 = load ptr, ptr %246, align 8, !tbaa !24
  %248 = load i64, ptr %247, align 8, !tbaa !29
  %249 = icmp sgt i64 %248, 0
  br i1 %249, label %253, label %250

250:                                              ; preds = %253, %buchar_dynarray_addr2.exit
  %251 = phi i64 [ %248, %buchar_dynarray_addr2.exit ], [ %255, %253 ]
  %252 = phi i64 [ 0, %buchar_dynarray_addr2.exit ], [ 1, %253 ]
  tail call fastcc void @buchar_dynarray_oob(i64 noundef %252, i64 noundef %251)
  unreachable

253:                                              ; preds = %buchar_dynarray_addr2.exit
  %254 = getelementptr inbounds nuw i8, ptr %247, i64 8
  %255 = load i64, ptr %254, align 8, !tbaa !29
  %256 = icmp sgt i64 %255, 1
  br i1 %256, label %buchar_dynarray_addr2.exit170, label %250

buchar_dynarray_addr2.exit170:                    ; preds = %253
  %257 = load ptr, ptr %245, align 8, !tbaa !30
  %258 = getelementptr inbounds nuw i8, ptr %245, i64 32
  %259 = load i64, ptr %258, align 8, !tbaa !31
  %260 = getelementptr inbounds i8, ptr %257, i64 %259
  %.unpack50 = load double, ptr %260, align 8
  %.elt51 = getelementptr inbounds nuw i8, ptr %260, i64 8
  %.unpack52 = load double, ptr %.elt51, align 8
  %261 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack50) #26
  %262 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack52) #26
  %putchar.i171 = tail call i32 @putchar(i32 105)
  %putchar.i172 = tail call i32 @putchar(i32 10)
  %263 = tail call ptr @buchar_dynarray_new(i64 2, i64 16)
  %264 = getelementptr inbounds nuw i8, ptr %263, i64 8
  %265 = load ptr, ptr %264, align 8, !tbaa !24
  store i64 2, ptr %265, align 8, !tbaa !29
  %266 = getelementptr inbounds nuw i8, ptr %265, i64 8
  store i64 2, ptr %266, align 8, !tbaa !29
  tail call void @buchar_dynarray_commit(ptr nonnull %263)
  %267 = load ptr, ptr %263, align 8, !tbaa !30
  %268 = getelementptr inbounds nuw i8, ptr %263, i64 32
  store double 1.000000e+00, ptr %267, align 8
  %.repack58 = getelementptr inbounds nuw i8, ptr %267, i64 8
  store double 2.000000e+00, ptr %.repack58, align 8
  %269 = load ptr, ptr %263, align 8, !tbaa !30
  %270 = load i64, ptr %268, align 8, !tbaa !31
  %271 = getelementptr inbounds i8, ptr %269, i64 %270
  store double 3.000000e+00, ptr %271, align 8
  %.repack62 = getelementptr inbounds nuw i8, ptr %271, i64 8
  store double 0.000000e+00, ptr %.repack62, align 8
  %272 = load ptr, ptr %263, align 8, !tbaa !30
  %273 = load i64, ptr %268, align 8, !tbaa !31
  %274 = shl i64 %273, 1
  %275 = getelementptr inbounds i8, ptr %272, i64 %274
  store double 4.000000e+00, ptr %275, align 8
  %.repack66 = getelementptr inbounds nuw i8, ptr %275, i64 8
  store double 0.000000e+00, ptr %.repack66, align 8
  %276 = load ptr, ptr %263, align 8, !tbaa !30
  %277 = load i64, ptr %268, align 8, !tbaa !31
  %278 = mul i64 %277, 3
  %279 = getelementptr inbounds i8, ptr %276, i64 %278
  store double 5.000000e+00, ptr %279, align 8
  %.repack70 = getelementptr inbounds nuw i8, ptr %279, i64 8
  store double -6.000000e+00, ptr %.repack70, align 8
  store ptr %263, ptr @__bucle.src.12.matrix_value, align 8
  %280 = load ptr, ptr %264, align 8, !tbaa !24
  %281 = load i64, ptr %280, align 8, !tbaa !29
  %282 = getelementptr inbounds nuw i8, ptr %280, i64 8
  %283 = load i64, ptr %282, align 8, !tbaa !29
  %284 = tail call ptr @buchar_dynarray_new(i64 2, i64 16)
  %285 = getelementptr inbounds nuw i8, ptr %284, i64 8
  %286 = load ptr, ptr %285, align 8, !tbaa !24
  store i64 %283, ptr %286, align 8, !tbaa !29
  %287 = getelementptr inbounds nuw i8, ptr %286, i64 8
  store i64 %281, ptr %287, align 8, !tbaa !29
  tail call void @buchar_dynarray_commit(ptr nonnull %284)
  %288 = load ptr, ptr %284, align 8, !tbaa !30
  %289 = load ptr, ptr %263, align 8, !tbaa !30
  %290 = icmp sgt i64 %283, 0
  br i1 %290, label %291, label %buchar_linalg_transpose_c128.exit

291:                                              ; preds = %buchar_dynarray_addr2.exit170
  %292 = icmp sgt i64 %281, 0
  %293 = and i64 %281, 1
  %294 = icmp eq i64 %281, 1
  %295 = and i64 %281, 9223372036854775806
  %296 = icmp eq i64 %293, 0
  %297 = icmp ne i64 %293, 0
  %298 = mul i64 %295, %283
  br label %299

299:                                              ; preds = %309, %291
  %300 = phi i64 [ 0, %291 ], [ %310, %309 ]
  %301 = getelementptr { double, double }, ptr %289, i64 %300
  br i1 %292, label %302, label %309

302:                                              ; preds = %299
  %303 = mul i64 %300, %281
  %304 = getelementptr { double, double }, ptr %288, i64 %303
  br i1 %294, label %306, label %.preheader.i174

305:                                              ; preds = %.preheader.i174
  br i1 %296, label %309, label %306

306:                                              ; preds = %305, %302
  tail call void @llvm.assume(i1 %297)
  %307 = getelementptr { double, double }, ptr %304, i64 %295
  %308 = getelementptr { double, double }, ptr %301, i64 %298
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %307, ptr noundef nonnull readonly align 8 dereferenceable(16) %308, i64 16, i1 false), !tbaa.struct !39
  br label %309

309:                                              ; preds = %306, %305, %299
  %310 = add nuw nsw i64 %300, 1
  %311 = icmp eq i64 %310, %283
  br i1 %311, label %buchar_linalg_transpose_c128.exit, label %299, !llvm.loop !40

.preheader.i174:                                  ; preds = %302, %.preheader.i174
  %312 = phi i64 [ %320, %.preheader.i174 ], [ 0, %302 ]
  %313 = getelementptr { double, double }, ptr %304, i64 %312
  %314 = mul i64 %312, %283
  %315 = getelementptr { double, double }, ptr %301, i64 %314
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %313, ptr noundef nonnull readonly align 8 dereferenceable(16) %315, i64 16, i1 false), !tbaa.struct !39
  %316 = or disjoint i64 %312, 1
  %317 = getelementptr { double, double }, ptr %304, i64 %316
  %318 = mul i64 %316, %283
  %319 = getelementptr { double, double }, ptr %301, i64 %318
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %317, ptr noundef nonnull readonly align 8 dereferenceable(16) %319, i64 16, i1 false), !tbaa.struct !39
  %320 = add nuw i64 %312, 2
  %321 = icmp eq i64 %320, %295
  br i1 %321, label %305, label %.preheader.i174, !llvm.loop !41

buchar_linalg_transpose_c128.exit:                ; preds = %309, %buchar_dynarray_addr2.exit170
  store ptr %284, ptr @__bucle.src.10.transposed, align 8
  %322 = load ptr, ptr @__bucle.src.12.matrix_value, align 8
  %323 = getelementptr inbounds nuw i8, ptr %322, i64 8
  %324 = load ptr, ptr %323, align 8, !tbaa !24
  %325 = load i64, ptr %324, align 8, !tbaa !29
  %326 = getelementptr inbounds nuw i8, ptr %324, i64 8
  %327 = load i64, ptr %326, align 8, !tbaa !29
  %328 = tail call ptr @buchar_dynarray_new(i64 2, i64 16)
  %329 = getelementptr inbounds nuw i8, ptr %328, i64 8
  %330 = load ptr, ptr %329, align 8, !tbaa !24
  store i64 %327, ptr %330, align 8, !tbaa !29
  %331 = getelementptr inbounds nuw i8, ptr %330, i64 8
  store i64 %325, ptr %331, align 8, !tbaa !29
  tail call void @buchar_dynarray_commit(ptr nonnull %328)
  %332 = load ptr, ptr %328, align 8, !tbaa !30
  %333 = load ptr, ptr %322, align 8, !tbaa !30
  %334 = icmp sgt i64 %327, 0
  br i1 %334, label %335, label %buchar_linalg_transpose_c128.exit177

335:                                              ; preds = %buchar_linalg_transpose_c128.exit
  %336 = icmp sgt i64 %325, 0
  %337 = and i64 %325, 1
  %338 = icmp eq i64 %325, 1
  %339 = and i64 %325, 9223372036854775806
  %340 = icmp eq i64 %337, 0
  %341 = icmp ne i64 %337, 0
  %342 = mul i64 %339, %327
  br label %343

343:                                              ; preds = %358, %335
  %344 = phi i64 [ 0, %335 ], [ %359, %358 ]
  %345 = getelementptr { double, double }, ptr %333, i64 %344
  br i1 %336, label %346, label %358

346:                                              ; preds = %343
  %347 = mul i64 %344, %325
  %348 = getelementptr { double, double }, ptr %332, i64 %347
  br i1 %338, label %350, label %.preheader.i176

349:                                              ; preds = %.preheader.i176
  br i1 %340, label %358, label %350

350:                                              ; preds = %349, %346
  tail call void @llvm.assume(i1 %341)
  %351 = getelementptr { double, double }, ptr %348, i64 %339
  %352 = getelementptr { double, double }, ptr %345, i64 %342
  %353 = load double, ptr %352, align 8, !tbaa !32
  %354 = getelementptr inbounds nuw i8, ptr %352, i64 8
  %355 = load double, ptr %354, align 8, !tbaa !32
  %356 = fneg double %355
  store double %353, ptr %351, align 8, !tbaa !32
  %357 = getelementptr inbounds nuw i8, ptr %351, i64 8
  store double %356, ptr %357, align 8, !tbaa !32
  br label %358

358:                                              ; preds = %350, %349, %343
  %359 = add nuw nsw i64 %344, 1
  %360 = icmp eq i64 %359, %327
  br i1 %360, label %buchar_linalg_transpose_c128.exit177, label %343, !llvm.loop !40

.preheader.i176:                                  ; preds = %346, %.preheader.i176
  %361 = phi i64 [ %379, %.preheader.i176 ], [ 0, %346 ]
  %362 = getelementptr { double, double }, ptr %348, i64 %361
  %363 = mul i64 %361, %327
  %364 = getelementptr { double, double }, ptr %345, i64 %363
  %365 = load double, ptr %364, align 8, !tbaa !32
  %366 = getelementptr inbounds nuw i8, ptr %364, i64 8
  %367 = load double, ptr %366, align 8, !tbaa !32
  %368 = fneg double %367
  store double %365, ptr %362, align 8, !tbaa !32
  %369 = getelementptr inbounds nuw i8, ptr %362, i64 8
  store double %368, ptr %369, align 8, !tbaa !32
  %370 = or disjoint i64 %361, 1
  %371 = getelementptr { double, double }, ptr %348, i64 %370
  %372 = mul i64 %370, %327
  %373 = getelementptr { double, double }, ptr %345, i64 %372
  %374 = load double, ptr %373, align 8, !tbaa !32
  %375 = getelementptr inbounds nuw i8, ptr %373, i64 8
  %376 = load double, ptr %375, align 8, !tbaa !32
  %377 = fneg double %376
  store double %374, ptr %371, align 8, !tbaa !32
  %378 = getelementptr inbounds nuw i8, ptr %371, i64 8
  store double %377, ptr %378, align 8, !tbaa !32
  %379 = add nuw i64 %361, 2
  %380 = icmp eq i64 %379, %339
  br i1 %380, label %349, label %.preheader.i176, !llvm.loop !41

buchar_linalg_transpose_c128.exit177:             ; preds = %358, %buchar_linalg_transpose_c128.exit
  store ptr %328, ptr @__bucle.src.9.adjointed, align 8
  %381 = load ptr, ptr @__bucle.src.10.transposed, align 8
  %382 = getelementptr inbounds nuw i8, ptr %381, i64 8
  %383 = load ptr, ptr %382, align 8, !tbaa !24
  %384 = load i64, ptr %383, align 8, !tbaa !29
  %385 = icmp sgt i64 %384, 0
  br i1 %385, label %388, label %386

386:                                              ; preds = %388, %buchar_linalg_transpose_c128.exit177
  %387 = phi i64 [ %384, %buchar_linalg_transpose_c128.exit177 ], [ %390, %388 ]
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 0, i64 noundef %387)
  unreachable

388:                                              ; preds = %buchar_linalg_transpose_c128.exit177
  %389 = getelementptr inbounds nuw i8, ptr %383, i64 8
  %390 = load i64, ptr %389, align 8, !tbaa !29
  %391 = icmp sgt i64 %390, 0
  br i1 %391, label %buchar_dynarray_addr2.exit178, label %386

buchar_dynarray_addr2.exit178:                    ; preds = %388
  %392 = load ptr, ptr %381, align 8, !tbaa !30
  %.unpack71 = load double, ptr %392, align 8
  %.elt72 = getelementptr inbounds nuw i8, ptr %392, i64 8
  %.unpack73 = load double, ptr %.elt72, align 8
  %393 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack71) #26
  %394 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack73) #26
  %putchar.i179 = tail call i32 @putchar(i32 105)
  %putchar.i180 = tail call i32 @putchar(i32 10)
  %395 = load ptr, ptr @__bucle.src.10.transposed, align 8
  %396 = getelementptr inbounds nuw i8, ptr %395, i64 8
  %397 = load ptr, ptr %396, align 8, !tbaa !24
  %398 = load i64, ptr %397, align 8, !tbaa !29
  %399 = icmp sgt i64 %398, 0
  br i1 %399, label %403, label %400

400:                                              ; preds = %403, %buchar_dynarray_addr2.exit178
  %401 = phi i64 [ %398, %buchar_dynarray_addr2.exit178 ], [ %405, %403 ]
  %402 = phi i64 [ 0, %buchar_dynarray_addr2.exit178 ], [ 1, %403 ]
  tail call fastcc void @buchar_dynarray_oob(i64 noundef %402, i64 noundef %401)
  unreachable

403:                                              ; preds = %buchar_dynarray_addr2.exit178
  %404 = getelementptr inbounds nuw i8, ptr %397, i64 8
  %405 = load i64, ptr %404, align 8, !tbaa !29
  %406 = icmp sgt i64 %405, 1
  br i1 %406, label %buchar_dynarray_addr2.exit181, label %400

buchar_dynarray_addr2.exit181:                    ; preds = %403
  %407 = load ptr, ptr %395, align 8, !tbaa !30
  %408 = getelementptr inbounds nuw i8, ptr %395, i64 32
  %409 = load i64, ptr %408, align 8, !tbaa !31
  %410 = getelementptr inbounds i8, ptr %407, i64 %409
  %.unpack76 = load double, ptr %410, align 8
  %.elt77 = getelementptr inbounds nuw i8, ptr %410, i64 8
  %.unpack78 = load double, ptr %.elt77, align 8
  %411 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack76) #26
  %412 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack78) #26
  %putchar.i182 = tail call i32 @putchar(i32 105)
  %putchar.i183 = tail call i32 @putchar(i32 10)
  %413 = load ptr, ptr @__bucle.src.9.adjointed, align 8
  %414 = getelementptr inbounds nuw i8, ptr %413, i64 8
  %415 = load ptr, ptr %414, align 8, !tbaa !24
  %416 = load i64, ptr %415, align 8, !tbaa !29
  %417 = icmp sgt i64 %416, 0
  br i1 %417, label %420, label %418

418:                                              ; preds = %420, %buchar_dynarray_addr2.exit181
  %419 = phi i64 [ %416, %buchar_dynarray_addr2.exit181 ], [ %422, %420 ]
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 0, i64 noundef %419)
  unreachable

420:                                              ; preds = %buchar_dynarray_addr2.exit181
  %421 = getelementptr inbounds nuw i8, ptr %415, i64 8
  %422 = load i64, ptr %421, align 8, !tbaa !29
  %423 = icmp sgt i64 %422, 0
  br i1 %423, label %buchar_dynarray_addr2.exit184, label %418

buchar_dynarray_addr2.exit184:                    ; preds = %420
  %424 = load ptr, ptr %413, align 8, !tbaa !30
  %.unpack81 = load double, ptr %424, align 8
  %.elt82 = getelementptr inbounds nuw i8, ptr %424, i64 8
  %.unpack83 = load double, ptr %.elt82, align 8
  %425 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack81) #26
  %426 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack83) #26
  %putchar.i185 = tail call i32 @putchar(i32 105)
  %putchar.i186 = tail call i32 @putchar(i32 10)
  %427 = load ptr, ptr @__bucle.src.9.adjointed, align 8
  %428 = getelementptr inbounds nuw i8, ptr %427, i64 8
  %429 = load ptr, ptr %428, align 8, !tbaa !24
  %430 = load i64, ptr %429, align 8, !tbaa !29
  %431 = icmp sgt i64 %430, 0
  br i1 %431, label %435, label %432

432:                                              ; preds = %435, %buchar_dynarray_addr2.exit184
  %433 = phi i64 [ %430, %buchar_dynarray_addr2.exit184 ], [ %437, %435 ]
  %434 = phi i64 [ 0, %buchar_dynarray_addr2.exit184 ], [ 1, %435 ]
  tail call fastcc void @buchar_dynarray_oob(i64 noundef %434, i64 noundef %433)
  unreachable

435:                                              ; preds = %buchar_dynarray_addr2.exit184
  %436 = getelementptr inbounds nuw i8, ptr %429, i64 8
  %437 = load i64, ptr %436, align 8, !tbaa !29
  %438 = icmp sgt i64 %437, 1
  br i1 %438, label %buchar_dynarray_addr2.exit187, label %432

buchar_dynarray_addr2.exit187:                    ; preds = %435
  %439 = load ptr, ptr %427, align 8, !tbaa !30
  %440 = getelementptr inbounds nuw i8, ptr %427, i64 32
  %441 = load i64, ptr %440, align 8, !tbaa !31
  %442 = getelementptr inbounds i8, ptr %439, i64 %441
  %.unpack86 = load double, ptr %442, align 8
  %.elt87 = getelementptr inbounds nuw i8, ptr %442, i64 8
  %.unpack88 = load double, ptr %.elt87, align 8
  %443 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack86) #26
  %444 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack88) #26
  %putchar.i188 = tail call i32 @putchar(i32 105)
  %putchar.i189 = tail call i32 @putchar(i32 10)
  %445 = tail call ptr @buchar_dynarray_new(i64 2, i64 8)
  %446 = getelementptr inbounds nuw i8, ptr %445, i64 8
  %447 = load ptr, ptr %446, align 8, !tbaa !24
  store i64 2, ptr %447, align 8, !tbaa !29
  %448 = getelementptr inbounds nuw i8, ptr %447, i64 8
  store i64 2, ptr %448, align 8, !tbaa !29
  tail call void @buchar_dynarray_commit(ptr nonnull %445)
  %449 = load ptr, ptr %445, align 8, !tbaa !30
  %450 = getelementptr inbounds nuw i8, ptr %445, i64 32
  store i64 1, ptr %449, align 4
  %451 = load ptr, ptr %445, align 8, !tbaa !30
  %452 = load i64, ptr %450, align 8, !tbaa !31
  %453 = getelementptr inbounds i8, ptr %451, i64 %452
  store i64 2, ptr %453, align 4
  %454 = load ptr, ptr %445, align 8, !tbaa !30
  %455 = load i64, ptr %450, align 8, !tbaa !31
  %456 = shl i64 %455, 1
  %457 = getelementptr inbounds i8, ptr %454, i64 %456
  store i64 3, ptr %457, align 4
  %458 = load ptr, ptr %445, align 8, !tbaa !30
  %459 = load i64, ptr %450, align 8, !tbaa !31
  %460 = mul i64 %459, 3
  %461 = getelementptr inbounds i8, ptr %458, i64 %460
  store i64 4, ptr %461, align 4
  store ptr %445, ptr @__bucle.src.8.integers, align 8
  %462 = load ptr, ptr @__bucle.src.4.left, align 8
  %463 = load ptr, ptr %446, align 8, !tbaa !24
  %464 = getelementptr inbounds nuw i8, ptr %463, i64 8
  %465 = load i64, ptr %464, align 8, !tbaa !29
  %466 = getelementptr inbounds nuw i8, ptr %462, i64 8
  %467 = load ptr, ptr %466, align 8, !tbaa !24
  %468 = load i64, ptr %467, align 8, !tbaa !29
  %.not91 = icmp eq i64 %468, %465
  br i1 %.not91, label %linalg.extent.ok7, label %linalg.extent.err6

linalg.extent.err6:                               ; preds = %buchar_dynarray_addr2.exit187
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.391, ptr nonnull @.str.lit.392, i64 %465, i64 %468)
  unreachable

linalg.extent.ok7:                                ; preds = %buchar_dynarray_addr2.exit187
  %469 = load i64, ptr %463, align 8, !tbaa !29
  %470 = tail call ptr @buchar_dynarray_new(i64 1, i64 16)
  %471 = getelementptr inbounds nuw i8, ptr %470, i64 8
  %472 = load ptr, ptr %471, align 8, !tbaa !24
  store i64 %469, ptr %472, align 8, !tbaa !29
  tail call void @buchar_dynarray_commit(ptr nonnull %470)
  %473 = load ptr, ptr %470, align 8, !tbaa !30
  %474 = load ptr, ptr %445, align 8, !tbaa !30
  %475 = load ptr, ptr %462, align 8, !tbaa !30
  %476 = icmp sgt i64 %469, 0
  br i1 %476, label %477, label %buchar_linalg_matvec_c128.exit

477:                                              ; preds = %linalg.extent.ok7
  %478 = icmp sgt i64 %465, 0
  br label %479

479:                                              ; preds = %.loopexit.i190, %477
  %480 = phi i64 [ 0, %477 ], [ %485, %.loopexit.i190 ]
  br i1 %478, label %481, label %.loopexit.i190

481:                                              ; preds = %479
  %482 = mul i64 %480, %465
  %invariant.gep = getelementptr i64, ptr %474, i64 %482
  br label %487

.loopexit.i190:                                   ; preds = %487, %479
  %483 = phi <2 x double> [ zeroinitializer, %479 ], [ %502, %487 ]
  %484 = getelementptr inbounds nuw { double, double }, ptr %473, i64 %480
  store <2 x double> %483, ptr %484, align 8, !tbaa !32
  %485 = add nuw nsw i64 %480, 1
  %486 = icmp eq i64 %485, %469
  br i1 %486, label %buchar_linalg_matvec_c128.exit, label %479, !llvm.loop !42

487:                                              ; preds = %487, %481
  %488 = phi i64 [ 0, %481 ], [ %503, %487 ]
  %489 = phi <2 x double> [ zeroinitializer, %481 ], [ %502, %487 ]
  %gep = getelementptr i64, ptr %invariant.gep, i64 %488
  %490 = load i64, ptr %gep, align 8, !tbaa !29, !noalias !43
  %491 = sitofp i64 %490 to double
  %492 = getelementptr inbounds nuw { double, double }, ptr %475, i64 %488
  %493 = load <2 x double>, ptr %492, align 8, !tbaa !32
  %494 = insertelement <2 x double> poison, double %491, i64 0
  %495 = shufflevector <2 x double> %494, <2 x double> poison, <2 x i32> zeroinitializer
  %496 = fmul <2 x double> %493, %495
  %497 = fmul <2 x double> %493, zeroinitializer
  %498 = shufflevector <2 x double> %497, <2 x double> poison, <2 x i32> <i32 1, i32 0>
  %499 = fsub <2 x double> %496, %498
  %500 = fadd <2 x double> %498, %496
  %501 = shufflevector <2 x double> %499, <2 x double> %500, <2 x i32> <i32 0, i32 3>
  %502 = fadd <2 x double> %489, %501
  %503 = add nuw nsw i64 %488, 1
  %504 = icmp eq i64 %503, %465
  br i1 %504, label %.loopexit.i190, label %487, !llvm.loop !46

buchar_linalg_matvec_c128.exit:                   ; preds = %.loopexit.i190, %linalg.extent.ok7
  store ptr %470, ptr @__bucle.src.12.mixed_vector, align 8
  %505 = load ptr, ptr @__bucle.src.12.matrix_value, align 8
  %506 = load ptr, ptr @__bucle.src.8.integers, align 8
  %507 = getelementptr inbounds nuw i8, ptr %505, i64 8
  %508 = load ptr, ptr %507, align 8, !tbaa !24
  %509 = getelementptr inbounds nuw i8, ptr %508, i64 8
  %510 = load i64, ptr %509, align 8, !tbaa !29
  %511 = getelementptr inbounds nuw i8, ptr %506, i64 8
  %512 = load ptr, ptr %511, align 8, !tbaa !24
  %513 = load i64, ptr %512, align 8, !tbaa !29
  %.not92 = icmp eq i64 %513, %510
  br i1 %.not92, label %linalg.extent.ok9, label %linalg.extent.err8

linalg.extent.err8:                               ; preds = %buchar_linalg_matvec_c128.exit
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.391, ptr nonnull @.str.lit.392, i64 %510, i64 %513)
  unreachable

linalg.extent.ok9:                                ; preds = %buchar_linalg_matvec_c128.exit
  %514 = load i64, ptr %508, align 8, !tbaa !29
  %515 = getelementptr inbounds nuw i8, ptr %512, i64 8
  %516 = load i64, ptr %515, align 8, !tbaa !29
  %517 = tail call ptr @buchar_dynarray_new(i64 2, i64 16)
  %518 = getelementptr inbounds nuw i8, ptr %517, i64 8
  %519 = load ptr, ptr %518, align 8, !tbaa !24
  store i64 %514, ptr %519, align 8, !tbaa !29
  %520 = getelementptr inbounds nuw i8, ptr %519, i64 8
  store i64 %516, ptr %520, align 8, !tbaa !29
  tail call void @buchar_dynarray_commit(ptr nonnull %517)
  %521 = load ptr, ptr %517, align 8, !tbaa !30
  %522 = load ptr, ptr %505, align 8, !tbaa !30
  %523 = load ptr, ptr %506, align 8, !tbaa !30
  %524 = icmp sgt i64 %514, 0
  br i1 %524, label %525, label %buchar_linalg_matmul_c128.exit

525:                                              ; preds = %linalg.extent.ok9
  %526 = icmp sgt i64 %516, 0
  %527 = icmp sgt i64 %510, 0
  br label %528

528:                                              ; preds = %.loopexit5.i, %525
  %529 = phi i64 [ 0, %525 ], [ %536, %.loopexit5.i ]
  br i1 %526, label %530, label %.loopexit5.i

530:                                              ; preds = %528
  %531 = mul i64 %529, %510
  %532 = mul i64 %529, %516
  %533 = getelementptr { double, double }, ptr %521, i64 %532
  %invariant.gep579 = getelementptr { double, double }, ptr %522, i64 %531
  br label %534

534:                                              ; preds = %.loopexit.i191, %530
  %535 = phi i64 [ 0, %530 ], [ %540, %.loopexit.i191 ]
  br i1 %527, label %.preheader.i192.preheader, label %.loopexit.i191

.preheader.i192.preheader:                        ; preds = %534
  %invariant.gep581 = getelementptr i64, ptr %523, i64 %535
  br label %.preheader.i192

.loopexit5.i:                                     ; preds = %.loopexit.i191, %528
  %536 = add nuw nsw i64 %529, 1
  %537 = icmp eq i64 %536, %514
  br i1 %537, label %buchar_linalg_matmul_c128.exit, label %528, !llvm.loop !47

.loopexit.i191:                                   ; preds = %.preheader.i192, %534
  %538 = phi <2 x double> [ zeroinitializer, %534 ], [ %561, %.preheader.i192 ]
  %539 = getelementptr { double, double }, ptr %533, i64 %535
  store <2 x double> %538, ptr %539, align 8, !tbaa !32
  %540 = add nuw nsw i64 %535, 1
  %541 = icmp eq i64 %540, %516
  br i1 %541, label %.loopexit5.i, label %534, !llvm.loop !48

.preheader.i192:                                  ; preds = %.preheader.i192.preheader, %.preheader.i192
  %542 = phi i64 [ %562, %.preheader.i192 ], [ 0, %.preheader.i192.preheader ]
  %543 = phi <2 x double> [ %561, %.preheader.i192 ], [ zeroinitializer, %.preheader.i192.preheader ]
  %gep580 = getelementptr { double, double }, ptr %invariant.gep579, i64 %542
  %544 = load double, ptr %gep580, align 8, !tbaa !32
  %545 = getelementptr inbounds nuw i8, ptr %gep580, i64 8
  %546 = load double, ptr %545, align 8, !tbaa !32
  %547 = mul i64 %542, %516
  %gep582 = getelementptr i64, ptr %invariant.gep581, i64 %547
  %548 = load i64, ptr %gep582, align 8, !tbaa !29, !noalias !49
  %549 = sitofp i64 %548 to double
  %550 = insertelement <2 x double> <double poison, double 0.000000e+00>, double %549, i64 0
  %551 = insertelement <2 x double> poison, double %544, i64 0
  %552 = shufflevector <2 x double> %551, <2 x double> poison, <2 x i32> zeroinitializer
  %553 = fmul <2 x double> %552, %550
  %554 = insertelement <2 x double> poison, double %546, i64 0
  %555 = shufflevector <2 x double> %554, <2 x double> poison, <2 x i32> zeroinitializer
  %556 = shufflevector <2 x double> %550, <2 x double> poison, <2 x i32> <i32 1, i32 0>
  %557 = fmul <2 x double> %555, %556
  %558 = fsub <2 x double> %553, %557
  %559 = fadd <2 x double> %553, %557
  %560 = shufflevector <2 x double> %558, <2 x double> %559, <2 x i32> <i32 0, i32 3>
  %561 = fadd <2 x double> %543, %560
  %562 = add nuw nsw i64 %542, 1
  %563 = icmp eq i64 %562, %510
  br i1 %563, label %.loopexit.i191, label %.preheader.i192, !llvm.loop !52

buchar_linalg_matmul_c128.exit:                   ; preds = %.loopexit5.i, %linalg.extent.ok9
  store ptr %517, ptr @__bucle.src.12.mixed_matrix, align 8
  %564 = load ptr, ptr @__bucle.src.4.left, align 8
  %565 = load ptr, ptr @__bucle.src.8.integers, align 8
  %566 = getelementptr inbounds nuw i8, ptr %564, i64 8
  %567 = load ptr, ptr %566, align 8, !tbaa !24
  %568 = load i64, ptr %567, align 8, !tbaa !29
  %569 = getelementptr inbounds nuw i8, ptr %565, i64 8
  %570 = load ptr, ptr %569, align 8, !tbaa !24
  %571 = load i64, ptr %570, align 8, !tbaa !29
  %.not93 = icmp eq i64 %571, %568
  br i1 %.not93, label %linalg.extent.ok11, label %linalg.extent.err10

linalg.extent.err10:                              ; preds = %buchar_linalg_matmul_c128.exit
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.391, ptr nonnull @.str.lit.392, i64 %568, i64 %571)
  unreachable

linalg.extent.ok11:                               ; preds = %buchar_linalg_matmul_c128.exit
  %572 = getelementptr inbounds nuw i8, ptr %570, i64 8
  %573 = load i64, ptr %572, align 8, !tbaa !29
  %574 = tail call ptr @buchar_dynarray_new(i64 1, i64 16)
  %575 = getelementptr inbounds nuw i8, ptr %574, i64 8
  %576 = load ptr, ptr %575, align 8, !tbaa !24
  store i64 %573, ptr %576, align 8, !tbaa !29
  tail call void @buchar_dynarray_commit(ptr nonnull %574)
  %577 = load ptr, ptr %574, align 8, !tbaa !30
  %578 = load ptr, ptr %564, align 8, !tbaa !30
  %579 = load ptr, ptr %565, align 8, !tbaa !30
  %580 = icmp sgt i64 %573, 0
  %581 = icmp sgt i64 %568, 0
  br i1 %580, label %.preheader, label %.loopexit5.i193

.preheader:                                       ; preds = %linalg.extent.ok11, %.loopexit.i194
  %582 = phi i64 [ %590, %.loopexit.i194 ], [ 0, %linalg.extent.ok11 ]
  br i1 %581, label %.preheader.i195.preheader, label %.loopexit.i194

.preheader.i195.preheader:                        ; preds = %.preheader
  %invariant.gep585 = getelementptr i64, ptr %579, i64 %582
  br label %.preheader.i195

.loopexit5.i193:                                  ; preds = %.loopexit.i194, %linalg.extent.ok11
  store ptr %574, ptr @__bucle.src.13.vector_matrix, align 8
  %583 = load ptr, ptr @__bucle.src.12.mixed_vector, align 8
  %584 = getelementptr inbounds nuw i8, ptr %583, i64 8
  %585 = load ptr, ptr %584, align 8, !tbaa !24
  %586 = load i64, ptr %585, align 8, !tbaa !29
  %587 = icmp sgt i64 %586, 0
  br i1 %587, label %buchar_dynarray_addr1.exit, label %614

.loopexit.i194:                                   ; preds = %.preheader.i195, %.preheader
  %588 = phi <2 x double> [ zeroinitializer, %.preheader ], [ %611, %.preheader.i195 ]
  %589 = getelementptr { double, double }, ptr %577, i64 %582
  store <2 x double> %588, ptr %589, align 8, !tbaa !32
  %590 = add nuw nsw i64 %582, 1
  %591 = icmp eq i64 %590, %573
  br i1 %591, label %.loopexit5.i193, label %.preheader, !llvm.loop !48

.preheader.i195:                                  ; preds = %.preheader.i195.preheader, %.preheader.i195
  %592 = phi i64 [ %612, %.preheader.i195 ], [ 0, %.preheader.i195.preheader ]
  %593 = phi <2 x double> [ %611, %.preheader.i195 ], [ zeroinitializer, %.preheader.i195.preheader ]
  %gep584 = getelementptr { double, double }, ptr %578, i64 %592
  %594 = load double, ptr %gep584, align 8, !tbaa !32
  %595 = getelementptr inbounds nuw i8, ptr %gep584, i64 8
  %596 = load double, ptr %595, align 8, !tbaa !32
  %597 = mul i64 %592, %573
  %gep586 = getelementptr i64, ptr %invariant.gep585, i64 %597
  %598 = load i64, ptr %gep586, align 8, !tbaa !29, !noalias !53
  %599 = sitofp i64 %598 to double
  %600 = insertelement <2 x double> <double poison, double 0.000000e+00>, double %599, i64 0
  %601 = insertelement <2 x double> poison, double %594, i64 0
  %602 = shufflevector <2 x double> %601, <2 x double> poison, <2 x i32> zeroinitializer
  %603 = fmul <2 x double> %602, %600
  %604 = insertelement <2 x double> poison, double %596, i64 0
  %605 = shufflevector <2 x double> %604, <2 x double> poison, <2 x i32> zeroinitializer
  %606 = shufflevector <2 x double> %600, <2 x double> poison, <2 x i32> <i32 1, i32 0>
  %607 = fmul <2 x double> %605, %606
  %608 = fsub <2 x double> %603, %607
  %609 = fadd <2 x double> %603, %607
  %610 = shufflevector <2 x double> %608, <2 x double> %609, <2 x i32> <i32 0, i32 3>
  %611 = fadd <2 x double> %593, %610
  %612 = add nuw nsw i64 %592, 1
  %613 = icmp eq i64 %612, %568
  br i1 %613, label %.loopexit.i194, label %.preheader.i195, !llvm.loop !52

614:                                              ; preds = %.loopexit5.i193
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 0, i64 noundef %586)
  unreachable

buchar_dynarray_addr1.exit:                       ; preds = %.loopexit5.i193
  %615 = load ptr, ptr %583, align 8, !tbaa !30
  %.unpack94 = load double, ptr %615, align 8
  %.elt95 = getelementptr inbounds nuw i8, ptr %615, i64 8
  %.unpack96 = load double, ptr %.elt95, align 8
  %616 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack94) #26
  %617 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack96) #26
  %putchar.i197 = tail call i32 @putchar(i32 105)
  %putchar.i198 = tail call i32 @putchar(i32 10)
  %618 = load ptr, ptr @__bucle.src.12.mixed_vector, align 8
  %619 = getelementptr inbounds nuw i8, ptr %618, i64 8
  %620 = load ptr, ptr %619, align 8, !tbaa !24
  %621 = load i64, ptr %620, align 8, !tbaa !29
  %622 = icmp sgt i64 %621, 1
  br i1 %622, label %buchar_dynarray_addr1.exit199, label %623

623:                                              ; preds = %buchar_dynarray_addr1.exit
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 1, i64 noundef %621)
  unreachable

buchar_dynarray_addr1.exit199:                    ; preds = %buchar_dynarray_addr1.exit
  %624 = load ptr, ptr %618, align 8, !tbaa !30
  %625 = getelementptr inbounds nuw i8, ptr %618, i64 32
  %626 = load i64, ptr %625, align 8, !tbaa !31
  %627 = getelementptr inbounds i8, ptr %624, i64 %626
  %.unpack99 = load double, ptr %627, align 8
  %.elt100 = getelementptr inbounds nuw i8, ptr %627, i64 8
  %.unpack101 = load double, ptr %.elt100, align 8
  %628 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack99) #26
  %629 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack101) #26
  %putchar.i200 = tail call i32 @putchar(i32 105)
  %putchar.i201 = tail call i32 @putchar(i32 10)
  %630 = load ptr, ptr @__bucle.src.12.mixed_matrix, align 8
  %631 = getelementptr inbounds nuw i8, ptr %630, i64 8
  %632 = load ptr, ptr %631, align 8, !tbaa !24
  %633 = load i64, ptr %632, align 8, !tbaa !29
  %634 = icmp sgt i64 %633, 0
  br i1 %634, label %637, label %635

635:                                              ; preds = %637, %buchar_dynarray_addr1.exit199
  %636 = phi i64 [ %633, %buchar_dynarray_addr1.exit199 ], [ %639, %637 ]
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 0, i64 noundef %636)
  unreachable

637:                                              ; preds = %buchar_dynarray_addr1.exit199
  %638 = getelementptr inbounds nuw i8, ptr %632, i64 8
  %639 = load i64, ptr %638, align 8, !tbaa !29
  %640 = icmp sgt i64 %639, 0
  br i1 %640, label %buchar_dynarray_addr2.exit202, label %635

buchar_dynarray_addr2.exit202:                    ; preds = %637
  %641 = load ptr, ptr %630, align 8, !tbaa !30
  %.unpack104 = load double, ptr %641, align 8
  %.elt105 = getelementptr inbounds nuw i8, ptr %641, i64 8
  %.unpack106 = load double, ptr %.elt105, align 8
  %642 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack104) #26
  %643 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack106) #26
  %putchar.i203 = tail call i32 @putchar(i32 105)
  %putchar.i204 = tail call i32 @putchar(i32 10)
  %644 = load ptr, ptr @__bucle.src.12.mixed_matrix, align 8
  %645 = getelementptr inbounds nuw i8, ptr %644, i64 8
  %646 = load ptr, ptr %645, align 8, !tbaa !24
  %647 = load i64, ptr %646, align 8, !tbaa !29
  %648 = icmp sgt i64 %647, 1
  br i1 %648, label %651, label %649

649:                                              ; preds = %651, %buchar_dynarray_addr2.exit202
  %650 = phi i64 [ %647, %buchar_dynarray_addr2.exit202 ], [ %653, %651 ]
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 1, i64 noundef %650)
  unreachable

651:                                              ; preds = %buchar_dynarray_addr2.exit202
  %652 = getelementptr inbounds nuw i8, ptr %646, i64 8
  %653 = load i64, ptr %652, align 8, !tbaa !29
  %654 = icmp sgt i64 %653, 1
  br i1 %654, label %buchar_dynarray_addr2.exit205, label %649

buchar_dynarray_addr2.exit205:                    ; preds = %651
  %655 = add nuw i64 %653, 1
  %656 = load ptr, ptr %644, align 8, !tbaa !30
  %657 = getelementptr inbounds nuw i8, ptr %644, i64 32
  %658 = load i64, ptr %657, align 8, !tbaa !31
  %659 = mul i64 %658, %655
  %660 = getelementptr inbounds i8, ptr %656, i64 %659
  %.unpack109 = load double, ptr %660, align 8
  %.elt110 = getelementptr inbounds nuw i8, ptr %660, i64 8
  %.unpack111 = load double, ptr %.elt110, align 8
  %661 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack109) #26
  %662 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack111) #26
  %putchar.i206 = tail call i32 @putchar(i32 105)
  %putchar.i207 = tail call i32 @putchar(i32 10)
  %663 = load ptr, ptr @__bucle.src.13.vector_matrix, align 8
  %664 = getelementptr inbounds nuw i8, ptr %663, i64 8
  %665 = load ptr, ptr %664, align 8, !tbaa !24
  %666 = load i64, ptr %665, align 8, !tbaa !29
  %667 = icmp sgt i64 %666, 0
  br i1 %667, label %buchar_dynarray_addr1.exit208, label %668

668:                                              ; preds = %buchar_dynarray_addr2.exit205
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 0, i64 noundef %666)
  unreachable

buchar_dynarray_addr1.exit208:                    ; preds = %buchar_dynarray_addr2.exit205
  %669 = load ptr, ptr %663, align 8, !tbaa !30
  %.unpack114 = load double, ptr %669, align 8
  %.elt115 = getelementptr inbounds nuw i8, ptr %669, i64 8
  %.unpack116 = load double, ptr %.elt115, align 8
  %670 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack114) #26
  %671 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack116) #26
  %putchar.i209 = tail call i32 @putchar(i32 105)
  %putchar.i210 = tail call i32 @putchar(i32 10)
  %672 = load ptr, ptr @__bucle.src.13.vector_matrix, align 8
  %673 = getelementptr inbounds nuw i8, ptr %672, i64 8
  %674 = load ptr, ptr %673, align 8, !tbaa !24
  %675 = load i64, ptr %674, align 8, !tbaa !29
  %676 = icmp sgt i64 %675, 1
  br i1 %676, label %buchar_dynarray_addr1.exit211, label %677

677:                                              ; preds = %buchar_dynarray_addr1.exit208
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 1, i64 noundef %675)
  unreachable

buchar_dynarray_addr1.exit211:                    ; preds = %buchar_dynarray_addr1.exit208
  %678 = load ptr, ptr %672, align 8, !tbaa !30
  %679 = getelementptr inbounds nuw i8, ptr %672, i64 32
  %680 = load i64, ptr %679, align 8, !tbaa !31
  %681 = getelementptr inbounds i8, ptr %678, i64 %680
  %.unpack119 = load double, ptr %681, align 8
  %.elt120 = getelementptr inbounds nuw i8, ptr %681, i64 8
  %.unpack121 = load double, ptr %.elt120, align 8
  %682 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack119) #26
  %683 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack121) #26
  %putchar.i212 = tail call i32 @putchar(i32 105)
  %putchar.i213 = tail call i32 @putchar(i32 10)
  store double 0.000000e+00, ptr @__bucle.src.4.zero, align 8
  store double 0x7FF8000000000000, ptr @__bucle.src.3.nan, align 8
  store double 0x7FF0000000000000, ptr @__bucle.src.8.infinity, align 8
  %684 = tail call ptr @buchar_dynarray_new(i64 1, i64 16)
  %685 = getelementptr inbounds nuw i8, ptr %684, i64 8
  %686 = load ptr, ptr %685, align 8, !tbaa !24
  store i64 2, ptr %686, align 8, !tbaa !29
  tail call void @buchar_dynarray_commit(ptr nonnull %684)
  %687 = load double, ptr @__bucle.src.8.infinity, align 8
  %688 = load ptr, ptr %684, align 8, !tbaa !30
  %689 = getelementptr inbounds nuw i8, ptr %684, i64 32
  store double %687, ptr %688, align 8
  %.repack127 = getelementptr inbounds nuw i8, ptr %688, i64 8
  store double 0.000000e+00, ptr %.repack127, align 8
  %690 = load double, ptr @__bucle.src.3.nan, align 8
  %691 = load ptr, ptr %684, align 8, !tbaa !30
  %692 = load i64, ptr %689, align 8, !tbaa !31
  %693 = getelementptr inbounds i8, ptr %691, i64 %692
  store double %690, ptr %693, align 8
  %.repack132 = getelementptr inbounds nuw i8, ptr %693, i64 8
  store double 0.000000e+00, ptr %.repack132, align 8
  store ptr %684, ptr @__bucle.src.17.infinity_then_nan, align 8
  %694 = tail call ptr @buchar_dynarray_new(i64 1, i64 16)
  %695 = getelementptr inbounds nuw i8, ptr %694, i64 8
  %696 = load ptr, ptr %695, align 8, !tbaa !24
  store i64 2, ptr %696, align 8, !tbaa !29
  tail call void @buchar_dynarray_commit(ptr nonnull %694)
  %697 = load double, ptr @__bucle.src.3.nan, align 8
  %698 = load ptr, ptr %694, align 8, !tbaa !30
  %699 = getelementptr inbounds nuw i8, ptr %694, i64 32
  store double %697, ptr %698, align 8
  %.repack137 = getelementptr inbounds nuw i8, ptr %698, i64 8
  store double 0.000000e+00, ptr %.repack137, align 8
  %700 = load double, ptr @__bucle.src.8.infinity, align 8
  %701 = load ptr, ptr %694, align 8, !tbaa !30
  %702 = load i64, ptr %699, align 8, !tbaa !31
  %703 = getelementptr inbounds i8, ptr %701, i64 %702
  store double %700, ptr %703, align 8
  %.repack142 = getelementptr inbounds nuw i8, ptr %703, i64 8
  store double 0.000000e+00, ptr %.repack142, align 8
  store ptr %694, ptr @__bucle.src.17.nan_then_infinity, align 8
  %704 = tail call ptr @buchar_dynarray_new(i64 1, i64 16)
  %705 = getelementptr inbounds nuw i8, ptr %704, i64 8
  %706 = load ptr, ptr %705, align 8, !tbaa !24
  store i64 2, ptr %706, align 8, !tbaa !29
  tail call void @buchar_dynarray_commit(ptr nonnull %704)
  %707 = load double, ptr @__bucle.src.8.infinity, align 8
  %708 = load ptr, ptr %704, align 8, !tbaa !30
  %709 = getelementptr inbounds nuw i8, ptr %704, i64 32
  store double %707, ptr %708, align 8
  %.repack147 = getelementptr inbounds nuw i8, ptr %708, i64 8
  store double 0.000000e+00, ptr %.repack147, align 8
  %710 = load ptr, ptr %704, align 8, !tbaa !30
  %711 = load i64, ptr %709, align 8, !tbaa !31
  %712 = getelementptr inbounds i8, ptr %710, i64 %711
  store double 1.000000e+00, ptr %712, align 8
  %.repack152 = getelementptr inbounds nuw i8, ptr %712, i64 8
  store double 0.000000e+00, ptr %.repack152, align 8
  store ptr %704, ptr @__bucle.src.12.one_infinity, align 8
  %713 = load ptr, ptr @__bucle.src.17.infinity_then_nan, align 8
  %714 = getelementptr inbounds nuw i8, ptr %713, i64 8
  %715 = load ptr, ptr %714, align 8, !tbaa !24
  %716 = load i64, ptr %715, align 8, !tbaa !29
  %717 = load ptr, ptr %713, align 8, !tbaa !30
  %718 = icmp sgt i64 %716, 0
  br i1 %718, label %.preheader.i214, label %buchar_linalg_norm_c128.exit226

.preheader.i214:                                  ; preds = %buchar_dynarray_addr1.exit211
  %719 = load double, ptr %717, align 8, !tbaa !32
  %720 = tail call double @llvm.fabs.f64(double %719)
  %721 = fcmp uno double %719, 0.000000e+00
  br i1 %721, label %buchar_linalg_norm_c128.exit226, label %.lr.ph.i215

.lr.ph.i215:                                      ; preds = %.preheader.i214, %.backedge.i219
  %722 = phi double [ %776, %.backedge.i219 ], [ %720, %.preheader.i214 ]
  %.pn.i216 = phi ptr [ %774, %.backedge.i219 ], [ %717, %.preheader.i214 ]
  %723 = phi double [ %775, %.backedge.i219 ], [ %719, %.preheader.i214 ]
  %724 = phi double [ %.be13.i225, %.backedge.i219 ], [ 0.000000e+00, %.preheader.i214 ]
  %725 = phi i32 [ %.be12.i224, %.backedge.i219 ], [ 0, %.preheader.i214 ]
  %726 = phi i32 [ %.be11.i223, %.backedge.i219 ], [ 0, %.preheader.i214 ]
  %727 = phi i64 [ %.be10.i222, %.backedge.i219 ], [ 0, %.preheader.i214 ]
  %728 = phi double [ %.be9.i221, %.backedge.i219 ], [ 1.000000e+00, %.preheader.i214 ]
  %729 = phi double [ %.be.i220, %.backedge.i219 ], [ 0.000000e+00, %.preheader.i214 ]
  %.in.i217 = getelementptr inbounds nuw i8, ptr %.pn.i216, i64 8
  %730 = load double, ptr %.in.i217, align 8, !tbaa !32
  %731 = fcmp une double %722, 0x7FF0000000000000
  br i1 %731, label %732, label %745

732:                                              ; preds = %.lr.ph.i215
  %733 = fcmp oeq double %723, 0.000000e+00
  br i1 %733, label %745, label %734

734:                                              ; preds = %732
  %735 = fcmp olt double %729, %722
  br i1 %735, label %736, label %741

736:                                              ; preds = %734
  %737 = fdiv double %729, %722
  %738 = fmul double %728, %737
  %739 = fmul double %737, %738
  %740 = fadd double %739, 1.000000e+00
  br label %745

741:                                              ; preds = %734
  %742 = fdiv double %722, %729
  %743 = fmul double %742, %742
  %744 = fadd double %728, %743
  br label %745

745:                                              ; preds = %741, %736, %732, %.lr.ph.i215
  %746 = phi double [ %724, %736 ], [ %724, %741 ], [ 0x7FF0000000000000, %.lr.ph.i215 ], [ %724, %732 ]
  %747 = phi i32 [ 1, %736 ], [ 1, %741 ], [ %725, %.lr.ph.i215 ], [ %725, %732 ]
  %748 = phi i32 [ %726, %736 ], [ %726, %741 ], [ 1, %.lr.ph.i215 ], [ %726, %732 ]
  %749 = phi double [ %740, %736 ], [ %744, %741 ], [ %728, %.lr.ph.i215 ], [ %728, %732 ]
  %750 = phi double [ %722, %736 ], [ %729, %741 ], [ %729, %.lr.ph.i215 ], [ %729, %732 ]
  %751 = tail call double @llvm.fabs.f64(double %730)
  %752 = fcmp uno double %730, 0.000000e+00
  br i1 %752, label %buchar_linalg_norm_c128.exit226, label %753

753:                                              ; preds = %745
  %754 = fcmp une double %751, 0x7FF0000000000000
  br i1 %754, label %755, label %.thread.i218

755:                                              ; preds = %753
  %756 = fcmp oeq double %730, 0.000000e+00
  br i1 %756, label %768, label %757

757:                                              ; preds = %755
  %758 = fcmp olt double %750, %751
  br i1 %758, label %763, label %759

759:                                              ; preds = %757
  %760 = fdiv double %751, %750
  %761 = fmul double %760, %760
  %762 = fadd double %749, %761
  br label %768

763:                                              ; preds = %757
  %764 = fdiv double %750, %751
  %765 = fmul double %749, %764
  %766 = fmul double %764, %765
  %767 = fadd double %766, 1.000000e+00
  br label %768

768:                                              ; preds = %763, %759, %755
  %769 = phi i32 [ 1, %763 ], [ 1, %759 ], [ %747, %755 ]
  %770 = phi double [ %767, %763 ], [ %762, %759 ], [ %749, %755 ]
  %771 = phi double [ %751, %763 ], [ %750, %759 ], [ %750, %755 ]
  %772 = add nuw nsw i64 %727, 1
  %773 = icmp eq i64 %772, %716
  br i1 %773, label %780, label %.backedge.i219

.backedge.i219:                                   ; preds = %.thread.i218, %768
  %.be.i220 = phi double [ %771, %768 ], [ %750, %.thread.i218 ]
  %.be9.i221 = phi double [ %770, %768 ], [ %749, %.thread.i218 ]
  %.be10.i222 = phi i64 [ %772, %768 ], [ %778, %.thread.i218 ]
  %.be11.i223 = phi i32 [ %748, %768 ], [ 1, %.thread.i218 ]
  %.be12.i224 = phi i32 [ %769, %768 ], [ %747, %.thread.i218 ]
  %.be13.i225 = phi double [ %746, %768 ], [ 0x7FF0000000000000, %.thread.i218 ]
  %774 = getelementptr inbounds { double, double }, ptr %717, i64 %.be10.i222
  %775 = load double, ptr %774, align 8, !tbaa !32
  %776 = tail call double @llvm.fabs.f64(double %775)
  %777 = fcmp uno double %775, 0.000000e+00
  br i1 %777, label %buchar_linalg_norm_c128.exit226, label %.lr.ph.i215, !llvm.loop !36

.thread.i218:                                     ; preds = %753
  %778 = add nuw nsw i64 %727, 1
  %779 = icmp eq i64 %778, %716
  br i1 %779, label %buchar_linalg_norm_c128.exit226, label %.backedge.i219

780:                                              ; preds = %768
  %781 = icmp eq i32 %748, 0
  br i1 %781, label %782, label %buchar_linalg_norm_c128.exit226

782:                                              ; preds = %780
  %783 = tail call double @llvm.sqrt.f64(double %770)
  %784 = fmul double %771, %783
  %785 = icmp eq i32 %769, 0
  %786 = select i1 %785, double 0.000000e+00, double %784
  br label %buchar_linalg_norm_c128.exit226

buchar_linalg_norm_c128.exit226:                  ; preds = %745, %.backedge.i219, %.thread.i218, %buchar_dynarray_addr1.exit211, %.preheader.i214, %780, %782
  %787 = phi double [ 0.000000e+00, %buchar_dynarray_addr1.exit211 ], [ %746, %780 ], [ %786, %782 ], [ %720, %.preheader.i214 ], [ 0x7FF0000000000000, %.thread.i218 ], [ %751, %745 ], [ %776, %.backedge.i219 ]
  %788 = fcmp olt double %787, 1.000000e+00
  %789 = select i1 %788, ptr @.str.3, ptr @.str.4
  %790 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.122, ptr noundef nonnull %789) #26
  %putchar.i227 = tail call i32 @putchar(i32 10)
  %791 = load ptr, ptr @__bucle.src.17.infinity_then_nan, align 8
  %792 = getelementptr inbounds nuw i8, ptr %791, i64 8
  %793 = load ptr, ptr %792, align 8, !tbaa !24
  %794 = load i64, ptr %793, align 8, !tbaa !29
  %795 = load ptr, ptr %791, align 8, !tbaa !30
  %796 = icmp sgt i64 %794, 0
  br i1 %796, label %.preheader.i228, label %buchar_linalg_norm_c128.exit240

.preheader.i228:                                  ; preds = %buchar_linalg_norm_c128.exit226
  %797 = load double, ptr %795, align 8, !tbaa !32
  %798 = tail call double @llvm.fabs.f64(double %797)
  %799 = fcmp uno double %797, 0.000000e+00
  br i1 %799, label %buchar_linalg_norm_c128.exit240, label %.lr.ph.i229

.lr.ph.i229:                                      ; preds = %.preheader.i228, %.backedge.i233
  %800 = phi double [ %854, %.backedge.i233 ], [ %798, %.preheader.i228 ]
  %.pn.i230 = phi ptr [ %852, %.backedge.i233 ], [ %795, %.preheader.i228 ]
  %801 = phi double [ %853, %.backedge.i233 ], [ %797, %.preheader.i228 ]
  %802 = phi double [ %.be13.i239, %.backedge.i233 ], [ 0.000000e+00, %.preheader.i228 ]
  %803 = phi i32 [ %.be12.i238, %.backedge.i233 ], [ 0, %.preheader.i228 ]
  %804 = phi i32 [ %.be11.i237, %.backedge.i233 ], [ 0, %.preheader.i228 ]
  %805 = phi i64 [ %.be10.i236, %.backedge.i233 ], [ 0, %.preheader.i228 ]
  %806 = phi double [ %.be9.i235, %.backedge.i233 ], [ 1.000000e+00, %.preheader.i228 ]
  %807 = phi double [ %.be.i234, %.backedge.i233 ], [ 0.000000e+00, %.preheader.i228 ]
  %.in.i231 = getelementptr inbounds nuw i8, ptr %.pn.i230, i64 8
  %808 = load double, ptr %.in.i231, align 8, !tbaa !32
  %809 = fcmp une double %800, 0x7FF0000000000000
  br i1 %809, label %810, label %823

810:                                              ; preds = %.lr.ph.i229
  %811 = fcmp oeq double %801, 0.000000e+00
  br i1 %811, label %823, label %812

812:                                              ; preds = %810
  %813 = fcmp olt double %807, %800
  br i1 %813, label %814, label %819

814:                                              ; preds = %812
  %815 = fdiv double %807, %800
  %816 = fmul double %806, %815
  %817 = fmul double %815, %816
  %818 = fadd double %817, 1.000000e+00
  br label %823

819:                                              ; preds = %812
  %820 = fdiv double %800, %807
  %821 = fmul double %820, %820
  %822 = fadd double %806, %821
  br label %823

823:                                              ; preds = %819, %814, %810, %.lr.ph.i229
  %824 = phi double [ %802, %814 ], [ %802, %819 ], [ 0x7FF0000000000000, %.lr.ph.i229 ], [ %802, %810 ]
  %825 = phi i32 [ 1, %814 ], [ 1, %819 ], [ %803, %.lr.ph.i229 ], [ %803, %810 ]
  %826 = phi i32 [ %804, %814 ], [ %804, %819 ], [ 1, %.lr.ph.i229 ], [ %804, %810 ]
  %827 = phi double [ %818, %814 ], [ %822, %819 ], [ %806, %.lr.ph.i229 ], [ %806, %810 ]
  %828 = phi double [ %800, %814 ], [ %807, %819 ], [ %807, %.lr.ph.i229 ], [ %807, %810 ]
  %829 = tail call double @llvm.fabs.f64(double %808)
  %830 = fcmp uno double %808, 0.000000e+00
  br i1 %830, label %buchar_linalg_norm_c128.exit240, label %831

831:                                              ; preds = %823
  %832 = fcmp une double %829, 0x7FF0000000000000
  br i1 %832, label %833, label %.thread.i232

833:                                              ; preds = %831
  %834 = fcmp oeq double %808, 0.000000e+00
  br i1 %834, label %846, label %835

835:                                              ; preds = %833
  %836 = fcmp olt double %828, %829
  br i1 %836, label %841, label %837

837:                                              ; preds = %835
  %838 = fdiv double %829, %828
  %839 = fmul double %838, %838
  %840 = fadd double %827, %839
  br label %846

841:                                              ; preds = %835
  %842 = fdiv double %828, %829
  %843 = fmul double %827, %842
  %844 = fmul double %842, %843
  %845 = fadd double %844, 1.000000e+00
  br label %846

846:                                              ; preds = %841, %837, %833
  %847 = phi i32 [ 1, %841 ], [ 1, %837 ], [ %825, %833 ]
  %848 = phi double [ %845, %841 ], [ %840, %837 ], [ %827, %833 ]
  %849 = phi double [ %829, %841 ], [ %828, %837 ], [ %828, %833 ]
  %850 = add nuw nsw i64 %805, 1
  %851 = icmp eq i64 %850, %794
  br i1 %851, label %858, label %.backedge.i233

.backedge.i233:                                   ; preds = %.thread.i232, %846
  %.be.i234 = phi double [ %849, %846 ], [ %828, %.thread.i232 ]
  %.be9.i235 = phi double [ %848, %846 ], [ %827, %.thread.i232 ]
  %.be10.i236 = phi i64 [ %850, %846 ], [ %856, %.thread.i232 ]
  %.be11.i237 = phi i32 [ %826, %846 ], [ 1, %.thread.i232 ]
  %.be12.i238 = phi i32 [ %847, %846 ], [ %825, %.thread.i232 ]
  %.be13.i239 = phi double [ %824, %846 ], [ 0x7FF0000000000000, %.thread.i232 ]
  %852 = getelementptr inbounds { double, double }, ptr %795, i64 %.be10.i236
  %853 = load double, ptr %852, align 8, !tbaa !32
  %854 = tail call double @llvm.fabs.f64(double %853)
  %855 = fcmp uno double %853, 0.000000e+00
  br i1 %855, label %buchar_linalg_norm_c128.exit240, label %.lr.ph.i229, !llvm.loop !36

.thread.i232:                                     ; preds = %831
  %856 = add nuw nsw i64 %805, 1
  %857 = icmp eq i64 %856, %794
  br i1 %857, label %buchar_linalg_norm_c128.exit240, label %.backedge.i233

858:                                              ; preds = %846
  %859 = icmp eq i32 %826, 0
  br i1 %859, label %860, label %buchar_linalg_norm_c128.exit240

860:                                              ; preds = %858
  %861 = tail call double @llvm.sqrt.f64(double %848)
  %862 = fmul double %849, %861
  %863 = icmp eq i32 %847, 0
  %864 = select i1 %863, double 0.000000e+00, double %862
  br label %buchar_linalg_norm_c128.exit240

buchar_linalg_norm_c128.exit240:                  ; preds = %823, %.backedge.i233, %.thread.i232, %buchar_linalg_norm_c128.exit226, %.preheader.i228, %858, %860
  %865 = phi double [ 0.000000e+00, %buchar_linalg_norm_c128.exit226 ], [ %824, %858 ], [ %864, %860 ], [ %798, %.preheader.i228 ], [ 0x7FF0000000000000, %.thread.i232 ], [ %829, %823 ], [ %854, %.backedge.i233 ]
  %866 = fcmp oge double %865, 1.000000e+00
  %867 = select i1 %866, ptr @.str.3, ptr @.str.4
  %868 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.122, ptr noundef nonnull %867) #26
  %putchar.i241 = tail call i32 @putchar(i32 10)
  %869 = load ptr, ptr @__bucle.src.17.nan_then_infinity, align 8
  %870 = getelementptr inbounds nuw i8, ptr %869, i64 8
  %871 = load ptr, ptr %870, align 8, !tbaa !24
  %872 = load i64, ptr %871, align 8, !tbaa !29
  %873 = load ptr, ptr %869, align 8, !tbaa !30
  %874 = icmp sgt i64 %872, 0
  br i1 %874, label %.preheader.i242, label %buchar_linalg_norm_c128.exit254

.preheader.i242:                                  ; preds = %buchar_linalg_norm_c128.exit240
  %875 = load double, ptr %873, align 8, !tbaa !32
  %876 = tail call double @llvm.fabs.f64(double %875)
  %877 = fcmp uno double %875, 0.000000e+00
  br i1 %877, label %buchar_linalg_norm_c128.exit254, label %.lr.ph.i243

.lr.ph.i243:                                      ; preds = %.preheader.i242, %.backedge.i247
  %878 = phi double [ %932, %.backedge.i247 ], [ %876, %.preheader.i242 ]
  %.pn.i244 = phi ptr [ %930, %.backedge.i247 ], [ %873, %.preheader.i242 ]
  %879 = phi double [ %931, %.backedge.i247 ], [ %875, %.preheader.i242 ]
  %880 = phi double [ %.be13.i253, %.backedge.i247 ], [ 0.000000e+00, %.preheader.i242 ]
  %881 = phi i32 [ %.be12.i252, %.backedge.i247 ], [ 0, %.preheader.i242 ]
  %882 = phi i32 [ %.be11.i251, %.backedge.i247 ], [ 0, %.preheader.i242 ]
  %883 = phi i64 [ %.be10.i250, %.backedge.i247 ], [ 0, %.preheader.i242 ]
  %884 = phi double [ %.be9.i249, %.backedge.i247 ], [ 1.000000e+00, %.preheader.i242 ]
  %885 = phi double [ %.be.i248, %.backedge.i247 ], [ 0.000000e+00, %.preheader.i242 ]
  %.in.i245 = getelementptr inbounds nuw i8, ptr %.pn.i244, i64 8
  %886 = load double, ptr %.in.i245, align 8, !tbaa !32
  %887 = fcmp une double %878, 0x7FF0000000000000
  br i1 %887, label %888, label %901

888:                                              ; preds = %.lr.ph.i243
  %889 = fcmp oeq double %879, 0.000000e+00
  br i1 %889, label %901, label %890

890:                                              ; preds = %888
  %891 = fcmp olt double %885, %878
  br i1 %891, label %892, label %897

892:                                              ; preds = %890
  %893 = fdiv double %885, %878
  %894 = fmul double %884, %893
  %895 = fmul double %893, %894
  %896 = fadd double %895, 1.000000e+00
  br label %901

897:                                              ; preds = %890
  %898 = fdiv double %878, %885
  %899 = fmul double %898, %898
  %900 = fadd double %884, %899
  br label %901

901:                                              ; preds = %897, %892, %888, %.lr.ph.i243
  %902 = phi double [ %880, %892 ], [ %880, %897 ], [ 0x7FF0000000000000, %.lr.ph.i243 ], [ %880, %888 ]
  %903 = phi i32 [ 1, %892 ], [ 1, %897 ], [ %881, %.lr.ph.i243 ], [ %881, %888 ]
  %904 = phi i32 [ %882, %892 ], [ %882, %897 ], [ 1, %.lr.ph.i243 ], [ %882, %888 ]
  %905 = phi double [ %896, %892 ], [ %900, %897 ], [ %884, %.lr.ph.i243 ], [ %884, %888 ]
  %906 = phi double [ %878, %892 ], [ %885, %897 ], [ %885, %.lr.ph.i243 ], [ %885, %888 ]
  %907 = tail call double @llvm.fabs.f64(double %886)
  %908 = fcmp uno double %886, 0.000000e+00
  br i1 %908, label %buchar_linalg_norm_c128.exit254, label %909

909:                                              ; preds = %901
  %910 = fcmp une double %907, 0x7FF0000000000000
  br i1 %910, label %911, label %.thread.i246

911:                                              ; preds = %909
  %912 = fcmp oeq double %886, 0.000000e+00
  br i1 %912, label %924, label %913

913:                                              ; preds = %911
  %914 = fcmp olt double %906, %907
  br i1 %914, label %919, label %915

915:                                              ; preds = %913
  %916 = fdiv double %907, %906
  %917 = fmul double %916, %916
  %918 = fadd double %905, %917
  br label %924

919:                                              ; preds = %913
  %920 = fdiv double %906, %907
  %921 = fmul double %905, %920
  %922 = fmul double %920, %921
  %923 = fadd double %922, 1.000000e+00
  br label %924

924:                                              ; preds = %919, %915, %911
  %925 = phi i32 [ 1, %919 ], [ 1, %915 ], [ %903, %911 ]
  %926 = phi double [ %923, %919 ], [ %918, %915 ], [ %905, %911 ]
  %927 = phi double [ %907, %919 ], [ %906, %915 ], [ %906, %911 ]
  %928 = add nuw nsw i64 %883, 1
  %929 = icmp eq i64 %928, %872
  br i1 %929, label %936, label %.backedge.i247

.backedge.i247:                                   ; preds = %.thread.i246, %924
  %.be.i248 = phi double [ %927, %924 ], [ %906, %.thread.i246 ]
  %.be9.i249 = phi double [ %926, %924 ], [ %905, %.thread.i246 ]
  %.be10.i250 = phi i64 [ %928, %924 ], [ %934, %.thread.i246 ]
  %.be11.i251 = phi i32 [ %904, %924 ], [ 1, %.thread.i246 ]
  %.be12.i252 = phi i32 [ %925, %924 ], [ %903, %.thread.i246 ]
  %.be13.i253 = phi double [ %902, %924 ], [ 0x7FF0000000000000, %.thread.i246 ]
  %930 = getelementptr inbounds { double, double }, ptr %873, i64 %.be10.i250
  %931 = load double, ptr %930, align 8, !tbaa !32
  %932 = tail call double @llvm.fabs.f64(double %931)
  %933 = fcmp uno double %931, 0.000000e+00
  br i1 %933, label %buchar_linalg_norm_c128.exit254, label %.lr.ph.i243, !llvm.loop !36

.thread.i246:                                     ; preds = %909
  %934 = add nuw nsw i64 %883, 1
  %935 = icmp eq i64 %934, %872
  br i1 %935, label %buchar_linalg_norm_c128.exit254, label %.backedge.i247

936:                                              ; preds = %924
  %937 = icmp eq i32 %904, 0
  br i1 %937, label %938, label %buchar_linalg_norm_c128.exit254

938:                                              ; preds = %936
  %939 = tail call double @llvm.sqrt.f64(double %926)
  %940 = fmul double %927, %939
  %941 = icmp eq i32 %925, 0
  %942 = select i1 %941, double 0.000000e+00, double %940
  br label %buchar_linalg_norm_c128.exit254

buchar_linalg_norm_c128.exit254:                  ; preds = %901, %.backedge.i247, %.thread.i246, %buchar_linalg_norm_c128.exit240, %.preheader.i242, %936, %938
  %943 = phi double [ 0.000000e+00, %buchar_linalg_norm_c128.exit240 ], [ %902, %936 ], [ %942, %938 ], [ %876, %.preheader.i242 ], [ 0x7FF0000000000000, %.thread.i246 ], [ %907, %901 ], [ %932, %.backedge.i247 ]
  %944 = fcmp olt double %943, 1.000000e+00
  %945 = select i1 %944, ptr @.str.3, ptr @.str.4
  %946 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.122, ptr noundef nonnull %945) #26
  %putchar.i255 = tail call i32 @putchar(i32 10)
  %947 = load ptr, ptr @__bucle.src.17.nan_then_infinity, align 8
  %948 = getelementptr inbounds nuw i8, ptr %947, i64 8
  %949 = load ptr, ptr %948, align 8, !tbaa !24
  %950 = load i64, ptr %949, align 8, !tbaa !29
  %951 = load ptr, ptr %947, align 8, !tbaa !30
  %952 = icmp sgt i64 %950, 0
  br i1 %952, label %.preheader.i256, label %buchar_linalg_norm_c128.exit268

.preheader.i256:                                  ; preds = %buchar_linalg_norm_c128.exit254
  %953 = load double, ptr %951, align 8, !tbaa !32
  %954 = tail call double @llvm.fabs.f64(double %953)
  %955 = fcmp uno double %953, 0.000000e+00
  br i1 %955, label %buchar_linalg_norm_c128.exit268, label %.lr.ph.i257

.lr.ph.i257:                                      ; preds = %.preheader.i256, %.backedge.i261
  %956 = phi double [ %1010, %.backedge.i261 ], [ %954, %.preheader.i256 ]
  %.pn.i258 = phi ptr [ %1008, %.backedge.i261 ], [ %951, %.preheader.i256 ]
  %957 = phi double [ %1009, %.backedge.i261 ], [ %953, %.preheader.i256 ]
  %958 = phi double [ %.be13.i267, %.backedge.i261 ], [ 0.000000e+00, %.preheader.i256 ]
  %959 = phi i32 [ %.be12.i266, %.backedge.i261 ], [ 0, %.preheader.i256 ]
  %960 = phi i32 [ %.be11.i265, %.backedge.i261 ], [ 0, %.preheader.i256 ]
  %961 = phi i64 [ %.be10.i264, %.backedge.i261 ], [ 0, %.preheader.i256 ]
  %962 = phi double [ %.be9.i263, %.backedge.i261 ], [ 1.000000e+00, %.preheader.i256 ]
  %963 = phi double [ %.be.i262, %.backedge.i261 ], [ 0.000000e+00, %.preheader.i256 ]
  %.in.i259 = getelementptr inbounds nuw i8, ptr %.pn.i258, i64 8
  %964 = load double, ptr %.in.i259, align 8, !tbaa !32
  %965 = fcmp une double %956, 0x7FF0000000000000
  br i1 %965, label %966, label %979

966:                                              ; preds = %.lr.ph.i257
  %967 = fcmp oeq double %957, 0.000000e+00
  br i1 %967, label %979, label %968

968:                                              ; preds = %966
  %969 = fcmp olt double %963, %956
  br i1 %969, label %970, label %975

970:                                              ; preds = %968
  %971 = fdiv double %963, %956
  %972 = fmul double %962, %971
  %973 = fmul double %971, %972
  %974 = fadd double %973, 1.000000e+00
  br label %979

975:                                              ; preds = %968
  %976 = fdiv double %956, %963
  %977 = fmul double %976, %976
  %978 = fadd double %962, %977
  br label %979

979:                                              ; preds = %975, %970, %966, %.lr.ph.i257
  %980 = phi double [ %958, %970 ], [ %958, %975 ], [ 0x7FF0000000000000, %.lr.ph.i257 ], [ %958, %966 ]
  %981 = phi i32 [ 1, %970 ], [ 1, %975 ], [ %959, %.lr.ph.i257 ], [ %959, %966 ]
  %982 = phi i32 [ %960, %970 ], [ %960, %975 ], [ 1, %.lr.ph.i257 ], [ %960, %966 ]
  %983 = phi double [ %974, %970 ], [ %978, %975 ], [ %962, %.lr.ph.i257 ], [ %962, %966 ]
  %984 = phi double [ %956, %970 ], [ %963, %975 ], [ %963, %.lr.ph.i257 ], [ %963, %966 ]
  %985 = tail call double @llvm.fabs.f64(double %964)
  %986 = fcmp uno double %964, 0.000000e+00
  br i1 %986, label %buchar_linalg_norm_c128.exit268, label %987

987:                                              ; preds = %979
  %988 = fcmp une double %985, 0x7FF0000000000000
  br i1 %988, label %989, label %.thread.i260

989:                                              ; preds = %987
  %990 = fcmp oeq double %964, 0.000000e+00
  br i1 %990, label %1002, label %991

991:                                              ; preds = %989
  %992 = fcmp olt double %984, %985
  br i1 %992, label %997, label %993

993:                                              ; preds = %991
  %994 = fdiv double %985, %984
  %995 = fmul double %994, %994
  %996 = fadd double %983, %995
  br label %1002

997:                                              ; preds = %991
  %998 = fdiv double %984, %985
  %999 = fmul double %983, %998
  %1000 = fmul double %998, %999
  %1001 = fadd double %1000, 1.000000e+00
  br label %1002

1002:                                             ; preds = %997, %993, %989
  %1003 = phi i32 [ 1, %997 ], [ 1, %993 ], [ %981, %989 ]
  %1004 = phi double [ %1001, %997 ], [ %996, %993 ], [ %983, %989 ]
  %1005 = phi double [ %985, %997 ], [ %984, %993 ], [ %984, %989 ]
  %1006 = add nuw nsw i64 %961, 1
  %1007 = icmp eq i64 %1006, %950
  br i1 %1007, label %1014, label %.backedge.i261

.backedge.i261:                                   ; preds = %.thread.i260, %1002
  %.be.i262 = phi double [ %1005, %1002 ], [ %984, %.thread.i260 ]
  %.be9.i263 = phi double [ %1004, %1002 ], [ %983, %.thread.i260 ]
  %.be10.i264 = phi i64 [ %1006, %1002 ], [ %1012, %.thread.i260 ]
  %.be11.i265 = phi i32 [ %982, %1002 ], [ 1, %.thread.i260 ]
  %.be12.i266 = phi i32 [ %1003, %1002 ], [ %981, %.thread.i260 ]
  %.be13.i267 = phi double [ %980, %1002 ], [ 0x7FF0000000000000, %.thread.i260 ]
  %1008 = getelementptr inbounds { double, double }, ptr %951, i64 %.be10.i264
  %1009 = load double, ptr %1008, align 8, !tbaa !32
  %1010 = tail call double @llvm.fabs.f64(double %1009)
  %1011 = fcmp uno double %1009, 0.000000e+00
  br i1 %1011, label %buchar_linalg_norm_c128.exit268, label %.lr.ph.i257, !llvm.loop !36

.thread.i260:                                     ; preds = %987
  %1012 = add nuw nsw i64 %961, 1
  %1013 = icmp eq i64 %1012, %950
  br i1 %1013, label %buchar_linalg_norm_c128.exit268, label %.backedge.i261

1014:                                             ; preds = %1002
  %1015 = icmp eq i32 %982, 0
  br i1 %1015, label %1016, label %buchar_linalg_norm_c128.exit268

1016:                                             ; preds = %1014
  %1017 = tail call double @llvm.sqrt.f64(double %1004)
  %1018 = fmul double %1005, %1017
  %1019 = icmp eq i32 %1003, 0
  %1020 = select i1 %1019, double 0.000000e+00, double %1018
  br label %buchar_linalg_norm_c128.exit268

buchar_linalg_norm_c128.exit268:                  ; preds = %979, %.backedge.i261, %.thread.i260, %buchar_linalg_norm_c128.exit254, %.preheader.i256, %1014, %1016
  %1021 = phi double [ 0.000000e+00, %buchar_linalg_norm_c128.exit254 ], [ %980, %1014 ], [ %1020, %1016 ], [ %954, %.preheader.i256 ], [ 0x7FF0000000000000, %.thread.i260 ], [ %985, %979 ], [ %1010, %.backedge.i261 ]
  %1022 = fcmp oge double %1021, 1.000000e+00
  %1023 = select i1 %1022, ptr @.str.3, ptr @.str.4
  %1024 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.122, ptr noundef nonnull %1023) #26
  %putchar.i269 = tail call i32 @putchar(i32 10)
  %1025 = load ptr, ptr @__bucle.src.12.one_infinity, align 8
  %1026 = getelementptr inbounds nuw i8, ptr %1025, i64 8
  %1027 = load ptr, ptr %1026, align 8, !tbaa !24
  %1028 = load i64, ptr %1027, align 8, !tbaa !29
  %1029 = load ptr, ptr %1025, align 8, !tbaa !30
  %1030 = icmp sgt i64 %1028, 0
  br i1 %1030, label %.preheader.i270, label %buchar_linalg_norm_c128.exit282

.preheader.i270:                                  ; preds = %buchar_linalg_norm_c128.exit268
  %1031 = load double, ptr %1029, align 8, !tbaa !32
  %1032 = tail call double @llvm.fabs.f64(double %1031)
  %1033 = fcmp uno double %1031, 0.000000e+00
  br i1 %1033, label %buchar_linalg_norm_c128.exit282, label %.lr.ph.i271

.lr.ph.i271:                                      ; preds = %.preheader.i270, %.backedge.i275
  %1034 = phi double [ %1088, %.backedge.i275 ], [ %1032, %.preheader.i270 ]
  %.pn.i272 = phi ptr [ %1086, %.backedge.i275 ], [ %1029, %.preheader.i270 ]
  %1035 = phi double [ %1087, %.backedge.i275 ], [ %1031, %.preheader.i270 ]
  %1036 = phi double [ %.be13.i281, %.backedge.i275 ], [ 0.000000e+00, %.preheader.i270 ]
  %1037 = phi i32 [ %.be12.i280, %.backedge.i275 ], [ 0, %.preheader.i270 ]
  %1038 = phi i32 [ %.be11.i279, %.backedge.i275 ], [ 0, %.preheader.i270 ]
  %1039 = phi i64 [ %.be10.i278, %.backedge.i275 ], [ 0, %.preheader.i270 ]
  %1040 = phi double [ %.be9.i277, %.backedge.i275 ], [ 1.000000e+00, %.preheader.i270 ]
  %1041 = phi double [ %.be.i276, %.backedge.i275 ], [ 0.000000e+00, %.preheader.i270 ]
  %.in.i273 = getelementptr inbounds nuw i8, ptr %.pn.i272, i64 8
  %1042 = load double, ptr %.in.i273, align 8, !tbaa !32
  %1043 = fcmp une double %1034, 0x7FF0000000000000
  br i1 %1043, label %1044, label %1057

1044:                                             ; preds = %.lr.ph.i271
  %1045 = fcmp oeq double %1035, 0.000000e+00
  br i1 %1045, label %1057, label %1046

1046:                                             ; preds = %1044
  %1047 = fcmp olt double %1041, %1034
  br i1 %1047, label %1048, label %1053

1048:                                             ; preds = %1046
  %1049 = fdiv double %1041, %1034
  %1050 = fmul double %1040, %1049
  %1051 = fmul double %1049, %1050
  %1052 = fadd double %1051, 1.000000e+00
  br label %1057

1053:                                             ; preds = %1046
  %1054 = fdiv double %1034, %1041
  %1055 = fmul double %1054, %1054
  %1056 = fadd double %1040, %1055
  br label %1057

1057:                                             ; preds = %1053, %1048, %1044, %.lr.ph.i271
  %1058 = phi double [ %1036, %1048 ], [ %1036, %1053 ], [ 0x7FF0000000000000, %.lr.ph.i271 ], [ %1036, %1044 ]
  %1059 = phi i32 [ 1, %1048 ], [ 1, %1053 ], [ %1037, %.lr.ph.i271 ], [ %1037, %1044 ]
  %1060 = phi i32 [ %1038, %1048 ], [ %1038, %1053 ], [ 1, %.lr.ph.i271 ], [ %1038, %1044 ]
  %1061 = phi double [ %1052, %1048 ], [ %1056, %1053 ], [ %1040, %.lr.ph.i271 ], [ %1040, %1044 ]
  %1062 = phi double [ %1034, %1048 ], [ %1041, %1053 ], [ %1041, %.lr.ph.i271 ], [ %1041, %1044 ]
  %1063 = tail call double @llvm.fabs.f64(double %1042)
  %1064 = fcmp uno double %1042, 0.000000e+00
  br i1 %1064, label %buchar_linalg_norm_c128.exit282, label %1065

1065:                                             ; preds = %1057
  %1066 = fcmp une double %1063, 0x7FF0000000000000
  br i1 %1066, label %1067, label %.thread.i274

1067:                                             ; preds = %1065
  %1068 = fcmp oeq double %1042, 0.000000e+00
  br i1 %1068, label %1080, label %1069

1069:                                             ; preds = %1067
  %1070 = fcmp olt double %1062, %1063
  br i1 %1070, label %1075, label %1071

1071:                                             ; preds = %1069
  %1072 = fdiv double %1063, %1062
  %1073 = fmul double %1072, %1072
  %1074 = fadd double %1061, %1073
  br label %1080

1075:                                             ; preds = %1069
  %1076 = fdiv double %1062, %1063
  %1077 = fmul double %1061, %1076
  %1078 = fmul double %1076, %1077
  %1079 = fadd double %1078, 1.000000e+00
  br label %1080

1080:                                             ; preds = %1075, %1071, %1067
  %1081 = phi i32 [ 1, %1075 ], [ 1, %1071 ], [ %1059, %1067 ]
  %1082 = phi double [ %1079, %1075 ], [ %1074, %1071 ], [ %1061, %1067 ]
  %1083 = phi double [ %1063, %1075 ], [ %1062, %1071 ], [ %1062, %1067 ]
  %1084 = add nuw nsw i64 %1039, 1
  %1085 = icmp eq i64 %1084, %1028
  br i1 %1085, label %1092, label %.backedge.i275

.backedge.i275:                                   ; preds = %.thread.i274, %1080
  %.be.i276 = phi double [ %1083, %1080 ], [ %1062, %.thread.i274 ]
  %.be9.i277 = phi double [ %1082, %1080 ], [ %1061, %.thread.i274 ]
  %.be10.i278 = phi i64 [ %1084, %1080 ], [ %1090, %.thread.i274 ]
  %.be11.i279 = phi i32 [ %1060, %1080 ], [ 1, %.thread.i274 ]
  %.be12.i280 = phi i32 [ %1081, %1080 ], [ %1059, %.thread.i274 ]
  %.be13.i281 = phi double [ %1058, %1080 ], [ 0x7FF0000000000000, %.thread.i274 ]
  %1086 = getelementptr inbounds { double, double }, ptr %1029, i64 %.be10.i278
  %1087 = load double, ptr %1086, align 8, !tbaa !32
  %1088 = tail call double @llvm.fabs.f64(double %1087)
  %1089 = fcmp uno double %1087, 0.000000e+00
  br i1 %1089, label %buchar_linalg_norm_c128.exit282, label %.lr.ph.i271, !llvm.loop !36

.thread.i274:                                     ; preds = %1065
  %1090 = add nuw nsw i64 %1039, 1
  %1091 = icmp eq i64 %1090, %1028
  br i1 %1091, label %buchar_linalg_norm_c128.exit282, label %.backedge.i275

1092:                                             ; preds = %1080
  %1093 = icmp eq i32 %1060, 0
  br i1 %1093, label %1094, label %buchar_linalg_norm_c128.exit282

1094:                                             ; preds = %1092
  %1095 = tail call double @llvm.sqrt.f64(double %1082)
  %1096 = fmul double %1083, %1095
  %1097 = icmp eq i32 %1081, 0
  %1098 = select i1 %1097, double 0.000000e+00, double %1096
  br label %buchar_linalg_norm_c128.exit282

buchar_linalg_norm_c128.exit282:                  ; preds = %1057, %.backedge.i275, %.thread.i274, %buchar_linalg_norm_c128.exit268, %.preheader.i270, %1092, %1094
  %1099 = phi double [ 0.000000e+00, %buchar_linalg_norm_c128.exit268 ], [ %1058, %1092 ], [ %1098, %1094 ], [ %1032, %.preheader.i270 ], [ 0x7FF0000000000000, %.thread.i274 ], [ %1063, %1057 ], [ %1088, %.backedge.i275 ]
  %1100 = fcmp oge double %1099, 1.000000e+00
  %1101 = select i1 %1100, ptr @.str.3, ptr @.str.4
  %1102 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.122, ptr noundef nonnull %1101) #26
  %putchar.i283 = tail call i32 @putchar(i32 10)
  %1103 = tail call ptr @buchar_dynarray_new(i64 1, i64 16)
  %1104 = getelementptr inbounds nuw i8, ptr %1103, i64 8
  %1105 = load ptr, ptr %1104, align 8, !tbaa !24
  store i64 1, ptr %1105, align 8, !tbaa !29
  tail call void @buchar_dynarray_commit(ptr nonnull %1103)
  %1106 = load ptr, ptr %1103, align 8, !tbaa !30
  store double 3.000000e+00, ptr %1106, align 8
  %.repack156 = getelementptr inbounds nuw i8, ptr %1106, i64 8
  store double 4.000000e+00, ptr %.repack156, align 8
  store ptr %1103, ptr @__bucle.src.6.finite, align 8
  %1107 = load ptr, ptr %1104, align 8, !tbaa !24
  %1108 = load i64, ptr %1107, align 8, !tbaa !29
  %1109 = load ptr, ptr %1103, align 8, !tbaa !30
  %1110 = icmp sgt i64 %1108, 0
  br i1 %1110, label %.preheader.i284, label %buchar_linalg_norm_c128.exit296

.preheader.i284:                                  ; preds = %buchar_linalg_norm_c128.exit282
  %1111 = load double, ptr %1109, align 8, !tbaa !32
  %1112 = tail call double @llvm.fabs.f64(double %1111)
  %1113 = fcmp uno double %1111, 0.000000e+00
  br i1 %1113, label %buchar_linalg_norm_c128.exit296, label %.lr.ph.i285

.lr.ph.i285:                                      ; preds = %.preheader.i284, %.backedge.i289
  %1114 = phi double [ %1168, %.backedge.i289 ], [ %1112, %.preheader.i284 ]
  %.pn.i286 = phi ptr [ %1166, %.backedge.i289 ], [ %1109, %.preheader.i284 ]
  %1115 = phi double [ %1167, %.backedge.i289 ], [ %1111, %.preheader.i284 ]
  %1116 = phi double [ %.be13.i295, %.backedge.i289 ], [ 0.000000e+00, %.preheader.i284 ]
  %1117 = phi i32 [ %.be12.i294, %.backedge.i289 ], [ 0, %.preheader.i284 ]
  %1118 = phi i32 [ %.be11.i293, %.backedge.i289 ], [ 0, %.preheader.i284 ]
  %1119 = phi i64 [ %.be10.i292, %.backedge.i289 ], [ 0, %.preheader.i284 ]
  %1120 = phi double [ %.be9.i291, %.backedge.i289 ], [ 1.000000e+00, %.preheader.i284 ]
  %1121 = phi double [ %.be.i290, %.backedge.i289 ], [ 0.000000e+00, %.preheader.i284 ]
  %.in.i287 = getelementptr inbounds nuw i8, ptr %.pn.i286, i64 8
  %1122 = load double, ptr %.in.i287, align 8, !tbaa !32
  %1123 = fcmp une double %1114, 0x7FF0000000000000
  br i1 %1123, label %1124, label %1137

1124:                                             ; preds = %.lr.ph.i285
  %1125 = fcmp oeq double %1115, 0.000000e+00
  br i1 %1125, label %1137, label %1126

1126:                                             ; preds = %1124
  %1127 = fcmp olt double %1121, %1114
  br i1 %1127, label %1128, label %1133

1128:                                             ; preds = %1126
  %1129 = fdiv double %1121, %1114
  %1130 = fmul double %1120, %1129
  %1131 = fmul double %1129, %1130
  %1132 = fadd double %1131, 1.000000e+00
  br label %1137

1133:                                             ; preds = %1126
  %1134 = fdiv double %1114, %1121
  %1135 = fmul double %1134, %1134
  %1136 = fadd double %1120, %1135
  br label %1137

1137:                                             ; preds = %1133, %1128, %1124, %.lr.ph.i285
  %1138 = phi double [ %1116, %1128 ], [ %1116, %1133 ], [ 0x7FF0000000000000, %.lr.ph.i285 ], [ %1116, %1124 ]
  %1139 = phi i32 [ 1, %1128 ], [ 1, %1133 ], [ %1117, %.lr.ph.i285 ], [ %1117, %1124 ]
  %1140 = phi i32 [ %1118, %1128 ], [ %1118, %1133 ], [ 1, %.lr.ph.i285 ], [ %1118, %1124 ]
  %1141 = phi double [ %1132, %1128 ], [ %1136, %1133 ], [ %1120, %.lr.ph.i285 ], [ %1120, %1124 ]
  %1142 = phi double [ %1114, %1128 ], [ %1121, %1133 ], [ %1121, %.lr.ph.i285 ], [ %1121, %1124 ]
  %1143 = tail call double @llvm.fabs.f64(double %1122)
  %1144 = fcmp uno double %1122, 0.000000e+00
  br i1 %1144, label %buchar_linalg_norm_c128.exit296, label %1145

1145:                                             ; preds = %1137
  %1146 = fcmp une double %1143, 0x7FF0000000000000
  br i1 %1146, label %1147, label %.thread.i288

1147:                                             ; preds = %1145
  %1148 = fcmp oeq double %1122, 0.000000e+00
  br i1 %1148, label %1160, label %1149

1149:                                             ; preds = %1147
  %1150 = fcmp olt double %1142, %1143
  br i1 %1150, label %1155, label %1151

1151:                                             ; preds = %1149
  %1152 = fdiv double %1143, %1142
  %1153 = fmul double %1152, %1152
  %1154 = fadd double %1141, %1153
  br label %1160

1155:                                             ; preds = %1149
  %1156 = fdiv double %1142, %1143
  %1157 = fmul double %1141, %1156
  %1158 = fmul double %1156, %1157
  %1159 = fadd double %1158, 1.000000e+00
  br label %1160

1160:                                             ; preds = %1155, %1151, %1147
  %1161 = phi i32 [ 1, %1155 ], [ 1, %1151 ], [ %1139, %1147 ]
  %1162 = phi double [ %1159, %1155 ], [ %1154, %1151 ], [ %1141, %1147 ]
  %1163 = phi double [ %1143, %1155 ], [ %1142, %1151 ], [ %1142, %1147 ]
  %1164 = add nuw nsw i64 %1119, 1
  %1165 = icmp eq i64 %1164, %1108
  br i1 %1165, label %1172, label %.backedge.i289

.backedge.i289:                                   ; preds = %.thread.i288, %1160
  %.be.i290 = phi double [ %1163, %1160 ], [ %1142, %.thread.i288 ]
  %.be9.i291 = phi double [ %1162, %1160 ], [ %1141, %.thread.i288 ]
  %.be10.i292 = phi i64 [ %1164, %1160 ], [ %1170, %.thread.i288 ]
  %.be11.i293 = phi i32 [ %1140, %1160 ], [ 1, %.thread.i288 ]
  %.be12.i294 = phi i32 [ %1161, %1160 ], [ %1139, %.thread.i288 ]
  %.be13.i295 = phi double [ %1138, %1160 ], [ 0x7FF0000000000000, %.thread.i288 ]
  %1166 = getelementptr inbounds { double, double }, ptr %1109, i64 %.be10.i292
  %1167 = load double, ptr %1166, align 8, !tbaa !32
  %1168 = tail call double @llvm.fabs.f64(double %1167)
  %1169 = fcmp uno double %1167, 0.000000e+00
  br i1 %1169, label %buchar_linalg_norm_c128.exit296, label %.lr.ph.i285, !llvm.loop !36

.thread.i288:                                     ; preds = %1145
  %1170 = add nuw nsw i64 %1119, 1
  %1171 = icmp eq i64 %1170, %1108
  br i1 %1171, label %buchar_linalg_norm_c128.exit296, label %.backedge.i289

1172:                                             ; preds = %1160
  %1173 = icmp eq i32 %1140, 0
  br i1 %1173, label %1174, label %buchar_linalg_norm_c128.exit296

1174:                                             ; preds = %1172
  %1175 = tail call double @llvm.sqrt.f64(double %1162)
  %1176 = fmul double %1163, %1175
  %1177 = icmp eq i32 %1161, 0
  %1178 = select i1 %1177, double 0.000000e+00, double %1176
  br label %buchar_linalg_norm_c128.exit296

buchar_linalg_norm_c128.exit296:                  ; preds = %1137, %.backedge.i289, %.thread.i288, %buchar_linalg_norm_c128.exit282, %.preheader.i284, %1172, %1174
  %1179 = phi double [ 0.000000e+00, %buchar_linalg_norm_c128.exit282 ], [ %1138, %1172 ], [ %1178, %1174 ], [ %1112, %.preheader.i284 ], [ 0x7FF0000000000000, %.thread.i288 ], [ %1143, %1137 ], [ %1168, %.backedge.i289 ]
  %1180 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %1179) #26
  %putchar.i297 = tail call i32 @putchar(i32 10)
  %1181 = load ptr, ptr @__bucle.src.4.left, align 8
  %1182 = icmp eq ptr %1181, null
  br i1 %1182, label %bucle_arc_release.exit, label %do_release.i

do_release.i:                                     ; preds = %buchar_linalg_norm_c128.exit296
  %hdr.i = getelementptr i8, ptr %1181, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 4
  %rc1.i = add i64 %rc.i, -1
  store i64 %rc1.i, ptr %hdr.i, align 4
  %1183 = icmp eq i64 %rc1.i, 0
  br i1 %1183, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %do_release.i
  %tidp.i = getelementptr i8, ptr %1181, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %1184 = add i32 %tid.i, -1
  %1185 = icmp ult i32 %1184, 63
  br i1 %1185, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %1186 = icmp eq ptr %desc.i, null
  br i1 %1186, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %1187 = icmp eq ptr %dtor.i, null
  br i1 %1187, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %1181)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @free(ptr %hdr.i)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %buchar_linalg_norm_c128.exit296, %do_release.i, %skip_dtor.i
  %1188 = load ptr, ptr @__bucle.src.5.right, align 8
  %1189 = icmp eq ptr %1188, null
  br i1 %1189, label %bucle_arc_release.exit314, label %do_release.i298

do_release.i298:                                  ; preds = %bucle_arc_release.exit
  %hdr.i299 = getelementptr i8, ptr %1188, i64 -16
  %rc.i300 = load i64, ptr %hdr.i299, align 4
  %rc1.i301 = add i64 %rc.i300, -1
  store i64 %rc1.i301, ptr %hdr.i299, align 4
  %1190 = icmp eq i64 %rc1.i301, 0
  br i1 %1190, label %do_free.i302, label %bucle_arc_release.exit314

do_free.i302:                                     ; preds = %do_release.i298
  %tidp.i303 = getelementptr i8, ptr %1188, i64 -8
  %tid.i304 = load i32, ptr %tidp.i303, align 4
  %1191 = add i32 %tid.i304, -1
  %1192 = icmp ult i32 %1191, 63
  br i1 %1192, label %lookup_desc.i306, label %skip_dtor.i305

lookup_desc.i306:                                 ; preds = %do_free.i302
  %idx.i307 = zext nneg i32 %tid.i304 to i64
  %slot.i308 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i307
  %desc.i309 = load ptr, ptr %slot.i308, align 8
  %1193 = icmp eq ptr %desc.i309, null
  br i1 %1193, label %skip_dtor.i305, label %read_dtor.i310

read_dtor.i310:                                   ; preds = %lookup_desc.i306
  %dtorp.i311 = getelementptr inbounds nuw i8, ptr %desc.i309, i64 16
  %dtor.i312 = load ptr, ptr %dtorp.i311, align 8
  %1194 = icmp eq ptr %dtor.i312, null
  br i1 %1194, label %skip_dtor.i305, label %call_dtor.i313

call_dtor.i313:                                   ; preds = %read_dtor.i310
  tail call void %dtor.i312(ptr nonnull %1188)
  br label %skip_dtor.i305

skip_dtor.i305:                                   ; preds = %call_dtor.i313, %read_dtor.i310, %lookup_desc.i306, %do_free.i302
  tail call void @free(ptr %hdr.i299)
  br label %bucle_arc_release.exit314

bucle_arc_release.exit314:                        ; preds = %bucle_arc_release.exit, %do_release.i298, %skip_dtor.i305
  %1195 = load ptr, ptr @__bucle.src.11.outer_value, align 8
  %1196 = icmp eq ptr %1195, null
  br i1 %1196, label %bucle_arc_release.exit331, label %do_release.i315

do_release.i315:                                  ; preds = %bucle_arc_release.exit314
  %hdr.i316 = getelementptr i8, ptr %1195, i64 -16
  %rc.i317 = load i64, ptr %hdr.i316, align 4
  %rc1.i318 = add i64 %rc.i317, -1
  store i64 %rc1.i318, ptr %hdr.i316, align 4
  %1197 = icmp eq i64 %rc1.i318, 0
  br i1 %1197, label %do_free.i319, label %bucle_arc_release.exit331

do_free.i319:                                     ; preds = %do_release.i315
  %tidp.i320 = getelementptr i8, ptr %1195, i64 -8
  %tid.i321 = load i32, ptr %tidp.i320, align 4
  %1198 = add i32 %tid.i321, -1
  %1199 = icmp ult i32 %1198, 63
  br i1 %1199, label %lookup_desc.i323, label %skip_dtor.i322

lookup_desc.i323:                                 ; preds = %do_free.i319
  %idx.i324 = zext nneg i32 %tid.i321 to i64
  %slot.i325 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i324
  %desc.i326 = load ptr, ptr %slot.i325, align 8
  %1200 = icmp eq ptr %desc.i326, null
  br i1 %1200, label %skip_dtor.i322, label %read_dtor.i327

read_dtor.i327:                                   ; preds = %lookup_desc.i323
  %dtorp.i328 = getelementptr inbounds nuw i8, ptr %desc.i326, i64 16
  %dtor.i329 = load ptr, ptr %dtorp.i328, align 8
  %1201 = icmp eq ptr %dtor.i329, null
  br i1 %1201, label %skip_dtor.i322, label %call_dtor.i330

call_dtor.i330:                                   ; preds = %read_dtor.i327
  tail call void %dtor.i329(ptr nonnull %1195)
  br label %skip_dtor.i322

skip_dtor.i322:                                   ; preds = %call_dtor.i330, %read_dtor.i327, %lookup_desc.i323, %do_free.i319
  tail call void @free(ptr %hdr.i316)
  br label %bucle_arc_release.exit331

bucle_arc_release.exit331:                        ; preds = %bucle_arc_release.exit314, %do_release.i315, %skip_dtor.i322
  %1202 = load ptr, ptr @__bucle.src.12.matrix_value, align 8
  %1203 = icmp eq ptr %1202, null
  br i1 %1203, label %bucle_arc_release.exit348, label %do_release.i332

do_release.i332:                                  ; preds = %bucle_arc_release.exit331
  %hdr.i333 = getelementptr i8, ptr %1202, i64 -16
  %rc.i334 = load i64, ptr %hdr.i333, align 4
  %rc1.i335 = add i64 %rc.i334, -1
  store i64 %rc1.i335, ptr %hdr.i333, align 4
  %1204 = icmp eq i64 %rc1.i335, 0
  br i1 %1204, label %do_free.i336, label %bucle_arc_release.exit348

do_free.i336:                                     ; preds = %do_release.i332
  %tidp.i337 = getelementptr i8, ptr %1202, i64 -8
  %tid.i338 = load i32, ptr %tidp.i337, align 4
  %1205 = add i32 %tid.i338, -1
  %1206 = icmp ult i32 %1205, 63
  br i1 %1206, label %lookup_desc.i340, label %skip_dtor.i339

lookup_desc.i340:                                 ; preds = %do_free.i336
  %idx.i341 = zext nneg i32 %tid.i338 to i64
  %slot.i342 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i341
  %desc.i343 = load ptr, ptr %slot.i342, align 8
  %1207 = icmp eq ptr %desc.i343, null
  br i1 %1207, label %skip_dtor.i339, label %read_dtor.i344

read_dtor.i344:                                   ; preds = %lookup_desc.i340
  %dtorp.i345 = getelementptr inbounds nuw i8, ptr %desc.i343, i64 16
  %dtor.i346 = load ptr, ptr %dtorp.i345, align 8
  %1208 = icmp eq ptr %dtor.i346, null
  br i1 %1208, label %skip_dtor.i339, label %call_dtor.i347

call_dtor.i347:                                   ; preds = %read_dtor.i344
  tail call void %dtor.i346(ptr nonnull %1202)
  br label %skip_dtor.i339

skip_dtor.i339:                                   ; preds = %call_dtor.i347, %read_dtor.i344, %lookup_desc.i340, %do_free.i336
  tail call void @free(ptr %hdr.i333)
  br label %bucle_arc_release.exit348

bucle_arc_release.exit348:                        ; preds = %bucle_arc_release.exit331, %do_release.i332, %skip_dtor.i339
  %1209 = load ptr, ptr @__bucle.src.10.transposed, align 8
  %1210 = icmp eq ptr %1209, null
  br i1 %1210, label %bucle_arc_release.exit365, label %do_release.i349

do_release.i349:                                  ; preds = %bucle_arc_release.exit348
  %hdr.i350 = getelementptr i8, ptr %1209, i64 -16
  %rc.i351 = load i64, ptr %hdr.i350, align 4
  %rc1.i352 = add i64 %rc.i351, -1
  store i64 %rc1.i352, ptr %hdr.i350, align 4
  %1211 = icmp eq i64 %rc1.i352, 0
  br i1 %1211, label %do_free.i353, label %bucle_arc_release.exit365

do_free.i353:                                     ; preds = %do_release.i349
  %tidp.i354 = getelementptr i8, ptr %1209, i64 -8
  %tid.i355 = load i32, ptr %tidp.i354, align 4
  %1212 = add i32 %tid.i355, -1
  %1213 = icmp ult i32 %1212, 63
  br i1 %1213, label %lookup_desc.i357, label %skip_dtor.i356

lookup_desc.i357:                                 ; preds = %do_free.i353
  %idx.i358 = zext nneg i32 %tid.i355 to i64
  %slot.i359 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i358
  %desc.i360 = load ptr, ptr %slot.i359, align 8
  %1214 = icmp eq ptr %desc.i360, null
  br i1 %1214, label %skip_dtor.i356, label %read_dtor.i361

read_dtor.i361:                                   ; preds = %lookup_desc.i357
  %dtorp.i362 = getelementptr inbounds nuw i8, ptr %desc.i360, i64 16
  %dtor.i363 = load ptr, ptr %dtorp.i362, align 8
  %1215 = icmp eq ptr %dtor.i363, null
  br i1 %1215, label %skip_dtor.i356, label %call_dtor.i364

call_dtor.i364:                                   ; preds = %read_dtor.i361
  tail call void %dtor.i363(ptr nonnull %1209)
  br label %skip_dtor.i356

skip_dtor.i356:                                   ; preds = %call_dtor.i364, %read_dtor.i361, %lookup_desc.i357, %do_free.i353
  tail call void @free(ptr %hdr.i350)
  br label %bucle_arc_release.exit365

bucle_arc_release.exit365:                        ; preds = %bucle_arc_release.exit348, %do_release.i349, %skip_dtor.i356
  %1216 = load ptr, ptr @__bucle.src.9.adjointed, align 8
  %1217 = icmp eq ptr %1216, null
  br i1 %1217, label %bucle_arc_release.exit382, label %do_release.i366

do_release.i366:                                  ; preds = %bucle_arc_release.exit365
  %hdr.i367 = getelementptr i8, ptr %1216, i64 -16
  %rc.i368 = load i64, ptr %hdr.i367, align 4
  %rc1.i369 = add i64 %rc.i368, -1
  store i64 %rc1.i369, ptr %hdr.i367, align 4
  %1218 = icmp eq i64 %rc1.i369, 0
  br i1 %1218, label %do_free.i370, label %bucle_arc_release.exit382

do_free.i370:                                     ; preds = %do_release.i366
  %tidp.i371 = getelementptr i8, ptr %1216, i64 -8
  %tid.i372 = load i32, ptr %tidp.i371, align 4
  %1219 = add i32 %tid.i372, -1
  %1220 = icmp ult i32 %1219, 63
  br i1 %1220, label %lookup_desc.i374, label %skip_dtor.i373

lookup_desc.i374:                                 ; preds = %do_free.i370
  %idx.i375 = zext nneg i32 %tid.i372 to i64
  %slot.i376 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i375
  %desc.i377 = load ptr, ptr %slot.i376, align 8
  %1221 = icmp eq ptr %desc.i377, null
  br i1 %1221, label %skip_dtor.i373, label %read_dtor.i378

read_dtor.i378:                                   ; preds = %lookup_desc.i374
  %dtorp.i379 = getelementptr inbounds nuw i8, ptr %desc.i377, i64 16
  %dtor.i380 = load ptr, ptr %dtorp.i379, align 8
  %1222 = icmp eq ptr %dtor.i380, null
  br i1 %1222, label %skip_dtor.i373, label %call_dtor.i381

call_dtor.i381:                                   ; preds = %read_dtor.i378
  tail call void %dtor.i380(ptr nonnull %1216)
  br label %skip_dtor.i373

skip_dtor.i373:                                   ; preds = %call_dtor.i381, %read_dtor.i378, %lookup_desc.i374, %do_free.i370
  tail call void @free(ptr %hdr.i367)
  br label %bucle_arc_release.exit382

bucle_arc_release.exit382:                        ; preds = %bucle_arc_release.exit365, %do_release.i366, %skip_dtor.i373
  %1223 = load ptr, ptr @__bucle.src.8.integers, align 8
  %1224 = icmp eq ptr %1223, null
  br i1 %1224, label %bucle_arc_release.exit399, label %do_release.i383

do_release.i383:                                  ; preds = %bucle_arc_release.exit382
  %hdr.i384 = getelementptr i8, ptr %1223, i64 -16
  %rc.i385 = load i64, ptr %hdr.i384, align 4
  %rc1.i386 = add i64 %rc.i385, -1
  store i64 %rc1.i386, ptr %hdr.i384, align 4
  %1225 = icmp eq i64 %rc1.i386, 0
  br i1 %1225, label %do_free.i387, label %bucle_arc_release.exit399

do_free.i387:                                     ; preds = %do_release.i383
  %tidp.i388 = getelementptr i8, ptr %1223, i64 -8
  %tid.i389 = load i32, ptr %tidp.i388, align 4
  %1226 = add i32 %tid.i389, -1
  %1227 = icmp ult i32 %1226, 63
  br i1 %1227, label %lookup_desc.i391, label %skip_dtor.i390

lookup_desc.i391:                                 ; preds = %do_free.i387
  %idx.i392 = zext nneg i32 %tid.i389 to i64
  %slot.i393 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i392
  %desc.i394 = load ptr, ptr %slot.i393, align 8
  %1228 = icmp eq ptr %desc.i394, null
  br i1 %1228, label %skip_dtor.i390, label %read_dtor.i395

read_dtor.i395:                                   ; preds = %lookup_desc.i391
  %dtorp.i396 = getelementptr inbounds nuw i8, ptr %desc.i394, i64 16
  %dtor.i397 = load ptr, ptr %dtorp.i396, align 8
  %1229 = icmp eq ptr %dtor.i397, null
  br i1 %1229, label %skip_dtor.i390, label %call_dtor.i398

call_dtor.i398:                                   ; preds = %read_dtor.i395
  tail call void %dtor.i397(ptr nonnull %1223)
  br label %skip_dtor.i390

skip_dtor.i390:                                   ; preds = %call_dtor.i398, %read_dtor.i395, %lookup_desc.i391, %do_free.i387
  tail call void @free(ptr %hdr.i384)
  br label %bucle_arc_release.exit399

bucle_arc_release.exit399:                        ; preds = %bucle_arc_release.exit382, %do_release.i383, %skip_dtor.i390
  %1230 = load ptr, ptr @__bucle.src.12.mixed_vector, align 8
  %1231 = icmp eq ptr %1230, null
  br i1 %1231, label %bucle_arc_release.exit416, label %do_release.i400

do_release.i400:                                  ; preds = %bucle_arc_release.exit399
  %hdr.i401 = getelementptr i8, ptr %1230, i64 -16
  %rc.i402 = load i64, ptr %hdr.i401, align 4
  %rc1.i403 = add i64 %rc.i402, -1
  store i64 %rc1.i403, ptr %hdr.i401, align 4
  %1232 = icmp eq i64 %rc1.i403, 0
  br i1 %1232, label %do_free.i404, label %bucle_arc_release.exit416

do_free.i404:                                     ; preds = %do_release.i400
  %tidp.i405 = getelementptr i8, ptr %1230, i64 -8
  %tid.i406 = load i32, ptr %tidp.i405, align 4
  %1233 = add i32 %tid.i406, -1
  %1234 = icmp ult i32 %1233, 63
  br i1 %1234, label %lookup_desc.i408, label %skip_dtor.i407

lookup_desc.i408:                                 ; preds = %do_free.i404
  %idx.i409 = zext nneg i32 %tid.i406 to i64
  %slot.i410 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i409
  %desc.i411 = load ptr, ptr %slot.i410, align 8
  %1235 = icmp eq ptr %desc.i411, null
  br i1 %1235, label %skip_dtor.i407, label %read_dtor.i412

read_dtor.i412:                                   ; preds = %lookup_desc.i408
  %dtorp.i413 = getelementptr inbounds nuw i8, ptr %desc.i411, i64 16
  %dtor.i414 = load ptr, ptr %dtorp.i413, align 8
  %1236 = icmp eq ptr %dtor.i414, null
  br i1 %1236, label %skip_dtor.i407, label %call_dtor.i415

call_dtor.i415:                                   ; preds = %read_dtor.i412
  tail call void %dtor.i414(ptr nonnull %1230)
  br label %skip_dtor.i407

skip_dtor.i407:                                   ; preds = %call_dtor.i415, %read_dtor.i412, %lookup_desc.i408, %do_free.i404
  tail call void @free(ptr %hdr.i401)
  br label %bucle_arc_release.exit416

bucle_arc_release.exit416:                        ; preds = %bucle_arc_release.exit399, %do_release.i400, %skip_dtor.i407
  %1237 = load ptr, ptr @__bucle.src.12.mixed_matrix, align 8
  %1238 = icmp eq ptr %1237, null
  br i1 %1238, label %bucle_arc_release.exit433, label %do_release.i417

do_release.i417:                                  ; preds = %bucle_arc_release.exit416
  %hdr.i418 = getelementptr i8, ptr %1237, i64 -16
  %rc.i419 = load i64, ptr %hdr.i418, align 4
  %rc1.i420 = add i64 %rc.i419, -1
  store i64 %rc1.i420, ptr %hdr.i418, align 4
  %1239 = icmp eq i64 %rc1.i420, 0
  br i1 %1239, label %do_free.i421, label %bucle_arc_release.exit433

do_free.i421:                                     ; preds = %do_release.i417
  %tidp.i422 = getelementptr i8, ptr %1237, i64 -8
  %tid.i423 = load i32, ptr %tidp.i422, align 4
  %1240 = add i32 %tid.i423, -1
  %1241 = icmp ult i32 %1240, 63
  br i1 %1241, label %lookup_desc.i425, label %skip_dtor.i424

lookup_desc.i425:                                 ; preds = %do_free.i421
  %idx.i426 = zext nneg i32 %tid.i423 to i64
  %slot.i427 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i426
  %desc.i428 = load ptr, ptr %slot.i427, align 8
  %1242 = icmp eq ptr %desc.i428, null
  br i1 %1242, label %skip_dtor.i424, label %read_dtor.i429

read_dtor.i429:                                   ; preds = %lookup_desc.i425
  %dtorp.i430 = getelementptr inbounds nuw i8, ptr %desc.i428, i64 16
  %dtor.i431 = load ptr, ptr %dtorp.i430, align 8
  %1243 = icmp eq ptr %dtor.i431, null
  br i1 %1243, label %skip_dtor.i424, label %call_dtor.i432

call_dtor.i432:                                   ; preds = %read_dtor.i429
  tail call void %dtor.i431(ptr nonnull %1237)
  br label %skip_dtor.i424

skip_dtor.i424:                                   ; preds = %call_dtor.i432, %read_dtor.i429, %lookup_desc.i425, %do_free.i421
  tail call void @free(ptr %hdr.i418)
  br label %bucle_arc_release.exit433

bucle_arc_release.exit433:                        ; preds = %bucle_arc_release.exit416, %do_release.i417, %skip_dtor.i424
  %1244 = load ptr, ptr @__bucle.src.13.vector_matrix, align 8
  %1245 = icmp eq ptr %1244, null
  br i1 %1245, label %bucle_arc_release.exit450, label %do_release.i434

do_release.i434:                                  ; preds = %bucle_arc_release.exit433
  %hdr.i435 = getelementptr i8, ptr %1244, i64 -16
  %rc.i436 = load i64, ptr %hdr.i435, align 4
  %rc1.i437 = add i64 %rc.i436, -1
  store i64 %rc1.i437, ptr %hdr.i435, align 4
  %1246 = icmp eq i64 %rc1.i437, 0
  br i1 %1246, label %do_free.i438, label %bucle_arc_release.exit450

do_free.i438:                                     ; preds = %do_release.i434
  %tidp.i439 = getelementptr i8, ptr %1244, i64 -8
  %tid.i440 = load i32, ptr %tidp.i439, align 4
  %1247 = add i32 %tid.i440, -1
  %1248 = icmp ult i32 %1247, 63
  br i1 %1248, label %lookup_desc.i442, label %skip_dtor.i441

lookup_desc.i442:                                 ; preds = %do_free.i438
  %idx.i443 = zext nneg i32 %tid.i440 to i64
  %slot.i444 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i443
  %desc.i445 = load ptr, ptr %slot.i444, align 8
  %1249 = icmp eq ptr %desc.i445, null
  br i1 %1249, label %skip_dtor.i441, label %read_dtor.i446

read_dtor.i446:                                   ; preds = %lookup_desc.i442
  %dtorp.i447 = getelementptr inbounds nuw i8, ptr %desc.i445, i64 16
  %dtor.i448 = load ptr, ptr %dtorp.i447, align 8
  %1250 = icmp eq ptr %dtor.i448, null
  br i1 %1250, label %skip_dtor.i441, label %call_dtor.i449

call_dtor.i449:                                   ; preds = %read_dtor.i446
  tail call void %dtor.i448(ptr nonnull %1244)
  br label %skip_dtor.i441

skip_dtor.i441:                                   ; preds = %call_dtor.i449, %read_dtor.i446, %lookup_desc.i442, %do_free.i438
  tail call void @free(ptr %hdr.i435)
  br label %bucle_arc_release.exit450

bucle_arc_release.exit450:                        ; preds = %bucle_arc_release.exit433, %do_release.i434, %skip_dtor.i441
  %1251 = load ptr, ptr @__bucle.src.17.infinity_then_nan, align 8
  %1252 = icmp eq ptr %1251, null
  br i1 %1252, label %bucle_arc_release.exit467, label %do_release.i451

do_release.i451:                                  ; preds = %bucle_arc_release.exit450
  %hdr.i452 = getelementptr i8, ptr %1251, i64 -16
  %rc.i453 = load i64, ptr %hdr.i452, align 4
  %rc1.i454 = add i64 %rc.i453, -1
  store i64 %rc1.i454, ptr %hdr.i452, align 4
  %1253 = icmp eq i64 %rc1.i454, 0
  br i1 %1253, label %do_free.i455, label %bucle_arc_release.exit467

do_free.i455:                                     ; preds = %do_release.i451
  %tidp.i456 = getelementptr i8, ptr %1251, i64 -8
  %tid.i457 = load i32, ptr %tidp.i456, align 4
  %1254 = add i32 %tid.i457, -1
  %1255 = icmp ult i32 %1254, 63
  br i1 %1255, label %lookup_desc.i459, label %skip_dtor.i458

lookup_desc.i459:                                 ; preds = %do_free.i455
  %idx.i460 = zext nneg i32 %tid.i457 to i64
  %slot.i461 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i460
  %desc.i462 = load ptr, ptr %slot.i461, align 8
  %1256 = icmp eq ptr %desc.i462, null
  br i1 %1256, label %skip_dtor.i458, label %read_dtor.i463

read_dtor.i463:                                   ; preds = %lookup_desc.i459
  %dtorp.i464 = getelementptr inbounds nuw i8, ptr %desc.i462, i64 16
  %dtor.i465 = load ptr, ptr %dtorp.i464, align 8
  %1257 = icmp eq ptr %dtor.i465, null
  br i1 %1257, label %skip_dtor.i458, label %call_dtor.i466

call_dtor.i466:                                   ; preds = %read_dtor.i463
  tail call void %dtor.i465(ptr nonnull %1251)
  br label %skip_dtor.i458

skip_dtor.i458:                                   ; preds = %call_dtor.i466, %read_dtor.i463, %lookup_desc.i459, %do_free.i455
  tail call void @free(ptr %hdr.i452)
  br label %bucle_arc_release.exit467

bucle_arc_release.exit467:                        ; preds = %bucle_arc_release.exit450, %do_release.i451, %skip_dtor.i458
  %1258 = load ptr, ptr @__bucle.src.17.nan_then_infinity, align 8
  %1259 = icmp eq ptr %1258, null
  br i1 %1259, label %bucle_arc_release.exit484, label %do_release.i468

do_release.i468:                                  ; preds = %bucle_arc_release.exit467
  %hdr.i469 = getelementptr i8, ptr %1258, i64 -16
  %rc.i470 = load i64, ptr %hdr.i469, align 4
  %rc1.i471 = add i64 %rc.i470, -1
  store i64 %rc1.i471, ptr %hdr.i469, align 4
  %1260 = icmp eq i64 %rc1.i471, 0
  br i1 %1260, label %do_free.i472, label %bucle_arc_release.exit484

do_free.i472:                                     ; preds = %do_release.i468
  %tidp.i473 = getelementptr i8, ptr %1258, i64 -8
  %tid.i474 = load i32, ptr %tidp.i473, align 4
  %1261 = add i32 %tid.i474, -1
  %1262 = icmp ult i32 %1261, 63
  br i1 %1262, label %lookup_desc.i476, label %skip_dtor.i475

lookup_desc.i476:                                 ; preds = %do_free.i472
  %idx.i477 = zext nneg i32 %tid.i474 to i64
  %slot.i478 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i477
  %desc.i479 = load ptr, ptr %slot.i478, align 8
  %1263 = icmp eq ptr %desc.i479, null
  br i1 %1263, label %skip_dtor.i475, label %read_dtor.i480

read_dtor.i480:                                   ; preds = %lookup_desc.i476
  %dtorp.i481 = getelementptr inbounds nuw i8, ptr %desc.i479, i64 16
  %dtor.i482 = load ptr, ptr %dtorp.i481, align 8
  %1264 = icmp eq ptr %dtor.i482, null
  br i1 %1264, label %skip_dtor.i475, label %call_dtor.i483

call_dtor.i483:                                   ; preds = %read_dtor.i480
  tail call void %dtor.i482(ptr nonnull %1258)
  br label %skip_dtor.i475

skip_dtor.i475:                                   ; preds = %call_dtor.i483, %read_dtor.i480, %lookup_desc.i476, %do_free.i472
  tail call void @free(ptr %hdr.i469)
  br label %bucle_arc_release.exit484

bucle_arc_release.exit484:                        ; preds = %bucle_arc_release.exit467, %do_release.i468, %skip_dtor.i475
  %1265 = load ptr, ptr @__bucle.src.12.one_infinity, align 8
  %1266 = icmp eq ptr %1265, null
  br i1 %1266, label %bucle_arc_release.exit501, label %do_release.i485

do_release.i485:                                  ; preds = %bucle_arc_release.exit484
  %hdr.i486 = getelementptr i8, ptr %1265, i64 -16
  %rc.i487 = load i64, ptr %hdr.i486, align 4
  %rc1.i488 = add i64 %rc.i487, -1
  store i64 %rc1.i488, ptr %hdr.i486, align 4
  %1267 = icmp eq i64 %rc1.i488, 0
  br i1 %1267, label %do_free.i489, label %bucle_arc_release.exit501

do_free.i489:                                     ; preds = %do_release.i485
  %tidp.i490 = getelementptr i8, ptr %1265, i64 -8
  %tid.i491 = load i32, ptr %tidp.i490, align 4
  %1268 = add i32 %tid.i491, -1
  %1269 = icmp ult i32 %1268, 63
  br i1 %1269, label %lookup_desc.i493, label %skip_dtor.i492

lookup_desc.i493:                                 ; preds = %do_free.i489
  %idx.i494 = zext nneg i32 %tid.i491 to i64
  %slot.i495 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i494
  %desc.i496 = load ptr, ptr %slot.i495, align 8
  %1270 = icmp eq ptr %desc.i496, null
  br i1 %1270, label %skip_dtor.i492, label %read_dtor.i497

read_dtor.i497:                                   ; preds = %lookup_desc.i493
  %dtorp.i498 = getelementptr inbounds nuw i8, ptr %desc.i496, i64 16
  %dtor.i499 = load ptr, ptr %dtorp.i498, align 8
  %1271 = icmp eq ptr %dtor.i499, null
  br i1 %1271, label %skip_dtor.i492, label %call_dtor.i500

call_dtor.i500:                                   ; preds = %read_dtor.i497
  tail call void %dtor.i499(ptr nonnull %1265)
  br label %skip_dtor.i492

skip_dtor.i492:                                   ; preds = %call_dtor.i500, %read_dtor.i497, %lookup_desc.i493, %do_free.i489
  tail call void @free(ptr %hdr.i486)
  br label %bucle_arc_release.exit501

bucle_arc_release.exit501:                        ; preds = %bucle_arc_release.exit484, %do_release.i485, %skip_dtor.i492
  %1272 = load ptr, ptr @__bucle.src.6.finite, align 8
  %1273 = icmp eq ptr %1272, null
  br i1 %1273, label %bucle_arc_release.exit518, label %do_release.i502

do_release.i502:                                  ; preds = %bucle_arc_release.exit501
  %hdr.i503 = getelementptr i8, ptr %1272, i64 -16
  %rc.i504 = load i64, ptr %hdr.i503, align 4
  %rc1.i505 = add i64 %rc.i504, -1
  store i64 %rc1.i505, ptr %hdr.i503, align 4
  %1274 = icmp eq i64 %rc1.i505, 0
  br i1 %1274, label %do_free.i506, label %bucle_arc_release.exit518

do_free.i506:                                     ; preds = %do_release.i502
  %tidp.i507 = getelementptr i8, ptr %1272, i64 -8
  %tid.i508 = load i32, ptr %tidp.i507, align 4
  %1275 = add i32 %tid.i508, -1
  %1276 = icmp ult i32 %1275, 63
  br i1 %1276, label %lookup_desc.i510, label %skip_dtor.i509

lookup_desc.i510:                                 ; preds = %do_free.i506
  %idx.i511 = zext nneg i32 %tid.i508 to i64
  %slot.i512 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i511
  %desc.i513 = load ptr, ptr %slot.i512, align 8
  %1277 = icmp eq ptr %desc.i513, null
  br i1 %1277, label %skip_dtor.i509, label %read_dtor.i514

read_dtor.i514:                                   ; preds = %lookup_desc.i510
  %dtorp.i515 = getelementptr inbounds nuw i8, ptr %desc.i513, i64 16
  %dtor.i516 = load ptr, ptr %dtorp.i515, align 8
  %1278 = icmp eq ptr %dtor.i516, null
  br i1 %1278, label %skip_dtor.i509, label %call_dtor.i517

call_dtor.i517:                                   ; preds = %read_dtor.i514
  tail call void %dtor.i516(ptr nonnull %1272)
  br label %skip_dtor.i509

skip_dtor.i509:                                   ; preds = %call_dtor.i517, %read_dtor.i514, %lookup_desc.i510, %do_free.i506
  tail call void @free(ptr %hdr.i503)
  br label %bucle_arc_release.exit518

bucle_arc_release.exit518:                        ; preds = %bucle_arc_release.exit501, %do_release.i502, %skip_dtor.i509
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
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.104, i64 noundef %0) #26
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_f64_noeol(double noundef %0) local_unnamed_addr #3 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %0) #26
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_bool_noeol(i1 noundef zeroext %0) local_unnamed_addr #3 {
  %2 = select i1 %0, ptr @.str.3, ptr @.str.4
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.122, ptr noundef nonnull %2) #26
  ret void
}

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #4

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @buchar_linalg_extent_error(ptr noundef %0, ptr noundef %1, i64 noundef %2, i64 noundef %3) local_unnamed_addr #5 {
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.122, ptr noundef nonnull @.str.2.100) #26
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.122, ptr noundef %0) #26
  %7 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.122, ptr noundef nonnull @.str.17) #26
  %8 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.122, ptr noundef %1) #26
  %9 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.122, ptr noundef nonnull @.str.18) #26
  %10 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.104, i64 noundef %3) #26
  %11 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.122, ptr noundef nonnull @.str.19) #26
  %12 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.104, i64 noundef %2) #26
  %putchar = tail call i32 @putchar(i32 10)
  tail call void @exit(i32 noundef 1) #27
  unreachable
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_complex_noeol(double noundef %0, double noundef %1) local_unnamed_addr #3 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %0) #26
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %1) #26
  %putchar = tail call i32 @putchar(i32 105)
  ret void
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.sqrt.f64(double) #6

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.fabs.f64(double) #6

; Function Attrs: nounwind uwtable
define internal void @buchar_dynarray_arc_destructor(ptr noundef readonly captures(none) %0) #7 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %3 = load ptr, ptr %2, align 8, !tbaa !56
  %4 = load ptr, ptr %0, align 8, !tbaa !30
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %6 = load i64, ptr %5, align 8, !tbaa !57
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
  tail call void %3(i64 2, ptr %slot.i) #26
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.46) #26
  unreachable

19:                                               ; preds = %bucle_arc_alloc.exit
  store ptr null, ptr %payload.i, align 8, !tbaa !30
  %20 = icmp slt i64 %0, 0
  br i1 %20, label %21, label %22

21:                                               ; preds = %19
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.46, i64 noundef %0) #26
  unreachable

22:                                               ; preds = %19
  %23 = icmp samesign ugt i64 %0, 2305843009213693951
  br i1 %23, label %24, label %25

24:                                               ; preds = %22
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.46, i64 noundef %0) #26
  unreachable

25:                                               ; preds = %22
  %26 = tail call i64 @llvm.umax.i64(i64 %0, i64 1)
  %27 = tail call ptr @calloc(i64 noundef %26, i64 noundef 8) #28
  %28 = icmp eq ptr %27, null
  br i1 %28, label %29, label %30

29:                                               ; preds = %25
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.46) #26
  unreachable

30:                                               ; preds = %25
  %31 = getelementptr i8, ptr %hdr.i, i64 24
  store ptr %27, ptr %31, align 8, !tbaa !24
  %32 = getelementptr i8, ptr %hdr.i, i64 32
  store i64 %0, ptr %32, align 8, !tbaa !58
  %33 = getelementptr i8, ptr %hdr.i, i64 40
  store i64 0, ptr %33, align 8, !tbaa !57
  %34 = getelementptr i8, ptr %hdr.i, i64 48
  store i64 %1, ptr %34, align 8, !tbaa !31
  %35 = getelementptr i8, ptr %hdr.i, i64 56
  store ptr null, ptr %35, align 8, !tbaa !56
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
  %3 = load i64, ptr %2, align 8, !tbaa !58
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
  br i1 %40, label %41, label %12, !llvm.loop !59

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
  br i1 %56, label %.loopexit, label %47, !llvm.loop !60

.loopexit:                                        ; preds = %47, %41, %1
  %57 = phi i64 [ 1, %1 ], [ %38, %41 ], [ %53, %47 ]
  %58 = load ptr, ptr %0, align 8, !tbaa !30
  tail call void @free(ptr noundef %58)
  %59 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %60 = load i64, ptr %59, align 8, !tbaa !31
  %61 = icmp slt i64 %57, 0
  br i1 %61, label %62, label %63

62:                                               ; preds = %.loopexit
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.46, i64 noundef %57) #26
  unreachable

63:                                               ; preds = %.loopexit
  %64 = icmp eq i64 %60, 0
  br i1 %64, label %69, label %65

65:                                               ; preds = %63
  %66 = tail call { i64, i1 } @llvm.umul.with.overflow.i64(i64 %60, i64 %57)
  %67 = extractvalue { i64, i1 } %66, 1
  br i1 %67, label %68, label %69

68:                                               ; preds = %65
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.46, i64 noundef %57) #26
  unreachable

69:                                               ; preds = %65, %63
  %70 = tail call i64 @llvm.umax.i64(i64 %57, i64 1)
  %71 = tail call i64 @llvm.umax.i64(i64 %60, i64 1)
  %72 = tail call ptr @calloc(i64 noundef %70, i64 noundef %71) #28
  %73 = icmp eq ptr %72, null
  br i1 %73, label %74, label %75

74:                                               ; preds = %69
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.46) #26
  unreachable

75:                                               ; preds = %69
  store ptr %72, ptr %0, align 8, !tbaa !30
  %76 = getelementptr inbounds nuw i8, ptr %0, i64 24
  store i64 %57, ptr %76, align 8, !tbaa !57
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
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.122, ptr noundef nonnull @.str.2.48) #26
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.104, i64 noundef %0) #26
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.122, ptr noundef nonnull @.str.3.49) #26
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.104, i64 noundef %1) #26
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #27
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
define dso_local void @buchar_linalg_matvec_c128(ptr noundef writeonly captures(none) %0, ptr noundef readonly captures(none) %1, i64 noundef %2, ptr noundef readonly captures(none) %3, i64 noundef %4, i64 noundef %5, i64 noundef %6) local_unnamed_addr #20 {
  %8 = icmp sgt i64 %5, 0
  br i1 %8, label %9, label %.loopexit4

9:                                                ; preds = %7
  %10 = icmp sgt i64 %6, 0
  br label %11

11:                                               ; preds = %9, %.loopexit
  %12 = phi i64 [ 0, %9 ], [ %17, %.loopexit ]
  br i1 %10, label %13, label %.loopexit

13:                                               ; preds = %11
  %14 = mul i64 %12, %6
  br label %19

.loopexit4:                                       ; preds = %.loopexit, %7
  ret void

.loopexit:                                        ; preds = %50, %11
  %15 = phi <2 x double> [ zeroinitializer, %11 ], [ %62, %50 ]
  %16 = getelementptr inbounds nuw { double, double }, ptr %0, i64 %12
  store <2 x double> %15, ptr %16, align 8, !tbaa !32
  %17 = add nuw nsw i64 %12, 1
  %18 = icmp eq i64 %17, %5
  br i1 %18, label %.loopexit4, label %11, !llvm.loop !42

19:                                               ; preds = %13, %50
  %20 = phi i64 [ 0, %13 ], [ %63, %50 ]
  %21 = phi <2 x double> [ zeroinitializer, %13 ], [ %62, %50 ]
  %22 = add i64 %20, %14
  switch i64 %2, label %31 [
    i64 2, label %23
    i64 1, label %28
  ]

23:                                               ; preds = %19
  %24 = getelementptr inbounds { double, double }, ptr %1, i64 %22
  %25 = load double, ptr %24, align 8, !tbaa !32
  %26 = getelementptr inbounds nuw i8, ptr %24, i64 8
  %27 = load double, ptr %26, align 8, !tbaa !32
  br label %35

28:                                               ; preds = %19
  %29 = getelementptr inbounds double, ptr %1, i64 %22
  %30 = load double, ptr %29, align 8, !tbaa !32, !noalias !62
  br label %35

31:                                               ; preds = %19
  %32 = getelementptr inbounds i64, ptr %1, i64 %22
  %33 = load i64, ptr %32, align 8, !tbaa !29, !noalias !62
  %34 = sitofp i64 %33 to double
  br label %35

35:                                               ; preds = %23, %28, %31
  %36 = phi double [ 0.000000e+00, %31 ], [ %27, %23 ], [ 0.000000e+00, %28 ]
  %37 = phi double [ %34, %31 ], [ %25, %23 ], [ %30, %28 ]
  switch i64 %4, label %45 [
    i64 2, label %38
    i64 1, label %41
  ]

38:                                               ; preds = %35
  %39 = getelementptr inbounds nuw { double, double }, ptr %3, i64 %20
  %40 = load <2 x double>, ptr %39, align 8, !tbaa !32
  br label %50

41:                                               ; preds = %35
  %42 = getelementptr inbounds nuw double, ptr %3, i64 %20
  %43 = load double, ptr %42, align 8, !tbaa !32, !noalias !65
  %44 = insertelement <2 x double> <double poison, double 0.000000e+00>, double %43, i64 0
  br label %50

45:                                               ; preds = %35
  %46 = getelementptr inbounds nuw i64, ptr %3, i64 %20
  %47 = load i64, ptr %46, align 8, !tbaa !29, !noalias !65
  %48 = sitofp i64 %47 to double
  %49 = insertelement <2 x double> <double poison, double 0.000000e+00>, double %48, i64 0
  br label %50

50:                                               ; preds = %38, %41, %45
  %51 = phi <2 x double> [ %49, %45 ], [ %40, %38 ], [ %44, %41 ]
  %52 = insertelement <2 x double> poison, double %37, i64 0
  %53 = shufflevector <2 x double> %52, <2 x double> poison, <2 x i32> zeroinitializer
  %54 = fmul <2 x double> %53, %51
  %55 = insertelement <2 x double> poison, double %36, i64 0
  %56 = shufflevector <2 x double> %55, <2 x double> poison, <2 x i32> zeroinitializer
  %57 = shufflevector <2 x double> %51, <2 x double> poison, <2 x i32> <i32 1, i32 0>
  %58 = fmul <2 x double> %56, %57
  %59 = fsub <2 x double> %54, %58
  %60 = fadd <2 x double> %54, %58
  %61 = shufflevector <2 x double> %59, <2 x double> %60, <2 x i32> <i32 0, i32 3>
  %62 = fadd <2 x double> %21, %61
  %63 = add nuw nsw i64 %20, 1
  %64 = icmp eq i64 %63, %6
  br i1 %64, label %.loopexit, label %19, !llvm.loop !46
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @buchar_linalg_matmul_c128(ptr noundef writeonly captures(none) %0, ptr noundef readonly captures(none) %1, i64 noundef %2, ptr noundef readonly captures(none) %3, i64 noundef %4, i64 noundef %5, i64 noundef %6, i64 noundef %7) local_unnamed_addr #20 {
  %9 = icmp sgt i64 %5, 0
  br i1 %9, label %10, label %.loopexit6

10:                                               ; preds = %8
  %11 = icmp sgt i64 %7, 0
  %12 = icmp sgt i64 %6, 0
  br label %13

13:                                               ; preds = %10, %.loopexit5
  %14 = phi i64 [ 0, %10 ], [ %21, %.loopexit5 ]
  br i1 %11, label %15, label %.loopexit5

15:                                               ; preds = %13
  %16 = mul i64 %14, %6
  %17 = mul i64 %14, %7
  %18 = getelementptr { double, double }, ptr %0, i64 %17
  br label %19

.loopexit6:                                       ; preds = %.loopexit5, %8
  ret void

19:                                               ; preds = %15, %.loopexit
  %20 = phi i64 [ 0, %15 ], [ %25, %.loopexit ]
  br i1 %12, label %.preheader, label %.loopexit

.loopexit5:                                       ; preds = %.loopexit, %13
  %21 = add nuw nsw i64 %14, 1
  %22 = icmp eq i64 %21, %5
  br i1 %22, label %.loopexit6, label %13, !llvm.loop !47

.loopexit:                                        ; preds = %59, %19
  %23 = phi <2 x double> [ zeroinitializer, %19 ], [ %71, %59 ]
  %24 = getelementptr { double, double }, ptr %18, i64 %20
  store <2 x double> %23, ptr %24, align 8, !tbaa !32
  %25 = add nuw nsw i64 %20, 1
  %26 = icmp eq i64 %25, %7
  br i1 %26, label %.loopexit5, label %19, !llvm.loop !48

.preheader:                                       ; preds = %19, %59
  %27 = phi i64 [ %72, %59 ], [ 0, %19 ]
  %28 = phi <2 x double> [ %71, %59 ], [ zeroinitializer, %19 ]
  %29 = add i64 %27, %16
  switch i64 %2, label %38 [
    i64 2, label %30
    i64 1, label %35
  ]

30:                                               ; preds = %.preheader
  %31 = getelementptr inbounds { double, double }, ptr %1, i64 %29
  %32 = load double, ptr %31, align 8, !tbaa !32
  %33 = getelementptr inbounds nuw i8, ptr %31, i64 8
  %34 = load double, ptr %33, align 8, !tbaa !32
  br label %42

35:                                               ; preds = %.preheader
  %36 = getelementptr inbounds double, ptr %1, i64 %29
  %37 = load double, ptr %36, align 8, !tbaa !32, !noalias !68
  br label %42

38:                                               ; preds = %.preheader
  %39 = getelementptr inbounds i64, ptr %1, i64 %29
  %40 = load i64, ptr %39, align 8, !tbaa !29, !noalias !68
  %41 = sitofp i64 %40 to double
  br label %42

42:                                               ; preds = %30, %35, %38
  %43 = phi double [ 0.000000e+00, %38 ], [ %34, %30 ], [ 0.000000e+00, %35 ]
  %44 = phi double [ %41, %38 ], [ %32, %30 ], [ %37, %35 ]
  %45 = mul i64 %27, %7
  %46 = add i64 %45, %20
  switch i64 %4, label %54 [
    i64 2, label %47
    i64 1, label %50
  ]

47:                                               ; preds = %42
  %48 = getelementptr inbounds { double, double }, ptr %3, i64 %46
  %49 = load <2 x double>, ptr %48, align 8, !tbaa !32
  br label %59

50:                                               ; preds = %42
  %51 = getelementptr inbounds double, ptr %3, i64 %46
  %52 = load double, ptr %51, align 8, !tbaa !32, !noalias !71
  %53 = insertelement <2 x double> <double poison, double 0.000000e+00>, double %52, i64 0
  br label %59

54:                                               ; preds = %42
  %55 = getelementptr inbounds i64, ptr %3, i64 %46
  %56 = load i64, ptr %55, align 8, !tbaa !29, !noalias !71
  %57 = sitofp i64 %56 to double
  %58 = insertelement <2 x double> <double poison, double 0.000000e+00>, double %57, i64 0
  br label %59

59:                                               ; preds = %47, %50, %54
  %60 = phi <2 x double> [ %58, %54 ], [ %49, %47 ], [ %53, %50 ]
  %61 = insertelement <2 x double> poison, double %44, i64 0
  %62 = shufflevector <2 x double> %61, <2 x double> poison, <2 x i32> zeroinitializer
  %63 = fmul <2 x double> %62, %60
  %64 = insertelement <2 x double> poison, double %43, i64 0
  %65 = shufflevector <2 x double> %64, <2 x double> poison, <2 x i32> zeroinitializer
  %66 = shufflevector <2 x double> %60, <2 x double> poison, <2 x i32> <i32 1, i32 0>
  %67 = fmul <2 x double> %65, %66
  %68 = fsub <2 x double> %63, %67
  %69 = fadd <2 x double> %63, %67
  %70 = shufflevector <2 x double> %68, <2 x double> %69, <2 x i32> <i32 0, i32 3>
  %71 = fadd <2 x double> %28, %70
  %72 = add nuw nsw i64 %27, 1
  %73 = icmp eq i64 %72, %6
  br i1 %73, label %.loopexit, label %.preheader, !llvm.loop !52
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
  %21 = load double, ptr %20, align 8, !tbaa !32, !noalias !74
  br label %26

22:                                               ; preds = %.preheader
  %23 = getelementptr inbounds i64, ptr %1, i64 %13
  %24 = load i64, ptr %23, align 8, !tbaa !29, !noalias !74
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
  %37 = load double, ptr %36, align 8, !tbaa !32, !noalias !77
  br label %42

38:                                               ; preds = %26
  %39 = getelementptr inbounds i64, ptr %4, i64 %29
  %40 = load i64, ptr %39, align 8, !tbaa !29, !noalias !77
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
  br i1 %55, label %.loopexit, label %.preheader, !llvm.loop !34
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: read) uwtable
define dso_local double @buchar_linalg_norm_c128(ptr noundef readonly captures(none) %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #21 {
  %4 = icmp sgt i64 %2, 0
  br i1 %4, label %.preheader, label %.thread8

.preheader:                                       ; preds = %3
  %5 = load double, ptr %0, align 8, !tbaa !32
  %6 = tail call double @llvm.fabs.f64(double %5)
  %7 = fcmp uno double %5, 0.000000e+00
  br i1 %7, label %.thread8, label %.lr.ph

.lr.ph:                                           ; preds = %.preheader, %.backedge
  %8 = phi double [ %63, %.backedge ], [ %6, %.preheader ]
  %.pn = phi ptr [ %61, %.backedge ], [ %0, %.preheader ]
  %9 = phi double [ %62, %.backedge ], [ %5, %.preheader ]
  %10 = phi double [ %.be13, %.backedge ], [ 0.000000e+00, %.preheader ]
  %11 = phi i32 [ %.be12, %.backedge ], [ 0, %.preheader ]
  %12 = phi i32 [ %.be11, %.backedge ], [ 0, %.preheader ]
  %13 = phi i64 [ %.be10, %.backedge ], [ 0, %.preheader ]
  %14 = phi double [ %.be9, %.backedge ], [ 1.000000e+00, %.preheader ]
  %15 = phi double [ %.be, %.backedge ], [ 0.000000e+00, %.preheader ]
  %.in = getelementptr inbounds nuw i8, ptr %.pn, i64 8
  %16 = load double, ptr %.in, align 8, !tbaa !32
  %17 = fcmp une double %8, 0x7FF0000000000000
  br i1 %17, label %18, label %31

18:                                               ; preds = %.lr.ph
  %19 = fcmp oeq double %9, 0.000000e+00
  br i1 %19, label %31, label %20

20:                                               ; preds = %18
  %21 = fcmp olt double %15, %8
  br i1 %21, label %22, label %27

22:                                               ; preds = %20
  %23 = fdiv double %15, %8
  %24 = fmul double %14, %23
  %25 = fmul double %23, %24
  %26 = fadd double %25, 1.000000e+00
  br label %31

27:                                               ; preds = %20
  %28 = fdiv double %8, %15
  %29 = fmul double %28, %28
  %30 = fadd double %14, %29
  br label %31

31:                                               ; preds = %18, %.lr.ph, %27, %22
  %32 = phi double [ %10, %22 ], [ %10, %27 ], [ 0x7FF0000000000000, %.lr.ph ], [ %10, %18 ]
  %33 = phi i32 [ 1, %22 ], [ 1, %27 ], [ %11, %.lr.ph ], [ %11, %18 ]
  %34 = phi i32 [ %12, %22 ], [ %12, %27 ], [ 1, %.lr.ph ], [ %12, %18 ]
  %35 = phi double [ %26, %22 ], [ %30, %27 ], [ %14, %.lr.ph ], [ %14, %18 ]
  %36 = phi double [ %8, %22 ], [ %15, %27 ], [ %15, %.lr.ph ], [ %15, %18 ]
  %37 = tail call double @llvm.fabs.f64(double %16)
  %38 = fcmp uno double %16, 0.000000e+00
  br i1 %38, label %.thread8, label %39

39:                                               ; preds = %31
  %40 = fcmp une double %37, 0x7FF0000000000000
  br i1 %40, label %41, label %.thread

41:                                               ; preds = %39
  %42 = fcmp oeq double %16, 0.000000e+00
  br i1 %42, label %54, label %43

43:                                               ; preds = %41
  %44 = fcmp olt double %36, %37
  br i1 %44, label %49, label %45

45:                                               ; preds = %43
  %46 = fdiv double %37, %36
  %47 = fmul double %46, %46
  %48 = fadd double %35, %47
  br label %54

49:                                               ; preds = %43
  %50 = fdiv double %36, %37
  %51 = fmul double %35, %50
  %52 = fmul double %50, %51
  %53 = fadd double %52, 1.000000e+00
  br label %54

54:                                               ; preds = %49, %45, %41
  %55 = phi i32 [ 1, %49 ], [ 1, %45 ], [ %33, %41 ]
  %56 = phi double [ %53, %49 ], [ %48, %45 ], [ %35, %41 ]
  %57 = phi double [ %37, %49 ], [ %36, %45 ], [ %36, %41 ]
  %58 = add nuw nsw i64 %13, 1
  %59 = icmp eq i64 %58, %2
  br i1 %59, label %67, label %.backedge

.backedge:                                        ; preds = %54, %.thread
  %.be = phi double [ %57, %54 ], [ %36, %.thread ]
  %.be9 = phi double [ %56, %54 ], [ %35, %.thread ]
  %.be10 = phi i64 [ %58, %54 ], [ %65, %.thread ]
  %.be11 = phi i32 [ %34, %54 ], [ 1, %.thread ]
  %.be12 = phi i32 [ %55, %54 ], [ %33, %.thread ]
  %.be13 = phi double [ %32, %54 ], [ 0x7FF0000000000000, %.thread ]
  %60 = mul i64 %.be10, %1
  %61 = getelementptr inbounds { double, double }, ptr %0, i64 %60
  %62 = load double, ptr %61, align 8, !tbaa !32
  %63 = tail call double @llvm.fabs.f64(double %62)
  %64 = fcmp uno double %62, 0.000000e+00
  br i1 %64, label %.thread8, label %.lr.ph, !llvm.loop !36

.thread:                                          ; preds = %39
  %65 = add nuw nsw i64 %13, 1
  %66 = icmp eq i64 %65, %2
  br i1 %66, label %.thread8, label %.backedge

67:                                               ; preds = %54
  %68 = icmp eq i32 %34, 0
  br i1 %68, label %69, label %.thread8

69:                                               ; preds = %67
  %70 = tail call double @llvm.sqrt.f64(double %56)
  %71 = fmul double %57, %70
  %72 = icmp eq i32 %55, 0
  %73 = select i1 %72, double 0.000000e+00, double %71
  br label %.thread8

.thread8:                                         ; preds = %31, %.backedge, %.thread, %.preheader, %69, %3, %67
  %74 = phi double [ 0.000000e+00, %3 ], [ %32, %67 ], [ %73, %69 ], [ %6, %.preheader ], [ %63, %.backedge ], [ %37, %31 ], [ 0x7FF0000000000000, %.thread ]
  ret double %74
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @buchar_linalg_outer_c128(ptr noundef writeonly captures(none) %0, ptr noundef readonly captures(none) %1, i64 noundef %2, i64 noundef %3, ptr noundef readonly captures(none) %4, i64 noundef %5, i64 noundef %6, i64 noundef %7, i64 noundef %8) local_unnamed_addr #20 {
  %10 = icmp sgt i64 %7, 0
  br i1 %10, label %11, label %.loopexit4

11:                                               ; preds = %9
  %12 = icmp sgt i64 %8, 0
  br label %13

13:                                               ; preds = %11, %.loopexit
  %14 = phi i64 [ 0, %11 ], [ %22, %.loopexit ]
  br i1 %12, label %15, label %.loopexit

15:                                               ; preds = %13
  %16 = mul i64 %14, %8
  %17 = getelementptr { double, double }, ptr %0, i64 %16
  %18 = mul i64 %14, %2
  %19 = getelementptr inbounds double, ptr %1, i64 %18
  %20 = getelementptr inbounds { double, double }, ptr %1, i64 %18
  %21 = getelementptr inbounds nuw i8, ptr %20, i64 8
  br label %24

.loopexit4:                                       ; preds = %.loopexit, %9
  ret void

.loopexit:                                        ; preds = %51, %13
  %22 = add nuw nsw i64 %14, 1
  %23 = icmp eq i64 %22, %7
  br i1 %23, label %.loopexit4, label %13, !llvm.loop !37

24:                                               ; preds = %15, %51
  %25 = phi i64 [ 0, %15 ], [ %61, %51 ]
  %26 = getelementptr { double, double }, ptr %17, i64 %25
  switch i64 %3, label %32 [
    i64 2, label %27
    i64 1, label %30
  ]

27:                                               ; preds = %24
  %28 = load double, ptr %20, align 8, !tbaa !32
  %29 = load double, ptr %21, align 8, !tbaa !32
  br label %35

30:                                               ; preds = %24
  %31 = load double, ptr %19, align 8, !tbaa !32, !noalias !80
  br label %35

32:                                               ; preds = %24
  %33 = load i64, ptr %19, align 8, !tbaa !29, !noalias !80
  %34 = sitofp i64 %33 to double
  br label %35

35:                                               ; preds = %27, %30, %32
  %36 = phi double [ 0.000000e+00, %32 ], [ %29, %27 ], [ 0.000000e+00, %30 ]
  %37 = phi double [ %34, %32 ], [ %28, %27 ], [ %31, %30 ]
  %38 = mul i64 %25, %5
  switch i64 %6, label %47 [
    i64 2, label %39
    i64 1, label %44
  ]

39:                                               ; preds = %35
  %40 = getelementptr inbounds { double, double }, ptr %4, i64 %38
  %41 = load double, ptr %40, align 8, !tbaa !32
  %42 = getelementptr inbounds nuw i8, ptr %40, i64 8
  %43 = load double, ptr %42, align 8, !tbaa !32
  br label %51

44:                                               ; preds = %35
  %45 = getelementptr inbounds double, ptr %4, i64 %38
  %46 = load double, ptr %45, align 8, !tbaa !32, !noalias !83
  br label %51

47:                                               ; preds = %35
  %48 = getelementptr inbounds i64, ptr %4, i64 %38
  %49 = load i64, ptr %48, align 8, !tbaa !29, !noalias !83
  %50 = sitofp i64 %49 to double
  br label %51

51:                                               ; preds = %39, %44, %47
  %52 = phi double [ 0.000000e+00, %47 ], [ %43, %39 ], [ 0.000000e+00, %44 ]
  %53 = phi double [ %50, %47 ], [ %41, %39 ], [ %46, %44 ]
  %54 = fmul double %37, %53
  %55 = fmul double %36, %52
  %56 = fsub double %54, %55
  %57 = fmul double %37, %52
  %58 = fmul double %36, %53
  %59 = fadd double %57, %58
  store double %56, ptr %26, align 8, !tbaa !32
  %60 = getelementptr inbounds nuw i8, ptr %26, i64 8
  store double %59, ptr %60, align 8, !tbaa !32
  %61 = add nuw nsw i64 %25, 1
  %62 = icmp eq i64 %61, %8
  br i1 %62, label %.loopexit, label %24, !llvm.loop !38
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @buchar_linalg_transpose_c128(ptr noundef writeonly captures(none) %0, ptr noundef readonly captures(none) %1, i64 noundef %2, i64 noundef %3, i64 noundef %4) local_unnamed_addr #20 {
  %6 = icmp sgt i64 %3, 0
  br i1 %6, label %7, label %.loopexit

7:                                                ; preds = %5
  %8 = icmp sgt i64 %2, 0
  %9 = icmp eq i64 %4, 0
  %10 = and i64 %2, 1
  %11 = icmp eq i64 %2, 1
  %12 = and i64 %2, 9223372036854775806
  %13 = icmp eq i64 %10, 0
  %14 = icmp ne i64 %10, 0
  %15 = mul i64 %12, %3
  br label %16

16:                                               ; preds = %7, %33
  %17 = phi i64 [ 0, %7 ], [ %34, %33 ]
  %18 = getelementptr { double, double }, ptr %1, i64 %17
  br i1 %8, label %19, label %33

19:                                               ; preds = %16
  %20 = mul i64 %17, %2
  %21 = getelementptr { double, double }, ptr %0, i64 %20
  br i1 %11, label %23, label %.preheader

.loopexit:                                        ; preds = %33, %5
  ret void

22:                                               ; preds = %60
  br i1 %13, label %33, label %23

23:                                               ; preds = %22, %19
  tail call void @llvm.assume(i1 %14)
  %24 = getelementptr { double, double }, ptr %21, i64 %12
  %25 = getelementptr { double, double }, ptr %18, i64 %15
  br i1 %9, label %32, label %26

26:                                               ; preds = %23
  %27 = load double, ptr %25, align 8, !tbaa !32
  %28 = getelementptr inbounds nuw i8, ptr %25, i64 8
  %29 = load double, ptr %28, align 8, !tbaa !32
  %30 = fneg double %29
  store double %27, ptr %24, align 8, !tbaa !32
  %31 = getelementptr inbounds nuw i8, ptr %24, i64 8
  store double %30, ptr %31, align 8, !tbaa !32
  br label %33

32:                                               ; preds = %23
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %24, ptr noundef nonnull align 8 dereferenceable(16) %25, i64 16, i1 false), !tbaa.struct !39
  br label %33

33:                                               ; preds = %22, %32, %26, %16
  %34 = add nuw nsw i64 %17, 1
  %35 = icmp eq i64 %34, %3
  br i1 %35, label %.loopexit, label %16, !llvm.loop !40

.preheader:                                       ; preds = %19, %60
  %36 = phi i64 [ %61, %60 ], [ 0, %19 ]
  %37 = getelementptr { double, double }, ptr %21, i64 %36
  %38 = mul i64 %36, %3
  %39 = getelementptr { double, double }, ptr %18, i64 %38
  br i1 %9, label %55, label %40

40:                                               ; preds = %.preheader
  %41 = load double, ptr %39, align 8, !tbaa !32
  %42 = getelementptr inbounds nuw i8, ptr %39, i64 8
  %43 = load double, ptr %42, align 8, !tbaa !32
  %44 = fneg double %43
  store double %41, ptr %37, align 8, !tbaa !32
  %45 = getelementptr inbounds nuw i8, ptr %37, i64 8
  store double %44, ptr %45, align 8, !tbaa !32
  %46 = or disjoint i64 %36, 1
  %47 = getelementptr { double, double }, ptr %21, i64 %46
  %48 = mul i64 %46, %3
  %49 = getelementptr { double, double }, ptr %18, i64 %48
  %50 = load double, ptr %49, align 8, !tbaa !32
  %51 = getelementptr inbounds nuw i8, ptr %49, i64 8
  %52 = load double, ptr %51, align 8, !tbaa !32
  %53 = fneg double %52
  store double %50, ptr %47, align 8, !tbaa !32
  %54 = getelementptr inbounds nuw i8, ptr %47, i64 8
  store double %53, ptr %54, align 8, !tbaa !32
  br label %60

55:                                               ; preds = %.preheader
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %37, ptr noundef nonnull align 8 dereferenceable(16) %39, i64 16, i1 false), !tbaa.struct !39
  %56 = or disjoint i64 %36, 1
  %57 = getelementptr { double, double }, ptr %21, i64 %56
  %58 = mul i64 %56, %3
  %59 = getelementptr { double, double }, ptr %18, i64 %58
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %57, ptr noundef nonnull align 8 dereferenceable(16) %59, i64 16, i1 false), !tbaa.struct !39
  br label %60

60:                                               ; preds = %55, %40
  %61 = add nuw i64 %36, 2
  %62 = icmp eq i64 %61, %12
  br i1 %62, label %22, label %.preheader, !llvm.loop !41
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #5 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.122, ptr noundef nonnull @.str.98) #26
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.122, ptr noundef %0) #26
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.140)
  tail call void @exit(i32 noundef 1) #27
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #5 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.122, ptr noundef nonnull @.str.2.100) #26
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.122, ptr noundef %0) #26
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.122, ptr noundef nonnull @.str.3.101) #26
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.104, i64 noundef %1) #26
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.141)
  tail call void @exit(i32 noundef 1) #27
  unreachable
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define ptr @bucle_arc_retain(ptr returned captures(address_is_null, ret: address, provenance) %0) local_unnamed_addr #22 {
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
define internal void @buchar_string_arc_destructor(ptr noundef readonly captures(none) %0) #23 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !86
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.109) #26
  unreachable

19:                                               ; preds = %bucle_arc_alloc.exit.i
  %20 = getelementptr i8, ptr %hdr.i.i, i64 24
  store i64 %1, ptr %20, align 8, !tbaa !89
  %21 = add i64 %1, 1
  %22 = icmp slt i64 %21, 0
  br i1 %22, label %23, label %24

23:                                               ; preds = %19
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.109, i64 noundef %21) #26
  unreachable

24:                                               ; preds = %19
  %25 = tail call i64 @llvm.umax.i64(i64 %21, i64 1)
  %26 = tail call ptr @malloc(i64 noundef %25) #29
  %27 = icmp eq ptr %26, null
  br i1 %27, label %28, label %buchar_string_alloc.exit

28:                                               ; preds = %24
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.109) #26
  unreachable

buchar_string_alloc.exit:                         ; preds = %24
  %29 = getelementptr i8, ptr %hdr.i.i, i64 32
  store ptr %26, ptr %29, align 8, !tbaa !86
  store i8 0, ptr %26, align 1, !tbaa !90
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %26, ptr align 1 %0, i64 %1, i1 false)
  %30 = getelementptr inbounds i8, ptr %26, i64 %1
  store i8 0, ptr %30, align 1, !tbaa !90
  store i64 %1, ptr %payload.i.i, align 8, !tbaa !91
  ret ptr %payload.i.i
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i64 0, 2) i64 @buchar_string_eq(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #24 {
  %3 = load i64, ptr %0, align 8, !tbaa !91
  %4 = load i64, ptr %1, align 8, !tbaa !91
  %5 = icmp eq i64 %3, %4
  br i1 %5, label %6, label %14

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %8 = load ptr, ptr %7, align 8, !tbaa !86
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %10 = load ptr, ptr %9, align 8, !tbaa !86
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
  %3 = load ptr, ptr %2, align 8, !tbaa !86
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.122, ptr noundef %3) #26
  ret void
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i64 0, 2) i64 @buchar_variant_eq(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #24 {
  %3 = load i64, ptr %0, align 8, !tbaa !92
  %4 = load i64, ptr %1, align 8, !tbaa !92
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
  %38 = load i64, ptr %34, align 8, !tbaa !91
  %39 = load i64, ptr %37, align 8, !tbaa !91
  %40 = icmp eq i64 %38, %39
  br i1 %40, label %41, label %buchar_string_eq.exit

41:                                               ; preds = %31
  %42 = getelementptr inbounds nuw i8, ptr %34, i64 16
  %43 = load ptr, ptr %42, align 8, !tbaa !86
  %44 = getelementptr inbounds nuw i8, ptr %37, i64 16
  %45 = load ptr, ptr %44, align 8, !tbaa !86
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
attributes #21 = { nofree norecurse nosync nounwind memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #22 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable }
attributes #23 = { mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #24 = { mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #25 = { nofree nounwind }
attributes #26 = { nounwind }
attributes #27 = { cold noreturn nounwind }
attributes #28 = { allocsize(0,1) }
attributes #29 = { allocsize(0) }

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
!34 = distinct !{!34, !35}
!35 = !{!"llvm.loop.mustprogress"}
!36 = distinct !{!36, !35}
!37 = distinct !{!37, !35}
!38 = distinct !{!38, !35}
!39 = !{i64 0, i64 8, !32, i64 8, i64 8, !32}
!40 = distinct !{!40, !35}
!41 = distinct !{!41, !35}
!42 = distinct !{!42, !35}
!43 = !{!44}
!44 = distinct !{!44, !45, !"buchar_linalg_load_number: argument 0"}
!45 = distinct !{!45, !"buchar_linalg_load_number"}
!46 = distinct !{!46, !35}
!47 = distinct !{!47, !35}
!48 = distinct !{!48, !35}
!49 = !{!50}
!50 = distinct !{!50, !51, !"buchar_linalg_load_number: argument 0"}
!51 = distinct !{!51, !"buchar_linalg_load_number"}
!52 = distinct !{!52, !35}
!53 = !{!54}
!54 = distinct !{!54, !55, !"buchar_linalg_load_number: argument 0"}
!55 = distinct !{!55, !"buchar_linalg_load_number"}
!56 = !{!25, !26, i64 40}
!57 = !{!25, !28, i64 24}
!58 = !{!25, !28, i64 16}
!59 = distinct !{!59, !35}
!60 = distinct !{!60, !61}
!61 = !{!"llvm.loop.unroll.disable"}
!62 = !{!63}
!63 = distinct !{!63, !64, !"buchar_linalg_load_number: argument 0"}
!64 = distinct !{!64, !"buchar_linalg_load_number"}
!65 = !{!66}
!66 = distinct !{!66, !67, !"buchar_linalg_load_number: argument 0"}
!67 = distinct !{!67, !"buchar_linalg_load_number"}
!68 = !{!69}
!69 = distinct !{!69, !70, !"buchar_linalg_load_number: argument 0"}
!70 = distinct !{!70, !"buchar_linalg_load_number"}
!71 = !{!72}
!72 = distinct !{!72, !73, !"buchar_linalg_load_number: argument 0"}
!73 = distinct !{!73, !"buchar_linalg_load_number"}
!74 = !{!75}
!75 = distinct !{!75, !76, !"buchar_linalg_load_number: argument 0"}
!76 = distinct !{!76, !"buchar_linalg_load_number"}
!77 = !{!78}
!78 = distinct !{!78, !79, !"buchar_linalg_load_number: argument 0"}
!79 = distinct !{!79, !"buchar_linalg_load_number"}
!80 = !{!81}
!81 = distinct !{!81, !82, !"buchar_linalg_load_number: argument 0"}
!82 = distinct !{!82, !"buchar_linalg_load_number"}
!83 = !{!84}
!84 = distinct !{!84, !85, !"buchar_linalg_load_number: argument 0"}
!85 = distinct !{!85, !"buchar_linalg_load_number"}
!86 = !{!87, !88, i64 16}
!87 = !{!"BucleString", !28, i64 0, !28, i64 8, !88, i64 16}
!88 = !{!"p1 omnipotent char", !26, i64 0}
!89 = !{!87, !28, i64 8}
!90 = !{!17, !17, i64 0}
!91 = !{!87, !28, i64 0}
!92 = !{!93, !28, i64 0}
!93 = !{!"BucharVariant", !28, i64 0, !17, i64 8}
