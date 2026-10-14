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
@.str.12.117 = private unnamed_addr constant [3 x i8] c"%s\00", align 1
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
  %14 = call noundef nonnull align 8 dereferenceable(48) ptr @buchar_dynarray_new_shaped(i64 1, i64 16, ptr nonnull %0)
  %15 = load ptr, ptr %14, align 8, !tbaa !24
  %16 = getelementptr inbounds nuw i8, ptr %14, i64 24
  store <2 x double> splat (double 1.000000e+00), ptr %15, align 8
  %17 = load ptr, ptr %14, align 8, !tbaa !24
  %18 = load i64, ptr %16, align 8, !tbaa !26
  %19 = getelementptr inbounds i8, ptr %17, i64 %18
  store <2 x double> <double 2.000000e+00, double 0.000000e+00>, ptr %19, align 8
  store ptr %14, ptr @__bucle.src.4.left, align 8
  store i64 2, ptr %1, align 8
  %20 = call noundef nonnull align 8 dereferenceable(48) ptr @buchar_dynarray_new_shaped(i64 1, i64 16, ptr nonnull %1)
  %21 = load ptr, ptr %20, align 8, !tbaa !24
  %22 = getelementptr inbounds nuw i8, ptr %20, i64 24
  store <2 x double> <double 3.000000e+00, double 0.000000e+00>, ptr %21, align 8
  %23 = load ptr, ptr %20, align 8, !tbaa !24
  %24 = load i64, ptr %22, align 8, !tbaa !26
  %25 = getelementptr inbounds i8, ptr %23, i64 %24
  store <2 x double> <double 4.000000e+00, double -1.000000e+00>, ptr %25, align 8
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
  %57 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.off0) #25
  %58 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.off64) #25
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
  br i1 %67, label %.preheader.i159, label %buchar_linalg_dot_c128.exit161

.preheader.i159:                                  ; preds = %linalg.extent.ok3, %.preheader.i159
  %68 = phi i64 [ %87, %.preheader.i159 ], [ 0, %linalg.extent.ok3 ]
  %69 = phi <2 x double> [ %86, %.preheader.i159 ], [ zeroinitializer, %linalg.extent.ok3 ]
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
  br i1 %88, label %buchar_linalg_dot_c128.exit161.loopexit, label %.preheader.i159, !llvm.loop !30

buchar_linalg_dot_c128.exit161.loopexit:          ; preds = %.preheader.i159
  %89 = extractelement <2 x double> %86, i64 0
  %90 = extractelement <2 x double> %86, i64 1
  br label %buchar_linalg_dot_c128.exit161

buchar_linalg_dot_c128.exit161:                   ; preds = %buchar_linalg_dot_c128.exit161.loopexit, %linalg.extent.ok3
  %.off0866 = phi double [ 0.000000e+00, %linalg.extent.ok3 ], [ %89, %buchar_linalg_dot_c128.exit161.loopexit ]
  %.off64867 = phi double [ 0.000000e+00, %linalg.extent.ok3 ], [ %90, %buchar_linalg_dot_c128.exit161.loopexit ]
  %91 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.off0866) #25
  %92 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.off64867) #25
  %putchar.i162 = tail call i32 @putchar(i32 105)
  %putchar.i163 = tail call i32 @putchar(i32 10)
  %93 = load ptr, ptr @__bucle.src.4.left, align 8
  %94 = getelementptr inbounds nuw i8, ptr %93, i64 40
  %95 = load i64, ptr %94, align 8, !tbaa !26
  %96 = load ptr, ptr %93, align 8, !tbaa !24
  %97 = icmp sgt i64 %95, 0
  br i1 %97, label %.preheader.i165, label %buchar_linalg_dot_c128.exit167

.preheader.i165:                                  ; preds = %buchar_linalg_dot_c128.exit161, %.preheader.i165
  %98 = phi i64 [ %112, %.preheader.i165 ], [ 0, %buchar_linalg_dot_c128.exit161 ]
  %99 = phi <2 x double> [ %111, %.preheader.i165 ], [ zeroinitializer, %buchar_linalg_dot_c128.exit161 ]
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
  br i1 %113, label %buchar_linalg_dot_c128.exit167.loopexit, label %.preheader.i165, !llvm.loop !30

buchar_linalg_dot_c128.exit167.loopexit:          ; preds = %.preheader.i165
  %114 = extractelement <2 x double> %111, i64 0
  %115 = extractelement <2 x double> %111, i64 1
  br label %buchar_linalg_dot_c128.exit167

buchar_linalg_dot_c128.exit167:                   ; preds = %buchar_linalg_dot_c128.exit167.loopexit, %buchar_linalg_dot_c128.exit161
  %.off0872 = phi double [ 0.000000e+00, %buchar_linalg_dot_c128.exit161 ], [ %114, %buchar_linalg_dot_c128.exit167.loopexit ]
  %.off64873 = phi double [ 0.000000e+00, %buchar_linalg_dot_c128.exit161 ], [ %115, %buchar_linalg_dot_c128.exit167.loopexit ]
  %116 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.off0872) #25
  %117 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.off64873) #25
  %putchar.i168 = tail call i32 @putchar(i32 105)
  %putchar.i169 = tail call i32 @putchar(i32 10)
  %118 = load ptr, ptr @__bucle.src.4.left, align 8
  %119 = getelementptr inbounds nuw i8, ptr %118, i64 40
  %120 = load i64, ptr %119, align 8, !tbaa !26
  %121 = load ptr, ptr %118, align 8, !tbaa !24
  %122 = icmp sgt i64 %120, 0
  br i1 %122, label %.preheader.preheader.i170, label %buchar_linalg_norm_c128.exit

.preheader.preheader.i170:                        ; preds = %buchar_linalg_dot_c128.exit167
  %123 = load double, ptr %121, align 8, !tbaa !28
  %124 = tail call double @llvm.fabs.f64(double %123)
  %125 = fcmp ord double %123, 0.000000e+00
  br i1 %125, label %.lr.ph.i, label %buchar_linalg_norm_c128.exit

.lr.ph.i:                                         ; preds = %.preheader.preheader.i170, %.preheader.backedge.i
  %126 = phi double [ %179, %.preheader.backedge.i ], [ %124, %.preheader.preheader.i170 ]
  %.pn.i = phi ptr [ %177, %.preheader.backedge.i ], [ %121, %.preheader.preheader.i170 ]
  %127 = phi double [ %178, %.preheader.backedge.i ], [ %123, %.preheader.preheader.i170 ]
  %128 = phi double [ %.be17.i, %.preheader.backedge.i ], [ 0.000000e+00, %.preheader.preheader.i170 ]
  %129 = phi i32 [ %.be16.i, %.preheader.backedge.i ], [ 0, %.preheader.preheader.i170 ]
  %130 = phi i32 [ %.be15.i, %.preheader.backedge.i ], [ 0, %.preheader.preheader.i170 ]
  %131 = phi i64 [ %.be14.i, %.preheader.backedge.i ], [ 0, %.preheader.preheader.i170 ]
  %132 = phi double [ %.be13.i, %.preheader.backedge.i ], [ 1.000000e+00, %.preheader.preheader.i170 ]
  %133 = phi double [ %.be.i, %.preheader.backedge.i ], [ 0.000000e+00, %.preheader.preheader.i170 ]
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
  %156 = fcmp ord double %134, 0.000000e+00
  br i1 %156, label %157, label %buchar_linalg_norm_c128.exit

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
  %.not24.not.i.not.not.not.not = icmp eq i64 %176, %120
  br i1 %.not24.not.i.not.not.not.not, label %182, label %.preheader.backedge.i

.preheader.backedge.i:                            ; preds = %.thread.i, %172
  %.be.i = phi double [ %175, %172 ], [ %154, %.thread.i ]
  %.be13.i = phi double [ %174, %172 ], [ %153, %.thread.i ]
  %.be14.i = phi i64 [ %176, %172 ], [ %181, %.thread.i ]
  %.be15.i = phi i32 [ %152, %172 ], [ 1, %.thread.i ]
  %.be16.i = phi i32 [ %173, %172 ], [ %151, %.thread.i ]
  %.be17.i = phi double [ %150, %172 ], [ 0x7FF0000000000000, %.thread.i ]
  %177 = getelementptr inbounds { double, double }, ptr %121, i64 %.be14.i
  %178 = load double, ptr %177, align 8, !tbaa !28
  %179 = tail call double @llvm.fabs.f64(double %178)
  %180 = fcmp ord double %178, 0.000000e+00
  br i1 %180, label %.lr.ph.i, label %buchar_linalg_norm_c128.exit, !llvm.loop !35

.thread.i:                                        ; preds = %157
  %181 = add nuw nsw i64 %131, 1
  %.not.not.i.not.not.not.not = icmp eq i64 %181, %120
  br i1 %.not.not.i.not.not.not.not, label %buchar_linalg_norm_c128.exit, label %.preheader.backedge.i

182:                                              ; preds = %172
  %183 = icmp eq i32 %152, 0
  br i1 %183, label %184, label %buchar_linalg_norm_c128.exit

184:                                              ; preds = %182
  %185 = tail call double @llvm.sqrt.f64(double %174)
  %186 = fmul double %175, %185
  %187 = icmp eq i32 %173, 0
  %188 = select i1 %187, double 0.000000e+00, double %186
  br label %buchar_linalg_norm_c128.exit

buchar_linalg_norm_c128.exit:                     ; preds = %149, %.preheader.backedge.i, %.thread.i, %buchar_linalg_dot_c128.exit167, %.preheader.preheader.i170, %182, %184
  %189 = phi double [ 0.000000e+00, %buchar_linalg_dot_c128.exit167 ], [ %150, %182 ], [ %188, %184 ], [ %124, %.preheader.preheader.i170 ], [ %179, %.preheader.backedge.i ], [ %155, %149 ], [ 0x7FF0000000000000, %.thread.i ]
  %190 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %189) #25
  %putchar.i172 = tail call i32 @putchar(i32 10)
  %191 = load ptr, ptr @__bucle.src.4.left, align 8
  %192 = load ptr, ptr @__bucle.src.5.right, align 8
  %193 = getelementptr inbounds nuw i8, ptr %191, i64 40
  %194 = load i64, ptr %193, align 8, !tbaa !26
  %195 = getelementptr inbounds nuw i8, ptr %192, i64 40
  %196 = load i64, ptr %195, align 8, !tbaa !26
  store i64 %194, ptr %2, align 8
  %197 = getelementptr inbounds nuw i8, ptr %2, i64 8
  store i64 %196, ptr %197, align 8
  %198 = call noundef nonnull align 8 dereferenceable(56) ptr @buchar_dynarray_new_shaped(i64 2, i64 16, ptr nonnull %2)
  %199 = load ptr, ptr %198, align 8, !tbaa !24
  %200 = load ptr, ptr %191, align 8, !tbaa !24
  %201 = load ptr, ptr %192, align 8, !tbaa !24
  %202 = icmp sgt i64 %194, 0
  br i1 %202, label %203, label %buchar_linalg_outer_c128.exit

203:                                              ; preds = %buchar_linalg_norm_c128.exit
  %204 = icmp sgt i64 %196, 0
  br label %205

205:                                              ; preds = %.loopexit.i, %203
  %206 = phi i64 [ 0, %203 ], [ %211, %.loopexit.i ]
  br i1 %204, label %207, label %.loopexit.i

207:                                              ; preds = %205
  %208 = mul i64 %206, %196
  %209 = getelementptr { double, double }, ptr %199, i64 %208
  %210 = getelementptr inbounds nuw { double, double }, ptr %200, i64 %206
  br label %213

.loopexit.i:                                      ; preds = %213, %205
  %211 = add nuw nsw i64 %206, 1
  %212 = icmp eq i64 %211, %194
  br i1 %212, label %buchar_linalg_outer_c128.exit, label %205, !llvm.loop !36

213:                                              ; preds = %213, %207
  %214 = phi i64 [ 0, %207 ], [ %231, %213 ]
  %215 = getelementptr { double, double }, ptr %209, i64 %214
  %216 = getelementptr inbounds nuw { double, double }, ptr %201, i64 %214
  %217 = load double, ptr %216, align 8, !tbaa !28
  %218 = getelementptr inbounds nuw i8, ptr %216, i64 8
  %219 = load double, ptr %218, align 8, !tbaa !28
  %220 = load <2 x double>, ptr %210, align 8, !tbaa !28
  %221 = insertelement <2 x double> poison, double %219, i64 0
  %222 = shufflevector <2 x double> %220, <2 x double> poison, <2 x i32> <i32 1, i32 0>
  %223 = shufflevector <2 x double> %221, <2 x double> poison, <2 x i32> zeroinitializer
  %224 = fmul <2 x double> %222, %223
  %225 = insertelement <2 x double> poison, double %217, i64 0
  %226 = shufflevector <2 x double> %225, <2 x double> poison, <2 x i32> zeroinitializer
  %227 = fmul <2 x double> %220, %226
  %228 = fsub <2 x double> %227, %224
  %229 = fadd <2 x double> %227, %224
  %230 = shufflevector <2 x double> %228, <2 x double> %229, <2 x i32> <i32 0, i32 3>
  store <2 x double> %230, ptr %215, align 8, !tbaa !28
  %231 = add nuw nsw i64 %214, 1
  %232 = icmp eq i64 %231, %196
  br i1 %232, label %.loopexit.i, label %213, !llvm.loop !37

buchar_linalg_outer_c128.exit:                    ; preds = %.loopexit.i, %buchar_linalg_norm_c128.exit
  store ptr %198, ptr @__bucle.src.11.outer_value, align 8
  %233 = getelementptr inbounds nuw i8, ptr %198, i64 40
  %234 = load i64, ptr %233, align 8, !tbaa !26
  %235 = icmp sgt i64 %234, 0
  br i1 %235, label %238, label %236

236:                                              ; preds = %238, %buchar_linalg_outer_c128.exit
  %237 = phi i64 [ %234, %buchar_linalg_outer_c128.exit ], [ %240, %238 ]
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 0, i64 noundef %237)
  unreachable

238:                                              ; preds = %buchar_linalg_outer_c128.exit
  %239 = getelementptr inbounds nuw i8, ptr %198, i64 48
  %240 = load i64, ptr %239, align 8, !tbaa !26
  %241 = icmp sgt i64 %240, 0
  br i1 %241, label %buchar_dynarray_addr2.exit, label %236

buchar_dynarray_addr2.exit:                       ; preds = %238
  %.unpack45 = load double, ptr %199, align 8
  %.elt46 = getelementptr inbounds nuw i8, ptr %199, i64 8
  %.unpack47 = load double, ptr %.elt46, align 8
  %242 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack45) #25
  %243 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack47) #25
  %putchar.i174 = tail call i32 @putchar(i32 105)
  %putchar.i175 = tail call i32 @putchar(i32 10)
  %244 = load ptr, ptr @__bucle.src.11.outer_value, align 8, !tbaa !24, !nonnull !38, !dereferenceable !39, !align !40, !noundef !38
  %245 = getelementptr inbounds nuw i8, ptr %244, i64 40
  %246 = load i64, ptr %245, align 8, !tbaa !26
  %247 = icmp sgt i64 %246, 0
  br i1 %247, label %251, label %248

248:                                              ; preds = %251, %buchar_dynarray_addr2.exit
  %249 = phi i64 [ %246, %buchar_dynarray_addr2.exit ], [ %253, %251 ]
  %250 = phi i64 [ 0, %buchar_dynarray_addr2.exit ], [ 1, %251 ]
  tail call fastcc void @buchar_dynarray_oob(i64 noundef %250, i64 noundef %249)
  unreachable

251:                                              ; preds = %buchar_dynarray_addr2.exit
  %252 = getelementptr inbounds nuw i8, ptr %244, i64 48
  %253 = load i64, ptr %252, align 8, !tbaa !26
  %254 = icmp sgt i64 %253, 1
  br i1 %254, label %buchar_dynarray_addr2.exit176, label %248

buchar_dynarray_addr2.exit176:                    ; preds = %251
  %255 = load ptr, ptr %244, align 8, !tbaa !24
  %256 = getelementptr inbounds nuw i8, ptr %244, i64 24
  %257 = load i64, ptr %256, align 8, !tbaa !26
  %258 = getelementptr inbounds i8, ptr %255, i64 %257
  %.unpack50 = load double, ptr %258, align 8
  %.elt51 = getelementptr inbounds nuw i8, ptr %258, i64 8
  %.unpack52 = load double, ptr %.elt51, align 8
  %259 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack50) #25
  %260 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack52) #25
  %putchar.i177 = tail call i32 @putchar(i32 105)
  %putchar.i178 = tail call i32 @putchar(i32 10)
  store i64 2, ptr %3, align 8
  %261 = getelementptr inbounds nuw i8, ptr %3, i64 8
  store i64 2, ptr %261, align 8
  %262 = call noundef nonnull align 8 dereferenceable(56) ptr @buchar_dynarray_new_shaped(i64 2, i64 16, ptr nonnull %3)
  %263 = load ptr, ptr %262, align 8, !tbaa !24
  %264 = getelementptr inbounds nuw i8, ptr %262, i64 24
  store <2 x double> <double 1.000000e+00, double 2.000000e+00>, ptr %263, align 8
  %265 = load ptr, ptr %262, align 8, !tbaa !24
  %266 = load i64, ptr %264, align 8, !tbaa !26
  %267 = getelementptr inbounds i8, ptr %265, i64 %266
  store <2 x double> <double 3.000000e+00, double 0.000000e+00>, ptr %267, align 8
  %268 = load ptr, ptr %262, align 8, !tbaa !24
  %269 = load i64, ptr %264, align 8, !tbaa !26
  %270 = shl i64 %269, 1
  %271 = getelementptr inbounds i8, ptr %268, i64 %270
  store <2 x double> <double 4.000000e+00, double 0.000000e+00>, ptr %271, align 8
  %272 = load ptr, ptr %262, align 8, !tbaa !24
  %273 = load i64, ptr %264, align 8, !tbaa !26
  %274 = mul i64 %273, 3
  %275 = getelementptr inbounds i8, ptr %272, i64 %274
  store <2 x double> <double 5.000000e+00, double -6.000000e+00>, ptr %275, align 8
  store ptr %262, ptr @__bucle.src.12.matrix_value, align 8
  %276 = getelementptr inbounds nuw i8, ptr %262, i64 40
  %277 = load i64, ptr %276, align 8, !tbaa !26
  %278 = getelementptr inbounds nuw i8, ptr %262, i64 48
  %279 = load i64, ptr %278, align 8, !tbaa !26
  store i64 %279, ptr %4, align 8
  %280 = getelementptr inbounds nuw i8, ptr %4, i64 8
  store i64 %277, ptr %280, align 8
  %281 = call noundef nonnull align 8 dereferenceable(56) ptr @buchar_dynarray_new_shaped(i64 2, i64 16, ptr nonnull %4)
  %282 = load ptr, ptr %281, align 8, !tbaa !24
  %283 = load ptr, ptr %262, align 8, !tbaa !24
  %284 = icmp sgt i64 %279, 0
  br i1 %284, label %285, label %buchar_linalg_transpose_c128.exit

285:                                              ; preds = %buchar_dynarray_addr2.exit176
  %286 = icmp sgt i64 %277, 0
  %287 = and i64 %277, 1
  %288 = icmp eq i64 %277, 1
  %289 = and i64 %277, 9223372036854775806
  %290 = icmp eq i64 %287, 0
  %291 = icmp ne i64 %287, 0
  %292 = mul i64 %289, %279
  br label %293

293:                                              ; preds = %303, %285
  %294 = phi i64 [ 0, %285 ], [ %304, %303 ]
  %295 = getelementptr { double, double }, ptr %283, i64 %294
  br i1 %286, label %296, label %303

296:                                              ; preds = %293
  %297 = mul i64 %294, %277
  %298 = getelementptr { double, double }, ptr %282, i64 %297
  br i1 %288, label %300, label %.preheader.i182

299:                                              ; preds = %.preheader.i182
  br i1 %290, label %303, label %300

300:                                              ; preds = %299, %296
  tail call void @llvm.assume(i1 %291)
  %301 = getelementptr { double, double }, ptr %298, i64 %289
  %302 = getelementptr { double, double }, ptr %295, i64 %292
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %301, ptr noundef nonnull readonly align 8 dereferenceable(16) %302, i64 16, i1 false), !tbaa.struct !41
  br label %303

303:                                              ; preds = %300, %299, %293
  %304 = add nuw nsw i64 %294, 1
  %305 = icmp eq i64 %304, %279
  br i1 %305, label %buchar_linalg_transpose_c128.exit, label %293, !llvm.loop !42

