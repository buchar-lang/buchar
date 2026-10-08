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
@.str.lit.62 = private unnamed_addr constant [4 x i8] c"dot\00", align 1
@.str.lit.63 = private unnamed_addr constant [15 x i8] c"second operand\00", align 1
@.str.lit.415 = private unnamed_addr constant [2 x i8] c"*\00", align 1
@.str.lit.416 = private unnamed_addr constant [39 x i8] c"contracted extent of the right operand\00", align 1
@.str.3 = private unnamed_addr constant [5 x i8] c"true\00", align 1
@.str.4 = private unnamed_addr constant [6 x i8] c"false\00", align 1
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
@.str.94 = private unnamed_addr constant [34 x i8] c"runtime error: out of memory in '\00", align 1
@.str.2.96 = private unnamed_addr constant [17 x i8] c"runtime error: '\00", align 1
@.str.3.97 = private unnamed_addr constant [15 x i8] c"' cannot hold \00", align 1
@.str.6.100 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@kBucharStringTypeId = internal unnamed_addr global i32 0, align 4
@kBucharStringDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str.105, i64 24, ptr @buchar_string_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str.105 = private unnamed_addr constant [7 x i8] c"string\00", align 1
@.str.13.118 = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat
@.bucle_arc_site = private unnamed_addr constant [18 x i8] c"ARC type registry\00", align 1
@str = private unnamed_addr constant [2 x i8] c")\00", align 1
@str.136 = private unnamed_addr constant [2 x i8] c"'\00", align 1
@str.137 = private unnamed_addr constant [10 x i8] c" elements\00", align 1

; Function Attrs: uwtable
define noundef i64 @main() local_unnamed_addr #0 {
entry:
  store ptr null, ptr @__bucle.src.4.left, align 8
  %0 = alloca i64, align 8
  store ptr null, ptr @__bucle.src.5.right, align 8
  %1 = alloca i64, align 8
  store ptr null, ptr @__bucle.src.11.outer_value, align 8
  %2 = alloca [2 x i64], align 8
  store ptr null, ptr @__bucle.src.12.matrix_value, align 8
  %3 = alloca [2 x i64], align 8
  store ptr null, ptr @__bucle.src.10.transposed, align 8
  %4 = alloca [2 x i64], align 8
  store ptr null, ptr @__bucle.src.9.adjointed, align 8
  %5 = alloca [2 x i64], align 8
  store ptr null, ptr @__bucle.src.8.integers, align 8
  %6 = alloca [2 x i64], align 8
  store ptr null, ptr @__bucle.src.12.mixed_vector, align 8
  %7 = alloca i64, align 8
  store ptr null, ptr @__bucle.src.12.mixed_matrix, align 8
  %8 = alloca [2 x i64], align 8
  store ptr null, ptr @__bucle.src.13.vector_matrix, align 8
  %9 = alloca i64, align 8
  store ptr null, ptr @__bucle.src.17.infinity_then_nan, align 8
  %10 = alloca i64, align 8
  store ptr null, ptr @__bucle.src.17.nan_then_infinity, align 8
  %11 = alloca i64, align 8
  store ptr null, ptr @__bucle.src.12.one_infinity, align 8
  %12 = alloca i64, align 8
  store ptr null, ptr @__bucle.src.6.finite, align 8
  %13 = alloca i64, align 8
  store i64 2, ptr %0, align 8
  %14 = call ptr @buchar_dynarray_new_shaped(i64 1, i64 16, ptr nonnull %0)
  %15 = load ptr, ptr %14, align 8, !tbaa !24
  %16 = getelementptr inbounds nuw i8, ptr %14, i64 24
  store double 1.000000e+00, ptr %15, align 8
  %.repack26 = getelementptr inbounds nuw i8, ptr %15, i64 8
  store double 1.000000e+00, ptr %.repack26, align 8
  %17 = load ptr, ptr %14, align 8, !tbaa !24
  %18 = load i64, ptr %16, align 8, !tbaa !26
  %19 = getelementptr inbounds i8, ptr %17, i64 %18
  store double 2.000000e+00, ptr %19, align 8
  %.repack27 = getelementptr inbounds nuw i8, ptr %19, i64 8
  store double 0.000000e+00, ptr %.repack27, align 8
  store ptr %14, ptr @__bucle.src.4.left, align 8
  store i64 2, ptr %1, align 8
  %20 = call ptr @buchar_dynarray_new_shaped(i64 1, i64 16, ptr nonnull %1)
  %21 = load ptr, ptr %20, align 8, !tbaa !24
  %22 = getelementptr inbounds nuw i8, ptr %20, i64 24
  store double 3.000000e+00, ptr %21, align 8
  %.repack28 = getelementptr inbounds nuw i8, ptr %21, i64 8
  store double 0.000000e+00, ptr %.repack28, align 8
  %23 = load ptr, ptr %20, align 8, !tbaa !24
  %24 = load i64, ptr %22, align 8, !tbaa !26
  %25 = getelementptr inbounds i8, ptr %23, i64 %24
  store double 4.000000e+00, ptr %25, align 8
  %.repack29 = getelementptr inbounds nuw i8, ptr %25, i64 8
  store double -1.000000e+00, ptr %.repack29, align 8
  store ptr %20, ptr @__bucle.src.5.right, align 8
  %26 = load ptr, ptr @__bucle.src.4.left, align 8
  %27 = getelementptr inbounds nuw i8, ptr %26, i64 40
  %28 = load i64, ptr %27, align 8, !tbaa !26
  %29 = getelementptr inbounds nuw i8, ptr %20, i64 40
  %30 = load i64, ptr %29, align 8, !tbaa !26
  %.not = icmp eq i64 %30, %28
  br i1 %.not, label %linalg.extent.ok1, label %linalg.extent.err0

linalg.extent.err0:                               ; preds = %entry
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.62, ptr nonnull @.str.lit.63, i64 %28, i64 %30)
  unreachable

linalg.extent.ok1:                                ; preds = %entry
  %31 = load ptr, ptr %26, align 8, !tbaa !24
  %32 = load ptr, ptr %20, align 8, !tbaa !24
  %33 = icmp sgt i64 %28, 0
  br i1 %33, label %.preheader.i, label %buchar_linalg_dot_c128.exit

.preheader.i:                                     ; preds = %linalg.extent.ok1, %.preheader.i
  %34 = phi i64 [ %53, %.preheader.i ], [ 0, %linalg.extent.ok1 ]
  %35 = phi <2 x double> [ %52, %.preheader.i ], [ zeroinitializer, %linalg.extent.ok1 ]
  %36 = getelementptr inbounds nuw { double, double }, ptr %31, i64 %34
  %37 = getelementptr inbounds nuw i8, ptr %36, i64 8
  %38 = load double, ptr %36, align 8, !tbaa !28
  %39 = load double, ptr %37, align 8, !tbaa !28
  %40 = getelementptr inbounds nuw { double, double }, ptr %32, i64 %34
  %41 = load double, ptr %40, align 8, !tbaa !28
  %42 = getelementptr inbounds nuw i8, ptr %40, i64 8
  %43 = load double, ptr %42, align 8, !tbaa !28
  %44 = fmul double %38, %41
  %45 = fmul double %39, %43
  %46 = fmul double %38, %43
  %47 = fmul double %39, %41
  %48 = fsub double %46, %47
  %49 = fadd double %44, %45
  %50 = insertelement <2 x double> poison, double %49, i64 0
  %51 = insertelement <2 x double> %50, double %48, i64 1
  %52 = fadd <2 x double> %35, %51
  %53 = add nuw nsw i64 %34, 1
  %54 = icmp eq i64 %53, %28
  br i1 %54, label %buchar_linalg_dot_c128.exit.loopexit, label %.preheader.i, !llvm.loop !30

buchar_linalg_dot_c128.exit.loopexit:             ; preds = %.preheader.i
  %55 = extractelement <2 x double> %52, i64 0
  %56 = extractelement <2 x double> %52, i64 1
  br label %buchar_linalg_dot_c128.exit

buchar_linalg_dot_c128.exit:                      ; preds = %buchar_linalg_dot_c128.exit.loopexit, %linalg.extent.ok1
  %.off0 = phi double [ 0.000000e+00, %linalg.extent.ok1 ], [ %55, %buchar_linalg_dot_c128.exit.loopexit ]
  %.off64 = phi double [ 0.000000e+00, %linalg.extent.ok1 ], [ %56, %buchar_linalg_dot_c128.exit.loopexit ]
  %57 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.off0) #24
  %58 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.off64) #24
  %putchar.i = tail call i32 @putchar(i32 105)
  %putchar.i157 = tail call i32 @putchar(i32 10)
  %59 = load ptr, ptr @__bucle.src.4.left, align 8
  %60 = load ptr, ptr @__bucle.src.5.right, align 8
  %61 = getelementptr inbounds nuw i8, ptr %59, i64 40
  %62 = load i64, ptr %61, align 8, !tbaa !26
  %63 = getelementptr inbounds nuw i8, ptr %60, i64 40
  %64 = load i64, ptr %63, align 8, !tbaa !26
  %.not34 = icmp eq i64 %64, %62
  br i1 %.not34, label %linalg.extent.ok3, label %linalg.extent.err2

linalg.extent.err2:                               ; preds = %buchar_linalg_dot_c128.exit
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.415, ptr nonnull @.str.lit.416, i64 %62, i64 %64)
  unreachable

linalg.extent.ok3:                                ; preds = %buchar_linalg_dot_c128.exit
  %65 = load ptr, ptr %59, align 8, !tbaa !24
  %66 = load ptr, ptr %60, align 8, !tbaa !24
  %67 = icmp sgt i64 %62, 0
  br i1 %67, label %.preheader.i158, label %buchar_linalg_dot_c128.exit159

.preheader.i158:                                  ; preds = %linalg.extent.ok3, %.preheader.i158
  %68 = phi i64 [ %87, %.preheader.i158 ], [ 0, %linalg.extent.ok3 ]
  %69 = phi <2 x double> [ %86, %.preheader.i158 ], [ zeroinitializer, %linalg.extent.ok3 ]
  %70 = getelementptr inbounds nuw { double, double }, ptr %65, i64 %68
  %71 = getelementptr inbounds nuw i8, ptr %70, i64 8
  %72 = load double, ptr %70, align 8, !tbaa !28
  %73 = load double, ptr %71, align 8, !tbaa !28
  %74 = getelementptr inbounds nuw { double, double }, ptr %66, i64 %68
  %75 = load double, ptr %74, align 8, !tbaa !28
  %76 = getelementptr inbounds nuw i8, ptr %74, i64 8
  %77 = load double, ptr %76, align 8, !tbaa !28
  %78 = fmul double %72, %75
  %79 = fmul double %73, %77
  %80 = fmul double %72, %77
  %81 = fmul double %73, %75
  %82 = fsub double %80, %81
  %83 = fadd double %78, %79
  %84 = insertelement <2 x double> poison, double %83, i64 0
  %85 = insertelement <2 x double> %84, double %82, i64 1
  %86 = fadd <2 x double> %69, %85
  %87 = add nuw nsw i64 %68, 1
  %88 = icmp eq i64 %87, %62
  br i1 %88, label %buchar_linalg_dot_c128.exit159.loopexit, label %.preheader.i158, !llvm.loop !30

buchar_linalg_dot_c128.exit159.loopexit:          ; preds = %.preheader.i158
  %89 = extractelement <2 x double> %86, i64 0
  %90 = extractelement <2 x double> %86, i64 1
  br label %buchar_linalg_dot_c128.exit159

buchar_linalg_dot_c128.exit159:                   ; preds = %buchar_linalg_dot_c128.exit159.loopexit, %linalg.extent.ok3
  %.off0800 = phi double [ 0.000000e+00, %linalg.extent.ok3 ], [ %89, %buchar_linalg_dot_c128.exit159.loopexit ]
  %.off64801 = phi double [ 0.000000e+00, %linalg.extent.ok3 ], [ %90, %buchar_linalg_dot_c128.exit159.loopexit ]
  %91 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.off0800) #24
  %92 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.off64801) #24
  %putchar.i160 = tail call i32 @putchar(i32 105)
  %putchar.i161 = tail call i32 @putchar(i32 10)
  %93 = load ptr, ptr @__bucle.src.4.left, align 8
  %94 = getelementptr inbounds nuw i8, ptr %93, i64 40
  %95 = load i64, ptr %94, align 8, !tbaa !26
  %96 = load ptr, ptr %93, align 8, !tbaa !24
  %97 = icmp sgt i64 %95, 0
  br i1 %97, label %.preheader.i162, label %buchar_linalg_dot_c128.exit163

.preheader.i162:                                  ; preds = %buchar_linalg_dot_c128.exit159, %.preheader.i162
  %98 = phi i64 [ %112, %.preheader.i162 ], [ 0, %buchar_linalg_dot_c128.exit159 ]
  %99 = phi <2 x double> [ %111, %.preheader.i162 ], [ zeroinitializer, %buchar_linalg_dot_c128.exit159 ]
  %100 = getelementptr inbounds nuw { double, double }, ptr %96, i64 %98
  %101 = getelementptr inbounds nuw i8, ptr %100, i64 8
  %102 = load double, ptr %100, align 8, !tbaa !28
  %103 = load double, ptr %101, align 8, !tbaa !28
  %104 = fmul double %102, %102
  %105 = fmul double %103, %103
  %106 = fmul double %102, %103
  %107 = fsub double %106, %106
  %108 = fadd double %104, %105
  %109 = insertelement <2 x double> poison, double %108, i64 0
  %110 = insertelement <2 x double> %109, double %107, i64 1
  %111 = fadd <2 x double> %99, %110
  %112 = add nuw nsw i64 %98, 1
  %113 = icmp eq i64 %112, %95
  br i1 %113, label %buchar_linalg_dot_c128.exit163.loopexit, label %.preheader.i162, !llvm.loop !30

buchar_linalg_dot_c128.exit163.loopexit:          ; preds = %.preheader.i162
  %114 = extractelement <2 x double> %111, i64 0
  %115 = extractelement <2 x double> %111, i64 1
  br label %buchar_linalg_dot_c128.exit163

buchar_linalg_dot_c128.exit163:                   ; preds = %buchar_linalg_dot_c128.exit163.loopexit, %buchar_linalg_dot_c128.exit159
  %.off0806 = phi double [ 0.000000e+00, %buchar_linalg_dot_c128.exit159 ], [ %114, %buchar_linalg_dot_c128.exit163.loopexit ]
  %.off64807 = phi double [ 0.000000e+00, %buchar_linalg_dot_c128.exit159 ], [ %115, %buchar_linalg_dot_c128.exit163.loopexit ]
  %116 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.off0806) #24
  %117 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.off64807) #24
  %putchar.i164 = tail call i32 @putchar(i32 105)
  %putchar.i165 = tail call i32 @putchar(i32 10)
  %118 = load ptr, ptr @__bucle.src.4.left, align 8
  %119 = getelementptr inbounds nuw i8, ptr %118, i64 40
  %120 = load i64, ptr %119, align 8, !tbaa !26
  %121 = load ptr, ptr %118, align 8, !tbaa !24
  %122 = icmp sgt i64 %120, 0
  br i1 %122, label %.preheader.i166, label %buchar_linalg_norm_c128.exit

.preheader.i166:                                  ; preds = %buchar_linalg_dot_c128.exit163
  %123 = load double, ptr %121, align 8, !tbaa !28
  %124 = tail call double @llvm.fabs.f64(double %123)
  %125 = fcmp uno double %123, 0.000000e+00
  br i1 %125, label %buchar_linalg_norm_c128.exit, label %.lr.ph.i

.lr.ph.i:                                         ; preds = %.preheader.i166, %.backedge.i
  %126 = phi double [ %180, %.backedge.i ], [ %124, %.preheader.i166 ]
  %.pn.i = phi ptr [ %178, %.backedge.i ], [ %121, %.preheader.i166 ]
  %127 = phi double [ %179, %.backedge.i ], [ %123, %.preheader.i166 ]
  %128 = phi double [ %.be13.i, %.backedge.i ], [ 0.000000e+00, %.preheader.i166 ]
  %129 = phi i32 [ %.be12.i, %.backedge.i ], [ 0, %.preheader.i166 ]
  %130 = phi i32 [ %.be11.i, %.backedge.i ], [ 0, %.preheader.i166 ]
  %131 = phi i64 [ %.be10.i, %.backedge.i ], [ 0, %.preheader.i166 ]
  %132 = phi double [ %.be9.i, %.backedge.i ], [ 1.000000e+00, %.preheader.i166 ]
  %133 = phi double [ %.be.i, %.backedge.i ], [ 0.000000e+00, %.preheader.i166 ]
  %.in.i = getelementptr inbounds nuw i8, ptr %.pn.i, i64 8
  %134 = load double, ptr %.in.i, align 8, !tbaa !28
  %135 = fcmp une double %126, 0x7FF0000000000000
  br i1 %135, label %136, label %149

136:                                              ; preds = %.lr.ph.i
  %137 = fcmp oeq double %127, 0.000000e+00
  br i1 %137, label %149, label %138

138:                                              ; preds = %136
  %139 = fcmp olt double %133, %126
  br i1 %139, label %140, label %145

140:                                              ; preds = %138
  %141 = fdiv double %133, %126
  %142 = fmul double %132, %141
  %143 = fmul double %141, %142
  %144 = fadd double %143, 1.000000e+00
  br label %149

145:                                              ; preds = %138
  %146 = fdiv double %126, %133
  %147 = fmul double %146, %146
  %148 = fadd double %132, %147
  br label %149

149:                                              ; preds = %145, %140, %136, %.lr.ph.i
  %150 = phi double [ %128, %140 ], [ %128, %145 ], [ 0x7FF0000000000000, %.lr.ph.i ], [ %128, %136 ]
  %151 = phi i32 [ 1, %140 ], [ 1, %145 ], [ %129, %.lr.ph.i ], [ %129, %136 ]
  %152 = phi i32 [ %130, %140 ], [ %130, %145 ], [ 1, %.lr.ph.i ], [ %130, %136 ]
  %153 = phi double [ %144, %140 ], [ %148, %145 ], [ %132, %.lr.ph.i ], [ %132, %136 ]
  %154 = phi double [ %126, %140 ], [ %133, %145 ], [ %133, %.lr.ph.i ], [ %133, %136 ]
  %155 = tail call double @llvm.fabs.f64(double %134)
  %156 = fcmp uno double %134, 0.000000e+00
  br i1 %156, label %buchar_linalg_norm_c128.exit, label %157

157:                                              ; preds = %149
  %158 = fcmp une double %155, 0x7FF0000000000000
  br i1 %158, label %159, label %.thread.i

159:                                              ; preds = %157
  %160 = fcmp oeq double %134, 0.000000e+00
  br i1 %160, label %172, label %161

161:                                              ; preds = %159
  %162 = fcmp olt double %154, %155
  br i1 %162, label %167, label %163

163:                                              ; preds = %161
  %164 = fdiv double %155, %154
  %165 = fmul double %164, %164
  %166 = fadd double %153, %165
  br label %172

167:                                              ; preds = %161
  %168 = fdiv double %154, %155
  %169 = fmul double %153, %168
  %170 = fmul double %168, %169
  %171 = fadd double %170, 1.000000e+00
  br label %172

172:                                              ; preds = %167, %163, %159
  %173 = phi i32 [ 1, %167 ], [ 1, %163 ], [ %151, %159 ]
  %174 = phi double [ %171, %167 ], [ %166, %163 ], [ %153, %159 ]
  %175 = phi double [ %155, %167 ], [ %154, %163 ], [ %154, %159 ]
  %176 = add nuw nsw i64 %131, 1
  %177 = icmp eq i64 %176, %120
  br i1 %177, label %184, label %.backedge.i

.backedge.i:                                      ; preds = %.thread.i, %172
  %.be.i = phi double [ %175, %172 ], [ %154, %.thread.i ]
  %.be9.i = phi double [ %174, %172 ], [ %153, %.thread.i ]
  %.be10.i = phi i64 [ %176, %172 ], [ %182, %.thread.i ]
  %.be11.i = phi i32 [ %152, %172 ], [ 1, %.thread.i ]
  %.be12.i = phi i32 [ %173, %172 ], [ %151, %.thread.i ]
  %.be13.i = phi double [ %150, %172 ], [ 0x7FF0000000000000, %.thread.i ]
  %178 = getelementptr inbounds { double, double }, ptr %121, i64 %.be10.i
  %179 = load double, ptr %178, align 8, !tbaa !28
  %180 = tail call double @llvm.fabs.f64(double %179)
  %181 = fcmp uno double %179, 0.000000e+00
  br i1 %181, label %buchar_linalg_norm_c128.exit, label %.lr.ph.i, !llvm.loop !32

.thread.i:                                        ; preds = %157
  %182 = add nuw nsw i64 %131, 1
  %183 = icmp eq i64 %182, %120
  br i1 %183, label %buchar_linalg_norm_c128.exit, label %.backedge.i

184:                                              ; preds = %172
  %185 = icmp eq i32 %152, 0
  br i1 %185, label %186, label %buchar_linalg_norm_c128.exit

