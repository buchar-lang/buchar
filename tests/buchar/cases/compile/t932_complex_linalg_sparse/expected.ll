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
@.str.32 = private unnamed_addr constant [21 x i8] c"sparsematrix index [\00", align 1
@.str.33 = private unnamed_addr constant [3 x i8] c", \00", align 1
@.str.35 = private unnamed_addr constant [26 x i8] c"sparsematrix .update at [\00", align 1
@.str.1.43 = private unnamed_addr constant [3 x i8] c"%g\00", align 1
@.str.2.44 = private unnamed_addr constant [4 x i8] c"%+g\00", align 1
@kBucharDynArrayTypeId = internal unnamed_addr global i32 0, align 4
@kBucharDynArrayDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str.48, i64 40, ptr @buchar_dynarray_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str.48 = private unnamed_addr constant [9 x i8] c"dynarray\00", align 1
@.str.2.50 = private unnamed_addr constant [16 x i8] c"dynarray index \00", align 1
@.str.3.51 = private unnamed_addr constant [19 x i8] c" out of range [0, \00", align 1
@kBucharSparseArrayTypeId = internal unnamed_addr global i32 0, align 4
@kBucharSparseArrayDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str.82, i64 56, ptr @buchar_sparsearray_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str.82 = private unnamed_addr constant [12 x i8] c"sparsearray\00", align 1
@.str.1.83 = private unnamed_addr constant [16 x i8] c"sparsearray.add\00", align 1
@kBucharSparseMatrixTypeId = internal unnamed_addr global i32 0, align 4
@kBucharSparseMatrixDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str.2.84, i64 56, ptr @buchar_sparsematrix_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str.2.84 = private unnamed_addr constant [13 x i8] c"sparsematrix\00", align 1
@.str.116 = private unnamed_addr constant [34 x i8] c"runtime error: out of memory in '\00", align 1
@.str.2.118 = private unnamed_addr constant [17 x i8] c"runtime error: '\00", align 1
@.str.3.119 = private unnamed_addr constant [15 x i8] c"' cannot hold \00", align 1
@.str.6.122 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@kBucharStringTypeId = internal unnamed_addr global i32 0, align 4
@kBucharStringDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str.127, i64 24, ptr @buchar_string_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str.127 = private unnamed_addr constant [7 x i8] c"string\00", align 1
@.str.15.142 = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat
@.bucle_arc_site = private unnamed_addr constant [18 x i8] c"ARC type registry\00", align 1
@str = private unnamed_addr constant [42 x i8] c"' source and destination must not overlap\00", align 1
@str.165 = private unnamed_addr constant [15 x i8] c"] out of range\00", align 1
@str.166 = private unnamed_addr constant [61 x i8] c"]: no stored entry there; a finalised matrix cannot gain one\00", align 1
@str.167 = private unnamed_addr constant [52 x i8] c"sparse coordinate outside the declared matrix shape\00", align 1
@str.168 = private unnamed_addr constant [2 x i8] c")\00", align 1
@str.169 = private unnamed_addr constant [2 x i8] c"'\00", align 1
@str.170 = private unnamed_addr constant [10 x i8] c" elements\00", align 1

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
  tail call void @buchar_sparse_coord_error() #31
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
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.84, i64 noundef %76) #31
  unreachable

114:                                              ; preds = %111
  %115 = icmp samesign ugt i64 %76, 2305843009213693951
  br i1 %115, label %116, label %117

116:                                              ; preds = %114
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.84, i64 noundef %76) #31
  unreachable

117:                                              ; preds = %114
  %118 = tail call ptr @calloc(i64 noundef %76, i64 noundef 8) #32
  %119 = icmp eq ptr %118, null
  br i1 %119, label %120, label %121

120:                                              ; preds = %117
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.84) #31
  unreachable

121:                                              ; preds = %117
  %122 = icmp samesign ugt i64 %76, 1152921504606846975
  br i1 %122, label %123, label %124

123:                                              ; preds = %121
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.84, i64 noundef %76) #31
  unreachable

124:                                              ; preds = %121
  %125 = tail call ptr @calloc(i64 noundef %76, i64 noundef 16) #32
  %126 = icmp eq ptr %125, null
  br i1 %126, label %127, label %128

127:                                              ; preds = %124
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.84) #31
  unreachable

128:                                              ; preds = %124
  %129 = tail call dereferenceable_or_null(24) ptr @calloc(i64 noundef 3, i64 noundef 8) #32
  %130 = icmp eq ptr %129, null
  br i1 %130, label %131, label %132

131:                                              ; preds = %128
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.84) #31
  unreachable

132:                                              ; preds = %128
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(24) %129, ptr noundef nonnull align 1 dereferenceable(24) %81, i64 24, i1 false)
  %133 = getelementptr inbounds nuw i8, ptr %74, i64 8
  %134 = load ptr, ptr %133, align 8, !tbaa !43
  br label %139

135:                                              ; preds = %139
  %136 = tail call dereferenceable_or_null(24) ptr @calloc(i64 noundef 3, i64 noundef 8) #32
  %137 = icmp eq ptr %136, null
  br i1 %137, label %138, label %.preheader5.i

138:                                              ; preds = %135
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.84) #31
  unreachable

139:                                              ; preds = %139, %132
  %140 = phi i64 [ 0, %132 ], [ %154, %139 ]
  %141 = shl i64 %140, 4
  %142 = getelementptr inbounds i8, ptr %80, i64 %141
  %143 = load i64, ptr %142, align 8, !tbaa !31
  %144 = getelementptr inbounds i64, ptr %129, i64 %143
  %145 = load i64, ptr %144, align 8, !tbaa !31
  %146 = add i64 %145, 1
  store i64 %146, ptr %144, align 8, !tbaa !31
  %147 = getelementptr i8, ptr %142, i64 8
  %148 = load i64, ptr %147, align 8, !tbaa !31
  %149 = getelementptr inbounds i64, ptr %118, i64 %145
  store i64 %148, ptr %149, align 8, !tbaa !31
  %150 = getelementptr inbounds i8, ptr %134, i64 %141
  %151 = shl i64 %145, 4
  %152 = getelementptr inbounds i8, ptr %125, i64 %151
  %153 = load <2 x double>, ptr %150, align 1, !noalias !44
  store <2 x double> %153, ptr %152, align 1
  %154 = add nuw nsw i64 %140, 1
  %155 = icmp eq i64 %154, %76
  br i1 %155, label %135, label %139, !llvm.loop !47

.loopexit1.i:                                     ; preds = %239, %.loopexit3.i
  %156 = phi i64 [ %165, %.loopexit3.i ], [ %240, %239 ]
  %157 = icmp eq i64 %166, 2
  br i1 %157, label %158, label %.preheader5.i, !llvm.loop !48

158:                                              ; preds = %.loopexit1.i
  %159 = getelementptr inbounds nuw i8, ptr %136, i64 16
  store i64 %156, ptr %159, align 8, !tbaa !31
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(24) %81, ptr noundef nonnull align 1 dereferenceable(24) %136, i64 24, i1 false)
  tail call void @free(ptr noundef %136)
  tail call void @free(ptr noundef %129)
  %160 = getelementptr inbounds nuw i8, ptr %77, i64 8
  store ptr %118, ptr %160, align 8, !tbaa !49
  %161 = getelementptr inbounds nuw i8, ptr %77, i64 16
  store ptr %125, ptr %161, align 8, !tbaa !50
  %162 = getelementptr inbounds nuw i8, ptr %77, i64 40
  store i64 %156, ptr %162, align 8, !tbaa !51
  br label %buchar_sparsematrix_finalize.specialized.1.exit

.preheader5.i:                                    ; preds = %135, %.loopexit1.i
  %163 = phi i64 [ %168, %.loopexit1.i ], [ %102, %135 ]
  %164 = phi i64 [ 1, %.loopexit1.i ], [ 0, %135 ]
  %165 = phi i64 [ %156, %.loopexit1.i ], [ 0, %135 ]
  %166 = add nuw nsw i64 %164, 1
  %167 = getelementptr inbounds nuw i64, ptr %81, i64 %166
  %168 = load i64, ptr %167, align 8, !tbaa !31
  %169 = getelementptr inbounds nuw i64, ptr %136, i64 %164
  store i64 %165, ptr %169, align 8, !tbaa !31
  %170 = icmp slt i64 %163, %168
  br i1 %170, label %.preheader4.i, label %.loopexit3.i

.preheader4.i:                                    ; preds = %.preheader5.i, %.loopexit.i
  %171 = phi i64 [ %191, %.loopexit.i ], [ %163, %.preheader5.i ]
  %172 = icmp sgt i64 %171, %163
  br i1 %172, label %173, label %.loopexit.i

173:                                              ; preds = %.preheader4.i
  %174 = getelementptr inbounds i64, ptr %118, i64 %171
  %175 = load i64, ptr %174, align 8, !tbaa !31
  br label %176

176:                                              ; preds = %182, %173
  %177 = phi i64 [ %178, %182 ], [ %171, %173 ]
  %178 = add nsw i64 %177, -1
  %179 = getelementptr inbounds i64, ptr %118, i64 %178
  %180 = load i64, ptr %179, align 8, !tbaa !31
  %181 = icmp slt i64 %175, %180
  br i1 %181, label %182, label %.loopexit.i

182:                                              ; preds = %176
  %183 = getelementptr inbounds i64, ptr %118, i64 %177
  store i64 %180, ptr %183, align 8, !tbaa !31
  store i64 %175, ptr %179, align 8, !tbaa !31
  %184 = shl i64 %177, 4
  %185 = getelementptr inbounds i8, ptr %125, i64 %184
  %186 = shl i64 %178, 4
  %187 = getelementptr inbounds i8, ptr %125, i64 %186
  %188 = load <2 x i64>, ptr %187, align 1, !noalias !52
  %189 = load <2 x i64>, ptr %185, align 1, !noalias !53
  store <2 x i64> %188, ptr %185, align 1
  store <2 x i64> %189, ptr %187, align 1
  %190 = icmp sgt i64 %178, %163
  br i1 %190, label %176, label %.loopexit.i, !llvm.loop !56

.loopexit.i:                                      ; preds = %176, %182, %.preheader4.i
  %191 = add nsw i64 %171, 1
  %192 = icmp eq i64 %191, %168
  br i1 %192, label %.preheader2.i, label %.preheader4.i, !llvm.loop !57

.loopexit3.i:                                     ; preds = %218, %.preheader5.i
  %193 = phi i64 [ %165, %.preheader5.i ], [ %219, %218 ]
  %194 = icmp slt i64 %165, %193
  br i1 %194, label %.preheader.i, label %.loopexit1.i

.preheader2.i:                                    ; preds = %.loopexit.i, %218
  %195 = phi i64 [ %220, %218 ], [ %163, %.loopexit.i ]
  %196 = phi i64 [ %219, %218 ], [ %165, %.loopexit.i ]
  %197 = getelementptr inbounds i64, ptr %118, i64 %195
  %198 = load i64, ptr %197, align 8, !tbaa !31
  %199 = shl i64 %195, 4
  %200 = getelementptr inbounds i8, ptr %125, i64 %199
  %201 = load <2 x double>, ptr %200, align 1, !noalias !58
  %202 = icmp sgt i64 %196, %165
  br i1 %202, label %203, label %213

203:                                              ; preds = %.preheader2.i
  %204 = add nsw i64 %196, -1
  %205 = getelementptr inbounds i64, ptr %118, i64 %204
  %206 = load i64, ptr %205, align 8, !tbaa !31
  %207 = icmp eq i64 %206, %198
  br i1 %207, label %208, label %213

208:                                              ; preds = %203
  %209 = shl i64 %204, 4
  %210 = getelementptr inbounds i8, ptr %125, i64 %209
  %211 = load <2 x double>, ptr %210, align 1, !noalias !61
  %212 = fadd <2 x double> %201, %211
  store <2 x double> %212, ptr %210, align 1
  br label %218

213:                                              ; preds = %203, %.preheader2.i
  %214 = getelementptr inbounds i64, ptr %118, i64 %196
  store i64 %198, ptr %214, align 8, !tbaa !31
  %215 = shl i64 %196, 4
  %216 = getelementptr inbounds i8, ptr %125, i64 %215
  store <2 x double> %201, ptr %216, align 1
  %217 = add i64 %196, 1
  br label %218

218:                                              ; preds = %213, %208
  %219 = phi i64 [ %217, %213 ], [ %196, %208 ]
  %220 = add nsw i64 %195, 1
  %221 = icmp eq i64 %220, %168
  br i1 %221, label %.loopexit3.i, label %.preheader2.i, !llvm.loop !64

.preheader.i:                                     ; preds = %.loopexit3.i, %239
  %222 = phi i64 [ %241, %239 ], [ %165, %.loopexit3.i ]
  %223 = phi i64 [ %240, %239 ], [ %165, %.loopexit3.i ]
  %224 = shl i64 %222, 4
  %225 = getelementptr inbounds i8, ptr %125, i64 %224
  %226 = load <2 x double>, ptr %225, align 1, !noalias !65
  %227 = extractelement <2 x double> %226, i64 0
  %228 = fcmp oeq double %227, 0.000000e+00
  %229 = extractelement <2 x double> %226, i64 1
  %230 = fcmp oeq double %229, 0.000000e+00
  %231 = select i1 %228, i1 %230, i1 false
  br i1 %231, label %239, label %232

232:                                              ; preds = %.preheader.i
  %233 = getelementptr inbounds i64, ptr %118, i64 %222
  %234 = load i64, ptr %233, align 8, !tbaa !31
  %235 = getelementptr inbounds i64, ptr %118, i64 %223
  store i64 %234, ptr %235, align 8, !tbaa !31
  %236 = shl i64 %223, 4
  %237 = getelementptr inbounds i8, ptr %125, i64 %236
  store <2 x double> %226, ptr %237, align 1
  %238 = add i64 %223, 1
  br label %239

239:                                              ; preds = %232, %.preheader.i
  %240 = phi i64 [ %238, %232 ], [ %223, %.preheader.i ]
  %241 = add nsw i64 %222, 1
  %242 = icmp eq i64 %241, %193
  br i1 %242, label %.loopexit1.i, label %.preheader.i, !llvm.loop !68

buchar_sparsematrix_finalize.specialized.1.exit:  ; preds = %entry, %158
  store ptr %77, ptr @__bucle.src.14.complex_matrix, align 8
  %243 = tail call ptr @buchar_sparsearray_new(i64 2, i64 8)
  %244 = getelementptr inbounds nuw i8, ptr %243, i64 16
  %245 = load ptr, ptr %244, align 8, !tbaa !26
  store i64 2, ptr %245, align 8, !tbaa !31
  %246 = getelementptr inbounds nuw i8, ptr %245, i64 8
  store i64 2, ptr %246, align 8, !tbaa !31
  store ptr %243, ptr @__bucle.src.13.integer_build, align 8
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %6, i8 0, i64 16, i1 false)
  store i64 3, ptr %7, align 8
  call void @buchar_sparsearray_add(ptr nonnull %243, ptr nonnull %6, ptr nonnull %7)
  %247 = load ptr, ptr @__bucle.src.13.integer_build, align 8
  store i64 0, ptr %8, align 8
  %248 = getelementptr inbounds nuw i8, ptr %8, i64 8
  store i64 1, ptr %248, align 8
  store i64 4, ptr %9, align 8
  call void @buchar_sparsearray_add(ptr %247, ptr nonnull %8, ptr nonnull %9)
  %249 = load ptr, ptr @__bucle.src.13.integer_build, align 8
  store i64 1, ptr %10, align 8
  %250 = getelementptr inbounds nuw i8, ptr %10, i64 8
  store i64 0, ptr %250, align 8
  store i64 5, ptr %11, align 8
  call void @buchar_sparsearray_add(ptr %249, ptr nonnull %10, ptr nonnull %11)
  %251 = load ptr, ptr @__bucle.src.13.integer_build, align 8
  %252 = getelementptr inbounds nuw i8, ptr %251, i64 32
  %253 = load i64, ptr %252, align 8, !tbaa !32
  %254 = tail call fastcc ptr @buchar_sparsematrix_new(i64 noundef 2, i64 noundef 2, i64 noundef 8)
  %255 = icmp eq i64 %253, 0
  br i1 %255, label %buchar_sparsematrix_finalize.specialized.2.exit, label %256

256:                                              ; preds = %buchar_sparsematrix_finalize.specialized.1.exit
  %257 = load ptr, ptr %251, align 8, !tbaa !33
  %258 = load ptr, ptr %254, align 8, !tbaa !34
  %259 = icmp sgt i64 %253, 0
  br i1 %259, label %.preheader6.i242, label %.loopexit7.i226

.preheader6.i242:                                 ; preds = %256, %272
  %260 = phi i64 [ %277, %272 ], [ 0, %256 ]
  %261 = shl i64 %260, 4
  %262 = getelementptr inbounds i8, ptr %257, i64 %261
  %263 = load i64, ptr %262, align 8, !tbaa !31
  %264 = icmp sgt i64 %263, -1
  br i1 %264, label %265, label %271

265:                                              ; preds = %.preheader6.i242
  %266 = getelementptr i8, ptr %262, i64 8
  %267 = load i64, ptr %266, align 8, !tbaa !31
  %268 = icmp samesign ult i64 %263, 2
  %269 = icmp ult i64 %267, 2
  %270 = select i1 %268, i1 %269, i1 false
  br i1 %270, label %272, label %271

271:                                              ; preds = %265, %.preheader6.i242
  tail call void @buchar_sparse_coord_error() #31
  unreachable

272:                                              ; preds = %265
  %273 = getelementptr i64, ptr %258, i64 %263
  %274 = getelementptr i8, ptr %273, i64 8
  %275 = load i64, ptr %274, align 8, !tbaa !31
  %276 = add i64 %275, 1
  store i64 %276, ptr %274, align 8, !tbaa !31
  %277 = add nuw nsw i64 %260, 1
  %278 = icmp eq i64 %277, %253
  br i1 %278, label %.loopexit7.i226, label %.preheader6.i242, !llvm.loop !69

.loopexit7.i226:                                  ; preds = %272, %256
  %279 = load i64, ptr %258, align 8, !tbaa !31
  br label %280

280:                                              ; preds = %280, %.loopexit7.i226
  %281 = phi i64 [ %286, %280 ], [ %279, %.loopexit7.i226 ]
  %282 = phi i64 [ %283, %280 ], [ 0, %.loopexit7.i226 ]
  %283 = add nuw nsw i64 %282, 1
  %284 = getelementptr inbounds nuw i64, ptr %258, i64 %283
  %285 = load i64, ptr %284, align 8, !tbaa !31
  %286 = add i64 %285, %281
  store i64 %286, ptr %284, align 8, !tbaa !31
  %287 = icmp eq i64 %283, 2
  br i1 %287, label %288, label %280, !llvm.loop !70

288:                                              ; preds = %280
  %289 = icmp slt i64 %253, 0
  br i1 %289, label %290, label %291

290:                                              ; preds = %288
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.84, i64 noundef %253) #31
  unreachable

291:                                              ; preds = %288
  %292 = icmp samesign ugt i64 %253, 2305843009213693951
  br i1 %292, label %293, label %294

293:                                              ; preds = %291
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.84, i64 noundef %253) #31
  unreachable

294:                                              ; preds = %291
  %295 = tail call ptr @calloc(i64 noundef %253, i64 noundef 8) #32
  %296 = icmp eq ptr %295, null
  br i1 %296, label %297, label %298

297:                                              ; preds = %294
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.84) #31
  unreachable

298:                                              ; preds = %294
  %299 = tail call ptr @calloc(i64 noundef %253, i64 noundef 8) #32
  %300 = icmp eq ptr %299, null
  br i1 %300, label %301, label %302

301:                                              ; preds = %298
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.84) #31
  unreachable

302:                                              ; preds = %298
  %303 = tail call dereferenceable_or_null(24) ptr @calloc(i64 noundef 3, i64 noundef 8) #32
  %304 = icmp eq ptr %303, null
  br i1 %304, label %305, label %306

305:                                              ; preds = %302
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.84) #31
  unreachable

306:                                              ; preds = %302
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(24) %303, ptr noundef nonnull align 1 dereferenceable(24) %258, i64 24, i1 false)
  %307 = getelementptr inbounds nuw i8, ptr %251, i64 8
  %308 = load ptr, ptr %307, align 8, !tbaa !43
  br label %313

309:                                              ; preds = %313
  %310 = tail call dereferenceable_or_null(24) ptr @calloc(i64 noundef 3, i64 noundef 8) #32
  %311 = icmp eq ptr %310, null
  br i1 %311, label %312, label %.preheader5.i228

312:                                              ; preds = %309
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.84) #31
  unreachable

313:                                              ; preds = %313, %306
  %314 = phi i64 [ 0, %306 ], [ %329, %313 ]
  %315 = shl i64 %314, 4
  %316 = getelementptr inbounds i8, ptr %257, i64 %315
  %317 = load i64, ptr %316, align 8, !tbaa !31
  %318 = getelementptr inbounds i64, ptr %303, i64 %317
  %319 = load i64, ptr %318, align 8, !tbaa !31
  %320 = add i64 %319, 1
  store i64 %320, ptr %318, align 8, !tbaa !31
  %321 = getelementptr i8, ptr %316, i64 8
  %322 = load i64, ptr %321, align 8, !tbaa !31
  %323 = getelementptr inbounds i64, ptr %295, i64 %319
  store i64 %322, ptr %323, align 8, !tbaa !31
  %324 = shl i64 %314, 3
  %325 = getelementptr inbounds i8, ptr %308, i64 %324
  %326 = load i64, ptr %325, align 1, !noalias !71
  %327 = shl i64 %319, 3
  %328 = getelementptr inbounds i8, ptr %299, i64 %327
  store i64 %326, ptr %328, align 1
  %329 = add nuw nsw i64 %314, 1
  %330 = icmp eq i64 %329, %253
  br i1 %330, label %309, label %313, !llvm.loop !74

.loopexit1.i230:                                  ; preds = %408, %.loopexit3.i229
  %331 = phi i64 [ %340, %.loopexit3.i229 ], [ %409, %408 ]
  %332 = icmp eq i64 %341, 2
  br i1 %332, label %333, label %.preheader5.i228, !llvm.loop !75

333:                                              ; preds = %.loopexit1.i230
  %334 = getelementptr inbounds nuw i8, ptr %310, i64 16
  store i64 %331, ptr %334, align 8, !tbaa !31
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(24) %258, ptr noundef nonnull align 1 dereferenceable(24) %310, i64 24, i1 false)
  tail call void @free(ptr noundef %310)
  tail call void @free(ptr noundef %303)
  %335 = getelementptr inbounds nuw i8, ptr %254, i64 8
  store ptr %295, ptr %335, align 8, !tbaa !49
  %336 = getelementptr inbounds nuw i8, ptr %254, i64 16
  store ptr %299, ptr %336, align 8, !tbaa !50
  %337 = getelementptr inbounds nuw i8, ptr %254, i64 40
  store i64 %331, ptr %337, align 8, !tbaa !51
  br label %buchar_sparsematrix_finalize.specialized.2.exit

.preheader5.i228:                                 ; preds = %309, %.loopexit1.i230
  %338 = phi i64 [ %343, %.loopexit1.i230 ], [ %279, %309 ]
  %339 = phi i64 [ 1, %.loopexit1.i230 ], [ 0, %309 ]
  %340 = phi i64 [ %331, %.loopexit1.i230 ], [ 0, %309 ]
  %341 = add nuw nsw i64 %339, 1
  %342 = getelementptr inbounds nuw i64, ptr %258, i64 %341
  %343 = load i64, ptr %342, align 8, !tbaa !31
  %344 = getelementptr inbounds nuw i64, ptr %310, i64 %339
  store i64 %340, ptr %344, align 8, !tbaa !31
  %345 = icmp slt i64 %338, %343
  br i1 %345, label %.preheader4.i235, label %.loopexit3.i229

.preheader4.i235:                                 ; preds = %.preheader5.i228, %.loopexit.i236
  %346 = phi i64 [ %364, %.loopexit.i236 ], [ %338, %.preheader5.i228 ]
  %347 = icmp sgt i64 %346, %338
  br i1 %347, label %348, label %.loopexit.i236

348:                                              ; preds = %.preheader4.i235
  %349 = getelementptr inbounds i64, ptr %295, i64 %346
  %350 = load i64, ptr %349, align 8, !tbaa !31
  br label %351

351:                                              ; preds = %357, %348
  %352 = phi i64 [ %353, %357 ], [ %346, %348 ]
  %353 = add nsw i64 %352, -1
  %354 = getelementptr inbounds i64, ptr %295, i64 %353
  %355 = load i64, ptr %354, align 8, !tbaa !31
  %356 = icmp slt i64 %350, %355
  br i1 %356, label %357, label %.loopexit.i236

357:                                              ; preds = %351
  %358 = getelementptr inbounds i64, ptr %295, i64 %352
  store i64 %355, ptr %358, align 8, !tbaa !31
  store i64 %350, ptr %354, align 8, !tbaa !31
  %359 = shl i64 %353, 3
  %360 = getelementptr inbounds i8, ptr %299, i64 %359
  %361 = load <2 x i64>, ptr %360, align 1, !noalias !52
  %362 = shufflevector <2 x i64> %361, <2 x i64> poison, <2 x i32> <i32 1, i32 0>
  store <2 x i64> %362, ptr %360, align 1
  %363 = icmp sgt i64 %353, %338
  br i1 %363, label %351, label %.loopexit.i236, !llvm.loop !76

.loopexit.i236:                                   ; preds = %351, %357, %.preheader4.i235
  %364 = add nsw i64 %346, 1
  %365 = icmp eq i64 %364, %343
  br i1 %365, label %.preheader2.i238, label %.preheader4.i235, !llvm.loop !77

.loopexit3.i229:                                  ; preds = %391, %.preheader5.i228
  %366 = phi i64 [ %340, %.preheader5.i228 ], [ %392, %391 ]
  %367 = icmp slt i64 %340, %366
  br i1 %367, label %.preheader.i232, label %.loopexit1.i230

.preheader2.i238:                                 ; preds = %.loopexit.i236, %391
  %368 = phi i64 [ %393, %391 ], [ %338, %.loopexit.i236 ]
  %369 = phi i64 [ %392, %391 ], [ %340, %.loopexit.i236 ]
  %370 = getelementptr inbounds i64, ptr %295, i64 %368
  %371 = load i64, ptr %370, align 8, !tbaa !31
  %372 = shl i64 %368, 3
  %373 = getelementptr inbounds i8, ptr %299, i64 %372
  %374 = load i64, ptr %373, align 1, !noalias !78
  %375 = icmp sgt i64 %369, %340
  br i1 %375, label %376, label %386

376:                                              ; preds = %.preheader2.i238
  %377 = add nsw i64 %369, -1
  %378 = getelementptr inbounds i64, ptr %295, i64 %377
  %379 = load i64, ptr %378, align 8, !tbaa !31
  %380 = icmp eq i64 %379, %371
  br i1 %380, label %381, label %386

381:                                              ; preds = %376
  %382 = shl i64 %377, 3
  %383 = getelementptr inbounds i8, ptr %299, i64 %382
  %384 = load i64, ptr %383, align 1, !noalias !81
  %385 = add i64 %384, %374
  store i64 %385, ptr %383, align 1
  br label %391

386:                                              ; preds = %376, %.preheader2.i238
  %387 = getelementptr inbounds i64, ptr %295, i64 %369
  store i64 %371, ptr %387, align 8, !tbaa !31
  %388 = shl i64 %369, 3
  %389 = getelementptr inbounds i8, ptr %299, i64 %388
  store i64 %374, ptr %389, align 1
  %390 = add i64 %369, 1
  br label %391

391:                                              ; preds = %386, %381
  %392 = phi i64 [ %390, %386 ], [ %369, %381 ]
  %393 = add nsw i64 %368, 1
  %394 = icmp eq i64 %393, %343
  br i1 %394, label %.loopexit3.i229, label %.preheader2.i238, !llvm.loop !84

.preheader.i232:                                  ; preds = %.loopexit3.i229, %408
  %395 = phi i64 [ %410, %408 ], [ %340, %.loopexit3.i229 ]
  %396 = phi i64 [ %409, %408 ], [ %340, %.loopexit3.i229 ]
  %397 = shl i64 %395, 3
  %398 = getelementptr inbounds i8, ptr %299, i64 %397
  %399 = load i64, ptr %398, align 1, !noalias !85
  %400 = icmp eq i64 %399, 0
  br i1 %400, label %408, label %401

401:                                              ; preds = %.preheader.i232
  %402 = getelementptr inbounds i64, ptr %295, i64 %395
  %403 = load i64, ptr %402, align 8, !tbaa !31
  %404 = getelementptr inbounds i64, ptr %295, i64 %396
  store i64 %403, ptr %404, align 8, !tbaa !31
  %405 = shl i64 %396, 3
  %406 = getelementptr inbounds i8, ptr %299, i64 %405
  store i64 %399, ptr %406, align 1
  %407 = add i64 %396, 1
  br label %408

408:                                              ; preds = %401, %.preheader.i232
  %409 = phi i64 [ %407, %401 ], [ %396, %.preheader.i232 ]
  %410 = add nsw i64 %395, 1
  %411 = icmp eq i64 %410, %366
  br i1 %411, label %.loopexit1.i230, label %.preheader.i232, !llvm.loop !88

buchar_sparsematrix_finalize.specialized.2.exit:  ; preds = %buchar_sparsematrix_finalize.specialized.1.exit, %333
  store ptr %254, ptr @__bucle.src.14.integer_matrix, align 8
  store i64 2, ptr %12, align 8
  %412 = call noundef nonnull align 8 dereferenceable(48) ptr @buchar_dynarray_new_shaped(i64 1, i64 8, ptr nonnull %12)
  %413 = load ptr, ptr %412, align 8, !tbaa !89
  %414 = getelementptr inbounds nuw i8, ptr %412, i64 24
  store i64 2, ptr %413, align 4
  %415 = load ptr, ptr %412, align 8, !tbaa !89
  %416 = load i64, ptr %414, align 8, !tbaa !90
  %417 = getelementptr inbounds i8, ptr %415, i64 %416
  store i64 3, ptr %417, align 4
  store ptr %412, ptr @__bucle.src.14.integer_vector, align 8
  store i64 2, ptr %13, align 8
  %418 = call noundef nonnull align 8 dereferenceable(48) ptr @buchar_dynarray_new_shaped(i64 1, i64 16, ptr nonnull %13)
  %419 = load ptr, ptr %418, align 8, !tbaa !89
  %420 = getelementptr inbounds nuw i8, ptr %418, i64 24
  store <2 x double> splat (double 1.000000e+00), ptr %419, align 8
  %421 = load ptr, ptr %418, align 8, !tbaa !89
  %422 = load i64, ptr %420, align 8, !tbaa !90
  %423 = getelementptr inbounds i8, ptr %421, i64 %422
  store <2 x double> <double 2.000000e+00, double 0.000000e+00>, ptr %423, align 8
  store ptr %418, ptr @__bucle.src.14.complex_vector, align 8
  %424 = load ptr, ptr @__bucle.src.14.complex_matrix, align 8
  %425 = load ptr, ptr @__bucle.src.14.integer_vector, align 8
  %426 = getelementptr inbounds nuw i8, ptr %424, i64 32
  %427 = load i64, ptr %426, align 4
  %428 = getelementptr inbounds nuw i8, ptr %425, i64 40
  %429 = load i64, ptr %428, align 8, !tbaa !90
  %.not = icmp eq i64 %429, %427
  br i1 %.not, label %linalg.extent.ok1, label %linalg.extent.err0

