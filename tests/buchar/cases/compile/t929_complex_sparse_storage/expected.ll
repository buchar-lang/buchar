; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@__bucle.src.5.build = local_unnamed_addr global ptr null
@__bucle.src.10.build_copy = local_unnamed_addr global ptr null
@__bucle.src.12.matrix_value = local_unnamed_addr global ptr null
@__bucle.src.6.copied = local_unnamed_addr global ptr null
@__bucle.src.12.replacements = local_unnamed_addr global ptr null
@__bucle.src.8.integers = local_unnamed_addr global ptr null
@__bucle.src.13.from_integers = local_unnamed_addr global ptr null
@__bucle.src.5.reals = local_unnamed_addr global ptr null
@__bucle.src.10.from_reals = local_unnamed_addr global ptr null
@.str.17 = private unnamed_addr constant [3 x i8] c"' \00", align 1
@.str.18 = private unnamed_addr constant [9 x i8] c" length \00", align 1
@.str.19 = private unnamed_addr constant [37 x i8] c" does not match the required length \00", align 1
@.str.30 = private unnamed_addr constant [21 x i8] c"sparsematrix index [\00", align 1
@.str.31 = private unnamed_addr constant [3 x i8] c", \00", align 1
@.str.33 = private unnamed_addr constant [26 x i8] c"sparsematrix .update at [\00", align 1
@.str.1.41 = private unnamed_addr constant [3 x i8] c"%g\00", align 1
@.str.2.42 = private unnamed_addr constant [4 x i8] c"%+g\00", align 1
@kBucharDynArrayTypeId = internal unnamed_addr global i32 0, align 4
@kBucharDynArrayDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str.46, i64 40, ptr @buchar_dynarray_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str.46 = private unnamed_addr constant [9 x i8] c"dynarray\00", align 1
@kBucharSparseArrayTypeId = internal unnamed_addr global i32 0, align 4
@kBucharSparseArrayDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str.78, i64 56, ptr @buchar_sparsearray_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str.78 = private unnamed_addr constant [12 x i8] c"sparsearray\00", align 1
@.str.1.79 = private unnamed_addr constant [16 x i8] c"sparsearray.add\00", align 1
@kBucharSparseMatrixTypeId = internal unnamed_addr global i32 0, align 4
@kBucharSparseMatrixDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str.2.80, i64 56, ptr @buchar_sparsematrix_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str.2.80 = private unnamed_addr constant [13 x i8] c"sparsematrix\00", align 1
@.str.5.83 = private unnamed_addr constant [15 x i8] c"replace_values\00", align 1
@.str.6.84 = private unnamed_addr constant [7 x i8] c"values\00", align 1
@.str.7.85 = private unnamed_addr constant [7 x i8] c"sparse\00", align 1
@.str.129 = private unnamed_addr constant [34 x i8] c"runtime error: out of memory in '\00", align 1
@.str.3.132 = private unnamed_addr constant [15 x i8] c"' cannot hold \00", align 1
@.str.6.135 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat
@.bucle_arc_site = private unnamed_addr constant [18 x i8] c"ARC type registry\00", align 1
@pool_current_page = internal unnamed_addr global [17 x ptr] zeroinitializer, align 16
@.str.174 = private unnamed_addr constant [5 x i8] c"free\00", align 1
@pool_empty_count = internal unnamed_addr global i32 0, align 4
@pool_empty_pages = internal unnamed_addr global ptr null, align 8
@.str.1.175 = private unnamed_addr constant [8 x i8] c"realloc\00", align 1
@pool_partial_pages = internal unnamed_addr global [17 x ptr] zeroinitializer, align 16
@.str.2.176 = private unnamed_addr constant [17 x i8] c"runtime error: '\00", align 1
@.str.4.178 = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@str = private unnamed_addr constant [15 x i8] c"] out of range\00", align 1
@str.190 = private unnamed_addr constant [61 x i8] c"]: no stored entry there; a finalised matrix cannot gain one\00", align 1
@str.191 = private unnamed_addr constant [52 x i8] c"sparse coordinate outside the declared matrix shape\00", align 1
@str.192 = private unnamed_addr constant [2 x i8] c"'\00", align 1
@str.193 = private unnamed_addr constant [10 x i8] c" elements\00", align 1
@str.194 = private unnamed_addr constant [52 x i8] c"' of a block the program allocator did not allocate\00", align 1

; Function Attrs: uwtable
define noundef i64 @main() local_unnamed_addr #0 {
entry:
  store ptr null, ptr @__bucle.src.5.build, align 8
  %0 = alloca [2 x i64], align 8
  %1 = alloca { double, double }, align 16
  %2 = alloca [2 x i64], align 8
  %3 = alloca { double, double }, align 16
  %4 = alloca [2 x i64], align 8
  %5 = alloca { double, double }, align 16
  %6 = alloca [2 x i64], align 8
  %7 = alloca { double, double }, align 16
  %8 = alloca [2 x i64], align 8
  %9 = alloca { double, double }, align 16
  store ptr null, ptr @__bucle.src.10.build_copy, align 8
  %10 = alloca [2 x i64], align 8
  %11 = alloca { double, double }, align 16
  store ptr null, ptr @__bucle.src.12.matrix_value, align 8
  %12 = alloca { double, double }, align 8
  %13 = alloca { double, double }, align 8
  %14 = alloca { double, double }, align 8
  %.sroa.0659 = alloca <2 x double>, align 16
  %15 = alloca { double, double }, align 8
  store ptr null, ptr @__bucle.src.6.copied, align 8
  %.sroa.0 = alloca <2 x double>, align 16
  %16 = alloca { double, double }, align 8
  %17 = alloca { double, double }, align 8
  store ptr null, ptr @__bucle.src.12.replacements, align 8
  %18 = alloca i64, align 8
  %19 = alloca { double, double }, align 8
  store ptr null, ptr @__bucle.src.8.integers, align 8
  %20 = alloca [2 x i64], align 8
  %21 = alloca i64, align 8
  %22 = alloca [2 x i64], align 8
  %23 = alloca i64, align 8
  store ptr null, ptr @__bucle.src.13.from_integers, align 8
  %24 = alloca { double, double }, align 8
  store ptr null, ptr @__bucle.src.5.reals, align 8
  %25 = alloca [2 x i64], align 8
  %26 = alloca double, align 8
  store ptr null, ptr @__bucle.src.10.from_reals, align 8
  %27 = alloca { double, double }, align 8
  %28 = tail call ptr @buchar_sparsearray_new(i64 2, i64 16)
  %29 = getelementptr inbounds nuw i8, ptr %28, i64 16
  %30 = load ptr, ptr %29, align 8, !tbaa !44
  store i64 3, ptr %30, align 8, !tbaa !49
  %31 = getelementptr inbounds nuw i8, ptr %30, i64 8
  store i64 3, ptr %31, align 8, !tbaa !49
  store ptr %28, ptr @__bucle.src.5.build, align 8
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %0, i8 0, i64 16, i1 false)
  store <2 x double> <double 1.000000e+00, double 0.000000e+00>, ptr %1, align 16
  call void @buchar_sparsearray_add(ptr nonnull %28, ptr nonnull %0, ptr nonnull %1)
  %32 = load ptr, ptr @__bucle.src.5.build, align 8
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %2, i8 0, i64 16, i1 false)
  store <2 x double> <double 2.000000e+00, double 3.000000e+00>, ptr %3, align 16
  call void @buchar_sparsearray_add(ptr %32, ptr nonnull %2, ptr nonnull %3)
  %33 = load ptr, ptr @__bucle.src.5.build, align 8
  store i64 1, ptr %4, align 8
  %34 = getelementptr inbounds nuw i8, ptr %4, i64 8
  store i64 2, ptr %34, align 8
  store <2 x double> <double 4.000000e+00, double 0.000000e+00>, ptr %5, align 16
  call void @buchar_sparsearray_add(ptr %33, ptr nonnull %4, ptr nonnull %5)
  %35 = load ptr, ptr @__bucle.src.5.build, align 8
  store i64 2, ptr %6, align 8
  %36 = getelementptr inbounds nuw i8, ptr %6, i64 8
  store i64 1, ptr %36, align 8
  store <2 x double> <double 5.000000e+00, double -2.000000e+00>, ptr %7, align 16
  call void @buchar_sparsearray_add(ptr %35, ptr nonnull %6, ptr nonnull %7)
  %37 = load ptr, ptr @__bucle.src.5.build, align 8
  store i64 2, ptr %8, align 8
  %38 = getelementptr inbounds nuw i8, ptr %8, i64 8
  store i64 1, ptr %38, align 8
  store <2 x double> <double -5.000000e+00, double 2.000000e+00>, ptr %9, align 16
  call void @buchar_sparsearray_add(ptr %37, ptr nonnull %8, ptr nonnull %9)
  %39 = load ptr, ptr @__bucle.src.5.build, align 8
  %40 = tail call ptr @buchar_sparsearray_clone(ptr %39)
  store ptr %40, ptr @__bucle.src.10.build_copy, align 8
  store i64 2, ptr %10, align 8
  %41 = getelementptr inbounds nuw i8, ptr %10, i64 8
  store i64 2, ptr %41, align 8
  store <2 x double> <double 6.000000e+00, double 7.000000e+00>, ptr %11, align 16
  call void @buchar_sparsearray_add(ptr nonnull %40, ptr nonnull %10, ptr nonnull %11)
  %42 = load ptr, ptr @__bucle.src.5.build, align 8
  %43 = getelementptr inbounds nuw i8, ptr %42, i64 32
  %44 = load i64, ptr %43, align 8, !tbaa !50
  %45 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.135, i64 noundef %44) #28
  %putchar.i = tail call i32 @putchar(i32 10)
  %46 = load ptr, ptr @__bucle.src.10.build_copy, align 8
  %47 = getelementptr inbounds nuw i8, ptr %46, i64 32
  %48 = load i64, ptr %47, align 8, !tbaa !50
  %49 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.135, i64 noundef %48) #28
  %putchar.i119 = tail call i32 @putchar(i32 10)
  %50 = load ptr, ptr @__bucle.src.5.build, align 8
  %51 = getelementptr inbounds nuw i8, ptr %50, i64 32
  %52 = load i64, ptr %51, align 8, !tbaa !50
  %53 = tail call fastcc ptr @buchar_sparsematrix_new(i64 noundef 3, i64 noundef 3, i64 noundef 16)
  %54 = icmp eq i64 %52, 0
  br i1 %54, label %entry.buchar_sparsematrix_finalize.specialized.1.exit_crit_edge, label %55

entry.buchar_sparsematrix_finalize.specialized.1.exit_crit_edge: ; preds = %entry
  %.phi.trans.insert = getelementptr inbounds nuw i8, ptr %53, i64 40
  %.pre = load i64, ptr %.phi.trans.insert, align 8, !tbaa !51
  br label %buchar_sparsematrix_finalize.specialized.1.exit

55:                                               ; preds = %entry
  %56 = load ptr, ptr %50, align 8, !tbaa !53
  %57 = load ptr, ptr %53, align 8, !tbaa !54
  %58 = icmp sgt i64 %52, 0
  br i1 %58, label %.preheader8.i, label %.loopexit9.i

.preheader8.i:                                    ; preds = %55, %71
  %59 = phi i64 [ %76, %71 ], [ 0, %55 ]
  %60 = shl i64 %59, 4
  %61 = getelementptr inbounds i8, ptr %56, i64 %60
  %62 = load i64, ptr %61, align 8, !tbaa !49
  %63 = icmp sgt i64 %62, -1
  br i1 %63, label %64, label %70

64:                                               ; preds = %.preheader8.i
  %65 = getelementptr i8, ptr %61, i64 8
  %66 = load i64, ptr %65, align 8, !tbaa !49
  %67 = icmp samesign ult i64 %62, 3
  %68 = icmp ult i64 %66, 3
  %69 = select i1 %67, i1 %68, i1 false
  br i1 %69, label %71, label %70

70:                                               ; preds = %64, %.preheader8.i
  tail call void @buchar_sparse_coord_error() #28
  unreachable

71:                                               ; preds = %64
  %72 = getelementptr i64, ptr %57, i64 %62
  %73 = getelementptr i8, ptr %72, i64 8
  %74 = load i64, ptr %73, align 8, !tbaa !49
  %75 = add i64 %74, 1
  store i64 %75, ptr %73, align 8, !tbaa !49
  %76 = add nuw nsw i64 %59, 1
  %77 = icmp eq i64 %76, %52
  br i1 %77, label %.loopexit9.i, label %.preheader8.i, !llvm.loop !55

.loopexit9.i:                                     ; preds = %71, %55
  %78 = load i64, ptr %57, align 8, !tbaa !49
  br label %79

79:                                               ; preds = %79, %.loopexit9.i
  %80 = phi i64 [ %85, %79 ], [ %78, %.loopexit9.i ]
  %81 = phi i64 [ %82, %79 ], [ 0, %.loopexit9.i ]
  %82 = add nuw nsw i64 %81, 1
  %83 = getelementptr inbounds nuw i64, ptr %57, i64 %82
  %84 = load i64, ptr %83, align 8, !tbaa !49
  %85 = add i64 %84, %80
  store i64 %85, ptr %83, align 8, !tbaa !49
  %86 = icmp eq i64 %82, 3
  br i1 %86, label %87, label %79, !llvm.loop !60

87:                                               ; preds = %79
  %88 = icmp slt i64 %52, 0
  br i1 %88, label %89, label %90

89:                                               ; preds = %87
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.80, i64 noundef %52) #28
  unreachable

90:                                               ; preds = %87
  %91 = icmp samesign ugt i64 %52, 2305843009213693951
  br i1 %91, label %92, label %93

92:                                               ; preds = %90
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.80, i64 noundef %52) #28
  unreachable

93:                                               ; preds = %90
  %94 = shl nuw i64 %52, 3
  %95 = icmp samesign ult i64 %52, 33
  br i1 %95, label %96, label %99

96:                                               ; preds = %93
  %97 = tail call ptr @bucle_pool_malloc(i64 noundef %94)
  %98 = icmp eq ptr %97, null
  br i1 %98, label %105, label %109

99:                                               ; preds = %93
  %100 = icmp samesign ugt i64 %52, 2305843009213693949
  br i1 %100, label %105, label %101

101:                                              ; preds = %99
  %102 = add nuw i64 %94, 16
  %103 = tail call ptr @calloc(i64 noundef 1, i64 noundef range(i64 273, 0) %102) #29
  %104 = icmp eq ptr %103, null
  br i1 %104, label %105, label %bucle_pool_calloc.exit.i

105:                                              ; preds = %101, %99, %96
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.80) #28
  unreachable

bucle_pool_calloc.exit.i:                         ; preds = %101
  %106 = getelementptr inbounds nuw i8, ptr %103, i64 8
  store i64 5498700876338124098, ptr %106, align 8, !tbaa !62
  %107 = icmp samesign ugt i64 %52, 1152921504606846975
  br i1 %107, label %108, label %116

108:                                              ; preds = %bucle_pool_calloc.exit.i
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.80, i64 noundef %52) #28
  unreachable

109:                                              ; preds = %96
  tail call void @llvm.memset.p0.i64(ptr nonnull align 1 %97, i8 0, i64 range(i64 0, 257) %94, i1 false)
  %110 = shl nuw nsw i64 %52, 4
  %111 = icmp samesign ult i64 %52, 17
  br i1 %111, label %112, label %.thread42.i

112:                                              ; preds = %109
  %113 = tail call ptr @bucle_pool_malloc(i64 noundef %110)
  %114 = icmp eq ptr %113, null
  br i1 %114, label %128, label %115

115:                                              ; preds = %112
  tail call void @llvm.memset.p0.i64(ptr nonnull align 1 %113, i8 0, i64 range(i64 0, 257) %110, i1 false)
  br label %bucle_pool_calloc.exit1.i

116:                                              ; preds = %bucle_pool_calloc.exit.i
  %117 = getelementptr inbounds nuw i8, ptr %103, i64 16
  %118 = shl nuw i64 %52, 4
  %119 = icmp eq i64 %52, 1152921504606846975
  br i1 %119, label %128, label %.thread42.i

.thread42.i:                                      ; preds = %116, %109
  %120 = phi ptr [ %117, %116 ], [ %97, %109 ]
  %121 = phi i64 [ %118, %116 ], [ %110, %109 ]
  %122 = add nuw i64 %121, 16
  %123 = tail call ptr @calloc(i64 noundef 1, i64 noundef range(i64 273, 0) %122) #29
  %124 = icmp eq ptr %123, null
  br i1 %124, label %128, label %125

125:                                              ; preds = %.thread42.i
  %126 = getelementptr inbounds nuw i8, ptr %123, i64 8
  store i64 5498700876338124098, ptr %126, align 8, !tbaa !62
  %127 = getelementptr inbounds nuw i8, ptr %123, i64 16
  br label %bucle_pool_calloc.exit1.i

128:                                              ; preds = %.thread42.i, %116, %112
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.80) #28
  unreachable

bucle_pool_calloc.exit1.i:                        ; preds = %125, %115
  %129 = phi ptr [ %120, %125 ], [ %97, %115 ]
  %130 = phi ptr [ %127, %125 ], [ %113, %115 ]
  %131 = tail call dereferenceable_or_null(32) ptr @bucle_pool_malloc(i64 noundef 32)
  %132 = icmp eq ptr %131, null
  br i1 %132, label %133, label %134

133:                                              ; preds = %bucle_pool_calloc.exit1.i
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.80) #28
  unreachable

134:                                              ; preds = %bucle_pool_calloc.exit1.i
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(32) %131, ptr noundef nonnull align 1 dereferenceable(32) %57, i64 32, i1 false)
  %135 = getelementptr inbounds nuw i8, ptr %50, i64 8
  %136 = load ptr, ptr %135, align 8, !tbaa !65
  br label %141

137:                                              ; preds = %141
  %138 = tail call dereferenceable_or_null(32) ptr @bucle_pool_malloc(i64 noundef 32)
  %139 = icmp eq ptr %138, null
  br i1 %139, label %140, label %bucle_pool_calloc.exit3.i

bucle_pool_calloc.exit3.i:                        ; preds = %137
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(32) %138, i8 0, i64 range(i64 0, 257) 32, i1 false)
  %.pre.i = load i64, ptr %57, align 8, !tbaa !49
  br label %165

140:                                              ; preds = %137
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.80) #28
  unreachable

141:                                              ; preds = %141, %134
  %142 = phi i64 [ 0, %134 ], [ %156, %141 ]
  %143 = shl i64 %142, 4
  %144 = getelementptr inbounds i8, ptr %56, i64 %143
  %145 = load i64, ptr %144, align 8, !tbaa !49
  %146 = getelementptr inbounds i64, ptr %131, i64 %145
  %147 = load i64, ptr %146, align 8, !tbaa !49
  %148 = add i64 %147, 1
  store i64 %148, ptr %146, align 8, !tbaa !49
  %149 = getelementptr i8, ptr %144, i64 8
  %150 = load i64, ptr %149, align 8, !tbaa !49
  %151 = getelementptr inbounds i64, ptr %129, i64 %147
  store i64 %150, ptr %151, align 8, !tbaa !49
  %152 = getelementptr inbounds i8, ptr %136, i64 %143
  %153 = shl i64 %147, 4
  %154 = getelementptr inbounds i8, ptr %130, i64 %153
  %155 = load <2 x double>, ptr %152, align 1, !noalias !66
  store <2 x double> %155, ptr %154, align 1
  %156 = add nuw nsw i64 %142, 1
  %157 = icmp eq i64 %156, %52
  br i1 %157, label %137, label %141, !llvm.loop !69

.loopexit4.i:                                     ; preds = %242, %.loopexit6.i
  %158 = phi i64 [ %168, %.loopexit6.i ], [ %243, %242 ]
  %159 = icmp eq i64 %169, 3
  br i1 %159, label %160, label %165, !llvm.loop !70

160:                                              ; preds = %.loopexit4.i
  %161 = getelementptr inbounds nuw i8, ptr %138, i64 24
  store i64 %158, ptr %161, align 8, !tbaa !49
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(32) %57, ptr noundef nonnull align 1 dereferenceable(32) %138, i64 32, i1 false)
  tail call void @bucle_pool_free(ptr noundef %138)
  tail call void @bucle_pool_free(ptr noundef %131)
  %162 = getelementptr inbounds nuw i8, ptr %53, i64 8
  store ptr %129, ptr %162, align 8, !tbaa !71
  %163 = getelementptr inbounds nuw i8, ptr %53, i64 16
  store ptr %130, ptr %163, align 8, !tbaa !72
  %164 = getelementptr inbounds nuw i8, ptr %53, i64 40
  store i64 %158, ptr %164, align 8, !tbaa !51
  br label %buchar_sparsematrix_finalize.specialized.1.exit

165:                                              ; preds = %.loopexit4.i, %bucle_pool_calloc.exit3.i
  %166 = phi i64 [ %171, %.loopexit4.i ], [ %.pre.i, %bucle_pool_calloc.exit3.i ]
  %167 = phi i64 [ %169, %.loopexit4.i ], [ 0, %bucle_pool_calloc.exit3.i ]
  %168 = phi i64 [ %158, %.loopexit4.i ], [ 0, %bucle_pool_calloc.exit3.i ]
  %169 = add nuw nsw i64 %167, 1
  %170 = getelementptr inbounds nuw i64, ptr %57, i64 %169
  %171 = load i64, ptr %170, align 8, !tbaa !49
  %172 = getelementptr inbounds nuw i64, ptr %138, i64 %167
  store i64 %168, ptr %172, align 8, !tbaa !49
  %173 = icmp slt i64 %166, %171
  br i1 %173, label %.preheader7.i, label %.loopexit6.i

.preheader7.i:                                    ; preds = %165, %.loopexit.i
  %174 = phi i64 [ %194, %.loopexit.i ], [ %166, %165 ]
  %175 = icmp sgt i64 %174, %166
  br i1 %175, label %176, label %.loopexit.i

176:                                              ; preds = %.preheader7.i
  %177 = getelementptr inbounds i64, ptr %129, i64 %174
  %178 = load i64, ptr %177, align 8, !tbaa !49
  br label %179

179:                                              ; preds = %185, %176
  %180 = phi i64 [ %181, %185 ], [ %174, %176 ]
  %181 = add nsw i64 %180, -1
  %182 = getelementptr inbounds i64, ptr %129, i64 %181
  %183 = load i64, ptr %182, align 8, !tbaa !49
  %184 = icmp slt i64 %178, %183
  br i1 %184, label %185, label %.loopexit.i

185:                                              ; preds = %179
  %186 = getelementptr inbounds i64, ptr %129, i64 %180
  store i64 %183, ptr %186, align 8, !tbaa !49
  store i64 %178, ptr %182, align 8, !tbaa !49
  %187 = shl i64 %180, 4
  %188 = getelementptr inbounds i8, ptr %130, i64 %187
  %189 = shl i64 %181, 4
  %190 = getelementptr inbounds i8, ptr %130, i64 %189
  %191 = load <2 x i64>, ptr %190, align 1, !noalias !73
  %192 = load <2 x i64>, ptr %188, align 1, !noalias !74
  store <2 x i64> %191, ptr %188, align 1
  store <2 x i64> %192, ptr %190, align 1
  %193 = icmp sgt i64 %181, %166
  br i1 %193, label %179, label %.loopexit.i, !llvm.loop !77

.loopexit.i:                                      ; preds = %179, %185, %.preheader7.i
  %194 = add nsw i64 %174, 1
  %195 = icmp eq i64 %194, %171
  br i1 %195, label %.preheader5.i, label %.preheader7.i, !llvm.loop !78

.loopexit6.i:                                     ; preds = %221, %165
  %196 = phi i64 [ %168, %165 ], [ %222, %221 ]
  %197 = icmp slt i64 %168, %196
  br i1 %197, label %.preheader.i, label %.loopexit4.i

.preheader5.i:                                    ; preds = %.loopexit.i, %221
  %198 = phi i64 [ %223, %221 ], [ %166, %.loopexit.i ]
  %199 = phi i64 [ %222, %221 ], [ %168, %.loopexit.i ]
  %200 = getelementptr inbounds i64, ptr %129, i64 %198
  %201 = load i64, ptr %200, align 8, !tbaa !49
  %202 = shl i64 %198, 4
  %203 = getelementptr inbounds i8, ptr %130, i64 %202
  %204 = load <2 x double>, ptr %203, align 1, !noalias !79
  %205 = icmp sgt i64 %199, %168
  br i1 %205, label %206, label %216

206:                                              ; preds = %.preheader5.i
  %207 = add nsw i64 %199, -1
  %208 = getelementptr inbounds i64, ptr %129, i64 %207
  %209 = load i64, ptr %208, align 8, !tbaa !49
  %210 = icmp eq i64 %209, %201
  br i1 %210, label %211, label %216

211:                                              ; preds = %206
  %212 = shl i64 %207, 4
  %213 = getelementptr inbounds i8, ptr %130, i64 %212
  %214 = load <2 x double>, ptr %213, align 1, !noalias !82
  %215 = fadd <2 x double> %204, %214
  store <2 x double> %215, ptr %213, align 1
  br label %221

216:                                              ; preds = %206, %.preheader5.i
  %217 = getelementptr inbounds i64, ptr %129, i64 %199
  store i64 %201, ptr %217, align 8, !tbaa !49
  %218 = shl i64 %199, 4
  %219 = getelementptr inbounds i8, ptr %130, i64 %218
  store <2 x double> %204, ptr %219, align 1
  %220 = add i64 %199, 1
  br label %221

221:                                              ; preds = %216, %211
  %222 = phi i64 [ %220, %216 ], [ %199, %211 ]
  %223 = add nsw i64 %198, 1
  %224 = icmp eq i64 %223, %171
  br i1 %224, label %.loopexit6.i, label %.preheader5.i, !llvm.loop !85

.preheader.i:                                     ; preds = %.loopexit6.i, %242
  %225 = phi i64 [ %244, %242 ], [ %168, %.loopexit6.i ]
  %226 = phi i64 [ %243, %242 ], [ %168, %.loopexit6.i ]
  %227 = shl i64 %225, 4
  %228 = getelementptr inbounds i8, ptr %130, i64 %227
  %229 = load <2 x double>, ptr %228, align 1, !noalias !86
  %230 = extractelement <2 x double> %229, i64 0
  %231 = fcmp oeq double %230, 0.000000e+00
  %232 = extractelement <2 x double> %229, i64 1
  %233 = fcmp oeq double %232, 0.000000e+00
  %234 = select i1 %231, i1 %233, i1 false
  br i1 %234, label %242, label %235

