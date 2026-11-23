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
@.str.125 = private unnamed_addr constant [34 x i8] c"runtime error: out of memory in '\00", align 1
@.str.3.128 = private unnamed_addr constant [15 x i8] c"' cannot hold \00", align 1
@.str.6.131 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat
@.bucle_arc_site = private unnamed_addr constant [18 x i8] c"ARC type registry\00", align 1
@pool_current_page = internal unnamed_addr global [17 x ptr] zeroinitializer, align 16
@.str.170 = private unnamed_addr constant [5 x i8] c"free\00", align 1
@pool_empty_count = internal unnamed_addr global i32 0, align 4
@pool_empty_pages = internal unnamed_addr global ptr null, align 8
@.str.1.171 = private unnamed_addr constant [8 x i8] c"realloc\00", align 1
@pool_partial_pages = internal unnamed_addr global [17 x ptr] zeroinitializer, align 16
@.str.2.172 = private unnamed_addr constant [17 x i8] c"runtime error: '\00", align 1
@.str.4.174 = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@str = private unnamed_addr constant [2 x i8] c")\00", align 1
@str.183 = private unnamed_addr constant [2 x i8] c"'\00", align 1
@str.184 = private unnamed_addr constant [10 x i8] c" elements\00", align 1
@str.185 = private unnamed_addr constant [52 x i8] c"' of a block the program allocator did not allocate\00", align 1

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
  %15 = load ptr, ptr %14, align 8, !tbaa !44
  %16 = getelementptr inbounds nuw i8, ptr %14, i64 24
  store <2 x double> splat (double 1.000000e+00), ptr %15, align 8
  %17 = load ptr, ptr %14, align 8, !tbaa !44
  %18 = load i64, ptr %16, align 8, !tbaa !46
  %19 = getelementptr inbounds i8, ptr %17, i64 %18
  store <2 x double> <double 2.000000e+00, double 0.000000e+00>, ptr %19, align 8
  store ptr %14, ptr @__bucle.src.4.left, align 8
  store i64 2, ptr %1, align 8
  %20 = call noundef nonnull align 8 dereferenceable(48) ptr @buchar_dynarray_new_shaped(i64 1, i64 16, ptr nonnull %1)
  %21 = load ptr, ptr %20, align 8, !tbaa !44
  %22 = getelementptr inbounds nuw i8, ptr %20, i64 24
  store <2 x double> <double 3.000000e+00, double 0.000000e+00>, ptr %21, align 8
  %23 = load ptr, ptr %20, align 8, !tbaa !44
  %24 = load i64, ptr %22, align 8, !tbaa !46
  %25 = getelementptr inbounds i8, ptr %23, i64 %24
  store <2 x double> <double 4.000000e+00, double -1.000000e+00>, ptr %25, align 8
  store ptr %20, ptr @__bucle.src.5.right, align 8
  %26 = load ptr, ptr @__bucle.src.4.left, align 8
  %27 = getelementptr inbounds nuw i8, ptr %26, i64 40
  %28 = load i64, ptr %27, align 8, !tbaa !46
  %29 = getelementptr inbounds nuw i8, ptr %20, i64 40
  %30 = load i64, ptr %29, align 8, !tbaa !46
  %.not = icmp eq i64 %30, %28
  br i1 %.not, label %linalg.extent.ok1, label %linalg.extent.err0

linalg.extent.err0:                               ; preds = %entry
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.62, ptr nonnull @.str.lit.63, i64 %28, i64 %30)
  unreachable

linalg.extent.ok1:                                ; preds = %entry
  %31 = load ptr, ptr %26, align 8, !tbaa !44
  %32 = load ptr, ptr %20, align 8, !tbaa !44
  %33 = icmp sgt i64 %28, 0
  br i1 %33, label %.preheader.i, label %buchar_linalg_dot_c128.exit

.preheader.i:                                     ; preds = %linalg.extent.ok1, %.preheader.i
  %34 = phi i64 [ %53, %.preheader.i ], [ 0, %linalg.extent.ok1 ]
  %35 = phi <2 x double> [ %52, %.preheader.i ], [ zeroinitializer, %linalg.extent.ok1 ]
  %36 = getelementptr inbounds nuw { double, double }, ptr %31, i64 %34
  %37 = getelementptr inbounds nuw i8, ptr %36, i64 8
  %38 = load double, ptr %36, align 8, !tbaa !48
  %39 = load double, ptr %37, align 8, !tbaa !48
  %40 = getelementptr inbounds nuw { double, double }, ptr %32, i64 %34
  %41 = load double, ptr %40, align 8, !tbaa !48
  %42 = getelementptr inbounds nuw i8, ptr %40, i64 8
  %43 = load double, ptr %42, align 8, !tbaa !48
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
  br i1 %54, label %buchar_linalg_dot_c128.exit, label %.preheader.i, !llvm.loop !50

buchar_linalg_dot_c128.exit:                      ; preds = %.preheader.i, %linalg.extent.ok1
  %55 = phi <2 x double> [ zeroinitializer, %linalg.extent.ok1 ], [ %52, %.preheader.i ]
  %.sroa.0615.0.vec.extract = extractelement <2 x double> %55, i64 0
  %.sroa.0615.8.vec.extract = extractelement <2 x double> %55, i64 1
  %56 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.sroa.0615.0.vec.extract) #26
  %57 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.sroa.0615.8.vec.extract) #26
  %putchar.i = tail call i32 @putchar(i32 105)
  %putchar.i205 = tail call i32 @putchar(i32 10)
  %58 = load ptr, ptr @__bucle.src.4.left, align 8
  %59 = load ptr, ptr @__bucle.src.5.right, align 8
  %60 = getelementptr inbounds nuw i8, ptr %58, i64 40
  %61 = load i64, ptr %60, align 8, !tbaa !46
  %62 = getelementptr inbounds nuw i8, ptr %59, i64 40
  %63 = load i64, ptr %62, align 8, !tbaa !46
  %.not150 = icmp eq i64 %63, %61
  br i1 %.not150, label %linalg.extent.ok3, label %linalg.extent.err2

linalg.extent.err2:                               ; preds = %buchar_linalg_dot_c128.exit
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.415, ptr nonnull @.str.lit.416, i64 %61, i64 %63)
  unreachable

linalg.extent.ok3:                                ; preds = %buchar_linalg_dot_c128.exit
  %64 = load ptr, ptr %58, align 8, !tbaa !44
  %65 = load ptr, ptr %59, align 8, !tbaa !44
  %66 = icmp sgt i64 %61, 0
  br i1 %66, label %.preheader.i207, label %buchar_linalg_dot_c128.exit209

.preheader.i207:                                  ; preds = %linalg.extent.ok3, %.preheader.i207
  %67 = phi i64 [ %86, %.preheader.i207 ], [ 0, %linalg.extent.ok3 ]
  %68 = phi <2 x double> [ %85, %.preheader.i207 ], [ zeroinitializer, %linalg.extent.ok3 ]
  %69 = getelementptr inbounds nuw { double, double }, ptr %64, i64 %67
  %70 = getelementptr inbounds nuw i8, ptr %69, i64 8
  %71 = load double, ptr %69, align 8, !tbaa !48
  %72 = load double, ptr %70, align 8, !tbaa !48
  %73 = getelementptr inbounds nuw { double, double }, ptr %65, i64 %67
  %74 = load double, ptr %73, align 8, !tbaa !48
  %75 = getelementptr inbounds nuw i8, ptr %73, i64 8
  %76 = load double, ptr %75, align 8, !tbaa !48
  %77 = fmul double %71, %74
  %78 = fmul double %72, %76
  %79 = fmul double %71, %76
  %80 = fmul double %72, %74
  %81 = fsub double %79, %80
  %82 = fadd double %77, %78
  %83 = insertelement <2 x double> poison, double %82, i64 0
  %84 = insertelement <2 x double> %83, double %81, i64 1
  %85 = fadd <2 x double> %68, %84
  %86 = add nuw nsw i64 %67, 1
  %87 = icmp eq i64 %86, %61
  br i1 %87, label %buchar_linalg_dot_c128.exit209, label %.preheader.i207, !llvm.loop !50

buchar_linalg_dot_c128.exit209:                   ; preds = %.preheader.i207, %linalg.extent.ok3
  %88 = phi <2 x double> [ zeroinitializer, %linalg.extent.ok3 ], [ %85, %.preheader.i207 ]
  %.sroa.0614.0.vec.extract = extractelement <2 x double> %88, i64 0
  %.sroa.0614.8.vec.extract = extractelement <2 x double> %88, i64 1
  %89 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.sroa.0614.0.vec.extract) #26
  %90 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.sroa.0614.8.vec.extract) #26
  %putchar.i210 = tail call i32 @putchar(i32 105)
  %putchar.i211 = tail call i32 @putchar(i32 10)
  %91 = load ptr, ptr @__bucle.src.4.left, align 8
  %92 = getelementptr inbounds nuw i8, ptr %91, i64 40
  %93 = load i64, ptr %92, align 8, !tbaa !46
  %94 = load ptr, ptr %91, align 8, !tbaa !44
  %95 = icmp sgt i64 %93, 0
  br i1 %95, label %.preheader.i213, label %buchar_linalg_dot_c128.exit215

.preheader.i213:                                  ; preds = %buchar_linalg_dot_c128.exit209, %.preheader.i213
  %96 = phi i64 [ %110, %.preheader.i213 ], [ 0, %buchar_linalg_dot_c128.exit209 ]
  %97 = phi <2 x double> [ %109, %.preheader.i213 ], [ zeroinitializer, %buchar_linalg_dot_c128.exit209 ]
  %98 = getelementptr inbounds nuw { double, double }, ptr %94, i64 %96
  %99 = getelementptr inbounds nuw i8, ptr %98, i64 8
  %100 = load double, ptr %98, align 8, !tbaa !48
  %101 = load double, ptr %99, align 8, !tbaa !48
  %102 = fmul double %100, %100
  %103 = fmul double %101, %101
  %104 = fmul double %100, %101
  %105 = fsub double %104, %104
  %106 = fadd double %102, %103
  %107 = insertelement <2 x double> poison, double %106, i64 0
  %108 = insertelement <2 x double> %107, double %105, i64 1
  %109 = fadd <2 x double> %97, %108
  %110 = add nuw nsw i64 %96, 1
  %111 = icmp eq i64 %110, %93
  br i1 %111, label %buchar_linalg_dot_c128.exit215, label %.preheader.i213, !llvm.loop !50

buchar_linalg_dot_c128.exit215:                   ; preds = %.preheader.i213, %buchar_linalg_dot_c128.exit209
  %112 = phi <2 x double> [ zeroinitializer, %buchar_linalg_dot_c128.exit209 ], [ %109, %.preheader.i213 ]
  %.sroa.0.0.vec.extract = extractelement <2 x double> %112, i64 0
  %.sroa.0.8.vec.extract = extractelement <2 x double> %112, i64 1
  %113 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.sroa.0.0.vec.extract) #26
  %114 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.sroa.0.8.vec.extract) #26
  %putchar.i216 = tail call i32 @putchar(i32 105)
  %putchar.i217 = tail call i32 @putchar(i32 10)
  %115 = load ptr, ptr @__bucle.src.4.left, align 8
  %116 = getelementptr inbounds nuw i8, ptr %115, i64 40
  %117 = load i64, ptr %116, align 8, !tbaa !46
  %118 = load ptr, ptr %115, align 8, !tbaa !44
  %119 = icmp sgt i64 %117, 0
  br i1 %119, label %.preheader.i218, label %buchar_linalg_norm_c128.exit

.preheader.i218:                                  ; preds = %buchar_linalg_dot_c128.exit215
  %120 = load double, ptr %118, align 8, !tbaa !48
  %121 = tail call double @llvm.fabs.f64(double %120)
  %122 = fcmp uno double %120, 0.000000e+00
  br i1 %122, label %buchar_linalg_norm_c128.exit, label %.lr.ph.i

.lr.ph.i:                                         ; preds = %.preheader.i218, %.backedge.i
  %123 = phi double [ %176, %.backedge.i ], [ %121, %.preheader.i218 ]
  %.pn.i = phi ptr [ %174, %.backedge.i ], [ %118, %.preheader.i218 ]
  %124 = phi double [ %175, %.backedge.i ], [ %120, %.preheader.i218 ]
  %125 = phi double [ %.be13.i, %.backedge.i ], [ 0.000000e+00, %.preheader.i218 ]
  %126 = phi i32 [ %.be12.i, %.backedge.i ], [ 0, %.preheader.i218 ]
  %127 = phi i32 [ %.be11.i, %.backedge.i ], [ 0, %.preheader.i218 ]
  %128 = phi i64 [ %.be10.i, %.backedge.i ], [ 0, %.preheader.i218 ]
  %129 = phi double [ %.be9.i, %.backedge.i ], [ 1.000000e+00, %.preheader.i218 ]
  %130 = phi double [ %.be.i, %.backedge.i ], [ 0.000000e+00, %.preheader.i218 ]
  %.in.i = getelementptr inbounds nuw i8, ptr %.pn.i, i64 8
  %131 = load double, ptr %.in.i, align 8, !tbaa !48
  %132 = fcmp une double %123, 0x7FF0000000000000
  br i1 %132, label %133, label %146

133:                                              ; preds = %.lr.ph.i
  %134 = fcmp oeq double %124, 0.000000e+00
  br i1 %134, label %146, label %135

135:                                              ; preds = %133
  %136 = fcmp olt double %130, %123
  br i1 %136, label %137, label %142

137:                                              ; preds = %135
  %138 = fdiv double %130, %123
  %139 = fmul double %129, %138
  %140 = fmul double %138, %139
  %141 = fadd double %140, 1.000000e+00
  br label %146

142:                                              ; preds = %135
  %143 = fdiv double %123, %130
  %144 = fmul double %143, %143
  %145 = fadd double %129, %144
  br label %146

146:                                              ; preds = %142, %137, %133, %.lr.ph.i
  %147 = phi double [ %125, %137 ], [ %125, %142 ], [ 0x7FF0000000000000, %.lr.ph.i ], [ %125, %133 ]
  %148 = phi i32 [ 1, %137 ], [ 1, %142 ], [ %126, %.lr.ph.i ], [ %126, %133 ]
  %149 = phi i32 [ %127, %137 ], [ %127, %142 ], [ 1, %.lr.ph.i ], [ %127, %133 ]
  %150 = phi double [ %141, %137 ], [ %145, %142 ], [ %129, %.lr.ph.i ], [ %129, %133 ]
  %151 = phi double [ %123, %137 ], [ %130, %142 ], [ %130, %.lr.ph.i ], [ %130, %133 ]
  %152 = tail call double @llvm.fabs.f64(double %131)
  %153 = fcmp ord double %131, 0.000000e+00
  br i1 %153, label %154, label %buchar_linalg_norm_c128.exit

154:                                              ; preds = %146
  %155 = fcmp une double %152, 0x7FF0000000000000
  br i1 %155, label %156, label %.thread.i

156:                                              ; preds = %154
  %157 = fcmp oeq double %131, 0.000000e+00
  br i1 %157, label %169, label %158

158:                                              ; preds = %156
  %159 = fcmp olt double %151, %152
  br i1 %159, label %164, label %160

160:                                              ; preds = %158
  %161 = fdiv double %152, %151
  %162 = fmul double %161, %161
  %163 = fadd double %150, %162
  br label %169

164:                                              ; preds = %158
  %165 = fdiv double %151, %152
  %166 = fmul double %150, %165
  %167 = fmul double %165, %166
  %168 = fadd double %167, 1.000000e+00
  br label %169

169:                                              ; preds = %164, %160, %156
  %170 = phi i32 [ 1, %164 ], [ 1, %160 ], [ %148, %156 ]
  %171 = phi double [ %168, %164 ], [ %163, %160 ], [ %150, %156 ]
  %172 = phi double [ %152, %164 ], [ %151, %160 ], [ %151, %156 ]
  %173 = add nuw nsw i64 %128, 1
  %.not36.not.i.not.not.not.not = icmp eq i64 %173, %117
  br i1 %.not36.not.i.not.not.not.not, label %179, label %.backedge.i

.backedge.i:                                      ; preds = %.thread.i, %169
  %.be.i = phi double [ %172, %169 ], [ %151, %.thread.i ]
  %.be9.i = phi double [ %171, %169 ], [ %150, %.thread.i ]
  %.be10.i = phi i64 [ %173, %169 ], [ %178, %.thread.i ]
  %.be11.i = phi i32 [ %149, %169 ], [ 1, %.thread.i ]
  %.be12.i = phi i32 [ %170, %169 ], [ %148, %.thread.i ]
  %.be13.i = phi double [ %147, %169 ], [ 0x7FF0000000000000, %.thread.i ]
  %174 = getelementptr inbounds { double, double }, ptr %118, i64 %.be10.i
  %175 = load double, ptr %174, align 8, !tbaa !48
  %176 = tail call double @llvm.fabs.f64(double %175)
  %177 = fcmp uno double %175, 0.000000e+00
  br i1 %177, label %buchar_linalg_norm_c128.exit, label %.lr.ph.i, !llvm.loop !55

.thread.i:                                        ; preds = %154
  %178 = add nuw nsw i64 %128, 1
  %.not.not.i.not.not.not.not = icmp eq i64 %178, %117
  br i1 %.not.not.i.not.not.not.not, label %buchar_linalg_norm_c128.exit, label %.backedge.i

179:                                              ; preds = %169
  %180 = icmp eq i32 %149, 0
  br i1 %180, label %181, label %buchar_linalg_norm_c128.exit

181:                                              ; preds = %179
  %182 = tail call double @llvm.sqrt.f64(double %171)
  %183 = fmul double %172, %182
  %184 = icmp eq i32 %170, 0
  %185 = select i1 %184, double 0.000000e+00, double %183
  br label %buchar_linalg_norm_c128.exit

buchar_linalg_norm_c128.exit:                     ; preds = %146, %.backedge.i, %.thread.i, %buchar_linalg_dot_c128.exit215, %.preheader.i218, %179, %181
  %186 = phi double [ 0.000000e+00, %buchar_linalg_dot_c128.exit215 ], [ %147, %179 ], [ %185, %181 ], [ %121, %.preheader.i218 ], [ %176, %.backedge.i ], [ %152, %146 ], [ 0x7FF0000000000000, %.thread.i ]
  %187 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %186) #26
  %putchar.i219 = tail call i32 @putchar(i32 10)
  %188 = load ptr, ptr @__bucle.src.4.left, align 8
  %189 = load ptr, ptr @__bucle.src.5.right, align 8
  %190 = getelementptr inbounds nuw i8, ptr %188, i64 40
  %191 = load i64, ptr %190, align 8, !tbaa !46
  %192 = getelementptr inbounds nuw i8, ptr %189, i64 40
  %193 = load i64, ptr %192, align 8, !tbaa !46
  store i64 %191, ptr %2, align 8
  %194 = getelementptr inbounds nuw i8, ptr %2, i64 8
  store i64 %193, ptr %194, align 8
  %195 = call noundef nonnull align 8 dereferenceable(56) ptr @buchar_dynarray_new_shaped(i64 2, i64 16, ptr nonnull %2)
  %196 = load ptr, ptr %195, align 8, !tbaa !44
  %197 = load ptr, ptr %188, align 8, !tbaa !44
  %198 = load ptr, ptr %189, align 8, !tbaa !44
  %199 = icmp sgt i64 %191, 0
  br i1 %199, label %200, label %buchar_linalg_outer_c128.exit

200:                                              ; preds = %buchar_linalg_norm_c128.exit
  %201 = icmp sgt i64 %193, 0
  br label %202

202:                                              ; preds = %.loopexit.i, %200
  %203 = phi i64 [ 0, %200 ], [ %208, %.loopexit.i ]
  br i1 %201, label %204, label %.loopexit.i

204:                                              ; preds = %202
  %205 = mul i64 %203, %193
  %206 = getelementptr { double, double }, ptr %196, i64 %205
  %207 = getelementptr inbounds nuw { double, double }, ptr %197, i64 %203
  br label %210

.loopexit.i:                                      ; preds = %210, %202
  %208 = add nuw nsw i64 %203, 1
  %209 = icmp eq i64 %208, %191
  br i1 %209, label %buchar_linalg_outer_c128.exit, label %202, !llvm.loop !56

210:                                              ; preds = %210, %204
  %211 = phi i64 [ 0, %204 ], [ %228, %210 ]
  %212 = getelementptr { double, double }, ptr %206, i64 %211
  %213 = getelementptr inbounds nuw { double, double }, ptr %198, i64 %211
  %214 = load double, ptr %213, align 8, !tbaa !48
  %215 = getelementptr inbounds nuw i8, ptr %213, i64 8
  %216 = load double, ptr %215, align 8, !tbaa !48
  %217 = load <2 x double>, ptr %207, align 8, !tbaa !48
  %218 = insertelement <2 x double> poison, double %216, i64 0
  %219 = shufflevector <2 x double> %217, <2 x double> poison, <2 x i32> <i32 1, i32 0>
  %220 = shufflevector <2 x double> %218, <2 x double> poison, <2 x i32> zeroinitializer
  %221 = fmul <2 x double> %219, %220
  %222 = insertelement <2 x double> poison, double %214, i64 0
  %223 = shufflevector <2 x double> %222, <2 x double> poison, <2 x i32> zeroinitializer
  %224 = fmul <2 x double> %217, %223
  %225 = fsub <2 x double> %224, %221
  %226 = fadd <2 x double> %224, %221
  %227 = shufflevector <2 x double> %225, <2 x double> %226, <2 x i32> <i32 0, i32 3>
  store <2 x double> %227, ptr %212, align 8, !tbaa !48
  %228 = add nuw nsw i64 %211, 1
  %229 = icmp eq i64 %228, %193
  br i1 %229, label %.loopexit.i, label %210, !llvm.loop !57

buchar_linalg_outer_c128.exit:                    ; preds = %.loopexit.i, %buchar_linalg_norm_c128.exit
  store ptr %195, ptr @__bucle.src.11.outer_value, align 8
  %230 = getelementptr inbounds nuw i8, ptr %195, i64 40
  %231 = load i64, ptr %230, align 8, !tbaa !46
  %232 = icmp sgt i64 %231, 0
  br i1 %232, label %235, label %233

233:                                              ; preds = %235, %buchar_linalg_outer_c128.exit
  %234 = phi i64 [ %231, %buchar_linalg_outer_c128.exit ], [ %237, %235 ]
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 0, i64 noundef %234)
  unreachable