186:                                              ; preds = %184
  %187 = tail call double @llvm.sqrt.f64(double %174)
  %188 = fmul double %175, %187
  %189 = icmp eq i32 %173, 0
  %190 = select i1 %189, double 0.000000e+00, double %188
  br label %buchar_linalg_norm_c128.exit

buchar_linalg_norm_c128.exit:                     ; preds = %149, %.backedge.i, %.thread.i, %buchar_linalg_dot_c128.exit163, %.preheader.i166, %184, %186
  %191 = phi double [ 0.000000e+00, %buchar_linalg_dot_c128.exit163 ], [ %150, %184 ], [ %190, %186 ], [ %124, %.preheader.i166 ], [ 0x7FF0000000000000, %.thread.i ], [ %155, %149 ], [ %180, %.backedge.i ]
  %192 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %191) #24
  %putchar.i167 = tail call i32 @putchar(i32 10)
  %193 = load ptr, ptr @__bucle.src.4.left, align 8
  %194 = load ptr, ptr @__bucle.src.5.right, align 8
  %195 = getelementptr inbounds nuw i8, ptr %193, i64 40
  %196 = load i64, ptr %195, align 8, !tbaa !26
  %197 = getelementptr inbounds nuw i8, ptr %194, i64 40
  %198 = load i64, ptr %197, align 8, !tbaa !26
  store i64 %196, ptr %2, align 8
  %199 = getelementptr inbounds nuw i8, ptr %2, i64 8
  store i64 %198, ptr %199, align 8
  %200 = call ptr @buchar_dynarray_new_shaped(i64 2, i64 16, ptr nonnull %2)
  %201 = load ptr, ptr %200, align 8, !tbaa !24
  %202 = load ptr, ptr %193, align 8, !tbaa !24
  %203 = load ptr, ptr %194, align 8, !tbaa !24
  %204 = icmp sgt i64 %196, 0
  br i1 %204, label %205, label %buchar_linalg_outer_c128.exit

205:                                              ; preds = %buchar_linalg_norm_c128.exit
  %206 = icmp sgt i64 %198, 0
  br label %207

207:                                              ; preds = %.loopexit.i, %205
  %208 = phi i64 [ 0, %205 ], [ %214, %.loopexit.i ]
  br i1 %206, label %209, label %.loopexit.i

209:                                              ; preds = %207
  %210 = mul i64 %208, %198
  %211 = getelementptr { double, double }, ptr %201, i64 %210
  %212 = getelementptr inbounds nuw { double, double }, ptr %202, i64 %208
  %213 = getelementptr inbounds nuw i8, ptr %212, i64 8
  br label %216

.loopexit.i:                                      ; preds = %216, %207
  %214 = add nuw nsw i64 %208, 1
  %215 = icmp eq i64 %214, %196
  br i1 %215, label %buchar_linalg_outer_c128.exit, label %207, !llvm.loop !33

216:                                              ; preds = %216, %209
  %217 = phi i64 [ 0, %209 ], [ %232, %216 ]
  %218 = getelementptr { double, double }, ptr %211, i64 %217
  %219 = load double, ptr %212, align 8, !tbaa !28
  %220 = load double, ptr %213, align 8, !tbaa !28
  %221 = getelementptr inbounds nuw { double, double }, ptr %203, i64 %217
  %222 = load double, ptr %221, align 8, !tbaa !28
  %223 = getelementptr inbounds nuw i8, ptr %221, i64 8
  %224 = load double, ptr %223, align 8, !tbaa !28
  %225 = fmul double %219, %222
  %226 = fmul double %220, %224
  %227 = fsub double %225, %226
  %228 = fmul double %219, %224
  %229 = fmul double %220, %222
  %230 = fadd double %229, %228
  store double %227, ptr %218, align 8, !tbaa !28
  %231 = getelementptr inbounds nuw i8, ptr %218, i64 8
  store double %230, ptr %231, align 8, !tbaa !28
  %232 = add nuw nsw i64 %217, 1
  %233 = icmp eq i64 %232, %198
  br i1 %233, label %.loopexit.i, label %216, !llvm.loop !34

buchar_linalg_outer_c128.exit:                    ; preds = %.loopexit.i, %buchar_linalg_norm_c128.exit
  store ptr %200, ptr @__bucle.src.11.outer_value, align 8
  %234 = getelementptr inbounds nuw i8, ptr %200, i64 40
  %235 = load i64, ptr %234, align 8, !tbaa !26
  %236 = icmp sgt i64 %235, 0
  br i1 %236, label %239, label %237

237:                                              ; preds = %239, %buchar_linalg_outer_c128.exit
  %238 = phi i64 [ %235, %buchar_linalg_outer_c128.exit ], [ %241, %239 ]
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 0, i64 noundef %238)
  unreachable

239:                                              ; preds = %buchar_linalg_outer_c128.exit
  %240 = getelementptr inbounds nuw i8, ptr %200, i64 48
  %241 = load i64, ptr %240, align 8, !tbaa !26
  %242 = icmp sgt i64 %241, 0
  br i1 %242, label %buchar_dynarray_addr2.exit, label %237

buchar_dynarray_addr2.exit:                       ; preds = %239
  %243 = load ptr, ptr %200, align 8, !tbaa !24
  %.unpack45 = load double, ptr %243, align 8
  %.elt46 = getelementptr inbounds nuw i8, ptr %243, i64 8
  %.unpack47 = load double, ptr %.elt46, align 8
  %244 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack45) #24
  %245 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack47) #24
  %putchar.i168 = tail call i32 @putchar(i32 105)
  %putchar.i169 = tail call i32 @putchar(i32 10)
  %246 = load ptr, ptr @__bucle.src.11.outer_value, align 8
  %247 = getelementptr inbounds nuw i8, ptr %246, i64 40
  %248 = load i64, ptr %247, align 8, !tbaa !26
  %249 = icmp sgt i64 %248, 0
  br i1 %249, label %253, label %250

250:                                              ; preds = %253, %buchar_dynarray_addr2.exit
  %251 = phi i64 [ %248, %buchar_dynarray_addr2.exit ], [ %255, %253 ]
  %252 = phi i64 [ 0, %buchar_dynarray_addr2.exit ], [ 1, %253 ]
  tail call fastcc void @buchar_dynarray_oob(i64 noundef %252, i64 noundef %251)
  unreachable

253:                                              ; preds = %buchar_dynarray_addr2.exit
  %254 = getelementptr inbounds nuw i8, ptr %246, i64 48
  %255 = load i64, ptr %254, align 8, !tbaa !26
  %256 = icmp sgt i64 %255, 1
  br i1 %256, label %buchar_dynarray_addr2.exit170, label %250

buchar_dynarray_addr2.exit170:                    ; preds = %253
  %257 = load ptr, ptr %246, align 8, !tbaa !24
  %258 = getelementptr inbounds nuw i8, ptr %246, i64 24
  %259 = load i64, ptr %258, align 8, !tbaa !26
  %260 = getelementptr inbounds i8, ptr %257, i64 %259
  %.unpack50 = load double, ptr %260, align 8
  %.elt51 = getelementptr inbounds nuw i8, ptr %260, i64 8
  %.unpack52 = load double, ptr %.elt51, align 8
  %261 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack50) #24
  %262 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack52) #24
  %putchar.i171 = tail call i32 @putchar(i32 105)
  %putchar.i172 = tail call i32 @putchar(i32 10)
  store i64 2, ptr %3, align 8
  %263 = getelementptr inbounds nuw i8, ptr %3, i64 8
  store i64 2, ptr %263, align 8
  %264 = call ptr @buchar_dynarray_new_shaped(i64 2, i64 16, ptr nonnull %3)
  %265 = load ptr, ptr %264, align 8, !tbaa !24
  %266 = getelementptr inbounds nuw i8, ptr %264, i64 24
  store double 1.000000e+00, ptr %265, align 8
  %.repack58 = getelementptr inbounds nuw i8, ptr %265, i64 8
  store double 2.000000e+00, ptr %.repack58, align 8
  %267 = load ptr, ptr %264, align 8, !tbaa !24
  %268 = load i64, ptr %266, align 8, !tbaa !26
  %269 = getelementptr inbounds i8, ptr %267, i64 %268
  store double 3.000000e+00, ptr %269, align 8
  %.repack62 = getelementptr inbounds nuw i8, ptr %269, i64 8
  store double 0.000000e+00, ptr %.repack62, align 8
  %270 = load ptr, ptr %264, align 8, !tbaa !24
  %271 = load i64, ptr %266, align 8, !tbaa !26
  %272 = shl i64 %271, 1
  %273 = getelementptr inbounds i8, ptr %270, i64 %272
  store double 4.000000e+00, ptr %273, align 8
  %.repack66 = getelementptr inbounds nuw i8, ptr %273, i64 8
  store double 0.000000e+00, ptr %.repack66, align 8
  %274 = load ptr, ptr %264, align 8, !tbaa !24
  %275 = load i64, ptr %266, align 8, !tbaa !26
  %276 = mul i64 %275, 3
  %277 = getelementptr inbounds i8, ptr %274, i64 %276
  store double 5.000000e+00, ptr %277, align 8
  %.repack70 = getelementptr inbounds nuw i8, ptr %277, i64 8
  store double -6.000000e+00, ptr %.repack70, align 8
  store ptr %264, ptr @__bucle.src.12.matrix_value, align 8
  %278 = getelementptr inbounds nuw i8, ptr %264, i64 40
  %279 = load i64, ptr %278, align 8, !tbaa !26
  %280 = getelementptr inbounds nuw i8, ptr %264, i64 48
  %281 = load i64, ptr %280, align 8, !tbaa !26
  store i64 %281, ptr %4, align 8
  %282 = getelementptr inbounds nuw i8, ptr %4, i64 8
  store i64 %279, ptr %282, align 8
  %283 = call ptr @buchar_dynarray_new_shaped(i64 2, i64 16, ptr nonnull %4)
  %284 = load ptr, ptr %283, align 8, !tbaa !24
  %285 = load ptr, ptr %264, align 8, !tbaa !24
  %286 = icmp sgt i64 %281, 0
  br i1 %286, label %287, label %buchar_linalg_transpose_c128.exit

287:                                              ; preds = %buchar_dynarray_addr2.exit170
  %288 = icmp sgt i64 %279, 0
  %289 = and i64 %279, 1
  %290 = icmp eq i64 %279, 1
  %291 = and i64 %279, 9223372036854775806
  %292 = icmp eq i64 %289, 0
  %293 = icmp ne i64 %289, 0
  %294 = mul i64 %291, %281
  br label %295

295:                                              ; preds = %305, %287
  %296 = phi i64 [ 0, %287 ], [ %306, %305 ]
  %297 = getelementptr { double, double }, ptr %285, i64 %296
  br i1 %288, label %298, label %305

298:                                              ; preds = %295
  %299 = mul i64 %296, %279
  %300 = getelementptr { double, double }, ptr %284, i64 %299
  br i1 %290, label %302, label %.preheader.i174

301:                                              ; preds = %.preheader.i174
  br i1 %292, label %305, label %302

302:                                              ; preds = %301, %298
  tail call void @llvm.assume(i1 %293)
  %303 = getelementptr { double, double }, ptr %300, i64 %291
  %304 = getelementptr { double, double }, ptr %297, i64 %294
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %303, ptr noundef nonnull readonly align 8 dereferenceable(16) %304, i64 16, i1 false), !tbaa.struct !35
  br label %305

305:                                              ; preds = %302, %301, %295
  %306 = add nuw nsw i64 %296, 1
  %307 = icmp eq i64 %306, %281
  br i1 %307, label %buchar_linalg_transpose_c128.exit, label %295, !llvm.loop !36

.preheader.i174:                                  ; preds = %298, %.preheader.i174
  %308 = phi i64 [ %316, %.preheader.i174 ], [ 0, %298 ]
  %309 = getelementptr { double, double }, ptr %300, i64 %308
  %310 = mul i64 %308, %281
  %311 = getelementptr { double, double }, ptr %297, i64 %310
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %309, ptr noundef nonnull readonly align 8 dereferenceable(16) %311, i64 16, i1 false), !tbaa.struct !35
  %312 = or disjoint i64 %308, 1
  %313 = getelementptr { double, double }, ptr %300, i64 %312
  %314 = mul i64 %312, %281
  %315 = getelementptr { double, double }, ptr %297, i64 %314
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %313, ptr noundef nonnull readonly align 8 dereferenceable(16) %315, i64 16, i1 false), !tbaa.struct !35
  %316 = add nuw i64 %308, 2
  %317 = icmp eq i64 %316, %291
  br i1 %317, label %301, label %.preheader.i174, !llvm.loop !37

buchar_linalg_transpose_c128.exit:                ; preds = %305, %buchar_dynarray_addr2.exit170
  store ptr %283, ptr @__bucle.src.10.transposed, align 8
  %318 = load ptr, ptr @__bucle.src.12.matrix_value, align 8
  %319 = getelementptr inbounds nuw i8, ptr %318, i64 40
  %320 = load i64, ptr %319, align 8, !tbaa !26
  %321 = getelementptr inbounds nuw i8, ptr %318, i64 48
  %322 = load i64, ptr %321, align 8, !tbaa !26
  store i64 %322, ptr %5, align 8
  %323 = getelementptr inbounds nuw i8, ptr %5, i64 8
  store i64 %320, ptr %323, align 8
  %324 = call ptr @buchar_dynarray_new_shaped(i64 2, i64 16, ptr nonnull %5)
  %325 = load ptr, ptr %324, align 8, !tbaa !24
  %326 = load ptr, ptr %318, align 8, !tbaa !24
  %327 = icmp sgt i64 %322, 0
  br i1 %327, label %328, label %buchar_linalg_transpose_c128.exit177

328:                                              ; preds = %buchar_linalg_transpose_c128.exit
  %329 = icmp sgt i64 %320, 0
  %330 = and i64 %320, 1
  %331 = icmp eq i64 %320, 1
  %332 = and i64 %320, 9223372036854775806
  %333 = icmp eq i64 %330, 0
  %334 = icmp ne i64 %330, 0
  %335 = mul i64 %332, %322
  br label %336

336:                                              ; preds = %351, %328
  %337 = phi i64 [ 0, %328 ], [ %352, %351 ]
  %338 = getelementptr { double, double }, ptr %326, i64 %337
  br i1 %329, label %339, label %351

339:                                              ; preds = %336
  %340 = mul i64 %337, %320
  %341 = getelementptr { double, double }, ptr %325, i64 %340
  br i1 %331, label %343, label %.preheader.i176

342:                                              ; preds = %.preheader.i176
  br i1 %333, label %351, label %343

343:                                              ; preds = %342, %339
  tail call void @llvm.assume(i1 %334)
  %344 = getelementptr { double, double }, ptr %341, i64 %332
  %345 = getelementptr { double, double }, ptr %338, i64 %335
  %346 = load double, ptr %345, align 8, !tbaa !28
  %347 = getelementptr inbounds nuw i8, ptr %345, i64 8
  %348 = load double, ptr %347, align 8, !tbaa !28
  %349 = fneg double %348
  store double %346, ptr %344, align 8, !tbaa !28
  %350 = getelementptr inbounds nuw i8, ptr %344, i64 8
  store double %349, ptr %350, align 8, !tbaa !28
  br label %351

351:                                              ; preds = %343, %342, %336
  %352 = add nuw nsw i64 %337, 1
  %353 = icmp eq i64 %352, %322
  br i1 %353, label %buchar_linalg_transpose_c128.exit177, label %336, !llvm.loop !36

.preheader.i176:                                  ; preds = %339, %.preheader.i176
  %354 = phi i64 [ %372, %.preheader.i176 ], [ 0, %339 ]
  %355 = getelementptr { double, double }, ptr %341, i64 %354
  %356 = mul i64 %354, %322
  %357 = getelementptr { double, double }, ptr %338, i64 %356
  %358 = load double, ptr %357, align 8, !tbaa !28
  %359 = getelementptr inbounds nuw i8, ptr %357, i64 8
  %360 = load double, ptr %359, align 8, !tbaa !28
  %361 = fneg double %360
  store double %358, ptr %355, align 8, !tbaa !28
  %362 = getelementptr inbounds nuw i8, ptr %355, i64 8
  store double %361, ptr %362, align 8, !tbaa !28
  %363 = or disjoint i64 %354, 1
  %364 = getelementptr { double, double }, ptr %341, i64 %363
  %365 = mul i64 %363, %322
  %366 = getelementptr { double, double }, ptr %338, i64 %365
  %367 = load double, ptr %366, align 8, !tbaa !28
  %368 = getelementptr inbounds nuw i8, ptr %366, i64 8
  %369 = load double, ptr %368, align 8, !tbaa !28
  %370 = fneg double %369
  store double %367, ptr %364, align 8, !tbaa !28
  %371 = getelementptr inbounds nuw i8, ptr %364, i64 8
  store double %370, ptr %371, align 8, !tbaa !28
  %372 = add nuw i64 %354, 2
  %373 = icmp eq i64 %372, %332
  br i1 %373, label %342, label %.preheader.i176, !llvm.loop !37

buchar_linalg_transpose_c128.exit177:             ; preds = %351, %buchar_linalg_transpose_c128.exit
  store ptr %324, ptr @__bucle.src.9.adjointed, align 8
  %374 = load ptr, ptr @__bucle.src.10.transposed, align 8
  %375 = getelementptr inbounds nuw i8, ptr %374, i64 40
  %376 = load i64, ptr %375, align 8, !tbaa !26
  %377 = icmp sgt i64 %376, 0
  br i1 %377, label %380, label %378

378:                                              ; preds = %380, %buchar_linalg_transpose_c128.exit177
  %379 = phi i64 [ %376, %buchar_linalg_transpose_c128.exit177 ], [ %382, %380 ]
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 0, i64 noundef %379)
  unreachable

380:                                              ; preds = %buchar_linalg_transpose_c128.exit177
  %381 = getelementptr inbounds nuw i8, ptr %374, i64 48
  %382 = load i64, ptr %381, align 8, !tbaa !26
  %383 = icmp sgt i64 %382, 0
  br i1 %383, label %buchar_dynarray_addr2.exit178, label %378

buchar_dynarray_addr2.exit178:                    ; preds = %380
  %384 = load ptr, ptr %374, align 8, !tbaa !24
  %.unpack71 = load double, ptr %384, align 8
  %.elt72 = getelementptr inbounds nuw i8, ptr %384, i64 8
  %.unpack73 = load double, ptr %.elt72, align 8
  %385 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack71) #24
  %386 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack73) #24
  %putchar.i179 = tail call i32 @putchar(i32 105)
  %putchar.i180 = tail call i32 @putchar(i32 10)
  %387 = load ptr, ptr @__bucle.src.10.transposed, align 8
  %388 = getelementptr inbounds nuw i8, ptr %387, i64 40
  %389 = load i64, ptr %388, align 8, !tbaa !26
  %390 = icmp sgt i64 %389, 0
  br i1 %390, label %394, label %391

391:                                              ; preds = %394, %buchar_dynarray_addr2.exit178
  %392 = phi i64 [ %389, %buchar_dynarray_addr2.exit178 ], [ %396, %394 ]
  %393 = phi i64 [ 0, %buchar_dynarray_addr2.exit178 ], [ 1, %394 ]
  tail call fastcc void @buchar_dynarray_oob(i64 noundef %393, i64 noundef %392)
  unreachable

394:                                              ; preds = %buchar_dynarray_addr2.exit178
  %395 = getelementptr inbounds nuw i8, ptr %387, i64 48
  %396 = load i64, ptr %395, align 8, !tbaa !26
  %397 = icmp sgt i64 %396, 1
  br i1 %397, label %buchar_dynarray_addr2.exit181, label %391

buchar_dynarray_addr2.exit181:                    ; preds = %394
  %398 = load ptr, ptr %387, align 8, !tbaa !24
  %399 = getelementptr inbounds nuw i8, ptr %387, i64 24
  %400 = load i64, ptr %399, align 8, !tbaa !26
  %401 = getelementptr inbounds i8, ptr %398, i64 %400
  %.unpack76 = load double, ptr %401, align 8
  %.elt77 = getelementptr inbounds nuw i8, ptr %401, i64 8
  %.unpack78 = load double, ptr %.elt77, align 8
  %402 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack76) #24
  %403 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack78) #24
  %putchar.i182 = tail call i32 @putchar(i32 105)
  %putchar.i183 = tail call i32 @putchar(i32 10)
  %404 = load ptr, ptr @__bucle.src.9.adjointed, align 8
  %405 = getelementptr inbounds nuw i8, ptr %404, i64 40
  %406 = load i64, ptr %405, align 8, !tbaa !26
  %407 = icmp sgt i64 %406, 0
  br i1 %407, label %410, label %408

408:                                              ; preds = %410, %buchar_dynarray_addr2.exit181
  %409 = phi i64 [ %406, %buchar_dynarray_addr2.exit181 ], [ %412, %410 ]
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 0, i64 noundef %409)
  unreachable

