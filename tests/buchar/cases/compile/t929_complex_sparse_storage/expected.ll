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
@.str.110 = private unnamed_addr constant [34 x i8] c"runtime error: out of memory in '\00", align 1
@.str.2.112 = private unnamed_addr constant [17 x i8] c"runtime error: '\00", align 1
@.str.3.113 = private unnamed_addr constant [15 x i8] c"' cannot hold \00", align 1
@.str.6.116 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@kBucharStringTypeId = internal unnamed_addr global i32 0, align 4
@kBucharStringDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str.121, i64 24, ptr @buchar_string_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str.121 = private unnamed_addr constant [7 x i8] c"string\00", align 1
@.str.12.133 = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat
@.bucle_arc_site = private unnamed_addr constant [18 x i8] c"ARC type registry\00", align 1
@str = private unnamed_addr constant [15 x i8] c"] out of range\00", align 1
@str.155 = private unnamed_addr constant [61 x i8] c"]: no stored entry there; a finalised matrix cannot gain one\00", align 1
@str.156 = private unnamed_addr constant [52 x i8] c"sparse coordinate outside the declared matrix shape\00", align 1
@str.157 = private unnamed_addr constant [2 x i8] c"'\00", align 1
@str.158 = private unnamed_addr constant [10 x i8] c" elements\00", align 1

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
  %.sroa.0592 = alloca <2 x double>, align 16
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
  %30 = load ptr, ptr %29, align 8, !tbaa !24
  store i64 3, ptr %30, align 8, !tbaa !29
  %31 = getelementptr inbounds nuw i8, ptr %30, i64 8
  store i64 3, ptr %31, align 8, !tbaa !29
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
  %44 = load i64, ptr %43, align 8, !tbaa !30
  %45 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.116, i64 noundef %44) #28
  %putchar.i = tail call i32 @putchar(i32 10)
  %46 = load ptr, ptr @__bucle.src.10.build_copy, align 8
  %47 = getelementptr inbounds nuw i8, ptr %46, i64 32
  %48 = load i64, ptr %47, align 8, !tbaa !30
  %49 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.116, i64 noundef %48) #28
  %putchar.i120 = tail call i32 @putchar(i32 10)
  %50 = load ptr, ptr @__bucle.src.5.build, align 8
  %51 = getelementptr inbounds nuw i8, ptr %50, i64 32
  %52 = load i64, ptr %51, align 8, !tbaa !30
  %53 = tail call fastcc ptr @buchar_sparsematrix_new(i64 noundef 3, i64 noundef 3, i64 noundef 16)
  %54 = icmp eq i64 %52, 0
  br i1 %54, label %entry.buchar_sparsematrix_finalize.specialized.1.exit_crit_edge, label %55

entry.buchar_sparsematrix_finalize.specialized.1.exit_crit_edge: ; preds = %entry
  %.phi.trans.insert = getelementptr inbounds nuw i8, ptr %53, i64 40
  %.pre = load i64, ptr %.phi.trans.insert, align 8, !tbaa !31
  br label %buchar_sparsematrix_finalize.specialized.1.exit

55:                                               ; preds = %entry
  %56 = load ptr, ptr %50, align 8, !tbaa !33
  %57 = load ptr, ptr %53, align 8, !tbaa !34
  %58 = icmp sgt i64 %52, 0
  br i1 %58, label %.preheader6.i, label %.loopexit7.i

.preheader6.i:                                    ; preds = %55, %71
  %59 = phi i64 [ %76, %71 ], [ 0, %55 ]
  %60 = shl i64 %59, 4
  %61 = getelementptr inbounds i8, ptr %56, i64 %60
  %62 = load i64, ptr %61, align 8, !tbaa !29
  %63 = icmp sgt i64 %62, -1
  br i1 %63, label %64, label %70

64:                                               ; preds = %.preheader6.i
  %65 = getelementptr i8, ptr %61, i64 8
  %66 = load i64, ptr %65, align 8, !tbaa !29
  %67 = icmp samesign ult i64 %62, 3
  %68 = icmp ult i64 %66, 3
  %69 = select i1 %67, i1 %68, i1 false
  br i1 %69, label %71, label %70

70:                                               ; preds = %64, %.preheader6.i
  tail call void @buchar_sparse_coord_error() #28
  unreachable

71:                                               ; preds = %64
  %72 = getelementptr i64, ptr %57, i64 %62
  %73 = getelementptr i8, ptr %72, i64 8
  %74 = load i64, ptr %73, align 8, !tbaa !29
  %75 = add i64 %74, 1
  store i64 %75, ptr %73, align 8, !tbaa !29
  %76 = add nuw nsw i64 %59, 1
  %77 = icmp eq i64 %76, %52
  br i1 %77, label %.loopexit7.i, label %.preheader6.i, !llvm.loop !35

.loopexit7.i:                                     ; preds = %71, %55
  %78 = load i64, ptr %57, align 8, !tbaa !29
  br label %79

79:                                               ; preds = %79, %.loopexit7.i
  %80 = phi i64 [ %85, %79 ], [ %78, %.loopexit7.i ]
  %81 = phi i64 [ %82, %79 ], [ 0, %.loopexit7.i ]
  %82 = add nuw nsw i64 %81, 1
  %83 = getelementptr inbounds nuw i64, ptr %57, i64 %82
  %84 = load i64, ptr %83, align 8, !tbaa !29
  %85 = add i64 %84, %80
  store i64 %85, ptr %83, align 8, !tbaa !29
  %86 = icmp eq i64 %82, 3
  br i1 %86, label %87, label %79, !llvm.loop !40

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
  %94 = tail call ptr @calloc(i64 noundef %52, i64 noundef 8) #29
  %95 = icmp eq ptr %94, null
  br i1 %95, label %96, label %97

96:                                               ; preds = %93
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.80) #28
  unreachable

97:                                               ; preds = %93
  %98 = icmp samesign ugt i64 %52, 1152921504606846975
  br i1 %98, label %99, label %100

99:                                               ; preds = %97
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.80, i64 noundef %52) #28
  unreachable

100:                                              ; preds = %97
  %101 = tail call ptr @calloc(i64 noundef %52, i64 noundef 16) #29
  %102 = icmp eq ptr %101, null
  br i1 %102, label %103, label %104

103:                                              ; preds = %100
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.80) #28
  unreachable

104:                                              ; preds = %100
  %105 = tail call dereferenceable_or_null(32) ptr @calloc(i64 noundef 4, i64 noundef 8) #29
  %106 = icmp eq ptr %105, null
  br i1 %106, label %107, label %108

107:                                              ; preds = %104
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.80) #28
  unreachable

108:                                              ; preds = %104
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(32) %105, ptr noundef nonnull align 1 dereferenceable(32) %57, i64 32, i1 false)
  %109 = getelementptr inbounds nuw i8, ptr %50, i64 8
  %110 = load ptr, ptr %109, align 8, !tbaa !42
  br label %114

.loopexit5.i:                                     ; preds = %114
  %111 = tail call dereferenceable_or_null(32) ptr @calloc(i64 noundef 4, i64 noundef 8) #29
  %112 = icmp eq ptr %111, null
  br i1 %112, label %113, label %.preheader10.i

113:                                              ; preds = %.loopexit5.i
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.80) #28
  unreachable

114:                                              ; preds = %114, %108
  %115 = phi i64 [ 0, %108 ], [ %129, %114 ]
  %116 = shl i64 %115, 4
  %117 = getelementptr inbounds i8, ptr %56, i64 %116
  %118 = load i64, ptr %117, align 8, !tbaa !29
  %119 = getelementptr inbounds i64, ptr %105, i64 %118
  %120 = load i64, ptr %119, align 8, !tbaa !29
  %121 = add i64 %120, 1
  store i64 %121, ptr %119, align 8, !tbaa !29
  %122 = getelementptr i8, ptr %117, i64 8
  %123 = load i64, ptr %122, align 8, !tbaa !29
  %124 = getelementptr inbounds i64, ptr %94, i64 %120
  store i64 %123, ptr %124, align 8, !tbaa !29
  %125 = getelementptr inbounds i8, ptr %110, i64 %116
  %126 = shl i64 %120, 4
  %127 = getelementptr inbounds i8, ptr %101, i64 %126
  %128 = load <2 x double>, ptr %125, align 1, !noalias !43
  store <2 x double> %128, ptr %127, align 1
  %129 = add nuw nsw i64 %115, 1
  %130 = icmp eq i64 %129, %52
  br i1 %130, label %.loopexit5.i, label %114, !llvm.loop !46

.loopexit1.i:                                     ; preds = %214, %.loopexit3.i
  %131 = phi i64 [ %140, %.loopexit3.i ], [ %215, %214 ]
  %132 = icmp eq i64 %141, 3
  br i1 %132, label %133, label %.preheader10.i, !llvm.loop !47

133:                                              ; preds = %.loopexit1.i
  %134 = getelementptr inbounds nuw i8, ptr %111, i64 24
  store i64 %131, ptr %134, align 8, !tbaa !29
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(32) %57, ptr noundef nonnull align 1 dereferenceable(32) %111, i64 32, i1 false)
  tail call void @free(ptr noundef %111)
  tail call void @free(ptr noundef %105)
  %135 = getelementptr inbounds nuw i8, ptr %53, i64 8
  store ptr %94, ptr %135, align 8, !tbaa !48
  %136 = getelementptr inbounds nuw i8, ptr %53, i64 16
  store ptr %101, ptr %136, align 8, !tbaa !49
  %137 = getelementptr inbounds nuw i8, ptr %53, i64 40
  store i64 %131, ptr %137, align 8, !tbaa !31
  br label %buchar_sparsematrix_finalize.specialized.1.exit

.preheader10.i:                                   ; preds = %.loopexit5.i, %.loopexit1.i
  %138 = phi i64 [ %143, %.loopexit1.i ], [ %78, %.loopexit5.i ]
  %139 = phi i64 [ %141, %.loopexit1.i ], [ 0, %.loopexit5.i ]
  %140 = phi i64 [ %131, %.loopexit1.i ], [ 0, %.loopexit5.i ]
  %141 = add nuw nsw i64 %139, 1
  %142 = getelementptr inbounds nuw i64, ptr %57, i64 %141
  %143 = load i64, ptr %142, align 8, !tbaa !29
  %144 = getelementptr inbounds nuw i64, ptr %111, i64 %139
  store i64 %140, ptr %144, align 8, !tbaa !29
  %145 = icmp slt i64 %138, %143
  br i1 %145, label %.preheader4.i, label %.loopexit3.i

.preheader4.i:                                    ; preds = %.preheader10.i, %.loopexit.i
  %146 = phi i64 [ %166, %.loopexit.i ], [ %138, %.preheader10.i ]
  %147 = icmp sgt i64 %146, %138
  br i1 %147, label %148, label %.loopexit.i

148:                                              ; preds = %.preheader4.i
  %149 = getelementptr inbounds i64, ptr %94, i64 %146
  %150 = load i64, ptr %149, align 8, !tbaa !29
  br label %151

151:                                              ; preds = %157, %148
  %152 = phi i64 [ %153, %157 ], [ %146, %148 ]
  %153 = add nsw i64 %152, -1
  %154 = getelementptr inbounds i64, ptr %94, i64 %153
  %155 = load i64, ptr %154, align 8, !tbaa !29
  %156 = icmp slt i64 %150, %155
  br i1 %156, label %157, label %.loopexit.i

157:                                              ; preds = %151
  %158 = getelementptr inbounds i64, ptr %94, i64 %152
  store i64 %155, ptr %158, align 8, !tbaa !29
  store i64 %150, ptr %154, align 8, !tbaa !29
  %159 = shl i64 %152, 4
  %160 = getelementptr inbounds i8, ptr %101, i64 %159
  %161 = shl i64 %153, 4
  %162 = getelementptr inbounds i8, ptr %101, i64 %161
  %163 = load <2 x i64>, ptr %162, align 1, !noalias !50
  %164 = load <2 x i64>, ptr %160, align 1, !noalias !51
  store <2 x i64> %163, ptr %160, align 1
  store <2 x i64> %164, ptr %162, align 1
  %165 = icmp sgt i64 %153, %138
  br i1 %165, label %151, label %.loopexit.i, !llvm.loop !54

.loopexit.i:                                      ; preds = %151, %157, %.preheader4.i
  %166 = add nsw i64 %146, 1
  %167 = icmp eq i64 %166, %143
  br i1 %167, label %.preheader2.i, label %.preheader4.i, !llvm.loop !55

.loopexit3.i:                                     ; preds = %193, %.preheader10.i
  %168 = phi i64 [ %140, %.preheader10.i ], [ %194, %193 ]
  %169 = icmp slt i64 %140, %168
  br i1 %169, label %.preheader.i, label %.loopexit1.i

.preheader2.i:                                    ; preds = %.loopexit.i, %193
  %170 = phi i64 [ %195, %193 ], [ %138, %.loopexit.i ]
  %171 = phi i64 [ %194, %193 ], [ %140, %.loopexit.i ]
  %172 = getelementptr inbounds i64, ptr %94, i64 %170
  %173 = load i64, ptr %172, align 8, !tbaa !29
  %174 = shl i64 %170, 4
  %175 = getelementptr inbounds i8, ptr %101, i64 %174
  %176 = load <2 x double>, ptr %175, align 1, !noalias !56
  %177 = icmp sgt i64 %171, %140
  br i1 %177, label %178, label %188

178:                                              ; preds = %.preheader2.i
  %179 = add nsw i64 %171, -1
  %180 = getelementptr inbounds i64, ptr %94, i64 %179
  %181 = load i64, ptr %180, align 8, !tbaa !29
  %182 = icmp eq i64 %181, %173
  br i1 %182, label %183, label %188

183:                                              ; preds = %178
  %184 = shl i64 %179, 4
  %185 = getelementptr inbounds i8, ptr %101, i64 %184
  %186 = load <2 x double>, ptr %185, align 1, !noalias !59
  %187 = fadd <2 x double> %176, %186
  store <2 x double> %187, ptr %185, align 1
  br label %193

188:                                              ; preds = %178, %.preheader2.i
  %189 = getelementptr inbounds i64, ptr %94, i64 %171
  store i64 %173, ptr %189, align 8, !tbaa !29
  %190 = shl i64 %171, 4
  %191 = getelementptr inbounds i8, ptr %101, i64 %190
  store <2 x double> %176, ptr %191, align 1
  %192 = add i64 %171, 1
  br label %193

193:                                              ; preds = %188, %183
  %194 = phi i64 [ %192, %188 ], [ %171, %183 ]
  %195 = add nsw i64 %170, 1
  %196 = icmp eq i64 %195, %143
  br i1 %196, label %.loopexit3.i, label %.preheader2.i, !llvm.loop !62

.preheader.i:                                     ; preds = %.loopexit3.i, %214
  %197 = phi i64 [ %216, %214 ], [ %140, %.loopexit3.i ]
  %198 = phi i64 [ %215, %214 ], [ %140, %.loopexit3.i ]
  %199 = shl i64 %197, 4
  %200 = getelementptr inbounds i8, ptr %101, i64 %199
  %201 = load <2 x double>, ptr %200, align 1, !noalias !63
  %202 = extractelement <2 x double> %201, i64 0
  %203 = fcmp oeq double %202, 0.000000e+00
  %204 = extractelement <2 x double> %201, i64 1
  %205 = fcmp oeq double %204, 0.000000e+00
  %206 = select i1 %203, i1 %205, i1 false
  br i1 %206, label %214, label %207

207:                                              ; preds = %.preheader.i
  %208 = getelementptr inbounds i64, ptr %94, i64 %197
  %209 = load i64, ptr %208, align 8, !tbaa !29
  %210 = getelementptr inbounds i64, ptr %94, i64 %198
  store i64 %209, ptr %210, align 8, !tbaa !29
  %211 = shl i64 %198, 4
  %212 = getelementptr inbounds i8, ptr %101, i64 %211
  store <2 x double> %201, ptr %212, align 1
  %213 = add i64 %198, 1
  br label %214

214:                                              ; preds = %207, %.preheader.i
  %215 = phi i64 [ %213, %207 ], [ %198, %.preheader.i ]
  %216 = add nsw i64 %197, 1
  %217 = icmp eq i64 %216, %168
  br i1 %217, label %.loopexit1.i, label %.preheader.i, !llvm.loop !66

buchar_sparsematrix_finalize.specialized.1.exit:  ; preds = %entry.buchar_sparsematrix_finalize.specialized.1.exit_crit_edge, %133
  %218 = phi i64 [ %.pre, %entry.buchar_sparsematrix_finalize.specialized.1.exit_crit_edge ], [ %131, %133 ]
  store ptr %53, ptr @__bucle.src.12.matrix_value, align 8
  %219 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.116, i64 noundef %218) #28
  %putchar.i121 = tail call i32 @putchar(i32 10)
  %220 = load ptr, ptr @__bucle.src.12.matrix_value, align 8
  %221 = getelementptr inbounds nuw i8, ptr %220, i64 48
  %222 = load i64, ptr %221, align 8, !tbaa !67
  %223 = getelementptr inbounds nuw i8, ptr %220, i64 24
  %224 = load i64, ptr %223, align 8, !tbaa !68
  %225 = icmp slt i64 %224, 1
  br i1 %225, label %230, label %226

226:                                              ; preds = %buchar_sparsematrix_finalize.specialized.1.exit
  %227 = getelementptr inbounds nuw i8, ptr %220, i64 32
  %228 = load i64, ptr %227, align 8, !tbaa !69
  %229 = icmp sgt i64 %228, 0
  br i1 %229, label %231, label %230

230:                                              ; preds = %226, %buchar_sparsematrix_finalize.specialized.1.exit
  tail call void @buchar_sparse_index_error(i64 noundef 0, i64 noundef 0) #28
  unreachable

231:                                              ; preds = %226
  %232 = load ptr, ptr %220, align 8, !tbaa !34
  %233 = load i64, ptr %232, align 8, !tbaa !29
  %234 = getelementptr i8, ptr %232, i64 8
  %235 = load i64, ptr %234, align 8, !tbaa !29
  %236 = getelementptr inbounds nuw i8, ptr %220, i64 8
  br label %237

237:                                              ; preds = %241, %231
  %238 = phi i64 [ %235, %231 ], [ %251, %241 ]
  %239 = phi i64 [ %233, %231 ], [ %252, %241 ]
  %240 = icmp slt i64 %239, %238
  br i1 %240, label %241, label %.loopexit.i123

241:                                              ; preds = %237
  %242 = sub i64 %238, %239
  %243 = sdiv i64 %242, 2
  %244 = add i64 %243, %239
  %245 = load ptr, ptr %236, align 8, !tbaa !48
  %246 = getelementptr inbounds i64, ptr %245, i64 %244
  %247 = load i64, ptr %246, align 8, !tbaa !29
  %248 = icmp eq i64 %247, 0
  %249 = icmp slt i64 %247, 0
  %250 = add i64 %244, 1
  %251 = select i1 %249, i64 %238, i64 %244
  %252 = select i1 %249, i64 %250, i64 %239
  br i1 %248, label %253, label %237, !llvm.loop !70

253:                                              ; preds = %241
  %254 = icmp sgt i64 %244, -1
  br i1 %254, label %255, label %.loopexit.i123

255:                                              ; preds = %253
  %256 = getelementptr inbounds nuw i8, ptr %220, i64 16
  %257 = load ptr, ptr %256, align 8, !tbaa !49
  %258 = mul i64 %244, %222
  %259 = getelementptr inbounds i8, ptr %257, i64 %258
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %12, ptr align 1 %259, i64 %222, i1 false)
  br label %buchar_sparsematrix_get.exit

.loopexit.i123:                                   ; preds = %237, %253
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %12, i8 0, i64 %222, i1 false)
  br label %buchar_sparsematrix_get.exit

buchar_sparsematrix_get.exit:                     ; preds = %255, %.loopexit.i123
  %.0..0..0..fca.0.load106 = load double, ptr %12, align 8
  %.8..8..8..fca.1.gep108.sroa_idx = getelementptr inbounds nuw i8, ptr %12, i64 8
  %.8..8..8..fca.1.load109 = load double, ptr %.8..8..8..fca.1.gep108.sroa_idx, align 8
  %260 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.0..0..0..fca.0.load106) #28
  %261 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.8..8..8..fca.1.load109) #28
  %putchar.i124 = tail call i32 @putchar(i32 105)
  %putchar.i125 = tail call i32 @putchar(i32 10)
  %262 = load ptr, ptr @__bucle.src.12.matrix_value, align 8
  %263 = getelementptr inbounds nuw i8, ptr %262, i64 48
  %264 = load i64, ptr %263, align 8, !tbaa !67
  %265 = getelementptr inbounds nuw i8, ptr %262, i64 24
  %266 = load i64, ptr %265, align 8, !tbaa !68
  %267 = icmp slt i64 %266, 2
  br i1 %267, label %272, label %268

268:                                              ; preds = %buchar_sparsematrix_get.exit
  %269 = getelementptr inbounds nuw i8, ptr %262, i64 32
  %270 = load i64, ptr %269, align 8, !tbaa !69
  %271 = icmp sgt i64 %270, 2
  br i1 %271, label %273, label %272

272:                                              ; preds = %268, %buchar_sparsematrix_get.exit
  tail call void @buchar_sparse_index_error(i64 noundef 1, i64 noundef 2) #28
  unreachable

