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
@.str.145 = private unnamed_addr constant [34 x i8] c"runtime error: out of memory in '\00", align 1
@.str.3.148 = private unnamed_addr constant [15 x i8] c"' cannot hold \00", align 1
@.str.6.151 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat
@.bucle_arc_site = private unnamed_addr constant [18 x i8] c"ARC type registry\00", align 1
@pool_current_page = internal unnamed_addr global [17 x ptr] zeroinitializer, align 16
@.str.190 = private unnamed_addr constant [5 x i8] c"free\00", align 1
@pool_empty_count = internal unnamed_addr global i32 0, align 4
@pool_empty_pages = internal unnamed_addr global ptr null, align 8
@.str.1.191 = private unnamed_addr constant [8 x i8] c"realloc\00", align 1
@pool_partial_pages = internal unnamed_addr global [17 x ptr] zeroinitializer, align 16
@.str.2.192 = private unnamed_addr constant [17 x i8] c"runtime error: '\00", align 1
@.str.4.194 = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@str = private unnamed_addr constant [42 x i8] c"' source and destination must not overlap\00", align 1
@str.205 = private unnamed_addr constant [15 x i8] c"] out of range\00", align 1
@str.206 = private unnamed_addr constant [52 x i8] c"sparse coordinate outside the declared matrix shape\00", align 1
@str.207 = private unnamed_addr constant [2 x i8] c")\00", align 1
@str.208 = private unnamed_addr constant [2 x i8] c"'\00", align 1
@str.209 = private unnamed_addr constant [10 x i8] c" elements\00", align 1
@str.210 = private unnamed_addr constant [52 x i8] c"' of a block the program allocator did not allocate\00", align 1

; Function Attrs: uwtable
define noundef i64 @main() local_unnamed_addr #0 {
entry:
  %0 = alloca { double, double }, align 16
  %1 = alloca { double, double }, align 16
  store ptr null, ptr @__bucle.src.13.complex_build, align 8
  %2 = alloca [2 x i64], align 8
  %3 = alloca { double, double }, align 16
  %4 = alloca [2 x i64], align 8
  %5 = alloca { double, double }, align 16
  %6 = alloca [2 x i64], align 8
  %7 = alloca { double, double }, align 16
  store ptr null, ptr @__bucle.src.14.complex_matrix, align 8
  store ptr null, ptr @__bucle.src.13.integer_build, align 8
  %8 = alloca [2 x i64], align 8
  %9 = alloca i64, align 8
  %10 = alloca [2 x i64], align 8
  %11 = alloca i64, align 8
  %12 = alloca [2 x i64], align 8
  %13 = alloca i64, align 8
  store ptr null, ptr @__bucle.src.14.integer_matrix, align 8
  store ptr null, ptr @__bucle.src.14.integer_vector, align 8
  %14 = alloca i64, align 8
  store ptr null, ptr @__bucle.src.14.complex_vector, align 8
  %15 = alloca i64, align 8
  store ptr null, ptr @__bucle.src.15.complex_product, align 8
  %16 = alloca i64, align 8
  store ptr null, ptr @__bucle.src.13.mixed_product, align 8
  %17 = alloca i64, align 8
  store ptr null, ptr @__bucle.src.5.added, align 8
  %18 = alloca { i32, i64 }, align 8
  %19 = alloca ptr, align 8
  %20 = alloca ptr, align 8
  %21 = alloca ptr, align 8
  %22 = alloca i64, align 8
  store ptr null, ptr @__bucle.src.10.subtracted, align 8
  %23 = alloca { i32, i64 }, align 8
  %24 = alloca ptr, align 8
  %25 = alloca ptr, align 8
  %26 = alloca ptr, align 8
  %27 = alloca i64, align 8
  store ptr null, ptr @__bucle.src.10.multiplied, align 8
  %28 = alloca { i32, i64 }, align 8
  %29 = alloca ptr, align 8
  %30 = alloca ptr, align 8
  %31 = alloca ptr, align 8
  %32 = alloca i64, align 8
  %33 = alloca { double, double }, align 8
  %34 = alloca { double, double }, align 8
  %35 = alloca { double, double }, align 8
  %36 = alloca { double, double }, align 8
  %37 = alloca { double, double }, align 8
  %38 = alloca { double, double }, align 8
  %39 = alloca { double, double }, align 8
  store ptr null, ptr @__bucle.src.6.scaled, align 8
  %40 = alloca { i32, i64 }, align 8
  %41 = alloca ptr, align 8
  %42 = alloca ptr, align 8
  %43 = alloca ptr, align 8
  %44 = alloca i64, align 8
  store ptr null, ptr @__bucle.src.7.divided, align 8
  %45 = alloca { i32, i64 }, align 8
  %46 = alloca ptr, align 8
  %47 = alloca ptr, align 8
  %48 = alloca ptr, align 8
  %49 = alloca i64, align 8
  %50 = alloca { double, double }, align 8
  %51 = alloca { double, double }, align 8
  %52 = alloca { double, double }, align 8
  %53 = alloca { double, double }, align 8
  store ptr null, ptr @__bucle.src.10.transposed, align 8
  %54 = alloca { i32, i64 }, align 8
  %55 = alloca ptr, align 8
  %56 = alloca ptr, align 8
  %57 = alloca ptr, align 8
  %58 = alloca i64, align 8
  store ptr null, ptr @__bucle.src.9.adjointed, align 8
  %59 = alloca { i32, i64 }, align 8
  %60 = alloca ptr, align 8
  %61 = alloca ptr, align 8
  %62 = alloca ptr, align 8
  %63 = alloca i64, align 8
  %64 = alloca { double, double }, align 8
  %65 = alloca { double, double }, align 8
  store ptr null, ptr @__bucle.src.12.product_into, align 8
  %66 = alloca i64, align 8
  store ptr null, ptr @__bucle.src.14.transpose_into, align 8
  %67 = alloca i64, align 8
  %68 = tail call ptr @buchar_sparsearray_new(i64 2, i64 16)
  %69 = getelementptr inbounds nuw i8, ptr %68, i64 16
  %70 = load ptr, ptr %69, align 8, !tbaa !46
  store i64 2, ptr %70, align 8, !tbaa !51
  %71 = getelementptr inbounds nuw i8, ptr %70, i64 8
  store i64 2, ptr %71, align 8, !tbaa !51
  store ptr %68, ptr @__bucle.src.13.complex_build, align 8
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %2, i8 0, i64 16, i1 false)
  store <2 x double> splat (double 1.000000e+00), ptr %3, align 16
  call void @buchar_sparsearray_add(ptr nonnull %68, ptr nonnull %2, ptr nonnull %3)
  %72 = load ptr, ptr @__bucle.src.13.complex_build, align 8
  store i64 0, ptr %4, align 8
  %73 = getelementptr inbounds nuw i8, ptr %4, i64 8
  store i64 1, ptr %73, align 8
  store <2 x double> <double 3.000000e+00, double 2.000000e+00>, ptr %5, align 16
  call void @buchar_sparsearray_add(ptr %72, ptr nonnull %4, ptr nonnull %5)
  %74 = load ptr, ptr @__bucle.src.13.complex_build, align 8
  store i64 1, ptr %6, align 8
  %75 = getelementptr inbounds nuw i8, ptr %6, i64 8
  store i64 1, ptr %75, align 8
  store <2 x double> <double 2.000000e+00, double -1.000000e+00>, ptr %7, align 16
  call void @buchar_sparsearray_add(ptr %74, ptr nonnull %6, ptr nonnull %7)
  %76 = load ptr, ptr @__bucle.src.13.complex_build, align 8
  %77 = getelementptr inbounds nuw i8, ptr %76, i64 32
  %78 = load i64, ptr %77, align 8, !tbaa !52
  %79 = tail call fastcc ptr @buchar_sparsematrix_new(i64 noundef 2, i64 noundef 2, i64 noundef 16)
  %80 = icmp eq i64 %78, 0
  br i1 %80, label %buchar_sparsematrix_finalize.specialized.1.exit, label %81

81:                                               ; preds = %entry
  %82 = load ptr, ptr %76, align 8, !tbaa !53
  %83 = load ptr, ptr %79, align 8, !tbaa !54
  %84 = icmp sgt i64 %78, 0
  br i1 %84, label %.preheader8.i, label %.loopexit9.i

.preheader8.i:                                    ; preds = %81, %97
  %85 = phi i64 [ %102, %97 ], [ 0, %81 ]
  %86 = shl i64 %85, 4
  %87 = getelementptr inbounds i8, ptr %82, i64 %86
  %88 = load i64, ptr %87, align 8, !tbaa !51
  %89 = icmp sgt i64 %88, -1
  br i1 %89, label %90, label %96

90:                                               ; preds = %.preheader8.i
  %91 = getelementptr i8, ptr %87, i64 8
  %92 = load i64, ptr %91, align 8, !tbaa !51
  %93 = icmp samesign ult i64 %88, 2
  %94 = icmp ult i64 %92, 2
  %95 = select i1 %93, i1 %94, i1 false
  br i1 %95, label %97, label %96

96:                                               ; preds = %90, %.preheader8.i
  tail call void @buchar_sparse_coord_error() #31
  unreachable

97:                                               ; preds = %90
  %98 = getelementptr i64, ptr %83, i64 %88
  %99 = getelementptr i8, ptr %98, i64 8
  %100 = load i64, ptr %99, align 8, !tbaa !51
  %101 = add i64 %100, 1
  store i64 %101, ptr %99, align 8, !tbaa !51
  %102 = add nuw nsw i64 %85, 1
  %103 = icmp eq i64 %102, %78
  br i1 %103, label %.loopexit9.i, label %.preheader8.i, !llvm.loop !56

.loopexit9.i:                                     ; preds = %97, %81
  %104 = load i64, ptr %83, align 8, !tbaa !51
  br label %105

105:                                              ; preds = %105, %.loopexit9.i
  %106 = phi i64 [ %111, %105 ], [ %104, %.loopexit9.i ]
  %107 = phi i64 [ %108, %105 ], [ 0, %.loopexit9.i ]
  %108 = add nuw nsw i64 %107, 1
  %109 = getelementptr inbounds nuw i64, ptr %83, i64 %108
  %110 = load i64, ptr %109, align 8, !tbaa !51
  %111 = add i64 %110, %106
  store i64 %111, ptr %109, align 8, !tbaa !51
  %112 = icmp eq i64 %108, 2
  br i1 %112, label %113, label %105, !llvm.loop !61

113:                                              ; preds = %105
  %114 = icmp slt i64 %78, 0
  br i1 %114, label %115, label %116

115:                                              ; preds = %113
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.82, i64 noundef %78) #31
  unreachable

116:                                              ; preds = %113
  %117 = icmp samesign ugt i64 %78, 2305843009213693951
  br i1 %117, label %118, label %119

118:                                              ; preds = %116
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.82, i64 noundef %78) #31
  unreachable

119:                                              ; preds = %116
  %120 = shl nuw i64 %78, 3
  %121 = icmp samesign ult i64 %78, 33
  br i1 %121, label %122, label %125

122:                                              ; preds = %119
  %123 = tail call ptr @bucle_pool_malloc(i64 noundef %120)
  %124 = icmp eq ptr %123, null
  br i1 %124, label %131, label %135

125:                                              ; preds = %119
  %126 = icmp samesign ugt i64 %78, 2305843009213693949
  br i1 %126, label %131, label %127

127:                                              ; preds = %125
  %128 = add nuw i64 %120, 16
  %129 = tail call ptr @calloc(i64 noundef 1, i64 noundef range(i64 273, 0) %128) #32
  %130 = icmp eq ptr %129, null
  br i1 %130, label %131, label %bucle_pool_calloc.exit.i

131:                                              ; preds = %127, %125, %122
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.82) #31
  unreachable

bucle_pool_calloc.exit.i:                         ; preds = %127
  %132 = getelementptr inbounds nuw i8, ptr %129, i64 8
  store i64 5498700876338124098, ptr %132, align 8, !tbaa !63
  %133 = icmp samesign ugt i64 %78, 1152921504606846975
  br i1 %133, label %134, label %142

134:                                              ; preds = %bucle_pool_calloc.exit.i
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.82, i64 noundef %78) #31
  unreachable

135:                                              ; preds = %122
  tail call void @llvm.memset.p0.i64(ptr nonnull align 1 %123, i8 0, i64 range(i64 0, 257) %120, i1 false)
  %136 = shl nuw nsw i64 %78, 4
  %137 = icmp samesign ult i64 %78, 17
  br i1 %137, label %138, label %.thread42.i

138:                                              ; preds = %135
  %139 = tail call ptr @bucle_pool_malloc(i64 noundef %136)
  %140 = icmp eq ptr %139, null
  br i1 %140, label %154, label %141

141:                                              ; preds = %138
  tail call void @llvm.memset.p0.i64(ptr nonnull align 1 %139, i8 0, i64 range(i64 0, 257) %136, i1 false)
  br label %bucle_pool_calloc.exit1.i

142:                                              ; preds = %bucle_pool_calloc.exit.i
  %143 = getelementptr inbounds nuw i8, ptr %129, i64 16
  %144 = shl nuw i64 %78, 4
  %145 = icmp eq i64 %78, 1152921504606846975
  br i1 %145, label %154, label %.thread42.i

.thread42.i:                                      ; preds = %142, %135
  %146 = phi ptr [ %143, %142 ], [ %123, %135 ]
  %147 = phi i64 [ %144, %142 ], [ %136, %135 ]
  %148 = add nuw i64 %147, 16
  %149 = tail call ptr @calloc(i64 noundef 1, i64 noundef range(i64 273, 0) %148) #32
  %150 = icmp eq ptr %149, null
  br i1 %150, label %154, label %151

151:                                              ; preds = %.thread42.i
  %152 = getelementptr inbounds nuw i8, ptr %149, i64 8
  store i64 5498700876338124098, ptr %152, align 8, !tbaa !63
  %153 = getelementptr inbounds nuw i8, ptr %149, i64 16
  br label %bucle_pool_calloc.exit1.i

154:                                              ; preds = %.thread42.i, %142, %138
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.82) #31
  unreachable

bucle_pool_calloc.exit1.i:                        ; preds = %151, %141
  %155 = phi ptr [ %146, %151 ], [ %123, %141 ]
  %156 = phi ptr [ %153, %151 ], [ %139, %141 ]
  %157 = tail call dereferenceable_or_null(24) ptr @bucle_pool_malloc(i64 noundef 24)
  %158 = icmp eq ptr %157, null
  br i1 %158, label %159, label %160

159:                                              ; preds = %bucle_pool_calloc.exit1.i
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.82) #31
  unreachable

160:                                              ; preds = %bucle_pool_calloc.exit1.i
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(24) %157, ptr noundef nonnull align 1 dereferenceable(24) %83, i64 24, i1 false)
  %161 = getelementptr inbounds nuw i8, ptr %76, i64 8
  %162 = load ptr, ptr %161, align 8, !tbaa !66
  br label %167

163:                                              ; preds = %167
  %164 = tail call dereferenceable_or_null(24) ptr @bucle_pool_malloc(i64 noundef 24)
  %165 = icmp eq ptr %164, null
  br i1 %165, label %166, label %bucle_pool_calloc.exit3.i

bucle_pool_calloc.exit3.i:                        ; preds = %163
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(24) %164, i8 0, i64 range(i64 0, 257) 24, i1 false)
  %.pre.i = load i64, ptr %83, align 8, !tbaa !51
  br label %191

166:                                              ; preds = %163
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.82) #31
  unreachable

167:                                              ; preds = %167, %160
  %168 = phi i64 [ 0, %160 ], [ %182, %167 ]
  %169 = shl i64 %168, 4
  %170 = getelementptr inbounds i8, ptr %82, i64 %169
  %171 = load i64, ptr %170, align 8, !tbaa !51
  %172 = getelementptr inbounds i64, ptr %157, i64 %171
  %173 = load i64, ptr %172, align 8, !tbaa !51
  %174 = add i64 %173, 1
  store i64 %174, ptr %172, align 8, !tbaa !51
  %175 = getelementptr i8, ptr %170, i64 8
  %176 = load i64, ptr %175, align 8, !tbaa !51
  %177 = getelementptr inbounds i64, ptr %155, i64 %173
  store i64 %176, ptr %177, align 8, !tbaa !51
  %178 = getelementptr inbounds i8, ptr %162, i64 %169
  %179 = shl i64 %173, 4
  %180 = getelementptr inbounds i8, ptr %156, i64 %179
  %181 = load <2 x double>, ptr %178, align 1, !noalias !67
  store <2 x double> %181, ptr %180, align 1
  %182 = add nuw nsw i64 %168, 1
  %183 = icmp eq i64 %182, %78
  br i1 %183, label %163, label %167, !llvm.loop !70

.loopexit4.i:                                     ; preds = %268, %.loopexit6.i
  %184 = phi i64 [ %194, %.loopexit6.i ], [ %269, %268 ]
  %185 = icmp eq i64 %195, 2
  br i1 %185, label %186, label %191, !llvm.loop !71

186:                                              ; preds = %.loopexit4.i
  %187 = getelementptr inbounds nuw i8, ptr %164, i64 16
  store i64 %184, ptr %187, align 8, !tbaa !51
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(24) %83, ptr noundef nonnull align 1 dereferenceable(24) %164, i64 24, i1 false)
  tail call void @bucle_pool_free(ptr noundef %164)
  tail call void @bucle_pool_free(ptr noundef %157)
  %188 = getelementptr inbounds nuw i8, ptr %79, i64 8
  store ptr %155, ptr %188, align 8, !tbaa !72
  %189 = getelementptr inbounds nuw i8, ptr %79, i64 16
  store ptr %156, ptr %189, align 8, !tbaa !73
  %190 = getelementptr inbounds nuw i8, ptr %79, i64 40
  store i64 %184, ptr %190, align 8, !tbaa !74
  br label %buchar_sparsematrix_finalize.specialized.1.exit

191:                                              ; preds = %.loopexit4.i, %bucle_pool_calloc.exit3.i
  %192 = phi i64 [ %197, %.loopexit4.i ], [ %.pre.i, %bucle_pool_calloc.exit3.i ]
  %193 = phi i64 [ 1, %.loopexit4.i ], [ 0, %bucle_pool_calloc.exit3.i ]
  %194 = phi i64 [ %184, %.loopexit4.i ], [ 0, %bucle_pool_calloc.exit3.i ]
  %195 = add nuw nsw i64 %193, 1
  %196 = getelementptr inbounds nuw i64, ptr %83, i64 %195
  %197 = load i64, ptr %196, align 8, !tbaa !51
  %198 = getelementptr inbounds nuw i64, ptr %164, i64 %193
  store i64 %194, ptr %198, align 8, !tbaa !51
  %199 = icmp slt i64 %192, %197
  br i1 %199, label %.preheader7.i, label %.loopexit6.i

.preheader7.i:                                    ; preds = %191, %.loopexit.i
  %200 = phi i64 [ %220, %.loopexit.i ], [ %192, %191 ]
  %201 = icmp sgt i64 %200, %192
  br i1 %201, label %202, label %.loopexit.i

202:                                              ; preds = %.preheader7.i
  %203 = getelementptr inbounds i64, ptr %155, i64 %200
  %204 = load i64, ptr %203, align 8, !tbaa !51
  br label %205

205:                                              ; preds = %211, %202
  %206 = phi i64 [ %207, %211 ], [ %200, %202 ]
  %207 = add nsw i64 %206, -1
  %208 = getelementptr inbounds i64, ptr %155, i64 %207
  %209 = load i64, ptr %208, align 8, !tbaa !51
  %210 = icmp slt i64 %204, %209
  br i1 %210, label %211, label %.loopexit.i

211:                                              ; preds = %205
  %212 = getelementptr inbounds i64, ptr %155, i64 %206
  store i64 %209, ptr %212, align 8, !tbaa !51
  store i64 %204, ptr %208, align 8, !tbaa !51
  %213 = shl i64 %206, 4
  %214 = getelementptr inbounds i8, ptr %156, i64 %213
  %215 = shl i64 %207, 4
  %216 = getelementptr inbounds i8, ptr %156, i64 %215
  %217 = load <2 x i64>, ptr %216, align 1, !noalias !75
  %218 = load <2 x i64>, ptr %214, align 1, !noalias !76
  store <2 x i64> %217, ptr %214, align 1
  store <2 x i64> %218, ptr %216, align 1
  %219 = icmp sgt i64 %207, %192
  br i1 %219, label %205, label %.loopexit.i, !llvm.loop !79

.loopexit.i:                                      ; preds = %205, %211, %.preheader7.i
  %220 = add nsw i64 %200, 1
  %221 = icmp eq i64 %220, %197
  br i1 %221, label %.preheader5.i, label %.preheader7.i, !llvm.loop !80

.loopexit6.i:                                     ; preds = %247, %191
  %222 = phi i64 [ %194, %191 ], [ %248, %247 ]
  %223 = icmp slt i64 %194, %222
  br i1 %223, label %.preheader.i, label %.loopexit4.i

.preheader5.i:                                    ; preds = %.loopexit.i, %247
  %224 = phi i64 [ %249, %247 ], [ %192, %.loopexit.i ]
  %225 = phi i64 [ %248, %247 ], [ %194, %.loopexit.i ]
  %226 = getelementptr inbounds i64, ptr %155, i64 %224
  %227 = load i64, ptr %226, align 8, !tbaa !51
  %228 = shl i64 %224, 4
  %229 = getelementptr inbounds i8, ptr %156, i64 %228
  %230 = load <2 x double>, ptr %229, align 1, !noalias !81
  %231 = icmp sgt i64 %225, %194
  br i1 %231, label %232, label %242

232:                                              ; preds = %.preheader5.i
  %233 = add nsw i64 %225, -1
  %234 = getelementptr inbounds i64, ptr %155, i64 %233
  %235 = load i64, ptr %234, align 8, !tbaa !51
  %236 = icmp eq i64 %235, %227
  br i1 %236, label %237, label %242

237:                                              ; preds = %232
  %238 = shl i64 %233, 4
  %239 = getelementptr inbounds i8, ptr %156, i64 %238
  %240 = load <2 x double>, ptr %239, align 1, !noalias !84
  %241 = fadd <2 x double> %230, %240
  store <2 x double> %241, ptr %239, align 1
  br label %247

242:                                              ; preds = %232, %.preheader5.i
  %243 = getelementptr inbounds i64, ptr %155, i64 %225
  store i64 %227, ptr %243, align 8, !tbaa !51
  %244 = shl i64 %225, 4
  %245 = getelementptr inbounds i8, ptr %156, i64 %244
  store <2 x double> %230, ptr %245, align 1
  %246 = add i64 %225, 1
  br label %247

247:                                              ; preds = %242, %237
  %248 = phi i64 [ %246, %242 ], [ %225, %237 ]
  %249 = add nsw i64 %224, 1
  %250 = icmp eq i64 %249, %197
  br i1 %250, label %.loopexit6.i, label %.preheader5.i, !llvm.loop !87

.preheader.i:                                     ; preds = %.loopexit6.i, %268
  %251 = phi i64 [ %270, %268 ], [ %194, %.loopexit6.i ]
  %252 = phi i64 [ %269, %268 ], [ %194, %.loopexit6.i ]
  %253 = shl i64 %251, 4
  %254 = getelementptr inbounds i8, ptr %156, i64 %253
  %255 = load <2 x double>, ptr %254, align 1, !noalias !88
  %256 = extractelement <2 x double> %255, i64 0
  %257 = fcmp oeq double %256, 0.000000e+00
  %258 = extractelement <2 x double> %255, i64 1
  %259 = fcmp oeq double %258, 0.000000e+00
  %260 = select i1 %257, i1 %259, i1 false
  br i1 %260, label %268, label %261

261:                                              ; preds = %.preheader.i
  %262 = getelementptr inbounds i64, ptr %155, i64 %251
  %263 = load i64, ptr %262, align 8, !tbaa !51
  %264 = getelementptr inbounds i64, ptr %155, i64 %252
  store i64 %263, ptr %264, align 8, !tbaa !51
  %265 = shl i64 %252, 4
  %266 = getelementptr inbounds i8, ptr %156, i64 %265
  store <2 x double> %255, ptr %266, align 1
  %267 = add i64 %252, 1
  br label %268

268:                                              ; preds = %261, %.preheader.i
  %269 = phi i64 [ %267, %261 ], [ %252, %.preheader.i ]
  %270 = add nsw i64 %251, 1
  %271 = icmp eq i64 %270, %222
  br i1 %271, label %.loopexit4.i, label %.preheader.i, !llvm.loop !91

buchar_sparsematrix_finalize.specialized.1.exit:  ; preds = %entry, %186
  store ptr %79, ptr @__bucle.src.14.complex_matrix, align 8
  %272 = tail call ptr @buchar_sparsearray_new(i64 2, i64 8)
  %273 = getelementptr inbounds nuw i8, ptr %272, i64 16
  %274 = load ptr, ptr %273, align 8, !tbaa !46
  store i64 2, ptr %274, align 8, !tbaa !51
  %275 = getelementptr inbounds nuw i8, ptr %274, i64 8
  store i64 2, ptr %275, align 8, !tbaa !51
  store ptr %272, ptr @__bucle.src.13.integer_build, align 8
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %8, i8 0, i64 16, i1 false)
  store i64 3, ptr %9, align 8
  call void @buchar_sparsearray_add(ptr nonnull %272, ptr nonnull %8, ptr nonnull %9)
  %276 = load ptr, ptr @__bucle.src.13.integer_build, align 8
  store i64 0, ptr %10, align 8
  %277 = getelementptr inbounds nuw i8, ptr %10, i64 8
  store i64 1, ptr %277, align 8
  store i64 4, ptr %11, align 8
  call void @buchar_sparsearray_add(ptr %276, ptr nonnull %10, ptr nonnull %11)
  %278 = load ptr, ptr @__bucle.src.13.integer_build, align 8
  store i64 1, ptr %12, align 8
  %279 = getelementptr inbounds nuw i8, ptr %12, i64 8
  store i64 0, ptr %279, align 8
  store i64 5, ptr %13, align 8
  call void @buchar_sparsearray_add(ptr %278, ptr nonnull %12, ptr nonnull %13)
  %280 = load ptr, ptr @__bucle.src.13.integer_build, align 8
  %281 = getelementptr inbounds nuw i8, ptr %280, i64 32
  %282 = load i64, ptr %281, align 8, !tbaa !52
  %283 = tail call fastcc ptr @buchar_sparsematrix_new(i64 noundef 2, i64 noundef 2, i64 noundef 8)
  %284 = icmp eq i64 %282, 0
  br i1 %284, label %buchar_sparsematrix_finalize.specialized.2.exit, label %285

285:                                              ; preds = %buchar_sparsematrix_finalize.specialized.1.exit
  %286 = load ptr, ptr %280, align 8, !tbaa !53
  %287 = load ptr, ptr %283, align 8, !tbaa !54
  %288 = icmp sgt i64 %282, 0
  br i1 %288, label %.preheader8.i309, label %.loopexit9.i292

.preheader8.i309:                                 ; preds = %285, %301
  %289 = phi i64 [ %306, %301 ], [ 0, %285 ]
  %290 = shl i64 %289, 4
  %291 = getelementptr inbounds i8, ptr %286, i64 %290
  %292 = load i64, ptr %291, align 8, !tbaa !51
  %293 = icmp sgt i64 %292, -1
  br i1 %293, label %294, label %300

294:                                              ; preds = %.preheader8.i309
  %295 = getelementptr i8, ptr %291, i64 8
  %296 = load i64, ptr %295, align 8, !tbaa !51
  %297 = icmp samesign ult i64 %292, 2
  %298 = icmp ult i64 %296, 2
  %299 = select i1 %297, i1 %298, i1 false
  br i1 %299, label %301, label %300

300:                                              ; preds = %294, %.preheader8.i309
  tail call void @buchar_sparse_coord_error() #31
  unreachable

301:                                              ; preds = %294
  %302 = getelementptr i64, ptr %287, i64 %292
  %303 = getelementptr i8, ptr %302, i64 8
  %304 = load i64, ptr %303, align 8, !tbaa !51
  %305 = add i64 %304, 1
  store i64 %305, ptr %303, align 8, !tbaa !51
  %306 = add nuw nsw i64 %289, 1
  %307 = icmp eq i64 %306, %282
  br i1 %307, label %.loopexit9.i292, label %.preheader8.i309, !llvm.loop !92

.loopexit9.i292:                                  ; preds = %301, %285
  %308 = load i64, ptr %287, align 8, !tbaa !51
  br label %309

309:                                              ; preds = %309, %.loopexit9.i292
  %310 = phi i64 [ %315, %309 ], [ %308, %.loopexit9.i292 ]
  %311 = phi i64 [ %312, %309 ], [ 0, %.loopexit9.i292 ]
  %312 = add nuw nsw i64 %311, 1
  %313 = getelementptr inbounds nuw i64, ptr %287, i64 %312
  %314 = load i64, ptr %313, align 8, !tbaa !51
  %315 = add i64 %314, %310
  store i64 %315, ptr %313, align 8, !tbaa !51
  %316 = icmp eq i64 %312, 2
  br i1 %316, label %317, label %309, !llvm.loop !93

317:                                              ; preds = %309
  %318 = icmp slt i64 %282, 0
  br i1 %318, label %319, label %320

319:                                              ; preds = %317
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.82, i64 noundef %282) #31
  unreachable

320:                                              ; preds = %317
  %321 = icmp samesign ugt i64 %282, 2305843009213693951
  br i1 %321, label %322, label %323

322:                                              ; preds = %320
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.82, i64 noundef %282) #31
  unreachable

323:                                              ; preds = %320
  %324 = shl nuw i64 %282, 3
  %325 = icmp samesign ult i64 %282, 33
  br i1 %325, label %326, label %329

326:                                              ; preds = %323
  %327 = tail call ptr @bucle_pool_malloc(i64 noundef %324)
  %328 = icmp eq ptr %327, null
  br i1 %328, label %335, label %336

329:                                              ; preds = %323
  %330 = icmp samesign ugt i64 %282, 2305843009213693949
  br i1 %330, label %335, label %331

331:                                              ; preds = %329
  %332 = add nuw i64 %324, 16
  %333 = tail call ptr @calloc(i64 noundef 1, i64 noundef range(i64 273, 0) %332) #32
  %334 = icmp eq ptr %333, null
  br i1 %334, label %335, label %340

335:                                              ; preds = %331, %329, %326
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.82) #31
  unreachable

336:                                              ; preds = %326
  tail call void @llvm.memset.p0.i64(ptr nonnull align 1 %327, i8 0, i64 range(i64 0, 257) %324, i1 false)
  %337 = tail call ptr @bucle_pool_malloc(i64 noundef %324)
  %338 = icmp eq ptr %337, null
  br i1 %338, label %348, label %339

339:                                              ; preds = %336
  tail call void @llvm.memset.p0.i64(ptr nonnull align 1 %337, i8 0, i64 range(i64 0, 257) %324, i1 false)
  br label %bucle_pool_calloc.exit1.i293

340:                                              ; preds = %331
  %341 = getelementptr inbounds nuw i8, ptr %333, i64 8
  store i64 5498700876338124098, ptr %341, align 8, !tbaa !63
  %342 = tail call ptr @calloc(i64 noundef 1, i64 noundef range(i64 273, 0) %332) #32
  %343 = icmp eq ptr %342, null
  br i1 %343, label %348, label %344

344:                                              ; preds = %340
  %345 = getelementptr inbounds nuw i8, ptr %333, i64 16
  %346 = getelementptr inbounds nuw i8, ptr %342, i64 8
  store i64 5498700876338124098, ptr %346, align 8, !tbaa !63
  %347 = getelementptr inbounds nuw i8, ptr %342, i64 16
  br label %bucle_pool_calloc.exit1.i293

348:                                              ; preds = %340, %336
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.82) #31
  unreachable

bucle_pool_calloc.exit1.i293:                     ; preds = %344, %339
  %349 = phi ptr [ %345, %344 ], [ %327, %339 ]
  %350 = phi ptr [ %347, %344 ], [ %337, %339 ]
  %351 = tail call dereferenceable_or_null(24) ptr @bucle_pool_malloc(i64 noundef 24)
  %352 = icmp eq ptr %351, null
  br i1 %352, label %353, label %354

353:                                              ; preds = %bucle_pool_calloc.exit1.i293
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.82) #31
  unreachable

354:                                              ; preds = %bucle_pool_calloc.exit1.i293
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(24) %351, ptr noundef nonnull align 1 dereferenceable(24) %287, i64 24, i1 false)
  %355 = getelementptr inbounds nuw i8, ptr %280, i64 8
  %356 = load ptr, ptr %355, align 8, !tbaa !66
  br label %361

357:                                              ; preds = %361
  %358 = tail call dereferenceable_or_null(24) ptr @bucle_pool_malloc(i64 noundef 24)
  %359 = icmp eq ptr %358, null
  br i1 %359, label %360, label %bucle_pool_calloc.exit3.i294

bucle_pool_calloc.exit3.i294:                     ; preds = %357
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(24) %358, i8 0, i64 range(i64 0, 257) 16, i1 false)
  %.pre.i295 = load i64, ptr %287, align 8, !tbaa !51
  br label %386

360:                                              ; preds = %357
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.82) #31
  unreachable

361:                                              ; preds = %361, %354
  %362 = phi i64 [ 0, %354 ], [ %377, %361 ]
  %363 = shl i64 %362, 4
  %364 = getelementptr inbounds i8, ptr %286, i64 %363
  %365 = load i64, ptr %364, align 8, !tbaa !51
  %366 = getelementptr inbounds i64, ptr %351, i64 %365
  %367 = load i64, ptr %366, align 8, !tbaa !51
  %368 = add i64 %367, 1
  store i64 %368, ptr %366, align 8, !tbaa !51
  %369 = getelementptr i8, ptr %364, i64 8
  %370 = load i64, ptr %369, align 8, !tbaa !51
  %371 = getelementptr inbounds i64, ptr %349, i64 %367
  store i64 %370, ptr %371, align 8, !tbaa !51
  %372 = shl i64 %362, 3
  %373 = getelementptr inbounds i8, ptr %356, i64 %372
  %374 = load i64, ptr %373, align 1, !noalias !94
  %375 = shl i64 %367, 3
  %376 = getelementptr inbounds i8, ptr %350, i64 %375
  store i64 %374, ptr %376, align 1
  %377 = add nuw nsw i64 %362, 1
  %378 = icmp eq i64 %377, %282
  br i1 %378, label %357, label %361, !llvm.loop !97

.loopexit4.i297:                                  ; preds = %457, %.loopexit6.i296
  %379 = phi i64 [ %389, %.loopexit6.i296 ], [ %458, %457 ]
  %380 = icmp eq i64 %390, 2
  br i1 %380, label %381, label %386, !llvm.loop !98

381:                                              ; preds = %.loopexit4.i297
  %382 = getelementptr inbounds nuw i8, ptr %358, i64 16
  store i64 %379, ptr %382, align 8, !tbaa !51
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(24) %287, ptr noundef nonnull align 1 dereferenceable(24) %358, i64 24, i1 false)
  tail call void @bucle_pool_free(ptr noundef %358)
  tail call void @bucle_pool_free(ptr noundef %351)
  %383 = getelementptr inbounds nuw i8, ptr %283, i64 8
  store ptr %349, ptr %383, align 8, !tbaa !72
  %384 = getelementptr inbounds nuw i8, ptr %283, i64 16
  store ptr %350, ptr %384, align 8, !tbaa !73
  %385 = getelementptr inbounds nuw i8, ptr %283, i64 40
  store i64 %379, ptr %385, align 8, !tbaa !74
  br label %buchar_sparsematrix_finalize.specialized.2.exit

386:                                              ; preds = %.loopexit4.i297, %bucle_pool_calloc.exit3.i294
  %387 = phi i64 [ %392, %.loopexit4.i297 ], [ %.pre.i295, %bucle_pool_calloc.exit3.i294 ]
  %388 = phi i64 [ 1, %.loopexit4.i297 ], [ 0, %bucle_pool_calloc.exit3.i294 ]
  %389 = phi i64 [ %379, %.loopexit4.i297 ], [ 0, %bucle_pool_calloc.exit3.i294 ]
  %390 = add nuw nsw i64 %388, 1
  %391 = getelementptr inbounds nuw i64, ptr %287, i64 %390
  %392 = load i64, ptr %391, align 8, !tbaa !51
  %393 = getelementptr inbounds nuw i64, ptr %358, i64 %388
  store i64 %389, ptr %393, align 8, !tbaa !51
  %394 = icmp slt i64 %387, %392
  br i1 %394, label %.preheader7.i302, label %.loopexit6.i296

.preheader7.i302:                                 ; preds = %386, %.loopexit.i303
  %395 = phi i64 [ %413, %.loopexit.i303 ], [ %387, %386 ]
  %396 = icmp sgt i64 %395, %387
  br i1 %396, label %397, label %.loopexit.i303

397:                                              ; preds = %.preheader7.i302
  %398 = getelementptr inbounds i64, ptr %349, i64 %395
  %399 = load i64, ptr %398, align 8, !tbaa !51
  br label %400

400:                                              ; preds = %406, %397
  %401 = phi i64 [ %402, %406 ], [ %395, %397 ]
  %402 = add nsw i64 %401, -1
  %403 = getelementptr inbounds i64, ptr %349, i64 %402
  %404 = load i64, ptr %403, align 8, !tbaa !51
  %405 = icmp slt i64 %399, %404
  br i1 %405, label %406, label %.loopexit.i303

406:                                              ; preds = %400
  %407 = getelementptr inbounds i64, ptr %349, i64 %401
  store i64 %404, ptr %407, align 8, !tbaa !51
  store i64 %399, ptr %403, align 8, !tbaa !51
  %408 = shl i64 %402, 3
  %409 = getelementptr inbounds i8, ptr %350, i64 %408
  %410 = load <2 x i64>, ptr %409, align 1, !noalias !75
  %411 = shufflevector <2 x i64> %410, <2 x i64> poison, <2 x i32> <i32 1, i32 0>
  store <2 x i64> %411, ptr %409, align 1
  %412 = icmp sgt i64 %402, %387
  br i1 %412, label %400, label %.loopexit.i303, !llvm.loop !99

.loopexit.i303:                                   ; preds = %400, %406, %.preheader7.i302
  %413 = add nsw i64 %395, 1
  %414 = icmp eq i64 %413, %392
  br i1 %414, label %.preheader5.i305, label %.preheader7.i302, !llvm.loop !100

.loopexit6.i296:                                  ; preds = %440, %386
  %415 = phi i64 [ %389, %386 ], [ %441, %440 ]
  %416 = icmp slt i64 %389, %415
  br i1 %416, label %.preheader.i299, label %.loopexit4.i297

.preheader5.i305:                                 ; preds = %.loopexit.i303, %440
  %417 = phi i64 [ %442, %440 ], [ %387, %.loopexit.i303 ]
  %418 = phi i64 [ %441, %440 ], [ %389, %.loopexit.i303 ]
  %419 = getelementptr inbounds i64, ptr %349, i64 %417
  %420 = load i64, ptr %419, align 8, !tbaa !51
  %421 = shl i64 %417, 3
  %422 = getelementptr inbounds i8, ptr %350, i64 %421
  %423 = load i64, ptr %422, align 1, !noalias !101
  %424 = icmp sgt i64 %418, %389
  br i1 %424, label %425, label %435

425:                                              ; preds = %.preheader5.i305
  %426 = add nsw i64 %418, -1
  %427 = getelementptr inbounds i64, ptr %349, i64 %426
  %428 = load i64, ptr %427, align 8, !tbaa !51
  %429 = icmp eq i64 %428, %420
  br i1 %429, label %430, label %435

430:                                              ; preds = %425
  %431 = shl i64 %426, 3
  %432 = getelementptr inbounds i8, ptr %350, i64 %431
  %433 = load i64, ptr %432, align 1, !noalias !104
  %434 = add i64 %433, %423
  store i64 %434, ptr %432, align 1
  br label %440

435:                                              ; preds = %425, %.preheader5.i305
  %436 = getelementptr inbounds i64, ptr %349, i64 %418
  store i64 %420, ptr %436, align 8, !tbaa !51
  %437 = shl i64 %418, 3
  %438 = getelementptr inbounds i8, ptr %350, i64 %437
  store i64 %423, ptr %438, align 1
  %439 = add i64 %418, 1
  br label %440

440:                                              ; preds = %435, %430
  %441 = phi i64 [ %439, %435 ], [ %418, %430 ]
  %442 = add nsw i64 %417, 1
  %443 = icmp eq i64 %442, %392
  br i1 %443, label %.loopexit6.i296, label %.preheader5.i305, !llvm.loop !107

.preheader.i299:                                  ; preds = %.loopexit6.i296, %457
  %444 = phi i64 [ %459, %457 ], [ %389, %.loopexit6.i296 ]
  %445 = phi i64 [ %458, %457 ], [ %389, %.loopexit6.i296 ]
  %446 = shl i64 %444, 3
  %447 = getelementptr inbounds i8, ptr %350, i64 %446
  %448 = load i64, ptr %447, align 1, !noalias !108
  %449 = icmp eq i64 %448, 0
  br i1 %449, label %457, label %450

450:                                              ; preds = %.preheader.i299
  %451 = getelementptr inbounds i64, ptr %349, i64 %444
  %452 = load i64, ptr %451, align 8, !tbaa !51
  %453 = getelementptr inbounds i64, ptr %349, i64 %445
  store i64 %452, ptr %453, align 8, !tbaa !51
  %454 = shl i64 %445, 3
  %455 = getelementptr inbounds i8, ptr %350, i64 %454
  store i64 %448, ptr %455, align 1
  %456 = add i64 %445, 1
  br label %457

457:                                              ; preds = %450, %.preheader.i299
  %458 = phi i64 [ %456, %450 ], [ %445, %.preheader.i299 ]
  %459 = add nsw i64 %444, 1
  %460 = icmp eq i64 %459, %415
  br i1 %460, label %.loopexit4.i297, label %.preheader.i299, !llvm.loop !111

buchar_sparsematrix_finalize.specialized.2.exit:  ; preds = %buchar_sparsematrix_finalize.specialized.1.exit, %381
  store ptr %283, ptr @__bucle.src.14.integer_matrix, align 8
  store i64 2, ptr %14, align 8
  %461 = call noundef nonnull align 8 dereferenceable(48) ptr @buchar_dynarray_new_shaped(i64 1, i64 8, ptr nonnull %14)
  %462 = load ptr, ptr %461, align 8, !tbaa !112
  %463 = getelementptr inbounds nuw i8, ptr %461, i64 24
  store i64 2, ptr %462, align 4
  %464 = load ptr, ptr %461, align 8, !tbaa !112
  %465 = load i64, ptr %463, align 8, !tbaa !113
  %466 = getelementptr inbounds i8, ptr %464, i64 %465
  store i64 3, ptr %466, align 4
  store ptr %461, ptr @__bucle.src.14.integer_vector, align 8
  store i64 2, ptr %15, align 8
  %467 = call noundef nonnull align 8 dereferenceable(48) ptr @buchar_dynarray_new_shaped(i64 1, i64 16, ptr nonnull %15)
  %468 = load ptr, ptr %467, align 8, !tbaa !112
  %469 = getelementptr inbounds nuw i8, ptr %467, i64 24
  store <2 x double> splat (double 1.000000e+00), ptr %468, align 8
  %470 = load ptr, ptr %467, align 8, !tbaa !112
  %471 = load i64, ptr %469, align 8, !tbaa !113
  %472 = getelementptr inbounds i8, ptr %470, i64 %471
  store <2 x double> <double 2.000000e+00, double 0.000000e+00>, ptr %472, align 8
  store ptr %467, ptr @__bucle.src.14.complex_vector, align 8
  %473 = load ptr, ptr @__bucle.src.14.complex_matrix, align 8
  %474 = load ptr, ptr @__bucle.src.14.integer_vector, align 8
  %475 = getelementptr inbounds nuw i8, ptr %473, i64 32
  %476 = load i64, ptr %475, align 4
  %477 = getelementptr inbounds nuw i8, ptr %474, i64 40
  %478 = load i64, ptr %477, align 8, !tbaa !113
  %.not = icmp eq i64 %478, %476
  br i1 %.not, label %linalg.extent.ok1, label %linalg.extent.err0

linalg.extent.err0:                               ; preds = %buchar_sparsematrix_finalize.specialized.2.exit
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.532, ptr nonnull @.str.lit.209, i64 %476, i64 %478)
  unreachable

linalg.extent.ok1:                                ; preds = %buchar_sparsematrix_finalize.specialized.2.exit
  %479 = getelementptr inbounds nuw i8, ptr %473, i64 24
  %480 = load i64, ptr %479, align 4
  store i64 %480, ptr %16, align 8
  %481 = call noundef nonnull align 8 dereferenceable(48) ptr @buchar_dynarray_new_shaped(i64 1, i64 16, ptr nonnull %16)
  %482 = load ptr, ptr %481, align 8, !tbaa !112
  %483 = load ptr, ptr %473, align 8
  %484 = getelementptr inbounds nuw i8, ptr %473, i64 8
  %485 = load ptr, ptr %484, align 8
  %486 = getelementptr inbounds nuw i8, ptr %473, i64 16
  %487 = load ptr, ptr %486, align 8
  %488 = load ptr, ptr %474, align 8, !tbaa !112
  tail call void @llvm.experimental.noalias.scope.decl(metadata !115)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !118)
  %489 = icmp sgt i64 %480, 0
  br i1 %489, label %490, label %buchar_linalg_spmv_c128.exit

490:                                              ; preds = %linalg.extent.ok1
  %491 = load i64, ptr %483, align 8, !tbaa !51, !alias.scope !115, !noalias !118
  br label %492

492:                                              ; preds = %.loopexit.i312, %490
  %493 = phi i64 [ %497, %.loopexit.i312 ], [ %491, %490 ]
  %494 = phi i64 [ %495, %.loopexit.i312 ], [ 0, %490 ]
  %495 = add nuw nsw i64 %494, 1
  %496 = getelementptr inbounds nuw i64, ptr %483, i64 %495
  %497 = load i64, ptr %496, align 8, !tbaa !51, !alias.scope !115, !noalias !118
  %498 = icmp slt i64 %493, %497
  br i1 %498, label %.preheader.i315, label %.loopexit.i312

.loopexit.i312:                                   ; preds = %.preheader.i315, %492
  %499 = phi <2 x double> [ zeroinitializer, %492 ], [ %519, %.preheader.i315 ]
  %500 = getelementptr inbounds nuw { double, double }, ptr %482, i64 %494
  store <2 x double> %499, ptr %500, align 8, !tbaa !120, !noalias !122
  %501 = icmp eq i64 %495, %480
  br i1 %501, label %buchar_linalg_spmv_c128.exit, label %492, !llvm.loop !123

.preheader.i315:                                  ; preds = %492, %.preheader.i315
  %502 = phi i64 [ %520, %.preheader.i315 ], [ %493, %492 ]
  %503 = phi <2 x double> [ %519, %.preheader.i315 ], [ zeroinitializer, %492 ]
  %504 = getelementptr inbounds { double, double }, ptr %487, i64 %502
  %505 = load <2 x double>, ptr %504, align 8, !tbaa !120, !noalias !122
  %506 = getelementptr inbounds i64, ptr %485, i64 %502
  %507 = load i64, ptr %506, align 8, !tbaa !51, !alias.scope !118, !noalias !115
  %508 = getelementptr inbounds i64, ptr %488, i64 %507
  %509 = load i64, ptr %508, align 8, !tbaa !51, !noalias !124
  %510 = sitofp i64 %509 to double
  %511 = insertelement <2 x double> poison, double %510, i64 0
  %512 = shufflevector <2 x double> %511, <2 x double> poison, <2 x i32> zeroinitializer
  %513 = fmul <2 x double> %505, %512
  %514 = fmul <2 x double> %505, zeroinitializer
  %515 = shufflevector <2 x double> %514, <2 x double> poison, <2 x i32> <i32 1, i32 0>
  %516 = fsub <2 x double> %513, %515
  %517 = fadd <2 x double> %515, %513
  %518 = shufflevector <2 x double> %516, <2 x double> %517, <2 x i32> <i32 0, i32 3>
  %519 = fadd <2 x double> %503, %518
  %520 = add nsw i64 %502, 1
  %521 = icmp eq i64 %520, %497
  br i1 %521, label %.loopexit.i312, label %.preheader.i315, !llvm.loop !127

buchar_linalg_spmv_c128.exit:                     ; preds = %.loopexit.i312, %linalg.extent.ok1
  store ptr %481, ptr @__bucle.src.15.complex_product, align 8
  %522 = load ptr, ptr @__bucle.src.14.integer_matrix, align 8
  %523 = load ptr, ptr @__bucle.src.14.complex_vector, align 8
  %524 = getelementptr inbounds nuw i8, ptr %522, i64 32
  %525 = load i64, ptr %524, align 4
  %526 = getelementptr inbounds nuw i8, ptr %523, i64 40
  %527 = load i64, ptr %526, align 8, !tbaa !113
  %.not248 = icmp eq i64 %527, %525
  br i1 %.not248, label %linalg.extent.ok3, label %linalg.extent.err2

linalg.extent.err2:                               ; preds = %buchar_linalg_spmv_c128.exit
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.532, ptr nonnull @.str.lit.209, i64 %525, i64 %527)
  unreachable

linalg.extent.ok3:                                ; preds = %buchar_linalg_spmv_c128.exit
  %528 = getelementptr inbounds nuw i8, ptr %522, i64 24
  %529 = load i64, ptr %528, align 4
  store i64 %529, ptr %17, align 8
  %530 = call noundef nonnull align 8 dereferenceable(48) ptr @buchar_dynarray_new_shaped(i64 1, i64 16, ptr nonnull %17)
  %531 = load ptr, ptr %530, align 8, !tbaa !112
  %532 = load ptr, ptr %522, align 8
  %533 = getelementptr inbounds nuw i8, ptr %522, i64 8
  %534 = load ptr, ptr %533, align 8
  %535 = getelementptr inbounds nuw i8, ptr %522, i64 16
  %536 = load ptr, ptr %535, align 8
  %537 = load ptr, ptr %523, align 8, !tbaa !112
  tail call void @llvm.experimental.noalias.scope.decl(metadata !128)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !131)
  %538 = icmp sgt i64 %529, 0
  br i1 %538, label %539, label %buchar_linalg_spmv_c128.exit323

539:                                              ; preds = %linalg.extent.ok3
  %540 = load i64, ptr %532, align 8, !tbaa !51, !alias.scope !128, !noalias !131
  br label %541

541:                                              ; preds = %.loopexit.i318, %539
  %542 = phi i64 [ %546, %.loopexit.i318 ], [ %540, %539 ]
  %543 = phi i64 [ %544, %.loopexit.i318 ], [ 0, %539 ]
  %544 = add nuw nsw i64 %543, 1
  %545 = getelementptr inbounds nuw i64, ptr %532, i64 %544
  %546 = load i64, ptr %545, align 8, !tbaa !51, !alias.scope !128, !noalias !131
  %547 = icmp slt i64 %542, %546
  br i1 %547, label %.preheader.i321, label %.loopexit.i318

.loopexit.i318:                                   ; preds = %.preheader.i321, %541
  %548 = phi <2 x double> [ zeroinitializer, %541 ], [ %573, %.preheader.i321 ]
  %549 = getelementptr inbounds nuw { double, double }, ptr %531, i64 %543
  store <2 x double> %548, ptr %549, align 8, !tbaa !120, !noalias !133
  %550 = icmp eq i64 %544, %529
  br i1 %550, label %buchar_linalg_spmv_c128.exit323, label %541, !llvm.loop !123

.preheader.i321:                                  ; preds = %541, %.preheader.i321
  %551 = phi i64 [ %574, %.preheader.i321 ], [ %542, %541 ]
  %552 = phi <2 x double> [ %573, %.preheader.i321 ], [ zeroinitializer, %541 ]
  %553 = getelementptr inbounds i64, ptr %536, i64 %551
  %554 = load i64, ptr %553, align 8, !tbaa !51, !noalias !134
  %555 = sitofp i64 %554 to double
  %556 = insertelement <2 x double> <double poison, double 0.000000e+00>, double %555, i64 0
  %557 = getelementptr inbounds i64, ptr %534, i64 %551
  %558 = load i64, ptr %557, align 8, !tbaa !51, !alias.scope !131, !noalias !128
  %559 = getelementptr inbounds { double, double }, ptr %537, i64 %558
  %560 = load double, ptr %559, align 8, !tbaa !120, !noalias !133
  %561 = getelementptr inbounds nuw i8, ptr %559, i64 8
  %562 = load double, ptr %561, align 8, !tbaa !120, !noalias !133
  %563 = insertelement <2 x double> poison, double %560, i64 0
  %564 = shufflevector <2 x double> %563, <2 x double> poison, <2 x i32> zeroinitializer
  %565 = fmul <2 x double> %556, %564
  %566 = insertelement <2 x double> poison, double %562, i64 0
  %567 = shufflevector <2 x double> %556, <2 x double> poison, <2 x i32> <i32 1, i32 0>
  %568 = shufflevector <2 x double> %566, <2 x double> poison, <2 x i32> zeroinitializer
  %569 = fmul <2 x double> %567, %568
  %570 = fsub <2 x double> %565, %569
  %571 = fadd <2 x double> %565, %569
  %572 = shufflevector <2 x double> %570, <2 x double> %571, <2 x i32> <i32 0, i32 3>
  %573 = fadd <2 x double> %552, %572
  %574 = add nsw i64 %551, 1
  %575 = icmp eq i64 %574, %546
  br i1 %575, label %.loopexit.i318, label %.preheader.i321, !llvm.loop !127

buchar_linalg_spmv_c128.exit323:                  ; preds = %.loopexit.i318, %linalg.extent.ok3
  store ptr %530, ptr @__bucle.src.13.mixed_product, align 8
  %576 = load ptr, ptr @__bucle.src.15.complex_product, align 8, !tbaa !112, !nonnull !75, !dereferenceable !137, !align !138, !noundef !75
  %577 = getelementptr inbounds nuw i8, ptr %576, i64 40
  %578 = load i64, ptr %577, align 8, !tbaa !113
  %579 = icmp sgt i64 %578, 0
  br i1 %579, label %buchar_dynarray_addr1.exit, label %580

580:                                              ; preds = %buchar_linalg_spmv_c128.exit323
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 0, i64 noundef %578)
  unreachable

buchar_dynarray_addr1.exit:                       ; preds = %buchar_linalg_spmv_c128.exit323
  %581 = load ptr, ptr %576, align 8, !tbaa !112
  %.unpack = load double, ptr %581, align 8
  %.elt249 = getelementptr inbounds nuw i8, ptr %581, i64 8
  %.unpack250 = load double, ptr %.elt249, align 8
  %582 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack) #31
  %583 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack250) #31
  %putchar.i = tail call i32 @putchar(i32 105)
  %putchar.i324 = tail call i32 @putchar(i32 10)
  %584 = load ptr, ptr @__bucle.src.15.complex_product, align 8, !tbaa !112, !nonnull !75, !dereferenceable !137, !align !138, !noundef !75
  %585 = getelementptr inbounds nuw i8, ptr %584, i64 40
  %586 = load i64, ptr %585, align 8, !tbaa !113
  %587 = icmp sgt i64 %586, 1
  br i1 %587, label %buchar_dynarray_addr1.exit325, label %588

588:                                              ; preds = %buchar_dynarray_addr1.exit
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 1, i64 noundef %586)
  unreachable

buchar_dynarray_addr1.exit325:                    ; preds = %buchar_dynarray_addr1.exit
  %589 = load ptr, ptr %584, align 8, !tbaa !112
  %590 = getelementptr inbounds nuw i8, ptr %584, i64 24
  %591 = load i64, ptr %590, align 8, !tbaa !113
  %592 = getelementptr inbounds i8, ptr %589, i64 %591
  %.unpack251 = load double, ptr %592, align 8
  %.elt252 = getelementptr inbounds nuw i8, ptr %592, i64 8
  %.unpack253 = load double, ptr %.elt252, align 8
  %593 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack251) #31
  %594 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack253) #31
  %putchar.i326 = tail call i32 @putchar(i32 105)
  %putchar.i327 = tail call i32 @putchar(i32 10)
  %595 = load ptr, ptr @__bucle.src.13.mixed_product, align 8, !tbaa !112, !nonnull !75, !dereferenceable !137, !align !138, !noundef !75
  %596 = getelementptr inbounds nuw i8, ptr %595, i64 40
  %597 = load i64, ptr %596, align 8, !tbaa !113
  %598 = icmp sgt i64 %597, 0
  br i1 %598, label %buchar_dynarray_addr1.exit328, label %599

599:                                              ; preds = %buchar_dynarray_addr1.exit325
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 0, i64 noundef %597)
  unreachable

buchar_dynarray_addr1.exit328:                    ; preds = %buchar_dynarray_addr1.exit325
  %600 = load ptr, ptr %595, align 8, !tbaa !112
  %.unpack254 = load double, ptr %600, align 8
  %.elt255 = getelementptr inbounds nuw i8, ptr %600, i64 8
  %.unpack256 = load double, ptr %.elt255, align 8
  %601 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack254) #31
  %602 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack256) #31
  %putchar.i329 = tail call i32 @putchar(i32 105)
  %putchar.i330 = tail call i32 @putchar(i32 10)
  %603 = load ptr, ptr @__bucle.src.13.mixed_product, align 8, !tbaa !112, !nonnull !75, !dereferenceable !137, !align !138, !noundef !75
  %604 = getelementptr inbounds nuw i8, ptr %603, i64 40
  %605 = load i64, ptr %604, align 8, !tbaa !113
  %606 = icmp sgt i64 %605, 1
  br i1 %606, label %buchar_dynarray_addr1.exit331, label %607

607:                                              ; preds = %buchar_dynarray_addr1.exit328
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 1, i64 noundef %605)
  unreachable

buchar_dynarray_addr1.exit331:                    ; preds = %buchar_dynarray_addr1.exit328
  %608 = load ptr, ptr %603, align 8, !tbaa !112
  %609 = getelementptr inbounds nuw i8, ptr %603, i64 24
  %610 = load i64, ptr %609, align 8, !tbaa !113
  %611 = getelementptr inbounds i8, ptr %608, i64 %610
  %.unpack257 = load double, ptr %611, align 8
  %.elt258 = getelementptr inbounds nuw i8, ptr %611, i64 8
  %.unpack259 = load double, ptr %.elt258, align 8
  %612 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack257) #31
  %613 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack259) #31
  %putchar.i332 = tail call i32 @putchar(i32 105)
  %putchar.i333 = tail call i32 @putchar(i32 10)
  %614 = load ptr, ptr @__bucle.src.14.complex_matrix, align 8
  %615 = load ptr, ptr @__bucle.src.14.integer_matrix, align 8
  %616 = getelementptr inbounds nuw i8, ptr %614, i64 24
  %617 = load i64, ptr %616, align 4
  %618 = getelementptr inbounds nuw i8, ptr %614, i64 32
  %619 = load i64, ptr %618, align 4
  %620 = getelementptr inbounds nuw i8, ptr %615, i64 24
  %621 = load i64, ptr %620, align 4
  %.not260 = icmp eq i64 %621, %617
  br i1 %.not260, label %linalg.extent.ok5, label %linalg.extent.err4

linalg.extent.err4:                               ; preds = %buchar_dynarray_addr1.exit331
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.314, ptr nonnull @.str.lit.387, i64 %617, i64 %621)
  unreachable

linalg.extent.ok5:                                ; preds = %buchar_dynarray_addr1.exit331
  %622 = getelementptr inbounds nuw i8, ptr %615, i64 32
  %623 = load i64, ptr %622, align 4
  %.not261 = icmp eq i64 %623, %619
  br i1 %.not261, label %linalg.extent.ok7, label %linalg.extent.err6

linalg.extent.err6:                               ; preds = %linalg.extent.ok5
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.314, ptr nonnull @.str.lit.338, i64 %619, i64 %623)
  unreachable

linalg.extent.ok7:                                ; preds = %linalg.extent.ok5
  %624 = load ptr, ptr %614, align 8
  %625 = getelementptr inbounds nuw i8, ptr %614, i64 8
  %626 = load ptr, ptr %625, align 8
  %627 = getelementptr inbounds nuw i8, ptr %614, i64 16
  %628 = load ptr, ptr %627, align 8
  %629 = load ptr, ptr %615, align 8
  %630 = getelementptr inbounds nuw i8, ptr %615, i64 8
  %631 = load ptr, ptr %630, align 8
  %632 = getelementptr inbounds nuw i8, ptr %615, i64 16
  %633 = load ptr, ptr %632, align 8
  call void @buchar_linalg_spadd_c128(ptr nonnull %18, ptr nonnull %19, ptr nonnull %20, ptr nonnull %21, ptr nonnull %22, ptr %624, ptr %626, ptr %628, i64 2, ptr %629, ptr %631, ptr %633, i64 0, double 1.000000e+00, i64 %617)
  %634 = load i32, ptr %18, align 8
  %.not262 = icmp eq i32 %634, 0
  br i1 %.not262, label %linalg.status.ok9, label %linalg.status.err8

linalg.status.err8:                               ; preds = %linalg.extent.ok7
  %635 = getelementptr inbounds nuw i8, ptr %18, i64 8
  %636 = load i64, ptr %635, align 8
  tail call void @buchar_linalg_status_error(ptr nonnull @.str.lit.314, i32 %634, i64 %636)
  unreachable

linalg.status.ok9:                                ; preds = %linalg.extent.ok7
  %637 = load ptr, ptr %19, align 8
  %638 = load ptr, ptr %20, align 8
  %639 = load ptr, ptr %21, align 8
  %640 = load i64, ptr %22, align 8
  %641 = tail call ptr @buchar_sparsematrix_adopt(ptr %637, ptr %638, ptr %639, i64 %617, i64 %619, i64 %640, i64 16)
  store ptr %641, ptr @__bucle.src.5.added, align 8
  %642 = load ptr, ptr @__bucle.src.14.complex_matrix, align 8
  %643 = load ptr, ptr @__bucle.src.14.integer_matrix, align 8
  %644 = getelementptr inbounds nuw i8, ptr %642, i64 24
  %645 = load i64, ptr %644, align 4
  %646 = getelementptr inbounds nuw i8, ptr %642, i64 32
  %647 = load i64, ptr %646, align 4
  %648 = getelementptr inbounds nuw i8, ptr %643, i64 24
  %649 = load i64, ptr %648, align 4
  %.not263 = icmp eq i64 %649, %645
  br i1 %.not263, label %linalg.extent.ok11, label %linalg.extent.err10

linalg.extent.err10:                              ; preds = %linalg.status.ok9
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.366, ptr nonnull @.str.lit.387, i64 %645, i64 %649)
  unreachable

linalg.extent.ok11:                               ; preds = %linalg.status.ok9
  %650 = getelementptr inbounds nuw i8, ptr %643, i64 32
  %651 = load i64, ptr %650, align 4
  %.not264 = icmp eq i64 %651, %647
  br i1 %.not264, label %linalg.extent.ok13, label %linalg.extent.err12

linalg.extent.err12:                              ; preds = %linalg.extent.ok11
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.366, ptr nonnull @.str.lit.338, i64 %647, i64 %651)
  unreachable

linalg.extent.ok13:                               ; preds = %linalg.extent.ok11
  %652 = load ptr, ptr %642, align 8
  %653 = getelementptr inbounds nuw i8, ptr %642, i64 8
  %654 = load ptr, ptr %653, align 8
  %655 = getelementptr inbounds nuw i8, ptr %642, i64 16
  %656 = load ptr, ptr %655, align 8
  %657 = load ptr, ptr %643, align 8
  %658 = getelementptr inbounds nuw i8, ptr %643, i64 8
  %659 = load ptr, ptr %658, align 8
  %660 = getelementptr inbounds nuw i8, ptr %643, i64 16
  %661 = load ptr, ptr %660, align 8
  call void @buchar_linalg_spadd_c128(ptr nonnull %23, ptr nonnull %24, ptr nonnull %25, ptr nonnull %26, ptr nonnull %27, ptr %652, ptr %654, ptr %656, i64 2, ptr %657, ptr %659, ptr %661, i64 0, double -1.000000e+00, i64 %645)
  %662 = load i32, ptr %23, align 8
  %.not265 = icmp eq i32 %662, 0
  br i1 %.not265, label %linalg.status.ok15, label %linalg.status.err14

linalg.status.err14:                              ; preds = %linalg.extent.ok13
  %663 = getelementptr inbounds nuw i8, ptr %23, i64 8
  %664 = load i64, ptr %663, align 8
  tail call void @buchar_linalg_status_error(ptr nonnull @.str.lit.366, i32 %662, i64 %664)
  unreachable

linalg.status.ok15:                               ; preds = %linalg.extent.ok13
  %665 = load ptr, ptr %24, align 8
  %666 = load ptr, ptr %25, align 8
  %667 = load ptr, ptr %26, align 8
  %668 = load i64, ptr %27, align 8
  %669 = tail call ptr @buchar_sparsematrix_adopt(ptr %665, ptr %666, ptr %667, i64 %645, i64 %647, i64 %668, i64 16)
  store ptr %669, ptr @__bucle.src.10.subtracted, align 8
  %670 = load ptr, ptr @__bucle.src.14.complex_matrix, align 8
  %671 = load ptr, ptr @__bucle.src.14.integer_matrix, align 8
  %672 = getelementptr inbounds nuw i8, ptr %670, i64 24
  %673 = load i64, ptr %672, align 4
  %674 = getelementptr inbounds nuw i8, ptr %671, i64 32
  %675 = load i64, ptr %674, align 4
  %676 = getelementptr inbounds nuw i8, ptr %670, i64 32
  %677 = load i64, ptr %676, align 4
  %678 = getelementptr inbounds nuw i8, ptr %671, i64 24
  %679 = load i64, ptr %678, align 4
  %.not266 = icmp eq i64 %679, %677
  br i1 %.not266, label %linalg.extent.ok17, label %linalg.extent.err16

linalg.extent.err16:                              ; preds = %linalg.status.ok15
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.532, ptr nonnull @.str.lit.387, i64 %677, i64 %679)
  unreachable

linalg.extent.ok17:                               ; preds = %linalg.status.ok15
  %680 = load ptr, ptr %670, align 8
  %681 = getelementptr inbounds nuw i8, ptr %670, i64 8
  %682 = load ptr, ptr %681, align 8
  %683 = getelementptr inbounds nuw i8, ptr %670, i64 16
  %684 = load ptr, ptr %683, align 8
  %685 = load ptr, ptr %671, align 8
  %686 = getelementptr inbounds nuw i8, ptr %671, i64 8
  %687 = load ptr, ptr %686, align 8
  %688 = getelementptr inbounds nuw i8, ptr %671, i64 16
  %689 = load ptr, ptr %688, align 8
  call void @buchar_linalg_spmm_c128(ptr nonnull %28, ptr nonnull %29, ptr nonnull %30, ptr nonnull %31, ptr nonnull %32, ptr %680, ptr %682, ptr %684, i64 2, ptr %685, ptr %687, ptr %689, i64 0, i64 %673, i64 %675)
  %690 = load i32, ptr %28, align 8
  %.not267 = icmp eq i32 %690, 0
  br i1 %.not267, label %linalg.status.ok19, label %linalg.status.err18

linalg.status.err18:                              ; preds = %linalg.extent.ok17
  %691 = getelementptr inbounds nuw i8, ptr %28, i64 8
  %692 = load i64, ptr %691, align 8
  tail call void @buchar_linalg_status_error(ptr nonnull @.str.lit.532, i32 %690, i64 %692)
  unreachable

linalg.status.ok19:                               ; preds = %linalg.extent.ok17
  %693 = load ptr, ptr %29, align 8
  %694 = load ptr, ptr %30, align 8
  %695 = load ptr, ptr %31, align 8
  %696 = load i64, ptr %32, align 8
  %697 = tail call ptr @buchar_sparsematrix_adopt(ptr %693, ptr %694, ptr %695, i64 %673, i64 %675, i64 %696, i64 16)
  store ptr %697, ptr @__bucle.src.10.multiplied, align 8
  %698 = load ptr, ptr @__bucle.src.5.added, align 8
  %699 = getelementptr inbounds nuw i8, ptr %698, i64 48
  %700 = load i64, ptr %699, align 8, !tbaa !139
  %701 = getelementptr inbounds nuw i8, ptr %698, i64 24
  %702 = load i64, ptr %701, align 8, !tbaa !140
  %703 = icmp slt i64 %702, 1
  br i1 %703, label %708, label %704

704:                                              ; preds = %linalg.status.ok19
  %705 = getelementptr inbounds nuw i8, ptr %698, i64 32
  %706 = load i64, ptr %705, align 8, !tbaa !141
  %707 = icmp sgt i64 %706, 0
  br i1 %707, label %709, label %708

708:                                              ; preds = %704, %linalg.status.ok19
  tail call void @buchar_sparse_index_error(i64 noundef 0, i64 noundef 0) #31
  unreachable

709:                                              ; preds = %704
  %710 = load ptr, ptr %698, align 8, !tbaa !54
  %711 = load i64, ptr %710, align 8, !tbaa !51
  %712 = getelementptr i8, ptr %710, i64 8
  %713 = load i64, ptr %712, align 8, !tbaa !51
  %714 = getelementptr inbounds nuw i8, ptr %698, i64 8
  br label %715

715:                                              ; preds = %719, %709
  %716 = phi i64 [ %713, %709 ], [ %729, %719 ]
  %717 = phi i64 [ %711, %709 ], [ %730, %719 ]
  %718 = icmp slt i64 %717, %716
  br i1 %718, label %719, label %.loopexit.i335

719:                                              ; preds = %715
  %720 = sub i64 %716, %717
  %721 = sdiv i64 %720, 2
  %722 = add i64 %721, %717
  %723 = load ptr, ptr %714, align 8, !tbaa !72
  %724 = getelementptr inbounds i64, ptr %723, i64 %722
  %725 = load i64, ptr %724, align 8, !tbaa !51
  %726 = icmp eq i64 %725, 0
  %727 = icmp slt i64 %725, 0
  %728 = add i64 %722, 1
  %729 = select i1 %727, i64 %716, i64 %722
  %730 = select i1 %727, i64 %728, i64 %717
  br i1 %726, label %731, label %715, !llvm.loop !142

731:                                              ; preds = %719
  %732 = icmp sgt i64 %722, -1
  br i1 %732, label %733, label %.loopexit.i335

733:                                              ; preds = %731
  %734 = getelementptr inbounds nuw i8, ptr %698, i64 16
  %735 = load ptr, ptr %734, align 8, !tbaa !73
  %736 = mul i64 %722, %700
  %737 = getelementptr inbounds i8, ptr %735, i64 %736
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %33, ptr align 1 %737, i64 %700, i1 false)
  br label %buchar_sparsematrix_get.exit

.loopexit.i335:                                   ; preds = %715, %731
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %33, i8 0, i64 %700, i1 false)
  br label %buchar_sparsematrix_get.exit

buchar_sparsematrix_get.exit:                     ; preds = %733, %.loopexit.i335
  %.0..0..0..fca.0.load86 = load double, ptr %33, align 8
  %.8..8..8..fca.1.gep88.sroa_idx = getelementptr inbounds nuw i8, ptr %33, i64 8
  %.8..8..8..fca.1.load89 = load double, ptr %.8..8..8..fca.1.gep88.sroa_idx, align 8
  %738 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.0..0..0..fca.0.load86) #31
  %739 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.8..8..8..fca.1.load89) #31
  %putchar.i336 = tail call i32 @putchar(i32 105)
  %putchar.i337 = tail call i32 @putchar(i32 10)
  %740 = load ptr, ptr @__bucle.src.5.added, align 8
  %741 = getelementptr inbounds nuw i8, ptr %740, i64 48
  %742 = load i64, ptr %741, align 8, !tbaa !139
  %743 = getelementptr inbounds nuw i8, ptr %740, i64 24
  %744 = load i64, ptr %743, align 8, !tbaa !140
  %745 = icmp slt i64 %744, 2
  br i1 %745, label %750, label %746

746:                                              ; preds = %buchar_sparsematrix_get.exit
  %747 = getelementptr inbounds nuw i8, ptr %740, i64 32
  %748 = load i64, ptr %747, align 8, !tbaa !141
  %749 = icmp sgt i64 %748, 0
  br i1 %749, label %751, label %750

750:                                              ; preds = %746, %buchar_sparsematrix_get.exit
  tail call void @buchar_sparse_index_error(i64 noundef 1, i64 noundef 0) #31
  unreachable

751:                                              ; preds = %746
  %752 = load ptr, ptr %740, align 8, !tbaa !54
  %753 = getelementptr inbounds nuw i8, ptr %752, i64 8
  %754 = load i64, ptr %753, align 8, !tbaa !51
  %755 = getelementptr i8, ptr %752, i64 16
  %756 = load i64, ptr %755, align 8, !tbaa !51
  %757 = getelementptr inbounds nuw i8, ptr %740, i64 8
  br label %758

758:                                              ; preds = %762, %751
  %759 = phi i64 [ %756, %751 ], [ %772, %762 ]
  %760 = phi i64 [ %754, %751 ], [ %773, %762 ]
  %761 = icmp slt i64 %760, %759
  br i1 %761, label %762, label %.loopexit.i339

762:                                              ; preds = %758
  %763 = sub i64 %759, %760
  %764 = sdiv i64 %763, 2
  %765 = add i64 %764, %760
  %766 = load ptr, ptr %757, align 8, !tbaa !72
  %767 = getelementptr inbounds i64, ptr %766, i64 %765
  %768 = load i64, ptr %767, align 8, !tbaa !51
  %769 = icmp eq i64 %768, 0
  %770 = icmp slt i64 %768, 0
  %771 = add i64 %765, 1
  %772 = select i1 %770, i64 %759, i64 %765
  %773 = select i1 %770, i64 %771, i64 %760
  br i1 %769, label %774, label %758, !llvm.loop !142

774:                                              ; preds = %762
  %775 = icmp sgt i64 %765, -1
  br i1 %775, label %776, label %.loopexit.i339

776:                                              ; preds = %774
  %777 = getelementptr inbounds nuw i8, ptr %740, i64 16
  %778 = load ptr, ptr %777, align 8, !tbaa !73
  %779 = mul i64 %765, %742
  %780 = getelementptr inbounds i8, ptr %778, i64 %779
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %34, ptr align 1 %780, i64 %742, i1 false)
  br label %buchar_sparsematrix_get.exit340

.loopexit.i339:                                   ; preds = %758, %774
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %34, i8 0, i64 %742, i1 false)
  br label %buchar_sparsematrix_get.exit340

buchar_sparsematrix_get.exit340:                  ; preds = %776, %.loopexit.i339
  %.0..0..0..fca.0.load80 = load double, ptr %34, align 8
  %.8..8..8..fca.1.gep82.sroa_idx = getelementptr inbounds nuw i8, ptr %34, i64 8
  %.8..8..8..fca.1.load83 = load double, ptr %.8..8..8..fca.1.gep82.sroa_idx, align 8
  %781 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.0..0..0..fca.0.load80) #31
  %782 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.8..8..8..fca.1.load83) #31
  %putchar.i341 = tail call i32 @putchar(i32 105)
  %putchar.i342 = tail call i32 @putchar(i32 10)
  %783 = load ptr, ptr @__bucle.src.10.subtracted, align 8
  %784 = getelementptr inbounds nuw i8, ptr %783, i64 48
  %785 = load i64, ptr %784, align 8, !tbaa !139
  %786 = getelementptr inbounds nuw i8, ptr %783, i64 24
  %787 = load i64, ptr %786, align 8, !tbaa !140
  %788 = icmp slt i64 %787, 1
  br i1 %788, label %793, label %789

789:                                              ; preds = %buchar_sparsematrix_get.exit340
  %790 = getelementptr inbounds nuw i8, ptr %783, i64 32
  %791 = load i64, ptr %790, align 8, !tbaa !141
  %792 = icmp sgt i64 %791, 1
  br i1 %792, label %794, label %793

793:                                              ; preds = %789, %buchar_sparsematrix_get.exit340
  tail call void @buchar_sparse_index_error(i64 noundef 0, i64 noundef 1) #31
  unreachable

794:                                              ; preds = %789
  %795 = load ptr, ptr %783, align 8, !tbaa !54
  %796 = load i64, ptr %795, align 8, !tbaa !51
  %797 = getelementptr i8, ptr %795, i64 8
  %798 = load i64, ptr %797, align 8, !tbaa !51
  %799 = getelementptr inbounds nuw i8, ptr %783, i64 8
  br label %800

800:                                              ; preds = %804, %794
  %801 = phi i64 [ %798, %794 ], [ %814, %804 ]
  %802 = phi i64 [ %796, %794 ], [ %815, %804 ]
  %803 = icmp slt i64 %802, %801
  br i1 %803, label %804, label %.loopexit.i344

804:                                              ; preds = %800
  %805 = sub i64 %801, %802
  %806 = sdiv i64 %805, 2
  %807 = add i64 %806, %802
  %808 = load ptr, ptr %799, align 8, !tbaa !72
  %809 = getelementptr inbounds i64, ptr %808, i64 %807
  %810 = load i64, ptr %809, align 8, !tbaa !51
  %811 = icmp eq i64 %810, 1
  %812 = icmp slt i64 %810, 1
  %813 = add i64 %807, 1
  %814 = select i1 %812, i64 %801, i64 %807
  %815 = select i1 %812, i64 %813, i64 %802
  br i1 %811, label %816, label %800, !llvm.loop !142

816:                                              ; preds = %804
  %817 = icmp sgt i64 %807, -1
  br i1 %817, label %818, label %.loopexit.i344

818:                                              ; preds = %816
  %819 = getelementptr inbounds nuw i8, ptr %783, i64 16
  %820 = load ptr, ptr %819, align 8, !tbaa !73
  %821 = mul i64 %807, %785
  %822 = getelementptr inbounds i8, ptr %820, i64 %821
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %35, ptr align 1 %822, i64 %785, i1 false)
  br label %buchar_sparsematrix_get.exit345

.loopexit.i344:                                   ; preds = %800, %816
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %35, i8 0, i64 %785, i1 false)
  br label %buchar_sparsematrix_get.exit345

buchar_sparsematrix_get.exit345:                  ; preds = %818, %.loopexit.i344
  %.0..0..0..fca.0.load74 = load double, ptr %35, align 8
  %.8..8..8..fca.1.gep76.sroa_idx = getelementptr inbounds nuw i8, ptr %35, i64 8
  %.8..8..8..fca.1.load77 = load double, ptr %.8..8..8..fca.1.gep76.sroa_idx, align 8
  %823 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.0..0..0..fca.0.load74) #31
  %824 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.8..8..8..fca.1.load77) #31
  %putchar.i346 = tail call i32 @putchar(i32 105)
  %putchar.i347 = tail call i32 @putchar(i32 10)
  %825 = load ptr, ptr @__bucle.src.10.subtracted, align 8
  %826 = getelementptr inbounds nuw i8, ptr %825, i64 48
  %827 = load i64, ptr %826, align 8, !tbaa !139
  %828 = getelementptr inbounds nuw i8, ptr %825, i64 24
  %829 = load i64, ptr %828, align 8, !tbaa !140
  %830 = icmp slt i64 %829, 2
  br i1 %830, label %835, label %831

831:                                              ; preds = %buchar_sparsematrix_get.exit345
  %832 = getelementptr inbounds nuw i8, ptr %825, i64 32
  %833 = load i64, ptr %832, align 8, !tbaa !141
  %834 = icmp sgt i64 %833, 0
  br i1 %834, label %836, label %835

835:                                              ; preds = %831, %buchar_sparsematrix_get.exit345
  tail call void @buchar_sparse_index_error(i64 noundef 1, i64 noundef 0) #31
  unreachable

836:                                              ; preds = %831
  %837 = load ptr, ptr %825, align 8, !tbaa !54
  %838 = getelementptr inbounds nuw i8, ptr %837, i64 8
  %839 = load i64, ptr %838, align 8, !tbaa !51
  %840 = getelementptr i8, ptr %837, i64 16
  %841 = load i64, ptr %840, align 8, !tbaa !51
  %842 = getelementptr inbounds nuw i8, ptr %825, i64 8
  br label %843

843:                                              ; preds = %847, %836
  %844 = phi i64 [ %841, %836 ], [ %857, %847 ]
  %845 = phi i64 [ %839, %836 ], [ %858, %847 ]
  %846 = icmp slt i64 %845, %844
  br i1 %846, label %847, label %.loopexit.i349

847:                                              ; preds = %843
  %848 = sub i64 %844, %845
  %849 = sdiv i64 %848, 2
  %850 = add i64 %849, %845
  %851 = load ptr, ptr %842, align 8, !tbaa !72
  %852 = getelementptr inbounds i64, ptr %851, i64 %850
  %853 = load i64, ptr %852, align 8, !tbaa !51
  %854 = icmp eq i64 %853, 0
  %855 = icmp slt i64 %853, 0
  %856 = add i64 %850, 1
  %857 = select i1 %855, i64 %844, i64 %850
  %858 = select i1 %855, i64 %856, i64 %845
  br i1 %854, label %859, label %843, !llvm.loop !142

859:                                              ; preds = %847
  %860 = icmp sgt i64 %850, -1
  br i1 %860, label %861, label %.loopexit.i349

861:                                              ; preds = %859
  %862 = getelementptr inbounds nuw i8, ptr %825, i64 16
  %863 = load ptr, ptr %862, align 8, !tbaa !73
  %864 = mul i64 %850, %827
  %865 = getelementptr inbounds i8, ptr %863, i64 %864
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %36, ptr align 1 %865, i64 %827, i1 false)
  br label %buchar_sparsematrix_get.exit350

.loopexit.i349:                                   ; preds = %843, %859
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %36, i8 0, i64 %827, i1 false)
  br label %buchar_sparsematrix_get.exit350

buchar_sparsematrix_get.exit350:                  ; preds = %861, %.loopexit.i349
  %.0..0..0..fca.0.load68 = load double, ptr %36, align 8
  %.8..8..8..fca.1.gep70.sroa_idx = getelementptr inbounds nuw i8, ptr %36, i64 8
  %.8..8..8..fca.1.load71 = load double, ptr %.8..8..8..fca.1.gep70.sroa_idx, align 8
  %866 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.0..0..0..fca.0.load68) #31
  %867 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.8..8..8..fca.1.load71) #31
  %putchar.i351 = tail call i32 @putchar(i32 105)
  %putchar.i352 = tail call i32 @putchar(i32 10)
  %868 = load ptr, ptr @__bucle.src.10.multiplied, align 8
  %869 = getelementptr inbounds nuw i8, ptr %868, i64 48
  %870 = load i64, ptr %869, align 8, !tbaa !139
  %871 = getelementptr inbounds nuw i8, ptr %868, i64 24
  %872 = load i64, ptr %871, align 8, !tbaa !140
  %873 = icmp slt i64 %872, 1
  br i1 %873, label %878, label %874

874:                                              ; preds = %buchar_sparsematrix_get.exit350
  %875 = getelementptr inbounds nuw i8, ptr %868, i64 32
  %876 = load i64, ptr %875, align 8, !tbaa !141
  %877 = icmp sgt i64 %876, 0
  br i1 %877, label %879, label %878

878:                                              ; preds = %874, %buchar_sparsematrix_get.exit350
  tail call void @buchar_sparse_index_error(i64 noundef 0, i64 noundef 0) #31
  unreachable

879:                                              ; preds = %874
  %880 = load ptr, ptr %868, align 8, !tbaa !54
  %881 = load i64, ptr %880, align 8, !tbaa !51
  %882 = getelementptr i8, ptr %880, i64 8
  %883 = load i64, ptr %882, align 8, !tbaa !51
  %884 = getelementptr inbounds nuw i8, ptr %868, i64 8
  br label %885

885:                                              ; preds = %889, %879
  %886 = phi i64 [ %883, %879 ], [ %899, %889 ]
  %887 = phi i64 [ %881, %879 ], [ %900, %889 ]
  %888 = icmp slt i64 %887, %886
  br i1 %888, label %889, label %.loopexit.i354

889:                                              ; preds = %885
  %890 = sub i64 %886, %887
  %891 = sdiv i64 %890, 2
  %892 = add i64 %891, %887
  %893 = load ptr, ptr %884, align 8, !tbaa !72
  %894 = getelementptr inbounds i64, ptr %893, i64 %892
  %895 = load i64, ptr %894, align 8, !tbaa !51
  %896 = icmp eq i64 %895, 0
  %897 = icmp slt i64 %895, 0
  %898 = add i64 %892, 1
  %899 = select i1 %897, i64 %886, i64 %892
  %900 = select i1 %897, i64 %898, i64 %887
  br i1 %896, label %901, label %885, !llvm.loop !142

901:                                              ; preds = %889
  %902 = icmp sgt i64 %892, -1
  br i1 %902, label %903, label %.loopexit.i354

903:                                              ; preds = %901
  %904 = getelementptr inbounds nuw i8, ptr %868, i64 16
  %905 = load ptr, ptr %904, align 8, !tbaa !73
  %906 = mul i64 %892, %870
  %907 = getelementptr inbounds i8, ptr %905, i64 %906
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %37, ptr align 1 %907, i64 %870, i1 false)
  br label %buchar_sparsematrix_get.exit355

.loopexit.i354:                                   ; preds = %885, %901
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %37, i8 0, i64 %870, i1 false)
  br label %buchar_sparsematrix_get.exit355

buchar_sparsematrix_get.exit355:                  ; preds = %903, %.loopexit.i354
  %.0..0..0..fca.0.load62 = load double, ptr %37, align 8
  %.8..8..8..fca.1.gep64.sroa_idx = getelementptr inbounds nuw i8, ptr %37, i64 8
  %.8..8..8..fca.1.load65 = load double, ptr %.8..8..8..fca.1.gep64.sroa_idx, align 8
  %908 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.0..0..0..fca.0.load62) #31
  %909 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.8..8..8..fca.1.load65) #31
  %putchar.i356 = tail call i32 @putchar(i32 105)
  %putchar.i357 = tail call i32 @putchar(i32 10)
  %910 = load ptr, ptr @__bucle.src.10.multiplied, align 8
  %911 = getelementptr inbounds nuw i8, ptr %910, i64 48
  %912 = load i64, ptr %911, align 8, !tbaa !139
  %913 = getelementptr inbounds nuw i8, ptr %910, i64 24
  %914 = load i64, ptr %913, align 8, !tbaa !140
  %915 = icmp slt i64 %914, 1
  br i1 %915, label %920, label %916

916:                                              ; preds = %buchar_sparsematrix_get.exit355
  %917 = getelementptr inbounds nuw i8, ptr %910, i64 32
  %918 = load i64, ptr %917, align 8, !tbaa !141
  %919 = icmp sgt i64 %918, 1
  br i1 %919, label %921, label %920

920:                                              ; preds = %916, %buchar_sparsematrix_get.exit355
  tail call void @buchar_sparse_index_error(i64 noundef 0, i64 noundef 1) #31
  unreachable

921:                                              ; preds = %916
  %922 = load ptr, ptr %910, align 8, !tbaa !54
  %923 = load i64, ptr %922, align 8, !tbaa !51
  %924 = getelementptr i8, ptr %922, i64 8
  %925 = load i64, ptr %924, align 8, !tbaa !51
  %926 = getelementptr inbounds nuw i8, ptr %910, i64 8
  br label %927

927:                                              ; preds = %931, %921
  %928 = phi i64 [ %925, %921 ], [ %941, %931 ]
  %929 = phi i64 [ %923, %921 ], [ %942, %931 ]
  %930 = icmp slt i64 %929, %928
  br i1 %930, label %931, label %.loopexit.i359

931:                                              ; preds = %927
  %932 = sub i64 %928, %929
  %933 = sdiv i64 %932, 2
  %934 = add i64 %933, %929
  %935 = load ptr, ptr %926, align 8, !tbaa !72
  %936 = getelementptr inbounds i64, ptr %935, i64 %934
  %937 = load i64, ptr %936, align 8, !tbaa !51
  %938 = icmp eq i64 %937, 1
  %939 = icmp slt i64 %937, 1
  %940 = add i64 %934, 1
  %941 = select i1 %939, i64 %928, i64 %934
  %942 = select i1 %939, i64 %940, i64 %929
  br i1 %938, label %943, label %927, !llvm.loop !142

943:                                              ; preds = %931
  %944 = icmp sgt i64 %934, -1
  br i1 %944, label %945, label %.loopexit.i359

945:                                              ; preds = %943
  %946 = getelementptr inbounds nuw i8, ptr %910, i64 16
  %947 = load ptr, ptr %946, align 8, !tbaa !73
  %948 = mul i64 %934, %912
  %949 = getelementptr inbounds i8, ptr %947, i64 %948
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %38, ptr align 1 %949, i64 %912, i1 false)
  br label %buchar_sparsematrix_get.exit360

.loopexit.i359:                                   ; preds = %927, %943
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %38, i8 0, i64 %912, i1 false)
  br label %buchar_sparsematrix_get.exit360

buchar_sparsematrix_get.exit360:                  ; preds = %945, %.loopexit.i359
  %.0..0..0..fca.0.load56 = load double, ptr %38, align 8
  %.8..8..8..fca.1.gep58.sroa_idx = getelementptr inbounds nuw i8, ptr %38, i64 8
  %.8..8..8..fca.1.load59 = load double, ptr %.8..8..8..fca.1.gep58.sroa_idx, align 8
  %950 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.0..0..0..fca.0.load56) #31
  %951 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.8..8..8..fca.1.load59) #31
  %putchar.i361 = tail call i32 @putchar(i32 105)
  %putchar.i362 = tail call i32 @putchar(i32 10)
  %952 = load ptr, ptr @__bucle.src.10.multiplied, align 8
  %953 = getelementptr inbounds nuw i8, ptr %952, i64 48
  %954 = load i64, ptr %953, align 8, !tbaa !139
  %955 = getelementptr inbounds nuw i8, ptr %952, i64 24
  %956 = load i64, ptr %955, align 8, !tbaa !140
  %957 = icmp slt i64 %956, 2
  br i1 %957, label %962, label %958

958:                                              ; preds = %buchar_sparsematrix_get.exit360
  %959 = getelementptr inbounds nuw i8, ptr %952, i64 32
  %960 = load i64, ptr %959, align 8, !tbaa !141
  %961 = icmp sgt i64 %960, 0
  br i1 %961, label %963, label %962

962:                                              ; preds = %958, %buchar_sparsematrix_get.exit360
  tail call void @buchar_sparse_index_error(i64 noundef 1, i64 noundef 0) #31
  unreachable

963:                                              ; preds = %958
  %964 = load ptr, ptr %952, align 8, !tbaa !54
  %965 = getelementptr inbounds nuw i8, ptr %964, i64 8
  %966 = load i64, ptr %965, align 8, !tbaa !51
  %967 = getelementptr i8, ptr %964, i64 16
  %968 = load i64, ptr %967, align 8, !tbaa !51
  %969 = getelementptr inbounds nuw i8, ptr %952, i64 8
  br label %970

970:                                              ; preds = %974, %963
  %971 = phi i64 [ %968, %963 ], [ %984, %974 ]
  %972 = phi i64 [ %966, %963 ], [ %985, %974 ]
  %973 = icmp slt i64 %972, %971
  br i1 %973, label %974, label %.loopexit.i364

974:                                              ; preds = %970
  %975 = sub i64 %971, %972
  %976 = sdiv i64 %975, 2
  %977 = add i64 %976, %972
  %978 = load ptr, ptr %969, align 8, !tbaa !72
  %979 = getelementptr inbounds i64, ptr %978, i64 %977
  %980 = load i64, ptr %979, align 8, !tbaa !51
  %981 = icmp eq i64 %980, 0
  %982 = icmp slt i64 %980, 0
  %983 = add i64 %977, 1
  %984 = select i1 %982, i64 %971, i64 %977
  %985 = select i1 %982, i64 %983, i64 %972
  br i1 %981, label %986, label %970, !llvm.loop !142

986:                                              ; preds = %974
  %987 = icmp sgt i64 %977, -1
  br i1 %987, label %988, label %.loopexit.i364

988:                                              ; preds = %986
  %989 = getelementptr inbounds nuw i8, ptr %952, i64 16
  %990 = load ptr, ptr %989, align 8, !tbaa !73
  %991 = mul i64 %977, %954
  %992 = getelementptr inbounds i8, ptr %990, i64 %991
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %39, ptr align 1 %992, i64 %954, i1 false)
  br label %buchar_sparsematrix_get.exit365

.loopexit.i364:                                   ; preds = %970, %986
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %39, i8 0, i64 %954, i1 false)
  br label %buchar_sparsematrix_get.exit365

buchar_sparsematrix_get.exit365:                  ; preds = %988, %.loopexit.i364
  %.0..0..0..fca.0.load50 = load double, ptr %39, align 8
  %.8..8..8..fca.1.gep52.sroa_idx = getelementptr inbounds nuw i8, ptr %39, i64 8
  %.8..8..8..fca.1.load53 = load double, ptr %.8..8..8..fca.1.gep52.sroa_idx, align 8
  %993 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.0..0..0..fca.0.load50) #31
  %994 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.8..8..8..fca.1.load53) #31
  %putchar.i366 = tail call i32 @putchar(i32 105)
  %putchar.i367 = tail call i32 @putchar(i32 10)
  %995 = load ptr, ptr @__bucle.src.14.integer_matrix, align 8
  %996 = getelementptr inbounds nuw i8, ptr %995, i64 24
  %997 = load i64, ptr %996, align 4
  %998 = getelementptr inbounds nuw i8, ptr %995, i64 32
  %999 = load i64, ptr %998, align 4
  store <2 x double> <double 0.000000e+00, double 1.000000e+00>, ptr %0, align 16
  %1000 = load ptr, ptr %995, align 8
  %1001 = getelementptr inbounds nuw i8, ptr %995, i64 8
  %1002 = load ptr, ptr %1001, align 8
  %1003 = getelementptr inbounds nuw i8, ptr %995, i64 16
  %1004 = load ptr, ptr %1003, align 8
  call void @buchar_linalg_spscale_c128(ptr nonnull %40, ptr nonnull %41, ptr nonnull %42, ptr nonnull %43, ptr nonnull %44, ptr %1000, ptr %1002, ptr %1004, i64 0, ptr nonnull %0, i64 2, i64 %997)
  %1005 = load i32, ptr %40, align 8
  %.not268 = icmp eq i32 %1005, 0
  br i1 %.not268, label %linalg.status.ok21, label %linalg.status.err20

linalg.status.err20:                              ; preds = %buchar_sparsematrix_get.exit365
  %1006 = getelementptr inbounds nuw i8, ptr %40, i64 8
  %1007 = load i64, ptr %1006, align 8
  tail call void @buchar_linalg_status_error(ptr nonnull @.str.lit.532, i32 %1005, i64 %1007)
  unreachable

linalg.status.ok21:                               ; preds = %buchar_sparsematrix_get.exit365
  %1008 = load ptr, ptr %41, align 8
  %1009 = load ptr, ptr %42, align 8
  %1010 = load ptr, ptr %43, align 8
  %1011 = load i64, ptr %44, align 8
  %1012 = tail call ptr @buchar_sparsematrix_adopt(ptr %1008, ptr %1009, ptr %1010, i64 %997, i64 %999, i64 %1011, i64 16)
  store ptr %1012, ptr @__bucle.src.6.scaled, align 8
  %1013 = load ptr, ptr @__bucle.src.14.complex_matrix, align 8
  %1014 = getelementptr inbounds nuw i8, ptr %1013, i64 24
  %1015 = load i64, ptr %1014, align 4
  %1016 = getelementptr inbounds nuw i8, ptr %1013, i64 32
  %1017 = load i64, ptr %1016, align 4
  store <2 x double> splat (double 1.000000e+00), ptr %1, align 16
  %1018 = load ptr, ptr %1013, align 8
  %1019 = getelementptr inbounds nuw i8, ptr %1013, i64 8
  %1020 = load ptr, ptr %1019, align 8
  %1021 = getelementptr inbounds nuw i8, ptr %1013, i64 16
  %1022 = load ptr, ptr %1021, align 8
  call void @buchar_linalg_spdivide_c128(ptr nonnull %45, ptr nonnull %46, ptr nonnull %47, ptr nonnull %48, ptr nonnull %49, ptr %1018, ptr %1020, ptr %1022, i64 2, ptr nonnull %1, i64 2, i64 %1015)
  %1023 = load i32, ptr %45, align 8
  %.not269 = icmp eq i32 %1023, 0
  br i1 %.not269, label %linalg.status.ok23, label %linalg.status.err22

linalg.status.err22:                              ; preds = %linalg.status.ok21
  %1024 = getelementptr inbounds nuw i8, ptr %45, i64 8
  %1025 = load i64, ptr %1024, align 8
  tail call void @buchar_linalg_status_error(ptr nonnull @.str.lit.573, i32 %1023, i64 %1025)
  unreachable

linalg.status.ok23:                               ; preds = %linalg.status.ok21
  %1026 = load ptr, ptr %46, align 8
  %1027 = load ptr, ptr %47, align 8
  %1028 = load ptr, ptr %48, align 8
  %1029 = load i64, ptr %49, align 8
  %1030 = tail call ptr @buchar_sparsematrix_adopt(ptr %1026, ptr %1027, ptr %1028, i64 %1015, i64 %1017, i64 %1029, i64 16)
  store ptr %1030, ptr @__bucle.src.7.divided, align 8
  %1031 = load ptr, ptr @__bucle.src.6.scaled, align 8
  %1032 = getelementptr inbounds nuw i8, ptr %1031, i64 48
  %1033 = load i64, ptr %1032, align 8, !tbaa !139
  %1034 = getelementptr inbounds nuw i8, ptr %1031, i64 24
  %1035 = load i64, ptr %1034, align 8, !tbaa !140
  %1036 = icmp slt i64 %1035, 1
  br i1 %1036, label %1041, label %1037

1037:                                             ; preds = %linalg.status.ok23
  %1038 = getelementptr inbounds nuw i8, ptr %1031, i64 32
  %1039 = load i64, ptr %1038, align 8, !tbaa !141
  %1040 = icmp sgt i64 %1039, 0
  br i1 %1040, label %1042, label %1041

1041:                                             ; preds = %1037, %linalg.status.ok23
  tail call void @buchar_sparse_index_error(i64 noundef 0, i64 noundef 0) #31
  unreachable

1042:                                             ; preds = %1037
  %1043 = load ptr, ptr %1031, align 8, !tbaa !54
  %1044 = load i64, ptr %1043, align 8, !tbaa !51
  %1045 = getelementptr i8, ptr %1043, i64 8
  %1046 = load i64, ptr %1045, align 8, !tbaa !51
  %1047 = getelementptr inbounds nuw i8, ptr %1031, i64 8
  br label %1048

1048:                                             ; preds = %1052, %1042
  %1049 = phi i64 [ %1046, %1042 ], [ %1062, %1052 ]
  %1050 = phi i64 [ %1044, %1042 ], [ %1063, %1052 ]
  %1051 = icmp slt i64 %1050, %1049
  br i1 %1051, label %1052, label %.loopexit.i369

1052:                                             ; preds = %1048
  %1053 = sub i64 %1049, %1050
  %1054 = sdiv i64 %1053, 2
  %1055 = add i64 %1054, %1050
  %1056 = load ptr, ptr %1047, align 8, !tbaa !72
  %1057 = getelementptr inbounds i64, ptr %1056, i64 %1055
  %1058 = load i64, ptr %1057, align 8, !tbaa !51
  %1059 = icmp eq i64 %1058, 0
  %1060 = icmp slt i64 %1058, 0
  %1061 = add i64 %1055, 1
  %1062 = select i1 %1060, i64 %1049, i64 %1055
  %1063 = select i1 %1060, i64 %1061, i64 %1050
  br i1 %1059, label %1064, label %1048, !llvm.loop !142

1064:                                             ; preds = %1052
  %1065 = icmp sgt i64 %1055, -1
  br i1 %1065, label %1066, label %.loopexit.i369

1066:                                             ; preds = %1064
  %1067 = getelementptr inbounds nuw i8, ptr %1031, i64 16
  %1068 = load ptr, ptr %1067, align 8, !tbaa !73
  %1069 = mul i64 %1055, %1033
  %1070 = getelementptr inbounds i8, ptr %1068, i64 %1069
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %50, ptr align 1 %1070, i64 %1033, i1 false)
  br label %buchar_sparsematrix_get.exit370

.loopexit.i369:                                   ; preds = %1048, %1064
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %50, i8 0, i64 %1033, i1 false)
  br label %buchar_sparsematrix_get.exit370

buchar_sparsematrix_get.exit370:                  ; preds = %1066, %.loopexit.i369
  %.0..0..0..fca.0.load44 = load double, ptr %50, align 8
  %.8..8..8..fca.1.gep46.sroa_idx = getelementptr inbounds nuw i8, ptr %50, i64 8
  %.8..8..8..fca.1.load47 = load double, ptr %.8..8..8..fca.1.gep46.sroa_idx, align 8
  %1071 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.0..0..0..fca.0.load44) #31
  %1072 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.8..8..8..fca.1.load47) #31
  %putchar.i371 = tail call i32 @putchar(i32 105)
  %putchar.i372 = tail call i32 @putchar(i32 10)
  %1073 = load ptr, ptr @__bucle.src.6.scaled, align 8
  %1074 = getelementptr inbounds nuw i8, ptr %1073, i64 48
  %1075 = load i64, ptr %1074, align 8, !tbaa !139
  %1076 = getelementptr inbounds nuw i8, ptr %1073, i64 24
  %1077 = load i64, ptr %1076, align 8, !tbaa !140
  %1078 = icmp slt i64 %1077, 1
  br i1 %1078, label %1083, label %1079

1079:                                             ; preds = %buchar_sparsematrix_get.exit370
  %1080 = getelementptr inbounds nuw i8, ptr %1073, i64 32
  %1081 = load i64, ptr %1080, align 8, !tbaa !141
  %1082 = icmp sgt i64 %1081, 1
  br i1 %1082, label %1084, label %1083

1083:                                             ; preds = %1079, %buchar_sparsematrix_get.exit370
  tail call void @buchar_sparse_index_error(i64 noundef 0, i64 noundef 1) #31
  unreachable

1084:                                             ; preds = %1079
  %1085 = load ptr, ptr %1073, align 8, !tbaa !54
  %1086 = load i64, ptr %1085, align 8, !tbaa !51
  %1087 = getelementptr i8, ptr %1085, i64 8
  %1088 = load i64, ptr %1087, align 8, !tbaa !51
  %1089 = getelementptr inbounds nuw i8, ptr %1073, i64 8
  br label %1090

1090:                                             ; preds = %1094, %1084
  %1091 = phi i64 [ %1088, %1084 ], [ %1104, %1094 ]
  %1092 = phi i64 [ %1086, %1084 ], [ %1105, %1094 ]
  %1093 = icmp slt i64 %1092, %1091
  br i1 %1093, label %1094, label %.loopexit.i374

1094:                                             ; preds = %1090
  %1095 = sub i64 %1091, %1092
  %1096 = sdiv i64 %1095, 2
  %1097 = add i64 %1096, %1092
  %1098 = load ptr, ptr %1089, align 8, !tbaa !72
  %1099 = getelementptr inbounds i64, ptr %1098, i64 %1097
  %1100 = load i64, ptr %1099, align 8, !tbaa !51
  %1101 = icmp eq i64 %1100, 1
  %1102 = icmp slt i64 %1100, 1
  %1103 = add i64 %1097, 1
  %1104 = select i1 %1102, i64 %1091, i64 %1097
  %1105 = select i1 %1102, i64 %1103, i64 %1092
  br i1 %1101, label %1106, label %1090, !llvm.loop !142

1106:                                             ; preds = %1094
  %1107 = icmp sgt i64 %1097, -1
  br i1 %1107, label %1108, label %.loopexit.i374

1108:                                             ; preds = %1106
  %1109 = getelementptr inbounds nuw i8, ptr %1073, i64 16
  %1110 = load ptr, ptr %1109, align 8, !tbaa !73
  %1111 = mul i64 %1097, %1075
  %1112 = getelementptr inbounds i8, ptr %1110, i64 %1111
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %51, ptr align 1 %1112, i64 %1075, i1 false)
  br label %buchar_sparsematrix_get.exit375

.loopexit.i374:                                   ; preds = %1090, %1106
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %51, i8 0, i64 %1075, i1 false)
  br label %buchar_sparsematrix_get.exit375

buchar_sparsematrix_get.exit375:                  ; preds = %1108, %.loopexit.i374
  %.0..0..0..fca.0.load38 = load double, ptr %51, align 8
  %.8..8..8..fca.1.gep40.sroa_idx = getelementptr inbounds nuw i8, ptr %51, i64 8
  %.8..8..8..fca.1.load41 = load double, ptr %.8..8..8..fca.1.gep40.sroa_idx, align 8
  %1113 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.0..0..0..fca.0.load38) #31
  %1114 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.8..8..8..fca.1.load41) #31
  %putchar.i376 = tail call i32 @putchar(i32 105)
  %putchar.i377 = tail call i32 @putchar(i32 10)
  %1115 = load ptr, ptr @__bucle.src.7.divided, align 8
  %1116 = getelementptr inbounds nuw i8, ptr %1115, i64 48
  %1117 = load i64, ptr %1116, align 8, !tbaa !139
  %1118 = getelementptr inbounds nuw i8, ptr %1115, i64 24
  %1119 = load i64, ptr %1118, align 8, !tbaa !140
  %1120 = icmp slt i64 %1119, 1
  br i1 %1120, label %1125, label %1121

1121:                                             ; preds = %buchar_sparsematrix_get.exit375
  %1122 = getelementptr inbounds nuw i8, ptr %1115, i64 32
  %1123 = load i64, ptr %1122, align 8, !tbaa !141
  %1124 = icmp sgt i64 %1123, 0
  br i1 %1124, label %1126, label %1125

1125:                                             ; preds = %1121, %buchar_sparsematrix_get.exit375
  tail call void @buchar_sparse_index_error(i64 noundef 0, i64 noundef 0) #31
  unreachable

1126:                                             ; preds = %1121
  %1127 = load ptr, ptr %1115, align 8, !tbaa !54
  %1128 = load i64, ptr %1127, align 8, !tbaa !51
  %1129 = getelementptr i8, ptr %1127, i64 8
  %1130 = load i64, ptr %1129, align 8, !tbaa !51
  %1131 = getelementptr inbounds nuw i8, ptr %1115, i64 8
  br label %1132

1132:                                             ; preds = %1136, %1126
  %1133 = phi i64 [ %1130, %1126 ], [ %1146, %1136 ]
  %1134 = phi i64 [ %1128, %1126 ], [ %1147, %1136 ]
  %1135 = icmp slt i64 %1134, %1133
  br i1 %1135, label %1136, label %.loopexit.i379

1136:                                             ; preds = %1132
  %1137 = sub i64 %1133, %1134
  %1138 = sdiv i64 %1137, 2
  %1139 = add i64 %1138, %1134
  %1140 = load ptr, ptr %1131, align 8, !tbaa !72
  %1141 = getelementptr inbounds i64, ptr %1140, i64 %1139
  %1142 = load i64, ptr %1141, align 8, !tbaa !51
  %1143 = icmp eq i64 %1142, 0
  %1144 = icmp slt i64 %1142, 0
  %1145 = add i64 %1139, 1
  %1146 = select i1 %1144, i64 %1133, i64 %1139
  %1147 = select i1 %1144, i64 %1145, i64 %1134
  br i1 %1143, label %1148, label %1132, !llvm.loop !142

1148:                                             ; preds = %1136
  %1149 = icmp sgt i64 %1139, -1
  br i1 %1149, label %1150, label %.loopexit.i379

1150:                                             ; preds = %1148
  %1151 = getelementptr inbounds nuw i8, ptr %1115, i64 16
  %1152 = load ptr, ptr %1151, align 8, !tbaa !73
  %1153 = mul i64 %1139, %1117
  %1154 = getelementptr inbounds i8, ptr %1152, i64 %1153
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %52, ptr align 1 %1154, i64 %1117, i1 false)
  br label %buchar_sparsematrix_get.exit380

.loopexit.i379:                                   ; preds = %1132, %1148
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %52, i8 0, i64 %1117, i1 false)
  br label %buchar_sparsematrix_get.exit380

buchar_sparsematrix_get.exit380:                  ; preds = %1150, %.loopexit.i379
  %.0..0..0..fca.0.load32 = load double, ptr %52, align 8
  %.8..8..8..fca.1.gep34.sroa_idx = getelementptr inbounds nuw i8, ptr %52, i64 8
  %.8..8..8..fca.1.load35 = load double, ptr %.8..8..8..fca.1.gep34.sroa_idx, align 8
  %1155 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.0..0..0..fca.0.load32) #31
  %1156 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.8..8..8..fca.1.load35) #31
  %putchar.i381 = tail call i32 @putchar(i32 105)
  %putchar.i382 = tail call i32 @putchar(i32 10)
  %1157 = load ptr, ptr @__bucle.src.7.divided, align 8
  %1158 = getelementptr inbounds nuw i8, ptr %1157, i64 48
  %1159 = load i64, ptr %1158, align 8, !tbaa !139
  %1160 = getelementptr inbounds nuw i8, ptr %1157, i64 24
  %1161 = load i64, ptr %1160, align 8, !tbaa !140
  %1162 = icmp slt i64 %1161, 2
  br i1 %1162, label %1167, label %1163

1163:                                             ; preds = %buchar_sparsematrix_get.exit380
  %1164 = getelementptr inbounds nuw i8, ptr %1157, i64 32
  %1165 = load i64, ptr %1164, align 8, !tbaa !141
  %1166 = icmp sgt i64 %1165, 1
  br i1 %1166, label %1168, label %1167

1167:                                             ; preds = %1163, %buchar_sparsematrix_get.exit380
  tail call void @buchar_sparse_index_error(i64 noundef 1, i64 noundef 1) #31
  unreachable

1168:                                             ; preds = %1163
  %1169 = load ptr, ptr %1157, align 8, !tbaa !54
  %1170 = getelementptr inbounds nuw i8, ptr %1169, i64 8
  %1171 = load i64, ptr %1170, align 8, !tbaa !51
  %1172 = getelementptr i8, ptr %1169, i64 16
  %1173 = load i64, ptr %1172, align 8, !tbaa !51
  %1174 = getelementptr inbounds nuw i8, ptr %1157, i64 8
  br label %1175

1175:                                             ; preds = %1179, %1168
  %1176 = phi i64 [ %1173, %1168 ], [ %1189, %1179 ]
  %1177 = phi i64 [ %1171, %1168 ], [ %1190, %1179 ]
  %1178 = icmp slt i64 %1177, %1176
  br i1 %1178, label %1179, label %.loopexit.i384

1179:                                             ; preds = %1175
  %1180 = sub i64 %1176, %1177
  %1181 = sdiv i64 %1180, 2
  %1182 = add i64 %1181, %1177
  %1183 = load ptr, ptr %1174, align 8, !tbaa !72
  %1184 = getelementptr inbounds i64, ptr %1183, i64 %1182
  %1185 = load i64, ptr %1184, align 8, !tbaa !51
  %1186 = icmp eq i64 %1185, 1
  %1187 = icmp slt i64 %1185, 1
  %1188 = add i64 %1182, 1
  %1189 = select i1 %1187, i64 %1176, i64 %1182
  %1190 = select i1 %1187, i64 %1188, i64 %1177
  br i1 %1186, label %1191, label %1175, !llvm.loop !142

1191:                                             ; preds = %1179
  %1192 = icmp sgt i64 %1182, -1
  br i1 %1192, label %1193, label %.loopexit.i384

1193:                                             ; preds = %1191
  %1194 = getelementptr inbounds nuw i8, ptr %1157, i64 16
  %1195 = load ptr, ptr %1194, align 8, !tbaa !73
  %1196 = mul i64 %1182, %1159
  %1197 = getelementptr inbounds i8, ptr %1195, i64 %1196
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %53, ptr align 1 %1197, i64 %1159, i1 false)
  br label %buchar_sparsematrix_get.exit385

.loopexit.i384:                                   ; preds = %1175, %1191
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %53, i8 0, i64 %1159, i1 false)
  br label %buchar_sparsematrix_get.exit385

buchar_sparsematrix_get.exit385:                  ; preds = %1193, %.loopexit.i384
  %.0..0..0..fca.0.load26 = load double, ptr %53, align 8
  %.8..8..8..fca.1.gep28.sroa_idx = getelementptr inbounds nuw i8, ptr %53, i64 8
  %.8..8..8..fca.1.load29 = load double, ptr %.8..8..8..fca.1.gep28.sroa_idx, align 8
  %1198 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.0..0..0..fca.0.load26) #31
  %1199 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.8..8..8..fca.1.load29) #31
  %putchar.i386 = tail call i32 @putchar(i32 105)
  %putchar.i387 = tail call i32 @putchar(i32 10)
  %1200 = load ptr, ptr @__bucle.src.14.complex_matrix, align 8
  %1201 = getelementptr inbounds nuw i8, ptr %1200, i64 24
  %1202 = load i64, ptr %1201, align 4
  %1203 = getelementptr inbounds nuw i8, ptr %1200, i64 32
  %1204 = load i64, ptr %1203, align 4
  %1205 = load ptr, ptr %1200, align 8
  %1206 = getelementptr inbounds nuw i8, ptr %1200, i64 8
  %1207 = load ptr, ptr %1206, align 8
  %1208 = getelementptr inbounds nuw i8, ptr %1200, i64 16
  %1209 = load ptr, ptr %1208, align 8
  call void @buchar_linalg_sptranspose_c128(ptr nonnull %54, ptr nonnull %55, ptr nonnull %56, ptr nonnull %57, ptr nonnull %58, ptr %1205, ptr %1207, ptr %1209, i64 %1202, i64 %1204, i64 0)
  %1210 = load i32, ptr %54, align 8
  %.not270 = icmp eq i32 %1210, 0
  br i1 %.not270, label %linalg.status.ok25, label %linalg.status.err24

linalg.status.err24:                              ; preds = %buchar_sparsematrix_get.exit385
  %1211 = getelementptr inbounds nuw i8, ptr %54, i64 8
  %1212 = load i64, ptr %1211, align 8
  tail call void @buchar_linalg_status_error(ptr nonnull @.str.lit.650, i32 %1210, i64 %1212)
  unreachable

linalg.status.ok25:                               ; preds = %buchar_sparsematrix_get.exit385
  %1213 = load ptr, ptr %55, align 8
  %1214 = load ptr, ptr %56, align 8
  %1215 = load ptr, ptr %57, align 8
  %1216 = load i64, ptr %58, align 8
  %1217 = tail call ptr @buchar_sparsematrix_adopt(ptr %1213, ptr %1214, ptr %1215, i64 %1204, i64 %1202, i64 %1216, i64 16)
  store ptr %1217, ptr @__bucle.src.10.transposed, align 8
  %1218 = load ptr, ptr @__bucle.src.14.complex_matrix, align 8
  %1219 = getelementptr inbounds nuw i8, ptr %1218, i64 24
  %1220 = load i64, ptr %1219, align 4
  %1221 = getelementptr inbounds nuw i8, ptr %1218, i64 32
  %1222 = load i64, ptr %1221, align 4
  %1223 = load ptr, ptr %1218, align 8
  %1224 = getelementptr inbounds nuw i8, ptr %1218, i64 8
  %1225 = load ptr, ptr %1224, align 8
  %1226 = getelementptr inbounds nuw i8, ptr %1218, i64 16
  %1227 = load ptr, ptr %1226, align 8
  call void @buchar_linalg_sptranspose_c128(ptr nonnull %59, ptr nonnull %60, ptr nonnull %61, ptr nonnull %62, ptr nonnull %63, ptr %1223, ptr %1225, ptr %1227, i64 %1220, i64 %1222, i64 1)
  %1228 = load i32, ptr %59, align 8
  %.not271 = icmp eq i32 %1228, 0
  br i1 %.not271, label %linalg.status.ok27, label %linalg.status.err26

linalg.status.err26:                              ; preds = %linalg.status.ok25
  %1229 = getelementptr inbounds nuw i8, ptr %59, i64 8
  %1230 = load i64, ptr %1229, align 8
  tail call void @buchar_linalg_status_error(ptr nonnull @.str.lit.683, i32 %1228, i64 %1230)
  unreachable

linalg.status.ok27:                               ; preds = %linalg.status.ok25
  %1231 = load ptr, ptr %60, align 8
  %1232 = load ptr, ptr %61, align 8
  %1233 = load ptr, ptr %62, align 8
  %1234 = load i64, ptr %63, align 8
  %1235 = tail call ptr @buchar_sparsematrix_adopt(ptr %1231, ptr %1232, ptr %1233, i64 %1222, i64 %1220, i64 %1234, i64 16)
  store ptr %1235, ptr @__bucle.src.9.adjointed, align 8
  %1236 = load ptr, ptr @__bucle.src.10.transposed, align 8
  %1237 = getelementptr inbounds nuw i8, ptr %1236, i64 48
  %1238 = load i64, ptr %1237, align 8, !tbaa !139
  %1239 = getelementptr inbounds nuw i8, ptr %1236, i64 24
  %1240 = load i64, ptr %1239, align 8, !tbaa !140
  %1241 = icmp slt i64 %1240, 2
  br i1 %1241, label %1246, label %1242

1242:                                             ; preds = %linalg.status.ok27
  %1243 = getelementptr inbounds nuw i8, ptr %1236, i64 32
  %1244 = load i64, ptr %1243, align 8, !tbaa !141
  %1245 = icmp sgt i64 %1244, 0
  br i1 %1245, label %1247, label %1246

1246:                                             ; preds = %1242, %linalg.status.ok27
  tail call void @buchar_sparse_index_error(i64 noundef 1, i64 noundef 0) #31
  unreachable

1247:                                             ; preds = %1242
  %1248 = load ptr, ptr %1236, align 8, !tbaa !54
  %1249 = getelementptr inbounds nuw i8, ptr %1248, i64 8
  %1250 = load i64, ptr %1249, align 8, !tbaa !51
  %1251 = getelementptr i8, ptr %1248, i64 16
  %1252 = load i64, ptr %1251, align 8, !tbaa !51
  %1253 = getelementptr inbounds nuw i8, ptr %1236, i64 8
  br label %1254

1254:                                             ; preds = %1258, %1247
  %1255 = phi i64 [ %1252, %1247 ], [ %1268, %1258 ]
  %1256 = phi i64 [ %1250, %1247 ], [ %1269, %1258 ]
  %1257 = icmp slt i64 %1256, %1255
  br i1 %1257, label %1258, label %.loopexit.i389

1258:                                             ; preds = %1254
  %1259 = sub i64 %1255, %1256
  %1260 = sdiv i64 %1259, 2
  %1261 = add i64 %1260, %1256
  %1262 = load ptr, ptr %1253, align 8, !tbaa !72
  %1263 = getelementptr inbounds i64, ptr %1262, i64 %1261
  %1264 = load i64, ptr %1263, align 8, !tbaa !51
  %1265 = icmp eq i64 %1264, 0
  %1266 = icmp slt i64 %1264, 0
  %1267 = add i64 %1261, 1
  %1268 = select i1 %1266, i64 %1255, i64 %1261
  %1269 = select i1 %1266, i64 %1267, i64 %1256
  br i1 %1265, label %1270, label %1254, !llvm.loop !142

1270:                                             ; preds = %1258
  %1271 = icmp sgt i64 %1261, -1
  br i1 %1271, label %1272, label %.loopexit.i389

1272:                                             ; preds = %1270
  %1273 = getelementptr inbounds nuw i8, ptr %1236, i64 16
  %1274 = load ptr, ptr %1273, align 8, !tbaa !73
  %1275 = mul i64 %1261, %1238
  %1276 = getelementptr inbounds i8, ptr %1274, i64 %1275
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %64, ptr align 1 %1276, i64 %1238, i1 false)
  br label %buchar_sparsematrix_get.exit390

.loopexit.i389:                                   ; preds = %1254, %1270
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %64, i8 0, i64 %1238, i1 false)
  br label %buchar_sparsematrix_get.exit390

buchar_sparsematrix_get.exit390:                  ; preds = %1272, %.loopexit.i389
  %.0..0..0..fca.0.load20 = load double, ptr %64, align 8
  %.8..8..8..fca.1.gep22.sroa_idx = getelementptr inbounds nuw i8, ptr %64, i64 8
  %.8..8..8..fca.1.load23 = load double, ptr %.8..8..8..fca.1.gep22.sroa_idx, align 8
  %1277 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.0..0..0..fca.0.load20) #31
  %1278 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.8..8..8..fca.1.load23) #31
  %putchar.i391 = tail call i32 @putchar(i32 105)
  %putchar.i392 = tail call i32 @putchar(i32 10)
  %1279 = load ptr, ptr @__bucle.src.9.adjointed, align 8
  %1280 = getelementptr inbounds nuw i8, ptr %1279, i64 48
  %1281 = load i64, ptr %1280, align 8, !tbaa !139
  %1282 = getelementptr inbounds nuw i8, ptr %1279, i64 24
  %1283 = load i64, ptr %1282, align 8, !tbaa !140
  %1284 = icmp slt i64 %1283, 2
  br i1 %1284, label %1289, label %1285

1285:                                             ; preds = %buchar_sparsematrix_get.exit390
  %1286 = getelementptr inbounds nuw i8, ptr %1279, i64 32
  %1287 = load i64, ptr %1286, align 8, !tbaa !141
  %1288 = icmp sgt i64 %1287, 0
  br i1 %1288, label %1290, label %1289

1289:                                             ; preds = %1285, %buchar_sparsematrix_get.exit390
  tail call void @buchar_sparse_index_error(i64 noundef 1, i64 noundef 0) #31
  unreachable

1290:                                             ; preds = %1285
  %1291 = load ptr, ptr %1279, align 8, !tbaa !54
  %1292 = getelementptr inbounds nuw i8, ptr %1291, i64 8
  %1293 = load i64, ptr %1292, align 8, !tbaa !51
  %1294 = getelementptr i8, ptr %1291, i64 16
  %1295 = load i64, ptr %1294, align 8, !tbaa !51
  %1296 = getelementptr inbounds nuw i8, ptr %1279, i64 8
  br label %1297

1297:                                             ; preds = %1301, %1290
  %1298 = phi i64 [ %1295, %1290 ], [ %1311, %1301 ]
  %1299 = phi i64 [ %1293, %1290 ], [ %1312, %1301 ]
  %1300 = icmp slt i64 %1299, %1298
  br i1 %1300, label %1301, label %.loopexit.i394

1301:                                             ; preds = %1297
  %1302 = sub i64 %1298, %1299
  %1303 = sdiv i64 %1302, 2
  %1304 = add i64 %1303, %1299
  %1305 = load ptr, ptr %1296, align 8, !tbaa !72
  %1306 = getelementptr inbounds i64, ptr %1305, i64 %1304
  %1307 = load i64, ptr %1306, align 8, !tbaa !51
  %1308 = icmp eq i64 %1307, 0
  %1309 = icmp slt i64 %1307, 0
  %1310 = add i64 %1304, 1
  %1311 = select i1 %1309, i64 %1298, i64 %1304
  %1312 = select i1 %1309, i64 %1310, i64 %1299
  br i1 %1308, label %1313, label %1297, !llvm.loop !142

1313:                                             ; preds = %1301
  %1314 = icmp sgt i64 %1304, -1
  br i1 %1314, label %1315, label %.loopexit.i394

1315:                                             ; preds = %1313
  %1316 = getelementptr inbounds nuw i8, ptr %1279, i64 16
  %1317 = load ptr, ptr %1316, align 8, !tbaa !73
  %1318 = mul i64 %1304, %1281
  %1319 = getelementptr inbounds i8, ptr %1317, i64 %1318
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %65, ptr align 1 %1319, i64 %1281, i1 false)
  br label %buchar_sparsematrix_get.exit395

.loopexit.i394:                                   ; preds = %1297, %1313
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %65, i8 0, i64 %1281, i1 false)
  br label %buchar_sparsematrix_get.exit395

buchar_sparsematrix_get.exit395:                  ; preds = %1315, %.loopexit.i394
  %.0..0..0..fca.0.load = load double, ptr %65, align 8
  %.8..8..8..fca.1.gep.sroa_idx = getelementptr inbounds nuw i8, ptr %65, i64 8
  %.8..8..8..fca.1.load = load double, ptr %.8..8..8..fca.1.gep.sroa_idx, align 8
  %1320 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.0..0..0..fca.0.load) #31
  %1321 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.8..8..8..fca.1.load) #31
  %putchar.i396 = tail call i32 @putchar(i32 105)
  %putchar.i397 = tail call i32 @putchar(i32 10)
  store i64 2, ptr %66, align 8
  %1322 = call noundef nonnull align 8 dereferenceable(48) ptr @buchar_dynarray_new_shaped(i64 1, i64 16, ptr nonnull %66)
  %1323 = load ptr, ptr %1322, align 8, !tbaa !112
  %1324 = getelementptr inbounds nuw i8, ptr %1322, i64 24
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %1323, i8 0, i64 16, i1 false)
  %1325 = load ptr, ptr %1322, align 8, !tbaa !112
  %1326 = load i64, ptr %1324, align 8, !tbaa !113
  %1327 = getelementptr inbounds i8, ptr %1325, i64 %1326
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %1327, i8 0, i64 16, i1 false)
  store ptr %1322, ptr @__bucle.src.12.product_into, align 8
  %1328 = load ptr, ptr @__bucle.src.14.integer_matrix, align 8
  %1329 = load ptr, ptr @__bucle.src.14.complex_vector, align 8
  %1330 = getelementptr inbounds nuw i8, ptr %1329, i64 40
  %1331 = load i64, ptr %1330, align 8, !tbaa !113
  %1332 = getelementptr inbounds nuw i8, ptr %1328, i64 32
  %1333 = load i64, ptr %1332, align 4
  %.not274 = icmp eq i64 %1331, %1333
  br i1 %.not274, label %linalg.extent.ok29, label %linalg.extent.err28

linalg.extent.err28:                              ; preds = %buchar_sparsematrix_get.exit395
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.755, ptr nonnull @.str.lit.831, i64 %1333, i64 %1331)
  unreachable

linalg.extent.ok29:                               ; preds = %buchar_sparsematrix_get.exit395
  %1334 = getelementptr inbounds nuw i8, ptr %1328, i64 24
  %1335 = load i64, ptr %1334, align 4
  %1336 = getelementptr inbounds nuw i8, ptr %1322, i64 40
  %1337 = load i64, ptr %1336, align 8, !tbaa !113
  %.not275 = icmp eq i64 %1337, %1335
  br i1 %.not275, label %linalg.extent.ok31, label %linalg.extent.err30

linalg.extent.err30:                              ; preds = %linalg.extent.ok29
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.755, ptr nonnull @.str.lit.838, i64 %1335, i64 %1337)
  unreachable

linalg.extent.ok31:                               ; preds = %linalg.extent.ok29
  %1338 = load ptr, ptr %1322, align 8, !tbaa !112
  %1339 = load ptr, ptr %1328, align 8
  %1340 = getelementptr inbounds nuw i8, ptr %1328, i64 8
  %1341 = load ptr, ptr %1340, align 8
  %1342 = getelementptr inbounds nuw i8, ptr %1328, i64 16
  %1343 = load ptr, ptr %1342, align 8
  %1344 = load ptr, ptr %1329, align 8, !tbaa !112
  tail call void @llvm.experimental.noalias.scope.decl(metadata !143)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !146)
  %1345 = icmp sgt i64 %1335, 0
  br i1 %1345, label %1346, label %buchar_linalg_spmv_c128.exit404.thread

1346:                                             ; preds = %linalg.extent.ok31
  %1347 = load i64, ptr %1339, align 8, !tbaa !51, !alias.scope !143, !noalias !146
  br label %1348

1348:                                             ; preds = %.loopexit.i399, %1346
  %1349 = phi i64 [ %1353, %.loopexit.i399 ], [ %1347, %1346 ]
  %1350 = phi i64 [ %1351, %.loopexit.i399 ], [ 0, %1346 ]
  %1351 = add nuw nsw i64 %1350, 1
  %1352 = getelementptr inbounds nuw i64, ptr %1339, i64 %1351
  %1353 = load i64, ptr %1352, align 8, !tbaa !51, !alias.scope !143, !noalias !146
  %1354 = icmp slt i64 %1349, %1353
  br i1 %1354, label %.preheader.i402, label %.loopexit.i399

.loopexit.i399:                                   ; preds = %.preheader.i402, %1348
  %1355 = phi <2 x double> [ zeroinitializer, %1348 ], [ %1380, %.preheader.i402 ]
  %1356 = getelementptr inbounds nuw { double, double }, ptr %1338, i64 %1350
  store <2 x double> %1355, ptr %1356, align 8, !tbaa !120, !noalias !148
  %1357 = icmp eq i64 %1351, %1335
  br i1 %1357, label %buchar_dynarray_addr1.exit405, label %1348, !llvm.loop !123

.preheader.i402:                                  ; preds = %1348, %.preheader.i402
  %1358 = phi i64 [ %1381, %.preheader.i402 ], [ %1349, %1348 ]
  %1359 = phi <2 x double> [ %1380, %.preheader.i402 ], [ zeroinitializer, %1348 ]
  %1360 = getelementptr inbounds i64, ptr %1343, i64 %1358
  %1361 = load i64, ptr %1360, align 8, !tbaa !51, !noalias !149
  %1362 = sitofp i64 %1361 to double
  %1363 = insertelement <2 x double> <double poison, double 0.000000e+00>, double %1362, i64 0
  %1364 = getelementptr inbounds i64, ptr %1341, i64 %1358
  %1365 = load i64, ptr %1364, align 8, !tbaa !51, !alias.scope !146, !noalias !143
  %1366 = getelementptr inbounds { double, double }, ptr %1344, i64 %1365
  %1367 = load double, ptr %1366, align 8, !tbaa !120, !noalias !148
  %1368 = getelementptr inbounds nuw i8, ptr %1366, i64 8
  %1369 = load double, ptr %1368, align 8, !tbaa !120, !noalias !148
  %1370 = insertelement <2 x double> poison, double %1367, i64 0
  %1371 = shufflevector <2 x double> %1370, <2 x double> poison, <2 x i32> zeroinitializer
  %1372 = fmul <2 x double> %1363, %1371
  %1373 = insertelement <2 x double> poison, double %1369, i64 0
  %1374 = shufflevector <2 x double> %1363, <2 x double> poison, <2 x i32> <i32 1, i32 0>
  %1375 = shufflevector <2 x double> %1373, <2 x double> poison, <2 x i32> zeroinitializer
  %1376 = fmul <2 x double> %1374, %1375
  %1377 = fsub <2 x double> %1372, %1376
  %1378 = fadd <2 x double> %1372, %1376
  %1379 = shufflevector <2 x double> %1377, <2 x double> %1378, <2 x i32> <i32 0, i32 3>
  %1380 = fadd <2 x double> %1359, %1379
  %1381 = add nsw i64 %1358, 1
  %1382 = icmp eq i64 %1381, %1353
  br i1 %1382, label %.loopexit.i399, label %.preheader.i402, !llvm.loop !127

buchar_linalg_spmv_c128.exit404.thread:           ; preds = %linalg.extent.ok31
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 0, i64 noundef %1335)
  unreachable

buchar_dynarray_addr1.exit405:                    ; preds = %.loopexit.i399
  %.unpack276 = load double, ptr %1338, align 8
  %.elt277 = getelementptr inbounds nuw i8, ptr %1338, i64 8
  %.unpack278 = load double, ptr %.elt277, align 8
  %1383 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack276) #31
  %1384 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack278) #31
  %putchar.i406 = tail call i32 @putchar(i32 105)
  %putchar.i407 = tail call i32 @putchar(i32 10)
  %1385 = load ptr, ptr @__bucle.src.12.product_into, align 8, !tbaa !112, !nonnull !75, !dereferenceable !137, !align !138, !noundef !75
  %1386 = getelementptr inbounds nuw i8, ptr %1385, i64 40
  %1387 = load i64, ptr %1386, align 8, !tbaa !113
  %1388 = icmp sgt i64 %1387, 1
  br i1 %1388, label %buchar_dynarray_addr1.exit408, label %1389

1389:                                             ; preds = %buchar_dynarray_addr1.exit405
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 1, i64 noundef %1387)
  unreachable

buchar_dynarray_addr1.exit408:                    ; preds = %buchar_dynarray_addr1.exit405
  %1390 = load ptr, ptr %1385, align 8, !tbaa !112
  %1391 = getelementptr inbounds nuw i8, ptr %1385, i64 24
  %1392 = load i64, ptr %1391, align 8, !tbaa !113
  %1393 = getelementptr inbounds i8, ptr %1390, i64 %1392
  %.unpack279 = load double, ptr %1393, align 8
  %.elt280 = getelementptr inbounds nuw i8, ptr %1393, i64 8
  %.unpack281 = load double, ptr %.elt280, align 8
  %1394 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack279) #31
  %1395 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack281) #31
  %putchar.i409 = tail call i32 @putchar(i32 105)
  %putchar.i410 = tail call i32 @putchar(i32 10)
  store i64 2, ptr %67, align 8
  %1396 = call noundef nonnull align 8 dereferenceable(48) ptr @buchar_dynarray_new_shaped(i64 1, i64 16, ptr nonnull %67)
  %1397 = load ptr, ptr %1396, align 8, !tbaa !112
  %1398 = getelementptr inbounds nuw i8, ptr %1396, i64 24
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %1397, i8 0, i64 16, i1 false)
  %1399 = load ptr, ptr %1396, align 8, !tbaa !112
  %1400 = load i64, ptr %1398, align 8, !tbaa !113
  %1401 = getelementptr inbounds i8, ptr %1399, i64 %1400
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %1401, i8 0, i64 16, i1 false)
  store ptr %1396, ptr @__bucle.src.14.transpose_into, align 8
  %1402 = load ptr, ptr @__bucle.src.14.complex_matrix, align 8
  %1403 = load ptr, ptr @__bucle.src.14.integer_vector, align 8
  %1404 = getelementptr inbounds nuw i8, ptr %1403, i64 40
  %1405 = load i64, ptr %1404, align 8, !tbaa !113
  %1406 = getelementptr inbounds nuw i8, ptr %1402, i64 24
  %1407 = load i64, ptr %1406, align 4
  %.not284 = icmp eq i64 %1405, %1407
  br i1 %.not284, label %linalg.extent.ok33, label %linalg.extent.err32

linalg.extent.err32:                              ; preds = %buchar_dynarray_addr1.exit408
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.844, ptr nonnull @.str.lit.831, i64 %1407, i64 %1405)
  unreachable

linalg.extent.ok33:                               ; preds = %buchar_dynarray_addr1.exit408
  %1408 = getelementptr inbounds nuw i8, ptr %1402, i64 32
  %1409 = load i64, ptr %1408, align 4
  %1410 = getelementptr inbounds nuw i8, ptr %1396, i64 40
  %1411 = load i64, ptr %1410, align 8, !tbaa !113
  %.not285 = icmp eq i64 %1411, %1409
  br i1 %.not285, label %linalg.extent.ok35, label %linalg.extent.err34

linalg.extent.err34:                              ; preds = %linalg.extent.ok33
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.844, ptr nonnull @.str.lit.838, i64 %1409, i64 %1411)
  unreachable

linalg.extent.ok35:                               ; preds = %linalg.extent.ok33
  %1412 = load ptr, ptr %1403, align 8, !tbaa !112
  %1413 = load ptr, ptr %1396, align 8, !tbaa !112
  %1414 = icmp slt i64 %1405, 1
  %1415 = icmp slt i64 %1409, 1
  %1416 = or i1 %1414, %1415
  br i1 %1416, label %buchar_linalg_require_no_overlap.exit, label %1417

1417:                                             ; preds = %linalg.extent.ok35
  %1418 = ptrtoint ptr %1412 to i64
  %1419 = ptrtoint ptr %1413 to i64
  %1420 = sub i64 %1418, %1419
  %1421 = and i64 %1420, 15
  %1422 = icmp ne i64 %1421, 0
  br label %1423

1423:                                             ; preds = %1432, %1417
  %1424 = phi i64 [ 0, %1417 ], [ %1433, %1432 ]
  %1425 = shl i64 %1424, 4
  %1426 = add i64 %1420, %1425
  %1427 = sdiv i64 %1426, 16
  %1428 = icmp uge i64 %1427, %1409
  %.not6.i = or i1 %1422, %1428
  br i1 %.not6.i, label %1432, label %1429

1429:                                             ; preds = %1423
  %1430 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.194, ptr noundef nonnull @.str.2.192) #31
  %1431 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.194, ptr noundef nonnull @.str.lit.844) #31
  %puts.i = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #33
  unreachable

1432:                                             ; preds = %1423
  %1433 = add nuw nsw i64 %1424, 1
  %1434 = icmp eq i64 %1433, %1405
  br i1 %1434, label %buchar_linalg_require_no_overlap.exit, label %1423, !llvm.loop !152

buchar_linalg_require_no_overlap.exit:            ; preds = %1432, %linalg.extent.ok35
  %1435 = load ptr, ptr %1402, align 8
  %1436 = getelementptr inbounds nuw i8, ptr %1402, i64 8
  %1437 = load ptr, ptr %1436, align 8
  %1438 = getelementptr inbounds nuw i8, ptr %1402, i64 16
  %1439 = load ptr, ptr %1438, align 8
  tail call void @llvm.experimental.noalias.scope.decl(metadata !153)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !156)
  %1440 = icmp sgt i64 %1409, 0
  br i1 %1440, label %1441, label %.loopexit6.i413

1441:                                             ; preds = %buchar_linalg_require_no_overlap.exit
  %1442 = and i64 %1409, 7
  %1443 = icmp samesign ult i64 %1409, 8
  br i1 %1443, label %.loopexit6.i413.loopexit, label %1444

1444:                                             ; preds = %1441
  %1445 = and i64 %1409, 9223372036854775800
  br label %1453

1446:                                             ; preds = %1453
  %1447 = icmp eq i64 %1442, 0
  br i1 %1447, label %.loopexit6.i413, label %.loopexit6.i413.loopexit

.loopexit6.i413.loopexit:                         ; preds = %1446, %1441
  %1448 = phi i64 [ 0, %1441 ], [ %1445, %1446 ]
  %1449 = icmp ne i64 %1442, 0
  tail call void @llvm.assume(i1 %1449)
  %1450 = shl i64 %1448, 4
  %scevgep = getelementptr nuw i8, ptr %1413, i64 %1450
  %1451 = shl nuw nsw i64 %1442, 4
  tail call void @llvm.memset.p0.i64(ptr align 8 %scevgep, i8 0, i64 %1451, i1 false), !noalias !158
  br label %.loopexit6.i413

.loopexit6.i413:                                  ; preds = %.loopexit6.i413.loopexit, %1446, %buchar_linalg_require_no_overlap.exit
  %1452 = icmp sgt i64 %1405, 0
  br i1 %1452, label %.preheader.i415.preheader, label %buchar_linalg_spmvt_c128.exit

.preheader.i415.preheader:                        ; preds = %.loopexit6.i413
  %.pre = load i64, ptr %1435, align 8, !tbaa !51, !alias.scope !153, !noalias !156
  br label %.preheader.i415

1453:                                             ; preds = %1453, %1444
  %1454 = phi i64 [ 0, %1444 ], [ %1456, %1453 ]
  %1455 = getelementptr inbounds nuw { double, double }, ptr %1413, i64 %1454
  %1456 = add nuw nsw i64 %1454, 8
  %1457 = icmp eq i64 %1456, %1445
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(128) %1455, i8 0, i64 128, i1 false)
  br i1 %1457, label %1446, label %1453, !llvm.loop !159

.loopexit.i416:                                   ; preds = %1471, %.preheader.i415
  %1458 = icmp eq i64 %1465, %1405
  br i1 %1458, label %buchar_linalg_spmvt_c128.exit, label %.preheader.i415, !llvm.loop !160

.preheader.i415:                                  ; preds = %.preheader.i415.preheader, %.loopexit.i416
  %1459 = phi i64 [ %1467, %.loopexit.i416 ], [ %.pre, %.preheader.i415.preheader ]
  %1460 = phi i64 [ %1465, %.loopexit.i416 ], [ 0, %.preheader.i415.preheader ]
  %1461 = getelementptr inbounds nuw i64, ptr %1412, i64 %1460
  %1462 = load i64, ptr %1461, align 8, !tbaa !51, !noalias !161
  %1463 = sitofp i64 %1462 to double
  %1464 = insertelement <2 x double> <double poison, double 0.000000e+00>, double %1463, i64 0
  %1465 = add nuw nsw i64 %1460, 1
  %1466 = getelementptr inbounds nuw i64, ptr %1435, i64 %1465
  %1467 = load i64, ptr %1466, align 8, !tbaa !51, !alias.scope !153, !noalias !156
  %1468 = icmp slt i64 %1459, %1467
  br i1 %1468, label %1469, label %.loopexit.i416

1469:                                             ; preds = %.preheader.i415
  %1470 = shufflevector <2 x double> %1464, <2 x double> poison, <2 x i32> <i32 1, i32 0>
  br label %1471

1471:                                             ; preds = %1471, %1469
  %1472 = phi i64 [ %1491, %1471 ], [ %1459, %1469 ]
  %1473 = getelementptr inbounds { double, double }, ptr %1439, i64 %1472
  %1474 = load double, ptr %1473, align 8, !tbaa !120, !noalias !158
  %1475 = getelementptr inbounds nuw i8, ptr %1473, i64 8
  %1476 = load double, ptr %1475, align 8, !tbaa !120, !noalias !158
  %1477 = getelementptr inbounds i64, ptr %1437, i64 %1472
  %1478 = load i64, ptr %1477, align 8, !tbaa !51, !alias.scope !156, !noalias !153
  %1479 = getelementptr inbounds { double, double }, ptr %1413, i64 %1478
  %1480 = insertelement <2 x double> poison, double %1474, i64 0
  %1481 = shufflevector <2 x double> %1480, <2 x double> poison, <2 x i32> zeroinitializer
  %1482 = fmul <2 x double> %1464, %1481
  %1483 = insertelement <2 x double> poison, double %1476, i64 0
  %1484 = shufflevector <2 x double> %1483, <2 x double> poison, <2 x i32> zeroinitializer
  %1485 = fmul <2 x double> %1470, %1484
  %1486 = fsub <2 x double> %1482, %1485
  %1487 = fadd <2 x double> %1482, %1485
  %1488 = shufflevector <2 x double> %1486, <2 x double> %1487, <2 x i32> <i32 0, i32 3>
  %1489 = load <2 x double>, ptr %1479, align 8, !tbaa !120, !noalias !158
  %1490 = fadd <2 x double> %1489, %1488
  store <2 x double> %1490, ptr %1479, align 8, !tbaa !120, !noalias !158
  %1491 = add nsw i64 %1472, 1
  %1492 = icmp eq i64 %1491, %1467
  br i1 %1492, label %.loopexit.i416, label %1471, !llvm.loop !164

buchar_linalg_spmvt_c128.exit:                    ; preds = %.loopexit.i416, %.loopexit6.i413
  %1493 = load i64, ptr %1410, align 8, !tbaa !113
  %1494 = icmp sgt i64 %1493, 0
  br i1 %1494, label %buchar_dynarray_addr1.exit419, label %1495

1495:                                             ; preds = %buchar_linalg_spmvt_c128.exit
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 0, i64 noundef %1493)
  unreachable

buchar_dynarray_addr1.exit419:                    ; preds = %buchar_linalg_spmvt_c128.exit
  %1496 = load ptr, ptr %1396, align 8, !tbaa !112
  %.unpack286 = load double, ptr %1496, align 8
  %.elt287 = getelementptr inbounds nuw i8, ptr %1496, i64 8
  %.unpack288 = load double, ptr %.elt287, align 8
  %1497 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack286) #31
  %1498 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack288) #31
  %putchar.i420 = tail call i32 @putchar(i32 105)
  %putchar.i421 = tail call i32 @putchar(i32 10)
  %1499 = load ptr, ptr @__bucle.src.14.transpose_into, align 8, !tbaa !112, !nonnull !75, !dereferenceable !137, !align !138, !noundef !75
  %1500 = getelementptr inbounds nuw i8, ptr %1499, i64 40
  %1501 = load i64, ptr %1500, align 8, !tbaa !113
  %1502 = icmp sgt i64 %1501, 1
  br i1 %1502, label %buchar_dynarray_addr1.exit422, label %1503

1503:                                             ; preds = %buchar_dynarray_addr1.exit419
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 1, i64 noundef %1501)
  unreachable

buchar_dynarray_addr1.exit422:                    ; preds = %buchar_dynarray_addr1.exit419
  %1504 = load ptr, ptr %1499, align 8, !tbaa !112
  %1505 = getelementptr inbounds nuw i8, ptr %1499, i64 24
  %1506 = load i64, ptr %1505, align 8, !tbaa !113
  %1507 = getelementptr inbounds i8, ptr %1504, i64 %1506
  %.unpack289 = load double, ptr %1507, align 8
  %.elt290 = getelementptr inbounds nuw i8, ptr %1507, i64 8
  %.unpack291 = load double, ptr %.elt290, align 8
  %1508 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack289) #31
  %1509 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack291) #31
  %putchar.i423 = tail call i32 @putchar(i32 105)
  %putchar.i424 = tail call i32 @putchar(i32 10)
  %1510 = load ptr, ptr @__bucle.src.13.complex_build, align 8
  %1511 = icmp eq ptr %1510, null
  br i1 %1511, label %bucle_arc_release.exit, label %do_release.i

do_release.i:                                     ; preds = %buchar_dynarray_addr1.exit422
  %hdr.i = getelementptr i8, ptr %1510, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 4
  %rc1.i = add i64 %rc.i, -1
  store i64 %rc1.i, ptr %hdr.i, align 4
  %1512 = icmp eq i64 %rc1.i, 0
  br i1 %1512, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %do_release.i
  %tidp.i = getelementptr i8, ptr %1510, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %1513 = add i32 %tid.i, -1
  %1514 = icmp ult i32 %1513, 63
  br i1 %1514, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %1515 = icmp eq ptr %desc.i, null
  br i1 %1515, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %1516 = icmp eq ptr %dtor.i, null
  br i1 %1516, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %1510)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @bucle_pool_free(ptr %hdr.i)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %buchar_dynarray_addr1.exit422, %do_release.i, %skip_dtor.i
  %1517 = load ptr, ptr @__bucle.src.14.complex_matrix, align 8
  %1518 = icmp eq ptr %1517, null
  br i1 %1518, label %bucle_arc_release.exit441, label %do_release.i425

do_release.i425:                                  ; preds = %bucle_arc_release.exit
  %hdr.i426 = getelementptr i8, ptr %1517, i64 -16
  %rc.i427 = load i64, ptr %hdr.i426, align 4
  %rc1.i428 = add i64 %rc.i427, -1
  store i64 %rc1.i428, ptr %hdr.i426, align 4
  %1519 = icmp eq i64 %rc1.i428, 0
  br i1 %1519, label %do_free.i429, label %bucle_arc_release.exit441

do_free.i429:                                     ; preds = %do_release.i425
  %tidp.i430 = getelementptr i8, ptr %1517, i64 -8
  %tid.i431 = load i32, ptr %tidp.i430, align 4
  %1520 = add i32 %tid.i431, -1
  %1521 = icmp ult i32 %1520, 63
  br i1 %1521, label %lookup_desc.i433, label %skip_dtor.i432

lookup_desc.i433:                                 ; preds = %do_free.i429
  %idx.i434 = zext nneg i32 %tid.i431 to i64
  %slot.i435 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i434
  %desc.i436 = load ptr, ptr %slot.i435, align 8
  %1522 = icmp eq ptr %desc.i436, null
  br i1 %1522, label %skip_dtor.i432, label %read_dtor.i437

read_dtor.i437:                                   ; preds = %lookup_desc.i433
  %dtorp.i438 = getelementptr inbounds nuw i8, ptr %desc.i436, i64 16
  %dtor.i439 = load ptr, ptr %dtorp.i438, align 8
  %1523 = icmp eq ptr %dtor.i439, null
  br i1 %1523, label %skip_dtor.i432, label %call_dtor.i440

call_dtor.i440:                                   ; preds = %read_dtor.i437
  tail call void %dtor.i439(ptr nonnull %1517)
  br label %skip_dtor.i432

skip_dtor.i432:                                   ; preds = %call_dtor.i440, %read_dtor.i437, %lookup_desc.i433, %do_free.i429
  tail call void @bucle_pool_free(ptr %hdr.i426)
  br label %bucle_arc_release.exit441

bucle_arc_release.exit441:                        ; preds = %bucle_arc_release.exit, %do_release.i425, %skip_dtor.i432
  %1524 = load ptr, ptr @__bucle.src.13.integer_build, align 8
  %1525 = icmp eq ptr %1524, null
  br i1 %1525, label %bucle_arc_release.exit458, label %do_release.i442

do_release.i442:                                  ; preds = %bucle_arc_release.exit441
  %hdr.i443 = getelementptr i8, ptr %1524, i64 -16
  %rc.i444 = load i64, ptr %hdr.i443, align 4
  %rc1.i445 = add i64 %rc.i444, -1
  store i64 %rc1.i445, ptr %hdr.i443, align 4
  %1526 = icmp eq i64 %rc1.i445, 0
  br i1 %1526, label %do_free.i446, label %bucle_arc_release.exit458

do_free.i446:                                     ; preds = %do_release.i442
  %tidp.i447 = getelementptr i8, ptr %1524, i64 -8
  %tid.i448 = load i32, ptr %tidp.i447, align 4
  %1527 = add i32 %tid.i448, -1
  %1528 = icmp ult i32 %1527, 63
  br i1 %1528, label %lookup_desc.i450, label %skip_dtor.i449

lookup_desc.i450:                                 ; preds = %do_free.i446
  %idx.i451 = zext nneg i32 %tid.i448 to i64
  %slot.i452 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i451
  %desc.i453 = load ptr, ptr %slot.i452, align 8
  %1529 = icmp eq ptr %desc.i453, null
  br i1 %1529, label %skip_dtor.i449, label %read_dtor.i454

read_dtor.i454:                                   ; preds = %lookup_desc.i450
  %dtorp.i455 = getelementptr inbounds nuw i8, ptr %desc.i453, i64 16
  %dtor.i456 = load ptr, ptr %dtorp.i455, align 8
  %1530 = icmp eq ptr %dtor.i456, null
  br i1 %1530, label %skip_dtor.i449, label %call_dtor.i457

call_dtor.i457:                                   ; preds = %read_dtor.i454
  tail call void %dtor.i456(ptr nonnull %1524)
  br label %skip_dtor.i449

skip_dtor.i449:                                   ; preds = %call_dtor.i457, %read_dtor.i454, %lookup_desc.i450, %do_free.i446
  tail call void @bucle_pool_free(ptr %hdr.i443)
  br label %bucle_arc_release.exit458

bucle_arc_release.exit458:                        ; preds = %bucle_arc_release.exit441, %do_release.i442, %skip_dtor.i449
  %1531 = load ptr, ptr @__bucle.src.14.integer_matrix, align 8
  %1532 = icmp eq ptr %1531, null
  br i1 %1532, label %bucle_arc_release.exit475, label %do_release.i459

do_release.i459:                                  ; preds = %bucle_arc_release.exit458
  %hdr.i460 = getelementptr i8, ptr %1531, i64 -16
  %rc.i461 = load i64, ptr %hdr.i460, align 4
  %rc1.i462 = add i64 %rc.i461, -1
  store i64 %rc1.i462, ptr %hdr.i460, align 4
  %1533 = icmp eq i64 %rc1.i462, 0
  br i1 %1533, label %do_free.i463, label %bucle_arc_release.exit475

do_free.i463:                                     ; preds = %do_release.i459
  %tidp.i464 = getelementptr i8, ptr %1531, i64 -8
  %tid.i465 = load i32, ptr %tidp.i464, align 4
  %1534 = add i32 %tid.i465, -1
  %1535 = icmp ult i32 %1534, 63
  br i1 %1535, label %lookup_desc.i467, label %skip_dtor.i466

lookup_desc.i467:                                 ; preds = %do_free.i463
  %idx.i468 = zext nneg i32 %tid.i465 to i64
  %slot.i469 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i468
  %desc.i470 = load ptr, ptr %slot.i469, align 8
  %1536 = icmp eq ptr %desc.i470, null
  br i1 %1536, label %skip_dtor.i466, label %read_dtor.i471

read_dtor.i471:                                   ; preds = %lookup_desc.i467
  %dtorp.i472 = getelementptr inbounds nuw i8, ptr %desc.i470, i64 16
  %dtor.i473 = load ptr, ptr %dtorp.i472, align 8
  %1537 = icmp eq ptr %dtor.i473, null
  br i1 %1537, label %skip_dtor.i466, label %call_dtor.i474

call_dtor.i474:                                   ; preds = %read_dtor.i471
  tail call void %dtor.i473(ptr nonnull %1531)
  br label %skip_dtor.i466

skip_dtor.i466:                                   ; preds = %call_dtor.i474, %read_dtor.i471, %lookup_desc.i467, %do_free.i463
  tail call void @bucle_pool_free(ptr %hdr.i460)
  br label %bucle_arc_release.exit475

bucle_arc_release.exit475:                        ; preds = %bucle_arc_release.exit458, %do_release.i459, %skip_dtor.i466
  %1538 = load ptr, ptr @__bucle.src.14.integer_vector, align 8
  %1539 = icmp eq ptr %1538, null
  br i1 %1539, label %bucle_arc_release.exit492, label %do_release.i476

do_release.i476:                                  ; preds = %bucle_arc_release.exit475
  %hdr.i477 = getelementptr i8, ptr %1538, i64 -16
  %rc.i478 = load i64, ptr %hdr.i477, align 4
  %rc1.i479 = add i64 %rc.i478, -1
  store i64 %rc1.i479, ptr %hdr.i477, align 4
  %1540 = icmp eq i64 %rc1.i479, 0
  br i1 %1540, label %do_free.i480, label %bucle_arc_release.exit492

do_free.i480:                                     ; preds = %do_release.i476
  %tidp.i481 = getelementptr i8, ptr %1538, i64 -8
  %tid.i482 = load i32, ptr %tidp.i481, align 4
  %1541 = add i32 %tid.i482, -1
  %1542 = icmp ult i32 %1541, 63
  br i1 %1542, label %lookup_desc.i484, label %skip_dtor.i483

lookup_desc.i484:                                 ; preds = %do_free.i480
  %idx.i485 = zext nneg i32 %tid.i482 to i64
  %slot.i486 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i485
  %desc.i487 = load ptr, ptr %slot.i486, align 8
  %1543 = icmp eq ptr %desc.i487, null
  br i1 %1543, label %skip_dtor.i483, label %read_dtor.i488

read_dtor.i488:                                   ; preds = %lookup_desc.i484
  %dtorp.i489 = getelementptr inbounds nuw i8, ptr %desc.i487, i64 16
  %dtor.i490 = load ptr, ptr %dtorp.i489, align 8
  %1544 = icmp eq ptr %dtor.i490, null
  br i1 %1544, label %skip_dtor.i483, label %call_dtor.i491

call_dtor.i491:                                   ; preds = %read_dtor.i488
  tail call void %dtor.i490(ptr nonnull %1538)
  br label %skip_dtor.i483

skip_dtor.i483:                                   ; preds = %call_dtor.i491, %read_dtor.i488, %lookup_desc.i484, %do_free.i480
  tail call void @bucle_pool_free(ptr %hdr.i477)
  br label %bucle_arc_release.exit492

bucle_arc_release.exit492:                        ; preds = %bucle_arc_release.exit475, %do_release.i476, %skip_dtor.i483
  %1545 = load ptr, ptr @__bucle.src.14.complex_vector, align 8
  %1546 = icmp eq ptr %1545, null
  br i1 %1546, label %bucle_arc_release.exit509, label %do_release.i493

do_release.i493:                                  ; preds = %bucle_arc_release.exit492
  %hdr.i494 = getelementptr i8, ptr %1545, i64 -16
  %rc.i495 = load i64, ptr %hdr.i494, align 4
  %rc1.i496 = add i64 %rc.i495, -1
  store i64 %rc1.i496, ptr %hdr.i494, align 4
  %1547 = icmp eq i64 %rc1.i496, 0
  br i1 %1547, label %do_free.i497, label %bucle_arc_release.exit509

do_free.i497:                                     ; preds = %do_release.i493
  %tidp.i498 = getelementptr i8, ptr %1545, i64 -8
  %tid.i499 = load i32, ptr %tidp.i498, align 4
  %1548 = add i32 %tid.i499, -1
  %1549 = icmp ult i32 %1548, 63
  br i1 %1549, label %lookup_desc.i501, label %skip_dtor.i500

lookup_desc.i501:                                 ; preds = %do_free.i497
  %idx.i502 = zext nneg i32 %tid.i499 to i64
  %slot.i503 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i502
  %desc.i504 = load ptr, ptr %slot.i503, align 8
  %1550 = icmp eq ptr %desc.i504, null
  br i1 %1550, label %skip_dtor.i500, label %read_dtor.i505

read_dtor.i505:                                   ; preds = %lookup_desc.i501
  %dtorp.i506 = getelementptr inbounds nuw i8, ptr %desc.i504, i64 16
  %dtor.i507 = load ptr, ptr %dtorp.i506, align 8
  %1551 = icmp eq ptr %dtor.i507, null
  br i1 %1551, label %skip_dtor.i500, label %call_dtor.i508

call_dtor.i508:                                   ; preds = %read_dtor.i505
  tail call void %dtor.i507(ptr nonnull %1545)
  br label %skip_dtor.i500

skip_dtor.i500:                                   ; preds = %call_dtor.i508, %read_dtor.i505, %lookup_desc.i501, %do_free.i497
  tail call void @bucle_pool_free(ptr %hdr.i494)
  br label %bucle_arc_release.exit509

bucle_arc_release.exit509:                        ; preds = %bucle_arc_release.exit492, %do_release.i493, %skip_dtor.i500
  %1552 = load ptr, ptr @__bucle.src.15.complex_product, align 8
  %1553 = icmp eq ptr %1552, null
  br i1 %1553, label %bucle_arc_release.exit526, label %do_release.i510

do_release.i510:                                  ; preds = %bucle_arc_release.exit509
  %hdr.i511 = getelementptr i8, ptr %1552, i64 -16
  %rc.i512 = load i64, ptr %hdr.i511, align 4
  %rc1.i513 = add i64 %rc.i512, -1
  store i64 %rc1.i513, ptr %hdr.i511, align 4
  %1554 = icmp eq i64 %rc1.i513, 0
  br i1 %1554, label %do_free.i514, label %bucle_arc_release.exit526

do_free.i514:                                     ; preds = %do_release.i510
  %tidp.i515 = getelementptr i8, ptr %1552, i64 -8
  %tid.i516 = load i32, ptr %tidp.i515, align 4
  %1555 = add i32 %tid.i516, -1
  %1556 = icmp ult i32 %1555, 63
  br i1 %1556, label %lookup_desc.i518, label %skip_dtor.i517

lookup_desc.i518:                                 ; preds = %do_free.i514
  %idx.i519 = zext nneg i32 %tid.i516 to i64
  %slot.i520 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i519
  %desc.i521 = load ptr, ptr %slot.i520, align 8
  %1557 = icmp eq ptr %desc.i521, null
  br i1 %1557, label %skip_dtor.i517, label %read_dtor.i522

read_dtor.i522:                                   ; preds = %lookup_desc.i518
  %dtorp.i523 = getelementptr inbounds nuw i8, ptr %desc.i521, i64 16
  %dtor.i524 = load ptr, ptr %dtorp.i523, align 8
  %1558 = icmp eq ptr %dtor.i524, null
  br i1 %1558, label %skip_dtor.i517, label %call_dtor.i525

call_dtor.i525:                                   ; preds = %read_dtor.i522
  tail call void %dtor.i524(ptr nonnull %1552)
  br label %skip_dtor.i517

skip_dtor.i517:                                   ; preds = %call_dtor.i525, %read_dtor.i522, %lookup_desc.i518, %do_free.i514
  tail call void @bucle_pool_free(ptr %hdr.i511)
  br label %bucle_arc_release.exit526

bucle_arc_release.exit526:                        ; preds = %bucle_arc_release.exit509, %do_release.i510, %skip_dtor.i517
  %1559 = load ptr, ptr @__bucle.src.13.mixed_product, align 8
  %1560 = icmp eq ptr %1559, null
  br i1 %1560, label %bucle_arc_release.exit543, label %do_release.i527

do_release.i527:                                  ; preds = %bucle_arc_release.exit526
  %hdr.i528 = getelementptr i8, ptr %1559, i64 -16
  %rc.i529 = load i64, ptr %hdr.i528, align 4
  %rc1.i530 = add i64 %rc.i529, -1
  store i64 %rc1.i530, ptr %hdr.i528, align 4
  %1561 = icmp eq i64 %rc1.i530, 0
  br i1 %1561, label %do_free.i531, label %bucle_arc_release.exit543

do_free.i531:                                     ; preds = %do_release.i527
  %tidp.i532 = getelementptr i8, ptr %1559, i64 -8
  %tid.i533 = load i32, ptr %tidp.i532, align 4
  %1562 = add i32 %tid.i533, -1
  %1563 = icmp ult i32 %1562, 63
  br i1 %1563, label %lookup_desc.i535, label %skip_dtor.i534

lookup_desc.i535:                                 ; preds = %do_free.i531
  %idx.i536 = zext nneg i32 %tid.i533 to i64
  %slot.i537 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i536
  %desc.i538 = load ptr, ptr %slot.i537, align 8
  %1564 = icmp eq ptr %desc.i538, null
  br i1 %1564, label %skip_dtor.i534, label %read_dtor.i539

read_dtor.i539:                                   ; preds = %lookup_desc.i535
  %dtorp.i540 = getelementptr inbounds nuw i8, ptr %desc.i538, i64 16
  %dtor.i541 = load ptr, ptr %dtorp.i540, align 8
  %1565 = icmp eq ptr %dtor.i541, null
  br i1 %1565, label %skip_dtor.i534, label %call_dtor.i542

call_dtor.i542:                                   ; preds = %read_dtor.i539
  tail call void %dtor.i541(ptr nonnull %1559)
  br label %skip_dtor.i534

skip_dtor.i534:                                   ; preds = %call_dtor.i542, %read_dtor.i539, %lookup_desc.i535, %do_free.i531
  tail call void @bucle_pool_free(ptr %hdr.i528)
  br label %bucle_arc_release.exit543

bucle_arc_release.exit543:                        ; preds = %bucle_arc_release.exit526, %do_release.i527, %skip_dtor.i534
  %1566 = load ptr, ptr @__bucle.src.5.added, align 8
  %1567 = icmp eq ptr %1566, null
  br i1 %1567, label %bucle_arc_release.exit560, label %do_release.i544

do_release.i544:                                  ; preds = %bucle_arc_release.exit543
  %hdr.i545 = getelementptr i8, ptr %1566, i64 -16
  %rc.i546 = load i64, ptr %hdr.i545, align 4
  %rc1.i547 = add i64 %rc.i546, -1
  store i64 %rc1.i547, ptr %hdr.i545, align 4
  %1568 = icmp eq i64 %rc1.i547, 0
  br i1 %1568, label %do_free.i548, label %bucle_arc_release.exit560

do_free.i548:                                     ; preds = %do_release.i544
  %tidp.i549 = getelementptr i8, ptr %1566, i64 -8
  %tid.i550 = load i32, ptr %tidp.i549, align 4
  %1569 = add i32 %tid.i550, -1
  %1570 = icmp ult i32 %1569, 63
  br i1 %1570, label %lookup_desc.i552, label %skip_dtor.i551

lookup_desc.i552:                                 ; preds = %do_free.i548
  %idx.i553 = zext nneg i32 %tid.i550 to i64
  %slot.i554 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i553
  %desc.i555 = load ptr, ptr %slot.i554, align 8
  %1571 = icmp eq ptr %desc.i555, null
  br i1 %1571, label %skip_dtor.i551, label %read_dtor.i556

read_dtor.i556:                                   ; preds = %lookup_desc.i552
  %dtorp.i557 = getelementptr inbounds nuw i8, ptr %desc.i555, i64 16
  %dtor.i558 = load ptr, ptr %dtorp.i557, align 8
  %1572 = icmp eq ptr %dtor.i558, null
  br i1 %1572, label %skip_dtor.i551, label %call_dtor.i559

call_dtor.i559:                                   ; preds = %read_dtor.i556
  tail call void %dtor.i558(ptr nonnull %1566)
  br label %skip_dtor.i551

skip_dtor.i551:                                   ; preds = %call_dtor.i559, %read_dtor.i556, %lookup_desc.i552, %do_free.i548
  tail call void @bucle_pool_free(ptr %hdr.i545)
  br label %bucle_arc_release.exit560

bucle_arc_release.exit560:                        ; preds = %bucle_arc_release.exit543, %do_release.i544, %skip_dtor.i551
  %1573 = load ptr, ptr @__bucle.src.10.subtracted, align 8
  %1574 = icmp eq ptr %1573, null
  br i1 %1574, label %bucle_arc_release.exit577, label %do_release.i561

do_release.i561:                                  ; preds = %bucle_arc_release.exit560
  %hdr.i562 = getelementptr i8, ptr %1573, i64 -16
  %rc.i563 = load i64, ptr %hdr.i562, align 4
  %rc1.i564 = add i64 %rc.i563, -1
  store i64 %rc1.i564, ptr %hdr.i562, align 4
  %1575 = icmp eq i64 %rc1.i564, 0
  br i1 %1575, label %do_free.i565, label %bucle_arc_release.exit577

do_free.i565:                                     ; preds = %do_release.i561
  %tidp.i566 = getelementptr i8, ptr %1573, i64 -8
  %tid.i567 = load i32, ptr %tidp.i566, align 4
  %1576 = add i32 %tid.i567, -1
  %1577 = icmp ult i32 %1576, 63
  br i1 %1577, label %lookup_desc.i569, label %skip_dtor.i568

lookup_desc.i569:                                 ; preds = %do_free.i565
  %idx.i570 = zext nneg i32 %tid.i567 to i64
  %slot.i571 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i570
  %desc.i572 = load ptr, ptr %slot.i571, align 8
  %1578 = icmp eq ptr %desc.i572, null
  br i1 %1578, label %skip_dtor.i568, label %read_dtor.i573

read_dtor.i573:                                   ; preds = %lookup_desc.i569
  %dtorp.i574 = getelementptr inbounds nuw i8, ptr %desc.i572, i64 16
  %dtor.i575 = load ptr, ptr %dtorp.i574, align 8
  %1579 = icmp eq ptr %dtor.i575, null
  br i1 %1579, label %skip_dtor.i568, label %call_dtor.i576

call_dtor.i576:                                   ; preds = %read_dtor.i573
  tail call void %dtor.i575(ptr nonnull %1573)
  br label %skip_dtor.i568

skip_dtor.i568:                                   ; preds = %call_dtor.i576, %read_dtor.i573, %lookup_desc.i569, %do_free.i565
  tail call void @bucle_pool_free(ptr %hdr.i562)
  br label %bucle_arc_release.exit577

bucle_arc_release.exit577:                        ; preds = %bucle_arc_release.exit560, %do_release.i561, %skip_dtor.i568
  %1580 = load ptr, ptr @__bucle.src.10.multiplied, align 8
  %1581 = icmp eq ptr %1580, null
  br i1 %1581, label %bucle_arc_release.exit594, label %do_release.i578

do_release.i578:                                  ; preds = %bucle_arc_release.exit577
  %hdr.i579 = getelementptr i8, ptr %1580, i64 -16
  %rc.i580 = load i64, ptr %hdr.i579, align 4
  %rc1.i581 = add i64 %rc.i580, -1
  store i64 %rc1.i581, ptr %hdr.i579, align 4
  %1582 = icmp eq i64 %rc1.i581, 0
  br i1 %1582, label %do_free.i582, label %bucle_arc_release.exit594

do_free.i582:                                     ; preds = %do_release.i578
  %tidp.i583 = getelementptr i8, ptr %1580, i64 -8
  %tid.i584 = load i32, ptr %tidp.i583, align 4
  %1583 = add i32 %tid.i584, -1
  %1584 = icmp ult i32 %1583, 63
  br i1 %1584, label %lookup_desc.i586, label %skip_dtor.i585

lookup_desc.i586:                                 ; preds = %do_free.i582
  %idx.i587 = zext nneg i32 %tid.i584 to i64
  %slot.i588 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i587
  %desc.i589 = load ptr, ptr %slot.i588, align 8
  %1585 = icmp eq ptr %desc.i589, null
  br i1 %1585, label %skip_dtor.i585, label %read_dtor.i590

read_dtor.i590:                                   ; preds = %lookup_desc.i586
  %dtorp.i591 = getelementptr inbounds nuw i8, ptr %desc.i589, i64 16
  %dtor.i592 = load ptr, ptr %dtorp.i591, align 8
  %1586 = icmp eq ptr %dtor.i592, null
  br i1 %1586, label %skip_dtor.i585, label %call_dtor.i593

call_dtor.i593:                                   ; preds = %read_dtor.i590
  tail call void %dtor.i592(ptr nonnull %1580)
  br label %skip_dtor.i585

skip_dtor.i585:                                   ; preds = %call_dtor.i593, %read_dtor.i590, %lookup_desc.i586, %do_free.i582
  tail call void @bucle_pool_free(ptr %hdr.i579)
  br label %bucle_arc_release.exit594

bucle_arc_release.exit594:                        ; preds = %bucle_arc_release.exit577, %do_release.i578, %skip_dtor.i585
  %1587 = load ptr, ptr @__bucle.src.6.scaled, align 8
  %1588 = icmp eq ptr %1587, null
  br i1 %1588, label %bucle_arc_release.exit611, label %do_release.i595

do_release.i595:                                  ; preds = %bucle_arc_release.exit594
  %hdr.i596 = getelementptr i8, ptr %1587, i64 -16
  %rc.i597 = load i64, ptr %hdr.i596, align 4
  %rc1.i598 = add i64 %rc.i597, -1
  store i64 %rc1.i598, ptr %hdr.i596, align 4
  %1589 = icmp eq i64 %rc1.i598, 0
  br i1 %1589, label %do_free.i599, label %bucle_arc_release.exit611

do_free.i599:                                     ; preds = %do_release.i595
  %tidp.i600 = getelementptr i8, ptr %1587, i64 -8
  %tid.i601 = load i32, ptr %tidp.i600, align 4
  %1590 = add i32 %tid.i601, -1
  %1591 = icmp ult i32 %1590, 63
  br i1 %1591, label %lookup_desc.i603, label %skip_dtor.i602

lookup_desc.i603:                                 ; preds = %do_free.i599
  %idx.i604 = zext nneg i32 %tid.i601 to i64
  %slot.i605 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i604
  %desc.i606 = load ptr, ptr %slot.i605, align 8
  %1592 = icmp eq ptr %desc.i606, null
  br i1 %1592, label %skip_dtor.i602, label %read_dtor.i607

read_dtor.i607:                                   ; preds = %lookup_desc.i603
  %dtorp.i608 = getelementptr inbounds nuw i8, ptr %desc.i606, i64 16
  %dtor.i609 = load ptr, ptr %dtorp.i608, align 8
  %1593 = icmp eq ptr %dtor.i609, null
  br i1 %1593, label %skip_dtor.i602, label %call_dtor.i610

call_dtor.i610:                                   ; preds = %read_dtor.i607
  tail call void %dtor.i609(ptr nonnull %1587)
  br label %skip_dtor.i602

skip_dtor.i602:                                   ; preds = %call_dtor.i610, %read_dtor.i607, %lookup_desc.i603, %do_free.i599
  tail call void @bucle_pool_free(ptr %hdr.i596)
  br label %bucle_arc_release.exit611

bucle_arc_release.exit611:                        ; preds = %bucle_arc_release.exit594, %do_release.i595, %skip_dtor.i602
  %1594 = load ptr, ptr @__bucle.src.7.divided, align 8
  %1595 = icmp eq ptr %1594, null
  br i1 %1595, label %bucle_arc_release.exit628, label %do_release.i612

do_release.i612:                                  ; preds = %bucle_arc_release.exit611
  %hdr.i613 = getelementptr i8, ptr %1594, i64 -16
  %rc.i614 = load i64, ptr %hdr.i613, align 4
  %rc1.i615 = add i64 %rc.i614, -1
  store i64 %rc1.i615, ptr %hdr.i613, align 4
  %1596 = icmp eq i64 %rc1.i615, 0
  br i1 %1596, label %do_free.i616, label %bucle_arc_release.exit628

do_free.i616:                                     ; preds = %do_release.i612
  %tidp.i617 = getelementptr i8, ptr %1594, i64 -8
  %tid.i618 = load i32, ptr %tidp.i617, align 4
  %1597 = add i32 %tid.i618, -1
  %1598 = icmp ult i32 %1597, 63
  br i1 %1598, label %lookup_desc.i620, label %skip_dtor.i619

lookup_desc.i620:                                 ; preds = %do_free.i616
  %idx.i621 = zext nneg i32 %tid.i618 to i64
  %slot.i622 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i621
  %desc.i623 = load ptr, ptr %slot.i622, align 8
  %1599 = icmp eq ptr %desc.i623, null
  br i1 %1599, label %skip_dtor.i619, label %read_dtor.i624

read_dtor.i624:                                   ; preds = %lookup_desc.i620
  %dtorp.i625 = getelementptr inbounds nuw i8, ptr %desc.i623, i64 16
  %dtor.i626 = load ptr, ptr %dtorp.i625, align 8
  %1600 = icmp eq ptr %dtor.i626, null
  br i1 %1600, label %skip_dtor.i619, label %call_dtor.i627

call_dtor.i627:                                   ; preds = %read_dtor.i624
  tail call void %dtor.i626(ptr nonnull %1594)
  br label %skip_dtor.i619

skip_dtor.i619:                                   ; preds = %call_dtor.i627, %read_dtor.i624, %lookup_desc.i620, %do_free.i616
  tail call void @bucle_pool_free(ptr %hdr.i613)
  br label %bucle_arc_release.exit628

bucle_arc_release.exit628:                        ; preds = %bucle_arc_release.exit611, %do_release.i612, %skip_dtor.i619
  %1601 = load ptr, ptr @__bucle.src.10.transposed, align 8
  %1602 = icmp eq ptr %1601, null
  br i1 %1602, label %bucle_arc_release.exit645, label %do_release.i629

do_release.i629:                                  ; preds = %bucle_arc_release.exit628
  %hdr.i630 = getelementptr i8, ptr %1601, i64 -16
  %rc.i631 = load i64, ptr %hdr.i630, align 4
  %rc1.i632 = add i64 %rc.i631, -1
  store i64 %rc1.i632, ptr %hdr.i630, align 4
  %1603 = icmp eq i64 %rc1.i632, 0
  br i1 %1603, label %do_free.i633, label %bucle_arc_release.exit645

do_free.i633:                                     ; preds = %do_release.i629
  %tidp.i634 = getelementptr i8, ptr %1601, i64 -8
  %tid.i635 = load i32, ptr %tidp.i634, align 4
  %1604 = add i32 %tid.i635, -1
  %1605 = icmp ult i32 %1604, 63
  br i1 %1605, label %lookup_desc.i637, label %skip_dtor.i636

lookup_desc.i637:                                 ; preds = %do_free.i633
  %idx.i638 = zext nneg i32 %tid.i635 to i64
  %slot.i639 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i638
  %desc.i640 = load ptr, ptr %slot.i639, align 8
  %1606 = icmp eq ptr %desc.i640, null
  br i1 %1606, label %skip_dtor.i636, label %read_dtor.i641

read_dtor.i641:                                   ; preds = %lookup_desc.i637
  %dtorp.i642 = getelementptr inbounds nuw i8, ptr %desc.i640, i64 16
  %dtor.i643 = load ptr, ptr %dtorp.i642, align 8
  %1607 = icmp eq ptr %dtor.i643, null
  br i1 %1607, label %skip_dtor.i636, label %call_dtor.i644

call_dtor.i644:                                   ; preds = %read_dtor.i641
  tail call void %dtor.i643(ptr nonnull %1601)
  br label %skip_dtor.i636

skip_dtor.i636:                                   ; preds = %call_dtor.i644, %read_dtor.i641, %lookup_desc.i637, %do_free.i633
  tail call void @bucle_pool_free(ptr %hdr.i630)
  br label %bucle_arc_release.exit645

bucle_arc_release.exit645:                        ; preds = %bucle_arc_release.exit628, %do_release.i629, %skip_dtor.i636
  %1608 = load ptr, ptr @__bucle.src.9.adjointed, align 8
  %1609 = icmp eq ptr %1608, null
  br i1 %1609, label %bucle_arc_release.exit662, label %do_release.i646

do_release.i646:                                  ; preds = %bucle_arc_release.exit645
  %hdr.i647 = getelementptr i8, ptr %1608, i64 -16
  %rc.i648 = load i64, ptr %hdr.i647, align 4
  %rc1.i649 = add i64 %rc.i648, -1
  store i64 %rc1.i649, ptr %hdr.i647, align 4
  %1610 = icmp eq i64 %rc1.i649, 0
  br i1 %1610, label %do_free.i650, label %bucle_arc_release.exit662

do_free.i650:                                     ; preds = %do_release.i646
  %tidp.i651 = getelementptr i8, ptr %1608, i64 -8
  %tid.i652 = load i32, ptr %tidp.i651, align 4
  %1611 = add i32 %tid.i652, -1
  %1612 = icmp ult i32 %1611, 63
  br i1 %1612, label %lookup_desc.i654, label %skip_dtor.i653

lookup_desc.i654:                                 ; preds = %do_free.i650
  %idx.i655 = zext nneg i32 %tid.i652 to i64
  %slot.i656 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i655
  %desc.i657 = load ptr, ptr %slot.i656, align 8
  %1613 = icmp eq ptr %desc.i657, null
  br i1 %1613, label %skip_dtor.i653, label %read_dtor.i658

read_dtor.i658:                                   ; preds = %lookup_desc.i654
  %dtorp.i659 = getelementptr inbounds nuw i8, ptr %desc.i657, i64 16
  %dtor.i660 = load ptr, ptr %dtorp.i659, align 8
  %1614 = icmp eq ptr %dtor.i660, null
  br i1 %1614, label %skip_dtor.i653, label %call_dtor.i661

call_dtor.i661:                                   ; preds = %read_dtor.i658
  tail call void %dtor.i660(ptr nonnull %1608)
  br label %skip_dtor.i653

skip_dtor.i653:                                   ; preds = %call_dtor.i661, %read_dtor.i658, %lookup_desc.i654, %do_free.i650
  tail call void @bucle_pool_free(ptr %hdr.i647)
  br label %bucle_arc_release.exit662

bucle_arc_release.exit662:                        ; preds = %bucle_arc_release.exit645, %do_release.i646, %skip_dtor.i653
  %1615 = load ptr, ptr @__bucle.src.12.product_into, align 8
  %1616 = icmp eq ptr %1615, null
  br i1 %1616, label %bucle_arc_release.exit679, label %do_release.i663

do_release.i663:                                  ; preds = %bucle_arc_release.exit662
  %hdr.i664 = getelementptr i8, ptr %1615, i64 -16
  %rc.i665 = load i64, ptr %hdr.i664, align 4
  %rc1.i666 = add i64 %rc.i665, -1
  store i64 %rc1.i666, ptr %hdr.i664, align 4
  %1617 = icmp eq i64 %rc1.i666, 0
  br i1 %1617, label %do_free.i667, label %bucle_arc_release.exit679

do_free.i667:                                     ; preds = %do_release.i663
  %tidp.i668 = getelementptr i8, ptr %1615, i64 -8
  %tid.i669 = load i32, ptr %tidp.i668, align 4
  %1618 = add i32 %tid.i669, -1
  %1619 = icmp ult i32 %1618, 63
  br i1 %1619, label %lookup_desc.i671, label %skip_dtor.i670

lookup_desc.i671:                                 ; preds = %do_free.i667
  %idx.i672 = zext nneg i32 %tid.i669 to i64
  %slot.i673 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i672
  %desc.i674 = load ptr, ptr %slot.i673, align 8
  %1620 = icmp eq ptr %desc.i674, null
  br i1 %1620, label %skip_dtor.i670, label %read_dtor.i675

read_dtor.i675:                                   ; preds = %lookup_desc.i671
  %dtorp.i676 = getelementptr inbounds nuw i8, ptr %desc.i674, i64 16
  %dtor.i677 = load ptr, ptr %dtorp.i676, align 8
  %1621 = icmp eq ptr %dtor.i677, null
  br i1 %1621, label %skip_dtor.i670, label %call_dtor.i678

call_dtor.i678:                                   ; preds = %read_dtor.i675
  tail call void %dtor.i677(ptr nonnull %1615)
  br label %skip_dtor.i670

skip_dtor.i670:                                   ; preds = %call_dtor.i678, %read_dtor.i675, %lookup_desc.i671, %do_free.i667
  tail call void @bucle_pool_free(ptr %hdr.i664)
  br label %bucle_arc_release.exit679

bucle_arc_release.exit679:                        ; preds = %bucle_arc_release.exit662, %do_release.i663, %skip_dtor.i670
  %1622 = load ptr, ptr @__bucle.src.14.transpose_into, align 8
  %1623 = icmp eq ptr %1622, null
  br i1 %1623, label %bucle_arc_release.exit696, label %do_release.i680

do_release.i680:                                  ; preds = %bucle_arc_release.exit679
  %hdr.i681 = getelementptr i8, ptr %1622, i64 -16
  %rc.i682 = load i64, ptr %hdr.i681, align 4
  %rc1.i683 = add i64 %rc.i682, -1
  store i64 %rc1.i683, ptr %hdr.i681, align 4
  %1624 = icmp eq i64 %rc1.i683, 0
  br i1 %1624, label %do_free.i684, label %bucle_arc_release.exit696

do_free.i684:                                     ; preds = %do_release.i680
  %tidp.i685 = getelementptr i8, ptr %1622, i64 -8
  %tid.i686 = load i32, ptr %tidp.i685, align 4
  %1625 = add i32 %tid.i686, -1
  %1626 = icmp ult i32 %1625, 63
  br i1 %1626, label %lookup_desc.i688, label %skip_dtor.i687

lookup_desc.i688:                                 ; preds = %do_free.i684
  %idx.i689 = zext nneg i32 %tid.i686 to i64
  %slot.i690 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i689
  %desc.i691 = load ptr, ptr %slot.i690, align 8
  %1627 = icmp eq ptr %desc.i691, null
  br i1 %1627, label %skip_dtor.i687, label %read_dtor.i692

read_dtor.i692:                                   ; preds = %lookup_desc.i688
  %dtorp.i693 = getelementptr inbounds nuw i8, ptr %desc.i691, i64 16
  %dtor.i694 = load ptr, ptr %dtorp.i693, align 8
  %1628 = icmp eq ptr %dtor.i694, null
  br i1 %1628, label %skip_dtor.i687, label %call_dtor.i695

call_dtor.i695:                                   ; preds = %read_dtor.i692
  tail call void %dtor.i694(ptr nonnull %1622)
  br label %skip_dtor.i687

skip_dtor.i687:                                   ; preds = %call_dtor.i695, %read_dtor.i692, %lookup_desc.i688, %do_free.i684
  tail call void @bucle_pool_free(ptr %hdr.i681)
  br label %bucle_arc_release.exit696

bucle_arc_release.exit696:                        ; preds = %bucle_arc_release.exit679, %do_release.i680, %skip_dtor.i687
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

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smax.i64(i64, i64) #3

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #4

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @buchar_linalg_extent_error(ptr noundef %0, ptr noundef %1, i64 noundef %2, i64 noundef %3) local_unnamed_addr #5 {
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.194, ptr noundef nonnull @.str.2.192) #31
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.194, ptr noundef %0) #31
  %7 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.194, ptr noundef nonnull @.str.17) #31
  %8 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.194, ptr noundef %1) #31
  %9 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.194, ptr noundef nonnull @.str.18) #31
  %10 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.151, i64 noundef %3) #31
  %11 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.194, ptr noundef nonnull @.str.19) #31
  %12 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.151, i64 noundef %2) #31
  %putchar = tail call i32 @putchar(i32 10)
  tail call void @exit(i32 noundef 1) #33
  unreachable
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_linalg_require_no_overlap(ptr noundef %0, ptr noundef %1, i64 noundef %2, i64 noundef %3, ptr noundef %4, i64 noundef %5, i64 noundef %6, i64 noundef %7) local_unnamed_addr #6 {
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
  %30 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.194, ptr noundef nonnull @.str.2.192) #31
  %31 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.194, ptr noundef %0) #31
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #33
  unreachable

32:                                               ; preds = %22, %23
  %33 = add nuw nsw i64 %19, 1
  %34 = icmp eq i64 %33, %3
  br i1 %34, label %.loopexit, label %18, !llvm.loop !152

.loopexit:                                        ; preds = %32, %8
  ret void
}

; Function Attrs: nofree noreturn nounwind uwtable
define dso_local void @buchar_linalg_status_error(ptr noundef %0, i32 noundef %1, i64 noundef %2) local_unnamed_addr #7 {
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.194, ptr noundef nonnull @.str.2.192) #31
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.194, ptr noundef %0) #31
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.194, ptr noundef nonnull @.str.17) #31
  switch i32 %1, label %19 [
    i32 1, label %7
    i32 2, label %9
    i32 3, label %11
    i32 4, label %13
    i32 5, label %15
    i32 6, label %17
  ]

7:                                                ; preds = %3
  %8 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.194, ptr noundef nonnull @.str.22) #31
  br label %23

9:                                                ; preds = %3
  %10 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.194, ptr noundef nonnull @.str.23) #31
  br label %23

11:                                               ; preds = %3
  %12 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.194, ptr noundef nonnull @.str.24) #31
  br label %23

13:                                               ; preds = %3
  %14 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.194, ptr noundef nonnull @.str.25) #31
  br label %23

15:                                               ; preds = %3
  %16 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.194, ptr noundef nonnull @.str.26) #31
  br label %23

17:                                               ; preds = %3
  %18 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.194, ptr noundef nonnull @.str.27) #31
  br label %23

19:                                               ; preds = %3
  %20 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.194, ptr noundef nonnull @.str.28) #31
  %21 = sext i32 %1 to i64
  %22 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.151, i64 noundef %21) #31
  br label %23

23:                                               ; preds = %19, %17, %15, %13, %11, %9, %7
  %24 = icmp sgt i64 %2, -1
  br i1 %24, label %25, label %28

25:                                               ; preds = %23
  %26 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.194, ptr noundef nonnull @.str.29) #31
  %27 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.151, i64 noundef %2) #31
  br label %28

28:                                               ; preds = %25, %23
  %putchar = tail call i32 @putchar(i32 10)
  tail call void @exit(i32 noundef 1) #33
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @buchar_sparse_index_error(i64 noundef %0, i64 noundef %1) local_unnamed_addr #5 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.194, ptr noundef nonnull @.str.30) #31
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.151, i64 noundef %0) #31
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.194, ptr noundef nonnull @.str.31) #31
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.151, i64 noundef %1) #31
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.205)
  tail call void @exit(i32 noundef 1) #33
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @buchar_sparse_coord_error() local_unnamed_addr #5 {
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.206)
  tail call void @exit(i32 noundef 1) #33
  unreachable
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_complex_noeol(double noundef %0, double noundef %1) local_unnamed_addr #6 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %0) #31
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %1) #31
  %putchar = tail call i32 @putchar(i32 105)
  ret void
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.fabs.f64(double) #3

; Function Attrs: nounwind uwtable
define internal void @buchar_dynarray_arc_destructor(ptr noundef readonly %0) #8 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %3 = load ptr, ptr %2, align 8, !tbaa !112
  %4 = load ptr, ptr %0, align 8, !tbaa !112
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %6 = load i64, ptr %5, align 8, !tbaa !113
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
  %18 = load i64, ptr %17, align 8, !tbaa !113
  %19 = mul i64 %18, %16
  %20 = getelementptr inbounds nuw i8, ptr %17, i64 8
  %21 = load i64, ptr %20, align 8, !tbaa !113
  %22 = mul i64 %19, %21
  %23 = getelementptr inbounds nuw i8, ptr %17, i64 16
  %24 = load i64, ptr %23, align 8, !tbaa !113
  %25 = mul i64 %22, %24
  %26 = getelementptr inbounds nuw i8, ptr %17, i64 24
  %27 = load i64, ptr %26, align 8, !tbaa !113
  %28 = mul i64 %25, %27
  %29 = getelementptr inbounds nuw i8, ptr %17, i64 32
  %30 = load i64, ptr %29, align 8, !tbaa !113
  %31 = mul i64 %28, %30
  %32 = getelementptr inbounds nuw i8, ptr %17, i64 40
  %33 = load i64, ptr %32, align 8, !tbaa !113
  %34 = mul i64 %31, %33
  %35 = getelementptr inbounds nuw i8, ptr %17, i64 48
  %36 = load i64, ptr %35, align 8, !tbaa !113
  %37 = mul i64 %34, %36
  %38 = getelementptr inbounds nuw i8, ptr %17, i64 56
  %39 = load i64, ptr %38, align 8, !tbaa !113
  %40 = mul i64 %37, %39
  %41 = add nuw nsw i64 %15, 8
  %42 = icmp eq i64 %41, %13
  br i1 %42, label %43, label %14, !llvm.loop !165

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
  %54 = load i64, ptr %53, align 8, !tbaa !113
  %55 = mul i64 %54, %51
  %56 = add nuw nsw i64 %50, 1
  %57 = add nuw nsw i64 %52, 1
  %58 = icmp eq i64 %57, %10
  br i1 %58, label %.loopexit, label %49, !llvm.loop !166

.loopexit:                                        ; preds = %49, %43, %1
  %59 = phi i64 [ 1, %1 ], [ %40, %43 ], [ %55, %49 ]
  %60 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %61 = load i64, ptr %60, align 8, !tbaa !113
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
  %.pre = load ptr, ptr %0, align 8, !tbaa !112
  %.pre8 = load i64, ptr %5, align 8, !tbaa !113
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
declare void @llvm.assume(i1 noundef) #9

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare ptr @llvm.ptrmask.p0.i64(ptr, i64) #3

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

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable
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
  %15 = tail call ptr @calloc(i64 noundef 1, i64 noundef range(i64 273, 0) %14) #32
  %16 = icmp eq ptr %15, null
  br i1 %16, label %common.ret, label %17

17:                                               ; preds = %13
  %18 = getelementptr inbounds nuw i8, ptr %15, i64 8
  store i64 5498700876338124098, ptr %18, align 8, !tbaa !63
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
define dso_local nonnull ptr @buchar_dynarray_new_shaped(i64 noundef %0, i64 noundef %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #11 {
  %4 = icmp sgt i64 %0, 0
  br i1 %4, label %.preheader15, label %.loopexit14

5:                                                ; preds = %20
  %6 = icmp eq i32 %15, 0
  br i1 %6, label %36, label %.loopexit14

.preheader:                                       ; preds = %32, %34
  %7 = phi i64 [ %35, %34 ], [ %33, %32 ]
  %8 = getelementptr inbounds nuw i64, ptr %2, i64 %7
  %9 = load i64, ptr %8, align 8, !tbaa !51
  %10 = icmp sgt i64 %9, -1
  br i1 %10, label %12, label %.loopexit12

.loopexit12:                                      ; preds = %.preheader15, %.preheader
  %11 = phi i64 [ %9, %.preheader ], [ %28, %.preheader15 ]
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.46, i64 noundef %11) #31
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.46) #31
  unreachable

20:                                               ; preds = %.loopexit13
  %21 = extractvalue { i64, i1 } %17, 0
  %22 = add nuw nsw i64 %14, 1
  %23 = icmp eq i64 %22, %0
  br i1 %23, label %5, label %.preheader15, !llvm.loop !167

.preheader15:                                     ; preds = %3, %20
  %24 = phi i64 [ %21, %20 ], [ 1, %3 ]
  %25 = phi i64 [ %22, %20 ], [ 0, %3 ]
  %26 = phi i32 [ %15, %20 ], [ 0, %3 ]
  %27 = getelementptr inbounds nuw i64, ptr %2, i64 %25
  %28 = load i64, ptr %27, align 8, !tbaa !51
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
  br i1 %.not.not.not, label %.loopexit14, label %.preheader, !llvm.loop !168

36:                                               ; preds = %5
  %37 = icmp slt i64 %21, 0
  br i1 %37, label %38, label %.loopexit14

38:                                               ; preds = %36
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.46, i64 noundef %21) #31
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
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.46, i64 noundef %39) #31
  unreachable

45:                                               ; preds = %.loopexit14, %41
  %46 = mul i64 %39, %1
  %47 = tail call i64 @llvm.umax.i64(i64 %46, i64 1)
  %48 = shl i64 %0, 3
  %49 = sub i64 9223372036854775736, %48
  %50 = icmp ugt i64 %47, %49
  br i1 %50, label %51, label %52

51:                                               ; preds = %45
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.46, i64 noundef %39) #31
  unreachable

52:                                               ; preds = %45
  %53 = load i32, ptr @kBucharDynArrayTypeId, align 4, !tbaa !33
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
  store i32 %count.i.i, ptr @kBucharDynArrayTypeId, align 4, !tbaa !33
  br label %59

59:                                               ; preds = %bucle_arc_register_type.exit.i, %52
  %60 = phi i32 [ %53, %52 ], [ %count.i.i, %bucle_arc_register_type.exit.i ]
  %61 = icmp sgt i64 %47, %49
  br i1 %61, label %62, label %63

62:                                               ; preds = %59
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.46, i64 noundef range(i64 1, 0) %47) #31
  unreachable

63:                                               ; preds = %59
  %64 = add i64 %48, 71
  %65 = add i64 %64, %47
  %66 = icmp slt i64 %65, 0
  br i1 %66, label %67, label %68

67:                                               ; preds = %63
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.46, i64 noundef %65) #31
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
  %82 = tail call ptr @calloc(i64 noundef 1, i64 noundef range(i64 273, 0) %81) #32
  %83 = icmp eq ptr %82, null
  br i1 %83, label %bucle_arc_alloc_zeroed.exit.thread.i, label %84

84:                                               ; preds = %80
  %85 = getelementptr inbounds nuw i8, ptr %82, i64 8
  store i64 5498700876338124098, ptr %85, align 8, !tbaa !63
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.46) #31
  unreachable

dynarray_alloc.exit:                              ; preds = %bucle_arc_alloc_zeroed.exit.i
  %90 = getelementptr i8, ptr %87, i64 24
  store i64 %0, ptr %90, align 8, !tbaa !113
  %91 = getelementptr i8, ptr %87, i64 40
  store i64 %1, ptr %91, align 8, !tbaa !113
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
  %101 = load <2 x i64>, ptr %99, align 8, !tbaa !51
  %102 = load <2 x i64>, ptr %100, align 8, !tbaa !51
  %103 = getelementptr inbounds nuw i64, ptr %93, i64 %98
  %104 = getelementptr inbounds nuw i8, ptr %103, i64 16
  store <2 x i64> %101, ptr %103, align 8, !tbaa !113
  store <2 x i64> %102, ptr %104, align 8, !tbaa !113
  %105 = add nuw nsw i64 %98, 4
  %106 = icmp eq i64 %105, %96
  br i1 %106, label %107, label %97, !llvm.loop !170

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
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 8 %scevgep, ptr align 8 %scevgep78, i64 %112, i1 false), !tbaa !172
  %.pre = load i64, ptr %90, align 8, !tbaa !113
  %.pre79 = shl i64 %.pre, 3
  br label %.loopexit

.loopexit:                                        ; preds = %.loopexit.loopexit, %107, %dynarray_alloc.exit
  %.pre-phi = phi i64 [ %.pre79, %.loopexit.loopexit ], [ %48, %107 ], [ %48, %dynarray_alloc.exit ]
  %113 = getelementptr i8, ptr %payload.i.i, i64 %.pre-phi
  %114 = getelementptr i8, ptr %113, i64 71
  %115 = tail call align 32 ptr @llvm.ptrmask.p0.i64(ptr readonly %114, i64 -32)
  store ptr %115, ptr %payload.i.i, align 8, !tbaa !112
  %116 = getelementptr i8, ptr %87, i64 32
  store i64 %39, ptr %116, align 8, !tbaa !113
  ret ptr %payload.i.i
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare { i64, i1 } @llvm.smul.with.overflow.i64(i64, i64) #3

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare { i64, i1 } @llvm.umul.with.overflow.i64(i64, i64) #3

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umax.i64(i64, i64) #3

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @buchar_dynarray_dimension(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #13 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %4 = getelementptr inbounds i64, ptr %3, i64 %1
  %5 = load i64, ptr %4, align 8, !tbaa !113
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
define internal fastcc void @buchar_dynarray_oob(i64 noundef %0, i64 noundef %1) unnamed_addr #5 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.194, ptr noundef nonnull @.str.2.48) #31
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.151, i64 noundef %0) #31
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.194, ptr noundef nonnull @.str.3.49) #31
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.151, i64 noundef %1) #31
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.207)
  tail call void @exit(i32 noundef 1) #33
  unreachable
}

; Function Attrs: nofree nounwind uwtable
define dso_local ptr @buchar_dynarray_addr1(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #6 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %4 = icmp sgt i64 %1, -1
  %5 = load i64, ptr %3, align 8, !tbaa !113
  %6 = icmp slt i64 %1, %5
  %7 = select i1 %4, i1 %6, i1 false
  br i1 %7, label %9, label %8

8:                                                ; preds = %2
  tail call fastcc void @buchar_dynarray_oob(i64 noundef %1, i64 noundef %5)
  unreachable

9:                                                ; preds = %2
  %10 = load ptr, ptr %0, align 8, !tbaa !112
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %12 = load i64, ptr %11, align 8, !tbaa !113
  %13 = mul i64 %12, %1
  %14 = getelementptr inbounds i8, ptr %10, i64 %13
  ret ptr %14
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local ptr @buchar_dynarray_flat_addr(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #13 {
  %3 = load ptr, ptr %0, align 8, !tbaa !112
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %5 = load i64, ptr %4, align 8, !tbaa !113
  %6 = mul i64 %5, %1
  %7 = getelementptr inbounds i8, ptr %3, i64 %6
  ret ptr %7
}

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias ptr @bucle_arc_alloc(i32 noundef %0) local_unnamed_addr #12 {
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
  %hdr = tail call ptr @bucle_pool_malloc(i64 %total)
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
define internal void @buchar_sparsearray_arc_destructor(ptr noundef readonly captures(none) %0) #20 {
  %2 = load ptr, ptr %0, align 8, !tbaa !53
  tail call void @bucle_pool_free(ptr noundef %2)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load ptr, ptr %3, align 8, !tbaa !66
  tail call void @bucle_pool_free(ptr noundef %4)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %6 = load ptr, ptr %5, align 8, !tbaa !46
  tail call void @bucle_pool_free(ptr noundef %6)
  ret void
}

; Function Attrs: mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define internal void @buchar_sparsematrix_arc_destructor(ptr noundef readonly captures(none) %0) #20 {
  %2 = load ptr, ptr %0, align 8, !tbaa !54
  tail call void @bucle_pool_free(ptr noundef %2)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load ptr, ptr %3, align 8, !tbaa !72
  tail call void @bucle_pool_free(ptr noundef %4)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %6 = load ptr, ptr %5, align 8, !tbaa !73
  tail call void @bucle_pool_free(ptr noundef %6)
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local nonnull ptr @buchar_sparsearray_new(i64 noundef %0, i64 noundef %1) local_unnamed_addr #11 {
  %3 = load i32, ptr @kBucharSparseArrayTypeId, align 4, !tbaa !33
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
  store i32 %count.i4.pre, ptr @kBucharSparseArrayTypeId, align 4, !tbaa !33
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
  %hdr.i = tail call ptr @bucle_pool_malloc(i64 %total.i)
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.80) #31
  unreachable

19:                                               ; preds = %bucle_arc_alloc.exit
  %20 = icmp slt i64 %0, 0
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %payload.i, i8 0, i64 16, i1 false)
  br i1 %20, label %21, label %22

21:                                               ; preds = %19
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.80, i64 noundef %0) #31
  unreachable

22:                                               ; preds = %19
  %23 = icmp samesign ugt i64 %0, 2305843009213693951
  br i1 %23, label %24, label %25

24:                                               ; preds = %22
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.80, i64 noundef %0) #31
  unreachable

25:                                               ; preds = %22
  %26 = tail call i64 @llvm.umax.i64(i64 %0, i64 1)
  %27 = shl nuw i64 %26, 3
  %28 = icmp samesign ult i64 %0, 33
  br i1 %28, label %29, label %33

29:                                               ; preds = %25
  %30 = tail call ptr @bucle_pool_malloc(i64 noundef %27)
  %31 = icmp eq ptr %30, null
  br i1 %31, label %42, label %32

32:                                               ; preds = %29
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(1) %30, i8 0, i64 range(i64 0, 257) %27, i1 false)
  br label %bucle_pool_calloc.exit

33:                                               ; preds = %25
  %34 = icmp samesign ugt i64 %0, 2305843009213693949
  br i1 %34, label %42, label %35

35:                                               ; preds = %33
  %36 = add nuw i64 %27, 16
  %37 = tail call ptr @calloc(i64 noundef 1, i64 noundef range(i64 273, 0) %36) #32
  %38 = icmp eq ptr %37, null
  br i1 %38, label %42, label %39

39:                                               ; preds = %35
  %40 = getelementptr inbounds nuw i8, ptr %37, i64 8
  store i64 5498700876338124098, ptr %40, align 8, !tbaa !63
  %41 = getelementptr inbounds nuw i8, ptr %37, i64 16
  br label %bucle_pool_calloc.exit

42:                                               ; preds = %33, %29, %35
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.80) #31
  unreachable

bucle_pool_calloc.exit:                           ; preds = %39, %32
  %43 = phi ptr [ %41, %39 ], [ %30, %32 ]
  %44 = getelementptr i8, ptr %hdr.i, i64 32
  store ptr %43, ptr %44, align 8, !tbaa !46
  %45 = getelementptr i8, ptr %hdr.i, i64 40
  store i64 %0, ptr %45, align 8, !tbaa !173
  %46 = getelementptr i8, ptr %hdr.i, i64 48
  %47 = getelementptr i8, ptr %hdr.i, i64 64
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %46, i8 0, i64 16, i1 false)
  store i64 %1, ptr %47, align 8, !tbaa !174
  ret ptr %payload.i
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_sparsearray_set_extent(ptr noundef readonly captures(none) %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #6 {
  %4 = icmp slt i64 %2, 0
  br i1 %4, label %5, label %6

5:                                                ; preds = %3
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.80, i64 noundef %2) #31
  unreachable

6:                                                ; preds = %3
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %8 = load ptr, ptr %7, align 8, !tbaa !46
  %9 = getelementptr inbounds i64, ptr %8, i64 %1
  store i64 %2, ptr %9, align 8, !tbaa !51
  ret void
}

; Function Attrs: nounwind uwtable
define dso_local void @buchar_sparsearray_add(ptr noundef captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #21 {
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %5 = load i64, ptr %4, align 8, !tbaa !173
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %7 = load i64, ptr %6, align 8, !tbaa !52
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %9 = load i64, ptr %8, align 8, !tbaa !174
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %11 = load i64, ptr %10, align 8, !tbaa !175
  %12 = icmp ult i64 %7, %11
  br i1 %12, label %48, label %13

13:                                               ; preds = %3
  %14 = icmp eq i64 %11, 0
  %15 = shl i64 %11, 1
  %16 = select i1 %14, i64 8, i64 %15
  %17 = load ptr, ptr %0, align 8, !tbaa !53
  %18 = mul i64 %16, %5
  %19 = icmp slt i64 %18, 0
  br i1 %19, label %20, label %21

20:                                               ; preds = %13
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.1.81, i64 noundef %18) #31
  unreachable

21:                                               ; preds = %13
  %22 = icmp samesign ugt i64 %18, 2305843009213693951
  br i1 %22, label %23, label %24

23:                                               ; preds = %21
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.1.81, i64 noundef %18) #31
  unreachable

24:                                               ; preds = %21
  %25 = shl nuw i64 %18, 3
  %26 = tail call i64 @llvm.umax.i64(i64 %25, i64 1)
  %27 = tail call ptr @bucle_pool_realloc(ptr noundef %17, i64 noundef %26) #34
  %28 = icmp eq ptr %27, null
  br i1 %28, label %29, label %30

29:                                               ; preds = %24
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.1.81) #31
  unreachable

30:                                               ; preds = %24
  store ptr %27, ptr %0, align 8, !tbaa !53
  %31 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %32 = load ptr, ptr %31, align 8, !tbaa !66
  %33 = icmp slt i64 %16, 0
  br i1 %33, label %34, label %35

34:                                               ; preds = %30
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.1.81, i64 noundef %16) #31
  unreachable

35:                                               ; preds = %30
  %36 = icmp eq i64 %9, 0
  br i1 %36, label %41, label %37

37:                                               ; preds = %35
  %38 = tail call { i64, i1 } @llvm.umul.with.overflow.i64(i64 %9, i64 %16)
  %39 = extractvalue { i64, i1 } %38, 1
  br i1 %39, label %40, label %41

40:                                               ; preds = %37
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.1.81, i64 noundef %16) #31
  unreachable

41:                                               ; preds = %35, %37
  %42 = mul i64 %16, %9
  %43 = tail call i64 @llvm.umax.i64(i64 %42, i64 1)
  %44 = tail call ptr @bucle_pool_realloc(ptr noundef %32, i64 noundef %43) #34
  %45 = icmp eq ptr %44, null
  br i1 %45, label %46, label %47

46:                                               ; preds = %41
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.1.81) #31
  unreachable

47:                                               ; preds = %41
  store ptr %44, ptr %31, align 8, !tbaa !66
  store i64 %16, ptr %10, align 8, !tbaa !175
  br label %48

48:                                               ; preds = %47, %3
  %49 = load ptr, ptr %0, align 8, !tbaa !53
  %50 = mul i64 %7, %5
  %51 = getelementptr inbounds i64, ptr %49, i64 %50
  %52 = shl i64 %5, 3
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %51, ptr align 1 %1, i64 %52, i1 false)
  %53 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %54 = load ptr, ptr %53, align 8, !tbaa !66
  %55 = mul i64 %9, %7
  %56 = getelementptr inbounds i8, ptr %54, i64 %55
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %56, ptr align 1 %2, i64 %9, i1 false)
  %57 = add i64 %7, 1
  store i64 %57, ptr %6, align 8, !tbaa !52
  ret void
}

; Function Attrs: nofree nounwind uwtable
define internal fastcc nonnull ptr @buchar_sparsematrix_new(i64 noundef %0, i64 noundef %1, i64 noundef range(i64 0, 256) %2) unnamed_addr #11 {
  %4 = icmp ugt i64 %0, 9223372036854775806
  br i1 %4, label %5, label %6

5:                                                ; preds = %3
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.82, i64 noundef %0) #31
  unreachable

6:                                                ; preds = %3
  %7 = icmp slt i64 %1, 0
  br i1 %7, label %8, label %9

8:                                                ; preds = %6
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.82, i64 noundef %1) #31
  unreachable

9:                                                ; preds = %6
  %10 = load i32, ptr @kBucharSparseMatrixTypeId, align 4, !tbaa !33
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
  store i32 %count.i8.pre, ptr @kBucharSparseMatrixTypeId, align 4, !tbaa !33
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
  %hdr.i = tail call ptr @bucle_pool_malloc(i64 %total.i)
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.82) #31
  unreachable

26:                                               ; preds = %bucle_arc_alloc.exit
  %27 = add nuw nsw i64 %0, 1
  %28 = icmp samesign ugt i64 %0, 2305843009213693950
  br i1 %28, label %29, label %30

29:                                               ; preds = %26
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.82, i64 noundef %27) #31
  unreachable

30:                                               ; preds = %26
  %31 = shl nuw i64 %27, 3
  %32 = icmp samesign ult i64 %0, 32
  br i1 %32, label %33, label %37

33:                                               ; preds = %30
  %34 = tail call ptr @bucle_pool_malloc(i64 noundef %31)
  %35 = icmp eq ptr %34, null
  br i1 %35, label %46, label %36

36:                                               ; preds = %33
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(1) %34, i8 0, i64 range(i64 0, 257) %31, i1 false)
  br label %bucle_pool_calloc.exit

37:                                               ; preds = %30
  %38 = icmp samesign ugt i64 %0, 2305843009213693948
  br i1 %38, label %46, label %39

39:                                               ; preds = %37
  %40 = add nuw i64 %31, 16
  %41 = tail call ptr @calloc(i64 noundef 1, i64 noundef range(i64 273, 0) %40) #32
  %42 = icmp eq ptr %41, null
  br i1 %42, label %46, label %43

43:                                               ; preds = %39
  %44 = getelementptr inbounds nuw i8, ptr %41, i64 8
  store i64 5498700876338124098, ptr %44, align 8, !tbaa !63
  %45 = getelementptr inbounds nuw i8, ptr %41, i64 16
  br label %bucle_pool_calloc.exit

46:                                               ; preds = %37, %33, %39
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.82) #31
  unreachable

bucle_pool_calloc.exit:                           ; preds = %43, %36
  %47 = phi ptr [ %45, %43 ], [ %34, %36 ]
  store ptr %47, ptr %payload.i, align 8, !tbaa !54
  %48 = getelementptr i8, ptr %hdr.i, i64 24
  %49 = getelementptr i8, ptr %hdr.i, i64 40
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %48, i8 0, i64 16, i1 false)
  store i64 %0, ptr %49, align 8, !tbaa !140
  %50 = getelementptr i8, ptr %hdr.i, i64 48
  store i64 %1, ptr %50, align 8, !tbaa !141
  %51 = getelementptr i8, ptr %hdr.i, i64 56
  store i64 0, ptr %51, align 8, !tbaa !74
  %52 = getelementptr i8, ptr %hdr.i, i64 64
  store i64 %2, ptr %52, align 8, !tbaa !139
  ret ptr %payload.i
}

; Function Attrs: nofree nounwind uwtable
define dso_local nonnull ptr @buchar_sparsematrix_adopt(ptr noundef %0, ptr noundef %1, ptr noundef %2, i64 noundef %3, i64 noundef %4, i64 noundef %5, i64 noundef %6) local_unnamed_addr #11 {
  %8 = load i32, ptr @kBucharSparseMatrixTypeId, align 4, !tbaa !33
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
  store i32 %count.i2.pre, ptr @kBucharSparseMatrixTypeId, align 4, !tbaa !33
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
  %hdr.i = tail call ptr @bucle_pool_malloc(i64 %total.i)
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.82) #31
  unreachable

24:                                               ; preds = %bucle_arc_alloc.exit
  store ptr %0, ptr %payload.i, align 8, !tbaa !54
  %25 = getelementptr i8, ptr %hdr.i, i64 24
  store ptr %1, ptr %25, align 8, !tbaa !72
  %26 = getelementptr i8, ptr %hdr.i, i64 32
  store ptr %2, ptr %26, align 8, !tbaa !73
  %27 = getelementptr i8, ptr %hdr.i, i64 40
  store i64 %3, ptr %27, align 8, !tbaa !140
  %28 = getelementptr i8, ptr %hdr.i, i64 48
  store i64 %4, ptr %28, align 8, !tbaa !141
  %29 = getelementptr i8, ptr %hdr.i, i64 56
  store i64 %5, ptr %29, align 8, !tbaa !74
  %30 = getelementptr i8, ptr %hdr.i, i64 64
  store i64 %6, ptr %30, align 8, !tbaa !139
  ret ptr %payload.i
}

; Function Attrs: nounwind uwtable
define dso_local nonnull ptr @buchar_sparsematrix_finalize(ptr noundef readonly captures(none) %0, i64 noundef %1, i64 noundef %2, i64 noundef %3, i64 noundef %4) local_unnamed_addr #21 {
  %6 = and i64 %3, 255
  %7 = lshr i64 %3, 8
  %8 = and i64 %7, 255
  %9 = and i64 %4, 255
  %10 = lshr i64 %4, 8
  %11 = and i64 %10, 255
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %13 = load i64, ptr %12, align 8, !tbaa !52
  %14 = tail call fastcc ptr @buchar_sparsematrix_new(i64 noundef %1, i64 noundef %2, i64 noundef %11)
  %15 = icmp eq i64 %13, 0
  br i1 %15, label %551, label %16

16:                                               ; preds = %5
  %17 = load ptr, ptr %0, align 8, !tbaa !53
  %18 = load ptr, ptr %14, align 8, !tbaa !54
  %19 = icmp sgt i64 %13, 0
  br i1 %19, label %.preheader35, label %20

20:                                               ; preds = %16
  %21 = icmp sgt i64 %1, 0
  br i1 %21, label %.thread, label %.thread29

.thread:                                          ; preds = %41, %20
  %22 = load i64, ptr %18, align 8, !tbaa !51
  %23 = and i64 %1, 3
  %24 = icmp samesign ult i64 %1, 4
  br i1 %24, label %50, label %25

25:                                               ; preds = %.thread
  %26 = and i64 %1, 9223372036854775804
  br label %148

.preheader35:                                     ; preds = %16, %41
  %27 = phi i64 [ %46, %41 ], [ 0, %16 ]
  %28 = shl i64 %27, 4
  %29 = getelementptr inbounds i8, ptr %17, i64 %28
  %30 = load i64, ptr %29, align 8, !tbaa !51
  %31 = icmp sgt i64 %30, -1
  br i1 %31, label %32, label %40

32:                                               ; preds = %.preheader35
  %33 = getelementptr i8, ptr %29, i64 8
  %34 = load i64, ptr %33, align 8, !tbaa !51
  %35 = icmp slt i64 %30, %1
  %36 = icmp sgt i64 %34, -1
  %37 = icmp slt i64 %34, %2
  %38 = and i1 %36, %37
  %39 = select i1 %35, i1 %38, i1 false
  br i1 %39, label %41, label %40

40:                                               ; preds = %32, %.preheader35
  tail call void @buchar_sparse_coord_error() #31
  unreachable

41:                                               ; preds = %32
  %42 = getelementptr i64, ptr %18, i64 %30
  %43 = getelementptr i8, ptr %42, i64 8
  %44 = load i64, ptr %43, align 8, !tbaa !51
  %45 = add i64 %44, 1
  store i64 %45, ptr %43, align 8, !tbaa !51
  %46 = add nuw nsw i64 %27, 1
  %47 = icmp eq i64 %46, %13
  br i1 %47, label %.thread, label %.preheader35, !llvm.loop !176

48:                                               ; preds = %148
  %49 = icmp eq i64 %23, 0
  br i1 %49, label %.loopexit34, label %50

50:                                               ; preds = %48, %.thread
  %51 = phi i64 [ %22, %.thread ], [ %164, %48 ]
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
  %60 = load i64, ptr %59, align 8, !tbaa !51
  %61 = add i64 %60, %55
  store i64 %61, ptr %59, align 8, !tbaa !51
  %62 = add nuw nsw i64 %57, 1
  %63 = icmp eq i64 %62, %23
  br i1 %63, label %.loopexit34, label %54, !llvm.loop !177

.loopexit34:                                      ; preds = %54, %48
  %64 = icmp slt i64 %13, 0
  br i1 %64, label %.thread29, label %65

.thread29:                                        ; preds = %20, %.loopexit34
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.82, i64 noundef %13) #31
  unreachable

65:                                               ; preds = %.loopexit34
  %66 = icmp samesign ugt i64 %13, 2305843009213693951
  br i1 %66, label %67, label %68

67:                                               ; preds = %65
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.82, i64 noundef %13) #31
  unreachable

68:                                               ; preds = %65
  %69 = shl nuw i64 %13, 3
  %70 = icmp samesign ult i64 %13, 33
  br i1 %70, label %71, label %75

71:                                               ; preds = %68
  %72 = tail call ptr @bucle_pool_malloc(i64 noundef %69)
  %73 = icmp eq ptr %72, null
  br i1 %73, label %84, label %74

74:                                               ; preds = %71
  tail call void @llvm.memset.p0.i64(ptr nonnull align 1 %72, i8 0, i64 range(i64 0, 257) %69, i1 false)
  br label %bucle_pool_calloc.exit

75:                                               ; preds = %68
  %76 = icmp samesign ugt i64 %13, 2305843009213693949
  br i1 %76, label %84, label %77

77:                                               ; preds = %75
  %78 = add nuw i64 %69, 16
  %79 = tail call ptr @calloc(i64 noundef 1, i64 noundef range(i64 273, 0) %78) #32
  %80 = icmp eq ptr %79, null
  br i1 %80, label %84, label %81

81:                                               ; preds = %77
  %82 = getelementptr inbounds nuw i8, ptr %79, i64 8
  store i64 5498700876338124098, ptr %82, align 8, !tbaa !63
  %83 = getelementptr inbounds nuw i8, ptr %79, i64 16
  br label %bucle_pool_calloc.exit

84:                                               ; preds = %75, %71, %77
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.82) #31
  unreachable

bucle_pool_calloc.exit:                           ; preds = %81, %74
  %85 = phi ptr [ %83, %81 ], [ %72, %74 ]
  %86 = icmp eq i64 %11, 0
  br i1 %86, label %91, label %87

87:                                               ; preds = %bucle_pool_calloc.exit
  %88 = tail call { i64, i1 } @llvm.umul.with.overflow.i64(i64 %11, i64 %13)
  %89 = extractvalue { i64, i1 } %88, 1
  br i1 %89, label %90, label %91

90:                                               ; preds = %87
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.82, i64 noundef %13) #31
  unreachable

91:                                               ; preds = %87, %bucle_pool_calloc.exit
  %92 = tail call i64 @llvm.umax.i64(i64 %11, i64 1)
  %93 = tail call { i64, i1 } @llvm.umul.with.overflow.i64(i64 %92, i64 %13)
  %94 = extractvalue { i64, i1 } %93, 1
  br i1 %94, label %111, label %95

95:                                               ; preds = %91
  %96 = mul i64 %13, %92
  %97 = icmp ult i64 %96, 257
  br i1 %97, label %98, label %102

98:                                               ; preds = %95
  %99 = tail call ptr @bucle_pool_malloc(i64 noundef %96)
  %100 = icmp eq ptr %99, null
  br i1 %100, label %111, label %101

101:                                              ; preds = %98
  tail call void @llvm.memset.p0.i64(ptr nonnull align 1 %99, i8 0, i64 range(i64 0, 257) %96, i1 false)
  br label %bucle_pool_calloc.exit26

102:                                              ; preds = %95
  %103 = icmp ugt i64 %96, -17
  br i1 %103, label %111, label %104

104:                                              ; preds = %102
  %105 = add nuw i64 %96, 16
  %106 = tail call ptr @calloc(i64 noundef 1, i64 noundef range(i64 273, 0) %105) #32
  %107 = icmp eq ptr %106, null
  br i1 %107, label %111, label %108

108:                                              ; preds = %104
  %109 = getelementptr inbounds nuw i8, ptr %106, i64 8
  store i64 5498700876338124098, ptr %109, align 8, !tbaa !63
  %110 = getelementptr inbounds nuw i8, ptr %106, i64 16
  br label %bucle_pool_calloc.exit26

111:                                              ; preds = %91, %102, %98, %104
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.82) #31
  unreachable

bucle_pool_calloc.exit26:                         ; preds = %108, %101
  %112 = phi ptr [ %110, %108 ], [ %99, %101 ]
  %113 = add nuw i64 %1, 1
  %114 = icmp slt i64 %113, 0
  br i1 %114, label %115, label %116

115:                                              ; preds = %bucle_pool_calloc.exit26
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.82, i64 noundef %113) #31
  unreachable

116:                                              ; preds = %bucle_pool_calloc.exit26
  %117 = icmp samesign ugt i64 %1, 2305843009213693950
  br i1 %117, label %118, label %119

118:                                              ; preds = %116
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.82, i64 noundef %113) #31
  unreachable

119:                                              ; preds = %116
  %120 = shl nuw i64 %113, 3
  %121 = icmp samesign ult i64 %1, 32
  br i1 %121, label %122, label %126

122:                                              ; preds = %119
  %123 = tail call ptr @bucle_pool_malloc(i64 noundef %120)
  %124 = icmp eq ptr %123, null
  br i1 %124, label %135, label %125

125:                                              ; preds = %122
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(1) %123, i8 0, i64 range(i64 0, 257) %120, i1 false)
  br label %136

126:                                              ; preds = %119
  %127 = icmp samesign ugt i64 %1, 2305843009213693948
  br i1 %127, label %135, label %128

128:                                              ; preds = %126
  %129 = add nuw i64 %120, 16
  %130 = tail call ptr @calloc(i64 noundef 1, i64 noundef range(i64 273, 0) %129) #32
  %131 = icmp eq ptr %130, null
  br i1 %131, label %135, label %132

132:                                              ; preds = %128
  %133 = getelementptr inbounds nuw i8, ptr %130, i64 8
  store i64 5498700876338124098, ptr %133, align 8, !tbaa !63
  %134 = getelementptr inbounds nuw i8, ptr %130, i64 16
  br label %136

135:                                              ; preds = %126, %122, %128
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.82) #31
  unreachable

136:                                              ; preds = %125, %132
  %137 = phi ptr [ %134, %132 ], [ %123, %125 ]
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(1) %137, ptr noundef nonnull align 1 dereferenceable(1) %18, i64 %120, i1 false)
  %138 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %139 = load ptr, ptr %138, align 8, !tbaa !66
  %140 = icmp eq i64 %6, 0
  %141 = icmp eq i64 %6, 2
  %142 = icmp eq i64 %9, 2
  %143 = icmp eq i64 %9, 0
  %144 = trunc i64 %7 to i8
  %145 = and i64 %3, 65536
  %146 = icmp eq i64 %145, 0
  %147 = trunc i64 %10 to i8
  br label %184

148:                                              ; preds = %148, %25
  %149 = phi i64 [ %22, %25 ], [ %164, %148 ]
  %150 = phi i64 [ 0, %25 ], [ %161, %148 ]
  %151 = getelementptr inbounds nuw i64, ptr %18, i64 %150
  %152 = getelementptr inbounds nuw i8, ptr %151, i64 8
  %153 = load i64, ptr %152, align 8, !tbaa !51
  %154 = add i64 %153, %149
  store i64 %154, ptr %152, align 8, !tbaa !51
  %155 = getelementptr inbounds nuw i8, ptr %151, i64 16
  %156 = load i64, ptr %155, align 8, !tbaa !51
  %157 = add i64 %156, %154
  store i64 %157, ptr %155, align 8, !tbaa !51
  %158 = getelementptr inbounds nuw i8, ptr %151, i64 24
  %159 = load i64, ptr %158, align 8, !tbaa !51
  %160 = add i64 %159, %157
  store i64 %160, ptr %158, align 8, !tbaa !51
  %161 = add nuw nsw i64 %150, 4
  %162 = getelementptr inbounds nuw i64, ptr %18, i64 %161
  %163 = load i64, ptr %162, align 8, !tbaa !51
  %164 = add i64 %163, %160
  store i64 %164, ptr %162, align 8, !tbaa !51
  %165 = icmp eq i64 %161, %26
  br i1 %165, label %48, label %148, !llvm.loop !178

166:                                              ; preds = %256
  br i1 %121, label %167, label %171

167:                                              ; preds = %166
  %168 = tail call ptr @bucle_pool_malloc(i64 noundef %120)
  %169 = icmp eq ptr %168, null
  br i1 %169, label %180, label %170

170:                                              ; preds = %167
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(1) %168, i8 0, i64 range(i64 0, 257) %120, i1 false)
  br label %bucle_pool_calloc.exit28

171:                                              ; preds = %166
  %172 = icmp ugt i64 %1, 2305843009213693948
  br i1 %172, label %180, label %173

173:                                              ; preds = %171
  %174 = add nuw i64 %120, 16
  %175 = tail call ptr @calloc(i64 noundef 1, i64 noundef range(i64 273, 0) %174) #32
  %176 = icmp eq ptr %175, null
  br i1 %176, label %180, label %177

177:                                              ; preds = %173
  %178 = getelementptr inbounds nuw i8, ptr %175, i64 8
  store i64 5498700876338124098, ptr %178, align 8, !tbaa !63
  %179 = getelementptr inbounds nuw i8, ptr %175, i64 16
  br label %bucle_pool_calloc.exit28

180:                                              ; preds = %171, %167, %173
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.82) #31
  unreachable

bucle_pool_calloc.exit28:                         ; preds = %170, %177
  %181 = phi ptr [ %179, %177 ], [ %168, %170 ]
  %182 = and i64 %4, 65536
  %183 = icmp eq i64 %182, 0
  %.pre = load i64, ptr %18, align 8, !tbaa !51
  br label %266

184:                                              ; preds = %136, %256
  %185 = phi i64 [ 0, %136 ], [ %257, %256 ]
  %186 = shl i64 %185, 4
  %187 = getelementptr inbounds i8, ptr %17, i64 %186
  %188 = load i64, ptr %187, align 8, !tbaa !51
  %189 = getelementptr inbounds i64, ptr %137, i64 %188
  %190 = load i64, ptr %189, align 8, !tbaa !51
  %191 = add i64 %190, 1
  store i64 %191, ptr %189, align 8, !tbaa !51
  %192 = getelementptr i8, ptr %187, i64 8
  %193 = load i64, ptr %192, align 8, !tbaa !51
  %194 = getelementptr inbounds i64, ptr %85, i64 %190
  store i64 %193, ptr %194, align 8, !tbaa !51
  %195 = mul i64 %185, %8
  %196 = getelementptr inbounds i8, ptr %139, i64 %195
  br i1 %140, label %197, label %217

197:                                              ; preds = %184
  switch i8 %144, label %207 [
    i8 1, label %198
    i8 2, label %201
    i8 4, label %204
  ]

198:                                              ; preds = %197
  %199 = load i8, ptr %196, align 1, !noalias !179
  %200 = zext i8 %199 to i64
  br label %209

201:                                              ; preds = %197
  %202 = load i16, ptr %196, align 1, !noalias !179
  %203 = zext i16 %202 to i64
  br label %209

204:                                              ; preds = %197
  %205 = load i32, ptr %196, align 1, !noalias !179
  %206 = zext i32 %205 to i64
  br label %209

207:                                              ; preds = %197
  %208 = load i64, ptr %196, align 1, !noalias !179
  br label %222

209:                                              ; preds = %204, %201, %198
  %210 = phi i64 [ %206, %204 ], [ %200, %198 ], [ %203, %201 ]
  %211 = phi i64 [ 4294967295, %204 ], [ 255, %198 ], [ 65535, %201 ]
  %212 = phi i64 [ 32, %204 ], [ 56, %198 ], [ 48, %201 ]
  %213 = and i64 %211, %210
  %214 = shl i64 %210, %212
  %215 = ashr exact i64 %214, %212
  %216 = select i1 %146, i64 %215, i64 %213
  br label %222

217:                                              ; preds = %184
  %218 = load double, ptr %196, align 1, !noalias !179
  br i1 %141, label %219, label %231

219:                                              ; preds = %217
  %220 = getelementptr inbounds nuw i8, ptr %196, i64 8
  %221 = load double, ptr %220, align 1, !noalias !179
  br label %236

222:                                              ; preds = %207, %209
  %223 = phi i64 [ %216, %209 ], [ %208, %207 ]
  br i1 %143, label %224, label %227

224:                                              ; preds = %222
  %225 = mul i64 %190, %11
  %226 = getelementptr inbounds i8, ptr %112, i64 %225
  br label %240

227:                                              ; preds = %222
  %228 = uitofp i64 %223 to double
  %229 = sitofp i64 %223 to double
  %230 = select i1 %146, double %229, double %228
  br label %232

231:                                              ; preds = %217
  br i1 %142, label %232, label %236

232:                                              ; preds = %227, %231
  %233 = phi double [ %218, %231 ], [ %230, %227 ]
  %234 = mul i64 %190, %11
  %235 = getelementptr inbounds i8, ptr %112, i64 %234
  br label %250

236:                                              ; preds = %219, %231
  %237 = phi double [ %221, %219 ], [ 0.000000e+00, %231 ]
  %238 = mul i64 %190, %11
  %239 = getelementptr inbounds i8, ptr %112, i64 %238
  br i1 %143, label %240, label %250

240:                                              ; preds = %224, %236
  %241 = phi ptr [ %226, %224 ], [ %239, %236 ]
  %242 = phi i64 [ %223, %224 ], [ 0, %236 ]
  switch i8 %147, label %249 [
    i8 1, label %243
    i8 2, label %245
    i8 4, label %247
  ]

243:                                              ; preds = %240
  %244 = trunc i64 %242 to i8
  store i8 %244, ptr %241, align 1
  br label %256

245:                                              ; preds = %240
  %246 = trunc i64 %242 to i16
  store i16 %246, ptr %241, align 1
  br label %256

247:                                              ; preds = %240
  %248 = trunc i64 %242 to i32
  store i32 %248, ptr %241, align 1
  br label %256

249:                                              ; preds = %240
  store i64 %242, ptr %241, align 1
  br label %256

250:                                              ; preds = %232, %236
  %251 = phi ptr [ %235, %232 ], [ %239, %236 ]
  %252 = phi double [ 0.000000e+00, %232 ], [ %237, %236 ]
  %253 = phi double [ %233, %232 ], [ %218, %236 ]
  store double %253, ptr %251, align 1
  br i1 %142, label %254, label %256

254:                                              ; preds = %250
  %255 = getelementptr inbounds nuw i8, ptr %251, i64 8
  store double %252, ptr %255, align 1
  br label %256

256:                                              ; preds = %243, %245, %247, %249, %250, %254
  %257 = add nuw nsw i64 %185, 1
  %258 = icmp eq i64 %257, %13
  br i1 %258, label %166, label %184, !llvm.loop !182

.loopexit30:                                      ; preds = %547, %.loopexit32
  %259 = phi i64 [ %269, %.loopexit32 ], [ %548, %547 ]
  %260 = icmp eq i64 %270, %1
  br i1 %260, label %261, label %266, !llvm.loop !183

261:                                              ; preds = %.loopexit30
  %262 = getelementptr inbounds nuw i64, ptr %181, i64 %1
  store i64 %259, ptr %262, align 8, !tbaa !51
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(1) %18, ptr noundef nonnull align 1 dereferenceable(1) %181, i64 %120, i1 false)
  tail call void @bucle_pool_free(ptr noundef %181)
  tail call void @bucle_pool_free(ptr noundef %137)
  %263 = getelementptr inbounds nuw i8, ptr %14, i64 8
  store ptr %85, ptr %263, align 8, !tbaa !72
  %264 = getelementptr inbounds nuw i8, ptr %14, i64 16
  store ptr %112, ptr %264, align 8, !tbaa !73
  %265 = getelementptr inbounds nuw i8, ptr %14, i64 40
  store i64 %259, ptr %265, align 8, !tbaa !74
  br label %551

266:                                              ; preds = %bucle_pool_calloc.exit28, %.loopexit30
  %267 = phi i64 [ %.pre, %bucle_pool_calloc.exit28 ], [ %272, %.loopexit30 ]
  %268 = phi i64 [ 0, %bucle_pool_calloc.exit28 ], [ %270, %.loopexit30 ]
  %269 = phi i64 [ 0, %bucle_pool_calloc.exit28 ], [ %259, %.loopexit30 ]
  %270 = add nuw nsw i64 %268, 1
  %271 = getelementptr inbounds nuw i64, ptr %18, i64 %270
  %272 = load i64, ptr %271, align 8, !tbaa !51
  %273 = getelementptr inbounds nuw i64, ptr %181, i64 %268
  store i64 %269, ptr %273, align 8, !tbaa !51
  %274 = icmp slt i64 %267, %272
  br i1 %274, label %.preheader33, label %.loopexit32

.preheader33:                                     ; preds = %266, %.loopexit
  %275 = phi i64 [ %360, %.loopexit ], [ %267, %266 ]
  %276 = icmp sgt i64 %275, %267
  br i1 %276, label %277, label %.loopexit

277:                                              ; preds = %.preheader33
  %278 = getelementptr inbounds i64, ptr %85, i64 %275
  %279 = load i64, ptr %278, align 8, !tbaa !51
  br label %280

280:                                              ; preds = %277, %358
  %281 = phi i64 [ %282, %358 ], [ %275, %277 ]
  %282 = add nsw i64 %281, -1
  %283 = getelementptr inbounds i64, ptr %85, i64 %282
  %284 = load i64, ptr %283, align 8, !tbaa !51
  %285 = icmp slt i64 %279, %284
  br i1 %285, label %286, label %.loopexit

286:                                              ; preds = %280
  %287 = getelementptr inbounds i64, ptr %85, i64 %281
  store i64 %284, ptr %287, align 8, !tbaa !51
  store i64 %279, ptr %283, align 8, !tbaa !51
  %288 = mul i64 %281, %11
  %289 = getelementptr inbounds i8, ptr %112, i64 %288
  br i1 %143, label %290, label %310

290:                                              ; preds = %286
  switch i8 %147, label %300 [
    i8 1, label %291
    i8 2, label %294
    i8 4, label %297
  ]

291:                                              ; preds = %290
  %292 = load i8, ptr %289, align 1, !noalias !184
  %293 = zext i8 %292 to i64
  br label %302

294:                                              ; preds = %290
  %295 = load i16, ptr %289, align 1, !noalias !184
  %296 = zext i16 %295 to i64
  br label %302

297:                                              ; preds = %290
  %298 = load i32, ptr %289, align 1, !noalias !184
  %299 = zext i32 %298 to i64
  br label %302

300:                                              ; preds = %290
  %301 = load i64, ptr %289, align 1, !noalias !184
  br label %312

302:                                              ; preds = %297, %294, %291
  %303 = phi i64 [ %299, %297 ], [ %293, %291 ], [ %296, %294 ]
  %304 = phi i64 [ 4294967295, %297 ], [ 255, %291 ], [ 65535, %294 ]
  %305 = phi i64 [ 32, %297 ], [ 56, %291 ], [ 48, %294 ]
  %306 = and i64 %304, %303
  %307 = shl i64 %303, %305
  %308 = ashr exact i64 %307, %305
  %309 = select i1 %183, i64 %308, i64 %306
  br label %312

310:                                              ; preds = %286
  %311 = load i64, ptr %289, align 1, !noalias !184
  br i1 %142, label %351, label %347

312:                                              ; preds = %300, %302
  %313 = phi i64 [ %309, %302 ], [ %301, %300 ]
  %314 = mul i64 %282, %11
  %315 = getelementptr inbounds i8, ptr %112, i64 %314
  switch i8 %147, label %325 [
    i8 1, label %316
    i8 2, label %319
    i8 4, label %322
  ]

316:                                              ; preds = %312
  %317 = load i8, ptr %315, align 1, !noalias !187
  %318 = zext i8 %317 to i64
  br label %327

319:                                              ; preds = %312
  %320 = load i16, ptr %315, align 1, !noalias !187
  %321 = zext i16 %320 to i64
  br label %327

322:                                              ; preds = %312
  %323 = load i32, ptr %315, align 1, !noalias !187
  %324 = zext i32 %323 to i64
  br label %327

325:                                              ; preds = %312
  %326 = load i64, ptr %315, align 1, !noalias !187
  br label %335

327:                                              ; preds = %322, %319, %316
  %328 = phi i64 [ %324, %322 ], [ %318, %316 ], [ %321, %319 ]
  %329 = phi i64 [ 4294967295, %322 ], [ 255, %316 ], [ 65535, %319 ]
  %330 = phi i64 [ 32, %322 ], [ 56, %316 ], [ 48, %319 ]
  %331 = and i64 %329, %328
  %332 = shl i64 %328, %330
  %333 = ashr exact i64 %332, %330
  %334 = select i1 %183, i64 %333, i64 %331
  br label %335

335:                                              ; preds = %325, %327
  %336 = phi i64 [ %334, %327 ], [ %326, %325 ]
  switch i8 %147, label %346 [
    i8 1, label %337
    i8 2, label %340
    i8 4, label %343
  ]

337:                                              ; preds = %335
  %338 = trunc i64 %336 to i8
  store i8 %338, ptr %289, align 1
  %339 = trunc i64 %313 to i8
  store i8 %339, ptr %315, align 1
  br label %358

340:                                              ; preds = %335
  %341 = trunc i64 %336 to i16
  store i16 %341, ptr %289, align 1
  %342 = trunc i64 %313 to i16
  store i16 %342, ptr %315, align 1
  br label %358

343:                                              ; preds = %335
  %344 = trunc i64 %336 to i32
  store i32 %344, ptr %289, align 1
  %345 = trunc i64 %313 to i32
  store i32 %345, ptr %315, align 1
  br label %358

346:                                              ; preds = %335
  store i64 %336, ptr %289, align 1
  store i64 %313, ptr %315, align 1
  br label %358

347:                                              ; preds = %310
  %348 = mul i64 %282, %11
  %349 = getelementptr inbounds i8, ptr %112, i64 %348
  %350 = load i64, ptr %349, align 1, !noalias !187
  store i64 %350, ptr %289, align 1
  store i64 %311, ptr %349, align 1
  br label %358

351:                                              ; preds = %310
  %352 = getelementptr inbounds nuw i8, ptr %289, i64 8
  %353 = load i64, ptr %352, align 1, !noalias !184
  %354 = mul i64 %282, %11
  %355 = getelementptr inbounds i8, ptr %112, i64 %354
  %356 = getelementptr inbounds nuw i8, ptr %355, i64 8
  %357 = load <2 x i64>, ptr %355, align 1, !noalias !75
  store <2 x i64> %357, ptr %289, align 1
  store i64 %311, ptr %355, align 1
  store i64 %353, ptr %356, align 1
  br label %358

358:                                              ; preds = %347, %337, %340, %343, %346, %351
  %359 = icmp sgt i64 %282, %267
  br i1 %359, label %280, label %.loopexit, !llvm.loop !190

.loopexit:                                        ; preds = %280, %358, %.preheader33
  %360 = add nsw i64 %275, 1
  %361 = icmp eq i64 %360, %272
  br i1 %361, label %.preheader31, label %.preheader33, !llvm.loop !191

.loopexit32:                                      ; preds = %478, %266
  %362 = phi i64 [ %269, %266 ], [ %479, %478 ]
  %363 = icmp slt i64 %269, %362
  br i1 %363, label %.preheader, label %.loopexit30

.preheader31:                                     ; preds = %.loopexit, %478
  %364 = phi i64 [ %480, %478 ], [ %267, %.loopexit ]
  %365 = phi i64 [ %479, %478 ], [ %269, %.loopexit ]
  %366 = getelementptr inbounds i64, ptr %85, i64 %364
  %367 = load i64, ptr %366, align 8, !tbaa !51
  %368 = mul i64 %364, %11
  %369 = getelementptr inbounds i8, ptr %112, i64 %368
  br i1 %143, label %370, label %390

370:                                              ; preds = %.preheader31
  switch i8 %147, label %380 [
    i8 1, label %371
    i8 2, label %374
    i8 4, label %377
  ]

371:                                              ; preds = %370
  %372 = load i8, ptr %369, align 1, !noalias !192
  %373 = zext i8 %372 to i64
  br label %382

374:                                              ; preds = %370
  %375 = load i16, ptr %369, align 1, !noalias !192
  %376 = zext i16 %375 to i64
  br label %382

377:                                              ; preds = %370
  %378 = load i32, ptr %369, align 1, !noalias !192
  %379 = zext i32 %378 to i64
  br label %382

380:                                              ; preds = %370
  %381 = load i64, ptr %369, align 1, !noalias !192
  br label %395

382:                                              ; preds = %377, %374, %371
  %383 = phi i64 [ %379, %377 ], [ %373, %371 ], [ %376, %374 ]
  %384 = phi i64 [ 4294967295, %377 ], [ 255, %371 ], [ 65535, %374 ]
  %385 = phi i64 [ 32, %377 ], [ 56, %371 ], [ 48, %374 ]
  %386 = and i64 %384, %383
  %387 = shl i64 %383, %385
  %388 = ashr exact i64 %387, %385
  %389 = select i1 %183, i64 %388, i64 %386
  br label %395

390:                                              ; preds = %.preheader31
  %391 = load double, ptr %369, align 1, !noalias !192
  br i1 %142, label %392, label %395

392:                                              ; preds = %390
  %393 = getelementptr inbounds nuw i8, ptr %369, i64 8
  %394 = load double, ptr %393, align 1, !noalias !192
  br label %395

395:                                              ; preds = %380, %382, %390, %392
  %396 = phi double [ 0.000000e+00, %390 ], [ %394, %392 ], [ 0.000000e+00, %382 ], [ 0.000000e+00, %380 ]
  %397 = phi double [ %391, %390 ], [ %391, %392 ], [ 0.000000e+00, %382 ], [ 0.000000e+00, %380 ]
  %398 = phi i64 [ 0, %390 ], [ 0, %392 ], [ %389, %382 ], [ %381, %380 ]
  %399 = icmp sgt i64 %365, %269
  br i1 %399, label %400, label %461

400:                                              ; preds = %395
  %401 = add nsw i64 %365, -1
  %402 = getelementptr inbounds i64, ptr %85, i64 %401
  %403 = load i64, ptr %402, align 8, !tbaa !51
  %404 = icmp eq i64 %403, %367
  br i1 %404, label %405, label %461

405:                                              ; preds = %400
  %406 = mul i64 %401, %11
  %407 = getelementptr inbounds i8, ptr %112, i64 %406
  br i1 %143, label %408, label %428

408:                                              ; preds = %405
  switch i8 %147, label %418 [
    i8 1, label %409
    i8 2, label %412
    i8 4, label %415
  ]

409:                                              ; preds = %408
  %410 = load i8, ptr %407, align 1, !noalias !195
  %411 = zext i8 %410 to i64
  br label %420

412:                                              ; preds = %408
  %413 = load i16, ptr %407, align 1, !noalias !195
  %414 = zext i16 %413 to i64
  br label %420

415:                                              ; preds = %408
  %416 = load i32, ptr %407, align 1, !noalias !195
  %417 = zext i32 %416 to i64
  br label %420

418:                                              ; preds = %408
  %419 = load i64, ptr %407, align 1, !noalias !195
  br label %430

420:                                              ; preds = %415, %412, %409
  %421 = phi i64 [ %417, %415 ], [ %411, %409 ], [ %414, %412 ]
  %422 = phi i64 [ 4294967295, %415 ], [ 255, %409 ], [ 65535, %412 ]
  %423 = phi i64 [ 32, %415 ], [ 56, %409 ], [ 48, %412 ]
  %424 = and i64 %422, %421
  %425 = shl i64 %421, %423
  %426 = ashr exact i64 %425, %423
  %427 = select i1 %183, i64 %426, i64 %424
  br label %430

428:                                              ; preds = %405
  %429 = load double, ptr %407, align 1, !noalias !195
  br i1 %142, label %453, label %451

430:                                              ; preds = %418, %420
  %431 = phi i64 [ %427, %420 ], [ %419, %418 ]
  %432 = add i64 %431, %398
  switch i8 %147, label %442 [
    i8 1, label %435
    i8 2, label %433
    i8 4, label %434
  ]

433:                                              ; preds = %430
  br label %435

434:                                              ; preds = %430
  br label %435

435:                                              ; preds = %434, %433, %430
  %436 = phi i64 [ 4294967295, %434 ], [ 65535, %433 ], [ 255, %430 ]
  %437 = phi i64 [ 32, %434 ], [ 48, %433 ], [ 56, %430 ]
  %438 = and i64 %436, %432
  %439 = shl i64 %432, %437
  %440 = ashr exact i64 %439, %437
  %441 = select i1 %183, i64 %440, i64 %438
  br label %442

442:                                              ; preds = %430, %435
  %443 = phi i64 [ %441, %435 ], [ %432, %430 ]
  switch i8 %147, label %450 [
    i8 1, label %444
    i8 2, label %446
    i8 4, label %448
  ]

444:                                              ; preds = %442
  %445 = trunc i64 %443 to i8
  store i8 %445, ptr %407, align 1
  br label %478

446:                                              ; preds = %442
  %447 = trunc i64 %443 to i16
  store i16 %447, ptr %407, align 1
  br label %478

448:                                              ; preds = %442
  %449 = trunc i64 %443 to i32
  store i32 %449, ptr %407, align 1
  br label %478

450:                                              ; preds = %442
  store i64 %443, ptr %407, align 1
  br label %478

451:                                              ; preds = %428
  %452 = fadd double %397, %429
  store double %452, ptr %407, align 1
  br label %478

453:                                              ; preds = %428
  %454 = getelementptr inbounds nuw i8, ptr %407, i64 8
  %455 = load double, ptr %454, align 1, !noalias !195
  %456 = insertelement <2 x double> poison, double %397, i64 0
  %457 = insertelement <2 x double> %456, double %396, i64 1
  %458 = insertelement <2 x double> poison, double %429, i64 0
  %459 = insertelement <2 x double> %458, double %455, i64 1
  %460 = fadd <2 x double> %457, %459
  store <2 x double> %460, ptr %407, align 1
  br label %478

461:                                              ; preds = %400, %395
  %462 = getelementptr inbounds i64, ptr %85, i64 %365
  store i64 %367, ptr %462, align 8, !tbaa !51
  %463 = mul i64 %365, %11
  %464 = getelementptr inbounds i8, ptr %112, i64 %463
  br i1 %143, label %465, label %473

465:                                              ; preds = %461
  switch i8 %147, label %472 [
    i8 1, label %466
    i8 2, label %468
    i8 4, label %470
  ]

466:                                              ; preds = %465
  %467 = trunc i64 %398 to i8
  store i8 %467, ptr %464, align 1
  br label %476

468:                                              ; preds = %465
  %469 = trunc i64 %398 to i16
  store i16 %469, ptr %464, align 1
  br label %476

470:                                              ; preds = %465
  %471 = trunc i64 %398 to i32
  store i32 %471, ptr %464, align 1
  br label %476

472:                                              ; preds = %465
  store i64 %398, ptr %464, align 1
  br label %476

473:                                              ; preds = %461
  store double %397, ptr %464, align 1
  br i1 %142, label %474, label %476

474:                                              ; preds = %473
  %475 = getelementptr inbounds nuw i8, ptr %464, i64 8
  store double %396, ptr %475, align 1
  br label %476

476:                                              ; preds = %466, %468, %470, %472, %473, %474
  %477 = add i64 %365, 1
  br label %478

478:                                              ; preds = %453, %450, %448, %446, %444, %451, %476
  %479 = phi i64 [ %477, %476 ], [ %365, %451 ], [ %365, %444 ], [ %365, %446 ], [ %365, %448 ], [ %365, %450 ], [ %365, %453 ]
  %480 = add nsw i64 %364, 1
  %481 = icmp eq i64 %480, %272
  br i1 %481, label %.loopexit32, label %.preheader31, !llvm.loop !198

.preheader:                                       ; preds = %.loopexit32, %547
  %482 = phi i64 [ %549, %547 ], [ %269, %.loopexit32 ]
  %483 = phi i64 [ %548, %547 ], [ %269, %.loopexit32 ]
  %484 = mul i64 %482, %11
  %485 = getelementptr inbounds i8, ptr %112, i64 %484
  br i1 %143, label %486, label %506

486:                                              ; preds = %.preheader
  switch i8 %147, label %496 [
    i8 1, label %487
    i8 2, label %490
    i8 4, label %493
  ]

487:                                              ; preds = %486
  %488 = load i8, ptr %485, align 1, !noalias !199
  %489 = zext i8 %488 to i64
  br label %498

490:                                              ; preds = %486
  %491 = load i16, ptr %485, align 1, !noalias !199
  %492 = zext i16 %491 to i64
  br label %498

493:                                              ; preds = %486
  %494 = load i32, ptr %485, align 1, !noalias !199
  %495 = zext i32 %494 to i64
  br label %498

496:                                              ; preds = %486
  %497 = load i64, ptr %485, align 1, !noalias !199
  br label %514

498:                                              ; preds = %493, %490, %487
  %499 = phi i64 [ %495, %493 ], [ %489, %487 ], [ %492, %490 ]
  %500 = phi i64 [ 4294967295, %493 ], [ 255, %487 ], [ 65535, %490 ]
  %501 = phi i64 [ 32, %493 ], [ 56, %487 ], [ 48, %490 ]
  %502 = and i64 %500, %499
  %503 = shl i64 %499, %501
  %504 = ashr exact i64 %503, %501
  %505 = select i1 %183, i64 %504, i64 %502
  br label %514

506:                                              ; preds = %.preheader
  %507 = load double, ptr %485, align 1, !noalias !199
  br i1 %142, label %508, label %517

508:                                              ; preds = %506
  %509 = getelementptr inbounds nuw i8, ptr %485, i64 8
  %510 = load double, ptr %509, align 1, !noalias !199
  %511 = fcmp oeq double %507, 0.000000e+00
  %512 = fcmp oeq double %510, 0.000000e+00
  %513 = select i1 %511, i1 %512, i1 false
  br i1 %513, label %547, label %538

514:                                              ; preds = %498, %496
  %515 = phi i64 [ %497, %496 ], [ %505, %498 ]
  %516 = icmp eq i64 %515, 0
  br i1 %516, label %547, label %519

517:                                              ; preds = %506
  %518 = fcmp oeq double %507, 0.000000e+00
  br i1 %518, label %547, label %532

519:                                              ; preds = %514
  %520 = getelementptr inbounds i64, ptr %85, i64 %482
  %521 = load i64, ptr %520, align 8, !tbaa !51
  %522 = getelementptr inbounds i64, ptr %85, i64 %483
  store i64 %521, ptr %522, align 8, !tbaa !51
  %523 = mul i64 %483, %11
  %524 = getelementptr inbounds i8, ptr %112, i64 %523
  switch i8 %147, label %531 [
    i8 1, label %525
    i8 2, label %527
    i8 4, label %529
  ]

525:                                              ; preds = %519
  %526 = trunc i64 %515 to i8
  store i8 %526, ptr %524, align 1
  br label %545

527:                                              ; preds = %519
  %528 = trunc i64 %515 to i16
  store i16 %528, ptr %524, align 1
  br label %545

529:                                              ; preds = %519
  %530 = trunc i64 %515 to i32
  store i32 %530, ptr %524, align 1
  br label %545

531:                                              ; preds = %519
  store i64 %515, ptr %524, align 1
  br label %545

532:                                              ; preds = %517
  %533 = getelementptr inbounds i64, ptr %85, i64 %482
  %534 = load i64, ptr %533, align 8, !tbaa !51
  %535 = getelementptr inbounds i64, ptr %85, i64 %483
  store i64 %534, ptr %535, align 8, !tbaa !51
  %536 = mul i64 %483, %11
  %537 = getelementptr inbounds i8, ptr %112, i64 %536
  store double %507, ptr %537, align 1
  br label %545

538:                                              ; preds = %508
  %539 = getelementptr inbounds i64, ptr %85, i64 %482
  %540 = load i64, ptr %539, align 8, !tbaa !51
  %541 = getelementptr inbounds i64, ptr %85, i64 %483
  store i64 %540, ptr %541, align 8, !tbaa !51
  %542 = mul i64 %483, %11
  %543 = getelementptr inbounds i8, ptr %112, i64 %542
  store double %507, ptr %543, align 1
  %544 = getelementptr inbounds nuw i8, ptr %543, i64 8
  store double %510, ptr %544, align 1
  br label %545

545:                                              ; preds = %532, %525, %527, %529, %531, %538
  %546 = add i64 %483, 1
  br label %547

547:                                              ; preds = %508, %514, %517, %545
  %548 = phi i64 [ %546, %545 ], [ %483, %517 ], [ %483, %514 ], [ %483, %508 ]
  %549 = add nsw i64 %482, 1
  %550 = icmp eq i64 %549, %362
  br i1 %550, label %.loopexit30, label %.preheader, !llvm.loop !202

551:                                              ; preds = %5, %261
  ret ptr %14
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_sparsematrix_get(ptr noundef readonly captures(none) %0, i64 noundef %1, i64 noundef %2, ptr noundef writeonly captures(none) %3) local_unnamed_addr #6 {
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %6 = load i64, ptr %5, align 8, !tbaa !139
  %7 = icmp slt i64 %1, 0
  br i1 %7, label %18, label %8

8:                                                ; preds = %4
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %10 = load i64, ptr %9, align 8, !tbaa !140
  %11 = icmp sge i64 %1, %10
  %12 = icmp slt i64 %2, 0
  %13 = or i1 %12, %11
  br i1 %13, label %18, label %14

14:                                               ; preds = %8
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %16 = load i64, ptr %15, align 8, !tbaa !141
  %17 = icmp slt i64 %2, %16
  br i1 %17, label %19, label %18

18:                                               ; preds = %14, %8, %4
  tail call void @buchar_sparse_index_error(i64 noundef %1, i64 noundef %2) #31
  unreachable

19:                                               ; preds = %14
  %20 = load ptr, ptr %0, align 8, !tbaa !54
  %21 = getelementptr inbounds nuw i64, ptr %20, i64 %1
  %22 = load i64, ptr %21, align 8, !tbaa !51
  %23 = getelementptr i8, ptr %21, i64 8
  %24 = load i64, ptr %23, align 8, !tbaa !51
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
  %34 = load ptr, ptr %25, align 8, !tbaa !72
  %35 = getelementptr inbounds i64, ptr %34, i64 %33
  %36 = load i64, ptr %35, align 8, !tbaa !51
  %37 = icmp eq i64 %36, %2
  %38 = icmp slt i64 %36, %2
  %39 = add i64 %33, 1
  %40 = select i1 %38, i64 %27, i64 %33
  %41 = select i1 %38, i64 %39, i64 %28
  br i1 %37, label %42, label %26, !llvm.loop !142

42:                                               ; preds = %30
  %43 = icmp sgt i64 %33, -1
  br i1 %43, label %44, label %.loopexit

44:                                               ; preds = %42
  %45 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %46 = load ptr, ptr %45, align 8, !tbaa !73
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
define dso_local void @buchar_linalg_spmv_c128(ptr noundef writeonly captures(none) %0, i64 noundef %1, ptr noalias noundef readonly captures(none) %2, ptr noalias noundef readonly captures(none) %3, ptr noundef readonly captures(none) %4, i64 noundef %5, ptr noundef readonly captures(none) %6, i64 noundef %7, i64 noundef %8, i64 noundef %9) local_unnamed_addr #22 {
  %11 = icmp sgt i64 %9, 0
  br i1 %11, label %12, label %.loopexit4

12:                                               ; preds = %10
  %13 = load i64, ptr %2, align 8, !tbaa !51
  br label %14

.loopexit4:                                       ; preds = %.loopexit, %10
  ret void

14:                                               ; preds = %12, %.loopexit
  %15 = phi i64 [ %19, %.loopexit ], [ %13, %12 ]
  %16 = phi i64 [ %17, %.loopexit ], [ 0, %12 ]
  %17 = add nuw nsw i64 %16, 1
  %18 = getelementptr inbounds nuw i64, ptr %2, i64 %17
  %19 = load i64, ptr %18, align 8, !tbaa !51
  %20 = icmp slt i64 %15, %19
  br i1 %20, label %.preheader, label %.loopexit

.loopexit:                                        ; preds = %56, %14
  %21 = phi <2 x double> [ zeroinitializer, %14 ], [ %69, %56 ]
  %22 = mul i64 %16, %1
  %23 = getelementptr inbounds { double, double }, ptr %0, i64 %22
  store <2 x double> %21, ptr %23, align 8, !tbaa !120
  %24 = icmp eq i64 %17, %9
  br i1 %24, label %.loopexit4, label %14, !llvm.loop !123

.preheader:                                       ; preds = %14, %56
  %25 = phi i64 [ %70, %56 ], [ %15, %14 ]
  %26 = phi <2 x double> [ %69, %56 ], [ zeroinitializer, %14 ]
  switch i64 %5, label %34 [
    i64 2, label %27
    i64 1, label %30
  ]

27:                                               ; preds = %.preheader
  %28 = getelementptr inbounds { double, double }, ptr %4, i64 %25
  %29 = load <2 x double>, ptr %28, align 8, !tbaa !120
  br label %39

30:                                               ; preds = %.preheader
  %31 = getelementptr inbounds double, ptr %4, i64 %25
  %32 = load double, ptr %31, align 8, !tbaa !120, !noalias !203
  %33 = insertelement <2 x double> <double poison, double 0.000000e+00>, double %32, i64 0
  br label %39

34:                                               ; preds = %.preheader
  %35 = getelementptr inbounds i64, ptr %4, i64 %25
  %36 = load i64, ptr %35, align 8, !tbaa !51, !noalias !203
  %37 = sitofp i64 %36 to double
  %38 = insertelement <2 x double> <double poison, double 0.000000e+00>, double %37, i64 0
  br label %39

39:                                               ; preds = %27, %30, %34
  %40 = phi <2 x double> [ %38, %34 ], [ %29, %27 ], [ %33, %30 ]
  %41 = getelementptr inbounds i64, ptr %3, i64 %25
  %42 = load i64, ptr %41, align 8, !tbaa !51
  %43 = mul i64 %42, %7
  switch i64 %8, label %52 [
    i64 2, label %44
    i64 1, label %49
  ]

44:                                               ; preds = %39
  %45 = getelementptr inbounds { double, double }, ptr %6, i64 %43
  %46 = load double, ptr %45, align 8, !tbaa !120
  %47 = getelementptr inbounds nuw i8, ptr %45, i64 8
  %48 = load double, ptr %47, align 8, !tbaa !120
  br label %56

49:                                               ; preds = %39
  %50 = getelementptr inbounds double, ptr %6, i64 %43
  %51 = load double, ptr %50, align 8, !tbaa !120, !noalias !206
  br label %56

52:                                               ; preds = %39
  %53 = getelementptr inbounds i64, ptr %6, i64 %43
  %54 = load i64, ptr %53, align 8, !tbaa !51, !noalias !206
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
  br i1 %71, label %.loopexit, label %.preheader, !llvm.loop !127
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @buchar_linalg_spmvt_c128(ptr noundef captures(none) %0, i64 noundef %1, ptr noalias noundef readonly captures(none) %2, ptr noalias noundef readonly captures(none) %3, ptr noundef readonly captures(none) %4, i64 noundef %5, ptr noundef readonly captures(none) %6, i64 noundef %7, i64 noundef %8, i64 noundef %9, i64 noundef %10) local_unnamed_addr #22 {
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
  br i1 %30, label %.loopexit6, label %23, !llvm.loop !209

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
  br i1 %58, label %18, label %32, !llvm.loop !159

.loopexit:                                        ; preds = %98, %74
  %59 = icmp eq i64 %78, %9
  br i1 %59, label %.loopexit5, label %.preheader, !llvm.loop !160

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
  %64 = load <2 x double>, ptr %63, align 8, !tbaa !120
  br label %74

65:                                               ; preds = %.preheader
  %66 = getelementptr inbounds double, ptr %6, i64 %61
  %67 = load double, ptr %66, align 8, !tbaa !120, !noalias !210
  %68 = insertelement <2 x double> <double poison, double 0.000000e+00>, double %67, i64 0
  br label %74

69:                                               ; preds = %.preheader
  %70 = getelementptr inbounds i64, ptr %6, i64 %61
  %71 = load i64, ptr %70, align 8, !tbaa !51, !noalias !210
  %72 = sitofp i64 %71 to double
  %73 = insertelement <2 x double> <double poison, double 0.000000e+00>, double %72, i64 0
  br label %74

74:                                               ; preds = %62, %65, %69
  %75 = phi <2 x double> [ %73, %69 ], [ %64, %62 ], [ %68, %65 ]
  %76 = getelementptr inbounds nuw i64, ptr %2, i64 %60
  %77 = load i64, ptr %76, align 8, !tbaa !51
  %78 = add nuw nsw i64 %60, 1
  %79 = getelementptr inbounds nuw i64, ptr %2, i64 %78
  %80 = load i64, ptr %79, align 8, !tbaa !51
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
  %88 = load double, ptr %87, align 8, !tbaa !120
  %89 = getelementptr inbounds nuw i8, ptr %87, i64 8
  %90 = load double, ptr %89, align 8, !tbaa !120
  br label %98

91:                                               ; preds = %84
  %92 = getelementptr inbounds double, ptr %4, i64 %85
  %93 = load double, ptr %92, align 8, !tbaa !120, !noalias !213
  br label %98

94:                                               ; preds = %84
  %95 = getelementptr inbounds i64, ptr %4, i64 %85
  %96 = load i64, ptr %95, align 8, !tbaa !51, !noalias !213
  %97 = sitofp i64 %96 to double
  br label %98

98:                                               ; preds = %86, %91, %94
  %99 = phi double [ %97, %94 ], [ %88, %86 ], [ %93, %91 ]
  %100 = phi double [ 0.000000e+00, %94 ], [ %90, %86 ], [ 0.000000e+00, %91 ]
  %101 = getelementptr inbounds i64, ptr %3, i64 %85
  %102 = load i64, ptr %101, align 8, !tbaa !51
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
  %114 = load <2 x double>, ptr %104, align 8, !tbaa !120
  %115 = fadd <2 x double> %114, %113
  store <2 x double> %115, ptr %104, align 8, !tbaa !120
  %116 = add nsw i64 %85, 1
  %117 = icmp eq i64 %116, %80
  br i1 %117, label %.loopexit, label %84, !llvm.loop !164
}

; Function Attrs: nounwind memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local void @buchar_linalg_sptranspose_c128(ptr dead_on_unwind noalias writable writeonly sret({ i32, i64 }) align 8 captures(none) %0, ptr noalias noundef writeonly captures(none) initializes((0, 8)) %1, ptr noalias noundef writeonly captures(none) initializes((0, 8)) %2, ptr noalias noundef writeonly captures(none) initializes((0, 8)) %3, ptr noalias noundef writeonly captures(none) initializes((0, 8)) %4, ptr noalias noundef readonly captures(none) %5, ptr noalias noundef readonly captures(none) %6, ptr noundef readonly captures(none) %7, i64 noundef %8, i64 noundef %9, i64 noundef %10) local_unnamed_addr #23 {
  %12 = alloca %struct.bucle_rt_workspace, align 8
  tail call void @llvm.experimental.noalias.scope.decl(metadata !216)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !219)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !221)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !223)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !225)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !227)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !229)
  store ptr null, ptr %1, align 8, !tbaa !231, !alias.scope !219, !noalias !232
  store ptr null, ptr %2, align 8, !tbaa !231, !alias.scope !221, !noalias !234
  store ptr null, ptr %3, align 8, !tbaa !112, !alias.scope !223, !noalias !235
  store i64 0, ptr %4, align 8, !tbaa !51, !alias.scope !225, !noalias !236
  %13 = getelementptr inbounds i64, ptr %5, i64 %8
  %14 = load i64, ptr %13, align 8, !tbaa !51, !alias.scope !227, !noalias !237
  call void @llvm.lifetime.start.p0(ptr nonnull %12) #31, !noalias !238
  %15 = add i64 %9, 1
  %16 = icmp ult i64 %15, 2305843009213693952
  br i1 %16, label %17, label %sparse_transpose_impl.exit.thread

17:                                               ; preds = %11
  %18 = shl nuw i64 %15, 3
  %19 = tail call i64 @llvm.umax.i64(i64 %18, i64 1)
  %20 = tail call ptr @bucle_pool_malloc(i64 noundef %19) #35, !noalias !238
  %21 = icmp eq ptr %20, null
  br i1 %21, label %sparse_transpose_impl.exit.thread, label %22

22:                                               ; preds = %17
  %23 = getelementptr inbounds nuw i8, ptr %12, i64 8
  store ptr %20, ptr %23, align 8, !tbaa !239, !noalias !238
  %24 = icmp ult i64 %14, 2305843009213693952
  br i1 %24, label %25, label %46

25:                                               ; preds = %22
  %26 = shl nuw i64 %14, 3
  %27 = tail call i64 @llvm.umax.i64(i64 %26, i64 1)
  %28 = tail call ptr @bucle_pool_malloc(i64 noundef %27) #35, !noalias !238
  %29 = icmp eq ptr %28, null
  br i1 %29, label %46, label %30

30:                                               ; preds = %25
  %31 = getelementptr inbounds nuw i8, ptr %12, i64 24
  store ptr %28, ptr %31, align 8, !tbaa !239, !noalias !238
  %32 = icmp samesign ugt i64 %14, 1152921504606846975
  br i1 %32, label %46, label %33

33:                                               ; preds = %30
  %34 = shl nuw i64 %14, 4
  %35 = tail call i64 @llvm.umax.i64(i64 %34, i64 1)
  %36 = tail call ptr @bucle_pool_malloc(i64 noundef %35) #35, !noalias !238
  %37 = icmp eq ptr %36, null
  br i1 %37, label %46, label %38

38:                                               ; preds = %33
  %39 = getelementptr inbounds nuw i8, ptr %12, i64 40
  store ptr %36, ptr %39, align 8, !tbaa !239, !noalias !238
  %40 = icmp slt i64 %9, 0
  br i1 %40, label %46, label %41

41:                                               ; preds = %38
  %42 = shl nuw i64 %9, 3
  %43 = tail call i64 @llvm.umax.i64(i64 %42, i64 1)
  %44 = tail call ptr @bucle_pool_malloc(i64 noundef %43) #35, !noalias !238
  %45 = icmp eq ptr %44, null
  br i1 %45, label %46, label %54

46:                                               ; preds = %41, %38, %33, %30, %25, %22
  %47 = phi i64 [ 2, %30 ], [ 1, %25 ], [ 3, %38 ], [ 2, %33 ], [ 1, %22 ], [ 3, %41 ]
  br label %48

48:                                               ; preds = %48, %46
  %49 = phi i64 [ 0, %46 ], [ %52, %48 ]
  %50 = getelementptr inbounds nuw %struct.bucle_rt_ws_block, ptr %23, i64 %49
  %51 = load ptr, ptr %50, align 8, !tbaa !239, !noalias !241
  tail call void @bucle_pool_free(ptr noundef %51), !noalias !241
  %52 = add nuw nsw i64 %49, 1
  %53 = icmp eq i64 %52, %47
  br i1 %53, label %sparse_transpose_impl.exit.thread, label %48, !llvm.loop !244

54:                                               ; preds = %41
  %55 = add nuw i64 %42, 8
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(1) %20, i8 0, i64 %55, i1 false), !tbaa !51, !noalias !238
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
  %71 = load i64, ptr %70, align 8, !tbaa !51, !alias.scope !229, !noalias !245
  %72 = getelementptr i64, ptr %20, i64 %71
  %73 = getelementptr i8, ptr %72, i64 8
  %74 = load i64, ptr %73, align 8, !tbaa !51, !noalias !238
  %75 = add i64 %74, 1
  store i64 %75, ptr %73, align 8, !tbaa !51, !noalias !238
  %76 = add nuw nsw i64 %68, 1
  %77 = add nuw nsw i64 %69, 1
  %78 = icmp eq i64 %77, %58
  br i1 %78, label %.loopexit13.i, label %67, !llvm.loop !246

.loopexit13.i:                                    ; preds = %67, %62, %54
  %79 = icmp eq i64 %9, 0
  br i1 %79, label %184, label %80

80:                                               ; preds = %.loopexit13.i
  %81 = load i64, ptr %20, align 8, !tbaa !51, !noalias !238
  %82 = and i64 %9, 7
  %83 = icmp samesign ult i64 %9, 8
  br i1 %83, label %140, label %84

84:                                               ; preds = %80
  %85 = and i64 %9, 9223372036854775800
  br label %154

86:                                               ; preds = %86, %60
  %87 = phi i64 [ 0, %60 ], [ %136, %86 ]
  %88 = getelementptr inbounds nuw i64, ptr %6, i64 %87
  %89 = load i64, ptr %88, align 8, !tbaa !51, !alias.scope !229, !noalias !245
  %90 = getelementptr i64, ptr %20, i64 %89
  %91 = getelementptr i8, ptr %90, i64 8
  %92 = load i64, ptr %91, align 8, !tbaa !51, !noalias !238
  %93 = add i64 %92, 1
  store i64 %93, ptr %91, align 8, !tbaa !51, !noalias !238
  %94 = getelementptr inbounds nuw i8, ptr %88, i64 8
  %95 = load i64, ptr %94, align 8, !tbaa !51, !alias.scope !229, !noalias !245
  %96 = getelementptr i64, ptr %20, i64 %95
  %97 = getelementptr i8, ptr %96, i64 8
  %98 = load i64, ptr %97, align 8, !tbaa !51, !noalias !238
  %99 = add i64 %98, 1
  store i64 %99, ptr %97, align 8, !tbaa !51, !noalias !238
  %100 = getelementptr inbounds nuw i8, ptr %88, i64 16
  %101 = load i64, ptr %100, align 8, !tbaa !51, !alias.scope !229, !noalias !245
  %102 = getelementptr i64, ptr %20, i64 %101
  %103 = getelementptr i8, ptr %102, i64 8
  %104 = load i64, ptr %103, align 8, !tbaa !51, !noalias !238
  %105 = add i64 %104, 1
  store i64 %105, ptr %103, align 8, !tbaa !51, !noalias !238
  %106 = getelementptr inbounds nuw i8, ptr %88, i64 24
  %107 = load i64, ptr %106, align 8, !tbaa !51, !alias.scope !229, !noalias !245
  %108 = getelementptr i64, ptr %20, i64 %107
  %109 = getelementptr i8, ptr %108, i64 8
  %110 = load i64, ptr %109, align 8, !tbaa !51, !noalias !238
  %111 = add i64 %110, 1
  store i64 %111, ptr %109, align 8, !tbaa !51, !noalias !238
  %112 = getelementptr inbounds nuw i8, ptr %88, i64 32
  %113 = load i64, ptr %112, align 8, !tbaa !51, !alias.scope !229, !noalias !245
  %114 = getelementptr i64, ptr %20, i64 %113
  %115 = getelementptr i8, ptr %114, i64 8
  %116 = load i64, ptr %115, align 8, !tbaa !51, !noalias !238
  %117 = add i64 %116, 1
  store i64 %117, ptr %115, align 8, !tbaa !51, !noalias !238
  %118 = getelementptr inbounds nuw i8, ptr %88, i64 40
  %119 = load i64, ptr %118, align 8, !tbaa !51, !alias.scope !229, !noalias !245
  %120 = getelementptr i64, ptr %20, i64 %119
  %121 = getelementptr i8, ptr %120, i64 8
  %122 = load i64, ptr %121, align 8, !tbaa !51, !noalias !238
  %123 = add i64 %122, 1
  store i64 %123, ptr %121, align 8, !tbaa !51, !noalias !238
  %124 = getelementptr inbounds nuw i8, ptr %88, i64 48
  %125 = load i64, ptr %124, align 8, !tbaa !51, !alias.scope !229, !noalias !245
  %126 = getelementptr i64, ptr %20, i64 %125
  %127 = getelementptr i8, ptr %126, i64 8
  %128 = load i64, ptr %127, align 8, !tbaa !51, !noalias !238
  %129 = add i64 %128, 1
  store i64 %129, ptr %127, align 8, !tbaa !51, !noalias !238
  %130 = getelementptr inbounds nuw i8, ptr %88, i64 56
  %131 = load i64, ptr %130, align 8, !tbaa !51, !alias.scope !229, !noalias !245
  %132 = getelementptr i64, ptr %20, i64 %131
  %133 = getelementptr i8, ptr %132, i64 8
  %134 = load i64, ptr %133, align 8, !tbaa !51, !noalias !238
  %135 = add i64 %134, 1
  store i64 %135, ptr %133, align 8, !tbaa !51, !noalias !238
  %136 = add nuw nsw i64 %87, 8
  %137 = icmp eq i64 %136, %61
  br i1 %137, label %62, label %86, !llvm.loop !247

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
  %150 = load i64, ptr %149, align 8, !tbaa !51, !noalias !238
  %151 = add i64 %150, %145
  store i64 %151, ptr %149, align 8, !tbaa !51, !noalias !238
  %152 = add nuw nsw i64 %147, 1
  %153 = icmp eq i64 %152, %82
  br i1 %153, label %.loopexit12.i, label %144, !llvm.loop !248

.loopexit12.i:                                    ; preds = %144, %138
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(1) %44, ptr noundef nonnull align 8 dereferenceable(1) %20, i64 %42, i1 false), !tbaa !51, !noalias !238
  br label %184

154:                                              ; preds = %154, %84
  %155 = phi i64 [ %81, %84 ], [ %182, %154 ]
  %156 = phi i64 [ 0, %84 ], [ %179, %154 ]
  %157 = getelementptr inbounds nuw i64, ptr %20, i64 %156
  %158 = getelementptr inbounds nuw i8, ptr %157, i64 8
  %159 = load i64, ptr %158, align 8, !tbaa !51, !noalias !238
  %160 = add i64 %159, %155
  store i64 %160, ptr %158, align 8, !tbaa !51, !noalias !238
  %161 = getelementptr inbounds nuw i8, ptr %157, i64 16
  %162 = load i64, ptr %161, align 8, !tbaa !51, !noalias !238
  %163 = add i64 %162, %160
  store i64 %163, ptr %161, align 8, !tbaa !51, !noalias !238
  %164 = getelementptr inbounds nuw i8, ptr %157, i64 24
  %165 = load i64, ptr %164, align 8, !tbaa !51, !noalias !238
  %166 = add i64 %165, %163
  store i64 %166, ptr %164, align 8, !tbaa !51, !noalias !238
  %167 = getelementptr inbounds nuw i8, ptr %157, i64 32
  %168 = load i64, ptr %167, align 8, !tbaa !51, !noalias !238
  %169 = add i64 %168, %166
  store i64 %169, ptr %167, align 8, !tbaa !51, !noalias !238
  %170 = getelementptr inbounds nuw i8, ptr %157, i64 40
  %171 = load i64, ptr %170, align 8, !tbaa !51, !noalias !238
  %172 = add i64 %171, %169
  store i64 %172, ptr %170, align 8, !tbaa !51, !noalias !238
  %173 = getelementptr inbounds nuw i8, ptr %157, i64 48
  %174 = load i64, ptr %173, align 8, !tbaa !51, !noalias !238
  %175 = add i64 %174, %172
  store i64 %175, ptr %173, align 8, !tbaa !51, !noalias !238
  %176 = getelementptr inbounds nuw i8, ptr %157, i64 56
  %177 = load i64, ptr %176, align 8, !tbaa !51, !noalias !238
  %178 = add i64 %177, %175
  store i64 %178, ptr %176, align 8, !tbaa !51, !noalias !238
  %179 = add nuw nsw i64 %156, 8
  %180 = getelementptr inbounds nuw i64, ptr %20, i64 %179
  %181 = load i64, ptr %180, align 8, !tbaa !51, !noalias !238
  %182 = add i64 %181, %178
  store i64 %182, ptr %180, align 8, !tbaa !51, !noalias !238
  %183 = icmp eq i64 %179, %85
  br i1 %183, label %138, label %154, !llvm.loop !249

184:                                              ; preds = %.loopexit12.i, %.loopexit13.i
  %185 = icmp sgt i64 %8, 0
  br i1 %185, label %186, label %sparse_transpose_impl.exit

186:                                              ; preds = %184
  %187 = load i64, ptr %5, align 8, !tbaa !51, !alias.scope !227, !noalias !237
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
  %198 = load i64, ptr %197, align 8, !tbaa !51, !alias.scope !229, !noalias !245
  %199 = getelementptr inbounds i64, ptr %44, i64 %198
  %200 = load i64, ptr %199, align 8, !tbaa !51, !noalias !238
  %201 = add i64 %200, 1
  store i64 %201, ptr %199, align 8, !tbaa !51, !noalias !238
  %202 = getelementptr inbounds i64, ptr %28, i64 %200
  store i64 %209, ptr %202, align 8, !tbaa !51, !noalias !238
  %203 = shl i64 %200, 4
  %204 = getelementptr i8, ptr %36, i64 %203
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %204, ptr noundef nonnull readonly align 1 dereferenceable(16) %196, i64 16, i1 false), !tbaa !172, !noalias !250
  br label %205

205:                                              ; preds = %207, %190, %188
  %206 = icmp eq i64 %210, %8
  br i1 %206, label %sparse_transpose_impl.exit, label %207, !llvm.loop !251

207:                                              ; preds = %205, %186
  %208 = phi i64 [ %212, %205 ], [ %187, %186 ]
  %209 = phi i64 [ %210, %205 ], [ 0, %186 ]
  %210 = add nuw nsw i64 %209, 1
  %211 = getelementptr inbounds nuw i64, ptr %5, i64 %210
  %212 = load i64, ptr %211, align 8, !tbaa !51, !alias.scope !227, !noalias !237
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
  %228 = load i64, ptr %227, align 8, !tbaa !51, !alias.scope !229, !noalias !245
  %229 = getelementptr inbounds i64, ptr %44, i64 %228
  %230 = load i64, ptr %229, align 8, !tbaa !51, !noalias !238
  %231 = add i64 %230, 1
  store i64 %231, ptr %229, align 8, !tbaa !51, !noalias !238
  %232 = getelementptr inbounds i64, ptr %28, i64 %230
  store i64 %209, ptr %232, align 8, !tbaa !51, !noalias !238
  %233 = shl i64 %230, 4
  %234 = getelementptr i8, ptr %36, i64 %233
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %234, ptr noundef nonnull readonly align 1 dereferenceable(16) %226, i64 16, i1 false), !tbaa !172, !noalias !250
  %235 = add i64 %222, %216
  %236 = shl i64 %235, 4
  %237 = getelementptr i8, ptr %7, i64 %236
  %238 = getelementptr i8, ptr %227, i64 8
  %239 = load i64, ptr %238, align 8, !tbaa !51, !alias.scope !229, !noalias !245
  %240 = getelementptr inbounds i64, ptr %44, i64 %239
  %241 = load i64, ptr %240, align 8, !tbaa !51, !noalias !238
  %242 = add i64 %241, 1
  store i64 %242, ptr %240, align 8, !tbaa !51, !noalias !238
  %243 = getelementptr inbounds i64, ptr %28, i64 %241
  store i64 %209, ptr %243, align 8, !tbaa !51, !noalias !238
  %244 = shl i64 %241, 4
  %245 = getelementptr i8, ptr %36, i64 %244
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %245, ptr noundef nonnull readonly align 1 dereferenceable(16) %237, i64 16, i1 false), !tbaa !172, !noalias !250
  %246 = add nsw i64 %223, 2
  %247 = add i64 %222, 2
  %248 = icmp eq i64 %247, %220
  br i1 %248, label %188, label %221, !llvm.loop !252

sparse_transpose_impl.exit.thread:                ; preds = %48, %11, %17
  store i32 1, ptr %0, align 8, !tbaa !33, !alias.scope !216, !noalias !253
  %249 = getelementptr inbounds nuw i8, ptr %0, i64 8
  store i64 0, ptr %249, align 8, !tbaa !51, !alias.scope !216, !noalias !253
  call void @llvm.lifetime.end.p0(ptr nonnull %12) #31, !noalias !238
  br label %.loopexit

sparse_transpose_impl.exit:                       ; preds = %205, %184
  tail call void @bucle_pool_free(ptr noundef %44), !noalias !238
  store ptr %20, ptr %1, align 8, !tbaa !231, !alias.scope !219, !noalias !232
  store ptr %28, ptr %2, align 8, !tbaa !231, !alias.scope !221, !noalias !234
  store ptr %36, ptr %3, align 8, !tbaa !112, !alias.scope !223, !noalias !235
  store i64 %14, ptr %4, align 8, !tbaa !51, !alias.scope !225, !noalias !236
  store i32 0, ptr %0, align 8, !tbaa !33, !alias.scope !216, !noalias !253
  %250 = getelementptr inbounds nuw i8, ptr %0, i64 8
  store i64 -1, ptr %250, align 8, !tbaa !51, !alias.scope !216, !noalias !253
  call void @llvm.lifetime.end.p0(ptr nonnull %12) #31, !noalias !238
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
  %280 = load <8 x double>, ptr %264, align 8, !tbaa !254
  %281 = load <8 x double>, ptr %268, align 8, !tbaa !254
  %282 = load <8 x double>, ptr %272, align 8, !tbaa !254
  %283 = load <8 x double>, ptr %276, align 8, !tbaa !254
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
  store double %285, ptr %264, align 8, !tbaa !254
  store double %286, ptr %265, align 8, !tbaa !254
  store double %287, ptr %266, align 8, !tbaa !254
  store double %288, ptr %267, align 8, !tbaa !254
  store double %290, ptr %268, align 8, !tbaa !254
  store double %291, ptr %269, align 8, !tbaa !254
  store double %292, ptr %270, align 8, !tbaa !254
  store double %293, ptr %271, align 8, !tbaa !254
  store double %295, ptr %272, align 8, !tbaa !254
  store double %296, ptr %273, align 8, !tbaa !254
  store double %297, ptr %274, align 8, !tbaa !254
  store double %298, ptr %275, align 8, !tbaa !254
  store double %300, ptr %276, align 8, !tbaa !254
  store double %301, ptr %277, align 8, !tbaa !254
  store double %302, ptr %278, align 8, !tbaa !254
  store double %303, ptr %279, align 8, !tbaa !254
  %304 = add nuw i64 %262, 16
  %305 = icmp eq i64 %304, %260
  br i1 %305, label %306, label %261, !llvm.loop !256

306:                                              ; preds = %261
  %307 = icmp samesign ult i64 %259, 5
  br i1 %307, label %.loopexit3.preheader, label %308, !prof !257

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
  %321 = load <8 x double>, ptr %317, align 8, !tbaa !254
  %322 = fneg <8 x double> %321
  %323 = extractelement <8 x double> %322, i64 0
  %324 = extractelement <8 x double> %322, i64 2
  %325 = extractelement <8 x double> %322, i64 4
  %326 = extractelement <8 x double> %322, i64 6
  store double %323, ptr %317, align 8, !tbaa !254
  store double %324, ptr %318, align 8, !tbaa !254
  store double %325, ptr %319, align 8, !tbaa !254
  store double %326, ptr %320, align 8, !tbaa !254
  %327 = add nuw i64 %315, 4
  %328 = icmp eq i64 %327, %313
  br i1 %328, label %.loopexit3.preheader, label %314, !llvm.loop !258

.loopexit3.preheader:                             ; preds = %314, %252, %306
  %.ph = phi i64 [ 0, %252 ], [ %260, %306 ], [ %313, %314 ]
  br label %.loopexit3

.loopexit3:                                       ; preds = %.loopexit3.preheader, %.loopexit3
  %329 = phi i64 [ %334, %.loopexit3 ], [ %.ph, %.loopexit3.preheader ]
  %330 = getelementptr inbounds nuw { double, double }, ptr %36, i64 %329
  %331 = getelementptr inbounds nuw i8, ptr %330, i64 8
  %332 = load double, ptr %331, align 8, !tbaa !254
  %333 = fneg double %332
  store double %333, ptr %331, align 8, !tbaa !254
  %334 = add nuw nsw i64 %329, 1
  %335 = icmp eq i64 %334, %14
  br i1 %335, label %.loopexit, label %.loopexit3, !llvm.loop !259

.loopexit:                                        ; preds = %.loopexit3, %sparse_transpose_impl.exit.thread, %sparse_transpose_impl.exit
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: readwrite)
declare void @llvm.experimental.noalias.scope.decl(metadata) #24

; Function Attrs: nounwind memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local void @buchar_linalg_spadd_c128(ptr dead_on_unwind noalias writable writeonly sret({ i32, i64 }) align 8 captures(none) %0, ptr noalias noundef writeonly captures(none) initializes((0, 8)) %1, ptr noalias noundef writeonly captures(none) initializes((0, 8)) %2, ptr noalias noundef writeonly captures(none) initializes((0, 8)) %3, ptr noalias noundef writeonly captures(none) initializes((0, 8)) %4, ptr noalias noundef readonly captures(none) %5, ptr noalias noundef readonly captures(none) %6, ptr noundef readonly captures(none) %7, i64 noundef %8, ptr noalias noundef readonly captures(none) %9, ptr noalias noundef readonly captures(none) %10, ptr noundef readonly captures(none) %11, i64 noundef %12, double noundef %13, i64 noundef %14) local_unnamed_addr #23 {
  %16 = alloca %struct.bucle_rt_workspace, align 8
  store ptr null, ptr %1, align 8, !tbaa !231
  store ptr null, ptr %2, align 8, !tbaa !231
  store ptr null, ptr %3, align 8, !tbaa !112
  store i64 0, ptr %4, align 8, !tbaa !51
  call void @llvm.lifetime.start.p0(ptr nonnull %16) #31
  %17 = getelementptr inbounds i64, ptr %5, i64 %14
  %18 = load i64, ptr %17, align 8, !tbaa !51
  %19 = getelementptr inbounds i64, ptr %9, i64 %14
  %20 = load i64, ptr %19, align 8, !tbaa !51
  %21 = add i64 %20, %18
  %22 = add i64 %14, 1
  %23 = icmp ult i64 %22, 2305843009213693952
  br i1 %23, label %24, label %.loopexit

24:                                               ; preds = %15
  %25 = shl nuw i64 %22, 3
  %26 = tail call i64 @llvm.umax.i64(i64 %25, i64 1)
  %27 = tail call ptr @bucle_pool_malloc(i64 noundef %26) #35
  %28 = icmp eq ptr %27, null
  br i1 %28, label %.loopexit, label %29

29:                                               ; preds = %24
  %30 = getelementptr inbounds nuw i8, ptr %16, i64 8
  store ptr %27, ptr %30, align 8, !tbaa !239
  %31 = icmp ult i64 %21, 2305843009213693952
  br i1 %31, label %32, label %53

32:                                               ; preds = %29
  %33 = shl nuw i64 %21, 3
  %34 = tail call i64 @llvm.umax.i64(i64 %33, i64 1)
  %35 = tail call ptr @bucle_pool_malloc(i64 noundef %34) #35
  %36 = icmp eq ptr %35, null
  br i1 %36, label %53, label %37

37:                                               ; preds = %32
  %38 = getelementptr inbounds nuw i8, ptr %16, i64 24
  store ptr %35, ptr %38, align 8, !tbaa !239
  %39 = icmp samesign ugt i64 %21, 1152921504606846975
  br i1 %39, label %53, label %40

40:                                               ; preds = %37
  %41 = shl nuw i64 %21, 4
  %42 = tail call i64 @llvm.umax.i64(i64 %41, i64 1)
  %43 = tail call ptr @bucle_pool_malloc(i64 noundef %42) #35
  %44 = icmp eq ptr %43, null
  br i1 %44, label %53, label %45

45:                                               ; preds = %40
  %46 = icmp sgt i64 %14, 0
  br i1 %46, label %47, label %.loopexit27

47:                                               ; preds = %45
  %48 = load i64, ptr %5, align 8, !tbaa !51
  %49 = load i64, ptr %9, align 8, !tbaa !51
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
  %58 = load ptr, ptr %57, align 8, !tbaa !239, !noalias !260
  tail call void @bucle_pool_free(ptr noundef %58), !noalias !260
  %59 = add nuw nsw i64 %56, 1
  %60 = icmp eq i64 %59, %54
  br i1 %60, label %.loopexit, label %55, !llvm.loop !263

.loopexit22:                                      ; preds = %315, %252, %.loopexit24
  %61 = phi i64 [ %221, %.loopexit24 ], [ %253, %252 ], [ %320, %315 ]
  %62 = icmp eq i64 %71, %14
  br i1 %62, label %.loopexit27, label %65, !llvm.loop !264

.loopexit27:                                      ; preds = %.loopexit22, %45
  %63 = phi i64 [ 0, %45 ], [ %61, %.loopexit22 ]
  %64 = getelementptr inbounds i64, ptr %27, i64 %14
  store i64 %63, ptr %64, align 8, !tbaa !51
  store ptr %27, ptr %1, align 8, !tbaa !231
  store ptr %35, ptr %2, align 8, !tbaa !231
  store ptr %43, ptr %3, align 8, !tbaa !112
  store i64 %63, ptr %4, align 8, !tbaa !51
  br label %.loopexit

65:                                               ; preds = %47, %.loopexit22
  %66 = phi i64 [ %75, %.loopexit22 ], [ %49, %47 ]
  %67 = phi i64 [ %73, %.loopexit22 ], [ %48, %47 ]
  %68 = phi i64 [ %61, %.loopexit22 ], [ 0, %47 ]
  %69 = phi i64 [ %71, %.loopexit22 ], [ 0, %47 ]
  %70 = getelementptr inbounds nuw i64, ptr %27, i64 %69
  store i64 %68, ptr %70, align 8, !tbaa !51
  %71 = add nuw nsw i64 %69, 1
  %72 = getelementptr inbounds nuw i64, ptr %5, i64 %71
  %73 = load i64, ptr %72, align 8, !tbaa !51
  %74 = getelementptr inbounds nuw i64, ptr %9, i64 %71
  %75 = load i64, ptr %74, align 8, !tbaa !51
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
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 8 %85, ptr align 8 %87, i64 %89, i1 false), !tbaa !51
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
  %98 = load double, ptr %97, align 8, !tbaa !120, !noalias !265
  br label %108

99:                                               ; preds = %93
  %100 = getelementptr inbounds { double, double }, ptr %7, i64 %79
  %101 = load double, ptr %100, align 8, !tbaa !120
  %102 = getelementptr inbounds nuw i8, ptr %100, i64 8
  %103 = load double, ptr %102, align 8, !tbaa !120
  br label %108

104:                                              ; preds = %93
  %105 = getelementptr inbounds i64, ptr %7, i64 %79
  %106 = load i64, ptr %105, align 8, !tbaa !51, !noalias !265
  %107 = sitofp i64 %106 to double
  br label %108

108:                                              ; preds = %104, %99, %96
  %109 = phi double [ 0.000000e+00, %104 ], [ %103, %99 ], [ 0.000000e+00, %96 ]
  %110 = phi double [ %107, %104 ], [ %101, %99 ], [ %98, %96 ]
  store double %110, ptr %95, align 8, !tbaa !120
  %111 = getelementptr inbounds nuw i8, ptr %95, i64 8
  store double %109, ptr %111, align 8, !tbaa !120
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
  %121 = load i64, ptr %120, align 8, !tbaa !51
  %122 = getelementptr inbounds i64, ptr %10, i64 %118
  %123 = load i64, ptr %122, align 8, !tbaa !51
  %124 = icmp slt i64 %121, %123
  br i1 %124, label %125, label %146

125:                                              ; preds = %.preheader25
  %126 = getelementptr inbounds i64, ptr %35, i64 %117
  store i64 %121, ptr %126, align 8, !tbaa !51
  %127 = add i64 %117, 1
  %128 = getelementptr inbounds { double, double }, ptr %43, i64 %117
  %129 = add nsw i64 %119, 1
  switch i64 %8, label %138 [
    i64 2, label %130
    i64 1, label %135
  ]

130:                                              ; preds = %125
  %131 = getelementptr inbounds { double, double }, ptr %7, i64 %119
  %132 = load double, ptr %131, align 8, !tbaa !120
  %133 = getelementptr inbounds nuw i8, ptr %131, i64 8
  %134 = load double, ptr %133, align 8, !tbaa !120
  br label %142

135:                                              ; preds = %125
  %136 = getelementptr inbounds double, ptr %7, i64 %119
  %137 = load double, ptr %136, align 8, !tbaa !120, !noalias !268
  br label %142

138:                                              ; preds = %125
  %139 = getelementptr inbounds i64, ptr %7, i64 %119
  %140 = load i64, ptr %139, align 8, !tbaa !51, !noalias !268
  %141 = sitofp i64 %140 to double
  br label %142

142:                                              ; preds = %130, %135, %138
  %143 = phi double [ %141, %138 ], [ %132, %130 ], [ %137, %135 ]
  %144 = phi double [ 0.000000e+00, %138 ], [ %134, %130 ], [ 0.000000e+00, %135 ]
  store double %143, ptr %128, align 8, !tbaa !120
  %145 = getelementptr inbounds nuw i8, ptr %128, i64 8
  store double %144, ptr %145, align 8, !tbaa !120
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
  %152 = load double, ptr %151, align 8, !tbaa !120
  %153 = getelementptr inbounds nuw i8, ptr %151, i64 8
  %154 = load double, ptr %153, align 8, !tbaa !120
  %.pre50 = fmul double %13, %154
  br label %162

155:                                              ; preds = %148
  %156 = getelementptr inbounds double, ptr %11, i64 %118
  %157 = load double, ptr %156, align 8, !tbaa !120, !noalias !271
  br label %162

158:                                              ; preds = %148
  %159 = getelementptr inbounds i64, ptr %11, i64 %118
  %160 = load i64, ptr %159, align 8, !tbaa !51, !noalias !271
  %161 = sitofp i64 %160 to double
  br label %162

162:                                              ; preds = %150, %155, %158
  %.pre-phi51 = phi double [ %.pre50, %150 ], [ %50, %155 ], [ %50, %158 ]
  %163 = phi double [ %152, %150 ], [ %157, %155 ], [ %161, %158 ]
  %164 = fmul double %13, %163
  %165 = getelementptr inbounds i64, ptr %35, i64 %117
  store i64 %123, ptr %165, align 8, !tbaa !51
  %166 = add i64 %117, 1
  %167 = getelementptr inbounds { double, double }, ptr %43, i64 %117
  store double %164, ptr %167, align 8, !tbaa !120
  %168 = getelementptr inbounds nuw i8, ptr %167, i64 8
  store double %.pre-phi51, ptr %168, align 8, !tbaa !120
  br label %214

169:                                              ; preds = %146
  switch i64 %12, label %178 [
    i64 2, label %170
    i64 1, label %175
  ]

170:                                              ; preds = %169
  %171 = getelementptr inbounds { double, double }, ptr %11, i64 %118
  %172 = load double, ptr %171, align 8, !tbaa !120
  %173 = getelementptr inbounds nuw i8, ptr %171, i64 8
  %174 = load double, ptr %173, align 8, !tbaa !120
  %.pre52 = fmul double %13, %174
  br label %182

175:                                              ; preds = %169
  %176 = getelementptr inbounds double, ptr %11, i64 %118
  %177 = load double, ptr %176, align 8, !tbaa !120, !noalias !274
  br label %182

178:                                              ; preds = %169
  %179 = getelementptr inbounds i64, ptr %11, i64 %118
  %180 = load i64, ptr %179, align 8, !tbaa !51, !noalias !274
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
  %187 = load double, ptr %186, align 8, !tbaa !120
  %188 = getelementptr inbounds nuw i8, ptr %186, i64 8
  %189 = load double, ptr %188, align 8, !tbaa !120
  br label %197

190:                                              ; preds = %182
  %191 = getelementptr inbounds double, ptr %7, i64 %119
  %192 = load double, ptr %191, align 8, !tbaa !120, !noalias !277
  br label %197

193:                                              ; preds = %182
  %194 = getelementptr inbounds i64, ptr %7, i64 %119
  %195 = load i64, ptr %194, align 8, !tbaa !51, !noalias !277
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
  store i64 %121, ptr %206, align 8, !tbaa !51
  %207 = add i64 %117, 1
  %208 = getelementptr inbounds { double, double }, ptr %43, i64 %117
  store double %200, ptr %208, align 8, !tbaa !120
  %209 = getelementptr inbounds nuw i8, ptr %208, i64 8
  store double %201, ptr %209, align 8, !tbaa !120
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
  br i1 %220, label %.preheader25, label %.loopexit26, !llvm.loop !280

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
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 8 %225, ptr align 8 %227, i64 %229, i1 false), !tbaa !51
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
  %236 = load double, ptr %235, align 8, !tbaa !120, !noalias !281
  br label %246

237:                                              ; preds = %233
  %238 = getelementptr inbounds { double, double }, ptr %11, i64 %80
  %239 = load double, ptr %238, align 8, !tbaa !120
  %240 = getelementptr inbounds nuw i8, ptr %238, i64 8
  %241 = load double, ptr %240, align 8, !tbaa !120
  %.pre48 = fmul double %13, %241
  br label %246

242:                                              ; preds = %233
  %243 = getelementptr inbounds i64, ptr %11, i64 %80
  %244 = load i64, ptr %243, align 8, !tbaa !51, !noalias !281
  %245 = sitofp i64 %244 to double
  br label %246

246:                                              ; preds = %242, %237, %234
  %.pre-phi49 = phi double [ %50, %242 ], [ %.pre48, %237 ], [ %50, %234 ]
  %247 = phi double [ %245, %242 ], [ %239, %237 ], [ %236, %234 ]
  %248 = fmul double %13, %247
  %249 = add i64 %221, 1
  %250 = getelementptr inbounds { double, double }, ptr %43, i64 %221
  store double %248, ptr %250, align 8, !tbaa !120
  %251 = getelementptr inbounds nuw i8, ptr %250, i64 8
  store double %.pre-phi49, ptr %251, align 8, !tbaa !120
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
  %262 = load <2 x double>, ptr %261, align 8, !tbaa !120
  store <2 x double> %262, ptr %259, align 8, !tbaa !120
  %263 = getelementptr inbounds { double, double }, ptr %7, i64 %260
  %264 = load double, ptr %263, align 8, !tbaa !120
  %265 = getelementptr inbounds nuw i8, ptr %263, i64 8
  %266 = load double, ptr %265, align 8, !tbaa !120
  br label %280

.thread19:                                        ; preds = %.preheader23
  %267 = getelementptr inbounds double, ptr %7, i64 %258
  %268 = load double, ptr %267, align 8, !tbaa !120, !noalias !265
  %269 = insertelement <2 x double> <double poison, double 0.000000e+00>, double %268, i64 0
  store <2 x double> %269, ptr %259, align 8, !tbaa !120
  %270 = getelementptr inbounds double, ptr %7, i64 %260
  %271 = load double, ptr %270, align 8, !tbaa !120, !noalias !265
  br label %280

272:                                              ; preds = %.preheader23
  %273 = getelementptr inbounds i64, ptr %7, i64 %258
  %274 = load i64, ptr %273, align 8, !tbaa !51, !noalias !265
  %275 = sitofp i64 %274 to double
  store double %275, ptr %259, align 8, !tbaa !120
  %276 = getelementptr inbounds nuw i8, ptr %259, i64 8
  store double 0.000000e+00, ptr %276, align 8, !tbaa !120
  %277 = getelementptr inbounds i64, ptr %7, i64 %260
  %278 = load i64, ptr %277, align 8, !tbaa !51, !noalias !265
  %279 = sitofp i64 %278 to double
  br label %280

280:                                              ; preds = %272, %.thread, %.thread19
  %281 = phi double [ 0.000000e+00, %272 ], [ %266, %.thread ], [ 0.000000e+00, %.thread19 ]
  %282 = phi double [ %279, %272 ], [ %264, %.thread ], [ %271, %.thread19 ]
  %283 = add i64 %257, 2
  %284 = getelementptr i8, ptr %259, i64 16
  %285 = add nsw i64 %258, 2
  store double %282, ptr %284, align 8, !tbaa !120
  %286 = getelementptr i8, ptr %259, i64 24
  store double %281, ptr %286, align 8, !tbaa !120
  %287 = icmp eq i64 %285, %73
  br i1 %287, label %.loopexit24, label %.preheader23, !llvm.loop !284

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
  %292 = load <2 x double>, ptr %290, align 8, !tbaa !120
  %293 = fmul <2 x double> %52, %292
  store <2 x double> %293, ptr %291, align 8, !tbaa !120
  %294 = getelementptr i8, ptr %290, i64 16
  %295 = load double, ptr %294, align 8, !tbaa !120
  %296 = getelementptr i8, ptr %290, i64 24
  %297 = load double, ptr %296, align 8, !tbaa !120
  %.pre = fmul double %13, %297
  br label %315

.thread21:                                        ; preds = %.preheader
  %298 = getelementptr inbounds double, ptr %11, i64 %289
  %299 = load double, ptr %298, align 8, !tbaa !120, !noalias !281
  %300 = fmul double %13, %299
  %301 = getelementptr inbounds { double, double }, ptr %43, i64 %288
  store double %300, ptr %301, align 8, !tbaa !120
  %302 = getelementptr inbounds nuw i8, ptr %301, i64 8
  store double %50, ptr %302, align 8, !tbaa !120
  %303 = getelementptr i8, ptr %298, i64 8
  %304 = load double, ptr %303, align 8, !tbaa !120, !noalias !281
  br label %315

305:                                              ; preds = %.preheader
  %306 = getelementptr inbounds i64, ptr %11, i64 %289
  %307 = load i64, ptr %306, align 8, !tbaa !51, !noalias !281
  %308 = sitofp i64 %307 to double
  %309 = fmul double %13, %308
  %310 = getelementptr inbounds { double, double }, ptr %43, i64 %288
  store double %309, ptr %310, align 8, !tbaa !120
  %311 = getelementptr inbounds nuw i8, ptr %310, i64 8
  store double %50, ptr %311, align 8, !tbaa !120
  %312 = getelementptr i8, ptr %306, i64 8
  %313 = load i64, ptr %312, align 8, !tbaa !51, !noalias !281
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
  store double %318, ptr %321, align 8, !tbaa !120
  %322 = getelementptr i8, ptr %317, i64 24
  store double %.pre-phi, ptr %322, align 8, !tbaa !120
  %323 = icmp eq i64 %319, %75
  br i1 %323, label %.loopexit22, label %.preheader, !llvm.loop !285

.loopexit:                                        ; preds = %55, %15, %24, %.loopexit27
  %324 = phi i32 [ 0, %.loopexit27 ], [ 1, %15 ], [ 1, %24 ], [ 1, %55 ]
  %325 = phi i64 [ -1, %.loopexit27 ], [ %14, %15 ], [ %14, %24 ], [ %14, %55 ]
  store i32 %324, ptr %0, align 8, !tbaa !33
  %326 = getelementptr inbounds nuw i8, ptr %0, i64 8
  store i64 %325, ptr %326, align 8, !tbaa !51
  call void @llvm.lifetime.end.p0(ptr nonnull %16) #31
  ret void
}

; Function Attrs: nounwind memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local void @buchar_linalg_spmm_c128(ptr dead_on_unwind noalias writable writeonly sret({ i32, i64 }) align 8 captures(none) %0, ptr noalias noundef writeonly captures(none) initializes((0, 8)) %1, ptr noalias noundef writeonly captures(none) initializes((0, 8)) %2, ptr noalias noundef writeonly captures(none) initializes((0, 8)) %3, ptr noalias noundef writeonly captures(none) initializes((0, 8)) %4, ptr noalias noundef readonly captures(none) %5, ptr noalias noundef readonly captures(none) %6, ptr noundef readonly captures(none) %7, i64 noundef %8, ptr noalias noundef readonly captures(none) %9, ptr noalias noundef readonly captures(none) %10, ptr noundef readonly captures(none) %11, i64 noundef %12, i64 noundef %13, i64 noundef %14) local_unnamed_addr #23 {
  %16 = alloca %struct.bucle_rt_workspace, align 8
  store ptr null, ptr %1, align 8, !tbaa !231
  store ptr null, ptr %2, align 8, !tbaa !231
  store ptr null, ptr %3, align 8, !tbaa !112
  store i64 0, ptr %4, align 8, !tbaa !51
  call void @llvm.lifetime.start.p0(ptr nonnull %16) #31
  %17 = add i64 %13, 1
  %18 = icmp ult i64 %17, 2305843009213693952
  br i1 %18, label %19, label %.loopexit

19:                                               ; preds = %15
  %20 = shl nuw i64 %17, 3
  %21 = tail call i64 @llvm.umax.i64(i64 %20, i64 1)
  %22 = tail call ptr @bucle_pool_malloc(i64 noundef %21) #35
  %23 = icmp eq ptr %22, null
  br i1 %23, label %.loopexit, label %24

24:                                               ; preds = %19
  %25 = getelementptr inbounds nuw i8, ptr %16, i64 8
  store ptr %22, ptr %25, align 8, !tbaa !239
  %26 = icmp ult i64 %14, 2305843009213693952
  br i1 %26, label %27, label %44

27:                                               ; preds = %24
  %28 = shl nuw i64 %14, 3
  %29 = tail call i64 @llvm.umax.i64(i64 %28, i64 1)
  %30 = tail call ptr @bucle_pool_malloc(i64 noundef %29) #35
  %31 = icmp eq ptr %30, null
  br i1 %31, label %44, label %32

32:                                               ; preds = %27
  %33 = getelementptr inbounds nuw i8, ptr %16, i64 24
  store ptr %30, ptr %33, align 8, !tbaa !239
  %34 = icmp samesign ugt i64 %14, 1152921504606846975
  br i1 %34, label %44, label %35

35:                                               ; preds = %32
  %36 = shl nuw i64 %14, 4
  %37 = tail call i64 @llvm.umax.i64(i64 %36, i64 1)
  %38 = tail call ptr @bucle_pool_malloc(i64 noundef %37) #35
  %39 = icmp eq ptr %38, null
  br i1 %39, label %44, label %40

40:                                               ; preds = %35
  %41 = getelementptr inbounds nuw i8, ptr %16, i64 40
  store ptr %38, ptr %41, align 8, !tbaa !239
  %42 = icmp eq i64 %14, 0
  br i1 %42, label %52, label %43

43:                                               ; preds = %40
  tail call void @llvm.memset.p0.i64(ptr nonnull align 8 %30, i8 -1, i64 %28, i1 false), !tbaa !51
  br label %52

44:                                               ; preds = %35, %32, %27, %24
  %45 = phi i64 [ 2, %35 ], [ 1, %24 ], [ 1, %27 ], [ 2, %32 ]
  br label %46

46:                                               ; preds = %44, %46
  %47 = phi i64 [ 0, %44 ], [ %50, %46 ]
  %48 = getelementptr inbounds nuw %struct.bucle_rt_ws_block, ptr %25, i64 %47
  %49 = load ptr, ptr %48, align 8, !tbaa !239, !noalias !286
  tail call void @bucle_pool_free(ptr noundef %49), !noalias !286
  %50 = add nuw nsw i64 %47, 1
  %51 = icmp eq i64 %50, %45
  br i1 %51, label %.loopexit, label %46, !llvm.loop !289

52:                                               ; preds = %43, %40
  %53 = icmp sgt i64 %13, 0
  br i1 %53, label %56, label %54

54:                                               ; preds = %52
  %55 = getelementptr inbounds i64, ptr %22, i64 %13
  store i64 0, ptr %55, align 8, !tbaa !51
  br label %63

56:                                               ; preds = %52
  %57 = load i64, ptr %5, align 8, !tbaa !51
  br label %81

.loopexit65:                                      ; preds = %.loopexit61, %81
  %58 = phi i64 [ %83, %81 ], [ %123, %.loopexit61 ]
  %59 = icmp eq i64 %86, %13
  br i1 %59, label %60, label %81, !llvm.loop !290

60:                                               ; preds = %.loopexit65
  %61 = getelementptr inbounds nuw i64, ptr %22, i64 %13
  store i64 %58, ptr %61, align 8, !tbaa !51
  %62 = icmp ult i64 %58, 2305843009213693952
  br i1 %62, label %63, label %166

63:                                               ; preds = %60, %54
  %64 = phi i64 [ 0, %54 ], [ %58, %60 ]
  %65 = shl nuw i64 %64, 3
  %66 = tail call i64 @llvm.umax.i64(i64 %65, i64 1)
  %67 = tail call ptr @bucle_pool_malloc(i64 noundef %66) #35
  %68 = icmp eq ptr %67, null
  br i1 %68, label %166, label %69

69:                                               ; preds = %63
  %70 = getelementptr inbounds nuw i8, ptr %16, i64 56
  store ptr %67, ptr %70, align 8, !tbaa !239
  %71 = icmp samesign ugt i64 %64, 1152921504606846975
  br i1 %71, label %166, label %72

72:                                               ; preds = %69
  %73 = shl nuw i64 %64, 4
  %74 = tail call i64 @llvm.umax.i64(i64 %73, i64 1)
  %75 = tail call ptr @bucle_pool_malloc(i64 noundef %74) #35
  %76 = icmp eq ptr %75, null
  br i1 %76, label %166, label %77

77:                                               ; preds = %72
  br i1 %42, label %174, label %78

78:                                               ; preds = %77
  %79 = tail call i64 @llvm.smax.i64(i64 %14, i64 1)
  %80 = shl nuw nsw i64 %79, 3
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(1) %30, i8 -1, i64 %80, i1 false), !tbaa !51
  br label %174

81:                                               ; preds = %56, %.loopexit65
  %82 = phi i64 [ %88, %.loopexit65 ], [ %57, %56 ]
  %83 = phi i64 [ %58, %.loopexit65 ], [ 0, %56 ]
  %84 = phi i64 [ %86, %.loopexit65 ], [ 0, %56 ]
  %85 = getelementptr inbounds nuw i64, ptr %22, i64 %84
  store i64 %83, ptr %85, align 8, !tbaa !51
  %86 = add nuw nsw i64 %84, 1
  %87 = getelementptr inbounds nuw i64, ptr %5, i64 %86
  %88 = load i64, ptr %87, align 8, !tbaa !51
  %89 = icmp slt i64 %82, %88
  br i1 %89, label %.preheader64, label %.loopexit65

.preheader64:                                     ; preds = %81, %.loopexit61
  %90 = phi i64 [ %123, %.loopexit61 ], [ %83, %81 ]
  %91 = phi i64 [ %124, %.loopexit61 ], [ %82, %81 ]
  %92 = getelementptr inbounds i64, ptr %6, i64 %91
  %93 = load i64, ptr %92, align 8, !tbaa !51
  %94 = getelementptr inbounds i64, ptr %9, i64 %93
  %95 = load i64, ptr %94, align 8, !tbaa !51
  %96 = getelementptr i8, ptr %94, i64 8
  %97 = load i64, ptr %96, align 8, !tbaa !51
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
  %107 = load i64, ptr %106, align 8, !tbaa !51
  %108 = getelementptr inbounds i64, ptr %30, i64 %107
  %109 = load i64, ptr %108, align 8, !tbaa !51
  %110 = icmp eq i64 %109, %84
  br i1 %110, label %113, label %111

111:                                              ; preds = %.preheader62
  store i64 %84, ptr %108, align 8, !tbaa !51
  %112 = add i64 %103, 1
  br label %113

113:                                              ; preds = %111, %.preheader62
  %114 = phi i64 [ %112, %111 ], [ %103, %.preheader62 ]
  %115 = add nsw i64 %104, 1
  %116 = add nuw nsw i64 %105, 1
  %117 = icmp eq i64 %116, %101
  br i1 %117, label %.loopexit63, label %.preheader62, !llvm.loop !291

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
  br i1 %125, label %.loopexit65, label %.preheader64, !llvm.loop !292

.preheader60:                                     ; preds = %.loopexit63, %162
  %126 = phi i64 [ %163, %162 ], [ %119, %.loopexit63 ]
  %127 = phi i64 [ %164, %162 ], [ %120, %.loopexit63 ]
  %128 = getelementptr inbounds i64, ptr %10, i64 %127
  %129 = load i64, ptr %128, align 8, !tbaa !51
  %130 = getelementptr inbounds i64, ptr %30, i64 %129
  %131 = load i64, ptr %130, align 8, !tbaa !51
  %132 = icmp eq i64 %131, %84
  br i1 %132, label %135, label %133

133:                                              ; preds = %.preheader60
  store i64 %84, ptr %130, align 8, !tbaa !51
  %134 = add i64 %126, 1
  br label %135

135:                                              ; preds = %133, %.preheader60
  %136 = phi i64 [ %134, %133 ], [ %126, %.preheader60 ]
  %137 = getelementptr i8, ptr %128, i64 8
  %138 = load i64, ptr %137, align 8, !tbaa !51
  %139 = getelementptr inbounds i64, ptr %30, i64 %138
  %140 = load i64, ptr %139, align 8, !tbaa !51
  %141 = icmp eq i64 %140, %84
  br i1 %141, label %144, label %142

142:                                              ; preds = %135
  store i64 %84, ptr %139, align 8, !tbaa !51
  %143 = add i64 %136, 1
  br label %144

144:                                              ; preds = %142, %135
  %145 = phi i64 [ %143, %142 ], [ %136, %135 ]
  %146 = getelementptr i8, ptr %128, i64 16
  %147 = load i64, ptr %146, align 8, !tbaa !51
  %148 = getelementptr inbounds i64, ptr %30, i64 %147
  %149 = load i64, ptr %148, align 8, !tbaa !51
  %150 = icmp eq i64 %149, %84
  br i1 %150, label %153, label %151

151:                                              ; preds = %144
  store i64 %84, ptr %148, align 8, !tbaa !51
  %152 = add i64 %145, 1
  br label %153

153:                                              ; preds = %151, %144
  %154 = phi i64 [ %152, %151 ], [ %145, %144 ]
  %155 = getelementptr i8, ptr %128, i64 24
  %156 = load i64, ptr %155, align 8, !tbaa !51
  %157 = getelementptr inbounds i64, ptr %30, i64 %156
  %158 = load i64, ptr %157, align 8, !tbaa !51
  %159 = icmp eq i64 %158, %84
  br i1 %159, label %162, label %160

160:                                              ; preds = %153
  store i64 %84, ptr %157, align 8, !tbaa !51
  %161 = add i64 %154, 1
  br label %162

162:                                              ; preds = %160, %153
  %163 = phi i64 [ %161, %160 ], [ %154, %153 ]
  %164 = add nsw i64 %127, 4
  %165 = icmp eq i64 %164, %97
  br i1 %165, label %.loopexit61, label %.preheader60, !llvm.loop !293

166:                                              ; preds = %72, %69, %63, %60
  %167 = phi i64 [ 4, %69 ], [ 3, %63 ], [ 4, %72 ], [ 3, %60 ]
  br label %168

168:                                              ; preds = %166, %168
  %169 = phi i64 [ 0, %166 ], [ %172, %168 ]
  %170 = getelementptr inbounds nuw %struct.bucle_rt_ws_block, ptr %25, i64 %169
  %171 = load ptr, ptr %170, align 8, !tbaa !239, !noalias !294
  tail call void @bucle_pool_free(ptr noundef %171), !noalias !294
  %172 = add nuw nsw i64 %169, 1
  %173 = icmp eq i64 %172, %167
  br i1 %173, label %.loopexit, label %168, !llvm.loop !297

174:                                              ; preds = %78, %77
  br i1 %53, label %175, label %.loopexit59

175:                                              ; preds = %174
  %176 = load i64, ptr %5, align 8, !tbaa !51
  br label %178

.loopexit52:                                      ; preds = %.preheader51, %.loopexit54, %.loopexit56
  %177 = icmp eq i64 %182, %13
  br i1 %177, label %.loopexit59, label %178, !llvm.loop !298

.loopexit59:                                      ; preds = %.loopexit52, %174
  tail call void @bucle_pool_free(ptr noundef %30)
  tail call void @bucle_pool_free(ptr noundef %38)
  store ptr %22, ptr %1, align 8, !tbaa !231
  store ptr %67, ptr %2, align 8, !tbaa !231
  store ptr %75, ptr %3, align 8, !tbaa !112
  store i64 %64, ptr %4, align 8, !tbaa !51
  br label %.loopexit

178:                                              ; preds = %175, %.loopexit52
  %179 = phi i64 [ %184, %.loopexit52 ], [ %176, %175 ]
  %180 = phi i64 [ %182, %.loopexit52 ], [ 0, %175 ]
  %181 = phi i64 [ %186, %.loopexit52 ], [ 0, %175 ]
  %182 = add nuw nsw i64 %180, 1
  %183 = getelementptr inbounds nuw i64, ptr %5, i64 %182
  %184 = load i64, ptr %183, align 8, !tbaa !51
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
  %196 = load i64, ptr %195, align 8, !tbaa !51
  br label %197

197:                                              ; preds = %202, %194
  %198 = phi i64 [ %204, %202 ], [ %181, %194 ]
  %199 = getelementptr inbounds i64, ptr %67, i64 %198
  %200 = load i64, ptr %199, align 8, !tbaa !51
  %201 = icmp sgt i64 %200, %196
  br i1 %201, label %202, label %206

202:                                              ; preds = %197
  %203 = getelementptr i8, ptr %199, i64 8
  store i64 %200, ptr %203, align 8, !tbaa !51
  %204 = add i64 %198, -1
  %205 = icmp slt i64 %204, %181
  br i1 %205, label %206, label %197, !llvm.loop !299

206:                                              ; preds = %197, %202
  %207 = phi i64 [ %204, %202 ], [ %198, %197 ]
  %208 = getelementptr i64, ptr %67, i64 %207
  %209 = getelementptr i8, ptr %208, i64 8
  store i64 %196, ptr %209, align 8, !tbaa !51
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
  %218 = load i64, ptr %217, align 8, !tbaa !51
  switch i64 %8, label %226 [
    i64 2, label %219
    i64 1, label %222
  ]

219:                                              ; preds = %.preheader57
  %220 = getelementptr inbounds { double, double }, ptr %7, i64 %215
  %221 = load <2 x double>, ptr %220, align 8, !tbaa !120
  br label %231

222:                                              ; preds = %.preheader57
  %223 = getelementptr inbounds double, ptr %7, i64 %215
  %224 = load double, ptr %223, align 8, !tbaa !120, !noalias !300
  %225 = insertelement <2 x double> <double poison, double 0.000000e+00>, double %224, i64 0
  br label %231

226:                                              ; preds = %.preheader57
  %227 = getelementptr inbounds i64, ptr %7, i64 %215
  %228 = load i64, ptr %227, align 8, !tbaa !51, !noalias !300
  %229 = sitofp i64 %228 to double
  %230 = insertelement <2 x double> <double poison, double 0.000000e+00>, double %229, i64 0
  br label %231

231:                                              ; preds = %219, %222, %226
  %232 = phi <2 x double> [ %230, %226 ], [ %221, %219 ], [ %225, %222 ]
  %233 = getelementptr inbounds i64, ptr %9, i64 %218
  %234 = load i64, ptr %233, align 8, !tbaa !51
  %235 = getelementptr i8, ptr %233, i64 8
  %236 = load i64, ptr %235, align 8, !tbaa !51
  %237 = icmp slt i64 %234, %236
  br i1 %237, label %238, label %.loopexit50

238:                                              ; preds = %231
  %239 = shufflevector <2 x double> %232, <2 x double> poison, <2 x i32> <i32 1, i32 0>
  br label %243

.loopexit50:                                      ; preds = %283, %231
  %240 = phi i64 [ %216, %231 ], [ %284, %283 ]
  %241 = add nsw i64 %215, 1
  %242 = icmp eq i64 %241, %184
  br i1 %242, label %.loopexit58, label %.preheader57, !llvm.loop !303

243:                                              ; preds = %238, %283
  %244 = phi i64 [ %285, %283 ], [ %234, %238 ]
  %245 = phi i64 [ %284, %283 ], [ %216, %238 ]
  %246 = getelementptr inbounds i64, ptr %10, i64 %244
  %247 = load i64, ptr %246, align 8, !tbaa !51
  switch i64 %12, label %256 [
    i64 2, label %248
    i64 1, label %253
  ]

248:                                              ; preds = %243
  %249 = getelementptr inbounds { double, double }, ptr %11, i64 %244
  %250 = load double, ptr %249, align 8, !tbaa !120
  %251 = getelementptr inbounds nuw i8, ptr %249, i64 8
  %252 = load double, ptr %251, align 8, !tbaa !120
  br label %260

253:                                              ; preds = %243
  %254 = getelementptr inbounds double, ptr %11, i64 %244
  %255 = load double, ptr %254, align 8, !tbaa !120, !noalias !304
  br label %260

256:                                              ; preds = %243
  %257 = getelementptr inbounds i64, ptr %11, i64 %244
  %258 = load i64, ptr %257, align 8, !tbaa !51, !noalias !304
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
  %273 = load i64, ptr %272, align 8, !tbaa !51
  %274 = icmp eq i64 %273, %180
  br i1 %274, label %279, label %275

275:                                              ; preds = %260
  store i64 %180, ptr %272, align 8, !tbaa !51
  %276 = getelementptr inbounds { double, double }, ptr %38, i64 %247
  store <2 x double> %271, ptr %276, align 8, !tbaa !120
  %277 = add i64 %245, 1
  %278 = getelementptr inbounds i64, ptr %67, i64 %245
  store i64 %247, ptr %278, align 8, !tbaa !51
  br label %283

279:                                              ; preds = %260
  %280 = getelementptr inbounds { double, double }, ptr %38, i64 %247
  %281 = load <2 x double>, ptr %280, align 8, !tbaa !120
  %282 = fadd <2 x double> %271, %281
  store <2 x double> %282, ptr %280, align 8, !tbaa !120
  br label %283

283:                                              ; preds = %279, %275
  %284 = phi i64 [ %277, %275 ], [ %245, %279 ]
  %285 = add nsw i64 %244, 1
  %286 = icmp eq i64 %285, %236
  br i1 %286, label %.loopexit50, label %243, !llvm.loop !307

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
  %296 = load i64, ptr %295, align 8, !tbaa !51
  %297 = getelementptr inbounds { double, double }, ptr %38, i64 %296
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %294, ptr noundef nonnull align 8 dereferenceable(16) %297, i64 16, i1 false), !tbaa.struct !308
  %298 = add nsw i64 %292, 1
  %299 = add nuw nsw i64 %293, 1
  %300 = icmp eq i64 %299, %290
  br i1 %300, label %.loopexit54, label %.preheader53, !llvm.loop !309

.loopexit54:                                      ; preds = %.preheader53, %288
  %301 = phi i64 [ %181, %288 ], [ %298, %.preheader53 ]
  %302 = sub i64 %181, %186
  %303 = icmp ugt i64 %302, -4
  br i1 %303, label %.loopexit52, label %.preheader51

.preheader55:                                     ; preds = %211, %.loopexit46
  %304 = phi i64 [ %335, %.loopexit46 ], [ %212, %211 ]
  %305 = phi i64 [ %320, %.loopexit46 ], [ %213, %211 ]
  %306 = getelementptr inbounds i64, ptr %67, i64 %304
  %307 = load i64, ptr %306, align 8, !tbaa !51
  %308 = icmp slt i64 %305, %181
  br i1 %308, label %.loopexit48, label %.preheader47

.preheader47:                                     ; preds = %.preheader55, %313
  %309 = phi i64 [ %315, %313 ], [ %305, %.preheader55 ]
  %310 = getelementptr inbounds i64, ptr %67, i64 %309
  %311 = load i64, ptr %310, align 8, !tbaa !51
  %312 = icmp sgt i64 %311, %307
  br i1 %312, label %313, label %.loopexit48

313:                                              ; preds = %.preheader47
  %314 = getelementptr i8, ptr %310, i64 8
  store i64 %311, ptr %314, align 8, !tbaa !51
  %315 = add i64 %309, -1
  %316 = icmp slt i64 %315, %181
  br i1 %316, label %.loopexit48, label %.preheader47, !llvm.loop !310

.loopexit48:                                      ; preds = %.preheader47, %313, %.preheader55
  %317 = phi i64 [ %305, %.preheader55 ], [ %315, %313 ], [ %309, %.preheader47 ]
  %318 = getelementptr i64, ptr %67, i64 %317
  %319 = getelementptr i8, ptr %318, i64 8
  store i64 %307, ptr %319, align 8, !tbaa !51
  %320 = add nsw i64 %304, 1
  %321 = getelementptr inbounds i64, ptr %67, i64 %320
  %322 = load i64, ptr %321, align 8, !tbaa !51
  %323 = icmp slt i64 %304, %181
  br i1 %323, label %.loopexit46, label %.preheader

.preheader:                                       ; preds = %.loopexit48, %328
  %324 = phi i64 [ %330, %328 ], [ %304, %.loopexit48 ]
  %325 = getelementptr inbounds i64, ptr %67, i64 %324
  %326 = load i64, ptr %325, align 8, !tbaa !51
  %327 = icmp sgt i64 %326, %322
  br i1 %327, label %328, label %.loopexit46

328:                                              ; preds = %.preheader
  %329 = getelementptr i8, ptr %325, i64 8
  store i64 %326, ptr %329, align 8, !tbaa !51
  %330 = add i64 %324, -1
  %331 = icmp slt i64 %330, %181
  br i1 %331, label %.loopexit46, label %.preheader, !llvm.loop !311

.loopexit46:                                      ; preds = %.preheader, %328, %.loopexit48
  %332 = phi i64 [ %304, %.loopexit48 ], [ %330, %328 ], [ %324, %.preheader ]
  %333 = getelementptr i64, ptr %67, i64 %332
  %334 = getelementptr i8, ptr %333, i64 8
  store i64 %322, ptr %334, align 8, !tbaa !51
  %335 = add nsw i64 %304, 2
  %336 = icmp eq i64 %335, %186
  br i1 %336, label %.loopexit56, label %.preheader55, !llvm.loop !312

.preheader51:                                     ; preds = %.loopexit54, %.preheader51
  %337 = phi i64 [ %357, %.preheader51 ], [ %301, %.loopexit54 ]
  %338 = getelementptr inbounds { double, double }, ptr %75, i64 %337
  %339 = getelementptr inbounds i64, ptr %67, i64 %337
  %340 = load i64, ptr %339, align 8, !tbaa !51
  %341 = getelementptr inbounds { double, double }, ptr %38, i64 %340
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %338, ptr noundef nonnull align 8 dereferenceable(16) %341, i64 16, i1 false), !tbaa.struct !308
  %342 = add nsw i64 %337, 1
  %343 = getelementptr inbounds { double, double }, ptr %75, i64 %342
  %344 = getelementptr inbounds i64, ptr %67, i64 %342
  %345 = load i64, ptr %344, align 8, !tbaa !51
  %346 = getelementptr inbounds { double, double }, ptr %38, i64 %345
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %343, ptr noundef nonnull align 8 dereferenceable(16) %346, i64 16, i1 false), !tbaa.struct !308
  %347 = add nsw i64 %337, 2
  %348 = getelementptr inbounds { double, double }, ptr %75, i64 %347
  %349 = getelementptr inbounds i64, ptr %67, i64 %347
  %350 = load i64, ptr %349, align 8, !tbaa !51
  %351 = getelementptr inbounds { double, double }, ptr %38, i64 %350
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %348, ptr noundef nonnull align 8 dereferenceable(16) %351, i64 16, i1 false), !tbaa.struct !308
  %352 = add nsw i64 %337, 3
  %353 = getelementptr inbounds { double, double }, ptr %75, i64 %352
  %354 = getelementptr inbounds i64, ptr %67, i64 %352
  %355 = load i64, ptr %354, align 8, !tbaa !51
  %356 = getelementptr inbounds { double, double }, ptr %38, i64 %355
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %353, ptr noundef nonnull align 8 dereferenceable(16) %356, i64 16, i1 false), !tbaa.struct !308
  %357 = add nsw i64 %337, 4
  %358 = icmp eq i64 %357, %186
  br i1 %358, label %.loopexit52, label %.preheader51, !llvm.loop !313

.loopexit:                                        ; preds = %168, %46, %15, %19, %.loopexit59
  %359 = phi i32 [ 1, %15 ], [ 0, %.loopexit59 ], [ 1, %46 ], [ 1, %19 ], [ 1, %168 ]
  %360 = phi i64 [ 0, %15 ], [ -1, %.loopexit59 ], [ 0, %46 ], [ 0, %19 ], [ %13, %168 ]
  store i32 %359, ptr %0, align 8, !tbaa !33
  %361 = getelementptr inbounds nuw i8, ptr %0, i64 8
  store i64 %360, ptr %361, align 8, !tbaa !51
  call void @llvm.lifetime.end.p0(ptr nonnull %16) #31
  ret void
}

; Function Attrs: nounwind memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local void @buchar_linalg_spscale_c128(ptr dead_on_unwind noalias writable writeonly sret({ i32, i64 }) align 8 captures(none) %0, ptr noalias noundef writeonly captures(none) initializes((0, 8)) %1, ptr noalias noundef writeonly captures(none) initializes((0, 8)) %2, ptr noalias noundef writeonly captures(none) initializes((0, 8)) %3, ptr noalias noundef writeonly captures(none) initializes((0, 8)) %4, ptr noalias noundef readonly captures(none) %5, ptr noalias noundef readonly captures(none) %6, ptr noundef readonly captures(none) %7, i64 noundef %8, ptr noundef readonly captures(none) %9, i64 noundef %10, i64 noundef %11) local_unnamed_addr #23 {
  %13 = alloca %struct.bucle_rt_workspace, align 8
  tail call void @llvm.experimental.noalias.scope.decl(metadata !314)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !317)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !319)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !321)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !323)
  store ptr null, ptr %1, align 8, !tbaa !231, !alias.scope !314, !noalias !325
  store ptr null, ptr %2, align 8, !tbaa !231, !alias.scope !317, !noalias !328
  store ptr null, ptr %3, align 8, !tbaa !112, !alias.scope !319, !noalias !329
  store i64 0, ptr %4, align 8, !tbaa !51, !alias.scope !321, !noalias !330
  %14 = getelementptr inbounds i64, ptr %5, i64 %11
  %15 = load i64, ptr %14, align 8, !tbaa !51, !alias.scope !323, !noalias !331
  call void @llvm.lifetime.start.p0(ptr nonnull %13) #31, !noalias !332
  %16 = add i64 %11, 1
  %17 = icmp ult i64 %16, 2305843009213693952
  br i1 %17, label %18, label %.loopexit

18:                                               ; preds = %12
  %19 = shl nuw i64 %16, 3
  %20 = tail call i64 @llvm.umax.i64(i64 %19, i64 1)
  %21 = tail call ptr @bucle_pool_malloc(i64 noundef %20) #35, !noalias !332
  %22 = icmp eq ptr %21, null
  br i1 %22, label %.loopexit, label %23

23:                                               ; preds = %18
  %24 = getelementptr inbounds nuw i8, ptr %13, i64 8
  store ptr %21, ptr %24, align 8, !tbaa !239, !noalias !332
  %25 = icmp ult i64 %15, 2305843009213693952
  br i1 %25, label %26, label %39

26:                                               ; preds = %23
  %27 = shl nuw i64 %15, 3
  %28 = tail call i64 @llvm.umax.i64(i64 %27, i64 1)
  %29 = tail call ptr @bucle_pool_malloc(i64 noundef %28) #35, !noalias !332
  %30 = icmp eq ptr %29, null
  br i1 %30, label %39, label %31

31:                                               ; preds = %26
  %32 = getelementptr inbounds nuw i8, ptr %13, i64 24
  store ptr %29, ptr %32, align 8, !tbaa !239, !noalias !332
  %33 = icmp samesign ugt i64 %15, 1152921504606846975
  br i1 %33, label %39, label %34

34:                                               ; preds = %31
  %35 = shl nuw i64 %15, 4
  %36 = tail call i64 @llvm.umax.i64(i64 %35, i64 1)
  %37 = tail call ptr @bucle_pool_malloc(i64 noundef %36) #35, !noalias !332
  %38 = icmp eq ptr %37, null
  br i1 %38, label %39, label %47

39:                                               ; preds = %34, %31, %26, %23
  %40 = phi i64 [ 2, %34 ], [ 1, %23 ], [ 1, %26 ], [ 2, %31 ]
  br label %41

41:                                               ; preds = %39, %41
  %42 = phi i64 [ 0, %39 ], [ %45, %41 ]
  %43 = getelementptr inbounds nuw %struct.bucle_rt_ws_block, ptr %24, i64 %42
  %44 = load ptr, ptr %43, align 8, !tbaa !239, !noalias !333
  tail call void @bucle_pool_free(ptr noundef %44), !noalias !333
  %45 = add nuw nsw i64 %42, 1
  %46 = icmp eq i64 %45, %40
  br i1 %46, label %.loopexit, label %41, !llvm.loop !336

47:                                               ; preds = %34
  switch i64 %10, label %54 [
    i64 2, label %48
    i64 1, label %52
  ]

48:                                               ; preds = %47
  %49 = load double, ptr %9, align 8, !tbaa !120, !noalias !332
  %50 = getelementptr inbounds nuw i8, ptr %9, i64 8
  %51 = load double, ptr %50, align 8, !tbaa !120, !noalias !332
  br label %57

52:                                               ; preds = %47
  %53 = load double, ptr %9, align 8, !tbaa !120, !noalias !337
  br label %57

54:                                               ; preds = %47
  %55 = load i64, ptr %9, align 8, !tbaa !51, !noalias !337
  %56 = sitofp i64 %55 to double
  br label %57

57:                                               ; preds = %48, %52, %54
  %58 = phi double [ %56, %54 ], [ %49, %48 ], [ %53, %52 ]
  %59 = phi double [ 0.000000e+00, %54 ], [ %51, %48 ], [ 0.000000e+00, %52 ]
  %60 = icmp slt i64 %11, 0
  br i1 %60, label %62, label %61

61:                                               ; preds = %57
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(1) %21, ptr noundef nonnull align 8 dereferenceable(1) %5, i64 %19, i1 false), !tbaa !51, !noalias !331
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
  %70 = load double, ptr %69, align 8, !tbaa !120, !noalias !340
  br label %80

71:                                               ; preds = %66
  %72 = getelementptr inbounds nuw { double, double }, ptr %7, i64 %67
  %73 = load double, ptr %72, align 8, !tbaa !120, !noalias !332
  %74 = getelementptr inbounds nuw i8, ptr %72, i64 8
  %75 = load double, ptr %74, align 8, !tbaa !120, !noalias !332
  br label %80

76:                                               ; preds = %66
  %77 = getelementptr inbounds nuw i64, ptr %7, i64 %67
  %78 = load i64, ptr %77, align 8, !tbaa !51, !noalias !340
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
  store double %86, ptr %83, align 8, !tbaa !120, !noalias !332
  %90 = getelementptr inbounds nuw i8, ptr %83, i64 8
  store double %89, ptr %90, align 8, !tbaa !120, !noalias !332
  br label %98

91:                                               ; preds = %62
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(1) %29, ptr noundef nonnull align 8 dereferenceable(1) %6, i64 %27, i1 false), !tbaa !51, !noalias !343
  %92 = and i64 %15, 1
  %93 = icmp eq i64 %15, 1
  br i1 %93, label %66, label %94

94:                                               ; preds = %91
  %95 = and i64 %15, 1152921504606846974
  %96 = fmul double %59, 0.000000e+00
  %97 = fmul double %58, 0.000000e+00
  br label %99

98:                                               ; preds = %80, %64, %62
  store ptr %21, ptr %1, align 8, !tbaa !231, !alias.scope !314, !noalias !325
  store ptr %29, ptr %2, align 8, !tbaa !231, !alias.scope !317, !noalias !328
  store ptr %37, ptr %3, align 8, !tbaa !112, !alias.scope !319, !noalias !329
  store i64 %15, ptr %4, align 8, !tbaa !51, !alias.scope !321, !noalias !330
  br label %.loopexit

99:                                               ; preds = %143, %94
  %100 = phi i64 [ 0, %94 ], [ %152, %143 ]
  switch i64 %8, label %129 [
    i64 2, label %.thread
    i64 1, label %.thread6
  ]

.thread:                                          ; preds = %99
  %101 = getelementptr inbounds nuw { double, double }, ptr %7, i64 %100
  %102 = load double, ptr %101, align 8, !tbaa !120, !noalias !332
  %103 = getelementptr inbounds nuw i8, ptr %101, i64 8
  %104 = load double, ptr %103, align 8, !tbaa !120, !noalias !332
  %105 = getelementptr inbounds nuw { double, double }, ptr %37, i64 %100
  %106 = fmul double %58, %102
  %107 = fmul double %59, %104
  %108 = fsub double %106, %107
  %109 = fmul double %59, %102
  %110 = fmul double %58, %104
  %111 = fadd double %109, %110
  store double %108, ptr %105, align 8, !tbaa !120, !noalias !332
  %112 = getelementptr inbounds nuw i8, ptr %105, i64 8
  store double %111, ptr %112, align 8, !tbaa !120, !noalias !332
  %113 = or disjoint i64 %100, 1
  %114 = getelementptr inbounds nuw { double, double }, ptr %7, i64 %113
  %115 = load double, ptr %114, align 8, !tbaa !120, !noalias !332
  %116 = getelementptr inbounds nuw i8, ptr %114, i64 8
  %117 = load double, ptr %116, align 8, !tbaa !120, !noalias !332
  %.pre = fmul double %59, %117
  %.pre7 = fmul double %58, %117
  br label %143

.thread6:                                         ; preds = %99
  %118 = getelementptr inbounds nuw double, ptr %7, i64 %100
  %119 = load double, ptr %118, align 8, !tbaa !120, !noalias !340
  %120 = getelementptr inbounds nuw { double, double }, ptr %37, i64 %100
  %121 = fmul double %58, %119
  %122 = fsub double %121, %96
  %123 = fmul double %59, %119
  %124 = fadd double %97, %123
  store double %122, ptr %120, align 8, !tbaa !120, !noalias !332
  %125 = getelementptr inbounds nuw i8, ptr %120, i64 8
  store double %124, ptr %125, align 8, !tbaa !120, !noalias !332
  %126 = or disjoint i64 %100, 1
  %127 = getelementptr inbounds nuw double, ptr %7, i64 %126
  %128 = load double, ptr %127, align 8, !tbaa !120, !noalias !340
  br label %143

129:                                              ; preds = %99
  %130 = getelementptr inbounds nuw i64, ptr %7, i64 %100
  %131 = load i64, ptr %130, align 8, !tbaa !51, !noalias !340
  %132 = sitofp i64 %131 to double
  %133 = getelementptr inbounds nuw { double, double }, ptr %37, i64 %100
  %134 = fmul double %58, %132
  %135 = fsub double %134, %96
  %136 = fmul double %59, %132
  %137 = fadd double %97, %136
  store double %135, ptr %133, align 8, !tbaa !120, !noalias !332
  %138 = getelementptr inbounds nuw i8, ptr %133, i64 8
  store double %137, ptr %138, align 8, !tbaa !120, !noalias !332
  %139 = or disjoint i64 %100, 1
  %140 = getelementptr inbounds nuw i64, ptr %7, i64 %139
  %141 = load i64, ptr %140, align 8, !tbaa !51, !noalias !340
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
  store double %148, ptr %146, align 8, !tbaa !120, !noalias !332
  %151 = getelementptr inbounds nuw i8, ptr %146, i64 8
  store double %150, ptr %151, align 8, !tbaa !120, !noalias !332
  %152 = add nuw i64 %100, 2
  %153 = icmp eq i64 %152, %95
  br i1 %153, label %64, label %99, !llvm.loop !344

.loopexit:                                        ; preds = %41, %12, %18, %98
  %154 = phi i32 [ 0, %98 ], [ 1, %12 ], [ 1, %18 ], [ 1, %41 ]
  %155 = phi i64 [ -1, %98 ], [ %11, %12 ], [ %11, %18 ], [ %11, %41 ]
  store i32 %154, ptr %0, align 8, !tbaa !33, !noalias !345
  %156 = getelementptr inbounds nuw i8, ptr %0, i64 8
  store i64 %155, ptr %156, align 8, !tbaa !51, !noalias !345
  call void @llvm.lifetime.end.p0(ptr nonnull %13) #31, !noalias !332
  ret void
}

; Function Attrs: nounwind memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local void @buchar_linalg_spdivide_c128(ptr dead_on_unwind noalias writable writeonly sret({ i32, i64 }) align 8 captures(none) %0, ptr noalias noundef writeonly captures(none) initializes((0, 8)) %1, ptr noalias noundef writeonly captures(none) initializes((0, 8)) %2, ptr noalias noundef writeonly captures(none) initializes((0, 8)) %3, ptr noalias noundef writeonly captures(none) initializes((0, 8)) %4, ptr noalias noundef readonly captures(none) %5, ptr noalias noundef readonly captures(none) %6, ptr noundef readonly captures(none) %7, i64 noundef %8, ptr noundef readonly captures(none) %9, i64 noundef %10, i64 noundef %11) local_unnamed_addr #23 {
  %13 = alloca %struct.bucle_rt_workspace, align 8
  tail call void @llvm.experimental.noalias.scope.decl(metadata !346)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !349)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !351)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !353)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !355)
  store ptr null, ptr %1, align 8, !tbaa !231, !alias.scope !346, !noalias !357
  store ptr null, ptr %2, align 8, !tbaa !231, !alias.scope !349, !noalias !360
  store ptr null, ptr %3, align 8, !tbaa !112, !alias.scope !351, !noalias !361
  store i64 0, ptr %4, align 8, !tbaa !51, !alias.scope !353, !noalias !362
  %14 = getelementptr inbounds i64, ptr %5, i64 %11
  %15 = load i64, ptr %14, align 8, !tbaa !51, !alias.scope !355, !noalias !363
  call void @llvm.lifetime.start.p0(ptr nonnull %13) #31, !noalias !364
  %16 = add i64 %11, 1
  %17 = icmp ult i64 %16, 2305843009213693952
  br i1 %17, label %18, label %.loopexit

18:                                               ; preds = %12
  %19 = shl nuw i64 %16, 3
  %20 = tail call i64 @llvm.umax.i64(i64 %19, i64 1)
  %21 = tail call ptr @bucle_pool_malloc(i64 noundef %20) #35, !noalias !364
  %22 = icmp eq ptr %21, null
  br i1 %22, label %.loopexit, label %23

23:                                               ; preds = %18
  %24 = getelementptr inbounds nuw i8, ptr %13, i64 8
  store ptr %21, ptr %24, align 8, !tbaa !239, !noalias !364
  %25 = icmp ult i64 %15, 2305843009213693952
  br i1 %25, label %26, label %39

26:                                               ; preds = %23
  %27 = shl nuw i64 %15, 3
  %28 = tail call i64 @llvm.umax.i64(i64 %27, i64 1)
  %29 = tail call ptr @bucle_pool_malloc(i64 noundef %28) #35, !noalias !364
  %30 = icmp eq ptr %29, null
  br i1 %30, label %39, label %31

31:                                               ; preds = %26
  %32 = getelementptr inbounds nuw i8, ptr %13, i64 24
  store ptr %29, ptr %32, align 8, !tbaa !239, !noalias !364
  %33 = icmp samesign ugt i64 %15, 1152921504606846975
  br i1 %33, label %39, label %34

34:                                               ; preds = %31
  %35 = shl nuw i64 %15, 4
  %36 = tail call i64 @llvm.umax.i64(i64 %35, i64 1)
  %37 = tail call ptr @bucle_pool_malloc(i64 noundef %36) #35, !noalias !364
  %38 = icmp eq ptr %37, null
  br i1 %38, label %39, label %47

39:                                               ; preds = %34, %31, %26, %23
  %40 = phi i64 [ 2, %34 ], [ 1, %23 ], [ 1, %26 ], [ 2, %31 ]
  br label %41

41:                                               ; preds = %39, %41
  %42 = phi i64 [ 0, %39 ], [ %45, %41 ]
  %43 = getelementptr inbounds nuw %struct.bucle_rt_ws_block, ptr %24, i64 %42
  %44 = load ptr, ptr %43, align 8, !tbaa !239, !noalias !365
  tail call void @bucle_pool_free(ptr noundef %44), !noalias !365
  %45 = add nuw nsw i64 %42, 1
  %46 = icmp eq i64 %45, %40
  br i1 %46, label %.loopexit, label %41, !llvm.loop !368

47:                                               ; preds = %34
  switch i64 %10, label %54 [
    i64 2, label %48
    i64 1, label %52
  ]

48:                                               ; preds = %47
  %49 = load double, ptr %9, align 8, !tbaa !120, !noalias !364
  %50 = getelementptr inbounds nuw i8, ptr %9, i64 8
  %51 = load double, ptr %50, align 8, !tbaa !120, !noalias !364
  br label %57

52:                                               ; preds = %47
  %53 = load double, ptr %9, align 8, !tbaa !120, !noalias !369
  br label %57

54:                                               ; preds = %47
  %55 = load i64, ptr %9, align 8, !tbaa !51, !noalias !369
  %56 = sitofp i64 %55 to double
  br label %57

57:                                               ; preds = %48, %52, %54
  %58 = phi double [ %56, %54 ], [ %49, %48 ], [ %53, %52 ]
  %59 = phi double [ 0.000000e+00, %54 ], [ %51, %48 ], [ 0.000000e+00, %52 ]
  %60 = icmp slt i64 %11, 0
  br i1 %60, label %62, label %61

61:                                               ; preds = %57
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(1) %21, ptr noundef nonnull align 8 dereferenceable(1) %5, i64 %19, i1 false), !tbaa !51, !noalias !363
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
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(1) %29, ptr noundef nonnull align 8 dereferenceable(1) %6, i64 %27, i1 false), !tbaa !51, !noalias !372
  %74 = insertelement <2 x double> poison, double %73, i64 0
  %75 = shufflevector <2 x double> %74, <2 x double> poison, <2 x i32> zeroinitializer
  %76 = insertelement <2 x double> poison, double %70, i64 0
  %77 = shufflevector <2 x double> %76, <2 x double> poison, <2 x i32> zeroinitializer
  br label %78

.loopexit6:                                       ; preds = %106, %62
  store ptr %21, ptr %1, align 8, !tbaa !231, !alias.scope !346, !noalias !357
  store ptr %29, ptr %2, align 8, !tbaa !231, !alias.scope !349, !noalias !360
  store ptr %37, ptr %3, align 8, !tbaa !112, !alias.scope !351, !noalias !361
  store i64 %15, ptr %4, align 8, !tbaa !51, !alias.scope !353, !noalias !362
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
  %83 = load double, ptr %82, align 8, !tbaa !120, !noalias !364
  %84 = load double, ptr %81, align 8, !tbaa !120, !noalias !364
  br label %92

85:                                               ; preds = %78
  %86 = getelementptr inbounds nuw double, ptr %7, i64 %79
  %87 = load double, ptr %86, align 8, !tbaa !120, !noalias !373
  br label %92

88:                                               ; preds = %78
  %89 = getelementptr inbounds nuw i64, ptr %7, i64 %79
  %90 = load i64, ptr %89, align 8, !tbaa !51, !noalias !373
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
  store <2 x double> %109, ptr %95, align 8, !tbaa !120, !noalias !364
  %110 = add nuw nsw i64 %79, 1
  %111 = icmp eq i64 %110, %15
  br i1 %111, label %.loopexit6, label %78, !llvm.loop !376

.loopexit:                                        ; preds = %41, %12, %18, %.loopexit6
  %112 = phi i32 [ 0, %.loopexit6 ], [ 1, %12 ], [ 1, %18 ], [ 1, %41 ]
  %113 = phi i64 [ -1, %.loopexit6 ], [ %11, %12 ], [ %11, %18 ], [ %11, %41 ]
  store i32 %112, ptr %0, align 8, !tbaa !33, !noalias !377
  %114 = getelementptr inbounds nuw i8, ptr %0, i64 8
  store i64 %113, ptr %114, align 8, !tbaa !51, !noalias !377
  call void @llvm.lifetime.end.p0(ptr nonnull %13) #31, !noalias !364
  ret void
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #5 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.194, ptr noundef nonnull @.str.145) #31
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.194, ptr noundef %0) #31
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.208)
  tail call void @exit(i32 noundef 1) #33
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #5 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.194, ptr noundef nonnull @.str.2.192) #31
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.194, ptr noundef %0) #31
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.194, ptr noundef nonnull @.str.3.148) #31
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.151, i64 noundef %1) #31
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.209)
  tail call void @exit(i32 noundef 1) #33
  unreachable
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias ptr @bucle_pool_malloc(i64 noundef %0) local_unnamed_addr #25 {
  %2 = icmp ult i64 %0, 257
  br i1 %2, label %3, label %87

3:                                                ; preds = %1
  %4 = add nuw nsw i64 %0, 15
  %5 = lshr i64 %4, 4
  %6 = tail call range(i64 0, 17) i64 @llvm.umax.i64(i64 %5, i64 1)
  %7 = shl nuw nsw i64 %6, 4
  %8 = add nuw nsw i64 %7, 16
  %9 = getelementptr inbounds nuw ptr, ptr @pool_current_page, i64 %6
  %10 = load ptr, ptr %9, align 8, !tbaa !378
  %11 = icmp eq ptr %10, null
  br i1 %11, label %25, label %12

12:                                               ; preds = %3
  %13 = getelementptr inbounds nuw i8, ptr %10, i64 16
  %14 = load ptr, ptr %13, align 8, !tbaa !379
  %15 = icmp eq ptr %14, null
  br i1 %15, label %16, label %71

16:                                               ; preds = %12
  %17 = getelementptr inbounds nuw i8, ptr %10, i64 32
  %18 = load ptr, ptr %17, align 8, !tbaa !383
  %19 = getelementptr inbounds nuw i8, ptr %10, i64 24
  %20 = load ptr, ptr %19, align 8, !tbaa !384
  %21 = ptrtoint ptr %18 to i64
  %22 = ptrtoint ptr %20 to i64
  %23 = sub i64 %21, %22
  %24 = icmp ult i64 %23, %8
  br i1 %24, label %25, label %76

25:                                               ; preds = %16, %3
  %26 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %6
  %27 = load ptr, ptr %26, align 8, !tbaa !378
  %28 = icmp eq ptr %27, null
  br i1 %28, label %44, label %29

29:                                               ; preds = %25
  %30 = getelementptr inbounds nuw i8, ptr %27, i64 8
  %31 = load ptr, ptr %30, align 8, !tbaa !385
  %32 = icmp eq ptr %31, null
  %33 = load ptr, ptr %27, align 8, !tbaa !386
  br i1 %32, label %35, label %34

34:                                               ; preds = %29
  store ptr %33, ptr %31, align 8, !tbaa !386
  br label %40

35:                                               ; preds = %29
  %36 = getelementptr inbounds nuw i8, ptr %27, i64 44
  %37 = load i32, ptr %36, align 4, !tbaa !387
  %38 = zext i32 %37 to i64
  %39 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %38
  store ptr %33, ptr %39, align 8, !tbaa !378
  br label %40

40:                                               ; preds = %35, %34
  %41 = icmp eq ptr %33, null
  br i1 %41, label %66, label %42

42:                                               ; preds = %40
  %43 = getelementptr inbounds nuw i8, ptr %33, i64 8
  store ptr %31, ptr %43, align 8, !tbaa !385
  br label %66

44:                                               ; preds = %25
  %45 = load ptr, ptr @pool_empty_pages, align 8, !tbaa !378
  %46 = icmp eq ptr %45, null
  br i1 %46, label %51, label %47

47:                                               ; preds = %44
  %48 = load ptr, ptr %45, align 8, !tbaa !386
  store ptr %48, ptr @pool_empty_pages, align 8, !tbaa !378
  %49 = load i32, ptr @pool_empty_count, align 4, !tbaa !33
  %50 = add i32 %49, -1
  store i32 %50, ptr @pool_empty_count, align 4, !tbaa !33
  br label %57

51:                                               ; preds = %44
  %52 = tail call dereferenceable_or_null(65536) ptr @malloc(i64 noundef 65536) #35
  %53 = icmp eq ptr %52, null
  br i1 %53, label %98, label %54

54:                                               ; preds = %51
  %55 = getelementptr inbounds nuw i8, ptr %52, i64 65536
  %56 = getelementptr inbounds nuw i8, ptr %52, i64 32
  store ptr %55, ptr %56, align 8, !tbaa !383
  br label %57

57:                                               ; preds = %47, %54
  %58 = phi ptr [ %45, %47 ], [ %52, %54 ]
  %59 = getelementptr inbounds nuw i8, ptr %58, i64 48
  store i32 0, ptr %59, align 8, !tbaa !388
  %60 = trunc nuw nsw i64 %6 to i32
  %61 = getelementptr inbounds nuw i8, ptr %58, i64 44
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %58, i8 0, i64 16, i1 false)
  store i32 %60, ptr %61, align 4, !tbaa !387
  %62 = getelementptr inbounds nuw i8, ptr %58, i64 16
  store ptr null, ptr %62, align 8, !tbaa !379
  %63 = getelementptr inbounds nuw i8, ptr %58, i64 64
  %64 = getelementptr inbounds nuw i8, ptr %58, i64 24
  store ptr %63, ptr %64, align 8, !tbaa !384
  %65 = getelementptr inbounds nuw i8, ptr %58, i64 40
  store i32 0, ptr %65, align 8, !tbaa !389
  store ptr %58, ptr %9, align 8, !tbaa !378
  br label %76

66:                                               ; preds = %42, %40
  %67 = getelementptr inbounds nuw i8, ptr %27, i64 48
  store i32 0, ptr %67, align 8, !tbaa !388
  %68 = getelementptr inbounds nuw i8, ptr %27, i64 16
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %27, i8 0, i64 16, i1 false)
  %69 = load ptr, ptr %68, align 8, !tbaa !379
  store ptr %27, ptr %9, align 8, !tbaa !378
  %70 = icmp eq ptr %69, null
  br i1 %70, label %._crit_edge, label %71

._crit_edge:                                      ; preds = %66
  %.phi.trans.insert = getelementptr inbounds nuw i8, ptr %27, i64 24
  %.pre = load ptr, ptr %.phi.trans.insert, align 8, !tbaa !384
  br label %76

71:                                               ; preds = %12, %66
  %72 = phi ptr [ %27, %66 ], [ %10, %12 ]
  %73 = phi ptr [ %69, %66 ], [ %14, %12 ]
  %74 = getelementptr inbounds nuw i8, ptr %72, i64 16
  %75 = load ptr, ptr %73, align 8, !tbaa !390
  store ptr %75, ptr %74, align 8, !tbaa !379
  br label %81

76:                                               ; preds = %._crit_edge, %16, %57
  %77 = phi ptr [ %63, %57 ], [ %.pre, %._crit_edge ], [ %20, %16 ]
  %78 = phi ptr [ %58, %57 ], [ %27, %._crit_edge ], [ %10, %16 ]
  %79 = getelementptr inbounds nuw i8, ptr %78, i64 24
  %80 = getelementptr inbounds nuw i8, ptr %77, i64 %8
  store ptr %80, ptr %79, align 8, !tbaa !384
  br label %81

81:                                               ; preds = %76, %71
  %82 = phi ptr [ %72, %71 ], [ %78, %76 ]
  %83 = phi ptr [ %73, %71 ], [ %77, %76 ]
  %84 = getelementptr inbounds nuw i8, ptr %82, i64 40
  %85 = load i32, ptr %84, align 8, !tbaa !389
  %86 = add i32 %85, 1
  store i32 %86, ptr %84, align 8, !tbaa !389
  store ptr %82, ptr %83, align 8, !tbaa !392
  br label %94

87:                                               ; preds = %1
  %88 = icmp ugt i64 %0, -17
  br i1 %88, label %98, label %89

89:                                               ; preds = %87
  %90 = add nuw i64 %0, 16
  %91 = tail call ptr @malloc(i64 noundef range(i64 273, 0) %90) #35
  %92 = icmp eq ptr %91, null
  br i1 %92, label %98, label %93

93:                                               ; preds = %89
  store ptr null, ptr %91, align 8, !tbaa !392
  br label %94

94:                                               ; preds = %81, %93
  %95 = phi ptr [ %91, %93 ], [ %83, %81 ]
  %96 = getelementptr inbounds nuw i8, ptr %95, i64 8
  store i64 5498700876338124098, ptr %96, align 8, !tbaa !63
  %97 = getelementptr inbounds nuw i8, ptr %95, i64 16
  br label %98

98:                                               ; preds = %94, %51, %89, %87
  %99 = phi ptr [ null, %87 ], [ null, %89 ], [ null, %51 ], [ %97, %94 ]
  ret ptr %99
}

; Function Attrs: nounwind allockind("free") uwtable
define dso_local void @bucle_pool_free(ptr allocptr noundef %0) local_unnamed_addr #26 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %64, label %3

3:                                                ; preds = %1
  %4 = getelementptr inbounds i8, ptr %0, i64 -8
  %5 = load i64, ptr %4, align 8, !tbaa !63
  %6 = icmp eq i64 %5, 5498700876338124098
  br i1 %6, label %8, label %7, !prof !393

7:                                                ; preds = %3
  tail call fastcc void @pool_foreign_block(ptr noundef nonnull @.str.190) #36
  unreachable

8:                                                ; preds = %3
  %9 = getelementptr inbounds i8, ptr %0, i64 -16
  %10 = load ptr, ptr %9, align 8, !tbaa !392
  %11 = icmp eq ptr %10, null
  br i1 %11, label %12, label %13

12:                                               ; preds = %8
  tail call void @free(ptr noundef nonnull %9)
  br label %64

13:                                               ; preds = %8
  %14 = getelementptr inbounds nuw i8, ptr %10, i64 16
  %15 = load ptr, ptr %14, align 8, !tbaa !379
  store ptr %15, ptr %9, align 8, !tbaa !390
  store ptr %9, ptr %14, align 8, !tbaa !379
  %16 = getelementptr inbounds nuw i8, ptr %10, i64 40
  %17 = load i32, ptr %16, align 8, !tbaa !389
  %18 = add i32 %17, -1
  store i32 %18, ptr %16, align 8, !tbaa !389
  %19 = getelementptr inbounds nuw i8, ptr %10, i64 44
  %20 = load i32, ptr %19, align 4, !tbaa !387
  %21 = zext i32 %20 to i64
  %22 = getelementptr inbounds nuw ptr, ptr @pool_current_page, i64 %21
  %23 = load ptr, ptr %22, align 8, !tbaa !378
  %24 = icmp eq ptr %10, %23
  %25 = icmp eq i32 %18, 0
  br i1 %24, label %26, label %30

26:                                               ; preds = %13
  br i1 %25, label %27, label %64

27:                                               ; preds = %26
  store ptr null, ptr %14, align 8, !tbaa !379
  %28 = getelementptr inbounds nuw i8, ptr %10, i64 64
  %29 = getelementptr inbounds nuw i8, ptr %10, i64 24
  store ptr %28, ptr %29, align 8, !tbaa !384
  store i32 0, ptr %16, align 8, !tbaa !389
  br label %64

30:                                               ; preds = %13
  %31 = getelementptr inbounds nuw i8, ptr %10, i64 48
  %32 = load i32, ptr %31, align 8, !tbaa !388
  %33 = icmp eq i32 %32, 0
  br i1 %25, label %34, label %55

34:                                               ; preds = %30
  br i1 %33, label %48, label %35

35:                                               ; preds = %34
  %36 = getelementptr inbounds nuw i8, ptr %10, i64 8
  %37 = load ptr, ptr %36, align 8, !tbaa !385
  %38 = icmp eq ptr %37, null
  %39 = load ptr, ptr %10, align 8, !tbaa !386
  br i1 %38, label %41, label %40

40:                                               ; preds = %35
  store ptr %39, ptr %37, align 8, !tbaa !386
  br label %43

41:                                               ; preds = %35
  %42 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %21
  store ptr %39, ptr %42, align 8, !tbaa !378
  br label %43

43:                                               ; preds = %41, %40
  %44 = icmp eq ptr %39, null
  br i1 %44, label %47, label %45

45:                                               ; preds = %43
  %46 = getelementptr inbounds nuw i8, ptr %39, i64 8
  store ptr %37, ptr %46, align 8, !tbaa !385
  br label %47

47:                                               ; preds = %43, %45
  store i32 0, ptr %31, align 8, !tbaa !388
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %10, i8 0, i64 16, i1 false)
  br label %48

48:                                               ; preds = %47, %34
  %49 = load i32, ptr @pool_empty_count, align 4, !tbaa !33
  %50 = icmp ugt i32 %49, 15
  br i1 %50, label %51, label %52

51:                                               ; preds = %48
  tail call void @free(ptr noundef nonnull %10)
  br label %64

52:                                               ; preds = %48
  %53 = load ptr, ptr @pool_empty_pages, align 8, !tbaa !378
  store ptr %53, ptr %10, align 8, !tbaa !386
  store ptr %10, ptr @pool_empty_pages, align 8, !tbaa !378
  %54 = add nuw nsw i32 %49, 1
  store i32 %54, ptr @pool_empty_count, align 4, !tbaa !33
  br label %64

55:                                               ; preds = %30
  br i1 %33, label %56, label %64

56:                                               ; preds = %55
  %57 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %21
  %58 = load ptr, ptr %57, align 8, !tbaa !378
  %59 = getelementptr inbounds nuw i8, ptr %10, i64 8
  store ptr null, ptr %59, align 8, !tbaa !385
  store ptr %58, ptr %10, align 8, !tbaa !386
  %60 = icmp eq ptr %58, null
  br i1 %60, label %63, label %61

61:                                               ; preds = %56
  %62 = getelementptr inbounds nuw i8, ptr %58, i64 8
  store ptr %10, ptr %62, align 8, !tbaa !385
  br label %63

63:                                               ; preds = %56, %61
  store ptr %10, ptr %57, align 8, !tbaa !378
  store i32 1, ptr %31, align 8, !tbaa !388
  br label %64

64:                                               ; preds = %12, %55, %63, %26, %27, %52, %51, %1
  ret void
}

; Function Attrs: cold nofree noinline noreturn nounwind optsize uwtable
define internal fastcc void @pool_foreign_block(ptr noundef %0) unnamed_addr #27 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.194, ptr noundef nonnull @.str.2.192) #31
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.194, ptr noundef %0) #31
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.210)
  tail call void @exit(i32 noundef 1) #33
  unreachable
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias ptr @bucle_pool_calloc(i64 noundef %0, i64 noundef %1) local_unnamed_addr #28 {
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
  %18 = tail call ptr @calloc(i64 noundef 1, i64 noundef range(i64 273, 0) %17) #32
  %19 = icmp eq ptr %18, null
  br i1 %19, label %23, label %20

20:                                               ; preds = %16
  %21 = getelementptr inbounds nuw i8, ptr %18, i64 8
  store i64 5498700876338124098, ptr %21, align 8, !tbaa !63
  %22 = getelementptr inbounds nuw i8, ptr %18, i64 16
  br label %23

23:                                               ; preds = %13, %10, %14, %16, %20, %4
  %24 = phi ptr [ null, %4 ], [ null, %14 ], [ null, %10 ], [ %11, %13 ], [ %22, %20 ], [ null, %16 ]
  ret ptr %24
}

; Function Attrs: nounwind allockind("realloc") allocsize(1) uwtable
define dso_local noalias ptr @bucle_pool_realloc(ptr allocptr noundef %0, i64 noundef %1) local_unnamed_addr #29 {
  %3 = icmp eq ptr %0, null
  br i1 %3, label %4, label %6

4:                                                ; preds = %2
  %5 = tail call ptr @bucle_pool_malloc(i64 noundef %1)
  br label %36

6:                                                ; preds = %2
  %7 = getelementptr inbounds i8, ptr %0, i64 -8
  %8 = load i64, ptr %7, align 8, !tbaa !63
  %9 = icmp eq i64 %8, 5498700876338124098
  br i1 %9, label %11, label %10, !prof !393

10:                                               ; preds = %6
  tail call fastcc void @pool_foreign_block(ptr noundef nonnull @.str.1.191) #36
  unreachable

11:                                               ; preds = %6
  %12 = getelementptr inbounds i8, ptr %0, i64 -16
  %13 = icmp eq i64 %1, 0
  br i1 %13, label %14, label %15

14:                                               ; preds = %11
  tail call void @bucle_pool_free(ptr noundef nonnull %0)
  br label %36

15:                                               ; preds = %11
  %16 = load ptr, ptr %12, align 8, !tbaa !392
  %17 = icmp eq ptr %16, null
  br i1 %17, label %18, label %26

18:                                               ; preds = %15
  %19 = icmp ugt i64 %1, -17
  br i1 %19, label %36, label %20

20:                                               ; preds = %18
  %21 = add nuw i64 %1, 16
  %22 = tail call ptr @realloc(ptr noundef nonnull %12, i64 noundef range(i64 17, 0) %21) #34
  %23 = icmp eq ptr %22, null
  %24 = getelementptr inbounds nuw i8, ptr %22, i64 16
  %25 = select i1 %23, ptr null, ptr %24
  br label %36

26:                                               ; preds = %15
  %27 = getelementptr inbounds nuw i8, ptr %16, i64 44
  %28 = load i32, ptr %27, align 4, !tbaa !387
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
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #30

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #30

attributes #0 = { uwtable }
attributes #1 = { nofree nounwind uwtable }
attributes #2 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #3 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #4 = { nofree noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #5 = { cold nofree noreturn nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #6 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #7 = { nofree noreturn nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #8 = { nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #9 = { mustprogress nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write) }
attributes #10 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #11 = { nofree nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #12 = { mustprogress nofree nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #13 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #14 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #15 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #16 = { mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #17 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #18 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #19 = { mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #20 = { mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #21 = { nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #22 = { nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #23 = { nounwind memory(readwrite, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #24 = { mustprogress nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: readwrite) }
attributes #25 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(readwrite, target_mem0: none, target_mem1: none) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #26 = { nounwind allockind("free") uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #27 = { cold nofree noinline noreturn nounwind optsize uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #28 = { mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(readwrite, target_mem0: none, target_mem1: none) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #29 = { nounwind allockind("realloc") allocsize(1) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #30 = { nofree nounwind }
attributes #31 = { nounwind }
attributes #32 = { allocsize(0,1) }
attributes #33 = { cold noreturn nounwind }
attributes #34 = { allocsize(1) }
attributes #35 = { allocsize(0) }
attributes #36 = { cold noreturn }

!llvm.dbg.cu = !{!0, !2, !4, !6, !8, !10, !12, !14, !16, !18, !20, !22, !24, !26, !28, !30}
!llvm.ident = !{!32}
!llvm.errno.tbaa = !{!33, !37}
!llvm.module.flags = !{!41, !42, !43, !44, !45}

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
!10 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !11, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!11 = !DIFile(filename: "src/compiler/backend/runtime/fragments\\bucle_libm_rt.cpp", directory: ".")
!12 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !13, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!13 = !DIFile(filename: "third_party/llvm-libc/src/math/generic\\hypot.cpp", directory: ".")
!14 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !15, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!15 = !DIFile(filename: "third_party/llvm-libc/src/math/generic\\log10.cpp", directory: ".")
!16 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !17, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!17 = !DIFile(filename: "third_party/llvm-libc/src/math/generic\\log1p.cpp", directory: ".")
!18 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !19, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!19 = !DIFile(filename: "third_party/llvm-libc/src/math/generic\\log2.cpp", directory: ".")
!20 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !21, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!21 = !DIFile(filename: "third_party/llvm-libc/src/math/generic\\pow.cpp", directory: ".")
!22 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !23, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!23 = !DIFile(filename: "third_party/llvm-libc/src/math/generic\\tan.cpp", directory: ".")
!24 = distinct !DICompileUnit(language: DW_LANG_C11, file: !25, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!25 = !DIFile(filename: "src/compiler/backend/runtime/fragments\\bucle_oom_rt.c", directory: ".")
!26 = distinct !DICompileUnit(language: DW_LANG_C11, file: !27, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!27 = !DIFile(filename: "languages/buchar/runtime\\buchar_string_rt.c", directory: ".")
!28 = distinct !DICompileUnit(language: DW_LANG_C11, file: !29, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!29 = !DIFile(filename: "languages/buchar/runtime\\buchar_variant_rt.c", directory: ".")
!30 = distinct !DICompileUnit(language: DW_LANG_C11, file: !31, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!31 = !DIFile(filename: "src/compiler/backend/runtime/fragments\\bucle_pool_rt.c", directory: ".")
!32 = !{!"clang version 22.1.8"}
!33 = !{!34, !34, i64 0}
!34 = !{!"int", !35, i64 0}
!35 = !{!"omnipotent char", !36, i64 0}
!36 = !{!"Simple C/C++ TBAA"}
!37 = !{!38, !38, i64 0}
!38 = !{!"int", !39, i64 0}
!39 = !{!"omnipotent char", !40, i64 0}
!40 = !{!"Simple C++ TBAA"}
!41 = !{i32 2, !"Debug Info Version", i32 3}
!42 = !{i32 1, !"wchar_size", i32 2}
!43 = !{i32 8, !"PIC Level", i32 2}
!44 = !{i32 7, !"uwtable", i32 2}
!45 = !{i32 1, !"MaxTLSAlign", i32 65536}
!46 = !{!47, !48, i64 16}
!47 = !{!"BucharSparseArray", !48, i64 0, !49, i64 8, !48, i64 16, !50, i64 24, !50, i64 32, !50, i64 40, !50, i64 48}
!48 = !{!"p1 long long", !49, i64 0}
!49 = !{!"any pointer", !35, i64 0}
!50 = !{!"long long", !35, i64 0}
!51 = !{!50, !50, i64 0}
!52 = !{!47, !50, i64 32}
!53 = !{!47, !48, i64 0}
!54 = !{!55, !48, i64 0}
!55 = !{!"BucharSparseMatrix", !48, i64 0, !48, i64 8, !49, i64 16, !50, i64 24, !50, i64 32, !50, i64 40, !50, i64 48}
!56 = distinct !{!56, !57, !58, !59, !60}
!57 = !{!"llvm.loop.mustprogress"}
!58 = !{!"llvm.loop.vectorize.width", i32 1}
!59 = !{!"llvm.loop.interleave.count", i32 1}
!60 = !{!"llvm.loop.unroll.runtime.disable"}
!61 = distinct !{!61, !62, !58, !59}
!62 = !{!"llvm.loop.unroll.disable"}
!63 = !{!64, !50, i64 8}
!64 = !{!"PoolHeader", !65, i64 0, !50, i64 8}
!65 = !{!"p1 _ZTS8PoolPage", !49, i64 0}
!66 = !{!47, !49, i64 8}
!67 = !{!68}
!68 = distinct !{!68, !69, !"value_at: argument 0"}
!69 = distinct !{!69, !"value_at"}
!70 = distinct !{!70, !57, !58, !59, !60}
!71 = distinct !{!71, !57, !58, !59, !60}
!72 = !{!55, !48, i64 8}
!73 = !{!55, !49, i64 16}
!74 = !{!55, !50, i64 40}
!75 = !{}
!76 = !{!77}
!77 = distinct !{!77, !78, !"value_at: argument 0"}
!78 = distinct !{!78, !"value_at"}
!79 = distinct !{!79, !57, !58, !59, !60}
!80 = distinct !{!80, !57, !58, !59, !60}
!81 = !{!82}
!82 = distinct !{!82, !83, !"value_at: argument 0"}
!83 = distinct !{!83, !"value_at"}
!84 = !{!85}
!85 = distinct !{!85, !86, !"value_at: argument 0"}
!86 = distinct !{!86, !"value_at"}
!87 = distinct !{!87, !57, !58, !59, !60}
!88 = !{!89}
!89 = distinct !{!89, !90, !"value_at: argument 0"}
!90 = distinct !{!90, !"value_at"}
!91 = distinct !{!91, !57, !58, !59, !60}
!92 = distinct !{!92, !57, !58, !59, !60}
!93 = distinct !{!93, !62, !58, !59}
!94 = !{!95}
!95 = distinct !{!95, !96, !"value_at: argument 0"}
!96 = distinct !{!96, !"value_at"}
!97 = distinct !{!97, !57, !58, !59, !60}
!98 = distinct !{!98, !57, !58, !59, !60}
!99 = distinct !{!99, !57, !58, !59, !60}
!100 = distinct !{!100, !57, !58, !59, !60}
!101 = !{!102}
!102 = distinct !{!102, !103, !"value_at: argument 0"}
!103 = distinct !{!103, !"value_at"}
!104 = !{!105}
!105 = distinct !{!105, !106, !"value_at: argument 0"}
!106 = distinct !{!106, !"value_at"}
!107 = distinct !{!107, !57, !58, !59, !60}
!108 = !{!109}
!109 = distinct !{!109, !110, !"value_at: argument 0"}
!110 = distinct !{!110, !"value_at"}
!111 = distinct !{!111, !57, !58, !59, !60}
!112 = !{!49, !49, i64 0}
!113 = !{!114, !114, i64 0}
!114 = !{!"_BitInt(64)", !35, i64 0}
!115 = !{!116}
!116 = distinct !{!116, !117, !"buchar_linalg_spmv_c128: argument 0"}
!117 = distinct !{!117, !"buchar_linalg_spmv_c128"}
!118 = !{!119}
!119 = distinct !{!119, !117, !"buchar_linalg_spmv_c128: argument 1"}
!120 = !{!121, !121, i64 0}
!121 = !{!"double", !35, i64 0}
!122 = !{!116, !119}
!123 = distinct !{!123, !57, !58, !59, !60}
!124 = !{!125, !116, !119}
!125 = distinct !{!125, !126, !"buchar_linalg_load_number: argument 0"}
!126 = distinct !{!126, !"buchar_linalg_load_number"}
!127 = distinct !{!127, !57, !58, !59, !60}
!128 = !{!129}
!129 = distinct !{!129, !130, !"buchar_linalg_spmv_c128: argument 0"}
!130 = distinct !{!130, !"buchar_linalg_spmv_c128"}
!131 = !{!132}
!132 = distinct !{!132, !130, !"buchar_linalg_spmv_c128: argument 1"}
!133 = !{!129, !132}
!134 = !{!135, !129, !132}
!135 = distinct !{!135, !136, !"buchar_linalg_load_number: argument 0"}
!136 = distinct !{!136, !"buchar_linalg_load_number"}
!137 = !{i64 48}
!138 = !{i64 8}
!139 = !{!55, !50, i64 48}
!140 = !{!55, !50, i64 24}
!141 = !{!55, !50, i64 32}
!142 = distinct !{!142, !57, !58, !59, !60}
!143 = !{!144}
!144 = distinct !{!144, !145, !"buchar_linalg_spmv_c128: argument 0"}
!145 = distinct !{!145, !"buchar_linalg_spmv_c128"}
!146 = !{!147}
!147 = distinct !{!147, !145, !"buchar_linalg_spmv_c128: argument 1"}
!148 = !{!144, !147}
!149 = !{!150, !144, !147}
!150 = distinct !{!150, !151, !"buchar_linalg_load_number: argument 0"}
!151 = distinct !{!151, !"buchar_linalg_load_number"}
!152 = distinct !{!152, !57, !58, !59, !60}
!153 = !{!154}
!154 = distinct !{!154, !155, !"buchar_linalg_spmvt_c128: argument 0"}
!155 = distinct !{!155, !"buchar_linalg_spmvt_c128"}
!156 = !{!157}
!157 = distinct !{!157, !155, !"buchar_linalg_spmvt_c128: argument 1"}
!158 = !{!154, !157}
!159 = distinct !{!159, !57, !58, !59, !60}
!160 = distinct !{!160, !57, !58, !59, !60}
!161 = !{!162, !154, !157}
!162 = distinct !{!162, !163, !"buchar_linalg_load_number: argument 0"}
!163 = distinct !{!163, !"buchar_linalg_load_number"}
!164 = distinct !{!164, !57, !58, !59, !60}
!165 = distinct !{!165, !57, !58, !59, !60}
!166 = distinct !{!166, !62, !58, !59}
!167 = distinct !{!167, !57, !58, !59, !60}
!168 = distinct !{!168, !57, !169, !58, !59, !60}
!169 = !{!"llvm.loop.peeled.count", i32 1}
!170 = distinct !{!170, !57, !171, !60}
!171 = !{!"llvm.loop.isvectorized", i32 1}
!172 = !{!35, !35, i64 0}
!173 = !{!47, !50, i64 24}
!174 = !{!47, !50, i64 48}
!175 = !{!47, !50, i64 40}
!176 = distinct !{!176, !57, !58, !59, !60}
!177 = distinct !{!177, !62, !58, !59}
!178 = distinct !{!178, !57, !58, !59, !60}
!179 = !{!180}
!180 = distinct !{!180, !181, !"value_at: argument 0"}
!181 = distinct !{!181, !"value_at"}
!182 = distinct !{!182, !57, !58, !59, !60}
!183 = distinct !{!183, !57, !58, !59, !60}
!184 = !{!185}
!185 = distinct !{!185, !186, !"value_at: argument 0"}
!186 = distinct !{!186, !"value_at"}
!187 = !{!188}
!188 = distinct !{!188, !189, !"value_at: argument 0"}
!189 = distinct !{!189, !"value_at"}
!190 = distinct !{!190, !57, !58, !59, !60}
!191 = distinct !{!191, !57, !58, !59, !60}
!192 = !{!193}
!193 = distinct !{!193, !194, !"value_at: argument 0"}
!194 = distinct !{!194, !"value_at"}
!195 = !{!196}
!196 = distinct !{!196, !197, !"value_at: argument 0"}
!197 = distinct !{!197, !"value_at"}
!198 = distinct !{!198, !57, !58, !59, !60}
!199 = !{!200}
!200 = distinct !{!200, !201, !"value_at: argument 0"}
!201 = distinct !{!201, !"value_at"}
!202 = distinct !{!202, !57, !58, !59, !60}
!203 = !{!204}
!204 = distinct !{!204, !205, !"buchar_linalg_load_number: argument 0"}
!205 = distinct !{!205, !"buchar_linalg_load_number"}
!206 = !{!207}
!207 = distinct !{!207, !208, !"buchar_linalg_load_number: argument 0"}
!208 = distinct !{!208, !"buchar_linalg_load_number"}
!209 = distinct !{!209, !62, !58, !59}
!210 = !{!211}
!211 = distinct !{!211, !212, !"buchar_linalg_load_number: argument 0"}
!212 = distinct !{!212, !"buchar_linalg_load_number"}
!213 = !{!214}
!214 = distinct !{!214, !215, !"buchar_linalg_load_number: argument 0"}
!215 = distinct !{!215, !"buchar_linalg_load_number"}
!216 = !{!217}
!217 = distinct !{!217, !218, !"sparse_transpose_impl: argument 0"}
!218 = distinct !{!218, !"sparse_transpose_impl"}
!219 = !{!220}
!220 = distinct !{!220, !218, !"sparse_transpose_impl: argument 1"}
!221 = !{!222}
!222 = distinct !{!222, !218, !"sparse_transpose_impl: argument 2"}
!223 = !{!224}
!224 = distinct !{!224, !218, !"sparse_transpose_impl: argument 3"}
!225 = !{!226}
!226 = distinct !{!226, !218, !"sparse_transpose_impl: argument 4"}
!227 = !{!228}
!228 = distinct !{!228, !218, !"sparse_transpose_impl: argument 5"}
!229 = !{!230}
!230 = distinct !{!230, !218, !"sparse_transpose_impl: argument 6"}
!231 = !{!48, !48, i64 0}
!232 = !{!217, !222, !224, !226, !228, !230, !233}
!233 = distinct !{!233, !218, !"sparse_transpose_impl: argument 7"}
!234 = !{!217, !220, !224, !226, !228, !230, !233}
!235 = !{!217, !220, !222, !226, !228, !230, !233}
!236 = !{!217, !220, !222, !224, !228, !230, !233}
!237 = !{!217, !220, !222, !224, !226, !230, !233}
!238 = !{!217, !220, !222, !224, !226, !228, !230, !233}
!239 = !{!240, !49, i64 0}
!240 = !{!"", !49, i64 0, !34, i64 8}
!241 = !{!242, !217, !220, !222, !224, !226, !228, !230, !233}
!242 = distinct !{!242, !243, !"bucle_rt_ws_abort: argument 0"}
!243 = distinct !{!243, !"bucle_rt_ws_abort"}
!244 = distinct !{!244, !57, !58, !59, !60}
!245 = !{!217, !220, !222, !224, !226, !228, !233}
!246 = distinct !{!246, !62, !58, !59}
!247 = distinct !{!247, !57, !58, !59, !60}
!248 = distinct !{!248, !62, !58, !59}
!249 = distinct !{!249, !57, !58, !59, !60}
!250 = !{!217, !220, !222, !224, !226, !228, !230}
!251 = distinct !{!251, !57, !58, !59, !60}
!252 = distinct !{!252, !57, !58, !59, !60}
!253 = !{!220, !222, !224, !226, !228, !230, !233}
!254 = !{!255, !121, i64 8}
!255 = !{!"BucharLinalgComplex", !121, i64 0, !121, i64 8}
!256 = distinct !{!256, !57, !171, !60}
!257 = !{!"branch_weights", i32 4, i32 12}
!258 = distinct !{!258, !57, !171, !60}
!259 = distinct !{!259, !57, !60, !171}
!260 = !{!261}
!261 = distinct !{!261, !262, !"bucle_rt_ws_abort: argument 0"}
!262 = distinct !{!262, !"bucle_rt_ws_abort"}
!263 = distinct !{!263, !57, !58, !59, !60}
!264 = distinct !{!264, !57, !58, !59, !60}
!265 = !{!266}
!266 = distinct !{!266, !267, !"buchar_linalg_load_number: argument 0"}
!267 = distinct !{!267, !"buchar_linalg_load_number"}
!268 = !{!269}
!269 = distinct !{!269, !270, !"buchar_linalg_load_number: argument 0"}
!270 = distinct !{!270, !"buchar_linalg_load_number"}
!271 = !{!272}
!272 = distinct !{!272, !273, !"buchar_linalg_load_number: argument 0"}
!273 = distinct !{!273, !"buchar_linalg_load_number"}
!274 = !{!275}
!275 = distinct !{!275, !276, !"buchar_linalg_load_number: argument 0"}
!276 = distinct !{!276, !"buchar_linalg_load_number"}
!277 = !{!278}
!278 = distinct !{!278, !279, !"buchar_linalg_load_number: argument 0"}
!279 = distinct !{!279, !"buchar_linalg_load_number"}
!280 = distinct !{!280, !57, !58, !59, !60}
!281 = !{!282}
!282 = distinct !{!282, !283, !"buchar_linalg_load_number: argument 0"}
!283 = distinct !{!283, !"buchar_linalg_load_number"}
!284 = distinct !{!284, !57, !58, !59, !60}
!285 = distinct !{!285, !57, !58, !59, !60}
!286 = !{!287}
!287 = distinct !{!287, !288, !"bucle_rt_ws_abort: argument 0"}
!288 = distinct !{!288, !"bucle_rt_ws_abort"}
!289 = distinct !{!289, !57, !58, !59, !60}
!290 = distinct !{!290, !57, !58, !59, !60}
!291 = distinct !{!291, !62, !58, !59}
!292 = distinct !{!292, !57, !58, !59, !60}
!293 = distinct !{!293, !57, !58, !59, !60}
!294 = !{!295}
!295 = distinct !{!295, !296, !"bucle_rt_ws_abort: argument 0"}
!296 = distinct !{!296, !"bucle_rt_ws_abort"}
!297 = distinct !{!297, !57, !58, !59, !60}
!298 = distinct !{!298, !57, !58, !59, !60}
!299 = distinct !{!299, !57, !58, !59, !60}
!300 = !{!301}
!301 = distinct !{!301, !302, !"buchar_linalg_load_number: argument 0"}
!302 = distinct !{!302, !"buchar_linalg_load_number"}
!303 = distinct !{!303, !57, !58, !59, !60}
!304 = !{!305}
!305 = distinct !{!305, !306, !"buchar_linalg_load_number: argument 0"}
!306 = distinct !{!306, !"buchar_linalg_load_number"}
!307 = distinct !{!307, !57, !58, !59, !60}
!308 = !{i64 0, i64 8, !120, i64 8, i64 8, !120}
!309 = distinct !{!309, !62, !58, !59}
!310 = distinct !{!310, !57, !58, !59, !60}
!311 = distinct !{!311, !57, !58, !59, !60}
!312 = distinct !{!312, !57, !58, !59, !60}
!313 = distinct !{!313, !57, !58, !59, !60}
!314 = !{!315}
!315 = distinct !{!315, !316, !"buchar_linalg_sparse_scalar_c128: argument 1"}
!316 = distinct !{!316, !"buchar_linalg_sparse_scalar_c128"}
!317 = !{!318}
!318 = distinct !{!318, !316, !"buchar_linalg_sparse_scalar_c128: argument 2"}
!319 = !{!320}
!320 = distinct !{!320, !316, !"buchar_linalg_sparse_scalar_c128: argument 3"}
!321 = !{!322}
!322 = distinct !{!322, !316, !"buchar_linalg_sparse_scalar_c128: argument 4"}
!323 = !{!324}
!324 = distinct !{!324, !316, !"buchar_linalg_sparse_scalar_c128: argument 5"}
!325 = !{!326, !318, !320, !322, !324, !327}
!326 = distinct !{!326, !316, !"buchar_linalg_sparse_scalar_c128: argument 0"}
!327 = distinct !{!327, !316, !"buchar_linalg_sparse_scalar_c128: argument 6"}
!328 = !{!326, !315, !320, !322, !324, !327}
!329 = !{!326, !315, !318, !322, !324, !327}
!330 = !{!326, !315, !318, !320, !324, !327}
!331 = !{!326, !315, !318, !320, !322, !327}
!332 = !{!326, !315, !318, !320, !322, !324, !327}
!333 = !{!334, !326, !315, !318, !320, !322, !324, !327}
!334 = distinct !{!334, !335, !"bucle_rt_ws_abort: argument 0"}
!335 = distinct !{!335, !"bucle_rt_ws_abort"}
!336 = distinct !{!336, !57, !58, !59, !60}
!337 = !{!338, !326, !315, !318, !320, !322, !324, !327}
!338 = distinct !{!338, !339, !"buchar_linalg_load_number: argument 0"}
!339 = distinct !{!339, !"buchar_linalg_load_number"}
!340 = !{!341, !326, !315, !318, !320, !322, !324, !327}
!341 = distinct !{!341, !342, !"buchar_linalg_load_number: argument 0"}
!342 = distinct !{!342, !"buchar_linalg_load_number"}
!343 = !{!326, !315, !318, !320, !322, !324}
!344 = distinct !{!344, !57, !58, !59, !60}
!345 = !{!315, !318, !320, !322, !324, !327}
!346 = !{!347}
!347 = distinct !{!347, !348, !"buchar_linalg_sparse_scalar_c128: argument 1"}
!348 = distinct !{!348, !"buchar_linalg_sparse_scalar_c128"}
!349 = !{!350}
!350 = distinct !{!350, !348, !"buchar_linalg_sparse_scalar_c128: argument 2"}
!351 = !{!352}
!352 = distinct !{!352, !348, !"buchar_linalg_sparse_scalar_c128: argument 3"}
!353 = !{!354}
!354 = distinct !{!354, !348, !"buchar_linalg_sparse_scalar_c128: argument 4"}
!355 = !{!356}
!356 = distinct !{!356, !348, !"buchar_linalg_sparse_scalar_c128: argument 5"}
!357 = !{!358, !350, !352, !354, !356, !359}
!358 = distinct !{!358, !348, !"buchar_linalg_sparse_scalar_c128: argument 0"}
!359 = distinct !{!359, !348, !"buchar_linalg_sparse_scalar_c128: argument 6"}
!360 = !{!358, !347, !352, !354, !356, !359}
!361 = !{!358, !347, !350, !354, !356, !359}
!362 = !{!358, !347, !350, !352, !356, !359}
!363 = !{!358, !347, !350, !352, !354, !359}
!364 = !{!358, !347, !350, !352, !354, !356, !359}
!365 = !{!366, !358, !347, !350, !352, !354, !356, !359}
!366 = distinct !{!366, !367, !"bucle_rt_ws_abort: argument 0"}
!367 = distinct !{!367, !"bucle_rt_ws_abort"}
!368 = distinct !{!368, !57, !58, !59, !60}
!369 = !{!370, !358, !347, !350, !352, !354, !356, !359}
!370 = distinct !{!370, !371, !"buchar_linalg_load_number: argument 0"}
!371 = distinct !{!371, !"buchar_linalg_load_number"}
!372 = !{!358, !347, !350, !352, !354, !356}
!373 = !{!374, !358, !347, !350, !352, !354, !356, !359}
!374 = distinct !{!374, !375, !"buchar_linalg_load_number: argument 0"}
!375 = distinct !{!375, !"buchar_linalg_load_number"}
!376 = distinct !{!376, !57, !58, !59, !60}
!377 = !{!347, !350, !352, !354, !356, !359}
!378 = !{!65, !65, i64 0}
!379 = !{!380, !381, i64 16}
!380 = !{!"PoolPage", !65, i64 0, !65, i64 8, !381, i64 16, !382, i64 24, !382, i64 32, !34, i64 40, !34, i64 44, !34, i64 48}
!381 = !{!"p1 _ZTS8PoolFree", !49, i64 0}
!382 = !{!"p1 omnipotent char", !49, i64 0}
!383 = !{!380, !382, i64 32}
!384 = !{!380, !382, i64 24}
!385 = !{!380, !65, i64 8}
!386 = !{!380, !65, i64 0}
!387 = !{!380, !34, i64 44}
!388 = !{!380, !34, i64 48}
!389 = !{!380, !34, i64 40}
!390 = !{!391, !381, i64 0}
!391 = !{!"PoolFree", !381, i64 0}
!392 = !{!64, !65, i64 0}
!393 = !{!"branch_weights", !"expected", i32 2000, i32 1}