.preheader.i182:                                  ; preds = %296, %.preheader.i182
  %306 = phi i64 [ %314, %.preheader.i182 ], [ 0, %296 ]
  %307 = getelementptr { double, double }, ptr %298, i64 %306
  %308 = mul i64 %306, %279
  %309 = getelementptr { double, double }, ptr %295, i64 %308
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %307, ptr noundef nonnull readonly align 8 dereferenceable(16) %309, i64 16, i1 false), !tbaa.struct !41
  %310 = or disjoint i64 %306, 1
  %311 = getelementptr { double, double }, ptr %298, i64 %310
  %312 = mul i64 %310, %279
  %313 = getelementptr { double, double }, ptr %295, i64 %312
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %311, ptr noundef nonnull readonly align 8 dereferenceable(16) %313, i64 16, i1 false), !tbaa.struct !41
  %314 = add nuw i64 %306, 2
  %315 = icmp eq i64 %314, %289
  br i1 %315, label %299, label %.preheader.i182, !llvm.loop !43

buchar_linalg_transpose_c128.exit:                ; preds = %303, %buchar_dynarray_addr2.exit176
  store ptr %281, ptr @__bucle.src.10.transposed, align 8
  %316 = load ptr, ptr @__bucle.src.12.matrix_value, align 8
  %317 = getelementptr inbounds nuw i8, ptr %316, i64 40
  %318 = load i64, ptr %317, align 8, !tbaa !26
  %319 = getelementptr inbounds nuw i8, ptr %316, i64 48
  %320 = load i64, ptr %319, align 8, !tbaa !26
  store i64 %320, ptr %5, align 8
  %321 = getelementptr inbounds nuw i8, ptr %5, i64 8
  store i64 %318, ptr %321, align 8
  %322 = call noundef nonnull align 8 dereferenceable(56) ptr @buchar_dynarray_new_shaped(i64 2, i64 16, ptr nonnull %5)
  %323 = load ptr, ptr %322, align 8, !tbaa !24
  %324 = load ptr, ptr %316, align 8, !tbaa !24
  %325 = icmp sgt i64 %320, 0
  br i1 %325, label %326, label %buchar_linalg_transpose_c128.exit187

326:                                              ; preds = %buchar_linalg_transpose_c128.exit
  %327 = icmp sgt i64 %318, 0
  %328 = and i64 %318, 1
  %329 = icmp eq i64 %318, 1
  %330 = and i64 %318, 9223372036854775806
  %331 = icmp eq i64 %328, 0
  %332 = icmp ne i64 %328, 0
  %333 = mul i64 %330, %320
  br label %334

334:                                              ; preds = %349, %326
  %335 = phi i64 [ 0, %326 ], [ %350, %349 ]
  %336 = getelementptr { double, double }, ptr %324, i64 %335
  br i1 %327, label %337, label %349

337:                                              ; preds = %334
  %338 = mul i64 %335, %318
  %339 = getelementptr { double, double }, ptr %323, i64 %338
  br i1 %329, label %341, label %.preheader.i186

340:                                              ; preds = %.preheader.i186
  br i1 %331, label %349, label %341

341:                                              ; preds = %340, %337
  tail call void @llvm.assume(i1 %332)
  %342 = getelementptr { double, double }, ptr %339, i64 %330
  %343 = getelementptr { double, double }, ptr %336, i64 %333
  %344 = load double, ptr %343, align 8, !tbaa !28
  %345 = getelementptr inbounds nuw i8, ptr %343, i64 8
  %346 = load double, ptr %345, align 8, !tbaa !28
  %347 = fneg double %346
  store double %344, ptr %342, align 8, !tbaa !28
  %348 = getelementptr inbounds nuw i8, ptr %342, i64 8
  store double %347, ptr %348, align 8, !tbaa !28
  br label %349

349:                                              ; preds = %341, %340, %334
  %350 = add nuw nsw i64 %335, 1
  %351 = icmp eq i64 %350, %320
  br i1 %351, label %buchar_linalg_transpose_c128.exit187, label %334, !llvm.loop !42

.preheader.i186:                                  ; preds = %337, %.preheader.i186
  %352 = phi i64 [ %370, %.preheader.i186 ], [ 0, %337 ]
  %353 = getelementptr { double, double }, ptr %339, i64 %352
  %354 = mul i64 %352, %320
  %355 = getelementptr { double, double }, ptr %336, i64 %354
  %356 = load double, ptr %355, align 8, !tbaa !28
  %357 = getelementptr inbounds nuw i8, ptr %355, i64 8
  %358 = load double, ptr %357, align 8, !tbaa !28
  %359 = fneg double %358
  store double %356, ptr %353, align 8, !tbaa !28
  %360 = getelementptr inbounds nuw i8, ptr %353, i64 8
  store double %359, ptr %360, align 8, !tbaa !28
  %361 = or disjoint i64 %352, 1
  %362 = getelementptr { double, double }, ptr %339, i64 %361
  %363 = mul i64 %361, %320
  %364 = getelementptr { double, double }, ptr %336, i64 %363
  %365 = load double, ptr %364, align 8, !tbaa !28
  %366 = getelementptr inbounds nuw i8, ptr %364, i64 8
  %367 = load double, ptr %366, align 8, !tbaa !28
  %368 = fneg double %367
  store double %365, ptr %362, align 8, !tbaa !28
  %369 = getelementptr inbounds nuw i8, ptr %362, i64 8
  store double %368, ptr %369, align 8, !tbaa !28
  %370 = add nuw i64 %352, 2
  %371 = icmp eq i64 %370, %330
  br i1 %371, label %340, label %.preheader.i186, !llvm.loop !43

buchar_linalg_transpose_c128.exit187:             ; preds = %349, %buchar_linalg_transpose_c128.exit
  store ptr %322, ptr @__bucle.src.9.adjointed, align 8
  %372 = load ptr, ptr @__bucle.src.10.transposed, align 8, !tbaa !24, !nonnull !38, !dereferenceable !39, !align !40, !noundef !38
  %373 = getelementptr inbounds nuw i8, ptr %372, i64 40
  %374 = load i64, ptr %373, align 8, !tbaa !26
  %375 = icmp sgt i64 %374, 0
  br i1 %375, label %378, label %376

376:                                              ; preds = %378, %buchar_linalg_transpose_c128.exit187
  %377 = phi i64 [ %374, %buchar_linalg_transpose_c128.exit187 ], [ %380, %378 ]
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 0, i64 noundef %377)
  unreachable

378:                                              ; preds = %buchar_linalg_transpose_c128.exit187
  %379 = getelementptr inbounds nuw i8, ptr %372, i64 48
  %380 = load i64, ptr %379, align 8, !tbaa !26
  %381 = icmp sgt i64 %380, 0
  br i1 %381, label %buchar_dynarray_addr2.exit188, label %376

buchar_dynarray_addr2.exit188:                    ; preds = %378
  %382 = load ptr, ptr %372, align 8, !tbaa !24
  %.unpack71 = load double, ptr %382, align 8
  %.elt72 = getelementptr inbounds nuw i8, ptr %382, i64 8
  %.unpack73 = load double, ptr %.elt72, align 8
  %383 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack71) #25
  %384 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack73) #25
  %putchar.i189 = tail call i32 @putchar(i32 105)
  %putchar.i190 = tail call i32 @putchar(i32 10)
  %385 = load ptr, ptr @__bucle.src.10.transposed, align 8, !tbaa !24, !nonnull !38, !dereferenceable !39, !align !40, !noundef !38
  %386 = getelementptr inbounds nuw i8, ptr %385, i64 40
  %387 = load i64, ptr %386, align 8, !tbaa !26
  %388 = icmp sgt i64 %387, 0
  br i1 %388, label %392, label %389

389:                                              ; preds = %392, %buchar_dynarray_addr2.exit188
  %390 = phi i64 [ %387, %buchar_dynarray_addr2.exit188 ], [ %394, %392 ]
  %391 = phi i64 [ 0, %buchar_dynarray_addr2.exit188 ], [ 1, %392 ]
  tail call fastcc void @buchar_dynarray_oob(i64 noundef %391, i64 noundef %390)
  unreachable

392:                                              ; preds = %buchar_dynarray_addr2.exit188
  %393 = getelementptr inbounds nuw i8, ptr %385, i64 48
  %394 = load i64, ptr %393, align 8, !tbaa !26
  %395 = icmp sgt i64 %394, 1
  br i1 %395, label %buchar_dynarray_addr2.exit191, label %389

buchar_dynarray_addr2.exit191:                    ; preds = %392
  %396 = load ptr, ptr %385, align 8, !tbaa !24
  %397 = getelementptr inbounds nuw i8, ptr %385, i64 24
  %398 = load i64, ptr %397, align 8, !tbaa !26
  %399 = getelementptr inbounds i8, ptr %396, i64 %398
  %.unpack76 = load double, ptr %399, align 8
  %.elt77 = getelementptr inbounds nuw i8, ptr %399, i64 8
  %.unpack78 = load double, ptr %.elt77, align 8
  %400 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack76) #25
  %401 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack78) #25
  %putchar.i192 = tail call i32 @putchar(i32 105)
  %putchar.i193 = tail call i32 @putchar(i32 10)
  %402 = load ptr, ptr @__bucle.src.9.adjointed, align 8, !tbaa !24, !nonnull !38, !dereferenceable !39, !align !40, !noundef !38
  %403 = getelementptr inbounds nuw i8, ptr %402, i64 40
  %404 = load i64, ptr %403, align 8, !tbaa !26
  %405 = icmp sgt i64 %404, 0
  br i1 %405, label %408, label %406

406:                                              ; preds = %408, %buchar_dynarray_addr2.exit191
  %407 = phi i64 [ %404, %buchar_dynarray_addr2.exit191 ], [ %410, %408 ]
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 0, i64 noundef %407)
  unreachable

408:                                              ; preds = %buchar_dynarray_addr2.exit191
  %409 = getelementptr inbounds nuw i8, ptr %402, i64 48
  %410 = load i64, ptr %409, align 8, !tbaa !26
  %411 = icmp sgt i64 %410, 0
  br i1 %411, label %buchar_dynarray_addr2.exit194, label %406

buchar_dynarray_addr2.exit194:                    ; preds = %408
  %412 = load ptr, ptr %402, align 8, !tbaa !24
  %.unpack81 = load double, ptr %412, align 8
  %.elt82 = getelementptr inbounds nuw i8, ptr %412, i64 8
  %.unpack83 = load double, ptr %.elt82, align 8
  %413 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack81) #25
  %414 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack83) #25
  %putchar.i195 = tail call i32 @putchar(i32 105)
  %putchar.i196 = tail call i32 @putchar(i32 10)
  %415 = load ptr, ptr @__bucle.src.9.adjointed, align 8, !tbaa !24, !nonnull !38, !dereferenceable !39, !align !40, !noundef !38
  %416 = getelementptr inbounds nuw i8, ptr %415, i64 40
  %417 = load i64, ptr %416, align 8, !tbaa !26
  %418 = icmp sgt i64 %417, 0
  br i1 %418, label %422, label %419

419:                                              ; preds = %422, %buchar_dynarray_addr2.exit194
  %420 = phi i64 [ %417, %buchar_dynarray_addr2.exit194 ], [ %424, %422 ]
  %421 = phi i64 [ 0, %buchar_dynarray_addr2.exit194 ], [ 1, %422 ]
  tail call fastcc void @buchar_dynarray_oob(i64 noundef %421, i64 noundef %420)
  unreachable

422:                                              ; preds = %buchar_dynarray_addr2.exit194
  %423 = getelementptr inbounds nuw i8, ptr %415, i64 48
  %424 = load i64, ptr %423, align 8, !tbaa !26
  %425 = icmp sgt i64 %424, 1
  br i1 %425, label %buchar_dynarray_addr2.exit197, label %419

buchar_dynarray_addr2.exit197:                    ; preds = %422
  %426 = load ptr, ptr %415, align 8, !tbaa !24
  %427 = getelementptr inbounds nuw i8, ptr %415, i64 24
  %428 = load i64, ptr %427, align 8, !tbaa !26
  %429 = getelementptr inbounds i8, ptr %426, i64 %428
  %.unpack86 = load double, ptr %429, align 8
  %.elt87 = getelementptr inbounds nuw i8, ptr %429, i64 8
  %.unpack88 = load double, ptr %.elt87, align 8
  %430 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack86) #25
  %431 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack88) #25
  %putchar.i198 = tail call i32 @putchar(i32 105)
  %putchar.i199 = tail call i32 @putchar(i32 10)
  store i64 2, ptr %6, align 8
  %432 = getelementptr inbounds nuw i8, ptr %6, i64 8
  store i64 2, ptr %432, align 8
  %433 = call noundef nonnull align 8 dereferenceable(56) ptr @buchar_dynarray_new_shaped(i64 2, i64 8, ptr nonnull %6)
  %434 = load ptr, ptr %433, align 8, !tbaa !24
  %435 = getelementptr inbounds nuw i8, ptr %433, i64 24
  store i64 1, ptr %434, align 4
  %436 = load ptr, ptr %433, align 8, !tbaa !24
  %437 = load i64, ptr %435, align 8, !tbaa !26
  %438 = getelementptr inbounds i8, ptr %436, i64 %437
  store i64 2, ptr %438, align 4
  %439 = load ptr, ptr %433, align 8, !tbaa !24
  %440 = load i64, ptr %435, align 8, !tbaa !26
  %441 = shl i64 %440, 1
  %442 = getelementptr inbounds i8, ptr %439, i64 %441
  store i64 3, ptr %442, align 4
  %443 = load ptr, ptr %433, align 8, !tbaa !24
  %444 = load i64, ptr %435, align 8, !tbaa !26
  %445 = mul i64 %444, 3
  %446 = getelementptr inbounds i8, ptr %443, i64 %445
  store i64 4, ptr %446, align 4
  store ptr %433, ptr @__bucle.src.8.integers, align 8
  %447 = load ptr, ptr @__bucle.src.4.left, align 8
  %448 = getelementptr inbounds nuw i8, ptr %433, i64 48
  %449 = load i64, ptr %448, align 8, !tbaa !26
  %450 = getelementptr inbounds nuw i8, ptr %447, i64 40
  %451 = load i64, ptr %450, align 8, !tbaa !26
  %.not91 = icmp eq i64 %451, %449
  br i1 %.not91, label %linalg.extent.ok7, label %linalg.extent.err6

linalg.extent.err6:                               ; preds = %buchar_dynarray_addr2.exit197
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.415, ptr nonnull @.str.lit.416, i64 %449, i64 %451)
  unreachable

linalg.extent.ok7:                                ; preds = %buchar_dynarray_addr2.exit197
  %452 = getelementptr inbounds nuw i8, ptr %433, i64 40
  %453 = load i64, ptr %452, align 8, !tbaa !26
  store i64 %453, ptr %7, align 8
  %454 = call noundef nonnull align 8 dereferenceable(48) ptr @buchar_dynarray_new_shaped(i64 1, i64 16, ptr nonnull %7)
  %455 = load ptr, ptr %454, align 8, !tbaa !24
  %456 = load ptr, ptr %433, align 8, !tbaa !24
  %457 = load ptr, ptr %447, align 8, !tbaa !24
  %458 = icmp sgt i64 %453, 0
  br i1 %458, label %459, label %buchar_linalg_matvec_c128.exit

459:                                              ; preds = %linalg.extent.ok7
  %460 = icmp sgt i64 %449, 0
  br label %461

461:                                              ; preds = %.loopexit.i200, %459
  %462 = phi i64 [ 0, %459 ], [ %467, %.loopexit.i200 ]
  br i1 %460, label %463, label %.loopexit.i200

463:                                              ; preds = %461
  %464 = mul i64 %462, %449
  %invariant.gep = getelementptr i64, ptr %456, i64 %464
  br label %469

.loopexit.i200:                                   ; preds = %469, %461
  %465 = phi <2 x double> [ zeroinitializer, %461 ], [ %484, %469 ]
  %466 = getelementptr inbounds nuw { double, double }, ptr %455, i64 %462
  store <2 x double> %465, ptr %466, align 8, !tbaa !28
  %467 = add nuw nsw i64 %462, 1
  %468 = icmp eq i64 %467, %453
  br i1 %468, label %buchar_linalg_matvec_c128.exit, label %461, !llvm.loop !44

469:                                              ; preds = %469, %463
  %470 = phi i64 [ 0, %463 ], [ %485, %469 ]
  %471 = phi <2 x double> [ zeroinitializer, %463 ], [ %484, %469 ]
  %gep = getelementptr i64, ptr %invariant.gep, i64 %470
  %472 = load i64, ptr %gep, align 8, !tbaa !45, !noalias !47
  %473 = sitofp i64 %472 to double
  %474 = getelementptr inbounds nuw { double, double }, ptr %457, i64 %470
  %475 = load <2 x double>, ptr %474, align 8, !tbaa !28
  %476 = insertelement <2 x double> poison, double %473, i64 0
  %477 = shufflevector <2 x double> %476, <2 x double> poison, <2 x i32> zeroinitializer
  %478 = fmul <2 x double> %475, %477
  %479 = fmul <2 x double> %475, zeroinitializer
  %480 = shufflevector <2 x double> %479, <2 x double> poison, <2 x i32> <i32 1, i32 0>
  %481 = fsub <2 x double> %478, %480
  %482 = fadd <2 x double> %480, %478
  %483 = shufflevector <2 x double> %481, <2 x double> %482, <2 x i32> <i32 0, i32 3>
  %484 = fadd <2 x double> %471, %483
  %485 = add nuw nsw i64 %470, 1
  %486 = icmp eq i64 %485, %449
  br i1 %486, label %.loopexit.i200, label %469, !llvm.loop !50

buchar_linalg_matvec_c128.exit:                   ; preds = %.loopexit.i200, %linalg.extent.ok7
  store ptr %454, ptr @__bucle.src.12.mixed_vector, align 8
  %487 = load ptr, ptr @__bucle.src.12.matrix_value, align 8
  %488 = load ptr, ptr @__bucle.src.8.integers, align 8
  %489 = getelementptr inbounds nuw i8, ptr %487, i64 48
  %490 = load i64, ptr %489, align 8, !tbaa !26
  %491 = getelementptr inbounds nuw i8, ptr %488, i64 40
  %492 = load i64, ptr %491, align 8, !tbaa !26
  %.not92 = icmp eq i64 %492, %490
  br i1 %.not92, label %linalg.extent.ok9, label %linalg.extent.err8

linalg.extent.err8:                               ; preds = %buchar_linalg_matvec_c128.exit
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.415, ptr nonnull @.str.lit.416, i64 %490, i64 %492)
  unreachable

linalg.extent.ok9:                                ; preds = %buchar_linalg_matvec_c128.exit
  %493 = getelementptr inbounds nuw i8, ptr %487, i64 40
  %494 = load i64, ptr %493, align 8, !tbaa !26
  %495 = getelementptr inbounds nuw i8, ptr %488, i64 48
  %496 = load i64, ptr %495, align 8, !tbaa !26
  store i64 %494, ptr %8, align 8
  %497 = getelementptr inbounds nuw i8, ptr %8, i64 8
  store i64 %496, ptr %497, align 8
  %498 = call noundef nonnull align 8 dereferenceable(56) ptr @buchar_dynarray_new_shaped(i64 2, i64 16, ptr nonnull %8)
  %499 = load ptr, ptr %498, align 8, !tbaa !24
  %500 = load ptr, ptr %487, align 8, !tbaa !24
  %501 = load ptr, ptr %488, align 8, !tbaa !24
  %502 = icmp sgt i64 %494, 0
  br i1 %502, label %503, label %buchar_linalg_matmul_c128.exit

503:                                              ; preds = %linalg.extent.ok9
  %504 = icmp sgt i64 %496, 0
  %505 = icmp sgt i64 %490, 0
  br label %506

506:                                              ; preds = %.loopexit5.i, %503
  %507 = phi i64 [ 0, %503 ], [ %514, %.loopexit5.i ]
  br i1 %504, label %508, label %.loopexit5.i

508:                                              ; preds = %506
  %509 = mul i64 %507, %490
  %510 = mul i64 %507, %496
  %511 = getelementptr { double, double }, ptr %499, i64 %510
  %invariant.gep645 = getelementptr { double, double }, ptr %500, i64 %509
  br label %512

512:                                              ; preds = %.loopexit.i203, %508
  %513 = phi i64 [ 0, %508 ], [ %518, %.loopexit.i203 ]
  br i1 %505, label %.preheader.i205.preheader, label %.loopexit.i203