273:                                              ; preds = %268
  %274 = load ptr, ptr %262, align 8, !tbaa !34
  %275 = getelementptr inbounds nuw i8, ptr %274, i64 8
  %276 = load i64, ptr %275, align 8, !tbaa !29
  %277 = getelementptr i8, ptr %274, i64 16
  %278 = load i64, ptr %277, align 8, !tbaa !29
  %279 = getelementptr inbounds nuw i8, ptr %262, i64 8
  br label %280

280:                                              ; preds = %284, %273
  %281 = phi i64 [ %278, %273 ], [ %294, %284 ]
  %282 = phi i64 [ %276, %273 ], [ %295, %284 ]
  %283 = icmp slt i64 %282, %281
  br i1 %283, label %284, label %.loopexit.i127

284:                                              ; preds = %280
  %285 = sub i64 %281, %282
  %286 = sdiv i64 %285, 2
  %287 = add i64 %286, %282
  %288 = load ptr, ptr %279, align 8, !tbaa !48
  %289 = getelementptr inbounds i64, ptr %288, i64 %287
  %290 = load i64, ptr %289, align 8, !tbaa !29
  %291 = icmp eq i64 %290, 2
  %292 = icmp slt i64 %290, 2
  %293 = add i64 %287, 1
  %294 = select i1 %292, i64 %281, i64 %287
  %295 = select i1 %292, i64 %293, i64 %282
  br i1 %291, label %296, label %280, !llvm.loop !70

296:                                              ; preds = %284
  %297 = icmp sgt i64 %287, -1
  br i1 %297, label %298, label %.loopexit.i127

298:                                              ; preds = %296
  %299 = getelementptr inbounds nuw i8, ptr %262, i64 16
  %300 = load ptr, ptr %299, align 8, !tbaa !49
  %301 = mul i64 %287, %264
  %302 = getelementptr inbounds i8, ptr %300, i64 %301
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %13, ptr align 1 %302, i64 %264, i1 false)
  br label %buchar_sparsematrix_get.exit128

.loopexit.i127:                                   ; preds = %280, %296
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %13, i8 0, i64 %264, i1 false)
  br label %buchar_sparsematrix_get.exit128

buchar_sparsematrix_get.exit128:                  ; preds = %298, %.loopexit.i127
  %.0..0..0..fca.0.load100 = load double, ptr %13, align 8
  %.8..8..8..fca.1.gep102.sroa_idx = getelementptr inbounds nuw i8, ptr %13, i64 8
  %.8..8..8..fca.1.load103 = load double, ptr %.8..8..8..fca.1.gep102.sroa_idx, align 8
  %303 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.0..0..0..fca.0.load100) #28
  %304 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.8..8..8..fca.1.load103) #28
  %putchar.i129 = tail call i32 @putchar(i32 105)
  %putchar.i130 = tail call i32 @putchar(i32 10)
  %305 = load ptr, ptr @__bucle.src.12.matrix_value, align 8
  %306 = getelementptr inbounds nuw i8, ptr %305, i64 48
  %307 = load i64, ptr %306, align 8, !tbaa !67
  %308 = getelementptr inbounds nuw i8, ptr %305, i64 24
  %309 = load i64, ptr %308, align 8, !tbaa !68
  %310 = icmp slt i64 %309, 3
  br i1 %310, label %315, label %311

311:                                              ; preds = %buchar_sparsematrix_get.exit128
  %312 = getelementptr inbounds nuw i8, ptr %305, i64 32
  %313 = load i64, ptr %312, align 8, !tbaa !69
  %314 = icmp sgt i64 %313, 1
  br i1 %314, label %316, label %315

315:                                              ; preds = %311, %buchar_sparsematrix_get.exit128
  tail call void @buchar_sparse_index_error(i64 noundef 2, i64 noundef 1) #28
  unreachable

316:                                              ; preds = %311
  %317 = load ptr, ptr %305, align 8, !tbaa !34
  %318 = getelementptr inbounds nuw i8, ptr %317, i64 16
  %319 = load i64, ptr %318, align 8, !tbaa !29
  %320 = getelementptr i8, ptr %317, i64 24
  %321 = load i64, ptr %320, align 8, !tbaa !29
  %322 = getelementptr inbounds nuw i8, ptr %305, i64 8
  br label %323

323:                                              ; preds = %327, %316
  %324 = phi i64 [ %321, %316 ], [ %337, %327 ]
  %325 = phi i64 [ %319, %316 ], [ %338, %327 ]
  %326 = icmp slt i64 %325, %324
  br i1 %326, label %327, label %.loopexit.i132

327:                                              ; preds = %323
  %328 = sub i64 %324, %325
  %329 = sdiv i64 %328, 2
  %330 = add i64 %329, %325
  %331 = load ptr, ptr %322, align 8, !tbaa !48
  %332 = getelementptr inbounds i64, ptr %331, i64 %330
  %333 = load i64, ptr %332, align 8, !tbaa !29
  %334 = icmp eq i64 %333, 1
  %335 = icmp slt i64 %333, 1
  %336 = add i64 %330, 1
  %337 = select i1 %335, i64 %324, i64 %330
  %338 = select i1 %335, i64 %336, i64 %325
  br i1 %334, label %339, label %323, !llvm.loop !70

339:                                              ; preds = %327
  %340 = icmp sgt i64 %330, -1
  br i1 %340, label %341, label %.loopexit.i132

341:                                              ; preds = %339
  %342 = getelementptr inbounds nuw i8, ptr %305, i64 16
  %343 = load ptr, ptr %342, align 8, !tbaa !49
  %344 = mul i64 %330, %307
  %345 = getelementptr inbounds i8, ptr %343, i64 %344
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %14, ptr align 1 %345, i64 %307, i1 false)
  br label %buchar_sparsematrix_get.exit133

.loopexit.i132:                                   ; preds = %323, %339
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %14, i8 0, i64 %307, i1 false)
  br label %buchar_sparsematrix_get.exit133

buchar_sparsematrix_get.exit133:                  ; preds = %341, %.loopexit.i132
  %.0..0..0..fca.0.load94 = load double, ptr %14, align 8
  %.8..8..8..fca.1.gep96.sroa_idx = getelementptr inbounds nuw i8, ptr %14, i64 8
  %.8..8..8..fca.1.load97 = load double, ptr %.8..8..8..fca.1.gep96.sroa_idx, align 8
  %346 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.0..0..0..fca.0.load94) #28
  %347 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.8..8..8..fca.1.load97) #28
  %putchar.i134 = tail call i32 @putchar(i32 105)
  %putchar.i135 = tail call i32 @putchar(i32 10)
  %348 = load ptr, ptr @__bucle.src.12.matrix_value, align 8
  store <2 x double> <double 6.000000e+00, double 0.000000e+00>, ptr %.sroa.0592, align 16
  %349 = getelementptr inbounds nuw i8, ptr %348, i64 48
  %350 = load i64, ptr %349, align 8, !tbaa !67
  %351 = getelementptr inbounds nuw i8, ptr %348, i64 24
  %352 = load i64, ptr %351, align 8, !tbaa !68
  %353 = icmp slt i64 %352, 2
  br i1 %353, label %358, label %354

354:                                              ; preds = %buchar_sparsematrix_get.exit133
  %355 = getelementptr inbounds nuw i8, ptr %348, i64 32
  %356 = load i64, ptr %355, align 8, !tbaa !69
  %357 = icmp sgt i64 %356, 2
  br i1 %357, label %359, label %358

358:                                              ; preds = %354, %buchar_sparsematrix_get.exit133
  tail call void @buchar_sparse_index_error(i64 noundef 1, i64 noundef 2) #28
  unreachable

359:                                              ; preds = %354
  %360 = load ptr, ptr %348, align 8, !tbaa !34
  %361 = getelementptr inbounds nuw i8, ptr %360, i64 8
  %362 = load i64, ptr %361, align 8, !tbaa !29
  %363 = getelementptr i8, ptr %360, i64 16
  %364 = load i64, ptr %363, align 8, !tbaa !29
  %365 = getelementptr inbounds nuw i8, ptr %348, i64 8
  br label %366

366:                                              ; preds = %370, %359
  %367 = phi i64 [ %364, %359 ], [ %380, %370 ]
  %368 = phi i64 [ %362, %359 ], [ %381, %370 ]
  %369 = icmp slt i64 %368, %367
  br i1 %369, label %370, label %.loopexit.i137

370:                                              ; preds = %366
  %371 = sub i64 %367, %368
  %372 = sdiv i64 %371, 2
  %373 = add i64 %372, %368
  %374 = load ptr, ptr %365, align 8, !tbaa !48
  %375 = getelementptr inbounds i64, ptr %374, i64 %373
  %376 = load i64, ptr %375, align 8, !tbaa !29
  %377 = icmp eq i64 %376, 2
  %378 = icmp slt i64 %376, 2
  %379 = add i64 %373, 1
  %380 = select i1 %378, i64 %367, i64 %373
  %381 = select i1 %378, i64 %379, i64 %368
  br i1 %377, label %382, label %366, !llvm.loop !71

382:                                              ; preds = %370
  %383 = icmp slt i64 %373, 0
  br i1 %383, label %.loopexit.i137, label %buchar_sparsematrix_update.exit

.loopexit.i137:                                   ; preds = %366, %382
  tail call void @buchar_sparse_absent_error(i64 noundef 1, i64 noundef 2) #28
  unreachable

buchar_sparsematrix_update.exit:                  ; preds = %382
  %384 = getelementptr inbounds nuw i8, ptr %348, i64 16
  %385 = load ptr, ptr %384, align 8, !tbaa !49
  %386 = mul i64 %373, %350
  %387 = getelementptr inbounds i8, ptr %385, i64 %386
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %387, ptr nonnull readonly align 16 %.sroa.0592, i64 %350, i1 false)
  %388 = load ptr, ptr @__bucle.src.12.matrix_value, align 8
  %389 = getelementptr inbounds nuw i8, ptr %388, i64 48
  %390 = load i64, ptr %389, align 8, !tbaa !67
  %391 = getelementptr inbounds nuw i8, ptr %388, i64 24
  %392 = load i64, ptr %391, align 8, !tbaa !68
  %393 = icmp slt i64 %392, 2
  br i1 %393, label %398, label %394

394:                                              ; preds = %buchar_sparsematrix_update.exit
  %395 = getelementptr inbounds nuw i8, ptr %388, i64 32
  %396 = load i64, ptr %395, align 8, !tbaa !69
  %397 = icmp sgt i64 %396, 2
  br i1 %397, label %399, label %398

398:                                              ; preds = %394, %buchar_sparsematrix_update.exit
  tail call void @buchar_sparse_index_error(i64 noundef 1, i64 noundef 2) #28
  unreachable

399:                                              ; preds = %394
  %400 = load ptr, ptr %388, align 8, !tbaa !34
  %401 = getelementptr inbounds nuw i8, ptr %400, i64 8
  %402 = load i64, ptr %401, align 8, !tbaa !29
  %403 = getelementptr i8, ptr %400, i64 16
  %404 = load i64, ptr %403, align 8, !tbaa !29
  %405 = getelementptr inbounds nuw i8, ptr %388, i64 8
  br label %406

406:                                              ; preds = %410, %399
  %407 = phi i64 [ %404, %399 ], [ %420, %410 ]
  %408 = phi i64 [ %402, %399 ], [ %421, %410 ]
  %409 = icmp slt i64 %408, %407
  br i1 %409, label %410, label %.loopexit.i139

410:                                              ; preds = %406
  %411 = sub i64 %407, %408
  %412 = sdiv i64 %411, 2
  %413 = add i64 %412, %408
  %414 = load ptr, ptr %405, align 8, !tbaa !48
  %415 = getelementptr inbounds i64, ptr %414, i64 %413
  %416 = load i64, ptr %415, align 8, !tbaa !29
  %417 = icmp eq i64 %416, 2
  %418 = icmp slt i64 %416, 2
  %419 = add i64 %413, 1
  %420 = select i1 %418, i64 %407, i64 %413
  %421 = select i1 %418, i64 %419, i64 %408
  br i1 %417, label %422, label %406, !llvm.loop !70

422:                                              ; preds = %410
  %423 = icmp sgt i64 %413, -1
  br i1 %423, label %424, label %.loopexit.i139

424:                                              ; preds = %422
  %425 = getelementptr inbounds nuw i8, ptr %388, i64 16
  %426 = load ptr, ptr %425, align 8, !tbaa !49
  %427 = mul i64 %413, %390
  %428 = getelementptr inbounds i8, ptr %426, i64 %427
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %15, ptr align 1 %428, i64 %390, i1 false)
  br label %buchar_sparsematrix_get.exit140

.loopexit.i139:                                   ; preds = %406, %422
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %15, i8 0, i64 %390, i1 false)
  br label %buchar_sparsematrix_get.exit140

buchar_sparsematrix_get.exit140:                  ; preds = %424, %.loopexit.i139
  %.0..0..0..fca.0.load88 = load double, ptr %15, align 8
  %.8..8..8..fca.1.gep90.sroa_idx = getelementptr inbounds nuw i8, ptr %15, i64 8
  %.8..8..8..fca.1.load91 = load double, ptr %.8..8..8..fca.1.gep90.sroa_idx, align 8
  %429 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.0..0..0..fca.0.load88) #28
  %430 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.8..8..8..fca.1.load91) #28
  %putchar.i141 = tail call i32 @putchar(i32 105)
  %putchar.i142 = tail call i32 @putchar(i32 10)
  %431 = load ptr, ptr @__bucle.src.12.matrix_value, align 8
  %432 = tail call ptr @buchar_sparsematrix_clone(ptr %431)
  store ptr %432, ptr @__bucle.src.6.copied, align 8
  store <2 x double> <double 7.000000e+00, double 8.000000e+00>, ptr %.sroa.0, align 16
  %433 = getelementptr inbounds nuw i8, ptr %432, i64 48
  %434 = load i64, ptr %433, align 8, !tbaa !67
  %435 = getelementptr inbounds nuw i8, ptr %432, i64 24
  %436 = load i64, ptr %435, align 8, !tbaa !68
  %437 = icmp slt i64 %436, 1
  br i1 %437, label %442, label %438

438:                                              ; preds = %buchar_sparsematrix_get.exit140
  %439 = getelementptr inbounds nuw i8, ptr %432, i64 32
  %440 = load i64, ptr %439, align 8, !tbaa !69
  %441 = icmp sgt i64 %440, 0
  br i1 %441, label %443, label %442

442:                                              ; preds = %438, %buchar_sparsematrix_get.exit140
  tail call void @buchar_sparse_index_error(i64 noundef 0, i64 noundef 0) #28
  unreachable

443:                                              ; preds = %438
  %444 = load ptr, ptr %432, align 8, !tbaa !34
  %445 = load i64, ptr %444, align 8, !tbaa !29
  %446 = getelementptr i8, ptr %444, i64 8
  %447 = load i64, ptr %446, align 8, !tbaa !29
  %448 = getelementptr inbounds nuw i8, ptr %432, i64 8
  br label %449

449:                                              ; preds = %453, %443
  %450 = phi i64 [ %447, %443 ], [ %463, %453 ]
  %451 = phi i64 [ %445, %443 ], [ %464, %453 ]
  %452 = icmp slt i64 %451, %450
  br i1 %452, label %453, label %.loopexit.i144

453:                                              ; preds = %449
  %454 = sub i64 %450, %451
  %455 = sdiv i64 %454, 2
  %456 = add i64 %455, %451
  %457 = load ptr, ptr %448, align 8, !tbaa !48
  %458 = getelementptr inbounds i64, ptr %457, i64 %456
  %459 = load i64, ptr %458, align 8, !tbaa !29
  %460 = icmp eq i64 %459, 0
  %461 = icmp slt i64 %459, 0
  %462 = add i64 %456, 1
  %463 = select i1 %461, i64 %450, i64 %456
  %464 = select i1 %461, i64 %462, i64 %451
  br i1 %460, label %465, label %449, !llvm.loop !71

465:                                              ; preds = %453
  %466 = icmp slt i64 %456, 0
  br i1 %466, label %.loopexit.i144, label %buchar_sparsematrix_update.exit145

.loopexit.i144:                                   ; preds = %449, %465
  tail call void @buchar_sparse_absent_error(i64 noundef 0, i64 noundef 0) #28
  unreachable

buchar_sparsematrix_update.exit145:               ; preds = %465
  %467 = getelementptr inbounds nuw i8, ptr %432, i64 16
  %468 = load ptr, ptr %467, align 8, !tbaa !49
  %469 = mul i64 %456, %434
  %470 = getelementptr inbounds i8, ptr %468, i64 %469
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %470, ptr nonnull readonly align 16 %.sroa.0, i64 %434, i1 false)
  %471 = load ptr, ptr @__bucle.src.12.matrix_value, align 8
  %472 = getelementptr inbounds nuw i8, ptr %471, i64 48
  %473 = load i64, ptr %472, align 8, !tbaa !67
  %474 = getelementptr inbounds nuw i8, ptr %471, i64 24
  %475 = load i64, ptr %474, align 8, !tbaa !68
  %476 = icmp slt i64 %475, 1
  br i1 %476, label %481, label %477

477:                                              ; preds = %buchar_sparsematrix_update.exit145
  %478 = getelementptr inbounds nuw i8, ptr %471, i64 32
  %479 = load i64, ptr %478, align 8, !tbaa !69
  %480 = icmp sgt i64 %479, 0
  br i1 %480, label %482, label %481

481:                                              ; preds = %477, %buchar_sparsematrix_update.exit145
  tail call void @buchar_sparse_index_error(i64 noundef 0, i64 noundef 0) #28
  unreachable

482:                                              ; preds = %477
  %483 = load ptr, ptr %471, align 8, !tbaa !34
  %484 = load i64, ptr %483, align 8, !tbaa !29
  %485 = getelementptr i8, ptr %483, i64 8
  %486 = load i64, ptr %485, align 8, !tbaa !29
  %487 = getelementptr inbounds nuw i8, ptr %471, i64 8
  br label %488

488:                                              ; preds = %492, %482
  %489 = phi i64 [ %486, %482 ], [ %502, %492 ]
  %490 = phi i64 [ %484, %482 ], [ %503, %492 ]
  %491 = icmp slt i64 %490, %489
  br i1 %491, label %492, label %.loopexit.i147

492:                                              ; preds = %488
  %493 = sub i64 %489, %490
  %494 = sdiv i64 %493, 2
  %495 = add i64 %494, %490
  %496 = load ptr, ptr %487, align 8, !tbaa !48
  %497 = getelementptr inbounds i64, ptr %496, i64 %495
  %498 = load i64, ptr %497, align 8, !tbaa !29
  %499 = icmp eq i64 %498, 0
  %500 = icmp slt i64 %498, 0
  %501 = add i64 %495, 1
  %502 = select i1 %500, i64 %489, i64 %495
  %503 = select i1 %500, i64 %501, i64 %490
  br i1 %499, label %504, label %488, !llvm.loop !70

504:                                              ; preds = %492
  %505 = icmp sgt i64 %495, -1
  br i1 %505, label %506, label %.loopexit.i147

506:                                              ; preds = %504
  %507 = getelementptr inbounds nuw i8, ptr %471, i64 16
  %508 = load ptr, ptr %507, align 8, !tbaa !49
  %509 = mul i64 %495, %473
  %510 = getelementptr inbounds i8, ptr %508, i64 %509
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %16, ptr align 1 %510, i64 %473, i1 false)
  br label %buchar_sparsematrix_get.exit148

.loopexit.i147:                                   ; preds = %488, %504
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %16, i8 0, i64 %473, i1 false)
  br label %buchar_sparsematrix_get.exit148

buchar_sparsematrix_get.exit148:                  ; preds = %506, %.loopexit.i147
  %.0..0..0..fca.0.load82 = load double, ptr %16, align 8
  %.8..8..8..fca.1.gep84.sroa_idx = getelementptr inbounds nuw i8, ptr %16, i64 8
  %.8..8..8..fca.1.load85 = load double, ptr %.8..8..8..fca.1.gep84.sroa_idx, align 8
  %511 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.0..0..0..fca.0.load82) #28
  %512 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.8..8..8..fca.1.load85) #28
  %putchar.i149 = tail call i32 @putchar(i32 105)
  %putchar.i150 = tail call i32 @putchar(i32 10)
  %513 = load ptr, ptr @__bucle.src.6.copied, align 8
  %514 = getelementptr inbounds nuw i8, ptr %513, i64 48
  %515 = load i64, ptr %514, align 8, !tbaa !67
  %516 = getelementptr inbounds nuw i8, ptr %513, i64 24
  %517 = load i64, ptr %516, align 8, !tbaa !68
  %518 = icmp slt i64 %517, 1
  br i1 %518, label %523, label %519

519:                                              ; preds = %buchar_sparsematrix_get.exit148
  %520 = getelementptr inbounds nuw i8, ptr %513, i64 32
  %521 = load i64, ptr %520, align 8, !tbaa !69
  %522 = icmp sgt i64 %521, 0
  br i1 %522, label %524, label %523

523:                                              ; preds = %519, %buchar_sparsematrix_get.exit148
  tail call void @buchar_sparse_index_error(i64 noundef 0, i64 noundef 0) #28
  unreachable

