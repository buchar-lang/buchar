; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }
%struct.bucle_rt_workspace = type { i32, i32, [16 x %struct.bucle_rt_ws_block] }
%struct.bucle_rt_ws_block = type { ptr, i32 }

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@complex_build = local_unnamed_addr global ptr null
@complex_matrix = local_unnamed_addr global ptr null
@integer_build = local_unnamed_addr global ptr null
@integer_matrix = local_unnamed_addr global ptr null
@integer_vector = local_unnamed_addr global ptr null
@complex_vector = local_unnamed_addr global ptr null
@complex_product = local_unnamed_addr global ptr null
@mixed_product = local_unnamed_addr global ptr null
@added = local_unnamed_addr global ptr null
@subtracted = local_unnamed_addr global ptr null
@multiplied = local_unnamed_addr global ptr null
@scaled = local_unnamed_addr global ptr null
@divided = local_unnamed_addr global ptr null
@transposed = local_unnamed_addr global ptr null
@adjointed = local_unnamed_addr global ptr null
@product_into = local_unnamed_addr global ptr null
@transpose_into = local_unnamed_addr global ptr null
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
@.str.3.49 = private unnamed_addr constant [16 x i8] c"dynarray index \00", align 1
@.str.4.50 = private unnamed_addr constant [19 x i8] c" out of range [0, \00", align 1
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
@.str.6.135 = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat
@.bucle_arc_site = private unnamed_addr constant [18 x i8] c"ARC type registry\00", align 1
@str = private unnamed_addr constant [42 x i8] c"' source and destination must not overlap\00", align 1
@str.153 = private unnamed_addr constant [15 x i8] c"] out of range\00", align 1
@str.154 = private unnamed_addr constant [61 x i8] c"]: no stored entry there; a finalised matrix cannot gain one\00", align 1
@str.155 = private unnamed_addr constant [52 x i8] c"sparse coordinate outside the declared matrix shape\00", align 1
@str.156 = private unnamed_addr constant [2 x i8] c")\00", align 1
@str.157 = private unnamed_addr constant [2 x i8] c"'\00", align 1
@str.158 = private unnamed_addr constant [10 x i8] c" elements\00", align 1

define noundef i64 @main() local_unnamed_addr {
entry:
  store ptr null, ptr @complex_build, align 8
  %0 = alloca [2 x i64], align 8
  %1 = alloca { double, double }, align 8
  %2 = alloca [2 x i64], align 8
  %3 = alloca { double, double }, align 8
  %4 = alloca [2 x i64], align 8
  %5 = alloca { double, double }, align 8
  store ptr null, ptr @complex_matrix, align 8
  store ptr null, ptr @integer_build, align 8
  %6 = alloca [2 x i64], align 8
  %7 = alloca i64, align 8
  %8 = alloca [2 x i64], align 8
  %9 = alloca i64, align 8
  %10 = alloca [2 x i64], align 8
  %11 = alloca i64, align 8
  store ptr null, ptr @integer_matrix, align 8
  store ptr null, ptr @integer_vector, align 8
  store ptr null, ptr @complex_vector, align 8
  store ptr null, ptr @complex_product, align 8
  store ptr null, ptr @mixed_product, align 8
  store ptr null, ptr @added, align 8
  %12 = alloca { i32, i64 }, align 8
  %13 = alloca ptr, align 8
  %14 = alloca ptr, align 8
  %15 = alloca ptr, align 8
  %16 = alloca i64, align 8
  store ptr null, ptr @subtracted, align 8
  %17 = alloca { i32, i64 }, align 8
  %18 = alloca ptr, align 8
  %19 = alloca ptr, align 8
  %20 = alloca ptr, align 8
  %21 = alloca i64, align 8
  store ptr null, ptr @multiplied, align 8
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
  store ptr null, ptr @scaled, align 8
  %34 = alloca { i32, i64 }, align 8
  %35 = alloca ptr, align 8
  %36 = alloca ptr, align 8
  %37 = alloca ptr, align 8
  %38 = alloca i64, align 8
  store ptr null, ptr @divided, align 8
  %39 = alloca { i32, i64 }, align 8
  %40 = alloca ptr, align 8
  %41 = alloca ptr, align 8
  %42 = alloca ptr, align 8
  %43 = alloca i64, align 8
  %44 = alloca { double, double }, align 8
  %45 = alloca { double, double }, align 8
  %46 = alloca { double, double }, align 8
  %47 = alloca { double, double }, align 8
  store ptr null, ptr @transposed, align 8
  %48 = alloca { i32, i64 }, align 8
  %49 = alloca ptr, align 8
  %50 = alloca ptr, align 8
  %51 = alloca ptr, align 8
  %52 = alloca i64, align 8
  store ptr null, ptr @adjointed, align 8
  %53 = alloca { i32, i64 }, align 8
  %54 = alloca ptr, align 8
  %55 = alloca ptr, align 8
  %56 = alloca ptr, align 8
  %57 = alloca i64, align 8
  %58 = alloca { double, double }, align 8
  %59 = alloca { double, double }, align 8
  store ptr null, ptr @product_into, align 8
  store ptr null, ptr @transpose_into, align 8
  %60 = tail call ptr @buchar_sparsearray_new(i64 2, i64 16)
  %61 = getelementptr inbounds nuw i8, ptr %60, i64 16
  %62 = load ptr, ptr %61, align 8, !tbaa !26
  store i64 2, ptr %62, align 8, !tbaa !31
  %63 = getelementptr inbounds nuw i8, ptr %62, i64 8
  store i64 2, ptr %63, align 8, !tbaa !31
  store ptr %60, ptr @complex_build, align 8
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %0, i8 0, i64 16, i1 false)
  store double 1.000000e+00, ptr %1, align 8
  %.fca.1.insert14.fca.1.gep = getelementptr inbounds nuw i8, ptr %1, i64 8
  store double 1.000000e+00, ptr %.fca.1.insert14.fca.1.gep, align 8
  call void @buchar_sparsearray_add(ptr nonnull %60, ptr nonnull %0, ptr nonnull %1)
  %64 = load ptr, ptr @complex_build, align 8
  store i64 0, ptr %2, align 8
  %65 = getelementptr inbounds nuw i8, ptr %2, i64 8
  store i64 1, ptr %65, align 8
  store double 3.000000e+00, ptr %3, align 8
  %.fca.1.insert10.fca.1.gep = getelementptr inbounds nuw i8, ptr %3, i64 8
  store double 2.000000e+00, ptr %.fca.1.insert10.fca.1.gep, align 8
  call void @buchar_sparsearray_add(ptr %64, ptr nonnull %2, ptr nonnull %3)
  %66 = load ptr, ptr @complex_build, align 8
  store i64 1, ptr %4, align 8
  %67 = getelementptr inbounds nuw i8, ptr %4, i64 8
  store i64 1, ptr %67, align 8
  store double 2.000000e+00, ptr %5, align 8
  %.fca.1.insert6.fca.1.gep = getelementptr inbounds nuw i8, ptr %5, i64 8
  store double -1.000000e+00, ptr %.fca.1.insert6.fca.1.gep, align 8
  call void @buchar_sparsearray_add(ptr %66, ptr nonnull %4, ptr nonnull %5)
  %68 = load ptr, ptr @complex_build, align 8
  %69 = tail call ptr @buchar_sparsematrix_finalize(ptr %68, i64 2, i64 2, i64 2, i64 2)
  store ptr %69, ptr @complex_matrix, align 8
  %70 = tail call ptr @buchar_sparsearray_new(i64 2, i64 8)
  %71 = getelementptr inbounds nuw i8, ptr %70, i64 16
  %72 = load ptr, ptr %71, align 8, !tbaa !26
  store i64 2, ptr %72, align 8, !tbaa !31
  %73 = getelementptr inbounds nuw i8, ptr %72, i64 8
  store i64 2, ptr %73, align 8, !tbaa !31
  store ptr %70, ptr @integer_build, align 8
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %6, i8 0, i64 16, i1 false)
  store i64 3, ptr %7, align 8
  call void @buchar_sparsearray_add(ptr nonnull %70, ptr nonnull %6, ptr nonnull %7)
  %74 = load ptr, ptr @integer_build, align 8
  store i64 0, ptr %8, align 8
  %75 = getelementptr inbounds nuw i8, ptr %8, i64 8
  store i64 1, ptr %75, align 8
  store i64 4, ptr %9, align 8
  call void @buchar_sparsearray_add(ptr %74, ptr nonnull %8, ptr nonnull %9)
  %76 = load ptr, ptr @integer_build, align 8
  store i64 1, ptr %10, align 8
  %77 = getelementptr inbounds nuw i8, ptr %10, i64 8
  store i64 0, ptr %77, align 8
  store i64 5, ptr %11, align 8
  call void @buchar_sparsearray_add(ptr %76, ptr nonnull %10, ptr nonnull %11)
  %78 = load ptr, ptr @integer_build, align 8
  %79 = tail call ptr @buchar_sparsematrix_finalize(ptr %78, i64 2, i64 2, i64 0, i64 0)
  store ptr %79, ptr @integer_matrix, align 8
  %80 = tail call ptr @buchar_dynarray_new(i64 1, i64 8)
  %81 = getelementptr inbounds nuw i8, ptr %80, i64 8
  %82 = load ptr, ptr %81, align 8, !tbaa !32
  store i64 2, ptr %82, align 8, !tbaa !31
  tail call void @buchar_dynarray_commit(ptr nonnull %80)
  %83 = load ptr, ptr %80, align 8, !tbaa !34
  %84 = getelementptr inbounds nuw i8, ptr %80, i64 32
  store i64 2, ptr %83, align 4
  %85 = load ptr, ptr %80, align 8, !tbaa !34
  %86 = load i64, ptr %84, align 8, !tbaa !35
  %87 = getelementptr inbounds i8, ptr %85, i64 %86
  store i64 3, ptr %87, align 4
  store ptr %80, ptr @integer_vector, align 8
  %88 = tail call ptr @buchar_dynarray_new(i64 1, i64 16)
  %89 = getelementptr inbounds nuw i8, ptr %88, i64 8
  %90 = load ptr, ptr %89, align 8, !tbaa !32
  store i64 2, ptr %90, align 8, !tbaa !31
  tail call void @buchar_dynarray_commit(ptr nonnull %88)
  %91 = load ptr, ptr %88, align 8, !tbaa !34
  %92 = getelementptr inbounds nuw i8, ptr %88, i64 32
  store double 1.000000e+00, ptr %91, align 8
  %.repack118 = getelementptr inbounds nuw i8, ptr %91, i64 8
  store double 1.000000e+00, ptr %.repack118, align 8
  %93 = load ptr, ptr %88, align 8, !tbaa !34
  %94 = load i64, ptr %92, align 8, !tbaa !35
  %95 = getelementptr inbounds i8, ptr %93, i64 %94
  store double 2.000000e+00, ptr %95, align 8
  %.repack119 = getelementptr inbounds nuw i8, ptr %95, i64 8
  store double 0.000000e+00, ptr %.repack119, align 8
  store ptr %88, ptr @complex_vector, align 8
  %96 = load ptr, ptr @complex_matrix, align 8
  %97 = load ptr, ptr @integer_vector, align 8
  %98 = getelementptr inbounds nuw i8, ptr %96, i64 32
  %99 = load i64, ptr %98, align 4
  %100 = getelementptr inbounds nuw i8, ptr %97, i64 8
  %101 = load ptr, ptr %100, align 8, !tbaa !32
  %102 = load i64, ptr %101, align 8, !tbaa !31
  %.not = icmp eq i64 %102, %99
  br i1 %.not, label %linalg.extent.ok1, label %linalg.extent.err0

linalg.extent.err0:                               ; preds = %entry
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.524, ptr nonnull @.str.lit.203, i64 %99, i64 %102)
  unreachable

linalg.extent.ok1:                                ; preds = %entry
  %103 = getelementptr inbounds nuw i8, ptr %96, i64 24
  %104 = load i64, ptr %103, align 4
  %105 = tail call ptr @buchar_dynarray_new(i64 1, i64 16)
  %106 = getelementptr inbounds nuw i8, ptr %105, i64 8
  %107 = load ptr, ptr %106, align 8, !tbaa !32
  store i64 %104, ptr %107, align 8, !tbaa !31
  tail call void @buchar_dynarray_commit(ptr nonnull %105)
  %108 = load ptr, ptr %105, align 8, !tbaa !34
  %109 = load ptr, ptr %96, align 8
  %110 = getelementptr inbounds nuw i8, ptr %96, i64 8
  %111 = load ptr, ptr %110, align 8
  %112 = getelementptr inbounds nuw i8, ptr %96, i64 16
  %113 = load ptr, ptr %112, align 8
  %114 = load ptr, ptr %97, align 8, !tbaa !34
  tail call void @llvm.experimental.noalias.scope.decl(metadata !36)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !39)
  %115 = icmp sgt i64 %104, 0
  br i1 %115, label %116, label %buchar_linalg_spmv_c128.exit

116:                                              ; preds = %linalg.extent.ok1
  %117 = load i64, ptr %109, align 8, !tbaa !31, !alias.scope !36, !noalias !39
  br label %118

118:                                              ; preds = %.loopexit.i, %116
  %119 = phi i64 [ %123, %.loopexit.i ], [ %117, %116 ]
  %120 = phi i64 [ %121, %.loopexit.i ], [ 0, %116 ]
  %121 = add nuw nsw i64 %120, 1
  %122 = getelementptr inbounds nuw i64, ptr %109, i64 %121
  %123 = load i64, ptr %122, align 8, !tbaa !31, !alias.scope !36, !noalias !39
  %124 = icmp slt i64 %119, %123
  br i1 %124, label %.preheader.i, label %.loopexit.i

.loopexit.i:                                      ; preds = %.preheader.i, %118
  %125 = phi <2 x double> [ zeroinitializer, %118 ], [ %145, %.preheader.i ]
  %126 = getelementptr inbounds nuw { double, double }, ptr %108, i64 %120
  store <2 x double> %125, ptr %126, align 8, !tbaa !41, !noalias !43
  %127 = icmp eq i64 %121, %104
  br i1 %127, label %buchar_linalg_spmv_c128.exit, label %118, !llvm.loop !44

.preheader.i:                                     ; preds = %118, %.preheader.i
  %128 = phi i64 [ %146, %.preheader.i ], [ %119, %118 ]
  %129 = phi <2 x double> [ %145, %.preheader.i ], [ zeroinitializer, %118 ]
  %130 = getelementptr inbounds { double, double }, ptr %113, i64 %128
  %131 = load <2 x double>, ptr %130, align 8, !tbaa !41, !noalias !43
  %132 = getelementptr inbounds i64, ptr %111, i64 %128
  %133 = load i64, ptr %132, align 8, !tbaa !31, !alias.scope !39, !noalias !36
  %134 = getelementptr inbounds i64, ptr %114, i64 %133
  %135 = load i64, ptr %134, align 8, !tbaa !31, !noalias !46
  %136 = sitofp i64 %135 to double
  %137 = insertelement <2 x double> poison, double %136, i64 0
  %138 = shufflevector <2 x double> %137, <2 x double> poison, <2 x i32> zeroinitializer
  %139 = fmul <2 x double> %131, %138
  %140 = fmul <2 x double> %131, zeroinitializer
  %141 = shufflevector <2 x double> %140, <2 x double> poison, <2 x i32> <i32 1, i32 0>
  %142 = fsub <2 x double> %139, %141
  %143 = fadd <2 x double> %141, %139
  %144 = shufflevector <2 x double> %142, <2 x double> %143, <2 x i32> <i32 0, i32 3>
  %145 = fadd <2 x double> %129, %144
  %146 = add nsw i64 %128, 1
  %147 = icmp eq i64 %146, %123
  br i1 %147, label %.loopexit.i, label %.preheader.i, !llvm.loop !49

buchar_linalg_spmv_c128.exit:                     ; preds = %.loopexit.i, %linalg.extent.ok1
  store ptr %105, ptr @complex_product, align 8
  %148 = load ptr, ptr @integer_matrix, align 8
  %149 = load ptr, ptr @complex_vector, align 8
  %150 = getelementptr inbounds nuw i8, ptr %148, i64 32
  %151 = load i64, ptr %150, align 4
  %152 = getelementptr inbounds nuw i8, ptr %149, i64 8
  %153 = load ptr, ptr %152, align 8, !tbaa !32
  %154 = load i64, ptr %153, align 8, !tbaa !31
  %.not120 = icmp eq i64 %154, %151
  br i1 %.not120, label %linalg.extent.ok3, label %linalg.extent.err2

linalg.extent.err2:                               ; preds = %buchar_linalg_spmv_c128.exit
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.524, ptr nonnull @.str.lit.203, i64 %151, i64 %154)
  unreachable

linalg.extent.ok3:                                ; preds = %buchar_linalg_spmv_c128.exit
  %155 = getelementptr inbounds nuw i8, ptr %148, i64 24
  %156 = load i64, ptr %155, align 4
  %157 = tail call ptr @buchar_dynarray_new(i64 1, i64 16)
  %158 = getelementptr inbounds nuw i8, ptr %157, i64 8
  %159 = load ptr, ptr %158, align 8, !tbaa !32
  store i64 %156, ptr %159, align 8, !tbaa !31
  tail call void @buchar_dynarray_commit(ptr nonnull %157)
  %160 = load ptr, ptr %157, align 8, !tbaa !34
  %161 = load ptr, ptr %148, align 8
  %162 = getelementptr inbounds nuw i8, ptr %148, i64 8
  %163 = load ptr, ptr %162, align 8
  %164 = getelementptr inbounds nuw i8, ptr %148, i64 16
  %165 = load ptr, ptr %164, align 8
  %166 = load ptr, ptr %149, align 8, !tbaa !34
  tail call void @llvm.experimental.noalias.scope.decl(metadata !50)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !53)
  %167 = icmp sgt i64 %156, 0
  br i1 %167, label %168, label %buchar_linalg_spmv_c128.exit228

168:                                              ; preds = %linalg.extent.ok3
  %169 = load i64, ptr %161, align 8, !tbaa !31, !alias.scope !50, !noalias !53
  br label %170

170:                                              ; preds = %.loopexit.i226, %168
  %171 = phi i64 [ %175, %.loopexit.i226 ], [ %169, %168 ]
  %172 = phi i64 [ %173, %.loopexit.i226 ], [ 0, %168 ]
  %173 = add nuw nsw i64 %172, 1
  %174 = getelementptr inbounds nuw i64, ptr %161, i64 %173
  %175 = load i64, ptr %174, align 8, !tbaa !31, !alias.scope !50, !noalias !53
  %176 = icmp slt i64 %171, %175
  br i1 %176, label %.preheader.i227, label %.loopexit.i226

.loopexit.i226:                                   ; preds = %.preheader.i227, %170
  %177 = phi <2 x double> [ zeroinitializer, %170 ], [ %202, %.preheader.i227 ]
  %178 = getelementptr inbounds nuw { double, double }, ptr %160, i64 %172
  store <2 x double> %177, ptr %178, align 8, !tbaa !41, !noalias !55
  %179 = icmp eq i64 %173, %156
  br i1 %179, label %buchar_linalg_spmv_c128.exit228, label %170, !llvm.loop !44

.preheader.i227:                                  ; preds = %170, %.preheader.i227
  %180 = phi i64 [ %203, %.preheader.i227 ], [ %171, %170 ]
  %181 = phi <2 x double> [ %202, %.preheader.i227 ], [ zeroinitializer, %170 ]
  %182 = getelementptr inbounds i64, ptr %165, i64 %180
  %183 = load i64, ptr %182, align 8, !tbaa !31, !noalias !56
  %184 = sitofp i64 %183 to double
  %185 = insertelement <2 x double> <double poison, double 0.000000e+00>, double %184, i64 0
  %186 = getelementptr inbounds i64, ptr %163, i64 %180
  %187 = load i64, ptr %186, align 8, !tbaa !31, !alias.scope !53, !noalias !50
  %188 = getelementptr inbounds { double, double }, ptr %166, i64 %187
  %189 = load double, ptr %188, align 8, !tbaa !41, !noalias !55
  %190 = getelementptr inbounds nuw i8, ptr %188, i64 8
  %191 = load double, ptr %190, align 8, !tbaa !41, !noalias !55
  %192 = insertelement <2 x double> poison, double %189, i64 0
  %193 = shufflevector <2 x double> %192, <2 x double> poison, <2 x i32> zeroinitializer
  %194 = fmul <2 x double> %185, %193
  %195 = insertelement <2 x double> poison, double %191, i64 0
  %196 = shufflevector <2 x double> %185, <2 x double> poison, <2 x i32> <i32 1, i32 0>
  %197 = shufflevector <2 x double> %195, <2 x double> poison, <2 x i32> zeroinitializer
  %198 = fmul <2 x double> %196, %197
  %199 = fsub <2 x double> %194, %198
  %200 = fadd <2 x double> %194, %198
  %201 = shufflevector <2 x double> %199, <2 x double> %200, <2 x i32> <i32 0, i32 3>
  %202 = fadd <2 x double> %181, %201
  %203 = add nsw i64 %180, 1
  %204 = icmp eq i64 %203, %175
  br i1 %204, label %.loopexit.i226, label %.preheader.i227, !llvm.loop !49

buchar_linalg_spmv_c128.exit228:                  ; preds = %.loopexit.i226, %linalg.extent.ok3
  store ptr %157, ptr @mixed_product, align 8
  %205 = load ptr, ptr @complex_product, align 8
  %206 = getelementptr inbounds nuw i8, ptr %205, i64 8
  %207 = load ptr, ptr %206, align 8, !tbaa !32
  %208 = load i64, ptr %207, align 8, !tbaa !31
  %209 = icmp sgt i64 %208, 0
  br i1 %209, label %buchar_dynarray_addr1.exit, label %210

210:                                              ; preds = %buchar_linalg_spmv_c128.exit228
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 0, i64 noundef %208)
  unreachable

buchar_dynarray_addr1.exit:                       ; preds = %buchar_linalg_spmv_c128.exit228
  %211 = load ptr, ptr %205, align 8, !tbaa !34
  %.unpack = load double, ptr %211, align 8
  %.elt121 = getelementptr inbounds nuw i8, ptr %211, i64 8
  %.unpack122 = load double, ptr %.elt121, align 8
  %212 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack) #29
  %213 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack122) #29
  %putchar.i = tail call i32 @putchar(i32 105)
  %putchar.i229 = tail call i32 @putchar(i32 10)
  %214 = load ptr, ptr @complex_product, align 8
  %215 = getelementptr inbounds nuw i8, ptr %214, i64 8
  %216 = load ptr, ptr %215, align 8, !tbaa !32
  %217 = load i64, ptr %216, align 8, !tbaa !31
  %218 = icmp sgt i64 %217, 1
  br i1 %218, label %buchar_dynarray_addr1.exit230, label %219

219:                                              ; preds = %buchar_dynarray_addr1.exit
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 1, i64 noundef %217)
  unreachable

buchar_dynarray_addr1.exit230:                    ; preds = %buchar_dynarray_addr1.exit
  %220 = load ptr, ptr %214, align 8, !tbaa !34
  %221 = getelementptr inbounds nuw i8, ptr %214, i64 32
  %222 = load i64, ptr %221, align 8, !tbaa !35
  %223 = getelementptr inbounds i8, ptr %220, i64 %222
  %.unpack125 = load double, ptr %223, align 8
  %.elt126 = getelementptr inbounds nuw i8, ptr %223, i64 8
  %.unpack127 = load double, ptr %.elt126, align 8
  %224 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack125) #29
  %225 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack127) #29
  %putchar.i231 = tail call i32 @putchar(i32 105)
  %putchar.i232 = tail call i32 @putchar(i32 10)
  %226 = load ptr, ptr @mixed_product, align 8
  %227 = getelementptr inbounds nuw i8, ptr %226, i64 8
  %228 = load ptr, ptr %227, align 8, !tbaa !32
  %229 = load i64, ptr %228, align 8, !tbaa !31
  %230 = icmp sgt i64 %229, 0
  br i1 %230, label %buchar_dynarray_addr1.exit233, label %231

231:                                              ; preds = %buchar_dynarray_addr1.exit230
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 0, i64 noundef %229)
  unreachable

buchar_dynarray_addr1.exit233:                    ; preds = %buchar_dynarray_addr1.exit230
  %232 = load ptr, ptr %226, align 8, !tbaa !34
  %.unpack130 = load double, ptr %232, align 8
  %.elt131 = getelementptr inbounds nuw i8, ptr %232, i64 8
  %.unpack132 = load double, ptr %.elt131, align 8
  %233 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack130) #29
  %234 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack132) #29
  %putchar.i234 = tail call i32 @putchar(i32 105)
  %putchar.i235 = tail call i32 @putchar(i32 10)
  %235 = load ptr, ptr @mixed_product, align 8
  %236 = getelementptr inbounds nuw i8, ptr %235, i64 8
  %237 = load ptr, ptr %236, align 8, !tbaa !32
  %238 = load i64, ptr %237, align 8, !tbaa !31
  %239 = icmp sgt i64 %238, 1
  br i1 %239, label %buchar_dynarray_addr1.exit236, label %240

240:                                              ; preds = %buchar_dynarray_addr1.exit233
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 1, i64 noundef %238)
  unreachable

buchar_dynarray_addr1.exit236:                    ; preds = %buchar_dynarray_addr1.exit233
  %241 = load ptr, ptr %235, align 8, !tbaa !34
  %242 = getelementptr inbounds nuw i8, ptr %235, i64 32
  %243 = load i64, ptr %242, align 8, !tbaa !35
  %244 = getelementptr inbounds i8, ptr %241, i64 %243
  %.unpack135 = load double, ptr %244, align 8
  %.elt136 = getelementptr inbounds nuw i8, ptr %244, i64 8
  %.unpack137 = load double, ptr %.elt136, align 8
  %245 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack135) #29
  %246 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack137) #29
  %putchar.i237 = tail call i32 @putchar(i32 105)
  %putchar.i238 = tail call i32 @putchar(i32 10)
  %247 = load ptr, ptr @complex_matrix, align 8
  %248 = load ptr, ptr @integer_matrix, align 8
  %249 = getelementptr inbounds nuw i8, ptr %247, i64 24
  %250 = load i64, ptr %249, align 4
  %251 = getelementptr inbounds nuw i8, ptr %247, i64 32
  %252 = load i64, ptr %251, align 4
  %253 = getelementptr inbounds nuw i8, ptr %248, i64 24
  %254 = load i64, ptr %253, align 4
  %.not140 = icmp eq i64 %254, %250
  br i1 %.not140, label %linalg.extent.ok5, label %linalg.extent.err4

linalg.extent.err4:                               ; preds = %buchar_dynarray_addr1.exit236
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.306, ptr nonnull @.str.lit.379, i64 %250, i64 %254)
  unreachable

linalg.extent.ok5:                                ; preds = %buchar_dynarray_addr1.exit236
  %255 = getelementptr inbounds nuw i8, ptr %248, i64 32
  %256 = load i64, ptr %255, align 4
  %.not141 = icmp eq i64 %256, %252
  br i1 %.not141, label %linalg.extent.ok7, label %linalg.extent.err6

linalg.extent.err6:                               ; preds = %linalg.extent.ok5
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.306, ptr nonnull @.str.lit.330, i64 %252, i64 %256)
  unreachable

linalg.extent.ok7:                                ; preds = %linalg.extent.ok5
  %257 = load ptr, ptr %247, align 8
  %258 = getelementptr inbounds nuw i8, ptr %247, i64 8
  %259 = load ptr, ptr %258, align 8
  %260 = getelementptr inbounds nuw i8, ptr %247, i64 16
  %261 = load ptr, ptr %260, align 8
  %262 = load ptr, ptr %248, align 8
  %263 = getelementptr inbounds nuw i8, ptr %248, i64 8
  %264 = load ptr, ptr %263, align 8
  %265 = getelementptr inbounds nuw i8, ptr %248, i64 16
  %266 = load ptr, ptr %265, align 8
  call void @buchar_linalg_spadd_c128(ptr nonnull %12, ptr nonnull %13, ptr nonnull %14, ptr nonnull %15, ptr nonnull %16, ptr %257, ptr %259, ptr %261, i64 2, ptr %262, ptr %264, ptr %266, i64 0, double 1.000000e+00, i64 %250)
  %267 = load i32, ptr %12, align 8
  %.not142 = icmp eq i32 %267, 0
  br i1 %.not142, label %linalg.status.ok9, label %linalg.status.err8

linalg.status.err8:                               ; preds = %linalg.extent.ok7
  %268 = getelementptr inbounds nuw i8, ptr %12, i64 8
  %269 = load i64, ptr %268, align 8
  tail call void @buchar_linalg_status_error(ptr nonnull @.str.lit.306, i32 %267, i64 %269)
  unreachable

linalg.status.ok9:                                ; preds = %linalg.extent.ok7
  %270 = load ptr, ptr %13, align 8
  %271 = load ptr, ptr %14, align 8
  %272 = load ptr, ptr %15, align 8
  %273 = load i64, ptr %16, align 8
  %274 = tail call ptr @buchar_sparsematrix_adopt(ptr %270, ptr %271, ptr %272, i64 %250, i64 %252, i64 %273, i64 16)
  store ptr %274, ptr @added, align 8
  %275 = load ptr, ptr @complex_matrix, align 8
  %276 = load ptr, ptr @integer_matrix, align 8
  %277 = getelementptr inbounds nuw i8, ptr %275, i64 24
  %278 = load i64, ptr %277, align 4
  %279 = getelementptr inbounds nuw i8, ptr %275, i64 32
  %280 = load i64, ptr %279, align 4
  %281 = getelementptr inbounds nuw i8, ptr %276, i64 24
  %282 = load i64, ptr %281, align 4
  %.not143 = icmp eq i64 %282, %278
  br i1 %.not143, label %linalg.extent.ok11, label %linalg.extent.err10

linalg.extent.err10:                              ; preds = %linalg.status.ok9
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.358, ptr nonnull @.str.lit.379, i64 %278, i64 %282)
  unreachable

linalg.extent.ok11:                               ; preds = %linalg.status.ok9
  %283 = getelementptr inbounds nuw i8, ptr %276, i64 32
  %284 = load i64, ptr %283, align 4
  %.not144 = icmp eq i64 %284, %280
  br i1 %.not144, label %linalg.extent.ok13, label %linalg.extent.err12

linalg.extent.err12:                              ; preds = %linalg.extent.ok11
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.358, ptr nonnull @.str.lit.330, i64 %280, i64 %284)
  unreachable

linalg.extent.ok13:                               ; preds = %linalg.extent.ok11
  %285 = load ptr, ptr %275, align 8
  %286 = getelementptr inbounds nuw i8, ptr %275, i64 8
  %287 = load ptr, ptr %286, align 8
  %288 = getelementptr inbounds nuw i8, ptr %275, i64 16
  %289 = load ptr, ptr %288, align 8
  %290 = load ptr, ptr %276, align 8
  %291 = getelementptr inbounds nuw i8, ptr %276, i64 8
  %292 = load ptr, ptr %291, align 8
  %293 = getelementptr inbounds nuw i8, ptr %276, i64 16
  %294 = load ptr, ptr %293, align 8
  call void @buchar_linalg_spadd_c128(ptr nonnull %17, ptr nonnull %18, ptr nonnull %19, ptr nonnull %20, ptr nonnull %21, ptr %285, ptr %287, ptr %289, i64 2, ptr %290, ptr %292, ptr %294, i64 0, double -1.000000e+00, i64 %278)
  %295 = load i32, ptr %17, align 8
  %.not145 = icmp eq i32 %295, 0
  br i1 %.not145, label %linalg.status.ok15, label %linalg.status.err14

linalg.status.err14:                              ; preds = %linalg.extent.ok13
  %296 = getelementptr inbounds nuw i8, ptr %17, i64 8
  %297 = load i64, ptr %296, align 8
  tail call void @buchar_linalg_status_error(ptr nonnull @.str.lit.358, i32 %295, i64 %297)
  unreachable

linalg.status.ok15:                               ; preds = %linalg.extent.ok13
  %298 = load ptr, ptr %18, align 8
  %299 = load ptr, ptr %19, align 8
  %300 = load ptr, ptr %20, align 8
  %301 = load i64, ptr %21, align 8
  %302 = tail call ptr @buchar_sparsematrix_adopt(ptr %298, ptr %299, ptr %300, i64 %278, i64 %280, i64 %301, i64 16)
  store ptr %302, ptr @subtracted, align 8
  %303 = load ptr, ptr @complex_matrix, align 8
  %304 = load ptr, ptr @integer_matrix, align 8
  %305 = getelementptr inbounds nuw i8, ptr %303, i64 24
  %306 = load i64, ptr %305, align 4
  %307 = getelementptr inbounds nuw i8, ptr %304, i64 32
  %308 = load i64, ptr %307, align 4
  %309 = getelementptr inbounds nuw i8, ptr %303, i64 32
  %310 = load i64, ptr %309, align 4
  %311 = getelementptr inbounds nuw i8, ptr %304, i64 24
  %312 = load i64, ptr %311, align 4
  %.not146 = icmp eq i64 %312, %310
  br i1 %.not146, label %linalg.extent.ok17, label %linalg.extent.err16

linalg.extent.err16:                              ; preds = %linalg.status.ok15
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.524, ptr nonnull @.str.lit.379, i64 %310, i64 %312)
  unreachable

linalg.extent.ok17:                               ; preds = %linalg.status.ok15
  %313 = load ptr, ptr %303, align 8
  %314 = getelementptr inbounds nuw i8, ptr %303, i64 8
  %315 = load ptr, ptr %314, align 8
  %316 = getelementptr inbounds nuw i8, ptr %303, i64 16
  %317 = load ptr, ptr %316, align 8
  %318 = load ptr, ptr %304, align 8
  %319 = getelementptr inbounds nuw i8, ptr %304, i64 8
  %320 = load ptr, ptr %319, align 8
  %321 = getelementptr inbounds nuw i8, ptr %304, i64 16
  %322 = load ptr, ptr %321, align 8
  call void @buchar_linalg_spmm_c128(ptr nonnull %22, ptr nonnull %23, ptr nonnull %24, ptr nonnull %25, ptr nonnull %26, ptr %313, ptr %315, ptr %317, i64 2, ptr %318, ptr %320, ptr %322, i64 0, i64 %306, i64 %308)
  %323 = load i32, ptr %22, align 8
  %.not147 = icmp eq i32 %323, 0
  br i1 %.not147, label %linalg.status.ok19, label %linalg.status.err18

linalg.status.err18:                              ; preds = %linalg.extent.ok17
  %324 = getelementptr inbounds nuw i8, ptr %22, i64 8
  %325 = load i64, ptr %324, align 8
  tail call void @buchar_linalg_status_error(ptr nonnull @.str.lit.524, i32 %323, i64 %325)
  unreachable

linalg.status.ok19:                               ; preds = %linalg.extent.ok17
  %326 = load ptr, ptr %23, align 8
  %327 = load ptr, ptr %24, align 8
  %328 = load ptr, ptr %25, align 8
  %329 = load i64, ptr %26, align 8
  %330 = tail call ptr @buchar_sparsematrix_adopt(ptr %326, ptr %327, ptr %328, i64 %306, i64 %308, i64 %329, i64 16)
  store ptr %330, ptr @multiplied, align 8
  %331 = load ptr, ptr @added, align 8
  %332 = getelementptr inbounds nuw i8, ptr %331, i64 48
  %333 = load i64, ptr %332, align 8, !tbaa !59
  %334 = getelementptr inbounds nuw i8, ptr %331, i64 24
  %335 = load i64, ptr %334, align 8, !tbaa !61
  %336 = icmp slt i64 %335, 1
  br i1 %336, label %341, label %337

337:                                              ; preds = %linalg.status.ok19
  %338 = getelementptr inbounds nuw i8, ptr %331, i64 32
  %339 = load i64, ptr %338, align 8, !tbaa !62
  %340 = icmp sgt i64 %339, 0
  br i1 %340, label %342, label %341

341:                                              ; preds = %337, %linalg.status.ok19
  tail call void @buchar_sparse_index_error(i64 noundef 0, i64 noundef 0) #29
  unreachable

342:                                              ; preds = %337
  %343 = load ptr, ptr %331, align 8, !tbaa !63
  %344 = load i64, ptr %343, align 8, !tbaa !31
  %345 = getelementptr i8, ptr %343, i64 8
  %346 = load i64, ptr %345, align 8, !tbaa !31
  %347 = getelementptr inbounds nuw i8, ptr %331, i64 8
  br label %348

348:                                              ; preds = %352, %342
  %349 = phi i64 [ %346, %342 ], [ %362, %352 ]
  %350 = phi i64 [ %344, %342 ], [ %363, %352 ]
  %351 = icmp slt i64 %350, %349
  br i1 %351, label %352, label %.loopexit.i239

352:                                              ; preds = %348
  %353 = sub i64 %349, %350
  %354 = sdiv i64 %353, 2
  %355 = add i64 %354, %350
  %356 = load ptr, ptr %347, align 8, !tbaa !64
  %357 = getelementptr inbounds i64, ptr %356, i64 %355
  %358 = load i64, ptr %357, align 8, !tbaa !31
  %359 = icmp eq i64 %358, 0
  %360 = icmp slt i64 %358, 0
  %361 = add i64 %355, 1
  %362 = select i1 %360, i64 %349, i64 %355
  %363 = select i1 %360, i64 %361, i64 %350
  br i1 %359, label %364, label %348, !llvm.loop !65

364:                                              ; preds = %352
  %365 = icmp sgt i64 %355, -1
  br i1 %365, label %366, label %.loopexit.i239

