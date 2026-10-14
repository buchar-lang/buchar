; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }
%struct.bucle_rt_workspace = type { i32, i32, [16 x %struct.bucle_rt_ws_block] }
%struct.bucle_rt_ws_block = type { ptr, i32 }

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@__bucle.src.13.complex_build = local_unnamed_addr global ptr null
@__bucle.src.14.complex_matrix = local_unnamed_addr global ptr null
@__bucle.src.13.integer_build = local_unnamed_addr global ptr null
@__bucle.src.14.integer_matrix = local_unnamed_addr global ptr null
@__bucle.src.14.integer_vector = local_unnamed_addr global ptr null
@__bucle.src.14.complex_vector = local_unnamed_addr global ptr null
@__bucle.src.15.complex_product = local_unnamed_addr global ptr null
@__bucle.src.13.mixed_product = local_unnamed_addr global ptr null
@__bucle.src.5.added = local_unnamed_addr global ptr null
@__bucle.src.10.subtracted = local_unnamed_addr global ptr null
@__bucle.src.10.multiplied = local_unnamed_addr global ptr null
@__bucle.src.6.scaled = local_unnamed_addr global ptr null
@__bucle.src.7.divided = local_unnamed_addr global ptr null
@__bucle.src.10.transposed = local_unnamed_addr global ptr null
@__bucle.src.9.adjointed = local_unnamed_addr global ptr null
@__bucle.src.12.product_into = local_unnamed_addr global ptr null
@__bucle.src.14.transpose_into = local_unnamed_addr global ptr null
@.str.lit.209 = private unnamed_addr constant [15 x i8] c"vector operand\00", align 1
@.str.lit.314 = private unnamed_addr constant [2 x i8] c"+\00", align 1
@.str.lit.338 = private unnamed_addr constant [22 x i8] c"right operand columns\00", align 1
@.str.lit.366 = private unnamed_addr constant [2 x i8] c"-\00", align 1
@.str.lit.387 = private unnamed_addr constant [19 x i8] c"right operand rows\00", align 1
@.str.lit.532 = private unnamed_addr constant [2 x i8] c"*\00", align 1
@.str.lit.573 = private unnamed_addr constant [2 x i8] c"/\00", align 1
@.str.lit.650 = private unnamed_addr constant [10 x i8] c"transpose\00", align 1
@.str.lit.683 = private unnamed_addr constant [8 x i8] c"adjoint\00", align 1
@.str.lit.755 = private unnamed_addr constant [10 x i8] c"spmv_into\00", align 1
@.str.lit.831 = private unnamed_addr constant [8 x i8] c"operand\00", align 1
@.str.lit.838 = private unnamed_addr constant [12 x i8] c"destination\00", align 1
@.str.lit.844 = private unnamed_addr constant [20 x i8] c"spmv_transpose_into\00", align 1
@.str.17 = private unnamed_addr constant [3 x i8] c"' \00", align 1
@.str.18 = private unnamed_addr constant [9 x i8] c" length \00", align 1
@.str.19 = private unnamed_addr constant [37 x i8] c" does not match the required length \00", align 1
@.str.22 = private unnamed_addr constant [38 x i8] c"ran out of memory building the result\00", align 1
@.str.23 = private unnamed_addr constant [19 x i8] c"rejected its input\00", align 1
@.str.24 = private unnamed_addr constant [26 x i8] c"found the matrix singular\00", align 1
@.str.25 = private unnamed_addr constant [39 x i8] c"found the matrix not positive definite\00", align 1
@.str.26 = private unnamed_addr constant [11 x i8] c"broke down\00", align 1
@.str.27 = private unnamed_addr constant [28 x i8] c"reached its iteration limit\00", align 1
@.str.28 = private unnamed_addr constant [20 x i8] c"failed with status \00", align 1
@.str.29 = private unnamed_addr constant [5 x i8] c" at \00", align 1
@.str.30 = private unnamed_addr constant [21 x i8] c"sparsematrix index [\00", align 1
@.str.31 = private unnamed_addr constant [3 x i8] c", \00", align 1
@.str.33 = private unnamed_addr constant [26 x i8] c"sparsematrix .update at [\00", align 1
@.str.1.41 = private unnamed_addr constant [3 x i8] c"%g\00", align 1
@.str.2.42 = private unnamed_addr constant [4 x i8] c"%+g\00", align 1
@kBucharDynArrayTypeId = internal unnamed_addr global i32 0, align 4
@kBucharDynArrayDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str.46, i64 40, ptr @buchar_dynarray_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str.46 = private unnamed_addr constant [9 x i8] c"dynarray\00", align 1
@.str.2.48 = private unnamed_addr constant [16 x i8] c"dynarray index \00", align 1
@.str.3.49 = private unnamed_addr constant [19 x i8] c" out of range [0, \00", align 1
@kBucharSparseArrayTypeId = internal unnamed_addr global i32 0, align 4
@kBucharSparseArrayDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str.80, i64 56, ptr @buchar_sparsearray_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str.80 = private unnamed_addr constant [12 x i8] c"sparsearray\00", align 1
@.str.1.81 = private unnamed_addr constant [16 x i8] c"sparsearray.add\00", align 1
@kBucharSparseMatrixTypeId = internal unnamed_addr global i32 0, align 4
@kBucharSparseMatrixDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str.2.82, i64 56, ptr @buchar_sparsematrix_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str.2.82 = private unnamed_addr constant [13 x i8] c"sparsematrix\00", align 1
@.str.114 = private unnamed_addr constant [34 x i8] c"runtime error: out of memory in '\00", align 1
@.str.2.116 = private unnamed_addr constant [17 x i8] c"runtime error: '\00", align 1
@.str.3.117 = private unnamed_addr constant [15 x i8] c"' cannot hold \00", align 1
@.str.6.120 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@kBucharStringTypeId = internal unnamed_addr global i32 0, align 4
@kBucharStringDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str.125, i64 24, ptr @buchar_string_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str.125 = private unnamed_addr constant [7 x i8] c"string\00", align 1
@.str.12.137 = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat
@.bucle_arc_site = private unnamed_addr constant [18 x i8] c"ARC type registry\00", align 1
@str = private unnamed_addr constant [42 x i8] c"' source and destination must not overlap\00", align 1
@str.158 = private unnamed_addr constant [15 x i8] c"] out of range\00", align 1
@str.159 = private unnamed_addr constant [61 x i8] c"]: no stored entry there; a finalised matrix cannot gain one\00", align 1
@str.160 = private unnamed_addr constant [52 x i8] c"sparse coordinate outside the declared matrix shape\00", align 1
@str.161 = private unnamed_addr constant [2 x i8] c")\00", align 1
@str.162 = private unnamed_addr constant [2 x i8] c"'\00", align 1
@str.163 = private unnamed_addr constant [10 x i8] c" elements\00", align 1

; Function Attrs: uwtable
define noundef i64 @main() local_unnamed_addr #0 {
entry:
  store ptr null, ptr @__bucle.src.13.complex_build, align 8
  %0 = alloca [2 x i64], align 8
  %1 = alloca { double, double }, align 16
  %2 = alloca [2 x i64], align 8
  %3 = alloca { double, double }, align 16
  %4 = alloca [2 x i64], align 8
  %5 = alloca { double, double }, align 16
  store ptr null, ptr @__bucle.src.14.complex_matrix, align 8
  store ptr null, ptr @__bucle.src.13.integer_build, align 8
  %6 = alloca [2 x i64], align 8
  %7 = alloca i64, align 8
  %8 = alloca [2 x i64], align 8
  %9 = alloca i64, align 8
  %10 = alloca [2 x i64], align 8
  %11 = alloca i64, align 8
  store ptr null, ptr @__bucle.src.14.integer_matrix, align 8
  store ptr null, ptr @__bucle.src.14.integer_vector, align 8
  %12 = alloca i64, align 8
  store ptr null, ptr @__bucle.src.14.complex_vector, align 8
  %13 = alloca i64, align 8
  store ptr null, ptr @__bucle.src.15.complex_product, align 8
  %14 = alloca i64, align 8
  store ptr null, ptr @__bucle.src.13.mixed_product, align 8
  %15 = alloca i64, align 8
  store ptr null, ptr @__bucle.src.5.added, align 8
  %16 = alloca { i32, i64 }, align 8
  %17 = alloca ptr, align 8
  %18 = alloca ptr, align 8
  %19 = alloca ptr, align 8
  %20 = alloca i64, align 8
  store ptr null, ptr @__bucle.src.10.subtracted, align 8
  %21 = alloca { i32, i64 }, align 8
  %22 = alloca ptr, align 8
  %23 = alloca ptr, align 8
  %24 = alloca ptr, align 8
  %25 = alloca i64, align 8
  store ptr null, ptr @__bucle.src.10.multiplied, align 8
  %26 = alloca { i32, i64 }, align 8
  %27 = alloca ptr, align 8
  %28 = alloca ptr, align 8
  %29 = alloca ptr, align 8
  %30 = alloca i64, align 8
  %31 = alloca { double, double }, align 8
  %32 = alloca { double, double }, align 8
  %33 = alloca { double, double }, align 8
  %34 = alloca { double, double }, align 8
  %35 = alloca { double, double }, align 8
  %36 = alloca { double, double }, align 8
  %37 = alloca { double, double }, align 8
  store ptr null, ptr @__bucle.src.6.scaled, align 8
  %38 = alloca { i32, i64 }, align 8
  %39 = alloca ptr, align 8
  %40 = alloca ptr, align 8
  %41 = alloca ptr, align 8
  %42 = alloca i64, align 8
  store ptr null, ptr @__bucle.src.7.divided, align 8
  %43 = alloca { i32, i64 }, align 8
  %44 = alloca ptr, align 8
  %45 = alloca ptr, align 8
  %46 = alloca ptr, align 8
  %47 = alloca i64, align 8
  %48 = alloca { double, double }, align 8
  %49 = alloca { double, double }, align 8
  %50 = alloca { double, double }, align 8
  %51 = alloca { double, double }, align 8
  store ptr null, ptr @__bucle.src.10.transposed, align 8
  %52 = alloca { i32, i64 }, align 8
  %53 = alloca ptr, align 8
  %54 = alloca ptr, align 8
  %55 = alloca ptr, align 8
  %56 = alloca i64, align 8
  store ptr null, ptr @__bucle.src.9.adjointed, align 8
  %57 = alloca { i32, i64 }, align 8
  %58 = alloca ptr, align 8
  %59 = alloca ptr, align 8
  %60 = alloca ptr, align 8
  %61 = alloca i64, align 8
  %62 = alloca { double, double }, align 8
  %63 = alloca { double, double }, align 8
  store ptr null, ptr @__bucle.src.12.product_into, align 8
  %64 = alloca i64, align 8
  store ptr null, ptr @__bucle.src.14.transpose_into, align 8
  %65 = alloca i64, align 8
  %66 = tail call ptr @buchar_sparsearray_new(i64 2, i64 16)
  %67 = getelementptr inbounds nuw i8, ptr %66, i64 16
  %68 = load ptr, ptr %67, align 8, !tbaa !26
  store i64 2, ptr %68, align 8, !tbaa !31
  %69 = getelementptr inbounds nuw i8, ptr %68, i64 8
  store i64 2, ptr %69, align 8, !tbaa !31
  store ptr %66, ptr @__bucle.src.13.complex_build, align 8
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %0, i8 0, i64 16, i1 false)
  store <2 x double> splat (double 1.000000e+00), ptr %1, align 16
  call void @buchar_sparsearray_add(ptr nonnull %66, ptr nonnull %0, ptr nonnull %1)
  %70 = load ptr, ptr @__bucle.src.13.complex_build, align 8
  store i64 0, ptr %2, align 8
  %71 = getelementptr inbounds nuw i8, ptr %2, i64 8
  store i64 1, ptr %71, align 8
  store <2 x double> <double 3.000000e+00, double 2.000000e+00>, ptr %3, align 16
  call void @buchar_sparsearray_add(ptr %70, ptr nonnull %2, ptr nonnull %3)
  %72 = load ptr, ptr @__bucle.src.13.complex_build, align 8
  store i64 1, ptr %4, align 8
  %73 = getelementptr inbounds nuw i8, ptr %4, i64 8
  store i64 1, ptr %73, align 8
  store <2 x double> <double 2.000000e+00, double -1.000000e+00>, ptr %5, align 16
  call void @buchar_sparsearray_add(ptr %72, ptr nonnull %4, ptr nonnull %5)
  %74 = load ptr, ptr @__bucle.src.13.complex_build, align 8
  %75 = getelementptr inbounds nuw i8, ptr %74, i64 32
  %76 = load i64, ptr %75, align 8, !tbaa !32
  %77 = tail call fastcc ptr @buchar_sparsematrix_new(i64 noundef 2, i64 noundef 2, i64 noundef 16)
  %78 = icmp eq i64 %76, 0
  br i1 %78, label %buchar_sparsematrix_finalize.specialized.1.exit, label %79

79:                                               ; preds = %entry
  %80 = load ptr, ptr %74, align 8, !tbaa !33
  %81 = load ptr, ptr %77, align 8, !tbaa !34
  %82 = icmp sgt i64 %76, 0
  br i1 %82, label %.preheader6.i, label %.loopexit7.i

.preheader6.i:                                    ; preds = %79, %95
  %83 = phi i64 [ %100, %95 ], [ 0, %79 ]
  %84 = shl i64 %83, 4
  %85 = getelementptr inbounds i8, ptr %80, i64 %84
  %86 = load i64, ptr %85, align 8, !tbaa !31
  %87 = icmp sgt i64 %86, -1
  br i1 %87, label %88, label %94

88:                                               ; preds = %.preheader6.i
  %89 = getelementptr i8, ptr %85, i64 8
  %90 = load i64, ptr %89, align 8, !tbaa !31
  %91 = icmp samesign ult i64 %86, 2
  %92 = icmp ult i64 %90, 2
  %93 = select i1 %91, i1 %92, i1 false
  br i1 %93, label %95, label %94

94:                                               ; preds = %88, %.preheader6.i
  tail call void @buchar_sparse_coord_error() #32
  unreachable

95:                                               ; preds = %88
  %96 = getelementptr i64, ptr %81, i64 %86
  %97 = getelementptr i8, ptr %96, i64 8
  %98 = load i64, ptr %97, align 8, !tbaa !31
  %99 = add i64 %98, 1
  store i64 %99, ptr %97, align 8, !tbaa !31
  %100 = add nuw nsw i64 %83, 1
  %101 = icmp eq i64 %100, %76
  br i1 %101, label %.loopexit7.i, label %.preheader6.i, !llvm.loop !36

.loopexit7.i:                                     ; preds = %95, %79
  %102 = load i64, ptr %81, align 8, !tbaa !31
  br label %103

103:                                              ; preds = %103, %.loopexit7.i
  %104 = phi i64 [ %109, %103 ], [ %102, %.loopexit7.i ]
  %105 = phi i64 [ %106, %103 ], [ 0, %.loopexit7.i ]
  %106 = add nuw nsw i64 %105, 1
  %107 = getelementptr inbounds nuw i64, ptr %81, i64 %106
  %108 = load i64, ptr %107, align 8, !tbaa !31
  %109 = add i64 %108, %104
  store i64 %109, ptr %107, align 8, !tbaa !31
  %110 = icmp eq i64 %106, 2
  br i1 %110, label %111, label %103, !llvm.loop !41

111:                                              ; preds = %103
  %112 = icmp slt i64 %76, 0
  br i1 %112, label %113, label %114

113:                                              ; preds = %111
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.82, i64 noundef %76) #32
  unreachable

114:                                              ; preds = %111
  %115 = icmp samesign ugt i64 %76, 2305843009213693951
  br i1 %115, label %116, label %117

116:                                              ; preds = %114
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.82, i64 noundef %76) #32
  unreachable

117:                                              ; preds = %114
  %118 = tail call ptr @calloc(i64 noundef %76, i64 noundef 8) #33
  %119 = icmp eq ptr %118, null
  br i1 %119, label %120, label %121

120:                                              ; preds = %117
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.82) #32
  unreachable

121:                                              ; preds = %117
  %122 = icmp samesign ugt i64 %76, 1152921504606846975
  br i1 %122, label %123, label %124

123:                                              ; preds = %121
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.82, i64 noundef %76) #32
  unreachable

124:                                              ; preds = %121
  %125 = tail call ptr @calloc(i64 noundef %76, i64 noundef 16) #33
  %126 = icmp eq ptr %125, null
  br i1 %126, label %127, label %128

127:                                              ; preds = %124
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.82) #32
  unreachable

128:                                              ; preds = %124
  %129 = tail call dereferenceable_or_null(24) ptr @calloc(i64 noundef 3, i64 noundef 8) #33
  %130 = icmp eq ptr %129, null
  br i1 %130, label %131, label %132

131:                                              ; preds = %128
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.82) #32
  unreachable

132:                                              ; preds = %128
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(24) %129, ptr noundef nonnull align 1 dereferenceable(24) %81, i64 24, i1 false)
  %133 = getelementptr inbounds nuw i8, ptr %74, i64 8
  %134 = load ptr, ptr %133, align 8, !tbaa !43
  br label %138

.loopexit5.i:                                     ; preds = %138
  %135 = tail call dereferenceable_or_null(24) ptr @calloc(i64 noundef 3, i64 noundef 8) #33
  %136 = icmp eq ptr %135, null
  br i1 %136, label %137, label %.preheader10.i

137:                                              ; preds = %.loopexit5.i
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.82) #32
  unreachable

138:                                              ; preds = %138, %132
  %139 = phi i64 [ 0, %132 ], [ %153, %138 ]
  %140 = shl i64 %139, 4
  %141 = getelementptr inbounds i8, ptr %80, i64 %140
  %142 = load i64, ptr %141, align 8, !tbaa !31
  %143 = getelementptr inbounds i64, ptr %129, i64 %142
  %144 = load i64, ptr %143, align 8, !tbaa !31
  %145 = add i64 %144, 1
  store i64 %145, ptr %143, align 8, !tbaa !31
  %146 = getelementptr i8, ptr %141, i64 8
  %147 = load i64, ptr %146, align 8, !tbaa !31
  %148 = getelementptr inbounds i64, ptr %118, i64 %144
  store i64 %147, ptr %148, align 8, !tbaa !31
  %149 = getelementptr inbounds i8, ptr %134, i64 %140
  %150 = shl i64 %144, 4
  %151 = getelementptr inbounds i8, ptr %125, i64 %150
  %152 = load <2 x double>, ptr %149, align 1, !noalias !44
  store <2 x double> %152, ptr %151, align 1
  %153 = add nuw nsw i64 %139, 1
  %154 = icmp eq i64 %153, %76
  br i1 %154, label %.loopexit5.i, label %138, !llvm.loop !47

.loopexit1.i:                                     ; preds = %238, %.loopexit3.i
  %155 = phi i64 [ %164, %.loopexit3.i ], [ %239, %238 ]
  %156 = icmp eq i64 %165, 2
  br i1 %156, label %157, label %.preheader10.i, !llvm.loop !48

157:                                              ; preds = %.loopexit1.i
  %158 = getelementptr inbounds nuw i8, ptr %135, i64 16
  store i64 %155, ptr %158, align 8, !tbaa !31
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(24) %81, ptr noundef nonnull align 1 dereferenceable(24) %135, i64 24, i1 false)
  tail call void @free(ptr noundef %135)
  tail call void @free(ptr noundef %129)
  %159 = getelementptr inbounds nuw i8, ptr %77, i64 8
  store ptr %118, ptr %159, align 8, !tbaa !49
  %160 = getelementptr inbounds nuw i8, ptr %77, i64 16
  store ptr %125, ptr %160, align 8, !tbaa !50
  %161 = getelementptr inbounds nuw i8, ptr %77, i64 40
  store i64 %155, ptr %161, align 8, !tbaa !51
  br label %buchar_sparsematrix_finalize.specialized.1.exit

.preheader10.i:                                   ; preds = %.loopexit5.i, %.loopexit1.i
  %162 = phi i64 [ %167, %.loopexit1.i ], [ %102, %.loopexit5.i ]
  %163 = phi i64 [ 1, %.loopexit1.i ], [ 0, %.loopexit5.i ]
  %164 = phi i64 [ %155, %.loopexit1.i ], [ 0, %.loopexit5.i ]
  %165 = add nuw nsw i64 %163, 1
  %166 = getelementptr inbounds nuw i64, ptr %81, i64 %165
  %167 = load i64, ptr %166, align 8, !tbaa !31
  %168 = getelementptr inbounds nuw i64, ptr %135, i64 %163
  store i64 %164, ptr %168, align 8, !tbaa !31
  %169 = icmp slt i64 %162, %167
  br i1 %169, label %.preheader4.i, label %.loopexit3.i

.preheader4.i:                                    ; preds = %.preheader10.i, %.loopexit.i
  %170 = phi i64 [ %190, %.loopexit.i ], [ %162, %.preheader10.i ]
  %171 = icmp sgt i64 %170, %162
  br i1 %171, label %172, label %.loopexit.i

172:                                              ; preds = %.preheader4.i
  %173 = getelementptr inbounds i64, ptr %118, i64 %170
  %174 = load i64, ptr %173, align 8, !tbaa !31
  br label %175

175:                                              ; preds = %181, %172
  %176 = phi i64 [ %177, %181 ], [ %170, %172 ]
  %177 = add nsw i64 %176, -1
  %178 = getelementptr inbounds i64, ptr %118, i64 %177
  %179 = load i64, ptr %178, align 8, !tbaa !31
  %180 = icmp slt i64 %174, %179
  br i1 %180, label %181, label %.loopexit.i

181:                                              ; preds = %175
  %182 = getelementptr inbounds i64, ptr %118, i64 %176
  store i64 %179, ptr %182, align 8, !tbaa !31
  store i64 %174, ptr %178, align 8, !tbaa !31
  %183 = shl i64 %176, 4
  %184 = getelementptr inbounds i8, ptr %125, i64 %183
  %185 = shl i64 %177, 4
  %186 = getelementptr inbounds i8, ptr %125, i64 %185
  %187 = load <2 x i64>, ptr %186, align 1, !noalias !52
  %188 = load <2 x i64>, ptr %184, align 1, !noalias !53
  store <2 x i64> %187, ptr %184, align 1
  store <2 x i64> %188, ptr %186, align 1
  %189 = icmp sgt i64 %177, %162
  br i1 %189, label %175, label %.loopexit.i, !llvm.loop !56

.loopexit.i:                                      ; preds = %175, %181, %.preheader4.i
  %190 = add nsw i64 %170, 1
  %191 = icmp eq i64 %190, %167
  br i1 %191, label %.preheader2.i, label %.preheader4.i, !llvm.loop !57

.loopexit3.i:                                     ; preds = %217, %.preheader10.i
  %192 = phi i64 [ %164, %.preheader10.i ], [ %218, %217 ]
  %193 = icmp slt i64 %164, %192
  br i1 %193, label %.preheader.i, label %.loopexit1.i

.preheader2.i:                                    ; preds = %.loopexit.i, %217
  %194 = phi i64 [ %219, %217 ], [ %162, %.loopexit.i ]
  %195 = phi i64 [ %218, %217 ], [ %164, %.loopexit.i ]
  %196 = getelementptr inbounds i64, ptr %118, i64 %194
  %197 = load i64, ptr %196, align 8, !tbaa !31
  %198 = shl i64 %194, 4
  %199 = getelementptr inbounds i8, ptr %125, i64 %198
  %200 = load <2 x double>, ptr %199, align 1, !noalias !58
  %201 = icmp sgt i64 %195, %164
  br i1 %201, label %202, label %212

202:                                              ; preds = %.preheader2.i
  %203 = add nsw i64 %195, -1
  %204 = getelementptr inbounds i64, ptr %118, i64 %203
  %205 = load i64, ptr %204, align 8, !tbaa !31
  %206 = icmp eq i64 %205, %197
  br i1 %206, label %207, label %212

207:                                              ; preds = %202
  %208 = shl i64 %203, 4
  %209 = getelementptr inbounds i8, ptr %125, i64 %208
  %210 = load <2 x double>, ptr %209, align 1, !noalias !61
  %211 = fadd <2 x double> %200, %210
  store <2 x double> %211, ptr %209, align 1
  br label %217

212:                                              ; preds = %202, %.preheader2.i
  %213 = getelementptr inbounds i64, ptr %118, i64 %195
  store i64 %197, ptr %213, align 8, !tbaa !31
  %214 = shl i64 %195, 4
  %215 = getelementptr inbounds i8, ptr %125, i64 %214
  store <2 x double> %200, ptr %215, align 1
  %216 = add i64 %195, 1
  br label %217

217:                                              ; preds = %212, %207
  %218 = phi i64 [ %216, %212 ], [ %195, %207 ]
  %219 = add nsw i64 %194, 1
  %220 = icmp eq i64 %219, %167
  br i1 %220, label %.loopexit3.i, label %.preheader2.i, !llvm.loop !64

.preheader.i:                                     ; preds = %.loopexit3.i, %238
  %221 = phi i64 [ %240, %238 ], [ %164, %.loopexit3.i ]
  %222 = phi i64 [ %239, %238 ], [ %164, %.loopexit3.i ]
  %223 = shl i64 %221, 4
  %224 = getelementptr inbounds i8, ptr %125, i64 %223
  %225 = load <2 x double>, ptr %224, align 1, !noalias !65
  %226 = extractelement <2 x double> %225, i64 0
  %227 = fcmp oeq double %226, 0.000000e+00
  %228 = extractelement <2 x double> %225, i64 1
  %229 = fcmp oeq double %228, 0.000000e+00
  %230 = select i1 %227, i1 %229, i1 false
  br i1 %230, label %238, label %231

231:                                              ; preds = %.preheader.i
  %232 = getelementptr inbounds i64, ptr %118, i64 %221
  %233 = load i64, ptr %232, align 8, !tbaa !31
  %234 = getelementptr inbounds i64, ptr %118, i64 %222
  store i64 %233, ptr %234, align 8, !tbaa !31
  %235 = shl i64 %222, 4
  %236 = getelementptr inbounds i8, ptr %125, i64 %235
  store <2 x double> %225, ptr %236, align 1
  %237 = add i64 %222, 1
  br label %238

238:                                              ; preds = %231, %.preheader.i
  %239 = phi i64 [ %237, %231 ], [ %222, %.preheader.i ]
  %240 = add nsw i64 %221, 1
  %241 = icmp eq i64 %240, %192
  br i1 %241, label %.loopexit1.i, label %.preheader.i, !llvm.loop !68

buchar_sparsematrix_finalize.specialized.1.exit:  ; preds = %entry, %157
  store ptr %77, ptr @__bucle.src.14.complex_matrix, align 8
  %242 = tail call ptr @buchar_sparsearray_new(i64 2, i64 8)
  %243 = getelementptr inbounds nuw i8, ptr %242, i64 16
  %244 = load ptr, ptr %243, align 8, !tbaa !26
  store i64 2, ptr %244, align 8, !tbaa !31
  %245 = getelementptr inbounds nuw i8, ptr %244, i64 8
  store i64 2, ptr %245, align 8, !tbaa !31
  store ptr %242, ptr @__bucle.src.13.integer_build, align 8
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %6, i8 0, i64 16, i1 false)
  store i64 3, ptr %7, align 8
  call void @buchar_sparsearray_add(ptr nonnull %242, ptr nonnull %6, ptr nonnull %7)
  %246 = load ptr, ptr @__bucle.src.13.integer_build, align 8
  store i64 0, ptr %8, align 8
  %247 = getelementptr inbounds nuw i8, ptr %8, i64 8
  store i64 1, ptr %247, align 8
  store i64 4, ptr %9, align 8
  call void @buchar_sparsearray_add(ptr %246, ptr nonnull %8, ptr nonnull %9)
  %248 = load ptr, ptr @__bucle.src.13.integer_build, align 8
  store i64 1, ptr %10, align 8
  %249 = getelementptr inbounds nuw i8, ptr %10, i64 8
  store i64 0, ptr %249, align 8
  store i64 5, ptr %11, align 8
  call void @buchar_sparsearray_add(ptr %248, ptr nonnull %10, ptr nonnull %11)
  %250 = load ptr, ptr @__bucle.src.13.integer_build, align 8
  %251 = getelementptr inbounds nuw i8, ptr %250, i64 32
  %252 = load i64, ptr %251, align 8, !tbaa !32
  %253 = tail call fastcc ptr @buchar_sparsematrix_new(i64 noundef 2, i64 noundef 2, i64 noundef 8)
  %254 = icmp eq i64 %252, 0
  br i1 %254, label %buchar_sparsematrix_finalize.specialized.2.exit, label %255

255:                                              ; preds = %buchar_sparsematrix_finalize.specialized.1.exit
  %256 = load ptr, ptr %250, align 8, !tbaa !33
  %257 = load ptr, ptr %253, align 8, !tbaa !34
  %258 = icmp sgt i64 %252, 0
  br i1 %258, label %.preheader6.i243, label %.loopexit7.i226

.preheader6.i243:                                 ; preds = %255, %271
  %259 = phi i64 [ %276, %271 ], [ 0, %255 ]
  %260 = shl i64 %259, 4
  %261 = getelementptr inbounds i8, ptr %256, i64 %260
  %262 = load i64, ptr %261, align 8, !tbaa !31
  %263 = icmp sgt i64 %262, -1
  br i1 %263, label %264, label %270

264:                                              ; preds = %.preheader6.i243
  %265 = getelementptr i8, ptr %261, i64 8
  %266 = load i64, ptr %265, align 8, !tbaa !31
  %267 = icmp samesign ult i64 %262, 2
  %268 = icmp ult i64 %266, 2
  %269 = select i1 %267, i1 %268, i1 false
  br i1 %269, label %271, label %270

270:                                              ; preds = %264, %.preheader6.i243
  tail call void @buchar_sparse_coord_error() #32
  unreachable

271:                                              ; preds = %264
  %272 = getelementptr i64, ptr %257, i64 %262
  %273 = getelementptr i8, ptr %272, i64 8
  %274 = load i64, ptr %273, align 8, !tbaa !31
  %275 = add i64 %274, 1
  store i64 %275, ptr %273, align 8, !tbaa !31
  %276 = add nuw nsw i64 %259, 1
  %277 = icmp eq i64 %276, %252
  br i1 %277, label %.loopexit7.i226, label %.preheader6.i243, !llvm.loop !69

.loopexit7.i226:                                  ; preds = %271, %255
  %278 = load i64, ptr %257, align 8, !tbaa !31
  br label %279

279:                                              ; preds = %279, %.loopexit7.i226
  %280 = phi i64 [ %285, %279 ], [ %278, %.loopexit7.i226 ]
  %281 = phi i64 [ %282, %279 ], [ 0, %.loopexit7.i226 ]
  %282 = add nuw nsw i64 %281, 1
  %283 = getelementptr inbounds nuw i64, ptr %257, i64 %282
  %284 = load i64, ptr %283, align 8, !tbaa !31
  %285 = add i64 %284, %280
  store i64 %285, ptr %283, align 8, !tbaa !31
  %286 = icmp eq i64 %282, 2
  br i1 %286, label %287, label %279, !llvm.loop !70

287:                                              ; preds = %279
  %288 = icmp slt i64 %252, 0
  br i1 %288, label %289, label %290

289:                                              ; preds = %287
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.82, i64 noundef %252) #32
  unreachable

290:                                              ; preds = %287
  %291 = icmp samesign ugt i64 %252, 2305843009213693951
  br i1 %291, label %292, label %293

292:                                              ; preds = %290
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.82, i64 noundef %252) #32
  unreachable

293:                                              ; preds = %290
  %294 = tail call ptr @calloc(i64 noundef %252, i64 noundef 8) #33
  %295 = icmp eq ptr %294, null
  br i1 %295, label %296, label %297

296:                                              ; preds = %293
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.82) #32
  unreachable

297:                                              ; preds = %293
  %298 = tail call ptr @calloc(i64 noundef %252, i64 noundef 8) #33
  %299 = icmp eq ptr %298, null
  br i1 %299, label %300, label %301

300:                                              ; preds = %297
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.82) #32
  unreachable

301:                                              ; preds = %297
  %302 = tail call dereferenceable_or_null(24) ptr @calloc(i64 noundef 3, i64 noundef 8) #33
  %303 = icmp eq ptr %302, null
  br i1 %303, label %304, label %305

304:                                              ; preds = %301
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.82) #32
  unreachable

305:                                              ; preds = %301
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(24) %302, ptr noundef nonnull align 1 dereferenceable(24) %257, i64 24, i1 false)
  %306 = getelementptr inbounds nuw i8, ptr %250, i64 8
  %307 = load ptr, ptr %306, align 8, !tbaa !43
  br label %311

.loopexit5.i227:                                  ; preds = %311
  %308 = tail call dereferenceable_or_null(24) ptr @calloc(i64 noundef 3, i64 noundef 8) #33
  %309 = icmp eq ptr %308, null
  br i1 %309, label %310, label %.preheader10.i229

310:                                              ; preds = %.loopexit5.i227
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.82) #32
  unreachable

311:                                              ; preds = %311, %305
  %312 = phi i64 [ 0, %305 ], [ %327, %311 ]
  %313 = shl i64 %312, 4
  %314 = getelementptr inbounds i8, ptr %256, i64 %313
  %315 = load i64, ptr %314, align 8, !tbaa !31
  %316 = getelementptr inbounds i64, ptr %302, i64 %315
  %317 = load i64, ptr %316, align 8, !tbaa !31
  %318 = add i64 %317, 1
  store i64 %318, ptr %316, align 8, !tbaa !31
  %319 = getelementptr i8, ptr %314, i64 8
  %320 = load i64, ptr %319, align 8, !tbaa !31
  %321 = getelementptr inbounds i64, ptr %294, i64 %317
  store i64 %320, ptr %321, align 8, !tbaa !31
  %322 = shl i64 %312, 3
  %323 = getelementptr inbounds i8, ptr %307, i64 %322
  %324 = load i64, ptr %323, align 1, !noalias !71
  %325 = shl i64 %317, 3
  %326 = getelementptr inbounds i8, ptr %298, i64 %325
  store i64 %324, ptr %326, align 1
  %327 = add nuw nsw i64 %312, 1
  %328 = icmp eq i64 %327, %252
  br i1 %328, label %.loopexit5.i227, label %311, !llvm.loop !74

.loopexit1.i231:                                  ; preds = %406, %.loopexit3.i230
  %329 = phi i64 [ %338, %.loopexit3.i230 ], [ %407, %406 ]
  %330 = icmp eq i64 %339, 2
  br i1 %330, label %331, label %.preheader10.i229, !llvm.loop !75

331:                                              ; preds = %.loopexit1.i231
  %332 = getelementptr inbounds nuw i8, ptr %308, i64 16
  store i64 %329, ptr %332, align 8, !tbaa !31
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(24) %257, ptr noundef nonnull align 1 dereferenceable(24) %308, i64 24, i1 false)
  tail call void @free(ptr noundef %308)
  tail call void @free(ptr noundef %302)
  %333 = getelementptr inbounds nuw i8, ptr %253, i64 8
  store ptr %294, ptr %333, align 8, !tbaa !49
  %334 = getelementptr inbounds nuw i8, ptr %253, i64 16
  store ptr %298, ptr %334, align 8, !tbaa !50
  %335 = getelementptr inbounds nuw i8, ptr %253, i64 40
  store i64 %329, ptr %335, align 8, !tbaa !51
  br label %buchar_sparsematrix_finalize.specialized.2.exit

.preheader10.i229:                                ; preds = %.loopexit5.i227, %.loopexit1.i231
  %336 = phi i64 [ %341, %.loopexit1.i231 ], [ %278, %.loopexit5.i227 ]
  %337 = phi i64 [ 1, %.loopexit1.i231 ], [ 0, %.loopexit5.i227 ]
  %338 = phi i64 [ %329, %.loopexit1.i231 ], [ 0, %.loopexit5.i227 ]
  %339 = add nuw nsw i64 %337, 1
  %340 = getelementptr inbounds nuw i64, ptr %257, i64 %339
  %341 = load i64, ptr %340, align 8, !tbaa !31
  %342 = getelementptr inbounds nuw i64, ptr %308, i64 %337
  store i64 %338, ptr %342, align 8, !tbaa !31
  %343 = icmp slt i64 %336, %341
  br i1 %343, label %.preheader4.i236, label %.loopexit3.i230

.preheader4.i236:                                 ; preds = %.preheader10.i229, %.loopexit.i237
  %344 = phi i64 [ %362, %.loopexit.i237 ], [ %336, %.preheader10.i229 ]
  %345 = icmp sgt i64 %344, %336
  br i1 %345, label %346, label %.loopexit.i237

346:                                              ; preds = %.preheader4.i236
  %347 = getelementptr inbounds i64, ptr %294, i64 %344
  %348 = load i64, ptr %347, align 8, !tbaa !31
  br label %349

349:                                              ; preds = %355, %346
  %350 = phi i64 [ %351, %355 ], [ %344, %346 ]
  %351 = add nsw i64 %350, -1
  %352 = getelementptr inbounds i64, ptr %294, i64 %351
  %353 = load i64, ptr %352, align 8, !tbaa !31
  %354 = icmp slt i64 %348, %353
  br i1 %354, label %355, label %.loopexit.i237

355:                                              ; preds = %349
  %356 = getelementptr inbounds i64, ptr %294, i64 %350
  store i64 %353, ptr %356, align 8, !tbaa !31
  store i64 %348, ptr %352, align 8, !tbaa !31
  %357 = shl i64 %351, 3
  %358 = getelementptr inbounds i8, ptr %298, i64 %357
  %359 = load <2 x i64>, ptr %358, align 1, !noalias !52
  %360 = shufflevector <2 x i64> %359, <2 x i64> poison, <2 x i32> <i32 1, i32 0>
  store <2 x i64> %360, ptr %358, align 1
  %361 = icmp sgt i64 %351, %336
  br i1 %361, label %349, label %.loopexit.i237, !llvm.loop !76

.loopexit.i237:                                   ; preds = %349, %355, %.preheader4.i236
  %362 = add nsw i64 %344, 1
  %363 = icmp eq i64 %362, %341
  br i1 %363, label %.preheader2.i239, label %.preheader4.i236, !llvm.loop !77

.loopexit3.i230:                                  ; preds = %389, %.preheader10.i229
  %364 = phi i64 [ %338, %.preheader10.i229 ], [ %390, %389 ]
  %365 = icmp slt i64 %338, %364
  br i1 %365, label %.preheader.i233, label %.loopexit1.i231

.preheader2.i239:                                 ; preds = %.loopexit.i237, %389
  %366 = phi i64 [ %391, %389 ], [ %336, %.loopexit.i237 ]
  %367 = phi i64 [ %390, %389 ], [ %338, %.loopexit.i237 ]
  %368 = getelementptr inbounds i64, ptr %294, i64 %366
  %369 = load i64, ptr %368, align 8, !tbaa !31
  %370 = shl i64 %366, 3
  %371 = getelementptr inbounds i8, ptr %298, i64 %370
  %372 = load i64, ptr %371, align 1, !noalias !78
  %373 = icmp sgt i64 %367, %338
  br i1 %373, label %374, label %384

374:                                              ; preds = %.preheader2.i239
  %375 = add nsw i64 %367, -1
  %376 = getelementptr inbounds i64, ptr %294, i64 %375
  %377 = load i64, ptr %376, align 8, !tbaa !31
  %378 = icmp eq i64 %377, %369
  br i1 %378, label %379, label %384

379:                                              ; preds = %374
  %380 = shl i64 %375, 3
  %381 = getelementptr inbounds i8, ptr %298, i64 %380
  %382 = load i64, ptr %381, align 1, !noalias !81
  %383 = add i64 %382, %372
  store i64 %383, ptr %381, align 1
  br label %389

384:                                              ; preds = %374, %.preheader2.i239
  %385 = getelementptr inbounds i64, ptr %294, i64 %367
  store i64 %369, ptr %385, align 8, !tbaa !31
  %386 = shl i64 %367, 3
  %387 = getelementptr inbounds i8, ptr %298, i64 %386
  store i64 %372, ptr %387, align 1
  %388 = add i64 %367, 1
  br label %389

389:                                              ; preds = %384, %379
  %390 = phi i64 [ %388, %384 ], [ %367, %379 ]
  %391 = add nsw i64 %366, 1
  %392 = icmp eq i64 %391, %341
  br i1 %392, label %.loopexit3.i230, label %.preheader2.i239, !llvm.loop !84

.preheader.i233:                                  ; preds = %.loopexit3.i230, %406
  %393 = phi i64 [ %408, %406 ], [ %338, %.loopexit3.i230 ]
  %394 = phi i64 [ %407, %406 ], [ %338, %.loopexit3.i230 ]
  %395 = shl i64 %393, 3
  %396 = getelementptr inbounds i8, ptr %298, i64 %395
  %397 = load i64, ptr %396, align 1, !noalias !85
  %398 = icmp eq i64 %397, 0
  br i1 %398, label %406, label %399

399:                                              ; preds = %.preheader.i233
  %400 = getelementptr inbounds i64, ptr %294, i64 %393
  %401 = load i64, ptr %400, align 8, !tbaa !31
  %402 = getelementptr inbounds i64, ptr %294, i64 %394
  store i64 %401, ptr %402, align 8, !tbaa !31
  %403 = shl i64 %394, 3
  %404 = getelementptr inbounds i8, ptr %298, i64 %403
  store i64 %397, ptr %404, align 1
  %405 = add i64 %394, 1
  br label %406

406:                                              ; preds = %399, %.preheader.i233
  %407 = phi i64 [ %405, %399 ], [ %394, %.preheader.i233 ]
  %408 = add nsw i64 %393, 1
  %409 = icmp eq i64 %408, %364
  br i1 %409, label %.loopexit1.i231, label %.preheader.i233, !llvm.loop !88

buchar_sparsematrix_finalize.specialized.2.exit:  ; preds = %buchar_sparsematrix_finalize.specialized.1.exit, %331
  store ptr %253, ptr @__bucle.src.14.integer_matrix, align 8
  store i64 2, ptr %12, align 8
  %410 = call noundef nonnull align 8 dereferenceable(48) ptr @buchar_dynarray_new_shaped(i64 1, i64 8, ptr nonnull %12)
  %411 = load ptr, ptr %410, align 8, !tbaa !89
  %412 = getelementptr inbounds nuw i8, ptr %410, i64 24
  store i64 2, ptr %411, align 4
  %413 = load ptr, ptr %410, align 8, !tbaa !89
  %414 = load i64, ptr %412, align 8, !tbaa !90
  %415 = getelementptr inbounds i8, ptr %413, i64 %414
  store i64 3, ptr %415, align 4
  store ptr %410, ptr @__bucle.src.14.integer_vector, align 8
  store i64 2, ptr %13, align 8
  %416 = call noundef nonnull align 8 dereferenceable(48) ptr @buchar_dynarray_new_shaped(i64 1, i64 16, ptr nonnull %13)
  %417 = load ptr, ptr %416, align 8, !tbaa !89
  %418 = getelementptr inbounds nuw i8, ptr %416, i64 24
  store <2 x double> splat (double 1.000000e+00), ptr %417, align 8
  %419 = load ptr, ptr %416, align 8, !tbaa !89
  %420 = load i64, ptr %418, align 8, !tbaa !90
  %421 = getelementptr inbounds i8, ptr %419, i64 %420
  store <2 x double> <double 2.000000e+00, double 0.000000e+00>, ptr %421, align 8
  store ptr %416, ptr @__bucle.src.14.complex_vector, align 8
  %422 = load ptr, ptr @__bucle.src.14.complex_matrix, align 8
  %423 = load ptr, ptr @__bucle.src.14.integer_vector, align 8
  %424 = getelementptr inbounds nuw i8, ptr %422, i64 32
  %425 = load i64, ptr %424, align 4
  %426 = getelementptr inbounds nuw i8, ptr %423, i64 40
  %427 = load i64, ptr %426, align 8, !tbaa !90
  %.not = icmp eq i64 %427, %425
  br i1 %.not, label %linalg.extent.ok1, label %linalg.extent.err0

linalg.extent.err0:                               ; preds = %buchar_sparsematrix_finalize.specialized.2.exit
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.532, ptr nonnull @.str.lit.209, i64 %425, i64 %427)
  unreachable

linalg.extent.ok1:                                ; preds = %buchar_sparsematrix_finalize.specialized.2.exit
  %428 = getelementptr inbounds nuw i8, ptr %422, i64 24
  %429 = load i64, ptr %428, align 4
  store i64 %429, ptr %14, align 8
  %430 = call noundef nonnull align 8 dereferenceable(48) ptr @buchar_dynarray_new_shaped(i64 1, i64 16, ptr nonnull %14)
  %431 = load ptr, ptr %430, align 8, !tbaa !89
  %432 = load ptr, ptr %422, align 8
  %433 = getelementptr inbounds nuw i8, ptr %422, i64 8
  %434 = load ptr, ptr %433, align 8
  %435 = getelementptr inbounds nuw i8, ptr %422, i64 16
  %436 = load ptr, ptr %435, align 8
  %437 = load ptr, ptr %423, align 8, !tbaa !89
  tail call void @llvm.experimental.noalias.scope.decl(metadata !92)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !95)
  %438 = icmp sgt i64 %429, 0
  br i1 %438, label %439, label %buchar_linalg_spmv_c128.exit

439:                                              ; preds = %linalg.extent.ok1
  %440 = load i64, ptr %432, align 8, !tbaa !31, !alias.scope !92, !noalias !95
  br label %441

441:                                              ; preds = %.loopexit.i245, %439
  %442 = phi i64 [ %446, %.loopexit.i245 ], [ %440, %439 ]
  %443 = phi i64 [ %444, %.loopexit.i245 ], [ 0, %439 ]
  %444 = add nuw nsw i64 %443, 1
  %445 = getelementptr inbounds nuw i64, ptr %432, i64 %444
  %446 = load i64, ptr %445, align 8, !tbaa !31, !alias.scope !92, !noalias !95
  %447 = icmp slt i64 %442, %446
  br i1 %447, label %.preheader.i247, label %.loopexit.i245

.loopexit.i245:                                   ; preds = %.preheader.i247, %441
  %448 = phi <2 x double> [ zeroinitializer, %441 ], [ %468, %.preheader.i247 ]
  %449 = getelementptr inbounds nuw { double, double }, ptr %431, i64 %443
  store <2 x double> %448, ptr %449, align 8, !tbaa !97, !noalias !99
  %450 = icmp eq i64 %444, %429
  br i1 %450, label %buchar_linalg_spmv_c128.exit, label %441, !llvm.loop !100

.preheader.i247:                                  ; preds = %441, %.preheader.i247
  %451 = phi i64 [ %469, %.preheader.i247 ], [ %442, %441 ]
  %452 = phi <2 x double> [ %468, %.preheader.i247 ], [ zeroinitializer, %441 ]
  %453 = getelementptr inbounds { double, double }, ptr %436, i64 %451
  %454 = load <2 x double>, ptr %453, align 8, !tbaa !97, !noalias !99
  %455 = getelementptr inbounds i64, ptr %434, i64 %451
  %456 = load i64, ptr %455, align 8, !tbaa !31, !alias.scope !95, !noalias !92
  %457 = getelementptr inbounds i64, ptr %437, i64 %456
  %458 = load i64, ptr %457, align 8, !tbaa !31, !noalias !101
  %459 = sitofp i64 %458 to double
  %460 = insertelement <2 x double> poison, double %459, i64 0
  %461 = shufflevector <2 x double> %460, <2 x double> poison, <2 x i32> zeroinitializer
  %462 = fmul <2 x double> %454, %461
  %463 = fmul <2 x double> %454, zeroinitializer
  %464 = shufflevector <2 x double> %463, <2 x double> poison, <2 x i32> <i32 1, i32 0>
  %465 = fsub <2 x double> %462, %464
  %466 = fadd <2 x double> %464, %462
  %467 = shufflevector <2 x double> %465, <2 x double> %466, <2 x i32> <i32 0, i32 3>
  %468 = fadd <2 x double> %452, %467
  %469 = add nsw i64 %451, 1
  %470 = icmp eq i64 %469, %446
  br i1 %470, label %.loopexit.i245, label %.preheader.i247, !llvm.loop !104

buchar_linalg_spmv_c128.exit:                     ; preds = %.loopexit.i245, %linalg.extent.ok1
  store ptr %430, ptr @__bucle.src.15.complex_product, align 8
  %471 = load ptr, ptr @__bucle.src.14.integer_matrix, align 8
  %472 = load ptr, ptr @__bucle.src.14.complex_vector, align 8
  %473 = getelementptr inbounds nuw i8, ptr %471, i64 32
  %474 = load i64, ptr %473, align 4
  %475 = getelementptr inbounds nuw i8, ptr %472, i64 40
  %476 = load i64, ptr %475, align 8, !tbaa !90
  %.not120 = icmp eq i64 %476, %474
  br i1 %.not120, label %linalg.extent.ok3, label %linalg.extent.err2

linalg.extent.err2:                               ; preds = %buchar_linalg_spmv_c128.exit
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.532, ptr nonnull @.str.lit.209, i64 %474, i64 %476)
  unreachable

linalg.extent.ok3:                                ; preds = %buchar_linalg_spmv_c128.exit
  %477 = getelementptr inbounds nuw i8, ptr %471, i64 24
  %478 = load i64, ptr %477, align 4
  store i64 %478, ptr %15, align 8
  %479 = call noundef nonnull align 8 dereferenceable(48) ptr @buchar_dynarray_new_shaped(i64 1, i64 16, ptr nonnull %15)
  %480 = load ptr, ptr %479, align 8, !tbaa !89
  %481 = load ptr, ptr %471, align 8
  %482 = getelementptr inbounds nuw i8, ptr %471, i64 8
  %483 = load ptr, ptr %482, align 8
  %484 = getelementptr inbounds nuw i8, ptr %471, i64 16
  %485 = load ptr, ptr %484, align 8
  %486 = load ptr, ptr %472, align 8, !tbaa !89
  tail call void @llvm.experimental.noalias.scope.decl(metadata !105)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !108)
  %487 = icmp sgt i64 %478, 0
  br i1 %487, label %488, label %buchar_linalg_spmv_c128.exit254

488:                                              ; preds = %linalg.extent.ok3
  %489 = load i64, ptr %481, align 8, !tbaa !31, !alias.scope !105, !noalias !108
  br label %490

490:                                              ; preds = %.loopexit.i249, %488
  %491 = phi i64 [ %495, %.loopexit.i249 ], [ %489, %488 ]
  %492 = phi i64 [ %493, %.loopexit.i249 ], [ 0, %488 ]
  %493 = add nuw nsw i64 %492, 1
  %494 = getelementptr inbounds nuw i64, ptr %481, i64 %493
  %495 = load i64, ptr %494, align 8, !tbaa !31, !alias.scope !105, !noalias !108
  %496 = icmp slt i64 %491, %495
  br i1 %496, label %.preheader.i252, label %.loopexit.i249

.loopexit.i249:                                   ; preds = %.preheader.i252, %490
  %497 = phi <2 x double> [ zeroinitializer, %490 ], [ %522, %.preheader.i252 ]
  %498 = getelementptr inbounds nuw { double, double }, ptr %480, i64 %492
  store <2 x double> %497, ptr %498, align 8, !tbaa !97, !noalias !110
  %499 = icmp eq i64 %493, %478
  br i1 %499, label %buchar_linalg_spmv_c128.exit254, label %490, !llvm.loop !100

.preheader.i252:                                  ; preds = %490, %.preheader.i252
  %500 = phi i64 [ %523, %.preheader.i252 ], [ %491, %490 ]
  %501 = phi <2 x double> [ %522, %.preheader.i252 ], [ zeroinitializer, %490 ]
  %502 = getelementptr inbounds i64, ptr %485, i64 %500
  %503 = load i64, ptr %502, align 8, !tbaa !31, !noalias !111
  %504 = sitofp i64 %503 to double
  %505 = insertelement <2 x double> <double poison, double 0.000000e+00>, double %504, i64 0
  %506 = getelementptr inbounds i64, ptr %483, i64 %500
  %507 = load i64, ptr %506, align 8, !tbaa !31, !alias.scope !108, !noalias !105
  %508 = getelementptr inbounds { double, double }, ptr %486, i64 %507
  %509 = load double, ptr %508, align 8, !tbaa !97, !noalias !110
  %510 = getelementptr inbounds nuw i8, ptr %508, i64 8
  %511 = load double, ptr %510, align 8, !tbaa !97, !noalias !110
  %512 = insertelement <2 x double> poison, double %509, i64 0
  %513 = shufflevector <2 x double> %512, <2 x double> poison, <2 x i32> zeroinitializer
  %514 = fmul <2 x double> %505, %513
  %515 = insertelement <2 x double> poison, double %511, i64 0
  %516 = shufflevector <2 x double> %505, <2 x double> poison, <2 x i32> <i32 1, i32 0>
  %517 = shufflevector <2 x double> %515, <2 x double> poison, <2 x i32> zeroinitializer
  %518 = fmul <2 x double> %516, %517
  %519 = fsub <2 x double> %514, %518
  %520 = fadd <2 x double> %514, %518
  %521 = shufflevector <2 x double> %519, <2 x double> %520, <2 x i32> <i32 0, i32 3>
  %522 = fadd <2 x double> %501, %521
  %523 = add nsw i64 %500, 1
  %524 = icmp eq i64 %523, %495
  br i1 %524, label %.loopexit.i249, label %.preheader.i252, !llvm.loop !104

buchar_linalg_spmv_c128.exit254:                  ; preds = %.loopexit.i249, %linalg.extent.ok3
  store ptr %479, ptr @__bucle.src.13.mixed_product, align 8
  %525 = load ptr, ptr @__bucle.src.15.complex_product, align 8, !tbaa !89, !nonnull !52, !dereferenceable !114, !align !115, !noundef !52
  %526 = getelementptr inbounds nuw i8, ptr %525, i64 40
  %527 = load i64, ptr %526, align 8, !tbaa !90
  %528 = icmp sgt i64 %527, 0
  br i1 %528, label %buchar_dynarray_addr1.exit, label %529

529:                                              ; preds = %buchar_linalg_spmv_c128.exit254
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 0, i64 noundef %527)
  unreachable

buchar_dynarray_addr1.exit:                       ; preds = %buchar_linalg_spmv_c128.exit254
  %530 = load ptr, ptr %525, align 8, !tbaa !89
  %.unpack = load double, ptr %530, align 8
  %.elt121 = getelementptr inbounds nuw i8, ptr %530, i64 8
  %.unpack122 = load double, ptr %.elt121, align 8
  %531 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack) #32
  %532 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack122) #32
  %putchar.i = tail call i32 @putchar(i32 105)
  %putchar.i255 = tail call i32 @putchar(i32 10)
  %533 = load ptr, ptr @__bucle.src.15.complex_product, align 8, !tbaa !89, !nonnull !52, !dereferenceable !114, !align !115, !noundef !52
  %534 = getelementptr inbounds nuw i8, ptr %533, i64 40
  %535 = load i64, ptr %534, align 8, !tbaa !90
  %536 = icmp sgt i64 %535, 1
  br i1 %536, label %buchar_dynarray_addr1.exit256, label %537

537:                                              ; preds = %buchar_dynarray_addr1.exit
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 1, i64 noundef %535)
  unreachable

buchar_dynarray_addr1.exit256:                    ; preds = %buchar_dynarray_addr1.exit
  %538 = load ptr, ptr %533, align 8, !tbaa !89
  %539 = getelementptr inbounds nuw i8, ptr %533, i64 24
  %540 = load i64, ptr %539, align 8, !tbaa !90
  %541 = getelementptr inbounds i8, ptr %538, i64 %540
  %.unpack125 = load double, ptr %541, align 8
  %.elt126 = getelementptr inbounds nuw i8, ptr %541, i64 8
  %.unpack127 = load double, ptr %.elt126, align 8
  %542 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack125) #32
  %543 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack127) #32
  %putchar.i257 = tail call i32 @putchar(i32 105)
  %putchar.i258 = tail call i32 @putchar(i32 10)
  %544 = load ptr, ptr @__bucle.src.13.mixed_product, align 8, !tbaa !89, !nonnull !52, !dereferenceable !114, !align !115, !noundef !52
  %545 = getelementptr inbounds nuw i8, ptr %544, i64 40
  %546 = load i64, ptr %545, align 8, !tbaa !90
  %547 = icmp sgt i64 %546, 0
  br i1 %547, label %buchar_dynarray_addr1.exit259, label %548

548:                                              ; preds = %buchar_dynarray_addr1.exit256
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 0, i64 noundef %546)
  unreachable

buchar_dynarray_addr1.exit259:                    ; preds = %buchar_dynarray_addr1.exit256
  %549 = load ptr, ptr %544, align 8, !tbaa !89
  %.unpack130 = load double, ptr %549, align 8
  %.elt131 = getelementptr inbounds nuw i8, ptr %549, i64 8
  %.unpack132 = load double, ptr %.elt131, align 8
  %550 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack130) #32
  %551 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack132) #32
  %putchar.i260 = tail call i32 @putchar(i32 105)
  %putchar.i261 = tail call i32 @putchar(i32 10)
  %552 = load ptr, ptr @__bucle.src.13.mixed_product, align 8, !tbaa !89, !nonnull !52, !dereferenceable !114, !align !115, !noundef !52
  %553 = getelementptr inbounds nuw i8, ptr %552, i64 40
  %554 = load i64, ptr %553, align 8, !tbaa !90
  %555 = icmp sgt i64 %554, 1
  br i1 %555, label %buchar_dynarray_addr1.exit262, label %556

556:                                              ; preds = %buchar_dynarray_addr1.exit259
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 1, i64 noundef %554)
  unreachable

buchar_dynarray_addr1.exit262:                    ; preds = %buchar_dynarray_addr1.exit259
  %557 = load ptr, ptr %552, align 8, !tbaa !89
  %558 = getelementptr inbounds nuw i8, ptr %552, i64 24
  %559 = load i64, ptr %558, align 8, !tbaa !90
  %560 = getelementptr inbounds i8, ptr %557, i64 %559
  %.unpack135 = load double, ptr %560, align 8
  %.elt136 = getelementptr inbounds nuw i8, ptr %560, i64 8
  %.unpack137 = load double, ptr %.elt136, align 8
  %561 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack135) #32
  %562 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack137) #32
  %putchar.i263 = tail call i32 @putchar(i32 105)
  %putchar.i264 = tail call i32 @putchar(i32 10)
  %563 = load ptr, ptr @__bucle.src.14.complex_matrix, align 8
  %564 = load ptr, ptr @__bucle.src.14.integer_matrix, align 8
  %565 = getelementptr inbounds nuw i8, ptr %563, i64 24
  %566 = load i64, ptr %565, align 4
  %567 = getelementptr inbounds nuw i8, ptr %563, i64 32
  %568 = load i64, ptr %567, align 4
  %569 = getelementptr inbounds nuw i8, ptr %564, i64 24
  %570 = load i64, ptr %569, align 4
  %.not140 = icmp eq i64 %570, %566
  br i1 %.not140, label %linalg.extent.ok5, label %linalg.extent.err4

linalg.extent.err4:                               ; preds = %buchar_dynarray_addr1.exit262
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.314, ptr nonnull @.str.lit.387, i64 %566, i64 %570)
  unreachable

linalg.extent.ok5:                                ; preds = %buchar_dynarray_addr1.exit262
  %571 = getelementptr inbounds nuw i8, ptr %564, i64 32
  %572 = load i64, ptr %571, align 4
  %.not141 = icmp eq i64 %572, %568
  br i1 %.not141, label %linalg.extent.ok7, label %linalg.extent.err6

linalg.extent.err6:                               ; preds = %linalg.extent.ok5
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.314, ptr nonnull @.str.lit.338, i64 %568, i64 %572)
  unreachable

linalg.extent.ok7:                                ; preds = %linalg.extent.ok5
  %573 = load ptr, ptr %563, align 8
  %574 = getelementptr inbounds nuw i8, ptr %563, i64 8
  %575 = load ptr, ptr %574, align 8
  %576 = getelementptr inbounds nuw i8, ptr %563, i64 16
  %577 = load ptr, ptr %576, align 8
  %578 = load ptr, ptr %564, align 8
  %579 = getelementptr inbounds nuw i8, ptr %564, i64 8
  %580 = load ptr, ptr %579, align 8
  %581 = getelementptr inbounds nuw i8, ptr %564, i64 16
  %582 = load ptr, ptr %581, align 8
  call void @buchar_linalg_spadd_c128(ptr nonnull %16, ptr nonnull %17, ptr nonnull %18, ptr nonnull %19, ptr nonnull %20, ptr %573, ptr %575, ptr %577, i64 2, ptr %578, ptr %580, ptr %582, i64 0, double 1.000000e+00, i64 %566)
  %583 = load i32, ptr %16, align 8
  %.not142 = icmp eq i32 %583, 0
  br i1 %.not142, label %linalg.status.ok9, label %linalg.status.err8

linalg.status.err8:                               ; preds = %linalg.extent.ok7
  %584 = getelementptr inbounds nuw i8, ptr %16, i64 8
  %585 = load i64, ptr %584, align 8
  tail call void @buchar_linalg_status_error(ptr nonnull @.str.lit.314, i32 %583, i64 %585)
  unreachable

linalg.status.ok9:                                ; preds = %linalg.extent.ok7
  %586 = load ptr, ptr %17, align 8
  %587 = load ptr, ptr %18, align 8
  %588 = load ptr, ptr %19, align 8
  %589 = load i64, ptr %20, align 8
  %590 = tail call ptr @buchar_sparsematrix_adopt(ptr %586, ptr %587, ptr %588, i64 %566, i64 %568, i64 %589, i64 16)
  store ptr %590, ptr @__bucle.src.5.added, align 8
  %591 = load ptr, ptr @__bucle.src.14.complex_matrix, align 8
  %592 = load ptr, ptr @__bucle.src.14.integer_matrix, align 8
  %593 = getelementptr inbounds nuw i8, ptr %591, i64 24
  %594 = load i64, ptr %593, align 4
  %595 = getelementptr inbounds nuw i8, ptr %591, i64 32
  %596 = load i64, ptr %595, align 4
  %597 = getelementptr inbounds nuw i8, ptr %592, i64 24
  %598 = load i64, ptr %597, align 4
  %.not143 = icmp eq i64 %598, %594
  br i1 %.not143, label %linalg.extent.ok11, label %linalg.extent.err10

linalg.extent.err10:                              ; preds = %linalg.status.ok9
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.366, ptr nonnull @.str.lit.387, i64 %594, i64 %598)
  unreachable

linalg.extent.ok11:                               ; preds = %linalg.status.ok9
  %599 = getelementptr inbounds nuw i8, ptr %592, i64 32
  %600 = load i64, ptr %599, align 4
  %.not144 = icmp eq i64 %600, %596
  br i1 %.not144, label %linalg.extent.ok13, label %linalg.extent.err12

linalg.extent.err12:                              ; preds = %linalg.extent.ok11
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.366, ptr nonnull @.str.lit.338, i64 %596, i64 %600)
  unreachable

linalg.extent.ok13:                               ; preds = %linalg.extent.ok11
  %601 = load ptr, ptr %591, align 8
  %602 = getelementptr inbounds nuw i8, ptr %591, i64 8
  %603 = load ptr, ptr %602, align 8
  %604 = getelementptr inbounds nuw i8, ptr %591, i64 16
  %605 = load ptr, ptr %604, align 8
  %606 = load ptr, ptr %592, align 8
  %607 = getelementptr inbounds nuw i8, ptr %592, i64 8
  %608 = load ptr, ptr %607, align 8
  %609 = getelementptr inbounds nuw i8, ptr %592, i64 16
  %610 = load ptr, ptr %609, align 8
  call void @buchar_linalg_spadd_c128(ptr nonnull %21, ptr nonnull %22, ptr nonnull %23, ptr nonnull %24, ptr nonnull %25, ptr %601, ptr %603, ptr %605, i64 2, ptr %606, ptr %608, ptr %610, i64 0, double -1.000000e+00, i64 %594)
  %611 = load i32, ptr %21, align 8
  %.not145 = icmp eq i32 %611, 0
  br i1 %.not145, label %linalg.status.ok15, label %linalg.status.err14

linalg.status.err14:                              ; preds = %linalg.extent.ok13
  %612 = getelementptr inbounds nuw i8, ptr %21, i64 8
  %613 = load i64, ptr %612, align 8
  tail call void @buchar_linalg_status_error(ptr nonnull @.str.lit.366, i32 %611, i64 %613)
  unreachable

linalg.status.ok15:                               ; preds = %linalg.extent.ok13
  %614 = load ptr, ptr %22, align 8
  %615 = load ptr, ptr %23, align 8
  %616 = load ptr, ptr %24, align 8
  %617 = load i64, ptr %25, align 8
  %618 = tail call ptr @buchar_sparsematrix_adopt(ptr %614, ptr %615, ptr %616, i64 %594, i64 %596, i64 %617, i64 16)
  store ptr %618, ptr @__bucle.src.10.subtracted, align 8
  %619 = load ptr, ptr @__bucle.src.14.complex_matrix, align 8
  %620 = load ptr, ptr @__bucle.src.14.integer_matrix, align 8
  %621 = getelementptr inbounds nuw i8, ptr %619, i64 24
  %622 = load i64, ptr %621, align 4
  %623 = getelementptr inbounds nuw i8, ptr %620, i64 32
  %624 = load i64, ptr %623, align 4
  %625 = getelementptr inbounds nuw i8, ptr %619, i64 32
  %626 = load i64, ptr %625, align 4
  %627 = getelementptr inbounds nuw i8, ptr %620, i64 24
  %628 = load i64, ptr %627, align 4
  %.not146 = icmp eq i64 %628, %626
  br i1 %.not146, label %linalg.extent.ok17, label %linalg.extent.err16

linalg.extent.err16:                              ; preds = %linalg.status.ok15
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.532, ptr nonnull @.str.lit.387, i64 %626, i64 %628)
  unreachable

linalg.extent.ok17:                               ; preds = %linalg.status.ok15
  %629 = load ptr, ptr %619, align 8
  %630 = getelementptr inbounds nuw i8, ptr %619, i64 8
  %631 = load ptr, ptr %630, align 8
  %632 = getelementptr inbounds nuw i8, ptr %619, i64 16
  %633 = load ptr, ptr %632, align 8
  %634 = load ptr, ptr %620, align 8
  %635 = getelementptr inbounds nuw i8, ptr %620, i64 8
  %636 = load ptr, ptr %635, align 8
  %637 = getelementptr inbounds nuw i8, ptr %620, i64 16
  %638 = load ptr, ptr %637, align 8
  call void @buchar_linalg_spmm_c128(ptr nonnull %26, ptr nonnull %27, ptr nonnull %28, ptr nonnull %29, ptr nonnull %30, ptr %629, ptr %631, ptr %633, i64 2, ptr %634, ptr %636, ptr %638, i64 0, i64 %622, i64 %624)
  %639 = load i32, ptr %26, align 8
  %.not147 = icmp eq i32 %639, 0
  br i1 %.not147, label %linalg.status.ok19, label %linalg.status.err18

linalg.status.err18:                              ; preds = %linalg.extent.ok17
  %640 = getelementptr inbounds nuw i8, ptr %26, i64 8
  %641 = load i64, ptr %640, align 8
  tail call void @buchar_linalg_status_error(ptr nonnull @.str.lit.532, i32 %639, i64 %641)
  unreachable

linalg.status.ok19:                               ; preds = %linalg.extent.ok17
  %642 = load ptr, ptr %27, align 8
  %643 = load ptr, ptr %28, align 8
  %644 = load ptr, ptr %29, align 8
  %645 = load i64, ptr %30, align 8
  %646 = tail call ptr @buchar_sparsematrix_adopt(ptr %642, ptr %643, ptr %644, i64 %622, i64 %624, i64 %645, i64 16)
  store ptr %646, ptr @__bucle.src.10.multiplied, align 8
  %647 = load ptr, ptr @__bucle.src.5.added, align 8
  %648 = getelementptr inbounds nuw i8, ptr %647, i64 48
  %649 = load i64, ptr %648, align 8, !tbaa !116
  %650 = getelementptr inbounds nuw i8, ptr %647, i64 24
  %651 = load i64, ptr %650, align 8, !tbaa !117
  %652 = icmp slt i64 %651, 1
  br i1 %652, label %657, label %653

653:                                              ; preds = %linalg.status.ok19
  %654 = getelementptr inbounds nuw i8, ptr %647, i64 32
  %655 = load i64, ptr %654, align 8, !tbaa !118
  %656 = icmp sgt i64 %655, 0
  br i1 %656, label %658, label %657

657:                                              ; preds = %653, %linalg.status.ok19
  tail call void @buchar_sparse_index_error(i64 noundef 0, i64 noundef 0) #32
  unreachable

658:                                              ; preds = %653
  %659 = load ptr, ptr %647, align 8, !tbaa !34
  %660 = load i64, ptr %659, align 8, !tbaa !31
  %661 = getelementptr i8, ptr %659, i64 8
  %662 = load i64, ptr %661, align 8, !tbaa !31
  %663 = getelementptr inbounds nuw i8, ptr %647, i64 8
  br label %664

664:                                              ; preds = %668, %658
  %665 = phi i64 [ %662, %658 ], [ %678, %668 ]
  %666 = phi i64 [ %660, %658 ], [ %679, %668 ]
  %667 = icmp slt i64 %666, %665
  br i1 %667, label %668, label %.loopexit.i266

668:                                              ; preds = %664
  %669 = sub i64 %665, %666
  %670 = sdiv i64 %669, 2
  %671 = add i64 %670, %666
  %672 = load ptr, ptr %663, align 8, !tbaa !49
  %673 = getelementptr inbounds i64, ptr %672, i64 %671
  %674 = load i64, ptr %673, align 8, !tbaa !31
  %675 = icmp eq i64 %674, 0
  %676 = icmp slt i64 %674, 0
  %677 = add i64 %671, 1
  %678 = select i1 %676, i64 %665, i64 %671
  %679 = select i1 %676, i64 %677, i64 %666
  br i1 %675, label %680, label %664, !llvm.loop !119

680:                                              ; preds = %668
  %681 = icmp sgt i64 %671, -1
  br i1 %681, label %682, label %.loopexit.i266

682:                                              ; preds = %680
  %683 = getelementptr inbounds nuw i8, ptr %647, i64 16
  %684 = load ptr, ptr %683, align 8, !tbaa !50
  %685 = mul i64 %671, %649
  %686 = getelementptr inbounds i8, ptr %684, i64 %685
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %31, ptr align 1 %686, i64 %649, i1 false)
  br label %buchar_sparsematrix_get.exit

.loopexit.i266:                                   ; preds = %664, %680
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %31, i8 0, i64 %649, i1 false)
  br label %buchar_sparsematrix_get.exit

buchar_sparsematrix_get.exit:                     ; preds = %682, %.loopexit.i266
  %.0..0..0..fca.0.load86 = load double, ptr %31, align 8
  %.8..8..8..fca.1.gep88.sroa_idx = getelementptr inbounds nuw i8, ptr %31, i64 8
  %.8..8..8..fca.1.load89 = load double, ptr %.8..8..8..fca.1.gep88.sroa_idx, align 8
  %687 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.0..0..0..fca.0.load86) #32
  %688 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.8..8..8..fca.1.load89) #32
  %putchar.i267 = tail call i32 @putchar(i32 105)
  %putchar.i268 = tail call i32 @putchar(i32 10)
  %689 = load ptr, ptr @__bucle.src.5.added, align 8
  %690 = getelementptr inbounds nuw i8, ptr %689, i64 48
  %691 = load i64, ptr %690, align 8, !tbaa !116
  %692 = getelementptr inbounds nuw i8, ptr %689, i64 24
  %693 = load i64, ptr %692, align 8, !tbaa !117
  %694 = icmp slt i64 %693, 2
  br i1 %694, label %699, label %695

695:                                              ; preds = %buchar_sparsematrix_get.exit
  %696 = getelementptr inbounds nuw i8, ptr %689, i64 32
  %697 = load i64, ptr %696, align 8, !tbaa !118
  %698 = icmp sgt i64 %697, 0
  br i1 %698, label %700, label %699

699:                                              ; preds = %695, %buchar_sparsematrix_get.exit
  tail call void @buchar_sparse_index_error(i64 noundef 1, i64 noundef 0) #32
  unreachable

700:                                              ; preds = %695
  %701 = load ptr, ptr %689, align 8, !tbaa !34
  %702 = getelementptr inbounds nuw i8, ptr %701, i64 8
  %703 = load i64, ptr %702, align 8, !tbaa !31
  %704 = getelementptr i8, ptr %701, i64 16
  %705 = load i64, ptr %704, align 8, !tbaa !31
  %706 = getelementptr inbounds nuw i8, ptr %689, i64 8
  br label %707

707:                                              ; preds = %711, %700
  %708 = phi i64 [ %705, %700 ], [ %721, %711 ]
  %709 = phi i64 [ %703, %700 ], [ %722, %711 ]
  %710 = icmp slt i64 %709, %708
  br i1 %710, label %711, label %.loopexit.i270

711:                                              ; preds = %707
  %712 = sub i64 %708, %709
  %713 = sdiv i64 %712, 2
  %714 = add i64 %713, %709
  %715 = load ptr, ptr %706, align 8, !tbaa !49
  %716 = getelementptr inbounds i64, ptr %715, i64 %714
  %717 = load i64, ptr %716, align 8, !tbaa !31
  %718 = icmp eq i64 %717, 0
  %719 = icmp slt i64 %717, 0
  %720 = add i64 %714, 1
  %721 = select i1 %719, i64 %708, i64 %714
  %722 = select i1 %719, i64 %720, i64 %709
  br i1 %718, label %723, label %707, !llvm.loop !119

723:                                              ; preds = %711
  %724 = icmp sgt i64 %714, -1
  br i1 %724, label %725, label %.loopexit.i270

725:                                              ; preds = %723
  %726 = getelementptr inbounds nuw i8, ptr %689, i64 16
  %727 = load ptr, ptr %726, align 8, !tbaa !50
  %728 = mul i64 %714, %691
  %729 = getelementptr inbounds i8, ptr %727, i64 %728
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %32, ptr align 1 %729, i64 %691, i1 false)
  br label %buchar_sparsematrix_get.exit271

.loopexit.i270:                                   ; preds = %707, %723
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %32, i8 0, i64 %691, i1 false)
  br label %buchar_sparsematrix_get.exit271

buchar_sparsematrix_get.exit271:                  ; preds = %725, %.loopexit.i270
  %.0..0..0..fca.0.load80 = load double, ptr %32, align 8
  %.8..8..8..fca.1.gep82.sroa_idx = getelementptr inbounds nuw i8, ptr %32, i64 8
  %.8..8..8..fca.1.load83 = load double, ptr %.8..8..8..fca.1.gep82.sroa_idx, align 8
  %730 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.0..0..0..fca.0.load80) #32
  %731 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.8..8..8..fca.1.load83) #32
  %putchar.i272 = tail call i32 @putchar(i32 105)
  %putchar.i273 = tail call i32 @putchar(i32 10)
  %732 = load ptr, ptr @__bucle.src.10.subtracted, align 8
  %733 = getelementptr inbounds nuw i8, ptr %732, i64 48
  %734 = load i64, ptr %733, align 8, !tbaa !116
  %735 = getelementptr inbounds nuw i8, ptr %732, i64 24
  %736 = load i64, ptr %735, align 8, !tbaa !117
  %737 = icmp slt i64 %736, 1
  br i1 %737, label %742, label %738

738:                                              ; preds = %buchar_sparsematrix_get.exit271
  %739 = getelementptr inbounds nuw i8, ptr %732, i64 32
  %740 = load i64, ptr %739, align 8, !tbaa !118
  %741 = icmp sgt i64 %740, 1
  br i1 %741, label %743, label %742

742:                                              ; preds = %738, %buchar_sparsematrix_get.exit271
  tail call void @buchar_sparse_index_error(i64 noundef 0, i64 noundef 1) #32
  unreachable

743:                                              ; preds = %738
  %744 = load ptr, ptr %732, align 8, !tbaa !34
  %745 = load i64, ptr %744, align 8, !tbaa !31
  %746 = getelementptr i8, ptr %744, i64 8
  %747 = load i64, ptr %746, align 8, !tbaa !31
  %748 = getelementptr inbounds nuw i8, ptr %732, i64 8
  br label %749

749:                                              ; preds = %753, %743
  %750 = phi i64 [ %747, %743 ], [ %763, %753 ]
  %751 = phi i64 [ %745, %743 ], [ %764, %753 ]
  %752 = icmp slt i64 %751, %750
  br i1 %752, label %753, label %.loopexit.i275

753:                                              ; preds = %749
  %754 = sub i64 %750, %751
  %755 = sdiv i64 %754, 2
  %756 = add i64 %755, %751
  %757 = load ptr, ptr %748, align 8, !tbaa !49
  %758 = getelementptr inbounds i64, ptr %757, i64 %756
  %759 = load i64, ptr %758, align 8, !tbaa !31
  %760 = icmp eq i64 %759, 1
  %761 = icmp slt i64 %759, 1
  %762 = add i64 %756, 1
  %763 = select i1 %761, i64 %750, i64 %756
  %764 = select i1 %761, i64 %762, i64 %751
  br i1 %760, label %765, label %749, !llvm.loop !119

765:                                              ; preds = %753
  %766 = icmp sgt i64 %756, -1
  br i1 %766, label %767, label %.loopexit.i275

767:                                              ; preds = %765
  %768 = getelementptr inbounds nuw i8, ptr %732, i64 16
  %769 = load ptr, ptr %768, align 8, !tbaa !50
  %770 = mul i64 %756, %734
  %771 = getelementptr inbounds i8, ptr %769, i64 %770
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %33, ptr align 1 %771, i64 %734, i1 false)
  br label %buchar_sparsematrix_get.exit276

.loopexit.i275:                                   ; preds = %749, %765
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %33, i8 0, i64 %734, i1 false)
  br label %buchar_sparsematrix_get.exit276

buchar_sparsematrix_get.exit276:                  ; preds = %767, %.loopexit.i275
  %.0..0..0..fca.0.load74 = load double, ptr %33, align 8
  %.8..8..8..fca.1.gep76.sroa_idx = getelementptr inbounds nuw i8, ptr %33, i64 8
  %.8..8..8..fca.1.load77 = load double, ptr %.8..8..8..fca.1.gep76.sroa_idx, align 8
  %772 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.0..0..0..fca.0.load74) #32
  %773 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.8..8..8..fca.1.load77) #32
  %putchar.i277 = tail call i32 @putchar(i32 105)
  %putchar.i278 = tail call i32 @putchar(i32 10)
  %774 = load ptr, ptr @__bucle.src.10.subtracted, align 8
  %775 = getelementptr inbounds nuw i8, ptr %774, i64 48
  %776 = load i64, ptr %775, align 8, !tbaa !116
  %777 = getelementptr inbounds nuw i8, ptr %774, i64 24
  %778 = load i64, ptr %777, align 8, !tbaa !117
  %779 = icmp slt i64 %778, 2
  br i1 %779, label %784, label %780

780:                                              ; preds = %buchar_sparsematrix_get.exit276
  %781 = getelementptr inbounds nuw i8, ptr %774, i64 32
  %782 = load i64, ptr %781, align 8, !tbaa !118
  %783 = icmp sgt i64 %782, 0
  br i1 %783, label %785, label %784

784:                                              ; preds = %780, %buchar_sparsematrix_get.exit276
  tail call void @buchar_sparse_index_error(i64 noundef 1, i64 noundef 0) #32
  unreachable

785:                                              ; preds = %780
  %786 = load ptr, ptr %774, align 8, !tbaa !34
  %787 = getelementptr inbounds nuw i8, ptr %786, i64 8
  %788 = load i64, ptr %787, align 8, !tbaa !31
  %789 = getelementptr i8, ptr %786, i64 16
  %790 = load i64, ptr %789, align 8, !tbaa !31
  %791 = getelementptr inbounds nuw i8, ptr %774, i64 8
  br label %792

792:                                              ; preds = %796, %785
  %793 = phi i64 [ %790, %785 ], [ %806, %796 ]
  %794 = phi i64 [ %788, %785 ], [ %807, %796 ]
  %795 = icmp slt i64 %794, %793
  br i1 %795, label %796, label %.loopexit.i280

796:                                              ; preds = %792
  %797 = sub i64 %793, %794
  %798 = sdiv i64 %797, 2
  %799 = add i64 %798, %794
  %800 = load ptr, ptr %791, align 8, !tbaa !49
  %801 = getelementptr inbounds i64, ptr %800, i64 %799
  %802 = load i64, ptr %801, align 8, !tbaa !31
  %803 = icmp eq i64 %802, 0
  %804 = icmp slt i64 %802, 0
  %805 = add i64 %799, 1
  %806 = select i1 %804, i64 %793, i64 %799
  %807 = select i1 %804, i64 %805, i64 %794
  br i1 %803, label %808, label %792, !llvm.loop !119

808:                                              ; preds = %796
  %809 = icmp sgt i64 %799, -1
  br i1 %809, label %810, label %.loopexit.i280

810:                                              ; preds = %808
  %811 = getelementptr inbounds nuw i8, ptr %774, i64 16
  %812 = load ptr, ptr %811, align 8, !tbaa !50
  %813 = mul i64 %799, %776
  %814 = getelementptr inbounds i8, ptr %812, i64 %813
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %34, ptr align 1 %814, i64 %776, i1 false)
  br label %buchar_sparsematrix_get.exit281

.loopexit.i280:                                   ; preds = %792, %808
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %34, i8 0, i64 %776, i1 false)
  br label %buchar_sparsematrix_get.exit281

buchar_sparsematrix_get.exit281:                  ; preds = %810, %.loopexit.i280
  %.0..0..0..fca.0.load68 = load double, ptr %34, align 8
  %.8..8..8..fca.1.gep70.sroa_idx = getelementptr inbounds nuw i8, ptr %34, i64 8
  %.8..8..8..fca.1.load71 = load double, ptr %.8..8..8..fca.1.gep70.sroa_idx, align 8
  %815 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.0..0..0..fca.0.load68) #32
  %816 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.8..8..8..fca.1.load71) #32
  %putchar.i282 = tail call i32 @putchar(i32 105)
  %putchar.i283 = tail call i32 @putchar(i32 10)
  %817 = load ptr, ptr @__bucle.src.10.multiplied, align 8
  %818 = getelementptr inbounds nuw i8, ptr %817, i64 48
  %819 = load i64, ptr %818, align 8, !tbaa !116
  %820 = getelementptr inbounds nuw i8, ptr %817, i64 24
  %821 = load i64, ptr %820, align 8, !tbaa !117
  %822 = icmp slt i64 %821, 1
  br i1 %822, label %827, label %823

823:                                              ; preds = %buchar_sparsematrix_get.exit281
  %824 = getelementptr inbounds nuw i8, ptr %817, i64 32
  %825 = load i64, ptr %824, align 8, !tbaa !118
  %826 = icmp sgt i64 %825, 0
  br i1 %826, label %828, label %827

827:                                              ; preds = %823, %buchar_sparsematrix_get.exit281
  tail call void @buchar_sparse_index_error(i64 noundef 0, i64 noundef 0) #32
  unreachable

828:                                              ; preds = %823
  %829 = load ptr, ptr %817, align 8, !tbaa !34
  %830 = load i64, ptr %829, align 8, !tbaa !31
  %831 = getelementptr i8, ptr %829, i64 8
  %832 = load i64, ptr %831, align 8, !tbaa !31
  %833 = getelementptr inbounds nuw i8, ptr %817, i64 8
  br label %834

834:                                              ; preds = %838, %828
  %835 = phi i64 [ %832, %828 ], [ %848, %838 ]
  %836 = phi i64 [ %830, %828 ], [ %849, %838 ]
  %837 = icmp slt i64 %836, %835
  br i1 %837, label %838, label %.loopexit.i285

838:                                              ; preds = %834
  %839 = sub i64 %835, %836
  %840 = sdiv i64 %839, 2
  %841 = add i64 %840, %836
  %842 = load ptr, ptr %833, align 8, !tbaa !49
  %843 = getelementptr inbounds i64, ptr %842, i64 %841
  %844 = load i64, ptr %843, align 8, !tbaa !31
  %845 = icmp eq i64 %844, 0
  %846 = icmp slt i64 %844, 0
  %847 = add i64 %841, 1
  %848 = select i1 %846, i64 %835, i64 %841
  %849 = select i1 %846, i64 %847, i64 %836
  br i1 %845, label %850, label %834, !llvm.loop !119

850:                                              ; preds = %838
  %851 = icmp sgt i64 %841, -1
  br i1 %851, label %852, label %.loopexit.i285

852:                                              ; preds = %850
  %853 = getelementptr inbounds nuw i8, ptr %817, i64 16
  %854 = load ptr, ptr %853, align 8, !tbaa !50
  %855 = mul i64 %841, %819
  %856 = getelementptr inbounds i8, ptr %854, i64 %855
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %35, ptr align 1 %856, i64 %819, i1 false)
  br label %buchar_sparsematrix_get.exit286

.loopexit.i285:                                   ; preds = %834, %850
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %35, i8 0, i64 %819, i1 false)
  br label %buchar_sparsematrix_get.exit286

buchar_sparsematrix_get.exit286:                  ; preds = %852, %.loopexit.i285
  %.0..0..0..fca.0.load62 = load double, ptr %35, align 8
  %.8..8..8..fca.1.gep64.sroa_idx = getelementptr inbounds nuw i8, ptr %35, i64 8
  %.8..8..8..fca.1.load65 = load double, ptr %.8..8..8..fca.1.gep64.sroa_idx, align 8
  %857 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.0..0..0..fca.0.load62) #32
  %858 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.8..8..8..fca.1.load65) #32
  %putchar.i287 = tail call i32 @putchar(i32 105)
  %putchar.i288 = tail call i32 @putchar(i32 10)
  %859 = load ptr, ptr @__bucle.src.10.multiplied, align 8
  %860 = getelementptr inbounds nuw i8, ptr %859, i64 48
  %861 = load i64, ptr %860, align 8, !tbaa !116
  %862 = getelementptr inbounds nuw i8, ptr %859, i64 24
  %863 = load i64, ptr %862, align 8, !tbaa !117
  %864 = icmp slt i64 %863, 1
  br i1 %864, label %869, label %865

865:                                              ; preds = %buchar_sparsematrix_get.exit286
  %866 = getelementptr inbounds nuw i8, ptr %859, i64 32
  %867 = load i64, ptr %866, align 8, !tbaa !118
  %868 = icmp sgt i64 %867, 1
  br i1 %868, label %870, label %869

869:                                              ; preds = %865, %buchar_sparsematrix_get.exit286
  tail call void @buchar_sparse_index_error(i64 noundef 0, i64 noundef 1) #32
  unreachable

870:                                              ; preds = %865
  %871 = load ptr, ptr %859, align 8, !tbaa !34
  %872 = load i64, ptr %871, align 8, !tbaa !31
  %873 = getelementptr i8, ptr %871, i64 8
  %874 = load i64, ptr %873, align 8, !tbaa !31
  %875 = getelementptr inbounds nuw i8, ptr %859, i64 8
  br label %876

876:                                              ; preds = %880, %870
  %877 = phi i64 [ %874, %870 ], [ %890, %880 ]
  %878 = phi i64 [ %872, %870 ], [ %891, %880 ]
  %879 = icmp slt i64 %878, %877
  br i1 %879, label %880, label %.loopexit.i290

880:                                              ; preds = %876
  %881 = sub i64 %877, %878
  %882 = sdiv i64 %881, 2
  %883 = add i64 %882, %878
  %884 = load ptr, ptr %875, align 8, !tbaa !49
  %885 = getelementptr inbounds i64, ptr %884, i64 %883
  %886 = load i64, ptr %885, align 8, !tbaa !31
  %887 = icmp eq i64 %886, 1
  %888 = icmp slt i64 %886, 1
  %889 = add i64 %883, 1
  %890 = select i1 %888, i64 %877, i64 %883
  %891 = select i1 %888, i64 %889, i64 %878
  br i1 %887, label %892, label %876, !llvm.loop !119

892:                                              ; preds = %880
  %893 = icmp sgt i64 %883, -1
  br i1 %893, label %894, label %.loopexit.i290

894:                                              ; preds = %892
  %895 = getelementptr inbounds nuw i8, ptr %859, i64 16
  %896 = load ptr, ptr %895, align 8, !tbaa !50
  %897 = mul i64 %883, %861
  %898 = getelementptr inbounds i8, ptr %896, i64 %897
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %36, ptr align 1 %898, i64 %861, i1 false)
  br label %buchar_sparsematrix_get.exit291

.loopexit.i290:                                   ; preds = %876, %892
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %36, i8 0, i64 %861, i1 false)
  br label %buchar_sparsematrix_get.exit291

buchar_sparsematrix_get.exit291:                  ; preds = %894, %.loopexit.i290
  %.0..0..0..fca.0.load56 = load double, ptr %36, align 8
  %.8..8..8..fca.1.gep58.sroa_idx = getelementptr inbounds nuw i8, ptr %36, i64 8
  %.8..8..8..fca.1.load59 = load double, ptr %.8..8..8..fca.1.gep58.sroa_idx, align 8
  %899 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.0..0..0..fca.0.load56) #32
  %900 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.8..8..8..fca.1.load59) #32
  %putchar.i292 = tail call i32 @putchar(i32 105)
  %putchar.i293 = tail call i32 @putchar(i32 10)
  %901 = load ptr, ptr @__bucle.src.10.multiplied, align 8
  %902 = getelementptr inbounds nuw i8, ptr %901, i64 48
  %903 = load i64, ptr %902, align 8, !tbaa !116
  %904 = getelementptr inbounds nuw i8, ptr %901, i64 24
  %905 = load i64, ptr %904, align 8, !tbaa !117
  %906 = icmp slt i64 %905, 2
  br i1 %906, label %911, label %907

907:                                              ; preds = %buchar_sparsematrix_get.exit291
  %908 = getelementptr inbounds nuw i8, ptr %901, i64 32
  %909 = load i64, ptr %908, align 8, !tbaa !118
  %910 = icmp sgt i64 %909, 0
  br i1 %910, label %912, label %911

911:                                              ; preds = %907, %buchar_sparsematrix_get.exit291
  tail call void @buchar_sparse_index_error(i64 noundef 1, i64 noundef 0) #32
  unreachable

912:                                              ; preds = %907
  %913 = load ptr, ptr %901, align 8, !tbaa !34
  %914 = getelementptr inbounds nuw i8, ptr %913, i64 8
  %915 = load i64, ptr %914, align 8, !tbaa !31
  %916 = getelementptr i8, ptr %913, i64 16
  %917 = load i64, ptr %916, align 8, !tbaa !31
  %918 = getelementptr inbounds nuw i8, ptr %901, i64 8
  br label %919

919:                                              ; preds = %923, %912
  %920 = phi i64 [ %917, %912 ], [ %933, %923 ]
  %921 = phi i64 [ %915, %912 ], [ %934, %923 ]
  %922 = icmp slt i64 %921, %920
  br i1 %922, label %923, label %.loopexit.i295

923:                                              ; preds = %919
  %924 = sub i64 %920, %921
  %925 = sdiv i64 %924, 2
  %926 = add i64 %925, %921
  %927 = load ptr, ptr %918, align 8, !tbaa !49
  %928 = getelementptr inbounds i64, ptr %927, i64 %926
  %929 = load i64, ptr %928, align 8, !tbaa !31
  %930 = icmp eq i64 %929, 0
  %931 = icmp slt i64 %929, 0
  %932 = add i64 %926, 1
  %933 = select i1 %931, i64 %920, i64 %926
  %934 = select i1 %931, i64 %932, i64 %921
  br i1 %930, label %935, label %919, !llvm.loop !119

935:                                              ; preds = %923
  %936 = icmp sgt i64 %926, -1
  br i1 %936, label %937, label %.loopexit.i295

937:                                              ; preds = %935
  %938 = getelementptr inbounds nuw i8, ptr %901, i64 16
  %939 = load ptr, ptr %938, align 8, !tbaa !50
  %940 = mul i64 %926, %903
  %941 = getelementptr inbounds i8, ptr %939, i64 %940
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %37, ptr align 1 %941, i64 %903, i1 false)
  br label %buchar_sparsematrix_get.exit296

.loopexit.i295:                                   ; preds = %919, %935
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %37, i8 0, i64 %903, i1 false)
  br label %buchar_sparsematrix_get.exit296

buchar_sparsematrix_get.exit296:                  ; preds = %937, %.loopexit.i295
  %.0..0..0..fca.0.load50 = load double, ptr %37, align 8
  %.8..8..8..fca.1.gep52.sroa_idx = getelementptr inbounds nuw i8, ptr %37, i64 8
  %.8..8..8..fca.1.load53 = load double, ptr %.8..8..8..fca.1.gep52.sroa_idx, align 8
  %942 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.0..0..0..fca.0.load50) #32
  %943 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.8..8..8..fca.1.load53) #32
  %putchar.i297 = tail call i32 @putchar(i32 105)
  %putchar.i298 = tail call i32 @putchar(i32 10)
  %944 = load ptr, ptr @__bucle.src.14.integer_matrix, align 8
  %945 = getelementptr inbounds nuw i8, ptr %944, i64 24
  %946 = load i64, ptr %945, align 4
  %947 = getelementptr inbounds nuw i8, ptr %944, i64 32
  %948 = load i64, ptr %947, align 4
  %949 = alloca { double, double }, align 16
  store <2 x double> <double 0.000000e+00, double 1.000000e+00>, ptr %949, align 16
  %950 = load ptr, ptr %944, align 8
  %951 = getelementptr inbounds nuw i8, ptr %944, i64 8
  %952 = load ptr, ptr %951, align 8
  %953 = getelementptr inbounds nuw i8, ptr %944, i64 16
  %954 = load ptr, ptr %953, align 8
  call void @buchar_linalg_spscale_c128(ptr nonnull %38, ptr nonnull %39, ptr nonnull %40, ptr nonnull %41, ptr nonnull %42, ptr %950, ptr %952, ptr %954, i64 0, ptr nonnull %949, i64 2, i64 %946)
  %955 = load i32, ptr %38, align 8
  %.not166 = icmp eq i32 %955, 0
  br i1 %.not166, label %linalg.status.ok21, label %linalg.status.err20

linalg.status.err20:                              ; preds = %buchar_sparsematrix_get.exit296
  %956 = getelementptr inbounds nuw i8, ptr %38, i64 8
  %957 = load i64, ptr %956, align 8
  tail call void @buchar_linalg_status_error(ptr nonnull @.str.lit.532, i32 %955, i64 %957)
  unreachable

linalg.status.ok21:                               ; preds = %buchar_sparsematrix_get.exit296
  %958 = load ptr, ptr %39, align 8
  %959 = load ptr, ptr %40, align 8
  %960 = load ptr, ptr %41, align 8
  %961 = load i64, ptr %42, align 8
  %962 = tail call ptr @buchar_sparsematrix_adopt(ptr %958, ptr %959, ptr %960, i64 %946, i64 %948, i64 %961, i64 16)
  store ptr %962, ptr @__bucle.src.6.scaled, align 8
  %963 = load ptr, ptr @__bucle.src.14.complex_matrix, align 8
  %964 = getelementptr inbounds nuw i8, ptr %963, i64 24
  %965 = load i64, ptr %964, align 4
  %966 = getelementptr inbounds nuw i8, ptr %963, i64 32
  %967 = load i64, ptr %966, align 4
  %968 = alloca { double, double }, align 16
  store <2 x double> splat (double 1.000000e+00), ptr %968, align 16
  %969 = load ptr, ptr %963, align 8
  %970 = getelementptr inbounds nuw i8, ptr %963, i64 8
  %971 = load ptr, ptr %970, align 8
  %972 = getelementptr inbounds nuw i8, ptr %963, i64 16
  %973 = load ptr, ptr %972, align 8
  call void @buchar_linalg_spdivide_c128(ptr nonnull %43, ptr nonnull %44, ptr nonnull %45, ptr nonnull %46, ptr nonnull %47, ptr %969, ptr %971, ptr %973, i64 2, ptr nonnull %968, i64 2, i64 %965)
  %974 = load i32, ptr %43, align 8
  %.not171 = icmp eq i32 %974, 0
  br i1 %.not171, label %linalg.status.ok23, label %linalg.status.err22

linalg.status.err22:                              ; preds = %linalg.status.ok21
  %975 = getelementptr inbounds nuw i8, ptr %43, i64 8
  %976 = load i64, ptr %975, align 8
  tail call void @buchar_linalg_status_error(ptr nonnull @.str.lit.573, i32 %974, i64 %976)
  unreachable

linalg.status.ok23:                               ; preds = %linalg.status.ok21
  %977 = load ptr, ptr %44, align 8
  %978 = load ptr, ptr %45, align 8
  %979 = load ptr, ptr %46, align 8
  %980 = load i64, ptr %47, align 8
  %981 = tail call ptr @buchar_sparsematrix_adopt(ptr %977, ptr %978, ptr %979, i64 %965, i64 %967, i64 %980, i64 16)
  store ptr %981, ptr @__bucle.src.7.divided, align 8
  %982 = load ptr, ptr @__bucle.src.6.scaled, align 8
  %983 = getelementptr inbounds nuw i8, ptr %982, i64 48
  %984 = load i64, ptr %983, align 8, !tbaa !116
  %985 = getelementptr inbounds nuw i8, ptr %982, i64 24
  %986 = load i64, ptr %985, align 8, !tbaa !117
  %987 = icmp slt i64 %986, 1
  br i1 %987, label %992, label %988

988:                                              ; preds = %linalg.status.ok23
  %989 = getelementptr inbounds nuw i8, ptr %982, i64 32
  %990 = load i64, ptr %989, align 8, !tbaa !118
  %991 = icmp sgt i64 %990, 0
  br i1 %991, label %993, label %992

992:                                              ; preds = %988, %linalg.status.ok23
  tail call void @buchar_sparse_index_error(i64 noundef 0, i64 noundef 0) #32
  unreachable

993:                                              ; preds = %988
  %994 = load ptr, ptr %982, align 8, !tbaa !34
  %995 = load i64, ptr %994, align 8, !tbaa !31
  %996 = getelementptr i8, ptr %994, i64 8
  %997 = load i64, ptr %996, align 8, !tbaa !31
  %998 = getelementptr inbounds nuw i8, ptr %982, i64 8
  br label %999

999:                                              ; preds = %1003, %993
  %1000 = phi i64 [ %997, %993 ], [ %1013, %1003 ]
  %1001 = phi i64 [ %995, %993 ], [ %1014, %1003 ]
  %1002 = icmp slt i64 %1001, %1000
  br i1 %1002, label %1003, label %.loopexit.i300

1003:                                             ; preds = %999
  %1004 = sub i64 %1000, %1001
  %1005 = sdiv i64 %1004, 2
  %1006 = add i64 %1005, %1001
  %1007 = load ptr, ptr %998, align 8, !tbaa !49
  %1008 = getelementptr inbounds i64, ptr %1007, i64 %1006
  %1009 = load i64, ptr %1008, align 8, !tbaa !31
  %1010 = icmp eq i64 %1009, 0
  %1011 = icmp slt i64 %1009, 0
  %1012 = add i64 %1006, 1
  %1013 = select i1 %1011, i64 %1000, i64 %1006
  %1014 = select i1 %1011, i64 %1012, i64 %1001
  br i1 %1010, label %1015, label %999, !llvm.loop !119

1015:                                             ; preds = %1003
  %1016 = icmp sgt i64 %1006, -1
  br i1 %1016, label %1017, label %.loopexit.i300

1017:                                             ; preds = %1015
  %1018 = getelementptr inbounds nuw i8, ptr %982, i64 16
  %1019 = load ptr, ptr %1018, align 8, !tbaa !50
  %1020 = mul i64 %1006, %984
  %1021 = getelementptr inbounds i8, ptr %1019, i64 %1020
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %48, ptr align 1 %1021, i64 %984, i1 false)
  br label %buchar_sparsematrix_get.exit301

.loopexit.i300:                                   ; preds = %999, %1015
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %48, i8 0, i64 %984, i1 false)
  br label %buchar_sparsematrix_get.exit301

buchar_sparsematrix_get.exit301:                  ; preds = %1017, %.loopexit.i300
  %.0..0..0..fca.0.load44 = load double, ptr %48, align 8
  %.8..8..8..fca.1.gep46.sroa_idx = getelementptr inbounds nuw i8, ptr %48, i64 8
  %.8..8..8..fca.1.load47 = load double, ptr %.8..8..8..fca.1.gep46.sroa_idx, align 8
  %1022 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.0..0..0..fca.0.load44) #32
  %1023 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.8..8..8..fca.1.load47) #32
  %putchar.i302 = tail call i32 @putchar(i32 105)
  %putchar.i303 = tail call i32 @putchar(i32 10)
  %1024 = load ptr, ptr @__bucle.src.6.scaled, align 8
  %1025 = getelementptr inbounds nuw i8, ptr %1024, i64 48
  %1026 = load i64, ptr %1025, align 8, !tbaa !116
  %1027 = getelementptr inbounds nuw i8, ptr %1024, i64 24
  %1028 = load i64, ptr %1027, align 8, !tbaa !117
  %1029 = icmp slt i64 %1028, 1
  br i1 %1029, label %1034, label %1030

1030:                                             ; preds = %buchar_sparsematrix_get.exit301
  %1031 = getelementptr inbounds nuw i8, ptr %1024, i64 32
  %1032 = load i64, ptr %1031, align 8, !tbaa !118
  %1033 = icmp sgt i64 %1032, 1
  br i1 %1033, label %1035, label %1034

1034:                                             ; preds = %1030, %buchar_sparsematrix_get.exit301
  tail call void @buchar_sparse_index_error(i64 noundef 0, i64 noundef 1) #32
  unreachable

1035:                                             ; preds = %1030
  %1036 = load ptr, ptr %1024, align 8, !tbaa !34
  %1037 = load i64, ptr %1036, align 8, !tbaa !31
  %1038 = getelementptr i8, ptr %1036, i64 8
  %1039 = load i64, ptr %1038, align 8, !tbaa !31
  %1040 = getelementptr inbounds nuw i8, ptr %1024, i64 8
  br label %1041

1041:                                             ; preds = %1045, %1035
  %1042 = phi i64 [ %1039, %1035 ], [ %1055, %1045 ]
  %1043 = phi i64 [ %1037, %1035 ], [ %1056, %1045 ]
  %1044 = icmp slt i64 %1043, %1042
  br i1 %1044, label %1045, label %.loopexit.i305

1045:                                             ; preds = %1041
  %1046 = sub i64 %1042, %1043
  %1047 = sdiv i64 %1046, 2
  %1048 = add i64 %1047, %1043
  %1049 = load ptr, ptr %1040, align 8, !tbaa !49
  %1050 = getelementptr inbounds i64, ptr %1049, i64 %1048
  %1051 = load i64, ptr %1050, align 8, !tbaa !31
  %1052 = icmp eq i64 %1051, 1
  %1053 = icmp slt i64 %1051, 1
  %1054 = add i64 %1048, 1
  %1055 = select i1 %1053, i64 %1042, i64 %1048
  %1056 = select i1 %1053, i64 %1054, i64 %1043
  br i1 %1052, label %1057, label %1041, !llvm.loop !119

1057:                                             ; preds = %1045
  %1058 = icmp sgt i64 %1048, -1
  br i1 %1058, label %1059, label %.loopexit.i305

1059:                                             ; preds = %1057
  %1060 = getelementptr inbounds nuw i8, ptr %1024, i64 16
  %1061 = load ptr, ptr %1060, align 8, !tbaa !50
  %1062 = mul i64 %1048, %1026
  %1063 = getelementptr inbounds i8, ptr %1061, i64 %1062
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %49, ptr align 1 %1063, i64 %1026, i1 false)
  br label %buchar_sparsematrix_get.exit306

.loopexit.i305:                                   ; preds = %1041, %1057
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %49, i8 0, i64 %1026, i1 false)
  br label %buchar_sparsematrix_get.exit306

buchar_sparsematrix_get.exit306:                  ; preds = %1059, %.loopexit.i305
  %.0..0..0..fca.0.load38 = load double, ptr %49, align 8
  %.8..8..8..fca.1.gep40.sroa_idx = getelementptr inbounds nuw i8, ptr %49, i64 8
  %.8..8..8..fca.1.load41 = load double, ptr %.8..8..8..fca.1.gep40.sroa_idx, align 8
  %1064 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.0..0..0..fca.0.load38) #32
  %1065 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.8..8..8..fca.1.load41) #32
  %putchar.i307 = tail call i32 @putchar(i32 105)
  %putchar.i308 = tail call i32 @putchar(i32 10)
  %1066 = load ptr, ptr @__bucle.src.7.divided, align 8
  %1067 = getelementptr inbounds nuw i8, ptr %1066, i64 48
  %1068 = load i64, ptr %1067, align 8, !tbaa !116
  %1069 = getelementptr inbounds nuw i8, ptr %1066, i64 24
  %1070 = load i64, ptr %1069, align 8, !tbaa !117
  %1071 = icmp slt i64 %1070, 1
  br i1 %1071, label %1076, label %1072

1072:                                             ; preds = %buchar_sparsematrix_get.exit306
  %1073 = getelementptr inbounds nuw i8, ptr %1066, i64 32
  %1074 = load i64, ptr %1073, align 8, !tbaa !118
  %1075 = icmp sgt i64 %1074, 0
  br i1 %1075, label %1077, label %1076

1076:                                             ; preds = %1072, %buchar_sparsematrix_get.exit306
  tail call void @buchar_sparse_index_error(i64 noundef 0, i64 noundef 0) #32
  unreachable

1077:                                             ; preds = %1072
  %1078 = load ptr, ptr %1066, align 8, !tbaa !34
  %1079 = load i64, ptr %1078, align 8, !tbaa !31
  %1080 = getelementptr i8, ptr %1078, i64 8
  %1081 = load i64, ptr %1080, align 8, !tbaa !31
  %1082 = getelementptr inbounds nuw i8, ptr %1066, i64 8
  br label %1083

1083:                                             ; preds = %1087, %1077
  %1084 = phi i64 [ %1081, %1077 ], [ %1097, %1087 ]
  %1085 = phi i64 [ %1079, %1077 ], [ %1098, %1087 ]
  %1086 = icmp slt i64 %1085, %1084
  br i1 %1086, label %1087, label %.loopexit.i310

1087:                                             ; preds = %1083
  %1088 = sub i64 %1084, %1085
  %1089 = sdiv i64 %1088, 2
  %1090 = add i64 %1089, %1085
  %1091 = load ptr, ptr %1082, align 8, !tbaa !49
  %1092 = getelementptr inbounds i64, ptr %1091, i64 %1090
  %1093 = load i64, ptr %1092, align 8, !tbaa !31
  %1094 = icmp eq i64 %1093, 0
  %1095 = icmp slt i64 %1093, 0
  %1096 = add i64 %1090, 1
  %1097 = select i1 %1095, i64 %1084, i64 %1090
  %1098 = select i1 %1095, i64 %1096, i64 %1085
  br i1 %1094, label %1099, label %1083, !llvm.loop !119

1099:                                             ; preds = %1087
  %1100 = icmp sgt i64 %1090, -1
  br i1 %1100, label %1101, label %.loopexit.i310

1101:                                             ; preds = %1099
  %1102 = getelementptr inbounds nuw i8, ptr %1066, i64 16
  %1103 = load ptr, ptr %1102, align 8, !tbaa !50
  %1104 = mul i64 %1090, %1068
  %1105 = getelementptr inbounds i8, ptr %1103, i64 %1104
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %50, ptr align 1 %1105, i64 %1068, i1 false)
  br label %buchar_sparsematrix_get.exit311

.loopexit.i310:                                   ; preds = %1083, %1099
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %50, i8 0, i64 %1068, i1 false)
  br label %buchar_sparsematrix_get.exit311

buchar_sparsematrix_get.exit311:                  ; preds = %1101, %.loopexit.i310
  %.0..0..0..fca.0.load32 = load double, ptr %50, align 8
  %.8..8..8..fca.1.gep34.sroa_idx = getelementptr inbounds nuw i8, ptr %50, i64 8
  %.8..8..8..fca.1.load35 = load double, ptr %.8..8..8..fca.1.gep34.sroa_idx, align 8
  %1106 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.0..0..0..fca.0.load32) #32
  %1107 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.8..8..8..fca.1.load35) #32
  %putchar.i312 = tail call i32 @putchar(i32 105)
  %putchar.i313 = tail call i32 @putchar(i32 10)
  %1108 = load ptr, ptr @__bucle.src.7.divided, align 8
  %1109 = getelementptr inbounds nuw i8, ptr %1108, i64 48
  %1110 = load i64, ptr %1109, align 8, !tbaa !116
  %1111 = getelementptr inbounds nuw i8, ptr %1108, i64 24
  %1112 = load i64, ptr %1111, align 8, !tbaa !117
  %1113 = icmp slt i64 %1112, 2
  br i1 %1113, label %1118, label %1114

1114:                                             ; preds = %buchar_sparsematrix_get.exit311
  %1115 = getelementptr inbounds nuw i8, ptr %1108, i64 32
  %1116 = load i64, ptr %1115, align 8, !tbaa !118
  %1117 = icmp sgt i64 %1116, 1
  br i1 %1117, label %1119, label %1118

1118:                                             ; preds = %1114, %buchar_sparsematrix_get.exit311
  tail call void @buchar_sparse_index_error(i64 noundef 1, i64 noundef 1) #32
  unreachable

1119:                                             ; preds = %1114
  %1120 = load ptr, ptr %1108, align 8, !tbaa !34
  %1121 = getelementptr inbounds nuw i8, ptr %1120, i64 8
  %1122 = load i64, ptr %1121, align 8, !tbaa !31
  %1123 = getelementptr i8, ptr %1120, i64 16
  %1124 = load i64, ptr %1123, align 8, !tbaa !31
  %1125 = getelementptr inbounds nuw i8, ptr %1108, i64 8
  br label %1126

1126:                                             ; preds = %1130, %1119
  %1127 = phi i64 [ %1124, %1119 ], [ %1140, %1130 ]
  %1128 = phi i64 [ %1122, %1119 ], [ %1141, %1130 ]
  %1129 = icmp slt i64 %1128, %1127
  br i1 %1129, label %1130, label %.loopexit.i315

1130:                                             ; preds = %1126
  %1131 = sub i64 %1127, %1128
  %1132 = sdiv i64 %1131, 2
  %1133 = add i64 %1132, %1128
  %1134 = load ptr, ptr %1125, align 8, !tbaa !49
  %1135 = getelementptr inbounds i64, ptr %1134, i64 %1133
  %1136 = load i64, ptr %1135, align 8, !tbaa !31
  %1137 = icmp eq i64 %1136, 1
  %1138 = icmp slt i64 %1136, 1
  %1139 = add i64 %1133, 1
  %1140 = select i1 %1138, i64 %1127, i64 %1133
  %1141 = select i1 %1138, i64 %1139, i64 %1128
  br i1 %1137, label %1142, label %1126, !llvm.loop !119

1142:                                             ; preds = %1130
  %1143 = icmp sgt i64 %1133, -1
  br i1 %1143, label %1144, label %.loopexit.i315

1144:                                             ; preds = %1142
  %1145 = getelementptr inbounds nuw i8, ptr %1108, i64 16
  %1146 = load ptr, ptr %1145, align 8, !tbaa !50
  %1147 = mul i64 %1133, %1110
  %1148 = getelementptr inbounds i8, ptr %1146, i64 %1147
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %51, ptr align 1 %1148, i64 %1110, i1 false)
  br label %buchar_sparsematrix_get.exit316

.loopexit.i315:                                   ; preds = %1126, %1142
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %51, i8 0, i64 %1110, i1 false)
  br label %buchar_sparsematrix_get.exit316

buchar_sparsematrix_get.exit316:                  ; preds = %1144, %.loopexit.i315
  %.0..0..0..fca.0.load26 = load double, ptr %51, align 8
  %.8..8..8..fca.1.gep28.sroa_idx = getelementptr inbounds nuw i8, ptr %51, i64 8
  %.8..8..8..fca.1.load29 = load double, ptr %.8..8..8..fca.1.gep28.sroa_idx, align 8
  %1149 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.0..0..0..fca.0.load26) #32
  %1150 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.8..8..8..fca.1.load29) #32
  %putchar.i317 = tail call i32 @putchar(i32 105)
  %putchar.i318 = tail call i32 @putchar(i32 10)
  %1151 = load ptr, ptr @__bucle.src.14.complex_matrix, align 8
  %1152 = getelementptr inbounds nuw i8, ptr %1151, i64 24
  %1153 = load i64, ptr %1152, align 4
  %1154 = getelementptr inbounds nuw i8, ptr %1151, i64 32
  %1155 = load i64, ptr %1154, align 4
  %1156 = load ptr, ptr %1151, align 8
  %1157 = getelementptr inbounds nuw i8, ptr %1151, i64 8
  %1158 = load ptr, ptr %1157, align 8
  %1159 = getelementptr inbounds nuw i8, ptr %1151, i64 16
  %1160 = load ptr, ptr %1159, align 8
  call void @buchar_linalg_sptranspose_c128(ptr nonnull %52, ptr nonnull %53, ptr nonnull %54, ptr nonnull %55, ptr nonnull %56, ptr %1156, ptr %1158, ptr %1160, i64 %1153, i64 %1155, i64 0)
  %1161 = load i32, ptr %52, align 8
  %.not180 = icmp eq i32 %1161, 0
  br i1 %.not180, label %linalg.status.ok25, label %linalg.status.err24

linalg.status.err24:                              ; preds = %buchar_sparsematrix_get.exit316
  %1162 = getelementptr inbounds nuw i8, ptr %52, i64 8
  %1163 = load i64, ptr %1162, align 8
  tail call void @buchar_linalg_status_error(ptr nonnull @.str.lit.650, i32 %1161, i64 %1163)
  unreachable

linalg.status.ok25:                               ; preds = %buchar_sparsematrix_get.exit316
  %1164 = load ptr, ptr %53, align 8
  %1165 = load ptr, ptr %54, align 8
  %1166 = load ptr, ptr %55, align 8
  %1167 = load i64, ptr %56, align 8
  %1168 = tail call ptr @buchar_sparsematrix_adopt(ptr %1164, ptr %1165, ptr %1166, i64 %1155, i64 %1153, i64 %1167, i64 16)
  store ptr %1168, ptr @__bucle.src.10.transposed, align 8
  %1169 = load ptr, ptr @__bucle.src.14.complex_matrix, align 8
  %1170 = getelementptr inbounds nuw i8, ptr %1169, i64 24
  %1171 = load i64, ptr %1170, align 4
  %1172 = getelementptr inbounds nuw i8, ptr %1169, i64 32
  %1173 = load i64, ptr %1172, align 4
  %1174 = load ptr, ptr %1169, align 8
  %1175 = getelementptr inbounds nuw i8, ptr %1169, i64 8
  %1176 = load ptr, ptr %1175, align 8
  %1177 = getelementptr inbounds nuw i8, ptr %1169, i64 16
  %1178 = load ptr, ptr %1177, align 8
  call void @buchar_linalg_sptranspose_c128(ptr nonnull %57, ptr nonnull %58, ptr nonnull %59, ptr nonnull %60, ptr nonnull %61, ptr %1174, ptr %1176, ptr %1178, i64 %1171, i64 %1173, i64 1)
  %1179 = load i32, ptr %57, align 8
  %.not181 = icmp eq i32 %1179, 0
  br i1 %.not181, label %linalg.status.ok27, label %linalg.status.err26

linalg.status.err26:                              ; preds = %linalg.status.ok25
  %1180 = getelementptr inbounds nuw i8, ptr %57, i64 8
  %1181 = load i64, ptr %1180, align 8
  tail call void @buchar_linalg_status_error(ptr nonnull @.str.lit.683, i32 %1179, i64 %1181)
  unreachable

linalg.status.ok27:                               ; preds = %linalg.status.ok25
  %1182 = load ptr, ptr %58, align 8
  %1183 = load ptr, ptr %59, align 8
  %1184 = load ptr, ptr %60, align 8
  %1185 = load i64, ptr %61, align 8
  %1186 = tail call ptr @buchar_sparsematrix_adopt(ptr %1182, ptr %1183, ptr %1184, i64 %1173, i64 %1171, i64 %1185, i64 16)
  store ptr %1186, ptr @__bucle.src.9.adjointed, align 8
  %1187 = load ptr, ptr @__bucle.src.10.transposed, align 8
  %1188 = getelementptr inbounds nuw i8, ptr %1187, i64 48
  %1189 = load i64, ptr %1188, align 8, !tbaa !116
  %1190 = getelementptr inbounds nuw i8, ptr %1187, i64 24
  %1191 = load i64, ptr %1190, align 8, !tbaa !117
  %1192 = icmp slt i64 %1191, 2
  br i1 %1192, label %1197, label %1193

1193:                                             ; preds = %linalg.status.ok27
  %1194 = getelementptr inbounds nuw i8, ptr %1187, i64 32
  %1195 = load i64, ptr %1194, align 8, !tbaa !118
  %1196 = icmp sgt i64 %1195, 0
  br i1 %1196, label %1198, label %1197

1197:                                             ; preds = %1193, %linalg.status.ok27
  tail call void @buchar_sparse_index_error(i64 noundef 1, i64 noundef 0) #32
  unreachable

1198:                                             ; preds = %1193
  %1199 = load ptr, ptr %1187, align 8, !tbaa !34
  %1200 = getelementptr inbounds nuw i8, ptr %1199, i64 8
  %1201 = load i64, ptr %1200, align 8, !tbaa !31
  %1202 = getelementptr i8, ptr %1199, i64 16
  %1203 = load i64, ptr %1202, align 8, !tbaa !31
  %1204 = getelementptr inbounds nuw i8, ptr %1187, i64 8
  br label %1205

1205:                                             ; preds = %1209, %1198
  %1206 = phi i64 [ %1203, %1198 ], [ %1219, %1209 ]
  %1207 = phi i64 [ %1201, %1198 ], [ %1220, %1209 ]
  %1208 = icmp slt i64 %1207, %1206
  br i1 %1208, label %1209, label %.loopexit.i320

1209:                                             ; preds = %1205
  %1210 = sub i64 %1206, %1207
  %1211 = sdiv i64 %1210, 2
  %1212 = add i64 %1211, %1207
  %1213 = load ptr, ptr %1204, align 8, !tbaa !49
  %1214 = getelementptr inbounds i64, ptr %1213, i64 %1212
  %1215 = load i64, ptr %1214, align 8, !tbaa !31
  %1216 = icmp eq i64 %1215, 0
  %1217 = icmp slt i64 %1215, 0
  %1218 = add i64 %1212, 1
  %1219 = select i1 %1217, i64 %1206, i64 %1212
  %1220 = select i1 %1217, i64 %1218, i64 %1207
  br i1 %1216, label %1221, label %1205, !llvm.loop !119

1221:                                             ; preds = %1209
  %1222 = icmp sgt i64 %1212, -1
  br i1 %1222, label %1223, label %.loopexit.i320

1223:                                             ; preds = %1221
  %1224 = getelementptr inbounds nuw i8, ptr %1187, i64 16
  %1225 = load ptr, ptr %1224, align 8, !tbaa !50
  %1226 = mul i64 %1212, %1189
  %1227 = getelementptr inbounds i8, ptr %1225, i64 %1226
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %62, ptr align 1 %1227, i64 %1189, i1 false)
  br label %buchar_sparsematrix_get.exit321

.loopexit.i320:                                   ; preds = %1205, %1221
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %62, i8 0, i64 %1189, i1 false)
  br label %buchar_sparsematrix_get.exit321

buchar_sparsematrix_get.exit321:                  ; preds = %1223, %.loopexit.i320
  %.0..0..0..fca.0.load20 = load double, ptr %62, align 8
  %.8..8..8..fca.1.gep22.sroa_idx = getelementptr inbounds nuw i8, ptr %62, i64 8
  %.8..8..8..fca.1.load23 = load double, ptr %.8..8..8..fca.1.gep22.sroa_idx, align 8
  %1228 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.0..0..0..fca.0.load20) #32
  %1229 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.8..8..8..fca.1.load23) #32
  %putchar.i322 = tail call i32 @putchar(i32 105)
  %putchar.i323 = tail call i32 @putchar(i32 10)
  %1230 = load ptr, ptr @__bucle.src.9.adjointed, align 8
  %1231 = getelementptr inbounds nuw i8, ptr %1230, i64 48
  %1232 = load i64, ptr %1231, align 8, !tbaa !116
  %1233 = getelementptr inbounds nuw i8, ptr %1230, i64 24
  %1234 = load i64, ptr %1233, align 8, !tbaa !117
  %1235 = icmp slt i64 %1234, 2
  br i1 %1235, label %1240, label %1236

1236:                                             ; preds = %buchar_sparsematrix_get.exit321
  %1237 = getelementptr inbounds nuw i8, ptr %1230, i64 32
  %1238 = load i64, ptr %1237, align 8, !tbaa !118
  %1239 = icmp sgt i64 %1238, 0
  br i1 %1239, label %1241, label %1240

1240:                                             ; preds = %1236, %buchar_sparsematrix_get.exit321
  tail call void @buchar_sparse_index_error(i64 noundef 1, i64 noundef 0) #32
  unreachable

1241:                                             ; preds = %1236
  %1242 = load ptr, ptr %1230, align 8, !tbaa !34
  %1243 = getelementptr inbounds nuw i8, ptr %1242, i64 8
  %1244 = load i64, ptr %1243, align 8, !tbaa !31
  %1245 = getelementptr i8, ptr %1242, i64 16
  %1246 = load i64, ptr %1245, align 8, !tbaa !31
  %1247 = getelementptr inbounds nuw i8, ptr %1230, i64 8
  br label %1248

1248:                                             ; preds = %1252, %1241
  %1249 = phi i64 [ %1246, %1241 ], [ %1262, %1252 ]
  %1250 = phi i64 [ %1244, %1241 ], [ %1263, %1252 ]
  %1251 = icmp slt i64 %1250, %1249
  br i1 %1251, label %1252, label %.loopexit.i325

1252:                                             ; preds = %1248
  %1253 = sub i64 %1249, %1250
  %1254 = sdiv i64 %1253, 2
  %1255 = add i64 %1254, %1250
  %1256 = load ptr, ptr %1247, align 8, !tbaa !49
  %1257 = getelementptr inbounds i64, ptr %1256, i64 %1255
  %1258 = load i64, ptr %1257, align 8, !tbaa !31
  %1259 = icmp eq i64 %1258, 0
  %1260 = icmp slt i64 %1258, 0
  %1261 = add i64 %1255, 1
  %1262 = select i1 %1260, i64 %1249, i64 %1255
  %1263 = select i1 %1260, i64 %1261, i64 %1250
  br i1 %1259, label %1264, label %1248, !llvm.loop !119

1264:                                             ; preds = %1252
  %1265 = icmp sgt i64 %1255, -1
  br i1 %1265, label %1266, label %.loopexit.i325

1266:                                             ; preds = %1264
  %1267 = getelementptr inbounds nuw i8, ptr %1230, i64 16
  %1268 = load ptr, ptr %1267, align 8, !tbaa !50
  %1269 = mul i64 %1255, %1232
  %1270 = getelementptr inbounds i8, ptr %1268, i64 %1269
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %63, ptr align 1 %1270, i64 %1232, i1 false)
  br label %buchar_sparsematrix_get.exit326

.loopexit.i325:                                   ; preds = %1248, %1264
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %63, i8 0, i64 %1232, i1 false)
  br label %buchar_sparsematrix_get.exit326

buchar_sparsematrix_get.exit326:                  ; preds = %1266, %.loopexit.i325
  %.0..0..0..fca.0.load = load double, ptr %63, align 8
  %.8..8..8..fca.1.gep.sroa_idx = getelementptr inbounds nuw i8, ptr %63, i64 8
  %.8..8..8..fca.1.load = load double, ptr %.8..8..8..fca.1.gep.sroa_idx, align 8
  %1271 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.0..0..0..fca.0.load) #32
  %1272 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.8..8..8..fca.1.load) #32
  %putchar.i327 = tail call i32 @putchar(i32 105)
  %putchar.i328 = tail call i32 @putchar(i32 10)
  store i64 2, ptr %64, align 8
  %1273 = call noundef nonnull align 8 dereferenceable(48) ptr @buchar_dynarray_new_shaped(i64 1, i64 16, ptr nonnull %64)
  %1274 = load ptr, ptr %1273, align 8, !tbaa !89
  %1275 = getelementptr inbounds nuw i8, ptr %1273, i64 24
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %1274, i8 0, i64 16, i1 false)
  %1276 = load ptr, ptr %1273, align 8, !tbaa !89
  %1277 = load i64, ptr %1275, align 8, !tbaa !90
  %1278 = getelementptr inbounds i8, ptr %1276, i64 %1277
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %1278, i8 0, i64 16, i1 false)
  store ptr %1273, ptr @__bucle.src.12.product_into, align 8
  %1279 = load ptr, ptr @__bucle.src.14.integer_matrix, align 8
  %1280 = load ptr, ptr @__bucle.src.14.complex_vector, align 8
  %1281 = getelementptr inbounds nuw i8, ptr %1280, i64 40
  %1282 = load i64, ptr %1281, align 8, !tbaa !90
  %1283 = getelementptr inbounds nuw i8, ptr %1279, i64 32
  %1284 = load i64, ptr %1283, align 4
  %.not194 = icmp eq i64 %1282, %1284
  br i1 %.not194, label %linalg.extent.ok29, label %linalg.extent.err28

linalg.extent.err28:                              ; preds = %buchar_sparsematrix_get.exit326
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.755, ptr nonnull @.str.lit.831, i64 %1284, i64 %1282)
  unreachable

linalg.extent.ok29:                               ; preds = %buchar_sparsematrix_get.exit326
  %1285 = getelementptr inbounds nuw i8, ptr %1279, i64 24
  %1286 = load i64, ptr %1285, align 4
  %1287 = getelementptr inbounds nuw i8, ptr %1273, i64 40
  %1288 = load i64, ptr %1287, align 8, !tbaa !90
  %.not195 = icmp eq i64 %1288, %1286
  br i1 %.not195, label %linalg.extent.ok31, label %linalg.extent.err30

linalg.extent.err30:                              ; preds = %linalg.extent.ok29
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.755, ptr nonnull @.str.lit.838, i64 %1286, i64 %1288)
  unreachable

linalg.extent.ok31:                               ; preds = %linalg.extent.ok29
  %1289 = load ptr, ptr %1273, align 8, !tbaa !89
  %1290 = load ptr, ptr %1279, align 8
  %1291 = getelementptr inbounds nuw i8, ptr %1279, i64 8
  %1292 = load ptr, ptr %1291, align 8
  %1293 = getelementptr inbounds nuw i8, ptr %1279, i64 16
  %1294 = load ptr, ptr %1293, align 8
  %1295 = load ptr, ptr %1280, align 8, !tbaa !89
  tail call void @llvm.experimental.noalias.scope.decl(metadata !120)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !123)
  %1296 = icmp sgt i64 %1286, 0
  br i1 %1296, label %1297, label %buchar_linalg_spmv_c128.exit334.thread

1297:                                             ; preds = %linalg.extent.ok31
  %1298 = load i64, ptr %1290, align 8, !tbaa !31, !alias.scope !120, !noalias !123
  br label %1299

1299:                                             ; preds = %.loopexit.i329, %1297
  %1300 = phi i64 [ %1304, %.loopexit.i329 ], [ %1298, %1297 ]
  %1301 = phi i64 [ %1302, %.loopexit.i329 ], [ 0, %1297 ]
  %1302 = add nuw nsw i64 %1301, 1
  %1303 = getelementptr inbounds nuw i64, ptr %1290, i64 %1302
  %1304 = load i64, ptr %1303, align 8, !tbaa !31, !alias.scope !120, !noalias !123
  %1305 = icmp slt i64 %1300, %1304
  br i1 %1305, label %.preheader.i332, label %.loopexit.i329

.loopexit.i329:                                   ; preds = %.preheader.i332, %1299
  %1306 = phi <2 x double> [ zeroinitializer, %1299 ], [ %1331, %.preheader.i332 ]
  %1307 = getelementptr inbounds nuw { double, double }, ptr %1289, i64 %1301
  store <2 x double> %1306, ptr %1307, align 8, !tbaa !97, !noalias !125
  %1308 = icmp eq i64 %1302, %1286
  br i1 %1308, label %buchar_dynarray_addr1.exit335, label %1299, !llvm.loop !100

.preheader.i332:                                  ; preds = %1299, %.preheader.i332
  %1309 = phi i64 [ %1332, %.preheader.i332 ], [ %1300, %1299 ]
  %1310 = phi <2 x double> [ %1331, %.preheader.i332 ], [ zeroinitializer, %1299 ]
  %1311 = getelementptr inbounds i64, ptr %1294, i64 %1309
  %1312 = load i64, ptr %1311, align 8, !tbaa !31, !noalias !126
  %1313 = sitofp i64 %1312 to double
  %1314 = insertelement <2 x double> <double poison, double 0.000000e+00>, double %1313, i64 0
  %1315 = getelementptr inbounds i64, ptr %1292, i64 %1309
  %1316 = load i64, ptr %1315, align 8, !tbaa !31, !alias.scope !123, !noalias !120
  %1317 = getelementptr inbounds { double, double }, ptr %1295, i64 %1316
  %1318 = load double, ptr %1317, align 8, !tbaa !97, !noalias !125
  %1319 = getelementptr inbounds nuw i8, ptr %1317, i64 8
  %1320 = load double, ptr %1319, align 8, !tbaa !97, !noalias !125
  %1321 = insertelement <2 x double> poison, double %1318, i64 0
  %1322 = shufflevector <2 x double> %1321, <2 x double> poison, <2 x i32> zeroinitializer
  %1323 = fmul <2 x double> %1314, %1322
  %1324 = insertelement <2 x double> poison, double %1320, i64 0
  %1325 = shufflevector <2 x double> %1314, <2 x double> poison, <2 x i32> <i32 1, i32 0>
  %1326 = shufflevector <2 x double> %1324, <2 x double> poison, <2 x i32> zeroinitializer
  %1327 = fmul <2 x double> %1325, %1326
  %1328 = fsub <2 x double> %1323, %1327
  %1329 = fadd <2 x double> %1323, %1327
  %1330 = shufflevector <2 x double> %1328, <2 x double> %1329, <2 x i32> <i32 0, i32 3>
  %1331 = fadd <2 x double> %1310, %1330
  %1332 = add nsw i64 %1309, 1
  %1333 = icmp eq i64 %1332, %1304
  br i1 %1333, label %.loopexit.i329, label %.preheader.i332, !llvm.loop !104

buchar_linalg_spmv_c128.exit334.thread:           ; preds = %linalg.extent.ok31
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 0, i64 noundef %1286)
  unreachable

buchar_dynarray_addr1.exit335:                    ; preds = %.loopexit.i329
  %.unpack196 = load double, ptr %1289, align 8
  %.elt197 = getelementptr inbounds nuw i8, ptr %1289, i64 8
  %.unpack198 = load double, ptr %.elt197, align 8
  %1334 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack196) #32
  %1335 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack198) #32
  %putchar.i336 = tail call i32 @putchar(i32 105)
  %putchar.i337 = tail call i32 @putchar(i32 10)
  %1336 = load ptr, ptr @__bucle.src.12.product_into, align 8, !tbaa !89, !nonnull !52, !dereferenceable !114, !align !115, !noundef !52
  %1337 = getelementptr inbounds nuw i8, ptr %1336, i64 40
  %1338 = load i64, ptr %1337, align 8, !tbaa !90
  %1339 = icmp sgt i64 %1338, 1
  br i1 %1339, label %buchar_dynarray_addr1.exit338, label %1340

1340:                                             ; preds = %buchar_dynarray_addr1.exit335
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 1, i64 noundef %1338)
  unreachable

buchar_dynarray_addr1.exit338:                    ; preds = %buchar_dynarray_addr1.exit335
  %1341 = load ptr, ptr %1336, align 8, !tbaa !89
  %1342 = getelementptr inbounds nuw i8, ptr %1336, i64 24
  %1343 = load i64, ptr %1342, align 8, !tbaa !90
  %1344 = getelementptr inbounds i8, ptr %1341, i64 %1343
  %.unpack201 = load double, ptr %1344, align 8
  %.elt202 = getelementptr inbounds nuw i8, ptr %1344, i64 8
  %.unpack203 = load double, ptr %.elt202, align 8
  %1345 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack201) #32
  %1346 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack203) #32
  %putchar.i339 = tail call i32 @putchar(i32 105)
  %putchar.i340 = tail call i32 @putchar(i32 10)
  store i64 2, ptr %65, align 8
  %1347 = call noundef nonnull align 8 dereferenceable(48) ptr @buchar_dynarray_new_shaped(i64 1, i64 16, ptr nonnull %65)
  %1348 = load ptr, ptr %1347, align 8, !tbaa !89
  %1349 = getelementptr inbounds nuw i8, ptr %1347, i64 24
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %1348, i8 0, i64 16, i1 false)
  %1350 = load ptr, ptr %1347, align 8, !tbaa !89
  %1351 = load i64, ptr %1349, align 8, !tbaa !90
  %1352 = getelementptr inbounds i8, ptr %1350, i64 %1351
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %1352, i8 0, i64 16, i1 false)
  store ptr %1347, ptr @__bucle.src.14.transpose_into, align 8
  %1353 = load ptr, ptr @__bucle.src.14.complex_matrix, align 8
  %1354 = load ptr, ptr @__bucle.src.14.integer_vector, align 8
  %1355 = getelementptr inbounds nuw i8, ptr %1354, i64 40
  %1356 = load i64, ptr %1355, align 8, !tbaa !90
  %1357 = getelementptr inbounds nuw i8, ptr %1353, i64 24
  %1358 = load i64, ptr %1357, align 4
  %.not214 = icmp eq i64 %1356, %1358
  br i1 %.not214, label %linalg.extent.ok33, label %linalg.extent.err32

linalg.extent.err32:                              ; preds = %buchar_dynarray_addr1.exit338
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.844, ptr nonnull @.str.lit.831, i64 %1358, i64 %1356)
  unreachable

linalg.extent.ok33:                               ; preds = %buchar_dynarray_addr1.exit338
  %1359 = getelementptr inbounds nuw i8, ptr %1353, i64 32
  %1360 = load i64, ptr %1359, align 4
  %1361 = getelementptr inbounds nuw i8, ptr %1347, i64 40
  %1362 = load i64, ptr %1361, align 8, !tbaa !90
  %.not215 = icmp eq i64 %1362, %1360
  br i1 %.not215, label %linalg.extent.ok35, label %linalg.extent.err34

linalg.extent.err34:                              ; preds = %linalg.extent.ok33
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.844, ptr nonnull @.str.lit.838, i64 %1360, i64 %1362)
  unreachable

linalg.extent.ok35:                               ; preds = %linalg.extent.ok33
  %1363 = load ptr, ptr %1354, align 8, !tbaa !89
  %1364 = load ptr, ptr %1347, align 8, !tbaa !89
  %1365 = icmp slt i64 %1356, 1
  %1366 = icmp slt i64 %1360, 1
  %1367 = or i1 %1365, %1366
  br i1 %1367, label %buchar_linalg_require_no_overlap.exit, label %1368

1368:                                             ; preds = %linalg.extent.ok35
  %1369 = ptrtoint ptr %1363 to i64
  %1370 = ptrtoint ptr %1364 to i64
  %1371 = sub i64 %1369, %1370
  %1372 = and i64 %1371, 15
  %1373 = icmp ne i64 %1372, 0
  br label %1374

1374:                                             ; preds = %1383, %1368
  %1375 = phi i64 [ 0, %1368 ], [ %1384, %1383 ]
  %1376 = shl i64 %1375, 4
  %1377 = add i64 %1371, %1376
  %1378 = sdiv i64 %1377, 16
  %1379 = icmp uge i64 %1378, %1360
  %.not6.i = or i1 %1373, %1379
  br i1 %.not6.i, label %1383, label %1380

1380:                                             ; preds = %1374
  %1381 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.12.137, ptr noundef nonnull @.str.2.116) #32
  %1382 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.12.137, ptr noundef nonnull @.str.lit.844) #32
  %puts.i = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #34
  unreachable

1383:                                             ; preds = %1374
  %1384 = add nuw nsw i64 %1375, 1
  %1385 = icmp eq i64 %1384, %1356
  br i1 %1385, label %buchar_linalg_require_no_overlap.exit, label %1374, !llvm.loop !129

buchar_linalg_require_no_overlap.exit:            ; preds = %1383, %linalg.extent.ok35
  %1386 = load ptr, ptr %1353, align 8
  %1387 = getelementptr inbounds nuw i8, ptr %1353, i64 8
  %1388 = load ptr, ptr %1387, align 8
  %1389 = getelementptr inbounds nuw i8, ptr %1353, i64 16
  %1390 = load ptr, ptr %1389, align 8
  tail call void @llvm.experimental.noalias.scope.decl(metadata !130)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !133)
  %1391 = icmp sgt i64 %1360, 0
  br i1 %1391, label %1392, label %.loopexit6.i

1392:                                             ; preds = %buchar_linalg_require_no_overlap.exit
  %1393 = and i64 %1360, 7
  %1394 = icmp samesign ult i64 %1360, 8
  br i1 %1394, label %.loopexit6.i.loopexit, label %1395

1395:                                             ; preds = %1392
  %1396 = and i64 %1360, 9223372036854775800
  br label %1404

1397:                                             ; preds = %1404
  %1398 = icmp eq i64 %1393, 0
  br i1 %1398, label %.loopexit6.i, label %.loopexit6.i.loopexit

.loopexit6.i.loopexit:                            ; preds = %1397, %1392
  %1399 = phi i64 [ 0, %1392 ], [ %1396, %1397 ]
  %1400 = icmp ne i64 %1393, 0
  tail call void @llvm.assume(i1 %1400)
  %1401 = shl i64 %1399, 4
  %scevgep = getelementptr nuw i8, ptr %1364, i64 %1401
  %1402 = shl nuw nsw i64 %1393, 4
  tail call void @llvm.memset.p0.i64(ptr align 8 %scevgep, i8 0, i64 %1402, i1 false), !noalias !135
  br label %.loopexit6.i

.loopexit6.i:                                     ; preds = %.loopexit6.i.loopexit, %1397, %buchar_linalg_require_no_overlap.exit
  %1403 = icmp sgt i64 %1356, 0
  br i1 %1403, label %.preheader.i345.preheader, label %buchar_linalg_spmvt_c128.exit

.preheader.i345.preheader:                        ; preds = %.loopexit6.i
  %.pre = load i64, ptr %1386, align 8, !tbaa !31, !alias.scope !130, !noalias !133
  br label %.preheader.i345

1404:                                             ; preds = %1404, %1395
  %1405 = phi i64 [ 0, %1395 ], [ %1407, %1404 ]
  %1406 = getelementptr inbounds nuw { double, double }, ptr %1364, i64 %1405
  %1407 = add nuw nsw i64 %1405, 8
  %1408 = icmp eq i64 %1407, %1396
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(128) %1406, i8 0, i64 128, i1 false)
  br i1 %1408, label %1397, label %1404, !llvm.loop !136

.loopexit.i346:                                   ; preds = %1422, %.preheader.i345
  %1409 = icmp eq i64 %1416, %1356
  br i1 %1409, label %buchar_linalg_spmvt_c128.exit, label %.preheader.i345, !llvm.loop !137

.preheader.i345:                                  ; preds = %.preheader.i345.preheader, %.loopexit.i346
  %1410 = phi i64 [ %1418, %.loopexit.i346 ], [ %.pre, %.preheader.i345.preheader ]
  %1411 = phi i64 [ %1416, %.loopexit.i346 ], [ 0, %.preheader.i345.preheader ]
  %1412 = getelementptr inbounds nuw i64, ptr %1363, i64 %1411
  %1413 = load i64, ptr %1412, align 8, !tbaa !31, !noalias !138
  %1414 = sitofp i64 %1413 to double
  %1415 = insertelement <2 x double> <double poison, double 0.000000e+00>, double %1414, i64 0
  %1416 = add nuw nsw i64 %1411, 1
  %1417 = getelementptr inbounds nuw i64, ptr %1386, i64 %1416
  %1418 = load i64, ptr %1417, align 8, !tbaa !31, !alias.scope !130, !noalias !133
  %1419 = icmp slt i64 %1410, %1418
  br i1 %1419, label %1420, label %.loopexit.i346

1420:                                             ; preds = %.preheader.i345
  %1421 = shufflevector <2 x double> %1415, <2 x double> poison, <2 x i32> <i32 1, i32 0>
  br label %1422

1422:                                             ; preds = %1422, %1420
  %1423 = phi i64 [ %1442, %1422 ], [ %1410, %1420 ]
  %1424 = getelementptr inbounds { double, double }, ptr %1390, i64 %1423
  %1425 = load double, ptr %1424, align 8, !tbaa !97, !noalias !135
  %1426 = getelementptr inbounds nuw i8, ptr %1424, i64 8
  %1427 = load double, ptr %1426, align 8, !tbaa !97, !noalias !135
  %1428 = getelementptr inbounds i64, ptr %1388, i64 %1423
  %1429 = load i64, ptr %1428, align 8, !tbaa !31, !alias.scope !133, !noalias !130
  %1430 = getelementptr inbounds { double, double }, ptr %1364, i64 %1429
  %1431 = insertelement <2 x double> poison, double %1425, i64 0
  %1432 = shufflevector <2 x double> %1431, <2 x double> poison, <2 x i32> zeroinitializer
  %1433 = fmul <2 x double> %1415, %1432
  %1434 = insertelement <2 x double> poison, double %1427, i64 0
  %1435 = shufflevector <2 x double> %1434, <2 x double> poison, <2 x i32> zeroinitializer
  %1436 = fmul <2 x double> %1421, %1435
  %1437 = fsub <2 x double> %1433, %1436
  %1438 = fadd <2 x double> %1433, %1436
  %1439 = shufflevector <2 x double> %1437, <2 x double> %1438, <2 x i32> <i32 0, i32 3>
  %1440 = load <2 x double>, ptr %1430, align 8, !tbaa !97, !noalias !135
  %1441 = fadd <2 x double> %1440, %1439
  store <2 x double> %1441, ptr %1430, align 8, !tbaa !97, !noalias !135
  %1442 = add nsw i64 %1423, 1
  %1443 = icmp eq i64 %1442, %1418
  br i1 %1443, label %.loopexit.i346, label %1422, !llvm.loop !141

buchar_linalg_spmvt_c128.exit:                    ; preds = %.loopexit.i346, %.loopexit6.i
  %1444 = load i64, ptr %1361, align 8, !tbaa !90
  %1445 = icmp sgt i64 %1444, 0
  br i1 %1445, label %buchar_dynarray_addr1.exit348, label %1446

1446:                                             ; preds = %buchar_linalg_spmvt_c128.exit
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 0, i64 noundef %1444)
  unreachable

buchar_dynarray_addr1.exit348:                    ; preds = %buchar_linalg_spmvt_c128.exit
  %1447 = load ptr, ptr %1347, align 8, !tbaa !89
  %.unpack216 = load double, ptr %1447, align 8
  %.elt217 = getelementptr inbounds nuw i8, ptr %1447, i64 8
  %.unpack218 = load double, ptr %.elt217, align 8
  %1448 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack216) #32
  %1449 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack218) #32
  %putchar.i349 = tail call i32 @putchar(i32 105)
  %putchar.i350 = tail call i32 @putchar(i32 10)
  %1450 = load ptr, ptr @__bucle.src.14.transpose_into, align 8, !tbaa !89, !nonnull !52, !dereferenceable !114, !align !115, !noundef !52
  %1451 = getelementptr inbounds nuw i8, ptr %1450, i64 40
  %1452 = load i64, ptr %1451, align 8, !tbaa !90
  %1453 = icmp sgt i64 %1452, 1
  br i1 %1453, label %buchar_dynarray_addr1.exit351, label %1454

1454:                                             ; preds = %buchar_dynarray_addr1.exit348
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 1, i64 noundef %1452)
  unreachable

buchar_dynarray_addr1.exit351:                    ; preds = %buchar_dynarray_addr1.exit348
  %1455 = load ptr, ptr %1450, align 8, !tbaa !89
  %1456 = getelementptr inbounds nuw i8, ptr %1450, i64 24
  %1457 = load i64, ptr %1456, align 8, !tbaa !90
  %1458 = getelementptr inbounds i8, ptr %1455, i64 %1457
  %.unpack221 = load double, ptr %1458, align 8
  %.elt222 = getelementptr inbounds nuw i8, ptr %1458, i64 8
  %.unpack223 = load double, ptr %.elt222, align 8
  %1459 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack221) #32
  %1460 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack223) #32
  %putchar.i352 = tail call i32 @putchar(i32 105)
  %putchar.i353 = tail call i32 @putchar(i32 10)
  %1461 = load ptr, ptr @__bucle.src.13.complex_build, align 8
  %1462 = icmp eq ptr %1461, null
  br i1 %1462, label %bucle_arc_release.exit, label %do_release.i

do_release.i:                                     ; preds = %buchar_dynarray_addr1.exit351
  %hdr.i = getelementptr i8, ptr %1461, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 4
  %rc1.i = add i64 %rc.i, -1
  store i64 %rc1.i, ptr %hdr.i, align 4
  %1463 = icmp eq i64 %rc1.i, 0
  br i1 %1463, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %do_release.i
  %tidp.i = getelementptr i8, ptr %1461, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %1464 = add i32 %tid.i, -1
  %1465 = icmp ult i32 %1464, 63
  br i1 %1465, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %1466 = icmp eq ptr %desc.i, null
  br i1 %1466, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %1467 = icmp eq ptr %dtor.i, null
  br i1 %1467, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %1461)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @free(ptr %hdr.i)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %buchar_dynarray_addr1.exit351, %do_release.i, %skip_dtor.i
  %1468 = load ptr, ptr @__bucle.src.14.complex_matrix, align 8
  %1469 = icmp eq ptr %1468, null
  br i1 %1469, label %bucle_arc_release.exit370, label %do_release.i354

do_release.i354:                                  ; preds = %bucle_arc_release.exit
  %hdr.i355 = getelementptr i8, ptr %1468, i64 -16
  %rc.i356 = load i64, ptr %hdr.i355, align 4
  %rc1.i357 = add i64 %rc.i356, -1
  store i64 %rc1.i357, ptr %hdr.i355, align 4
  %1470 = icmp eq i64 %rc1.i357, 0
  br i1 %1470, label %do_free.i358, label %bucle_arc_release.exit370

do_free.i358:                                     ; preds = %do_release.i354
  %tidp.i359 = getelementptr i8, ptr %1468, i64 -8
  %tid.i360 = load i32, ptr %tidp.i359, align 4
  %1471 = add i32 %tid.i360, -1
  %1472 = icmp ult i32 %1471, 63
  br i1 %1472, label %lookup_desc.i362, label %skip_dtor.i361

lookup_desc.i362:                                 ; preds = %do_free.i358
  %idx.i363 = zext nneg i32 %tid.i360 to i64
  %slot.i364 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i363
  %desc.i365 = load ptr, ptr %slot.i364, align 8
  %1473 = icmp eq ptr %desc.i365, null
  br i1 %1473, label %skip_dtor.i361, label %read_dtor.i366

read_dtor.i366:                                   ; preds = %lookup_desc.i362
  %dtorp.i367 = getelementptr inbounds nuw i8, ptr %desc.i365, i64 16
  %dtor.i368 = load ptr, ptr %dtorp.i367, align 8
  %1474 = icmp eq ptr %dtor.i368, null
  br i1 %1474, label %skip_dtor.i361, label %call_dtor.i369

call_dtor.i369:                                   ; preds = %read_dtor.i366
  tail call void %dtor.i368(ptr nonnull %1468)
  br label %skip_dtor.i361

skip_dtor.i361:                                   ; preds = %call_dtor.i369, %read_dtor.i366, %lookup_desc.i362, %do_free.i358
  tail call void @free(ptr %hdr.i355)
  br label %bucle_arc_release.exit370

bucle_arc_release.exit370:                        ; preds = %bucle_arc_release.exit, %do_release.i354, %skip_dtor.i361
  %1475 = load ptr, ptr @__bucle.src.13.integer_build, align 8
  %1476 = icmp eq ptr %1475, null
  br i1 %1476, label %bucle_arc_release.exit387, label %do_release.i371

do_release.i371:                                  ; preds = %bucle_arc_release.exit370
  %hdr.i372 = getelementptr i8, ptr %1475, i64 -16
  %rc.i373 = load i64, ptr %hdr.i372, align 4
  %rc1.i374 = add i64 %rc.i373, -1
  store i64 %rc1.i374, ptr %hdr.i372, align 4
  %1477 = icmp eq i64 %rc1.i374, 0
  br i1 %1477, label %do_free.i375, label %bucle_arc_release.exit387

do_free.i375:                                     ; preds = %do_release.i371
  %tidp.i376 = getelementptr i8, ptr %1475, i64 -8
  %tid.i377 = load i32, ptr %tidp.i376, align 4
  %1478 = add i32 %tid.i377, -1
  %1479 = icmp ult i32 %1478, 63
  br i1 %1479, label %lookup_desc.i379, label %skip_dtor.i378

lookup_desc.i379:                                 ; preds = %do_free.i375
  %idx.i380 = zext nneg i32 %tid.i377 to i64
  %slot.i381 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i380
  %desc.i382 = load ptr, ptr %slot.i381, align 8
  %1480 = icmp eq ptr %desc.i382, null
  br i1 %1480, label %skip_dtor.i378, label %read_dtor.i383

read_dtor.i383:                                   ; preds = %lookup_desc.i379
  %dtorp.i384 = getelementptr inbounds nuw i8, ptr %desc.i382, i64 16
  %dtor.i385 = load ptr, ptr %dtorp.i384, align 8
  %1481 = icmp eq ptr %dtor.i385, null
  br i1 %1481, label %skip_dtor.i378, label %call_dtor.i386

call_dtor.i386:                                   ; preds = %read_dtor.i383
  tail call void %dtor.i385(ptr nonnull %1475)
  br label %skip_dtor.i378

skip_dtor.i378:                                   ; preds = %call_dtor.i386, %read_dtor.i383, %lookup_desc.i379, %do_free.i375
  tail call void @free(ptr %hdr.i372)
  br label %bucle_arc_release.exit387

bucle_arc_release.exit387:                        ; preds = %bucle_arc_release.exit370, %do_release.i371, %skip_dtor.i378
  %1482 = load ptr, ptr @__bucle.src.14.integer_matrix, align 8
  %1483 = icmp eq ptr %1482, null
  br i1 %1483, label %bucle_arc_release.exit404, label %do_release.i388

do_release.i388:                                  ; preds = %bucle_arc_release.exit387
  %hdr.i389 = getelementptr i8, ptr %1482, i64 -16
  %rc.i390 = load i64, ptr %hdr.i389, align 4
  %rc1.i391 = add i64 %rc.i390, -1
  store i64 %rc1.i391, ptr %hdr.i389, align 4
  %1484 = icmp eq i64 %rc1.i391, 0
  br i1 %1484, label %do_free.i392, label %bucle_arc_release.exit404

do_free.i392:                                     ; preds = %do_release.i388
  %tidp.i393 = getelementptr i8, ptr %1482, i64 -8
  %tid.i394 = load i32, ptr %tidp.i393, align 4
  %1485 = add i32 %tid.i394, -1
  %1486 = icmp ult i32 %1485, 63
  br i1 %1486, label %lookup_desc.i396, label %skip_dtor.i395

lookup_desc.i396:                                 ; preds = %do_free.i392
  %idx.i397 = zext nneg i32 %tid.i394 to i64
  %slot.i398 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i397
  %desc.i399 = load ptr, ptr %slot.i398, align 8
  %1487 = icmp eq ptr %desc.i399, null
  br i1 %1487, label %skip_dtor.i395, label %read_dtor.i400

read_dtor.i400:                                   ; preds = %lookup_desc.i396
  %dtorp.i401 = getelementptr inbounds nuw i8, ptr %desc.i399, i64 16
  %dtor.i402 = load ptr, ptr %dtorp.i401, align 8
  %1488 = icmp eq ptr %dtor.i402, null
  br i1 %1488, label %skip_dtor.i395, label %call_dtor.i403

call_dtor.i403:                                   ; preds = %read_dtor.i400
  tail call void %dtor.i402(ptr nonnull %1482)
  br label %skip_dtor.i395

skip_dtor.i395:                                   ; preds = %call_dtor.i403, %read_dtor.i400, %lookup_desc.i396, %do_free.i392
  tail call void @free(ptr %hdr.i389)
  br label %bucle_arc_release.exit404

bucle_arc_release.exit404:                        ; preds = %bucle_arc_release.exit387, %do_release.i388, %skip_dtor.i395
  %1489 = load ptr, ptr @__bucle.src.14.integer_vector, align 8
  %1490 = icmp eq ptr %1489, null
  br i1 %1490, label %bucle_arc_release.exit421, label %do_release.i405

do_release.i405:                                  ; preds = %bucle_arc_release.exit404
  %hdr.i406 = getelementptr i8, ptr %1489, i64 -16
  %rc.i407 = load i64, ptr %hdr.i406, align 4
  %rc1.i408 = add i64 %rc.i407, -1
  store i64 %rc1.i408, ptr %hdr.i406, align 4
  %1491 = icmp eq i64 %rc1.i408, 0
  br i1 %1491, label %do_free.i409, label %bucle_arc_release.exit421

do_free.i409:                                     ; preds = %do_release.i405
  %tidp.i410 = getelementptr i8, ptr %1489, i64 -8
  %tid.i411 = load i32, ptr %tidp.i410, align 4
  %1492 = add i32 %tid.i411, -1
  %1493 = icmp ult i32 %1492, 63
  br i1 %1493, label %lookup_desc.i413, label %skip_dtor.i412

lookup_desc.i413:                                 ; preds = %do_free.i409
  %idx.i414 = zext nneg i32 %tid.i411 to i64
  %slot.i415 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i414
  %desc.i416 = load ptr, ptr %slot.i415, align 8
  %1494 = icmp eq ptr %desc.i416, null
  br i1 %1494, label %skip_dtor.i412, label %read_dtor.i417

read_dtor.i417:                                   ; preds = %lookup_desc.i413
  %dtorp.i418 = getelementptr inbounds nuw i8, ptr %desc.i416, i64 16
  %dtor.i419 = load ptr, ptr %dtorp.i418, align 8
  %1495 = icmp eq ptr %dtor.i419, null
  br i1 %1495, label %skip_dtor.i412, label %call_dtor.i420

call_dtor.i420:                                   ; preds = %read_dtor.i417
  tail call void %dtor.i419(ptr nonnull %1489)
  br label %skip_dtor.i412

skip_dtor.i412:                                   ; preds = %call_dtor.i420, %read_dtor.i417, %lookup_desc.i413, %do_free.i409
  tail call void @free(ptr %hdr.i406)
  br label %bucle_arc_release.exit421

bucle_arc_release.exit421:                        ; preds = %bucle_arc_release.exit404, %do_release.i405, %skip_dtor.i412
  %1496 = load ptr, ptr @__bucle.src.14.complex_vector, align 8
  %1497 = icmp eq ptr %1496, null
  br i1 %1497, label %bucle_arc_release.exit438, label %do_release.i422

do_release.i422:                                  ; preds = %bucle_arc_release.exit421
  %hdr.i423 = getelementptr i8, ptr %1496, i64 -16
  %rc.i424 = load i64, ptr %hdr.i423, align 4
  %rc1.i425 = add i64 %rc.i424, -1
  store i64 %rc1.i425, ptr %hdr.i423, align 4
  %1498 = icmp eq i64 %rc1.i425, 0
  br i1 %1498, label %do_free.i426, label %bucle_arc_release.exit438

do_free.i426:                                     ; preds = %do_release.i422
  %tidp.i427 = getelementptr i8, ptr %1496, i64 -8
  %tid.i428 = load i32, ptr %tidp.i427, align 4
  %1499 = add i32 %tid.i428, -1
  %1500 = icmp ult i32 %1499, 63
  br i1 %1500, label %lookup_desc.i430, label %skip_dtor.i429

lookup_desc.i430:                                 ; preds = %do_free.i426
  %idx.i431 = zext nneg i32 %tid.i428 to i64
  %slot.i432 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i431
  %desc.i433 = load ptr, ptr %slot.i432, align 8
  %1501 = icmp eq ptr %desc.i433, null
  br i1 %1501, label %skip_dtor.i429, label %read_dtor.i434

read_dtor.i434:                                   ; preds = %lookup_desc.i430
  %dtorp.i435 = getelementptr inbounds nuw i8, ptr %desc.i433, i64 16
  %dtor.i436 = load ptr, ptr %dtorp.i435, align 8
  %1502 = icmp eq ptr %dtor.i436, null
  br i1 %1502, label %skip_dtor.i429, label %call_dtor.i437

call_dtor.i437:                                   ; preds = %read_dtor.i434
  tail call void %dtor.i436(ptr nonnull %1496)
  br label %skip_dtor.i429

skip_dtor.i429:                                   ; preds = %call_dtor.i437, %read_dtor.i434, %lookup_desc.i430, %do_free.i426
  tail call void @free(ptr %hdr.i423)
  br label %bucle_arc_release.exit438

bucle_arc_release.exit438:                        ; preds = %bucle_arc_release.exit421, %do_release.i422, %skip_dtor.i429
  %1503 = load ptr, ptr @__bucle.src.15.complex_product, align 8
  %1504 = icmp eq ptr %1503, null
  br i1 %1504, label %bucle_arc_release.exit455, label %do_release.i439

do_release.i439:                                  ; preds = %bucle_arc_release.exit438
  %hdr.i440 = getelementptr i8, ptr %1503, i64 -16
  %rc.i441 = load i64, ptr %hdr.i440, align 4
  %rc1.i442 = add i64 %rc.i441, -1
  store i64 %rc1.i442, ptr %hdr.i440, align 4
  %1505 = icmp eq i64 %rc1.i442, 0
  br i1 %1505, label %do_free.i443, label %bucle_arc_release.exit455

do_free.i443:                                     ; preds = %do_release.i439
  %tidp.i444 = getelementptr i8, ptr %1503, i64 -8
  %tid.i445 = load i32, ptr %tidp.i444, align 4
  %1506 = add i32 %tid.i445, -1
  %1507 = icmp ult i32 %1506, 63
  br i1 %1507, label %lookup_desc.i447, label %skip_dtor.i446

lookup_desc.i447:                                 ; preds = %do_free.i443
  %idx.i448 = zext nneg i32 %tid.i445 to i64
  %slot.i449 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i448
  %desc.i450 = load ptr, ptr %slot.i449, align 8
  %1508 = icmp eq ptr %desc.i450, null
  br i1 %1508, label %skip_dtor.i446, label %read_dtor.i451

read_dtor.i451:                                   ; preds = %lookup_desc.i447
  %dtorp.i452 = getelementptr inbounds nuw i8, ptr %desc.i450, i64 16
  %dtor.i453 = load ptr, ptr %dtorp.i452, align 8
  %1509 = icmp eq ptr %dtor.i453, null
  br i1 %1509, label %skip_dtor.i446, label %call_dtor.i454

call_dtor.i454:                                   ; preds = %read_dtor.i451
  tail call void %dtor.i453(ptr nonnull %1503)
  br label %skip_dtor.i446

skip_dtor.i446:                                   ; preds = %call_dtor.i454, %read_dtor.i451, %lookup_desc.i447, %do_free.i443
  tail call void @free(ptr %hdr.i440)
  br label %bucle_arc_release.exit455

bucle_arc_release.exit455:                        ; preds = %bucle_arc_release.exit438, %do_release.i439, %skip_dtor.i446
  %1510 = load ptr, ptr @__bucle.src.13.mixed_product, align 8
  %1511 = icmp eq ptr %1510, null
  br i1 %1511, label %bucle_arc_release.exit472, label %do_release.i456

do_release.i456:                                  ; preds = %bucle_arc_release.exit455
  %hdr.i457 = getelementptr i8, ptr %1510, i64 -16
  %rc.i458 = load i64, ptr %hdr.i457, align 4
  %rc1.i459 = add i64 %rc.i458, -1
  store i64 %rc1.i459, ptr %hdr.i457, align 4
  %1512 = icmp eq i64 %rc1.i459, 0
  br i1 %1512, label %do_free.i460, label %bucle_arc_release.exit472

do_free.i460:                                     ; preds = %do_release.i456
  %tidp.i461 = getelementptr i8, ptr %1510, i64 -8
  %tid.i462 = load i32, ptr %tidp.i461, align 4
  %1513 = add i32 %tid.i462, -1
  %1514 = icmp ult i32 %1513, 63
  br i1 %1514, label %lookup_desc.i464, label %skip_dtor.i463

lookup_desc.i464:                                 ; preds = %do_free.i460
  %idx.i465 = zext nneg i32 %tid.i462 to i64
  %slot.i466 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i465
  %desc.i467 = load ptr, ptr %slot.i466, align 8
  %1515 = icmp eq ptr %desc.i467, null
  br i1 %1515, label %skip_dtor.i463, label %read_dtor.i468

read_dtor.i468:                                   ; preds = %lookup_desc.i464
  %dtorp.i469 = getelementptr inbounds nuw i8, ptr %desc.i467, i64 16
  %dtor.i470 = load ptr, ptr %dtorp.i469, align 8
  %1516 = icmp eq ptr %dtor.i470, null
  br i1 %1516, label %skip_dtor.i463, label %call_dtor.i471

call_dtor.i471:                                   ; preds = %read_dtor.i468
  tail call void %dtor.i470(ptr nonnull %1510)
  br label %skip_dtor.i463

skip_dtor.i463:                                   ; preds = %call_dtor.i471, %read_dtor.i468, %lookup_desc.i464, %do_free.i460
  tail call void @free(ptr %hdr.i457)
  br label %bucle_arc_release.exit472

bucle_arc_release.exit472:                        ; preds = %bucle_arc_release.exit455, %do_release.i456, %skip_dtor.i463
  %1517 = load ptr, ptr @__bucle.src.5.added, align 8
  %1518 = icmp eq ptr %1517, null
  br i1 %1518, label %bucle_arc_release.exit489, label %do_release.i473

do_release.i473:                                  ; preds = %bucle_arc_release.exit472
  %hdr.i474 = getelementptr i8, ptr %1517, i64 -16
  %rc.i475 = load i64, ptr %hdr.i474, align 4
  %rc1.i476 = add i64 %rc.i475, -1
  store i64 %rc1.i476, ptr %hdr.i474, align 4
  %1519 = icmp eq i64 %rc1.i476, 0
  br i1 %1519, label %do_free.i477, label %bucle_arc_release.exit489

do_free.i477:                                     ; preds = %do_release.i473
  %tidp.i478 = getelementptr i8, ptr %1517, i64 -8
  %tid.i479 = load i32, ptr %tidp.i478, align 4
  %1520 = add i32 %tid.i479, -1
  %1521 = icmp ult i32 %1520, 63
  br i1 %1521, label %lookup_desc.i481, label %skip_dtor.i480

lookup_desc.i481:                                 ; preds = %do_free.i477
  %idx.i482 = zext nneg i32 %tid.i479 to i64
  %slot.i483 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i482
  %desc.i484 = load ptr, ptr %slot.i483, align 8
  %1522 = icmp eq ptr %desc.i484, null
  br i1 %1522, label %skip_dtor.i480, label %read_dtor.i485

read_dtor.i485:                                   ; preds = %lookup_desc.i481
  %dtorp.i486 = getelementptr inbounds nuw i8, ptr %desc.i484, i64 16
  %dtor.i487 = load ptr, ptr %dtorp.i486, align 8
  %1523 = icmp eq ptr %dtor.i487, null
  br i1 %1523, label %skip_dtor.i480, label %call_dtor.i488

call_dtor.i488:                                   ; preds = %read_dtor.i485
  tail call void %dtor.i487(ptr nonnull %1517)
  br label %skip_dtor.i480

skip_dtor.i480:                                   ; preds = %call_dtor.i488, %read_dtor.i485, %lookup_desc.i481, %do_free.i477
  tail call void @free(ptr %hdr.i474)
  br label %bucle_arc_release.exit489

bucle_arc_release.exit489:                        ; preds = %bucle_arc_release.exit472, %do_release.i473, %skip_dtor.i480
  %1524 = load ptr, ptr @__bucle.src.10.subtracted, align 8
  %1525 = icmp eq ptr %1524, null
  br i1 %1525, label %bucle_arc_release.exit506, label %do_release.i490

do_release.i490:                                  ; preds = %bucle_arc_release.exit489
  %hdr.i491 = getelementptr i8, ptr %1524, i64 -16
  %rc.i492 = load i64, ptr %hdr.i491, align 4
  %rc1.i493 = add i64 %rc.i492, -1
  store i64 %rc1.i493, ptr %hdr.i491, align 4
  %1526 = icmp eq i64 %rc1.i493, 0
  br i1 %1526, label %do_free.i494, label %bucle_arc_release.exit506

do_free.i494:                                     ; preds = %do_release.i490
  %tidp.i495 = getelementptr i8, ptr %1524, i64 -8
  %tid.i496 = load i32, ptr %tidp.i495, align 4
  %1527 = add i32 %tid.i496, -1
  %1528 = icmp ult i32 %1527, 63
  br i1 %1528, label %lookup_desc.i498, label %skip_dtor.i497

lookup_desc.i498:                                 ; preds = %do_free.i494
  %idx.i499 = zext nneg i32 %tid.i496 to i64
  %slot.i500 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i499
  %desc.i501 = load ptr, ptr %slot.i500, align 8
  %1529 = icmp eq ptr %desc.i501, null
  br i1 %1529, label %skip_dtor.i497, label %read_dtor.i502

read_dtor.i502:                                   ; preds = %lookup_desc.i498
  %dtorp.i503 = getelementptr inbounds nuw i8, ptr %desc.i501, i64 16
  %dtor.i504 = load ptr, ptr %dtorp.i503, align 8
  %1530 = icmp eq ptr %dtor.i504, null
  br i1 %1530, label %skip_dtor.i497, label %call_dtor.i505

call_dtor.i505:                                   ; preds = %read_dtor.i502
  tail call void %dtor.i504(ptr nonnull %1524)
  br label %skip_dtor.i497

skip_dtor.i497:                                   ; preds = %call_dtor.i505, %read_dtor.i502, %lookup_desc.i498, %do_free.i494
  tail call void @free(ptr %hdr.i491)
  br label %bucle_arc_release.exit506

bucle_arc_release.exit506:                        ; preds = %bucle_arc_release.exit489, %do_release.i490, %skip_dtor.i497
  %1531 = load ptr, ptr @__bucle.src.10.multiplied, align 8
  %1532 = icmp eq ptr %1531, null
  br i1 %1532, label %bucle_arc_release.exit523, label %do_release.i507

do_release.i507:                                  ; preds = %bucle_arc_release.exit506
  %hdr.i508 = getelementptr i8, ptr %1531, i64 -16
  %rc.i509 = load i64, ptr %hdr.i508, align 4
  %rc1.i510 = add i64 %rc.i509, -1
  store i64 %rc1.i510, ptr %hdr.i508, align 4
  %1533 = icmp eq i64 %rc1.i510, 0
  br i1 %1533, label %do_free.i511, label %bucle_arc_release.exit523

do_free.i511:                                     ; preds = %do_release.i507
  %tidp.i512 = getelementptr i8, ptr %1531, i64 -8
  %tid.i513 = load i32, ptr %tidp.i512, align 4
  %1534 = add i32 %tid.i513, -1
  %1535 = icmp ult i32 %1534, 63
  br i1 %1535, label %lookup_desc.i515, label %skip_dtor.i514

lookup_desc.i515:                                 ; preds = %do_free.i511
  %idx.i516 = zext nneg i32 %tid.i513 to i64
  %slot.i517 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i516
  %desc.i518 = load ptr, ptr %slot.i517, align 8
  %1536 = icmp eq ptr %desc.i518, null
  br i1 %1536, label %skip_dtor.i514, label %read_dtor.i519

read_dtor.i519:                                   ; preds = %lookup_desc.i515
  %dtorp.i520 = getelementptr inbounds nuw i8, ptr %desc.i518, i64 16
  %dtor.i521 = load ptr, ptr %dtorp.i520, align 8
  %1537 = icmp eq ptr %dtor.i521, null
  br i1 %1537, label %skip_dtor.i514, label %call_dtor.i522

call_dtor.i522:                                   ; preds = %read_dtor.i519
  tail call void %dtor.i521(ptr nonnull %1531)
  br label %skip_dtor.i514

skip_dtor.i514:                                   ; preds = %call_dtor.i522, %read_dtor.i519, %lookup_desc.i515, %do_free.i511
  tail call void @free(ptr %hdr.i508)
  br label %bucle_arc_release.exit523

bucle_arc_release.exit523:                        ; preds = %bucle_arc_release.exit506, %do_release.i507, %skip_dtor.i514
  %1538 = load ptr, ptr @__bucle.src.6.scaled, align 8
  %1539 = icmp eq ptr %1538, null
  br i1 %1539, label %bucle_arc_release.exit540, label %do_release.i524

do_release.i524:                                  ; preds = %bucle_arc_release.exit523
  %hdr.i525 = getelementptr i8, ptr %1538, i64 -16
  %rc.i526 = load i64, ptr %hdr.i525, align 4
  %rc1.i527 = add i64 %rc.i526, -1
  store i64 %rc1.i527, ptr %hdr.i525, align 4
  %1540 = icmp eq i64 %rc1.i527, 0
  br i1 %1540, label %do_free.i528, label %bucle_arc_release.exit540

do_free.i528:                                     ; preds = %do_release.i524
  %tidp.i529 = getelementptr i8, ptr %1538, i64 -8
  %tid.i530 = load i32, ptr %tidp.i529, align 4
  %1541 = add i32 %tid.i530, -1
  %1542 = icmp ult i32 %1541, 63
  br i1 %1542, label %lookup_desc.i532, label %skip_dtor.i531

lookup_desc.i532:                                 ; preds = %do_free.i528
  %idx.i533 = zext nneg i32 %tid.i530 to i64
  %slot.i534 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i533
  %desc.i535 = load ptr, ptr %slot.i534, align 8
  %1543 = icmp eq ptr %desc.i535, null
  br i1 %1543, label %skip_dtor.i531, label %read_dtor.i536

read_dtor.i536:                                   ; preds = %lookup_desc.i532
  %dtorp.i537 = getelementptr inbounds nuw i8, ptr %desc.i535, i64 16
  %dtor.i538 = load ptr, ptr %dtorp.i537, align 8
  %1544 = icmp eq ptr %dtor.i538, null
  br i1 %1544, label %skip_dtor.i531, label %call_dtor.i539

call_dtor.i539:                                   ; preds = %read_dtor.i536
  tail call void %dtor.i538(ptr nonnull %1538)
  br label %skip_dtor.i531

skip_dtor.i531:                                   ; preds = %call_dtor.i539, %read_dtor.i536, %lookup_desc.i532, %do_free.i528
  tail call void @free(ptr %hdr.i525)
  br label %bucle_arc_release.exit540

bucle_arc_release.exit540:                        ; preds = %bucle_arc_release.exit523, %do_release.i524, %skip_dtor.i531
  %1545 = load ptr, ptr @__bucle.src.7.divided, align 8
  %1546 = icmp eq ptr %1545, null
  br i1 %1546, label %bucle_arc_release.exit557, label %do_release.i541

do_release.i541:                                  ; preds = %bucle_arc_release.exit540
  %hdr.i542 = getelementptr i8, ptr %1545, i64 -16
  %rc.i543 = load i64, ptr %hdr.i542, align 4
  %rc1.i544 = add i64 %rc.i543, -1
  store i64 %rc1.i544, ptr %hdr.i542, align 4
  %1547 = icmp eq i64 %rc1.i544, 0
  br i1 %1547, label %do_free.i545, label %bucle_arc_release.exit557

do_free.i545:                                     ; preds = %do_release.i541
  %tidp.i546 = getelementptr i8, ptr %1545, i64 -8
  %tid.i547 = load i32, ptr %tidp.i546, align 4
  %1548 = add i32 %tid.i547, -1
  %1549 = icmp ult i32 %1548, 63
  br i1 %1549, label %lookup_desc.i549, label %skip_dtor.i548

lookup_desc.i549:                                 ; preds = %do_free.i545
  %idx.i550 = zext nneg i32 %tid.i547 to i64
  %slot.i551 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i550
  %desc.i552 = load ptr, ptr %slot.i551, align 8
  %1550 = icmp eq ptr %desc.i552, null
  br i1 %1550, label %skip_dtor.i548, label %read_dtor.i553

read_dtor.i553:                                   ; preds = %lookup_desc.i549
  %dtorp.i554 = getelementptr inbounds nuw i8, ptr %desc.i552, i64 16
  %dtor.i555 = load ptr, ptr %dtorp.i554, align 8
  %1551 = icmp eq ptr %dtor.i555, null
  br i1 %1551, label %skip_dtor.i548, label %call_dtor.i556

call_dtor.i556:                                   ; preds = %read_dtor.i553
  tail call void %dtor.i555(ptr nonnull %1545)
  br label %skip_dtor.i548

skip_dtor.i548:                                   ; preds = %call_dtor.i556, %read_dtor.i553, %lookup_desc.i549, %do_free.i545
  tail call void @free(ptr %hdr.i542)
  br label %bucle_arc_release.exit557

bucle_arc_release.exit557:                        ; preds = %bucle_arc_release.exit540, %do_release.i541, %skip_dtor.i548
  %1552 = load ptr, ptr @__bucle.src.10.transposed, align 8
  %1553 = icmp eq ptr %1552, null
  br i1 %1553, label %bucle_arc_release.exit574, label %do_release.i558

do_release.i558:                                  ; preds = %bucle_arc_release.exit557
  %hdr.i559 = getelementptr i8, ptr %1552, i64 -16
  %rc.i560 = load i64, ptr %hdr.i559, align 4
  %rc1.i561 = add i64 %rc.i560, -1
  store i64 %rc1.i561, ptr %hdr.i559, align 4
  %1554 = icmp eq i64 %rc1.i561, 0
  br i1 %1554, label %do_free.i562, label %bucle_arc_release.exit574

do_free.i562:                                     ; preds = %do_release.i558
  %tidp.i563 = getelementptr i8, ptr %1552, i64 -8
  %tid.i564 = load i32, ptr %tidp.i563, align 4
  %1555 = add i32 %tid.i564, -1
  %1556 = icmp ult i32 %1555, 63
  br i1 %1556, label %lookup_desc.i566, label %skip_dtor.i565

lookup_desc.i566:                                 ; preds = %do_free.i562
  %idx.i567 = zext nneg i32 %tid.i564 to i64
  %slot.i568 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i567
  %desc.i569 = load ptr, ptr %slot.i568, align 8
  %1557 = icmp eq ptr %desc.i569, null
  br i1 %1557, label %skip_dtor.i565, label %read_dtor.i570

read_dtor.i570:                                   ; preds = %lookup_desc.i566
  %dtorp.i571 = getelementptr inbounds nuw i8, ptr %desc.i569, i64 16
  %dtor.i572 = load ptr, ptr %dtorp.i571, align 8
  %1558 = icmp eq ptr %dtor.i572, null
  br i1 %1558, label %skip_dtor.i565, label %call_dtor.i573

call_dtor.i573:                                   ; preds = %read_dtor.i570
  tail call void %dtor.i572(ptr nonnull %1552)
  br label %skip_dtor.i565

skip_dtor.i565:                                   ; preds = %call_dtor.i573, %read_dtor.i570, %lookup_desc.i566, %do_free.i562
  tail call void @free(ptr %hdr.i559)
  br label %bucle_arc_release.exit574

bucle_arc_release.exit574:                        ; preds = %bucle_arc_release.exit557, %do_release.i558, %skip_dtor.i565
  %1559 = load ptr, ptr @__bucle.src.9.adjointed, align 8
  %1560 = icmp eq ptr %1559, null
  br i1 %1560, label %bucle_arc_release.exit591, label %do_release.i575

do_release.i575:                                  ; preds = %bucle_arc_release.exit574
  %hdr.i576 = getelementptr i8, ptr %1559, i64 -16
  %rc.i577 = load i64, ptr %hdr.i576, align 4
  %rc1.i578 = add i64 %rc.i577, -1
  store i64 %rc1.i578, ptr %hdr.i576, align 4
  %1561 = icmp eq i64 %rc1.i578, 0
  br i1 %1561, label %do_free.i579, label %bucle_arc_release.exit591

do_free.i579:                                     ; preds = %do_release.i575
  %tidp.i580 = getelementptr i8, ptr %1559, i64 -8
  %tid.i581 = load i32, ptr %tidp.i580, align 4
  %1562 = add i32 %tid.i581, -1
  %1563 = icmp ult i32 %1562, 63
  br i1 %1563, label %lookup_desc.i583, label %skip_dtor.i582

lookup_desc.i583:                                 ; preds = %do_free.i579
  %idx.i584 = zext nneg i32 %tid.i581 to i64
  %slot.i585 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i584
  %desc.i586 = load ptr, ptr %slot.i585, align 8
  %1564 = icmp eq ptr %desc.i586, null
  br i1 %1564, label %skip_dtor.i582, label %read_dtor.i587

read_dtor.i587:                                   ; preds = %lookup_desc.i583
  %dtorp.i588 = getelementptr inbounds nuw i8, ptr %desc.i586, i64 16
  %dtor.i589 = load ptr, ptr %dtorp.i588, align 8
  %1565 = icmp eq ptr %dtor.i589, null
  br i1 %1565, label %skip_dtor.i582, label %call_dtor.i590

call_dtor.i590:                                   ; preds = %read_dtor.i587
  tail call void %dtor.i589(ptr nonnull %1559)
  br label %skip_dtor.i582

skip_dtor.i582:                                   ; preds = %call_dtor.i590, %read_dtor.i587, %lookup_desc.i583, %do_free.i579
  tail call void @free(ptr %hdr.i576)
  br label %bucle_arc_release.exit591

bucle_arc_release.exit591:                        ; preds = %bucle_arc_release.exit574, %do_release.i575, %skip_dtor.i582
  %1566 = load ptr, ptr @__bucle.src.12.product_into, align 8
  %1567 = icmp eq ptr %1566, null
  br i1 %1567, label %bucle_arc_release.exit608, label %do_release.i592

do_release.i592:                                  ; preds = %bucle_arc_release.exit591
  %hdr.i593 = getelementptr i8, ptr %1566, i64 -16
  %rc.i594 = load i64, ptr %hdr.i593, align 4
  %rc1.i595 = add i64 %rc.i594, -1
  store i64 %rc1.i595, ptr %hdr.i593, align 4
  %1568 = icmp eq i64 %rc1.i595, 0
  br i1 %1568, label %do_free.i596, label %bucle_arc_release.exit608

do_free.i596:                                     ; preds = %do_release.i592
  %tidp.i597 = getelementptr i8, ptr %1566, i64 -8
  %tid.i598 = load i32, ptr %tidp.i597, align 4
  %1569 = add i32 %tid.i598, -1
  %1570 = icmp ult i32 %1569, 63
  br i1 %1570, label %lookup_desc.i600, label %skip_dtor.i599

lookup_desc.i600:                                 ; preds = %do_free.i596
  %idx.i601 = zext nneg i32 %tid.i598 to i64
  %slot.i602 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i601
  %desc.i603 = load ptr, ptr %slot.i602, align 8
  %1571 = icmp eq ptr %desc.i603, null
  br i1 %1571, label %skip_dtor.i599, label %read_dtor.i604

read_dtor.i604:                                   ; preds = %lookup_desc.i600
  %dtorp.i605 = getelementptr inbounds nuw i8, ptr %desc.i603, i64 16
  %dtor.i606 = load ptr, ptr %dtorp.i605, align 8
  %1572 = icmp eq ptr %dtor.i606, null
  br i1 %1572, label %skip_dtor.i599, label %call_dtor.i607

call_dtor.i607:                                   ; preds = %read_dtor.i604
  tail call void %dtor.i606(ptr nonnull %1566)
  br label %skip_dtor.i599

skip_dtor.i599:                                   ; preds = %call_dtor.i607, %read_dtor.i604, %lookup_desc.i600, %do_free.i596
  tail call void @free(ptr %hdr.i593)
  br label %bucle_arc_release.exit608

bucle_arc_release.exit608:                        ; preds = %bucle_arc_release.exit591, %do_release.i592, %skip_dtor.i599
  %1573 = load ptr, ptr @__bucle.src.14.transpose_into, align 8
  %1574 = icmp eq ptr %1573, null
  br i1 %1574, label %bucle_arc_release.exit625, label %do_release.i609

do_release.i609:                                  ; preds = %bucle_arc_release.exit608
  %hdr.i610 = getelementptr i8, ptr %1573, i64 -16
  %rc.i611 = load i64, ptr %hdr.i610, align 4
  %rc1.i612 = add i64 %rc.i611, -1
  store i64 %rc1.i612, ptr %hdr.i610, align 4
  %1575 = icmp eq i64 %rc1.i612, 0
  br i1 %1575, label %do_free.i613, label %bucle_arc_release.exit625

do_free.i613:                                     ; preds = %do_release.i609
  %tidp.i614 = getelementptr i8, ptr %1573, i64 -8
  %tid.i615 = load i32, ptr %tidp.i614, align 4
  %1576 = add i32 %tid.i615, -1
  %1577 = icmp ult i32 %1576, 63
  br i1 %1577, label %lookup_desc.i617, label %skip_dtor.i616

lookup_desc.i617:                                 ; preds = %do_free.i613
  %idx.i618 = zext nneg i32 %tid.i615 to i64
  %slot.i619 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i618
  %desc.i620 = load ptr, ptr %slot.i619, align 8
  %1578 = icmp eq ptr %desc.i620, null
  br i1 %1578, label %skip_dtor.i616, label %read_dtor.i621

read_dtor.i621:                                   ; preds = %lookup_desc.i617
  %dtorp.i622 = getelementptr inbounds nuw i8, ptr %desc.i620, i64 16
  %dtor.i623 = load ptr, ptr %dtorp.i622, align 8
  %1579 = icmp eq ptr %dtor.i623, null
  br i1 %1579, label %skip_dtor.i616, label %call_dtor.i624

call_dtor.i624:                                   ; preds = %read_dtor.i621
  tail call void %dtor.i623(ptr nonnull %1573)
  br label %skip_dtor.i616

skip_dtor.i616:                                   ; preds = %call_dtor.i624, %read_dtor.i621, %lookup_desc.i617, %do_free.i613
  tail call void @free(ptr %hdr.i610)
  br label %bucle_arc_release.exit625

bucle_arc_release.exit625:                        ; preds = %bucle_arc_release.exit608, %do_release.i609, %skip_dtor.i616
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
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.120, i64 noundef %0) #32
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_f64_noeol(double noundef %0) local_unnamed_addr #3 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %0) #32
  ret void
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smax.i64(i64, i64) #4

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #5

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @buchar_linalg_extent_error(ptr noundef %0, ptr noundef %1, i64 noundef %2, i64 noundef %3) local_unnamed_addr #6 {
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.12.137, ptr noundef nonnull @.str.2.116) #32
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.12.137, ptr noundef %0) #32
  %7 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.12.137, ptr noundef nonnull @.str.17) #32
  %8 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.12.137, ptr noundef %1) #32
  %9 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.12.137, ptr noundef nonnull @.str.18) #32
  %10 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.120, i64 noundef %3) #32
  %11 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.12.137, ptr noundef nonnull @.str.19) #32
  %12 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.120, i64 noundef %2) #32
  %putchar = tail call i32 @putchar(i32 10)
  tail call void @exit(i32 noundef 1) #34
  unreachable
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_linalg_require_no_overlap(ptr noundef %0, ptr noundef %1, i64 noundef %2, i64 noundef %3, ptr noundef %4, i64 noundef %5, i64 noundef %6, i64 noundef %7) local_unnamed_addr #3 {
  %9 = icmp slt i64 %3, 1
  %10 = icmp slt i64 %6, 1
  %11 = or i1 %9, %10
  br i1 %11, label %.loopexit, label %12

12:                                               ; preds = %8
  %13 = ptrtoint ptr %1 to i64
  %14 = ptrtoint ptr %4 to i64
  %15 = mul i64 %7, %2
  %16 = mul i64 %7, %5
  %17 = icmp eq i64 %16, 0
  br label %18

18:                                               ; preds = %12, %32
  %19 = phi i64 [ 0, %12 ], [ %33, %32 ]
  %20 = mul i64 %15, %19
  %21 = add i64 %20, %13
  br i1 %17, label %22, label %23

22:                                               ; preds = %18
  %.not.not.not.not = icmp eq i64 %21, %14
  br i1 %.not.not.not.not, label %29, label %32

23:                                               ; preds = %18
  %24 = sub i64 %21, %14
  %25 = srem i64 %24, %16
  %26 = sdiv i64 %24, %16
  %27 = icmp ne i64 %25, 0
  %28 = icmp uge i64 %26, %6
  %.not6 = or i1 %27, %28
  br i1 %.not6, label %32, label %29

29:                                               ; preds = %23, %22
  %30 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.12.137, ptr noundef nonnull @.str.2.116) #32
  %31 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.12.137, ptr noundef %0) #32
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #34
  unreachable

32:                                               ; preds = %22, %23
  %33 = add nuw nsw i64 %19, 1
  %34 = icmp eq i64 %33, %3
  br i1 %34, label %.loopexit, label %18, !llvm.loop !129

.loopexit:                                        ; preds = %32, %8
  ret void
}

; Function Attrs: nofree noreturn nounwind uwtable
define dso_local void @buchar_linalg_status_error(ptr noundef %0, i32 noundef %1, i64 noundef %2) local_unnamed_addr #7 {
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.12.137, ptr noundef nonnull @.str.2.116) #32
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.12.137, ptr noundef %0) #32
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.12.137, ptr noundef nonnull @.str.17) #32
  switch i32 %1, label %19 [
    i32 1, label %7
    i32 2, label %9
    i32 3, label %11
    i32 4, label %13
    i32 5, label %15
    i32 6, label %17
  ]

7:                                                ; preds = %3
  %8 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.12.137, ptr noundef nonnull @.str.22) #32
  br label %23

9:                                                ; preds = %3
  %10 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.12.137, ptr noundef nonnull @.str.23) #32
  br label %23

11:                                               ; preds = %3
  %12 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.12.137, ptr noundef nonnull @.str.24) #32
  br label %23

13:                                               ; preds = %3
  %14 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.12.137, ptr noundef nonnull @.str.25) #32
  br label %23

15:                                               ; preds = %3
  %16 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.12.137, ptr noundef nonnull @.str.26) #32
  br label %23

17:                                               ; preds = %3
  %18 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.12.137, ptr noundef nonnull @.str.27) #32
  br label %23

19:                                               ; preds = %3
  %20 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.12.137, ptr noundef nonnull @.str.28) #32
  %21 = sext i32 %1 to i64
  %22 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.120, i64 noundef %21) #32
  br label %23

23:                                               ; preds = %19, %17, %15, %13, %11, %9, %7
  %24 = icmp sgt i64 %2, -1
  br i1 %24, label %25, label %28

25:                                               ; preds = %23
  %26 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.12.137, ptr noundef nonnull @.str.29) #32
  %27 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.120, i64 noundef %2) #32
  br label %28

28:                                               ; preds = %25, %23
  %putchar = tail call i32 @putchar(i32 10)
  tail call void @exit(i32 noundef 1) #34
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @buchar_sparse_index_error(i64 noundef %0, i64 noundef %1) local_unnamed_addr #6 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.12.137, ptr noundef nonnull @.str.30) #32
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.120, i64 noundef %0) #32
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.12.137, ptr noundef nonnull @.str.31) #32
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.120, i64 noundef %1) #32
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.158)
  tail call void @exit(i32 noundef 1) #34
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @buchar_sparse_absent_error(i64 noundef %0, i64 noundef %1) local_unnamed_addr #6 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.12.137, ptr noundef nonnull @.str.33) #32
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.120, i64 noundef %0) #32
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.12.137, ptr noundef nonnull @.str.31) #32
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.120, i64 noundef %1) #32
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.159)
  tail call void @exit(i32 noundef 1) #34
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @buchar_sparse_coord_error() local_unnamed_addr #6 {
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.160)
  tail call void @exit(i32 noundef 1) #34
  unreachable
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_complex_noeol(double noundef %0, double noundef %1) local_unnamed_addr #3 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %0) #32
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %1) #32
  %putchar = tail call i32 @putchar(i32 105)
  ret void
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.fabs.f64(double) #4

; Function Attrs: nounwind uwtable
define internal void @buchar_dynarray_arc_destructor(ptr noundef readonly %0) #8 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %3 = load ptr, ptr %2, align 8, !tbaa !89
  %4 = load ptr, ptr %0, align 8, !tbaa !89
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %6 = load i64, ptr %5, align 8, !tbaa !90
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
  %18 = load i64, ptr %17, align 8, !tbaa !90
  %19 = mul i64 %18, %16
  %20 = getelementptr inbounds nuw i8, ptr %17, i64 8
  %21 = load i64, ptr %20, align 8, !tbaa !90
  %22 = mul i64 %19, %21
  %23 = getelementptr inbounds nuw i8, ptr %17, i64 16
  %24 = load i64, ptr %23, align 8, !tbaa !90
  %25 = mul i64 %22, %24
  %26 = getelementptr inbounds nuw i8, ptr %17, i64 24
  %27 = load i64, ptr %26, align 8, !tbaa !90
  %28 = mul i64 %25, %27
  %29 = getelementptr inbounds nuw i8, ptr %17, i64 32
  %30 = load i64, ptr %29, align 8, !tbaa !90
  %31 = mul i64 %28, %30
  %32 = getelementptr inbounds nuw i8, ptr %17, i64 40
  %33 = load i64, ptr %32, align 8, !tbaa !90
  %34 = mul i64 %31, %33
  %35 = getelementptr inbounds nuw i8, ptr %17, i64 48
  %36 = load i64, ptr %35, align 8, !tbaa !90
  %37 = mul i64 %34, %36
  %38 = getelementptr inbounds nuw i8, ptr %17, i64 56
  %39 = load i64, ptr %38, align 8, !tbaa !90
  %40 = mul i64 %37, %39
  %41 = add nuw nsw i64 %15, 8
  %42 = icmp eq i64 %41, %13
  br i1 %42, label %43, label %14, !llvm.loop !142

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
  %54 = load i64, ptr %53, align 8, !tbaa !90
  %55 = mul i64 %54, %51
  %56 = add nuw nsw i64 %50, 1
  %57 = add nuw nsw i64 %52, 1
  %58 = icmp eq i64 %57, %10
  br i1 %58, label %.loopexit, label %49, !llvm.loop !143

.loopexit:                                        ; preds = %49, %43, %1
  %59 = phi i64 [ 1, %1 ], [ %40, %43 ], [ %55, %49 ]
  %60 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %61 = load i64, ptr %60, align 8, !tbaa !90
  %.not.i = icmp ne ptr %3, null
  %62 = icmp sgt i64 %59, 0
  %or.cond.i = and i1 %.not.i, %62
  br i1 %or.cond.i, label %body.i, label %buchar_arc_elems_release_n.exit

body.i:                                           ; preds = %.loopexit, %body.i
  %j1.i = phi i64 [ %64, %body.i ], [ 0, %.loopexit ]
  %63 = mul i64 %j1.i, %61
  %slot.i = getelementptr i8, ptr %4, i64 %63
  tail call void %3(i64 2, ptr %slot.i) #32
  %64 = add nuw nsw i64 %j1.i, 1
  %exitcond.not.i = icmp eq i64 %64, %59
  br i1 %exitcond.not.i, label %buchar_arc_elems_release_n.exit.loopexit, label %body.i

buchar_arc_elems_release_n.exit.loopexit:         ; preds = %body.i
  %.pre = load ptr, ptr %0, align 8, !tbaa !89
  %.pre8 = load i64, ptr %5, align 8, !tbaa !90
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
declare void @llvm.assume(i1 noundef) #9

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare ptr @llvm.ptrmask.p0.i64(ptr, i64) #4

; Function Attrs: mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local void @free(ptr allocptr noundef captures(none)) local_unnamed_addr #10

; Function Attrs: nofree nounwind uwtable
define dso_local range(i32 0, 64) i32 @bucle_arc_register_type(ptr noundef %0) local_unnamed_addr #11 {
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
define dso_local noalias noundef ptr @bucle_arc_alloc_zeroed(i32 noundef %0, i64 noundef %1) local_unnamed_addr #12 {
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
define dso_local nonnull ptr @buchar_dynarray_new_shaped(i64 noundef %0, i64 noundef %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #11 {
  %4 = icmp sgt i64 %0, 0
  br i1 %4, label %.preheader15, label %.loopexit14

5:                                                ; preds = %20
  %6 = icmp eq i32 %15, 0
  br i1 %6, label %36, label %.loopexit14

.preheader:                                       ; preds = %32, %34
  %7 = phi i64 [ %35, %34 ], [ %33, %32 ]
  %8 = getelementptr inbounds nuw i64, ptr %2, i64 %7
  %9 = load i64, ptr %8, align 8, !tbaa !31
  %10 = icmp sgt i64 %9, -1
  br i1 %10, label %12, label %.loopexit12

.loopexit12:                                      ; preds = %.preheader15, %.preheader
  %11 = phi i64 [ %9, %.preheader ], [ %28, %.preheader15 ]
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.46, i64 noundef %11) #32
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.46) #32
  unreachable

20:                                               ; preds = %.loopexit13
  %21 = extractvalue { i64, i1 } %17, 0
  %22 = add nuw nsw i64 %14, 1
  %23 = icmp eq i64 %22, %0
  br i1 %23, label %5, label %.preheader15, !llvm.loop !144

.preheader15:                                     ; preds = %3, %20
  %24 = phi i64 [ %21, %20 ], [ 1, %3 ]
  %25 = phi i64 [ %22, %20 ], [ 0, %3 ]
  %26 = phi i32 [ %15, %20 ], [ 0, %3 ]
  %27 = getelementptr inbounds nuw i64, ptr %2, i64 %25
  %28 = load i64, ptr %27, align 8, !tbaa !31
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
  br i1 %.not.not.not.not, label %.loopexit14, label %.preheader, !llvm.loop !145

36:                                               ; preds = %5
  %37 = icmp slt i64 %21, 0
  br i1 %37, label %38, label %.loopexit14

38:                                               ; preds = %36
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.46, i64 noundef %21) #32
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
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.46, i64 noundef %39) #32
  unreachable

45:                                               ; preds = %.loopexit14, %41
  %46 = mul i64 %39, %1
  %47 = tail call i64 @llvm.umax.i64(i64 %46, i64 1)
  %48 = shl i64 %0, 3
  %49 = sub i64 9223372036854775736, %48
  %50 = icmp ugt i64 %47, %49
  br i1 %50, label %51, label %52

51:                                               ; preds = %45
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.46, i64 noundef %39) #32
  unreachable

52:                                               ; preds = %45
  %53 = load i32, ptr @kBucharDynArrayTypeId, align 4, !tbaa !17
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
  store i32 %count.i.i, ptr @kBucharDynArrayTypeId, align 4, !tbaa !17
  br label %59

59:                                               ; preds = %bucle_arc_register_type.exit.i, %52
  %60 = phi i32 [ %53, %52 ], [ %count.i.i, %bucle_arc_register_type.exit.i ]
  %61 = icmp sgt i64 %47, %49
  br i1 %61, label %62, label %63

62:                                               ; preds = %59
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.46, i64 noundef range(i64 1, 0) %47) #32
  unreachable

63:                                               ; preds = %59
  %64 = add i64 %48, 71
  %65 = add i64 %64, %47
  %66 = icmp slt i64 %65, 0
  br i1 %66, label %67, label %68

67:                                               ; preds = %63
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.46, i64 noundef %65) #32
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.46) #32
  unreachable

dynarray_alloc.exit:                              ; preds = %bucle_arc_alloc_zeroed.exit.i
  %78 = getelementptr i8, ptr %hdr.i.i, i64 24
  store i64 %0, ptr %78, align 8, !tbaa !90
  %79 = getelementptr i8, ptr %hdr.i.i, i64 40
  store i64 %1, ptr %79, align 8, !tbaa !90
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
  %89 = load <2 x i64>, ptr %87, align 8, !tbaa !31
  %90 = load <2 x i64>, ptr %88, align 8, !tbaa !31
  %91 = getelementptr inbounds nuw i64, ptr %81, i64 %86
  %92 = getelementptr inbounds nuw i8, ptr %91, i64 16
  store <2 x i64> %89, ptr %91, align 8, !tbaa !90
  store <2 x i64> %90, ptr %92, align 8, !tbaa !90
  %93 = add nuw nsw i64 %86, 4
  %94 = icmp eq i64 %93, %84
  br i1 %94, label %95, label %85, !llvm.loop !147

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
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 8 %scevgep, ptr align 8 %scevgep81, i64 %100, i1 false), !tbaa !149
  %.pre = load i64, ptr %78, align 8, !tbaa !90
  %.pre82 = shl i64 %.pre, 3
  br label %.loopexit

.loopexit:                                        ; preds = %.loopexit.loopexit, %95, %dynarray_alloc.exit
  %.pre-phi = phi i64 [ %.pre82, %.loopexit.loopexit ], [ %48, %95 ], [ %48, %dynarray_alloc.exit ]
  %101 = getelementptr i8, ptr %payload.i.i, i64 %.pre-phi
  %102 = getelementptr i8, ptr %101, i64 71
  %103 = tail call align 32 ptr @llvm.ptrmask.p0.i64(ptr readonly %102, i64 -32)
  store ptr %103, ptr %payload.i.i, align 8, !tbaa !89
  %104 = getelementptr i8, ptr %hdr.i.i, i64 32
  store i64 %39, ptr %104, align 8, !tbaa !90
  ret ptr %payload.i.i
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare { i64, i1 } @llvm.smul.with.overflow.i64(i64, i64) #4

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare { i64, i1 } @llvm.umul.with.overflow.i64(i64, i64) #4

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umax.i64(i64, i64) #4

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @buchar_dynarray_dimension(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #13 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %4 = getelementptr inbounds i64, ptr %3, i64 %1
  %5 = load i64, ptr %4, align 8, !tbaa !90
  ret i64 %5
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #14

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #15

; Function Attrs: mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @realloc(ptr allocptr noundef captures(none), i64 noundef) local_unnamed_addr #16

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #17

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #18

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #18

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @calloc(i64 noundef, i64 noundef) local_unnamed_addr #19

; Function Attrs: cold nofree noreturn nounwind uwtable
define internal fastcc void @buchar_dynarray_oob(i64 noundef %0, i64 noundef %1) unnamed_addr #6 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.12.137, ptr noundef nonnull @.str.2.48) #32
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.120, i64 noundef %0) #32
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.12.137, ptr noundef nonnull @.str.3.49) #32
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.120, i64 noundef %1) #32
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.161)
  tail call void @exit(i32 noundef 1) #34
  unreachable
}

; Function Attrs: nofree nounwind uwtable
define dso_local ptr @buchar_dynarray_addr1(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #3 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %4 = icmp sgt i64 %1, -1
  %5 = load i64, ptr %3, align 8, !tbaa !90
  %6 = icmp slt i64 %1, %5
  %7 = select i1 %4, i1 %6, i1 false
  br i1 %7, label %9, label %8

8:                                                ; preds = %2
  tail call fastcc void @buchar_dynarray_oob(i64 noundef %1, i64 noundef %5)
  unreachable

9:                                                ; preds = %2
  %10 = load ptr, ptr %0, align 8, !tbaa !89
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %12 = load i64, ptr %11, align 8, !tbaa !90
  %13 = mul i64 %12, %1
  %14 = getelementptr inbounds i8, ptr %10, i64 %13
  ret ptr %14
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local ptr @buchar_dynarray_flat_addr(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #13 {
  %3 = load ptr, ptr %0, align 8, !tbaa !89
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %5 = load i64, ptr %4, align 8, !tbaa !90
  %6 = mul i64 %5, %1
  %7 = getelementptr inbounds i8, ptr %3, i64 %6
  ret ptr %7
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @bucle_arc_refcount(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #20 {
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
declare dso_local i32 @memcmp(ptr noundef captures(none), ptr noundef captures(none), i64 noundef) local_unnamed_addr #21

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias noundef ptr @bucle_arc_alloc(i32 noundef %0) local_unnamed_addr #22 {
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

; Function Attrs: mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define internal void @buchar_sparsearray_arc_destructor(ptr noundef readonly captures(none) %0) #23 {
  %2 = load ptr, ptr %0, align 8, !tbaa !33
  tail call void @free(ptr noundef %2)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load ptr, ptr %3, align 8, !tbaa !43
  tail call void @free(ptr noundef %4)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %6 = load ptr, ptr %5, align 8, !tbaa !26
  tail call void @free(ptr noundef %6)
  ret void
}

; Function Attrs: mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define internal void @buchar_sparsematrix_arc_destructor(ptr noundef readonly captures(none) %0) #23 {
  %2 = load ptr, ptr %0, align 8, !tbaa !34
  tail call void @free(ptr noundef %2)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load ptr, ptr %3, align 8, !tbaa !49
  tail call void @free(ptr noundef %4)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %6 = load ptr, ptr %5, align 8, !tbaa !50
  tail call void @free(ptr noundef %6)
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local nonnull ptr @buchar_sparsearray_new(i64 noundef %0, i64 noundef %1) local_unnamed_addr #11 {
  %3 = load i32, ptr @kBucharSparseArrayTypeId, align 4, !tbaa !17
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
  store ptr @kBucharSparseArrayDesc, ptr %slot.i, align 8
  %8 = add nuw nsw i32 %count.i4.pre, 1
  store i32 %8, ptr @bucle_arc_count, align 4
  store i32 %count.i4.pre, ptr @kBucharSparseArrayTypeId, align 4, !tbaa !17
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.80) #32
  unreachable

19:                                               ; preds = %bucle_arc_alloc.exit
  %20 = icmp slt i64 %0, 0
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %payload.i, i8 0, i64 16, i1 false)
  br i1 %20, label %21, label %22

21:                                               ; preds = %19
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.80, i64 noundef %0) #32
  unreachable

22:                                               ; preds = %19
  %23 = icmp samesign ugt i64 %0, 2305843009213693951
  br i1 %23, label %24, label %25

24:                                               ; preds = %22
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.80, i64 noundef %0) #32
  unreachable

25:                                               ; preds = %22
  %26 = tail call i64 @llvm.umax.i64(i64 %0, i64 1)
  %27 = tail call ptr @calloc(i64 noundef %26, i64 noundef 8) #33
  %28 = icmp eq ptr %27, null
  br i1 %28, label %29, label %30

29:                                               ; preds = %25
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.80) #32
  unreachable

30:                                               ; preds = %25
  %31 = getelementptr i8, ptr %hdr.i, i64 32
  store ptr %27, ptr %31, align 8, !tbaa !26
  %32 = getelementptr i8, ptr %hdr.i, i64 40
  store i64 %0, ptr %32, align 8, !tbaa !150
  %33 = getelementptr i8, ptr %hdr.i, i64 48
  %34 = getelementptr i8, ptr %hdr.i, i64 64
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %33, i8 0, i64 16, i1 false)
  store i64 %1, ptr %34, align 8, !tbaa !151
  ret ptr %payload.i
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(write, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @buchar_sparsearray_set_extent(ptr noundef readonly captures(none) %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #24 {
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %5 = load ptr, ptr %4, align 8, !tbaa !26
  %6 = getelementptr inbounds i64, ptr %5, i64 %1
  store i64 %2, ptr %6, align 8, !tbaa !31
  ret void
}

; Function Attrs: nounwind uwtable
define dso_local void @buchar_sparsearray_add(ptr noundef captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #25 {
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %5 = load i64, ptr %4, align 8, !tbaa !150
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %7 = load i64, ptr %6, align 8, !tbaa !32
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %9 = load i64, ptr %8, align 8, !tbaa !151
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %11 = load i64, ptr %10, align 8, !tbaa !152
  %12 = icmp ult i64 %7, %11
  br i1 %12, label %48, label %13

13:                                               ; preds = %3
  %14 = icmp eq i64 %11, 0
  %15 = shl i64 %11, 1
  %16 = select i1 %14, i64 8, i64 %15
  %17 = load ptr, ptr %0, align 8, !tbaa !33
  %18 = mul i64 %16, %5
  %19 = icmp slt i64 %18, 0
  br i1 %19, label %20, label %21

20:                                               ; preds = %13
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.1.81, i64 noundef %18) #32
  unreachable

21:                                               ; preds = %13
  %22 = icmp samesign ugt i64 %18, 2305843009213693951
  br i1 %22, label %23, label %24

23:                                               ; preds = %21
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.1.81, i64 noundef %18) #32
  unreachable

24:                                               ; preds = %21
  %25 = shl nuw i64 %18, 3
  %26 = tail call i64 @llvm.umax.i64(i64 %25, i64 1)
  %27 = tail call ptr @realloc(ptr noundef %17, i64 noundef %26) #35
  %28 = icmp eq ptr %27, null
  br i1 %28, label %29, label %30

29:                                               ; preds = %24
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.1.81) #32
  unreachable

30:                                               ; preds = %24
  store ptr %27, ptr %0, align 8, !tbaa !33
  %31 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %32 = load ptr, ptr %31, align 8, !tbaa !43
  %33 = icmp slt i64 %16, 0
  br i1 %33, label %34, label %35

34:                                               ; preds = %30
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.1.81, i64 noundef %16) #32
  unreachable

35:                                               ; preds = %30
  %36 = icmp eq i64 %9, 0
  br i1 %36, label %41, label %37

37:                                               ; preds = %35
  %38 = tail call { i64, i1 } @llvm.umul.with.overflow.i64(i64 %9, i64 %16)
  %39 = extractvalue { i64, i1 } %38, 1
  br i1 %39, label %40, label %41

40:                                               ; preds = %37
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.1.81, i64 noundef %16) #32
  unreachable

41:                                               ; preds = %35, %37
  %42 = mul i64 %16, %9
  %43 = tail call i64 @llvm.umax.i64(i64 %42, i64 1)
  %44 = tail call ptr @realloc(ptr noundef %32, i64 noundef %43) #35
  %45 = icmp eq ptr %44, null
  br i1 %45, label %46, label %47

46:                                               ; preds = %41
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.1.81) #32
  unreachable

47:                                               ; preds = %41
  store ptr %44, ptr %31, align 8, !tbaa !43
  store i64 %16, ptr %10, align 8, !tbaa !152
  br label %48

48:                                               ; preds = %47, %3
  %49 = load ptr, ptr %0, align 8, !tbaa !33
  %50 = mul i64 %7, %5
  %51 = getelementptr inbounds i64, ptr %49, i64 %50
  %52 = shl i64 %5, 3
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %51, ptr align 1 %1, i64 %52, i1 false)
  %53 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %54 = load ptr, ptr %53, align 8, !tbaa !43
  %55 = mul i64 %9, %7
  %56 = getelementptr inbounds i8, ptr %54, i64 %55
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %56, ptr align 1 %2, i64 %9, i1 false)
  %57 = add i64 %7, 1
  store i64 %57, ptr %6, align 8, !tbaa !32
  ret void
}

; Function Attrs: nofree nounwind uwtable
define internal fastcc nonnull ptr @buchar_sparsematrix_new(i64 noundef %0, i64 noundef %1, i64 noundef range(i64 0, 256) %2) unnamed_addr #11 {
  %4 = load i32, ptr @kBucharSparseMatrixTypeId, align 4, !tbaa !17
  %5 = icmp eq i32 %4, 0
  %count.i4.pre = load i32, ptr @bucle_arc_count, align 4
  br i1 %5, label %6, label %10

6:                                                ; preds = %3
  %7 = icmp ugt i32 %count.i4.pre, 63
  br i1 %7, label %registry_full.i, label %bucle_arc_register_type.exit

registry_full.i:                                  ; preds = %6
  %8 = sext i32 %count.i4.pre to i64
  tail call void @bucle_rt_extent_error(ptr nonnull @.bucle_arc_site, i64 %8)
  unreachable

bucle_arc_register_type.exit:                     ; preds = %6
  %idx.i = zext nneg i32 %count.i4.pre to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  store ptr @kBucharSparseMatrixDesc, ptr %slot.i, align 8
  %9 = add nuw nsw i32 %count.i4.pre, 1
  store i32 %9, ptr @bucle_arc_count, align 4
  store i32 %count.i4.pre, ptr @kBucharSparseMatrixTypeId, align 4, !tbaa !17
  br label %10

10:                                               ; preds = %3, %bucle_arc_register_type.exit
  %count.i4 = phi i32 [ %count.i4.pre, %3 ], [ %9, %bucle_arc_register_type.exit ]
  %11 = phi i32 [ %4, %3 ], [ %count.i4.pre, %bucle_arc_register_type.exit ]
  %12 = icmp eq i32 %11, 0
  %13 = icmp uge i32 %11, %count.i4
  %14 = or i1 %12, %13
  br i1 %14, label %bucle_arc_alloc.exit.thread, label %lookup.i

lookup.i:                                         ; preds = %10
  %idx.i5 = sext i32 %11 to i64
  %slot.i6 = getelementptr inbounds ptr, ptr @bucle_arc_registry, i64 %idx.i5
  %desc.i = load ptr, ptr %slot.i6, align 8
  %15 = icmp eq ptr %desc.i, null
  br i1 %15, label %bucle_arc_alloc.exit.thread, label %alloc.i

alloc.i:                                          ; preds = %lookup.i
  %szp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 8
  %psize.i = load i64, ptr %szp.i, align 4
  %total.i = add i64 %psize.i, 16
  %hdr.i = tail call ptr @malloc(i64 %total.i)
  %16 = icmp eq ptr %hdr.i, null
  br i1 %16, label %bucle_arc_alloc.exit.thread, label %bucle_arc_alloc.exit

bucle_arc_alloc.exit:                             ; preds = %alloc.i
  store i64 1, ptr %hdr.i, align 4
  %17 = getelementptr inbounds nuw i8, ptr %hdr.i, i64 8
  store i32 %11, ptr %17, align 4
  %18 = getelementptr inbounds nuw i8, ptr %hdr.i, i64 12
  store i32 0, ptr %18, align 4
  %payload.i = getelementptr i8, ptr %hdr.i, i64 16
  %19 = icmp eq ptr %payload.i, null
  br i1 %19, label %bucle_arc_alloc.exit.thread, label %20

bucle_arc_alloc.exit.thread:                      ; preds = %10, %lookup.i, %alloc.i, %bucle_arc_alloc.exit
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.82) #32
  unreachable

20:                                               ; preds = %bucle_arc_alloc.exit
  %21 = add i64 %0, 1
  %22 = icmp slt i64 %21, 0
  br i1 %22, label %23, label %24

23:                                               ; preds = %20
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.82, i64 noundef %21) #32
  unreachable

24:                                               ; preds = %20
  %25 = icmp samesign ugt i64 %21, 2305843009213693951
  br i1 %25, label %26, label %27

26:                                               ; preds = %24
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.82, i64 noundef %21) #32
  unreachable

27:                                               ; preds = %24
  %28 = tail call i64 @llvm.umax.i64(i64 %21, i64 1)
  %29 = tail call ptr @calloc(i64 noundef %28, i64 noundef 8) #33
  %30 = icmp eq ptr %29, null
  br i1 %30, label %31, label %32

31:                                               ; preds = %27
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.82) #32
  unreachable

32:                                               ; preds = %27
  store ptr %29, ptr %payload.i, align 8, !tbaa !34
  %33 = getelementptr i8, ptr %hdr.i, i64 24
  %34 = getelementptr i8, ptr %hdr.i, i64 40
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %33, i8 0, i64 16, i1 false)
  store i64 %0, ptr %34, align 8, !tbaa !117
  %35 = getelementptr i8, ptr %hdr.i, i64 48
  store i64 %1, ptr %35, align 8, !tbaa !118
  %36 = getelementptr i8, ptr %hdr.i, i64 56
  store i64 0, ptr %36, align 8, !tbaa !51
  %37 = getelementptr i8, ptr %hdr.i, i64 64
  store i64 %2, ptr %37, align 8, !tbaa !116
  ret ptr %payload.i
}

; Function Attrs: nofree nounwind uwtable
define dso_local nonnull ptr @buchar_sparsematrix_adopt(ptr noundef %0, ptr noundef %1, ptr noundef %2, i64 noundef %3, i64 noundef %4, i64 noundef %5, i64 noundef %6) local_unnamed_addr #11 {
  %8 = load i32, ptr @kBucharSparseMatrixTypeId, align 4, !tbaa !17
  %9 = icmp eq i32 %8, 0
  %count.i2.pre = load i32, ptr @bucle_arc_count, align 4
  br i1 %9, label %10, label %14

10:                                               ; preds = %7
  %11 = icmp ugt i32 %count.i2.pre, 63
  br i1 %11, label %registry_full.i, label %bucle_arc_register_type.exit

registry_full.i:                                  ; preds = %10
  %12 = sext i32 %count.i2.pre to i64
  tail call void @bucle_rt_extent_error(ptr nonnull @.bucle_arc_site, i64 %12)
  unreachable

bucle_arc_register_type.exit:                     ; preds = %10
  %idx.i = zext nneg i32 %count.i2.pre to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  store ptr @kBucharSparseMatrixDesc, ptr %slot.i, align 8
  %13 = add nuw nsw i32 %count.i2.pre, 1
  store i32 %13, ptr @bucle_arc_count, align 4
  store i32 %count.i2.pre, ptr @kBucharSparseMatrixTypeId, align 4, !tbaa !17
  br label %14

14:                                               ; preds = %7, %bucle_arc_register_type.exit
  %count.i2 = phi i32 [ %count.i2.pre, %7 ], [ %13, %bucle_arc_register_type.exit ]
  %15 = phi i32 [ %8, %7 ], [ %count.i2.pre, %bucle_arc_register_type.exit ]
  %16 = icmp eq i32 %15, 0
  %17 = icmp uge i32 %15, %count.i2
  %18 = or i1 %16, %17
  br i1 %18, label %bucle_arc_alloc.exit.thread, label %lookup.i

lookup.i:                                         ; preds = %14
  %idx.i3 = sext i32 %15 to i64
  %slot.i4 = getelementptr inbounds ptr, ptr @bucle_arc_registry, i64 %idx.i3
  %desc.i = load ptr, ptr %slot.i4, align 8
  %19 = icmp eq ptr %desc.i, null
  br i1 %19, label %bucle_arc_alloc.exit.thread, label %alloc.i

alloc.i:                                          ; preds = %lookup.i
  %szp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 8
  %psize.i = load i64, ptr %szp.i, align 4
  %total.i = add i64 %psize.i, 16
  %hdr.i = tail call ptr @malloc(i64 %total.i)
  %20 = icmp eq ptr %hdr.i, null
  br i1 %20, label %bucle_arc_alloc.exit.thread, label %bucle_arc_alloc.exit

bucle_arc_alloc.exit:                             ; preds = %alloc.i
  store i64 1, ptr %hdr.i, align 4
  %21 = getelementptr inbounds nuw i8, ptr %hdr.i, i64 8
  store i32 %15, ptr %21, align 4
  %22 = getelementptr inbounds nuw i8, ptr %hdr.i, i64 12
  store i32 0, ptr %22, align 4
  %payload.i = getelementptr i8, ptr %hdr.i, i64 16
  %23 = icmp eq ptr %payload.i, null
  br i1 %23, label %bucle_arc_alloc.exit.thread, label %24

bucle_arc_alloc.exit.thread:                      ; preds = %14, %lookup.i, %alloc.i, %bucle_arc_alloc.exit
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.82) #32
  unreachable

24:                                               ; preds = %bucle_arc_alloc.exit
  store ptr %0, ptr %payload.i, align 8, !tbaa !34
  %25 = getelementptr i8, ptr %hdr.i, i64 24
  store ptr %1, ptr %25, align 8, !tbaa !49
  %26 = getelementptr i8, ptr %hdr.i, i64 32
  store ptr %2, ptr %26, align 8, !tbaa !50
  %27 = getelementptr i8, ptr %hdr.i, i64 40
  store i64 %3, ptr %27, align 8, !tbaa !117
  %28 = getelementptr i8, ptr %hdr.i, i64 48
  store i64 %4, ptr %28, align 8, !tbaa !118
  %29 = getelementptr i8, ptr %hdr.i, i64 56
  store i64 %5, ptr %29, align 8, !tbaa !51
  %30 = getelementptr i8, ptr %hdr.i, i64 64
  store i64 %6, ptr %30, align 8, !tbaa !116
  ret ptr %payload.i
}

; Function Attrs: nounwind uwtable
define dso_local nonnull ptr @buchar_sparsematrix_finalize(ptr noundef readonly captures(none) %0, i64 noundef %1, i64 noundef %2, i64 noundef %3, i64 noundef %4) local_unnamed_addr #25 {
  %6 = and i64 %3, 255
  %7 = lshr i64 %3, 8
  %8 = and i64 %7, 255
  %9 = and i64 %4, 255
  %10 = lshr i64 %4, 8
  %11 = and i64 %10, 255
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %13 = load i64, ptr %12, align 8, !tbaa !32
  %14 = tail call fastcc ptr @buchar_sparsematrix_new(i64 noundef %1, i64 noundef %2, i64 noundef %11)
  %15 = icmp eq i64 %13, 0
  br i1 %15, label %495, label %16

16:                                               ; preds = %5
  %17 = load ptr, ptr %0, align 8, !tbaa !33
  %18 = load ptr, ptr %14, align 8, !tbaa !34
  %19 = icmp sgt i64 %13, 0
  br i1 %19, label %.preheader33, label %.loopexit34

.loopexit34:                                      ; preds = %16
  %20 = icmp sgt i64 %1, 0
  br i1 %20, label %.loopexit34.thread, label %.loopexit32.thread

.loopexit34.thread:                               ; preds = %40, %.loopexit34
  %21 = load i64, ptr %18, align 8, !tbaa !31
  %22 = and i64 %1, 3
  %23 = icmp samesign ult i64 %1, 4
  br i1 %23, label %49, label %24

24:                                               ; preds = %.loopexit34.thread
  %25 = and i64 %1, 9223372036854775804
  br label %105

.preheader33:                                     ; preds = %16, %40
  %26 = phi i64 [ %45, %40 ], [ 0, %16 ]
  %27 = shl i64 %26, 4
  %28 = getelementptr inbounds i8, ptr %17, i64 %27
  %29 = load i64, ptr %28, align 8, !tbaa !31
  %30 = icmp sgt i64 %29, -1
  br i1 %30, label %31, label %39

31:                                               ; preds = %.preheader33
  %32 = getelementptr i8, ptr %28, i64 8
  %33 = load i64, ptr %32, align 8, !tbaa !31
  %34 = icmp slt i64 %29, %1
  %35 = icmp sgt i64 %33, -1
  %36 = icmp slt i64 %33, %2
  %37 = and i1 %35, %36
  %38 = select i1 %34, i1 %37, i1 false
  br i1 %38, label %40, label %39

39:                                               ; preds = %31, %.preheader33
  tail call void @buchar_sparse_coord_error() #32
  unreachable

40:                                               ; preds = %31
  %41 = getelementptr i64, ptr %18, i64 %29
  %42 = getelementptr i8, ptr %41, i64 8
  %43 = load i64, ptr %42, align 8, !tbaa !31
  %44 = add i64 %43, 1
  store i64 %44, ptr %42, align 8, !tbaa !31
  %45 = add nuw nsw i64 %26, 1
  %46 = icmp eq i64 %45, %13
  br i1 %46, label %.loopexit34.thread, label %.preheader33, !llvm.loop !153

47:                                               ; preds = %105
  %48 = icmp eq i64 %22, 0
  br i1 %48, label %.loopexit32, label %49

49:                                               ; preds = %47, %.loopexit34.thread
  %50 = phi i64 [ %21, %.loopexit34.thread ], [ %121, %47 ]
  %51 = phi i64 [ 0, %.loopexit34.thread ], [ %25, %47 ]
  %52 = icmp ne i64 %22, 0
  tail call void @llvm.assume(i1 %52)
  br label %53

53:                                               ; preds = %53, %49
  %54 = phi i64 [ %60, %53 ], [ %50, %49 ]
  %55 = phi i64 [ %57, %53 ], [ %51, %49 ]
  %56 = phi i64 [ %61, %53 ], [ 0, %49 ]
  %57 = add nuw nsw i64 %55, 1
  %58 = getelementptr inbounds nuw i64, ptr %18, i64 %57
  %59 = load i64, ptr %58, align 8, !tbaa !31
  %60 = add i64 %59, %54
  store i64 %60, ptr %58, align 8, !tbaa !31
  %61 = add nuw nsw i64 %56, 1
  %62 = icmp eq i64 %61, %22
  br i1 %62, label %.loopexit32, label %53, !llvm.loop !154

.loopexit32:                                      ; preds = %53, %47
  %63 = icmp slt i64 %13, 0
  br i1 %63, label %.loopexit32.thread, label %64

.loopexit32.thread:                               ; preds = %.loopexit34, %.loopexit32
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.82, i64 noundef %13) #32
  unreachable

64:                                               ; preds = %.loopexit32
  %65 = icmp samesign ugt i64 %13, 2305843009213693951
  br i1 %65, label %66, label %67

66:                                               ; preds = %64
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.82, i64 noundef %13) #32
  unreachable

67:                                               ; preds = %64
  %68 = tail call ptr @calloc(i64 noundef %13, i64 noundef 8) #33
  %69 = icmp eq ptr %68, null
  br i1 %69, label %70, label %71

70:                                               ; preds = %67
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.82) #32
  unreachable

71:                                               ; preds = %67
  %72 = icmp eq i64 %11, 0
  br i1 %72, label %77, label %73

73:                                               ; preds = %71
  %74 = tail call { i64, i1 } @llvm.umul.with.overflow.i64(i64 %11, i64 %13)
  %75 = extractvalue { i64, i1 } %74, 1
  br i1 %75, label %76, label %77

76:                                               ; preds = %73
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.82, i64 noundef %13) #32
  unreachable

77:                                               ; preds = %73, %71
  %78 = tail call i64 @llvm.umax.i64(i64 %11, i64 1)
  %79 = tail call ptr @calloc(i64 noundef %13, i64 noundef %78) #33
  %80 = icmp eq ptr %79, null
  br i1 %80, label %81, label %82

81:                                               ; preds = %77
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.82) #32
  unreachable

82:                                               ; preds = %77
  %83 = add nuw i64 %1, 1
  %84 = icmp slt i64 %83, 0
  br i1 %84, label %85, label %86

85:                                               ; preds = %82
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.82, i64 noundef %83) #32
  unreachable

86:                                               ; preds = %82
  %87 = icmp samesign ugt i64 %1, 2305843009213693950
  br i1 %87, label %88, label %89

88:                                               ; preds = %86
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.82, i64 noundef %83) #32
  unreachable

89:                                               ; preds = %86
  %90 = tail call ptr @calloc(i64 noundef %83, i64 noundef 8) #33
  %91 = icmp eq ptr %90, null
  br i1 %91, label %92, label %93

92:                                               ; preds = %89
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.82) #32
  unreachable

93:                                               ; preds = %89
  %94 = shl nuw i64 %83, 3
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(1) %90, ptr noundef nonnull align 1 dereferenceable(1) %18, i64 %94, i1 false)
  %95 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %96 = load ptr, ptr %95, align 8, !tbaa !43
  %97 = icmp eq i64 %6, 0
  %98 = icmp eq i64 %6, 2
  %99 = icmp eq i64 %9, 2
  %100 = icmp eq i64 %9, 0
  %101 = trunc i64 %7 to i8
  %102 = and i64 %3, 65536
  %103 = icmp eq i64 %102, 0
  %104 = trunc i64 %10 to i8
  br label %129

105:                                              ; preds = %105, %24
  %106 = phi i64 [ %21, %24 ], [ %121, %105 ]
  %107 = phi i64 [ 0, %24 ], [ %118, %105 ]
  %108 = getelementptr inbounds nuw i64, ptr %18, i64 %107
  %109 = getelementptr inbounds nuw i8, ptr %108, i64 8
  %110 = load i64, ptr %109, align 8, !tbaa !31
  %111 = add i64 %110, %106
  store i64 %111, ptr %109, align 8, !tbaa !31
  %112 = getelementptr inbounds nuw i8, ptr %108, i64 16
  %113 = load i64, ptr %112, align 8, !tbaa !31
  %114 = add i64 %113, %111
  store i64 %114, ptr %112, align 8, !tbaa !31
  %115 = getelementptr inbounds nuw i8, ptr %108, i64 24
  %116 = load i64, ptr %115, align 8, !tbaa !31
  %117 = add i64 %116, %114
  store i64 %117, ptr %115, align 8, !tbaa !31
  %118 = add nuw nsw i64 %107, 4
  %119 = getelementptr inbounds nuw i64, ptr %18, i64 %118
  %120 = load i64, ptr %119, align 8, !tbaa !31
  %121 = add i64 %120, %117
  store i64 %121, ptr %119, align 8, !tbaa !31
  %122 = icmp eq i64 %118, %25
  br i1 %122, label %47, label %105, !llvm.loop !155

.loopexit31:                                      ; preds = %201
  %123 = tail call ptr @calloc(i64 noundef %83, i64 noundef 8) #33
  %124 = icmp eq ptr %123, null
  br i1 %124, label %125, label %126

125:                                              ; preds = %.loopexit31
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.82) #32
  unreachable

126:                                              ; preds = %.loopexit31
  %127 = and i64 %4, 65536
  %128 = icmp eq i64 %127, 0
  br label %210

129:                                              ; preds = %93, %201
  %130 = phi i64 [ 0, %93 ], [ %202, %201 ]
  %131 = shl i64 %130, 4
  %132 = getelementptr inbounds i8, ptr %17, i64 %131
  %133 = load i64, ptr %132, align 8, !tbaa !31
  %134 = getelementptr inbounds i64, ptr %90, i64 %133
  %135 = load i64, ptr %134, align 8, !tbaa !31
  %136 = add i64 %135, 1
  store i64 %136, ptr %134, align 8, !tbaa !31
  %137 = getelementptr i8, ptr %132, i64 8
  %138 = load i64, ptr %137, align 8, !tbaa !31
  %139 = getelementptr inbounds i64, ptr %68, i64 %135
  store i64 %138, ptr %139, align 8, !tbaa !31
  %140 = mul i64 %130, %8
  %141 = getelementptr inbounds i8, ptr %96, i64 %140
  br i1 %97, label %142, label %162

142:                                              ; preds = %129
  switch i8 %101, label %152 [
    i8 1, label %143
    i8 2, label %146
    i8 4, label %149
  ]

143:                                              ; preds = %142
  %144 = load i8, ptr %141, align 1, !noalias !156
  %145 = zext i8 %144 to i64
  br label %154

146:                                              ; preds = %142
  %147 = load i16, ptr %141, align 1, !noalias !156
  %148 = zext i16 %147 to i64
  br label %154

149:                                              ; preds = %142
  %150 = load i32, ptr %141, align 1, !noalias !156
  %151 = zext i32 %150 to i64
  br label %154

152:                                              ; preds = %142
  %153 = load i64, ptr %141, align 1, !noalias !156
  br label %167

154:                                              ; preds = %149, %146, %143
  %155 = phi i64 [ %151, %149 ], [ %145, %143 ], [ %148, %146 ]
  %156 = phi i64 [ 4294967295, %149 ], [ 255, %143 ], [ 65535, %146 ]
  %157 = phi i64 [ 32, %149 ], [ 56, %143 ], [ 48, %146 ]
  %158 = and i64 %156, %155
  %159 = shl i64 %155, %157
  %160 = ashr exact i64 %159, %157
  %161 = select i1 %103, i64 %160, i64 %158
  br label %167

162:                                              ; preds = %129
  %163 = load double, ptr %141, align 1, !noalias !156
  br i1 %98, label %164, label %176

164:                                              ; preds = %162
  %165 = getelementptr inbounds nuw i8, ptr %141, i64 8
  %166 = load double, ptr %165, align 1, !noalias !156
  br label %181

167:                                              ; preds = %152, %154
  %168 = phi i64 [ %161, %154 ], [ %153, %152 ]
  br i1 %100, label %169, label %172

169:                                              ; preds = %167
  %170 = mul i64 %135, %11
  %171 = getelementptr inbounds i8, ptr %79, i64 %170
  br label %185

172:                                              ; preds = %167
  %173 = uitofp i64 %168 to double
  %174 = sitofp i64 %168 to double
  %175 = select i1 %103, double %174, double %173
  br label %177

176:                                              ; preds = %162
  br i1 %99, label %177, label %181

177:                                              ; preds = %172, %176
  %178 = phi double [ %163, %176 ], [ %175, %172 ]
  %179 = mul i64 %135, %11
  %180 = getelementptr inbounds i8, ptr %79, i64 %179
  br label %195

181:                                              ; preds = %164, %176
  %182 = phi double [ %166, %164 ], [ 0.000000e+00, %176 ]
  %183 = mul i64 %135, %11
  %184 = getelementptr inbounds i8, ptr %79, i64 %183
  br i1 %100, label %185, label %195

185:                                              ; preds = %169, %181
  %186 = phi ptr [ %171, %169 ], [ %184, %181 ]
  %187 = phi i64 [ %168, %169 ], [ 0, %181 ]
  switch i8 %104, label %194 [
    i8 1, label %188
    i8 2, label %190
    i8 4, label %192
  ]

188:                                              ; preds = %185
  %189 = trunc i64 %187 to i8
  store i8 %189, ptr %186, align 1
  br label %201

190:                                              ; preds = %185
  %191 = trunc i64 %187 to i16
  store i16 %191, ptr %186, align 1
  br label %201

192:                                              ; preds = %185
  %193 = trunc i64 %187 to i32
  store i32 %193, ptr %186, align 1
  br label %201

194:                                              ; preds = %185
  store i64 %187, ptr %186, align 1
  br label %201

195:                                              ; preds = %177, %181
  %196 = phi ptr [ %180, %177 ], [ %184, %181 ]
  %197 = phi double [ 0.000000e+00, %177 ], [ %182, %181 ]
  %198 = phi double [ %178, %177 ], [ %163, %181 ]
  store double %198, ptr %196, align 1
  br i1 %99, label %199, label %201

199:                                              ; preds = %195
  %200 = getelementptr inbounds nuw i8, ptr %196, i64 8
  store double %197, ptr %200, align 1
  br label %201

201:                                              ; preds = %188, %190, %192, %194, %195, %199
  %202 = add nuw nsw i64 %130, 1
  %203 = icmp eq i64 %202, %13
  br i1 %203, label %.loopexit31, label %129, !llvm.loop !159

.loopexit26:                                      ; preds = %491, %.loopexit28
  %204 = phi i64 [ %213, %.loopexit28 ], [ %492, %491 ]
  %205 = icmp eq i64 %214, %1
  br i1 %205, label %.loopexit30, label %210, !llvm.loop !160

.loopexit30:                                      ; preds = %.loopexit26
  %206 = getelementptr inbounds nuw i64, ptr %123, i64 %1
  store i64 %204, ptr %206, align 8, !tbaa !31
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(1) %18, ptr noundef nonnull align 1 dereferenceable(1) %123, i64 %94, i1 false)
  tail call void @free(ptr noundef %123)
  tail call void @free(ptr noundef %90)
  %207 = getelementptr inbounds nuw i8, ptr %14, i64 8
  store ptr %68, ptr %207, align 8, !tbaa !49
  %208 = getelementptr inbounds nuw i8, ptr %14, i64 16
  store ptr %79, ptr %208, align 8, !tbaa !50
  %209 = getelementptr inbounds nuw i8, ptr %14, i64 40
  store i64 %204, ptr %209, align 8, !tbaa !51
  br label %495

210:                                              ; preds = %126, %.loopexit26
  %211 = phi i64 [ %21, %126 ], [ %216, %.loopexit26 ]
  %212 = phi i64 [ 0, %126 ], [ %214, %.loopexit26 ]
  %213 = phi i64 [ 0, %126 ], [ %204, %.loopexit26 ]
  %214 = add nuw nsw i64 %212, 1
  %215 = getelementptr inbounds nuw i64, ptr %18, i64 %214
  %216 = load i64, ptr %215, align 8, !tbaa !31
  %217 = getelementptr inbounds nuw i64, ptr %123, i64 %212
  store i64 %213, ptr %217, align 8, !tbaa !31
  %218 = icmp slt i64 %211, %216
  br i1 %218, label %.preheader29, label %.loopexit28

.preheader29:                                     ; preds = %210, %.loopexit
  %219 = phi i64 [ %304, %.loopexit ], [ %211, %210 ]
  %220 = icmp sgt i64 %219, %211
  br i1 %220, label %221, label %.loopexit

221:                                              ; preds = %.preheader29
  %222 = getelementptr inbounds i64, ptr %68, i64 %219
  %223 = load i64, ptr %222, align 8, !tbaa !31
  br label %224

224:                                              ; preds = %221, %302
  %225 = phi i64 [ %226, %302 ], [ %219, %221 ]
  %226 = add nsw i64 %225, -1
  %227 = getelementptr inbounds i64, ptr %68, i64 %226
  %228 = load i64, ptr %227, align 8, !tbaa !31
  %229 = icmp slt i64 %223, %228
  br i1 %229, label %230, label %.loopexit

230:                                              ; preds = %224
  %231 = getelementptr inbounds i64, ptr %68, i64 %225
  store i64 %228, ptr %231, align 8, !tbaa !31
  store i64 %223, ptr %227, align 8, !tbaa !31
  %232 = mul i64 %225, %11
  %233 = getelementptr inbounds i8, ptr %79, i64 %232
  br i1 %100, label %234, label %254

234:                                              ; preds = %230
  switch i8 %104, label %244 [
    i8 1, label %235
    i8 2, label %238
    i8 4, label %241
  ]

235:                                              ; preds = %234
  %236 = load i8, ptr %233, align 1, !noalias !161
  %237 = zext i8 %236 to i64
  br label %246

238:                                              ; preds = %234
  %239 = load i16, ptr %233, align 1, !noalias !161
  %240 = zext i16 %239 to i64
  br label %246

241:                                              ; preds = %234
  %242 = load i32, ptr %233, align 1, !noalias !161
  %243 = zext i32 %242 to i64
  br label %246

244:                                              ; preds = %234
  %245 = load i64, ptr %233, align 1, !noalias !161
  br label %256

246:                                              ; preds = %241, %238, %235
  %247 = phi i64 [ %243, %241 ], [ %237, %235 ], [ %240, %238 ]
  %248 = phi i64 [ 4294967295, %241 ], [ 255, %235 ], [ 65535, %238 ]
  %249 = phi i64 [ 32, %241 ], [ 56, %235 ], [ 48, %238 ]
  %250 = and i64 %248, %247
  %251 = shl i64 %247, %249
  %252 = ashr exact i64 %251, %249
  %253 = select i1 %128, i64 %252, i64 %250
  br label %256

254:                                              ; preds = %230
  %255 = load i64, ptr %233, align 1, !noalias !161
  br i1 %99, label %295, label %291

256:                                              ; preds = %244, %246
  %257 = phi i64 [ %253, %246 ], [ %245, %244 ]
  %258 = mul i64 %226, %11
  %259 = getelementptr inbounds i8, ptr %79, i64 %258
  switch i8 %104, label %269 [
    i8 1, label %260
    i8 2, label %263
    i8 4, label %266
  ]

260:                                              ; preds = %256
  %261 = load i8, ptr %259, align 1, !noalias !164
  %262 = zext i8 %261 to i64
  br label %271

263:                                              ; preds = %256
  %264 = load i16, ptr %259, align 1, !noalias !164
  %265 = zext i16 %264 to i64
  br label %271

266:                                              ; preds = %256
  %267 = load i32, ptr %259, align 1, !noalias !164
  %268 = zext i32 %267 to i64
  br label %271

269:                                              ; preds = %256
  %270 = load i64, ptr %259, align 1, !noalias !164
  br label %279

271:                                              ; preds = %266, %263, %260
  %272 = phi i64 [ %268, %266 ], [ %262, %260 ], [ %265, %263 ]
  %273 = phi i64 [ 4294967295, %266 ], [ 255, %260 ], [ 65535, %263 ]
  %274 = phi i64 [ 32, %266 ], [ 56, %260 ], [ 48, %263 ]
  %275 = and i64 %273, %272
  %276 = shl i64 %272, %274
  %277 = ashr exact i64 %276, %274
  %278 = select i1 %128, i64 %277, i64 %275
  br label %279

279:                                              ; preds = %269, %271
  %280 = phi i64 [ %278, %271 ], [ %270, %269 ]
  switch i8 %104, label %290 [
    i8 1, label %281
    i8 2, label %284
    i8 4, label %287
  ]

281:                                              ; preds = %279
  %282 = trunc i64 %280 to i8
  store i8 %282, ptr %233, align 1
  %283 = trunc i64 %257 to i8
  store i8 %283, ptr %259, align 1
  br label %302

284:                                              ; preds = %279
  %285 = trunc i64 %280 to i16
  store i16 %285, ptr %233, align 1
  %286 = trunc i64 %257 to i16
  store i16 %286, ptr %259, align 1
  br label %302

287:                                              ; preds = %279
  %288 = trunc i64 %280 to i32
  store i32 %288, ptr %233, align 1
  %289 = trunc i64 %257 to i32
  store i32 %289, ptr %259, align 1
  br label %302

290:                                              ; preds = %279
  store i64 %280, ptr %233, align 1
  store i64 %257, ptr %259, align 1
  br label %302

291:                                              ; preds = %254
  %292 = mul i64 %226, %11
  %293 = getelementptr inbounds i8, ptr %79, i64 %292
  %294 = load i64, ptr %293, align 1, !noalias !164
  store i64 %294, ptr %233, align 1
  store i64 %255, ptr %293, align 1
  br label %302

295:                                              ; preds = %254
  %296 = getelementptr inbounds nuw i8, ptr %233, i64 8
  %297 = load i64, ptr %296, align 1, !noalias !161
  %298 = mul i64 %226, %11
  %299 = getelementptr inbounds i8, ptr %79, i64 %298
  %300 = getelementptr inbounds nuw i8, ptr %299, i64 8
  %301 = load <2 x i64>, ptr %299, align 1, !noalias !52
  store <2 x i64> %301, ptr %233, align 1
  store i64 %255, ptr %299, align 1
  store i64 %297, ptr %300, align 1
  br label %302

302:                                              ; preds = %291, %281, %284, %287, %290, %295
  %303 = icmp sgt i64 %226, %211
  br i1 %303, label %224, label %.loopexit, !llvm.loop !167

.loopexit:                                        ; preds = %224, %302, %.preheader29
  %304 = add nsw i64 %219, 1
  %305 = icmp eq i64 %304, %216
  br i1 %305, label %.preheader27, label %.preheader29, !llvm.loop !168

.loopexit28:                                      ; preds = %422, %210
  %306 = phi i64 [ %213, %210 ], [ %423, %422 ]
  %307 = icmp slt i64 %213, %306
  br i1 %307, label %.preheader, label %.loopexit26

.preheader27:                                     ; preds = %.loopexit, %422
  %308 = phi i64 [ %424, %422 ], [ %211, %.loopexit ]
  %309 = phi i64 [ %423, %422 ], [ %213, %.loopexit ]
  %310 = getelementptr inbounds i64, ptr %68, i64 %308
  %311 = load i64, ptr %310, align 8, !tbaa !31
  %312 = mul i64 %308, %11
  %313 = getelementptr inbounds i8, ptr %79, i64 %312
  br i1 %100, label %314, label %334

314:                                              ; preds = %.preheader27
  switch i8 %104, label %324 [
    i8 1, label %315
    i8 2, label %318
    i8 4, label %321
  ]

315:                                              ; preds = %314
  %316 = load i8, ptr %313, align 1, !noalias !169
  %317 = zext i8 %316 to i64
  br label %326

318:                                              ; preds = %314
  %319 = load i16, ptr %313, align 1, !noalias !169
  %320 = zext i16 %319 to i64
  br label %326

321:                                              ; preds = %314
  %322 = load i32, ptr %313, align 1, !noalias !169
  %323 = zext i32 %322 to i64
  br label %326

324:                                              ; preds = %314
  %325 = load i64, ptr %313, align 1, !noalias !169
  br label %339

326:                                              ; preds = %321, %318, %315
  %327 = phi i64 [ %323, %321 ], [ %317, %315 ], [ %320, %318 ]
  %328 = phi i64 [ 4294967295, %321 ], [ 255, %315 ], [ 65535, %318 ]
  %329 = phi i64 [ 32, %321 ], [ 56, %315 ], [ 48, %318 ]
  %330 = and i64 %328, %327
  %331 = shl i64 %327, %329
  %332 = ashr exact i64 %331, %329
  %333 = select i1 %128, i64 %332, i64 %330
  br label %339

334:                                              ; preds = %.preheader27
  %335 = load double, ptr %313, align 1, !noalias !169
  br i1 %99, label %336, label %339

336:                                              ; preds = %334
  %337 = getelementptr inbounds nuw i8, ptr %313, i64 8
  %338 = load double, ptr %337, align 1, !noalias !169
  br label %339

339:                                              ; preds = %324, %326, %334, %336
  %340 = phi double [ 0.000000e+00, %334 ], [ %338, %336 ], [ 0.000000e+00, %326 ], [ 0.000000e+00, %324 ]
  %341 = phi double [ %335, %334 ], [ %335, %336 ], [ 0.000000e+00, %326 ], [ 0.000000e+00, %324 ]
  %342 = phi i64 [ 0, %334 ], [ 0, %336 ], [ %333, %326 ], [ %325, %324 ]
  %343 = icmp sgt i64 %309, %213
  br i1 %343, label %344, label %405

344:                                              ; preds = %339
  %345 = add nsw i64 %309, -1
  %346 = getelementptr inbounds i64, ptr %68, i64 %345
  %347 = load i64, ptr %346, align 8, !tbaa !31
  %348 = icmp eq i64 %347, %311
  br i1 %348, label %349, label %405

349:                                              ; preds = %344
  %350 = mul i64 %345, %11
  %351 = getelementptr inbounds i8, ptr %79, i64 %350
  br i1 %100, label %352, label %372

352:                                              ; preds = %349
  switch i8 %104, label %362 [
    i8 1, label %353
    i8 2, label %356
    i8 4, label %359
  ]

353:                                              ; preds = %352
  %354 = load i8, ptr %351, align 1, !noalias !172
  %355 = zext i8 %354 to i64
  br label %364

356:                                              ; preds = %352
  %357 = load i16, ptr %351, align 1, !noalias !172
  %358 = zext i16 %357 to i64
  br label %364

359:                                              ; preds = %352
  %360 = load i32, ptr %351, align 1, !noalias !172
  %361 = zext i32 %360 to i64
  br label %364

362:                                              ; preds = %352
  %363 = load i64, ptr %351, align 1, !noalias !172
  br label %374

364:                                              ; preds = %359, %356, %353
  %365 = phi i64 [ %361, %359 ], [ %355, %353 ], [ %358, %356 ]
  %366 = phi i64 [ 4294967295, %359 ], [ 255, %353 ], [ 65535, %356 ]
  %367 = phi i64 [ 32, %359 ], [ 56, %353 ], [ 48, %356 ]
  %368 = and i64 %366, %365
  %369 = shl i64 %365, %367
  %370 = ashr exact i64 %369, %367
  %371 = select i1 %128, i64 %370, i64 %368
  br label %374

372:                                              ; preds = %349
  %373 = load double, ptr %351, align 1, !noalias !172
  br i1 %99, label %397, label %395

374:                                              ; preds = %362, %364
  %375 = phi i64 [ %371, %364 ], [ %363, %362 ]
  %376 = add i64 %375, %342
  switch i8 %104, label %386 [
    i8 1, label %379
    i8 2, label %377
    i8 4, label %378
  ]

377:                                              ; preds = %374
  br label %379

378:                                              ; preds = %374
  br label %379

379:                                              ; preds = %378, %377, %374
  %380 = phi i64 [ 4294967295, %378 ], [ 65535, %377 ], [ 255, %374 ]
  %381 = phi i64 [ 32, %378 ], [ 48, %377 ], [ 56, %374 ]
  %382 = and i64 %380, %376
  %383 = shl i64 %376, %381
  %384 = ashr exact i64 %383, %381
  %385 = select i1 %128, i64 %384, i64 %382
  br label %386

386:                                              ; preds = %374, %379
  %387 = phi i64 [ %385, %379 ], [ %376, %374 ]
  switch i8 %104, label %394 [
    i8 1, label %388
    i8 2, label %390
    i8 4, label %392
  ]

388:                                              ; preds = %386
  %389 = trunc i64 %387 to i8
  store i8 %389, ptr %351, align 1
  br label %422

390:                                              ; preds = %386
  %391 = trunc i64 %387 to i16
  store i16 %391, ptr %351, align 1
  br label %422

392:                                              ; preds = %386
  %393 = trunc i64 %387 to i32
  store i32 %393, ptr %351, align 1
  br label %422

394:                                              ; preds = %386
  store i64 %387, ptr %351, align 1
  br label %422

395:                                              ; preds = %372
  %396 = fadd double %341, %373
  store double %396, ptr %351, align 1
  br label %422

397:                                              ; preds = %372
  %398 = getelementptr inbounds nuw i8, ptr %351, i64 8
  %399 = load double, ptr %398, align 1, !noalias !172
  %400 = insertelement <2 x double> poison, double %341, i64 0
  %401 = insertelement <2 x double> %400, double %340, i64 1
  %402 = insertelement <2 x double> poison, double %373, i64 0
  %403 = insertelement <2 x double> %402, double %399, i64 1
  %404 = fadd <2 x double> %401, %403
  store <2 x double> %404, ptr %351, align 1
  br label %422

405:                                              ; preds = %344, %339
  %406 = getelementptr inbounds i64, ptr %68, i64 %309
  store i64 %311, ptr %406, align 8, !tbaa !31
  %407 = mul i64 %309, %11
  %408 = getelementptr inbounds i8, ptr %79, i64 %407
  br i1 %100, label %409, label %417

409:                                              ; preds = %405
  switch i8 %104, label %416 [
    i8 1, label %410
    i8 2, label %412
    i8 4, label %414
  ]

410:                                              ; preds = %409
  %411 = trunc i64 %342 to i8
  store i8 %411, ptr %408, align 1
  br label %420

412:                                              ; preds = %409
  %413 = trunc i64 %342 to i16
  store i16 %413, ptr %408, align 1
  br label %420

414:                                              ; preds = %409
  %415 = trunc i64 %342 to i32
  store i32 %415, ptr %408, align 1
  br label %420

416:                                              ; preds = %409
  store i64 %342, ptr %408, align 1
  br label %420

417:                                              ; preds = %405
  store double %341, ptr %408, align 1
  br i1 %99, label %418, label %420

418:                                              ; preds = %417
  %419 = getelementptr inbounds nuw i8, ptr %408, i64 8
  store double %340, ptr %419, align 1
  br label %420

420:                                              ; preds = %410, %412, %414, %416, %417, %418
  %421 = add i64 %309, 1
  br label %422

422:                                              ; preds = %397, %394, %392, %390, %388, %395, %420
  %423 = phi i64 [ %421, %420 ], [ %309, %395 ], [ %309, %388 ], [ %309, %390 ], [ %309, %392 ], [ %309, %394 ], [ %309, %397 ]
  %424 = add nsw i64 %308, 1
  %425 = icmp eq i64 %424, %216
  br i1 %425, label %.loopexit28, label %.preheader27, !llvm.loop !175

.preheader:                                       ; preds = %.loopexit28, %491
  %426 = phi i64 [ %493, %491 ], [ %213, %.loopexit28 ]
  %427 = phi i64 [ %492, %491 ], [ %213, %.loopexit28 ]
  %428 = mul i64 %426, %11
  %429 = getelementptr inbounds i8, ptr %79, i64 %428
  br i1 %100, label %430, label %450

430:                                              ; preds = %.preheader
  switch i8 %104, label %440 [
    i8 1, label %431
    i8 2, label %434
    i8 4, label %437
  ]

431:                                              ; preds = %430
  %432 = load i8, ptr %429, align 1, !noalias !176
  %433 = zext i8 %432 to i64
  br label %442

434:                                              ; preds = %430
  %435 = load i16, ptr %429, align 1, !noalias !176
  %436 = zext i16 %435 to i64
  br label %442

437:                                              ; preds = %430
  %438 = load i32, ptr %429, align 1, !noalias !176
  %439 = zext i32 %438 to i64
  br label %442

440:                                              ; preds = %430
  %441 = load i64, ptr %429, align 1, !noalias !176
  br label %458

442:                                              ; preds = %437, %434, %431
  %443 = phi i64 [ %439, %437 ], [ %433, %431 ], [ %436, %434 ]
  %444 = phi i64 [ 4294967295, %437 ], [ 255, %431 ], [ 65535, %434 ]
  %445 = phi i64 [ 32, %437 ], [ 56, %431 ], [ 48, %434 ]
  %446 = and i64 %444, %443
  %447 = shl i64 %443, %445
  %448 = ashr exact i64 %447, %445
  %449 = select i1 %128, i64 %448, i64 %446
  br label %458

450:                                              ; preds = %.preheader
  %451 = load double, ptr %429, align 1, !noalias !176
  br i1 %99, label %452, label %461

452:                                              ; preds = %450
  %453 = getelementptr inbounds nuw i8, ptr %429, i64 8
  %454 = load double, ptr %453, align 1, !noalias !176
  %455 = fcmp oeq double %451, 0.000000e+00
  %456 = fcmp oeq double %454, 0.000000e+00
  %457 = select i1 %455, i1 %456, i1 false
  br i1 %457, label %491, label %482

458:                                              ; preds = %442, %440
  %459 = phi i64 [ %441, %440 ], [ %449, %442 ]
  %460 = icmp eq i64 %459, 0
  br i1 %460, label %491, label %463

461:                                              ; preds = %450
  %462 = fcmp oeq double %451, 0.000000e+00
  br i1 %462, label %491, label %476

463:                                              ; preds = %458
  %464 = getelementptr inbounds i64, ptr %68, i64 %426
  %465 = load i64, ptr %464, align 8, !tbaa !31
  %466 = getelementptr inbounds i64, ptr %68, i64 %427
  store i64 %465, ptr %466, align 8, !tbaa !31
  %467 = mul i64 %427, %11
  %468 = getelementptr inbounds i8, ptr %79, i64 %467
  switch i8 %104, label %475 [
    i8 1, label %469
    i8 2, label %471
    i8 4, label %473
  ]

469:                                              ; preds = %463
  %470 = trunc i64 %459 to i8
  store i8 %470, ptr %468, align 1
  br label %489

471:                                              ; preds = %463
  %472 = trunc i64 %459 to i16
  store i16 %472, ptr %468, align 1
  br label %489

473:                                              ; preds = %463
  %474 = trunc i64 %459 to i32
  store i32 %474, ptr %468, align 1
  br label %489

475:                                              ; preds = %463
  store i64 %459, ptr %468, align 1
  br label %489

476:                                              ; preds = %461
  %477 = getelementptr inbounds i64, ptr %68, i64 %426
  %478 = load i64, ptr %477, align 8, !tbaa !31
  %479 = getelementptr inbounds i64, ptr %68, i64 %427
  store i64 %478, ptr %479, align 8, !tbaa !31
  %480 = mul i64 %427, %11
  %481 = getelementptr inbounds i8, ptr %79, i64 %480
  store double %451, ptr %481, align 1
  br label %489

482:                                              ; preds = %452
  %483 = getelementptr inbounds i64, ptr %68, i64 %426
  %484 = load i64, ptr %483, align 8, !tbaa !31
  %485 = getelementptr inbounds i64, ptr %68, i64 %427
  store i64 %484, ptr %485, align 8, !tbaa !31
  %486 = mul i64 %427, %11
  %487 = getelementptr inbounds i8, ptr %79, i64 %486
  store double %451, ptr %487, align 1
  %488 = getelementptr inbounds nuw i8, ptr %487, i64 8
  store double %454, ptr %488, align 1
  br label %489

489:                                              ; preds = %476, %469, %471, %473, %475, %482
  %490 = add i64 %427, 1
  br label %491

491:                                              ; preds = %452, %458, %461, %489
  %492 = phi i64 [ %490, %489 ], [ %427, %461 ], [ %427, %458 ], [ %427, %452 ]
  %493 = add nsw i64 %426, 1
  %494 = icmp eq i64 %493, %306
  br i1 %494, label %.loopexit26, label %.preheader, !llvm.loop !179

495:                                              ; preds = %5, %.loopexit30
  ret ptr %14
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_sparsematrix_get(ptr noundef readonly captures(none) %0, i64 noundef %1, i64 noundef %2, ptr noundef writeonly captures(none) %3) local_unnamed_addr #3 {
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %6 = load i64, ptr %5, align 8, !tbaa !116
  %7 = icmp slt i64 %1, 0
  br i1 %7, label %18, label %8

8:                                                ; preds = %4
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %10 = load i64, ptr %9, align 8, !tbaa !117
  %11 = icmp sge i64 %1, %10
  %12 = icmp slt i64 %2, 0
  %13 = or i1 %12, %11
  br i1 %13, label %18, label %14

14:                                               ; preds = %8
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %16 = load i64, ptr %15, align 8, !tbaa !118
  %17 = icmp slt i64 %2, %16
  br i1 %17, label %19, label %18

18:                                               ; preds = %14, %8, %4
  tail call void @buchar_sparse_index_error(i64 noundef %1, i64 noundef %2) #32
  unreachable

19:                                               ; preds = %14
  %20 = load ptr, ptr %0, align 8, !tbaa !34
  %21 = getelementptr inbounds nuw i64, ptr %20, i64 %1
  %22 = load i64, ptr %21, align 8, !tbaa !31
  %23 = getelementptr i8, ptr %21, i64 8
  %24 = load i64, ptr %23, align 8, !tbaa !31
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 8
  br label %26

26:                                               ; preds = %30, %19
  %27 = phi i64 [ %24, %19 ], [ %40, %30 ]
  %28 = phi i64 [ %22, %19 ], [ %41, %30 ]
  %29 = icmp slt i64 %28, %27
  br i1 %29, label %30, label %.loopexit

30:                                               ; preds = %26
  %31 = sub i64 %27, %28
  %32 = sdiv i64 %31, 2
  %33 = add i64 %32, %28
  %34 = load ptr, ptr %25, align 8, !tbaa !49
  %35 = getelementptr inbounds i64, ptr %34, i64 %33
  %36 = load i64, ptr %35, align 8, !tbaa !31
  %37 = icmp eq i64 %36, %2
  %38 = icmp slt i64 %36, %2
  %39 = add i64 %33, 1
  %40 = select i1 %38, i64 %27, i64 %33
  %41 = select i1 %38, i64 %39, i64 %28
  br i1 %37, label %42, label %26, !llvm.loop !119

42:                                               ; preds = %30
  %43 = icmp sgt i64 %33, -1
  br i1 %43, label %44, label %.loopexit

44:                                               ; preds = %42
  %45 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %46 = load ptr, ptr %45, align 8, !tbaa !50
  %47 = mul i64 %33, %6
  %48 = getelementptr inbounds i8, ptr %46, i64 %47
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %3, ptr align 1 %48, i64 %6, i1 false)
  br label %49

.loopexit:                                        ; preds = %26, %42
  tail call void @llvm.memset.p0.i64(ptr align 1 %3, i8 0, i64 %6, i1 false)
  br label %49

49:                                               ; preds = %.loopexit, %44
  ret void
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @buchar_linalg_spmv_c128(ptr noundef writeonly captures(none) %0, i64 noundef %1, ptr noalias noundef readonly captures(none) %2, ptr noalias noundef readonly captures(none) %3, ptr noundef readonly captures(none) %4, i64 noundef %5, ptr noundef readonly captures(none) %6, i64 noundef %7, i64 noundef %8, i64 noundef %9) local_unnamed_addr #26 {
  %11 = icmp sgt i64 %9, 0
  br i1 %11, label %12, label %.loopexit4

12:                                               ; preds = %10
  %13 = load i64, ptr %2, align 8, !tbaa !31
  br label %14

.loopexit4:                                       ; preds = %.loopexit, %10
  ret void

14:                                               ; preds = %12, %.loopexit
  %15 = phi i64 [ %19, %.loopexit ], [ %13, %12 ]
  %16 = phi i64 [ %17, %.loopexit ], [ 0, %12 ]
  %17 = add nuw nsw i64 %16, 1
  %18 = getelementptr inbounds nuw i64, ptr %2, i64 %17
  %19 = load i64, ptr %18, align 8, !tbaa !31
  %20 = icmp slt i64 %15, %19
  br i1 %20, label %.preheader, label %.loopexit

.loopexit:                                        ; preds = %56, %14
  %21 = phi <2 x double> [ zeroinitializer, %14 ], [ %69, %56 ]
  %22 = mul i64 %16, %1
  %23 = getelementptr inbounds { double, double }, ptr %0, i64 %22
  store <2 x double> %21, ptr %23, align 8, !tbaa !97
  %24 = icmp eq i64 %17, %9
  br i1 %24, label %.loopexit4, label %14, !llvm.loop !100

.preheader:                                       ; preds = %14, %56
  %25 = phi i64 [ %70, %56 ], [ %15, %14 ]
  %26 = phi <2 x double> [ %69, %56 ], [ zeroinitializer, %14 ]
  switch i64 %5, label %34 [
    i64 2, label %27
    i64 1, label %30
  ]

27:                                               ; preds = %.preheader
  %28 = getelementptr inbounds { double, double }, ptr %4, i64 %25
  %29 = load <2 x double>, ptr %28, align 8, !tbaa !97
  br label %39

30:                                               ; preds = %.preheader
  %31 = getelementptr inbounds double, ptr %4, i64 %25
  %32 = load double, ptr %31, align 8, !tbaa !97, !noalias !180
  %33 = insertelement <2 x double> <double poison, double 0.000000e+00>, double %32, i64 0
  br label %39

34:                                               ; preds = %.preheader
  %35 = getelementptr inbounds i64, ptr %4, i64 %25
  %36 = load i64, ptr %35, align 8, !tbaa !31, !noalias !180
  %37 = sitofp i64 %36 to double
  %38 = insertelement <2 x double> <double poison, double 0.000000e+00>, double %37, i64 0
  br label %39

39:                                               ; preds = %27, %30, %34
  %40 = phi <2 x double> [ %38, %34 ], [ %29, %27 ], [ %33, %30 ]
  %41 = getelementptr inbounds i64, ptr %3, i64 %25
  %42 = load i64, ptr %41, align 8, !tbaa !31
  %43 = mul i64 %42, %7
  switch i64 %8, label %52 [
    i64 2, label %44
    i64 1, label %49
  ]

44:                                               ; preds = %39
  %45 = getelementptr inbounds { double, double }, ptr %6, i64 %43
  %46 = load double, ptr %45, align 8, !tbaa !97
  %47 = getelementptr inbounds nuw i8, ptr %45, i64 8
  %48 = load double, ptr %47, align 8, !tbaa !97
  br label %56

49:                                               ; preds = %39
  %50 = getelementptr inbounds double, ptr %6, i64 %43
  %51 = load double, ptr %50, align 8, !tbaa !97, !noalias !183
  br label %56

52:                                               ; preds = %39
  %53 = getelementptr inbounds i64, ptr %6, i64 %43
  %54 = load i64, ptr %53, align 8, !tbaa !31, !noalias !183
  %55 = sitofp i64 %54 to double
  br label %56

56:                                               ; preds = %44, %49, %52
  %57 = phi double [ %55, %52 ], [ %46, %44 ], [ %51, %49 ]
  %58 = phi double [ 0.000000e+00, %52 ], [ %48, %44 ], [ 0.000000e+00, %49 ]
  %59 = insertelement <2 x double> poison, double %57, i64 0
  %60 = shufflevector <2 x double> %59, <2 x double> poison, <2 x i32> zeroinitializer
  %61 = fmul <2 x double> %40, %60
  %62 = insertelement <2 x double> poison, double %58, i64 0
  %63 = shufflevector <2 x double> %40, <2 x double> poison, <2 x i32> <i32 1, i32 0>
  %64 = shufflevector <2 x double> %62, <2 x double> poison, <2 x i32> zeroinitializer
  %65 = fmul <2 x double> %63, %64
  %66 = fsub <2 x double> %61, %65
  %67 = fadd <2 x double> %61, %65
  %68 = shufflevector <2 x double> %66, <2 x double> %67, <2 x i32> <i32 0, i32 3>
  %69 = fadd <2 x double> %26, %68
  %70 = add nsw i64 %25, 1
  %71 = icmp eq i64 %70, %19
  br i1 %71, label %.loopexit, label %.preheader, !llvm.loop !104
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @buchar_linalg_spmvt_c128(ptr noundef captures(none) %0, i64 noundef %1, ptr noalias noundef readonly captures(none) %2, ptr noalias noundef readonly captures(none) %3, ptr noundef readonly captures(none) %4, i64 noundef %5, ptr noundef readonly captures(none) %6, i64 noundef %7, i64 noundef %8, i64 noundef %9, i64 noundef %10) local_unnamed_addr #26 {
  %12 = icmp sgt i64 %10, 0
  br i1 %12, label %13, label %.loopexit6

13:                                               ; preds = %11
  %14 = and i64 %10, 7
  %15 = icmp samesign ult i64 %10, 8
  br i1 %15, label %20, label %16

16:                                               ; preds = %13
  %17 = and i64 %10, 9223372036854775800
  br label %32

18:                                               ; preds = %32
  %19 = icmp eq i64 %14, 0
  br i1 %19, label %.loopexit6, label %20

20:                                               ; preds = %18, %13
  %21 = phi i64 [ 0, %13 ], [ %17, %18 ]
  %22 = icmp ne i64 %14, 0
  tail call void @llvm.assume(i1 %22)
  br label %23

23:                                               ; preds = %23, %20
  %24 = phi i64 [ %28, %23 ], [ %21, %20 ]
  %25 = phi i64 [ %29, %23 ], [ 0, %20 ]
  %26 = mul i64 %24, %1
  %27 = getelementptr inbounds { double, double }, ptr %0, i64 %26
  %28 = add nuw nsw i64 %24, 1
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %27, i8 0, i64 16, i1 false)
  %29 = add nuw nsw i64 %25, 1
  %30 = icmp eq i64 %29, %14
  br i1 %30, label %.loopexit6, label %23, !llvm.loop !186

.loopexit6:                                       ; preds = %23, %18, %11
  %31 = icmp sgt i64 %9, 0
  br i1 %31, label %.preheader, label %.loopexit5

32:                                               ; preds = %32, %16
  %33 = phi i64 [ 0, %16 ], [ %57, %32 ]
  %34 = mul i64 %33, %1
  %35 = getelementptr inbounds { double, double }, ptr %0, i64 %34
  %36 = or disjoint i64 %33, 1
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %35, i8 0, i64 16, i1 false)
  %37 = mul i64 %36, %1
  %38 = getelementptr inbounds { double, double }, ptr %0, i64 %37
  %39 = or disjoint i64 %33, 2
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %38, i8 0, i64 16, i1 false)
  %40 = mul i64 %39, %1
  %41 = getelementptr inbounds { double, double }, ptr %0, i64 %40
  %42 = or disjoint i64 %33, 3
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %41, i8 0, i64 16, i1 false)
  %43 = mul i64 %42, %1
  %44 = getelementptr inbounds { double, double }, ptr %0, i64 %43
  %45 = or disjoint i64 %33, 4
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %44, i8 0, i64 16, i1 false)
  %46 = mul i64 %45, %1
  %47 = getelementptr inbounds { double, double }, ptr %0, i64 %46
  %48 = or disjoint i64 %33, 5
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %47, i8 0, i64 16, i1 false)
  %49 = mul i64 %48, %1
  %50 = getelementptr inbounds { double, double }, ptr %0, i64 %49
  %51 = or disjoint i64 %33, 6
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %50, i8 0, i64 16, i1 false)
  %52 = mul i64 %51, %1
  %53 = getelementptr inbounds { double, double }, ptr %0, i64 %52
  %54 = or disjoint i64 %33, 7
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %53, i8 0, i64 16, i1 false)
  %55 = mul i64 %54, %1
  %56 = getelementptr inbounds { double, double }, ptr %0, i64 %55
  %57 = add nuw nsw i64 %33, 8
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %56, i8 0, i64 16, i1 false)
  %58 = icmp eq i64 %57, %17
  br i1 %58, label %18, label %32, !llvm.loop !136

.loopexit:                                        ; preds = %98, %74
  %59 = icmp eq i64 %78, %9
  br i1 %59, label %.loopexit5, label %.preheader, !llvm.loop !137

.loopexit5:                                       ; preds = %.loopexit, %.loopexit6
  ret void

.preheader:                                       ; preds = %.loopexit6, %.loopexit
  %60 = phi i64 [ %78, %.loopexit ], [ 0, %.loopexit6 ]
  %61 = mul i64 %60, %7
  switch i64 %8, label %69 [
    i64 2, label %62
    i64 1, label %65
  ]

62:                                               ; preds = %.preheader
  %63 = getelementptr inbounds { double, double }, ptr %6, i64 %61
  %64 = load <2 x double>, ptr %63, align 8, !tbaa !97
  br label %74

65:                                               ; preds = %.preheader
  %66 = getelementptr inbounds double, ptr %6, i64 %61
  %67 = load double, ptr %66, align 8, !tbaa !97, !noalias !187
  %68 = insertelement <2 x double> <double poison, double 0.000000e+00>, double %67, i64 0
  br label %74

69:                                               ; preds = %.preheader
  %70 = getelementptr inbounds i64, ptr %6, i64 %61
  %71 = load i64, ptr %70, align 8, !tbaa !31, !noalias !187
  %72 = sitofp i64 %71 to double
  %73 = insertelement <2 x double> <double poison, double 0.000000e+00>, double %72, i64 0
  br label %74

74:                                               ; preds = %62, %65, %69
  %75 = phi <2 x double> [ %73, %69 ], [ %64, %62 ], [ %68, %65 ]
  %76 = getelementptr inbounds nuw i64, ptr %2, i64 %60
  %77 = load i64, ptr %76, align 8, !tbaa !31
  %78 = add nuw nsw i64 %60, 1
  %79 = getelementptr inbounds nuw i64, ptr %2, i64 %78
  %80 = load i64, ptr %79, align 8, !tbaa !31
  %81 = icmp slt i64 %77, %80
  br i1 %81, label %82, label %.loopexit

82:                                               ; preds = %74
  %83 = shufflevector <2 x double> %75, <2 x double> poison, <2 x i32> <i32 1, i32 0>
  br label %84

84:                                               ; preds = %82, %98
  %85 = phi i64 [ %116, %98 ], [ %77, %82 ]
  switch i64 %5, label %94 [
    i64 2, label %86
    i64 1, label %91
  ]

86:                                               ; preds = %84
  %87 = getelementptr inbounds { double, double }, ptr %4, i64 %85
  %88 = load double, ptr %87, align 8, !tbaa !97
  %89 = getelementptr inbounds nuw i8, ptr %87, i64 8
  %90 = load double, ptr %89, align 8, !tbaa !97
  br label %98

91:                                               ; preds = %84
  %92 = getelementptr inbounds double, ptr %4, i64 %85
  %93 = load double, ptr %92, align 8, !tbaa !97, !noalias !190
  br label %98

94:                                               ; preds = %84
  %95 = getelementptr inbounds i64, ptr %4, i64 %85
  %96 = load i64, ptr %95, align 8, !tbaa !31, !noalias !190
  %97 = sitofp i64 %96 to double
  br label %98

98:                                               ; preds = %86, %91, %94
  %99 = phi double [ %97, %94 ], [ %88, %86 ], [ %93, %91 ]
  %100 = phi double [ 0.000000e+00, %94 ], [ %90, %86 ], [ 0.000000e+00, %91 ]
  %101 = getelementptr inbounds i64, ptr %3, i64 %85
  %102 = load i64, ptr %101, align 8, !tbaa !31
  %103 = mul i64 %102, %1
  %104 = getelementptr inbounds { double, double }, ptr %0, i64 %103
  %105 = insertelement <2 x double> poison, double %99, i64 0
  %106 = shufflevector <2 x double> %105, <2 x double> poison, <2 x i32> zeroinitializer
  %107 = fmul <2 x double> %75, %106
  %108 = insertelement <2 x double> poison, double %100, i64 0
  %109 = shufflevector <2 x double> %108, <2 x double> poison, <2 x i32> zeroinitializer
  %110 = fmul <2 x double> %83, %109
  %111 = fsub <2 x double> %107, %110
  %112 = fadd <2 x double> %107, %110
  %113 = shufflevector <2 x double> %111, <2 x double> %112, <2 x i32> <i32 0, i32 3>
  %114 = load <2 x double>, ptr %104, align 8, !tbaa !97
  %115 = fadd <2 x double> %114, %113
  store <2 x double> %115, ptr %104, align 8, !tbaa !97
  %116 = add nsw i64 %85, 1
  %117 = icmp eq i64 %116, %80
  br i1 %117, label %.loopexit, label %84, !llvm.loop !141
}

; Function Attrs: nounwind memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local void @buchar_linalg_sptranspose_c128(ptr dead_on_unwind noalias writable writeonly sret({ i32, i64 }) align 8 captures(none) %0, ptr noalias noundef writeonly captures(none) initializes((0, 8)) %1, ptr noalias noundef writeonly captures(none) initializes((0, 8)) %2, ptr noalias noundef writeonly captures(none) initializes((0, 8)) %3, ptr noalias noundef writeonly captures(none) initializes((0, 8)) %4, ptr noalias noundef readonly captures(none) %5, ptr noalias noundef readonly captures(none) %6, ptr noundef readonly captures(none) %7, i64 noundef %8, i64 noundef %9, i64 noundef %10) local_unnamed_addr #27 {
  %12 = alloca %struct.bucle_rt_workspace, align 8
  tail call void @llvm.experimental.noalias.scope.decl(metadata !193)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !196)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !198)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !200)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !202)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !204)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !206)
  store ptr null, ptr %1, align 8, !tbaa !208, !alias.scope !196, !noalias !209
  store ptr null, ptr %2, align 8, !tbaa !208, !alias.scope !198, !noalias !211
  store ptr null, ptr %3, align 8, !tbaa !89, !alias.scope !200, !noalias !212
  store i64 0, ptr %4, align 8, !tbaa !31, !alias.scope !202, !noalias !213
  %13 = getelementptr inbounds i64, ptr %5, i64 %8
  %14 = load i64, ptr %13, align 8, !tbaa !31, !alias.scope !204, !noalias !214
  call void @llvm.lifetime.start.p0(ptr nonnull %12) #32, !noalias !215
  %15 = add i64 %9, 1
  %16 = icmp ult i64 %15, 2305843009213693952
  br i1 %16, label %17, label %sparse_transpose_impl.exit.thread

17:                                               ; preds = %11
  %18 = shl nuw i64 %15, 3
  %19 = tail call i64 @llvm.umax.i64(i64 %18, i64 1)
  %20 = tail call ptr @malloc(i64 noundef %19) #36
  %21 = icmp eq ptr %20, null
  br i1 %21, label %sparse_transpose_impl.exit.thread, label %22

22:                                               ; preds = %17
  %23 = getelementptr inbounds nuw i8, ptr %12, i64 8
  store ptr %20, ptr %23, align 8, !tbaa !216, !noalias !215
  %24 = icmp ult i64 %14, 2305843009213693952
  br i1 %24, label %25, label %46

25:                                               ; preds = %22
  %26 = shl nuw i64 %14, 3
  %27 = tail call i64 @llvm.umax.i64(i64 %26, i64 1)
  %28 = tail call ptr @malloc(i64 noundef %27) #36
  %29 = icmp eq ptr %28, null
  br i1 %29, label %46, label %30

30:                                               ; preds = %25
  %31 = getelementptr inbounds nuw i8, ptr %12, i64 24
  store ptr %28, ptr %31, align 8, !tbaa !216, !noalias !215
  %32 = icmp samesign ugt i64 %14, 1152921504606846975
  br i1 %32, label %46, label %33

33:                                               ; preds = %30
  %34 = shl nuw i64 %14, 4
  %35 = tail call i64 @llvm.umax.i64(i64 %34, i64 1)
  %36 = tail call ptr @malloc(i64 noundef %35) #36
  %37 = icmp eq ptr %36, null
  br i1 %37, label %46, label %38

38:                                               ; preds = %33
  %39 = getelementptr inbounds nuw i8, ptr %12, i64 40
  store ptr %36, ptr %39, align 8, !tbaa !216, !noalias !215
  %40 = icmp slt i64 %9, 0
  br i1 %40, label %46, label %41

41:                                               ; preds = %38
  %42 = shl nuw i64 %9, 3
  %43 = tail call i64 @llvm.umax.i64(i64 %42, i64 1)
  %44 = tail call ptr @malloc(i64 noundef %43) #36
  %45 = icmp eq ptr %44, null
  br i1 %45, label %46, label %54

46:                                               ; preds = %41, %38, %33, %30, %25, %22
  %47 = phi i64 [ 2, %30 ], [ 1, %25 ], [ 3, %38 ], [ 2, %33 ], [ 1, %22 ], [ 3, %41 ]
  br label %48

48:                                               ; preds = %48, %46
  %49 = phi i64 [ 0, %46 ], [ %52, %48 ]
  %50 = getelementptr inbounds nuw %struct.bucle_rt_ws_block, ptr %23, i64 %49
  %51 = load ptr, ptr %50, align 8, !tbaa !216, !noalias !218
  tail call void @free(ptr noundef %51), !noalias !218
  %52 = add nuw nsw i64 %49, 1
  %53 = icmp eq i64 %52, %47
  br i1 %53, label %sparse_transpose_impl.exit.thread, label %48, !llvm.loop !221

54:                                               ; preds = %41
  %55 = add nuw i64 %42, 8
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(1) %20, i8 0, i64 %55, i1 false), !tbaa !31, !noalias !215
  %56 = icmp eq i64 %14, 0
  br i1 %56, label %.loopexit13.i, label %57

57:                                               ; preds = %54
  %58 = and i64 %14, 7
  %59 = icmp samesign ult i64 %14, 8
  br i1 %59, label %64, label %60

60:                                               ; preds = %57
  %61 = and i64 %14, 1152921504606846968
  br label %86

62:                                               ; preds = %86
  %63 = icmp eq i64 %58, 0
  br i1 %63, label %.loopexit13.i, label %64

64:                                               ; preds = %62, %57
  %65 = phi i64 [ 0, %57 ], [ %61, %62 ]
  %66 = icmp ne i64 %58, 0
  tail call void @llvm.assume(i1 %66)
  br label %67

67:                                               ; preds = %67, %64
  %68 = phi i64 [ %76, %67 ], [ %65, %64 ]
  %69 = phi i64 [ %77, %67 ], [ 0, %64 ]
  %70 = getelementptr inbounds nuw i64, ptr %6, i64 %68
  %71 = load i64, ptr %70, align 8, !tbaa !31, !alias.scope !206, !noalias !222
  %72 = getelementptr i64, ptr %20, i64 %71
  %73 = getelementptr i8, ptr %72, i64 8
  %74 = load i64, ptr %73, align 8, !tbaa !31, !noalias !215
  %75 = add i64 %74, 1
  store i64 %75, ptr %73, align 8, !tbaa !31, !noalias !215
  %76 = add nuw nsw i64 %68, 1
  %77 = add nuw nsw i64 %69, 1
  %78 = icmp eq i64 %77, %58
  br i1 %78, label %.loopexit13.i, label %67, !llvm.loop !223

.loopexit13.i:                                    ; preds = %67, %62, %54
  %79 = icmp eq i64 %9, 0
  br i1 %79, label %184, label %80

80:                                               ; preds = %.loopexit13.i
  %81 = load i64, ptr %20, align 8, !tbaa !31, !noalias !215
  %82 = and i64 %9, 7
  %83 = icmp samesign ult i64 %9, 8
  br i1 %83, label %140, label %84

84:                                               ; preds = %80
  %85 = and i64 %9, 9223372036854775800
  br label %154

86:                                               ; preds = %86, %60
  %87 = phi i64 [ 0, %60 ], [ %136, %86 ]
  %88 = getelementptr inbounds nuw i64, ptr %6, i64 %87
  %89 = load i64, ptr %88, align 8, !tbaa !31, !alias.scope !206, !noalias !222
  %90 = getelementptr i64, ptr %20, i64 %89
  %91 = getelementptr i8, ptr %90, i64 8
  %92 = load i64, ptr %91, align 8, !tbaa !31, !noalias !215
  %93 = add i64 %92, 1
  store i64 %93, ptr %91, align 8, !tbaa !31, !noalias !215
  %94 = getelementptr inbounds nuw i8, ptr %88, i64 8
  %95 = load i64, ptr %94, align 8, !tbaa !31, !alias.scope !206, !noalias !222
  %96 = getelementptr i64, ptr %20, i64 %95
  %97 = getelementptr i8, ptr %96, i64 8
  %98 = load i64, ptr %97, align 8, !tbaa !31, !noalias !215
  %99 = add i64 %98, 1
  store i64 %99, ptr %97, align 8, !tbaa !31, !noalias !215
  %100 = getelementptr inbounds nuw i8, ptr %88, i64 16
  %101 = load i64, ptr %100, align 8, !tbaa !31, !alias.scope !206, !noalias !222
  %102 = getelementptr i64, ptr %20, i64 %101
  %103 = getelementptr i8, ptr %102, i64 8
  %104 = load i64, ptr %103, align 8, !tbaa !31, !noalias !215
  %105 = add i64 %104, 1
  store i64 %105, ptr %103, align 8, !tbaa !31, !noalias !215
  %106 = getelementptr inbounds nuw i8, ptr %88, i64 24
  %107 = load i64, ptr %106, align 8, !tbaa !31, !alias.scope !206, !noalias !222
  %108 = getelementptr i64, ptr %20, i64 %107
  %109 = getelementptr i8, ptr %108, i64 8
  %110 = load i64, ptr %109, align 8, !tbaa !31, !noalias !215
  %111 = add i64 %110, 1
  store i64 %111, ptr %109, align 8, !tbaa !31, !noalias !215
  %112 = getelementptr inbounds nuw i8, ptr %88, i64 32
  %113 = load i64, ptr %112, align 8, !tbaa !31, !alias.scope !206, !noalias !222
  %114 = getelementptr i64, ptr %20, i64 %113
  %115 = getelementptr i8, ptr %114, i64 8
  %116 = load i64, ptr %115, align 8, !tbaa !31, !noalias !215
  %117 = add i64 %116, 1
  store i64 %117, ptr %115, align 8, !tbaa !31, !noalias !215
  %118 = getelementptr inbounds nuw i8, ptr %88, i64 40
  %119 = load i64, ptr %118, align 8, !tbaa !31, !alias.scope !206, !noalias !222
  %120 = getelementptr i64, ptr %20, i64 %119
  %121 = getelementptr i8, ptr %120, i64 8
  %122 = load i64, ptr %121, align 8, !tbaa !31, !noalias !215
  %123 = add i64 %122, 1
  store i64 %123, ptr %121, align 8, !tbaa !31, !noalias !215
  %124 = getelementptr inbounds nuw i8, ptr %88, i64 48
  %125 = load i64, ptr %124, align 8, !tbaa !31, !alias.scope !206, !noalias !222
  %126 = getelementptr i64, ptr %20, i64 %125
  %127 = getelementptr i8, ptr %126, i64 8
  %128 = load i64, ptr %127, align 8, !tbaa !31, !noalias !215
  %129 = add i64 %128, 1
  store i64 %129, ptr %127, align 8, !tbaa !31, !noalias !215
  %130 = getelementptr inbounds nuw i8, ptr %88, i64 56
  %131 = load i64, ptr %130, align 8, !tbaa !31, !alias.scope !206, !noalias !222
  %132 = getelementptr i64, ptr %20, i64 %131
  %133 = getelementptr i8, ptr %132, i64 8
  %134 = load i64, ptr %133, align 8, !tbaa !31, !noalias !215
  %135 = add i64 %134, 1
  store i64 %135, ptr %133, align 8, !tbaa !31, !noalias !215
  %136 = add nuw nsw i64 %87, 8
  %137 = icmp eq i64 %136, %61
  br i1 %137, label %62, label %86, !llvm.loop !224

138:                                              ; preds = %154
  %139 = icmp eq i64 %82, 0
  br i1 %139, label %.loopexit12.i, label %140

140:                                              ; preds = %138, %80
  %141 = phi i64 [ %81, %80 ], [ %182, %138 ]
  %142 = phi i64 [ 0, %80 ], [ %85, %138 ]
  %143 = icmp ne i64 %82, 0
  tail call void @llvm.assume(i1 %143)
  br label %144

144:                                              ; preds = %144, %140
  %145 = phi i64 [ %151, %144 ], [ %141, %140 ]
  %146 = phi i64 [ %148, %144 ], [ %142, %140 ]
  %147 = phi i64 [ %152, %144 ], [ 0, %140 ]
  %148 = add nuw nsw i64 %146, 1
  %149 = getelementptr inbounds nuw i64, ptr %20, i64 %148
  %150 = load i64, ptr %149, align 8, !tbaa !31, !noalias !215
  %151 = add i64 %150, %145
  store i64 %151, ptr %149, align 8, !tbaa !31, !noalias !215
  %152 = add nuw nsw i64 %147, 1
  %153 = icmp eq i64 %152, %82
  br i1 %153, label %.loopexit12.i, label %144, !llvm.loop !225

.loopexit12.i:                                    ; preds = %144, %138
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(1) %44, ptr noundef nonnull align 8 dereferenceable(1) %20, i64 %42, i1 false), !tbaa !31, !noalias !215
  br label %184

154:                                              ; preds = %154, %84
  %155 = phi i64 [ %81, %84 ], [ %182, %154 ]
  %156 = phi i64 [ 0, %84 ], [ %179, %154 ]
  %157 = getelementptr inbounds nuw i64, ptr %20, i64 %156
  %158 = getelementptr inbounds nuw i8, ptr %157, i64 8
  %159 = load i64, ptr %158, align 8, !tbaa !31, !noalias !215
  %160 = add i64 %159, %155
  store i64 %160, ptr %158, align 8, !tbaa !31, !noalias !215
  %161 = getelementptr inbounds nuw i8, ptr %157, i64 16
  %162 = load i64, ptr %161, align 8, !tbaa !31, !noalias !215
  %163 = add i64 %162, %160
  store i64 %163, ptr %161, align 8, !tbaa !31, !noalias !215
  %164 = getelementptr inbounds nuw i8, ptr %157, i64 24
  %165 = load i64, ptr %164, align 8, !tbaa !31, !noalias !215
  %166 = add i64 %165, %163
  store i64 %166, ptr %164, align 8, !tbaa !31, !noalias !215
  %167 = getelementptr inbounds nuw i8, ptr %157, i64 32
  %168 = load i64, ptr %167, align 8, !tbaa !31, !noalias !215
  %169 = add i64 %168, %166
  store i64 %169, ptr %167, align 8, !tbaa !31, !noalias !215
  %170 = getelementptr inbounds nuw i8, ptr %157, i64 40
  %171 = load i64, ptr %170, align 8, !tbaa !31, !noalias !215
  %172 = add i64 %171, %169
  store i64 %172, ptr %170, align 8, !tbaa !31, !noalias !215
  %173 = getelementptr inbounds nuw i8, ptr %157, i64 48
  %174 = load i64, ptr %173, align 8, !tbaa !31, !noalias !215
  %175 = add i64 %174, %172
  store i64 %175, ptr %173, align 8, !tbaa !31, !noalias !215
  %176 = getelementptr inbounds nuw i8, ptr %157, i64 56
  %177 = load i64, ptr %176, align 8, !tbaa !31, !noalias !215
  %178 = add i64 %177, %175
  store i64 %178, ptr %176, align 8, !tbaa !31, !noalias !215
  %179 = add nuw nsw i64 %156, 8
  %180 = getelementptr inbounds nuw i64, ptr %20, i64 %179
  %181 = load i64, ptr %180, align 8, !tbaa !31, !noalias !215
  %182 = add i64 %181, %178
  store i64 %182, ptr %180, align 8, !tbaa !31, !noalias !215
  %183 = icmp eq i64 %179, %85
  br i1 %183, label %138, label %154, !llvm.loop !226

184:                                              ; preds = %.loopexit12.i, %.loopexit13.i
  %185 = icmp sgt i64 %8, 0
  br i1 %185, label %186, label %sparse_transpose_impl.exit

186:                                              ; preds = %184
  %187 = load i64, ptr %5, align 8, !tbaa !31, !alias.scope !204, !noalias !214
  br label %207

188:                                              ; preds = %221
  %189 = icmp eq i64 %217, 0
  br i1 %189, label %205, label %190

190:                                              ; preds = %214, %188
  %191 = phi i64 [ 0, %214 ], [ %220, %188 ]
  %192 = phi i64 [ %208, %214 ], [ %246, %188 ]
  %193 = icmp ne i64 %217, 0
  tail call void @llvm.assume(i1 %193)
  %194 = add i64 %191, %208
  %195 = shl i64 %194, 4
  %196 = getelementptr i8, ptr %7, i64 %195
  %197 = getelementptr inbounds i64, ptr %6, i64 %192
  %198 = load i64, ptr %197, align 8, !tbaa !31, !alias.scope !206, !noalias !222
  %199 = getelementptr inbounds i64, ptr %44, i64 %198
  %200 = load i64, ptr %199, align 8, !tbaa !31, !noalias !215
  %201 = add i64 %200, 1
  store i64 %201, ptr %199, align 8, !tbaa !31, !noalias !215
  %202 = getelementptr inbounds i64, ptr %28, i64 %200
  store i64 %209, ptr %202, align 8, !tbaa !31, !noalias !215
  %203 = shl i64 %200, 4
  %204 = getelementptr i8, ptr %36, i64 %203
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %204, ptr noundef nonnull readonly align 1 dereferenceable(16) %196, i64 16, i1 false), !tbaa !149, !noalias !227
  br label %205

205:                                              ; preds = %207, %190, %188
  %206 = icmp eq i64 %210, %8
  br i1 %206, label %sparse_transpose_impl.exit, label %207, !llvm.loop !228

207:                                              ; preds = %205, %186
  %208 = phi i64 [ %212, %205 ], [ %187, %186 ]
  %209 = phi i64 [ %210, %205 ], [ 0, %186 ]
  %210 = add nuw nsw i64 %209, 1
  %211 = getelementptr inbounds nuw i64, ptr %5, i64 %210
  %212 = load i64, ptr %211, align 8, !tbaa !31, !alias.scope !204, !noalias !214
  %213 = icmp slt i64 %208, %212
  br i1 %213, label %214, label %205

214:                                              ; preds = %207
  %215 = sub i64 %212, %208
  %216 = add nsw i64 %208, 1
  %217 = and i64 %215, 1
  %218 = icmp eq i64 %212, %216
  br i1 %218, label %190, label %219

219:                                              ; preds = %214
  %220 = and i64 %215, -2
  br label %221

221:                                              ; preds = %221, %219
  %222 = phi i64 [ 0, %219 ], [ %247, %221 ]
  %223 = phi i64 [ %208, %219 ], [ %246, %221 ]
  %224 = add i64 %222, %208
  %225 = shl i64 %224, 4
  %226 = getelementptr i8, ptr %7, i64 %225
  %227 = getelementptr inbounds i64, ptr %6, i64 %223
  %228 = load i64, ptr %227, align 8, !tbaa !31, !alias.scope !206, !noalias !222
  %229 = getelementptr inbounds i64, ptr %44, i64 %228
  %230 = load i64, ptr %229, align 8, !tbaa !31, !noalias !215
  %231 = add i64 %230, 1
  store i64 %231, ptr %229, align 8, !tbaa !31, !noalias !215
  %232 = getelementptr inbounds i64, ptr %28, i64 %230
  store i64 %209, ptr %232, align 8, !tbaa !31, !noalias !215
  %233 = shl i64 %230, 4
  %234 = getelementptr i8, ptr %36, i64 %233
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %234, ptr noundef nonnull readonly align 1 dereferenceable(16) %226, i64 16, i1 false), !tbaa !149, !noalias !227
  %235 = add i64 %222, %216
  %236 = shl i64 %235, 4
  %237 = getelementptr i8, ptr %7, i64 %236
  %238 = getelementptr i8, ptr %227, i64 8
  %239 = load i64, ptr %238, align 8, !tbaa !31, !alias.scope !206, !noalias !222
  %240 = getelementptr inbounds i64, ptr %44, i64 %239
  %241 = load i64, ptr %240, align 8, !tbaa !31, !noalias !215
  %242 = add i64 %241, 1
  store i64 %242, ptr %240, align 8, !tbaa !31, !noalias !215
  %243 = getelementptr inbounds i64, ptr %28, i64 %241
  store i64 %209, ptr %243, align 8, !tbaa !31, !noalias !215
  %244 = shl i64 %241, 4
  %245 = getelementptr i8, ptr %36, i64 %244
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %245, ptr noundef nonnull readonly align 1 dereferenceable(16) %237, i64 16, i1 false), !tbaa !149, !noalias !227
  %246 = add nsw i64 %223, 2
  %247 = add i64 %222, 2
  %248 = icmp eq i64 %247, %220
  br i1 %248, label %188, label %221, !llvm.loop !229

sparse_transpose_impl.exit.thread:                ; preds = %48, %11, %17
  store i32 1, ptr %0, align 8, !tbaa !17, !alias.scope !193, !noalias !230
  %249 = getelementptr inbounds nuw i8, ptr %0, i64 8
  store i64 0, ptr %249, align 8, !tbaa !31, !alias.scope !193, !noalias !230
  call void @llvm.lifetime.end.p0(ptr nonnull %12) #32, !noalias !215
  br label %.loopexit

sparse_transpose_impl.exit:                       ; preds = %205, %184
  tail call void @free(ptr noundef %44), !noalias !215
  store ptr %20, ptr %1, align 8, !tbaa !208, !alias.scope !196, !noalias !209
  store ptr %28, ptr %2, align 8, !tbaa !208, !alias.scope !198, !noalias !211
  store ptr %36, ptr %3, align 8, !tbaa !89, !alias.scope !200, !noalias !212
  store i64 %14, ptr %4, align 8, !tbaa !31, !alias.scope !202, !noalias !213
  store i32 0, ptr %0, align 8, !tbaa !17, !alias.scope !193, !noalias !230
  %250 = getelementptr inbounds nuw i8, ptr %0, i64 8
  store i64 -1, ptr %250, align 8, !tbaa !31, !alias.scope !193, !noalias !230
  call void @llvm.lifetime.end.p0(ptr nonnull %12) #32, !noalias !215
  %.not = icmp eq i64 %10, 0
  %.not22 = icmp eq i64 %14, 0
  %or.cond = select i1 %.not, i1 true, i1 %.not22
  br i1 %or.cond, label %.loopexit, label %251

251:                                              ; preds = %sparse_transpose_impl.exit
  %252 = icmp samesign ult i64 %14, 5
  br i1 %252, label %.loopexit3.preheader, label %253

253:                                              ; preds = %251
  %254 = icmp samesign ult i64 %14, 17
  br i1 %254, label %307, label %255

255:                                              ; preds = %253
  %256 = and i64 %14, 15
  %257 = icmp eq i64 %256, 0
  %258 = select i1 %257, i64 16, i64 %256
  %259 = sub nuw nsw i64 %14, %258
  br label %260

260:                                              ; preds = %260, %255
  %261 = phi i64 [ 0, %255 ], [ %303, %260 ]
  %262 = getelementptr inbounds nuw { double, double }, ptr %36, i64 %261
  %263 = getelementptr inbounds nuw i8, ptr %262, i64 8
  %264 = getelementptr inbounds nuw i8, ptr %262, i64 24
  %265 = getelementptr inbounds nuw i8, ptr %262, i64 40
  %266 = getelementptr inbounds nuw i8, ptr %262, i64 56
  %267 = getelementptr inbounds nuw i8, ptr %262, i64 72
  %268 = getelementptr inbounds nuw i8, ptr %262, i64 88
  %269 = getelementptr inbounds nuw i8, ptr %262, i64 104
  %270 = getelementptr inbounds nuw i8, ptr %262, i64 120
  %271 = getelementptr inbounds nuw i8, ptr %262, i64 136
  %272 = getelementptr inbounds nuw i8, ptr %262, i64 152
  %273 = getelementptr inbounds nuw i8, ptr %262, i64 168
  %274 = getelementptr inbounds nuw i8, ptr %262, i64 184
  %275 = getelementptr inbounds nuw i8, ptr %262, i64 200
  %276 = getelementptr inbounds nuw i8, ptr %262, i64 216
  %277 = getelementptr inbounds nuw i8, ptr %262, i64 232
  %278 = getelementptr inbounds nuw i8, ptr %262, i64 248
  %279 = load <8 x double>, ptr %263, align 8, !tbaa !231
  %280 = load <8 x double>, ptr %267, align 8, !tbaa !231
  %281 = load <8 x double>, ptr %271, align 8, !tbaa !231
  %282 = load <8 x double>, ptr %275, align 8, !tbaa !231
  %283 = fneg <8 x double> %279
  %284 = extractelement <8 x double> %283, i64 0
  %285 = extractelement <8 x double> %283, i64 2
  %286 = extractelement <8 x double> %283, i64 4
  %287 = extractelement <8 x double> %283, i64 6
  %288 = fneg <8 x double> %280
  %289 = extractelement <8 x double> %288, i64 0
  %290 = extractelement <8 x double> %288, i64 2
  %291 = extractelement <8 x double> %288, i64 4
  %292 = extractelement <8 x double> %288, i64 6
  %293 = fneg <8 x double> %281
  %294 = extractelement <8 x double> %293, i64 0
  %295 = extractelement <8 x double> %293, i64 2
  %296 = extractelement <8 x double> %293, i64 4
  %297 = extractelement <8 x double> %293, i64 6
  %298 = fneg <8 x double> %282
  %299 = extractelement <8 x double> %298, i64 0
  %300 = extractelement <8 x double> %298, i64 2
  %301 = extractelement <8 x double> %298, i64 4
  %302 = extractelement <8 x double> %298, i64 6
  store double %284, ptr %263, align 8, !tbaa !231
  store double %285, ptr %264, align 8, !tbaa !231
  store double %286, ptr %265, align 8, !tbaa !231
  store double %287, ptr %266, align 8, !tbaa !231
  store double %289, ptr %267, align 8, !tbaa !231
  store double %290, ptr %268, align 8, !tbaa !231
  store double %291, ptr %269, align 8, !tbaa !231
  store double %292, ptr %270, align 8, !tbaa !231
  store double %294, ptr %271, align 8, !tbaa !231
  store double %295, ptr %272, align 8, !tbaa !231
  store double %296, ptr %273, align 8, !tbaa !231
  store double %297, ptr %274, align 8, !tbaa !231
  store double %299, ptr %275, align 8, !tbaa !231
  store double %300, ptr %276, align 8, !tbaa !231
  store double %301, ptr %277, align 8, !tbaa !231
  store double %302, ptr %278, align 8, !tbaa !231
  %303 = add nuw i64 %261, 16
  %304 = icmp eq i64 %303, %259
  br i1 %304, label %305, label %260, !llvm.loop !233

305:                                              ; preds = %260
  %306 = icmp samesign ult i64 %258, 5
  br i1 %306, label %.loopexit3.preheader, label %307, !prof !234

307:                                              ; preds = %253, %305
  %308 = phi i64 [ %259, %305 ], [ 0, %253 ]
  %309 = and i64 %14, 3
  %310 = icmp eq i64 %309, 0
  %311 = select i1 %310, i64 4, i64 %309
  %312 = sub nuw nsw i64 %14, %311
  br label %313

313:                                              ; preds = %313, %307
  %314 = phi i64 [ %308, %307 ], [ %326, %313 ]
  %315 = getelementptr inbounds nuw { double, double }, ptr %36, i64 %314
  %316 = getelementptr inbounds nuw i8, ptr %315, i64 8
  %317 = getelementptr i8, ptr %315, i64 24
  %318 = getelementptr i8, ptr %315, i64 40
  %319 = getelementptr i8, ptr %315, i64 56
  %320 = load <8 x double>, ptr %316, align 8, !tbaa !231
  %321 = fneg <8 x double> %320
  %322 = extractelement <8 x double> %321, i64 0
  %323 = extractelement <8 x double> %321, i64 2
  %324 = extractelement <8 x double> %321, i64 4
  %325 = extractelement <8 x double> %321, i64 6
  store double %322, ptr %316, align 8, !tbaa !231
  store double %323, ptr %317, align 8, !tbaa !231
  store double %324, ptr %318, align 8, !tbaa !231
  store double %325, ptr %319, align 8, !tbaa !231
  %326 = add nuw i64 %314, 4
  %327 = icmp eq i64 %326, %312
  br i1 %327, label %.loopexit3.preheader, label %313, !llvm.loop !235

.loopexit3.preheader:                             ; preds = %313, %251, %305
  %.ph = phi i64 [ 0, %251 ], [ %259, %305 ], [ %312, %313 ]
  br label %.loopexit3

.loopexit3:                                       ; preds = %.loopexit3.preheader, %.loopexit3
  %328 = phi i64 [ %333, %.loopexit3 ], [ %.ph, %.loopexit3.preheader ]
  %329 = getelementptr inbounds nuw { double, double }, ptr %36, i64 %328
  %330 = getelementptr inbounds nuw i8, ptr %329, i64 8
  %331 = load double, ptr %330, align 8, !tbaa !231
  %332 = fneg double %331
  store double %332, ptr %330, align 8, !tbaa !231
  %333 = add nuw nsw i64 %328, 1
  %334 = icmp eq i64 %333, %14
  br i1 %334, label %.loopexit, label %.loopexit3, !llvm.loop !236

.loopexit:                                        ; preds = %.loopexit3, %sparse_transpose_impl.exit.thread, %sparse_transpose_impl.exit
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: readwrite)
declare void @llvm.experimental.noalias.scope.decl(metadata) #28

; Function Attrs: nounwind memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local void @buchar_linalg_spadd_c128(ptr dead_on_unwind noalias writable writeonly sret({ i32, i64 }) align 8 captures(none) %0, ptr noalias noundef writeonly captures(none) initializes((0, 8)) %1, ptr noalias noundef writeonly captures(none) initializes((0, 8)) %2, ptr noalias noundef writeonly captures(none) initializes((0, 8)) %3, ptr noalias noundef writeonly captures(none) initializes((0, 8)) %4, ptr noalias noundef readonly captures(none) %5, ptr noalias noundef readonly captures(none) %6, ptr noundef readonly captures(none) %7, i64 noundef %8, ptr noalias noundef readonly captures(none) %9, ptr noalias noundef readonly captures(none) %10, ptr noundef readonly captures(none) %11, i64 noundef %12, double noundef %13, i64 noundef %14) local_unnamed_addr #27 {
  %16 = alloca %struct.bucle_rt_workspace, align 8
  store ptr null, ptr %1, align 8, !tbaa !208
  store ptr null, ptr %2, align 8, !tbaa !208
  store ptr null, ptr %3, align 8, !tbaa !89
  store i64 0, ptr %4, align 8, !tbaa !31
  call void @llvm.lifetime.start.p0(ptr nonnull %16) #32
  %17 = getelementptr inbounds i64, ptr %5, i64 %14
  %18 = load i64, ptr %17, align 8, !tbaa !31
  %19 = getelementptr inbounds i64, ptr %9, i64 %14
  %20 = load i64, ptr %19, align 8, !tbaa !31
  %21 = add i64 %20, %18
  %22 = add i64 %14, 1
  %23 = icmp ult i64 %22, 2305843009213693952
  br i1 %23, label %24, label %.loopexit

24:                                               ; preds = %15
  %25 = shl nuw i64 %22, 3
  %26 = tail call i64 @llvm.umax.i64(i64 %25, i64 1)
  %27 = tail call ptr @malloc(i64 noundef %26) #36
  %28 = icmp eq ptr %27, null
  br i1 %28, label %.loopexit, label %29

29:                                               ; preds = %24
  %30 = getelementptr inbounds nuw i8, ptr %16, i64 8
  store ptr %27, ptr %30, align 8, !tbaa !216
  %31 = icmp ult i64 %21, 2305843009213693952
  br i1 %31, label %32, label %53

32:                                               ; preds = %29
  %33 = shl nuw i64 %21, 3
  %34 = tail call i64 @llvm.umax.i64(i64 %33, i64 1)
  %35 = tail call ptr @malloc(i64 noundef %34) #36
  %36 = icmp eq ptr %35, null
  br i1 %36, label %53, label %37

37:                                               ; preds = %32
  %38 = getelementptr inbounds nuw i8, ptr %16, i64 24
  store ptr %35, ptr %38, align 8, !tbaa !216
  %39 = icmp samesign ugt i64 %21, 1152921504606846975
  br i1 %39, label %53, label %40

40:                                               ; preds = %37
  %41 = shl nuw i64 %21, 4
  %42 = tail call i64 @llvm.umax.i64(i64 %41, i64 1)
  %43 = tail call ptr @malloc(i64 noundef %42) #36
  %44 = icmp eq ptr %43, null
  br i1 %44, label %53, label %45

45:                                               ; preds = %40
  %46 = icmp sgt i64 %14, 0
  br i1 %46, label %47, label %.loopexit24

47:                                               ; preds = %45
  %48 = load i64, ptr %5, align 8, !tbaa !31
  %49 = load i64, ptr %9, align 8, !tbaa !31
  %50 = fmul double %13, 0.000000e+00
  %51 = insertelement <2 x double> poison, double %13, i64 0
  %52 = shufflevector <2 x double> %51, <2 x double> poison, <2 x i32> zeroinitializer
  br label %65

53:                                               ; preds = %40, %37, %32, %29
  %54 = phi i64 [ 2, %40 ], [ 1, %29 ], [ 1, %32 ], [ 2, %37 ]
  br label %55

55:                                               ; preds = %53, %55
  %56 = phi i64 [ 0, %53 ], [ %59, %55 ]
  %57 = getelementptr inbounds nuw %struct.bucle_rt_ws_block, ptr %30, i64 %56
  %58 = load ptr, ptr %57, align 8, !tbaa !216, !noalias !237
  tail call void @free(ptr noundef %58), !noalias !237
  %59 = add nuw nsw i64 %56, 1
  %60 = icmp eq i64 %59, %54
  br i1 %60, label %.loopexit, label %55, !llvm.loop !240

.loopexit19:                                      ; preds = %315, %252, %.loopexit21
  %61 = phi i64 [ %221, %.loopexit21 ], [ %253, %252 ], [ %320, %315 ]
  %62 = icmp eq i64 %71, %14
  br i1 %62, label %.loopexit24, label %65, !llvm.loop !241

.loopexit24:                                      ; preds = %.loopexit19, %45
  %63 = phi i64 [ 0, %45 ], [ %61, %.loopexit19 ]
  %64 = getelementptr inbounds i64, ptr %27, i64 %14
  store i64 %63, ptr %64, align 8, !tbaa !31
  store ptr %27, ptr %1, align 8, !tbaa !208
  store ptr %35, ptr %2, align 8, !tbaa !208
  store ptr %43, ptr %3, align 8, !tbaa !89
  store i64 %63, ptr %4, align 8, !tbaa !31
  br label %.loopexit

65:                                               ; preds = %47, %.loopexit19
  %66 = phi i64 [ %75, %.loopexit19 ], [ %49, %47 ]
  %67 = phi i64 [ %73, %.loopexit19 ], [ %48, %47 ]
  %68 = phi i64 [ %61, %.loopexit19 ], [ 0, %47 ]
  %69 = phi i64 [ %71, %.loopexit19 ], [ 0, %47 ]
  %70 = getelementptr inbounds nuw i64, ptr %27, i64 %69
  store i64 %68, ptr %70, align 8, !tbaa !31
  %71 = add nuw nsw i64 %69, 1
  %72 = getelementptr inbounds nuw i64, ptr %5, i64 %71
  %73 = load i64, ptr %72, align 8, !tbaa !31
  %74 = getelementptr inbounds nuw i64, ptr %9, i64 %71
  %75 = load i64, ptr %74, align 8, !tbaa !31
  %76 = icmp slt i64 %67, %73
  %77 = icmp slt i64 %66, %75
  %78 = select i1 %76, i1 %77, i1 false
  br i1 %78, label %.preheader22, label %.loopexit23

.loopexit23:                                      ; preds = %214, %65
  %79 = phi i64 [ %67, %65 ], [ %215, %214 ]
  %80 = phi i64 [ %66, %65 ], [ %216, %214 ]
  %81 = phi i64 [ %68, %65 ], [ %217, %214 ]
  %82 = icmp slt i64 %79, %73
  br i1 %82, label %83, label %.loopexit21

83:                                               ; preds = %.loopexit23
  %84 = shl i64 %81, 3
  %85 = getelementptr i8, ptr %35, i64 %84
  %86 = shl i64 %79, 3
  %87 = getelementptr i8, ptr %6, i64 %86
  %88 = sub i64 %73, %79
  %89 = shl i64 %88, 3
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 8 %85, ptr align 8 %87, i64 %89, i1 false), !tbaa !31
  %90 = add nsw i64 %79, 1
  %91 = and i64 %88, 1
  %92 = icmp eq i64 %91, 0
  br i1 %92, label %112, label %93

93:                                               ; preds = %83
  %94 = add i64 %81, 1
  %95 = getelementptr inbounds { double, double }, ptr %43, i64 %81
  switch i64 %8, label %104 [
    i64 2, label %99
    i64 1, label %96
  ]

96:                                               ; preds = %93
  %97 = getelementptr inbounds double, ptr %7, i64 %79
  %98 = load double, ptr %97, align 8, !tbaa !97, !noalias !242
  br label %108

99:                                               ; preds = %93
  %100 = getelementptr inbounds { double, double }, ptr %7, i64 %79
  %101 = load double, ptr %100, align 8, !tbaa !97
  %102 = getelementptr inbounds nuw i8, ptr %100, i64 8
  %103 = load double, ptr %102, align 8, !tbaa !97
  br label %108

104:                                              ; preds = %93
  %105 = getelementptr inbounds i64, ptr %7, i64 %79
  %106 = load i64, ptr %105, align 8, !tbaa !31, !noalias !242
  %107 = sitofp i64 %106 to double
  br label %108

108:                                              ; preds = %104, %99, %96
  %109 = phi double [ 0.000000e+00, %104 ], [ %103, %99 ], [ 0.000000e+00, %96 ]
  %110 = phi double [ %107, %104 ], [ %101, %99 ], [ %98, %96 ]
  store double %110, ptr %95, align 8, !tbaa !97
  %111 = getelementptr inbounds nuw i8, ptr %95, i64 8
  store double %109, ptr %111, align 8, !tbaa !97
  br label %112

112:                                              ; preds = %108, %83
  %113 = phi i64 [ poison, %83 ], [ %94, %108 ]
  %114 = phi i64 [ %81, %83 ], [ %94, %108 ]
  %115 = phi i64 [ %79, %83 ], [ %90, %108 ]
  %116 = icmp eq i64 %73, %90
  br i1 %116, label %.loopexit21, label %.preheader20

.preheader22:                                     ; preds = %65, %214
  %117 = phi i64 [ %217, %214 ], [ %68, %65 ]
  %118 = phi i64 [ %216, %214 ], [ %66, %65 ]
  %119 = phi i64 [ %215, %214 ], [ %67, %65 ]
  %120 = getelementptr inbounds i64, ptr %6, i64 %119
  %121 = load i64, ptr %120, align 8, !tbaa !31
  %122 = getelementptr inbounds i64, ptr %10, i64 %118
  %123 = load i64, ptr %122, align 8, !tbaa !31
  %124 = icmp slt i64 %121, %123
  br i1 %124, label %125, label %146

125:                                              ; preds = %.preheader22
  %126 = getelementptr inbounds i64, ptr %35, i64 %117
  store i64 %121, ptr %126, align 8, !tbaa !31
  %127 = add i64 %117, 1
  %128 = getelementptr inbounds { double, double }, ptr %43, i64 %117
  %129 = add nsw i64 %119, 1
  switch i64 %8, label %138 [
    i64 2, label %130
    i64 1, label %135
  ]

130:                                              ; preds = %125
  %131 = getelementptr inbounds { double, double }, ptr %7, i64 %119
  %132 = load double, ptr %131, align 8, !tbaa !97
  %133 = getelementptr inbounds nuw i8, ptr %131, i64 8
  %134 = load double, ptr %133, align 8, !tbaa !97
  br label %142

135:                                              ; preds = %125
  %136 = getelementptr inbounds double, ptr %7, i64 %119
  %137 = load double, ptr %136, align 8, !tbaa !97, !noalias !245
  br label %142

138:                                              ; preds = %125
  %139 = getelementptr inbounds i64, ptr %7, i64 %119
  %140 = load i64, ptr %139, align 8, !tbaa !31, !noalias !245
  %141 = sitofp i64 %140 to double
  br label %142

142:                                              ; preds = %130, %135, %138
  %143 = phi double [ %141, %138 ], [ %132, %130 ], [ %137, %135 ]
  %144 = phi double [ 0.000000e+00, %138 ], [ %134, %130 ], [ 0.000000e+00, %135 ]
  store double %143, ptr %128, align 8, !tbaa !97
  %145 = getelementptr inbounds nuw i8, ptr %128, i64 8
  store double %144, ptr %145, align 8, !tbaa !97
  br label %214

146:                                              ; preds = %.preheader22
  %147 = icmp slt i64 %123, %121
  br i1 %147, label %148, label %169

148:                                              ; preds = %146
  %149 = add nsw i64 %118, 1
  switch i64 %12, label %158 [
    i64 2, label %150
    i64 1, label %155
  ]

150:                                              ; preds = %148
  %151 = getelementptr inbounds { double, double }, ptr %11, i64 %118
  %152 = load double, ptr %151, align 8, !tbaa !97
  %153 = getelementptr inbounds nuw i8, ptr %151, i64 8
  %154 = load double, ptr %153, align 8, !tbaa !97
  %.pre50 = fmul double %13, %154
  br label %162

155:                                              ; preds = %148
  %156 = getelementptr inbounds double, ptr %11, i64 %118
  %157 = load double, ptr %156, align 8, !tbaa !97, !noalias !248
  br label %162

158:                                              ; preds = %148
  %159 = getelementptr inbounds i64, ptr %11, i64 %118
  %160 = load i64, ptr %159, align 8, !tbaa !31, !noalias !248
  %161 = sitofp i64 %160 to double
  br label %162

162:                                              ; preds = %150, %155, %158
  %.pre-phi51 = phi double [ %.pre50, %150 ], [ %50, %155 ], [ %50, %158 ]
  %163 = phi double [ %152, %150 ], [ %157, %155 ], [ %161, %158 ]
  %164 = fmul double %13, %163
  %165 = getelementptr inbounds i64, ptr %35, i64 %117
  store i64 %123, ptr %165, align 8, !tbaa !31
  %166 = add i64 %117, 1
  %167 = getelementptr inbounds { double, double }, ptr %43, i64 %117
  store double %164, ptr %167, align 8, !tbaa !97
  %168 = getelementptr inbounds nuw i8, ptr %167, i64 8
  store double %.pre-phi51, ptr %168, align 8, !tbaa !97
  br label %214

169:                                              ; preds = %146
  switch i64 %12, label %178 [
    i64 2, label %170
    i64 1, label %175
  ]

170:                                              ; preds = %169
  %171 = getelementptr inbounds { double, double }, ptr %11, i64 %118
  %172 = load double, ptr %171, align 8, !tbaa !97
  %173 = getelementptr inbounds nuw i8, ptr %171, i64 8
  %174 = load double, ptr %173, align 8, !tbaa !97
  %.pre52 = fmul double %13, %174
  br label %182

175:                                              ; preds = %169
  %176 = getelementptr inbounds double, ptr %11, i64 %118
  %177 = load double, ptr %176, align 8, !tbaa !97, !noalias !251
  br label %182

178:                                              ; preds = %169
  %179 = getelementptr inbounds i64, ptr %11, i64 %118
  %180 = load i64, ptr %179, align 8, !tbaa !31, !noalias !251
  %181 = sitofp i64 %180 to double
  br label %182

182:                                              ; preds = %170, %175, %178
  %.pre-phi53 = phi double [ %.pre52, %170 ], [ %50, %175 ], [ %50, %178 ]
  %183 = phi double [ %172, %170 ], [ %177, %175 ], [ %181, %178 ]
  %184 = fmul double %13, %183
  switch i64 %8, label %193 [
    i64 2, label %185
    i64 1, label %190
  ]

185:                                              ; preds = %182
  %186 = getelementptr inbounds { double, double }, ptr %7, i64 %119
  %187 = load double, ptr %186, align 8, !tbaa !97
  %188 = getelementptr inbounds nuw i8, ptr %186, i64 8
  %189 = load double, ptr %188, align 8, !tbaa !97
  br label %197

190:                                              ; preds = %182
  %191 = getelementptr inbounds double, ptr %7, i64 %119
  %192 = load double, ptr %191, align 8, !tbaa !97, !noalias !254
  br label %197

193:                                              ; preds = %182
  %194 = getelementptr inbounds i64, ptr %7, i64 %119
  %195 = load i64, ptr %194, align 8, !tbaa !31, !noalias !254
  %196 = sitofp i64 %195 to double
  br label %197

197:                                              ; preds = %185, %190, %193
  %198 = phi double [ 0.000000e+00, %193 ], [ %189, %185 ], [ 0.000000e+00, %190 ]
  %199 = phi double [ %196, %193 ], [ %187, %185 ], [ %192, %190 ]
  %200 = fadd double %184, %199
  %201 = fadd double %.pre-phi53, %198
  %202 = fcmp une double %200, 0.000000e+00
  %203 = fcmp une double %201, 0.000000e+00
  %204 = select i1 %202, i1 true, i1 %203
  br i1 %204, label %205, label %210

205:                                              ; preds = %197
  %206 = getelementptr inbounds i64, ptr %35, i64 %117
  store i64 %121, ptr %206, align 8, !tbaa !31
  %207 = add i64 %117, 1
  %208 = getelementptr inbounds { double, double }, ptr %43, i64 %117
  store double %200, ptr %208, align 8, !tbaa !97
  %209 = getelementptr inbounds nuw i8, ptr %208, i64 8
  store double %201, ptr %209, align 8, !tbaa !97
  br label %210

210:                                              ; preds = %197, %205
  %211 = phi i64 [ %207, %205 ], [ %117, %197 ]
  %212 = add nsw i64 %119, 1
  %213 = add nsw i64 %118, 1
  br label %214

214:                                              ; preds = %162, %210, %142
  %215 = phi i64 [ %129, %142 ], [ %119, %162 ], [ %212, %210 ]
  %216 = phi i64 [ %118, %142 ], [ %149, %162 ], [ %213, %210 ]
  %217 = phi i64 [ %127, %142 ], [ %166, %162 ], [ %211, %210 ]
  %218 = icmp slt i64 %215, %73
  %219 = icmp slt i64 %216, %75
  %220 = select i1 %218, i1 %219, i1 false
  br i1 %220, label %.preheader22, label %.loopexit23, !llvm.loop !257

.loopexit21:                                      ; preds = %280, %112, %.loopexit23
  %221 = phi i64 [ %81, %.loopexit23 ], [ %113, %112 ], [ %283, %280 ]
  %222 = icmp slt i64 %80, %75
  br i1 %222, label %223, label %.loopexit19

223:                                              ; preds = %.loopexit21
  %224 = shl i64 %221, 3
  %225 = getelementptr i8, ptr %35, i64 %224
  %226 = shl i64 %80, 3
  %227 = getelementptr i8, ptr %10, i64 %226
  %228 = sub i64 %75, %80
  %229 = shl i64 %228, 3
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 8 %225, ptr align 8 %227, i64 %229, i1 false), !tbaa !31
  %230 = add nsw i64 %80, 1
  %231 = and i64 %228, 1
  %232 = icmp eq i64 %231, 0
  br i1 %232, label %252, label %233

233:                                              ; preds = %223
  switch i64 %12, label %242 [
    i64 2, label %237
    i64 1, label %234
  ]

234:                                              ; preds = %233
  %235 = getelementptr inbounds double, ptr %11, i64 %80
  %236 = load double, ptr %235, align 8, !tbaa !97, !noalias !258
  br label %246

237:                                              ; preds = %233
  %238 = getelementptr inbounds { double, double }, ptr %11, i64 %80
  %239 = load double, ptr %238, align 8, !tbaa !97
  %240 = getelementptr inbounds nuw i8, ptr %238, i64 8
  %241 = load double, ptr %240, align 8, !tbaa !97
  %.pre48 = fmul double %13, %241
  br label %246

242:                                              ; preds = %233
  %243 = getelementptr inbounds i64, ptr %11, i64 %80
  %244 = load i64, ptr %243, align 8, !tbaa !31, !noalias !258
  %245 = sitofp i64 %244 to double
  br label %246

246:                                              ; preds = %242, %237, %234
  %.pre-phi49 = phi double [ %50, %242 ], [ %.pre48, %237 ], [ %50, %234 ]
  %247 = phi double [ %245, %242 ], [ %239, %237 ], [ %236, %234 ]
  %248 = fmul double %13, %247
  %249 = add i64 %221, 1
  %250 = getelementptr inbounds { double, double }, ptr %43, i64 %221
  store double %248, ptr %250, align 8, !tbaa !97
  %251 = getelementptr inbounds nuw i8, ptr %250, i64 8
  store double %.pre-phi49, ptr %251, align 8, !tbaa !97
  br label %252

252:                                              ; preds = %246, %223
  %253 = phi i64 [ poison, %223 ], [ %249, %246 ]
  %254 = phi i64 [ %221, %223 ], [ %249, %246 ]
  %255 = phi i64 [ %80, %223 ], [ %230, %246 ]
  %256 = icmp eq i64 %75, %230
  br i1 %256, label %.loopexit19, label %.preheader

.preheader20:                                     ; preds = %112, %280
  %257 = phi i64 [ %283, %280 ], [ %114, %112 ]
  %258 = phi i64 [ %285, %280 ], [ %115, %112 ]
  %259 = getelementptr { double, double }, ptr %43, i64 %257
  %260 = add nsw i64 %258, 1
  switch i64 %8, label %272 [
    i64 2, label %.thread
    i64 1, label %.thread30
  ]

.thread:                                          ; preds = %.preheader20
  %261 = getelementptr inbounds { double, double }, ptr %7, i64 %258
  %262 = load <2 x double>, ptr %261, align 8, !tbaa !97
  store <2 x double> %262, ptr %259, align 8, !tbaa !97
  %263 = getelementptr inbounds { double, double }, ptr %7, i64 %260
  %264 = load double, ptr %263, align 8, !tbaa !97
  %265 = getelementptr inbounds nuw i8, ptr %263, i64 8
  %266 = load double, ptr %265, align 8, !tbaa !97
  br label %280

.thread30:                                        ; preds = %.preheader20
  %267 = getelementptr inbounds double, ptr %7, i64 %258
  %268 = load double, ptr %267, align 8, !tbaa !97, !noalias !242
  %269 = insertelement <2 x double> <double poison, double 0.000000e+00>, double %268, i64 0
  store <2 x double> %269, ptr %259, align 8, !tbaa !97
  %270 = getelementptr inbounds double, ptr %7, i64 %260
  %271 = load double, ptr %270, align 8, !tbaa !97, !noalias !242
  br label %280

272:                                              ; preds = %.preheader20
  %273 = getelementptr inbounds i64, ptr %7, i64 %258
  %274 = load i64, ptr %273, align 8, !tbaa !31, !noalias !242
  %275 = sitofp i64 %274 to double
  store double %275, ptr %259, align 8, !tbaa !97
  %276 = getelementptr inbounds nuw i8, ptr %259, i64 8
  store double 0.000000e+00, ptr %276, align 8, !tbaa !97
  %277 = getelementptr inbounds i64, ptr %7, i64 %260
  %278 = load i64, ptr %277, align 8, !tbaa !31, !noalias !242
  %279 = sitofp i64 %278 to double
  br label %280

280:                                              ; preds = %272, %.thread, %.thread30
  %281 = phi double [ 0.000000e+00, %272 ], [ %266, %.thread ], [ 0.000000e+00, %.thread30 ]
  %282 = phi double [ %279, %272 ], [ %264, %.thread ], [ %271, %.thread30 ]
  %283 = add i64 %257, 2
  %284 = getelementptr i8, ptr %259, i64 16
  %285 = add nsw i64 %258, 2
  store double %282, ptr %284, align 8, !tbaa !97
  %286 = getelementptr i8, ptr %259, i64 24
  store double %281, ptr %286, align 8, !tbaa !97
  %287 = icmp eq i64 %285, %73
  br i1 %287, label %.loopexit21, label %.preheader20, !llvm.loop !261

.preheader:                                       ; preds = %252, %315
  %288 = phi i64 [ %320, %315 ], [ %254, %252 ]
  %289 = phi i64 [ %319, %315 ], [ %255, %252 ]
  switch i64 %12, label %305 [
    i64 2, label %.thread31
    i64 1, label %.thread32
  ]

.thread31:                                        ; preds = %.preheader
  %290 = getelementptr { double, double }, ptr %11, i64 %289
  %291 = getelementptr inbounds { double, double }, ptr %43, i64 %288
  %292 = load <2 x double>, ptr %290, align 8, !tbaa !97
  %293 = fmul <2 x double> %52, %292
  store <2 x double> %293, ptr %291, align 8, !tbaa !97
  %294 = getelementptr i8, ptr %290, i64 16
  %295 = load double, ptr %294, align 8, !tbaa !97
  %296 = getelementptr i8, ptr %290, i64 24
  %297 = load double, ptr %296, align 8, !tbaa !97
  %.pre = fmul double %13, %297
  br label %315

.thread32:                                        ; preds = %.preheader
  %298 = getelementptr double, ptr %11, i64 %289
  %299 = load double, ptr %298, align 8, !tbaa !97, !noalias !258
  %300 = fmul double %13, %299
  %301 = getelementptr inbounds { double, double }, ptr %43, i64 %288
  store double %300, ptr %301, align 8, !tbaa !97
  %302 = getelementptr inbounds nuw i8, ptr %301, i64 8
  store double %50, ptr %302, align 8, !tbaa !97
  %303 = getelementptr i8, ptr %298, i64 8
  %304 = load double, ptr %303, align 8, !tbaa !97, !noalias !258
  br label %315

305:                                              ; preds = %.preheader
  %306 = getelementptr i64, ptr %11, i64 %289
  %307 = load i64, ptr %306, align 8, !tbaa !31, !noalias !258
  %308 = sitofp i64 %307 to double
  %309 = fmul double %13, %308
  %310 = getelementptr inbounds { double, double }, ptr %43, i64 %288
  store double %309, ptr %310, align 8, !tbaa !97
  %311 = getelementptr inbounds nuw i8, ptr %310, i64 8
  store double %50, ptr %311, align 8, !tbaa !97
  %312 = getelementptr i8, ptr %306, i64 8
  %313 = load i64, ptr %312, align 8, !tbaa !31, !noalias !258
  %314 = sitofp i64 %313 to double
  br label %315

315:                                              ; preds = %305, %.thread31, %.thread32
  %.pre-phi = phi double [ %50, %305 ], [ %.pre, %.thread31 ], [ %50, %.thread32 ]
  %316 = phi double [ %314, %305 ], [ %295, %.thread31 ], [ %304, %.thread32 ]
  %317 = getelementptr inbounds { double, double }, ptr %43, i64 %288
  %318 = fmul double %13, %316
  %319 = add nsw i64 %289, 2
  %320 = add i64 %288, 2
  %321 = getelementptr i8, ptr %317, i64 16
  store double %318, ptr %321, align 8, !tbaa !97
  %322 = getelementptr i8, ptr %317, i64 24
  store double %.pre-phi, ptr %322, align 8, !tbaa !97
  %323 = icmp eq i64 %319, %75
  br i1 %323, label %.loopexit19, label %.preheader, !llvm.loop !262

.loopexit:                                        ; preds = %55, %15, %24, %.loopexit24
  %324 = phi i32 [ 0, %.loopexit24 ], [ 1, %15 ], [ 1, %24 ], [ 1, %55 ]
  %325 = phi i64 [ -1, %.loopexit24 ], [ %14, %15 ], [ %14, %24 ], [ %14, %55 ]
  store i32 %324, ptr %0, align 8, !tbaa !17
  %326 = getelementptr inbounds nuw i8, ptr %0, i64 8
  store i64 %325, ptr %326, align 8, !tbaa !31
  call void @llvm.lifetime.end.p0(ptr nonnull %16) #32
  ret void
}

; Function Attrs: nounwind memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local void @buchar_linalg_spmm_c128(ptr dead_on_unwind noalias writable writeonly sret({ i32, i64 }) align 8 captures(none) %0, ptr noalias noundef writeonly captures(none) initializes((0, 8)) %1, ptr noalias noundef writeonly captures(none) initializes((0, 8)) %2, ptr noalias noundef writeonly captures(none) initializes((0, 8)) %3, ptr noalias noundef writeonly captures(none) initializes((0, 8)) %4, ptr noalias noundef readonly captures(none) %5, ptr noalias noundef readonly captures(none) %6, ptr noundef readonly captures(none) %7, i64 noundef %8, ptr noalias noundef readonly captures(none) %9, ptr noalias noundef readonly captures(none) %10, ptr noundef readonly captures(none) %11, i64 noundef %12, i64 noundef %13, i64 noundef %14) local_unnamed_addr #27 {
  %16 = alloca %struct.bucle_rt_workspace, align 8
  store ptr null, ptr %1, align 8, !tbaa !208
  store ptr null, ptr %2, align 8, !tbaa !208
  store ptr null, ptr %3, align 8, !tbaa !89
  store i64 0, ptr %4, align 8, !tbaa !31
  call void @llvm.lifetime.start.p0(ptr nonnull %16) #32
  %17 = add i64 %13, 1
  %18 = icmp ult i64 %17, 2305843009213693952
  br i1 %18, label %19, label %.loopexit

19:                                               ; preds = %15
  %20 = shl nuw i64 %17, 3
  %21 = tail call i64 @llvm.umax.i64(i64 %20, i64 1)
  %22 = tail call ptr @malloc(i64 noundef %21) #36
  %23 = icmp eq ptr %22, null
  br i1 %23, label %.loopexit, label %24

24:                                               ; preds = %19
  %25 = getelementptr inbounds nuw i8, ptr %16, i64 8
  store ptr %22, ptr %25, align 8, !tbaa !216
  %26 = icmp ult i64 %14, 2305843009213693952
  br i1 %26, label %27, label %44

27:                                               ; preds = %24
  %28 = shl nuw i64 %14, 3
  %29 = tail call i64 @llvm.umax.i64(i64 %28, i64 1)
  %30 = tail call ptr @malloc(i64 noundef %29) #36
  %31 = icmp eq ptr %30, null
  br i1 %31, label %44, label %32

32:                                               ; preds = %27
  %33 = getelementptr inbounds nuw i8, ptr %16, i64 24
  store ptr %30, ptr %33, align 8, !tbaa !216
  %34 = icmp samesign ugt i64 %14, 1152921504606846975
  br i1 %34, label %44, label %35

35:                                               ; preds = %32
  %36 = shl nuw i64 %14, 4
  %37 = tail call i64 @llvm.umax.i64(i64 %36, i64 1)
  %38 = tail call ptr @malloc(i64 noundef %37) #36
  %39 = icmp eq ptr %38, null
  br i1 %39, label %44, label %40

40:                                               ; preds = %35
  %41 = getelementptr inbounds nuw i8, ptr %16, i64 40
  store ptr %38, ptr %41, align 8, !tbaa !216
  %42 = icmp eq i64 %14, 0
  br i1 %42, label %52, label %43

43:                                               ; preds = %40
  tail call void @llvm.memset.p0.i64(ptr nonnull align 8 %30, i8 -1, i64 %28, i1 false), !tbaa !31
  br label %52

44:                                               ; preds = %35, %32, %27, %24
  %45 = phi i64 [ 2, %35 ], [ 1, %24 ], [ 1, %27 ], [ 2, %32 ]
  br label %46

46:                                               ; preds = %44, %46
  %47 = phi i64 [ 0, %44 ], [ %50, %46 ]
  %48 = getelementptr inbounds nuw %struct.bucle_rt_ws_block, ptr %25, i64 %47
  %49 = load ptr, ptr %48, align 8, !tbaa !216, !noalias !263
  tail call void @free(ptr noundef %49), !noalias !263
  %50 = add nuw nsw i64 %47, 1
  %51 = icmp eq i64 %50, %45
  br i1 %51, label %.loopexit, label %46, !llvm.loop !266

52:                                               ; preds = %43, %40
  %53 = icmp sgt i64 %13, 0
  br i1 %53, label %56, label %54

54:                                               ; preds = %52
  %55 = getelementptr inbounds i64, ptr %22, i64 %13
  store i64 0, ptr %55, align 8, !tbaa !31
  br label %63

56:                                               ; preds = %52
  %57 = load i64, ptr %5, align 8, !tbaa !31
  br label %81

.loopexit65:                                      ; preds = %.loopexit61, %81
  %58 = phi i64 [ %83, %81 ], [ %123, %.loopexit61 ]
  %59 = icmp eq i64 %86, %13
  br i1 %59, label %60, label %81, !llvm.loop !267

60:                                               ; preds = %.loopexit65
  %61 = getelementptr inbounds nuw i64, ptr %22, i64 %13
  store i64 %58, ptr %61, align 8, !tbaa !31
  %62 = icmp ult i64 %58, 2305843009213693952
  br i1 %62, label %63, label %166

63:                                               ; preds = %60, %54
  %64 = phi i64 [ 0, %54 ], [ %58, %60 ]
  %65 = shl nuw i64 %64, 3
  %66 = tail call i64 @llvm.umax.i64(i64 %65, i64 1)
  %67 = tail call ptr @malloc(i64 noundef %66) #36
  %68 = icmp eq ptr %67, null
  br i1 %68, label %166, label %69

69:                                               ; preds = %63
  %70 = getelementptr inbounds nuw i8, ptr %16, i64 56
  store ptr %67, ptr %70, align 8, !tbaa !216
  %71 = icmp samesign ugt i64 %64, 1152921504606846975
  br i1 %71, label %166, label %72

72:                                               ; preds = %69
  %73 = shl nuw i64 %64, 4
  %74 = tail call i64 @llvm.umax.i64(i64 %73, i64 1)
  %75 = tail call ptr @malloc(i64 noundef %74) #36
  %76 = icmp eq ptr %75, null
  br i1 %76, label %166, label %77

77:                                               ; preds = %72
  br i1 %42, label %174, label %78

78:                                               ; preds = %77
  %79 = tail call i64 @llvm.smax.i64(i64 %14, i64 1)
  %80 = shl nuw nsw i64 %79, 3
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(1) %30, i8 -1, i64 %80, i1 false), !tbaa !31
  br label %174

81:                                               ; preds = %56, %.loopexit65
  %82 = phi i64 [ %88, %.loopexit65 ], [ %57, %56 ]
  %83 = phi i64 [ %58, %.loopexit65 ], [ 0, %56 ]
  %84 = phi i64 [ %86, %.loopexit65 ], [ 0, %56 ]
  %85 = getelementptr inbounds nuw i64, ptr %22, i64 %84
  store i64 %83, ptr %85, align 8, !tbaa !31
  %86 = add nuw nsw i64 %84, 1
  %87 = getelementptr inbounds nuw i64, ptr %5, i64 %86
  %88 = load i64, ptr %87, align 8, !tbaa !31
  %89 = icmp slt i64 %82, %88
  br i1 %89, label %.preheader64, label %.loopexit65

.preheader64:                                     ; preds = %81, %.loopexit61
  %90 = phi i64 [ %123, %.loopexit61 ], [ %83, %81 ]
  %91 = phi i64 [ %124, %.loopexit61 ], [ %82, %81 ]
  %92 = getelementptr inbounds i64, ptr %6, i64 %91
  %93 = load i64, ptr %92, align 8, !tbaa !31
  %94 = getelementptr inbounds i64, ptr %9, i64 %93
  %95 = load i64, ptr %94, align 8, !tbaa !31
  %96 = getelementptr i8, ptr %94, i64 8
  %97 = load i64, ptr %96, align 8, !tbaa !31
  %98 = icmp slt i64 %95, %97
  br i1 %98, label %99, label %.loopexit61

99:                                               ; preds = %.preheader64
  %100 = sub i64 %97, %95
  %101 = and i64 %100, 3
  %102 = icmp eq i64 %101, 0
  br i1 %102, label %.loopexit63, label %.preheader62

.preheader62:                                     ; preds = %99, %113
  %103 = phi i64 [ %114, %113 ], [ %90, %99 ]
  %104 = phi i64 [ %115, %113 ], [ %95, %99 ]
  %105 = phi i64 [ %116, %113 ], [ 0, %99 ]
  %106 = getelementptr inbounds i64, ptr %10, i64 %104
  %107 = load i64, ptr %106, align 8, !tbaa !31
  %108 = getelementptr inbounds i64, ptr %30, i64 %107
  %109 = load i64, ptr %108, align 8, !tbaa !31
  %110 = icmp eq i64 %109, %84
  br i1 %110, label %113, label %111

111:                                              ; preds = %.preheader62
  store i64 %84, ptr %108, align 8, !tbaa !31
  %112 = add i64 %103, 1
  br label %113

113:                                              ; preds = %111, %.preheader62
  %114 = phi i64 [ %112, %111 ], [ %103, %.preheader62 ]
  %115 = add nsw i64 %104, 1
  %116 = add nuw nsw i64 %105, 1
  %117 = icmp eq i64 %116, %101
  br i1 %117, label %.loopexit63, label %.preheader62, !llvm.loop !268

.loopexit63:                                      ; preds = %113, %99
  %118 = phi i64 [ poison, %99 ], [ %114, %113 ]
  %119 = phi i64 [ %90, %99 ], [ %114, %113 ]
  %120 = phi i64 [ %95, %99 ], [ %115, %113 ]
  %121 = sub i64 %95, %97
  %122 = icmp ugt i64 %121, -4
  br i1 %122, label %.loopexit61, label %.preheader60

.loopexit61:                                      ; preds = %162, %.loopexit63, %.preheader64
  %123 = phi i64 [ %90, %.preheader64 ], [ %118, %.loopexit63 ], [ %163, %162 ]
  %124 = add nsw i64 %91, 1
  %125 = icmp eq i64 %124, %88
  br i1 %125, label %.loopexit65, label %.preheader64, !llvm.loop !269

.preheader60:                                     ; preds = %.loopexit63, %162
  %126 = phi i64 [ %163, %162 ], [ %119, %.loopexit63 ]
  %127 = phi i64 [ %164, %162 ], [ %120, %.loopexit63 ]
  %128 = getelementptr inbounds i64, ptr %10, i64 %127
  %129 = load i64, ptr %128, align 8, !tbaa !31
  %130 = getelementptr inbounds i64, ptr %30, i64 %129
  %131 = load i64, ptr %130, align 8, !tbaa !31
  %132 = icmp eq i64 %131, %84
  br i1 %132, label %135, label %133

133:                                              ; preds = %.preheader60
  store i64 %84, ptr %130, align 8, !tbaa !31
  %134 = add i64 %126, 1
  br label %135

135:                                              ; preds = %133, %.preheader60
  %136 = phi i64 [ %134, %133 ], [ %126, %.preheader60 ]
  %137 = getelementptr i8, ptr %128, i64 8
  %138 = load i64, ptr %137, align 8, !tbaa !31
  %139 = getelementptr inbounds i64, ptr %30, i64 %138
  %140 = load i64, ptr %139, align 8, !tbaa !31
  %141 = icmp eq i64 %140, %84
  br i1 %141, label %144, label %142

142:                                              ; preds = %135
  store i64 %84, ptr %139, align 8, !tbaa !31
  %143 = add i64 %136, 1
  br label %144

144:                                              ; preds = %142, %135
  %145 = phi i64 [ %143, %142 ], [ %136, %135 ]
  %146 = getelementptr i8, ptr %128, i64 16
  %147 = load i64, ptr %146, align 8, !tbaa !31
  %148 = getelementptr inbounds i64, ptr %30, i64 %147
  %149 = load i64, ptr %148, align 8, !tbaa !31
  %150 = icmp eq i64 %149, %84
  br i1 %150, label %153, label %151

151:                                              ; preds = %144
  store i64 %84, ptr %148, align 8, !tbaa !31
  %152 = add i64 %145, 1
  br label %153

153:                                              ; preds = %151, %144
  %154 = phi i64 [ %152, %151 ], [ %145, %144 ]
  %155 = getelementptr i8, ptr %128, i64 24
  %156 = load i64, ptr %155, align 8, !tbaa !31
  %157 = getelementptr inbounds i64, ptr %30, i64 %156
  %158 = load i64, ptr %157, align 8, !tbaa !31
  %159 = icmp eq i64 %158, %84
  br i1 %159, label %162, label %160

160:                                              ; preds = %153
  store i64 %84, ptr %157, align 8, !tbaa !31
  %161 = add i64 %154, 1
  br label %162

162:                                              ; preds = %160, %153
  %163 = phi i64 [ %161, %160 ], [ %154, %153 ]
  %164 = add nsw i64 %127, 4
  %165 = icmp eq i64 %164, %97
  br i1 %165, label %.loopexit61, label %.preheader60, !llvm.loop !270

166:                                              ; preds = %72, %69, %63, %60
  %167 = phi i64 [ 4, %69 ], [ 3, %63 ], [ 4, %72 ], [ 3, %60 ]
  br label %168

168:                                              ; preds = %166, %168
  %169 = phi i64 [ 0, %166 ], [ %172, %168 ]
  %170 = getelementptr inbounds nuw %struct.bucle_rt_ws_block, ptr %25, i64 %169
  %171 = load ptr, ptr %170, align 8, !tbaa !216, !noalias !271
  tail call void @free(ptr noundef %171), !noalias !271
  %172 = add nuw nsw i64 %169, 1
  %173 = icmp eq i64 %172, %167
  br i1 %173, label %.loopexit, label %168, !llvm.loop !274

174:                                              ; preds = %78, %77
  br i1 %53, label %175, label %.loopexit59

175:                                              ; preds = %174
  %176 = load i64, ptr %5, align 8, !tbaa !31
  br label %178

.loopexit52:                                      ; preds = %.preheader51, %.loopexit54, %.loopexit56
  %177 = icmp eq i64 %182, %13
  br i1 %177, label %.loopexit59, label %178, !llvm.loop !275

.loopexit59:                                      ; preds = %.loopexit52, %174
  tail call void @free(ptr noundef %30)
  tail call void @free(ptr noundef %38)
  store ptr %22, ptr %1, align 8, !tbaa !208
  store ptr %67, ptr %2, align 8, !tbaa !208
  store ptr %75, ptr %3, align 8, !tbaa !89
  store i64 %64, ptr %4, align 8, !tbaa !31
  br label %.loopexit

178:                                              ; preds = %175, %.loopexit52
  %179 = phi i64 [ %184, %.loopexit52 ], [ %176, %175 ]
  %180 = phi i64 [ %182, %.loopexit52 ], [ 0, %175 ]
  %181 = phi i64 [ %186, %.loopexit52 ], [ 0, %175 ]
  %182 = add nuw nsw i64 %180, 1
  %183 = getelementptr inbounds nuw i64, ptr %5, i64 %182
  %184 = load i64, ptr %183, align 8, !tbaa !31
  %185 = icmp slt i64 %179, %184
  br i1 %185, label %.preheader57, label %.loopexit58

.loopexit58:                                      ; preds = %.loopexit50, %178
  %186 = phi i64 [ %181, %178 ], [ %240, %.loopexit50 ]
  %187 = add i64 %181, 1
  %188 = icmp slt i64 %187, %186
  br i1 %188, label %189, label %.loopexit56

189:                                              ; preds = %.loopexit58
  %190 = add i64 %186, -2
  %191 = sub i64 %181, %186
  %192 = and i64 %191, 1
  %193 = icmp eq i64 %192, 0
  br i1 %193, label %194, label %211

194:                                              ; preds = %189
  %195 = getelementptr inbounds i64, ptr %67, i64 %187
  %196 = load i64, ptr %195, align 8, !tbaa !31
  br label %197

197:                                              ; preds = %202, %194
  %198 = phi i64 [ %204, %202 ], [ %181, %194 ]
  %199 = getelementptr inbounds i64, ptr %67, i64 %198
  %200 = load i64, ptr %199, align 8, !tbaa !31
  %201 = icmp sgt i64 %200, %196
  br i1 %201, label %202, label %206

202:                                              ; preds = %197
  %203 = getelementptr i8, ptr %199, i64 8
  store i64 %200, ptr %203, align 8, !tbaa !31
  %204 = add i64 %198, -1
  %205 = icmp slt i64 %204, %181
  br i1 %205, label %206, label %197, !llvm.loop !276

206:                                              ; preds = %197, %202
  %207 = phi i64 [ %204, %202 ], [ %198, %197 ]
  %208 = getelementptr i64, ptr %67, i64 %207
  %209 = getelementptr i8, ptr %208, i64 8
  store i64 %196, ptr %209, align 8, !tbaa !31
  %210 = add i64 %181, 2
  br label %211

211:                                              ; preds = %206, %189
  %212 = phi i64 [ %187, %189 ], [ %210, %206 ]
  %213 = phi i64 [ %181, %189 ], [ %187, %206 ]
  %214 = icmp eq i64 %190, %181
  br i1 %214, label %.loopexit56, label %.preheader55

.preheader57:                                     ; preds = %178, %.loopexit50
  %215 = phi i64 [ %241, %.loopexit50 ], [ %179, %178 ]
  %216 = phi i64 [ %240, %.loopexit50 ], [ %181, %178 ]
  %217 = getelementptr inbounds i64, ptr %6, i64 %215
  %218 = load i64, ptr %217, align 8, !tbaa !31
  switch i64 %8, label %226 [
    i64 2, label %219
    i64 1, label %222
  ]

219:                                              ; preds = %.preheader57
  %220 = getelementptr inbounds { double, double }, ptr %7, i64 %215
  %221 = load <2 x double>, ptr %220, align 8, !tbaa !97
  br label %231

222:                                              ; preds = %.preheader57
  %223 = getelementptr inbounds double, ptr %7, i64 %215
  %224 = load double, ptr %223, align 8, !tbaa !97, !noalias !277
  %225 = insertelement <2 x double> <double poison, double 0.000000e+00>, double %224, i64 0
  br label %231

226:                                              ; preds = %.preheader57
  %227 = getelementptr inbounds i64, ptr %7, i64 %215
  %228 = load i64, ptr %227, align 8, !tbaa !31, !noalias !277
  %229 = sitofp i64 %228 to double
  %230 = insertelement <2 x double> <double poison, double 0.000000e+00>, double %229, i64 0
  br label %231

231:                                              ; preds = %219, %222, %226
  %232 = phi <2 x double> [ %230, %226 ], [ %221, %219 ], [ %225, %222 ]
  %233 = getelementptr inbounds i64, ptr %9, i64 %218
  %234 = load i64, ptr %233, align 8, !tbaa !31
  %235 = getelementptr i8, ptr %233, i64 8
  %236 = load i64, ptr %235, align 8, !tbaa !31
  %237 = icmp slt i64 %234, %236
  br i1 %237, label %238, label %.loopexit50

238:                                              ; preds = %231
  %239 = shufflevector <2 x double> %232, <2 x double> poison, <2 x i32> <i32 1, i32 0>
  br label %243

.loopexit50:                                      ; preds = %283, %231
  %240 = phi i64 [ %216, %231 ], [ %284, %283 ]
  %241 = add nsw i64 %215, 1
  %242 = icmp eq i64 %241, %184
  br i1 %242, label %.loopexit58, label %.preheader57, !llvm.loop !280

243:                                              ; preds = %238, %283
  %244 = phi i64 [ %285, %283 ], [ %234, %238 ]
  %245 = phi i64 [ %284, %283 ], [ %216, %238 ]
  %246 = getelementptr inbounds i64, ptr %10, i64 %244
  %247 = load i64, ptr %246, align 8, !tbaa !31
  switch i64 %12, label %256 [
    i64 2, label %248
    i64 1, label %253
  ]

248:                                              ; preds = %243
  %249 = getelementptr inbounds { double, double }, ptr %11, i64 %244
  %250 = load double, ptr %249, align 8, !tbaa !97
  %251 = getelementptr inbounds nuw i8, ptr %249, i64 8
  %252 = load double, ptr %251, align 8, !tbaa !97
  br label %260

253:                                              ; preds = %243
  %254 = getelementptr inbounds double, ptr %11, i64 %244
  %255 = load double, ptr %254, align 8, !tbaa !97, !noalias !281
  br label %260

256:                                              ; preds = %243
  %257 = getelementptr inbounds i64, ptr %11, i64 %244
  %258 = load i64, ptr %257, align 8, !tbaa !31, !noalias !281
  %259 = sitofp i64 %258 to double
  br label %260

260:                                              ; preds = %248, %253, %256
  %261 = phi double [ %259, %256 ], [ %250, %248 ], [ %255, %253 ]
  %262 = phi double [ 0.000000e+00, %256 ], [ %252, %248 ], [ 0.000000e+00, %253 ]
  %263 = insertelement <2 x double> poison, double %261, i64 0
  %264 = shufflevector <2 x double> %263, <2 x double> poison, <2 x i32> zeroinitializer
  %265 = fmul <2 x double> %232, %264
  %266 = insertelement <2 x double> poison, double %262, i64 0
  %267 = shufflevector <2 x double> %266, <2 x double> poison, <2 x i32> zeroinitializer
  %268 = fmul <2 x double> %239, %267
  %269 = fsub <2 x double> %265, %268
  %270 = fadd <2 x double> %265, %268
  %271 = shufflevector <2 x double> %269, <2 x double> %270, <2 x i32> <i32 0, i32 3>
  %272 = getelementptr inbounds i64, ptr %30, i64 %247
  %273 = load i64, ptr %272, align 8, !tbaa !31
  %274 = icmp eq i64 %273, %180
  br i1 %274, label %279, label %275

275:                                              ; preds = %260
  store i64 %180, ptr %272, align 8, !tbaa !31
  %276 = getelementptr inbounds { double, double }, ptr %38, i64 %247
  store <2 x double> %271, ptr %276, align 8, !tbaa !97
  %277 = add i64 %245, 1
  %278 = getelementptr inbounds i64, ptr %67, i64 %245
  store i64 %247, ptr %278, align 8, !tbaa !31
  br label %283

279:                                              ; preds = %260
  %280 = getelementptr inbounds { double, double }, ptr %38, i64 %247
  %281 = load <2 x double>, ptr %280, align 8, !tbaa !97
  %282 = fadd <2 x double> %271, %281
  store <2 x double> %282, ptr %280, align 8, !tbaa !97
  br label %283

283:                                              ; preds = %279, %275
  %284 = phi i64 [ %277, %275 ], [ %245, %279 ]
  %285 = add nsw i64 %244, 1
  %286 = icmp eq i64 %285, %236
  br i1 %286, label %.loopexit50, label %243, !llvm.loop !284

.loopexit56:                                      ; preds = %.loopexit46, %211, %.loopexit58
  %287 = icmp slt i64 %181, %186
  br i1 %287, label %288, label %.loopexit52

288:                                              ; preds = %.loopexit56
  %289 = sub i64 %186, %181
  %290 = and i64 %289, 3
  %291 = icmp eq i64 %290, 0
  br i1 %291, label %.loopexit54, label %.preheader53

.preheader53:                                     ; preds = %288, %.preheader53
  %292 = phi i64 [ %298, %.preheader53 ], [ %181, %288 ]
  %293 = phi i64 [ %299, %.preheader53 ], [ 0, %288 ]
  %294 = getelementptr inbounds { double, double }, ptr %75, i64 %292
  %295 = getelementptr inbounds i64, ptr %67, i64 %292
  %296 = load i64, ptr %295, align 8, !tbaa !31
  %297 = getelementptr inbounds { double, double }, ptr %38, i64 %296
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %294, ptr noundef nonnull align 8 dereferenceable(16) %297, i64 16, i1 false), !tbaa.struct !285
  %298 = add nsw i64 %292, 1
  %299 = add nuw nsw i64 %293, 1
  %300 = icmp eq i64 %299, %290
  br i1 %300, label %.loopexit54, label %.preheader53, !llvm.loop !286

.loopexit54:                                      ; preds = %.preheader53, %288
  %301 = phi i64 [ %181, %288 ], [ %298, %.preheader53 ]
  %302 = sub i64 %181, %186
  %303 = icmp ugt i64 %302, -4
  br i1 %303, label %.loopexit52, label %.preheader51

.preheader55:                                     ; preds = %211, %.loopexit46
  %304 = phi i64 [ %335, %.loopexit46 ], [ %212, %211 ]
  %305 = phi i64 [ %320, %.loopexit46 ], [ %213, %211 ]
  %306 = getelementptr inbounds i64, ptr %67, i64 %304
  %307 = load i64, ptr %306, align 8, !tbaa !31
  %308 = icmp slt i64 %305, %181
  br i1 %308, label %.loopexit48, label %.preheader47

.preheader47:                                     ; preds = %.preheader55, %313
  %309 = phi i64 [ %315, %313 ], [ %305, %.preheader55 ]
  %310 = getelementptr inbounds i64, ptr %67, i64 %309
  %311 = load i64, ptr %310, align 8, !tbaa !31
  %312 = icmp sgt i64 %311, %307
  br i1 %312, label %313, label %.loopexit48

313:                                              ; preds = %.preheader47
  %314 = getelementptr i8, ptr %310, i64 8
  store i64 %311, ptr %314, align 8, !tbaa !31
  %315 = add i64 %309, -1
  %316 = icmp slt i64 %315, %181
  br i1 %316, label %.loopexit48, label %.preheader47, !llvm.loop !287

.loopexit48:                                      ; preds = %.preheader47, %313, %.preheader55
  %317 = phi i64 [ %305, %.preheader55 ], [ %309, %.preheader47 ], [ %315, %313 ]
  %318 = getelementptr i64, ptr %67, i64 %317
  %319 = getelementptr i8, ptr %318, i64 8
  store i64 %307, ptr %319, align 8, !tbaa !31
  %320 = add nsw i64 %304, 1
  %321 = getelementptr inbounds i64, ptr %67, i64 %320
  %322 = load i64, ptr %321, align 8, !tbaa !31
  %323 = icmp slt i64 %304, %181
  br i1 %323, label %.loopexit46, label %.preheader

.preheader:                                       ; preds = %.loopexit48, %328
  %324 = phi i64 [ %330, %328 ], [ %304, %.loopexit48 ]
  %325 = getelementptr inbounds i64, ptr %67, i64 %324
  %326 = load i64, ptr %325, align 8, !tbaa !31
  %327 = icmp sgt i64 %326, %322
  br i1 %327, label %328, label %.loopexit46

328:                                              ; preds = %.preheader
  %329 = getelementptr i8, ptr %325, i64 8
  store i64 %326, ptr %329, align 8, !tbaa !31
  %330 = add i64 %324, -1
  %331 = icmp slt i64 %330, %181
  br i1 %331, label %.loopexit46, label %.preheader, !llvm.loop !288

.loopexit46:                                      ; preds = %.preheader, %328, %.loopexit48
  %332 = phi i64 [ %304, %.loopexit48 ], [ %324, %.preheader ], [ %330, %328 ]
  %333 = getelementptr i64, ptr %67, i64 %332
  %334 = getelementptr i8, ptr %333, i64 8
  store i64 %322, ptr %334, align 8, !tbaa !31
  %335 = add nsw i64 %304, 2
  %336 = icmp eq i64 %335, %186
  br i1 %336, label %.loopexit56, label %.preheader55, !llvm.loop !289

.preheader51:                                     ; preds = %.loopexit54, %.preheader51
  %337 = phi i64 [ %357, %.preheader51 ], [ %301, %.loopexit54 ]
  %338 = getelementptr inbounds { double, double }, ptr %75, i64 %337
  %339 = getelementptr inbounds i64, ptr %67, i64 %337
  %340 = load i64, ptr %339, align 8, !tbaa !31
  %341 = getelementptr inbounds { double, double }, ptr %38, i64 %340
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %338, ptr noundef nonnull align 8 dereferenceable(16) %341, i64 16, i1 false), !tbaa.struct !285
  %342 = add nsw i64 %337, 1
  %343 = getelementptr inbounds { double, double }, ptr %75, i64 %342
  %344 = getelementptr inbounds i64, ptr %67, i64 %342
  %345 = load i64, ptr %344, align 8, !tbaa !31
  %346 = getelementptr inbounds { double, double }, ptr %38, i64 %345
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %343, ptr noundef nonnull align 8 dereferenceable(16) %346, i64 16, i1 false), !tbaa.struct !285
  %347 = add nsw i64 %337, 2
  %348 = getelementptr inbounds { double, double }, ptr %75, i64 %347
  %349 = getelementptr inbounds i64, ptr %67, i64 %347
  %350 = load i64, ptr %349, align 8, !tbaa !31
  %351 = getelementptr inbounds { double, double }, ptr %38, i64 %350
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %348, ptr noundef nonnull align 8 dereferenceable(16) %351, i64 16, i1 false), !tbaa.struct !285
  %352 = add nsw i64 %337, 3
  %353 = getelementptr inbounds { double, double }, ptr %75, i64 %352
  %354 = getelementptr inbounds i64, ptr %67, i64 %352
  %355 = load i64, ptr %354, align 8, !tbaa !31
  %356 = getelementptr inbounds { double, double }, ptr %38, i64 %355
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %353, ptr noundef nonnull align 8 dereferenceable(16) %356, i64 16, i1 false), !tbaa.struct !285
  %357 = add nsw i64 %337, 4
  %358 = icmp eq i64 %357, %186
  br i1 %358, label %.loopexit52, label %.preheader51, !llvm.loop !290

.loopexit:                                        ; preds = %168, %46, %15, %19, %.loopexit59
  %359 = phi i32 [ 1, %15 ], [ 0, %.loopexit59 ], [ 1, %46 ], [ 1, %19 ], [ 1, %168 ]
  %360 = phi i64 [ 0, %15 ], [ -1, %.loopexit59 ], [ 0, %46 ], [ 0, %19 ], [ %13, %168 ]
  store i32 %359, ptr %0, align 8, !tbaa !17
  %361 = getelementptr inbounds nuw i8, ptr %0, i64 8
  store i64 %360, ptr %361, align 8, !tbaa !31
  call void @llvm.lifetime.end.p0(ptr nonnull %16) #32
  ret void
}

; Function Attrs: nounwind memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local void @buchar_linalg_spscale_c128(ptr dead_on_unwind noalias writable writeonly sret({ i32, i64 }) align 8 captures(none) %0, ptr noalias noundef writeonly captures(none) initializes((0, 8)) %1, ptr noalias noundef writeonly captures(none) initializes((0, 8)) %2, ptr noalias noundef writeonly captures(none) initializes((0, 8)) %3, ptr noalias noundef writeonly captures(none) initializes((0, 8)) %4, ptr noalias noundef readonly captures(none) %5, ptr noalias noundef readonly captures(none) %6, ptr noundef readonly captures(none) %7, i64 noundef %8, ptr noundef readonly captures(none) %9, i64 noundef %10, i64 noundef %11) local_unnamed_addr #27 {
  %13 = alloca %struct.bucle_rt_workspace, align 8
  tail call void @llvm.experimental.noalias.scope.decl(metadata !291)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !294)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !296)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !298)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !300)
  store ptr null, ptr %1, align 8, !tbaa !208, !alias.scope !291, !noalias !302
  store ptr null, ptr %2, align 8, !tbaa !208, !alias.scope !294, !noalias !305
  store ptr null, ptr %3, align 8, !tbaa !89, !alias.scope !296, !noalias !306
  store i64 0, ptr %4, align 8, !tbaa !31, !alias.scope !298, !noalias !307
  %14 = getelementptr inbounds i64, ptr %5, i64 %11
  %15 = load i64, ptr %14, align 8, !tbaa !31, !alias.scope !300, !noalias !308
  call void @llvm.lifetime.start.p0(ptr nonnull %13) #32, !noalias !309
  %16 = add i64 %11, 1
  %17 = icmp ult i64 %16, 2305843009213693952
  br i1 %17, label %18, label %.loopexit

18:                                               ; preds = %12
  %19 = shl nuw i64 %16, 3
  %20 = tail call i64 @llvm.umax.i64(i64 %19, i64 1)
  %21 = tail call ptr @malloc(i64 noundef %20) #36, !noalias !309
  %22 = icmp eq ptr %21, null
  br i1 %22, label %.loopexit, label %23

23:                                               ; preds = %18
  %24 = getelementptr inbounds nuw i8, ptr %13, i64 8
  store ptr %21, ptr %24, align 8, !tbaa !216, !noalias !309
  %25 = icmp ult i64 %15, 2305843009213693952
  br i1 %25, label %26, label %39

26:                                               ; preds = %23
  %27 = shl nuw i64 %15, 3
  %28 = tail call i64 @llvm.umax.i64(i64 %27, i64 1)
  %29 = tail call ptr @malloc(i64 noundef %28) #36, !noalias !309
  %30 = icmp eq ptr %29, null
  br i1 %30, label %39, label %31

31:                                               ; preds = %26
  %32 = getelementptr inbounds nuw i8, ptr %13, i64 24
  store ptr %29, ptr %32, align 8, !tbaa !216, !noalias !309
  %33 = icmp samesign ugt i64 %15, 1152921504606846975
  br i1 %33, label %39, label %34

34:                                               ; preds = %31
  %35 = shl nuw i64 %15, 4
  %36 = tail call i64 @llvm.umax.i64(i64 %35, i64 1)
  %37 = tail call ptr @malloc(i64 noundef %36) #36, !noalias !309
  %38 = icmp eq ptr %37, null
  br i1 %38, label %39, label %47

39:                                               ; preds = %34, %31, %26, %23
  %40 = phi i64 [ 2, %34 ], [ 1, %23 ], [ 1, %26 ], [ 2, %31 ]
  br label %41

41:                                               ; preds = %39, %41
  %42 = phi i64 [ 0, %39 ], [ %45, %41 ]
  %43 = getelementptr inbounds nuw %struct.bucle_rt_ws_block, ptr %24, i64 %42
  %44 = load ptr, ptr %43, align 8, !tbaa !216, !noalias !310
  tail call void @free(ptr noundef %44), !noalias !310
  %45 = add nuw nsw i64 %42, 1
  %46 = icmp eq i64 %45, %40
  br i1 %46, label %.loopexit, label %41, !llvm.loop !313

47:                                               ; preds = %34
  switch i64 %10, label %54 [
    i64 2, label %48
    i64 1, label %52
  ]

48:                                               ; preds = %47
  %49 = load double, ptr %9, align 8, !tbaa !97, !noalias !309
  %50 = getelementptr inbounds nuw i8, ptr %9, i64 8
  %51 = load double, ptr %50, align 8, !tbaa !97, !noalias !309
  br label %57

52:                                               ; preds = %47
  %53 = load double, ptr %9, align 8, !tbaa !97, !noalias !314
  br label %57

54:                                               ; preds = %47
  %55 = load i64, ptr %9, align 8, !tbaa !31, !noalias !314
  %56 = sitofp i64 %55 to double
  br label %57

57:                                               ; preds = %48, %52, %54
  %58 = phi double [ %56, %54 ], [ %49, %48 ], [ %53, %52 ]
  %59 = phi double [ 0.000000e+00, %54 ], [ %51, %48 ], [ 0.000000e+00, %52 ]
  %60 = icmp slt i64 %11, 0
  br i1 %60, label %62, label %61

61:                                               ; preds = %57
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(1) %21, ptr noundef nonnull align 8 dereferenceable(1) %5, i64 %19, i1 false), !tbaa !31, !noalias !308
  br label %62

62:                                               ; preds = %61, %57
  %63 = icmp eq i64 %15, 0
  br i1 %63, label %98, label %91

64:                                               ; preds = %143
  %65 = icmp eq i64 %92, 0
  br i1 %65, label %98, label %66

66:                                               ; preds = %64, %91
  %67 = phi i64 [ 0, %91 ], [ %95, %64 ]
  switch i64 %8, label %76 [
    i64 2, label %71
    i64 1, label %68
  ]

68:                                               ; preds = %66
  %69 = getelementptr inbounds nuw double, ptr %7, i64 %67
  %70 = load double, ptr %69, align 8, !tbaa !97, !noalias !317
  br label %80

71:                                               ; preds = %66
  %72 = getelementptr inbounds nuw { double, double }, ptr %7, i64 %67
  %73 = load double, ptr %72, align 8, !tbaa !97, !noalias !309
  %74 = getelementptr inbounds nuw i8, ptr %72, i64 8
  %75 = load double, ptr %74, align 8, !tbaa !97, !noalias !309
  br label %80

76:                                               ; preds = %66
  %77 = getelementptr inbounds nuw i64, ptr %7, i64 %67
  %78 = load i64, ptr %77, align 8, !tbaa !31, !noalias !317
  %79 = sitofp i64 %78 to double
  br label %80

80:                                               ; preds = %76, %71, %68
  %81 = phi double [ %79, %76 ], [ %73, %71 ], [ %70, %68 ]
  %82 = phi double [ 0.000000e+00, %76 ], [ %75, %71 ], [ 0.000000e+00, %68 ]
  %83 = getelementptr inbounds nuw { double, double }, ptr %37, i64 %67
  %84 = fmul double %58, %81
  %85 = fmul double %59, %82
  %86 = fsub double %84, %85
  %87 = fmul double %59, %81
  %88 = fmul double %58, %82
  %89 = fadd double %87, %88
  store double %86, ptr %83, align 8, !tbaa !97, !noalias !309
  %90 = getelementptr inbounds nuw i8, ptr %83, i64 8
  store double %89, ptr %90, align 8, !tbaa !97, !noalias !309
  br label %98

91:                                               ; preds = %62
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(1) %29, ptr noundef nonnull align 8 dereferenceable(1) %6, i64 %27, i1 false), !tbaa !31, !noalias !320
  %92 = and i64 %15, 1
  %93 = icmp eq i64 %15, 1
  br i1 %93, label %66, label %94

94:                                               ; preds = %91
  %95 = and i64 %15, 1152921504606846974
  %96 = fmul double %59, 0.000000e+00
  %97 = fmul double %58, 0.000000e+00
  br label %99

98:                                               ; preds = %80, %64, %62
  store ptr %21, ptr %1, align 8, !tbaa !208, !alias.scope !291, !noalias !302
  store ptr %29, ptr %2, align 8, !tbaa !208, !alias.scope !294, !noalias !305
  store ptr %37, ptr %3, align 8, !tbaa !89, !alias.scope !296, !noalias !306
  store i64 %15, ptr %4, align 8, !tbaa !31, !alias.scope !298, !noalias !307
  br label %.loopexit

99:                                               ; preds = %143, %94
  %100 = phi i64 [ 0, %94 ], [ %152, %143 ]
  switch i64 %8, label %129 [
    i64 2, label %.thread
    i64 1, label %.thread6
  ]

.thread:                                          ; preds = %99
  %101 = getelementptr inbounds nuw { double, double }, ptr %7, i64 %100
  %102 = load double, ptr %101, align 8, !tbaa !97, !noalias !309
  %103 = getelementptr inbounds nuw i8, ptr %101, i64 8
  %104 = load double, ptr %103, align 8, !tbaa !97, !noalias !309
  %105 = getelementptr inbounds nuw { double, double }, ptr %37, i64 %100
  %106 = fmul double %58, %102
  %107 = fmul double %59, %104
  %108 = fsub double %106, %107
  %109 = fmul double %59, %102
  %110 = fmul double %58, %104
  %111 = fadd double %109, %110
  store double %108, ptr %105, align 8, !tbaa !97, !noalias !309
  %112 = getelementptr inbounds nuw i8, ptr %105, i64 8
  store double %111, ptr %112, align 8, !tbaa !97, !noalias !309
  %113 = or disjoint i64 %100, 1
  %114 = getelementptr inbounds nuw { double, double }, ptr %7, i64 %113
  %115 = load double, ptr %114, align 8, !tbaa !97, !noalias !309
  %116 = getelementptr inbounds nuw i8, ptr %114, i64 8
  %117 = load double, ptr %116, align 8, !tbaa !97, !noalias !309
  %.pre = fmul double %59, %117
  %.pre7 = fmul double %58, %117
  br label %143

.thread6:                                         ; preds = %99
  %118 = getelementptr inbounds nuw double, ptr %7, i64 %100
  %119 = load double, ptr %118, align 8, !tbaa !97, !noalias !317
  %120 = getelementptr inbounds nuw { double, double }, ptr %37, i64 %100
  %121 = fmul double %58, %119
  %122 = fsub double %121, %96
  %123 = fmul double %59, %119
  %124 = fadd double %97, %123
  store double %122, ptr %120, align 8, !tbaa !97, !noalias !309
  %125 = getelementptr inbounds nuw i8, ptr %120, i64 8
  store double %124, ptr %125, align 8, !tbaa !97, !noalias !309
  %126 = or disjoint i64 %100, 1
  %127 = getelementptr inbounds nuw double, ptr %7, i64 %126
  %128 = load double, ptr %127, align 8, !tbaa !97, !noalias !317
  br label %143

129:                                              ; preds = %99
  %130 = getelementptr inbounds nuw i64, ptr %7, i64 %100
  %131 = load i64, ptr %130, align 8, !tbaa !31, !noalias !317
  %132 = sitofp i64 %131 to double
  %133 = getelementptr inbounds nuw { double, double }, ptr %37, i64 %100
  %134 = fmul double %58, %132
  %135 = fsub double %134, %96
  %136 = fmul double %59, %132
  %137 = fadd double %97, %136
  store double %135, ptr %133, align 8, !tbaa !97, !noalias !309
  %138 = getelementptr inbounds nuw i8, ptr %133, i64 8
  store double %137, ptr %138, align 8, !tbaa !97, !noalias !309
  %139 = or disjoint i64 %100, 1
  %140 = getelementptr inbounds nuw i64, ptr %7, i64 %139
  %141 = load i64, ptr %140, align 8, !tbaa !31, !noalias !317
  %142 = sitofp i64 %141 to double
  br label %143

143:                                              ; preds = %129, %.thread, %.thread6
  %.pre-phi8 = phi double [ %97, %129 ], [ %.pre7, %.thread ], [ %97, %.thread6 ]
  %.pre-phi = phi double [ %96, %129 ], [ %.pre, %.thread ], [ %96, %.thread6 ]
  %144 = phi i64 [ %139, %129 ], [ %113, %.thread ], [ %126, %.thread6 ]
  %145 = phi double [ %142, %129 ], [ %115, %.thread ], [ %128, %.thread6 ]
  %146 = getelementptr inbounds nuw { double, double }, ptr %37, i64 %144
  %147 = fmul double %58, %145
  %148 = fsub double %147, %.pre-phi
  %149 = fmul double %59, %145
  %150 = fadd double %149, %.pre-phi8
  store double %148, ptr %146, align 8, !tbaa !97, !noalias !309
  %151 = getelementptr inbounds nuw i8, ptr %146, i64 8
  store double %150, ptr %151, align 8, !tbaa !97, !noalias !309
  %152 = add nuw i64 %100, 2
  %153 = icmp eq i64 %152, %95
  br i1 %153, label %64, label %99, !llvm.loop !321

.loopexit:                                        ; preds = %41, %12, %18, %98
  %154 = phi i32 [ 0, %98 ], [ 1, %12 ], [ 1, %18 ], [ 1, %41 ]
  %155 = phi i64 [ -1, %98 ], [ %11, %12 ], [ %11, %18 ], [ %11, %41 ]
  store i32 %154, ptr %0, align 8, !tbaa !17, !noalias !322
  %156 = getelementptr inbounds nuw i8, ptr %0, i64 8
  store i64 %155, ptr %156, align 8, !tbaa !31, !noalias !322
  call void @llvm.lifetime.end.p0(ptr nonnull %13) #32, !noalias !309
  ret void
}

; Function Attrs: nounwind memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local void @buchar_linalg_spdivide_c128(ptr dead_on_unwind noalias writable writeonly sret({ i32, i64 }) align 8 captures(none) %0, ptr noalias noundef writeonly captures(none) initializes((0, 8)) %1, ptr noalias noundef writeonly captures(none) initializes((0, 8)) %2, ptr noalias noundef writeonly captures(none) initializes((0, 8)) %3, ptr noalias noundef writeonly captures(none) initializes((0, 8)) %4, ptr noalias noundef readonly captures(none) %5, ptr noalias noundef readonly captures(none) %6, ptr noundef readonly captures(none) %7, i64 noundef %8, ptr noundef readonly captures(none) %9, i64 noundef %10, i64 noundef %11) local_unnamed_addr #27 {
  %13 = alloca %struct.bucle_rt_workspace, align 8
  tail call void @llvm.experimental.noalias.scope.decl(metadata !323)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !326)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !328)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !330)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !332)
  store ptr null, ptr %1, align 8, !tbaa !208, !alias.scope !323, !noalias !334
  store ptr null, ptr %2, align 8, !tbaa !208, !alias.scope !326, !noalias !337
  store ptr null, ptr %3, align 8, !tbaa !89, !alias.scope !328, !noalias !338
  store i64 0, ptr %4, align 8, !tbaa !31, !alias.scope !330, !noalias !339
  %14 = getelementptr inbounds i64, ptr %5, i64 %11
  %15 = load i64, ptr %14, align 8, !tbaa !31, !alias.scope !332, !noalias !340
  call void @llvm.lifetime.start.p0(ptr nonnull %13) #32, !noalias !341
  %16 = add i64 %11, 1
  %17 = icmp ult i64 %16, 2305843009213693952
  br i1 %17, label %18, label %.loopexit

18:                                               ; preds = %12
  %19 = shl nuw i64 %16, 3
  %20 = tail call i64 @llvm.umax.i64(i64 %19, i64 1)
  %21 = tail call ptr @malloc(i64 noundef %20) #36, !noalias !341
  %22 = icmp eq ptr %21, null
  br i1 %22, label %.loopexit, label %23

23:                                               ; preds = %18
  %24 = getelementptr inbounds nuw i8, ptr %13, i64 8
  store ptr %21, ptr %24, align 8, !tbaa !216, !noalias !341
  %25 = icmp ult i64 %15, 2305843009213693952
  br i1 %25, label %26, label %39

26:                                               ; preds = %23
  %27 = shl nuw i64 %15, 3
  %28 = tail call i64 @llvm.umax.i64(i64 %27, i64 1)
  %29 = tail call ptr @malloc(i64 noundef %28) #36, !noalias !341
  %30 = icmp eq ptr %29, null
  br i1 %30, label %39, label %31

31:                                               ; preds = %26
  %32 = getelementptr inbounds nuw i8, ptr %13, i64 24
  store ptr %29, ptr %32, align 8, !tbaa !216, !noalias !341
  %33 = icmp samesign ugt i64 %15, 1152921504606846975
  br i1 %33, label %39, label %34

34:                                               ; preds = %31
  %35 = shl nuw i64 %15, 4
  %36 = tail call i64 @llvm.umax.i64(i64 %35, i64 1)
  %37 = tail call ptr @malloc(i64 noundef %36) #36, !noalias !341
  %38 = icmp eq ptr %37, null
  br i1 %38, label %39, label %47

39:                                               ; preds = %34, %31, %26, %23
  %40 = phi i64 [ 2, %34 ], [ 1, %23 ], [ 1, %26 ], [ 2, %31 ]
  br label %41

41:                                               ; preds = %39, %41
  %42 = phi i64 [ 0, %39 ], [ %45, %41 ]
  %43 = getelementptr inbounds nuw %struct.bucle_rt_ws_block, ptr %24, i64 %42
  %44 = load ptr, ptr %43, align 8, !tbaa !216, !noalias !342
  tail call void @free(ptr noundef %44), !noalias !342
  %45 = add nuw nsw i64 %42, 1
  %46 = icmp eq i64 %45, %40
  br i1 %46, label %.loopexit, label %41, !llvm.loop !345

47:                                               ; preds = %34
  switch i64 %10, label %54 [
    i64 2, label %48
    i64 1, label %52
  ]

48:                                               ; preds = %47
  %49 = load double, ptr %9, align 8, !tbaa !97, !noalias !341
  %50 = getelementptr inbounds nuw i8, ptr %9, i64 8
  %51 = load double, ptr %50, align 8, !tbaa !97, !noalias !341
  br label %57

52:                                               ; preds = %47
  %53 = load double, ptr %9, align 8, !tbaa !97, !noalias !346
  br label %57

54:                                               ; preds = %47
  %55 = load i64, ptr %9, align 8, !tbaa !31, !noalias !346
  %56 = sitofp i64 %55 to double
  br label %57

57:                                               ; preds = %48, %52, %54
  %58 = phi double [ %56, %54 ], [ %49, %48 ], [ %53, %52 ]
  %59 = phi double [ 0.000000e+00, %54 ], [ %51, %48 ], [ 0.000000e+00, %52 ]
  %60 = icmp slt i64 %11, 0
  br i1 %60, label %62, label %61

61:                                               ; preds = %57
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(1) %21, ptr noundef nonnull align 8 dereferenceable(1) %5, i64 %19, i1 false), !tbaa !31, !noalias !340
  br label %62

62:                                               ; preds = %61, %57
  %63 = icmp eq i64 %15, 0
  br i1 %63, label %.loopexit6, label %64

64:                                               ; preds = %62
  %65 = tail call double @llvm.fabs.f64(double %58)
  %66 = tail call double @llvm.fabs.f64(double %59)
  %67 = fcmp ult double %65, %66
  %68 = fdiv double %59, %58
  %69 = fmul double %59, %68
  %70 = fadd double %58, %69
  %71 = fdiv double %58, %59
  %72 = fmul double %58, %71
  %73 = fadd double %59, %72
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(1) %29, ptr noundef nonnull align 8 dereferenceable(1) %6, i64 %27, i1 false), !tbaa !31, !noalias !349
  %74 = insertelement <2 x double> poison, double %73, i64 0
  %75 = shufflevector <2 x double> %74, <2 x double> poison, <2 x i32> zeroinitializer
  %76 = insertelement <2 x double> poison, double %70, i64 0
  %77 = shufflevector <2 x double> %76, <2 x double> poison, <2 x i32> zeroinitializer
  br label %78

.loopexit6:                                       ; preds = %106, %62
  store ptr %21, ptr %1, align 8, !tbaa !208, !alias.scope !323, !noalias !334
  store ptr %29, ptr %2, align 8, !tbaa !208, !alias.scope !326, !noalias !337
  store ptr %37, ptr %3, align 8, !tbaa !89, !alias.scope !328, !noalias !338
  store i64 %15, ptr %4, align 8, !tbaa !31, !alias.scope !330, !noalias !339
  br label %.loopexit

78:                                               ; preds = %64, %106
  %79 = phi i64 [ 0, %64 ], [ %110, %106 ]
  switch i64 %8, label %88 [
    i64 2, label %80
    i64 1, label %85
  ]

80:                                               ; preds = %78
  %81 = getelementptr inbounds nuw { double, double }, ptr %7, i64 %79
  %82 = getelementptr inbounds nuw i8, ptr %81, i64 8
  %83 = load double, ptr %82, align 8, !tbaa !97, !noalias !341
  %84 = load double, ptr %81, align 8, !tbaa !97, !noalias !341
  br label %92

85:                                               ; preds = %78
  %86 = getelementptr inbounds nuw double, ptr %7, i64 %79
  %87 = load double, ptr %86, align 8, !tbaa !97, !noalias !350
  br label %92

88:                                               ; preds = %78
  %89 = getelementptr inbounds nuw i64, ptr %7, i64 %79
  %90 = load i64, ptr %89, align 8, !tbaa !31, !noalias !350
  %91 = sitofp i64 %90 to double
  br label %92

92:                                               ; preds = %80, %85, %88
  %93 = phi double [ %91, %88 ], [ %84, %80 ], [ %87, %85 ]
  %94 = phi double [ 0.000000e+00, %88 ], [ %83, %80 ], [ 0.000000e+00, %85 ]
  %95 = getelementptr inbounds nuw { double, double }, ptr %37, i64 %79
  br i1 %67, label %101, label %96

96:                                               ; preds = %92
  %97 = fmul double %68, %94
  %98 = fmul double %68, %93
  %99 = fsub double %94, %98
  %100 = fadd double %93, %97
  br label %106

101:                                              ; preds = %92
  %102 = fmul double %71, %93
  %103 = fmul double %71, %94
  %104 = fsub double %103, %93
  %105 = fadd double %102, %94
  br label %106

106:                                              ; preds = %96, %101
  %.sink = phi double [ %100, %96 ], [ %105, %101 ]
  %.sink14 = phi double [ %99, %96 ], [ %104, %101 ]
  %.sink12 = phi <2 x double> [ %77, %96 ], [ %75, %101 ]
  %107 = insertelement <2 x double> poison, double %.sink, i64 0
  %108 = insertelement <2 x double> %107, double %.sink14, i64 1
  %109 = fdiv <2 x double> %108, %.sink12
  store <2 x double> %109, ptr %95, align 8, !tbaa !97, !noalias !341
  %110 = add nuw nsw i64 %79, 1
  %111 = icmp eq i64 %110, %15
  br i1 %111, label %.loopexit6, label %78, !llvm.loop !353

.loopexit:                                        ; preds = %41, %12, %18, %.loopexit6
  %112 = phi i32 [ 0, %.loopexit6 ], [ 1, %12 ], [ 1, %18 ], [ 1, %41 ]
  %113 = phi i64 [ -1, %.loopexit6 ], [ %11, %12 ], [ %11, %18 ], [ %11, %41 ]
  store i32 %112, ptr %0, align 8, !tbaa !17, !noalias !354
  %114 = getelementptr inbounds nuw i8, ptr %0, i64 8
  store i64 %113, ptr %114, align 8, !tbaa !31, !noalias !354
  call void @llvm.lifetime.end.p0(ptr nonnull %13) #32, !noalias !341
  ret void
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #6 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.12.137, ptr noundef nonnull @.str.114) #32
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.12.137, ptr noundef %0) #32
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.162)
  tail call void @exit(i32 noundef 1) #34
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #6 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.12.137, ptr noundef nonnull @.str.2.116) #32
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.12.137, ptr noundef %0) #32
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.12.137, ptr noundef nonnull @.str.3.117) #32
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.120, i64 noundef %1) #32
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.163)
  tail call void @exit(i32 noundef 1) #34
  unreachable
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define ptr @bucle_arc_retain(ptr returned captures(address_is_null, ret: address, provenance) %0) local_unnamed_addr #29 {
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
  %3 = load ptr, ptr %2, align 8, !tbaa !355
  tail call void @free(ptr noundef %3)
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local noundef nonnull ptr @buchar_string_from_literal(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #11 {
  %3 = load i32, ptr @kBucharStringTypeId, align 4, !tbaa !17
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
  store i32 %count.i4.pre.i, ptr @kBucharStringTypeId, align 4, !tbaa !17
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.125) #32
  unreachable

19:                                               ; preds = %bucle_arc_alloc.exit.i
  %20 = getelementptr i8, ptr %hdr.i.i, i64 24
  store i64 %1, ptr %20, align 8, !tbaa !358
  %21 = add i64 %1, 1
  %22 = icmp slt i64 %21, 0
  br i1 %22, label %23, label %24

23:                                               ; preds = %19
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.125, i64 noundef %21) #32
  unreachable

24:                                               ; preds = %19
  %25 = tail call i64 @llvm.umax.i64(i64 %21, i64 1)
  %26 = tail call ptr @malloc(i64 noundef %25) #36
  %27 = icmp eq ptr %26, null
  br i1 %27, label %28, label %buchar_string_alloc.exit

28:                                               ; preds = %24
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.125) #32
  unreachable

buchar_string_alloc.exit:                         ; preds = %24
  %29 = getelementptr i8, ptr %hdr.i.i, i64 32
  store ptr %26, ptr %29, align 8, !tbaa !355
  store i8 0, ptr %26, align 1, !tbaa !149
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %26, ptr align 1 %0, i64 %1, i1 false)
  %30 = getelementptr inbounds i8, ptr %26, i64 %1
  store i8 0, ptr %30, align 1, !tbaa !149
  store i64 %1, ptr %payload.i.i, align 8, !tbaa !359
  ret ptr %payload.i.i
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i64 0, 2) i64 @buchar_string_eq(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #30 {
  %3 = load i64, ptr %0, align 8, !tbaa !359
  %4 = load i64, ptr %1, align 8, !tbaa !359
  %5 = icmp eq i64 %3, %4
  br i1 %5, label %6, label %14

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %8 = load ptr, ptr %7, align 8, !tbaa !355
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %10 = load ptr, ptr %9, align 8, !tbaa !355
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
  %3 = load ptr, ptr %2, align 8, !tbaa !355
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.12.137, ptr noundef %3) #32
  ret void
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i64 0, 2) i64 @buchar_variant_eq(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #30 {
  %3 = load i64, ptr %0, align 8, !tbaa !360
  %4 = load i64, ptr %1, align 8, !tbaa !360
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
  %9 = load i64, ptr %8, align 8, !tbaa !31
  %10 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %11 = load i64, ptr %10, align 8, !tbaa !31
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
  %33 = load i64, ptr %32, align 8, !tbaa !31
  %34 = inttoptr i64 %33 to ptr
  %35 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %36 = load i64, ptr %35, align 8, !tbaa !31
  %37 = inttoptr i64 %36 to ptr
  %38 = load i64, ptr %34, align 8, !tbaa !359
  %39 = load i64, ptr %37, align 8, !tbaa !359
  %40 = icmp eq i64 %38, %39
  br i1 %40, label %41, label %buchar_string_eq.exit

41:                                               ; preds = %31
  %42 = getelementptr inbounds nuw i8, ptr %34, i64 16
  %43 = load ptr, ptr %42, align 8, !tbaa !355
  %44 = getelementptr inbounds nuw i8, ptr %37, i64 16
  %45 = load ptr, ptr %44, align 8, !tbaa !355
  %46 = tail call i32 @memcmp(ptr noundef %43, ptr noundef %45, i64 noundef %38)
  %47 = icmp eq i32 %46, 0
  br label %buchar_string_eq.exit

buchar_string_eq.exit:                            ; preds = %41, %31, %6, %19, %25, %2, %13, %7
  %.shrunk = phi i1 [ false, %6 ], [ %30, %25 ], [ %12, %7 ], [ %18, %13 ], [ false, %2 ], [ false, %19 ], [ %47, %41 ], [ false, %31 ]
  %48 = zext i1 %.shrunk to i64
  ret i64 %48
}

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #31

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #31

attributes #0 = { uwtable }
attributes #1 = { nofree nounwind uwtable }
attributes #2 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #3 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #4 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #5 = { nofree noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #6 = { cold nofree noreturn nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #7 = { nofree noreturn nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #8 = { nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #9 = { mustprogress nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write) }
attributes #10 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #11 = { nofree nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #12 = { mustprogress nofree nounwind willreturn memory(readwrite, argmem: none, target_mem0: none, target_mem1: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #13 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #14 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #15 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #16 = { mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #17 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #18 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #19 = { mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #20 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #21 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: read) "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #22 = { mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem0: none, target_mem1: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #23 = { mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #24 = { mustprogress nofree norecurse nosync nounwind willreturn memory(write, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #25 = { nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #26 = { nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #27 = { nounwind memory(readwrite, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #28 = { mustprogress nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: readwrite) }
attributes #29 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable }
attributes #30 = { mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #31 = { nofree nounwind }
attributes #32 = { nounwind }
attributes #33 = { allocsize(0,1) }
attributes #34 = { cold noreturn nounwind }
attributes #35 = { allocsize(1) }
attributes #36 = { allocsize(0) }

!llvm.dbg.cu = !{!0, !2, !4, !6, !8, !10, !12, !14}
!llvm.ident = !{!16}
!llvm.errno.tbaa = !{!17}
!llvm.module.flags = !{!21, !22, !23, !24, !25}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "languages/buchar/runtime\\buchar_rt.c", directory: ".")
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "languages/buchar/runtime\\buchar_complex_rt.c", directory: ".")
!4 = distinct !DICompileUnit(language: DW_LANG_C11, file: !5, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!5 = !DIFile(filename: "languages/buchar/runtime\\buchar_collections_rt.c", directory: ".")
!6 = distinct !DICompileUnit(language: DW_LANG_C11, file: !7, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!7 = !DIFile(filename: "languages/buchar/runtime\\buchar_sparse_rt.c", directory: ".")
!8 = distinct !DICompileUnit(language: DW_LANG_C11, file: !9, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!9 = !DIFile(filename: "languages/buchar/lowering/runtime\\buchar_linalg_rt.c", directory: ".")
!10 = distinct !DICompileUnit(language: DW_LANG_C11, file: !11, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!11 = !DIFile(filename: "src/compiler/backend/runtime/fragments\\bucle_oom_rt.c", directory: ".")
!12 = distinct !DICompileUnit(language: DW_LANG_C11, file: !13, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!13 = !DIFile(filename: "languages/buchar/runtime\\buchar_string_rt.c", directory: ".")
!14 = distinct !DICompileUnit(language: DW_LANG_C11, file: !15, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!15 = !DIFile(filename: "languages/buchar/runtime\\buchar_variant_rt.c", directory: ".")
!16 = !{!"clang version 22.1.8"}
!17 = !{!18, !18, i64 0}
!18 = !{!"int", !19, i64 0}
!19 = !{!"omnipotent char", !20, i64 0}
!20 = !{!"Simple C/C++ TBAA"}
!21 = !{i32 2, !"Debug Info Version", i32 3}
!22 = !{i32 1, !"wchar_size", i32 2}
!23 = !{i32 8, !"PIC Level", i32 2}
!24 = !{i32 7, !"uwtable", i32 2}
!25 = !{i32 1, !"MaxTLSAlign", i32 65536}
!26 = !{!27, !28, i64 16}
!27 = !{!"BucharSparseArray", !28, i64 0, !29, i64 8, !28, i64 16, !30, i64 24, !30, i64 32, !30, i64 40, !30, i64 48}
!28 = !{!"p1 long long", !29, i64 0}
!29 = !{!"any pointer", !19, i64 0}
!30 = !{!"long long", !19, i64 0}
!31 = !{!30, !30, i64 0}
!32 = !{!27, !30, i64 32}
!33 = !{!27, !28, i64 0}
!34 = !{!35, !28, i64 0}
!35 = !{!"BucharSparseMatrix", !28, i64 0, !28, i64 8, !29, i64 16, !30, i64 24, !30, i64 32, !30, i64 40, !30, i64 48}
!36 = distinct !{!36, !37, !38, !39, !40}
!37 = !{!"llvm.loop.mustprogress"}
!38 = !{!"llvm.loop.vectorize.width", i32 1}
!39 = !{!"llvm.loop.interleave.count", i32 1}
!40 = !{!"llvm.loop.unroll.runtime.disable"}
!41 = distinct !{!41, !42, !38, !39}
!42 = !{!"llvm.loop.unroll.disable"}
!43 = !{!27, !29, i64 8}
!44 = !{!45}
!45 = distinct !{!45, !46, !"value_at: argument 0"}
!46 = distinct !{!46, !"value_at"}
!47 = distinct !{!47, !37, !38, !39, !40}
!48 = distinct !{!48, !37, !38, !39, !40}
!49 = !{!35, !28, i64 8}
!50 = !{!35, !29, i64 16}
!51 = !{!35, !30, i64 40}
!52 = !{}
!53 = !{!54}
!54 = distinct !{!54, !55, !"value_at: argument 0"}
!55 = distinct !{!55, !"value_at"}
!56 = distinct !{!56, !37, !38, !39, !40}
!57 = distinct !{!57, !37, !38, !39, !40}
!58 = !{!59}
!59 = distinct !{!59, !60, !"value_at: argument 0"}
!60 = distinct !{!60, !"value_at"}
!61 = !{!62}
!62 = distinct !{!62, !63, !"value_at: argument 0"}
!63 = distinct !{!63, !"value_at"}
!64 = distinct !{!64, !37, !38, !39, !40}
!65 = !{!66}
!66 = distinct !{!66, !67, !"value_at: argument 0"}
!67 = distinct !{!67, !"value_at"}
!68 = distinct !{!68, !37, !38, !39, !40}
!69 = distinct !{!69, !37, !38, !39, !40}
!70 = distinct !{!70, !42, !38, !39}
!71 = !{!72}
!72 = distinct !{!72, !73, !"value_at: argument 0"}
!73 = distinct !{!73, !"value_at"}
!74 = distinct !{!74, !37, !38, !39, !40}
!75 = distinct !{!75, !37, !38, !39, !40}
!76 = distinct !{!76, !37, !38, !39, !40}
!77 = distinct !{!77, !37, !38, !39, !40}
!78 = !{!79}
!79 = distinct !{!79, !80, !"value_at: argument 0"}
!80 = distinct !{!80, !"value_at"}
!81 = !{!82}
!82 = distinct !{!82, !83, !"value_at: argument 0"}
!83 = distinct !{!83, !"value_at"}
!84 = distinct !{!84, !37, !38, !39, !40}
!85 = !{!86}
!86 = distinct !{!86, !87, !"value_at: argument 0"}
!87 = distinct !{!87, !"value_at"}
!88 = distinct !{!88, !37, !38, !39, !40}
!89 = !{!29, !29, i64 0}
!90 = !{!91, !91, i64 0}
!91 = !{!"_BitInt(64)", !19, i64 0}
!92 = !{!93}
!93 = distinct !{!93, !94, !"buchar_linalg_spmv_c128: argument 0"}
!94 = distinct !{!94, !"buchar_linalg_spmv_c128"}
!95 = !{!96}
!96 = distinct !{!96, !94, !"buchar_linalg_spmv_c128: argument 1"}
!97 = !{!98, !98, i64 0}
!98 = !{!"double", !19, i64 0}
!99 = !{!93, !96}
!100 = distinct !{!100, !37, !38, !39, !40}
!101 = !{!102, !93, !96}
!102 = distinct !{!102, !103, !"buchar_linalg_load_number: argument 0"}
!103 = distinct !{!103, !"buchar_linalg_load_number"}
!104 = distinct !{!104, !37, !38, !39, !40}
!105 = !{!106}
!106 = distinct !{!106, !107, !"buchar_linalg_spmv_c128: argument 0"}
!107 = distinct !{!107, !"buchar_linalg_spmv_c128"}
!108 = !{!109}
!109 = distinct !{!109, !107, !"buchar_linalg_spmv_c128: argument 1"}
!110 = !{!106, !109}
!111 = !{!112, !106, !109}
!112 = distinct !{!112, !113, !"buchar_linalg_load_number: argument 0"}
!113 = distinct !{!113, !"buchar_linalg_load_number"}
!114 = !{i64 48}
!115 = !{i64 8}
!116 = !{!35, !30, i64 48}
!117 = !{!35, !30, i64 24}
!118 = !{!35, !30, i64 32}
!119 = distinct !{!119, !37, !38, !39, !40}
!120 = !{!121}
!121 = distinct !{!121, !122, !"buchar_linalg_spmv_c128: argument 0"}
!122 = distinct !{!122, !"buchar_linalg_spmv_c128"}
!123 = !{!124}
!124 = distinct !{!124, !122, !"buchar_linalg_spmv_c128: argument 1"}
!125 = !{!121, !124}
!126 = !{!127, !121, !124}
!127 = distinct !{!127, !128, !"buchar_linalg_load_number: argument 0"}
!128 = distinct !{!128, !"buchar_linalg_load_number"}
!129 = distinct !{!129, !37, !38, !39, !40}
!130 = !{!131}
!131 = distinct !{!131, !132, !"buchar_linalg_spmvt_c128: argument 0"}
!132 = distinct !{!132, !"buchar_linalg_spmvt_c128"}
!133 = !{!134}
!134 = distinct !{!134, !132, !"buchar_linalg_spmvt_c128: argument 1"}
!135 = !{!131, !134}
!136 = distinct !{!136, !37, !38, !39, !40}
!137 = distinct !{!137, !37, !38, !39, !40}
!138 = !{!139, !131, !134}
!139 = distinct !{!139, !140, !"buchar_linalg_load_number: argument 0"}
!140 = distinct !{!140, !"buchar_linalg_load_number"}
!141 = distinct !{!141, !37, !38, !39, !40}
!142 = distinct !{!142, !37, !38, !39, !40}
!143 = distinct !{!143, !42, !38, !39}
!144 = distinct !{!144, !37, !38, !39, !40}
!145 = distinct !{!145, !37, !146, !38, !39, !40}
!146 = !{!"llvm.loop.peeled.count", i32 1}
!147 = distinct !{!147, !37, !148, !40}
!148 = !{!"llvm.loop.isvectorized", i32 1}
!149 = !{!19, !19, i64 0}
!150 = !{!27, !30, i64 24}
!151 = !{!27, !30, i64 48}
!152 = !{!27, !30, i64 40}
!153 = distinct !{!153, !37, !38, !39, !40}
!154 = distinct !{!154, !42, !38, !39}
!155 = distinct !{!155, !37, !38, !39, !40}
!156 = !{!157}
!157 = distinct !{!157, !158, !"value_at: argument 0"}
!158 = distinct !{!158, !"value_at"}
!159 = distinct !{!159, !37, !38, !39, !40}
!160 = distinct !{!160, !37, !38, !39, !40}
!161 = !{!162}
!162 = distinct !{!162, !163, !"value_at: argument 0"}
!163 = distinct !{!163, !"value_at"}
!164 = !{!165}
!165 = distinct !{!165, !166, !"value_at: argument 0"}
!166 = distinct !{!166, !"value_at"}
!167 = distinct !{!167, !37, !38, !39, !40}
!168 = distinct !{!168, !37, !38, !39, !40}
!169 = !{!170}
!170 = distinct !{!170, !171, !"value_at: argument 0"}
!171 = distinct !{!171, !"value_at"}
!172 = !{!173}
!173 = distinct !{!173, !174, !"value_at: argument 0"}
!174 = distinct !{!174, !"value_at"}
!175 = distinct !{!175, !37, !38, !39, !40}
!176 = !{!177}
!177 = distinct !{!177, !178, !"value_at: argument 0"}
!178 = distinct !{!178, !"value_at"}
!179 = distinct !{!179, !37, !38, !39, !40}
!180 = !{!181}
!181 = distinct !{!181, !182, !"buchar_linalg_load_number: argument 0"}
!182 = distinct !{!182, !"buchar_linalg_load_number"}
!183 = !{!184}
!184 = distinct !{!184, !185, !"buchar_linalg_load_number: argument 0"}
!185 = distinct !{!185, !"buchar_linalg_load_number"}
!186 = distinct !{!186, !42, !38, !39}
!187 = !{!188}
!188 = distinct !{!188, !189, !"buchar_linalg_load_number: argument 0"}
!189 = distinct !{!189, !"buchar_linalg_load_number"}
!190 = !{!191}
!191 = distinct !{!191, !192, !"buchar_linalg_load_number: argument 0"}
!192 = distinct !{!192, !"buchar_linalg_load_number"}
!193 = !{!194}
!194 = distinct !{!194, !195, !"sparse_transpose_impl: argument 0"}
!195 = distinct !{!195, !"sparse_transpose_impl"}
!196 = !{!197}
!197 = distinct !{!197, !195, !"sparse_transpose_impl: argument 1"}
!198 = !{!199}
!199 = distinct !{!199, !195, !"sparse_transpose_impl: argument 2"}
!200 = !{!201}
!201 = distinct !{!201, !195, !"sparse_transpose_impl: argument 3"}
!202 = !{!203}
!203 = distinct !{!203, !195, !"sparse_transpose_impl: argument 4"}
!204 = !{!205}
!205 = distinct !{!205, !195, !"sparse_transpose_impl: argument 5"}
!206 = !{!207}
!207 = distinct !{!207, !195, !"sparse_transpose_impl: argument 6"}
!208 = !{!28, !28, i64 0}
!209 = !{!194, !199, !201, !203, !205, !207, !210}
!210 = distinct !{!210, !195, !"sparse_transpose_impl: argument 7"}
!211 = !{!194, !197, !201, !203, !205, !207, !210}
!212 = !{!194, !197, !199, !203, !205, !207, !210}
!213 = !{!194, !197, !199, !201, !205, !207, !210}
!214 = !{!194, !197, !199, !201, !203, !207, !210}
!215 = !{!194, !197, !199, !201, !203, !205, !207, !210}
!216 = !{!217, !29, i64 0}
!217 = !{!"", !29, i64 0, !18, i64 8}
!218 = !{!219, !194, !197, !199, !201, !203, !205, !207, !210}
!219 = distinct !{!219, !220, !"bucle_rt_ws_abort: argument 0"}
!220 = distinct !{!220, !"bucle_rt_ws_abort"}
!221 = distinct !{!221, !37, !38, !39, !40}
!222 = !{!194, !197, !199, !201, !203, !205, !210}
!223 = distinct !{!223, !42, !38, !39}
!224 = distinct !{!224, !37, !38, !39, !40}
!225 = distinct !{!225, !42, !38, !39}
!226 = distinct !{!226, !37, !38, !39, !40}
!227 = !{!194, !197, !199, !201, !203, !205, !207}
!228 = distinct !{!228, !37, !38, !39, !40}
!229 = distinct !{!229, !37, !38, !39, !40}
!230 = !{!197, !199, !201, !203, !205, !207, !210}
!231 = !{!232, !98, i64 8}
!232 = !{!"BucharLinalgComplex", !98, i64 0, !98, i64 8}
!233 = distinct !{!233, !37, !148, !40}
!234 = !{!"branch_weights", i32 4, i32 12}
!235 = distinct !{!235, !37, !148, !40}
!236 = distinct !{!236, !37, !40, !148}
!237 = !{!238}
!238 = distinct !{!238, !239, !"bucle_rt_ws_abort: argument 0"}
!239 = distinct !{!239, !"bucle_rt_ws_abort"}
!240 = distinct !{!240, !37, !38, !39, !40}
!241 = distinct !{!241, !37, !38, !39, !40}
!242 = !{!243}
!243 = distinct !{!243, !244, !"buchar_linalg_load_number: argument 0"}
!244 = distinct !{!244, !"buchar_linalg_load_number"}
!245 = !{!246}
!246 = distinct !{!246, !247, !"buchar_linalg_load_number: argument 0"}
!247 = distinct !{!247, !"buchar_linalg_load_number"}
!248 = !{!249}
!249 = distinct !{!249, !250, !"buchar_linalg_load_number: argument 0"}
!250 = distinct !{!250, !"buchar_linalg_load_number"}
!251 = !{!252}
!252 = distinct !{!252, !253, !"buchar_linalg_load_number: argument 0"}
!253 = distinct !{!253, !"buchar_linalg_load_number"}
!254 = !{!255}
!255 = distinct !{!255, !256, !"buchar_linalg_load_number: argument 0"}
!256 = distinct !{!256, !"buchar_linalg_load_number"}
!257 = distinct !{!257, !37, !38, !39, !40}
!258 = !{!259}
!259 = distinct !{!259, !260, !"buchar_linalg_load_number: argument 0"}
!260 = distinct !{!260, !"buchar_linalg_load_number"}
!261 = distinct !{!261, !37, !38, !39, !40}
!262 = distinct !{!262, !37, !38, !39, !40}
!263 = !{!264}
!264 = distinct !{!264, !265, !"bucle_rt_ws_abort: argument 0"}
!265 = distinct !{!265, !"bucle_rt_ws_abort"}
!266 = distinct !{!266, !37, !38, !39, !40}
!267 = distinct !{!267, !37, !38, !39, !40}
!268 = distinct !{!268, !42, !38, !39}
!269 = distinct !{!269, !37, !38, !39, !40}
!270 = distinct !{!270, !37, !38, !39, !40}
!271 = !{!272}
!272 = distinct !{!272, !273, !"bucle_rt_ws_abort: argument 0"}
!273 = distinct !{!273, !"bucle_rt_ws_abort"}
!274 = distinct !{!274, !37, !38, !39, !40}
!275 = distinct !{!275, !37, !38, !39, !40}
!276 = distinct !{!276, !37, !38, !39, !40}
!277 = !{!278}
!278 = distinct !{!278, !279, !"buchar_linalg_load_number: argument 0"}
!279 = distinct !{!279, !"buchar_linalg_load_number"}
!280 = distinct !{!280, !37, !38, !39, !40}
!281 = !{!282}
!282 = distinct !{!282, !283, !"buchar_linalg_load_number: argument 0"}
!283 = distinct !{!283, !"buchar_linalg_load_number"}
!284 = distinct !{!284, !37, !38, !39, !40}
!285 = !{i64 0, i64 8, !97, i64 8, i64 8, !97}
!286 = distinct !{!286, !42, !38, !39}
!287 = distinct !{!287, !37, !38, !39, !40}
!288 = distinct !{!288, !37, !38, !39, !40}
!289 = distinct !{!289, !37, !38, !39, !40}
!290 = distinct !{!290, !37, !38, !39, !40}
!291 = !{!292}
!292 = distinct !{!292, !293, !"buchar_linalg_sparse_scalar_c128: argument 1"}
!293 = distinct !{!293, !"buchar_linalg_sparse_scalar_c128"}
!294 = !{!295}
!295 = distinct !{!295, !293, !"buchar_linalg_sparse_scalar_c128: argument 2"}
!296 = !{!297}
!297 = distinct !{!297, !293, !"buchar_linalg_sparse_scalar_c128: argument 3"}
!298 = !{!299}
!299 = distinct !{!299, !293, !"buchar_linalg_sparse_scalar_c128: argument 4"}
!300 = !{!301}
!301 = distinct !{!301, !293, !"buchar_linalg_sparse_scalar_c128: argument 5"}
!302 = !{!303, !295, !297, !299, !301, !304}
!303 = distinct !{!303, !293, !"buchar_linalg_sparse_scalar_c128: argument 0"}
!304 = distinct !{!304, !293, !"buchar_linalg_sparse_scalar_c128: argument 6"}
!305 = !{!303, !292, !297, !299, !301, !304}
!306 = !{!303, !292, !295, !299, !301, !304}
!307 = !{!303, !292, !295, !297, !301, !304}
!308 = !{!303, !292, !295, !297, !299, !304}
!309 = !{!303, !292, !295, !297, !299, !301, !304}
!310 = !{!311, !303, !292, !295, !297, !299, !301, !304}
!311 = distinct !{!311, !312, !"bucle_rt_ws_abort: argument 0"}
!312 = distinct !{!312, !"bucle_rt_ws_abort"}
!313 = distinct !{!313, !37, !38, !39, !40}
!314 = !{!315, !303, !292, !295, !297, !299, !301, !304}
!315 = distinct !{!315, !316, !"buchar_linalg_load_number: argument 0"}
!316 = distinct !{!316, !"buchar_linalg_load_number"}
!317 = !{!318, !303, !292, !295, !297, !299, !301, !304}
!318 = distinct !{!318, !319, !"buchar_linalg_load_number: argument 0"}
!319 = distinct !{!319, !"buchar_linalg_load_number"}
!320 = !{!303, !292, !295, !297, !299, !301}
!321 = distinct !{!321, !37, !38, !39, !40}
!322 = !{!292, !295, !297, !299, !301, !304}
!323 = !{!324}
!324 = distinct !{!324, !325, !"buchar_linalg_sparse_scalar_c128: argument 1"}
!325 = distinct !{!325, !"buchar_linalg_sparse_scalar_c128"}
!326 = !{!327}
!327 = distinct !{!327, !325, !"buchar_linalg_sparse_scalar_c128: argument 2"}
!328 = !{!329}
!329 = distinct !{!329, !325, !"buchar_linalg_sparse_scalar_c128: argument 3"}
!330 = !{!331}
!331 = distinct !{!331, !325, !"buchar_linalg_sparse_scalar_c128: argument 4"}
!332 = !{!333}
!333 = distinct !{!333, !325, !"buchar_linalg_sparse_scalar_c128: argument 5"}
!334 = !{!335, !327, !329, !331, !333, !336}
!335 = distinct !{!335, !325, !"buchar_linalg_sparse_scalar_c128: argument 0"}
!336 = distinct !{!336, !325, !"buchar_linalg_sparse_scalar_c128: argument 6"}
!337 = !{!335, !324, !329, !331, !333, !336}
!338 = !{!335, !324, !327, !331, !333, !336}
!339 = !{!335, !324, !327, !329, !333, !336}
!340 = !{!335, !324, !327, !329, !331, !336}
!341 = !{!335, !324, !327, !329, !331, !333, !336}
!342 = !{!343, !335, !324, !327, !329, !331, !333, !336}
!343 = distinct !{!343, !344, !"bucle_rt_ws_abort: argument 0"}
!344 = distinct !{!344, !"bucle_rt_ws_abort"}
!345 = distinct !{!345, !37, !38, !39, !40}
!346 = !{!347, !335, !324, !327, !329, !331, !333, !336}
!347 = distinct !{!347, !348, !"buchar_linalg_load_number: argument 0"}
!348 = distinct !{!348, !"buchar_linalg_load_number"}
!349 = !{!335, !324, !327, !329, !331, !333}
!350 = !{!351, !335, !324, !327, !329, !331, !333, !336}
!351 = distinct !{!351, !352, !"buchar_linalg_load_number: argument 0"}
!352 = distinct !{!352, !"buchar_linalg_load_number"}
!353 = distinct !{!353, !37, !38, !39, !40}
!354 = !{!324, !327, !329, !331, !333, !336}
!355 = !{!356, !357, i64 16}
!356 = !{!"BucleString", !30, i64 0, !30, i64 8, !357, i64 16}
!357 = !{!"p1 omnipotent char", !29, i64 0}
!358 = !{!356, !30, i64 8}
!359 = !{!356, !30, i64 0}
!360 = !{!361, !30, i64 0}
!361 = !{!"BucharVariant", !30, i64 0, !19, i64 8}