linalg.extent.err0:                               ; preds = %buchar_sparsematrix_finalize.specialized.2.exit
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.532, ptr nonnull @.str.lit.209, i64 %427, i64 %429)
  unreachable

linalg.extent.ok1:                                ; preds = %buchar_sparsematrix_finalize.specialized.2.exit
  %430 = getelementptr inbounds nuw i8, ptr %424, i64 24
  %431 = load i64, ptr %430, align 4
  store i64 %431, ptr %14, align 8
  %432 = call noundef nonnull align 8 dereferenceable(48) ptr @buchar_dynarray_new_shaped(i64 1, i64 16, ptr nonnull %14)
  %433 = load ptr, ptr %432, align 8, !tbaa !89
  %434 = load ptr, ptr %424, align 8
  %435 = getelementptr inbounds nuw i8, ptr %424, i64 8
  %436 = load ptr, ptr %435, align 8
  %437 = getelementptr inbounds nuw i8, ptr %424, i64 16
  %438 = load ptr, ptr %437, align 8
  %439 = load ptr, ptr %425, align 8, !tbaa !89
  tail call void @llvm.experimental.noalias.scope.decl(metadata !92)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !95)
  %440 = icmp sgt i64 %431, 0
  br i1 %440, label %441, label %buchar_linalg_spmv_c128.exit

441:                                              ; preds = %linalg.extent.ok1
  %442 = load i64, ptr %434, align 8, !tbaa !31, !alias.scope !92, !noalias !95
  br label %443

443:                                              ; preds = %.loopexit.i244, %441
  %444 = phi i64 [ %448, %.loopexit.i244 ], [ %442, %441 ]
  %445 = phi i64 [ %446, %.loopexit.i244 ], [ 0, %441 ]
  %446 = add nuw nsw i64 %445, 1
  %447 = getelementptr inbounds nuw i64, ptr %434, i64 %446
  %448 = load i64, ptr %447, align 8, !tbaa !31, !alias.scope !92, !noalias !95
  %449 = icmp slt i64 %444, %448
  br i1 %449, label %.preheader.i246, label %.loopexit.i244

.loopexit.i244:                                   ; preds = %.preheader.i246, %443
  %450 = phi <2 x double> [ zeroinitializer, %443 ], [ %470, %.preheader.i246 ]
  %451 = getelementptr inbounds nuw { double, double }, ptr %433, i64 %445
  store <2 x double> %450, ptr %451, align 8, !tbaa !97, !noalias !99
  %452 = icmp eq i64 %446, %431
  br i1 %452, label %buchar_linalg_spmv_c128.exit, label %443, !llvm.loop !100

.preheader.i246:                                  ; preds = %443, %.preheader.i246
  %453 = phi i64 [ %471, %.preheader.i246 ], [ %444, %443 ]
  %454 = phi <2 x double> [ %470, %.preheader.i246 ], [ zeroinitializer, %443 ]
  %455 = getelementptr inbounds { double, double }, ptr %438, i64 %453
  %456 = load <2 x double>, ptr %455, align 8, !tbaa !97, !noalias !99
  %457 = getelementptr inbounds i64, ptr %436, i64 %453
  %458 = load i64, ptr %457, align 8, !tbaa !31, !alias.scope !95, !noalias !92
  %459 = getelementptr inbounds i64, ptr %439, i64 %458
  %460 = load i64, ptr %459, align 8, !tbaa !31, !noalias !101
  %461 = sitofp i64 %460 to double
  %462 = insertelement <2 x double> poison, double %461, i64 0
  %463 = shufflevector <2 x double> %462, <2 x double> poison, <2 x i32> zeroinitializer
  %464 = fmul <2 x double> %456, %463
  %465 = fmul <2 x double> %456, zeroinitializer
  %466 = shufflevector <2 x double> %465, <2 x double> poison, <2 x i32> <i32 1, i32 0>
  %467 = fsub <2 x double> %464, %466
  %468 = fadd <2 x double> %466, %464
  %469 = shufflevector <2 x double> %467, <2 x double> %468, <2 x i32> <i32 0, i32 3>
  %470 = fadd <2 x double> %454, %469
  %471 = add nsw i64 %453, 1
  %472 = icmp eq i64 %471, %448
  br i1 %472, label %.loopexit.i244, label %.preheader.i246, !llvm.loop !104

buchar_linalg_spmv_c128.exit:                     ; preds = %.loopexit.i244, %linalg.extent.ok1
  store ptr %432, ptr @__bucle.src.15.complex_product, align 8
  %473 = load ptr, ptr @__bucle.src.14.integer_matrix, align 8
  %474 = load ptr, ptr @__bucle.src.14.complex_vector, align 8
  %475 = getelementptr inbounds nuw i8, ptr %473, i64 32
  %476 = load i64, ptr %475, align 4
  %477 = getelementptr inbounds nuw i8, ptr %474, i64 40
  %478 = load i64, ptr %477, align 8, !tbaa !90
  %.not120 = icmp eq i64 %478, %476
  br i1 %.not120, label %linalg.extent.ok3, label %linalg.extent.err2

linalg.extent.err2:                               ; preds = %buchar_linalg_spmv_c128.exit
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.532, ptr nonnull @.str.lit.209, i64 %476, i64 %478)
  unreachable

linalg.extent.ok3:                                ; preds = %buchar_linalg_spmv_c128.exit
  %479 = getelementptr inbounds nuw i8, ptr %473, i64 24
  %480 = load i64, ptr %479, align 4
  store i64 %480, ptr %15, align 8
  %481 = call noundef nonnull align 8 dereferenceable(48) ptr @buchar_dynarray_new_shaped(i64 1, i64 16, ptr nonnull %15)
  %482 = load ptr, ptr %481, align 8, !tbaa !89
  %483 = load ptr, ptr %473, align 8
  %484 = getelementptr inbounds nuw i8, ptr %473, i64 8
  %485 = load ptr, ptr %484, align 8
  %486 = getelementptr inbounds nuw i8, ptr %473, i64 16
  %487 = load ptr, ptr %486, align 8
  %488 = load ptr, ptr %474, align 8, !tbaa !89
  tail call void @llvm.experimental.noalias.scope.decl(metadata !105)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !108)
  %489 = icmp sgt i64 %480, 0
  br i1 %489, label %490, label %buchar_linalg_spmv_c128.exit253

490:                                              ; preds = %linalg.extent.ok3
  %491 = load i64, ptr %483, align 8, !tbaa !31, !alias.scope !105, !noalias !108
  br label %492

492:                                              ; preds = %.loopexit.i248, %490
  %493 = phi i64 [ %497, %.loopexit.i248 ], [ %491, %490 ]
  %494 = phi i64 [ %495, %.loopexit.i248 ], [ 0, %490 ]
  %495 = add nuw nsw i64 %494, 1
  %496 = getelementptr inbounds nuw i64, ptr %483, i64 %495
  %497 = load i64, ptr %496, align 8, !tbaa !31, !alias.scope !105, !noalias !108
  %498 = icmp slt i64 %493, %497
  br i1 %498, label %.preheader.i251, label %.loopexit.i248

.loopexit.i248:                                   ; preds = %.preheader.i251, %492
  %499 = phi <2 x double> [ zeroinitializer, %492 ], [ %524, %.preheader.i251 ]
  %500 = getelementptr inbounds nuw { double, double }, ptr %482, i64 %494
  store <2 x double> %499, ptr %500, align 8, !tbaa !97, !noalias !110
  %501 = icmp eq i64 %495, %480
  br i1 %501, label %buchar_linalg_spmv_c128.exit253, label %492, !llvm.loop !100

.preheader.i251:                                  ; preds = %492, %.preheader.i251
  %502 = phi i64 [ %525, %.preheader.i251 ], [ %493, %492 ]
  %503 = phi <2 x double> [ %524, %.preheader.i251 ], [ zeroinitializer, %492 ]
  %504 = getelementptr inbounds i64, ptr %487, i64 %502
  %505 = load i64, ptr %504, align 8, !tbaa !31, !noalias !111
  %506 = sitofp i64 %505 to double
  %507 = insertelement <2 x double> <double poison, double 0.000000e+00>, double %506, i64 0
  %508 = getelementptr inbounds i64, ptr %485, i64 %502
  %509 = load i64, ptr %508, align 8, !tbaa !31, !alias.scope !108, !noalias !105
  %510 = getelementptr inbounds { double, double }, ptr %488, i64 %509
  %511 = load double, ptr %510, align 8, !tbaa !97, !noalias !110
  %512 = getelementptr inbounds nuw i8, ptr %510, i64 8
  %513 = load double, ptr %512, align 8, !tbaa !97, !noalias !110
  %514 = insertelement <2 x double> poison, double %511, i64 0
  %515 = shufflevector <2 x double> %514, <2 x double> poison, <2 x i32> zeroinitializer
  %516 = fmul <2 x double> %507, %515
  %517 = insertelement <2 x double> poison, double %513, i64 0
  %518 = shufflevector <2 x double> %507, <2 x double> poison, <2 x i32> <i32 1, i32 0>
  %519 = shufflevector <2 x double> %517, <2 x double> poison, <2 x i32> zeroinitializer
  %520 = fmul <2 x double> %518, %519
  %521 = fsub <2 x double> %516, %520
  %522 = fadd <2 x double> %516, %520
  %523 = shufflevector <2 x double> %521, <2 x double> %522, <2 x i32> <i32 0, i32 3>
  %524 = fadd <2 x double> %503, %523
  %525 = add nsw i64 %502, 1
  %526 = icmp eq i64 %525, %497
  br i1 %526, label %.loopexit.i248, label %.preheader.i251, !llvm.loop !104

buchar_linalg_spmv_c128.exit253:                  ; preds = %.loopexit.i248, %linalg.extent.ok3
  store ptr %481, ptr @__bucle.src.13.mixed_product, align 8
  %527 = load ptr, ptr @__bucle.src.15.complex_product, align 8, !tbaa !89, !nonnull !52, !dereferenceable !114, !align !115, !noundef !52
  %528 = getelementptr inbounds nuw i8, ptr %527, i64 40
  %529 = load i64, ptr %528, align 8, !tbaa !90
  %530 = icmp sgt i64 %529, 0
  br i1 %530, label %buchar_dynarray_addr1.exit, label %531

531:                                              ; preds = %buchar_linalg_spmv_c128.exit253
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 0, i64 noundef %529)
  unreachable

buchar_dynarray_addr1.exit:                       ; preds = %buchar_linalg_spmv_c128.exit253
  %532 = load ptr, ptr %527, align 8, !tbaa !89
  %.unpack = load double, ptr %532, align 8
  %.elt121 = getelementptr inbounds nuw i8, ptr %532, i64 8
  %.unpack122 = load double, ptr %.elt121, align 8
  %533 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.43, double noundef %.unpack) #31
  %534 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.44, double noundef %.unpack122) #31
  %putchar.i = tail call i32 @putchar(i32 105)
  %putchar.i254 = tail call i32 @putchar(i32 10)
  %535 = load ptr, ptr @__bucle.src.15.complex_product, align 8, !tbaa !89, !nonnull !52, !dereferenceable !114, !align !115, !noundef !52
  %536 = getelementptr inbounds nuw i8, ptr %535, i64 40
  %537 = load i64, ptr %536, align 8, !tbaa !90
  %538 = icmp sgt i64 %537, 1
  br i1 %538, label %buchar_dynarray_addr1.exit255, label %539

539:                                              ; preds = %buchar_dynarray_addr1.exit
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 1, i64 noundef %537)
  unreachable

buchar_dynarray_addr1.exit255:                    ; preds = %buchar_dynarray_addr1.exit
  %540 = load ptr, ptr %535, align 8, !tbaa !89
  %541 = getelementptr inbounds nuw i8, ptr %535, i64 24
  %542 = load i64, ptr %541, align 8, !tbaa !90
  %543 = getelementptr inbounds i8, ptr %540, i64 %542
  %.unpack125 = load double, ptr %543, align 8
  %.elt126 = getelementptr inbounds nuw i8, ptr %543, i64 8
  %.unpack127 = load double, ptr %.elt126, align 8
  %544 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.43, double noundef %.unpack125) #31
  %545 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.44, double noundef %.unpack127) #31
  %putchar.i256 = tail call i32 @putchar(i32 105)
  %putchar.i257 = tail call i32 @putchar(i32 10)
  %546 = load ptr, ptr @__bucle.src.13.mixed_product, align 8, !tbaa !89, !nonnull !52, !dereferenceable !114, !align !115, !noundef !52
  %547 = getelementptr inbounds nuw i8, ptr %546, i64 40
  %548 = load i64, ptr %547, align 8, !tbaa !90
  %549 = icmp sgt i64 %548, 0
  br i1 %549, label %buchar_dynarray_addr1.exit258, label %550

550:                                              ; preds = %buchar_dynarray_addr1.exit255
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 0, i64 noundef %548)
  unreachable

buchar_dynarray_addr1.exit258:                    ; preds = %buchar_dynarray_addr1.exit255
  %551 = load ptr, ptr %546, align 8, !tbaa !89
  %.unpack130 = load double, ptr %551, align 8
  %.elt131 = getelementptr inbounds nuw i8, ptr %551, i64 8
  %.unpack132 = load double, ptr %.elt131, align 8
  %552 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.43, double noundef %.unpack130) #31
  %553 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.44, double noundef %.unpack132) #31
  %putchar.i259 = tail call i32 @putchar(i32 105)
  %putchar.i260 = tail call i32 @putchar(i32 10)
  %554 = load ptr, ptr @__bucle.src.13.mixed_product, align 8, !tbaa !89, !nonnull !52, !dereferenceable !114, !align !115, !noundef !52
  %555 = getelementptr inbounds nuw i8, ptr %554, i64 40
  %556 = load i64, ptr %555, align 8, !tbaa !90
  %557 = icmp sgt i64 %556, 1
  br i1 %557, label %buchar_dynarray_addr1.exit261, label %558

558:                                              ; preds = %buchar_dynarray_addr1.exit258
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 1, i64 noundef %556)
  unreachable

buchar_dynarray_addr1.exit261:                    ; preds = %buchar_dynarray_addr1.exit258
  %559 = load ptr, ptr %554, align 8, !tbaa !89
  %560 = getelementptr inbounds nuw i8, ptr %554, i64 24
  %561 = load i64, ptr %560, align 8, !tbaa !90
  %562 = getelementptr inbounds i8, ptr %559, i64 %561
  %.unpack135 = load double, ptr %562, align 8
  %.elt136 = getelementptr inbounds nuw i8, ptr %562, i64 8
  %.unpack137 = load double, ptr %.elt136, align 8
  %563 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.43, double noundef %.unpack135) #31
  %564 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.44, double noundef %.unpack137) #31
  %putchar.i262 = tail call i32 @putchar(i32 105)
  %putchar.i263 = tail call i32 @putchar(i32 10)
  %565 = load ptr, ptr @__bucle.src.14.complex_matrix, align 8
  %566 = load ptr, ptr @__bucle.src.14.integer_matrix, align 8
  %567 = getelementptr inbounds nuw i8, ptr %565, i64 24
  %568 = load i64, ptr %567, align 4
  %569 = getelementptr inbounds nuw i8, ptr %565, i64 32
  %570 = load i64, ptr %569, align 4
  %571 = getelementptr inbounds nuw i8, ptr %566, i64 24
  %572 = load i64, ptr %571, align 4
  %.not140 = icmp eq i64 %572, %568
  br i1 %.not140, label %linalg.extent.ok5, label %linalg.extent.err4

linalg.extent.err4:                               ; preds = %buchar_dynarray_addr1.exit261
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.314, ptr nonnull @.str.lit.387, i64 %568, i64 %572)
  unreachable

linalg.extent.ok5:                                ; preds = %buchar_dynarray_addr1.exit261
  %573 = getelementptr inbounds nuw i8, ptr %566, i64 32
  %574 = load i64, ptr %573, align 4
  %.not141 = icmp eq i64 %574, %570
  br i1 %.not141, label %linalg.extent.ok7, label %linalg.extent.err6

linalg.extent.err6:                               ; preds = %linalg.extent.ok5
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.314, ptr nonnull @.str.lit.338, i64 %570, i64 %574)
  unreachable

linalg.extent.ok7:                                ; preds = %linalg.extent.ok5
  %575 = load ptr, ptr %565, align 8
  %576 = getelementptr inbounds nuw i8, ptr %565, i64 8
  %577 = load ptr, ptr %576, align 8
  %578 = getelementptr inbounds nuw i8, ptr %565, i64 16
  %579 = load ptr, ptr %578, align 8
  %580 = load ptr, ptr %566, align 8
  %581 = getelementptr inbounds nuw i8, ptr %566, i64 8
  %582 = load ptr, ptr %581, align 8
  %583 = getelementptr inbounds nuw i8, ptr %566, i64 16
  %584 = load ptr, ptr %583, align 8
  call void @buchar_linalg_spadd_c128(ptr nonnull %16, ptr nonnull %17, ptr nonnull %18, ptr nonnull %19, ptr nonnull %20, ptr %575, ptr %577, ptr %579, i64 2, ptr %580, ptr %582, ptr %584, i64 0, double 1.000000e+00, i64 %568)
  %585 = load i32, ptr %16, align 8
  %.not142 = icmp eq i32 %585, 0
  br i1 %.not142, label %linalg.status.ok9, label %linalg.status.err8

linalg.status.err8:                               ; preds = %linalg.extent.ok7
  %586 = getelementptr inbounds nuw i8, ptr %16, i64 8
  %587 = load i64, ptr %586, align 8
  tail call void @buchar_linalg_status_error(ptr nonnull @.str.lit.314, i32 %585, i64 %587)
  unreachable

linalg.status.ok9:                                ; preds = %linalg.extent.ok7
  %588 = load ptr, ptr %17, align 8
  %589 = load ptr, ptr %18, align 8
  %590 = load ptr, ptr %19, align 8
  %591 = load i64, ptr %20, align 8
  %592 = tail call ptr @buchar_sparsematrix_adopt(ptr %588, ptr %589, ptr %590, i64 %568, i64 %570, i64 %591, i64 16)
  store ptr %592, ptr @__bucle.src.5.added, align 8
  %593 = load ptr, ptr @__bucle.src.14.complex_matrix, align 8
  %594 = load ptr, ptr @__bucle.src.14.integer_matrix, align 8
  %595 = getelementptr inbounds nuw i8, ptr %593, i64 24
  %596 = load i64, ptr %595, align 4
  %597 = getelementptr inbounds nuw i8, ptr %593, i64 32
  %598 = load i64, ptr %597, align 4
  %599 = getelementptr inbounds nuw i8, ptr %594, i64 24
  %600 = load i64, ptr %599, align 4
  %.not143 = icmp eq i64 %600, %596
  br i1 %.not143, label %linalg.extent.ok11, label %linalg.extent.err10

linalg.extent.err10:                              ; preds = %linalg.status.ok9
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.366, ptr nonnull @.str.lit.387, i64 %596, i64 %600)
  unreachable

linalg.extent.ok11:                               ; preds = %linalg.status.ok9
  %601 = getelementptr inbounds nuw i8, ptr %594, i64 32
  %602 = load i64, ptr %601, align 4
  %.not144 = icmp eq i64 %602, %598
  br i1 %.not144, label %linalg.extent.ok13, label %linalg.extent.err12

linalg.extent.err12:                              ; preds = %linalg.extent.ok11
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.366, ptr nonnull @.str.lit.338, i64 %598, i64 %602)
  unreachable

linalg.extent.ok13:                               ; preds = %linalg.extent.ok11
  %603 = load ptr, ptr %593, align 8
  %604 = getelementptr inbounds nuw i8, ptr %593, i64 8
  %605 = load ptr, ptr %604, align 8
  %606 = getelementptr inbounds nuw i8, ptr %593, i64 16
  %607 = load ptr, ptr %606, align 8
  %608 = load ptr, ptr %594, align 8
  %609 = getelementptr inbounds nuw i8, ptr %594, i64 8
  %610 = load ptr, ptr %609, align 8
  %611 = getelementptr inbounds nuw i8, ptr %594, i64 16
  %612 = load ptr, ptr %611, align 8
  call void @buchar_linalg_spadd_c128(ptr nonnull %21, ptr nonnull %22, ptr nonnull %23, ptr nonnull %24, ptr nonnull %25, ptr %603, ptr %605, ptr %607, i64 2, ptr %608, ptr %610, ptr %612, i64 0, double -1.000000e+00, i64 %596)
  %613 = load i32, ptr %21, align 8
  %.not145 = icmp eq i32 %613, 0
  br i1 %.not145, label %linalg.status.ok15, label %linalg.status.err14

linalg.status.err14:                              ; preds = %linalg.extent.ok13
  %614 = getelementptr inbounds nuw i8, ptr %21, i64 8
  %615 = load i64, ptr %614, align 8
  tail call void @buchar_linalg_status_error(ptr nonnull @.str.lit.366, i32 %613, i64 %615)
  unreachable

linalg.status.ok15:                               ; preds = %linalg.extent.ok13
  %616 = load ptr, ptr %22, align 8
  %617 = load ptr, ptr %23, align 8
  %618 = load ptr, ptr %24, align 8
  %619 = load i64, ptr %25, align 8
  %620 = tail call ptr @buchar_sparsematrix_adopt(ptr %616, ptr %617, ptr %618, i64 %596, i64 %598, i64 %619, i64 16)
  store ptr %620, ptr @__bucle.src.10.subtracted, align 8
  %621 = load ptr, ptr @__bucle.src.14.complex_matrix, align 8
  %622 = load ptr, ptr @__bucle.src.14.integer_matrix, align 8
  %623 = getelementptr inbounds nuw i8, ptr %621, i64 24
  %624 = load i64, ptr %623, align 4
  %625 = getelementptr inbounds nuw i8, ptr %622, i64 32
  %626 = load i64, ptr %625, align 4
  %627 = getelementptr inbounds nuw i8, ptr %621, i64 32
  %628 = load i64, ptr %627, align 4
  %629 = getelementptr inbounds nuw i8, ptr %622, i64 24
  %630 = load i64, ptr %629, align 4
  %.not146 = icmp eq i64 %630, %628
  br i1 %.not146, label %linalg.extent.ok17, label %linalg.extent.err16

linalg.extent.err16:                              ; preds = %linalg.status.ok15
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.532, ptr nonnull @.str.lit.387, i64 %628, i64 %630)
  unreachable

linalg.extent.ok17:                               ; preds = %linalg.status.ok15
  %631 = load ptr, ptr %621, align 8
  %632 = getelementptr inbounds nuw i8, ptr %621, i64 8
  %633 = load ptr, ptr %632, align 8
  %634 = getelementptr inbounds nuw i8, ptr %621, i64 16
  %635 = load ptr, ptr %634, align 8
  %636 = load ptr, ptr %622, align 8
  %637 = getelementptr inbounds nuw i8, ptr %622, i64 8
  %638 = load ptr, ptr %637, align 8
  %639 = getelementptr inbounds nuw i8, ptr %622, i64 16
  %640 = load ptr, ptr %639, align 8
  call void @buchar_linalg_spmm_c128(ptr nonnull %26, ptr nonnull %27, ptr nonnull %28, ptr nonnull %29, ptr nonnull %30, ptr %631, ptr %633, ptr %635, i64 2, ptr %636, ptr %638, ptr %640, i64 0, i64 %624, i64 %626)
  %641 = load i32, ptr %26, align 8
  %.not147 = icmp eq i32 %641, 0
  br i1 %.not147, label %linalg.status.ok19, label %linalg.status.err18

linalg.status.err18:                              ; preds = %linalg.extent.ok17
  %642 = getelementptr inbounds nuw i8, ptr %26, i64 8
  %643 = load i64, ptr %642, align 8
  tail call void @buchar_linalg_status_error(ptr nonnull @.str.lit.532, i32 %641, i64 %643)
  unreachable

linalg.status.ok19:                               ; preds = %linalg.extent.ok17
  %644 = load ptr, ptr %27, align 8
  %645 = load ptr, ptr %28, align 8
  %646 = load ptr, ptr %29, align 8
  %647 = load i64, ptr %30, align 8
  %648 = tail call ptr @buchar_sparsematrix_adopt(ptr %644, ptr %645, ptr %646, i64 %624, i64 %626, i64 %647, i64 16)
  store ptr %648, ptr @__bucle.src.10.multiplied, align 8
  %649 = load ptr, ptr @__bucle.src.5.added, align 8
  %650 = getelementptr inbounds nuw i8, ptr %649, i64 48
  %651 = load i64, ptr %650, align 8, !tbaa !116
  %652 = getelementptr inbounds nuw i8, ptr %649, i64 24
  %653 = load i64, ptr %652, align 8, !tbaa !117
  %654 = icmp slt i64 %653, 1
  br i1 %654, label %659, label %655

655:                                              ; preds = %linalg.status.ok19
  %656 = getelementptr inbounds nuw i8, ptr %649, i64 32
  %657 = load i64, ptr %656, align 8, !tbaa !118
  %658 = icmp sgt i64 %657, 0
  br i1 %658, label %660, label %659

659:                                              ; preds = %655, %linalg.status.ok19
  tail call void @buchar_sparse_index_error(i64 noundef 0, i64 noundef 0) #31
  unreachable

660:                                              ; preds = %655
  %661 = load ptr, ptr %649, align 8, !tbaa !34
  %662 = load i64, ptr %661, align 8, !tbaa !31
  %663 = getelementptr i8, ptr %661, i64 8
  %664 = load i64, ptr %663, align 8, !tbaa !31
  %665 = getelementptr inbounds nuw i8, ptr %649, i64 8
  br label %666

666:                                              ; preds = %670, %660
  %667 = phi i64 [ %664, %660 ], [ %680, %670 ]
  %668 = phi i64 [ %662, %660 ], [ %681, %670 ]
  %669 = icmp slt i64 %668, %667
  br i1 %669, label %670, label %.loopexit.i265

670:                                              ; preds = %666
  %671 = sub i64 %667, %668
  %672 = sdiv i64 %671, 2
  %673 = add i64 %672, %668
  %674 = load ptr, ptr %665, align 8, !tbaa !49
  %675 = getelementptr inbounds i64, ptr %674, i64 %673
  %676 = load i64, ptr %675, align 8, !tbaa !31
  %677 = icmp eq i64 %676, 0
  %678 = icmp slt i64 %676, 0
  %679 = add i64 %673, 1
  %680 = select i1 %678, i64 %667, i64 %673
  %681 = select i1 %678, i64 %679, i64 %668
  br i1 %677, label %682, label %666, !llvm.loop !119

682:                                              ; preds = %670
  %683 = icmp sgt i64 %673, -1
  br i1 %683, label %684, label %.loopexit.i265

684:                                              ; preds = %682
  %685 = getelementptr inbounds nuw i8, ptr %649, i64 16
  %686 = load ptr, ptr %685, align 8, !tbaa !50
  %687 = mul i64 %673, %651
  %688 = getelementptr inbounds i8, ptr %686, i64 %687
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %31, ptr align 1 %688, i64 %651, i1 false)
  br label %buchar_sparsematrix_get.exit

.loopexit.i265:                                   ; preds = %666, %682
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %31, i8 0, i64 %651, i1 false)
  br label %buchar_sparsematrix_get.exit

buchar_sparsematrix_get.exit:                     ; preds = %684, %.loopexit.i265
  %.0..0..0..fca.0.load86 = load double, ptr %31, align 8
  %.8..8..8..fca.1.gep88.sroa_idx = getelementptr inbounds nuw i8, ptr %31, i64 8
  %.8..8..8..fca.1.load89 = load double, ptr %.8..8..8..fca.1.gep88.sroa_idx, align 8
  %689 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.43, double noundef %.0..0..0..fca.0.load86) #31
  %690 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.44, double noundef %.8..8..8..fca.1.load89) #31
  %putchar.i266 = tail call i32 @putchar(i32 105)
  %putchar.i267 = tail call i32 @putchar(i32 10)
  %691 = load ptr, ptr @__bucle.src.5.added, align 8
  %692 = getelementptr inbounds nuw i8, ptr %691, i64 48
  %693 = load i64, ptr %692, align 8, !tbaa !116
  %694 = getelementptr inbounds nuw i8, ptr %691, i64 24
  %695 = load i64, ptr %694, align 8, !tbaa !117
  %696 = icmp slt i64 %695, 2
  br i1 %696, label %701, label %697

697:                                              ; preds = %buchar_sparsematrix_get.exit
  %698 = getelementptr inbounds nuw i8, ptr %691, i64 32
  %699 = load i64, ptr %698, align 8, !tbaa !118
  %700 = icmp sgt i64 %699, 0
  br i1 %700, label %702, label %701

701:                                              ; preds = %697, %buchar_sparsematrix_get.exit
  tail call void @buchar_sparse_index_error(i64 noundef 1, i64 noundef 0) #31
  unreachable

702:                                              ; preds = %697
  %703 = load ptr, ptr %691, align 8, !tbaa !34
  %704 = getelementptr inbounds nuw i8, ptr %703, i64 8
  %705 = load i64, ptr %704, align 8, !tbaa !31
  %706 = getelementptr i8, ptr %703, i64 16
  %707 = load i64, ptr %706, align 8, !tbaa !31
  %708 = getelementptr inbounds nuw i8, ptr %691, i64 8
  br label %709

709:                                              ; preds = %713, %702
  %710 = phi i64 [ %707, %702 ], [ %723, %713 ]
  %711 = phi i64 [ %705, %702 ], [ %724, %713 ]
  %712 = icmp slt i64 %711, %710
  br i1 %712, label %713, label %.loopexit.i269

713:                                              ; preds = %709
  %714 = sub i64 %710, %711
  %715 = sdiv i64 %714, 2
  %716 = add i64 %715, %711
  %717 = load ptr, ptr %708, align 8, !tbaa !49
  %718 = getelementptr inbounds i64, ptr %717, i64 %716
  %719 = load i64, ptr %718, align 8, !tbaa !31
  %720 = icmp eq i64 %719, 0
  %721 = icmp slt i64 %719, 0
  %722 = add i64 %716, 1
  %723 = select i1 %721, i64 %710, i64 %716
  %724 = select i1 %721, i64 %722, i64 %711
  br i1 %720, label %725, label %709, !llvm.loop !119

725:                                              ; preds = %713
  %726 = icmp sgt i64 %716, -1
  br i1 %726, label %727, label %.loopexit.i269

727:                                              ; preds = %725
  %728 = getelementptr inbounds nuw i8, ptr %691, i64 16
  %729 = load ptr, ptr %728, align 8, !tbaa !50
  %730 = mul i64 %716, %693
  %731 = getelementptr inbounds i8, ptr %729, i64 %730
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %32, ptr align 1 %731, i64 %693, i1 false)
  br label %buchar_sparsematrix_get.exit270

.loopexit.i269:                                   ; preds = %709, %725
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %32, i8 0, i64 %693, i1 false)
  br label %buchar_sparsematrix_get.exit270