235:                                              ; preds = %.preheader.i
  %236 = getelementptr inbounds i64, ptr %129, i64 %225
  %237 = load i64, ptr %236, align 8, !tbaa !49
  %238 = getelementptr inbounds i64, ptr %129, i64 %226
  store i64 %237, ptr %238, align 8, !tbaa !49
  %239 = shl i64 %226, 4
  %240 = getelementptr inbounds i8, ptr %130, i64 %239
  store <2 x double> %229, ptr %240, align 1
  %241 = add i64 %226, 1
  br label %242

242:                                              ; preds = %235, %.preheader.i
  %243 = phi i64 [ %241, %235 ], [ %226, %.preheader.i ]
  %244 = add nsw i64 %225, 1
  %245 = icmp eq i64 %244, %196
  br i1 %245, label %.loopexit4.i, label %.preheader.i, !llvm.loop !89

buchar_sparsematrix_finalize.specialized.1.exit:  ; preds = %entry.buchar_sparsematrix_finalize.specialized.1.exit_crit_edge, %160
  %246 = phi i64 [ %.pre, %entry.buchar_sparsematrix_finalize.specialized.1.exit_crit_edge ], [ %158, %160 ]
  store ptr %53, ptr @__bucle.src.12.matrix_value, align 8
  %247 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.135, i64 noundef %246) #28
  %putchar.i120 = tail call i32 @putchar(i32 10)
  %248 = load ptr, ptr @__bucle.src.12.matrix_value, align 8
  %249 = getelementptr inbounds nuw i8, ptr %248, i64 48
  %250 = load i64, ptr %249, align 8, !tbaa !90
  %251 = getelementptr inbounds nuw i8, ptr %248, i64 24
  %252 = load i64, ptr %251, align 8, !tbaa !91
  %253 = icmp slt i64 %252, 1
  br i1 %253, label %258, label %254

254:                                              ; preds = %buchar_sparsematrix_finalize.specialized.1.exit
  %255 = getelementptr inbounds nuw i8, ptr %248, i64 32
  %256 = load i64, ptr %255, align 8, !tbaa !92
  %257 = icmp sgt i64 %256, 0
  br i1 %257, label %259, label %258

258:                                              ; preds = %254, %buchar_sparsematrix_finalize.specialized.1.exit
  tail call void @buchar_sparse_index_error(i64 noundef 0, i64 noundef 0) #28
  unreachable

259:                                              ; preds = %254
  %260 = load ptr, ptr %248, align 8, !tbaa !54
  %261 = load i64, ptr %260, align 8, !tbaa !49
  %262 = getelementptr i8, ptr %260, i64 8
  %263 = load i64, ptr %262, align 8, !tbaa !49
  %264 = getelementptr inbounds nuw i8, ptr %248, i64 8
  br label %265

265:                                              ; preds = %269, %259
  %266 = phi i64 [ %263, %259 ], [ %279, %269 ]
  %267 = phi i64 [ %261, %259 ], [ %280, %269 ]
  %268 = icmp slt i64 %267, %266
  br i1 %268, label %269, label %.loopexit.i122

269:                                              ; preds = %265
  %270 = sub i64 %266, %267
  %271 = sdiv i64 %270, 2
  %272 = add i64 %271, %267
  %273 = load ptr, ptr %264, align 8, !tbaa !71
  %274 = getelementptr inbounds i64, ptr %273, i64 %272
  %275 = load i64, ptr %274, align 8, !tbaa !49
  %276 = icmp eq i64 %275, 0
  %277 = icmp slt i64 %275, 0
  %278 = add i64 %272, 1
  %279 = select i1 %277, i64 %266, i64 %272
  %280 = select i1 %277, i64 %278, i64 %267
  br i1 %276, label %281, label %265, !llvm.loop !93

281:                                              ; preds = %269
  %282 = icmp sgt i64 %272, -1
  br i1 %282, label %283, label %.loopexit.i122

283:                                              ; preds = %281
  %284 = getelementptr inbounds nuw i8, ptr %248, i64 16
  %285 = load ptr, ptr %284, align 8, !tbaa !72
  %286 = mul i64 %272, %250
  %287 = getelementptr inbounds i8, ptr %285, i64 %286
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %12, ptr align 1 %287, i64 %250, i1 false)
  br label %buchar_sparsematrix_get.exit

.loopexit.i122:                                   ; preds = %265, %281
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %12, i8 0, i64 %250, i1 false)
  br label %buchar_sparsematrix_get.exit

buchar_sparsematrix_get.exit:                     ; preds = %283, %.loopexit.i122
  %.0..0..0..fca.0.load106 = load double, ptr %12, align 8
  %.8..8..8..fca.1.gep108.sroa_idx = getelementptr inbounds nuw i8, ptr %12, i64 8
  %.8..8..8..fca.1.load109 = load double, ptr %.8..8..8..fca.1.gep108.sroa_idx, align 8
  %288 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.0..0..0..fca.0.load106) #28
  %289 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.8..8..8..fca.1.load109) #28
  %putchar.i123 = tail call i32 @putchar(i32 105)
  %putchar.i124 = tail call i32 @putchar(i32 10)
  %290 = load ptr, ptr @__bucle.src.12.matrix_value, align 8
  %291 = getelementptr inbounds nuw i8, ptr %290, i64 48
  %292 = load i64, ptr %291, align 8, !tbaa !90
  %293 = getelementptr inbounds nuw i8, ptr %290, i64 24
  %294 = load i64, ptr %293, align 8, !tbaa !91
  %295 = icmp slt i64 %294, 2
  br i1 %295, label %300, label %296

296:                                              ; preds = %buchar_sparsematrix_get.exit
  %297 = getelementptr inbounds nuw i8, ptr %290, i64 32
  %298 = load i64, ptr %297, align 8, !tbaa !92
  %299 = icmp sgt i64 %298, 2
  br i1 %299, label %301, label %300

300:                                              ; preds = %296, %buchar_sparsematrix_get.exit
  tail call void @buchar_sparse_index_error(i64 noundef 1, i64 noundef 2) #28
  unreachable

301:                                              ; preds = %296
  %302 = load ptr, ptr %290, align 8, !tbaa !54
  %303 = getelementptr inbounds nuw i8, ptr %302, i64 8
  %304 = load i64, ptr %303, align 8, !tbaa !49
  %305 = getelementptr i8, ptr %302, i64 16
  %306 = load i64, ptr %305, align 8, !tbaa !49
  %307 = getelementptr inbounds nuw i8, ptr %290, i64 8
  br label %308

308:                                              ; preds = %312, %301
  %309 = phi i64 [ %306, %301 ], [ %322, %312 ]
  %310 = phi i64 [ %304, %301 ], [ %323, %312 ]
  %311 = icmp slt i64 %310, %309
  br i1 %311, label %312, label %.loopexit.i126

312:                                              ; preds = %308
  %313 = sub i64 %309, %310
  %314 = sdiv i64 %313, 2
  %315 = add i64 %314, %310
  %316 = load ptr, ptr %307, align 8, !tbaa !71
  %317 = getelementptr inbounds i64, ptr %316, i64 %315
  %318 = load i64, ptr %317, align 8, !tbaa !49
  %319 = icmp eq i64 %318, 2
  %320 = icmp slt i64 %318, 2
  %321 = add i64 %315, 1
  %322 = select i1 %320, i64 %309, i64 %315
  %323 = select i1 %320, i64 %321, i64 %310
  br i1 %319, label %324, label %308, !llvm.loop !93

324:                                              ; preds = %312
  %325 = icmp sgt i64 %315, -1
  br i1 %325, label %326, label %.loopexit.i126

326:                                              ; preds = %324
  %327 = getelementptr inbounds nuw i8, ptr %290, i64 16
  %328 = load ptr, ptr %327, align 8, !tbaa !72
  %329 = mul i64 %315, %292
  %330 = getelementptr inbounds i8, ptr %328, i64 %329
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %13, ptr align 1 %330, i64 %292, i1 false)
  br label %buchar_sparsematrix_get.exit127

.loopexit.i126:                                   ; preds = %308, %324
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %13, i8 0, i64 %292, i1 false)
  br label %buchar_sparsematrix_get.exit127

buchar_sparsematrix_get.exit127:                  ; preds = %326, %.loopexit.i126
  %.0..0..0..fca.0.load100 = load double, ptr %13, align 8
  %.8..8..8..fca.1.gep102.sroa_idx = getelementptr inbounds nuw i8, ptr %13, i64 8
  %.8..8..8..fca.1.load103 = load double, ptr %.8..8..8..fca.1.gep102.sroa_idx, align 8
  %331 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.0..0..0..fca.0.load100) #28
  %332 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.8..8..8..fca.1.load103) #28
  %putchar.i128 = tail call i32 @putchar(i32 105)
  %putchar.i129 = tail call i32 @putchar(i32 10)
  %333 = load ptr, ptr @__bucle.src.12.matrix_value, align 8
  %334 = getelementptr inbounds nuw i8, ptr %333, i64 48
  %335 = load i64, ptr %334, align 8, !tbaa !90
  %336 = getelementptr inbounds nuw i8, ptr %333, i64 24
  %337 = load i64, ptr %336, align 8, !tbaa !91
  %338 = icmp slt i64 %337, 3
  br i1 %338, label %343, label %339

339:                                              ; preds = %buchar_sparsematrix_get.exit127
  %340 = getelementptr inbounds nuw i8, ptr %333, i64 32
  %341 = load i64, ptr %340, align 8, !tbaa !92
  %342 = icmp sgt i64 %341, 1
  br i1 %342, label %344, label %343

343:                                              ; preds = %339, %buchar_sparsematrix_get.exit127
  tail call void @buchar_sparse_index_error(i64 noundef 2, i64 noundef 1) #28
  unreachable

344:                                              ; preds = %339
  %345 = load ptr, ptr %333, align 8, !tbaa !54
  %346 = getelementptr inbounds nuw i8, ptr %345, i64 16
  %347 = load i64, ptr %346, align 8, !tbaa !49
  %348 = getelementptr i8, ptr %345, i64 24
  %349 = load i64, ptr %348, align 8, !tbaa !49
  %350 = getelementptr inbounds nuw i8, ptr %333, i64 8
  br label %351

351:                                              ; preds = %355, %344
  %352 = phi i64 [ %349, %344 ], [ %365, %355 ]
  %353 = phi i64 [ %347, %344 ], [ %366, %355 ]
  %354 = icmp slt i64 %353, %352
  br i1 %354, label %355, label %.loopexit.i131

355:                                              ; preds = %351
  %356 = sub i64 %352, %353
  %357 = sdiv i64 %356, 2
  %358 = add i64 %357, %353
  %359 = load ptr, ptr %350, align 8, !tbaa !71
  %360 = getelementptr inbounds i64, ptr %359, i64 %358
  %361 = load i64, ptr %360, align 8, !tbaa !49
  %362 = icmp eq i64 %361, 1
  %363 = icmp slt i64 %361, 1
  %364 = add i64 %358, 1
  %365 = select i1 %363, i64 %352, i64 %358
  %366 = select i1 %363, i64 %364, i64 %353
  br i1 %362, label %367, label %351, !llvm.loop !93

367:                                              ; preds = %355
  %368 = icmp sgt i64 %358, -1
  br i1 %368, label %369, label %.loopexit.i131

369:                                              ; preds = %367
  %370 = getelementptr inbounds nuw i8, ptr %333, i64 16
  %371 = load ptr, ptr %370, align 8, !tbaa !72
  %372 = mul i64 %358, %335
  %373 = getelementptr inbounds i8, ptr %371, i64 %372
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %14, ptr align 1 %373, i64 %335, i1 false)
  br label %buchar_sparsematrix_get.exit132

.loopexit.i131:                                   ; preds = %351, %367
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %14, i8 0, i64 %335, i1 false)
  br label %buchar_sparsematrix_get.exit132

buchar_sparsematrix_get.exit132:                  ; preds = %369, %.loopexit.i131
  %.0..0..0..fca.0.load94 = load double, ptr %14, align 8
  %.8..8..8..fca.1.gep96.sroa_idx = getelementptr inbounds nuw i8, ptr %14, i64 8
  %.8..8..8..fca.1.load97 = load double, ptr %.8..8..8..fca.1.gep96.sroa_idx, align 8
  %374 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.0..0..0..fca.0.load94) #28
  %375 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.8..8..8..fca.1.load97) #28
  %putchar.i133 = tail call i32 @putchar(i32 105)
  %putchar.i134 = tail call i32 @putchar(i32 10)
  %376 = load ptr, ptr @__bucle.src.12.matrix_value, align 8
  store <2 x double> <double 6.000000e+00, double 0.000000e+00>, ptr %.sroa.0659, align 16
  %377 = getelementptr inbounds nuw i8, ptr %376, i64 48
  %378 = load i64, ptr %377, align 8, !tbaa !90
  %379 = getelementptr inbounds nuw i8, ptr %376, i64 24
  %380 = load i64, ptr %379, align 8, !tbaa !91
  %381 = icmp slt i64 %380, 2
  br i1 %381, label %386, label %382

382:                                              ; preds = %buchar_sparsematrix_get.exit132
  %383 = getelementptr inbounds nuw i8, ptr %376, i64 32
  %384 = load i64, ptr %383, align 8, !tbaa !92
  %385 = icmp sgt i64 %384, 2
  br i1 %385, label %387, label %386

386:                                              ; preds = %382, %buchar_sparsematrix_get.exit132
  tail call void @buchar_sparse_index_error(i64 noundef 1, i64 noundef 2) #28
  unreachable

387:                                              ; preds = %382
  %388 = load ptr, ptr %376, align 8, !tbaa !54
  %389 = getelementptr inbounds nuw i8, ptr %388, i64 8
  %390 = load i64, ptr %389, align 8, !tbaa !49
  %391 = getelementptr i8, ptr %388, i64 16
  %392 = load i64, ptr %391, align 8, !tbaa !49
  %393 = getelementptr inbounds nuw i8, ptr %376, i64 8
  br label %394

394:                                              ; preds = %398, %387
  %395 = phi i64 [ %392, %387 ], [ %408, %398 ]
  %396 = phi i64 [ %390, %387 ], [ %409, %398 ]
  %397 = icmp slt i64 %396, %395
  br i1 %397, label %398, label %.loopexit.i136

398:                                              ; preds = %394
  %399 = sub i64 %395, %396
  %400 = sdiv i64 %399, 2
  %401 = add i64 %400, %396
  %402 = load ptr, ptr %393, align 8, !tbaa !71
  %403 = getelementptr inbounds i64, ptr %402, i64 %401
  %404 = load i64, ptr %403, align 8, !tbaa !49
  %405 = icmp eq i64 %404, 2
  %406 = icmp slt i64 %404, 2
  %407 = add i64 %401, 1
  %408 = select i1 %406, i64 %395, i64 %401
  %409 = select i1 %406, i64 %407, i64 %396
  br i1 %405, label %410, label %394, !llvm.loop !94

410:                                              ; preds = %398
  %411 = icmp slt i64 %401, 0
  br i1 %411, label %.loopexit.i136, label %buchar_sparsematrix_update.exit

.loopexit.i136:                                   ; preds = %394, %410
  tail call void @buchar_sparse_absent_error(i64 noundef 1, i64 noundef 2) #28
  unreachable

buchar_sparsematrix_update.exit:                  ; preds = %410
  %412 = getelementptr inbounds nuw i8, ptr %376, i64 16
  %413 = load ptr, ptr %412, align 8, !tbaa !72
  %414 = mul i64 %401, %378
  %415 = getelementptr inbounds i8, ptr %413, i64 %414
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %415, ptr nonnull readonly align 16 %.sroa.0659, i64 %378, i1 false)
  %416 = load ptr, ptr @__bucle.src.12.matrix_value, align 8
  %417 = getelementptr inbounds nuw i8, ptr %416, i64 48
  %418 = load i64, ptr %417, align 8, !tbaa !90
  %419 = getelementptr inbounds nuw i8, ptr %416, i64 24
  %420 = load i64, ptr %419, align 8, !tbaa !91
  %421 = icmp slt i64 %420, 2
  br i1 %421, label %426, label %422

422:                                              ; preds = %buchar_sparsematrix_update.exit
  %423 = getelementptr inbounds nuw i8, ptr %416, i64 32
  %424 = load i64, ptr %423, align 8, !tbaa !92
  %425 = icmp sgt i64 %424, 2
  br i1 %425, label %427, label %426

426:                                              ; preds = %422, %buchar_sparsematrix_update.exit
  tail call void @buchar_sparse_index_error(i64 noundef 1, i64 noundef 2) #28
  unreachable

427:                                              ; preds = %422
  %428 = load ptr, ptr %416, align 8, !tbaa !54
  %429 = getelementptr inbounds nuw i8, ptr %428, i64 8
  %430 = load i64, ptr %429, align 8, !tbaa !49
  %431 = getelementptr i8, ptr %428, i64 16
  %432 = load i64, ptr %431, align 8, !tbaa !49
  %433 = getelementptr inbounds nuw i8, ptr %416, i64 8
  br label %434

434:                                              ; preds = %438, %427
  %435 = phi i64 [ %432, %427 ], [ %448, %438 ]
  %436 = phi i64 [ %430, %427 ], [ %449, %438 ]
  %437 = icmp slt i64 %436, %435
  br i1 %437, label %438, label %.loopexit.i138

438:                                              ; preds = %434
  %439 = sub i64 %435, %436
  %440 = sdiv i64 %439, 2
  %441 = add i64 %440, %436
  %442 = load ptr, ptr %433, align 8, !tbaa !71
  %443 = getelementptr inbounds i64, ptr %442, i64 %441
  %444 = load i64, ptr %443, align 8, !tbaa !49
  %445 = icmp eq i64 %444, 2
  %446 = icmp slt i64 %444, 2
  %447 = add i64 %441, 1
  %448 = select i1 %446, i64 %435, i64 %441
  %449 = select i1 %446, i64 %447, i64 %436
  br i1 %445, label %450, label %434, !llvm.loop !93

450:                                              ; preds = %438
  %451 = icmp sgt i64 %441, -1
  br i1 %451, label %452, label %.loopexit.i138

452:                                              ; preds = %450
  %453 = getelementptr inbounds nuw i8, ptr %416, i64 16
  %454 = load ptr, ptr %453, align 8, !tbaa !72
  %455 = mul i64 %441, %418
  %456 = getelementptr inbounds i8, ptr %454, i64 %455
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %15, ptr align 1 %456, i64 %418, i1 false)
  br label %buchar_sparsematrix_get.exit139

.loopexit.i138:                                   ; preds = %434, %450
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %15, i8 0, i64 %418, i1 false)
  br label %buchar_sparsematrix_get.exit139

buchar_sparsematrix_get.exit139:                  ; preds = %452, %.loopexit.i138
  %.0..0..0..fca.0.load88 = load double, ptr %15, align 8
  %.8..8..8..fca.1.gep90.sroa_idx = getelementptr inbounds nuw i8, ptr %15, i64 8
  %.8..8..8..fca.1.load91 = load double, ptr %.8..8..8..fca.1.gep90.sroa_idx, align 8
  %457 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.0..0..0..fca.0.load88) #28
  %458 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.8..8..8..fca.1.load91) #28
  %putchar.i140 = tail call i32 @putchar(i32 105)
  %putchar.i141 = tail call i32 @putchar(i32 10)
  %459 = load ptr, ptr @__bucle.src.12.matrix_value, align 8
  %460 = tail call ptr @buchar_sparsematrix_clone(ptr %459)
  store ptr %460, ptr @__bucle.src.6.copied, align 8
  store <2 x double> <double 7.000000e+00, double 8.000000e+00>, ptr %.sroa.0, align 16
  %461 = getelementptr inbounds nuw i8, ptr %460, i64 48
  %462 = load i64, ptr %461, align 8, !tbaa !90
  %463 = getelementptr inbounds nuw i8, ptr %460, i64 24
  %464 = load i64, ptr %463, align 8, !tbaa !91
  %465 = icmp slt i64 %464, 1
  br i1 %465, label %470, label %466

466:                                              ; preds = %buchar_sparsematrix_get.exit139
  %467 = getelementptr inbounds nuw i8, ptr %460, i64 32
  %468 = load i64, ptr %467, align 8, !tbaa !92
  %469 = icmp sgt i64 %468, 0
  br i1 %469, label %471, label %470

470:                                              ; preds = %466, %buchar_sparsematrix_get.exit139
  tail call void @buchar_sparse_index_error(i64 noundef 0, i64 noundef 0) #28
  unreachable

471:                                              ; preds = %466
  %472 = load ptr, ptr %460, align 8, !tbaa !54
  %473 = load i64, ptr %472, align 8, !tbaa !49
  %474 = getelementptr i8, ptr %472, i64 8
  %475 = load i64, ptr %474, align 8, !tbaa !49
  %476 = getelementptr inbounds nuw i8, ptr %460, i64 8
  br label %477

477:                                              ; preds = %481, %471
  %478 = phi i64 [ %475, %471 ], [ %491, %481 ]
  %479 = phi i64 [ %473, %471 ], [ %492, %481 ]
  %480 = icmp slt i64 %479, %478
  br i1 %480, label %481, label %.loopexit.i143

481:                                              ; preds = %477
  %482 = sub i64 %478, %479
  %483 = sdiv i64 %482, 2
  %484 = add i64 %483, %479
  %485 = load ptr, ptr %476, align 8, !tbaa !71
  %486 = getelementptr inbounds i64, ptr %485, i64 %484
  %487 = load i64, ptr %486, align 8, !tbaa !49
  %488 = icmp eq i64 %487, 0
  %489 = icmp slt i64 %487, 0
  %490 = add i64 %484, 1
  %491 = select i1 %489, i64 %478, i64 %484
  %492 = select i1 %489, i64 %490, i64 %479
  br i1 %488, label %493, label %477, !llvm.loop !94

493:                                              ; preds = %481
  %494 = icmp slt i64 %484, 0
  br i1 %494, label %.loopexit.i143, label %buchar_sparsematrix_update.exit144

.loopexit.i143:                                   ; preds = %477, %493
  tail call void @buchar_sparse_absent_error(i64 noundef 0, i64 noundef 0) #28
  unreachable

buchar_sparsematrix_update.exit144:               ; preds = %493
  %495 = getelementptr inbounds nuw i8, ptr %460, i64 16
  %496 = load ptr, ptr %495, align 8, !tbaa !72
  %497 = mul i64 %484, %462
  %498 = getelementptr inbounds i8, ptr %496, i64 %497
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %498, ptr nonnull readonly align 16 %.sroa.0, i64 %462, i1 false)
  %499 = load ptr, ptr @__bucle.src.12.matrix_value, align 8
  %500 = getelementptr inbounds nuw i8, ptr %499, i64 48
  %501 = load i64, ptr %500, align 8, !tbaa !90
  %502 = getelementptr inbounds nuw i8, ptr %499, i64 24
  %503 = load i64, ptr %502, align 8, !tbaa !91
  %504 = icmp slt i64 %503, 1
  br i1 %504, label %509, label %505

505:                                              ; preds = %buchar_sparsematrix_update.exit144
  %506 = getelementptr inbounds nuw i8, ptr %499, i64 32
  %507 = load i64, ptr %506, align 8, !tbaa !92
  %508 = icmp sgt i64 %507, 0
  br i1 %508, label %510, label %509

509:                                              ; preds = %505, %buchar_sparsematrix_update.exit144
  tail call void @buchar_sparse_index_error(i64 noundef 0, i64 noundef 0) #28
  unreachable

510:                                              ; preds = %505
  %511 = load ptr, ptr %499, align 8, !tbaa !54
  %512 = load i64, ptr %511, align 8, !tbaa !49
  %513 = getelementptr i8, ptr %511, i64 8
  %514 = load i64, ptr %513, align 8, !tbaa !49
  %515 = getelementptr inbounds nuw i8, ptr %499, i64 8
  br label %516

516:                                              ; preds = %520, %510
  %517 = phi i64 [ %514, %510 ], [ %530, %520 ]
  %518 = phi i64 [ %512, %510 ], [ %531, %520 ]
  %519 = icmp slt i64 %518, %517
  br i1 %519, label %520, label %.loopexit.i146

520:                                              ; preds = %516
  %521 = sub i64 %517, %518
  %522 = sdiv i64 %521, 2
  %523 = add i64 %522, %518
  %524 = load ptr, ptr %515, align 8, !tbaa !71
  %525 = getelementptr inbounds i64, ptr %524, i64 %523
  %526 = load i64, ptr %525, align 8, !tbaa !49
  %527 = icmp eq i64 %526, 0
  %528 = icmp slt i64 %526, 0
  %529 = add i64 %523, 1
  %530 = select i1 %528, i64 %517, i64 %523
  %531 = select i1 %528, i64 %529, i64 %518
  br i1 %527, label %532, label %516, !llvm.loop !93

532:                                              ; preds = %520
  %533 = icmp sgt i64 %523, -1
  br i1 %533, label %534, label %.loopexit.i146

534:                                              ; preds = %532
  %535 = getelementptr inbounds nuw i8, ptr %499, i64 16
  %536 = load ptr, ptr %535, align 8, !tbaa !72
  %537 = mul i64 %523, %501
  %538 = getelementptr inbounds i8, ptr %536, i64 %537
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %16, ptr align 1 %538, i64 %501, i1 false)
  br label %buchar_sparsematrix_get.exit147

.loopexit.i146:                                   ; preds = %516, %532
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %16, i8 0, i64 %501, i1 false)
  br label %buchar_sparsematrix_get.exit147

buchar_sparsematrix_get.exit147:                  ; preds = %534, %.loopexit.i146
  %.0..0..0..fca.0.load82 = load double, ptr %16, align 8
  %.8..8..8..fca.1.gep84.sroa_idx = getelementptr inbounds nuw i8, ptr %16, i64 8
  %.8..8..8..fca.1.load85 = load double, ptr %.8..8..8..fca.1.gep84.sroa_idx, align 8
  %539 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.0..0..0..fca.0.load82) #28
  %540 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.8..8..8..fca.1.load85) #28
  %putchar.i148 = tail call i32 @putchar(i32 105)
  %putchar.i149 = tail call i32 @putchar(i32 10)
  %541 = load ptr, ptr @__bucle.src.6.copied, align 8
  %542 = getelementptr inbounds nuw i8, ptr %541, i64 48
  %543 = load i64, ptr %542, align 8, !tbaa !90
  %544 = getelementptr inbounds nuw i8, ptr %541, i64 24
  %545 = load i64, ptr %544, align 8, !tbaa !91
  %546 = icmp slt i64 %545, 1
  br i1 %546, label %551, label %547

547:                                              ; preds = %buchar_sparsematrix_get.exit147
  %548 = getelementptr inbounds nuw i8, ptr %541, i64 32
  %549 = load i64, ptr %548, align 8, !tbaa !92
  %550 = icmp sgt i64 %549, 0
  br i1 %550, label %552, label %551

