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
@.str.lit.203 = private unnamed_addr constant [15 x i8] c"vector operand\00", align 1
@.str.lit.306 = private unnamed_addr constant [2 x i8] c"+\00", align 1
@.str.lit.330 = private unnamed_addr constant [22 x i8] c"right operand columns\00", align 1
@.str.lit.358 = private unnamed_addr constant [2 x i8] c"-\00", align 1
@.str.lit.379 = private unnamed_addr constant [19 x i8] c"right operand rows\00", align 1
@.str.lit.524 = private unnamed_addr constant [2 x i8] c"*\00", align 1
@.str.lit.565 = private unnamed_addr constant [2 x i8] c"/\00", align 1
@.str.lit.642 = private unnamed_addr constant [10 x i8] c"transpose\00", align 1
@.str.lit.675 = private unnamed_addr constant [8 x i8] c"adjoint\00", align 1
@.str.lit.745 = private unnamed_addr constant [10 x i8] c"spmv_into\00", align 1
@.str.lit.819 = private unnamed_addr constant [8 x i8] c"operand\00", align 1
@.str.lit.826 = private unnamed_addr constant [12 x i8] c"destination\00", align 1
@.str.lit.832 = private unnamed_addr constant [20 x i8] c"spmv_transpose_into\00", align 1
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
@kBucharDynArrayDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str.46, i64 48, ptr @buchar_dynarray_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str.46 = private unnamed_addr constant [9 x i8] c"dynarray\00", align 1
@.str.2.48 = private unnamed_addr constant [16 x i8] c"dynarray index \00", align 1
@.str.3.49 = private unnamed_addr constant [19 x i8] c" out of range [0, \00", align 1
@kBucharSparseArrayTypeId = internal unnamed_addr global i32 0, align 4
@kBucharSparseArrayDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str.84, i64 56, ptr @buchar_sparsearray_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str.84 = private unnamed_addr constant [12 x i8] c"sparsearray\00", align 1
@.str.1.85 = private unnamed_addr constant [16 x i8] c"sparsearray.add\00", align 1
@kBucharSparseMatrixTypeId = internal unnamed_addr global i32 0, align 4
@kBucharSparseMatrixDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str.2.86, i64 56, ptr @buchar_sparsematrix_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str.2.86 = private unnamed_addr constant [13 x i8] c"sparsematrix\00", align 1
@.str.118 = private unnamed_addr constant [34 x i8] c"runtime error: out of memory in '\00", align 1
@.str.2.120 = private unnamed_addr constant [17 x i8] c"runtime error: '\00", align 1
@.str.3.121 = private unnamed_addr constant [15 x i8] c"' cannot hold \00", align 1
@.str.6.124 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@kBucharStringTypeId = internal unnamed_addr global i32 0, align 4
@kBucharStringDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str.129, i64 24, ptr @buchar_string_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str.129 = private unnamed_addr constant [7 x i8] c"string\00", align 1
@.str.13.142 = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat
@.bucle_arc_site = private unnamed_addr constant [18 x i8] c"ARC type registry\00", align 1
@str = private unnamed_addr constant [42 x i8] c"' source and destination must not overlap\00", align 1
@str.162 = private unnamed_addr constant [15 x i8] c"] out of range\00", align 1
@str.163 = private unnamed_addr constant [61 x i8] c"]: no stored entry there; a finalised matrix cannot gain one\00", align 1
@str.164 = private unnamed_addr constant [52 x i8] c"sparse coordinate outside the declared matrix shape\00", align 1
@str.165 = private unnamed_addr constant [2 x i8] c")\00", align 1
@str.166 = private unnamed_addr constant [2 x i8] c"'\00", align 1
@str.167 = private unnamed_addr constant [10 x i8] c" elements\00", align 1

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
  store ptr null, ptr @__bucle.src.14.complex_vector, align 8
  store ptr null, ptr @__bucle.src.15.complex_product, align 8
  store ptr null, ptr @__bucle.src.13.mixed_product, align 8
  store ptr null, ptr @__bucle.src.5.added, align 8
  %12 = alloca { i32, i64 }, align 8
  %13 = alloca ptr, align 8
  %14 = alloca ptr, align 8
  %15 = alloca ptr, align 8
  %16 = alloca i64, align 8
  store ptr null, ptr @__bucle.src.10.subtracted, align 8
  %17 = alloca { i32, i64 }, align 8
  %18 = alloca ptr, align 8
  %19 = alloca ptr, align 8
  %20 = alloca ptr, align 8
  %21 = alloca i64, align 8
  store ptr null, ptr @__bucle.src.10.multiplied, align 8
  %22 = alloca { i32, i64 }, align 8
  %23 = alloca ptr, align 8
  %24 = alloca ptr, align 8
  %25 = alloca ptr, align 8
  %26 = alloca i64, align 8
  %27 = alloca { double, double }, align 8
  %28 = alloca { double, double }, align 8
  %29 = alloca { double, double }, align 8
  %30 = alloca { double, double }, align 8
  %31 = alloca { double, double }, align 8
  %32 = alloca { double, double }, align 8
  %33 = alloca { double, double }, align 8
  store ptr null, ptr @__bucle.src.6.scaled, align 8
  %34 = alloca { i32, i64 }, align 8
  %35 = alloca ptr, align 8
  %36 = alloca ptr, align 8
  %37 = alloca ptr, align 8
  %38 = alloca i64, align 8
  store ptr null, ptr @__bucle.src.7.divided, align 8
  %39 = alloca { i32, i64 }, align 8
  %40 = alloca ptr, align 8
  %41 = alloca ptr, align 8
  %42 = alloca ptr, align 8
  %43 = alloca i64, align 8
  %44 = alloca { double, double }, align 8
  %45 = alloca { double, double }, align 8
  %46 = alloca { double, double }, align 8
  %47 = alloca { double, double }, align 8
  store ptr null, ptr @__bucle.src.10.transposed, align 8
  %48 = alloca { i32, i64 }, align 8
  %49 = alloca ptr, align 8
  %50 = alloca ptr, align 8
  %51 = alloca ptr, align 8
  %52 = alloca i64, align 8
  store ptr null, ptr @__bucle.src.9.adjointed, align 8
  %53 = alloca { i32, i64 }, align 8
  %54 = alloca ptr, align 8
  %55 = alloca ptr, align 8
  %56 = alloca ptr, align 8
  %57 = alloca i64, align 8
  %58 = alloca { double, double }, align 8
  %59 = alloca { double, double }, align 8
  store ptr null, ptr @__bucle.src.12.product_into, align 8
  store ptr null, ptr @__bucle.src.14.transpose_into, align 8
  %60 = tail call ptr @buchar_sparsearray_new(i64 2, i64 16)
  %61 = getelementptr inbounds nuw i8, ptr %60, i64 16
  %62 = load ptr, ptr %61, align 8, !tbaa !26
  store i64 2, ptr %62, align 8, !tbaa !31
  %63 = getelementptr inbounds nuw i8, ptr %62, i64 8
  store i64 2, ptr %63, align 8, !tbaa !31
  store ptr %60, ptr @__bucle.src.13.complex_build, align 8
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %0, i8 0, i64 16, i1 false)
  store double 1.000000e+00, ptr %1, align 8
  %.fca.1.insert14.fca.1.gep = getelementptr inbounds nuw i8, ptr %1, i64 8
  store double 1.000000e+00, ptr %.fca.1.insert14.fca.1.gep, align 8
  call void @buchar_sparsearray_add(ptr nonnull %60, ptr nonnull %0, ptr nonnull %1)
  %64 = load ptr, ptr @__bucle.src.13.complex_build, align 8
  store i64 0, ptr %2, align 8
  %65 = getelementptr inbounds nuw i8, ptr %2, i64 8
  store i64 1, ptr %65, align 8
  store double 3.000000e+00, ptr %3, align 8
  %.fca.1.insert10.fca.1.gep = getelementptr inbounds nuw i8, ptr %3, i64 8
  store double 2.000000e+00, ptr %.fca.1.insert10.fca.1.gep, align 8
  call void @buchar_sparsearray_add(ptr %64, ptr nonnull %2, ptr nonnull %3)
  %66 = load ptr, ptr @__bucle.src.13.complex_build, align 8
  store i64 1, ptr %4, align 8
  %67 = getelementptr inbounds nuw i8, ptr %4, i64 8
  store i64 1, ptr %67, align 8
  store double 2.000000e+00, ptr %5, align 8
  %.fca.1.insert6.fca.1.gep = getelementptr inbounds nuw i8, ptr %5, i64 8
  store double -1.000000e+00, ptr %.fca.1.insert6.fca.1.gep, align 8
  call void @buchar_sparsearray_add(ptr %66, ptr nonnull %4, ptr nonnull %5)
  %68 = load ptr, ptr @__bucle.src.13.complex_build, align 8
  %69 = getelementptr inbounds nuw i8, ptr %68, i64 32
  %70 = load i64, ptr %69, align 8, !tbaa !32
  %71 = tail call fastcc ptr @buchar_sparsematrix_new(i64 noundef 2, i64 noundef 2, i64 noundef 16)
  %72 = icmp eq i64 %70, 0
  br i1 %72, label %buchar_sparsematrix_finalize.specialized.1.exit, label %73

73:                                               ; preds = %entry
  %74 = load ptr, ptr %68, align 8, !tbaa !33
  %75 = load ptr, ptr %71, align 8, !tbaa !34
  %76 = icmp sgt i64 %70, 0
  br i1 %76, label %.preheader6.i, label %.loopexit7.i

.preheader6.i:                                    ; preds = %73, %89
  %77 = phi i64 [ %94, %89 ], [ 0, %73 ]
  %78 = shl i64 %77, 4
  %79 = getelementptr inbounds i8, ptr %74, i64 %78
  %80 = load i64, ptr %79, align 8, !tbaa !31
  %81 = icmp slt i64 %80, 0
  br i1 %81, label %88, label %82

82:                                               ; preds = %.preheader6.i
  %83 = getelementptr i8, ptr %79, i64 8
  %84 = load i64, ptr %83, align 8, !tbaa !31
  %85 = icmp samesign ult i64 %80, 2
  %86 = icmp ult i64 %84, 2
  %87 = select i1 %85, i1 %86, i1 false
  br i1 %87, label %89, label %88

88:                                               ; preds = %82, %.preheader6.i
  tail call void @buchar_sparse_coord_error() #31
  unreachable

89:                                               ; preds = %82
  %90 = getelementptr i64, ptr %75, i64 %80
  %91 = getelementptr i8, ptr %90, i64 8
  %92 = load i64, ptr %91, align 8, !tbaa !31
  %93 = add i64 %92, 1
  store i64 %93, ptr %91, align 8, !tbaa !31
  %94 = add nuw nsw i64 %77, 1
  %95 = icmp eq i64 %94, %70
  br i1 %95, label %.loopexit7.i, label %.preheader6.i, !llvm.loop !36

.loopexit7.i:                                     ; preds = %89, %73
  %96 = load i64, ptr %75, align 8, !tbaa !31
  br label %97

97:                                               ; preds = %97, %.loopexit7.i
  %98 = phi i64 [ %103, %97 ], [ %96, %.loopexit7.i ]
  %99 = phi i64 [ %100, %97 ], [ 0, %.loopexit7.i ]
  %100 = add nuw nsw i64 %99, 1
  %101 = getelementptr inbounds nuw i64, ptr %75, i64 %100
  %102 = load i64, ptr %101, align 8, !tbaa !31
  %103 = add i64 %102, %98
  store i64 %103, ptr %101, align 8, !tbaa !31
  %104 = icmp eq i64 %100, 2
  br i1 %104, label %105, label %97, !llvm.loop !38

105:                                              ; preds = %97
  %106 = icmp slt i64 %70, 0
  br i1 %106, label %107, label %108

107:                                              ; preds = %105
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.86, i64 noundef %70) #31
  unreachable

108:                                              ; preds = %105
  %109 = icmp samesign ugt i64 %70, 2305843009213693951
  br i1 %109, label %110, label %111

110:                                              ; preds = %108
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.86, i64 noundef %70) #31
  unreachable

111:                                              ; preds = %108
  %112 = tail call ptr @calloc(i64 noundef %70, i64 noundef 8) #32
  %113 = icmp eq ptr %112, null
  br i1 %113, label %114, label %115

114:                                              ; preds = %111
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.86) #31
  unreachable

115:                                              ; preds = %111
  %116 = icmp samesign ugt i64 %70, 1152921504606846975
  br i1 %116, label %117, label %118

117:                                              ; preds = %115
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.86, i64 noundef %70) #31
  unreachable

118:                                              ; preds = %115
  %119 = tail call ptr @calloc(i64 noundef %70, i64 noundef 16) #32
  %120 = icmp eq ptr %119, null
  br i1 %120, label %121, label %122

121:                                              ; preds = %118
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.86) #31
  unreachable

122:                                              ; preds = %118
  %123 = tail call dereferenceable_or_null(24) ptr @calloc(i64 noundef 3, i64 noundef 8) #32
  %124 = icmp eq ptr %123, null
  br i1 %124, label %125, label %126

125:                                              ; preds = %122
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.86) #31
  unreachable

126:                                              ; preds = %122
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(24) %123, ptr noundef nonnull align 1 dereferenceable(24) %75, i64 24, i1 false)
  %127 = getelementptr inbounds nuw i8, ptr %68, i64 8
  %128 = load ptr, ptr %127, align 8, !tbaa !40
  br label %133

129:                                              ; preds = %133
  %130 = tail call dereferenceable_or_null(24) ptr @calloc(i64 noundef 3, i64 noundef 8) #32
  %131 = icmp eq ptr %130, null
  br i1 %131, label %132, label %.preheader5.i

132:                                              ; preds = %129
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.86) #31
  unreachable

133:                                              ; preds = %133, %126
  %134 = phi i64 [ 0, %126 ], [ %151, %133 ]
  %135 = shl i64 %134, 4
  %136 = getelementptr inbounds i8, ptr %74, i64 %135
  %137 = load i64, ptr %136, align 8, !tbaa !31
  %138 = getelementptr inbounds i64, ptr %123, i64 %137
  %139 = load i64, ptr %138, align 8, !tbaa !31
  %140 = add i64 %139, 1
  store i64 %140, ptr %138, align 8, !tbaa !31
  %141 = getelementptr i8, ptr %136, i64 8
  %142 = load i64, ptr %141, align 8, !tbaa !31
  %143 = getelementptr inbounds i64, ptr %112, i64 %139
  store i64 %142, ptr %143, align 8, !tbaa !31
  %144 = getelementptr inbounds i8, ptr %128, i64 %135
  %145 = load double, ptr %144, align 1, !noalias !41
  %146 = getelementptr inbounds nuw i8, ptr %144, i64 8
  %147 = load double, ptr %146, align 1, !noalias !41
  %148 = shl i64 %139, 4
  %149 = getelementptr inbounds i8, ptr %119, i64 %148
  store double %145, ptr %149, align 1
  %150 = getelementptr inbounds nuw i8, ptr %149, i64 8
  store double %147, ptr %150, align 1
  %151 = add nuw nsw i64 %134, 1
  %152 = icmp eq i64 %151, %70
  br i1 %152, label %129, label %133, !llvm.loop !44

.loopexit1.i:                                     ; preds = %249, %.loopexit3.i
  %153 = phi i64 [ %162, %.loopexit3.i ], [ %250, %249 ]
  %154 = icmp eq i64 %163, 2
  br i1 %154, label %155, label %.preheader5.i, !llvm.loop !45

155:                                              ; preds = %.loopexit1.i
  %156 = getelementptr inbounds nuw i8, ptr %130, i64 16
  store i64 %153, ptr %156, align 8, !tbaa !31
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(24) %75, ptr noundef nonnull align 1 dereferenceable(24) %130, i64 24, i1 false)
  tail call void @free(ptr noundef %130)
  tail call void @free(ptr noundef %123)
  %157 = getelementptr inbounds nuw i8, ptr %71, i64 8
  store ptr %112, ptr %157, align 8, !tbaa !46
  %158 = getelementptr inbounds nuw i8, ptr %71, i64 16
  store ptr %119, ptr %158, align 8, !tbaa !47
  %159 = getelementptr inbounds nuw i8, ptr %71, i64 40
  store i64 %153, ptr %159, align 8, !tbaa !48
  br label %buchar_sparsematrix_finalize.specialized.1.exit

.preheader5.i:                                    ; preds = %129, %.loopexit1.i
  %160 = phi i64 [ %165, %.loopexit1.i ], [ %96, %129 ]
  %161 = phi i64 [ 1, %.loopexit1.i ], [ 0, %129 ]
  %162 = phi i64 [ %153, %.loopexit1.i ], [ 0, %129 ]
  %163 = add nuw nsw i64 %161, 1
  %164 = getelementptr inbounds nuw i64, ptr %75, i64 %163
  %165 = load i64, ptr %164, align 8, !tbaa !31
  %166 = getelementptr inbounds nuw i64, ptr %130, i64 %161
  store i64 %162, ptr %166, align 8, !tbaa !31
  %167 = icmp slt i64 %160, %165
  br i1 %167, label %.preheader4.i, label %.loopexit3.i

.preheader4.i:                                    ; preds = %.preheader5.i, %.loopexit.i
  %168 = phi i64 [ %191, %.loopexit.i ], [ %160, %.preheader5.i ]
  %169 = icmp sgt i64 %168, %160
  br i1 %169, label %170, label %.loopexit.i

170:                                              ; preds = %.preheader4.i
  %171 = getelementptr inbounds i64, ptr %112, i64 %168
  %172 = load i64, ptr %171, align 8, !tbaa !31
  br label %173

173:                                              ; preds = %179, %170
  %174 = phi i64 [ %175, %179 ], [ %168, %170 ]
  %175 = add nsw i64 %174, -1
  %176 = getelementptr inbounds i64, ptr %112, i64 %175
  %177 = load i64, ptr %176, align 8, !tbaa !31
  %178 = icmp slt i64 %172, %177
  br i1 %178, label %179, label %.loopexit.i

179:                                              ; preds = %173
  %180 = getelementptr inbounds i64, ptr %112, i64 %174
  store i64 %177, ptr %180, align 8, !tbaa !31
  store i64 %172, ptr %176, align 8, !tbaa !31
  %181 = shl i64 %174, 4
  %182 = getelementptr inbounds i8, ptr %119, i64 %181
  %183 = load i64, ptr %182, align 1, !noalias !49
  %184 = getelementptr inbounds nuw i8, ptr %182, i64 8
  %185 = load i64, ptr %184, align 1, !noalias !49
  %186 = shl i64 %175, 4
  %187 = getelementptr inbounds i8, ptr %119, i64 %186
  %188 = getelementptr inbounds nuw i8, ptr %187, i64 8
  %189 = load <2 x i64>, ptr %187, align 1, !noalias !52
  store <2 x i64> %189, ptr %182, align 1
  store i64 %183, ptr %187, align 1
  store i64 %185, ptr %188, align 1
  %190 = icmp sgt i64 %175, %160
  br i1 %190, label %173, label %.loopexit.i, !llvm.loop !53

.loopexit.i:                                      ; preds = %179, %173, %.preheader4.i
  %191 = add nsw i64 %168, 1
  %192 = icmp eq i64 %191, %165
  br i1 %192, label %.preheader2.i, label %.preheader4.i, !llvm.loop !54

.loopexit3.i:                                     ; preds = %227, %.preheader5.i
  %193 = phi i64 [ %162, %.preheader5.i ], [ %228, %227 ]
  %194 = icmp slt i64 %162, %193
  br i1 %194, label %.preheader.i, label %.loopexit1.i

.preheader2.i:                                    ; preds = %.loopexit.i, %227
  %195 = phi i64 [ %229, %227 ], [ %160, %.loopexit.i ]
  %196 = phi i64 [ %228, %227 ], [ %162, %.loopexit.i ]
  %197 = getelementptr inbounds i64, ptr %112, i64 %195
  %198 = load i64, ptr %197, align 8, !tbaa !31
  %199 = shl i64 %195, 4
  %200 = getelementptr inbounds i8, ptr %119, i64 %199
  %201 = load double, ptr %200, align 1, !noalias !55
  %202 = getelementptr inbounds nuw i8, ptr %200, i64 8
  %203 = load double, ptr %202, align 1, !noalias !55
  %204 = icmp sgt i64 %196, %162
  br i1 %204, label %205, label %221

205:                                              ; preds = %.preheader2.i
  %206 = add nsw i64 %196, -1
  %207 = getelementptr inbounds i64, ptr %112, i64 %206
  %208 = load i64, ptr %207, align 8, !tbaa !31
  %209 = icmp eq i64 %208, %198
  br i1 %209, label %210, label %221

210:                                              ; preds = %205
  %211 = shl i64 %206, 4
  %212 = getelementptr inbounds i8, ptr %119, i64 %211
  %213 = load double, ptr %212, align 1, !noalias !58
  %214 = getelementptr inbounds nuw i8, ptr %212, i64 8
  %215 = load double, ptr %214, align 1, !noalias !58
  %216 = insertelement <2 x double> poison, double %201, i64 0
  %217 = insertelement <2 x double> %216, double %203, i64 1
  %218 = insertelement <2 x double> poison, double %213, i64 0
  %219 = insertelement <2 x double> %218, double %215, i64 1
  %220 = fadd <2 x double> %217, %219
  store <2 x double> %220, ptr %212, align 1
  br label %227

221:                                              ; preds = %205, %.preheader2.i
  %222 = getelementptr inbounds i64, ptr %112, i64 %196
  store i64 %198, ptr %222, align 8, !tbaa !31
  %223 = shl i64 %196, 4
  %224 = getelementptr inbounds i8, ptr %119, i64 %223
  store double %201, ptr %224, align 1
  %225 = getelementptr inbounds nuw i8, ptr %224, i64 8
  store double %203, ptr %225, align 1
  %226 = add i64 %196, 1
  br label %227

227:                                              ; preds = %221, %210
  %228 = phi i64 [ %226, %221 ], [ %196, %210 ]
  %229 = add nsw i64 %195, 1
  %230 = icmp eq i64 %229, %165
  br i1 %230, label %.loopexit3.i, label %.preheader2.i, !llvm.loop !61

.preheader.i:                                     ; preds = %.loopexit3.i, %249
  %231 = phi i64 [ %251, %249 ], [ %162, %.loopexit3.i ]
  %232 = phi i64 [ %250, %249 ], [ %162, %.loopexit3.i ]
  %233 = shl i64 %231, 4
  %234 = getelementptr inbounds i8, ptr %119, i64 %233
  %235 = load double, ptr %234, align 1, !noalias !62
  %236 = getelementptr inbounds nuw i8, ptr %234, i64 8
  %237 = load double, ptr %236, align 1, !noalias !62
  %238 = fcmp oeq double %235, 0.000000e+00
  %239 = fcmp oeq double %237, 0.000000e+00
  %240 = select i1 %238, i1 %239, i1 false
  br i1 %240, label %249, label %241

241:                                              ; preds = %.preheader.i
  %242 = getelementptr inbounds i64, ptr %112, i64 %231
  %243 = load i64, ptr %242, align 8, !tbaa !31
  %244 = getelementptr inbounds i64, ptr %112, i64 %232
  store i64 %243, ptr %244, align 8, !tbaa !31
  %245 = shl i64 %232, 4
  %246 = getelementptr inbounds i8, ptr %119, i64 %245
  store double %235, ptr %246, align 1
  %247 = getelementptr inbounds nuw i8, ptr %246, i64 8
  store double %237, ptr %247, align 1
  %248 = add i64 %232, 1
  br label %249

249:                                              ; preds = %241, %.preheader.i
  %250 = phi i64 [ %248, %241 ], [ %232, %.preheader.i ]
  %251 = add nsw i64 %231, 1
  %252 = icmp eq i64 %251, %193
  br i1 %252, label %.loopexit1.i, label %.preheader.i, !llvm.loop !65

buchar_sparsematrix_finalize.specialized.1.exit:  ; preds = %entry, %155
  store ptr %71, ptr @__bucle.src.14.complex_matrix, align 8
  %253 = tail call ptr @buchar_sparsearray_new(i64 2, i64 8)
  %254 = getelementptr inbounds nuw i8, ptr %253, i64 16
  %255 = load ptr, ptr %254, align 8, !tbaa !26
  store i64 2, ptr %255, align 8, !tbaa !31
  %256 = getelementptr inbounds nuw i8, ptr %255, i64 8
  store i64 2, ptr %256, align 8, !tbaa !31
  store ptr %253, ptr @__bucle.src.13.integer_build, align 8
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %6, i8 0, i64 16, i1 false)
  store i64 3, ptr %7, align 8
  call void @buchar_sparsearray_add(ptr nonnull %253, ptr nonnull %6, ptr nonnull %7)
  %257 = load ptr, ptr @__bucle.src.13.integer_build, align 8
  store i64 0, ptr %8, align 8
  %258 = getelementptr inbounds nuw i8, ptr %8, i64 8
  store i64 1, ptr %258, align 8
  store i64 4, ptr %9, align 8
  call void @buchar_sparsearray_add(ptr %257, ptr nonnull %8, ptr nonnull %9)
  %259 = load ptr, ptr @__bucle.src.13.integer_build, align 8
  store i64 1, ptr %10, align 8
  %260 = getelementptr inbounds nuw i8, ptr %10, i64 8
  store i64 0, ptr %260, align 8
  store i64 5, ptr %11, align 8
  call void @buchar_sparsearray_add(ptr %259, ptr nonnull %10, ptr nonnull %11)
  %261 = load ptr, ptr @__bucle.src.13.integer_build, align 8
  %262 = getelementptr inbounds nuw i8, ptr %261, i64 32
  %263 = load i64, ptr %262, align 8, !tbaa !32
  %264 = tail call fastcc ptr @buchar_sparsematrix_new(i64 noundef 2, i64 noundef 2, i64 noundef 8)
  %265 = icmp eq i64 %263, 0
  br i1 %265, label %buchar_sparsematrix_finalize.specialized.2.exit, label %266

266:                                              ; preds = %buchar_sparsematrix_finalize.specialized.1.exit
  %267 = load ptr, ptr %261, align 8, !tbaa !33
  %268 = load ptr, ptr %264, align 8, !tbaa !34
  %269 = icmp sgt i64 %263, 0
  br i1 %269, label %.preheader6.i234, label %.loopexit7.i226

.preheader6.i234:                                 ; preds = %266, %282
  %270 = phi i64 [ %287, %282 ], [ 0, %266 ]
  %271 = shl i64 %270, 4
  %272 = getelementptr inbounds i8, ptr %267, i64 %271
  %273 = load i64, ptr %272, align 8, !tbaa !31
  %274 = icmp slt i64 %273, 0
  br i1 %274, label %281, label %275

275:                                              ; preds = %.preheader6.i234
  %276 = getelementptr i8, ptr %272, i64 8
  %277 = load i64, ptr %276, align 8, !tbaa !31
  %278 = icmp samesign ult i64 %273, 2
  %279 = icmp ult i64 %277, 2
  %280 = select i1 %278, i1 %279, i1 false
  br i1 %280, label %282, label %281

281:                                              ; preds = %275, %.preheader6.i234
  tail call void @buchar_sparse_coord_error() #31
  unreachable

282:                                              ; preds = %275
  %283 = getelementptr i64, ptr %268, i64 %273
  %284 = getelementptr i8, ptr %283, i64 8
  %285 = load i64, ptr %284, align 8, !tbaa !31
  %286 = add i64 %285, 1
  store i64 %286, ptr %284, align 8, !tbaa !31
  %287 = add nuw nsw i64 %270, 1
  %288 = icmp eq i64 %287, %263
  br i1 %288, label %.loopexit7.i226, label %.preheader6.i234, !llvm.loop !66

.loopexit7.i226:                                  ; preds = %282, %266
  %289 = load i64, ptr %268, align 8, !tbaa !31
  br label %290

290:                                              ; preds = %290, %.loopexit7.i226
  %291 = phi i64 [ %296, %290 ], [ %289, %.loopexit7.i226 ]
  %292 = phi i64 [ %293, %290 ], [ 0, %.loopexit7.i226 ]
  %293 = add nuw nsw i64 %292, 1
  %294 = getelementptr inbounds nuw i64, ptr %268, i64 %293
  %295 = load i64, ptr %294, align 8, !tbaa !31
  %296 = add i64 %295, %291
  store i64 %296, ptr %294, align 8, !tbaa !31
  %297 = icmp eq i64 %293, 2
  br i1 %297, label %298, label %290, !llvm.loop !67

298:                                              ; preds = %290
  %299 = icmp slt i64 %263, 0
  br i1 %299, label %300, label %301

300:                                              ; preds = %298
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.86, i64 noundef %263) #31
  unreachable

301:                                              ; preds = %298
  %302 = icmp samesign ugt i64 %263, 2305843009213693951
  br i1 %302, label %303, label %304

303:                                              ; preds = %301
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.86, i64 noundef %263) #31
  unreachable

304:                                              ; preds = %301
  %305 = tail call ptr @calloc(i64 noundef %263, i64 noundef 8) #32
  %306 = icmp eq ptr %305, null
  br i1 %306, label %307, label %308

307:                                              ; preds = %304
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.86) #31
  unreachable

308:                                              ; preds = %304
  %309 = tail call ptr @calloc(i64 noundef %263, i64 noundef 8) #32
  %310 = icmp eq ptr %309, null
  br i1 %310, label %311, label %312

311:                                              ; preds = %308
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.86) #31
  unreachable

312:                                              ; preds = %308
  %313 = tail call dereferenceable_or_null(24) ptr @calloc(i64 noundef 3, i64 noundef 8) #32
  %314 = icmp eq ptr %313, null
  br i1 %314, label %315, label %316

315:                                              ; preds = %312
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.86) #31
  unreachable

316:                                              ; preds = %312
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(24) %313, ptr noundef nonnull align 1 dereferenceable(24) %268, i64 24, i1 false)
  %317 = getelementptr inbounds nuw i8, ptr %261, i64 8
  %318 = load ptr, ptr %317, align 8, !tbaa !40
  br label %323

319:                                              ; preds = %323
  %320 = tail call dereferenceable_or_null(24) ptr @calloc(i64 noundef 3, i64 noundef 8) #32
  %321 = icmp eq ptr %320, null
  br i1 %321, label %322, label %.preheader5.i227

322:                                              ; preds = %319
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.86) #31
  unreachable

323:                                              ; preds = %323, %316
  %324 = phi i64 [ 0, %316 ], [ %339, %323 ]
  %325 = shl i64 %324, 4
  %326 = getelementptr inbounds i8, ptr %267, i64 %325
  %327 = load i64, ptr %326, align 8, !tbaa !31
  %328 = getelementptr inbounds i64, ptr %313, i64 %327
  %329 = load i64, ptr %328, align 8, !tbaa !31
  %330 = add i64 %329, 1
  store i64 %330, ptr %328, align 8, !tbaa !31
  %331 = getelementptr i8, ptr %326, i64 8
  %332 = load i64, ptr %331, align 8, !tbaa !31
  %333 = getelementptr inbounds i64, ptr %305, i64 %329
  store i64 %332, ptr %333, align 8, !tbaa !31
  %334 = shl i64 %324, 3
  %335 = getelementptr inbounds i8, ptr %318, i64 %334
  %336 = load i64, ptr %335, align 1, !noalias !68
  %337 = shl i64 %329, 3
  %338 = getelementptr inbounds i8, ptr %309, i64 %337
  store i64 %336, ptr %338, align 1
  %339 = add nuw nsw i64 %324, 1
  %340 = icmp eq i64 %339, %263
  br i1 %340, label %319, label %323, !llvm.loop !71

.loopexit1.i229:                                  ; preds = %420, %.loopexit3.i228
  %341 = phi i64 [ %350, %.loopexit3.i228 ], [ %421, %420 ]
  %342 = icmp eq i64 %351, 2
  br i1 %342, label %343, label %.preheader5.i227, !llvm.loop !72

343:                                              ; preds = %.loopexit1.i229
  %344 = getelementptr inbounds nuw i8, ptr %320, i64 16
  store i64 %341, ptr %344, align 8, !tbaa !31
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(24) %268, ptr noundef nonnull align 1 dereferenceable(24) %320, i64 24, i1 false)
  tail call void @free(ptr noundef %320)
  tail call void @free(ptr noundef %313)
  %345 = getelementptr inbounds nuw i8, ptr %264, i64 8
  store ptr %305, ptr %345, align 8, !tbaa !46
  %346 = getelementptr inbounds nuw i8, ptr %264, i64 16
  store ptr %309, ptr %346, align 8, !tbaa !47
  %347 = getelementptr inbounds nuw i8, ptr %264, i64 40
  store i64 %341, ptr %347, align 8, !tbaa !48
  br label %buchar_sparsematrix_finalize.specialized.2.exit

.preheader5.i227:                                 ; preds = %319, %.loopexit1.i229
  %348 = phi i64 [ %353, %.loopexit1.i229 ], [ %289, %319 ]
  %349 = phi i64 [ 1, %.loopexit1.i229 ], [ 0, %319 ]
  %350 = phi i64 [ %341, %.loopexit1.i229 ], [ 0, %319 ]
  %351 = add nuw nsw i64 %349, 1
  %352 = getelementptr inbounds nuw i64, ptr %268, i64 %351
  %353 = load i64, ptr %352, align 8, !tbaa !31
  %354 = getelementptr inbounds nuw i64, ptr %320, i64 %349
  store i64 %350, ptr %354, align 8, !tbaa !31
  %355 = icmp slt i64 %348, %353
  br i1 %355, label %.preheader4.i231, label %.loopexit3.i228

.preheader4.i231:                                 ; preds = %.preheader5.i227, %.loopexit.i232
  %356 = phi i64 [ %376, %.loopexit.i232 ], [ %348, %.preheader5.i227 ]
  %357 = icmp sgt i64 %356, %348
  br i1 %357, label %358, label %.loopexit.i232

358:                                              ; preds = %.preheader4.i231
  %359 = getelementptr inbounds i64, ptr %305, i64 %356
  %360 = load i64, ptr %359, align 8, !tbaa !31
  br label %361

361:                                              ; preds = %367, %358
  %362 = phi i64 [ %363, %367 ], [ %356, %358 ]
  %363 = add nsw i64 %362, -1
  %364 = getelementptr inbounds i64, ptr %305, i64 %363
  %365 = load i64, ptr %364, align 8, !tbaa !31
  %366 = icmp slt i64 %360, %365
  br i1 %366, label %367, label %.loopexit.i232

367:                                              ; preds = %361
  %368 = getelementptr inbounds i64, ptr %305, i64 %362
  store i64 %365, ptr %368, align 8, !tbaa !31
  store i64 %360, ptr %364, align 8, !tbaa !31
  %369 = shl i64 %362, 3
  %370 = getelementptr inbounds i8, ptr %309, i64 %369
  %371 = load i64, ptr %370, align 1, !noalias !73
  %372 = shl i64 %363, 3
  %373 = getelementptr inbounds i8, ptr %309, i64 %372
  %374 = load i64, ptr %373, align 1, !noalias !76
  store i64 %374, ptr %370, align 1
  store i64 %371, ptr %373, align 1
  %375 = icmp sgt i64 %363, %348
  br i1 %375, label %361, label %.loopexit.i232, !llvm.loop !79

.loopexit.i232:                                   ; preds = %367, %361, %.preheader4.i231
  %376 = add nsw i64 %356, 1
  %377 = icmp eq i64 %376, %353
  br i1 %377, label %.preheader2.i233, label %.preheader4.i231, !llvm.loop !80

.loopexit3.i228:                                  ; preds = %403, %.preheader5.i227
  %378 = phi i64 [ %350, %.preheader5.i227 ], [ %404, %403 ]
  %379 = icmp slt i64 %350, %378
  br i1 %379, label %.preheader.i230, label %.loopexit1.i229

.preheader2.i233:                                 ; preds = %.loopexit.i232, %403
  %380 = phi i64 [ %405, %403 ], [ %348, %.loopexit.i232 ]
  %381 = phi i64 [ %404, %403 ], [ %350, %.loopexit.i232 ]
  %382 = getelementptr inbounds i64, ptr %305, i64 %380
  %383 = load i64, ptr %382, align 8, !tbaa !31
  %384 = shl i64 %380, 3
  %385 = getelementptr inbounds i8, ptr %309, i64 %384
  %386 = load i64, ptr %385, align 1, !noalias !81
  %387 = icmp sgt i64 %381, %350
  br i1 %387, label %388, label %398