524:                                              ; preds = %519
  %525 = load ptr, ptr %513, align 8, !tbaa !34
  %526 = load i64, ptr %525, align 8, !tbaa !29
  %527 = getelementptr i8, ptr %525, i64 8
  %528 = load i64, ptr %527, align 8, !tbaa !29
  %529 = getelementptr inbounds nuw i8, ptr %513, i64 8
  br label %530

530:                                              ; preds = %534, %524
  %531 = phi i64 [ %528, %524 ], [ %544, %534 ]
  %532 = phi i64 [ %526, %524 ], [ %545, %534 ]
  %533 = icmp slt i64 %532, %531
  br i1 %533, label %534, label %.loopexit.i152

534:                                              ; preds = %530
  %535 = sub i64 %531, %532
  %536 = sdiv i64 %535, 2
  %537 = add i64 %536, %532
  %538 = load ptr, ptr %529, align 8, !tbaa !48
  %539 = getelementptr inbounds i64, ptr %538, i64 %537
  %540 = load i64, ptr %539, align 8, !tbaa !29
  %541 = icmp eq i64 %540, 0
  %542 = icmp slt i64 %540, 0
  %543 = add i64 %537, 1
  %544 = select i1 %542, i64 %531, i64 %537
  %545 = select i1 %542, i64 %543, i64 %532
  br i1 %541, label %546, label %530, !llvm.loop !70

546:                                              ; preds = %534
  %547 = icmp sgt i64 %537, -1
  br i1 %547, label %548, label %.loopexit.i152

548:                                              ; preds = %546
  %549 = getelementptr inbounds nuw i8, ptr %513, i64 16
  %550 = load ptr, ptr %549, align 8, !tbaa !49
  %551 = mul i64 %537, %515
  %552 = getelementptr inbounds i8, ptr %550, i64 %551
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %17, ptr align 1 %552, i64 %515, i1 false)
  br label %buchar_sparsematrix_get.exit153

.loopexit.i152:                                   ; preds = %530, %546
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %17, i8 0, i64 %515, i1 false)
  br label %buchar_sparsematrix_get.exit153

buchar_sparsematrix_get.exit153:                  ; preds = %548, %.loopexit.i152
  %.0..0..0..fca.0.load76 = load double, ptr %17, align 8
  %.8..8..8..fca.1.gep78.sroa_idx = getelementptr inbounds nuw i8, ptr %17, i64 8
  %.8..8..8..fca.1.load79 = load double, ptr %.8..8..8..fca.1.gep78.sroa_idx, align 8
  %553 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.0..0..0..fca.0.load76) #28
  %554 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.8..8..8..fca.1.load79) #28
  %putchar.i154 = tail call i32 @putchar(i32 105)
  %putchar.i155 = tail call i32 @putchar(i32 10)
  store i64 2, ptr %18, align 8
  %555 = call noundef nonnull align 8 dereferenceable(48) ptr @buchar_dynarray_new_shaped(i64 1, i64 16, ptr nonnull %18)
  %556 = load ptr, ptr %555, align 8, !tbaa !72
  %557 = getelementptr inbounds nuw i8, ptr %555, i64 24
  store <2 x double> <double 9.000000e+00, double 1.000000e+01>, ptr %556, align 8
  %558 = load ptr, ptr %555, align 8, !tbaa !72
  %559 = load i64, ptr %557, align 8, !tbaa !73
  %560 = getelementptr inbounds i8, ptr %558, i64 %559
  store <2 x double> <double 1.100000e+01, double 0.000000e+00>, ptr %560, align 8
  store ptr %555, ptr @__bucle.src.12.replacements, align 8
  %561 = load ptr, ptr @__bucle.src.6.copied, align 8
  %562 = load ptr, ptr %555, align 8, !tbaa !72
  %563 = getelementptr inbounds nuw i8, ptr %555, i64 40
  %564 = load i64, ptr %563, align 8, !tbaa !73
  %565 = getelementptr inbounds nuw i8, ptr %561, i64 40
  %566 = load i64, ptr %565, align 8, !tbaa !31
  %567 = icmp eq i64 %564, %566
  br i1 %567, label %569, label %568

568:                                              ; preds = %buchar_sparsematrix_get.exit153
  tail call void @buchar_linalg_extent_error(ptr noundef nonnull @.str.5.83, ptr noundef nonnull @.str.6.84, i64 noundef %566, i64 noundef %564) #28
  unreachable

569:                                              ; preds = %buchar_sparsematrix_get.exit153
  %570 = getelementptr inbounds nuw i8, ptr %561, i64 48
  %571 = load i64, ptr %570, align 8, !tbaa !67
  %572 = icmp sgt i64 %564, 0
  br i1 %572, label %573, label %bucle_arc_retain.exit

573:                                              ; preds = %569
  %574 = getelementptr inbounds nuw i8, ptr %561, i64 16
  %575 = and i64 %564, 1
  %576 = icmp eq i64 %564, 1
  br i1 %576, label %581, label %577

577:                                              ; preds = %573
  %578 = and i64 %564, 9223372036854775806
  br label %587

579:                                              ; preds = %587
  %580 = icmp eq i64 %575, 0
  br i1 %580, label %bucle_arc_retain.exit, label %581

581:                                              ; preds = %579, %573
  %582 = phi i64 [ 0, %573 ], [ %578, %579 ]
  %583 = load ptr, ptr %574, align 8, !tbaa !49
  %584 = mul i64 %582, %571
  %585 = getelementptr inbounds i8, ptr %583, i64 %584
  %586 = getelementptr inbounds i8, ptr %562, i64 %584
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %585, ptr readonly align 1 %586, i64 %571, i1 false)
  br label %bucle_arc_retain.exit

587:                                              ; preds = %587, %577
  %588 = phi i64 [ 0, %577 ], [ %598, %587 ]
  %589 = load ptr, ptr %574, align 8, !tbaa !49
  %590 = mul i64 %588, %571
  %591 = getelementptr inbounds i8, ptr %589, i64 %590
  %592 = getelementptr inbounds i8, ptr %562, i64 %590
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %591, ptr readonly align 1 %592, i64 %571, i1 false)
  %593 = or disjoint i64 %588, 1
  %594 = load ptr, ptr %574, align 8, !tbaa !49
  %595 = mul i64 %593, %571
  %596 = getelementptr inbounds i8, ptr %594, i64 %595
  %597 = getelementptr inbounds i8, ptr %562, i64 %595
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %596, ptr readonly align 1 %597, i64 %571, i1 false)
  %598 = add nuw i64 %588, 2
  %599 = icmp eq i64 %598, %578
  br i1 %599, label %579, label %587, !llvm.loop !75

bucle_arc_retain.exit:                            ; preds = %569, %579, %581
  %600 = load ptr, ptr @__bucle.src.6.copied, align 8
  %601 = getelementptr inbounds nuw i8, ptr %600, i64 40
  %602 = load i64, ptr %601, align 8, !tbaa !31
  %hdr.i = getelementptr i8, ptr %600, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 8
  %603 = add i64 %rc.i, 1
  store i64 %603, ptr %hdr.i, align 8
  %604 = icmp sgt i64 %602, 0
  br i1 %604, label %foreach.element2.preheader, label %do_release.i

foreach.element2.preheader:                       ; preds = %bucle_arc_retain.exit
  %605 = getelementptr inbounds nuw i8, ptr %600, i64 24
  %606 = getelementptr inbounds nuw i8, ptr %600, i64 16
  %607 = getelementptr inbounds nuw i8, ptr %600, i64 48
  %608 = getelementptr inbounds nuw i8, ptr %600, i64 8
  %.8..8..8..fca.1.gep70.sroa_idx = getelementptr inbounds nuw i8, ptr %19, i64 8
  br label %foreach.element2

foreach.element2:                                 ; preds = %foreach.element2.preheader, %buchar_sparsematrix_entry_at.exit
  %.0119 = phi i64 [ %638, %buchar_sparsematrix_entry_at.exit ], [ 0, %foreach.element2.preheader ]
  %609 = load i64, ptr %605, align 8, !tbaa !68
  %610 = icmp sgt i64 %609, 0
  br i1 %610, label %611, label %buchar_sparsematrix_entry_at.exit

611:                                              ; preds = %foreach.element2
  %612 = load ptr, ptr %600, align 8, !tbaa !34
  br label %613

613:                                              ; preds = %613, %611
  %614 = phi i64 [ 0, %611 ], [ %624, %613 ]
  %615 = phi i64 [ %609, %611 ], [ %623, %613 ]
  %616 = sub i64 %615, %614
  %617 = sdiv i64 %616, 2
  %618 = add i64 %617, %614
  %619 = add i64 %618, 1
  %620 = getelementptr inbounds i64, ptr %612, i64 %619
  %621 = load i64, ptr %620, align 8, !tbaa !29
  %622 = icmp sgt i64 %621, %.0119
  %623 = select i1 %622, i64 %618, i64 %615
  %624 = select i1 %622, i64 %614, i64 %619
  %625 = icmp slt i64 %624, %623
  br i1 %625, label %613, label %buchar_sparsematrix_entry_at.exit, !llvm.loop !76

buchar_sparsematrix_entry_at.exit:                ; preds = %613, %foreach.element2
  %626 = phi i64 [ 0, %foreach.element2 ], [ %624, %613 ]
  %627 = load ptr, ptr %606, align 8, !tbaa !49
  %628 = load i64, ptr %607, align 8, !tbaa !67
  %629 = mul i64 %628, %.0119
  %630 = getelementptr inbounds i8, ptr %627, i64 %629
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %19, ptr align 1 %630, i64 %628, i1 false)
  %631 = load ptr, ptr %608, align 8, !tbaa !48
  %632 = getelementptr inbounds nuw i64, ptr %631, i64 %.0119
  %633 = load i64, ptr %632, align 8, !tbaa !29
  %634 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.116, i64 noundef %626) #28
  %putchar.i158 = tail call i32 @putchar(i32 10)
  %635 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.116, i64 noundef %633) #28
  %putchar.i159 = tail call i32 @putchar(i32 10)
  %.0..0..0..fca.0.load68 = load double, ptr %19, align 8
  %.8..8..8..fca.1.load71 = load double, ptr %.8..8..8..fca.1.gep70.sroa_idx, align 8
  %636 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.0..0..0..fca.0.load68) #28
  %637 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.8..8..8..fca.1.load71) #28
  %putchar.i160 = tail call i32 @putchar(i32 105)
  %putchar.i161 = tail call i32 @putchar(i32 10)
  %638 = add nuw nsw i64 %.0119, 1
  %exitcond.not = icmp eq i64 %638, %602
  br i1 %exitcond.not, label %do_release.i.loopexit, label %foreach.element2

do_release.i.loopexit:                            ; preds = %buchar_sparsematrix_entry_at.exit
  %rc.i163.pre = load i64, ptr %hdr.i, align 4
  %639 = add i64 %rc.i163.pre, -1
  br label %do_release.i

do_release.i:                                     ; preds = %do_release.i.loopexit, %bucle_arc_retain.exit
  %rc.i163 = phi i64 [ %639, %do_release.i.loopexit ], [ %rc.i, %bucle_arc_retain.exit ]
  store i64 %rc.i163, ptr %hdr.i, align 4
  %640 = icmp eq i64 %rc.i163, 0
  br i1 %640, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %do_release.i
  %tidp.i = getelementptr i8, ptr %600, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %641 = add i32 %tid.i, -1
  %642 = icmp ult i32 %641, 63
  br i1 %642, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %643 = icmp eq ptr %desc.i, null
  br i1 %643, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %644 = icmp eq ptr %dtor.i, null
  br i1 %644, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %600)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @free(ptr %hdr.i)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %do_release.i, %skip_dtor.i
  %645 = tail call ptr @buchar_sparsearray_new(i64 2, i64 8)
  %646 = getelementptr inbounds nuw i8, ptr %645, i64 16
  %647 = load ptr, ptr %646, align 8, !tbaa !24
  store i64 2, ptr %647, align 8, !tbaa !29
  %648 = getelementptr inbounds nuw i8, ptr %647, i64 8
  store i64 2, ptr %648, align 8, !tbaa !29
  store ptr %645, ptr @__bucle.src.8.integers, align 8
  store i64 0, ptr %20, align 8
  %649 = getelementptr inbounds nuw i8, ptr %20, i64 8
  store i64 1, ptr %649, align 8
  store i64 12, ptr %21, align 8
  call void @buchar_sparsearray_add(ptr nonnull %645, ptr nonnull %20, ptr nonnull %21)
  %650 = load ptr, ptr @__bucle.src.8.integers, align 8
  store i64 0, ptr %22, align 8
  %651 = getelementptr inbounds nuw i8, ptr %22, i64 8
  store i64 1, ptr %651, align 8
  store i64 13, ptr %23, align 8
  call void @buchar_sparsearray_add(ptr %650, ptr nonnull %22, ptr nonnull %23)
  %652 = load ptr, ptr @__bucle.src.8.integers, align 8
  %653 = getelementptr inbounds nuw i8, ptr %652, i64 32
  %654 = load i64, ptr %653, align 8, !tbaa !30
  %655 = tail call fastcc ptr @buchar_sparsematrix_new(i64 noundef 2, i64 noundef 2, i64 noundef 16)
  %656 = icmp eq i64 %654, 0
  br i1 %656, label %buchar_sparsematrix_finalize.specialized.2.exit, label %657

657:                                              ; preds = %bucle_arc_release.exit
  %658 = load ptr, ptr %652, align 8, !tbaa !33
  %659 = load ptr, ptr %655, align 8, !tbaa !34
  %660 = icmp sgt i64 %654, 0
  br i1 %660, label %.preheader6.i181, label %.loopexit7.i164

.preheader6.i181:                                 ; preds = %657, %673
  %661 = phi i64 [ %678, %673 ], [ 0, %657 ]
  %662 = shl i64 %661, 4
  %663 = getelementptr inbounds i8, ptr %658, i64 %662
  %664 = load i64, ptr %663, align 8, !tbaa !29
  %665 = icmp sgt i64 %664, -1
  br i1 %665, label %666, label %672

666:                                              ; preds = %.preheader6.i181
  %667 = getelementptr i8, ptr %663, i64 8
  %668 = load i64, ptr %667, align 8, !tbaa !29
  %669 = icmp samesign ult i64 %664, 2
  %670 = icmp ult i64 %668, 2
  %671 = select i1 %669, i1 %670, i1 false
  br i1 %671, label %673, label %672

672:                                              ; preds = %666, %.preheader6.i181
  tail call void @buchar_sparse_coord_error() #28
  unreachable

673:                                              ; preds = %666
  %674 = getelementptr i64, ptr %659, i64 %664
  %675 = getelementptr i8, ptr %674, i64 8
  %676 = load i64, ptr %675, align 8, !tbaa !29
  %677 = add i64 %676, 1
  store i64 %677, ptr %675, align 8, !tbaa !29
  %678 = add nuw nsw i64 %661, 1
  %679 = icmp eq i64 %678, %654
  br i1 %679, label %.loopexit7.i164, label %.preheader6.i181, !llvm.loop !77

.loopexit7.i164:                                  ; preds = %673, %657
  %680 = load i64, ptr %659, align 8, !tbaa !29
  br label %681

681:                                              ; preds = %681, %.loopexit7.i164
  %682 = phi i64 [ %687, %681 ], [ %680, %.loopexit7.i164 ]
  %683 = phi i64 [ %684, %681 ], [ 0, %.loopexit7.i164 ]
  %684 = add nuw nsw i64 %683, 1
  %685 = getelementptr inbounds nuw i64, ptr %659, i64 %684
  %686 = load i64, ptr %685, align 8, !tbaa !29
  %687 = add i64 %686, %682
  store i64 %687, ptr %685, align 8, !tbaa !29
  %688 = icmp eq i64 %684, 2
  br i1 %688, label %689, label %681, !llvm.loop !78

689:                                              ; preds = %681
  %690 = icmp slt i64 %654, 0
  br i1 %690, label %691, label %692

691:                                              ; preds = %689
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.80, i64 noundef %654) #28
  unreachable

692:                                              ; preds = %689
  %693 = icmp samesign ugt i64 %654, 2305843009213693951
  br i1 %693, label %694, label %695

694:                                              ; preds = %692
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.80, i64 noundef %654) #28
  unreachable

695:                                              ; preds = %692
  %696 = tail call ptr @calloc(i64 noundef %654, i64 noundef 8) #29
  %697 = icmp eq ptr %696, null
  br i1 %697, label %698, label %699

698:                                              ; preds = %695
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.80) #28
  unreachable

699:                                              ; preds = %695
  %700 = icmp samesign ugt i64 %654, 1152921504606846975
  br i1 %700, label %701, label %702

701:                                              ; preds = %699
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.80, i64 noundef %654) #28
  unreachable

702:                                              ; preds = %699
  %703 = tail call ptr @calloc(i64 noundef %654, i64 noundef 16) #29
  %704 = icmp eq ptr %703, null
  br i1 %704, label %705, label %706

705:                                              ; preds = %702
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.80) #28
  unreachable

706:                                              ; preds = %702
  %707 = tail call dereferenceable_or_null(24) ptr @calloc(i64 noundef 3, i64 noundef 8) #29
  %708 = icmp eq ptr %707, null
  br i1 %708, label %709, label %710

709:                                              ; preds = %706
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.80) #28
  unreachable

710:                                              ; preds = %706
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(24) %707, ptr noundef nonnull align 1 dereferenceable(24) %659, i64 24, i1 false)
  %711 = getelementptr inbounds nuw i8, ptr %652, i64 8
  %712 = load ptr, ptr %711, align 8, !tbaa !42
  br label %716

.loopexit5.i165:                                  ; preds = %716
  %713 = tail call dereferenceable_or_null(24) ptr @calloc(i64 noundef 3, i64 noundef 8) #29
  %714 = icmp eq ptr %713, null
  br i1 %714, label %715, label %.preheader10.i167

715:                                              ; preds = %.loopexit5.i165
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.80) #28
  unreachable

716:                                              ; preds = %716, %710
  %717 = phi i64 [ 0, %710 ], [ %734, %716 ]
  %718 = shl i64 %717, 4
  %719 = getelementptr inbounds i8, ptr %658, i64 %718
  %720 = load i64, ptr %719, align 8, !tbaa !29
  %721 = getelementptr inbounds i64, ptr %707, i64 %720
  %722 = load i64, ptr %721, align 8, !tbaa !29
  %723 = add i64 %722, 1
  store i64 %723, ptr %721, align 8, !tbaa !29
  %724 = getelementptr i8, ptr %719, i64 8
  %725 = load i64, ptr %724, align 8, !tbaa !29
  %726 = getelementptr inbounds i64, ptr %696, i64 %722
  store i64 %725, ptr %726, align 8, !tbaa !29
  %727 = shl i64 %717, 3
  %728 = getelementptr inbounds i8, ptr %712, i64 %727
  %729 = load i64, ptr %728, align 1, !noalias !79
  %730 = sitofp i64 %729 to double
  %731 = shl i64 %722, 4
  %732 = getelementptr inbounds i8, ptr %703, i64 %731
  store double %730, ptr %732, align 1
  %733 = getelementptr inbounds nuw i8, ptr %732, i64 8
  store double 0.000000e+00, ptr %733, align 1
  %734 = add nuw nsw i64 %717, 1
  %735 = icmp eq i64 %734, %654
  br i1 %735, label %.loopexit5.i165, label %716, !llvm.loop !82

.loopexit1.i169:                                  ; preds = %819, %.loopexit3.i168
  %736 = phi i64 [ %745, %.loopexit3.i168 ], [ %820, %819 ]
  %737 = icmp eq i64 %746, 2
  br i1 %737, label %738, label %.preheader10.i167, !llvm.loop !83

738:                                              ; preds = %.loopexit1.i169
  %739 = getelementptr inbounds nuw i8, ptr %713, i64 16
  store i64 %736, ptr %739, align 8, !tbaa !29
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(24) %659, ptr noundef nonnull align 1 dereferenceable(24) %713, i64 24, i1 false)
  tail call void @free(ptr noundef %713)
  tail call void @free(ptr noundef %707)
  %740 = getelementptr inbounds nuw i8, ptr %655, i64 8
  store ptr %696, ptr %740, align 8, !tbaa !48
  %741 = getelementptr inbounds nuw i8, ptr %655, i64 16
  store ptr %703, ptr %741, align 8, !tbaa !49
  %742 = getelementptr inbounds nuw i8, ptr %655, i64 40
  store i64 %736, ptr %742, align 8, !tbaa !31
  br label %buchar_sparsematrix_finalize.specialized.2.exit

.preheader10.i167:                                ; preds = %.loopexit5.i165, %.loopexit1.i169
  %743 = phi i64 [ %748, %.loopexit1.i169 ], [ %680, %.loopexit5.i165 ]
  %744 = phi i64 [ 1, %.loopexit1.i169 ], [ 0, %.loopexit5.i165 ]
  %745 = phi i64 [ %736, %.loopexit1.i169 ], [ 0, %.loopexit5.i165 ]
  %746 = add nuw nsw i64 %744, 1
  %747 = getelementptr inbounds nuw i64, ptr %659, i64 %746
  %748 = load i64, ptr %747, align 8, !tbaa !29
  %749 = getelementptr inbounds nuw i64, ptr %713, i64 %744
  store i64 %745, ptr %749, align 8, !tbaa !29
  %750 = icmp slt i64 %743, %748
  br i1 %750, label %.preheader4.i174, label %.loopexit3.i168