410:                                              ; preds = %buchar_dynarray_addr2.exit181
  %411 = getelementptr inbounds nuw i8, ptr %404, i64 48
  %412 = load i64, ptr %411, align 8, !tbaa !26
  %413 = icmp sgt i64 %412, 0
  br i1 %413, label %buchar_dynarray_addr2.exit184, label %408

buchar_dynarray_addr2.exit184:                    ; preds = %410
  %414 = load ptr, ptr %404, align 8, !tbaa !24
  %.unpack81 = load double, ptr %414, align 8
  %.elt82 = getelementptr inbounds nuw i8, ptr %414, i64 8
  %.unpack83 = load double, ptr %.elt82, align 8
  %415 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack81) #24
  %416 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack83) #24
  %putchar.i185 = tail call i32 @putchar(i32 105)
  %putchar.i186 = tail call i32 @putchar(i32 10)
  %417 = load ptr, ptr @__bucle.src.9.adjointed, align 8
  %418 = getelementptr inbounds nuw i8, ptr %417, i64 40
  %419 = load i64, ptr %418, align 8, !tbaa !26
  %420 = icmp sgt i64 %419, 0
  br i1 %420, label %424, label %421

421:                                              ; preds = %424, %buchar_dynarray_addr2.exit184
  %422 = phi i64 [ %419, %buchar_dynarray_addr2.exit184 ], [ %426, %424 ]
  %423 = phi i64 [ 0, %buchar_dynarray_addr2.exit184 ], [ 1, %424 ]
  tail call fastcc void @buchar_dynarray_oob(i64 noundef %423, i64 noundef %422)
  unreachable

424:                                              ; preds = %buchar_dynarray_addr2.exit184
  %425 = getelementptr inbounds nuw i8, ptr %417, i64 48
  %426 = load i64, ptr %425, align 8, !tbaa !26
  %427 = icmp sgt i64 %426, 1
  br i1 %427, label %buchar_dynarray_addr2.exit187, label %421

buchar_dynarray_addr2.exit187:                    ; preds = %424
  %428 = load ptr, ptr %417, align 8, !tbaa !24
  %429 = getelementptr inbounds nuw i8, ptr %417, i64 24
  %430 = load i64, ptr %429, align 8, !tbaa !26
  %431 = getelementptr inbounds i8, ptr %428, i64 %430
  %.unpack86 = load double, ptr %431, align 8
  %.elt87 = getelementptr inbounds nuw i8, ptr %431, i64 8
  %.unpack88 = load double, ptr %.elt87, align 8
  %432 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack86) #24
  %433 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack88) #24
  %putchar.i188 = tail call i32 @putchar(i32 105)
  %putchar.i189 = tail call i32 @putchar(i32 10)
  store i64 2, ptr %6, align 8
  %434 = getelementptr inbounds nuw i8, ptr %6, i64 8
  store i64 2, ptr %434, align 8
  %435 = call ptr @buchar_dynarray_new_shaped(i64 2, i64 8, ptr nonnull %6)
  %436 = load ptr, ptr %435, align 8, !tbaa !24
  %437 = getelementptr inbounds nuw i8, ptr %435, i64 24
  store i64 1, ptr %436, align 4
  %438 = load ptr, ptr %435, align 8, !tbaa !24
  %439 = load i64, ptr %437, align 8, !tbaa !26
  %440 = getelementptr inbounds i8, ptr %438, i64 %439
  store i64 2, ptr %440, align 4
  %441 = load ptr, ptr %435, align 8, !tbaa !24
  %442 = load i64, ptr %437, align 8, !tbaa !26
  %443 = shl i64 %442, 1
  %444 = getelementptr inbounds i8, ptr %441, i64 %443
  store i64 3, ptr %444, align 4
  %445 = load ptr, ptr %435, align 8, !tbaa !24
  %446 = load i64, ptr %437, align 8, !tbaa !26
  %447 = mul i64 %446, 3
  %448 = getelementptr inbounds i8, ptr %445, i64 %447
  store i64 4, ptr %448, align 4
  store ptr %435, ptr @__bucle.src.8.integers, align 8
  %449 = load ptr, ptr @__bucle.src.4.left, align 8
  %450 = getelementptr inbounds nuw i8, ptr %435, i64 48
  %451 = load i64, ptr %450, align 8, !tbaa !26
  %452 = getelementptr inbounds nuw i8, ptr %449, i64 40
  %453 = load i64, ptr %452, align 8, !tbaa !26
  %.not91 = icmp eq i64 %453, %451
  br i1 %.not91, label %linalg.extent.ok7, label %linalg.extent.err6

linalg.extent.err6:                               ; preds = %buchar_dynarray_addr2.exit187
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.415, ptr nonnull @.str.lit.416, i64 %451, i64 %453)
  unreachable

linalg.extent.ok7:                                ; preds = %buchar_dynarray_addr2.exit187
  %454 = getelementptr inbounds nuw i8, ptr %435, i64 40
  %455 = load i64, ptr %454, align 8, !tbaa !26
  store i64 %455, ptr %7, align 8
  %456 = call ptr @buchar_dynarray_new_shaped(i64 1, i64 16, ptr nonnull %7)
  %457 = load ptr, ptr %456, align 8, !tbaa !24
  %458 = load ptr, ptr %435, align 8, !tbaa !24
  %459 = load ptr, ptr %449, align 8, !tbaa !24
  %460 = icmp sgt i64 %455, 0
  br i1 %460, label %461, label %buchar_linalg_matvec_c128.exit

461:                                              ; preds = %linalg.extent.ok7
  %462 = icmp sgt i64 %451, 0
  br label %463

463:                                              ; preds = %.loopexit.i190, %461
  %464 = phi i64 [ 0, %461 ], [ %469, %.loopexit.i190 ]
  br i1 %462, label %465, label %.loopexit.i190

465:                                              ; preds = %463
  %466 = mul i64 %464, %451
  %invariant.gep = getelementptr i64, ptr %458, i64 %466
  br label %471

.loopexit.i190:                                   ; preds = %471, %463
  %467 = phi <2 x double> [ zeroinitializer, %463 ], [ %486, %471 ]
  %468 = getelementptr inbounds nuw { double, double }, ptr %457, i64 %464
  store <2 x double> %467, ptr %468, align 8, !tbaa !28
  %469 = add nuw nsw i64 %464, 1
  %470 = icmp eq i64 %469, %455
  br i1 %470, label %buchar_linalg_matvec_c128.exit, label %463, !llvm.loop !38

471:                                              ; preds = %471, %465
  %472 = phi i64 [ 0, %465 ], [ %487, %471 ]
  %473 = phi <2 x double> [ zeroinitializer, %465 ], [ %486, %471 ]
  %gep = getelementptr i64, ptr %invariant.gep, i64 %472
  %474 = load i64, ptr %gep, align 8, !tbaa !26, !noalias !39
  %475 = sitofp i64 %474 to double
  %476 = getelementptr inbounds nuw { double, double }, ptr %459, i64 %472
  %477 = load <2 x double>, ptr %476, align 8, !tbaa !28
  %478 = insertelement <2 x double> poison, double %475, i64 0
  %479 = shufflevector <2 x double> %478, <2 x double> poison, <2 x i32> zeroinitializer
  %480 = fmul <2 x double> %477, %479
  %481 = fmul <2 x double> %477, zeroinitializer
  %482 = shufflevector <2 x double> %481, <2 x double> poison, <2 x i32> <i32 1, i32 0>
  %483 = fsub <2 x double> %480, %482
  %484 = fadd <2 x double> %482, %480
  %485 = shufflevector <2 x double> %483, <2 x double> %484, <2 x i32> <i32 0, i32 3>
  %486 = fadd <2 x double> %473, %485
  %487 = add nuw nsw i64 %472, 1
  %488 = icmp eq i64 %487, %451
  br i1 %488, label %.loopexit.i190, label %471, !llvm.loop !42

buchar_linalg_matvec_c128.exit:                   ; preds = %.loopexit.i190, %linalg.extent.ok7
  store ptr %456, ptr @__bucle.src.12.mixed_vector, align 8
  %489 = load ptr, ptr @__bucle.src.12.matrix_value, align 8
  %490 = load ptr, ptr @__bucle.src.8.integers, align 8
  %491 = getelementptr inbounds nuw i8, ptr %489, i64 48
  %492 = load i64, ptr %491, align 8, !tbaa !26
  %493 = getelementptr inbounds nuw i8, ptr %490, i64 40
  %494 = load i64, ptr %493, align 8, !tbaa !26
  %.not92 = icmp eq i64 %494, %492
  br i1 %.not92, label %linalg.extent.ok9, label %linalg.extent.err8

linalg.extent.err8:                               ; preds = %buchar_linalg_matvec_c128.exit
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.415, ptr nonnull @.str.lit.416, i64 %492, i64 %494)
  unreachable

linalg.extent.ok9:                                ; preds = %buchar_linalg_matvec_c128.exit
  %495 = getelementptr inbounds nuw i8, ptr %489, i64 40
  %496 = load i64, ptr %495, align 8, !tbaa !26
  %497 = getelementptr inbounds nuw i8, ptr %490, i64 48
  %498 = load i64, ptr %497, align 8, !tbaa !26
  store i64 %496, ptr %8, align 8
  %499 = getelementptr inbounds nuw i8, ptr %8, i64 8
  store i64 %498, ptr %499, align 8
  %500 = call ptr @buchar_dynarray_new_shaped(i64 2, i64 16, ptr nonnull %8)
  %501 = load ptr, ptr %500, align 8, !tbaa !24
  %502 = load ptr, ptr %489, align 8, !tbaa !24
  %503 = load ptr, ptr %490, align 8, !tbaa !24
  %504 = icmp sgt i64 %496, 0
  br i1 %504, label %505, label %buchar_linalg_matmul_c128.exit

505:                                              ; preds = %linalg.extent.ok9
  %506 = icmp sgt i64 %498, 0
  %507 = icmp sgt i64 %492, 0
  br label %508

508:                                              ; preds = %.loopexit5.i, %505
  %509 = phi i64 [ 0, %505 ], [ %516, %.loopexit5.i ]
  br i1 %506, label %510, label %.loopexit5.i

510:                                              ; preds = %508
  %511 = mul i64 %509, %492
  %512 = mul i64 %509, %498
  %513 = getelementptr { double, double }, ptr %501, i64 %512
  %invariant.gep579 = getelementptr { double, double }, ptr %502, i64 %511
  br label %514

514:                                              ; preds = %.loopexit.i191, %510
  %515 = phi i64 [ 0, %510 ], [ %520, %.loopexit.i191 ]
  br i1 %507, label %.preheader.i192.preheader, label %.loopexit.i191

.preheader.i192.preheader:                        ; preds = %514
  %invariant.gep581 = getelementptr i64, ptr %503, i64 %515
  br label %.preheader.i192

.loopexit5.i:                                     ; preds = %.loopexit.i191, %508
  %516 = add nuw nsw i64 %509, 1
  %517 = icmp eq i64 %516, %496
  br i1 %517, label %buchar_linalg_matmul_c128.exit, label %508, !llvm.loop !43

.loopexit.i191:                                   ; preds = %.preheader.i192, %514
  %518 = phi <2 x double> [ zeroinitializer, %514 ], [ %541, %.preheader.i192 ]
  %519 = getelementptr { double, double }, ptr %513, i64 %515
  store <2 x double> %518, ptr %519, align 8, !tbaa !28
  %520 = add nuw nsw i64 %515, 1
  %521 = icmp eq i64 %520, %498
  br i1 %521, label %.loopexit5.i, label %514, !llvm.loop !44

.preheader.i192:                                  ; preds = %.preheader.i192.preheader, %.preheader.i192
  %522 = phi i64 [ %542, %.preheader.i192 ], [ 0, %.preheader.i192.preheader ]
  %523 = phi <2 x double> [ %541, %.preheader.i192 ], [ zeroinitializer, %.preheader.i192.preheader ]
  %gep580 = getelementptr { double, double }, ptr %invariant.gep579, i64 %522
  %524 = load double, ptr %gep580, align 8, !tbaa !28
  %525 = getelementptr inbounds nuw i8, ptr %gep580, i64 8
  %526 = load double, ptr %525, align 8, !tbaa !28
  %527 = mul i64 %522, %498
  %gep582 = getelementptr i64, ptr %invariant.gep581, i64 %527
  %528 = load i64, ptr %gep582, align 8, !tbaa !26, !noalias !45
  %529 = sitofp i64 %528 to double
  %530 = insertelement <2 x double> <double poison, double 0.000000e+00>, double %529, i64 0
  %531 = insertelement <2 x double> poison, double %524, i64 0
  %532 = shufflevector <2 x double> %531, <2 x double> poison, <2 x i32> zeroinitializer
  %533 = fmul <2 x double> %532, %530
  %534 = insertelement <2 x double> poison, double %526, i64 0
  %535 = shufflevector <2 x double> %534, <2 x double> poison, <2 x i32> zeroinitializer
  %536 = shufflevector <2 x double> %530, <2 x double> poison, <2 x i32> <i32 1, i32 0>
  %537 = fmul <2 x double> %535, %536
  %538 = fsub <2 x double> %533, %537
  %539 = fadd <2 x double> %533, %537
  %540 = shufflevector <2 x double> %538, <2 x double> %539, <2 x i32> <i32 0, i32 3>
  %541 = fadd <2 x double> %523, %540
  %542 = add nuw nsw i64 %522, 1
  %543 = icmp eq i64 %542, %492
  br i1 %543, label %.loopexit.i191, label %.preheader.i192, !llvm.loop !48

buchar_linalg_matmul_c128.exit:                   ; preds = %.loopexit5.i, %linalg.extent.ok9
  store ptr %500, ptr @__bucle.src.12.mixed_matrix, align 8
  %544 = load ptr, ptr @__bucle.src.4.left, align 8
  %545 = load ptr, ptr @__bucle.src.8.integers, align 8
  %546 = getelementptr inbounds nuw i8, ptr %544, i64 40
  %547 = load i64, ptr %546, align 8, !tbaa !26
  %548 = getelementptr inbounds nuw i8, ptr %545, i64 40
  %549 = load i64, ptr %548, align 8, !tbaa !26
  %.not93 = icmp eq i64 %549, %547
  br i1 %.not93, label %linalg.extent.ok11, label %linalg.extent.err10

linalg.extent.err10:                              ; preds = %buchar_linalg_matmul_c128.exit
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.415, ptr nonnull @.str.lit.416, i64 %547, i64 %549)
  unreachable

linalg.extent.ok11:                               ; preds = %buchar_linalg_matmul_c128.exit
  %550 = getelementptr inbounds nuw i8, ptr %545, i64 48
  %551 = load i64, ptr %550, align 8, !tbaa !26
  store i64 %551, ptr %9, align 8
  %552 = call ptr @buchar_dynarray_new_shaped(i64 1, i64 16, ptr nonnull %9)
  %553 = load ptr, ptr %552, align 8, !tbaa !24
  %554 = load ptr, ptr %544, align 8, !tbaa !24
  %555 = load ptr, ptr %545, align 8, !tbaa !24
  %556 = icmp sgt i64 %551, 0
  %557 = icmp sgt i64 %547, 0
  br i1 %556, label %.preheader, label %.loopexit5.i193

.preheader:                                       ; preds = %linalg.extent.ok11, %.loopexit.i194
  %558 = phi i64 [ %565, %.loopexit.i194 ], [ 0, %linalg.extent.ok11 ]
  br i1 %557, label %.preheader.i195.preheader, label %.loopexit.i194

.preheader.i195.preheader:                        ; preds = %.preheader
  %invariant.gep585 = getelementptr i64, ptr %555, i64 %558
  br label %.preheader.i195

.loopexit5.i193:                                  ; preds = %.loopexit.i194, %linalg.extent.ok11
  store ptr %552, ptr @__bucle.src.13.vector_matrix, align 8
  %559 = load ptr, ptr @__bucle.src.12.mixed_vector, align 8
  %560 = getelementptr inbounds nuw i8, ptr %559, i64 40
  %561 = load i64, ptr %560, align 8, !tbaa !26
  %562 = icmp sgt i64 %561, 0
  br i1 %562, label %buchar_dynarray_addr1.exit, label %589

.loopexit.i194:                                   ; preds = %.preheader.i195, %.preheader
  %563 = phi <2 x double> [ zeroinitializer, %.preheader ], [ %586, %.preheader.i195 ]
  %564 = getelementptr { double, double }, ptr %553, i64 %558
  store <2 x double> %563, ptr %564, align 8, !tbaa !28
  %565 = add nuw nsw i64 %558, 1
  %566 = icmp eq i64 %565, %551
  br i1 %566, label %.loopexit5.i193, label %.preheader, !llvm.loop !44

.preheader.i195:                                  ; preds = %.preheader.i195.preheader, %.preheader.i195
  %567 = phi i64 [ %587, %.preheader.i195 ], [ 0, %.preheader.i195.preheader ]
  %568 = phi <2 x double> [ %586, %.preheader.i195 ], [ zeroinitializer, %.preheader.i195.preheader ]
  %gep584 = getelementptr { double, double }, ptr %554, i64 %567
  %569 = load double, ptr %gep584, align 8, !tbaa !28
  %570 = getelementptr inbounds nuw i8, ptr %gep584, i64 8
  %571 = load double, ptr %570, align 8, !tbaa !28
  %572 = mul i64 %567, %551
  %gep586 = getelementptr i64, ptr %invariant.gep585, i64 %572
  %573 = load i64, ptr %gep586, align 8, !tbaa !26, !noalias !49
  %574 = sitofp i64 %573 to double
  %575 = insertelement <2 x double> <double poison, double 0.000000e+00>, double %574, i64 0
  %576 = insertelement <2 x double> poison, double %569, i64 0
  %577 = shufflevector <2 x double> %576, <2 x double> poison, <2 x i32> zeroinitializer
  %578 = fmul <2 x double> %577, %575
  %579 = insertelement <2 x double> poison, double %571, i64 0
  %580 = shufflevector <2 x double> %579, <2 x double> poison, <2 x i32> zeroinitializer
  %581 = shufflevector <2 x double> %575, <2 x double> poison, <2 x i32> <i32 1, i32 0>
  %582 = fmul <2 x double> %580, %581
  %583 = fsub <2 x double> %578, %582
  %584 = fadd <2 x double> %578, %582
  %585 = shufflevector <2 x double> %583, <2 x double> %584, <2 x i32> <i32 0, i32 3>
  %586 = fadd <2 x double> %568, %585
  %587 = add nuw nsw i64 %567, 1
  %588 = icmp eq i64 %587, %547
  br i1 %588, label %.loopexit.i194, label %.preheader.i195, !llvm.loop !48

589:                                              ; preds = %.loopexit5.i193
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 0, i64 noundef %561)
  unreachable

buchar_dynarray_addr1.exit:                       ; preds = %.loopexit5.i193
  %590 = load ptr, ptr %559, align 8, !tbaa !24
  %.unpack94 = load double, ptr %590, align 8
  %.elt95 = getelementptr inbounds nuw i8, ptr %590, i64 8
  %.unpack96 = load double, ptr %.elt95, align 8
  %591 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack94) #24
  %592 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack96) #24
  %putchar.i197 = tail call i32 @putchar(i32 105)
  %putchar.i198 = tail call i32 @putchar(i32 10)
  %593 = load ptr, ptr @__bucle.src.12.mixed_vector, align 8
  %594 = getelementptr inbounds nuw i8, ptr %593, i64 40
  %595 = load i64, ptr %594, align 8, !tbaa !26
  %596 = icmp sgt i64 %595, 1
  br i1 %596, label %buchar_dynarray_addr1.exit199, label %597

597:                                              ; preds = %buchar_dynarray_addr1.exit
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 1, i64 noundef %595)
  unreachable

buchar_dynarray_addr1.exit199:                    ; preds = %buchar_dynarray_addr1.exit
  %598 = load ptr, ptr %593, align 8, !tbaa !24
  %599 = getelementptr inbounds nuw i8, ptr %593, i64 24
  %600 = load i64, ptr %599, align 8, !tbaa !26
  %601 = getelementptr inbounds i8, ptr %598, i64 %600
  %.unpack99 = load double, ptr %601, align 8
  %.elt100 = getelementptr inbounds nuw i8, ptr %601, i64 8
  %.unpack101 = load double, ptr %.elt100, align 8
  %602 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack99) #24
  %603 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack101) #24
  %putchar.i200 = tail call i32 @putchar(i32 105)
  %putchar.i201 = tail call i32 @putchar(i32 10)
  %604 = load ptr, ptr @__bucle.src.12.mixed_matrix, align 8
  %605 = getelementptr inbounds nuw i8, ptr %604, i64 40
  %606 = load i64, ptr %605, align 8, !tbaa !26
  %607 = icmp sgt i64 %606, 0
  br i1 %607, label %610, label %608

608:                                              ; preds = %610, %buchar_dynarray_addr1.exit199
  %609 = phi i64 [ %606, %buchar_dynarray_addr1.exit199 ], [ %612, %610 ]
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 0, i64 noundef %609)
  unreachable