.preheader.i205.preheader:                        ; preds = %512
  %invariant.gep647 = getelementptr i64, ptr %501, i64 %513
  br label %.preheader.i205

.loopexit5.i:                                     ; preds = %.loopexit.i203, %506
  %514 = add nuw nsw i64 %507, 1
  %515 = icmp eq i64 %514, %494
  br i1 %515, label %buchar_linalg_matmul_c128.exit, label %506, !llvm.loop !51

.loopexit.i203:                                   ; preds = %.preheader.i205, %512
  %516 = phi <2 x double> [ zeroinitializer, %512 ], [ %539, %.preheader.i205 ]
  %517 = getelementptr { double, double }, ptr %511, i64 %513
  store <2 x double> %516, ptr %517, align 8, !tbaa !28
  %518 = add nuw nsw i64 %513, 1
  %519 = icmp eq i64 %518, %496
  br i1 %519, label %.loopexit5.i, label %512, !llvm.loop !52

.preheader.i205:                                  ; preds = %.preheader.i205.preheader, %.preheader.i205
  %520 = phi i64 [ %540, %.preheader.i205 ], [ 0, %.preheader.i205.preheader ]
  %521 = phi <2 x double> [ %539, %.preheader.i205 ], [ zeroinitializer, %.preheader.i205.preheader ]
  %gep646 = getelementptr { double, double }, ptr %invariant.gep645, i64 %520
  %522 = load double, ptr %gep646, align 8, !tbaa !28
  %523 = getelementptr inbounds nuw i8, ptr %gep646, i64 8
  %524 = load double, ptr %523, align 8, !tbaa !28
  %525 = mul i64 %520, %496
  %gep648 = getelementptr i64, ptr %invariant.gep647, i64 %525
  %526 = load i64, ptr %gep648, align 8, !tbaa !45, !noalias !53
  %527 = sitofp i64 %526 to double
  %528 = insertelement <2 x double> <double poison, double 0.000000e+00>, double %527, i64 0
  %529 = insertelement <2 x double> poison, double %522, i64 0
  %530 = shufflevector <2 x double> %529, <2 x double> poison, <2 x i32> zeroinitializer
  %531 = fmul <2 x double> %530, %528
  %532 = insertelement <2 x double> poison, double %524, i64 0
  %533 = shufflevector <2 x double> %532, <2 x double> poison, <2 x i32> zeroinitializer
  %534 = shufflevector <2 x double> %528, <2 x double> poison, <2 x i32> <i32 1, i32 0>
  %535 = fmul <2 x double> %533, %534
  %536 = fsub <2 x double> %531, %535
  %537 = fadd <2 x double> %531, %535
  %538 = shufflevector <2 x double> %536, <2 x double> %537, <2 x i32> <i32 0, i32 3>
  %539 = fadd <2 x double> %521, %538
  %540 = add nuw nsw i64 %520, 1
  %541 = icmp eq i64 %540, %490
  br i1 %541, label %.loopexit.i203, label %.preheader.i205, !llvm.loop !56

buchar_linalg_matmul_c128.exit:                   ; preds = %.loopexit5.i, %linalg.extent.ok9
  store ptr %498, ptr @__bucle.src.12.mixed_matrix, align 8
  %542 = load ptr, ptr @__bucle.src.4.left, align 8
  %543 = load ptr, ptr @__bucle.src.8.integers, align 8
  %544 = getelementptr inbounds nuw i8, ptr %542, i64 40
  %545 = load i64, ptr %544, align 8, !tbaa !26
  %546 = getelementptr inbounds nuw i8, ptr %543, i64 40
  %547 = load i64, ptr %546, align 8, !tbaa !26
  %.not93 = icmp eq i64 %547, %545
  br i1 %.not93, label %linalg.extent.ok11, label %linalg.extent.err10

linalg.extent.err10:                              ; preds = %buchar_linalg_matmul_c128.exit
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.415, ptr nonnull @.str.lit.416, i64 %545, i64 %547)
  unreachable

linalg.extent.ok11:                               ; preds = %buchar_linalg_matmul_c128.exit
  %548 = getelementptr inbounds nuw i8, ptr %543, i64 48
  %549 = load i64, ptr %548, align 8, !tbaa !26
  store i64 %549, ptr %9, align 8
  %550 = call noundef nonnull align 8 dereferenceable(48) ptr @buchar_dynarray_new_shaped(i64 1, i64 16, ptr nonnull %9)
  %551 = load ptr, ptr %550, align 8, !tbaa !24
  %552 = load ptr, ptr %542, align 8, !tbaa !24
  %553 = load ptr, ptr %543, align 8, !tbaa !24
  %554 = icmp sgt i64 %549, 0
  %555 = icmp sgt i64 %545, 0
  br i1 %554, label %.preheader, label %.loopexit5.i207

.preheader:                                       ; preds = %linalg.extent.ok11, %.loopexit.i209
  %556 = phi i64 [ %563, %.loopexit.i209 ], [ 0, %linalg.extent.ok11 ]
  br i1 %555, label %.preheader.i212.preheader, label %.loopexit.i209

.preheader.i212.preheader:                        ; preds = %.preheader
  %invariant.gep651 = getelementptr i64, ptr %553, i64 %556
  br label %.preheader.i212

.loopexit5.i207:                                  ; preds = %.loopexit.i209, %linalg.extent.ok11
  store ptr %550, ptr @__bucle.src.13.vector_matrix, align 8
  %557 = load ptr, ptr @__bucle.src.12.mixed_vector, align 8, !tbaa !24, !nonnull !38, !dereferenceable !57, !align !40, !noundef !38
  %558 = getelementptr inbounds nuw i8, ptr %557, i64 40
  %559 = load i64, ptr %558, align 8, !tbaa !26
  %560 = icmp sgt i64 %559, 0
  br i1 %560, label %buchar_dynarray_addr1.exit, label %587

.loopexit.i209:                                   ; preds = %.preheader.i212, %.preheader
  %561 = phi <2 x double> [ zeroinitializer, %.preheader ], [ %584, %.preheader.i212 ]
  %562 = getelementptr { double, double }, ptr %551, i64 %556
  store <2 x double> %561, ptr %562, align 8, !tbaa !28
  %563 = add nuw nsw i64 %556, 1
  %564 = icmp eq i64 %563, %549
  br i1 %564, label %.loopexit5.i207, label %.preheader, !llvm.loop !52

.preheader.i212:                                  ; preds = %.preheader.i212.preheader, %.preheader.i212
  %565 = phi i64 [ %585, %.preheader.i212 ], [ 0, %.preheader.i212.preheader ]
  %566 = phi <2 x double> [ %584, %.preheader.i212 ], [ zeroinitializer, %.preheader.i212.preheader ]
  %gep650 = getelementptr { double, double }, ptr %552, i64 %565
  %567 = load double, ptr %gep650, align 8, !tbaa !28
  %568 = getelementptr inbounds nuw i8, ptr %gep650, i64 8
  %569 = load double, ptr %568, align 8, !tbaa !28
  %570 = mul i64 %565, %549
  %gep652 = getelementptr i64, ptr %invariant.gep651, i64 %570
  %571 = load i64, ptr %gep652, align 8, !tbaa !45, !noalias !58
  %572 = sitofp i64 %571 to double
  %573 = insertelement <2 x double> <double poison, double 0.000000e+00>, double %572, i64 0
  %574 = insertelement <2 x double> poison, double %567, i64 0
  %575 = shufflevector <2 x double> %574, <2 x double> poison, <2 x i32> zeroinitializer
  %576 = fmul <2 x double> %575, %573
  %577 = insertelement <2 x double> poison, double %569, i64 0
  %578 = shufflevector <2 x double> %577, <2 x double> poison, <2 x i32> zeroinitializer
  %579 = shufflevector <2 x double> %573, <2 x double> poison, <2 x i32> <i32 1, i32 0>
  %580 = fmul <2 x double> %578, %579
  %581 = fsub <2 x double> %576, %580
  %582 = fadd <2 x double> %576, %580
  %583 = shufflevector <2 x double> %581, <2 x double> %582, <2 x i32> <i32 0, i32 3>
  %584 = fadd <2 x double> %566, %583
  %585 = add nuw nsw i64 %565, 1
  %586 = icmp eq i64 %585, %545
  br i1 %586, label %.loopexit.i209, label %.preheader.i212, !llvm.loop !56

587:                                              ; preds = %.loopexit5.i207
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 0, i64 noundef %559)
  unreachable

buchar_dynarray_addr1.exit:                       ; preds = %.loopexit5.i207
  %588 = load ptr, ptr %557, align 8, !tbaa !24
  %.unpack94 = load double, ptr %588, align 8
  %.elt95 = getelementptr inbounds nuw i8, ptr %588, i64 8
  %.unpack96 = load double, ptr %.elt95, align 8
  %589 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack94) #25
  %590 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack96) #25
  %putchar.i215 = tail call i32 @putchar(i32 105)
  %putchar.i216 = tail call i32 @putchar(i32 10)
  %591 = load ptr, ptr @__bucle.src.12.mixed_vector, align 8, !tbaa !24, !nonnull !38, !dereferenceable !57, !align !40, !noundef !38
  %592 = getelementptr inbounds nuw i8, ptr %591, i64 40
  %593 = load i64, ptr %592, align 8, !tbaa !26
  %594 = icmp sgt i64 %593, 1
  br i1 %594, label %buchar_dynarray_addr1.exit217, label %595

595:                                              ; preds = %buchar_dynarray_addr1.exit
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 1, i64 noundef %593)
  unreachable

buchar_dynarray_addr1.exit217:                    ; preds = %buchar_dynarray_addr1.exit
  %596 = load ptr, ptr %591, align 8, !tbaa !24
  %597 = getelementptr inbounds nuw i8, ptr %591, i64 24
  %598 = load i64, ptr %597, align 8, !tbaa !26
  %599 = getelementptr inbounds i8, ptr %596, i64 %598
  %.unpack99 = load double, ptr %599, align 8
  %.elt100 = getelementptr inbounds nuw i8, ptr %599, i64 8
  %.unpack101 = load double, ptr %.elt100, align 8
  %600 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack99) #25
  %601 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack101) #25
  %putchar.i218 = tail call i32 @putchar(i32 105)
  %putchar.i219 = tail call i32 @putchar(i32 10)
  %602 = load ptr, ptr @__bucle.src.12.mixed_matrix, align 8, !tbaa !24, !nonnull !38, !dereferenceable !39, !align !40, !noundef !38
  %603 = getelementptr inbounds nuw i8, ptr %602, i64 40
  %604 = load i64, ptr %603, align 8, !tbaa !26
  %605 = icmp sgt i64 %604, 0
  br i1 %605, label %608, label %606

606:                                              ; preds = %608, %buchar_dynarray_addr1.exit217
  %607 = phi i64 [ %604, %buchar_dynarray_addr1.exit217 ], [ %610, %608 ]
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 0, i64 noundef %607)
  unreachable

608:                                              ; preds = %buchar_dynarray_addr1.exit217
  %609 = getelementptr inbounds nuw i8, ptr %602, i64 48
  %610 = load i64, ptr %609, align 8, !tbaa !26
  %611 = icmp sgt i64 %610, 0
  br i1 %611, label %buchar_dynarray_addr2.exit220, label %606

buchar_dynarray_addr2.exit220:                    ; preds = %608
  %612 = load ptr, ptr %602, align 8, !tbaa !24
  %.unpack104 = load double, ptr %612, align 8
  %.elt105 = getelementptr inbounds nuw i8, ptr %612, i64 8
  %.unpack106 = load double, ptr %.elt105, align 8
  %613 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack104) #25
  %614 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack106) #25
  %putchar.i221 = tail call i32 @putchar(i32 105)
  %putchar.i222 = tail call i32 @putchar(i32 10)
  %615 = load ptr, ptr @__bucle.src.12.mixed_matrix, align 8, !tbaa !24, !nonnull !38, !dereferenceable !39, !align !40, !noundef !38
  %616 = getelementptr inbounds nuw i8, ptr %615, i64 40
  %617 = load i64, ptr %616, align 8, !tbaa !26
  %618 = icmp sgt i64 %617, 1
  br i1 %618, label %621, label %619

619:                                              ; preds = %621, %buchar_dynarray_addr2.exit220
  %620 = phi i64 [ %617, %buchar_dynarray_addr2.exit220 ], [ %623, %621 ]
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 1, i64 noundef %620)
  unreachable

621:                                              ; preds = %buchar_dynarray_addr2.exit220
  %622 = getelementptr inbounds nuw i8, ptr %615, i64 48
  %623 = load i64, ptr %622, align 8, !tbaa !26
  %624 = icmp sgt i64 %623, 1
  br i1 %624, label %buchar_dynarray_addr2.exit223, label %619

buchar_dynarray_addr2.exit223:                    ; preds = %621
  %625 = add nuw i64 %623, 1
  %626 = load ptr, ptr %615, align 8, !tbaa !24
  %627 = getelementptr inbounds nuw i8, ptr %615, i64 24
  %628 = load i64, ptr %627, align 8, !tbaa !26
  %629 = mul i64 %628, %625
  %630 = getelementptr inbounds i8, ptr %626, i64 %629
  %.unpack109 = load double, ptr %630, align 8
  %.elt110 = getelementptr inbounds nuw i8, ptr %630, i64 8
  %.unpack111 = load double, ptr %.elt110, align 8
  %631 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack109) #25
  %632 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack111) #25
  %putchar.i224 = tail call i32 @putchar(i32 105)
  %putchar.i225 = tail call i32 @putchar(i32 10)
  %633 = load ptr, ptr @__bucle.src.13.vector_matrix, align 8, !tbaa !24, !nonnull !38, !dereferenceable !57, !align !40, !noundef !38
  %634 = getelementptr inbounds nuw i8, ptr %633, i64 40
  %635 = load i64, ptr %634, align 8, !tbaa !26
  %636 = icmp sgt i64 %635, 0
  br i1 %636, label %buchar_dynarray_addr1.exit226, label %637

637:                                              ; preds = %buchar_dynarray_addr2.exit223
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 0, i64 noundef %635)
  unreachable

buchar_dynarray_addr1.exit226:                    ; preds = %buchar_dynarray_addr2.exit223
  %638 = load ptr, ptr %633, align 8, !tbaa !24
  %.unpack114 = load double, ptr %638, align 8
  %.elt115 = getelementptr inbounds nuw i8, ptr %638, i64 8
  %.unpack116 = load double, ptr %.elt115, align 8
  %639 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack114) #25
  %640 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack116) #25
  %putchar.i227 = tail call i32 @putchar(i32 105)
  %putchar.i228 = tail call i32 @putchar(i32 10)
  %641 = load ptr, ptr @__bucle.src.13.vector_matrix, align 8, !tbaa !24, !nonnull !38, !dereferenceable !57, !align !40, !noundef !38
  %642 = getelementptr inbounds nuw i8, ptr %641, i64 40
  %643 = load i64, ptr %642, align 8, !tbaa !26
  %644 = icmp sgt i64 %643, 1
  br i1 %644, label %buchar_dynarray_addr1.exit229, label %645

645:                                              ; preds = %buchar_dynarray_addr1.exit226
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 1, i64 noundef %643)
  unreachable

buchar_dynarray_addr1.exit229:                    ; preds = %buchar_dynarray_addr1.exit226
  %646 = load ptr, ptr %641, align 8, !tbaa !24
  %647 = getelementptr inbounds nuw i8, ptr %641, i64 24
  %648 = load i64, ptr %647, align 8, !tbaa !26
  %649 = getelementptr inbounds i8, ptr %646, i64 %648
  %.unpack119 = load double, ptr %649, align 8
  %.elt120 = getelementptr inbounds nuw i8, ptr %649, i64 8
  %.unpack121 = load double, ptr %.elt120, align 8
  %650 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack119) #25
  %651 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack121) #25
  %putchar.i230 = tail call i32 @putchar(i32 105)
  %putchar.i231 = tail call i32 @putchar(i32 10)
  store double 0.000000e+00, ptr @__bucle.src.4.zero, align 8
  store double 0x7FF8000000000000, ptr @__bucle.src.3.nan, align 8
  store double 0x7FF0000000000000, ptr @__bucle.src.8.infinity, align 8
  store i64 2, ptr %10, align 8
  %652 = call noundef nonnull align 8 dereferenceable(48) ptr @buchar_dynarray_new_shaped(i64 1, i64 16, ptr nonnull %10)
  %653 = load double, ptr @__bucle.src.8.infinity, align 8
  %654 = load ptr, ptr %652, align 8, !tbaa !24
  %655 = getelementptr inbounds nuw i8, ptr %652, i64 24
  %656 = insertelement <2 x double> <double poison, double 0.000000e+00>, double %653, i64 0
  store <2 x double> %656, ptr %654, align 8
  %657 = load double, ptr @__bucle.src.3.nan, align 8
  %658 = load ptr, ptr %652, align 8, !tbaa !24
  %659 = load i64, ptr %655, align 8, !tbaa !26
  %660 = getelementptr inbounds i8, ptr %658, i64 %659
  %661 = insertelement <2 x double> <double poison, double 0.000000e+00>, double %657, i64 0
  store <2 x double> %661, ptr %660, align 8
  store ptr %652, ptr @__bucle.src.17.infinity_then_nan, align 8
  store i64 2, ptr %11, align 8
  %662 = call noundef nonnull align 8 dereferenceable(48) ptr @buchar_dynarray_new_shaped(i64 1, i64 16, ptr nonnull %11)
  %663 = load double, ptr @__bucle.src.3.nan, align 8
  %664 = load ptr, ptr %662, align 8, !tbaa !24
  %665 = getelementptr inbounds nuw i8, ptr %662, i64 24
  %666 = insertelement <2 x double> <double poison, double 0.000000e+00>, double %663, i64 0
  store <2 x double> %666, ptr %664, align 8
  %667 = load double, ptr @__bucle.src.8.infinity, align 8
  %668 = load ptr, ptr %662, align 8, !tbaa !24
  %669 = load i64, ptr %665, align 8, !tbaa !26
  %670 = getelementptr inbounds i8, ptr %668, i64 %669
  %671 = insertelement <2 x double> <double poison, double 0.000000e+00>, double %667, i64 0
  store <2 x double> %671, ptr %670, align 8
  store ptr %662, ptr @__bucle.src.17.nan_then_infinity, align 8
  store i64 2, ptr %12, align 8
  %672 = call noundef nonnull align 8 dereferenceable(48) ptr @buchar_dynarray_new_shaped(i64 1, i64 16, ptr nonnull %12)
  %673 = load double, ptr @__bucle.src.8.infinity, align 8
  %674 = load ptr, ptr %672, align 8, !tbaa !24
  %675 = getelementptr inbounds nuw i8, ptr %672, i64 24
  %676 = insertelement <2 x double> <double poison, double 0.000000e+00>, double %673, i64 0
  store <2 x double> %676, ptr %674, align 8
  %677 = load ptr, ptr %672, align 8, !tbaa !24
  %678 = load i64, ptr %675, align 8, !tbaa !26
  %679 = getelementptr inbounds i8, ptr %677, i64 %678
  store <2 x double> <double 1.000000e+00, double 0.000000e+00>, ptr %679, align 8
  store ptr %672, ptr @__bucle.src.12.one_infinity, align 8
  %680 = load ptr, ptr @__bucle.src.17.infinity_then_nan, align 8
  %681 = getelementptr inbounds nuw i8, ptr %680, i64 40
  %682 = load i64, ptr %681, align 8, !tbaa !26
  %683 = load ptr, ptr %680, align 8, !tbaa !24
  %684 = icmp sgt i64 %682, 0
  br i1 %684, label %.preheader.preheader.i233, label %buchar_linalg_norm_c128.exit250

.preheader.preheader.i233:                        ; preds = %buchar_dynarray_addr1.exit229
  %685 = load double, ptr %683, align 8, !tbaa !28
  %686 = tail call double @llvm.fabs.f64(double %685)
  %687 = fcmp ord double %685, 0.000000e+00
  br i1 %687, label %.lr.ph.i235, label %buchar_linalg_norm_c128.exit250