235:                                              ; preds = %buchar_linalg_outer_c128.exit
  %236 = getelementptr inbounds nuw i8, ptr %195, i64 48
  %237 = load i64, ptr %236, align 8, !tbaa !46
  %238 = icmp sgt i64 %237, 0
  br i1 %238, label %buchar_dynarray_addr2.exit, label %233

buchar_dynarray_addr2.exit:                       ; preds = %235
  %.unpack = load double, ptr %196, align 8
  %.elt151 = getelementptr inbounds nuw i8, ptr %196, i64 8
  %.unpack152 = load double, ptr %.elt151, align 8
  %239 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack) #26
  %240 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack152) #26
  %putchar.i221 = tail call i32 @putchar(i32 105)
  %putchar.i222 = tail call i32 @putchar(i32 10)
  %241 = load ptr, ptr @__bucle.src.11.outer_value, align 8, !tbaa !44, !nonnull !58, !dereferenceable !59, !align !60, !noundef !58
  %242 = getelementptr inbounds nuw i8, ptr %241, i64 40
  %243 = load i64, ptr %242, align 8, !tbaa !46
  %244 = icmp sgt i64 %243, 0
  br i1 %244, label %248, label %245

245:                                              ; preds = %248, %buchar_dynarray_addr2.exit
  %246 = phi i64 [ %243, %buchar_dynarray_addr2.exit ], [ %250, %248 ]
  %247 = phi i64 [ 0, %buchar_dynarray_addr2.exit ], [ 1, %248 ]
  tail call fastcc void @buchar_dynarray_oob(i64 noundef %247, i64 noundef %246)
  unreachable

248:                                              ; preds = %buchar_dynarray_addr2.exit
  %249 = getelementptr inbounds nuw i8, ptr %241, i64 48
  %250 = load i64, ptr %249, align 8, !tbaa !46
  %251 = icmp sgt i64 %250, 1
  br i1 %251, label %buchar_dynarray_addr2.exit223, label %245

buchar_dynarray_addr2.exit223:                    ; preds = %248
  %252 = load ptr, ptr %241, align 8, !tbaa !44
  %253 = getelementptr inbounds nuw i8, ptr %241, i64 24
  %254 = load i64, ptr %253, align 8, !tbaa !46
  %255 = getelementptr inbounds i8, ptr %252, i64 %254
  %.unpack153 = load double, ptr %255, align 8
  %.elt154 = getelementptr inbounds nuw i8, ptr %255, i64 8
  %.unpack155 = load double, ptr %.elt154, align 8
  %256 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack153) #26
  %257 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack155) #26
  %putchar.i224 = tail call i32 @putchar(i32 105)
  %putchar.i225 = tail call i32 @putchar(i32 10)
  store i64 2, ptr %3, align 8
  %258 = getelementptr inbounds nuw i8, ptr %3, i64 8
  store i64 2, ptr %258, align 8
  %259 = call noundef nonnull align 8 dereferenceable(56) ptr @buchar_dynarray_new_shaped(i64 2, i64 16, ptr nonnull %3)
  %260 = load ptr, ptr %259, align 8, !tbaa !44
  %261 = getelementptr inbounds nuw i8, ptr %259, i64 24
  store <2 x double> <double 1.000000e+00, double 2.000000e+00>, ptr %260, align 8
  %262 = load ptr, ptr %259, align 8, !tbaa !44
  %263 = load i64, ptr %261, align 8, !tbaa !46
  %264 = getelementptr inbounds i8, ptr %262, i64 %263
  store <2 x double> <double 3.000000e+00, double 0.000000e+00>, ptr %264, align 8
  %265 = load ptr, ptr %259, align 8, !tbaa !44
  %266 = load i64, ptr %261, align 8, !tbaa !46
  %267 = shl i64 %266, 1
  %268 = getelementptr inbounds i8, ptr %265, i64 %267
  store <2 x double> <double 4.000000e+00, double 0.000000e+00>, ptr %268, align 8
  %269 = load ptr, ptr %259, align 8, !tbaa !44
  %270 = load i64, ptr %261, align 8, !tbaa !46
  %271 = mul i64 %270, 3
  %272 = getelementptr inbounds i8, ptr %269, i64 %271
  store <2 x double> <double 5.000000e+00, double -6.000000e+00>, ptr %272, align 8
  store ptr %259, ptr @__bucle.src.12.matrix_value, align 8
  %273 = getelementptr inbounds nuw i8, ptr %259, i64 40
  %274 = load i64, ptr %273, align 8, !tbaa !46
  %275 = getelementptr inbounds nuw i8, ptr %259, i64 48
  %276 = load i64, ptr %275, align 8, !tbaa !46
  store i64 %276, ptr %4, align 8
  %277 = getelementptr inbounds nuw i8, ptr %4, i64 8
  store i64 %274, ptr %277, align 8
  %278 = call noundef nonnull align 8 dereferenceable(56) ptr @buchar_dynarray_new_shaped(i64 2, i64 16, ptr nonnull %4)
  %279 = load ptr, ptr %278, align 8, !tbaa !44
  %280 = load ptr, ptr %259, align 8, !tbaa !44
  %281 = icmp sgt i64 %276, 0
  br i1 %281, label %282, label %buchar_linalg_transpose_c128.exit

282:                                              ; preds = %buchar_dynarray_addr2.exit223
  %283 = icmp sgt i64 %274, 0
  %284 = and i64 %274, 1
  %285 = icmp eq i64 %274, 1
  %286 = and i64 %274, 9223372036854775806
  %287 = icmp eq i64 %284, 0
  %288 = icmp ne i64 %284, 0
  %289 = mul i64 %286, %276
  br label %290

290:                                              ; preds = %300, %282
  %291 = phi i64 [ 0, %282 ], [ %301, %300 ]
  %292 = getelementptr { double, double }, ptr %280, i64 %291
  br i1 %283, label %293, label %300

293:                                              ; preds = %290
  %294 = mul i64 %291, %274
  %295 = getelementptr { double, double }, ptr %279, i64 %294
  br i1 %285, label %297, label %.preheader.i229

296:                                              ; preds = %.preheader.i229
  br i1 %287, label %300, label %297

297:                                              ; preds = %296, %293
  tail call void @llvm.assume(i1 %288)
  %298 = getelementptr { double, double }, ptr %295, i64 %286
  %299 = getelementptr { double, double }, ptr %292, i64 %289
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %298, ptr noundef nonnull readonly align 8 dereferenceable(16) %299, i64 16, i1 false), !tbaa.struct !61
  br label %300

300:                                              ; preds = %297, %296, %290
  %301 = add nuw nsw i64 %291, 1
  %302 = icmp eq i64 %301, %276
  br i1 %302, label %buchar_linalg_transpose_c128.exit, label %290, !llvm.loop !62

.preheader.i229:                                  ; preds = %293, %.preheader.i229
  %303 = phi i64 [ %311, %.preheader.i229 ], [ 0, %293 ]
  %304 = getelementptr { double, double }, ptr %295, i64 %303
  %305 = mul i64 %303, %276
  %306 = getelementptr { double, double }, ptr %292, i64 %305
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %304, ptr noundef nonnull readonly align 8 dereferenceable(16) %306, i64 16, i1 false), !tbaa.struct !61
  %307 = or disjoint i64 %303, 1
  %308 = getelementptr { double, double }, ptr %295, i64 %307
  %309 = mul i64 %307, %276
  %310 = getelementptr { double, double }, ptr %292, i64 %309
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %308, ptr noundef nonnull readonly align 8 dereferenceable(16) %310, i64 16, i1 false), !tbaa.struct !61
  %311 = add nuw i64 %303, 2
  %312 = icmp eq i64 %311, %286
  br i1 %312, label %296, label %.preheader.i229, !llvm.loop !63

buchar_linalg_transpose_c128.exit:                ; preds = %300, %buchar_dynarray_addr2.exit223
  store ptr %278, ptr @__bucle.src.10.transposed, align 8
  %313 = load ptr, ptr @__bucle.src.12.matrix_value, align 8
  %314 = getelementptr inbounds nuw i8, ptr %313, i64 40
  %315 = load i64, ptr %314, align 8, !tbaa !46
  %316 = getelementptr inbounds nuw i8, ptr %313, i64 48
  %317 = load i64, ptr %316, align 8, !tbaa !46
  store i64 %317, ptr %5, align 8
  %318 = getelementptr inbounds nuw i8, ptr %5, i64 8
  store i64 %315, ptr %318, align 8
  %319 = call noundef nonnull align 8 dereferenceable(56) ptr @buchar_dynarray_new_shaped(i64 2, i64 16, ptr nonnull %5)
  %320 = load ptr, ptr %319, align 8, !tbaa !44
  %321 = load ptr, ptr %313, align 8, !tbaa !44
  %322 = icmp sgt i64 %317, 0
  br i1 %322, label %323, label %buchar_linalg_transpose_c128.exit234

323:                                              ; preds = %buchar_linalg_transpose_c128.exit
  %324 = icmp sgt i64 %315, 0
  %325 = and i64 %315, 1
  %326 = icmp eq i64 %315, 1
  %327 = and i64 %315, 9223372036854775806
  %328 = icmp eq i64 %325, 0
  %329 = icmp ne i64 %325, 0
  %330 = mul i64 %327, %317
  br label %331

331:                                              ; preds = %346, %323
  %332 = phi i64 [ 0, %323 ], [ %347, %346 ]
  %333 = getelementptr { double, double }, ptr %321, i64 %332
  br i1 %324, label %334, label %346

334:                                              ; preds = %331
  %335 = mul i64 %332, %315
  %336 = getelementptr { double, double }, ptr %320, i64 %335
  br i1 %326, label %338, label %.preheader.i233

337:                                              ; preds = %.preheader.i233
  br i1 %328, label %346, label %338

338:                                              ; preds = %337, %334
  tail call void @llvm.assume(i1 %329)
  %339 = getelementptr { double, double }, ptr %336, i64 %327
  %340 = getelementptr { double, double }, ptr %333, i64 %330
  %341 = load double, ptr %340, align 8, !tbaa !48
  %342 = getelementptr inbounds nuw i8, ptr %340, i64 8
  %343 = load double, ptr %342, align 8, !tbaa !48
  %344 = fneg double %343
  store double %341, ptr %339, align 8, !tbaa !48
  %345 = getelementptr inbounds nuw i8, ptr %339, i64 8
  store double %344, ptr %345, align 8, !tbaa !48
  br label %346

346:                                              ; preds = %338, %337, %331
  %347 = add nuw nsw i64 %332, 1
  %348 = icmp eq i64 %347, %317
  br i1 %348, label %buchar_linalg_transpose_c128.exit234, label %331, !llvm.loop !62

.preheader.i233:                                  ; preds = %334, %.preheader.i233
  %349 = phi i64 [ %367, %.preheader.i233 ], [ 0, %334 ]
  %350 = getelementptr { double, double }, ptr %336, i64 %349
  %351 = mul i64 %349, %317
  %352 = getelementptr { double, double }, ptr %333, i64 %351
  %353 = load double, ptr %352, align 8, !tbaa !48
  %354 = getelementptr inbounds nuw i8, ptr %352, i64 8
  %355 = load double, ptr %354, align 8, !tbaa !48
  %356 = fneg double %355
  store double %353, ptr %350, align 8, !tbaa !48
  %357 = getelementptr inbounds nuw i8, ptr %350, i64 8
  store double %356, ptr %357, align 8, !tbaa !48
  %358 = or disjoint i64 %349, 1
  %359 = getelementptr { double, double }, ptr %336, i64 %358
  %360 = mul i64 %358, %317
  %361 = getelementptr { double, double }, ptr %333, i64 %360
  %362 = load double, ptr %361, align 8, !tbaa !48
  %363 = getelementptr inbounds nuw i8, ptr %361, i64 8
  %364 = load double, ptr %363, align 8, !tbaa !48
  %365 = fneg double %364
  store double %362, ptr %359, align 8, !tbaa !48
  %366 = getelementptr inbounds nuw i8, ptr %359, i64 8
  store double %365, ptr %366, align 8, !tbaa !48
  %367 = add nuw i64 %349, 2
  %368 = icmp eq i64 %367, %327
  br i1 %368, label %337, label %.preheader.i233, !llvm.loop !63

buchar_linalg_transpose_c128.exit234:             ; preds = %346, %buchar_linalg_transpose_c128.exit
  store ptr %319, ptr @__bucle.src.9.adjointed, align 8
  %369 = load ptr, ptr @__bucle.src.10.transposed, align 8, !tbaa !44, !nonnull !58, !dereferenceable !59, !align !60, !noundef !58
  %370 = getelementptr inbounds nuw i8, ptr %369, i64 40
  %371 = load i64, ptr %370, align 8, !tbaa !46
  %372 = icmp sgt i64 %371, 0
  br i1 %372, label %375, label %373

373:                                              ; preds = %375, %buchar_linalg_transpose_c128.exit234
  %374 = phi i64 [ %371, %buchar_linalg_transpose_c128.exit234 ], [ %377, %375 ]
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 0, i64 noundef %374)
  unreachable

375:                                              ; preds = %buchar_linalg_transpose_c128.exit234
  %376 = getelementptr inbounds nuw i8, ptr %369, i64 48
  %377 = load i64, ptr %376, align 8, !tbaa !46
  %378 = icmp sgt i64 %377, 0
  br i1 %378, label %buchar_dynarray_addr2.exit235, label %373

buchar_dynarray_addr2.exit235:                    ; preds = %375
  %379 = load ptr, ptr %369, align 8, !tbaa !44
  %.unpack160 = load double, ptr %379, align 8
  %.elt161 = getelementptr inbounds nuw i8, ptr %379, i64 8
  %.unpack162 = load double, ptr %.elt161, align 8
  %380 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack160) #26
  %381 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack162) #26
  %putchar.i236 = tail call i32 @putchar(i32 105)
  %putchar.i237 = tail call i32 @putchar(i32 10)
  %382 = load ptr, ptr @__bucle.src.10.transposed, align 8, !tbaa !44, !nonnull !58, !dereferenceable !59, !align !60, !noundef !58
  %383 = getelementptr inbounds nuw i8, ptr %382, i64 40
  %384 = load i64, ptr %383, align 8, !tbaa !46
  %385 = icmp sgt i64 %384, 0
  br i1 %385, label %389, label %386

386:                                              ; preds = %389, %buchar_dynarray_addr2.exit235
  %387 = phi i64 [ %384, %buchar_dynarray_addr2.exit235 ], [ %391, %389 ]
  %388 = phi i64 [ 0, %buchar_dynarray_addr2.exit235 ], [ 1, %389 ]
  tail call fastcc void @buchar_dynarray_oob(i64 noundef %388, i64 noundef %387)
  unreachable

389:                                              ; preds = %buchar_dynarray_addr2.exit235
  %390 = getelementptr inbounds nuw i8, ptr %382, i64 48
  %391 = load i64, ptr %390, align 8, !tbaa !46
  %392 = icmp sgt i64 %391, 1
  br i1 %392, label %buchar_dynarray_addr2.exit238, label %386

buchar_dynarray_addr2.exit238:                    ; preds = %389
  %393 = load ptr, ptr %382, align 8, !tbaa !44
  %394 = getelementptr inbounds nuw i8, ptr %382, i64 24
  %395 = load i64, ptr %394, align 8, !tbaa !46
  %396 = getelementptr inbounds i8, ptr %393, i64 %395
  %.unpack163 = load double, ptr %396, align 8
  %.elt164 = getelementptr inbounds nuw i8, ptr %396, i64 8
  %.unpack165 = load double, ptr %.elt164, align 8
  %397 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack163) #26
  %398 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack165) #26
  %putchar.i239 = tail call i32 @putchar(i32 105)
  %putchar.i240 = tail call i32 @putchar(i32 10)
  %399 = load ptr, ptr @__bucle.src.9.adjointed, align 8, !tbaa !44, !nonnull !58, !dereferenceable !59, !align !60, !noundef !58
  %400 = getelementptr inbounds nuw i8, ptr %399, i64 40
  %401 = load i64, ptr %400, align 8, !tbaa !46
  %402 = icmp sgt i64 %401, 0
  br i1 %402, label %405, label %403

403:                                              ; preds = %405, %buchar_dynarray_addr2.exit238
  %404 = phi i64 [ %401, %buchar_dynarray_addr2.exit238 ], [ %407, %405 ]
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 0, i64 noundef %404)
  unreachable

405:                                              ; preds = %buchar_dynarray_addr2.exit238
  %406 = getelementptr inbounds nuw i8, ptr %399, i64 48
  %407 = load i64, ptr %406, align 8, !tbaa !46
  %408 = icmp sgt i64 %407, 0
  br i1 %408, label %buchar_dynarray_addr2.exit241, label %403

buchar_dynarray_addr2.exit241:                    ; preds = %405
  %409 = load ptr, ptr %399, align 8, !tbaa !44
  %.unpack166 = load double, ptr %409, align 8
  %.elt167 = getelementptr inbounds nuw i8, ptr %409, i64 8
  %.unpack168 = load double, ptr %.elt167, align 8
  %410 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack166) #26
  %411 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack168) #26
  %putchar.i242 = tail call i32 @putchar(i32 105)
  %putchar.i243 = tail call i32 @putchar(i32 10)
  %412 = load ptr, ptr @__bucle.src.9.adjointed, align 8, !tbaa !44, !nonnull !58, !dereferenceable !59, !align !60, !noundef !58
  %413 = getelementptr inbounds nuw i8, ptr %412, i64 40
  %414 = load i64, ptr %413, align 8, !tbaa !46
  %415 = icmp sgt i64 %414, 0
  br i1 %415, label %419, label %416

416:                                              ; preds = %419, %buchar_dynarray_addr2.exit241
  %417 = phi i64 [ %414, %buchar_dynarray_addr2.exit241 ], [ %421, %419 ]
  %418 = phi i64 [ 0, %buchar_dynarray_addr2.exit241 ], [ 1, %419 ]
  tail call fastcc void @buchar_dynarray_oob(i64 noundef %418, i64 noundef %417)
  unreachable

419:                                              ; preds = %buchar_dynarray_addr2.exit241
  %420 = getelementptr inbounds nuw i8, ptr %412, i64 48
  %421 = load i64, ptr %420, align 8, !tbaa !46
  %422 = icmp sgt i64 %421, 1
  br i1 %422, label %buchar_dynarray_addr2.exit244, label %416

buchar_dynarray_addr2.exit244:                    ; preds = %419
  %423 = load ptr, ptr %412, align 8, !tbaa !44
  %424 = getelementptr inbounds nuw i8, ptr %412, i64 24
  %425 = load i64, ptr %424, align 8, !tbaa !46
  %426 = getelementptr inbounds i8, ptr %423, i64 %425
  %.unpack169 = load double, ptr %426, align 8
  %.elt170 = getelementptr inbounds nuw i8, ptr %426, i64 8
  %.unpack171 = load double, ptr %.elt170, align 8
  %427 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack169) #26
  %428 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack171) #26
  %putchar.i245 = tail call i32 @putchar(i32 105)
  %putchar.i246 = tail call i32 @putchar(i32 10)
  store i64 2, ptr %6, align 8
  %429 = getelementptr inbounds nuw i8, ptr %6, i64 8
  store i64 2, ptr %429, align 8
  %430 = call noundef nonnull align 8 dereferenceable(56) ptr @buchar_dynarray_new_shaped(i64 2, i64 8, ptr nonnull %6)
  %431 = load ptr, ptr %430, align 8, !tbaa !44
  %432 = getelementptr inbounds nuw i8, ptr %430, i64 24
  store i64 1, ptr %431, align 4
  %433 = load ptr, ptr %430, align 8, !tbaa !44
  %434 = load i64, ptr %432, align 8, !tbaa !46
  %435 = getelementptr inbounds i8, ptr %433, i64 %434
  store i64 2, ptr %435, align 4
  %436 = load ptr, ptr %430, align 8, !tbaa !44
  %437 = load i64, ptr %432, align 8, !tbaa !46
  %438 = shl i64 %437, 1
  %439 = getelementptr inbounds i8, ptr %436, i64 %438
  store i64 3, ptr %439, align 4
  %440 = load ptr, ptr %430, align 8, !tbaa !44
  %441 = load i64, ptr %432, align 8, !tbaa !46
  %442 = mul i64 %441, 3
  %443 = getelementptr inbounds i8, ptr %440, i64 %442
  store i64 4, ptr %443, align 4
  store ptr %430, ptr @__bucle.src.8.integers, align 8
  %444 = load ptr, ptr @__bucle.src.4.left, align 8
  %445 = getelementptr inbounds nuw i8, ptr %430, i64 48
  %446 = load i64, ptr %445, align 8, !tbaa !46
  %447 = getelementptr inbounds nuw i8, ptr %444, i64 40
  %448 = load i64, ptr %447, align 8, !tbaa !46
  %.not172 = icmp eq i64 %448, %446
  br i1 %.not172, label %linalg.extent.ok7, label %linalg.extent.err6

linalg.extent.err6:                               ; preds = %buchar_dynarray_addr2.exit244
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.415, ptr nonnull @.str.lit.416, i64 %446, i64 %448)
  unreachable

linalg.extent.ok7:                                ; preds = %buchar_dynarray_addr2.exit244
  %449 = getelementptr inbounds nuw i8, ptr %430, i64 40
  %450 = load i64, ptr %449, align 8, !tbaa !46
  store i64 %450, ptr %7, align 8
  %451 = call noundef nonnull align 8 dereferenceable(48) ptr @buchar_dynarray_new_shaped(i64 1, i64 16, ptr nonnull %7)
  %452 = load ptr, ptr %451, align 8, !tbaa !44
  %453 = load ptr, ptr %430, align 8, !tbaa !44
  %454 = load ptr, ptr %444, align 8, !tbaa !44
  %455 = icmp sgt i64 %450, 0
  br i1 %455, label %456, label %buchar_linalg_matvec_c128.exit

456:                                              ; preds = %linalg.extent.ok7
  %457 = icmp sgt i64 %446, 0
  br label %458

458:                                              ; preds = %.loopexit.i247, %456
  %459 = phi i64 [ 0, %456 ], [ %464, %.loopexit.i247 ]
  br i1 %457, label %460, label %.loopexit.i247

460:                                              ; preds = %458
  %461 = mul i64 %459, %446
  %invariant.gep = getelementptr i64, ptr %453, i64 %461
  br label %466

.loopexit.i247:                                   ; preds = %466, %458
  %462 = phi <2 x double> [ zeroinitializer, %458 ], [ %481, %466 ]
  %463 = getelementptr inbounds nuw { double, double }, ptr %452, i64 %459
  store <2 x double> %462, ptr %463, align 8, !tbaa !48
  %464 = add nuw nsw i64 %459, 1
  %465 = icmp eq i64 %464, %450
  br i1 %465, label %buchar_linalg_matvec_c128.exit, label %458, !llvm.loop !64

