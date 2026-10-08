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
@.str.13.138 = private unnamed_addr constant [3 x i8] c"%s\00", align 1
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
  %1 = alloca { double, double }, align 8
  %2 = alloca [2 x i64], align 8
  %3 = alloca { double, double }, align 8
  %4 = alloca [2 x i64], align 8
  %5 = alloca { double, double }, align 8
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
  store double 1.000000e+00, ptr %1, align 8
  %.fca.1.insert14.fca.1.gep = getelementptr inbounds nuw i8, ptr %1, i64 8
  store double 1.000000e+00, ptr %.fca.1.insert14.fca.1.gep, align 8
  call void @buchar_sparsearray_add(ptr nonnull %66, ptr nonnull %0, ptr nonnull %1)
  %70 = load ptr, ptr @__bucle.src.13.complex_build, align 8
  store i64 0, ptr %2, align 8
  %71 = getelementptr inbounds nuw i8, ptr %2, i64 8
  store i64 1, ptr %71, align 8
  store double 3.000000e+00, ptr %3, align 8
  %.fca.1.insert10.fca.1.gep = getelementptr inbounds nuw i8, ptr %3, i64 8
  store double 2.000000e+00, ptr %.fca.1.insert10.fca.1.gep, align 8
  call void @buchar_sparsearray_add(ptr %70, ptr nonnull %2, ptr nonnull %3)
  %72 = load ptr, ptr @__bucle.src.13.complex_build, align 8
  store i64 1, ptr %4, align 8
  %73 = getelementptr inbounds nuw i8, ptr %4, i64 8
  store i64 1, ptr %73, align 8
  store double 2.000000e+00, ptr %5, align 8
  %.fca.1.insert6.fca.1.gep = getelementptr inbounds nuw i8, ptr %5, i64 8
  store double -1.000000e+00, ptr %.fca.1.insert6.fca.1.gep, align 8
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
  %87 = icmp slt i64 %86, 0
  br i1 %87, label %94, label %88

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
  br i1 %110, label %111, label %103, !llvm.loop !38

111:                                              ; preds = %103
  %112 = icmp slt i64 %76, 0
  br i1 %112, label %113, label %114

113:                                              ; preds = %111
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.82, i64 noundef %76) #31
  unreachable

114:                                              ; preds = %111
  %115 = icmp samesign ugt i64 %76, 2305843009213693951
  br i1 %115, label %116, label %117

116:                                              ; preds = %114
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.82, i64 noundef %76) #31
  unreachable

117:                                              ; preds = %114
  %118 = tail call ptr @calloc(i64 noundef %76, i64 noundef 8) #32
  %119 = icmp eq ptr %118, null
  br i1 %119, label %120, label %121

120:                                              ; preds = %117
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.82) #31
  unreachable

121:                                              ; preds = %117
  %122 = icmp samesign ugt i64 %76, 1152921504606846975
  br i1 %122, label %123, label %124

123:                                              ; preds = %121
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.82, i64 noundef %76) #31
  unreachable

124:                                              ; preds = %121
  %125 = tail call ptr @calloc(i64 noundef %76, i64 noundef 16) #32
  %126 = icmp eq ptr %125, null
  br i1 %126, label %127, label %128

127:                                              ; preds = %124
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.82) #31
  unreachable

128:                                              ; preds = %124
  %129 = tail call dereferenceable_or_null(24) ptr @calloc(i64 noundef 3, i64 noundef 8) #32
  %130 = icmp eq ptr %129, null
  br i1 %130, label %131, label %132

131:                                              ; preds = %128
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.82) #31
  unreachable

132:                                              ; preds = %128
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(24) %129, ptr noundef nonnull align 1 dereferenceable(24) %81, i64 24, i1 false)
  %133 = getelementptr inbounds nuw i8, ptr %74, i64 8
  %134 = load ptr, ptr %133, align 8, !tbaa !40
  br label %139

135:                                              ; preds = %139
  %136 = tail call dereferenceable_or_null(24) ptr @calloc(i64 noundef 3, i64 noundef 8) #32
  %137 = icmp eq ptr %136, null
  br i1 %137, label %138, label %.preheader5.i

138:                                              ; preds = %135
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.82) #31
  unreachable

139:                                              ; preds = %139, %132
  %140 = phi i64 [ 0, %132 ], [ %157, %139 ]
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
  %151 = load double, ptr %150, align 1, !noalias !41
  %152 = getelementptr inbounds nuw i8, ptr %150, i64 8
  %153 = load double, ptr %152, align 1, !noalias !41
  %154 = shl i64 %145, 4
  %155 = getelementptr inbounds i8, ptr %125, i64 %154
  store double %151, ptr %155, align 1
  %156 = getelementptr inbounds nuw i8, ptr %155, i64 8
  store double %153, ptr %156, align 1
  %157 = add nuw nsw i64 %140, 1
  %158 = icmp eq i64 %157, %76
  br i1 %158, label %135, label %139, !llvm.loop !44

.loopexit1.i:                                     ; preds = %255, %.loopexit3.i
  %159 = phi i64 [ %168, %.loopexit3.i ], [ %256, %255 ]
  %160 = icmp eq i64 %169, 2
  br i1 %160, label %161, label %.preheader5.i, !llvm.loop !45

161:                                              ; preds = %.loopexit1.i
  %162 = getelementptr inbounds nuw i8, ptr %136, i64 16
  store i64 %159, ptr %162, align 8, !tbaa !31
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(24) %81, ptr noundef nonnull align 1 dereferenceable(24) %136, i64 24, i1 false)
  tail call void @free(ptr noundef %136)
  tail call void @free(ptr noundef %129)
  %163 = getelementptr inbounds nuw i8, ptr %77, i64 8
  store ptr %118, ptr %163, align 8, !tbaa !46
  %164 = getelementptr inbounds nuw i8, ptr %77, i64 16
  store ptr %125, ptr %164, align 8, !tbaa !47
  %165 = getelementptr inbounds nuw i8, ptr %77, i64 40
  store i64 %159, ptr %165, align 8, !tbaa !48
  br label %buchar_sparsematrix_finalize.specialized.1.exit

.preheader5.i:                                    ; preds = %135, %.loopexit1.i
  %166 = phi i64 [ %171, %.loopexit1.i ], [ %102, %135 ]
  %167 = phi i64 [ 1, %.loopexit1.i ], [ 0, %135 ]
  %168 = phi i64 [ %159, %.loopexit1.i ], [ 0, %135 ]
  %169 = add nuw nsw i64 %167, 1
  %170 = getelementptr inbounds nuw i64, ptr %81, i64 %169
  %171 = load i64, ptr %170, align 8, !tbaa !31
  %172 = getelementptr inbounds nuw i64, ptr %136, i64 %167
  store i64 %168, ptr %172, align 8, !tbaa !31
  %173 = icmp slt i64 %166, %171
  br i1 %173, label %.preheader4.i, label %.loopexit3.i

.preheader4.i:                                    ; preds = %.preheader5.i, %.loopexit.i
  %174 = phi i64 [ %197, %.loopexit.i ], [ %166, %.preheader5.i ]
  %175 = icmp sgt i64 %174, %166
  br i1 %175, label %176, label %.loopexit.i

176:                                              ; preds = %.preheader4.i
  %177 = getelementptr inbounds i64, ptr %118, i64 %174
  %178 = load i64, ptr %177, align 8, !tbaa !31
  br label %179

179:                                              ; preds = %185, %176
  %180 = phi i64 [ %181, %185 ], [ %174, %176 ]
  %181 = add nsw i64 %180, -1
  %182 = getelementptr inbounds i64, ptr %118, i64 %181
  %183 = load i64, ptr %182, align 8, !tbaa !31
  %184 = icmp slt i64 %178, %183
  br i1 %184, label %185, label %.loopexit.i

185:                                              ; preds = %179
  %186 = getelementptr inbounds i64, ptr %118, i64 %180
  store i64 %183, ptr %186, align 8, !tbaa !31
  store i64 %178, ptr %182, align 8, !tbaa !31
  %187 = shl i64 %180, 4
  %188 = getelementptr inbounds i8, ptr %125, i64 %187
  %189 = load i64, ptr %188, align 1, !noalias !49
  %190 = getelementptr inbounds nuw i8, ptr %188, i64 8
  %191 = load i64, ptr %190, align 1, !noalias !49
  %192 = shl i64 %181, 4
  %193 = getelementptr inbounds i8, ptr %125, i64 %192
  %194 = getelementptr inbounds nuw i8, ptr %193, i64 8
  %195 = load <2 x i64>, ptr %193, align 1, !noalias !52
  store <2 x i64> %195, ptr %188, align 1
  store i64 %189, ptr %193, align 1
  store i64 %191, ptr %194, align 1
  %196 = icmp sgt i64 %181, %166
  br i1 %196, label %179, label %.loopexit.i, !llvm.loop !53

.loopexit.i:                                      ; preds = %185, %179, %.preheader4.i
  %197 = add nsw i64 %174, 1
  %198 = icmp eq i64 %197, %171
  br i1 %198, label %.preheader2.i, label %.preheader4.i, !llvm.loop !54

.loopexit3.i:                                     ; preds = %233, %.preheader5.i
  %199 = phi i64 [ %168, %.preheader5.i ], [ %234, %233 ]
  %200 = icmp slt i64 %168, %199
  br i1 %200, label %.preheader.i, label %.loopexit1.i

.preheader2.i:                                    ; preds = %.loopexit.i, %233
  %201 = phi i64 [ %235, %233 ], [ %166, %.loopexit.i ]
  %202 = phi i64 [ %234, %233 ], [ %168, %.loopexit.i ]
  %203 = getelementptr inbounds i64, ptr %118, i64 %201
  %204 = load i64, ptr %203, align 8, !tbaa !31
  %205 = shl i64 %201, 4
  %206 = getelementptr inbounds i8, ptr %125, i64 %205
  %207 = load double, ptr %206, align 1, !noalias !55
  %208 = getelementptr inbounds nuw i8, ptr %206, i64 8
  %209 = load double, ptr %208, align 1, !noalias !55
  %210 = icmp sgt i64 %202, %168
  br i1 %210, label %211, label %227

211:                                              ; preds = %.preheader2.i
  %212 = add nsw i64 %202, -1
  %213 = getelementptr inbounds i64, ptr %118, i64 %212
  %214 = load i64, ptr %213, align 8, !tbaa !31
  %215 = icmp eq i64 %214, %204
  br i1 %215, label %216, label %227

216:                                              ; preds = %211
  %217 = shl i64 %212, 4
  %218 = getelementptr inbounds i8, ptr %125, i64 %217
  %219 = load double, ptr %218, align 1, !noalias !58
  %220 = getelementptr inbounds nuw i8, ptr %218, i64 8
  %221 = load double, ptr %220, align 1, !noalias !58
  %222 = insertelement <2 x double> poison, double %207, i64 0
  %223 = insertelement <2 x double> %222, double %209, i64 1
  %224 = insertelement <2 x double> poison, double %219, i64 0
  %225 = insertelement <2 x double> %224, double %221, i64 1
  %226 = fadd <2 x double> %223, %225
  store <2 x double> %226, ptr %218, align 1
  br label %233

227:                                              ; preds = %211, %.preheader2.i
  %228 = getelementptr inbounds i64, ptr %118, i64 %202
  store i64 %204, ptr %228, align 8, !tbaa !31
  %229 = shl i64 %202, 4
  %230 = getelementptr inbounds i8, ptr %125, i64 %229
  store double %207, ptr %230, align 1
  %231 = getelementptr inbounds nuw i8, ptr %230, i64 8
  store double %209, ptr %231, align 1
  %232 = add i64 %202, 1
  br label %233

233:                                              ; preds = %227, %216
  %234 = phi i64 [ %232, %227 ], [ %202, %216 ]
  %235 = add nsw i64 %201, 1
  %236 = icmp eq i64 %235, %171
  br i1 %236, label %.loopexit3.i, label %.preheader2.i, !llvm.loop !61

.preheader.i:                                     ; preds = %.loopexit3.i, %255
  %237 = phi i64 [ %257, %255 ], [ %168, %.loopexit3.i ]
  %238 = phi i64 [ %256, %255 ], [ %168, %.loopexit3.i ]
  %239 = shl i64 %237, 4
  %240 = getelementptr inbounds i8, ptr %125, i64 %239
  %241 = load double, ptr %240, align 1, !noalias !62
  %242 = getelementptr inbounds nuw i8, ptr %240, i64 8
  %243 = load double, ptr %242, align 1, !noalias !62
  %244 = fcmp oeq double %241, 0.000000e+00
  %245 = fcmp oeq double %243, 0.000000e+00
  %246 = select i1 %244, i1 %245, i1 false
  br i1 %246, label %255, label %247

247:                                              ; preds = %.preheader.i
  %248 = getelementptr inbounds i64, ptr %118, i64 %237
  %249 = load i64, ptr %248, align 8, !tbaa !31
  %250 = getelementptr inbounds i64, ptr %118, i64 %238
  store i64 %249, ptr %250, align 8, !tbaa !31
  %251 = shl i64 %238, 4
  %252 = getelementptr inbounds i8, ptr %125, i64 %251
  store double %241, ptr %252, align 1
  %253 = getelementptr inbounds nuw i8, ptr %252, i64 8
  store double %243, ptr %253, align 1
  %254 = add i64 %238, 1
  br label %255

255:                                              ; preds = %247, %.preheader.i
  %256 = phi i64 [ %254, %247 ], [ %238, %.preheader.i ]
  %257 = add nsw i64 %237, 1
  %258 = icmp eq i64 %257, %199
  br i1 %258, label %.loopexit1.i, label %.preheader.i, !llvm.loop !65

buchar_sparsematrix_finalize.specialized.1.exit:  ; preds = %entry, %161
  store ptr %77, ptr @__bucle.src.14.complex_matrix, align 8
  %259 = tail call ptr @buchar_sparsearray_new(i64 2, i64 8)
  %260 = getelementptr inbounds nuw i8, ptr %259, i64 16
  %261 = load ptr, ptr %260, align 8, !tbaa !26
  store i64 2, ptr %261, align 8, !tbaa !31
  %262 = getelementptr inbounds nuw i8, ptr %261, i64 8
  store i64 2, ptr %262, align 8, !tbaa !31
  store ptr %259, ptr @__bucle.src.13.integer_build, align 8
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %6, i8 0, i64 16, i1 false)
  store i64 3, ptr %7, align 8
  call void @buchar_sparsearray_add(ptr nonnull %259, ptr nonnull %6, ptr nonnull %7)
  %263 = load ptr, ptr @__bucle.src.13.integer_build, align 8
  store i64 0, ptr %8, align 8
  %264 = getelementptr inbounds nuw i8, ptr %8, i64 8
  store i64 1, ptr %264, align 8
  store i64 4, ptr %9, align 8
  call void @buchar_sparsearray_add(ptr %263, ptr nonnull %8, ptr nonnull %9)
  %265 = load ptr, ptr @__bucle.src.13.integer_build, align 8
  store i64 1, ptr %10, align 8
  %266 = getelementptr inbounds nuw i8, ptr %10, i64 8
  store i64 0, ptr %266, align 8
  store i64 5, ptr %11, align 8
  call void @buchar_sparsearray_add(ptr %265, ptr nonnull %10, ptr nonnull %11)
  %267 = load ptr, ptr @__bucle.src.13.integer_build, align 8
  %268 = getelementptr inbounds nuw i8, ptr %267, i64 32
  %269 = load i64, ptr %268, align 8, !tbaa !32
  %270 = tail call fastcc ptr @buchar_sparsematrix_new(i64 noundef 2, i64 noundef 2, i64 noundef 8)
  %271 = icmp eq i64 %269, 0
  br i1 %271, label %buchar_sparsematrix_finalize.specialized.2.exit, label %272

272:                                              ; preds = %buchar_sparsematrix_finalize.specialized.1.exit
  %273 = load ptr, ptr %267, align 8, !tbaa !33
  %274 = load ptr, ptr %270, align 8, !tbaa !34
  %275 = icmp sgt i64 %269, 0
  br i1 %275, label %.preheader6.i234, label %.loopexit7.i226

.preheader6.i234:                                 ; preds = %272, %288
  %276 = phi i64 [ %293, %288 ], [ 0, %272 ]
  %277 = shl i64 %276, 4
  %278 = getelementptr inbounds i8, ptr %273, i64 %277
  %279 = load i64, ptr %278, align 8, !tbaa !31
  %280 = icmp slt i64 %279, 0
  br i1 %280, label %287, label %281

281:                                              ; preds = %.preheader6.i234
  %282 = getelementptr i8, ptr %278, i64 8
  %283 = load i64, ptr %282, align 8, !tbaa !31
  %284 = icmp samesign ult i64 %279, 2
  %285 = icmp ult i64 %283, 2
  %286 = select i1 %284, i1 %285, i1 false
  br i1 %286, label %288, label %287

287:                                              ; preds = %281, %.preheader6.i234
  tail call void @buchar_sparse_coord_error() #31
  unreachable

288:                                              ; preds = %281
  %289 = getelementptr i64, ptr %274, i64 %279
  %290 = getelementptr i8, ptr %289, i64 8
  %291 = load i64, ptr %290, align 8, !tbaa !31
  %292 = add i64 %291, 1
  store i64 %292, ptr %290, align 8, !tbaa !31
  %293 = add nuw nsw i64 %276, 1
  %294 = icmp eq i64 %293, %269
  br i1 %294, label %.loopexit7.i226, label %.preheader6.i234, !llvm.loop !66

.loopexit7.i226:                                  ; preds = %288, %272
  %295 = load i64, ptr %274, align 8, !tbaa !31
  br label %296

296:                                              ; preds = %296, %.loopexit7.i226
  %297 = phi i64 [ %302, %296 ], [ %295, %.loopexit7.i226 ]
  %298 = phi i64 [ %299, %296 ], [ 0, %.loopexit7.i226 ]
  %299 = add nuw nsw i64 %298, 1
  %300 = getelementptr inbounds nuw i64, ptr %274, i64 %299
  %301 = load i64, ptr %300, align 8, !tbaa !31
  %302 = add i64 %301, %297
  store i64 %302, ptr %300, align 8, !tbaa !31
  %303 = icmp eq i64 %299, 2
  br i1 %303, label %304, label %296, !llvm.loop !67

304:                                              ; preds = %296
  %305 = icmp slt i64 %269, 0
  br i1 %305, label %306, label %307

306:                                              ; preds = %304
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.82, i64 noundef %269) #31
  unreachable

307:                                              ; preds = %304
  %308 = icmp samesign ugt i64 %269, 2305843009213693951
  br i1 %308, label %309, label %310

309:                                              ; preds = %307
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.82, i64 noundef %269) #31
  unreachable

310:                                              ; preds = %307
  %311 = tail call ptr @calloc(i64 noundef %269, i64 noundef 8) #32
  %312 = icmp eq ptr %311, null
  br i1 %312, label %313, label %314

313:                                              ; preds = %310
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.82) #31
  unreachable

314:                                              ; preds = %310
  %315 = tail call ptr @calloc(i64 noundef %269, i64 noundef 8) #32
  %316 = icmp eq ptr %315, null
  br i1 %316, label %317, label %318

317:                                              ; preds = %314
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.82) #31
  unreachable

318:                                              ; preds = %314
  %319 = tail call dereferenceable_or_null(24) ptr @calloc(i64 noundef 3, i64 noundef 8) #32
  %320 = icmp eq ptr %319, null
  br i1 %320, label %321, label %322

321:                                              ; preds = %318
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.82) #31
  unreachable

322:                                              ; preds = %318
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(24) %319, ptr noundef nonnull align 1 dereferenceable(24) %274, i64 24, i1 false)
  %323 = getelementptr inbounds nuw i8, ptr %267, i64 8
  %324 = load ptr, ptr %323, align 8, !tbaa !40
  br label %329

325:                                              ; preds = %329
  %326 = tail call dereferenceable_or_null(24) ptr @calloc(i64 noundef 3, i64 noundef 8) #32
  %327 = icmp eq ptr %326, null
  br i1 %327, label %328, label %.preheader5.i227

328:                                              ; preds = %325
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.82) #31
  unreachable

329:                                              ; preds = %329, %322
  %330 = phi i64 [ 0, %322 ], [ %345, %329 ]
  %331 = shl i64 %330, 4
  %332 = getelementptr inbounds i8, ptr %273, i64 %331
  %333 = load i64, ptr %332, align 8, !tbaa !31
  %334 = getelementptr inbounds i64, ptr %319, i64 %333
  %335 = load i64, ptr %334, align 8, !tbaa !31
  %336 = add i64 %335, 1
  store i64 %336, ptr %334, align 8, !tbaa !31
  %337 = getelementptr i8, ptr %332, i64 8
  %338 = load i64, ptr %337, align 8, !tbaa !31
  %339 = getelementptr inbounds i64, ptr %311, i64 %335
  store i64 %338, ptr %339, align 8, !tbaa !31
  %340 = shl i64 %330, 3
  %341 = getelementptr inbounds i8, ptr %324, i64 %340
  %342 = load i64, ptr %341, align 1, !noalias !68
  %343 = shl i64 %335, 3
  %344 = getelementptr inbounds i8, ptr %315, i64 %343
  store i64 %342, ptr %344, align 1
  %345 = add nuw nsw i64 %330, 1
  %346 = icmp eq i64 %345, %269
  br i1 %346, label %325, label %329, !llvm.loop !71

.loopexit1.i229:                                  ; preds = %426, %.loopexit3.i228
  %347 = phi i64 [ %356, %.loopexit3.i228 ], [ %427, %426 ]
  %348 = icmp eq i64 %357, 2
  br i1 %348, label %349, label %.preheader5.i227, !llvm.loop !72

349:                                              ; preds = %.loopexit1.i229
  %350 = getelementptr inbounds nuw i8, ptr %326, i64 16
  store i64 %347, ptr %350, align 8, !tbaa !31
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(24) %274, ptr noundef nonnull align 1 dereferenceable(24) %326, i64 24, i1 false)
  tail call void @free(ptr noundef %326)
  tail call void @free(ptr noundef %319)
  %351 = getelementptr inbounds nuw i8, ptr %270, i64 8
  store ptr %311, ptr %351, align 8, !tbaa !46
  %352 = getelementptr inbounds nuw i8, ptr %270, i64 16
  store ptr %315, ptr %352, align 8, !tbaa !47
  %353 = getelementptr inbounds nuw i8, ptr %270, i64 40
  store i64 %347, ptr %353, align 8, !tbaa !48
  br label %buchar_sparsematrix_finalize.specialized.2.exit

.preheader5.i227:                                 ; preds = %325, %.loopexit1.i229
  %354 = phi i64 [ %359, %.loopexit1.i229 ], [ %295, %325 ]
  %355 = phi i64 [ 1, %.loopexit1.i229 ], [ 0, %325 ]
  %356 = phi i64 [ %347, %.loopexit1.i229 ], [ 0, %325 ]
  %357 = add nuw nsw i64 %355, 1
  %358 = getelementptr inbounds nuw i64, ptr %274, i64 %357
  %359 = load i64, ptr %358, align 8, !tbaa !31
  %360 = getelementptr inbounds nuw i64, ptr %326, i64 %355
  store i64 %356, ptr %360, align 8, !tbaa !31
  %361 = icmp slt i64 %354, %359
  br i1 %361, label %.preheader4.i231, label %.loopexit3.i228

.preheader4.i231:                                 ; preds = %.preheader5.i227, %.loopexit.i232
  %362 = phi i64 [ %382, %.loopexit.i232 ], [ %354, %.preheader5.i227 ]
  %363 = icmp sgt i64 %362, %354
  br i1 %363, label %364, label %.loopexit.i232

364:                                              ; preds = %.preheader4.i231
  %365 = getelementptr inbounds i64, ptr %311, i64 %362
  %366 = load i64, ptr %365, align 8, !tbaa !31
  br label %367

367:                                              ; preds = %373, %364
  %368 = phi i64 [ %369, %373 ], [ %362, %364 ]
  %369 = add nsw i64 %368, -1
  %370 = getelementptr inbounds i64, ptr %311, i64 %369
  %371 = load i64, ptr %370, align 8, !tbaa !31
  %372 = icmp slt i64 %366, %371
  br i1 %372, label %373, label %.loopexit.i232

373:                                              ; preds = %367
  %374 = getelementptr inbounds i64, ptr %311, i64 %368
  store i64 %371, ptr %374, align 8, !tbaa !31
  store i64 %366, ptr %370, align 8, !tbaa !31
  %375 = shl i64 %368, 3
  %376 = getelementptr inbounds i8, ptr %315, i64 %375
  %377 = load i64, ptr %376, align 1, !noalias !73
  %378 = shl i64 %369, 3
  %379 = getelementptr inbounds i8, ptr %315, i64 %378
  %380 = load i64, ptr %379, align 1, !noalias !76
  store i64 %380, ptr %376, align 1
  store i64 %377, ptr %379, align 1
  %381 = icmp sgt i64 %369, %354
  br i1 %381, label %367, label %.loopexit.i232, !llvm.loop !79

.loopexit.i232:                                   ; preds = %373, %367, %.preheader4.i231
  %382 = add nsw i64 %362, 1
  %383 = icmp eq i64 %382, %359
  br i1 %383, label %.preheader2.i233, label %.preheader4.i231, !llvm.loop !80

.loopexit3.i228:                                  ; preds = %409, %.preheader5.i227
  %384 = phi i64 [ %356, %.preheader5.i227 ], [ %410, %409 ]
  %385 = icmp slt i64 %356, %384
  br i1 %385, label %.preheader.i230, label %.loopexit1.i229

.preheader2.i233:                                 ; preds = %.loopexit.i232, %409
  %386 = phi i64 [ %411, %409 ], [ %354, %.loopexit.i232 ]
  %387 = phi i64 [ %410, %409 ], [ %356, %.loopexit.i232 ]
  %388 = getelementptr inbounds i64, ptr %311, i64 %386
  %389 = load i64, ptr %388, align 8, !tbaa !31
  %390 = shl i64 %386, 3
  %391 = getelementptr inbounds i8, ptr %315, i64 %390
  %392 = load i64, ptr %391, align 1, !noalias !81
  %393 = icmp sgt i64 %387, %356
  br i1 %393, label %394, label %404

394:                                              ; preds = %.preheader2.i233
  %395 = add nsw i64 %387, -1
  %396 = getelementptr inbounds i64, ptr %311, i64 %395
  %397 = load i64, ptr %396, align 8, !tbaa !31
  %398 = icmp eq i64 %397, %389
  br i1 %398, label %399, label %404

399:                                              ; preds = %394
  %400 = shl i64 %395, 3
  %401 = getelementptr inbounds i8, ptr %315, i64 %400
  %402 = load i64, ptr %401, align 1, !noalias !84
  %403 = add i64 %402, %392
  store i64 %403, ptr %401, align 1
  br label %409

404:                                              ; preds = %394, %.preheader2.i233
  %405 = getelementptr inbounds i64, ptr %311, i64 %387
  store i64 %389, ptr %405, align 8, !tbaa !31
  %406 = shl i64 %387, 3
  %407 = getelementptr inbounds i8, ptr %315, i64 %406
  store i64 %392, ptr %407, align 1
  %408 = add i64 %387, 1
  br label %409

409:                                              ; preds = %404, %399
  %410 = phi i64 [ %408, %404 ], [ %387, %399 ]
  %411 = add nsw i64 %386, 1
  %412 = icmp eq i64 %411, %359
  br i1 %412, label %.loopexit3.i228, label %.preheader2.i233, !llvm.loop !87

.preheader.i230:                                  ; preds = %.loopexit3.i228, %426
  %413 = phi i64 [ %428, %426 ], [ %356, %.loopexit3.i228 ]
  %414 = phi i64 [ %427, %426 ], [ %356, %.loopexit3.i228 ]
  %415 = shl i64 %413, 3
  %416 = getelementptr inbounds i8, ptr %315, i64 %415
  %417 = load i64, ptr %416, align 1, !noalias !88
  %418 = icmp eq i64 %417, 0
  br i1 %418, label %426, label %419

419:                                              ; preds = %.preheader.i230
  %420 = getelementptr inbounds i64, ptr %311, i64 %413
  %421 = load i64, ptr %420, align 8, !tbaa !31
  %422 = getelementptr inbounds i64, ptr %311, i64 %414
  store i64 %421, ptr %422, align 8, !tbaa !31
  %423 = shl i64 %414, 3
  %424 = getelementptr inbounds i8, ptr %315, i64 %423
  store i64 %417, ptr %424, align 1
  %425 = add i64 %414, 1
  br label %426

426:                                              ; preds = %419, %.preheader.i230
  %427 = phi i64 [ %425, %419 ], [ %414, %.preheader.i230 ]
  %428 = add nsw i64 %413, 1
  %429 = icmp eq i64 %428, %384
  br i1 %429, label %.loopexit1.i229, label %.preheader.i230, !llvm.loop !91

buchar_sparsematrix_finalize.specialized.2.exit:  ; preds = %buchar_sparsematrix_finalize.specialized.1.exit, %349
  store ptr %270, ptr @__bucle.src.14.integer_matrix, align 8
  store i64 2, ptr %12, align 8
  %430 = call ptr @buchar_dynarray_new_shaped(i64 1, i64 8, ptr nonnull %12)
  %431 = load ptr, ptr %430, align 8, !tbaa !92
  %432 = getelementptr inbounds nuw i8, ptr %430, i64 24
  store i64 2, ptr %431, align 4
  %433 = load ptr, ptr %430, align 8, !tbaa !92
  %434 = load i64, ptr %432, align 8, !tbaa !31
  %435 = getelementptr inbounds i8, ptr %433, i64 %434
  store i64 3, ptr %435, align 4
  store ptr %430, ptr @__bucle.src.14.integer_vector, align 8
  store i64 2, ptr %13, align 8
  %436 = call ptr @buchar_dynarray_new_shaped(i64 1, i64 16, ptr nonnull %13)
  %437 = load ptr, ptr %436, align 8, !tbaa !92
  %438 = getelementptr inbounds nuw i8, ptr %436, i64 24
  store double 1.000000e+00, ptr %437, align 8
  %.repack118 = getelementptr inbounds nuw i8, ptr %437, i64 8
  store double 1.000000e+00, ptr %.repack118, align 8
  %439 = load ptr, ptr %436, align 8, !tbaa !92
  %440 = load i64, ptr %438, align 8, !tbaa !31
  %441 = getelementptr inbounds i8, ptr %439, i64 %440
  store double 2.000000e+00, ptr %441, align 8
  %.repack119 = getelementptr inbounds nuw i8, ptr %441, i64 8
  store double 0.000000e+00, ptr %.repack119, align 8
  store ptr %436, ptr @__bucle.src.14.complex_vector, align 8
  %442 = load ptr, ptr @__bucle.src.14.complex_matrix, align 8
  %443 = load ptr, ptr @__bucle.src.14.integer_vector, align 8
  %444 = getelementptr inbounds nuw i8, ptr %442, i64 32
  %445 = load i64, ptr %444, align 4
  %446 = getelementptr inbounds nuw i8, ptr %443, i64 40
  %447 = load i64, ptr %446, align 8, !tbaa !31
  %.not = icmp eq i64 %447, %445
  br i1 %.not, label %linalg.extent.ok1, label %linalg.extent.err0

linalg.extent.err0:                               ; preds = %buchar_sparsematrix_finalize.specialized.2.exit
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.532, ptr nonnull @.str.lit.209, i64 %445, i64 %447)
  unreachable

linalg.extent.ok1:                                ; preds = %buchar_sparsematrix_finalize.specialized.2.exit
  %448 = getelementptr inbounds nuw i8, ptr %442, i64 24
  %449 = load i64, ptr %448, align 4
  store i64 %449, ptr %14, align 8
  %450 = call ptr @buchar_dynarray_new_shaped(i64 1, i64 16, ptr nonnull %14)
  %451 = load ptr, ptr %450, align 8, !tbaa !92
  %452 = load ptr, ptr %442, align 8
  %453 = getelementptr inbounds nuw i8, ptr %442, i64 8
  %454 = load ptr, ptr %453, align 8
  %455 = getelementptr inbounds nuw i8, ptr %442, i64 16
  %456 = load ptr, ptr %455, align 8
  %457 = load ptr, ptr %443, align 8, !tbaa !92
  tail call void @llvm.experimental.noalias.scope.decl(metadata !93)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !96)
  %458 = icmp sgt i64 %449, 0
  br i1 %458, label %459, label %buchar_linalg_spmv_c128.exit

459:                                              ; preds = %linalg.extent.ok1
  %460 = load i64, ptr %452, align 8, !tbaa !31, !alias.scope !93, !noalias !96
  br label %461

461:                                              ; preds = %.loopexit.i235, %459
  %462 = phi i64 [ %466, %.loopexit.i235 ], [ %460, %459 ]
  %463 = phi i64 [ %464, %.loopexit.i235 ], [ 0, %459 ]
  %464 = add nuw nsw i64 %463, 1
  %465 = getelementptr inbounds nuw i64, ptr %452, i64 %464
  %466 = load i64, ptr %465, align 8, !tbaa !31, !alias.scope !93, !noalias !96
  %467 = icmp slt i64 %462, %466
  br i1 %467, label %.preheader.i236, label %.loopexit.i235

.loopexit.i235:                                   ; preds = %.preheader.i236, %461
  %468 = phi <2 x double> [ zeroinitializer, %461 ], [ %488, %.preheader.i236 ]
  %469 = getelementptr inbounds nuw { double, double }, ptr %451, i64 %463
  store <2 x double> %468, ptr %469, align 8, !tbaa !98, !noalias !100
  %470 = icmp eq i64 %464, %449
  br i1 %470, label %buchar_linalg_spmv_c128.exit, label %461, !llvm.loop !101

.preheader.i236:                                  ; preds = %461, %.preheader.i236
  %471 = phi i64 [ %489, %.preheader.i236 ], [ %462, %461 ]
  %472 = phi <2 x double> [ %488, %.preheader.i236 ], [ zeroinitializer, %461 ]
  %473 = getelementptr inbounds { double, double }, ptr %456, i64 %471
  %474 = load <2 x double>, ptr %473, align 8, !tbaa !98, !noalias !100
  %475 = getelementptr inbounds i64, ptr %454, i64 %471
  %476 = load i64, ptr %475, align 8, !tbaa !31, !alias.scope !96, !noalias !93
  %477 = getelementptr inbounds i64, ptr %457, i64 %476
  %478 = load i64, ptr %477, align 8, !tbaa !31, !noalias !102
  %479 = sitofp i64 %478 to double
  %480 = insertelement <2 x double> poison, double %479, i64 0
  %481 = shufflevector <2 x double> %480, <2 x double> poison, <2 x i32> zeroinitializer
  %482 = fmul <2 x double> %474, %481
  %483 = fmul <2 x double> %474, zeroinitializer
  %484 = shufflevector <2 x double> %483, <2 x double> poison, <2 x i32> <i32 1, i32 0>
  %485 = fsub <2 x double> %482, %484
  %486 = fadd <2 x double> %484, %482
  %487 = shufflevector <2 x double> %485, <2 x double> %486, <2 x i32> <i32 0, i32 3>
  %488 = fadd <2 x double> %472, %487
  %489 = add nsw i64 %471, 1
  %490 = icmp eq i64 %489, %466
  br i1 %490, label %.loopexit.i235, label %.preheader.i236, !llvm.loop !105

buchar_linalg_spmv_c128.exit:                     ; preds = %.loopexit.i235, %linalg.extent.ok1
  store ptr %450, ptr @__bucle.src.15.complex_product, align 8
  %491 = load ptr, ptr @__bucle.src.14.integer_matrix, align 8
  %492 = load ptr, ptr @__bucle.src.14.complex_vector, align 8
  %493 = getelementptr inbounds nuw i8, ptr %491, i64 32
  %494 = load i64, ptr %493, align 4
  %495 = getelementptr inbounds nuw i8, ptr %492, i64 40
  %496 = load i64, ptr %495, align 8, !tbaa !31
  %.not120 = icmp eq i64 %496, %494
  br i1 %.not120, label %linalg.extent.ok3, label %linalg.extent.err2

linalg.extent.err2:                               ; preds = %buchar_linalg_spmv_c128.exit
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.532, ptr nonnull @.str.lit.209, i64 %494, i64 %496)
  unreachable

linalg.extent.ok3:                                ; preds = %buchar_linalg_spmv_c128.exit
  %497 = getelementptr inbounds nuw i8, ptr %491, i64 24
  %498 = load i64, ptr %497, align 4
  store i64 %498, ptr %15, align 8
  %499 = call ptr @buchar_dynarray_new_shaped(i64 1, i64 16, ptr nonnull %15)
  %500 = load ptr, ptr %499, align 8, !tbaa !92
  %501 = load ptr, ptr %491, align 8
  %502 = getelementptr inbounds nuw i8, ptr %491, i64 8
  %503 = load ptr, ptr %502, align 8
  %504 = getelementptr inbounds nuw i8, ptr %491, i64 16
  %505 = load ptr, ptr %504, align 8
  %506 = load ptr, ptr %492, align 8, !tbaa !92
  tail call void @llvm.experimental.noalias.scope.decl(metadata !106)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !109)
  %507 = icmp sgt i64 %498, 0
  br i1 %507, label %508, label %buchar_linalg_spmv_c128.exit239

508:                                              ; preds = %linalg.extent.ok3
  %509 = load i64, ptr %501, align 8, !tbaa !31, !alias.scope !106, !noalias !109
  br label %510