366:                                              ; preds = %364
  %367 = getelementptr inbounds nuw i8, ptr %331, i64 16
  %368 = load ptr, ptr %367, align 8, !tbaa !66
  %369 = mul i64 %355, %333
  %370 = getelementptr inbounds i8, ptr %368, i64 %369
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %27, ptr align 1 %370, i64 %333, i1 false)
  br label %buchar_sparsematrix_get.exit

.loopexit.i239:                                   ; preds = %348, %364
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %27, i8 0, i64 %333, i1 false)
  br label %buchar_sparsematrix_get.exit

buchar_sparsematrix_get.exit:                     ; preds = %366, %.loopexit.i239
  %.0..0..0..fca.0.load86 = load double, ptr %27, align 8
  %.8..8..8..fca.1.gep88.sroa_idx = getelementptr inbounds nuw i8, ptr %27, i64 8
  %.8..8..8..fca.1.load89 = load double, ptr %.8..8..8..fca.1.gep88.sroa_idx, align 8
  %371 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.0..0..0..fca.0.load86) #29
  %372 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.8..8..8..fca.1.load89) #29
  %putchar.i240 = tail call i32 @putchar(i32 105)
  %putchar.i241 = tail call i32 @putchar(i32 10)
  %373 = load ptr, ptr @added, align 8
  %374 = getelementptr inbounds nuw i8, ptr %373, i64 48
  %375 = load i64, ptr %374, align 8, !tbaa !59
  %376 = getelementptr inbounds nuw i8, ptr %373, i64 24
  %377 = load i64, ptr %376, align 8, !tbaa !61
  %378 = icmp slt i64 %377, 2
  br i1 %378, label %383, label %379

379:                                              ; preds = %buchar_sparsematrix_get.exit
  %380 = getelementptr inbounds nuw i8, ptr %373, i64 32
  %381 = load i64, ptr %380, align 8, !tbaa !62
  %382 = icmp sgt i64 %381, 0
  br i1 %382, label %384, label %383

383:                                              ; preds = %379, %buchar_sparsematrix_get.exit
  tail call void @buchar_sparse_index_error(i64 noundef 1, i64 noundef 0) #29
  unreachable

384:                                              ; preds = %379
  %385 = load ptr, ptr %373, align 8, !tbaa !63
  %386 = getelementptr inbounds nuw i8, ptr %385, i64 8
  %387 = load i64, ptr %386, align 8, !tbaa !31
  %388 = getelementptr i8, ptr %385, i64 16
  %389 = load i64, ptr %388, align 8, !tbaa !31
  %390 = getelementptr inbounds nuw i8, ptr %373, i64 8
  br label %391

391:                                              ; preds = %395, %384
  %392 = phi i64 [ %389, %384 ], [ %405, %395 ]
  %393 = phi i64 [ %387, %384 ], [ %406, %395 ]
  %394 = icmp slt i64 %393, %392
  br i1 %394, label %395, label %.loopexit.i242

395:                                              ; preds = %391
  %396 = sub i64 %392, %393
  %397 = sdiv i64 %396, 2
  %398 = add i64 %397, %393
  %399 = load ptr, ptr %390, align 8, !tbaa !64
  %400 = getelementptr inbounds i64, ptr %399, i64 %398
  %401 = load i64, ptr %400, align 8, !tbaa !31
  %402 = icmp eq i64 %401, 0
  %403 = icmp slt i64 %401, 0
  %404 = add i64 %398, 1
  %405 = select i1 %403, i64 %392, i64 %398
  %406 = select i1 %403, i64 %404, i64 %393
  br i1 %402, label %407, label %391, !llvm.loop !65

407:                                              ; preds = %395
  %408 = icmp sgt i64 %398, -1
  br i1 %408, label %409, label %.loopexit.i242

409:                                              ; preds = %407
  %410 = getelementptr inbounds nuw i8, ptr %373, i64 16
  %411 = load ptr, ptr %410, align 8, !tbaa !66
  %412 = mul i64 %398, %375
  %413 = getelementptr inbounds i8, ptr %411, i64 %412
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %28, ptr align 1 %413, i64 %375, i1 false)
  br label %buchar_sparsematrix_get.exit243

.loopexit.i242:                                   ; preds = %391, %407
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %28, i8 0, i64 %375, i1 false)
  br label %buchar_sparsematrix_get.exit243

buchar_sparsematrix_get.exit243:                  ; preds = %409, %.loopexit.i242
  %.0..0..0..fca.0.load80 = load double, ptr %28, align 8
  %.8..8..8..fca.1.gep82.sroa_idx = getelementptr inbounds nuw i8, ptr %28, i64 8
  %.8..8..8..fca.1.load83 = load double, ptr %.8..8..8..fca.1.gep82.sroa_idx, align 8
  %414 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.0..0..0..fca.0.load80) #29
  %415 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.8..8..8..fca.1.load83) #29
  %putchar.i244 = tail call i32 @putchar(i32 105)
  %putchar.i245 = tail call i32 @putchar(i32 10)
  %416 = load ptr, ptr @subtracted, align 8
  %417 = getelementptr inbounds nuw i8, ptr %416, i64 48
  %418 = load i64, ptr %417, align 8, !tbaa !59
  %419 = getelementptr inbounds nuw i8, ptr %416, i64 24
  %420 = load i64, ptr %419, align 8, !tbaa !61
  %421 = icmp slt i64 %420, 1
  br i1 %421, label %426, label %422

422:                                              ; preds = %buchar_sparsematrix_get.exit243
  %423 = getelementptr inbounds nuw i8, ptr %416, i64 32
  %424 = load i64, ptr %423, align 8, !tbaa !62
  %425 = icmp sgt i64 %424, 1
  br i1 %425, label %427, label %426

426:                                              ; preds = %422, %buchar_sparsematrix_get.exit243
  tail call void @buchar_sparse_index_error(i64 noundef 0, i64 noundef 1) #29
  unreachable

427:                                              ; preds = %422
  %428 = load ptr, ptr %416, align 8, !tbaa !63
  %429 = load i64, ptr %428, align 8, !tbaa !31
  %430 = getelementptr i8, ptr %428, i64 8
  %431 = load i64, ptr %430, align 8, !tbaa !31
  %432 = getelementptr inbounds nuw i8, ptr %416, i64 8
  br label %433

433:                                              ; preds = %437, %427
  %434 = phi i64 [ %431, %427 ], [ %447, %437 ]
  %435 = phi i64 [ %429, %427 ], [ %448, %437 ]
  %436 = icmp slt i64 %435, %434
  br i1 %436, label %437, label %.loopexit.i246

437:                                              ; preds = %433
  %438 = sub i64 %434, %435
  %439 = sdiv i64 %438, 2
  %440 = add i64 %439, %435
  %441 = load ptr, ptr %432, align 8, !tbaa !64
  %442 = getelementptr inbounds i64, ptr %441, i64 %440
  %443 = load i64, ptr %442, align 8, !tbaa !31
  %444 = icmp eq i64 %443, 1
  %445 = icmp slt i64 %443, 1
  %446 = add i64 %440, 1
  %447 = select i1 %445, i64 %434, i64 %440
  %448 = select i1 %445, i64 %446, i64 %435
  br i1 %444, label %449, label %433, !llvm.loop !65

449:                                              ; preds = %437
  %450 = icmp sgt i64 %440, -1
  br i1 %450, label %451, label %.loopexit.i246

451:                                              ; preds = %449
  %452 = getelementptr inbounds nuw i8, ptr %416, i64 16
  %453 = load ptr, ptr %452, align 8, !tbaa !66
  %454 = mul i64 %440, %418
  %455 = getelementptr inbounds i8, ptr %453, i64 %454
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %29, ptr align 1 %455, i64 %418, i1 false)
  br label %buchar_sparsematrix_get.exit247

.loopexit.i246:                                   ; preds = %433, %449
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %29, i8 0, i64 %418, i1 false)
  br label %buchar_sparsematrix_get.exit247

buchar_sparsematrix_get.exit247:                  ; preds = %451, %.loopexit.i246
  %.0..0..0..fca.0.load74 = load double, ptr %29, align 8
  %.8..8..8..fca.1.gep76.sroa_idx = getelementptr inbounds nuw i8, ptr %29, i64 8
  %.8..8..8..fca.1.load77 = load double, ptr %.8..8..8..fca.1.gep76.sroa_idx, align 8
  %456 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.0..0..0..fca.0.load74) #29
  %457 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.8..8..8..fca.1.load77) #29
  %putchar.i248 = tail call i32 @putchar(i32 105)
  %putchar.i249 = tail call i32 @putchar(i32 10)
  %458 = load ptr, ptr @subtracted, align 8
  %459 = getelementptr inbounds nuw i8, ptr %458, i64 48
  %460 = load i64, ptr %459, align 8, !tbaa !59
  %461 = getelementptr inbounds nuw i8, ptr %458, i64 24
  %462 = load i64, ptr %461, align 8, !tbaa !61
  %463 = icmp slt i64 %462, 2
  br i1 %463, label %468, label %464

464:                                              ; preds = %buchar_sparsematrix_get.exit247
  %465 = getelementptr inbounds nuw i8, ptr %458, i64 32
  %466 = load i64, ptr %465, align 8, !tbaa !62
  %467 = icmp sgt i64 %466, 0
  br i1 %467, label %469, label %468

468:                                              ; preds = %464, %buchar_sparsematrix_get.exit247
  tail call void @buchar_sparse_index_error(i64 noundef 1, i64 noundef 0) #29
  unreachable

469:                                              ; preds = %464
  %470 = load ptr, ptr %458, align 8, !tbaa !63
  %471 = getelementptr inbounds nuw i8, ptr %470, i64 8
  %472 = load i64, ptr %471, align 8, !tbaa !31
  %473 = getelementptr i8, ptr %470, i64 16
  %474 = load i64, ptr %473, align 8, !tbaa !31
  %475 = getelementptr inbounds nuw i8, ptr %458, i64 8
  br label %476

476:                                              ; preds = %480, %469
  %477 = phi i64 [ %474, %469 ], [ %490, %480 ]
  %478 = phi i64 [ %472, %469 ], [ %491, %480 ]
  %479 = icmp slt i64 %478, %477
  br i1 %479, label %480, label %.loopexit.i250

480:                                              ; preds = %476
  %481 = sub i64 %477, %478
  %482 = sdiv i64 %481, 2
  %483 = add i64 %482, %478
  %484 = load ptr, ptr %475, align 8, !tbaa !64
  %485 = getelementptr inbounds i64, ptr %484, i64 %483
  %486 = load i64, ptr %485, align 8, !tbaa !31
  %487 = icmp eq i64 %486, 0
  %488 = icmp slt i64 %486, 0
  %489 = add i64 %483, 1
  %490 = select i1 %488, i64 %477, i64 %483
  %491 = select i1 %488, i64 %489, i64 %478
  br i1 %487, label %492, label %476, !llvm.loop !65

492:                                              ; preds = %480
  %493 = icmp sgt i64 %483, -1
  br i1 %493, label %494, label %.loopexit.i250

494:                                              ; preds = %492
  %495 = getelementptr inbounds nuw i8, ptr %458, i64 16
  %496 = load ptr, ptr %495, align 8, !tbaa !66
  %497 = mul i64 %483, %460
  %498 = getelementptr inbounds i8, ptr %496, i64 %497
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %30, ptr align 1 %498, i64 %460, i1 false)
  br label %buchar_sparsematrix_get.exit251

.loopexit.i250:                                   ; preds = %476, %492
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %30, i8 0, i64 %460, i1 false)
  br label %buchar_sparsematrix_get.exit251

buchar_sparsematrix_get.exit251:                  ; preds = %494, %.loopexit.i250
  %.0..0..0..fca.0.load68 = load double, ptr %30, align 8
  %.8..8..8..fca.1.gep70.sroa_idx = getelementptr inbounds nuw i8, ptr %30, i64 8
  %.8..8..8..fca.1.load71 = load double, ptr %.8..8..8..fca.1.gep70.sroa_idx, align 8
  %499 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.0..0..0..fca.0.load68) #29
  %500 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.8..8..8..fca.1.load71) #29
  %putchar.i252 = tail call i32 @putchar(i32 105)
  %putchar.i253 = tail call i32 @putchar(i32 10)
  %501 = load ptr, ptr @multiplied, align 8
  %502 = getelementptr inbounds nuw i8, ptr %501, i64 48
  %503 = load i64, ptr %502, align 8, !tbaa !59
  %504 = getelementptr inbounds nuw i8, ptr %501, i64 24
  %505 = load i64, ptr %504, align 8, !tbaa !61
  %506 = icmp slt i64 %505, 1
  br i1 %506, label %511, label %507

507:                                              ; preds = %buchar_sparsematrix_get.exit251
  %508 = getelementptr inbounds nuw i8, ptr %501, i64 32
  %509 = load i64, ptr %508, align 8, !tbaa !62
  %510 = icmp sgt i64 %509, 0
  br i1 %510, label %512, label %511

511:                                              ; preds = %507, %buchar_sparsematrix_get.exit251
  tail call void @buchar_sparse_index_error(i64 noundef 0, i64 noundef 0) #29
  unreachable

512:                                              ; preds = %507
  %513 = load ptr, ptr %501, align 8, !tbaa !63
  %514 = load i64, ptr %513, align 8, !tbaa !31
  %515 = getelementptr i8, ptr %513, i64 8
  %516 = load i64, ptr %515, align 8, !tbaa !31
  %517 = getelementptr inbounds nuw i8, ptr %501, i64 8
  br label %518

518:                                              ; preds = %522, %512
  %519 = phi i64 [ %516, %512 ], [ %532, %522 ]
  %520 = phi i64 [ %514, %512 ], [ %533, %522 ]
  %521 = icmp slt i64 %520, %519
  br i1 %521, label %522, label %.loopexit.i254

522:                                              ; preds = %518
  %523 = sub i64 %519, %520
  %524 = sdiv i64 %523, 2
  %525 = add i64 %524, %520
  %526 = load ptr, ptr %517, align 8, !tbaa !64
  %527 = getelementptr inbounds i64, ptr %526, i64 %525
  %528 = load i64, ptr %527, align 8, !tbaa !31
  %529 = icmp eq i64 %528, 0
  %530 = icmp slt i64 %528, 0
  %531 = add i64 %525, 1
  %532 = select i1 %530, i64 %519, i64 %525
  %533 = select i1 %530, i64 %531, i64 %520
  br i1 %529, label %534, label %518, !llvm.loop !65

534:                                              ; preds = %522
  %535 = icmp sgt i64 %525, -1
  br i1 %535, label %536, label %.loopexit.i254

536:                                              ; preds = %534
  %537 = getelementptr inbounds nuw i8, ptr %501, i64 16
  %538 = load ptr, ptr %537, align 8, !tbaa !66
  %539 = mul i64 %525, %503
  %540 = getelementptr inbounds i8, ptr %538, i64 %539
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %31, ptr align 1 %540, i64 %503, i1 false)
  br label %buchar_sparsematrix_get.exit255

.loopexit.i254:                                   ; preds = %518, %534
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %31, i8 0, i64 %503, i1 false)
  br label %buchar_sparsematrix_get.exit255

buchar_sparsematrix_get.exit255:                  ; preds = %536, %.loopexit.i254
  %.0..0..0..fca.0.load62 = load double, ptr %31, align 8
  %.8..8..8..fca.1.gep64.sroa_idx = getelementptr inbounds nuw i8, ptr %31, i64 8
  %.8..8..8..fca.1.load65 = load double, ptr %.8..8..8..fca.1.gep64.sroa_idx, align 8
  %541 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.0..0..0..fca.0.load62) #29
  %542 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.8..8..8..fca.1.load65) #29
  %putchar.i256 = tail call i32 @putchar(i32 105)
  %putchar.i257 = tail call i32 @putchar(i32 10)
  %543 = load ptr, ptr @multiplied, align 8
  %544 = getelementptr inbounds nuw i8, ptr %543, i64 48
  %545 = load i64, ptr %544, align 8, !tbaa !59
  %546 = getelementptr inbounds nuw i8, ptr %543, i64 24
  %547 = load i64, ptr %546, align 8, !tbaa !61
  %548 = icmp slt i64 %547, 1
  br i1 %548, label %553, label %549

549:                                              ; preds = %buchar_sparsematrix_get.exit255
  %550 = getelementptr inbounds nuw i8, ptr %543, i64 32
  %551 = load i64, ptr %550, align 8, !tbaa !62
  %552 = icmp sgt i64 %551, 1
  br i1 %552, label %554, label %553

553:                                              ; preds = %549, %buchar_sparsematrix_get.exit255
  tail call void @buchar_sparse_index_error(i64 noundef 0, i64 noundef 1) #29
  unreachable

554:                                              ; preds = %549
  %555 = load ptr, ptr %543, align 8, !tbaa !63
  %556 = load i64, ptr %555, align 8, !tbaa !31
  %557 = getelementptr i8, ptr %555, i64 8
  %558 = load i64, ptr %557, align 8, !tbaa !31
  %559 = getelementptr inbounds nuw i8, ptr %543, i64 8
  br label %560

560:                                              ; preds = %564, %554
  %561 = phi i64 [ %558, %554 ], [ %574, %564 ]
  %562 = phi i64 [ %556, %554 ], [ %575, %564 ]
  %563 = icmp slt i64 %562, %561
  br i1 %563, label %564, label %.loopexit.i258

564:                                              ; preds = %560
  %565 = sub i64 %561, %562
  %566 = sdiv i64 %565, 2
  %567 = add i64 %566, %562
  %568 = load ptr, ptr %559, align 8, !tbaa !64
  %569 = getelementptr inbounds i64, ptr %568, i64 %567
  %570 = load i64, ptr %569, align 8, !tbaa !31
  %571 = icmp eq i64 %570, 1
  %572 = icmp slt i64 %570, 1
  %573 = add i64 %567, 1
  %574 = select i1 %572, i64 %561, i64 %567
  %575 = select i1 %572, i64 %573, i64 %562
  br i1 %571, label %576, label %560, !llvm.loop !65

576:                                              ; preds = %564
  %577 = icmp sgt i64 %567, -1
  br i1 %577, label %578, label %.loopexit.i258

578:                                              ; preds = %576
  %579 = getelementptr inbounds nuw i8, ptr %543, i64 16
  %580 = load ptr, ptr %579, align 8, !tbaa !66
  %581 = mul i64 %567, %545
  %582 = getelementptr inbounds i8, ptr %580, i64 %581
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %32, ptr align 1 %582, i64 %545, i1 false)
  br label %buchar_sparsematrix_get.exit259

.loopexit.i258:                                   ; preds = %560, %576
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %32, i8 0, i64 %545, i1 false)
  br label %buchar_sparsematrix_get.exit259

buchar_sparsematrix_get.exit259:                  ; preds = %578, %.loopexit.i258
  %.0..0..0..fca.0.load56 = load double, ptr %32, align 8
  %.8..8..8..fca.1.gep58.sroa_idx = getelementptr inbounds nuw i8, ptr %32, i64 8
  %.8..8..8..fca.1.load59 = load double, ptr %.8..8..8..fca.1.gep58.sroa_idx, align 8
  %583 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.0..0..0..fca.0.load56) #29
  %584 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.8..8..8..fca.1.load59) #29
  %putchar.i260 = tail call i32 @putchar(i32 105)
  %putchar.i261 = tail call i32 @putchar(i32 10)
  %585 = load ptr, ptr @multiplied, align 8
  %586 = getelementptr inbounds nuw i8, ptr %585, i64 48
  %587 = load i64, ptr %586, align 8, !tbaa !59
  %588 = getelementptr inbounds nuw i8, ptr %585, i64 24
  %589 = load i64, ptr %588, align 8, !tbaa !61
  %590 = icmp slt i64 %589, 2
  br i1 %590, label %595, label %591

591:                                              ; preds = %buchar_sparsematrix_get.exit259
  %592 = getelementptr inbounds nuw i8, ptr %585, i64 32
  %593 = load i64, ptr %592, align 8, !tbaa !62
  %594 = icmp sgt i64 %593, 0
  br i1 %594, label %596, label %595

595:                                              ; preds = %591, %buchar_sparsematrix_get.exit259
  tail call void @buchar_sparse_index_error(i64 noundef 1, i64 noundef 0) #29
  unreachable

596:                                              ; preds = %591
  %597 = load ptr, ptr %585, align 8, !tbaa !63
  %598 = getelementptr inbounds nuw i8, ptr %597, i64 8
  %599 = load i64, ptr %598, align 8, !tbaa !31
  %600 = getelementptr i8, ptr %597, i64 16
  %601 = load i64, ptr %600, align 8, !tbaa !31
  %602 = getelementptr inbounds nuw i8, ptr %585, i64 8
  br label %603

603:                                              ; preds = %607, %596
  %604 = phi i64 [ %601, %596 ], [ %617, %607 ]
  %605 = phi i64 [ %599, %596 ], [ %618, %607 ]
  %606 = icmp slt i64 %605, %604
  br i1 %606, label %607, label %.loopexit.i262

607:                                              ; preds = %603
  %608 = sub i64 %604, %605
  %609 = sdiv i64 %608, 2
  %610 = add i64 %609, %605
  %611 = load ptr, ptr %602, align 8, !tbaa !64
  %612 = getelementptr inbounds i64, ptr %611, i64 %610
  %613 = load i64, ptr %612, align 8, !tbaa !31
  %614 = icmp eq i64 %613, 0
  %615 = icmp slt i64 %613, 0
  %616 = add i64 %610, 1
  %617 = select i1 %615, i64 %604, i64 %610
  %618 = select i1 %615, i64 %616, i64 %605
  br i1 %614, label %619, label %603, !llvm.loop !65

619:                                              ; preds = %607
  %620 = icmp sgt i64 %610, -1
  br i1 %620, label %621, label %.loopexit.i262

621:                                              ; preds = %619
  %622 = getelementptr inbounds nuw i8, ptr %585, i64 16
  %623 = load ptr, ptr %622, align 8, !tbaa !66
  %624 = mul i64 %610, %587
  %625 = getelementptr inbounds i8, ptr %623, i64 %624
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %33, ptr align 1 %625, i64 %587, i1 false)
  br label %buchar_sparsematrix_get.exit263

.loopexit.i262:                                   ; preds = %603, %619
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %33, i8 0, i64 %587, i1 false)
  br label %buchar_sparsematrix_get.exit263

buchar_sparsematrix_get.exit263:                  ; preds = %621, %.loopexit.i262
  %.0..0..0..fca.0.load50 = load double, ptr %33, align 8
  %.8..8..8..fca.1.gep52.sroa_idx = getelementptr inbounds nuw i8, ptr %33, i64 8
  %.8..8..8..fca.1.load53 = load double, ptr %.8..8..8..fca.1.gep52.sroa_idx, align 8
  %626 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.0..0..0..fca.0.load50) #29
  %627 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.8..8..8..fca.1.load53) #29
  %putchar.i264 = tail call i32 @putchar(i32 105)
  %putchar.i265 = tail call i32 @putchar(i32 10)
  %628 = load ptr, ptr @integer_matrix, align 8
  %629 = getelementptr inbounds nuw i8, ptr %628, i64 24
  %630 = load i64, ptr %629, align 4
  %631 = getelementptr inbounds nuw i8, ptr %628, i64 32
  %632 = load i64, ptr %631, align 4
  %633 = alloca { double, double }, align 8
  store double 0.000000e+00, ptr %633, align 8
  %.repack165 = getelementptr inbounds nuw i8, ptr %633, i64 8
  store double 1.000000e+00, ptr %.repack165, align 8
  %634 = load ptr, ptr %628, align 8
  %635 = getelementptr inbounds nuw i8, ptr %628, i64 8
  %636 = load ptr, ptr %635, align 8
  %637 = getelementptr inbounds nuw i8, ptr %628, i64 16
  %638 = load ptr, ptr %637, align 8
  call void @buchar_linalg_spscale_c128(ptr nonnull %34, ptr nonnull %35, ptr nonnull %36, ptr nonnull %37, ptr nonnull %38, ptr %634, ptr %636, ptr %638, i64 0, ptr nonnull %633, i64 2, i64 %630)
  %639 = load i32, ptr %34, align 8
  %.not166 = icmp eq i32 %639, 0
  br i1 %.not166, label %linalg.status.ok21, label %linalg.status.err20

linalg.status.err20:                              ; preds = %buchar_sparsematrix_get.exit263
  %640 = getelementptr inbounds nuw i8, ptr %34, i64 8
  %641 = load i64, ptr %640, align 8
  tail call void @buchar_linalg_status_error(ptr nonnull @.str.lit.524, i32 %639, i64 %641)
  unreachable

linalg.status.ok21:                               ; preds = %buchar_sparsematrix_get.exit263
  %642 = load ptr, ptr %35, align 8
  %643 = load ptr, ptr %36, align 8
  %644 = load ptr, ptr %37, align 8
  %645 = load i64, ptr %38, align 8
  %646 = tail call ptr @buchar_sparsematrix_adopt(ptr %642, ptr %643, ptr %644, i64 %630, i64 %632, i64 %645, i64 16)
  store ptr %646, ptr @scaled, align 8
  %647 = load ptr, ptr @complex_matrix, align 8
  %648 = getelementptr inbounds nuw i8, ptr %647, i64 24
  %649 = load i64, ptr %648, align 4
  %650 = getelementptr inbounds nuw i8, ptr %647, i64 32
  %651 = load i64, ptr %650, align 4
  %652 = alloca { double, double }, align 8
  store double 1.000000e+00, ptr %652, align 8
  %.repack170 = getelementptr inbounds nuw i8, ptr %652, i64 8
  store double 1.000000e+00, ptr %.repack170, align 8
  %653 = load ptr, ptr %647, align 8
  %654 = getelementptr inbounds nuw i8, ptr %647, i64 8
  %655 = load ptr, ptr %654, align 8
  %656 = getelementptr inbounds nuw i8, ptr %647, i64 16
  %657 = load ptr, ptr %656, align 8
  call void @buchar_linalg_spdivide_c128(ptr nonnull %39, ptr nonnull %40, ptr nonnull %41, ptr nonnull %42, ptr nonnull %43, ptr %653, ptr %655, ptr %657, i64 2, ptr nonnull %652, i64 2, i64 %649)
  %658 = load i32, ptr %39, align 8
  %.not171 = icmp eq i32 %658, 0
  br i1 %.not171, label %linalg.status.ok23, label %linalg.status.err22

linalg.status.err22:                              ; preds = %linalg.status.ok21
  %659 = getelementptr inbounds nuw i8, ptr %39, i64 8
  %660 = load i64, ptr %659, align 8
  tail call void @buchar_linalg_status_error(ptr nonnull @.str.lit.565, i32 %658, i64 %660)
  unreachable

linalg.status.ok23:                               ; preds = %linalg.status.ok21
  %661 = load ptr, ptr %40, align 8
  %662 = load ptr, ptr %41, align 8
  %663 = load ptr, ptr %42, align 8
  %664 = load i64, ptr %43, align 8
  %665 = tail call ptr @buchar_sparsematrix_adopt(ptr %661, ptr %662, ptr %663, i64 %649, i64 %651, i64 %664, i64 16)
  store ptr %665, ptr @divided, align 8
  %666 = load ptr, ptr @scaled, align 8
  %667 = getelementptr inbounds nuw i8, ptr %666, i64 48
  %668 = load i64, ptr %667, align 8, !tbaa !59
  %669 = getelementptr inbounds nuw i8, ptr %666, i64 24
  %670 = load i64, ptr %669, align 8, !tbaa !61
  %671 = icmp slt i64 %670, 1
  br i1 %671, label %676, label %672

672:                                              ; preds = %linalg.status.ok23
  %673 = getelementptr inbounds nuw i8, ptr %666, i64 32
  %674 = load i64, ptr %673, align 8, !tbaa !62
  %675 = icmp sgt i64 %674, 0
  br i1 %675, label %677, label %676

676:                                              ; preds = %672, %linalg.status.ok23
  tail call void @buchar_sparse_index_error(i64 noundef 0, i64 noundef 0) #29
  unreachable

677:                                              ; preds = %672
  %678 = load ptr, ptr %666, align 8, !tbaa !63
  %679 = load i64, ptr %678, align 8, !tbaa !31
  %680 = getelementptr i8, ptr %678, i64 8
  %681 = load i64, ptr %680, align 8, !tbaa !31
  %682 = getelementptr inbounds nuw i8, ptr %666, i64 8
  br label %683

683:                                              ; preds = %687, %677
  %684 = phi i64 [ %681, %677 ], [ %697, %687 ]
  %685 = phi i64 [ %679, %677 ], [ %698, %687 ]
  %686 = icmp slt i64 %685, %684
  br i1 %686, label %687, label %.loopexit.i266

687:                                              ; preds = %683
  %688 = sub i64 %684, %685
  %689 = sdiv i64 %688, 2
  %690 = add i64 %689, %685
  %691 = load ptr, ptr %682, align 8, !tbaa !64
  %692 = getelementptr inbounds i64, ptr %691, i64 %690
  %693 = load i64, ptr %692, align 8, !tbaa !31
  %694 = icmp eq i64 %693, 0
  %695 = icmp slt i64 %693, 0
  %696 = add i64 %690, 1
  %697 = select i1 %695, i64 %684, i64 %690
  %698 = select i1 %695, i64 %696, i64 %685
  br i1 %694, label %699, label %683, !llvm.loop !65

699:                                              ; preds = %687
  %700 = icmp sgt i64 %690, -1
  br i1 %700, label %701, label %.loopexit.i266

701:                                              ; preds = %699
  %702 = getelementptr inbounds nuw i8, ptr %666, i64 16
  %703 = load ptr, ptr %702, align 8, !tbaa !66
  %704 = mul i64 %690, %668
  %705 = getelementptr inbounds i8, ptr %703, i64 %704
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %44, ptr align 1 %705, i64 %668, i1 false)
  br label %buchar_sparsematrix_get.exit267

.loopexit.i266:                                   ; preds = %683, %699
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %44, i8 0, i64 %668, i1 false)
  br label %buchar_sparsematrix_get.exit267

buchar_sparsematrix_get.exit267:                  ; preds = %701, %.loopexit.i266
  %.0..0..0..fca.0.load44 = load double, ptr %44, align 8
  %.8..8..8..fca.1.gep46.sroa_idx = getelementptr inbounds nuw i8, ptr %44, i64 8
  %.8..8..8..fca.1.load47 = load double, ptr %.8..8..8..fca.1.gep46.sroa_idx, align 8
  %706 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.0..0..0..fca.0.load44) #29
  %707 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.8..8..8..fca.1.load47) #29
  %putchar.i268 = tail call i32 @putchar(i32 105)
  %putchar.i269 = tail call i32 @putchar(i32 10)
  %708 = load ptr, ptr @scaled, align 8
  %709 = getelementptr inbounds nuw i8, ptr %708, i64 48
  %710 = load i64, ptr %709, align 8, !tbaa !59
  %711 = getelementptr inbounds nuw i8, ptr %708, i64 24
  %712 = load i64, ptr %711, align 8, !tbaa !61
  %713 = icmp slt i64 %712, 1
  br i1 %713, label %718, label %714

714:                                              ; preds = %buchar_sparsematrix_get.exit267
  %715 = getelementptr inbounds nuw i8, ptr %708, i64 32
  %716 = load i64, ptr %715, align 8, !tbaa !62
  %717 = icmp sgt i64 %716, 1
  br i1 %717, label %719, label %718

718:                                              ; preds = %714, %buchar_sparsematrix_get.exit267
  tail call void @buchar_sparse_index_error(i64 noundef 0, i64 noundef 1) #29
  unreachable

719:                                              ; preds = %714
  %720 = load ptr, ptr %708, align 8, !tbaa !63
  %721 = load i64, ptr %720, align 8, !tbaa !31
  %722 = getelementptr i8, ptr %720, i64 8
  %723 = load i64, ptr %722, align 8, !tbaa !31
  %724 = getelementptr inbounds nuw i8, ptr %708, i64 8
  br label %725

725:                                              ; preds = %729, %719
  %726 = phi i64 [ %723, %719 ], [ %739, %729 ]
  %727 = phi i64 [ %721, %719 ], [ %740, %729 ]
  %728 = icmp slt i64 %727, %726
  br i1 %728, label %729, label %.loopexit.i270

729:                                              ; preds = %725
  %730 = sub i64 %726, %727
  %731 = sdiv i64 %730, 2
  %732 = add i64 %731, %727
  %733 = load ptr, ptr %724, align 8, !tbaa !64
  %734 = getelementptr inbounds i64, ptr %733, i64 %732
  %735 = load i64, ptr %734, align 8, !tbaa !31
  %736 = icmp eq i64 %735, 1
  %737 = icmp slt i64 %735, 1
  %738 = add i64 %732, 1
  %739 = select i1 %737, i64 %726, i64 %732
  %740 = select i1 %737, i64 %738, i64 %727
  br i1 %736, label %741, label %725, !llvm.loop !65

741:                                              ; preds = %729
  %742 = icmp sgt i64 %732, -1
  br i1 %742, label %743, label %.loopexit.i270

743:                                              ; preds = %741
  %744 = getelementptr inbounds nuw i8, ptr %708, i64 16
  %745 = load ptr, ptr %744, align 8, !tbaa !66
  %746 = mul i64 %732, %710
  %747 = getelementptr inbounds i8, ptr %745, i64 %746
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %45, ptr align 1 %747, i64 %710, i1 false)
  br label %buchar_sparsematrix_get.exit271

.loopexit.i270:                                   ; preds = %725, %741
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %45, i8 0, i64 %710, i1 false)
  br label %buchar_sparsematrix_get.exit271

buchar_sparsematrix_get.exit271:                  ; preds = %743, %.loopexit.i270
  %.0..0..0..fca.0.load38 = load double, ptr %45, align 8
  %.8..8..8..fca.1.gep40.sroa_idx = getelementptr inbounds nuw i8, ptr %45, i64 8
  %.8..8..8..fca.1.load41 = load double, ptr %.8..8..8..fca.1.gep40.sroa_idx, align 8
  %748 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.0..0..0..fca.0.load38) #29
  %749 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.8..8..8..fca.1.load41) #29
  %putchar.i272 = tail call i32 @putchar(i32 105)
  %putchar.i273 = tail call i32 @putchar(i32 10)
  %750 = load ptr, ptr @divided, align 8
  %751 = getelementptr inbounds nuw i8, ptr %750, i64 48
  %752 = load i64, ptr %751, align 8, !tbaa !59
  %753 = getelementptr inbounds nuw i8, ptr %750, i64 24
  %754 = load i64, ptr %753, align 8, !tbaa !61
  %755 = icmp slt i64 %754, 1
  br i1 %755, label %760, label %756

756:                                              ; preds = %buchar_sparsematrix_get.exit271
  %757 = getelementptr inbounds nuw i8, ptr %750, i64 32
  %758 = load i64, ptr %757, align 8, !tbaa !62
  %759 = icmp sgt i64 %758, 0
  br i1 %759, label %761, label %760

760:                                              ; preds = %756, %buchar_sparsematrix_get.exit271
  tail call void @buchar_sparse_index_error(i64 noundef 0, i64 noundef 0) #29
  unreachable

761:                                              ; preds = %756
  %762 = load ptr, ptr %750, align 8, !tbaa !63
  %763 = load i64, ptr %762, align 8, !tbaa !31
  %764 = getelementptr i8, ptr %762, i64 8
  %765 = load i64, ptr %764, align 8, !tbaa !31
  %766 = getelementptr inbounds nuw i8, ptr %750, i64 8
  br label %767

767:                                              ; preds = %771, %761
  %768 = phi i64 [ %765, %761 ], [ %781, %771 ]
  %769 = phi i64 [ %763, %761 ], [ %782, %771 ]
  %770 = icmp slt i64 %769, %768
  br i1 %770, label %771, label %.loopexit.i274

771:                                              ; preds = %767
  %772 = sub i64 %768, %769
  %773 = sdiv i64 %772, 2
  %774 = add i64 %773, %769
  %775 = load ptr, ptr %766, align 8, !tbaa !64
  %776 = getelementptr inbounds i64, ptr %775, i64 %774
  %777 = load i64, ptr %776, align 8, !tbaa !31
  %778 = icmp eq i64 %777, 0
  %779 = icmp slt i64 %777, 0
  %780 = add i64 %774, 1
  %781 = select i1 %779, i64 %768, i64 %774
  %782 = select i1 %779, i64 %780, i64 %769
  br i1 %778, label %783, label %767, !llvm.loop !65

783:                                              ; preds = %771
  %784 = icmp sgt i64 %774, -1
  br i1 %784, label %785, label %.loopexit.i274

785:                                              ; preds = %783
  %786 = getelementptr inbounds nuw i8, ptr %750, i64 16
  %787 = load ptr, ptr %786, align 8, !tbaa !66
  %788 = mul i64 %774, %752
  %789 = getelementptr inbounds i8, ptr %787, i64 %788
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %46, ptr align 1 %789, i64 %752, i1 false)
  br label %buchar_sparsematrix_get.exit275

.loopexit.i274:                                   ; preds = %767, %783
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %46, i8 0, i64 %752, i1 false)
  br label %buchar_sparsematrix_get.exit275