551:                                              ; preds = %547, %buchar_sparsematrix_get.exit147
  tail call void @buchar_sparse_index_error(i64 noundef 0, i64 noundef 0) #28
  unreachable

552:                                              ; preds = %547
  %553 = load ptr, ptr %541, align 8, !tbaa !54
  %554 = load i64, ptr %553, align 8, !tbaa !49
  %555 = getelementptr i8, ptr %553, i64 8
  %556 = load i64, ptr %555, align 8, !tbaa !49
  %557 = getelementptr inbounds nuw i8, ptr %541, i64 8
  br label %558

558:                                              ; preds = %562, %552
  %559 = phi i64 [ %556, %552 ], [ %572, %562 ]
  %560 = phi i64 [ %554, %552 ], [ %573, %562 ]
  %561 = icmp slt i64 %560, %559
  br i1 %561, label %562, label %.loopexit.i151

562:                                              ; preds = %558
  %563 = sub i64 %559, %560
  %564 = sdiv i64 %563, 2
  %565 = add i64 %564, %560
  %566 = load ptr, ptr %557, align 8, !tbaa !71
  %567 = getelementptr inbounds i64, ptr %566, i64 %565
  %568 = load i64, ptr %567, align 8, !tbaa !49
  %569 = icmp eq i64 %568, 0
  %570 = icmp slt i64 %568, 0
  %571 = add i64 %565, 1
  %572 = select i1 %570, i64 %559, i64 %565
  %573 = select i1 %570, i64 %571, i64 %560
  br i1 %569, label %574, label %558, !llvm.loop !93

574:                                              ; preds = %562
  %575 = icmp sgt i64 %565, -1
  br i1 %575, label %576, label %.loopexit.i151

576:                                              ; preds = %574
  %577 = getelementptr inbounds nuw i8, ptr %541, i64 16
  %578 = load ptr, ptr %577, align 8, !tbaa !72
  %579 = mul i64 %565, %543
  %580 = getelementptr inbounds i8, ptr %578, i64 %579
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %17, ptr align 1 %580, i64 %543, i1 false)
  br label %buchar_sparsematrix_get.exit152

.loopexit.i151:                                   ; preds = %558, %574
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %17, i8 0, i64 %543, i1 false)
  br label %buchar_sparsematrix_get.exit152

buchar_sparsematrix_get.exit152:                  ; preds = %576, %.loopexit.i151
  %.0..0..0..fca.0.load76 = load double, ptr %17, align 8
  %.8..8..8..fca.1.gep78.sroa_idx = getelementptr inbounds nuw i8, ptr %17, i64 8
  %.8..8..8..fca.1.load79 = load double, ptr %.8..8..8..fca.1.gep78.sroa_idx, align 8
  %581 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.0..0..0..fca.0.load76) #28
  %582 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.8..8..8..fca.1.load79) #28
  %putchar.i153 = tail call i32 @putchar(i32 105)
  %putchar.i154 = tail call i32 @putchar(i32 10)
  store i64 2, ptr %18, align 8
  %583 = call noundef nonnull align 8 dereferenceable(48) ptr @buchar_dynarray_new_shaped(i64 1, i64 16, ptr nonnull %18)
  %584 = load ptr, ptr %583, align 8, !tbaa !95
  %585 = getelementptr inbounds nuw i8, ptr %583, i64 24
  store <2 x double> <double 9.000000e+00, double 1.000000e+01>, ptr %584, align 8
  %586 = load ptr, ptr %583, align 8, !tbaa !95
  %587 = load i64, ptr %585, align 8, !tbaa !96
  %588 = getelementptr inbounds i8, ptr %586, i64 %587
  store <2 x double> <double 1.100000e+01, double 0.000000e+00>, ptr %588, align 8
  store ptr %583, ptr @__bucle.src.12.replacements, align 8
  %589 = load ptr, ptr @__bucle.src.6.copied, align 8
  %590 = load ptr, ptr %583, align 8, !tbaa !95
  %591 = getelementptr inbounds nuw i8, ptr %583, i64 40
  %592 = load i64, ptr %591, align 8, !tbaa !96
  %593 = getelementptr inbounds nuw i8, ptr %589, i64 40
  %594 = load i64, ptr %593, align 8, !tbaa !51
  %595 = icmp eq i64 %592, %594
  br i1 %595, label %597, label %596

596:                                              ; preds = %buchar_sparsematrix_get.exit152
  tail call void @buchar_linalg_extent_error(ptr noundef nonnull @.str.5.83, ptr noundef nonnull @.str.6.84, i64 noundef %594, i64 noundef %592) #28
  unreachable

597:                                              ; preds = %buchar_sparsematrix_get.exit152
  %598 = getelementptr inbounds nuw i8, ptr %589, i64 48
  %599 = load i64, ptr %598, align 8, !tbaa !90
  %600 = icmp sgt i64 %592, 0
  br i1 %600, label %601, label %bucle_arc_retain.exit

601:                                              ; preds = %597
  %602 = getelementptr inbounds nuw i8, ptr %589, i64 16
  %603 = and i64 %592, 1
  %604 = icmp eq i64 %592, 1
  br i1 %604, label %609, label %605

605:                                              ; preds = %601
  %606 = and i64 %592, 9223372036854775806
  br label %615

607:                                              ; preds = %615
  %608 = icmp eq i64 %603, 0
  br i1 %608, label %bucle_arc_retain.exit, label %609

609:                                              ; preds = %607, %601
  %610 = phi i64 [ 0, %601 ], [ %606, %607 ]
  %611 = load ptr, ptr %602, align 8, !tbaa !72
  %612 = mul i64 %610, %599
  %613 = getelementptr inbounds i8, ptr %611, i64 %612
  %614 = getelementptr inbounds i8, ptr %590, i64 %612
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %613, ptr readonly align 1 %614, i64 %599, i1 false)
  br label %bucle_arc_retain.exit

615:                                              ; preds = %615, %605
  %616 = phi i64 [ 0, %605 ], [ %626, %615 ]
  %617 = load ptr, ptr %602, align 8, !tbaa !72
  %618 = mul i64 %616, %599
  %619 = getelementptr inbounds i8, ptr %617, i64 %618
  %620 = getelementptr inbounds i8, ptr %590, i64 %618
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %619, ptr readonly align 1 %620, i64 %599, i1 false)
  %621 = or disjoint i64 %616, 1
  %622 = load ptr, ptr %602, align 8, !tbaa !72
  %623 = mul i64 %621, %599
  %624 = getelementptr inbounds i8, ptr %622, i64 %623
  %625 = getelementptr inbounds i8, ptr %590, i64 %623
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %624, ptr readonly align 1 %625, i64 %599, i1 false)
  %626 = add nuw i64 %616, 2
  %627 = icmp eq i64 %626, %606
  br i1 %627, label %607, label %615, !llvm.loop !98

bucle_arc_retain.exit:                            ; preds = %597, %607, %609
  %628 = load ptr, ptr @__bucle.src.6.copied, align 8
  %629 = getelementptr inbounds nuw i8, ptr %628, i64 40
  %630 = load i64, ptr %629, align 8, !tbaa !51
  %hdr.i = getelementptr i8, ptr %628, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 8
  %631 = add i64 %rc.i, 1
  store i64 %631, ptr %hdr.i, align 8
  %632 = icmp sgt i64 %630, 0
  br i1 %632, label %foreach.element2.lr.ph, label %do_release.i

foreach.element2.lr.ph:                           ; preds = %bucle_arc_retain.exit
  %633 = getelementptr inbounds nuw i8, ptr %628, i64 24
  %634 = getelementptr inbounds nuw i8, ptr %628, i64 16
  %635 = getelementptr inbounds nuw i8, ptr %628, i64 48
  %636 = getelementptr inbounds nuw i8, ptr %628, i64 8
  %.8..8..8..fca.1.gep70.sroa_idx = getelementptr inbounds nuw i8, ptr %19, i64 8
  br label %foreach.element2

foreach.element2:                                 ; preds = %foreach.element2.lr.ph, %buchar_sparsematrix_entry_at.exit
  %.0387 = phi i64 [ 0, %foreach.element2.lr.ph ], [ %666, %buchar_sparsematrix_entry_at.exit ]
  %637 = load i64, ptr %633, align 8, !tbaa !91
  %638 = icmp sgt i64 %637, 0
  br i1 %638, label %639, label %buchar_sparsematrix_entry_at.exit

639:                                              ; preds = %foreach.element2
  %640 = load ptr, ptr %628, align 8, !tbaa !54
  br label %641

641:                                              ; preds = %641, %639
  %642 = phi i64 [ 0, %639 ], [ %652, %641 ]
  %643 = phi i64 [ %637, %639 ], [ %651, %641 ]
  %644 = sub i64 %643, %642
  %645 = sdiv i64 %644, 2
  %646 = add i64 %645, %642
  %647 = add i64 %646, 1
  %648 = getelementptr inbounds i64, ptr %640, i64 %647
  %649 = load i64, ptr %648, align 8, !tbaa !49
  %650 = icmp sgt i64 %649, %.0387
  %651 = select i1 %650, i64 %646, i64 %643
  %652 = select i1 %650, i64 %642, i64 %647
  %653 = icmp slt i64 %652, %651
  br i1 %653, label %641, label %buchar_sparsematrix_entry_at.exit, !llvm.loop !99

buchar_sparsematrix_entry_at.exit:                ; preds = %641, %foreach.element2
  %654 = phi i64 [ 0, %foreach.element2 ], [ %652, %641 ]
  %655 = load ptr, ptr %634, align 8, !tbaa !72
  %656 = load i64, ptr %635, align 8, !tbaa !90
  %657 = mul i64 %656, %.0387
  %658 = getelementptr inbounds i8, ptr %655, i64 %657
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %19, ptr align 1 %658, i64 %656, i1 false)
  %659 = load ptr, ptr %636, align 8, !tbaa !71
  %660 = getelementptr inbounds nuw i64, ptr %659, i64 %.0387
  %661 = load i64, ptr %660, align 8, !tbaa !49
  %662 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.135, i64 noundef %654) #28
  %putchar.i157 = tail call i32 @putchar(i32 10)
  %663 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.135, i64 noundef %661) #28
  %putchar.i158 = tail call i32 @putchar(i32 10)
  %.0..0..0..fca.0.load68 = load double, ptr %19, align 8
  %.8..8..8..fca.1.load71 = load double, ptr %.8..8..8..fca.1.gep70.sroa_idx, align 8
  %664 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.0..0..0..fca.0.load68) #28
  %665 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.8..8..8..fca.1.load71) #28
  %putchar.i159 = tail call i32 @putchar(i32 105)
  %putchar.i160 = tail call i32 @putchar(i32 10)
  %666 = add nuw nsw i64 %.0387, 1
  %exitcond.not = icmp eq i64 %666, %630
  br i1 %exitcond.not, label %do_release.i.loopexit, label %foreach.element2

do_release.i.loopexit:                            ; preds = %buchar_sparsematrix_entry_at.exit
  %rc.i162.pre = load i64, ptr %hdr.i, align 4
  %667 = add i64 %rc.i162.pre, -1
  br label %do_release.i

do_release.i:                                     ; preds = %do_release.i.loopexit, %bucle_arc_retain.exit
  %rc.i162 = phi i64 [ %667, %do_release.i.loopexit ], [ %rc.i, %bucle_arc_retain.exit ]
  store i64 %rc.i162, ptr %hdr.i, align 4
  %668 = icmp eq i64 %rc.i162, 0
  br i1 %668, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %do_release.i
  %tidp.i = getelementptr i8, ptr %628, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %669 = add i32 %tid.i, -1
  %670 = icmp ult i32 %669, 63
  br i1 %670, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %671 = icmp eq ptr %desc.i, null
  br i1 %671, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %672 = icmp eq ptr %dtor.i, null
  br i1 %672, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %628)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @bucle_pool_free(ptr %hdr.i)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %do_release.i, %skip_dtor.i
  %673 = tail call ptr @buchar_sparsearray_new(i64 2, i64 8)
  %674 = getelementptr inbounds nuw i8, ptr %673, i64 16
  %675 = load ptr, ptr %674, align 8, !tbaa !44
  store i64 2, ptr %675, align 8, !tbaa !49
  %676 = getelementptr inbounds nuw i8, ptr %675, i64 8
  store i64 2, ptr %676, align 8, !tbaa !49
  store ptr %673, ptr @__bucle.src.8.integers, align 8
  store i64 0, ptr %20, align 8
  %677 = getelementptr inbounds nuw i8, ptr %20, i64 8
  store i64 1, ptr %677, align 8
  store i64 12, ptr %21, align 8
  call void @buchar_sparsearray_add(ptr nonnull %673, ptr nonnull %20, ptr nonnull %21)
  %678 = load ptr, ptr @__bucle.src.8.integers, align 8
  store i64 0, ptr %22, align 8
  %679 = getelementptr inbounds nuw i8, ptr %22, i64 8
  store i64 1, ptr %679, align 8
  store i64 13, ptr %23, align 8
  call void @buchar_sparsearray_add(ptr %678, ptr nonnull %22, ptr nonnull %23)
  %680 = load ptr, ptr @__bucle.src.8.integers, align 8
  %681 = getelementptr inbounds nuw i8, ptr %680, i64 32
  %682 = load i64, ptr %681, align 8, !tbaa !50
  %683 = tail call fastcc ptr @buchar_sparsematrix_new(i64 noundef 2, i64 noundef 2, i64 noundef 16)
  %684 = icmp eq i64 %682, 0
  br i1 %684, label %buchar_sparsematrix_finalize.specialized.2.exit, label %685

685:                                              ; preds = %bucle_arc_release.exit
  %686 = load ptr, ptr %680, align 8, !tbaa !53
  %687 = load ptr, ptr %683, align 8, !tbaa !54
  %688 = icmp sgt i64 %682, 0
  br i1 %688, label %.preheader8.i182, label %.loopexit9.i163

.preheader8.i182:                                 ; preds = %685, %701
  %689 = phi i64 [ %706, %701 ], [ 0, %685 ]
  %690 = shl i64 %689, 4
  %691 = getelementptr inbounds i8, ptr %686, i64 %690
  %692 = load i64, ptr %691, align 8, !tbaa !49
  %693 = icmp sgt i64 %692, -1
  br i1 %693, label %694, label %700

694:                                              ; preds = %.preheader8.i182
  %695 = getelementptr i8, ptr %691, i64 8
  %696 = load i64, ptr %695, align 8, !tbaa !49
  %697 = icmp samesign ult i64 %692, 2
  %698 = icmp ult i64 %696, 2
  %699 = select i1 %697, i1 %698, i1 false
  br i1 %699, label %701, label %700

700:                                              ; preds = %694, %.preheader8.i182
  tail call void @buchar_sparse_coord_error() #28
  unreachable

701:                                              ; preds = %694
  %702 = getelementptr i64, ptr %687, i64 %692
  %703 = getelementptr i8, ptr %702, i64 8
  %704 = load i64, ptr %703, align 8, !tbaa !49
  %705 = add i64 %704, 1
  store i64 %705, ptr %703, align 8, !tbaa !49
  %706 = add nuw nsw i64 %689, 1
  %707 = icmp eq i64 %706, %682
  br i1 %707, label %.loopexit9.i163, label %.preheader8.i182, !llvm.loop !100

.loopexit9.i163:                                  ; preds = %701, %685
  %708 = load i64, ptr %687, align 8, !tbaa !49
  br label %709

709:                                              ; preds = %709, %.loopexit9.i163
  %710 = phi i64 [ %715, %709 ], [ %708, %.loopexit9.i163 ]
  %711 = phi i64 [ %712, %709 ], [ 0, %.loopexit9.i163 ]
  %712 = add nuw nsw i64 %711, 1
  %713 = getelementptr inbounds nuw i64, ptr %687, i64 %712
  %714 = load i64, ptr %713, align 8, !tbaa !49
  %715 = add i64 %714, %710
  store i64 %715, ptr %713, align 8, !tbaa !49
  %716 = icmp eq i64 %712, 2
  br i1 %716, label %717, label %709, !llvm.loop !101

717:                                              ; preds = %709
  %718 = icmp slt i64 %682, 0
  br i1 %718, label %719, label %720

719:                                              ; preds = %717
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.80, i64 noundef %682) #28
  unreachable

720:                                              ; preds = %717
  %721 = icmp samesign ugt i64 %682, 2305843009213693951
  br i1 %721, label %722, label %723

722:                                              ; preds = %720
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.80, i64 noundef %682) #28
  unreachable

723:                                              ; preds = %720
  %724 = shl nuw i64 %682, 3
  %725 = icmp samesign ult i64 %682, 33
  br i1 %725, label %726, label %729

726:                                              ; preds = %723
  %727 = tail call ptr @bucle_pool_malloc(i64 noundef %724)
  %728 = icmp eq ptr %727, null
  br i1 %728, label %735, label %739

729:                                              ; preds = %723
  %730 = icmp samesign ugt i64 %682, 2305843009213693949
  br i1 %730, label %735, label %731

731:                                              ; preds = %729
  %732 = add nuw i64 %724, 16
  %733 = tail call ptr @calloc(i64 noundef 1, i64 noundef range(i64 273, 0) %732) #29
  %734 = icmp eq ptr %733, null
  br i1 %734, label %735, label %bucle_pool_calloc.exit.i164

735:                                              ; preds = %731, %729, %726
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.80) #28
  unreachable

bucle_pool_calloc.exit.i164:                      ; preds = %731
  %736 = getelementptr inbounds nuw i8, ptr %733, i64 8
  store i64 5498700876338124098, ptr %736, align 8, !tbaa !62
  %737 = icmp samesign ugt i64 %682, 1152921504606846975
  br i1 %737, label %738, label %746

738:                                              ; preds = %bucle_pool_calloc.exit.i164
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.80, i64 noundef %682) #28
  unreachable

739:                                              ; preds = %726
  tail call void @llvm.memset.p0.i64(ptr nonnull align 1 %727, i8 0, i64 range(i64 0, 257) %724, i1 false)
  %740 = shl nuw nsw i64 %682, 4
  %741 = icmp samesign ult i64 %682, 17
  br i1 %741, label %742, label %.thread42.i165

742:                                              ; preds = %739
  %743 = tail call ptr @bucle_pool_malloc(i64 noundef %740)
  %744 = icmp eq ptr %743, null
  br i1 %744, label %758, label %745

745:                                              ; preds = %742
  tail call void @llvm.memset.p0.i64(ptr nonnull align 1 %743, i8 0, i64 range(i64 0, 257) %740, i1 false)
  br label %bucle_pool_calloc.exit1.i166

746:                                              ; preds = %bucle_pool_calloc.exit.i164
  %747 = getelementptr inbounds nuw i8, ptr %733, i64 16
  %748 = shl nuw i64 %682, 4
  %749 = icmp eq i64 %682, 1152921504606846975
  br i1 %749, label %758, label %.thread42.i165

.thread42.i165:                                   ; preds = %746, %739
  %750 = phi ptr [ %747, %746 ], [ %727, %739 ]
  %751 = phi i64 [ %748, %746 ], [ %740, %739 ]
  %752 = add nuw i64 %751, 16
  %753 = tail call ptr @calloc(i64 noundef 1, i64 noundef range(i64 273, 0) %752) #29
  %754 = icmp eq ptr %753, null
  br i1 %754, label %758, label %755

755:                                              ; preds = %.thread42.i165
  %756 = getelementptr inbounds nuw i8, ptr %753, i64 8
  store i64 5498700876338124098, ptr %756, align 8, !tbaa !62
  %757 = getelementptr inbounds nuw i8, ptr %753, i64 16
  br label %bucle_pool_calloc.exit1.i166

758:                                              ; preds = %.thread42.i165, %746, %742
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.80) #28
  unreachable

bucle_pool_calloc.exit1.i166:                     ; preds = %755, %745
  %759 = phi ptr [ %750, %755 ], [ %727, %745 ]
  %760 = phi ptr [ %757, %755 ], [ %743, %745 ]
  %761 = tail call dereferenceable_or_null(24) ptr @bucle_pool_malloc(i64 noundef 24)
  %762 = icmp eq ptr %761, null
  br i1 %762, label %763, label %764

763:                                              ; preds = %bucle_pool_calloc.exit1.i166
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.80) #28
  unreachable

764:                                              ; preds = %bucle_pool_calloc.exit1.i166
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(24) %761, ptr noundef nonnull align 1 dereferenceable(24) %687, i64 24, i1 false)
  %765 = getelementptr inbounds nuw i8, ptr %680, i64 8
  %766 = load ptr, ptr %765, align 8, !tbaa !65
  br label %771

767:                                              ; preds = %771
  %768 = tail call dereferenceable_or_null(24) ptr @bucle_pool_malloc(i64 noundef 24)
  %769 = icmp eq ptr %768, null
  br i1 %769, label %770, label %bucle_pool_calloc.exit3.i167

bucle_pool_calloc.exit3.i167:                     ; preds = %767
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(24) %768, i8 0, i64 range(i64 0, 257) 24, i1 false)
  %.pre.i168 = load i64, ptr %687, align 8, !tbaa !49
  br label %798

770:                                              ; preds = %767
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.80) #28
  unreachable

771:                                              ; preds = %771, %764
  %772 = phi i64 [ 0, %764 ], [ %789, %771 ]
  %773 = shl i64 %772, 4
  %774 = getelementptr inbounds i8, ptr %686, i64 %773
  %775 = load i64, ptr %774, align 8, !tbaa !49
  %776 = getelementptr inbounds i64, ptr %761, i64 %775
  %777 = load i64, ptr %776, align 8, !tbaa !49
  %778 = add i64 %777, 1
  store i64 %778, ptr %776, align 8, !tbaa !49
  %779 = getelementptr i8, ptr %774, i64 8
  %780 = load i64, ptr %779, align 8, !tbaa !49
  %781 = getelementptr inbounds i64, ptr %759, i64 %777
  store i64 %780, ptr %781, align 8, !tbaa !49
  %782 = shl i64 %772, 3
  %783 = getelementptr inbounds i8, ptr %766, i64 %782
  %784 = load i64, ptr %783, align 1, !noalias !102
  %785 = sitofp i64 %784 to double
  %786 = shl i64 %777, 4
  %787 = getelementptr inbounds i8, ptr %760, i64 %786
  store double %785, ptr %787, align 1
  %788 = getelementptr inbounds nuw i8, ptr %787, i64 8
  store double 0.000000e+00, ptr %788, align 1
  %789 = add nuw nsw i64 %772, 1
  %790 = icmp eq i64 %789, %682
  br i1 %790, label %767, label %771, !llvm.loop !105

.loopexit4.i170:                                  ; preds = %875, %.loopexit6.i169
  %791 = phi i64 [ %801, %.loopexit6.i169 ], [ %876, %875 ]
  %792 = icmp eq i64 %802, 2
  br i1 %792, label %793, label %798, !llvm.loop !106

793:                                              ; preds = %.loopexit4.i170
  %794 = getelementptr inbounds nuw i8, ptr %768, i64 16
  store i64 %791, ptr %794, align 8, !tbaa !49
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(24) %687, ptr noundef nonnull align 1 dereferenceable(24) %768, i64 24, i1 false)
  tail call void @bucle_pool_free(ptr noundef %768)
  tail call void @bucle_pool_free(ptr noundef %761)
  %795 = getelementptr inbounds nuw i8, ptr %683, i64 8
  store ptr %759, ptr %795, align 8, !tbaa !71
  %796 = getelementptr inbounds nuw i8, ptr %683, i64 16
  store ptr %760, ptr %796, align 8, !tbaa !72
  %797 = getelementptr inbounds nuw i8, ptr %683, i64 40
  store i64 %791, ptr %797, align 8, !tbaa !51
  br label %buchar_sparsematrix_finalize.specialized.2.exit

798:                                              ; preds = %.loopexit4.i170, %bucle_pool_calloc.exit3.i167
  %799 = phi i64 [ %804, %.loopexit4.i170 ], [ %.pre.i168, %bucle_pool_calloc.exit3.i167 ]
  %800 = phi i64 [ 1, %.loopexit4.i170 ], [ 0, %bucle_pool_calloc.exit3.i167 ]
  %801 = phi i64 [ %791, %.loopexit4.i170 ], [ 0, %bucle_pool_calloc.exit3.i167 ]
  %802 = add nuw nsw i64 %800, 1
  %803 = getelementptr inbounds nuw i64, ptr %687, i64 %802
  %804 = load i64, ptr %803, align 8, !tbaa !49
  %805 = getelementptr inbounds nuw i64, ptr %768, i64 %800
  store i64 %801, ptr %805, align 8, !tbaa !49
  %806 = icmp slt i64 %799, %804
  br i1 %806, label %.preheader7.i175, label %.loopexit6.i169

.preheader7.i175:                                 ; preds = %798, %.loopexit.i176
  %807 = phi i64 [ %827, %.loopexit.i176 ], [ %799, %798 ]
  %808 = icmp sgt i64 %807, %799
  br i1 %808, label %809, label %.loopexit.i176

809:                                              ; preds = %.preheader7.i175
  %810 = getelementptr inbounds i64, ptr %759, i64 %807
  %811 = load i64, ptr %810, align 8, !tbaa !49
  br label %812

812:                                              ; preds = %818, %809
  %813 = phi i64 [ %814, %818 ], [ %807, %809 ]
  %814 = add nsw i64 %813, -1
  %815 = getelementptr inbounds i64, ptr %759, i64 %814
  %816 = load i64, ptr %815, align 8, !tbaa !49
  %817 = icmp slt i64 %811, %816
  br i1 %817, label %818, label %.loopexit.i176

818:                                              ; preds = %812
  %819 = getelementptr inbounds i64, ptr %759, i64 %813
  store i64 %816, ptr %819, align 8, !tbaa !49
  store i64 %811, ptr %815, align 8, !tbaa !49
  %820 = shl i64 %813, 4
  %821 = getelementptr inbounds i8, ptr %760, i64 %820
  %822 = shl i64 %814, 4
  %823 = getelementptr inbounds i8, ptr %760, i64 %822
  %824 = load <2 x i64>, ptr %823, align 1, !noalias !73
  %825 = load <2 x i64>, ptr %821, align 1, !noalias !107
  store <2 x i64> %824, ptr %821, align 1
  store <2 x i64> %825, ptr %823, align 1
  %826 = icmp sgt i64 %814, %799
  br i1 %826, label %812, label %.loopexit.i176, !llvm.loop !110

.loopexit.i176:                                   ; preds = %812, %818, %.preheader7.i175
  %827 = add nsw i64 %807, 1
  %828 = icmp eq i64 %827, %804
  br i1 %828, label %.preheader5.i178, label %.preheader7.i175, !llvm.loop !111