388:                                              ; preds = %.preheader2.i233
  %389 = add nsw i64 %381, -1
  %390 = getelementptr inbounds i64, ptr %305, i64 %389
  %391 = load i64, ptr %390, align 8, !tbaa !31
  %392 = icmp eq i64 %391, %383
  br i1 %392, label %393, label %398

393:                                              ; preds = %388
  %394 = shl i64 %389, 3
  %395 = getelementptr inbounds i8, ptr %309, i64 %394
  %396 = load i64, ptr %395, align 1, !noalias !84
  %397 = add i64 %396, %386
  store i64 %397, ptr %395, align 1
  br label %403

398:                                              ; preds = %388, %.preheader2.i233
  %399 = getelementptr inbounds i64, ptr %305, i64 %381
  store i64 %383, ptr %399, align 8, !tbaa !31
  %400 = shl i64 %381, 3
  %401 = getelementptr inbounds i8, ptr %309, i64 %400
  store i64 %386, ptr %401, align 1
  %402 = add i64 %381, 1
  br label %403

403:                                              ; preds = %398, %393
  %404 = phi i64 [ %402, %398 ], [ %381, %393 ]
  %405 = add nsw i64 %380, 1
  %406 = icmp eq i64 %405, %353
  br i1 %406, label %.loopexit3.i228, label %.preheader2.i233, !llvm.loop !87

.preheader.i230:                                  ; preds = %.loopexit3.i228, %420
  %407 = phi i64 [ %422, %420 ], [ %350, %.loopexit3.i228 ]
  %408 = phi i64 [ %421, %420 ], [ %350, %.loopexit3.i228 ]
  %409 = shl i64 %407, 3
  %410 = getelementptr inbounds i8, ptr %309, i64 %409
  %411 = load i64, ptr %410, align 1, !noalias !88
  %412 = icmp eq i64 %411, 0
  br i1 %412, label %420, label %413

413:                                              ; preds = %.preheader.i230
  %414 = getelementptr inbounds i64, ptr %305, i64 %407
  %415 = load i64, ptr %414, align 8, !tbaa !31
  %416 = getelementptr inbounds i64, ptr %305, i64 %408
  store i64 %415, ptr %416, align 8, !tbaa !31
  %417 = shl i64 %408, 3
  %418 = getelementptr inbounds i8, ptr %309, i64 %417
  store i64 %411, ptr %418, align 1
  %419 = add i64 %408, 1
  br label %420

420:                                              ; preds = %413, %.preheader.i230
  %421 = phi i64 [ %419, %413 ], [ %408, %.preheader.i230 ]
  %422 = add nsw i64 %407, 1
  %423 = icmp eq i64 %422, %378
  br i1 %423, label %.loopexit1.i229, label %.preheader.i230, !llvm.loop !91

buchar_sparsematrix_finalize.specialized.2.exit:  ; preds = %buchar_sparsematrix_finalize.specialized.1.exit, %343
  store ptr %264, ptr @__bucle.src.14.integer_matrix, align 8
  %424 = tail call ptr @buchar_dynarray_new(i64 1, i64 8)
  %425 = getelementptr inbounds nuw i8, ptr %424, i64 8
  %426 = load ptr, ptr %425, align 8, !tbaa !92
  store i64 2, ptr %426, align 8, !tbaa !31
  tail call void @buchar_dynarray_commit(ptr nonnull %424)
  %427 = load ptr, ptr %424, align 8, !tbaa !94
  %428 = getelementptr inbounds nuw i8, ptr %424, i64 32
  store i64 2, ptr %427, align 4
  %429 = load ptr, ptr %424, align 8, !tbaa !94
  %430 = load i64, ptr %428, align 8, !tbaa !95
  %431 = getelementptr inbounds i8, ptr %429, i64 %430
  store i64 3, ptr %431, align 4
  store ptr %424, ptr @__bucle.src.14.integer_vector, align 8
  %432 = tail call ptr @buchar_dynarray_new(i64 1, i64 16)
  %433 = getelementptr inbounds nuw i8, ptr %432, i64 8
  %434 = load ptr, ptr %433, align 8, !tbaa !92
  store i64 2, ptr %434, align 8, !tbaa !31
  tail call void @buchar_dynarray_commit(ptr nonnull %432)
  %435 = load ptr, ptr %432, align 8, !tbaa !94
  %436 = getelementptr inbounds nuw i8, ptr %432, i64 32
  store double 1.000000e+00, ptr %435, align 8
  %.repack118 = getelementptr inbounds nuw i8, ptr %435, i64 8
  store double 1.000000e+00, ptr %.repack118, align 8
  %437 = load ptr, ptr %432, align 8, !tbaa !94
  %438 = load i64, ptr %436, align 8, !tbaa !95
  %439 = getelementptr inbounds i8, ptr %437, i64 %438
  store double 2.000000e+00, ptr %439, align 8
  %.repack119 = getelementptr inbounds nuw i8, ptr %439, i64 8
  store double 0.000000e+00, ptr %.repack119, align 8
  store ptr %432, ptr @__bucle.src.14.complex_vector, align 8
  %440 = load ptr, ptr @__bucle.src.14.complex_matrix, align 8
  %441 = load ptr, ptr @__bucle.src.14.integer_vector, align 8
  %442 = getelementptr inbounds nuw i8, ptr %440, i64 32
  %443 = load i64, ptr %442, align 4
  %444 = getelementptr inbounds nuw i8, ptr %441, i64 8
  %445 = load ptr, ptr %444, align 8, !tbaa !92
  %446 = load i64, ptr %445, align 8, !tbaa !31
  %.not = icmp eq i64 %446, %443
  br i1 %.not, label %linalg.extent.ok1, label %linalg.extent.err0

linalg.extent.err0:                               ; preds = %buchar_sparsematrix_finalize.specialized.2.exit
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.524, ptr nonnull @.str.lit.203, i64 %443, i64 %446)
  unreachable

linalg.extent.ok1:                                ; preds = %buchar_sparsematrix_finalize.specialized.2.exit
  %447 = getelementptr inbounds nuw i8, ptr %440, i64 24
  %448 = load i64, ptr %447, align 4
  %449 = tail call ptr @buchar_dynarray_new(i64 1, i64 16)
  %450 = getelementptr inbounds nuw i8, ptr %449, i64 8
  %451 = load ptr, ptr %450, align 8, !tbaa !92
  store i64 %448, ptr %451, align 8, !tbaa !31
  tail call void @buchar_dynarray_commit(ptr nonnull %449)
  %452 = load ptr, ptr %449, align 8, !tbaa !94
  %453 = load ptr, ptr %440, align 8
  %454 = getelementptr inbounds nuw i8, ptr %440, i64 8
  %455 = load ptr, ptr %454, align 8
  %456 = getelementptr inbounds nuw i8, ptr %440, i64 16
  %457 = load ptr, ptr %456, align 8
  %458 = load ptr, ptr %441, align 8, !tbaa !94
  tail call void @llvm.experimental.noalias.scope.decl(metadata !96)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !99)
  %459 = icmp sgt i64 %448, 0
  br i1 %459, label %460, label %buchar_linalg_spmv_c128.exit

460:                                              ; preds = %linalg.extent.ok1
  %461 = load i64, ptr %453, align 8, !tbaa !31, !alias.scope !96, !noalias !99
  br label %462

462:                                              ; preds = %.loopexit.i235, %460
  %463 = phi i64 [ %467, %.loopexit.i235 ], [ %461, %460 ]
  %464 = phi i64 [ %465, %.loopexit.i235 ], [ 0, %460 ]
  %465 = add nuw nsw i64 %464, 1
  %466 = getelementptr inbounds nuw i64, ptr %453, i64 %465
  %467 = load i64, ptr %466, align 8, !tbaa !31, !alias.scope !96, !noalias !99
  %468 = icmp slt i64 %463, %467
  br i1 %468, label %.preheader.i236, label %.loopexit.i235

.loopexit.i235:                                   ; preds = %.preheader.i236, %462
  %469 = phi <2 x double> [ zeroinitializer, %462 ], [ %489, %.preheader.i236 ]
  %470 = getelementptr inbounds nuw { double, double }, ptr %452, i64 %464
  store <2 x double> %469, ptr %470, align 8, !tbaa !101, !noalias !103
  %471 = icmp eq i64 %465, %448
  br i1 %471, label %buchar_linalg_spmv_c128.exit, label %462, !llvm.loop !104

.preheader.i236:                                  ; preds = %462, %.preheader.i236
  %472 = phi i64 [ %490, %.preheader.i236 ], [ %463, %462 ]
  %473 = phi <2 x double> [ %489, %.preheader.i236 ], [ zeroinitializer, %462 ]
  %474 = getelementptr inbounds { double, double }, ptr %457, i64 %472
  %475 = load <2 x double>, ptr %474, align 8, !tbaa !101, !noalias !103
  %476 = getelementptr inbounds i64, ptr %455, i64 %472
  %477 = load i64, ptr %476, align 8, !tbaa !31, !alias.scope !99, !noalias !96
  %478 = getelementptr inbounds i64, ptr %458, i64 %477
  %479 = load i64, ptr %478, align 8, !tbaa !31, !noalias !105
  %480 = sitofp i64 %479 to double
  %481 = insertelement <2 x double> poison, double %480, i64 0
  %482 = shufflevector <2 x double> %481, <2 x double> poison, <2 x i32> zeroinitializer
  %483 = fmul <2 x double> %475, %482
  %484 = fmul <2 x double> %475, zeroinitializer
  %485 = shufflevector <2 x double> %484, <2 x double> poison, <2 x i32> <i32 1, i32 0>
  %486 = fsub <2 x double> %483, %485
  %487 = fadd <2 x double> %485, %483
  %488 = shufflevector <2 x double> %486, <2 x double> %487, <2 x i32> <i32 0, i32 3>
  %489 = fadd <2 x double> %473, %488
  %490 = add nsw i64 %472, 1
  %491 = icmp eq i64 %490, %467
  br i1 %491, label %.loopexit.i235, label %.preheader.i236, !llvm.loop !108

buchar_linalg_spmv_c128.exit:                     ; preds = %.loopexit.i235, %linalg.extent.ok1
  store ptr %449, ptr @__bucle.src.15.complex_product, align 8
  %492 = load ptr, ptr @__bucle.src.14.integer_matrix, align 8
  %493 = load ptr, ptr @__bucle.src.14.complex_vector, align 8
  %494 = getelementptr inbounds nuw i8, ptr %492, i64 32
  %495 = load i64, ptr %494, align 4
  %496 = getelementptr inbounds nuw i8, ptr %493, i64 8
  %497 = load ptr, ptr %496, align 8, !tbaa !92
  %498 = load i64, ptr %497, align 8, !tbaa !31
  %.not120 = icmp eq i64 %498, %495
  br i1 %.not120, label %linalg.extent.ok3, label %linalg.extent.err2

linalg.extent.err2:                               ; preds = %buchar_linalg_spmv_c128.exit
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.524, ptr nonnull @.str.lit.203, i64 %495, i64 %498)
  unreachable

linalg.extent.ok3:                                ; preds = %buchar_linalg_spmv_c128.exit
  %499 = getelementptr inbounds nuw i8, ptr %492, i64 24
  %500 = load i64, ptr %499, align 4
  %501 = tail call ptr @buchar_dynarray_new(i64 1, i64 16)
  %502 = getelementptr inbounds nuw i8, ptr %501, i64 8
  %503 = load ptr, ptr %502, align 8, !tbaa !92
  store i64 %500, ptr %503, align 8, !tbaa !31
  tail call void @buchar_dynarray_commit(ptr nonnull %501)
  %504 = load ptr, ptr %501, align 8, !tbaa !94
  %505 = load ptr, ptr %492, align 8
  %506 = getelementptr inbounds nuw i8, ptr %492, i64 8
  %507 = load ptr, ptr %506, align 8
  %508 = getelementptr inbounds nuw i8, ptr %492, i64 16
  %509 = load ptr, ptr %508, align 8
  %510 = load ptr, ptr %493, align 8, !tbaa !94
  tail call void @llvm.experimental.noalias.scope.decl(metadata !109)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !112)
  %511 = icmp sgt i64 %500, 0
  br i1 %511, label %512, label %buchar_linalg_spmv_c128.exit239

512:                                              ; preds = %linalg.extent.ok3
  %513 = load i64, ptr %505, align 8, !tbaa !31, !alias.scope !109, !noalias !112
  br label %514

514:                                              ; preds = %.loopexit.i237, %512
  %515 = phi i64 [ %519, %.loopexit.i237 ], [ %513, %512 ]
  %516 = phi i64 [ %517, %.loopexit.i237 ], [ 0, %512 ]
  %517 = add nuw nsw i64 %516, 1
  %518 = getelementptr inbounds nuw i64, ptr %505, i64 %517
  %519 = load i64, ptr %518, align 8, !tbaa !31, !alias.scope !109, !noalias !112
  %520 = icmp slt i64 %515, %519
  br i1 %520, label %.preheader.i238, label %.loopexit.i237

.loopexit.i237:                                   ; preds = %.preheader.i238, %514
  %521 = phi <2 x double> [ zeroinitializer, %514 ], [ %546, %.preheader.i238 ]
  %522 = getelementptr inbounds nuw { double, double }, ptr %504, i64 %516
  store <2 x double> %521, ptr %522, align 8, !tbaa !101, !noalias !114
  %523 = icmp eq i64 %517, %500
  br i1 %523, label %buchar_linalg_spmv_c128.exit239, label %514, !llvm.loop !104

.preheader.i238:                                  ; preds = %514, %.preheader.i238
  %524 = phi i64 [ %547, %.preheader.i238 ], [ %515, %514 ]
  %525 = phi <2 x double> [ %546, %.preheader.i238 ], [ zeroinitializer, %514 ]
  %526 = getelementptr inbounds i64, ptr %509, i64 %524
  %527 = load i64, ptr %526, align 8, !tbaa !31, !noalias !115
  %528 = sitofp i64 %527 to double
  %529 = insertelement <2 x double> <double poison, double 0.000000e+00>, double %528, i64 0
  %530 = getelementptr inbounds i64, ptr %507, i64 %524
  %531 = load i64, ptr %530, align 8, !tbaa !31, !alias.scope !112, !noalias !109
  %532 = getelementptr inbounds { double, double }, ptr %510, i64 %531
  %533 = load double, ptr %532, align 8, !tbaa !101, !noalias !114
  %534 = getelementptr inbounds nuw i8, ptr %532, i64 8
  %535 = load double, ptr %534, align 8, !tbaa !101, !noalias !114
  %536 = insertelement <2 x double> poison, double %533, i64 0
  %537 = shufflevector <2 x double> %536, <2 x double> poison, <2 x i32> zeroinitializer
  %538 = fmul <2 x double> %529, %537
  %539 = insertelement <2 x double> poison, double %535, i64 0
  %540 = shufflevector <2 x double> %529, <2 x double> poison, <2 x i32> <i32 1, i32 0>
  %541 = shufflevector <2 x double> %539, <2 x double> poison, <2 x i32> zeroinitializer
  %542 = fmul <2 x double> %540, %541
  %543 = fsub <2 x double> %538, %542
  %544 = fadd <2 x double> %538, %542
  %545 = shufflevector <2 x double> %543, <2 x double> %544, <2 x i32> <i32 0, i32 3>
  %546 = fadd <2 x double> %525, %545
  %547 = add nsw i64 %524, 1
  %548 = icmp eq i64 %547, %519
  br i1 %548, label %.loopexit.i237, label %.preheader.i238, !llvm.loop !108

buchar_linalg_spmv_c128.exit239:                  ; preds = %.loopexit.i237, %linalg.extent.ok3
  store ptr %501, ptr @__bucle.src.13.mixed_product, align 8
  %549 = load ptr, ptr @__bucle.src.15.complex_product, align 8
  %550 = getelementptr inbounds nuw i8, ptr %549, i64 8
  %551 = load ptr, ptr %550, align 8, !tbaa !92
  %552 = load i64, ptr %551, align 8, !tbaa !31
  %553 = icmp sgt i64 %552, 0
  br i1 %553, label %buchar_dynarray_addr1.exit, label %554

554:                                              ; preds = %buchar_linalg_spmv_c128.exit239
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 0, i64 noundef %552)
  unreachable

buchar_dynarray_addr1.exit:                       ; preds = %buchar_linalg_spmv_c128.exit239
  %555 = load ptr, ptr %549, align 8, !tbaa !94
  %.unpack = load double, ptr %555, align 8
  %.elt121 = getelementptr inbounds nuw i8, ptr %555, i64 8
  %.unpack122 = load double, ptr %.elt121, align 8
  %556 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack) #31
  %557 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack122) #31
  %putchar.i = tail call i32 @putchar(i32 105)
  %putchar.i240 = tail call i32 @putchar(i32 10)
  %558 = load ptr, ptr @__bucle.src.15.complex_product, align 8
  %559 = getelementptr inbounds nuw i8, ptr %558, i64 8
  %560 = load ptr, ptr %559, align 8, !tbaa !92
  %561 = load i64, ptr %560, align 8, !tbaa !31
  %562 = icmp sgt i64 %561, 1
  br i1 %562, label %buchar_dynarray_addr1.exit241, label %563

563:                                              ; preds = %buchar_dynarray_addr1.exit
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 1, i64 noundef %561)
  unreachable

buchar_dynarray_addr1.exit241:                    ; preds = %buchar_dynarray_addr1.exit
  %564 = load ptr, ptr %558, align 8, !tbaa !94
  %565 = getelementptr inbounds nuw i8, ptr %558, i64 32
  %566 = load i64, ptr %565, align 8, !tbaa !95
  %567 = getelementptr inbounds i8, ptr %564, i64 %566
  %.unpack125 = load double, ptr %567, align 8
  %.elt126 = getelementptr inbounds nuw i8, ptr %567, i64 8
  %.unpack127 = load double, ptr %.elt126, align 8
  %568 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack125) #31
  %569 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack127) #31
  %putchar.i242 = tail call i32 @putchar(i32 105)
  %putchar.i243 = tail call i32 @putchar(i32 10)
  %570 = load ptr, ptr @__bucle.src.13.mixed_product, align 8
  %571 = getelementptr inbounds nuw i8, ptr %570, i64 8
  %572 = load ptr, ptr %571, align 8, !tbaa !92
  %573 = load i64, ptr %572, align 8, !tbaa !31
  %574 = icmp sgt i64 %573, 0
  br i1 %574, label %buchar_dynarray_addr1.exit244, label %575

575:                                              ; preds = %buchar_dynarray_addr1.exit241
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 0, i64 noundef %573)
  unreachable

buchar_dynarray_addr1.exit244:                    ; preds = %buchar_dynarray_addr1.exit241
  %576 = load ptr, ptr %570, align 8, !tbaa !94
  %.unpack130 = load double, ptr %576, align 8
  %.elt131 = getelementptr inbounds nuw i8, ptr %576, i64 8
  %.unpack132 = load double, ptr %.elt131, align 8
  %577 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack130) #31
  %578 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack132) #31
  %putchar.i245 = tail call i32 @putchar(i32 105)
  %putchar.i246 = tail call i32 @putchar(i32 10)
  %579 = load ptr, ptr @__bucle.src.13.mixed_product, align 8
  %580 = getelementptr inbounds nuw i8, ptr %579, i64 8
  %581 = load ptr, ptr %580, align 8, !tbaa !92
  %582 = load i64, ptr %581, align 8, !tbaa !31
  %583 = icmp sgt i64 %582, 1
  br i1 %583, label %buchar_dynarray_addr1.exit247, label %584

584:                                              ; preds = %buchar_dynarray_addr1.exit244
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 1, i64 noundef %582)
  unreachable

buchar_dynarray_addr1.exit247:                    ; preds = %buchar_dynarray_addr1.exit244
  %585 = load ptr, ptr %579, align 8, !tbaa !94
  %586 = getelementptr inbounds nuw i8, ptr %579, i64 32
  %587 = load i64, ptr %586, align 8, !tbaa !95
  %588 = getelementptr inbounds i8, ptr %585, i64 %587
  %.unpack135 = load double, ptr %588, align 8
  %.elt136 = getelementptr inbounds nuw i8, ptr %588, i64 8
  %.unpack137 = load double, ptr %.elt136, align 8
  %589 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack135) #31
  %590 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack137) #31
  %putchar.i248 = tail call i32 @putchar(i32 105)
  %putchar.i249 = tail call i32 @putchar(i32 10)
  %591 = load ptr, ptr @__bucle.src.14.complex_matrix, align 8
  %592 = load ptr, ptr @__bucle.src.14.integer_matrix, align 8
  %593 = getelementptr inbounds nuw i8, ptr %591, i64 24
  %594 = load i64, ptr %593, align 4
  %595 = getelementptr inbounds nuw i8, ptr %591, i64 32
  %596 = load i64, ptr %595, align 4
  %597 = getelementptr inbounds nuw i8, ptr %592, i64 24
  %598 = load i64, ptr %597, align 4
  %.not140 = icmp eq i64 %598, %594
  br i1 %.not140, label %linalg.extent.ok5, label %linalg.extent.err4

linalg.extent.err4:                               ; preds = %buchar_dynarray_addr1.exit247
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.306, ptr nonnull @.str.lit.379, i64 %594, i64 %598)
  unreachable

linalg.extent.ok5:                                ; preds = %buchar_dynarray_addr1.exit247
  %599 = getelementptr inbounds nuw i8, ptr %592, i64 32
  %600 = load i64, ptr %599, align 4
  %.not141 = icmp eq i64 %600, %596
  br i1 %.not141, label %linalg.extent.ok7, label %linalg.extent.err6

linalg.extent.err6:                               ; preds = %linalg.extent.ok5
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.306, ptr nonnull @.str.lit.330, i64 %596, i64 %600)
  unreachable

linalg.extent.ok7:                                ; preds = %linalg.extent.ok5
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
  call void @buchar_linalg_spadd_c128(ptr nonnull %12, ptr nonnull %13, ptr nonnull %14, ptr nonnull %15, ptr nonnull %16, ptr %601, ptr %603, ptr %605, i64 2, ptr %606, ptr %608, ptr %610, i64 0, double 1.000000e+00, i64 %594)
  %611 = load i32, ptr %12, align 8
  %.not142 = icmp eq i32 %611, 0
  br i1 %.not142, label %linalg.status.ok9, label %linalg.status.err8

linalg.status.err8:                               ; preds = %linalg.extent.ok7
  %612 = getelementptr inbounds nuw i8, ptr %12, i64 8
  %613 = load i64, ptr %612, align 8
  tail call void @buchar_linalg_status_error(ptr nonnull @.str.lit.306, i32 %611, i64 %613)
  unreachable

linalg.status.ok9:                                ; preds = %linalg.extent.ok7
  %614 = load ptr, ptr %13, align 8
  %615 = load ptr, ptr %14, align 8
  %616 = load ptr, ptr %15, align 8
  %617 = load i64, ptr %16, align 8
  %618 = tail call ptr @buchar_sparsematrix_adopt(ptr %614, ptr %615, ptr %616, i64 %594, i64 %596, i64 %617, i64 16)
  store ptr %618, ptr @__bucle.src.5.added, align 8
  %619 = load ptr, ptr @__bucle.src.14.complex_matrix, align 8
  %620 = load ptr, ptr @__bucle.src.14.integer_matrix, align 8
  %621 = getelementptr inbounds nuw i8, ptr %619, i64 24
  %622 = load i64, ptr %621, align 4
  %623 = getelementptr inbounds nuw i8, ptr %619, i64 32
  %624 = load i64, ptr %623, align 4
  %625 = getelementptr inbounds nuw i8, ptr %620, i64 24
  %626 = load i64, ptr %625, align 4
  %.not143 = icmp eq i64 %626, %622
  br i1 %.not143, label %linalg.extent.ok11, label %linalg.extent.err10

linalg.extent.err10:                              ; preds = %linalg.status.ok9
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.358, ptr nonnull @.str.lit.379, i64 %622, i64 %626)
  unreachable

linalg.extent.ok11:                               ; preds = %linalg.status.ok9
  %627 = getelementptr inbounds nuw i8, ptr %620, i64 32
  %628 = load i64, ptr %627, align 4
  %.not144 = icmp eq i64 %628, %624
  br i1 %.not144, label %linalg.extent.ok13, label %linalg.extent.err12

linalg.extent.err12:                              ; preds = %linalg.extent.ok11
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.358, ptr nonnull @.str.lit.330, i64 %624, i64 %628)
  unreachable

linalg.extent.ok13:                               ; preds = %linalg.extent.ok11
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
  call void @buchar_linalg_spadd_c128(ptr nonnull %17, ptr nonnull %18, ptr nonnull %19, ptr nonnull %20, ptr nonnull %21, ptr %629, ptr %631, ptr %633, i64 2, ptr %634, ptr %636, ptr %638, i64 0, double -1.000000e+00, i64 %622)
  %639 = load i32, ptr %17, align 8
  %.not145 = icmp eq i32 %639, 0
  br i1 %.not145, label %linalg.status.ok15, label %linalg.status.err14

linalg.status.err14:                              ; preds = %linalg.extent.ok13
  %640 = getelementptr inbounds nuw i8, ptr %17, i64 8
  %641 = load i64, ptr %640, align 8
  tail call void @buchar_linalg_status_error(ptr nonnull @.str.lit.358, i32 %639, i64 %641)
  unreachable

linalg.status.ok15:                               ; preds = %linalg.extent.ok13
  %642 = load ptr, ptr %18, align 8
  %643 = load ptr, ptr %19, align 8
  %644 = load ptr, ptr %20, align 8
  %645 = load i64, ptr %21, align 8
  %646 = tail call ptr @buchar_sparsematrix_adopt(ptr %642, ptr %643, ptr %644, i64 %622, i64 %624, i64 %645, i64 16)
  store ptr %646, ptr @__bucle.src.10.subtracted, align 8
  %647 = load ptr, ptr @__bucle.src.14.complex_matrix, align 8
  %648 = load ptr, ptr @__bucle.src.14.integer_matrix, align 8
  %649 = getelementptr inbounds nuw i8, ptr %647, i64 24
  %650 = load i64, ptr %649, align 4
  %651 = getelementptr inbounds nuw i8, ptr %648, i64 32
  %652 = load i64, ptr %651, align 4
  %653 = getelementptr inbounds nuw i8, ptr %647, i64 32
  %654 = load i64, ptr %653, align 4
  %655 = getelementptr inbounds nuw i8, ptr %648, i64 24
  %656 = load i64, ptr %655, align 4
  %.not146 = icmp eq i64 %656, %654
  br i1 %.not146, label %linalg.extent.ok17, label %linalg.extent.err16

linalg.extent.err16:                              ; preds = %linalg.status.ok15
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.524, ptr nonnull @.str.lit.379, i64 %654, i64 %656)
  unreachable

linalg.extent.ok17:                               ; preds = %linalg.status.ok15
  %657 = load ptr, ptr %647, align 8
  %658 = getelementptr inbounds nuw i8, ptr %647, i64 8
  %659 = load ptr, ptr %658, align 8
  %660 = getelementptr inbounds nuw i8, ptr %647, i64 16
  %661 = load ptr, ptr %660, align 8
  %662 = load ptr, ptr %648, align 8
  %663 = getelementptr inbounds nuw i8, ptr %648, i64 8
  %664 = load ptr, ptr %663, align 8
  %665 = getelementptr inbounds nuw i8, ptr %648, i64 16
  %666 = load ptr, ptr %665, align 8
  call void @buchar_linalg_spmm_c128(ptr nonnull %22, ptr nonnull %23, ptr nonnull %24, ptr nonnull %25, ptr nonnull %26, ptr %657, ptr %659, ptr %661, i64 2, ptr %662, ptr %664, ptr %666, i64 0, i64 %650, i64 %652)
  %667 = load i32, ptr %22, align 8
  %.not147 = icmp eq i32 %667, 0
  br i1 %.not147, label %linalg.status.ok19, label %linalg.status.err18

linalg.status.err18:                              ; preds = %linalg.extent.ok17
  %668 = getelementptr inbounds nuw i8, ptr %22, i64 8
  %669 = load i64, ptr %668, align 8
  tail call void @buchar_linalg_status_error(ptr nonnull @.str.lit.524, i32 %667, i64 %669)
  unreachable

linalg.status.ok19:                               ; preds = %linalg.extent.ok17
  %670 = load ptr, ptr %23, align 8
  %671 = load ptr, ptr %24, align 8
  %672 = load ptr, ptr %25, align 8
  %673 = load i64, ptr %26, align 8
  %674 = tail call ptr @buchar_sparsematrix_adopt(ptr %670, ptr %671, ptr %672, i64 %650, i64 %652, i64 %673, i64 16)
  store ptr %674, ptr @__bucle.src.10.multiplied, align 8
  %675 = load ptr, ptr @__bucle.src.5.added, align 8
  %676 = getelementptr inbounds nuw i8, ptr %675, i64 48
  %677 = load i64, ptr %676, align 8, !tbaa !118
  %678 = getelementptr inbounds nuw i8, ptr %675, i64 24
  %679 = load i64, ptr %678, align 8, !tbaa !119
  %680 = icmp slt i64 %679, 1
  br i1 %680, label %685, label %681

681:                                              ; preds = %linalg.status.ok19
  %682 = getelementptr inbounds nuw i8, ptr %675, i64 32
  %683 = load i64, ptr %682, align 8, !tbaa !120
  %684 = icmp sgt i64 %683, 0
  br i1 %684, label %686, label %685

685:                                              ; preds = %681, %linalg.status.ok19
  tail call void @buchar_sparse_index_error(i64 noundef 0, i64 noundef 0) #31
  unreachable

686:                                              ; preds = %681
  %687 = load ptr, ptr %675, align 8, !tbaa !34
  %688 = load i64, ptr %687, align 8, !tbaa !31
  %689 = getelementptr i8, ptr %687, i64 8
  %690 = load i64, ptr %689, align 8, !tbaa !31
  %691 = getelementptr inbounds nuw i8, ptr %675, i64 8
  br label %692

692:                                              ; preds = %696, %686
  %693 = phi i64 [ %690, %686 ], [ %706, %696 ]
  %694 = phi i64 [ %688, %686 ], [ %707, %696 ]
  %695 = icmp slt i64 %694, %693
  br i1 %695, label %696, label %.loopexit.i250

696:                                              ; preds = %692
  %697 = sub i64 %693, %694
  %698 = sdiv i64 %697, 2
  %699 = add i64 %698, %694
  %700 = load ptr, ptr %691, align 8, !tbaa !46
  %701 = getelementptr inbounds i64, ptr %700, i64 %699
  %702 = load i64, ptr %701, align 8, !tbaa !31
  %703 = icmp eq i64 %702, 0
  %704 = icmp slt i64 %702, 0
  %705 = add i64 %699, 1
  %706 = select i1 %704, i64 %693, i64 %699
  %707 = select i1 %704, i64 %705, i64 %694
  br i1 %703, label %708, label %692, !llvm.loop !121

708:                                              ; preds = %696
  %709 = icmp sgt i64 %699, -1
  br i1 %709, label %710, label %.loopexit.i250

710:                                              ; preds = %708
  %711 = getelementptr inbounds nuw i8, ptr %675, i64 16
  %712 = load ptr, ptr %711, align 8, !tbaa !47
  %713 = mul i64 %699, %677
  %714 = getelementptr inbounds i8, ptr %712, i64 %713
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %27, ptr align 1 %714, i64 %677, i1 false)
  br label %buchar_sparsematrix_get.exit

.loopexit.i250:                                   ; preds = %692, %708
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %27, i8 0, i64 %677, i1 false)
  br label %buchar_sparsematrix_get.exit

buchar_sparsematrix_get.exit:                     ; preds = %710, %.loopexit.i250
  %.0..0..0..fca.0.load86 = load double, ptr %27, align 8
  %.8..8..8..fca.1.gep88.sroa_idx = getelementptr inbounds nuw i8, ptr %27, i64 8
  %.8..8..8..fca.1.load89 = load double, ptr %.8..8..8..fca.1.gep88.sroa_idx, align 8
  %715 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.0..0..0..fca.0.load86) #31
  %716 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.8..8..8..fca.1.load89) #31
  %putchar.i251 = tail call i32 @putchar(i32 105)
  %putchar.i252 = tail call i32 @putchar(i32 10)
  %717 = load ptr, ptr @__bucle.src.5.added, align 8
  %718 = getelementptr inbounds nuw i8, ptr %717, i64 48
  %719 = load i64, ptr %718, align 8, !tbaa !118
  %720 = getelementptr inbounds nuw i8, ptr %717, i64 24
  %721 = load i64, ptr %720, align 8, !tbaa !119
  %722 = icmp slt i64 %721, 2
  br i1 %722, label %727, label %723

723:                                              ; preds = %buchar_sparsematrix_get.exit
  %724 = getelementptr inbounds nuw i8, ptr %717, i64 32
  %725 = load i64, ptr %724, align 8, !tbaa !120
  %726 = icmp sgt i64 %725, 0
  br i1 %726, label %728, label %727

727:                                              ; preds = %723, %buchar_sparsematrix_get.exit
  tail call void @buchar_sparse_index_error(i64 noundef 1, i64 noundef 0) #31
  unreachable

728:                                              ; preds = %723
  %729 = load ptr, ptr %717, align 8, !tbaa !34
  %730 = getelementptr inbounds nuw i8, ptr %729, i64 8
  %731 = load i64, ptr %730, align 8, !tbaa !31
  %732 = getelementptr i8, ptr %729, i64 16
  %733 = load i64, ptr %732, align 8, !tbaa !31
  %734 = getelementptr inbounds nuw i8, ptr %717, i64 8
  br label %735

735:                                              ; preds = %739, %728
  %736 = phi i64 [ %733, %728 ], [ %749, %739 ]
  %737 = phi i64 [ %731, %728 ], [ %750, %739 ]
  %738 = icmp slt i64 %737, %736
  br i1 %738, label %739, label %.loopexit.i253

739:                                              ; preds = %735
  %740 = sub i64 %736, %737
  %741 = sdiv i64 %740, 2
  %742 = add i64 %741, %737
  %743 = load ptr, ptr %734, align 8, !tbaa !46
  %744 = getelementptr inbounds i64, ptr %743, i64 %742
  %745 = load i64, ptr %744, align 8, !tbaa !31
  %746 = icmp eq i64 %745, 0
  %747 = icmp slt i64 %745, 0
  %748 = add i64 %742, 1
  %749 = select i1 %747, i64 %736, i64 %742
  %750 = select i1 %747, i64 %748, i64 %737
  br i1 %746, label %751, label %735, !llvm.loop !121

751:                                              ; preds = %739
  %752 = icmp sgt i64 %742, -1
  br i1 %752, label %753, label %.loopexit.i253

753:                                              ; preds = %751
  %754 = getelementptr inbounds nuw i8, ptr %717, i64 16
  %755 = load ptr, ptr %754, align 8, !tbaa !47
  %756 = mul i64 %742, %719
  %757 = getelementptr inbounds i8, ptr %755, i64 %756
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %28, ptr align 1 %757, i64 %719, i1 false)
  br label %buchar_sparsematrix_get.exit254

.loopexit.i253:                                   ; preds = %735, %751
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %28, i8 0, i64 %719, i1 false)
  br label %buchar_sparsematrix_get.exit254

buchar_sparsematrix_get.exit254:                  ; preds = %753, %.loopexit.i253
  %.0..0..0..fca.0.load80 = load double, ptr %28, align 8
  %.8..8..8..fca.1.gep82.sroa_idx = getelementptr inbounds nuw i8, ptr %28, i64 8
  %.8..8..8..fca.1.load83 = load double, ptr %.8..8..8..fca.1.gep82.sroa_idx, align 8
  %758 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.0..0..0..fca.0.load80) #31
  %759 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.8..8..8..fca.1.load83) #31
  %putchar.i255 = tail call i32 @putchar(i32 105)
  %putchar.i256 = tail call i32 @putchar(i32 10)
  %760 = load ptr, ptr @__bucle.src.10.subtracted, align 8
  %761 = getelementptr inbounds nuw i8, ptr %760, i64 48
  %762 = load i64, ptr %761, align 8, !tbaa !118
  %763 = getelementptr inbounds nuw i8, ptr %760, i64 24
  %764 = load i64, ptr %763, align 8, !tbaa !119
  %765 = icmp slt i64 %764, 1
  br i1 %765, label %770, label %766