.lr.ph.i235:                                      ; preds = %.preheader.preheader.i233, %.preheader.backedge.i242
  %688 = phi double [ %741, %.preheader.backedge.i242 ], [ %686, %.preheader.preheader.i233 ]
  %.pn.i236 = phi ptr [ %739, %.preheader.backedge.i242 ], [ %683, %.preheader.preheader.i233 ]
  %689 = phi double [ %740, %.preheader.backedge.i242 ], [ %685, %.preheader.preheader.i233 ]
  %690 = phi double [ %.be17.i248, %.preheader.backedge.i242 ], [ 0.000000e+00, %.preheader.preheader.i233 ]
  %691 = phi i32 [ %.be16.i247, %.preheader.backedge.i242 ], [ 0, %.preheader.preheader.i233 ]
  %692 = phi i32 [ %.be15.i246, %.preheader.backedge.i242 ], [ 0, %.preheader.preheader.i233 ]
  %693 = phi i64 [ %.be14.i245, %.preheader.backedge.i242 ], [ 0, %.preheader.preheader.i233 ]
  %694 = phi double [ %.be13.i244, %.preheader.backedge.i242 ], [ 1.000000e+00, %.preheader.preheader.i233 ]
  %695 = phi double [ %.be.i243, %.preheader.backedge.i242 ], [ 0.000000e+00, %.preheader.preheader.i233 ]
  %.in.i237 = getelementptr inbounds nuw i8, ptr %.pn.i236, i64 8
  %696 = load double, ptr %.in.i237, align 8, !tbaa !28
  %697 = fcmp une double %688, 0x7FF0000000000000
  br i1 %697, label %698, label %711

698:                                              ; preds = %.lr.ph.i235
  %699 = fcmp oeq double %689, 0.000000e+00
  br i1 %699, label %711, label %700

700:                                              ; preds = %698
  %701 = fcmp olt double %695, %688
  br i1 %701, label %702, label %707

702:                                              ; preds = %700
  %703 = fdiv double %695, %688
  %704 = fmul double %694, %703
  %705 = fmul double %703, %704
  %706 = fadd double %705, 1.000000e+00
  br label %711

707:                                              ; preds = %700
  %708 = fdiv double %688, %695
  %709 = fmul double %708, %708
  %710 = fadd double %694, %709
  br label %711

711:                                              ; preds = %707, %702, %698, %.lr.ph.i235
  %712 = phi double [ %690, %702 ], [ %690, %707 ], [ 0x7FF0000000000000, %.lr.ph.i235 ], [ %690, %698 ]
  %713 = phi i32 [ 1, %702 ], [ 1, %707 ], [ %691, %.lr.ph.i235 ], [ %691, %698 ]
  %714 = phi i32 [ %692, %702 ], [ %692, %707 ], [ 1, %.lr.ph.i235 ], [ %692, %698 ]
  %715 = phi double [ %706, %702 ], [ %710, %707 ], [ %694, %.lr.ph.i235 ], [ %694, %698 ]
  %716 = phi double [ %688, %702 ], [ %695, %707 ], [ %695, %.lr.ph.i235 ], [ %695, %698 ]
  %717 = tail call double @llvm.fabs.f64(double %696)
  %718 = fcmp ord double %696, 0.000000e+00
  br i1 %718, label %719, label %buchar_linalg_norm_c128.exit250

719:                                              ; preds = %711
  %720 = fcmp une double %717, 0x7FF0000000000000
  br i1 %720, label %721, label %.thread.i240

721:                                              ; preds = %719
  %722 = fcmp oeq double %696, 0.000000e+00
  br i1 %722, label %734, label %723

723:                                              ; preds = %721
  %724 = fcmp olt double %716, %717
  br i1 %724, label %729, label %725

725:                                              ; preds = %723
  %726 = fdiv double %717, %716
  %727 = fmul double %726, %726
  %728 = fadd double %715, %727
  br label %734

729:                                              ; preds = %723
  %730 = fdiv double %716, %717
  %731 = fmul double %715, %730
  %732 = fmul double %730, %731
  %733 = fadd double %732, 1.000000e+00
  br label %734

734:                                              ; preds = %729, %725, %721
  %735 = phi i32 [ 1, %729 ], [ 1, %725 ], [ %713, %721 ]
  %736 = phi double [ %733, %729 ], [ %728, %725 ], [ %715, %721 ]
  %737 = phi double [ %717, %729 ], [ %716, %725 ], [ %716, %721 ]
  %738 = add nuw nsw i64 %693, 1
  %.not24.not.i249.not.not.not.not = icmp eq i64 %738, %682
  br i1 %.not24.not.i249.not.not.not.not, label %744, label %.preheader.backedge.i242

.preheader.backedge.i242:                         ; preds = %.thread.i240, %734
  %.be.i243 = phi double [ %737, %734 ], [ %716, %.thread.i240 ]
  %.be13.i244 = phi double [ %736, %734 ], [ %715, %.thread.i240 ]
  %.be14.i245 = phi i64 [ %738, %734 ], [ %743, %.thread.i240 ]
  %.be15.i246 = phi i32 [ %714, %734 ], [ 1, %.thread.i240 ]
  %.be16.i247 = phi i32 [ %735, %734 ], [ %713, %.thread.i240 ]
  %.be17.i248 = phi double [ %712, %734 ], [ 0x7FF0000000000000, %.thread.i240 ]
  %739 = getelementptr inbounds { double, double }, ptr %683, i64 %.be14.i245
  %740 = load double, ptr %739, align 8, !tbaa !28
  %741 = tail call double @llvm.fabs.f64(double %740)
  %742 = fcmp ord double %740, 0.000000e+00
  br i1 %742, label %.lr.ph.i235, label %buchar_linalg_norm_c128.exit250, !llvm.loop !35

.thread.i240:                                     ; preds = %719
  %743 = add nuw nsw i64 %693, 1
  %.not.not.i241.not.not.not.not = icmp eq i64 %743, %682
  br i1 %.not.not.i241.not.not.not.not, label %buchar_linalg_norm_c128.exit250, label %.preheader.backedge.i242

744:                                              ; preds = %734
  %745 = icmp eq i32 %714, 0
  br i1 %745, label %746, label %buchar_linalg_norm_c128.exit250

746:                                              ; preds = %744
  %747 = tail call double @llvm.sqrt.f64(double %736)
  %748 = fmul double %737, %747
  %749 = icmp eq i32 %735, 0
  %750 = select i1 %749, double 0.000000e+00, double %748
  br label %buchar_linalg_norm_c128.exit250

buchar_linalg_norm_c128.exit250:                  ; preds = %711, %.preheader.backedge.i242, %.thread.i240, %buchar_dynarray_addr1.exit229, %.preheader.preheader.i233, %744, %746
  %751 = phi double [ 0.000000e+00, %buchar_dynarray_addr1.exit229 ], [ %712, %744 ], [ %750, %746 ], [ %686, %.preheader.preheader.i233 ], [ %741, %.preheader.backedge.i242 ], [ %717, %711 ], [ 0x7FF0000000000000, %.thread.i240 ]
  %752 = fcmp olt double %751, 1.000000e+00
  %753 = select i1 %752, ptr @.str.3, ptr @.str.4
  %754 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.12.117, ptr noundef nonnull %753) #25
  %putchar.i251 = tail call i32 @putchar(i32 10)
  %755 = load ptr, ptr @__bucle.src.17.infinity_then_nan, align 8
  %756 = getelementptr inbounds nuw i8, ptr %755, i64 40
  %757 = load i64, ptr %756, align 8, !tbaa !26
  %758 = load ptr, ptr %755, align 8, !tbaa !24
  %759 = icmp sgt i64 %757, 0
  br i1 %759, label %.preheader.preheader.i253, label %buchar_linalg_norm_c128.exit270

.preheader.preheader.i253:                        ; preds = %buchar_linalg_norm_c128.exit250
  %760 = load double, ptr %758, align 8, !tbaa !28
  %761 = tail call double @llvm.fabs.f64(double %760)
  %762 = fcmp ord double %760, 0.000000e+00
  br i1 %762, label %.lr.ph.i255, label %buchar_linalg_norm_c128.exit270

.lr.ph.i255:                                      ; preds = %.preheader.preheader.i253, %.preheader.backedge.i262
  %763 = phi double [ %816, %.preheader.backedge.i262 ], [ %761, %.preheader.preheader.i253 ]
  %.pn.i256 = phi ptr [ %814, %.preheader.backedge.i262 ], [ %758, %.preheader.preheader.i253 ]
  %764 = phi double [ %815, %.preheader.backedge.i262 ], [ %760, %.preheader.preheader.i253 ]
  %765 = phi double [ %.be17.i268, %.preheader.backedge.i262 ], [ 0.000000e+00, %.preheader.preheader.i253 ]
  %766 = phi i32 [ %.be16.i267, %.preheader.backedge.i262 ], [ 0, %.preheader.preheader.i253 ]
  %767 = phi i32 [ %.be15.i266, %.preheader.backedge.i262 ], [ 0, %.preheader.preheader.i253 ]
  %768 = phi i64 [ %.be14.i265, %.preheader.backedge.i262 ], [ 0, %.preheader.preheader.i253 ]
  %769 = phi double [ %.be13.i264, %.preheader.backedge.i262 ], [ 1.000000e+00, %.preheader.preheader.i253 ]
  %770 = phi double [ %.be.i263, %.preheader.backedge.i262 ], [ 0.000000e+00, %.preheader.preheader.i253 ]
  %.in.i257 = getelementptr inbounds nuw i8, ptr %.pn.i256, i64 8
  %771 = load double, ptr %.in.i257, align 8, !tbaa !28
  %772 = fcmp une double %763, 0x7FF0000000000000
  br i1 %772, label %773, label %786

773:                                              ; preds = %.lr.ph.i255
  %774 = fcmp oeq double %764, 0.000000e+00
  br i1 %774, label %786, label %775

775:                                              ; preds = %773
  %776 = fcmp olt double %770, %763
  br i1 %776, label %777, label %782

777:                                              ; preds = %775
  %778 = fdiv double %770, %763
  %779 = fmul double %769, %778
  %780 = fmul double %778, %779
  %781 = fadd double %780, 1.000000e+00
  br label %786

782:                                              ; preds = %775
  %783 = fdiv double %763, %770
  %784 = fmul double %783, %783
  %785 = fadd double %769, %784
  br label %786

786:                                              ; preds = %782, %777, %773, %.lr.ph.i255
  %787 = phi double [ %765, %777 ], [ %765, %782 ], [ 0x7FF0000000000000, %.lr.ph.i255 ], [ %765, %773 ]
  %788 = phi i32 [ 1, %777 ], [ 1, %782 ], [ %766, %.lr.ph.i255 ], [ %766, %773 ]
  %789 = phi i32 [ %767, %777 ], [ %767, %782 ], [ 1, %.lr.ph.i255 ], [ %767, %773 ]
  %790 = phi double [ %781, %777 ], [ %785, %782 ], [ %769, %.lr.ph.i255 ], [ %769, %773 ]
  %791 = phi double [ %763, %777 ], [ %770, %782 ], [ %770, %.lr.ph.i255 ], [ %770, %773 ]
  %792 = tail call double @llvm.fabs.f64(double %771)
  %793 = fcmp ord double %771, 0.000000e+00
  br i1 %793, label %794, label %buchar_linalg_norm_c128.exit270

794:                                              ; preds = %786
  %795 = fcmp une double %792, 0x7FF0000000000000
  br i1 %795, label %796, label %.thread.i260

796:                                              ; preds = %794
  %797 = fcmp oeq double %771, 0.000000e+00
  br i1 %797, label %809, label %798

798:                                              ; preds = %796
  %799 = fcmp olt double %791, %792
  br i1 %799, label %804, label %800

800:                                              ; preds = %798
  %801 = fdiv double %792, %791
  %802 = fmul double %801, %801
  %803 = fadd double %790, %802
  br label %809

804:                                              ; preds = %798
  %805 = fdiv double %791, %792
  %806 = fmul double %790, %805
  %807 = fmul double %805, %806
  %808 = fadd double %807, 1.000000e+00
  br label %809

809:                                              ; preds = %804, %800, %796
  %810 = phi i32 [ 1, %804 ], [ 1, %800 ], [ %788, %796 ]
  %811 = phi double [ %808, %804 ], [ %803, %800 ], [ %790, %796 ]
  %812 = phi double [ %792, %804 ], [ %791, %800 ], [ %791, %796 ]
  %813 = add nuw nsw i64 %768, 1
  %.not24.not.i269.not.not.not.not = icmp eq i64 %813, %757
  br i1 %.not24.not.i269.not.not.not.not, label %819, label %.preheader.backedge.i262

.preheader.backedge.i262:                         ; preds = %.thread.i260, %809
  %.be.i263 = phi double [ %812, %809 ], [ %791, %.thread.i260 ]
  %.be13.i264 = phi double [ %811, %809 ], [ %790, %.thread.i260 ]
  %.be14.i265 = phi i64 [ %813, %809 ], [ %818, %.thread.i260 ]
  %.be15.i266 = phi i32 [ %789, %809 ], [ 1, %.thread.i260 ]
  %.be16.i267 = phi i32 [ %810, %809 ], [ %788, %.thread.i260 ]
  %.be17.i268 = phi double [ %787, %809 ], [ 0x7FF0000000000000, %.thread.i260 ]
  %814 = getelementptr inbounds { double, double }, ptr %758, i64 %.be14.i265
  %815 = load double, ptr %814, align 8, !tbaa !28
  %816 = tail call double @llvm.fabs.f64(double %815)
  %817 = fcmp ord double %815, 0.000000e+00
  br i1 %817, label %.lr.ph.i255, label %buchar_linalg_norm_c128.exit270, !llvm.loop !35

.thread.i260:                                     ; preds = %794
  %818 = add nuw nsw i64 %768, 1
  %.not.not.i261.not.not.not.not = icmp eq i64 %818, %757
  br i1 %.not.not.i261.not.not.not.not, label %buchar_linalg_norm_c128.exit270, label %.preheader.backedge.i262

819:                                              ; preds = %809
  %820 = icmp eq i32 %789, 0
  br i1 %820, label %821, label %buchar_linalg_norm_c128.exit270

821:                                              ; preds = %819
  %822 = tail call double @llvm.sqrt.f64(double %811)
  %823 = fmul double %812, %822
  %824 = icmp eq i32 %810, 0
  %825 = select i1 %824, double 0.000000e+00, double %823
  br label %buchar_linalg_norm_c128.exit270

buchar_linalg_norm_c128.exit270:                  ; preds = %786, %.preheader.backedge.i262, %.thread.i260, %buchar_linalg_norm_c128.exit250, %.preheader.preheader.i253, %819, %821
  %826 = phi double [ 0.000000e+00, %buchar_linalg_norm_c128.exit250 ], [ %787, %819 ], [ %825, %821 ], [ %761, %.preheader.preheader.i253 ], [ %816, %.preheader.backedge.i262 ], [ %792, %786 ], [ 0x7FF0000000000000, %.thread.i260 ]
  %827 = fcmp oge double %826, 1.000000e+00
  %828 = select i1 %827, ptr @.str.3, ptr @.str.4
  %829 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.12.117, ptr noundef nonnull %828) #25
  %putchar.i271 = tail call i32 @putchar(i32 10)
  %830 = load ptr, ptr @__bucle.src.17.nan_then_infinity, align 8
  %831 = getelementptr inbounds nuw i8, ptr %830, i64 40
  %832 = load i64, ptr %831, align 8, !tbaa !26
  %833 = load ptr, ptr %830, align 8, !tbaa !24
  %834 = icmp sgt i64 %832, 0
  br i1 %834, label %.preheader.preheader.i273, label %buchar_linalg_norm_c128.exit290

.preheader.preheader.i273:                        ; preds = %buchar_linalg_norm_c128.exit270
  %835 = load double, ptr %833, align 8, !tbaa !28
  %836 = tail call double @llvm.fabs.f64(double %835)
  %837 = fcmp ord double %835, 0.000000e+00
  br i1 %837, label %.lr.ph.i275, label %buchar_linalg_norm_c128.exit290

.lr.ph.i275:                                      ; preds = %.preheader.preheader.i273, %.preheader.backedge.i282
  %838 = phi double [ %891, %.preheader.backedge.i282 ], [ %836, %.preheader.preheader.i273 ]
  %.pn.i276 = phi ptr [ %889, %.preheader.backedge.i282 ], [ %833, %.preheader.preheader.i273 ]
  %839 = phi double [ %890, %.preheader.backedge.i282 ], [ %835, %.preheader.preheader.i273 ]
  %840 = phi double [ %.be17.i288, %.preheader.backedge.i282 ], [ 0.000000e+00, %.preheader.preheader.i273 ]
  %841 = phi i32 [ %.be16.i287, %.preheader.backedge.i282 ], [ 0, %.preheader.preheader.i273 ]
  %842 = phi i32 [ %.be15.i286, %.preheader.backedge.i282 ], [ 0, %.preheader.preheader.i273 ]
  %843 = phi i64 [ %.be14.i285, %.preheader.backedge.i282 ], [ 0, %.preheader.preheader.i273 ]
  %844 = phi double [ %.be13.i284, %.preheader.backedge.i282 ], [ 1.000000e+00, %.preheader.preheader.i273 ]
  %845 = phi double [ %.be.i283, %.preheader.backedge.i282 ], [ 0.000000e+00, %.preheader.preheader.i273 ]
  %.in.i277 = getelementptr inbounds nuw i8, ptr %.pn.i276, i64 8
  %846 = load double, ptr %.in.i277, align 8, !tbaa !28
  %847 = fcmp une double %838, 0x7FF0000000000000
  br i1 %847, label %848, label %861

848:                                              ; preds = %.lr.ph.i275
  %849 = fcmp oeq double %839, 0.000000e+00
  br i1 %849, label %861, label %850

850:                                              ; preds = %848
  %851 = fcmp olt double %845, %838
  br i1 %851, label %852, label %857

852:                                              ; preds = %850
  %853 = fdiv double %845, %838
  %854 = fmul double %844, %853
  %855 = fmul double %853, %854
  %856 = fadd double %855, 1.000000e+00
  br label %861

857:                                              ; preds = %850
  %858 = fdiv double %838, %845
  %859 = fmul double %858, %858
  %860 = fadd double %844, %859
  br label %861

861:                                              ; preds = %857, %852, %848, %.lr.ph.i275
  %862 = phi double [ %840, %852 ], [ %840, %857 ], [ 0x7FF0000000000000, %.lr.ph.i275 ], [ %840, %848 ]
  %863 = phi i32 [ 1, %852 ], [ 1, %857 ], [ %841, %.lr.ph.i275 ], [ %841, %848 ]
  %864 = phi i32 [ %842, %852 ], [ %842, %857 ], [ 1, %.lr.ph.i275 ], [ %842, %848 ]
  %865 = phi double [ %856, %852 ], [ %860, %857 ], [ %844, %.lr.ph.i275 ], [ %844, %848 ]
  %866 = phi double [ %838, %852 ], [ %845, %857 ], [ %845, %.lr.ph.i275 ], [ %845, %848 ]
  %867 = tail call double @llvm.fabs.f64(double %846)
  %868 = fcmp ord double %846, 0.000000e+00
  br i1 %868, label %869, label %buchar_linalg_norm_c128.exit290

869:                                              ; preds = %861
  %870 = fcmp une double %867, 0x7FF0000000000000
  br i1 %870, label %871, label %.thread.i280

871:                                              ; preds = %869
  %872 = fcmp oeq double %846, 0.000000e+00
  br i1 %872, label %884, label %873

873:                                              ; preds = %871
  %874 = fcmp olt double %866, %867
  br i1 %874, label %879, label %875

875:                                              ; preds = %873
  %876 = fdiv double %867, %866
  %877 = fmul double %876, %876
  %878 = fadd double %865, %877
  br label %884

879:                                              ; preds = %873
  %880 = fdiv double %866, %867
  %881 = fmul double %865, %880
  %882 = fmul double %880, %881
  %883 = fadd double %882, 1.000000e+00
  br label %884

884:                                              ; preds = %879, %875, %871
  %885 = phi i32 [ 1, %879 ], [ 1, %875 ], [ %863, %871 ]
  %886 = phi double [ %883, %879 ], [ %878, %875 ], [ %865, %871 ]
  %887 = phi double [ %867, %879 ], [ %866, %875 ], [ %866, %871 ]
  %888 = add nuw nsw i64 %843, 1
  %.not24.not.i289.not.not.not.not = icmp eq i64 %888, %832
  br i1 %.not24.not.i289.not.not.not.not, label %894, label %.preheader.backedge.i282

.preheader.backedge.i282:                         ; preds = %.thread.i280, %884
  %.be.i283 = phi double [ %887, %884 ], [ %866, %.thread.i280 ]
  %.be13.i284 = phi double [ %886, %884 ], [ %865, %.thread.i280 ]
  %.be14.i285 = phi i64 [ %888, %884 ], [ %893, %.thread.i280 ]
  %.be15.i286 = phi i32 [ %864, %884 ], [ 1, %.thread.i280 ]
  %.be16.i287 = phi i32 [ %885, %884 ], [ %863, %.thread.i280 ]
  %.be17.i288 = phi double [ %862, %884 ], [ 0x7FF0000000000000, %.thread.i280 ]
  %889 = getelementptr inbounds { double, double }, ptr %833, i64 %.be14.i285
  %890 = load double, ptr %889, align 8, !tbaa !28
  %891 = tail call double @llvm.fabs.f64(double %890)
  %892 = fcmp ord double %890, 0.000000e+00
  br i1 %892, label %.lr.ph.i275, label %buchar_linalg_norm_c128.exit290, !llvm.loop !35