466:                                              ; preds = %466, %460
  %467 = phi i64 [ 0, %460 ], [ %482, %466 ]
  %468 = phi <2 x double> [ zeroinitializer, %460 ], [ %481, %466 ]
  %gep = getelementptr i64, ptr %invariant.gep, i64 %467
  %469 = load i64, ptr %gep, align 8, !tbaa !65, !noalias !67
  %470 = sitofp i64 %469 to double
  %471 = getelementptr inbounds nuw { double, double }, ptr %454, i64 %467
  %472 = load <2 x double>, ptr %471, align 8, !tbaa !48
  %473 = insertelement <2 x double> poison, double %470, i64 0
  %474 = shufflevector <2 x double> %473, <2 x double> poison, <2 x i32> zeroinitializer
  %475 = fmul <2 x double> %472, %474
  %476 = fmul <2 x double> %472, zeroinitializer
  %477 = shufflevector <2 x double> %476, <2 x double> poison, <2 x i32> <i32 1, i32 0>
  %478 = fsub <2 x double> %475, %477
  %479 = fadd <2 x double> %477, %475
  %480 = shufflevector <2 x double> %478, <2 x double> %479, <2 x i32> <i32 0, i32 3>
  %481 = fadd <2 x double> %468, %480
  %482 = add nuw nsw i64 %467, 1
  %483 = icmp eq i64 %482, %446
  br i1 %483, label %.loopexit.i247, label %466, !llvm.loop !70

buchar_linalg_matvec_c128.exit:                   ; preds = %.loopexit.i247, %linalg.extent.ok7
  store ptr %451, ptr @__bucle.src.12.mixed_vector, align 8
  %484 = load ptr, ptr @__bucle.src.12.matrix_value, align 8
  %485 = load ptr, ptr @__bucle.src.8.integers, align 8
  %486 = getelementptr inbounds nuw i8, ptr %484, i64 48
  %487 = load i64, ptr %486, align 8, !tbaa !46
  %488 = getelementptr inbounds nuw i8, ptr %485, i64 40
  %489 = load i64, ptr %488, align 8, !tbaa !46
  %.not173 = icmp eq i64 %489, %487
  br i1 %.not173, label %linalg.extent.ok9, label %linalg.extent.err8

linalg.extent.err8:                               ; preds = %buchar_linalg_matvec_c128.exit
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.415, ptr nonnull @.str.lit.416, i64 %487, i64 %489)
  unreachable

linalg.extent.ok9:                                ; preds = %buchar_linalg_matvec_c128.exit
  %490 = getelementptr inbounds nuw i8, ptr %484, i64 40
  %491 = load i64, ptr %490, align 8, !tbaa !46
  %492 = getelementptr inbounds nuw i8, ptr %485, i64 48
  %493 = load i64, ptr %492, align 8, !tbaa !46
  store i64 %491, ptr %8, align 8
  %494 = getelementptr inbounds nuw i8, ptr %8, i64 8
  store i64 %493, ptr %494, align 8
  %495 = call noundef nonnull align 8 dereferenceable(56) ptr @buchar_dynarray_new_shaped(i64 2, i64 16, ptr nonnull %8)
  %496 = load ptr, ptr %495, align 8, !tbaa !44
  %497 = load ptr, ptr %484, align 8, !tbaa !44
  %498 = load ptr, ptr %485, align 8, !tbaa !44
  %499 = icmp sgt i64 %491, 0
  br i1 %499, label %500, label %buchar_linalg_matmul_c128.exit

500:                                              ; preds = %linalg.extent.ok9
  %501 = icmp sgt i64 %493, 0
  %502 = icmp sgt i64 %487, 0
  br label %503

503:                                              ; preds = %.loopexit5.i, %500
  %504 = phi i64 [ 0, %500 ], [ %511, %.loopexit5.i ]
  br i1 %501, label %505, label %.loopexit5.i

505:                                              ; preds = %503
  %506 = mul i64 %504, %487
  %507 = mul i64 %504, %493
  %508 = getelementptr { double, double }, ptr %496, i64 %507
  %invariant.gep676 = getelementptr { double, double }, ptr %497, i64 %506
  br label %509

509:                                              ; preds = %.loopexit.i250, %505
  %510 = phi i64 [ 0, %505 ], [ %515, %.loopexit.i250 ]
  br i1 %502, label %.preheader.i252.preheader, label %.loopexit.i250

.preheader.i252.preheader:                        ; preds = %509
  %invariant.gep678 = getelementptr i64, ptr %498, i64 %510
  br label %.preheader.i252

.loopexit5.i:                                     ; preds = %.loopexit.i250, %503
  %511 = add nuw nsw i64 %504, 1
  %512 = icmp eq i64 %511, %491
  br i1 %512, label %buchar_linalg_matmul_c128.exit, label %503, !llvm.loop !71

.loopexit.i250:                                   ; preds = %.preheader.i252, %509
  %513 = phi <2 x double> [ zeroinitializer, %509 ], [ %536, %.preheader.i252 ]
  %514 = getelementptr { double, double }, ptr %508, i64 %510
  store <2 x double> %513, ptr %514, align 8, !tbaa !48
  %515 = add nuw nsw i64 %510, 1
  %516 = icmp eq i64 %515, %493
  br i1 %516, label %.loopexit5.i, label %509, !llvm.loop !72

.preheader.i252:                                  ; preds = %.preheader.i252.preheader, %.preheader.i252
  %517 = phi i64 [ %537, %.preheader.i252 ], [ 0, %.preheader.i252.preheader ]
  %518 = phi <2 x double> [ %536, %.preheader.i252 ], [ zeroinitializer, %.preheader.i252.preheader ]
  %gep677 = getelementptr { double, double }, ptr %invariant.gep676, i64 %517
  %519 = load double, ptr %gep677, align 8, !tbaa !48
  %520 = getelementptr inbounds nuw i8, ptr %gep677, i64 8
  %521 = load double, ptr %520, align 8, !tbaa !48
  %522 = mul i64 %517, %493
  %gep679 = getelementptr i64, ptr %invariant.gep678, i64 %522
  %523 = load i64, ptr %gep679, align 8, !tbaa !65, !noalias !73
  %524 = sitofp i64 %523 to double
  %525 = insertelement <2 x double> <double poison, double 0.000000e+00>, double %524, i64 0
  %526 = insertelement <2 x double> poison, double %519, i64 0
  %527 = shufflevector <2 x double> %526, <2 x double> poison, <2 x i32> zeroinitializer
  %528 = fmul <2 x double> %527, %525
  %529 = insertelement <2 x double> poison, double %521, i64 0
  %530 = shufflevector <2 x double> %529, <2 x double> poison, <2 x i32> zeroinitializer
  %531 = shufflevector <2 x double> %525, <2 x double> poison, <2 x i32> <i32 1, i32 0>
  %532 = fmul <2 x double> %530, %531
  %533 = fsub <2 x double> %528, %532
  %534 = fadd <2 x double> %528, %532
  %535 = shufflevector <2 x double> %533, <2 x double> %534, <2 x i32> <i32 0, i32 3>
  %536 = fadd <2 x double> %518, %535
  %537 = add nuw nsw i64 %517, 1
  %538 = icmp eq i64 %537, %487
  br i1 %538, label %.loopexit.i250, label %.preheader.i252, !llvm.loop !76

buchar_linalg_matmul_c128.exit:                   ; preds = %.loopexit5.i, %linalg.extent.ok9
  store ptr %495, ptr @__bucle.src.12.mixed_matrix, align 8
  %539 = load ptr, ptr @__bucle.src.4.left, align 8
  %540 = load ptr, ptr @__bucle.src.8.integers, align 8
  %541 = getelementptr inbounds nuw i8, ptr %539, i64 40
  %542 = load i64, ptr %541, align 8, !tbaa !46
  %543 = getelementptr inbounds nuw i8, ptr %540, i64 40
  %544 = load i64, ptr %543, align 8, !tbaa !46
  %.not174 = icmp eq i64 %544, %542
  br i1 %.not174, label %linalg.extent.ok11, label %linalg.extent.err10

linalg.extent.err10:                              ; preds = %buchar_linalg_matmul_c128.exit
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.415, ptr nonnull @.str.lit.416, i64 %542, i64 %544)
  unreachable

linalg.extent.ok11:                               ; preds = %buchar_linalg_matmul_c128.exit
  %545 = getelementptr inbounds nuw i8, ptr %540, i64 48
  %546 = load i64, ptr %545, align 8, !tbaa !46
  store i64 %546, ptr %9, align 8
  %547 = call noundef nonnull align 8 dereferenceable(48) ptr @buchar_dynarray_new_shaped(i64 1, i64 16, ptr nonnull %9)
  %548 = load ptr, ptr %547, align 8, !tbaa !44
  %549 = load ptr, ptr %539, align 8, !tbaa !44
  %550 = load ptr, ptr %540, align 8, !tbaa !44
  %551 = icmp sgt i64 %546, 0
  %552 = icmp sgt i64 %542, 0
  br i1 %551, label %.preheader, label %.loopexit5.i254

.preheader:                                       ; preds = %linalg.extent.ok11, %.loopexit.i256
  %553 = phi i64 [ %560, %.loopexit.i256 ], [ 0, %linalg.extent.ok11 ]
  br i1 %552, label %.preheader.i259.preheader, label %.loopexit.i256

.preheader.i259.preheader:                        ; preds = %.preheader
  %invariant.gep682 = getelementptr i64, ptr %550, i64 %553
  br label %.preheader.i259

.loopexit5.i254:                                  ; preds = %.loopexit.i256, %linalg.extent.ok11
  store ptr %547, ptr @__bucle.src.13.vector_matrix, align 8
  %554 = load ptr, ptr @__bucle.src.12.mixed_vector, align 8, !tbaa !44, !nonnull !58, !dereferenceable !77, !align !60, !noundef !58
  %555 = getelementptr inbounds nuw i8, ptr %554, i64 40
  %556 = load i64, ptr %555, align 8, !tbaa !46
  %557 = icmp sgt i64 %556, 0
  br i1 %557, label %buchar_dynarray_addr1.exit, label %584

.loopexit.i256:                                   ; preds = %.preheader.i259, %.preheader
  %558 = phi <2 x double> [ zeroinitializer, %.preheader ], [ %581, %.preheader.i259 ]
  %559 = getelementptr { double, double }, ptr %548, i64 %553
  store <2 x double> %558, ptr %559, align 8, !tbaa !48
  %560 = add nuw nsw i64 %553, 1
  %561 = icmp eq i64 %560, %546
  br i1 %561, label %.loopexit5.i254, label %.preheader, !llvm.loop !72

.preheader.i259:                                  ; preds = %.preheader.i259.preheader, %.preheader.i259
  %562 = phi i64 [ %582, %.preheader.i259 ], [ 0, %.preheader.i259.preheader ]
  %563 = phi <2 x double> [ %581, %.preheader.i259 ], [ zeroinitializer, %.preheader.i259.preheader ]
  %gep681 = getelementptr { double, double }, ptr %549, i64 %562
  %564 = load double, ptr %gep681, align 8, !tbaa !48
  %565 = getelementptr inbounds nuw i8, ptr %gep681, i64 8
  %566 = load double, ptr %565, align 8, !tbaa !48
  %567 = mul i64 %562, %546
  %gep683 = getelementptr i64, ptr %invariant.gep682, i64 %567
  %568 = load i64, ptr %gep683, align 8, !tbaa !65, !noalias !78
  %569 = sitofp i64 %568 to double
  %570 = insertelement <2 x double> <double poison, double 0.000000e+00>, double %569, i64 0
  %571 = insertelement <2 x double> poison, double %564, i64 0
  %572 = shufflevector <2 x double> %571, <2 x double> poison, <2 x i32> zeroinitializer
  %573 = fmul <2 x double> %572, %570
  %574 = insertelement <2 x double> poison, double %566, i64 0
  %575 = shufflevector <2 x double> %574, <2 x double> poison, <2 x i32> zeroinitializer
  %576 = shufflevector <2 x double> %570, <2 x double> poison, <2 x i32> <i32 1, i32 0>
  %577 = fmul <2 x double> %575, %576
  %578 = fsub <2 x double> %573, %577
  %579 = fadd <2 x double> %573, %577
  %580 = shufflevector <2 x double> %578, <2 x double> %579, <2 x i32> <i32 0, i32 3>
  %581 = fadd <2 x double> %563, %580
  %582 = add nuw nsw i64 %562, 1
  %583 = icmp eq i64 %582, %542
  br i1 %583, label %.loopexit.i256, label %.preheader.i259, !llvm.loop !76

584:                                              ; preds = %.loopexit5.i254
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 0, i64 noundef %556)
  unreachable

buchar_dynarray_addr1.exit:                       ; preds = %.loopexit5.i254
  %585 = load ptr, ptr %554, align 8, !tbaa !44
  %.unpack175 = load double, ptr %585, align 8
  %.elt176 = getelementptr inbounds nuw i8, ptr %585, i64 8
  %.unpack177 = load double, ptr %.elt176, align 8
  %586 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack175) #26
  %587 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack177) #26
  %putchar.i262 = tail call i32 @putchar(i32 105)
  %putchar.i263 = tail call i32 @putchar(i32 10)
  %588 = load ptr, ptr @__bucle.src.12.mixed_vector, align 8, !tbaa !44, !nonnull !58, !dereferenceable !77, !align !60, !noundef !58
  %589 = getelementptr inbounds nuw i8, ptr %588, i64 40
  %590 = load i64, ptr %589, align 8, !tbaa !46
  %591 = icmp sgt i64 %590, 1
  br i1 %591, label %buchar_dynarray_addr1.exit264, label %592

592:                                              ; preds = %buchar_dynarray_addr1.exit
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 1, i64 noundef %590)
  unreachable

buchar_dynarray_addr1.exit264:                    ; preds = %buchar_dynarray_addr1.exit
  %593 = load ptr, ptr %588, align 8, !tbaa !44
  %594 = getelementptr inbounds nuw i8, ptr %588, i64 24
  %595 = load i64, ptr %594, align 8, !tbaa !46
  %596 = getelementptr inbounds i8, ptr %593, i64 %595
  %.unpack178 = load double, ptr %596, align 8
  %.elt179 = getelementptr inbounds nuw i8, ptr %596, i64 8
  %.unpack180 = load double, ptr %.elt179, align 8
  %597 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack178) #26
  %598 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack180) #26
  %putchar.i265 = tail call i32 @putchar(i32 105)
  %putchar.i266 = tail call i32 @putchar(i32 10)
  %599 = load ptr, ptr @__bucle.src.12.mixed_matrix, align 8, !tbaa !44, !nonnull !58, !dereferenceable !59, !align !60, !noundef !58
  %600 = getelementptr inbounds nuw i8, ptr %599, i64 40
  %601 = load i64, ptr %600, align 8, !tbaa !46
  %602 = icmp sgt i64 %601, 0
  br i1 %602, label %605, label %603

603:                                              ; preds = %605, %buchar_dynarray_addr1.exit264
  %604 = phi i64 [ %601, %buchar_dynarray_addr1.exit264 ], [ %607, %605 ]
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 0, i64 noundef %604)
  unreachable

605:                                              ; preds = %buchar_dynarray_addr1.exit264
  %606 = getelementptr inbounds nuw i8, ptr %599, i64 48
  %607 = load i64, ptr %606, align 8, !tbaa !46
  %608 = icmp sgt i64 %607, 0
  br i1 %608, label %buchar_dynarray_addr2.exit267, label %603

buchar_dynarray_addr2.exit267:                    ; preds = %605
  %609 = load ptr, ptr %599, align 8, !tbaa !44
  %.unpack181 = load double, ptr %609, align 8
  %.elt182 = getelementptr inbounds nuw i8, ptr %609, i64 8
  %.unpack183 = load double, ptr %.elt182, align 8
  %610 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack181) #26
  %611 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack183) #26
  %putchar.i268 = tail call i32 @putchar(i32 105)
  %putchar.i269 = tail call i32 @putchar(i32 10)
  %612 = load ptr, ptr @__bucle.src.12.mixed_matrix, align 8, !tbaa !44, !nonnull !58, !dereferenceable !59, !align !60, !noundef !58
  %613 = getelementptr inbounds nuw i8, ptr %612, i64 40
  %614 = load i64, ptr %613, align 8, !tbaa !46
  %615 = icmp sgt i64 %614, 1
  br i1 %615, label %618, label %616

616:                                              ; preds = %618, %buchar_dynarray_addr2.exit267
  %617 = phi i64 [ %614, %buchar_dynarray_addr2.exit267 ], [ %620, %618 ]
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 1, i64 noundef %617)
  unreachable

618:                                              ; preds = %buchar_dynarray_addr2.exit267
  %619 = getelementptr inbounds nuw i8, ptr %612, i64 48
  %620 = load i64, ptr %619, align 8, !tbaa !46
  %621 = icmp sgt i64 %620, 1
  br i1 %621, label %buchar_dynarray_addr2.exit270, label %616

buchar_dynarray_addr2.exit270:                    ; preds = %618
  %622 = add nuw i64 %620, 1
  %623 = load ptr, ptr %612, align 8, !tbaa !44
  %624 = getelementptr inbounds nuw i8, ptr %612, i64 24
  %625 = load i64, ptr %624, align 8, !tbaa !46
  %626 = mul i64 %625, %622
  %627 = getelementptr inbounds i8, ptr %623, i64 %626
  %.unpack184 = load double, ptr %627, align 8
  %.elt185 = getelementptr inbounds nuw i8, ptr %627, i64 8
  %.unpack186 = load double, ptr %.elt185, align 8
  %628 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack184) #26
  %629 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack186) #26
  %putchar.i271 = tail call i32 @putchar(i32 105)
  %putchar.i272 = tail call i32 @putchar(i32 10)
  %630 = load ptr, ptr @__bucle.src.13.vector_matrix, align 8, !tbaa !44, !nonnull !58, !dereferenceable !77, !align !60, !noundef !58
  %631 = getelementptr inbounds nuw i8, ptr %630, i64 40
  %632 = load i64, ptr %631, align 8, !tbaa !46
  %633 = icmp sgt i64 %632, 0
  br i1 %633, label %buchar_dynarray_addr1.exit273, label %634

634:                                              ; preds = %buchar_dynarray_addr2.exit270
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 0, i64 noundef %632)
  unreachable

buchar_dynarray_addr1.exit273:                    ; preds = %buchar_dynarray_addr2.exit270
  %635 = load ptr, ptr %630, align 8, !tbaa !44
  %.unpack187 = load double, ptr %635, align 8
  %.elt188 = getelementptr inbounds nuw i8, ptr %635, i64 8
  %.unpack189 = load double, ptr %.elt188, align 8
  %636 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack187) #26
  %637 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack189) #26
  %putchar.i274 = tail call i32 @putchar(i32 105)
  %putchar.i275 = tail call i32 @putchar(i32 10)
  %638 = load ptr, ptr @__bucle.src.13.vector_matrix, align 8, !tbaa !44, !nonnull !58, !dereferenceable !77, !align !60, !noundef !58
  %639 = getelementptr inbounds nuw i8, ptr %638, i64 40
  %640 = load i64, ptr %639, align 8, !tbaa !46
  %641 = icmp sgt i64 %640, 1
  br i1 %641, label %buchar_dynarray_addr1.exit276, label %642

642:                                              ; preds = %buchar_dynarray_addr1.exit273
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 1, i64 noundef %640)
  unreachable

buchar_dynarray_addr1.exit276:                    ; preds = %buchar_dynarray_addr1.exit273
  %643 = load ptr, ptr %638, align 8, !tbaa !44
  %644 = getelementptr inbounds nuw i8, ptr %638, i64 24
  %645 = load i64, ptr %644, align 8, !tbaa !46
  %646 = getelementptr inbounds i8, ptr %643, i64 %645
  %.unpack190 = load double, ptr %646, align 8
  %.elt191 = getelementptr inbounds nuw i8, ptr %646, i64 8
  %.unpack192 = load double, ptr %.elt191, align 8
  %647 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack190) #26
  %648 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack192) #26
  %putchar.i277 = tail call i32 @putchar(i32 105)
  %putchar.i278 = tail call i32 @putchar(i32 10)
  store double 0.000000e+00, ptr @__bucle.src.4.zero, align 8
  store double 0x7FF8000000000000, ptr @__bucle.src.3.nan, align 8
  store double 0x7FF0000000000000, ptr @__bucle.src.8.infinity, align 8
  store i64 2, ptr %10, align 8
  %649 = call noundef nonnull align 8 dereferenceable(48) ptr @buchar_dynarray_new_shaped(i64 1, i64 16, ptr nonnull %10)
  %650 = load double, ptr @__bucle.src.8.infinity, align 8
  %651 = load ptr, ptr %649, align 8, !tbaa !44
  %652 = getelementptr inbounds nuw i8, ptr %649, i64 24
  %653 = insertelement <2 x double> <double poison, double 0.000000e+00>, double %650, i64 0
  store <2 x double> %653, ptr %651, align 8
  %654 = load double, ptr @__bucle.src.3.nan, align 8
  %655 = load ptr, ptr %649, align 8, !tbaa !44
  %656 = load i64, ptr %652, align 8, !tbaa !46
  %657 = getelementptr inbounds i8, ptr %655, i64 %656
  %658 = insertelement <2 x double> <double poison, double 0.000000e+00>, double %654, i64 0
  store <2 x double> %658, ptr %657, align 8
  store ptr %649, ptr @__bucle.src.17.infinity_then_nan, align 8
  store i64 2, ptr %11, align 8
  %659 = call noundef nonnull align 8 dereferenceable(48) ptr @buchar_dynarray_new_shaped(i64 1, i64 16, ptr nonnull %11)
  %660 = load double, ptr @__bucle.src.3.nan, align 8
  %661 = load ptr, ptr %659, align 8, !tbaa !44
  %662 = getelementptr inbounds nuw i8, ptr %659, i64 24
  %663 = insertelement <2 x double> <double poison, double 0.000000e+00>, double %660, i64 0
  store <2 x double> %663, ptr %661, align 8
  %664 = load double, ptr @__bucle.src.8.infinity, align 8
  %665 = load ptr, ptr %659, align 8, !tbaa !44
  %666 = load i64, ptr %662, align 8, !tbaa !46
  %667 = getelementptr inbounds i8, ptr %665, i64 %666
  %668 = insertelement <2 x double> <double poison, double 0.000000e+00>, double %664, i64 0
  store <2 x double> %668, ptr %667, align 8
  store ptr %659, ptr @__bucle.src.17.nan_then_infinity, align 8
  store i64 2, ptr %12, align 8
  %669 = call noundef nonnull align 8 dereferenceable(48) ptr @buchar_dynarray_new_shaped(i64 1, i64 16, ptr nonnull %12)
  %670 = load double, ptr @__bucle.src.8.infinity, align 8
  %671 = load ptr, ptr %669, align 8, !tbaa !44
  %672 = getelementptr inbounds nuw i8, ptr %669, i64 24
  %673 = insertelement <2 x double> <double poison, double 0.000000e+00>, double %670, i64 0
  store <2 x double> %673, ptr %671, align 8
  %674 = load ptr, ptr %669, align 8, !tbaa !44
  %675 = load i64, ptr %672, align 8, !tbaa !46
  %676 = getelementptr inbounds i8, ptr %674, i64 %675
  store <2 x double> <double 1.000000e+00, double 0.000000e+00>, ptr %676, align 8
  store ptr %669, ptr @__bucle.src.12.one_infinity, align 8
  %677 = load ptr, ptr @__bucle.src.17.infinity_then_nan, align 8
  %678 = getelementptr inbounds nuw i8, ptr %677, i64 40
  %679 = load i64, ptr %678, align 8, !tbaa !46
  %680 = load ptr, ptr %677, align 8, !tbaa !44
  %681 = icmp sgt i64 %679, 0
  br i1 %681, label %.preheader.i279, label %buchar_linalg_norm_c128.exit296