766:                                              ; preds = %buchar_sparsematrix_get.exit254
  %767 = getelementptr inbounds nuw i8, ptr %760, i64 32
  %768 = load i64, ptr %767, align 8, !tbaa !120
  %769 = icmp sgt i64 %768, 1
  br i1 %769, label %771, label %770

770:                                              ; preds = %766, %buchar_sparsematrix_get.exit254
  tail call void @buchar_sparse_index_error(i64 noundef 0, i64 noundef 1) #31
  unreachable

771:                                              ; preds = %766
  %772 = load ptr, ptr %760, align 8, !tbaa !34
  %773 = load i64, ptr %772, align 8, !tbaa !31
  %774 = getelementptr i8, ptr %772, i64 8
  %775 = load i64, ptr %774, align 8, !tbaa !31
  %776 = getelementptr inbounds nuw i8, ptr %760, i64 8
  br label %777

777:                                              ; preds = %781, %771
  %778 = phi i64 [ %775, %771 ], [ %791, %781 ]
  %779 = phi i64 [ %773, %771 ], [ %792, %781 ]
  %780 = icmp slt i64 %779, %778
  br i1 %780, label %781, label %.loopexit.i257

781:                                              ; preds = %777
  %782 = sub i64 %778, %779
  %783 = sdiv i64 %782, 2
  %784 = add i64 %783, %779
  %785 = load ptr, ptr %776, align 8, !tbaa !46
  %786 = getelementptr inbounds i64, ptr %785, i64 %784
  %787 = load i64, ptr %786, align 8, !tbaa !31
  %788 = icmp eq i64 %787, 1
  %789 = icmp slt i64 %787, 1
  %790 = add i64 %784, 1
  %791 = select i1 %789, i64 %778, i64 %784
  %792 = select i1 %789, i64 %790, i64 %779
  br i1 %788, label %793, label %777, !llvm.loop !121

793:                                              ; preds = %781
  %794 = icmp sgt i64 %784, -1
  br i1 %794, label %795, label %.loopexit.i257

795:                                              ; preds = %793
  %796 = getelementptr inbounds nuw i8, ptr %760, i64 16
  %797 = load ptr, ptr %796, align 8, !tbaa !47
  %798 = mul i64 %784, %762
  %799 = getelementptr inbounds i8, ptr %797, i64 %798
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %29, ptr align 1 %799, i64 %762, i1 false)
  br label %buchar_sparsematrix_get.exit258

.loopexit.i257:                                   ; preds = %777, %793
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %29, i8 0, i64 %762, i1 false)
  br label %buchar_sparsematrix_get.exit258

buchar_sparsematrix_get.exit258:                  ; preds = %795, %.loopexit.i257
  %.0..0..0..fca.0.load74 = load double, ptr %29, align 8
  %.8..8..8..fca.1.gep76.sroa_idx = getelementptr inbounds nuw i8, ptr %29, i64 8
  %.8..8..8..fca.1.load77 = load double, ptr %.8..8..8..fca.1.gep76.sroa_idx, align 8
  %800 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.0..0..0..fca.0.load74) #31
  %801 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.8..8..8..fca.1.load77) #31
  %putchar.i259 = tail call i32 @putchar(i32 105)
  %putchar.i260 = tail call i32 @putchar(i32 10)
  %802 = load ptr, ptr @__bucle.src.10.subtracted, align 8
  %803 = getelementptr inbounds nuw i8, ptr %802, i64 48
  %804 = load i64, ptr %803, align 8, !tbaa !118
  %805 = getelementptr inbounds nuw i8, ptr %802, i64 24
  %806 = load i64, ptr %805, align 8, !tbaa !119
  %807 = icmp slt i64 %806, 2
  br i1 %807, label %812, label %808

808:                                              ; preds = %buchar_sparsematrix_get.exit258
  %809 = getelementptr inbounds nuw i8, ptr %802, i64 32
  %810 = load i64, ptr %809, align 8, !tbaa !120
  %811 = icmp sgt i64 %810, 0
  br i1 %811, label %813, label %812

812:                                              ; preds = %808, %buchar_sparsematrix_get.exit258
  tail call void @buchar_sparse_index_error(i64 noundef 1, i64 noundef 0) #31
  unreachable

813:                                              ; preds = %808
  %814 = load ptr, ptr %802, align 8, !tbaa !34
  %815 = getelementptr inbounds nuw i8, ptr %814, i64 8
  %816 = load i64, ptr %815, align 8, !tbaa !31
  %817 = getelementptr i8, ptr %814, i64 16
  %818 = load i64, ptr %817, align 8, !tbaa !31
  %819 = getelementptr inbounds nuw i8, ptr %802, i64 8
  br label %820

820:                                              ; preds = %824, %813
  %821 = phi i64 [ %818, %813 ], [ %834, %824 ]
  %822 = phi i64 [ %816, %813 ], [ %835, %824 ]
  %823 = icmp slt i64 %822, %821
  br i1 %823, label %824, label %.loopexit.i261

824:                                              ; preds = %820
  %825 = sub i64 %821, %822
  %826 = sdiv i64 %825, 2
  %827 = add i64 %826, %822
  %828 = load ptr, ptr %819, align 8, !tbaa !46
  %829 = getelementptr inbounds i64, ptr %828, i64 %827
  %830 = load i64, ptr %829, align 8, !tbaa !31
  %831 = icmp eq i64 %830, 0
  %832 = icmp slt i64 %830, 0
  %833 = add i64 %827, 1
  %834 = select i1 %832, i64 %821, i64 %827
  %835 = select i1 %832, i64 %833, i64 %822
  br i1 %831, label %836, label %820, !llvm.loop !121

836:                                              ; preds = %824
  %837 = icmp sgt i64 %827, -1
  br i1 %837, label %838, label %.loopexit.i261

838:                                              ; preds = %836
  %839 = getelementptr inbounds nuw i8, ptr %802, i64 16
  %840 = load ptr, ptr %839, align 8, !tbaa !47
  %841 = mul i64 %827, %804
  %842 = getelementptr inbounds i8, ptr %840, i64 %841
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %30, ptr align 1 %842, i64 %804, i1 false)
  br label %buchar_sparsematrix_get.exit262

.loopexit.i261:                                   ; preds = %820, %836
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %30, i8 0, i64 %804, i1 false)
  br label %buchar_sparsematrix_get.exit262

buchar_sparsematrix_get.exit262:                  ; preds = %838, %.loopexit.i261
  %.0..0..0..fca.0.load68 = load double, ptr %30, align 8
  %.8..8..8..fca.1.gep70.sroa_idx = getelementptr inbounds nuw i8, ptr %30, i64 8
  %.8..8..8..fca.1.load71 = load double, ptr %.8..8..8..fca.1.gep70.sroa_idx, align 8
  %843 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.0..0..0..fca.0.load68) #31
  %844 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.8..8..8..fca.1.load71) #31
  %putchar.i263 = tail call i32 @putchar(i32 105)
  %putchar.i264 = tail call i32 @putchar(i32 10)
  %845 = load ptr, ptr @__bucle.src.10.multiplied, align 8
  %846 = getelementptr inbounds nuw i8, ptr %845, i64 48
  %847 = load i64, ptr %846, align 8, !tbaa !118
  %848 = getelementptr inbounds nuw i8, ptr %845, i64 24
  %849 = load i64, ptr %848, align 8, !tbaa !119
  %850 = icmp slt i64 %849, 1
  br i1 %850, label %855, label %851

851:                                              ; preds = %buchar_sparsematrix_get.exit262
  %852 = getelementptr inbounds nuw i8, ptr %845, i64 32
  %853 = load i64, ptr %852, align 8, !tbaa !120
  %854 = icmp sgt i64 %853, 0
  br i1 %854, label %856, label %855

855:                                              ; preds = %851, %buchar_sparsematrix_get.exit262
  tail call void @buchar_sparse_index_error(i64 noundef 0, i64 noundef 0) #31
  unreachable

856:                                              ; preds = %851
  %857 = load ptr, ptr %845, align 8, !tbaa !34
  %858 = load i64, ptr %857, align 8, !tbaa !31
  %859 = getelementptr i8, ptr %857, i64 8
  %860 = load i64, ptr %859, align 8, !tbaa !31
  %861 = getelementptr inbounds nuw i8, ptr %845, i64 8
  br label %862

862:                                              ; preds = %866, %856
  %863 = phi i64 [ %860, %856 ], [ %876, %866 ]
  %864 = phi i64 [ %858, %856 ], [ %877, %866 ]
  %865 = icmp slt i64 %864, %863
  br i1 %865, label %866, label %.loopexit.i265

866:                                              ; preds = %862
  %867 = sub i64 %863, %864
  %868 = sdiv i64 %867, 2
  %869 = add i64 %868, %864
  %870 = load ptr, ptr %861, align 8, !tbaa !46
  %871 = getelementptr inbounds i64, ptr %870, i64 %869
  %872 = load i64, ptr %871, align 8, !tbaa !31
  %873 = icmp eq i64 %872, 0
  %874 = icmp slt i64 %872, 0
  %875 = add i64 %869, 1
  %876 = select i1 %874, i64 %863, i64 %869
  %877 = select i1 %874, i64 %875, i64 %864
  br i1 %873, label %878, label %862, !llvm.loop !121

878:                                              ; preds = %866
  %879 = icmp sgt i64 %869, -1
  br i1 %879, label %880, label %.loopexit.i265

880:                                              ; preds = %878
  %881 = getelementptr inbounds nuw i8, ptr %845, i64 16
  %882 = load ptr, ptr %881, align 8, !tbaa !47
  %883 = mul i64 %869, %847
  %884 = getelementptr inbounds i8, ptr %882, i64 %883
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %31, ptr align 1 %884, i64 %847, i1 false)
  br label %buchar_sparsematrix_get.exit266

.loopexit.i265:                                   ; preds = %862, %878
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %31, i8 0, i64 %847, i1 false)
  br label %buchar_sparsematrix_get.exit266

buchar_sparsematrix_get.exit266:                  ; preds = %880, %.loopexit.i265
  %.0..0..0..fca.0.load62 = load double, ptr %31, align 8
  %.8..8..8..fca.1.gep64.sroa_idx = getelementptr inbounds nuw i8, ptr %31, i64 8
  %.8..8..8..fca.1.load65 = load double, ptr %.8..8..8..fca.1.gep64.sroa_idx, align 8
  %885 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.0..0..0..fca.0.load62) #31
  %886 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.8..8..8..fca.1.load65) #31
  %putchar.i267 = tail call i32 @putchar(i32 105)
  %putchar.i268 = tail call i32 @putchar(i32 10)
  %887 = load ptr, ptr @__bucle.src.10.multiplied, align 8
  %888 = getelementptr inbounds nuw i8, ptr %887, i64 48
  %889 = load i64, ptr %888, align 8, !tbaa !118
  %890 = getelementptr inbounds nuw i8, ptr %887, i64 24
  %891 = load i64, ptr %890, align 8, !tbaa !119
  %892 = icmp slt i64 %891, 1
  br i1 %892, label %897, label %893

893:                                              ; preds = %buchar_sparsematrix_get.exit266
  %894 = getelementptr inbounds nuw i8, ptr %887, i64 32
  %895 = load i64, ptr %894, align 8, !tbaa !120
  %896 = icmp sgt i64 %895, 1
  br i1 %896, label %898, label %897

897:                                              ; preds = %893, %buchar_sparsematrix_get.exit266
  tail call void @buchar_sparse_index_error(i64 noundef 0, i64 noundef 1) #31
  unreachable

898:                                              ; preds = %893
  %899 = load ptr, ptr %887, align 8, !tbaa !34
  %900 = load i64, ptr %899, align 8, !tbaa !31
  %901 = getelementptr i8, ptr %899, i64 8
  %902 = load i64, ptr %901, align 8, !tbaa !31
  %903 = getelementptr inbounds nuw i8, ptr %887, i64 8
  br label %904

904:                                              ; preds = %908, %898
  %905 = phi i64 [ %902, %898 ], [ %918, %908 ]
  %906 = phi i64 [ %900, %898 ], [ %919, %908 ]
  %907 = icmp slt i64 %906, %905
  br i1 %907, label %908, label %.loopexit.i269

908:                                              ; preds = %904
  %909 = sub i64 %905, %906
  %910 = sdiv i64 %909, 2
  %911 = add i64 %910, %906
  %912 = load ptr, ptr %903, align 8, !tbaa !46
  %913 = getelementptr inbounds i64, ptr %912, i64 %911
  %914 = load i64, ptr %913, align 8, !tbaa !31
  %915 = icmp eq i64 %914, 1
  %916 = icmp slt i64 %914, 1
  %917 = add i64 %911, 1
  %918 = select i1 %916, i64 %905, i64 %911
  %919 = select i1 %916, i64 %917, i64 %906
  br i1 %915, label %920, label %904, !llvm.loop !121

920:                                              ; preds = %908
  %921 = icmp sgt i64 %911, -1
  br i1 %921, label %922, label %.loopexit.i269

922:                                              ; preds = %920
  %923 = getelementptr inbounds nuw i8, ptr %887, i64 16
  %924 = load ptr, ptr %923, align 8, !tbaa !47
  %925 = mul i64 %911, %889
  %926 = getelementptr inbounds i8, ptr %924, i64 %925
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %32, ptr align 1 %926, i64 %889, i1 false)
  br label %buchar_sparsematrix_get.exit270

.loopexit.i269:                                   ; preds = %904, %920
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %32, i8 0, i64 %889, i1 false)
  br label %buchar_sparsematrix_get.exit270

buchar_sparsematrix_get.exit270:                  ; preds = %922, %.loopexit.i269
  %.0..0..0..fca.0.load56 = load double, ptr %32, align 8
  %.8..8..8..fca.1.gep58.sroa_idx = getelementptr inbounds nuw i8, ptr %32, i64 8
  %.8..8..8..fca.1.load59 = load double, ptr %.8..8..8..fca.1.gep58.sroa_idx, align 8
  %927 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.0..0..0..fca.0.load56) #31
  %928 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.8..8..8..fca.1.load59) #31
  %putchar.i271 = tail call i32 @putchar(i32 105)
  %putchar.i272 = tail call i32 @putchar(i32 10)
  %929 = load ptr, ptr @__bucle.src.10.multiplied, align 8
  %930 = getelementptr inbounds nuw i8, ptr %929, i64 48
  %931 = load i64, ptr %930, align 8, !tbaa !118
  %932 = getelementptr inbounds nuw i8, ptr %929, i64 24
  %933 = load i64, ptr %932, align 8, !tbaa !119
  %934 = icmp slt i64 %933, 2
  br i1 %934, label %939, label %935

935:                                              ; preds = %buchar_sparsematrix_get.exit270
  %936 = getelementptr inbounds nuw i8, ptr %929, i64 32
  %937 = load i64, ptr %936, align 8, !tbaa !120
  %938 = icmp sgt i64 %937, 0
  br i1 %938, label %940, label %939

939:                                              ; preds = %935, %buchar_sparsematrix_get.exit270
  tail call void @buchar_sparse_index_error(i64 noundef 1, i64 noundef 0) #31
  unreachable

940:                                              ; preds = %935
  %941 = load ptr, ptr %929, align 8, !tbaa !34
  %942 = getelementptr inbounds nuw i8, ptr %941, i64 8
  %943 = load i64, ptr %942, align 8, !tbaa !31
  %944 = getelementptr i8, ptr %941, i64 16
  %945 = load i64, ptr %944, align 8, !tbaa !31
  %946 = getelementptr inbounds nuw i8, ptr %929, i64 8
  br label %947

947:                                              ; preds = %951, %940
  %948 = phi i64 [ %945, %940 ], [ %961, %951 ]
  %949 = phi i64 [ %943, %940 ], [ %962, %951 ]
  %950 = icmp slt i64 %949, %948
  br i1 %950, label %951, label %.loopexit.i273

951:                                              ; preds = %947
  %952 = sub i64 %948, %949
  %953 = sdiv i64 %952, 2
  %954 = add i64 %953, %949
  %955 = load ptr, ptr %946, align 8, !tbaa !46
  %956 = getelementptr inbounds i64, ptr %955, i64 %954
  %957 = load i64, ptr %956, align 8, !tbaa !31
  %958 = icmp eq i64 %957, 0
  %959 = icmp slt i64 %957, 0
  %960 = add i64 %954, 1
  %961 = select i1 %959, i64 %948, i64 %954
  %962 = select i1 %959, i64 %960, i64 %949
  br i1 %958, label %963, label %947, !llvm.loop !121

963:                                              ; preds = %951
  %964 = icmp sgt i64 %954, -1
  br i1 %964, label %965, label %.loopexit.i273

965:                                              ; preds = %963
  %966 = getelementptr inbounds nuw i8, ptr %929, i64 16
  %967 = load ptr, ptr %966, align 8, !tbaa !47
  %968 = mul i64 %954, %931
  %969 = getelementptr inbounds i8, ptr %967, i64 %968
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %33, ptr align 1 %969, i64 %931, i1 false)
  br label %buchar_sparsematrix_get.exit274

.loopexit.i273:                                   ; preds = %947, %963
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %33, i8 0, i64 %931, i1 false)
  br label %buchar_sparsematrix_get.exit274

buchar_sparsematrix_get.exit274:                  ; preds = %965, %.loopexit.i273
  %.0..0..0..fca.0.load50 = load double, ptr %33, align 8
  %.8..8..8..fca.1.gep52.sroa_idx = getelementptr inbounds nuw i8, ptr %33, i64 8
  %.8..8..8..fca.1.load53 = load double, ptr %.8..8..8..fca.1.gep52.sroa_idx, align 8
  %970 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.0..0..0..fca.0.load50) #31
  %971 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.8..8..8..fca.1.load53) #31
  %putchar.i275 = tail call i32 @putchar(i32 105)
  %putchar.i276 = tail call i32 @putchar(i32 10)
  %972 = load ptr, ptr @__bucle.src.14.integer_matrix, align 8
  %973 = getelementptr inbounds nuw i8, ptr %972, i64 24
  %974 = load i64, ptr %973, align 4
  %975 = getelementptr inbounds nuw i8, ptr %972, i64 32
  %976 = load i64, ptr %975, align 4
  %977 = alloca { double, double }, align 8
  store double 0.000000e+00, ptr %977, align 8
  %.repack165 = getelementptr inbounds nuw i8, ptr %977, i64 8
  store double 1.000000e+00, ptr %.repack165, align 8
  %978 = load ptr, ptr %972, align 8
  %979 = getelementptr inbounds nuw i8, ptr %972, i64 8
  %980 = load ptr, ptr %979, align 8
  %981 = getelementptr inbounds nuw i8, ptr %972, i64 16
  %982 = load ptr, ptr %981, align 8
  call void @buchar_linalg_spscale_c128(ptr nonnull %34, ptr nonnull %35, ptr nonnull %36, ptr nonnull %37, ptr nonnull %38, ptr %978, ptr %980, ptr %982, i64 0, ptr nonnull %977, i64 2, i64 %974)
  %983 = load i32, ptr %34, align 8
  %.not166 = icmp eq i32 %983, 0
  br i1 %.not166, label %linalg.status.ok21, label %linalg.status.err20

linalg.status.err20:                              ; preds = %buchar_sparsematrix_get.exit274
  %984 = getelementptr inbounds nuw i8, ptr %34, i64 8
  %985 = load i64, ptr %984, align 8
  tail call void @buchar_linalg_status_error(ptr nonnull @.str.lit.524, i32 %983, i64 %985)
  unreachable

linalg.status.ok21:                               ; preds = %buchar_sparsematrix_get.exit274
  %986 = load ptr, ptr %35, align 8
  %987 = load ptr, ptr %36, align 8
  %988 = load ptr, ptr %37, align 8
  %989 = load i64, ptr %38, align 8
  %990 = tail call ptr @buchar_sparsematrix_adopt(ptr %986, ptr %987, ptr %988, i64 %974, i64 %976, i64 %989, i64 16)
  store ptr %990, ptr @__bucle.src.6.scaled, align 8
  %991 = load ptr, ptr @__bucle.src.14.complex_matrix, align 8
  %992 = getelementptr inbounds nuw i8, ptr %991, i64 24
  %993 = load i64, ptr %992, align 4
  %994 = getelementptr inbounds nuw i8, ptr %991, i64 32
  %995 = load i64, ptr %994, align 4
  %996 = alloca { double, double }, align 8
  store double 1.000000e+00, ptr %996, align 8
  %.repack170 = getelementptr inbounds nuw i8, ptr %996, i64 8
  store double 1.000000e+00, ptr %.repack170, align 8
  %997 = load ptr, ptr %991, align 8
  %998 = getelementptr inbounds nuw i8, ptr %991, i64 8
  %999 = load ptr, ptr %998, align 8
  %1000 = getelementptr inbounds nuw i8, ptr %991, i64 16
  %1001 = load ptr, ptr %1000, align 8
  call void @buchar_linalg_spdivide_c128(ptr nonnull %39, ptr nonnull %40, ptr nonnull %41, ptr nonnull %42, ptr nonnull %43, ptr %997, ptr %999, ptr %1001, i64 2, ptr nonnull %996, i64 2, i64 %993)
  %1002 = load i32, ptr %39, align 8
  %.not171 = icmp eq i32 %1002, 0
  br i1 %.not171, label %linalg.status.ok23, label %linalg.status.err22

linalg.status.err22:                              ; preds = %linalg.status.ok21
  %1003 = getelementptr inbounds nuw i8, ptr %39, i64 8
  %1004 = load i64, ptr %1003, align 8
  tail call void @buchar_linalg_status_error(ptr nonnull @.str.lit.565, i32 %1002, i64 %1004)
  unreachable

linalg.status.ok23:                               ; preds = %linalg.status.ok21
  %1005 = load ptr, ptr %40, align 8
  %1006 = load ptr, ptr %41, align 8
  %1007 = load ptr, ptr %42, align 8
  %1008 = load i64, ptr %43, align 8
  %1009 = tail call ptr @buchar_sparsematrix_adopt(ptr %1005, ptr %1006, ptr %1007, i64 %993, i64 %995, i64 %1008, i64 16)
  store ptr %1009, ptr @__bucle.src.7.divided, align 8
  %1010 = load ptr, ptr @__bucle.src.6.scaled, align 8
  %1011 = getelementptr inbounds nuw i8, ptr %1010, i64 48
  %1012 = load i64, ptr %1011, align 8, !tbaa !118
  %1013 = getelementptr inbounds nuw i8, ptr %1010, i64 24
  %1014 = load i64, ptr %1013, align 8, !tbaa !119
  %1015 = icmp slt i64 %1014, 1
  br i1 %1015, label %1020, label %1016

1016:                                             ; preds = %linalg.status.ok23
  %1017 = getelementptr inbounds nuw i8, ptr %1010, i64 32
  %1018 = load i64, ptr %1017, align 8, !tbaa !120
  %1019 = icmp sgt i64 %1018, 0
  br i1 %1019, label %1021, label %1020

1020:                                             ; preds = %1016, %linalg.status.ok23
  tail call void @buchar_sparse_index_error(i64 noundef 0, i64 noundef 0) #31
  unreachable

1021:                                             ; preds = %1016
  %1022 = load ptr, ptr %1010, align 8, !tbaa !34
  %1023 = load i64, ptr %1022, align 8, !tbaa !31
  %1024 = getelementptr i8, ptr %1022, i64 8
  %1025 = load i64, ptr %1024, align 8, !tbaa !31
  %1026 = getelementptr inbounds nuw i8, ptr %1010, i64 8
  br label %1027

1027:                                             ; preds = %1031, %1021
  %1028 = phi i64 [ %1025, %1021 ], [ %1041, %1031 ]
  %1029 = phi i64 [ %1023, %1021 ], [ %1042, %1031 ]
  %1030 = icmp slt i64 %1029, %1028
  br i1 %1030, label %1031, label %.loopexit.i277

1031:                                             ; preds = %1027
  %1032 = sub i64 %1028, %1029
  %1033 = sdiv i64 %1032, 2
  %1034 = add i64 %1033, %1029
  %1035 = load ptr, ptr %1026, align 8, !tbaa !46
  %1036 = getelementptr inbounds i64, ptr %1035, i64 %1034
  %1037 = load i64, ptr %1036, align 8, !tbaa !31
  %1038 = icmp eq i64 %1037, 0
  %1039 = icmp slt i64 %1037, 0
  %1040 = add i64 %1034, 1
  %1041 = select i1 %1039, i64 %1028, i64 %1034
  %1042 = select i1 %1039, i64 %1040, i64 %1029
  br i1 %1038, label %1043, label %1027, !llvm.loop !121

1043:                                             ; preds = %1031
  %1044 = icmp sgt i64 %1034, -1
  br i1 %1044, label %1045, label %.loopexit.i277

1045:                                             ; preds = %1043
  %1046 = getelementptr inbounds nuw i8, ptr %1010, i64 16
  %1047 = load ptr, ptr %1046, align 8, !tbaa !47
  %1048 = mul i64 %1034, %1012
  %1049 = getelementptr inbounds i8, ptr %1047, i64 %1048
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %44, ptr align 1 %1049, i64 %1012, i1 false)
  br label %buchar_sparsematrix_get.exit278

.loopexit.i277:                                   ; preds = %1027, %1043
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %44, i8 0, i64 %1012, i1 false)
  br label %buchar_sparsematrix_get.exit278

buchar_sparsematrix_get.exit278:                  ; preds = %1045, %.loopexit.i277
  %.0..0..0..fca.0.load44 = load double, ptr %44, align 8
  %.8..8..8..fca.1.gep46.sroa_idx = getelementptr inbounds nuw i8, ptr %44, i64 8
  %.8..8..8..fca.1.load47 = load double, ptr %.8..8..8..fca.1.gep46.sroa_idx, align 8
  %1050 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.0..0..0..fca.0.load44) #31
  %1051 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.8..8..8..fca.1.load47) #31
  %putchar.i279 = tail call i32 @putchar(i32 105)
  %putchar.i280 = tail call i32 @putchar(i32 10)
  %1052 = load ptr, ptr @__bucle.src.6.scaled, align 8
  %1053 = getelementptr inbounds nuw i8, ptr %1052, i64 48
  %1054 = load i64, ptr %1053, align 8, !tbaa !118
  %1055 = getelementptr inbounds nuw i8, ptr %1052, i64 24
  %1056 = load i64, ptr %1055, align 8, !tbaa !119
  %1057 = icmp slt i64 %1056, 1
  br i1 %1057, label %1062, label %1058

1058:                                             ; preds = %buchar_sparsematrix_get.exit278
  %1059 = getelementptr inbounds nuw i8, ptr %1052, i64 32
  %1060 = load i64, ptr %1059, align 8, !tbaa !120
  %1061 = icmp sgt i64 %1060, 1
  br i1 %1061, label %1063, label %1062

1062:                                             ; preds = %1058, %buchar_sparsematrix_get.exit278
  tail call void @buchar_sparse_index_error(i64 noundef 0, i64 noundef 1) #31
  unreachable

1063:                                             ; preds = %1058
  %1064 = load ptr, ptr %1052, align 8, !tbaa !34
  %1065 = load i64, ptr %1064, align 8, !tbaa !31
  %1066 = getelementptr i8, ptr %1064, i64 8
  %1067 = load i64, ptr %1066, align 8, !tbaa !31
  %1068 = getelementptr inbounds nuw i8, ptr %1052, i64 8
  br label %1069

1069:                                             ; preds = %1073, %1063
  %1070 = phi i64 [ %1067, %1063 ], [ %1083, %1073 ]
  %1071 = phi i64 [ %1065, %1063 ], [ %1084, %1073 ]
  %1072 = icmp slt i64 %1071, %1070
  br i1 %1072, label %1073, label %.loopexit.i281

1073:                                             ; preds = %1069
  %1074 = sub i64 %1070, %1071
  %1075 = sdiv i64 %1074, 2
  %1076 = add i64 %1075, %1071
  %1077 = load ptr, ptr %1068, align 8, !tbaa !46
  %1078 = getelementptr inbounds i64, ptr %1077, i64 %1076
  %1079 = load i64, ptr %1078, align 8, !tbaa !31
  %1080 = icmp eq i64 %1079, 1
  %1081 = icmp slt i64 %1079, 1
  %1082 = add i64 %1076, 1
  %1083 = select i1 %1081, i64 %1070, i64 %1076
  %1084 = select i1 %1081, i64 %1082, i64 %1071
  br i1 %1080, label %1085, label %1069, !llvm.loop !121

1085:                                             ; preds = %1073
  %1086 = icmp sgt i64 %1076, -1
  br i1 %1086, label %1087, label %.loopexit.i281

1087:                                             ; preds = %1085
  %1088 = getelementptr inbounds nuw i8, ptr %1052, i64 16
  %1089 = load ptr, ptr %1088, align 8, !tbaa !47
  %1090 = mul i64 %1076, %1054
  %1091 = getelementptr inbounds i8, ptr %1089, i64 %1090
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %45, ptr align 1 %1091, i64 %1054, i1 false)
  br label %buchar_sparsematrix_get.exit282

.loopexit.i281:                                   ; preds = %1069, %1085
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %45, i8 0, i64 %1054, i1 false)
  br label %buchar_sparsematrix_get.exit282

buchar_sparsematrix_get.exit282:                  ; preds = %1087, %.loopexit.i281
  %.0..0..0..fca.0.load38 = load double, ptr %45, align 8
  %.8..8..8..fca.1.gep40.sroa_idx = getelementptr inbounds nuw i8, ptr %45, i64 8
  %.8..8..8..fca.1.load41 = load double, ptr %.8..8..8..fca.1.gep40.sroa_idx, align 8
  %1092 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.0..0..0..fca.0.load38) #31
  %1093 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.8..8..8..fca.1.load41) #31
  %putchar.i283 = tail call i32 @putchar(i32 105)
  %putchar.i284 = tail call i32 @putchar(i32 10)
  %1094 = load ptr, ptr @__bucle.src.7.divided, align 8
  %1095 = getelementptr inbounds nuw i8, ptr %1094, i64 48
  %1096 = load i64, ptr %1095, align 8, !tbaa !118
  %1097 = getelementptr inbounds nuw i8, ptr %1094, i64 24
  %1098 = load i64, ptr %1097, align 8, !tbaa !119
  %1099 = icmp slt i64 %1098, 1
  br i1 %1099, label %1104, label %1100

1100:                                             ; preds = %buchar_sparsematrix_get.exit282
  %1101 = getelementptr inbounds nuw i8, ptr %1094, i64 32
  %1102 = load i64, ptr %1101, align 8, !tbaa !120
  %1103 = icmp sgt i64 %1102, 0
  br i1 %1103, label %1105, label %1104

1104:                                             ; preds = %1100, %buchar_sparsematrix_get.exit282
  tail call void @buchar_sparse_index_error(i64 noundef 0, i64 noundef 0) #31
  unreachable

1105:                                             ; preds = %1100
  %1106 = load ptr, ptr %1094, align 8, !tbaa !34
  %1107 = load i64, ptr %1106, align 8, !tbaa !31
  %1108 = getelementptr i8, ptr %1106, i64 8
  %1109 = load i64, ptr %1108, align 8, !tbaa !31
  %1110 = getelementptr inbounds nuw i8, ptr %1094, i64 8
  br label %1111

1111:                                             ; preds = %1115, %1105
  %1112 = phi i64 [ %1109, %1105 ], [ %1125, %1115 ]
  %1113 = phi i64 [ %1107, %1105 ], [ %1126, %1115 ]
  %1114 = icmp slt i64 %1113, %1112
  br i1 %1114, label %1115, label %.loopexit.i285

1115:                                             ; preds = %1111
  %1116 = sub i64 %1112, %1113
  %1117 = sdiv i64 %1116, 2
  %1118 = add i64 %1117, %1113
  %1119 = load ptr, ptr %1110, align 8, !tbaa !46
  %1120 = getelementptr inbounds i64, ptr %1119, i64 %1118
  %1121 = load i64, ptr %1120, align 8, !tbaa !31
  %1122 = icmp eq i64 %1121, 0
  %1123 = icmp slt i64 %1121, 0
  %1124 = add i64 %1118, 1
  %1125 = select i1 %1123, i64 %1112, i64 %1118
  %1126 = select i1 %1123, i64 %1124, i64 %1113
  br i1 %1122, label %1127, label %1111, !llvm.loop !121

1127:                                             ; preds = %1115
  %1128 = icmp sgt i64 %1118, -1
  br i1 %1128, label %1129, label %.loopexit.i285

1129:                                             ; preds = %1127
  %1130 = getelementptr inbounds nuw i8, ptr %1094, i64 16
  %1131 = load ptr, ptr %1130, align 8, !tbaa !47
  %1132 = mul i64 %1118, %1096
  %1133 = getelementptr inbounds i8, ptr %1131, i64 %1132
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %46, ptr align 1 %1133, i64 %1096, i1 false)
  br label %buchar_sparsematrix_get.exit286

.loopexit.i285:                                   ; preds = %1111, %1127
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %46, i8 0, i64 %1096, i1 false)
  br label %buchar_sparsematrix_get.exit286

buchar_sparsematrix_get.exit286:                  ; preds = %1129, %.loopexit.i285
  %.0..0..0..fca.0.load32 = load double, ptr %46, align 8
  %.8..8..8..fca.1.gep34.sroa_idx = getelementptr inbounds nuw i8, ptr %46, i64 8
  %.8..8..8..fca.1.load35 = load double, ptr %.8..8..8..fca.1.gep34.sroa_idx, align 8
  %1134 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.0..0..0..fca.0.load32) #31
  %1135 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.8..8..8..fca.1.load35) #31
  %putchar.i287 = tail call i32 @putchar(i32 105)
  %putchar.i288 = tail call i32 @putchar(i32 10)
  %1136 = load ptr, ptr @__bucle.src.7.divided, align 8
  %1137 = getelementptr inbounds nuw i8, ptr %1136, i64 48
  %1138 = load i64, ptr %1137, align 8, !tbaa !118
  %1139 = getelementptr inbounds nuw i8, ptr %1136, i64 24
  %1140 = load i64, ptr %1139, align 8, !tbaa !119
  %1141 = icmp slt i64 %1140, 2
  br i1 %1141, label %1146, label %1142

1142:                                             ; preds = %buchar_sparsematrix_get.exit286
  %1143 = getelementptr inbounds nuw i8, ptr %1136, i64 32
  %1144 = load i64, ptr %1143, align 8, !tbaa !120
  %1145 = icmp sgt i64 %1144, 1
  br i1 %1145, label %1147, label %1146

1146:                                             ; preds = %1142, %buchar_sparsematrix_get.exit286
  tail call void @buchar_sparse_index_error(i64 noundef 1, i64 noundef 1) #31
  unreachable

1147:                                             ; preds = %1142
  %1148 = load ptr, ptr %1136, align 8, !tbaa !34
  %1149 = getelementptr inbounds nuw i8, ptr %1148, i64 8
  %1150 = load i64, ptr %1149, align 8, !tbaa !31
  %1151 = getelementptr i8, ptr %1148, i64 16
  %1152 = load i64, ptr %1151, align 8, !tbaa !31
  %1153 = getelementptr inbounds nuw i8, ptr %1136, i64 8
  br label %1154

1154:                                             ; preds = %1158, %1147
  %1155 = phi i64 [ %1152, %1147 ], [ %1168, %1158 ]
  %1156 = phi i64 [ %1150, %1147 ], [ %1169, %1158 ]
  %1157 = icmp slt i64 %1156, %1155
  br i1 %1157, label %1158, label %.loopexit.i289

1158:                                             ; preds = %1154
  %1159 = sub i64 %1155, %1156
  %1160 = sdiv i64 %1159, 2
  %1161 = add i64 %1160, %1156
  %1162 = load ptr, ptr %1153, align 8, !tbaa !46
  %1163 = getelementptr inbounds i64, ptr %1162, i64 %1161
  %1164 = load i64, ptr %1163, align 8, !tbaa !31
  %1165 = icmp eq i64 %1164, 1
  %1166 = icmp slt i64 %1164, 1
  %1167 = add i64 %1161, 1
  %1168 = select i1 %1166, i64 %1155, i64 %1161
  %1169 = select i1 %1166, i64 %1167, i64 %1156
  br i1 %1165, label %1170, label %1154, !llvm.loop !121