buchar_sparsematrix_get.exit270:                  ; preds = %727, %.loopexit.i269
  %.0..0..0..fca.0.load80 = load double, ptr %32, align 8
  %.8..8..8..fca.1.gep82.sroa_idx = getelementptr inbounds nuw i8, ptr %32, i64 8
  %.8..8..8..fca.1.load83 = load double, ptr %.8..8..8..fca.1.gep82.sroa_idx, align 8
  %732 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.43, double noundef %.0..0..0..fca.0.load80) #31
  %733 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.44, double noundef %.8..8..8..fca.1.load83) #31
  %putchar.i271 = tail call i32 @putchar(i32 105)
  %putchar.i272 = tail call i32 @putchar(i32 10)
  %734 = load ptr, ptr @__bucle.src.10.subtracted, align 8
  %735 = getelementptr inbounds nuw i8, ptr %734, i64 48
  %736 = load i64, ptr %735, align 8, !tbaa !116
  %737 = getelementptr inbounds nuw i8, ptr %734, i64 24
  %738 = load i64, ptr %737, align 8, !tbaa !117
  %739 = icmp slt i64 %738, 1
  br i1 %739, label %744, label %740

740:                                              ; preds = %buchar_sparsematrix_get.exit270
  %741 = getelementptr inbounds nuw i8, ptr %734, i64 32
  %742 = load i64, ptr %741, align 8, !tbaa !118
  %743 = icmp sgt i64 %742, 1
  br i1 %743, label %745, label %744

744:                                              ; preds = %740, %buchar_sparsematrix_get.exit270
  tail call void @buchar_sparse_index_error(i64 noundef 0, i64 noundef 1) #31
  unreachable

745:                                              ; preds = %740
  %746 = load ptr, ptr %734, align 8, !tbaa !34
  %747 = load i64, ptr %746, align 8, !tbaa !31
  %748 = getelementptr i8, ptr %746, i64 8
  %749 = load i64, ptr %748, align 8, !tbaa !31
  %750 = getelementptr inbounds nuw i8, ptr %734, i64 8
  br label %751

751:                                              ; preds = %755, %745
  %752 = phi i64 [ %749, %745 ], [ %765, %755 ]
  %753 = phi i64 [ %747, %745 ], [ %766, %755 ]
  %754 = icmp slt i64 %753, %752
  br i1 %754, label %755, label %.loopexit.i274

755:                                              ; preds = %751
  %756 = sub i64 %752, %753
  %757 = sdiv i64 %756, 2
  %758 = add i64 %757, %753
  %759 = load ptr, ptr %750, align 8, !tbaa !49
  %760 = getelementptr inbounds i64, ptr %759, i64 %758
  %761 = load i64, ptr %760, align 8, !tbaa !31
  %762 = icmp eq i64 %761, 1
  %763 = icmp slt i64 %761, 1
  %764 = add i64 %758, 1
  %765 = select i1 %763, i64 %752, i64 %758
  %766 = select i1 %763, i64 %764, i64 %753
  br i1 %762, label %767, label %751, !llvm.loop !119

767:                                              ; preds = %755
  %768 = icmp sgt i64 %758, -1
  br i1 %768, label %769, label %.loopexit.i274

769:                                              ; preds = %767
  %770 = getelementptr inbounds nuw i8, ptr %734, i64 16
  %771 = load ptr, ptr %770, align 8, !tbaa !50
  %772 = mul i64 %758, %736
  %773 = getelementptr inbounds i8, ptr %771, i64 %772
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %33, ptr align 1 %773, i64 %736, i1 false)
  br label %buchar_sparsematrix_get.exit275

.loopexit.i274:                                   ; preds = %751, %767
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %33, i8 0, i64 %736, i1 false)
  br label %buchar_sparsematrix_get.exit275

buchar_sparsematrix_get.exit275:                  ; preds = %769, %.loopexit.i274
  %.0..0..0..fca.0.load74 = load double, ptr %33, align 8
  %.8..8..8..fca.1.gep76.sroa_idx = getelementptr inbounds nuw i8, ptr %33, i64 8
  %.8..8..8..fca.1.load77 = load double, ptr %.8..8..8..fca.1.gep76.sroa_idx, align 8
  %774 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.43, double noundef %.0..0..0..fca.0.load74) #31
  %775 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.44, double noundef %.8..8..8..fca.1.load77) #31
  %putchar.i276 = tail call i32 @putchar(i32 105)
  %putchar.i277 = tail call i32 @putchar(i32 10)
  %776 = load ptr, ptr @__bucle.src.10.subtracted, align 8
  %777 = getelementptr inbounds nuw i8, ptr %776, i64 48
  %778 = load i64, ptr %777, align 8, !tbaa !116
  %779 = getelementptr inbounds nuw i8, ptr %776, i64 24
  %780 = load i64, ptr %779, align 8, !tbaa !117
  %781 = icmp slt i64 %780, 2
  br i1 %781, label %786, label %782

782:                                              ; preds = %buchar_sparsematrix_get.exit275
  %783 = getelementptr inbounds nuw i8, ptr %776, i64 32
  %784 = load i64, ptr %783, align 8, !tbaa !118
  %785 = icmp sgt i64 %784, 0
  br i1 %785, label %787, label %786

786:                                              ; preds = %782, %buchar_sparsematrix_get.exit275
  tail call void @buchar_sparse_index_error(i64 noundef 1, i64 noundef 0) #31
  unreachable

787:                                              ; preds = %782
  %788 = load ptr, ptr %776, align 8, !tbaa !34
  %789 = getelementptr inbounds nuw i8, ptr %788, i64 8
  %790 = load i64, ptr %789, align 8, !tbaa !31
  %791 = getelementptr i8, ptr %788, i64 16
  %792 = load i64, ptr %791, align 8, !tbaa !31
  %793 = getelementptr inbounds nuw i8, ptr %776, i64 8
  br label %794

794:                                              ; preds = %798, %787
  %795 = phi i64 [ %792, %787 ], [ %808, %798 ]
  %796 = phi i64 [ %790, %787 ], [ %809, %798 ]
  %797 = icmp slt i64 %796, %795
  br i1 %797, label %798, label %.loopexit.i279

798:                                              ; preds = %794
  %799 = sub i64 %795, %796
  %800 = sdiv i64 %799, 2
  %801 = add i64 %800, %796
  %802 = load ptr, ptr %793, align 8, !tbaa !49
  %803 = getelementptr inbounds i64, ptr %802, i64 %801
  %804 = load i64, ptr %803, align 8, !tbaa !31
  %805 = icmp eq i64 %804, 0
  %806 = icmp slt i64 %804, 0
  %807 = add i64 %801, 1
  %808 = select i1 %806, i64 %795, i64 %801
  %809 = select i1 %806, i64 %807, i64 %796
  br i1 %805, label %810, label %794, !llvm.loop !119

810:                                              ; preds = %798
  %811 = icmp sgt i64 %801, -1
  br i1 %811, label %812, label %.loopexit.i279

812:                                              ; preds = %810
  %813 = getelementptr inbounds nuw i8, ptr %776, i64 16
  %814 = load ptr, ptr %813, align 8, !tbaa !50
  %815 = mul i64 %801, %778
  %816 = getelementptr inbounds i8, ptr %814, i64 %815
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %34, ptr align 1 %816, i64 %778, i1 false)
  br label %buchar_sparsematrix_get.exit280

.loopexit.i279:                                   ; preds = %794, %810
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %34, i8 0, i64 %778, i1 false)
  br label %buchar_sparsematrix_get.exit280

buchar_sparsematrix_get.exit280:                  ; preds = %812, %.loopexit.i279
  %.0..0..0..fca.0.load68 = load double, ptr %34, align 8
  %.8..8..8..fca.1.gep70.sroa_idx = getelementptr inbounds nuw i8, ptr %34, i64 8
  %.8..8..8..fca.1.load71 = load double, ptr %.8..8..8..fca.1.gep70.sroa_idx, align 8
  %817 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.43, double noundef %.0..0..0..fca.0.load68) #31
  %818 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.44, double noundef %.8..8..8..fca.1.load71) #31
  %putchar.i281 = tail call i32 @putchar(i32 105)
  %putchar.i282 = tail call i32 @putchar(i32 10)
  %819 = load ptr, ptr @__bucle.src.10.multiplied, align 8
  %820 = getelementptr inbounds nuw i8, ptr %819, i64 48
  %821 = load i64, ptr %820, align 8, !tbaa !116
  %822 = getelementptr inbounds nuw i8, ptr %819, i64 24
  %823 = load i64, ptr %822, align 8, !tbaa !117
  %824 = icmp slt i64 %823, 1
  br i1 %824, label %829, label %825

825:                                              ; preds = %buchar_sparsematrix_get.exit280
  %826 = getelementptr inbounds nuw i8, ptr %819, i64 32
  %827 = load i64, ptr %826, align 8, !tbaa !118
  %828 = icmp sgt i64 %827, 0
  br i1 %828, label %830, label %829

829:                                              ; preds = %825, %buchar_sparsematrix_get.exit280
  tail call void @buchar_sparse_index_error(i64 noundef 0, i64 noundef 0) #31
  unreachable

830:                                              ; preds = %825
  %831 = load ptr, ptr %819, align 8, !tbaa !34
  %832 = load i64, ptr %831, align 8, !tbaa !31
  %833 = getelementptr i8, ptr %831, i64 8
  %834 = load i64, ptr %833, align 8, !tbaa !31
  %835 = getelementptr inbounds nuw i8, ptr %819, i64 8
  br label %836

836:                                              ; preds = %840, %830
  %837 = phi i64 [ %834, %830 ], [ %850, %840 ]
  %838 = phi i64 [ %832, %830 ], [ %851, %840 ]
  %839 = icmp slt i64 %838, %837
  br i1 %839, label %840, label %.loopexit.i284

840:                                              ; preds = %836
  %841 = sub i64 %837, %838
  %842 = sdiv i64 %841, 2
  %843 = add i64 %842, %838
  %844 = load ptr, ptr %835, align 8, !tbaa !49
  %845 = getelementptr inbounds i64, ptr %844, i64 %843
  %846 = load i64, ptr %845, align 8, !tbaa !31
  %847 = icmp eq i64 %846, 0
  %848 = icmp slt i64 %846, 0
  %849 = add i64 %843, 1
  %850 = select i1 %848, i64 %837, i64 %843
  %851 = select i1 %848, i64 %849, i64 %838
  br i1 %847, label %852, label %836, !llvm.loop !119

852:                                              ; preds = %840
  %853 = icmp sgt i64 %843, -1
  br i1 %853, label %854, label %.loopexit.i284

854:                                              ; preds = %852
  %855 = getelementptr inbounds nuw i8, ptr %819, i64 16
  %856 = load ptr, ptr %855, align 8, !tbaa !50
  %857 = mul i64 %843, %821
  %858 = getelementptr inbounds i8, ptr %856, i64 %857
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %35, ptr align 1 %858, i64 %821, i1 false)
  br label %buchar_sparsematrix_get.exit285

.loopexit.i284:                                   ; preds = %836, %852
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %35, i8 0, i64 %821, i1 false)
  br label %buchar_sparsematrix_get.exit285

buchar_sparsematrix_get.exit285:                  ; preds = %854, %.loopexit.i284
  %.0..0..0..fca.0.load62 = load double, ptr %35, align 8
  %.8..8..8..fca.1.gep64.sroa_idx = getelementptr inbounds nuw i8, ptr %35, i64 8
  %.8..8..8..fca.1.load65 = load double, ptr %.8..8..8..fca.1.gep64.sroa_idx, align 8
  %859 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.43, double noundef %.0..0..0..fca.0.load62) #31
  %860 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.44, double noundef %.8..8..8..fca.1.load65) #31
  %putchar.i286 = tail call i32 @putchar(i32 105)
  %putchar.i287 = tail call i32 @putchar(i32 10)
  %861 = load ptr, ptr @__bucle.src.10.multiplied, align 8
  %862 = getelementptr inbounds nuw i8, ptr %861, i64 48
  %863 = load i64, ptr %862, align 8, !tbaa !116
  %864 = getelementptr inbounds nuw i8, ptr %861, i64 24
  %865 = load i64, ptr %864, align 8, !tbaa !117
  %866 = icmp slt i64 %865, 1
  br i1 %866, label %871, label %867

867:                                              ; preds = %buchar_sparsematrix_get.exit285
  %868 = getelementptr inbounds nuw i8, ptr %861, i64 32
  %869 = load i64, ptr %868, align 8, !tbaa !118
  %870 = icmp sgt i64 %869, 1
  br i1 %870, label %872, label %871

871:                                              ; preds = %867, %buchar_sparsematrix_get.exit285
  tail call void @buchar_sparse_index_error(i64 noundef 0, i64 noundef 1) #31
  unreachable

872:                                              ; preds = %867
  %873 = load ptr, ptr %861, align 8, !tbaa !34
  %874 = load i64, ptr %873, align 8, !tbaa !31
  %875 = getelementptr i8, ptr %873, i64 8
  %876 = load i64, ptr %875, align 8, !tbaa !31
  %877 = getelementptr inbounds nuw i8, ptr %861, i64 8
  br label %878

878:                                              ; preds = %882, %872
  %879 = phi i64 [ %876, %872 ], [ %892, %882 ]
  %880 = phi i64 [ %874, %872 ], [ %893, %882 ]
  %881 = icmp slt i64 %880, %879
  br i1 %881, label %882, label %.loopexit.i289

882:                                              ; preds = %878
  %883 = sub i64 %879, %880
  %884 = sdiv i64 %883, 2
  %885 = add i64 %884, %880
  %886 = load ptr, ptr %877, align 8, !tbaa !49
  %887 = getelementptr inbounds i64, ptr %886, i64 %885
  %888 = load i64, ptr %887, align 8, !tbaa !31
  %889 = icmp eq i64 %888, 1
  %890 = icmp slt i64 %888, 1
  %891 = add i64 %885, 1
  %892 = select i1 %890, i64 %879, i64 %885
  %893 = select i1 %890, i64 %891, i64 %880
  br i1 %889, label %894, label %878, !llvm.loop !119

894:                                              ; preds = %882
  %895 = icmp sgt i64 %885, -1
  br i1 %895, label %896, label %.loopexit.i289

896:                                              ; preds = %894
  %897 = getelementptr inbounds nuw i8, ptr %861, i64 16
  %898 = load ptr, ptr %897, align 8, !tbaa !50
  %899 = mul i64 %885, %863
  %900 = getelementptr inbounds i8, ptr %898, i64 %899
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %36, ptr align 1 %900, i64 %863, i1 false)
  br label %buchar_sparsematrix_get.exit290

.loopexit.i289:                                   ; preds = %878, %894
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %36, i8 0, i64 %863, i1 false)
  br label %buchar_sparsematrix_get.exit290

buchar_sparsematrix_get.exit290:                  ; preds = %896, %.loopexit.i289
  %.0..0..0..fca.0.load56 = load double, ptr %36, align 8
  %.8..8..8..fca.1.gep58.sroa_idx = getelementptr inbounds nuw i8, ptr %36, i64 8
  %.8..8..8..fca.1.load59 = load double, ptr %.8..8..8..fca.1.gep58.sroa_idx, align 8
  %901 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.43, double noundef %.0..0..0..fca.0.load56) #31
  %902 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.44, double noundef %.8..8..8..fca.1.load59) #31
  %putchar.i291 = tail call i32 @putchar(i32 105)
  %putchar.i292 = tail call i32 @putchar(i32 10)
  %903 = load ptr, ptr @__bucle.src.10.multiplied, align 8
  %904 = getelementptr inbounds nuw i8, ptr %903, i64 48
  %905 = load i64, ptr %904, align 8, !tbaa !116
  %906 = getelementptr inbounds nuw i8, ptr %903, i64 24
  %907 = load i64, ptr %906, align 8, !tbaa !117
  %908 = icmp slt i64 %907, 2
  br i1 %908, label %913, label %909

909:                                              ; preds = %buchar_sparsematrix_get.exit290
  %910 = getelementptr inbounds nuw i8, ptr %903, i64 32
  %911 = load i64, ptr %910, align 8, !tbaa !118
  %912 = icmp sgt i64 %911, 0
  br i1 %912, label %914, label %913

913:                                              ; preds = %909, %buchar_sparsematrix_get.exit290
  tail call void @buchar_sparse_index_error(i64 noundef 1, i64 noundef 0) #31
  unreachable

914:                                              ; preds = %909
  %915 = load ptr, ptr %903, align 8, !tbaa !34
  %916 = getelementptr inbounds nuw i8, ptr %915, i64 8
  %917 = load i64, ptr %916, align 8, !tbaa !31
  %918 = getelementptr i8, ptr %915, i64 16
  %919 = load i64, ptr %918, align 8, !tbaa !31
  %920 = getelementptr inbounds nuw i8, ptr %903, i64 8
  br label %921

921:                                              ; preds = %925, %914
  %922 = phi i64 [ %919, %914 ], [ %935, %925 ]
  %923 = phi i64 [ %917, %914 ], [ %936, %925 ]
  %924 = icmp slt i64 %923, %922
  br i1 %924, label %925, label %.loopexit.i294

925:                                              ; preds = %921
  %926 = sub i64 %922, %923
  %927 = sdiv i64 %926, 2
  %928 = add i64 %927, %923
  %929 = load ptr, ptr %920, align 8, !tbaa !49
  %930 = getelementptr inbounds i64, ptr %929, i64 %928
  %931 = load i64, ptr %930, align 8, !tbaa !31
  %932 = icmp eq i64 %931, 0
  %933 = icmp slt i64 %931, 0
  %934 = add i64 %928, 1
  %935 = select i1 %933, i64 %922, i64 %928
  %936 = select i1 %933, i64 %934, i64 %923
  br i1 %932, label %937, label %921, !llvm.loop !119

937:                                              ; preds = %925
  %938 = icmp sgt i64 %928, -1
  br i1 %938, label %939, label %.loopexit.i294

939:                                              ; preds = %937
  %940 = getelementptr inbounds nuw i8, ptr %903, i64 16
  %941 = load ptr, ptr %940, align 8, !tbaa !50
  %942 = mul i64 %928, %905
  %943 = getelementptr inbounds i8, ptr %941, i64 %942
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %37, ptr align 1 %943, i64 %905, i1 false)
  br label %buchar_sparsematrix_get.exit295

.loopexit.i294:                                   ; preds = %921, %937
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %37, i8 0, i64 %905, i1 false)
  br label %buchar_sparsematrix_get.exit295

buchar_sparsematrix_get.exit295:                  ; preds = %939, %.loopexit.i294
  %.0..0..0..fca.0.load50 = load double, ptr %37, align 8
  %.8..8..8..fca.1.gep52.sroa_idx = getelementptr inbounds nuw i8, ptr %37, i64 8
  %.8..8..8..fca.1.load53 = load double, ptr %.8..8..8..fca.1.gep52.sroa_idx, align 8
  %944 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.43, double noundef %.0..0..0..fca.0.load50) #31
  %945 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.44, double noundef %.8..8..8..fca.1.load53) #31
  %putchar.i296 = tail call i32 @putchar(i32 105)
  %putchar.i297 = tail call i32 @putchar(i32 10)
  %946 = load ptr, ptr @__bucle.src.14.integer_matrix, align 8
  %947 = getelementptr inbounds nuw i8, ptr %946, i64 24
  %948 = load i64, ptr %947, align 4
  %949 = getelementptr inbounds nuw i8, ptr %946, i64 32
  %950 = load i64, ptr %949, align 4
  %951 = alloca { double, double }, align 16
  store <2 x double> <double 0.000000e+00, double 1.000000e+00>, ptr %951, align 16
  %952 = load ptr, ptr %946, align 8
  %953 = getelementptr inbounds nuw i8, ptr %946, i64 8
  %954 = load ptr, ptr %953, align 8
  %955 = getelementptr inbounds nuw i8, ptr %946, i64 16
  %956 = load ptr, ptr %955, align 8
  call void @buchar_linalg_spscale_c128(ptr nonnull %38, ptr nonnull %39, ptr nonnull %40, ptr nonnull %41, ptr nonnull %42, ptr %952, ptr %954, ptr %956, i64 0, ptr nonnull %951, i64 2, i64 %948)
  %957 = load i32, ptr %38, align 8
  %.not166 = icmp eq i32 %957, 0
  br i1 %.not166, label %linalg.status.ok21, label %linalg.status.err20

linalg.status.err20:                              ; preds = %buchar_sparsematrix_get.exit295
  %958 = getelementptr inbounds nuw i8, ptr %38, i64 8
  %959 = load i64, ptr %958, align 8
  tail call void @buchar_linalg_status_error(ptr nonnull @.str.lit.532, i32 %957, i64 %959)
  unreachable

linalg.status.ok21:                               ; preds = %buchar_sparsematrix_get.exit295
  %960 = load ptr, ptr %39, align 8
  %961 = load ptr, ptr %40, align 8
  %962 = load ptr, ptr %41, align 8
  %963 = load i64, ptr %42, align 8
  %964 = tail call ptr @buchar_sparsematrix_adopt(ptr %960, ptr %961, ptr %962, i64 %948, i64 %950, i64 %963, i64 16)
  store ptr %964, ptr @__bucle.src.6.scaled, align 8
  %965 = load ptr, ptr @__bucle.src.14.complex_matrix, align 8
  %966 = getelementptr inbounds nuw i8, ptr %965, i64 24
  %967 = load i64, ptr %966, align 4
  %968 = getelementptr inbounds nuw i8, ptr %965, i64 32
  %969 = load i64, ptr %968, align 4
  %970 = alloca { double, double }, align 16
  store <2 x double> splat (double 1.000000e+00), ptr %970, align 16
  %971 = load ptr, ptr %965, align 8
  %972 = getelementptr inbounds nuw i8, ptr %965, i64 8
  %973 = load ptr, ptr %972, align 8
  %974 = getelementptr inbounds nuw i8, ptr %965, i64 16
  %975 = load ptr, ptr %974, align 8
  call void @buchar_linalg_spdivide_c128(ptr nonnull %43, ptr nonnull %44, ptr nonnull %45, ptr nonnull %46, ptr nonnull %47, ptr %971, ptr %973, ptr %975, i64 2, ptr nonnull %970, i64 2, i64 %967)
  %976 = load i32, ptr %43, align 8
  %.not171 = icmp eq i32 %976, 0
  br i1 %.not171, label %linalg.status.ok23, label %linalg.status.err22

linalg.status.err22:                              ; preds = %linalg.status.ok21
  %977 = getelementptr inbounds nuw i8, ptr %43, i64 8
  %978 = load i64, ptr %977, align 8
  tail call void @buchar_linalg_status_error(ptr nonnull @.str.lit.573, i32 %976, i64 %978)
  unreachable

linalg.status.ok23:                               ; preds = %linalg.status.ok21
  %979 = load ptr, ptr %44, align 8
  %980 = load ptr, ptr %45, align 8
  %981 = load ptr, ptr %46, align 8
  %982 = load i64, ptr %47, align 8
  %983 = tail call ptr @buchar_sparsematrix_adopt(ptr %979, ptr %980, ptr %981, i64 %967, i64 %969, i64 %982, i64 16)
  store ptr %983, ptr @__bucle.src.7.divided, align 8
  %984 = load ptr, ptr @__bucle.src.6.scaled, align 8
  %985 = getelementptr inbounds nuw i8, ptr %984, i64 48
  %986 = load i64, ptr %985, align 8, !tbaa !116
  %987 = getelementptr inbounds nuw i8, ptr %984, i64 24
  %988 = load i64, ptr %987, align 8, !tbaa !117
  %989 = icmp slt i64 %988, 1
  br i1 %989, label %994, label %990

990:                                              ; preds = %linalg.status.ok23
  %991 = getelementptr inbounds nuw i8, ptr %984, i64 32
  %992 = load i64, ptr %991, align 8, !tbaa !118
  %993 = icmp sgt i64 %992, 0
  br i1 %993, label %995, label %994

994:                                              ; preds = %990, %linalg.status.ok23
  tail call void @buchar_sparse_index_error(i64 noundef 0, i64 noundef 0) #31
  unreachable

995:                                              ; preds = %990
  %996 = load ptr, ptr %984, align 8, !tbaa !34
  %997 = load i64, ptr %996, align 8, !tbaa !31
  %998 = getelementptr i8, ptr %996, i64 8
  %999 = load i64, ptr %998, align 8, !tbaa !31
  %1000 = getelementptr inbounds nuw i8, ptr %984, i64 8
  br label %1001

1001:                                             ; preds = %1005, %995
  %1002 = phi i64 [ %999, %995 ], [ %1015, %1005 ]
  %1003 = phi i64 [ %997, %995 ], [ %1016, %1005 ]
  %1004 = icmp slt i64 %1003, %1002
  br i1 %1004, label %1005, label %.loopexit.i299

1005:                                             ; preds = %1001
  %1006 = sub i64 %1002, %1003
  %1007 = sdiv i64 %1006, 2
  %1008 = add i64 %1007, %1003
  %1009 = load ptr, ptr %1000, align 8, !tbaa !49
  %1010 = getelementptr inbounds i64, ptr %1009, i64 %1008
  %1011 = load i64, ptr %1010, align 8, !tbaa !31
  %1012 = icmp eq i64 %1011, 0
  %1013 = icmp slt i64 %1011, 0
  %1014 = add i64 %1008, 1
  %1015 = select i1 %1013, i64 %1002, i64 %1008
  %1016 = select i1 %1013, i64 %1014, i64 %1003
  br i1 %1012, label %1017, label %1001, !llvm.loop !119

1017:                                             ; preds = %1005
  %1018 = icmp sgt i64 %1008, -1
  br i1 %1018, label %1019, label %.loopexit.i299

1019:                                             ; preds = %1017
  %1020 = getelementptr inbounds nuw i8, ptr %984, i64 16
  %1021 = load ptr, ptr %1020, align 8, !tbaa !50
  %1022 = mul i64 %1008, %986
  %1023 = getelementptr inbounds i8, ptr %1021, i64 %1022
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %48, ptr align 1 %1023, i64 %986, i1 false)
  br label %buchar_sparsematrix_get.exit300

.loopexit.i299:                                   ; preds = %1001, %1017
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %48, i8 0, i64 %986, i1 false)
  br label %buchar_sparsematrix_get.exit300

buchar_sparsematrix_get.exit300:                  ; preds = %1019, %.loopexit.i299
  %.0..0..0..fca.0.load44 = load double, ptr %48, align 8
  %.8..8..8..fca.1.gep46.sroa_idx = getelementptr inbounds nuw i8, ptr %48, i64 8
  %.8..8..8..fca.1.load47 = load double, ptr %.8..8..8..fca.1.gep46.sroa_idx, align 8
  %1024 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.43, double noundef %.0..0..0..fca.0.load44) #31
  %1025 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.44, double noundef %.8..8..8..fca.1.load47) #31
  %putchar.i301 = tail call i32 @putchar(i32 105)
  %putchar.i302 = tail call i32 @putchar(i32 10)
  %1026 = load ptr, ptr @__bucle.src.6.scaled, align 8
  %1027 = getelementptr inbounds nuw i8, ptr %1026, i64 48
  %1028 = load i64, ptr %1027, align 8, !tbaa !116
  %1029 = getelementptr inbounds nuw i8, ptr %1026, i64 24
  %1030 = load i64, ptr %1029, align 8, !tbaa !117
  %1031 = icmp slt i64 %1030, 1
  br i1 %1031, label %1036, label %1032

1032:                                             ; preds = %buchar_sparsematrix_get.exit300
  %1033 = getelementptr inbounds nuw i8, ptr %1026, i64 32
  %1034 = load i64, ptr %1033, align 8, !tbaa !118
  %1035 = icmp sgt i64 %1034, 1
  br i1 %1035, label %1037, label %1036

1036:                                             ; preds = %1032, %buchar_sparsematrix_get.exit300
  tail call void @buchar_sparse_index_error(i64 noundef 0, i64 noundef 1) #31
  unreachable

1037:                                             ; preds = %1032
  %1038 = load ptr, ptr %1026, align 8, !tbaa !34
  %1039 = load i64, ptr %1038, align 8, !tbaa !31
  %1040 = getelementptr i8, ptr %1038, i64 8
  %1041 = load i64, ptr %1040, align 8, !tbaa !31
  %1042 = getelementptr inbounds nuw i8, ptr %1026, i64 8
  br label %1043

1043:                                             ; preds = %1047, %1037
  %1044 = phi i64 [ %1041, %1037 ], [ %1057, %1047 ]
  %1045 = phi i64 [ %1039, %1037 ], [ %1058, %1047 ]
  %1046 = icmp slt i64 %1045, %1044
  br i1 %1046, label %1047, label %.loopexit.i304

1047:                                             ; preds = %1043
  %1048 = sub i64 %1044, %1045
  %1049 = sdiv i64 %1048, 2
  %1050 = add i64 %1049, %1045
  %1051 = load ptr, ptr %1042, align 8, !tbaa !49
  %1052 = getelementptr inbounds i64, ptr %1051, i64 %1050
  %1053 = load i64, ptr %1052, align 8, !tbaa !31
  %1054 = icmp eq i64 %1053, 1
  %1055 = icmp slt i64 %1053, 1
  %1056 = add i64 %1050, 1
  %1057 = select i1 %1055, i64 %1044, i64 %1050
  %1058 = select i1 %1055, i64 %1056, i64 %1045
  br i1 %1054, label %1059, label %1043, !llvm.loop !119

1059:                                             ; preds = %1047
  %1060 = icmp sgt i64 %1050, -1
  br i1 %1060, label %1061, label %.loopexit.i304

1061:                                             ; preds = %1059
  %1062 = getelementptr inbounds nuw i8, ptr %1026, i64 16
  %1063 = load ptr, ptr %1062, align 8, !tbaa !50
  %1064 = mul i64 %1050, %1028
  %1065 = getelementptr inbounds i8, ptr %1063, i64 %1064
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %49, ptr align 1 %1065, i64 %1028, i1 false)
  br label %buchar_sparsematrix_get.exit305

.loopexit.i304:                                   ; preds = %1043, %1059
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %49, i8 0, i64 %1028, i1 false)
  br label %buchar_sparsematrix_get.exit305

buchar_sparsematrix_get.exit305:                  ; preds = %1061, %.loopexit.i304
  %.0..0..0..fca.0.load38 = load double, ptr %49, align 8
  %.8..8..8..fca.1.gep40.sroa_idx = getelementptr inbounds nuw i8, ptr %49, i64 8
  %.8..8..8..fca.1.load41 = load double, ptr %.8..8..8..fca.1.gep40.sroa_idx, align 8
  %1066 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.43, double noundef %.0..0..0..fca.0.load38) #31
  %1067 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.44, double noundef %.8..8..8..fca.1.load41) #31
  %putchar.i306 = tail call i32 @putchar(i32 105)
  %putchar.i307 = tail call i32 @putchar(i32 10)
  %1068 = load ptr, ptr @__bucle.src.7.divided, align 8
  %1069 = getelementptr inbounds nuw i8, ptr %1068, i64 48
  %1070 = load i64, ptr %1069, align 8, !tbaa !116
  %1071 = getelementptr inbounds nuw i8, ptr %1068, i64 24
  %1072 = load i64, ptr %1071, align 8, !tbaa !117
  %1073 = icmp slt i64 %1072, 1
  br i1 %1073, label %1078, label %1074