.preheader.i279:                                  ; preds = %buchar_dynarray_addr1.exit276
  %682 = load double, ptr %680, align 8, !tbaa !48
  %683 = tail call double @llvm.fabs.f64(double %682)
  %684 = fcmp uno double %682, 0.000000e+00
  br i1 %684, label %buchar_linalg_norm_c128.exit296, label %.lr.ph.i281

.lr.ph.i281:                                      ; preds = %.preheader.i279, %.backedge.i288
  %685 = phi double [ %738, %.backedge.i288 ], [ %683, %.preheader.i279 ]
  %.pn.i282 = phi ptr [ %736, %.backedge.i288 ], [ %680, %.preheader.i279 ]
  %686 = phi double [ %737, %.backedge.i288 ], [ %682, %.preheader.i279 ]
  %687 = phi double [ %.be13.i294, %.backedge.i288 ], [ 0.000000e+00, %.preheader.i279 ]
  %688 = phi i32 [ %.be12.i293, %.backedge.i288 ], [ 0, %.preheader.i279 ]
  %689 = phi i32 [ %.be11.i292, %.backedge.i288 ], [ 0, %.preheader.i279 ]
  %690 = phi i64 [ %.be10.i291, %.backedge.i288 ], [ 0, %.preheader.i279 ]
  %691 = phi double [ %.be9.i290, %.backedge.i288 ], [ 1.000000e+00, %.preheader.i279 ]
  %692 = phi double [ %.be.i289, %.backedge.i288 ], [ 0.000000e+00, %.preheader.i279 ]
  %.in.i283 = getelementptr inbounds nuw i8, ptr %.pn.i282, i64 8
  %693 = load double, ptr %.in.i283, align 8, !tbaa !48
  %694 = fcmp une double %685, 0x7FF0000000000000
  br i1 %694, label %695, label %708

695:                                              ; preds = %.lr.ph.i281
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

708:                                              ; preds = %704, %699, %695, %.lr.ph.i281
  %709 = phi double [ %687, %699 ], [ %687, %704 ], [ 0x7FF0000000000000, %.lr.ph.i281 ], [ %687, %695 ]
  %710 = phi i32 [ 1, %699 ], [ 1, %704 ], [ %688, %.lr.ph.i281 ], [ %688, %695 ]
  %711 = phi i32 [ %689, %699 ], [ %689, %704 ], [ 1, %.lr.ph.i281 ], [ %689, %695 ]
  %712 = phi double [ %703, %699 ], [ %707, %704 ], [ %691, %.lr.ph.i281 ], [ %691, %695 ]
  %713 = phi double [ %685, %699 ], [ %692, %704 ], [ %692, %.lr.ph.i281 ], [ %692, %695 ]
  %714 = tail call double @llvm.fabs.f64(double %693)
  %715 = fcmp ord double %693, 0.000000e+00
  br i1 %715, label %716, label %buchar_linalg_norm_c128.exit296

716:                                              ; preds = %708
  %717 = fcmp une double %714, 0x7FF0000000000000
  br i1 %717, label %718, label %.thread.i286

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
  %.not36.not.i295.not.not.not.not = icmp eq i64 %735, %679
  br i1 %.not36.not.i295.not.not.not.not, label %741, label %.backedge.i288

.backedge.i288:                                   ; preds = %.thread.i286, %731
  %.be.i289 = phi double [ %734, %731 ], [ %713, %.thread.i286 ]
  %.be9.i290 = phi double [ %733, %731 ], [ %712, %.thread.i286 ]
  %.be10.i291 = phi i64 [ %735, %731 ], [ %740, %.thread.i286 ]
  %.be11.i292 = phi i32 [ %711, %731 ], [ 1, %.thread.i286 ]
  %.be12.i293 = phi i32 [ %732, %731 ], [ %710, %.thread.i286 ]
  %.be13.i294 = phi double [ %709, %731 ], [ 0x7FF0000000000000, %.thread.i286 ]
  %736 = getelementptr inbounds { double, double }, ptr %680, i64 %.be10.i291
  %737 = load double, ptr %736, align 8, !tbaa !48
  %738 = tail call double @llvm.fabs.f64(double %737)
  %739 = fcmp uno double %737, 0.000000e+00
  br i1 %739, label %buchar_linalg_norm_c128.exit296, label %.lr.ph.i281, !llvm.loop !55

.thread.i286:                                     ; preds = %716
  %740 = add nuw nsw i64 %690, 1
  %.not.not.i287.not.not.not.not = icmp eq i64 %740, %679
  br i1 %.not.not.i287.not.not.not.not, label %buchar_linalg_norm_c128.exit296, label %.backedge.i288

741:                                              ; preds = %731
  %742 = icmp eq i32 %711, 0
  br i1 %742, label %743, label %buchar_linalg_norm_c128.exit296

743:                                              ; preds = %741
  %744 = tail call double @llvm.sqrt.f64(double %733)
  %745 = fmul double %734, %744
  %746 = icmp eq i32 %732, 0
  %747 = select i1 %746, double 0.000000e+00, double %745
  br label %buchar_linalg_norm_c128.exit296

buchar_linalg_norm_c128.exit296:                  ; preds = %708, %.backedge.i288, %.thread.i286, %buchar_dynarray_addr1.exit276, %.preheader.i279, %741, %743
  %748 = phi double [ 0.000000e+00, %buchar_dynarray_addr1.exit276 ], [ %709, %741 ], [ %747, %743 ], [ %683, %.preheader.i279 ], [ %738, %.backedge.i288 ], [ %714, %708 ], [ 0x7FF0000000000000, %.thread.i286 ]
  %749 = fcmp olt double %748, 1.000000e+00
  %750 = select i1 %749, ptr @.str.3, ptr @.str.4
  %751 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.174, ptr noundef nonnull %750) #26
  %putchar.i297 = tail call i32 @putchar(i32 10)
  %752 = load ptr, ptr @__bucle.src.17.infinity_then_nan, align 8
  %753 = getelementptr inbounds nuw i8, ptr %752, i64 40
  %754 = load i64, ptr %753, align 8, !tbaa !46
  %755 = load ptr, ptr %752, align 8, !tbaa !44
  %756 = icmp sgt i64 %754, 0
  br i1 %756, label %.preheader.i298, label %buchar_linalg_norm_c128.exit315

.preheader.i298:                                  ; preds = %buchar_linalg_norm_c128.exit296
  %757 = load double, ptr %755, align 8, !tbaa !48
  %758 = tail call double @llvm.fabs.f64(double %757)
  %759 = fcmp uno double %757, 0.000000e+00
  br i1 %759, label %buchar_linalg_norm_c128.exit315, label %.lr.ph.i300

.lr.ph.i300:                                      ; preds = %.preheader.i298, %.backedge.i307
  %760 = phi double [ %813, %.backedge.i307 ], [ %758, %.preheader.i298 ]
  %.pn.i301 = phi ptr [ %811, %.backedge.i307 ], [ %755, %.preheader.i298 ]
  %761 = phi double [ %812, %.backedge.i307 ], [ %757, %.preheader.i298 ]
  %762 = phi double [ %.be13.i313, %.backedge.i307 ], [ 0.000000e+00, %.preheader.i298 ]
  %763 = phi i32 [ %.be12.i312, %.backedge.i307 ], [ 0, %.preheader.i298 ]
  %764 = phi i32 [ %.be11.i311, %.backedge.i307 ], [ 0, %.preheader.i298 ]
  %765 = phi i64 [ %.be10.i310, %.backedge.i307 ], [ 0, %.preheader.i298 ]
  %766 = phi double [ %.be9.i309, %.backedge.i307 ], [ 1.000000e+00, %.preheader.i298 ]
  %767 = phi double [ %.be.i308, %.backedge.i307 ], [ 0.000000e+00, %.preheader.i298 ]
  %.in.i302 = getelementptr inbounds nuw i8, ptr %.pn.i301, i64 8
  %768 = load double, ptr %.in.i302, align 8, !tbaa !48
  %769 = fcmp une double %760, 0x7FF0000000000000
  br i1 %769, label %770, label %783

770:                                              ; preds = %.lr.ph.i300
  %771 = fcmp oeq double %761, 0.000000e+00
  br i1 %771, label %783, label %772

772:                                              ; preds = %770
  %773 = fcmp olt double %767, %760
  br i1 %773, label %774, label %779

774:                                              ; preds = %772
  %775 = fdiv double %767, %760
  %776 = fmul double %766, %775
  %777 = fmul double %775, %776
  %778 = fadd double %777, 1.000000e+00
  br label %783

779:                                              ; preds = %772
  %780 = fdiv double %760, %767
  %781 = fmul double %780, %780
  %782 = fadd double %766, %781
  br label %783

783:                                              ; preds = %779, %774, %770, %.lr.ph.i300
  %784 = phi double [ %762, %774 ], [ %762, %779 ], [ 0x7FF0000000000000, %.lr.ph.i300 ], [ %762, %770 ]
  %785 = phi i32 [ 1, %774 ], [ 1, %779 ], [ %763, %.lr.ph.i300 ], [ %763, %770 ]
  %786 = phi i32 [ %764, %774 ], [ %764, %779 ], [ 1, %.lr.ph.i300 ], [ %764, %770 ]
  %787 = phi double [ %778, %774 ], [ %782, %779 ], [ %766, %.lr.ph.i300 ], [ %766, %770 ]
  %788 = phi double [ %760, %774 ], [ %767, %779 ], [ %767, %.lr.ph.i300 ], [ %767, %770 ]
  %789 = tail call double @llvm.fabs.f64(double %768)
  %790 = fcmp ord double %768, 0.000000e+00
  br i1 %790, label %791, label %buchar_linalg_norm_c128.exit315

791:                                              ; preds = %783
  %792 = fcmp une double %789, 0x7FF0000000000000
  br i1 %792, label %793, label %.thread.i305

793:                                              ; preds = %791
  %794 = fcmp oeq double %768, 0.000000e+00
  br i1 %794, label %806, label %795

795:                                              ; preds = %793
  %796 = fcmp olt double %788, %789
  br i1 %796, label %801, label %797

797:                                              ; preds = %795
  %798 = fdiv double %789, %788
  %799 = fmul double %798, %798
  %800 = fadd double %787, %799
  br label %806

801:                                              ; preds = %795
  %802 = fdiv double %788, %789
  %803 = fmul double %787, %802
  %804 = fmul double %802, %803
  %805 = fadd double %804, 1.000000e+00
  br label %806

806:                                              ; preds = %801, %797, %793
  %807 = phi i32 [ 1, %801 ], [ 1, %797 ], [ %785, %793 ]
  %808 = phi double [ %805, %801 ], [ %800, %797 ], [ %787, %793 ]
  %809 = phi double [ %789, %801 ], [ %788, %797 ], [ %788, %793 ]
  %810 = add nuw nsw i64 %765, 1
  %.not36.not.i314.not.not.not.not = icmp eq i64 %810, %754
  br i1 %.not36.not.i314.not.not.not.not, label %816, label %.backedge.i307

.backedge.i307:                                   ; preds = %.thread.i305, %806
  %.be.i308 = phi double [ %809, %806 ], [ %788, %.thread.i305 ]
  %.be9.i309 = phi double [ %808, %806 ], [ %787, %.thread.i305 ]
  %.be10.i310 = phi i64 [ %810, %806 ], [ %815, %.thread.i305 ]
  %.be11.i311 = phi i32 [ %786, %806 ], [ 1, %.thread.i305 ]
  %.be12.i312 = phi i32 [ %807, %806 ], [ %785, %.thread.i305 ]
  %.be13.i313 = phi double [ %784, %806 ], [ 0x7FF0000000000000, %.thread.i305 ]
  %811 = getelementptr inbounds { double, double }, ptr %755, i64 %.be10.i310
  %812 = load double, ptr %811, align 8, !tbaa !48
  %813 = tail call double @llvm.fabs.f64(double %812)
  %814 = fcmp uno double %812, 0.000000e+00
  br i1 %814, label %buchar_linalg_norm_c128.exit315, label %.lr.ph.i300, !llvm.loop !55

.thread.i305:                                     ; preds = %791
  %815 = add nuw nsw i64 %765, 1
  %.not.not.i306.not.not.not.not = icmp eq i64 %815, %754
  br i1 %.not.not.i306.not.not.not.not, label %buchar_linalg_norm_c128.exit315, label %.backedge.i307

816:                                              ; preds = %806
  %817 = icmp eq i32 %786, 0
  br i1 %817, label %818, label %buchar_linalg_norm_c128.exit315

818:                                              ; preds = %816
  %819 = tail call double @llvm.sqrt.f64(double %808)
  %820 = fmul double %809, %819
  %821 = icmp eq i32 %807, 0
  %822 = select i1 %821, double 0.000000e+00, double %820
  br label %buchar_linalg_norm_c128.exit315

buchar_linalg_norm_c128.exit315:                  ; preds = %783, %.backedge.i307, %.thread.i305, %buchar_linalg_norm_c128.exit296, %.preheader.i298, %816, %818
  %823 = phi double [ 0.000000e+00, %buchar_linalg_norm_c128.exit296 ], [ %784, %816 ], [ %822, %818 ], [ %758, %.preheader.i298 ], [ %813, %.backedge.i307 ], [ %789, %783 ], [ 0x7FF0000000000000, %.thread.i305 ]
  %824 = fcmp oge double %823, 1.000000e+00
  %825 = select i1 %824, ptr @.str.3, ptr @.str.4
  %826 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.174, ptr noundef nonnull %825) #26
  %putchar.i316 = tail call i32 @putchar(i32 10)
  %827 = load ptr, ptr @__bucle.src.17.nan_then_infinity, align 8
  %828 = getelementptr inbounds nuw i8, ptr %827, i64 40
  %829 = load i64, ptr %828, align 8, !tbaa !46
  %830 = load ptr, ptr %827, align 8, !tbaa !44
  %831 = icmp sgt i64 %829, 0
  br i1 %831, label %.preheader.i317, label %buchar_linalg_norm_c128.exit334

.preheader.i317:                                  ; preds = %buchar_linalg_norm_c128.exit315
  %832 = load double, ptr %830, align 8, !tbaa !48
  %833 = tail call double @llvm.fabs.f64(double %832)
  %834 = fcmp uno double %832, 0.000000e+00
  br i1 %834, label %buchar_linalg_norm_c128.exit334, label %.lr.ph.i319

.lr.ph.i319:                                      ; preds = %.preheader.i317, %.backedge.i326
  %835 = phi double [ %888, %.backedge.i326 ], [ %833, %.preheader.i317 ]
  %.pn.i320 = phi ptr [ %886, %.backedge.i326 ], [ %830, %.preheader.i317 ]
  %836 = phi double [ %887, %.backedge.i326 ], [ %832, %.preheader.i317 ]
  %837 = phi double [ %.be13.i332, %.backedge.i326 ], [ 0.000000e+00, %.preheader.i317 ]
  %838 = phi i32 [ %.be12.i331, %.backedge.i326 ], [ 0, %.preheader.i317 ]
  %839 = phi i32 [ %.be11.i330, %.backedge.i326 ], [ 0, %.preheader.i317 ]
  %840 = phi i64 [ %.be10.i329, %.backedge.i326 ], [ 0, %.preheader.i317 ]
  %841 = phi double [ %.be9.i328, %.backedge.i326 ], [ 1.000000e+00, %.preheader.i317 ]
  %842 = phi double [ %.be.i327, %.backedge.i326 ], [ 0.000000e+00, %.preheader.i317 ]
  %.in.i321 = getelementptr inbounds nuw i8, ptr %.pn.i320, i64 8
  %843 = load double, ptr %.in.i321, align 8, !tbaa !48
  %844 = fcmp une double %835, 0x7FF0000000000000
  br i1 %844, label %845, label %858

845:                                              ; preds = %.lr.ph.i319
  %846 = fcmp oeq double %836, 0.000000e+00
  br i1 %846, label %858, label %847

847:                                              ; preds = %845
  %848 = fcmp olt double %842, %835
  br i1 %848, label %849, label %854

849:                                              ; preds = %847
  %850 = fdiv double %842, %835
  %851 = fmul double %841, %850
  %852 = fmul double %850, %851
  %853 = fadd double %852, 1.000000e+00
  br label %858

854:                                              ; preds = %847
  %855 = fdiv double %835, %842
  %856 = fmul double %855, %855
  %857 = fadd double %841, %856
  br label %858

858:                                              ; preds = %854, %849, %845, %.lr.ph.i319
  %859 = phi double [ %837, %849 ], [ %837, %854 ], [ 0x7FF0000000000000, %.lr.ph.i319 ], [ %837, %845 ]
  %860 = phi i32 [ 1, %849 ], [ 1, %854 ], [ %838, %.lr.ph.i319 ], [ %838, %845 ]
  %861 = phi i32 [ %839, %849 ], [ %839, %854 ], [ 1, %.lr.ph.i319 ], [ %839, %845 ]
  %862 = phi double [ %853, %849 ], [ %857, %854 ], [ %841, %.lr.ph.i319 ], [ %841, %845 ]
  %863 = phi double [ %835, %849 ], [ %842, %854 ], [ %842, %.lr.ph.i319 ], [ %842, %845 ]
  %864 = tail call double @llvm.fabs.f64(double %843)
  %865 = fcmp ord double %843, 0.000000e+00
  br i1 %865, label %866, label %buchar_linalg_norm_c128.exit334

866:                                              ; preds = %858
  %867 = fcmp une double %864, 0x7FF0000000000000
  br i1 %867, label %868, label %.thread.i324

868:                                              ; preds = %866
  %869 = fcmp oeq double %843, 0.000000e+00
  br i1 %869, label %881, label %870

870:                                              ; preds = %868
  %871 = fcmp olt double %863, %864
  br i1 %871, label %876, label %872

872:                                              ; preds = %870
  %873 = fdiv double %864, %863
  %874 = fmul double %873, %873
  %875 = fadd double %862, %874
  br label %881

876:                                              ; preds = %870
  %877 = fdiv double %863, %864
  %878 = fmul double %862, %877
  %879 = fmul double %877, %878
  %880 = fadd double %879, 1.000000e+00
  br label %881

881:                                              ; preds = %876, %872, %868
  %882 = phi i32 [ 1, %876 ], [ 1, %872 ], [ %860, %868 ]
  %883 = phi double [ %880, %876 ], [ %875, %872 ], [ %862, %868 ]
  %884 = phi double [ %864, %876 ], [ %863, %872 ], [ %863, %868 ]
  %885 = add nuw nsw i64 %840, 1
  %.not36.not.i333.not.not.not.not = icmp eq i64 %885, %829
  br i1 %.not36.not.i333.not.not.not.not, label %891, label %.backedge.i326

.backedge.i326:                                   ; preds = %.thread.i324, %881
  %.be.i327 = phi double [ %884, %881 ], [ %863, %.thread.i324 ]
  %.be9.i328 = phi double [ %883, %881 ], [ %862, %.thread.i324 ]
  %.be10.i329 = phi i64 [ %885, %881 ], [ %890, %.thread.i324 ]
  %.be11.i330 = phi i32 [ %861, %881 ], [ 1, %.thread.i324 ]
  %.be12.i331 = phi i32 [ %882, %881 ], [ %860, %.thread.i324 ]
  %.be13.i332 = phi double [ %859, %881 ], [ 0x7FF0000000000000, %.thread.i324 ]
  %886 = getelementptr inbounds { double, double }, ptr %830, i64 %.be10.i329
  %887 = load double, ptr %886, align 8, !tbaa !48
  %888 = tail call double @llvm.fabs.f64(double %887)
  %889 = fcmp uno double %887, 0.000000e+00
  br i1 %889, label %buchar_linalg_norm_c128.exit334, label %.lr.ph.i319, !llvm.loop !55

.thread.i324:                                     ; preds = %866
  %890 = add nuw nsw i64 %840, 1
  %.not.not.i325.not.not.not.not = icmp eq i64 %890, %829
  br i1 %.not.not.i325.not.not.not.not, label %buchar_linalg_norm_c128.exit334, label %.backedge.i326

891:                                              ; preds = %881
  %892 = icmp eq i32 %861, 0
  br i1 %892, label %893, label %buchar_linalg_norm_c128.exit334

893:                                              ; preds = %891
  %894 = tail call double @llvm.sqrt.f64(double %883)
  %895 = fmul double %884, %894
  %896 = icmp eq i32 %882, 0
  %897 = select i1 %896, double 0.000000e+00, double %895
  br label %buchar_linalg_norm_c128.exit334

buchar_linalg_norm_c128.exit334:                  ; preds = %858, %.backedge.i326, %.thread.i324, %buchar_linalg_norm_c128.exit315, %.preheader.i317, %891, %893
  %898 = phi double [ 0.000000e+00, %buchar_linalg_norm_c128.exit315 ], [ %859, %891 ], [ %897, %893 ], [ %833, %.preheader.i317 ], [ %888, %.backedge.i326 ], [ %864, %858 ], [ 0x7FF0000000000000, %.thread.i324 ]
  %899 = fcmp olt double %898, 1.000000e+00
  %900 = select i1 %899, ptr @.str.3, ptr @.str.4
  %901 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.174, ptr noundef nonnull %900) #26
  %putchar.i335 = tail call i32 @putchar(i32 10)
  %902 = load ptr, ptr @__bucle.src.17.nan_then_infinity, align 8
  %903 = getelementptr inbounds nuw i8, ptr %902, i64 40
  %904 = load i64, ptr %903, align 8, !tbaa !46
  %905 = load ptr, ptr %902, align 8, !tbaa !44
  %906 = icmp sgt i64 %904, 0
  br i1 %906, label %.preheader.i336, label %buchar_linalg_norm_c128.exit353