buchar_sparsematrix_get.exit275:                  ; preds = %785, %.loopexit.i274
  %.0..0..0..fca.0.load32 = load double, ptr %46, align 8
  %.8..8..8..fca.1.gep34.sroa_idx = getelementptr inbounds nuw i8, ptr %46, i64 8
  %.8..8..8..fca.1.load35 = load double, ptr %.8..8..8..fca.1.gep34.sroa_idx, align 8
  %790 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.0..0..0..fca.0.load32) #29
  %791 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.8..8..8..fca.1.load35) #29
  %putchar.i276 = tail call i32 @putchar(i32 105)
  %putchar.i277 = tail call i32 @putchar(i32 10)
  %792 = load ptr, ptr @divided, align 8
  %793 = getelementptr inbounds nuw i8, ptr %792, i64 48
  %794 = load i64, ptr %793, align 8, !tbaa !59
  %795 = getelementptr inbounds nuw i8, ptr %792, i64 24
  %796 = load i64, ptr %795, align 8, !tbaa !61
  %797 = icmp slt i64 %796, 2
  br i1 %797, label %802, label %798

798:                                              ; preds = %buchar_sparsematrix_get.exit275
  %799 = getelementptr inbounds nuw i8, ptr %792, i64 32
  %800 = load i64, ptr %799, align 8, !tbaa !62
  %801 = icmp sgt i64 %800, 1
  br i1 %801, label %803, label %802

802:                                              ; preds = %798, %buchar_sparsematrix_get.exit275
  tail call void @buchar_sparse_index_error(i64 noundef 1, i64 noundef 1) #29
  unreachable

803:                                              ; preds = %798
  %804 = load ptr, ptr %792, align 8, !tbaa !63
  %805 = getelementptr inbounds nuw i8, ptr %804, i64 8
  %806 = load i64, ptr %805, align 8, !tbaa !31
  %807 = getelementptr i8, ptr %804, i64 16
  %808 = load i64, ptr %807, align 8, !tbaa !31
  %809 = getelementptr inbounds nuw i8, ptr %792, i64 8
  br label %810

810:                                              ; preds = %814, %803
  %811 = phi i64 [ %808, %803 ], [ %824, %814 ]
  %812 = phi i64 [ %806, %803 ], [ %825, %814 ]
  %813 = icmp slt i64 %812, %811
  br i1 %813, label %814, label %.loopexit.i278

814:                                              ; preds = %810
  %815 = sub i64 %811, %812
  %816 = sdiv i64 %815, 2
  %817 = add i64 %816, %812
  %818 = load ptr, ptr %809, align 8, !tbaa !64
  %819 = getelementptr inbounds i64, ptr %818, i64 %817
  %820 = load i64, ptr %819, align 8, !tbaa !31
  %821 = icmp eq i64 %820, 1
  %822 = icmp slt i64 %820, 1
  %823 = add i64 %817, 1
  %824 = select i1 %822, i64 %811, i64 %817
  %825 = select i1 %822, i64 %823, i64 %812
  br i1 %821, label %826, label %810, !llvm.loop !65

826:                                              ; preds = %814
  %827 = icmp sgt i64 %817, -1
  br i1 %827, label %828, label %.loopexit.i278

828:                                              ; preds = %826
  %829 = getelementptr inbounds nuw i8, ptr %792, i64 16
  %830 = load ptr, ptr %829, align 8, !tbaa !66
  %831 = mul i64 %817, %794
  %832 = getelementptr inbounds i8, ptr %830, i64 %831
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %47, ptr align 1 %832, i64 %794, i1 false)
  br label %buchar_sparsematrix_get.exit279

.loopexit.i278:                                   ; preds = %810, %826
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %47, i8 0, i64 %794, i1 false)
  br label %buchar_sparsematrix_get.exit279

buchar_sparsematrix_get.exit279:                  ; preds = %828, %.loopexit.i278
  %.0..0..0..fca.0.load26 = load double, ptr %47, align 8
  %.8..8..8..fca.1.gep28.sroa_idx = getelementptr inbounds nuw i8, ptr %47, i64 8
  %.8..8..8..fca.1.load29 = load double, ptr %.8..8..8..fca.1.gep28.sroa_idx, align 8
  %833 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.0..0..0..fca.0.load26) #29
  %834 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.8..8..8..fca.1.load29) #29
  %putchar.i280 = tail call i32 @putchar(i32 105)
  %putchar.i281 = tail call i32 @putchar(i32 10)
  %835 = load ptr, ptr @complex_matrix, align 8
  %836 = getelementptr inbounds nuw i8, ptr %835, i64 24
  %837 = load i64, ptr %836, align 4
  %838 = getelementptr inbounds nuw i8, ptr %835, i64 32
  %839 = load i64, ptr %838, align 4
  %840 = load ptr, ptr %835, align 8
  %841 = getelementptr inbounds nuw i8, ptr %835, i64 8
  %842 = load ptr, ptr %841, align 8
  %843 = getelementptr inbounds nuw i8, ptr %835, i64 16
  %844 = load ptr, ptr %843, align 8
  call void @buchar_linalg_sptranspose_c128(ptr nonnull %48, ptr nonnull %49, ptr nonnull %50, ptr nonnull %51, ptr nonnull %52, ptr %840, ptr %842, ptr %844, i64 %837, i64 %839, i64 0)
  %845 = load i32, ptr %48, align 8
  %.not180 = icmp eq i32 %845, 0
  br i1 %.not180, label %linalg.status.ok25, label %linalg.status.err24

linalg.status.err24:                              ; preds = %buchar_sparsematrix_get.exit279
  %846 = getelementptr inbounds nuw i8, ptr %48, i64 8
  %847 = load i64, ptr %846, align 8
  tail call void @buchar_linalg_status_error(ptr nonnull @.str.lit.642, i32 %845, i64 %847)
  unreachable

linalg.status.ok25:                               ; preds = %buchar_sparsematrix_get.exit279
  %848 = load ptr, ptr %49, align 8
  %849 = load ptr, ptr %50, align 8
  %850 = load ptr, ptr %51, align 8
  %851 = load i64, ptr %52, align 8
  %852 = tail call ptr @buchar_sparsematrix_adopt(ptr %848, ptr %849, ptr %850, i64 %839, i64 %837, i64 %851, i64 16)
  store ptr %852, ptr @transposed, align 8
  %853 = load ptr, ptr @complex_matrix, align 8
  %854 = getelementptr inbounds nuw i8, ptr %853, i64 24
  %855 = load i64, ptr %854, align 4
  %856 = getelementptr inbounds nuw i8, ptr %853, i64 32
  %857 = load i64, ptr %856, align 4
  %858 = load ptr, ptr %853, align 8
  %859 = getelementptr inbounds nuw i8, ptr %853, i64 8
  %860 = load ptr, ptr %859, align 8
  %861 = getelementptr inbounds nuw i8, ptr %853, i64 16
  %862 = load ptr, ptr %861, align 8
  call void @buchar_linalg_sptranspose_c128(ptr nonnull %53, ptr nonnull %54, ptr nonnull %55, ptr nonnull %56, ptr nonnull %57, ptr %858, ptr %860, ptr %862, i64 %855, i64 %857, i64 1)
  %863 = load i32, ptr %53, align 8
  %.not181 = icmp eq i32 %863, 0
  br i1 %.not181, label %linalg.status.ok27, label %linalg.status.err26

linalg.status.err26:                              ; preds = %linalg.status.ok25
  %864 = getelementptr inbounds nuw i8, ptr %53, i64 8
  %865 = load i64, ptr %864, align 8
  tail call void @buchar_linalg_status_error(ptr nonnull @.str.lit.675, i32 %863, i64 %865)
  unreachable

linalg.status.ok27:                               ; preds = %linalg.status.ok25
  %866 = load ptr, ptr %54, align 8
  %867 = load ptr, ptr %55, align 8
  %868 = load ptr, ptr %56, align 8
  %869 = load i64, ptr %57, align 8
  %870 = tail call ptr @buchar_sparsematrix_adopt(ptr %866, ptr %867, ptr %868, i64 %857, i64 %855, i64 %869, i64 16)
  store ptr %870, ptr @adjointed, align 8
  %871 = load ptr, ptr @transposed, align 8
  %872 = getelementptr inbounds nuw i8, ptr %871, i64 48
  %873 = load i64, ptr %872, align 8, !tbaa !59
  %874 = getelementptr inbounds nuw i8, ptr %871, i64 24
  %875 = load i64, ptr %874, align 8, !tbaa !61
  %876 = icmp slt i64 %875, 2
  br i1 %876, label %881, label %877

877:                                              ; preds = %linalg.status.ok27
  %878 = getelementptr inbounds nuw i8, ptr %871, i64 32
  %879 = load i64, ptr %878, align 8, !tbaa !62
  %880 = icmp sgt i64 %879, 0
  br i1 %880, label %882, label %881

881:                                              ; preds = %877, %linalg.status.ok27
  tail call void @buchar_sparse_index_error(i64 noundef 1, i64 noundef 0) #29
  unreachable

882:                                              ; preds = %877
  %883 = load ptr, ptr %871, align 8, !tbaa !63
  %884 = getelementptr inbounds nuw i8, ptr %883, i64 8
  %885 = load i64, ptr %884, align 8, !tbaa !31
  %886 = getelementptr i8, ptr %883, i64 16
  %887 = load i64, ptr %886, align 8, !tbaa !31
  %888 = getelementptr inbounds nuw i8, ptr %871, i64 8
  br label %889

889:                                              ; preds = %893, %882
  %890 = phi i64 [ %887, %882 ], [ %903, %893 ]
  %891 = phi i64 [ %885, %882 ], [ %904, %893 ]
  %892 = icmp slt i64 %891, %890
  br i1 %892, label %893, label %.loopexit.i282

893:                                              ; preds = %889
  %894 = sub i64 %890, %891
  %895 = sdiv i64 %894, 2
  %896 = add i64 %895, %891
  %897 = load ptr, ptr %888, align 8, !tbaa !64
  %898 = getelementptr inbounds i64, ptr %897, i64 %896
  %899 = load i64, ptr %898, align 8, !tbaa !31
  %900 = icmp eq i64 %899, 0
  %901 = icmp slt i64 %899, 0
  %902 = add i64 %896, 1
  %903 = select i1 %901, i64 %890, i64 %896
  %904 = select i1 %901, i64 %902, i64 %891
  br i1 %900, label %905, label %889, !llvm.loop !65

905:                                              ; preds = %893
  %906 = icmp sgt i64 %896, -1
  br i1 %906, label %907, label %.loopexit.i282

907:                                              ; preds = %905
  %908 = getelementptr inbounds nuw i8, ptr %871, i64 16
  %909 = load ptr, ptr %908, align 8, !tbaa !66
  %910 = mul i64 %896, %873
  %911 = getelementptr inbounds i8, ptr %909, i64 %910
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %58, ptr align 1 %911, i64 %873, i1 false)
  br label %buchar_sparsematrix_get.exit283

.loopexit.i282:                                   ; preds = %889, %905
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %58, i8 0, i64 %873, i1 false)
  br label %buchar_sparsematrix_get.exit283

buchar_sparsematrix_get.exit283:                  ; preds = %907, %.loopexit.i282
  %.0..0..0..fca.0.load20 = load double, ptr %58, align 8
  %.8..8..8..fca.1.gep22.sroa_idx = getelementptr inbounds nuw i8, ptr %58, i64 8
  %.8..8..8..fca.1.load23 = load double, ptr %.8..8..8..fca.1.gep22.sroa_idx, align 8
  %912 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.0..0..0..fca.0.load20) #29
  %913 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.8..8..8..fca.1.load23) #29
  %putchar.i284 = tail call i32 @putchar(i32 105)
  %putchar.i285 = tail call i32 @putchar(i32 10)
  %914 = load ptr, ptr @adjointed, align 8
  %915 = getelementptr inbounds nuw i8, ptr %914, i64 48
  %916 = load i64, ptr %915, align 8, !tbaa !59
  %917 = getelementptr inbounds nuw i8, ptr %914, i64 24
  %918 = load i64, ptr %917, align 8, !tbaa !61
  %919 = icmp slt i64 %918, 2
  br i1 %919, label %924, label %920

920:                                              ; preds = %buchar_sparsematrix_get.exit283
  %921 = getelementptr inbounds nuw i8, ptr %914, i64 32
  %922 = load i64, ptr %921, align 8, !tbaa !62
  %923 = icmp sgt i64 %922, 0
  br i1 %923, label %925, label %924

924:                                              ; preds = %920, %buchar_sparsematrix_get.exit283
  tail call void @buchar_sparse_index_error(i64 noundef 1, i64 noundef 0) #29
  unreachable

925:                                              ; preds = %920
  %926 = load ptr, ptr %914, align 8, !tbaa !63
  %927 = getelementptr inbounds nuw i8, ptr %926, i64 8
  %928 = load i64, ptr %927, align 8, !tbaa !31
  %929 = getelementptr i8, ptr %926, i64 16
  %930 = load i64, ptr %929, align 8, !tbaa !31
  %931 = getelementptr inbounds nuw i8, ptr %914, i64 8
  br label %932

932:                                              ; preds = %936, %925
  %933 = phi i64 [ %930, %925 ], [ %946, %936 ]
  %934 = phi i64 [ %928, %925 ], [ %947, %936 ]
  %935 = icmp slt i64 %934, %933
  br i1 %935, label %936, label %.loopexit.i286

936:                                              ; preds = %932
  %937 = sub i64 %933, %934
  %938 = sdiv i64 %937, 2
  %939 = add i64 %938, %934
  %940 = load ptr, ptr %931, align 8, !tbaa !64
  %941 = getelementptr inbounds i64, ptr %940, i64 %939
  %942 = load i64, ptr %941, align 8, !tbaa !31
  %943 = icmp eq i64 %942, 0
  %944 = icmp slt i64 %942, 0
  %945 = add i64 %939, 1
  %946 = select i1 %944, i64 %933, i64 %939
  %947 = select i1 %944, i64 %945, i64 %934
  br i1 %943, label %948, label %932, !llvm.loop !65

948:                                              ; preds = %936
  %949 = icmp sgt i64 %939, -1
  br i1 %949, label %950, label %.loopexit.i286

950:                                              ; preds = %948
  %951 = getelementptr inbounds nuw i8, ptr %914, i64 16
  %952 = load ptr, ptr %951, align 8, !tbaa !66
  %953 = mul i64 %939, %916
  %954 = getelementptr inbounds i8, ptr %952, i64 %953
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %59, ptr align 1 %954, i64 %916, i1 false)
  br label %buchar_sparsematrix_get.exit287

.loopexit.i286:                                   ; preds = %932, %948
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %59, i8 0, i64 %916, i1 false)
  br label %buchar_sparsematrix_get.exit287

buchar_sparsematrix_get.exit287:                  ; preds = %950, %.loopexit.i286
  %.0..0..0..fca.0.load = load double, ptr %59, align 8
  %.8..8..8..fca.1.gep.sroa_idx = getelementptr inbounds nuw i8, ptr %59, i64 8
  %.8..8..8..fca.1.load = load double, ptr %.8..8..8..fca.1.gep.sroa_idx, align 8
  %955 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.0..0..0..fca.0.load) #29
  %956 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.8..8..8..fca.1.load) #29
  %putchar.i288 = tail call i32 @putchar(i32 105)
  %putchar.i289 = tail call i32 @putchar(i32 10)
  %957 = tail call ptr @buchar_dynarray_new(i64 1, i64 16)
  %958 = getelementptr inbounds nuw i8, ptr %957, i64 8
  %959 = load ptr, ptr %958, align 8, !tbaa !32
  store i64 2, ptr %959, align 8, !tbaa !31
  tail call void @buchar_dynarray_commit(ptr nonnull %957)
  %960 = load ptr, ptr %957, align 8, !tbaa !34
  %961 = getelementptr inbounds nuw i8, ptr %957, i64 32
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %960, i8 0, i64 16, i1 false)
  %962 = load ptr, ptr %957, align 8, !tbaa !34
  %963 = load i64, ptr %961, align 8, !tbaa !35
  %964 = getelementptr inbounds i8, ptr %962, i64 %963
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %964, i8 0, i64 16, i1 false)
  store ptr %957, ptr @product_into, align 8
  %965 = load ptr, ptr @integer_matrix, align 8
  %966 = load ptr, ptr @complex_vector, align 8
  %967 = getelementptr inbounds nuw i8, ptr %966, i64 8
  %968 = load ptr, ptr %967, align 8, !tbaa !32
  %969 = load i64, ptr %968, align 8, !tbaa !31
  %970 = getelementptr inbounds nuw i8, ptr %965, i64 32
  %971 = load i64, ptr %970, align 4
  %.not194 = icmp eq i64 %969, %971
  br i1 %.not194, label %linalg.extent.ok29, label %linalg.extent.err28

linalg.extent.err28:                              ; preds = %buchar_sparsematrix_get.exit287
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.745, ptr nonnull @.str.lit.819, i64 %971, i64 %969)
  unreachable

linalg.extent.ok29:                               ; preds = %buchar_sparsematrix_get.exit287
  %972 = getelementptr inbounds nuw i8, ptr %965, i64 24
  %973 = load i64, ptr %972, align 4
  %974 = load ptr, ptr %958, align 8, !tbaa !32
  %975 = load i64, ptr %974, align 8, !tbaa !31
  %.not195 = icmp eq i64 %975, %973
  br i1 %.not195, label %linalg.extent.ok31, label %linalg.extent.err30

linalg.extent.err30:                              ; preds = %linalg.extent.ok29
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.745, ptr nonnull @.str.lit.826, i64 %973, i64 %975)
  unreachable

linalg.extent.ok31:                               ; preds = %linalg.extent.ok29
  %976 = load ptr, ptr %957, align 8, !tbaa !34
  %977 = load ptr, ptr %965, align 8
  %978 = getelementptr inbounds nuw i8, ptr %965, i64 8
  %979 = load ptr, ptr %978, align 8
  %980 = getelementptr inbounds nuw i8, ptr %965, i64 16
  %981 = load ptr, ptr %980, align 8
  %982 = load ptr, ptr %966, align 8, !tbaa !34
  tail call void @llvm.experimental.noalias.scope.decl(metadata !67)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !70)
  %983 = icmp sgt i64 %973, 0
  br i1 %983, label %984, label %buchar_linalg_spmv_c128.exit292.thread

984:                                              ; preds = %linalg.extent.ok31
  %985 = load i64, ptr %977, align 8, !tbaa !31, !alias.scope !67, !noalias !70
  br label %986

986:                                              ; preds = %.loopexit.i290, %984
  %987 = phi i64 [ %991, %.loopexit.i290 ], [ %985, %984 ]
  %988 = phi i64 [ %989, %.loopexit.i290 ], [ 0, %984 ]
  %989 = add nuw nsw i64 %988, 1
  %990 = getelementptr inbounds nuw i64, ptr %977, i64 %989
  %991 = load i64, ptr %990, align 8, !tbaa !31, !alias.scope !67, !noalias !70
  %992 = icmp slt i64 %987, %991
  br i1 %992, label %.preheader.i291, label %.loopexit.i290

.loopexit.i290:                                   ; preds = %.preheader.i291, %986
  %993 = phi <2 x double> [ zeroinitializer, %986 ], [ %1018, %.preheader.i291 ]
  %994 = getelementptr inbounds nuw { double, double }, ptr %976, i64 %988
  store <2 x double> %993, ptr %994, align 8, !tbaa !41, !noalias !72
  %995 = icmp eq i64 %989, %973
  br i1 %995, label %buchar_dynarray_addr1.exit293, label %986, !llvm.loop !44

.preheader.i291:                                  ; preds = %986, %.preheader.i291
  %996 = phi i64 [ %1019, %.preheader.i291 ], [ %987, %986 ]
  %997 = phi <2 x double> [ %1018, %.preheader.i291 ], [ zeroinitializer, %986 ]
  %998 = getelementptr inbounds i64, ptr %981, i64 %996
  %999 = load i64, ptr %998, align 8, !tbaa !31, !noalias !73
  %1000 = sitofp i64 %999 to double
  %1001 = insertelement <2 x double> <double poison, double 0.000000e+00>, double %1000, i64 0
  %1002 = getelementptr inbounds i64, ptr %979, i64 %996
  %1003 = load i64, ptr %1002, align 8, !tbaa !31, !alias.scope !70, !noalias !67
  %1004 = getelementptr inbounds { double, double }, ptr %982, i64 %1003
  %1005 = load double, ptr %1004, align 8, !tbaa !41, !noalias !72
  %1006 = getelementptr inbounds nuw i8, ptr %1004, i64 8
  %1007 = load double, ptr %1006, align 8, !tbaa !41, !noalias !72
  %1008 = insertelement <2 x double> poison, double %1005, i64 0
  %1009 = shufflevector <2 x double> %1008, <2 x double> poison, <2 x i32> zeroinitializer
  %1010 = fmul <2 x double> %1001, %1009
  %1011 = insertelement <2 x double> poison, double %1007, i64 0
  %1012 = shufflevector <2 x double> %1001, <2 x double> poison, <2 x i32> <i32 1, i32 0>
  %1013 = shufflevector <2 x double> %1011, <2 x double> poison, <2 x i32> zeroinitializer
  %1014 = fmul <2 x double> %1012, %1013
  %1015 = fsub <2 x double> %1010, %1014
  %1016 = fadd <2 x double> %1010, %1014
  %1017 = shufflevector <2 x double> %1015, <2 x double> %1016, <2 x i32> <i32 0, i32 3>
  %1018 = fadd <2 x double> %997, %1017
  %1019 = add nsw i64 %996, 1
  %1020 = icmp eq i64 %1019, %991
  br i1 %1020, label %.loopexit.i290, label %.preheader.i291, !llvm.loop !49

buchar_linalg_spmv_c128.exit292.thread:           ; preds = %linalg.extent.ok31
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 0, i64 noundef %973)
  unreachable

buchar_dynarray_addr1.exit293:                    ; preds = %.loopexit.i290
  %.unpack196 = load double, ptr %976, align 8
  %.elt197 = getelementptr inbounds nuw i8, ptr %976, i64 8
  %.unpack198 = load double, ptr %.elt197, align 8
  %1021 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack196) #29
  %1022 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack198) #29
  %putchar.i294 = tail call i32 @putchar(i32 105)
  %putchar.i295 = tail call i32 @putchar(i32 10)
  %1023 = load ptr, ptr @product_into, align 8
  %1024 = getelementptr inbounds nuw i8, ptr %1023, i64 8
  %1025 = load ptr, ptr %1024, align 8, !tbaa !32
  %1026 = load i64, ptr %1025, align 8, !tbaa !31
  %1027 = icmp sgt i64 %1026, 1
  br i1 %1027, label %buchar_dynarray_addr1.exit296, label %1028

1028:                                             ; preds = %buchar_dynarray_addr1.exit293
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 1, i64 noundef %1026)
  unreachable

buchar_dynarray_addr1.exit296:                    ; preds = %buchar_dynarray_addr1.exit293
  %1029 = load ptr, ptr %1023, align 8, !tbaa !34
  %1030 = getelementptr inbounds nuw i8, ptr %1023, i64 32
  %1031 = load i64, ptr %1030, align 8, !tbaa !35
  %1032 = getelementptr inbounds i8, ptr %1029, i64 %1031
  %.unpack201 = load double, ptr %1032, align 8
  %.elt202 = getelementptr inbounds nuw i8, ptr %1032, i64 8
  %.unpack203 = load double, ptr %.elt202, align 8
  %1033 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack201) #29
  %1034 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack203) #29
  %putchar.i297 = tail call i32 @putchar(i32 105)
  %putchar.i298 = tail call i32 @putchar(i32 10)
  %1035 = tail call ptr @buchar_dynarray_new(i64 1, i64 16)
  %1036 = getelementptr inbounds nuw i8, ptr %1035, i64 8
  %1037 = load ptr, ptr %1036, align 8, !tbaa !32
  store i64 2, ptr %1037, align 8, !tbaa !31
  tail call void @buchar_dynarray_commit(ptr nonnull %1035)
  %1038 = load ptr, ptr %1035, align 8, !tbaa !34
  %1039 = getelementptr inbounds nuw i8, ptr %1035, i64 32
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %1038, i8 0, i64 16, i1 false)
  %1040 = load ptr, ptr %1035, align 8, !tbaa !34
  %1041 = load i64, ptr %1039, align 8, !tbaa !35
  %1042 = getelementptr inbounds i8, ptr %1040, i64 %1041
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %1042, i8 0, i64 16, i1 false)
  store ptr %1035, ptr @transpose_into, align 8
  %1043 = load ptr, ptr @complex_matrix, align 8
  %1044 = load ptr, ptr @integer_vector, align 8
  %1045 = getelementptr inbounds nuw i8, ptr %1044, i64 8
  %1046 = load ptr, ptr %1045, align 8, !tbaa !32
  %1047 = load i64, ptr %1046, align 8, !tbaa !31
  %1048 = getelementptr inbounds nuw i8, ptr %1043, i64 24
  %1049 = load i64, ptr %1048, align 4
  %.not214 = icmp eq i64 %1047, %1049
  br i1 %.not214, label %linalg.extent.ok33, label %linalg.extent.err32

linalg.extent.err32:                              ; preds = %buchar_dynarray_addr1.exit296
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.832, ptr nonnull @.str.lit.819, i64 %1049, i64 %1047)
  unreachable

linalg.extent.ok33:                               ; preds = %buchar_dynarray_addr1.exit296
  %1050 = getelementptr inbounds nuw i8, ptr %1043, i64 32
  %1051 = load i64, ptr %1050, align 4
  %1052 = load ptr, ptr %1036, align 8, !tbaa !32
  %1053 = load i64, ptr %1052, align 8, !tbaa !31
  %.not215 = icmp eq i64 %1053, %1051
  br i1 %.not215, label %linalg.extent.ok35, label %linalg.extent.err34

linalg.extent.err34:                              ; preds = %linalg.extent.ok33
  tail call void @buchar_linalg_extent_error(ptr nonnull @.str.lit.832, ptr nonnull @.str.lit.826, i64 %1051, i64 %1053)
  unreachable

linalg.extent.ok35:                               ; preds = %linalg.extent.ok33
  %1054 = load ptr, ptr %1044, align 8, !tbaa !34
  %1055 = load ptr, ptr %1035, align 8, !tbaa !34
  %1056 = icmp slt i64 %1047, 1
  %1057 = icmp slt i64 %1051, 1
  %1058 = or i1 %1056, %1057
  br i1 %1058, label %buchar_linalg_require_no_overlap.exit, label %1059

1059:                                             ; preds = %linalg.extent.ok35
  %1060 = ptrtoint ptr %1054 to i64
  %1061 = ptrtoint ptr %1055 to i64
  %1062 = sub i64 %1060, %1061
  %1063 = and i64 %1062, 15
  %1064 = icmp eq i64 %1063, 0
  %min.iters.check = icmp ult i64 %1047, 4
  br i1 %min.iters.check, label %scalar.ph.preheader, label %vector.ph

vector.ph:                                        ; preds = %1059
  %n.vec = and i64 %1047, 9223372036854775804
  %broadcast.splatinsert = insertelement <4 x i64> poison, i64 %1062, i64 0
  %broadcast.splat = shufflevector <4 x i64> %broadcast.splatinsert, <4 x i64> poison, <4 x i32> zeroinitializer
  %broadcast.splatinsert751 = insertelement <4 x i1> poison, i1 %1064, i64 0
  %broadcast.splat752 = shufflevector <4 x i1> %broadcast.splatinsert751, <4 x i1> poison, <4 x i32> zeroinitializer
  %broadcast.splatinsert753 = insertelement <4 x i64> poison, i64 %1051, i64 0
  %broadcast.splat754 = shufflevector <4 x i64> %broadcast.splatinsert753, <4 x i64> poison, <4 x i32> zeroinitializer
  br label %vector.body

vector.body:                                      ; preds = %vector.body, %vector.ph
  %index = phi i64 [ 0, %vector.ph ], [ %index.next, %vector.body ]
  %vec.ind = phi <4 x i64> [ <i64 0, i64 1, i64 2, i64 3>, %vector.ph ], [ %vec.ind.next, %vector.body ]
  %1065 = shl <4 x i64> %vec.ind, splat (i64 4)
  %1066 = add <4 x i64> %broadcast.splat, %1065
  %1067 = sdiv <4 x i64> %1066, splat (i64 16)
  %1068 = icmp ult <4 x i64> %1067, %broadcast.splat754
  %1069 = and <4 x i1> %broadcast.splat752, %1068
  %index.next = add nuw i64 %index, 4
  %1070 = freeze <4 x i1> %1069
  %1071 = bitcast <4 x i1> %1070 to i4
  %1072 = icmp ne i4 %1071, 0
  %1073 = icmp eq i64 %index.next, %n.vec
  %vec.ind.next = add nuw nsw <4 x i64> %vec.ind, splat (i64 4)
  %1074 = or i1 %1072, %1073
  br i1 %1074, label %middle.split, label %vector.body, !llvm.loop !76

middle.split:                                     ; preds = %vector.body
  br i1 %1072, label %vector.early.exit, label %middle.block

middle.block:                                     ; preds = %middle.split
  %cmp.n = icmp eq i64 %1047, %n.vec
  br i1 %cmp.n, label %buchar_linalg_require_no_overlap.exit, label %scalar.ph.preheader

scalar.ph.preheader:                              ; preds = %1059, %middle.block
  %.ph = phi i64 [ 0, %1059 ], [ %n.vec, %middle.block ]
  br label %scalar.ph

scalar.ph:                                        ; preds = %scalar.ph.preheader, %1083
  %1075 = phi i64 [ %1084, %1083 ], [ %.ph, %scalar.ph.preheader ]
  %1076 = shl i64 %1075, 4
  %1077 = add i64 %1062, %1076
  %1078 = sdiv i64 %1077, 16
  %1079 = icmp ult i64 %1078, %1051
  %1080 = and i1 %1064, %1079
  br i1 %1080, label %vector.early.exit, label %1083

vector.early.exit:                                ; preds = %scalar.ph, %middle.split
  %1081 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.135, ptr noundef nonnull @.str.2.120) #29
  %1082 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.135, ptr noundef nonnull @.str.lit.832) #29
  %puts.i = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #30
  unreachable

1083:                                             ; preds = %scalar.ph
  %1084 = add nuw nsw i64 %1075, 1
  %1085 = icmp eq i64 %1084, %1047
  br i1 %1085, label %buchar_linalg_require_no_overlap.exit, label %scalar.ph, !llvm.loop !79

buchar_linalg_require_no_overlap.exit:            ; preds = %1083, %middle.block, %linalg.extent.ok35
  %1086 = load ptr, ptr %1043, align 8
  %1087 = getelementptr inbounds nuw i8, ptr %1043, i64 8
  %1088 = load ptr, ptr %1087, align 8
  %1089 = getelementptr inbounds nuw i8, ptr %1043, i64 16
  %1090 = load ptr, ptr %1089, align 8
  tail call void @llvm.experimental.noalias.scope.decl(metadata !80)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !83)
  %1091 = icmp sgt i64 %1051, 0
  br i1 %1091, label %1092, label %.loopexit6.i

1092:                                             ; preds = %buchar_linalg_require_no_overlap.exit
  %1093 = and i64 %1051, 7
  %1094 = icmp samesign ult i64 %1051, 8
  br i1 %1094, label %.loopexit6.i.loopexit, label %1095

1095:                                             ; preds = %1092
  %1096 = and i64 %1051, 9223372036854775800
  br label %1104

1097:                                             ; preds = %1104
  %1098 = icmp eq i64 %1093, 0
  br i1 %1098, label %.loopexit6.i, label %.loopexit6.i.loopexit

.loopexit6.i.loopexit:                            ; preds = %1097, %1092
  %1099 = phi i64 [ 0, %1092 ], [ %1096, %1097 ]
  %1100 = icmp ne i64 %1093, 0
  tail call void @llvm.assume(i1 %1100)
  %1101 = shl i64 %1099, 4
  %scevgep = getelementptr nuw i8, ptr %1055, i64 %1101
  %1102 = shl nuw nsw i64 %1093, 4
  tail call void @llvm.memset.p0.i64(ptr align 8 %scevgep, i8 0, i64 %1102, i1 false), !noalias !85
  br label %.loopexit6.i

.loopexit6.i:                                     ; preds = %.loopexit6.i.loopexit, %1097, %buchar_linalg_require_no_overlap.exit
  %1103 = icmp sgt i64 %1047, 0
  br i1 %1103, label %.preheader.i300.preheader, label %buchar_linalg_spmvt_c128.exit

.preheader.i300.preheader:                        ; preds = %.loopexit6.i
  %.pre = load i64, ptr %1086, align 8, !tbaa !31, !alias.scope !80, !noalias !83
  br label %.preheader.i300

1104:                                             ; preds = %1104, %1095
  %1105 = phi i64 [ 0, %1095 ], [ %1107, %1104 ]
  %1106 = getelementptr inbounds nuw { double, double }, ptr %1055, i64 %1105
  %1107 = add nuw nsw i64 %1105, 8
  %1108 = icmp eq i64 %1107, %1096
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(128) %1106, i8 0, i64 128, i1 false)
  br i1 %1108, label %1097, label %1104, !llvm.loop !86

.loopexit.i301:                                   ; preds = %1122, %.preheader.i300
  %1109 = icmp eq i64 %1116, %1047
  br i1 %1109, label %buchar_linalg_spmvt_c128.exit, label %.preheader.i300, !llvm.loop !87

.preheader.i300:                                  ; preds = %.preheader.i300.preheader, %.loopexit.i301
  %1110 = phi i64 [ %1118, %.loopexit.i301 ], [ %.pre, %.preheader.i300.preheader ]
  %1111 = phi i64 [ %1116, %.loopexit.i301 ], [ 0, %.preheader.i300.preheader ]
  %1112 = getelementptr inbounds nuw i64, ptr %1054, i64 %1111
  %1113 = load i64, ptr %1112, align 8, !tbaa !31, !noalias !88
  %1114 = sitofp i64 %1113 to double
  %1115 = insertelement <2 x double> <double poison, double 0.000000e+00>, double %1114, i64 0
  %1116 = add nuw nsw i64 %1111, 1
  %1117 = getelementptr inbounds nuw i64, ptr %1086, i64 %1116
  %1118 = load i64, ptr %1117, align 8, !tbaa !31, !alias.scope !80, !noalias !83
  %1119 = icmp slt i64 %1110, %1118
  br i1 %1119, label %1120, label %.loopexit.i301

1120:                                             ; preds = %.preheader.i300
  %1121 = shufflevector <2 x double> %1115, <2 x double> poison, <2 x i32> <i32 1, i32 0>
  br label %1122

1122:                                             ; preds = %1122, %1120
  %1123 = phi i64 [ %1142, %1122 ], [ %1110, %1120 ]
  %1124 = getelementptr inbounds { double, double }, ptr %1090, i64 %1123
  %1125 = load double, ptr %1124, align 8, !tbaa !41, !noalias !85
  %1126 = getelementptr inbounds nuw i8, ptr %1124, i64 8
  %1127 = load double, ptr %1126, align 8, !tbaa !41, !noalias !85
  %1128 = getelementptr inbounds i64, ptr %1088, i64 %1123
  %1129 = load i64, ptr %1128, align 8, !tbaa !31, !alias.scope !83, !noalias !80
  %1130 = getelementptr inbounds { double, double }, ptr %1055, i64 %1129
  %1131 = insertelement <2 x double> poison, double %1125, i64 0
  %1132 = shufflevector <2 x double> %1131, <2 x double> poison, <2 x i32> zeroinitializer
  %1133 = fmul <2 x double> %1115, %1132
  %1134 = insertelement <2 x double> poison, double %1127, i64 0
  %1135 = shufflevector <2 x double> %1134, <2 x double> poison, <2 x i32> zeroinitializer
  %1136 = fmul <2 x double> %1121, %1135
  %1137 = fsub <2 x double> %1133, %1136
  %1138 = fadd <2 x double> %1133, %1136
  %1139 = shufflevector <2 x double> %1137, <2 x double> %1138, <2 x i32> <i32 0, i32 3>
  %1140 = load <2 x double>, ptr %1130, align 8, !tbaa !41, !noalias !85
  %1141 = fadd <2 x double> %1140, %1139
  store <2 x double> %1141, ptr %1130, align 8, !tbaa !41, !noalias !85
  %1142 = add nsw i64 %1123, 1
  %1143 = icmp eq i64 %1142, %1118
  br i1 %1143, label %.loopexit.i301, label %1122, !llvm.loop !91

buchar_linalg_spmvt_c128.exit:                    ; preds = %.loopexit.i301, %.loopexit6.i
  %1144 = load ptr, ptr %1036, align 8, !tbaa !32
  %1145 = load i64, ptr %1144, align 8, !tbaa !31
  %1146 = icmp sgt i64 %1145, 0
  br i1 %1146, label %buchar_dynarray_addr1.exit302, label %1147

1147:                                             ; preds = %buchar_linalg_spmvt_c128.exit
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 0, i64 noundef %1145)
  unreachable

buchar_dynarray_addr1.exit302:                    ; preds = %buchar_linalg_spmvt_c128.exit
  %1148 = load ptr, ptr %1035, align 8, !tbaa !34
  %.unpack216 = load double, ptr %1148, align 8
  %.elt217 = getelementptr inbounds nuw i8, ptr %1148, i64 8
  %.unpack218 = load double, ptr %.elt217, align 8
  %1149 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack216) #29
  %1150 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack218) #29
  %putchar.i303 = tail call i32 @putchar(i32 105)
  %putchar.i304 = tail call i32 @putchar(i32 10)
  %1151 = load ptr, ptr @transpose_into, align 8
  %1152 = getelementptr inbounds nuw i8, ptr %1151, i64 8
  %1153 = load ptr, ptr %1152, align 8, !tbaa !32
  %1154 = load i64, ptr %1153, align 8, !tbaa !31
  %1155 = icmp sgt i64 %1154, 1
  br i1 %1155, label %buchar_dynarray_addr1.exit305, label %1156