.thread.i280:                                     ; preds = %869
  %893 = add nuw nsw i64 %843, 1
  %.not.not.i281.not.not.not.not = icmp eq i64 %893, %832
  br i1 %.not.not.i281.not.not.not.not, label %buchar_linalg_norm_c128.exit290, label %.preheader.backedge.i282

894:                                              ; preds = %884
  %895 = icmp eq i32 %864, 0
  br i1 %895, label %896, label %buchar_linalg_norm_c128.exit290

896:                                              ; preds = %894
  %897 = tail call double @llvm.sqrt.f64(double %886)
  %898 = fmul double %887, %897
  %899 = icmp eq i32 %885, 0
  %900 = select i1 %899, double 0.000000e+00, double %898
  br label %buchar_linalg_norm_c128.exit290

buchar_linalg_norm_c128.exit290:                  ; preds = %861, %.preheader.backedge.i282, %.thread.i280, %buchar_linalg_norm_c128.exit270, %.preheader.preheader.i273, %894, %896
  %901 = phi double [ 0.000000e+00, %buchar_linalg_norm_c128.exit270 ], [ %862, %894 ], [ %900, %896 ], [ %836, %.preheader.preheader.i273 ], [ %891, %.preheader.backedge.i282 ], [ %867, %861 ], [ 0x7FF0000000000000, %.thread.i280 ]
  %902 = fcmp olt double %901, 1.000000e+00
  %903 = select i1 %902, ptr @.str.3, ptr @.str.4
  %904 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.12.117, ptr noundef nonnull %903) #25
  %putchar.i291 = tail call i32 @putchar(i32 10)
  %905 = load ptr, ptr @__bucle.src.17.nan_then_infinity, align 8
  %906 = getelementptr inbounds nuw i8, ptr %905, i64 40
  %907 = load i64, ptr %906, align 8, !tbaa !26
  %908 = load ptr, ptr %905, align 8, !tbaa !24
  %909 = icmp sgt i64 %907, 0
  br i1 %909, label %.preheader.preheader.i293, label %buchar_linalg_norm_c128.exit310

.preheader.preheader.i293:                        ; preds = %buchar_linalg_norm_c128.exit290
  %910 = load double, ptr %908, align 8, !tbaa !28
  %911 = tail call double @llvm.fabs.f64(double %910)
  %912 = fcmp ord double %910, 0.000000e+00
  br i1 %912, label %.lr.ph.i295, label %buchar_linalg_norm_c128.exit310

.lr.ph.i295:                                      ; preds = %.preheader.preheader.i293, %.preheader.backedge.i302
  %913 = phi double [ %966, %.preheader.backedge.i302 ], [ %911, %.preheader.preheader.i293 ]
  %.pn.i296 = phi ptr [ %964, %.preheader.backedge.i302 ], [ %908, %.preheader.preheader.i293 ]
  %914 = phi double [ %965, %.preheader.backedge.i302 ], [ %910, %.preheader.preheader.i293 ]
  %915 = phi double [ %.be17.i308, %.preheader.backedge.i302 ], [ 0.000000e+00, %.preheader.preheader.i293 ]
  %916 = phi i32 [ %.be16.i307, %.preheader.backedge.i302 ], [ 0, %.preheader.preheader.i293 ]
  %917 = phi i32 [ %.be15.i306, %.preheader.backedge.i302 ], [ 0, %.preheader.preheader.i293 ]
  %918 = phi i64 [ %.be14.i305, %.preheader.backedge.i302 ], [ 0, %.preheader.preheader.i293 ]
  %919 = phi double [ %.be13.i304, %.preheader.backedge.i302 ], [ 1.000000e+00, %.preheader.preheader.i293 ]
  %920 = phi double [ %.be.i303, %.preheader.backedge.i302 ], [ 0.000000e+00, %.preheader.preheader.i293 ]
  %.in.i297 = getelementptr inbounds nuw i8, ptr %.pn.i296, i64 8
  %921 = load double, ptr %.in.i297, align 8, !tbaa !28
  %922 = fcmp une double %913, 0x7FF0000000000000
  br i1 %922, label %923, label %936

923:                                              ; preds = %.lr.ph.i295
  %924 = fcmp oeq double %914, 0.000000e+00
  br i1 %924, label %936, label %925

925:                                              ; preds = %923
  %926 = fcmp olt double %920, %913
  br i1 %926, label %927, label %932

927:                                              ; preds = %925
  %928 = fdiv double %920, %913
  %929 = fmul double %919, %928
  %930 = fmul double %928, %929
  %931 = fadd double %930, 1.000000e+00
  br label %936

932:                                              ; preds = %925
  %933 = fdiv double %913, %920
  %934 = fmul double %933, %933
  %935 = fadd double %919, %934
  br label %936

936:                                              ; preds = %932, %927, %923, %.lr.ph.i295
  %937 = phi double [ %915, %927 ], [ %915, %932 ], [ 0x7FF0000000000000, %.lr.ph.i295 ], [ %915, %923 ]
  %938 = phi i32 [ 1, %927 ], [ 1, %932 ], [ %916, %.lr.ph.i295 ], [ %916, %923 ]
  %939 = phi i32 [ %917, %927 ], [ %917, %932 ], [ 1, %.lr.ph.i295 ], [ %917, %923 ]
  %940 = phi double [ %931, %927 ], [ %935, %932 ], [ %919, %.lr.ph.i295 ], [ %919, %923 ]
  %941 = phi double [ %913, %927 ], [ %920, %932 ], [ %920, %.lr.ph.i295 ], [ %920, %923 ]
  %942 = tail call double @llvm.fabs.f64(double %921)
  %943 = fcmp ord double %921, 0.000000e+00
  br i1 %943, label %944, label %buchar_linalg_norm_c128.exit310

944:                                              ; preds = %936
  %945 = fcmp une double %942, 0x7FF0000000000000
  br i1 %945, label %946, label %.thread.i300

946:                                              ; preds = %944
  %947 = fcmp oeq double %921, 0.000000e+00
  br i1 %947, label %959, label %948

948:                                              ; preds = %946
  %949 = fcmp olt double %941, %942
  br i1 %949, label %954, label %950

950:                                              ; preds = %948
  %951 = fdiv double %942, %941
  %952 = fmul double %951, %951
  %953 = fadd double %940, %952
  br label %959

954:                                              ; preds = %948
  %955 = fdiv double %941, %942
  %956 = fmul double %940, %955
  %957 = fmul double %955, %956
  %958 = fadd double %957, 1.000000e+00
  br label %959

959:                                              ; preds = %954, %950, %946
  %960 = phi i32 [ 1, %954 ], [ 1, %950 ], [ %938, %946 ]
  %961 = phi double [ %958, %954 ], [ %953, %950 ], [ %940, %946 ]
  %962 = phi double [ %942, %954 ], [ %941, %950 ], [ %941, %946 ]
  %963 = add nuw nsw i64 %918, 1
  %.not24.not.i309.not.not.not.not = icmp eq i64 %963, %907
  br i1 %.not24.not.i309.not.not.not.not, label %969, label %.preheader.backedge.i302

.preheader.backedge.i302:                         ; preds = %.thread.i300, %959
  %.be.i303 = phi double [ %962, %959 ], [ %941, %.thread.i300 ]
  %.be13.i304 = phi double [ %961, %959 ], [ %940, %.thread.i300 ]
  %.be14.i305 = phi i64 [ %963, %959 ], [ %968, %.thread.i300 ]
  %.be15.i306 = phi i32 [ %939, %959 ], [ 1, %.thread.i300 ]
  %.be16.i307 = phi i32 [ %960, %959 ], [ %938, %.thread.i300 ]
  %.be17.i308 = phi double [ %937, %959 ], [ 0x7FF0000000000000, %.thread.i300 ]
  %964 = getelementptr inbounds { double, double }, ptr %908, i64 %.be14.i305
  %965 = load double, ptr %964, align 8, !tbaa !28
  %966 = tail call double @llvm.fabs.f64(double %965)
  %967 = fcmp ord double %965, 0.000000e+00
  br i1 %967, label %.lr.ph.i295, label %buchar_linalg_norm_c128.exit310, !llvm.loop !35

.thread.i300:                                     ; preds = %944
  %968 = add nuw nsw i64 %918, 1
  %.not.not.i301.not.not.not.not = icmp eq i64 %968, %907
  br i1 %.not.not.i301.not.not.not.not, label %buchar_linalg_norm_c128.exit310, label %.preheader.backedge.i302

969:                                              ; preds = %959
  %970 = icmp eq i32 %939, 0
  br i1 %970, label %971, label %buchar_linalg_norm_c128.exit310

971:                                              ; preds = %969
  %972 = tail call double @llvm.sqrt.f64(double %961)
  %973 = fmul double %962, %972
  %974 = icmp eq i32 %960, 0
  %975 = select i1 %974, double 0.000000e+00, double %973
  br label %buchar_linalg_norm_c128.exit310

buchar_linalg_norm_c128.exit310:                  ; preds = %936, %.preheader.backedge.i302, %.thread.i300, %buchar_linalg_norm_c128.exit290, %.preheader.preheader.i293, %969, %971
  %976 = phi double [ 0.000000e+00, %buchar_linalg_norm_c128.exit290 ], [ %937, %969 ], [ %975, %971 ], [ %911, %.preheader.preheader.i293 ], [ %966, %.preheader.backedge.i302 ], [ %942, %936 ], [ 0x7FF0000000000000, %.thread.i300 ]
  %977 = fcmp oge double %976, 1.000000e+00
  %978 = select i1 %977, ptr @.str.3, ptr @.str.4
  %979 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.12.117, ptr noundef nonnull %978) #25
  %putchar.i311 = tail call i32 @putchar(i32 10)
  %980 = load ptr, ptr @__bucle.src.12.one_infinity, align 8
  %981 = getelementptr inbounds nuw i8, ptr %980, i64 40
  %982 = load i64, ptr %981, align 8, !tbaa !26
  %983 = load ptr, ptr %980, align 8, !tbaa !24
  %984 = icmp sgt i64 %982, 0
  br i1 %984, label %.preheader.preheader.i313, label %buchar_linalg_norm_c128.exit330

.preheader.preheader.i313:                        ; preds = %buchar_linalg_norm_c128.exit310
  %985 = load double, ptr %983, align 8, !tbaa !28
  %986 = tail call double @llvm.fabs.f64(double %985)
  %987 = fcmp ord double %985, 0.000000e+00
  br i1 %987, label %.lr.ph.i315, label %buchar_linalg_norm_c128.exit330

.lr.ph.i315:                                      ; preds = %.preheader.preheader.i313, %.preheader.backedge.i322
  %988 = phi double [ %1041, %.preheader.backedge.i322 ], [ %986, %.preheader.preheader.i313 ]
  %.pn.i316 = phi ptr [ %1039, %.preheader.backedge.i322 ], [ %983, %.preheader.preheader.i313 ]
  %989 = phi double [ %1040, %.preheader.backedge.i322 ], [ %985, %.preheader.preheader.i313 ]
  %990 = phi double [ %.be17.i328, %.preheader.backedge.i322 ], [ 0.000000e+00, %.preheader.preheader.i313 ]
  %991 = phi i32 [ %.be16.i327, %.preheader.backedge.i322 ], [ 0, %.preheader.preheader.i313 ]
  %992 = phi i32 [ %.be15.i326, %.preheader.backedge.i322 ], [ 0, %.preheader.preheader.i313 ]
  %993 = phi i64 [ %.be14.i325, %.preheader.backedge.i322 ], [ 0, %.preheader.preheader.i313 ]
  %994 = phi double [ %.be13.i324, %.preheader.backedge.i322 ], [ 1.000000e+00, %.preheader.preheader.i313 ]
  %995 = phi double [ %.be.i323, %.preheader.backedge.i322 ], [ 0.000000e+00, %.preheader.preheader.i313 ]
  %.in.i317 = getelementptr inbounds nuw i8, ptr %.pn.i316, i64 8
  %996 = load double, ptr %.in.i317, align 8, !tbaa !28
  %997 = fcmp une double %988, 0x7FF0000000000000
  br i1 %997, label %998, label %1011

998:                                              ; preds = %.lr.ph.i315
  %999 = fcmp oeq double %989, 0.000000e+00
  br i1 %999, label %1011, label %1000

1000:                                             ; preds = %998
  %1001 = fcmp olt double %995, %988
  br i1 %1001, label %1002, label %1007

1002:                                             ; preds = %1000
  %1003 = fdiv double %995, %988
  %1004 = fmul double %994, %1003
  %1005 = fmul double %1003, %1004
  %1006 = fadd double %1005, 1.000000e+00
  br label %1011

1007:                                             ; preds = %1000
  %1008 = fdiv double %988, %995
  %1009 = fmul double %1008, %1008
  %1010 = fadd double %994, %1009
  br label %1011

1011:                                             ; preds = %1007, %1002, %998, %.lr.ph.i315
  %1012 = phi double [ %990, %1002 ], [ %990, %1007 ], [ 0x7FF0000000000000, %.lr.ph.i315 ], [ %990, %998 ]
  %1013 = phi i32 [ 1, %1002 ], [ 1, %1007 ], [ %991, %.lr.ph.i315 ], [ %991, %998 ]
  %1014 = phi i32 [ %992, %1002 ], [ %992, %1007 ], [ 1, %.lr.ph.i315 ], [ %992, %998 ]
  %1015 = phi double [ %1006, %1002 ], [ %1010, %1007 ], [ %994, %.lr.ph.i315 ], [ %994, %998 ]
  %1016 = phi double [ %988, %1002 ], [ %995, %1007 ], [ %995, %.lr.ph.i315 ], [ %995, %998 ]
  %1017 = tail call double @llvm.fabs.f64(double %996)
  %1018 = fcmp ord double %996, 0.000000e+00
  br i1 %1018, label %1019, label %buchar_linalg_norm_c128.exit330

1019:                                             ; preds = %1011
  %1020 = fcmp une double %1017, 0x7FF0000000000000
  br i1 %1020, label %1021, label %.thread.i320

1021:                                             ; preds = %1019
  %1022 = fcmp oeq double %996, 0.000000e+00
  br i1 %1022, label %1034, label %1023

1023:                                             ; preds = %1021
  %1024 = fcmp olt double %1016, %1017
  br i1 %1024, label %1029, label %1025

1025:                                             ; preds = %1023
  %1026 = fdiv double %1017, %1016
  %1027 = fmul double %1026, %1026
  %1028 = fadd double %1015, %1027
  br label %1034

1029:                                             ; preds = %1023
  %1030 = fdiv double %1016, %1017
  %1031 = fmul double %1015, %1030
  %1032 = fmul double %1030, %1031
  %1033 = fadd double %1032, 1.000000e+00
  br label %1034

1034:                                             ; preds = %1029, %1025, %1021
  %1035 = phi i32 [ 1, %1029 ], [ 1, %1025 ], [ %1013, %1021 ]
  %1036 = phi double [ %1033, %1029 ], [ %1028, %1025 ], [ %1015, %1021 ]
  %1037 = phi double [ %1017, %1029 ], [ %1016, %1025 ], [ %1016, %1021 ]
  %1038 = add nuw nsw i64 %993, 1
  %.not24.not.i329.not.not.not.not = icmp eq i64 %1038, %982
  br i1 %.not24.not.i329.not.not.not.not, label %1044, label %.preheader.backedge.i322

.preheader.backedge.i322:                         ; preds = %.thread.i320, %1034
  %.be.i323 = phi double [ %1037, %1034 ], [ %1016, %.thread.i320 ]
  %.be13.i324 = phi double [ %1036, %1034 ], [ %1015, %.thread.i320 ]
  %.be14.i325 = phi i64 [ %1038, %1034 ], [ %1043, %.thread.i320 ]
  %.be15.i326 = phi i32 [ %1014, %1034 ], [ 1, %.thread.i320 ]
  %.be16.i327 = phi i32 [ %1035, %1034 ], [ %1013, %.thread.i320 ]
  %.be17.i328 = phi double [ %1012, %1034 ], [ 0x7FF0000000000000, %.thread.i320 ]
  %1039 = getelementptr inbounds { double, double }, ptr %983, i64 %.be14.i325
  %1040 = load double, ptr %1039, align 8, !tbaa !28
  %1041 = tail call double @llvm.fabs.f64(double %1040)
  %1042 = fcmp ord double %1040, 0.000000e+00
  br i1 %1042, label %.lr.ph.i315, label %buchar_linalg_norm_c128.exit330, !llvm.loop !35

.thread.i320:                                     ; preds = %1019
  %1043 = add nuw nsw i64 %993, 1
  %.not.not.i321.not.not.not.not = icmp eq i64 %1043, %982
  br i1 %.not.not.i321.not.not.not.not, label %buchar_linalg_norm_c128.exit330, label %.preheader.backedge.i322

1044:                                             ; preds = %1034
  %1045 = icmp eq i32 %1014, 0
  br i1 %1045, label %1046, label %buchar_linalg_norm_c128.exit330

1046:                                             ; preds = %1044
  %1047 = tail call double @llvm.sqrt.f64(double %1036)
  %1048 = fmul double %1037, %1047
  %1049 = icmp eq i32 %1035, 0
  %1050 = select i1 %1049, double 0.000000e+00, double %1048
  br label %buchar_linalg_norm_c128.exit330

buchar_linalg_norm_c128.exit330:                  ; preds = %1011, %.preheader.backedge.i322, %.thread.i320, %buchar_linalg_norm_c128.exit310, %.preheader.preheader.i313, %1044, %1046
  %1051 = phi double [ 0.000000e+00, %buchar_linalg_norm_c128.exit310 ], [ %1012, %1044 ], [ %1050, %1046 ], [ %986, %.preheader.preheader.i313 ], [ %1041, %.preheader.backedge.i322 ], [ %1017, %1011 ], [ 0x7FF0000000000000, %.thread.i320 ]
  %1052 = fcmp oge double %1051, 1.000000e+00
  %1053 = select i1 %1052, ptr @.str.3, ptr @.str.4
  %1054 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.12.117, ptr noundef nonnull %1053) #25
  %putchar.i331 = tail call i32 @putchar(i32 10)
  store i64 1, ptr %13, align 8
  %1055 = call noundef nonnull align 8 dereferenceable(48) ptr @buchar_dynarray_new_shaped(i64 1, i64 16, ptr nonnull %13)
  %1056 = load ptr, ptr %1055, align 8, !tbaa !24
  store <2 x double> <double 3.000000e+00, double 4.000000e+00>, ptr %1056, align 8
  store ptr %1055, ptr @__bucle.src.6.finite, align 8
  %1057 = getelementptr inbounds nuw i8, ptr %1055, i64 40
  %1058 = load i64, ptr %1057, align 8, !tbaa !26
  %1059 = load ptr, ptr %1055, align 8, !tbaa !24
  %1060 = icmp sgt i64 %1058, 0
  br i1 %1060, label %.preheader.preheader.i333, label %buchar_linalg_norm_c128.exit350

.preheader.preheader.i333:                        ; preds = %buchar_linalg_norm_c128.exit330
  %1061 = load double, ptr %1059, align 8, !tbaa !28
  %1062 = tail call double @llvm.fabs.f64(double %1061)
  %1063 = fcmp ord double %1061, 0.000000e+00
  br i1 %1063, label %.lr.ph.i335, label %buchar_linalg_norm_c128.exit350