1074:                                             ; preds = %buchar_sparsematrix_get.exit305
  %1075 = getelementptr inbounds nuw i8, ptr %1068, i64 32
  %1076 = load i64, ptr %1075, align 8, !tbaa !118
  %1077 = icmp sgt i64 %1076, 0
  br i1 %1077, label %1079, label %1078

1078:                                             ; preds = %1074, %buchar_sparsematrix_get.exit305
  tail call void @buchar_sparse_index_error(i64 noundef 0, i64 noundef 0) #31
  unreachable

1079:                                             ; preds = %1074
  %1080 = load ptr, ptr %1068, align 8, !tbaa !34
  %1081 = load i64, ptr %1080, align 8, !tbaa !31
  %1082 = getelementptr i8, ptr %1080, i64 8
  %1083 = load i64, ptr %1082, align 8, !tbaa !31
  %1084 = getelementptr inbounds nuw i8, ptr %1068, i64 8
  br label %1085

1085:                                             ; preds = %1089, %1079
  %1086 = phi i64 [ %1083, %1079 ], [ %1099, %1089 ]
  %1087 = phi i64 [ %1081, %1079 ], [ %1100, %1089 ]
  %1088 = icmp slt i64 %1087, %1086
  br i1 %1088, label %1089, label %.loopexit.i309

1089:                                             ; preds = %1085
  %1090 = sub i64 %1086, %1087
  %1091 = sdiv i64 %1090, 2
  %1092 = add i64 %1091, %1087
  %1093 = load ptr, ptr %1084, align 8, !tbaa !49
  %1094 = getelementptr inbounds i64, ptr %1093, i64 %1092
  %1095 = load i64, ptr %1094, align 8, !tbaa !31
  %1096 = icmp eq i64 %1095, 0
  %1097 = icmp slt i64 %1095, 0
  %1098 = add i64 %1092, 1
  %1099 = select i1 %1097, i64 %1086, i64 %1092
  %1100 = select i1 %1097, i64 %1098, i64 %1087
  br i1 %1096, label %1101, label %1085, !llvm.loop !119

1101:                                             ; preds = %1089
  %1102 = icmp sgt i64 %1092, -1
  br i1 %1102, label %1103, label %.loopexit.i309

1103:                                             ; preds = %1101
  %1104 = getelementptr inbounds nuw i8, ptr %1068, i64 16
  %1105 = load ptr, ptr %1104, align 8, !tbaa !50
  %1106 = mul i64 %1092, %1070
  %1107 = getelementptr inbounds i8, ptr %1105, i64 %1106
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %50, ptr align 1 %1107, i64 %1070, i1 false)
  br label %buchar_sparsematrix_get.exit310

.loopexit.i309:                                   ; preds = %1085, %1101
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %50, i8 0, i64 %1070, i1 false)
  br label %buchar_sparsematrix_get.exit310

buchar_sparsematrix_get.exit310:                  ; preds = %1103, %.loopexit.i309
  %.0..0..0..fca.0.load32 = load double, ptr %50, align 8
  %.8..8..8..fca.1.gep34.sroa_idx = getelementptr inbounds nuw i8, ptr %50, i64 8
  %.8..8..8..fca.1.load35 = load double, ptr %.8..8..8..fca.1.gep34.sroa_idx, align 8
  %1108 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.43, double noundef %.0..0..0..fca.0.load32) #31
  %1109 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.44, double noundef %.8..8..8..fca.1.load35) #31
  %putchar.i311 = tail call i32 @putchar(i32 105)
  %putchar.i312 = tail call i32 @putchar(i32 10)
  %1110 = load ptr, ptr @__bucle.src.7.divided, align 8
  %1111 = getelementptr inbounds nuw i8, ptr %1110, i64 48
  %1112 = load i64, ptr %1111, align 8, !tbaa !116
  %1113 = getelementptr inbounds nuw i8, ptr %1110, i64 24
  %1114 = load i64, ptr %1113, align 8, !tbaa !117
  %1115 = icmp slt i64 %1114, 2
  br i1 %1115, label %1120, label %1116

1116:                                             ; preds = %buchar_sparsematrix_get.exit310
  %1117 = getelementptr inbounds nuw i8, ptr %1110, i64 32
  %1118 = load i64, ptr %1117, align 8, !tbaa !118
  %1119 = icmp sgt i64 %1118, 1
  br i1 %1119, label %1121, label %1120

1120:                                             ; preds = %1116, %buchar_sparsematrix_get.exit310
  tail call void @buchar_sparse_index_error(i64 noundef 1, i64 noundef 1) #31
  unreachable

1121:                                             ; preds = %1116
  %1122 = load ptr, ptr %1110, align 8, !tbaa !34
  %1123 = getelementptr inbounds nuw i8, ptr %1122, i64 8
  %1124 = load i64, ptr %1123, align 8, !tbaa !31
  %1125 = getelementptr i8, ptr %1122, i64 16
  %1126 = load i64, ptr %1125, align 8, !tbaa !31
  %1127 = getelementptr inbounds nuw i8, ptr %1110, i64 8
  br label %1128

1128:                                             ; preds = %1132, %1121
  %1129 = phi i64 [ %1126, %1121 ], [ %1142, %1132 ]
  %1130 = phi i64 [ %1124, %1121 ], [ %1143, %1132 ]
  %1131 = icmp slt i64 %1130, %1129
  br i1 %1131, label %1132, label %.loopexit.i314

1132:                                             ; preds = %1128
  %1133 = sub i64 %1129, %1130
  %1134 = sdiv i64 %1133, 2
  %1135 = add i64 %1134, %1130
  %1136 = load ptr, ptr %1127, align 8, !tbaa !49
  %1137 = getelementptr inbounds i64, ptr %1136, i64 %1135
  %1138 = load i64, ptr %1137, align 8, !tbaa !31
  %1139 = icmp eq i64 %1138, 1
  %1140 = icmp slt i64 %1138, 1
  %1141 = add i64 %1135, 1
  %1142 = select i1 %1140, i64 %1129, i64 %1135
  %1143 = select i1 %1140, i64 %1141, i64 %1130
  br i1 %1139, label %1144, label %1128, !llvm.loop !119

1144:                                             ; preds = %1132
  %1145 = icmp sgt i64 %1135, -1
  br i1 %1145, label %1146, label %.loopexit.i314

1146:                                             ; preds = %1144
  %1147 = getelementptr inbounds nuw i8, ptr %1110, i64 16
  %1148 = load ptr, ptr %1147, align 8, !tbaa !50
  %1149 = mul i64 %1135, %1112
  %1150 = getelementptr inbounds i8, ptr %1148, i64 %1149
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %51, ptr align 1 %1150, i64 %1112, i1 false)
  br label %buchar_sparsematrix_get.exit315

.loopexit.i314:                                   ; preds = %1128, %1144
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %51, i8 0, i64 %1112, i1 false)
  br label %buchar_sparsematrix_get.exit315

buchar_sparsematrix_get.exit315:                  ; preds = %1146, %.loopexit.i314
  %.0..0..0..fca.0.load26 = load double, ptr %51, align 8
  %.8..8..8..fca.1.gep28.sroa_idx = getelementptr inbounds nuw i8, ptr %51, i64 8
  %.8..8..8..fca.1.load29 = load double, ptr %.8..8..8..fca.1.gep28.sroa_idx, align 8
  %1151 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.43, double noundef %.0..0..0..fca.0.load26) #31
  %1152 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.44, double noundef %.8..8..8..fca.1.load29) #31
  %putchar.i316 = tail call i32 @putchar(i32 105)
  %putchar.i317 = tail call i32 @putchar(i32 10)
  %1153 = load ptr, ptr @__bucle.src.14.complex_matrix, align 8
  %1154 = getelementptr inbounds nuw i8, ptr %1153, i64 24
  %1155 = load i64, ptr %1154, align 4
  %1156 = getelementptr inbounds nuw i8, ptr %1153, i64 32
  %1157 = load i64, ptr %1156, align 4
  %1158 = load ptr, ptr %1153, align 8
  %1159 = getelementptr inbounds nuw i8, ptr %1153, i64 8
  %1160 = load ptr, ptr %1159, align 8
  %1161 = getelementptr inbounds nuw i8, ptr %1153, i64 16
  %1162 = load ptr, ptr %1161, align 8
  call void @buchar_linalg_sptranspose_c128(ptr nonnull %52, ptr nonnull %53, ptr nonnull %54, ptr nonnull %55, ptr nonnull %56, ptr %1158, ptr %1160, ptr %1162, i64 %1155, i64 %1157, i64 0)
  %1163 = load i32, ptr %52, align 8
  %.not180 = icmp eq i32 %1163, 0
  br i1 %.not180, label %linalg.status.ok25, label %linalg.status.err24

linalg.status.err24:                              ; preds = %buchar_sparsematrix_get.exit315
  %1164 = getelementptr inbounds nuw i8, ptr %52, i64 8
  %1165 = load i64, ptr %1164, align 8
  tail call void @buchar_linalg_status_error(ptr nonnull @.str.lit.650, i32 %1163, i64 %1165)
  unreachable

linalg.status.ok25:                               ; preds = %buchar_sparsematrix_get.exit315
  %1166 = load ptr, ptr %53, align 8
  %1167 = load ptr, ptr %54, align 8
  %1168 = load ptr, ptr %55, align 8
  %1169 = load i64, ptr %56, align 8
  %1170 = tail call ptr @buchar_sparsematrix_adopt(ptr %1166, ptr %1167, ptr %1168, i64 %1157, i64 %1155, i64 %1169, i64 16)
  store ptr %1170, ptr @__bucle.src.10.transposed, align 8
  %1171 = load ptr, ptr @__bucle.src.14.complex_matrix, align 8
  %1172 = getelementptr inbounds nuw i8, ptr %1171, i64 24
  %1173 = load i64, ptr %1172, align 4
  %1174 = getelementptr inbounds nuw i8, ptr %1171, i64 32
  %1175 = load i64, ptr %1174, align 4
  %1176 = load ptr, ptr %1171, align 8
  %1177 = getelementptr inbounds nuw i8, ptr %1171, i64 8
  %1178 = load ptr, ptr %1177, align 8
  %1179 = getelementptr inbounds nuw i8, ptr %1171, i64 16
  %1180 = load ptr, ptr %1179, align 8
  call void @buchar_linalg_sptranspose_c128(ptr nonnull %57, ptr nonnull %58, ptr nonnull %59, ptr nonnull %60, ptr nonnull %61, ptr %1176, ptr %1178, ptr %1180, i64 %1173, i64 %1175, i64 1)
  %1181 = load i32, ptr %57, align 8
  %.not181 = icmp eq i32 %1181, 0
  br i1 %.not181, label %linalg.status.ok27, label %linalg.status.err26

linalg.status.err26:                              ; preds = %linalg.status.ok25
  %1182 = getelementptr inbounds nuw i8, ptr %57, i64 8
  %1183 = load i64, ptr %1182, align 8
  tail call void @buchar_linalg_status_error(ptr nonnull @.str.lit.683, i32 %1181, i64 %1183)
  unreachable

linalg.status.ok27:                               ; preds = %linalg.status.ok25
  %1184 = load ptr, ptr %58, align 8
  %1185 = load ptr, ptr %59, align 8
  %1186 = load ptr, ptr %60, align 8
  %1187 = load i64, ptr %61, align 8
  %1188 = tail call ptr @buchar_sparsematrix_adopt(ptr %1184, ptr %1185, ptr %1186, i64 %1175, i64 %1173, i64 %1187, i64 16)
  store ptr %1188, ptr @__bucle.src.9.adjointed, align 8
  %1189 = load ptr, ptr @__bucle.src.10.transposed, align 8
  %1190 = getelementptr inbounds nuw i8, ptr %1189, i64 48
  %1191 = load i64, ptr %1190, align 8, !tbaa !116
  %1192 = getelementptr inbounds nuw i8, ptr %1189, i64 24
  %1193 = load i64, ptr %1192, align 8, !tbaa !117
  %1194 = icmp slt i64 %1193, 2
  br i1 %1194, label %1199, label %1195

1195:                                             ; preds = %linalg.status.ok27
  %1196 = getelementptr inbounds nuw i8, ptr %1189, i64 32
  %1197 = load i64, ptr %1196, align 8, !tbaa !118
  %1198 = icmp sgt i64 %1197, 0
  br i1 %1198, label %1200, label %1199

1199:                                             ; preds = %1195, %linalg.status.ok27
  tail call void @buchar_sparse_index_error(i64 noundef 1, i64 noundef 0) #31
  unreachable

1200:                                             ; preds = %1195
  %1201 = load ptr, ptr %1189, align 8, !tbaa !34
  %1202 = getelementptr inbounds nuw i8, ptr %1201, i64 8
  %1203 = load i64, ptr %1202, align 8, !tbaa !31
  %1204 = getelementptr i8, ptr %1201, i64 16
  %1205 = load i64, ptr %1204, align 8, !tbaa !31
  %1206 = getelementptr inbounds nuw i8, ptr %1189, i64 8
  br label %1207

1207:                                             ; preds = %1211, %1200
  %1208 = phi i64 [ %1205, %1200 ], [ %1221, %1211 ]
  %1209 = phi i64 [ %1203, %1200 ], [ %1222, %1211 ]
  %1210 = icmp slt i64 %1209, %1208
  br i1 %1210, label %1211, label %.loopexit.i319

1211:                                             ; preds = %1207
  %1212 = sub i64 %1208, %1209
  %1213 = sdiv i64 %1212, 2
  %1214 = add i64 %1213, %1209
  %1215 = load ptr, ptr %1206, align 8, !tbaa !49
  %1216 = getelementptr inbounds i64, ptr %1215, i64 %1214
  %1217 = load i64, ptr %1216, align 8, !tbaa !31
  %1218 = icmp eq i64 %1217, 0
  %1219 = icmp slt i64 %1217, 0
  %1220 = add i64 %1214, 1
  %1221 = select i1 %1219, i64 %1208, i64 %1214
  %1222 = select i1 %1219, i64 %1220, i64 %1209
  br i1 %1218, label %1223, label %1207, !llvm.loop !119

1223:                                             ; preds = %1211
  %1224 = icmp sgt i64 %1214, -1
  br i1 %1224, label %1225, label %.loopexit.i319

1225:                                             ; preds = %1223
  %1226 = getelementptr inbounds nuw i8, ptr %1189, i64 16
  %1227 = load ptr, ptr %1226, align 8, !tbaa !50
  %1228 = mul i64 %1214, %1191
  %1229 = getelementptr inbounds i8, ptr %1227, i64 %1228
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %62, ptr align 1 %1229, i64 %1191, i1 false)
  br label %buchar_sparsematrix_get.exit320

.loopexit.i319:                                   ; preds = %1207, %1223
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %62, i8 0, i64 %1191, i1 false)
  br label %buchar_sparsematrix_get.exit320

buchar_sparsematrix_get.exit320:                  ; preds = %1225, %.loopexit.i319
  %.0..0..0..fca.0.load20 = load double, ptr %62, align 8
  %.8..8..8..fca.1.gep22.sroa_idx = getelementptr inbounds nuw i8, ptr %62, i64 8
  %.8..8..8..fca.1.load23 = load double, ptr %.8..8..8..fca.1.gep22.sroa_idx, align 8
  %1230 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.43, double noundef %.0..0..0..fca.0.load20) #31
  %1231 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.44, double noundef %.8..8..8..fca.1.load23) #31
  %putchar.i321 = tail call i32 @putchar(i32 105)
  %putchar.i322 = tail call i32 @putchar(i32 10)
  %1232 = load ptr, ptr @__bucle.src.9.adjointed, align 8
  %1233 = getelementptr inbounds nuw i8, ptr %1232, i64 48
  %1234 = load i64, ptr %1233, align 8, !tbaa !116
  %1235 = getelementptr inbounds nuw i8, ptr %1232, i64 24
  %1236 = load i64, ptr %1235, align 8, !tbaa !117
  %1237 = icmp slt i64 %1236, 2
  br i1 %1237, label %1242, label %1238

1238:                                             ; preds = %buchar_sparsematrix_get.exit320
  %1239 = getelementptr inbounds nuw i8, ptr %1232, i64 32
  %1240 = load i64, ptr %1239, align 8, !tbaa !118
  %1241 = icmp sgt i64 %1240, 0
  br i1 %1241, label %1243, label %1242

1242:                                             ; preds = %1238, %buchar_sparsematrix_get.exit320
  tail call void @buchar_sparse_index_error(i64 noundef 1, i64 noundef 0) #31
  unreachable

1243:                                             ; preds = %1238
  %1244 = load ptr, ptr %1232, align 8, !tbaa !34
  %1245 = getelementptr inbounds nuw i8, ptr %1244, i64 8
  %1246 = load i64, ptr %1245, align 8, !tbaa !31
  %1247 = getelementptr i8, ptr %1244, i64 16
  %1248 = load i64, ptr %1247, align 8, !tbaa !31
  %1249 = getelementptr inbounds nuw i8, ptr %1232, i64 8
  br label %1250

1250:                                             ; preds = %1254, %1243
  %1251 = phi i64 [ %1248, %1243 ], [ %1264, %1254 ]
  %1252 = phi i64 [ %1246, %1243 ], [ %1265, %1254 ]
  %1253 = icmp slt i64 %1252, %1251
  br i1 %1253, label %1254, label %.loopexit.i324

1254:                                             ; preds = %1250
  %1255 = sub i64 %1251, %1252
  %1256 = sdiv i64 %1255, 2
  %1257 = add i64 %1256, %1252
  %1258 = load ptr, ptr %1249, align 8, !tbaa !49
  %1259 = getelementptr inbounds i64, ptr %1258, i64 %1257
  %1260 = load i64, ptr %1259, align 8, !tbaa !31
  %1261 = icmp eq i64 %1260, 0
  %1262 = icmp slt i64 %1260, 0
  %1263 = add i64 %1257, 1
  %1264 = select i1 %1262, i64 %1251, i64 %1257
  %1265 = select i1 %1262, i64 %1263, i64 %1252
  br i1 %1261, label %1266, label %1250, !llvm.loop !119

1266:                                             ; preds = %1254
  %1267 = icmp sgt i64 %1257, -1
  br i1 %1267, label %1268, label %.loopexit.i324

1268:                                             ; preds = %1266
  %1269 = getelementptr inbounds nuw i8, ptr %1232, i64 16
  %1270 = load ptr, ptr %1269, align 8, !tbaa !50
  %1271 = mul i64 %1257, %1234
  %1272 = getelementptr inbounds i8, ptr %1270, i64 %1271
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %63, ptr align 1 %1272, i64 %1234, i1 false)
  br label %buchar_sparsematrix_get.exit325

.loopexit.i324:                                   ; preds = %1250, %1266
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %63, i8 0, i64 %1234, i1 false)
  br label %buchar_sparsematrix_get.exit325

buchar_sparsematrix_get.exit325:                  ; preds = %1268, %.loopexit.i324
  %.0..0..0..fca.0.load = load double, ptr %63, align 8
  %.8..8..8..fca.1.gep.sroa_idx = getelementptr inbounds nuw i8, ptr %63, i64 8
  %.8..8..8..fca.1.load = load double, ptr %.8..8..8..fca.1.gep.sroa_idx, align 8
  %1273 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.43, double noundef %.0..0..0..fca.0.load) #31
  %1274 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.44, double noundef %.8..8..8..fca.1.load) #31
  %putchar.i326 = tail call i32 @putchar(i32 105)
  %putchar.i327 = tail call i32 @putchar(i32 10)
  store i64 2, ptr %64, align 8
  %1275 = call noundef nonnull align 8 dereferenceable(48) ptr @buchar_dynarray_new_shaped(i64 1, i64 16, ptr nonnull %64)
  %1276 = load ptr, ptr %1275, align 8, !tbaa !89
  %1277 = getelementptr inbounds nuw i8, ptr %1275, i64 24
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %1276, i8 0, i64 16, i1 false)
  %1278 = load ptr, ptr %1275, align 8, !tbaa !89
  %1279 = load i64, ptr %1277, align 8, !tbaa !90
  %1280 = getelementptr inbounds i8, ptr %1278, i64 %1279
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %1280, i8 0, i64 16, i1 false)
  store ptr %1275, ptr @__bucle.src.12.product_into, align 8
  %1281 = load ptr, ptr @__bucle.src.14.integer_matrix, align 8
  %1282 = load ptr, ptr @__bucle.src.14.complex_vector, align 8
  %1283 = getelementptr inbounds nuw i8, ptr %1282, i64 40
  %1284 = load i64, ptr %1283, align 8, !tbaa !90
  %1285 = getelementptr inbounds nuw i8, ptr %1281, i64 32
  %1286 = load i64, ptr %1285, align 4
  %.not194 = icmp eq i64 %1284, %1286
  br i1 %.not194, label %linalg.extent.ok29, label %linalg.extent.err28

linalg.extent.err28:                              ; preds = %buchar_sparsematrix_get.exit325
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.755, ptr nonnull @.str.lit.831, i64 %1286, i64 %1284)
  unreachable

linalg.extent.ok29:                               ; preds = %buchar_sparsematrix_get.exit325
  %1287 = getelementptr inbounds nuw i8, ptr %1281, i64 24
  %1288 = load i64, ptr %1287, align 4
  %1289 = getelementptr inbounds nuw i8, ptr %1275, i64 40
  %1290 = load i64, ptr %1289, align 8, !tbaa !90
  %.not195 = icmp eq i64 %1290, %1288
  br i1 %.not195, label %linalg.extent.ok31, label %linalg.extent.err30

linalg.extent.err30:                              ; preds = %linalg.extent.ok29
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.755, ptr nonnull @.str.lit.838, i64 %1288, i64 %1290)
  unreachable

linalg.extent.ok31:                               ; preds = %linalg.extent.ok29
  %1291 = load ptr, ptr %1275, align 8, !tbaa !89
  %1292 = load ptr, ptr %1281, align 8
  %1293 = getelementptr inbounds nuw i8, ptr %1281, i64 8
  %1294 = load ptr, ptr %1293, align 8
  %1295 = getelementptr inbounds nuw i8, ptr %1281, i64 16
  %1296 = load ptr, ptr %1295, align 8
  %1297 = load ptr, ptr %1282, align 8, !tbaa !89
  tail call void @llvm.experimental.noalias.scope.decl(metadata !120)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !123)
  %1298 = icmp sgt i64 %1288, 0
  br i1 %1298, label %1299, label %buchar_linalg_spmv_c128.exit333.thread

1299:                                             ; preds = %linalg.extent.ok31
  %1300 = load i64, ptr %1292, align 8, !tbaa !31, !alias.scope !120, !noalias !123
  br label %1301

1301:                                             ; preds = %.loopexit.i328, %1299
  %1302 = phi i64 [ %1306, %.loopexit.i328 ], [ %1300, %1299 ]
  %1303 = phi i64 [ %1304, %.loopexit.i328 ], [ 0, %1299 ]
  %1304 = add nuw nsw i64 %1303, 1
  %1305 = getelementptr inbounds nuw i64, ptr %1292, i64 %1304
  %1306 = load i64, ptr %1305, align 8, !tbaa !31, !alias.scope !120, !noalias !123
  %1307 = icmp slt i64 %1302, %1306
  br i1 %1307, label %.preheader.i331, label %.loopexit.i328

.loopexit.i328:                                   ; preds = %.preheader.i331, %1301
  %1308 = phi <2 x double> [ zeroinitializer, %1301 ], [ %1333, %.preheader.i331 ]
  %1309 = getelementptr inbounds nuw { double, double }, ptr %1291, i64 %1303
  store <2 x double> %1308, ptr %1309, align 8, !tbaa !97, !noalias !125
  %1310 = icmp eq i64 %1304, %1288
  br i1 %1310, label %buchar_dynarray_addr1.exit334, label %1301, !llvm.loop !100

.preheader.i331:                                  ; preds = %1301, %.preheader.i331
  %1311 = phi i64 [ %1334, %.preheader.i331 ], [ %1302, %1301 ]
  %1312 = phi <2 x double> [ %1333, %.preheader.i331 ], [ zeroinitializer, %1301 ]
  %1313 = getelementptr inbounds i64, ptr %1296, i64 %1311
  %1314 = load i64, ptr %1313, align 8, !tbaa !31, !noalias !126
  %1315 = sitofp i64 %1314 to double
  %1316 = insertelement <2 x double> <double poison, double 0.000000e+00>, double %1315, i64 0
  %1317 = getelementptr inbounds i64, ptr %1294, i64 %1311
  %1318 = load i64, ptr %1317, align 8, !tbaa !31, !alias.scope !123, !noalias !120
  %1319 = getelementptr inbounds { double, double }, ptr %1297, i64 %1318
  %1320 = load double, ptr %1319, align 8, !tbaa !97, !noalias !125
  %1321 = getelementptr inbounds nuw i8, ptr %1319, i64 8
  %1322 = load double, ptr %1321, align 8, !tbaa !97, !noalias !125
  %1323 = insertelement <2 x double> poison, double %1320, i64 0
  %1324 = shufflevector <2 x double> %1323, <2 x double> poison, <2 x i32> zeroinitializer
  %1325 = fmul <2 x double> %1316, %1324
  %1326 = insertelement <2 x double> poison, double %1322, i64 0
  %1327 = shufflevector <2 x double> %1316, <2 x double> poison, <2 x i32> <i32 1, i32 0>
  %1328 = shufflevector <2 x double> %1326, <2 x double> poison, <2 x i32> zeroinitializer
  %1329 = fmul <2 x double> %1327, %1328
  %1330 = fsub <2 x double> %1325, %1329
  %1331 = fadd <2 x double> %1325, %1329
  %1332 = shufflevector <2 x double> %1330, <2 x double> %1331, <2 x i32> <i32 0, i32 3>
  %1333 = fadd <2 x double> %1312, %1332
  %1334 = add nsw i64 %1311, 1
  %1335 = icmp eq i64 %1334, %1306
  br i1 %1335, label %.loopexit.i328, label %.preheader.i331, !llvm.loop !104

buchar_linalg_spmv_c128.exit333.thread:           ; preds = %linalg.extent.ok31
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 0, i64 noundef %1288)
  unreachable

buchar_dynarray_addr1.exit334:                    ; preds = %.loopexit.i328
  %.unpack196 = load double, ptr %1291, align 8
  %.elt197 = getelementptr inbounds nuw i8, ptr %1291, i64 8
  %.unpack198 = load double, ptr %.elt197, align 8
  %1336 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.43, double noundef %.unpack196) #31
  %1337 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.44, double noundef %.unpack198) #31
  %putchar.i335 = tail call i32 @putchar(i32 105)
  %putchar.i336 = tail call i32 @putchar(i32 10)
  %1338 = load ptr, ptr @__bucle.src.12.product_into, align 8, !tbaa !89, !nonnull !52, !dereferenceable !114, !align !115, !noundef !52
  %1339 = getelementptr inbounds nuw i8, ptr %1338, i64 40
  %1340 = load i64, ptr %1339, align 8, !tbaa !90
  %1341 = icmp sgt i64 %1340, 1
  br i1 %1341, label %buchar_dynarray_addr1.exit337, label %1342

1342:                                             ; preds = %buchar_dynarray_addr1.exit334
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 1, i64 noundef %1340)
  unreachable

buchar_dynarray_addr1.exit337:                    ; preds = %buchar_dynarray_addr1.exit334
  %1343 = load ptr, ptr %1338, align 8, !tbaa !89
  %1344 = getelementptr inbounds nuw i8, ptr %1338, i64 24
  %1345 = load i64, ptr %1344, align 8, !tbaa !90
  %1346 = getelementptr inbounds i8, ptr %1343, i64 %1345
  %.unpack201 = load double, ptr %1346, align 8
  %.elt202 = getelementptr inbounds nuw i8, ptr %1346, i64 8
  %.unpack203 = load double, ptr %.elt202, align 8
  %1347 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.43, double noundef %.unpack201) #31
  %1348 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.44, double noundef %.unpack203) #31
  %putchar.i338 = tail call i32 @putchar(i32 105)
  %putchar.i339 = tail call i32 @putchar(i32 10)
  store i64 2, ptr %65, align 8
  %1349 = call noundef nonnull align 8 dereferenceable(48) ptr @buchar_dynarray_new_shaped(i64 1, i64 16, ptr nonnull %65)
  %1350 = load ptr, ptr %1349, align 8, !tbaa !89
  %1351 = getelementptr inbounds nuw i8, ptr %1349, i64 24
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %1350, i8 0, i64 16, i1 false)
  %1352 = load ptr, ptr %1349, align 8, !tbaa !89
  %1353 = load i64, ptr %1351, align 8, !tbaa !90
  %1354 = getelementptr inbounds i8, ptr %1352, i64 %1353
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %1354, i8 0, i64 16, i1 false)
  store ptr %1349, ptr @__bucle.src.14.transpose_into, align 8
  %1355 = load ptr, ptr @__bucle.src.14.complex_matrix, align 8
  %1356 = load ptr, ptr @__bucle.src.14.integer_vector, align 8
  %1357 = getelementptr inbounds nuw i8, ptr %1356, i64 40
  %1358 = load i64, ptr %1357, align 8, !tbaa !90
  %1359 = getelementptr inbounds nuw i8, ptr %1355, i64 24
  %1360 = load i64, ptr %1359, align 4
  %.not214 = icmp eq i64 %1358, %1360
  br i1 %.not214, label %linalg.extent.ok33, label %linalg.extent.err32

linalg.extent.err32:                              ; preds = %buchar_dynarray_addr1.exit337
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.844, ptr nonnull @.str.lit.831, i64 %1360, i64 %1358)
  unreachable

linalg.extent.ok33:                               ; preds = %buchar_dynarray_addr1.exit337
  %1361 = getelementptr inbounds nuw i8, ptr %1355, i64 32
  %1362 = load i64, ptr %1361, align 4
  %1363 = getelementptr inbounds nuw i8, ptr %1349, i64 40
  %1364 = load i64, ptr %1363, align 8, !tbaa !90
  %.not215 = icmp eq i64 %1364, %1362
  br i1 %.not215, label %linalg.extent.ok35, label %linalg.extent.err34

linalg.extent.err34:                              ; preds = %linalg.extent.ok33
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.844, ptr nonnull @.str.lit.838, i64 %1362, i64 %1364)
  unreachable

linalg.extent.ok35:                               ; preds = %linalg.extent.ok33
  %1365 = load ptr, ptr %1356, align 8, !tbaa !89
  %1366 = load ptr, ptr %1349, align 8, !tbaa !89
  %1367 = icmp slt i64 %1358, 1
  %1368 = icmp slt i64 %1362, 1
  %1369 = or i1 %1367, %1368
  br i1 %1369, label %buchar_linalg_require_no_overlap.exit, label %1370

1370:                                             ; preds = %linalg.extent.ok35
  %1371 = ptrtoint ptr %1365 to i64
  %1372 = ptrtoint ptr %1366 to i64
  %1373 = sub i64 %1371, %1372
  %1374 = and i64 %1373, 15
  %1375 = icmp ne i64 %1374, 0
  br label %1376