1170:                                             ; preds = %1158
  %1171 = icmp sgt i64 %1161, -1
  br i1 %1171, label %1172, label %.loopexit.i289

1172:                                             ; preds = %1170
  %1173 = getelementptr inbounds nuw i8, ptr %1136, i64 16
  %1174 = load ptr, ptr %1173, align 8, !tbaa !47
  %1175 = mul i64 %1161, %1138
  %1176 = getelementptr inbounds i8, ptr %1174, i64 %1175
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %47, ptr align 1 %1176, i64 %1138, i1 false)
  br label %buchar_sparsematrix_get.exit290

.loopexit.i289:                                   ; preds = %1154, %1170
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %47, i8 0, i64 %1138, i1 false)
  br label %buchar_sparsematrix_get.exit290

buchar_sparsematrix_get.exit290:                  ; preds = %1172, %.loopexit.i289
  %.0..0..0..fca.0.load26 = load double, ptr %47, align 8
  %.8..8..8..fca.1.gep28.sroa_idx = getelementptr inbounds nuw i8, ptr %47, i64 8
  %.8..8..8..fca.1.load29 = load double, ptr %.8..8..8..fca.1.gep28.sroa_idx, align 8
  %1177 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.0..0..0..fca.0.load26) #31
  %1178 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.8..8..8..fca.1.load29) #31
  %putchar.i291 = tail call i32 @putchar(i32 105)
  %putchar.i292 = tail call i32 @putchar(i32 10)
  %1179 = load ptr, ptr @__bucle.src.14.complex_matrix, align 8
  %1180 = getelementptr inbounds nuw i8, ptr %1179, i64 24
  %1181 = load i64, ptr %1180, align 4
  %1182 = getelementptr inbounds nuw i8, ptr %1179, i64 32
  %1183 = load i64, ptr %1182, align 4
  %1184 = load ptr, ptr %1179, align 8
  %1185 = getelementptr inbounds nuw i8, ptr %1179, i64 8
  %1186 = load ptr, ptr %1185, align 8
  %1187 = getelementptr inbounds nuw i8, ptr %1179, i64 16
  %1188 = load ptr, ptr %1187, align 8
  call void @buchar_linalg_sptranspose_c128(ptr nonnull %48, ptr nonnull %49, ptr nonnull %50, ptr nonnull %51, ptr nonnull %52, ptr %1184, ptr %1186, ptr %1188, i64 %1181, i64 %1183, i64 0)
  %1189 = load i32, ptr %48, align 8
  %.not180 = icmp eq i32 %1189, 0
  br i1 %.not180, label %linalg.status.ok25, label %linalg.status.err24

linalg.status.err24:                              ; preds = %buchar_sparsematrix_get.exit290
  %1190 = getelementptr inbounds nuw i8, ptr %48, i64 8
  %1191 = load i64, ptr %1190, align 8
  tail call void @buchar_linalg_status_error(ptr nonnull @.str.lit.642, i32 %1189, i64 %1191)
  unreachable

linalg.status.ok25:                               ; preds = %buchar_sparsematrix_get.exit290
  %1192 = load ptr, ptr %49, align 8
  %1193 = load ptr, ptr %50, align 8
  %1194 = load ptr, ptr %51, align 8
  %1195 = load i64, ptr %52, align 8
  %1196 = tail call ptr @buchar_sparsematrix_adopt(ptr %1192, ptr %1193, ptr %1194, i64 %1183, i64 %1181, i64 %1195, i64 16)
  store ptr %1196, ptr @__bucle.src.10.transposed, align 8
  %1197 = load ptr, ptr @__bucle.src.14.complex_matrix, align 8
  %1198 = getelementptr inbounds nuw i8, ptr %1197, i64 24
  %1199 = load i64, ptr %1198, align 4
  %1200 = getelementptr inbounds nuw i8, ptr %1197, i64 32
  %1201 = load i64, ptr %1200, align 4
  %1202 = load ptr, ptr %1197, align 8
  %1203 = getelementptr inbounds nuw i8, ptr %1197, i64 8
  %1204 = load ptr, ptr %1203, align 8
  %1205 = getelementptr inbounds nuw i8, ptr %1197, i64 16
  %1206 = load ptr, ptr %1205, align 8
  call void @buchar_linalg_sptranspose_c128(ptr nonnull %53, ptr nonnull %54, ptr nonnull %55, ptr nonnull %56, ptr nonnull %57, ptr %1202, ptr %1204, ptr %1206, i64 %1199, i64 %1201, i64 1)
  %1207 = load i32, ptr %53, align 8
  %.not181 = icmp eq i32 %1207, 0
  br i1 %.not181, label %linalg.status.ok27, label %linalg.status.err26

linalg.status.err26:                              ; preds = %linalg.status.ok25
  %1208 = getelementptr inbounds nuw i8, ptr %53, i64 8
  %1209 = load i64, ptr %1208, align 8
  tail call void @buchar_linalg_status_error(ptr nonnull @.str.lit.675, i32 %1207, i64 %1209)
  unreachable

linalg.status.ok27:                               ; preds = %linalg.status.ok25
  %1210 = load ptr, ptr %54, align 8
  %1211 = load ptr, ptr %55, align 8
  %1212 = load ptr, ptr %56, align 8
  %1213 = load i64, ptr %57, align 8
  %1214 = tail call ptr @buchar_sparsematrix_adopt(ptr %1210, ptr %1211, ptr %1212, i64 %1201, i64 %1199, i64 %1213, i64 16)
  store ptr %1214, ptr @__bucle.src.9.adjointed, align 8
  %1215 = load ptr, ptr @__bucle.src.10.transposed, align 8
  %1216 = getelementptr inbounds nuw i8, ptr %1215, i64 48
  %1217 = load i64, ptr %1216, align 8, !tbaa !118
  %1218 = getelementptr inbounds nuw i8, ptr %1215, i64 24
  %1219 = load i64, ptr %1218, align 8, !tbaa !119
  %1220 = icmp slt i64 %1219, 2
  br i1 %1220, label %1225, label %1221

1221:                                             ; preds = %linalg.status.ok27
  %1222 = getelementptr inbounds nuw i8, ptr %1215, i64 32
  %1223 = load i64, ptr %1222, align 8, !tbaa !120
  %1224 = icmp sgt i64 %1223, 0
  br i1 %1224, label %1226, label %1225

1225:                                             ; preds = %1221, %linalg.status.ok27
  tail call void @buchar_sparse_index_error(i64 noundef 1, i64 noundef 0) #31
  unreachable

1226:                                             ; preds = %1221
  %1227 = load ptr, ptr %1215, align 8, !tbaa !34
  %1228 = getelementptr inbounds nuw i8, ptr %1227, i64 8
  %1229 = load i64, ptr %1228, align 8, !tbaa !31
  %1230 = getelementptr i8, ptr %1227, i64 16
  %1231 = load i64, ptr %1230, align 8, !tbaa !31
  %1232 = getelementptr inbounds nuw i8, ptr %1215, i64 8
  br label %1233

1233:                                             ; preds = %1237, %1226
  %1234 = phi i64 [ %1231, %1226 ], [ %1247, %1237 ]
  %1235 = phi i64 [ %1229, %1226 ], [ %1248, %1237 ]
  %1236 = icmp slt i64 %1235, %1234
  br i1 %1236, label %1237, label %.loopexit.i293

1237:                                             ; preds = %1233
  %1238 = sub i64 %1234, %1235
  %1239 = sdiv i64 %1238, 2
  %1240 = add i64 %1239, %1235
  %1241 = load ptr, ptr %1232, align 8, !tbaa !46
  %1242 = getelementptr inbounds i64, ptr %1241, i64 %1240
  %1243 = load i64, ptr %1242, align 8, !tbaa !31
  %1244 = icmp eq i64 %1243, 0
  %1245 = icmp slt i64 %1243, 0
  %1246 = add i64 %1240, 1
  %1247 = select i1 %1245, i64 %1234, i64 %1240
  %1248 = select i1 %1245, i64 %1246, i64 %1235
  br i1 %1244, label %1249, label %1233, !llvm.loop !121

1249:                                             ; preds = %1237
  %1250 = icmp sgt i64 %1240, -1
  br i1 %1250, label %1251, label %.loopexit.i293

1251:                                             ; preds = %1249
  %1252 = getelementptr inbounds nuw i8, ptr %1215, i64 16
  %1253 = load ptr, ptr %1252, align 8, !tbaa !47
  %1254 = mul i64 %1240, %1217
  %1255 = getelementptr inbounds i8, ptr %1253, i64 %1254
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %58, ptr align 1 %1255, i64 %1217, i1 false)
  br label %buchar_sparsematrix_get.exit294

.loopexit.i293:                                   ; preds = %1233, %1249
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %58, i8 0, i64 %1217, i1 false)
  br label %buchar_sparsematrix_get.exit294

buchar_sparsematrix_get.exit294:                  ; preds = %1251, %.loopexit.i293
  %.0..0..0..fca.0.load20 = load double, ptr %58, align 8
  %.8..8..8..fca.1.gep22.sroa_idx = getelementptr inbounds nuw i8, ptr %58, i64 8
  %.8..8..8..fca.1.load23 = load double, ptr %.8..8..8..fca.1.gep22.sroa_idx, align 8
  %1256 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.0..0..0..fca.0.load20) #31
  %1257 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.8..8..8..fca.1.load23) #31
  %putchar.i295 = tail call i32 @putchar(i32 105)
  %putchar.i296 = tail call i32 @putchar(i32 10)
  %1258 = load ptr, ptr @__bucle.src.9.adjointed, align 8
  %1259 = getelementptr inbounds nuw i8, ptr %1258, i64 48
  %1260 = load i64, ptr %1259, align 8, !tbaa !118
  %1261 = getelementptr inbounds nuw i8, ptr %1258, i64 24
  %1262 = load i64, ptr %1261, align 8, !tbaa !119
  %1263 = icmp slt i64 %1262, 2
  br i1 %1263, label %1268, label %1264

1264:                                             ; preds = %buchar_sparsematrix_get.exit294
  %1265 = getelementptr inbounds nuw i8, ptr %1258, i64 32
  %1266 = load i64, ptr %1265, align 8, !tbaa !120
  %1267 = icmp sgt i64 %1266, 0
  br i1 %1267, label %1269, label %1268

1268:                                             ; preds = %1264, %buchar_sparsematrix_get.exit294
  tail call void @buchar_sparse_index_error(i64 noundef 1, i64 noundef 0) #31
  unreachable

1269:                                             ; preds = %1264
  %1270 = load ptr, ptr %1258, align 8, !tbaa !34
  %1271 = getelementptr inbounds nuw i8, ptr %1270, i64 8
  %1272 = load i64, ptr %1271, align 8, !tbaa !31
  %1273 = getelementptr i8, ptr %1270, i64 16
  %1274 = load i64, ptr %1273, align 8, !tbaa !31
  %1275 = getelementptr inbounds nuw i8, ptr %1258, i64 8
  br label %1276

1276:                                             ; preds = %1280, %1269
  %1277 = phi i64 [ %1274, %1269 ], [ %1290, %1280 ]
  %1278 = phi i64 [ %1272, %1269 ], [ %1291, %1280 ]
  %1279 = icmp slt i64 %1278, %1277
  br i1 %1279, label %1280, label %.loopexit.i297

1280:                                             ; preds = %1276
  %1281 = sub i64 %1277, %1278
  %1282 = sdiv i64 %1281, 2
  %1283 = add i64 %1282, %1278
  %1284 = load ptr, ptr %1275, align 8, !tbaa !46
  %1285 = getelementptr inbounds i64, ptr %1284, i64 %1283
  %1286 = load i64, ptr %1285, align 8, !tbaa !31
  %1287 = icmp eq i64 %1286, 0
  %1288 = icmp slt i64 %1286, 0
  %1289 = add i64 %1283, 1
  %1290 = select i1 %1288, i64 %1277, i64 %1283
  %1291 = select i1 %1288, i64 %1289, i64 %1278
  br i1 %1287, label %1292, label %1276, !llvm.loop !121

1292:                                             ; preds = %1280
  %1293 = icmp sgt i64 %1283, -1
  br i1 %1293, label %1294, label %.loopexit.i297

1294:                                             ; preds = %1292
  %1295 = getelementptr inbounds nuw i8, ptr %1258, i64 16
  %1296 = load ptr, ptr %1295, align 8, !tbaa !47
  %1297 = mul i64 %1283, %1260
  %1298 = getelementptr inbounds i8, ptr %1296, i64 %1297
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %59, ptr align 1 %1298, i64 %1260, i1 false)
  br label %buchar_sparsematrix_get.exit298

.loopexit.i297:                                   ; preds = %1276, %1292
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %59, i8 0, i64 %1260, i1 false)
  br label %buchar_sparsematrix_get.exit298

buchar_sparsematrix_get.exit298:                  ; preds = %1294, %.loopexit.i297
  %.0..0..0..fca.0.load = load double, ptr %59, align 8
  %.8..8..8..fca.1.gep.sroa_idx = getelementptr inbounds nuw i8, ptr %59, i64 8
  %.8..8..8..fca.1.load = load double, ptr %.8..8..8..fca.1.gep.sroa_idx, align 8
  %1299 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.0..0..0..fca.0.load) #31
  %1300 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.8..8..8..fca.1.load) #31
  %putchar.i299 = tail call i32 @putchar(i32 105)
  %putchar.i300 = tail call i32 @putchar(i32 10)
  %1301 = tail call ptr @buchar_dynarray_new(i64 1, i64 16)
  %1302 = getelementptr inbounds nuw i8, ptr %1301, i64 8
  %1303 = load ptr, ptr %1302, align 8, !tbaa !92
  store i64 2, ptr %1303, align 8, !tbaa !31
  tail call void @buchar_dynarray_commit(ptr nonnull %1301)
  %1304 = load ptr, ptr %1301, align 8, !tbaa !94
  %1305 = getelementptr inbounds nuw i8, ptr %1301, i64 32
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %1304, i8 0, i64 16, i1 false)
  %1306 = load ptr, ptr %1301, align 8, !tbaa !94
  %1307 = load i64, ptr %1305, align 8, !tbaa !95
  %1308 = getelementptr inbounds i8, ptr %1306, i64 %1307
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %1308, i8 0, i64 16, i1 false)
  store ptr %1301, ptr @__bucle.src.12.product_into, align 8
  %1309 = load ptr, ptr @__bucle.src.14.integer_matrix, align 8
  %1310 = load ptr, ptr @__bucle.src.14.complex_vector, align 8
  %1311 = getelementptr inbounds nuw i8, ptr %1310, i64 8
  %1312 = load ptr, ptr %1311, align 8, !tbaa !92
  %1313 = load i64, ptr %1312, align 8, !tbaa !31
  %1314 = getelementptr inbounds nuw i8, ptr %1309, i64 32
  %1315 = load i64, ptr %1314, align 4
  %.not194 = icmp eq i64 %1313, %1315
  br i1 %.not194, label %linalg.extent.ok29, label %linalg.extent.err28

linalg.extent.err28:                              ; preds = %buchar_sparsematrix_get.exit298
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.745, ptr nonnull @.str.lit.819, i64 %1315, i64 %1313)
  unreachable

linalg.extent.ok29:                               ; preds = %buchar_sparsematrix_get.exit298
  %1316 = getelementptr inbounds nuw i8, ptr %1309, i64 24
  %1317 = load i64, ptr %1316, align 4
  %1318 = load ptr, ptr %1302, align 8, !tbaa !92
  %1319 = load i64, ptr %1318, align 8, !tbaa !31
  %.not195 = icmp eq i64 %1319, %1317
  br i1 %.not195, label %linalg.extent.ok31, label %linalg.extent.err30

linalg.extent.err30:                              ; preds = %linalg.extent.ok29
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.745, ptr nonnull @.str.lit.826, i64 %1317, i64 %1319)
  unreachable

linalg.extent.ok31:                               ; preds = %linalg.extent.ok29
  %1320 = load ptr, ptr %1301, align 8, !tbaa !94
  %1321 = load ptr, ptr %1309, align 8
  %1322 = getelementptr inbounds nuw i8, ptr %1309, i64 8
  %1323 = load ptr, ptr %1322, align 8
  %1324 = getelementptr inbounds nuw i8, ptr %1309, i64 16
  %1325 = load ptr, ptr %1324, align 8
  %1326 = load ptr, ptr %1310, align 8, !tbaa !94
  tail call void @llvm.experimental.noalias.scope.decl(metadata !122)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !125)
  %1327 = icmp sgt i64 %1317, 0
  br i1 %1327, label %1328, label %buchar_linalg_spmv_c128.exit303.thread

1328:                                             ; preds = %linalg.extent.ok31
  %1329 = load i64, ptr %1321, align 8, !tbaa !31, !alias.scope !122, !noalias !125
  br label %1330

1330:                                             ; preds = %.loopexit.i301, %1328
  %1331 = phi i64 [ %1335, %.loopexit.i301 ], [ %1329, %1328 ]
  %1332 = phi i64 [ %1333, %.loopexit.i301 ], [ 0, %1328 ]
  %1333 = add nuw nsw i64 %1332, 1
  %1334 = getelementptr inbounds nuw i64, ptr %1321, i64 %1333
  %1335 = load i64, ptr %1334, align 8, !tbaa !31, !alias.scope !122, !noalias !125
  %1336 = icmp slt i64 %1331, %1335
  br i1 %1336, label %.preheader.i302, label %.loopexit.i301

.loopexit.i301:                                   ; preds = %.preheader.i302, %1330
  %1337 = phi <2 x double> [ zeroinitializer, %1330 ], [ %1362, %.preheader.i302 ]
  %1338 = getelementptr inbounds nuw { double, double }, ptr %1320, i64 %1332
  store <2 x double> %1337, ptr %1338, align 8, !tbaa !101, !noalias !127
  %1339 = icmp eq i64 %1333, %1317
  br i1 %1339, label %buchar_dynarray_addr1.exit304, label %1330, !llvm.loop !104

.preheader.i302:                                  ; preds = %1330, %.preheader.i302
  %1340 = phi i64 [ %1363, %.preheader.i302 ], [ %1331, %1330 ]
  %1341 = phi <2 x double> [ %1362, %.preheader.i302 ], [ zeroinitializer, %1330 ]
  %1342 = getelementptr inbounds i64, ptr %1325, i64 %1340
  %1343 = load i64, ptr %1342, align 8, !tbaa !31, !noalias !128
  %1344 = sitofp i64 %1343 to double
  %1345 = insertelement <2 x double> <double poison, double 0.000000e+00>, double %1344, i64 0
  %1346 = getelementptr inbounds i64, ptr %1323, i64 %1340
  %1347 = load i64, ptr %1346, align 8, !tbaa !31, !alias.scope !125, !noalias !122
  %1348 = getelementptr inbounds { double, double }, ptr %1326, i64 %1347
  %1349 = load double, ptr %1348, align 8, !tbaa !101, !noalias !127
  %1350 = getelementptr inbounds nuw i8, ptr %1348, i64 8
  %1351 = load double, ptr %1350, align 8, !tbaa !101, !noalias !127
  %1352 = insertelement <2 x double> poison, double %1349, i64 0
  %1353 = shufflevector <2 x double> %1352, <2 x double> poison, <2 x i32> zeroinitializer
  %1354 = fmul <2 x double> %1345, %1353
  %1355 = insertelement <2 x double> poison, double %1351, i64 0
  %1356 = shufflevector <2 x double> %1345, <2 x double> poison, <2 x i32> <i32 1, i32 0>
  %1357 = shufflevector <2 x double> %1355, <2 x double> poison, <2 x i32> zeroinitializer
  %1358 = fmul <2 x double> %1356, %1357
  %1359 = fsub <2 x double> %1354, %1358
  %1360 = fadd <2 x double> %1354, %1358
  %1361 = shufflevector <2 x double> %1359, <2 x double> %1360, <2 x i32> <i32 0, i32 3>
  %1362 = fadd <2 x double> %1341, %1361
  %1363 = add nsw i64 %1340, 1
  %1364 = icmp eq i64 %1363, %1335
  br i1 %1364, label %.loopexit.i301, label %.preheader.i302, !llvm.loop !108

buchar_linalg_spmv_c128.exit303.thread:           ; preds = %linalg.extent.ok31
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 0, i64 noundef %1317)
  unreachable

buchar_dynarray_addr1.exit304:                    ; preds = %.loopexit.i301
  %.unpack196 = load double, ptr %1320, align 8
  %.elt197 = getelementptr inbounds nuw i8, ptr %1320, i64 8
  %.unpack198 = load double, ptr %.elt197, align 8
  %1365 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack196) #31
  %1366 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack198) #31
  %putchar.i305 = tail call i32 @putchar(i32 105)
  %putchar.i306 = tail call i32 @putchar(i32 10)
  %1367 = load ptr, ptr @__bucle.src.12.product_into, align 8
  %1368 = getelementptr inbounds nuw i8, ptr %1367, i64 8
  %1369 = load ptr, ptr %1368, align 8, !tbaa !92
  %1370 = load i64, ptr %1369, align 8, !tbaa !31
  %1371 = icmp sgt i64 %1370, 1
  br i1 %1371, label %buchar_dynarray_addr1.exit307, label %1372

1372:                                             ; preds = %buchar_dynarray_addr1.exit304
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 1, i64 noundef %1370)
  unreachable

buchar_dynarray_addr1.exit307:                    ; preds = %buchar_dynarray_addr1.exit304
  %1373 = load ptr, ptr %1367, align 8, !tbaa !94
  %1374 = getelementptr inbounds nuw i8, ptr %1367, i64 32
  %1375 = load i64, ptr %1374, align 8, !tbaa !95
  %1376 = getelementptr inbounds i8, ptr %1373, i64 %1375
  %.unpack201 = load double, ptr %1376, align 8
  %.elt202 = getelementptr inbounds nuw i8, ptr %1376, i64 8
  %.unpack203 = load double, ptr %.elt202, align 8
  %1377 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack201) #31
  %1378 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack203) #31
  %putchar.i308 = tail call i32 @putchar(i32 105)
  %putchar.i309 = tail call i32 @putchar(i32 10)
  %1379 = tail call ptr @buchar_dynarray_new(i64 1, i64 16)
  %1380 = getelementptr inbounds nuw i8, ptr %1379, i64 8
  %1381 = load ptr, ptr %1380, align 8, !tbaa !92
  store i64 2, ptr %1381, align 8, !tbaa !31
  tail call void @buchar_dynarray_commit(ptr nonnull %1379)
  %1382 = load ptr, ptr %1379, align 8, !tbaa !94
  %1383 = getelementptr inbounds nuw i8, ptr %1379, i64 32
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %1382, i8 0, i64 16, i1 false)
  %1384 = load ptr, ptr %1379, align 8, !tbaa !94
  %1385 = load i64, ptr %1383, align 8, !tbaa !95
  %1386 = getelementptr inbounds i8, ptr %1384, i64 %1385
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %1386, i8 0, i64 16, i1 false)
  store ptr %1379, ptr @__bucle.src.14.transpose_into, align 8
  %1387 = load ptr, ptr @__bucle.src.14.complex_matrix, align 8
  %1388 = load ptr, ptr @__bucle.src.14.integer_vector, align 8
  %1389 = getelementptr inbounds nuw i8, ptr %1388, i64 8
  %1390 = load ptr, ptr %1389, align 8, !tbaa !92
  %1391 = load i64, ptr %1390, align 8, !tbaa !31
  %1392 = getelementptr inbounds nuw i8, ptr %1387, i64 24
  %1393 = load i64, ptr %1392, align 4
  %.not214 = icmp eq i64 %1391, %1393
  br i1 %.not214, label %linalg.extent.ok33, label %linalg.extent.err32

linalg.extent.err32:                              ; preds = %buchar_dynarray_addr1.exit307
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.832, ptr nonnull @.str.lit.819, i64 %1393, i64 %1391)
  unreachable

linalg.extent.ok33:                               ; preds = %buchar_dynarray_addr1.exit307
  %1394 = getelementptr inbounds nuw i8, ptr %1387, i64 32
  %1395 = load i64, ptr %1394, align 4
  %1396 = load ptr, ptr %1380, align 8, !tbaa !92
  %1397 = load i64, ptr %1396, align 8, !tbaa !31
  %.not215 = icmp eq i64 %1397, %1395
  br i1 %.not215, label %linalg.extent.ok35, label %linalg.extent.err34

linalg.extent.err34:                              ; preds = %linalg.extent.ok33
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.832, ptr nonnull @.str.lit.826, i64 %1395, i64 %1397)
  unreachable

linalg.extent.ok35:                               ; preds = %linalg.extent.ok33
  %1398 = load ptr, ptr %1388, align 8, !tbaa !94
  %1399 = load ptr, ptr %1379, align 8, !tbaa !94
  %1400 = icmp slt i64 %1391, 1
  %1401 = icmp slt i64 %1395, 1
  %1402 = or i1 %1400, %1401
  br i1 %1402, label %buchar_linalg_require_no_overlap.exit, label %1403

1403:                                             ; preds = %linalg.extent.ok35
  %1404 = ptrtoint ptr %1398 to i64
  %1405 = ptrtoint ptr %1399 to i64
  %1406 = sub i64 %1404, %1405
  %1407 = and i64 %1406, 15
  %1408 = icmp eq i64 %1407, 0
  %min.iters.check = icmp ult i64 %1391, 4
  br i1 %min.iters.check, label %scalar.ph.preheader, label %vector.ph

vector.ph:                                        ; preds = %1403
  %n.vec = and i64 %1391, 9223372036854775804
  %broadcast.splatinsert = insertelement <4 x i64> poison, i64 %1406, i64 0
  %broadcast.splat = shufflevector <4 x i64> %broadcast.splatinsert, <4 x i64> poison, <4 x i32> zeroinitializer
  %broadcast.splatinsert827 = insertelement <4 x i1> poison, i1 %1408, i64 0
  %broadcast.splat828 = shufflevector <4 x i1> %broadcast.splatinsert827, <4 x i1> poison, <4 x i32> zeroinitializer
  %broadcast.splatinsert829 = insertelement <4 x i64> poison, i64 %1395, i64 0
  %broadcast.splat830 = shufflevector <4 x i64> %broadcast.splatinsert829, <4 x i64> poison, <4 x i32> zeroinitializer
  br label %vector.body

vector.body:                                      ; preds = %vector.body, %vector.ph
  %index = phi i64 [ 0, %vector.ph ], [ %index.next, %vector.body ]
  %vec.ind = phi <4 x i64> [ <i64 0, i64 1, i64 2, i64 3>, %vector.ph ], [ %vec.ind.next, %vector.body ]
  %1409 = shl <4 x i64> %vec.ind, splat (i64 4)
  %1410 = add <4 x i64> %broadcast.splat, %1409
  %1411 = sdiv <4 x i64> %1410, splat (i64 16)
  %1412 = icmp ult <4 x i64> %1411, %broadcast.splat830
  %1413 = and <4 x i1> %broadcast.splat828, %1412
  %index.next = add nuw i64 %index, 4
  %1414 = freeze <4 x i1> %1413
  %1415 = bitcast <4 x i1> %1414 to i4
  %1416 = icmp ne i4 %1415, 0
  %1417 = icmp eq i64 %index.next, %n.vec
  %vec.ind.next = add nuw nsw <4 x i64> %vec.ind, splat (i64 4)
  %1418 = or i1 %1416, %1417
  br i1 %1418, label %middle.split, label %vector.body, !llvm.loop !131

middle.split:                                     ; preds = %vector.body
  br i1 %1416, label %vector.early.exit, label %middle.block

middle.block:                                     ; preds = %middle.split
  %cmp.n = icmp eq i64 %1391, %n.vec
  br i1 %cmp.n, label %buchar_linalg_require_no_overlap.exit, label %scalar.ph.preheader

scalar.ph.preheader:                              ; preds = %1403, %middle.block
  %.ph = phi i64 [ 0, %1403 ], [ %n.vec, %middle.block ]
  br label %scalar.ph

scalar.ph:                                        ; preds = %scalar.ph.preheader, %1427
  %1419 = phi i64 [ %1428, %1427 ], [ %.ph, %scalar.ph.preheader ]
  %1420 = shl i64 %1419, 4
  %1421 = add i64 %1406, %1420
  %1422 = sdiv i64 %1421, 16
  %1423 = icmp ult i64 %1422, %1395
  %1424 = and i1 %1408, %1423
  br i1 %1424, label %vector.early.exit, label %1427

vector.early.exit:                                ; preds = %scalar.ph, %middle.split
  %1425 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.142, ptr noundef nonnull @.str.2.120) #31
  %1426 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.142, ptr noundef nonnull @.str.lit.832) #31
  %puts.i = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #33
  unreachable

1427:                                             ; preds = %scalar.ph
  %1428 = add nuw nsw i64 %1419, 1
  %1429 = icmp eq i64 %1428, %1391
  br i1 %1429, label %buchar_linalg_require_no_overlap.exit, label %scalar.ph, !llvm.loop !134

buchar_linalg_require_no_overlap.exit:            ; preds = %1427, %middle.block, %linalg.extent.ok35
  %1430 = load ptr, ptr %1387, align 8
  %1431 = getelementptr inbounds nuw i8, ptr %1387, i64 8
  %1432 = load ptr, ptr %1431, align 8
  %1433 = getelementptr inbounds nuw i8, ptr %1387, i64 16
  %1434 = load ptr, ptr %1433, align 8
  tail call void @llvm.experimental.noalias.scope.decl(metadata !135)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !138)
  %1435 = icmp sgt i64 %1395, 0
  br i1 %1435, label %1436, label %.loopexit6.i

1436:                                             ; preds = %buchar_linalg_require_no_overlap.exit
  %1437 = and i64 %1395, 7
  %1438 = icmp samesign ult i64 %1395, 8
  br i1 %1438, label %.loopexit6.i.loopexit, label %1439

1439:                                             ; preds = %1436
  %1440 = and i64 %1395, 9223372036854775800
  br label %1448

1441:                                             ; preds = %1448
  %1442 = icmp eq i64 %1437, 0
  br i1 %1442, label %.loopexit6.i, label %.loopexit6.i.loopexit

.loopexit6.i.loopexit:                            ; preds = %1441, %1436
  %1443 = phi i64 [ 0, %1436 ], [ %1440, %1441 ]
  %1444 = icmp ne i64 %1437, 0
  tail call void @llvm.assume(i1 %1444)
  %1445 = shl i64 %1443, 4
  %scevgep = getelementptr nuw i8, ptr %1399, i64 %1445
  %1446 = shl nuw nsw i64 %1437, 4
  tail call void @llvm.memset.p0.i64(ptr align 8 %scevgep, i8 0, i64 %1446, i1 false), !noalias !140
  br label %.loopexit6.i

.loopexit6.i:                                     ; preds = %.loopexit6.i.loopexit, %1441, %buchar_linalg_require_no_overlap.exit
  %1447 = icmp sgt i64 %1391, 0
  br i1 %1447, label %.preheader.i311.preheader, label %buchar_linalg_spmvt_c128.exit

.preheader.i311.preheader:                        ; preds = %.loopexit6.i
  %.pre = load i64, ptr %1430, align 8, !tbaa !31, !alias.scope !135, !noalias !138
  br label %.preheader.i311

1448:                                             ; preds = %1448, %1439
  %1449 = phi i64 [ 0, %1439 ], [ %1451, %1448 ]
  %1450 = getelementptr inbounds nuw { double, double }, ptr %1399, i64 %1449
  %1451 = add nuw nsw i64 %1449, 8
  %1452 = icmp eq i64 %1451, %1440
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(128) %1450, i8 0, i64 128, i1 false)
  br i1 %1452, label %1441, label %1448, !llvm.loop !141

.loopexit.i312:                                   ; preds = %1466, %.preheader.i311
  %1453 = icmp eq i64 %1460, %1391
  br i1 %1453, label %buchar_linalg_spmvt_c128.exit, label %.preheader.i311, !llvm.loop !142

.preheader.i311:                                  ; preds = %.preheader.i311.preheader, %.loopexit.i312
  %1454 = phi i64 [ %1462, %.loopexit.i312 ], [ %.pre, %.preheader.i311.preheader ]
  %1455 = phi i64 [ %1460, %.loopexit.i312 ], [ 0, %.preheader.i311.preheader ]
  %1456 = getelementptr inbounds nuw i64, ptr %1398, i64 %1455
  %1457 = load i64, ptr %1456, align 8, !tbaa !31, !noalias !143
  %1458 = sitofp i64 %1457 to double
  %1459 = insertelement <2 x double> <double poison, double 0.000000e+00>, double %1458, i64 0
  %1460 = add nuw nsw i64 %1455, 1
  %1461 = getelementptr inbounds nuw i64, ptr %1430, i64 %1460
  %1462 = load i64, ptr %1461, align 8, !tbaa !31, !alias.scope !135, !noalias !138
  %1463 = icmp slt i64 %1454, %1462
  br i1 %1463, label %1464, label %.loopexit.i312

1464:                                             ; preds = %.preheader.i311
  %1465 = shufflevector <2 x double> %1459, <2 x double> poison, <2 x i32> <i32 1, i32 0>
  br label %1466

1466:                                             ; preds = %1466, %1464
  %1467 = phi i64 [ %1486, %1466 ], [ %1454, %1464 ]
  %1468 = getelementptr inbounds { double, double }, ptr %1434, i64 %1467
  %1469 = load double, ptr %1468, align 8, !tbaa !101, !noalias !140
  %1470 = getelementptr inbounds nuw i8, ptr %1468, i64 8
  %1471 = load double, ptr %1470, align 8, !tbaa !101, !noalias !140
  %1472 = getelementptr inbounds i64, ptr %1432, i64 %1467
  %1473 = load i64, ptr %1472, align 8, !tbaa !31, !alias.scope !138, !noalias !135
  %1474 = getelementptr inbounds { double, double }, ptr %1399, i64 %1473
  %1475 = insertelement <2 x double> poison, double %1469, i64 0
  %1476 = shufflevector <2 x double> %1475, <2 x double> poison, <2 x i32> zeroinitializer
  %1477 = fmul <2 x double> %1459, %1476
  %1478 = insertelement <2 x double> poison, double %1471, i64 0
  %1479 = shufflevector <2 x double> %1478, <2 x double> poison, <2 x i32> zeroinitializer
  %1480 = fmul <2 x double> %1465, %1479
  %1481 = fsub <2 x double> %1477, %1480
  %1482 = fadd <2 x double> %1477, %1480
  %1483 = shufflevector <2 x double> %1481, <2 x double> %1482, <2 x i32> <i32 0, i32 3>
  %1484 = load <2 x double>, ptr %1474, align 8, !tbaa !101, !noalias !140
  %1485 = fadd <2 x double> %1484, %1483
  store <2 x double> %1485, ptr %1474, align 8, !tbaa !101, !noalias !140
  %1486 = add nsw i64 %1467, 1
  %1487 = icmp eq i64 %1486, %1462
  br i1 %1487, label %.loopexit.i312, label %1466, !llvm.loop !146

buchar_linalg_spmvt_c128.exit:                    ; preds = %.loopexit.i312, %.loopexit6.i
  %1488 = load ptr, ptr %1380, align 8, !tbaa !92
  %1489 = load i64, ptr %1488, align 8, !tbaa !31
  %1490 = icmp sgt i64 %1489, 0
  br i1 %1490, label %buchar_dynarray_addr1.exit313, label %1491

1491:                                             ; preds = %buchar_linalg_spmvt_c128.exit
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 0, i64 noundef %1489)
  unreachable

buchar_dynarray_addr1.exit313:                    ; preds = %buchar_linalg_spmvt_c128.exit
  %1492 = load ptr, ptr %1379, align 8, !tbaa !94
  %.unpack216 = load double, ptr %1492, align 8
  %.elt217 = getelementptr inbounds nuw i8, ptr %1492, i64 8
  %.unpack218 = load double, ptr %.elt217, align 8
  %1493 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack216) #31
  %1494 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack218) #31
  %putchar.i314 = tail call i32 @putchar(i32 105)
  %putchar.i315 = tail call i32 @putchar(i32 10)
  %1495 = load ptr, ptr @__bucle.src.14.transpose_into, align 8
  %1496 = getelementptr inbounds nuw i8, ptr %1495, i64 8
  %1497 = load ptr, ptr %1496, align 8, !tbaa !92
  %1498 = load i64, ptr %1497, align 8, !tbaa !31
  %1499 = icmp sgt i64 %1498, 1
  br i1 %1499, label %buchar_dynarray_addr1.exit316, label %1500