.loopexit6.i169:                                  ; preds = %854, %798
  %829 = phi i64 [ %801, %798 ], [ %855, %854 ]
  %830 = icmp slt i64 %801, %829
  br i1 %830, label %.preheader.i172, label %.loopexit4.i170

.preheader5.i178:                                 ; preds = %.loopexit.i176, %854
  %831 = phi i64 [ %856, %854 ], [ %799, %.loopexit.i176 ]
  %832 = phi i64 [ %855, %854 ], [ %801, %.loopexit.i176 ]
  %833 = getelementptr inbounds i64, ptr %759, i64 %831
  %834 = load i64, ptr %833, align 8, !tbaa !49
  %835 = shl i64 %831, 4
  %836 = getelementptr inbounds i8, ptr %760, i64 %835
  %837 = load <2 x double>, ptr %836, align 1, !noalias !112
  %838 = icmp sgt i64 %832, %801
  br i1 %838, label %839, label %849

839:                                              ; preds = %.preheader5.i178
  %840 = add nsw i64 %832, -1
  %841 = getelementptr inbounds i64, ptr %759, i64 %840
  %842 = load i64, ptr %841, align 8, !tbaa !49
  %843 = icmp eq i64 %842, %834
  br i1 %843, label %844, label %849

844:                                              ; preds = %839
  %845 = shl i64 %840, 4
  %846 = getelementptr inbounds i8, ptr %760, i64 %845
  %847 = load <2 x double>, ptr %846, align 1, !noalias !115
  %848 = fadd <2 x double> %837, %847
  store <2 x double> %848, ptr %846, align 1
  br label %854

849:                                              ; preds = %839, %.preheader5.i178
  %850 = getelementptr inbounds i64, ptr %759, i64 %832
  store i64 %834, ptr %850, align 8, !tbaa !49
  %851 = shl i64 %832, 4
  %852 = getelementptr inbounds i8, ptr %760, i64 %851
  store <2 x double> %837, ptr %852, align 1
  %853 = add i64 %832, 1
  br label %854

854:                                              ; preds = %849, %844
  %855 = phi i64 [ %853, %849 ], [ %832, %844 ]
  %856 = add nsw i64 %831, 1
  %857 = icmp eq i64 %856, %804
  br i1 %857, label %.loopexit6.i169, label %.preheader5.i178, !llvm.loop !118

.preheader.i172:                                  ; preds = %.loopexit6.i169, %875
  %858 = phi i64 [ %877, %875 ], [ %801, %.loopexit6.i169 ]
  %859 = phi i64 [ %876, %875 ], [ %801, %.loopexit6.i169 ]
  %860 = shl i64 %858, 4
  %861 = getelementptr inbounds i8, ptr %760, i64 %860
  %862 = load <2 x double>, ptr %861, align 1, !noalias !119
  %863 = extractelement <2 x double> %862, i64 0
  %864 = fcmp oeq double %863, 0.000000e+00
  %865 = extractelement <2 x double> %862, i64 1
  %866 = fcmp oeq double %865, 0.000000e+00
  %867 = select i1 %864, i1 %866, i1 false
  br i1 %867, label %875, label %868

868:                                              ; preds = %.preheader.i172
  %869 = getelementptr inbounds i64, ptr %759, i64 %858
  %870 = load i64, ptr %869, align 8, !tbaa !49
  %871 = getelementptr inbounds i64, ptr %759, i64 %859
  store i64 %870, ptr %871, align 8, !tbaa !49
  %872 = shl i64 %859, 4
  %873 = getelementptr inbounds i8, ptr %760, i64 %872
  store <2 x double> %862, ptr %873, align 1
  %874 = add i64 %859, 1
  br label %875

875:                                              ; preds = %868, %.preheader.i172
  %876 = phi i64 [ %874, %868 ], [ %859, %.preheader.i172 ]
  %877 = add nsw i64 %858, 1
  %878 = icmp eq i64 %877, %829
  br i1 %878, label %.loopexit4.i170, label %.preheader.i172, !llvm.loop !122

buchar_sparsematrix_finalize.specialized.2.exit:  ; preds = %bucle_arc_release.exit, %793
  store ptr %683, ptr @__bucle.src.13.from_integers, align 8
  %879 = getelementptr inbounds nuw i8, ptr %683, i64 48
  %880 = load i64, ptr %879, align 8, !tbaa !90
  %881 = getelementptr inbounds nuw i8, ptr %683, i64 24
  %882 = load i64, ptr %881, align 8, !tbaa !91
  %883 = icmp slt i64 %882, 1
  br i1 %883, label %888, label %884

884:                                              ; preds = %buchar_sparsematrix_finalize.specialized.2.exit
  %885 = getelementptr inbounds nuw i8, ptr %683, i64 32
  %886 = load i64, ptr %885, align 8, !tbaa !92
  %887 = icmp sgt i64 %886, 1
  br i1 %887, label %889, label %888

888:                                              ; preds = %884, %buchar_sparsematrix_finalize.specialized.2.exit
  tail call void @buchar_sparse_index_error(i64 noundef 0, i64 noundef 1) #28
  unreachable

889:                                              ; preds = %884
  %890 = load ptr, ptr %683, align 8, !tbaa !54
  %891 = load i64, ptr %890, align 8, !tbaa !49
  %892 = getelementptr i8, ptr %890, i64 8
  %893 = load i64, ptr %892, align 8, !tbaa !49
  %894 = getelementptr inbounds nuw i8, ptr %683, i64 8
  br label %895

895:                                              ; preds = %899, %889
  %896 = phi i64 [ %893, %889 ], [ %909, %899 ]
  %897 = phi i64 [ %891, %889 ], [ %910, %899 ]
  %898 = icmp slt i64 %897, %896
  br i1 %898, label %899, label %.loopexit.i185

899:                                              ; preds = %895
  %900 = sub i64 %896, %897
  %901 = sdiv i64 %900, 2
  %902 = add i64 %901, %897
  %903 = load ptr, ptr %894, align 8, !tbaa !71
  %904 = getelementptr inbounds i64, ptr %903, i64 %902
  %905 = load i64, ptr %904, align 8, !tbaa !49
  %906 = icmp eq i64 %905, 1
  %907 = icmp slt i64 %905, 1
  %908 = add i64 %902, 1
  %909 = select i1 %907, i64 %896, i64 %902
  %910 = select i1 %907, i64 %908, i64 %897
  br i1 %906, label %911, label %895, !llvm.loop !93

911:                                              ; preds = %899
  %912 = icmp sgt i64 %902, -1
  br i1 %912, label %913, label %.loopexit.i185

913:                                              ; preds = %911
  %914 = getelementptr inbounds nuw i8, ptr %683, i64 16
  %915 = load ptr, ptr %914, align 8, !tbaa !72
  %916 = mul i64 %902, %880
  %917 = getelementptr inbounds i8, ptr %915, i64 %916
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %24, ptr align 1 %917, i64 %880, i1 false)
  br label %buchar_sparsematrix_get.exit186

.loopexit.i185:                                   ; preds = %895, %911
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %24, i8 0, i64 %880, i1 false)
  br label %buchar_sparsematrix_get.exit186

buchar_sparsematrix_get.exit186:                  ; preds = %913, %.loopexit.i185
  %.0..0..0..fca.0.load62 = load double, ptr %24, align 8
  %.8..8..8..fca.1.gep64.sroa_idx = getelementptr inbounds nuw i8, ptr %24, i64 8
  %.8..8..8..fca.1.load65 = load double, ptr %.8..8..8..fca.1.gep64.sroa_idx, align 8
  %918 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.0..0..0..fca.0.load62) #28
  %919 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.8..8..8..fca.1.load65) #28
  %putchar.i187 = tail call i32 @putchar(i32 105)
  %putchar.i188 = tail call i32 @putchar(i32 10)
  %920 = tail call ptr @buchar_sparsearray_new(i64 2, i64 8)
  %921 = getelementptr inbounds nuw i8, ptr %920, i64 16
  %922 = load ptr, ptr %921, align 8, !tbaa !44
  store i64 2, ptr %922, align 8, !tbaa !49
  %923 = getelementptr inbounds nuw i8, ptr %922, i64 8
  store i64 2, ptr %923, align 8, !tbaa !49
  store ptr %920, ptr @__bucle.src.5.reals, align 8
  store i64 1, ptr %25, align 8
  %924 = getelementptr inbounds nuw i8, ptr %25, i64 8
  store i64 0, ptr %924, align 8
  store double 1.450000e+01, ptr %26, align 8
  call void @buchar_sparsearray_add(ptr nonnull %920, ptr nonnull %25, ptr nonnull %26)
  %925 = load ptr, ptr @__bucle.src.5.reals, align 8
  %926 = getelementptr inbounds nuw i8, ptr %925, i64 32
  %927 = load i64, ptr %926, align 8, !tbaa !50
  %928 = tail call fastcc ptr @buchar_sparsematrix_new(i64 noundef 2, i64 noundef 2, i64 noundef 16)
  %929 = icmp eq i64 %927, 0
  br i1 %929, label %buchar_sparsematrix_finalize.specialized.3.exit, label %930

930:                                              ; preds = %buchar_sparsematrix_get.exit186
  %931 = load ptr, ptr %925, align 8, !tbaa !53
  %932 = load ptr, ptr %928, align 8, !tbaa !54
  %933 = icmp sgt i64 %927, 0
  br i1 %933, label %.preheader8.i208, label %.loopexit9.i189

.preheader8.i208:                                 ; preds = %930, %946
  %934 = phi i64 [ %951, %946 ], [ 0, %930 ]
  %935 = shl i64 %934, 4
  %936 = getelementptr inbounds i8, ptr %931, i64 %935
  %937 = load i64, ptr %936, align 8, !tbaa !49
  %938 = icmp sgt i64 %937, -1
  br i1 %938, label %939, label %945

939:                                              ; preds = %.preheader8.i208
  %940 = getelementptr i8, ptr %936, i64 8
  %941 = load i64, ptr %940, align 8, !tbaa !49
  %942 = icmp samesign ult i64 %937, 2
  %943 = icmp ult i64 %941, 2
  %944 = select i1 %942, i1 %943, i1 false
  br i1 %944, label %946, label %945

945:                                              ; preds = %939, %.preheader8.i208
  tail call void @buchar_sparse_coord_error() #28
  unreachable

946:                                              ; preds = %939
  %947 = getelementptr i64, ptr %932, i64 %937
  %948 = getelementptr i8, ptr %947, i64 8
  %949 = load i64, ptr %948, align 8, !tbaa !49
  %950 = add i64 %949, 1
  store i64 %950, ptr %948, align 8, !tbaa !49
  %951 = add nuw nsw i64 %934, 1
  %952 = icmp eq i64 %951, %927
  br i1 %952, label %.loopexit9.i189, label %.preheader8.i208, !llvm.loop !123

.loopexit9.i189:                                  ; preds = %946, %930
  %953 = load i64, ptr %932, align 8, !tbaa !49
  br label %954

954:                                              ; preds = %954, %.loopexit9.i189
  %955 = phi i64 [ %960, %954 ], [ %953, %.loopexit9.i189 ]
  %956 = phi i64 [ %957, %954 ], [ 0, %.loopexit9.i189 ]
  %957 = add nuw nsw i64 %956, 1
  %958 = getelementptr inbounds nuw i64, ptr %932, i64 %957
  %959 = load i64, ptr %958, align 8, !tbaa !49
  %960 = add i64 %959, %955
  store i64 %960, ptr %958, align 8, !tbaa !49
  %961 = icmp eq i64 %957, 2
  br i1 %961, label %962, label %954, !llvm.loop !124

962:                                              ; preds = %954
  %963 = icmp slt i64 %927, 0
  br i1 %963, label %964, label %965

964:                                              ; preds = %962
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.80, i64 noundef %927) #28
  unreachable

965:                                              ; preds = %962
  %966 = icmp samesign ugt i64 %927, 2305843009213693951
  br i1 %966, label %967, label %968

967:                                              ; preds = %965
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.80, i64 noundef %927) #28
  unreachable

968:                                              ; preds = %965
  %969 = shl nuw i64 %927, 3
  %970 = icmp samesign ult i64 %927, 33
  br i1 %970, label %971, label %974

971:                                              ; preds = %968
  %972 = tail call ptr @bucle_pool_malloc(i64 noundef %969)
  %973 = icmp eq ptr %972, null
  br i1 %973, label %980, label %984

974:                                              ; preds = %968
  %975 = icmp samesign ugt i64 %927, 2305843009213693949
  br i1 %975, label %980, label %976

976:                                              ; preds = %974
  %977 = add nuw i64 %969, 16
  %978 = tail call ptr @calloc(i64 noundef 1, i64 noundef range(i64 273, 0) %977) #29
  %979 = icmp eq ptr %978, null
  br i1 %979, label %980, label %bucle_pool_calloc.exit.i190

980:                                              ; preds = %976, %974, %971
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.80) #28
  unreachable

bucle_pool_calloc.exit.i190:                      ; preds = %976
  %981 = getelementptr inbounds nuw i8, ptr %978, i64 8
  store i64 5498700876338124098, ptr %981, align 8, !tbaa !62
  %982 = icmp samesign ugt i64 %927, 1152921504606846975
  br i1 %982, label %983, label %991

983:                                              ; preds = %bucle_pool_calloc.exit.i190
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.80, i64 noundef %927) #28
  unreachable

984:                                              ; preds = %971
  tail call void @llvm.memset.p0.i64(ptr nonnull align 1 %972, i8 0, i64 range(i64 0, 257) %969, i1 false)
  %985 = shl nuw nsw i64 %927, 4
  %986 = icmp samesign ult i64 %927, 17
  br i1 %986, label %987, label %.thread42.i191

987:                                              ; preds = %984
  %988 = tail call ptr @bucle_pool_malloc(i64 noundef %985)
  %989 = icmp eq ptr %988, null
  br i1 %989, label %1003, label %990

990:                                              ; preds = %987
  tail call void @llvm.memset.p0.i64(ptr nonnull align 1 %988, i8 0, i64 range(i64 0, 257) %985, i1 false)
  br label %bucle_pool_calloc.exit1.i192

991:                                              ; preds = %bucle_pool_calloc.exit.i190
  %992 = getelementptr inbounds nuw i8, ptr %978, i64 16
  %993 = shl nuw i64 %927, 4
  %994 = icmp eq i64 %927, 1152921504606846975
  br i1 %994, label %1003, label %.thread42.i191

.thread42.i191:                                   ; preds = %991, %984
  %995 = phi ptr [ %992, %991 ], [ %972, %984 ]
  %996 = phi i64 [ %993, %991 ], [ %985, %984 ]
  %997 = add nuw i64 %996, 16
  %998 = tail call ptr @calloc(i64 noundef 1, i64 noundef range(i64 273, 0) %997) #29
  %999 = icmp eq ptr %998, null
  br i1 %999, label %1003, label %1000

1000:                                             ; preds = %.thread42.i191
  %1001 = getelementptr inbounds nuw i8, ptr %998, i64 8
  store i64 5498700876338124098, ptr %1001, align 8, !tbaa !62
  %1002 = getelementptr inbounds nuw i8, ptr %998, i64 16
  br label %bucle_pool_calloc.exit1.i192

1003:                                             ; preds = %.thread42.i191, %991, %987
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.80) #28
  unreachable

bucle_pool_calloc.exit1.i192:                     ; preds = %1000, %990
  %1004 = phi ptr [ %995, %1000 ], [ %972, %990 ]
  %1005 = phi ptr [ %1002, %1000 ], [ %988, %990 ]
  %1006 = tail call dereferenceable_or_null(24) ptr @bucle_pool_malloc(i64 noundef 24)
  %1007 = icmp eq ptr %1006, null
  br i1 %1007, label %1008, label %1009

1008:                                             ; preds = %bucle_pool_calloc.exit1.i192
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.80) #28
  unreachable

1009:                                             ; preds = %bucle_pool_calloc.exit1.i192
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(24) %1006, ptr noundef nonnull align 1 dereferenceable(24) %932, i64 24, i1 false)
  %1010 = getelementptr inbounds nuw i8, ptr %925, i64 8
  %1011 = load ptr, ptr %1010, align 8, !tbaa !65
  br label %1016

1012:                                             ; preds = %1016
  %1013 = tail call dereferenceable_or_null(24) ptr @bucle_pool_malloc(i64 noundef 24)
  %1014 = icmp eq ptr %1013, null
  br i1 %1014, label %1015, label %bucle_pool_calloc.exit3.i193

bucle_pool_calloc.exit3.i193:                     ; preds = %1012
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(24) %1013, i8 0, i64 range(i64 0, 257) 24, i1 false)
  %.pre.i194 = load i64, ptr %932, align 8, !tbaa !49
  br label %1042

1015:                                             ; preds = %1012
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.80) #28
  unreachable

1016:                                             ; preds = %1016, %1009
  %1017 = phi i64 [ 0, %1009 ], [ %1033, %1016 ]
  %1018 = shl i64 %1017, 4
  %1019 = getelementptr inbounds i8, ptr %931, i64 %1018
  %1020 = load i64, ptr %1019, align 8, !tbaa !49
  %1021 = getelementptr inbounds i64, ptr %1006, i64 %1020
  %1022 = load i64, ptr %1021, align 8, !tbaa !49
  %1023 = add i64 %1022, 1
  store i64 %1023, ptr %1021, align 8, !tbaa !49
  %1024 = getelementptr i8, ptr %1019, i64 8
  %1025 = load i64, ptr %1024, align 8, !tbaa !49
  %1026 = getelementptr inbounds i64, ptr %1004, i64 %1022
  store i64 %1025, ptr %1026, align 8, !tbaa !49
  %1027 = shl i64 %1017, 3
  %1028 = getelementptr inbounds i8, ptr %1011, i64 %1027
  %1029 = load double, ptr %1028, align 1, !noalias !125
  %1030 = shl i64 %1022, 4
  %1031 = getelementptr inbounds i8, ptr %1005, i64 %1030
  %1032 = insertelement <2 x double> <double poison, double 0.000000e+00>, double %1029, i64 0
  store <2 x double> %1032, ptr %1031, align 1
  %1033 = add nuw nsw i64 %1017, 1
  %1034 = icmp eq i64 %1033, %927
  br i1 %1034, label %1012, label %1016, !llvm.loop !128

.loopexit4.i196:                                  ; preds = %1119, %.loopexit6.i195
  %1035 = phi i64 [ %1045, %.loopexit6.i195 ], [ %1120, %1119 ]
  %1036 = icmp eq i64 %1046, 2
  br i1 %1036, label %1037, label %1042, !llvm.loop !129

1037:                                             ; preds = %.loopexit4.i196
  %1038 = getelementptr inbounds nuw i8, ptr %1013, i64 16
  store i64 %1035, ptr %1038, align 8, !tbaa !49
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(24) %932, ptr noundef nonnull align 1 dereferenceable(24) %1013, i64 24, i1 false)
  tail call void @bucle_pool_free(ptr noundef %1013)
  tail call void @bucle_pool_free(ptr noundef %1006)
  %1039 = getelementptr inbounds nuw i8, ptr %928, i64 8
  store ptr %1004, ptr %1039, align 8, !tbaa !71
  %1040 = getelementptr inbounds nuw i8, ptr %928, i64 16
  store ptr %1005, ptr %1040, align 8, !tbaa !72
  %1041 = getelementptr inbounds nuw i8, ptr %928, i64 40
  store i64 %1035, ptr %1041, align 8, !tbaa !51
  br label %buchar_sparsematrix_finalize.specialized.3.exit

1042:                                             ; preds = %.loopexit4.i196, %bucle_pool_calloc.exit3.i193
  %1043 = phi i64 [ %1048, %.loopexit4.i196 ], [ %.pre.i194, %bucle_pool_calloc.exit3.i193 ]
  %1044 = phi i64 [ 1, %.loopexit4.i196 ], [ 0, %bucle_pool_calloc.exit3.i193 ]
  %1045 = phi i64 [ %1035, %.loopexit4.i196 ], [ 0, %bucle_pool_calloc.exit3.i193 ]
  %1046 = add nuw nsw i64 %1044, 1
  %1047 = getelementptr inbounds nuw i64, ptr %932, i64 %1046
  %1048 = load i64, ptr %1047, align 8, !tbaa !49
  %1049 = getelementptr inbounds nuw i64, ptr %1013, i64 %1044
  store i64 %1045, ptr %1049, align 8, !tbaa !49
  %1050 = icmp slt i64 %1043, %1048
  br i1 %1050, label %.preheader7.i201, label %.loopexit6.i195

.preheader7.i201:                                 ; preds = %1042, %.loopexit.i202
  %1051 = phi i64 [ %1071, %.loopexit.i202 ], [ %1043, %1042 ]
  %1052 = icmp sgt i64 %1051, %1043
  br i1 %1052, label %1053, label %.loopexit.i202

1053:                                             ; preds = %.preheader7.i201
  %1054 = getelementptr inbounds i64, ptr %1004, i64 %1051
  %1055 = load i64, ptr %1054, align 8, !tbaa !49
  br label %1056

1056:                                             ; preds = %1062, %1053
  %1057 = phi i64 [ %1058, %1062 ], [ %1051, %1053 ]
  %1058 = add nsw i64 %1057, -1
  %1059 = getelementptr inbounds i64, ptr %1004, i64 %1058
  %1060 = load i64, ptr %1059, align 8, !tbaa !49
  %1061 = icmp slt i64 %1055, %1060
  br i1 %1061, label %1062, label %.loopexit.i202

1062:                                             ; preds = %1056
  %1063 = getelementptr inbounds i64, ptr %1004, i64 %1057
  store i64 %1060, ptr %1063, align 8, !tbaa !49
  store i64 %1055, ptr %1059, align 8, !tbaa !49
  %1064 = shl i64 %1057, 4
  %1065 = getelementptr inbounds i8, ptr %1005, i64 %1064
  %1066 = shl i64 %1058, 4
  %1067 = getelementptr inbounds i8, ptr %1005, i64 %1066
  %1068 = load <2 x i64>, ptr %1067, align 1, !noalias !73
  %1069 = load <2 x i64>, ptr %1065, align 1, !noalias !130
  store <2 x i64> %1068, ptr %1065, align 1
  store <2 x i64> %1069, ptr %1067, align 1
  %1070 = icmp sgt i64 %1058, %1043
  br i1 %1070, label %1056, label %.loopexit.i202, !llvm.loop !133

.loopexit.i202:                                   ; preds = %1056, %1062, %.preheader7.i201
  %1071 = add nsw i64 %1051, 1
  %1072 = icmp eq i64 %1071, %1048
  br i1 %1072, label %.preheader5.i204, label %.preheader7.i201, !llvm.loop !134

.loopexit6.i195:                                  ; preds = %1098, %1042
  %1073 = phi i64 [ %1045, %1042 ], [ %1099, %1098 ]
  %1074 = icmp slt i64 %1045, %1073
  br i1 %1074, label %.preheader.i198, label %.loopexit4.i196

.preheader5.i204:                                 ; preds = %.loopexit.i202, %1098
  %1075 = phi i64 [ %1100, %1098 ], [ %1043, %.loopexit.i202 ]
  %1076 = phi i64 [ %1099, %1098 ], [ %1045, %.loopexit.i202 ]
  %1077 = getelementptr inbounds i64, ptr %1004, i64 %1075
  %1078 = load i64, ptr %1077, align 8, !tbaa !49
  %1079 = shl i64 %1075, 4
  %1080 = getelementptr inbounds i8, ptr %1005, i64 %1079
  %1081 = load <2 x double>, ptr %1080, align 1, !noalias !135
  %1082 = icmp sgt i64 %1076, %1045
  br i1 %1082, label %1083, label %1093

1083:                                             ; preds = %.preheader5.i204
  %1084 = add nsw i64 %1076, -1
  %1085 = getelementptr inbounds i64, ptr %1004, i64 %1084
  %1086 = load i64, ptr %1085, align 8, !tbaa !49
  %1087 = icmp eq i64 %1086, %1078
  br i1 %1087, label %1088, label %1093

1088:                                             ; preds = %1083
  %1089 = shl i64 %1084, 4
  %1090 = getelementptr inbounds i8, ptr %1005, i64 %1089
  %1091 = load <2 x double>, ptr %1090, align 1, !noalias !138
  %1092 = fadd <2 x double> %1081, %1091
  store <2 x double> %1092, ptr %1090, align 1
  br label %1098

1093:                                             ; preds = %1083, %.preheader5.i204
  %1094 = getelementptr inbounds i64, ptr %1004, i64 %1076
  store i64 %1078, ptr %1094, align 8, !tbaa !49
  %1095 = shl i64 %1076, 4
  %1096 = getelementptr inbounds i8, ptr %1005, i64 %1095
  store <2 x double> %1081, ptr %1096, align 1
  %1097 = add i64 %1076, 1
  br label %1098

1098:                                             ; preds = %1093, %1088
  %1099 = phi i64 [ %1097, %1093 ], [ %1076, %1088 ]
  %1100 = add nsw i64 %1075, 1
  %1101 = icmp eq i64 %1100, %1048
  br i1 %1101, label %.loopexit6.i195, label %.preheader5.i204, !llvm.loop !141

.preheader.i198:                                  ; preds = %.loopexit6.i195, %1119
  %1102 = phi i64 [ %1121, %1119 ], [ %1045, %.loopexit6.i195 ]
  %1103 = phi i64 [ %1120, %1119 ], [ %1045, %.loopexit6.i195 ]
  %1104 = shl i64 %1102, 4
  %1105 = getelementptr inbounds i8, ptr %1005, i64 %1104
  %1106 = load <2 x double>, ptr %1105, align 1, !noalias !142
  %1107 = extractelement <2 x double> %1106, i64 0
  %1108 = fcmp oeq double %1107, 0.000000e+00
  %1109 = extractelement <2 x double> %1106, i64 1
  %1110 = fcmp oeq double %1109, 0.000000e+00
  %1111 = select i1 %1108, i1 %1110, i1 false
  br i1 %1111, label %1119, label %1112

1112:                                             ; preds = %.preheader.i198
  %1113 = getelementptr inbounds i64, ptr %1004, i64 %1102
  %1114 = load i64, ptr %1113, align 8, !tbaa !49
  %1115 = getelementptr inbounds i64, ptr %1004, i64 %1103
  store i64 %1114, ptr %1115, align 8, !tbaa !49
  %1116 = shl i64 %1103, 4
  %1117 = getelementptr inbounds i8, ptr %1005, i64 %1116
  store <2 x double> %1106, ptr %1117, align 1
  %1118 = add i64 %1103, 1
  br label %1119

1119:                                             ; preds = %1112, %.preheader.i198
  %1120 = phi i64 [ %1118, %1112 ], [ %1103, %.preheader.i198 ]
  %1121 = add nsw i64 %1102, 1
  %1122 = icmp eq i64 %1121, %1073
  br i1 %1122, label %.loopexit4.i196, label %.preheader.i198, !llvm.loop !145