.lr.ph.i335:                                      ; preds = %.preheader.preheader.i333, %.preheader.backedge.i342
  %1064 = phi double [ %1117, %.preheader.backedge.i342 ], [ %1062, %.preheader.preheader.i333 ]
  %.pn.i336 = phi ptr [ %1115, %.preheader.backedge.i342 ], [ %1059, %.preheader.preheader.i333 ]
  %1065 = phi double [ %1116, %.preheader.backedge.i342 ], [ %1061, %.preheader.preheader.i333 ]
  %1066 = phi double [ %.be17.i348, %.preheader.backedge.i342 ], [ 0.000000e+00, %.preheader.preheader.i333 ]
  %1067 = phi i32 [ %.be16.i347, %.preheader.backedge.i342 ], [ 0, %.preheader.preheader.i333 ]
  %1068 = phi i32 [ %.be15.i346, %.preheader.backedge.i342 ], [ 0, %.preheader.preheader.i333 ]
  %1069 = phi i64 [ %.be14.i345, %.preheader.backedge.i342 ], [ 0, %.preheader.preheader.i333 ]
  %1070 = phi double [ %.be13.i344, %.preheader.backedge.i342 ], [ 1.000000e+00, %.preheader.preheader.i333 ]
  %1071 = phi double [ %.be.i343, %.preheader.backedge.i342 ], [ 0.000000e+00, %.preheader.preheader.i333 ]
  %.in.i337 = getelementptr inbounds nuw i8, ptr %.pn.i336, i64 8
  %1072 = load double, ptr %.in.i337, align 8, !tbaa !28
  %1073 = fcmp une double %1064, 0x7FF0000000000000
  br i1 %1073, label %1074, label %1087

1074:                                             ; preds = %.lr.ph.i335
  %1075 = fcmp oeq double %1065, 0.000000e+00
  br i1 %1075, label %1087, label %1076

1076:                                             ; preds = %1074
  %1077 = fcmp olt double %1071, %1064
  br i1 %1077, label %1078, label %1083

1078:                                             ; preds = %1076
  %1079 = fdiv double %1071, %1064
  %1080 = fmul double %1070, %1079
  %1081 = fmul double %1079, %1080
  %1082 = fadd double %1081, 1.000000e+00
  br label %1087

1083:                                             ; preds = %1076
  %1084 = fdiv double %1064, %1071
  %1085 = fmul double %1084, %1084
  %1086 = fadd double %1070, %1085
  br label %1087

1087:                                             ; preds = %1083, %1078, %1074, %.lr.ph.i335
  %1088 = phi double [ %1066, %1078 ], [ %1066, %1083 ], [ 0x7FF0000000000000, %.lr.ph.i335 ], [ %1066, %1074 ]
  %1089 = phi i32 [ 1, %1078 ], [ 1, %1083 ], [ %1067, %.lr.ph.i335 ], [ %1067, %1074 ]
  %1090 = phi i32 [ %1068, %1078 ], [ %1068, %1083 ], [ 1, %.lr.ph.i335 ], [ %1068, %1074 ]
  %1091 = phi double [ %1082, %1078 ], [ %1086, %1083 ], [ %1070, %.lr.ph.i335 ], [ %1070, %1074 ]
  %1092 = phi double [ %1064, %1078 ], [ %1071, %1083 ], [ %1071, %.lr.ph.i335 ], [ %1071, %1074 ]
  %1093 = tail call double @llvm.fabs.f64(double %1072)
  %1094 = fcmp ord double %1072, 0.000000e+00
  br i1 %1094, label %1095, label %buchar_linalg_norm_c128.exit350

1095:                                             ; preds = %1087
  %1096 = fcmp une double %1093, 0x7FF0000000000000
  br i1 %1096, label %1097, label %.thread.i340

1097:                                             ; preds = %1095
  %1098 = fcmp oeq double %1072, 0.000000e+00
  br i1 %1098, label %1110, label %1099

1099:                                             ; preds = %1097
  %1100 = fcmp olt double %1092, %1093
  br i1 %1100, label %1105, label %1101

1101:                                             ; preds = %1099
  %1102 = fdiv double %1093, %1092
  %1103 = fmul double %1102, %1102
  %1104 = fadd double %1091, %1103
  br label %1110

1105:                                             ; preds = %1099
  %1106 = fdiv double %1092, %1093
  %1107 = fmul double %1091, %1106
  %1108 = fmul double %1106, %1107
  %1109 = fadd double %1108, 1.000000e+00
  br label %1110

1110:                                             ; preds = %1105, %1101, %1097
  %1111 = phi i32 [ 1, %1105 ], [ 1, %1101 ], [ %1089, %1097 ]
  %1112 = phi double [ %1109, %1105 ], [ %1104, %1101 ], [ %1091, %1097 ]
  %1113 = phi double [ %1093, %1105 ], [ %1092, %1101 ], [ %1092, %1097 ]
  %1114 = add nuw nsw i64 %1069, 1
  %.not24.not.i349.not.not.not.not = icmp eq i64 %1114, %1058
  br i1 %.not24.not.i349.not.not.not.not, label %1120, label %.preheader.backedge.i342

.preheader.backedge.i342:                         ; preds = %.thread.i340, %1110
  %.be.i343 = phi double [ %1113, %1110 ], [ %1092, %.thread.i340 ]
  %.be13.i344 = phi double [ %1112, %1110 ], [ %1091, %.thread.i340 ]
  %.be14.i345 = phi i64 [ %1114, %1110 ], [ %1119, %.thread.i340 ]
  %.be15.i346 = phi i32 [ %1090, %1110 ], [ 1, %.thread.i340 ]
  %.be16.i347 = phi i32 [ %1111, %1110 ], [ %1089, %.thread.i340 ]
  %.be17.i348 = phi double [ %1088, %1110 ], [ 0x7FF0000000000000, %.thread.i340 ]
  %1115 = getelementptr inbounds { double, double }, ptr %1059, i64 %.be14.i345
  %1116 = load double, ptr %1115, align 8, !tbaa !28
  %1117 = tail call double @llvm.fabs.f64(double %1116)
  %1118 = fcmp ord double %1116, 0.000000e+00
  br i1 %1118, label %.lr.ph.i335, label %buchar_linalg_norm_c128.exit350, !llvm.loop !35

.thread.i340:                                     ; preds = %1095
  %1119 = add nuw nsw i64 %1069, 1
  %.not.not.i341.not.not.not.not = icmp eq i64 %1119, %1058
  br i1 %.not.not.i341.not.not.not.not, label %buchar_linalg_norm_c128.exit350, label %.preheader.backedge.i342

1120:                                             ; preds = %1110
  %1121 = icmp eq i32 %1090, 0
  br i1 %1121, label %1122, label %buchar_linalg_norm_c128.exit350

1122:                                             ; preds = %1120
  %1123 = tail call double @llvm.sqrt.f64(double %1112)
  %1124 = fmul double %1113, %1123
  %1125 = icmp eq i32 %1111, 0
  %1126 = select i1 %1125, double 0.000000e+00, double %1124
  br label %buchar_linalg_norm_c128.exit350

buchar_linalg_norm_c128.exit350:                  ; preds = %1087, %.preheader.backedge.i342, %.thread.i340, %buchar_linalg_norm_c128.exit330, %.preheader.preheader.i333, %1120, %1122
  %1127 = phi double [ 0.000000e+00, %buchar_linalg_norm_c128.exit330 ], [ %1088, %1120 ], [ %1126, %1122 ], [ %1062, %.preheader.preheader.i333 ], [ %1117, %.preheader.backedge.i342 ], [ %1093, %1087 ], [ 0x7FF0000000000000, %.thread.i340 ]
  %1128 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %1127) #25
  %putchar.i351 = tail call i32 @putchar(i32 10)
  %1129 = load ptr, ptr @__bucle.src.4.left, align 8
  %1130 = icmp eq ptr %1129, null
  br i1 %1130, label %bucle_arc_release.exit, label %do_release.i

do_release.i:                                     ; preds = %buchar_linalg_norm_c128.exit350
  %hdr.i = getelementptr i8, ptr %1129, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 4
  %rc1.i = add i64 %rc.i, -1
  store i64 %rc1.i, ptr %hdr.i, align 4
  %1131 = icmp eq i64 %rc1.i, 0
  br i1 %1131, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %do_release.i
  %tidp.i = getelementptr i8, ptr %1129, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %1132 = add i32 %tid.i, -1
  %1133 = icmp ult i32 %1132, 63
  br i1 %1133, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %1134 = icmp eq ptr %desc.i, null
  br i1 %1134, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %1135 = icmp eq ptr %dtor.i, null
  br i1 %1135, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %1129)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @free(ptr %hdr.i)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %buchar_linalg_norm_c128.exit350, %do_release.i, %skip_dtor.i
  %1136 = load ptr, ptr @__bucle.src.5.right, align 8
  %1137 = icmp eq ptr %1136, null
  br i1 %1137, label %bucle_arc_release.exit368, label %do_release.i352

do_release.i352:                                  ; preds = %bucle_arc_release.exit
  %hdr.i353 = getelementptr i8, ptr %1136, i64 -16
  %rc.i354 = load i64, ptr %hdr.i353, align 4
  %rc1.i355 = add i64 %rc.i354, -1
  store i64 %rc1.i355, ptr %hdr.i353, align 4
  %1138 = icmp eq i64 %rc1.i355, 0
  br i1 %1138, label %do_free.i356, label %bucle_arc_release.exit368

do_free.i356:                                     ; preds = %do_release.i352
  %tidp.i357 = getelementptr i8, ptr %1136, i64 -8
  %tid.i358 = load i32, ptr %tidp.i357, align 4
  %1139 = add i32 %tid.i358, -1
  %1140 = icmp ult i32 %1139, 63
  br i1 %1140, label %lookup_desc.i360, label %skip_dtor.i359

lookup_desc.i360:                                 ; preds = %do_free.i356
  %idx.i361 = zext nneg i32 %tid.i358 to i64
  %slot.i362 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i361
  %desc.i363 = load ptr, ptr %slot.i362, align 8
  %1141 = icmp eq ptr %desc.i363, null
  br i1 %1141, label %skip_dtor.i359, label %read_dtor.i364

read_dtor.i364:                                   ; preds = %lookup_desc.i360
  %dtorp.i365 = getelementptr inbounds nuw i8, ptr %desc.i363, i64 16
  %dtor.i366 = load ptr, ptr %dtorp.i365, align 8
  %1142 = icmp eq ptr %dtor.i366, null
  br i1 %1142, label %skip_dtor.i359, label %call_dtor.i367

call_dtor.i367:                                   ; preds = %read_dtor.i364
  tail call void %dtor.i366(ptr nonnull %1136)
  br label %skip_dtor.i359

skip_dtor.i359:                                   ; preds = %call_dtor.i367, %read_dtor.i364, %lookup_desc.i360, %do_free.i356
  tail call void @free(ptr %hdr.i353)
  br label %bucle_arc_release.exit368

bucle_arc_release.exit368:                        ; preds = %bucle_arc_release.exit, %do_release.i352, %skip_dtor.i359
  %1143 = load ptr, ptr @__bucle.src.11.outer_value, align 8
  %1144 = icmp eq ptr %1143, null
  br i1 %1144, label %bucle_arc_release.exit385, label %do_release.i369

do_release.i369:                                  ; preds = %bucle_arc_release.exit368
  %hdr.i370 = getelementptr i8, ptr %1143, i64 -16
  %rc.i371 = load i64, ptr %hdr.i370, align 4
  %rc1.i372 = add i64 %rc.i371, -1
  store i64 %rc1.i372, ptr %hdr.i370, align 4
  %1145 = icmp eq i64 %rc1.i372, 0
  br i1 %1145, label %do_free.i373, label %bucle_arc_release.exit385

do_free.i373:                                     ; preds = %do_release.i369
  %tidp.i374 = getelementptr i8, ptr %1143, i64 -8
  %tid.i375 = load i32, ptr %tidp.i374, align 4
  %1146 = add i32 %tid.i375, -1
  %1147 = icmp ult i32 %1146, 63
  br i1 %1147, label %lookup_desc.i377, label %skip_dtor.i376

lookup_desc.i377:                                 ; preds = %do_free.i373
  %idx.i378 = zext nneg i32 %tid.i375 to i64
  %slot.i379 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i378
  %desc.i380 = load ptr, ptr %slot.i379, align 8
  %1148 = icmp eq ptr %desc.i380, null
  br i1 %1148, label %skip_dtor.i376, label %read_dtor.i381

read_dtor.i381:                                   ; preds = %lookup_desc.i377
  %dtorp.i382 = getelementptr inbounds nuw i8, ptr %desc.i380, i64 16
  %dtor.i383 = load ptr, ptr %dtorp.i382, align 8
  %1149 = icmp eq ptr %dtor.i383, null
  br i1 %1149, label %skip_dtor.i376, label %call_dtor.i384

call_dtor.i384:                                   ; preds = %read_dtor.i381
  tail call void %dtor.i383(ptr nonnull %1143)
  br label %skip_dtor.i376

skip_dtor.i376:                                   ; preds = %call_dtor.i384, %read_dtor.i381, %lookup_desc.i377, %do_free.i373
  tail call void @free(ptr %hdr.i370)
  br label %bucle_arc_release.exit385

bucle_arc_release.exit385:                        ; preds = %bucle_arc_release.exit368, %do_release.i369, %skip_dtor.i376
  %1150 = load ptr, ptr @__bucle.src.12.matrix_value, align 8
  %1151 = icmp eq ptr %1150, null
  br i1 %1151, label %bucle_arc_release.exit402, label %do_release.i386

do_release.i386:                                  ; preds = %bucle_arc_release.exit385
  %hdr.i387 = getelementptr i8, ptr %1150, i64 -16
  %rc.i388 = load i64, ptr %hdr.i387, align 4
  %rc1.i389 = add i64 %rc.i388, -1
  store i64 %rc1.i389, ptr %hdr.i387, align 4
  %1152 = icmp eq i64 %rc1.i389, 0
  br i1 %1152, label %do_free.i390, label %bucle_arc_release.exit402

do_free.i390:                                     ; preds = %do_release.i386
  %tidp.i391 = getelementptr i8, ptr %1150, i64 -8
  %tid.i392 = load i32, ptr %tidp.i391, align 4
  %1153 = add i32 %tid.i392, -1
  %1154 = icmp ult i32 %1153, 63
  br i1 %1154, label %lookup_desc.i394, label %skip_dtor.i393

lookup_desc.i394:                                 ; preds = %do_free.i390
  %idx.i395 = zext nneg i32 %tid.i392 to i64
  %slot.i396 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i395
  %desc.i397 = load ptr, ptr %slot.i396, align 8
  %1155 = icmp eq ptr %desc.i397, null
  br i1 %1155, label %skip_dtor.i393, label %read_dtor.i398

read_dtor.i398:                                   ; preds = %lookup_desc.i394
  %dtorp.i399 = getelementptr inbounds nuw i8, ptr %desc.i397, i64 16
  %dtor.i400 = load ptr, ptr %dtorp.i399, align 8
  %1156 = icmp eq ptr %dtor.i400, null
  br i1 %1156, label %skip_dtor.i393, label %call_dtor.i401

call_dtor.i401:                                   ; preds = %read_dtor.i398
  tail call void %dtor.i400(ptr nonnull %1150)
  br label %skip_dtor.i393

skip_dtor.i393:                                   ; preds = %call_dtor.i401, %read_dtor.i398, %lookup_desc.i394, %do_free.i390
  tail call void @free(ptr %hdr.i387)
  br label %bucle_arc_release.exit402

bucle_arc_release.exit402:                        ; preds = %bucle_arc_release.exit385, %do_release.i386, %skip_dtor.i393
  %1157 = load ptr, ptr @__bucle.src.10.transposed, align 8
  %1158 = icmp eq ptr %1157, null
  br i1 %1158, label %bucle_arc_release.exit419, label %do_release.i403

do_release.i403:                                  ; preds = %bucle_arc_release.exit402
  %hdr.i404 = getelementptr i8, ptr %1157, i64 -16
  %rc.i405 = load i64, ptr %hdr.i404, align 4
  %rc1.i406 = add i64 %rc.i405, -1
  store i64 %rc1.i406, ptr %hdr.i404, align 4
  %1159 = icmp eq i64 %rc1.i406, 0
  br i1 %1159, label %do_free.i407, label %bucle_arc_release.exit419

do_free.i407:                                     ; preds = %do_release.i403
  %tidp.i408 = getelementptr i8, ptr %1157, i64 -8
  %tid.i409 = load i32, ptr %tidp.i408, align 4
  %1160 = add i32 %tid.i409, -1
  %1161 = icmp ult i32 %1160, 63
  br i1 %1161, label %lookup_desc.i411, label %skip_dtor.i410

lookup_desc.i411:                                 ; preds = %do_free.i407
  %idx.i412 = zext nneg i32 %tid.i409 to i64
  %slot.i413 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i412
  %desc.i414 = load ptr, ptr %slot.i413, align 8
  %1162 = icmp eq ptr %desc.i414, null
  br i1 %1162, label %skip_dtor.i410, label %read_dtor.i415

read_dtor.i415:                                   ; preds = %lookup_desc.i411
  %dtorp.i416 = getelementptr inbounds nuw i8, ptr %desc.i414, i64 16
  %dtor.i417 = load ptr, ptr %dtorp.i416, align 8
  %1163 = icmp eq ptr %dtor.i417, null
  br i1 %1163, label %skip_dtor.i410, label %call_dtor.i418

call_dtor.i418:                                   ; preds = %read_dtor.i415
  tail call void %dtor.i417(ptr nonnull %1157)
  br label %skip_dtor.i410

skip_dtor.i410:                                   ; preds = %call_dtor.i418, %read_dtor.i415, %lookup_desc.i411, %do_free.i407
  tail call void @free(ptr %hdr.i404)
  br label %bucle_arc_release.exit419

bucle_arc_release.exit419:                        ; preds = %bucle_arc_release.exit402, %do_release.i403, %skip_dtor.i410
  %1164 = load ptr, ptr @__bucle.src.9.adjointed, align 8
  %1165 = icmp eq ptr %1164, null
  br i1 %1165, label %bucle_arc_release.exit436, label %do_release.i420

do_release.i420:                                  ; preds = %bucle_arc_release.exit419
  %hdr.i421 = getelementptr i8, ptr %1164, i64 -16
  %rc.i422 = load i64, ptr %hdr.i421, align 4
  %rc1.i423 = add i64 %rc.i422, -1
  store i64 %rc1.i423, ptr %hdr.i421, align 4
  %1166 = icmp eq i64 %rc1.i423, 0
  br i1 %1166, label %do_free.i424, label %bucle_arc_release.exit436

do_free.i424:                                     ; preds = %do_release.i420
  %tidp.i425 = getelementptr i8, ptr %1164, i64 -8
  %tid.i426 = load i32, ptr %tidp.i425, align 4
  %1167 = add i32 %tid.i426, -1
  %1168 = icmp ult i32 %1167, 63
  br i1 %1168, label %lookup_desc.i428, label %skip_dtor.i427

lookup_desc.i428:                                 ; preds = %do_free.i424
  %idx.i429 = zext nneg i32 %tid.i426 to i64
  %slot.i430 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i429
  %desc.i431 = load ptr, ptr %slot.i430, align 8
  %1169 = icmp eq ptr %desc.i431, null
  br i1 %1169, label %skip_dtor.i427, label %read_dtor.i432

read_dtor.i432:                                   ; preds = %lookup_desc.i428
  %dtorp.i433 = getelementptr inbounds nuw i8, ptr %desc.i431, i64 16
  %dtor.i434 = load ptr, ptr %dtorp.i433, align 8
  %1170 = icmp eq ptr %dtor.i434, null
  br i1 %1170, label %skip_dtor.i427, label %call_dtor.i435

call_dtor.i435:                                   ; preds = %read_dtor.i432
  tail call void %dtor.i434(ptr nonnull %1164)
  br label %skip_dtor.i427

skip_dtor.i427:                                   ; preds = %call_dtor.i435, %read_dtor.i432, %lookup_desc.i428, %do_free.i424
  tail call void @free(ptr %hdr.i421)
  br label %bucle_arc_release.exit436

bucle_arc_release.exit436:                        ; preds = %bucle_arc_release.exit419, %do_release.i420, %skip_dtor.i427
  %1171 = load ptr, ptr @__bucle.src.8.integers, align 8
  %1172 = icmp eq ptr %1171, null
  br i1 %1172, label %bucle_arc_release.exit453, label %do_release.i437

do_release.i437:                                  ; preds = %bucle_arc_release.exit436
  %hdr.i438 = getelementptr i8, ptr %1171, i64 -16
  %rc.i439 = load i64, ptr %hdr.i438, align 4
  %rc1.i440 = add i64 %rc.i439, -1
  store i64 %rc1.i440, ptr %hdr.i438, align 4
  %1173 = icmp eq i64 %rc1.i440, 0
  br i1 %1173, label %do_free.i441, label %bucle_arc_release.exit453

do_free.i441:                                     ; preds = %do_release.i437
  %tidp.i442 = getelementptr i8, ptr %1171, i64 -8
  %tid.i443 = load i32, ptr %tidp.i442, align 4
  %1174 = add i32 %tid.i443, -1
  %1175 = icmp ult i32 %1174, 63
  br i1 %1175, label %lookup_desc.i445, label %skip_dtor.i444