.preheader4.i174:                                 ; preds = %.preheader10.i167, %.loopexit.i175
  %751 = phi i64 [ %771, %.loopexit.i175 ], [ %743, %.preheader10.i167 ]
  %752 = icmp sgt i64 %751, %743
  br i1 %752, label %753, label %.loopexit.i175

753:                                              ; preds = %.preheader4.i174
  %754 = getelementptr inbounds i64, ptr %696, i64 %751
  %755 = load i64, ptr %754, align 8, !tbaa !29
  br label %756

756:                                              ; preds = %762, %753
  %757 = phi i64 [ %758, %762 ], [ %751, %753 ]
  %758 = add nsw i64 %757, -1
  %759 = getelementptr inbounds i64, ptr %696, i64 %758
  %760 = load i64, ptr %759, align 8, !tbaa !29
  %761 = icmp slt i64 %755, %760
  br i1 %761, label %762, label %.loopexit.i175

762:                                              ; preds = %756
  %763 = getelementptr inbounds i64, ptr %696, i64 %757
  store i64 %760, ptr %763, align 8, !tbaa !29
  store i64 %755, ptr %759, align 8, !tbaa !29
  %764 = shl i64 %757, 4
  %765 = getelementptr inbounds i8, ptr %703, i64 %764
  %766 = shl i64 %758, 4
  %767 = getelementptr inbounds i8, ptr %703, i64 %766
  %768 = load <2 x i64>, ptr %767, align 1, !noalias !50
  %769 = load <2 x i64>, ptr %765, align 1, !noalias !84
  store <2 x i64> %768, ptr %765, align 1
  store <2 x i64> %769, ptr %767, align 1
  %770 = icmp sgt i64 %758, %743
  br i1 %770, label %756, label %.loopexit.i175, !llvm.loop !87

.loopexit.i175:                                   ; preds = %756, %762, %.preheader4.i174
  %771 = add nsw i64 %751, 1
  %772 = icmp eq i64 %771, %748
  br i1 %772, label %.preheader2.i177, label %.preheader4.i174, !llvm.loop !88

.loopexit3.i168:                                  ; preds = %798, %.preheader10.i167
  %773 = phi i64 [ %745, %.preheader10.i167 ], [ %799, %798 ]
  %774 = icmp slt i64 %745, %773
  br i1 %774, label %.preheader.i171, label %.loopexit1.i169

.preheader2.i177:                                 ; preds = %.loopexit.i175, %798
  %775 = phi i64 [ %800, %798 ], [ %743, %.loopexit.i175 ]
  %776 = phi i64 [ %799, %798 ], [ %745, %.loopexit.i175 ]
  %777 = getelementptr inbounds i64, ptr %696, i64 %775
  %778 = load i64, ptr %777, align 8, !tbaa !29
  %779 = shl i64 %775, 4
  %780 = getelementptr inbounds i8, ptr %703, i64 %779
  %781 = load <2 x double>, ptr %780, align 1, !noalias !89
  %782 = icmp sgt i64 %776, %745
  br i1 %782, label %783, label %793

783:                                              ; preds = %.preheader2.i177
  %784 = add nsw i64 %776, -1
  %785 = getelementptr inbounds i64, ptr %696, i64 %784
  %786 = load i64, ptr %785, align 8, !tbaa !29
  %787 = icmp eq i64 %786, %778
  br i1 %787, label %788, label %793

788:                                              ; preds = %783
  %789 = shl i64 %784, 4
  %790 = getelementptr inbounds i8, ptr %703, i64 %789
  %791 = load <2 x double>, ptr %790, align 1, !noalias !92
  %792 = fadd <2 x double> %781, %791
  store <2 x double> %792, ptr %790, align 1
  br label %798

793:                                              ; preds = %783, %.preheader2.i177
  %794 = getelementptr inbounds i64, ptr %696, i64 %776
  store i64 %778, ptr %794, align 8, !tbaa !29
  %795 = shl i64 %776, 4
  %796 = getelementptr inbounds i8, ptr %703, i64 %795
  store <2 x double> %781, ptr %796, align 1
  %797 = add i64 %776, 1
  br label %798

798:                                              ; preds = %793, %788
  %799 = phi i64 [ %797, %793 ], [ %776, %788 ]
  %800 = add nsw i64 %775, 1
  %801 = icmp eq i64 %800, %748
  br i1 %801, label %.loopexit3.i168, label %.preheader2.i177, !llvm.loop !95

.preheader.i171:                                  ; preds = %.loopexit3.i168, %819
  %802 = phi i64 [ %821, %819 ], [ %745, %.loopexit3.i168 ]
  %803 = phi i64 [ %820, %819 ], [ %745, %.loopexit3.i168 ]
  %804 = shl i64 %802, 4
  %805 = getelementptr inbounds i8, ptr %703, i64 %804
  %806 = load <2 x double>, ptr %805, align 1, !noalias !96
  %807 = extractelement <2 x double> %806, i64 0
  %808 = fcmp oeq double %807, 0.000000e+00
  %809 = extractelement <2 x double> %806, i64 1
  %810 = fcmp oeq double %809, 0.000000e+00
  %811 = select i1 %808, i1 %810, i1 false
  br i1 %811, label %819, label %812

812:                                              ; preds = %.preheader.i171
  %813 = getelementptr inbounds i64, ptr %696, i64 %802
  %814 = load i64, ptr %813, align 8, !tbaa !29
  %815 = getelementptr inbounds i64, ptr %696, i64 %803
  store i64 %814, ptr %815, align 8, !tbaa !29
  %816 = shl i64 %803, 4
  %817 = getelementptr inbounds i8, ptr %703, i64 %816
  store <2 x double> %806, ptr %817, align 1
  %818 = add i64 %803, 1
  br label %819

819:                                              ; preds = %812, %.preheader.i171
  %820 = phi i64 [ %818, %812 ], [ %803, %.preheader.i171 ]
  %821 = add nsw i64 %802, 1
  %822 = icmp eq i64 %821, %773
  br i1 %822, label %.loopexit1.i169, label %.preheader.i171, !llvm.loop !99

buchar_sparsematrix_finalize.specialized.2.exit:  ; preds = %bucle_arc_release.exit, %738
  store ptr %655, ptr @__bucle.src.13.from_integers, align 8
  %823 = getelementptr inbounds nuw i8, ptr %655, i64 48
  %824 = load i64, ptr %823, align 8, !tbaa !67
  %825 = getelementptr inbounds nuw i8, ptr %655, i64 24
  %826 = load i64, ptr %825, align 8, !tbaa !68
  %827 = icmp slt i64 %826, 1
  br i1 %827, label %832, label %828

828:                                              ; preds = %buchar_sparsematrix_finalize.specialized.2.exit
  %829 = getelementptr inbounds nuw i8, ptr %655, i64 32
  %830 = load i64, ptr %829, align 8, !tbaa !69
  %831 = icmp sgt i64 %830, 1
  br i1 %831, label %833, label %832

832:                                              ; preds = %828, %buchar_sparsematrix_finalize.specialized.2.exit
  tail call void @buchar_sparse_index_error(i64 noundef 0, i64 noundef 1) #28
  unreachable

833:                                              ; preds = %828
  %834 = load ptr, ptr %655, align 8, !tbaa !34
  %835 = load i64, ptr %834, align 8, !tbaa !29
  %836 = getelementptr i8, ptr %834, i64 8
  %837 = load i64, ptr %836, align 8, !tbaa !29
  %838 = getelementptr inbounds nuw i8, ptr %655, i64 8
  br label %839

839:                                              ; preds = %843, %833
  %840 = phi i64 [ %837, %833 ], [ %853, %843 ]
  %841 = phi i64 [ %835, %833 ], [ %854, %843 ]
  %842 = icmp slt i64 %841, %840
  br i1 %842, label %843, label %.loopexit.i184

843:                                              ; preds = %839
  %844 = sub i64 %840, %841
  %845 = sdiv i64 %844, 2
  %846 = add i64 %845, %841
  %847 = load ptr, ptr %838, align 8, !tbaa !48
  %848 = getelementptr inbounds i64, ptr %847, i64 %846
  %849 = load i64, ptr %848, align 8, !tbaa !29
  %850 = icmp eq i64 %849, 1
  %851 = icmp slt i64 %849, 1
  %852 = add i64 %846, 1
  %853 = select i1 %851, i64 %840, i64 %846
  %854 = select i1 %851, i64 %852, i64 %841
  br i1 %850, label %855, label %839, !llvm.loop !70

855:                                              ; preds = %843
  %856 = icmp sgt i64 %846, -1
  br i1 %856, label %857, label %.loopexit.i184

857:                                              ; preds = %855
  %858 = getelementptr inbounds nuw i8, ptr %655, i64 16
  %859 = load ptr, ptr %858, align 8, !tbaa !49
  %860 = mul i64 %846, %824
  %861 = getelementptr inbounds i8, ptr %859, i64 %860
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %24, ptr align 1 %861, i64 %824, i1 false)
  br label %buchar_sparsematrix_get.exit185

.loopexit.i184:                                   ; preds = %839, %855
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %24, i8 0, i64 %824, i1 false)
  br label %buchar_sparsematrix_get.exit185

buchar_sparsematrix_get.exit185:                  ; preds = %857, %.loopexit.i184
  %.0..0..0..fca.0.load62 = load double, ptr %24, align 8
  %.8..8..8..fca.1.gep64.sroa_idx = getelementptr inbounds nuw i8, ptr %24, i64 8
  %.8..8..8..fca.1.load65 = load double, ptr %.8..8..8..fca.1.gep64.sroa_idx, align 8
  %862 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.0..0..0..fca.0.load62) #28
  %863 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.8..8..8..fca.1.load65) #28
  %putchar.i186 = tail call i32 @putchar(i32 105)
  %putchar.i187 = tail call i32 @putchar(i32 10)
  %864 = tail call ptr @buchar_sparsearray_new(i64 2, i64 8)
  %865 = getelementptr inbounds nuw i8, ptr %864, i64 16
  %866 = load ptr, ptr %865, align 8, !tbaa !24
  store i64 2, ptr %866, align 8, !tbaa !29
  %867 = getelementptr inbounds nuw i8, ptr %866, i64 8
  store i64 2, ptr %867, align 8, !tbaa !29
  store ptr %864, ptr @__bucle.src.5.reals, align 8
  store i64 1, ptr %25, align 8
  %868 = getelementptr inbounds nuw i8, ptr %25, i64 8
  store i64 0, ptr %868, align 8
  store double 1.450000e+01, ptr %26, align 8
  call void @buchar_sparsearray_add(ptr nonnull %864, ptr nonnull %25, ptr nonnull %26)
  %869 = load ptr, ptr @__bucle.src.5.reals, align 8
  %870 = getelementptr inbounds nuw i8, ptr %869, i64 32
  %871 = load i64, ptr %870, align 8, !tbaa !30
  %872 = tail call fastcc ptr @buchar_sparsematrix_new(i64 noundef 2, i64 noundef 2, i64 noundef 16)
  %873 = icmp eq i64 %871, 0
  br i1 %873, label %buchar_sparsematrix_finalize.specialized.3.exit, label %874

874:                                              ; preds = %buchar_sparsematrix_get.exit185
  %875 = load ptr, ptr %869, align 8, !tbaa !33
  %876 = load ptr, ptr %872, align 8, !tbaa !34
  %877 = icmp sgt i64 %871, 0
  br i1 %877, label %.preheader6.i205, label %.loopexit7.i188

.preheader6.i205:                                 ; preds = %874, %890
  %878 = phi i64 [ %895, %890 ], [ 0, %874 ]
  %879 = shl i64 %878, 4
  %880 = getelementptr inbounds i8, ptr %875, i64 %879
  %881 = load i64, ptr %880, align 8, !tbaa !29
  %882 = icmp sgt i64 %881, -1
  br i1 %882, label %883, label %889

883:                                              ; preds = %.preheader6.i205
  %884 = getelementptr i8, ptr %880, i64 8
  %885 = load i64, ptr %884, align 8, !tbaa !29
  %886 = icmp samesign ult i64 %881, 2
  %887 = icmp ult i64 %885, 2
  %888 = select i1 %886, i1 %887, i1 false
  br i1 %888, label %890, label %889

889:                                              ; preds = %883, %.preheader6.i205
  tail call void @buchar_sparse_coord_error() #28
  unreachable

890:                                              ; preds = %883
  %891 = getelementptr i64, ptr %876, i64 %881
  %892 = getelementptr i8, ptr %891, i64 8
  %893 = load i64, ptr %892, align 8, !tbaa !29
  %894 = add i64 %893, 1
  store i64 %894, ptr %892, align 8, !tbaa !29
  %895 = add nuw nsw i64 %878, 1
  %896 = icmp eq i64 %895, %871
  br i1 %896, label %.loopexit7.i188, label %.preheader6.i205, !llvm.loop !100

.loopexit7.i188:                                  ; preds = %890, %874
  %897 = load i64, ptr %876, align 8, !tbaa !29
  br label %898

898:                                              ; preds = %898, %.loopexit7.i188
  %899 = phi i64 [ %904, %898 ], [ %897, %.loopexit7.i188 ]
  %900 = phi i64 [ %901, %898 ], [ 0, %.loopexit7.i188 ]
  %901 = add nuw nsw i64 %900, 1
  %902 = getelementptr inbounds nuw i64, ptr %876, i64 %901
  %903 = load i64, ptr %902, align 8, !tbaa !29
  %904 = add i64 %903, %899
  store i64 %904, ptr %902, align 8, !tbaa !29
  %905 = icmp eq i64 %901, 2
  br i1 %905, label %906, label %898, !llvm.loop !101

906:                                              ; preds = %898
  %907 = icmp slt i64 %871, 0
  br i1 %907, label %908, label %909

908:                                              ; preds = %906
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.80, i64 noundef %871) #28
  unreachable

909:                                              ; preds = %906
  %910 = icmp samesign ugt i64 %871, 2305843009213693951
  br i1 %910, label %911, label %912

911:                                              ; preds = %909
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.80, i64 noundef %871) #28
  unreachable

912:                                              ; preds = %909
  %913 = tail call ptr @calloc(i64 noundef %871, i64 noundef 8) #29
  %914 = icmp eq ptr %913, null
  br i1 %914, label %915, label %916

915:                                              ; preds = %912
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.80) #28
  unreachable

916:                                              ; preds = %912
  %917 = icmp samesign ugt i64 %871, 1152921504606846975
  br i1 %917, label %918, label %919

918:                                              ; preds = %916
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.80, i64 noundef %871) #28
  unreachable

919:                                              ; preds = %916
  %920 = tail call ptr @calloc(i64 noundef %871, i64 noundef 16) #29
  %921 = icmp eq ptr %920, null
  br i1 %921, label %922, label %923

922:                                              ; preds = %919
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.80) #28
  unreachable

923:                                              ; preds = %919
  %924 = tail call dereferenceable_or_null(24) ptr @calloc(i64 noundef 3, i64 noundef 8) #29
  %925 = icmp eq ptr %924, null
  br i1 %925, label %926, label %927

926:                                              ; preds = %923
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.80) #28
  unreachable

927:                                              ; preds = %923
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(24) %924, ptr noundef nonnull align 1 dereferenceable(24) %876, i64 24, i1 false)
  %928 = getelementptr inbounds nuw i8, ptr %869, i64 8
  %929 = load ptr, ptr %928, align 8, !tbaa !42
  br label %933

.loopexit5.i189:                                  ; preds = %933
  %930 = tail call dereferenceable_or_null(24) ptr @calloc(i64 noundef 3, i64 noundef 8) #29
  %931 = icmp eq ptr %930, null
  br i1 %931, label %932, label %.preheader10.i191

932:                                              ; preds = %.loopexit5.i189
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.80) #28
  unreachable

933:                                              ; preds = %933, %927
  %934 = phi i64 [ 0, %927 ], [ %950, %933 ]
  %935 = shl i64 %934, 4
  %936 = getelementptr inbounds i8, ptr %875, i64 %935
  %937 = load i64, ptr %936, align 8, !tbaa !29
  %938 = getelementptr inbounds i64, ptr %924, i64 %937
  %939 = load i64, ptr %938, align 8, !tbaa !29
  %940 = add i64 %939, 1
  store i64 %940, ptr %938, align 8, !tbaa !29
  %941 = getelementptr i8, ptr %936, i64 8
  %942 = load i64, ptr %941, align 8, !tbaa !29
  %943 = getelementptr inbounds i64, ptr %913, i64 %939
  store i64 %942, ptr %943, align 8, !tbaa !29
  %944 = shl i64 %934, 3
  %945 = getelementptr inbounds i8, ptr %929, i64 %944
  %946 = load double, ptr %945, align 1, !noalias !102
  %947 = shl i64 %939, 4
  %948 = getelementptr inbounds i8, ptr %920, i64 %947
  %949 = insertelement <2 x double> <double poison, double 0.000000e+00>, double %946, i64 0
  store <2 x double> %949, ptr %948, align 1
  %950 = add nuw nsw i64 %934, 1
  %951 = icmp eq i64 %950, %871
  br i1 %951, label %.loopexit5.i189, label %933, !llvm.loop !105

.loopexit1.i193:                                  ; preds = %1035, %.loopexit3.i192
  %952 = phi i64 [ %961, %.loopexit3.i192 ], [ %1036, %1035 ]
  %953 = icmp eq i64 %962, 2
  br i1 %953, label %954, label %.preheader10.i191, !llvm.loop !106

954:                                              ; preds = %.loopexit1.i193
  %955 = getelementptr inbounds nuw i8, ptr %930, i64 16
  store i64 %952, ptr %955, align 8, !tbaa !29
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(24) %876, ptr noundef nonnull align 1 dereferenceable(24) %930, i64 24, i1 false)
  tail call void @free(ptr noundef %930)
  tail call void @free(ptr noundef %924)
  %956 = getelementptr inbounds nuw i8, ptr %872, i64 8
  store ptr %913, ptr %956, align 8, !tbaa !48
  %957 = getelementptr inbounds nuw i8, ptr %872, i64 16
  store ptr %920, ptr %957, align 8, !tbaa !49
  %958 = getelementptr inbounds nuw i8, ptr %872, i64 40
  store i64 %952, ptr %958, align 8, !tbaa !31
  br label %buchar_sparsematrix_finalize.specialized.3.exit

.preheader10.i191:                                ; preds = %.loopexit5.i189, %.loopexit1.i193
  %959 = phi i64 [ %964, %.loopexit1.i193 ], [ %897, %.loopexit5.i189 ]
  %960 = phi i64 [ 1, %.loopexit1.i193 ], [ 0, %.loopexit5.i189 ]
  %961 = phi i64 [ %952, %.loopexit1.i193 ], [ 0, %.loopexit5.i189 ]
  %962 = add nuw nsw i64 %960, 1
  %963 = getelementptr inbounds nuw i64, ptr %876, i64 %962
  %964 = load i64, ptr %963, align 8, !tbaa !29
  %965 = getelementptr inbounds nuw i64, ptr %930, i64 %960
  store i64 %961, ptr %965, align 8, !tbaa !29
  %966 = icmp slt i64 %959, %964
  br i1 %966, label %.preheader4.i198, label %.loopexit3.i192

.preheader4.i198:                                 ; preds = %.preheader10.i191, %.loopexit.i199
  %967 = phi i64 [ %987, %.loopexit.i199 ], [ %959, %.preheader10.i191 ]
  %968 = icmp sgt i64 %967, %959
  br i1 %968, label %969, label %.loopexit.i199

969:                                              ; preds = %.preheader4.i198
  %970 = getelementptr inbounds i64, ptr %913, i64 %967
  %971 = load i64, ptr %970, align 8, !tbaa !29
  br label %972

972:                                              ; preds = %978, %969
  %973 = phi i64 [ %974, %978 ], [ %967, %969 ]
  %974 = add nsw i64 %973, -1
  %975 = getelementptr inbounds i64, ptr %913, i64 %974
  %976 = load i64, ptr %975, align 8, !tbaa !29
  %977 = icmp slt i64 %971, %976
  br i1 %977, label %978, label %.loopexit.i199

978:                                              ; preds = %972
  %979 = getelementptr inbounds i64, ptr %913, i64 %973
  store i64 %976, ptr %979, align 8, !tbaa !29
  store i64 %971, ptr %975, align 8, !tbaa !29
  %980 = shl i64 %973, 4
  %981 = getelementptr inbounds i8, ptr %920, i64 %980
  %982 = shl i64 %974, 4
  %983 = getelementptr inbounds i8, ptr %920, i64 %982
  %984 = load <2 x i64>, ptr %983, align 1, !noalias !50
  %985 = load <2 x i64>, ptr %981, align 1, !noalias !107
  store <2 x i64> %984, ptr %981, align 1
  store <2 x i64> %985, ptr %983, align 1
  %986 = icmp sgt i64 %974, %959
  br i1 %986, label %972, label %.loopexit.i199, !llvm.loop !110

.loopexit.i199:                                   ; preds = %972, %978, %.preheader4.i198
  %987 = add nsw i64 %967, 1
  %988 = icmp eq i64 %987, %964
  br i1 %988, label %.preheader2.i201, label %.preheader4.i198, !llvm.loop !111