1376:                                             ; preds = %1385, %1370
  %1377 = phi i64 [ 0, %1370 ], [ %1386, %1385 ]
  %1378 = shl i64 %1377, 4
  %1379 = add i64 %1373, %1378
  %1380 = sdiv i64 %1379, 16
  %1381 = icmp uge i64 %1380, %1362
  %.not6.i = or i1 %1375, %1381
  br i1 %.not6.i, label %1385, label %1382

1382:                                             ; preds = %1376
  %1383 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.15.142, ptr noundef nonnull @.str.2.118) #31
  %1384 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.15.142, ptr noundef nonnull @.str.lit.844) #31
  %puts.i = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #33
  unreachable

1385:                                             ; preds = %1376
  %1386 = add nuw nsw i64 %1377, 1
  %1387 = icmp eq i64 %1386, %1358
  br i1 %1387, label %buchar_linalg_require_no_overlap.exit, label %1376, !llvm.loop !129

buchar_linalg_require_no_overlap.exit:            ; preds = %1385, %linalg.extent.ok35
  %1388 = load ptr, ptr %1355, align 8
  %1389 = getelementptr inbounds nuw i8, ptr %1355, i64 8
  %1390 = load ptr, ptr %1389, align 8
  %1391 = getelementptr inbounds nuw i8, ptr %1355, i64 16
  %1392 = load ptr, ptr %1391, align 8
  tail call void @llvm.experimental.noalias.scope.decl(metadata !130)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !133)
  %1393 = icmp sgt i64 %1362, 0
  br i1 %1393, label %1394, label %.loopexit6.i

1394:                                             ; preds = %buchar_linalg_require_no_overlap.exit
  %1395 = and i64 %1362, 7
  %1396 = icmp samesign ult i64 %1362, 8
  br i1 %1396, label %.loopexit6.i.loopexit, label %1397

1397:                                             ; preds = %1394
  %1398 = and i64 %1362, 9223372036854775800
  br label %1406

1399:                                             ; preds = %1406
  %1400 = icmp eq i64 %1395, 0
  br i1 %1400, label %.loopexit6.i, label %.loopexit6.i.loopexit

.loopexit6.i.loopexit:                            ; preds = %1399, %1394
  %1401 = phi i64 [ 0, %1394 ], [ %1398, %1399 ]
  %1402 = icmp ne i64 %1395, 0
  tail call void @llvm.assume(i1 %1402)
  %1403 = shl i64 %1401, 4
  %scevgep = getelementptr nuw i8, ptr %1366, i64 %1403
  %1404 = shl nuw nsw i64 %1395, 4
  tail call void @llvm.memset.p0.i64(ptr align 8 %scevgep, i8 0, i64 %1404, i1 false), !noalias !135
  br label %.loopexit6.i

.loopexit6.i:                                     ; preds = %.loopexit6.i.loopexit, %1399, %buchar_linalg_require_no_overlap.exit
  %1405 = icmp sgt i64 %1358, 0
  br i1 %1405, label %.preheader.i343.preheader, label %buchar_linalg_spmvt_c128.exit

.preheader.i343.preheader:                        ; preds = %.loopexit6.i
  %.pre = load i64, ptr %1388, align 8, !tbaa !31, !alias.scope !130, !noalias !133
  br label %.preheader.i343

1406:                                             ; preds = %1406, %1397
  %1407 = phi i64 [ 0, %1397 ], [ %1409, %1406 ]
  %1408 = getelementptr inbounds nuw { double, double }, ptr %1366, i64 %1407
  %1409 = add nuw nsw i64 %1407, 8
  %1410 = icmp eq i64 %1409, %1398
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(128) %1408, i8 0, i64 128, i1 false)
  br i1 %1410, label %1399, label %1406, !llvm.loop !136

.loopexit.i344:                                   ; preds = %1424, %.preheader.i343
  %1411 = icmp eq i64 %1418, %1358
  br i1 %1411, label %buchar_linalg_spmvt_c128.exit, label %.preheader.i343, !llvm.loop !137

.preheader.i343:                                  ; preds = %.preheader.i343.preheader, %.loopexit.i344
  %1412 = phi i64 [ %1420, %.loopexit.i344 ], [ %.pre, %.preheader.i343.preheader ]
  %1413 = phi i64 [ %1418, %.loopexit.i344 ], [ 0, %.preheader.i343.preheader ]
  %1414 = getelementptr inbounds nuw i64, ptr %1365, i64 %1413
  %1415 = load i64, ptr %1414, align 8, !tbaa !31, !noalias !138
  %1416 = sitofp i64 %1415 to double
  %1417 = insertelement <2 x double> <double poison, double 0.000000e+00>, double %1416, i64 0
  %1418 = add nuw nsw i64 %1413, 1
  %1419 = getelementptr inbounds nuw i64, ptr %1388, i64 %1418
  %1420 = load i64, ptr %1419, align 8, !tbaa !31, !alias.scope !130, !noalias !133
  %1421 = icmp slt i64 %1412, %1420
  br i1 %1421, label %1422, label %.loopexit.i344

1422:                                             ; preds = %.preheader.i343
  %1423 = shufflevector <2 x double> %1417, <2 x double> poison, <2 x i32> <i32 1, i32 0>
  br label %1424

1424:                                             ; preds = %1424, %1422
  %1425 = phi i64 [ %1444, %1424 ], [ %1412, %1422 ]
  %1426 = getelementptr inbounds { double, double }, ptr %1392, i64 %1425
  %1427 = load double, ptr %1426, align 8, !tbaa !97, !noalias !135
  %1428 = getelementptr inbounds nuw i8, ptr %1426, i64 8
  %1429 = load double, ptr %1428, align 8, !tbaa !97, !noalias !135
  %1430 = getelementptr inbounds i64, ptr %1390, i64 %1425
  %1431 = load i64, ptr %1430, align 8, !tbaa !31, !alias.scope !133, !noalias !130
  %1432 = getelementptr inbounds { double, double }, ptr %1366, i64 %1431
  %1433 = insertelement <2 x double> poison, double %1427, i64 0
  %1434 = shufflevector <2 x double> %1433, <2 x double> poison, <2 x i32> zeroinitializer
  %1435 = fmul <2 x double> %1417, %1434
  %1436 = insertelement <2 x double> poison, double %1429, i64 0
  %1437 = shufflevector <2 x double> %1436, <2 x double> poison, <2 x i32> zeroinitializer
  %1438 = fmul <2 x double> %1423, %1437
  %1439 = fsub <2 x double> %1435, %1438
  %1440 = fadd <2 x double> %1435, %1438
  %1441 = shufflevector <2 x double> %1439, <2 x double> %1440, <2 x i32> <i32 0, i32 3>
  %1442 = load <2 x double>, ptr %1432, align 8, !tbaa !97, !noalias !135
  %1443 = fadd <2 x double> %1442, %1441
  store <2 x double> %1443, ptr %1432, align 8, !tbaa !97, !noalias !135
  %1444 = add nsw i64 %1425, 1
  %1445 = icmp eq i64 %1444, %1420
  br i1 %1445, label %.loopexit.i344, label %1424, !llvm.loop !141

buchar_linalg_spmvt_c128.exit:                    ; preds = %.loopexit.i344, %.loopexit6.i
  %1446 = load i64, ptr %1363, align 8, !tbaa !90
  %1447 = icmp sgt i64 %1446, 0
  br i1 %1447, label %buchar_dynarray_addr1.exit346, label %1448

1448:                                             ; preds = %buchar_linalg_spmvt_c128.exit
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 0, i64 noundef %1446)
  unreachable

buchar_dynarray_addr1.exit346:                    ; preds = %buchar_linalg_spmvt_c128.exit
  %1449 = load ptr, ptr %1349, align 8, !tbaa !89
  %.unpack216 = load double, ptr %1449, align 8
  %.elt217 = getelementptr inbounds nuw i8, ptr %1449, i64 8
  %.unpack218 = load double, ptr %.elt217, align 8
  %1450 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.43, double noundef %.unpack216) #31
  %1451 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.44, double noundef %.unpack218) #31
  %putchar.i347 = tail call i32 @putchar(i32 105)
  %putchar.i348 = tail call i32 @putchar(i32 10)
  %1452 = load ptr, ptr @__bucle.src.14.transpose_into, align 8, !tbaa !89, !nonnull !52, !dereferenceable !114, !align !115, !noundef !52
  %1453 = getelementptr inbounds nuw i8, ptr %1452, i64 40
  %1454 = load i64, ptr %1453, align 8, !tbaa !90
  %1455 = icmp sgt i64 %1454, 1
  br i1 %1455, label %buchar_dynarray_addr1.exit349, label %1456

1456:                                             ; preds = %buchar_dynarray_addr1.exit346
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 1, i64 noundef %1454)
  unreachable

buchar_dynarray_addr1.exit349:                    ; preds = %buchar_dynarray_addr1.exit346
  %1457 = load ptr, ptr %1452, align 8, !tbaa !89
  %1458 = getelementptr inbounds nuw i8, ptr %1452, i64 24
  %1459 = load i64, ptr %1458, align 8, !tbaa !90
  %1460 = getelementptr inbounds i8, ptr %1457, i64 %1459
  %.unpack221 = load double, ptr %1460, align 8
  %.elt222 = getelementptr inbounds nuw i8, ptr %1460, i64 8
  %.unpack223 = load double, ptr %.elt222, align 8
  %1461 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.43, double noundef %.unpack221) #31
  %1462 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.44, double noundef %.unpack223) #31
  %putchar.i350 = tail call i32 @putchar(i32 105)
  %putchar.i351 = tail call i32 @putchar(i32 10)
  %1463 = load ptr, ptr @__bucle.src.13.complex_build, align 8
  %1464 = icmp eq ptr %1463, null
  br i1 %1464, label %bucle_arc_release.exit, label %do_release.i

do_release.i:                                     ; preds = %buchar_dynarray_addr1.exit349
  %hdr.i = getelementptr i8, ptr %1463, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 4
  %rc1.i = add i64 %rc.i, -1
  store i64 %rc1.i, ptr %hdr.i, align 4
  %1465 = icmp eq i64 %rc1.i, 0
  br i1 %1465, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %do_release.i
  %tidp.i = getelementptr i8, ptr %1463, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %1466 = add i32 %tid.i, -1
  %1467 = icmp ult i32 %1466, 63
  br i1 %1467, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %1468 = icmp eq ptr %desc.i, null
  br i1 %1468, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %1469 = icmp eq ptr %dtor.i, null
  br i1 %1469, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %1463)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @free(ptr %hdr.i)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %buchar_dynarray_addr1.exit349, %do_release.i, %skip_dtor.i
  %1470 = load ptr, ptr @__bucle.src.14.complex_matrix, align 8
  %1471 = icmp eq ptr %1470, null
  br i1 %1471, label %bucle_arc_release.exit368, label %do_release.i352

do_release.i352:                                  ; preds = %bucle_arc_release.exit
  %hdr.i353 = getelementptr i8, ptr %1470, i64 -16
  %rc.i354 = load i64, ptr %hdr.i353, align 4
  %rc1.i355 = add i64 %rc.i354, -1
  store i64 %rc1.i355, ptr %hdr.i353, align 4
  %1472 = icmp eq i64 %rc1.i355, 0
  br i1 %1472, label %do_free.i356, label %bucle_arc_release.exit368

do_free.i356:                                     ; preds = %do_release.i352
  %tidp.i357 = getelementptr i8, ptr %1470, i64 -8
  %tid.i358 = load i32, ptr %tidp.i357, align 4
  %1473 = add i32 %tid.i358, -1
  %1474 = icmp ult i32 %1473, 63
  br i1 %1474, label %lookup_desc.i360, label %skip_dtor.i359

lookup_desc.i360:                                 ; preds = %do_free.i356
  %idx.i361 = zext nneg i32 %tid.i358 to i64
  %slot.i362 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i361
  %desc.i363 = load ptr, ptr %slot.i362, align 8
  %1475 = icmp eq ptr %desc.i363, null
  br i1 %1475, label %skip_dtor.i359, label %read_dtor.i364

read_dtor.i364:                                   ; preds = %lookup_desc.i360
  %dtorp.i365 = getelementptr inbounds nuw i8, ptr %desc.i363, i64 16
  %dtor.i366 = load ptr, ptr %dtorp.i365, align 8
  %1476 = icmp eq ptr %dtor.i366, null
  br i1 %1476, label %skip_dtor.i359, label %call_dtor.i367

call_dtor.i367:                                   ; preds = %read_dtor.i364
  tail call void %dtor.i366(ptr nonnull %1470)
  br label %skip_dtor.i359

skip_dtor.i359:                                   ; preds = %call_dtor.i367, %read_dtor.i364, %lookup_desc.i360, %do_free.i356
  tail call void @free(ptr %hdr.i353)
  br label %bucle_arc_release.exit368

bucle_arc_release.exit368:                        ; preds = %bucle_arc_release.exit, %do_release.i352, %skip_dtor.i359
  %1477 = load ptr, ptr @__bucle.src.13.integer_build, align 8
  %1478 = icmp eq ptr %1477, null
  br i1 %1478, label %bucle_arc_release.exit385, label %do_release.i369

do_release.i369:                                  ; preds = %bucle_arc_release.exit368
  %hdr.i370 = getelementptr i8, ptr %1477, i64 -16
  %rc.i371 = load i64, ptr %hdr.i370, align 4
  %rc1.i372 = add i64 %rc.i371, -1
  store i64 %rc1.i372, ptr %hdr.i370, align 4
  %1479 = icmp eq i64 %rc1.i372, 0
  br i1 %1479, label %do_free.i373, label %bucle_arc_release.exit385

do_free.i373:                                     ; preds = %do_release.i369
  %tidp.i374 = getelementptr i8, ptr %1477, i64 -8
  %tid.i375 = load i32, ptr %tidp.i374, align 4
  %1480 = add i32 %tid.i375, -1
  %1481 = icmp ult i32 %1480, 63
  br i1 %1481, label %lookup_desc.i377, label %skip_dtor.i376

lookup_desc.i377:                                 ; preds = %do_free.i373
  %idx.i378 = zext nneg i32 %tid.i375 to i64
  %slot.i379 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i378
  %desc.i380 = load ptr, ptr %slot.i379, align 8
  %1482 = icmp eq ptr %desc.i380, null
  br i1 %1482, label %skip_dtor.i376, label %read_dtor.i381

read_dtor.i381:                                   ; preds = %lookup_desc.i377
  %dtorp.i382 = getelementptr inbounds nuw i8, ptr %desc.i380, i64 16
  %dtor.i383 = load ptr, ptr %dtorp.i382, align 8
  %1483 = icmp eq ptr %dtor.i383, null
  br i1 %1483, label %skip_dtor.i376, label %call_dtor.i384

call_dtor.i384:                                   ; preds = %read_dtor.i381
  tail call void %dtor.i383(ptr nonnull %1477)
  br label %skip_dtor.i376

skip_dtor.i376:                                   ; preds = %call_dtor.i384, %read_dtor.i381, %lookup_desc.i377, %do_free.i373
  tail call void @free(ptr %hdr.i370)
  br label %bucle_arc_release.exit385

bucle_arc_release.exit385:                        ; preds = %bucle_arc_release.exit368, %do_release.i369, %skip_dtor.i376
  %1484 = load ptr, ptr @__bucle.src.14.integer_matrix, align 8
  %1485 = icmp eq ptr %1484, null
  br i1 %1485, label %bucle_arc_release.exit402, label %do_release.i386

do_release.i386:                                  ; preds = %bucle_arc_release.exit385
  %hdr.i387 = getelementptr i8, ptr %1484, i64 -16
  %rc.i388 = load i64, ptr %hdr.i387, align 4
  %rc1.i389 = add i64 %rc.i388, -1
  store i64 %rc1.i389, ptr %hdr.i387, align 4
  %1486 = icmp eq i64 %rc1.i389, 0
  br i1 %1486, label %do_free.i390, label %bucle_arc_release.exit402

do_free.i390:                                     ; preds = %do_release.i386
  %tidp.i391 = getelementptr i8, ptr %1484, i64 -8
  %tid.i392 = load i32, ptr %tidp.i391, align 4
  %1487 = add i32 %tid.i392, -1
  %1488 = icmp ult i32 %1487, 63
  br i1 %1488, label %lookup_desc.i394, label %skip_dtor.i393

lookup_desc.i394:                                 ; preds = %do_free.i390
  %idx.i395 = zext nneg i32 %tid.i392 to i64
  %slot.i396 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i395
  %desc.i397 = load ptr, ptr %slot.i396, align 8
  %1489 = icmp eq ptr %desc.i397, null
  br i1 %1489, label %skip_dtor.i393, label %read_dtor.i398

read_dtor.i398:                                   ; preds = %lookup_desc.i394
  %dtorp.i399 = getelementptr inbounds nuw i8, ptr %desc.i397, i64 16
  %dtor.i400 = load ptr, ptr %dtorp.i399, align 8
  %1490 = icmp eq ptr %dtor.i400, null
  br i1 %1490, label %skip_dtor.i393, label %call_dtor.i401

call_dtor.i401:                                   ; preds = %read_dtor.i398
  tail call void %dtor.i400(ptr nonnull %1484)
  br label %skip_dtor.i393

skip_dtor.i393:                                   ; preds = %call_dtor.i401, %read_dtor.i398, %lookup_desc.i394, %do_free.i390
  tail call void @free(ptr %hdr.i387)
  br label %bucle_arc_release.exit402

bucle_arc_release.exit402:                        ; preds = %bucle_arc_release.exit385, %do_release.i386, %skip_dtor.i393
  %1491 = load ptr, ptr @__bucle.src.14.integer_vector, align 8
  %1492 = icmp eq ptr %1491, null
  br i1 %1492, label %bucle_arc_release.exit419, label %do_release.i403

do_release.i403:                                  ; preds = %bucle_arc_release.exit402
  %hdr.i404 = getelementptr i8, ptr %1491, i64 -16
  %rc.i405 = load i64, ptr %hdr.i404, align 4
  %rc1.i406 = add i64 %rc.i405, -1
  store i64 %rc1.i406, ptr %hdr.i404, align 4
  %1493 = icmp eq i64 %rc1.i406, 0
  br i1 %1493, label %do_free.i407, label %bucle_arc_release.exit419

do_free.i407:                                     ; preds = %do_release.i403
  %tidp.i408 = getelementptr i8, ptr %1491, i64 -8
  %tid.i409 = load i32, ptr %tidp.i408, align 4
  %1494 = add i32 %tid.i409, -1
  %1495 = icmp ult i32 %1494, 63
  br i1 %1495, label %lookup_desc.i411, label %skip_dtor.i410

lookup_desc.i411:                                 ; preds = %do_free.i407
  %idx.i412 = zext nneg i32 %tid.i409 to i64
  %slot.i413 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i412
  %desc.i414 = load ptr, ptr %slot.i413, align 8
  %1496 = icmp eq ptr %desc.i414, null
  br i1 %1496, label %skip_dtor.i410, label %read_dtor.i415

read_dtor.i415:                                   ; preds = %lookup_desc.i411
  %dtorp.i416 = getelementptr inbounds nuw i8, ptr %desc.i414, i64 16
  %dtor.i417 = load ptr, ptr %dtorp.i416, align 8
  %1497 = icmp eq ptr %dtor.i417, null
  br i1 %1497, label %skip_dtor.i410, label %call_dtor.i418

call_dtor.i418:                                   ; preds = %read_dtor.i415
  tail call void %dtor.i417(ptr nonnull %1491)
  br label %skip_dtor.i410

skip_dtor.i410:                                   ; preds = %call_dtor.i418, %read_dtor.i415, %lookup_desc.i411, %do_free.i407
  tail call void @free(ptr %hdr.i404)
  br label %bucle_arc_release.exit419

bucle_arc_release.exit419:                        ; preds = %bucle_arc_release.exit402, %do_release.i403, %skip_dtor.i410
  %1498 = load ptr, ptr @__bucle.src.14.complex_vector, align 8
  %1499 = icmp eq ptr %1498, null
  br i1 %1499, label %bucle_arc_release.exit436, label %do_release.i420

do_release.i420:                                  ; preds = %bucle_arc_release.exit419
  %hdr.i421 = getelementptr i8, ptr %1498, i64 -16
  %rc.i422 = load i64, ptr %hdr.i421, align 4
  %rc1.i423 = add i64 %rc.i422, -1
  store i64 %rc1.i423, ptr %hdr.i421, align 4
  %1500 = icmp eq i64 %rc1.i423, 0
  br i1 %1500, label %do_free.i424, label %bucle_arc_release.exit436

do_free.i424:                                     ; preds = %do_release.i420
  %tidp.i425 = getelementptr i8, ptr %1498, i64 -8
  %tid.i426 = load i32, ptr %tidp.i425, align 4
  %1501 = add i32 %tid.i426, -1
  %1502 = icmp ult i32 %1501, 63
  br i1 %1502, label %lookup_desc.i428, label %skip_dtor.i427

lookup_desc.i428:                                 ; preds = %do_free.i424
  %idx.i429 = zext nneg i32 %tid.i426 to i64
  %slot.i430 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i429
  %desc.i431 = load ptr, ptr %slot.i430, align 8
  %1503 = icmp eq ptr %desc.i431, null
  br i1 %1503, label %skip_dtor.i427, label %read_dtor.i432

read_dtor.i432:                                   ; preds = %lookup_desc.i428
  %dtorp.i433 = getelementptr inbounds nuw i8, ptr %desc.i431, i64 16
  %dtor.i434 = load ptr, ptr %dtorp.i433, align 8
  %1504 = icmp eq ptr %dtor.i434, null
  br i1 %1504, label %skip_dtor.i427, label %call_dtor.i435

call_dtor.i435:                                   ; preds = %read_dtor.i432
  tail call void %dtor.i434(ptr nonnull %1498)
  br label %skip_dtor.i427

skip_dtor.i427:                                   ; preds = %call_dtor.i435, %read_dtor.i432, %lookup_desc.i428, %do_free.i424
  tail call void @free(ptr %hdr.i421)
  br label %bucle_arc_release.exit436

bucle_arc_release.exit436:                        ; preds = %bucle_arc_release.exit419, %do_release.i420, %skip_dtor.i427
  %1505 = load ptr, ptr @__bucle.src.15.complex_product, align 8
  %1506 = icmp eq ptr %1505, null
  br i1 %1506, label %bucle_arc_release.exit453, label %do_release.i437

do_release.i437:                                  ; preds = %bucle_arc_release.exit436
  %hdr.i438 = getelementptr i8, ptr %1505, i64 -16
  %rc.i439 = load i64, ptr %hdr.i438, align 4
  %rc1.i440 = add i64 %rc.i439, -1
  store i64 %rc1.i440, ptr %hdr.i438, align 4
  %1507 = icmp eq i64 %rc1.i440, 0
  br i1 %1507, label %do_free.i441, label %bucle_arc_release.exit453

do_free.i441:                                     ; preds = %do_release.i437
  %tidp.i442 = getelementptr i8, ptr %1505, i64 -8
  %tid.i443 = load i32, ptr %tidp.i442, align 4
  %1508 = add i32 %tid.i443, -1
  %1509 = icmp ult i32 %1508, 63
  br i1 %1509, label %lookup_desc.i445, label %skip_dtor.i444

lookup_desc.i445:                                 ; preds = %do_free.i441
  %idx.i446 = zext nneg i32 %tid.i443 to i64
  %slot.i447 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i446
  %desc.i448 = load ptr, ptr %slot.i447, align 8
  %1510 = icmp eq ptr %desc.i448, null
  br i1 %1510, label %skip_dtor.i444, label %read_dtor.i449

read_dtor.i449:                                   ; preds = %lookup_desc.i445
  %dtorp.i450 = getelementptr inbounds nuw i8, ptr %desc.i448, i64 16
  %dtor.i451 = load ptr, ptr %dtorp.i450, align 8
  %1511 = icmp eq ptr %dtor.i451, null
  br i1 %1511, label %skip_dtor.i444, label %call_dtor.i452

call_dtor.i452:                                   ; preds = %read_dtor.i449
  tail call void %dtor.i451(ptr nonnull %1505)
  br label %skip_dtor.i444

skip_dtor.i444:                                   ; preds = %call_dtor.i452, %read_dtor.i449, %lookup_desc.i445, %do_free.i441
  tail call void @free(ptr %hdr.i438)
  br label %bucle_arc_release.exit453

bucle_arc_release.exit453:                        ; preds = %bucle_arc_release.exit436, %do_release.i437, %skip_dtor.i444
  %1512 = load ptr, ptr @__bucle.src.13.mixed_product, align 8
  %1513 = icmp eq ptr %1512, null
  br i1 %1513, label %bucle_arc_release.exit470, label %do_release.i454

do_release.i454:                                  ; preds = %bucle_arc_release.exit453
  %hdr.i455 = getelementptr i8, ptr %1512, i64 -16
  %rc.i456 = load i64, ptr %hdr.i455, align 4
  %rc1.i457 = add i64 %rc.i456, -1
  store i64 %rc1.i457, ptr %hdr.i455, align 4
  %1514 = icmp eq i64 %rc1.i457, 0
  br i1 %1514, label %do_free.i458, label %bucle_arc_release.exit470

do_free.i458:                                     ; preds = %do_release.i454
  %tidp.i459 = getelementptr i8, ptr %1512, i64 -8
  %tid.i460 = load i32, ptr %tidp.i459, align 4
  %1515 = add i32 %tid.i460, -1
  %1516 = icmp ult i32 %1515, 63
  br i1 %1516, label %lookup_desc.i462, label %skip_dtor.i461

lookup_desc.i462:                                 ; preds = %do_free.i458
  %idx.i463 = zext nneg i32 %tid.i460 to i64
  %slot.i464 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i463
  %desc.i465 = load ptr, ptr %slot.i464, align 8
  %1517 = icmp eq ptr %desc.i465, null
  br i1 %1517, label %skip_dtor.i461, label %read_dtor.i466

read_dtor.i466:                                   ; preds = %lookup_desc.i462
  %dtorp.i467 = getelementptr inbounds nuw i8, ptr %desc.i465, i64 16
  %dtor.i468 = load ptr, ptr %dtorp.i467, align 8
  %1518 = icmp eq ptr %dtor.i468, null
  br i1 %1518, label %skip_dtor.i461, label %call_dtor.i469

call_dtor.i469:                                   ; preds = %read_dtor.i466
  tail call void %dtor.i468(ptr nonnull %1512)
  br label %skip_dtor.i461

skip_dtor.i461:                                   ; preds = %call_dtor.i469, %read_dtor.i466, %lookup_desc.i462, %do_free.i458
  tail call void @free(ptr %hdr.i455)
  br label %bucle_arc_release.exit470

bucle_arc_release.exit470:                        ; preds = %bucle_arc_release.exit453, %do_release.i454, %skip_dtor.i461
  %1519 = load ptr, ptr @__bucle.src.5.added, align 8
  %1520 = icmp eq ptr %1519, null
  br i1 %1520, label %bucle_arc_release.exit487, label %do_release.i471

do_release.i471:                                  ; preds = %bucle_arc_release.exit470
  %hdr.i472 = getelementptr i8, ptr %1519, i64 -16
  %rc.i473 = load i64, ptr %hdr.i472, align 4
  %rc1.i474 = add i64 %rc.i473, -1
  store i64 %rc1.i474, ptr %hdr.i472, align 4
  %1521 = icmp eq i64 %rc1.i474, 0
  br i1 %1521, label %do_free.i475, label %bucle_arc_release.exit487

do_free.i475:                                     ; preds = %do_release.i471
  %tidp.i476 = getelementptr i8, ptr %1519, i64 -8
  %tid.i477 = load i32, ptr %tidp.i476, align 4
  %1522 = add i32 %tid.i477, -1
  %1523 = icmp ult i32 %1522, 63
  br i1 %1523, label %lookup_desc.i479, label %skip_dtor.i478

lookup_desc.i479:                                 ; preds = %do_free.i475
  %idx.i480 = zext nneg i32 %tid.i477 to i64
  %slot.i481 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i480
  %desc.i482 = load ptr, ptr %slot.i481, align 8
  %1524 = icmp eq ptr %desc.i482, null
  br i1 %1524, label %skip_dtor.i478, label %read_dtor.i483

read_dtor.i483:                                   ; preds = %lookup_desc.i479
  %dtorp.i484 = getelementptr inbounds nuw i8, ptr %desc.i482, i64 16
  %dtor.i485 = load ptr, ptr %dtorp.i484, align 8
  %1525 = icmp eq ptr %dtor.i485, null
  br i1 %1525, label %skip_dtor.i478, label %call_dtor.i486

call_dtor.i486:                                   ; preds = %read_dtor.i483
  tail call void %dtor.i485(ptr nonnull %1519)
  br label %skip_dtor.i478

skip_dtor.i478:                                   ; preds = %call_dtor.i486, %read_dtor.i483, %lookup_desc.i479, %do_free.i475
  tail call void @free(ptr %hdr.i472)
  br label %bucle_arc_release.exit487

bucle_arc_release.exit487:                        ; preds = %bucle_arc_release.exit470, %do_release.i471, %skip_dtor.i478
  %1526 = load ptr, ptr @__bucle.src.10.subtracted, align 8
  %1527 = icmp eq ptr %1526, null
  br i1 %1527, label %bucle_arc_release.exit504, label %do_release.i488

do_release.i488:                                  ; preds = %bucle_arc_release.exit487
  %hdr.i489 = getelementptr i8, ptr %1526, i64 -16
  %rc.i490 = load i64, ptr %hdr.i489, align 4
  %rc1.i491 = add i64 %rc.i490, -1
  store i64 %rc1.i491, ptr %hdr.i489, align 4
  %1528 = icmp eq i64 %rc1.i491, 0
  br i1 %1528, label %do_free.i492, label %bucle_arc_release.exit504

do_free.i492:                                     ; preds = %do_release.i488
  %tidp.i493 = getelementptr i8, ptr %1526, i64 -8
  %tid.i494 = load i32, ptr %tidp.i493, align 4
  %1529 = add i32 %tid.i494, -1
  %1530 = icmp ult i32 %1529, 63
  br i1 %1530, label %lookup_desc.i496, label %skip_dtor.i495

lookup_desc.i496:                                 ; preds = %do_free.i492
  %idx.i497 = zext nneg i32 %tid.i494 to i64
  %slot.i498 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i497
  %desc.i499 = load ptr, ptr %slot.i498, align 8
  %1531 = icmp eq ptr %desc.i499, null
  br i1 %1531, label %skip_dtor.i495, label %read_dtor.i500

read_dtor.i500:                                   ; preds = %lookup_desc.i496
  %dtorp.i501 = getelementptr inbounds nuw i8, ptr %desc.i499, i64 16
  %dtor.i502 = load ptr, ptr %dtorp.i501, align 8
  %1532 = icmp eq ptr %dtor.i502, null
  br i1 %1532, label %skip_dtor.i495, label %call_dtor.i503

call_dtor.i503:                                   ; preds = %read_dtor.i500
  tail call void %dtor.i502(ptr nonnull %1526)
  br label %skip_dtor.i495

skip_dtor.i495:                                   ; preds = %call_dtor.i503, %read_dtor.i500, %lookup_desc.i496, %do_free.i492
  tail call void @free(ptr %hdr.i489)
  br label %bucle_arc_release.exit504