.preheader.i336:                                  ; preds = %buchar_linalg_norm_c128.exit334
  %907 = load double, ptr %905, align 8, !tbaa !48
  %908 = tail call double @llvm.fabs.f64(double %907)
  %909 = fcmp uno double %907, 0.000000e+00
  br i1 %909, label %buchar_linalg_norm_c128.exit353, label %.lr.ph.i338

.lr.ph.i338:                                      ; preds = %.preheader.i336, %.backedge.i345
  %910 = phi double [ %963, %.backedge.i345 ], [ %908, %.preheader.i336 ]
  %.pn.i339 = phi ptr [ %961, %.backedge.i345 ], [ %905, %.preheader.i336 ]
  %911 = phi double [ %962, %.backedge.i345 ], [ %907, %.preheader.i336 ]
  %912 = phi double [ %.be13.i351, %.backedge.i345 ], [ 0.000000e+00, %.preheader.i336 ]
  %913 = phi i32 [ %.be12.i350, %.backedge.i345 ], [ 0, %.preheader.i336 ]
  %914 = phi i32 [ %.be11.i349, %.backedge.i345 ], [ 0, %.preheader.i336 ]
  %915 = phi i64 [ %.be10.i348, %.backedge.i345 ], [ 0, %.preheader.i336 ]
  %916 = phi double [ %.be9.i347, %.backedge.i345 ], [ 1.000000e+00, %.preheader.i336 ]
  %917 = phi double [ %.be.i346, %.backedge.i345 ], [ 0.000000e+00, %.preheader.i336 ]
  %.in.i340 = getelementptr inbounds nuw i8, ptr %.pn.i339, i64 8
  %918 = load double, ptr %.in.i340, align 8, !tbaa !48
  %919 = fcmp une double %910, 0x7FF0000000000000
  br i1 %919, label %920, label %933

920:                                              ; preds = %.lr.ph.i338
  %921 = fcmp oeq double %911, 0.000000e+00
  br i1 %921, label %933, label %922

922:                                              ; preds = %920
  %923 = fcmp olt double %917, %910
  br i1 %923, label %924, label %929

924:                                              ; preds = %922
  %925 = fdiv double %917, %910
  %926 = fmul double %916, %925
  %927 = fmul double %925, %926
  %928 = fadd double %927, 1.000000e+00
  br label %933

929:                                              ; preds = %922
  %930 = fdiv double %910, %917
  %931 = fmul double %930, %930
  %932 = fadd double %916, %931
  br label %933

933:                                              ; preds = %929, %924, %920, %.lr.ph.i338
  %934 = phi double [ %912, %924 ], [ %912, %929 ], [ 0x7FF0000000000000, %.lr.ph.i338 ], [ %912, %920 ]
  %935 = phi i32 [ 1, %924 ], [ 1, %929 ], [ %913, %.lr.ph.i338 ], [ %913, %920 ]
  %936 = phi i32 [ %914, %924 ], [ %914, %929 ], [ 1, %.lr.ph.i338 ], [ %914, %920 ]
  %937 = phi double [ %928, %924 ], [ %932, %929 ], [ %916, %.lr.ph.i338 ], [ %916, %920 ]
  %938 = phi double [ %910, %924 ], [ %917, %929 ], [ %917, %.lr.ph.i338 ], [ %917, %920 ]
  %939 = tail call double @llvm.fabs.f64(double %918)
  %940 = fcmp ord double %918, 0.000000e+00
  br i1 %940, label %941, label %buchar_linalg_norm_c128.exit353

941:                                              ; preds = %933
  %942 = fcmp une double %939, 0x7FF0000000000000
  br i1 %942, label %943, label %.thread.i343

943:                                              ; preds = %941
  %944 = fcmp oeq double %918, 0.000000e+00
  br i1 %944, label %956, label %945

945:                                              ; preds = %943
  %946 = fcmp olt double %938, %939
  br i1 %946, label %951, label %947

947:                                              ; preds = %945
  %948 = fdiv double %939, %938
  %949 = fmul double %948, %948
  %950 = fadd double %937, %949
  br label %956

951:                                              ; preds = %945
  %952 = fdiv double %938, %939
  %953 = fmul double %937, %952
  %954 = fmul double %952, %953
  %955 = fadd double %954, 1.000000e+00
  br label %956

956:                                              ; preds = %951, %947, %943
  %957 = phi i32 [ 1, %951 ], [ 1, %947 ], [ %935, %943 ]
  %958 = phi double [ %955, %951 ], [ %950, %947 ], [ %937, %943 ]
  %959 = phi double [ %939, %951 ], [ %938, %947 ], [ %938, %943 ]
  %960 = add nuw nsw i64 %915, 1
  %.not36.not.i352.not.not.not.not = icmp eq i64 %960, %904
  br i1 %.not36.not.i352.not.not.not.not, label %966, label %.backedge.i345

.backedge.i345:                                   ; preds = %.thread.i343, %956
  %.be.i346 = phi double [ %959, %956 ], [ %938, %.thread.i343 ]
  %.be9.i347 = phi double [ %958, %956 ], [ %937, %.thread.i343 ]
  %.be10.i348 = phi i64 [ %960, %956 ], [ %965, %.thread.i343 ]
  %.be11.i349 = phi i32 [ %936, %956 ], [ 1, %.thread.i343 ]
  %.be12.i350 = phi i32 [ %957, %956 ], [ %935, %.thread.i343 ]
  %.be13.i351 = phi double [ %934, %956 ], [ 0x7FF0000000000000, %.thread.i343 ]
  %961 = getelementptr inbounds { double, double }, ptr %905, i64 %.be10.i348
  %962 = load double, ptr %961, align 8, !tbaa !48
  %963 = tail call double @llvm.fabs.f64(double %962)
  %964 = fcmp uno double %962, 0.000000e+00
  br i1 %964, label %buchar_linalg_norm_c128.exit353, label %.lr.ph.i338, !llvm.loop !55

.thread.i343:                                     ; preds = %941
  %965 = add nuw nsw i64 %915, 1
  %.not.not.i344.not.not.not.not = icmp eq i64 %965, %904
  br i1 %.not.not.i344.not.not.not.not, label %buchar_linalg_norm_c128.exit353, label %.backedge.i345

966:                                              ; preds = %956
  %967 = icmp eq i32 %936, 0
  br i1 %967, label %968, label %buchar_linalg_norm_c128.exit353

968:                                              ; preds = %966
  %969 = tail call double @llvm.sqrt.f64(double %958)
  %970 = fmul double %959, %969
  %971 = icmp eq i32 %957, 0
  %972 = select i1 %971, double 0.000000e+00, double %970
  br label %buchar_linalg_norm_c128.exit353

buchar_linalg_norm_c128.exit353:                  ; preds = %933, %.backedge.i345, %.thread.i343, %buchar_linalg_norm_c128.exit334, %.preheader.i336, %966, %968
  %973 = phi double [ 0.000000e+00, %buchar_linalg_norm_c128.exit334 ], [ %934, %966 ], [ %972, %968 ], [ %908, %.preheader.i336 ], [ %963, %.backedge.i345 ], [ %939, %933 ], [ 0x7FF0000000000000, %.thread.i343 ]
  %974 = fcmp oge double %973, 1.000000e+00
  %975 = select i1 %974, ptr @.str.3, ptr @.str.4
  %976 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.174, ptr noundef nonnull %975) #26
  %putchar.i354 = tail call i32 @putchar(i32 10)
  %977 = load ptr, ptr @__bucle.src.12.one_infinity, align 8
  %978 = getelementptr inbounds nuw i8, ptr %977, i64 40
  %979 = load i64, ptr %978, align 8, !tbaa !46
  %980 = load ptr, ptr %977, align 8, !tbaa !44
  %981 = icmp sgt i64 %979, 0
  br i1 %981, label %.preheader.i355, label %buchar_linalg_norm_c128.exit372

.preheader.i355:                                  ; preds = %buchar_linalg_norm_c128.exit353
  %982 = load double, ptr %980, align 8, !tbaa !48
  %983 = tail call double @llvm.fabs.f64(double %982)
  %984 = fcmp uno double %982, 0.000000e+00
  br i1 %984, label %buchar_linalg_norm_c128.exit372, label %.lr.ph.i357

.lr.ph.i357:                                      ; preds = %.preheader.i355, %.backedge.i364
  %985 = phi double [ %1038, %.backedge.i364 ], [ %983, %.preheader.i355 ]
  %.pn.i358 = phi ptr [ %1036, %.backedge.i364 ], [ %980, %.preheader.i355 ]
  %986 = phi double [ %1037, %.backedge.i364 ], [ %982, %.preheader.i355 ]
  %987 = phi double [ %.be13.i370, %.backedge.i364 ], [ 0.000000e+00, %.preheader.i355 ]
  %988 = phi i32 [ %.be12.i369, %.backedge.i364 ], [ 0, %.preheader.i355 ]
  %989 = phi i32 [ %.be11.i368, %.backedge.i364 ], [ 0, %.preheader.i355 ]
  %990 = phi i64 [ %.be10.i367, %.backedge.i364 ], [ 0, %.preheader.i355 ]
  %991 = phi double [ %.be9.i366, %.backedge.i364 ], [ 1.000000e+00, %.preheader.i355 ]
  %992 = phi double [ %.be.i365, %.backedge.i364 ], [ 0.000000e+00, %.preheader.i355 ]
  %.in.i359 = getelementptr inbounds nuw i8, ptr %.pn.i358, i64 8
  %993 = load double, ptr %.in.i359, align 8, !tbaa !48
  %994 = fcmp une double %985, 0x7FF0000000000000
  br i1 %994, label %995, label %1008

995:                                              ; preds = %.lr.ph.i357
  %996 = fcmp oeq double %986, 0.000000e+00
  br i1 %996, label %1008, label %997

997:                                              ; preds = %995
  %998 = fcmp olt double %992, %985
  br i1 %998, label %999, label %1004

999:                                              ; preds = %997
  %1000 = fdiv double %992, %985
  %1001 = fmul double %991, %1000
  %1002 = fmul double %1000, %1001
  %1003 = fadd double %1002, 1.000000e+00
  br label %1008

1004:                                             ; preds = %997
  %1005 = fdiv double %985, %992
  %1006 = fmul double %1005, %1005
  %1007 = fadd double %991, %1006
  br label %1008

1008:                                             ; preds = %1004, %999, %995, %.lr.ph.i357
  %1009 = phi double [ %987, %999 ], [ %987, %1004 ], [ 0x7FF0000000000000, %.lr.ph.i357 ], [ %987, %995 ]
  %1010 = phi i32 [ 1, %999 ], [ 1, %1004 ], [ %988, %.lr.ph.i357 ], [ %988, %995 ]
  %1011 = phi i32 [ %989, %999 ], [ %989, %1004 ], [ 1, %.lr.ph.i357 ], [ %989, %995 ]
  %1012 = phi double [ %1003, %999 ], [ %1007, %1004 ], [ %991, %.lr.ph.i357 ], [ %991, %995 ]
  %1013 = phi double [ %985, %999 ], [ %992, %1004 ], [ %992, %.lr.ph.i357 ], [ %992, %995 ]
  %1014 = tail call double @llvm.fabs.f64(double %993)
  %1015 = fcmp ord double %993, 0.000000e+00
  br i1 %1015, label %1016, label %buchar_linalg_norm_c128.exit372

1016:                                             ; preds = %1008
  %1017 = fcmp une double %1014, 0x7FF0000000000000
  br i1 %1017, label %1018, label %.thread.i362

1018:                                             ; preds = %1016
  %1019 = fcmp oeq double %993, 0.000000e+00
  br i1 %1019, label %1031, label %1020

1020:                                             ; preds = %1018
  %1021 = fcmp olt double %1013, %1014
  br i1 %1021, label %1026, label %1022

1022:                                             ; preds = %1020
  %1023 = fdiv double %1014, %1013
  %1024 = fmul double %1023, %1023
  %1025 = fadd double %1012, %1024
  br label %1031

1026:                                             ; preds = %1020
  %1027 = fdiv double %1013, %1014
  %1028 = fmul double %1012, %1027
  %1029 = fmul double %1027, %1028
  %1030 = fadd double %1029, 1.000000e+00
  br label %1031

1031:                                             ; preds = %1026, %1022, %1018
  %1032 = phi i32 [ 1, %1026 ], [ 1, %1022 ], [ %1010, %1018 ]
  %1033 = phi double [ %1030, %1026 ], [ %1025, %1022 ], [ %1012, %1018 ]
  %1034 = phi double [ %1014, %1026 ], [ %1013, %1022 ], [ %1013, %1018 ]
  %1035 = add nuw nsw i64 %990, 1
  %.not36.not.i371.not.not.not.not = icmp eq i64 %1035, %979
  br i1 %.not36.not.i371.not.not.not.not, label %1041, label %.backedge.i364

.backedge.i364:                                   ; preds = %.thread.i362, %1031
  %.be.i365 = phi double [ %1034, %1031 ], [ %1013, %.thread.i362 ]
  %.be9.i366 = phi double [ %1033, %1031 ], [ %1012, %.thread.i362 ]
  %.be10.i367 = phi i64 [ %1035, %1031 ], [ %1040, %.thread.i362 ]
  %.be11.i368 = phi i32 [ %1011, %1031 ], [ 1, %.thread.i362 ]
  %.be12.i369 = phi i32 [ %1032, %1031 ], [ %1010, %.thread.i362 ]
  %.be13.i370 = phi double [ %1009, %1031 ], [ 0x7FF0000000000000, %.thread.i362 ]
  %1036 = getelementptr inbounds { double, double }, ptr %980, i64 %.be10.i367
  %1037 = load double, ptr %1036, align 8, !tbaa !48
  %1038 = tail call double @llvm.fabs.f64(double %1037)
  %1039 = fcmp uno double %1037, 0.000000e+00
  br i1 %1039, label %buchar_linalg_norm_c128.exit372, label %.lr.ph.i357, !llvm.loop !55

.thread.i362:                                     ; preds = %1016
  %1040 = add nuw nsw i64 %990, 1
  %.not.not.i363.not.not.not.not = icmp eq i64 %1040, %979
  br i1 %.not.not.i363.not.not.not.not, label %buchar_linalg_norm_c128.exit372, label %.backedge.i364

1041:                                             ; preds = %1031
  %1042 = icmp eq i32 %1011, 0
  br i1 %1042, label %1043, label %buchar_linalg_norm_c128.exit372

1043:                                             ; preds = %1041
  %1044 = tail call double @llvm.sqrt.f64(double %1033)
  %1045 = fmul double %1034, %1044
  %1046 = icmp eq i32 %1032, 0
  %1047 = select i1 %1046, double 0.000000e+00, double %1045
  br label %buchar_linalg_norm_c128.exit372

buchar_linalg_norm_c128.exit372:                  ; preds = %1008, %.backedge.i364, %.thread.i362, %buchar_linalg_norm_c128.exit353, %.preheader.i355, %1041, %1043
  %1048 = phi double [ 0.000000e+00, %buchar_linalg_norm_c128.exit353 ], [ %1009, %1041 ], [ %1047, %1043 ], [ %983, %.preheader.i355 ], [ %1038, %.backedge.i364 ], [ %1014, %1008 ], [ 0x7FF0000000000000, %.thread.i362 ]
  %1049 = fcmp oge double %1048, 1.000000e+00
  %1050 = select i1 %1049, ptr @.str.3, ptr @.str.4
  %1051 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.174, ptr noundef nonnull %1050) #26
  %putchar.i373 = tail call i32 @putchar(i32 10)
  store i64 1, ptr %13, align 8
  %1052 = call noundef nonnull align 8 dereferenceable(48) ptr @buchar_dynarray_new_shaped(i64 1, i64 16, ptr nonnull %13)
  %1053 = load ptr, ptr %1052, align 8, !tbaa !44
  store <2 x double> <double 3.000000e+00, double 4.000000e+00>, ptr %1053, align 8
  store ptr %1052, ptr @__bucle.src.6.finite, align 8
  %1054 = getelementptr inbounds nuw i8, ptr %1052, i64 40
  %1055 = load i64, ptr %1054, align 8, !tbaa !46
  %1056 = load ptr, ptr %1052, align 8, !tbaa !44
  %1057 = icmp sgt i64 %1055, 0
  br i1 %1057, label %.preheader.i374, label %buchar_linalg_norm_c128.exit391

.preheader.i374:                                  ; preds = %buchar_linalg_norm_c128.exit372
  %1058 = load double, ptr %1056, align 8, !tbaa !48
  %1059 = tail call double @llvm.fabs.f64(double %1058)
  %1060 = fcmp uno double %1058, 0.000000e+00
  br i1 %1060, label %buchar_linalg_norm_c128.exit391, label %.lr.ph.i376

.lr.ph.i376:                                      ; preds = %.preheader.i374, %.backedge.i383
  %1061 = phi double [ %1114, %.backedge.i383 ], [ %1059, %.preheader.i374 ]
  %.pn.i377 = phi ptr [ %1112, %.backedge.i383 ], [ %1056, %.preheader.i374 ]
  %1062 = phi double [ %1113, %.backedge.i383 ], [ %1058, %.preheader.i374 ]
  %1063 = phi double [ %.be13.i389, %.backedge.i383 ], [ 0.000000e+00, %.preheader.i374 ]
  %1064 = phi i32 [ %.be12.i388, %.backedge.i383 ], [ 0, %.preheader.i374 ]
  %1065 = phi i32 [ %.be11.i387, %.backedge.i383 ], [ 0, %.preheader.i374 ]
  %1066 = phi i64 [ %.be10.i386, %.backedge.i383 ], [ 0, %.preheader.i374 ]
  %1067 = phi double [ %.be9.i385, %.backedge.i383 ], [ 1.000000e+00, %.preheader.i374 ]
  %1068 = phi double [ %.be.i384, %.backedge.i383 ], [ 0.000000e+00, %.preheader.i374 ]
  %.in.i378 = getelementptr inbounds nuw i8, ptr %.pn.i377, i64 8
  %1069 = load double, ptr %.in.i378, align 8, !tbaa !48
  %1070 = fcmp une double %1061, 0x7FF0000000000000
  br i1 %1070, label %1071, label %1084

1071:                                             ; preds = %.lr.ph.i376
  %1072 = fcmp oeq double %1062, 0.000000e+00
  br i1 %1072, label %1084, label %1073

1073:                                             ; preds = %1071
  %1074 = fcmp olt double %1068, %1061
  br i1 %1074, label %1075, label %1080

1075:                                             ; preds = %1073
  %1076 = fdiv double %1068, %1061
  %1077 = fmul double %1067, %1076
  %1078 = fmul double %1076, %1077
  %1079 = fadd double %1078, 1.000000e+00
  br label %1084

1080:                                             ; preds = %1073
  %1081 = fdiv double %1061, %1068
  %1082 = fmul double %1081, %1081
  %1083 = fadd double %1067, %1082
  br label %1084

1084:                                             ; preds = %1080, %1075, %1071, %.lr.ph.i376
  %1085 = phi double [ %1063, %1075 ], [ %1063, %1080 ], [ 0x7FF0000000000000, %.lr.ph.i376 ], [ %1063, %1071 ]
  %1086 = phi i32 [ 1, %1075 ], [ 1, %1080 ], [ %1064, %.lr.ph.i376 ], [ %1064, %1071 ]
  %1087 = phi i32 [ %1065, %1075 ], [ %1065, %1080 ], [ 1, %.lr.ph.i376 ], [ %1065, %1071 ]
  %1088 = phi double [ %1079, %1075 ], [ %1083, %1080 ], [ %1067, %.lr.ph.i376 ], [ %1067, %1071 ]
  %1089 = phi double [ %1061, %1075 ], [ %1068, %1080 ], [ %1068, %.lr.ph.i376 ], [ %1068, %1071 ]
  %1090 = tail call double @llvm.fabs.f64(double %1069)
  %1091 = fcmp ord double %1069, 0.000000e+00
  br i1 %1091, label %1092, label %buchar_linalg_norm_c128.exit391

1092:                                             ; preds = %1084
  %1093 = fcmp une double %1090, 0x7FF0000000000000
  br i1 %1093, label %1094, label %.thread.i381

1094:                                             ; preds = %1092
  %1095 = fcmp oeq double %1069, 0.000000e+00
  br i1 %1095, label %1107, label %1096

1096:                                             ; preds = %1094
  %1097 = fcmp olt double %1089, %1090
  br i1 %1097, label %1102, label %1098

1098:                                             ; preds = %1096
  %1099 = fdiv double %1090, %1089
  %1100 = fmul double %1099, %1099
  %1101 = fadd double %1088, %1100
  br label %1107

1102:                                             ; preds = %1096
  %1103 = fdiv double %1089, %1090
  %1104 = fmul double %1088, %1103
  %1105 = fmul double %1103, %1104
  %1106 = fadd double %1105, 1.000000e+00
  br label %1107

1107:                                             ; preds = %1102, %1098, %1094
  %1108 = phi i32 [ 1, %1102 ], [ 1, %1098 ], [ %1086, %1094 ]
  %1109 = phi double [ %1106, %1102 ], [ %1101, %1098 ], [ %1088, %1094 ]
  %1110 = phi double [ %1090, %1102 ], [ %1089, %1098 ], [ %1089, %1094 ]
  %1111 = add nuw nsw i64 %1066, 1
  %.not36.not.i390.not.not.not.not = icmp eq i64 %1111, %1055
  br i1 %.not36.not.i390.not.not.not.not, label %1117, label %.backedge.i383

.backedge.i383:                                   ; preds = %.thread.i381, %1107
  %.be.i384 = phi double [ %1110, %1107 ], [ %1089, %.thread.i381 ]
  %.be9.i385 = phi double [ %1109, %1107 ], [ %1088, %.thread.i381 ]
  %.be10.i386 = phi i64 [ %1111, %1107 ], [ %1116, %.thread.i381 ]
  %.be11.i387 = phi i32 [ %1087, %1107 ], [ 1, %.thread.i381 ]
  %.be12.i388 = phi i32 [ %1108, %1107 ], [ %1086, %.thread.i381 ]
  %.be13.i389 = phi double [ %1085, %1107 ], [ 0x7FF0000000000000, %.thread.i381 ]
  %1112 = getelementptr inbounds { double, double }, ptr %1056, i64 %.be10.i386
  %1113 = load double, ptr %1112, align 8, !tbaa !48
  %1114 = tail call double @llvm.fabs.f64(double %1113)
  %1115 = fcmp uno double %1113, 0.000000e+00
  br i1 %1115, label %buchar_linalg_norm_c128.exit391, label %.lr.ph.i376, !llvm.loop !55