.loopexit3.i192:                                  ; preds = %1014, %.preheader10.i191
  %989 = phi i64 [ %961, %.preheader10.i191 ], [ %1015, %1014 ]
  %990 = icmp slt i64 %961, %989
  br i1 %990, label %.preheader.i195, label %.loopexit1.i193

.preheader2.i201:                                 ; preds = %.loopexit.i199, %1014
  %991 = phi i64 [ %1016, %1014 ], [ %959, %.loopexit.i199 ]
  %992 = phi i64 [ %1015, %1014 ], [ %961, %.loopexit.i199 ]
  %993 = getelementptr inbounds i64, ptr %913, i64 %991
  %994 = load i64, ptr %993, align 8, !tbaa !29
  %995 = shl i64 %991, 4
  %996 = getelementptr inbounds i8, ptr %920, i64 %995
  %997 = load <2 x double>, ptr %996, align 1, !noalias !112
  %998 = icmp sgt i64 %992, %961
  br i1 %998, label %999, label %1009

999:                                              ; preds = %.preheader2.i201
  %1000 = add nsw i64 %992, -1
  %1001 = getelementptr inbounds i64, ptr %913, i64 %1000
  %1002 = load i64, ptr %1001, align 8, !tbaa !29
  %1003 = icmp eq i64 %1002, %994
  br i1 %1003, label %1004, label %1009

1004:                                             ; preds = %999
  %1005 = shl i64 %1000, 4
  %1006 = getelementptr inbounds i8, ptr %920, i64 %1005
  %1007 = load <2 x double>, ptr %1006, align 1, !noalias !115
  %1008 = fadd <2 x double> %997, %1007
  store <2 x double> %1008, ptr %1006, align 1
  br label %1014

1009:                                             ; preds = %999, %.preheader2.i201
  %1010 = getelementptr inbounds i64, ptr %913, i64 %992
  store i64 %994, ptr %1010, align 8, !tbaa !29
  %1011 = shl i64 %992, 4
  %1012 = getelementptr inbounds i8, ptr %920, i64 %1011
  store <2 x double> %997, ptr %1012, align 1
  %1013 = add i64 %992, 1
  br label %1014

1014:                                             ; preds = %1009, %1004
  %1015 = phi i64 [ %1013, %1009 ], [ %992, %1004 ]
  %1016 = add nsw i64 %991, 1
  %1017 = icmp eq i64 %1016, %964
  br i1 %1017, label %.loopexit3.i192, label %.preheader2.i201, !llvm.loop !118

.preheader.i195:                                  ; preds = %.loopexit3.i192, %1035
  %1018 = phi i64 [ %1037, %1035 ], [ %961, %.loopexit3.i192 ]
  %1019 = phi i64 [ %1036, %1035 ], [ %961, %.loopexit3.i192 ]
  %1020 = shl i64 %1018, 4
  %1021 = getelementptr inbounds i8, ptr %920, i64 %1020
  %1022 = load <2 x double>, ptr %1021, align 1, !noalias !119
  %1023 = extractelement <2 x double> %1022, i64 0
  %1024 = fcmp oeq double %1023, 0.000000e+00
  %1025 = extractelement <2 x double> %1022, i64 1
  %1026 = fcmp oeq double %1025, 0.000000e+00
  %1027 = select i1 %1024, i1 %1026, i1 false
  br i1 %1027, label %1035, label %1028

1028:                                             ; preds = %.preheader.i195
  %1029 = getelementptr inbounds i64, ptr %913, i64 %1018
  %1030 = load i64, ptr %1029, align 8, !tbaa !29
  %1031 = getelementptr inbounds i64, ptr %913, i64 %1019
  store i64 %1030, ptr %1031, align 8, !tbaa !29
  %1032 = shl i64 %1019, 4
  %1033 = getelementptr inbounds i8, ptr %920, i64 %1032
  store <2 x double> %1022, ptr %1033, align 1
  %1034 = add i64 %1019, 1
  br label %1035

1035:                                             ; preds = %1028, %.preheader.i195
  %1036 = phi i64 [ %1034, %1028 ], [ %1019, %.preheader.i195 ]
  %1037 = add nsw i64 %1018, 1
  %1038 = icmp eq i64 %1037, %989
  br i1 %1038, label %.loopexit1.i193, label %.preheader.i195, !llvm.loop !122

buchar_sparsematrix_finalize.specialized.3.exit:  ; preds = %buchar_sparsematrix_get.exit185, %954
  store ptr %872, ptr @__bucle.src.10.from_reals, align 8
  %1039 = getelementptr inbounds nuw i8, ptr %872, i64 48
  %1040 = load i64, ptr %1039, align 8, !tbaa !67
  %1041 = getelementptr inbounds nuw i8, ptr %872, i64 24
  %1042 = load i64, ptr %1041, align 8, !tbaa !68
  %1043 = icmp slt i64 %1042, 2
  br i1 %1043, label %1048, label %1044

1044:                                             ; preds = %buchar_sparsematrix_finalize.specialized.3.exit
  %1045 = getelementptr inbounds nuw i8, ptr %872, i64 32
  %1046 = load i64, ptr %1045, align 8, !tbaa !69
  %1047 = icmp sgt i64 %1046, 0
  br i1 %1047, label %1049, label %1048

1048:                                             ; preds = %1044, %buchar_sparsematrix_finalize.specialized.3.exit
  tail call void @buchar_sparse_index_error(i64 noundef 1, i64 noundef 0) #28
  unreachable

1049:                                             ; preds = %1044
  %1050 = load ptr, ptr %872, align 8, !tbaa !34
  %1051 = getelementptr inbounds nuw i8, ptr %1050, i64 8
  %1052 = load i64, ptr %1051, align 8, !tbaa !29
  %1053 = getelementptr i8, ptr %1050, i64 16
  %1054 = load i64, ptr %1053, align 8, !tbaa !29
  %1055 = getelementptr inbounds nuw i8, ptr %872, i64 8
  br label %1056

1056:                                             ; preds = %1060, %1049
  %1057 = phi i64 [ %1054, %1049 ], [ %1070, %1060 ]
  %1058 = phi i64 [ %1052, %1049 ], [ %1071, %1060 ]
  %1059 = icmp slt i64 %1058, %1057
  br i1 %1059, label %1060, label %.loopexit.i208

1060:                                             ; preds = %1056
  %1061 = sub i64 %1057, %1058
  %1062 = sdiv i64 %1061, 2
  %1063 = add i64 %1062, %1058
  %1064 = load ptr, ptr %1055, align 8, !tbaa !48
  %1065 = getelementptr inbounds i64, ptr %1064, i64 %1063
  %1066 = load i64, ptr %1065, align 8, !tbaa !29
  %1067 = icmp eq i64 %1066, 0
  %1068 = icmp slt i64 %1066, 0
  %1069 = add i64 %1063, 1
  %1070 = select i1 %1068, i64 %1057, i64 %1063
  %1071 = select i1 %1068, i64 %1069, i64 %1058
  br i1 %1067, label %1072, label %1056, !llvm.loop !70

1072:                                             ; preds = %1060
  %1073 = icmp sgt i64 %1063, -1
  br i1 %1073, label %1074, label %.loopexit.i208

1074:                                             ; preds = %1072
  %1075 = getelementptr inbounds nuw i8, ptr %872, i64 16
  %1076 = load ptr, ptr %1075, align 8, !tbaa !49
  %1077 = mul i64 %1063, %1040
  %1078 = getelementptr inbounds i8, ptr %1076, i64 %1077
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %27, ptr align 1 %1078, i64 %1040, i1 false)
  br label %buchar_sparsematrix_get.exit209

.loopexit.i208:                                   ; preds = %1056, %1072
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %27, i8 0, i64 %1040, i1 false)
  br label %buchar_sparsematrix_get.exit209

buchar_sparsematrix_get.exit209:                  ; preds = %1074, %.loopexit.i208
  %.0..0..0..fca.0.load = load double, ptr %27, align 8
  %.8..8..8..fca.1.gep.sroa_idx = getelementptr inbounds nuw i8, ptr %27, i64 8
  %.8..8..8..fca.1.load = load double, ptr %.8..8..8..fca.1.gep.sroa_idx, align 8
  %1079 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.0..0..0..fca.0.load) #28
  %1080 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.8..8..8..fca.1.load) #28
  %putchar.i210 = tail call i32 @putchar(i32 105)
  %putchar.i211 = tail call i32 @putchar(i32 10)
  %1081 = load ptr, ptr @__bucle.src.5.build, align 8
  %1082 = icmp eq ptr %1081, null
  br i1 %1082, label %bucle_arc_release.exit228, label %do_release.i212

do_release.i212:                                  ; preds = %buchar_sparsematrix_get.exit209
  %hdr.i213 = getelementptr i8, ptr %1081, i64 -16
  %rc.i214 = load i64, ptr %hdr.i213, align 4
  %rc1.i215 = add i64 %rc.i214, -1
  store i64 %rc1.i215, ptr %hdr.i213, align 4
  %1083 = icmp eq i64 %rc1.i215, 0
  br i1 %1083, label %do_free.i216, label %bucle_arc_release.exit228

do_free.i216:                                     ; preds = %do_release.i212
  %tidp.i217 = getelementptr i8, ptr %1081, i64 -8
  %tid.i218 = load i32, ptr %tidp.i217, align 4
  %1084 = add i32 %tid.i218, -1
  %1085 = icmp ult i32 %1084, 63
  br i1 %1085, label %lookup_desc.i220, label %skip_dtor.i219

lookup_desc.i220:                                 ; preds = %do_free.i216
  %idx.i221 = zext nneg i32 %tid.i218 to i64
  %slot.i222 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i221
  %desc.i223 = load ptr, ptr %slot.i222, align 8
  %1086 = icmp eq ptr %desc.i223, null
  br i1 %1086, label %skip_dtor.i219, label %read_dtor.i224

read_dtor.i224:                                   ; preds = %lookup_desc.i220
  %dtorp.i225 = getelementptr inbounds nuw i8, ptr %desc.i223, i64 16
  %dtor.i226 = load ptr, ptr %dtorp.i225, align 8
  %1087 = icmp eq ptr %dtor.i226, null
  br i1 %1087, label %skip_dtor.i219, label %call_dtor.i227

call_dtor.i227:                                   ; preds = %read_dtor.i224
  tail call void %dtor.i226(ptr nonnull %1081)
  br label %skip_dtor.i219

skip_dtor.i219:                                   ; preds = %call_dtor.i227, %read_dtor.i224, %lookup_desc.i220, %do_free.i216
  tail call void @free(ptr %hdr.i213)
  br label %bucle_arc_release.exit228

bucle_arc_release.exit228:                        ; preds = %buchar_sparsematrix_get.exit209, %do_release.i212, %skip_dtor.i219
  %1088 = load ptr, ptr @__bucle.src.10.build_copy, align 8
  %1089 = icmp eq ptr %1088, null
  br i1 %1089, label %bucle_arc_release.exit245, label %do_release.i229

do_release.i229:                                  ; preds = %bucle_arc_release.exit228
  %hdr.i230 = getelementptr i8, ptr %1088, i64 -16
  %rc.i231 = load i64, ptr %hdr.i230, align 4
  %rc1.i232 = add i64 %rc.i231, -1
  store i64 %rc1.i232, ptr %hdr.i230, align 4
  %1090 = icmp eq i64 %rc1.i232, 0
  br i1 %1090, label %do_free.i233, label %bucle_arc_release.exit245

do_free.i233:                                     ; preds = %do_release.i229
  %tidp.i234 = getelementptr i8, ptr %1088, i64 -8
  %tid.i235 = load i32, ptr %tidp.i234, align 4
  %1091 = add i32 %tid.i235, -1
  %1092 = icmp ult i32 %1091, 63
  br i1 %1092, label %lookup_desc.i237, label %skip_dtor.i236

lookup_desc.i237:                                 ; preds = %do_free.i233
  %idx.i238 = zext nneg i32 %tid.i235 to i64
  %slot.i239 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i238
  %desc.i240 = load ptr, ptr %slot.i239, align 8
  %1093 = icmp eq ptr %desc.i240, null
  br i1 %1093, label %skip_dtor.i236, label %read_dtor.i241

read_dtor.i241:                                   ; preds = %lookup_desc.i237
  %dtorp.i242 = getelementptr inbounds nuw i8, ptr %desc.i240, i64 16
  %dtor.i243 = load ptr, ptr %dtorp.i242, align 8
  %1094 = icmp eq ptr %dtor.i243, null
  br i1 %1094, label %skip_dtor.i236, label %call_dtor.i244

call_dtor.i244:                                   ; preds = %read_dtor.i241
  tail call void %dtor.i243(ptr nonnull %1088)
  br label %skip_dtor.i236

skip_dtor.i236:                                   ; preds = %call_dtor.i244, %read_dtor.i241, %lookup_desc.i237, %do_free.i233
  tail call void @free(ptr %hdr.i230)
  br label %bucle_arc_release.exit245

bucle_arc_release.exit245:                        ; preds = %bucle_arc_release.exit228, %do_release.i229, %skip_dtor.i236
  %1095 = load ptr, ptr @__bucle.src.12.matrix_value, align 8
  %1096 = icmp eq ptr %1095, null
  br i1 %1096, label %bucle_arc_release.exit262, label %do_release.i246

do_release.i246:                                  ; preds = %bucle_arc_release.exit245
  %hdr.i247 = getelementptr i8, ptr %1095, i64 -16
  %rc.i248 = load i64, ptr %hdr.i247, align 4
  %rc1.i249 = add i64 %rc.i248, -1
  store i64 %rc1.i249, ptr %hdr.i247, align 4
  %1097 = icmp eq i64 %rc1.i249, 0
  br i1 %1097, label %do_free.i250, label %bucle_arc_release.exit262

do_free.i250:                                     ; preds = %do_release.i246
  %tidp.i251 = getelementptr i8, ptr %1095, i64 -8
  %tid.i252 = load i32, ptr %tidp.i251, align 4
  %1098 = add i32 %tid.i252, -1
  %1099 = icmp ult i32 %1098, 63
  br i1 %1099, label %lookup_desc.i254, label %skip_dtor.i253

lookup_desc.i254:                                 ; preds = %do_free.i250
  %idx.i255 = zext nneg i32 %tid.i252 to i64
  %slot.i256 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i255
  %desc.i257 = load ptr, ptr %slot.i256, align 8
  %1100 = icmp eq ptr %desc.i257, null
  br i1 %1100, label %skip_dtor.i253, label %read_dtor.i258

read_dtor.i258:                                   ; preds = %lookup_desc.i254
  %dtorp.i259 = getelementptr inbounds nuw i8, ptr %desc.i257, i64 16
  %dtor.i260 = load ptr, ptr %dtorp.i259, align 8
  %1101 = icmp eq ptr %dtor.i260, null
  br i1 %1101, label %skip_dtor.i253, label %call_dtor.i261

call_dtor.i261:                                   ; preds = %read_dtor.i258
  tail call void %dtor.i260(ptr nonnull %1095)
  br label %skip_dtor.i253

skip_dtor.i253:                                   ; preds = %call_dtor.i261, %read_dtor.i258, %lookup_desc.i254, %do_free.i250
  tail call void @free(ptr %hdr.i247)
  br label %bucle_arc_release.exit262

bucle_arc_release.exit262:                        ; preds = %bucle_arc_release.exit245, %do_release.i246, %skip_dtor.i253
  %1102 = load ptr, ptr @__bucle.src.6.copied, align 8
  %1103 = icmp eq ptr %1102, null
  br i1 %1103, label %bucle_arc_release.exit279, label %do_release.i263

do_release.i263:                                  ; preds = %bucle_arc_release.exit262
  %hdr.i264 = getelementptr i8, ptr %1102, i64 -16
  %rc.i265 = load i64, ptr %hdr.i264, align 4
  %rc1.i266 = add i64 %rc.i265, -1
  store i64 %rc1.i266, ptr %hdr.i264, align 4
  %1104 = icmp eq i64 %rc1.i266, 0
  br i1 %1104, label %do_free.i267, label %bucle_arc_release.exit279

do_free.i267:                                     ; preds = %do_release.i263
  %tidp.i268 = getelementptr i8, ptr %1102, i64 -8
  %tid.i269 = load i32, ptr %tidp.i268, align 4
  %1105 = add i32 %tid.i269, -1
  %1106 = icmp ult i32 %1105, 63
  br i1 %1106, label %lookup_desc.i271, label %skip_dtor.i270

lookup_desc.i271:                                 ; preds = %do_free.i267
  %idx.i272 = zext nneg i32 %tid.i269 to i64
  %slot.i273 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i272
  %desc.i274 = load ptr, ptr %slot.i273, align 8
  %1107 = icmp eq ptr %desc.i274, null
  br i1 %1107, label %skip_dtor.i270, label %read_dtor.i275

read_dtor.i275:                                   ; preds = %lookup_desc.i271
  %dtorp.i276 = getelementptr inbounds nuw i8, ptr %desc.i274, i64 16
  %dtor.i277 = load ptr, ptr %dtorp.i276, align 8
  %1108 = icmp eq ptr %dtor.i277, null
  br i1 %1108, label %skip_dtor.i270, label %call_dtor.i278

call_dtor.i278:                                   ; preds = %read_dtor.i275
  tail call void %dtor.i277(ptr nonnull %1102)
  br label %skip_dtor.i270

skip_dtor.i270:                                   ; preds = %call_dtor.i278, %read_dtor.i275, %lookup_desc.i271, %do_free.i267
  tail call void @free(ptr %hdr.i264)
  br label %bucle_arc_release.exit279

bucle_arc_release.exit279:                        ; preds = %bucle_arc_release.exit262, %do_release.i263, %skip_dtor.i270
  %1109 = load ptr, ptr @__bucle.src.12.replacements, align 8
  %1110 = icmp eq ptr %1109, null
  br i1 %1110, label %bucle_arc_release.exit296, label %do_release.i280

do_release.i280:                                  ; preds = %bucle_arc_release.exit279
  %hdr.i281 = getelementptr i8, ptr %1109, i64 -16
  %rc.i282 = load i64, ptr %hdr.i281, align 4
  %rc1.i283 = add i64 %rc.i282, -1
  store i64 %rc1.i283, ptr %hdr.i281, align 4
  %1111 = icmp eq i64 %rc1.i283, 0
  br i1 %1111, label %do_free.i284, label %bucle_arc_release.exit296

do_free.i284:                                     ; preds = %do_release.i280
  %tidp.i285 = getelementptr i8, ptr %1109, i64 -8
  %tid.i286 = load i32, ptr %tidp.i285, align 4
  %1112 = add i32 %tid.i286, -1
  %1113 = icmp ult i32 %1112, 63
  br i1 %1113, label %lookup_desc.i288, label %skip_dtor.i287

lookup_desc.i288:                                 ; preds = %do_free.i284
  %idx.i289 = zext nneg i32 %tid.i286 to i64
  %slot.i290 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i289
  %desc.i291 = load ptr, ptr %slot.i290, align 8
  %1114 = icmp eq ptr %desc.i291, null
  br i1 %1114, label %skip_dtor.i287, label %read_dtor.i292

read_dtor.i292:                                   ; preds = %lookup_desc.i288
  %dtorp.i293 = getelementptr inbounds nuw i8, ptr %desc.i291, i64 16
  %dtor.i294 = load ptr, ptr %dtorp.i293, align 8
  %1115 = icmp eq ptr %dtor.i294, null
  br i1 %1115, label %skip_dtor.i287, label %call_dtor.i295

call_dtor.i295:                                   ; preds = %read_dtor.i292
  tail call void %dtor.i294(ptr nonnull %1109)
  br label %skip_dtor.i287

skip_dtor.i287:                                   ; preds = %call_dtor.i295, %read_dtor.i292, %lookup_desc.i288, %do_free.i284
  tail call void @free(ptr %hdr.i281)
  br label %bucle_arc_release.exit296

bucle_arc_release.exit296:                        ; preds = %bucle_arc_release.exit279, %do_release.i280, %skip_dtor.i287
  %1116 = load ptr, ptr @__bucle.src.8.integers, align 8
  %1117 = icmp eq ptr %1116, null
  br i1 %1117, label %bucle_arc_release.exit313, label %do_release.i297

do_release.i297:                                  ; preds = %bucle_arc_release.exit296
  %hdr.i298 = getelementptr i8, ptr %1116, i64 -16
  %rc.i299 = load i64, ptr %hdr.i298, align 4
  %rc1.i300 = add i64 %rc.i299, -1
  store i64 %rc1.i300, ptr %hdr.i298, align 4
  %1118 = icmp eq i64 %rc1.i300, 0
  br i1 %1118, label %do_free.i301, label %bucle_arc_release.exit313

do_free.i301:                                     ; preds = %do_release.i297
  %tidp.i302 = getelementptr i8, ptr %1116, i64 -8
  %tid.i303 = load i32, ptr %tidp.i302, align 4
  %1119 = add i32 %tid.i303, -1
  %1120 = icmp ult i32 %1119, 63
  br i1 %1120, label %lookup_desc.i305, label %skip_dtor.i304

lookup_desc.i305:                                 ; preds = %do_free.i301
  %idx.i306 = zext nneg i32 %tid.i303 to i64
  %slot.i307 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i306
  %desc.i308 = load ptr, ptr %slot.i307, align 8
  %1121 = icmp eq ptr %desc.i308, null
  br i1 %1121, label %skip_dtor.i304, label %read_dtor.i309