510:                                              ; preds = %.loopexit.i237, %508
  %511 = phi i64 [ %515, %.loopexit.i237 ], [ %509, %508 ]
  %512 = phi i64 [ %513, %.loopexit.i237 ], [ 0, %508 ]
  %513 = add nuw nsw i64 %512, 1
  %514 = getelementptr inbounds nuw i64, ptr %501, i64 %513
  %515 = load i64, ptr %514, align 8, !tbaa !31, !alias.scope !106, !noalias !109
  %516 = icmp slt i64 %511, %515
  br i1 %516, label %.preheader.i238, label %.loopexit.i237

.loopexit.i237:                                   ; preds = %.preheader.i238, %510
  %517 = phi <2 x double> [ zeroinitializer, %510 ], [ %542, %.preheader.i238 ]
  %518 = getelementptr inbounds nuw { double, double }, ptr %500, i64 %512
  store <2 x double> %517, ptr %518, align 8, !tbaa !98, !noalias !111
  %519 = icmp eq i64 %513, %498
  br i1 %519, label %buchar_linalg_spmv_c128.exit239, label %510, !llvm.loop !101

.preheader.i238:                                  ; preds = %510, %.preheader.i238
  %520 = phi i64 [ %543, %.preheader.i238 ], [ %511, %510 ]
  %521 = phi <2 x double> [ %542, %.preheader.i238 ], [ zeroinitializer, %510 ]
  %522 = getelementptr inbounds i64, ptr %505, i64 %520
  %523 = load i64, ptr %522, align 8, !tbaa !31, !noalias !112
  %524 = sitofp i64 %523 to double
  %525 = insertelement <2 x double> <double poison, double 0.000000e+00>, double %524, i64 0
  %526 = getelementptr inbounds i64, ptr %503, i64 %520
  %527 = load i64, ptr %526, align 8, !tbaa !31, !alias.scope !109, !noalias !106
  %528 = getelementptr inbounds { double, double }, ptr %506, i64 %527
  %529 = load double, ptr %528, align 8, !tbaa !98, !noalias !111
  %530 = getelementptr inbounds nuw i8, ptr %528, i64 8
  %531 = load double, ptr %530, align 8, !tbaa !98, !noalias !111
  %532 = insertelement <2 x double> poison, double %529, i64 0
  %533 = shufflevector <2 x double> %532, <2 x double> poison, <2 x i32> zeroinitializer
  %534 = fmul <2 x double> %525, %533
  %535 = insertelement <2 x double> poison, double %531, i64 0
  %536 = shufflevector <2 x double> %525, <2 x double> poison, <2 x i32> <i32 1, i32 0>
  %537 = shufflevector <2 x double> %535, <2 x double> poison, <2 x i32> zeroinitializer
  %538 = fmul <2 x double> %536, %537
  %539 = fsub <2 x double> %534, %538
  %540 = fadd <2 x double> %534, %538
  %541 = shufflevector <2 x double> %539, <2 x double> %540, <2 x i32> <i32 0, i32 3>
  %542 = fadd <2 x double> %521, %541
  %543 = add nsw i64 %520, 1
  %544 = icmp eq i64 %543, %515
  br i1 %544, label %.loopexit.i237, label %.preheader.i238, !llvm.loop !105

buchar_linalg_spmv_c128.exit239:                  ; preds = %.loopexit.i237, %linalg.extent.ok3
  store ptr %499, ptr @__bucle.src.13.mixed_product, align 8
  %545 = load ptr, ptr @__bucle.src.15.complex_product, align 8
  %546 = getelementptr inbounds nuw i8, ptr %545, i64 40
  %547 = load i64, ptr %546, align 8, !tbaa !31
  %548 = icmp sgt i64 %547, 0
  br i1 %548, label %buchar_dynarray_addr1.exit, label %549

549:                                              ; preds = %buchar_linalg_spmv_c128.exit239
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 0, i64 noundef %547)
  unreachable

buchar_dynarray_addr1.exit:                       ; preds = %buchar_linalg_spmv_c128.exit239
  %550 = load ptr, ptr %545, align 8, !tbaa !92
  %.unpack = load double, ptr %550, align 8
  %.elt121 = getelementptr inbounds nuw i8, ptr %550, i64 8
  %.unpack122 = load double, ptr %.elt121, align 8
  %551 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack) #31
  %552 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack122) #31
  %putchar.i = tail call i32 @putchar(i32 105)
  %putchar.i240 = tail call i32 @putchar(i32 10)
  %553 = load ptr, ptr @__bucle.src.15.complex_product, align 8
  %554 = getelementptr inbounds nuw i8, ptr %553, i64 40
  %555 = load i64, ptr %554, align 8, !tbaa !31
  %556 = icmp sgt i64 %555, 1
  br i1 %556, label %buchar_dynarray_addr1.exit241, label %557

557:                                              ; preds = %buchar_dynarray_addr1.exit
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 1, i64 noundef %555)
  unreachable

buchar_dynarray_addr1.exit241:                    ; preds = %buchar_dynarray_addr1.exit
  %558 = load ptr, ptr %553, align 8, !tbaa !92
  %559 = getelementptr inbounds nuw i8, ptr %553, i64 24
  %560 = load i64, ptr %559, align 8, !tbaa !31
  %561 = getelementptr inbounds i8, ptr %558, i64 %560
  %.unpack125 = load double, ptr %561, align 8
  %.elt126 = getelementptr inbounds nuw i8, ptr %561, i64 8
  %.unpack127 = load double, ptr %.elt126, align 8
  %562 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack125) #31
  %563 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack127) #31
  %putchar.i242 = tail call i32 @putchar(i32 105)
  %putchar.i243 = tail call i32 @putchar(i32 10)
  %564 = load ptr, ptr @__bucle.src.13.mixed_product, align 8
  %565 = getelementptr inbounds nuw i8, ptr %564, i64 40
  %566 = load i64, ptr %565, align 8, !tbaa !31
  %567 = icmp sgt i64 %566, 0
  br i1 %567, label %buchar_dynarray_addr1.exit244, label %568

568:                                              ; preds = %buchar_dynarray_addr1.exit241
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 0, i64 noundef %566)
  unreachable

buchar_dynarray_addr1.exit244:                    ; preds = %buchar_dynarray_addr1.exit241
  %569 = load ptr, ptr %564, align 8, !tbaa !92
  %.unpack130 = load double, ptr %569, align 8
  %.elt131 = getelementptr inbounds nuw i8, ptr %569, i64 8
  %.unpack132 = load double, ptr %.elt131, align 8
  %570 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack130) #31
  %571 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack132) #31
  %putchar.i245 = tail call i32 @putchar(i32 105)
  %putchar.i246 = tail call i32 @putchar(i32 10)
  %572 = load ptr, ptr @__bucle.src.13.mixed_product, align 8
  %573 = getelementptr inbounds nuw i8, ptr %572, i64 40
  %574 = load i64, ptr %573, align 8, !tbaa !31
  %575 = icmp sgt i64 %574, 1
  br i1 %575, label %buchar_dynarray_addr1.exit247, label %576

576:                                              ; preds = %buchar_dynarray_addr1.exit244
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 1, i64 noundef %574)
  unreachable

buchar_dynarray_addr1.exit247:                    ; preds = %buchar_dynarray_addr1.exit244
  %577 = load ptr, ptr %572, align 8, !tbaa !92
  %578 = getelementptr inbounds nuw i8, ptr %572, i64 24
  %579 = load i64, ptr %578, align 8, !tbaa !31
  %580 = getelementptr inbounds i8, ptr %577, i64 %579
  %.unpack135 = load double, ptr %580, align 8
  %.elt136 = getelementptr inbounds nuw i8, ptr %580, i64 8
  %.unpack137 = load double, ptr %.elt136, align 8
  %581 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack135) #31
  %582 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack137) #31
  %putchar.i248 = tail call i32 @putchar(i32 105)
  %putchar.i249 = tail call i32 @putchar(i32 10)
  %583 = load ptr, ptr @__bucle.src.14.complex_matrix, align 8
  %584 = load ptr, ptr @__bucle.src.14.integer_matrix, align 8
  %585 = getelementptr inbounds nuw i8, ptr %583, i64 24
  %586 = load i64, ptr %585, align 4
  %587 = getelementptr inbounds nuw i8, ptr %583, i64 32
  %588 = load i64, ptr %587, align 4
  %589 = getelementptr inbounds nuw i8, ptr %584, i64 24
  %590 = load i64, ptr %589, align 4
  %.not140 = icmp eq i64 %590, %586
  br i1 %.not140, label %linalg.extent.ok5, label %linalg.extent.err4

linalg.extent.err4:                               ; preds = %buchar_dynarray_addr1.exit247
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.314, ptr nonnull @.str.lit.387, i64 %586, i64 %590)
  unreachable

linalg.extent.ok5:                                ; preds = %buchar_dynarray_addr1.exit247
  %591 = getelementptr inbounds nuw i8, ptr %584, i64 32
  %592 = load i64, ptr %591, align 4
  %.not141 = icmp eq i64 %592, %588
  br i1 %.not141, label %linalg.extent.ok7, label %linalg.extent.err6

linalg.extent.err6:                               ; preds = %linalg.extent.ok5
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.314, ptr nonnull @.str.lit.338, i64 %588, i64 %592)
  unreachable

linalg.extent.ok7:                                ; preds = %linalg.extent.ok5
  %593 = load ptr, ptr %583, align 8
  %594 = getelementptr inbounds nuw i8, ptr %583, i64 8
  %595 = load ptr, ptr %594, align 8
  %596 = getelementptr inbounds nuw i8, ptr %583, i64 16
  %597 = load ptr, ptr %596, align 8
  %598 = load ptr, ptr %584, align 8
  %599 = getelementptr inbounds nuw i8, ptr %584, i64 8
  %600 = load ptr, ptr %599, align 8
  %601 = getelementptr inbounds nuw i8, ptr %584, i64 16
  %602 = load ptr, ptr %601, align 8
  call void @buchar_linalg_spadd_c128(ptr nonnull %16, ptr nonnull %17, ptr nonnull %18, ptr nonnull %19, ptr nonnull %20, ptr %593, ptr %595, ptr %597, i64 2, ptr %598, ptr %600, ptr %602, i64 0, double 1.000000e+00, i64 %586)
  %603 = load i32, ptr %16, align 8
  %.not142 = icmp eq i32 %603, 0
  br i1 %.not142, label %linalg.status.ok9, label %linalg.status.err8

linalg.status.err8:                               ; preds = %linalg.extent.ok7
  %604 = getelementptr inbounds nuw i8, ptr %16, i64 8
  %605 = load i64, ptr %604, align 8
  tail call void @buchar_linalg_status_error(ptr nonnull @.str.lit.314, i32 %603, i64 %605)
  unreachable

linalg.status.ok9:                                ; preds = %linalg.extent.ok7
  %606 = load ptr, ptr %17, align 8
  %607 = load ptr, ptr %18, align 8
  %608 = load ptr, ptr %19, align 8
  %609 = load i64, ptr %20, align 8
  %610 = tail call ptr @buchar_sparsematrix_adopt(ptr %606, ptr %607, ptr %608, i64 %586, i64 %588, i64 %609, i64 16)
  store ptr %610, ptr @__bucle.src.5.added, align 8
  %611 = load ptr, ptr @__bucle.src.14.complex_matrix, align 8
  %612 = load ptr, ptr @__bucle.src.14.integer_matrix, align 8
  %613 = getelementptr inbounds nuw i8, ptr %611, i64 24
  %614 = load i64, ptr %613, align 4
  %615 = getelementptr inbounds nuw i8, ptr %611, i64 32
  %616 = load i64, ptr %615, align 4
  %617 = getelementptr inbounds nuw i8, ptr %612, i64 24
  %618 = load i64, ptr %617, align 4
  %.not143 = icmp eq i64 %618, %614
  br i1 %.not143, label %linalg.extent.ok11, label %linalg.extent.err10

linalg.extent.err10:                              ; preds = %linalg.status.ok9
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.366, ptr nonnull @.str.lit.387, i64 %614, i64 %618)
  unreachable

linalg.extent.ok11:                               ; preds = %linalg.status.ok9
  %619 = getelementptr inbounds nuw i8, ptr %612, i64 32
  %620 = load i64, ptr %619, align 4
  %.not144 = icmp eq i64 %620, %616
  br i1 %.not144, label %linalg.extent.ok13, label %linalg.extent.err12

linalg.extent.err12:                              ; preds = %linalg.extent.ok11
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.366, ptr nonnull @.str.lit.338, i64 %616, i64 %620)
  unreachable

linalg.extent.ok13:                               ; preds = %linalg.extent.ok11
  %621 = load ptr, ptr %611, align 8
  %622 = getelementptr inbounds nuw i8, ptr %611, i64 8
  %623 = load ptr, ptr %622, align 8
  %624 = getelementptr inbounds nuw i8, ptr %611, i64 16
  %625 = load ptr, ptr %624, align 8
  %626 = load ptr, ptr %612, align 8
  %627 = getelementptr inbounds nuw i8, ptr %612, i64 8
  %628 = load ptr, ptr %627, align 8
  %629 = getelementptr inbounds nuw i8, ptr %612, i64 16
  %630 = load ptr, ptr %629, align 8
  call void @buchar_linalg_spadd_c128(ptr nonnull %21, ptr nonnull %22, ptr nonnull %23, ptr nonnull %24, ptr nonnull %25, ptr %621, ptr %623, ptr %625, i64 2, ptr %626, ptr %628, ptr %630, i64 0, double -1.000000e+00, i64 %614)
  %631 = load i32, ptr %21, align 8
  %.not145 = icmp eq i32 %631, 0
  br i1 %.not145, label %linalg.status.ok15, label %linalg.status.err14

linalg.status.err14:                              ; preds = %linalg.extent.ok13
  %632 = getelementptr inbounds nuw i8, ptr %21, i64 8
  %633 = load i64, ptr %632, align 8
  tail call void @buchar_linalg_status_error(ptr nonnull @.str.lit.366, i32 %631, i64 %633)
  unreachable

linalg.status.ok15:                               ; preds = %linalg.extent.ok13
  %634 = load ptr, ptr %22, align 8
  %635 = load ptr, ptr %23, align 8
  %636 = load ptr, ptr %24, align 8
  %637 = load i64, ptr %25, align 8
  %638 = tail call ptr @buchar_sparsematrix_adopt(ptr %634, ptr %635, ptr %636, i64 %614, i64 %616, i64 %637, i64 16)
  store ptr %638, ptr @__bucle.src.10.subtracted, align 8
  %639 = load ptr, ptr @__bucle.src.14.complex_matrix, align 8
  %640 = load ptr, ptr @__bucle.src.14.integer_matrix, align 8
  %641 = getelementptr inbounds nuw i8, ptr %639, i64 24
  %642 = load i64, ptr %641, align 4
  %643 = getelementptr inbounds nuw i8, ptr %640, i64 32
  %644 = load i64, ptr %643, align 4
  %645 = getelementptr inbounds nuw i8, ptr %639, i64 32
  %646 = load i64, ptr %645, align 4
  %647 = getelementptr inbounds nuw i8, ptr %640, i64 24
  %648 = load i64, ptr %647, align 4
  %.not146 = icmp eq i64 %648, %646
  br i1 %.not146, label %linalg.extent.ok17, label %linalg.extent.err16

linalg.extent.err16:                              ; preds = %linalg.status.ok15
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.532, ptr nonnull @.str.lit.387, i64 %646, i64 %648)
  unreachable

linalg.extent.ok17:                               ; preds = %linalg.status.ok15
  %649 = load ptr, ptr %639, align 8
  %650 = getelementptr inbounds nuw i8, ptr %639, i64 8
  %651 = load ptr, ptr %650, align 8
  %652 = getelementptr inbounds nuw i8, ptr %639, i64 16
  %653 = load ptr, ptr %652, align 8
  %654 = load ptr, ptr %640, align 8
  %655 = getelementptr inbounds nuw i8, ptr %640, i64 8
  %656 = load ptr, ptr %655, align 8
  %657 = getelementptr inbounds nuw i8, ptr %640, i64 16
  %658 = load ptr, ptr %657, align 8
  call void @buchar_linalg_spmm_c128(ptr nonnull %26, ptr nonnull %27, ptr nonnull %28, ptr nonnull %29, ptr nonnull %30, ptr %649, ptr %651, ptr %653, i64 2, ptr %654, ptr %656, ptr %658, i64 0, i64 %642, i64 %644)
  %659 = load i32, ptr %26, align 8
  %.not147 = icmp eq i32 %659, 0
  br i1 %.not147, label %linalg.status.ok19, label %linalg.status.err18

linalg.status.err18:                              ; preds = %linalg.extent.ok17
  %660 = getelementptr inbounds nuw i8, ptr %26, i64 8
  %661 = load i64, ptr %660, align 8
  tail call void @buchar_linalg_status_error(ptr nonnull @.str.lit.532, i32 %659, i64 %661)
  unreachable

linalg.status.ok19:                               ; preds = %linalg.extent.ok17
  %662 = load ptr, ptr %27, align 8
  %663 = load ptr, ptr %28, align 8
  %664 = load ptr, ptr %29, align 8
  %665 = load i64, ptr %30, align 8
  %666 = tail call ptr @buchar_sparsematrix_adopt(ptr %662, ptr %663, ptr %664, i64 %642, i64 %644, i64 %665, i64 16)
  store ptr %666, ptr @__bucle.src.10.multiplied, align 8
  %667 = load ptr, ptr @__bucle.src.5.added, align 8
  %668 = getelementptr inbounds nuw i8, ptr %667, i64 48
  %669 = load i64, ptr %668, align 8, !tbaa !115
  %670 = getelementptr inbounds nuw i8, ptr %667, i64 24
  %671 = load i64, ptr %670, align 8, !tbaa !116
  %672 = icmp slt i64 %671, 1
  br i1 %672, label %677, label %673

673:                                              ; preds = %linalg.status.ok19
  %674 = getelementptr inbounds nuw i8, ptr %667, i64 32
  %675 = load i64, ptr %674, align 8, !tbaa !117
  %676 = icmp sgt i64 %675, 0
  br i1 %676, label %678, label %677

677:                                              ; preds = %673, %linalg.status.ok19
  tail call void @buchar_sparse_index_error(i64 noundef 0, i64 noundef 0) #31
  unreachable

678:                                              ; preds = %673
  %679 = load ptr, ptr %667, align 8, !tbaa !34
  %680 = load i64, ptr %679, align 8, !tbaa !31
  %681 = getelementptr i8, ptr %679, i64 8
  %682 = load i64, ptr %681, align 8, !tbaa !31
  %683 = getelementptr inbounds nuw i8, ptr %667, i64 8
  br label %684

684:                                              ; preds = %688, %678
  %685 = phi i64 [ %682, %678 ], [ %698, %688 ]
  %686 = phi i64 [ %680, %678 ], [ %699, %688 ]
  %687 = icmp slt i64 %686, %685
  br i1 %687, label %688, label %.loopexit.i250

688:                                              ; preds = %684
  %689 = sub i64 %685, %686
  %690 = sdiv i64 %689, 2
  %691 = add i64 %690, %686
  %692 = load ptr, ptr %683, align 8, !tbaa !46
  %693 = getelementptr inbounds i64, ptr %692, i64 %691
  %694 = load i64, ptr %693, align 8, !tbaa !31
  %695 = icmp eq i64 %694, 0
  %696 = icmp slt i64 %694, 0
  %697 = add i64 %691, 1
  %698 = select i1 %696, i64 %685, i64 %691
  %699 = select i1 %696, i64 %697, i64 %686
  br i1 %695, label %700, label %684, !llvm.loop !118

700:                                              ; preds = %688
  %701 = icmp sgt i64 %691, -1
  br i1 %701, label %702, label %.loopexit.i250

702:                                              ; preds = %700
  %703 = getelementptr inbounds nuw i8, ptr %667, i64 16
  %704 = load ptr, ptr %703, align 8, !tbaa !47
  %705 = mul i64 %691, %669
  %706 = getelementptr inbounds i8, ptr %704, i64 %705
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %31, ptr align 1 %706, i64 %669, i1 false)
  br label %buchar_sparsematrix_get.exit

.loopexit.i250:                                   ; preds = %684, %700
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %31, i8 0, i64 %669, i1 false)
  br label %buchar_sparsematrix_get.exit

buchar_sparsematrix_get.exit:                     ; preds = %702, %.loopexit.i250
  %.0..0..0..fca.0.load86 = load double, ptr %31, align 8
  %.8..8..8..fca.1.gep88.sroa_idx = getelementptr inbounds nuw i8, ptr %31, i64 8
  %.8..8..8..fca.1.load89 = load double, ptr %.8..8..8..fca.1.gep88.sroa_idx, align 8
  %707 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.0..0..0..fca.0.load86) #31
  %708 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.8..8..8..fca.1.load89) #31
  %putchar.i251 = tail call i32 @putchar(i32 105)
  %putchar.i252 = tail call i32 @putchar(i32 10)
  %709 = load ptr, ptr @__bucle.src.5.added, align 8
  %710 = getelementptr inbounds nuw i8, ptr %709, i64 48
  %711 = load i64, ptr %710, align 8, !tbaa !115
  %712 = getelementptr inbounds nuw i8, ptr %709, i64 24
  %713 = load i64, ptr %712, align 8, !tbaa !116
  %714 = icmp slt i64 %713, 2
  br i1 %714, label %719, label %715

715:                                              ; preds = %buchar_sparsematrix_get.exit
  %716 = getelementptr inbounds nuw i8, ptr %709, i64 32
  %717 = load i64, ptr %716, align 8, !tbaa !117
  %718 = icmp sgt i64 %717, 0
  br i1 %718, label %720, label %719

719:                                              ; preds = %715, %buchar_sparsematrix_get.exit
  tail call void @buchar_sparse_index_error(i64 noundef 1, i64 noundef 0) #31
  unreachable

720:                                              ; preds = %715
  %721 = load ptr, ptr %709, align 8, !tbaa !34
  %722 = getelementptr inbounds nuw i8, ptr %721, i64 8
  %723 = load i64, ptr %722, align 8, !tbaa !31
  %724 = getelementptr i8, ptr %721, i64 16
  %725 = load i64, ptr %724, align 8, !tbaa !31
  %726 = getelementptr inbounds nuw i8, ptr %709, i64 8
  br label %727

727:                                              ; preds = %731, %720
  %728 = phi i64 [ %725, %720 ], [ %741, %731 ]
  %729 = phi i64 [ %723, %720 ], [ %742, %731 ]
  %730 = icmp slt i64 %729, %728
  br i1 %730, label %731, label %.loopexit.i253

731:                                              ; preds = %727
  %732 = sub i64 %728, %729
  %733 = sdiv i64 %732, 2
  %734 = add i64 %733, %729
  %735 = load ptr, ptr %726, align 8, !tbaa !46
  %736 = getelementptr inbounds i64, ptr %735, i64 %734
  %737 = load i64, ptr %736, align 8, !tbaa !31
  %738 = icmp eq i64 %737, 0
  %739 = icmp slt i64 %737, 0
  %740 = add i64 %734, 1
  %741 = select i1 %739, i64 %728, i64 %734
  %742 = select i1 %739, i64 %740, i64 %729
  br i1 %738, label %743, label %727, !llvm.loop !118

743:                                              ; preds = %731
  %744 = icmp sgt i64 %734, -1
  br i1 %744, label %745, label %.loopexit.i253

745:                                              ; preds = %743
  %746 = getelementptr inbounds nuw i8, ptr %709, i64 16
  %747 = load ptr, ptr %746, align 8, !tbaa !47
  %748 = mul i64 %734, %711
  %749 = getelementptr inbounds i8, ptr %747, i64 %748
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %32, ptr align 1 %749, i64 %711, i1 false)
  br label %buchar_sparsematrix_get.exit254

.loopexit.i253:                                   ; preds = %727, %743
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %32, i8 0, i64 %711, i1 false)
  br label %buchar_sparsematrix_get.exit254

buchar_sparsematrix_get.exit254:                  ; preds = %745, %.loopexit.i253
  %.0..0..0..fca.0.load80 = load double, ptr %32, align 8
  %.8..8..8..fca.1.gep82.sroa_idx = getelementptr inbounds nuw i8, ptr %32, i64 8
  %.8..8..8..fca.1.load83 = load double, ptr %.8..8..8..fca.1.gep82.sroa_idx, align 8
  %750 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.0..0..0..fca.0.load80) #31
  %751 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.8..8..8..fca.1.load83) #31
  %putchar.i255 = tail call i32 @putchar(i32 105)
  %putchar.i256 = tail call i32 @putchar(i32 10)
  %752 = load ptr, ptr @__bucle.src.10.subtracted, align 8
  %753 = getelementptr inbounds nuw i8, ptr %752, i64 48
  %754 = load i64, ptr %753, align 8, !tbaa !115
  %755 = getelementptr inbounds nuw i8, ptr %752, i64 24
  %756 = load i64, ptr %755, align 8, !tbaa !116
  %757 = icmp slt i64 %756, 1
  br i1 %757, label %762, label %758

758:                                              ; preds = %buchar_sparsematrix_get.exit254
  %759 = getelementptr inbounds nuw i8, ptr %752, i64 32
  %760 = load i64, ptr %759, align 8, !tbaa !117
  %761 = icmp sgt i64 %760, 1
  br i1 %761, label %763, label %762

762:                                              ; preds = %758, %buchar_sparsematrix_get.exit254
  tail call void @buchar_sparse_index_error(i64 noundef 0, i64 noundef 1) #31
  unreachable

763:                                              ; preds = %758
  %764 = load ptr, ptr %752, align 8, !tbaa !34
  %765 = load i64, ptr %764, align 8, !tbaa !31
  %766 = getelementptr i8, ptr %764, i64 8
  %767 = load i64, ptr %766, align 8, !tbaa !31
  %768 = getelementptr inbounds nuw i8, ptr %752, i64 8
  br label %769

769:                                              ; preds = %773, %763
  %770 = phi i64 [ %767, %763 ], [ %783, %773 ]
  %771 = phi i64 [ %765, %763 ], [ %784, %773 ]
  %772 = icmp slt i64 %771, %770
  br i1 %772, label %773, label %.loopexit.i257

773:                                              ; preds = %769
  %774 = sub i64 %770, %771
  %775 = sdiv i64 %774, 2
  %776 = add i64 %775, %771
  %777 = load ptr, ptr %768, align 8, !tbaa !46
  %778 = getelementptr inbounds i64, ptr %777, i64 %776
  %779 = load i64, ptr %778, align 8, !tbaa !31
  %780 = icmp eq i64 %779, 1
  %781 = icmp slt i64 %779, 1
  %782 = add i64 %776, 1
  %783 = select i1 %781, i64 %770, i64 %776
  %784 = select i1 %781, i64 %782, i64 %771
  br i1 %780, label %785, label %769, !llvm.loop !118

785:                                              ; preds = %773
  %786 = icmp sgt i64 %776, -1
  br i1 %786, label %787, label %.loopexit.i257

787:                                              ; preds = %785
  %788 = getelementptr inbounds nuw i8, ptr %752, i64 16
  %789 = load ptr, ptr %788, align 8, !tbaa !47
  %790 = mul i64 %776, %754
  %791 = getelementptr inbounds i8, ptr %789, i64 %790
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %33, ptr align 1 %791, i64 %754, i1 false)
  br label %buchar_sparsematrix_get.exit258

.loopexit.i257:                                   ; preds = %769, %785
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %33, i8 0, i64 %754, i1 false)
  br label %buchar_sparsematrix_get.exit258

buchar_sparsematrix_get.exit258:                  ; preds = %787, %.loopexit.i257
  %.0..0..0..fca.0.load74 = load double, ptr %33, align 8
  %.8..8..8..fca.1.gep76.sroa_idx = getelementptr inbounds nuw i8, ptr %33, i64 8
  %.8..8..8..fca.1.load77 = load double, ptr %.8..8..8..fca.1.gep76.sroa_idx, align 8
  %792 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.0..0..0..fca.0.load74) #31
  %793 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.8..8..8..fca.1.load77) #31
  %putchar.i259 = tail call i32 @putchar(i32 105)
  %putchar.i260 = tail call i32 @putchar(i32 10)
  %794 = load ptr, ptr @__bucle.src.10.subtracted, align 8
  %795 = getelementptr inbounds nuw i8, ptr %794, i64 48
  %796 = load i64, ptr %795, align 8, !tbaa !115
  %797 = getelementptr inbounds nuw i8, ptr %794, i64 24
  %798 = load i64, ptr %797, align 8, !tbaa !116
  %799 = icmp slt i64 %798, 2
  br i1 %799, label %804, label %800

800:                                              ; preds = %buchar_sparsematrix_get.exit258
  %801 = getelementptr inbounds nuw i8, ptr %794, i64 32
  %802 = load i64, ptr %801, align 8, !tbaa !117
  %803 = icmp sgt i64 %802, 0
  br i1 %803, label %805, label %804

804:                                              ; preds = %800, %buchar_sparsematrix_get.exit258
  tail call void @buchar_sparse_index_error(i64 noundef 1, i64 noundef 0) #31
  unreachable

805:                                              ; preds = %800
  %806 = load ptr, ptr %794, align 8, !tbaa !34
  %807 = getelementptr inbounds nuw i8, ptr %806, i64 8
  %808 = load i64, ptr %807, align 8, !tbaa !31
  %809 = getelementptr i8, ptr %806, i64 16
  %810 = load i64, ptr %809, align 8, !tbaa !31
  %811 = getelementptr inbounds nuw i8, ptr %794, i64 8
  br label %812

812:                                              ; preds = %816, %805
  %813 = phi i64 [ %810, %805 ], [ %826, %816 ]
  %814 = phi i64 [ %808, %805 ], [ %827, %816 ]
  %815 = icmp slt i64 %814, %813
  br i1 %815, label %816, label %.loopexit.i261

816:                                              ; preds = %812
  %817 = sub i64 %813, %814
  %818 = sdiv i64 %817, 2
  %819 = add i64 %818, %814
  %820 = load ptr, ptr %811, align 8, !tbaa !46
  %821 = getelementptr inbounds i64, ptr %820, i64 %819
  %822 = load i64, ptr %821, align 8, !tbaa !31
  %823 = icmp eq i64 %822, 0
  %824 = icmp slt i64 %822, 0
  %825 = add i64 %819, 1
  %826 = select i1 %824, i64 %813, i64 %819
  %827 = select i1 %824, i64 %825, i64 %814
  br i1 %823, label %828, label %812, !llvm.loop !118

828:                                              ; preds = %816
  %829 = icmp sgt i64 %819, -1
  br i1 %829, label %830, label %.loopexit.i261

830:                                              ; preds = %828
  %831 = getelementptr inbounds nuw i8, ptr %794, i64 16
  %832 = load ptr, ptr %831, align 8, !tbaa !47
  %833 = mul i64 %819, %796
  %834 = getelementptr inbounds i8, ptr %832, i64 %833
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %34, ptr align 1 %834, i64 %796, i1 false)
  br label %buchar_sparsematrix_get.exit262

.loopexit.i261:                                   ; preds = %812, %828
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %34, i8 0, i64 %796, i1 false)
  br label %buchar_sparsematrix_get.exit262

buchar_sparsematrix_get.exit262:                  ; preds = %830, %.loopexit.i261
  %.0..0..0..fca.0.load68 = load double, ptr %34, align 8
  %.8..8..8..fca.1.gep70.sroa_idx = getelementptr inbounds nuw i8, ptr %34, i64 8
  %.8..8..8..fca.1.load71 = load double, ptr %.8..8..8..fca.1.gep70.sroa_idx, align 8
  %835 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.0..0..0..fca.0.load68) #31
  %836 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.8..8..8..fca.1.load71) #31
  %putchar.i263 = tail call i32 @putchar(i32 105)
  %putchar.i264 = tail call i32 @putchar(i32 10)
  %837 = load ptr, ptr @__bucle.src.10.multiplied, align 8
  %838 = getelementptr inbounds nuw i8, ptr %837, i64 48
  %839 = load i64, ptr %838, align 8, !tbaa !115
  %840 = getelementptr inbounds nuw i8, ptr %837, i64 24
  %841 = load i64, ptr %840, align 8, !tbaa !116
  %842 = icmp slt i64 %841, 1
  br i1 %842, label %847, label %843

843:                                              ; preds = %buchar_sparsematrix_get.exit262
  %844 = getelementptr inbounds nuw i8, ptr %837, i64 32
  %845 = load i64, ptr %844, align 8, !tbaa !117
  %846 = icmp sgt i64 %845, 0
  br i1 %846, label %848, label %847

847:                                              ; preds = %843, %buchar_sparsematrix_get.exit262
  tail call void @buchar_sparse_index_error(i64 noundef 0, i64 noundef 0) #31
  unreachable

848:                                              ; preds = %843
  %849 = load ptr, ptr %837, align 8, !tbaa !34
  %850 = load i64, ptr %849, align 8, !tbaa !31
  %851 = getelementptr i8, ptr %849, i64 8
  %852 = load i64, ptr %851, align 8, !tbaa !31
  %853 = getelementptr inbounds nuw i8, ptr %837, i64 8
  br label %854

854:                                              ; preds = %858, %848
  %855 = phi i64 [ %852, %848 ], [ %868, %858 ]
  %856 = phi i64 [ %850, %848 ], [ %869, %858 ]
  %857 = icmp slt i64 %856, %855
  br i1 %857, label %858, label %.loopexit.i265

858:                                              ; preds = %854
  %859 = sub i64 %855, %856
  %860 = sdiv i64 %859, 2
  %861 = add i64 %860, %856
  %862 = load ptr, ptr %853, align 8, !tbaa !46
  %863 = getelementptr inbounds i64, ptr %862, i64 %861
  %864 = load i64, ptr %863, align 8, !tbaa !31
  %865 = icmp eq i64 %864, 0
  %866 = icmp slt i64 %864, 0
  %867 = add i64 %861, 1
  %868 = select i1 %866, i64 %855, i64 %861
  %869 = select i1 %866, i64 %867, i64 %856
  br i1 %865, label %870, label %854, !llvm.loop !118

870:                                              ; preds = %858
  %871 = icmp sgt i64 %861, -1
  br i1 %871, label %872, label %.loopexit.i265

872:                                              ; preds = %870
  %873 = getelementptr inbounds nuw i8, ptr %837, i64 16
  %874 = load ptr, ptr %873, align 8, !tbaa !47
  %875 = mul i64 %861, %839
  %876 = getelementptr inbounds i8, ptr %874, i64 %875
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %35, ptr align 1 %876, i64 %839, i1 false)
  br label %buchar_sparsematrix_get.exit266

.loopexit.i265:                                   ; preds = %854, %870
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %35, i8 0, i64 %839, i1 false)
  br label %buchar_sparsematrix_get.exit266

buchar_sparsematrix_get.exit266:                  ; preds = %872, %.loopexit.i265
  %.0..0..0..fca.0.load62 = load double, ptr %35, align 8
  %.8..8..8..fca.1.gep64.sroa_idx = getelementptr inbounds nuw i8, ptr %35, i64 8
  %.8..8..8..fca.1.load65 = load double, ptr %.8..8..8..fca.1.gep64.sroa_idx, align 8
  %877 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.0..0..0..fca.0.load62) #31
  %878 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.8..8..8..fca.1.load65) #31
  %putchar.i267 = tail call i32 @putchar(i32 105)
  %putchar.i268 = tail call i32 @putchar(i32 10)
  %879 = load ptr, ptr @__bucle.src.10.multiplied, align 8
  %880 = getelementptr inbounds nuw i8, ptr %879, i64 48
  %881 = load i64, ptr %880, align 8, !tbaa !115
  %882 = getelementptr inbounds nuw i8, ptr %879, i64 24
  %883 = load i64, ptr %882, align 8, !tbaa !116
  %884 = icmp slt i64 %883, 1
  br i1 %884, label %889, label %885

885:                                              ; preds = %buchar_sparsematrix_get.exit266
  %886 = getelementptr inbounds nuw i8, ptr %879, i64 32
  %887 = load i64, ptr %886, align 8, !tbaa !117
  %888 = icmp sgt i64 %887, 1
  br i1 %888, label %890, label %889

889:                                              ; preds = %885, %buchar_sparsematrix_get.exit266
  tail call void @buchar_sparse_index_error(i64 noundef 0, i64 noundef 1) #31
  unreachable

890:                                              ; preds = %885
  %891 = load ptr, ptr %879, align 8, !tbaa !34
  %892 = load i64, ptr %891, align 8, !tbaa !31
  %893 = getelementptr i8, ptr %891, i64 8
  %894 = load i64, ptr %893, align 8, !tbaa !31
  %895 = getelementptr inbounds nuw i8, ptr %879, i64 8
  br label %896

896:                                              ; preds = %900, %890
  %897 = phi i64 [ %894, %890 ], [ %910, %900 ]
  %898 = phi i64 [ %892, %890 ], [ %911, %900 ]
  %899 = icmp slt i64 %898, %897
  br i1 %899, label %900, label %.loopexit.i269

900:                                              ; preds = %896
  %901 = sub i64 %897, %898
  %902 = sdiv i64 %901, 2
  %903 = add i64 %902, %898
  %904 = load ptr, ptr %895, align 8, !tbaa !46
  %905 = getelementptr inbounds i64, ptr %904, i64 %903
  %906 = load i64, ptr %905, align 8, !tbaa !31
  %907 = icmp eq i64 %906, 1
  %908 = icmp slt i64 %906, 1
  %909 = add i64 %903, 1
  %910 = select i1 %908, i64 %897, i64 %903
  %911 = select i1 %908, i64 %909, i64 %898
  br i1 %907, label %912, label %896, !llvm.loop !118