.thread.i381:                                     ; preds = %1092
  %1116 = add nuw nsw i64 %1066, 1
  %.not.not.i382.not.not.not.not = icmp eq i64 %1116, %1055
  br i1 %.not.not.i382.not.not.not.not, label %buchar_linalg_norm_c128.exit391, label %.backedge.i383

1117:                                             ; preds = %1107
  %1118 = icmp eq i32 %1087, 0
  br i1 %1118, label %1119, label %buchar_linalg_norm_c128.exit391

1119:                                             ; preds = %1117
  %1120 = tail call double @llvm.sqrt.f64(double %1109)
  %1121 = fmul double %1110, %1120
  %1122 = icmp eq i32 %1108, 0
  %1123 = select i1 %1122, double 0.000000e+00, double %1121
  br label %buchar_linalg_norm_c128.exit391

buchar_linalg_norm_c128.exit391:                  ; preds = %1084, %.backedge.i383, %.thread.i381, %buchar_linalg_norm_c128.exit372, %.preheader.i374, %1117, %1119
  %1124 = phi double [ 0.000000e+00, %buchar_linalg_norm_c128.exit372 ], [ %1085, %1117 ], [ %1123, %1119 ], [ %1059, %.preheader.i374 ], [ %1114, %.backedge.i383 ], [ %1090, %1084 ], [ 0x7FF0000000000000, %.thread.i381 ]
  %1125 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %1124) #26
  %putchar.i392 = tail call i32 @putchar(i32 10)
  %1126 = load ptr, ptr @__bucle.src.4.left, align 8
  %1127 = icmp eq ptr %1126, null
  br i1 %1127, label %bucle_arc_release.exit, label %do_release.i

do_release.i:                                     ; preds = %buchar_linalg_norm_c128.exit391
  %hdr.i = getelementptr i8, ptr %1126, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 4
  %rc1.i = add i64 %rc.i, -1
  store i64 %rc1.i, ptr %hdr.i, align 4
  %1128 = icmp eq i64 %rc1.i, 0
  br i1 %1128, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %do_release.i
  %tidp.i = getelementptr i8, ptr %1126, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %1129 = add i32 %tid.i, -1
  %1130 = icmp ult i32 %1129, 63
  br i1 %1130, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %1131 = icmp eq ptr %desc.i, null
  br i1 %1131, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %1132 = icmp eq ptr %dtor.i, null
  br i1 %1132, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %1126)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @bucle_pool_free(ptr %hdr.i)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %buchar_linalg_norm_c128.exit391, %do_release.i, %skip_dtor.i
  %1133 = load ptr, ptr @__bucle.src.5.right, align 8
  %1134 = icmp eq ptr %1133, null
  br i1 %1134, label %bucle_arc_release.exit409, label %do_release.i393

do_release.i393:                                  ; preds = %bucle_arc_release.exit
  %hdr.i394 = getelementptr i8, ptr %1133, i64 -16
  %rc.i395 = load i64, ptr %hdr.i394, align 4
  %rc1.i396 = add i64 %rc.i395, -1
  store i64 %rc1.i396, ptr %hdr.i394, align 4
  %1135 = icmp eq i64 %rc1.i396, 0
  br i1 %1135, label %do_free.i397, label %bucle_arc_release.exit409

do_free.i397:                                     ; preds = %do_release.i393
  %tidp.i398 = getelementptr i8, ptr %1133, i64 -8
  %tid.i399 = load i32, ptr %tidp.i398, align 4
  %1136 = add i32 %tid.i399, -1
  %1137 = icmp ult i32 %1136, 63
  br i1 %1137, label %lookup_desc.i401, label %skip_dtor.i400

lookup_desc.i401:                                 ; preds = %do_free.i397
  %idx.i402 = zext nneg i32 %tid.i399 to i64
  %slot.i403 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i402
  %desc.i404 = load ptr, ptr %slot.i403, align 8
  %1138 = icmp eq ptr %desc.i404, null
  br i1 %1138, label %skip_dtor.i400, label %read_dtor.i405

read_dtor.i405:                                   ; preds = %lookup_desc.i401
  %dtorp.i406 = getelementptr inbounds nuw i8, ptr %desc.i404, i64 16
  %dtor.i407 = load ptr, ptr %dtorp.i406, align 8
  %1139 = icmp eq ptr %dtor.i407, null
  br i1 %1139, label %skip_dtor.i400, label %call_dtor.i408

call_dtor.i408:                                   ; preds = %read_dtor.i405
  tail call void %dtor.i407(ptr nonnull %1133)
  br label %skip_dtor.i400

skip_dtor.i400:                                   ; preds = %call_dtor.i408, %read_dtor.i405, %lookup_desc.i401, %do_free.i397
  tail call void @bucle_pool_free(ptr %hdr.i394)
  br label %bucle_arc_release.exit409

bucle_arc_release.exit409:                        ; preds = %bucle_arc_release.exit, %do_release.i393, %skip_dtor.i400
  %1140 = load ptr, ptr @__bucle.src.11.outer_value, align 8
  %1141 = icmp eq ptr %1140, null
  br i1 %1141, label %bucle_arc_release.exit426, label %do_release.i410

do_release.i410:                                  ; preds = %bucle_arc_release.exit409
  %hdr.i411 = getelementptr i8, ptr %1140, i64 -16
  %rc.i412 = load i64, ptr %hdr.i411, align 4
  %rc1.i413 = add i64 %rc.i412, -1
  store i64 %rc1.i413, ptr %hdr.i411, align 4
  %1142 = icmp eq i64 %rc1.i413, 0
  br i1 %1142, label %do_free.i414, label %bucle_arc_release.exit426

do_free.i414:                                     ; preds = %do_release.i410
  %tidp.i415 = getelementptr i8, ptr %1140, i64 -8
  %tid.i416 = load i32, ptr %tidp.i415, align 4
  %1143 = add i32 %tid.i416, -1
  %1144 = icmp ult i32 %1143, 63
  br i1 %1144, label %lookup_desc.i418, label %skip_dtor.i417

lookup_desc.i418:                                 ; preds = %do_free.i414
  %idx.i419 = zext nneg i32 %tid.i416 to i64
  %slot.i420 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i419
  %desc.i421 = load ptr, ptr %slot.i420, align 8
  %1145 = icmp eq ptr %desc.i421, null
  br i1 %1145, label %skip_dtor.i417, label %read_dtor.i422

read_dtor.i422:                                   ; preds = %lookup_desc.i418
  %dtorp.i423 = getelementptr inbounds nuw i8, ptr %desc.i421, i64 16
  %dtor.i424 = load ptr, ptr %dtorp.i423, align 8
  %1146 = icmp eq ptr %dtor.i424, null
  br i1 %1146, label %skip_dtor.i417, label %call_dtor.i425

call_dtor.i425:                                   ; preds = %read_dtor.i422
  tail call void %dtor.i424(ptr nonnull %1140)
  br label %skip_dtor.i417

skip_dtor.i417:                                   ; preds = %call_dtor.i425, %read_dtor.i422, %lookup_desc.i418, %do_free.i414
  tail call void @bucle_pool_free(ptr %hdr.i411)
  br label %bucle_arc_release.exit426

bucle_arc_release.exit426:                        ; preds = %bucle_arc_release.exit409, %do_release.i410, %skip_dtor.i417
  %1147 = load ptr, ptr @__bucle.src.12.matrix_value, align 8
  %1148 = icmp eq ptr %1147, null
  br i1 %1148, label %bucle_arc_release.exit443, label %do_release.i427

do_release.i427:                                  ; preds = %bucle_arc_release.exit426
  %hdr.i428 = getelementptr i8, ptr %1147, i64 -16
  %rc.i429 = load i64, ptr %hdr.i428, align 4
  %rc1.i430 = add i64 %rc.i429, -1
  store i64 %rc1.i430, ptr %hdr.i428, align 4
  %1149 = icmp eq i64 %rc1.i430, 0
  br i1 %1149, label %do_free.i431, label %bucle_arc_release.exit443

do_free.i431:                                     ; preds = %do_release.i427
  %tidp.i432 = getelementptr i8, ptr %1147, i64 -8
  %tid.i433 = load i32, ptr %tidp.i432, align 4
  %1150 = add i32 %tid.i433, -1
  %1151 = icmp ult i32 %1150, 63
  br i1 %1151, label %lookup_desc.i435, label %skip_dtor.i434

lookup_desc.i435:                                 ; preds = %do_free.i431
  %idx.i436 = zext nneg i32 %tid.i433 to i64
  %slot.i437 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i436
  %desc.i438 = load ptr, ptr %slot.i437, align 8
  %1152 = icmp eq ptr %desc.i438, null
  br i1 %1152, label %skip_dtor.i434, label %read_dtor.i439

read_dtor.i439:                                   ; preds = %lookup_desc.i435
  %dtorp.i440 = getelementptr inbounds nuw i8, ptr %desc.i438, i64 16
  %dtor.i441 = load ptr, ptr %dtorp.i440, align 8
  %1153 = icmp eq ptr %dtor.i441, null
  br i1 %1153, label %skip_dtor.i434, label %call_dtor.i442

call_dtor.i442:                                   ; preds = %read_dtor.i439
  tail call void %dtor.i441(ptr nonnull %1147)
  br label %skip_dtor.i434

skip_dtor.i434:                                   ; preds = %call_dtor.i442, %read_dtor.i439, %lookup_desc.i435, %do_free.i431
  tail call void @bucle_pool_free(ptr %hdr.i428)
  br label %bucle_arc_release.exit443

bucle_arc_release.exit443:                        ; preds = %bucle_arc_release.exit426, %do_release.i427, %skip_dtor.i434
  %1154 = load ptr, ptr @__bucle.src.10.transposed, align 8
  %1155 = icmp eq ptr %1154, null
  br i1 %1155, label %bucle_arc_release.exit460, label %do_release.i444

do_release.i444:                                  ; preds = %bucle_arc_release.exit443
  %hdr.i445 = getelementptr i8, ptr %1154, i64 -16
  %rc.i446 = load i64, ptr %hdr.i445, align 4
  %rc1.i447 = add i64 %rc.i446, -1
  store i64 %rc1.i447, ptr %hdr.i445, align 4
  %1156 = icmp eq i64 %rc1.i447, 0
  br i1 %1156, label %do_free.i448, label %bucle_arc_release.exit460

do_free.i448:                                     ; preds = %do_release.i444
  %tidp.i449 = getelementptr i8, ptr %1154, i64 -8
  %tid.i450 = load i32, ptr %tidp.i449, align 4
  %1157 = add i32 %tid.i450, -1
  %1158 = icmp ult i32 %1157, 63
  br i1 %1158, label %lookup_desc.i452, label %skip_dtor.i451

lookup_desc.i452:                                 ; preds = %do_free.i448
  %idx.i453 = zext nneg i32 %tid.i450 to i64
  %slot.i454 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i453
  %desc.i455 = load ptr, ptr %slot.i454, align 8
  %1159 = icmp eq ptr %desc.i455, null
  br i1 %1159, label %skip_dtor.i451, label %read_dtor.i456

read_dtor.i456:                                   ; preds = %lookup_desc.i452
  %dtorp.i457 = getelementptr inbounds nuw i8, ptr %desc.i455, i64 16
  %dtor.i458 = load ptr, ptr %dtorp.i457, align 8
  %1160 = icmp eq ptr %dtor.i458, null
  br i1 %1160, label %skip_dtor.i451, label %call_dtor.i459

call_dtor.i459:                                   ; preds = %read_dtor.i456
  tail call void %dtor.i458(ptr nonnull %1154)
  br label %skip_dtor.i451

skip_dtor.i451:                                   ; preds = %call_dtor.i459, %read_dtor.i456, %lookup_desc.i452, %do_free.i448
  tail call void @bucle_pool_free(ptr %hdr.i445)
  br label %bucle_arc_release.exit460

bucle_arc_release.exit460:                        ; preds = %bucle_arc_release.exit443, %do_release.i444, %skip_dtor.i451
  %1161 = load ptr, ptr @__bucle.src.9.adjointed, align 8
  %1162 = icmp eq ptr %1161, null
  br i1 %1162, label %bucle_arc_release.exit477, label %do_release.i461

do_release.i461:                                  ; preds = %bucle_arc_release.exit460
  %hdr.i462 = getelementptr i8, ptr %1161, i64 -16
  %rc.i463 = load i64, ptr %hdr.i462, align 4
  %rc1.i464 = add i64 %rc.i463, -1
  store i64 %rc1.i464, ptr %hdr.i462, align 4
  %1163 = icmp eq i64 %rc1.i464, 0
  br i1 %1163, label %do_free.i465, label %bucle_arc_release.exit477

do_free.i465:                                     ; preds = %do_release.i461
  %tidp.i466 = getelementptr i8, ptr %1161, i64 -8
  %tid.i467 = load i32, ptr %tidp.i466, align 4
  %1164 = add i32 %tid.i467, -1
  %1165 = icmp ult i32 %1164, 63
  br i1 %1165, label %lookup_desc.i469, label %skip_dtor.i468

lookup_desc.i469:                                 ; preds = %do_free.i465
  %idx.i470 = zext nneg i32 %tid.i467 to i64
  %slot.i471 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i470
  %desc.i472 = load ptr, ptr %slot.i471, align 8
  %1166 = icmp eq ptr %desc.i472, null
  br i1 %1166, label %skip_dtor.i468, label %read_dtor.i473

read_dtor.i473:                                   ; preds = %lookup_desc.i469
  %dtorp.i474 = getelementptr inbounds nuw i8, ptr %desc.i472, i64 16
  %dtor.i475 = load ptr, ptr %dtorp.i474, align 8
  %1167 = icmp eq ptr %dtor.i475, null
  br i1 %1167, label %skip_dtor.i468, label %call_dtor.i476

call_dtor.i476:                                   ; preds = %read_dtor.i473
  tail call void %dtor.i475(ptr nonnull %1161)
  br label %skip_dtor.i468

skip_dtor.i468:                                   ; preds = %call_dtor.i476, %read_dtor.i473, %lookup_desc.i469, %do_free.i465
  tail call void @bucle_pool_free(ptr %hdr.i462)
  br label %bucle_arc_release.exit477

bucle_arc_release.exit477:                        ; preds = %bucle_arc_release.exit460, %do_release.i461, %skip_dtor.i468
  %1168 = load ptr, ptr @__bucle.src.8.integers, align 8
  %1169 = icmp eq ptr %1168, null
  br i1 %1169, label %bucle_arc_release.exit494, label %do_release.i478

do_release.i478:                                  ; preds = %bucle_arc_release.exit477
  %hdr.i479 = getelementptr i8, ptr %1168, i64 -16
  %rc.i480 = load i64, ptr %hdr.i479, align 4
  %rc1.i481 = add i64 %rc.i480, -1
  store i64 %rc1.i481, ptr %hdr.i479, align 4
  %1170 = icmp eq i64 %rc1.i481, 0
  br i1 %1170, label %do_free.i482, label %bucle_arc_release.exit494

do_free.i482:                                     ; preds = %do_release.i478
  %tidp.i483 = getelementptr i8, ptr %1168, i64 -8
  %tid.i484 = load i32, ptr %tidp.i483, align 4
  %1171 = add i32 %tid.i484, -1
  %1172 = icmp ult i32 %1171, 63
  br i1 %1172, label %lookup_desc.i486, label %skip_dtor.i485

lookup_desc.i486:                                 ; preds = %do_free.i482
  %idx.i487 = zext nneg i32 %tid.i484 to i64
  %slot.i488 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i487
  %desc.i489 = load ptr, ptr %slot.i488, align 8
  %1173 = icmp eq ptr %desc.i489, null
  br i1 %1173, label %skip_dtor.i485, label %read_dtor.i490

read_dtor.i490:                                   ; preds = %lookup_desc.i486
  %dtorp.i491 = getelementptr inbounds nuw i8, ptr %desc.i489, i64 16
  %dtor.i492 = load ptr, ptr %dtorp.i491, align 8
  %1174 = icmp eq ptr %dtor.i492, null
  br i1 %1174, label %skip_dtor.i485, label %call_dtor.i493

call_dtor.i493:                                   ; preds = %read_dtor.i490
  tail call void %dtor.i492(ptr nonnull %1168)
  br label %skip_dtor.i485

skip_dtor.i485:                                   ; preds = %call_dtor.i493, %read_dtor.i490, %lookup_desc.i486, %do_free.i482
  tail call void @bucle_pool_free(ptr %hdr.i479)
  br label %bucle_arc_release.exit494

bucle_arc_release.exit494:                        ; preds = %bucle_arc_release.exit477, %do_release.i478, %skip_dtor.i485
  %1175 = load ptr, ptr @__bucle.src.12.mixed_vector, align 8
  %1176 = icmp eq ptr %1175, null
  br i1 %1176, label %bucle_arc_release.exit511, label %do_release.i495

do_release.i495:                                  ; preds = %bucle_arc_release.exit494
  %hdr.i496 = getelementptr i8, ptr %1175, i64 -16
  %rc.i497 = load i64, ptr %hdr.i496, align 4
  %rc1.i498 = add i64 %rc.i497, -1
  store i64 %rc1.i498, ptr %hdr.i496, align 4
  %1177 = icmp eq i64 %rc1.i498, 0
  br i1 %1177, label %do_free.i499, label %bucle_arc_release.exit511

do_free.i499:                                     ; preds = %do_release.i495
  %tidp.i500 = getelementptr i8, ptr %1175, i64 -8
  %tid.i501 = load i32, ptr %tidp.i500, align 4
  %1178 = add i32 %tid.i501, -1
  %1179 = icmp ult i32 %1178, 63
  br i1 %1179, label %lookup_desc.i503, label %skip_dtor.i502

lookup_desc.i503:                                 ; preds = %do_free.i499
  %idx.i504 = zext nneg i32 %tid.i501 to i64
  %slot.i505 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i504
  %desc.i506 = load ptr, ptr %slot.i505, align 8
  %1180 = icmp eq ptr %desc.i506, null
  br i1 %1180, label %skip_dtor.i502, label %read_dtor.i507

read_dtor.i507:                                   ; preds = %lookup_desc.i503
  %dtorp.i508 = getelementptr inbounds nuw i8, ptr %desc.i506, i64 16
  %dtor.i509 = load ptr, ptr %dtorp.i508, align 8
  %1181 = icmp eq ptr %dtor.i509, null
  br i1 %1181, label %skip_dtor.i502, label %call_dtor.i510

call_dtor.i510:                                   ; preds = %read_dtor.i507
  tail call void %dtor.i509(ptr nonnull %1175)
  br label %skip_dtor.i502

skip_dtor.i502:                                   ; preds = %call_dtor.i510, %read_dtor.i507, %lookup_desc.i503, %do_free.i499
  tail call void @bucle_pool_free(ptr %hdr.i496)
  br label %bucle_arc_release.exit511

bucle_arc_release.exit511:                        ; preds = %bucle_arc_release.exit494, %do_release.i495, %skip_dtor.i502
  %1182 = load ptr, ptr @__bucle.src.12.mixed_matrix, align 8
  %1183 = icmp eq ptr %1182, null
  br i1 %1183, label %bucle_arc_release.exit528, label %do_release.i512

do_release.i512:                                  ; preds = %bucle_arc_release.exit511
  %hdr.i513 = getelementptr i8, ptr %1182, i64 -16
  %rc.i514 = load i64, ptr %hdr.i513, align 4
  %rc1.i515 = add i64 %rc.i514, -1
  store i64 %rc1.i515, ptr %hdr.i513, align 4
  %1184 = icmp eq i64 %rc1.i515, 0
  br i1 %1184, label %do_free.i516, label %bucle_arc_release.exit528

do_free.i516:                                     ; preds = %do_release.i512
  %tidp.i517 = getelementptr i8, ptr %1182, i64 -8
  %tid.i518 = load i32, ptr %tidp.i517, align 4
  %1185 = add i32 %tid.i518, -1
  %1186 = icmp ult i32 %1185, 63
  br i1 %1186, label %lookup_desc.i520, label %skip_dtor.i519

lookup_desc.i520:                                 ; preds = %do_free.i516
  %idx.i521 = zext nneg i32 %tid.i518 to i64
  %slot.i522 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i521
  %desc.i523 = load ptr, ptr %slot.i522, align 8
  %1187 = icmp eq ptr %desc.i523, null
  br i1 %1187, label %skip_dtor.i519, label %read_dtor.i524

read_dtor.i524:                                   ; preds = %lookup_desc.i520
  %dtorp.i525 = getelementptr inbounds nuw i8, ptr %desc.i523, i64 16
  %dtor.i526 = load ptr, ptr %dtorp.i525, align 8
  %1188 = icmp eq ptr %dtor.i526, null
  br i1 %1188, label %skip_dtor.i519, label %call_dtor.i527

call_dtor.i527:                                   ; preds = %read_dtor.i524
  tail call void %dtor.i526(ptr nonnull %1182)
  br label %skip_dtor.i519

skip_dtor.i519:                                   ; preds = %call_dtor.i527, %read_dtor.i524, %lookup_desc.i520, %do_free.i516
  tail call void @bucle_pool_free(ptr %hdr.i513)
  br label %bucle_arc_release.exit528

bucle_arc_release.exit528:                        ; preds = %bucle_arc_release.exit511, %do_release.i512, %skip_dtor.i519
  %1189 = load ptr, ptr @__bucle.src.13.vector_matrix, align 8
  %1190 = icmp eq ptr %1189, null
  br i1 %1190, label %bucle_arc_release.exit545, label %do_release.i529

do_release.i529:                                  ; preds = %bucle_arc_release.exit528
  %hdr.i530 = getelementptr i8, ptr %1189, i64 -16
  %rc.i531 = load i64, ptr %hdr.i530, align 4
  %rc1.i532 = add i64 %rc.i531, -1
  store i64 %rc1.i532, ptr %hdr.i530, align 4
  %1191 = icmp eq i64 %rc1.i532, 0
  br i1 %1191, label %do_free.i533, label %bucle_arc_release.exit545