1500:                                             ; preds = %buchar_dynarray_addr1.exit313
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 1, i64 noundef %1498)
  unreachable

buchar_dynarray_addr1.exit316:                    ; preds = %buchar_dynarray_addr1.exit313
  %1501 = load ptr, ptr %1495, align 8, !tbaa !94
  %1502 = getelementptr inbounds nuw i8, ptr %1495, i64 32
  %1503 = load i64, ptr %1502, align 8, !tbaa !95
  %1504 = getelementptr inbounds i8, ptr %1501, i64 %1503
  %.unpack221 = load double, ptr %1504, align 8
  %.elt222 = getelementptr inbounds nuw i8, ptr %1504, i64 8
  %.unpack223 = load double, ptr %.elt222, align 8
  %1505 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack221) #31
  %1506 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack223) #31
  %putchar.i317 = tail call i32 @putchar(i32 105)
  %putchar.i318 = tail call i32 @putchar(i32 10)
  %1507 = load ptr, ptr @__bucle.src.13.complex_build, align 8
  %1508 = icmp eq ptr %1507, null
  br i1 %1508, label %bucle_arc_release.exit, label %do_release.i

do_release.i:                                     ; preds = %buchar_dynarray_addr1.exit316
  %hdr.i = getelementptr i8, ptr %1507, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 4
  %rc1.i = add i64 %rc.i, -1
  store i64 %rc1.i, ptr %hdr.i, align 4
  %1509 = icmp eq i64 %rc1.i, 0
  br i1 %1509, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %do_release.i
  %tidp.i = getelementptr i8, ptr %1507, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %1510 = add i32 %tid.i, -1
  %1511 = icmp ult i32 %1510, 63
  br i1 %1511, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %1512 = icmp eq ptr %desc.i, null
  br i1 %1512, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %1513 = icmp eq ptr %dtor.i, null
  br i1 %1513, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %1507)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @free(ptr %hdr.i)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %buchar_dynarray_addr1.exit316, %do_release.i, %skip_dtor.i
  %1514 = load ptr, ptr @__bucle.src.14.complex_matrix, align 8
  %1515 = icmp eq ptr %1514, null
  br i1 %1515, label %bucle_arc_release.exit335, label %do_release.i319

do_release.i319:                                  ; preds = %bucle_arc_release.exit
  %hdr.i320 = getelementptr i8, ptr %1514, i64 -16
  %rc.i321 = load i64, ptr %hdr.i320, align 4
  %rc1.i322 = add i64 %rc.i321, -1
  store i64 %rc1.i322, ptr %hdr.i320, align 4
  %1516 = icmp eq i64 %rc1.i322, 0
  br i1 %1516, label %do_free.i323, label %bucle_arc_release.exit335

do_free.i323:                                     ; preds = %do_release.i319
  %tidp.i324 = getelementptr i8, ptr %1514, i64 -8
  %tid.i325 = load i32, ptr %tidp.i324, align 4
  %1517 = add i32 %tid.i325, -1
  %1518 = icmp ult i32 %1517, 63
  br i1 %1518, label %lookup_desc.i327, label %skip_dtor.i326

lookup_desc.i327:                                 ; preds = %do_free.i323
  %idx.i328 = zext nneg i32 %tid.i325 to i64
  %slot.i329 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i328
  %desc.i330 = load ptr, ptr %slot.i329, align 8
  %1519 = icmp eq ptr %desc.i330, null
  br i1 %1519, label %skip_dtor.i326, label %read_dtor.i331

read_dtor.i331:                                   ; preds = %lookup_desc.i327
  %dtorp.i332 = getelementptr inbounds nuw i8, ptr %desc.i330, i64 16
  %dtor.i333 = load ptr, ptr %dtorp.i332, align 8
  %1520 = icmp eq ptr %dtor.i333, null
  br i1 %1520, label %skip_dtor.i326, label %call_dtor.i334

call_dtor.i334:                                   ; preds = %read_dtor.i331
  tail call void %dtor.i333(ptr nonnull %1514)
  br label %skip_dtor.i326

skip_dtor.i326:                                   ; preds = %call_dtor.i334, %read_dtor.i331, %lookup_desc.i327, %do_free.i323
  tail call void @free(ptr %hdr.i320)
  br label %bucle_arc_release.exit335

bucle_arc_release.exit335:                        ; preds = %bucle_arc_release.exit, %do_release.i319, %skip_dtor.i326
  %1521 = load ptr, ptr @__bucle.src.13.integer_build, align 8
  %1522 = icmp eq ptr %1521, null
  br i1 %1522, label %bucle_arc_release.exit352, label %do_release.i336

do_release.i336:                                  ; preds = %bucle_arc_release.exit335
  %hdr.i337 = getelementptr i8, ptr %1521, i64 -16
  %rc.i338 = load i64, ptr %hdr.i337, align 4
  %rc1.i339 = add i64 %rc.i338, -1
  store i64 %rc1.i339, ptr %hdr.i337, align 4
  %1523 = icmp eq i64 %rc1.i339, 0
  br i1 %1523, label %do_free.i340, label %bucle_arc_release.exit352

do_free.i340:                                     ; preds = %do_release.i336
  %tidp.i341 = getelementptr i8, ptr %1521, i64 -8
  %tid.i342 = load i32, ptr %tidp.i341, align 4
  %1524 = add i32 %tid.i342, -1
  %1525 = icmp ult i32 %1524, 63
  br i1 %1525, label %lookup_desc.i344, label %skip_dtor.i343

lookup_desc.i344:                                 ; preds = %do_free.i340
  %idx.i345 = zext nneg i32 %tid.i342 to i64
  %slot.i346 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i345
  %desc.i347 = load ptr, ptr %slot.i346, align 8
  %1526 = icmp eq ptr %desc.i347, null
  br i1 %1526, label %skip_dtor.i343, label %read_dtor.i348

read_dtor.i348:                                   ; preds = %lookup_desc.i344
  %dtorp.i349 = getelementptr inbounds nuw i8, ptr %desc.i347, i64 16
  %dtor.i350 = load ptr, ptr %dtorp.i349, align 8
  %1527 = icmp eq ptr %dtor.i350, null
  br i1 %1527, label %skip_dtor.i343, label %call_dtor.i351

call_dtor.i351:                                   ; preds = %read_dtor.i348
  tail call void %dtor.i350(ptr nonnull %1521)
  br label %skip_dtor.i343

skip_dtor.i343:                                   ; preds = %call_dtor.i351, %read_dtor.i348, %lookup_desc.i344, %do_free.i340
  tail call void @free(ptr %hdr.i337)
  br label %bucle_arc_release.exit352

bucle_arc_release.exit352:                        ; preds = %bucle_arc_release.exit335, %do_release.i336, %skip_dtor.i343
  %1528 = load ptr, ptr @__bucle.src.14.integer_matrix, align 8
  %1529 = icmp eq ptr %1528, null
  br i1 %1529, label %bucle_arc_release.exit369, label %do_release.i353

do_release.i353:                                  ; preds = %bucle_arc_release.exit352
  %hdr.i354 = getelementptr i8, ptr %1528, i64 -16
  %rc.i355 = load i64, ptr %hdr.i354, align 4
  %rc1.i356 = add i64 %rc.i355, -1
  store i64 %rc1.i356, ptr %hdr.i354, align 4
  %1530 = icmp eq i64 %rc1.i356, 0
  br i1 %1530, label %do_free.i357, label %bucle_arc_release.exit369

do_free.i357:                                     ; preds = %do_release.i353
  %tidp.i358 = getelementptr i8, ptr %1528, i64 -8
  %tid.i359 = load i32, ptr %tidp.i358, align 4
  %1531 = add i32 %tid.i359, -1
  %1532 = icmp ult i32 %1531, 63
  br i1 %1532, label %lookup_desc.i361, label %skip_dtor.i360

lookup_desc.i361:                                 ; preds = %do_free.i357
  %idx.i362 = zext nneg i32 %tid.i359 to i64
  %slot.i363 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i362
  %desc.i364 = load ptr, ptr %slot.i363, align 8
  %1533 = icmp eq ptr %desc.i364, null
  br i1 %1533, label %skip_dtor.i360, label %read_dtor.i365

read_dtor.i365:                                   ; preds = %lookup_desc.i361
  %dtorp.i366 = getelementptr inbounds nuw i8, ptr %desc.i364, i64 16
  %dtor.i367 = load ptr, ptr %dtorp.i366, align 8
  %1534 = icmp eq ptr %dtor.i367, null
  br i1 %1534, label %skip_dtor.i360, label %call_dtor.i368

call_dtor.i368:                                   ; preds = %read_dtor.i365
  tail call void %dtor.i367(ptr nonnull %1528)
  br label %skip_dtor.i360

skip_dtor.i360:                                   ; preds = %call_dtor.i368, %read_dtor.i365, %lookup_desc.i361, %do_free.i357
  tail call void @free(ptr %hdr.i354)
  br label %bucle_arc_release.exit369

bucle_arc_release.exit369:                        ; preds = %bucle_arc_release.exit352, %do_release.i353, %skip_dtor.i360
  %1535 = load ptr, ptr @__bucle.src.14.integer_vector, align 8
  %1536 = icmp eq ptr %1535, null
  br i1 %1536, label %bucle_arc_release.exit386, label %do_release.i370

do_release.i370:                                  ; preds = %bucle_arc_release.exit369
  %hdr.i371 = getelementptr i8, ptr %1535, i64 -16
  %rc.i372 = load i64, ptr %hdr.i371, align 4
  %rc1.i373 = add i64 %rc.i372, -1
  store i64 %rc1.i373, ptr %hdr.i371, align 4
  %1537 = icmp eq i64 %rc1.i373, 0
  br i1 %1537, label %do_free.i374, label %bucle_arc_release.exit386

do_free.i374:                                     ; preds = %do_release.i370
  %tidp.i375 = getelementptr i8, ptr %1535, i64 -8
  %tid.i376 = load i32, ptr %tidp.i375, align 4
  %1538 = add i32 %tid.i376, -1
  %1539 = icmp ult i32 %1538, 63
  br i1 %1539, label %lookup_desc.i378, label %skip_dtor.i377

lookup_desc.i378:                                 ; preds = %do_free.i374
  %idx.i379 = zext nneg i32 %tid.i376 to i64
  %slot.i380 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i379
  %desc.i381 = load ptr, ptr %slot.i380, align 8
  %1540 = icmp eq ptr %desc.i381, null
  br i1 %1540, label %skip_dtor.i377, label %read_dtor.i382

read_dtor.i382:                                   ; preds = %lookup_desc.i378
  %dtorp.i383 = getelementptr inbounds nuw i8, ptr %desc.i381, i64 16
  %dtor.i384 = load ptr, ptr %dtorp.i383, align 8
  %1541 = icmp eq ptr %dtor.i384, null
  br i1 %1541, label %skip_dtor.i377, label %call_dtor.i385

call_dtor.i385:                                   ; preds = %read_dtor.i382
  tail call void %dtor.i384(ptr nonnull %1535)
  br label %skip_dtor.i377

skip_dtor.i377:                                   ; preds = %call_dtor.i385, %read_dtor.i382, %lookup_desc.i378, %do_free.i374
  tail call void @free(ptr %hdr.i371)
  br label %bucle_arc_release.exit386

bucle_arc_release.exit386:                        ; preds = %bucle_arc_release.exit369, %do_release.i370, %skip_dtor.i377
  %1542 = load ptr, ptr @__bucle.src.14.complex_vector, align 8
  %1543 = icmp eq ptr %1542, null
  br i1 %1543, label %bucle_arc_release.exit403, label %do_release.i387

do_release.i387:                                  ; preds = %bucle_arc_release.exit386
  %hdr.i388 = getelementptr i8, ptr %1542, i64 -16
  %rc.i389 = load i64, ptr %hdr.i388, align 4
  %rc1.i390 = add i64 %rc.i389, -1
  store i64 %rc1.i390, ptr %hdr.i388, align 4
  %1544 = icmp eq i64 %rc1.i390, 0
  br i1 %1544, label %do_free.i391, label %bucle_arc_release.exit403

do_free.i391:                                     ; preds = %do_release.i387
  %tidp.i392 = getelementptr i8, ptr %1542, i64 -8
  %tid.i393 = load i32, ptr %tidp.i392, align 4
  %1545 = add i32 %tid.i393, -1
  %1546 = icmp ult i32 %1545, 63
  br i1 %1546, label %lookup_desc.i395, label %skip_dtor.i394

lookup_desc.i395:                                 ; preds = %do_free.i391
  %idx.i396 = zext nneg i32 %tid.i393 to i64
  %slot.i397 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i396
  %desc.i398 = load ptr, ptr %slot.i397, align 8
  %1547 = icmp eq ptr %desc.i398, null
  br i1 %1547, label %skip_dtor.i394, label %read_dtor.i399

read_dtor.i399:                                   ; preds = %lookup_desc.i395
  %dtorp.i400 = getelementptr inbounds nuw i8, ptr %desc.i398, i64 16
  %dtor.i401 = load ptr, ptr %dtorp.i400, align 8
  %1548 = icmp eq ptr %dtor.i401, null
  br i1 %1548, label %skip_dtor.i394, label %call_dtor.i402

call_dtor.i402:                                   ; preds = %read_dtor.i399
  tail call void %dtor.i401(ptr nonnull %1542)
  br label %skip_dtor.i394

skip_dtor.i394:                                   ; preds = %call_dtor.i402, %read_dtor.i399, %lookup_desc.i395, %do_free.i391
  tail call void @free(ptr %hdr.i388)
  br label %bucle_arc_release.exit403

bucle_arc_release.exit403:                        ; preds = %bucle_arc_release.exit386, %do_release.i387, %skip_dtor.i394
  %1549 = load ptr, ptr @__bucle.src.15.complex_product, align 8
  %1550 = icmp eq ptr %1549, null
  br i1 %1550, label %bucle_arc_release.exit420, label %do_release.i404

do_release.i404:                                  ; preds = %bucle_arc_release.exit403
  %hdr.i405 = getelementptr i8, ptr %1549, i64 -16
  %rc.i406 = load i64, ptr %hdr.i405, align 4
  %rc1.i407 = add i64 %rc.i406, -1
  store i64 %rc1.i407, ptr %hdr.i405, align 4
  %1551 = icmp eq i64 %rc1.i407, 0
  br i1 %1551, label %do_free.i408, label %bucle_arc_release.exit420

do_free.i408:                                     ; preds = %do_release.i404
  %tidp.i409 = getelementptr i8, ptr %1549, i64 -8
  %tid.i410 = load i32, ptr %tidp.i409, align 4
  %1552 = add i32 %tid.i410, -1
  %1553 = icmp ult i32 %1552, 63
  br i1 %1553, label %lookup_desc.i412, label %skip_dtor.i411

lookup_desc.i412:                                 ; preds = %do_free.i408
  %idx.i413 = zext nneg i32 %tid.i410 to i64
  %slot.i414 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i413
  %desc.i415 = load ptr, ptr %slot.i414, align 8
  %1554 = icmp eq ptr %desc.i415, null
  br i1 %1554, label %skip_dtor.i411, label %read_dtor.i416

read_dtor.i416:                                   ; preds = %lookup_desc.i412
  %dtorp.i417 = getelementptr inbounds nuw i8, ptr %desc.i415, i64 16
  %dtor.i418 = load ptr, ptr %dtorp.i417, align 8
  %1555 = icmp eq ptr %dtor.i418, null
  br i1 %1555, label %skip_dtor.i411, label %call_dtor.i419

call_dtor.i419:                                   ; preds = %read_dtor.i416
  tail call void %dtor.i418(ptr nonnull %1549)
  br label %skip_dtor.i411

skip_dtor.i411:                                   ; preds = %call_dtor.i419, %read_dtor.i416, %lookup_desc.i412, %do_free.i408
  tail call void @free(ptr %hdr.i405)
  br label %bucle_arc_release.exit420

bucle_arc_release.exit420:                        ; preds = %bucle_arc_release.exit403, %do_release.i404, %skip_dtor.i411
  %1556 = load ptr, ptr @__bucle.src.13.mixed_product, align 8
  %1557 = icmp eq ptr %1556, null
  br i1 %1557, label %bucle_arc_release.exit437, label %do_release.i421

do_release.i421:                                  ; preds = %bucle_arc_release.exit420
  %hdr.i422 = getelementptr i8, ptr %1556, i64 -16
  %rc.i423 = load i64, ptr %hdr.i422, align 4
  %rc1.i424 = add i64 %rc.i423, -1
  store i64 %rc1.i424, ptr %hdr.i422, align 4
  %1558 = icmp eq i64 %rc1.i424, 0
  br i1 %1558, label %do_free.i425, label %bucle_arc_release.exit437

do_free.i425:                                     ; preds = %do_release.i421
  %tidp.i426 = getelementptr i8, ptr %1556, i64 -8
  %tid.i427 = load i32, ptr %tidp.i426, align 4
  %1559 = add i32 %tid.i427, -1
  %1560 = icmp ult i32 %1559, 63
  br i1 %1560, label %lookup_desc.i429, label %skip_dtor.i428

lookup_desc.i429:                                 ; preds = %do_free.i425
  %idx.i430 = zext nneg i32 %tid.i427 to i64
  %slot.i431 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i430
  %desc.i432 = load ptr, ptr %slot.i431, align 8
  %1561 = icmp eq ptr %desc.i432, null
  br i1 %1561, label %skip_dtor.i428, label %read_dtor.i433

read_dtor.i433:                                   ; preds = %lookup_desc.i429
  %dtorp.i434 = getelementptr inbounds nuw i8, ptr %desc.i432, i64 16
  %dtor.i435 = load ptr, ptr %dtorp.i434, align 8
  %1562 = icmp eq ptr %dtor.i435, null
  br i1 %1562, label %skip_dtor.i428, label %call_dtor.i436

call_dtor.i436:                                   ; preds = %read_dtor.i433
  tail call void %dtor.i435(ptr nonnull %1556)
  br label %skip_dtor.i428

skip_dtor.i428:                                   ; preds = %call_dtor.i436, %read_dtor.i433, %lookup_desc.i429, %do_free.i425
  tail call void @free(ptr %hdr.i422)
  br label %bucle_arc_release.exit437

bucle_arc_release.exit437:                        ; preds = %bucle_arc_release.exit420, %do_release.i421, %skip_dtor.i428
  %1563 = load ptr, ptr @__bucle.src.5.added, align 8
  %1564 = icmp eq ptr %1563, null
  br i1 %1564, label %bucle_arc_release.exit454, label %do_release.i438

do_release.i438:                                  ; preds = %bucle_arc_release.exit437
  %hdr.i439 = getelementptr i8, ptr %1563, i64 -16
  %rc.i440 = load i64, ptr %hdr.i439, align 4
  %rc1.i441 = add i64 %rc.i440, -1
  store i64 %rc1.i441, ptr %hdr.i439, align 4
  %1565 = icmp eq i64 %rc1.i441, 0
  br i1 %1565, label %do_free.i442, label %bucle_arc_release.exit454

do_free.i442:                                     ; preds = %do_release.i438
  %tidp.i443 = getelementptr i8, ptr %1563, i64 -8
  %tid.i444 = load i32, ptr %tidp.i443, align 4
  %1566 = add i32 %tid.i444, -1
  %1567 = icmp ult i32 %1566, 63
  br i1 %1567, label %lookup_desc.i446, label %skip_dtor.i445

lookup_desc.i446:                                 ; preds = %do_free.i442
  %idx.i447 = zext nneg i32 %tid.i444 to i64
  %slot.i448 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i447
  %desc.i449 = load ptr, ptr %slot.i448, align 8
  %1568 = icmp eq ptr %desc.i449, null
  br i1 %1568, label %skip_dtor.i445, label %read_dtor.i450

read_dtor.i450:                                   ; preds = %lookup_desc.i446
  %dtorp.i451 = getelementptr inbounds nuw i8, ptr %desc.i449, i64 16
  %dtor.i452 = load ptr, ptr %dtorp.i451, align 8
  %1569 = icmp eq ptr %dtor.i452, null
  br i1 %1569, label %skip_dtor.i445, label %call_dtor.i453

call_dtor.i453:                                   ; preds = %read_dtor.i450
  tail call void %dtor.i452(ptr nonnull %1563)
  br label %skip_dtor.i445

skip_dtor.i445:                                   ; preds = %call_dtor.i453, %read_dtor.i450, %lookup_desc.i446, %do_free.i442
  tail call void @free(ptr %hdr.i439)
  br label %bucle_arc_release.exit454

bucle_arc_release.exit454:                        ; preds = %bucle_arc_release.exit437, %do_release.i438, %skip_dtor.i445
  %1570 = load ptr, ptr @__bucle.src.10.subtracted, align 8
  %1571 = icmp eq ptr %1570, null
  br i1 %1571, label %bucle_arc_release.exit471, label %do_release.i455

do_release.i455:                                  ; preds = %bucle_arc_release.exit454
  %hdr.i456 = getelementptr i8, ptr %1570, i64 -16
  %rc.i457 = load i64, ptr %hdr.i456, align 4
  %rc1.i458 = add i64 %rc.i457, -1
  store i64 %rc1.i458, ptr %hdr.i456, align 4
  %1572 = icmp eq i64 %rc1.i458, 0
  br i1 %1572, label %do_free.i459, label %bucle_arc_release.exit471

do_free.i459:                                     ; preds = %do_release.i455
  %tidp.i460 = getelementptr i8, ptr %1570, i64 -8
  %tid.i461 = load i32, ptr %tidp.i460, align 4
  %1573 = add i32 %tid.i461, -1
  %1574 = icmp ult i32 %1573, 63
  br i1 %1574, label %lookup_desc.i463, label %skip_dtor.i462

lookup_desc.i463:                                 ; preds = %do_free.i459
  %idx.i464 = zext nneg i32 %tid.i461 to i64
  %slot.i465 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i464
  %desc.i466 = load ptr, ptr %slot.i465, align 8
  %1575 = icmp eq ptr %desc.i466, null
  br i1 %1575, label %skip_dtor.i462, label %read_dtor.i467

read_dtor.i467:                                   ; preds = %lookup_desc.i463
  %dtorp.i468 = getelementptr inbounds nuw i8, ptr %desc.i466, i64 16
  %dtor.i469 = load ptr, ptr %dtorp.i468, align 8
  %1576 = icmp eq ptr %dtor.i469, null
  br i1 %1576, label %skip_dtor.i462, label %call_dtor.i470

call_dtor.i470:                                   ; preds = %read_dtor.i467
  tail call void %dtor.i469(ptr nonnull %1570)
  br label %skip_dtor.i462

skip_dtor.i462:                                   ; preds = %call_dtor.i470, %read_dtor.i467, %lookup_desc.i463, %do_free.i459
  tail call void @free(ptr %hdr.i456)
  br label %bucle_arc_release.exit471

bucle_arc_release.exit471:                        ; preds = %bucle_arc_release.exit454, %do_release.i455, %skip_dtor.i462
  %1577 = load ptr, ptr @__bucle.src.10.multiplied, align 8
  %1578 = icmp eq ptr %1577, null
  br i1 %1578, label %bucle_arc_release.exit488, label %do_release.i472

do_release.i472:                                  ; preds = %bucle_arc_release.exit471
  %hdr.i473 = getelementptr i8, ptr %1577, i64 -16
  %rc.i474 = load i64, ptr %hdr.i473, align 4
  %rc1.i475 = add i64 %rc.i474, -1
  store i64 %rc1.i475, ptr %hdr.i473, align 4
  %1579 = icmp eq i64 %rc1.i475, 0
  br i1 %1579, label %do_free.i476, label %bucle_arc_release.exit488

do_free.i476:                                     ; preds = %do_release.i472
  %tidp.i477 = getelementptr i8, ptr %1577, i64 -8
  %tid.i478 = load i32, ptr %tidp.i477, align 4
  %1580 = add i32 %tid.i478, -1
  %1581 = icmp ult i32 %1580, 63
  br i1 %1581, label %lookup_desc.i480, label %skip_dtor.i479

lookup_desc.i480:                                 ; preds = %do_free.i476
  %idx.i481 = zext nneg i32 %tid.i478 to i64
  %slot.i482 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i481
  %desc.i483 = load ptr, ptr %slot.i482, align 8
  %1582 = icmp eq ptr %desc.i483, null
  br i1 %1582, label %skip_dtor.i479, label %read_dtor.i484

read_dtor.i484:                                   ; preds = %lookup_desc.i480
  %dtorp.i485 = getelementptr inbounds nuw i8, ptr %desc.i483, i64 16
  %dtor.i486 = load ptr, ptr %dtorp.i485, align 8
  %1583 = icmp eq ptr %dtor.i486, null
  br i1 %1583, label %skip_dtor.i479, label %call_dtor.i487

call_dtor.i487:                                   ; preds = %read_dtor.i484
  tail call void %dtor.i486(ptr nonnull %1577)
  br label %skip_dtor.i479

skip_dtor.i479:                                   ; preds = %call_dtor.i487, %read_dtor.i484, %lookup_desc.i480, %do_free.i476
  tail call void @free(ptr %hdr.i473)
  br label %bucle_arc_release.exit488

bucle_arc_release.exit488:                        ; preds = %bucle_arc_release.exit471, %do_release.i472, %skip_dtor.i479
  %1584 = load ptr, ptr @__bucle.src.6.scaled, align 8
  %1585 = icmp eq ptr %1584, null
  br i1 %1585, label %bucle_arc_release.exit505, label %do_release.i489

do_release.i489:                                  ; preds = %bucle_arc_release.exit488
  %hdr.i490 = getelementptr i8, ptr %1584, i64 -16
  %rc.i491 = load i64, ptr %hdr.i490, align 4
  %rc1.i492 = add i64 %rc.i491, -1
  store i64 %rc1.i492, ptr %hdr.i490, align 4
  %1586 = icmp eq i64 %rc1.i492, 0
  br i1 %1586, label %do_free.i493, label %bucle_arc_release.exit505

do_free.i493:                                     ; preds = %do_release.i489
  %tidp.i494 = getelementptr i8, ptr %1584, i64 -8
  %tid.i495 = load i32, ptr %tidp.i494, align 4
  %1587 = add i32 %tid.i495, -1
  %1588 = icmp ult i32 %1587, 63
  br i1 %1588, label %lookup_desc.i497, label %skip_dtor.i496

lookup_desc.i497:                                 ; preds = %do_free.i493
  %idx.i498 = zext nneg i32 %tid.i495 to i64
  %slot.i499 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i498
  %desc.i500 = load ptr, ptr %slot.i499, align 8
  %1589 = icmp eq ptr %desc.i500, null
  br i1 %1589, label %skip_dtor.i496, label %read_dtor.i501

read_dtor.i501:                                   ; preds = %lookup_desc.i497
  %dtorp.i502 = getelementptr inbounds nuw i8, ptr %desc.i500, i64 16
  %dtor.i503 = load ptr, ptr %dtorp.i502, align 8
  %1590 = icmp eq ptr %dtor.i503, null
  br i1 %1590, label %skip_dtor.i496, label %call_dtor.i504

call_dtor.i504:                                   ; preds = %read_dtor.i501
  tail call void %dtor.i503(ptr nonnull %1584)
  br label %skip_dtor.i496

skip_dtor.i496:                                   ; preds = %call_dtor.i504, %read_dtor.i501, %lookup_desc.i497, %do_free.i493
  tail call void @free(ptr %hdr.i490)
  br label %bucle_arc_release.exit505

bucle_arc_release.exit505:                        ; preds = %bucle_arc_release.exit488, %do_release.i489, %skip_dtor.i496
  %1591 = load ptr, ptr @__bucle.src.7.divided, align 8
  %1592 = icmp eq ptr %1591, null
  br i1 %1592, label %bucle_arc_release.exit522, label %do_release.i506

do_release.i506:                                  ; preds = %bucle_arc_release.exit505
  %hdr.i507 = getelementptr i8, ptr %1591, i64 -16
  %rc.i508 = load i64, ptr %hdr.i507, align 4
  %rc1.i509 = add i64 %rc.i508, -1
  store i64 %rc1.i509, ptr %hdr.i507, align 4
  %1593 = icmp eq i64 %rc1.i509, 0
  br i1 %1593, label %do_free.i510, label %bucle_arc_release.exit522

do_free.i510:                                     ; preds = %do_release.i506
  %tidp.i511 = getelementptr i8, ptr %1591, i64 -8
  %tid.i512 = load i32, ptr %tidp.i511, align 4
  %1594 = add i32 %tid.i512, -1
  %1595 = icmp ult i32 %1594, 63
  br i1 %1595, label %lookup_desc.i514, label %skip_dtor.i513

lookup_desc.i514:                                 ; preds = %do_free.i510
  %idx.i515 = zext nneg i32 %tid.i512 to i64
  %slot.i516 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i515
  %desc.i517 = load ptr, ptr %slot.i516, align 8
  %1596 = icmp eq ptr %desc.i517, null
  br i1 %1596, label %skip_dtor.i513, label %read_dtor.i518

read_dtor.i518:                                   ; preds = %lookup_desc.i514
  %dtorp.i519 = getelementptr inbounds nuw i8, ptr %desc.i517, i64 16
  %dtor.i520 = load ptr, ptr %dtorp.i519, align 8
  %1597 = icmp eq ptr %dtor.i520, null
  br i1 %1597, label %skip_dtor.i513, label %call_dtor.i521

call_dtor.i521:                                   ; preds = %read_dtor.i518
  tail call void %dtor.i520(ptr nonnull %1591)
  br label %skip_dtor.i513

skip_dtor.i513:                                   ; preds = %call_dtor.i521, %read_dtor.i518, %lookup_desc.i514, %do_free.i510
  tail call void @free(ptr %hdr.i507)
  br label %bucle_arc_release.exit522

bucle_arc_release.exit522:                        ; preds = %bucle_arc_release.exit505, %do_release.i506, %skip_dtor.i513
  %1598 = load ptr, ptr @__bucle.src.10.transposed, align 8
  %1599 = icmp eq ptr %1598, null
  br i1 %1599, label %bucle_arc_release.exit539, label %do_release.i523

do_release.i523:                                  ; preds = %bucle_arc_release.exit522
  %hdr.i524 = getelementptr i8, ptr %1598, i64 -16
  %rc.i525 = load i64, ptr %hdr.i524, align 4
  %rc1.i526 = add i64 %rc.i525, -1
  store i64 %rc1.i526, ptr %hdr.i524, align 4
  %1600 = icmp eq i64 %rc1.i526, 0
  br i1 %1600, label %do_free.i527, label %bucle_arc_release.exit539

do_free.i527:                                     ; preds = %do_release.i523
  %tidp.i528 = getelementptr i8, ptr %1598, i64 -8
  %tid.i529 = load i32, ptr %tidp.i528, align 4
  %1601 = add i32 %tid.i529, -1
  %1602 = icmp ult i32 %1601, 63
  br i1 %1602, label %lookup_desc.i531, label %skip_dtor.i530

lookup_desc.i531:                                 ; preds = %do_free.i527
  %idx.i532 = zext nneg i32 %tid.i529 to i64
  %slot.i533 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i532
  %desc.i534 = load ptr, ptr %slot.i533, align 8
  %1603 = icmp eq ptr %desc.i534, null
  br i1 %1603, label %skip_dtor.i530, label %read_dtor.i535

read_dtor.i535:                                   ; preds = %lookup_desc.i531
  %dtorp.i536 = getelementptr inbounds nuw i8, ptr %desc.i534, i64 16
  %dtor.i537 = load ptr, ptr %dtorp.i536, align 8
  %1604 = icmp eq ptr %dtor.i537, null
  br i1 %1604, label %skip_dtor.i530, label %call_dtor.i538

call_dtor.i538:                                   ; preds = %read_dtor.i535
  tail call void %dtor.i537(ptr nonnull %1598)
  br label %skip_dtor.i530

skip_dtor.i530:                                   ; preds = %call_dtor.i538, %read_dtor.i535, %lookup_desc.i531, %do_free.i527
  tail call void @free(ptr %hdr.i524)
  br label %bucle_arc_release.exit539

bucle_arc_release.exit539:                        ; preds = %bucle_arc_release.exit522, %do_release.i523, %skip_dtor.i530
  %1605 = load ptr, ptr @__bucle.src.9.adjointed, align 8
  %1606 = icmp eq ptr %1605, null
  br i1 %1606, label %bucle_arc_release.exit556, label %do_release.i540

do_release.i540:                                  ; preds = %bucle_arc_release.exit539
  %hdr.i541 = getelementptr i8, ptr %1605, i64 -16
  %rc.i542 = load i64, ptr %hdr.i541, align 4
  %rc1.i543 = add i64 %rc.i542, -1
  store i64 %rc1.i543, ptr %hdr.i541, align 4
  %1607 = icmp eq i64 %rc1.i543, 0
  br i1 %1607, label %do_free.i544, label %bucle_arc_release.exit556

do_free.i544:                                     ; preds = %do_release.i540
  %tidp.i545 = getelementptr i8, ptr %1605, i64 -8
  %tid.i546 = load i32, ptr %tidp.i545, align 4
  %1608 = add i32 %tid.i546, -1
  %1609 = icmp ult i32 %1608, 63
  br i1 %1609, label %lookup_desc.i548, label %skip_dtor.i547

lookup_desc.i548:                                 ; preds = %do_free.i544
  %idx.i549 = zext nneg i32 %tid.i546 to i64
  %slot.i550 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i549
  %desc.i551 = load ptr, ptr %slot.i550, align 8
  %1610 = icmp eq ptr %desc.i551, null
  br i1 %1610, label %skip_dtor.i547, label %read_dtor.i552

read_dtor.i552:                                   ; preds = %lookup_desc.i548
  %dtorp.i553 = getelementptr inbounds nuw i8, ptr %desc.i551, i64 16
  %dtor.i554 = load ptr, ptr %dtorp.i553, align 8
  %1611 = icmp eq ptr %dtor.i554, null
  br i1 %1611, label %skip_dtor.i547, label %call_dtor.i555

call_dtor.i555:                                   ; preds = %read_dtor.i552
  tail call void %dtor.i554(ptr nonnull %1605)
  br label %skip_dtor.i547

skip_dtor.i547:                                   ; preds = %call_dtor.i555, %read_dtor.i552, %lookup_desc.i548, %do_free.i544
  tail call void @free(ptr %hdr.i541)
  br label %bucle_arc_release.exit556

bucle_arc_release.exit556:                        ; preds = %bucle_arc_release.exit539, %do_release.i540, %skip_dtor.i547
  %1612 = load ptr, ptr @__bucle.src.12.product_into, align 8
  %1613 = icmp eq ptr %1612, null
  br i1 %1613, label %bucle_arc_release.exit573, label %do_release.i557

do_release.i557:                                  ; preds = %bucle_arc_release.exit556
  %hdr.i558 = getelementptr i8, ptr %1612, i64 -16
  %rc.i559 = load i64, ptr %hdr.i558, align 4
  %rc1.i560 = add i64 %rc.i559, -1
  store i64 %rc1.i560, ptr %hdr.i558, align 4
  %1614 = icmp eq i64 %rc1.i560, 0
  br i1 %1614, label %do_free.i561, label %bucle_arc_release.exit573

do_free.i561:                                     ; preds = %do_release.i557
  %tidp.i562 = getelementptr i8, ptr %1612, i64 -8
  %tid.i563 = load i32, ptr %tidp.i562, align 4
  %1615 = add i32 %tid.i563, -1
  %1616 = icmp ult i32 %1615, 63
  br i1 %1616, label %lookup_desc.i565, label %skip_dtor.i564

lookup_desc.i565:                                 ; preds = %do_free.i561
  %idx.i566 = zext nneg i32 %tid.i563 to i64
  %slot.i567 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i566
  %desc.i568 = load ptr, ptr %slot.i567, align 8
  %1617 = icmp eq ptr %desc.i568, null
  br i1 %1617, label %skip_dtor.i564, label %read_dtor.i569