1156:                                             ; preds = %buchar_dynarray_addr1.exit302
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 1, i64 noundef %1154)
  unreachable

buchar_dynarray_addr1.exit305:                    ; preds = %buchar_dynarray_addr1.exit302
  %1157 = load ptr, ptr %1151, align 8, !tbaa !34
  %1158 = getelementptr inbounds nuw i8, ptr %1151, i64 32
  %1159 = load i64, ptr %1158, align 8, !tbaa !35
  %1160 = getelementptr inbounds i8, ptr %1157, i64 %1159
  %.unpack221 = load double, ptr %1160, align 8
  %.elt222 = getelementptr inbounds nuw i8, ptr %1160, i64 8
  %.unpack223 = load double, ptr %.elt222, align 8
  %1161 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack221) #29
  %1162 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack223) #29
  %putchar.i306 = tail call i32 @putchar(i32 105)
  %putchar.i307 = tail call i32 @putchar(i32 10)
  %1163 = load ptr, ptr @complex_build, align 8
  %1164 = icmp eq ptr %1163, null
  br i1 %1164, label %bucle_arc_release.exit, label %do_release.i

do_release.i:                                     ; preds = %buchar_dynarray_addr1.exit305
  %hdr.i = getelementptr i8, ptr %1163, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 4
  %rc1.i = add i64 %rc.i, -1
  store i64 %rc1.i, ptr %hdr.i, align 4
  %1165 = icmp eq i64 %rc1.i, 0
  br i1 %1165, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %do_release.i
  %tidp.i = getelementptr i8, ptr %1163, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %1166 = add i32 %tid.i, -1
  %1167 = icmp ult i32 %1166, 63
  br i1 %1167, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %1168 = icmp eq ptr %desc.i, null
  br i1 %1168, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %1169 = icmp eq ptr %dtor.i, null
  br i1 %1169, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %1163)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @free(ptr %hdr.i)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %buchar_dynarray_addr1.exit305, %do_release.i, %skip_dtor.i
  %1170 = load ptr, ptr @complex_matrix, align 8
  %1171 = icmp eq ptr %1170, null
  br i1 %1171, label %bucle_arc_release.exit324, label %do_release.i308

do_release.i308:                                  ; preds = %bucle_arc_release.exit
  %hdr.i309 = getelementptr i8, ptr %1170, i64 -16
  %rc.i310 = load i64, ptr %hdr.i309, align 4
  %rc1.i311 = add i64 %rc.i310, -1
  store i64 %rc1.i311, ptr %hdr.i309, align 4
  %1172 = icmp eq i64 %rc1.i311, 0
  br i1 %1172, label %do_free.i312, label %bucle_arc_release.exit324

do_free.i312:                                     ; preds = %do_release.i308
  %tidp.i313 = getelementptr i8, ptr %1170, i64 -8
  %tid.i314 = load i32, ptr %tidp.i313, align 4
  %1173 = add i32 %tid.i314, -1
  %1174 = icmp ult i32 %1173, 63
  br i1 %1174, label %lookup_desc.i316, label %skip_dtor.i315

lookup_desc.i316:                                 ; preds = %do_free.i312
  %idx.i317 = zext nneg i32 %tid.i314 to i64
  %slot.i318 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i317
  %desc.i319 = load ptr, ptr %slot.i318, align 8
  %1175 = icmp eq ptr %desc.i319, null
  br i1 %1175, label %skip_dtor.i315, label %read_dtor.i320

read_dtor.i320:                                   ; preds = %lookup_desc.i316
  %dtorp.i321 = getelementptr inbounds nuw i8, ptr %desc.i319, i64 16
  %dtor.i322 = load ptr, ptr %dtorp.i321, align 8
  %1176 = icmp eq ptr %dtor.i322, null
  br i1 %1176, label %skip_dtor.i315, label %call_dtor.i323

call_dtor.i323:                                   ; preds = %read_dtor.i320
  tail call void %dtor.i322(ptr nonnull %1170)
  br label %skip_dtor.i315

skip_dtor.i315:                                   ; preds = %call_dtor.i323, %read_dtor.i320, %lookup_desc.i316, %do_free.i312
  tail call void @free(ptr %hdr.i309)
  br label %bucle_arc_release.exit324

bucle_arc_release.exit324:                        ; preds = %bucle_arc_release.exit, %do_release.i308, %skip_dtor.i315
  %1177 = load ptr, ptr @integer_build, align 8
  %1178 = icmp eq ptr %1177, null
  br i1 %1178, label %bucle_arc_release.exit341, label %do_release.i325

do_release.i325:                                  ; preds = %bucle_arc_release.exit324
  %hdr.i326 = getelementptr i8, ptr %1177, i64 -16
  %rc.i327 = load i64, ptr %hdr.i326, align 4
  %rc1.i328 = add i64 %rc.i327, -1
  store i64 %rc1.i328, ptr %hdr.i326, align 4
  %1179 = icmp eq i64 %rc1.i328, 0
  br i1 %1179, label %do_free.i329, label %bucle_arc_release.exit341

do_free.i329:                                     ; preds = %do_release.i325
  %tidp.i330 = getelementptr i8, ptr %1177, i64 -8
  %tid.i331 = load i32, ptr %tidp.i330, align 4
  %1180 = add i32 %tid.i331, -1
  %1181 = icmp ult i32 %1180, 63
  br i1 %1181, label %lookup_desc.i333, label %skip_dtor.i332

lookup_desc.i333:                                 ; preds = %do_free.i329
  %idx.i334 = zext nneg i32 %tid.i331 to i64
  %slot.i335 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i334
  %desc.i336 = load ptr, ptr %slot.i335, align 8
  %1182 = icmp eq ptr %desc.i336, null
  br i1 %1182, label %skip_dtor.i332, label %read_dtor.i337

read_dtor.i337:                                   ; preds = %lookup_desc.i333
  %dtorp.i338 = getelementptr inbounds nuw i8, ptr %desc.i336, i64 16
  %dtor.i339 = load ptr, ptr %dtorp.i338, align 8
  %1183 = icmp eq ptr %dtor.i339, null
  br i1 %1183, label %skip_dtor.i332, label %call_dtor.i340

call_dtor.i340:                                   ; preds = %read_dtor.i337
  tail call void %dtor.i339(ptr nonnull %1177)
  br label %skip_dtor.i332

skip_dtor.i332:                                   ; preds = %call_dtor.i340, %read_dtor.i337, %lookup_desc.i333, %do_free.i329
  tail call void @free(ptr %hdr.i326)
  br label %bucle_arc_release.exit341

bucle_arc_release.exit341:                        ; preds = %bucle_arc_release.exit324, %do_release.i325, %skip_dtor.i332
  %1184 = load ptr, ptr @integer_matrix, align 8
  %1185 = icmp eq ptr %1184, null
  br i1 %1185, label %bucle_arc_release.exit358, label %do_release.i342

do_release.i342:                                  ; preds = %bucle_arc_release.exit341
  %hdr.i343 = getelementptr i8, ptr %1184, i64 -16
  %rc.i344 = load i64, ptr %hdr.i343, align 4
  %rc1.i345 = add i64 %rc.i344, -1
  store i64 %rc1.i345, ptr %hdr.i343, align 4
  %1186 = icmp eq i64 %rc1.i345, 0
  br i1 %1186, label %do_free.i346, label %bucle_arc_release.exit358

do_free.i346:                                     ; preds = %do_release.i342
  %tidp.i347 = getelementptr i8, ptr %1184, i64 -8
  %tid.i348 = load i32, ptr %tidp.i347, align 4
  %1187 = add i32 %tid.i348, -1
  %1188 = icmp ult i32 %1187, 63
  br i1 %1188, label %lookup_desc.i350, label %skip_dtor.i349

lookup_desc.i350:                                 ; preds = %do_free.i346
  %idx.i351 = zext nneg i32 %tid.i348 to i64
  %slot.i352 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i351
  %desc.i353 = load ptr, ptr %slot.i352, align 8
  %1189 = icmp eq ptr %desc.i353, null
  br i1 %1189, label %skip_dtor.i349, label %read_dtor.i354

read_dtor.i354:                                   ; preds = %lookup_desc.i350
  %dtorp.i355 = getelementptr inbounds nuw i8, ptr %desc.i353, i64 16
  %dtor.i356 = load ptr, ptr %dtorp.i355, align 8
  %1190 = icmp eq ptr %dtor.i356, null
  br i1 %1190, label %skip_dtor.i349, label %call_dtor.i357

call_dtor.i357:                                   ; preds = %read_dtor.i354
  tail call void %dtor.i356(ptr nonnull %1184)
  br label %skip_dtor.i349

skip_dtor.i349:                                   ; preds = %call_dtor.i357, %read_dtor.i354, %lookup_desc.i350, %do_free.i346
  tail call void @free(ptr %hdr.i343)
  br label %bucle_arc_release.exit358

bucle_arc_release.exit358:                        ; preds = %bucle_arc_release.exit341, %do_release.i342, %skip_dtor.i349
  %1191 = load ptr, ptr @integer_vector, align 8
  %1192 = icmp eq ptr %1191, null
  br i1 %1192, label %bucle_arc_release.exit375, label %do_release.i359

do_release.i359:                                  ; preds = %bucle_arc_release.exit358
  %hdr.i360 = getelementptr i8, ptr %1191, i64 -16
  %rc.i361 = load i64, ptr %hdr.i360, align 4
  %rc1.i362 = add i64 %rc.i361, -1
  store i64 %rc1.i362, ptr %hdr.i360, align 4
  %1193 = icmp eq i64 %rc1.i362, 0
  br i1 %1193, label %do_free.i363, label %bucle_arc_release.exit375

do_free.i363:                                     ; preds = %do_release.i359
  %tidp.i364 = getelementptr i8, ptr %1191, i64 -8
  %tid.i365 = load i32, ptr %tidp.i364, align 4
  %1194 = add i32 %tid.i365, -1
  %1195 = icmp ult i32 %1194, 63
  br i1 %1195, label %lookup_desc.i367, label %skip_dtor.i366

lookup_desc.i367:                                 ; preds = %do_free.i363
  %idx.i368 = zext nneg i32 %tid.i365 to i64
  %slot.i369 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i368
  %desc.i370 = load ptr, ptr %slot.i369, align 8
  %1196 = icmp eq ptr %desc.i370, null
  br i1 %1196, label %skip_dtor.i366, label %read_dtor.i371

read_dtor.i371:                                   ; preds = %lookup_desc.i367
  %dtorp.i372 = getelementptr inbounds nuw i8, ptr %desc.i370, i64 16
  %dtor.i373 = load ptr, ptr %dtorp.i372, align 8
  %1197 = icmp eq ptr %dtor.i373, null
  br i1 %1197, label %skip_dtor.i366, label %call_dtor.i374

call_dtor.i374:                                   ; preds = %read_dtor.i371
  tail call void %dtor.i373(ptr nonnull %1191)
  br label %skip_dtor.i366

skip_dtor.i366:                                   ; preds = %call_dtor.i374, %read_dtor.i371, %lookup_desc.i367, %do_free.i363
  tail call void @free(ptr %hdr.i360)
  br label %bucle_arc_release.exit375

bucle_arc_release.exit375:                        ; preds = %bucle_arc_release.exit358, %do_release.i359, %skip_dtor.i366
  %1198 = load ptr, ptr @complex_vector, align 8
  %1199 = icmp eq ptr %1198, null
  br i1 %1199, label %bucle_arc_release.exit392, label %do_release.i376

do_release.i376:                                  ; preds = %bucle_arc_release.exit375
  %hdr.i377 = getelementptr i8, ptr %1198, i64 -16
  %rc.i378 = load i64, ptr %hdr.i377, align 4
  %rc1.i379 = add i64 %rc.i378, -1
  store i64 %rc1.i379, ptr %hdr.i377, align 4
  %1200 = icmp eq i64 %rc1.i379, 0
  br i1 %1200, label %do_free.i380, label %bucle_arc_release.exit392

do_free.i380:                                     ; preds = %do_release.i376
  %tidp.i381 = getelementptr i8, ptr %1198, i64 -8
  %tid.i382 = load i32, ptr %tidp.i381, align 4
  %1201 = add i32 %tid.i382, -1
  %1202 = icmp ult i32 %1201, 63
  br i1 %1202, label %lookup_desc.i384, label %skip_dtor.i383

lookup_desc.i384:                                 ; preds = %do_free.i380
  %idx.i385 = zext nneg i32 %tid.i382 to i64
  %slot.i386 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i385
  %desc.i387 = load ptr, ptr %slot.i386, align 8
  %1203 = icmp eq ptr %desc.i387, null
  br i1 %1203, label %skip_dtor.i383, label %read_dtor.i388

read_dtor.i388:                                   ; preds = %lookup_desc.i384
  %dtorp.i389 = getelementptr inbounds nuw i8, ptr %desc.i387, i64 16
  %dtor.i390 = load ptr, ptr %dtorp.i389, align 8
  %1204 = icmp eq ptr %dtor.i390, null
  br i1 %1204, label %skip_dtor.i383, label %call_dtor.i391

call_dtor.i391:                                   ; preds = %read_dtor.i388
  tail call void %dtor.i390(ptr nonnull %1198)
  br label %skip_dtor.i383

skip_dtor.i383:                                   ; preds = %call_dtor.i391, %read_dtor.i388, %lookup_desc.i384, %do_free.i380
  tail call void @free(ptr %hdr.i377)
  br label %bucle_arc_release.exit392

bucle_arc_release.exit392:                        ; preds = %bucle_arc_release.exit375, %do_release.i376, %skip_dtor.i383
  %1205 = load ptr, ptr @complex_product, align 8
  %1206 = icmp eq ptr %1205, null
  br i1 %1206, label %bucle_arc_release.exit409, label %do_release.i393

do_release.i393:                                  ; preds = %bucle_arc_release.exit392
  %hdr.i394 = getelementptr i8, ptr %1205, i64 -16
  %rc.i395 = load i64, ptr %hdr.i394, align 4
  %rc1.i396 = add i64 %rc.i395, -1
  store i64 %rc1.i396, ptr %hdr.i394, align 4
  %1207 = icmp eq i64 %rc1.i396, 0
  br i1 %1207, label %do_free.i397, label %bucle_arc_release.exit409

do_free.i397:                                     ; preds = %do_release.i393
  %tidp.i398 = getelementptr i8, ptr %1205, i64 -8
  %tid.i399 = load i32, ptr %tidp.i398, align 4
  %1208 = add i32 %tid.i399, -1
  %1209 = icmp ult i32 %1208, 63
  br i1 %1209, label %lookup_desc.i401, label %skip_dtor.i400

lookup_desc.i401:                                 ; preds = %do_free.i397
  %idx.i402 = zext nneg i32 %tid.i399 to i64
  %slot.i403 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i402
  %desc.i404 = load ptr, ptr %slot.i403, align 8
  %1210 = icmp eq ptr %desc.i404, null
  br i1 %1210, label %skip_dtor.i400, label %read_dtor.i405

read_dtor.i405:                                   ; preds = %lookup_desc.i401
  %dtorp.i406 = getelementptr inbounds nuw i8, ptr %desc.i404, i64 16
  %dtor.i407 = load ptr, ptr %dtorp.i406, align 8
  %1211 = icmp eq ptr %dtor.i407, null
  br i1 %1211, label %skip_dtor.i400, label %call_dtor.i408

call_dtor.i408:                                   ; preds = %read_dtor.i405
  tail call void %dtor.i407(ptr nonnull %1205)
  br label %skip_dtor.i400

skip_dtor.i400:                                   ; preds = %call_dtor.i408, %read_dtor.i405, %lookup_desc.i401, %do_free.i397
  tail call void @free(ptr %hdr.i394)
  br label %bucle_arc_release.exit409

bucle_arc_release.exit409:                        ; preds = %bucle_arc_release.exit392, %do_release.i393, %skip_dtor.i400
  %1212 = load ptr, ptr @mixed_product, align 8
  %1213 = icmp eq ptr %1212, null
  br i1 %1213, label %bucle_arc_release.exit426, label %do_release.i410

do_release.i410:                                  ; preds = %bucle_arc_release.exit409
  %hdr.i411 = getelementptr i8, ptr %1212, i64 -16
  %rc.i412 = load i64, ptr %hdr.i411, align 4
  %rc1.i413 = add i64 %rc.i412, -1
  store i64 %rc1.i413, ptr %hdr.i411, align 4
  %1214 = icmp eq i64 %rc1.i413, 0
  br i1 %1214, label %do_free.i414, label %bucle_arc_release.exit426

do_free.i414:                                     ; preds = %do_release.i410
  %tidp.i415 = getelementptr i8, ptr %1212, i64 -8
  %tid.i416 = load i32, ptr %tidp.i415, align 4
  %1215 = add i32 %tid.i416, -1
  %1216 = icmp ult i32 %1215, 63
  br i1 %1216, label %lookup_desc.i418, label %skip_dtor.i417

lookup_desc.i418:                                 ; preds = %do_free.i414
  %idx.i419 = zext nneg i32 %tid.i416 to i64
  %slot.i420 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i419
  %desc.i421 = load ptr, ptr %slot.i420, align 8
  %1217 = icmp eq ptr %desc.i421, null
  br i1 %1217, label %skip_dtor.i417, label %read_dtor.i422

read_dtor.i422:                                   ; preds = %lookup_desc.i418
  %dtorp.i423 = getelementptr inbounds nuw i8, ptr %desc.i421, i64 16
  %dtor.i424 = load ptr, ptr %dtorp.i423, align 8
  %1218 = icmp eq ptr %dtor.i424, null
  br i1 %1218, label %skip_dtor.i417, label %call_dtor.i425

call_dtor.i425:                                   ; preds = %read_dtor.i422
  tail call void %dtor.i424(ptr nonnull %1212)
  br label %skip_dtor.i417

skip_dtor.i417:                                   ; preds = %call_dtor.i425, %read_dtor.i422, %lookup_desc.i418, %do_free.i414
  tail call void @free(ptr %hdr.i411)
  br label %bucle_arc_release.exit426

bucle_arc_release.exit426:                        ; preds = %bucle_arc_release.exit409, %do_release.i410, %skip_dtor.i417
  %1219 = load ptr, ptr @added, align 8
  %1220 = icmp eq ptr %1219, null
  br i1 %1220, label %bucle_arc_release.exit443, label %do_release.i427

do_release.i427:                                  ; preds = %bucle_arc_release.exit426
  %hdr.i428 = getelementptr i8, ptr %1219, i64 -16
  %rc.i429 = load i64, ptr %hdr.i428, align 4
  %rc1.i430 = add i64 %rc.i429, -1
  store i64 %rc1.i430, ptr %hdr.i428, align 4
  %1221 = icmp eq i64 %rc1.i430, 0
  br i1 %1221, label %do_free.i431, label %bucle_arc_release.exit443

do_free.i431:                                     ; preds = %do_release.i427
  %tidp.i432 = getelementptr i8, ptr %1219, i64 -8
  %tid.i433 = load i32, ptr %tidp.i432, align 4
  %1222 = add i32 %tid.i433, -1
  %1223 = icmp ult i32 %1222, 63
  br i1 %1223, label %lookup_desc.i435, label %skip_dtor.i434

lookup_desc.i435:                                 ; preds = %do_free.i431
  %idx.i436 = zext nneg i32 %tid.i433 to i64
  %slot.i437 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i436
  %desc.i438 = load ptr, ptr %slot.i437, align 8
  %1224 = icmp eq ptr %desc.i438, null
  br i1 %1224, label %skip_dtor.i434, label %read_dtor.i439

read_dtor.i439:                                   ; preds = %lookup_desc.i435
  %dtorp.i440 = getelementptr inbounds nuw i8, ptr %desc.i438, i64 16
  %dtor.i441 = load ptr, ptr %dtorp.i440, align 8
  %1225 = icmp eq ptr %dtor.i441, null
  br i1 %1225, label %skip_dtor.i434, label %call_dtor.i442

call_dtor.i442:                                   ; preds = %read_dtor.i439
  tail call void %dtor.i441(ptr nonnull %1219)
  br label %skip_dtor.i434

skip_dtor.i434:                                   ; preds = %call_dtor.i442, %read_dtor.i439, %lookup_desc.i435, %do_free.i431
  tail call void @free(ptr %hdr.i428)
  br label %bucle_arc_release.exit443

bucle_arc_release.exit443:                        ; preds = %bucle_arc_release.exit426, %do_release.i427, %skip_dtor.i434
  %1226 = load ptr, ptr @subtracted, align 8
  %1227 = icmp eq ptr %1226, null
  br i1 %1227, label %bucle_arc_release.exit460, label %do_release.i444

do_release.i444:                                  ; preds = %bucle_arc_release.exit443
  %hdr.i445 = getelementptr i8, ptr %1226, i64 -16
  %rc.i446 = load i64, ptr %hdr.i445, align 4
  %rc1.i447 = add i64 %rc.i446, -1
  store i64 %rc1.i447, ptr %hdr.i445, align 4
  %1228 = icmp eq i64 %rc1.i447, 0
  br i1 %1228, label %do_free.i448, label %bucle_arc_release.exit460

do_free.i448:                                     ; preds = %do_release.i444
  %tidp.i449 = getelementptr i8, ptr %1226, i64 -8
  %tid.i450 = load i32, ptr %tidp.i449, align 4
  %1229 = add i32 %tid.i450, -1
  %1230 = icmp ult i32 %1229, 63
  br i1 %1230, label %lookup_desc.i452, label %skip_dtor.i451

lookup_desc.i452:                                 ; preds = %do_free.i448
  %idx.i453 = zext nneg i32 %tid.i450 to i64
  %slot.i454 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i453
  %desc.i455 = load ptr, ptr %slot.i454, align 8
  %1231 = icmp eq ptr %desc.i455, null
  br i1 %1231, label %skip_dtor.i451, label %read_dtor.i456

read_dtor.i456:                                   ; preds = %lookup_desc.i452
  %dtorp.i457 = getelementptr inbounds nuw i8, ptr %desc.i455, i64 16
  %dtor.i458 = load ptr, ptr %dtorp.i457, align 8
  %1232 = icmp eq ptr %dtor.i458, null
  br i1 %1232, label %skip_dtor.i451, label %call_dtor.i459

call_dtor.i459:                                   ; preds = %read_dtor.i456
  tail call void %dtor.i458(ptr nonnull %1226)
  br label %skip_dtor.i451

skip_dtor.i451:                                   ; preds = %call_dtor.i459, %read_dtor.i456, %lookup_desc.i452, %do_free.i448
  tail call void @free(ptr %hdr.i445)
  br label %bucle_arc_release.exit460

bucle_arc_release.exit460:                        ; preds = %bucle_arc_release.exit443, %do_release.i444, %skip_dtor.i451
  %1233 = load ptr, ptr @multiplied, align 8
  %1234 = icmp eq ptr %1233, null
  br i1 %1234, label %bucle_arc_release.exit477, label %do_release.i461

do_release.i461:                                  ; preds = %bucle_arc_release.exit460
  %hdr.i462 = getelementptr i8, ptr %1233, i64 -16
  %rc.i463 = load i64, ptr %hdr.i462, align 4
  %rc1.i464 = add i64 %rc.i463, -1
  store i64 %rc1.i464, ptr %hdr.i462, align 4
  %1235 = icmp eq i64 %rc1.i464, 0
  br i1 %1235, label %do_free.i465, label %bucle_arc_release.exit477

do_free.i465:                                     ; preds = %do_release.i461
  %tidp.i466 = getelementptr i8, ptr %1233, i64 -8
  %tid.i467 = load i32, ptr %tidp.i466, align 4
  %1236 = add i32 %tid.i467, -1
  %1237 = icmp ult i32 %1236, 63
  br i1 %1237, label %lookup_desc.i469, label %skip_dtor.i468

lookup_desc.i469:                                 ; preds = %do_free.i465
  %idx.i470 = zext nneg i32 %tid.i467 to i64
  %slot.i471 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i470
  %desc.i472 = load ptr, ptr %slot.i471, align 8
  %1238 = icmp eq ptr %desc.i472, null
  br i1 %1238, label %skip_dtor.i468, label %read_dtor.i473

read_dtor.i473:                                   ; preds = %lookup_desc.i469
  %dtorp.i474 = getelementptr inbounds nuw i8, ptr %desc.i472, i64 16
  %dtor.i475 = load ptr, ptr %dtorp.i474, align 8
  %1239 = icmp eq ptr %dtor.i475, null
  br i1 %1239, label %skip_dtor.i468, label %call_dtor.i476

call_dtor.i476:                                   ; preds = %read_dtor.i473
  tail call void %dtor.i475(ptr nonnull %1233)
  br label %skip_dtor.i468

skip_dtor.i468:                                   ; preds = %call_dtor.i476, %read_dtor.i473, %lookup_desc.i469, %do_free.i465
  tail call void @free(ptr %hdr.i462)
  br label %bucle_arc_release.exit477

bucle_arc_release.exit477:                        ; preds = %bucle_arc_release.exit460, %do_release.i461, %skip_dtor.i468
  %1240 = load ptr, ptr @scaled, align 8
  %1241 = icmp eq ptr %1240, null
  br i1 %1241, label %bucle_arc_release.exit494, label %do_release.i478

do_release.i478:                                  ; preds = %bucle_arc_release.exit477
  %hdr.i479 = getelementptr i8, ptr %1240, i64 -16
  %rc.i480 = load i64, ptr %hdr.i479, align 4
  %rc1.i481 = add i64 %rc.i480, -1
  store i64 %rc1.i481, ptr %hdr.i479, align 4
  %1242 = icmp eq i64 %rc1.i481, 0
  br i1 %1242, label %do_free.i482, label %bucle_arc_release.exit494

do_free.i482:                                     ; preds = %do_release.i478
  %tidp.i483 = getelementptr i8, ptr %1240, i64 -8
  %tid.i484 = load i32, ptr %tidp.i483, align 4
  %1243 = add i32 %tid.i484, -1
  %1244 = icmp ult i32 %1243, 63
  br i1 %1244, label %lookup_desc.i486, label %skip_dtor.i485

lookup_desc.i486:                                 ; preds = %do_free.i482
  %idx.i487 = zext nneg i32 %tid.i484 to i64
  %slot.i488 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i487
  %desc.i489 = load ptr, ptr %slot.i488, align 8
  %1245 = icmp eq ptr %desc.i489, null
  br i1 %1245, label %skip_dtor.i485, label %read_dtor.i490

read_dtor.i490:                                   ; preds = %lookup_desc.i486
  %dtorp.i491 = getelementptr inbounds nuw i8, ptr %desc.i489, i64 16
  %dtor.i492 = load ptr, ptr %dtorp.i491, align 8
  %1246 = icmp eq ptr %dtor.i492, null
  br i1 %1246, label %skip_dtor.i485, label %call_dtor.i493

call_dtor.i493:                                   ; preds = %read_dtor.i490
  tail call void %dtor.i492(ptr nonnull %1240)
  br label %skip_dtor.i485

skip_dtor.i485:                                   ; preds = %call_dtor.i493, %read_dtor.i490, %lookup_desc.i486, %do_free.i482
  tail call void @free(ptr %hdr.i479)
  br label %bucle_arc_release.exit494

bucle_arc_release.exit494:                        ; preds = %bucle_arc_release.exit477, %do_release.i478, %skip_dtor.i485
  %1247 = load ptr, ptr @divided, align 8
  %1248 = icmp eq ptr %1247, null
  br i1 %1248, label %bucle_arc_release.exit511, label %do_release.i495

do_release.i495:                                  ; preds = %bucle_arc_release.exit494
  %hdr.i496 = getelementptr i8, ptr %1247, i64 -16
  %rc.i497 = load i64, ptr %hdr.i496, align 4
  %rc1.i498 = add i64 %rc.i497, -1
  store i64 %rc1.i498, ptr %hdr.i496, align 4
  %1249 = icmp eq i64 %rc1.i498, 0
  br i1 %1249, label %do_free.i499, label %bucle_arc_release.exit511

do_free.i499:                                     ; preds = %do_release.i495
  %tidp.i500 = getelementptr i8, ptr %1247, i64 -8
  %tid.i501 = load i32, ptr %tidp.i500, align 4
  %1250 = add i32 %tid.i501, -1
  %1251 = icmp ult i32 %1250, 63
  br i1 %1251, label %lookup_desc.i503, label %skip_dtor.i502

lookup_desc.i503:                                 ; preds = %do_free.i499
  %idx.i504 = zext nneg i32 %tid.i501 to i64
  %slot.i505 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i504
  %desc.i506 = load ptr, ptr %slot.i505, align 8
  %1252 = icmp eq ptr %desc.i506, null
  br i1 %1252, label %skip_dtor.i502, label %read_dtor.i507

read_dtor.i507:                                   ; preds = %lookup_desc.i503
  %dtorp.i508 = getelementptr inbounds nuw i8, ptr %desc.i506, i64 16
  %dtor.i509 = load ptr, ptr %dtorp.i508, align 8
  %1253 = icmp eq ptr %dtor.i509, null
  br i1 %1253, label %skip_dtor.i502, label %call_dtor.i510

call_dtor.i510:                                   ; preds = %read_dtor.i507
  tail call void %dtor.i509(ptr nonnull %1247)
  br label %skip_dtor.i502

skip_dtor.i502:                                   ; preds = %call_dtor.i510, %read_dtor.i507, %lookup_desc.i503, %do_free.i499
  tail call void @free(ptr %hdr.i496)
  br label %bucle_arc_release.exit511

bucle_arc_release.exit511:                        ; preds = %bucle_arc_release.exit494, %do_release.i495, %skip_dtor.i502
  %1254 = load ptr, ptr @transposed, align 8
  %1255 = icmp eq ptr %1254, null
  br i1 %1255, label %bucle_arc_release.exit528, label %do_release.i512

do_release.i512:                                  ; preds = %bucle_arc_release.exit511
  %hdr.i513 = getelementptr i8, ptr %1254, i64 -16
  %rc.i514 = load i64, ptr %hdr.i513, align 4
  %rc1.i515 = add i64 %rc.i514, -1
  store i64 %rc1.i515, ptr %hdr.i513, align 4
  %1256 = icmp eq i64 %rc1.i515, 0
  br i1 %1256, label %do_free.i516, label %bucle_arc_release.exit528

do_free.i516:                                     ; preds = %do_release.i512
  %tidp.i517 = getelementptr i8, ptr %1254, i64 -8
  %tid.i518 = load i32, ptr %tidp.i517, align 4
  %1257 = add i32 %tid.i518, -1
  %1258 = icmp ult i32 %1257, 63
  br i1 %1258, label %lookup_desc.i520, label %skip_dtor.i519

lookup_desc.i520:                                 ; preds = %do_free.i516
  %idx.i521 = zext nneg i32 %tid.i518 to i64
  %slot.i522 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i521
  %desc.i523 = load ptr, ptr %slot.i522, align 8
  %1259 = icmp eq ptr %desc.i523, null
  br i1 %1259, label %skip_dtor.i519, label %read_dtor.i524

read_dtor.i524:                                   ; preds = %lookup_desc.i520
  %dtorp.i525 = getelementptr inbounds nuw i8, ptr %desc.i523, i64 16
  %dtor.i526 = load ptr, ptr %dtorp.i525, align 8
  %1260 = icmp eq ptr %dtor.i526, null
  br i1 %1260, label %skip_dtor.i519, label %call_dtor.i527

call_dtor.i527:                                   ; preds = %read_dtor.i524
  tail call void %dtor.i526(ptr nonnull %1254)
  br label %skip_dtor.i519

skip_dtor.i519:                                   ; preds = %call_dtor.i527, %read_dtor.i524, %lookup_desc.i520, %do_free.i516
  tail call void @free(ptr %hdr.i513)
  br label %bucle_arc_release.exit528

bucle_arc_release.exit528:                        ; preds = %bucle_arc_release.exit511, %do_release.i512, %skip_dtor.i519
  %1261 = load ptr, ptr @adjointed, align 8
  %1262 = icmp eq ptr %1261, null
  br i1 %1262, label %bucle_arc_release.exit545, label %do_release.i529

do_release.i529:                                  ; preds = %bucle_arc_release.exit528
  %hdr.i530 = getelementptr i8, ptr %1261, i64 -16
  %rc.i531 = load i64, ptr %hdr.i530, align 4
  %rc1.i532 = add i64 %rc.i531, -1
  store i64 %rc1.i532, ptr %hdr.i530, align 4
  %1263 = icmp eq i64 %rc1.i532, 0
  br i1 %1263, label %do_free.i533, label %bucle_arc_release.exit545

do_free.i533:                                     ; preds = %do_release.i529
  %tidp.i534 = getelementptr i8, ptr %1261, i64 -8
  %tid.i535 = load i32, ptr %tidp.i534, align 4
  %1264 = add i32 %tid.i535, -1
  %1265 = icmp ult i32 %1264, 63
  br i1 %1265, label %lookup_desc.i537, label %skip_dtor.i536

lookup_desc.i537:                                 ; preds = %do_free.i533
  %idx.i538 = zext nneg i32 %tid.i535 to i64
  %slot.i539 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i538
  %desc.i540 = load ptr, ptr %slot.i539, align 8
  %1266 = icmp eq ptr %desc.i540, null
  br i1 %1266, label %skip_dtor.i536, label %read_dtor.i541

read_dtor.i541:                                   ; preds = %lookup_desc.i537
  %dtorp.i542 = getelementptr inbounds nuw i8, ptr %desc.i540, i64 16
  %dtor.i543 = load ptr, ptr %dtorp.i542, align 8
  %1267 = icmp eq ptr %dtor.i543, null
  br i1 %1267, label %skip_dtor.i536, label %call_dtor.i544

call_dtor.i544:                                   ; preds = %read_dtor.i541
  tail call void %dtor.i543(ptr nonnull %1261)
  br label %skip_dtor.i536

skip_dtor.i536:                                   ; preds = %call_dtor.i544, %read_dtor.i541, %lookup_desc.i537, %do_free.i533
  tail call void @free(ptr %hdr.i530)
  br label %bucle_arc_release.exit545

bucle_arc_release.exit545:                        ; preds = %bucle_arc_release.exit528, %do_release.i529, %skip_dtor.i536
  %1268 = load ptr, ptr @product_into, align 8
  %1269 = icmp eq ptr %1268, null
  br i1 %1269, label %bucle_arc_release.exit562, label %do_release.i546

do_release.i546:                                  ; preds = %bucle_arc_release.exit545
  %hdr.i547 = getelementptr i8, ptr %1268, i64 -16
  %rc.i548 = load i64, ptr %hdr.i547, align 4
  %rc1.i549 = add i64 %rc.i548, -1
  store i64 %rc1.i549, ptr %hdr.i547, align 4
  %1270 = icmp eq i64 %rc1.i549, 0
  br i1 %1270, label %do_free.i550, label %bucle_arc_release.exit562

do_free.i550:                                     ; preds = %do_release.i546
  %tidp.i551 = getelementptr i8, ptr %1268, i64 -8
  %tid.i552 = load i32, ptr %tidp.i551, align 4
  %1271 = add i32 %tid.i552, -1
  %1272 = icmp ult i32 %1271, 63
  br i1 %1272, label %lookup_desc.i554, label %skip_dtor.i553

lookup_desc.i554:                                 ; preds = %do_free.i550
  %idx.i555 = zext nneg i32 %tid.i552 to i64
  %slot.i556 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i555
  %desc.i557 = load ptr, ptr %slot.i556, align 8
  %1273 = icmp eq ptr %desc.i557, null
  br i1 %1273, label %skip_dtor.i553, label %read_dtor.i558

read_dtor.i558:                                   ; preds = %lookup_desc.i554
  %dtorp.i559 = getelementptr inbounds nuw i8, ptr %desc.i557, i64 16
  %dtor.i560 = load ptr, ptr %dtorp.i559, align 8
  %1274 = icmp eq ptr %dtor.i560, null
  br i1 %1274, label %skip_dtor.i553, label %call_dtor.i561

call_dtor.i561:                                   ; preds = %read_dtor.i558
  tail call void %dtor.i560(ptr nonnull %1268)
  br label %skip_dtor.i553

skip_dtor.i553:                                   ; preds = %call_dtor.i561, %read_dtor.i558, %lookup_desc.i554, %do_free.i550
  tail call void @free(ptr %hdr.i547)
  br label %bucle_arc_release.exit562

bucle_arc_release.exit562:                        ; preds = %bucle_arc_release.exit545, %do_release.i546, %skip_dtor.i553
  %1275 = load ptr, ptr @transpose_into, align 8
  %1276 = icmp eq ptr %1275, null
  br i1 %1276, label %bucle_arc_release.exit579, label %do_release.i563

do_release.i563:                                  ; preds = %bucle_arc_release.exit562
  %hdr.i564 = getelementptr i8, ptr %1275, i64 -16
  %rc.i565 = load i64, ptr %hdr.i564, align 4
  %rc1.i566 = add i64 %rc.i565, -1
  store i64 %rc1.i566, ptr %hdr.i564, align 4
  %1277 = icmp eq i64 %rc1.i566, 0
  br i1 %1277, label %do_free.i567, label %bucle_arc_release.exit579

do_free.i567:                                     ; preds = %do_release.i563
  %tidp.i568 = getelementptr i8, ptr %1275, i64 -8
  %tid.i569 = load i32, ptr %tidp.i568, align 4
  %1278 = add i32 %tid.i569, -1
  %1279 = icmp ult i32 %1278, 63
  br i1 %1279, label %lookup_desc.i571, label %skip_dtor.i570