buchar_sparsematrix_finalize.specialized.3.exit:  ; preds = %buchar_sparsematrix_get.exit186, %1037
  store ptr %928, ptr @__bucle.src.10.from_reals, align 8
  %1123 = getelementptr inbounds nuw i8, ptr %928, i64 48
  %1124 = load i64, ptr %1123, align 8, !tbaa !90
  %1125 = getelementptr inbounds nuw i8, ptr %928, i64 24
  %1126 = load i64, ptr %1125, align 8, !tbaa !91
  %1127 = icmp slt i64 %1126, 2
  br i1 %1127, label %1132, label %1128

1128:                                             ; preds = %buchar_sparsematrix_finalize.specialized.3.exit
  %1129 = getelementptr inbounds nuw i8, ptr %928, i64 32
  %1130 = load i64, ptr %1129, align 8, !tbaa !92
  %1131 = icmp sgt i64 %1130, 0
  br i1 %1131, label %1133, label %1132

1132:                                             ; preds = %1128, %buchar_sparsematrix_finalize.specialized.3.exit
  tail call void @buchar_sparse_index_error(i64 noundef 1, i64 noundef 0) #28
  unreachable

1133:                                             ; preds = %1128
  %1134 = load ptr, ptr %928, align 8, !tbaa !54
  %1135 = getelementptr inbounds nuw i8, ptr %1134, i64 8
  %1136 = load i64, ptr %1135, align 8, !tbaa !49
  %1137 = getelementptr i8, ptr %1134, i64 16
  %1138 = load i64, ptr %1137, align 8, !tbaa !49
  %1139 = getelementptr inbounds nuw i8, ptr %928, i64 8
  br label %1140

1140:                                             ; preds = %1144, %1133
  %1141 = phi i64 [ %1138, %1133 ], [ %1154, %1144 ]
  %1142 = phi i64 [ %1136, %1133 ], [ %1155, %1144 ]
  %1143 = icmp slt i64 %1142, %1141
  br i1 %1143, label %1144, label %.loopexit.i211

1144:                                             ; preds = %1140
  %1145 = sub i64 %1141, %1142
  %1146 = sdiv i64 %1145, 2
  %1147 = add i64 %1146, %1142
  %1148 = load ptr, ptr %1139, align 8, !tbaa !71
  %1149 = getelementptr inbounds i64, ptr %1148, i64 %1147
  %1150 = load i64, ptr %1149, align 8, !tbaa !49
  %1151 = icmp eq i64 %1150, 0
  %1152 = icmp slt i64 %1150, 0
  %1153 = add i64 %1147, 1
  %1154 = select i1 %1152, i64 %1141, i64 %1147
  %1155 = select i1 %1152, i64 %1153, i64 %1142
  br i1 %1151, label %1156, label %1140, !llvm.loop !93

1156:                                             ; preds = %1144
  %1157 = icmp sgt i64 %1147, -1
  br i1 %1157, label %1158, label %.loopexit.i211

1158:                                             ; preds = %1156
  %1159 = getelementptr inbounds nuw i8, ptr %928, i64 16
  %1160 = load ptr, ptr %1159, align 8, !tbaa !72
  %1161 = mul i64 %1147, %1124
  %1162 = getelementptr inbounds i8, ptr %1160, i64 %1161
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %27, ptr align 1 %1162, i64 %1124, i1 false)
  br label %buchar_sparsematrix_get.exit212

.loopexit.i211:                                   ; preds = %1140, %1156
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %27, i8 0, i64 %1124, i1 false)
  br label %buchar_sparsematrix_get.exit212

buchar_sparsematrix_get.exit212:                  ; preds = %1158, %.loopexit.i211
  %.0..0..0..fca.0.load = load double, ptr %27, align 8
  %.8..8..8..fca.1.gep.sroa_idx = getelementptr inbounds nuw i8, ptr %27, i64 8
  %.8..8..8..fca.1.load = load double, ptr %.8..8..8..fca.1.gep.sroa_idx, align 8
  %1163 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.0..0..0..fca.0.load) #28
  %1164 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.8..8..8..fca.1.load) #28
  %putchar.i213 = tail call i32 @putchar(i32 105)
  %putchar.i214 = tail call i32 @putchar(i32 10)
  %1165 = load ptr, ptr @__bucle.src.5.build, align 8
  %1166 = icmp eq ptr %1165, null
  br i1 %1166, label %bucle_arc_release.exit231, label %do_release.i215

do_release.i215:                                  ; preds = %buchar_sparsematrix_get.exit212
  %hdr.i216 = getelementptr i8, ptr %1165, i64 -16
  %rc.i217 = load i64, ptr %hdr.i216, align 4
  %rc1.i218 = add i64 %rc.i217, -1
  store i64 %rc1.i218, ptr %hdr.i216, align 4
  %1167 = icmp eq i64 %rc1.i218, 0
  br i1 %1167, label %do_free.i219, label %bucle_arc_release.exit231

do_free.i219:                                     ; preds = %do_release.i215
  %tidp.i220 = getelementptr i8, ptr %1165, i64 -8
  %tid.i221 = load i32, ptr %tidp.i220, align 4
  %1168 = add i32 %tid.i221, -1
  %1169 = icmp ult i32 %1168, 63
  br i1 %1169, label %lookup_desc.i223, label %skip_dtor.i222

lookup_desc.i223:                                 ; preds = %do_free.i219
  %idx.i224 = zext nneg i32 %tid.i221 to i64
  %slot.i225 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i224
  %desc.i226 = load ptr, ptr %slot.i225, align 8
  %1170 = icmp eq ptr %desc.i226, null
  br i1 %1170, label %skip_dtor.i222, label %read_dtor.i227

read_dtor.i227:                                   ; preds = %lookup_desc.i223
  %dtorp.i228 = getelementptr inbounds nuw i8, ptr %desc.i226, i64 16
  %dtor.i229 = load ptr, ptr %dtorp.i228, align 8
  %1171 = icmp eq ptr %dtor.i229, null
  br i1 %1171, label %skip_dtor.i222, label %call_dtor.i230

call_dtor.i230:                                   ; preds = %read_dtor.i227
  tail call void %dtor.i229(ptr nonnull %1165)
  br label %skip_dtor.i222

skip_dtor.i222:                                   ; preds = %call_dtor.i230, %read_dtor.i227, %lookup_desc.i223, %do_free.i219
  tail call void @bucle_pool_free(ptr %hdr.i216)
  br label %bucle_arc_release.exit231

bucle_arc_release.exit231:                        ; preds = %buchar_sparsematrix_get.exit212, %do_release.i215, %skip_dtor.i222
  %1172 = load ptr, ptr @__bucle.src.10.build_copy, align 8
  %1173 = icmp eq ptr %1172, null
  br i1 %1173, label %bucle_arc_release.exit248, label %do_release.i232

do_release.i232:                                  ; preds = %bucle_arc_release.exit231
  %hdr.i233 = getelementptr i8, ptr %1172, i64 -16
  %rc.i234 = load i64, ptr %hdr.i233, align 4
  %rc1.i235 = add i64 %rc.i234, -1
  store i64 %rc1.i235, ptr %hdr.i233, align 4
  %1174 = icmp eq i64 %rc1.i235, 0
  br i1 %1174, label %do_free.i236, label %bucle_arc_release.exit248

do_free.i236:                                     ; preds = %do_release.i232
  %tidp.i237 = getelementptr i8, ptr %1172, i64 -8
  %tid.i238 = load i32, ptr %tidp.i237, align 4
  %1175 = add i32 %tid.i238, -1
  %1176 = icmp ult i32 %1175, 63
  br i1 %1176, label %lookup_desc.i240, label %skip_dtor.i239

lookup_desc.i240:                                 ; preds = %do_free.i236
  %idx.i241 = zext nneg i32 %tid.i238 to i64
  %slot.i242 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i241
  %desc.i243 = load ptr, ptr %slot.i242, align 8
  %1177 = icmp eq ptr %desc.i243, null
  br i1 %1177, label %skip_dtor.i239, label %read_dtor.i244

read_dtor.i244:                                   ; preds = %lookup_desc.i240
  %dtorp.i245 = getelementptr inbounds nuw i8, ptr %desc.i243, i64 16
  %dtor.i246 = load ptr, ptr %dtorp.i245, align 8
  %1178 = icmp eq ptr %dtor.i246, null
  br i1 %1178, label %skip_dtor.i239, label %call_dtor.i247

call_dtor.i247:                                   ; preds = %read_dtor.i244
  tail call void %dtor.i246(ptr nonnull %1172)
  br label %skip_dtor.i239

skip_dtor.i239:                                   ; preds = %call_dtor.i247, %read_dtor.i244, %lookup_desc.i240, %do_free.i236
  tail call void @bucle_pool_free(ptr %hdr.i233)
  br label %bucle_arc_release.exit248

bucle_arc_release.exit248:                        ; preds = %bucle_arc_release.exit231, %do_release.i232, %skip_dtor.i239
  %1179 = load ptr, ptr @__bucle.src.12.matrix_value, align 8
  %1180 = icmp eq ptr %1179, null
  br i1 %1180, label %bucle_arc_release.exit265, label %do_release.i249

do_release.i249:                                  ; preds = %bucle_arc_release.exit248
  %hdr.i250 = getelementptr i8, ptr %1179, i64 -16
  %rc.i251 = load i64, ptr %hdr.i250, align 4
  %rc1.i252 = add i64 %rc.i251, -1
  store i64 %rc1.i252, ptr %hdr.i250, align 4
  %1181 = icmp eq i64 %rc1.i252, 0
  br i1 %1181, label %do_free.i253, label %bucle_arc_release.exit265

do_free.i253:                                     ; preds = %do_release.i249
  %tidp.i254 = getelementptr i8, ptr %1179, i64 -8
  %tid.i255 = load i32, ptr %tidp.i254, align 4
  %1182 = add i32 %tid.i255, -1
  %1183 = icmp ult i32 %1182, 63
  br i1 %1183, label %lookup_desc.i257, label %skip_dtor.i256

lookup_desc.i257:                                 ; preds = %do_free.i253
  %idx.i258 = zext nneg i32 %tid.i255 to i64
  %slot.i259 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i258
  %desc.i260 = load ptr, ptr %slot.i259, align 8
  %1184 = icmp eq ptr %desc.i260, null
  br i1 %1184, label %skip_dtor.i256, label %read_dtor.i261

read_dtor.i261:                                   ; preds = %lookup_desc.i257
  %dtorp.i262 = getelementptr inbounds nuw i8, ptr %desc.i260, i64 16
  %dtor.i263 = load ptr, ptr %dtorp.i262, align 8
  %1185 = icmp eq ptr %dtor.i263, null
  br i1 %1185, label %skip_dtor.i256, label %call_dtor.i264

call_dtor.i264:                                   ; preds = %read_dtor.i261
  tail call void %dtor.i263(ptr nonnull %1179)
  br label %skip_dtor.i256

skip_dtor.i256:                                   ; preds = %call_dtor.i264, %read_dtor.i261, %lookup_desc.i257, %do_free.i253
  tail call void @bucle_pool_free(ptr %hdr.i250)
  br label %bucle_arc_release.exit265

bucle_arc_release.exit265:                        ; preds = %bucle_arc_release.exit248, %do_release.i249, %skip_dtor.i256
  %1186 = load ptr, ptr @__bucle.src.6.copied, align 8
  %1187 = icmp eq ptr %1186, null
  br i1 %1187, label %bucle_arc_release.exit282, label %do_release.i266

do_release.i266:                                  ; preds = %bucle_arc_release.exit265
  %hdr.i267 = getelementptr i8, ptr %1186, i64 -16
  %rc.i268 = load i64, ptr %hdr.i267, align 4
  %rc1.i269 = add i64 %rc.i268, -1
  store i64 %rc1.i269, ptr %hdr.i267, align 4
  %1188 = icmp eq i64 %rc1.i269, 0
  br i1 %1188, label %do_free.i270, label %bucle_arc_release.exit282

do_free.i270:                                     ; preds = %do_release.i266
  %tidp.i271 = getelementptr i8, ptr %1186, i64 -8
  %tid.i272 = load i32, ptr %tidp.i271, align 4
  %1189 = add i32 %tid.i272, -1
  %1190 = icmp ult i32 %1189, 63
  br i1 %1190, label %lookup_desc.i274, label %skip_dtor.i273

lookup_desc.i274:                                 ; preds = %do_free.i270
  %idx.i275 = zext nneg i32 %tid.i272 to i64
  %slot.i276 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i275
  %desc.i277 = load ptr, ptr %slot.i276, align 8
  %1191 = icmp eq ptr %desc.i277, null
  br i1 %1191, label %skip_dtor.i273, label %read_dtor.i278

read_dtor.i278:                                   ; preds = %lookup_desc.i274
  %dtorp.i279 = getelementptr inbounds nuw i8, ptr %desc.i277, i64 16
  %dtor.i280 = load ptr, ptr %dtorp.i279, align 8
  %1192 = icmp eq ptr %dtor.i280, null
  br i1 %1192, label %skip_dtor.i273, label %call_dtor.i281

call_dtor.i281:                                   ; preds = %read_dtor.i278
  tail call void %dtor.i280(ptr nonnull %1186)
  br label %skip_dtor.i273

skip_dtor.i273:                                   ; preds = %call_dtor.i281, %read_dtor.i278, %lookup_desc.i274, %do_free.i270
  tail call void @bucle_pool_free(ptr %hdr.i267)
  br label %bucle_arc_release.exit282

bucle_arc_release.exit282:                        ; preds = %bucle_arc_release.exit265, %do_release.i266, %skip_dtor.i273
  %1193 = load ptr, ptr @__bucle.src.12.replacements, align 8
  %1194 = icmp eq ptr %1193, null
  br i1 %1194, label %bucle_arc_release.exit299, label %do_release.i283

do_release.i283:                                  ; preds = %bucle_arc_release.exit282
  %hdr.i284 = getelementptr i8, ptr %1193, i64 -16
  %rc.i285 = load i64, ptr %hdr.i284, align 4
  %rc1.i286 = add i64 %rc.i285, -1
  store i64 %rc1.i286, ptr %hdr.i284, align 4
  %1195 = icmp eq i64 %rc1.i286, 0
  br i1 %1195, label %do_free.i287, label %bucle_arc_release.exit299

do_free.i287:                                     ; preds = %do_release.i283
  %tidp.i288 = getelementptr i8, ptr %1193, i64 -8
  %tid.i289 = load i32, ptr %tidp.i288, align 4
  %1196 = add i32 %tid.i289, -1
  %1197 = icmp ult i32 %1196, 63
  br i1 %1197, label %lookup_desc.i291, label %skip_dtor.i290

lookup_desc.i291:                                 ; preds = %do_free.i287
  %idx.i292 = zext nneg i32 %tid.i289 to i64
  %slot.i293 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i292
  %desc.i294 = load ptr, ptr %slot.i293, align 8
  %1198 = icmp eq ptr %desc.i294, null
  br i1 %1198, label %skip_dtor.i290, label %read_dtor.i295

read_dtor.i295:                                   ; preds = %lookup_desc.i291
  %dtorp.i296 = getelementptr inbounds nuw i8, ptr %desc.i294, i64 16
  %dtor.i297 = load ptr, ptr %dtorp.i296, align 8
  %1199 = icmp eq ptr %dtor.i297, null
  br i1 %1199, label %skip_dtor.i290, label %call_dtor.i298

call_dtor.i298:                                   ; preds = %read_dtor.i295
  tail call void %dtor.i297(ptr nonnull %1193)
  br label %skip_dtor.i290

skip_dtor.i290:                                   ; preds = %call_dtor.i298, %read_dtor.i295, %lookup_desc.i291, %do_free.i287
  tail call void @bucle_pool_free(ptr %hdr.i284)
  br label %bucle_arc_release.exit299

bucle_arc_release.exit299:                        ; preds = %bucle_arc_release.exit282, %do_release.i283, %skip_dtor.i290
  %1200 = load ptr, ptr @__bucle.src.8.integers, align 8
  %1201 = icmp eq ptr %1200, null
  br i1 %1201, label %bucle_arc_release.exit316, label %do_release.i300

do_release.i300:                                  ; preds = %bucle_arc_release.exit299
  %hdr.i301 = getelementptr i8, ptr %1200, i64 -16
  %rc.i302 = load i64, ptr %hdr.i301, align 4
  %rc1.i303 = add i64 %rc.i302, -1
  store i64 %rc1.i303, ptr %hdr.i301, align 4
  %1202 = icmp eq i64 %rc1.i303, 0
  br i1 %1202, label %do_free.i304, label %bucle_arc_release.exit316

do_free.i304:                                     ; preds = %do_release.i300
  %tidp.i305 = getelementptr i8, ptr %1200, i64 -8
  %tid.i306 = load i32, ptr %tidp.i305, align 4
  %1203 = add i32 %tid.i306, -1
  %1204 = icmp ult i32 %1203, 63
  br i1 %1204, label %lookup_desc.i308, label %skip_dtor.i307

lookup_desc.i308:                                 ; preds = %do_free.i304
  %idx.i309 = zext nneg i32 %tid.i306 to i64
  %slot.i310 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i309
  %desc.i311 = load ptr, ptr %slot.i310, align 8
  %1205 = icmp eq ptr %desc.i311, null
  br i1 %1205, label %skip_dtor.i307, label %read_dtor.i312

read_dtor.i312:                                   ; preds = %lookup_desc.i308
  %dtorp.i313 = getelementptr inbounds nuw i8, ptr %desc.i311, i64 16
  %dtor.i314 = load ptr, ptr %dtorp.i313, align 8
  %1206 = icmp eq ptr %dtor.i314, null
  br i1 %1206, label %skip_dtor.i307, label %call_dtor.i315

call_dtor.i315:                                   ; preds = %read_dtor.i312
  tail call void %dtor.i314(ptr nonnull %1200)
  br label %skip_dtor.i307

skip_dtor.i307:                                   ; preds = %call_dtor.i315, %read_dtor.i312, %lookup_desc.i308, %do_free.i304
  tail call void @bucle_pool_free(ptr %hdr.i301)
  br label %bucle_arc_release.exit316

bucle_arc_release.exit316:                        ; preds = %bucle_arc_release.exit299, %do_release.i300, %skip_dtor.i307
  %1207 = load ptr, ptr @__bucle.src.13.from_integers, align 8
  %1208 = icmp eq ptr %1207, null
  br i1 %1208, label %bucle_arc_release.exit333, label %do_release.i317

do_release.i317:                                  ; preds = %bucle_arc_release.exit316
  %hdr.i318 = getelementptr i8, ptr %1207, i64 -16
  %rc.i319 = load i64, ptr %hdr.i318, align 4
  %rc1.i320 = add i64 %rc.i319, -1
  store i64 %rc1.i320, ptr %hdr.i318, align 4
  %1209 = icmp eq i64 %rc1.i320, 0
  br i1 %1209, label %do_free.i321, label %bucle_arc_release.exit333

do_free.i321:                                     ; preds = %do_release.i317
  %tidp.i322 = getelementptr i8, ptr %1207, i64 -8
  %tid.i323 = load i32, ptr %tidp.i322, align 4
  %1210 = add i32 %tid.i323, -1
  %1211 = icmp ult i32 %1210, 63
  br i1 %1211, label %lookup_desc.i325, label %skip_dtor.i324

lookup_desc.i325:                                 ; preds = %do_free.i321
  %idx.i326 = zext nneg i32 %tid.i323 to i64
  %slot.i327 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i326
  %desc.i328 = load ptr, ptr %slot.i327, align 8
  %1212 = icmp eq ptr %desc.i328, null
  br i1 %1212, label %skip_dtor.i324, label %read_dtor.i329

read_dtor.i329:                                   ; preds = %lookup_desc.i325
  %dtorp.i330 = getelementptr inbounds nuw i8, ptr %desc.i328, i64 16
  %dtor.i331 = load ptr, ptr %dtorp.i330, align 8
  %1213 = icmp eq ptr %dtor.i331, null
  br i1 %1213, label %skip_dtor.i324, label %call_dtor.i332

call_dtor.i332:                                   ; preds = %read_dtor.i329
  tail call void %dtor.i331(ptr nonnull %1207)
  br label %skip_dtor.i324

skip_dtor.i324:                                   ; preds = %call_dtor.i332, %read_dtor.i329, %lookup_desc.i325, %do_free.i321
  tail call void @bucle_pool_free(ptr %hdr.i318)
  br label %bucle_arc_release.exit333

bucle_arc_release.exit333:                        ; preds = %bucle_arc_release.exit316, %do_release.i317, %skip_dtor.i324
  %1214 = load ptr, ptr @__bucle.src.5.reals, align 8
  %1215 = icmp eq ptr %1214, null
  br i1 %1215, label %bucle_arc_release.exit350, label %do_release.i334

do_release.i334:                                  ; preds = %bucle_arc_release.exit333
  %hdr.i335 = getelementptr i8, ptr %1214, i64 -16
  %rc.i336 = load i64, ptr %hdr.i335, align 4
  %rc1.i337 = add i64 %rc.i336, -1
  store i64 %rc1.i337, ptr %hdr.i335, align 4
  %1216 = icmp eq i64 %rc1.i337, 0
  br i1 %1216, label %do_free.i338, label %bucle_arc_release.exit350

do_free.i338:                                     ; preds = %do_release.i334
  %tidp.i339 = getelementptr i8, ptr %1214, i64 -8
  %tid.i340 = load i32, ptr %tidp.i339, align 4
  %1217 = add i32 %tid.i340, -1
  %1218 = icmp ult i32 %1217, 63
  br i1 %1218, label %lookup_desc.i342, label %skip_dtor.i341

lookup_desc.i342:                                 ; preds = %do_free.i338
  %idx.i343 = zext nneg i32 %tid.i340 to i64
  %slot.i344 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i343
  %desc.i345 = load ptr, ptr %slot.i344, align 8
  %1219 = icmp eq ptr %desc.i345, null
  br i1 %1219, label %skip_dtor.i341, label %read_dtor.i346

read_dtor.i346:                                   ; preds = %lookup_desc.i342
  %dtorp.i347 = getelementptr inbounds nuw i8, ptr %desc.i345, i64 16
  %dtor.i348 = load ptr, ptr %dtorp.i347, align 8
  %1220 = icmp eq ptr %dtor.i348, null
  br i1 %1220, label %skip_dtor.i341, label %call_dtor.i349

call_dtor.i349:                                   ; preds = %read_dtor.i346
  tail call void %dtor.i348(ptr nonnull %1214)
  br label %skip_dtor.i341

skip_dtor.i341:                                   ; preds = %call_dtor.i349, %read_dtor.i346, %lookup_desc.i342, %do_free.i338
  tail call void @bucle_pool_free(ptr %hdr.i335)
  br label %bucle_arc_release.exit350

bucle_arc_release.exit350:                        ; preds = %bucle_arc_release.exit333, %do_release.i334, %skip_dtor.i341
  %1221 = load ptr, ptr @__bucle.src.10.from_reals, align 8
  %1222 = icmp eq ptr %1221, null
  br i1 %1222, label %bucle_arc_release.exit367, label %do_release.i351

do_release.i351:                                  ; preds = %bucle_arc_release.exit350
  %hdr.i352 = getelementptr i8, ptr %1221, i64 -16
  %rc.i353 = load i64, ptr %hdr.i352, align 4
  %rc1.i354 = add i64 %rc.i353, -1
  store i64 %rc1.i354, ptr %hdr.i352, align 4
  %1223 = icmp eq i64 %rc1.i354, 0
  br i1 %1223, label %do_free.i355, label %bucle_arc_release.exit367

do_free.i355:                                     ; preds = %do_release.i351
  %tidp.i356 = getelementptr i8, ptr %1221, i64 -8
  %tid.i357 = load i32, ptr %tidp.i356, align 4
  %1224 = add i32 %tid.i357, -1
  %1225 = icmp ult i32 %1224, 63
  br i1 %1225, label %lookup_desc.i359, label %skip_dtor.i358

lookup_desc.i359:                                 ; preds = %do_free.i355
  %idx.i360 = zext nneg i32 %tid.i357 to i64
  %slot.i361 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i360
  %desc.i362 = load ptr, ptr %slot.i361, align 8
  %1226 = icmp eq ptr %desc.i362, null
  br i1 %1226, label %skip_dtor.i358, label %read_dtor.i363

read_dtor.i363:                                   ; preds = %lookup_desc.i359
  %dtorp.i364 = getelementptr inbounds nuw i8, ptr %desc.i362, i64 16
  %dtor.i365 = load ptr, ptr %dtorp.i364, align 8
  %1227 = icmp eq ptr %dtor.i365, null
  br i1 %1227, label %skip_dtor.i358, label %call_dtor.i366

call_dtor.i366:                                   ; preds = %read_dtor.i363
  tail call void %dtor.i365(ptr nonnull %1221)
  br label %skip_dtor.i358

skip_dtor.i358:                                   ; preds = %call_dtor.i366, %read_dtor.i363, %lookup_desc.i359, %do_free.i355
  tail call void @bucle_pool_free(ptr %hdr.i352)
  br label %bucle_arc_release.exit367

bucle_arc_release.exit367:                        ; preds = %bucle_arc_release.exit350, %do_release.i351, %skip_dtor.i358
  ret i64 0
}

; Function Attrs: nofree nounwind uwtable
define void @write_newline() local_unnamed_addr #1 {
entry:
  %putchar = tail call i32 @putchar(i32 10)
  ret void
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define ptr @bucle_arc_retain(ptr returned captures(address_is_null, ret: address, provenance) %0) local_unnamed_addr #2 {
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
declare dso_local noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #3

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_i64_noeol(i64 noundef %0) local_unnamed_addr #4 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.135, i64 noundef %0) #28
  ret void
}

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #5

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @buchar_linalg_extent_error(ptr noundef %0, ptr noundef %1, i64 noundef %2, i64 noundef %3) local_unnamed_addr #6 {
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.178, ptr noundef nonnull @.str.2.176) #28
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.178, ptr noundef %0) #28
  %7 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.178, ptr noundef nonnull @.str.17) #28
  %8 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.178, ptr noundef %1) #28
  %9 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.178, ptr noundef nonnull @.str.18) #28
  %10 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.135, i64 noundef %3) #28
  %11 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.178, ptr noundef nonnull @.str.19) #28
  %12 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.135, i64 noundef %2) #28
  %putchar = tail call i32 @putchar(i32 10)
  tail call void @exit(i32 noundef 1) #30
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @buchar_sparse_index_error(i64 noundef %0, i64 noundef %1) local_unnamed_addr #6 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.178, ptr noundef nonnull @.str.30) #28
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.135, i64 noundef %0) #28
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.178, ptr noundef nonnull @.str.31) #28
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.135, i64 noundef %1) #28
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #30
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @buchar_sparse_absent_error(i64 noundef %0, i64 noundef %1) local_unnamed_addr #6 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.178, ptr noundef nonnull @.str.33) #28
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.135, i64 noundef %0) #28
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.178, ptr noundef nonnull @.str.31) #28
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.135, i64 noundef %1) #28
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.190)
  tail call void @exit(i32 noundef 1) #30
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @buchar_sparse_coord_error() local_unnamed_addr #6 {
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.191)
  tail call void @exit(i32 noundef 1) #30
  unreachable
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_complex_noeol(double noundef %0, double noundef %1) local_unnamed_addr #4 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %0) #28
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %1) #28
  %putchar = tail call i32 @putchar(i32 105)
  ret void
}