lookup_desc.i445:                                 ; preds = %do_free.i441
  %idx.i446 = zext nneg i32 %tid.i443 to i64
  %slot.i447 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i446
  %desc.i448 = load ptr, ptr %slot.i447, align 8
  %1176 = icmp eq ptr %desc.i448, null
  br i1 %1176, label %skip_dtor.i444, label %read_dtor.i449

read_dtor.i449:                                   ; preds = %lookup_desc.i445
  %dtorp.i450 = getelementptr inbounds nuw i8, ptr %desc.i448, i64 16
  %dtor.i451 = load ptr, ptr %dtorp.i450, align 8
  %1177 = icmp eq ptr %dtor.i451, null
  br i1 %1177, label %skip_dtor.i444, label %call_dtor.i452

call_dtor.i452:                                   ; preds = %read_dtor.i449
  tail call void %dtor.i451(ptr nonnull %1171)
  br label %skip_dtor.i444

skip_dtor.i444:                                   ; preds = %call_dtor.i452, %read_dtor.i449, %lookup_desc.i445, %do_free.i441
  tail call void @free(ptr %hdr.i438)
  br label %bucle_arc_release.exit453

bucle_arc_release.exit453:                        ; preds = %bucle_arc_release.exit436, %do_release.i437, %skip_dtor.i444
  %1178 = load ptr, ptr @__bucle.src.12.mixed_vector, align 8
  %1179 = icmp eq ptr %1178, null
  br i1 %1179, label %bucle_arc_release.exit470, label %do_release.i454

do_release.i454:                                  ; preds = %bucle_arc_release.exit453
  %hdr.i455 = getelementptr i8, ptr %1178, i64 -16
  %rc.i456 = load i64, ptr %hdr.i455, align 4
  %rc1.i457 = add i64 %rc.i456, -1
  store i64 %rc1.i457, ptr %hdr.i455, align 4
  %1180 = icmp eq i64 %rc1.i457, 0
  br i1 %1180, label %do_free.i458, label %bucle_arc_release.exit470

do_free.i458:                                     ; preds = %do_release.i454
  %tidp.i459 = getelementptr i8, ptr %1178, i64 -8
  %tid.i460 = load i32, ptr %tidp.i459, align 4
  %1181 = add i32 %tid.i460, -1
  %1182 = icmp ult i32 %1181, 63
  br i1 %1182, label %lookup_desc.i462, label %skip_dtor.i461

lookup_desc.i462:                                 ; preds = %do_free.i458
  %idx.i463 = zext nneg i32 %tid.i460 to i64
  %slot.i464 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i463
  %desc.i465 = load ptr, ptr %slot.i464, align 8
  %1183 = icmp eq ptr %desc.i465, null
  br i1 %1183, label %skip_dtor.i461, label %read_dtor.i466

read_dtor.i466:                                   ; preds = %lookup_desc.i462
  %dtorp.i467 = getelementptr inbounds nuw i8, ptr %desc.i465, i64 16
  %dtor.i468 = load ptr, ptr %dtorp.i467, align 8
  %1184 = icmp eq ptr %dtor.i468, null
  br i1 %1184, label %skip_dtor.i461, label %call_dtor.i469

call_dtor.i469:                                   ; preds = %read_dtor.i466
  tail call void %dtor.i468(ptr nonnull %1178)
  br label %skip_dtor.i461

skip_dtor.i461:                                   ; preds = %call_dtor.i469, %read_dtor.i466, %lookup_desc.i462, %do_free.i458
  tail call void @free(ptr %hdr.i455)
  br label %bucle_arc_release.exit470

bucle_arc_release.exit470:                        ; preds = %bucle_arc_release.exit453, %do_release.i454, %skip_dtor.i461
  %1185 = load ptr, ptr @__bucle.src.12.mixed_matrix, align 8
  %1186 = icmp eq ptr %1185, null
  br i1 %1186, label %bucle_arc_release.exit487, label %do_release.i471

do_release.i471:                                  ; preds = %bucle_arc_release.exit470
  %hdr.i472 = getelementptr i8, ptr %1185, i64 -16
  %rc.i473 = load i64, ptr %hdr.i472, align 4
  %rc1.i474 = add i64 %rc.i473, -1
  store i64 %rc1.i474, ptr %hdr.i472, align 4
  %1187 = icmp eq i64 %rc1.i474, 0
  br i1 %1187, label %do_free.i475, label %bucle_arc_release.exit487

do_free.i475:                                     ; preds = %do_release.i471
  %tidp.i476 = getelementptr i8, ptr %1185, i64 -8
  %tid.i477 = load i32, ptr %tidp.i476, align 4
  %1188 = add i32 %tid.i477, -1
  %1189 = icmp ult i32 %1188, 63
  br i1 %1189, label %lookup_desc.i479, label %skip_dtor.i478

lookup_desc.i479:                                 ; preds = %do_free.i475
  %idx.i480 = zext nneg i32 %tid.i477 to i64
  %slot.i481 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i480
  %desc.i482 = load ptr, ptr %slot.i481, align 8
  %1190 = icmp eq ptr %desc.i482, null
  br i1 %1190, label %skip_dtor.i478, label %read_dtor.i483

read_dtor.i483:                                   ; preds = %lookup_desc.i479
  %dtorp.i484 = getelementptr inbounds nuw i8, ptr %desc.i482, i64 16
  %dtor.i485 = load ptr, ptr %dtorp.i484, align 8
  %1191 = icmp eq ptr %dtor.i485, null
  br i1 %1191, label %skip_dtor.i478, label %call_dtor.i486

call_dtor.i486:                                   ; preds = %read_dtor.i483
  tail call void %dtor.i485(ptr nonnull %1185)
  br label %skip_dtor.i478

skip_dtor.i478:                                   ; preds = %call_dtor.i486, %read_dtor.i483, %lookup_desc.i479, %do_free.i475
  tail call void @free(ptr %hdr.i472)
  br label %bucle_arc_release.exit487

bucle_arc_release.exit487:                        ; preds = %bucle_arc_release.exit470, %do_release.i471, %skip_dtor.i478
  %1192 = load ptr, ptr @__bucle.src.13.vector_matrix, align 8
  %1193 = icmp eq ptr %1192, null
  br i1 %1193, label %bucle_arc_release.exit504, label %do_release.i488

do_release.i488:                                  ; preds = %bucle_arc_release.exit487
  %hdr.i489 = getelementptr i8, ptr %1192, i64 -16
  %rc.i490 = load i64, ptr %hdr.i489, align 4
  %rc1.i491 = add i64 %rc.i490, -1
  store i64 %rc1.i491, ptr %hdr.i489, align 4
  %1194 = icmp eq i64 %rc1.i491, 0
  br i1 %1194, label %do_free.i492, label %bucle_arc_release.exit504

do_free.i492:                                     ; preds = %do_release.i488
  %tidp.i493 = getelementptr i8, ptr %1192, i64 -8
  %tid.i494 = load i32, ptr %tidp.i493, align 4
  %1195 = add i32 %tid.i494, -1
  %1196 = icmp ult i32 %1195, 63
  br i1 %1196, label %lookup_desc.i496, label %skip_dtor.i495

lookup_desc.i496:                                 ; preds = %do_free.i492
  %idx.i497 = zext nneg i32 %tid.i494 to i64
  %slot.i498 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i497
  %desc.i499 = load ptr, ptr %slot.i498, align 8
  %1197 = icmp eq ptr %desc.i499, null
  br i1 %1197, label %skip_dtor.i495, label %read_dtor.i500

read_dtor.i500:                                   ; preds = %lookup_desc.i496
  %dtorp.i501 = getelementptr inbounds nuw i8, ptr %desc.i499, i64 16
  %dtor.i502 = load ptr, ptr %dtorp.i501, align 8
  %1198 = icmp eq ptr %dtor.i502, null
  br i1 %1198, label %skip_dtor.i495, label %call_dtor.i503

call_dtor.i503:                                   ; preds = %read_dtor.i500
  tail call void %dtor.i502(ptr nonnull %1192)
  br label %skip_dtor.i495

skip_dtor.i495:                                   ; preds = %call_dtor.i503, %read_dtor.i500, %lookup_desc.i496, %do_free.i492
  tail call void @free(ptr %hdr.i489)
  br label %bucle_arc_release.exit504

bucle_arc_release.exit504:                        ; preds = %bucle_arc_release.exit487, %do_release.i488, %skip_dtor.i495
  %1199 = load ptr, ptr @__bucle.src.17.infinity_then_nan, align 8
  %1200 = icmp eq ptr %1199, null
  br i1 %1200, label %bucle_arc_release.exit521, label %do_release.i505

do_release.i505:                                  ; preds = %bucle_arc_release.exit504
  %hdr.i506 = getelementptr i8, ptr %1199, i64 -16
  %rc.i507 = load i64, ptr %hdr.i506, align 4
  %rc1.i508 = add i64 %rc.i507, -1
  store i64 %rc1.i508, ptr %hdr.i506, align 4
  %1201 = icmp eq i64 %rc1.i508, 0
  br i1 %1201, label %do_free.i509, label %bucle_arc_release.exit521

do_free.i509:                                     ; preds = %do_release.i505
  %tidp.i510 = getelementptr i8, ptr %1199, i64 -8
  %tid.i511 = load i32, ptr %tidp.i510, align 4
  %1202 = add i32 %tid.i511, -1
  %1203 = icmp ult i32 %1202, 63
  br i1 %1203, label %lookup_desc.i513, label %skip_dtor.i512

lookup_desc.i513:                                 ; preds = %do_free.i509
  %idx.i514 = zext nneg i32 %tid.i511 to i64
  %slot.i515 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i514
  %desc.i516 = load ptr, ptr %slot.i515, align 8
  %1204 = icmp eq ptr %desc.i516, null
  br i1 %1204, label %skip_dtor.i512, label %read_dtor.i517

read_dtor.i517:                                   ; preds = %lookup_desc.i513
  %dtorp.i518 = getelementptr inbounds nuw i8, ptr %desc.i516, i64 16
  %dtor.i519 = load ptr, ptr %dtorp.i518, align 8
  %1205 = icmp eq ptr %dtor.i519, null
  br i1 %1205, label %skip_dtor.i512, label %call_dtor.i520

call_dtor.i520:                                   ; preds = %read_dtor.i517
  tail call void %dtor.i519(ptr nonnull %1199)
  br label %skip_dtor.i512

skip_dtor.i512:                                   ; preds = %call_dtor.i520, %read_dtor.i517, %lookup_desc.i513, %do_free.i509
  tail call void @free(ptr %hdr.i506)
  br label %bucle_arc_release.exit521

bucle_arc_release.exit521:                        ; preds = %bucle_arc_release.exit504, %do_release.i505, %skip_dtor.i512
  %1206 = load ptr, ptr @__bucle.src.17.nan_then_infinity, align 8
  %1207 = icmp eq ptr %1206, null
  br i1 %1207, label %bucle_arc_release.exit538, label %do_release.i522

do_release.i522:                                  ; preds = %bucle_arc_release.exit521
  %hdr.i523 = getelementptr i8, ptr %1206, i64 -16
  %rc.i524 = load i64, ptr %hdr.i523, align 4
  %rc1.i525 = add i64 %rc.i524, -1
  store i64 %rc1.i525, ptr %hdr.i523, align 4
  %1208 = icmp eq i64 %rc1.i525, 0
  br i1 %1208, label %do_free.i526, label %bucle_arc_release.exit538

do_free.i526:                                     ; preds = %do_release.i522
  %tidp.i527 = getelementptr i8, ptr %1206, i64 -8
  %tid.i528 = load i32, ptr %tidp.i527, align 4
  %1209 = add i32 %tid.i528, -1
  %1210 = icmp ult i32 %1209, 63
  br i1 %1210, label %lookup_desc.i530, label %skip_dtor.i529

lookup_desc.i530:                                 ; preds = %do_free.i526
  %idx.i531 = zext nneg i32 %tid.i528 to i64
  %slot.i532 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i531
  %desc.i533 = load ptr, ptr %slot.i532, align 8
  %1211 = icmp eq ptr %desc.i533, null
  br i1 %1211, label %skip_dtor.i529, label %read_dtor.i534

read_dtor.i534:                                   ; preds = %lookup_desc.i530
  %dtorp.i535 = getelementptr inbounds nuw i8, ptr %desc.i533, i64 16
  %dtor.i536 = load ptr, ptr %dtorp.i535, align 8
  %1212 = icmp eq ptr %dtor.i536, null
  br i1 %1212, label %skip_dtor.i529, label %call_dtor.i537

call_dtor.i537:                                   ; preds = %read_dtor.i534
  tail call void %dtor.i536(ptr nonnull %1206)
  br label %skip_dtor.i529

skip_dtor.i529:                                   ; preds = %call_dtor.i537, %read_dtor.i534, %lookup_desc.i530, %do_free.i526
  tail call void @free(ptr %hdr.i523)
  br label %bucle_arc_release.exit538

bucle_arc_release.exit538:                        ; preds = %bucle_arc_release.exit521, %do_release.i522, %skip_dtor.i529
  %1213 = load ptr, ptr @__bucle.src.12.one_infinity, align 8
  %1214 = icmp eq ptr %1213, null
  br i1 %1214, label %bucle_arc_release.exit555, label %do_release.i539

do_release.i539:                                  ; preds = %bucle_arc_release.exit538
  %hdr.i540 = getelementptr i8, ptr %1213, i64 -16
  %rc.i541 = load i64, ptr %hdr.i540, align 4
  %rc1.i542 = add i64 %rc.i541, -1
  store i64 %rc1.i542, ptr %hdr.i540, align 4
  %1215 = icmp eq i64 %rc1.i542, 0
  br i1 %1215, label %do_free.i543, label %bucle_arc_release.exit555

do_free.i543:                                     ; preds = %do_release.i539
  %tidp.i544 = getelementptr i8, ptr %1213, i64 -8
  %tid.i545 = load i32, ptr %tidp.i544, align 4
  %1216 = add i32 %tid.i545, -1
  %1217 = icmp ult i32 %1216, 63
  br i1 %1217, label %lookup_desc.i547, label %skip_dtor.i546

lookup_desc.i547:                                 ; preds = %do_free.i543
  %idx.i548 = zext nneg i32 %tid.i545 to i64
  %slot.i549 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i548
  %desc.i550 = load ptr, ptr %slot.i549, align 8
  %1218 = icmp eq ptr %desc.i550, null
  br i1 %1218, label %skip_dtor.i546, label %read_dtor.i551

read_dtor.i551:                                   ; preds = %lookup_desc.i547
  %dtorp.i552 = getelementptr inbounds nuw i8, ptr %desc.i550, i64 16
  %dtor.i553 = load ptr, ptr %dtorp.i552, align 8
  %1219 = icmp eq ptr %dtor.i553, null
  br i1 %1219, label %skip_dtor.i546, label %call_dtor.i554

call_dtor.i554:                                   ; preds = %read_dtor.i551
  tail call void %dtor.i553(ptr nonnull %1213)
  br label %skip_dtor.i546

skip_dtor.i546:                                   ; preds = %call_dtor.i554, %read_dtor.i551, %lookup_desc.i547, %do_free.i543
  tail call void @free(ptr %hdr.i540)
  br label %bucle_arc_release.exit555

bucle_arc_release.exit555:                        ; preds = %bucle_arc_release.exit538, %do_release.i539, %skip_dtor.i546
  %1220 = load ptr, ptr @__bucle.src.6.finite, align 8
  %1221 = icmp eq ptr %1220, null
  br i1 %1221, label %bucle_arc_release.exit572, label %do_release.i556

do_release.i556:                                  ; preds = %bucle_arc_release.exit555
  %hdr.i557 = getelementptr i8, ptr %1220, i64 -16
  %rc.i558 = load i64, ptr %hdr.i557, align 4
  %rc1.i559 = add i64 %rc.i558, -1
  store i64 %rc1.i559, ptr %hdr.i557, align 4
  %1222 = icmp eq i64 %rc1.i559, 0
  br i1 %1222, label %do_free.i560, label %bucle_arc_release.exit572

do_free.i560:                                     ; preds = %do_release.i556
  %tidp.i561 = getelementptr i8, ptr %1220, i64 -8
  %tid.i562 = load i32, ptr %tidp.i561, align 4
  %1223 = add i32 %tid.i562, -1
  %1224 = icmp ult i32 %1223, 63
  br i1 %1224, label %lookup_desc.i564, label %skip_dtor.i563

lookup_desc.i564:                                 ; preds = %do_free.i560
  %idx.i565 = zext nneg i32 %tid.i562 to i64
  %slot.i566 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i565
  %desc.i567 = load ptr, ptr %slot.i566, align 8
  %1225 = icmp eq ptr %desc.i567, null
  br i1 %1225, label %skip_dtor.i563, label %read_dtor.i568

read_dtor.i568:                                   ; preds = %lookup_desc.i564
  %dtorp.i569 = getelementptr inbounds nuw i8, ptr %desc.i567, i64 16
  %dtor.i570 = load ptr, ptr %dtorp.i569, align 8
  %1226 = icmp eq ptr %dtor.i570, null
  br i1 %1226, label %skip_dtor.i563, label %call_dtor.i571

call_dtor.i571:                                   ; preds = %read_dtor.i568
  tail call void %dtor.i570(ptr nonnull %1220)
  br label %skip_dtor.i563

skip_dtor.i563:                                   ; preds = %call_dtor.i571, %read_dtor.i568, %lookup_desc.i564, %do_free.i560
  tail call void @free(ptr %hdr.i557)
  br label %bucle_arc_release.exit572

bucle_arc_release.exit572:                        ; preds = %bucle_arc_release.exit555, %do_release.i556, %skip_dtor.i563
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
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.100, i64 noundef %0) #25
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_f64_noeol(double noundef %0) local_unnamed_addr #3 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %0) #25
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_bool_noeol(i1 noundef zeroext %0) local_unnamed_addr #3 {
  %2 = select i1 %0, ptr @.str.3, ptr @.str.4
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.12.117, ptr noundef nonnull %2) #25
  ret void
}

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #4

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @buchar_linalg_extent_error(ptr noundef %0, ptr noundef %1, i64 noundef %2, i64 noundef %3) local_unnamed_addr #5 {
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.12.117, ptr noundef nonnull @.str.2.96) #25
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.12.117, ptr noundef %0) #25
  %7 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.12.117, ptr noundef nonnull @.str.17) #25
  %8 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.12.117, ptr noundef %1) #25
  %9 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.12.117, ptr noundef nonnull @.str.18) #25
  %10 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.100, i64 noundef %3) #25
  %11 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.12.117, ptr noundef nonnull @.str.19) #25
  %12 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.100, i64 noundef %2) #25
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
declare double @llvm.sqrt.f64(double) #6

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
  br i1 %42, label %43, label %14, !llvm.loop !61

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
  br i1 %58, label %.loopexit, label %49, !llvm.loop !62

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
  tail call void %3(i64 2, ptr %slot.i) #25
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
  %9 = load i64, ptr %8, align 8, !tbaa !45
  %10 = icmp sgt i64 %9, -1
  br i1 %10, label %12, label %.loopexit12

.loopexit12:                                      ; preds = %.preheader15, %.preheader
  %11 = phi i64 [ %9, %.preheader ], [ %28, %.preheader15 ]
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.46, i64 noundef %11) #25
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.46) #25
  unreachable

20:                                               ; preds = %.loopexit13
  %21 = extractvalue { i64, i1 } %17, 0
  %22 = add nuw nsw i64 %14, 1
  %23 = icmp eq i64 %22, %0
  br i1 %23, label %5, label %.preheader15, !llvm.loop !64

.preheader15:                                     ; preds = %3, %20
  %24 = phi i64 [ %21, %20 ], [ 1, %3 ]
  %25 = phi i64 [ %22, %20 ], [ 0, %3 ]
  %26 = phi i32 [ %15, %20 ], [ 0, %3 ]
  %27 = getelementptr inbounds nuw i64, ptr %2, i64 %25
  %28 = load i64, ptr %27, align 8, !tbaa !45
  %29 = icmp sgt i64 %28, -1
  br i1 %29, label %30, label %.loopexit12

30:                                               ; preds = %.preheader15
  %31 = icmp eq i64 %28, 0
  br i1 %31, label %32, label %.loopexit13

32:                                               ; preds = %30
  %33 = add nuw nsw i64 %25, 1
  %.not33.not.not.not = icmp eq i64 %33, %0
  br i1 %.not33.not.not.not, label %.loopexit14, label %.preheader