read_dtor.i309:                                   ; preds = %lookup_desc.i305
  %dtorp.i310 = getelementptr inbounds nuw i8, ptr %desc.i308, i64 16
  %dtor.i311 = load ptr, ptr %dtorp.i310, align 8
  %1122 = icmp eq ptr %dtor.i311, null
  br i1 %1122, label %skip_dtor.i304, label %call_dtor.i312

call_dtor.i312:                                   ; preds = %read_dtor.i309
  tail call void %dtor.i311(ptr nonnull %1116)
  br label %skip_dtor.i304

skip_dtor.i304:                                   ; preds = %call_dtor.i312, %read_dtor.i309, %lookup_desc.i305, %do_free.i301
  tail call void @free(ptr %hdr.i298)
  br label %bucle_arc_release.exit313

bucle_arc_release.exit313:                        ; preds = %bucle_arc_release.exit296, %do_release.i297, %skip_dtor.i304
  %1123 = load ptr, ptr @__bucle.src.13.from_integers, align 8
  %1124 = icmp eq ptr %1123, null
  br i1 %1124, label %bucle_arc_release.exit330, label %do_release.i314

do_release.i314:                                  ; preds = %bucle_arc_release.exit313
  %hdr.i315 = getelementptr i8, ptr %1123, i64 -16
  %rc.i316 = load i64, ptr %hdr.i315, align 4
  %rc1.i317 = add i64 %rc.i316, -1
  store i64 %rc1.i317, ptr %hdr.i315, align 4
  %1125 = icmp eq i64 %rc1.i317, 0
  br i1 %1125, label %do_free.i318, label %bucle_arc_release.exit330

do_free.i318:                                     ; preds = %do_release.i314
  %tidp.i319 = getelementptr i8, ptr %1123, i64 -8
  %tid.i320 = load i32, ptr %tidp.i319, align 4
  %1126 = add i32 %tid.i320, -1
  %1127 = icmp ult i32 %1126, 63
  br i1 %1127, label %lookup_desc.i322, label %skip_dtor.i321

lookup_desc.i322:                                 ; preds = %do_free.i318
  %idx.i323 = zext nneg i32 %tid.i320 to i64
  %slot.i324 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i323
  %desc.i325 = load ptr, ptr %slot.i324, align 8
  %1128 = icmp eq ptr %desc.i325, null
  br i1 %1128, label %skip_dtor.i321, label %read_dtor.i326

read_dtor.i326:                                   ; preds = %lookup_desc.i322
  %dtorp.i327 = getelementptr inbounds nuw i8, ptr %desc.i325, i64 16
  %dtor.i328 = load ptr, ptr %dtorp.i327, align 8
  %1129 = icmp eq ptr %dtor.i328, null
  br i1 %1129, label %skip_dtor.i321, label %call_dtor.i329

call_dtor.i329:                                   ; preds = %read_dtor.i326
  tail call void %dtor.i328(ptr nonnull %1123)
  br label %skip_dtor.i321

skip_dtor.i321:                                   ; preds = %call_dtor.i329, %read_dtor.i326, %lookup_desc.i322, %do_free.i318
  tail call void @free(ptr %hdr.i315)
  br label %bucle_arc_release.exit330

bucle_arc_release.exit330:                        ; preds = %bucle_arc_release.exit313, %do_release.i314, %skip_dtor.i321
  %1130 = load ptr, ptr @__bucle.src.5.reals, align 8
  %1131 = icmp eq ptr %1130, null
  br i1 %1131, label %bucle_arc_release.exit347, label %do_release.i331

do_release.i331:                                  ; preds = %bucle_arc_release.exit330
  %hdr.i332 = getelementptr i8, ptr %1130, i64 -16
  %rc.i333 = load i64, ptr %hdr.i332, align 4
  %rc1.i334 = add i64 %rc.i333, -1
  store i64 %rc1.i334, ptr %hdr.i332, align 4
  %1132 = icmp eq i64 %rc1.i334, 0
  br i1 %1132, label %do_free.i335, label %bucle_arc_release.exit347

do_free.i335:                                     ; preds = %do_release.i331
  %tidp.i336 = getelementptr i8, ptr %1130, i64 -8
  %tid.i337 = load i32, ptr %tidp.i336, align 4
  %1133 = add i32 %tid.i337, -1
  %1134 = icmp ult i32 %1133, 63
  br i1 %1134, label %lookup_desc.i339, label %skip_dtor.i338

lookup_desc.i339:                                 ; preds = %do_free.i335
  %idx.i340 = zext nneg i32 %tid.i337 to i64
  %slot.i341 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i340
  %desc.i342 = load ptr, ptr %slot.i341, align 8
  %1135 = icmp eq ptr %desc.i342, null
  br i1 %1135, label %skip_dtor.i338, label %read_dtor.i343

read_dtor.i343:                                   ; preds = %lookup_desc.i339
  %dtorp.i344 = getelementptr inbounds nuw i8, ptr %desc.i342, i64 16
  %dtor.i345 = load ptr, ptr %dtorp.i344, align 8
  %1136 = icmp eq ptr %dtor.i345, null
  br i1 %1136, label %skip_dtor.i338, label %call_dtor.i346

call_dtor.i346:                                   ; preds = %read_dtor.i343
  tail call void %dtor.i345(ptr nonnull %1130)
  br label %skip_dtor.i338

skip_dtor.i338:                                   ; preds = %call_dtor.i346, %read_dtor.i343, %lookup_desc.i339, %do_free.i335
  tail call void @free(ptr %hdr.i332)
  br label %bucle_arc_release.exit347

bucle_arc_release.exit347:                        ; preds = %bucle_arc_release.exit330, %do_release.i331, %skip_dtor.i338
  %1137 = load ptr, ptr @__bucle.src.10.from_reals, align 8
  %1138 = icmp eq ptr %1137, null
  br i1 %1138, label %bucle_arc_release.exit364, label %do_release.i348

do_release.i348:                                  ; preds = %bucle_arc_release.exit347
  %hdr.i349 = getelementptr i8, ptr %1137, i64 -16
  %rc.i350 = load i64, ptr %hdr.i349, align 4
  %rc1.i351 = add i64 %rc.i350, -1
  store i64 %rc1.i351, ptr %hdr.i349, align 4
  %1139 = icmp eq i64 %rc1.i351, 0
  br i1 %1139, label %do_free.i352, label %bucle_arc_release.exit364

do_free.i352:                                     ; preds = %do_release.i348
  %tidp.i353 = getelementptr i8, ptr %1137, i64 -8
  %tid.i354 = load i32, ptr %tidp.i353, align 4
  %1140 = add i32 %tid.i354, -1
  %1141 = icmp ult i32 %1140, 63
  br i1 %1141, label %lookup_desc.i356, label %skip_dtor.i355

lookup_desc.i356:                                 ; preds = %do_free.i352
  %idx.i357 = zext nneg i32 %tid.i354 to i64
  %slot.i358 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i357
  %desc.i359 = load ptr, ptr %slot.i358, align 8
  %1142 = icmp eq ptr %desc.i359, null
  br i1 %1142, label %skip_dtor.i355, label %read_dtor.i360

read_dtor.i360:                                   ; preds = %lookup_desc.i356
  %dtorp.i361 = getelementptr inbounds nuw i8, ptr %desc.i359, i64 16
  %dtor.i362 = load ptr, ptr %dtorp.i361, align 8
  %1143 = icmp eq ptr %dtor.i362, null
  br i1 %1143, label %skip_dtor.i355, label %call_dtor.i363

call_dtor.i363:                                   ; preds = %read_dtor.i360
  tail call void %dtor.i362(ptr nonnull %1137)
  br label %skip_dtor.i355

skip_dtor.i355:                                   ; preds = %call_dtor.i363, %read_dtor.i360, %lookup_desc.i356, %do_free.i352
  tail call void @free(ptr %hdr.i349)
  br label %bucle_arc_release.exit364

bucle_arc_release.exit364:                        ; preds = %bucle_arc_release.exit347, %do_release.i348, %skip_dtor.i355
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
  tail call void @free(ptr %hdr)
  br label %exit

exit:                                             ; preds = %skip_dtor, %do_release, %entry
  ret void
}

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #3

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_i64_noeol(i64 noundef %0) local_unnamed_addr #4 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.116, i64 noundef %0) #28
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_f64_noeol(double noundef %0) local_unnamed_addr #4 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %0) #28
  ret void
}

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #5

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @buchar_linalg_extent_error(ptr noundef %0, ptr noundef %1, i64 noundef %2, i64 noundef %3) local_unnamed_addr #6 {
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.12.133, ptr noundef nonnull @.str.2.112) #28
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.12.133, ptr noundef %0) #28
  %7 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.12.133, ptr noundef nonnull @.str.17) #28
  %8 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.12.133, ptr noundef %1) #28
  %9 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.12.133, ptr noundef nonnull @.str.18) #28
  %10 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.116, i64 noundef %3) #28
  %11 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.12.133, ptr noundef nonnull @.str.19) #28
  %12 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.116, i64 noundef %2) #28
  %putchar = tail call i32 @putchar(i32 10)
  tail call void @exit(i32 noundef 1) #30
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @buchar_sparse_index_error(i64 noundef %0, i64 noundef %1) local_unnamed_addr #6 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.12.133, ptr noundef nonnull @.str.30) #28
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.116, i64 noundef %0) #28
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.12.133, ptr noundef nonnull @.str.31) #28
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.116, i64 noundef %1) #28
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #30
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @buchar_sparse_absent_error(i64 noundef %0, i64 noundef %1) local_unnamed_addr #6 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.12.133, ptr noundef nonnull @.str.33) #28
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.116, i64 noundef %0) #28
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.12.133, ptr noundef nonnull @.str.31) #28
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.116, i64 noundef %1) #28
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.155)
  tail call void @exit(i32 noundef 1) #30
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @buchar_sparse_coord_error() local_unnamed_addr #6 {
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.156)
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
  %3 = load ptr, ptr %2, align 8, !tbaa !72
  %4 = load ptr, ptr %0, align 8, !tbaa !72
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %6 = load i64, ptr %5, align 8, !tbaa !73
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
  %18 = load i64, ptr %17, align 8, !tbaa !73
  %19 = mul i64 %18, %16
  %20 = getelementptr inbounds nuw i8, ptr %17, i64 8
  %21 = load i64, ptr %20, align 8, !tbaa !73
  %22 = mul i64 %19, %21
  %23 = getelementptr inbounds nuw i8, ptr %17, i64 16
  %24 = load i64, ptr %23, align 8, !tbaa !73
  %25 = mul i64 %22, %24
  %26 = getelementptr inbounds nuw i8, ptr %17, i64 24
  %27 = load i64, ptr %26, align 8, !tbaa !73
  %28 = mul i64 %25, %27
  %29 = getelementptr inbounds nuw i8, ptr %17, i64 32
  %30 = load i64, ptr %29, align 8, !tbaa !73
  %31 = mul i64 %28, %30
  %32 = getelementptr inbounds nuw i8, ptr %17, i64 40
  %33 = load i64, ptr %32, align 8, !tbaa !73
  %34 = mul i64 %31, %33
  %35 = getelementptr inbounds nuw i8, ptr %17, i64 48
  %36 = load i64, ptr %35, align 8, !tbaa !73
  %37 = mul i64 %34, %36
  %38 = getelementptr inbounds nuw i8, ptr %17, i64 56
  %39 = load i64, ptr %38, align 8, !tbaa !73
  %40 = mul i64 %37, %39
  %41 = add nuw nsw i64 %15, 8
  %42 = icmp eq i64 %41, %13
  br i1 %42, label %43, label %14, !llvm.loop !123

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
  %54 = load i64, ptr %53, align 8, !tbaa !73
  %55 = mul i64 %54, %51
  %56 = add nuw nsw i64 %50, 1
  %57 = add nuw nsw i64 %52, 1
  %58 = icmp eq i64 %57, %10
  br i1 %58, label %.loopexit, label %49, !llvm.loop !124

.loopexit:                                        ; preds = %49, %43, %1
  %59 = phi i64 [ 1, %1 ], [ %40, %43 ], [ %55, %49 ]
  %60 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %61 = load i64, ptr %60, align 8, !tbaa !73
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
  %.pre = load ptr, ptr %0, align 8, !tbaa !72
  %.pre8 = load i64, ptr %5, align 8, !tbaa !73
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
  %9 = load i64, ptr %8, align 8, !tbaa !29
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
  br i1 %23, label %5, label %.preheader15, !llvm.loop !125

.preheader15:                                     ; preds = %3, %20
  %24 = phi i64 [ %21, %20 ], [ 1, %3 ]
  %25 = phi i64 [ %22, %20 ], [ 0, %3 ]
  %26 = phi i32 [ %15, %20 ], [ 0, %3 ]
  %27 = getelementptr inbounds nuw i64, ptr %2, i64 %25
  %28 = load i64, ptr %27, align 8, !tbaa !29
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
  br i1 %.not.not.not.not, label %.loopexit14, label %.preheader, !llvm.loop !126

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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.46) #28
  unreachable

dynarray_alloc.exit:                              ; preds = %bucle_arc_alloc_zeroed.exit.i
  %78 = getelementptr i8, ptr %hdr.i.i, i64 24
  store i64 %0, ptr %78, align 8, !tbaa !73
  %79 = getelementptr i8, ptr %hdr.i.i, i64 40
  store i64 %1, ptr %79, align 8, !tbaa !73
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
  %89 = load <2 x i64>, ptr %87, align 8, !tbaa !29
  %90 = load <2 x i64>, ptr %88, align 8, !tbaa !29
  %91 = getelementptr inbounds nuw i64, ptr %81, i64 %86
  %92 = getelementptr inbounds nuw i8, ptr %91, i64 16
  store <2 x i64> %89, ptr %91, align 8, !tbaa !73
  store <2 x i64> %90, ptr %92, align 8, !tbaa !73
  %93 = add nuw nsw i64 %86, 4
  %94 = icmp eq i64 %93, %84
  br i1 %94, label %95, label %85, !llvm.loop !128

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
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 8 %scevgep, ptr align 8 %scevgep81, i64 %100, i1 false), !tbaa !130
  %.pre = load i64, ptr %78, align 8, !tbaa !73
  %.pre82 = shl i64 %.pre, 3
  br label %.loopexit

.loopexit:                                        ; preds = %.loopexit.loopexit, %95, %dynarray_alloc.exit
  %.pre-phi = phi i64 [ %.pre82, %.loopexit.loopexit ], [ %48, %95 ], [ %48, %dynarray_alloc.exit ]
  %101 = getelementptr i8, ptr %payload.i.i, i64 %.pre-phi
  %102 = getelementptr i8, ptr %101, i64 71
  %103 = tail call align 32 ptr @llvm.ptrmask.p0.i64(ptr readonly %102, i64 -32)
  store ptr %103, ptr %payload.i.i, align 8, !tbaa !72
  %104 = getelementptr i8, ptr %hdr.i.i, i64 32
  store i64 %39, ptr %104, align 8, !tbaa !73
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
  %5 = load i64, ptr %4, align 8, !tbaa !73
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
  %3 = load ptr, ptr %0, align 8, !tbaa !72
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %5 = load i64, ptr %4, align 8, !tbaa !73
  %6 = mul i64 %5, %1
  %7 = getelementptr inbounds i8, ptr %3, i64 %6
  ret ptr %7
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @bucle_arc_refcount(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #19 {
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
declare dso_local i32 @memcmp(ptr noundef captures(none), ptr noundef captures(none), i64 noundef) local_unnamed_addr #20

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias noundef ptr @bucle_arc_alloc(i32 noundef %0) local_unnamed_addr #21 {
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
define internal void @buchar_sparsearray_arc_destructor(ptr noundef readonly captures(none) %0) #22 {
  %2 = load ptr, ptr %0, align 8, !tbaa !33
  tail call void @free(ptr noundef %2)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load ptr, ptr %3, align 8, !tbaa !42
  tail call void @free(ptr noundef %4)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %6 = load ptr, ptr %5, align 8, !tbaa !24
  tail call void @free(ptr noundef %6)
  ret void
}

; Function Attrs: mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define internal void @buchar_sparsematrix_arc_destructor(ptr noundef readonly captures(none) %0) #22 {
  %2 = load ptr, ptr %0, align 8, !tbaa !34
  tail call void @free(ptr noundef %2)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load ptr, ptr %3, align 8, !tbaa !48
  tail call void @free(ptr noundef %4)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %6 = load ptr, ptr %5, align 8, !tbaa !49
  tail call void @free(ptr noundef %6)
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local nonnull ptr @buchar_sparsearray_new(i64 noundef %0, i64 noundef %1) local_unnamed_addr #11 {
  %3 = load i32, ptr @kBucharSparseArrayTypeId, align 4, !tbaa !15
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
  store i32 %count.i4.pre, ptr @kBucharSparseArrayTypeId, align 4, !tbaa !15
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
  %27 = tail call ptr @calloc(i64 noundef %26, i64 noundef 8) #29
  %28 = icmp eq ptr %27, null
  br i1 %28, label %29, label %30

29:                                               ; preds = %25
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.78) #28
  unreachable

30:                                               ; preds = %25
  %31 = getelementptr i8, ptr %hdr.i, i64 32
  store ptr %27, ptr %31, align 8, !tbaa !24
  %32 = getelementptr i8, ptr %hdr.i, i64 40
  store i64 %0, ptr %32, align 8, !tbaa !131
  %33 = getelementptr i8, ptr %hdr.i, i64 48
  %34 = getelementptr i8, ptr %hdr.i, i64 64
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %33, i8 0, i64 16, i1 false)
  store i64 %1, ptr %34, align 8, !tbaa !132
  ret ptr %payload.i
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(write, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @buchar_sparsearray_set_extent(ptr noundef readonly captures(none) %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #23 {
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %5 = load ptr, ptr %4, align 8, !tbaa !24
  %6 = getelementptr inbounds i64, ptr %5, i64 %1
  store i64 %2, ptr %6, align 8, !tbaa !29
  ret void
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @buchar_sparsearray_nnz(ptr noundef readonly captures(none) %0) local_unnamed_addr #13 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %3 = load i64, ptr %2, align 8, !tbaa !30
  ret i64 %3
}

; Function Attrs: nounwind uwtable
define dso_local void @buchar_sparsearray_add(ptr noundef captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #24 {
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %5 = load i64, ptr %4, align 8, !tbaa !131
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %7 = load i64, ptr %6, align 8, !tbaa !30
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %9 = load i64, ptr %8, align 8, !tbaa !132
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %11 = load i64, ptr %10, align 8, !tbaa !133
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
  %27 = tail call ptr @realloc(ptr noundef %17, i64 noundef %26) #31
  %28 = icmp eq ptr %27, null
  br i1 %28, label %29, label %30

29:                                               ; preds = %24
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.1.79) #28
  unreachable

30:                                               ; preds = %24
  store ptr %27, ptr %0, align 8, !tbaa !33
  %31 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %32 = load ptr, ptr %31, align 8, !tbaa !42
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
  %44 = tail call ptr @realloc(ptr noundef %32, i64 noundef %43) #31
  %45 = icmp eq ptr %44, null
  br i1 %45, label %46, label %47

46:                                               ; preds = %41
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.1.79) #28
  unreachable

47:                                               ; preds = %41
  store ptr %44, ptr %31, align 8, !tbaa !42
  store i64 %16, ptr %10, align 8, !tbaa !133
  br label %48

48:                                               ; preds = %47, %3
  %49 = load ptr, ptr %0, align 8, !tbaa !33
  %50 = mul i64 %7, %5
  %51 = getelementptr inbounds i64, ptr %49, i64 %50
  %52 = shl i64 %5, 3
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %51, ptr align 1 %1, i64 %52, i1 false)
  %53 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %54 = load ptr, ptr %53, align 8, !tbaa !42
  %55 = mul i64 %9, %7
  %56 = getelementptr inbounds i8, ptr %54, i64 %55
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %56, ptr align 1 %2, i64 %9, i1 false)
  %57 = add i64 %7, 1
  store i64 %57, ptr %6, align 8, !tbaa !30
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local nonnull ptr @buchar_sparsearray_clone(ptr noundef readonly captures(none) %0) local_unnamed_addr #4 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %3 = load i64, ptr %2, align 8, !tbaa !131
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %5 = load i64, ptr %4, align 8, !tbaa !30
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %7 = load i64, ptr %6, align 8, !tbaa !132
  %8 = tail call ptr @buchar_sparsearray_new(i64 noundef %3, i64 noundef %7)
  %9 = getelementptr inbounds nuw i8, ptr %8, i64 16
  %10 = load ptr, ptr %9, align 8, !tbaa !24
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %12 = load ptr, ptr %11, align 8, !tbaa !24
  %13 = shl i64 %3, 3
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %10, ptr align 1 %12, i64 %13, i1 false)
  %14 = load ptr, ptr %0, align 8, !tbaa !33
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
  %21 = tail call ptr @malloc(i64 noundef range(i64 1, 0) %15) #32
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
  store ptr %26, ptr %8, align 8, !tbaa !33
  %27 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %28 = load ptr, ptr %27, align 8, !tbaa !42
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
  %35 = tail call ptr @malloc(i64 noundef range(i64 1, 0) %29) #32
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
  store ptr %40, ptr %41, align 8, !tbaa !42
  %42 = getelementptr inbounds nuw i8, ptr %8, i64 32
  store i64 %5, ptr %42, align 8, !tbaa !30
  %43 = getelementptr inbounds nuw i8, ptr %8, i64 40
  store i64 %5, ptr %43, align 8, !tbaa !133
  ret ptr %8
}