; Function Attrs: nounwind uwtable
define internal void @buchar_dynarray_arc_destructor(ptr noundef readonly %0) #7 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %3 = load ptr, ptr %2, align 8, !tbaa !95
  %4 = load ptr, ptr %0, align 8, !tbaa !95
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %6 = load i64, ptr %5, align 8, !tbaa !96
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
  %18 = load i64, ptr %17, align 8, !tbaa !96
  %19 = mul i64 %18, %16
  %20 = getelementptr inbounds nuw i8, ptr %17, i64 8
  %21 = load i64, ptr %20, align 8, !tbaa !96
  %22 = mul i64 %19, %21
  %23 = getelementptr inbounds nuw i8, ptr %17, i64 16
  %24 = load i64, ptr %23, align 8, !tbaa !96
  %25 = mul i64 %22, %24
  %26 = getelementptr inbounds nuw i8, ptr %17, i64 24
  %27 = load i64, ptr %26, align 8, !tbaa !96
  %28 = mul i64 %25, %27
  %29 = getelementptr inbounds nuw i8, ptr %17, i64 32
  %30 = load i64, ptr %29, align 8, !tbaa !96
  %31 = mul i64 %28, %30
  %32 = getelementptr inbounds nuw i8, ptr %17, i64 40
  %33 = load i64, ptr %32, align 8, !tbaa !96
  %34 = mul i64 %31, %33
  %35 = getelementptr inbounds nuw i8, ptr %17, i64 48
  %36 = load i64, ptr %35, align 8, !tbaa !96
  %37 = mul i64 %34, %36
  %38 = getelementptr inbounds nuw i8, ptr %17, i64 56
  %39 = load i64, ptr %38, align 8, !tbaa !96
  %40 = mul i64 %37, %39
  %41 = add nuw nsw i64 %15, 8
  %42 = icmp eq i64 %41, %13
  br i1 %42, label %43, label %14, !llvm.loop !146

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
  %54 = load i64, ptr %53, align 8, !tbaa !96
  %55 = mul i64 %54, %51
  %56 = add nuw nsw i64 %50, 1
  %57 = add nuw nsw i64 %52, 1
  %58 = icmp eq i64 %57, %10
  br i1 %58, label %.loopexit, label %49, !llvm.loop !147

.loopexit:                                        ; preds = %49, %43, %1
  %59 = phi i64 [ 1, %1 ], [ %40, %43 ], [ %55, %49 ]
  %60 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %61 = load i64, ptr %60, align 8, !tbaa !96
  %.not.i = icmp ne ptr %3, null
  %62 = icmp sgt i64 %59, 0
  %or.cond.i = and i1 %.not.i, %62
  br i1 %or.cond.i, label %body.i, label %buchar_arc_elems_release_n.exit

body.i:                                           ; preds = %.loopexit, %body.i
  %j1.i = phi i64 [ %64, %body.i ], [ 0, %.loopexit ]
  %63 = mul i64 %j1.i, %61
  %slot.i = getelementptr i8, ptr %4, i64 %63
  tail call void %3(i64 2, ptr %slot.i) #28
  %64 = add nuw nsw i64 %j1.i, 1
  %exitcond.not.i = icmp eq i64 %64, %59
  br i1 %exitcond.not.i, label %buchar_arc_elems_release_n.exit.loopexit, label %body.i

buchar_arc_elems_release_n.exit.loopexit:         ; preds = %body.i
  %.pre = load ptr, ptr %0, align 8, !tbaa !95
  %.pre8 = load i64, ptr %5, align 8, !tbaa !96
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
declare ptr @llvm.ptrmask.p0.i64(ptr, i64) #9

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
  %15 = tail call ptr @calloc(i64 noundef 1, i64 noundef range(i64 273, 0) %14) #29
  %16 = icmp eq ptr %15, null
  br i1 %16, label %common.ret, label %17

17:                                               ; preds = %13
  %18 = getelementptr inbounds nuw i8, ptr %15, i64 8
  store i64 5498700876338124098, ptr %18, align 8, !tbaa !62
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
  %9 = load i64, ptr %8, align 8, !tbaa !49
  %10 = icmp sgt i64 %9, -1
  br i1 %10, label %12, label %.loopexit12

.loopexit12:                                      ; preds = %.preheader15, %.preheader
  %11 = phi i64 [ %9, %.preheader ], [ %28, %.preheader15 ]
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.46, i64 noundef %11) #28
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.46) #28
  unreachable

20:                                               ; preds = %.loopexit13
  %21 = extractvalue { i64, i1 } %17, 0
  %22 = add nuw nsw i64 %14, 1
  %23 = icmp eq i64 %22, %0
  br i1 %23, label %5, label %.preheader15, !llvm.loop !148

.preheader15:                                     ; preds = %3, %20
  %24 = phi i64 [ %21, %20 ], [ 1, %3 ]
  %25 = phi i64 [ %22, %20 ], [ 0, %3 ]
  %26 = phi i32 [ %15, %20 ], [ 0, %3 ]
  %27 = getelementptr inbounds nuw i64, ptr %2, i64 %25
  %28 = load i64, ptr %27, align 8, !tbaa !49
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
  br i1 %.not.not.not, label %.loopexit14, label %.preheader, !llvm.loop !149

36:                                               ; preds = %5
  %37 = icmp slt i64 %21, 0
  br i1 %37, label %38, label %.loopexit14

38:                                               ; preds = %36
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.46, i64 noundef %21) #28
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
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.46, i64 noundef %39) #28
  unreachable

45:                                               ; preds = %.loopexit14, %41
  %46 = mul i64 %39, %1
  %47 = tail call i64 @llvm.umax.i64(i64 %46, i64 1)
  %48 = shl i64 %0, 3
  %49 = sub i64 9223372036854775736, %48
  %50 = icmp ugt i64 %47, %49
  br i1 %50, label %51, label %52

51:                                               ; preds = %45
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.46, i64 noundef %39) #28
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
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.46, i64 noundef range(i64 1, 0) %47) #28
  unreachable

63:                                               ; preds = %59
  %64 = add i64 %48, 71
  %65 = add i64 %64, %47
  %66 = icmp slt i64 %65, 0
  br i1 %66, label %67, label %68

67:                                               ; preds = %63
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.46, i64 noundef %65) #28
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
  %82 = tail call ptr @calloc(i64 noundef 1, i64 noundef range(i64 273, 0) %81) #29
  %83 = icmp eq ptr %82, null
  br i1 %83, label %bucle_arc_alloc_zeroed.exit.thread.i, label %84

84:                                               ; preds = %80
  %85 = getelementptr inbounds nuw i8, ptr %82, i64 8
  store i64 5498700876338124098, ptr %85, align 8, !tbaa !62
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.46) #28
  unreachable

dynarray_alloc.exit:                              ; preds = %bucle_arc_alloc_zeroed.exit.i
  %90 = getelementptr i8, ptr %87, i64 24
  store i64 %0, ptr %90, align 8, !tbaa !96
  %91 = getelementptr i8, ptr %87, i64 40
  store i64 %1, ptr %91, align 8, !tbaa !96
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
  %101 = load <2 x i64>, ptr %99, align 8, !tbaa !49
  %102 = load <2 x i64>, ptr %100, align 8, !tbaa !49
  %103 = getelementptr inbounds nuw i64, ptr %93, i64 %98
  %104 = getelementptr inbounds nuw i8, ptr %103, i64 16
  store <2 x i64> %101, ptr %103, align 8, !tbaa !96
  store <2 x i64> %102, ptr %104, align 8, !tbaa !96
  %105 = add nuw nsw i64 %98, 4
  %106 = icmp eq i64 %105, %96
  br i1 %106, label %107, label %97, !llvm.loop !151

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
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 8 %scevgep, ptr align 8 %scevgep78, i64 %112, i1 false), !tbaa !153
  %.pre = load i64, ptr %90, align 8, !tbaa !96
  %.pre79 = shl i64 %.pre, 3
  br label %.loopexit

.loopexit:                                        ; preds = %.loopexit.loopexit, %107, %dynarray_alloc.exit
  %.pre-phi = phi i64 [ %.pre79, %.loopexit.loopexit ], [ %48, %107 ], [ %48, %dynarray_alloc.exit ]
  %113 = getelementptr i8, ptr %payload.i.i, i64 %.pre-phi
  %114 = getelementptr i8, ptr %113, i64 71
  %115 = tail call align 32 ptr @llvm.ptrmask.p0.i64(ptr readonly %114, i64 -32)
  store ptr %115, ptr %payload.i.i, align 8, !tbaa !95
  %116 = getelementptr i8, ptr %87, i64 32
  store i64 %39, ptr %116, align 8, !tbaa !96
  ret ptr %payload.i.i
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare { i64, i1 } @llvm.smul.with.overflow.i64(i64, i64) #9

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare { i64, i1 } @llvm.umul.with.overflow.i64(i64, i64) #9

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umax.i64(i64, i64) #9

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @buchar_dynarray_dimension(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #13 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %4 = getelementptr inbounds i64, ptr %3, i64 %1
  %5 = load i64, ptr %4, align 8, !tbaa !96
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

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @calloc(i64 noundef, i64 noundef) local_unnamed_addr #18

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local ptr @buchar_dynarray_flat_addr(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #13 {
  %3 = load ptr, ptr %0, align 8, !tbaa !95
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %5 = load i64, ptr %4, align 8, !tbaa !96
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
define internal void @buchar_sparsearray_arc_destructor(ptr noundef readonly captures(none) %0) #19 {
  %2 = load ptr, ptr %0, align 8, !tbaa !53
  tail call void @bucle_pool_free(ptr noundef %2)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load ptr, ptr %3, align 8, !tbaa !65
  tail call void @bucle_pool_free(ptr noundef %4)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %6 = load ptr, ptr %5, align 8, !tbaa !44
  tail call void @bucle_pool_free(ptr noundef %6)
  ret void
}

; Function Attrs: mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define internal void @buchar_sparsematrix_arc_destructor(ptr noundef readonly captures(none) %0) #19 {
  %2 = load ptr, ptr %0, align 8, !tbaa !54
  tail call void @bucle_pool_free(ptr noundef %2)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load ptr, ptr %3, align 8, !tbaa !71
  tail call void @bucle_pool_free(ptr noundef %4)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %6 = load ptr, ptr %5, align 8, !tbaa !72
  tail call void @bucle_pool_free(ptr noundef %6)
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local nonnull ptr @buchar_sparsearray_new(i64 noundef %0, i64 noundef %1) local_unnamed_addr #11 {
  %3 = load i32, ptr @kBucharSparseArrayTypeId, align 4, !tbaa !31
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
  store i32 %count.i4.pre, ptr @kBucharSparseArrayTypeId, align 4, !tbaa !31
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.78) #28
  unreachable

19:                                               ; preds = %bucle_arc_alloc.exit
  %20 = icmp slt i64 %0, 0
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %payload.i, i8 0, i64 16, i1 false)
  br i1 %20, label %21, label %22

21:                                               ; preds = %19
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.78, i64 noundef %0) #28
  unreachable

22:                                               ; preds = %19
  %23 = icmp samesign ugt i64 %0, 2305843009213693951
  br i1 %23, label %24, label %25

24:                                               ; preds = %22
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.78, i64 noundef %0) #28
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
  %37 = tail call ptr @calloc(i64 noundef 1, i64 noundef range(i64 273, 0) %36) #29
  %38 = icmp eq ptr %37, null
  br i1 %38, label %42, label %39

39:                                               ; preds = %35
  %40 = getelementptr inbounds nuw i8, ptr %37, i64 8
  store i64 5498700876338124098, ptr %40, align 8, !tbaa !62
  %41 = getelementptr inbounds nuw i8, ptr %37, i64 16
  br label %bucle_pool_calloc.exit

42:                                               ; preds = %33, %29, %35
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.78) #28
  unreachable

bucle_pool_calloc.exit:                           ; preds = %39, %32
  %43 = phi ptr [ %41, %39 ], [ %30, %32 ]
  %44 = getelementptr i8, ptr %hdr.i, i64 32
  store ptr %43, ptr %44, align 8, !tbaa !44
  %45 = getelementptr i8, ptr %hdr.i, i64 40
  store i64 %0, ptr %45, align 8, !tbaa !154
  %46 = getelementptr i8, ptr %hdr.i, i64 48
  %47 = getelementptr i8, ptr %hdr.i, i64 64
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %46, i8 0, i64 16, i1 false)
  store i64 %1, ptr %47, align 8, !tbaa !155
  ret ptr %payload.i
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_sparsearray_set_extent(ptr noundef readonly captures(none) %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #4 {
  %4 = icmp slt i64 %2, 0
  br i1 %4, label %5, label %6

5:                                                ; preds = %3
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.78, i64 noundef %2) #28
  unreachable

6:                                                ; preds = %3
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %8 = load ptr, ptr %7, align 8, !tbaa !44
  %9 = getelementptr inbounds i64, ptr %8, i64 %1
  store i64 %2, ptr %9, align 8, !tbaa !49
  ret void
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @buchar_sparsearray_nnz(ptr noundef readonly captures(none) %0) local_unnamed_addr #13 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %3 = load i64, ptr %2, align 8, !tbaa !50
  ret i64 %3
}

; Function Attrs: nounwind uwtable
define dso_local void @buchar_sparsearray_add(ptr noundef captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #20 {
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %5 = load i64, ptr %4, align 8, !tbaa !154
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %7 = load i64, ptr %6, align 8, !tbaa !50
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %9 = load i64, ptr %8, align 8, !tbaa !155
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %11 = load i64, ptr %10, align 8, !tbaa !156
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
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.1.79, i64 noundef %18) #28
  unreachable

21:                                               ; preds = %13
  %22 = icmp samesign ugt i64 %18, 2305843009213693951
  br i1 %22, label %23, label %24

23:                                               ; preds = %21
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.1.79, i64 noundef %18) #28
  unreachable

24:                                               ; preds = %21
  %25 = shl nuw i64 %18, 3
  %26 = tail call i64 @llvm.umax.i64(i64 %25, i64 1)
  %27 = tail call ptr @bucle_pool_realloc(ptr noundef %17, i64 noundef %26) #31
  %28 = icmp eq ptr %27, null
  br i1 %28, label %29, label %30

29:                                               ; preds = %24
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.1.79) #28
  unreachable

30:                                               ; preds = %24
  store ptr %27, ptr %0, align 8, !tbaa !53
  %31 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %32 = load ptr, ptr %31, align 8, !tbaa !65
  %33 = icmp slt i64 %16, 0
  br i1 %33, label %34, label %35

34:                                               ; preds = %30
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.1.79, i64 noundef %16) #28
  unreachable

35:                                               ; preds = %30
  %36 = icmp eq i64 %9, 0
  br i1 %36, label %41, label %37

37:                                               ; preds = %35
  %38 = tail call { i64, i1 } @llvm.umul.with.overflow.i64(i64 %9, i64 %16)
  %39 = extractvalue { i64, i1 } %38, 1
  br i1 %39, label %40, label %41

40:                                               ; preds = %37
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.1.79, i64 noundef %16) #28
  unreachable

41:                                               ; preds = %35, %37
  %42 = mul i64 %16, %9
  %43 = tail call i64 @llvm.umax.i64(i64 %42, i64 1)
  %44 = tail call ptr @bucle_pool_realloc(ptr noundef %32, i64 noundef %43) #31
  %45 = icmp eq ptr %44, null
  br i1 %45, label %46, label %47

46:                                               ; preds = %41
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.1.79) #28
  unreachable

47:                                               ; preds = %41
  store ptr %44, ptr %31, align 8, !tbaa !65
  store i64 %16, ptr %10, align 8, !tbaa !156
  br label %48

48:                                               ; preds = %47, %3
  %49 = load ptr, ptr %0, align 8, !tbaa !53
  %50 = mul i64 %7, %5
  %51 = getelementptr inbounds i64, ptr %49, i64 %50
  %52 = shl i64 %5, 3
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %51, ptr align 1 %1, i64 %52, i1 false)
  %53 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %54 = load ptr, ptr %53, align 8, !tbaa !65
  %55 = mul i64 %9, %7
  %56 = getelementptr inbounds i8, ptr %54, i64 %55
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %56, ptr align 1 %2, i64 %9, i1 false)
  %57 = add i64 %7, 1
  store i64 %57, ptr %6, align 8, !tbaa !50
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local nonnull ptr @buchar_sparsearray_clone(ptr noundef readonly captures(none) %0) local_unnamed_addr #4 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %3 = load i64, ptr %2, align 8, !tbaa !154
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %5 = load i64, ptr %4, align 8, !tbaa !50
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %7 = load i64, ptr %6, align 8, !tbaa !155
  %8 = tail call ptr @buchar_sparsearray_new(i64 noundef %3, i64 noundef %7)
  %9 = getelementptr inbounds nuw i8, ptr %8, i64 16
  %10 = load ptr, ptr %9, align 8, !tbaa !44
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %12 = load ptr, ptr %11, align 8, !tbaa !44
  %13 = shl i64 %3, 3
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %10, ptr align 1 %12, i64 %13, i1 false)
  %14 = load ptr, ptr %0, align 8, !tbaa !53
  %15 = mul i64 %13, %5
  %16 = icmp eq i64 %15, 0
  br i1 %16, label %25, label %17

17:                                               ; preds = %1
  %18 = icmp slt i64 %15, 0
  br i1 %18, label %19, label %20

19:                                               ; preds = %17
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.7.85, i64 noundef range(i64 1, 0) %15) #28
  unreachable

20:                                               ; preds = %17
  %21 = tail call ptr @bucle_pool_malloc(i64 noundef range(i64 1, 0) %15) #32
  %22 = icmp eq ptr %21, null
  br i1 %22, label %23, label %24

23:                                               ; preds = %20
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.7.85) #28
  unreachable

24:                                               ; preds = %20
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %21, ptr readonly align 1 %14, i64 %15, i1 false)
  br label %25

25:                                               ; preds = %1, %24
  %26 = phi ptr [ %21, %24 ], [ null, %1 ]
  store ptr %26, ptr %8, align 8, !tbaa !53
  %27 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %28 = load ptr, ptr %27, align 8, !tbaa !65
  %29 = mul i64 %7, %5
  %30 = icmp eq i64 %29, 0
  br i1 %30, label %39, label %31

31:                                               ; preds = %25
  %32 = icmp slt i64 %29, 0
  br i1 %32, label %33, label %34

33:                                               ; preds = %31
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.7.85, i64 noundef range(i64 1, 0) %29) #28
  unreachable

34:                                               ; preds = %31
  %35 = tail call ptr @bucle_pool_malloc(i64 noundef range(i64 1, 0) %29) #32
  %36 = icmp eq ptr %35, null
  br i1 %36, label %37, label %38

37:                                               ; preds = %34
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.7.85) #28
  unreachable

38:                                               ; preds = %34
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %35, ptr readonly align 1 %28, i64 %29, i1 false)
  br label %39

39:                                               ; preds = %25, %38
  %40 = phi ptr [ %35, %38 ], [ null, %25 ]
  %41 = getelementptr inbounds nuw i8, ptr %8, i64 8
  store ptr %40, ptr %41, align 8, !tbaa !65
  %42 = getelementptr inbounds nuw i8, ptr %8, i64 32
  store i64 %5, ptr %42, align 8, !tbaa !50
  %43 = getelementptr inbounds nuw i8, ptr %8, i64 40
  store i64 %5, ptr %43, align 8, !tbaa !156
  ret ptr %8
}

; Function Attrs: nofree nounwind uwtable
define internal fastcc nonnull ptr @buchar_sparsematrix_new(i64 noundef %0, i64 noundef %1, i64 noundef %2) unnamed_addr #11 {
  %4 = icmp ugt i64 %0, 9223372036854775806
  br i1 %4, label %5, label %6

5:                                                ; preds = %3
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.80, i64 noundef %0) #28
  unreachable

6:                                                ; preds = %3
  %7 = icmp slt i64 %1, 0
  br i1 %7, label %8, label %9

8:                                                ; preds = %6
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.80, i64 noundef %1) #28
  unreachable

9:                                                ; preds = %6
  %10 = load i32, ptr @kBucharSparseMatrixTypeId, align 4, !tbaa !31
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
  store i32 %count.i8.pre, ptr @kBucharSparseMatrixTypeId, align 4, !tbaa !31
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.80) #28
  unreachable

26:                                               ; preds = %bucle_arc_alloc.exit
  %27 = add nuw nsw i64 %0, 1
  %28 = icmp samesign ugt i64 %0, 2305843009213693950
  br i1 %28, label %29, label %30

29:                                               ; preds = %26
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.80, i64 noundef %27) #28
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
  %41 = tail call ptr @calloc(i64 noundef 1, i64 noundef range(i64 273, 0) %40) #29
  %42 = icmp eq ptr %41, null
  br i1 %42, label %46, label %43

43:                                               ; preds = %39
  %44 = getelementptr inbounds nuw i8, ptr %41, i64 8
  store i64 5498700876338124098, ptr %44, align 8, !tbaa !62
  %45 = getelementptr inbounds nuw i8, ptr %41, i64 16
  br label %bucle_pool_calloc.exit

46:                                               ; preds = %37, %33, %39
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.80) #28
  unreachable

bucle_pool_calloc.exit:                           ; preds = %43, %36
  %47 = phi ptr [ %45, %43 ], [ %34, %36 ]
  store ptr %47, ptr %payload.i, align 8, !tbaa !54
  %48 = getelementptr i8, ptr %hdr.i, i64 24
  %49 = getelementptr i8, ptr %hdr.i, i64 40
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %48, i8 0, i64 16, i1 false)
  store i64 %0, ptr %49, align 8, !tbaa !91
  %50 = getelementptr i8, ptr %hdr.i, i64 48
  store i64 %1, ptr %50, align 8, !tbaa !92
  %51 = getelementptr i8, ptr %hdr.i, i64 56
  store i64 0, ptr %51, align 8, !tbaa !51
  %52 = getelementptr i8, ptr %hdr.i, i64 64
  store i64 %2, ptr %52, align 8, !tbaa !90
  ret ptr %payload.i
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @buchar_sparsematrix_nnz(ptr noundef readonly captures(none) %0) local_unnamed_addr #13 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %3 = load i64, ptr %2, align 8, !tbaa !51
  ret i64 %3
}

; Function Attrs: nofree nounwind uwtable
define dso_local noundef nonnull ptr @buchar_sparsematrix_clone(ptr noundef readonly captures(none) %0) local_unnamed_addr #4 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %3 = load i64, ptr %2, align 8, !tbaa !91
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %5 = load i64, ptr %4, align 8, !tbaa !51
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %7 = load i64, ptr %6, align 8, !tbaa !90
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %9 = load i64, ptr %8, align 8, !tbaa !92
  %10 = tail call fastcc ptr @buchar_sparsematrix_new(i64 noundef %3, i64 noundef %9, i64 noundef %7)
  %11 = load ptr, ptr %10, align 8, !tbaa !54
  %12 = load ptr, ptr %0, align 8, !tbaa !54
  %13 = shl i64 %3, 3
  %14 = add i64 %13, 8
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %11, ptr align 1 %12, i64 %14, i1 false)
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %16 = load ptr, ptr %15, align 8, !tbaa !71
  %17 = shl i64 %5, 3
  %18 = icmp eq i64 %17, 0
  br i1 %18, label %27, label %19

19:                                               ; preds = %1
  %20 = icmp slt i64 %17, 0
  br i1 %20, label %21, label %22

21:                                               ; preds = %19
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.7.85, i64 noundef range(i64 1, 0) %17) #28
  unreachable

22:                                               ; preds = %19
  %23 = tail call ptr @bucle_pool_malloc(i64 noundef range(i64 1, 0) %17) #32
  %24 = icmp eq ptr %23, null
  br i1 %24, label %25, label %26

25:                                               ; preds = %22
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.7.85) #28
  unreachable

26:                                               ; preds = %22
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %23, ptr readonly align 1 %16, i64 %17, i1 false)
  br label %27

27:                                               ; preds = %1, %26
  %28 = phi ptr [ %23, %26 ], [ null, %1 ]
  %29 = getelementptr inbounds nuw i8, ptr %10, i64 8
  store ptr %28, ptr %29, align 8, !tbaa !71
  %30 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %31 = load ptr, ptr %30, align 8, !tbaa !72
  %32 = mul i64 %7, %5
  %33 = icmp eq i64 %32, 0
  br i1 %33, label %42, label %34

34:                                               ; preds = %27
  %35 = icmp slt i64 %32, 0
  br i1 %35, label %36, label %37

36:                                               ; preds = %34
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.7.85, i64 noundef range(i64 1, 0) %32) #28
  unreachable

37:                                               ; preds = %34
  %38 = tail call ptr @bucle_pool_malloc(i64 noundef range(i64 1, 0) %32) #32
  %39 = icmp eq ptr %38, null
  br i1 %39, label %40, label %41

40:                                               ; preds = %37
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.7.85) #28
  unreachable

41:                                               ; preds = %37
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %38, ptr readonly align 1 %31, i64 %32, i1 false)
  br label %42

42:                                               ; preds = %27, %41
  %43 = phi ptr [ %38, %41 ], [ null, %27 ]
  %44 = getelementptr inbounds nuw i8, ptr %10, i64 16
  store ptr %43, ptr %44, align 8, !tbaa !72
  %45 = getelementptr inbounds nuw i8, ptr %10, i64 40
  store i64 %5, ptr %45, align 8, !tbaa !51
  ret ptr %10
}

; Function Attrs: nounwind uwtable
define dso_local nonnull ptr @buchar_sparsematrix_finalize(ptr noundef readonly captures(none) %0, i64 noundef %1, i64 noundef %2, i64 noundef %3, i64 noundef %4) local_unnamed_addr #20 {
  %6 = and i64 %3, 255
  %7 = lshr i64 %3, 8
  %8 = and i64 %7, 255
  %9 = and i64 %4, 255
  %10 = lshr i64 %4, 8
  %11 = and i64 %10, 255
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %13 = load i64, ptr %12, align 8, !tbaa !50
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
  %22 = load i64, ptr %18, align 8, !tbaa !49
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
  %30 = load i64, ptr %29, align 8, !tbaa !49
  %31 = icmp sgt i64 %30, -1
  br i1 %31, label %32, label %40