912:                                              ; preds = %900
  %913 = icmp sgt i64 %903, -1
  br i1 %913, label %914, label %.loopexit.i269

914:                                              ; preds = %912
  %915 = getelementptr inbounds nuw i8, ptr %879, i64 16
  %916 = load ptr, ptr %915, align 8, !tbaa !47
  %917 = mul i64 %903, %881
  %918 = getelementptr inbounds i8, ptr %916, i64 %917
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %36, ptr align 1 %918, i64 %881, i1 false)
  br label %buchar_sparsematrix_get.exit270

.loopexit.i269:                                   ; preds = %896, %912
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %36, i8 0, i64 %881, i1 false)
  br label %buchar_sparsematrix_get.exit270

buchar_sparsematrix_get.exit270:                  ; preds = %914, %.loopexit.i269
  %.0..0..0..fca.0.load56 = load double, ptr %36, align 8
  %.8..8..8..fca.1.gep58.sroa_idx = getelementptr inbounds nuw i8, ptr %36, i64 8
  %.8..8..8..fca.1.load59 = load double, ptr %.8..8..8..fca.1.gep58.sroa_idx, align 8
  %919 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.0..0..0..fca.0.load56) #31
  %920 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.8..8..8..fca.1.load59) #31
  %putchar.i271 = tail call i32 @putchar(i32 105)
  %putchar.i272 = tail call i32 @putchar(i32 10)
  %921 = load ptr, ptr @__bucle.src.10.multiplied, align 8
  %922 = getelementptr inbounds nuw i8, ptr %921, i64 48
  %923 = load i64, ptr %922, align 8, !tbaa !115
  %924 = getelementptr inbounds nuw i8, ptr %921, i64 24
  %925 = load i64, ptr %924, align 8, !tbaa !116
  %926 = icmp slt i64 %925, 2
  br i1 %926, label %931, label %927

927:                                              ; preds = %buchar_sparsematrix_get.exit270
  %928 = getelementptr inbounds nuw i8, ptr %921, i64 32
  %929 = load i64, ptr %928, align 8, !tbaa !117
  %930 = icmp sgt i64 %929, 0
  br i1 %930, label %932, label %931

931:                                              ; preds = %927, %buchar_sparsematrix_get.exit270
  tail call void @buchar_sparse_index_error(i64 noundef 1, i64 noundef 0) #31
  unreachable

932:                                              ; preds = %927
  %933 = load ptr, ptr %921, align 8, !tbaa !34
  %934 = getelementptr inbounds nuw i8, ptr %933, i64 8
  %935 = load i64, ptr %934, align 8, !tbaa !31
  %936 = getelementptr i8, ptr %933, i64 16
  %937 = load i64, ptr %936, align 8, !tbaa !31
  %938 = getelementptr inbounds nuw i8, ptr %921, i64 8
  br label %939

939:                                              ; preds = %943, %932
  %940 = phi i64 [ %937, %932 ], [ %953, %943 ]
  %941 = phi i64 [ %935, %932 ], [ %954, %943 ]
  %942 = icmp slt i64 %941, %940
  br i1 %942, label %943, label %.loopexit.i273

943:                                              ; preds = %939
  %944 = sub i64 %940, %941
  %945 = sdiv i64 %944, 2
  %946 = add i64 %945, %941
  %947 = load ptr, ptr %938, align 8, !tbaa !46
  %948 = getelementptr inbounds i64, ptr %947, i64 %946
  %949 = load i64, ptr %948, align 8, !tbaa !31
  %950 = icmp eq i64 %949, 0
  %951 = icmp slt i64 %949, 0
  %952 = add i64 %946, 1
  %953 = select i1 %951, i64 %940, i64 %946
  %954 = select i1 %951, i64 %952, i64 %941
  br i1 %950, label %955, label %939, !llvm.loop !118

955:                                              ; preds = %943
  %956 = icmp sgt i64 %946, -1
  br i1 %956, label %957, label %.loopexit.i273

957:                                              ; preds = %955
  %958 = getelementptr inbounds nuw i8, ptr %921, i64 16
  %959 = load ptr, ptr %958, align 8, !tbaa !47
  %960 = mul i64 %946, %923
  %961 = getelementptr inbounds i8, ptr %959, i64 %960
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %37, ptr align 1 %961, i64 %923, i1 false)
  br label %buchar_sparsematrix_get.exit274

.loopexit.i273:                                   ; preds = %939, %955
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %37, i8 0, i64 %923, i1 false)
  br label %buchar_sparsematrix_get.exit274

buchar_sparsematrix_get.exit274:                  ; preds = %957, %.loopexit.i273
  %.0..0..0..fca.0.load50 = load double, ptr %37, align 8
  %.8..8..8..fca.1.gep52.sroa_idx = getelementptr inbounds nuw i8, ptr %37, i64 8
  %.8..8..8..fca.1.load53 = load double, ptr %.8..8..8..fca.1.gep52.sroa_idx, align 8
  %962 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.0..0..0..fca.0.load50) #31
  %963 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.8..8..8..fca.1.load53) #31
  %putchar.i275 = tail call i32 @putchar(i32 105)
  %putchar.i276 = tail call i32 @putchar(i32 10)
  %964 = load ptr, ptr @__bucle.src.14.integer_matrix, align 8
  %965 = getelementptr inbounds nuw i8, ptr %964, i64 24
  %966 = load i64, ptr %965, align 4
  %967 = getelementptr inbounds nuw i8, ptr %964, i64 32
  %968 = load i64, ptr %967, align 4
  %969 = alloca { double, double }, align 8
  store double 0.000000e+00, ptr %969, align 8
  %.repack165 = getelementptr inbounds nuw i8, ptr %969, i64 8
  store double 1.000000e+00, ptr %.repack165, align 8
  %970 = load ptr, ptr %964, align 8
  %971 = getelementptr inbounds nuw i8, ptr %964, i64 8
  %972 = load ptr, ptr %971, align 8
  %973 = getelementptr inbounds nuw i8, ptr %964, i64 16
  %974 = load ptr, ptr %973, align 8
  call void @buchar_linalg_spscale_c128(ptr nonnull %38, ptr nonnull %39, ptr nonnull %40, ptr nonnull %41, ptr nonnull %42, ptr %970, ptr %972, ptr %974, i64 0, ptr nonnull %969, i64 2, i64 %966)
  %975 = load i32, ptr %38, align 8
  %.not166 = icmp eq i32 %975, 0
  br i1 %.not166, label %linalg.status.ok21, label %linalg.status.err20

linalg.status.err20:                              ; preds = %buchar_sparsematrix_get.exit274
  %976 = getelementptr inbounds nuw i8, ptr %38, i64 8
  %977 = load i64, ptr %976, align 8
  tail call void @buchar_linalg_status_error(ptr nonnull @.str.lit.532, i32 %975, i64 %977)
  unreachable

linalg.status.ok21:                               ; preds = %buchar_sparsematrix_get.exit274
  %978 = load ptr, ptr %39, align 8
  %979 = load ptr, ptr %40, align 8
  %980 = load ptr, ptr %41, align 8
  %981 = load i64, ptr %42, align 8
  %982 = tail call ptr @buchar_sparsematrix_adopt(ptr %978, ptr %979, ptr %980, i64 %966, i64 %968, i64 %981, i64 16)
  store ptr %982, ptr @__bucle.src.6.scaled, align 8
  %983 = load ptr, ptr @__bucle.src.14.complex_matrix, align 8
  %984 = getelementptr inbounds nuw i8, ptr %983, i64 24
  %985 = load i64, ptr %984, align 4
  %986 = getelementptr inbounds nuw i8, ptr %983, i64 32
  %987 = load i64, ptr %986, align 4
  %988 = alloca { double, double }, align 8
  store double 1.000000e+00, ptr %988, align 8
  %.repack170 = getelementptr inbounds nuw i8, ptr %988, i64 8
  store double 1.000000e+00, ptr %.repack170, align 8
  %989 = load ptr, ptr %983, align 8
  %990 = getelementptr inbounds nuw i8, ptr %983, i64 8
  %991 = load ptr, ptr %990, align 8
  %992 = getelementptr inbounds nuw i8, ptr %983, i64 16
  %993 = load ptr, ptr %992, align 8
  call void @buchar_linalg_spdivide_c128(ptr nonnull %43, ptr nonnull %44, ptr nonnull %45, ptr nonnull %46, ptr nonnull %47, ptr %989, ptr %991, ptr %993, i64 2, ptr nonnull %988, i64 2, i64 %985)
  %994 = load i32, ptr %43, align 8
  %.not171 = icmp eq i32 %994, 0
  br i1 %.not171, label %linalg.status.ok23, label %linalg.status.err22

linalg.status.err22:                              ; preds = %linalg.status.ok21
  %995 = getelementptr inbounds nuw i8, ptr %43, i64 8
  %996 = load i64, ptr %995, align 8
  tail call void @buchar_linalg_status_error(ptr nonnull @.str.lit.573, i32 %994, i64 %996)
  unreachable

linalg.status.ok23:                               ; preds = %linalg.status.ok21
  %997 = load ptr, ptr %44, align 8
  %998 = load ptr, ptr %45, align 8
  %999 = load ptr, ptr %46, align 8
  %1000 = load i64, ptr %47, align 8
  %1001 = tail call ptr @buchar_sparsematrix_adopt(ptr %997, ptr %998, ptr %999, i64 %985, i64 %987, i64 %1000, i64 16)
  store ptr %1001, ptr @__bucle.src.7.divided, align 8
  %1002 = load ptr, ptr @__bucle.src.6.scaled, align 8
  %1003 = getelementptr inbounds nuw i8, ptr %1002, i64 48
  %1004 = load i64, ptr %1003, align 8, !tbaa !115
  %1005 = getelementptr inbounds nuw i8, ptr %1002, i64 24
  %1006 = load i64, ptr %1005, align 8, !tbaa !116
  %1007 = icmp slt i64 %1006, 1
  br i1 %1007, label %1012, label %1008

1008:                                             ; preds = %linalg.status.ok23
  %1009 = getelementptr inbounds nuw i8, ptr %1002, i64 32
  %1010 = load i64, ptr %1009, align 8, !tbaa !117
  %1011 = icmp sgt i64 %1010, 0
  br i1 %1011, label %1013, label %1012

1012:                                             ; preds = %1008, %linalg.status.ok23
  tail call void @buchar_sparse_index_error(i64 noundef 0, i64 noundef 0) #31
  unreachable

1013:                                             ; preds = %1008
  %1014 = load ptr, ptr %1002, align 8, !tbaa !34
  %1015 = load i64, ptr %1014, align 8, !tbaa !31
  %1016 = getelementptr i8, ptr %1014, i64 8
  %1017 = load i64, ptr %1016, align 8, !tbaa !31
  %1018 = getelementptr inbounds nuw i8, ptr %1002, i64 8
  br label %1019

1019:                                             ; preds = %1023, %1013
  %1020 = phi i64 [ %1017, %1013 ], [ %1033, %1023 ]
  %1021 = phi i64 [ %1015, %1013 ], [ %1034, %1023 ]
  %1022 = icmp slt i64 %1021, %1020
  br i1 %1022, label %1023, label %.loopexit.i277

1023:                                             ; preds = %1019
  %1024 = sub i64 %1020, %1021
  %1025 = sdiv i64 %1024, 2
  %1026 = add i64 %1025, %1021
  %1027 = load ptr, ptr %1018, align 8, !tbaa !46
  %1028 = getelementptr inbounds i64, ptr %1027, i64 %1026
  %1029 = load i64, ptr %1028, align 8, !tbaa !31
  %1030 = icmp eq i64 %1029, 0
  %1031 = icmp slt i64 %1029, 0
  %1032 = add i64 %1026, 1
  %1033 = select i1 %1031, i64 %1020, i64 %1026
  %1034 = select i1 %1031, i64 %1032, i64 %1021
  br i1 %1030, label %1035, label %1019, !llvm.loop !118

1035:                                             ; preds = %1023
  %1036 = icmp sgt i64 %1026, -1
  br i1 %1036, label %1037, label %.loopexit.i277

1037:                                             ; preds = %1035
  %1038 = getelementptr inbounds nuw i8, ptr %1002, i64 16
  %1039 = load ptr, ptr %1038, align 8, !tbaa !47
  %1040 = mul i64 %1026, %1004
  %1041 = getelementptr inbounds i8, ptr %1039, i64 %1040
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %48, ptr align 1 %1041, i64 %1004, i1 false)
  br label %buchar_sparsematrix_get.exit278

.loopexit.i277:                                   ; preds = %1019, %1035
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %48, i8 0, i64 %1004, i1 false)
  br label %buchar_sparsematrix_get.exit278

buchar_sparsematrix_get.exit278:                  ; preds = %1037, %.loopexit.i277
  %.0..0..0..fca.0.load44 = load double, ptr %48, align 8
  %.8..8..8..fca.1.gep46.sroa_idx = getelementptr inbounds nuw i8, ptr %48, i64 8
  %.8..8..8..fca.1.load47 = load double, ptr %.8..8..8..fca.1.gep46.sroa_idx, align 8
  %1042 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.0..0..0..fca.0.load44) #31
  %1043 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.8..8..8..fca.1.load47) #31
  %putchar.i279 = tail call i32 @putchar(i32 105)
  %putchar.i280 = tail call i32 @putchar(i32 10)
  %1044 = load ptr, ptr @__bucle.src.6.scaled, align 8
  %1045 = getelementptr inbounds nuw i8, ptr %1044, i64 48
  %1046 = load i64, ptr %1045, align 8, !tbaa !115
  %1047 = getelementptr inbounds nuw i8, ptr %1044, i64 24
  %1048 = load i64, ptr %1047, align 8, !tbaa !116
  %1049 = icmp slt i64 %1048, 1
  br i1 %1049, label %1054, label %1050

1050:                                             ; preds = %buchar_sparsematrix_get.exit278
  %1051 = getelementptr inbounds nuw i8, ptr %1044, i64 32
  %1052 = load i64, ptr %1051, align 8, !tbaa !117
  %1053 = icmp sgt i64 %1052, 1
  br i1 %1053, label %1055, label %1054

1054:                                             ; preds = %1050, %buchar_sparsematrix_get.exit278
  tail call void @buchar_sparse_index_error(i64 noundef 0, i64 noundef 1) #31
  unreachable

1055:                                             ; preds = %1050
  %1056 = load ptr, ptr %1044, align 8, !tbaa !34
  %1057 = load i64, ptr %1056, align 8, !tbaa !31
  %1058 = getelementptr i8, ptr %1056, i64 8
  %1059 = load i64, ptr %1058, align 8, !tbaa !31
  %1060 = getelementptr inbounds nuw i8, ptr %1044, i64 8
  br label %1061

1061:                                             ; preds = %1065, %1055
  %1062 = phi i64 [ %1059, %1055 ], [ %1075, %1065 ]
  %1063 = phi i64 [ %1057, %1055 ], [ %1076, %1065 ]
  %1064 = icmp slt i64 %1063, %1062
  br i1 %1064, label %1065, label %.loopexit.i281

1065:                                             ; preds = %1061
  %1066 = sub i64 %1062, %1063
  %1067 = sdiv i64 %1066, 2
  %1068 = add i64 %1067, %1063
  %1069 = load ptr, ptr %1060, align 8, !tbaa !46
  %1070 = getelementptr inbounds i64, ptr %1069, i64 %1068
  %1071 = load i64, ptr %1070, align 8, !tbaa !31
  %1072 = icmp eq i64 %1071, 1
  %1073 = icmp slt i64 %1071, 1
  %1074 = add i64 %1068, 1
  %1075 = select i1 %1073, i64 %1062, i64 %1068
  %1076 = select i1 %1073, i64 %1074, i64 %1063
  br i1 %1072, label %1077, label %1061, !llvm.loop !118

1077:                                             ; preds = %1065
  %1078 = icmp sgt i64 %1068, -1
  br i1 %1078, label %1079, label %.loopexit.i281

1079:                                             ; preds = %1077
  %1080 = getelementptr inbounds nuw i8, ptr %1044, i64 16
  %1081 = load ptr, ptr %1080, align 8, !tbaa !47
  %1082 = mul i64 %1068, %1046
  %1083 = getelementptr inbounds i8, ptr %1081, i64 %1082
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %49, ptr align 1 %1083, i64 %1046, i1 false)
  br label %buchar_sparsematrix_get.exit282

.loopexit.i281:                                   ; preds = %1061, %1077
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %49, i8 0, i64 %1046, i1 false)
  br label %buchar_sparsematrix_get.exit282

buchar_sparsematrix_get.exit282:                  ; preds = %1079, %.loopexit.i281
  %.0..0..0..fca.0.load38 = load double, ptr %49, align 8
  %.8..8..8..fca.1.gep40.sroa_idx = getelementptr inbounds nuw i8, ptr %49, i64 8
  %.8..8..8..fca.1.load41 = load double, ptr %.8..8..8..fca.1.gep40.sroa_idx, align 8
  %1084 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.0..0..0..fca.0.load38) #31
  %1085 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.8..8..8..fca.1.load41) #31
  %putchar.i283 = tail call i32 @putchar(i32 105)
  %putchar.i284 = tail call i32 @putchar(i32 10)
  %1086 = load ptr, ptr @__bucle.src.7.divided, align 8
  %1087 = getelementptr inbounds nuw i8, ptr %1086, i64 48
  %1088 = load i64, ptr %1087, align 8, !tbaa !115
  %1089 = getelementptr inbounds nuw i8, ptr %1086, i64 24
  %1090 = load i64, ptr %1089, align 8, !tbaa !116
  %1091 = icmp slt i64 %1090, 1
  br i1 %1091, label %1096, label %1092

1092:                                             ; preds = %buchar_sparsematrix_get.exit282
  %1093 = getelementptr inbounds nuw i8, ptr %1086, i64 32
  %1094 = load i64, ptr %1093, align 8, !tbaa !117
  %1095 = icmp sgt i64 %1094, 0
  br i1 %1095, label %1097, label %1096

1096:                                             ; preds = %1092, %buchar_sparsematrix_get.exit282
  tail call void @buchar_sparse_index_error(i64 noundef 0, i64 noundef 0) #31
  unreachable

1097:                                             ; preds = %1092
  %1098 = load ptr, ptr %1086, align 8, !tbaa !34
  %1099 = load i64, ptr %1098, align 8, !tbaa !31
  %1100 = getelementptr i8, ptr %1098, i64 8
  %1101 = load i64, ptr %1100, align 8, !tbaa !31
  %1102 = getelementptr inbounds nuw i8, ptr %1086, i64 8
  br label %1103

1103:                                             ; preds = %1107, %1097
  %1104 = phi i64 [ %1101, %1097 ], [ %1117, %1107 ]
  %1105 = phi i64 [ %1099, %1097 ], [ %1118, %1107 ]
  %1106 = icmp slt i64 %1105, %1104
  br i1 %1106, label %1107, label %.loopexit.i285

1107:                                             ; preds = %1103
  %1108 = sub i64 %1104, %1105
  %1109 = sdiv i64 %1108, 2
  %1110 = add i64 %1109, %1105
  %1111 = load ptr, ptr %1102, align 8, !tbaa !46
  %1112 = getelementptr inbounds i64, ptr %1111, i64 %1110
  %1113 = load i64, ptr %1112, align 8, !tbaa !31
  %1114 = icmp eq i64 %1113, 0
  %1115 = icmp slt i64 %1113, 0
  %1116 = add i64 %1110, 1
  %1117 = select i1 %1115, i64 %1104, i64 %1110
  %1118 = select i1 %1115, i64 %1116, i64 %1105
  br i1 %1114, label %1119, label %1103, !llvm.loop !118

1119:                                             ; preds = %1107
  %1120 = icmp sgt i64 %1110, -1
  br i1 %1120, label %1121, label %.loopexit.i285

1121:                                             ; preds = %1119
  %1122 = getelementptr inbounds nuw i8, ptr %1086, i64 16
  %1123 = load ptr, ptr %1122, align 8, !tbaa !47
  %1124 = mul i64 %1110, %1088
  %1125 = getelementptr inbounds i8, ptr %1123, i64 %1124
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %50, ptr align 1 %1125, i64 %1088, i1 false)
  br label %buchar_sparsematrix_get.exit286

.loopexit.i285:                                   ; preds = %1103, %1119
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %50, i8 0, i64 %1088, i1 false)
  br label %buchar_sparsematrix_get.exit286

buchar_sparsematrix_get.exit286:                  ; preds = %1121, %.loopexit.i285
  %.0..0..0..fca.0.load32 = load double, ptr %50, align 8
  %.8..8..8..fca.1.gep34.sroa_idx = getelementptr inbounds nuw i8, ptr %50, i64 8
  %.8..8..8..fca.1.load35 = load double, ptr %.8..8..8..fca.1.gep34.sroa_idx, align 8
  %1126 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.0..0..0..fca.0.load32) #31
  %1127 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.8..8..8..fca.1.load35) #31
  %putchar.i287 = tail call i32 @putchar(i32 105)
  %putchar.i288 = tail call i32 @putchar(i32 10)
  %1128 = load ptr, ptr @__bucle.src.7.divided, align 8
  %1129 = getelementptr inbounds nuw i8, ptr %1128, i64 48
  %1130 = load i64, ptr %1129, align 8, !tbaa !115
  %1131 = getelementptr inbounds nuw i8, ptr %1128, i64 24
  %1132 = load i64, ptr %1131, align 8, !tbaa !116
  %1133 = icmp slt i64 %1132, 2
  br i1 %1133, label %1138, label %1134

1134:                                             ; preds = %buchar_sparsematrix_get.exit286
  %1135 = getelementptr inbounds nuw i8, ptr %1128, i64 32
  %1136 = load i64, ptr %1135, align 8, !tbaa !117
  %1137 = icmp sgt i64 %1136, 1
  br i1 %1137, label %1139, label %1138

1138:                                             ; preds = %1134, %buchar_sparsematrix_get.exit286
  tail call void @buchar_sparse_index_error(i64 noundef 1, i64 noundef 1) #31
  unreachable

1139:                                             ; preds = %1134
  %1140 = load ptr, ptr %1128, align 8, !tbaa !34
  %1141 = getelementptr inbounds nuw i8, ptr %1140, i64 8
  %1142 = load i64, ptr %1141, align 8, !tbaa !31
  %1143 = getelementptr i8, ptr %1140, i64 16
  %1144 = load i64, ptr %1143, align 8, !tbaa !31
  %1145 = getelementptr inbounds nuw i8, ptr %1128, i64 8
  br label %1146

1146:                                             ; preds = %1150, %1139
  %1147 = phi i64 [ %1144, %1139 ], [ %1160, %1150 ]
  %1148 = phi i64 [ %1142, %1139 ], [ %1161, %1150 ]
  %1149 = icmp slt i64 %1148, %1147
  br i1 %1149, label %1150, label %.loopexit.i289

1150:                                             ; preds = %1146
  %1151 = sub i64 %1147, %1148
  %1152 = sdiv i64 %1151, 2
  %1153 = add i64 %1152, %1148
  %1154 = load ptr, ptr %1145, align 8, !tbaa !46
  %1155 = getelementptr inbounds i64, ptr %1154, i64 %1153
  %1156 = load i64, ptr %1155, align 8, !tbaa !31
  %1157 = icmp eq i64 %1156, 1
  %1158 = icmp slt i64 %1156, 1
  %1159 = add i64 %1153, 1
  %1160 = select i1 %1158, i64 %1147, i64 %1153
  %1161 = select i1 %1158, i64 %1159, i64 %1148
  br i1 %1157, label %1162, label %1146, !llvm.loop !118

1162:                                             ; preds = %1150
  %1163 = icmp sgt i64 %1153, -1
  br i1 %1163, label %1164, label %.loopexit.i289

1164:                                             ; preds = %1162
  %1165 = getelementptr inbounds nuw i8, ptr %1128, i64 16
  %1166 = load ptr, ptr %1165, align 8, !tbaa !47
  %1167 = mul i64 %1153, %1130
  %1168 = getelementptr inbounds i8, ptr %1166, i64 %1167
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %51, ptr align 1 %1168, i64 %1130, i1 false)
  br label %buchar_sparsematrix_get.exit290

.loopexit.i289:                                   ; preds = %1146, %1162
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %51, i8 0, i64 %1130, i1 false)
  br label %buchar_sparsematrix_get.exit290

buchar_sparsematrix_get.exit290:                  ; preds = %1164, %.loopexit.i289
  %.0..0..0..fca.0.load26 = load double, ptr %51, align 8
  %.8..8..8..fca.1.gep28.sroa_idx = getelementptr inbounds nuw i8, ptr %51, i64 8
  %.8..8..8..fca.1.load29 = load double, ptr %.8..8..8..fca.1.gep28.sroa_idx, align 8
  %1169 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.0..0..0..fca.0.load26) #31
  %1170 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.8..8..8..fca.1.load29) #31
  %putchar.i291 = tail call i32 @putchar(i32 105)
  %putchar.i292 = tail call i32 @putchar(i32 10)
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
  call void @buchar_linalg_sptranspose_c128(ptr nonnull %52, ptr nonnull %53, ptr nonnull %54, ptr nonnull %55, ptr nonnull %56, ptr %1176, ptr %1178, ptr %1180, i64 %1173, i64 %1175, i64 0)
  %1181 = load i32, ptr %52, align 8
  %.not180 = icmp eq i32 %1181, 0
  br i1 %.not180, label %linalg.status.ok25, label %linalg.status.err24

linalg.status.err24:                              ; preds = %buchar_sparsematrix_get.exit290
  %1182 = getelementptr inbounds nuw i8, ptr %52, i64 8
  %1183 = load i64, ptr %1182, align 8
  tail call void @buchar_linalg_status_error(ptr nonnull @.str.lit.650, i32 %1181, i64 %1183)
  unreachable

linalg.status.ok25:                               ; preds = %buchar_sparsematrix_get.exit290
  %1184 = load ptr, ptr %53, align 8
  %1185 = load ptr, ptr %54, align 8
  %1186 = load ptr, ptr %55, align 8
  %1187 = load i64, ptr %56, align 8
  %1188 = tail call ptr @buchar_sparsematrix_adopt(ptr %1184, ptr %1185, ptr %1186, i64 %1175, i64 %1173, i64 %1187, i64 16)
  store ptr %1188, ptr @__bucle.src.10.transposed, align 8
  %1189 = load ptr, ptr @__bucle.src.14.complex_matrix, align 8
  %1190 = getelementptr inbounds nuw i8, ptr %1189, i64 24
  %1191 = load i64, ptr %1190, align 4
  %1192 = getelementptr inbounds nuw i8, ptr %1189, i64 32
  %1193 = load i64, ptr %1192, align 4
  %1194 = load ptr, ptr %1189, align 8
  %1195 = getelementptr inbounds nuw i8, ptr %1189, i64 8
  %1196 = load ptr, ptr %1195, align 8
  %1197 = getelementptr inbounds nuw i8, ptr %1189, i64 16
  %1198 = load ptr, ptr %1197, align 8
  call void @buchar_linalg_sptranspose_c128(ptr nonnull %57, ptr nonnull %58, ptr nonnull %59, ptr nonnull %60, ptr nonnull %61, ptr %1194, ptr %1196, ptr %1198, i64 %1191, i64 %1193, i64 1)
  %1199 = load i32, ptr %57, align 8
  %.not181 = icmp eq i32 %1199, 0
  br i1 %.not181, label %linalg.status.ok27, label %linalg.status.err26

linalg.status.err26:                              ; preds = %linalg.status.ok25
  %1200 = getelementptr inbounds nuw i8, ptr %57, i64 8
  %1201 = load i64, ptr %1200, align 8
  tail call void @buchar_linalg_status_error(ptr nonnull @.str.lit.683, i32 %1199, i64 %1201)
  unreachable

linalg.status.ok27:                               ; preds = %linalg.status.ok25
  %1202 = load ptr, ptr %58, align 8
  %1203 = load ptr, ptr %59, align 8
  %1204 = load ptr, ptr %60, align 8
  %1205 = load i64, ptr %61, align 8
  %1206 = tail call ptr @buchar_sparsematrix_adopt(ptr %1202, ptr %1203, ptr %1204, i64 %1193, i64 %1191, i64 %1205, i64 16)
  store ptr %1206, ptr @__bucle.src.9.adjointed, align 8
  %1207 = load ptr, ptr @__bucle.src.10.transposed, align 8
  %1208 = getelementptr inbounds nuw i8, ptr %1207, i64 48
  %1209 = load i64, ptr %1208, align 8, !tbaa !115
  %1210 = getelementptr inbounds nuw i8, ptr %1207, i64 24
  %1211 = load i64, ptr %1210, align 8, !tbaa !116
  %1212 = icmp slt i64 %1211, 2
  br i1 %1212, label %1217, label %1213

1213:                                             ; preds = %linalg.status.ok27
  %1214 = getelementptr inbounds nuw i8, ptr %1207, i64 32
  %1215 = load i64, ptr %1214, align 8, !tbaa !117
  %1216 = icmp sgt i64 %1215, 0
  br i1 %1216, label %1218, label %1217

1217:                                             ; preds = %1213, %linalg.status.ok27
  tail call void @buchar_sparse_index_error(i64 noundef 1, i64 noundef 0) #31
  unreachable

1218:                                             ; preds = %1213
  %1219 = load ptr, ptr %1207, align 8, !tbaa !34
  %1220 = getelementptr inbounds nuw i8, ptr %1219, i64 8
  %1221 = load i64, ptr %1220, align 8, !tbaa !31
  %1222 = getelementptr i8, ptr %1219, i64 16
  %1223 = load i64, ptr %1222, align 8, !tbaa !31
  %1224 = getelementptr inbounds nuw i8, ptr %1207, i64 8
  br label %1225

1225:                                             ; preds = %1229, %1218
  %1226 = phi i64 [ %1223, %1218 ], [ %1239, %1229 ]
  %1227 = phi i64 [ %1221, %1218 ], [ %1240, %1229 ]
  %1228 = icmp slt i64 %1227, %1226
  br i1 %1228, label %1229, label %.loopexit.i293

1229:                                             ; preds = %1225
  %1230 = sub i64 %1226, %1227
  %1231 = sdiv i64 %1230, 2
  %1232 = add i64 %1231, %1227
  %1233 = load ptr, ptr %1224, align 8, !tbaa !46
  %1234 = getelementptr inbounds i64, ptr %1233, i64 %1232
  %1235 = load i64, ptr %1234, align 8, !tbaa !31
  %1236 = icmp eq i64 %1235, 0
  %1237 = icmp slt i64 %1235, 0
  %1238 = add i64 %1232, 1
  %1239 = select i1 %1237, i64 %1226, i64 %1232
  %1240 = select i1 %1237, i64 %1238, i64 %1227
  br i1 %1236, label %1241, label %1225, !llvm.loop !118

1241:                                             ; preds = %1229
  %1242 = icmp sgt i64 %1232, -1
  br i1 %1242, label %1243, label %.loopexit.i293

1243:                                             ; preds = %1241
  %1244 = getelementptr inbounds nuw i8, ptr %1207, i64 16
  %1245 = load ptr, ptr %1244, align 8, !tbaa !47
  %1246 = mul i64 %1232, %1209
  %1247 = getelementptr inbounds i8, ptr %1245, i64 %1246
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %62, ptr align 1 %1247, i64 %1209, i1 false)
  br label %buchar_sparsematrix_get.exit294

.loopexit.i293:                                   ; preds = %1225, %1241
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %62, i8 0, i64 %1209, i1 false)
  br label %buchar_sparsematrix_get.exit294

buchar_sparsematrix_get.exit294:                  ; preds = %1243, %.loopexit.i293
  %.0..0..0..fca.0.load20 = load double, ptr %62, align 8
  %.8..8..8..fca.1.gep22.sroa_idx = getelementptr inbounds nuw i8, ptr %62, i64 8
  %.8..8..8..fca.1.load23 = load double, ptr %.8..8..8..fca.1.gep22.sroa_idx, align 8
  %1248 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.0..0..0..fca.0.load20) #31
  %1249 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.8..8..8..fca.1.load23) #31
  %putchar.i295 = tail call i32 @putchar(i32 105)
  %putchar.i296 = tail call i32 @putchar(i32 10)
  %1250 = load ptr, ptr @__bucle.src.9.adjointed, align 8
  %1251 = getelementptr inbounds nuw i8, ptr %1250, i64 48
  %1252 = load i64, ptr %1251, align 8, !tbaa !115
  %1253 = getelementptr inbounds nuw i8, ptr %1250, i64 24
  %1254 = load i64, ptr %1253, align 8, !tbaa !116
  %1255 = icmp slt i64 %1254, 2
  br i1 %1255, label %1260, label %1256

1256:                                             ; preds = %buchar_sparsematrix_get.exit294
  %1257 = getelementptr inbounds nuw i8, ptr %1250, i64 32
  %1258 = load i64, ptr %1257, align 8, !tbaa !117
  %1259 = icmp sgt i64 %1258, 0
  br i1 %1259, label %1261, label %1260

1260:                                             ; preds = %1256, %buchar_sparsematrix_get.exit294
  tail call void @buchar_sparse_index_error(i64 noundef 1, i64 noundef 0) #31
  unreachable

1261:                                             ; preds = %1256
  %1262 = load ptr, ptr %1250, align 8, !tbaa !34
  %1263 = getelementptr inbounds nuw i8, ptr %1262, i64 8
  %1264 = load i64, ptr %1263, align 8, !tbaa !31
  %1265 = getelementptr i8, ptr %1262, i64 16
  %1266 = load i64, ptr %1265, align 8, !tbaa !31
  %1267 = getelementptr inbounds nuw i8, ptr %1250, i64 8
  br label %1268

1268:                                             ; preds = %1272, %1261
  %1269 = phi i64 [ %1266, %1261 ], [ %1282, %1272 ]
  %1270 = phi i64 [ %1264, %1261 ], [ %1283, %1272 ]
  %1271 = icmp slt i64 %1270, %1269
  br i1 %1271, label %1272, label %.loopexit.i297

1272:                                             ; preds = %1268
  %1273 = sub i64 %1269, %1270
  %1274 = sdiv i64 %1273, 2
  %1275 = add i64 %1274, %1270
  %1276 = load ptr, ptr %1267, align 8, !tbaa !46
  %1277 = getelementptr inbounds i64, ptr %1276, i64 %1275
  %1278 = load i64, ptr %1277, align 8, !tbaa !31
  %1279 = icmp eq i64 %1278, 0
  %1280 = icmp slt i64 %1278, 0
  %1281 = add i64 %1275, 1
  %1282 = select i1 %1280, i64 %1269, i64 %1275
  %1283 = select i1 %1280, i64 %1281, i64 %1270
  br i1 %1279, label %1284, label %1268, !llvm.loop !118

1284:                                             ; preds = %1272
  %1285 = icmp sgt i64 %1275, -1
  br i1 %1285, label %1286, label %.loopexit.i297

1286:                                             ; preds = %1284
  %1287 = getelementptr inbounds nuw i8, ptr %1250, i64 16
  %1288 = load ptr, ptr %1287, align 8, !tbaa !47
  %1289 = mul i64 %1275, %1252
  %1290 = getelementptr inbounds i8, ptr %1288, i64 %1289
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %63, ptr align 1 %1290, i64 %1252, i1 false)
  br label %buchar_sparsematrix_get.exit298

.loopexit.i297:                                   ; preds = %1268, %1284
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %63, i8 0, i64 %1252, i1 false)
  br label %buchar_sparsematrix_get.exit298

buchar_sparsematrix_get.exit298:                  ; preds = %1286, %.loopexit.i297
  %.0..0..0..fca.0.load = load double, ptr %63, align 8
  %.8..8..8..fca.1.gep.sroa_idx = getelementptr inbounds nuw i8, ptr %63, i64 8
  %.8..8..8..fca.1.load = load double, ptr %.8..8..8..fca.1.gep.sroa_idx, align 8
  %1291 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.0..0..0..fca.0.load) #31
  %1292 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.8..8..8..fca.1.load) #31
  %putchar.i299 = tail call i32 @putchar(i32 105)
  %putchar.i300 = tail call i32 @putchar(i32 10)
  store i64 2, ptr %64, align 8
  %1293 = call ptr @buchar_dynarray_new_shaped(i64 1, i64 16, ptr nonnull %64)
  %1294 = load ptr, ptr %1293, align 8, !tbaa !92
  %1295 = getelementptr inbounds nuw i8, ptr %1293, i64 24
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %1294, i8 0, i64 16, i1 false)
  %1296 = load ptr, ptr %1293, align 8, !tbaa !92
  %1297 = load i64, ptr %1295, align 8, !tbaa !31
  %1298 = getelementptr inbounds i8, ptr %1296, i64 %1297
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %1298, i8 0, i64 16, i1 false)
  store ptr %1293, ptr @__bucle.src.12.product_into, align 8
  %1299 = load ptr, ptr @__bucle.src.14.integer_matrix, align 8
  %1300 = load ptr, ptr @__bucle.src.14.complex_vector, align 8
  %1301 = getelementptr inbounds nuw i8, ptr %1300, i64 40
  %1302 = load i64, ptr %1301, align 8, !tbaa !31
  %1303 = getelementptr inbounds nuw i8, ptr %1299, i64 32
  %1304 = load i64, ptr %1303, align 4
  %.not194 = icmp eq i64 %1302, %1304
  br i1 %.not194, label %linalg.extent.ok29, label %linalg.extent.err28

linalg.extent.err28:                              ; preds = %buchar_sparsematrix_get.exit298
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.755, ptr nonnull @.str.lit.831, i64 %1304, i64 %1302)
  unreachable