610:                                              ; preds = %buchar_dynarray_addr1.exit199
  %611 = getelementptr inbounds nuw i8, ptr %604, i64 48
  %612 = load i64, ptr %611, align 8, !tbaa !26
  %613 = icmp sgt i64 %612, 0
  br i1 %613, label %buchar_dynarray_addr2.exit202, label %608

buchar_dynarray_addr2.exit202:                    ; preds = %610
  %614 = load ptr, ptr %604, align 8, !tbaa !24
  %.unpack104 = load double, ptr %614, align 8
  %.elt105 = getelementptr inbounds nuw i8, ptr %614, i64 8
  %.unpack106 = load double, ptr %.elt105, align 8
  %615 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack104) #24
  %616 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack106) #24
  %putchar.i203 = tail call i32 @putchar(i32 105)
  %putchar.i204 = tail call i32 @putchar(i32 10)
  %617 = load ptr, ptr @__bucle.src.12.mixed_matrix, align 8
  %618 = getelementptr inbounds nuw i8, ptr %617, i64 40
  %619 = load i64, ptr %618, align 8, !tbaa !26
  %620 = icmp sgt i64 %619, 1
  br i1 %620, label %623, label %621

621:                                              ; preds = %623, %buchar_dynarray_addr2.exit202
  %622 = phi i64 [ %619, %buchar_dynarray_addr2.exit202 ], [ %625, %623 ]
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 1, i64 noundef %622)
  unreachable

623:                                              ; preds = %buchar_dynarray_addr2.exit202
  %624 = getelementptr inbounds nuw i8, ptr %617, i64 48
  %625 = load i64, ptr %624, align 8, !tbaa !26
  %626 = icmp sgt i64 %625, 1
  br i1 %626, label %buchar_dynarray_addr2.exit205, label %621

buchar_dynarray_addr2.exit205:                    ; preds = %623
  %627 = add nuw i64 %625, 1
  %628 = load ptr, ptr %617, align 8, !tbaa !24
  %629 = getelementptr inbounds nuw i8, ptr %617, i64 24
  %630 = load i64, ptr %629, align 8, !tbaa !26
  %631 = mul i64 %630, %627
  %632 = getelementptr inbounds i8, ptr %628, i64 %631
  %.unpack109 = load double, ptr %632, align 8
  %.elt110 = getelementptr inbounds nuw i8, ptr %632, i64 8
  %.unpack111 = load double, ptr %.elt110, align 8
  %633 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack109) #24
  %634 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack111) #24
  %putchar.i206 = tail call i32 @putchar(i32 105)
  %putchar.i207 = tail call i32 @putchar(i32 10)
  %635 = load ptr, ptr @__bucle.src.13.vector_matrix, align 8
  %636 = getelementptr inbounds nuw i8, ptr %635, i64 40
  %637 = load i64, ptr %636, align 8, !tbaa !26
  %638 = icmp sgt i64 %637, 0
  br i1 %638, label %buchar_dynarray_addr1.exit208, label %639

639:                                              ; preds = %buchar_dynarray_addr2.exit205
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 0, i64 noundef %637)
  unreachable

buchar_dynarray_addr1.exit208:                    ; preds = %buchar_dynarray_addr2.exit205
  %640 = load ptr, ptr %635, align 8, !tbaa !24
  %.unpack114 = load double, ptr %640, align 8
  %.elt115 = getelementptr inbounds nuw i8, ptr %640, i64 8
  %.unpack116 = load double, ptr %.elt115, align 8
  %641 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack114) #24
  %642 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack116) #24
  %putchar.i209 = tail call i32 @putchar(i32 105)
  %putchar.i210 = tail call i32 @putchar(i32 10)
  %643 = load ptr, ptr @__bucle.src.13.vector_matrix, align 8
  %644 = getelementptr inbounds nuw i8, ptr %643, i64 40
  %645 = load i64, ptr %644, align 8, !tbaa !26
  %646 = icmp sgt i64 %645, 1
  br i1 %646, label %buchar_dynarray_addr1.exit211, label %647

647:                                              ; preds = %buchar_dynarray_addr1.exit208
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 1, i64 noundef %645)
  unreachable

buchar_dynarray_addr1.exit211:                    ; preds = %buchar_dynarray_addr1.exit208
  %648 = load ptr, ptr %643, align 8, !tbaa !24
  %649 = getelementptr inbounds nuw i8, ptr %643, i64 24
  %650 = load i64, ptr %649, align 8, !tbaa !26
  %651 = getelementptr inbounds i8, ptr %648, i64 %650
  %.unpack119 = load double, ptr %651, align 8
  %.elt120 = getelementptr inbounds nuw i8, ptr %651, i64 8
  %.unpack121 = load double, ptr %.elt120, align 8
  %652 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack119) #24
  %653 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack121) #24
  %putchar.i212 = tail call i32 @putchar(i32 105)
  %putchar.i213 = tail call i32 @putchar(i32 10)
  store double 0.000000e+00, ptr @__bucle.src.4.zero, align 8
  store double 0x7FF8000000000000, ptr @__bucle.src.3.nan, align 8
  store double 0x7FF0000000000000, ptr @__bucle.src.8.infinity, align 8
  store i64 2, ptr %10, align 8
  %654 = call ptr @buchar_dynarray_new_shaped(i64 1, i64 16, ptr nonnull %10)
  %655 = load double, ptr @__bucle.src.8.infinity, align 8
  %656 = load ptr, ptr %654, align 8, !tbaa !24
  %657 = getelementptr inbounds nuw i8, ptr %654, i64 24
  store double %655, ptr %656, align 8
  %.repack127 = getelementptr inbounds nuw i8, ptr %656, i64 8
  store double 0.000000e+00, ptr %.repack127, align 8
  %658 = load double, ptr @__bucle.src.3.nan, align 8
  %659 = load ptr, ptr %654, align 8, !tbaa !24
  %660 = load i64, ptr %657, align 8, !tbaa !26
  %661 = getelementptr inbounds i8, ptr %659, i64 %660
  store double %658, ptr %661, align 8
  %.repack132 = getelementptr inbounds nuw i8, ptr %661, i64 8
  store double 0.000000e+00, ptr %.repack132, align 8
  store ptr %654, ptr @__bucle.src.17.infinity_then_nan, align 8
  store i64 2, ptr %11, align 8
  %662 = call ptr @buchar_dynarray_new_shaped(i64 1, i64 16, ptr nonnull %11)
  %663 = load double, ptr @__bucle.src.3.nan, align 8
  %664 = load ptr, ptr %662, align 8, !tbaa !24
  %665 = getelementptr inbounds nuw i8, ptr %662, i64 24
  store double %663, ptr %664, align 8
  %.repack137 = getelementptr inbounds nuw i8, ptr %664, i64 8
  store double 0.000000e+00, ptr %.repack137, align 8
  %666 = load double, ptr @__bucle.src.8.infinity, align 8
  %667 = load ptr, ptr %662, align 8, !tbaa !24
  %668 = load i64, ptr %665, align 8, !tbaa !26
  %669 = getelementptr inbounds i8, ptr %667, i64 %668
  store double %666, ptr %669, align 8
  %.repack142 = getelementptr inbounds nuw i8, ptr %669, i64 8
  store double 0.000000e+00, ptr %.repack142, align 8
  store ptr %662, ptr @__bucle.src.17.nan_then_infinity, align 8
  store i64 2, ptr %12, align 8
  %670 = call ptr @buchar_dynarray_new_shaped(i64 1, i64 16, ptr nonnull %12)
  %671 = load double, ptr @__bucle.src.8.infinity, align 8
  %672 = load ptr, ptr %670, align 8, !tbaa !24
  %673 = getelementptr inbounds nuw i8, ptr %670, i64 24
  store double %671, ptr %672, align 8
  %.repack147 = getelementptr inbounds nuw i8, ptr %672, i64 8
  store double 0.000000e+00, ptr %.repack147, align 8
  %674 = load ptr, ptr %670, align 8, !tbaa !24
  %675 = load i64, ptr %673, align 8, !tbaa !26
  %676 = getelementptr inbounds i8, ptr %674, i64 %675
  store double 1.000000e+00, ptr %676, align 8
  %.repack152 = getelementptr inbounds nuw i8, ptr %676, i64 8
  store double 0.000000e+00, ptr %.repack152, align 8
  store ptr %670, ptr @__bucle.src.12.one_infinity, align 8
  %677 = load ptr, ptr @__bucle.src.17.infinity_then_nan, align 8
  %678 = getelementptr inbounds nuw i8, ptr %677, i64 40
  %679 = load i64, ptr %678, align 8, !tbaa !26
  %680 = load ptr, ptr %677, align 8, !tbaa !24
  %681 = icmp sgt i64 %679, 0
  br i1 %681, label %.preheader.i214, label %buchar_linalg_norm_c128.exit226

.preheader.i214:                                  ; preds = %buchar_dynarray_addr1.exit211
  %682 = load double, ptr %680, align 8, !tbaa !28
  %683 = tail call double @llvm.fabs.f64(double %682)
  %684 = fcmp uno double %682, 0.000000e+00
  br i1 %684, label %buchar_linalg_norm_c128.exit226, label %.lr.ph.i215

.lr.ph.i215:                                      ; preds = %.preheader.i214, %.backedge.i219
  %685 = phi double [ %739, %.backedge.i219 ], [ %683, %.preheader.i214 ]
  %.pn.i216 = phi ptr [ %737, %.backedge.i219 ], [ %680, %.preheader.i214 ]
  %686 = phi double [ %738, %.backedge.i219 ], [ %682, %.preheader.i214 ]
  %687 = phi double [ %.be13.i225, %.backedge.i219 ], [ 0.000000e+00, %.preheader.i214 ]
  %688 = phi i32 [ %.be12.i224, %.backedge.i219 ], [ 0, %.preheader.i214 ]
  %689 = phi i32 [ %.be11.i223, %.backedge.i219 ], [ 0, %.preheader.i214 ]
  %690 = phi i64 [ %.be10.i222, %.backedge.i219 ], [ 0, %.preheader.i214 ]
  %691 = phi double [ %.be9.i221, %.backedge.i219 ], [ 1.000000e+00, %.preheader.i214 ]
  %692 = phi double [ %.be.i220, %.backedge.i219 ], [ 0.000000e+00, %.preheader.i214 ]
  %.in.i217 = getelementptr inbounds nuw i8, ptr %.pn.i216, i64 8
  %693 = load double, ptr %.in.i217, align 8, !tbaa !28
  %694 = fcmp une double %685, 0x7FF0000000000000
  br i1 %694, label %695, label %708

695:                                              ; preds = %.lr.ph.i215
  %696 = fcmp oeq double %686, 0.000000e+00
  br i1 %696, label %708, label %697

697:                                              ; preds = %695
  %698 = fcmp olt double %692, %685
  br i1 %698, label %699, label %704

699:                                              ; preds = %697
  %700 = fdiv double %692, %685
  %701 = fmul double %691, %700
  %702 = fmul double %700, %701
  %703 = fadd double %702, 1.000000e+00
  br label %708

704:                                              ; preds = %697
  %705 = fdiv double %685, %692
  %706 = fmul double %705, %705
  %707 = fadd double %691, %706
  br label %708

708:                                              ; preds = %704, %699, %695, %.lr.ph.i215
  %709 = phi double [ %687, %699 ], [ %687, %704 ], [ 0x7FF0000000000000, %.lr.ph.i215 ], [ %687, %695 ]
  %710 = phi i32 [ 1, %699 ], [ 1, %704 ], [ %688, %.lr.ph.i215 ], [ %688, %695 ]
  %711 = phi i32 [ %689, %699 ], [ %689, %704 ], [ 1, %.lr.ph.i215 ], [ %689, %695 ]
  %712 = phi double [ %703, %699 ], [ %707, %704 ], [ %691, %.lr.ph.i215 ], [ %691, %695 ]
  %713 = phi double [ %685, %699 ], [ %692, %704 ], [ %692, %.lr.ph.i215 ], [ %692, %695 ]
  %714 = tail call double @llvm.fabs.f64(double %693)
  %715 = fcmp uno double %693, 0.000000e+00
  br i1 %715, label %buchar_linalg_norm_c128.exit226, label %716

716:                                              ; preds = %708
  %717 = fcmp une double %714, 0x7FF0000000000000
  br i1 %717, label %718, label %.thread.i218

718:                                              ; preds = %716
  %719 = fcmp oeq double %693, 0.000000e+00
  br i1 %719, label %731, label %720

720:                                              ; preds = %718
  %721 = fcmp olt double %713, %714
  br i1 %721, label %726, label %722

722:                                              ; preds = %720
  %723 = fdiv double %714, %713
  %724 = fmul double %723, %723
  %725 = fadd double %712, %724
  br label %731

726:                                              ; preds = %720
  %727 = fdiv double %713, %714
  %728 = fmul double %712, %727
  %729 = fmul double %727, %728
  %730 = fadd double %729, 1.000000e+00
  br label %731

731:                                              ; preds = %726, %722, %718
  %732 = phi i32 [ 1, %726 ], [ 1, %722 ], [ %710, %718 ]
  %733 = phi double [ %730, %726 ], [ %725, %722 ], [ %712, %718 ]
  %734 = phi double [ %714, %726 ], [ %713, %722 ], [ %713, %718 ]
  %735 = add nuw nsw i64 %690, 1
  %736 = icmp eq i64 %735, %679
  br i1 %736, label %743, label %.backedge.i219

.backedge.i219:                                   ; preds = %.thread.i218, %731
  %.be.i220 = phi double [ %734, %731 ], [ %713, %.thread.i218 ]
  %.be9.i221 = phi double [ %733, %731 ], [ %712, %.thread.i218 ]
  %.be10.i222 = phi i64 [ %735, %731 ], [ %741, %.thread.i218 ]
  %.be11.i223 = phi i32 [ %711, %731 ], [ 1, %.thread.i218 ]
  %.be12.i224 = phi i32 [ %732, %731 ], [ %710, %.thread.i218 ]
  %.be13.i225 = phi double [ %709, %731 ], [ 0x7FF0000000000000, %.thread.i218 ]
  %737 = getelementptr inbounds { double, double }, ptr %680, i64 %.be10.i222
  %738 = load double, ptr %737, align 8, !tbaa !28
  %739 = tail call double @llvm.fabs.f64(double %738)
  %740 = fcmp uno double %738, 0.000000e+00
  br i1 %740, label %buchar_linalg_norm_c128.exit226, label %.lr.ph.i215, !llvm.loop !32

.thread.i218:                                     ; preds = %716
  %741 = add nuw nsw i64 %690, 1
  %742 = icmp eq i64 %741, %679
  br i1 %742, label %buchar_linalg_norm_c128.exit226, label %.backedge.i219

743:                                              ; preds = %731
  %744 = icmp eq i32 %711, 0
  br i1 %744, label %745, label %buchar_linalg_norm_c128.exit226

745:                                              ; preds = %743
  %746 = tail call double @llvm.sqrt.f64(double %733)
  %747 = fmul double %734, %746
  %748 = icmp eq i32 %732, 0
  %749 = select i1 %748, double 0.000000e+00, double %747
  br label %buchar_linalg_norm_c128.exit226

buchar_linalg_norm_c128.exit226:                  ; preds = %708, %.backedge.i219, %.thread.i218, %buchar_dynarray_addr1.exit211, %.preheader.i214, %743, %745
  %750 = phi double [ 0.000000e+00, %buchar_dynarray_addr1.exit211 ], [ %709, %743 ], [ %749, %745 ], [ %683, %.preheader.i214 ], [ 0x7FF0000000000000, %.thread.i218 ], [ %714, %708 ], [ %739, %.backedge.i219 ]
  %751 = fcmp olt double %750, 1.000000e+00
  %752 = select i1 %751, ptr @.str.3, ptr @.str.4
  %753 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.118, ptr noundef nonnull %752) #24
  %putchar.i227 = tail call i32 @putchar(i32 10)
  %754 = load ptr, ptr @__bucle.src.17.infinity_then_nan, align 8
  %755 = getelementptr inbounds nuw i8, ptr %754, i64 40
  %756 = load i64, ptr %755, align 8, !tbaa !26
  %757 = load ptr, ptr %754, align 8, !tbaa !24
  %758 = icmp sgt i64 %756, 0
  br i1 %758, label %.preheader.i228, label %buchar_linalg_norm_c128.exit240

.preheader.i228:                                  ; preds = %buchar_linalg_norm_c128.exit226
  %759 = load double, ptr %757, align 8, !tbaa !28
  %760 = tail call double @llvm.fabs.f64(double %759)
  %761 = fcmp uno double %759, 0.000000e+00
  br i1 %761, label %buchar_linalg_norm_c128.exit240, label %.lr.ph.i229

.lr.ph.i229:                                      ; preds = %.preheader.i228, %.backedge.i233
  %762 = phi double [ %816, %.backedge.i233 ], [ %760, %.preheader.i228 ]
  %.pn.i230 = phi ptr [ %814, %.backedge.i233 ], [ %757, %.preheader.i228 ]
  %763 = phi double [ %815, %.backedge.i233 ], [ %759, %.preheader.i228 ]
  %764 = phi double [ %.be13.i239, %.backedge.i233 ], [ 0.000000e+00, %.preheader.i228 ]
  %765 = phi i32 [ %.be12.i238, %.backedge.i233 ], [ 0, %.preheader.i228 ]
  %766 = phi i32 [ %.be11.i237, %.backedge.i233 ], [ 0, %.preheader.i228 ]
  %767 = phi i64 [ %.be10.i236, %.backedge.i233 ], [ 0, %.preheader.i228 ]
  %768 = phi double [ %.be9.i235, %.backedge.i233 ], [ 1.000000e+00, %.preheader.i228 ]
  %769 = phi double [ %.be.i234, %.backedge.i233 ], [ 0.000000e+00, %.preheader.i228 ]
  %.in.i231 = getelementptr inbounds nuw i8, ptr %.pn.i230, i64 8
  %770 = load double, ptr %.in.i231, align 8, !tbaa !28
  %771 = fcmp une double %762, 0x7FF0000000000000
  br i1 %771, label %772, label %785

772:                                              ; preds = %.lr.ph.i229
  %773 = fcmp oeq double %763, 0.000000e+00
  br i1 %773, label %785, label %774

774:                                              ; preds = %772
  %775 = fcmp olt double %769, %762
  br i1 %775, label %776, label %781

776:                                              ; preds = %774
  %777 = fdiv double %769, %762
  %778 = fmul double %768, %777
  %779 = fmul double %777, %778
  %780 = fadd double %779, 1.000000e+00
  br label %785

781:                                              ; preds = %774
  %782 = fdiv double %762, %769
  %783 = fmul double %782, %782
  %784 = fadd double %768, %783
  br label %785

785:                                              ; preds = %781, %776, %772, %.lr.ph.i229
  %786 = phi double [ %764, %776 ], [ %764, %781 ], [ 0x7FF0000000000000, %.lr.ph.i229 ], [ %764, %772 ]
  %787 = phi i32 [ 1, %776 ], [ 1, %781 ], [ %765, %.lr.ph.i229 ], [ %765, %772 ]
  %788 = phi i32 [ %766, %776 ], [ %766, %781 ], [ 1, %.lr.ph.i229 ], [ %766, %772 ]
  %789 = phi double [ %780, %776 ], [ %784, %781 ], [ %768, %.lr.ph.i229 ], [ %768, %772 ]
  %790 = phi double [ %762, %776 ], [ %769, %781 ], [ %769, %.lr.ph.i229 ], [ %769, %772 ]
  %791 = tail call double @llvm.fabs.f64(double %770)
  %792 = fcmp uno double %770, 0.000000e+00
  br i1 %792, label %buchar_linalg_norm_c128.exit240, label %793

793:                                              ; preds = %785
  %794 = fcmp une double %791, 0x7FF0000000000000
  br i1 %794, label %795, label %.thread.i232

795:                                              ; preds = %793
  %796 = fcmp oeq double %770, 0.000000e+00
  br i1 %796, label %808, label %797

797:                                              ; preds = %795
  %798 = fcmp olt double %790, %791
  br i1 %798, label %803, label %799

799:                                              ; preds = %797
  %800 = fdiv double %791, %790
  %801 = fmul double %800, %800
  %802 = fadd double %789, %801
  br label %808

803:                                              ; preds = %797
  %804 = fdiv double %790, %791
  %805 = fmul double %789, %804
  %806 = fmul double %804, %805
  %807 = fadd double %806, 1.000000e+00
  br label %808

808:                                              ; preds = %803, %799, %795
  %809 = phi i32 [ 1, %803 ], [ 1, %799 ], [ %787, %795 ]
  %810 = phi double [ %807, %803 ], [ %802, %799 ], [ %789, %795 ]
  %811 = phi double [ %791, %803 ], [ %790, %799 ], [ %790, %795 ]
  %812 = add nuw nsw i64 %767, 1
  %813 = icmp eq i64 %812, %756
  br i1 %813, label %820, label %.backedge.i233