do_free.i533:                                     ; preds = %do_release.i529
  %tidp.i534 = getelementptr i8, ptr %1189, i64 -8
  %tid.i535 = load i32, ptr %tidp.i534, align 4
  %1192 = add i32 %tid.i535, -1
  %1193 = icmp ult i32 %1192, 63
  br i1 %1193, label %lookup_desc.i537, label %skip_dtor.i536

lookup_desc.i537:                                 ; preds = %do_free.i533
  %idx.i538 = zext nneg i32 %tid.i535 to i64
  %slot.i539 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i538
  %desc.i540 = load ptr, ptr %slot.i539, align 8
  %1194 = icmp eq ptr %desc.i540, null
  br i1 %1194, label %skip_dtor.i536, label %read_dtor.i541

read_dtor.i541:                                   ; preds = %lookup_desc.i537
  %dtorp.i542 = getelementptr inbounds nuw i8, ptr %desc.i540, i64 16
  %dtor.i543 = load ptr, ptr %dtorp.i542, align 8
  %1195 = icmp eq ptr %dtor.i543, null
  br i1 %1195, label %skip_dtor.i536, label %call_dtor.i544

call_dtor.i544:                                   ; preds = %read_dtor.i541
  tail call void %dtor.i543(ptr nonnull %1189)
  br label %skip_dtor.i536

skip_dtor.i536:                                   ; preds = %call_dtor.i544, %read_dtor.i541, %lookup_desc.i537, %do_free.i533
  tail call void @bucle_pool_free(ptr %hdr.i530)
  br label %bucle_arc_release.exit545

bucle_arc_release.exit545:                        ; preds = %bucle_arc_release.exit528, %do_release.i529, %skip_dtor.i536
  %1196 = load ptr, ptr @__bucle.src.17.infinity_then_nan, align 8
  %1197 = icmp eq ptr %1196, null
  br i1 %1197, label %bucle_arc_release.exit562, label %do_release.i546

do_release.i546:                                  ; preds = %bucle_arc_release.exit545
  %hdr.i547 = getelementptr i8, ptr %1196, i64 -16
  %rc.i548 = load i64, ptr %hdr.i547, align 4
  %rc1.i549 = add i64 %rc.i548, -1
  store i64 %rc1.i549, ptr %hdr.i547, align 4
  %1198 = icmp eq i64 %rc1.i549, 0
  br i1 %1198, label %do_free.i550, label %bucle_arc_release.exit562

do_free.i550:                                     ; preds = %do_release.i546
  %tidp.i551 = getelementptr i8, ptr %1196, i64 -8
  %tid.i552 = load i32, ptr %tidp.i551, align 4
  %1199 = add i32 %tid.i552, -1
  %1200 = icmp ult i32 %1199, 63
  br i1 %1200, label %lookup_desc.i554, label %skip_dtor.i553

lookup_desc.i554:                                 ; preds = %do_free.i550
  %idx.i555 = zext nneg i32 %tid.i552 to i64
  %slot.i556 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i555
  %desc.i557 = load ptr, ptr %slot.i556, align 8
  %1201 = icmp eq ptr %desc.i557, null
  br i1 %1201, label %skip_dtor.i553, label %read_dtor.i558

read_dtor.i558:                                   ; preds = %lookup_desc.i554
  %dtorp.i559 = getelementptr inbounds nuw i8, ptr %desc.i557, i64 16
  %dtor.i560 = load ptr, ptr %dtorp.i559, align 8
  %1202 = icmp eq ptr %dtor.i560, null
  br i1 %1202, label %skip_dtor.i553, label %call_dtor.i561

call_dtor.i561:                                   ; preds = %read_dtor.i558
  tail call void %dtor.i560(ptr nonnull %1196)
  br label %skip_dtor.i553

skip_dtor.i553:                                   ; preds = %call_dtor.i561, %read_dtor.i558, %lookup_desc.i554, %do_free.i550
  tail call void @bucle_pool_free(ptr %hdr.i547)
  br label %bucle_arc_release.exit562

bucle_arc_release.exit562:                        ; preds = %bucle_arc_release.exit545, %do_release.i546, %skip_dtor.i553
  %1203 = load ptr, ptr @__bucle.src.17.nan_then_infinity, align 8
  %1204 = icmp eq ptr %1203, null
  br i1 %1204, label %bucle_arc_release.exit579, label %do_release.i563

do_release.i563:                                  ; preds = %bucle_arc_release.exit562
  %hdr.i564 = getelementptr i8, ptr %1203, i64 -16
  %rc.i565 = load i64, ptr %hdr.i564, align 4
  %rc1.i566 = add i64 %rc.i565, -1
  store i64 %rc1.i566, ptr %hdr.i564, align 4
  %1205 = icmp eq i64 %rc1.i566, 0
  br i1 %1205, label %do_free.i567, label %bucle_arc_release.exit579

do_free.i567:                                     ; preds = %do_release.i563
  %tidp.i568 = getelementptr i8, ptr %1203, i64 -8
  %tid.i569 = load i32, ptr %tidp.i568, align 4
  %1206 = add i32 %tid.i569, -1
  %1207 = icmp ult i32 %1206, 63
  br i1 %1207, label %lookup_desc.i571, label %skip_dtor.i570

lookup_desc.i571:                                 ; preds = %do_free.i567
  %idx.i572 = zext nneg i32 %tid.i569 to i64
  %slot.i573 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i572
  %desc.i574 = load ptr, ptr %slot.i573, align 8
  %1208 = icmp eq ptr %desc.i574, null
  br i1 %1208, label %skip_dtor.i570, label %read_dtor.i575

read_dtor.i575:                                   ; preds = %lookup_desc.i571
  %dtorp.i576 = getelementptr inbounds nuw i8, ptr %desc.i574, i64 16
  %dtor.i577 = load ptr, ptr %dtorp.i576, align 8
  %1209 = icmp eq ptr %dtor.i577, null
  br i1 %1209, label %skip_dtor.i570, label %call_dtor.i578

call_dtor.i578:                                   ; preds = %read_dtor.i575
  tail call void %dtor.i577(ptr nonnull %1203)
  br label %skip_dtor.i570

skip_dtor.i570:                                   ; preds = %call_dtor.i578, %read_dtor.i575, %lookup_desc.i571, %do_free.i567
  tail call void @bucle_pool_free(ptr %hdr.i564)
  br label %bucle_arc_release.exit579

bucle_arc_release.exit579:                        ; preds = %bucle_arc_release.exit562, %do_release.i563, %skip_dtor.i570
  %1210 = load ptr, ptr @__bucle.src.12.one_infinity, align 8
  %1211 = icmp eq ptr %1210, null
  br i1 %1211, label %bucle_arc_release.exit596, label %do_release.i580

do_release.i580:                                  ; preds = %bucle_arc_release.exit579
  %hdr.i581 = getelementptr i8, ptr %1210, i64 -16
  %rc.i582 = load i64, ptr %hdr.i581, align 4
  %rc1.i583 = add i64 %rc.i582, -1
  store i64 %rc1.i583, ptr %hdr.i581, align 4
  %1212 = icmp eq i64 %rc1.i583, 0
  br i1 %1212, label %do_free.i584, label %bucle_arc_release.exit596

do_free.i584:                                     ; preds = %do_release.i580
  %tidp.i585 = getelementptr i8, ptr %1210, i64 -8
  %tid.i586 = load i32, ptr %tidp.i585, align 4
  %1213 = add i32 %tid.i586, -1
  %1214 = icmp ult i32 %1213, 63
  br i1 %1214, label %lookup_desc.i588, label %skip_dtor.i587

lookup_desc.i588:                                 ; preds = %do_free.i584
  %idx.i589 = zext nneg i32 %tid.i586 to i64
  %slot.i590 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i589
  %desc.i591 = load ptr, ptr %slot.i590, align 8
  %1215 = icmp eq ptr %desc.i591, null
  br i1 %1215, label %skip_dtor.i587, label %read_dtor.i592

read_dtor.i592:                                   ; preds = %lookup_desc.i588
  %dtorp.i593 = getelementptr inbounds nuw i8, ptr %desc.i591, i64 16
  %dtor.i594 = load ptr, ptr %dtorp.i593, align 8
  %1216 = icmp eq ptr %dtor.i594, null
  br i1 %1216, label %skip_dtor.i587, label %call_dtor.i595

call_dtor.i595:                                   ; preds = %read_dtor.i592
  tail call void %dtor.i594(ptr nonnull %1210)
  br label %skip_dtor.i587

skip_dtor.i587:                                   ; preds = %call_dtor.i595, %read_dtor.i592, %lookup_desc.i588, %do_free.i584
  tail call void @bucle_pool_free(ptr %hdr.i581)
  br label %bucle_arc_release.exit596

bucle_arc_release.exit596:                        ; preds = %bucle_arc_release.exit579, %do_release.i580, %skip_dtor.i587
  %1217 = load ptr, ptr @__bucle.src.6.finite, align 8
  %1218 = icmp eq ptr %1217, null
  br i1 %1218, label %bucle_arc_release.exit613, label %do_release.i597

do_release.i597:                                  ; preds = %bucle_arc_release.exit596
  %hdr.i598 = getelementptr i8, ptr %1217, i64 -16
  %rc.i599 = load i64, ptr %hdr.i598, align 4
  %rc1.i600 = add i64 %rc.i599, -1
  store i64 %rc1.i600, ptr %hdr.i598, align 4
  %1219 = icmp eq i64 %rc1.i600, 0
  br i1 %1219, label %do_free.i601, label %bucle_arc_release.exit613

do_free.i601:                                     ; preds = %do_release.i597
  %tidp.i602 = getelementptr i8, ptr %1217, i64 -8
  %tid.i603 = load i32, ptr %tidp.i602, align 4
  %1220 = add i32 %tid.i603, -1
  %1221 = icmp ult i32 %1220, 63
  br i1 %1221, label %lookup_desc.i605, label %skip_dtor.i604

lookup_desc.i605:                                 ; preds = %do_free.i601
  %idx.i606 = zext nneg i32 %tid.i603 to i64
  %slot.i607 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i606
  %desc.i608 = load ptr, ptr %slot.i607, align 8
  %1222 = icmp eq ptr %desc.i608, null
  br i1 %1222, label %skip_dtor.i604, label %read_dtor.i609

read_dtor.i609:                                   ; preds = %lookup_desc.i605
  %dtorp.i610 = getelementptr inbounds nuw i8, ptr %desc.i608, i64 16
  %dtor.i611 = load ptr, ptr %dtorp.i610, align 8
  %1223 = icmp eq ptr %dtor.i611, null
  br i1 %1223, label %skip_dtor.i604, label %call_dtor.i612

call_dtor.i612:                                   ; preds = %read_dtor.i609
  tail call void %dtor.i611(ptr nonnull %1217)
  br label %skip_dtor.i604

skip_dtor.i604:                                   ; preds = %call_dtor.i612, %read_dtor.i609, %lookup_desc.i605, %do_free.i601
  tail call void @bucle_pool_free(ptr %hdr.i598)
  br label %bucle_arc_release.exit613

bucle_arc_release.exit613:                        ; preds = %bucle_arc_release.exit596, %do_release.i597, %skip_dtor.i604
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

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_f64_noeol(double noundef %0) local_unnamed_addr #3 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %0) #26
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_bool_noeol(i1 noundef zeroext %0) local_unnamed_addr #3 {
  %2 = select i1 %0, ptr @.str.3, ptr @.str.4
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.174, ptr noundef nonnull %2) #26
  ret void
}

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #4

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @buchar_linalg_extent_error(ptr noundef %0, ptr noundef %1, i64 noundef %2, i64 noundef %3) local_unnamed_addr #5 {
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.174, ptr noundef nonnull @.str.2.172) #26
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.174, ptr noundef %0) #26
  %7 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.174, ptr noundef nonnull @.str.17) #26
  %8 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.174, ptr noundef %1) #26
  %9 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.174, ptr noundef nonnull @.str.18) #26
  %10 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.131, i64 noundef %3) #26
  %11 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.174, ptr noundef nonnull @.str.19) #26
  %12 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.131, i64 noundef %2) #26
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
  br i1 %42, label %43, label %14, !llvm.loop !81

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
  br i1 %58, label %.loopexit, label %49, !llvm.loop !82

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
  store i64 5498700876338124098, ptr %18, align 8, !tbaa !84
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
  %9 = load i64, ptr %8, align 8, !tbaa !65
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
  br i1 %23, label %5, label %.preheader15, !llvm.loop !87

.preheader15:                                     ; preds = %3, %20
  %24 = phi i64 [ %21, %20 ], [ 1, %3 ]
  %25 = phi i64 [ %22, %20 ], [ 0, %3 ]
  %26 = phi i32 [ %15, %20 ], [ 0, %3 ]
  %27 = getelementptr inbounds nuw i64, ptr %2, i64 %25
  %28 = load i64, ptr %27, align 8, !tbaa !65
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
  br i1 %.not.not.not, label %.loopexit14, label %.preheader, !llvm.loop !88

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
  store i64 5498700876338124098, ptr %85, align 8, !tbaa !84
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
  %101 = load <2 x i64>, ptr %99, align 8, !tbaa !65
  %102 = load <2 x i64>, ptr %100, align 8, !tbaa !65
  %103 = getelementptr inbounds nuw i64, ptr %93, i64 %98
  %104 = getelementptr inbounds nuw i8, ptr %103, i64 16
  store <2 x i64> %101, ptr %103, align 8, !tbaa !46
  store <2 x i64> %102, ptr %104, align 8, !tbaa !46
  %105 = add nuw nsw i64 %98, 4
  %106 = icmp eq i64 %105, %96
  br i1 %106, label %107, label %97, !llvm.loop !90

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
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 8 %scevgep, ptr align 8 %scevgep78, i64 %112, i1 false), !tbaa !92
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
define internal fastcc void @buchar_dynarray_oob(i64 noundef %0, i64 noundef %1) unnamed_addr #5 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.174, ptr noundef nonnull @.str.2.48) #26
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.131, i64 noundef %0) #26
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.174, ptr noundef nonnull @.str.3.49) #26
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.131, i64 noundef %1) #26
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #27
  unreachable
}

; Function Attrs: nofree nounwind uwtable
define dso_local ptr @buchar_dynarray_addr1(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #3 {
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
define dso_local ptr @buchar_dynarray_addr2(ptr noundef readonly captures(none) %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #3 {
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
  store <2 x double> %15, ptr %16, align 8, !tbaa !48
  %17 = add nuw nsw i64 %12, 1
  %18 = icmp eq i64 %17, %5
  br i1 %18, label %.loopexit4, label %11, !llvm.loop !64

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
  %25 = load double, ptr %24, align 8, !tbaa !48
  %26 = getelementptr inbounds nuw i8, ptr %24, i64 8
  %27 = load double, ptr %26, align 8, !tbaa !48
  br label %35

28:                                               ; preds = %19
  %29 = getelementptr inbounds double, ptr %1, i64 %22
  %30 = load double, ptr %29, align 8, !tbaa !48, !noalias !93
  br label %35

31:                                               ; preds = %19
  %32 = getelementptr inbounds i64, ptr %1, i64 %22
  %33 = load i64, ptr %32, align 8, !tbaa !65, !noalias !93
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
  %40 = load <2 x double>, ptr %39, align 8, !tbaa !48
  br label %50

41:                                               ; preds = %35
  %42 = getelementptr inbounds nuw double, ptr %3, i64 %20
  %43 = load double, ptr %42, align 8, !tbaa !48, !noalias !96
  %44 = insertelement <2 x double> <double poison, double 0.000000e+00>, double %43, i64 0
  br label %50

45:                                               ; preds = %35
  %46 = getelementptr inbounds nuw i64, ptr %3, i64 %20
  %47 = load i64, ptr %46, align 8, !tbaa !65, !noalias !96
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
  br i1 %64, label %.loopexit, label %19, !llvm.loop !70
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
  br i1 %22, label %.loopexit6, label %13, !llvm.loop !71

.loopexit:                                        ; preds = %59, %19
  %23 = phi <2 x double> [ zeroinitializer, %19 ], [ %71, %59 ]
  %24 = getelementptr { double, double }, ptr %18, i64 %20
  store <2 x double> %23, ptr %24, align 8, !tbaa !48
  %25 = add nuw nsw i64 %20, 1
  %26 = icmp eq i64 %25, %7
  br i1 %26, label %.loopexit5, label %19, !llvm.loop !72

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
  %32 = load double, ptr %31, align 8, !tbaa !48
  %33 = getelementptr inbounds nuw i8, ptr %31, i64 8
  %34 = load double, ptr %33, align 8, !tbaa !48
  br label %42

35:                                               ; preds = %.preheader
  %36 = getelementptr inbounds double, ptr %1, i64 %29
  %37 = load double, ptr %36, align 8, !tbaa !48, !noalias !99
  br label %42

38:                                               ; preds = %.preheader
  %39 = getelementptr inbounds i64, ptr %1, i64 %29
  %40 = load i64, ptr %39, align 8, !tbaa !65, !noalias !99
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
  %49 = load <2 x double>, ptr %48, align 8, !tbaa !48
  br label %59

50:                                               ; preds = %42
  %51 = getelementptr inbounds double, ptr %3, i64 %46
  %52 = load double, ptr %51, align 8, !tbaa !48, !noalias !102
  %53 = insertelement <2 x double> <double poison, double 0.000000e+00>, double %52, i64 0
  br label %59

54:                                               ; preds = %42
  %55 = getelementptr inbounds i64, ptr %3, i64 %46
  %56 = load i64, ptr %55, align 8, !tbaa !65, !noalias !102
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
  br i1 %73, label %.loopexit, label %.preheader, !llvm.loop !76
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
  %21 = load double, ptr %20, align 8, !tbaa !48, !noalias !105
  br label %26

22:                                               ; preds = %.preheader
  %23 = getelementptr inbounds i64, ptr %1, i64 %13
  %24 = load i64, ptr %23, align 8, !tbaa !65, !noalias !105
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
  %37 = load double, ptr %36, align 8, !tbaa !48, !noalias !108
  br label %42

38:                                               ; preds = %26
  %39 = getelementptr inbounds i64, ptr %4, i64 %29
  %40 = load i64, ptr %39, align 8, !tbaa !65, !noalias !108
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
  br i1 %55, label %.loopexit, label %.preheader, !llvm.loop !50
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: read) uwtable
define dso_local double @buchar_linalg_norm_c128(ptr noundef readonly captures(none) %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #19 {
  %4 = icmp sgt i64 %2, 0
  br i1 %4, label %.preheader, label %.thread8

.preheader:                                       ; preds = %3
  %5 = load double, ptr %0, align 8, !tbaa !48
  %6 = tail call double @llvm.fabs.f64(double %5)
  %7 = fcmp uno double %5, 0.000000e+00
  br i1 %7, label %.thread8, label %.lr.ph

.lr.ph:                                           ; preds = %.preheader, %.backedge
  %8 = phi double [ %62, %.backedge ], [ %6, %.preheader ]
  %.pn = phi ptr [ %60, %.backedge ], [ %0, %.preheader ]
  %9 = phi double [ %61, %.backedge ], [ %5, %.preheader ]
  %10 = phi double [ %.be13, %.backedge ], [ 0.000000e+00, %.preheader ]
  %11 = phi i32 [ %.be12, %.backedge ], [ 0, %.preheader ]
  %12 = phi i32 [ %.be11, %.backedge ], [ 0, %.preheader ]
  %13 = phi i64 [ %.be10, %.backedge ], [ 0, %.preheader ]
  %14 = phi double [ %.be9, %.backedge ], [ 1.000000e+00, %.preheader ]
  %15 = phi double [ %.be, %.backedge ], [ 0.000000e+00, %.preheader ]
  %.in = getelementptr inbounds nuw i8, ptr %.pn, i64 8
  %16 = load double, ptr %.in, align 8, !tbaa !48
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
  br i1 %38, label %39, label %.thread8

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
  %.not36.not.not = icmp eq i64 %58, %2
  br i1 %.not36.not.not, label %65, label %.backedge

.backedge:                                        ; preds = %54, %.thread
  %.be = phi double [ %57, %54 ], [ %36, %.thread ]
  %.be9 = phi double [ %56, %54 ], [ %35, %.thread ]
  %.be10 = phi i64 [ %58, %54 ], [ %64, %.thread ]
  %.be11 = phi i32 [ %34, %54 ], [ 1, %.thread ]
  %.be12 = phi i32 [ %55, %54 ], [ %33, %.thread ]
  %.be13 = phi double [ %32, %54 ], [ 0x7FF0000000000000, %.thread ]
  %59 = mul i64 %.be10, %1
  %60 = getelementptr inbounds { double, double }, ptr %0, i64 %59
  %61 = load double, ptr %60, align 8, !tbaa !48
  %62 = tail call double @llvm.fabs.f64(double %61)
  %63 = fcmp uno double %61, 0.000000e+00
  br i1 %63, label %.thread8, label %.lr.ph, !llvm.loop !55

.thread:                                          ; preds = %39
  %64 = add nuw nsw i64 %13, 1
  %.not.not.not = icmp eq i64 %64, %2
  br i1 %.not.not.not, label %.thread8, label %.backedge

65:                                               ; preds = %54
  %66 = icmp eq i32 %34, 0
  br i1 %66, label %67, label %.thread8

67:                                               ; preds = %65
  %68 = tail call double @llvm.sqrt.f64(double %56)
  %69 = fmul double %57, %68
  %70 = icmp eq i32 %55, 0
  %71 = select i1 %70, double 0.000000e+00, double %69
  br label %.thread8

.thread8:                                         ; preds = %31, %.backedge, %.thread, %.preheader, %67, %3, %65
  %72 = phi double [ 0.000000e+00, %3 ], [ %32, %65 ], [ %71, %67 ], [ %6, %.preheader ], [ 0x7FF0000000000000, %.thread ], [ %37, %31 ], [ %62, %.backedge ]
  ret double %72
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
  br i1 %23, label %.loopexit4, label %13, !llvm.loop !56

24:                                               ; preds = %15, %51
  %25 = phi i64 [ 0, %15 ], [ %61, %51 ]
  %26 = getelementptr { double, double }, ptr %17, i64 %25
  switch i64 %3, label %32 [
    i64 2, label %27
    i64 1, label %30
  ]

27:                                               ; preds = %24
  %28 = load double, ptr %20, align 8, !tbaa !48
  %29 = load double, ptr %21, align 8, !tbaa !48
  br label %35

30:                                               ; preds = %24
  %31 = load double, ptr %19, align 8, !tbaa !48, !noalias !111
  br label %35

32:                                               ; preds = %24
  %33 = load i64, ptr %19, align 8, !tbaa !65, !noalias !111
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
  %41 = load double, ptr %40, align 8, !tbaa !48
  %42 = getelementptr inbounds nuw i8, ptr %40, i64 8
  %43 = load double, ptr %42, align 8, !tbaa !48
  br label %51

44:                                               ; preds = %35
  %45 = getelementptr inbounds double, ptr %4, i64 %38
  %46 = load double, ptr %45, align 8, !tbaa !48, !noalias !114
  br label %51

47:                                               ; preds = %35
  %48 = getelementptr inbounds i64, ptr %4, i64 %38
  %49 = load i64, ptr %48, align 8, !tbaa !65, !noalias !114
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
  store double %56, ptr %26, align 8, !tbaa !48
  %60 = getelementptr inbounds nuw i8, ptr %26, i64 8
  store double %59, ptr %60, align 8, !tbaa !48
  %61 = add nuw nsw i64 %25, 1
  %62 = icmp eq i64 %61, %8
  br i1 %62, label %.loopexit, label %24, !llvm.loop !57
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
  %27 = load double, ptr %25, align 8, !tbaa !48
  %28 = getelementptr inbounds nuw i8, ptr %25, i64 8
  %29 = load double, ptr %28, align 8, !tbaa !48
  %30 = fneg double %29
  store double %27, ptr %24, align 8, !tbaa !48
  %31 = getelementptr inbounds nuw i8, ptr %24, i64 8
  store double %30, ptr %31, align 8, !tbaa !48
  br label %33

32:                                               ; preds = %23
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %24, ptr noundef nonnull align 8 dereferenceable(16) %25, i64 16, i1 false), !tbaa.struct !61
  br label %33

33:                                               ; preds = %22, %32, %26, %16
  %34 = add nuw nsw i64 %17, 1
  %35 = icmp eq i64 %34, %3
  br i1 %35, label %.loopexit, label %16, !llvm.loop !62

.preheader:                                       ; preds = %19, %60
  %36 = phi i64 [ %61, %60 ], [ 0, %19 ]
  %37 = getelementptr { double, double }, ptr %21, i64 %36
  %38 = mul i64 %36, %3
  %39 = getelementptr { double, double }, ptr %18, i64 %38
  br i1 %9, label %55, label %40

40:                                               ; preds = %.preheader
  %41 = load double, ptr %39, align 8, !tbaa !48
  %42 = getelementptr inbounds nuw i8, ptr %39, i64 8
  %43 = load double, ptr %42, align 8, !tbaa !48
  %44 = fneg double %43
  store double %41, ptr %37, align 8, !tbaa !48
  %45 = getelementptr inbounds nuw i8, ptr %37, i64 8
  store double %44, ptr %45, align 8, !tbaa !48
  %46 = or disjoint i64 %36, 1
  %47 = getelementptr { double, double }, ptr %21, i64 %46
  %48 = mul i64 %46, %3
  %49 = getelementptr { double, double }, ptr %18, i64 %48
  %50 = load double, ptr %49, align 8, !tbaa !48
  %51 = getelementptr inbounds nuw i8, ptr %49, i64 8
  %52 = load double, ptr %51, align 8, !tbaa !48
  %53 = fneg double %52
  store double %50, ptr %47, align 8, !tbaa !48
  %54 = getelementptr inbounds nuw i8, ptr %47, i64 8
  store double %53, ptr %54, align 8, !tbaa !48
  br label %60

55:                                               ; preds = %.preheader
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %37, ptr noundef nonnull align 8 dereferenceable(16) %39, i64 16, i1 false), !tbaa.struct !61
  %56 = or disjoint i64 %36, 1
  %57 = getelementptr { double, double }, ptr %21, i64 %56
  %58 = mul i64 %56, %3
  %59 = getelementptr { double, double }, ptr %18, i64 %58
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %57, ptr noundef nonnull align 8 dereferenceable(16) %59, i64 16, i1 false), !tbaa.struct !61
  br label %60