read_dtor.i569:                                   ; preds = %lookup_desc.i565
  %dtorp.i570 = getelementptr inbounds nuw i8, ptr %desc.i568, i64 16
  %dtor.i571 = load ptr, ptr %dtorp.i570, align 8
  %1618 = icmp eq ptr %dtor.i571, null
  br i1 %1618, label %skip_dtor.i564, label %call_dtor.i572

call_dtor.i572:                                   ; preds = %read_dtor.i569
  tail call void %dtor.i571(ptr nonnull %1612)
  br label %skip_dtor.i564

skip_dtor.i564:                                   ; preds = %call_dtor.i572, %read_dtor.i569, %lookup_desc.i565, %do_free.i561
  tail call void @free(ptr %hdr.i558)
  br label %bucle_arc_release.exit573

bucle_arc_release.exit573:                        ; preds = %bucle_arc_release.exit556, %do_release.i557, %skip_dtor.i564
  %1619 = load ptr, ptr @__bucle.src.14.transpose_into, align 8
  %1620 = icmp eq ptr %1619, null
  br i1 %1620, label %bucle_arc_release.exit590, label %do_release.i574

do_release.i574:                                  ; preds = %bucle_arc_release.exit573
  %hdr.i575 = getelementptr i8, ptr %1619, i64 -16
  %rc.i576 = load i64, ptr %hdr.i575, align 4
  %rc1.i577 = add i64 %rc.i576, -1
  store i64 %rc1.i577, ptr %hdr.i575, align 4
  %1621 = icmp eq i64 %rc1.i577, 0
  br i1 %1621, label %do_free.i578, label %bucle_arc_release.exit590

do_free.i578:                                     ; preds = %do_release.i574
  %tidp.i579 = getelementptr i8, ptr %1619, i64 -8
  %tid.i580 = load i32, ptr %tidp.i579, align 4
  %1622 = add i32 %tid.i580, -1
  %1623 = icmp ult i32 %1622, 63
  br i1 %1623, label %lookup_desc.i582, label %skip_dtor.i581

lookup_desc.i582:                                 ; preds = %do_free.i578
  %idx.i583 = zext nneg i32 %tid.i580 to i64
  %slot.i584 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i583
  %desc.i585 = load ptr, ptr %slot.i584, align 8
  %1624 = icmp eq ptr %desc.i585, null
  br i1 %1624, label %skip_dtor.i581, label %read_dtor.i586

read_dtor.i586:                                   ; preds = %lookup_desc.i582
  %dtorp.i587 = getelementptr inbounds nuw i8, ptr %desc.i585, i64 16
  %dtor.i588 = load ptr, ptr %dtorp.i587, align 8
  %1625 = icmp eq ptr %dtor.i588, null
  br i1 %1625, label %skip_dtor.i581, label %call_dtor.i589

call_dtor.i589:                                   ; preds = %read_dtor.i586
  tail call void %dtor.i588(ptr nonnull %1619)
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
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.124, i64 noundef %0) #31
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
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.142, ptr noundef nonnull @.str.2.120) #31
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.142, ptr noundef %0) #31
  %7 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.142, ptr noundef nonnull @.str.17) #31
  %8 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.142, ptr noundef %1) #31
  %9 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.142, ptr noundef nonnull @.str.18) #31
  %10 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.124, i64 noundef %3) #31
  %11 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.142, ptr noundef nonnull @.str.19) #31
  %12 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.124, i64 noundef %2) #31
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
  %32 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.142, ptr noundef nonnull @.str.2.120) #31
  %33 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.142, ptr noundef %0) #31
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #33
  unreachable

34:                                               ; preds = %22, %24
  %35 = add nuw nsw i64 %19, 1
  %36 = icmp eq i64 %35, %3
  br i1 %36, label %.loopexit, label %18, !llvm.loop !147

.loopexit:                                        ; preds = %34, %8
  ret void
}

; Function Attrs: nofree noreturn nounwind uwtable
define dso_local void @buchar_linalg_status_error(ptr noundef %0, i32 noundef %1, i64 noundef %2) local_unnamed_addr #7 {
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.142, ptr noundef nonnull @.str.2.120) #31
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.142, ptr noundef %0) #31
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.142, ptr noundef nonnull @.str.17) #31
  switch i32 %1, label %19 [
    i32 1, label %7
    i32 2, label %9
    i32 3, label %11
    i32 4, label %13
    i32 5, label %15
    i32 6, label %17
  ]

7:                                                ; preds = %3
  %8 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.142, ptr noundef nonnull @.str.22) #31
  br label %23

9:                                                ; preds = %3
  %10 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.142, ptr noundef nonnull @.str.23) #31
  br label %23

11:                                               ; preds = %3
  %12 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.142, ptr noundef nonnull @.str.24) #31
  br label %23

13:                                               ; preds = %3
  %14 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.142, ptr noundef nonnull @.str.25) #31
  br label %23

15:                                               ; preds = %3
  %16 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.142, ptr noundef nonnull @.str.26) #31
  br label %23

17:                                               ; preds = %3
  %18 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.142, ptr noundef nonnull @.str.27) #31
  br label %23

19:                                               ; preds = %3
  %20 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.142, ptr noundef nonnull @.str.28) #31
  %21 = sext i32 %1 to i64
  %22 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.124, i64 noundef %21) #31
  br label %23

23:                                               ; preds = %19, %17, %15, %13, %11, %9, %7
  %24 = icmp sgt i64 %2, -1
  br i1 %24, label %25, label %28

25:                                               ; preds = %23
  %26 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.142, ptr noundef nonnull @.str.29) #31
  %27 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.124, i64 noundef %2) #31
  br label %28

28:                                               ; preds = %25, %23
  %putchar = tail call i32 @putchar(i32 10)
  tail call void @exit(i32 noundef 1) #33
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @buchar_sparse_index_error(i64 noundef %0, i64 noundef %1) local_unnamed_addr #6 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.142, ptr noundef nonnull @.str.30) #31
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.124, i64 noundef %0) #31
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.142, ptr noundef nonnull @.str.31) #31
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.124, i64 noundef %1) #31
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.162)
  tail call void @exit(i32 noundef 1) #33
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @buchar_sparse_absent_error(i64 noundef %0, i64 noundef %1) local_unnamed_addr #6 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.142, ptr noundef nonnull @.str.33) #31
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.124, i64 noundef %0) #31
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.142, ptr noundef nonnull @.str.31) #31
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.124, i64 noundef %1) #31
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.163)
  tail call void @exit(i32 noundef 1) #33
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @buchar_sparse_coord_error() local_unnamed_addr #6 {
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.164)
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
define internal void @buchar_dynarray_arc_destructor(ptr noundef readonly captures(none) %0) #8 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %3 = load ptr, ptr %2, align 8, !tbaa !148
  %4 = load ptr, ptr %0, align 8, !tbaa !94
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %6 = load i64, ptr %5, align 8, !tbaa !149
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %8 = load i64, ptr %7, align 8, !tbaa !95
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
  %.pre = load ptr, ptr %0, align 8, !tbaa !94
  br label %buchar_arc_elems_release_n.exit

buchar_arc_elems_release_n.exit:                  ; preds = %buchar_arc_elems_release_n.exit.loopexit, %1
  %12 = phi ptr [ %.pre, %buchar_arc_elems_release_n.exit.loopexit ], [ %4, %1 ]
  tail call void @free(ptr noundef %12)
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %14 = load ptr, ptr %13, align 8, !tbaa !92
  tail call void @free(ptr noundef %14)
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

; Function Attrs: nofree nounwind uwtable
define dso_local nonnull ptr @buchar_dynarray_new(i64 noundef %0, i64 noundef %1) local_unnamed_addr #10 {
  %3 = load i32, ptr @kBucharDynArrayTypeId, align 4, !tbaa !17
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
  store i32 %count.i4.pre, ptr @kBucharDynArrayTypeId, align 4, !tbaa !17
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.46) #31
  unreachable

19:                                               ; preds = %bucle_arc_alloc.exit
  store ptr null, ptr %payload.i, align 8, !tbaa !94
  %20 = icmp slt i64 %0, 0
  br i1 %20, label %21, label %22

21:                                               ; preds = %19
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.46, i64 noundef %0) #31
  unreachable

22:                                               ; preds = %19
  %23 = icmp samesign ugt i64 %0, 2305843009213693951
  br i1 %23, label %24, label %25

24:                                               ; preds = %22
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.46, i64 noundef %0) #31
  unreachable

25:                                               ; preds = %22
  %26 = tail call i64 @llvm.umax.i64(i64 %0, i64 1)
  %27 = tail call ptr @calloc(i64 noundef %26, i64 noundef 8) #32
  %28 = icmp eq ptr %27, null
  br i1 %28, label %29, label %30

29:                                               ; preds = %25
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.46) #31
  unreachable

30:                                               ; preds = %25
  %31 = getelementptr i8, ptr %hdr.i, i64 24
  store ptr %27, ptr %31, align 8, !tbaa !92
  %32 = getelementptr i8, ptr %hdr.i, i64 32
  store i64 %0, ptr %32, align 8, !tbaa !150
  %33 = getelementptr i8, ptr %hdr.i, i64 40
  store i64 0, ptr %33, align 8, !tbaa !149
  %34 = getelementptr i8, ptr %hdr.i, i64 48
  store i64 %1, ptr %34, align 8, !tbaa !95
  %35 = getelementptr i8, ptr %hdr.i, i64 56
  store ptr null, ptr %35, align 8, !tbaa !148
  ret ptr %payload.i
}

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias noundef ptr @bucle_arc_alloc(i32 noundef %0) local_unnamed_addr #11 {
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
declare i64 @llvm.umax.i64(i64, i64) #4

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @calloc(i64 noundef, i64 noundef) local_unnamed_addr #12

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(write, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @buchar_dynarray_set_extent(ptr noundef readonly captures(none) %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #13 {
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %5 = load ptr, ptr %4, align 8, !tbaa !92
  %6 = getelementptr inbounds i64, ptr %5, i64 %1
  store i64 %2, ptr %6, align 8, !tbaa !31
  ret void
}

; Function Attrs: nounwind uwtable
define dso_local void @buchar_dynarray_commit(ptr noundef captures(none) %0) local_unnamed_addr #14 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load i64, ptr %2, align 8, !tbaa !150
  %4 = icmp sgt i64 %3, 0
  br i1 %4, label %5, label %.loopexit

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %7 = load ptr, ptr %6, align 8, !tbaa !92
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
  %16 = load i64, ptr %15, align 8, !tbaa !31
  %17 = mul i64 %16, %14
  %18 = getelementptr inbounds nuw i8, ptr %15, i64 8
  %19 = load i64, ptr %18, align 8, !tbaa !31
  %20 = mul i64 %17, %19
  %21 = getelementptr inbounds nuw i8, ptr %15, i64 16
  %22 = load i64, ptr %21, align 8, !tbaa !31
  %23 = mul i64 %20, %22
  %24 = getelementptr inbounds nuw i8, ptr %15, i64 24
  %25 = load i64, ptr %24, align 8, !tbaa !31
  %26 = mul i64 %23, %25
  %27 = getelementptr inbounds nuw i8, ptr %15, i64 32
  %28 = load i64, ptr %27, align 8, !tbaa !31
  %29 = mul i64 %26, %28
  %30 = getelementptr inbounds nuw i8, ptr %15, i64 40
  %31 = load i64, ptr %30, align 8, !tbaa !31
  %32 = mul i64 %29, %31
  %33 = getelementptr inbounds nuw i8, ptr %15, i64 48
  %34 = load i64, ptr %33, align 8, !tbaa !31
  %35 = mul i64 %32, %34
  %36 = getelementptr inbounds nuw i8, ptr %15, i64 56
  %37 = load i64, ptr %36, align 8, !tbaa !31
  %38 = mul i64 %35, %37
  %39 = add nuw nsw i64 %13, 8
  %40 = icmp eq i64 %39, %11
  br i1 %40, label %41, label %12, !llvm.loop !151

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
  %52 = load i64, ptr %51, align 8, !tbaa !31
  %53 = mul i64 %52, %49
  %54 = add nuw nsw i64 %48, 1
  %55 = add nuw nsw i64 %50, 1
  %56 = icmp eq i64 %55, %8
  br i1 %56, label %.loopexit, label %47, !llvm.loop !152

.loopexit:                                        ; preds = %47, %41, %1
  %57 = phi i64 [ 1, %1 ], [ %38, %41 ], [ %53, %47 ]
  %58 = load ptr, ptr %0, align 8, !tbaa !94
  tail call void @free(ptr noundef %58)
  %59 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %60 = load i64, ptr %59, align 8, !tbaa !95
  %61 = icmp slt i64 %57, 0
  br i1 %61, label %62, label %63

62:                                               ; preds = %.loopexit
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.46, i64 noundef %57) #31
  unreachable

63:                                               ; preds = %.loopexit
  %64 = icmp eq i64 %60, 0
  br i1 %64, label %69, label %65

65:                                               ; preds = %63
  %66 = tail call { i64, i1 } @llvm.umul.with.overflow.i64(i64 %60, i64 %57)
  %67 = extractvalue { i64, i1 } %66, 1
  br i1 %67, label %68, label %69

68:                                               ; preds = %65
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.46, i64 noundef %57) #31
  unreachable

69:                                               ; preds = %65, %63
  %70 = tail call i64 @llvm.umax.i64(i64 %57, i64 1)
  %71 = tail call i64 @llvm.umax.i64(i64 %60, i64 1)
  %72 = tail call ptr @calloc(i64 noundef %70, i64 noundef %71) #32
  %73 = icmp eq ptr %72, null
  br i1 %73, label %74, label %75

74:                                               ; preds = %69
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.46) #31
  unreachable

75:                                               ; preds = %69
  store ptr %72, ptr %0, align 8, !tbaa !94
  %76 = getelementptr inbounds nuw i8, ptr %0, i64 24
  store i64 %57, ptr %76, align 8, !tbaa !149
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write)
declare void @llvm.assume(i1 noundef) #15

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare { i64, i1 } @llvm.umul.with.overflow.i64(i64, i64) #4

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i64 @buchar_dynarray_dimension(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #16 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load ptr, ptr %3, align 8, !tbaa !92
  %5 = getelementptr inbounds i64, ptr %4, i64 %1
  %6 = load i64, ptr %5, align 8, !tbaa !31
  ret i64 %6
}

; Function Attrs: mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @realloc(ptr allocptr noundef captures(none), i64 noundef) local_unnamed_addr #17

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #18

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #19

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #20

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #20

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #21

; Function Attrs: cold nofree noreturn nounwind uwtable
define internal fastcc void @buchar_dynarray_oob(i64 noundef %0, i64 noundef %1) unnamed_addr #6 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.142, ptr noundef nonnull @.str.2.48) #31
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.124, i64 noundef %0) #31
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.142, ptr noundef nonnull @.str.3.49) #31
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.124, i64 noundef %1) #31
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.165)
  tail call void @exit(i32 noundef 1) #33
  unreachable
}

; Function Attrs: nofree nounwind uwtable
define dso_local ptr @buchar_dynarray_addr1(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #3 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load ptr, ptr %3, align 8, !tbaa !92
  %5 = icmp sgt i64 %1, -1
  %6 = load i64, ptr %4, align 8, !tbaa !31
  %7 = icmp slt i64 %1, %6
  %8 = select i1 %5, i1 %7, i1 false
  br i1 %8, label %10, label %9

9:                                                ; preds = %2
  tail call fastcc void @buchar_dynarray_oob(i64 noundef %1, i64 noundef %6)
  unreachable

10:                                               ; preds = %2
  %11 = load ptr, ptr %0, align 8, !tbaa !94
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %13 = load i64, ptr %12, align 8, !tbaa !95
  %14 = mul i64 %13, %1
  %15 = getelementptr inbounds i8, ptr %11, i64 %14
  ret ptr %15
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local ptr @buchar_dynarray_flat_addr(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #22 {
  %3 = load ptr, ptr %0, align 8, !tbaa !94
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %5 = load i64, ptr %4, align 8, !tbaa !95
  %6 = mul i64 %5, %1
  %7 = getelementptr inbounds i8, ptr %3, i64 %6
  ret ptr %7
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare dso_local i32 @memcmp(ptr noundef captures(none), ptr noundef captures(none), i64 noundef) local_unnamed_addr #23

; Function Attrs: mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define internal void @buchar_sparsearray_arc_destructor(ptr noundef readonly captures(none) %0) #24 {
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
define internal void @buchar_sparsematrix_arc_destructor(ptr noundef readonly captures(none) %0) #24 {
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.84) #31
  unreachable

19:                                               ; preds = %bucle_arc_alloc.exit
  %20 = icmp slt i64 %0, 0
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %payload.i, i8 0, i64 16, i1 false)
  br i1 %20, label %21, label %22

21:                                               ; preds = %19
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.84, i64 noundef %0) #31
  unreachable

22:                                               ; preds = %19
  %23 = icmp samesign ugt i64 %0, 2305843009213693951
  br i1 %23, label %24, label %25

24:                                               ; preds = %22
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.84, i64 noundef %0) #31
  unreachable

25:                                               ; preds = %22
  %26 = tail call i64 @llvm.umax.i64(i64 %0, i64 1)
  %27 = tail call ptr @calloc(i64 noundef %26, i64 noundef 8) #32
  %28 = icmp eq ptr %27, null
  br i1 %28, label %29, label %30

29:                                               ; preds = %25
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.84) #31
  unreachable

30:                                               ; preds = %25
  %31 = getelementptr i8, ptr %hdr.i, i64 32
  store ptr %27, ptr %31, align 8, !tbaa !26
  %32 = getelementptr i8, ptr %hdr.i, i64 40
  store i64 %0, ptr %32, align 8, !tbaa !153
  %33 = getelementptr i8, ptr %hdr.i, i64 48
  %34 = getelementptr i8, ptr %hdr.i, i64 64
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %33, i8 0, i64 16, i1 false)
  store i64 %1, ptr %34, align 8, !tbaa !154
  ret ptr %payload.i
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(write, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @buchar_sparsearray_set_extent(ptr noundef readonly captures(none) %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #13 {
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %5 = load ptr, ptr %4, align 8, !tbaa !26
  %6 = getelementptr inbounds i64, ptr %5, i64 %1
  store i64 %2, ptr %6, align 8, !tbaa !31
  ret void
}

; Function Attrs: nounwind uwtable
define dso_local void @buchar_sparsearray_add(ptr noundef captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #14 {
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %5 = load i64, ptr %4, align 8, !tbaa !153
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %7 = load i64, ptr %6, align 8, !tbaa !32
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %9 = load i64, ptr %8, align 8, !tbaa !154
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %11 = load i64, ptr %10, align 8, !tbaa !155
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
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.1.85, i64 noundef %18) #31
  unreachable

21:                                               ; preds = %13
  %22 = icmp samesign ugt i64 %18, 2305843009213693951
  br i1 %22, label %23, label %24

23:                                               ; preds = %21
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.1.85, i64 noundef %18) #31
  unreachable

24:                                               ; preds = %21
  %25 = shl nuw i64 %18, 3
  %26 = tail call i64 @llvm.umax.i64(i64 %25, i64 1)
  %27 = tail call ptr @realloc(ptr noundef %17, i64 noundef %26) #34
  %28 = icmp eq ptr %27, null
  br i1 %28, label %29, label %30

29:                                               ; preds = %24
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.1.85) #31
  unreachable

30:                                               ; preds = %24
  store ptr %27, ptr %0, align 8, !tbaa !33
  %31 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %32 = load ptr, ptr %31, align 8, !tbaa !40
  %33 = icmp slt i64 %16, 0
  br i1 %33, label %34, label %35

34:                                               ; preds = %30
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.1.85, i64 noundef %16) #31
  unreachable

35:                                               ; preds = %30
  %36 = icmp eq i64 %9, 0
  br i1 %36, label %41, label %37

37:                                               ; preds = %35
  %38 = tail call { i64, i1 } @llvm.umul.with.overflow.i64(i64 %9, i64 %16)
  %39 = extractvalue { i64, i1 } %38, 1
  br i1 %39, label %40, label %41

40:                                               ; preds = %37
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.1.85, i64 noundef %16) #31
  unreachable

41:                                               ; preds = %35, %37
  %42 = mul i64 %16, %9
  %43 = tail call i64 @llvm.umax.i64(i64 %42, i64 1)
  %44 = tail call ptr @realloc(ptr noundef %32, i64 noundef %43) #34
  %45 = icmp eq ptr %44, null
  br i1 %45, label %46, label %47

46:                                               ; preds = %41
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.1.85) #31
  unreachable

47:                                               ; preds = %41
  store ptr %44, ptr %31, align 8, !tbaa !40
  store i64 %16, ptr %10, align 8, !tbaa !155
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.86) #31
  unreachable

20:                                               ; preds = %bucle_arc_alloc.exit
  %21 = add i64 %0, 1
  %22 = icmp slt i64 %21, 0
  br i1 %22, label %23, label %24

23:                                               ; preds = %20
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.86, i64 noundef %21) #31
  unreachable

24:                                               ; preds = %20
  %25 = icmp samesign ugt i64 %21, 2305843009213693951
  br i1 %25, label %26, label %27

26:                                               ; preds = %24
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.86, i64 noundef %21) #31
  unreachable

27:                                               ; preds = %24
  %28 = tail call i64 @llvm.umax.i64(i64 %21, i64 1)
  %29 = tail call ptr @calloc(i64 noundef %28, i64 noundef 8) #32
  %30 = icmp eq ptr %29, null
  br i1 %30, label %31, label %32

31:                                               ; preds = %27
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.86) #31
  unreachable

32:                                               ; preds = %27
  store ptr %29, ptr %payload.i, align 8, !tbaa !34
  %33 = getelementptr i8, ptr %hdr.i, i64 24
  %34 = getelementptr i8, ptr %hdr.i, i64 40
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %33, i8 0, i64 16, i1 false)
  store i64 %0, ptr %34, align 8, !tbaa !119
  %35 = getelementptr i8, ptr %hdr.i, i64 48
  store i64 %1, ptr %35, align 8, !tbaa !120
  %36 = getelementptr i8, ptr %hdr.i, i64 56
  store i64 0, ptr %36, align 8, !tbaa !48
  %37 = getelementptr i8, ptr %hdr.i, i64 64
  store i64 %2, ptr %37, align 8, !tbaa !118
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.86) #31
  unreachable

24:                                               ; preds = %bucle_arc_alloc.exit
  store ptr %0, ptr %payload.i, align 8, !tbaa !34
  %25 = getelementptr i8, ptr %hdr.i, i64 24
  store ptr %1, ptr %25, align 8, !tbaa !46
  %26 = getelementptr i8, ptr %hdr.i, i64 32
  store ptr %2, ptr %26, align 8, !tbaa !47
  %27 = getelementptr i8, ptr %hdr.i, i64 40
  store i64 %3, ptr %27, align 8, !tbaa !119
  %28 = getelementptr i8, ptr %hdr.i, i64 48
  store i64 %4, ptr %28, align 8, !tbaa !120
  %29 = getelementptr i8, ptr %hdr.i, i64 56
  store i64 %5, ptr %29, align 8, !tbaa !48
  %30 = getelementptr i8, ptr %hdr.i, i64 64
  store i64 %6, ptr %30, align 8, !tbaa !118
  ret ptr %payload.i
}

; Function Attrs: nounwind uwtable
define dso_local nonnull ptr @buchar_sparsematrix_finalize(ptr noundef readonly captures(none) %0, i64 noundef %1, i64 noundef %2, i64 noundef %3, i64 noundef %4) local_unnamed_addr #14 {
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
  br i1 %47, label %.thread, label %.preheader32, !llvm.loop !156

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
  br i1 %63, label %.loopexit31, label %54, !llvm.loop !157

.loopexit31:                                      ; preds = %54, %48
  %64 = icmp slt i64 %13, 0
  br i1 %64, label %.thread26, label %65

.thread26:                                        ; preds = %20, %.loopexit31
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.86, i64 noundef %13) #31
  unreachable

65:                                               ; preds = %.loopexit31
  %66 = icmp samesign ugt i64 %13, 2305843009213693951
  br i1 %66, label %67, label %68

67:                                               ; preds = %65
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.86, i64 noundef %13) #31
  unreachable

68:                                               ; preds = %65
  %69 = tail call ptr @calloc(i64 noundef %13, i64 noundef 8) #32
  %70 = icmp eq ptr %69, null
  br i1 %70, label %71, label %72

71:                                               ; preds = %68
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.86) #31
  unreachable

72:                                               ; preds = %68
  %73 = icmp eq i64 %11, 0
  br i1 %73, label %78, label %74

74:                                               ; preds = %72
  %75 = tail call { i64, i1 } @llvm.umul.with.overflow.i64(i64 %11, i64 %13)
  %76 = extractvalue { i64, i1 } %75, 1
  br i1 %76, label %77, label %78

77:                                               ; preds = %74
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.86, i64 noundef %13) #31
  unreachable

78:                                               ; preds = %74, %72
  %79 = tail call i64 @llvm.umax.i64(i64 %11, i64 1)
  %80 = tail call ptr @calloc(i64 noundef %13, i64 noundef %79) #32
  %81 = icmp eq ptr %80, null
  br i1 %81, label %82, label %83

82:                                               ; preds = %78
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.86) #31
  unreachable

83:                                               ; preds = %78
  %84 = add nuw i64 %1, 1
  %85 = icmp slt i64 %84, 0
  br i1 %85, label %86, label %87

86:                                               ; preds = %83
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.86, i64 noundef %84) #31
  unreachable

87:                                               ; preds = %83
  %88 = icmp samesign ugt i64 %1, 2305843009213693950
  br i1 %88, label %89, label %90

89:                                               ; preds = %87
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.86, i64 noundef %84) #31
  unreachable

90:                                               ; preds = %87
  %91 = tail call ptr @calloc(i64 noundef %84, i64 noundef 8) #32
  %92 = icmp eq ptr %91, null
  br i1 %92, label %93, label %94

93:                                               ; preds = %90
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.86) #31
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
  br i1 %123, label %48, label %106, !llvm.loop !158

124:                                              ; preds = %203
  %125 = tail call ptr @calloc(i64 noundef %84, i64 noundef 8) #32
  %126 = icmp eq ptr %125, null
  br i1 %126, label %127, label %128

127:                                              ; preds = %124
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.86) #31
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
  %146 = load i8, ptr %143, align 1, !noalias !159
  %147 = zext i8 %146 to i64
  br label %156

148:                                              ; preds = %144
  %149 = load i16, ptr %143, align 1, !noalias !159
  %150 = zext i16 %149 to i64
  br label %156

151:                                              ; preds = %144
  %152 = load i32, ptr %143, align 1, !noalias !159
  %153 = zext i32 %152 to i64
  br label %156

154:                                              ; preds = %144
  %155 = load i64, ptr %143, align 1, !noalias !159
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
  %165 = load double, ptr %143, align 1, !noalias !159
  br i1 %99, label %166, label %178

166:                                              ; preds = %164
  %167 = getelementptr inbounds nuw i8, ptr %143, i64 8
  %168 = load double, ptr %167, align 1, !noalias !159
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
  br i1 %205, label %124, label %131, !llvm.loop !162

.loopexit27:                                      ; preds = %494, %.loopexit29
  %206 = phi i64 [ %216, %.loopexit29 ], [ %495, %494 ]
  %207 = icmp eq i64 %217, %1
  br i1 %207, label %208, label %213, !llvm.loop !163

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
  %239 = load i8, ptr %236, align 1, !noalias !164
  %240 = zext i8 %239 to i64
  br label %249

241:                                              ; preds = %237
  %242 = load i16, ptr %236, align 1, !noalias !164
  %243 = zext i16 %242 to i64
  br label %249

244:                                              ; preds = %237
  %245 = load i32, ptr %236, align 1, !noalias !164
  %246 = zext i32 %245 to i64
  br label %249

247:                                              ; preds = %237
  %248 = load i64, ptr %236, align 1, !noalias !164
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
  %258 = load i64, ptr %236, align 1, !noalias !164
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
  %264 = load i8, ptr %262, align 1, !noalias !167
  %265 = zext i8 %264 to i64
  br label %274

266:                                              ; preds = %259
  %267 = load i16, ptr %262, align 1, !noalias !167
  %268 = zext i16 %267 to i64
  br label %274

269:                                              ; preds = %259
  %270 = load i32, ptr %262, align 1, !noalias !167
  %271 = zext i32 %270 to i64
  br label %274

272:                                              ; preds = %259
  %273 = load i64, ptr %262, align 1, !noalias !167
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
  %297 = load i64, ptr %296, align 1, !noalias !167
  store i64 %297, ptr %236, align 1
  store i64 %258, ptr %296, align 1
  br label %305

298:                                              ; preds = %257
  %299 = getelementptr inbounds nuw i8, ptr %236, i64 8
  %300 = load i64, ptr %299, align 1, !noalias !164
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
  br i1 %306, label %227, label %.loopexit, !llvm.loop !170

.loopexit:                                        ; preds = %227, %305, %.preheader30
  %307 = add nsw i64 %222, 1
  %308 = icmp eq i64 %307, %219
  br i1 %308, label %.preheader28, label %.preheader30, !llvm.loop !171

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
  %319 = load i8, ptr %316, align 1, !noalias !172
  %320 = zext i8 %319 to i64
  br label %329

321:                                              ; preds = %317
  %322 = load i16, ptr %316, align 1, !noalias !172
  %323 = zext i16 %322 to i64
  br label %329

324:                                              ; preds = %317
  %325 = load i32, ptr %316, align 1, !noalias !172
  %326 = zext i32 %325 to i64
  br label %329

327:                                              ; preds = %317
  %328 = load i64, ptr %316, align 1, !noalias !172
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
  %338 = load double, ptr %316, align 1, !noalias !172
  br i1 %100, label %339, label %342

339:                                              ; preds = %337
  %340 = getelementptr inbounds nuw i8, ptr %316, i64 8
  %341 = load double, ptr %340, align 1, !noalias !172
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
  %357 = load i8, ptr %354, align 1, !noalias !175
  %358 = zext i8 %357 to i64
  br label %367

359:                                              ; preds = %355
  %360 = load i16, ptr %354, align 1, !noalias !175
  %361 = zext i16 %360 to i64
  br label %367

362:                                              ; preds = %355
  %363 = load i32, ptr %354, align 1, !noalias !175
  %364 = zext i32 %363 to i64
  br label %367

365:                                              ; preds = %355
  %366 = load i64, ptr %354, align 1, !noalias !175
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
  %376 = load double, ptr %354, align 1, !noalias !175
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
  %402 = load double, ptr %401, align 1, !noalias !175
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
  br i1 %428, label %.loopexit29, label %.preheader28, !llvm.loop !178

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
  %435 = load i8, ptr %432, align 1, !noalias !179
  %436 = zext i8 %435 to i64
  br label %445

437:                                              ; preds = %433
  %438 = load i16, ptr %432, align 1, !noalias !179
  %439 = zext i16 %438 to i64
  br label %445

440:                                              ; preds = %433
  %441 = load i32, ptr %432, align 1, !noalias !179
  %442 = zext i32 %441 to i64
  br label %445

443:                                              ; preds = %433
  %444 = load i64, ptr %432, align 1, !noalias !179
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
  %454 = load double, ptr %432, align 1, !noalias !179
  br i1 %100, label %455, label %464

455:                                              ; preds = %453
  %456 = getelementptr inbounds nuw i8, ptr %432, i64 8
  %457 = load double, ptr %456, align 1, !noalias !179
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
  br i1 %497, label %.loopexit27, label %.preheader, !llvm.loop !182

498:                                              ; preds = %5, %208
  ret ptr %14
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_sparsematrix_get(ptr noundef readonly captures(none) %0, i64 noundef %1, i64 noundef %2, ptr noundef writeonly captures(none) %3) local_unnamed_addr #3 {
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %6 = load i64, ptr %5, align 8, !tbaa !118
  %7 = icmp slt i64 %1, 0
  br i1 %7, label %18, label %8

8:                                                ; preds = %4
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %10 = load i64, ptr %9, align 8, !tbaa !119
  %11 = icmp sge i64 %1, %10
  %12 = icmp slt i64 %2, 0
  %13 = or i1 %12, %11
  br i1 %13, label %18, label %14

14:                                               ; preds = %8
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %16 = load i64, ptr %15, align 8, !tbaa !120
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
  br i1 %37, label %42, label %26, !llvm.loop !121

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
  store <2 x double> %21, ptr %23, align 8, !tbaa !101
  %24 = icmp eq i64 %17, %9
  br i1 %24, label %.loopexit4, label %14, !llvm.loop !104

.preheader:                                       ; preds = %14, %56
  %25 = phi i64 [ %70, %56 ], [ %15, %14 ]
  %26 = phi <2 x double> [ %69, %56 ], [ zeroinitializer, %14 ]
  switch i64 %5, label %34 [
    i64 2, label %27
    i64 1, label %30
  ]

27:                                               ; preds = %.preheader
  %28 = getelementptr inbounds { double, double }, ptr %4, i64 %25
  %29 = load <2 x double>, ptr %28, align 8, !tbaa !101
  br label %39

30:                                               ; preds = %.preheader
  %31 = getelementptr inbounds double, ptr %4, i64 %25
  %32 = load double, ptr %31, align 8, !tbaa !101, !noalias !183
  %33 = insertelement <2 x double> <double poison, double 0.000000e+00>, double %32, i64 0
  br label %39

34:                                               ; preds = %.preheader
  %35 = getelementptr inbounds i64, ptr %4, i64 %25
  %36 = load i64, ptr %35, align 8, !tbaa !31, !noalias !183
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
  %46 = load double, ptr %45, align 8, !tbaa !101
  %47 = getelementptr inbounds nuw i8, ptr %45, i64 8
  %48 = load double, ptr %47, align 8, !tbaa !101
  br label %56

49:                                               ; preds = %39
  %50 = getelementptr inbounds double, ptr %6, i64 %43
  %51 = load double, ptr %50, align 8, !tbaa !101, !noalias !186
  br label %56

52:                                               ; preds = %39
  %53 = getelementptr inbounds i64, ptr %6, i64 %43
  %54 = load i64, ptr %53, align 8, !tbaa !31, !noalias !186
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
  br i1 %71, label %.loopexit, label %.preheader, !llvm.loop !108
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
  br i1 %30, label %.loopexit6, label %23, !llvm.loop !189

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
  br i1 %58, label %18, label %32, !llvm.loop !141

.loopexit:                                        ; preds = %98, %74
  %59 = icmp eq i64 %78, %9
  br i1 %59, label %.loopexit5, label %.preheader, !llvm.loop !142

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
  %64 = load <2 x double>, ptr %63, align 8, !tbaa !101
  br label %74

65:                                               ; preds = %.preheader
  %66 = getelementptr inbounds double, ptr %6, i64 %61
  %67 = load double, ptr %66, align 8, !tbaa !101, !noalias !190
  %68 = insertelement <2 x double> <double poison, double 0.000000e+00>, double %67, i64 0
  br label %74

69:                                               ; preds = %.preheader
  %70 = getelementptr inbounds i64, ptr %6, i64 %61
  %71 = load i64, ptr %70, align 8, !tbaa !31, !noalias !190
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
  %88 = load double, ptr %87, align 8, !tbaa !101
  %89 = getelementptr inbounds nuw i8, ptr %87, i64 8
  %90 = load double, ptr %89, align 8, !tbaa !101
  br label %98

91:                                               ; preds = %84
  %92 = getelementptr inbounds double, ptr %4, i64 %85
  %93 = load double, ptr %92, align 8, !tbaa !101, !noalias !193
  br label %98

94:                                               ; preds = %84
  %95 = getelementptr inbounds i64, ptr %4, i64 %85
  %96 = load i64, ptr %95, align 8, !tbaa !31, !noalias !193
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
  %114 = load <2 x double>, ptr %104, align 8, !tbaa !101
  %115 = fadd <2 x double> %114, %113
  store <2 x double> %115, ptr %104, align 8, !tbaa !101
  %116 = add nsw i64 %85, 1
  %117 = icmp eq i64 %116, %80
  br i1 %117, label %.loopexit, label %84, !llvm.loop !146
}