.backedge.i233:                                   ; preds = %.thread.i232, %808
  %.be.i234 = phi double [ %811, %808 ], [ %790, %.thread.i232 ]
  %.be9.i235 = phi double [ %810, %808 ], [ %789, %.thread.i232 ]
  %.be10.i236 = phi i64 [ %812, %808 ], [ %818, %.thread.i232 ]
  %.be11.i237 = phi i32 [ %788, %808 ], [ 1, %.thread.i232 ]
  %.be12.i238 = phi i32 [ %809, %808 ], [ %787, %.thread.i232 ]
  %.be13.i239 = phi double [ %786, %808 ], [ 0x7FF0000000000000, %.thread.i232 ]
  %814 = getelementptr inbounds { double, double }, ptr %757, i64 %.be10.i236
  %815 = load double, ptr %814, align 8, !tbaa !28
  %816 = tail call double @llvm.fabs.f64(double %815)
  %817 = fcmp uno double %815, 0.000000e+00
  br i1 %817, label %buchar_linalg_norm_c128.exit240, label %.lr.ph.i229, !llvm.loop !32

.thread.i232:                                     ; preds = %793
  %818 = add nuw nsw i64 %767, 1
  %819 = icmp eq i64 %818, %756
  br i1 %819, label %buchar_linalg_norm_c128.exit240, label %.backedge.i233

820:                                              ; preds = %808
  %821 = icmp eq i32 %788, 0
  br i1 %821, label %822, label %buchar_linalg_norm_c128.exit240

822:                                              ; preds = %820
  %823 = tail call double @llvm.sqrt.f64(double %810)
  %824 = fmul double %811, %823
  %825 = icmp eq i32 %809, 0
  %826 = select i1 %825, double 0.000000e+00, double %824
  br label %buchar_linalg_norm_c128.exit240

buchar_linalg_norm_c128.exit240:                  ; preds = %785, %.backedge.i233, %.thread.i232, %buchar_linalg_norm_c128.exit226, %.preheader.i228, %820, %822
  %827 = phi double [ 0.000000e+00, %buchar_linalg_norm_c128.exit226 ], [ %786, %820 ], [ %826, %822 ], [ %760, %.preheader.i228 ], [ 0x7FF0000000000000, %.thread.i232 ], [ %791, %785 ], [ %816, %.backedge.i233 ]
  %828 = fcmp oge double %827, 1.000000e+00
  %829 = select i1 %828, ptr @.str.3, ptr @.str.4
  %830 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.118, ptr noundef nonnull %829) #24
  %putchar.i241 = tail call i32 @putchar(i32 10)
  %831 = load ptr, ptr @__bucle.src.17.nan_then_infinity, align 8
  %832 = getelementptr inbounds nuw i8, ptr %831, i64 40
  %833 = load i64, ptr %832, align 8, !tbaa !26
  %834 = load ptr, ptr %831, align 8, !tbaa !24
  %835 = icmp sgt i64 %833, 0
  br i1 %835, label %.preheader.i242, label %buchar_linalg_norm_c128.exit254

.preheader.i242:                                  ; preds = %buchar_linalg_norm_c128.exit240
  %836 = load double, ptr %834, align 8, !tbaa !28
  %837 = tail call double @llvm.fabs.f64(double %836)
  %838 = fcmp uno double %836, 0.000000e+00
  br i1 %838, label %buchar_linalg_norm_c128.exit254, label %.lr.ph.i243

.lr.ph.i243:                                      ; preds = %.preheader.i242, %.backedge.i247
  %839 = phi double [ %893, %.backedge.i247 ], [ %837, %.preheader.i242 ]
  %.pn.i244 = phi ptr [ %891, %.backedge.i247 ], [ %834, %.preheader.i242 ]
  %840 = phi double [ %892, %.backedge.i247 ], [ %836, %.preheader.i242 ]
  %841 = phi double [ %.be13.i253, %.backedge.i247 ], [ 0.000000e+00, %.preheader.i242 ]
  %842 = phi i32 [ %.be12.i252, %.backedge.i247 ], [ 0, %.preheader.i242 ]
  %843 = phi i32 [ %.be11.i251, %.backedge.i247 ], [ 0, %.preheader.i242 ]
  %844 = phi i64 [ %.be10.i250, %.backedge.i247 ], [ 0, %.preheader.i242 ]
  %845 = phi double [ %.be9.i249, %.backedge.i247 ], [ 1.000000e+00, %.preheader.i242 ]
  %846 = phi double [ %.be.i248, %.backedge.i247 ], [ 0.000000e+00, %.preheader.i242 ]
  %.in.i245 = getelementptr inbounds nuw i8, ptr %.pn.i244, i64 8
  %847 = load double, ptr %.in.i245, align 8, !tbaa !28
  %848 = fcmp une double %839, 0x7FF0000000000000
  br i1 %848, label %849, label %862

849:                                              ; preds = %.lr.ph.i243
  %850 = fcmp oeq double %840, 0.000000e+00
  br i1 %850, label %862, label %851

851:                                              ; preds = %849
  %852 = fcmp olt double %846, %839
  br i1 %852, label %853, label %858

853:                                              ; preds = %851
  %854 = fdiv double %846, %839
  %855 = fmul double %845, %854
  %856 = fmul double %854, %855
  %857 = fadd double %856, 1.000000e+00
  br label %862

858:                                              ; preds = %851
  %859 = fdiv double %839, %846
  %860 = fmul double %859, %859
  %861 = fadd double %845, %860
  br label %862

862:                                              ; preds = %858, %853, %849, %.lr.ph.i243
  %863 = phi double [ %841, %853 ], [ %841, %858 ], [ 0x7FF0000000000000, %.lr.ph.i243 ], [ %841, %849 ]
  %864 = phi i32 [ 1, %853 ], [ 1, %858 ], [ %842, %.lr.ph.i243 ], [ %842, %849 ]
  %865 = phi i32 [ %843, %853 ], [ %843, %858 ], [ 1, %.lr.ph.i243 ], [ %843, %849 ]
  %866 = phi double [ %857, %853 ], [ %861, %858 ], [ %845, %.lr.ph.i243 ], [ %845, %849 ]
  %867 = phi double [ %839, %853 ], [ %846, %858 ], [ %846, %.lr.ph.i243 ], [ %846, %849 ]
  %868 = tail call double @llvm.fabs.f64(double %847)
  %869 = fcmp uno double %847, 0.000000e+00
  br i1 %869, label %buchar_linalg_norm_c128.exit254, label %870

870:                                              ; preds = %862
  %871 = fcmp une double %868, 0x7FF0000000000000
  br i1 %871, label %872, label %.thread.i246

872:                                              ; preds = %870
  %873 = fcmp oeq double %847, 0.000000e+00
  br i1 %873, label %885, label %874

874:                                              ; preds = %872
  %875 = fcmp olt double %867, %868
  br i1 %875, label %880, label %876

876:                                              ; preds = %874
  %877 = fdiv double %868, %867
  %878 = fmul double %877, %877
  %879 = fadd double %866, %878
  br label %885

880:                                              ; preds = %874
  %881 = fdiv double %867, %868
  %882 = fmul double %866, %881
  %883 = fmul double %881, %882
  %884 = fadd double %883, 1.000000e+00
  br label %885

885:                                              ; preds = %880, %876, %872
  %886 = phi i32 [ 1, %880 ], [ 1, %876 ], [ %864, %872 ]
  %887 = phi double [ %884, %880 ], [ %879, %876 ], [ %866, %872 ]
  %888 = phi double [ %868, %880 ], [ %867, %876 ], [ %867, %872 ]
  %889 = add nuw nsw i64 %844, 1
  %890 = icmp eq i64 %889, %833
  br i1 %890, label %897, label %.backedge.i247

.backedge.i247:                                   ; preds = %.thread.i246, %885
  %.be.i248 = phi double [ %888, %885 ], [ %867, %.thread.i246 ]
  %.be9.i249 = phi double [ %887, %885 ], [ %866, %.thread.i246 ]
  %.be10.i250 = phi i64 [ %889, %885 ], [ %895, %.thread.i246 ]
  %.be11.i251 = phi i32 [ %865, %885 ], [ 1, %.thread.i246 ]
  %.be12.i252 = phi i32 [ %886, %885 ], [ %864, %.thread.i246 ]
  %.be13.i253 = phi double [ %863, %885 ], [ 0x7FF0000000000000, %.thread.i246 ]
  %891 = getelementptr inbounds { double, double }, ptr %834, i64 %.be10.i250
  %892 = load double, ptr %891, align 8, !tbaa !28
  %893 = tail call double @llvm.fabs.f64(double %892)
  %894 = fcmp uno double %892, 0.000000e+00
  br i1 %894, label %buchar_linalg_norm_c128.exit254, label %.lr.ph.i243, !llvm.loop !32

.thread.i246:                                     ; preds = %870
  %895 = add nuw nsw i64 %844, 1
  %896 = icmp eq i64 %895, %833
  br i1 %896, label %buchar_linalg_norm_c128.exit254, label %.backedge.i247

897:                                              ; preds = %885
  %898 = icmp eq i32 %865, 0
  br i1 %898, label %899, label %buchar_linalg_norm_c128.exit254

899:                                              ; preds = %897
  %900 = tail call double @llvm.sqrt.f64(double %887)
  %901 = fmul double %888, %900
  %902 = icmp eq i32 %886, 0
  %903 = select i1 %902, double 0.000000e+00, double %901
  br label %buchar_linalg_norm_c128.exit254

buchar_linalg_norm_c128.exit254:                  ; preds = %862, %.backedge.i247, %.thread.i246, %buchar_linalg_norm_c128.exit240, %.preheader.i242, %897, %899
  %904 = phi double [ 0.000000e+00, %buchar_linalg_norm_c128.exit240 ], [ %863, %897 ], [ %903, %899 ], [ %837, %.preheader.i242 ], [ 0x7FF0000000000000, %.thread.i246 ], [ %868, %862 ], [ %893, %.backedge.i247 ]
  %905 = fcmp olt double %904, 1.000000e+00
  %906 = select i1 %905, ptr @.str.3, ptr @.str.4
  %907 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.118, ptr noundef nonnull %906) #24
  %putchar.i255 = tail call i32 @putchar(i32 10)
  %908 = load ptr, ptr @__bucle.src.17.nan_then_infinity, align 8
  %909 = getelementptr inbounds nuw i8, ptr %908, i64 40
  %910 = load i64, ptr %909, align 8, !tbaa !26
  %911 = load ptr, ptr %908, align 8, !tbaa !24
  %912 = icmp sgt i64 %910, 0
  br i1 %912, label %.preheader.i256, label %buchar_linalg_norm_c128.exit268

.preheader.i256:                                  ; preds = %buchar_linalg_norm_c128.exit254
  %913 = load double, ptr %911, align 8, !tbaa !28
  %914 = tail call double @llvm.fabs.f64(double %913)
  %915 = fcmp uno double %913, 0.000000e+00
  br i1 %915, label %buchar_linalg_norm_c128.exit268, label %.lr.ph.i257

.lr.ph.i257:                                      ; preds = %.preheader.i256, %.backedge.i261
  %916 = phi double [ %970, %.backedge.i261 ], [ %914, %.preheader.i256 ]
  %.pn.i258 = phi ptr [ %968, %.backedge.i261 ], [ %911, %.preheader.i256 ]
  %917 = phi double [ %969, %.backedge.i261 ], [ %913, %.preheader.i256 ]
  %918 = phi double [ %.be13.i267, %.backedge.i261 ], [ 0.000000e+00, %.preheader.i256 ]
  %919 = phi i32 [ %.be12.i266, %.backedge.i261 ], [ 0, %.preheader.i256 ]
  %920 = phi i32 [ %.be11.i265, %.backedge.i261 ], [ 0, %.preheader.i256 ]
  %921 = phi i64 [ %.be10.i264, %.backedge.i261 ], [ 0, %.preheader.i256 ]
  %922 = phi double [ %.be9.i263, %.backedge.i261 ], [ 1.000000e+00, %.preheader.i256 ]
  %923 = phi double [ %.be.i262, %.backedge.i261 ], [ 0.000000e+00, %.preheader.i256 ]
  %.in.i259 = getelementptr inbounds nuw i8, ptr %.pn.i258, i64 8
  %924 = load double, ptr %.in.i259, align 8, !tbaa !28
  %925 = fcmp une double %916, 0x7FF0000000000000
  br i1 %925, label %926, label %939

926:                                              ; preds = %.lr.ph.i257
  %927 = fcmp oeq double %917, 0.000000e+00
  br i1 %927, label %939, label %928

928:                                              ; preds = %926
  %929 = fcmp olt double %923, %916
  br i1 %929, label %930, label %935

930:                                              ; preds = %928
  %931 = fdiv double %923, %916
  %932 = fmul double %922, %931
  %933 = fmul double %931, %932
  %934 = fadd double %933, 1.000000e+00
  br label %939

935:                                              ; preds = %928
  %936 = fdiv double %916, %923
  %937 = fmul double %936, %936
  %938 = fadd double %922, %937
  br label %939

939:                                              ; preds = %935, %930, %926, %.lr.ph.i257
  %940 = phi double [ %918, %930 ], [ %918, %935 ], [ 0x7FF0000000000000, %.lr.ph.i257 ], [ %918, %926 ]
  %941 = phi i32 [ 1, %930 ], [ 1, %935 ], [ %919, %.lr.ph.i257 ], [ %919, %926 ]
  %942 = phi i32 [ %920, %930 ], [ %920, %935 ], [ 1, %.lr.ph.i257 ], [ %920, %926 ]
  %943 = phi double [ %934, %930 ], [ %938, %935 ], [ %922, %.lr.ph.i257 ], [ %922, %926 ]
  %944 = phi double [ %916, %930 ], [ %923, %935 ], [ %923, %.lr.ph.i257 ], [ %923, %926 ]
  %945 = tail call double @llvm.fabs.f64(double %924)
  %946 = fcmp uno double %924, 0.000000e+00
  br i1 %946, label %buchar_linalg_norm_c128.exit268, label %947

947:                                              ; preds = %939
  %948 = fcmp une double %945, 0x7FF0000000000000
  br i1 %948, label %949, label %.thread.i260

949:                                              ; preds = %947
  %950 = fcmp oeq double %924, 0.000000e+00
  br i1 %950, label %962, label %951

951:                                              ; preds = %949
  %952 = fcmp olt double %944, %945
  br i1 %952, label %957, label %953

953:                                              ; preds = %951
  %954 = fdiv double %945, %944
  %955 = fmul double %954, %954
  %956 = fadd double %943, %955
  br label %962

957:                                              ; preds = %951
  %958 = fdiv double %944, %945
  %959 = fmul double %943, %958
  %960 = fmul double %958, %959
  %961 = fadd double %960, 1.000000e+00
  br label %962

962:                                              ; preds = %957, %953, %949
  %963 = phi i32 [ 1, %957 ], [ 1, %953 ], [ %941, %949 ]
  %964 = phi double [ %961, %957 ], [ %956, %953 ], [ %943, %949 ]
  %965 = phi double [ %945, %957 ], [ %944, %953 ], [ %944, %949 ]
  %966 = add nuw nsw i64 %921, 1
  %967 = icmp eq i64 %966, %910
  br i1 %967, label %974, label %.backedge.i261

.backedge.i261:                                   ; preds = %.thread.i260, %962
  %.be.i262 = phi double [ %965, %962 ], [ %944, %.thread.i260 ]
  %.be9.i263 = phi double [ %964, %962 ], [ %943, %.thread.i260 ]
  %.be10.i264 = phi i64 [ %966, %962 ], [ %972, %.thread.i260 ]
  %.be11.i265 = phi i32 [ %942, %962 ], [ 1, %.thread.i260 ]
  %.be12.i266 = phi i32 [ %963, %962 ], [ %941, %.thread.i260 ]
  %.be13.i267 = phi double [ %940, %962 ], [ 0x7FF0000000000000, %.thread.i260 ]
  %968 = getelementptr inbounds { double, double }, ptr %911, i64 %.be10.i264
  %969 = load double, ptr %968, align 8, !tbaa !28
  %970 = tail call double @llvm.fabs.f64(double %969)
  %971 = fcmp uno double %969, 0.000000e+00
  br i1 %971, label %buchar_linalg_norm_c128.exit268, label %.lr.ph.i257, !llvm.loop !32

.thread.i260:                                     ; preds = %947
  %972 = add nuw nsw i64 %921, 1
  %973 = icmp eq i64 %972, %910
  br i1 %973, label %buchar_linalg_norm_c128.exit268, label %.backedge.i261

974:                                              ; preds = %962
  %975 = icmp eq i32 %942, 0
  br i1 %975, label %976, label %buchar_linalg_norm_c128.exit268

976:                                              ; preds = %974
  %977 = tail call double @llvm.sqrt.f64(double %964)
  %978 = fmul double %965, %977
  %979 = icmp eq i32 %963, 0
  %980 = select i1 %979, double 0.000000e+00, double %978
  br label %buchar_linalg_norm_c128.exit268

buchar_linalg_norm_c128.exit268:                  ; preds = %939, %.backedge.i261, %.thread.i260, %buchar_linalg_norm_c128.exit254, %.preheader.i256, %974, %976
  %981 = phi double [ 0.000000e+00, %buchar_linalg_norm_c128.exit254 ], [ %940, %974 ], [ %980, %976 ], [ %914, %.preheader.i256 ], [ 0x7FF0000000000000, %.thread.i260 ], [ %945, %939 ], [ %970, %.backedge.i261 ]
  %982 = fcmp oge double %981, 1.000000e+00
  %983 = select i1 %982, ptr @.str.3, ptr @.str.4
  %984 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.118, ptr noundef nonnull %983) #24
  %putchar.i269 = tail call i32 @putchar(i32 10)
  %985 = load ptr, ptr @__bucle.src.12.one_infinity, align 8
  %986 = getelementptr inbounds nuw i8, ptr %985, i64 40
  %987 = load i64, ptr %986, align 8, !tbaa !26
  %988 = load ptr, ptr %985, align 8, !tbaa !24
  %989 = icmp sgt i64 %987, 0
  br i1 %989, label %.preheader.i270, label %buchar_linalg_norm_c128.exit282

.preheader.i270:                                  ; preds = %buchar_linalg_norm_c128.exit268
  %990 = load double, ptr %988, align 8, !tbaa !28
  %991 = tail call double @llvm.fabs.f64(double %990)
  %992 = fcmp uno double %990, 0.000000e+00
  br i1 %992, label %buchar_linalg_norm_c128.exit282, label %.lr.ph.i271

.lr.ph.i271:                                      ; preds = %.preheader.i270, %.backedge.i275
  %993 = phi double [ %1047, %.backedge.i275 ], [ %991, %.preheader.i270 ]
  %.pn.i272 = phi ptr [ %1045, %.backedge.i275 ], [ %988, %.preheader.i270 ]
  %994 = phi double [ %1046, %.backedge.i275 ], [ %990, %.preheader.i270 ]
  %995 = phi double [ %.be13.i281, %.backedge.i275 ], [ 0.000000e+00, %.preheader.i270 ]
  %996 = phi i32 [ %.be12.i280, %.backedge.i275 ], [ 0, %.preheader.i270 ]
  %997 = phi i32 [ %.be11.i279, %.backedge.i275 ], [ 0, %.preheader.i270 ]
  %998 = phi i64 [ %.be10.i278, %.backedge.i275 ], [ 0, %.preheader.i270 ]
  %999 = phi double [ %.be9.i277, %.backedge.i275 ], [ 1.000000e+00, %.preheader.i270 ]
  %1000 = phi double [ %.be.i276, %.backedge.i275 ], [ 0.000000e+00, %.preheader.i270 ]
  %.in.i273 = getelementptr inbounds nuw i8, ptr %.pn.i272, i64 8
  %1001 = load double, ptr %.in.i273, align 8, !tbaa !28
  %1002 = fcmp une double %993, 0x7FF0000000000000
  br i1 %1002, label %1003, label %1016

1003:                                             ; preds = %.lr.ph.i271
  %1004 = fcmp oeq double %994, 0.000000e+00
  br i1 %1004, label %1016, label %1005

1005:                                             ; preds = %1003
  %1006 = fcmp olt double %1000, %993
  br i1 %1006, label %1007, label %1012

1007:                                             ; preds = %1005
  %1008 = fdiv double %1000, %993
  %1009 = fmul double %999, %1008
  %1010 = fmul double %1008, %1009
  %1011 = fadd double %1010, 1.000000e+00
  br label %1016

1012:                                             ; preds = %1005
  %1013 = fdiv double %993, %1000
  %1014 = fmul double %1013, %1013
  %1015 = fadd double %999, %1014
  br label %1016