bucle_arc_release.exit504:                        ; preds = %bucle_arc_release.exit487, %do_release.i488, %skip_dtor.i495
  %1533 = load ptr, ptr @__bucle.src.10.multiplied, align 8
  %1534 = icmp eq ptr %1533, null
  br i1 %1534, label %bucle_arc_release.exit521, label %do_release.i505

do_release.i505:                                  ; preds = %bucle_arc_release.exit504
  %hdr.i506 = getelementptr i8, ptr %1533, i64 -16
  %rc.i507 = load i64, ptr %hdr.i506, align 4
  %rc1.i508 = add i64 %rc.i507, -1
  store i64 %rc1.i508, ptr %hdr.i506, align 4
  %1535 = icmp eq i64 %rc1.i508, 0
  br i1 %1535, label %do_free.i509, label %bucle_arc_release.exit521

do_free.i509:                                     ; preds = %do_release.i505
  %tidp.i510 = getelementptr i8, ptr %1533, i64 -8
  %tid.i511 = load i32, ptr %tidp.i510, align 4
  %1536 = add i32 %tid.i511, -1
  %1537 = icmp ult i32 %1536, 63
  br i1 %1537, label %lookup_desc.i513, label %skip_dtor.i512

lookup_desc.i513:                                 ; preds = %do_free.i509
  %idx.i514 = zext nneg i32 %tid.i511 to i64
  %slot.i515 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i514
  %desc.i516 = load ptr, ptr %slot.i515, align 8
  %1538 = icmp eq ptr %desc.i516, null
  br i1 %1538, label %skip_dtor.i512, label %read_dtor.i517

read_dtor.i517:                                   ; preds = %lookup_desc.i513
  %dtorp.i518 = getelementptr inbounds nuw i8, ptr %desc.i516, i64 16
  %dtor.i519 = load ptr, ptr %dtorp.i518, align 8
  %1539 = icmp eq ptr %dtor.i519, null
  br i1 %1539, label %skip_dtor.i512, label %call_dtor.i520

call_dtor.i520:                                   ; preds = %read_dtor.i517
  tail call void %dtor.i519(ptr nonnull %1533)
  br label %skip_dtor.i512

skip_dtor.i512:                                   ; preds = %call_dtor.i520, %read_dtor.i517, %lookup_desc.i513, %do_free.i509
  tail call void @free(ptr %hdr.i506)
  br label %bucle_arc_release.exit521

bucle_arc_release.exit521:                        ; preds = %bucle_arc_release.exit504, %do_release.i505, %skip_dtor.i512
  %1540 = load ptr, ptr @__bucle.src.6.scaled, align 8
  %1541 = icmp eq ptr %1540, null
  br i1 %1541, label %bucle_arc_release.exit538, label %do_release.i522

do_release.i522:                                  ; preds = %bucle_arc_release.exit521
  %hdr.i523 = getelementptr i8, ptr %1540, i64 -16
  %rc.i524 = load i64, ptr %hdr.i523, align 4
  %rc1.i525 = add i64 %rc.i524, -1
  store i64 %rc1.i525, ptr %hdr.i523, align 4
  %1542 = icmp eq i64 %rc1.i525, 0
  br i1 %1542, label %do_free.i526, label %bucle_arc_release.exit538

do_free.i526:                                     ; preds = %do_release.i522
  %tidp.i527 = getelementptr i8, ptr %1540, i64 -8
  %tid.i528 = load i32, ptr %tidp.i527, align 4
  %1543 = add i32 %tid.i528, -1
  %1544 = icmp ult i32 %1543, 63
  br i1 %1544, label %lookup_desc.i530, label %skip_dtor.i529

lookup_desc.i530:                                 ; preds = %do_free.i526
  %idx.i531 = zext nneg i32 %tid.i528 to i64
  %slot.i532 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i531
  %desc.i533 = load ptr, ptr %slot.i532, align 8
  %1545 = icmp eq ptr %desc.i533, null
  br i1 %1545, label %skip_dtor.i529, label %read_dtor.i534

read_dtor.i534:                                   ; preds = %lookup_desc.i530
  %dtorp.i535 = getelementptr inbounds nuw i8, ptr %desc.i533, i64 16
  %dtor.i536 = load ptr, ptr %dtorp.i535, align 8
  %1546 = icmp eq ptr %dtor.i536, null
  br i1 %1546, label %skip_dtor.i529, label %call_dtor.i537

call_dtor.i537:                                   ; preds = %read_dtor.i534
  tail call void %dtor.i536(ptr nonnull %1540)
  br label %skip_dtor.i529

skip_dtor.i529:                                   ; preds = %call_dtor.i537, %read_dtor.i534, %lookup_desc.i530, %do_free.i526
  tail call void @free(ptr %hdr.i523)
  br label %bucle_arc_release.exit538

bucle_arc_release.exit538:                        ; preds = %bucle_arc_release.exit521, %do_release.i522, %skip_dtor.i529
  %1547 = load ptr, ptr @__bucle.src.7.divided, align 8
  %1548 = icmp eq ptr %1547, null
  br i1 %1548, label %bucle_arc_release.exit555, label %do_release.i539

do_release.i539:                                  ; preds = %bucle_arc_release.exit538
  %hdr.i540 = getelementptr i8, ptr %1547, i64 -16
  %rc.i541 = load i64, ptr %hdr.i540, align 4
  %rc1.i542 = add i64 %rc.i541, -1
  store i64 %rc1.i542, ptr %hdr.i540, align 4
  %1549 = icmp eq i64 %rc1.i542, 0
  br i1 %1549, label %do_free.i543, label %bucle_arc_release.exit555

do_free.i543:                                     ; preds = %do_release.i539
  %tidp.i544 = getelementptr i8, ptr %1547, i64 -8
  %tid.i545 = load i32, ptr %tidp.i544, align 4
  %1550 = add i32 %tid.i545, -1
  %1551 = icmp ult i32 %1550, 63
  br i1 %1551, label %lookup_desc.i547, label %skip_dtor.i546

lookup_desc.i547:                                 ; preds = %do_free.i543
  %idx.i548 = zext nneg i32 %tid.i545 to i64
  %slot.i549 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i548
  %desc.i550 = load ptr, ptr %slot.i549, align 8
  %1552 = icmp eq ptr %desc.i550, null
  br i1 %1552, label %skip_dtor.i546, label %read_dtor.i551

read_dtor.i551:                                   ; preds = %lookup_desc.i547
  %dtorp.i552 = getelementptr inbounds nuw i8, ptr %desc.i550, i64 16
  %dtor.i553 = load ptr, ptr %dtorp.i552, align 8
  %1553 = icmp eq ptr %dtor.i553, null
  br i1 %1553, label %skip_dtor.i546, label %call_dtor.i554

call_dtor.i554:                                   ; preds = %read_dtor.i551
  tail call void %dtor.i553(ptr nonnull %1547)
  br label %skip_dtor.i546

skip_dtor.i546:                                   ; preds = %call_dtor.i554, %read_dtor.i551, %lookup_desc.i547, %do_free.i543
  tail call void @free(ptr %hdr.i540)
  br label %bucle_arc_release.exit555

bucle_arc_release.exit555:                        ; preds = %bucle_arc_release.exit538, %do_release.i539, %skip_dtor.i546
  %1554 = load ptr, ptr @__bucle.src.10.transposed, align 8
  %1555 = icmp eq ptr %1554, null
  br i1 %1555, label %bucle_arc_release.exit572, label %do_release.i556

do_release.i556:                                  ; preds = %bucle_arc_release.exit555
  %hdr.i557 = getelementptr i8, ptr %1554, i64 -16
  %rc.i558 = load i64, ptr %hdr.i557, align 4
  %rc1.i559 = add i64 %rc.i558, -1
  store i64 %rc1.i559, ptr %hdr.i557, align 4
  %1556 = icmp eq i64 %rc1.i559, 0
  br i1 %1556, label %do_free.i560, label %bucle_arc_release.exit572

do_free.i560:                                     ; preds = %do_release.i556
  %tidp.i561 = getelementptr i8, ptr %1554, i64 -8
  %tid.i562 = load i32, ptr %tidp.i561, align 4
  %1557 = add i32 %tid.i562, -1
  %1558 = icmp ult i32 %1557, 63
  br i1 %1558, label %lookup_desc.i564, label %skip_dtor.i563

lookup_desc.i564:                                 ; preds = %do_free.i560
  %idx.i565 = zext nneg i32 %tid.i562 to i64
  %slot.i566 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i565
  %desc.i567 = load ptr, ptr %slot.i566, align 8
  %1559 = icmp eq ptr %desc.i567, null
  br i1 %1559, label %skip_dtor.i563, label %read_dtor.i568

read_dtor.i568:                                   ; preds = %lookup_desc.i564
  %dtorp.i569 = getelementptr inbounds nuw i8, ptr %desc.i567, i64 16
  %dtor.i570 = load ptr, ptr %dtorp.i569, align 8
  %1560 = icmp eq ptr %dtor.i570, null
  br i1 %1560, label %skip_dtor.i563, label %call_dtor.i571

call_dtor.i571:                                   ; preds = %read_dtor.i568
  tail call void %dtor.i570(ptr nonnull %1554)
  br label %skip_dtor.i563

skip_dtor.i563:                                   ; preds = %call_dtor.i571, %read_dtor.i568, %lookup_desc.i564, %do_free.i560
  tail call void @free(ptr %hdr.i557)
  br label %bucle_arc_release.exit572

bucle_arc_release.exit572:                        ; preds = %bucle_arc_release.exit555, %do_release.i556, %skip_dtor.i563
  %1561 = load ptr, ptr @__bucle.src.9.adjointed, align 8
  %1562 = icmp eq ptr %1561, null
  br i1 %1562, label %bucle_arc_release.exit589, label %do_release.i573

do_release.i573:                                  ; preds = %bucle_arc_release.exit572
  %hdr.i574 = getelementptr i8, ptr %1561, i64 -16
  %rc.i575 = load i64, ptr %hdr.i574, align 4
  %rc1.i576 = add i64 %rc.i575, -1
  store i64 %rc1.i576, ptr %hdr.i574, align 4
  %1563 = icmp eq i64 %rc1.i576, 0
  br i1 %1563, label %do_free.i577, label %bucle_arc_release.exit589

do_free.i577:                                     ; preds = %do_release.i573
  %tidp.i578 = getelementptr i8, ptr %1561, i64 -8
  %tid.i579 = load i32, ptr %tidp.i578, align 4
  %1564 = add i32 %tid.i579, -1
  %1565 = icmp ult i32 %1564, 63
  br i1 %1565, label %lookup_desc.i581, label %skip_dtor.i580

lookup_desc.i581:                                 ; preds = %do_free.i577
  %idx.i582 = zext nneg i32 %tid.i579 to i64
  %slot.i583 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i582
  %desc.i584 = load ptr, ptr %slot.i583, align 8
  %1566 = icmp eq ptr %desc.i584, null
  br i1 %1566, label %skip_dtor.i580, label %read_dtor.i585

read_dtor.i585:                                   ; preds = %lookup_desc.i581
  %dtorp.i586 = getelementptr inbounds nuw i8, ptr %desc.i584, i64 16
  %dtor.i587 = load ptr, ptr %dtorp.i586, align 8
  %1567 = icmp eq ptr %dtor.i587, null
  br i1 %1567, label %skip_dtor.i580, label %call_dtor.i588

call_dtor.i588:                                   ; preds = %read_dtor.i585
  tail call void %dtor.i587(ptr nonnull %1561)
  br label %skip_dtor.i580

skip_dtor.i580:                                   ; preds = %call_dtor.i588, %read_dtor.i585, %lookup_desc.i581, %do_free.i577
  tail call void @free(ptr %hdr.i574)
  br label %bucle_arc_release.exit589

bucle_arc_release.exit589:                        ; preds = %bucle_arc_release.exit572, %do_release.i573, %skip_dtor.i580
  %1568 = load ptr, ptr @__bucle.src.12.product_into, align 8
  %1569 = icmp eq ptr %1568, null
  br i1 %1569, label %bucle_arc_release.exit606, label %do_release.i590

do_release.i590:                                  ; preds = %bucle_arc_release.exit589
  %hdr.i591 = getelementptr i8, ptr %1568, i64 -16
  %rc.i592 = load i64, ptr %hdr.i591, align 4
  %rc1.i593 = add i64 %rc.i592, -1
  store i64 %rc1.i593, ptr %hdr.i591, align 4
  %1570 = icmp eq i64 %rc1.i593, 0
  br i1 %1570, label %do_free.i594, label %bucle_arc_release.exit606

do_free.i594:                                     ; preds = %do_release.i590
  %tidp.i595 = getelementptr i8, ptr %1568, i64 -8
  %tid.i596 = load i32, ptr %tidp.i595, align 4
  %1571 = add i32 %tid.i596, -1
  %1572 = icmp ult i32 %1571, 63
  br i1 %1572, label %lookup_desc.i598, label %skip_dtor.i597

lookup_desc.i598:                                 ; preds = %do_free.i594
  %idx.i599 = zext nneg i32 %tid.i596 to i64
  %slot.i600 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i599
  %desc.i601 = load ptr, ptr %slot.i600, align 8
  %1573 = icmp eq ptr %desc.i601, null
  br i1 %1573, label %skip_dtor.i597, label %read_dtor.i602

read_dtor.i602:                                   ; preds = %lookup_desc.i598
  %dtorp.i603 = getelementptr inbounds nuw i8, ptr %desc.i601, i64 16
  %dtor.i604 = load ptr, ptr %dtorp.i603, align 8
  %1574 = icmp eq ptr %dtor.i604, null
  br i1 %1574, label %skip_dtor.i597, label %call_dtor.i605

call_dtor.i605:                                   ; preds = %read_dtor.i602
  tail call void %dtor.i604(ptr nonnull %1568)
  br label %skip_dtor.i597

skip_dtor.i597:                                   ; preds = %call_dtor.i605, %read_dtor.i602, %lookup_desc.i598, %do_free.i594
  tail call void @free(ptr %hdr.i591)
  br label %bucle_arc_release.exit606

bucle_arc_release.exit606:                        ; preds = %bucle_arc_release.exit589, %do_release.i590, %skip_dtor.i597
  %1575 = load ptr, ptr @__bucle.src.14.transpose_into, align 8
  %1576 = icmp eq ptr %1575, null
  br i1 %1576, label %bucle_arc_release.exit623, label %do_release.i607

do_release.i607:                                  ; preds = %bucle_arc_release.exit606
  %hdr.i608 = getelementptr i8, ptr %1575, i64 -16
  %rc.i609 = load i64, ptr %hdr.i608, align 4
  %rc1.i610 = add i64 %rc.i609, -1
  store i64 %rc1.i610, ptr %hdr.i608, align 4
  %1577 = icmp eq i64 %rc1.i610, 0
  br i1 %1577, label %do_free.i611, label %bucle_arc_release.exit623

do_free.i611:                                     ; preds = %do_release.i607
  %tidp.i612 = getelementptr i8, ptr %1575, i64 -8
  %tid.i613 = load i32, ptr %tidp.i612, align 4
  %1578 = add i32 %tid.i613, -1
  %1579 = icmp ult i32 %1578, 63
  br i1 %1579, label %lookup_desc.i615, label %skip_dtor.i614

lookup_desc.i615:                                 ; preds = %do_free.i611
  %idx.i616 = zext nneg i32 %tid.i613 to i64
  %slot.i617 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i616
  %desc.i618 = load ptr, ptr %slot.i617, align 8
  %1580 = icmp eq ptr %desc.i618, null
  br i1 %1580, label %skip_dtor.i614, label %read_dtor.i619

read_dtor.i619:                                   ; preds = %lookup_desc.i615
  %dtorp.i620 = getelementptr inbounds nuw i8, ptr %desc.i618, i64 16
  %dtor.i621 = load ptr, ptr %dtorp.i620, align 8
  %1581 = icmp eq ptr %dtor.i621, null
  br i1 %1581, label %skip_dtor.i614, label %call_dtor.i622

call_dtor.i622:                                   ; preds = %read_dtor.i619
  tail call void %dtor.i621(ptr nonnull %1575)
  br label %skip_dtor.i614

skip_dtor.i614:                                   ; preds = %call_dtor.i622, %read_dtor.i619, %lookup_desc.i615, %do_free.i611
  tail call void @free(ptr %hdr.i608)
  br label %bucle_arc_release.exit623

bucle_arc_release.exit623:                        ; preds = %bucle_arc_release.exit606, %do_release.i607, %skip_dtor.i614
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
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.122, i64 noundef %0) #31
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_f64_noeol(double noundef %0) local_unnamed_addr #3 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.43, double noundef %0) #31
  ret void
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smax.i64(i64, i64) #4

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #5

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @buchar_linalg_extent_error(ptr noundef %0, ptr noundef %1, i64 noundef %2, i64 noundef %3) local_unnamed_addr #6 {
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.15.142, ptr noundef nonnull @.str.2.118) #31
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.15.142, ptr noundef %0) #31
  %7 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.15.142, ptr noundef nonnull @.str.17) #31
  %8 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.15.142, ptr noundef %1) #31
  %9 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.15.142, ptr noundef nonnull @.str.18) #31
  %10 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.122, i64 noundef %3) #31
  %11 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.15.142, ptr noundef nonnull @.str.19) #31
  %12 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.122, i64 noundef %2) #31
  %putchar = tail call i32 @putchar(i32 10)
  tail call void @exit(i32 noundef 1) #33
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
  %.not.not.not = icmp eq i64 %21, %14
  br i1 %.not.not.not, label %29, label %32

23:                                               ; preds = %18
  %24 = sub i64 %21, %14
  %25 = srem i64 %24, %16
  %26 = sdiv i64 %24, %16
  %27 = icmp ne i64 %25, 0
  %28 = icmp uge i64 %26, %6
  %.not6 = or i1 %27, %28
  br i1 %.not6, label %32, label %29

29:                                               ; preds = %23, %22
  %30 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.15.142, ptr noundef nonnull @.str.2.118) #31
  %31 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.15.142, ptr noundef %0) #31
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #33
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
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.15.142, ptr noundef nonnull @.str.2.118) #31
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.15.142, ptr noundef %0) #31
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.15.142, ptr noundef nonnull @.str.17) #31
  switch i32 %1, label %19 [
    i32 1, label %7
    i32 2, label %9
    i32 3, label %11
    i32 4, label %13
    i32 5, label %15
    i32 6, label %17
  ]

7:                                                ; preds = %3
  %8 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.15.142, ptr noundef nonnull @.str.22) #31
  br label %23

9:                                                ; preds = %3
  %10 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.15.142, ptr noundef nonnull @.str.23) #31
  br label %23

11:                                               ; preds = %3
  %12 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.15.142, ptr noundef nonnull @.str.24) #31
  br label %23

13:                                               ; preds = %3
  %14 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.15.142, ptr noundef nonnull @.str.25) #31
  br label %23

15:                                               ; preds = %3
  %16 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.15.142, ptr noundef nonnull @.str.26) #31
  br label %23

17:                                               ; preds = %3
  %18 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.15.142, ptr noundef nonnull @.str.27) #31
  br label %23

19:                                               ; preds = %3
  %20 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.15.142, ptr noundef nonnull @.str.28) #31
  %21 = sext i32 %1 to i64
  %22 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.122, i64 noundef %21) #31
  br label %23

23:                                               ; preds = %19, %17, %15, %13, %11, %9, %7
  %24 = icmp sgt i64 %2, -1
  br i1 %24, label %25, label %28

25:                                               ; preds = %23
  %26 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.15.142, ptr noundef nonnull @.str.29) #31
  %27 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.122, i64 noundef %2) #31
  br label %28

28:                                               ; preds = %25, %23
  %putchar = tail call i32 @putchar(i32 10)
  tail call void @exit(i32 noundef 1) #33
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @buchar_sparse_index_error(i64 noundef %0, i64 noundef %1) local_unnamed_addr #6 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.15.142, ptr noundef nonnull @.str.32) #31
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.122, i64 noundef %0) #31
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.15.142, ptr noundef nonnull @.str.33) #31
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.122, i64 noundef %1) #31
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.165)
  tail call void @exit(i32 noundef 1) #33
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @buchar_sparse_absent_error(i64 noundef %0, i64 noundef %1) local_unnamed_addr #6 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.15.142, ptr noundef nonnull @.str.35) #31
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.122, i64 noundef %0) #31
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.15.142, ptr noundef nonnull @.str.33) #31
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.122, i64 noundef %1) #31
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.166)
  tail call void @exit(i32 noundef 1) #33
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @buchar_sparse_coord_error() local_unnamed_addr #6 {
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.167)
  tail call void @exit(i32 noundef 1) #33
  unreachable
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_complex_noeol(double noundef %0, double noundef %1) local_unnamed_addr #3 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.43, double noundef %0) #31
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.44, double noundef %1) #31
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
  tail call void %3(i64 2, ptr %slot.i) #31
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
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.48, i64 noundef %11) #31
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.48) #31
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
  %.not61.not.not = icmp eq i64 %33, %0
  br i1 %.not61.not.not, label %.loopexit14, label %.preheader

34:                                               ; preds = %12
  %35 = add nuw nsw i64 %7, 1
  %.not.not.not = icmp eq i64 %35, %0
  br i1 %.not.not.not, label %.loopexit14, label %.preheader, !llvm.loop !145

36:                                               ; preds = %5
  %37 = icmp slt i64 %21, 0
  br i1 %37, label %38, label %.loopexit14

38:                                               ; preds = %36
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.48, i64 noundef %21) #31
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
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.48, i64 noundef %39) #31
  unreachable

45:                                               ; preds = %.loopexit14, %41
  %46 = mul i64 %39, %1
  %47 = tail call i64 @llvm.umax.i64(i64 %46, i64 1)
  %48 = shl i64 %0, 3
  %49 = sub i64 9223372036854775736, %48
  %50 = icmp ugt i64 %47, %49
  br i1 %50, label %51, label %52

51:                                               ; preds = %45
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.48, i64 noundef %39) #31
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
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.48, i64 noundef range(i64 1, 0) %47) #31
  unreachable

63:                                               ; preds = %59
  %64 = add i64 %48, 71
  %65 = add i64 %64, %47
  %66 = icmp slt i64 %65, 0
  br i1 %66, label %67, label %68

67:                                               ; preds = %63
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.48, i64 noundef %65) #31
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.48) #31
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
  %scevgep78 = getelementptr nuw i8, ptr %2, i64 %98
  %100 = sub i64 %48, %98
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 8 %scevgep, ptr align 8 %scevgep78, i64 %100, i1 false), !tbaa !149
  %.pre = load i64, ptr %78, align 8, !tbaa !90
  %.pre79 = shl i64 %.pre, 3
  br label %.loopexit

.loopexit:                                        ; preds = %.loopexit.loopexit, %95, %dynarray_alloc.exit
  %.pre-phi = phi i64 [ %.pre79, %.loopexit.loopexit ], [ %48, %95 ], [ %48, %dynarray_alloc.exit ]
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
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.15.142, ptr noundef nonnull @.str.2.50) #31
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.122, i64 noundef %0) #31
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.15.142, ptr noundef nonnull @.str.3.51) #31
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.122, i64 noundef %1) #31
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.168)
  tail call void @exit(i32 noundef 1) #33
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.82) #31
  unreachable

19:                                               ; preds = %bucle_arc_alloc.exit
  %20 = icmp slt i64 %0, 0
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %payload.i, i8 0, i64 16, i1 false)
  br i1 %20, label %21, label %22

21:                                               ; preds = %19
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.82, i64 noundef %0) #31
  unreachable

22:                                               ; preds = %19
  %23 = icmp samesign ugt i64 %0, 2305843009213693951
  br i1 %23, label %24, label %25

24:                                               ; preds = %22
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.82, i64 noundef %0) #31
  unreachable

25:                                               ; preds = %22
  %26 = tail call i64 @llvm.umax.i64(i64 %0, i64 1)
  %27 = tail call ptr @calloc(i64 noundef %26, i64 noundef 8) #32
  %28 = icmp eq ptr %27, null
  br i1 %28, label %29, label %30

29:                                               ; preds = %25
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.82) #31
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

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_sparsearray_set_extent(ptr noundef readonly captures(none) %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #3 {
  %4 = icmp slt i64 %2, 0
  br i1 %4, label %5, label %6

5:                                                ; preds = %3
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.82, i64 noundef %2) #31
  unreachable

6:                                                ; preds = %3
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %8 = load ptr, ptr %7, align 8, !tbaa !26
  %9 = getelementptr inbounds i64, ptr %8, i64 %1
  store i64 %2, ptr %9, align 8, !tbaa !31
  ret void
}

; Function Attrs: nounwind uwtable
define dso_local void @buchar_sparsearray_add(ptr noundef captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #24 {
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
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.1.83, i64 noundef %18) #31
  unreachable

21:                                               ; preds = %13
  %22 = icmp samesign ugt i64 %18, 2305843009213693951
  br i1 %22, label %23, label %24

23:                                               ; preds = %21
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.1.83, i64 noundef %18) #31
  unreachable

24:                                               ; preds = %21
  %25 = shl nuw i64 %18, 3
  %26 = tail call i64 @llvm.umax.i64(i64 %25, i64 1)
  %27 = tail call ptr @realloc(ptr noundef %17, i64 noundef %26) #34
  %28 = icmp eq ptr %27, null
  br i1 %28, label %29, label %30

29:                                               ; preds = %24
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.1.83) #31
  unreachable

30:                                               ; preds = %24
  store ptr %27, ptr %0, align 8, !tbaa !33
  %31 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %32 = load ptr, ptr %31, align 8, !tbaa !43
  %33 = icmp slt i64 %16, 0
  br i1 %33, label %34, label %35

34:                                               ; preds = %30
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.1.83, i64 noundef %16) #31
  unreachable

35:                                               ; preds = %30
  %36 = icmp eq i64 %9, 0
  br i1 %36, label %41, label %37

37:                                               ; preds = %35
  %38 = tail call { i64, i1 } @llvm.umul.with.overflow.i64(i64 %9, i64 %16)
  %39 = extractvalue { i64, i1 } %38, 1
  br i1 %39, label %40, label %41

40:                                               ; preds = %37
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.1.83, i64 noundef %16) #31
  unreachable

41:                                               ; preds = %35, %37
  %42 = mul i64 %16, %9
  %43 = tail call i64 @llvm.umax.i64(i64 %42, i64 1)
  %44 = tail call ptr @realloc(ptr noundef %32, i64 noundef %43) #34
  %45 = icmp eq ptr %44, null
  br i1 %45, label %46, label %47

46:                                               ; preds = %41
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.1.83) #31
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
  %4 = icmp ugt i64 %0, 9223372036854775806
  br i1 %4, label %5, label %6

5:                                                ; preds = %3
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.84, i64 noundef %0) #31
  unreachable

6:                                                ; preds = %3
  %7 = icmp slt i64 %1, 0
  br i1 %7, label %8, label %9

8:                                                ; preds = %6
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.84, i64 noundef %1) #31
  unreachable

9:                                                ; preds = %6
  %10 = load i32, ptr @kBucharSparseMatrixTypeId, align 4, !tbaa !17
  %11 = icmp eq i32 %10, 0
  %count.i8.pre = load i32, ptr @bucle_arc_count, align 4
  br i1 %11, label %12, label %16

12:                                               ; preds = %9
  %13 = icmp ugt i32 %count.i8.pre, 63
  br i1 %13, label %registry_full.i, label %bucle_arc_register_type.exit

registry_full.i:                                  ; preds = %12
  %14 = sext i32 %count.i8.pre to i64
  tail call void @bucle_rt_extent_error(ptr nonnull @.bucle_arc_site, i64 %14)
  unreachable

bucle_arc_register_type.exit:                     ; preds = %12
  %idx.i = zext nneg i32 %count.i8.pre to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  store ptr @kBucharSparseMatrixDesc, ptr %slot.i, align 8
  %15 = add nuw nsw i32 %count.i8.pre, 1
  store i32 %15, ptr @bucle_arc_count, align 4
  store i32 %count.i8.pre, ptr @kBucharSparseMatrixTypeId, align 4, !tbaa !17
  br label %16

16:                                               ; preds = %9, %bucle_arc_register_type.exit
  %count.i8 = phi i32 [ %count.i8.pre, %9 ], [ %15, %bucle_arc_register_type.exit ]
  %17 = phi i32 [ %10, %9 ], [ %count.i8.pre, %bucle_arc_register_type.exit ]
  %18 = icmp eq i32 %17, 0
  %19 = icmp uge i32 %17, %count.i8
  %20 = or i1 %18, %19
  br i1 %20, label %bucle_arc_alloc.exit.thread, label %lookup.i

lookup.i:                                         ; preds = %16
  %idx.i9 = sext i32 %17 to i64
  %slot.i10 = getelementptr inbounds ptr, ptr @bucle_arc_registry, i64 %idx.i9
  %desc.i = load ptr, ptr %slot.i10, align 8
  %21 = icmp eq ptr %desc.i, null
  br i1 %21, label %bucle_arc_alloc.exit.thread, label %alloc.i

alloc.i:                                          ; preds = %lookup.i
  %szp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 8
  %psize.i = load i64, ptr %szp.i, align 4
  %total.i = add i64 %psize.i, 16
  %hdr.i = tail call ptr @malloc(i64 %total.i)
  %22 = icmp eq ptr %hdr.i, null
  br i1 %22, label %bucle_arc_alloc.exit.thread, label %bucle_arc_alloc.exit

bucle_arc_alloc.exit:                             ; preds = %alloc.i
  store i64 1, ptr %hdr.i, align 4
  %23 = getelementptr inbounds nuw i8, ptr %hdr.i, i64 8
  store i32 %17, ptr %23, align 4
  %24 = getelementptr inbounds nuw i8, ptr %hdr.i, i64 12
  store i32 0, ptr %24, align 4
  %payload.i = getelementptr i8, ptr %hdr.i, i64 16
  %25 = icmp eq ptr %payload.i, null
  br i1 %25, label %bucle_arc_alloc.exit.thread, label %26

bucle_arc_alloc.exit.thread:                      ; preds = %16, %lookup.i, %alloc.i, %bucle_arc_alloc.exit
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.84) #31
  unreachable

26:                                               ; preds = %bucle_arc_alloc.exit
  %27 = add nuw nsw i64 %0, 1
  %28 = icmp samesign ugt i64 %0, 2305843009213693950
  br i1 %28, label %29, label %30

29:                                               ; preds = %26
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.84, i64 noundef %27) #31
  unreachable

30:                                               ; preds = %26
  %31 = tail call ptr @calloc(i64 noundef %27, i64 noundef 8) #32
  %32 = icmp eq ptr %31, null
  br i1 %32, label %33, label %34

33:                                               ; preds = %30
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.84) #31
  unreachable