lookup_desc.i571:                                 ; preds = %do_free.i567
  %idx.i572 = zext nneg i32 %tid.i569 to i64
  %slot.i573 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i572
  %desc.i574 = load ptr, ptr %slot.i573, align 8
  %1280 = icmp eq ptr %desc.i574, null
  br i1 %1280, label %skip_dtor.i570, label %read_dtor.i575

read_dtor.i575:                                   ; preds = %lookup_desc.i571
  %dtorp.i576 = getelementptr inbounds nuw i8, ptr %desc.i574, i64 16
  %dtor.i577 = load ptr, ptr %dtorp.i576, align 8
  %1281 = icmp eq ptr %dtor.i577, null
  br i1 %1281, label %skip_dtor.i570, label %call_dtor.i578

call_dtor.i578:                                   ; preds = %read_dtor.i575
  tail call void %dtor.i577(ptr nonnull %1275)
  br label %skip_dtor.i570

skip_dtor.i570:                                   ; preds = %call_dtor.i578, %read_dtor.i575, %lookup_desc.i571, %do_free.i567
  tail call void @free(ptr %hdr.i564)
  br label %bucle_arc_release.exit579

bucle_arc_release.exit579:                        ; preds = %bucle_arc_release.exit562, %do_release.i563, %skip_dtor.i570
  ret i64 0
}

; Function Attrs: nofree nounwind
define void @write_newline() local_unnamed_addr #0 {
entry:
  %putchar = tail call i32 @putchar(i32 10)
  ret void
}

define void @bucle_arc_release(ptr %0) local_unnamed_addr {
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
declare dso_local noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #1

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_i64_noeol(i64 noundef %0) local_unnamed_addr #2 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.124, i64 noundef %0) #29
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_f64_noeol(double noundef %0) local_unnamed_addr #2 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %0) #29
  ret void
}

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #3

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @buchar_linalg_extent_error(ptr noundef %0, ptr noundef %1, i64 noundef %2, i64 noundef %3) local_unnamed_addr #4 {
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.135, ptr noundef nonnull @.str.2.120) #29
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.135, ptr noundef %0) #29
  %7 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.135, ptr noundef nonnull @.str.17) #29
  %8 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.135, ptr noundef %1) #29
  %9 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.135, ptr noundef nonnull @.str.18) #29
  %10 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.124, i64 noundef %3) #29
  %11 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.135, ptr noundef nonnull @.str.19) #29
  %12 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.124, i64 noundef %2) #29
  %putchar = tail call i32 @putchar(i32 10)
  tail call void @exit(i32 noundef 1) #30
  unreachable
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_linalg_require_no_overlap(ptr noundef %0, ptr noundef %1, i64 noundef %2, i64 noundef %3, ptr noundef %4, i64 noundef %5, i64 noundef %6, i64 noundef %7) local_unnamed_addr #2 {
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
  %32 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.135, ptr noundef nonnull @.str.2.120) #29
  %33 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.135, ptr noundef %0) #29
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #30
  unreachable

34:                                               ; preds = %22, %24
  %35 = add nuw nsw i64 %19, 1
  %36 = icmp eq i64 %35, %3
  br i1 %36, label %.loopexit, label %18, !llvm.loop !92

.loopexit:                                        ; preds = %34, %8
  ret void
}

; Function Attrs: nofree noreturn nounwind uwtable
define dso_local void @buchar_linalg_status_error(ptr noundef %0, i32 noundef %1, i64 noundef %2) local_unnamed_addr #5 {
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.135, ptr noundef nonnull @.str.2.120) #29
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.135, ptr noundef %0) #29
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.135, ptr noundef nonnull @.str.17) #29
  switch i32 %1, label %19 [
    i32 1, label %7
    i32 2, label %9
    i32 3, label %11
    i32 4, label %13
    i32 5, label %15
    i32 6, label %17
  ]

7:                                                ; preds = %3
  %8 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.135, ptr noundef nonnull @.str.22) #29
  br label %23

9:                                                ; preds = %3
  %10 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.135, ptr noundef nonnull @.str.23) #29
  br label %23

11:                                               ; preds = %3
  %12 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.135, ptr noundef nonnull @.str.24) #29
  br label %23

13:                                               ; preds = %3
  %14 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.135, ptr noundef nonnull @.str.25) #29
  br label %23

15:                                               ; preds = %3
  %16 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.135, ptr noundef nonnull @.str.26) #29
  br label %23

17:                                               ; preds = %3
  %18 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.135, ptr noundef nonnull @.str.27) #29
  br label %23

19:                                               ; preds = %3
  %20 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.135, ptr noundef nonnull @.str.28) #29
  %21 = sext i32 %1 to i64
  %22 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.124, i64 noundef %21) #29
  br label %23

23:                                               ; preds = %19, %17, %15, %13, %11, %9, %7
  %24 = icmp sgt i64 %2, -1
  br i1 %24, label %25, label %28

25:                                               ; preds = %23
  %26 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.135, ptr noundef nonnull @.str.29) #29
  %27 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.124, i64 noundef %2) #29
  br label %28

28:                                               ; preds = %25, %23
  %putchar = tail call i32 @putchar(i32 10)
  tail call void @exit(i32 noundef 1) #30
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @buchar_sparse_index_error(i64 noundef %0, i64 noundef %1) local_unnamed_addr #4 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.135, ptr noundef nonnull @.str.30) #29
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.124, i64 noundef %0) #29
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.135, ptr noundef nonnull @.str.31) #29
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.124, i64 noundef %1) #29
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.153)
  tail call void @exit(i32 noundef 1) #30
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @buchar_sparse_absent_error(i64 noundef %0, i64 noundef %1) local_unnamed_addr #4 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.135, ptr noundef nonnull @.str.33) #29
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.124, i64 noundef %0) #29
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.135, ptr noundef nonnull @.str.31) #29
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.124, i64 noundef %1) #29
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.154)
  tail call void @exit(i32 noundef 1) #30
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @buchar_sparse_coord_error() local_unnamed_addr #4 {
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.155)
  tail call void @exit(i32 noundef 1) #30
  unreachable
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_complex_noeol(double noundef %0, double noundef %1) local_unnamed_addr #2 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %0) #29
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %1) #29
  %putchar = tail call i32 @putchar(i32 105)
  ret void
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.fabs.f64(double) #6

; Function Attrs: nounwind uwtable
define internal void @buchar_dynarray_arc_destructor(ptr noundef readonly captures(none) %0) #7 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %3 = load ptr, ptr %2, align 8, !tbaa !93
  %4 = load ptr, ptr %0, align 8, !tbaa !34
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %6 = load i64, ptr %5, align 8, !tbaa !94
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %8 = load i64, ptr %7, align 8, !tbaa !35
  %.not.i = icmp ne ptr %3, null
  %9 = icmp sgt i64 %6, 0
  %or.cond.i = and i1 %.not.i, %9
  br i1 %or.cond.i, label %body.i, label %buchar_arc_elems_release_n.exit

body.i:                                           ; preds = %1, %body.i
  %j1.i = phi i64 [ %11, %body.i ], [ 0, %1 ]
  %10 = mul i64 %j1.i, %8
  %slot.i = getelementptr i8, ptr %4, i64 %10
  tail call void %3(i64 2, ptr %slot.i) #29
  %11 = add nuw nsw i64 %j1.i, 1
  %exitcond.not.i = icmp eq i64 %11, %6
  br i1 %exitcond.not.i, label %buchar_arc_elems_release_n.exit.loopexit, label %body.i

buchar_arc_elems_release_n.exit.loopexit:         ; preds = %body.i
  %.pre = load ptr, ptr %0, align 8, !tbaa !34
  br label %buchar_arc_elems_release_n.exit

buchar_arc_elems_release_n.exit:                  ; preds = %buchar_arc_elems_release_n.exit.loopexit, %1
  %12 = phi ptr [ %.pre, %buchar_arc_elems_release_n.exit.loopexit ], [ %4, %1 ]
  tail call void @free(ptr noundef %12)
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %14 = load ptr, ptr %13, align 8, !tbaa !32
  tail call void @free(ptr noundef %14)
  ret void
}

; Function Attrs: mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local void @free(ptr allocptr noundef captures(none)) local_unnamed_addr #8

; Function Attrs: nofree nounwind
define dso_local range(i32 0, 64) i32 @bucle_arc_register_type(ptr noundef %0) local_unnamed_addr #1 {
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.46) #29
  unreachable

19:                                               ; preds = %bucle_arc_alloc.exit
  store ptr null, ptr %payload.i, align 8, !tbaa !34
  %20 = icmp slt i64 %0, 0
  br i1 %20, label %21, label %22

21:                                               ; preds = %19
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.46, i64 noundef %0) #29
  unreachable

22:                                               ; preds = %19
  %23 = icmp samesign ugt i64 %0, 2305843009213693951
  br i1 %23, label %24, label %25

24:                                               ; preds = %22
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.46, i64 noundef %0) #29
  unreachable

25:                                               ; preds = %22
  %26 = tail call i64 @llvm.umax.i64(i64 %0, i64 1)
  %27 = tail call ptr @calloc(i64 noundef %26, i64 noundef 8) #31
  %28 = icmp eq ptr %27, null
  br i1 %28, label %29, label %30

29:                                               ; preds = %25
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.46) #29
  unreachable

30:                                               ; preds = %25
  %31 = getelementptr i8, ptr %hdr.i, i64 24
  store ptr %27, ptr %31, align 8, !tbaa !32
  %32 = getelementptr i8, ptr %hdr.i, i64 32
  store i64 %0, ptr %32, align 8, !tbaa !95
  %33 = getelementptr i8, ptr %hdr.i, i64 40
  store i64 0, ptr %33, align 8, !tbaa !94
  %34 = getelementptr i8, ptr %hdr.i, i64 48
  store i64 %1, ptr %34, align 8, !tbaa !35
  %35 = getelementptr i8, ptr %hdr.i, i64 56
  store ptr null, ptr %35, align 8, !tbaa !93
  ret ptr %payload.i
}

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem0: none, target_mem1: none)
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
  %5 = load ptr, ptr %4, align 8, !tbaa !32
  %6 = getelementptr inbounds i64, ptr %5, i64 %1
  store i64 %2, ptr %6, align 8, !tbaa !31
  ret void
}

; Function Attrs: nounwind uwtable
define dso_local void @buchar_dynarray_commit(ptr noundef captures(none) %0) local_unnamed_addr #13 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load i64, ptr %2, align 8, !tbaa !95
  %4 = icmp sgt i64 %3, 0
  br i1 %4, label %5, label %.loopexit

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %7 = load ptr, ptr %6, align 8, !tbaa !32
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
  br i1 %40, label %41, label %12, !llvm.loop !96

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
  br i1 %56, label %.loopexit, label %47, !llvm.loop !97

.loopexit:                                        ; preds = %47, %41, %1
  %57 = phi i64 [ 1, %1 ], [ %38, %41 ], [ %53, %47 ]
  %58 = load ptr, ptr %0, align 8, !tbaa !34
  tail call void @free(ptr noundef %58)
  %59 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %60 = load i64, ptr %59, align 8, !tbaa !35
  %61 = icmp slt i64 %57, 0
  br i1 %61, label %62, label %63

62:                                               ; preds = %.loopexit
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.46, i64 noundef %57) #29
  unreachable

63:                                               ; preds = %.loopexit
  %64 = icmp eq i64 %60, 0
  br i1 %64, label %69, label %65

65:                                               ; preds = %63
  %66 = tail call { i64, i1 } @llvm.umul.with.overflow.i64(i64 %60, i64 %57)
  %67 = extractvalue { i64, i1 } %66, 1
  br i1 %67, label %68, label %69

68:                                               ; preds = %65
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.46, i64 noundef %57) #29
  unreachable

69:                                               ; preds = %65, %63
  %70 = tail call i64 @llvm.umax.i64(i64 %57, i64 1)
  %71 = tail call i64 @llvm.umax.i64(i64 %60, i64 1)
  %72 = tail call ptr @calloc(i64 noundef %70, i64 noundef %71) #31
  %73 = icmp eq ptr %72, null
  br i1 %73, label %74, label %75

74:                                               ; preds = %69
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.46) #29
  unreachable

75:                                               ; preds = %69
  store ptr %72, ptr %0, align 8, !tbaa !34
  %76 = getelementptr inbounds nuw i8, ptr %0, i64 24
  store i64 %57, ptr %76, align 8, !tbaa !94
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write)
declare void @llvm.assume(i1 noundef) #14

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare { i64, i1 } @llvm.umul.with.overflow.i64(i64, i64) #6

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i64 @buchar_dynarray_dimension(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #15 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load ptr, ptr %3, align 8, !tbaa !32
  %5 = getelementptr inbounds i64, ptr %4, i64 %1
  %6 = load i64, ptr %5, align 8, !tbaa !31
  ret i64 %6
}

; Function Attrs: mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @realloc(ptr allocptr noundef captures(none), i64 noundef) local_unnamed_addr #16

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #17

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #18

; Function Attrs: cold nofree noreturn nounwind uwtable
define internal fastcc void @buchar_dynarray_oob(i64 noundef %0, i64 noundef %1) unnamed_addr #4 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.135, ptr noundef nonnull @.str.3.49) #29
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.124, i64 noundef %0) #29
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.135, ptr noundef nonnull @.str.4.50) #29
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.124, i64 noundef %1) #29
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.156)
  tail call void @exit(i32 noundef 1) #30
  unreachable
}

; Function Attrs: nofree nounwind uwtable
define dso_local ptr @buchar_dynarray_addr1(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #2 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load ptr, ptr %3, align 8, !tbaa !32
  %5 = icmp sgt i64 %1, -1
  %6 = load i64, ptr %4, align 8, !tbaa !31
  %7 = icmp slt i64 %1, %6
  %8 = select i1 %5, i1 %7, i1 false
  br i1 %8, label %10, label %9

9:                                                ; preds = %2
  tail call fastcc void @buchar_dynarray_oob(i64 noundef %1, i64 noundef %6)
  unreachable

10:                                               ; preds = %2
  %11 = load ptr, ptr %0, align 8, !tbaa !34
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %13 = load i64, ptr %12, align 8, !tbaa !35
  %14 = mul i64 %13, %1
  %15 = getelementptr inbounds i8, ptr %11, i64 %14
  ret ptr %15
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local ptr @buchar_dynarray_flat_addr(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #19 {
  %3 = load ptr, ptr %0, align 8, !tbaa !34
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %5 = load i64, ptr %4, align 8, !tbaa !35
  %6 = mul i64 %5, %1
  %7 = getelementptr inbounds i8, ptr %3, i64 %6
  ret ptr %7
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #20

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smax.i64(i64, i64) #6

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare dso_local i32 @memcmp(ptr noundef captures(none), ptr noundef captures(none), i64 noundef) local_unnamed_addr #21

; Function Attrs: mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define internal void @buchar_sparsearray_arc_destructor(ptr noundef readonly captures(none) %0) #22 {
  %2 = load ptr, ptr %0, align 8, !tbaa !99
  tail call void @free(ptr noundef %2)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load ptr, ptr %3, align 8, !tbaa !100
  tail call void @free(ptr noundef %4)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %6 = load ptr, ptr %5, align 8, !tbaa !26
  tail call void @free(ptr noundef %6)
  ret void
}

; Function Attrs: mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define internal void @buchar_sparsematrix_arc_destructor(ptr noundef readonly captures(none) %0) #22 {
  %2 = load ptr, ptr %0, align 8, !tbaa !63
  tail call void @free(ptr noundef %2)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load ptr, ptr %3, align 8, !tbaa !64
  tail call void @free(ptr noundef %4)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %6 = load ptr, ptr %5, align 8, !tbaa !66
  tail call void @free(ptr noundef %6)
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local nonnull ptr @buchar_sparsearray_new(i64 noundef %0, i64 noundef %1) local_unnamed_addr #9 {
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.84) #29
  unreachable

19:                                               ; preds = %bucle_arc_alloc.exit
  %20 = icmp slt i64 %0, 0
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %payload.i, i8 0, i64 16, i1 false)
  br i1 %20, label %21, label %22

21:                                               ; preds = %19
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.84, i64 noundef %0) #29
  unreachable

22:                                               ; preds = %19
  %23 = icmp samesign ugt i64 %0, 2305843009213693951
  br i1 %23, label %24, label %25

24:                                               ; preds = %22
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.84, i64 noundef %0) #29
  unreachable

25:                                               ; preds = %22
  %26 = tail call i64 @llvm.umax.i64(i64 %0, i64 1)
  %27 = tail call ptr @calloc(i64 noundef %26, i64 noundef 8) #31
  %28 = icmp eq ptr %27, null
  br i1 %28, label %29, label %30

29:                                               ; preds = %25
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.84) #29
  unreachable

30:                                               ; preds = %25
  %31 = getelementptr i8, ptr %hdr.i, i64 32
  store ptr %27, ptr %31, align 8, !tbaa !26
  %32 = getelementptr i8, ptr %hdr.i, i64 40
  store i64 %0, ptr %32, align 8, !tbaa !101
  %33 = getelementptr i8, ptr %hdr.i, i64 48
  %34 = getelementptr i8, ptr %hdr.i, i64 64
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %33, i8 0, i64 16, i1 false)
  store i64 %1, ptr %34, align 8, !tbaa !102
  ret ptr %payload.i
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(write, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @buchar_sparsearray_set_extent(ptr noundef readonly captures(none) %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #12 {
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %5 = load ptr, ptr %4, align 8, !tbaa !26
  %6 = getelementptr inbounds i64, ptr %5, i64 %1
  store i64 %2, ptr %6, align 8, !tbaa !31
  ret void
}

; Function Attrs: nounwind uwtable
define dso_local void @buchar_sparsearray_add(ptr noundef captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #13 {
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %5 = load i64, ptr %4, align 8, !tbaa !101
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %7 = load i64, ptr %6, align 8, !tbaa !103
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %9 = load i64, ptr %8, align 8, !tbaa !102
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %11 = load i64, ptr %10, align 8, !tbaa !104
  %12 = icmp ult i64 %7, %11
  br i1 %12, label %48, label %13

13:                                               ; preds = %3
  %14 = icmp eq i64 %11, 0
  %15 = shl i64 %11, 1
  %16 = select i1 %14, i64 8, i64 %15
  %17 = load ptr, ptr %0, align 8, !tbaa !99
  %18 = mul i64 %16, %5
  %19 = icmp slt i64 %18, 0
  br i1 %19, label %20, label %21

20:                                               ; preds = %13
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.1.85, i64 noundef %18) #29
  unreachable

21:                                               ; preds = %13
  %22 = icmp samesign ugt i64 %18, 2305843009213693951
  br i1 %22, label %23, label %24

23:                                               ; preds = %21
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.1.85, i64 noundef %18) #29
  unreachable

24:                                               ; preds = %21
  %25 = shl nuw i64 %18, 3
  %26 = tail call i64 @llvm.umax.i64(i64 %25, i64 1)
  %27 = tail call ptr @realloc(ptr noundef %17, i64 noundef %26) #32
  %28 = icmp eq ptr %27, null
  br i1 %28, label %29, label %30

29:                                               ; preds = %24
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.1.85) #29
  unreachable

30:                                               ; preds = %24
  store ptr %27, ptr %0, align 8, !tbaa !99
  %31 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %32 = load ptr, ptr %31, align 8, !tbaa !100
  %33 = icmp slt i64 %16, 0
  br i1 %33, label %34, label %35

34:                                               ; preds = %30
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.1.85, i64 noundef %16) #29
  unreachable

35:                                               ; preds = %30
  %36 = icmp eq i64 %9, 0
  br i1 %36, label %41, label %37

37:                                               ; preds = %35
  %38 = tail call { i64, i1 } @llvm.umul.with.overflow.i64(i64 %9, i64 %16)
  %39 = extractvalue { i64, i1 } %38, 1
  br i1 %39, label %40, label %41

40:                                               ; preds = %37
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.1.85, i64 noundef %16) #29
  unreachable

41:                                               ; preds = %35, %37
  %42 = mul i64 %16, %9
  %43 = tail call i64 @llvm.umax.i64(i64 %42, i64 1)
  %44 = tail call ptr @realloc(ptr noundef %32, i64 noundef %43) #32
  %45 = icmp eq ptr %44, null
  br i1 %45, label %46, label %47

46:                                               ; preds = %41
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.1.85) #29
  unreachable

47:                                               ; preds = %41
  store ptr %44, ptr %31, align 8, !tbaa !100
  store i64 %16, ptr %10, align 8, !tbaa !104
  br label %48

48:                                               ; preds = %47, %3
  %49 = load ptr, ptr %0, align 8, !tbaa !99
  %50 = mul i64 %7, %5
  %51 = getelementptr inbounds i64, ptr %49, i64 %50
  %52 = shl i64 %5, 3
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %51, ptr align 1 %1, i64 %52, i1 false)
  %53 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %54 = load ptr, ptr %53, align 8, !tbaa !100
  %55 = mul i64 %9, %7
  %56 = getelementptr inbounds i8, ptr %54, i64 %55
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %56, ptr align 1 %2, i64 %9, i1 false)
  %57 = add i64 %7, 1
  store i64 %57, ptr %6, align 8, !tbaa !103
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local nonnull ptr @buchar_sparsematrix_adopt(ptr noundef %0, ptr noundef %1, ptr noundef %2, i64 noundef %3, i64 noundef %4, i64 noundef %5, i64 noundef %6) local_unnamed_addr #9 {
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.86) #29
  unreachable

24:                                               ; preds = %bucle_arc_alloc.exit
  store ptr %0, ptr %payload.i, align 8, !tbaa !63
  %25 = getelementptr i8, ptr %hdr.i, i64 24
  store ptr %1, ptr %25, align 8, !tbaa !64
  %26 = getelementptr i8, ptr %hdr.i, i64 32
  store ptr %2, ptr %26, align 8, !tbaa !66
  %27 = getelementptr i8, ptr %hdr.i, i64 40
  store i64 %3, ptr %27, align 8, !tbaa !61
  %28 = getelementptr i8, ptr %hdr.i, i64 48
  store i64 %4, ptr %28, align 8, !tbaa !62
  %29 = getelementptr i8, ptr %hdr.i, i64 56
  store i64 %5, ptr %29, align 8, !tbaa !105
  %30 = getelementptr i8, ptr %hdr.i, i64 64
  store i64 %6, ptr %30, align 8, !tbaa !59
  ret ptr %payload.i
}

; Function Attrs: nounwind uwtable
define dso_local nonnull ptr @buchar_sparsematrix_finalize(ptr noundef readonly captures(none) %0, i64 noundef %1, i64 noundef %2, i64 noundef %3, i64 noundef %4) local_unnamed_addr #7 {
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %7 = load i64, ptr %6, align 8, !tbaa !102
  %8 = icmp eq i64 %4, 2
  %9 = select i1 %8, i64 16, i64 8
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %11 = load i64, ptr %10, align 8, !tbaa !103
  %12 = load i32, ptr @kBucharSparseMatrixTypeId, align 4, !tbaa !17
  %13 = icmp eq i32 %12, 0
  %count.i4.pre.i = load i32, ptr @bucle_arc_count, align 4
  br i1 %13, label %14, label %18

14:                                               ; preds = %5
  %15 = icmp ugt i32 %count.i4.pre.i, 63
  br i1 %15, label %registry_full.i.i, label %bucle_arc_register_type.exit.i

registry_full.i.i:                                ; preds = %14
  %16 = sext i32 %count.i4.pre.i to i64
  tail call void @bucle_rt_extent_error(ptr nonnull @.bucle_arc_site, i64 %16)
  unreachable

bucle_arc_register_type.exit.i:                   ; preds = %14
  %idx.i.i = zext nneg i32 %count.i4.pre.i to i64
  %slot.i.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i
  store ptr @kBucharSparseMatrixDesc, ptr %slot.i.i, align 8
  %17 = add nuw nsw i32 %count.i4.pre.i, 1
  store i32 %17, ptr @bucle_arc_count, align 4
  store i32 %count.i4.pre.i, ptr @kBucharSparseMatrixTypeId, align 4, !tbaa !17
  br label %18

18:                                               ; preds = %bucle_arc_register_type.exit.i, %5
  %count.i4.i = phi i32 [ %count.i4.pre.i, %5 ], [ %17, %bucle_arc_register_type.exit.i ]
  %19 = phi i32 [ %12, %5 ], [ %count.i4.pre.i, %bucle_arc_register_type.exit.i ]
  %20 = icmp eq i32 %19, 0
  %21 = icmp uge i32 %19, %count.i4.i
  %22 = or i1 %20, %21
  br i1 %22, label %bucle_arc_alloc.exit.thread.i, label %lookup.i.i

lookup.i.i:                                       ; preds = %18
  %idx.i5.i = sext i32 %19 to i64
  %slot.i6.i = getelementptr inbounds ptr, ptr @bucle_arc_registry, i64 %idx.i5.i
  %desc.i.i = load ptr, ptr %slot.i6.i, align 8
  %23 = icmp eq ptr %desc.i.i, null
  br i1 %23, label %bucle_arc_alloc.exit.thread.i, label %alloc.i.i

alloc.i.i:                                        ; preds = %lookup.i.i
  %szp.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i, i64 8
  %psize.i.i = load i64, ptr %szp.i.i, align 4
  %total.i.i = add i64 %psize.i.i, 16
  %hdr.i.i = tail call ptr @malloc(i64 %total.i.i)
  %24 = icmp eq ptr %hdr.i.i, null
  br i1 %24, label %bucle_arc_alloc.exit.thread.i, label %bucle_arc_alloc.exit.i

bucle_arc_alloc.exit.i:                           ; preds = %alloc.i.i
  store i64 1, ptr %hdr.i.i, align 4
  %25 = getelementptr inbounds nuw i8, ptr %hdr.i.i, i64 8
  store i32 %19, ptr %25, align 4
  %26 = getelementptr inbounds nuw i8, ptr %hdr.i.i, i64 12
  store i32 0, ptr %26, align 4
  %payload.i.i = getelementptr i8, ptr %hdr.i.i, i64 16
  %27 = icmp eq ptr %payload.i.i, null
  br i1 %27, label %bucle_arc_alloc.exit.thread.i, label %28

bucle_arc_alloc.exit.thread.i:                    ; preds = %bucle_arc_alloc.exit.i, %alloc.i.i, %lookup.i.i, %18
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.86) #29
  unreachable

28:                                               ; preds = %bucle_arc_alloc.exit.i
  %29 = add i64 %1, 1
  %30 = icmp slt i64 %29, 0
  br i1 %30, label %31, label %32

31:                                               ; preds = %28
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.86, i64 noundef %29) #29
  unreachable

32:                                               ; preds = %28
  %33 = icmp samesign ugt i64 %29, 2305843009213693951
  br i1 %33, label %34, label %35

34:                                               ; preds = %32
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.86, i64 noundef %29) #29
  unreachable

35:                                               ; preds = %32
  %36 = tail call i64 @llvm.umax.i64(i64 %29, i64 1)
  %37 = tail call ptr @calloc(i64 noundef %36, i64 noundef 8) #31
  %38 = icmp eq ptr %37, null
  br i1 %38, label %39, label %buchar_sparsematrix_new.exit

39:                                               ; preds = %35
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.86) #29
  unreachable

buchar_sparsematrix_new.exit:                     ; preds = %35
  store ptr %37, ptr %payload.i.i, align 8, !tbaa !63
  %40 = getelementptr i8, ptr %hdr.i.i, i64 24
  %41 = getelementptr i8, ptr %hdr.i.i, i64 40
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %40, i8 0, i64 16, i1 false)
  store i64 %1, ptr %41, align 8, !tbaa !61
  %42 = getelementptr i8, ptr %hdr.i.i, i64 48
  store i64 %2, ptr %42, align 8, !tbaa !62
  %43 = getelementptr i8, ptr %hdr.i.i, i64 56
  store i64 0, ptr %43, align 8, !tbaa !105
  %44 = getelementptr i8, ptr %hdr.i.i, i64 64
  store i64 %9, ptr %44, align 8, !tbaa !59
  %45 = icmp eq i64 %11, 0
  br i1 %45, label %346, label %46

46:                                               ; preds = %buchar_sparsematrix_new.exit
  %47 = load ptr, ptr %0, align 8, !tbaa !99
  %48 = icmp sgt i64 %11, 0
  br i1 %48, label %.preheader31, label %49

49:                                               ; preds = %46
  %50 = icmp sgt i64 %1, 0
  br i1 %50, label %.thread, label %.thread25

.thread.loopexit:                                 ; preds = %70
  %.pre = load i64, ptr %37, align 8, !tbaa !31
  br label %.thread

.thread:                                          ; preds = %.thread.loopexit, %49
  %51 = phi i64 [ %.pre, %.thread.loopexit ], [ 0, %49 ]
  %52 = and i64 %1, 3
  %53 = icmp samesign ult i64 %1, 4
  br i1 %53, label %79, label %54

54:                                               ; preds = %.thread
  %55 = and i64 %1, 9223372036854775804
  br label %123

.preheader31:                                     ; preds = %46, %70
  %56 = phi i64 [ %75, %70 ], [ 0, %46 ]
  %57 = shl i64 %56, 4
  %58 = getelementptr inbounds i8, ptr %47, i64 %57
  %59 = load i64, ptr %58, align 8, !tbaa !31
  %60 = icmp slt i64 %59, 0
  br i1 %60, label %69, label %61

61:                                               ; preds = %.preheader31
  %62 = getelementptr i8, ptr %58, i64 8
  %63 = load i64, ptr %62, align 8, !tbaa !31
  %64 = icmp slt i64 %59, %1
  %65 = icmp sgt i64 %63, -1
  %66 = icmp slt i64 %63, %2
  %67 = and i1 %65, %66
  %68 = select i1 %64, i1 %67, i1 false
  br i1 %68, label %70, label %69

69:                                               ; preds = %61, %.preheader31
  tail call void @buchar_sparse_coord_error() #29
  unreachable

70:                                               ; preds = %61
  %71 = getelementptr i64, ptr %37, i64 %59
  %72 = getelementptr i8, ptr %71, i64 8
  %73 = load i64, ptr %72, align 8, !tbaa !31
  %74 = add i64 %73, 1
  store i64 %74, ptr %72, align 8, !tbaa !31
  %75 = add nuw nsw i64 %56, 1
  %76 = icmp eq i64 %75, %11
  br i1 %76, label %.thread.loopexit, label %.preheader31, !llvm.loop !106

77:                                               ; preds = %123
  %78 = icmp eq i64 %52, 0
  br i1 %78, label %.loopexit30, label %79

79:                                               ; preds = %77, %.thread
  %80 = phi i64 [ %51, %.thread ], [ %139, %77 ]
  %81 = phi i64 [ 0, %.thread ], [ %55, %77 ]
  %82 = icmp ne i64 %52, 0
  tail call void @llvm.assume(i1 %82)
  br label %83

83:                                               ; preds = %83, %79
  %84 = phi i64 [ %90, %83 ], [ %80, %79 ]
  %85 = phi i64 [ %87, %83 ], [ %81, %79 ]
  %86 = phi i64 [ %91, %83 ], [ 0, %79 ]
  %87 = add nuw nsw i64 %85, 1
  %88 = getelementptr inbounds nuw i64, ptr %37, i64 %87
  %89 = load i64, ptr %88, align 8, !tbaa !31
  %90 = add i64 %89, %84
  store i64 %90, ptr %88, align 8, !tbaa !31
  %91 = add nuw nsw i64 %86, 1
  %92 = icmp eq i64 %91, %52
  br i1 %92, label %.loopexit30, label %83, !llvm.loop !107

.loopexit30:                                      ; preds = %83, %77
  %93 = icmp slt i64 %11, 0
  br i1 %93, label %.thread25, label %94

.thread25:                                        ; preds = %49, %.loopexit30
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.86, i64 noundef %11) #29
  unreachable

94:                                               ; preds = %.loopexit30
  %95 = icmp samesign ugt i64 %11, 2305843009213693951
  br i1 %95, label %96, label %97

96:                                               ; preds = %94
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.86, i64 noundef %11) #29
  unreachable

97:                                               ; preds = %94
  %98 = tail call ptr @calloc(i64 noundef %11, i64 noundef 8) #31
  %99 = icmp eq ptr %98, null
  br i1 %99, label %100, label %101

100:                                              ; preds = %97
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.86) #29
  unreachable

101:                                              ; preds = %97
  %102 = tail call { i64, i1 } @llvm.umul.with.overflow.i64(i64 range(i64 8, 17) %9, i64 %11)
  %103 = extractvalue { i64, i1 } %102, 1
  br i1 %103, label %104, label %105

104:                                              ; preds = %101
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.86, i64 noundef %11) #29
  unreachable

105:                                              ; preds = %101
  %106 = tail call ptr @calloc(i64 noundef %11, i64 noundef range(i64 8, 17) %9) #31
  %107 = icmp eq ptr %106, null
  br i1 %107, label %108, label %109

108:                                              ; preds = %105
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.86) #29
  unreachable

109:                                              ; preds = %105
  %110 = tail call ptr @calloc(i64 noundef %36, i64 noundef 8) #31
  %111 = icmp eq ptr %110, null
  br i1 %111, label %112, label %113

112:                                              ; preds = %109
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.86) #29
  unreachable

113:                                              ; preds = %109
  %114 = shl nuw i64 %29, 3
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %110, ptr nonnull align 1 %37, i64 %114, i1 false)
  %115 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %116 = load ptr, ptr %115, align 8, !tbaa !100
  %117 = icmp eq i64 %3, 0
  %118 = icmp eq i64 %3, 2
  %119 = icmp eq i64 %4, 0
  %120 = icmp ne i64 %3, 2
  %121 = and i1 %120, %8
  %122 = select i1 %8, i64 4, i64 3
  br label %145

123:                                              ; preds = %123, %54
  %124 = phi i64 [ %51, %54 ], [ %139, %123 ]
  %125 = phi i64 [ 0, %54 ], [ %136, %123 ]
  %126 = getelementptr inbounds nuw i64, ptr %37, i64 %125
  %127 = getelementptr inbounds nuw i8, ptr %126, i64 8
  %128 = load i64, ptr %127, align 8, !tbaa !31
  %129 = add i64 %128, %124
  store i64 %129, ptr %127, align 8, !tbaa !31
  %130 = getelementptr inbounds nuw i8, ptr %126, i64 16
  %131 = load i64, ptr %130, align 8, !tbaa !31
  %132 = add i64 %131, %129
  store i64 %132, ptr %130, align 8, !tbaa !31
  %133 = getelementptr inbounds nuw i8, ptr %126, i64 24
  %134 = load i64, ptr %133, align 8, !tbaa !31
  %135 = add i64 %134, %132
  store i64 %135, ptr %133, align 8, !tbaa !31
  %136 = add nuw nsw i64 %125, 4
  %137 = getelementptr inbounds nuw i64, ptr %37, i64 %136
  %138 = load i64, ptr %137, align 8, !tbaa !31
  %139 = add i64 %138, %135
  store i64 %139, ptr %137, align 8, !tbaa !31
  %140 = icmp eq i64 %136, %55
  br i1 %140, label %77, label %123, !llvm.loop !108

141:                                              ; preds = %195
  %142 = tail call ptr @calloc(i64 noundef %36, i64 noundef 8) #31
  %143 = icmp eq ptr %142, null
  br i1 %143, label %144, label %.preheader73

144:                                              ; preds = %141
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.86) #29
  unreachable

145:                                              ; preds = %113, %195
  %146 = phi i64 [ 0, %113 ], [ %196, %195 ]
  %147 = shl i64 %146, 4
  %148 = getelementptr inbounds i8, ptr %47, i64 %147
  %149 = load i64, ptr %148, align 8, !tbaa !31
  %150 = getelementptr inbounds i64, ptr %110, i64 %149
  %151 = load i64, ptr %150, align 8, !tbaa !31
  %152 = add i64 %151, 1
  store i64 %152, ptr %150, align 8, !tbaa !31
  %153 = getelementptr i8, ptr %148, i64 8
  %154 = load i64, ptr %153, align 8, !tbaa !31
  %155 = getelementptr inbounds i64, ptr %98, i64 %151
  store i64 %154, ptr %155, align 8, !tbaa !31
  %156 = mul i64 %146, %7
  %157 = getelementptr inbounds i8, ptr %116, i64 %156
  br i1 %117, label %163, label %158

158:                                              ; preds = %145
  %159 = load double, ptr %157, align 1, !noalias !109
  br i1 %118, label %160, label %165

160:                                              ; preds = %158
  %161 = getelementptr inbounds nuw i8, ptr %157, i64 8
  %162 = load double, ptr %161, align 1, !noalias !109
  br label %165

163:                                              ; preds = %145
  %164 = load i64, ptr %157, align 1, !noalias !109
  br i1 %119, label %167, label %170

165:                                              ; preds = %160, %158
  %166 = phi double [ %162, %160 ], [ 0.000000e+00, %158 ]
  br i1 %121, label %175, label %179

167:                                              ; preds = %163
  %168 = shl i64 %151, 3
  %169 = getelementptr inbounds i8, ptr %106, i64 %168
  br label %182

170:                                              ; preds = %163
  %171 = sitofp i64 %164 to double
  br i1 %121, label %175, label %172

172:                                              ; preds = %170
  %173 = shl i64 %151, %122
  %174 = getelementptr inbounds i8, ptr %106, i64 %173
  br label %185

175:                                              ; preds = %170, %165
  %176 = phi double [ %171, %170 ], [ %159, %165 ]
  %177 = shl i64 %151, 4
  %178 = getelementptr inbounds i8, ptr %106, i64 %177
  store double %176, ptr %178, align 1
  br label %190