; Function Attrs: nounwind memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local void @buchar_linalg_sptranspose_c128(ptr dead_on_unwind noalias writable writeonly sret({ i32, i64 }) align 8 captures(none) %0, ptr noalias noundef writeonly captures(none) initializes((0, 8)) %1, ptr noalias noundef writeonly captures(none) initializes((0, 8)) %2, ptr noalias noundef writeonly captures(none) initializes((0, 8)) %3, ptr noalias noundef writeonly captures(none) initializes((0, 8)) %4, ptr noalias noundef readonly captures(none) %5, ptr noalias noundef readonly captures(none) %6, ptr noundef readonly captures(none) %7, i64 noundef %8, i64 noundef %9, i64 noundef %10) local_unnamed_addr #26 {
  %12 = alloca %struct.bucle_rt_workspace, align 8
  tail call void @llvm.experimental.noalias.scope.decl(metadata !196)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !199)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !201)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !203)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !205)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !207)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !209)
  store ptr null, ptr %1, align 8, !tbaa !211, !alias.scope !199, !noalias !212
  store ptr null, ptr %2, align 8, !tbaa !211, !alias.scope !201, !noalias !214
  store ptr null, ptr %3, align 8, !tbaa !215, !alias.scope !203, !noalias !216
  store i64 0, ptr %4, align 8, !tbaa !31, !alias.scope !205, !noalias !217
  %13 = getelementptr inbounds i64, ptr %5, i64 %8
  %14 = load i64, ptr %13, align 8, !tbaa !31, !alias.scope !207, !noalias !218
  call void @llvm.lifetime.start.p0(ptr nonnull %12) #31, !noalias !219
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
  store ptr %20, ptr %23, align 8, !tbaa !220, !noalias !219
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
  store ptr %28, ptr %31, align 8, !tbaa !220, !noalias !219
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
  store ptr %36, ptr %39, align 8, !tbaa !220, !noalias !219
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
  %51 = load ptr, ptr %50, align 8, !tbaa !220, !noalias !222
  tail call void @free(ptr noundef %51), !noalias !222
  %52 = add nuw nsw i64 %49, 1
  %53 = icmp eq i64 %52, %47
  br i1 %53, label %sparse_transpose_impl.exit.thread, label %48, !llvm.loop !225

54:                                               ; preds = %41
  %55 = add nuw i64 %42, 8
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(1) %20, i8 0, i64 %55, i1 false), !tbaa !31, !noalias !219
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
  %71 = load i64, ptr %70, align 8, !tbaa !31, !alias.scope !209, !noalias !226
  %72 = getelementptr i64, ptr %20, i64 %71
  %73 = getelementptr i8, ptr %72, i64 8
  %74 = load i64, ptr %73, align 8, !tbaa !31, !noalias !219
  %75 = add i64 %74, 1
  store i64 %75, ptr %73, align 8, !tbaa !31, !noalias !219
  %76 = add nuw nsw i64 %68, 1
  %77 = add nuw nsw i64 %69, 1
  %78 = icmp eq i64 %77, %58
  br i1 %78, label %.loopexit13.i, label %67, !llvm.loop !227

.loopexit13.i:                                    ; preds = %67, %62, %54
  %79 = icmp eq i64 %9, 0
  br i1 %79, label %184, label %80

80:                                               ; preds = %.loopexit13.i
  %81 = load i64, ptr %20, align 8, !tbaa !31, !noalias !219
  %82 = and i64 %9, 7
  %83 = icmp samesign ult i64 %9, 8
  br i1 %83, label %140, label %84

84:                                               ; preds = %80
  %85 = and i64 %9, 9223372036854775800
  br label %154

86:                                               ; preds = %86, %60
  %87 = phi i64 [ 0, %60 ], [ %136, %86 ]
  %88 = getelementptr inbounds nuw i64, ptr %6, i64 %87
  %89 = load i64, ptr %88, align 8, !tbaa !31, !alias.scope !209, !noalias !226
  %90 = getelementptr i64, ptr %20, i64 %89
  %91 = getelementptr i8, ptr %90, i64 8
  %92 = load i64, ptr %91, align 8, !tbaa !31, !noalias !219
  %93 = add i64 %92, 1
  store i64 %93, ptr %91, align 8, !tbaa !31, !noalias !219
  %94 = getelementptr inbounds nuw i8, ptr %88, i64 8
  %95 = load i64, ptr %94, align 8, !tbaa !31, !alias.scope !209, !noalias !226
  %96 = getelementptr i64, ptr %20, i64 %95
  %97 = getelementptr i8, ptr %96, i64 8
  %98 = load i64, ptr %97, align 8, !tbaa !31, !noalias !219
  %99 = add i64 %98, 1
  store i64 %99, ptr %97, align 8, !tbaa !31, !noalias !219
  %100 = getelementptr inbounds nuw i8, ptr %88, i64 16
  %101 = load i64, ptr %100, align 8, !tbaa !31, !alias.scope !209, !noalias !226
  %102 = getelementptr i64, ptr %20, i64 %101
  %103 = getelementptr i8, ptr %102, i64 8
  %104 = load i64, ptr %103, align 8, !tbaa !31, !noalias !219
  %105 = add i64 %104, 1
  store i64 %105, ptr %103, align 8, !tbaa !31, !noalias !219
  %106 = getelementptr inbounds nuw i8, ptr %88, i64 24
  %107 = load i64, ptr %106, align 8, !tbaa !31, !alias.scope !209, !noalias !226
  %108 = getelementptr i64, ptr %20, i64 %107
  %109 = getelementptr i8, ptr %108, i64 8
  %110 = load i64, ptr %109, align 8, !tbaa !31, !noalias !219
  %111 = add i64 %110, 1
  store i64 %111, ptr %109, align 8, !tbaa !31, !noalias !219
  %112 = getelementptr inbounds nuw i8, ptr %88, i64 32
  %113 = load i64, ptr %112, align 8, !tbaa !31, !alias.scope !209, !noalias !226
  %114 = getelementptr i64, ptr %20, i64 %113
  %115 = getelementptr i8, ptr %114, i64 8
  %116 = load i64, ptr %115, align 8, !tbaa !31, !noalias !219
  %117 = add i64 %116, 1
  store i64 %117, ptr %115, align 8, !tbaa !31, !noalias !219
  %118 = getelementptr inbounds nuw i8, ptr %88, i64 40
  %119 = load i64, ptr %118, align 8, !tbaa !31, !alias.scope !209, !noalias !226
  %120 = getelementptr i64, ptr %20, i64 %119
  %121 = getelementptr i8, ptr %120, i64 8
  %122 = load i64, ptr %121, align 8, !tbaa !31, !noalias !219
  %123 = add i64 %122, 1
  store i64 %123, ptr %121, align 8, !tbaa !31, !noalias !219
  %124 = getelementptr inbounds nuw i8, ptr %88, i64 48
  %125 = load i64, ptr %124, align 8, !tbaa !31, !alias.scope !209, !noalias !226
  %126 = getelementptr i64, ptr %20, i64 %125
  %127 = getelementptr i8, ptr %126, i64 8
  %128 = load i64, ptr %127, align 8, !tbaa !31, !noalias !219
  %129 = add i64 %128, 1
  store i64 %129, ptr %127, align 8, !tbaa !31, !noalias !219
  %130 = getelementptr inbounds nuw i8, ptr %88, i64 56
  %131 = load i64, ptr %130, align 8, !tbaa !31, !alias.scope !209, !noalias !226
  %132 = getelementptr i64, ptr %20, i64 %131
  %133 = getelementptr i8, ptr %132, i64 8
  %134 = load i64, ptr %133, align 8, !tbaa !31, !noalias !219
  %135 = add i64 %134, 1
  store i64 %135, ptr %133, align 8, !tbaa !31, !noalias !219
  %136 = add nuw nsw i64 %87, 8
  %137 = icmp eq i64 %136, %61
  br i1 %137, label %62, label %86, !llvm.loop !228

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
  %150 = load i64, ptr %149, align 8, !tbaa !31, !noalias !219
  %151 = add i64 %150, %145
  store i64 %151, ptr %149, align 8, !tbaa !31, !noalias !219
  %152 = add nuw nsw i64 %147, 1
  %153 = icmp eq i64 %152, %82
  br i1 %153, label %.loopexit12.i, label %144, !llvm.loop !229

.loopexit12.i:                                    ; preds = %144, %138
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(1) %44, ptr noundef nonnull align 8 dereferenceable(1) %20, i64 %42, i1 false), !tbaa !31, !noalias !219
  br label %184

154:                                              ; preds = %154, %84
  %155 = phi i64 [ %81, %84 ], [ %182, %154 ]
  %156 = phi i64 [ 0, %84 ], [ %179, %154 ]
  %157 = getelementptr inbounds nuw i64, ptr %20, i64 %156
  %158 = getelementptr inbounds nuw i8, ptr %157, i64 8
  %159 = load i64, ptr %158, align 8, !tbaa !31, !noalias !219
  %160 = add i64 %159, %155
  store i64 %160, ptr %158, align 8, !tbaa !31, !noalias !219
  %161 = getelementptr inbounds nuw i8, ptr %157, i64 16
  %162 = load i64, ptr %161, align 8, !tbaa !31, !noalias !219
  %163 = add i64 %162, %160
  store i64 %163, ptr %161, align 8, !tbaa !31, !noalias !219
  %164 = getelementptr inbounds nuw i8, ptr %157, i64 24
  %165 = load i64, ptr %164, align 8, !tbaa !31, !noalias !219
  %166 = add i64 %165, %163
  store i64 %166, ptr %164, align 8, !tbaa !31, !noalias !219
  %167 = getelementptr inbounds nuw i8, ptr %157, i64 32
  %168 = load i64, ptr %167, align 8, !tbaa !31, !noalias !219
  %169 = add i64 %168, %166
  store i64 %169, ptr %167, align 8, !tbaa !31, !noalias !219
  %170 = getelementptr inbounds nuw i8, ptr %157, i64 40
  %171 = load i64, ptr %170, align 8, !tbaa !31, !noalias !219
  %172 = add i64 %171, %169
  store i64 %172, ptr %170, align 8, !tbaa !31, !noalias !219
  %173 = getelementptr inbounds nuw i8, ptr %157, i64 48
  %174 = load i64, ptr %173, align 8, !tbaa !31, !noalias !219
  %175 = add i64 %174, %172
  store i64 %175, ptr %173, align 8, !tbaa !31, !noalias !219
  %176 = getelementptr inbounds nuw i8, ptr %157, i64 56
  %177 = load i64, ptr %176, align 8, !tbaa !31, !noalias !219
  %178 = add i64 %177, %175
  store i64 %178, ptr %176, align 8, !tbaa !31, !noalias !219
  %179 = add nuw nsw i64 %156, 8
  %180 = getelementptr inbounds nuw i64, ptr %20, i64 %179
  %181 = load i64, ptr %180, align 8, !tbaa !31, !noalias !219
  %182 = add i64 %181, %178
  store i64 %182, ptr %180, align 8, !tbaa !31, !noalias !219
  %183 = icmp eq i64 %179, %85
  br i1 %183, label %138, label %154, !llvm.loop !230

184:                                              ; preds = %.loopexit12.i, %.loopexit13.i
  %185 = icmp sgt i64 %8, 0
  br i1 %185, label %186, label %sparse_transpose_impl.exit

186:                                              ; preds = %184
  %187 = load i64, ptr %5, align 8, !tbaa !31, !alias.scope !207, !noalias !218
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
  %198 = load i64, ptr %197, align 8, !tbaa !31, !alias.scope !209, !noalias !226
  %199 = getelementptr inbounds i64, ptr %44, i64 %198
  %200 = load i64, ptr %199, align 8, !tbaa !31, !noalias !219
  %201 = add i64 %200, 1
  store i64 %201, ptr %199, align 8, !tbaa !31, !noalias !219
  %202 = getelementptr inbounds i64, ptr %28, i64 %200
  store i64 %209, ptr %202, align 8, !tbaa !31, !noalias !219
  %203 = shl i64 %200, 4
  %204 = getelementptr i8, ptr %36, i64 %203
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %204, ptr noundef nonnull readonly align 1 dereferenceable(16) %196, i64 16, i1 false), !tbaa !231, !noalias !232
  br label %205

205:                                              ; preds = %207, %190, %188
  %206 = icmp eq i64 %210, %8
  br i1 %206, label %sparse_transpose_impl.exit, label %207, !llvm.loop !233

207:                                              ; preds = %205, %186
  %208 = phi i64 [ %212, %205 ], [ %187, %186 ]
  %209 = phi i64 [ %210, %205 ], [ 0, %186 ]
  %210 = add nuw nsw i64 %209, 1
  %211 = getelementptr inbounds nuw i64, ptr %5, i64 %210
  %212 = load i64, ptr %211, align 8, !tbaa !31, !alias.scope !207, !noalias !218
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
  %228 = load i64, ptr %227, align 8, !tbaa !31, !alias.scope !209, !noalias !226
  %229 = getelementptr inbounds i64, ptr %44, i64 %228
  %230 = load i64, ptr %229, align 8, !tbaa !31, !noalias !219
  %231 = add i64 %230, 1
  store i64 %231, ptr %229, align 8, !tbaa !31, !noalias !219
  %232 = getelementptr inbounds i64, ptr %28, i64 %230
  store i64 %209, ptr %232, align 8, !tbaa !31, !noalias !219
  %233 = shl i64 %230, 4
  %234 = getelementptr i8, ptr %36, i64 %233
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %234, ptr noundef nonnull readonly align 1 dereferenceable(16) %226, i64 16, i1 false), !tbaa !231, !noalias !232
  %235 = add i64 %222, %216
  %236 = shl i64 %235, 4
  %237 = getelementptr i8, ptr %7, i64 %236
  %238 = getelementptr i8, ptr %227, i64 8
  %239 = load i64, ptr %238, align 8, !tbaa !31, !alias.scope !209, !noalias !226
  %240 = getelementptr inbounds i64, ptr %44, i64 %239
  %241 = load i64, ptr %240, align 8, !tbaa !31, !noalias !219
  %242 = add i64 %241, 1
  store i64 %242, ptr %240, align 8, !tbaa !31, !noalias !219
  %243 = getelementptr inbounds i64, ptr %28, i64 %241
  store i64 %209, ptr %243, align 8, !tbaa !31, !noalias !219
  %244 = shl i64 %241, 4
  %245 = getelementptr i8, ptr %36, i64 %244
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %245, ptr noundef nonnull readonly align 1 dereferenceable(16) %237, i64 16, i1 false), !tbaa !231, !noalias !232
  %246 = add nsw i64 %223, 2
  %247 = add i64 %222, 2
  %248 = icmp eq i64 %247, %220
  br i1 %248, label %188, label %221, !llvm.loop !234

sparse_transpose_impl.exit.thread:                ; preds = %48, %11, %17
  store i32 1, ptr %0, align 8, !tbaa !17, !alias.scope !196, !noalias !235
  %249 = getelementptr inbounds nuw i8, ptr %0, i64 8
  store i64 0, ptr %249, align 8, !tbaa !31, !alias.scope !196, !noalias !235
  call void @llvm.lifetime.end.p0(ptr nonnull %12) #31, !noalias !219
  br label %.loopexit

sparse_transpose_impl.exit:                       ; preds = %205, %184
  tail call void @free(ptr noundef %44), !noalias !219
  store ptr %20, ptr %1, align 8, !tbaa !211, !alias.scope !199, !noalias !212
  store ptr %28, ptr %2, align 8, !tbaa !211, !alias.scope !201, !noalias !214
  store ptr %36, ptr %3, align 8, !tbaa !215, !alias.scope !203, !noalias !216
  store i64 %14, ptr %4, align 8, !tbaa !31, !alias.scope !205, !noalias !217
  store i32 0, ptr %0, align 8, !tbaa !17, !alias.scope !196, !noalias !235
  %250 = getelementptr inbounds nuw i8, ptr %0, i64 8
  store i64 -1, ptr %250, align 8, !tbaa !31, !alias.scope !196, !noalias !235
  call void @llvm.lifetime.end.p0(ptr nonnull %12) #31, !noalias !219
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
  %279 = load <8 x double>, ptr %263, align 8, !tbaa !236
  %280 = load <8 x double>, ptr %267, align 8, !tbaa !236
  %281 = load <8 x double>, ptr %271, align 8, !tbaa !236
  %282 = load <8 x double>, ptr %275, align 8, !tbaa !236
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
  store double %284, ptr %263, align 8, !tbaa !236
  store double %285, ptr %264, align 8, !tbaa !236
  store double %286, ptr %265, align 8, !tbaa !236
  store double %287, ptr %266, align 8, !tbaa !236
  store double %289, ptr %267, align 8, !tbaa !236
  store double %290, ptr %268, align 8, !tbaa !236
  store double %291, ptr %269, align 8, !tbaa !236
  store double %292, ptr %270, align 8, !tbaa !236
  store double %294, ptr %271, align 8, !tbaa !236
  store double %295, ptr %272, align 8, !tbaa !236
  store double %296, ptr %273, align 8, !tbaa !236
  store double %297, ptr %274, align 8, !tbaa !236
  store double %299, ptr %275, align 8, !tbaa !236
  store double %300, ptr %276, align 8, !tbaa !236
  store double %301, ptr %277, align 8, !tbaa !236
  store double %302, ptr %278, align 8, !tbaa !236
  %303 = add nuw i64 %261, 16
  %304 = icmp eq i64 %303, %259
  br i1 %304, label %305, label %260, !llvm.loop !238

305:                                              ; preds = %260
  %306 = icmp samesign ult i64 %258, 5
  br i1 %306, label %.loopexit3.preheader, label %307, !prof !239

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
  %320 = load <8 x double>, ptr %316, align 8, !tbaa !236
  %321 = fneg <8 x double> %320
  %322 = extractelement <8 x double> %321, i64 0
  %323 = extractelement <8 x double> %321, i64 2
  %324 = extractelement <8 x double> %321, i64 4
  %325 = extractelement <8 x double> %321, i64 6
  store double %322, ptr %316, align 8, !tbaa !236
  store double %323, ptr %317, align 8, !tbaa !236
  store double %324, ptr %318, align 8, !tbaa !236
  store double %325, ptr %319, align 8, !tbaa !236
  %326 = add nuw i64 %314, 4
  %327 = icmp eq i64 %326, %312
  br i1 %327, label %.loopexit3.preheader, label %313, !llvm.loop !240

.loopexit3.preheader:                             ; preds = %313, %251, %305
  %.ph = phi i64 [ 0, %251 ], [ %259, %305 ], [ %312, %313 ]
  br label %.loopexit3

.loopexit3:                                       ; preds = %.loopexit3.preheader, %.loopexit3
  %328 = phi i64 [ %333, %.loopexit3 ], [ %.ph, %.loopexit3.preheader ]
  %329 = getelementptr inbounds nuw { double, double }, ptr %36, i64 %328
  %330 = getelementptr inbounds nuw i8, ptr %329, i64 8
  %331 = load double, ptr %330, align 8, !tbaa !236
  %332 = fneg double %331
  store double %332, ptr %330, align 8, !tbaa !236
  %333 = add nuw nsw i64 %328, 1
  %334 = icmp eq i64 %333, %14
  br i1 %334, label %.loopexit, label %.loopexit3, !llvm.loop !241

.loopexit:                                        ; preds = %.loopexit3, %sparse_transpose_impl.exit.thread, %sparse_transpose_impl.exit
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: readwrite)
declare void @llvm.experimental.noalias.scope.decl(metadata) #27

; Function Attrs: nounwind memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local void @buchar_linalg_spadd_c128(ptr dead_on_unwind noalias writable writeonly sret({ i32, i64 }) align 8 captures(none) %0, ptr noalias noundef writeonly captures(none) initializes((0, 8)) %1, ptr noalias noundef writeonly captures(none) initializes((0, 8)) %2, ptr noalias noundef writeonly captures(none) initializes((0, 8)) %3, ptr noalias noundef writeonly captures(none) initializes((0, 8)) %4, ptr noalias noundef readonly captures(none) %5, ptr noalias noundef readonly captures(none) %6, ptr noundef readonly captures(none) %7, i64 noundef %8, ptr noalias noundef readonly captures(none) %9, ptr noalias noundef readonly captures(none) %10, ptr noundef readonly captures(none) %11, i64 noundef %12, double noundef %13, i64 noundef %14) local_unnamed_addr #26 {
  %16 = alloca %struct.bucle_rt_workspace, align 8
  store ptr null, ptr %1, align 8, !tbaa !211
  store ptr null, ptr %2, align 8, !tbaa !211
  store ptr null, ptr %3, align 8, !tbaa !215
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
  store ptr %27, ptr %30, align 8, !tbaa !220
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
  store ptr %35, ptr %38, align 8, !tbaa !220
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
  %56 = load ptr, ptr %55, align 8, !tbaa !220, !noalias !242
  tail call void @free(ptr noundef %56), !noalias !242
  %57 = add nuw nsw i64 %54, 1
  %58 = icmp eq i64 %57, %52
  br i1 %58, label %.loopexit, label %53, !llvm.loop !225

.loopexit22:                                      ; preds = %320, %250, %.loopexit24
  %59 = phi i64 [ %219, %.loopexit24 ], [ %251, %250 ], [ %325, %320 ]
  %60 = icmp eq i64 %69, %14
  br i1 %60, label %.loopexit27, label %63, !llvm.loop !245

.loopexit27:                                      ; preds = %.loopexit22, %45
  %61 = phi i64 [ 0, %45 ], [ %59, %.loopexit22 ]
  %62 = getelementptr inbounds i64, ptr %27, i64 %14
  store i64 %61, ptr %62, align 8, !tbaa !31
  store ptr %27, ptr %1, align 8, !tbaa !211
  store ptr %35, ptr %2, align 8, !tbaa !211
  store ptr %43, ptr %3, align 8, !tbaa !215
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
  %96 = load double, ptr %95, align 8, !tbaa !101, !noalias !246
  br label %106

97:                                               ; preds = %91
  %98 = getelementptr inbounds { double, double }, ptr %7, i64 %77
  %99 = load double, ptr %98, align 8, !tbaa !101
  %100 = getelementptr inbounds nuw i8, ptr %98, i64 8
  %101 = load double, ptr %100, align 8, !tbaa !101
  br label %106

102:                                              ; preds = %91
  %103 = getelementptr inbounds i64, ptr %7, i64 %77
  %104 = load i64, ptr %103, align 8, !tbaa !31, !noalias !246
  %105 = sitofp i64 %104 to double
  br label %106

106:                                              ; preds = %102, %97, %94
  %107 = phi double [ 0.000000e+00, %102 ], [ %101, %97 ], [ 0.000000e+00, %94 ]
  %108 = phi double [ %105, %102 ], [ %99, %97 ], [ %96, %94 ]
  store double %108, ptr %93, align 8, !tbaa !101
  %109 = getelementptr inbounds nuw i8, ptr %93, i64 8
  store double %107, ptr %109, align 8, !tbaa !101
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
  %130 = load double, ptr %129, align 8, !tbaa !101
  %131 = getelementptr inbounds nuw i8, ptr %129, i64 8
  %132 = load double, ptr %131, align 8, !tbaa !101
  br label %140

133:                                              ; preds = %123
  %134 = getelementptr inbounds double, ptr %7, i64 %117
  %135 = load double, ptr %134, align 8, !tbaa !101, !noalias !249
  br label %140

136:                                              ; preds = %123
  %137 = getelementptr inbounds i64, ptr %7, i64 %117
  %138 = load i64, ptr %137, align 8, !tbaa !31, !noalias !249
  %139 = sitofp i64 %138 to double
  br label %140

140:                                              ; preds = %128, %133, %136
  %141 = phi double [ %139, %136 ], [ %130, %128 ], [ %135, %133 ]
  %142 = phi double [ 0.000000e+00, %136 ], [ %132, %128 ], [ 0.000000e+00, %133 ]
  store double %141, ptr %126, align 8, !tbaa !101
  %143 = getelementptr inbounds nuw i8, ptr %126, i64 8
  store double %142, ptr %143, align 8, !tbaa !101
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
  %150 = load double, ptr %149, align 8, !tbaa !101
  %151 = getelementptr inbounds nuw i8, ptr %149, i64 8
  %152 = load double, ptr %151, align 8, !tbaa !101
  %.pre40 = fmul double %13, %152
  br label %160

153:                                              ; preds = %146
  %154 = getelementptr inbounds double, ptr %11, i64 %116
  %155 = load double, ptr %154, align 8, !tbaa !101, !noalias !252
  br label %160

156:                                              ; preds = %146
  %157 = getelementptr inbounds i64, ptr %11, i64 %116
  %158 = load i64, ptr %157, align 8, !tbaa !31, !noalias !252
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
  store double %162, ptr %165, align 8, !tbaa !101
  %166 = getelementptr inbounds nuw i8, ptr %165, i64 8
  store double %.pre-phi41, ptr %166, align 8, !tbaa !101
  br label %212

167:                                              ; preds = %144
  switch i64 %12, label %176 [
    i64 2, label %168
    i64 1, label %173
  ]

168:                                              ; preds = %167
  %169 = getelementptr inbounds { double, double }, ptr %11, i64 %116
  %170 = load double, ptr %169, align 8, !tbaa !101
  %171 = getelementptr inbounds nuw i8, ptr %169, i64 8
  %172 = load double, ptr %171, align 8, !tbaa !101
  %.pre42 = fmul double %13, %172
  br label %180

173:                                              ; preds = %167
  %174 = getelementptr inbounds double, ptr %11, i64 %116
  %175 = load double, ptr %174, align 8, !tbaa !101, !noalias !255
  br label %180

176:                                              ; preds = %167
  %177 = getelementptr inbounds i64, ptr %11, i64 %116
  %178 = load i64, ptr %177, align 8, !tbaa !31, !noalias !255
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
  %185 = load double, ptr %184, align 8, !tbaa !101
  %186 = getelementptr inbounds nuw i8, ptr %184, i64 8
  %187 = load double, ptr %186, align 8, !tbaa !101
  br label %195

188:                                              ; preds = %180
  %189 = getelementptr inbounds double, ptr %7, i64 %117
  %190 = load double, ptr %189, align 8, !tbaa !101, !noalias !258
  br label %195

191:                                              ; preds = %180
  %192 = getelementptr inbounds i64, ptr %7, i64 %117
  %193 = load i64, ptr %192, align 8, !tbaa !31, !noalias !258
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
  store double %198, ptr %206, align 8, !tbaa !101
  %207 = getelementptr inbounds nuw i8, ptr %206, i64 8
  store double %199, ptr %207, align 8, !tbaa !101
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
  br i1 %218, label %.preheader25, label %.loopexit26, !llvm.loop !261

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
  %234 = load double, ptr %233, align 8, !tbaa !101, !noalias !262
  br label %244

235:                                              ; preds = %231
  %236 = getelementptr inbounds { double, double }, ptr %11, i64 %78
  %237 = load double, ptr %236, align 8, !tbaa !101
  %238 = getelementptr inbounds nuw i8, ptr %236, i64 8
  %239 = load double, ptr %238, align 8, !tbaa !101
  %.pre38 = fmul double %13, %239
  br label %244

240:                                              ; preds = %231
  %241 = getelementptr inbounds i64, ptr %11, i64 %78
  %242 = load i64, ptr %241, align 8, !tbaa !31, !noalias !262
  %243 = sitofp i64 %242 to double
  br label %244

244:                                              ; preds = %240, %235, %232
  %.pre-phi39 = phi double [ %50, %240 ], [ %.pre38, %235 ], [ %50, %232 ]
  %245 = phi double [ %243, %240 ], [ %237, %235 ], [ %234, %232 ]
  %246 = fmul double %13, %245
  %247 = add i64 %219, 1
  %248 = getelementptr inbounds { double, double }, ptr %43, i64 %219
  store double %246, ptr %248, align 8, !tbaa !101
  %249 = getelementptr inbounds nuw i8, ptr %248, i64 8
  store double %.pre-phi39, ptr %249, align 8, !tbaa !101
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
  %260 = load double, ptr %259, align 8, !tbaa !101
  %261 = getelementptr inbounds nuw i8, ptr %259, i64 8
  %262 = load double, ptr %261, align 8, !tbaa !101
  store double %260, ptr %257, align 8, !tbaa !101
  %263 = getelementptr inbounds nuw i8, ptr %257, i64 8
  store double %262, ptr %263, align 8, !tbaa !101
  %264 = getelementptr inbounds { double, double }, ptr %7, i64 %258
  %265 = load double, ptr %264, align 8, !tbaa !101
  %266 = getelementptr inbounds nuw i8, ptr %264, i64 8
  %267 = load double, ptr %266, align 8, !tbaa !101
  br label %281

.thread19:                                        ; preds = %.preheader23
  %268 = getelementptr inbounds double, ptr %7, i64 %256
  %269 = load double, ptr %268, align 8, !tbaa !101, !noalias !246
  store double %269, ptr %257, align 8, !tbaa !101
  %270 = getelementptr inbounds nuw i8, ptr %257, i64 8
  store double 0.000000e+00, ptr %270, align 8, !tbaa !101
  %271 = getelementptr inbounds double, ptr %7, i64 %258
  %272 = load double, ptr %271, align 8, !tbaa !101, !noalias !246
  br label %281

273:                                              ; preds = %.preheader23
  %274 = getelementptr inbounds i64, ptr %7, i64 %256
  %275 = load i64, ptr %274, align 8, !tbaa !31, !noalias !246
  %276 = sitofp i64 %275 to double
  store double %276, ptr %257, align 8, !tbaa !101
  %277 = getelementptr inbounds nuw i8, ptr %257, i64 8
  store double 0.000000e+00, ptr %277, align 8, !tbaa !101
  %278 = getelementptr inbounds i64, ptr %7, i64 %258
  %279 = load i64, ptr %278, align 8, !tbaa !31, !noalias !246
  %280 = sitofp i64 %279 to double
  br label %281

281:                                              ; preds = %273, %.thread, %.thread19
  %282 = phi double [ 0.000000e+00, %273 ], [ %267, %.thread ], [ 0.000000e+00, %.thread19 ]
  %283 = phi double [ %280, %273 ], [ %265, %.thread ], [ %272, %.thread19 ]
  %284 = add i64 %255, 2
  %285 = getelementptr i8, ptr %257, i64 16
  %286 = add nsw i64 %256, 2
  store double %283, ptr %285, align 8, !tbaa !101
  %287 = getelementptr i8, ptr %257, i64 24
  store double %282, ptr %287, align 8, !tbaa !101
  %288 = icmp eq i64 %286, %71
  br i1 %288, label %.loopexit24, label %.preheader23, !llvm.loop !265

.preheader:                                       ; preds = %250, %320
  %289 = phi i64 [ %325, %320 ], [ %252, %250 ]
  %290 = phi i64 [ %324, %320 ], [ %253, %250 ]
  switch i64 %12, label %310 [
    i64 2, label %.thread20
    i64 1, label %.thread21
  ]

.thread20:                                        ; preds = %.preheader
  %291 = getelementptr { double, double }, ptr %11, i64 %290
  %292 = load double, ptr %291, align 8, !tbaa !101
  %293 = getelementptr inbounds nuw i8, ptr %291, i64 8
  %294 = load double, ptr %293, align 8, !tbaa !101
  %295 = fmul double %13, %292
  %296 = fmul double %13, %294
  %297 = getelementptr inbounds { double, double }, ptr %43, i64 %289
  store double %295, ptr %297, align 8, !tbaa !101
  %298 = getelementptr inbounds nuw i8, ptr %297, i64 8
  store double %296, ptr %298, align 8, !tbaa !101
  %299 = getelementptr i8, ptr %291, i64 16
  %300 = load double, ptr %299, align 8, !tbaa !101
  %301 = getelementptr i8, ptr %291, i64 24
  %302 = load double, ptr %301, align 8, !tbaa !101
  %.pre = fmul double %13, %302
  br label %320

.thread21:                                        ; preds = %.preheader
  %303 = getelementptr double, ptr %11, i64 %290
  %304 = load double, ptr %303, align 8, !tbaa !101, !noalias !262
  %305 = fmul double %13, %304
  %306 = getelementptr inbounds { double, double }, ptr %43, i64 %289
  store double %305, ptr %306, align 8, !tbaa !101
  %307 = getelementptr inbounds nuw i8, ptr %306, i64 8
  store double %50, ptr %307, align 8, !tbaa !101
  %308 = getelementptr i8, ptr %303, i64 8
  %309 = load double, ptr %308, align 8, !tbaa !101, !noalias !262
  br label %320

310:                                              ; preds = %.preheader
  %311 = getelementptr i64, ptr %11, i64 %290
  %312 = load i64, ptr %311, align 8, !tbaa !31, !noalias !262
  %313 = sitofp i64 %312 to double
  %314 = fmul double %13, %313
  %315 = getelementptr inbounds { double, double }, ptr %43, i64 %289
  store double %314, ptr %315, align 8, !tbaa !101
  %316 = getelementptr inbounds nuw i8, ptr %315, i64 8
  store double %50, ptr %316, align 8, !tbaa !101
  %317 = getelementptr i8, ptr %311, i64 8
  %318 = load i64, ptr %317, align 8, !tbaa !31, !noalias !262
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
  store double %323, ptr %326, align 8, !tbaa !101
  %327 = getelementptr i8, ptr %322, i64 24
  store double %.pre-phi, ptr %327, align 8, !tbaa !101
  %328 = icmp eq i64 %324, %73
  br i1 %328, label %.loopexit22, label %.preheader, !llvm.loop !266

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
  store ptr null, ptr %1, align 8, !tbaa !211
  store ptr null, ptr %2, align 8, !tbaa !211
  store ptr null, ptr %3, align 8, !tbaa !215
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
  store ptr %22, ptr %25, align 8, !tbaa !220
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
  store ptr %30, ptr %33, align 8, !tbaa !220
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
  store ptr %38, ptr %41, align 8, !tbaa !220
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
  %49 = load ptr, ptr %48, align 8, !tbaa !220, !noalias !267
  tail call void @free(ptr noundef %49), !noalias !267
  %50 = add nuw nsw i64 %47, 1
  %51 = icmp eq i64 %50, %45
  br i1 %51, label %.loopexit, label %46, !llvm.loop !225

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
  br i1 %59, label %60, label %81, !llvm.loop !270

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
  store ptr %67, ptr %70, align 8, !tbaa !220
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
  br i1 %117, label %.loopexit63, label %.preheader62, !llvm.loop !271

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
  br i1 %125, label %.loopexit65, label %.preheader64, !llvm.loop !272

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
  br i1 %165, label %.loopexit61, label %.preheader60, !llvm.loop !273

166:                                              ; preds = %72, %69, %63, %60
  %167 = phi i64 [ 4, %69 ], [ 3, %63 ], [ 4, %72 ], [ 3, %60 ]
  br label %168

168:                                              ; preds = %166, %168
  %169 = phi i64 [ 0, %166 ], [ %172, %168 ]
  %170 = getelementptr inbounds nuw %struct.bucle_rt_ws_block, ptr %25, i64 %169
  %171 = load ptr, ptr %170, align 8, !tbaa !220, !noalias !274
  tail call void @free(ptr noundef %171), !noalias !274
  %172 = add nuw nsw i64 %169, 1
  %173 = icmp eq i64 %172, %167
  br i1 %173, label %.loopexit, label %168, !llvm.loop !225

174:                                              ; preds = %78, %77
  br i1 %53, label %175, label %.loopexit59

175:                                              ; preds = %174
  %176 = load i64, ptr %5, align 8, !tbaa !31
  br label %178

.loopexit52:                                      ; preds = %.preheader51, %.loopexit54, %.loopexit56
  %177 = icmp eq i64 %182, %13
  br i1 %177, label %.loopexit59, label %178, !llvm.loop !277

.loopexit59:                                      ; preds = %.loopexit52, %174
  tail call void @free(ptr noundef %30)
  tail call void @free(ptr noundef %38)
  store ptr %22, ptr %1, align 8, !tbaa !211
  store ptr %67, ptr %2, align 8, !tbaa !211
  store ptr %75, ptr %3, align 8, !tbaa !215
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
  br i1 %205, label %206, label %197, !llvm.loop !278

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
  %221 = load <2 x double>, ptr %220, align 8, !tbaa !101
  br label %231

222:                                              ; preds = %.preheader57
  %223 = getelementptr inbounds double, ptr %7, i64 %215
  %224 = load double, ptr %223, align 8, !tbaa !101, !noalias !279
  %225 = insertelement <2 x double> <double poison, double 0.000000e+00>, double %224, i64 0
  br label %231