linalg.extent.ok29:                               ; preds = %buchar_sparsematrix_get.exit298
  %1305 = getelementptr inbounds nuw i8, ptr %1299, i64 24
  %1306 = load i64, ptr %1305, align 4
  %1307 = getelementptr inbounds nuw i8, ptr %1293, i64 40
  %1308 = load i64, ptr %1307, align 8, !tbaa !31
  %.not195 = icmp eq i64 %1308, %1306
  br i1 %.not195, label %linalg.extent.ok31, label %linalg.extent.err30

linalg.extent.err30:                              ; preds = %linalg.extent.ok29
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.755, ptr nonnull @.str.lit.838, i64 %1306, i64 %1308)
  unreachable

linalg.extent.ok31:                               ; preds = %linalg.extent.ok29
  %1309 = load ptr, ptr %1293, align 8, !tbaa !92
  %1310 = load ptr, ptr %1299, align 8
  %1311 = getelementptr inbounds nuw i8, ptr %1299, i64 8
  %1312 = load ptr, ptr %1311, align 8
  %1313 = getelementptr inbounds nuw i8, ptr %1299, i64 16
  %1314 = load ptr, ptr %1313, align 8
  %1315 = load ptr, ptr %1300, align 8, !tbaa !92
  tail call void @llvm.experimental.noalias.scope.decl(metadata !119)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !122)
  %1316 = icmp sgt i64 %1306, 0
  br i1 %1316, label %1317, label %buchar_linalg_spmv_c128.exit303.thread

1317:                                             ; preds = %linalg.extent.ok31
  %1318 = load i64, ptr %1310, align 8, !tbaa !31, !alias.scope !119, !noalias !122
  br label %1319

1319:                                             ; preds = %.loopexit.i301, %1317
  %1320 = phi i64 [ %1324, %.loopexit.i301 ], [ %1318, %1317 ]
  %1321 = phi i64 [ %1322, %.loopexit.i301 ], [ 0, %1317 ]
  %1322 = add nuw nsw i64 %1321, 1
  %1323 = getelementptr inbounds nuw i64, ptr %1310, i64 %1322
  %1324 = load i64, ptr %1323, align 8, !tbaa !31, !alias.scope !119, !noalias !122
  %1325 = icmp slt i64 %1320, %1324
  br i1 %1325, label %.preheader.i302, label %.loopexit.i301

.loopexit.i301:                                   ; preds = %.preheader.i302, %1319
  %1326 = phi <2 x double> [ zeroinitializer, %1319 ], [ %1351, %.preheader.i302 ]
  %1327 = getelementptr inbounds nuw { double, double }, ptr %1309, i64 %1321
  store <2 x double> %1326, ptr %1327, align 8, !tbaa !98, !noalias !124
  %1328 = icmp eq i64 %1322, %1306
  br i1 %1328, label %buchar_dynarray_addr1.exit304, label %1319, !llvm.loop !101

.preheader.i302:                                  ; preds = %1319, %.preheader.i302
  %1329 = phi i64 [ %1352, %.preheader.i302 ], [ %1320, %1319 ]
  %1330 = phi <2 x double> [ %1351, %.preheader.i302 ], [ zeroinitializer, %1319 ]
  %1331 = getelementptr inbounds i64, ptr %1314, i64 %1329
  %1332 = load i64, ptr %1331, align 8, !tbaa !31, !noalias !125
  %1333 = sitofp i64 %1332 to double
  %1334 = insertelement <2 x double> <double poison, double 0.000000e+00>, double %1333, i64 0
  %1335 = getelementptr inbounds i64, ptr %1312, i64 %1329
  %1336 = load i64, ptr %1335, align 8, !tbaa !31, !alias.scope !122, !noalias !119
  %1337 = getelementptr inbounds { double, double }, ptr %1315, i64 %1336
  %1338 = load double, ptr %1337, align 8, !tbaa !98, !noalias !124
  %1339 = getelementptr inbounds nuw i8, ptr %1337, i64 8
  %1340 = load double, ptr %1339, align 8, !tbaa !98, !noalias !124
  %1341 = insertelement <2 x double> poison, double %1338, i64 0
  %1342 = shufflevector <2 x double> %1341, <2 x double> poison, <2 x i32> zeroinitializer
  %1343 = fmul <2 x double> %1334, %1342
  %1344 = insertelement <2 x double> poison, double %1340, i64 0
  %1345 = shufflevector <2 x double> %1334, <2 x double> poison, <2 x i32> <i32 1, i32 0>
  %1346 = shufflevector <2 x double> %1344, <2 x double> poison, <2 x i32> zeroinitializer
  %1347 = fmul <2 x double> %1345, %1346
  %1348 = fsub <2 x double> %1343, %1347
  %1349 = fadd <2 x double> %1343, %1347
  %1350 = shufflevector <2 x double> %1348, <2 x double> %1349, <2 x i32> <i32 0, i32 3>
  %1351 = fadd <2 x double> %1330, %1350
  %1352 = add nsw i64 %1329, 1
  %1353 = icmp eq i64 %1352, %1324
  br i1 %1353, label %.loopexit.i301, label %.preheader.i302, !llvm.loop !105

buchar_linalg_spmv_c128.exit303.thread:           ; preds = %linalg.extent.ok31
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 0, i64 noundef %1306)
  unreachable

buchar_dynarray_addr1.exit304:                    ; preds = %.loopexit.i301
  %.unpack196 = load double, ptr %1309, align 8
  %.elt197 = getelementptr inbounds nuw i8, ptr %1309, i64 8
  %.unpack198 = load double, ptr %.elt197, align 8
  %1354 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack196) #31
  %1355 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack198) #31
  %putchar.i305 = tail call i32 @putchar(i32 105)
  %putchar.i306 = tail call i32 @putchar(i32 10)
  %1356 = load ptr, ptr @__bucle.src.12.product_into, align 8
  %1357 = getelementptr inbounds nuw i8, ptr %1356, i64 40
  %1358 = load i64, ptr %1357, align 8, !tbaa !31
  %1359 = icmp sgt i64 %1358, 1
  br i1 %1359, label %buchar_dynarray_addr1.exit307, label %1360

1360:                                             ; preds = %buchar_dynarray_addr1.exit304
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 1, i64 noundef %1358)
  unreachable

buchar_dynarray_addr1.exit307:                    ; preds = %buchar_dynarray_addr1.exit304
  %1361 = load ptr, ptr %1356, align 8, !tbaa !92
  %1362 = getelementptr inbounds nuw i8, ptr %1356, i64 24
  %1363 = load i64, ptr %1362, align 8, !tbaa !31
  %1364 = getelementptr inbounds i8, ptr %1361, i64 %1363
  %.unpack201 = load double, ptr %1364, align 8
  %.elt202 = getelementptr inbounds nuw i8, ptr %1364, i64 8
  %.unpack203 = load double, ptr %.elt202, align 8
  %1365 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack201) #31
  %1366 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack203) #31
  %putchar.i308 = tail call i32 @putchar(i32 105)
  %putchar.i309 = tail call i32 @putchar(i32 10)
  store i64 2, ptr %65, align 8
  %1367 = call ptr @buchar_dynarray_new_shaped(i64 1, i64 16, ptr nonnull %65)
  %1368 = load ptr, ptr %1367, align 8, !tbaa !92
  %1369 = getelementptr inbounds nuw i8, ptr %1367, i64 24
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %1368, i8 0, i64 16, i1 false)
  %1370 = load ptr, ptr %1367, align 8, !tbaa !92
  %1371 = load i64, ptr %1369, align 8, !tbaa !31
  %1372 = getelementptr inbounds i8, ptr %1370, i64 %1371
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %1372, i8 0, i64 16, i1 false)
  store ptr %1367, ptr @__bucle.src.14.transpose_into, align 8
  %1373 = load ptr, ptr @__bucle.src.14.complex_matrix, align 8
  %1374 = load ptr, ptr @__bucle.src.14.integer_vector, align 8
  %1375 = getelementptr inbounds nuw i8, ptr %1374, i64 40
  %1376 = load i64, ptr %1375, align 8, !tbaa !31
  %1377 = getelementptr inbounds nuw i8, ptr %1373, i64 24
  %1378 = load i64, ptr %1377, align 4
  %.not214 = icmp eq i64 %1376, %1378
  br i1 %.not214, label %linalg.extent.ok33, label %linalg.extent.err32

linalg.extent.err32:                              ; preds = %buchar_dynarray_addr1.exit307
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.844, ptr nonnull @.str.lit.831, i64 %1378, i64 %1376)
  unreachable

linalg.extent.ok33:                               ; preds = %buchar_dynarray_addr1.exit307
  %1379 = getelementptr inbounds nuw i8, ptr %1373, i64 32
  %1380 = load i64, ptr %1379, align 4
  %1381 = getelementptr inbounds nuw i8, ptr %1367, i64 40
  %1382 = load i64, ptr %1381, align 8, !tbaa !31
  %.not215 = icmp eq i64 %1382, %1380
  br i1 %.not215, label %linalg.extent.ok35, label %linalg.extent.err34

linalg.extent.err34:                              ; preds = %linalg.extent.ok33
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.844, ptr nonnull @.str.lit.838, i64 %1380, i64 %1382)
  unreachable

linalg.extent.ok35:                               ; preds = %linalg.extent.ok33
  %1383 = load ptr, ptr %1374, align 8, !tbaa !92
  %1384 = load ptr, ptr %1367, align 8, !tbaa !92
  %1385 = icmp slt i64 %1376, 1
  %1386 = icmp slt i64 %1380, 1
  %1387 = or i1 %1385, %1386
  br i1 %1387, label %buchar_linalg_require_no_overlap.exit, label %1388

1388:                                             ; preds = %linalg.extent.ok35
  %1389 = ptrtoint ptr %1383 to i64
  %1390 = ptrtoint ptr %1384 to i64
  %1391 = sub i64 %1389, %1390
  %1392 = and i64 %1391, 15
  %1393 = icmp eq i64 %1392, 0
  %min.iters.check = icmp ult i64 %1376, 4
  br i1 %min.iters.check, label %scalar.ph.preheader, label %vector.ph

vector.ph:                                        ; preds = %1388
  %n.vec = and i64 %1376, 9223372036854775804
  %broadcast.splatinsert = insertelement <4 x i64> poison, i64 %1391, i64 0
  %broadcast.splat = shufflevector <4 x i64> %broadcast.splatinsert, <4 x i64> poison, <4 x i32> zeroinitializer
  %broadcast.splatinsert827 = insertelement <4 x i1> poison, i1 %1393, i64 0
  %broadcast.splat828 = shufflevector <4 x i1> %broadcast.splatinsert827, <4 x i1> poison, <4 x i32> zeroinitializer
  %broadcast.splatinsert829 = insertelement <4 x i64> poison, i64 %1380, i64 0
  %broadcast.splat830 = shufflevector <4 x i64> %broadcast.splatinsert829, <4 x i64> poison, <4 x i32> zeroinitializer
  br label %vector.body

vector.body:                                      ; preds = %vector.body, %vector.ph
  %index = phi i64 [ 0, %vector.ph ], [ %index.next, %vector.body ]
  %vec.ind = phi <4 x i64> [ <i64 0, i64 1, i64 2, i64 3>, %vector.ph ], [ %vec.ind.next, %vector.body ]
  %1394 = shl <4 x i64> %vec.ind, splat (i64 4)
  %1395 = add <4 x i64> %broadcast.splat, %1394
  %1396 = sdiv <4 x i64> %1395, splat (i64 16)
  %1397 = icmp ult <4 x i64> %1396, %broadcast.splat830
  %1398 = and <4 x i1> %broadcast.splat828, %1397
  %index.next = add nuw i64 %index, 4
  %1399 = freeze <4 x i1> %1398
  %1400 = bitcast <4 x i1> %1399 to i4
  %1401 = icmp ne i4 %1400, 0
  %1402 = icmp eq i64 %index.next, %n.vec
  %vec.ind.next = add nuw nsw <4 x i64> %vec.ind, splat (i64 4)
  %1403 = or i1 %1401, %1402
  br i1 %1403, label %middle.split, label %vector.body, !llvm.loop !128

middle.split:                                     ; preds = %vector.body
  br i1 %1401, label %vector.early.exit, label %middle.block

middle.block:                                     ; preds = %middle.split
  %cmp.n = icmp eq i64 %1376, %n.vec
  br i1 %cmp.n, label %buchar_linalg_require_no_overlap.exit, label %scalar.ph.preheader

scalar.ph.preheader:                              ; preds = %1388, %middle.block
  %.ph = phi i64 [ 0, %1388 ], [ %n.vec, %middle.block ]
  br label %scalar.ph

scalar.ph:                                        ; preds = %scalar.ph.preheader, %1412
  %1404 = phi i64 [ %1413, %1412 ], [ %.ph, %scalar.ph.preheader ]
  %1405 = shl i64 %1404, 4
  %1406 = add i64 %1391, %1405
  %1407 = sdiv i64 %1406, 16
  %1408 = icmp ult i64 %1407, %1380
  %1409 = and i1 %1393, %1408
  br i1 %1409, label %vector.early.exit, label %1412

vector.early.exit:                                ; preds = %scalar.ph, %middle.split
  %1410 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.138, ptr noundef nonnull @.str.2.116) #31
  %1411 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.138, ptr noundef nonnull @.str.lit.844) #31
  %puts.i = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #33
  unreachable

1412:                                             ; preds = %scalar.ph
  %1413 = add nuw nsw i64 %1404, 1
  %1414 = icmp eq i64 %1413, %1376
  br i1 %1414, label %buchar_linalg_require_no_overlap.exit, label %scalar.ph, !llvm.loop !131

buchar_linalg_require_no_overlap.exit:            ; preds = %1412, %middle.block, %linalg.extent.ok35
  %1415 = load ptr, ptr %1373, align 8
  %1416 = getelementptr inbounds nuw i8, ptr %1373, i64 8
  %1417 = load ptr, ptr %1416, align 8
  %1418 = getelementptr inbounds nuw i8, ptr %1373, i64 16
  %1419 = load ptr, ptr %1418, align 8
  tail call void @llvm.experimental.noalias.scope.decl(metadata !132)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !135)
  %1420 = icmp sgt i64 %1380, 0
  br i1 %1420, label %1421, label %.loopexit6.i

1421:                                             ; preds = %buchar_linalg_require_no_overlap.exit
  %1422 = and i64 %1380, 7
  %1423 = icmp samesign ult i64 %1380, 8
  br i1 %1423, label %.loopexit6.i.loopexit, label %1424

1424:                                             ; preds = %1421
  %1425 = and i64 %1380, 9223372036854775800
  br label %1433

1426:                                             ; preds = %1433
  %1427 = icmp eq i64 %1422, 0
  br i1 %1427, label %.loopexit6.i, label %.loopexit6.i.loopexit

.loopexit6.i.loopexit:                            ; preds = %1426, %1421
  %1428 = phi i64 [ 0, %1421 ], [ %1425, %1426 ]
  %1429 = icmp ne i64 %1422, 0
  tail call void @llvm.assume(i1 %1429)
  %1430 = shl i64 %1428, 4
  %scevgep = getelementptr nuw i8, ptr %1384, i64 %1430
  %1431 = shl nuw nsw i64 %1422, 4
  tail call void @llvm.memset.p0.i64(ptr align 8 %scevgep, i8 0, i64 %1431, i1 false), !noalias !137
  br label %.loopexit6.i

.loopexit6.i:                                     ; preds = %.loopexit6.i.loopexit, %1426, %buchar_linalg_require_no_overlap.exit
  %1432 = icmp sgt i64 %1376, 0
  br i1 %1432, label %.preheader.i311.preheader, label %buchar_linalg_spmvt_c128.exit

.preheader.i311.preheader:                        ; preds = %.loopexit6.i
  %.pre = load i64, ptr %1415, align 8, !tbaa !31, !alias.scope !132, !noalias !135
  br label %.preheader.i311

1433:                                             ; preds = %1433, %1424
  %1434 = phi i64 [ 0, %1424 ], [ %1436, %1433 ]
  %1435 = getelementptr inbounds nuw { double, double }, ptr %1384, i64 %1434
  %1436 = add nuw nsw i64 %1434, 8
  %1437 = icmp eq i64 %1436, %1425
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(128) %1435, i8 0, i64 128, i1 false)
  br i1 %1437, label %1426, label %1433, !llvm.loop !138

.loopexit.i312:                                   ; preds = %1451, %.preheader.i311
  %1438 = icmp eq i64 %1445, %1376
  br i1 %1438, label %buchar_linalg_spmvt_c128.exit, label %.preheader.i311, !llvm.loop !139

.preheader.i311:                                  ; preds = %.preheader.i311.preheader, %.loopexit.i312
  %1439 = phi i64 [ %1447, %.loopexit.i312 ], [ %.pre, %.preheader.i311.preheader ]
  %1440 = phi i64 [ %1445, %.loopexit.i312 ], [ 0, %.preheader.i311.preheader ]
  %1441 = getelementptr inbounds nuw i64, ptr %1383, i64 %1440
  %1442 = load i64, ptr %1441, align 8, !tbaa !31, !noalias !140
  %1443 = sitofp i64 %1442 to double
  %1444 = insertelement <2 x double> <double poison, double 0.000000e+00>, double %1443, i64 0
  %1445 = add nuw nsw i64 %1440, 1
  %1446 = getelementptr inbounds nuw i64, ptr %1415, i64 %1445
  %1447 = load i64, ptr %1446, align 8, !tbaa !31, !alias.scope !132, !noalias !135
  %1448 = icmp slt i64 %1439, %1447
  br i1 %1448, label %1449, label %.loopexit.i312

1449:                                             ; preds = %.preheader.i311
  %1450 = shufflevector <2 x double> %1444, <2 x double> poison, <2 x i32> <i32 1, i32 0>
  br label %1451

1451:                                             ; preds = %1451, %1449
  %1452 = phi i64 [ %1471, %1451 ], [ %1439, %1449 ]
  %1453 = getelementptr inbounds { double, double }, ptr %1419, i64 %1452
  %1454 = load double, ptr %1453, align 8, !tbaa !98, !noalias !137
  %1455 = getelementptr inbounds nuw i8, ptr %1453, i64 8
  %1456 = load double, ptr %1455, align 8, !tbaa !98, !noalias !137
  %1457 = getelementptr inbounds i64, ptr %1417, i64 %1452
  %1458 = load i64, ptr %1457, align 8, !tbaa !31, !alias.scope !135, !noalias !132
  %1459 = getelementptr inbounds { double, double }, ptr %1384, i64 %1458
  %1460 = insertelement <2 x double> poison, double %1454, i64 0
  %1461 = shufflevector <2 x double> %1460, <2 x double> poison, <2 x i32> zeroinitializer
  %1462 = fmul <2 x double> %1444, %1461
  %1463 = insertelement <2 x double> poison, double %1456, i64 0
  %1464 = shufflevector <2 x double> %1463, <2 x double> poison, <2 x i32> zeroinitializer
  %1465 = fmul <2 x double> %1450, %1464
  %1466 = fsub <2 x double> %1462, %1465
  %1467 = fadd <2 x double> %1462, %1465
  %1468 = shufflevector <2 x double> %1466, <2 x double> %1467, <2 x i32> <i32 0, i32 3>
  %1469 = load <2 x double>, ptr %1459, align 8, !tbaa !98, !noalias !137
  %1470 = fadd <2 x double> %1469, %1468
  store <2 x double> %1470, ptr %1459, align 8, !tbaa !98, !noalias !137
  %1471 = add nsw i64 %1452, 1
  %1472 = icmp eq i64 %1471, %1447
  br i1 %1472, label %.loopexit.i312, label %1451, !llvm.loop !143

buchar_linalg_spmvt_c128.exit:                    ; preds = %.loopexit.i312, %.loopexit6.i
  %1473 = load i64, ptr %1381, align 8, !tbaa !31
  %1474 = icmp sgt i64 %1473, 0
  br i1 %1474, label %buchar_dynarray_addr1.exit313, label %1475

1475:                                             ; preds = %buchar_linalg_spmvt_c128.exit
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 0, i64 noundef %1473)
  unreachable

buchar_dynarray_addr1.exit313:                    ; preds = %buchar_linalg_spmvt_c128.exit
  %1476 = load ptr, ptr %1367, align 8, !tbaa !92
  %.unpack216 = load double, ptr %1476, align 8
  %.elt217 = getelementptr inbounds nuw i8, ptr %1476, i64 8
  %.unpack218 = load double, ptr %.elt217, align 8
  %1477 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack216) #31
  %1478 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack218) #31
  %putchar.i314 = tail call i32 @putchar(i32 105)
  %putchar.i315 = tail call i32 @putchar(i32 10)
  %1479 = load ptr, ptr @__bucle.src.14.transpose_into, align 8
  %1480 = getelementptr inbounds nuw i8, ptr %1479, i64 40
  %1481 = load i64, ptr %1480, align 8, !tbaa !31
  %1482 = icmp sgt i64 %1481, 1
  br i1 %1482, label %buchar_dynarray_addr1.exit316, label %1483

1483:                                             ; preds = %buchar_dynarray_addr1.exit313
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 1, i64 noundef %1481)
  unreachable

buchar_dynarray_addr1.exit316:                    ; preds = %buchar_dynarray_addr1.exit313
  %1484 = load ptr, ptr %1479, align 8, !tbaa !92
  %1485 = getelementptr inbounds nuw i8, ptr %1479, i64 24
  %1486 = load i64, ptr %1485, align 8, !tbaa !31
  %1487 = getelementptr inbounds i8, ptr %1484, i64 %1486
  %.unpack221 = load double, ptr %1487, align 8
  %.elt222 = getelementptr inbounds nuw i8, ptr %1487, i64 8
  %.unpack223 = load double, ptr %.elt222, align 8
  %1488 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack221) #31
  %1489 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack223) #31
  %putchar.i317 = tail call i32 @putchar(i32 105)
  %putchar.i318 = tail call i32 @putchar(i32 10)
  %1490 = load ptr, ptr @__bucle.src.13.complex_build, align 8
  %1491 = icmp eq ptr %1490, null
  br i1 %1491, label %bucle_arc_release.exit, label %do_release.i

do_release.i:                                     ; preds = %buchar_dynarray_addr1.exit316
  %hdr.i = getelementptr i8, ptr %1490, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 4
  %rc1.i = add i64 %rc.i, -1
  store i64 %rc1.i, ptr %hdr.i, align 4
  %1492 = icmp eq i64 %rc1.i, 0
  br i1 %1492, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %do_release.i
  %tidp.i = getelementptr i8, ptr %1490, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %1493 = add i32 %tid.i, -1
  %1494 = icmp ult i32 %1493, 63
  br i1 %1494, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %1495 = icmp eq ptr %desc.i, null
  br i1 %1495, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %1496 = icmp eq ptr %dtor.i, null
  br i1 %1496, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %1490)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @free(ptr %hdr.i)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %buchar_dynarray_addr1.exit316, %do_release.i, %skip_dtor.i
  %1497 = load ptr, ptr @__bucle.src.14.complex_matrix, align 8
  %1498 = icmp eq ptr %1497, null
  br i1 %1498, label %bucle_arc_release.exit335, label %do_release.i319

do_release.i319:                                  ; preds = %bucle_arc_release.exit
  %hdr.i320 = getelementptr i8, ptr %1497, i64 -16
  %rc.i321 = load i64, ptr %hdr.i320, align 4
  %rc1.i322 = add i64 %rc.i321, -1
  store i64 %rc1.i322, ptr %hdr.i320, align 4
  %1499 = icmp eq i64 %rc1.i322, 0
  br i1 %1499, label %do_free.i323, label %bucle_arc_release.exit335

do_free.i323:                                     ; preds = %do_release.i319
  %tidp.i324 = getelementptr i8, ptr %1497, i64 -8
  %tid.i325 = load i32, ptr %tidp.i324, align 4
  %1500 = add i32 %tid.i325, -1
  %1501 = icmp ult i32 %1500, 63
  br i1 %1501, label %lookup_desc.i327, label %skip_dtor.i326

lookup_desc.i327:                                 ; preds = %do_free.i323
  %idx.i328 = zext nneg i32 %tid.i325 to i64
  %slot.i329 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i328
  %desc.i330 = load ptr, ptr %slot.i329, align 8
  %1502 = icmp eq ptr %desc.i330, null
  br i1 %1502, label %skip_dtor.i326, label %read_dtor.i331

read_dtor.i331:                                   ; preds = %lookup_desc.i327
  %dtorp.i332 = getelementptr inbounds nuw i8, ptr %desc.i330, i64 16
  %dtor.i333 = load ptr, ptr %dtorp.i332, align 8
  %1503 = icmp eq ptr %dtor.i333, null
  br i1 %1503, label %skip_dtor.i326, label %call_dtor.i334

call_dtor.i334:                                   ; preds = %read_dtor.i331
  tail call void %dtor.i333(ptr nonnull %1497)
  br label %skip_dtor.i326

skip_dtor.i326:                                   ; preds = %call_dtor.i334, %read_dtor.i331, %lookup_desc.i327, %do_free.i323
  tail call void @free(ptr %hdr.i320)
  br label %bucle_arc_release.exit335

bucle_arc_release.exit335:                        ; preds = %bucle_arc_release.exit, %do_release.i319, %skip_dtor.i326
  %1504 = load ptr, ptr @__bucle.src.13.integer_build, align 8
  %1505 = icmp eq ptr %1504, null
  br i1 %1505, label %bucle_arc_release.exit352, label %do_release.i336

do_release.i336:                                  ; preds = %bucle_arc_release.exit335
  %hdr.i337 = getelementptr i8, ptr %1504, i64 -16
  %rc.i338 = load i64, ptr %hdr.i337, align 4
  %rc1.i339 = add i64 %rc.i338, -1
  store i64 %rc1.i339, ptr %hdr.i337, align 4
  %1506 = icmp eq i64 %rc1.i339, 0
  br i1 %1506, label %do_free.i340, label %bucle_arc_release.exit352

do_free.i340:                                     ; preds = %do_release.i336
  %tidp.i341 = getelementptr i8, ptr %1504, i64 -8
  %tid.i342 = load i32, ptr %tidp.i341, align 4
  %1507 = add i32 %tid.i342, -1
  %1508 = icmp ult i32 %1507, 63
  br i1 %1508, label %lookup_desc.i344, label %skip_dtor.i343

lookup_desc.i344:                                 ; preds = %do_free.i340
  %idx.i345 = zext nneg i32 %tid.i342 to i64
  %slot.i346 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i345
  %desc.i347 = load ptr, ptr %slot.i346, align 8
  %1509 = icmp eq ptr %desc.i347, null
  br i1 %1509, label %skip_dtor.i343, label %read_dtor.i348

read_dtor.i348:                                   ; preds = %lookup_desc.i344
  %dtorp.i349 = getelementptr inbounds nuw i8, ptr %desc.i347, i64 16
  %dtor.i350 = load ptr, ptr %dtorp.i349, align 8
  %1510 = icmp eq ptr %dtor.i350, null
  br i1 %1510, label %skip_dtor.i343, label %call_dtor.i351

call_dtor.i351:                                   ; preds = %read_dtor.i348
  tail call void %dtor.i350(ptr nonnull %1504)
  br label %skip_dtor.i343

skip_dtor.i343:                                   ; preds = %call_dtor.i351, %read_dtor.i348, %lookup_desc.i344, %do_free.i340
  tail call void @free(ptr %hdr.i337)
  br label %bucle_arc_release.exit352

bucle_arc_release.exit352:                        ; preds = %bucle_arc_release.exit335, %do_release.i336, %skip_dtor.i343
  %1511 = load ptr, ptr @__bucle.src.14.integer_matrix, align 8
  %1512 = icmp eq ptr %1511, null
  br i1 %1512, label %bucle_arc_release.exit369, label %do_release.i353

do_release.i353:                                  ; preds = %bucle_arc_release.exit352
  %hdr.i354 = getelementptr i8, ptr %1511, i64 -16
  %rc.i355 = load i64, ptr %hdr.i354, align 4
  %rc1.i356 = add i64 %rc.i355, -1
  store i64 %rc1.i356, ptr %hdr.i354, align 4
  %1513 = icmp eq i64 %rc1.i356, 0
  br i1 %1513, label %do_free.i357, label %bucle_arc_release.exit369

do_free.i357:                                     ; preds = %do_release.i353
  %tidp.i358 = getelementptr i8, ptr %1511, i64 -8
  %tid.i359 = load i32, ptr %tidp.i358, align 4
  %1514 = add i32 %tid.i359, -1
  %1515 = icmp ult i32 %1514, 63
  br i1 %1515, label %lookup_desc.i361, label %skip_dtor.i360

lookup_desc.i361:                                 ; preds = %do_free.i357
  %idx.i362 = zext nneg i32 %tid.i359 to i64
  %slot.i363 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i362
  %desc.i364 = load ptr, ptr %slot.i363, align 8
  %1516 = icmp eq ptr %desc.i364, null
  br i1 %1516, label %skip_dtor.i360, label %read_dtor.i365

read_dtor.i365:                                   ; preds = %lookup_desc.i361
  %dtorp.i366 = getelementptr inbounds nuw i8, ptr %desc.i364, i64 16
  %dtor.i367 = load ptr, ptr %dtorp.i366, align 8
  %1517 = icmp eq ptr %dtor.i367, null
  br i1 %1517, label %skip_dtor.i360, label %call_dtor.i368

call_dtor.i368:                                   ; preds = %read_dtor.i365
  tail call void %dtor.i367(ptr nonnull %1511)
  br label %skip_dtor.i360

skip_dtor.i360:                                   ; preds = %call_dtor.i368, %read_dtor.i365, %lookup_desc.i361, %do_free.i357
  tail call void @free(ptr %hdr.i354)
  br label %bucle_arc_release.exit369

bucle_arc_release.exit369:                        ; preds = %bucle_arc_release.exit352, %do_release.i353, %skip_dtor.i360
  %1518 = load ptr, ptr @__bucle.src.14.integer_vector, align 8
  %1519 = icmp eq ptr %1518, null
  br i1 %1519, label %bucle_arc_release.exit386, label %do_release.i370

do_release.i370:                                  ; preds = %bucle_arc_release.exit369
  %hdr.i371 = getelementptr i8, ptr %1518, i64 -16
  %rc.i372 = load i64, ptr %hdr.i371, align 4
  %rc1.i373 = add i64 %rc.i372, -1
  store i64 %rc1.i373, ptr %hdr.i371, align 4
  %1520 = icmp eq i64 %rc1.i373, 0
  br i1 %1520, label %do_free.i374, label %bucle_arc_release.exit386

do_free.i374:                                     ; preds = %do_release.i370
  %tidp.i375 = getelementptr i8, ptr %1518, i64 -8
  %tid.i376 = load i32, ptr %tidp.i375, align 4
  %1521 = add i32 %tid.i376, -1
  %1522 = icmp ult i32 %1521, 63
  br i1 %1522, label %lookup_desc.i378, label %skip_dtor.i377

lookup_desc.i378:                                 ; preds = %do_free.i374
  %idx.i379 = zext nneg i32 %tid.i376 to i64
  %slot.i380 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i379
  %desc.i381 = load ptr, ptr %slot.i380, align 8
  %1523 = icmp eq ptr %desc.i381, null
  br i1 %1523, label %skip_dtor.i377, label %read_dtor.i382

read_dtor.i382:                                   ; preds = %lookup_desc.i378
  %dtorp.i383 = getelementptr inbounds nuw i8, ptr %desc.i381, i64 16
  %dtor.i384 = load ptr, ptr %dtorp.i383, align 8
  %1524 = icmp eq ptr %dtor.i384, null
  br i1 %1524, label %skip_dtor.i377, label %call_dtor.i385

call_dtor.i385:                                   ; preds = %read_dtor.i382
  tail call void %dtor.i384(ptr nonnull %1518)
  br label %skip_dtor.i377

skip_dtor.i377:                                   ; preds = %call_dtor.i385, %read_dtor.i382, %lookup_desc.i378, %do_free.i374
  tail call void @free(ptr %hdr.i371)
  br label %bucle_arc_release.exit386

bucle_arc_release.exit386:                        ; preds = %bucle_arc_release.exit369, %do_release.i370, %skip_dtor.i377
  %1525 = load ptr, ptr @__bucle.src.14.complex_vector, align 8
  %1526 = icmp eq ptr %1525, null
  br i1 %1526, label %bucle_arc_release.exit403, label %do_release.i387

do_release.i387:                                  ; preds = %bucle_arc_release.exit386
  %hdr.i388 = getelementptr i8, ptr %1525, i64 -16
  %rc.i389 = load i64, ptr %hdr.i388, align 4
  %rc1.i390 = add i64 %rc.i389, -1
  store i64 %rc1.i390, ptr %hdr.i388, align 4
  %1527 = icmp eq i64 %rc1.i390, 0
  br i1 %1527, label %do_free.i391, label %bucle_arc_release.exit403

do_free.i391:                                     ; preds = %do_release.i387
  %tidp.i392 = getelementptr i8, ptr %1525, i64 -8
  %tid.i393 = load i32, ptr %tidp.i392, align 4
  %1528 = add i32 %tid.i393, -1
  %1529 = icmp ult i32 %1528, 63
  br i1 %1529, label %lookup_desc.i395, label %skip_dtor.i394

lookup_desc.i395:                                 ; preds = %do_free.i391
  %idx.i396 = zext nneg i32 %tid.i393 to i64
  %slot.i397 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i396
  %desc.i398 = load ptr, ptr %slot.i397, align 8
  %1530 = icmp eq ptr %desc.i398, null
  br i1 %1530, label %skip_dtor.i394, label %read_dtor.i399

read_dtor.i399:                                   ; preds = %lookup_desc.i395
  %dtorp.i400 = getelementptr inbounds nuw i8, ptr %desc.i398, i64 16
  %dtor.i401 = load ptr, ptr %dtorp.i400, align 8
  %1531 = icmp eq ptr %dtor.i401, null
  br i1 %1531, label %skip_dtor.i394, label %call_dtor.i402

call_dtor.i402:                                   ; preds = %read_dtor.i399
  tail call void %dtor.i401(ptr nonnull %1525)
  br label %skip_dtor.i394

skip_dtor.i394:                                   ; preds = %call_dtor.i402, %read_dtor.i399, %lookup_desc.i395, %do_free.i391
  tail call void @free(ptr %hdr.i388)
  br label %bucle_arc_release.exit403

bucle_arc_release.exit403:                        ; preds = %bucle_arc_release.exit386, %do_release.i387, %skip_dtor.i394
  %1532 = load ptr, ptr @__bucle.src.15.complex_product, align 8
  %1533 = icmp eq ptr %1532, null
  br i1 %1533, label %bucle_arc_release.exit420, label %do_release.i404

do_release.i404:                                  ; preds = %bucle_arc_release.exit403
  %hdr.i405 = getelementptr i8, ptr %1532, i64 -16
  %rc.i406 = load i64, ptr %hdr.i405, align 4
  %rc1.i407 = add i64 %rc.i406, -1
  store i64 %rc1.i407, ptr %hdr.i405, align 4
  %1534 = icmp eq i64 %rc1.i407, 0
  br i1 %1534, label %do_free.i408, label %bucle_arc_release.exit420

do_free.i408:                                     ; preds = %do_release.i404
  %tidp.i409 = getelementptr i8, ptr %1532, i64 -8
  %tid.i410 = load i32, ptr %tidp.i409, align 4
  %1535 = add i32 %tid.i410, -1
  %1536 = icmp ult i32 %1535, 63
  br i1 %1536, label %lookup_desc.i412, label %skip_dtor.i411

lookup_desc.i412:                                 ; preds = %do_free.i408
  %idx.i413 = zext nneg i32 %tid.i410 to i64
  %slot.i414 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i413
  %desc.i415 = load ptr, ptr %slot.i414, align 8
  %1537 = icmp eq ptr %desc.i415, null
  br i1 %1537, label %skip_dtor.i411, label %read_dtor.i416

read_dtor.i416:                                   ; preds = %lookup_desc.i412
  %dtorp.i417 = getelementptr inbounds nuw i8, ptr %desc.i415, i64 16
  %dtor.i418 = load ptr, ptr %dtorp.i417, align 8
  %1538 = icmp eq ptr %dtor.i418, null
  br i1 %1538, label %skip_dtor.i411, label %call_dtor.i419

call_dtor.i419:                                   ; preds = %read_dtor.i416
  tail call void %dtor.i418(ptr nonnull %1532)
  br label %skip_dtor.i411

skip_dtor.i411:                                   ; preds = %call_dtor.i419, %read_dtor.i416, %lookup_desc.i412, %do_free.i408
  tail call void @free(ptr %hdr.i405)
  br label %bucle_arc_release.exit420

bucle_arc_release.exit420:                        ; preds = %bucle_arc_release.exit403, %do_release.i404, %skip_dtor.i411
  %1539 = load ptr, ptr @__bucle.src.13.mixed_product, align 8
  %1540 = icmp eq ptr %1539, null
  br i1 %1540, label %bucle_arc_release.exit437, label %do_release.i421

do_release.i421:                                  ; preds = %bucle_arc_release.exit420
  %hdr.i422 = getelementptr i8, ptr %1539, i64 -16
  %rc.i423 = load i64, ptr %hdr.i422, align 4
  %rc1.i424 = add i64 %rc.i423, -1
  store i64 %rc1.i424, ptr %hdr.i422, align 4
  %1541 = icmp eq i64 %rc1.i424, 0
  br i1 %1541, label %do_free.i425, label %bucle_arc_release.exit437