179:                                              ; preds = %165
  %180 = shl i64 %151, %122
  %181 = getelementptr inbounds i8, ptr %106, i64 %180
  br i1 %119, label %182, label %185

182:                                              ; preds = %167, %179
  %183 = phi ptr [ %169, %167 ], [ %181, %179 ]
  %184 = phi i64 [ %164, %167 ], [ 0, %179 ]
  store i64 %184, ptr %183, align 1
  br label %195

185:                                              ; preds = %172, %179
  %186 = phi ptr [ %174, %172 ], [ %181, %179 ]
  %187 = phi i64 [ %173, %172 ], [ %180, %179 ]
  %188 = phi double [ 0.000000e+00, %172 ], [ %166, %179 ]
  %189 = phi double [ %171, %172 ], [ %159, %179 ]
  store double %189, ptr %186, align 1
  br i1 %8, label %190, label %195

190:                                              ; preds = %175, %185
  %191 = phi double [ 0.000000e+00, %175 ], [ %188, %185 ]
  %192 = phi i64 [ %177, %175 ], [ %187, %185 ]
  %193 = getelementptr inbounds i8, ptr %106, i64 %192
  %194 = getelementptr inbounds nuw i8, ptr %193, i64 8
  store double %191, ptr %194, align 1
  br label %195

195:                                              ; preds = %182, %185, %190
  %196 = add nuw nsw i64 %146, 1
  %197 = icmp eq i64 %196, %11
  br i1 %197, label %141, label %145, !llvm.loop !112

.loopexit26:                                      ; preds = %342, %.loopexit28
  %198 = phi i64 [ %205, %.loopexit28 ], [ %343, %342 ]
  %199 = icmp eq i64 %206, %1
  br i1 %199, label %200, label %.preheader73, !llvm.loop !113

200:                                              ; preds = %.loopexit26
  %201 = getelementptr inbounds i64, ptr %142, i64 %1
  store i64 %198, ptr %201, align 8, !tbaa !31
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %37, ptr nonnull align 1 %142, i64 %114, i1 false)
  tail call void @free(ptr noundef %142)
  tail call void @free(ptr noundef %110)
  store ptr %98, ptr %40, align 8, !tbaa !64
  %202 = getelementptr i8, ptr %hdr.i.i, i64 32
  store ptr %106, ptr %202, align 8, !tbaa !66
  store i64 %198, ptr %43, align 8, !tbaa !105
  br label %346

.preheader73:                                     ; preds = %141, %.loopexit26
  %203 = phi i64 [ %208, %.loopexit26 ], [ %51, %141 ]
  %204 = phi i64 [ %206, %.loopexit26 ], [ 0, %141 ]
  %205 = phi i64 [ %198, %.loopexit26 ], [ 0, %141 ]
  %206 = add nuw nsw i64 %204, 1
  %207 = getelementptr inbounds nuw i64, ptr %37, i64 %206
  %208 = load i64, ptr %207, align 8, !tbaa !31
  %209 = getelementptr inbounds nuw i64, ptr %142, i64 %204
  store i64 %205, ptr %209, align 8, !tbaa !31
  %210 = icmp slt i64 %203, %208
  br i1 %210, label %.preheader29, label %.loopexit28

.preheader29:                                     ; preds = %.preheader73, %.loopexit
  %211 = phi i64 [ %245, %.loopexit ], [ %203, %.preheader73 ]
  %212 = icmp sgt i64 %211, %203
  br i1 %212, label %213, label %.loopexit

213:                                              ; preds = %.preheader29
  %214 = getelementptr inbounds i64, ptr %98, i64 %211
  %215 = load i64, ptr %214, align 8, !tbaa !31
  br label %216

216:                                              ; preds = %213, %243
  %217 = phi i64 [ %218, %243 ], [ %211, %213 ]
  %218 = add nsw i64 %217, -1
  %219 = getelementptr inbounds i64, ptr %98, i64 %218
  %220 = load i64, ptr %219, align 8, !tbaa !31
  %221 = icmp slt i64 %215, %220
  br i1 %221, label %222, label %.loopexit

222:                                              ; preds = %216
  %223 = getelementptr inbounds i64, ptr %98, i64 %217
  store i64 %220, ptr %223, align 8, !tbaa !31
  store i64 %215, ptr %219, align 8, !tbaa !31
  %224 = shl i64 %217, %122
  %225 = getelementptr inbounds i8, ptr %106, i64 %224
  %226 = load i64, ptr %225, align 1, !noalias !114
  br i1 %119, label %228, label %227

227:                                              ; preds = %222
  br i1 %8, label %236, label %232

228:                                              ; preds = %222
  %229 = shl i64 %218, 3
  %230 = getelementptr inbounds i8, ptr %106, i64 %229
  %231 = load i64, ptr %230, align 1, !noalias !117
  store i64 %231, ptr %225, align 1
  store i64 %226, ptr %230, align 1
  br label %243

232:                                              ; preds = %227
  %233 = shl i64 %218, 3
  %234 = getelementptr inbounds i8, ptr %106, i64 %233
  %235 = load i64, ptr %234, align 1, !noalias !117
  store i64 %235, ptr %225, align 1
  store i64 %226, ptr %234, align 1
  br label %243

236:                                              ; preds = %227
  %237 = getelementptr inbounds nuw i8, ptr %225, i64 8
  %238 = load i64, ptr %237, align 1, !noalias !114
  %239 = shl i64 %218, 4
  %240 = getelementptr inbounds i8, ptr %106, i64 %239
  %241 = getelementptr inbounds nuw i8, ptr %240, i64 8
  %242 = load <2 x i64>, ptr %240, align 1, !noalias !117
  store <2 x i64> %242, ptr %225, align 1
  store i64 %226, ptr %240, align 1
  store i64 %238, ptr %241, align 1
  br label %243

243:                                              ; preds = %232, %228, %236
  %244 = icmp sgt i64 %218, %203
  br i1 %244, label %216, label %.loopexit, !llvm.loop !120

.loopexit:                                        ; preds = %216, %243, %.preheader29
  %245 = add nsw i64 %211, 1
  %246 = icmp eq i64 %245, %208
  br i1 %246, label %.preheader27, label %.preheader29, !llvm.loop !121

.loopexit28:                                      ; preds = %300, %.preheader73
  %247 = phi i64 [ %205, %.preheader73 ], [ %301, %300 ]
  %248 = icmp slt i64 %205, %247
  br i1 %248, label %.preheader, label %.loopexit26

.preheader27:                                     ; preds = %.loopexit, %300
  %249 = phi i64 [ %302, %300 ], [ %203, %.loopexit ]
  %250 = phi i64 [ %301, %300 ], [ %205, %.loopexit ]
  %251 = getelementptr inbounds i64, ptr %98, i64 %249
  %252 = load i64, ptr %251, align 8, !tbaa !31
  %253 = shl i64 %249, %122
  %254 = getelementptr inbounds i8, ptr %106, i64 %253
  br i1 %119, label %255, label %257

255:                                              ; preds = %.preheader27
  %256 = load i64, ptr %254, align 1, !noalias !122
  br label %262

257:                                              ; preds = %.preheader27
  %258 = load double, ptr %254, align 1, !noalias !122
  br i1 %8, label %259, label %262

259:                                              ; preds = %257
  %260 = getelementptr inbounds nuw i8, ptr %254, i64 8
  %261 = load double, ptr %260, align 1, !noalias !122
  br label %262

262:                                              ; preds = %255, %257, %259
  %263 = phi double [ 0.000000e+00, %255 ], [ %261, %259 ], [ 0.000000e+00, %257 ]
  %264 = phi double [ 0.000000e+00, %255 ], [ %258, %259 ], [ %258, %257 ]
  %265 = phi i64 [ %256, %255 ], [ 0, %259 ], [ 0, %257 ]
  %266 = icmp sgt i64 %250, %205
  br i1 %266, label %267, label %290

267:                                              ; preds = %262
  %268 = add nsw i64 %250, -1
  %269 = getelementptr inbounds i64, ptr %98, i64 %268
  %270 = load i64, ptr %269, align 8, !tbaa !31
  %271 = icmp eq i64 %270, %252
  br i1 %271, label %272, label %290

272:                                              ; preds = %267
  %273 = shl i64 %268, %122
  %274 = getelementptr inbounds i8, ptr %106, i64 %273
  br i1 %119, label %277, label %275

275:                                              ; preds = %272
  %276 = load double, ptr %274, align 1, !noalias !125
  br i1 %8, label %282, label %280

277:                                              ; preds = %272
  %278 = load i64, ptr %274, align 1, !noalias !125
  %279 = add i64 %278, %265
  store i64 %279, ptr %274, align 1
  br label %300

280:                                              ; preds = %275
  %281 = fadd double %264, %276
  store double %281, ptr %274, align 1
  br label %300

282:                                              ; preds = %275
  %283 = getelementptr inbounds nuw i8, ptr %274, i64 8
  %284 = load double, ptr %283, align 1, !noalias !125
  %285 = insertelement <2 x double> poison, double %264, i64 0
  %286 = insertelement <2 x double> %285, double %263, i64 1
  %287 = insertelement <2 x double> poison, double %276, i64 0
  %288 = insertelement <2 x double> %287, double %284, i64 1
  %289 = fadd <2 x double> %286, %288
  store <2 x double> %289, ptr %274, align 1
  br label %300

290:                                              ; preds = %267, %262
  %291 = getelementptr inbounds i64, ptr %98, i64 %250
  store i64 %252, ptr %291, align 8, !tbaa !31
  %292 = shl i64 %250, %122
  %293 = getelementptr inbounds i8, ptr %106, i64 %292
  br i1 %119, label %294, label %295

294:                                              ; preds = %290
  store i64 %265, ptr %293, align 1
  br label %298

295:                                              ; preds = %290
  store double %264, ptr %293, align 1
  br i1 %8, label %296, label %298

296:                                              ; preds = %295
  %297 = getelementptr inbounds nuw i8, ptr %293, i64 8
  store double %263, ptr %297, align 1
  br label %298

298:                                              ; preds = %294, %295, %296
  %299 = add i64 %250, 1
  br label %300

300:                                              ; preds = %282, %277, %280, %298
  %301 = phi i64 [ %299, %298 ], [ %250, %280 ], [ %250, %277 ], [ %250, %282 ]
  %302 = add nsw i64 %249, 1
  %303 = icmp eq i64 %302, %208
  br i1 %303, label %.loopexit28, label %.preheader27, !llvm.loop !128

.preheader:                                       ; preds = %.loopexit28, %342
  %304 = phi i64 [ %344, %342 ], [ %205, %.loopexit28 ]
  %305 = phi i64 [ %343, %342 ], [ %205, %.loopexit28 ]
  %306 = shl i64 %304, %122
  %307 = getelementptr inbounds i8, ptr %106, i64 %306
  br i1 %119, label %308, label %311

308:                                              ; preds = %.preheader
  %309 = load i64, ptr %307, align 1, !noalias !129
  %310 = icmp eq i64 %309, 0
  br i1 %310, label %342, label %321

311:                                              ; preds = %.preheader
  %312 = load double, ptr %307, align 1, !noalias !129
  br i1 %8, label %313, label %319

313:                                              ; preds = %311
  %314 = getelementptr inbounds nuw i8, ptr %307, i64 8
  %315 = load double, ptr %314, align 1, !noalias !129
  %316 = fcmp oeq double %312, 0.000000e+00
  %317 = fcmp oeq double %315, 0.000000e+00
  %318 = select i1 %316, i1 %317, i1 false
  br i1 %318, label %342, label %333

319:                                              ; preds = %311
  %320 = fcmp oeq double %312, 0.000000e+00
  br i1 %320, label %342, label %327

321:                                              ; preds = %308
  %322 = getelementptr inbounds i64, ptr %98, i64 %304
  %323 = load i64, ptr %322, align 8, !tbaa !31
  %324 = getelementptr inbounds i64, ptr %98, i64 %305
  store i64 %323, ptr %324, align 8, !tbaa !31
  %325 = shl i64 %305, 3
  %326 = getelementptr inbounds i8, ptr %106, i64 %325
  store i64 %309, ptr %326, align 1
  br label %340

327:                                              ; preds = %319
  %328 = getelementptr inbounds i64, ptr %98, i64 %304
  %329 = load i64, ptr %328, align 8, !tbaa !31
  %330 = getelementptr inbounds i64, ptr %98, i64 %305
  store i64 %329, ptr %330, align 8, !tbaa !31
  %331 = shl i64 %305, 3
  %332 = getelementptr inbounds i8, ptr %106, i64 %331
  store double %312, ptr %332, align 1
  br label %340

333:                                              ; preds = %313
  %334 = getelementptr inbounds i64, ptr %98, i64 %304
  %335 = load i64, ptr %334, align 8, !tbaa !31
  %336 = getelementptr inbounds i64, ptr %98, i64 %305
  store i64 %335, ptr %336, align 8, !tbaa !31
  %337 = shl i64 %305, 4
  %338 = getelementptr inbounds i8, ptr %106, i64 %337
  store double %312, ptr %338, align 1
  %339 = getelementptr inbounds nuw i8, ptr %338, i64 8
  store double %315, ptr %339, align 1
  br label %340

340:                                              ; preds = %327, %321, %333
  %341 = add i64 %305, 1
  br label %342

342:                                              ; preds = %313, %308, %319, %340
  %343 = phi i64 [ %341, %340 ], [ %305, %319 ], [ %305, %308 ], [ %305, %313 ]
  %344 = add nsw i64 %304, 1
  %345 = icmp eq i64 %344, %247
  br i1 %345, label %.loopexit26, label %.preheader, !llvm.loop !132

346:                                              ; preds = %buchar_sparsematrix_new.exit, %200
  ret ptr %payload.i.i
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_sparsematrix_get(ptr noundef readonly captures(none) %0, i64 noundef %1, i64 noundef %2, ptr noundef writeonly captures(none) %3) local_unnamed_addr #2 {
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %6 = load i64, ptr %5, align 8, !tbaa !59
  %7 = icmp slt i64 %1, 0
  br i1 %7, label %18, label %8

8:                                                ; preds = %4
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %10 = load i64, ptr %9, align 8, !tbaa !61
  %11 = icmp sge i64 %1, %10
  %12 = icmp slt i64 %2, 0
  %13 = or i1 %12, %11
  br i1 %13, label %18, label %14

14:                                               ; preds = %8
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %16 = load i64, ptr %15, align 8, !tbaa !62
  %17 = icmp slt i64 %2, %16
  br i1 %17, label %19, label %18

18:                                               ; preds = %14, %8, %4
  tail call void @buchar_sparse_index_error(i64 noundef %1, i64 noundef %2) #29
  unreachable

19:                                               ; preds = %14
  %20 = load ptr, ptr %0, align 8, !tbaa !63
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
  %34 = load ptr, ptr %25, align 8, !tbaa !64
  %35 = getelementptr inbounds i64, ptr %34, i64 %33
  %36 = load i64, ptr %35, align 8, !tbaa !31
  %37 = icmp eq i64 %36, %2
  %38 = icmp slt i64 %36, %2
  %39 = add i64 %33, 1
  %40 = select i1 %38, i64 %27, i64 %33
  %41 = select i1 %38, i64 %39, i64 %28
  br i1 %37, label %42, label %26, !llvm.loop !65

42:                                               ; preds = %30
  %43 = icmp sgt i64 %33, -1
  br i1 %43, label %44, label %.loopexit

44:                                               ; preds = %42
  %45 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %46 = load ptr, ptr %45, align 8, !tbaa !66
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
define dso_local void @buchar_linalg_spmv_c128(ptr noundef writeonly captures(none) %0, i64 noundef %1, ptr noalias noundef readonly captures(none) %2, ptr noalias noundef readonly captures(none) %3, ptr noundef readonly captures(none) %4, i64 noundef %5, ptr noundef readonly captures(none) %6, i64 noundef %7, i64 noundef %8, i64 noundef %9) local_unnamed_addr #23 {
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
  store <2 x double> %21, ptr %23, align 8, !tbaa !41
  %24 = icmp eq i64 %17, %9
  br i1 %24, label %.loopexit4, label %14, !llvm.loop !44

.preheader:                                       ; preds = %14, %56
  %25 = phi i64 [ %70, %56 ], [ %15, %14 ]
  %26 = phi <2 x double> [ %69, %56 ], [ zeroinitializer, %14 ]
  switch i64 %5, label %34 [
    i64 2, label %27
    i64 1, label %30
  ]

27:                                               ; preds = %.preheader
  %28 = getelementptr inbounds { double, double }, ptr %4, i64 %25
  %29 = load <2 x double>, ptr %28, align 8, !tbaa !41
  br label %39

30:                                               ; preds = %.preheader
  %31 = getelementptr inbounds double, ptr %4, i64 %25
  %32 = load double, ptr %31, align 8, !tbaa !41, !noalias !133
  %33 = insertelement <2 x double> <double poison, double 0.000000e+00>, double %32, i64 0
  br label %39

34:                                               ; preds = %.preheader
  %35 = getelementptr inbounds i64, ptr %4, i64 %25
  %36 = load i64, ptr %35, align 8, !tbaa !31, !noalias !133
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
  %46 = load double, ptr %45, align 8, !tbaa !41
  %47 = getelementptr inbounds nuw i8, ptr %45, i64 8
  %48 = load double, ptr %47, align 8, !tbaa !41
  br label %56

49:                                               ; preds = %39
  %50 = getelementptr inbounds double, ptr %6, i64 %43
  %51 = load double, ptr %50, align 8, !tbaa !41, !noalias !136
  br label %56

52:                                               ; preds = %39
  %53 = getelementptr inbounds i64, ptr %6, i64 %43
  %54 = load i64, ptr %53, align 8, !tbaa !31, !noalias !136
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
  br i1 %71, label %.loopexit, label %.preheader, !llvm.loop !49
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @buchar_linalg_spmvt_c128(ptr noundef captures(none) %0, i64 noundef %1, ptr noalias noundef readonly captures(none) %2, ptr noalias noundef readonly captures(none) %3, ptr noundef readonly captures(none) %4, i64 noundef %5, ptr noundef readonly captures(none) %6, i64 noundef %7, i64 noundef %8, i64 noundef %9, i64 noundef %10) local_unnamed_addr #23 {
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
  br i1 %30, label %.loopexit6, label %23, !llvm.loop !139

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
  br i1 %58, label %18, label %32, !llvm.loop !86

.loopexit:                                        ; preds = %98, %74
  %59 = icmp eq i64 %78, %9
  br i1 %59, label %.loopexit5, label %.preheader, !llvm.loop !87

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
  %64 = load <2 x double>, ptr %63, align 8, !tbaa !41
  br label %74

65:                                               ; preds = %.preheader
  %66 = getelementptr inbounds double, ptr %6, i64 %61
  %67 = load double, ptr %66, align 8, !tbaa !41, !noalias !140
  %68 = insertelement <2 x double> <double poison, double 0.000000e+00>, double %67, i64 0
  br label %74

69:                                               ; preds = %.preheader
  %70 = getelementptr inbounds i64, ptr %6, i64 %61
  %71 = load i64, ptr %70, align 8, !tbaa !31, !noalias !140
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
  %88 = load double, ptr %87, align 8, !tbaa !41
  %89 = getelementptr inbounds nuw i8, ptr %87, i64 8
  %90 = load double, ptr %89, align 8, !tbaa !41
  br label %98

91:                                               ; preds = %84
  %92 = getelementptr inbounds double, ptr %4, i64 %85
  %93 = load double, ptr %92, align 8, !tbaa !41, !noalias !143
  br label %98

94:                                               ; preds = %84
  %95 = getelementptr inbounds i64, ptr %4, i64 %85
  %96 = load i64, ptr %95, align 8, !tbaa !31, !noalias !143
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
  %114 = load <2 x double>, ptr %104, align 8, !tbaa !41
  %115 = fadd <2 x double> %114, %113
  store <2 x double> %115, ptr %104, align 8, !tbaa !41
  %116 = add nsw i64 %85, 1
  %117 = icmp eq i64 %116, %80
  br i1 %117, label %.loopexit, label %84, !llvm.loop !91
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #24

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #24

; Function Attrs: nounwind memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local void @buchar_linalg_sptranspose_c128(ptr dead_on_unwind noalias writable writeonly sret({ i32, i64 }) align 8 captures(none) %0, ptr noalias noundef writeonly captures(none) initializes((0, 8)) %1, ptr noalias noundef writeonly captures(none) initializes((0, 8)) %2, ptr noalias noundef writeonly captures(none) initializes((0, 8)) %3, ptr noalias noundef writeonly captures(none) initializes((0, 8)) %4, ptr noalias noundef readonly captures(none) %5, ptr noalias noundef readonly captures(none) %6, ptr noundef readonly captures(none) %7, i64 noundef %8, i64 noundef %9, i64 noundef %10) local_unnamed_addr #25 {
  %12 = alloca %struct.bucle_rt_workspace, align 8
  tail call void @llvm.experimental.noalias.scope.decl(metadata !146)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !149)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !151)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !153)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !155)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !157)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !159)
  store ptr null, ptr %1, align 8, !tbaa !161, !alias.scope !149, !noalias !162
  store ptr null, ptr %2, align 8, !tbaa !161, !alias.scope !151, !noalias !164
  store ptr null, ptr %3, align 8, !tbaa !165, !alias.scope !153, !noalias !166
  store i64 0, ptr %4, align 8, !tbaa !31, !alias.scope !155, !noalias !167
  %13 = getelementptr inbounds i64, ptr %5, i64 %8
  %14 = load i64, ptr %13, align 8, !tbaa !31, !alias.scope !157, !noalias !168
  call void @llvm.lifetime.start.p0(ptr nonnull %12) #29, !noalias !169
  %15 = add i64 %9, 1
  %16 = icmp ult i64 %15, 2305843009213693952
  br i1 %16, label %17, label %sparse_transpose_impl.exit.thread

17:                                               ; preds = %11
  %18 = shl nuw i64 %15, 3
  %19 = tail call i64 @llvm.umax.i64(i64 %18, i64 1)
  %20 = tail call ptr @malloc(i64 noundef %19) #33
  %21 = icmp eq ptr %20, null
  br i1 %21, label %sparse_transpose_impl.exit.thread, label %22

22:                                               ; preds = %17
  %23 = getelementptr inbounds nuw i8, ptr %12, i64 8
  store ptr %20, ptr %23, align 8, !tbaa !170, !noalias !169
  %24 = icmp ult i64 %14, 2305843009213693952
  br i1 %24, label %25, label %46

25:                                               ; preds = %22
  %26 = shl nuw i64 %14, 3
  %27 = tail call i64 @llvm.umax.i64(i64 %26, i64 1)
  %28 = tail call ptr @malloc(i64 noundef %27) #33
  %29 = icmp eq ptr %28, null
  br i1 %29, label %46, label %30

30:                                               ; preds = %25
  %31 = getelementptr inbounds nuw i8, ptr %12, i64 24
  store ptr %28, ptr %31, align 8, !tbaa !170, !noalias !169
  %32 = icmp samesign ugt i64 %14, 1152921504606846975
  br i1 %32, label %46, label %33

33:                                               ; preds = %30
  %34 = shl nuw i64 %14, 4
  %35 = tail call i64 @llvm.umax.i64(i64 %34, i64 1)
  %36 = tail call ptr @malloc(i64 noundef %35) #33
  %37 = icmp eq ptr %36, null
  br i1 %37, label %46, label %38

38:                                               ; preds = %33
  %39 = getelementptr inbounds nuw i8, ptr %12, i64 40
  store ptr %36, ptr %39, align 8, !tbaa !170, !noalias !169
  %40 = icmp slt i64 %9, 0
  br i1 %40, label %46, label %41

41:                                               ; preds = %38
  %42 = shl nuw i64 %9, 3
  %43 = tail call i64 @llvm.umax.i64(i64 %42, i64 1)
  %44 = tail call ptr @malloc(i64 noundef %43) #33
  %45 = icmp eq ptr %44, null
  br i1 %45, label %46, label %54

46:                                               ; preds = %41, %38, %33, %30, %25, %22
  %47 = phi i64 [ 2, %30 ], [ 1, %25 ], [ 3, %38 ], [ 2, %33 ], [ 1, %22 ], [ 3, %41 ]
  br label %48

48:                                               ; preds = %48, %46
  %49 = phi i64 [ 0, %46 ], [ %52, %48 ]
  %50 = getelementptr inbounds nuw %struct.bucle_rt_ws_block, ptr %23, i64 %49
  %51 = load ptr, ptr %50, align 8, !tbaa !170, !noalias !172
  tail call void @free(ptr noundef %51), !noalias !172
  %52 = add nuw nsw i64 %49, 1
  %53 = icmp eq i64 %52, %47
  br i1 %53, label %sparse_transpose_impl.exit.thread, label %48, !llvm.loop !175

54:                                               ; preds = %41
  %55 = add nuw i64 %42, 8
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(1) %20, i8 0, i64 %55, i1 false), !tbaa !31, !noalias !169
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
  %71 = load i64, ptr %70, align 8, !tbaa !31, !alias.scope !159, !noalias !176
  %72 = getelementptr i64, ptr %20, i64 %71
  %73 = getelementptr i8, ptr %72, i64 8
  %74 = load i64, ptr %73, align 8, !tbaa !31, !noalias !169
  %75 = add i64 %74, 1
  store i64 %75, ptr %73, align 8, !tbaa !31, !noalias !169
  %76 = add nuw nsw i64 %68, 1
  %77 = add nuw nsw i64 %69, 1
  %78 = icmp eq i64 %77, %58
  br i1 %78, label %.loopexit13.i, label %67, !llvm.loop !177

.loopexit13.i:                                    ; preds = %67, %62, %54
  %79 = icmp eq i64 %9, 0
  br i1 %79, label %184, label %80

80:                                               ; preds = %.loopexit13.i
  %81 = load i64, ptr %20, align 8, !tbaa !31, !noalias !169
  %82 = and i64 %9, 7
  %83 = icmp samesign ult i64 %9, 8
  br i1 %83, label %140, label %84

84:                                               ; preds = %80
  %85 = and i64 %9, 9223372036854775800
  br label %154

86:                                               ; preds = %86, %60
  %87 = phi i64 [ 0, %60 ], [ %136, %86 ]
  %88 = getelementptr inbounds nuw i64, ptr %6, i64 %87
  %89 = load i64, ptr %88, align 8, !tbaa !31, !alias.scope !159, !noalias !176
  %90 = getelementptr i64, ptr %20, i64 %89
  %91 = getelementptr i8, ptr %90, i64 8
  %92 = load i64, ptr %91, align 8, !tbaa !31, !noalias !169
  %93 = add i64 %92, 1
  store i64 %93, ptr %91, align 8, !tbaa !31, !noalias !169
  %94 = getelementptr inbounds nuw i8, ptr %88, i64 8
  %95 = load i64, ptr %94, align 8, !tbaa !31, !alias.scope !159, !noalias !176
  %96 = getelementptr i64, ptr %20, i64 %95
  %97 = getelementptr i8, ptr %96, i64 8
  %98 = load i64, ptr %97, align 8, !tbaa !31, !noalias !169
  %99 = add i64 %98, 1
  store i64 %99, ptr %97, align 8, !tbaa !31, !noalias !169
  %100 = getelementptr inbounds nuw i8, ptr %88, i64 16
  %101 = load i64, ptr %100, align 8, !tbaa !31, !alias.scope !159, !noalias !176
  %102 = getelementptr i64, ptr %20, i64 %101
  %103 = getelementptr i8, ptr %102, i64 8
  %104 = load i64, ptr %103, align 8, !tbaa !31, !noalias !169
  %105 = add i64 %104, 1
  store i64 %105, ptr %103, align 8, !tbaa !31, !noalias !169
  %106 = getelementptr inbounds nuw i8, ptr %88, i64 24
  %107 = load i64, ptr %106, align 8, !tbaa !31, !alias.scope !159, !noalias !176
  %108 = getelementptr i64, ptr %20, i64 %107
  %109 = getelementptr i8, ptr %108, i64 8
  %110 = load i64, ptr %109, align 8, !tbaa !31, !noalias !169
  %111 = add i64 %110, 1
  store i64 %111, ptr %109, align 8, !tbaa !31, !noalias !169
  %112 = getelementptr inbounds nuw i8, ptr %88, i64 32
  %113 = load i64, ptr %112, align 8, !tbaa !31, !alias.scope !159, !noalias !176
  %114 = getelementptr i64, ptr %20, i64 %113
  %115 = getelementptr i8, ptr %114, i64 8
  %116 = load i64, ptr %115, align 8, !tbaa !31, !noalias !169
  %117 = add i64 %116, 1
  store i64 %117, ptr %115, align 8, !tbaa !31, !noalias !169
  %118 = getelementptr inbounds nuw i8, ptr %88, i64 40
  %119 = load i64, ptr %118, align 8, !tbaa !31, !alias.scope !159, !noalias !176
  %120 = getelementptr i64, ptr %20, i64 %119
  %121 = getelementptr i8, ptr %120, i64 8
  %122 = load i64, ptr %121, align 8, !tbaa !31, !noalias !169
  %123 = add i64 %122, 1
  store i64 %123, ptr %121, align 8, !tbaa !31, !noalias !169
  %124 = getelementptr inbounds nuw i8, ptr %88, i64 48
  %125 = load i64, ptr %124, align 8, !tbaa !31, !alias.scope !159, !noalias !176
  %126 = getelementptr i64, ptr %20, i64 %125
  %127 = getelementptr i8, ptr %126, i64 8
  %128 = load i64, ptr %127, align 8, !tbaa !31, !noalias !169
  %129 = add i64 %128, 1
  store i64 %129, ptr %127, align 8, !tbaa !31, !noalias !169
  %130 = getelementptr inbounds nuw i8, ptr %88, i64 56
  %131 = load i64, ptr %130, align 8, !tbaa !31, !alias.scope !159, !noalias !176
  %132 = getelementptr i64, ptr %20, i64 %131
  %133 = getelementptr i8, ptr %132, i64 8
  %134 = load i64, ptr %133, align 8, !tbaa !31, !noalias !169
  %135 = add i64 %134, 1
  store i64 %135, ptr %133, align 8, !tbaa !31, !noalias !169
  %136 = add nuw nsw i64 %87, 8
  %137 = icmp eq i64 %136, %61
  br i1 %137, label %62, label %86, !llvm.loop !178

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
  %150 = load i64, ptr %149, align 8, !tbaa !31, !noalias !169
  %151 = add i64 %150, %145
  store i64 %151, ptr %149, align 8, !tbaa !31, !noalias !169
  %152 = add nuw nsw i64 %147, 1
  %153 = icmp eq i64 %152, %82
  br i1 %153, label %.loopexit12.i, label %144, !llvm.loop !179

.loopexit12.i:                                    ; preds = %144, %138
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(1) %44, ptr noundef nonnull align 8 dereferenceable(1) %20, i64 %42, i1 false), !tbaa !31, !noalias !169
  br label %184

154:                                              ; preds = %154, %84
  %155 = phi i64 [ %81, %84 ], [ %182, %154 ]
  %156 = phi i64 [ 0, %84 ], [ %179, %154 ]
  %157 = getelementptr inbounds nuw i64, ptr %20, i64 %156
  %158 = getelementptr inbounds nuw i8, ptr %157, i64 8
  %159 = load i64, ptr %158, align 8, !tbaa !31, !noalias !169
  %160 = add i64 %159, %155
  store i64 %160, ptr %158, align 8, !tbaa !31, !noalias !169
  %161 = getelementptr inbounds nuw i8, ptr %157, i64 16
  %162 = load i64, ptr %161, align 8, !tbaa !31, !noalias !169
  %163 = add i64 %162, %160
  store i64 %163, ptr %161, align 8, !tbaa !31, !noalias !169
  %164 = getelementptr inbounds nuw i8, ptr %157, i64 24
  %165 = load i64, ptr %164, align 8, !tbaa !31, !noalias !169
  %166 = add i64 %165, %163
  store i64 %166, ptr %164, align 8, !tbaa !31, !noalias !169
  %167 = getelementptr inbounds nuw i8, ptr %157, i64 32
  %168 = load i64, ptr %167, align 8, !tbaa !31, !noalias !169
  %169 = add i64 %168, %166
  store i64 %169, ptr %167, align 8, !tbaa !31, !noalias !169
  %170 = getelementptr inbounds nuw i8, ptr %157, i64 40
  %171 = load i64, ptr %170, align 8, !tbaa !31, !noalias !169
  %172 = add i64 %171, %169
  store i64 %172, ptr %170, align 8, !tbaa !31, !noalias !169
  %173 = getelementptr inbounds nuw i8, ptr %157, i64 48
  %174 = load i64, ptr %173, align 8, !tbaa !31, !noalias !169
  %175 = add i64 %174, %172
  store i64 %175, ptr %173, align 8, !tbaa !31, !noalias !169
  %176 = getelementptr inbounds nuw i8, ptr %157, i64 56
  %177 = load i64, ptr %176, align 8, !tbaa !31, !noalias !169
  %178 = add i64 %177, %175
  store i64 %178, ptr %176, align 8, !tbaa !31, !noalias !169
  %179 = add nuw nsw i64 %156, 8
  %180 = getelementptr inbounds nuw i64, ptr %20, i64 %179
  %181 = load i64, ptr %180, align 8, !tbaa !31, !noalias !169
  %182 = add i64 %181, %178
  store i64 %182, ptr %180, align 8, !tbaa !31, !noalias !169
  %183 = icmp eq i64 %179, %85
  br i1 %183, label %138, label %154, !llvm.loop !180

184:                                              ; preds = %.loopexit12.i, %.loopexit13.i
  %185 = icmp sgt i64 %8, 0
  br i1 %185, label %186, label %sparse_transpose_impl.exit

186:                                              ; preds = %184
  %187 = load i64, ptr %5, align 8, !tbaa !31, !alias.scope !157, !noalias !168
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
  %198 = load i64, ptr %197, align 8, !tbaa !31, !alias.scope !159, !noalias !176
  %199 = getelementptr inbounds i64, ptr %44, i64 %198
  %200 = load i64, ptr %199, align 8, !tbaa !31, !noalias !169
  %201 = add i64 %200, 1
  store i64 %201, ptr %199, align 8, !tbaa !31, !noalias !169
  %202 = getelementptr inbounds i64, ptr %28, i64 %200
  store i64 %209, ptr %202, align 8, !tbaa !31, !noalias !169
  %203 = shl i64 %200, 4
  %204 = getelementptr i8, ptr %36, i64 %203
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %204, ptr noundef nonnull readonly align 1 dereferenceable(16) %196, i64 16, i1 false), !tbaa !181, !noalias !182
  br label %205

205:                                              ; preds = %207, %190, %188
  %206 = icmp eq i64 %210, %8
  br i1 %206, label %sparse_transpose_impl.exit, label %207, !llvm.loop !183

207:                                              ; preds = %205, %186
  %208 = phi i64 [ %212, %205 ], [ %187, %186 ]
  %209 = phi i64 [ %210, %205 ], [ 0, %186 ]
  %210 = add nuw nsw i64 %209, 1
  %211 = getelementptr inbounds nuw i64, ptr %5, i64 %210
  %212 = load i64, ptr %211, align 8, !tbaa !31, !alias.scope !157, !noalias !168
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
  %228 = load i64, ptr %227, align 8, !tbaa !31, !alias.scope !159, !noalias !176
  %229 = getelementptr inbounds i64, ptr %44, i64 %228
  %230 = load i64, ptr %229, align 8, !tbaa !31, !noalias !169
  %231 = add i64 %230, 1
  store i64 %231, ptr %229, align 8, !tbaa !31, !noalias !169
  %232 = getelementptr inbounds i64, ptr %28, i64 %230
  store i64 %209, ptr %232, align 8, !tbaa !31, !noalias !169
  %233 = shl i64 %230, 4
  %234 = getelementptr i8, ptr %36, i64 %233
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %234, ptr noundef nonnull readonly align 1 dereferenceable(16) %226, i64 16, i1 false), !tbaa !181, !noalias !182
  %235 = add i64 %222, %216
  %236 = shl i64 %235, 4
  %237 = getelementptr i8, ptr %7, i64 %236
  %238 = getelementptr i8, ptr %227, i64 8
  %239 = load i64, ptr %238, align 8, !tbaa !31, !alias.scope !159, !noalias !176
  %240 = getelementptr inbounds i64, ptr %44, i64 %239
  %241 = load i64, ptr %240, align 8, !tbaa !31, !noalias !169
  %242 = add i64 %241, 1
  store i64 %242, ptr %240, align 8, !tbaa !31, !noalias !169
  %243 = getelementptr inbounds i64, ptr %28, i64 %241
  store i64 %209, ptr %243, align 8, !tbaa !31, !noalias !169
  %244 = shl i64 %241, 4
  %245 = getelementptr i8, ptr %36, i64 %244
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %245, ptr noundef nonnull readonly align 1 dereferenceable(16) %237, i64 16, i1 false), !tbaa !181, !noalias !182
  %246 = add nsw i64 %223, 2
  %247 = add i64 %222, 2
  %248 = icmp eq i64 %247, %220
  br i1 %248, label %188, label %221, !llvm.loop !184

sparse_transpose_impl.exit.thread:                ; preds = %48, %11, %17
  store i32 1, ptr %0, align 8, !tbaa !17, !alias.scope !146, !noalias !185
  %249 = getelementptr inbounds nuw i8, ptr %0, i64 8
  store i64 0, ptr %249, align 8, !tbaa !31, !alias.scope !146, !noalias !185
  call void @llvm.lifetime.end.p0(ptr nonnull %12) #29, !noalias !169
  br label %.loopexit