60:                                               ; preds = %55, %40
  %61 = add nuw i64 %36, 2
  %62 = icmp eq i64 %61, %12
  br i1 %62, label %22, label %.preheader, !llvm.loop !63
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #5 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.174, ptr noundef nonnull @.str.125) #26
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.174, ptr noundef %0) #26
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.183)
  tail call void @exit(i32 noundef 1) #27
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #5 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.174, ptr noundef nonnull @.str.2.172) #26
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.174, ptr noundef %0) #26
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.174, ptr noundef nonnull @.str.3.128) #26
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.131, i64 noundef %1) #26
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.184)
  tail call void @exit(i32 noundef 1) #27
  unreachable
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias ptr @bucle_pool_malloc(i64 noundef %0) local_unnamed_addr #20 {
  %2 = icmp ult i64 %0, 257
  br i1 %2, label %3, label %87

3:                                                ; preds = %1
  %4 = add nuw nsw i64 %0, 15
  %5 = lshr i64 %4, 4
  %6 = tail call range(i64 0, 17) i64 @llvm.umax.i64(i64 %5, i64 1)
  %7 = shl nuw nsw i64 %6, 4
  %8 = add nuw nsw i64 %7, 16
  %9 = getelementptr inbounds nuw ptr, ptr @pool_current_page, i64 %6
  %10 = load ptr, ptr %9, align 8, !tbaa !117
  %11 = icmp eq ptr %10, null
  br i1 %11, label %25, label %12

12:                                               ; preds = %3
  %13 = getelementptr inbounds nuw i8, ptr %10, i64 16
  %14 = load ptr, ptr %13, align 8, !tbaa !118
  %15 = icmp eq ptr %14, null
  br i1 %15, label %16, label %71

16:                                               ; preds = %12
  %17 = getelementptr inbounds nuw i8, ptr %10, i64 32
  %18 = load ptr, ptr %17, align 8, !tbaa !122
  %19 = getelementptr inbounds nuw i8, ptr %10, i64 24
  %20 = load ptr, ptr %19, align 8, !tbaa !123
  %21 = ptrtoint ptr %18 to i64
  %22 = ptrtoint ptr %20 to i64
  %23 = sub i64 %21, %22
  %24 = icmp ult i64 %23, %8
  br i1 %24, label %25, label %76

25:                                               ; preds = %16, %3
  %26 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %6
  %27 = load ptr, ptr %26, align 8, !tbaa !117
  %28 = icmp eq ptr %27, null
  br i1 %28, label %44, label %29

29:                                               ; preds = %25
  %30 = getelementptr inbounds nuw i8, ptr %27, i64 8
  %31 = load ptr, ptr %30, align 8, !tbaa !124
  %32 = icmp eq ptr %31, null
  %33 = load ptr, ptr %27, align 8, !tbaa !125
  br i1 %32, label %35, label %34

34:                                               ; preds = %29
  store ptr %33, ptr %31, align 8, !tbaa !125
  br label %40

35:                                               ; preds = %29
  %36 = getelementptr inbounds nuw i8, ptr %27, i64 44
  %37 = load i32, ptr %36, align 4, !tbaa !126
  %38 = zext i32 %37 to i64
  %39 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %38
  store ptr %33, ptr %39, align 8, !tbaa !117
  br label %40

40:                                               ; preds = %35, %34
  %41 = icmp eq ptr %33, null
  br i1 %41, label %66, label %42

42:                                               ; preds = %40
  %43 = getelementptr inbounds nuw i8, ptr %33, i64 8
  store ptr %31, ptr %43, align 8, !tbaa !124
  br label %66

44:                                               ; preds = %25
  %45 = load ptr, ptr @pool_empty_pages, align 8, !tbaa !117
  %46 = icmp eq ptr %45, null
  br i1 %46, label %51, label %47

47:                                               ; preds = %44
  %48 = load ptr, ptr %45, align 8, !tbaa !125
  store ptr %48, ptr @pool_empty_pages, align 8, !tbaa !117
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
  store ptr %55, ptr %56, align 8, !tbaa !122
  br label %57

57:                                               ; preds = %47, %54
  %58 = phi ptr [ %45, %47 ], [ %52, %54 ]
  %59 = getelementptr inbounds nuw i8, ptr %58, i64 48
  store i32 0, ptr %59, align 8, !tbaa !127
  %60 = trunc nuw nsw i64 %6 to i32
  %61 = getelementptr inbounds nuw i8, ptr %58, i64 44
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %58, i8 0, i64 16, i1 false)
  store i32 %60, ptr %61, align 4, !tbaa !126
  %62 = getelementptr inbounds nuw i8, ptr %58, i64 16
  store ptr null, ptr %62, align 8, !tbaa !118
  %63 = getelementptr inbounds nuw i8, ptr %58, i64 64
  %64 = getelementptr inbounds nuw i8, ptr %58, i64 24
  store ptr %63, ptr %64, align 8, !tbaa !123
  %65 = getelementptr inbounds nuw i8, ptr %58, i64 40
  store i32 0, ptr %65, align 8, !tbaa !128
  store ptr %58, ptr %9, align 8, !tbaa !117
  br label %76

66:                                               ; preds = %42, %40
  %67 = getelementptr inbounds nuw i8, ptr %27, i64 48
  store i32 0, ptr %67, align 8, !tbaa !127
  %68 = getelementptr inbounds nuw i8, ptr %27, i64 16
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %27, i8 0, i64 16, i1 false)
  %69 = load ptr, ptr %68, align 8, !tbaa !118
  store ptr %27, ptr %9, align 8, !tbaa !117
  %70 = icmp eq ptr %69, null
  br i1 %70, label %._crit_edge, label %71

._crit_edge:                                      ; preds = %66
  %.phi.trans.insert = getelementptr inbounds nuw i8, ptr %27, i64 24
  %.pre = load ptr, ptr %.phi.trans.insert, align 8, !tbaa !123
  br label %76

71:                                               ; preds = %12, %66
  %72 = phi ptr [ %27, %66 ], [ %10, %12 ]
  %73 = phi ptr [ %69, %66 ], [ %14, %12 ]
  %74 = getelementptr inbounds nuw i8, ptr %72, i64 16
  %75 = load ptr, ptr %73, align 8, !tbaa !129
  store ptr %75, ptr %74, align 8, !tbaa !118
  br label %81

76:                                               ; preds = %._crit_edge, %16, %57
  %77 = phi ptr [ %63, %57 ], [ %.pre, %._crit_edge ], [ %20, %16 ]
  %78 = phi ptr [ %58, %57 ], [ %27, %._crit_edge ], [ %10, %16 ]
  %79 = getelementptr inbounds nuw i8, ptr %78, i64 24
  %80 = getelementptr inbounds nuw i8, ptr %77, i64 %8
  store ptr %80, ptr %79, align 8, !tbaa !123
  br label %81

81:                                               ; preds = %76, %71
  %82 = phi ptr [ %72, %71 ], [ %78, %76 ]
  %83 = phi ptr [ %73, %71 ], [ %77, %76 ]
  %84 = getelementptr inbounds nuw i8, ptr %82, i64 40
  %85 = load i32, ptr %84, align 8, !tbaa !128
  %86 = add i32 %85, 1
  store i32 %86, ptr %84, align 8, !tbaa !128
  store ptr %82, ptr %83, align 8, !tbaa !131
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
  store ptr null, ptr %91, align 8, !tbaa !131
  br label %94

94:                                               ; preds = %81, %93
  %95 = phi ptr [ %91, %93 ], [ %83, %81 ]
  %96 = getelementptr inbounds nuw i8, ptr %95, i64 8
  store i64 5498700876338124098, ptr %96, align 8, !tbaa !84
  %97 = getelementptr inbounds nuw i8, ptr %95, i64 16
  br label %98

98:                                               ; preds = %94, %51, %89, %87
  %99 = phi ptr [ null, %87 ], [ null, %89 ], [ null, %51 ], [ %97, %94 ]
  ret ptr %99
}

; Function Attrs: nounwind allockind("free") uwtable
define dso_local void @bucle_pool_free(ptr allocptr noundef %0) local_unnamed_addr #21 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %64, label %3

3:                                                ; preds = %1
  %4 = getelementptr inbounds i8, ptr %0, i64 -8
  %5 = load i64, ptr %4, align 8, !tbaa !84
  %6 = icmp eq i64 %5, 5498700876338124098
  br i1 %6, label %8, label %7, !prof !132

7:                                                ; preds = %3
  tail call fastcc void @pool_foreign_block(ptr noundef nonnull @.str.170) #30
  unreachable

8:                                                ; preds = %3
  %9 = getelementptr inbounds i8, ptr %0, i64 -16
  %10 = load ptr, ptr %9, align 8, !tbaa !131
  %11 = icmp eq ptr %10, null
  br i1 %11, label %12, label %13

12:                                               ; preds = %8
  tail call void @free(ptr noundef nonnull %9)
  br label %64

13:                                               ; preds = %8
  %14 = getelementptr inbounds nuw i8, ptr %10, i64 16
  %15 = load ptr, ptr %14, align 8, !tbaa !118
  store ptr %15, ptr %9, align 8, !tbaa !129
  store ptr %9, ptr %14, align 8, !tbaa !118
  %16 = getelementptr inbounds nuw i8, ptr %10, i64 40
  %17 = load i32, ptr %16, align 8, !tbaa !128
  %18 = add i32 %17, -1
  store i32 %18, ptr %16, align 8, !tbaa !128
  %19 = getelementptr inbounds nuw i8, ptr %10, i64 44
  %20 = load i32, ptr %19, align 4, !tbaa !126
  %21 = zext i32 %20 to i64
  %22 = getelementptr inbounds nuw ptr, ptr @pool_current_page, i64 %21
  %23 = load ptr, ptr %22, align 8, !tbaa !117
  %24 = icmp eq ptr %10, %23
  %25 = icmp eq i32 %18, 0
  br i1 %24, label %26, label %30

26:                                               ; preds = %13
  br i1 %25, label %27, label %64

27:                                               ; preds = %26
  store ptr null, ptr %14, align 8, !tbaa !118
  %28 = getelementptr inbounds nuw i8, ptr %10, i64 64
  %29 = getelementptr inbounds nuw i8, ptr %10, i64 24
  store ptr %28, ptr %29, align 8, !tbaa !123
  store i32 0, ptr %16, align 8, !tbaa !128
  br label %64

30:                                               ; preds = %13
  %31 = getelementptr inbounds nuw i8, ptr %10, i64 48
  %32 = load i32, ptr %31, align 8, !tbaa !127
  %33 = icmp eq i32 %32, 0
  br i1 %25, label %34, label %55

34:                                               ; preds = %30
  br i1 %33, label %48, label %35

35:                                               ; preds = %34
  %36 = getelementptr inbounds nuw i8, ptr %10, i64 8
  %37 = load ptr, ptr %36, align 8, !tbaa !124
  %38 = icmp eq ptr %37, null
  %39 = load ptr, ptr %10, align 8, !tbaa !125
  br i1 %38, label %41, label %40

40:                                               ; preds = %35
  store ptr %39, ptr %37, align 8, !tbaa !125
  br label %43

41:                                               ; preds = %35
  %42 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %21
  store ptr %39, ptr %42, align 8, !tbaa !117
  br label %43

43:                                               ; preds = %41, %40
  %44 = icmp eq ptr %39, null
  br i1 %44, label %47, label %45

45:                                               ; preds = %43
  %46 = getelementptr inbounds nuw i8, ptr %39, i64 8
  store ptr %37, ptr %46, align 8, !tbaa !124
  br label %47

47:                                               ; preds = %43, %45
  store i32 0, ptr %31, align 8, !tbaa !127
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
  %53 = load ptr, ptr @pool_empty_pages, align 8, !tbaa !117
  store ptr %53, ptr %10, align 8, !tbaa !125
  store ptr %10, ptr @pool_empty_pages, align 8, !tbaa !117
  %54 = add nuw nsw i32 %49, 1
  store i32 %54, ptr @pool_empty_count, align 4, !tbaa !31
  br label %64

55:                                               ; preds = %30
  br i1 %33, label %56, label %64

56:                                               ; preds = %55
  %57 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %21
  %58 = load ptr, ptr %57, align 8, !tbaa !117
  %59 = getelementptr inbounds nuw i8, ptr %10, i64 8
  store ptr null, ptr %59, align 8, !tbaa !124
  store ptr %58, ptr %10, align 8, !tbaa !125
  %60 = icmp eq ptr %58, null
  br i1 %60, label %63, label %61

61:                                               ; preds = %56
  %62 = getelementptr inbounds nuw i8, ptr %58, i64 8
  store ptr %10, ptr %62, align 8, !tbaa !124
  br label %63

63:                                               ; preds = %56, %61
  store ptr %10, ptr %57, align 8, !tbaa !117
  store i32 1, ptr %31, align 8, !tbaa !127
  br label %64

64:                                               ; preds = %12, %55, %63, %26, %27, %52, %51, %1
  ret void
}

; Function Attrs: cold nofree noinline noreturn nounwind optsize uwtable
define internal fastcc void @pool_foreign_block(ptr noundef %0) unnamed_addr #22 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.174, ptr noundef nonnull @.str.2.172) #26
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.174, ptr noundef %0) #26
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.185)
  tail call void @exit(i32 noundef 1) #27
  unreachable
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias ptr @bucle_pool_calloc(i64 noundef %0, i64 noundef %1) local_unnamed_addr #23 {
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
  store i64 5498700876338124098, ptr %21, align 8, !tbaa !84
  %22 = getelementptr inbounds nuw i8, ptr %18, i64 16
  br label %23

23:                                               ; preds = %13, %10, %14, %16, %20, %4
  %24 = phi ptr [ null, %4 ], [ null, %14 ], [ null, %10 ], [ %11, %13 ], [ %22, %20 ], [ null, %16 ]
  ret ptr %24
}

; Function Attrs: nounwind allockind("realloc") allocsize(1) uwtable
define dso_local noalias ptr @bucle_pool_realloc(ptr allocptr noundef %0, i64 noundef %1) local_unnamed_addr #24 {
  %3 = icmp eq ptr %0, null
  br i1 %3, label %4, label %6

4:                                                ; preds = %2
  %5 = tail call ptr @bucle_pool_malloc(i64 noundef %1)
  br label %36

6:                                                ; preds = %2
  %7 = getelementptr inbounds i8, ptr %0, i64 -8
  %8 = load i64, ptr %7, align 8, !tbaa !84
  %9 = icmp eq i64 %8, 5498700876338124098
  br i1 %9, label %11, label %10, !prof !132

10:                                               ; preds = %6
  tail call fastcc void @pool_foreign_block(ptr noundef nonnull @.str.1.171) #30
  unreachable

11:                                               ; preds = %6
  %12 = getelementptr inbounds i8, ptr %0, i64 -16
  %13 = icmp eq i64 %1, 0
  br i1 %13, label %14, label %15

14:                                               ; preds = %11
  tail call void @bucle_pool_free(ptr noundef nonnull %0)
  br label %36

15:                                               ; preds = %11
  %16 = load ptr, ptr %12, align 8, !tbaa !131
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
  %28 = load i32, ptr %27, align 4, !tbaa !126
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
attributes #19 = { nofree norecurse nosync nounwind memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #20 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(readwrite, target_mem0: none, target_mem1: none) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #21 = { nounwind allockind("free") uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #22 = { cold nofree noinline noreturn nounwind optsize uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #23 = { mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(readwrite, target_mem0: none, target_mem1: none) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #24 = { nounwind allockind("realloc") allocsize(1) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #25 = { nofree nounwind }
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
!50 = distinct !{!50, !51, !52, !53, !54}
!51 = !{!"llvm.loop.mustprogress"}
!52 = !{!"llvm.loop.vectorize.width", i32 1}
!53 = !{!"llvm.loop.interleave.count", i32 1}
!54 = !{!"llvm.loop.unroll.runtime.disable"}
!55 = distinct !{!55, !51, !52, !53, !54}
!56 = distinct !{!56, !51, !52, !53, !54}
!57 = distinct !{!57, !51, !52, !53, !54}
!58 = !{}
!59 = !{i64 56}
!60 = !{i64 8}
!61 = !{i64 0, i64 8, !48, i64 8, i64 8, !48}
!62 = distinct !{!62, !51, !52, !53, !54}
!63 = distinct !{!63, !51, !52, !53, !54}
!64 = distinct !{!64, !51, !52, !53, !54}
!65 = !{!66, !66, i64 0}
!66 = !{!"long long", !33, i64 0}
!67 = !{!68}
!68 = distinct !{!68, !69, !"buchar_linalg_load_number: argument 0"}
!69 = distinct !{!69, !"buchar_linalg_load_number"}
!70 = distinct !{!70, !51, !52, !53, !54}
!71 = distinct !{!71, !51, !52, !53, !54}
!72 = distinct !{!72, !51, !52, !53, !54}
!73 = !{!74}
!74 = distinct !{!74, !75, !"buchar_linalg_load_number: argument 0"}
!75 = distinct !{!75, !"buchar_linalg_load_number"}
!76 = distinct !{!76, !51, !52, !53, !54}
!77 = !{i64 48}
!78 = !{!79}
!79 = distinct !{!79, !80, !"buchar_linalg_load_number: argument 0"}
!80 = distinct !{!80, !"buchar_linalg_load_number"}
!81 = distinct !{!81, !51, !52, !53, !54}
!82 = distinct !{!82, !83, !52, !53}
!83 = !{!"llvm.loop.unroll.disable"}
!84 = !{!85, !66, i64 8}
!85 = !{!"PoolHeader", !86, i64 0, !66, i64 8}
!86 = !{!"p1 _ZTS8PoolPage", !45, i64 0}
!87 = distinct !{!87, !51, !52, !53, !54}
!88 = distinct !{!88, !51, !89, !52, !53, !54}
!89 = !{!"llvm.loop.peeled.count", i32 1}
!90 = distinct !{!90, !51, !91, !54}
!91 = !{!"llvm.loop.isvectorized", i32 1}
!92 = !{!33, !33, i64 0}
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
!117 = !{!86, !86, i64 0}
!118 = !{!119, !120, i64 16}
!119 = !{!"PoolPage", !86, i64 0, !86, i64 8, !120, i64 16, !121, i64 24, !121, i64 32, !32, i64 40, !32, i64 44, !32, i64 48}
!120 = !{!"p1 _ZTS8PoolFree", !45, i64 0}
!121 = !{!"p1 omnipotent char", !45, i64 0}
!122 = !{!119, !121, i64 32}
!123 = !{!119, !121, i64 24}
!124 = !{!119, !86, i64 8}
!125 = !{!119, !86, i64 0}
!126 = !{!119, !32, i64 44}
!127 = !{!119, !32, i64 48}
!128 = !{!119, !32, i64 40}
!129 = !{!130, !120, i64 0}
!130 = !{!"PoolFree", !120, i64 0}
!131 = !{!85, !86, i64 0}
!132 = !{!"branch_weights", !"expected", i32 2000, i32 1}