34:                                               ; preds = %12
  %35 = add nuw nsw i64 %7, 1
  %.not.not.not.not = icmp eq i64 %35, %0
  br i1 %.not.not.not.not, label %.loopexit14, label %.preheader, !llvm.loop !65

36:                                               ; preds = %5
  %37 = icmp slt i64 %21, 0
  br i1 %37, label %38, label %.loopexit14

38:                                               ; preds = %36
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.46, i64 noundef %21) #25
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
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.46, i64 noundef %39) #25
  unreachable

45:                                               ; preds = %.loopexit14, %41
  %46 = mul i64 %39, %1
  %47 = tail call i64 @llvm.umax.i64(i64 %46, i64 1)
  %48 = shl i64 %0, 3
  %49 = sub i64 9223372036854775736, %48
  %50 = icmp ugt i64 %47, %49
  br i1 %50, label %51, label %52

51:                                               ; preds = %45
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.46, i64 noundef %39) #25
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
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.46, i64 noundef range(i64 1, 0) %47) #25
  unreachable

63:                                               ; preds = %59
  %64 = add i64 %48, 71
  %65 = add i64 %64, %47
  %66 = icmp slt i64 %65, 0
  br i1 %66, label %67, label %68

67:                                               ; preds = %63
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.46, i64 noundef %65) #25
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.46) #25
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
  %89 = load <2 x i64>, ptr %87, align 8, !tbaa !45
  %90 = load <2 x i64>, ptr %88, align 8, !tbaa !45
  %91 = getelementptr inbounds nuw i64, ptr %81, i64 %86
  %92 = getelementptr inbounds nuw i8, ptr %91, i64 16
  store <2 x i64> %89, ptr %91, align 8, !tbaa !26
  store <2 x i64> %90, ptr %92, align 8, !tbaa !26
  %93 = add nuw nsw i64 %86, 4
  %94 = icmp eq i64 %93, %84
  br i1 %94, label %95, label %85, !llvm.loop !67

95:                                               ; preds = %85
  %96 = icmp eq i64 %0, %84
  br i1 %96, label %.loopexit, label %.loopexit.loopexit

.loopexit.loopexit:                               ; preds = %80, %95
  %97 = phi i64 [ 0, %80 ], [ %84, %95 ]
  %98 = shl i64 %97, 3
  %99 = getelementptr i8, ptr %hdr.i.i, i64 %98
  %scevgep = getelementptr i8, ptr %99, i64 56
  %scevgep81 = getelementptr nuw i8, ptr %2, i64 %98
  %100 = sub i64 %48, %98
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 8 %scevgep, ptr align 8 %scevgep81, i64 %100, i1 false), !tbaa !69
  %.pre = load i64, ptr %78, align 8, !tbaa !26
  %.pre82 = shl i64 %.pre, 3
  br label %.loopexit

.loopexit:                                        ; preds = %.loopexit.loopexit, %95, %dynarray_alloc.exit
  %.pre-phi = phi i64 [ %.pre82, %.loopexit.loopexit ], [ %48, %95 ], [ %48, %dynarray_alloc.exit ]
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
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.12.117, ptr noundef nonnull @.str.2.48) #25
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.100, i64 noundef %0) #25
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.12.117, ptr noundef nonnull @.str.3.49) #25
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.100, i64 noundef %1) #25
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
define dso_local void @buchar_linalg_matvec_c128(ptr noundef writeonly captures(none) %0, ptr noundef readonly captures(none) %1, i64 noundef %2, ptr noundef readonly captures(none) %3, i64 noundef %4, i64 noundef %5, i64 noundef %6) local_unnamed_addr #19 {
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
  br i1 %18, label %.loopexit4, label %11, !llvm.loop !44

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
  %30 = load double, ptr %29, align 8, !tbaa !28, !noalias !70
  br label %35

31:                                               ; preds = %19
  %32 = getelementptr inbounds i64, ptr %1, i64 %22
  %33 = load i64, ptr %32, align 8, !tbaa !45, !noalias !70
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
  %43 = load double, ptr %42, align 8, !tbaa !28, !noalias !73
  %44 = insertelement <2 x double> <double poison, double 0.000000e+00>, double %43, i64 0
  br label %50

45:                                               ; preds = %35
  %46 = getelementptr inbounds nuw i64, ptr %3, i64 %20
  %47 = load i64, ptr %46, align 8, !tbaa !45, !noalias !73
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
  br i1 %64, label %.loopexit, label %19, !llvm.loop !50
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @buchar_linalg_matmul_c128(ptr noundef writeonly captures(none) %0, ptr noundef readonly captures(none) %1, i64 noundef %2, ptr noundef readonly captures(none) %3, i64 noundef %4, i64 noundef %5, i64 noundef %6, i64 noundef %7) local_unnamed_addr #19 {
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
  br i1 %22, label %.loopexit6, label %13, !llvm.loop !51

.loopexit:                                        ; preds = %59, %19
  %23 = phi <2 x double> [ zeroinitializer, %19 ], [ %71, %59 ]
  %24 = getelementptr { double, double }, ptr %18, i64 %20
  store <2 x double> %23, ptr %24, align 8, !tbaa !28
  %25 = add nuw nsw i64 %20, 1
  %26 = icmp eq i64 %25, %7
  br i1 %26, label %.loopexit5, label %19, !llvm.loop !52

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
  %37 = load double, ptr %36, align 8, !tbaa !28, !noalias !76
  br label %42

38:                                               ; preds = %.preheader
  %39 = getelementptr inbounds i64, ptr %1, i64 %29
  %40 = load i64, ptr %39, align 8, !tbaa !45, !noalias !76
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
  %52 = load double, ptr %51, align 8, !tbaa !28, !noalias !79
  %53 = insertelement <2 x double> <double poison, double 0.000000e+00>, double %52, i64 0
  br label %59

54:                                               ; preds = %42
  %55 = getelementptr inbounds i64, ptr %3, i64 %46
  %56 = load i64, ptr %55, align 8, !tbaa !45, !noalias !79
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
  br i1 %73, label %.loopexit, label %.preheader, !llvm.loop !56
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
  %21 = load double, ptr %20, align 8, !tbaa !28, !noalias !82
  br label %26

22:                                               ; preds = %.preheader
  %23 = getelementptr inbounds i64, ptr %1, i64 %13
  %24 = load i64, ptr %23, align 8, !tbaa !45, !noalias !82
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
  %37 = load double, ptr %36, align 8, !tbaa !28, !noalias !85
  br label %42

38:                                               ; preds = %26
  %39 = getelementptr inbounds i64, ptr %4, i64 %29
  %40 = load i64, ptr %39, align 8, !tbaa !45, !noalias !85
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
define dso_local double @buchar_linalg_norm_c128(ptr noundef readonly captures(none) %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #20 {
  %4 = icmp sgt i64 %2, 0
  br i1 %4, label %.preheader.preheader, label %.loopexit

.preheader.preheader:                             ; preds = %3
  %5 = load double, ptr %0, align 8, !tbaa !28
  %6 = tail call double @llvm.fabs.f64(double %5)
  %7 = fcmp ord double %5, 0.000000e+00
  br i1 %7, label %.lr.ph, label %.loopexit

.lr.ph:                                           ; preds = %.preheader.preheader, %.preheader.backedge
  %8 = phi double [ %62, %.preheader.backedge ], [ %6, %.preheader.preheader ]
  %.pn = phi ptr [ %60, %.preheader.backedge ], [ %0, %.preheader.preheader ]
  %9 = phi double [ %61, %.preheader.backedge ], [ %5, %.preheader.preheader ]
  %10 = phi double [ %.be17, %.preheader.backedge ], [ 0.000000e+00, %.preheader.preheader ]
  %11 = phi i32 [ %.be16, %.preheader.backedge ], [ 0, %.preheader.preheader ]
  %12 = phi i32 [ %.be15, %.preheader.backedge ], [ 0, %.preheader.preheader ]
  %13 = phi i64 [ %.be14, %.preheader.backedge ], [ 0, %.preheader.preheader ]
  %14 = phi double [ %.be13, %.preheader.backedge ], [ 1.000000e+00, %.preheader.preheader ]
  %15 = phi double [ %.be, %.preheader.backedge ], [ 0.000000e+00, %.preheader.preheader ]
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
  %38 = fcmp ord double %16, 0.000000e+00
  br i1 %38, label %39, label %.loopexit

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
  %.not24.not.not = icmp eq i64 %58, %2
  br i1 %.not24.not.not, label %65, label %.preheader.backedge

.preheader.backedge:                              ; preds = %54, %.thread
  %.be = phi double [ %57, %54 ], [ %36, %.thread ]
  %.be13 = phi double [ %56, %54 ], [ %35, %.thread ]
  %.be14 = phi i64 [ %58, %54 ], [ %64, %.thread ]
  %.be15 = phi i32 [ %34, %54 ], [ 1, %.thread ]
  %.be16 = phi i32 [ %55, %54 ], [ %33, %.thread ]
  %.be17 = phi double [ %32, %54 ], [ 0x7FF0000000000000, %.thread ]
  %59 = mul i64 %.be14, %1
  %60 = getelementptr inbounds { double, double }, ptr %0, i64 %59
  %61 = load double, ptr %60, align 8, !tbaa !28
  %62 = tail call double @llvm.fabs.f64(double %61)
  %63 = fcmp ord double %61, 0.000000e+00
  br i1 %63, label %.lr.ph, label %.loopexit, !llvm.loop !35

.thread:                                          ; preds = %39
  %64 = add nuw nsw i64 %13, 1
  %.not.not.not = icmp eq i64 %64, %2
  br i1 %.not.not.not, label %.loopexit, label %.preheader.backedge

65:                                               ; preds = %54
  %66 = icmp eq i32 %34, 0
  br i1 %66, label %67, label %.loopexit

67:                                               ; preds = %65
  %68 = tail call double @llvm.sqrt.f64(double %56)
  %69 = fmul double %57, %68
  %70 = icmp eq i32 %55, 0
  %71 = select i1 %70, double 0.000000e+00, double %69
  br label %.loopexit

.loopexit:                                        ; preds = %31, %.preheader.backedge, %.thread, %.preheader.preheader, %67, %3, %65
  %72 = phi double [ 0.000000e+00, %3 ], [ %32, %65 ], [ %71, %67 ], [ %6, %.preheader.preheader ], [ 0x7FF0000000000000, %.thread ], [ %37, %31 ], [ %62, %.preheader.backedge ]
  ret double %72
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @buchar_linalg_outer_c128(ptr noundef writeonly captures(none) %0, ptr noundef readonly captures(none) %1, i64 noundef %2, i64 noundef %3, ptr noundef readonly captures(none) %4, i64 noundef %5, i64 noundef %6, i64 noundef %7, i64 noundef %8) local_unnamed_addr #19 {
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
  br i1 %23, label %.loopexit4, label %13, !llvm.loop !36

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
  %31 = load double, ptr %19, align 8, !tbaa !28, !noalias !88
  br label %35

32:                                               ; preds = %24
  %33 = load i64, ptr %19, align 8, !tbaa !45, !noalias !88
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
  %46 = load double, ptr %45, align 8, !tbaa !28, !noalias !91
  br label %51

47:                                               ; preds = %35
  %48 = getelementptr inbounds i64, ptr %4, i64 %38
  %49 = load i64, ptr %48, align 8, !tbaa !45, !noalias !91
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
  br i1 %62, label %.loopexit, label %24, !llvm.loop !37
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @buchar_linalg_transpose_c128(ptr noundef writeonly captures(none) %0, ptr noundef readonly captures(none) %1, i64 noundef %2, i64 noundef %3, i64 noundef %4) local_unnamed_addr #19 {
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
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %24, ptr noundef nonnull align 8 dereferenceable(16) %25, i64 16, i1 false), !tbaa.struct !41
  br label %33

33:                                               ; preds = %22, %32, %26, %16
  %34 = add nuw nsw i64 %17, 1
  %35 = icmp eq i64 %34, %3
  br i1 %35, label %.loopexit, label %16, !llvm.loop !42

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
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %37, ptr noundef nonnull align 8 dereferenceable(16) %39, i64 16, i1 false), !tbaa.struct !41
  %56 = or disjoint i64 %36, 1
  %57 = getelementptr { double, double }, ptr %21, i64 %56
  %58 = mul i64 %56, %3
  %59 = getelementptr { double, double }, ptr %18, i64 %58
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %57, ptr noundef nonnull align 8 dereferenceable(16) %59, i64 16, i1 false), !tbaa.struct !41
  br label %60

60:                                               ; preds = %55, %40
  %61 = add nuw i64 %36, 2
  %62 = icmp eq i64 %61, %12
  br i1 %62, label %22, label %.preheader, !llvm.loop !43
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #5 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.12.117, ptr noundef nonnull @.str.94) #25
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.12.117, ptr noundef %0) #25
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.136)
  tail call void @exit(i32 noundef 1) #26
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #5 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.12.117, ptr noundef nonnull @.str.2.96) #25
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.12.117, ptr noundef %0) #25
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.12.117, ptr noundef nonnull @.str.3.97) #25
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.100, i64 noundef %1) #25
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.137)
  tail call void @exit(i32 noundef 1) #26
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
  %3 = load ptr, ptr %2, align 8, !tbaa !94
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.105) #25
  unreachable

19:                                               ; preds = %bucle_arc_alloc.exit.i
  %20 = getelementptr i8, ptr %hdr.i.i, i64 24
  store i64 %1, ptr %20, align 8, !tbaa !97
  %21 = add i64 %1, 1
  %22 = icmp slt i64 %21, 0
  br i1 %22, label %23, label %24

23:                                               ; preds = %19
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.105, i64 noundef %21) #25
  unreachable

24:                                               ; preds = %19
  %25 = tail call i64 @llvm.umax.i64(i64 %21, i64 1)
  %26 = tail call ptr @malloc(i64 noundef %25) #27
  %27 = icmp eq ptr %26, null
  br i1 %27, label %28, label %buchar_string_alloc.exit

28:                                               ; preds = %24
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.105) #25
  unreachable

buchar_string_alloc.exit:                         ; preds = %24
  %29 = getelementptr i8, ptr %hdr.i.i, i64 32
  store ptr %26, ptr %29, align 8, !tbaa !94
  store i8 0, ptr %26, align 1, !tbaa !69
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %26, ptr align 1 %0, i64 %1, i1 false)
  %30 = getelementptr inbounds i8, ptr %26, i64 %1
  store i8 0, ptr %30, align 1, !tbaa !69
  store i64 %1, ptr %payload.i.i, align 8, !tbaa !98
  ret ptr %payload.i.i
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i64 0, 2) i64 @buchar_string_eq(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #23 {
  %3 = load i64, ptr %0, align 8, !tbaa !98
  %4 = load i64, ptr %1, align 8, !tbaa !98
  %5 = icmp eq i64 %3, %4
  br i1 %5, label %6, label %14

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %8 = load ptr, ptr %7, align 8, !tbaa !94
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %10 = load ptr, ptr %9, align 8, !tbaa !94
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
  %3 = load ptr, ptr %2, align 8, !tbaa !94
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.12.117, ptr noundef %3) #25
  ret void
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i64 0, 2) i64 @buchar_variant_eq(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #23 {
  %3 = load i64, ptr %0, align 8, !tbaa !99
  %4 = load i64, ptr %1, align 8, !tbaa !99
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
  %9 = load i64, ptr %8, align 8, !tbaa !45
  %10 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %11 = load i64, ptr %10, align 8, !tbaa !45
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
  %33 = load i64, ptr %32, align 8, !tbaa !45
  %34 = inttoptr i64 %33 to ptr
  %35 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %36 = load i64, ptr %35, align 8, !tbaa !45
  %37 = inttoptr i64 %36 to ptr
  %38 = load i64, ptr %34, align 8, !tbaa !98
  %39 = load i64, ptr %37, align 8, !tbaa !98
  %40 = icmp eq i64 %38, %39
  br i1 %40, label %41, label %buchar_string_eq.exit

41:                                               ; preds = %31
  %42 = getelementptr inbounds nuw i8, ptr %34, i64 16
  %43 = load ptr, ptr %42, align 8, !tbaa !94
  %44 = getelementptr inbounds nuw i8, ptr %37, i64 16
  %45 = load ptr, ptr %44, align 8, !tbaa !94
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
attributes #20 = { nofree norecurse nosync nounwind memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #21 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable }
attributes #22 = { mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #23 = { mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #24 = { nofree nounwind }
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
!27 = !{!"_BitInt(64)", !17, i64 0}
!28 = !{!29, !29, i64 0}
!29 = !{!"double", !17, i64 0}
!30 = distinct !{!30, !31, !32, !33, !34}
!31 = !{!"llvm.loop.mustprogress"}
!32 = !{!"llvm.loop.vectorize.width", i32 1}
!33 = !{!"llvm.loop.interleave.count", i32 1}
!34 = !{!"llvm.loop.unroll.runtime.disable"}
!35 = distinct !{!35, !31, !32, !33, !34}
!36 = distinct !{!36, !31, !32, !33, !34}
!37 = distinct !{!37, !31, !32, !33, !34}
!38 = !{}
!39 = !{i64 56}
!40 = !{i64 8}
!41 = !{i64 0, i64 8, !28, i64 8, i64 8, !28}
!42 = distinct !{!42, !31, !32, !33, !34}
!43 = distinct !{!43, !31, !32, !33, !34}
!44 = distinct !{!44, !31, !32, !33, !34}
!45 = !{!46, !46, i64 0}
!46 = !{!"long long", !17, i64 0}
!47 = !{!48}
!48 = distinct !{!48, !49, !"buchar_linalg_load_number: argument 0"}
!49 = distinct !{!49, !"buchar_linalg_load_number"}
!50 = distinct !{!50, !31, !32, !33, !34}
!51 = distinct !{!51, !31, !32, !33, !34}
!52 = distinct !{!52, !31, !32, !33, !34}
!53 = !{!54}
!54 = distinct !{!54, !55, !"buchar_linalg_load_number: argument 0"}
!55 = distinct !{!55, !"buchar_linalg_load_number"}
!56 = distinct !{!56, !31, !32, !33, !34}
!57 = !{i64 48}
!58 = !{!59}
!59 = distinct !{!59, !60, !"buchar_linalg_load_number: argument 0"}
!60 = distinct !{!60, !"buchar_linalg_load_number"}
!61 = distinct !{!61, !31, !32, !33, !34}
!62 = distinct !{!62, !63, !32, !33}
!63 = !{!"llvm.loop.unroll.disable"}
!64 = distinct !{!64, !31, !32, !33, !34}
!65 = distinct !{!65, !31, !66, !32, !33, !34}
!66 = !{!"llvm.loop.peeled.count", i32 1}
!67 = distinct !{!67, !31, !68, !34}
!68 = !{!"llvm.loop.isvectorized", i32 1}
!69 = !{!17, !17, i64 0}
!70 = !{!71}
!71 = distinct !{!71, !72, !"buchar_linalg_load_number: argument 0"}
!72 = distinct !{!72, !"buchar_linalg_load_number"}
!73 = !{!74}
!74 = distinct !{!74, !75, !"buchar_linalg_load_number: argument 0"}
!75 = distinct !{!75, !"buchar_linalg_load_number"}
!76 = !{!77}
!77 = distinct !{!77, !78, !"buchar_linalg_load_number: argument 0"}
!78 = distinct !{!78, !"buchar_linalg_load_number"}
!79 = !{!80}
!80 = distinct !{!80, !81, !"buchar_linalg_load_number: argument 0"}
!81 = distinct !{!81, !"buchar_linalg_load_number"}
!82 = !{!83}
!83 = distinct !{!83, !84, !"buchar_linalg_load_number: argument 0"}
!84 = distinct !{!84, !"buchar_linalg_load_number"}
!85 = !{!86}
!86 = distinct !{!86, !87, !"buchar_linalg_load_number: argument 0"}
!87 = distinct !{!87, !"buchar_linalg_load_number"}
!88 = !{!89}
!89 = distinct !{!89, !90, !"buchar_linalg_load_number: argument 0"}
!90 = distinct !{!90, !"buchar_linalg_load_number"}
!91 = !{!92}
!92 = distinct !{!92, !93, !"buchar_linalg_load_number: argument 0"}
!93 = distinct !{!93, !"buchar_linalg_load_number"}
!94 = !{!95, !96, i64 16}
!95 = !{!"BucleString", !46, i64 0, !46, i64 8, !96, i64 16}
!96 = !{!"p1 omnipotent char", !25, i64 0}
!97 = !{!95, !46, i64 8}
!98 = !{!95, !46, i64 0}
!99 = !{!100, !46, i64 0}
!100 = !{!"BucharVariant", !46, i64 0, !17, i64 8}