do_free.i425:                                     ; preds = %do_release.i421
  %tidp.i426 = getelementptr i8, ptr %1539, i64 -8
  %tid.i427 = load i32, ptr %tidp.i426, align 4
  %1542 = add i32 %tid.i427, -1
  %1543 = icmp ult i32 %1542, 63
  br i1 %1543, label %lookup_desc.i429, label %skip_dtor.i428

lookup_desc.i429:                                 ; preds = %do_free.i425
  %idx.i430 = zext nneg i32 %tid.i427 to i64
  %slot.i431 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i430
  %desc.i432 = load ptr, ptr %slot.i431, align 8
  %1544 = icmp eq ptr %desc.i432, null
  br i1 %1544, label %skip_dtor.i428, label %read_dtor.i433

read_dtor.i433:                                   ; preds = %lookup_desc.i429
  %dtorp.i434 = getelementptr inbounds nuw i8, ptr %desc.i432, i64 16
  %dtor.i435 = load ptr, ptr %dtorp.i434, align 8
  %1545 = icmp eq ptr %dtor.i435, null
  br i1 %1545, label %skip_dtor.i428, label %call_dtor.i436

call_dtor.i436:                                   ; preds = %read_dtor.i433
  tail call void %dtor.i435(ptr nonnull %1539)
  br label %skip_dtor.i428

skip_dtor.i428:                                   ; preds = %call_dtor.i436, %read_dtor.i433, %lookup_desc.i429, %do_free.i425
  tail call void @free(ptr %hdr.i422)
  br label %bucle_arc_release.exit437

bucle_arc_release.exit437:                        ; preds = %bucle_arc_release.exit420, %do_release.i421, %skip_dtor.i428
  %1546 = load ptr, ptr @__bucle.src.5.added, align 8
  %1547 = icmp eq ptr %1546, null
  br i1 %1547, label %bucle_arc_release.exit454, label %do_release.i438

do_release.i438:                                  ; preds = %bucle_arc_release.exit437
  %hdr.i439 = getelementptr i8, ptr %1546, i64 -16
  %rc.i440 = load i64, ptr %hdr.i439, align 4
  %rc1.i441 = add i64 %rc.i440, -1
  store i64 %rc1.i441, ptr %hdr.i439, align 4
  %1548 = icmp eq i64 %rc1.i441, 0
  br i1 %1548, label %do_free.i442, label %bucle_arc_release.exit454

do_free.i442:                                     ; preds = %do_release.i438
  %tidp.i443 = getelementptr i8, ptr %1546, i64 -8
  %tid.i444 = load i32, ptr %tidp.i443, align 4
  %1549 = add i32 %tid.i444, -1
  %1550 = icmp ult i32 %1549, 63
  br i1 %1550, label %lookup_desc.i446, label %skip_dtor.i445

lookup_desc.i446:                                 ; preds = %do_free.i442
  %idx.i447 = zext nneg i32 %tid.i444 to i64
  %slot.i448 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i447
  %desc.i449 = load ptr, ptr %slot.i448, align 8
  %1551 = icmp eq ptr %desc.i449, null
  br i1 %1551, label %skip_dtor.i445, label %read_dtor.i450

read_dtor.i450:                                   ; preds = %lookup_desc.i446
  %dtorp.i451 = getelementptr inbounds nuw i8, ptr %desc.i449, i64 16
  %dtor.i452 = load ptr, ptr %dtorp.i451, align 8
  %1552 = icmp eq ptr %dtor.i452, null
  br i1 %1552, label %skip_dtor.i445, label %call_dtor.i453

call_dtor.i453:                                   ; preds = %read_dtor.i450
  tail call void %dtor.i452(ptr nonnull %1546)
  br label %skip_dtor.i445

skip_dtor.i445:                                   ; preds = %call_dtor.i453, %read_dtor.i450, %lookup_desc.i446, %do_free.i442
  tail call void @free(ptr %hdr.i439)
  br label %bucle_arc_release.exit454

bucle_arc_release.exit454:                        ; preds = %bucle_arc_release.exit437, %do_release.i438, %skip_dtor.i445
  %1553 = load ptr, ptr @__bucle.src.10.subtracted, align 8
  %1554 = icmp eq ptr %1553, null
  br i1 %1554, label %bucle_arc_release.exit471, label %do_release.i455

do_release.i455:                                  ; preds = %bucle_arc_release.exit454
  %hdr.i456 = getelementptr i8, ptr %1553, i64 -16
  %rc.i457 = load i64, ptr %hdr.i456, align 4
  %rc1.i458 = add i64 %rc.i457, -1
  store i64 %rc1.i458, ptr %hdr.i456, align 4
  %1555 = icmp eq i64 %rc1.i458, 0
  br i1 %1555, label %do_free.i459, label %bucle_arc_release.exit471

do_free.i459:                                     ; preds = %do_release.i455
  %tidp.i460 = getelementptr i8, ptr %1553, i64 -8
  %tid.i461 = load i32, ptr %tidp.i460, align 4
  %1556 = add i32 %tid.i461, -1
  %1557 = icmp ult i32 %1556, 63
  br i1 %1557, label %lookup_desc.i463, label %skip_dtor.i462

lookup_desc.i463:                                 ; preds = %do_free.i459
  %idx.i464 = zext nneg i32 %tid.i461 to i64
  %slot.i465 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i464
  %desc.i466 = load ptr, ptr %slot.i465, align 8
  %1558 = icmp eq ptr %desc.i466, null
  br i1 %1558, label %skip_dtor.i462, label %read_dtor.i467

read_dtor.i467:                                   ; preds = %lookup_desc.i463
  %dtorp.i468 = getelementptr inbounds nuw i8, ptr %desc.i466, i64 16
  %dtor.i469 = load ptr, ptr %dtorp.i468, align 8
  %1559 = icmp eq ptr %dtor.i469, null
  br i1 %1559, label %skip_dtor.i462, label %call_dtor.i470

call_dtor.i470:                                   ; preds = %read_dtor.i467
  tail call void %dtor.i469(ptr nonnull %1553)
  br label %skip_dtor.i462

skip_dtor.i462:                                   ; preds = %call_dtor.i470, %read_dtor.i467, %lookup_desc.i463, %do_free.i459
  tail call void @free(ptr %hdr.i456)
  br label %bucle_arc_release.exit471

bucle_arc_release.exit471:                        ; preds = %bucle_arc_release.exit454, %do_release.i455, %skip_dtor.i462
  %1560 = load ptr, ptr @__bucle.src.10.multiplied, align 8
  %1561 = icmp eq ptr %1560, null
  br i1 %1561, label %bucle_arc_release.exit488, label %do_release.i472

do_release.i472:                                  ; preds = %bucle_arc_release.exit471
  %hdr.i473 = getelementptr i8, ptr %1560, i64 -16
  %rc.i474 = load i64, ptr %hdr.i473, align 4
  %rc1.i475 = add i64 %rc.i474, -1
  store i64 %rc1.i475, ptr %hdr.i473, align 4
  %1562 = icmp eq i64 %rc1.i475, 0
  br i1 %1562, label %do_free.i476, label %bucle_arc_release.exit488

do_free.i476:                                     ; preds = %do_release.i472
  %tidp.i477 = getelementptr i8, ptr %1560, i64 -8
  %tid.i478 = load i32, ptr %tidp.i477, align 4
  %1563 = add i32 %tid.i478, -1
  %1564 = icmp ult i32 %1563, 63
  br i1 %1564, label %lookup_desc.i480, label %skip_dtor.i479

lookup_desc.i480:                                 ; preds = %do_free.i476
  %idx.i481 = zext nneg i32 %tid.i478 to i64
  %slot.i482 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i481
  %desc.i483 = load ptr, ptr %slot.i482, align 8
  %1565 = icmp eq ptr %desc.i483, null
  br i1 %1565, label %skip_dtor.i479, label %read_dtor.i484

read_dtor.i484:                                   ; preds = %lookup_desc.i480
  %dtorp.i485 = getelementptr inbounds nuw i8, ptr %desc.i483, i64 16
  %dtor.i486 = load ptr, ptr %dtorp.i485, align 8
  %1566 = icmp eq ptr %dtor.i486, null
  br i1 %1566, label %skip_dtor.i479, label %call_dtor.i487

call_dtor.i487:                                   ; preds = %read_dtor.i484
  tail call void %dtor.i486(ptr nonnull %1560)
  br label %skip_dtor.i479

skip_dtor.i479:                                   ; preds = %call_dtor.i487, %read_dtor.i484, %lookup_desc.i480, %do_free.i476
  tail call void @free(ptr %hdr.i473)
  br label %bucle_arc_release.exit488

bucle_arc_release.exit488:                        ; preds = %bucle_arc_release.exit471, %do_release.i472, %skip_dtor.i479
  %1567 = load ptr, ptr @__bucle.src.6.scaled, align 8
  %1568 = icmp eq ptr %1567, null
  br i1 %1568, label %bucle_arc_release.exit505, label %do_release.i489

do_release.i489:                                  ; preds = %bucle_arc_release.exit488
  %hdr.i490 = getelementptr i8, ptr %1567, i64 -16
  %rc.i491 = load i64, ptr %hdr.i490, align 4
  %rc1.i492 = add i64 %rc.i491, -1
  store i64 %rc1.i492, ptr %hdr.i490, align 4
  %1569 = icmp eq i64 %rc1.i492, 0
  br i1 %1569, label %do_free.i493, label %bucle_arc_release.exit505

do_free.i493:                                     ; preds = %do_release.i489
  %tidp.i494 = getelementptr i8, ptr %1567, i64 -8
  %tid.i495 = load i32, ptr %tidp.i494, align 4
  %1570 = add i32 %tid.i495, -1
  %1571 = icmp ult i32 %1570, 63
  br i1 %1571, label %lookup_desc.i497, label %skip_dtor.i496

lookup_desc.i497:                                 ; preds = %do_free.i493
  %idx.i498 = zext nneg i32 %tid.i495 to i64
  %slot.i499 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i498
  %desc.i500 = load ptr, ptr %slot.i499, align 8
  %1572 = icmp eq ptr %desc.i500, null
  br i1 %1572, label %skip_dtor.i496, label %read_dtor.i501

read_dtor.i501:                                   ; preds = %lookup_desc.i497
  %dtorp.i502 = getelementptr inbounds nuw i8, ptr %desc.i500, i64 16
  %dtor.i503 = load ptr, ptr %dtorp.i502, align 8
  %1573 = icmp eq ptr %dtor.i503, null
  br i1 %1573, label %skip_dtor.i496, label %call_dtor.i504

call_dtor.i504:                                   ; preds = %read_dtor.i501
  tail call void %dtor.i503(ptr nonnull %1567)
  br label %skip_dtor.i496

skip_dtor.i496:                                   ; preds = %call_dtor.i504, %read_dtor.i501, %lookup_desc.i497, %do_free.i493
  tail call void @free(ptr %hdr.i490)
  br label %bucle_arc_release.exit505

bucle_arc_release.exit505:                        ; preds = %bucle_arc_release.exit488, %do_release.i489, %skip_dtor.i496
  %1574 = load ptr, ptr @__bucle.src.7.divided, align 8
  %1575 = icmp eq ptr %1574, null
  br i1 %1575, label %bucle_arc_release.exit522, label %do_release.i506

do_release.i506:                                  ; preds = %bucle_arc_release.exit505
  %hdr.i507 = getelementptr i8, ptr %1574, i64 -16
  %rc.i508 = load i64, ptr %hdr.i507, align 4
  %rc1.i509 = add i64 %rc.i508, -1
  store i64 %rc1.i509, ptr %hdr.i507, align 4
  %1576 = icmp eq i64 %rc1.i509, 0
  br i1 %1576, label %do_free.i510, label %bucle_arc_release.exit522

do_free.i510:                                     ; preds = %do_release.i506
  %tidp.i511 = getelementptr i8, ptr %1574, i64 -8
  %tid.i512 = load i32, ptr %tidp.i511, align 4
  %1577 = add i32 %tid.i512, -1
  %1578 = icmp ult i32 %1577, 63
  br i1 %1578, label %lookup_desc.i514, label %skip_dtor.i513

lookup_desc.i514:                                 ; preds = %do_free.i510
  %idx.i515 = zext nneg i32 %tid.i512 to i64
  %slot.i516 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i515
  %desc.i517 = load ptr, ptr %slot.i516, align 8
  %1579 = icmp eq ptr %desc.i517, null
  br i1 %1579, label %skip_dtor.i513, label %read_dtor.i518

read_dtor.i518:                                   ; preds = %lookup_desc.i514
  %dtorp.i519 = getelementptr inbounds nuw i8, ptr %desc.i517, i64 16
  %dtor.i520 = load ptr, ptr %dtorp.i519, align 8
  %1580 = icmp eq ptr %dtor.i520, null
  br i1 %1580, label %skip_dtor.i513, label %call_dtor.i521

call_dtor.i521:                                   ; preds = %read_dtor.i518
  tail call void %dtor.i520(ptr nonnull %1574)
  br label %skip_dtor.i513

skip_dtor.i513:                                   ; preds = %call_dtor.i521, %read_dtor.i518, %lookup_desc.i514, %do_free.i510
  tail call void @free(ptr %hdr.i507)
  br label %bucle_arc_release.exit522

bucle_arc_release.exit522:                        ; preds = %bucle_arc_release.exit505, %do_release.i506, %skip_dtor.i513
  %1581 = load ptr, ptr @__bucle.src.10.transposed, align 8
  %1582 = icmp eq ptr %1581, null
  br i1 %1582, label %bucle_arc_release.exit539, label %do_release.i523

do_release.i523:                                  ; preds = %bucle_arc_release.exit522
  %hdr.i524 = getelementptr i8, ptr %1581, i64 -16
  %rc.i525 = load i64, ptr %hdr.i524, align 4
  %rc1.i526 = add i64 %rc.i525, -1
  store i64 %rc1.i526, ptr %hdr.i524, align 4
  %1583 = icmp eq i64 %rc1.i526, 0
  br i1 %1583, label %do_free.i527, label %bucle_arc_release.exit539

do_free.i527:                                     ; preds = %do_release.i523
  %tidp.i528 = getelementptr i8, ptr %1581, i64 -8
  %tid.i529 = load i32, ptr %tidp.i528, align 4
  %1584 = add i32 %tid.i529, -1
  %1585 = icmp ult i32 %1584, 63
  br i1 %1585, label %lookup_desc.i531, label %skip_dtor.i530

lookup_desc.i531:                                 ; preds = %do_free.i527
  %idx.i532 = zext nneg i32 %tid.i529 to i64
  %slot.i533 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i532
  %desc.i534 = load ptr, ptr %slot.i533, align 8
  %1586 = icmp eq ptr %desc.i534, null
  br i1 %1586, label %skip_dtor.i530, label %read_dtor.i535

read_dtor.i535:                                   ; preds = %lookup_desc.i531
  %dtorp.i536 = getelementptr inbounds nuw i8, ptr %desc.i534, i64 16
  %dtor.i537 = load ptr, ptr %dtorp.i536, align 8
  %1587 = icmp eq ptr %dtor.i537, null
  br i1 %1587, label %skip_dtor.i530, label %call_dtor.i538

call_dtor.i538:                                   ; preds = %read_dtor.i535
  tail call void %dtor.i537(ptr nonnull %1581)
  br label %skip_dtor.i530

skip_dtor.i530:                                   ; preds = %call_dtor.i538, %read_dtor.i535, %lookup_desc.i531, %do_free.i527
  tail call void @free(ptr %hdr.i524)
  br label %bucle_arc_release.exit539

bucle_arc_release.exit539:                        ; preds = %bucle_arc_release.exit522, %do_release.i523, %skip_dtor.i530
  %1588 = load ptr, ptr @__bucle.src.9.adjointed, align 8
  %1589 = icmp eq ptr %1588, null
  br i1 %1589, label %bucle_arc_release.exit556, label %do_release.i540

do_release.i540:                                  ; preds = %bucle_arc_release.exit539
  %hdr.i541 = getelementptr i8, ptr %1588, i64 -16
  %rc.i542 = load i64, ptr %hdr.i541, align 4
  %rc1.i543 = add i64 %rc.i542, -1
  store i64 %rc1.i543, ptr %hdr.i541, align 4
  %1590 = icmp eq i64 %rc1.i543, 0
  br i1 %1590, label %do_free.i544, label %bucle_arc_release.exit556

do_free.i544:                                     ; preds = %do_release.i540
  %tidp.i545 = getelementptr i8, ptr %1588, i64 -8
  %tid.i546 = load i32, ptr %tidp.i545, align 4
  %1591 = add i32 %tid.i546, -1
  %1592 = icmp ult i32 %1591, 63
  br i1 %1592, label %lookup_desc.i548, label %skip_dtor.i547

lookup_desc.i548:                                 ; preds = %do_free.i544
  %idx.i549 = zext nneg i32 %tid.i546 to i64
  %slot.i550 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i549
  %desc.i551 = load ptr, ptr %slot.i550, align 8
  %1593 = icmp eq ptr %desc.i551, null
  br i1 %1593, label %skip_dtor.i547, label %read_dtor.i552

read_dtor.i552:                                   ; preds = %lookup_desc.i548
  %dtorp.i553 = getelementptr inbounds nuw i8, ptr %desc.i551, i64 16
  %dtor.i554 = load ptr, ptr %dtorp.i553, align 8
  %1594 = icmp eq ptr %dtor.i554, null
  br i1 %1594, label %skip_dtor.i547, label %call_dtor.i555

call_dtor.i555:                                   ; preds = %read_dtor.i552
  tail call void %dtor.i554(ptr nonnull %1588)
  br label %skip_dtor.i547

skip_dtor.i547:                                   ; preds = %call_dtor.i555, %read_dtor.i552, %lookup_desc.i548, %do_free.i544
  tail call void @free(ptr %hdr.i541)
  br label %bucle_arc_release.exit556

bucle_arc_release.exit556:                        ; preds = %bucle_arc_release.exit539, %do_release.i540, %skip_dtor.i547
  %1595 = load ptr, ptr @__bucle.src.12.product_into, align 8
  %1596 = icmp eq ptr %1595, null
  br i1 %1596, label %bucle_arc_release.exit573, label %do_release.i557

do_release.i557:                                  ; preds = %bucle_arc_release.exit556
  %hdr.i558 = getelementptr i8, ptr %1595, i64 -16
  %rc.i559 = load i64, ptr %hdr.i558, align 4
  %rc1.i560 = add i64 %rc.i559, -1
  store i64 %rc1.i560, ptr %hdr.i558, align 4
  %1597 = icmp eq i64 %rc1.i560, 0
  br i1 %1597, label %do_free.i561, label %bucle_arc_release.exit573

do_free.i561:                                     ; preds = %do_release.i557
  %tidp.i562 = getelementptr i8, ptr %1595, i64 -8
  %tid.i563 = load i32, ptr %tidp.i562, align 4
  %1598 = add i32 %tid.i563, -1
  %1599 = icmp ult i32 %1598, 63
  br i1 %1599, label %lookup_desc.i565, label %skip_dtor.i564

lookup_desc.i565:                                 ; preds = %do_free.i561
  %idx.i566 = zext nneg i32 %tid.i563 to i64
  %slot.i567 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i566
  %desc.i568 = load ptr, ptr %slot.i567, align 8
  %1600 = icmp eq ptr %desc.i568, null
  br i1 %1600, label %skip_dtor.i564, label %read_dtor.i569

read_dtor.i569:                                   ; preds = %lookup_desc.i565
  %dtorp.i570 = getelementptr inbounds nuw i8, ptr %desc.i568, i64 16
  %dtor.i571 = load ptr, ptr %dtorp.i570, align 8
  %1601 = icmp eq ptr %dtor.i571, null
  br i1 %1601, label %skip_dtor.i564, label %call_dtor.i572

call_dtor.i572:                                   ; preds = %read_dtor.i569
  tail call void %dtor.i571(ptr nonnull %1595)
  br label %skip_dtor.i564

skip_dtor.i564:                                   ; preds = %call_dtor.i572, %read_dtor.i569, %lookup_desc.i565, %do_free.i561
  tail call void @free(ptr %hdr.i558)
  br label %bucle_arc_release.exit573

bucle_arc_release.exit573:                        ; preds = %bucle_arc_release.exit556, %do_release.i557, %skip_dtor.i564
  %1602 = load ptr, ptr @__bucle.src.14.transpose_into, align 8
  %1603 = icmp eq ptr %1602, null
  br i1 %1603, label %bucle_arc_release.exit590, label %do_release.i574

do_release.i574:                                  ; preds = %bucle_arc_release.exit573
  %hdr.i575 = getelementptr i8, ptr %1602, i64 -16
  %rc.i576 = load i64, ptr %hdr.i575, align 4
  %rc1.i577 = add i64 %rc.i576, -1
  store i64 %rc1.i577, ptr %hdr.i575, align 4
  %1604 = icmp eq i64 %rc1.i577, 0
  br i1 %1604, label %do_free.i578, label %bucle_arc_release.exit590

do_free.i578:                                     ; preds = %do_release.i574
  %tidp.i579 = getelementptr i8, ptr %1602, i64 -8
  %tid.i580 = load i32, ptr %tidp.i579, align 4
  %1605 = add i32 %tid.i580, -1
  %1606 = icmp ult i32 %1605, 63
  br i1 %1606, label %lookup_desc.i582, label %skip_dtor.i581

lookup_desc.i582:                                 ; preds = %do_free.i578
  %idx.i583 = zext nneg i32 %tid.i580 to i64
  %slot.i584 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i583
  %desc.i585 = load ptr, ptr %slot.i584, align 8
  %1607 = icmp eq ptr %desc.i585, null
  br i1 %1607, label %skip_dtor.i581, label %read_dtor.i586

read_dtor.i586:                                   ; preds = %lookup_desc.i582
  %dtorp.i587 = getelementptr inbounds nuw i8, ptr %desc.i585, i64 16
  %dtor.i588 = load ptr, ptr %dtorp.i587, align 8
  %1608 = icmp eq ptr %dtor.i588, null
  br i1 %1608, label %skip_dtor.i581, label %call_dtor.i589

call_dtor.i589:                                   ; preds = %read_dtor.i586
  tail call void %dtor.i588(ptr nonnull %1602)
  br label %skip_dtor.i581

skip_dtor.i581:                                   ; preds = %call_dtor.i589, %read_dtor.i586, %lookup_desc.i582, %do_free.i578
  tail call void @free(ptr %hdr.i575)
  br label %bucle_arc_release.exit590

bucle_arc_release.exit590:                        ; preds = %bucle_arc_release.exit573, %do_release.i574, %skip_dtor.i581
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
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.120, i64 noundef %0) #31
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_f64_noeol(double noundef %0) local_unnamed_addr #3 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %0) #31
  ret void
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smax.i64(i64, i64) #4

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #5

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @buchar_linalg_extent_error(ptr noundef %0, ptr noundef %1, i64 noundef %2, i64 noundef %3) local_unnamed_addr #6 {
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.138, ptr noundef nonnull @.str.2.116) #31
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.138, ptr noundef %0) #31
  %7 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.138, ptr noundef nonnull @.str.17) #31
  %8 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.138, ptr noundef %1) #31
  %9 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.138, ptr noundef nonnull @.str.18) #31
  %10 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.120, i64 noundef %3) #31
  %11 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.138, ptr noundef nonnull @.str.19) #31
  %12 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.120, i64 noundef %2) #31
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

18:                                               ; preds = %12, %34
  %19 = phi i64 [ 0, %12 ], [ %35, %34 ]
  %20 = mul i64 %15, %19
  %21 = add i64 %20, %13
  br i1 %17, label %22, label %24

22:                                               ; preds = %18
  %23 = icmp eq i64 %21, %14
  br i1 %23, label %31, label %34

24:                                               ; preds = %18
  %25 = sub i64 %21, %14
  %.frozen = freeze i64 %25
  %26 = sdiv i64 %.frozen, %16
  %27 = mul i64 %26, %16
  %.decomposed = sub i64 %.frozen, %27
  %28 = icmp eq i64 %.decomposed, 0
  %29 = icmp ult i64 %26, %6
  %30 = and i1 %28, %29
  br i1 %30, label %31, label %34

31:                                               ; preds = %24, %22
  %32 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.138, ptr noundef nonnull @.str.2.116) #31
  %33 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.138, ptr noundef %0) #31
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #33
  unreachable

34:                                               ; preds = %22, %24
  %35 = add nuw nsw i64 %19, 1
  %36 = icmp eq i64 %35, %3
  br i1 %36, label %.loopexit, label %18, !llvm.loop !144

.loopexit:                                        ; preds = %34, %8
  ret void
}

; Function Attrs: nofree noreturn nounwind uwtable
define dso_local void @buchar_linalg_status_error(ptr noundef %0, i32 noundef %1, i64 noundef %2) local_unnamed_addr #7 {
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.138, ptr noundef nonnull @.str.2.116) #31
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.138, ptr noundef %0) #31
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.138, ptr noundef nonnull @.str.17) #31
  switch i32 %1, label %19 [
    i32 1, label %7
    i32 2, label %9
    i32 3, label %11
    i32 4, label %13
    i32 5, label %15
    i32 6, label %17
  ]

7:                                                ; preds = %3
  %8 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.138, ptr noundef nonnull @.str.22) #31
  br label %23

9:                                                ; preds = %3
  %10 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.138, ptr noundef nonnull @.str.23) #31
  br label %23

11:                                               ; preds = %3
  %12 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.138, ptr noundef nonnull @.str.24) #31
  br label %23

13:                                               ; preds = %3
  %14 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.138, ptr noundef nonnull @.str.25) #31
  br label %23

15:                                               ; preds = %3
  %16 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.138, ptr noundef nonnull @.str.26) #31
  br label %23

17:                                               ; preds = %3
  %18 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.138, ptr noundef nonnull @.str.27) #31
  br label %23

19:                                               ; preds = %3
  %20 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.138, ptr noundef nonnull @.str.28) #31
  %21 = sext i32 %1 to i64
  %22 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.120, i64 noundef %21) #31
  br label %23

23:                                               ; preds = %19, %17, %15, %13, %11, %9, %7
  %24 = icmp sgt i64 %2, -1
  br i1 %24, label %25, label %28

25:                                               ; preds = %23
  %26 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.138, ptr noundef nonnull @.str.29) #31
  %27 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.120, i64 noundef %2) #31
  br label %28

28:                                               ; preds = %25, %23
  %putchar = tail call i32 @putchar(i32 10)
  tail call void @exit(i32 noundef 1) #33
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @buchar_sparse_index_error(i64 noundef %0, i64 noundef %1) local_unnamed_addr #6 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.138, ptr noundef nonnull @.str.30) #31
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.120, i64 noundef %0) #31
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.138, ptr noundef nonnull @.str.31) #31
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.120, i64 noundef %1) #31
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.158)
  tail call void @exit(i32 noundef 1) #33
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @buchar_sparse_absent_error(i64 noundef %0, i64 noundef %1) local_unnamed_addr #6 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.138, ptr noundef nonnull @.str.33) #31
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.120, i64 noundef %0) #31
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.138, ptr noundef nonnull @.str.31) #31
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.120, i64 noundef %1) #31
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.159)
  tail call void @exit(i32 noundef 1) #33
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @buchar_sparse_coord_error() local_unnamed_addr #6 {
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.160)
  tail call void @exit(i32 noundef 1) #33
  unreachable
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_complex_noeol(double noundef %0, double noundef %1) local_unnamed_addr #3 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %0) #31
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %1) #31
  %putchar = tail call i32 @putchar(i32 105)
  ret void
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.fabs.f64(double) #4

; Function Attrs: nounwind uwtable
define internal void @buchar_dynarray_arc_destructor(ptr noundef readonly captures(address) %0) #8 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %3 = load ptr, ptr %2, align 8, !tbaa !92
  %4 = load ptr, ptr %0, align 8, !tbaa !92
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %6 = load i64, ptr %5, align 8, !tbaa !31
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %8 = load i64, ptr %7, align 8, !tbaa !31
  %.not.i = icmp ne ptr %3, null
  %9 = icmp sgt i64 %6, 0
  %or.cond.i = and i1 %.not.i, %9
  br i1 %or.cond.i, label %body.i, label %buchar_arc_elems_release_n.exit

body.i:                                           ; preds = %1, %body.i
  %j1.i = phi i64 [ %11, %body.i ], [ 0, %1 ]
  %10 = mul i64 %j1.i, %8
  %slot.i = getelementptr i8, ptr %4, i64 %10
  tail call void %3(i64 2, ptr %slot.i) #31
  %11 = add nuw nsw i64 %j1.i, 1
  %exitcond.not.i = icmp eq i64 %11, %6
  br i1 %exitcond.not.i, label %buchar_arc_elems_release_n.exit.loopexit, label %body.i

buchar_arc_elems_release_n.exit.loopexit:         ; preds = %body.i
  %.pre = load ptr, ptr %0, align 8, !tbaa !92
  br label %buchar_arc_elems_release_n.exit

buchar_arc_elems_release_n.exit:                  ; preds = %buchar_arc_elems_release_n.exit.loopexit, %1
  %12 = phi ptr [ %.pre, %buchar_arc_elems_release_n.exit.loopexit ], [ %4, %1 ]
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %14 = load i64, ptr %13, align 8, !tbaa !31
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
  %22 = load i64, ptr %21, align 8, !tbaa !31
  %23 = mul i64 %22, %18
  %24 = add nuw nsw i64 %19, 1
  %25 = add nuw nsw i64 %20, 1
  %26 = icmp eq i64 %25, %7
  br i1 %26, label %.loopexit6, label %17, !llvm.loop !145

.loopexit6:                                       ; preds = %17, %11
  %27 = phi i64 [ %128, %11 ], [ %23, %17 ]
  %28 = icmp slt i64 %27, 0
  br i1 %28, label %29, label %30

29:                                               ; preds = %.loopexit6
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.46, i64 noundef %27) #31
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
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.46, i64 noundef %31) #31
  unreachable

37:                                               ; preds = %30, %33
  %38 = mul i64 %31, %1
  %39 = tail call i64 @llvm.umax.i64(i64 %38, i64 1)
  %40 = load i32, ptr @kBucharDynArrayTypeId, align 4, !tbaa !17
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
  store i32 %count.i.i, ptr @kBucharDynArrayTypeId, align 4, !tbaa !17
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
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.46, i64 noundef range(i64 1, 0) %39) #31
  unreachable

54:                                               ; preds = %46
  %55 = add i64 %39, %50
  %56 = icmp slt i64 %55, 0
  br i1 %56, label %57, label %58

57:                                               ; preds = %54
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.46, i64 noundef %55) #31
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.46) #31
  unreachable

dynarray_alloc.exit:                              ; preds = %bucle_arc_alloc_zeroed.exit.i
  %68 = getelementptr i8, ptr %hdr.i.i, i64 24
  store i64 %0, ptr %68, align 8, !tbaa !31
  %69 = getelementptr i8, ptr %hdr.i.i, i64 40
  store i64 %1, ptr %69, align 8, !tbaa !31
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
  %83 = load <2 x i64>, ptr %81, align 8, !tbaa !31
  %84 = load <2 x i64>, ptr %82, align 8, !tbaa !31
  %85 = getelementptr inbounds nuw i64, ptr %72, i64 %80
  %86 = getelementptr inbounds nuw i8, ptr %85, i64 16
  store <2 x i64> %83, ptr %85, align 8, !tbaa !31
  store <2 x i64> %84, ptr %86, align 8, !tbaa !31
  %87 = add nuw nsw i64 %80, 4
  %88 = icmp eq i64 %87, %78
  br i1 %88, label %89, label %79, !llvm.loop !146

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
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 8 %scevgep, ptr align 8 %scevgep13, i64 %97, i1 false), !tbaa !31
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
  %106 = load i64, ptr %105, align 8, !tbaa !31
  %107 = mul i64 %106, %103
  %108 = getelementptr inbounds nuw i8, ptr %105, i64 8
  %109 = load i64, ptr %108, align 8, !tbaa !31
  %110 = mul i64 %107, %109
  %111 = getelementptr inbounds nuw i8, ptr %105, i64 16
  %112 = load i64, ptr %111, align 8, !tbaa !31
  %113 = mul i64 %110, %112
  %114 = getelementptr inbounds nuw i8, ptr %105, i64 24
  %115 = load i64, ptr %114, align 8, !tbaa !31
  %116 = mul i64 %113, %115
  %117 = getelementptr inbounds nuw i8, ptr %105, i64 32
  %118 = load i64, ptr %117, align 8, !tbaa !31
  %119 = mul i64 %116, %118
  %120 = getelementptr inbounds nuw i8, ptr %105, i64 40
  %121 = load i64, ptr %120, align 8, !tbaa !31
  %122 = mul i64 %119, %121
  %123 = getelementptr inbounds nuw i8, ptr %105, i64 48
  %124 = load i64, ptr %123, align 8, !tbaa !31
  %125 = mul i64 %122, %124
  %126 = getelementptr inbounds nuw i8, ptr %105, i64 56
  %127 = load i64, ptr %126, align 8, !tbaa !31
  %128 = mul i64 %125, %127
  %129 = add nuw nsw i64 %104, 8
  %130 = icmp eq i64 %129, %10
  br i1 %130, label %11, label %102, !llvm.loop !147

.loopexit:                                        ; preds = %.preheader, %.loopexit5, %89, %dynarray_alloc.exit
  %131 = load i64, ptr %68, align 8, !tbaa !31
  %132 = shl i64 %131, 3
  %133 = add i64 %132, 55
  %134 = and i64 %133, -16
  %135 = getelementptr inbounds i8, ptr %payload.i.i, i64 %134
  store ptr %135, ptr %payload.i.i, align 8, !tbaa !92
  %136 = getelementptr i8, ptr %hdr.i.i, i64 32
  store i64 %31, ptr %136, align 8, !tbaa !31
  ret ptr %payload.i.i

.preheader:                                       ; preds = %.loopexit5, %.preheader
  %137 = phi i64 [ %153, %.preheader ], [ %99, %.loopexit5 ]
  %138 = getelementptr inbounds nuw i64, ptr %2, i64 %137
  %139 = load i64, ptr %138, align 8, !tbaa !31
  %140 = getelementptr inbounds nuw i64, ptr %72, i64 %137
  store i64 %139, ptr %140, align 8, !tbaa !31
  %141 = add nuw nsw i64 %137, 1
  %142 = getelementptr inbounds nuw i64, ptr %2, i64 %141
  %143 = load i64, ptr %142, align 8, !tbaa !31
  %144 = getelementptr inbounds nuw i64, ptr %72, i64 %141
  store i64 %143, ptr %144, align 8, !tbaa !31
  %145 = add nuw nsw i64 %137, 2
  %146 = getelementptr inbounds nuw i64, ptr %2, i64 %145
  %147 = load i64, ptr %146, align 8, !tbaa !31
  %148 = getelementptr inbounds nuw i64, ptr %72, i64 %145
  store i64 %147, ptr %148, align 8, !tbaa !31
  %149 = add nuw nsw i64 %137, 3
  %150 = getelementptr inbounds nuw i64, ptr %2, i64 %149
  %151 = load i64, ptr %150, align 8, !tbaa !31
  %152 = getelementptr inbounds nuw i64, ptr %72, i64 %149
  store i64 %151, ptr %152, align 8, !tbaa !31
  %153 = add nuw nsw i64 %137, 4
  %154 = icmp eq i64 %153, %0
  br i1 %154, label %.loopexit, label %.preheader, !llvm.loop !148
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write)
declare void @llvm.assume(i1 noundef) #12

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare { i64, i1 } @llvm.umul.with.overflow.i64(i64, i64) #4

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umax.i64(i64, i64) #4

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @buchar_dynarray_dimension(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #13 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %4 = getelementptr inbounds i64, ptr %3, i64 %1
  %5 = load i64, ptr %4, align 8, !tbaa !31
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
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.138, ptr noundef nonnull @.str.2.48) #31
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.120, i64 noundef %0) #31
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.138, ptr noundef nonnull @.str.3.49) #31
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.120, i64 noundef %1) #31
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.161)
  tail call void @exit(i32 noundef 1) #33
  unreachable
}

; Function Attrs: nofree nounwind uwtable
define dso_local ptr @buchar_dynarray_addr1(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #3 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %4 = icmp sgt i64 %1, -1
  %5 = load i64, ptr %3, align 8, !tbaa !31
  %6 = icmp slt i64 %1, %5
  %7 = select i1 %4, i1 %6, i1 false
  br i1 %7, label %9, label %8

8:                                                ; preds = %2
  tail call fastcc void @buchar_dynarray_oob(i64 noundef %1, i64 noundef %5)
  unreachable

9:                                                ; preds = %2
  %10 = load ptr, ptr %0, align 8, !tbaa !92
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %12 = load i64, ptr %11, align 8, !tbaa !31
  %13 = mul i64 %12, %1
  %14 = getelementptr inbounds i8, ptr %10, i64 %13
  ret ptr %14
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local ptr @buchar_dynarray_flat_addr(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #13 {
  %3 = load ptr, ptr %0, align 8, !tbaa !92
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %5 = load i64, ptr %4, align 8, !tbaa !31
  %6 = mul i64 %5, %1
  %7 = getelementptr inbounds i8, ptr %3, i64 %6
  ret ptr %7
}

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias noundef ptr @bucle_arc_alloc(i32 noundef %0) local_unnamed_addr #20 {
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
declare dso_local i32 @memcmp(ptr noundef captures(none), ptr noundef captures(none), i64 noundef) local_unnamed_addr #21

; Function Attrs: mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define internal void @buchar_sparsearray_arc_destructor(ptr noundef readonly captures(none) %0) #22 {
  %2 = load ptr, ptr %0, align 8, !tbaa !33
  tail call void @free(ptr noundef %2)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load ptr, ptr %3, align 8, !tbaa !40
  tail call void @free(ptr noundef %4)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %6 = load ptr, ptr %5, align 8, !tbaa !26
  tail call void @free(ptr noundef %6)
  ret void
}