1016:                                             ; preds = %1012, %1007, %1003, %.lr.ph.i271
  %1017 = phi double [ %995, %1007 ], [ %995, %1012 ], [ 0x7FF0000000000000, %.lr.ph.i271 ], [ %995, %1003 ]
  %1018 = phi i32 [ 1, %1007 ], [ 1, %1012 ], [ %996, %.lr.ph.i271 ], [ %996, %1003 ]
  %1019 = phi i32 [ %997, %1007 ], [ %997, %1012 ], [ 1, %.lr.ph.i271 ], [ %997, %1003 ]
  %1020 = phi double [ %1011, %1007 ], [ %1015, %1012 ], [ %999, %.lr.ph.i271 ], [ %999, %1003 ]
  %1021 = phi double [ %993, %1007 ], [ %1000, %1012 ], [ %1000, %.lr.ph.i271 ], [ %1000, %1003 ]
  %1022 = tail call double @llvm.fabs.f64(double %1001)
  %1023 = fcmp uno double %1001, 0.000000e+00
  br i1 %1023, label %buchar_linalg_norm_c128.exit282, label %1024

1024:                                             ; preds = %1016
  %1025 = fcmp une double %1022, 0x7FF0000000000000
  br i1 %1025, label %1026, label %.thread.i274

1026:                                             ; preds = %1024
  %1027 = fcmp oeq double %1001, 0.000000e+00
  br i1 %1027, label %1039, label %1028

1028:                                             ; preds = %1026
  %1029 = fcmp olt double %1021, %1022
  br i1 %1029, label %1034, label %1030

1030:                                             ; preds = %1028
  %1031 = fdiv double %1022, %1021
  %1032 = fmul double %1031, %1031
  %1033 = fadd double %1020, %1032
  br label %1039

1034:                                             ; preds = %1028
  %1035 = fdiv double %1021, %1022
  %1036 = fmul double %1020, %1035
  %1037 = fmul double %1035, %1036
  %1038 = fadd double %1037, 1.000000e+00
  br label %1039

1039:                                             ; preds = %1034, %1030, %1026
  %1040 = phi i32 [ 1, %1034 ], [ 1, %1030 ], [ %1018, %1026 ]
  %1041 = phi double [ %1038, %1034 ], [ %1033, %1030 ], [ %1020, %1026 ]
  %1042 = phi double [ %1022, %1034 ], [ %1021, %1030 ], [ %1021, %1026 ]
  %1043 = add nuw nsw i64 %998, 1
  %1044 = icmp eq i64 %1043, %987
  br i1 %1044, label %1051, label %.backedge.i275

.backedge.i275:                                   ; preds = %.thread.i274, %1039
  %.be.i276 = phi double [ %1042, %1039 ], [ %1021, %.thread.i274 ]
  %.be9.i277 = phi double [ %1041, %1039 ], [ %1020, %.thread.i274 ]
  %.be10.i278 = phi i64 [ %1043, %1039 ], [ %1049, %.thread.i274 ]
  %.be11.i279 = phi i32 [ %1019, %1039 ], [ 1, %.thread.i274 ]
  %.be12.i280 = phi i32 [ %1040, %1039 ], [ %1018, %.thread.i274 ]
  %.be13.i281 = phi double [ %1017, %1039 ], [ 0x7FF0000000000000, %.thread.i274 ]
  %1045 = getelementptr inbounds { double, double }, ptr %988, i64 %.be10.i278
  %1046 = load double, ptr %1045, align 8, !tbaa !28
  %1047 = tail call double @llvm.fabs.f64(double %1046)
  %1048 = fcmp uno double %1046, 0.000000e+00
  br i1 %1048, label %buchar_linalg_norm_c128.exit282, label %.lr.ph.i271, !llvm.loop !32

.thread.i274:                                     ; preds = %1024
  %1049 = add nuw nsw i64 %998, 1
  %1050 = icmp eq i64 %1049, %987
  br i1 %1050, label %buchar_linalg_norm_c128.exit282, label %.backedge.i275

1051:                                             ; preds = %1039
  %1052 = icmp eq i32 %1019, 0
  br i1 %1052, label %1053, label %buchar_linalg_norm_c128.exit282

1053:                                             ; preds = %1051
  %1054 = tail call double @llvm.sqrt.f64(double %1041)
  %1055 = fmul double %1042, %1054
  %1056 = icmp eq i32 %1040, 0
  %1057 = select i1 %1056, double 0.000000e+00, double %1055
  br label %buchar_linalg_norm_c128.exit282

buchar_linalg_norm_c128.exit282:                  ; preds = %1016, %.backedge.i275, %.thread.i274, %buchar_linalg_norm_c128.exit268, %.preheader.i270, %1051, %1053
  %1058 = phi double [ 0.000000e+00, %buchar_linalg_norm_c128.exit268 ], [ %1017, %1051 ], [ %1057, %1053 ], [ %991, %.preheader.i270 ], [ 0x7FF0000000000000, %.thread.i274 ], [ %1022, %1016 ], [ %1047, %.backedge.i275 ]
  %1059 = fcmp oge double %1058, 1.000000e+00
  %1060 = select i1 %1059, ptr @.str.3, ptr @.str.4
  %1061 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.118, ptr noundef nonnull %1060) #24
  %putchar.i283 = tail call i32 @putchar(i32 10)
  store i64 1, ptr %13, align 8
  %1062 = call ptr @buchar_dynarray_new_shaped(i64 1, i64 16, ptr nonnull %13)
  %1063 = load ptr, ptr %1062, align 8, !tbaa !24
  store double 3.000000e+00, ptr %1063, align 8
  %.repack156 = getelementptr inbounds nuw i8, ptr %1063, i64 8
  store double 4.000000e+00, ptr %.repack156, align 8
  store ptr %1062, ptr @__bucle.src.6.finite, align 8
  %1064 = getelementptr inbounds nuw i8, ptr %1062, i64 40
  %1065 = load i64, ptr %1064, align 8, !tbaa !26
  %1066 = load ptr, ptr %1062, align 8, !tbaa !24
  %1067 = icmp sgt i64 %1065, 0
  br i1 %1067, label %.preheader.i284, label %buchar_linalg_norm_c128.exit296

.preheader.i284:                                  ; preds = %buchar_linalg_norm_c128.exit282
  %1068 = load double, ptr %1066, align 8, !tbaa !28
  %1069 = tail call double @llvm.fabs.f64(double %1068)
  %1070 = fcmp uno double %1068, 0.000000e+00
  br i1 %1070, label %buchar_linalg_norm_c128.exit296, label %.lr.ph.i285

.lr.ph.i285:                                      ; preds = %.preheader.i284, %.backedge.i289
  %1071 = phi double [ %1125, %.backedge.i289 ], [ %1069, %.preheader.i284 ]
  %.pn.i286 = phi ptr [ %1123, %.backedge.i289 ], [ %1066, %.preheader.i284 ]
  %1072 = phi double [ %1124, %.backedge.i289 ], [ %1068, %.preheader.i284 ]
  %1073 = phi double [ %.be13.i295, %.backedge.i289 ], [ 0.000000e+00, %.preheader.i284 ]
  %1074 = phi i32 [ %.be12.i294, %.backedge.i289 ], [ 0, %.preheader.i284 ]
  %1075 = phi i32 [ %.be11.i293, %.backedge.i289 ], [ 0, %.preheader.i284 ]
  %1076 = phi i64 [ %.be10.i292, %.backedge.i289 ], [ 0, %.preheader.i284 ]
  %1077 = phi double [ %.be9.i291, %.backedge.i289 ], [ 1.000000e+00, %.preheader.i284 ]
  %1078 = phi double [ %.be.i290, %.backedge.i289 ], [ 0.000000e+00, %.preheader.i284 ]
  %.in.i287 = getelementptr inbounds nuw i8, ptr %.pn.i286, i64 8
  %1079 = load double, ptr %.in.i287, align 8, !tbaa !28
  %1080 = fcmp une double %1071, 0x7FF0000000000000
  br i1 %1080, label %1081, label %1094

1081:                                             ; preds = %.lr.ph.i285
  %1082 = fcmp oeq double %1072, 0.000000e+00
  br i1 %1082, label %1094, label %1083

1083:                                             ; preds = %1081
  %1084 = fcmp olt double %1078, %1071
  br i1 %1084, label %1085, label %1090

1085:                                             ; preds = %1083
  %1086 = fdiv double %1078, %1071
  %1087 = fmul double %1077, %1086
  %1088 = fmul double %1086, %1087
  %1089 = fadd double %1088, 1.000000e+00
  br label %1094

1090:                                             ; preds = %1083
  %1091 = fdiv double %1071, %1078
  %1092 = fmul double %1091, %1091
  %1093 = fadd double %1077, %1092
  br label %1094

1094:                                             ; preds = %1090, %1085, %1081, %.lr.ph.i285
  %1095 = phi double [ %1073, %1085 ], [ %1073, %1090 ], [ 0x7FF0000000000000, %.lr.ph.i285 ], [ %1073, %1081 ]
  %1096 = phi i32 [ 1, %1085 ], [ 1, %1090 ], [ %1074, %.lr.ph.i285 ], [ %1074, %1081 ]
  %1097 = phi i32 [ %1075, %1085 ], [ %1075, %1090 ], [ 1, %.lr.ph.i285 ], [ %1075, %1081 ]
  %1098 = phi double [ %1089, %1085 ], [ %1093, %1090 ], [ %1077, %.lr.ph.i285 ], [ %1077, %1081 ]
  %1099 = phi double [ %1071, %1085 ], [ %1078, %1090 ], [ %1078, %.lr.ph.i285 ], [ %1078, %1081 ]
  %1100 = tail call double @llvm.fabs.f64(double %1079)
  %1101 = fcmp uno double %1079, 0.000000e+00
  br i1 %1101, label %buchar_linalg_norm_c128.exit296, label %1102

1102:                                             ; preds = %1094
  %1103 = fcmp une double %1100, 0x7FF0000000000000
  br i1 %1103, label %1104, label %.thread.i288

1104:                                             ; preds = %1102
  %1105 = fcmp oeq double %1079, 0.000000e+00
  br i1 %1105, label %1117, label %1106

1106:                                             ; preds = %1104
  %1107 = fcmp olt double %1099, %1100
  br i1 %1107, label %1112, label %1108

1108:                                             ; preds = %1106
  %1109 = fdiv double %1100, %1099
  %1110 = fmul double %1109, %1109
  %1111 = fadd double %1098, %1110
  br label %1117

1112:                                             ; preds = %1106
  %1113 = fdiv double %1099, %1100
  %1114 = fmul double %1098, %1113
  %1115 = fmul double %1113, %1114
  %1116 = fadd double %1115, 1.000000e+00
  br label %1117

1117:                                             ; preds = %1112, %1108, %1104
  %1118 = phi i32 [ 1, %1112 ], [ 1, %1108 ], [ %1096, %1104 ]
  %1119 = phi double [ %1116, %1112 ], [ %1111, %1108 ], [ %1098, %1104 ]
  %1120 = phi double [ %1100, %1112 ], [ %1099, %1108 ], [ %1099, %1104 ]
  %1121 = add nuw nsw i64 %1076, 1
  %1122 = icmp eq i64 %1121, %1065
  br i1 %1122, label %1129, label %.backedge.i289

.backedge.i289:                                   ; preds = %.thread.i288, %1117
  %.be.i290 = phi double [ %1120, %1117 ], [ %1099, %.thread.i288 ]
  %.be9.i291 = phi double [ %1119, %1117 ], [ %1098, %.thread.i288 ]
  %.be10.i292 = phi i64 [ %1121, %1117 ], [ %1127, %.thread.i288 ]
  %.be11.i293 = phi i32 [ %1097, %1117 ], [ 1, %.thread.i288 ]
  %.be12.i294 = phi i32 [ %1118, %1117 ], [ %1096, %.thread.i288 ]
  %.be13.i295 = phi double [ %1095, %1117 ], [ 0x7FF0000000000000, %.thread.i288 ]
  %1123 = getelementptr inbounds { double, double }, ptr %1066, i64 %.be10.i292
  %1124 = load double, ptr %1123, align 8, !tbaa !28
  %1125 = tail call double @llvm.fabs.f64(double %1124)
  %1126 = fcmp uno double %1124, 0.000000e+00
  br i1 %1126, label %buchar_linalg_norm_c128.exit296, label %.lr.ph.i285, !llvm.loop !32

.thread.i288:                                     ; preds = %1102
  %1127 = add nuw nsw i64 %1076, 1
  %1128 = icmp eq i64 %1127, %1065
  br i1 %1128, label %buchar_linalg_norm_c128.exit296, label %.backedge.i289

1129:                                             ; preds = %1117
  %1130 = icmp eq i32 %1097, 0
  br i1 %1130, label %1131, label %buchar_linalg_norm_c128.exit296

1131:                                             ; preds = %1129
  %1132 = tail call double @llvm.sqrt.f64(double %1119)
  %1133 = fmul double %1120, %1132
  %1134 = icmp eq i32 %1118, 0
  %1135 = select i1 %1134, double 0.000000e+00, double %1133
  br label %buchar_linalg_norm_c128.exit296

buchar_linalg_norm_c128.exit296:                  ; preds = %1094, %.backedge.i289, %.thread.i288, %buchar_linalg_norm_c128.exit282, %.preheader.i284, %1129, %1131
  %1136 = phi double [ 0.000000e+00, %buchar_linalg_norm_c128.exit282 ], [ %1095, %1129 ], [ %1135, %1131 ], [ %1069, %.preheader.i284 ], [ 0x7FF0000000000000, %.thread.i288 ], [ %1100, %1094 ], [ %1125, %.backedge.i289 ]
  %1137 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %1136) #24
  %putchar.i297 = tail call i32 @putchar(i32 10)
  %1138 = load ptr, ptr @__bucle.src.4.left, align 8
  %1139 = icmp eq ptr %1138, null
  br i1 %1139, label %bucle_arc_release.exit, label %do_release.i

do_release.i:                                     ; preds = %buchar_linalg_norm_c128.exit296
  %hdr.i = getelementptr i8, ptr %1138, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 4
  %rc1.i = add i64 %rc.i, -1
  store i64 %rc1.i, ptr %hdr.i, align 4
  %1140 = icmp eq i64 %rc1.i, 0
  br i1 %1140, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %do_release.i
  %tidp.i = getelementptr i8, ptr %1138, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %1141 = add i32 %tid.i, -1
  %1142 = icmp ult i32 %1141, 63
  br i1 %1142, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %1143 = icmp eq ptr %desc.i, null
  br i1 %1143, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %1144 = icmp eq ptr %dtor.i, null
  br i1 %1144, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %1138)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @free(ptr %hdr.i)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %buchar_linalg_norm_c128.exit296, %do_release.i, %skip_dtor.i
  %1145 = load ptr, ptr @__bucle.src.5.right, align 8
  %1146 = icmp eq ptr %1145, null
  br i1 %1146, label %bucle_arc_release.exit314, label %do_release.i298

do_release.i298:                                  ; preds = %bucle_arc_release.exit
  %hdr.i299 = getelementptr i8, ptr %1145, i64 -16
  %rc.i300 = load i64, ptr %hdr.i299, align 4
  %rc1.i301 = add i64 %rc.i300, -1
  store i64 %rc1.i301, ptr %hdr.i299, align 4
  %1147 = icmp eq i64 %rc1.i301, 0
  br i1 %1147, label %do_free.i302, label %bucle_arc_release.exit314

do_free.i302:                                     ; preds = %do_release.i298
  %tidp.i303 = getelementptr i8, ptr %1145, i64 -8
  %tid.i304 = load i32, ptr %tidp.i303, align 4
  %1148 = add i32 %tid.i304, -1
  %1149 = icmp ult i32 %1148, 63
  br i1 %1149, label %lookup_desc.i306, label %skip_dtor.i305

lookup_desc.i306:                                 ; preds = %do_free.i302
  %idx.i307 = zext nneg i32 %tid.i304 to i64
  %slot.i308 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i307
  %desc.i309 = load ptr, ptr %slot.i308, align 8
  %1150 = icmp eq ptr %desc.i309, null
  br i1 %1150, label %skip_dtor.i305, label %read_dtor.i310

read_dtor.i310:                                   ; preds = %lookup_desc.i306
  %dtorp.i311 = getelementptr inbounds nuw i8, ptr %desc.i309, i64 16
  %dtor.i312 = load ptr, ptr %dtorp.i311, align 8
  %1151 = icmp eq ptr %dtor.i312, null
  br i1 %1151, label %skip_dtor.i305, label %call_dtor.i313

call_dtor.i313:                                   ; preds = %read_dtor.i310
  tail call void %dtor.i312(ptr nonnull %1145)
  br label %skip_dtor.i305

skip_dtor.i305:                                   ; preds = %call_dtor.i313, %read_dtor.i310, %lookup_desc.i306, %do_free.i302
  tail call void @free(ptr %hdr.i299)
  br label %bucle_arc_release.exit314

bucle_arc_release.exit314:                        ; preds = %bucle_arc_release.exit, %do_release.i298, %skip_dtor.i305
  %1152 = load ptr, ptr @__bucle.src.11.outer_value, align 8
  %1153 = icmp eq ptr %1152, null
  br i1 %1153, label %bucle_arc_release.exit331, label %do_release.i315

do_release.i315:                                  ; preds = %bucle_arc_release.exit314
  %hdr.i316 = getelementptr i8, ptr %1152, i64 -16
  %rc.i317 = load i64, ptr %hdr.i316, align 4
  %rc1.i318 = add i64 %rc.i317, -1
  store i64 %rc1.i318, ptr %hdr.i316, align 4
  %1154 = icmp eq i64 %rc1.i318, 0
  br i1 %1154, label %do_free.i319, label %bucle_arc_release.exit331

do_free.i319:                                     ; preds = %do_release.i315
  %tidp.i320 = getelementptr i8, ptr %1152, i64 -8
  %tid.i321 = load i32, ptr %tidp.i320, align 4
  %1155 = add i32 %tid.i321, -1
  %1156 = icmp ult i32 %1155, 63
  br i1 %1156, label %lookup_desc.i323, label %skip_dtor.i322

lookup_desc.i323:                                 ; preds = %do_free.i319
  %idx.i324 = zext nneg i32 %tid.i321 to i64
  %slot.i325 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i324
  %desc.i326 = load ptr, ptr %slot.i325, align 8
  %1157 = icmp eq ptr %desc.i326, null
  br i1 %1157, label %skip_dtor.i322, label %read_dtor.i327

read_dtor.i327:                                   ; preds = %lookup_desc.i323
  %dtorp.i328 = getelementptr inbounds nuw i8, ptr %desc.i326, i64 16
  %dtor.i329 = load ptr, ptr %dtorp.i328, align 8
  %1158 = icmp eq ptr %dtor.i329, null
  br i1 %1158, label %skip_dtor.i322, label %call_dtor.i330

call_dtor.i330:                                   ; preds = %read_dtor.i327
  tail call void %dtor.i329(ptr nonnull %1152)
  br label %skip_dtor.i322

skip_dtor.i322:                                   ; preds = %call_dtor.i330, %read_dtor.i327, %lookup_desc.i323, %do_free.i319
  tail call void @free(ptr %hdr.i316)
  br label %bucle_arc_release.exit331

bucle_arc_release.exit331:                        ; preds = %bucle_arc_release.exit314, %do_release.i315, %skip_dtor.i322
  %1159 = load ptr, ptr @__bucle.src.12.matrix_value, align 8
  %1160 = icmp eq ptr %1159, null
  br i1 %1160, label %bucle_arc_release.exit348, label %do_release.i332

do_release.i332:                                  ; preds = %bucle_arc_release.exit331
  %hdr.i333 = getelementptr i8, ptr %1159, i64 -16
  %rc.i334 = load i64, ptr %hdr.i333, align 4
  %rc1.i335 = add i64 %rc.i334, -1
  store i64 %rc1.i335, ptr %hdr.i333, align 4
  %1161 = icmp eq i64 %rc1.i335, 0
  br i1 %1161, label %do_free.i336, label %bucle_arc_release.exit348

do_free.i336:                                     ; preds = %do_release.i332
  %tidp.i337 = getelementptr i8, ptr %1159, i64 -8
  %tid.i338 = load i32, ptr %tidp.i337, align 4
  %1162 = add i32 %tid.i338, -1
  %1163 = icmp ult i32 %1162, 63
  br i1 %1163, label %lookup_desc.i340, label %skip_dtor.i339

lookup_desc.i340:                                 ; preds = %do_free.i336
  %idx.i341 = zext nneg i32 %tid.i338 to i64
  %slot.i342 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i341
  %desc.i343 = load ptr, ptr %slot.i342, align 8
  %1164 = icmp eq ptr %desc.i343, null
  br i1 %1164, label %skip_dtor.i339, label %read_dtor.i344

read_dtor.i344:                                   ; preds = %lookup_desc.i340
  %dtorp.i345 = getelementptr inbounds nuw i8, ptr %desc.i343, i64 16
  %dtor.i346 = load ptr, ptr %dtorp.i345, align 8
  %1165 = icmp eq ptr %dtor.i346, null
  br i1 %1165, label %skip_dtor.i339, label %call_dtor.i347

call_dtor.i347:                                   ; preds = %read_dtor.i344
  tail call void %dtor.i346(ptr nonnull %1159)
  br label %skip_dtor.i339