34:                                               ; preds = %30
  store ptr %31, ptr %payload.i, align 8, !tbaa !34
  %35 = getelementptr i8, ptr %hdr.i, i64 24
  %36 = getelementptr i8, ptr %hdr.i, i64 40
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %35, i8 0, i64 16, i1 false)
  store i64 %0, ptr %36, align 8, !tbaa !117
  %37 = getelementptr i8, ptr %hdr.i, i64 48
  store i64 %1, ptr %37, align 8, !tbaa !118
  %38 = getelementptr i8, ptr %hdr.i, i64 56
  store i64 0, ptr %38, align 8, !tbaa !51
  %39 = getelementptr i8, ptr %hdr.i, i64 64
  store i64 %2, ptr %39, align 8, !tbaa !116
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.84) #31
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
define dso_local nonnull ptr @buchar_sparsematrix_finalize(ptr noundef readonly captures(none) %0, i64 noundef %1, i64 noundef %2, i64 noundef %3, i64 noundef %4) local_unnamed_addr #24 {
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
  br i1 %15, label %498, label %16

16:                                               ; preds = %5
  %17 = load ptr, ptr %0, align 8, !tbaa !33
  %18 = load ptr, ptr %14, align 8, !tbaa !34
  %19 = icmp sgt i64 %13, 0
  br i1 %19, label %.preheader32, label %20

20:                                               ; preds = %16
  %21 = icmp sgt i64 %1, 0
  br i1 %21, label %.thread, label %.thread26

.thread:                                          ; preds = %41, %20
  %22 = load i64, ptr %18, align 8, !tbaa !31
  %23 = and i64 %1, 3
  %24 = icmp samesign ult i64 %1, 4
  br i1 %24, label %50, label %25

25:                                               ; preds = %.thread
  %26 = and i64 %1, 9223372036854775804
  br label %106

.preheader32:                                     ; preds = %16, %41
  %27 = phi i64 [ %46, %41 ], [ 0, %16 ]
  %28 = shl i64 %27, 4
  %29 = getelementptr inbounds i8, ptr %17, i64 %28
  %30 = load i64, ptr %29, align 8, !tbaa !31
  %31 = icmp sgt i64 %30, -1
  br i1 %31, label %32, label %40

32:                                               ; preds = %.preheader32
  %33 = getelementptr i8, ptr %29, i64 8
  %34 = load i64, ptr %33, align 8, !tbaa !31
  %35 = icmp slt i64 %30, %1
  %36 = icmp sgt i64 %34, -1
  %37 = icmp slt i64 %34, %2
  %38 = and i1 %36, %37
  %39 = select i1 %35, i1 %38, i1 false
  br i1 %39, label %41, label %40

40:                                               ; preds = %32, %.preheader32
  tail call void @buchar_sparse_coord_error() #31
  unreachable

41:                                               ; preds = %32
  %42 = getelementptr i64, ptr %18, i64 %30
  %43 = getelementptr i8, ptr %42, i64 8
  %44 = load i64, ptr %43, align 8, !tbaa !31
  %45 = add i64 %44, 1
  store i64 %45, ptr %43, align 8, !tbaa !31
  %46 = add nuw nsw i64 %27, 1
  %47 = icmp eq i64 %46, %13
  br i1 %47, label %.thread, label %.preheader32, !llvm.loop !153

48:                                               ; preds = %106
  %49 = icmp eq i64 %23, 0
  br i1 %49, label %.loopexit31, label %50

50:                                               ; preds = %48, %.thread
  %51 = phi i64 [ %22, %.thread ], [ %122, %48 ]
  %52 = phi i64 [ 0, %.thread ], [ %26, %48 ]
  %53 = icmp ne i64 %23, 0
  tail call void @llvm.assume(i1 %53)
  br label %54

54:                                               ; preds = %54, %50
  %55 = phi i64 [ %61, %54 ], [ %51, %50 ]
  %56 = phi i64 [ %58, %54 ], [ %52, %50 ]
  %57 = phi i64 [ %62, %54 ], [ 0, %50 ]
  %58 = add nuw nsw i64 %56, 1
  %59 = getelementptr inbounds nuw i64, ptr %18, i64 %58
  %60 = load i64, ptr %59, align 8, !tbaa !31
  %61 = add i64 %60, %55
  store i64 %61, ptr %59, align 8, !tbaa !31
  %62 = add nuw nsw i64 %57, 1
  %63 = icmp eq i64 %62, %23
  br i1 %63, label %.loopexit31, label %54, !llvm.loop !154

.loopexit31:                                      ; preds = %54, %48
  %64 = icmp slt i64 %13, 0
  br i1 %64, label %.thread26, label %65

.thread26:                                        ; preds = %20, %.loopexit31
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.84, i64 noundef %13) #31
  unreachable

65:                                               ; preds = %.loopexit31
  %66 = icmp samesign ugt i64 %13, 2305843009213693951
  br i1 %66, label %67, label %68

67:                                               ; preds = %65
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.84, i64 noundef %13) #31
  unreachable

68:                                               ; preds = %65
  %69 = tail call ptr @calloc(i64 noundef %13, i64 noundef 8) #32
  %70 = icmp eq ptr %69, null
  br i1 %70, label %71, label %72

71:                                               ; preds = %68
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.84) #31
  unreachable

72:                                               ; preds = %68
  %73 = icmp eq i64 %11, 0
  br i1 %73, label %78, label %74

74:                                               ; preds = %72
  %75 = tail call { i64, i1 } @llvm.umul.with.overflow.i64(i64 %11, i64 %13)
  %76 = extractvalue { i64, i1 } %75, 1
  br i1 %76, label %77, label %78

77:                                               ; preds = %74
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.84, i64 noundef %13) #31
  unreachable

78:                                               ; preds = %74, %72
  %79 = tail call i64 @llvm.umax.i64(i64 %11, i64 1)
  %80 = tail call ptr @calloc(i64 noundef %13, i64 noundef %79) #32
  %81 = icmp eq ptr %80, null
  br i1 %81, label %82, label %83

82:                                               ; preds = %78
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.84) #31
  unreachable

83:                                               ; preds = %78
  %84 = add nuw i64 %1, 1
  %85 = icmp slt i64 %84, 0
  br i1 %85, label %86, label %87

86:                                               ; preds = %83
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.84, i64 noundef %84) #31
  unreachable

87:                                               ; preds = %83
  %88 = icmp samesign ugt i64 %1, 2305843009213693950
  br i1 %88, label %89, label %90

89:                                               ; preds = %87
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.84, i64 noundef %84) #31
  unreachable

90:                                               ; preds = %87
  %91 = tail call ptr @calloc(i64 noundef %84, i64 noundef 8) #32
  %92 = icmp eq ptr %91, null
  br i1 %92, label %93, label %94

93:                                               ; preds = %90
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.84) #31
  unreachable

94:                                               ; preds = %90
  %95 = shl nuw i64 %84, 3
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(1) %91, ptr noundef nonnull align 1 dereferenceable(1) %18, i64 %95, i1 false)
  %96 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %97 = load ptr, ptr %96, align 8, !tbaa !43
  %98 = icmp eq i64 %6, 0
  %99 = icmp eq i64 %6, 2
  %100 = icmp eq i64 %9, 2
  %101 = icmp eq i64 %9, 0
  %102 = trunc i64 %7 to i8
  %103 = and i64 %3, 65536
  %104 = icmp eq i64 %103, 0
  %105 = trunc i64 %10 to i8
  br label %131

106:                                              ; preds = %106, %25
  %107 = phi i64 [ %22, %25 ], [ %122, %106 ]
  %108 = phi i64 [ 0, %25 ], [ %119, %106 ]
  %109 = getelementptr inbounds nuw i64, ptr %18, i64 %108
  %110 = getelementptr inbounds nuw i8, ptr %109, i64 8
  %111 = load i64, ptr %110, align 8, !tbaa !31
  %112 = add i64 %111, %107
  store i64 %112, ptr %110, align 8, !tbaa !31
  %113 = getelementptr inbounds nuw i8, ptr %109, i64 16
  %114 = load i64, ptr %113, align 8, !tbaa !31
  %115 = add i64 %114, %112
  store i64 %115, ptr %113, align 8, !tbaa !31
  %116 = getelementptr inbounds nuw i8, ptr %109, i64 24
  %117 = load i64, ptr %116, align 8, !tbaa !31
  %118 = add i64 %117, %115
  store i64 %118, ptr %116, align 8, !tbaa !31
  %119 = add nuw nsw i64 %108, 4
  %120 = getelementptr inbounds nuw i64, ptr %18, i64 %119
  %121 = load i64, ptr %120, align 8, !tbaa !31
  %122 = add i64 %121, %118
  store i64 %122, ptr %120, align 8, !tbaa !31
  %123 = icmp eq i64 %119, %26
  br i1 %123, label %48, label %106, !llvm.loop !155

124:                                              ; preds = %203
  %125 = tail call ptr @calloc(i64 noundef %84, i64 noundef 8) #32
  %126 = icmp eq ptr %125, null
  br i1 %126, label %127, label %128

127:                                              ; preds = %124
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.84) #31
  unreachable

128:                                              ; preds = %124
  %129 = and i64 %4, 65536
  %130 = icmp eq i64 %129, 0
  br label %213

131:                                              ; preds = %94, %203
  %132 = phi i64 [ 0, %94 ], [ %204, %203 ]
  %133 = shl i64 %132, 4
  %134 = getelementptr inbounds i8, ptr %17, i64 %133
  %135 = load i64, ptr %134, align 8, !tbaa !31
  %136 = getelementptr inbounds i64, ptr %91, i64 %135
  %137 = load i64, ptr %136, align 8, !tbaa !31
  %138 = add i64 %137, 1
  store i64 %138, ptr %136, align 8, !tbaa !31
  %139 = getelementptr i8, ptr %134, i64 8
  %140 = load i64, ptr %139, align 8, !tbaa !31
  %141 = getelementptr inbounds i64, ptr %69, i64 %137
  store i64 %140, ptr %141, align 8, !tbaa !31
  %142 = mul i64 %132, %8
  %143 = getelementptr inbounds i8, ptr %97, i64 %142
  br i1 %98, label %144, label %164

144:                                              ; preds = %131
  switch i8 %102, label %154 [
    i8 1, label %145
    i8 2, label %148
    i8 4, label %151
  ]

145:                                              ; preds = %144
  %146 = load i8, ptr %143, align 1, !noalias !156
  %147 = zext i8 %146 to i64
  br label %156

148:                                              ; preds = %144
  %149 = load i16, ptr %143, align 1, !noalias !156
  %150 = zext i16 %149 to i64
  br label %156

151:                                              ; preds = %144
  %152 = load i32, ptr %143, align 1, !noalias !156
  %153 = zext i32 %152 to i64
  br label %156

154:                                              ; preds = %144
  %155 = load i64, ptr %143, align 1, !noalias !156
  br label %169

156:                                              ; preds = %151, %148, %145
  %157 = phi i64 [ %153, %151 ], [ %147, %145 ], [ %150, %148 ]
  %158 = phi i64 [ 4294967295, %151 ], [ 255, %145 ], [ 65535, %148 ]
  %159 = phi i64 [ 32, %151 ], [ 56, %145 ], [ 48, %148 ]
  %160 = and i64 %158, %157
  %161 = shl i64 %157, %159
  %162 = ashr exact i64 %161, %159
  %163 = select i1 %104, i64 %162, i64 %160
  br label %169

164:                                              ; preds = %131
  %165 = load double, ptr %143, align 1, !noalias !156
  br i1 %99, label %166, label %178

166:                                              ; preds = %164
  %167 = getelementptr inbounds nuw i8, ptr %143, i64 8
  %168 = load double, ptr %167, align 1, !noalias !156
  br label %183

169:                                              ; preds = %154, %156
  %170 = phi i64 [ %163, %156 ], [ %155, %154 ]
  br i1 %101, label %171, label %174

171:                                              ; preds = %169
  %172 = mul i64 %137, %11
  %173 = getelementptr inbounds i8, ptr %80, i64 %172
  br label %187

174:                                              ; preds = %169
  %175 = uitofp i64 %170 to double
  %176 = sitofp i64 %170 to double
  %177 = select i1 %104, double %176, double %175
  br label %179

178:                                              ; preds = %164
  br i1 %100, label %179, label %183

179:                                              ; preds = %174, %178
  %180 = phi double [ %165, %178 ], [ %177, %174 ]
  %181 = mul i64 %137, %11
  %182 = getelementptr inbounds i8, ptr %80, i64 %181
  br label %197

183:                                              ; preds = %166, %178
  %184 = phi double [ %168, %166 ], [ 0.000000e+00, %178 ]
  %185 = mul i64 %137, %11
  %186 = getelementptr inbounds i8, ptr %80, i64 %185
  br i1 %101, label %187, label %197

187:                                              ; preds = %171, %183
  %188 = phi ptr [ %173, %171 ], [ %186, %183 ]
  %189 = phi i64 [ %170, %171 ], [ 0, %183 ]
  switch i8 %105, label %196 [
    i8 1, label %190
    i8 2, label %192
    i8 4, label %194
  ]

190:                                              ; preds = %187
  %191 = trunc i64 %189 to i8
  store i8 %191, ptr %188, align 1
  br label %203

192:                                              ; preds = %187
  %193 = trunc i64 %189 to i16
  store i16 %193, ptr %188, align 1
  br label %203

194:                                              ; preds = %187
  %195 = trunc i64 %189 to i32
  store i32 %195, ptr %188, align 1
  br label %203

196:                                              ; preds = %187
  store i64 %189, ptr %188, align 1
  br label %203

197:                                              ; preds = %179, %183
  %198 = phi ptr [ %182, %179 ], [ %186, %183 ]
  %199 = phi double [ 0.000000e+00, %179 ], [ %184, %183 ]
  %200 = phi double [ %180, %179 ], [ %165, %183 ]
  store double %200, ptr %198, align 1
  br i1 %100, label %201, label %203

201:                                              ; preds = %197
  %202 = getelementptr inbounds nuw i8, ptr %198, i64 8
  store double %199, ptr %202, align 1
  br label %203

203:                                              ; preds = %190, %192, %194, %196, %197, %201
  %204 = add nuw nsw i64 %132, 1
  %205 = icmp eq i64 %204, %13
  br i1 %205, label %124, label %131, !llvm.loop !159

.loopexit27:                                      ; preds = %494, %.loopexit29
  %206 = phi i64 [ %216, %.loopexit29 ], [ %495, %494 ]
  %207 = icmp eq i64 %217, %1
  br i1 %207, label %208, label %213, !llvm.loop !160

208:                                              ; preds = %.loopexit27
  %209 = getelementptr inbounds nuw i64, ptr %125, i64 %1
  store i64 %206, ptr %209, align 8, !tbaa !31
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(1) %18, ptr noundef nonnull align 1 dereferenceable(1) %125, i64 %95, i1 false)
  tail call void @free(ptr noundef %125)
  tail call void @free(ptr noundef %91)
  %210 = getelementptr inbounds nuw i8, ptr %14, i64 8
  store ptr %69, ptr %210, align 8, !tbaa !49
  %211 = getelementptr inbounds nuw i8, ptr %14, i64 16
  store ptr %80, ptr %211, align 8, !tbaa !50
  %212 = getelementptr inbounds nuw i8, ptr %14, i64 40
  store i64 %206, ptr %212, align 8, !tbaa !51
  br label %498

213:                                              ; preds = %128, %.loopexit27
  %214 = phi i64 [ %22, %128 ], [ %219, %.loopexit27 ]
  %215 = phi i64 [ 0, %128 ], [ %217, %.loopexit27 ]
  %216 = phi i64 [ 0, %128 ], [ %206, %.loopexit27 ]
  %217 = add nuw nsw i64 %215, 1
  %218 = getelementptr inbounds nuw i64, ptr %18, i64 %217
  %219 = load i64, ptr %218, align 8, !tbaa !31
  %220 = getelementptr inbounds nuw i64, ptr %125, i64 %215
  store i64 %216, ptr %220, align 8, !tbaa !31
  %221 = icmp slt i64 %214, %219
  br i1 %221, label %.preheader30, label %.loopexit29

.preheader30:                                     ; preds = %213, %.loopexit
  %222 = phi i64 [ %307, %.loopexit ], [ %214, %213 ]
  %223 = icmp sgt i64 %222, %214
  br i1 %223, label %224, label %.loopexit

224:                                              ; preds = %.preheader30
  %225 = getelementptr inbounds i64, ptr %69, i64 %222
  %226 = load i64, ptr %225, align 8, !tbaa !31
  br label %227

227:                                              ; preds = %224, %305
  %228 = phi i64 [ %229, %305 ], [ %222, %224 ]
  %229 = add nsw i64 %228, -1
  %230 = getelementptr inbounds i64, ptr %69, i64 %229
  %231 = load i64, ptr %230, align 8, !tbaa !31
  %232 = icmp slt i64 %226, %231
  br i1 %232, label %233, label %.loopexit

233:                                              ; preds = %227
  %234 = getelementptr inbounds i64, ptr %69, i64 %228
  store i64 %231, ptr %234, align 8, !tbaa !31
  store i64 %226, ptr %230, align 8, !tbaa !31
  %235 = mul i64 %228, %11
  %236 = getelementptr inbounds i8, ptr %80, i64 %235
  br i1 %101, label %237, label %257

237:                                              ; preds = %233
  switch i8 %105, label %247 [
    i8 1, label %238
    i8 2, label %241
    i8 4, label %244
  ]

238:                                              ; preds = %237
  %239 = load i8, ptr %236, align 1, !noalias !161
  %240 = zext i8 %239 to i64
  br label %249

241:                                              ; preds = %237
  %242 = load i16, ptr %236, align 1, !noalias !161
  %243 = zext i16 %242 to i64
  br label %249

244:                                              ; preds = %237
  %245 = load i32, ptr %236, align 1, !noalias !161
  %246 = zext i32 %245 to i64
  br label %249

247:                                              ; preds = %237
  %248 = load i64, ptr %236, align 1, !noalias !161
  br label %259

249:                                              ; preds = %244, %241, %238
  %250 = phi i64 [ %246, %244 ], [ %240, %238 ], [ %243, %241 ]
  %251 = phi i64 [ 4294967295, %244 ], [ 255, %238 ], [ 65535, %241 ]
  %252 = phi i64 [ 32, %244 ], [ 56, %238 ], [ 48, %241 ]
  %253 = and i64 %251, %250
  %254 = shl i64 %250, %252
  %255 = ashr exact i64 %254, %252
  %256 = select i1 %130, i64 %255, i64 %253
  br label %259

257:                                              ; preds = %233
  %258 = load i64, ptr %236, align 1, !noalias !161
  br i1 %100, label %298, label %294

259:                                              ; preds = %247, %249
  %260 = phi i64 [ %256, %249 ], [ %248, %247 ]
  %261 = mul i64 %229, %11
  %262 = getelementptr inbounds i8, ptr %80, i64 %261
  switch i8 %105, label %272 [
    i8 1, label %263
    i8 2, label %266
    i8 4, label %269
  ]

263:                                              ; preds = %259
  %264 = load i8, ptr %262, align 1, !noalias !164
  %265 = zext i8 %264 to i64
  br label %274

266:                                              ; preds = %259
  %267 = load i16, ptr %262, align 1, !noalias !164
  %268 = zext i16 %267 to i64
  br label %274

269:                                              ; preds = %259
  %270 = load i32, ptr %262, align 1, !noalias !164
  %271 = zext i32 %270 to i64
  br label %274

272:                                              ; preds = %259
  %273 = load i64, ptr %262, align 1, !noalias !164
  br label %282

274:                                              ; preds = %269, %266, %263
  %275 = phi i64 [ %271, %269 ], [ %265, %263 ], [ %268, %266 ]
  %276 = phi i64 [ 4294967295, %269 ], [ 255, %263 ], [ 65535, %266 ]
  %277 = phi i64 [ 32, %269 ], [ 56, %263 ], [ 48, %266 ]
  %278 = and i64 %276, %275
  %279 = shl i64 %275, %277
  %280 = ashr exact i64 %279, %277
  %281 = select i1 %130, i64 %280, i64 %278
  br label %282

282:                                              ; preds = %272, %274
  %283 = phi i64 [ %281, %274 ], [ %273, %272 ]
  switch i8 %105, label %293 [
    i8 1, label %284
    i8 2, label %287
    i8 4, label %290
  ]

284:                                              ; preds = %282
  %285 = trunc i64 %283 to i8
  store i8 %285, ptr %236, align 1
  %286 = trunc i64 %260 to i8
  store i8 %286, ptr %262, align 1
  br label %305

287:                                              ; preds = %282
  %288 = trunc i64 %283 to i16
  store i16 %288, ptr %236, align 1
  %289 = trunc i64 %260 to i16
  store i16 %289, ptr %262, align 1
  br label %305

290:                                              ; preds = %282
  %291 = trunc i64 %283 to i32
  store i32 %291, ptr %236, align 1
  %292 = trunc i64 %260 to i32
  store i32 %292, ptr %262, align 1
  br label %305

293:                                              ; preds = %282
  store i64 %283, ptr %236, align 1
  store i64 %260, ptr %262, align 1
  br label %305

294:                                              ; preds = %257
  %295 = mul i64 %229, %11
  %296 = getelementptr inbounds i8, ptr %80, i64 %295
  %297 = load i64, ptr %296, align 1, !noalias !164
  store i64 %297, ptr %236, align 1
  store i64 %258, ptr %296, align 1
  br label %305

298:                                              ; preds = %257
  %299 = getelementptr inbounds nuw i8, ptr %236, i64 8
  %300 = load i64, ptr %299, align 1, !noalias !161
  %301 = mul i64 %229, %11
  %302 = getelementptr inbounds i8, ptr %80, i64 %301
  %303 = getelementptr inbounds nuw i8, ptr %302, i64 8
  %304 = load <2 x i64>, ptr %302, align 1, !noalias !52
  store <2 x i64> %304, ptr %236, align 1
  store i64 %258, ptr %302, align 1
  store i64 %300, ptr %303, align 1
  br label %305

305:                                              ; preds = %294, %284, %287, %290, %293, %298
  %306 = icmp sgt i64 %229, %214
  br i1 %306, label %227, label %.loopexit, !llvm.loop !167

.loopexit:                                        ; preds = %227, %305, %.preheader30
  %307 = add nsw i64 %222, 1
  %308 = icmp eq i64 %307, %219
  br i1 %308, label %.preheader28, label %.preheader30, !llvm.loop !168

.loopexit29:                                      ; preds = %425, %213
  %309 = phi i64 [ %216, %213 ], [ %426, %425 ]
  %310 = icmp slt i64 %216, %309
  br i1 %310, label %.preheader, label %.loopexit27

.preheader28:                                     ; preds = %.loopexit, %425
  %311 = phi i64 [ %427, %425 ], [ %214, %.loopexit ]
  %312 = phi i64 [ %426, %425 ], [ %216, %.loopexit ]
  %313 = getelementptr inbounds i64, ptr %69, i64 %311
  %314 = load i64, ptr %313, align 8, !tbaa !31
  %315 = mul i64 %311, %11
  %316 = getelementptr inbounds i8, ptr %80, i64 %315
  br i1 %101, label %317, label %337

317:                                              ; preds = %.preheader28
  switch i8 %105, label %327 [
    i8 1, label %318
    i8 2, label %321
    i8 4, label %324
  ]

318:                                              ; preds = %317
  %319 = load i8, ptr %316, align 1, !noalias !169
  %320 = zext i8 %319 to i64
  br label %329

321:                                              ; preds = %317
  %322 = load i16, ptr %316, align 1, !noalias !169
  %323 = zext i16 %322 to i64
  br label %329

324:                                              ; preds = %317
  %325 = load i32, ptr %316, align 1, !noalias !169
  %326 = zext i32 %325 to i64
  br label %329

327:                                              ; preds = %317
  %328 = load i64, ptr %316, align 1, !noalias !169
  br label %342

329:                                              ; preds = %324, %321, %318
  %330 = phi i64 [ %326, %324 ], [ %320, %318 ], [ %323, %321 ]
  %331 = phi i64 [ 4294967295, %324 ], [ 255, %318 ], [ 65535, %321 ]
  %332 = phi i64 [ 32, %324 ], [ 56, %318 ], [ 48, %321 ]
  %333 = and i64 %331, %330
  %334 = shl i64 %330, %332
  %335 = ashr exact i64 %334, %332
  %336 = select i1 %130, i64 %335, i64 %333
  br label %342

337:                                              ; preds = %.preheader28
  %338 = load double, ptr %316, align 1, !noalias !169
  br i1 %100, label %339, label %342

339:                                              ; preds = %337
  %340 = getelementptr inbounds nuw i8, ptr %316, i64 8
  %341 = load double, ptr %340, align 1, !noalias !169
  br label %342

342:                                              ; preds = %327, %329, %337, %339
  %343 = phi double [ 0.000000e+00, %337 ], [ %341, %339 ], [ 0.000000e+00, %329 ], [ 0.000000e+00, %327 ]
  %344 = phi double [ %338, %337 ], [ %338, %339 ], [ 0.000000e+00, %329 ], [ 0.000000e+00, %327 ]
  %345 = phi i64 [ 0, %337 ], [ 0, %339 ], [ %336, %329 ], [ %328, %327 ]
  %346 = icmp sgt i64 %312, %216
  br i1 %346, label %347, label %408

347:                                              ; preds = %342
  %348 = add nsw i64 %312, -1
  %349 = getelementptr inbounds i64, ptr %69, i64 %348
  %350 = load i64, ptr %349, align 8, !tbaa !31
  %351 = icmp eq i64 %350, %314
  br i1 %351, label %352, label %408

352:                                              ; preds = %347
  %353 = mul i64 %348, %11
  %354 = getelementptr inbounds i8, ptr %80, i64 %353
  br i1 %101, label %355, label %375

355:                                              ; preds = %352
  switch i8 %105, label %365 [
    i8 1, label %356
    i8 2, label %359
    i8 4, label %362
  ]

356:                                              ; preds = %355
  %357 = load i8, ptr %354, align 1, !noalias !172
  %358 = zext i8 %357 to i64
  br label %367

359:                                              ; preds = %355
  %360 = load i16, ptr %354, align 1, !noalias !172
  %361 = zext i16 %360 to i64
  br label %367

362:                                              ; preds = %355
  %363 = load i32, ptr %354, align 1, !noalias !172
  %364 = zext i32 %363 to i64
  br label %367

365:                                              ; preds = %355
  %366 = load i64, ptr %354, align 1, !noalias !172
  br label %377

367:                                              ; preds = %362, %359, %356
  %368 = phi i64 [ %364, %362 ], [ %358, %356 ], [ %361, %359 ]
  %369 = phi i64 [ 4294967295, %362 ], [ 255, %356 ], [ 65535, %359 ]
  %370 = phi i64 [ 32, %362 ], [ 56, %356 ], [ 48, %359 ]
  %371 = and i64 %369, %368
  %372 = shl i64 %368, %370
  %373 = ashr exact i64 %372, %370
  %374 = select i1 %130, i64 %373, i64 %371
  br label %377

375:                                              ; preds = %352
  %376 = load double, ptr %354, align 1, !noalias !172
  br i1 %100, label %400, label %398

377:                                              ; preds = %365, %367
  %378 = phi i64 [ %374, %367 ], [ %366, %365 ]
  %379 = add i64 %378, %345
  switch i8 %105, label %389 [
    i8 1, label %382
    i8 2, label %380
    i8 4, label %381
  ]

380:                                              ; preds = %377
  br label %382

381:                                              ; preds = %377
  br label %382

382:                                              ; preds = %381, %380, %377
  %383 = phi i64 [ 4294967295, %381 ], [ 65535, %380 ], [ 255, %377 ]
  %384 = phi i64 [ 32, %381 ], [ 48, %380 ], [ 56, %377 ]
  %385 = and i64 %383, %379
  %386 = shl i64 %379, %384
  %387 = ashr exact i64 %386, %384
  %388 = select i1 %130, i64 %387, i64 %385
  br label %389

389:                                              ; preds = %377, %382
  %390 = phi i64 [ %388, %382 ], [ %379, %377 ]
  switch i8 %105, label %397 [
    i8 1, label %391
    i8 2, label %393
    i8 4, label %395
  ]

391:                                              ; preds = %389
  %392 = trunc i64 %390 to i8
  store i8 %392, ptr %354, align 1
  br label %425

393:                                              ; preds = %389
  %394 = trunc i64 %390 to i16
  store i16 %394, ptr %354, align 1
  br label %425

395:                                              ; preds = %389
  %396 = trunc i64 %390 to i32
  store i32 %396, ptr %354, align 1
  br label %425

397:                                              ; preds = %389
  store i64 %390, ptr %354, align 1
  br label %425

398:                                              ; preds = %375
  %399 = fadd double %344, %376
  store double %399, ptr %354, align 1
  br label %425

400:                                              ; preds = %375
  %401 = getelementptr inbounds nuw i8, ptr %354, i64 8
  %402 = load double, ptr %401, align 1, !noalias !172
  %403 = insertelement <2 x double> poison, double %344, i64 0
  %404 = insertelement <2 x double> %403, double %343, i64 1
  %405 = insertelement <2 x double> poison, double %376, i64 0
  %406 = insertelement <2 x double> %405, double %402, i64 1
  %407 = fadd <2 x double> %404, %406
  store <2 x double> %407, ptr %354, align 1
  br label %425

408:                                              ; preds = %347, %342
  %409 = getelementptr inbounds i64, ptr %69, i64 %312
  store i64 %314, ptr %409, align 8, !tbaa !31
  %410 = mul i64 %312, %11
  %411 = getelementptr inbounds i8, ptr %80, i64 %410
  br i1 %101, label %412, label %420

412:                                              ; preds = %408
  switch i8 %105, label %419 [
    i8 1, label %413
    i8 2, label %415
    i8 4, label %417
  ]

413:                                              ; preds = %412
  %414 = trunc i64 %345 to i8
  store i8 %414, ptr %411, align 1
  br label %423

415:                                              ; preds = %412
  %416 = trunc i64 %345 to i16
  store i16 %416, ptr %411, align 1
  br label %423

417:                                              ; preds = %412
  %418 = trunc i64 %345 to i32
  store i32 %418, ptr %411, align 1
  br label %423

419:                                              ; preds = %412
  store i64 %345, ptr %411, align 1
  br label %423

420:                                              ; preds = %408
  store double %344, ptr %411, align 1
  br i1 %100, label %421, label %423

421:                                              ; preds = %420
  %422 = getelementptr inbounds nuw i8, ptr %411, i64 8
  store double %343, ptr %422, align 1
  br label %423

423:                                              ; preds = %413, %415, %417, %419, %420, %421
  %424 = add i64 %312, 1
  br label %425

425:                                              ; preds = %400, %397, %395, %393, %391, %398, %423
  %426 = phi i64 [ %424, %423 ], [ %312, %398 ], [ %312, %391 ], [ %312, %393 ], [ %312, %395 ], [ %312, %397 ], [ %312, %400 ]
  %427 = add nsw i64 %311, 1
  %428 = icmp eq i64 %427, %219
  br i1 %428, label %.loopexit29, label %.preheader28, !llvm.loop !175

.preheader:                                       ; preds = %.loopexit29, %494
  %429 = phi i64 [ %496, %494 ], [ %216, %.loopexit29 ]
  %430 = phi i64 [ %495, %494 ], [ %216, %.loopexit29 ]
  %431 = mul i64 %429, %11
  %432 = getelementptr inbounds i8, ptr %80, i64 %431
  br i1 %101, label %433, label %453