; Function Attrs: mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define internal void @buchar_sparsematrix_arc_destructor(ptr noundef readonly captures(none) %0) #22 {
  %2 = load ptr, ptr %0, align 8, !tbaa !34
  tail call void @free(ptr noundef %2)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load ptr, ptr %3, align 8, !tbaa !46
  tail call void @free(ptr noundef %4)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %6 = load ptr, ptr %5, align 8, !tbaa !47
  tail call void @free(ptr noundef %6)
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local nonnull ptr @buchar_sparsearray_new(i64 noundef %0, i64 noundef %1) local_unnamed_addr #10 {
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
  %27 = tail call ptr @calloc(i64 noundef %26, i64 noundef 8) #32
  %28 = icmp eq ptr %27, null
  br i1 %28, label %29, label %30

29:                                               ; preds = %25
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.80) #31
  unreachable

30:                                               ; preds = %25
  %31 = getelementptr i8, ptr %hdr.i, i64 32
  store ptr %27, ptr %31, align 8, !tbaa !26
  %32 = getelementptr i8, ptr %hdr.i, i64 40
  store i64 %0, ptr %32, align 8, !tbaa !149
  %33 = getelementptr i8, ptr %hdr.i, i64 48
  %34 = getelementptr i8, ptr %hdr.i, i64 64
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %33, i8 0, i64 16, i1 false)
  store i64 %1, ptr %34, align 8, !tbaa !150
  ret ptr %payload.i
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(write, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @buchar_sparsearray_set_extent(ptr noundef readonly captures(none) %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #23 {
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %5 = load ptr, ptr %4, align 8, !tbaa !26
  %6 = getelementptr inbounds i64, ptr %5, i64 %1
  store i64 %2, ptr %6, align 8, !tbaa !31
  ret void
}

; Function Attrs: nounwind uwtable
define dso_local void @buchar_sparsearray_add(ptr noundef captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #24 {
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %5 = load i64, ptr %4, align 8, !tbaa !149
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %7 = load i64, ptr %6, align 8, !tbaa !32
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %9 = load i64, ptr %8, align 8, !tbaa !150
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %11 = load i64, ptr %10, align 8, !tbaa !151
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
  %27 = tail call ptr @realloc(ptr noundef %17, i64 noundef %26) #34
  %28 = icmp eq ptr %27, null
  br i1 %28, label %29, label %30

29:                                               ; preds = %24
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.1.81) #31
  unreachable

30:                                               ; preds = %24
  store ptr %27, ptr %0, align 8, !tbaa !33
  %31 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %32 = load ptr, ptr %31, align 8, !tbaa !40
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
  %44 = tail call ptr @realloc(ptr noundef %32, i64 noundef %43) #34
  %45 = icmp eq ptr %44, null
  br i1 %45, label %46, label %47

46:                                               ; preds = %41
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.1.81) #31
  unreachable

47:                                               ; preds = %41
  store ptr %44, ptr %31, align 8, !tbaa !40
  store i64 %16, ptr %10, align 8, !tbaa !151
  br label %48

48:                                               ; preds = %47, %3
  %49 = load ptr, ptr %0, align 8, !tbaa !33
  %50 = mul i64 %7, %5
  %51 = getelementptr inbounds i64, ptr %49, i64 %50
  %52 = shl i64 %5, 3
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %51, ptr align 1 %1, i64 %52, i1 false)
  %53 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %54 = load ptr, ptr %53, align 8, !tbaa !40
  %55 = mul i64 %9, %7
  %56 = getelementptr inbounds i8, ptr %54, i64 %55
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %56, ptr align 1 %2, i64 %9, i1 false)
  %57 = add i64 %7, 1
  store i64 %57, ptr %6, align 8, !tbaa !32
  ret void
}

; Function Attrs: nofree nounwind uwtable
define internal fastcc nonnull ptr @buchar_sparsematrix_new(i64 noundef %0, i64 noundef %1, i64 noundef range(i64 0, 256) %2) unnamed_addr #10 {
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.82) #31
  unreachable

20:                                               ; preds = %bucle_arc_alloc.exit
  %21 = add i64 %0, 1
  %22 = icmp slt i64 %21, 0
  br i1 %22, label %23, label %24

23:                                               ; preds = %20
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.82, i64 noundef %21) #31
  unreachable

24:                                               ; preds = %20
  %25 = icmp samesign ugt i64 %21, 2305843009213693951
  br i1 %25, label %26, label %27

26:                                               ; preds = %24
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.82, i64 noundef %21) #31
  unreachable

27:                                               ; preds = %24
  %28 = tail call i64 @llvm.umax.i64(i64 %21, i64 1)
  %29 = tail call ptr @calloc(i64 noundef %28, i64 noundef 8) #32
  %30 = icmp eq ptr %29, null
  br i1 %30, label %31, label %32

31:                                               ; preds = %27
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.82) #31
  unreachable

32:                                               ; preds = %27
  store ptr %29, ptr %payload.i, align 8, !tbaa !34
  %33 = getelementptr i8, ptr %hdr.i, i64 24
  %34 = getelementptr i8, ptr %hdr.i, i64 40
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %33, i8 0, i64 16, i1 false)
  store i64 %0, ptr %34, align 8, !tbaa !116
  %35 = getelementptr i8, ptr %hdr.i, i64 48
  store i64 %1, ptr %35, align 8, !tbaa !117
  %36 = getelementptr i8, ptr %hdr.i, i64 56
  store i64 0, ptr %36, align 8, !tbaa !48
  %37 = getelementptr i8, ptr %hdr.i, i64 64
  store i64 %2, ptr %37, align 8, !tbaa !115
  ret ptr %payload.i
}

; Function Attrs: nofree nounwind uwtable
define dso_local nonnull ptr @buchar_sparsematrix_adopt(ptr noundef %0, ptr noundef %1, ptr noundef %2, i64 noundef %3, i64 noundef %4, i64 noundef %5, i64 noundef %6) local_unnamed_addr #10 {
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.82) #31
  unreachable

24:                                               ; preds = %bucle_arc_alloc.exit
  store ptr %0, ptr %payload.i, align 8, !tbaa !34
  %25 = getelementptr i8, ptr %hdr.i, i64 24
  store ptr %1, ptr %25, align 8, !tbaa !46
  %26 = getelementptr i8, ptr %hdr.i, i64 32
  store ptr %2, ptr %26, align 8, !tbaa !47
  %27 = getelementptr i8, ptr %hdr.i, i64 40
  store i64 %3, ptr %27, align 8, !tbaa !116
  %28 = getelementptr i8, ptr %hdr.i, i64 48
  store i64 %4, ptr %28, align 8, !tbaa !117
  %29 = getelementptr i8, ptr %hdr.i, i64 56
  store i64 %5, ptr %29, align 8, !tbaa !48
  %30 = getelementptr i8, ptr %hdr.i, i64 64
  store i64 %6, ptr %30, align 8, !tbaa !115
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
  %31 = icmp slt i64 %30, 0
  br i1 %31, label %40, label %32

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
  br i1 %47, label %.thread, label %.preheader32, !llvm.loop !152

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
  br i1 %63, label %.loopexit31, label %54, !llvm.loop !153

.loopexit31:                                      ; preds = %54, %48
  %64 = icmp slt i64 %13, 0
  br i1 %64, label %.thread26, label %65

.thread26:                                        ; preds = %20, %.loopexit31
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.82, i64 noundef %13) #31
  unreachable

65:                                               ; preds = %.loopexit31
  %66 = icmp samesign ugt i64 %13, 2305843009213693951
  br i1 %66, label %67, label %68

67:                                               ; preds = %65
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.82, i64 noundef %13) #31
  unreachable

68:                                               ; preds = %65
  %69 = tail call ptr @calloc(i64 noundef %13, i64 noundef 8) #32
  %70 = icmp eq ptr %69, null
  br i1 %70, label %71, label %72

71:                                               ; preds = %68
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.82) #31
  unreachable

72:                                               ; preds = %68
  %73 = icmp eq i64 %11, 0
  br i1 %73, label %78, label %74

74:                                               ; preds = %72
  %75 = tail call { i64, i1 } @llvm.umul.with.overflow.i64(i64 %11, i64 %13)
  %76 = extractvalue { i64, i1 } %75, 1
  br i1 %76, label %77, label %78

77:                                               ; preds = %74
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.82, i64 noundef %13) #31
  unreachable

78:                                               ; preds = %74, %72
  %79 = tail call i64 @llvm.umax.i64(i64 %11, i64 1)
  %80 = tail call ptr @calloc(i64 noundef %13, i64 noundef %79) #32
  %81 = icmp eq ptr %80, null
  br i1 %81, label %82, label %83

82:                                               ; preds = %78
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.82) #31
  unreachable

83:                                               ; preds = %78
  %84 = add nuw i64 %1, 1
  %85 = icmp slt i64 %84, 0
  br i1 %85, label %86, label %87

86:                                               ; preds = %83
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.82, i64 noundef %84) #31
  unreachable

87:                                               ; preds = %83
  %88 = icmp samesign ugt i64 %1, 2305843009213693950
  br i1 %88, label %89, label %90

89:                                               ; preds = %87
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.82, i64 noundef %84) #31
  unreachable

90:                                               ; preds = %87
  %91 = tail call ptr @calloc(i64 noundef %84, i64 noundef 8) #32
  %92 = icmp eq ptr %91, null
  br i1 %92, label %93, label %94

93:                                               ; preds = %90
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.82) #31
  unreachable

94:                                               ; preds = %90
  %95 = shl nuw i64 %84, 3
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(1) %91, ptr noundef nonnull align 1 dereferenceable(1) %18, i64 %95, i1 false)
  %96 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %97 = load ptr, ptr %96, align 8, !tbaa !40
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
  br i1 %123, label %48, label %106, !llvm.loop !154

124:                                              ; preds = %203
  %125 = tail call ptr @calloc(i64 noundef %84, i64 noundef 8) #32
  %126 = icmp eq ptr %125, null
  br i1 %126, label %127, label %128

127:                                              ; preds = %124
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.82) #31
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
  %146 = load i8, ptr %143, align 1, !noalias !155
  %147 = zext i8 %146 to i64
  br label %156

148:                                              ; preds = %144
  %149 = load i16, ptr %143, align 1, !noalias !155
  %150 = zext i16 %149 to i64
  br label %156

151:                                              ; preds = %144
  %152 = load i32, ptr %143, align 1, !noalias !155
  %153 = zext i32 %152 to i64
  br label %156

154:                                              ; preds = %144
  %155 = load i64, ptr %143, align 1, !noalias !155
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
  %165 = load double, ptr %143, align 1, !noalias !155
  br i1 %99, label %166, label %178

166:                                              ; preds = %164
  %167 = getelementptr inbounds nuw i8, ptr %143, i64 8
  %168 = load double, ptr %167, align 1, !noalias !155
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
  br i1 %205, label %124, label %131, !llvm.loop !158

.loopexit27:                                      ; preds = %494, %.loopexit29
  %206 = phi i64 [ %216, %.loopexit29 ], [ %495, %494 ]
  %207 = icmp eq i64 %217, %1
  br i1 %207, label %208, label %213, !llvm.loop !159

208:                                              ; preds = %.loopexit27
  %209 = getelementptr inbounds nuw i64, ptr %125, i64 %1
  store i64 %206, ptr %209, align 8, !tbaa !31
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(1) %18, ptr noundef nonnull align 1 dereferenceable(1) %125, i64 %95, i1 false)
  tail call void @free(ptr noundef %125)
  tail call void @free(ptr noundef %91)
  %210 = getelementptr inbounds nuw i8, ptr %14, i64 8
  store ptr %69, ptr %210, align 8, !tbaa !46
  %211 = getelementptr inbounds nuw i8, ptr %14, i64 16
  store ptr %80, ptr %211, align 8, !tbaa !47
  %212 = getelementptr inbounds nuw i8, ptr %14, i64 40
  store i64 %206, ptr %212, align 8, !tbaa !48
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
  %239 = load i8, ptr %236, align 1, !noalias !160
  %240 = zext i8 %239 to i64
  br label %249

241:                                              ; preds = %237
  %242 = load i16, ptr %236, align 1, !noalias !160
  %243 = zext i16 %242 to i64
  br label %249

244:                                              ; preds = %237
  %245 = load i32, ptr %236, align 1, !noalias !160
  %246 = zext i32 %245 to i64
  br label %249

247:                                              ; preds = %237
  %248 = load i64, ptr %236, align 1, !noalias !160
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
  %258 = load i64, ptr %236, align 1, !noalias !160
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
  %264 = load i8, ptr %262, align 1, !noalias !163
  %265 = zext i8 %264 to i64
  br label %274

266:                                              ; preds = %259
  %267 = load i16, ptr %262, align 1, !noalias !163
  %268 = zext i16 %267 to i64
  br label %274

269:                                              ; preds = %259
  %270 = load i32, ptr %262, align 1, !noalias !163
  %271 = zext i32 %270 to i64
  br label %274

272:                                              ; preds = %259
  %273 = load i64, ptr %262, align 1, !noalias !163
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
  %297 = load i64, ptr %296, align 1, !noalias !163
  store i64 %297, ptr %236, align 1
  store i64 %258, ptr %296, align 1
  br label %305

298:                                              ; preds = %257
  %299 = getelementptr inbounds nuw i8, ptr %236, i64 8
  %300 = load i64, ptr %299, align 1, !noalias !160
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
  br i1 %306, label %227, label %.loopexit, !llvm.loop !166

.loopexit:                                        ; preds = %227, %305, %.preheader30
  %307 = add nsw i64 %222, 1
  %308 = icmp eq i64 %307, %219
  br i1 %308, label %.preheader28, label %.preheader30, !llvm.loop !167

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
  %319 = load i8, ptr %316, align 1, !noalias !168
  %320 = zext i8 %319 to i64
  br label %329

321:                                              ; preds = %317
  %322 = load i16, ptr %316, align 1, !noalias !168
  %323 = zext i16 %322 to i64
  br label %329

324:                                              ; preds = %317
  %325 = load i32, ptr %316, align 1, !noalias !168
  %326 = zext i32 %325 to i64
  br label %329

327:                                              ; preds = %317
  %328 = load i64, ptr %316, align 1, !noalias !168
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
  %338 = load double, ptr %316, align 1, !noalias !168
  br i1 %100, label %339, label %342

339:                                              ; preds = %337
  %340 = getelementptr inbounds nuw i8, ptr %316, i64 8
  %341 = load double, ptr %340, align 1, !noalias !168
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
  %357 = load i8, ptr %354, align 1, !noalias !171
  %358 = zext i8 %357 to i64
  br label %367

359:                                              ; preds = %355
  %360 = load i16, ptr %354, align 1, !noalias !171
  %361 = zext i16 %360 to i64
  br label %367

362:                                              ; preds = %355
  %363 = load i32, ptr %354, align 1, !noalias !171
  %364 = zext i32 %363 to i64
  br label %367

365:                                              ; preds = %355
  %366 = load i64, ptr %354, align 1, !noalias !171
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
  %376 = load double, ptr %354, align 1, !noalias !171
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
  %402 = load double, ptr %401, align 1, !noalias !171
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
  br i1 %428, label %.loopexit29, label %.preheader28, !llvm.loop !174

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
  %435 = load i8, ptr %432, align 1, !noalias !175
  %436 = zext i8 %435 to i64
  br label %445

437:                                              ; preds = %433
  %438 = load i16, ptr %432, align 1, !noalias !175
  %439 = zext i16 %438 to i64
  br label %445

440:                                              ; preds = %433
  %441 = load i32, ptr %432, align 1, !noalias !175
  %442 = zext i32 %441 to i64
  br label %445

443:                                              ; preds = %433
  %444 = load i64, ptr %432, align 1, !noalias !175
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
  %454 = load double, ptr %432, align 1, !noalias !175
  br i1 %100, label %455, label %464

455:                                              ; preds = %453
  %456 = getelementptr inbounds nuw i8, ptr %432, i64 8
  %457 = load double, ptr %456, align 1, !noalias !175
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
  br i1 %497, label %.loopexit27, label %.preheader, !llvm.loop !178

498:                                              ; preds = %5, %208
  ret ptr %14
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_sparsematrix_get(ptr noundef readonly captures(none) %0, i64 noundef %1, i64 noundef %2, ptr noundef writeonly captures(none) %3) local_unnamed_addr #3 {
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %6 = load i64, ptr %5, align 8, !tbaa !115
  %7 = icmp slt i64 %1, 0
  br i1 %7, label %18, label %8

8:                                                ; preds = %4
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %10 = load i64, ptr %9, align 8, !tbaa !116
  %11 = icmp sge i64 %1, %10
  %12 = icmp slt i64 %2, 0
  %13 = or i1 %12, %11
  br i1 %13, label %18, label %14

14:                                               ; preds = %8
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %16 = load i64, ptr %15, align 8, !tbaa !117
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
  %34 = load ptr, ptr %25, align 8, !tbaa !46
  %35 = getelementptr inbounds i64, ptr %34, i64 %33
  %36 = load i64, ptr %35, align 8, !tbaa !31
  %37 = icmp eq i64 %36, %2
  %38 = icmp slt i64 %36, %2
  %39 = add i64 %33, 1
  %40 = select i1 %38, i64 %27, i64 %33
  %41 = select i1 %38, i64 %39, i64 %28
  br i1 %37, label %42, label %26, !llvm.loop !118

42:                                               ; preds = %30
  %43 = icmp sgt i64 %33, -1
  br i1 %43, label %44, label %.loopexit

44:                                               ; preds = %42
  %45 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %46 = load ptr, ptr %45, align 8, !tbaa !47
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
  store <2 x double> %21, ptr %23, align 8, !tbaa !98
  %24 = icmp eq i64 %17, %9
  br i1 %24, label %.loopexit4, label %14, !llvm.loop !101

.preheader:                                       ; preds = %14, %56
  %25 = phi i64 [ %70, %56 ], [ %15, %14 ]
  %26 = phi <2 x double> [ %69, %56 ], [ zeroinitializer, %14 ]
  switch i64 %5, label %34 [
    i64 2, label %27
    i64 1, label %30
  ]

27:                                               ; preds = %.preheader
  %28 = getelementptr inbounds { double, double }, ptr %4, i64 %25
  %29 = load <2 x double>, ptr %28, align 8, !tbaa !98
  br label %39

30:                                               ; preds = %.preheader
  %31 = getelementptr inbounds double, ptr %4, i64 %25
  %32 = load double, ptr %31, align 8, !tbaa !98, !noalias !179
  %33 = insertelement <2 x double> <double poison, double 0.000000e+00>, double %32, i64 0
  br label %39

34:                                               ; preds = %.preheader
  %35 = getelementptr inbounds i64, ptr %4, i64 %25
  %36 = load i64, ptr %35, align 8, !tbaa !31, !noalias !179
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
  %46 = load double, ptr %45, align 8, !tbaa !98
  %47 = getelementptr inbounds nuw i8, ptr %45, i64 8
  %48 = load double, ptr %47, align 8, !tbaa !98
  br label %56

49:                                               ; preds = %39
  %50 = getelementptr inbounds double, ptr %6, i64 %43
  %51 = load double, ptr %50, align 8, !tbaa !98, !noalias !182
  br label %56

52:                                               ; preds = %39
  %53 = getelementptr inbounds i64, ptr %6, i64 %43
  %54 = load i64, ptr %53, align 8, !tbaa !31, !noalias !182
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
  br i1 %71, label %.loopexit, label %.preheader, !llvm.loop !105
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
  br i1 %30, label %.loopexit6, label %23, !llvm.loop !185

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
  br i1 %58, label %18, label %32, !llvm.loop !138

.loopexit:                                        ; preds = %98, %74
  %59 = icmp eq i64 %78, %9
  br i1 %59, label %.loopexit5, label %.preheader, !llvm.loop !139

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
  %64 = load <2 x double>, ptr %63, align 8, !tbaa !98
  br label %74

65:                                               ; preds = %.preheader
  %66 = getelementptr inbounds double, ptr %6, i64 %61
  %67 = load double, ptr %66, align 8, !tbaa !98, !noalias !186
  %68 = insertelement <2 x double> <double poison, double 0.000000e+00>, double %67, i64 0
  br label %74

69:                                               ; preds = %.preheader
  %70 = getelementptr inbounds i64, ptr %6, i64 %61
  %71 = load i64, ptr %70, align 8, !tbaa !31, !noalias !186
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
  %88 = load double, ptr %87, align 8, !tbaa !98
  %89 = getelementptr inbounds nuw i8, ptr %87, i64 8
  %90 = load double, ptr %89, align 8, !tbaa !98
  br label %98

91:                                               ; preds = %84
  %92 = getelementptr inbounds double, ptr %4, i64 %85
  %93 = load double, ptr %92, align 8, !tbaa !98, !noalias !189
  br label %98

94:                                               ; preds = %84
  %95 = getelementptr inbounds i64, ptr %4, i64 %85
  %96 = load i64, ptr %95, align 8, !tbaa !31, !noalias !189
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
  %114 = load <2 x double>, ptr %104, align 8, !tbaa !98
  %115 = fadd <2 x double> %114, %113
  store <2 x double> %115, ptr %104, align 8, !tbaa !98
  %116 = add nsw i64 %85, 1
  %117 = icmp eq i64 %116, %80
  br i1 %117, label %.loopexit, label %84, !llvm.loop !143
}

; Function Attrs: nounwind memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local void @buchar_linalg_sptranspose_c128(ptr dead_on_unwind noalias writable writeonly sret({ i32, i64 }) align 8 captures(none) %0, ptr noalias noundef writeonly captures(none) initializes((0, 8)) %1, ptr noalias noundef writeonly captures(none) initializes((0, 8)) %2, ptr noalias noundef writeonly captures(none) initializes((0, 8)) %3, ptr noalias noundef writeonly captures(none) initializes((0, 8)) %4, ptr noalias noundef readonly captures(none) %5, ptr noalias noundef readonly captures(none) %6, ptr noundef readonly captures(none) %7, i64 noundef %8, i64 noundef %9, i64 noundef %10) local_unnamed_addr #26 {
  %12 = alloca %struct.bucle_rt_workspace, align 8
  tail call void @llvm.experimental.noalias.scope.decl(metadata !192)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !195)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !197)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !199)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !201)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !203)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !205)
  store ptr null, ptr %1, align 8, !tbaa !207, !alias.scope !195, !noalias !208
  store ptr null, ptr %2, align 8, !tbaa !207, !alias.scope !197, !noalias !210
  store ptr null, ptr %3, align 8, !tbaa !92, !alias.scope !199, !noalias !211
  store i64 0, ptr %4, align 8, !tbaa !31, !alias.scope !201, !noalias !212
  %13 = getelementptr inbounds i64, ptr %5, i64 %8
  %14 = load i64, ptr %13, align 8, !tbaa !31, !alias.scope !203, !noalias !213
  call void @llvm.lifetime.start.p0(ptr nonnull %12) #31, !noalias !214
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
  store ptr %20, ptr %23, align 8, !tbaa !215, !noalias !214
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
  store ptr %28, ptr %31, align 8, !tbaa !215, !noalias !214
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
  store ptr %36, ptr %39, align 8, !tbaa !215, !noalias !214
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
  %51 = load ptr, ptr %50, align 8, !tbaa !215, !noalias !217
  tail call void @free(ptr noundef %51), !noalias !217
  %52 = add nuw nsw i64 %49, 1
  %53 = icmp eq i64 %52, %47
  br i1 %53, label %sparse_transpose_impl.exit.thread, label %48, !llvm.loop !220

54:                                               ; preds = %41
  %55 = add nuw i64 %42, 8
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(1) %20, i8 0, i64 %55, i1 false), !tbaa !31, !noalias !214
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
  %71 = load i64, ptr %70, align 8, !tbaa !31, !alias.scope !205, !noalias !221
  %72 = getelementptr i64, ptr %20, i64 %71
  %73 = getelementptr i8, ptr %72, i64 8
  %74 = load i64, ptr %73, align 8, !tbaa !31, !noalias !214
  %75 = add i64 %74, 1
  store i64 %75, ptr %73, align 8, !tbaa !31, !noalias !214
  %76 = add nuw nsw i64 %68, 1
  %77 = add nuw nsw i64 %69, 1
  %78 = icmp eq i64 %77, %58
  br i1 %78, label %.loopexit13.i, label %67, !llvm.loop !222

.loopexit13.i:                                    ; preds = %67, %62, %54
  %79 = icmp eq i64 %9, 0
  br i1 %79, label %184, label %80

80:                                               ; preds = %.loopexit13.i
  %81 = load i64, ptr %20, align 8, !tbaa !31, !noalias !214
  %82 = and i64 %9, 7
  %83 = icmp samesign ult i64 %9, 8
  br i1 %83, label %140, label %84

84:                                               ; preds = %80
  %85 = and i64 %9, 9223372036854775800
  br label %154

86:                                               ; preds = %86, %60
  %87 = phi i64 [ 0, %60 ], [ %136, %86 ]
  %88 = getelementptr inbounds nuw i64, ptr %6, i64 %87
  %89 = load i64, ptr %88, align 8, !tbaa !31, !alias.scope !205, !noalias !221
  %90 = getelementptr i64, ptr %20, i64 %89
  %91 = getelementptr i8, ptr %90, i64 8
  %92 = load i64, ptr %91, align 8, !tbaa !31, !noalias !214
  %93 = add i64 %92, 1
  store i64 %93, ptr %91, align 8, !tbaa !31, !noalias !214
  %94 = getelementptr inbounds nuw i8, ptr %88, i64 8
  %95 = load i64, ptr %94, align 8, !tbaa !31, !alias.scope !205, !noalias !221
  %96 = getelementptr i64, ptr %20, i64 %95
  %97 = getelementptr i8, ptr %96, i64 8
  %98 = load i64, ptr %97, align 8, !tbaa !31, !noalias !214
  %99 = add i64 %98, 1
  store i64 %99, ptr %97, align 8, !tbaa !31, !noalias !214
  %100 = getelementptr inbounds nuw i8, ptr %88, i64 16
  %101 = load i64, ptr %100, align 8, !tbaa !31, !alias.scope !205, !noalias !221
  %102 = getelementptr i64, ptr %20, i64 %101
  %103 = getelementptr i8, ptr %102, i64 8
  %104 = load i64, ptr %103, align 8, !tbaa !31, !noalias !214
  %105 = add i64 %104, 1
  store i64 %105, ptr %103, align 8, !tbaa !31, !noalias !214
  %106 = getelementptr inbounds nuw i8, ptr %88, i64 24
  %107 = load i64, ptr %106, align 8, !tbaa !31, !alias.scope !205, !noalias !221
  %108 = getelementptr i64, ptr %20, i64 %107
  %109 = getelementptr i8, ptr %108, i64 8
  %110 = load i64, ptr %109, align 8, !tbaa !31, !noalias !214
  %111 = add i64 %110, 1
  store i64 %111, ptr %109, align 8, !tbaa !31, !noalias !214
  %112 = getelementptr inbounds nuw i8, ptr %88, i64 32
  %113 = load i64, ptr %112, align 8, !tbaa !31, !alias.scope !205, !noalias !221
  %114 = getelementptr i64, ptr %20, i64 %113
  %115 = getelementptr i8, ptr %114, i64 8
  %116 = load i64, ptr %115, align 8, !tbaa !31, !noalias !214
  %117 = add i64 %116, 1
  store i64 %117, ptr %115, align 8, !tbaa !31, !noalias !214
  %118 = getelementptr inbounds nuw i8, ptr %88, i64 40
  %119 = load i64, ptr %118, align 8, !tbaa !31, !alias.scope !205, !noalias !221
  %120 = getelementptr i64, ptr %20, i64 %119
  %121 = getelementptr i8, ptr %120, i64 8
  %122 = load i64, ptr %121, align 8, !tbaa !31, !noalias !214
  %123 = add i64 %122, 1
  store i64 %123, ptr %121, align 8, !tbaa !31, !noalias !214
  %124 = getelementptr inbounds nuw i8, ptr %88, i64 48
  %125 = load i64, ptr %124, align 8, !tbaa !31, !alias.scope !205, !noalias !221
  %126 = getelementptr i64, ptr %20, i64 %125
  %127 = getelementptr i8, ptr %126, i64 8
  %128 = load i64, ptr %127, align 8, !tbaa !31, !noalias !214
  %129 = add i64 %128, 1
  store i64 %129, ptr %127, align 8, !tbaa !31, !noalias !214
  %130 = getelementptr inbounds nuw i8, ptr %88, i64 56
  %131 = load i64, ptr %130, align 8, !tbaa !31, !alias.scope !205, !noalias !221
  %132 = getelementptr i64, ptr %20, i64 %131
  %133 = getelementptr i8, ptr %132, i64 8
  %134 = load i64, ptr %133, align 8, !tbaa !31, !noalias !214
  %135 = add i64 %134, 1
  store i64 %135, ptr %133, align 8, !tbaa !31, !noalias !214
  %136 = add nuw nsw i64 %87, 8
  %137 = icmp eq i64 %136, %61
  br i1 %137, label %62, label %86, !llvm.loop !223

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
  %150 = load i64, ptr %149, align 8, !tbaa !31, !noalias !214
  %151 = add i64 %150, %145
  store i64 %151, ptr %149, align 8, !tbaa !31, !noalias !214
  %152 = add nuw nsw i64 %147, 1
  %153 = icmp eq i64 %152, %82
  br i1 %153, label %.loopexit12.i, label %144, !llvm.loop !224

.loopexit12.i:                                    ; preds = %144, %138
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(1) %44, ptr noundef nonnull align 8 dereferenceable(1) %20, i64 %42, i1 false), !tbaa !31, !noalias !214
  br label %184

154:                                              ; preds = %154, %84
  %155 = phi i64 [ %81, %84 ], [ %182, %154 ]
  %156 = phi i64 [ 0, %84 ], [ %179, %154 ]
  %157 = getelementptr inbounds nuw i64, ptr %20, i64 %156
  %158 = getelementptr inbounds nuw i8, ptr %157, i64 8
  %159 = load i64, ptr %158, align 8, !tbaa !31, !noalias !214
  %160 = add i64 %159, %155
  store i64 %160, ptr %158, align 8, !tbaa !31, !noalias !214
  %161 = getelementptr inbounds nuw i8, ptr %157, i64 16
  %162 = load i64, ptr %161, align 8, !tbaa !31, !noalias !214
  %163 = add i64 %162, %160
  store i64 %163, ptr %161, align 8, !tbaa !31, !noalias !214
  %164 = getelementptr inbounds nuw i8, ptr %157, i64 24
  %165 = load i64, ptr %164, align 8, !tbaa !31, !noalias !214
  %166 = add i64 %165, %163
  store i64 %166, ptr %164, align 8, !tbaa !31, !noalias !214
  %167 = getelementptr inbounds nuw i8, ptr %157, i64 32
  %168 = load i64, ptr %167, align 8, !tbaa !31, !noalias !214
  %169 = add i64 %168, %166
  store i64 %169, ptr %167, align 8, !tbaa !31, !noalias !214
  %170 = getelementptr inbounds nuw i8, ptr %157, i64 40
  %171 = load i64, ptr %170, align 8, !tbaa !31, !noalias !214
  %172 = add i64 %171, %169
  store i64 %172, ptr %170, align 8, !tbaa !31, !noalias !214
  %173 = getelementptr inbounds nuw i8, ptr %157, i64 48
  %174 = load i64, ptr %173, align 8, !tbaa !31, !noalias !214
  %175 = add i64 %174, %172
  store i64 %175, ptr %173, align 8, !tbaa !31, !noalias !214
  %176 = getelementptr inbounds nuw i8, ptr %157, i64 56
  %177 = load i64, ptr %176, align 8, !tbaa !31, !noalias !214
  %178 = add i64 %177, %175
  store i64 %178, ptr %176, align 8, !tbaa !31, !noalias !214
  %179 = add nuw nsw i64 %156, 8
  %180 = getelementptr inbounds nuw i64, ptr %20, i64 %179
  %181 = load i64, ptr %180, align 8, !tbaa !31, !noalias !214
  %182 = add i64 %181, %178
  store i64 %182, ptr %180, align 8, !tbaa !31, !noalias !214
  %183 = icmp eq i64 %179, %85
  br i1 %183, label %138, label %154, !llvm.loop !225

184:                                              ; preds = %.loopexit12.i, %.loopexit13.i
  %185 = icmp sgt i64 %8, 0
  br i1 %185, label %186, label %sparse_transpose_impl.exit

186:                                              ; preds = %184
  %187 = load i64, ptr %5, align 8, !tbaa !31, !alias.scope !203, !noalias !213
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
  %198 = load i64, ptr %197, align 8, !tbaa !31, !alias.scope !205, !noalias !221
  %199 = getelementptr inbounds i64, ptr %44, i64 %198
  %200 = load i64, ptr %199, align 8, !tbaa !31, !noalias !214
  %201 = add i64 %200, 1
  store i64 %201, ptr %199, align 8, !tbaa !31, !noalias !214
  %202 = getelementptr inbounds i64, ptr %28, i64 %200
  store i64 %209, ptr %202, align 8, !tbaa !31, !noalias !214
  %203 = shl i64 %200, 4
  %204 = getelementptr i8, ptr %36, i64 %203
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %204, ptr noundef nonnull readonly align 1 dereferenceable(16) %196, i64 16, i1 false), !tbaa !226, !noalias !227
  br label %205

205:                                              ; preds = %207, %190, %188
  %206 = icmp eq i64 %210, %8
  br i1 %206, label %sparse_transpose_impl.exit, label %207, !llvm.loop !228

207:                                              ; preds = %205, %186
  %208 = phi i64 [ %212, %205 ], [ %187, %186 ]
  %209 = phi i64 [ %210, %205 ], [ 0, %186 ]
  %210 = add nuw nsw i64 %209, 1
  %211 = getelementptr inbounds nuw i64, ptr %5, i64 %210
  %212 = load i64, ptr %211, align 8, !tbaa !31, !alias.scope !203, !noalias !213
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
  %228 = load i64, ptr %227, align 8, !tbaa !31, !alias.scope !205, !noalias !221
  %229 = getelementptr inbounds i64, ptr %44, i64 %228
  %230 = load i64, ptr %229, align 8, !tbaa !31, !noalias !214
  %231 = add i64 %230, 1
  store i64 %231, ptr %229, align 8, !tbaa !31, !noalias !214
  %232 = getelementptr inbounds i64, ptr %28, i64 %230
  store i64 %209, ptr %232, align 8, !tbaa !31, !noalias !214
  %233 = shl i64 %230, 4
  %234 = getelementptr i8, ptr %36, i64 %233
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %234, ptr noundef nonnull readonly align 1 dereferenceable(16) %226, i64 16, i1 false), !tbaa !226, !noalias !227
  %235 = add i64 %222, %216
  %236 = shl i64 %235, 4
  %237 = getelementptr i8, ptr %7, i64 %236
  %238 = getelementptr i8, ptr %227, i64 8
  %239 = load i64, ptr %238, align 8, !tbaa !31, !alias.scope !205, !noalias !221
  %240 = getelementptr inbounds i64, ptr %44, i64 %239
  %241 = load i64, ptr %240, align 8, !tbaa !31, !noalias !214
  %242 = add i64 %241, 1
  store i64 %242, ptr %240, align 8, !tbaa !31, !noalias !214
  %243 = getelementptr inbounds i64, ptr %28, i64 %241
  store i64 %209, ptr %243, align 8, !tbaa !31, !noalias !214
  %244 = shl i64 %241, 4
  %245 = getelementptr i8, ptr %36, i64 %244
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %245, ptr noundef nonnull readonly align 1 dereferenceable(16) %237, i64 16, i1 false), !tbaa !226, !noalias !227
  %246 = add nsw i64 %223, 2
  %247 = add i64 %222, 2
  %248 = icmp eq i64 %247, %220
  br i1 %248, label %188, label %221, !llvm.loop !229

sparse_transpose_impl.exit.thread:                ; preds = %48, %11, %17
  store i32 1, ptr %0, align 8, !tbaa !17, !alias.scope !192, !noalias !230
  %249 = getelementptr inbounds nuw i8, ptr %0, i64 8
  store i64 0, ptr %249, align 8, !tbaa !31, !alias.scope !192, !noalias !230
  call void @llvm.lifetime.end.p0(ptr nonnull %12) #31, !noalias !214
  br label %.loopexit

sparse_transpose_impl.exit:                       ; preds = %205, %184
  tail call void @free(ptr noundef %44), !noalias !214
  store ptr %20, ptr %1, align 8, !tbaa !207, !alias.scope !195, !noalias !208
  store ptr %28, ptr %2, align 8, !tbaa !207, !alias.scope !197, !noalias !210
  store ptr %36, ptr %3, align 8, !tbaa !92, !alias.scope !199, !noalias !211
  store i64 %14, ptr %4, align 8, !tbaa !31, !alias.scope !201, !noalias !212
  store i32 0, ptr %0, align 8, !tbaa !17, !alias.scope !192, !noalias !230
  %250 = getelementptr inbounds nuw i8, ptr %0, i64 8
  store i64 -1, ptr %250, align 8, !tbaa !31, !alias.scope !192, !noalias !230
  call void @llvm.lifetime.end.p0(ptr nonnull %12) #31, !noalias !214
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
declare void @llvm.experimental.noalias.scope.decl(metadata) #27