skip_dtor.i339:                                   ; preds = %call_dtor.i347, %read_dtor.i344, %lookup_desc.i340, %do_free.i336
  tail call void @free(ptr %hdr.i333)
  br label %bucle_arc_release.exit348

bucle_arc_release.exit348:                        ; preds = %bucle_arc_release.exit331, %do_release.i332, %skip_dtor.i339
  %1166 = load ptr, ptr @__bucle.src.10.transposed, align 8
  %1167 = icmp eq ptr %1166, null
  br i1 %1167, label %bucle_arc_release.exit365, label %do_release.i349

do_release.i349:                                  ; preds = %bucle_arc_release.exit348
  %hdr.i350 = getelementptr i8, ptr %1166, i64 -16
  %rc.i351 = load i64, ptr %hdr.i350, align 4
  %rc1.i352 = add i64 %rc.i351, -1
  store i64 %rc1.i352, ptr %hdr.i350, align 4
  %1168 = icmp eq i64 %rc1.i352, 0
  br i1 %1168, label %do_free.i353, label %bucle_arc_release.exit365

do_free.i353:                                     ; preds = %do_release.i349
  %tidp.i354 = getelementptr i8, ptr %1166, i64 -8
  %tid.i355 = load i32, ptr %tidp.i354, align 4
  %1169 = add i32 %tid.i355, -1
  %1170 = icmp ult i32 %1169, 63
  br i1 %1170, label %lookup_desc.i357, label %skip_dtor.i356

lookup_desc.i357:                                 ; preds = %do_free.i353
  %idx.i358 = zext nneg i32 %tid.i355 to i64
  %slot.i359 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i358
  %desc.i360 = load ptr, ptr %slot.i359, align 8
  %1171 = icmp eq ptr %desc.i360, null
  br i1 %1171, label %skip_dtor.i356, label %read_dtor.i361

read_dtor.i361:                                   ; preds = %lookup_desc.i357
  %dtorp.i362 = getelementptr inbounds nuw i8, ptr %desc.i360, i64 16
  %dtor.i363 = load ptr, ptr %dtorp.i362, align 8
  %1172 = icmp eq ptr %dtor.i363, null
  br i1 %1172, label %skip_dtor.i356, label %call_dtor.i364

call_dtor.i364:                                   ; preds = %read_dtor.i361
  tail call void %dtor.i363(ptr nonnull %1166)
  br label %skip_dtor.i356

skip_dtor.i356:                                   ; preds = %call_dtor.i364, %read_dtor.i361, %lookup_desc.i357, %do_free.i353
  tail call void @free(ptr %hdr.i350)
  br label %bucle_arc_release.exit365

bucle_arc_release.exit365:                        ; preds = %bucle_arc_release.exit348, %do_release.i349, %skip_dtor.i356
  %1173 = load ptr, ptr @__bucle.src.9.adjointed, align 8
  %1174 = icmp eq ptr %1173, null
  br i1 %1174, label %bucle_arc_release.exit382, label %do_release.i366

do_release.i366:                                  ; preds = %bucle_arc_release.exit365
  %hdr.i367 = getelementptr i8, ptr %1173, i64 -16
  %rc.i368 = load i64, ptr %hdr.i367, align 4
  %rc1.i369 = add i64 %rc.i368, -1
  store i64 %rc1.i369, ptr %hdr.i367, align 4
  %1175 = icmp eq i64 %rc1.i369, 0
  br i1 %1175, label %do_free.i370, label %bucle_arc_release.exit382

do_free.i370:                                     ; preds = %do_release.i366
  %tidp.i371 = getelementptr i8, ptr %1173, i64 -8
  %tid.i372 = load i32, ptr %tidp.i371, align 4
  %1176 = add i32 %tid.i372, -1
  %1177 = icmp ult i32 %1176, 63
  br i1 %1177, label %lookup_desc.i374, label %skip_dtor.i373

lookup_desc.i374:                                 ; preds = %do_free.i370
  %idx.i375 = zext nneg i32 %tid.i372 to i64
  %slot.i376 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i375
  %desc.i377 = load ptr, ptr %slot.i376, align 8
  %1178 = icmp eq ptr %desc.i377, null
  br i1 %1178, label %skip_dtor.i373, label %read_dtor.i378

read_dtor.i378:                                   ; preds = %lookup_desc.i374
  %dtorp.i379 = getelementptr inbounds nuw i8, ptr %desc.i377, i64 16
  %dtor.i380 = load ptr, ptr %dtorp.i379, align 8
  %1179 = icmp eq ptr %dtor.i380, null
  br i1 %1179, label %skip_dtor.i373, label %call_dtor.i381

call_dtor.i381:                                   ; preds = %read_dtor.i378
  tail call void %dtor.i380(ptr nonnull %1173)
  br label %skip_dtor.i373

skip_dtor.i373:                                   ; preds = %call_dtor.i381, %read_dtor.i378, %lookup_desc.i374, %do_free.i370
  tail call void @free(ptr %hdr.i367)
  br label %bucle_arc_release.exit382

bucle_arc_release.exit382:                        ; preds = %bucle_arc_release.exit365, %do_release.i366, %skip_dtor.i373
  %1180 = load ptr, ptr @__bucle.src.8.integers, align 8
  %1181 = icmp eq ptr %1180, null
  br i1 %1181, label %bucle_arc_release.exit399, label %do_release.i383

do_release.i383:                                  ; preds = %bucle_arc_release.exit382
  %hdr.i384 = getelementptr i8, ptr %1180, i64 -16
  %rc.i385 = load i64, ptr %hdr.i384, align 4
  %rc1.i386 = add i64 %rc.i385, -1
  store i64 %rc1.i386, ptr %hdr.i384, align 4
  %1182 = icmp eq i64 %rc1.i386, 0
  br i1 %1182, label %do_free.i387, label %bucle_arc_release.exit399

do_free.i387:                                     ; preds = %do_release.i383
  %tidp.i388 = getelementptr i8, ptr %1180, i64 -8
  %tid.i389 = load i32, ptr %tidp.i388, align 4
  %1183 = add i32 %tid.i389, -1
  %1184 = icmp ult i32 %1183, 63
  br i1 %1184, label %lookup_desc.i391, label %skip_dtor.i390

lookup_desc.i391:                                 ; preds = %do_free.i387
  %idx.i392 = zext nneg i32 %tid.i389 to i64
  %slot.i393 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i392
  %desc.i394 = load ptr, ptr %slot.i393, align 8
  %1185 = icmp eq ptr %desc.i394, null
  br i1 %1185, label %skip_dtor.i390, label %read_dtor.i395

read_dtor.i395:                                   ; preds = %lookup_desc.i391
  %dtorp.i396 = getelementptr inbounds nuw i8, ptr %desc.i394, i64 16
  %dtor.i397 = load ptr, ptr %dtorp.i396, align 8
  %1186 = icmp eq ptr %dtor.i397, null
  br i1 %1186, label %skip_dtor.i390, label %call_dtor.i398

call_dtor.i398:                                   ; preds = %read_dtor.i395
  tail call void %dtor.i397(ptr nonnull %1180)
  br label %skip_dtor.i390

skip_dtor.i390:                                   ; preds = %call_dtor.i398, %read_dtor.i395, %lookup_desc.i391, %do_free.i387
  tail call void @free(ptr %hdr.i384)
  br label %bucle_arc_release.exit399

bucle_arc_release.exit399:                        ; preds = %bucle_arc_release.exit382, %do_release.i383, %skip_dtor.i390
  %1187 = load ptr, ptr @__bucle.src.12.mixed_vector, align 8
  %1188 = icmp eq ptr %1187, null
  br i1 %1188, label %bucle_arc_release.exit416, label %do_release.i400

do_release.i400:                                  ; preds = %bucle_arc_release.exit399
  %hdr.i401 = getelementptr i8, ptr %1187, i64 -16
  %rc.i402 = load i64, ptr %hdr.i401, align 4
  %rc1.i403 = add i64 %rc.i402, -1
  store i64 %rc1.i403, ptr %hdr.i401, align 4
  %1189 = icmp eq i64 %rc1.i403, 0
  br i1 %1189, label %do_free.i404, label %bucle_arc_release.exit416

do_free.i404:                                     ; preds = %do_release.i400
  %tidp.i405 = getelementptr i8, ptr %1187, i64 -8
  %tid.i406 = load i32, ptr %tidp.i405, align 4
  %1190 = add i32 %tid.i406, -1
  %1191 = icmp ult i32 %1190, 63
  br i1 %1191, label %lookup_desc.i408, label %skip_dtor.i407

lookup_desc.i408:                                 ; preds = %do_free.i404
  %idx.i409 = zext nneg i32 %tid.i406 to i64
  %slot.i410 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i409
  %desc.i411 = load ptr, ptr %slot.i410, align 8
  %1192 = icmp eq ptr %desc.i411, null
  br i1 %1192, label %skip_dtor.i407, label %read_dtor.i412

read_dtor.i412:                                   ; preds = %lookup_desc.i408
  %dtorp.i413 = getelementptr inbounds nuw i8, ptr %desc.i411, i64 16
  %dtor.i414 = load ptr, ptr %dtorp.i413, align 8
  %1193 = icmp eq ptr %dtor.i414, null
  br i1 %1193, label %skip_dtor.i407, label %call_dtor.i415

call_dtor.i415:                                   ; preds = %read_dtor.i412
  tail call void %dtor.i414(ptr nonnull %1187)
  br label %skip_dtor.i407

skip_dtor.i407:                                   ; preds = %call_dtor.i415, %read_dtor.i412, %lookup_desc.i408, %do_free.i404
  tail call void @free(ptr %hdr.i401)
  br label %bucle_arc_release.exit416

bucle_arc_release.exit416:                        ; preds = %bucle_arc_release.exit399, %do_release.i400, %skip_dtor.i407
  %1194 = load ptr, ptr @__bucle.src.12.mixed_matrix, align 8
  %1195 = icmp eq ptr %1194, null
  br i1 %1195, label %bucle_arc_release.exit433, label %do_release.i417

do_release.i417:                                  ; preds = %bucle_arc_release.exit416
  %hdr.i418 = getelementptr i8, ptr %1194, i64 -16
  %rc.i419 = load i64, ptr %hdr.i418, align 4
  %rc1.i420 = add i64 %rc.i419, -1
  store i64 %rc1.i420, ptr %hdr.i418, align 4
  %1196 = icmp eq i64 %rc1.i420, 0
  br i1 %1196, label %do_free.i421, label %bucle_arc_release.exit433

do_free.i421:                                     ; preds = %do_release.i417
  %tidp.i422 = getelementptr i8, ptr %1194, i64 -8
  %tid.i423 = load i32, ptr %tidp.i422, align 4
  %1197 = add i32 %tid.i423, -1
  %1198 = icmp ult i32 %1197, 63
  br i1 %1198, label %lookup_desc.i425, label %skip_dtor.i424

lookup_desc.i425:                                 ; preds = %do_free.i421
  %idx.i426 = zext nneg i32 %tid.i423 to i64
  %slot.i427 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i426
  %desc.i428 = load ptr, ptr %slot.i427, align 8
  %1199 = icmp eq ptr %desc.i428, null
  br i1 %1199, label %skip_dtor.i424, label %read_dtor.i429

read_dtor.i429:                                   ; preds = %lookup_desc.i425
  %dtorp.i430 = getelementptr inbounds nuw i8, ptr %desc.i428, i64 16
  %dtor.i431 = load ptr, ptr %dtorp.i430, align 8
  %1200 = icmp eq ptr %dtor.i431, null
  br i1 %1200, label %skip_dtor.i424, label %call_dtor.i432

call_dtor.i432:                                   ; preds = %read_dtor.i429
  tail call void %dtor.i431(ptr nonnull %1194)
  br label %skip_dtor.i424

skip_dtor.i424:                                   ; preds = %call_dtor.i432, %read_dtor.i429, %lookup_desc.i425, %do_free.i421
  tail call void @free(ptr %hdr.i418)
  br label %bucle_arc_release.exit433

bucle_arc_release.exit433:                        ; preds = %bucle_arc_release.exit416, %do_release.i417, %skip_dtor.i424
  %1201 = load ptr, ptr @__bucle.src.13.vector_matrix, align 8
  %1202 = icmp eq ptr %1201, null
  br i1 %1202, label %bucle_arc_release.exit450, label %do_release.i434

do_release.i434:                                  ; preds = %bucle_arc_release.exit433
  %hdr.i435 = getelementptr i8, ptr %1201, i64 -16
  %rc.i436 = load i64, ptr %hdr.i435, align 4
  %rc1.i437 = add i64 %rc.i436, -1
  store i64 %rc1.i437, ptr %hdr.i435, align 4
  %1203 = icmp eq i64 %rc1.i437, 0
  br i1 %1203, label %do_free.i438, label %bucle_arc_release.exit450

do_free.i438:                                     ; preds = %do_release.i434
  %tidp.i439 = getelementptr i8, ptr %1201, i64 -8
  %tid.i440 = load i32, ptr %tidp.i439, align 4
  %1204 = add i32 %tid.i440, -1
  %1205 = icmp ult i32 %1204, 63
  br i1 %1205, label %lookup_desc.i442, label %skip_dtor.i441

lookup_desc.i442:                                 ; preds = %do_free.i438
  %idx.i443 = zext nneg i32 %tid.i440 to i64
  %slot.i444 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i443
  %desc.i445 = load ptr, ptr %slot.i444, align 8
  %1206 = icmp eq ptr %desc.i445, null
  br i1 %1206, label %skip_dtor.i441, label %read_dtor.i446

read_dtor.i446:                                   ; preds = %lookup_desc.i442
  %dtorp.i447 = getelementptr inbounds nuw i8, ptr %desc.i445, i64 16
  %dtor.i448 = load ptr, ptr %dtorp.i447, align 8
  %1207 = icmp eq ptr %dtor.i448, null
  br i1 %1207, label %skip_dtor.i441, label %call_dtor.i449

call_dtor.i449:                                   ; preds = %read_dtor.i446
  tail call void %dtor.i448(ptr nonnull %1201)
  br label %skip_dtor.i441

skip_dtor.i441:                                   ; preds = %call_dtor.i449, %read_dtor.i446, %lookup_desc.i442, %do_free.i438
  tail call void @free(ptr %hdr.i435)
  br label %bucle_arc_release.exit450

bucle_arc_release.exit450:                        ; preds = %bucle_arc_release.exit433, %do_release.i434, %skip_dtor.i441
  %1208 = load ptr, ptr @__bucle.src.17.infinity_then_nan, align 8
  %1209 = icmp eq ptr %1208, null
  br i1 %1209, label %bucle_arc_release.exit467, label %do_release.i451

do_release.i451:                                  ; preds = %bucle_arc_release.exit450
  %hdr.i452 = getelementptr i8, ptr %1208, i64 -16
  %rc.i453 = load i64, ptr %hdr.i452, align 4
  %rc1.i454 = add i64 %rc.i453, -1
  store i64 %rc1.i454, ptr %hdr.i452, align 4
  %1210 = icmp eq i64 %rc1.i454, 0
  br i1 %1210, label %do_free.i455, label %bucle_arc_release.exit467

do_free.i455:                                     ; preds = %do_release.i451
  %tidp.i456 = getelementptr i8, ptr %1208, i64 -8
  %tid.i457 = load i32, ptr %tidp.i456, align 4
  %1211 = add i32 %tid.i457, -1
  %1212 = icmp ult i32 %1211, 63
  br i1 %1212, label %lookup_desc.i459, label %skip_dtor.i458

lookup_desc.i459:                                 ; preds = %do_free.i455
  %idx.i460 = zext nneg i32 %tid.i457 to i64
  %slot.i461 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i460
  %desc.i462 = load ptr, ptr %slot.i461, align 8
  %1213 = icmp eq ptr %desc.i462, null
  br i1 %1213, label %skip_dtor.i458, label %read_dtor.i463

read_dtor.i463:                                   ; preds = %lookup_desc.i459
  %dtorp.i464 = getelementptr inbounds nuw i8, ptr %desc.i462, i64 16
  %dtor.i465 = load ptr, ptr %dtorp.i464, align 8
  %1214 = icmp eq ptr %dtor.i465, null
  br i1 %1214, label %skip_dtor.i458, label %call_dtor.i466

call_dtor.i466:                                   ; preds = %read_dtor.i463
  tail call void %dtor.i465(ptr nonnull %1208)
  br label %skip_dtor.i458

skip_dtor.i458:                                   ; preds = %call_dtor.i466, %read_dtor.i463, %lookup_desc.i459, %do_free.i455
  tail call void @free(ptr %hdr.i452)
  br label %bucle_arc_release.exit467

bucle_arc_release.exit467:                        ; preds = %bucle_arc_release.exit450, %do_release.i451, %skip_dtor.i458
  %1215 = load ptr, ptr @__bucle.src.17.nan_then_infinity, align 8
  %1216 = icmp eq ptr %1215, null
  br i1 %1216, label %bucle_arc_release.exit484, label %do_release.i468

do_release.i468:                                  ; preds = %bucle_arc_release.exit467
  %hdr.i469 = getelementptr i8, ptr %1215, i64 -16
  %rc.i470 = load i64, ptr %hdr.i469, align 4
  %rc1.i471 = add i64 %rc.i470, -1
  store i64 %rc1.i471, ptr %hdr.i469, align 4
  %1217 = icmp eq i64 %rc1.i471, 0
  br i1 %1217, label %do_free.i472, label %bucle_arc_release.exit484

do_free.i472:                                     ; preds = %do_release.i468
  %tidp.i473 = getelementptr i8, ptr %1215, i64 -8
  %tid.i474 = load i32, ptr %tidp.i473, align 4
  %1218 = add i32 %tid.i474, -1
  %1219 = icmp ult i32 %1218, 63
  br i1 %1219, label %lookup_desc.i476, label %skip_dtor.i475

lookup_desc.i476:                                 ; preds = %do_free.i472
  %idx.i477 = zext nneg i32 %tid.i474 to i64
  %slot.i478 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i477
  %desc.i479 = load ptr, ptr %slot.i478, align 8
  %1220 = icmp eq ptr %desc.i479, null
  br i1 %1220, label %skip_dtor.i475, label %read_dtor.i480

read_dtor.i480:                                   ; preds = %lookup_desc.i476
  %dtorp.i481 = getelementptr inbounds nuw i8, ptr %desc.i479, i64 16
  %dtor.i482 = load ptr, ptr %dtorp.i481, align 8
  %1221 = icmp eq ptr %dtor.i482, null
  br i1 %1221, label %skip_dtor.i475, label %call_dtor.i483

call_dtor.i483:                                   ; preds = %read_dtor.i480
  tail call void %dtor.i482(ptr nonnull %1215)
  br label %skip_dtor.i475

skip_dtor.i475:                                   ; preds = %call_dtor.i483, %read_dtor.i480, %lookup_desc.i476, %do_free.i472
  tail call void @free(ptr %hdr.i469)
  br label %bucle_arc_release.exit484

bucle_arc_release.exit484:                        ; preds = %bucle_arc_release.exit467, %do_release.i468, %skip_dtor.i475
  %1222 = load ptr, ptr @__bucle.src.12.one_infinity, align 8
  %1223 = icmp eq ptr %1222, null
  br i1 %1223, label %bucle_arc_release.exit501, label %do_release.i485

do_release.i485:                                  ; preds = %bucle_arc_release.exit484
  %hdr.i486 = getelementptr i8, ptr %1222, i64 -16
  %rc.i487 = load i64, ptr %hdr.i486, align 4
  %rc1.i488 = add i64 %rc.i487, -1
  store i64 %rc1.i488, ptr %hdr.i486, align 4
  %1224 = icmp eq i64 %rc1.i488, 0
  br i1 %1224, label %do_free.i489, label %bucle_arc_release.exit501

do_free.i489:                                     ; preds = %do_release.i485
  %tidp.i490 = getelementptr i8, ptr %1222, i64 -8
  %tid.i491 = load i32, ptr %tidp.i490, align 4
  %1225 = add i32 %tid.i491, -1
  %1226 = icmp ult i32 %1225, 63
  br i1 %1226, label %lookup_desc.i493, label %skip_dtor.i492

lookup_desc.i493:                                 ; preds = %do_free.i489
  %idx.i494 = zext nneg i32 %tid.i491 to i64
  %slot.i495 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i494
  %desc.i496 = load ptr, ptr %slot.i495, align 8
  %1227 = icmp eq ptr %desc.i496, null
  br i1 %1227, label %skip_dtor.i492, label %read_dtor.i497

read_dtor.i497:                                   ; preds = %lookup_desc.i493
  %dtorp.i498 = getelementptr inbounds nuw i8, ptr %desc.i496, i64 16
  %dtor.i499 = load ptr, ptr %dtorp.i498, align 8
  %1228 = icmp eq ptr %dtor.i499, null
  br i1 %1228, label %skip_dtor.i492, label %call_dtor.i500

call_dtor.i500:                                   ; preds = %read_dtor.i497
  tail call void %dtor.i499(ptr nonnull %1222)
  br label %skip_dtor.i492