; Function Attrs: nofree nounwind uwtable
define internal fastcc nonnull ptr @buchar_sparsematrix_new(i64 noundef %0, i64 noundef %1, i64 noundef %2) unnamed_addr #11 {
  %4 = load i32, ptr @kBucharSparseMatrixTypeId, align 4, !tbaa !15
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
  store i32 %count.i4.pre, ptr @kBucharSparseMatrixTypeId, align 4, !tbaa !15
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.80) #28
  unreachable

20:                                               ; preds = %bucle_arc_alloc.exit
  %21 = add i64 %0, 1
  %22 = icmp slt i64 %21, 0
  br i1 %22, label %23, label %24

23:                                               ; preds = %20
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.80, i64 noundef %21) #28
  unreachable

24:                                               ; preds = %20
  %25 = icmp samesign ugt i64 %21, 2305843009213693951
  br i1 %25, label %26, label %27

26:                                               ; preds = %24
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.80, i64 noundef %21) #28
  unreachable

27:                                               ; preds = %24
  %28 = tail call i64 @llvm.umax.i64(i64 %21, i64 1)
  %29 = tail call ptr @calloc(i64 noundef %28, i64 noundef 8) #29
  %30 = icmp eq ptr %29, null
  br i1 %30, label %31, label %32

31:                                               ; preds = %27
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.80) #28
  unreachable

32:                                               ; preds = %27
  store ptr %29, ptr %payload.i, align 8, !tbaa !34
  %33 = getelementptr i8, ptr %hdr.i, i64 24
  %34 = getelementptr i8, ptr %hdr.i, i64 40
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %33, i8 0, i64 16, i1 false)
  store i64 %0, ptr %34, align 8, !tbaa !68
  %35 = getelementptr i8, ptr %hdr.i, i64 48
  store i64 %1, ptr %35, align 8, !tbaa !69
  %36 = getelementptr i8, ptr %hdr.i, i64 56
  store i64 0, ptr %36, align 8, !tbaa !31
  %37 = getelementptr i8, ptr %hdr.i, i64 64
  store i64 %2, ptr %37, align 8, !tbaa !67
  ret ptr %payload.i
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @buchar_sparsematrix_nnz(ptr noundef readonly captures(none) %0) local_unnamed_addr #13 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %3 = load i64, ptr %2, align 8, !tbaa !31
  ret i64 %3
}

; Function Attrs: nofree nounwind uwtable
define dso_local noundef nonnull ptr @buchar_sparsematrix_clone(ptr noundef readonly captures(none) %0) local_unnamed_addr #4 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %3 = load i64, ptr %2, align 8, !tbaa !68
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %5 = load i64, ptr %4, align 8, !tbaa !31
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %7 = load i64, ptr %6, align 8, !tbaa !67
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %9 = load i64, ptr %8, align 8, !tbaa !69
  %10 = tail call fastcc ptr @buchar_sparsematrix_new(i64 noundef %3, i64 noundef %9, i64 noundef %7)
  %11 = load ptr, ptr %10, align 8, !tbaa !34
  %12 = load ptr, ptr %0, align 8, !tbaa !34
  %13 = shl i64 %3, 3
  %14 = add i64 %13, 8
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %11, ptr align 1 %12, i64 %14, i1 false)
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %16 = load ptr, ptr %15, align 8, !tbaa !48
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
  %23 = tail call ptr @malloc(i64 noundef range(i64 1, 0) %17) #32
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
  store ptr %28, ptr %29, align 8, !tbaa !48
  %30 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %31 = load ptr, ptr %30, align 8, !tbaa !49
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
  %38 = tail call ptr @malloc(i64 noundef range(i64 1, 0) %32) #32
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
  store ptr %43, ptr %44, align 8, !tbaa !49
  %45 = getelementptr inbounds nuw i8, ptr %10, i64 40
  store i64 %5, ptr %45, align 8, !tbaa !31
  ret ptr %10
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
  %13 = load i64, ptr %12, align 8, !tbaa !30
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
  %21 = load i64, ptr %18, align 8, !tbaa !29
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
  %29 = load i64, ptr %28, align 8, !tbaa !29
  %30 = icmp sgt i64 %29, -1
  br i1 %30, label %31, label %39

31:                                               ; preds = %.preheader33
  %32 = getelementptr i8, ptr %28, i64 8
  %33 = load i64, ptr %32, align 8, !tbaa !29
  %34 = icmp slt i64 %29, %1
  %35 = icmp sgt i64 %33, -1
  %36 = icmp slt i64 %33, %2
  %37 = and i1 %35, %36
  %38 = select i1 %34, i1 %37, i1 false
  br i1 %38, label %40, label %39

39:                                               ; preds = %31, %.preheader33
  tail call void @buchar_sparse_coord_error() #28
  unreachable

40:                                               ; preds = %31
  %41 = getelementptr i64, ptr %18, i64 %29
  %42 = getelementptr i8, ptr %41, i64 8
  %43 = load i64, ptr %42, align 8, !tbaa !29
  %44 = add i64 %43, 1
  store i64 %44, ptr %42, align 8, !tbaa !29
  %45 = add nuw nsw i64 %26, 1
  %46 = icmp eq i64 %45, %13
  br i1 %46, label %.loopexit34.thread, label %.preheader33, !llvm.loop !134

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
  %59 = load i64, ptr %58, align 8, !tbaa !29
  %60 = add i64 %59, %54
  store i64 %60, ptr %58, align 8, !tbaa !29
  %61 = add nuw nsw i64 %56, 1
  %62 = icmp eq i64 %61, %22
  br i1 %62, label %.loopexit32, label %53, !llvm.loop !135

.loopexit32:                                      ; preds = %53, %47
  %63 = icmp slt i64 %13, 0
  br i1 %63, label %.loopexit32.thread, label %64

.loopexit32.thread:                               ; preds = %.loopexit34, %.loopexit32
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.80, i64 noundef %13) #28
  unreachable

64:                                               ; preds = %.loopexit32
  %65 = icmp samesign ugt i64 %13, 2305843009213693951
  br i1 %65, label %66, label %67

66:                                               ; preds = %64
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.80, i64 noundef %13) #28
  unreachable

67:                                               ; preds = %64
  %68 = tail call ptr @calloc(i64 noundef %13, i64 noundef 8) #29
  %69 = icmp eq ptr %68, null
  br i1 %69, label %70, label %71

70:                                               ; preds = %67
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.80) #28
  unreachable

71:                                               ; preds = %67
  %72 = icmp eq i64 %11, 0
  br i1 %72, label %77, label %73

73:                                               ; preds = %71
  %74 = tail call { i64, i1 } @llvm.umul.with.overflow.i64(i64 %11, i64 %13)
  %75 = extractvalue { i64, i1 } %74, 1
  br i1 %75, label %76, label %77

76:                                               ; preds = %73
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.80, i64 noundef %13) #28
  unreachable

77:                                               ; preds = %73, %71
  %78 = tail call i64 @llvm.umax.i64(i64 %11, i64 1)
  %79 = tail call ptr @calloc(i64 noundef %13, i64 noundef %78) #29
  %80 = icmp eq ptr %79, null
  br i1 %80, label %81, label %82

81:                                               ; preds = %77
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.80) #28
  unreachable

82:                                               ; preds = %77
  %83 = add nuw i64 %1, 1
  %84 = icmp slt i64 %83, 0
  br i1 %84, label %85, label %86

85:                                               ; preds = %82
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.80, i64 noundef %83) #28
  unreachable

86:                                               ; preds = %82
  %87 = icmp samesign ugt i64 %1, 2305843009213693950
  br i1 %87, label %88, label %89

88:                                               ; preds = %86
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.80, i64 noundef %83) #28
  unreachable

89:                                               ; preds = %86
  %90 = tail call ptr @calloc(i64 noundef %83, i64 noundef 8) #29
  %91 = icmp eq ptr %90, null
  br i1 %91, label %92, label %93

92:                                               ; preds = %89
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.80) #28
  unreachable

93:                                               ; preds = %89
  %94 = shl nuw i64 %83, 3
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(1) %90, ptr noundef nonnull align 1 dereferenceable(1) %18, i64 %94, i1 false)
  %95 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %96 = load ptr, ptr %95, align 8, !tbaa !42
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
  %110 = load i64, ptr %109, align 8, !tbaa !29
  %111 = add i64 %110, %106
  store i64 %111, ptr %109, align 8, !tbaa !29
  %112 = getelementptr inbounds nuw i8, ptr %108, i64 16
  %113 = load i64, ptr %112, align 8, !tbaa !29
  %114 = add i64 %113, %111
  store i64 %114, ptr %112, align 8, !tbaa !29
  %115 = getelementptr inbounds nuw i8, ptr %108, i64 24
  %116 = load i64, ptr %115, align 8, !tbaa !29
  %117 = add i64 %116, %114
  store i64 %117, ptr %115, align 8, !tbaa !29
  %118 = add nuw nsw i64 %107, 4
  %119 = getelementptr inbounds nuw i64, ptr %18, i64 %118
  %120 = load i64, ptr %119, align 8, !tbaa !29
  %121 = add i64 %120, %117
  store i64 %121, ptr %119, align 8, !tbaa !29
  %122 = icmp eq i64 %118, %25
  br i1 %122, label %47, label %105, !llvm.loop !136

.loopexit31:                                      ; preds = %201
  %123 = tail call ptr @calloc(i64 noundef %83, i64 noundef 8) #29
  %124 = icmp eq ptr %123, null
  br i1 %124, label %125, label %126

125:                                              ; preds = %.loopexit31
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.80) #28
  unreachable

126:                                              ; preds = %.loopexit31
  %127 = and i64 %4, 65536
  %128 = icmp eq i64 %127, 0
  br label %210

129:                                              ; preds = %93, %201
  %130 = phi i64 [ 0, %93 ], [ %202, %201 ]
  %131 = shl i64 %130, 4
  %132 = getelementptr inbounds i8, ptr %17, i64 %131
  %133 = load i64, ptr %132, align 8, !tbaa !29
  %134 = getelementptr inbounds i64, ptr %90, i64 %133
  %135 = load i64, ptr %134, align 8, !tbaa !29
  %136 = add i64 %135, 1
  store i64 %136, ptr %134, align 8, !tbaa !29
  %137 = getelementptr i8, ptr %132, i64 8
  %138 = load i64, ptr %137, align 8, !tbaa !29
  %139 = getelementptr inbounds i64, ptr %68, i64 %135
  store i64 %138, ptr %139, align 8, !tbaa !29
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
  %144 = load i8, ptr %141, align 1, !noalias !137
  %145 = zext i8 %144 to i64
  br label %154

146:                                              ; preds = %142
  %147 = load i16, ptr %141, align 1, !noalias !137
  %148 = zext i16 %147 to i64
  br label %154

149:                                              ; preds = %142
  %150 = load i32, ptr %141, align 1, !noalias !137
  %151 = zext i32 %150 to i64
  br label %154

152:                                              ; preds = %142
  %153 = load i64, ptr %141, align 1, !noalias !137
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
  %163 = load double, ptr %141, align 1, !noalias !137
  br i1 %98, label %164, label %176

164:                                              ; preds = %162
  %165 = getelementptr inbounds nuw i8, ptr %141, i64 8
  %166 = load double, ptr %165, align 1, !noalias !137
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
  br i1 %203, label %.loopexit31, label %129, !llvm.loop !140

.loopexit26:                                      ; preds = %491, %.loopexit28
  %204 = phi i64 [ %213, %.loopexit28 ], [ %492, %491 ]
  %205 = icmp eq i64 %214, %1
  br i1 %205, label %.loopexit30, label %210, !llvm.loop !141

.loopexit30:                                      ; preds = %.loopexit26
  %206 = getelementptr inbounds nuw i64, ptr %123, i64 %1
  store i64 %204, ptr %206, align 8, !tbaa !29
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(1) %18, ptr noundef nonnull align 1 dereferenceable(1) %123, i64 %94, i1 false)
  tail call void @free(ptr noundef %123)
  tail call void @free(ptr noundef %90)
  %207 = getelementptr inbounds nuw i8, ptr %14, i64 8
  store ptr %68, ptr %207, align 8, !tbaa !48
  %208 = getelementptr inbounds nuw i8, ptr %14, i64 16
  store ptr %79, ptr %208, align 8, !tbaa !49
  %209 = getelementptr inbounds nuw i8, ptr %14, i64 40
  store i64 %204, ptr %209, align 8, !tbaa !31
  br label %495

210:                                              ; preds = %126, %.loopexit26
  %211 = phi i64 [ %21, %126 ], [ %216, %.loopexit26 ]
  %212 = phi i64 [ 0, %126 ], [ %214, %.loopexit26 ]
  %213 = phi i64 [ 0, %126 ], [ %204, %.loopexit26 ]
  %214 = add nuw nsw i64 %212, 1
  %215 = getelementptr inbounds nuw i64, ptr %18, i64 %214
  %216 = load i64, ptr %215, align 8, !tbaa !29
  %217 = getelementptr inbounds nuw i64, ptr %123, i64 %212
  store i64 %213, ptr %217, align 8, !tbaa !29
  %218 = icmp slt i64 %211, %216
  br i1 %218, label %.preheader29, label %.loopexit28

.preheader29:                                     ; preds = %210, %.loopexit
  %219 = phi i64 [ %304, %.loopexit ], [ %211, %210 ]
  %220 = icmp sgt i64 %219, %211
  br i1 %220, label %221, label %.loopexit

221:                                              ; preds = %.preheader29
  %222 = getelementptr inbounds i64, ptr %68, i64 %219
  %223 = load i64, ptr %222, align 8, !tbaa !29
  br label %224

224:                                              ; preds = %221, %302
  %225 = phi i64 [ %226, %302 ], [ %219, %221 ]
  %226 = add nsw i64 %225, -1
  %227 = getelementptr inbounds i64, ptr %68, i64 %226
  %228 = load i64, ptr %227, align 8, !tbaa !29
  %229 = icmp slt i64 %223, %228
  br i1 %229, label %230, label %.loopexit

230:                                              ; preds = %224
  %231 = getelementptr inbounds i64, ptr %68, i64 %225
  store i64 %228, ptr %231, align 8, !tbaa !29
  store i64 %223, ptr %227, align 8, !tbaa !29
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
  %236 = load i8, ptr %233, align 1, !noalias !142
  %237 = zext i8 %236 to i64
  br label %246

238:                                              ; preds = %234
  %239 = load i16, ptr %233, align 1, !noalias !142
  %240 = zext i16 %239 to i64
  br label %246

241:                                              ; preds = %234
  %242 = load i32, ptr %233, align 1, !noalias !142
  %243 = zext i32 %242 to i64
  br label %246

244:                                              ; preds = %234
  %245 = load i64, ptr %233, align 1, !noalias !142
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
  %255 = load i64, ptr %233, align 1, !noalias !142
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
  %261 = load i8, ptr %259, align 1, !noalias !145
  %262 = zext i8 %261 to i64
  br label %271

263:                                              ; preds = %256
  %264 = load i16, ptr %259, align 1, !noalias !145
  %265 = zext i16 %264 to i64
  br label %271

266:                                              ; preds = %256
  %267 = load i32, ptr %259, align 1, !noalias !145
  %268 = zext i32 %267 to i64
  br label %271

269:                                              ; preds = %256
  %270 = load i64, ptr %259, align 1, !noalias !145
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
  %294 = load i64, ptr %293, align 1, !noalias !145
  store i64 %294, ptr %233, align 1
  store i64 %255, ptr %293, align 1
  br label %302

295:                                              ; preds = %254
  %296 = getelementptr inbounds nuw i8, ptr %233, i64 8
  %297 = load i64, ptr %296, align 1, !noalias !142
  %298 = mul i64 %226, %11
  %299 = getelementptr inbounds i8, ptr %79, i64 %298
  %300 = getelementptr inbounds nuw i8, ptr %299, i64 8
  %301 = load <2 x i64>, ptr %299, align 1, !noalias !50
  store <2 x i64> %301, ptr %233, align 1
  store i64 %255, ptr %299, align 1
  store i64 %297, ptr %300, align 1
  br label %302

302:                                              ; preds = %291, %281, %284, %287, %290, %295
  %303 = icmp sgt i64 %226, %211
  br i1 %303, label %224, label %.loopexit, !llvm.loop !148

.loopexit:                                        ; preds = %224, %302, %.preheader29
  %304 = add nsw i64 %219, 1
  %305 = icmp eq i64 %304, %216
  br i1 %305, label %.preheader27, label %.preheader29, !llvm.loop !149

.loopexit28:                                      ; preds = %422, %210
  %306 = phi i64 [ %213, %210 ], [ %423, %422 ]
  %307 = icmp slt i64 %213, %306
  br i1 %307, label %.preheader, label %.loopexit26

.preheader27:                                     ; preds = %.loopexit, %422
  %308 = phi i64 [ %424, %422 ], [ %211, %.loopexit ]
  %309 = phi i64 [ %423, %422 ], [ %213, %.loopexit ]
  %310 = getelementptr inbounds i64, ptr %68, i64 %308
  %311 = load i64, ptr %310, align 8, !tbaa !29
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
  %316 = load i8, ptr %313, align 1, !noalias !150
  %317 = zext i8 %316 to i64
  br label %326

318:                                              ; preds = %314
  %319 = load i16, ptr %313, align 1, !noalias !150
  %320 = zext i16 %319 to i64
  br label %326

321:                                              ; preds = %314
  %322 = load i32, ptr %313, align 1, !noalias !150
  %323 = zext i32 %322 to i64
  br label %326

324:                                              ; preds = %314
  %325 = load i64, ptr %313, align 1, !noalias !150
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
  %335 = load double, ptr %313, align 1, !noalias !150
  br i1 %99, label %336, label %339

336:                                              ; preds = %334
  %337 = getelementptr inbounds nuw i8, ptr %313, i64 8
  %338 = load double, ptr %337, align 1, !noalias !150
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
  %347 = load i64, ptr %346, align 8, !tbaa !29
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
  %354 = load i8, ptr %351, align 1, !noalias !153
  %355 = zext i8 %354 to i64
  br label %364

356:                                              ; preds = %352
  %357 = load i16, ptr %351, align 1, !noalias !153
  %358 = zext i16 %357 to i64
  br label %364

359:                                              ; preds = %352
  %360 = load i32, ptr %351, align 1, !noalias !153
  %361 = zext i32 %360 to i64
  br label %364

362:                                              ; preds = %352
  %363 = load i64, ptr %351, align 1, !noalias !153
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
  %373 = load double, ptr %351, align 1, !noalias !153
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
  %399 = load double, ptr %398, align 1, !noalias !153
  %400 = insertelement <2 x double> poison, double %341, i64 0
  %401 = insertelement <2 x double> %400, double %340, i64 1
  %402 = insertelement <2 x double> poison, double %373, i64 0
  %403 = insertelement <2 x double> %402, double %399, i64 1
  %404 = fadd <2 x double> %401, %403
  store <2 x double> %404, ptr %351, align 1
  br label %422

405:                                              ; preds = %344, %339
  %406 = getelementptr inbounds i64, ptr %68, i64 %309
  store i64 %311, ptr %406, align 8, !tbaa !29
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
  br i1 %425, label %.loopexit28, label %.preheader27, !llvm.loop !156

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
  %432 = load i8, ptr %429, align 1, !noalias !157
  %433 = zext i8 %432 to i64
  br label %442

434:                                              ; preds = %430
  %435 = load i16, ptr %429, align 1, !noalias !157
  %436 = zext i16 %435 to i64
  br label %442

437:                                              ; preds = %430
  %438 = load i32, ptr %429, align 1, !noalias !157
  %439 = zext i32 %438 to i64
  br label %442

440:                                              ; preds = %430
  %441 = load i64, ptr %429, align 1, !noalias !157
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
  %451 = load double, ptr %429, align 1, !noalias !157
  br i1 %99, label %452, label %461

452:                                              ; preds = %450
  %453 = getelementptr inbounds nuw i8, ptr %429, i64 8
  %454 = load double, ptr %453, align 1, !noalias !157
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
  %465 = load i64, ptr %464, align 8, !tbaa !29
  %466 = getelementptr inbounds i64, ptr %68, i64 %427
  store i64 %465, ptr %466, align 8, !tbaa !29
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
  %478 = load i64, ptr %477, align 8, !tbaa !29
  %479 = getelementptr inbounds i64, ptr %68, i64 %427
  store i64 %478, ptr %479, align 8, !tbaa !29
  %480 = mul i64 %427, %11
  %481 = getelementptr inbounds i8, ptr %79, i64 %480
  store double %451, ptr %481, align 1
  br label %489

482:                                              ; preds = %452
  %483 = getelementptr inbounds i64, ptr %68, i64 %426
  %484 = load i64, ptr %483, align 8, !tbaa !29
  %485 = getelementptr inbounds i64, ptr %68, i64 %427
  store i64 %484, ptr %485, align 8, !tbaa !29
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
  br i1 %494, label %.loopexit26, label %.preheader, !llvm.loop !160