; Function Attrs: nounwind memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local void @buchar_linalg_spadd_c128(ptr dead_on_unwind noalias writable writeonly sret({ i32, i64 }) align 8 captures(none) %0, ptr noalias noundef writeonly captures(none) initializes((0, 8)) %1, ptr noalias noundef writeonly captures(none) initializes((0, 8)) %2, ptr noalias noundef writeonly captures(none) initializes((0, 8)) %3, ptr noalias noundef writeonly captures(none) initializes((0, 8)) %4, ptr noalias noundef readonly captures(none) %5, ptr noalias noundef readonly captures(none) %6, ptr noundef readonly captures(none) %7, i64 noundef %8, ptr noalias noundef readonly captures(none) %9, ptr noalias noundef readonly captures(none) %10, ptr noundef readonly captures(none) %11, i64 noundef %12, double noundef %13, i64 noundef %14) local_unnamed_addr #26 {
  %16 = alloca %struct.bucle_rt_workspace, align 8
  store ptr null, ptr %1, align 8, !tbaa !207
  store ptr null, ptr %2, align 8, !tbaa !207
  store ptr null, ptr %3, align 8, !tbaa !92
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
  store ptr %27, ptr %30, align 8, !tbaa !215
  %31 = icmp ult i64 %21, 2305843009213693952
  br i1 %31, label %32, label %51

32:                                               ; preds = %29
  %33 = shl nuw i64 %21, 3
  %34 = tail call i64 @llvm.umax.i64(i64 %33, i64 1)
  %35 = tail call ptr @malloc(i64 noundef %34) #35
  %36 = icmp eq ptr %35, null
  br i1 %36, label %51, label %37

37:                                               ; preds = %32
  %38 = getelementptr inbounds nuw i8, ptr %16, i64 24
  store ptr %35, ptr %38, align 8, !tbaa !215
  %39 = icmp samesign ugt i64 %21, 1152921504606846975
  br i1 %39, label %51, label %40

40:                                               ; preds = %37
  %41 = shl nuw i64 %21, 4
  %42 = tail call i64 @llvm.umax.i64(i64 %41, i64 1)
  %43 = tail call ptr @malloc(i64 noundef %42) #35
  %44 = icmp eq ptr %43, null
  br i1 %44, label %51, label %45

45:                                               ; preds = %40
  %46 = icmp sgt i64 %14, 0
  br i1 %46, label %47, label %.loopexit27

47:                                               ; preds = %45
  %48 = load i64, ptr %5, align 8, !tbaa !31
  %49 = load i64, ptr %9, align 8, !tbaa !31
  %50 = fmul double %13, 0.000000e+00
  br label %63

51:                                               ; preds = %40, %37, %32, %29
  %52 = phi i64 [ 2, %40 ], [ 1, %29 ], [ 1, %32 ], [ 2, %37 ]
  br label %53

53:                                               ; preds = %51, %53
  %54 = phi i64 [ 0, %51 ], [ %57, %53 ]
  %55 = getelementptr inbounds nuw %struct.bucle_rt_ws_block, ptr %30, i64 %54
  %56 = load ptr, ptr %55, align 8, !tbaa !215, !noalias !237
  tail call void @free(ptr noundef %56), !noalias !237
  %57 = add nuw nsw i64 %54, 1
  %58 = icmp eq i64 %57, %52
  br i1 %58, label %.loopexit, label %53, !llvm.loop !220

.loopexit22:                                      ; preds = %320, %250, %.loopexit24
  %59 = phi i64 [ %219, %.loopexit24 ], [ %251, %250 ], [ %325, %320 ]
  %60 = icmp eq i64 %69, %14
  br i1 %60, label %.loopexit27, label %63, !llvm.loop !240

.loopexit27:                                      ; preds = %.loopexit22, %45
  %61 = phi i64 [ 0, %45 ], [ %59, %.loopexit22 ]
  %62 = getelementptr inbounds i64, ptr %27, i64 %14
  store i64 %61, ptr %62, align 8, !tbaa !31
  store ptr %27, ptr %1, align 8, !tbaa !207
  store ptr %35, ptr %2, align 8, !tbaa !207
  store ptr %43, ptr %3, align 8, !tbaa !92
  store i64 %61, ptr %4, align 8, !tbaa !31
  br label %.loopexit

63:                                               ; preds = %47, %.loopexit22
  %64 = phi i64 [ %73, %.loopexit22 ], [ %49, %47 ]
  %65 = phi i64 [ %71, %.loopexit22 ], [ %48, %47 ]
  %66 = phi i64 [ %59, %.loopexit22 ], [ 0, %47 ]
  %67 = phi i64 [ %69, %.loopexit22 ], [ 0, %47 ]
  %68 = getelementptr inbounds nuw i64, ptr %27, i64 %67
  store i64 %66, ptr %68, align 8, !tbaa !31
  %69 = add nuw nsw i64 %67, 1
  %70 = getelementptr inbounds nuw i64, ptr %5, i64 %69
  %71 = load i64, ptr %70, align 8, !tbaa !31
  %72 = getelementptr inbounds nuw i64, ptr %9, i64 %69
  %73 = load i64, ptr %72, align 8, !tbaa !31
  %74 = icmp slt i64 %65, %71
  %75 = icmp slt i64 %64, %73
  %76 = select i1 %74, i1 %75, i1 false
  br i1 %76, label %.preheader25, label %.loopexit26

.loopexit26:                                      ; preds = %212, %63
  %77 = phi i64 [ %65, %63 ], [ %213, %212 ]
  %78 = phi i64 [ %64, %63 ], [ %214, %212 ]
  %79 = phi i64 [ %66, %63 ], [ %215, %212 ]
  %80 = icmp slt i64 %77, %71
  br i1 %80, label %81, label %.loopexit24

81:                                               ; preds = %.loopexit26
  %82 = shl i64 %79, 3
  %83 = getelementptr i8, ptr %35, i64 %82
  %84 = shl i64 %77, 3
  %85 = getelementptr i8, ptr %6, i64 %84
  %86 = sub i64 %71, %77
  %87 = shl i64 %86, 3
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 8 %83, ptr align 8 %85, i64 %87, i1 false), !tbaa !31
  %88 = add nsw i64 %77, 1
  %89 = and i64 %86, 1
  %90 = icmp eq i64 %89, 0
  br i1 %90, label %110, label %91

91:                                               ; preds = %81
  %92 = add i64 %79, 1
  %93 = getelementptr inbounds { double, double }, ptr %43, i64 %79
  switch i64 %8, label %102 [
    i64 2, label %97
    i64 1, label %94
  ]

94:                                               ; preds = %91
  %95 = getelementptr inbounds double, ptr %7, i64 %77
  %96 = load double, ptr %95, align 8, !tbaa !98, !noalias !241
  br label %106

97:                                               ; preds = %91
  %98 = getelementptr inbounds { double, double }, ptr %7, i64 %77
  %99 = load double, ptr %98, align 8, !tbaa !98
  %100 = getelementptr inbounds nuw i8, ptr %98, i64 8
  %101 = load double, ptr %100, align 8, !tbaa !98
  br label %106

102:                                              ; preds = %91
  %103 = getelementptr inbounds i64, ptr %7, i64 %77
  %104 = load i64, ptr %103, align 8, !tbaa !31, !noalias !241
  %105 = sitofp i64 %104 to double
  br label %106

106:                                              ; preds = %102, %97, %94
  %107 = phi double [ 0.000000e+00, %102 ], [ %101, %97 ], [ 0.000000e+00, %94 ]
  %108 = phi double [ %105, %102 ], [ %99, %97 ], [ %96, %94 ]
  store double %108, ptr %93, align 8, !tbaa !98
  %109 = getelementptr inbounds nuw i8, ptr %93, i64 8
  store double %107, ptr %109, align 8, !tbaa !98
  br label %110

110:                                              ; preds = %106, %81
  %111 = phi i64 [ poison, %81 ], [ %92, %106 ]
  %112 = phi i64 [ %79, %81 ], [ %92, %106 ]
  %113 = phi i64 [ %77, %81 ], [ %88, %106 ]
  %114 = icmp eq i64 %71, %88
  br i1 %114, label %.loopexit24, label %.preheader23

.preheader25:                                     ; preds = %63, %212
  %115 = phi i64 [ %215, %212 ], [ %66, %63 ]
  %116 = phi i64 [ %214, %212 ], [ %64, %63 ]
  %117 = phi i64 [ %213, %212 ], [ %65, %63 ]
  %118 = getelementptr inbounds i64, ptr %6, i64 %117
  %119 = load i64, ptr %118, align 8, !tbaa !31
  %120 = getelementptr inbounds i64, ptr %10, i64 %116
  %121 = load i64, ptr %120, align 8, !tbaa !31
  %122 = icmp slt i64 %119, %121
  br i1 %122, label %123, label %144

123:                                              ; preds = %.preheader25
  %124 = getelementptr inbounds i64, ptr %35, i64 %115
  store i64 %119, ptr %124, align 8, !tbaa !31
  %125 = add i64 %115, 1
  %126 = getelementptr inbounds { double, double }, ptr %43, i64 %115
  %127 = add nsw i64 %117, 1
  switch i64 %8, label %136 [
    i64 2, label %128
    i64 1, label %133
  ]

128:                                              ; preds = %123
  %129 = getelementptr inbounds { double, double }, ptr %7, i64 %117
  %130 = load double, ptr %129, align 8, !tbaa !98
  %131 = getelementptr inbounds nuw i8, ptr %129, i64 8
  %132 = load double, ptr %131, align 8, !tbaa !98
  br label %140

133:                                              ; preds = %123
  %134 = getelementptr inbounds double, ptr %7, i64 %117
  %135 = load double, ptr %134, align 8, !tbaa !98, !noalias !244
  br label %140

136:                                              ; preds = %123
  %137 = getelementptr inbounds i64, ptr %7, i64 %117
  %138 = load i64, ptr %137, align 8, !tbaa !31, !noalias !244
  %139 = sitofp i64 %138 to double
  br label %140

140:                                              ; preds = %128, %133, %136
  %141 = phi double [ %139, %136 ], [ %130, %128 ], [ %135, %133 ]
  %142 = phi double [ 0.000000e+00, %136 ], [ %132, %128 ], [ 0.000000e+00, %133 ]
  store double %141, ptr %126, align 8, !tbaa !98
  %143 = getelementptr inbounds nuw i8, ptr %126, i64 8
  store double %142, ptr %143, align 8, !tbaa !98
  br label %212

144:                                              ; preds = %.preheader25
  %145 = icmp slt i64 %121, %119
  br i1 %145, label %146, label %167

146:                                              ; preds = %144
  %147 = add nsw i64 %116, 1
  switch i64 %12, label %156 [
    i64 2, label %148
    i64 1, label %153
  ]

148:                                              ; preds = %146
  %149 = getelementptr inbounds { double, double }, ptr %11, i64 %116
  %150 = load double, ptr %149, align 8, !tbaa !98
  %151 = getelementptr inbounds nuw i8, ptr %149, i64 8
  %152 = load double, ptr %151, align 8, !tbaa !98
  %.pre40 = fmul double %13, %152
  br label %160

153:                                              ; preds = %146
  %154 = getelementptr inbounds double, ptr %11, i64 %116
  %155 = load double, ptr %154, align 8, !tbaa !98, !noalias !247
  br label %160

156:                                              ; preds = %146
  %157 = getelementptr inbounds i64, ptr %11, i64 %116
  %158 = load i64, ptr %157, align 8, !tbaa !31, !noalias !247
  %159 = sitofp i64 %158 to double
  br label %160

160:                                              ; preds = %148, %153, %156
  %.pre-phi41 = phi double [ %.pre40, %148 ], [ %50, %153 ], [ %50, %156 ]
  %161 = phi double [ %150, %148 ], [ %155, %153 ], [ %159, %156 ]
  %162 = fmul double %13, %161
  %163 = getelementptr inbounds i64, ptr %35, i64 %115
  store i64 %121, ptr %163, align 8, !tbaa !31
  %164 = add i64 %115, 1
  %165 = getelementptr inbounds { double, double }, ptr %43, i64 %115
  store double %162, ptr %165, align 8, !tbaa !98
  %166 = getelementptr inbounds nuw i8, ptr %165, i64 8
  store double %.pre-phi41, ptr %166, align 8, !tbaa !98
  br label %212

167:                                              ; preds = %144
  switch i64 %12, label %176 [
    i64 2, label %168
    i64 1, label %173
  ]

168:                                              ; preds = %167
  %169 = getelementptr inbounds { double, double }, ptr %11, i64 %116
  %170 = load double, ptr %169, align 8, !tbaa !98
  %171 = getelementptr inbounds nuw i8, ptr %169, i64 8
  %172 = load double, ptr %171, align 8, !tbaa !98
  %.pre42 = fmul double %13, %172
  br label %180

173:                                              ; preds = %167
  %174 = getelementptr inbounds double, ptr %11, i64 %116
  %175 = load double, ptr %174, align 8, !tbaa !98, !noalias !250
  br label %180

176:                                              ; preds = %167
  %177 = getelementptr inbounds i64, ptr %11, i64 %116
  %178 = load i64, ptr %177, align 8, !tbaa !31, !noalias !250
  %179 = sitofp i64 %178 to double
  br label %180

180:                                              ; preds = %168, %173, %176
  %.pre-phi43 = phi double [ %.pre42, %168 ], [ %50, %173 ], [ %50, %176 ]
  %181 = phi double [ %170, %168 ], [ %175, %173 ], [ %179, %176 ]
  %182 = fmul double %13, %181
  switch i64 %8, label %191 [
    i64 2, label %183
    i64 1, label %188
  ]

183:                                              ; preds = %180
  %184 = getelementptr inbounds { double, double }, ptr %7, i64 %117
  %185 = load double, ptr %184, align 8, !tbaa !98
  %186 = getelementptr inbounds nuw i8, ptr %184, i64 8
  %187 = load double, ptr %186, align 8, !tbaa !98
  br label %195

188:                                              ; preds = %180
  %189 = getelementptr inbounds double, ptr %7, i64 %117
  %190 = load double, ptr %189, align 8, !tbaa !98, !noalias !253
  br label %195

191:                                              ; preds = %180
  %192 = getelementptr inbounds i64, ptr %7, i64 %117
  %193 = load i64, ptr %192, align 8, !tbaa !31, !noalias !253
  %194 = sitofp i64 %193 to double
  br label %195

195:                                              ; preds = %183, %188, %191
  %196 = phi double [ 0.000000e+00, %191 ], [ %187, %183 ], [ 0.000000e+00, %188 ]
  %197 = phi double [ %194, %191 ], [ %185, %183 ], [ %190, %188 ]
  %198 = fadd double %182, %197
  %199 = fadd double %.pre-phi43, %196
  %200 = fcmp une double %198, 0.000000e+00
  %201 = fcmp une double %199, 0.000000e+00
  %202 = select i1 %200, i1 true, i1 %201
  br i1 %202, label %203, label %208

203:                                              ; preds = %195
  %204 = getelementptr inbounds i64, ptr %35, i64 %115
  store i64 %119, ptr %204, align 8, !tbaa !31
  %205 = add i64 %115, 1
  %206 = getelementptr inbounds { double, double }, ptr %43, i64 %115
  store double %198, ptr %206, align 8, !tbaa !98
  %207 = getelementptr inbounds nuw i8, ptr %206, i64 8
  store double %199, ptr %207, align 8, !tbaa !98
  br label %208

208:                                              ; preds = %195, %203
  %209 = phi i64 [ %205, %203 ], [ %115, %195 ]
  %210 = add nsw i64 %117, 1
  %211 = add nsw i64 %116, 1
  br label %212

212:                                              ; preds = %160, %208, %140
  %213 = phi i64 [ %127, %140 ], [ %117, %160 ], [ %210, %208 ]
  %214 = phi i64 [ %116, %140 ], [ %147, %160 ], [ %211, %208 ]
  %215 = phi i64 [ %125, %140 ], [ %164, %160 ], [ %209, %208 ]
  %216 = icmp slt i64 %213, %71
  %217 = icmp slt i64 %214, %73
  %218 = select i1 %216, i1 %217, i1 false
  br i1 %218, label %.preheader25, label %.loopexit26, !llvm.loop !256

.loopexit24:                                      ; preds = %281, %110, %.loopexit26
  %219 = phi i64 [ %79, %.loopexit26 ], [ %111, %110 ], [ %284, %281 ]
  %220 = icmp slt i64 %78, %73
  br i1 %220, label %221, label %.loopexit22

221:                                              ; preds = %.loopexit24
  %222 = shl i64 %219, 3
  %223 = getelementptr i8, ptr %35, i64 %222
  %224 = shl i64 %78, 3
  %225 = getelementptr i8, ptr %10, i64 %224
  %226 = sub i64 %73, %78
  %227 = shl i64 %226, 3
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 8 %223, ptr align 8 %225, i64 %227, i1 false), !tbaa !31
  %228 = add nsw i64 %78, 1
  %229 = and i64 %226, 1
  %230 = icmp eq i64 %229, 0
  br i1 %230, label %250, label %231

231:                                              ; preds = %221
  switch i64 %12, label %240 [
    i64 2, label %235
    i64 1, label %232
  ]

232:                                              ; preds = %231
  %233 = getelementptr inbounds double, ptr %11, i64 %78
  %234 = load double, ptr %233, align 8, !tbaa !98, !noalias !257
  br label %244

235:                                              ; preds = %231
  %236 = getelementptr inbounds { double, double }, ptr %11, i64 %78
  %237 = load double, ptr %236, align 8, !tbaa !98
  %238 = getelementptr inbounds nuw i8, ptr %236, i64 8
  %239 = load double, ptr %238, align 8, !tbaa !98
  %.pre38 = fmul double %13, %239
  br label %244

240:                                              ; preds = %231
  %241 = getelementptr inbounds i64, ptr %11, i64 %78
  %242 = load i64, ptr %241, align 8, !tbaa !31, !noalias !257
  %243 = sitofp i64 %242 to double
  br label %244

244:                                              ; preds = %240, %235, %232
  %.pre-phi39 = phi double [ %50, %240 ], [ %.pre38, %235 ], [ %50, %232 ]
  %245 = phi double [ %243, %240 ], [ %237, %235 ], [ %234, %232 ]
  %246 = fmul double %13, %245
  %247 = add i64 %219, 1
  %248 = getelementptr inbounds { double, double }, ptr %43, i64 %219
  store double %246, ptr %248, align 8, !tbaa !98
  %249 = getelementptr inbounds nuw i8, ptr %248, i64 8
  store double %.pre-phi39, ptr %249, align 8, !tbaa !98
  br label %250

250:                                              ; preds = %244, %221
  %251 = phi i64 [ poison, %221 ], [ %247, %244 ]
  %252 = phi i64 [ %219, %221 ], [ %247, %244 ]
  %253 = phi i64 [ %78, %221 ], [ %228, %244 ]
  %254 = icmp eq i64 %73, %228
  br i1 %254, label %.loopexit22, label %.preheader

.preheader23:                                     ; preds = %110, %281
  %255 = phi i64 [ %284, %281 ], [ %112, %110 ]
  %256 = phi i64 [ %286, %281 ], [ %113, %110 ]
  %257 = getelementptr { double, double }, ptr %43, i64 %255
  %258 = add nsw i64 %256, 1
  switch i64 %8, label %273 [
    i64 2, label %.thread
    i64 1, label %.thread19
  ]

.thread:                                          ; preds = %.preheader23
  %259 = getelementptr inbounds { double, double }, ptr %7, i64 %256
  %260 = load double, ptr %259, align 8, !tbaa !98
  %261 = getelementptr inbounds nuw i8, ptr %259, i64 8
  %262 = load double, ptr %261, align 8, !tbaa !98
  store double %260, ptr %257, align 8, !tbaa !98
  %263 = getelementptr inbounds nuw i8, ptr %257, i64 8
  store double %262, ptr %263, align 8, !tbaa !98
  %264 = getelementptr inbounds { double, double }, ptr %7, i64 %258
  %265 = load double, ptr %264, align 8, !tbaa !98
  %266 = getelementptr inbounds nuw i8, ptr %264, i64 8
  %267 = load double, ptr %266, align 8, !tbaa !98
  br label %281

.thread19:                                        ; preds = %.preheader23
  %268 = getelementptr inbounds double, ptr %7, i64 %256
  %269 = load double, ptr %268, align 8, !tbaa !98, !noalias !241
  store double %269, ptr %257, align 8, !tbaa !98
  %270 = getelementptr inbounds nuw i8, ptr %257, i64 8
  store double 0.000000e+00, ptr %270, align 8, !tbaa !98
  %271 = getelementptr inbounds double, ptr %7, i64 %258
  %272 = load double, ptr %271, align 8, !tbaa !98, !noalias !241
  br label %281

273:                                              ; preds = %.preheader23
  %274 = getelementptr inbounds i64, ptr %7, i64 %256
  %275 = load i64, ptr %274, align 8, !tbaa !31, !noalias !241
  %276 = sitofp i64 %275 to double
  store double %276, ptr %257, align 8, !tbaa !98
  %277 = getelementptr inbounds nuw i8, ptr %257, i64 8
  store double 0.000000e+00, ptr %277, align 8, !tbaa !98
  %278 = getelementptr inbounds i64, ptr %7, i64 %258
  %279 = load i64, ptr %278, align 8, !tbaa !31, !noalias !241
  %280 = sitofp i64 %279 to double
  br label %281

281:                                              ; preds = %273, %.thread, %.thread19
  %282 = phi double [ 0.000000e+00, %273 ], [ %267, %.thread ], [ 0.000000e+00, %.thread19 ]
  %283 = phi double [ %280, %273 ], [ %265, %.thread ], [ %272, %.thread19 ]
  %284 = add i64 %255, 2
  %285 = getelementptr i8, ptr %257, i64 16
  %286 = add nsw i64 %256, 2
  store double %283, ptr %285, align 8, !tbaa !98
  %287 = getelementptr i8, ptr %257, i64 24
  store double %282, ptr %287, align 8, !tbaa !98
  %288 = icmp eq i64 %286, %71
  br i1 %288, label %.loopexit24, label %.preheader23, !llvm.loop !260

.preheader:                                       ; preds = %250, %320
  %289 = phi i64 [ %325, %320 ], [ %252, %250 ]
  %290 = phi i64 [ %324, %320 ], [ %253, %250 ]
  switch i64 %12, label %310 [
    i64 2, label %.thread20
    i64 1, label %.thread21
  ]

.thread20:                                        ; preds = %.preheader
  %291 = getelementptr { double, double }, ptr %11, i64 %290
  %292 = load double, ptr %291, align 8, !tbaa !98
  %293 = getelementptr inbounds nuw i8, ptr %291, i64 8
  %294 = load double, ptr %293, align 8, !tbaa !98
  %295 = fmul double %13, %292
  %296 = fmul double %13, %294
  %297 = getelementptr inbounds { double, double }, ptr %43, i64 %289
  store double %295, ptr %297, align 8, !tbaa !98
  %298 = getelementptr inbounds nuw i8, ptr %297, i64 8
  store double %296, ptr %298, align 8, !tbaa !98
  %299 = getelementptr i8, ptr %291, i64 16
  %300 = load double, ptr %299, align 8, !tbaa !98
  %301 = getelementptr i8, ptr %291, i64 24
  %302 = load double, ptr %301, align 8, !tbaa !98
  %.pre = fmul double %13, %302
  br label %320

.thread21:                                        ; preds = %.preheader
  %303 = getelementptr double, ptr %11, i64 %290
  %304 = load double, ptr %303, align 8, !tbaa !98, !noalias !257
  %305 = fmul double %13, %304
  %306 = getelementptr inbounds { double, double }, ptr %43, i64 %289
  store double %305, ptr %306, align 8, !tbaa !98
  %307 = getelementptr inbounds nuw i8, ptr %306, i64 8
  store double %50, ptr %307, align 8, !tbaa !98
  %308 = getelementptr i8, ptr %303, i64 8
  %309 = load double, ptr %308, align 8, !tbaa !98, !noalias !257
  br label %320

310:                                              ; preds = %.preheader
  %311 = getelementptr i64, ptr %11, i64 %290
  %312 = load i64, ptr %311, align 8, !tbaa !31, !noalias !257
  %313 = sitofp i64 %312 to double
  %314 = fmul double %13, %313
  %315 = getelementptr inbounds { double, double }, ptr %43, i64 %289
  store double %314, ptr %315, align 8, !tbaa !98
  %316 = getelementptr inbounds nuw i8, ptr %315, i64 8
  store double %50, ptr %316, align 8, !tbaa !98
  %317 = getelementptr i8, ptr %311, i64 8
  %318 = load i64, ptr %317, align 8, !tbaa !31, !noalias !257
  %319 = sitofp i64 %318 to double
  br label %320

320:                                              ; preds = %310, %.thread20, %.thread21
  %.pre-phi = phi double [ %50, %310 ], [ %.pre, %.thread20 ], [ %50, %.thread21 ]
  %321 = phi double [ %319, %310 ], [ %300, %.thread20 ], [ %309, %.thread21 ]
  %322 = getelementptr inbounds { double, double }, ptr %43, i64 %289
  %323 = fmul double %13, %321
  %324 = add nsw i64 %290, 2
  %325 = add i64 %289, 2
  %326 = getelementptr i8, ptr %322, i64 16
  store double %323, ptr %326, align 8, !tbaa !98
  %327 = getelementptr i8, ptr %322, i64 24
  store double %.pre-phi, ptr %327, align 8, !tbaa !98
  %328 = icmp eq i64 %324, %73
  br i1 %328, label %.loopexit22, label %.preheader, !llvm.loop !261

.loopexit:                                        ; preds = %53, %15, %24, %.loopexit27
  %329 = phi i32 [ 0, %.loopexit27 ], [ 1, %15 ], [ 1, %24 ], [ 1, %53 ]
  %330 = phi i64 [ -1, %.loopexit27 ], [ %14, %15 ], [ %14, %24 ], [ %14, %53 ]
  store i32 %329, ptr %0, align 8, !tbaa !17
  %331 = getelementptr inbounds nuw i8, ptr %0, i64 8
  store i64 %330, ptr %331, align 8, !tbaa !31
  call void @llvm.lifetime.end.p0(ptr nonnull %16) #31
  ret void
}

; Function Attrs: nounwind memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local void @buchar_linalg_spmm_c128(ptr dead_on_unwind noalias writable writeonly sret({ i32, i64 }) align 8 captures(none) %0, ptr noalias noundef writeonly captures(none) initializes((0, 8)) %1, ptr noalias noundef writeonly captures(none) initializes((0, 8)) %2, ptr noalias noundef writeonly captures(none) initializes((0, 8)) %3, ptr noalias noundef writeonly captures(none) initializes((0, 8)) %4, ptr noalias noundef readonly captures(none) %5, ptr noalias noundef readonly captures(none) %6, ptr noundef readonly captures(none) %7, i64 noundef %8, ptr noalias noundef readonly captures(none) %9, ptr noalias noundef readonly captures(none) %10, ptr noundef readonly captures(none) %11, i64 noundef %12, i64 noundef %13, i64 noundef %14) local_unnamed_addr #26 {
  %16 = alloca %struct.bucle_rt_workspace, align 8
  store ptr null, ptr %1, align 8, !tbaa !207
  store ptr null, ptr %2, align 8, !tbaa !207
  store ptr null, ptr %3, align 8, !tbaa !92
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
  store ptr %22, ptr %25, align 8, !tbaa !215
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
  store ptr %30, ptr %33, align 8, !tbaa !215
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
  store ptr %38, ptr %41, align 8, !tbaa !215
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
  %49 = load ptr, ptr %48, align 8, !tbaa !215, !noalias !262
  tail call void @free(ptr noundef %49), !noalias !262
  %50 = add nuw nsw i64 %47, 1
  %51 = icmp eq i64 %50, %45
  br i1 %51, label %.loopexit, label %46, !llvm.loop !220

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
  br i1 %59, label %60, label %81, !llvm.loop !265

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
  store ptr %67, ptr %70, align 8, !tbaa !215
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
  br i1 %117, label %.loopexit63, label %.preheader62, !llvm.loop !266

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
  br i1 %125, label %.loopexit65, label %.preheader64, !llvm.loop !267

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
  br i1 %165, label %.loopexit61, label %.preheader60, !llvm.loop !268

166:                                              ; preds = %72, %69, %63, %60
  %167 = phi i64 [ 4, %69 ], [ 3, %63 ], [ 4, %72 ], [ 3, %60 ]
  br label %168

168:                                              ; preds = %166, %168
  %169 = phi i64 [ 0, %166 ], [ %172, %168 ]
  %170 = getelementptr inbounds nuw %struct.bucle_rt_ws_block, ptr %25, i64 %169
  %171 = load ptr, ptr %170, align 8, !tbaa !215, !noalias !269
  tail call void @free(ptr noundef %171), !noalias !269
  %172 = add nuw nsw i64 %169, 1
  %173 = icmp eq i64 %172, %167
  br i1 %173, label %.loopexit, label %168, !llvm.loop !220

174:                                              ; preds = %78, %77
  br i1 %53, label %175, label %.loopexit59

175:                                              ; preds = %174
  %176 = load i64, ptr %5, align 8, !tbaa !31
  br label %178

.loopexit52:                                      ; preds = %.preheader51, %.loopexit54, %.loopexit56
  %177 = icmp eq i64 %182, %13
  br i1 %177, label %.loopexit59, label %178, !llvm.loop !272

.loopexit59:                                      ; preds = %.loopexit52, %174
  tail call void @free(ptr noundef %30)
  tail call void @free(ptr noundef %38)
  store ptr %22, ptr %1, align 8, !tbaa !207
  store ptr %67, ptr %2, align 8, !tbaa !207
  store ptr %75, ptr %3, align 8, !tbaa !92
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
  br i1 %205, label %206, label %197, !llvm.loop !273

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
  %221 = load <2 x double>, ptr %220, align 8, !tbaa !98
  br label %231

222:                                              ; preds = %.preheader57
  %223 = getelementptr inbounds double, ptr %7, i64 %215
  %224 = load double, ptr %223, align 8, !tbaa !98, !noalias !274
  %225 = insertelement <2 x double> <double poison, double 0.000000e+00>, double %224, i64 0
  br label %231

226:                                              ; preds = %.preheader57
  %227 = getelementptr inbounds i64, ptr %7, i64 %215
  %228 = load i64, ptr %227, align 8, !tbaa !31, !noalias !274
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
  br i1 %242, label %.loopexit58, label %.preheader57, !llvm.loop !277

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
  %250 = load double, ptr %249, align 8, !tbaa !98
  %251 = getelementptr inbounds nuw i8, ptr %249, i64 8
  %252 = load double, ptr %251, align 8, !tbaa !98
  br label %260

253:                                              ; preds = %243
  %254 = getelementptr inbounds double, ptr %11, i64 %244
  %255 = load double, ptr %254, align 8, !tbaa !98, !noalias !278
  br label %260

256:                                              ; preds = %243
  %257 = getelementptr inbounds i64, ptr %11, i64 %244
  %258 = load i64, ptr %257, align 8, !tbaa !31, !noalias !278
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
  store <2 x double> %271, ptr %276, align 8, !tbaa !98
  %277 = add i64 %245, 1
  %278 = getelementptr inbounds i64, ptr %67, i64 %245
  store i64 %247, ptr %278, align 8, !tbaa !31
  br label %283

279:                                              ; preds = %260
  %280 = getelementptr inbounds { double, double }, ptr %38, i64 %247
  %281 = load <2 x double>, ptr %280, align 8, !tbaa !98
  %282 = fadd <2 x double> %271, %281
  store <2 x double> %282, ptr %280, align 8, !tbaa !98
  br label %283

283:                                              ; preds = %279, %275
  %284 = phi i64 [ %277, %275 ], [ %245, %279 ]
  %285 = add nsw i64 %244, 1
  %286 = icmp eq i64 %285, %236
  br i1 %286, label %.loopexit50, label %243, !llvm.loop !281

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
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %294, ptr noundef nonnull align 8 dereferenceable(16) %297, i64 16, i1 false), !tbaa.struct !282
  %298 = add nsw i64 %292, 1
  %299 = add nuw nsw i64 %293, 1
  %300 = icmp eq i64 %299, %290
  br i1 %300, label %.loopexit54, label %.preheader53, !llvm.loop !283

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
  br i1 %316, label %.loopexit48, label %.preheader47, !llvm.loop !273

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
  br i1 %331, label %.loopexit46, label %.preheader, !llvm.loop !273

.loopexit46:                                      ; preds = %.preheader, %328, %.loopexit48
  %332 = phi i64 [ %304, %.loopexit48 ], [ %324, %.preheader ], [ %330, %328 ]
  %333 = getelementptr i64, ptr %67, i64 %332
  %334 = getelementptr i8, ptr %333, i64 8
  store i64 %322, ptr %334, align 8, !tbaa !31
  %335 = add nsw i64 %304, 2
  %336 = icmp eq i64 %335, %186
  br i1 %336, label %.loopexit56, label %.preheader55, !llvm.loop !284

.preheader51:                                     ; preds = %.loopexit54, %.preheader51
  %337 = phi i64 [ %357, %.preheader51 ], [ %301, %.loopexit54 ]
  %338 = getelementptr inbounds { double, double }, ptr %75, i64 %337
  %339 = getelementptr inbounds i64, ptr %67, i64 %337
  %340 = load i64, ptr %339, align 8, !tbaa !31
  %341 = getelementptr inbounds { double, double }, ptr %38, i64 %340
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %338, ptr noundef nonnull align 8 dereferenceable(16) %341, i64 16, i1 false), !tbaa.struct !282
  %342 = add nsw i64 %337, 1
  %343 = getelementptr inbounds { double, double }, ptr %75, i64 %342
  %344 = getelementptr inbounds i64, ptr %67, i64 %342
  %345 = load i64, ptr %344, align 8, !tbaa !31
  %346 = getelementptr inbounds { double, double }, ptr %38, i64 %345
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %343, ptr noundef nonnull align 8 dereferenceable(16) %346, i64 16, i1 false), !tbaa.struct !282
  %347 = add nsw i64 %337, 2
  %348 = getelementptr inbounds { double, double }, ptr %75, i64 %347
  %349 = getelementptr inbounds i64, ptr %67, i64 %347
  %350 = load i64, ptr %349, align 8, !tbaa !31
  %351 = getelementptr inbounds { double, double }, ptr %38, i64 %350
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %348, ptr noundef nonnull align 8 dereferenceable(16) %351, i64 16, i1 false), !tbaa.struct !282
  %352 = add nsw i64 %337, 3
  %353 = getelementptr inbounds { double, double }, ptr %75, i64 %352
  %354 = getelementptr inbounds i64, ptr %67, i64 %352
  %355 = load i64, ptr %354, align 8, !tbaa !31
  %356 = getelementptr inbounds { double, double }, ptr %38, i64 %355
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %353, ptr noundef nonnull align 8 dereferenceable(16) %356, i64 16, i1 false), !tbaa.struct !282
  %357 = add nsw i64 %337, 4
  %358 = icmp eq i64 %357, %186
  br i1 %358, label %.loopexit52, label %.preheader51, !llvm.loop !285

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
  tail call void @llvm.experimental.noalias.scope.decl(metadata !286)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !289)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !291)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !293)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !295)
  store ptr null, ptr %1, align 8, !tbaa !207, !alias.scope !286, !noalias !297
  store ptr null, ptr %2, align 8, !tbaa !207, !alias.scope !289, !noalias !300
  store ptr null, ptr %3, align 8, !tbaa !92, !alias.scope !291, !noalias !301
  store i64 0, ptr %4, align 8, !tbaa !31, !alias.scope !293, !noalias !302
  %14 = getelementptr inbounds i64, ptr %5, i64 %11
  %15 = load i64, ptr %14, align 8, !tbaa !31, !alias.scope !295, !noalias !303
  call void @llvm.lifetime.start.p0(ptr nonnull %13) #31, !noalias !304
  %16 = add i64 %11, 1
  %17 = icmp ult i64 %16, 2305843009213693952
  br i1 %17, label %18, label %.loopexit

18:                                               ; preds = %12
  %19 = shl nuw i64 %16, 3
  %20 = tail call i64 @llvm.umax.i64(i64 %19, i64 1)
  %21 = tail call ptr @malloc(i64 noundef %20) #35, !noalias !304
  %22 = icmp eq ptr %21, null
  br i1 %22, label %.loopexit, label %23

23:                                               ; preds = %18
  %24 = getelementptr inbounds nuw i8, ptr %13, i64 8
  store ptr %21, ptr %24, align 8, !tbaa !215, !noalias !304
  %25 = icmp ult i64 %15, 2305843009213693952
  br i1 %25, label %26, label %39

26:                                               ; preds = %23
  %27 = shl nuw i64 %15, 3
  %28 = tail call i64 @llvm.umax.i64(i64 %27, i64 1)
  %29 = tail call ptr @malloc(i64 noundef %28) #35, !noalias !304
  %30 = icmp eq ptr %29, null
  br i1 %30, label %39, label %31

31:                                               ; preds = %26
  %32 = getelementptr inbounds nuw i8, ptr %13, i64 24
  store ptr %29, ptr %32, align 8, !tbaa !215, !noalias !304
  %33 = icmp samesign ugt i64 %15, 1152921504606846975
  br i1 %33, label %39, label %34