skip_dtor.i492:                                   ; preds = %call_dtor.i500, %read_dtor.i497, %lookup_desc.i493, %do_free.i489
  tail call void @free(ptr %hdr.i486)
  br label %bucle_arc_release.exit501

bucle_arc_release.exit501:                        ; preds = %bucle_arc_release.exit484, %do_release.i485, %skip_dtor.i492
  %1229 = load ptr, ptr @__bucle.src.6.finite, align 8
  %1230 = icmp eq ptr %1229, null
  br i1 %1230, label %bucle_arc_release.exit518, label %do_release.i502

do_release.i502:                                  ; preds = %bucle_arc_release.exit501
  %hdr.i503 = getelementptr i8, ptr %1229, i64 -16
  %rc.i504 = load i64, ptr %hdr.i503, align 4
  %rc1.i505 = add i64 %rc.i504, -1
  store i64 %rc1.i505, ptr %hdr.i503, align 4
  %1231 = icmp eq i64 %rc1.i505, 0
  br i1 %1231, label %do_free.i506, label %bucle_arc_release.exit518

do_free.i506:                                     ; preds = %do_release.i502
  %tidp.i507 = getelementptr i8, ptr %1229, i64 -8
  %tid.i508 = load i32, ptr %tidp.i507, align 4
  %1232 = add i32 %tid.i508, -1
  %1233 = icmp ult i32 %1232, 63
  br i1 %1233, label %lookup_desc.i510, label %skip_dtor.i509

lookup_desc.i510:                                 ; preds = %do_free.i506
  %idx.i511 = zext nneg i32 %tid.i508 to i64
  %slot.i512 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i511
  %desc.i513 = load ptr, ptr %slot.i512, align 8
  %1234 = icmp eq ptr %desc.i513, null
  br i1 %1234, label %skip_dtor.i509, label %read_dtor.i514

read_dtor.i514:                                   ; preds = %lookup_desc.i510
  %dtorp.i515 = getelementptr inbounds nuw i8, ptr %desc.i513, i64 16
  %dtor.i516 = load ptr, ptr %dtorp.i515, align 8
  %1235 = icmp eq ptr %dtor.i516, null
  br i1 %1235, label %skip_dtor.i509, label %call_dtor.i517

call_dtor.i517:                                   ; preds = %read_dtor.i514
  tail call void %dtor.i516(ptr nonnull %1229)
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
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.100, i64 noundef %0) #24
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_f64_noeol(double noundef %0) local_unnamed_addr #3 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %0) #24
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_bool_noeol(i1 noundef zeroext %0) local_unnamed_addr #3 {
  %2 = select i1 %0, ptr @.str.3, ptr @.str.4
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.118, ptr noundef nonnull %2) #24
  ret void
}

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #4

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @buchar_linalg_extent_error(ptr noundef %0, ptr noundef %1, i64 noundef %2, i64 noundef %3) local_unnamed_addr #5 {
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.118, ptr noundef nonnull @.str.2.96) #24
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.118, ptr noundef %0) #24
  %7 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.118, ptr noundef nonnull @.str.17) #24
  %8 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.118, ptr noundef %1) #24
  %9 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.118, ptr noundef nonnull @.str.18) #24
  %10 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.100, i64 noundef %3) #24
  %11 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.118, ptr noundef nonnull @.str.19) #24
  %12 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.100, i64 noundef %2) #24
  %putchar = tail call i32 @putchar(i32 10)
  tail call void @exit(i32 noundef 1) #25
  unreachable
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_complex_noeol(double noundef %0, double noundef %1) local_unnamed_addr #3 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %0) #24
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %1) #24
  %putchar = tail call i32 @putchar(i32 105)
  ret void
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.sqrt.f64(double) #6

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
  tail call void %3(i64 2, ptr %slot.i) #24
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
  br i1 %26, label %.loopexit6, label %17, !llvm.loop !52

.loopexit6:                                       ; preds = %17, %11
  %27 = phi i64 [ %128, %11 ], [ %23, %17 ]
  %28 = icmp slt i64 %27, 0
  br i1 %28, label %29, label %30

29:                                               ; preds = %.loopexit6
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.46, i64 noundef %27) #24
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
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.46, i64 noundef %31) #24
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
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.46, i64 noundef range(i64 1, 0) %39) #24
  unreachable

54:                                               ; preds = %46
  %55 = add i64 %39, %50
  %56 = icmp slt i64 %55, 0
  br i1 %56, label %57, label %58

57:                                               ; preds = %54
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.46, i64 noundef %55) #24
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.46) #24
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
  br i1 %88, label %89, label %79, !llvm.loop !54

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
  br i1 %130, label %11, label %102, !llvm.loop !57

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
  br i1 %154, label %.loopexit, label %.preheader, !llvm.loop !58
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
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.118, ptr noundef nonnull @.str.2.48) #24
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.100, i64 noundef %0) #24
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.118, ptr noundef nonnull @.str.3.49) #24
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.100, i64 noundef %1) #24
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #25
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
define dso_local void @buchar_linalg_matvec_c128(ptr noundef writeonly captures(none) %0, ptr noundef readonly captures(none) %1, i64 noundef %2, ptr noundef readonly captures(none) %3, i64 noundef %4, i64 noundef %5, i64 noundef %6) local_unnamed_addr #18 {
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
  store <2 x double> %15, ptr %16, align 8, !tbaa !28
  %17 = add nuw nsw i64 %12, 1
  %18 = icmp eq i64 %17, %5
  br i1 %18, label %.loopexit4, label %11, !llvm.loop !38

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
  %25 = load double, ptr %24, align 8, !tbaa !28
  %26 = getelementptr inbounds nuw i8, ptr %24, i64 8
  %27 = load double, ptr %26, align 8, !tbaa !28
  br label %35

28:                                               ; preds = %19
  %29 = getelementptr inbounds double, ptr %1, i64 %22
  %30 = load double, ptr %29, align 8, !tbaa !28, !noalias !59
  br label %35

31:                                               ; preds = %19
  %32 = getelementptr inbounds i64, ptr %1, i64 %22
  %33 = load i64, ptr %32, align 8, !tbaa !26, !noalias !59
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
  %40 = load <2 x double>, ptr %39, align 8, !tbaa !28
  br label %50

41:                                               ; preds = %35
  %42 = getelementptr inbounds nuw double, ptr %3, i64 %20
  %43 = load double, ptr %42, align 8, !tbaa !28, !noalias !62
  %44 = insertelement <2 x double> <double poison, double 0.000000e+00>, double %43, i64 0
  br label %50

45:                                               ; preds = %35
  %46 = getelementptr inbounds nuw i64, ptr %3, i64 %20
  %47 = load i64, ptr %46, align 8, !tbaa !26, !noalias !62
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
  br i1 %64, label %.loopexit, label %19, !llvm.loop !42
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @buchar_linalg_matmul_c128(ptr noundef writeonly captures(none) %0, ptr noundef readonly captures(none) %1, i64 noundef %2, ptr noundef readonly captures(none) %3, i64 noundef %4, i64 noundef %5, i64 noundef %6, i64 noundef %7) local_unnamed_addr #18 {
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
  br i1 %22, label %.loopexit6, label %13, !llvm.loop !43

.loopexit:                                        ; preds = %59, %19
  %23 = phi <2 x double> [ zeroinitializer, %19 ], [ %71, %59 ]
  %24 = getelementptr { double, double }, ptr %18, i64 %20
  store <2 x double> %23, ptr %24, align 8, !tbaa !28
  %25 = add nuw nsw i64 %20, 1
  %26 = icmp eq i64 %25, %7
  br i1 %26, label %.loopexit5, label %19, !llvm.loop !44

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
  %32 = load double, ptr %31, align 8, !tbaa !28
  %33 = getelementptr inbounds nuw i8, ptr %31, i64 8
  %34 = load double, ptr %33, align 8, !tbaa !28
  br label %42

35:                                               ; preds = %.preheader
  %36 = getelementptr inbounds double, ptr %1, i64 %29
  %37 = load double, ptr %36, align 8, !tbaa !28, !noalias !65
  br label %42

38:                                               ; preds = %.preheader
  %39 = getelementptr inbounds i64, ptr %1, i64 %29
  %40 = load i64, ptr %39, align 8, !tbaa !26, !noalias !65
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
  %49 = load <2 x double>, ptr %48, align 8, !tbaa !28
  br label %59

50:                                               ; preds = %42
  %51 = getelementptr inbounds double, ptr %3, i64 %46
  %52 = load double, ptr %51, align 8, !tbaa !28, !noalias !68
  %53 = insertelement <2 x double> <double poison, double 0.000000e+00>, double %52, i64 0
  br label %59

54:                                               ; preds = %42
  %55 = getelementptr inbounds i64, ptr %3, i64 %46
  %56 = load i64, ptr %55, align 8, !tbaa !26, !noalias !68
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
  br i1 %73, label %.loopexit, label %.preheader, !llvm.loop !48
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
  %21 = load double, ptr %20, align 8, !tbaa !28, !noalias !71
  br label %26

22:                                               ; preds = %.preheader
  %23 = getelementptr inbounds i64, ptr %1, i64 %13
  %24 = load i64, ptr %23, align 8, !tbaa !26, !noalias !71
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
  %37 = load double, ptr %36, align 8, !tbaa !28, !noalias !74
  br label %42

38:                                               ; preds = %26
  %39 = getelementptr inbounds i64, ptr %4, i64 %29
  %40 = load i64, ptr %39, align 8, !tbaa !26, !noalias !74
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
  br i1 %55, label %.loopexit, label %.preheader, !llvm.loop !30
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: read) uwtable
define dso_local double @buchar_linalg_norm_c128(ptr noundef readonly captures(none) %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #19 {
  %4 = icmp sgt i64 %2, 0
  br i1 %4, label %.preheader, label %.thread8

.preheader:                                       ; preds = %3
  %5 = load double, ptr %0, align 8, !tbaa !28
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
  %16 = load double, ptr %.in, align 8, !tbaa !28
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
  %62 = load double, ptr %61, align 8, !tbaa !28
  %63 = tail call double @llvm.fabs.f64(double %62)
  %64 = fcmp uno double %62, 0.000000e+00
  br i1 %64, label %.thread8, label %.lr.ph, !llvm.loop !32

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
define dso_local void @buchar_linalg_outer_c128(ptr noundef writeonly captures(none) %0, ptr noundef readonly captures(none) %1, i64 noundef %2, i64 noundef %3, ptr noundef readonly captures(none) %4, i64 noundef %5, i64 noundef %6, i64 noundef %7, i64 noundef %8) local_unnamed_addr #18 {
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
  br i1 %23, label %.loopexit4, label %13, !llvm.loop !33

24:                                               ; preds = %15, %51
  %25 = phi i64 [ 0, %15 ], [ %61, %51 ]
  %26 = getelementptr { double, double }, ptr %17, i64 %25
  switch i64 %3, label %32 [
    i64 2, label %27
    i64 1, label %30
  ]

27:                                               ; preds = %24
  %28 = load double, ptr %20, align 8, !tbaa !28
  %29 = load double, ptr %21, align 8, !tbaa !28
  br label %35

30:                                               ; preds = %24
  %31 = load double, ptr %19, align 8, !tbaa !28, !noalias !77
  br label %35

32:                                               ; preds = %24
  %33 = load i64, ptr %19, align 8, !tbaa !26, !noalias !77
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
  %41 = load double, ptr %40, align 8, !tbaa !28
  %42 = getelementptr inbounds nuw i8, ptr %40, i64 8
  %43 = load double, ptr %42, align 8, !tbaa !28
  br label %51

44:                                               ; preds = %35
  %45 = getelementptr inbounds double, ptr %4, i64 %38
  %46 = load double, ptr %45, align 8, !tbaa !28, !noalias !80
  br label %51

47:                                               ; preds = %35
  %48 = getelementptr inbounds i64, ptr %4, i64 %38
  %49 = load i64, ptr %48, align 8, !tbaa !26, !noalias !80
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
  store double %56, ptr %26, align 8, !tbaa !28
  %60 = getelementptr inbounds nuw i8, ptr %26, i64 8
  store double %59, ptr %60, align 8, !tbaa !28
  %61 = add nuw nsw i64 %25, 1
  %62 = icmp eq i64 %61, %8
  br i1 %62, label %.loopexit, label %24, !llvm.loop !34
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @buchar_linalg_transpose_c128(ptr noundef writeonly captures(none) %0, ptr noundef readonly captures(none) %1, i64 noundef %2, i64 noundef %3, i64 noundef %4) local_unnamed_addr #18 {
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
  %27 = load double, ptr %25, align 8, !tbaa !28
  %28 = getelementptr inbounds nuw i8, ptr %25, i64 8
  %29 = load double, ptr %28, align 8, !tbaa !28
  %30 = fneg double %29
  store double %27, ptr %24, align 8, !tbaa !28
  %31 = getelementptr inbounds nuw i8, ptr %24, i64 8
  store double %30, ptr %31, align 8, !tbaa !28
  br label %33

32:                                               ; preds = %23
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %24, ptr noundef nonnull align 8 dereferenceable(16) %25, i64 16, i1 false), !tbaa.struct !35
  br label %33

33:                                               ; preds = %22, %32, %26, %16
  %34 = add nuw nsw i64 %17, 1
  %35 = icmp eq i64 %34, %3
  br i1 %35, label %.loopexit, label %16, !llvm.loop !36

.preheader:                                       ; preds = %19, %60
  %36 = phi i64 [ %61, %60 ], [ 0, %19 ]
  %37 = getelementptr { double, double }, ptr %21, i64 %36
  %38 = mul i64 %36, %3
  %39 = getelementptr { double, double }, ptr %18, i64 %38
  br i1 %9, label %55, label %40

40:                                               ; preds = %.preheader
  %41 = load double, ptr %39, align 8, !tbaa !28
  %42 = getelementptr inbounds nuw i8, ptr %39, i64 8
  %43 = load double, ptr %42, align 8, !tbaa !28
  %44 = fneg double %43
  store double %41, ptr %37, align 8, !tbaa !28
  %45 = getelementptr inbounds nuw i8, ptr %37, i64 8
  store double %44, ptr %45, align 8, !tbaa !28
  %46 = or disjoint i64 %36, 1
  %47 = getelementptr { double, double }, ptr %21, i64 %46
  %48 = mul i64 %46, %3
  %49 = getelementptr { double, double }, ptr %18, i64 %48
  %50 = load double, ptr %49, align 8, !tbaa !28
  %51 = getelementptr inbounds nuw i8, ptr %49, i64 8
  %52 = load double, ptr %51, align 8, !tbaa !28
  %53 = fneg double %52
  store double %50, ptr %47, align 8, !tbaa !28
  %54 = getelementptr inbounds nuw i8, ptr %47, i64 8
  store double %53, ptr %54, align 8, !tbaa !28
  br label %60

55:                                               ; preds = %.preheader
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %37, ptr noundef nonnull align 8 dereferenceable(16) %39, i64 16, i1 false), !tbaa.struct !35
  %56 = or disjoint i64 %36, 1
  %57 = getelementptr { double, double }, ptr %21, i64 %56
  %58 = mul i64 %56, %3
  %59 = getelementptr { double, double }, ptr %18, i64 %58
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %57, ptr noundef nonnull align 8 dereferenceable(16) %59, i64 16, i1 false), !tbaa.struct !35
  br label %60

60:                                               ; preds = %55, %40
  %61 = add nuw i64 %36, 2
  %62 = icmp eq i64 %61, %12
  br i1 %62, label %22, label %.preheader, !llvm.loop !37
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #5 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.118, ptr noundef nonnull @.str.94) #24
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.118, ptr noundef %0) #24
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.136)
  tail call void @exit(i32 noundef 1) #25
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #5 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.118, ptr noundef nonnull @.str.2.96) #24
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.118, ptr noundef %0) #24
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.118, ptr noundef nonnull @.str.3.97) #24
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.100, i64 noundef %1) #24
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.137)
  tail call void @exit(i32 noundef 1) #25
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
  %3 = load ptr, ptr %2, align 8, !tbaa !83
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.105) #24
  unreachable

19:                                               ; preds = %bucle_arc_alloc.exit.i
  %20 = getelementptr i8, ptr %hdr.i.i, i64 24
  store i64 %1, ptr %20, align 8, !tbaa !86
  %21 = add i64 %1, 1
  %22 = icmp slt i64 %21, 0
  br i1 %22, label %23, label %24

23:                                               ; preds = %19
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.105, i64 noundef %21) #24
  unreachable

24:                                               ; preds = %19
  %25 = tail call i64 @llvm.umax.i64(i64 %21, i64 1)
  %26 = tail call ptr @malloc(i64 noundef %25) #26
  %27 = icmp eq ptr %26, null
  br i1 %27, label %28, label %buchar_string_alloc.exit

28:                                               ; preds = %24
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.105) #24
  unreachable

buchar_string_alloc.exit:                         ; preds = %24
  %29 = getelementptr i8, ptr %hdr.i.i, i64 32
  store ptr %26, ptr %29, align 8, !tbaa !83
  store i8 0, ptr %26, align 1, !tbaa !87
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %26, ptr align 1 %0, i64 %1, i1 false)
  %30 = getelementptr inbounds i8, ptr %26, i64 %1
  store i8 0, ptr %30, align 1, !tbaa !87
  store i64 %1, ptr %payload.i.i, align 8, !tbaa !88
  ret ptr %payload.i.i
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i64 0, 2) i64 @buchar_string_eq(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #22 {
  %3 = load i64, ptr %0, align 8, !tbaa !88
  %4 = load i64, ptr %1, align 8, !tbaa !88
  %5 = icmp eq i64 %3, %4
  br i1 %5, label %6, label %14

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %8 = load ptr, ptr %7, align 8, !tbaa !83
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %10 = load ptr, ptr %9, align 8, !tbaa !83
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
  %3 = load ptr, ptr %2, align 8, !tbaa !83
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.118, ptr noundef %3) #24
  ret void
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i64 0, 2) i64 @buchar_variant_eq(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #22 {
  %3 = load i64, ptr %0, align 8, !tbaa !89
  %4 = load i64, ptr %1, align 8, !tbaa !89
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
  %38 = load i64, ptr %34, align 8, !tbaa !88
  %39 = load i64, ptr %37, align 8, !tbaa !88
  %40 = icmp eq i64 %38, %39
  br i1 %40, label %41, label %buchar_string_eq.exit

41:                                               ; preds = %31
  %42 = getelementptr inbounds nuw i8, ptr %34, i64 16
  %43 = load ptr, ptr %42, align 8, !tbaa !83
  %44 = getelementptr inbounds nuw i8, ptr %37, i64 16
  %45 = load ptr, ptr %44, align 8, !tbaa !83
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
attributes #19 = { nofree norecurse nosync nounwind memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #20 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable }
attributes #21 = { mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #22 = { mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #23 = { nofree nounwind }
attributes #24 = { nounwind }
attributes #25 = { cold noreturn nounwind }
attributes #26 = { allocsize(0) }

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
!30 = distinct !{!30, !31}
!31 = !{!"llvm.loop.mustprogress"}
!32 = distinct !{!32, !31}
!33 = distinct !{!33, !31}
!34 = distinct !{!34, !31}
!35 = !{i64 0, i64 8, !28, i64 8, i64 8, !28}
!36 = distinct !{!36, !31}
!37 = distinct !{!37, !31}
!38 = distinct !{!38, !31}
!39 = !{!40}
!40 = distinct !{!40, !41, !"buchar_linalg_load_number: argument 0"}
!41 = distinct !{!41, !"buchar_linalg_load_number"}
!42 = distinct !{!42, !31}
!43 = distinct !{!43, !31}
!44 = distinct !{!44, !31}
!45 = !{!46}
!46 = distinct !{!46, !47, !"buchar_linalg_load_number: argument 0"}
!47 = distinct !{!47, !"buchar_linalg_load_number"}
!48 = distinct !{!48, !31}
!49 = !{!50}
!50 = distinct !{!50, !51, !"buchar_linalg_load_number: argument 0"}
!51 = distinct !{!51, !"buchar_linalg_load_number"}
!52 = distinct !{!52, !53}
!53 = !{!"llvm.loop.unroll.disable"}
!54 = distinct !{!54, !31, !55, !56}
!55 = !{!"llvm.loop.isvectorized", i32 1}
!56 = !{!"llvm.loop.unroll.runtime.disable"}
!57 = distinct !{!57, !31}
!58 = distinct !{!58, !31, !55}
!59 = !{!60}
!60 = distinct !{!60, !61, !"buchar_linalg_load_number: argument 0"}
!61 = distinct !{!61, !"buchar_linalg_load_number"}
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
!83 = !{!84, !85, i64 16}
!84 = !{!"BucleString", !27, i64 0, !27, i64 8, !85, i64 16}
!85 = !{!"p1 omnipotent char", !25, i64 0}
!86 = !{!84, !27, i64 8}
!87 = !{!17, !17, i64 0}
!88 = !{!84, !27, i64 0}
!89 = !{!90, !27, i64 0}
!90 = !{!"BucharVariant", !27, i64 0, !17, i64 8}