sparse_transpose_impl.exit:                       ; preds = %205, %184
  tail call void @free(ptr noundef %44), !noalias !169
  store ptr %20, ptr %1, align 8, !tbaa !161, !alias.scope !149, !noalias !162
  store ptr %28, ptr %2, align 8, !tbaa !161, !alias.scope !151, !noalias !164
  store ptr %36, ptr %3, align 8, !tbaa !165, !alias.scope !153, !noalias !166
  store i64 %14, ptr %4, align 8, !tbaa !31, !alias.scope !155, !noalias !167
  store i32 0, ptr %0, align 8, !tbaa !17, !alias.scope !146, !noalias !185
  %250 = getelementptr inbounds nuw i8, ptr %0, i64 8
  store i64 -1, ptr %250, align 8, !tbaa !31, !alias.scope !146, !noalias !185
  call void @llvm.lifetime.end.p0(ptr nonnull %12) #29, !noalias !169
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
  %279 = load <8 x double>, ptr %263, align 8, !tbaa !186
  %280 = load <8 x double>, ptr %267, align 8, !tbaa !186
  %281 = load <8 x double>, ptr %271, align 8, !tbaa !186
  %282 = load <8 x double>, ptr %275, align 8, !tbaa !186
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
  store double %284, ptr %263, align 8, !tbaa !186
  store double %285, ptr %264, align 8, !tbaa !186
  store double %286, ptr %265, align 8, !tbaa !186
  store double %287, ptr %266, align 8, !tbaa !186
  store double %289, ptr %267, align 8, !tbaa !186
  store double %290, ptr %268, align 8, !tbaa !186
  store double %291, ptr %269, align 8, !tbaa !186
  store double %292, ptr %270, align 8, !tbaa !186
  store double %294, ptr %271, align 8, !tbaa !186
  store double %295, ptr %272, align 8, !tbaa !186
  store double %296, ptr %273, align 8, !tbaa !186
  store double %297, ptr %274, align 8, !tbaa !186
  store double %299, ptr %275, align 8, !tbaa !186
  store double %300, ptr %276, align 8, !tbaa !186
  store double %301, ptr %277, align 8, !tbaa !186
  store double %302, ptr %278, align 8, !tbaa !186
  %303 = add nuw i64 %261, 16
  %304 = icmp eq i64 %303, %259
  br i1 %304, label %305, label %260, !llvm.loop !188

305:                                              ; preds = %260
  %306 = icmp samesign ult i64 %258, 5
  br i1 %306, label %.loopexit3.preheader, label %307, !prof !189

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
  %320 = load <8 x double>, ptr %316, align 8, !tbaa !186
  %321 = fneg <8 x double> %320
  %322 = extractelement <8 x double> %321, i64 0
  %323 = extractelement <8 x double> %321, i64 2
  %324 = extractelement <8 x double> %321, i64 4
  %325 = extractelement <8 x double> %321, i64 6
  store double %322, ptr %316, align 8, !tbaa !186
  store double %323, ptr %317, align 8, !tbaa !186
  store double %324, ptr %318, align 8, !tbaa !186
  store double %325, ptr %319, align 8, !tbaa !186
  %326 = add nuw i64 %314, 4
  %327 = icmp eq i64 %326, %312
  br i1 %327, label %.loopexit3.preheader, label %313, !llvm.loop !190

.loopexit3.preheader:                             ; preds = %313, %251, %305
  %.ph = phi i64 [ 0, %251 ], [ %259, %305 ], [ %312, %313 ]
  br label %.loopexit3

.loopexit3:                                       ; preds = %.loopexit3.preheader, %.loopexit3
  %328 = phi i64 [ %333, %.loopexit3 ], [ %.ph, %.loopexit3.preheader ]
  %329 = getelementptr inbounds nuw { double, double }, ptr %36, i64 %328
  %330 = getelementptr inbounds nuw i8, ptr %329, i64 8
  %331 = load double, ptr %330, align 8, !tbaa !186
  %332 = fneg double %331
  store double %332, ptr %330, align 8, !tbaa !186
  %333 = add nuw nsw i64 %328, 1
  %334 = icmp eq i64 %333, %14
  br i1 %334, label %.loopexit, label %.loopexit3, !llvm.loop !191

.loopexit:                                        ; preds = %.loopexit3, %sparse_transpose_impl.exit.thread, %sparse_transpose_impl.exit
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: readwrite)
declare void @llvm.experimental.noalias.scope.decl(metadata) #26

; Function Attrs: nounwind memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local void @buchar_linalg_spadd_c128(ptr dead_on_unwind noalias writable writeonly sret({ i32, i64 }) align 8 captures(none) %0, ptr noalias noundef writeonly captures(none) initializes((0, 8)) %1, ptr noalias noundef writeonly captures(none) initializes((0, 8)) %2, ptr noalias noundef writeonly captures(none) initializes((0, 8)) %3, ptr noalias noundef writeonly captures(none) initializes((0, 8)) %4, ptr noalias noundef readonly captures(none) %5, ptr noalias noundef readonly captures(none) %6, ptr noundef readonly captures(none) %7, i64 noundef %8, ptr noalias noundef readonly captures(none) %9, ptr noalias noundef readonly captures(none) %10, ptr noundef readonly captures(none) %11, i64 noundef %12, double noundef %13, i64 noundef %14) local_unnamed_addr #25 {
  %16 = alloca %struct.bucle_rt_workspace, align 8
  store ptr null, ptr %1, align 8, !tbaa !161
  store ptr null, ptr %2, align 8, !tbaa !161
  store ptr null, ptr %3, align 8, !tbaa !165
  store i64 0, ptr %4, align 8, !tbaa !31
  call void @llvm.lifetime.start.p0(ptr nonnull %16) #29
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
  %27 = tail call ptr @malloc(i64 noundef %26) #33
  %28 = icmp eq ptr %27, null
  br i1 %28, label %.loopexit, label %29

29:                                               ; preds = %24
  %30 = getelementptr inbounds nuw i8, ptr %16, i64 8
  store ptr %27, ptr %30, align 8, !tbaa !170
  %31 = icmp ult i64 %21, 2305843009213693952
  br i1 %31, label %32, label %51

32:                                               ; preds = %29
  %33 = shl nuw i64 %21, 3
  %34 = tail call i64 @llvm.umax.i64(i64 %33, i64 1)
  %35 = tail call ptr @malloc(i64 noundef %34) #33
  %36 = icmp eq ptr %35, null
  br i1 %36, label %51, label %37

37:                                               ; preds = %32
  %38 = getelementptr inbounds nuw i8, ptr %16, i64 24
  store ptr %35, ptr %38, align 8, !tbaa !170
  %39 = icmp samesign ugt i64 %21, 1152921504606846975
  br i1 %39, label %51, label %40

40:                                               ; preds = %37
  %41 = shl nuw i64 %21, 4
  %42 = tail call i64 @llvm.umax.i64(i64 %41, i64 1)
  %43 = tail call ptr @malloc(i64 noundef %42) #33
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
  %56 = load ptr, ptr %55, align 8, !tbaa !170, !noalias !192
  tail call void @free(ptr noundef %56), !noalias !192
  %57 = add nuw nsw i64 %54, 1
  %58 = icmp eq i64 %57, %52
  br i1 %58, label %.loopexit, label %53, !llvm.loop !175

.loopexit22:                                      ; preds = %320, %250, %.loopexit24
  %59 = phi i64 [ %219, %.loopexit24 ], [ %251, %250 ], [ %325, %320 ]
  %60 = icmp eq i64 %69, %14
  br i1 %60, label %.loopexit27, label %63, !llvm.loop !195

.loopexit27:                                      ; preds = %.loopexit22, %45
  %61 = phi i64 [ 0, %45 ], [ %59, %.loopexit22 ]
  %62 = getelementptr inbounds i64, ptr %27, i64 %14
  store i64 %61, ptr %62, align 8, !tbaa !31
  store ptr %27, ptr %1, align 8, !tbaa !161
  store ptr %35, ptr %2, align 8, !tbaa !161
  store ptr %43, ptr %3, align 8, !tbaa !165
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
  %96 = load double, ptr %95, align 8, !tbaa !41, !noalias !196
  br label %106

97:                                               ; preds = %91
  %98 = getelementptr inbounds { double, double }, ptr %7, i64 %77
  %99 = load double, ptr %98, align 8, !tbaa !41
  %100 = getelementptr inbounds nuw i8, ptr %98, i64 8
  %101 = load double, ptr %100, align 8, !tbaa !41
  br label %106

102:                                              ; preds = %91
  %103 = getelementptr inbounds i64, ptr %7, i64 %77
  %104 = load i64, ptr %103, align 8, !tbaa !31, !noalias !196
  %105 = sitofp i64 %104 to double
  br label %106

106:                                              ; preds = %102, %97, %94
  %107 = phi double [ 0.000000e+00, %102 ], [ %101, %97 ], [ 0.000000e+00, %94 ]
  %108 = phi double [ %105, %102 ], [ %99, %97 ], [ %96, %94 ]
  store double %108, ptr %93, align 8, !tbaa !41
  %109 = getelementptr inbounds nuw i8, ptr %93, i64 8
  store double %107, ptr %109, align 8, !tbaa !41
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
  %130 = load double, ptr %129, align 8, !tbaa !41
  %131 = getelementptr inbounds nuw i8, ptr %129, i64 8
  %132 = load double, ptr %131, align 8, !tbaa !41
  br label %140

133:                                              ; preds = %123
  %134 = getelementptr inbounds double, ptr %7, i64 %117
  %135 = load double, ptr %134, align 8, !tbaa !41, !noalias !199
  br label %140

136:                                              ; preds = %123
  %137 = getelementptr inbounds i64, ptr %7, i64 %117
  %138 = load i64, ptr %137, align 8, !tbaa !31, !noalias !199
  %139 = sitofp i64 %138 to double
  br label %140

140:                                              ; preds = %128, %133, %136
  %141 = phi double [ %139, %136 ], [ %130, %128 ], [ %135, %133 ]
  %142 = phi double [ 0.000000e+00, %136 ], [ %132, %128 ], [ 0.000000e+00, %133 ]
  store double %141, ptr %126, align 8, !tbaa !41
  %143 = getelementptr inbounds nuw i8, ptr %126, i64 8
  store double %142, ptr %143, align 8, !tbaa !41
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
  %150 = load double, ptr %149, align 8, !tbaa !41
  %151 = getelementptr inbounds nuw i8, ptr %149, i64 8
  %152 = load double, ptr %151, align 8, !tbaa !41
  %.pre40 = fmul double %13, %152
  br label %160

153:                                              ; preds = %146
  %154 = getelementptr inbounds double, ptr %11, i64 %116
  %155 = load double, ptr %154, align 8, !tbaa !41, !noalias !202
  br label %160

156:                                              ; preds = %146
  %157 = getelementptr inbounds i64, ptr %11, i64 %116
  %158 = load i64, ptr %157, align 8, !tbaa !31, !noalias !202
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
  store double %162, ptr %165, align 8, !tbaa !41
  %166 = getelementptr inbounds nuw i8, ptr %165, i64 8
  store double %.pre-phi41, ptr %166, align 8, !tbaa !41
  br label %212

167:                                              ; preds = %144
  switch i64 %12, label %176 [
    i64 2, label %168
    i64 1, label %173
  ]

168:                                              ; preds = %167
  %169 = getelementptr inbounds { double, double }, ptr %11, i64 %116
  %170 = load double, ptr %169, align 8, !tbaa !41
  %171 = getelementptr inbounds nuw i8, ptr %169, i64 8
  %172 = load double, ptr %171, align 8, !tbaa !41
  %.pre42 = fmul double %13, %172
  br label %180

173:                                              ; preds = %167
  %174 = getelementptr inbounds double, ptr %11, i64 %116
  %175 = load double, ptr %174, align 8, !tbaa !41, !noalias !205
  br label %180

176:                                              ; preds = %167
  %177 = getelementptr inbounds i64, ptr %11, i64 %116
  %178 = load i64, ptr %177, align 8, !tbaa !31, !noalias !205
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
  %185 = load double, ptr %184, align 8, !tbaa !41
  %186 = getelementptr inbounds nuw i8, ptr %184, i64 8
  %187 = load double, ptr %186, align 8, !tbaa !41
  br label %195

188:                                              ; preds = %180
  %189 = getelementptr inbounds double, ptr %7, i64 %117
  %190 = load double, ptr %189, align 8, !tbaa !41, !noalias !208
  br label %195

191:                                              ; preds = %180
  %192 = getelementptr inbounds i64, ptr %7, i64 %117
  %193 = load i64, ptr %192, align 8, !tbaa !31, !noalias !208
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
  store double %198, ptr %206, align 8, !tbaa !41
  %207 = getelementptr inbounds nuw i8, ptr %206, i64 8
  store double %199, ptr %207, align 8, !tbaa !41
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
  br i1 %218, label %.preheader25, label %.loopexit26, !llvm.loop !211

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
  %234 = load double, ptr %233, align 8, !tbaa !41, !noalias !212
  br label %244

235:                                              ; preds = %231
  %236 = getelementptr inbounds { double, double }, ptr %11, i64 %78
  %237 = load double, ptr %236, align 8, !tbaa !41
  %238 = getelementptr inbounds nuw i8, ptr %236, i64 8
  %239 = load double, ptr %238, align 8, !tbaa !41
  %.pre38 = fmul double %13, %239
  br label %244

240:                                              ; preds = %231
  %241 = getelementptr inbounds i64, ptr %11, i64 %78
  %242 = load i64, ptr %241, align 8, !tbaa !31, !noalias !212
  %243 = sitofp i64 %242 to double
  br label %244

244:                                              ; preds = %240, %235, %232
  %.pre-phi39 = phi double [ %50, %240 ], [ %.pre38, %235 ], [ %50, %232 ]
  %245 = phi double [ %243, %240 ], [ %237, %235 ], [ %234, %232 ]
  %246 = fmul double %13, %245
  %247 = add i64 %219, 1
  %248 = getelementptr inbounds { double, double }, ptr %43, i64 %219
  store double %246, ptr %248, align 8, !tbaa !41
  %249 = getelementptr inbounds nuw i8, ptr %248, i64 8
  store double %.pre-phi39, ptr %249, align 8, !tbaa !41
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
  %260 = load double, ptr %259, align 8, !tbaa !41
  %261 = getelementptr inbounds nuw i8, ptr %259, i64 8
  %262 = load double, ptr %261, align 8, !tbaa !41
  store double %260, ptr %257, align 8, !tbaa !41
  %263 = getelementptr inbounds nuw i8, ptr %257, i64 8
  store double %262, ptr %263, align 8, !tbaa !41
  %264 = getelementptr inbounds { double, double }, ptr %7, i64 %258
  %265 = load double, ptr %264, align 8, !tbaa !41
  %266 = getelementptr inbounds nuw i8, ptr %264, i64 8
  %267 = load double, ptr %266, align 8, !tbaa !41
  br label %281

.thread19:                                        ; preds = %.preheader23
  %268 = getelementptr inbounds double, ptr %7, i64 %256
  %269 = load double, ptr %268, align 8, !tbaa !41, !noalias !196
  store double %269, ptr %257, align 8, !tbaa !41
  %270 = getelementptr inbounds nuw i8, ptr %257, i64 8
  store double 0.000000e+00, ptr %270, align 8, !tbaa !41
  %271 = getelementptr inbounds double, ptr %7, i64 %258
  %272 = load double, ptr %271, align 8, !tbaa !41, !noalias !196
  br label %281

273:                                              ; preds = %.preheader23
  %274 = getelementptr inbounds i64, ptr %7, i64 %256
  %275 = load i64, ptr %274, align 8, !tbaa !31, !noalias !196
  %276 = sitofp i64 %275 to double
  store double %276, ptr %257, align 8, !tbaa !41
  %277 = getelementptr inbounds nuw i8, ptr %257, i64 8
  store double 0.000000e+00, ptr %277, align 8, !tbaa !41
  %278 = getelementptr inbounds i64, ptr %7, i64 %258
  %279 = load i64, ptr %278, align 8, !tbaa !31, !noalias !196
  %280 = sitofp i64 %279 to double
  br label %281

281:                                              ; preds = %273, %.thread, %.thread19
  %282 = phi double [ 0.000000e+00, %273 ], [ %267, %.thread ], [ 0.000000e+00, %.thread19 ]
  %283 = phi double [ %280, %273 ], [ %265, %.thread ], [ %272, %.thread19 ]
  %284 = add i64 %255, 2
  %285 = getelementptr i8, ptr %257, i64 16
  %286 = add nsw i64 %256, 2
  store double %283, ptr %285, align 8, !tbaa !41
  %287 = getelementptr i8, ptr %257, i64 24
  store double %282, ptr %287, align 8, !tbaa !41
  %288 = icmp eq i64 %286, %71
  br i1 %288, label %.loopexit24, label %.preheader23, !llvm.loop !215

.preheader:                                       ; preds = %250, %320
  %289 = phi i64 [ %325, %320 ], [ %252, %250 ]
  %290 = phi i64 [ %324, %320 ], [ %253, %250 ]
  switch i64 %12, label %310 [
    i64 2, label %.thread20
    i64 1, label %.thread21
  ]

.thread20:                                        ; preds = %.preheader
  %291 = getelementptr { double, double }, ptr %11, i64 %290
  %292 = load double, ptr %291, align 8, !tbaa !41
  %293 = getelementptr inbounds nuw i8, ptr %291, i64 8
  %294 = load double, ptr %293, align 8, !tbaa !41
  %295 = fmul double %13, %292
  %296 = fmul double %13, %294
  %297 = getelementptr inbounds { double, double }, ptr %43, i64 %289
  store double %295, ptr %297, align 8, !tbaa !41
  %298 = getelementptr inbounds nuw i8, ptr %297, i64 8
  store double %296, ptr %298, align 8, !tbaa !41
  %299 = getelementptr i8, ptr %291, i64 16
  %300 = load double, ptr %299, align 8, !tbaa !41
  %301 = getelementptr i8, ptr %291, i64 24
  %302 = load double, ptr %301, align 8, !tbaa !41
  %.pre = fmul double %13, %302
  br label %320

.thread21:                                        ; preds = %.preheader
  %303 = getelementptr double, ptr %11, i64 %290
  %304 = load double, ptr %303, align 8, !tbaa !41, !noalias !212
  %305 = fmul double %13, %304
  %306 = getelementptr inbounds { double, double }, ptr %43, i64 %289
  store double %305, ptr %306, align 8, !tbaa !41
  %307 = getelementptr inbounds nuw i8, ptr %306, i64 8
  store double %50, ptr %307, align 8, !tbaa !41
  %308 = getelementptr i8, ptr %303, i64 8
  %309 = load double, ptr %308, align 8, !tbaa !41, !noalias !212
  br label %320

310:                                              ; preds = %.preheader
  %311 = getelementptr i64, ptr %11, i64 %290
  %312 = load i64, ptr %311, align 8, !tbaa !31, !noalias !212
  %313 = sitofp i64 %312 to double
  %314 = fmul double %13, %313
  %315 = getelementptr inbounds { double, double }, ptr %43, i64 %289
  store double %314, ptr %315, align 8, !tbaa !41
  %316 = getelementptr inbounds nuw i8, ptr %315, i64 8
  store double %50, ptr %316, align 8, !tbaa !41
  %317 = getelementptr i8, ptr %311, i64 8
  %318 = load i64, ptr %317, align 8, !tbaa !31, !noalias !212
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
  store double %323, ptr %326, align 8, !tbaa !41
  %327 = getelementptr i8, ptr %322, i64 24
  store double %.pre-phi, ptr %327, align 8, !tbaa !41
  %328 = icmp eq i64 %324, %73
  br i1 %328, label %.loopexit22, label %.preheader, !llvm.loop !216

.loopexit:                                        ; preds = %53, %15, %24, %.loopexit27
  %329 = phi i32 [ 0, %.loopexit27 ], [ 1, %15 ], [ 1, %24 ], [ 1, %53 ]
  %330 = phi i64 [ -1, %.loopexit27 ], [ %14, %15 ], [ %14, %24 ], [ %14, %53 ]
  store i32 %329, ptr %0, align 8, !tbaa !17
  %331 = getelementptr inbounds nuw i8, ptr %0, i64 8
  store i64 %330, ptr %331, align 8, !tbaa !31
  call void @llvm.lifetime.end.p0(ptr nonnull %16) #29
  ret void
}

; Function Attrs: nounwind memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local void @buchar_linalg_spmm_c128(ptr dead_on_unwind noalias writable writeonly sret({ i32, i64 }) align 8 captures(none) %0, ptr noalias noundef writeonly captures(none) initializes((0, 8)) %1, ptr noalias noundef writeonly captures(none) initializes((0, 8)) %2, ptr noalias noundef writeonly captures(none) initializes((0, 8)) %3, ptr noalias noundef writeonly captures(none) initializes((0, 8)) %4, ptr noalias noundef readonly captures(none) %5, ptr noalias noundef readonly captures(none) %6, ptr noundef readonly captures(none) %7, i64 noundef %8, ptr noalias noundef readonly captures(none) %9, ptr noalias noundef readonly captures(none) %10, ptr noundef readonly captures(none) %11, i64 noundef %12, i64 noundef %13, i64 noundef %14) local_unnamed_addr #25 {
  %16 = alloca %struct.bucle_rt_workspace, align 8
  store ptr null, ptr %1, align 8, !tbaa !161
  store ptr null, ptr %2, align 8, !tbaa !161
  store ptr null, ptr %3, align 8, !tbaa !165
  store i64 0, ptr %4, align 8, !tbaa !31
  call void @llvm.lifetime.start.p0(ptr nonnull %16) #29
  %17 = add i64 %13, 1
  %18 = icmp ult i64 %17, 2305843009213693952
  br i1 %18, label %19, label %.loopexit

19:                                               ; preds = %15
  %20 = shl nuw i64 %17, 3
  %21 = tail call i64 @llvm.umax.i64(i64 %20, i64 1)
  %22 = tail call ptr @malloc(i64 noundef %21) #33
  %23 = icmp eq ptr %22, null
  br i1 %23, label %.loopexit, label %24

24:                                               ; preds = %19
  %25 = getelementptr inbounds nuw i8, ptr %16, i64 8
  store ptr %22, ptr %25, align 8, !tbaa !170
  %26 = icmp ult i64 %14, 2305843009213693952
  br i1 %26, label %27, label %44

27:                                               ; preds = %24
  %28 = shl nuw i64 %14, 3
  %29 = tail call i64 @llvm.umax.i64(i64 %28, i64 1)
  %30 = tail call ptr @malloc(i64 noundef %29) #33
  %31 = icmp eq ptr %30, null
  br i1 %31, label %44, label %32

32:                                               ; preds = %27
  %33 = getelementptr inbounds nuw i8, ptr %16, i64 24
  store ptr %30, ptr %33, align 8, !tbaa !170
  %34 = icmp samesign ugt i64 %14, 1152921504606846975
  br i1 %34, label %44, label %35

35:                                               ; preds = %32
  %36 = shl nuw i64 %14, 4
  %37 = tail call i64 @llvm.umax.i64(i64 %36, i64 1)
  %38 = tail call ptr @malloc(i64 noundef %37) #33
  %39 = icmp eq ptr %38, null
  br i1 %39, label %44, label %40

40:                                               ; preds = %35
  %41 = getelementptr inbounds nuw i8, ptr %16, i64 40
  store ptr %38, ptr %41, align 8, !tbaa !170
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
  %49 = load ptr, ptr %48, align 8, !tbaa !170, !noalias !217
  tail call void @free(ptr noundef %49), !noalias !217
  %50 = add nuw nsw i64 %47, 1
  %51 = icmp eq i64 %50, %45
  br i1 %51, label %.loopexit, label %46, !llvm.loop !175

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
  br i1 %59, label %60, label %81, !llvm.loop !220

60:                                               ; preds = %.loopexit65
  %61 = getelementptr inbounds nuw i64, ptr %22, i64 %13
  store i64 %58, ptr %61, align 8, !tbaa !31
  %62 = icmp ult i64 %58, 2305843009213693952
  br i1 %62, label %63, label %166

63:                                               ; preds = %60, %54
  %64 = phi i64 [ 0, %54 ], [ %58, %60 ]
  %65 = shl nuw i64 %64, 3
  %66 = tail call i64 @llvm.umax.i64(i64 %65, i64 1)
  %67 = tail call ptr @malloc(i64 noundef %66) #33
  %68 = icmp eq ptr %67, null
  br i1 %68, label %166, label %69

69:                                               ; preds = %63
  %70 = getelementptr inbounds nuw i8, ptr %16, i64 56
  store ptr %67, ptr %70, align 8, !tbaa !170
  %71 = icmp samesign ugt i64 %64, 1152921504606846975
  br i1 %71, label %166, label %72

72:                                               ; preds = %69
  %73 = shl nuw i64 %64, 4
  %74 = tail call i64 @llvm.umax.i64(i64 %73, i64 1)
  %75 = tail call ptr @malloc(i64 noundef %74) #33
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
  br i1 %117, label %.loopexit63, label %.preheader62, !llvm.loop !221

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
  br i1 %125, label %.loopexit65, label %.preheader64, !llvm.loop !222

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
  br i1 %165, label %.loopexit61, label %.preheader60, !llvm.loop !223

166:                                              ; preds = %72, %69, %63, %60
  %167 = phi i64 [ 4, %69 ], [ 3, %63 ], [ 4, %72 ], [ 3, %60 ]
  br label %168

168:                                              ; preds = %166, %168
  %169 = phi i64 [ 0, %166 ], [ %172, %168 ]
  %170 = getelementptr inbounds nuw %struct.bucle_rt_ws_block, ptr %25, i64 %169
  %171 = load ptr, ptr %170, align 8, !tbaa !170, !noalias !224
  tail call void @free(ptr noundef %171), !noalias !224
  %172 = add nuw nsw i64 %169, 1
  %173 = icmp eq i64 %172, %167
  br i1 %173, label %.loopexit, label %168, !llvm.loop !175

174:                                              ; preds = %78, %77
  br i1 %53, label %175, label %.loopexit59

175:                                              ; preds = %174
  %176 = load i64, ptr %5, align 8, !tbaa !31
  br label %178

.loopexit52:                                      ; preds = %.preheader51, %.loopexit54, %.loopexit56
  %177 = icmp eq i64 %182, %13
  br i1 %177, label %.loopexit59, label %178, !llvm.loop !227

.loopexit59:                                      ; preds = %.loopexit52, %174
  tail call void @free(ptr noundef %30)
  tail call void @free(ptr noundef %38)
  store ptr %22, ptr %1, align 8, !tbaa !161
  store ptr %67, ptr %2, align 8, !tbaa !161
  store ptr %75, ptr %3, align 8, !tbaa !165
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
  br i1 %205, label %206, label %197, !llvm.loop !228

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
  %221 = load <2 x double>, ptr %220, align 8, !tbaa !41
  br label %231

222:                                              ; preds = %.preheader57
  %223 = getelementptr inbounds double, ptr %7, i64 %215
  %224 = load double, ptr %223, align 8, !tbaa !41, !noalias !229
  %225 = insertelement <2 x double> <double poison, double 0.000000e+00>, double %224, i64 0
  br label %231

226:                                              ; preds = %.preheader57
  %227 = getelementptr inbounds i64, ptr %7, i64 %215
  %228 = load i64, ptr %227, align 8, !tbaa !31, !noalias !229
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
  br i1 %242, label %.loopexit58, label %.preheader57, !llvm.loop !232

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
  %250 = load double, ptr %249, align 8, !tbaa !41
  %251 = getelementptr inbounds nuw i8, ptr %249, i64 8
  %252 = load double, ptr %251, align 8, !tbaa !41
  br label %260

253:                                              ; preds = %243
  %254 = getelementptr inbounds double, ptr %11, i64 %244
  %255 = load double, ptr %254, align 8, !tbaa !41, !noalias !233
  br label %260

256:                                              ; preds = %243
  %257 = getelementptr inbounds i64, ptr %11, i64 %244
  %258 = load i64, ptr %257, align 8, !tbaa !31, !noalias !233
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
  store <2 x double> %271, ptr %276, align 8, !tbaa !41
  %277 = add i64 %245, 1
  %278 = getelementptr inbounds i64, ptr %67, i64 %245
  store i64 %247, ptr %278, align 8, !tbaa !31
  br label %283

279:                                              ; preds = %260
  %280 = getelementptr inbounds { double, double }, ptr %38, i64 %247
  %281 = load <2 x double>, ptr %280, align 8, !tbaa !41
  %282 = fadd <2 x double> %271, %281
  store <2 x double> %282, ptr %280, align 8, !tbaa !41
  br label %283

283:                                              ; preds = %279, %275
  %284 = phi i64 [ %277, %275 ], [ %245, %279 ]
  %285 = add nsw i64 %244, 1
  %286 = icmp eq i64 %285, %236
  br i1 %286, label %.loopexit50, label %243, !llvm.loop !236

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
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %294, ptr noundef nonnull align 8 dereferenceable(16) %297, i64 16, i1 false), !tbaa.struct !237
  %298 = add nsw i64 %292, 1
  %299 = add nuw nsw i64 %293, 1
  %300 = icmp eq i64 %299, %290
  br i1 %300, label %.loopexit54, label %.preheader53, !llvm.loop !238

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
  br i1 %316, label %.loopexit48, label %.preheader47, !llvm.loop !228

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
  br i1 %331, label %.loopexit46, label %.preheader, !llvm.loop !228

.loopexit46:                                      ; preds = %.preheader, %328, %.loopexit48
  %332 = phi i64 [ %304, %.loopexit48 ], [ %324, %.preheader ], [ %330, %328 ]
  %333 = getelementptr i64, ptr %67, i64 %332
  %334 = getelementptr i8, ptr %333, i64 8
  store i64 %322, ptr %334, align 8, !tbaa !31
  %335 = add nsw i64 %304, 2
  %336 = icmp eq i64 %335, %186
  br i1 %336, label %.loopexit56, label %.preheader55, !llvm.loop !239

.preheader51:                                     ; preds = %.loopexit54, %.preheader51
  %337 = phi i64 [ %357, %.preheader51 ], [ %301, %.loopexit54 ]
  %338 = getelementptr inbounds { double, double }, ptr %75, i64 %337
  %339 = getelementptr inbounds i64, ptr %67, i64 %337
  %340 = load i64, ptr %339, align 8, !tbaa !31
  %341 = getelementptr inbounds { double, double }, ptr %38, i64 %340
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %338, ptr noundef nonnull align 8 dereferenceable(16) %341, i64 16, i1 false), !tbaa.struct !237
  %342 = add nsw i64 %337, 1
  %343 = getelementptr inbounds { double, double }, ptr %75, i64 %342
  %344 = getelementptr inbounds i64, ptr %67, i64 %342
  %345 = load i64, ptr %344, align 8, !tbaa !31
  %346 = getelementptr inbounds { double, double }, ptr %38, i64 %345
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %343, ptr noundef nonnull align 8 dereferenceable(16) %346, i64 16, i1 false), !tbaa.struct !237
  %347 = add nsw i64 %337, 2
  %348 = getelementptr inbounds { double, double }, ptr %75, i64 %347
  %349 = getelementptr inbounds i64, ptr %67, i64 %347
  %350 = load i64, ptr %349, align 8, !tbaa !31
  %351 = getelementptr inbounds { double, double }, ptr %38, i64 %350
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %348, ptr noundef nonnull align 8 dereferenceable(16) %351, i64 16, i1 false), !tbaa.struct !237
  %352 = add nsw i64 %337, 3
  %353 = getelementptr inbounds { double, double }, ptr %75, i64 %352
  %354 = getelementptr inbounds i64, ptr %67, i64 %352
  %355 = load i64, ptr %354, align 8, !tbaa !31
  %356 = getelementptr inbounds { double, double }, ptr %38, i64 %355
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %353, ptr noundef nonnull align 8 dereferenceable(16) %356, i64 16, i1 false), !tbaa.struct !237
  %357 = add nsw i64 %337, 4
  %358 = icmp eq i64 %357, %186
  br i1 %358, label %.loopexit52, label %.preheader51, !llvm.loop !240

.loopexit:                                        ; preds = %168, %46, %15, %19, %.loopexit59
  %359 = phi i32 [ 1, %15 ], [ 0, %.loopexit59 ], [ 1, %46 ], [ 1, %19 ], [ 1, %168 ]
  %360 = phi i64 [ 0, %15 ], [ -1, %.loopexit59 ], [ 0, %46 ], [ 0, %19 ], [ %13, %168 ]
  store i32 %359, ptr %0, align 8, !tbaa !17
  %361 = getelementptr inbounds nuw i8, ptr %0, i64 8
  store i64 %360, ptr %361, align 8, !tbaa !31
  call void @llvm.lifetime.end.p0(ptr nonnull %16) #29
  ret void
}

; Function Attrs: nounwind memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local void @buchar_linalg_spscale_c128(ptr dead_on_unwind noalias writable writeonly sret({ i32, i64 }) align 8 captures(none) %0, ptr noalias noundef writeonly captures(none) initializes((0, 8)) %1, ptr noalias noundef writeonly captures(none) initializes((0, 8)) %2, ptr noalias noundef writeonly captures(none) initializes((0, 8)) %3, ptr noalias noundef writeonly captures(none) initializes((0, 8)) %4, ptr noalias noundef readonly captures(none) %5, ptr noalias noundef readonly captures(none) %6, ptr noundef readonly captures(none) %7, i64 noundef %8, ptr noundef readonly captures(none) %9, i64 noundef %10, i64 noundef %11) local_unnamed_addr #25 {
  %13 = alloca %struct.bucle_rt_workspace, align 8
  tail call void @llvm.experimental.noalias.scope.decl(metadata !241)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !244)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !246)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !248)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !250)
  store ptr null, ptr %1, align 8, !tbaa !161, !alias.scope !241, !noalias !252
  store ptr null, ptr %2, align 8, !tbaa !161, !alias.scope !244, !noalias !255
  store ptr null, ptr %3, align 8, !tbaa !165, !alias.scope !246, !noalias !256
  store i64 0, ptr %4, align 8, !tbaa !31, !alias.scope !248, !noalias !257
  %14 = getelementptr inbounds i64, ptr %5, i64 %11
  %15 = load i64, ptr %14, align 8, !tbaa !31, !alias.scope !250, !noalias !258
  call void @llvm.lifetime.start.p0(ptr nonnull %13) #29, !noalias !259
  %16 = add i64 %11, 1
  %17 = icmp ult i64 %16, 2305843009213693952
  br i1 %17, label %18, label %.loopexit

18:                                               ; preds = %12
  %19 = shl nuw i64 %16, 3
  %20 = tail call i64 @llvm.umax.i64(i64 %19, i64 1)
  %21 = tail call ptr @malloc(i64 noundef %20) #33, !noalias !259
  %22 = icmp eq ptr %21, null
  br i1 %22, label %.loopexit, label %23

23:                                               ; preds = %18
  %24 = getelementptr inbounds nuw i8, ptr %13, i64 8
  store ptr %21, ptr %24, align 8, !tbaa !170, !noalias !259
  %25 = icmp ult i64 %15, 2305843009213693952
  br i1 %25, label %26, label %39

26:                                               ; preds = %23
  %27 = shl nuw i64 %15, 3
  %28 = tail call i64 @llvm.umax.i64(i64 %27, i64 1)
  %29 = tail call ptr @malloc(i64 noundef %28) #33, !noalias !259
  %30 = icmp eq ptr %29, null
  br i1 %30, label %39, label %31

31:                                               ; preds = %26
  %32 = getelementptr inbounds nuw i8, ptr %13, i64 24
  store ptr %29, ptr %32, align 8, !tbaa !170, !noalias !259
  %33 = icmp samesign ugt i64 %15, 1152921504606846975
  br i1 %33, label %39, label %34

34:                                               ; preds = %31
  %35 = shl nuw i64 %15, 4
  %36 = tail call i64 @llvm.umax.i64(i64 %35, i64 1)
  %37 = tail call ptr @malloc(i64 noundef %36) #33, !noalias !259
  %38 = icmp eq ptr %37, null
  br i1 %38, label %39, label %47

39:                                               ; preds = %34, %31, %26, %23
  %40 = phi i64 [ 2, %34 ], [ 1, %23 ], [ 1, %26 ], [ 2, %31 ]
  br label %41

41:                                               ; preds = %39, %41
  %42 = phi i64 [ 0, %39 ], [ %45, %41 ]
  %43 = getelementptr inbounds nuw %struct.bucle_rt_ws_block, ptr %24, i64 %42
  %44 = load ptr, ptr %43, align 8, !tbaa !170, !noalias !260
  tail call void @free(ptr noundef %44), !noalias !260
  %45 = add nuw nsw i64 %42, 1
  %46 = icmp eq i64 %45, %40
  br i1 %46, label %.loopexit, label %41, !llvm.loop !175

47:                                               ; preds = %34
  switch i64 %10, label %54 [
    i64 2, label %48
    i64 1, label %52
  ]

48:                                               ; preds = %47
  %49 = load double, ptr %9, align 8, !tbaa !41, !noalias !259
  %50 = getelementptr inbounds nuw i8, ptr %9, i64 8
  %51 = load double, ptr %50, align 8, !tbaa !41, !noalias !259
  br label %57

52:                                               ; preds = %47
  %53 = load double, ptr %9, align 8, !tbaa !41, !noalias !263
  br label %57

54:                                               ; preds = %47
  %55 = load i64, ptr %9, align 8, !tbaa !31, !noalias !263
  %56 = sitofp i64 %55 to double
  br label %57