32:                                               ; preds = %.preheader35
  %33 = getelementptr i8, ptr %29, i64 8
  %34 = load i64, ptr %33, align 8, !tbaa !49
  %35 = icmp slt i64 %30, %1
  %36 = icmp sgt i64 %34, -1
  %37 = icmp slt i64 %34, %2
  %38 = and i1 %36, %37
  %39 = select i1 %35, i1 %38, i1 false
  br i1 %39, label %41, label %40

40:                                               ; preds = %32, %.preheader35
  tail call void @buchar_sparse_coord_error() #28
  unreachable

41:                                               ; preds = %32
  %42 = getelementptr i64, ptr %18, i64 %30
  %43 = getelementptr i8, ptr %42, i64 8
  %44 = load i64, ptr %43, align 8, !tbaa !49
  %45 = add i64 %44, 1
  store i64 %45, ptr %43, align 8, !tbaa !49
  %46 = add nuw nsw i64 %27, 1
  %47 = icmp eq i64 %46, %13
  br i1 %47, label %.thread, label %.preheader35, !llvm.loop !157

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
  %60 = load i64, ptr %59, align 8, !tbaa !49
  %61 = add i64 %60, %55
  store i64 %61, ptr %59, align 8, !tbaa !49
  %62 = add nuw nsw i64 %57, 1
  %63 = icmp eq i64 %62, %23
  br i1 %63, label %.loopexit34, label %54, !llvm.loop !158

.loopexit34:                                      ; preds = %54, %48
  %64 = icmp slt i64 %13, 0
  br i1 %64, label %.thread29, label %65

.thread29:                                        ; preds = %20, %.loopexit34
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.80, i64 noundef %13) #28
  unreachable

65:                                               ; preds = %.loopexit34
  %66 = icmp samesign ugt i64 %13, 2305843009213693951
  br i1 %66, label %67, label %68

67:                                               ; preds = %65
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.80, i64 noundef %13) #28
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
  %79 = tail call ptr @calloc(i64 noundef 1, i64 noundef range(i64 273, 0) %78) #29
  %80 = icmp eq ptr %79, null
  br i1 %80, label %84, label %81

81:                                               ; preds = %77
  %82 = getelementptr inbounds nuw i8, ptr %79, i64 8
  store i64 5498700876338124098, ptr %82, align 8, !tbaa !62
  %83 = getelementptr inbounds nuw i8, ptr %79, i64 16
  br label %bucle_pool_calloc.exit

84:                                               ; preds = %75, %71, %77
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.80) #28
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
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.80, i64 noundef %13) #28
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
  %106 = tail call ptr @calloc(i64 noundef 1, i64 noundef range(i64 273, 0) %105) #29
  %107 = icmp eq ptr %106, null
  br i1 %107, label %111, label %108

108:                                              ; preds = %104
  %109 = getelementptr inbounds nuw i8, ptr %106, i64 8
  store i64 5498700876338124098, ptr %109, align 8, !tbaa !62
  %110 = getelementptr inbounds nuw i8, ptr %106, i64 16
  br label %bucle_pool_calloc.exit26

111:                                              ; preds = %91, %102, %98, %104
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.80) #28
  unreachable

bucle_pool_calloc.exit26:                         ; preds = %108, %101
  %112 = phi ptr [ %110, %108 ], [ %99, %101 ]
  %113 = add nuw i64 %1, 1
  %114 = icmp slt i64 %113, 0
  br i1 %114, label %115, label %116

115:                                              ; preds = %bucle_pool_calloc.exit26
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.80, i64 noundef %113) #28
  unreachable

116:                                              ; preds = %bucle_pool_calloc.exit26
  %117 = icmp samesign ugt i64 %1, 2305843009213693950
  br i1 %117, label %118, label %119

118:                                              ; preds = %116
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.80, i64 noundef %113) #28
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
  %130 = tail call ptr @calloc(i64 noundef 1, i64 noundef range(i64 273, 0) %129) #29
  %131 = icmp eq ptr %130, null
  br i1 %131, label %135, label %132

132:                                              ; preds = %128
  %133 = getelementptr inbounds nuw i8, ptr %130, i64 8
  store i64 5498700876338124098, ptr %133, align 8, !tbaa !62
  %134 = getelementptr inbounds nuw i8, ptr %130, i64 16
  br label %136

135:                                              ; preds = %126, %122, %128
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.80) #28
  unreachable

136:                                              ; preds = %125, %132
  %137 = phi ptr [ %134, %132 ], [ %123, %125 ]
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(1) %137, ptr noundef nonnull align 1 dereferenceable(1) %18, i64 %120, i1 false)
  %138 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %139 = load ptr, ptr %138, align 8, !tbaa !65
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
  %153 = load i64, ptr %152, align 8, !tbaa !49
  %154 = add i64 %153, %149
  store i64 %154, ptr %152, align 8, !tbaa !49
  %155 = getelementptr inbounds nuw i8, ptr %151, i64 16
  %156 = load i64, ptr %155, align 8, !tbaa !49
  %157 = add i64 %156, %154
  store i64 %157, ptr %155, align 8, !tbaa !49
  %158 = getelementptr inbounds nuw i8, ptr %151, i64 24
  %159 = load i64, ptr %158, align 8, !tbaa !49
  %160 = add i64 %159, %157
  store i64 %160, ptr %158, align 8, !tbaa !49
  %161 = add nuw nsw i64 %150, 4
  %162 = getelementptr inbounds nuw i64, ptr %18, i64 %161
  %163 = load i64, ptr %162, align 8, !tbaa !49
  %164 = add i64 %163, %160
  store i64 %164, ptr %162, align 8, !tbaa !49
  %165 = icmp eq i64 %161, %26
  br i1 %165, label %48, label %148, !llvm.loop !159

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
  %175 = tail call ptr @calloc(i64 noundef 1, i64 noundef range(i64 273, 0) %174) #29
  %176 = icmp eq ptr %175, null
  br i1 %176, label %180, label %177

177:                                              ; preds = %173
  %178 = getelementptr inbounds nuw i8, ptr %175, i64 8
  store i64 5498700876338124098, ptr %178, align 8, !tbaa !62
  %179 = getelementptr inbounds nuw i8, ptr %175, i64 16
  br label %bucle_pool_calloc.exit28

180:                                              ; preds = %171, %167, %173
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.80) #28
  unreachable

bucle_pool_calloc.exit28:                         ; preds = %170, %177
  %181 = phi ptr [ %179, %177 ], [ %168, %170 ]
  %182 = and i64 %4, 65536
  %183 = icmp eq i64 %182, 0
  %.pre = load i64, ptr %18, align 8, !tbaa !49
  br label %266

184:                                              ; preds = %136, %256
  %185 = phi i64 [ 0, %136 ], [ %257, %256 ]
  %186 = shl i64 %185, 4
  %187 = getelementptr inbounds i8, ptr %17, i64 %186
  %188 = load i64, ptr %187, align 8, !tbaa !49
  %189 = getelementptr inbounds i64, ptr %137, i64 %188
  %190 = load i64, ptr %189, align 8, !tbaa !49
  %191 = add i64 %190, 1
  store i64 %191, ptr %189, align 8, !tbaa !49
  %192 = getelementptr i8, ptr %187, i64 8
  %193 = load i64, ptr %192, align 8, !tbaa !49
  %194 = getelementptr inbounds i64, ptr %85, i64 %190
  store i64 %193, ptr %194, align 8, !tbaa !49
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
  %199 = load i8, ptr %196, align 1, !noalias !160
  %200 = zext i8 %199 to i64
  br label %209

201:                                              ; preds = %197
  %202 = load i16, ptr %196, align 1, !noalias !160
  %203 = zext i16 %202 to i64
  br label %209

204:                                              ; preds = %197
  %205 = load i32, ptr %196, align 1, !noalias !160
  %206 = zext i32 %205 to i64
  br label %209

207:                                              ; preds = %197
  %208 = load i64, ptr %196, align 1, !noalias !160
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
  %218 = load double, ptr %196, align 1, !noalias !160
  br i1 %141, label %219, label %231

219:                                              ; preds = %217
  %220 = getelementptr inbounds nuw i8, ptr %196, i64 8
  %221 = load double, ptr %220, align 1, !noalias !160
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
  br i1 %258, label %166, label %184, !llvm.loop !163

.loopexit30:                                      ; preds = %547, %.loopexit32
  %259 = phi i64 [ %269, %.loopexit32 ], [ %548, %547 ]
  %260 = icmp eq i64 %270, %1
  br i1 %260, label %261, label %266, !llvm.loop !164

261:                                              ; preds = %.loopexit30
  %262 = getelementptr inbounds nuw i64, ptr %181, i64 %1
  store i64 %259, ptr %262, align 8, !tbaa !49
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(1) %18, ptr noundef nonnull align 1 dereferenceable(1) %181, i64 %120, i1 false)
  tail call void @bucle_pool_free(ptr noundef %181)
  tail call void @bucle_pool_free(ptr noundef %137)
  %263 = getelementptr inbounds nuw i8, ptr %14, i64 8
  store ptr %85, ptr %263, align 8, !tbaa !71
  %264 = getelementptr inbounds nuw i8, ptr %14, i64 16
  store ptr %112, ptr %264, align 8, !tbaa !72
  %265 = getelementptr inbounds nuw i8, ptr %14, i64 40
  store i64 %259, ptr %265, align 8, !tbaa !51
  br label %551

266:                                              ; preds = %bucle_pool_calloc.exit28, %.loopexit30
  %267 = phi i64 [ %.pre, %bucle_pool_calloc.exit28 ], [ %272, %.loopexit30 ]
  %268 = phi i64 [ 0, %bucle_pool_calloc.exit28 ], [ %270, %.loopexit30 ]
  %269 = phi i64 [ 0, %bucle_pool_calloc.exit28 ], [ %259, %.loopexit30 ]
  %270 = add nuw nsw i64 %268, 1
  %271 = getelementptr inbounds nuw i64, ptr %18, i64 %270
  %272 = load i64, ptr %271, align 8, !tbaa !49
  %273 = getelementptr inbounds nuw i64, ptr %181, i64 %268
  store i64 %269, ptr %273, align 8, !tbaa !49
  %274 = icmp slt i64 %267, %272
  br i1 %274, label %.preheader33, label %.loopexit32

.preheader33:                                     ; preds = %266, %.loopexit
  %275 = phi i64 [ %360, %.loopexit ], [ %267, %266 ]
  %276 = icmp sgt i64 %275, %267
  br i1 %276, label %277, label %.loopexit

277:                                              ; preds = %.preheader33
  %278 = getelementptr inbounds i64, ptr %85, i64 %275
  %279 = load i64, ptr %278, align 8, !tbaa !49
  br label %280

280:                                              ; preds = %277, %358
  %281 = phi i64 [ %282, %358 ], [ %275, %277 ]
  %282 = add nsw i64 %281, -1
  %283 = getelementptr inbounds i64, ptr %85, i64 %282
  %284 = load i64, ptr %283, align 8, !tbaa !49
  %285 = icmp slt i64 %279, %284
  br i1 %285, label %286, label %.loopexit

286:                                              ; preds = %280
  %287 = getelementptr inbounds i64, ptr %85, i64 %281
  store i64 %284, ptr %287, align 8, !tbaa !49
  store i64 %279, ptr %283, align 8, !tbaa !49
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
  %292 = load i8, ptr %289, align 1, !noalias !165
  %293 = zext i8 %292 to i64
  br label %302

294:                                              ; preds = %290
  %295 = load i16, ptr %289, align 1, !noalias !165
  %296 = zext i16 %295 to i64
  br label %302

297:                                              ; preds = %290
  %298 = load i32, ptr %289, align 1, !noalias !165
  %299 = zext i32 %298 to i64
  br label %302

300:                                              ; preds = %290
  %301 = load i64, ptr %289, align 1, !noalias !165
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
  %311 = load i64, ptr %289, align 1, !noalias !165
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
  %317 = load i8, ptr %315, align 1, !noalias !168
  %318 = zext i8 %317 to i64
  br label %327

319:                                              ; preds = %312
  %320 = load i16, ptr %315, align 1, !noalias !168
  %321 = zext i16 %320 to i64
  br label %327

322:                                              ; preds = %312
  %323 = load i32, ptr %315, align 1, !noalias !168
  %324 = zext i32 %323 to i64
  br label %327

325:                                              ; preds = %312
  %326 = load i64, ptr %315, align 1, !noalias !168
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
  %350 = load i64, ptr %349, align 1, !noalias !168
  store i64 %350, ptr %289, align 1
  store i64 %311, ptr %349, align 1
  br label %358

351:                                              ; preds = %310
  %352 = getelementptr inbounds nuw i8, ptr %289, i64 8
  %353 = load i64, ptr %352, align 1, !noalias !165
  %354 = mul i64 %282, %11
  %355 = getelementptr inbounds i8, ptr %112, i64 %354
  %356 = getelementptr inbounds nuw i8, ptr %355, i64 8
  %357 = load <2 x i64>, ptr %355, align 1, !noalias !73
  store <2 x i64> %357, ptr %289, align 1
  store i64 %311, ptr %355, align 1
  store i64 %353, ptr %356, align 1
  br label %358

358:                                              ; preds = %347, %337, %340, %343, %346, %351
  %359 = icmp sgt i64 %282, %267
  br i1 %359, label %280, label %.loopexit, !llvm.loop !171

.loopexit:                                        ; preds = %280, %358, %.preheader33
  %360 = add nsw i64 %275, 1
  %361 = icmp eq i64 %360, %272
  br i1 %361, label %.preheader31, label %.preheader33, !llvm.loop !172

.loopexit32:                                      ; preds = %478, %266
  %362 = phi i64 [ %269, %266 ], [ %479, %478 ]
  %363 = icmp slt i64 %269, %362
  br i1 %363, label %.preheader, label %.loopexit30

.preheader31:                                     ; preds = %.loopexit, %478
  %364 = phi i64 [ %480, %478 ], [ %267, %.loopexit ]
  %365 = phi i64 [ %479, %478 ], [ %269, %.loopexit ]
  %366 = getelementptr inbounds i64, ptr %85, i64 %364
  %367 = load i64, ptr %366, align 8, !tbaa !49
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
  %372 = load i8, ptr %369, align 1, !noalias !173
  %373 = zext i8 %372 to i64
  br label %382

374:                                              ; preds = %370
  %375 = load i16, ptr %369, align 1, !noalias !173
  %376 = zext i16 %375 to i64
  br label %382

377:                                              ; preds = %370
  %378 = load i32, ptr %369, align 1, !noalias !173
  %379 = zext i32 %378 to i64
  br label %382

380:                                              ; preds = %370
  %381 = load i64, ptr %369, align 1, !noalias !173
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
  %391 = load double, ptr %369, align 1, !noalias !173
  br i1 %142, label %392, label %395

392:                                              ; preds = %390
  %393 = getelementptr inbounds nuw i8, ptr %369, i64 8
  %394 = load double, ptr %393, align 1, !noalias !173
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
  %403 = load i64, ptr %402, align 8, !tbaa !49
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
  %410 = load i8, ptr %407, align 1, !noalias !176
  %411 = zext i8 %410 to i64
  br label %420

412:                                              ; preds = %408
  %413 = load i16, ptr %407, align 1, !noalias !176
  %414 = zext i16 %413 to i64
  br label %420

415:                                              ; preds = %408
  %416 = load i32, ptr %407, align 1, !noalias !176
  %417 = zext i32 %416 to i64
  br label %420

418:                                              ; preds = %408
  %419 = load i64, ptr %407, align 1, !noalias !176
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
  %429 = load double, ptr %407, align 1, !noalias !176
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
  %455 = load double, ptr %454, align 1, !noalias !176
  %456 = insertelement <2 x double> poison, double %397, i64 0
  %457 = insertelement <2 x double> %456, double %396, i64 1
  %458 = insertelement <2 x double> poison, double %429, i64 0
  %459 = insertelement <2 x double> %458, double %455, i64 1
  %460 = fadd <2 x double> %457, %459
  store <2 x double> %460, ptr %407, align 1
  br label %478

461:                                              ; preds = %400, %395
  %462 = getelementptr inbounds i64, ptr %85, i64 %365
  store i64 %367, ptr %462, align 8, !tbaa !49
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
  br i1 %481, label %.loopexit32, label %.preheader31, !llvm.loop !179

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
  %488 = load i8, ptr %485, align 1, !noalias !180
  %489 = zext i8 %488 to i64
  br label %498

490:                                              ; preds = %486
  %491 = load i16, ptr %485, align 1, !noalias !180
  %492 = zext i16 %491 to i64
  br label %498

493:                                              ; preds = %486
  %494 = load i32, ptr %485, align 1, !noalias !180
  %495 = zext i32 %494 to i64
  br label %498

496:                                              ; preds = %486
  %497 = load i64, ptr %485, align 1, !noalias !180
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
  %507 = load double, ptr %485, align 1, !noalias !180
  br i1 %142, label %508, label %517

508:                                              ; preds = %506
  %509 = getelementptr inbounds nuw i8, ptr %485, i64 8
  %510 = load double, ptr %509, align 1, !noalias !180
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
  %521 = load i64, ptr %520, align 8, !tbaa !49
  %522 = getelementptr inbounds i64, ptr %85, i64 %483
  store i64 %521, ptr %522, align 8, !tbaa !49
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
  %534 = load i64, ptr %533, align 8, !tbaa !49
  %535 = getelementptr inbounds i64, ptr %85, i64 %483
  store i64 %534, ptr %535, align 8, !tbaa !49
  %536 = mul i64 %483, %11
  %537 = getelementptr inbounds i8, ptr %112, i64 %536
  store double %507, ptr %537, align 1
  br label %545

538:                                              ; preds = %508
  %539 = getelementptr inbounds i64, ptr %85, i64 %482
  %540 = load i64, ptr %539, align 8, !tbaa !49
  %541 = getelementptr inbounds i64, ptr %85, i64 %483
  store i64 %540, ptr %541, align 8, !tbaa !49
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
  br i1 %550, label %.loopexit30, label %.preheader, !llvm.loop !183

551:                                              ; preds = %5, %261
  ret ptr %14
}

; Function Attrs: nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i64 @buchar_sparsematrix_entry_at(ptr noundef readonly captures(none) %0, i64 noundef %1, ptr noundef writeonly captures(none) %2, ptr noundef writeonly captures(none) %3) local_unnamed_addr #21 {
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %6 = load i64, ptr %5, align 8, !tbaa !91
  %7 = icmp sgt i64 %6, 0
  br i1 %7, label %8, label %.loopexit

8:                                                ; preds = %4
  %9 = load ptr, ptr %0, align 8, !tbaa !54
  br label %10

10:                                               ; preds = %8, %10
  %11 = phi i64 [ 0, %8 ], [ %21, %10 ]
  %12 = phi i64 [ %6, %8 ], [ %20, %10 ]
  %13 = sub i64 %12, %11
  %14 = sdiv i64 %13, 2
  %15 = add i64 %14, %11
  %16 = add i64 %15, 1
  %17 = getelementptr inbounds i64, ptr %9, i64 %16
  %18 = load i64, ptr %17, align 8, !tbaa !49
  %19 = icmp sgt i64 %18, %1
  %20 = select i1 %19, i64 %15, i64 %12
  %21 = select i1 %19, i64 %11, i64 %16
  %22 = icmp slt i64 %21, %20
  br i1 %22, label %10, label %.loopexit, !llvm.loop !99

.loopexit:                                        ; preds = %10, %4
  %23 = phi i64 [ 0, %4 ], [ %21, %10 ]
  store i64 %23, ptr %3, align 8, !tbaa !49
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %25 = load ptr, ptr %24, align 8, !tbaa !72
  %26 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %27 = load i64, ptr %26, align 8, !tbaa !90
  %28 = mul i64 %27, %1
  %29 = getelementptr inbounds i8, ptr %25, i64 %28
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %2, ptr align 1 %29, i64 %27, i1 false)
  %30 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %31 = load ptr, ptr %30, align 8, !tbaa !71
  %32 = getelementptr inbounds i64, ptr %31, i64 %1
  %33 = load i64, ptr %32, align 8, !tbaa !49
  ret i64 %33
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_sparsematrix_get(ptr noundef readonly captures(none) %0, i64 noundef %1, i64 noundef %2, ptr noundef writeonly captures(none) %3) local_unnamed_addr #4 {
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %6 = load i64, ptr %5, align 8, !tbaa !90
  %7 = icmp slt i64 %1, 0
  br i1 %7, label %18, label %8

8:                                                ; preds = %4
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %10 = load i64, ptr %9, align 8, !tbaa !91
  %11 = icmp sge i64 %1, %10
  %12 = icmp slt i64 %2, 0
  %13 = or i1 %12, %11
  br i1 %13, label %18, label %14

14:                                               ; preds = %8
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %16 = load i64, ptr %15, align 8, !tbaa !92
  %17 = icmp slt i64 %2, %16
  br i1 %17, label %19, label %18

18:                                               ; preds = %14, %8, %4
  tail call void @buchar_sparse_index_error(i64 noundef %1, i64 noundef %2) #28
  unreachable

19:                                               ; preds = %14
  %20 = load ptr, ptr %0, align 8, !tbaa !54
  %21 = getelementptr inbounds nuw i64, ptr %20, i64 %1
  %22 = load i64, ptr %21, align 8, !tbaa !49
  %23 = getelementptr i8, ptr %21, i64 8
  %24 = load i64, ptr %23, align 8, !tbaa !49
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
  %34 = load ptr, ptr %25, align 8, !tbaa !71
  %35 = getelementptr inbounds i64, ptr %34, i64 %33
  %36 = load i64, ptr %35, align 8, !tbaa !49
  %37 = icmp eq i64 %36, %2
  %38 = icmp slt i64 %36, %2
  %39 = add i64 %33, 1
  %40 = select i1 %38, i64 %27, i64 %33
  %41 = select i1 %38, i64 %39, i64 %28
  br i1 %37, label %42, label %26, !llvm.loop !93

42:                                               ; preds = %30
  %43 = icmp sgt i64 %33, -1
  br i1 %43, label %44, label %.loopexit

44:                                               ; preds = %42
  %45 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %46 = load ptr, ptr %45, align 8, !tbaa !72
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

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_sparsematrix_update(ptr noundef readonly captures(none) %0, i64 noundef %1, i64 noundef %2, ptr noundef readonly captures(none) %3) local_unnamed_addr #4 {
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %6 = load i64, ptr %5, align 8, !tbaa !90
  %7 = icmp slt i64 %1, 0
  br i1 %7, label %18, label %8

8:                                                ; preds = %4
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %10 = load i64, ptr %9, align 8, !tbaa !91
  %11 = icmp sge i64 %1, %10
  %12 = icmp slt i64 %2, 0
  %13 = or i1 %12, %11
  br i1 %13, label %18, label %14

14:                                               ; preds = %8
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %16 = load i64, ptr %15, align 8, !tbaa !92
  %17 = icmp slt i64 %2, %16
  br i1 %17, label %19, label %18

18:                                               ; preds = %14, %8, %4
  tail call void @buchar_sparse_index_error(i64 noundef %1, i64 noundef %2) #28
  unreachable

19:                                               ; preds = %14
  %20 = load ptr, ptr %0, align 8, !tbaa !54
  %21 = getelementptr inbounds nuw i64, ptr %20, i64 %1
  %22 = load i64, ptr %21, align 8, !tbaa !49
  %23 = getelementptr i8, ptr %21, i64 8
  %24 = load i64, ptr %23, align 8, !tbaa !49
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
  %34 = load ptr, ptr %25, align 8, !tbaa !71
  %35 = getelementptr inbounds i64, ptr %34, i64 %33
  %36 = load i64, ptr %35, align 8, !tbaa !49
  %37 = icmp eq i64 %36, %2
  %38 = icmp slt i64 %36, %2
  %39 = add i64 %33, 1
  %40 = select i1 %38, i64 %27, i64 %33
  %41 = select i1 %38, i64 %39, i64 %28
  br i1 %37, label %42, label %26, !llvm.loop !94

42:                                               ; preds = %30
  %43 = icmp slt i64 %33, 0
  br i1 %43, label %.loopexit, label %44

.loopexit:                                        ; preds = %26, %42
  tail call void @buchar_sparse_absent_error(i64 noundef %1, i64 noundef %2) #28
  unreachable

44:                                               ; preds = %42
  %45 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %46 = load ptr, ptr %45, align 8, !tbaa !72
  %47 = mul i64 %33, %6
  %48 = getelementptr inbounds i8, ptr %46, i64 %47
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %48, ptr align 1 %3, i64 %6, i1 false)
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_sparsematrix_replace_values(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, i64 noundef %2, i64 noundef %3) local_unnamed_addr #4 {
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %6 = load i64, ptr %5, align 8, !tbaa !51
  %7 = icmp eq i64 %3, %6
  br i1 %7, label %9, label %8

8:                                                ; preds = %4
  tail call void @buchar_linalg_extent_error(ptr noundef nonnull @.str.5.83, ptr noundef nonnull @.str.6.84, i64 noundef %6, i64 noundef %3) #28
  unreachable

9:                                                ; preds = %4
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %11 = load i64, ptr %10, align 8, !tbaa !90
  %12 = icmp sgt i64 %3, 0
  br i1 %12, label %13, label %29

13:                                               ; preds = %9
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %15 = mul i64 %11, %2
  %16 = and i64 %3, 1
  %17 = icmp eq i64 %3, 1
  br i1 %17, label %22, label %18

18:                                               ; preds = %13
  %19 = and i64 %3, 9223372036854775806
  br label %30

20:                                               ; preds = %30
  %21 = icmp eq i64 %16, 0
  br i1 %21, label %29, label %22

22:                                               ; preds = %20, %13
  %23 = phi i64 [ 0, %13 ], [ %19, %20 ]
  %24 = load ptr, ptr %14, align 8, !tbaa !72
  %25 = mul i64 %23, %11
  %26 = getelementptr inbounds i8, ptr %24, i64 %25
  %27 = mul i64 %23, %15
  %28 = getelementptr inbounds i8, ptr %1, i64 %27
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %26, ptr align 1 %28, i64 %11, i1 false)
  br label %29

29:                                               ; preds = %22, %20, %9
  ret void