34:                                               ; preds = %31
  %35 = shl nuw i64 %15, 4
  %36 = tail call i64 @llvm.umax.i64(i64 %35, i64 1)
  %37 = tail call ptr @malloc(i64 noundef %36) #35, !noalias !304
  %38 = icmp eq ptr %37, null
  br i1 %38, label %39, label %47

39:                                               ; preds = %34, %31, %26, %23
  %40 = phi i64 [ 2, %34 ], [ 1, %23 ], [ 1, %26 ], [ 2, %31 ]
  br label %41

41:                                               ; preds = %39, %41
  %42 = phi i64 [ 0, %39 ], [ %45, %41 ]
  %43 = getelementptr inbounds nuw %struct.bucle_rt_ws_block, ptr %24, i64 %42
  %44 = load ptr, ptr %43, align 8, !tbaa !215, !noalias !305
  tail call void @free(ptr noundef %44), !noalias !305
  %45 = add nuw nsw i64 %42, 1
  %46 = icmp eq i64 %45, %40
  br i1 %46, label %.loopexit, label %41, !llvm.loop !220

47:                                               ; preds = %34
  switch i64 %10, label %54 [
    i64 2, label %48
    i64 1, label %52
  ]

48:                                               ; preds = %47
  %49 = load double, ptr %9, align 8, !tbaa !98, !noalias !304
  %50 = getelementptr inbounds nuw i8, ptr %9, i64 8
  %51 = load double, ptr %50, align 8, !tbaa !98, !noalias !304
  br label %57

52:                                               ; preds = %47
  %53 = load double, ptr %9, align 8, !tbaa !98, !noalias !308
  br label %57

54:                                               ; preds = %47
  %55 = load i64, ptr %9, align 8, !tbaa !31, !noalias !308
  %56 = sitofp i64 %55 to double
  br label %57

57:                                               ; preds = %48, %52, %54
  %58 = phi double [ %56, %54 ], [ %49, %48 ], [ %53, %52 ]
  %59 = phi double [ 0.000000e+00, %54 ], [ %51, %48 ], [ 0.000000e+00, %52 ]
  %60 = icmp slt i64 %11, 0
  br i1 %60, label %62, label %61

61:                                               ; preds = %57
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(1) %21, ptr noundef nonnull align 8 dereferenceable(1) %5, i64 %19, i1 false), !tbaa !31, !noalias !303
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
  %70 = load double, ptr %69, align 8, !tbaa !98, !noalias !311
  br label %80

71:                                               ; preds = %66
  %72 = getelementptr inbounds nuw { double, double }, ptr %7, i64 %67
  %73 = load double, ptr %72, align 8, !tbaa !98, !noalias !304
  %74 = getelementptr inbounds nuw i8, ptr %72, i64 8
  %75 = load double, ptr %74, align 8, !tbaa !98, !noalias !304
  br label %80

76:                                               ; preds = %66
  %77 = getelementptr inbounds nuw i64, ptr %7, i64 %67
  %78 = load i64, ptr %77, align 8, !tbaa !31, !noalias !311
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
  store double %86, ptr %83, align 8, !tbaa !98, !noalias !304
  %90 = getelementptr inbounds nuw i8, ptr %83, i64 8
  store double %89, ptr %90, align 8, !tbaa !98, !noalias !304
  br label %98

91:                                               ; preds = %62
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(1) %29, ptr noundef nonnull align 8 dereferenceable(1) %6, i64 %27, i1 false), !tbaa !31, !noalias !314
  %92 = and i64 %15, 1
  %93 = icmp eq i64 %15, 1
  br i1 %93, label %66, label %94

94:                                               ; preds = %91
  %95 = and i64 %15, 1152921504606846974
  %96 = fmul double %59, 0.000000e+00
  %97 = fmul double %58, 0.000000e+00
  br label %99

98:                                               ; preds = %80, %64, %62
  store ptr %21, ptr %1, align 8, !tbaa !207, !alias.scope !286, !noalias !297
  store ptr %29, ptr %2, align 8, !tbaa !207, !alias.scope !289, !noalias !300
  store ptr %37, ptr %3, align 8, !tbaa !92, !alias.scope !291, !noalias !301
  store i64 %15, ptr %4, align 8, !tbaa !31, !alias.scope !293, !noalias !302
  br label %.loopexit

99:                                               ; preds = %143, %94
  %100 = phi i64 [ 0, %94 ], [ %152, %143 ]
  switch i64 %8, label %129 [
    i64 2, label %.thread
    i64 1, label %.thread6
  ]

.thread:                                          ; preds = %99
  %101 = getelementptr inbounds nuw { double, double }, ptr %7, i64 %100
  %102 = load double, ptr %101, align 8, !tbaa !98, !noalias !304
  %103 = getelementptr inbounds nuw i8, ptr %101, i64 8
  %104 = load double, ptr %103, align 8, !tbaa !98, !noalias !304
  %105 = getelementptr inbounds nuw { double, double }, ptr %37, i64 %100
  %106 = fmul double %58, %102
  %107 = fmul double %59, %104
  %108 = fsub double %106, %107
  %109 = fmul double %59, %102
  %110 = fmul double %58, %104
  %111 = fadd double %109, %110
  store double %108, ptr %105, align 8, !tbaa !98, !noalias !304
  %112 = getelementptr inbounds nuw i8, ptr %105, i64 8
  store double %111, ptr %112, align 8, !tbaa !98, !noalias !304
  %113 = or disjoint i64 %100, 1
  %114 = getelementptr inbounds nuw { double, double }, ptr %7, i64 %113
  %115 = load double, ptr %114, align 8, !tbaa !98, !noalias !304
  %116 = getelementptr inbounds nuw i8, ptr %114, i64 8
  %117 = load double, ptr %116, align 8, !tbaa !98, !noalias !304
  %.pre = fmul double %59, %117
  %.pre7 = fmul double %58, %117
  br label %143

.thread6:                                         ; preds = %99
  %118 = getelementptr inbounds nuw double, ptr %7, i64 %100
  %119 = load double, ptr %118, align 8, !tbaa !98, !noalias !311
  %120 = getelementptr inbounds nuw { double, double }, ptr %37, i64 %100
  %121 = fmul double %58, %119
  %122 = fsub double %121, %96
  %123 = fmul double %59, %119
  %124 = fadd double %97, %123
  store double %122, ptr %120, align 8, !tbaa !98, !noalias !304
  %125 = getelementptr inbounds nuw i8, ptr %120, i64 8
  store double %124, ptr %125, align 8, !tbaa !98, !noalias !304
  %126 = or disjoint i64 %100, 1
  %127 = getelementptr inbounds nuw double, ptr %7, i64 %126
  %128 = load double, ptr %127, align 8, !tbaa !98, !noalias !311
  br label %143

129:                                              ; preds = %99
  %130 = getelementptr inbounds nuw i64, ptr %7, i64 %100
  %131 = load i64, ptr %130, align 8, !tbaa !31, !noalias !311
  %132 = sitofp i64 %131 to double
  %133 = getelementptr inbounds nuw { double, double }, ptr %37, i64 %100
  %134 = fmul double %58, %132
  %135 = fsub double %134, %96
  %136 = fmul double %59, %132
  %137 = fadd double %97, %136
  store double %135, ptr %133, align 8, !tbaa !98, !noalias !304
  %138 = getelementptr inbounds nuw i8, ptr %133, i64 8
  store double %137, ptr %138, align 8, !tbaa !98, !noalias !304
  %139 = or disjoint i64 %100, 1
  %140 = getelementptr inbounds nuw i64, ptr %7, i64 %139
  %141 = load i64, ptr %140, align 8, !tbaa !31, !noalias !311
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
  store double %148, ptr %146, align 8, !tbaa !98, !noalias !304
  %151 = getelementptr inbounds nuw i8, ptr %146, i64 8
  store double %150, ptr %151, align 8, !tbaa !98, !noalias !304
  %152 = add nuw i64 %100, 2
  %153 = icmp eq i64 %152, %95
  br i1 %153, label %64, label %99, !llvm.loop !315

.loopexit:                                        ; preds = %41, %12, %18, %98
  %154 = phi i32 [ 0, %98 ], [ 1, %12 ], [ 1, %18 ], [ 1, %41 ]
  %155 = phi i64 [ -1, %98 ], [ %11, %12 ], [ %11, %18 ], [ %11, %41 ]
  store i32 %154, ptr %0, align 8, !tbaa !17, !noalias !316
  %156 = getelementptr inbounds nuw i8, ptr %0, i64 8
  store i64 %155, ptr %156, align 8, !tbaa !31, !noalias !316
  call void @llvm.lifetime.end.p0(ptr nonnull %13) #31, !noalias !304
  ret void
}

; Function Attrs: nounwind memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local void @buchar_linalg_spdivide_c128(ptr dead_on_unwind noalias writable writeonly sret({ i32, i64 }) align 8 captures(none) %0, ptr noalias noundef writeonly captures(none) initializes((0, 8)) %1, ptr noalias noundef writeonly captures(none) initializes((0, 8)) %2, ptr noalias noundef writeonly captures(none) initializes((0, 8)) %3, ptr noalias noundef writeonly captures(none) initializes((0, 8)) %4, ptr noalias noundef readonly captures(none) %5, ptr noalias noundef readonly captures(none) %6, ptr noundef readonly captures(none) %7, i64 noundef %8, ptr noundef readonly captures(none) %9, i64 noundef %10, i64 noundef %11) local_unnamed_addr #26 {
  %13 = alloca %struct.bucle_rt_workspace, align 8
  tail call void @llvm.experimental.noalias.scope.decl(metadata !317)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !320)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !322)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !324)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !326)
  store ptr null, ptr %1, align 8, !tbaa !207, !alias.scope !317, !noalias !328
  store ptr null, ptr %2, align 8, !tbaa !207, !alias.scope !320, !noalias !331
  store ptr null, ptr %3, align 8, !tbaa !92, !alias.scope !322, !noalias !332
  store i64 0, ptr %4, align 8, !tbaa !31, !alias.scope !324, !noalias !333
  %14 = getelementptr inbounds i64, ptr %5, i64 %11
  %15 = load i64, ptr %14, align 8, !tbaa !31, !alias.scope !326, !noalias !334
  call void @llvm.lifetime.start.p0(ptr nonnull %13) #31, !noalias !335
  %16 = add i64 %11, 1
  %17 = icmp ult i64 %16, 2305843009213693952
  br i1 %17, label %18, label %.loopexit

18:                                               ; preds = %12
  %19 = shl nuw i64 %16, 3
  %20 = tail call i64 @llvm.umax.i64(i64 %19, i64 1)
  %21 = tail call ptr @malloc(i64 noundef %20) #35, !noalias !335
  %22 = icmp eq ptr %21, null
  br i1 %22, label %.loopexit, label %23

23:                                               ; preds = %18
  %24 = getelementptr inbounds nuw i8, ptr %13, i64 8
  store ptr %21, ptr %24, align 8, !tbaa !215, !noalias !335
  %25 = icmp ult i64 %15, 2305843009213693952
  br i1 %25, label %26, label %39

26:                                               ; preds = %23
  %27 = shl nuw i64 %15, 3
  %28 = tail call i64 @llvm.umax.i64(i64 %27, i64 1)
  %29 = tail call ptr @malloc(i64 noundef %28) #35, !noalias !335
  %30 = icmp eq ptr %29, null
  br i1 %30, label %39, label %31

31:                                               ; preds = %26
  %32 = getelementptr inbounds nuw i8, ptr %13, i64 24
  store ptr %29, ptr %32, align 8, !tbaa !215, !noalias !335
  %33 = icmp samesign ugt i64 %15, 1152921504606846975
  br i1 %33, label %39, label %34

34:                                               ; preds = %31
  %35 = shl nuw i64 %15, 4
  %36 = tail call i64 @llvm.umax.i64(i64 %35, i64 1)
  %37 = tail call ptr @malloc(i64 noundef %36) #35, !noalias !335
  %38 = icmp eq ptr %37, null
  br i1 %38, label %39, label %47

39:                                               ; preds = %34, %31, %26, %23
  %40 = phi i64 [ 2, %34 ], [ 1, %23 ], [ 1, %26 ], [ 2, %31 ]
  br label %41

41:                                               ; preds = %39, %41
  %42 = phi i64 [ 0, %39 ], [ %45, %41 ]
  %43 = getelementptr inbounds nuw %struct.bucle_rt_ws_block, ptr %24, i64 %42
  %44 = load ptr, ptr %43, align 8, !tbaa !215, !noalias !336
  tail call void @free(ptr noundef %44), !noalias !336
  %45 = add nuw nsw i64 %42, 1
  %46 = icmp eq i64 %45, %40
  br i1 %46, label %.loopexit, label %41, !llvm.loop !220

47:                                               ; preds = %34
  switch i64 %10, label %54 [
    i64 2, label %48
    i64 1, label %52
  ]

48:                                               ; preds = %47
  %49 = load double, ptr %9, align 8, !tbaa !98, !noalias !335
  %50 = getelementptr inbounds nuw i8, ptr %9, i64 8
  %51 = load double, ptr %50, align 8, !tbaa !98, !noalias !335
  br label %57

52:                                               ; preds = %47
  %53 = load double, ptr %9, align 8, !tbaa !98, !noalias !339
  br label %57

54:                                               ; preds = %47
  %55 = load i64, ptr %9, align 8, !tbaa !31, !noalias !339
  %56 = sitofp i64 %55 to double
  br label %57

57:                                               ; preds = %48, %52, %54
  %58 = phi double [ %56, %54 ], [ %49, %48 ], [ %53, %52 ]
  %59 = phi double [ 0.000000e+00, %54 ], [ %51, %48 ], [ 0.000000e+00, %52 ]
  %60 = icmp slt i64 %11, 0
  br i1 %60, label %62, label %61

61:                                               ; preds = %57
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(1) %21, ptr noundef nonnull align 8 dereferenceable(1) %5, i64 %19, i1 false), !tbaa !31, !noalias !334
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
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(1) %29, ptr noundef nonnull align 8 dereferenceable(1) %6, i64 %27, i1 false), !tbaa !31, !noalias !342
  %74 = insertelement <2 x double> poison, double %73, i64 0
  %75 = shufflevector <2 x double> %74, <2 x double> poison, <2 x i32> zeroinitializer
  %76 = insertelement <2 x double> poison, double %70, i64 0
  %77 = shufflevector <2 x double> %76, <2 x double> poison, <2 x i32> zeroinitializer
  br label %78

.loopexit6:                                       ; preds = %106, %62
  store ptr %21, ptr %1, align 8, !tbaa !207, !alias.scope !317, !noalias !328
  store ptr %29, ptr %2, align 8, !tbaa !207, !alias.scope !320, !noalias !331
  store ptr %37, ptr %3, align 8, !tbaa !92, !alias.scope !322, !noalias !332
  store i64 %15, ptr %4, align 8, !tbaa !31, !alias.scope !324, !noalias !333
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
  %83 = load double, ptr %82, align 8, !tbaa !98, !noalias !335
  %84 = load double, ptr %81, align 8, !tbaa !98, !noalias !335
  br label %92

85:                                               ; preds = %78
  %86 = getelementptr inbounds nuw double, ptr %7, i64 %79
  %87 = load double, ptr %86, align 8, !tbaa !98, !noalias !343
  br label %92

88:                                               ; preds = %78
  %89 = getelementptr inbounds nuw i64, ptr %7, i64 %79
  %90 = load i64, ptr %89, align 8, !tbaa !31, !noalias !343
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
  store <2 x double> %109, ptr %95, align 8, !tbaa !98, !noalias !335
  %110 = add nuw nsw i64 %79, 1
  %111 = icmp eq i64 %110, %15
  br i1 %111, label %.loopexit6, label %78, !llvm.loop !315

.loopexit:                                        ; preds = %41, %12, %18, %.loopexit6
  %112 = phi i32 [ 0, %.loopexit6 ], [ 1, %12 ], [ 1, %18 ], [ 1, %41 ]
  %113 = phi i64 [ -1, %.loopexit6 ], [ %11, %12 ], [ %11, %18 ], [ %11, %41 ]
  store i32 %112, ptr %0, align 8, !tbaa !17, !noalias !346
  %114 = getelementptr inbounds nuw i8, ptr %0, i64 8
  store i64 %113, ptr %114, align 8, !tbaa !31, !noalias !346
  call void @llvm.lifetime.end.p0(ptr nonnull %13) #31, !noalias !335
  ret void
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #6 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.138, ptr noundef nonnull @.str.114) #31
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.138, ptr noundef %0) #31
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.162)
  tail call void @exit(i32 noundef 1) #33
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #6 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.138, ptr noundef nonnull @.str.2.116) #31
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.138, ptr noundef %0) #31
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.138, ptr noundef nonnull @.str.3.117) #31
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.120, i64 noundef %1) #31
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.163)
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
define internal void @buchar_string_arc_destructor(ptr noundef readonly captures(none) %0) #22 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !347
  tail call void @free(ptr noundef %3)
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local noundef nonnull ptr @buchar_string_from_literal(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #10 {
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.125) #31
  unreachable

19:                                               ; preds = %bucle_arc_alloc.exit.i
  %20 = getelementptr i8, ptr %hdr.i.i, i64 24
  store i64 %1, ptr %20, align 8, !tbaa !350
  %21 = add i64 %1, 1
  %22 = icmp slt i64 %21, 0
  br i1 %22, label %23, label %24

23:                                               ; preds = %19
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.125, i64 noundef %21) #31
  unreachable

24:                                               ; preds = %19
  %25 = tail call i64 @llvm.umax.i64(i64 %21, i64 1)
  %26 = tail call ptr @malloc(i64 noundef %25) #35
  %27 = icmp eq ptr %26, null
  br i1 %27, label %28, label %buchar_string_alloc.exit

28:                                               ; preds = %24
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.125) #31
  unreachable

buchar_string_alloc.exit:                         ; preds = %24
  %29 = getelementptr i8, ptr %hdr.i.i, i64 32
  store ptr %26, ptr %29, align 8, !tbaa !347
  store i8 0, ptr %26, align 1, !tbaa !226
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %26, ptr align 1 %0, i64 %1, i1 false)
  %30 = getelementptr inbounds i8, ptr %26, i64 %1
  store i8 0, ptr %30, align 1, !tbaa !226
  store i64 %1, ptr %payload.i.i, align 8, !tbaa !351
  ret ptr %payload.i.i
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i64 0, 2) i64 @buchar_string_eq(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #29 {
  %3 = load i64, ptr %0, align 8, !tbaa !351
  %4 = load i64, ptr %1, align 8, !tbaa !351
  %5 = icmp eq i64 %3, %4
  br i1 %5, label %6, label %14

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %8 = load ptr, ptr %7, align 8, !tbaa !347
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %10 = load ptr, ptr %9, align 8, !tbaa !347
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
  %3 = load ptr, ptr %2, align 8, !tbaa !347
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.138, ptr noundef %3) #31
  ret void
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i64 0, 2) i64 @buchar_variant_eq(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #29 {
  %3 = load i64, ptr %0, align 8, !tbaa !352
  %4 = load i64, ptr %1, align 8, !tbaa !352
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
  %38 = load i64, ptr %34, align 8, !tbaa !351
  %39 = load i64, ptr %37, align 8, !tbaa !351
  %40 = icmp eq i64 %38, %39
  br i1 %40, label %41, label %buchar_string_eq.exit

41:                                               ; preds = %31
  %42 = getelementptr inbounds nuw i8, ptr %34, i64 16
  %43 = load ptr, ptr %42, align 8, !tbaa !347
  %44 = getelementptr inbounds nuw i8, ptr %37, i64 16
  %45 = load ptr, ptr %44, align 8, !tbaa !347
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
attributes #9 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #10 = { nofree nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #11 = { mustprogress nofree nounwind willreturn memory(readwrite, argmem: none, target_mem0: none, target_mem1: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #12 = { mustprogress nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write) }
attributes #13 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #14 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #15 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #16 = { mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #17 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #18 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #19 = { mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #20 = { mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem0: none, target_mem1: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #21 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: read) "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #22 = { mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #23 = { mustprogress nofree norecurse nosync nounwind willreturn memory(write, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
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
!36 = distinct !{!36, !37}
!37 = !{!"llvm.loop.mustprogress"}
!38 = distinct !{!38, !39}
!39 = !{!"llvm.loop.unroll.disable"}
!40 = !{!27, !29, i64 8}
!41 = !{!42}
!42 = distinct !{!42, !43, !"value_at: argument 0"}
!43 = distinct !{!43, !"value_at"}
!44 = distinct !{!44, !37}
!45 = distinct !{!45, !37}
!46 = !{!35, !28, i64 8}
!47 = !{!35, !29, i64 16}
!48 = !{!35, !30, i64 40}
!49 = !{!50}
!50 = distinct !{!50, !51, !"value_at: argument 0"}
!51 = distinct !{!51, !"value_at"}
!52 = !{}
!53 = distinct !{!53, !37}
!54 = distinct !{!54, !37}
!55 = !{!56}
!56 = distinct !{!56, !57, !"value_at: argument 0"}
!57 = distinct !{!57, !"value_at"}
!58 = !{!59}
!59 = distinct !{!59, !60, !"value_at: argument 0"}
!60 = distinct !{!60, !"value_at"}
!61 = distinct !{!61, !37}
!62 = !{!63}
!63 = distinct !{!63, !64, !"value_at: argument 0"}
!64 = distinct !{!64, !"value_at"}
!65 = distinct !{!65, !37}
!66 = distinct !{!66, !37}
!67 = distinct !{!67, !39}
!68 = !{!69}
!69 = distinct !{!69, !70, !"value_at: argument 0"}
!70 = distinct !{!70, !"value_at"}
!71 = distinct !{!71, !37}
!72 = distinct !{!72, !37}
!73 = !{!74}
!74 = distinct !{!74, !75, !"value_at: argument 0"}
!75 = distinct !{!75, !"value_at"}
!76 = !{!77}
!77 = distinct !{!77, !78, !"value_at: argument 0"}
!78 = distinct !{!78, !"value_at"}
!79 = distinct !{!79, !37}
!80 = distinct !{!80, !37}
!81 = !{!82}
!82 = distinct !{!82, !83, !"value_at: argument 0"}
!83 = distinct !{!83, !"value_at"}
!84 = !{!85}
!85 = distinct !{!85, !86, !"value_at: argument 0"}
!86 = distinct !{!86, !"value_at"}
!87 = distinct !{!87, !37}
!88 = !{!89}
!89 = distinct !{!89, !90, !"value_at: argument 0"}
!90 = distinct !{!90, !"value_at"}
!91 = distinct !{!91, !37}
!92 = !{!29, !29, i64 0}
!93 = !{!94}
!94 = distinct !{!94, !95, !"buchar_linalg_spmv_c128: argument 0"}
!95 = distinct !{!95, !"buchar_linalg_spmv_c128"}
!96 = !{!97}
!97 = distinct !{!97, !95, !"buchar_linalg_spmv_c128: argument 1"}
!98 = !{!99, !99, i64 0}
!99 = !{!"double", !19, i64 0}
!100 = !{!94, !97}
!101 = distinct !{!101, !37}
!102 = !{!103, !94, !97}
!103 = distinct !{!103, !104, !"buchar_linalg_load_number: argument 0"}
!104 = distinct !{!104, !"buchar_linalg_load_number"}
!105 = distinct !{!105, !37}
!106 = !{!107}
!107 = distinct !{!107, !108, !"buchar_linalg_spmv_c128: argument 0"}
!108 = distinct !{!108, !"buchar_linalg_spmv_c128"}
!109 = !{!110}
!110 = distinct !{!110, !108, !"buchar_linalg_spmv_c128: argument 1"}
!111 = !{!107, !110}
!112 = !{!113, !107, !110}
!113 = distinct !{!113, !114, !"buchar_linalg_load_number: argument 0"}
!114 = distinct !{!114, !"buchar_linalg_load_number"}
!115 = !{!35, !30, i64 48}
!116 = !{!35, !30, i64 24}
!117 = !{!35, !30, i64 32}
!118 = distinct !{!118, !37}
!119 = !{!120}
!120 = distinct !{!120, !121, !"buchar_linalg_spmv_c128: argument 0"}
!121 = distinct !{!121, !"buchar_linalg_spmv_c128"}
!122 = !{!123}
!123 = distinct !{!123, !121, !"buchar_linalg_spmv_c128: argument 1"}
!124 = !{!120, !123}
!125 = !{!126, !120, !123}
!126 = distinct !{!126, !127, !"buchar_linalg_load_number: argument 0"}
!127 = distinct !{!127, !"buchar_linalg_load_number"}
!128 = distinct !{!128, !37, !129, !130}
!129 = !{!"llvm.loop.isvectorized", i32 1}
!130 = !{!"llvm.loop.unroll.runtime.disable"}
!131 = distinct !{!131, !37, !130, !129}
!132 = !{!133}
!133 = distinct !{!133, !134, !"buchar_linalg_spmvt_c128: argument 0"}
!134 = distinct !{!134, !"buchar_linalg_spmvt_c128"}
!135 = !{!136}
!136 = distinct !{!136, !134, !"buchar_linalg_spmvt_c128: argument 1"}
!137 = !{!133, !136}
!138 = distinct !{!138, !37}
!139 = distinct !{!139, !37}
!140 = !{!141, !133, !136}
!141 = distinct !{!141, !142, !"buchar_linalg_load_number: argument 0"}
!142 = distinct !{!142, !"buchar_linalg_load_number"}
!143 = distinct !{!143, !37}
!144 = distinct !{!144, !37}
!145 = distinct !{!145, !39}
!146 = distinct !{!146, !37, !129, !130}
!147 = distinct !{!147, !37}
!148 = distinct !{!148, !37, !129}
!149 = !{!27, !30, i64 24}
!150 = !{!27, !30, i64 48}
!151 = !{!27, !30, i64 40}
!152 = distinct !{!152, !37}
!153 = distinct !{!153, !39}
!154 = distinct !{!154, !37}
!155 = !{!156}
!156 = distinct !{!156, !157, !"value_at: argument 0"}
!157 = distinct !{!157, !"value_at"}
!158 = distinct !{!158, !37}
!159 = distinct !{!159, !37}
!160 = !{!161}
!161 = distinct !{!161, !162, !"value_at: argument 0"}
!162 = distinct !{!162, !"value_at"}
!163 = !{!164}
!164 = distinct !{!164, !165, !"value_at: argument 0"}
!165 = distinct !{!165, !"value_at"}
!166 = distinct !{!166, !37}
!167 = distinct !{!167, !37}
!168 = !{!169}
!169 = distinct !{!169, !170, !"value_at: argument 0"}
!170 = distinct !{!170, !"value_at"}
!171 = !{!172}
!172 = distinct !{!172, !173, !"value_at: argument 0"}
!173 = distinct !{!173, !"value_at"}
!174 = distinct !{!174, !37}
!175 = !{!176}
!176 = distinct !{!176, !177, !"value_at: argument 0"}
!177 = distinct !{!177, !"value_at"}
!178 = distinct !{!178, !37}
!179 = !{!180}
!180 = distinct !{!180, !181, !"buchar_linalg_load_number: argument 0"}
!181 = distinct !{!181, !"buchar_linalg_load_number"}
!182 = !{!183}
!183 = distinct !{!183, !184, !"buchar_linalg_load_number: argument 0"}
!184 = distinct !{!184, !"buchar_linalg_load_number"}
!185 = distinct !{!185, !39}
!186 = !{!187}
!187 = distinct !{!187, !188, !"buchar_linalg_load_number: argument 0"}
!188 = distinct !{!188, !"buchar_linalg_load_number"}
!189 = !{!190}
!190 = distinct !{!190, !191, !"buchar_linalg_load_number: argument 0"}
!191 = distinct !{!191, !"buchar_linalg_load_number"}
!192 = !{!193}
!193 = distinct !{!193, !194, !"sparse_transpose_impl: argument 0"}
!194 = distinct !{!194, !"sparse_transpose_impl"}
!195 = !{!196}
!196 = distinct !{!196, !194, !"sparse_transpose_impl: argument 1"}
!197 = !{!198}
!198 = distinct !{!198, !194, !"sparse_transpose_impl: argument 2"}
!199 = !{!200}
!200 = distinct !{!200, !194, !"sparse_transpose_impl: argument 3"}
!201 = !{!202}
!202 = distinct !{!202, !194, !"sparse_transpose_impl: argument 4"}
!203 = !{!204}
!204 = distinct !{!204, !194, !"sparse_transpose_impl: argument 5"}
!205 = !{!206}
!206 = distinct !{!206, !194, !"sparse_transpose_impl: argument 6"}
!207 = !{!28, !28, i64 0}
!208 = !{!193, !198, !200, !202, !204, !206, !209}
!209 = distinct !{!209, !194, !"sparse_transpose_impl: argument 7"}
!210 = !{!193, !196, !200, !202, !204, !206, !209}
!211 = !{!193, !196, !198, !202, !204, !206, !209}
!212 = !{!193, !196, !198, !200, !204, !206, !209}
!213 = !{!193, !196, !198, !200, !202, !206, !209}
!214 = !{!193, !196, !198, !200, !202, !204, !206, !209}
!215 = !{!216, !29, i64 0}
!216 = !{!"", !29, i64 0, !18, i64 8}
!217 = !{!218, !193, !196, !198, !200, !202, !204, !206, !209}
!218 = distinct !{!218, !219, !"bucle_rt_ws_abort: argument 0"}
!219 = distinct !{!219, !"bucle_rt_ws_abort"}
!220 = distinct !{!220, !37}
!221 = !{!193, !196, !198, !200, !202, !204, !209}
!222 = distinct !{!222, !39}
!223 = distinct !{!223, !37}
!224 = distinct !{!224, !39}
!225 = distinct !{!225, !37}
!226 = !{!19, !19, i64 0}
!227 = !{!193, !196, !198, !200, !202, !204, !206}
!228 = distinct !{!228, !37}
!229 = distinct !{!229, !37}
!230 = !{!196, !198, !200, !202, !204, !206, !209}
!231 = !{!232, !99, i64 8}
!232 = !{!"BucharLinalgComplex", !99, i64 0, !99, i64 8}
!233 = distinct !{!233, !37, !129, !130}
!234 = !{!"branch_weights", i32 4, i32 12}
!235 = distinct !{!235, !37, !129, !130}
!236 = distinct !{!236, !37, !130, !129}
!237 = !{!238}
!238 = distinct !{!238, !239, !"bucle_rt_ws_abort: argument 0"}
!239 = distinct !{!239, !"bucle_rt_ws_abort"}
!240 = distinct !{!240, !37}
!241 = !{!242}
!242 = distinct !{!242, !243, !"buchar_linalg_load_number: argument 0"}
!243 = distinct !{!243, !"buchar_linalg_load_number"}
!244 = !{!245}
!245 = distinct !{!245, !246, !"buchar_linalg_load_number: argument 0"}
!246 = distinct !{!246, !"buchar_linalg_load_number"}
!247 = !{!248}
!248 = distinct !{!248, !249, !"buchar_linalg_load_number: argument 0"}
!249 = distinct !{!249, !"buchar_linalg_load_number"}
!250 = !{!251}
!251 = distinct !{!251, !252, !"buchar_linalg_load_number: argument 0"}
!252 = distinct !{!252, !"buchar_linalg_load_number"}
!253 = !{!254}
!254 = distinct !{!254, !255, !"buchar_linalg_load_number: argument 0"}
!255 = distinct !{!255, !"buchar_linalg_load_number"}
!256 = distinct !{!256, !37}
!257 = !{!258}
!258 = distinct !{!258, !259, !"buchar_linalg_load_number: argument 0"}
!259 = distinct !{!259, !"buchar_linalg_load_number"}
!260 = distinct !{!260, !37}
!261 = distinct !{!261, !37}
!262 = !{!263}
!263 = distinct !{!263, !264, !"bucle_rt_ws_abort: argument 0"}
!264 = distinct !{!264, !"bucle_rt_ws_abort"}
!265 = distinct !{!265, !37}
!266 = distinct !{!266, !39}
!267 = distinct !{!267, !37}
!268 = distinct !{!268, !37}
!269 = !{!270}
!270 = distinct !{!270, !271, !"bucle_rt_ws_abort: argument 0"}
!271 = distinct !{!271, !"bucle_rt_ws_abort"}
!272 = distinct !{!272, !37}
!273 = distinct !{!273, !37}
!274 = !{!275}
!275 = distinct !{!275, !276, !"buchar_linalg_load_number: argument 0"}
!276 = distinct !{!276, !"buchar_linalg_load_number"}
!277 = distinct !{!277, !37}
!278 = !{!279}
!279 = distinct !{!279, !280, !"buchar_linalg_load_number: argument 0"}
!280 = distinct !{!280, !"buchar_linalg_load_number"}
!281 = distinct !{!281, !37}
!282 = !{i64 0, i64 8, !98, i64 8, i64 8, !98}
!283 = distinct !{!283, !39}
!284 = distinct !{!284, !37}
!285 = distinct !{!285, !37}
!286 = !{!287}
!287 = distinct !{!287, !288, !"buchar_linalg_sparse_scalar_c128: argument 1"}
!288 = distinct !{!288, !"buchar_linalg_sparse_scalar_c128"}
!289 = !{!290}
!290 = distinct !{!290, !288, !"buchar_linalg_sparse_scalar_c128: argument 2"}
!291 = !{!292}
!292 = distinct !{!292, !288, !"buchar_linalg_sparse_scalar_c128: argument 3"}
!293 = !{!294}
!294 = distinct !{!294, !288, !"buchar_linalg_sparse_scalar_c128: argument 4"}
!295 = !{!296}
!296 = distinct !{!296, !288, !"buchar_linalg_sparse_scalar_c128: argument 5"}
!297 = !{!298, !290, !292, !294, !296, !299}
!298 = distinct !{!298, !288, !"buchar_linalg_sparse_scalar_c128: argument 0"}
!299 = distinct !{!299, !288, !"buchar_linalg_sparse_scalar_c128: argument 6"}
!300 = !{!298, !287, !292, !294, !296, !299}
!301 = !{!298, !287, !290, !294, !296, !299}
!302 = !{!298, !287, !290, !292, !296, !299}
!303 = !{!298, !287, !290, !292, !294, !299}
!304 = !{!298, !287, !290, !292, !294, !296, !299}
!305 = !{!306, !298, !287, !290, !292, !294, !296, !299}
!306 = distinct !{!306, !307, !"bucle_rt_ws_abort: argument 0"}
!307 = distinct !{!307, !"bucle_rt_ws_abort"}
!308 = !{!309, !298, !287, !290, !292, !294, !296, !299}
!309 = distinct !{!309, !310, !"buchar_linalg_load_number: argument 0"}
!310 = distinct !{!310, !"buchar_linalg_load_number"}
!311 = !{!312, !298, !287, !290, !292, !294, !296, !299}
!312 = distinct !{!312, !313, !"buchar_linalg_load_number: argument 0"}
!313 = distinct !{!313, !"buchar_linalg_load_number"}
!314 = !{!298, !287, !290, !292, !294, !296}
!315 = distinct !{!315, !37}
!316 = !{!287, !290, !292, !294, !296, !299}
!317 = !{!318}
!318 = distinct !{!318, !319, !"buchar_linalg_sparse_scalar_c128: argument 1"}
!319 = distinct !{!319, !"buchar_linalg_sparse_scalar_c128"}
!320 = !{!321}
!321 = distinct !{!321, !319, !"buchar_linalg_sparse_scalar_c128: argument 2"}
!322 = !{!323}
!323 = distinct !{!323, !319, !"buchar_linalg_sparse_scalar_c128: argument 3"}
!324 = !{!325}
!325 = distinct !{!325, !319, !"buchar_linalg_sparse_scalar_c128: argument 4"}
!326 = !{!327}
!327 = distinct !{!327, !319, !"buchar_linalg_sparse_scalar_c128: argument 5"}
!328 = !{!329, !321, !323, !325, !327, !330}
!329 = distinct !{!329, !319, !"buchar_linalg_sparse_scalar_c128: argument 0"}
!330 = distinct !{!330, !319, !"buchar_linalg_sparse_scalar_c128: argument 6"}
!331 = !{!329, !318, !323, !325, !327, !330}
!332 = !{!329, !318, !321, !325, !327, !330}
!333 = !{!329, !318, !321, !323, !327, !330}
!334 = !{!329, !318, !321, !323, !325, !330}
!335 = !{!329, !318, !321, !323, !325, !327, !330}
!336 = !{!337, !329, !318, !321, !323, !325, !327, !330}
!337 = distinct !{!337, !338, !"bucle_rt_ws_abort: argument 0"}
!338 = distinct !{!338, !"bucle_rt_ws_abort"}
!339 = !{!340, !329, !318, !321, !323, !325, !327, !330}
!340 = distinct !{!340, !341, !"buchar_linalg_load_number: argument 0"}
!341 = distinct !{!341, !"buchar_linalg_load_number"}
!342 = !{!329, !318, !321, !323, !325, !327}
!343 = !{!344, !329, !318, !321, !323, !325, !327, !330}
!344 = distinct !{!344, !345, !"buchar_linalg_load_number: argument 0"}
!345 = distinct !{!345, !"buchar_linalg_load_number"}
!346 = !{!318, !321, !323, !325, !327, !330}
!347 = !{!348, !349, i64 16}
!348 = !{!"BucleString", !30, i64 0, !30, i64 8, !349, i64 16}
!349 = !{!"p1 omnipotent char", !29, i64 0}
!350 = !{!348, !30, i64 8}
!351 = !{!348, !30, i64 0}
!352 = !{!353, !30, i64 0}
!353 = !{!"BucharVariant", !30, i64 0, !19, i64 8}