433:                                              ; preds = %.preheader
  switch i8 %105, label %443 [
    i8 1, label %434
    i8 2, label %437
    i8 4, label %440
  ]

434:                                              ; preds = %433
  %435 = load i8, ptr %432, align 1, !noalias !176
  %436 = zext i8 %435 to i64
  br label %445

437:                                              ; preds = %433
  %438 = load i16, ptr %432, align 1, !noalias !176
  %439 = zext i16 %438 to i64
  br label %445

440:                                              ; preds = %433
  %441 = load i32, ptr %432, align 1, !noalias !176
  %442 = zext i32 %441 to i64
  br label %445

443:                                              ; preds = %433
  %444 = load i64, ptr %432, align 1, !noalias !176
  br label %461

445:                                              ; preds = %440, %437, %434
  %446 = phi i64 [ %442, %440 ], [ %436, %434 ], [ %439, %437 ]
  %447 = phi i64 [ 4294967295, %440 ], [ 255, %434 ], [ 65535, %437 ]
  %448 = phi i64 [ 32, %440 ], [ 56, %434 ], [ 48, %437 ]
  %449 = and i64 %447, %446
  %450 = shl i64 %446, %448
  %451 = ashr exact i64 %450, %448
  %452 = select i1 %130, i64 %451, i64 %449
  br label %461

453:                                              ; preds = %.preheader
  %454 = load double, ptr %432, align 1, !noalias !176
  br i1 %100, label %455, label %464

455:                                              ; preds = %453
  %456 = getelementptr inbounds nuw i8, ptr %432, i64 8
  %457 = load double, ptr %456, align 1, !noalias !176
  %458 = fcmp oeq double %454, 0.000000e+00
  %459 = fcmp oeq double %457, 0.000000e+00
  %460 = select i1 %458, i1 %459, i1 false
  br i1 %460, label %494, label %485

461:                                              ; preds = %445, %443
  %462 = phi i64 [ %444, %443 ], [ %452, %445 ]
  %463 = icmp eq i64 %462, 0
  br i1 %463, label %494, label %466

464:                                              ; preds = %453
  %465 = fcmp oeq double %454, 0.000000e+00
  br i1 %465, label %494, label %479

466:                                              ; preds = %461
  %467 = getelementptr inbounds i64, ptr %69, i64 %429
  %468 = load i64, ptr %467, align 8, !tbaa !31
  %469 = getelementptr inbounds i64, ptr %69, i64 %430
  store i64 %468, ptr %469, align 8, !tbaa !31
  %470 = mul i64 %430, %11
  %471 = getelementptr inbounds i8, ptr %80, i64 %470
  switch i8 %105, label %478 [
    i8 1, label %472
    i8 2, label %474
    i8 4, label %476
  ]

472:                                              ; preds = %466
  %473 = trunc i64 %462 to i8
  store i8 %473, ptr %471, align 1
  br label %492

474:                                              ; preds = %466
  %475 = trunc i64 %462 to i16
  store i16 %475, ptr %471, align 1
  br label %492

476:                                              ; preds = %466
  %477 = trunc i64 %462 to i32
  store i32 %477, ptr %471, align 1
  br label %492

478:                                              ; preds = %466
  store i64 %462, ptr %471, align 1
  br label %492

479:                                              ; preds = %464
  %480 = getelementptr inbounds i64, ptr %69, i64 %429
  %481 = load i64, ptr %480, align 8, !tbaa !31
  %482 = getelementptr inbounds i64, ptr %69, i64 %430
  store i64 %481, ptr %482, align 8, !tbaa !31
  %483 = mul i64 %430, %11
  %484 = getelementptr inbounds i8, ptr %80, i64 %483
  store double %454, ptr %484, align 1
  br label %492

485:                                              ; preds = %455
  %486 = getelementptr inbounds i64, ptr %69, i64 %429
  %487 = load i64, ptr %486, align 8, !tbaa !31
  %488 = getelementptr inbounds i64, ptr %69, i64 %430
  store i64 %487, ptr %488, align 8, !tbaa !31
  %489 = mul i64 %430, %11
  %490 = getelementptr inbounds i8, ptr %80, i64 %489
  store double %454, ptr %490, align 1
  %491 = getelementptr inbounds nuw i8, ptr %490, i64 8
  store double %457, ptr %491, align 1
  br label %492

492:                                              ; preds = %479, %472, %474, %476, %478, %485
  %493 = add i64 %430, 1
  br label %494

494:                                              ; preds = %455, %461, %464, %492
  %495 = phi i64 [ %493, %492 ], [ %430, %464 ], [ %430, %461 ], [ %430, %455 ]
  %496 = add nsw i64 %429, 1
  %497 = icmp eq i64 %496, %309
  br i1 %497, label %.loopexit27, label %.preheader, !llvm.loop !179

498:                                              ; preds = %5, %208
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
  tail call void @buchar_sparse_index_error(i64 noundef %1, i64 noundef %2) #31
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
define dso_local void @buchar_linalg_spmv_c128(ptr noundef writeonly captures(none) %0, i64 noundef %1, ptr noalias noundef readonly captures(none) %2, ptr noalias noundef readonly captures(none) %3, ptr noundef readonly captures(none) %4, i64 noundef %5, ptr noundef readonly captures(none) %6, i64 noundef %7, i64 noundef %8, i64 noundef %9) local_unnamed_addr #25 {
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
define dso_local void @buchar_linalg_spmvt_c128(ptr noundef captures(none) %0, i64 noundef %1, ptr noalias noundef readonly captures(none) %2, ptr noalias noundef readonly captures(none) %3, ptr noundef readonly captures(none) %4, i64 noundef %5, ptr noundef readonly captures(none) %6, i64 noundef %7, i64 noundef %8, i64 noundef %9, i64 noundef %10) local_unnamed_addr #25 {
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
define dso_local void @buchar_linalg_sptranspose_c128(ptr dead_on_unwind noalias writable writeonly sret({ i32, i64 }) align 8 captures(none) %0, ptr noalias noundef writeonly captures(none) initializes((0, 8)) %1, ptr noalias noundef writeonly captures(none) initializes((0, 8)) %2, ptr noalias noundef writeonly captures(none) initializes((0, 8)) %3, ptr noalias noundef writeonly captures(none) initializes((0, 8)) %4, ptr noalias noundef readonly captures(none) %5, ptr noalias noundef readonly captures(none) %6, ptr noundef readonly captures(none) %7, i64 noundef %8, i64 noundef %9, i64 noundef %10) local_unnamed_addr #26 {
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
  call void @llvm.lifetime.start.p0(ptr nonnull %12) #31, !noalias !215
  %15 = add i64 %9, 1
  %16 = icmp ult i64 %15, 2305843009213693952
  br i1 %16, label %17, label %sparse_transpose_impl.exit.thread

17:                                               ; preds = %11
  %18 = shl nuw i64 %15, 3
  %19 = tail call i64 @llvm.umax.i64(i64 %18, i64 1)
  %20 = tail call ptr @malloc(i64 noundef %19) #35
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
  %28 = tail call ptr @malloc(i64 noundef %27) #35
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
  %36 = tail call ptr @malloc(i64 noundef %35) #35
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
  %44 = tail call ptr @malloc(i64 noundef %43) #35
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
  call void @llvm.lifetime.end.p0(ptr nonnull %12) #31, !noalias !215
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
  call void @llvm.lifetime.end.p0(ptr nonnull %12) #31, !noalias !215
  %.not = icmp ne i64 %10, 0
  %251 = icmp ne i64 %14, 0
  %or.cond = select i1 %.not, i1 %251, i1 false
  br i1 %or.cond, label %252, label %.loopexit

252:                                              ; preds = %sparse_transpose_impl.exit
  %253 = icmp samesign ult i64 %14, 5
  br i1 %253, label %.loopexit3.preheader, label %254

254:                                              ; preds = %252
  %255 = icmp samesign ult i64 %14, 17
  br i1 %255, label %308, label %256

256:                                              ; preds = %254
  %257 = and i64 %14, 15
  %258 = icmp eq i64 %257, 0
  %259 = select i1 %258, i64 16, i64 %257
  %260 = sub nuw nsw i64 %14, %259
  br label %261

261:                                              ; preds = %261, %256
  %262 = phi i64 [ 0, %256 ], [ %304, %261 ]
  %263 = getelementptr inbounds nuw { double, double }, ptr %36, i64 %262
  %264 = getelementptr inbounds nuw i8, ptr %263, i64 8
  %265 = getelementptr inbounds nuw i8, ptr %263, i64 24
  %266 = getelementptr inbounds nuw i8, ptr %263, i64 40
  %267 = getelementptr inbounds nuw i8, ptr %263, i64 56
  %268 = getelementptr inbounds nuw i8, ptr %263, i64 72
  %269 = getelementptr inbounds nuw i8, ptr %263, i64 88
  %270 = getelementptr inbounds nuw i8, ptr %263, i64 104
  %271 = getelementptr inbounds nuw i8, ptr %263, i64 120
  %272 = getelementptr inbounds nuw i8, ptr %263, i64 136
  %273 = getelementptr inbounds nuw i8, ptr %263, i64 152
  %274 = getelementptr inbounds nuw i8, ptr %263, i64 168
  %275 = getelementptr inbounds nuw i8, ptr %263, i64 184
  %276 = getelementptr inbounds nuw i8, ptr %263, i64 200
  %277 = getelementptr inbounds nuw i8, ptr %263, i64 216
  %278 = getelementptr inbounds nuw i8, ptr %263, i64 232
  %279 = getelementptr inbounds nuw i8, ptr %263, i64 248
  %280 = load <8 x double>, ptr %264, align 8, !tbaa !231
  %281 = load <8 x double>, ptr %268, align 8, !tbaa !231
  %282 = load <8 x double>, ptr %272, align 8, !tbaa !231
  %283 = load <8 x double>, ptr %276, align 8, !tbaa !231
  %284 = fneg <8 x double> %280
  %285 = extractelement <8 x double> %284, i64 0
  %286 = extractelement <8 x double> %284, i64 2
  %287 = extractelement <8 x double> %284, i64 4
  %288 = extractelement <8 x double> %284, i64 6
  %289 = fneg <8 x double> %281
  %290 = extractelement <8 x double> %289, i64 0
  %291 = extractelement <8 x double> %289, i64 2
  %292 = extractelement <8 x double> %289, i64 4
  %293 = extractelement <8 x double> %289, i64 6
  %294 = fneg <8 x double> %282
  %295 = extractelement <8 x double> %294, i64 0
  %296 = extractelement <8 x double> %294, i64 2
  %297 = extractelement <8 x double> %294, i64 4
  %298 = extractelement <8 x double> %294, i64 6
  %299 = fneg <8 x double> %283
  %300 = extractelement <8 x double> %299, i64 0
  %301 = extractelement <8 x double> %299, i64 2
  %302 = extractelement <8 x double> %299, i64 4
  %303 = extractelement <8 x double> %299, i64 6
  store double %285, ptr %264, align 8, !tbaa !231
  store double %286, ptr %265, align 8, !tbaa !231
  store double %287, ptr %266, align 8, !tbaa !231
  store double %288, ptr %267, align 8, !tbaa !231
  store double %290, ptr %268, align 8, !tbaa !231
  store double %291, ptr %269, align 8, !tbaa !231
  store double %292, ptr %270, align 8, !tbaa !231
  store double %293, ptr %271, align 8, !tbaa !231
  store double %295, ptr %272, align 8, !tbaa !231
  store double %296, ptr %273, align 8, !tbaa !231
  store double %297, ptr %274, align 8, !tbaa !231
  store double %298, ptr %275, align 8, !tbaa !231
  store double %300, ptr %276, align 8, !tbaa !231
  store double %301, ptr %277, align 8, !tbaa !231
  store double %302, ptr %278, align 8, !tbaa !231
  store double %303, ptr %279, align 8, !tbaa !231
  %304 = add nuw i64 %262, 16
  %305 = icmp eq i64 %304, %260
  br i1 %305, label %306, label %261, !llvm.loop !233

306:                                              ; preds = %261
  %307 = icmp samesign ult i64 %259, 5
  br i1 %307, label %.loopexit3.preheader, label %308, !prof !234

308:                                              ; preds = %254, %306
  %309 = phi i64 [ %260, %306 ], [ 0, %254 ]
  %310 = and i64 %14, 3
  %311 = icmp eq i64 %310, 0
  %312 = select i1 %311, i64 4, i64 %310
  %313 = sub nuw nsw i64 %14, %312
  br label %314

314:                                              ; preds = %314, %308
  %315 = phi i64 [ %309, %308 ], [ %327, %314 ]
  %316 = getelementptr inbounds nuw { double, double }, ptr %36, i64 %315
  %317 = getelementptr inbounds nuw i8, ptr %316, i64 8
  %318 = getelementptr i8, ptr %316, i64 24
  %319 = getelementptr i8, ptr %316, i64 40
  %320 = getelementptr i8, ptr %316, i64 56
  %321 = load <8 x double>, ptr %317, align 8, !tbaa !231
  %322 = fneg <8 x double> %321
  %323 = extractelement <8 x double> %322, i64 0
  %324 = extractelement <8 x double> %322, i64 2
  %325 = extractelement <8 x double> %322, i64 4
  %326 = extractelement <8 x double> %322, i64 6
  store double %323, ptr %317, align 8, !tbaa !231
  store double %324, ptr %318, align 8, !tbaa !231
  store double %325, ptr %319, align 8, !tbaa !231
  store double %326, ptr %320, align 8, !tbaa !231
  %327 = add nuw i64 %315, 4
  %328 = icmp eq i64 %327, %313
  br i1 %328, label %.loopexit3.preheader, label %314, !llvm.loop !235

.loopexit3.preheader:                             ; preds = %314, %252, %306
  %.ph = phi i64 [ 0, %252 ], [ %260, %306 ], [ %313, %314 ]
  br label %.loopexit3

.loopexit3:                                       ; preds = %.loopexit3.preheader, %.loopexit3
  %329 = phi i64 [ %334, %.loopexit3 ], [ %.ph, %.loopexit3.preheader ]
  %330 = getelementptr inbounds nuw { double, double }, ptr %36, i64 %329
  %331 = getelementptr inbounds nuw i8, ptr %330, i64 8
  %332 = load double, ptr %331, align 8, !tbaa !231
  %333 = fneg double %332
  store double %333, ptr %331, align 8, !tbaa !231
  %334 = add nuw nsw i64 %329, 1
  %335 = icmp eq i64 %334, %14
  br i1 %335, label %.loopexit, label %.loopexit3, !llvm.loop !236

.loopexit:                                        ; preds = %.loopexit3, %sparse_transpose_impl.exit.thread, %sparse_transpose_impl.exit
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: readwrite)
declare void @llvm.experimental.noalias.scope.decl(metadata) #27

; Function Attrs: nounwind memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local void @buchar_linalg_spadd_c128(ptr dead_on_unwind noalias writable writeonly sret({ i32, i64 }) align 8 captures(none) %0, ptr noalias noundef writeonly captures(none) initializes((0, 8)) %1, ptr noalias noundef writeonly captures(none) initializes((0, 8)) %2, ptr noalias noundef writeonly captures(none) initializes((0, 8)) %3, ptr noalias noundef writeonly captures(none) initializes((0, 8)) %4, ptr noalias noundef readonly captures(none) %5, ptr noalias noundef readonly captures(none) %6, ptr noundef readonly captures(none) %7, i64 noundef %8, ptr noalias noundef readonly captures(none) %9, ptr noalias noundef readonly captures(none) %10, ptr noundef readonly captures(none) %11, i64 noundef %12, double noundef %13, i64 noundef %14) local_unnamed_addr #26 {
  %16 = alloca %struct.bucle_rt_workspace, align 8
  store ptr null, ptr %1, align 8, !tbaa !208
  store ptr null, ptr %2, align 8, !tbaa !208
  store ptr null, ptr %3, align 8, !tbaa !89
  store i64 0, ptr %4, align 8, !tbaa !31
  call void @llvm.lifetime.start.p0(ptr nonnull %16) #31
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
  %27 = tail call ptr @malloc(i64 noundef %26) #35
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
  %35 = tail call ptr @malloc(i64 noundef %34) #35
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
  %43 = tail call ptr @malloc(i64 noundef %42) #35
  %44 = icmp eq ptr %43, null
  br i1 %44, label %53, label %45

45:                                               ; preds = %40
  %46 = icmp sgt i64 %14, 0
  br i1 %46, label %47, label %.loopexit27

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

.loopexit22:                                      ; preds = %315, %252, %.loopexit24
  %61 = phi i64 [ %221, %.loopexit24 ], [ %253, %252 ], [ %320, %315 ]
  %62 = icmp eq i64 %71, %14
  br i1 %62, label %.loopexit27, label %65, !llvm.loop !241

.loopexit27:                                      ; preds = %.loopexit22, %45
  %63 = phi i64 [ 0, %45 ], [ %61, %.loopexit22 ]
  %64 = getelementptr inbounds i64, ptr %27, i64 %14
  store i64 %63, ptr %64, align 8, !tbaa !31
  store ptr %27, ptr %1, align 8, !tbaa !208
  store ptr %35, ptr %2, align 8, !tbaa !208
  store ptr %43, ptr %3, align 8, !tbaa !89
  store i64 %63, ptr %4, align 8, !tbaa !31
  br label %.loopexit

65:                                               ; preds = %47, %.loopexit22
  %66 = phi i64 [ %75, %.loopexit22 ], [ %49, %47 ]
  %67 = phi i64 [ %73, %.loopexit22 ], [ %48, %47 ]
  %68 = phi i64 [ %61, %.loopexit22 ], [ 0, %47 ]
  %69 = phi i64 [ %71, %.loopexit22 ], [ 0, %47 ]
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
  br i1 %78, label %.preheader25, label %.loopexit26

.loopexit26:                                      ; preds = %214, %65
  %79 = phi i64 [ %67, %65 ], [ %215, %214 ]
  %80 = phi i64 [ %66, %65 ], [ %216, %214 ]
  %81 = phi i64 [ %68, %65 ], [ %217, %214 ]
  %82 = icmp slt i64 %79, %73
  br i1 %82, label %83, label %.loopexit24

83:                                               ; preds = %.loopexit26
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
  br i1 %116, label %.loopexit24, label %.preheader23

.preheader25:                                     ; preds = %65, %214
  %117 = phi i64 [ %217, %214 ], [ %68, %65 ]
  %118 = phi i64 [ %216, %214 ], [ %66, %65 ]
  %119 = phi i64 [ %215, %214 ], [ %67, %65 ]
  %120 = getelementptr inbounds i64, ptr %6, i64 %119
  %121 = load i64, ptr %120, align 8, !tbaa !31
  %122 = getelementptr inbounds i64, ptr %10, i64 %118
  %123 = load i64, ptr %122, align 8, !tbaa !31
  %124 = icmp slt i64 %121, %123
  br i1 %124, label %125, label %146

125:                                              ; preds = %.preheader25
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

146:                                              ; preds = %.preheader25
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
  br i1 %220, label %.preheader25, label %.loopexit26, !llvm.loop !257

.loopexit24:                                      ; preds = %280, %112, %.loopexit26
  %221 = phi i64 [ %81, %.loopexit26 ], [ %113, %112 ], [ %283, %280 ]
  %222 = icmp slt i64 %80, %75
  br i1 %222, label %223, label %.loopexit22

223:                                              ; preds = %.loopexit24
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
  br i1 %256, label %.loopexit22, label %.preheader

.preheader23:                                     ; preds = %112, %280
  %257 = phi i64 [ %283, %280 ], [ %114, %112 ]
  %258 = phi i64 [ %285, %280 ], [ %115, %112 ]
  %259 = getelementptr { double, double }, ptr %43, i64 %257
  %260 = add nsw i64 %258, 1
  switch i64 %8, label %272 [
    i64 2, label %.thread
    i64 1, label %.thread19
  ]

.thread:                                          ; preds = %.preheader23
  %261 = getelementptr inbounds { double, double }, ptr %7, i64 %258
  %262 = load <2 x double>, ptr %261, align 8, !tbaa !97
  store <2 x double> %262, ptr %259, align 8, !tbaa !97
  %263 = getelementptr inbounds { double, double }, ptr %7, i64 %260
  %264 = load double, ptr %263, align 8, !tbaa !97
  %265 = getelementptr inbounds nuw i8, ptr %263, i64 8
  %266 = load double, ptr %265, align 8, !tbaa !97
  br label %280

.thread19:                                        ; preds = %.preheader23
  %267 = getelementptr inbounds double, ptr %7, i64 %258
  %268 = load double, ptr %267, align 8, !tbaa !97, !noalias !242
  %269 = insertelement <2 x double> <double poison, double 0.000000e+00>, double %268, i64 0
  store <2 x double> %269, ptr %259, align 8, !tbaa !97
  %270 = getelementptr inbounds double, ptr %7, i64 %260
  %271 = load double, ptr %270, align 8, !tbaa !97, !noalias !242
  br label %280

272:                                              ; preds = %.preheader23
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

280:                                              ; preds = %272, %.thread, %.thread19
  %281 = phi double [ 0.000000e+00, %272 ], [ %266, %.thread ], [ 0.000000e+00, %.thread19 ]
  %282 = phi double [ %279, %272 ], [ %264, %.thread ], [ %271, %.thread19 ]
  %283 = add i64 %257, 2
  %284 = getelementptr i8, ptr %259, i64 16
  %285 = add nsw i64 %258, 2
  store double %282, ptr %284, align 8, !tbaa !97
  %286 = getelementptr i8, ptr %259, i64 24
  store double %281, ptr %286, align 8, !tbaa !97
  %287 = icmp eq i64 %285, %73
  br i1 %287, label %.loopexit24, label %.preheader23, !llvm.loop !261

.preheader:                                       ; preds = %252, %315
  %288 = phi i64 [ %320, %315 ], [ %254, %252 ]
  %289 = phi i64 [ %319, %315 ], [ %255, %252 ]
  switch i64 %12, label %305 [
    i64 2, label %.thread20
    i64 1, label %.thread21
  ]

.thread20:                                        ; preds = %.preheader
  %290 = getelementptr inbounds { double, double }, ptr %11, i64 %289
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

.thread21:                                        ; preds = %.preheader
  %298 = getelementptr inbounds double, ptr %11, i64 %289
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
  %306 = getelementptr inbounds i64, ptr %11, i64 %289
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

315:                                              ; preds = %305, %.thread20, %.thread21
  %.pre-phi = phi double [ %50, %305 ], [ %.pre, %.thread20 ], [ %50, %.thread21 ]
  %316 = phi double [ %314, %305 ], [ %295, %.thread20 ], [ %304, %.thread21 ]
  %317 = getelementptr inbounds { double, double }, ptr %43, i64 %288
  %318 = fmul double %13, %316
  %319 = add nsw i64 %289, 2
  %320 = add i64 %288, 2
  %321 = getelementptr i8, ptr %317, i64 16
  store double %318, ptr %321, align 8, !tbaa !97
  %322 = getelementptr i8, ptr %317, i64 24
  store double %.pre-phi, ptr %322, align 8, !tbaa !97
  %323 = icmp eq i64 %319, %75
  br i1 %323, label %.loopexit22, label %.preheader, !llvm.loop !262

.loopexit:                                        ; preds = %55, %15, %24, %.loopexit27
  %324 = phi i32 [ 0, %.loopexit27 ], [ 1, %15 ], [ 1, %24 ], [ 1, %55 ]
  %325 = phi i64 [ -1, %.loopexit27 ], [ %14, %15 ], [ %14, %24 ], [ %14, %55 ]
  store i32 %324, ptr %0, align 8, !tbaa !17
  %326 = getelementptr inbounds nuw i8, ptr %0, i64 8
  store i64 %325, ptr %326, align 8, !tbaa !31
  call void @llvm.lifetime.end.p0(ptr nonnull %16) #31
  ret void
}

; Function Attrs: nounwind memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local void @buchar_linalg_spmm_c128(ptr dead_on_unwind noalias writable writeonly sret({ i32, i64 }) align 8 captures(none) %0, ptr noalias noundef writeonly captures(none) initializes((0, 8)) %1, ptr noalias noundef writeonly captures(none) initializes((0, 8)) %2, ptr noalias noundef writeonly captures(none) initializes((0, 8)) %3, ptr noalias noundef writeonly captures(none) initializes((0, 8)) %4, ptr noalias noundef readonly captures(none) %5, ptr noalias noundef readonly captures(none) %6, ptr noundef readonly captures(none) %7, i64 noundef %8, ptr noalias noundef readonly captures(none) %9, ptr noalias noundef readonly captures(none) %10, ptr noundef readonly captures(none) %11, i64 noundef %12, i64 noundef %13, i64 noundef %14) local_unnamed_addr #26 {
  %16 = alloca %struct.bucle_rt_workspace, align 8
  store ptr null, ptr %1, align 8, !tbaa !208
  store ptr null, ptr %2, align 8, !tbaa !208
  store ptr null, ptr %3, align 8, !tbaa !89
  store i64 0, ptr %4, align 8, !tbaa !31
  call void @llvm.lifetime.start.p0(ptr nonnull %16) #31
  %17 = add i64 %13, 1
  %18 = icmp ult i64 %17, 2305843009213693952
  br i1 %18, label %19, label %.loopexit

19:                                               ; preds = %15
  %20 = shl nuw i64 %17, 3
  %21 = tail call i64 @llvm.umax.i64(i64 %20, i64 1)
  %22 = tail call ptr @malloc(i64 noundef %21) #35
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
  %30 = tail call ptr @malloc(i64 noundef %29) #35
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
  %38 = tail call ptr @malloc(i64 noundef %37) #35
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
  %67 = tail call ptr @malloc(i64 noundef %66) #35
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
  %75 = tail call ptr @malloc(i64 noundef %74) #35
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
  %317 = phi i64 [ %305, %.preheader55 ], [ %315, %313 ], [ %309, %.preheader47 ]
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
  %332 = phi i64 [ %304, %.loopexit48 ], [ %330, %328 ], [ %324, %.preheader ]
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
  call void @llvm.lifetime.end.p0(ptr nonnull %16) #31
  ret void
}

; Function Attrs: nounwind memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local void @buchar_linalg_spscale_c128(ptr dead_on_unwind noalias writable writeonly sret({ i32, i64 }) align 8 captures(none) %0, ptr noalias noundef writeonly captures(none) initializes((0, 8)) %1, ptr noalias noundef writeonly captures(none) initializes((0, 8)) %2, ptr noalias noundef writeonly captures(none) initializes((0, 8)) %3, ptr noalias noundef writeonly captures(none) initializes((0, 8)) %4, ptr noalias noundef readonly captures(none) %5, ptr noalias noundef readonly captures(none) %6, ptr noundef readonly captures(none) %7, i64 noundef %8, ptr noundef readonly captures(none) %9, i64 noundef %10, i64 noundef %11) local_unnamed_addr #26 {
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
  call void @llvm.lifetime.start.p0(ptr nonnull %13) #31, !noalias !309
  %16 = add i64 %11, 1
  %17 = icmp ult i64 %16, 2305843009213693952
  br i1 %17, label %18, label %.loopexit

18:                                               ; preds = %12
  %19 = shl nuw i64 %16, 3
  %20 = tail call i64 @llvm.umax.i64(i64 %19, i64 1)
  %21 = tail call ptr @malloc(i64 noundef %20) #35, !noalias !309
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
  %29 = tail call ptr @malloc(i64 noundef %28) #35, !noalias !309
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
  %37 = tail call ptr @malloc(i64 noundef %36) #35, !noalias !309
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
  call void @llvm.lifetime.end.p0(ptr nonnull %13) #31, !noalias !309
  ret void
}

; Function Attrs: nounwind memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local void @buchar_linalg_spdivide_c128(ptr dead_on_unwind noalias writable writeonly sret({ i32, i64 }) align 8 captures(none) %0, ptr noalias noundef writeonly captures(none) initializes((0, 8)) %1, ptr noalias noundef writeonly captures(none) initializes((0, 8)) %2, ptr noalias noundef writeonly captures(none) initializes((0, 8)) %3, ptr noalias noundef writeonly captures(none) initializes((0, 8)) %4, ptr noalias noundef readonly captures(none) %5, ptr noalias noundef readonly captures(none) %6, ptr noundef readonly captures(none) %7, i64 noundef %8, ptr noundef readonly captures(none) %9, i64 noundef %10, i64 noundef %11) local_unnamed_addr #26 {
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
  call void @llvm.lifetime.start.p0(ptr nonnull %13) #31, !noalias !341
  %16 = add i64 %11, 1
  %17 = icmp ult i64 %16, 2305843009213693952
  br i1 %17, label %18, label %.loopexit

18:                                               ; preds = %12
  %19 = shl nuw i64 %16, 3
  %20 = tail call i64 @llvm.umax.i64(i64 %19, i64 1)
  %21 = tail call ptr @malloc(i64 noundef %20) #35, !noalias !341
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
  %29 = tail call ptr @malloc(i64 noundef %28) #35, !noalias !341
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
  %37 = tail call ptr @malloc(i64 noundef %36) #35, !noalias !341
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
  call void @llvm.lifetime.end.p0(ptr nonnull %13) #31, !noalias !341
  ret void
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #6 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.15.142, ptr noundef nonnull @.str.116) #31
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.15.142, ptr noundef %0) #31
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.169)
  tail call void @exit(i32 noundef 1) #33
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #6 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.15.142, ptr noundef nonnull @.str.2.118) #31
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.15.142, ptr noundef %0) #31
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.15.142, ptr noundef nonnull @.str.3.119) #31
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.122, i64 noundef %1) #31
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.170)
  tail call void @exit(i32 noundef 1) #33
  unreachable
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define ptr @bucle_arc_retain(ptr returned captures(address_is_null, ret: address, provenance) %0) local_unnamed_addr #28 {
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.127) #31
  unreachable

19:                                               ; preds = %bucle_arc_alloc.exit.i
  %20 = getelementptr i8, ptr %hdr.i.i, i64 24
  store i64 %1, ptr %20, align 8, !tbaa !358
  %21 = add i64 %1, 1
  %22 = icmp slt i64 %21, 0
  br i1 %22, label %23, label %24

23:                                               ; preds = %19
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.127, i64 noundef %21) #31
  unreachable

24:                                               ; preds = %19
  %25 = tail call i64 @llvm.umax.i64(i64 %21, i64 1)
  %26 = tail call ptr @malloc(i64 noundef %25) #35
  %27 = icmp eq ptr %26, null
  br i1 %27, label %28, label %buchar_string_alloc.exit

28:                                               ; preds = %24
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.127) #31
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
define dso_local range(i64 0, 2) i64 @buchar_string_eq(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #29 {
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
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.15.142, ptr noundef %3) #31
  ret void
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i64 0, 2) i64 @buchar_variant_eq(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #29 {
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
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #30

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #30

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
attributes #24 = { nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #25 = { nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #26 = { nounwind memory(readwrite, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #27 = { mustprogress nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: readwrite) }
attributes #28 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable }
attributes #29 = { mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #30 = { nofree nounwind }
attributes #31 = { nounwind }
attributes #32 = { allocsize(0,1) }
attributes #33 = { cold noreturn nounwind }
attributes #34 = { allocsize(1) }
attributes #35 = { allocsize(0) }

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