57:                                               ; preds = %48, %52, %54
  %58 = phi double [ %56, %54 ], [ %49, %48 ], [ %53, %52 ]
  %59 = phi double [ 0.000000e+00, %54 ], [ %51, %48 ], [ 0.000000e+00, %52 ]
  %60 = icmp slt i64 %11, 0
  br i1 %60, label %62, label %61

61:                                               ; preds = %57
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(1) %21, ptr noundef nonnull align 8 dereferenceable(1) %5, i64 %19, i1 false), !tbaa !31, !noalias !258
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
  %70 = load double, ptr %69, align 8, !tbaa !41, !noalias !266
  br label %80

71:                                               ; preds = %66
  %72 = getelementptr inbounds nuw { double, double }, ptr %7, i64 %67
  %73 = load double, ptr %72, align 8, !tbaa !41, !noalias !259
  %74 = getelementptr inbounds nuw i8, ptr %72, i64 8
  %75 = load double, ptr %74, align 8, !tbaa !41, !noalias !259
  br label %80

76:                                               ; preds = %66
  %77 = getelementptr inbounds nuw i64, ptr %7, i64 %67
  %78 = load i64, ptr %77, align 8, !tbaa !31, !noalias !266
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
  store double %86, ptr %83, align 8, !tbaa !41, !noalias !259
  %90 = getelementptr inbounds nuw i8, ptr %83, i64 8
  store double %89, ptr %90, align 8, !tbaa !41, !noalias !259
  br label %98

91:                                               ; preds = %62
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(1) %29, ptr noundef nonnull align 8 dereferenceable(1) %6, i64 %27, i1 false), !tbaa !31, !noalias !269
  %92 = and i64 %15, 1
  %93 = icmp eq i64 %15, 1
  br i1 %93, label %66, label %94

94:                                               ; preds = %91
  %95 = and i64 %15, 1152921504606846974
  %96 = fmul double %59, 0.000000e+00
  %97 = fmul double %58, 0.000000e+00
  br label %99

98:                                               ; preds = %80, %64, %62
  store ptr %21, ptr %1, align 8, !tbaa !161, !alias.scope !241, !noalias !252
  store ptr %29, ptr %2, align 8, !tbaa !161, !alias.scope !244, !noalias !255
  store ptr %37, ptr %3, align 8, !tbaa !165, !alias.scope !246, !noalias !256
  store i64 %15, ptr %4, align 8, !tbaa !31, !alias.scope !248, !noalias !257
  br label %.loopexit

99:                                               ; preds = %143, %94
  %100 = phi i64 [ 0, %94 ], [ %152, %143 ]
  switch i64 %8, label %129 [
    i64 2, label %.thread
    i64 1, label %.thread6
  ]

.thread:                                          ; preds = %99
  %101 = getelementptr inbounds nuw { double, double }, ptr %7, i64 %100
  %102 = load double, ptr %101, align 8, !tbaa !41, !noalias !259
  %103 = getelementptr inbounds nuw i8, ptr %101, i64 8
  %104 = load double, ptr %103, align 8, !tbaa !41, !noalias !259
  %105 = getelementptr inbounds nuw { double, double }, ptr %37, i64 %100
  %106 = fmul double %58, %102
  %107 = fmul double %59, %104
  %108 = fsub double %106, %107
  %109 = fmul double %59, %102
  %110 = fmul double %58, %104
  %111 = fadd double %109, %110
  store double %108, ptr %105, align 8, !tbaa !41, !noalias !259
  %112 = getelementptr inbounds nuw i8, ptr %105, i64 8
  store double %111, ptr %112, align 8, !tbaa !41, !noalias !259
  %113 = or disjoint i64 %100, 1
  %114 = getelementptr inbounds nuw { double, double }, ptr %7, i64 %113
  %115 = load double, ptr %114, align 8, !tbaa !41, !noalias !259
  %116 = getelementptr inbounds nuw i8, ptr %114, i64 8
  %117 = load double, ptr %116, align 8, !tbaa !41, !noalias !259
  %.pre = fmul double %59, %117
  %.pre7 = fmul double %58, %117
  br label %143

.thread6:                                         ; preds = %99
  %118 = getelementptr inbounds nuw double, ptr %7, i64 %100
  %119 = load double, ptr %118, align 8, !tbaa !41, !noalias !266
  %120 = getelementptr inbounds nuw { double, double }, ptr %37, i64 %100
  %121 = fmul double %58, %119
  %122 = fsub double %121, %96
  %123 = fmul double %59, %119
  %124 = fadd double %97, %123
  store double %122, ptr %120, align 8, !tbaa !41, !noalias !259
  %125 = getelementptr inbounds nuw i8, ptr %120, i64 8
  store double %124, ptr %125, align 8, !tbaa !41, !noalias !259
  %126 = or disjoint i64 %100, 1
  %127 = getelementptr inbounds nuw double, ptr %7, i64 %126
  %128 = load double, ptr %127, align 8, !tbaa !41, !noalias !266
  br label %143

129:                                              ; preds = %99
  %130 = getelementptr inbounds nuw i64, ptr %7, i64 %100
  %131 = load i64, ptr %130, align 8, !tbaa !31, !noalias !266
  %132 = sitofp i64 %131 to double
  %133 = getelementptr inbounds nuw { double, double }, ptr %37, i64 %100
  %134 = fmul double %58, %132
  %135 = fsub double %134, %96
  %136 = fmul double %59, %132
  %137 = fadd double %97, %136
  store double %135, ptr %133, align 8, !tbaa !41, !noalias !259
  %138 = getelementptr inbounds nuw i8, ptr %133, i64 8
  store double %137, ptr %138, align 8, !tbaa !41, !noalias !259
  %139 = or disjoint i64 %100, 1
  %140 = getelementptr inbounds nuw i64, ptr %7, i64 %139
  %141 = load i64, ptr %140, align 8, !tbaa !31, !noalias !266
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
  store double %148, ptr %146, align 8, !tbaa !41, !noalias !259
  %151 = getelementptr inbounds nuw i8, ptr %146, i64 8
  store double %150, ptr %151, align 8, !tbaa !41, !noalias !259
  %152 = add nuw i64 %100, 2
  %153 = icmp eq i64 %152, %95
  br i1 %153, label %64, label %99, !llvm.loop !270

.loopexit:                                        ; preds = %41, %12, %18, %98
  %154 = phi i32 [ 0, %98 ], [ 1, %12 ], [ 1, %18 ], [ 1, %41 ]
  %155 = phi i64 [ -1, %98 ], [ %11, %12 ], [ %11, %18 ], [ %11, %41 ]
  store i32 %154, ptr %0, align 8, !tbaa !17, !noalias !271
  %156 = getelementptr inbounds nuw i8, ptr %0, i64 8
  store i64 %155, ptr %156, align 8, !tbaa !31, !noalias !271
  call void @llvm.lifetime.end.p0(ptr nonnull %13) #29, !noalias !259
  ret void
}

; Function Attrs: nounwind memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local void @buchar_linalg_spdivide_c128(ptr dead_on_unwind noalias writable writeonly sret({ i32, i64 }) align 8 captures(none) %0, ptr noalias noundef writeonly captures(none) initializes((0, 8)) %1, ptr noalias noundef writeonly captures(none) initializes((0, 8)) %2, ptr noalias noundef writeonly captures(none) initializes((0, 8)) %3, ptr noalias noundef writeonly captures(none) initializes((0, 8)) %4, ptr noalias noundef readonly captures(none) %5, ptr noalias noundef readonly captures(none) %6, ptr noundef readonly captures(none) %7, i64 noundef %8, ptr noundef readonly captures(none) %9, i64 noundef %10, i64 noundef %11) local_unnamed_addr #25 {
  %13 = alloca %struct.bucle_rt_workspace, align 8
  tail call void @llvm.experimental.noalias.scope.decl(metadata !272)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !275)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !277)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !279)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !281)
  store ptr null, ptr %1, align 8, !tbaa !161, !alias.scope !272, !noalias !283
  store ptr null, ptr %2, align 8, !tbaa !161, !alias.scope !275, !noalias !286
  store ptr null, ptr %3, align 8, !tbaa !165, !alias.scope !277, !noalias !287
  store i64 0, ptr %4, align 8, !tbaa !31, !alias.scope !279, !noalias !288
  %14 = getelementptr inbounds i64, ptr %5, i64 %11
  %15 = load i64, ptr %14, align 8, !tbaa !31, !alias.scope !281, !noalias !289
  call void @llvm.lifetime.start.p0(ptr nonnull %13) #29, !noalias !290
  %16 = add i64 %11, 1
  %17 = icmp ult i64 %16, 2305843009213693952
  br i1 %17, label %18, label %.loopexit

18:                                               ; preds = %12
  %19 = shl nuw i64 %16, 3
  %20 = tail call i64 @llvm.umax.i64(i64 %19, i64 1)
  %21 = tail call ptr @malloc(i64 noundef %20) #33, !noalias !290
  %22 = icmp eq ptr %21, null
  br i1 %22, label %.loopexit, label %23

23:                                               ; preds = %18
  %24 = getelementptr inbounds nuw i8, ptr %13, i64 8
  store ptr %21, ptr %24, align 8, !tbaa !170, !noalias !290
  %25 = icmp ult i64 %15, 2305843009213693952
  br i1 %25, label %26, label %39

26:                                               ; preds = %23
  %27 = shl nuw i64 %15, 3
  %28 = tail call i64 @llvm.umax.i64(i64 %27, i64 1)
  %29 = tail call ptr @malloc(i64 noundef %28) #33, !noalias !290
  %30 = icmp eq ptr %29, null
  br i1 %30, label %39, label %31

31:                                               ; preds = %26
  %32 = getelementptr inbounds nuw i8, ptr %13, i64 24
  store ptr %29, ptr %32, align 8, !tbaa !170, !noalias !290
  %33 = icmp samesign ugt i64 %15, 1152921504606846975
  br i1 %33, label %39, label %34

34:                                               ; preds = %31
  %35 = shl nuw i64 %15, 4
  %36 = tail call i64 @llvm.umax.i64(i64 %35, i64 1)
  %37 = tail call ptr @malloc(i64 noundef %36) #33, !noalias !290
  %38 = icmp eq ptr %37, null
  br i1 %38, label %39, label %47

39:                                               ; preds = %34, %31, %26, %23
  %40 = phi i64 [ 2, %34 ], [ 1, %23 ], [ 1, %26 ], [ 2, %31 ]
  br label %41

41:                                               ; preds = %39, %41
  %42 = phi i64 [ 0, %39 ], [ %45, %41 ]
  %43 = getelementptr inbounds nuw %struct.bucle_rt_ws_block, ptr %24, i64 %42
  %44 = load ptr, ptr %43, align 8, !tbaa !170, !noalias !291
  tail call void @free(ptr noundef %44), !noalias !291
  %45 = add nuw nsw i64 %42, 1
  %46 = icmp eq i64 %45, %40
  br i1 %46, label %.loopexit, label %41, !llvm.loop !175

47:                                               ; preds = %34
  switch i64 %10, label %54 [
    i64 2, label %48
    i64 1, label %52
  ]

48:                                               ; preds = %47
  %49 = load double, ptr %9, align 8, !tbaa !41, !noalias !290
  %50 = getelementptr inbounds nuw i8, ptr %9, i64 8
  %51 = load double, ptr %50, align 8, !tbaa !41, !noalias !290
  br label %57

52:                                               ; preds = %47
  %53 = load double, ptr %9, align 8, !tbaa !41, !noalias !294
  br label %57

54:                                               ; preds = %47
  %55 = load i64, ptr %9, align 8, !tbaa !31, !noalias !294
  %56 = sitofp i64 %55 to double
  br label %57

57:                                               ; preds = %48, %52, %54
  %58 = phi double [ %56, %54 ], [ %49, %48 ], [ %53, %52 ]
  %59 = phi double [ 0.000000e+00, %54 ], [ %51, %48 ], [ 0.000000e+00, %52 ]
  %60 = icmp slt i64 %11, 0
  br i1 %60, label %62, label %61

61:                                               ; preds = %57
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(1) %21, ptr noundef nonnull align 8 dereferenceable(1) %5, i64 %19, i1 false), !tbaa !31, !noalias !289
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
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(1) %29, ptr noundef nonnull align 8 dereferenceable(1) %6, i64 %27, i1 false), !tbaa !31, !noalias !297
  %74 = insertelement <2 x double> poison, double %73, i64 0
  %75 = shufflevector <2 x double> %74, <2 x double> poison, <2 x i32> zeroinitializer
  %76 = insertelement <2 x double> poison, double %70, i64 0
  %77 = shufflevector <2 x double> %76, <2 x double> poison, <2 x i32> zeroinitializer
  br label %78

.loopexit6:                                       ; preds = %106, %62
  store ptr %21, ptr %1, align 8, !tbaa !161, !alias.scope !272, !noalias !283
  store ptr %29, ptr %2, align 8, !tbaa !161, !alias.scope !275, !noalias !286
  store ptr %37, ptr %3, align 8, !tbaa !165, !alias.scope !277, !noalias !287
  store i64 %15, ptr %4, align 8, !tbaa !31, !alias.scope !279, !noalias !288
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
  %83 = load double, ptr %82, align 8, !tbaa !41, !noalias !290
  %84 = load double, ptr %81, align 8, !tbaa !41, !noalias !290
  br label %92

85:                                               ; preds = %78
  %86 = getelementptr inbounds nuw double, ptr %7, i64 %79
  %87 = load double, ptr %86, align 8, !tbaa !41, !noalias !298
  br label %92

88:                                               ; preds = %78
  %89 = getelementptr inbounds nuw i64, ptr %7, i64 %79
  %90 = load i64, ptr %89, align 8, !tbaa !31, !noalias !298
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
  store <2 x double> %109, ptr %95, align 8, !tbaa !41, !noalias !290
  %110 = add nuw nsw i64 %79, 1
  %111 = icmp eq i64 %110, %15
  br i1 %111, label %.loopexit6, label %78, !llvm.loop !270

.loopexit:                                        ; preds = %41, %12, %18, %.loopexit6
  %112 = phi i32 [ 0, %.loopexit6 ], [ 1, %12 ], [ 1, %18 ], [ 1, %41 ]
  %113 = phi i64 [ -1, %.loopexit6 ], [ %11, %12 ], [ %11, %18 ], [ %11, %41 ]
  store i32 %112, ptr %0, align 8, !tbaa !17, !noalias !301
  %114 = getelementptr inbounds nuw i8, ptr %0, i64 8
  store i64 %113, ptr %114, align 8, !tbaa !31, !noalias !301
  call void @llvm.lifetime.end.p0(ptr nonnull %13) #29, !noalias !290
  ret void
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #4 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.135, ptr noundef nonnull @.str.118) #29
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.135, ptr noundef %0) #29
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.157)
  tail call void @exit(i32 noundef 1) #30
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #4 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.135, ptr noundef nonnull @.str.2.120) #29
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.135, ptr noundef %0) #29
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.135, ptr noundef nonnull @.str.3.121) #29
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.124, i64 noundef %1) #29
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.158)
  tail call void @exit(i32 noundef 1) #30
  unreachable
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define ptr @bucle_arc_retain(ptr returned captures(address_is_null, ret: address, provenance) %0) local_unnamed_addr #27 {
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
  %3 = load ptr, ptr %2, align 8, !tbaa !302
  tail call void @free(ptr noundef %3)
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local noundef nonnull ptr @buchar_string_from_literal(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #9 {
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.129) #29
  unreachable

19:                                               ; preds = %bucle_arc_alloc.exit.i
  %20 = getelementptr i8, ptr %hdr.i.i, i64 24
  store i64 %1, ptr %20, align 8, !tbaa !305
  %21 = add i64 %1, 1
  %22 = icmp slt i64 %21, 0
  br i1 %22, label %23, label %24

23:                                               ; preds = %19
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.129, i64 noundef %21) #29
  unreachable

24:                                               ; preds = %19
  %25 = tail call i64 @llvm.umax.i64(i64 %21, i64 1)
  %26 = tail call ptr @malloc(i64 noundef %25) #33
  %27 = icmp eq ptr %26, null
  br i1 %27, label %28, label %buchar_string_alloc.exit

28:                                               ; preds = %24
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.129) #29
  unreachable

buchar_string_alloc.exit:                         ; preds = %24
  %29 = getelementptr i8, ptr %hdr.i.i, i64 32
  store ptr %26, ptr %29, align 8, !tbaa !302
  store i8 0, ptr %26, align 1, !tbaa !181
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %26, ptr align 1 %0, i64 %1, i1 false)
  %30 = getelementptr inbounds i8, ptr %26, i64 %1
  store i8 0, ptr %30, align 1, !tbaa !181
  store i64 %1, ptr %payload.i.i, align 8, !tbaa !306
  ret ptr %payload.i.i
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i64 0, 2) i64 @buchar_string_eq(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #28 {
  %3 = load i64, ptr %0, align 8, !tbaa !306
  %4 = load i64, ptr %1, align 8, !tbaa !306
  %5 = icmp eq i64 %3, %4
  br i1 %5, label %6, label %14

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %8 = load ptr, ptr %7, align 8, !tbaa !302
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %10 = load ptr, ptr %9, align 8, !tbaa !302
  %11 = tail call i32 @memcmp(ptr noundef %8, ptr noundef %10, i64 noundef %3)
  %12 = icmp eq i32 %11, 0
  %13 = zext i1 %12 to i64
  br label %14

14:                                               ; preds = %2, %6
  %15 = phi i64 [ %13, %6 ], [ 0, %2 ]
  ret i64 %15
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_string_noeol(ptr noundef readonly captures(none) %0) local_unnamed_addr #2 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !302
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.135, ptr noundef %3) #29
  ret void
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i64 0, 2) i64 @buchar_variant_eq(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #28 {
  %3 = load i64, ptr %0, align 8, !tbaa !307
  %4 = load i64, ptr %1, align 8, !tbaa !307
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
  %38 = load i64, ptr %34, align 8, !tbaa !306
  %39 = load i64, ptr %37, align 8, !tbaa !306
  %40 = icmp eq i64 %38, %39
  br i1 %40, label %41, label %buchar_string_eq.exit

41:                                               ; preds = %31
  %42 = getelementptr inbounds nuw i8, ptr %34, i64 16
  %43 = load ptr, ptr %42, align 8, !tbaa !302
  %44 = getelementptr inbounds nuw i8, ptr %37, i64 16
  %45 = load ptr, ptr %44, align 8, !tbaa !302
  %46 = tail call i32 @memcmp(ptr noundef %43, ptr noundef %45, i64 noundef %38)
  %47 = icmp eq i32 %46, 0
  br label %buchar_string_eq.exit

buchar_string_eq.exit:                            ; preds = %41, %31, %6, %19, %25, %2, %13, %7
  %.shrunk = phi i1 [ false, %6 ], [ %30, %25 ], [ %12, %7 ], [ %18, %13 ], [ false, %2 ], [ false, %19 ], [ %47, %41 ], [ false, %31 ]
  %48 = zext i1 %.shrunk to i64
  ret i64 %48
}

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #0

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #0

attributes #0 = { nofree nounwind }
attributes #1 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #2 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #3 = { nofree noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #4 = { cold nofree noreturn nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #5 = { nofree noreturn nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #6 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #7 = { nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #8 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #9 = { nofree nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #10 = { mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem0: none, target_mem1: none) "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #11 = { mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #12 = { mustprogress nofree norecurse nosync nounwind willreturn memory(write, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #13 = { nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #14 = { mustprogress nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write) }
attributes #15 = { mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #16 = { mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #17 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #18 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #19 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #20 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #21 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: read) "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #22 = { mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #23 = { nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #24 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #25 = { nounwind memory(readwrite, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #26 = { mustprogress nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: readwrite) }
attributes #27 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) }
attributes #28 = { mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #29 = { nounwind }
attributes #30 = { cold noreturn nounwind }
attributes #31 = { allocsize(0,1) }
attributes #32 = { allocsize(1) }
attributes #33 = { allocsize(0) }

!llvm.dbg.cu = !{!0, !2, !4, !6, !8, !10, !12, !14}
!llvm.ident = !{!16}
!llvm.errno.tbaa = !{!17}
!llvm.module.flags = !{!21, !22, !23, !24, !25}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "<repo>/languages/buchar/runtime/buchar_rt.c", directory: "<build>")
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "<repo>/languages/buchar/runtime/buchar_complex_rt.c", directory: "<build>")
!4 = distinct !DICompileUnit(language: DW_LANG_C11, file: !5, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!5 = !DIFile(filename: "<repo>/languages/buchar/runtime/buchar_collections_rt.c", directory: "<build>")
!6 = distinct !DICompileUnit(language: DW_LANG_C11, file: !7, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!7 = !DIFile(filename: "<repo>/languages/buchar/runtime/buchar_sparse_rt.c", directory: "<build>")
!8 = distinct !DICompileUnit(language: DW_LANG_C11, file: !9, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!9 = !DIFile(filename: "<repo>/languages/buchar/lowering/runtime/buchar_linalg_rt.c", directory: "<build>")
!10 = distinct !DICompileUnit(language: DW_LANG_C11, file: !11, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!11 = !DIFile(filename: "<repo>/src/compiler/backend/runtime/fragments/bucle_oom_rt.c", directory: "<build>")
!12 = distinct !DICompileUnit(language: DW_LANG_C11, file: !13, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!13 = !DIFile(filename: "<repo>/languages/buchar/runtime/buchar_string_rt.c", directory: "<build>")
!14 = distinct !DICompileUnit(language: DW_LANG_C11, file: !15, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!15 = !DIFile(filename: "<repo>/languages/buchar/runtime/buchar_variant_rt.c", directory: "<build>")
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
!32 = !{!33, !28, i64 8}
!33 = !{!"BucharDynArray", !29, i64 0, !28, i64 8, !30, i64 16, !30, i64 24, !30, i64 32, !29, i64 40}
!34 = !{!33, !29, i64 0}
!35 = !{!33, !30, i64 32}
!36 = !{!37}
!37 = distinct !{!37, !38, !"buchar_linalg_spmv_c128: argument 0"}
!38 = distinct !{!38, !"buchar_linalg_spmv_c128"}
!39 = !{!40}
!40 = distinct !{!40, !38, !"buchar_linalg_spmv_c128: argument 1"}
!41 = !{!42, !42, i64 0}
!42 = !{!"double", !19, i64 0}
!43 = !{!37, !40}
!44 = distinct !{!44, !45}
!45 = !{!"llvm.loop.mustprogress"}
!46 = !{!47, !37, !40}
!47 = distinct !{!47, !48, !"buchar_linalg_load_number: argument 0"}
!48 = distinct !{!48, !"buchar_linalg_load_number"}
!49 = distinct !{!49, !45}
!50 = !{!51}
!51 = distinct !{!51, !52, !"buchar_linalg_spmv_c128: argument 0"}
!52 = distinct !{!52, !"buchar_linalg_spmv_c128"}
!53 = !{!54}
!54 = distinct !{!54, !52, !"buchar_linalg_spmv_c128: argument 1"}
!55 = !{!51, !54}
!56 = !{!57, !51, !54}
!57 = distinct !{!57, !58, !"buchar_linalg_load_number: argument 0"}
!58 = distinct !{!58, !"buchar_linalg_load_number"}
!59 = !{!60, !30, i64 48}
!60 = !{!"BucharSparseMatrix", !28, i64 0, !28, i64 8, !29, i64 16, !30, i64 24, !30, i64 32, !30, i64 40, !30, i64 48}
!61 = !{!60, !30, i64 24}
!62 = !{!60, !30, i64 32}
!63 = !{!60, !28, i64 0}
!64 = !{!60, !28, i64 8}
!65 = distinct !{!65, !45}
!66 = !{!60, !29, i64 16}
!67 = !{!68}
!68 = distinct !{!68, !69, !"buchar_linalg_spmv_c128: argument 0"}
!69 = distinct !{!69, !"buchar_linalg_spmv_c128"}
!70 = !{!71}
!71 = distinct !{!71, !69, !"buchar_linalg_spmv_c128: argument 1"}
!72 = !{!68, !71}
!73 = !{!74, !68, !71}
!74 = distinct !{!74, !75, !"buchar_linalg_load_number: argument 0"}
!75 = distinct !{!75, !"buchar_linalg_load_number"}
!76 = distinct !{!76, !45, !77, !78}
!77 = !{!"llvm.loop.isvectorized", i32 1}
!78 = !{!"llvm.loop.unroll.runtime.disable"}
!79 = distinct !{!79, !45, !78, !77}
!80 = !{!81}
!81 = distinct !{!81, !82, !"buchar_linalg_spmvt_c128: argument 0"}
!82 = distinct !{!82, !"buchar_linalg_spmvt_c128"}
!83 = !{!84}
!84 = distinct !{!84, !82, !"buchar_linalg_spmvt_c128: argument 1"}
!85 = !{!81, !84}
!86 = distinct !{!86, !45}
!87 = distinct !{!87, !45}
!88 = !{!89, !81, !84}
!89 = distinct !{!89, !90, !"buchar_linalg_load_number: argument 0"}
!90 = distinct !{!90, !"buchar_linalg_load_number"}
!91 = distinct !{!91, !45}
!92 = distinct !{!92, !45}
!93 = !{!33, !29, i64 40}
!94 = !{!33, !30, i64 24}
!95 = !{!33, !30, i64 16}
!96 = distinct !{!96, !45}
!97 = distinct !{!97, !98}
!98 = !{!"llvm.loop.unroll.disable"}
!99 = !{!27, !28, i64 0}
!100 = !{!27, !29, i64 8}
!101 = !{!27, !30, i64 24}
!102 = !{!27, !30, i64 48}
!103 = !{!27, !30, i64 32}
!104 = !{!27, !30, i64 40}
!105 = !{!60, !30, i64 40}
!106 = distinct !{!106, !45}
!107 = distinct !{!107, !98}
!108 = distinct !{!108, !45}
!109 = !{!110}
!110 = distinct !{!110, !111, !"value_at: argument 0"}
!111 = distinct !{!111, !"value_at"}
!112 = distinct !{!112, !45}
!113 = distinct !{!113, !45}
!114 = !{!115}
!115 = distinct !{!115, !116, !"value_at: argument 0"}
!116 = distinct !{!116, !"value_at"}
!117 = !{!118}
!118 = distinct !{!118, !119, !"value_at: argument 0"}
!119 = distinct !{!119, !"value_at"}
!120 = distinct !{!120, !45}
!121 = distinct !{!121, !45}
!122 = !{!123}
!123 = distinct !{!123, !124, !"value_at: argument 0"}
!124 = distinct !{!124, !"value_at"}
!125 = !{!126}
!126 = distinct !{!126, !127, !"value_at: argument 0"}
!127 = distinct !{!127, !"value_at"}
!128 = distinct !{!128, !45}
!129 = !{!130}
!130 = distinct !{!130, !131, !"value_at: argument 0"}
!131 = distinct !{!131, !"value_at"}
!132 = distinct !{!132, !45}
!133 = !{!134}
!134 = distinct !{!134, !135, !"buchar_linalg_load_number: argument 0"}
!135 = distinct !{!135, !"buchar_linalg_load_number"}
!136 = !{!137}
!137 = distinct !{!137, !138, !"buchar_linalg_load_number: argument 0"}
!138 = distinct !{!138, !"buchar_linalg_load_number"}
!139 = distinct !{!139, !98}
!140 = !{!141}
!141 = distinct !{!141, !142, !"buchar_linalg_load_number: argument 0"}
!142 = distinct !{!142, !"buchar_linalg_load_number"}
!143 = !{!144}
!144 = distinct !{!144, !145, !"buchar_linalg_load_number: argument 0"}
!145 = distinct !{!145, !"buchar_linalg_load_number"}
!146 = !{!147}
!147 = distinct !{!147, !148, !"sparse_transpose_impl: argument 0"}
!148 = distinct !{!148, !"sparse_transpose_impl"}
!149 = !{!150}
!150 = distinct !{!150, !148, !"sparse_transpose_impl: argument 1"}
!151 = !{!152}
!152 = distinct !{!152, !148, !"sparse_transpose_impl: argument 2"}
!153 = !{!154}
!154 = distinct !{!154, !148, !"sparse_transpose_impl: argument 3"}
!155 = !{!156}
!156 = distinct !{!156, !148, !"sparse_transpose_impl: argument 4"}
!157 = !{!158}
!158 = distinct !{!158, !148, !"sparse_transpose_impl: argument 5"}
!159 = !{!160}
!160 = distinct !{!160, !148, !"sparse_transpose_impl: argument 6"}
!161 = !{!28, !28, i64 0}
!162 = !{!147, !152, !154, !156, !158, !160, !163}
!163 = distinct !{!163, !148, !"sparse_transpose_impl: argument 7"}
!164 = !{!147, !150, !154, !156, !158, !160, !163}
!165 = !{!29, !29, i64 0}
!166 = !{!147, !150, !152, !156, !158, !160, !163}
!167 = !{!147, !150, !152, !154, !158, !160, !163}
!168 = !{!147, !150, !152, !154, !156, !160, !163}
!169 = !{!147, !150, !152, !154, !156, !158, !160, !163}
!170 = !{!171, !29, i64 0}
!171 = !{!"", !29, i64 0, !18, i64 8}
!172 = !{!173, !147, !150, !152, !154, !156, !158, !160, !163}
!173 = distinct !{!173, !174, !"bucle_rt_ws_abort: argument 0"}
!174 = distinct !{!174, !"bucle_rt_ws_abort"}
!175 = distinct !{!175, !45}
!176 = !{!147, !150, !152, !154, !156, !158, !163}
!177 = distinct !{!177, !98}
!178 = distinct !{!178, !45}
!179 = distinct !{!179, !98}
!180 = distinct !{!180, !45}
!181 = !{!19, !19, i64 0}
!182 = !{!147, !150, !152, !154, !156, !158, !160}
!183 = distinct !{!183, !45}
!184 = distinct !{!184, !45}
!185 = !{!150, !152, !154, !156, !158, !160, !163}
!186 = !{!187, !42, i64 8}
!187 = !{!"BucharLinalgComplex", !42, i64 0, !42, i64 8}
!188 = distinct !{!188, !45, !77, !78}
!189 = !{!"branch_weights", i32 4, i32 12}
!190 = distinct !{!190, !45, !77, !78}
!191 = distinct !{!191, !45, !78, !77}
!192 = !{!193}
!193 = distinct !{!193, !194, !"bucle_rt_ws_abort: argument 0"}
!194 = distinct !{!194, !"bucle_rt_ws_abort"}
!195 = distinct !{!195, !45}
!196 = !{!197}
!197 = distinct !{!197, !198, !"buchar_linalg_load_number: argument 0"}
!198 = distinct !{!198, !"buchar_linalg_load_number"}
!199 = !{!200}
!200 = distinct !{!200, !201, !"buchar_linalg_load_number: argument 0"}
!201 = distinct !{!201, !"buchar_linalg_load_number"}
!202 = !{!203}
!203 = distinct !{!203, !204, !"buchar_linalg_load_number: argument 0"}
!204 = distinct !{!204, !"buchar_linalg_load_number"}
!205 = !{!206}
!206 = distinct !{!206, !207, !"buchar_linalg_load_number: argument 0"}
!207 = distinct !{!207, !"buchar_linalg_load_number"}
!208 = !{!209}
!209 = distinct !{!209, !210, !"buchar_linalg_load_number: argument 0"}
!210 = distinct !{!210, !"buchar_linalg_load_number"}
!211 = distinct !{!211, !45}
!212 = !{!213}
!213 = distinct !{!213, !214, !"buchar_linalg_load_number: argument 0"}
!214 = distinct !{!214, !"buchar_linalg_load_number"}
!215 = distinct !{!215, !45}
!216 = distinct !{!216, !45}
!217 = !{!218}
!218 = distinct !{!218, !219, !"bucle_rt_ws_abort: argument 0"}
!219 = distinct !{!219, !"bucle_rt_ws_abort"}
!220 = distinct !{!220, !45}
!221 = distinct !{!221, !98}
!222 = distinct !{!222, !45}
!223 = distinct !{!223, !45}
!224 = !{!225}
!225 = distinct !{!225, !226, !"bucle_rt_ws_abort: argument 0"}
!226 = distinct !{!226, !"bucle_rt_ws_abort"}
!227 = distinct !{!227, !45}
!228 = distinct !{!228, !45}
!229 = !{!230}
!230 = distinct !{!230, !231, !"buchar_linalg_load_number: argument 0"}
!231 = distinct !{!231, !"buchar_linalg_load_number"}
!232 = distinct !{!232, !45}
!233 = !{!234}
!234 = distinct !{!234, !235, !"buchar_linalg_load_number: argument 0"}
!235 = distinct !{!235, !"buchar_linalg_load_number"}
!236 = distinct !{!236, !45}
!237 = !{i64 0, i64 8, !41, i64 8, i64 8, !41}
!238 = distinct !{!238, !98}
!239 = distinct !{!239, !45}
!240 = distinct !{!240, !45}
!241 = !{!242}
!242 = distinct !{!242, !243, !"buchar_linalg_sparse_scalar_c128: argument 1"}
!243 = distinct !{!243, !"buchar_linalg_sparse_scalar_c128"}
!244 = !{!245}
!245 = distinct !{!245, !243, !"buchar_linalg_sparse_scalar_c128: argument 2"}
!246 = !{!247}
!247 = distinct !{!247, !243, !"buchar_linalg_sparse_scalar_c128: argument 3"}
!248 = !{!249}
!249 = distinct !{!249, !243, !"buchar_linalg_sparse_scalar_c128: argument 4"}
!250 = !{!251}
!251 = distinct !{!251, !243, !"buchar_linalg_sparse_scalar_c128: argument 5"}
!252 = !{!253, !245, !247, !249, !251, !254}
!253 = distinct !{!253, !243, !"buchar_linalg_sparse_scalar_c128: argument 0"}
!254 = distinct !{!254, !243, !"buchar_linalg_sparse_scalar_c128: argument 6"}
!255 = !{!253, !242, !247, !249, !251, !254}
!256 = !{!253, !242, !245, !249, !251, !254}
!257 = !{!253, !242, !245, !247, !251, !254}
!258 = !{!253, !242, !245, !247, !249, !254}
!259 = !{!253, !242, !245, !247, !249, !251, !254}
!260 = !{!261, !253, !242, !245, !247, !249, !251, !254}
!261 = distinct !{!261, !262, !"bucle_rt_ws_abort: argument 0"}
!262 = distinct !{!262, !"bucle_rt_ws_abort"}
!263 = !{!264, !253, !242, !245, !247, !249, !251, !254}
!264 = distinct !{!264, !265, !"buchar_linalg_load_number: argument 0"}
!265 = distinct !{!265, !"buchar_linalg_load_number"}
!266 = !{!267, !253, !242, !245, !247, !249, !251, !254}
!267 = distinct !{!267, !268, !"buchar_linalg_load_number: argument 0"}
!268 = distinct !{!268, !"buchar_linalg_load_number"}
!269 = !{!253, !242, !245, !247, !249, !251}
!270 = distinct !{!270, !45}
!271 = !{!242, !245, !247, !249, !251, !254}
!272 = !{!273}
!273 = distinct !{!273, !274, !"buchar_linalg_sparse_scalar_c128: argument 1"}
!274 = distinct !{!274, !"buchar_linalg_sparse_scalar_c128"}
!275 = !{!276}
!276 = distinct !{!276, !274, !"buchar_linalg_sparse_scalar_c128: argument 2"}
!277 = !{!278}
!278 = distinct !{!278, !274, !"buchar_linalg_sparse_scalar_c128: argument 3"}
!279 = !{!280}
!280 = distinct !{!280, !274, !"buchar_linalg_sparse_scalar_c128: argument 4"}
!281 = !{!282}
!282 = distinct !{!282, !274, !"buchar_linalg_sparse_scalar_c128: argument 5"}
!283 = !{!284, !276, !278, !280, !282, !285}
!284 = distinct !{!284, !274, !"buchar_linalg_sparse_scalar_c128: argument 0"}
!285 = distinct !{!285, !274, !"buchar_linalg_sparse_scalar_c128: argument 6"}
!286 = !{!284, !273, !278, !280, !282, !285}
!287 = !{!284, !273, !276, !280, !282, !285}
!288 = !{!284, !273, !276, !278, !282, !285}
!289 = !{!284, !273, !276, !278, !280, !285}
!290 = !{!284, !273, !276, !278, !280, !282, !285}
!291 = !{!292, !284, !273, !276, !278, !280, !282, !285}
!292 = distinct !{!292, !293, !"bucle_rt_ws_abort: argument 0"}
!293 = distinct !{!293, !"bucle_rt_ws_abort"}
!294 = !{!295, !284, !273, !276, !278, !280, !282, !285}
!295 = distinct !{!295, !296, !"buchar_linalg_load_number: argument 0"}
!296 = distinct !{!296, !"buchar_linalg_load_number"}
!297 = !{!284, !273, !276, !278, !280, !282}
!298 = !{!299, !284, !273, !276, !278, !280, !282, !285}
!299 = distinct !{!299, !300, !"buchar_linalg_load_number: argument 0"}
!300 = distinct !{!300, !"buchar_linalg_load_number"}
!301 = !{!273, !276, !278, !280, !282, !285}
!302 = !{!303, !304, i64 16}
!303 = !{!"BucleString", !30, i64 0, !30, i64 8, !304, i64 16}
!304 = !{!"p1 omnipotent char", !29, i64 0}
!305 = !{!303, !30, i64 8}
!306 = !{!303, !30, i64 0}
!307 = !{!308, !30, i64 0}
!308 = !{!"BucharVariant", !30, i64 0, !19, i64 8}