30:                                               ; preds = %30, %18
  %31 = phi i64 [ 0, %18 ], [ %43, %30 ]
  %32 = load ptr, ptr %14, align 8, !tbaa !72
  %33 = mul i64 %31, %11
  %34 = getelementptr inbounds i8, ptr %32, i64 %33
  %35 = mul i64 %31, %15
  %36 = getelementptr inbounds i8, ptr %1, i64 %35
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %34, ptr align 1 %36, i64 %11, i1 false)
  %37 = or disjoint i64 %31, 1
  %38 = load ptr, ptr %14, align 8, !tbaa !72
  %39 = mul i64 %37, %11
  %40 = getelementptr inbounds i8, ptr %38, i64 %39
  %41 = mul i64 %37, %15
  %42 = getelementptr inbounds i8, ptr %1, i64 %41
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %40, ptr align 1 %42, i64 %11, i1 false)
  %43 = add nuw i64 %31, 2
  %44 = icmp eq i64 %43, %19
  br i1 %44, label %20, label %30, !llvm.loop !98
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #6 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.178, ptr noundef nonnull @.str.129) #28
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.178, ptr noundef %0) #28
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.192)
  tail call void @exit(i32 noundef 1) #30
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #6 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.178, ptr noundef nonnull @.str.2.176) #28
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.178, ptr noundef %0) #28
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.178, ptr noundef nonnull @.str.3.132) #28
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.135, i64 noundef %1) #28
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.193)
  tail call void @exit(i32 noundef 1) #30
  unreachable
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias ptr @bucle_pool_malloc(i64 noundef %0) local_unnamed_addr #22 {
  %2 = icmp ult i64 %0, 257
  br i1 %2, label %3, label %87

3:                                                ; preds = %1
  %4 = add nuw nsw i64 %0, 15
  %5 = lshr i64 %4, 4
  %6 = tail call range(i64 0, 17) i64 @llvm.umax.i64(i64 %5, i64 1)
  %7 = shl nuw nsw i64 %6, 4
  %8 = add nuw nsw i64 %7, 16
  %9 = getelementptr inbounds nuw ptr, ptr @pool_current_page, i64 %6
  %10 = load ptr, ptr %9, align 8, !tbaa !184
  %11 = icmp eq ptr %10, null
  br i1 %11, label %25, label %12

12:                                               ; preds = %3
  %13 = getelementptr inbounds nuw i8, ptr %10, i64 16
  %14 = load ptr, ptr %13, align 8, !tbaa !185
  %15 = icmp eq ptr %14, null
  br i1 %15, label %16, label %71

16:                                               ; preds = %12
  %17 = getelementptr inbounds nuw i8, ptr %10, i64 32
  %18 = load ptr, ptr %17, align 8, !tbaa !189
  %19 = getelementptr inbounds nuw i8, ptr %10, i64 24
  %20 = load ptr, ptr %19, align 8, !tbaa !190
  %21 = ptrtoint ptr %18 to i64
  %22 = ptrtoint ptr %20 to i64
  %23 = sub i64 %21, %22
  %24 = icmp ult i64 %23, %8
  br i1 %24, label %25, label %76

25:                                               ; preds = %16, %3
  %26 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %6
  %27 = load ptr, ptr %26, align 8, !tbaa !184
  %28 = icmp eq ptr %27, null
  br i1 %28, label %44, label %29

29:                                               ; preds = %25
  %30 = getelementptr inbounds nuw i8, ptr %27, i64 8
  %31 = load ptr, ptr %30, align 8, !tbaa !191
  %32 = icmp eq ptr %31, null
  %33 = load ptr, ptr %27, align 8, !tbaa !192
  br i1 %32, label %35, label %34

34:                                               ; preds = %29
  store ptr %33, ptr %31, align 8, !tbaa !192
  br label %40

35:                                               ; preds = %29
  %36 = getelementptr inbounds nuw i8, ptr %27, i64 44
  %37 = load i32, ptr %36, align 4, !tbaa !193
  %38 = zext i32 %37 to i64
  %39 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %38
  store ptr %33, ptr %39, align 8, !tbaa !184
  br label %40

40:                                               ; preds = %35, %34
  %41 = icmp eq ptr %33, null
  br i1 %41, label %66, label %42

42:                                               ; preds = %40
  %43 = getelementptr inbounds nuw i8, ptr %33, i64 8
  store ptr %31, ptr %43, align 8, !tbaa !191
  br label %66

44:                                               ; preds = %25
  %45 = load ptr, ptr @pool_empty_pages, align 8, !tbaa !184
  %46 = icmp eq ptr %45, null
  br i1 %46, label %51, label %47

47:                                               ; preds = %44
  %48 = load ptr, ptr %45, align 8, !tbaa !192
  store ptr %48, ptr @pool_empty_pages, align 8, !tbaa !184
  %49 = load i32, ptr @pool_empty_count, align 4, !tbaa !31
  %50 = add i32 %49, -1
  store i32 %50, ptr @pool_empty_count, align 4, !tbaa !31
  br label %57

51:                                               ; preds = %44
  %52 = tail call dereferenceable_or_null(65536) ptr @malloc(i64 noundef 65536) #32
  %53 = icmp eq ptr %52, null
  br i1 %53, label %98, label %54

54:                                               ; preds = %51
  %55 = getelementptr inbounds nuw i8, ptr %52, i64 65536
  %56 = getelementptr inbounds nuw i8, ptr %52, i64 32
  store ptr %55, ptr %56, align 8, !tbaa !189
  br label %57

57:                                               ; preds = %47, %54
  %58 = phi ptr [ %45, %47 ], [ %52, %54 ]
  %59 = getelementptr inbounds nuw i8, ptr %58, i64 48
  store i32 0, ptr %59, align 8, !tbaa !194
  %60 = trunc nuw nsw i64 %6 to i32
  %61 = getelementptr inbounds nuw i8, ptr %58, i64 44
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %58, i8 0, i64 16, i1 false)
  store i32 %60, ptr %61, align 4, !tbaa !193
  %62 = getelementptr inbounds nuw i8, ptr %58, i64 16
  store ptr null, ptr %62, align 8, !tbaa !185
  %63 = getelementptr inbounds nuw i8, ptr %58, i64 64
  %64 = getelementptr inbounds nuw i8, ptr %58, i64 24
  store ptr %63, ptr %64, align 8, !tbaa !190
  %65 = getelementptr inbounds nuw i8, ptr %58, i64 40
  store i32 0, ptr %65, align 8, !tbaa !195
  store ptr %58, ptr %9, align 8, !tbaa !184
  br label %76

66:                                               ; preds = %42, %40
  %67 = getelementptr inbounds nuw i8, ptr %27, i64 48
  store i32 0, ptr %67, align 8, !tbaa !194
  %68 = getelementptr inbounds nuw i8, ptr %27, i64 16
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %27, i8 0, i64 16, i1 false)
  %69 = load ptr, ptr %68, align 8, !tbaa !185
  store ptr %27, ptr %9, align 8, !tbaa !184
  %70 = icmp eq ptr %69, null
  br i1 %70, label %._crit_edge, label %71

._crit_edge:                                      ; preds = %66
  %.phi.trans.insert = getelementptr inbounds nuw i8, ptr %27, i64 24
  %.pre = load ptr, ptr %.phi.trans.insert, align 8, !tbaa !190
  br label %76

71:                                               ; preds = %12, %66
  %72 = phi ptr [ %27, %66 ], [ %10, %12 ]
  %73 = phi ptr [ %69, %66 ], [ %14, %12 ]
  %74 = getelementptr inbounds nuw i8, ptr %72, i64 16
  %75 = load ptr, ptr %73, align 8, !tbaa !196
  store ptr %75, ptr %74, align 8, !tbaa !185
  br label %81

76:                                               ; preds = %._crit_edge, %16, %57
  %77 = phi ptr [ %63, %57 ], [ %.pre, %._crit_edge ], [ %20, %16 ]
  %78 = phi ptr [ %58, %57 ], [ %27, %._crit_edge ], [ %10, %16 ]
  %79 = getelementptr inbounds nuw i8, ptr %78, i64 24
  %80 = getelementptr inbounds nuw i8, ptr %77, i64 %8
  store ptr %80, ptr %79, align 8, !tbaa !190
  br label %81

81:                                               ; preds = %76, %71
  %82 = phi ptr [ %72, %71 ], [ %78, %76 ]
  %83 = phi ptr [ %73, %71 ], [ %77, %76 ]
  %84 = getelementptr inbounds nuw i8, ptr %82, i64 40
  %85 = load i32, ptr %84, align 8, !tbaa !195
  %86 = add i32 %85, 1
  store i32 %86, ptr %84, align 8, !tbaa !195
  store ptr %82, ptr %83, align 8, !tbaa !198
  br label %94

87:                                               ; preds = %1
  %88 = icmp ugt i64 %0, -17
  br i1 %88, label %98, label %89

89:                                               ; preds = %87
  %90 = add nuw i64 %0, 16
  %91 = tail call ptr @malloc(i64 noundef range(i64 273, 0) %90) #32
  %92 = icmp eq ptr %91, null
  br i1 %92, label %98, label %93

93:                                               ; preds = %89
  store ptr null, ptr %91, align 8, !tbaa !198
  br label %94

94:                                               ; preds = %81, %93
  %95 = phi ptr [ %91, %93 ], [ %83, %81 ]
  %96 = getelementptr inbounds nuw i8, ptr %95, i64 8
  store i64 5498700876338124098, ptr %96, align 8, !tbaa !62
  %97 = getelementptr inbounds nuw i8, ptr %95, i64 16
  br label %98

98:                                               ; preds = %94, %51, %89, %87
  %99 = phi ptr [ null, %87 ], [ null, %89 ], [ null, %51 ], [ %97, %94 ]
  ret ptr %99
}

; Function Attrs: nounwind allockind("free") uwtable
define dso_local void @bucle_pool_free(ptr allocptr noundef %0) local_unnamed_addr #23 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %64, label %3

3:                                                ; preds = %1
  %4 = getelementptr inbounds i8, ptr %0, i64 -8
  %5 = load i64, ptr %4, align 8, !tbaa !62
  %6 = icmp eq i64 %5, 5498700876338124098
  br i1 %6, label %8, label %7, !prof !199

7:                                                ; preds = %3
  tail call fastcc void @pool_foreign_block(ptr noundef nonnull @.str.174) #33
  unreachable

8:                                                ; preds = %3
  %9 = getelementptr inbounds i8, ptr %0, i64 -16
  %10 = load ptr, ptr %9, align 8, !tbaa !198
  %11 = icmp eq ptr %10, null
  br i1 %11, label %12, label %13

12:                                               ; preds = %8
  tail call void @free(ptr noundef nonnull %9)
  br label %64

13:                                               ; preds = %8
  %14 = getelementptr inbounds nuw i8, ptr %10, i64 16
  %15 = load ptr, ptr %14, align 8, !tbaa !185
  store ptr %15, ptr %9, align 8, !tbaa !196
  store ptr %9, ptr %14, align 8, !tbaa !185
  %16 = getelementptr inbounds nuw i8, ptr %10, i64 40
  %17 = load i32, ptr %16, align 8, !tbaa !195
  %18 = add i32 %17, -1
  store i32 %18, ptr %16, align 8, !tbaa !195
  %19 = getelementptr inbounds nuw i8, ptr %10, i64 44
  %20 = load i32, ptr %19, align 4, !tbaa !193
  %21 = zext i32 %20 to i64
  %22 = getelementptr inbounds nuw ptr, ptr @pool_current_page, i64 %21
  %23 = load ptr, ptr %22, align 8, !tbaa !184
  %24 = icmp eq ptr %10, %23
  %25 = icmp eq i32 %18, 0
  br i1 %24, label %26, label %30

26:                                               ; preds = %13
  br i1 %25, label %27, label %64

27:                                               ; preds = %26
  store ptr null, ptr %14, align 8, !tbaa !185
  %28 = getelementptr inbounds nuw i8, ptr %10, i64 64
  %29 = getelementptr inbounds nuw i8, ptr %10, i64 24
  store ptr %28, ptr %29, align 8, !tbaa !190
  store i32 0, ptr %16, align 8, !tbaa !195
  br label %64

30:                                               ; preds = %13
  %31 = getelementptr inbounds nuw i8, ptr %10, i64 48
  %32 = load i32, ptr %31, align 8, !tbaa !194
  %33 = icmp eq i32 %32, 0
  br i1 %25, label %34, label %55

34:                                               ; preds = %30
  br i1 %33, label %48, label %35

35:                                               ; preds = %34
  %36 = getelementptr inbounds nuw i8, ptr %10, i64 8
  %37 = load ptr, ptr %36, align 8, !tbaa !191
  %38 = icmp eq ptr %37, null
  %39 = load ptr, ptr %10, align 8, !tbaa !192
  br i1 %38, label %41, label %40

40:                                               ; preds = %35
  store ptr %39, ptr %37, align 8, !tbaa !192
  br label %43

41:                                               ; preds = %35
  %42 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %21
  store ptr %39, ptr %42, align 8, !tbaa !184
  br label %43

43:                                               ; preds = %41, %40
  %44 = icmp eq ptr %39, null
  br i1 %44, label %47, label %45

45:                                               ; preds = %43
  %46 = getelementptr inbounds nuw i8, ptr %39, i64 8
  store ptr %37, ptr %46, align 8, !tbaa !191
  br label %47

47:                                               ; preds = %43, %45
  store i32 0, ptr %31, align 8, !tbaa !194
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
  %53 = load ptr, ptr @pool_empty_pages, align 8, !tbaa !184
  store ptr %53, ptr %10, align 8, !tbaa !192
  store ptr %10, ptr @pool_empty_pages, align 8, !tbaa !184
  %54 = add nuw nsw i32 %49, 1
  store i32 %54, ptr @pool_empty_count, align 4, !tbaa !31
  br label %64

55:                                               ; preds = %30
  br i1 %33, label %56, label %64

56:                                               ; preds = %55
  %57 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %21
  %58 = load ptr, ptr %57, align 8, !tbaa !184
  %59 = getelementptr inbounds nuw i8, ptr %10, i64 8
  store ptr null, ptr %59, align 8, !tbaa !191
  store ptr %58, ptr %10, align 8, !tbaa !192
  %60 = icmp eq ptr %58, null
  br i1 %60, label %63, label %61

61:                                               ; preds = %56
  %62 = getelementptr inbounds nuw i8, ptr %58, i64 8
  store ptr %10, ptr %62, align 8, !tbaa !191
  br label %63

63:                                               ; preds = %56, %61
  store ptr %10, ptr %57, align 8, !tbaa !184
  store i32 1, ptr %31, align 8, !tbaa !194
  br label %64

64:                                               ; preds = %12, %55, %63, %26, %27, %52, %51, %1
  ret void
}

; Function Attrs: cold nofree noinline noreturn nounwind optsize uwtable
define internal fastcc void @pool_foreign_block(ptr noundef %0) unnamed_addr #24 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.178, ptr noundef nonnull @.str.2.176) #28
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.178, ptr noundef %0) #28
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.194)
  tail call void @exit(i32 noundef 1) #30
  unreachable
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias ptr @bucle_pool_calloc(i64 noundef %0, i64 noundef %1) local_unnamed_addr #25 {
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
  %18 = tail call ptr @calloc(i64 noundef 1, i64 noundef range(i64 273, 0) %17) #29
  %19 = icmp eq ptr %18, null
  br i1 %19, label %23, label %20

20:                                               ; preds = %16
  %21 = getelementptr inbounds nuw i8, ptr %18, i64 8
  store i64 5498700876338124098, ptr %21, align 8, !tbaa !62
  %22 = getelementptr inbounds nuw i8, ptr %18, i64 16
  br label %23

23:                                               ; preds = %13, %10, %14, %16, %20, %4
  %24 = phi ptr [ null, %4 ], [ null, %14 ], [ null, %10 ], [ %11, %13 ], [ %22, %20 ], [ null, %16 ]
  ret ptr %24
}

; Function Attrs: nounwind allockind("realloc") allocsize(1) uwtable
define dso_local noalias ptr @bucle_pool_realloc(ptr allocptr noundef %0, i64 noundef %1) local_unnamed_addr #26 {
  %3 = icmp eq ptr %0, null
  br i1 %3, label %4, label %6

4:                                                ; preds = %2
  %5 = tail call ptr @bucle_pool_malloc(i64 noundef %1)
  br label %36

6:                                                ; preds = %2
  %7 = getelementptr inbounds i8, ptr %0, i64 -8
  %8 = load i64, ptr %7, align 8, !tbaa !62
  %9 = icmp eq i64 %8, 5498700876338124098
  br i1 %9, label %11, label %10, !prof !199

10:                                               ; preds = %6
  tail call fastcc void @pool_foreign_block(ptr noundef nonnull @.str.1.175) #33
  unreachable

11:                                               ; preds = %6
  %12 = getelementptr inbounds i8, ptr %0, i64 -16
  %13 = icmp eq i64 %1, 0
  br i1 %13, label %14, label %15

14:                                               ; preds = %11
  tail call void @bucle_pool_free(ptr noundef nonnull %0)
  br label %36

15:                                               ; preds = %11
  %16 = load ptr, ptr %12, align 8, !tbaa !198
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
  %28 = load i32, ptr %27, align 4, !tbaa !193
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
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #27

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #27

attributes #0 = { uwtable }
attributes #1 = { nofree nounwind uwtable }
attributes #2 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable }
attributes #3 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #4 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #5 = { nofree noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #6 = { cold nofree noreturn nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #7 = { nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #8 = { mustprogress nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write) }
attributes #9 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #10 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #11 = { nofree nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #12 = { mustprogress nofree nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #13 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #14 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #15 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #16 = { mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #17 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #18 = { mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #19 = { mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #20 = { nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #21 = { nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #22 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(readwrite, target_mem0: none, target_mem1: none) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #23 = { nounwind allockind("free") uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #24 = { cold nofree noinline noreturn nounwind optsize uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #25 = { mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(readwrite, target_mem0: none, target_mem1: none) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #26 = { nounwind allockind("realloc") allocsize(1) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #27 = { nofree nounwind }
attributes #28 = { nounwind }
attributes #29 = { allocsize(0,1) }
attributes #30 = { cold noreturn nounwind }
attributes #31 = { allocsize(1) }
attributes #32 = { allocsize(0) }
attributes #33 = { cold noreturn }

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
!7 = !DIFile(filename: "languages/buchar/runtime\\buchar_sparse_rt.c", directory: ".")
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
!44 = !{!45, !46, i64 16}
!45 = !{!"BucharSparseArray", !46, i64 0, !47, i64 8, !46, i64 16, !48, i64 24, !48, i64 32, !48, i64 40, !48, i64 48}
!46 = !{!"p1 long long", !47, i64 0}
!47 = !{!"any pointer", !33, i64 0}
!48 = !{!"long long", !33, i64 0}
!49 = !{!48, !48, i64 0}
!50 = !{!45, !48, i64 32}
!51 = !{!52, !48, i64 40}
!52 = !{!"BucharSparseMatrix", !46, i64 0, !46, i64 8, !47, i64 16, !48, i64 24, !48, i64 32, !48, i64 40, !48, i64 48}
!53 = !{!45, !46, i64 0}
!54 = !{!52, !46, i64 0}
!55 = distinct !{!55, !56, !57, !58, !59}
!56 = !{!"llvm.loop.mustprogress"}
!57 = !{!"llvm.loop.vectorize.width", i32 1}
!58 = !{!"llvm.loop.interleave.count", i32 1}
!59 = !{!"llvm.loop.unroll.runtime.disable"}
!60 = distinct !{!60, !61, !57, !58}
!61 = !{!"llvm.loop.unroll.disable"}
!62 = !{!63, !48, i64 8}
!63 = !{!"PoolHeader", !64, i64 0, !48, i64 8}
!64 = !{!"p1 _ZTS8PoolPage", !47, i64 0}
!65 = !{!45, !47, i64 8}
!66 = !{!67}
!67 = distinct !{!67, !68, !"value_at: argument 0"}
!68 = distinct !{!68, !"value_at"}
!69 = distinct !{!69, !56, !57, !58, !59}
!70 = distinct !{!70, !56, !57, !58, !59}
!71 = !{!52, !46, i64 8}
!72 = !{!52, !47, i64 16}
!73 = !{}
!74 = !{!75}
!75 = distinct !{!75, !76, !"value_at: argument 0"}
!76 = distinct !{!76, !"value_at"}
!77 = distinct !{!77, !56, !57, !58, !59}
!78 = distinct !{!78, !56, !57, !58, !59}
!79 = !{!80}
!80 = distinct !{!80, !81, !"value_at: argument 0"}
!81 = distinct !{!81, !"value_at"}
!82 = !{!83}
!83 = distinct !{!83, !84, !"value_at: argument 0"}
!84 = distinct !{!84, !"value_at"}
!85 = distinct !{!85, !56, !57, !58, !59}
!86 = !{!87}
!87 = distinct !{!87, !88, !"value_at: argument 0"}
!88 = distinct !{!88, !"value_at"}
!89 = distinct !{!89, !56, !57, !58, !59}
!90 = !{!52, !48, i64 48}
!91 = !{!52, !48, i64 24}
!92 = !{!52, !48, i64 32}
!93 = distinct !{!93, !56, !57, !58, !59}
!94 = distinct !{!94, !56, !57, !58, !59}
!95 = !{!47, !47, i64 0}
!96 = !{!97, !97, i64 0}
!97 = !{!"_BitInt(64)", !33, i64 0}
!98 = distinct !{!98, !56, !57, !58, !59}
!99 = distinct !{!99, !56, !57, !58, !59}
!100 = distinct !{!100, !56, !57, !58, !59}
!101 = distinct !{!101, !61, !57, !58}
!102 = !{!103}
!103 = distinct !{!103, !104, !"value_at: argument 0"}
!104 = distinct !{!104, !"value_at"}
!105 = distinct !{!105, !56, !57, !58, !59}
!106 = distinct !{!106, !56, !57, !58, !59}
!107 = !{!108}
!108 = distinct !{!108, !109, !"value_at: argument 0"}
!109 = distinct !{!109, !"value_at"}
!110 = distinct !{!110, !56, !57, !58, !59}
!111 = distinct !{!111, !56, !57, !58, !59}
!112 = !{!113}
!113 = distinct !{!113, !114, !"value_at: argument 0"}
!114 = distinct !{!114, !"value_at"}
!115 = !{!116}
!116 = distinct !{!116, !117, !"value_at: argument 0"}
!117 = distinct !{!117, !"value_at"}
!118 = distinct !{!118, !56, !57, !58, !59}
!119 = !{!120}
!120 = distinct !{!120, !121, !"value_at: argument 0"}
!121 = distinct !{!121, !"value_at"}
!122 = distinct !{!122, !56, !57, !58, !59}
!123 = distinct !{!123, !56, !57, !58, !59}
!124 = distinct !{!124, !61, !57, !58}
!125 = !{!126}
!126 = distinct !{!126, !127, !"value_at: argument 0"}
!127 = distinct !{!127, !"value_at"}
!128 = distinct !{!128, !56, !57, !58, !59}
!129 = distinct !{!129, !56, !57, !58, !59}
!130 = !{!131}
!131 = distinct !{!131, !132, !"value_at: argument 0"}
!132 = distinct !{!132, !"value_at"}
!133 = distinct !{!133, !56, !57, !58, !59}
!134 = distinct !{!134, !56, !57, !58, !59}
!135 = !{!136}
!136 = distinct !{!136, !137, !"value_at: argument 0"}
!137 = distinct !{!137, !"value_at"}
!138 = !{!139}
!139 = distinct !{!139, !140, !"value_at: argument 0"}
!140 = distinct !{!140, !"value_at"}
!141 = distinct !{!141, !56, !57, !58, !59}
!142 = !{!143}
!143 = distinct !{!143, !144, !"value_at: argument 0"}
!144 = distinct !{!144, !"value_at"}
!145 = distinct !{!145, !56, !57, !58, !59}
!146 = distinct !{!146, !56, !57, !58, !59}
!147 = distinct !{!147, !61, !57, !58}
!148 = distinct !{!148, !56, !57, !58, !59}
!149 = distinct !{!149, !56, !150, !57, !58, !59}
!150 = !{!"llvm.loop.peeled.count", i32 1}
!151 = distinct !{!151, !56, !152, !59}
!152 = !{!"llvm.loop.isvectorized", i32 1}
!153 = !{!33, !33, i64 0}
!154 = !{!45, !48, i64 24}
!155 = !{!45, !48, i64 48}
!156 = !{!45, !48, i64 40}
!157 = distinct !{!157, !56, !57, !58, !59}
!158 = distinct !{!158, !61, !57, !58}
!159 = distinct !{!159, !56, !57, !58, !59}
!160 = !{!161}
!161 = distinct !{!161, !162, !"value_at: argument 0"}
!162 = distinct !{!162, !"value_at"}
!163 = distinct !{!163, !56, !57, !58, !59}
!164 = distinct !{!164, !56, !57, !58, !59}
!165 = !{!166}
!166 = distinct !{!166, !167, !"value_at: argument 0"}
!167 = distinct !{!167, !"value_at"}
!168 = !{!169}
!169 = distinct !{!169, !170, !"value_at: argument 0"}
!170 = distinct !{!170, !"value_at"}
!171 = distinct !{!171, !56, !57, !58, !59}
!172 = distinct !{!172, !56, !57, !58, !59}
!173 = !{!174}
!174 = distinct !{!174, !175, !"value_at: argument 0"}
!175 = distinct !{!175, !"value_at"}
!176 = !{!177}
!177 = distinct !{!177, !178, !"value_at: argument 0"}
!178 = distinct !{!178, !"value_at"}
!179 = distinct !{!179, !56, !57, !58, !59}
!180 = !{!181}
!181 = distinct !{!181, !182, !"value_at: argument 0"}
!182 = distinct !{!182, !"value_at"}
!183 = distinct !{!183, !56, !57, !58, !59}
!184 = !{!64, !64, i64 0}
!185 = !{!186, !187, i64 16}
!186 = !{!"PoolPage", !64, i64 0, !64, i64 8, !187, i64 16, !188, i64 24, !188, i64 32, !32, i64 40, !32, i64 44, !32, i64 48}
!187 = !{!"p1 _ZTS8PoolFree", !47, i64 0}
!188 = !{!"p1 omnipotent char", !47, i64 0}
!189 = !{!186, !188, i64 32}
!190 = !{!186, !188, i64 24}
!191 = !{!186, !64, i64 8}
!192 = !{!186, !64, i64 0}
!193 = !{!186, !32, i64 44}
!194 = !{!186, !32, i64 48}
!195 = !{!186, !32, i64 40}
!196 = !{!197, !187, i64 0}
!197 = !{!"PoolFree", !187, i64 0}
!198 = !{!63, !64, i64 0}
!199 = !{!"branch_weights", !"expected", i32 2000, i32 1}