495:                                              ; preds = %5, %.loopexit30
  ret ptr %14
}

; Function Attrs: nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i64 @buchar_sparsematrix_entry_at(ptr noundef readonly captures(none) %0, i64 noundef %1, ptr noundef writeonly captures(none) %2, ptr noundef writeonly captures(none) %3) local_unnamed_addr #25 {
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %6 = load i64, ptr %5, align 8, !tbaa !68
  %7 = icmp sgt i64 %6, 0
  br i1 %7, label %8, label %.loopexit

8:                                                ; preds = %4
  %9 = load ptr, ptr %0, align 8, !tbaa !34
  br label %10

10:                                               ; preds = %8, %10
  %11 = phi i64 [ 0, %8 ], [ %21, %10 ]
  %12 = phi i64 [ %6, %8 ], [ %20, %10 ]
  %13 = sub i64 %12, %11
  %14 = sdiv i64 %13, 2
  %15 = add i64 %14, %11
  %16 = add i64 %15, 1
  %17 = getelementptr inbounds i64, ptr %9, i64 %16
  %18 = load i64, ptr %17, align 8, !tbaa !29
  %19 = icmp sgt i64 %18, %1
  %20 = select i1 %19, i64 %15, i64 %12
  %21 = select i1 %19, i64 %11, i64 %16
  %22 = icmp slt i64 %21, %20
  br i1 %22, label %10, label %.loopexit, !llvm.loop !76

.loopexit:                                        ; preds = %10, %4
  %23 = phi i64 [ 0, %4 ], [ %21, %10 ]
  store i64 %23, ptr %3, align 8, !tbaa !29
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %25 = load ptr, ptr %24, align 8, !tbaa !49
  %26 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %27 = load i64, ptr %26, align 8, !tbaa !67
  %28 = mul i64 %27, %1
  %29 = getelementptr inbounds i8, ptr %25, i64 %28
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %2, ptr align 1 %29, i64 %27, i1 false)
  %30 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %31 = load ptr, ptr %30, align 8, !tbaa !48
  %32 = getelementptr inbounds i64, ptr %31, i64 %1
  %33 = load i64, ptr %32, align 8, !tbaa !29
  ret i64 %33
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_sparsematrix_get(ptr noundef readonly captures(none) %0, i64 noundef %1, i64 noundef %2, ptr noundef writeonly captures(none) %3) local_unnamed_addr #4 {
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %6 = load i64, ptr %5, align 8, !tbaa !67
  %7 = icmp slt i64 %1, 0
  br i1 %7, label %18, label %8

8:                                                ; preds = %4
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %10 = load i64, ptr %9, align 8, !tbaa !68
  %11 = icmp sge i64 %1, %10
  %12 = icmp slt i64 %2, 0
  %13 = or i1 %12, %11
  br i1 %13, label %18, label %14

14:                                               ; preds = %8
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %16 = load i64, ptr %15, align 8, !tbaa !69
  %17 = icmp slt i64 %2, %16
  br i1 %17, label %19, label %18

18:                                               ; preds = %14, %8, %4
  tail call void @buchar_sparse_index_error(i64 noundef %1, i64 noundef %2) #28
  unreachable

19:                                               ; preds = %14
  %20 = load ptr, ptr %0, align 8, !tbaa !34
  %21 = getelementptr inbounds nuw i64, ptr %20, i64 %1
  %22 = load i64, ptr %21, align 8, !tbaa !29
  %23 = getelementptr i8, ptr %21, i64 8
  %24 = load i64, ptr %23, align 8, !tbaa !29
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
  %34 = load ptr, ptr %25, align 8, !tbaa !48
  %35 = getelementptr inbounds i64, ptr %34, i64 %33
  %36 = load i64, ptr %35, align 8, !tbaa !29
  %37 = icmp eq i64 %36, %2
  %38 = icmp slt i64 %36, %2
  %39 = add i64 %33, 1
  %40 = select i1 %38, i64 %27, i64 %33
  %41 = select i1 %38, i64 %39, i64 %28
  br i1 %37, label %42, label %26, !llvm.loop !70

42:                                               ; preds = %30
  %43 = icmp sgt i64 %33, -1
  br i1 %43, label %44, label %.loopexit

44:                                               ; preds = %42
  %45 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %46 = load ptr, ptr %45, align 8, !tbaa !49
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
  %6 = load i64, ptr %5, align 8, !tbaa !67
  %7 = icmp slt i64 %1, 0
  br i1 %7, label %18, label %8

8:                                                ; preds = %4
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %10 = load i64, ptr %9, align 8, !tbaa !68
  %11 = icmp sge i64 %1, %10
  %12 = icmp slt i64 %2, 0
  %13 = or i1 %12, %11
  br i1 %13, label %18, label %14

14:                                               ; preds = %8
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %16 = load i64, ptr %15, align 8, !tbaa !69
  %17 = icmp slt i64 %2, %16
  br i1 %17, label %19, label %18

18:                                               ; preds = %14, %8, %4
  tail call void @buchar_sparse_index_error(i64 noundef %1, i64 noundef %2) #28
  unreachable

19:                                               ; preds = %14
  %20 = load ptr, ptr %0, align 8, !tbaa !34
  %21 = getelementptr inbounds nuw i64, ptr %20, i64 %1
  %22 = load i64, ptr %21, align 8, !tbaa !29
  %23 = getelementptr i8, ptr %21, i64 8
  %24 = load i64, ptr %23, align 8, !tbaa !29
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
  %34 = load ptr, ptr %25, align 8, !tbaa !48
  %35 = getelementptr inbounds i64, ptr %34, i64 %33
  %36 = load i64, ptr %35, align 8, !tbaa !29
  %37 = icmp eq i64 %36, %2
  %38 = icmp slt i64 %36, %2
  %39 = add i64 %33, 1
  %40 = select i1 %38, i64 %27, i64 %33
  %41 = select i1 %38, i64 %39, i64 %28
  br i1 %37, label %42, label %26, !llvm.loop !71

42:                                               ; preds = %30
  %43 = icmp slt i64 %33, 0
  br i1 %43, label %.loopexit, label %44

.loopexit:                                        ; preds = %26, %42
  tail call void @buchar_sparse_absent_error(i64 noundef %1, i64 noundef %2) #28
  unreachable

44:                                               ; preds = %42
  %45 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %46 = load ptr, ptr %45, align 8, !tbaa !49
  %47 = mul i64 %33, %6
  %48 = getelementptr inbounds i8, ptr %46, i64 %47
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %48, ptr align 1 %3, i64 %6, i1 false)
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_sparsematrix_replace_values(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, i64 noundef %2, i64 noundef %3) local_unnamed_addr #4 {
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %6 = load i64, ptr %5, align 8, !tbaa !31
  %7 = icmp eq i64 %3, %6
  br i1 %7, label %9, label %8

8:                                                ; preds = %4
  tail call void @buchar_linalg_extent_error(ptr noundef nonnull @.str.5.83, ptr noundef nonnull @.str.6.84, i64 noundef %6, i64 noundef %3) #28
  unreachable

9:                                                ; preds = %4
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %11 = load i64, ptr %10, align 8, !tbaa !67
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
  %24 = load ptr, ptr %14, align 8, !tbaa !49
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
  %32 = load ptr, ptr %14, align 8, !tbaa !49
  %33 = mul i64 %31, %11
  %34 = getelementptr inbounds i8, ptr %32, i64 %33
  %35 = mul i64 %31, %15
  %36 = getelementptr inbounds i8, ptr %1, i64 %35
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %34, ptr align 1 %36, i64 %11, i1 false)
  %37 = or disjoint i64 %31, 1
  %38 = load ptr, ptr %14, align 8, !tbaa !49
  %39 = mul i64 %37, %11
  %40 = getelementptr inbounds i8, ptr %38, i64 %39
  %41 = mul i64 %37, %15
  %42 = getelementptr inbounds i8, ptr %1, i64 %41
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %40, ptr align 1 %42, i64 %11, i1 false)
  %43 = add nuw i64 %31, 2
  %44 = icmp eq i64 %43, %19
  br i1 %44, label %20, label %30, !llvm.loop !75
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #6 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.12.133, ptr noundef nonnull @.str.110) #28
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.12.133, ptr noundef %0) #28
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.157)
  tail call void @exit(i32 noundef 1) #30
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #6 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.12.133, ptr noundef nonnull @.str.2.112) #28
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.12.133, ptr noundef %0) #28
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.12.133, ptr noundef nonnull @.str.3.113) #28
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.116, i64 noundef %1) #28
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.158)
  tail call void @exit(i32 noundef 1) #30
  unreachable
}

; Function Attrs: mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define internal void @buchar_string_arc_destructor(ptr noundef readonly captures(none) %0) #22 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !161
  tail call void @free(ptr noundef %3)
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local noundef nonnull ptr @buchar_string_from_literal(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #11 {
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.121) #28
  unreachable

19:                                               ; preds = %bucle_arc_alloc.exit.i
  %20 = getelementptr i8, ptr %hdr.i.i, i64 24
  store i64 %1, ptr %20, align 8, !tbaa !164
  %21 = add i64 %1, 1
  %22 = icmp slt i64 %21, 0
  br i1 %22, label %23, label %24

23:                                               ; preds = %19
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.121, i64 noundef %21) #28
  unreachable

24:                                               ; preds = %19
  %25 = tail call i64 @llvm.umax.i64(i64 %21, i64 1)
  %26 = tail call ptr @malloc(i64 noundef %25) #32
  %27 = icmp eq ptr %26, null
  br i1 %27, label %28, label %buchar_string_alloc.exit

28:                                               ; preds = %24
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.121) #28
  unreachable

buchar_string_alloc.exit:                         ; preds = %24
  %29 = getelementptr i8, ptr %hdr.i.i, i64 32
  store ptr %26, ptr %29, align 8, !tbaa !161
  store i8 0, ptr %26, align 1, !tbaa !130
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %26, ptr align 1 %0, i64 %1, i1 false)
  %30 = getelementptr inbounds i8, ptr %26, i64 %1
  store i8 0, ptr %30, align 1, !tbaa !130
  store i64 %1, ptr %payload.i.i, align 8, !tbaa !165
  ret ptr %payload.i.i
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i64 0, 2) i64 @buchar_string_eq(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #26 {
  %3 = load i64, ptr %0, align 8, !tbaa !165
  %4 = load i64, ptr %1, align 8, !tbaa !165
  %5 = icmp eq i64 %3, %4
  br i1 %5, label %6, label %14

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %8 = load ptr, ptr %7, align 8, !tbaa !161
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %10 = load ptr, ptr %9, align 8, !tbaa !161
  %11 = tail call i32 @memcmp(ptr noundef %8, ptr noundef %10, i64 noundef %3)
  %12 = icmp eq i32 %11, 0
  %13 = zext i1 %12 to i64
  br label %14

14:                                               ; preds = %2, %6
  %15 = phi i64 [ %13, %6 ], [ 0, %2 ]
  ret i64 %15
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_string_noeol(ptr noundef readonly captures(none) %0) local_unnamed_addr #4 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !161
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.12.133, ptr noundef %3) #28
  ret void
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i64 0, 2) i64 @buchar_variant_eq(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #26 {
  %3 = load i64, ptr %0, align 8, !tbaa !166
  %4 = load i64, ptr %1, align 8, !tbaa !166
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
  %9 = load i64, ptr %8, align 8, !tbaa !29
  %10 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %11 = load i64, ptr %10, align 8, !tbaa !29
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
  %33 = load i64, ptr %32, align 8, !tbaa !29
  %34 = inttoptr i64 %33 to ptr
  %35 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %36 = load i64, ptr %35, align 8, !tbaa !29
  %37 = inttoptr i64 %36 to ptr
  %38 = load i64, ptr %34, align 8, !tbaa !165
  %39 = load i64, ptr %37, align 8, !tbaa !165
  %40 = icmp eq i64 %38, %39
  br i1 %40, label %41, label %buchar_string_eq.exit

41:                                               ; preds = %31
  %42 = getelementptr inbounds nuw i8, ptr %34, i64 16
  %43 = load ptr, ptr %42, align 8, !tbaa !161
  %44 = getelementptr inbounds nuw i8, ptr %37, i64 16
  %45 = load ptr, ptr %44, align 8, !tbaa !161
  %46 = tail call i32 @memcmp(ptr noundef %43, ptr noundef %45, i64 noundef %38)
  %47 = icmp eq i32 %46, 0
  br label %buchar_string_eq.exit

buchar_string_eq.exit:                            ; preds = %41, %31, %6, %19, %25, %2, %13, %7
  %.shrunk = phi i1 [ false, %6 ], [ %30, %25 ], [ %12, %7 ], [ %18, %13 ], [ false, %2 ], [ false, %19 ], [ %47, %41 ], [ false, %31 ]
  %48 = zext i1 %.shrunk to i64
  ret i64 %48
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
attributes #12 = { mustprogress nofree nounwind willreturn memory(readwrite, argmem: none, target_mem0: none, target_mem1: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #13 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #14 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #15 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #16 = { mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #17 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #18 = { mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #19 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #20 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: read) "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #21 = { mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem0: none, target_mem1: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #22 = { mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #23 = { mustprogress nofree norecurse nosync nounwind willreturn memory(write, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #24 = { nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #25 = { nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #26 = { mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #27 = { nofree nounwind }
attributes #28 = { nounwind }
attributes #29 = { allocsize(0,1) }
attributes #30 = { cold noreturn nounwind }
attributes #31 = { allocsize(1) }
attributes #32 = { allocsize(0) }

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
!7 = !DIFile(filename: "languages/buchar/runtime\\buchar_sparse_rt.c", directory: ".")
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
!24 = !{!25, !26, i64 16}
!25 = !{!"BucharSparseArray", !26, i64 0, !27, i64 8, !26, i64 16, !28, i64 24, !28, i64 32, !28, i64 40, !28, i64 48}
!26 = !{!"p1 long long", !27, i64 0}
!27 = !{!"any pointer", !17, i64 0}
!28 = !{!"long long", !17, i64 0}
!29 = !{!28, !28, i64 0}
!30 = !{!25, !28, i64 32}
!31 = !{!32, !28, i64 40}
!32 = !{!"BucharSparseMatrix", !26, i64 0, !26, i64 8, !27, i64 16, !28, i64 24, !28, i64 32, !28, i64 40, !28, i64 48}
!33 = !{!25, !26, i64 0}
!34 = !{!32, !26, i64 0}
!35 = distinct !{!35, !36, !37, !38, !39}
!36 = !{!"llvm.loop.mustprogress"}
!37 = !{!"llvm.loop.vectorize.width", i32 1}
!38 = !{!"llvm.loop.interleave.count", i32 1}
!39 = !{!"llvm.loop.unroll.runtime.disable"}
!40 = distinct !{!40, !41, !37, !38}
!41 = !{!"llvm.loop.unroll.disable"}
!42 = !{!25, !27, i64 8}
!43 = !{!44}
!44 = distinct !{!44, !45, !"value_at: argument 0"}
!45 = distinct !{!45, !"value_at"}
!46 = distinct !{!46, !36, !37, !38, !39}
!47 = distinct !{!47, !36, !37, !38, !39}
!48 = !{!32, !26, i64 8}
!49 = !{!32, !27, i64 16}
!50 = !{}
!51 = !{!52}
!52 = distinct !{!52, !53, !"value_at: argument 0"}
!53 = distinct !{!53, !"value_at"}
!54 = distinct !{!54, !36, !37, !38, !39}
!55 = distinct !{!55, !36, !37, !38, !39}
!56 = !{!57}
!57 = distinct !{!57, !58, !"value_at: argument 0"}
!58 = distinct !{!58, !"value_at"}
!59 = !{!60}
!60 = distinct !{!60, !61, !"value_at: argument 0"}
!61 = distinct !{!61, !"value_at"}
!62 = distinct !{!62, !36, !37, !38, !39}
!63 = !{!64}
!64 = distinct !{!64, !65, !"value_at: argument 0"}
!65 = distinct !{!65, !"value_at"}
!66 = distinct !{!66, !36, !37, !38, !39}
!67 = !{!32, !28, i64 48}
!68 = !{!32, !28, i64 24}
!69 = !{!32, !28, i64 32}
!70 = distinct !{!70, !36, !37, !38, !39}
!71 = distinct !{!71, !36, !37, !38, !39}
!72 = !{!27, !27, i64 0}
!73 = !{!74, !74, i64 0}
!74 = !{!"_BitInt(64)", !17, i64 0}
!75 = distinct !{!75, !36, !37, !38, !39}
!76 = distinct !{!76, !36, !37, !38, !39}
!77 = distinct !{!77, !36, !37, !38, !39}
!78 = distinct !{!78, !41, !37, !38}
!79 = !{!80}
!80 = distinct !{!80, !81, !"value_at: argument 0"}
!81 = distinct !{!81, !"value_at"}
!82 = distinct !{!82, !36, !37, !38, !39}
!83 = distinct !{!83, !36, !37, !38, !39}
!84 = !{!85}
!85 = distinct !{!85, !86, !"value_at: argument 0"}
!86 = distinct !{!86, !"value_at"}
!87 = distinct !{!87, !36, !37, !38, !39}
!88 = distinct !{!88, !36, !37, !38, !39}
!89 = !{!90}
!90 = distinct !{!90, !91, !"value_at: argument 0"}
!91 = distinct !{!91, !"value_at"}
!92 = !{!93}
!93 = distinct !{!93, !94, !"value_at: argument 0"}
!94 = distinct !{!94, !"value_at"}
!95 = distinct !{!95, !36, !37, !38, !39}
!96 = !{!97}
!97 = distinct !{!97, !98, !"value_at: argument 0"}
!98 = distinct !{!98, !"value_at"}
!99 = distinct !{!99, !36, !37, !38, !39}
!100 = distinct !{!100, !36, !37, !38, !39}
!101 = distinct !{!101, !41, !37, !38}
!102 = !{!103}
!103 = distinct !{!103, !104, !"value_at: argument 0"}
!104 = distinct !{!104, !"value_at"}
!105 = distinct !{!105, !36, !37, !38, !39}
!106 = distinct !{!106, !36, !37, !38, !39}
!107 = !{!108}
!108 = distinct !{!108, !109, !"value_at: argument 0"}
!109 = distinct !{!109, !"value_at"}
!110 = distinct !{!110, !36, !37, !38, !39}
!111 = distinct !{!111, !36, !37, !38, !39}
!112 = !{!113}
!113 = distinct !{!113, !114, !"value_at: argument 0"}
!114 = distinct !{!114, !"value_at"}
!115 = !{!116}
!116 = distinct !{!116, !117, !"value_at: argument 0"}
!117 = distinct !{!117, !"value_at"}
!118 = distinct !{!118, !36, !37, !38, !39}
!119 = !{!120}
!120 = distinct !{!120, !121, !"value_at: argument 0"}
!121 = distinct !{!121, !"value_at"}
!122 = distinct !{!122, !36, !37, !38, !39}
!123 = distinct !{!123, !36, !37, !38, !39}
!124 = distinct !{!124, !41, !37, !38}
!125 = distinct !{!125, !36, !37, !38, !39}
!126 = distinct !{!126, !36, !127, !37, !38, !39}
!127 = !{!"llvm.loop.peeled.count", i32 1}
!128 = distinct !{!128, !36, !129, !39}
!129 = !{!"llvm.loop.isvectorized", i32 1}
!130 = !{!17, !17, i64 0}
!131 = !{!25, !28, i64 24}
!132 = !{!25, !28, i64 48}
!133 = !{!25, !28, i64 40}
!134 = distinct !{!134, !36, !37, !38, !39}
!135 = distinct !{!135, !41, !37, !38}
!136 = distinct !{!136, !36, !37, !38, !39}
!137 = !{!138}
!138 = distinct !{!138, !139, !"value_at: argument 0"}
!139 = distinct !{!139, !"value_at"}
!140 = distinct !{!140, !36, !37, !38, !39}
!141 = distinct !{!141, !36, !37, !38, !39}
!142 = !{!143}
!143 = distinct !{!143, !144, !"value_at: argument 0"}
!144 = distinct !{!144, !"value_at"}
!145 = !{!146}
!146 = distinct !{!146, !147, !"value_at: argument 0"}
!147 = distinct !{!147, !"value_at"}
!148 = distinct !{!148, !36, !37, !38, !39}
!149 = distinct !{!149, !36, !37, !38, !39}
!150 = !{!151}
!151 = distinct !{!151, !152, !"value_at: argument 0"}
!152 = distinct !{!152, !"value_at"}
!153 = !{!154}
!154 = distinct !{!154, !155, !"value_at: argument 0"}
!155 = distinct !{!155, !"value_at"}
!156 = distinct !{!156, !36, !37, !38, !39}
!157 = !{!158}
!158 = distinct !{!158, !159, !"value_at: argument 0"}
!159 = distinct !{!159, !"value_at"}
!160 = distinct !{!160, !36, !37, !38, !39}
!161 = !{!162, !163, i64 16}
!162 = !{!"BucleString", !28, i64 0, !28, i64 8, !163, i64 16}
!163 = !{!"p1 omnipotent char", !27, i64 0}
!164 = !{!162, !28, i64 8}
!165 = !{!162, !28, i64 0}
!166 = !{!167, !28, i64 0}
!167 = !{!"BucharVariant", !28, i64 0, !17, i64 8}