226:                                              ; preds = %.preheader57
  %227 = getelementptr inbounds i64, ptr %7, i64 %215
  %228 = load i64, ptr %227, align 8, !tbaa !31, !noalias !279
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
  br i1 %242, label %.loopexit58, label %.preheader57, !llvm.loop !282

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
  %250 = load double, ptr %249, align 8, !tbaa !101
  %251 = getelementptr inbounds nuw i8, ptr %249, i64 8
  %252 = load double, ptr %251, align 8, !tbaa !101
  br label %260

253:                                              ; preds = %243
  %254 = getelementptr inbounds double, ptr %11, i64 %244
  %255 = load double, ptr %254, align 8, !tbaa !101, !noalias !283
  br label %260

256:                                              ; preds = %243
  %257 = getelementptr inbounds i64, ptr %11, i64 %244
  %258 = load i64, ptr %257, align 8, !tbaa !31, !noalias !283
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
  store <2 x double> %271, ptr %276, align 8, !tbaa !101
  %277 = add i64 %245, 1
  %278 = getelementptr inbounds i64, ptr %67, i64 %245
  store i64 %247, ptr %278, align 8, !tbaa !31
  br label %283

279:                                              ; preds = %260
  %280 = getelementptr inbounds { double, double }, ptr %38, i64 %247
  %281 = load <2 x double>, ptr %280, align 8, !tbaa !101
  %282 = fadd <2 x double> %271, %281
  store <2 x double> %282, ptr %280, align 8, !tbaa !101
  br label %283

283:                                              ; preds = %279, %275
  %284 = phi i64 [ %277, %275 ], [ %245, %279 ]
  %285 = add nsw i64 %244, 1
  %286 = icmp eq i64 %285, %236
  br i1 %286, label %.loopexit50, label %243, !llvm.loop !286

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
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %294, ptr noundef nonnull align 8 dereferenceable(16) %297, i64 16, i1 false), !tbaa.struct !287
  %298 = add nsw i64 %292, 1
  %299 = add nuw nsw i64 %293, 1
  %300 = icmp eq i64 %299, %290
  br i1 %300, label %.loopexit54, label %.preheader53, !llvm.loop !288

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
  br i1 %316, label %.loopexit48, label %.preheader47, !llvm.loop !278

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
  br i1 %331, label %.loopexit46, label %.preheader, !llvm.loop !278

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
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %338, ptr noundef nonnull align 8 dereferenceable(16) %341, i64 16, i1 false), !tbaa.struct !287
  %342 = add nsw i64 %337, 1
  %343 = getelementptr inbounds { double, double }, ptr %75, i64 %342
  %344 = getelementptr inbounds i64, ptr %67, i64 %342
  %345 = load i64, ptr %344, align 8, !tbaa !31
  %346 = getelementptr inbounds { double, double }, ptr %38, i64 %345
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %343, ptr noundef nonnull align 8 dereferenceable(16) %346, i64 16, i1 false), !tbaa.struct !287
  %347 = add nsw i64 %337, 2
  %348 = getelementptr inbounds { double, double }, ptr %75, i64 %347
  %349 = getelementptr inbounds i64, ptr %67, i64 %347
  %350 = load i64, ptr %349, align 8, !tbaa !31
  %351 = getelementptr inbounds { double, double }, ptr %38, i64 %350
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %348, ptr noundef nonnull align 8 dereferenceable(16) %351, i64 16, i1 false), !tbaa.struct !287
  %352 = add nsw i64 %337, 3
  %353 = getelementptr inbounds { double, double }, ptr %75, i64 %352
  %354 = getelementptr inbounds i64, ptr %67, i64 %352
  %355 = load i64, ptr %354, align 8, !tbaa !31
  %356 = getelementptr inbounds { double, double }, ptr %38, i64 %355
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %353, ptr noundef nonnull align 8 dereferenceable(16) %356, i64 16, i1 false), !tbaa.struct !287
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
  store ptr null, ptr %1, align 8, !tbaa !211, !alias.scope !291, !noalias !302
  store ptr null, ptr %2, align 8, !tbaa !211, !alias.scope !294, !noalias !305
  store ptr null, ptr %3, align 8, !tbaa !215, !alias.scope !296, !noalias !306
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
  store ptr %21, ptr %24, align 8, !tbaa !220, !noalias !309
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
  store ptr %29, ptr %32, align 8, !tbaa !220, !noalias !309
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
  %44 = load ptr, ptr %43, align 8, !tbaa !220, !noalias !310
  tail call void @free(ptr noundef %44), !noalias !310
  %45 = add nuw nsw i64 %42, 1
  %46 = icmp eq i64 %45, %40
  br i1 %46, label %.loopexit, label %41, !llvm.loop !225

47:                                               ; preds = %34
  switch i64 %10, label %54 [
    i64 2, label %48
    i64 1, label %52
  ]

48:                                               ; preds = %47
  %49 = load double, ptr %9, align 8, !tbaa !101, !noalias !309
  %50 = getelementptr inbounds nuw i8, ptr %9, i64 8
  %51 = load double, ptr %50, align 8, !tbaa !101, !noalias !309
  br label %57

52:                                               ; preds = %47
  %53 = load double, ptr %9, align 8, !tbaa !101, !noalias !313
  br label %57

54:                                               ; preds = %47
  %55 = load i64, ptr %9, align 8, !tbaa !31, !noalias !313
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
  %70 = load double, ptr %69, align 8, !tbaa !101, !noalias !316
  br label %80

71:                                               ; preds = %66
  %72 = getelementptr inbounds nuw { double, double }, ptr %7, i64 %67
  %73 = load double, ptr %72, align 8, !tbaa !101, !noalias !309
  %74 = getelementptr inbounds nuw i8, ptr %72, i64 8
  %75 = load double, ptr %74, align 8, !tbaa !101, !noalias !309
  br label %80

76:                                               ; preds = %66
  %77 = getelementptr inbounds nuw i64, ptr %7, i64 %67
  %78 = load i64, ptr %77, align 8, !tbaa !31, !noalias !316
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
  store double %86, ptr %83, align 8, !tbaa !101, !noalias !309
  %90 = getelementptr inbounds nuw i8, ptr %83, i64 8
  store double %89, ptr %90, align 8, !tbaa !101, !noalias !309
  br label %98

91:                                               ; preds = %62
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(1) %29, ptr noundef nonnull align 8 dereferenceable(1) %6, i64 %27, i1 false), !tbaa !31, !noalias !319
  %92 = and i64 %15, 1
  %93 = icmp eq i64 %15, 1
  br i1 %93, label %66, label %94

94:                                               ; preds = %91
  %95 = and i64 %15, 1152921504606846974
  %96 = fmul double %59, 0.000000e+00
  %97 = fmul double %58, 0.000000e+00
  br label %99

98:                                               ; preds = %80, %64, %62
  store ptr %21, ptr %1, align 8, !tbaa !211, !alias.scope !291, !noalias !302
  store ptr %29, ptr %2, align 8, !tbaa !211, !alias.scope !294, !noalias !305
  store ptr %37, ptr %3, align 8, !tbaa !215, !alias.scope !296, !noalias !306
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
  %102 = load double, ptr %101, align 8, !tbaa !101, !noalias !309
  %103 = getelementptr inbounds nuw i8, ptr %101, i64 8
  %104 = load double, ptr %103, align 8, !tbaa !101, !noalias !309
  %105 = getelementptr inbounds nuw { double, double }, ptr %37, i64 %100
  %106 = fmul double %58, %102
  %107 = fmul double %59, %104
  %108 = fsub double %106, %107
  %109 = fmul double %59, %102
  %110 = fmul double %58, %104
  %111 = fadd double %109, %110
  store double %108, ptr %105, align 8, !tbaa !101, !noalias !309
  %112 = getelementptr inbounds nuw i8, ptr %105, i64 8
  store double %111, ptr %112, align 8, !tbaa !101, !noalias !309
  %113 = or disjoint i64 %100, 1
  %114 = getelementptr inbounds nuw { double, double }, ptr %7, i64 %113
  %115 = load double, ptr %114, align 8, !tbaa !101, !noalias !309
  %116 = getelementptr inbounds nuw i8, ptr %114, i64 8
  %117 = load double, ptr %116, align 8, !tbaa !101, !noalias !309
  %.pre = fmul double %59, %117
  %.pre7 = fmul double %58, %117
  br label %143

.thread6:                                         ; preds = %99
  %118 = getelementptr inbounds nuw double, ptr %7, i64 %100
  %119 = load double, ptr %118, align 8, !tbaa !101, !noalias !316
  %120 = getelementptr inbounds nuw { double, double }, ptr %37, i64 %100
  %121 = fmul double %58, %119
  %122 = fsub double %121, %96
  %123 = fmul double %59, %119
  %124 = fadd double %97, %123
  store double %122, ptr %120, align 8, !tbaa !101, !noalias !309
  %125 = getelementptr inbounds nuw i8, ptr %120, i64 8
  store double %124, ptr %125, align 8, !tbaa !101, !noalias !309
  %126 = or disjoint i64 %100, 1
  %127 = getelementptr inbounds nuw double, ptr %7, i64 %126
  %128 = load double, ptr %127, align 8, !tbaa !101, !noalias !316
  br label %143

129:                                              ; preds = %99
  %130 = getelementptr inbounds nuw i64, ptr %7, i64 %100
  %131 = load i64, ptr %130, align 8, !tbaa !31, !noalias !316
  %132 = sitofp i64 %131 to double
  %133 = getelementptr inbounds nuw { double, double }, ptr %37, i64 %100
  %134 = fmul double %58, %132
  %135 = fsub double %134, %96
  %136 = fmul double %59, %132
  %137 = fadd double %97, %136
  store double %135, ptr %133, align 8, !tbaa !101, !noalias !309
  %138 = getelementptr inbounds nuw i8, ptr %133, i64 8
  store double %137, ptr %138, align 8, !tbaa !101, !noalias !309
  %139 = or disjoint i64 %100, 1
  %140 = getelementptr inbounds nuw i64, ptr %7, i64 %139
  %141 = load i64, ptr %140, align 8, !tbaa !31, !noalias !316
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
  store double %148, ptr %146, align 8, !tbaa !101, !noalias !309
  %151 = getelementptr inbounds nuw i8, ptr %146, i64 8
  store double %150, ptr %151, align 8, !tbaa !101, !noalias !309
  %152 = add nuw i64 %100, 2
  %153 = icmp eq i64 %152, %95
  br i1 %153, label %64, label %99, !llvm.loop !320

.loopexit:                                        ; preds = %41, %12, %18, %98
  %154 = phi i32 [ 0, %98 ], [ 1, %12 ], [ 1, %18 ], [ 1, %41 ]
  %155 = phi i64 [ -1, %98 ], [ %11, %12 ], [ %11, %18 ], [ %11, %41 ]
  store i32 %154, ptr %0, align 8, !tbaa !17, !noalias !321
  %156 = getelementptr inbounds nuw i8, ptr %0, i64 8
  store i64 %155, ptr %156, align 8, !tbaa !31, !noalias !321
  call void @llvm.lifetime.end.p0(ptr nonnull %13) #31, !noalias !309
  ret void
}

; Function Attrs: nounwind memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local void @buchar_linalg_spdivide_c128(ptr dead_on_unwind noalias writable writeonly sret({ i32, i64 }) align 8 captures(none) %0, ptr noalias noundef writeonly captures(none) initializes((0, 8)) %1, ptr noalias noundef writeonly captures(none) initializes((0, 8)) %2, ptr noalias noundef writeonly captures(none) initializes((0, 8)) %3, ptr noalias noundef writeonly captures(none) initializes((0, 8)) %4, ptr noalias noundef readonly captures(none) %5, ptr noalias noundef readonly captures(none) %6, ptr noundef readonly captures(none) %7, i64 noundef %8, ptr noundef readonly captures(none) %9, i64 noundef %10, i64 noundef %11) local_unnamed_addr #26 {
  %13 = alloca %struct.bucle_rt_workspace, align 8
  tail call void @llvm.experimental.noalias.scope.decl(metadata !322)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !325)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !327)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !329)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !331)
  store ptr null, ptr %1, align 8, !tbaa !211, !alias.scope !322, !noalias !333
  store ptr null, ptr %2, align 8, !tbaa !211, !alias.scope !325, !noalias !336
  store ptr null, ptr %3, align 8, !tbaa !215, !alias.scope !327, !noalias !337
  store i64 0, ptr %4, align 8, !tbaa !31, !alias.scope !329, !noalias !338
  %14 = getelementptr inbounds i64, ptr %5, i64 %11
  %15 = load i64, ptr %14, align 8, !tbaa !31, !alias.scope !331, !noalias !339
  call void @llvm.lifetime.start.p0(ptr nonnull %13) #31, !noalias !340
  %16 = add i64 %11, 1
  %17 = icmp ult i64 %16, 2305843009213693952
  br i1 %17, label %18, label %.loopexit

18:                                               ; preds = %12
  %19 = shl nuw i64 %16, 3
  %20 = tail call i64 @llvm.umax.i64(i64 %19, i64 1)
  %21 = tail call ptr @malloc(i64 noundef %20) #35, !noalias !340
  %22 = icmp eq ptr %21, null
  br i1 %22, label %.loopexit, label %23

23:                                               ; preds = %18
  %24 = getelementptr inbounds nuw i8, ptr %13, i64 8
  store ptr %21, ptr %24, align 8, !tbaa !220, !noalias !340
  %25 = icmp ult i64 %15, 2305843009213693952
  br i1 %25, label %26, label %39

26:                                               ; preds = %23
  %27 = shl nuw i64 %15, 3
  %28 = tail call i64 @llvm.umax.i64(i64 %27, i64 1)
  %29 = tail call ptr @malloc(i64 noundef %28) #35, !noalias !340
  %30 = icmp eq ptr %29, null
  br i1 %30, label %39, label %31

31:                                               ; preds = %26
  %32 = getelementptr inbounds nuw i8, ptr %13, i64 24
  store ptr %29, ptr %32, align 8, !tbaa !220, !noalias !340
  %33 = icmp samesign ugt i64 %15, 1152921504606846975
  br i1 %33, label %39, label %34

34:                                               ; preds = %31
  %35 = shl nuw i64 %15, 4
  %36 = tail call i64 @llvm.umax.i64(i64 %35, i64 1)
  %37 = tail call ptr @malloc(i64 noundef %36) #35, !noalias !340
  %38 = icmp eq ptr %37, null
  br i1 %38, label %39, label %47

39:                                               ; preds = %34, %31, %26, %23
  %40 = phi i64 [ 2, %34 ], [ 1, %23 ], [ 1, %26 ], [ 2, %31 ]
  br label %41

41:                                               ; preds = %39, %41
  %42 = phi i64 [ 0, %39 ], [ %45, %41 ]
  %43 = getelementptr inbounds nuw %struct.bucle_rt_ws_block, ptr %24, i64 %42
  %44 = load ptr, ptr %43, align 8, !tbaa !220, !noalias !341
  tail call void @free(ptr noundef %44), !noalias !341
  %45 = add nuw nsw i64 %42, 1
  %46 = icmp eq i64 %45, %40
  br i1 %46, label %.loopexit, label %41, !llvm.loop !225

47:                                               ; preds = %34
  switch i64 %10, label %54 [
    i64 2, label %48
    i64 1, label %52
  ]

48:                                               ; preds = %47
  %49 = load double, ptr %9, align 8, !tbaa !101, !noalias !340
  %50 = getelementptr inbounds nuw i8, ptr %9, i64 8
  %51 = load double, ptr %50, align 8, !tbaa !101, !noalias !340
  br label %57

52:                                               ; preds = %47
  %53 = load double, ptr %9, align 8, !tbaa !101, !noalias !344
  br label %57

54:                                               ; preds = %47
  %55 = load i64, ptr %9, align 8, !tbaa !31, !noalias !344
  %56 = sitofp i64 %55 to double
  br label %57

57:                                               ; preds = %48, %52, %54
  %58 = phi double [ %56, %54 ], [ %49, %48 ], [ %53, %52 ]
  %59 = phi double [ 0.000000e+00, %54 ], [ %51, %48 ], [ 0.000000e+00, %52 ]
  %60 = icmp slt i64 %11, 0
  br i1 %60, label %62, label %61

61:                                               ; preds = %57
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(1) %21, ptr noundef nonnull align 8 dereferenceable(1) %5, i64 %19, i1 false), !tbaa !31, !noalias !339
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
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(1) %29, ptr noundef nonnull align 8 dereferenceable(1) %6, i64 %27, i1 false), !tbaa !31, !noalias !347
  %74 = insertelement <2 x double> poison, double %73, i64 0
  %75 = shufflevector <2 x double> %74, <2 x double> poison, <2 x i32> zeroinitializer
  %76 = insertelement <2 x double> poison, double %70, i64 0
  %77 = shufflevector <2 x double> %76, <2 x double> poison, <2 x i32> zeroinitializer
  br label %78

.loopexit6:                                       ; preds = %106, %62
  store ptr %21, ptr %1, align 8, !tbaa !211, !alias.scope !322, !noalias !333
  store ptr %29, ptr %2, align 8, !tbaa !211, !alias.scope !325, !noalias !336
  store ptr %37, ptr %3, align 8, !tbaa !215, !alias.scope !327, !noalias !337
  store i64 %15, ptr %4, align 8, !tbaa !31, !alias.scope !329, !noalias !338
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
  %83 = load double, ptr %82, align 8, !tbaa !101, !noalias !340
  %84 = load double, ptr %81, align 8, !tbaa !101, !noalias !340
  br label %92

85:                                               ; preds = %78
  %86 = getelementptr inbounds nuw double, ptr %7, i64 %79
  %87 = load double, ptr %86, align 8, !tbaa !101, !noalias !348
  br label %92

88:                                               ; preds = %78
  %89 = getelementptr inbounds nuw i64, ptr %7, i64 %79
  %90 = load i64, ptr %89, align 8, !tbaa !31, !noalias !348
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
  store <2 x double> %109, ptr %95, align 8, !tbaa !101, !noalias !340
  %110 = add nuw nsw i64 %79, 1
  %111 = icmp eq i64 %110, %15
  br i1 %111, label %.loopexit6, label %78, !llvm.loop !320

.loopexit:                                        ; preds = %41, %12, %18, %.loopexit6
  %112 = phi i32 [ 0, %.loopexit6 ], [ 1, %12 ], [ 1, %18 ], [ 1, %41 ]
  %113 = phi i64 [ -1, %.loopexit6 ], [ %11, %12 ], [ %11, %18 ], [ %11, %41 ]
  store i32 %112, ptr %0, align 8, !tbaa !17, !noalias !351
  %114 = getelementptr inbounds nuw i8, ptr %0, i64 8
  store i64 %113, ptr %114, align 8, !tbaa !31, !noalias !351
  call void @llvm.lifetime.end.p0(ptr nonnull %13) #31, !noalias !340
  ret void
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #6 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.142, ptr noundef nonnull @.str.118) #31
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.142, ptr noundef %0) #31
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.166)
  tail call void @exit(i32 noundef 1) #33
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #6 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.142, ptr noundef nonnull @.str.2.120) #31
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.142, ptr noundef %0) #31
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.142, ptr noundef nonnull @.str.3.121) #31
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.124, i64 noundef %1) #31
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.167)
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
define internal void @buchar_string_arc_destructor(ptr noundef readonly captures(none) %0) #24 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !352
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.129) #31
  unreachable

19:                                               ; preds = %bucle_arc_alloc.exit.i
  %20 = getelementptr i8, ptr %hdr.i.i, i64 24
  store i64 %1, ptr %20, align 8, !tbaa !355
  %21 = add i64 %1, 1
  %22 = icmp slt i64 %21, 0
  br i1 %22, label %23, label %24

23:                                               ; preds = %19
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.129, i64 noundef %21) #31
  unreachable

24:                                               ; preds = %19
  %25 = tail call i64 @llvm.umax.i64(i64 %21, i64 1)
  %26 = tail call ptr @malloc(i64 noundef %25) #35
  %27 = icmp eq ptr %26, null
  br i1 %27, label %28, label %buchar_string_alloc.exit

28:                                               ; preds = %24
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.129) #31
  unreachable

buchar_string_alloc.exit:                         ; preds = %24
  %29 = getelementptr i8, ptr %hdr.i.i, i64 32
  store ptr %26, ptr %29, align 8, !tbaa !352
  store i8 0, ptr %26, align 1, !tbaa !231
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %26, ptr align 1 %0, i64 %1, i1 false)
  %30 = getelementptr inbounds i8, ptr %26, i64 %1
  store i8 0, ptr %30, align 1, !tbaa !231
  store i64 %1, ptr %payload.i.i, align 8, !tbaa !356
  ret ptr %payload.i.i
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i64 0, 2) i64 @buchar_string_eq(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #29 {
  %3 = load i64, ptr %0, align 8, !tbaa !356
  %4 = load i64, ptr %1, align 8, !tbaa !356
  %5 = icmp eq i64 %3, %4
  br i1 %5, label %6, label %14

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %8 = load ptr, ptr %7, align 8, !tbaa !352
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %10 = load ptr, ptr %9, align 8, !tbaa !352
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
  %3 = load ptr, ptr %2, align 8, !tbaa !352
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.142, ptr noundef %3) #31
  ret void
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i64 0, 2) i64 @buchar_variant_eq(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #29 {
  %3 = load i64, ptr %0, align 8, !tbaa !357
  %4 = load i64, ptr %1, align 8, !tbaa !357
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
  %38 = load i64, ptr %34, align 8, !tbaa !356
  %39 = load i64, ptr %37, align 8, !tbaa !356
  %40 = icmp eq i64 %38, %39
  br i1 %40, label %41, label %buchar_string_eq.exit

41:                                               ; preds = %31
  %42 = getelementptr inbounds nuw i8, ptr %34, i64 16
  %43 = load ptr, ptr %42, align 8, !tbaa !352
  %44 = getelementptr inbounds nuw i8, ptr %37, i64 16
  %45 = load ptr, ptr %44, align 8, !tbaa !352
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
attributes #11 = { mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem0: none, target_mem1: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #12 = { mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #13 = { mustprogress nofree norecurse nosync nounwind willreturn memory(write, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #14 = { nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #15 = { mustprogress nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write) }
attributes #16 = { mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #17 = { mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #18 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #19 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #20 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #21 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #22 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #23 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: read) "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #24 = { mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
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
!92 = !{!93, !28, i64 8}
!93 = !{!"BucharDynArray", !29, i64 0, !28, i64 8, !30, i64 16, !30, i64 24, !30, i64 32, !29, i64 40}
!94 = !{!93, !29, i64 0}
!95 = !{!93, !30, i64 32}
!96 = !{!97}
!97 = distinct !{!97, !98, !"buchar_linalg_spmv_c128: argument 0"}
!98 = distinct !{!98, !"buchar_linalg_spmv_c128"}
!99 = !{!100}
!100 = distinct !{!100, !98, !"buchar_linalg_spmv_c128: argument 1"}
!101 = !{!102, !102, i64 0}
!102 = !{!"double", !19, i64 0}
!103 = !{!97, !100}
!104 = distinct !{!104, !37}
!105 = !{!106, !97, !100}
!106 = distinct !{!106, !107, !"buchar_linalg_load_number: argument 0"}
!107 = distinct !{!107, !"buchar_linalg_load_number"}
!108 = distinct !{!108, !37}
!109 = !{!110}
!110 = distinct !{!110, !111, !"buchar_linalg_spmv_c128: argument 0"}
!111 = distinct !{!111, !"buchar_linalg_spmv_c128"}
!112 = !{!113}
!113 = distinct !{!113, !111, !"buchar_linalg_spmv_c128: argument 1"}
!114 = !{!110, !113}
!115 = !{!116, !110, !113}
!116 = distinct !{!116, !117, !"buchar_linalg_load_number: argument 0"}
!117 = distinct !{!117, !"buchar_linalg_load_number"}
!118 = !{!35, !30, i64 48}
!119 = !{!35, !30, i64 24}
!120 = !{!35, !30, i64 32}
!121 = distinct !{!121, !37}
!122 = !{!123}
!123 = distinct !{!123, !124, !"buchar_linalg_spmv_c128: argument 0"}
!124 = distinct !{!124, !"buchar_linalg_spmv_c128"}
!125 = !{!126}
!126 = distinct !{!126, !124, !"buchar_linalg_spmv_c128: argument 1"}
!127 = !{!123, !126}
!128 = !{!129, !123, !126}
!129 = distinct !{!129, !130, !"buchar_linalg_load_number: argument 0"}
!130 = distinct !{!130, !"buchar_linalg_load_number"}
!131 = distinct !{!131, !37, !132, !133}
!132 = !{!"llvm.loop.isvectorized", i32 1}
!133 = !{!"llvm.loop.unroll.runtime.disable"}
!134 = distinct !{!134, !37, !133, !132}
!135 = !{!136}
!136 = distinct !{!136, !137, !"buchar_linalg_spmvt_c128: argument 0"}
!137 = distinct !{!137, !"buchar_linalg_spmvt_c128"}
!138 = !{!139}
!139 = distinct !{!139, !137, !"buchar_linalg_spmvt_c128: argument 1"}
!140 = !{!136, !139}
!141 = distinct !{!141, !37}
!142 = distinct !{!142, !37}
!143 = !{!144, !136, !139}
!144 = distinct !{!144, !145, !"buchar_linalg_load_number: argument 0"}
!145 = distinct !{!145, !"buchar_linalg_load_number"}
!146 = distinct !{!146, !37}
!147 = distinct !{!147, !37}
!148 = !{!93, !29, i64 40}
!149 = !{!93, !30, i64 24}
!150 = !{!93, !30, i64 16}
!151 = distinct !{!151, !37}
!152 = distinct !{!152, !39}
!153 = !{!27, !30, i64 24}
!154 = !{!27, !30, i64 48}
!155 = !{!27, !30, i64 40}
!156 = distinct !{!156, !37}
!157 = distinct !{!157, !39}
!158 = distinct !{!158, !37}
!159 = !{!160}
!160 = distinct !{!160, !161, !"value_at: argument 0"}
!161 = distinct !{!161, !"value_at"}
!162 = distinct !{!162, !37}
!163 = distinct !{!163, !37}
!164 = !{!165}
!165 = distinct !{!165, !166, !"value_at: argument 0"}
!166 = distinct !{!166, !"value_at"}
!167 = !{!168}
!168 = distinct !{!168, !169, !"value_at: argument 0"}
!169 = distinct !{!169, !"value_at"}
!170 = distinct !{!170, !37}
!171 = distinct !{!171, !37}
!172 = !{!173}
!173 = distinct !{!173, !174, !"value_at: argument 0"}
!174 = distinct !{!174, !"value_at"}
!175 = !{!176}
!176 = distinct !{!176, !177, !"value_at: argument 0"}
!177 = distinct !{!177, !"value_at"}
!178 = distinct !{!178, !37}
!179 = !{!180}
!180 = distinct !{!180, !181, !"value_at: argument 0"}
!181 = distinct !{!181, !"value_at"}
!182 = distinct !{!182, !37}
!183 = !{!184}
!184 = distinct !{!184, !185, !"buchar_linalg_load_number: argument 0"}
!185 = distinct !{!185, !"buchar_linalg_load_number"}
!186 = !{!187}
!187 = distinct !{!187, !188, !"buchar_linalg_load_number: argument 0"}
!188 = distinct !{!188, !"buchar_linalg_load_number"}
!189 = distinct !{!189, !39}
!190 = !{!191}
!191 = distinct !{!191, !192, !"buchar_linalg_load_number: argument 0"}
!192 = distinct !{!192, !"buchar_linalg_load_number"}
!193 = !{!194}
!194 = distinct !{!194, !195, !"buchar_linalg_load_number: argument 0"}
!195 = distinct !{!195, !"buchar_linalg_load_number"}
!196 = !{!197}
!197 = distinct !{!197, !198, !"sparse_transpose_impl: argument 0"}
!198 = distinct !{!198, !"sparse_transpose_impl"}
!199 = !{!200}
!200 = distinct !{!200, !198, !"sparse_transpose_impl: argument 1"}
!201 = !{!202}
!202 = distinct !{!202, !198, !"sparse_transpose_impl: argument 2"}
!203 = !{!204}
!204 = distinct !{!204, !198, !"sparse_transpose_impl: argument 3"}
!205 = !{!206}
!206 = distinct !{!206, !198, !"sparse_transpose_impl: argument 4"}
!207 = !{!208}
!208 = distinct !{!208, !198, !"sparse_transpose_impl: argument 5"}
!209 = !{!210}
!210 = distinct !{!210, !198, !"sparse_transpose_impl: argument 6"}
!211 = !{!28, !28, i64 0}
!212 = !{!197, !202, !204, !206, !208, !210, !213}
!213 = distinct !{!213, !198, !"sparse_transpose_impl: argument 7"}
!214 = !{!197, !200, !204, !206, !208, !210, !213}
!215 = !{!29, !29, i64 0}
!216 = !{!197, !200, !202, !206, !208, !210, !213}
!217 = !{!197, !200, !202, !204, !208, !210, !213}
!218 = !{!197, !200, !202, !204, !206, !210, !213}
!219 = !{!197, !200, !202, !204, !206, !208, !210, !213}
!220 = !{!221, !29, i64 0}
!221 = !{!"", !29, i64 0, !18, i64 8}
!222 = !{!223, !197, !200, !202, !204, !206, !208, !210, !213}
!223 = distinct !{!223, !224, !"bucle_rt_ws_abort: argument 0"}
!224 = distinct !{!224, !"bucle_rt_ws_abort"}
!225 = distinct !{!225, !37}
!226 = !{!197, !200, !202, !204, !206, !208, !213}
!227 = distinct !{!227, !39}
!228 = distinct !{!228, !37}
!229 = distinct !{!229, !39}
!230 = distinct !{!230, !37}
!231 = !{!19, !19, i64 0}
!232 = !{!197, !200, !202, !204, !206, !208, !210}
!233 = distinct !{!233, !37}
!234 = distinct !{!234, !37}
!235 = !{!200, !202, !204, !206, !208, !210, !213}
!236 = !{!237, !102, i64 8}
!237 = !{!"BucharLinalgComplex", !102, i64 0, !102, i64 8}
!238 = distinct !{!238, !37, !132, !133}
!239 = !{!"branch_weights", i32 4, i32 12}
!240 = distinct !{!240, !37, !132, !133}
!241 = distinct !{!241, !37, !133, !132}
!242 = !{!243}
!243 = distinct !{!243, !244, !"bucle_rt_ws_abort: argument 0"}
!244 = distinct !{!244, !"bucle_rt_ws_abort"}
!245 = distinct !{!245, !37}
!246 = !{!247}
!247 = distinct !{!247, !248, !"buchar_linalg_load_number: argument 0"}
!248 = distinct !{!248, !"buchar_linalg_load_number"}
!249 = !{!250}
!250 = distinct !{!250, !251, !"buchar_linalg_load_number: argument 0"}
!251 = distinct !{!251, !"buchar_linalg_load_number"}
!252 = !{!253}
!253 = distinct !{!253, !254, !"buchar_linalg_load_number: argument 0"}
!254 = distinct !{!254, !"buchar_linalg_load_number"}
!255 = !{!256}
!256 = distinct !{!256, !257, !"buchar_linalg_load_number: argument 0"}
!257 = distinct !{!257, !"buchar_linalg_load_number"}
!258 = !{!259}
!259 = distinct !{!259, !260, !"buchar_linalg_load_number: argument 0"}
!260 = distinct !{!260, !"buchar_linalg_load_number"}
!261 = distinct !{!261, !37}
!262 = !{!263}
!263 = distinct !{!263, !264, !"buchar_linalg_load_number: argument 0"}
!264 = distinct !{!264, !"buchar_linalg_load_number"}
!265 = distinct !{!265, !37}
!266 = distinct !{!266, !37}
!267 = !{!268}
!268 = distinct !{!268, !269, !"bucle_rt_ws_abort: argument 0"}
!269 = distinct !{!269, !"bucle_rt_ws_abort"}
!270 = distinct !{!270, !37}
!271 = distinct !{!271, !39}
!272 = distinct !{!272, !37}
!273 = distinct !{!273, !37}
!274 = !{!275}
!275 = distinct !{!275, !276, !"bucle_rt_ws_abort: argument 0"}
!276 = distinct !{!276, !"bucle_rt_ws_abort"}
!277 = distinct !{!277, !37}
!278 = distinct !{!278, !37}
!279 = !{!280}
!280 = distinct !{!280, !281, !"buchar_linalg_load_number: argument 0"}
!281 = distinct !{!281, !"buchar_linalg_load_number"}
!282 = distinct !{!282, !37}
!283 = !{!284}
!284 = distinct !{!284, !285, !"buchar_linalg_load_number: argument 0"}
!285 = distinct !{!285, !"buchar_linalg_load_number"}
!286 = distinct !{!286, !37}
!287 = !{i64 0, i64 8, !101, i64 8, i64 8, !101}
!288 = distinct !{!288, !39}
!289 = distinct !{!289, !37}
!290 = distinct !{!290, !37}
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
!313 = !{!314, !303, !292, !295, !297, !299, !301, !304}
!314 = distinct !{!314, !315, !"buchar_linalg_load_number: argument 0"}
!315 = distinct !{!315, !"buchar_linalg_load_number"}
!316 = !{!317, !303, !292, !295, !297, !299, !301, !304}
!317 = distinct !{!317, !318, !"buchar_linalg_load_number: argument 0"}
!318 = distinct !{!318, !"buchar_linalg_load_number"}
!319 = !{!303, !292, !295, !297, !299, !301}
!320 = distinct !{!320, !37}
!321 = !{!292, !295, !297, !299, !301, !304}
!322 = !{!323}
!323 = distinct !{!323, !324, !"buchar_linalg_sparse_scalar_c128: argument 1"}
!324 = distinct !{!324, !"buchar_linalg_sparse_scalar_c128"}
!325 = !{!326}
!326 = distinct !{!326, !324, !"buchar_linalg_sparse_scalar_c128: argument 2"}
!327 = !{!328}
!328 = distinct !{!328, !324, !"buchar_linalg_sparse_scalar_c128: argument 3"}
!329 = !{!330}
!330 = distinct !{!330, !324, !"buchar_linalg_sparse_scalar_c128: argument 4"}
!331 = !{!332}
!332 = distinct !{!332, !324, !"buchar_linalg_sparse_scalar_c128: argument 5"}
!333 = !{!334, !326, !328, !330, !332, !335}
!334 = distinct !{!334, !324, !"buchar_linalg_sparse_scalar_c128: argument 0"}
!335 = distinct !{!335, !324, !"buchar_linalg_sparse_scalar_c128: argument 6"}
!336 = !{!334, !323, !328, !330, !332, !335}
!337 = !{!334, !323, !326, !330, !332, !335}
!338 = !{!334, !323, !326, !328, !332, !335}
!339 = !{!334, !323, !326, !328, !330, !335}
!340 = !{!334, !323, !326, !328, !330, !332, !335}
!341 = !{!342, !334, !323, !326, !328, !330, !332, !335}
!342 = distinct !{!342, !343, !"bucle_rt_ws_abort: argument 0"}
!343 = distinct !{!343, !"bucle_rt_ws_abort"}
!344 = !{!345, !334, !323, !326, !328, !330, !332, !335}
!345 = distinct !{!345, !346, !"buchar_linalg_load_number: argument 0"}
!346 = distinct !{!346, !"buchar_linalg_load_number"}
!347 = !{!334, !323, !326, !328, !330, !332}
!348 = !{!349, !334, !323, !326, !328, !330, !332, !335}
!349 = distinct !{!349, !350, !"buchar_linalg_load_number: argument 0"}
!350 = distinct !{!350, !"buchar_linalg_load_number"}
!351 = !{!323, !326, !328, !330, !332, !335}
!352 = !{!353, !354, i64 16}
!353 = !{!"BucleString", !30, i64 0, !30, i64 8, !354, i64 16}
!354 = !{!"p1 omnipotent char", !29, i64 0}
!355 = !{!353, !30, i64 8}
!356 = !{!353, !30, i64 0}
!357 = !{!358, !30, i64 0}
!358 = !{!"BucharVariant", !30, i64 0, !19, i64 8}
