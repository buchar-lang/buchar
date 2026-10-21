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
@.str.32 = private unnamed_addr constant [21 x i8] c"sparsematrix index [\00", align 1
@.str.33 = private unnamed_addr constant [3 x i8] c", \00", align 1
@.str.35 = private unnamed_addr constant [26 x i8] c"sparsematrix .update at [\00", align 1
@.str.1.43 = private unnamed_addr constant [3 x i8] c"%g\00", align 1
@.str.2.44 = private unnamed_addr constant [4 x i8] c"%+g\00", align 1
@kBucharDynArrayTypeId = internal unnamed_addr global i32 0, align 4
@kBucharDynArrayDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str.48, i64 40, ptr @buchar_dynarray_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str.48 = private unnamed_addr constant [9 x i8] c"dynarray\00", align 1
@kBucharSparseArrayTypeId = internal unnamed_addr global i32 0, align 4
@kBucharSparseArrayDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str.80, i64 56, ptr @buchar_sparsearray_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str.80 = private unnamed_addr constant [12 x i8] c"sparsearray\00", align 1
@.str.1.81 = private unnamed_addr constant [16 x i8] c"sparsearray.add\00", align 1
@kBucharSparseMatrixTypeId = internal unnamed_addr global i32 0, align 4
@kBucharSparseMatrixDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str.2.82, i64 56, ptr @buchar_sparsematrix_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str.2.82 = private unnamed_addr constant [13 x i8] c"sparsematrix\00", align 1
@.str.5.85 = private unnamed_addr constant [15 x i8] c"replace_values\00", align 1
@.str.6.86 = private unnamed_addr constant [7 x i8] c"values\00", align 1
@.str.7.87 = private unnamed_addr constant [7 x i8] c"sparse\00", align 1
@.str.112 = private unnamed_addr constant [34 x i8] c"runtime error: out of memory in '\00", align 1
@.str.2.114 = private unnamed_addr constant [17 x i8] c"runtime error: '\00", align 1
@.str.3.115 = private unnamed_addr constant [15 x i8] c"' cannot hold \00", align 1
@.str.6.118 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@kBucharStringTypeId = internal unnamed_addr global i32 0, align 4
@kBucharStringDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str.123, i64 24, ptr @buchar_string_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str.123 = private unnamed_addr constant [7 x i8] c"string\00", align 1
@.str.15.138 = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat
@.bucle_arc_site = private unnamed_addr constant [18 x i8] c"ARC type registry\00", align 1
@str = private unnamed_addr constant [15 x i8] c"] out of range\00", align 1
@str.162 = private unnamed_addr constant [61 x i8] c"]: no stored entry there; a finalised matrix cannot gain one\00", align 1
@str.163 = private unnamed_addr constant [52 x i8] c"sparse coordinate outside the declared matrix shape\00", align 1
@str.164 = private unnamed_addr constant [2 x i8] c"'\00", align 1
@str.165 = private unnamed_addr constant [10 x i8] c" elements\00", align 1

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
  %.sroa.0647 = alloca <2 x double>, align 16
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
  %45 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.118, i64 noundef %44) #27
  %putchar.i = tail call i32 @putchar(i32 10)
  %46 = load ptr, ptr @__bucle.src.10.build_copy, align 8
  %47 = getelementptr inbounds nuw i8, ptr %46, i64 32
  %48 = load i64, ptr %47, align 8, !tbaa !30
  %49 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.118, i64 noundef %48) #27
  %putchar.i119 = tail call i32 @putchar(i32 10)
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
  tail call void @buchar_sparse_coord_error() #27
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
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.82, i64 noundef %52) #27
  unreachable

90:                                               ; preds = %87
  %91 = icmp samesign ugt i64 %52, 2305843009213693951
  br i1 %91, label %92, label %93

92:                                               ; preds = %90
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.82, i64 noundef %52) #27
  unreachable

93:                                               ; preds = %90
  %94 = tail call ptr @calloc(i64 noundef %52, i64 noundef 8) #28
  %95 = icmp eq ptr %94, null
  br i1 %95, label %96, label %97

96:                                               ; preds = %93
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.82) #27
  unreachable

97:                                               ; preds = %93
  %98 = icmp samesign ugt i64 %52, 1152921504606846975
  br i1 %98, label %99, label %100

99:                                               ; preds = %97
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.82, i64 noundef %52) #27
  unreachable

100:                                              ; preds = %97
  %101 = tail call ptr @calloc(i64 noundef %52, i64 noundef 16) #28
  %102 = icmp eq ptr %101, null
  br i1 %102, label %103, label %104

103:                                              ; preds = %100
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.82) #27
  unreachable

104:                                              ; preds = %100
  %105 = tail call dereferenceable_or_null(32) ptr @calloc(i64 noundef 4, i64 noundef 8) #28
  %106 = icmp eq ptr %105, null
  br i1 %106, label %107, label %108

107:                                              ; preds = %104
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.82) #27
  unreachable

108:                                              ; preds = %104
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(32) %105, ptr noundef nonnull align 1 dereferenceable(32) %57, i64 32, i1 false)
  %109 = getelementptr inbounds nuw i8, ptr %50, i64 8
  %110 = load ptr, ptr %109, align 8, !tbaa !42
  br label %115

111:                                              ; preds = %115
  %112 = tail call dereferenceable_or_null(32) ptr @calloc(i64 noundef 4, i64 noundef 8) #28
  %113 = icmp eq ptr %112, null
  br i1 %113, label %114, label %.preheader5.i

114:                                              ; preds = %111
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.82) #27
  unreachable

115:                                              ; preds = %115, %108
  %116 = phi i64 [ 0, %108 ], [ %130, %115 ]
  %117 = shl i64 %116, 4
  %118 = getelementptr inbounds i8, ptr %56, i64 %117
  %119 = load i64, ptr %118, align 8, !tbaa !29
  %120 = getelementptr inbounds i64, ptr %105, i64 %119
  %121 = load i64, ptr %120, align 8, !tbaa !29
  %122 = add i64 %121, 1
  store i64 %122, ptr %120, align 8, !tbaa !29
  %123 = getelementptr i8, ptr %118, i64 8
  %124 = load i64, ptr %123, align 8, !tbaa !29
  %125 = getelementptr inbounds i64, ptr %94, i64 %121
  store i64 %124, ptr %125, align 8, !tbaa !29
  %126 = getelementptr inbounds i8, ptr %110, i64 %117
  %127 = shl i64 %121, 4
  %128 = getelementptr inbounds i8, ptr %101, i64 %127
  %129 = load <2 x double>, ptr %126, align 1, !noalias !43
  store <2 x double> %129, ptr %128, align 1
  %130 = add nuw nsw i64 %116, 1
  %131 = icmp eq i64 %130, %52
  br i1 %131, label %111, label %115, !llvm.loop !46

.loopexit1.i:                                     ; preds = %215, %.loopexit3.i
  %132 = phi i64 [ %141, %.loopexit3.i ], [ %216, %215 ]
  %133 = icmp eq i64 %142, 3
  br i1 %133, label %134, label %.preheader5.i, !llvm.loop !47

134:                                              ; preds = %.loopexit1.i
  %135 = getelementptr inbounds nuw i8, ptr %112, i64 24
  store i64 %132, ptr %135, align 8, !tbaa !29
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(32) %57, ptr noundef nonnull align 1 dereferenceable(32) %112, i64 32, i1 false)
  tail call void @free(ptr noundef %112)
  tail call void @free(ptr noundef %105)
  %136 = getelementptr inbounds nuw i8, ptr %53, i64 8
  store ptr %94, ptr %136, align 8, !tbaa !48
  %137 = getelementptr inbounds nuw i8, ptr %53, i64 16
  store ptr %101, ptr %137, align 8, !tbaa !49
  %138 = getelementptr inbounds nuw i8, ptr %53, i64 40
  store i64 %132, ptr %138, align 8, !tbaa !31
  br label %buchar_sparsematrix_finalize.specialized.1.exit

.preheader5.i:                                    ; preds = %111, %.loopexit1.i
  %139 = phi i64 [ %144, %.loopexit1.i ], [ %78, %111 ]
  %140 = phi i64 [ %142, %.loopexit1.i ], [ 0, %111 ]
  %141 = phi i64 [ %132, %.loopexit1.i ], [ 0, %111 ]
  %142 = add nuw nsw i64 %140, 1
  %143 = getelementptr inbounds nuw i64, ptr %57, i64 %142
  %144 = load i64, ptr %143, align 8, !tbaa !29
  %145 = getelementptr inbounds nuw i64, ptr %112, i64 %140
  store i64 %141, ptr %145, align 8, !tbaa !29
  %146 = icmp slt i64 %139, %144
  br i1 %146, label %.preheader4.i, label %.loopexit3.i

.preheader4.i:                                    ; preds = %.preheader5.i, %.loopexit.i
  %147 = phi i64 [ %167, %.loopexit.i ], [ %139, %.preheader5.i ]
  %148 = icmp sgt i64 %147, %139
  br i1 %148, label %149, label %.loopexit.i

149:                                              ; preds = %.preheader4.i
  %150 = getelementptr inbounds i64, ptr %94, i64 %147
  %151 = load i64, ptr %150, align 8, !tbaa !29
  br label %152

152:                                              ; preds = %158, %149
  %153 = phi i64 [ %154, %158 ], [ %147, %149 ]
  %154 = add nsw i64 %153, -1
  %155 = getelementptr inbounds i64, ptr %94, i64 %154
  %156 = load i64, ptr %155, align 8, !tbaa !29
  %157 = icmp slt i64 %151, %156
  br i1 %157, label %158, label %.loopexit.i

158:                                              ; preds = %152
  %159 = getelementptr inbounds i64, ptr %94, i64 %153
  store i64 %156, ptr %159, align 8, !tbaa !29
  store i64 %151, ptr %155, align 8, !tbaa !29
  %160 = shl i64 %153, 4
  %161 = getelementptr inbounds i8, ptr %101, i64 %160
  %162 = shl i64 %154, 4
  %163 = getelementptr inbounds i8, ptr %101, i64 %162
  %164 = load <2 x i64>, ptr %163, align 1, !noalias !50
  %165 = load <2 x i64>, ptr %161, align 1, !noalias !51
  store <2 x i64> %164, ptr %161, align 1
  store <2 x i64> %165, ptr %163, align 1
  %166 = icmp sgt i64 %154, %139
  br i1 %166, label %152, label %.loopexit.i, !llvm.loop !54

.loopexit.i:                                      ; preds = %152, %158, %.preheader4.i
  %167 = add nsw i64 %147, 1
  %168 = icmp eq i64 %167, %144
  br i1 %168, label %.preheader2.i, label %.preheader4.i, !llvm.loop !55

.loopexit3.i:                                     ; preds = %194, %.preheader5.i
  %169 = phi i64 [ %141, %.preheader5.i ], [ %195, %194 ]
  %170 = icmp slt i64 %141, %169
  br i1 %170, label %.preheader.i, label %.loopexit1.i

.preheader2.i:                                    ; preds = %.loopexit.i, %194
  %171 = phi i64 [ %196, %194 ], [ %139, %.loopexit.i ]
  %172 = phi i64 [ %195, %194 ], [ %141, %.loopexit.i ]
  %173 = getelementptr inbounds i64, ptr %94, i64 %171
  %174 = load i64, ptr %173, align 8, !tbaa !29
  %175 = shl i64 %171, 4
  %176 = getelementptr inbounds i8, ptr %101, i64 %175
  %177 = load <2 x double>, ptr %176, align 1, !noalias !56
  %178 = icmp sgt i64 %172, %141
  br i1 %178, label %179, label %189

179:                                              ; preds = %.preheader2.i
  %180 = add nsw i64 %172, -1
  %181 = getelementptr inbounds i64, ptr %94, i64 %180
  %182 = load i64, ptr %181, align 8, !tbaa !29
  %183 = icmp eq i64 %182, %174
  br i1 %183, label %184, label %189

184:                                              ; preds = %179
  %185 = shl i64 %180, 4
  %186 = getelementptr inbounds i8, ptr %101, i64 %185
  %187 = load <2 x double>, ptr %186, align 1, !noalias !59
  %188 = fadd <2 x double> %177, %187
  store <2 x double> %188, ptr %186, align 1
  br label %194

189:                                              ; preds = %179, %.preheader2.i
  %190 = getelementptr inbounds i64, ptr %94, i64 %172
  store i64 %174, ptr %190, align 8, !tbaa !29
  %191 = shl i64 %172, 4
  %192 = getelementptr inbounds i8, ptr %101, i64 %191
  store <2 x double> %177, ptr %192, align 1
  %193 = add i64 %172, 1
  br label %194

194:                                              ; preds = %189, %184
  %195 = phi i64 [ %193, %189 ], [ %172, %184 ]
  %196 = add nsw i64 %171, 1
  %197 = icmp eq i64 %196, %144
  br i1 %197, label %.loopexit3.i, label %.preheader2.i, !llvm.loop !62

.preheader.i:                                     ; preds = %.loopexit3.i, %215
  %198 = phi i64 [ %217, %215 ], [ %141, %.loopexit3.i ]
  %199 = phi i64 [ %216, %215 ], [ %141, %.loopexit3.i ]
  %200 = shl i64 %198, 4
  %201 = getelementptr inbounds i8, ptr %101, i64 %200
  %202 = load <2 x double>, ptr %201, align 1, !noalias !63
  %203 = extractelement <2 x double> %202, i64 0
  %204 = fcmp oeq double %203, 0.000000e+00
  %205 = extractelement <2 x double> %202, i64 1
  %206 = fcmp oeq double %205, 0.000000e+00
  %207 = select i1 %204, i1 %206, i1 false
  br i1 %207, label %215, label %208

208:                                              ; preds = %.preheader.i
  %209 = getelementptr inbounds i64, ptr %94, i64 %198
  %210 = load i64, ptr %209, align 8, !tbaa !29
  %211 = getelementptr inbounds i64, ptr %94, i64 %199
  store i64 %210, ptr %211, align 8, !tbaa !29
  %212 = shl i64 %199, 4
  %213 = getelementptr inbounds i8, ptr %101, i64 %212
  store <2 x double> %202, ptr %213, align 1
  %214 = add i64 %199, 1
  br label %215

215:                                              ; preds = %208, %.preheader.i
  %216 = phi i64 [ %214, %208 ], [ %199, %.preheader.i ]
  %217 = add nsw i64 %198, 1
  %218 = icmp eq i64 %217, %169
  br i1 %218, label %.loopexit1.i, label %.preheader.i, !llvm.loop !66

buchar_sparsematrix_finalize.specialized.1.exit:  ; preds = %entry.buchar_sparsematrix_finalize.specialized.1.exit_crit_edge, %134
  %219 = phi i64 [ %.pre, %entry.buchar_sparsematrix_finalize.specialized.1.exit_crit_edge ], [ %132, %134 ]
  store ptr %53, ptr @__bucle.src.12.matrix_value, align 8
  %220 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.118, i64 noundef %219) #27
  %putchar.i120 = tail call i32 @putchar(i32 10)
  %221 = load ptr, ptr @__bucle.src.12.matrix_value, align 8
  %222 = getelementptr inbounds nuw i8, ptr %221, i64 48
  %223 = load i64, ptr %222, align 8, !tbaa !67
  %224 = getelementptr inbounds nuw i8, ptr %221, i64 24
  %225 = load i64, ptr %224, align 8, !tbaa !68
  %226 = icmp slt i64 %225, 1
  br i1 %226, label %231, label %227

227:                                              ; preds = %buchar_sparsematrix_finalize.specialized.1.exit
  %228 = getelementptr inbounds nuw i8, ptr %221, i64 32
  %229 = load i64, ptr %228, align 8, !tbaa !69
  %230 = icmp sgt i64 %229, 0
  br i1 %230, label %232, label %231

231:                                              ; preds = %227, %buchar_sparsematrix_finalize.specialized.1.exit
  tail call void @buchar_sparse_index_error(i64 noundef 0, i64 noundef 0) #27
  unreachable

232:                                              ; preds = %227
  %233 = load ptr, ptr %221, align 8, !tbaa !34
  %234 = load i64, ptr %233, align 8, !tbaa !29
  %235 = getelementptr i8, ptr %233, i64 8
  %236 = load i64, ptr %235, align 8, !tbaa !29
  %237 = getelementptr inbounds nuw i8, ptr %221, i64 8
  br label %238

238:                                              ; preds = %242, %232
  %239 = phi i64 [ %236, %232 ], [ %252, %242 ]
  %240 = phi i64 [ %234, %232 ], [ %253, %242 ]
  %241 = icmp slt i64 %240, %239
  br i1 %241, label %242, label %.loopexit.i122

242:                                              ; preds = %238
  %243 = sub i64 %239, %240
  %244 = sdiv i64 %243, 2
  %245 = add i64 %244, %240
  %246 = load ptr, ptr %237, align 8, !tbaa !48
  %247 = getelementptr inbounds i64, ptr %246, i64 %245
  %248 = load i64, ptr %247, align 8, !tbaa !29
  %249 = icmp eq i64 %248, 0
  %250 = icmp slt i64 %248, 0
  %251 = add i64 %245, 1
  %252 = select i1 %250, i64 %239, i64 %245
  %253 = select i1 %250, i64 %251, i64 %240
  br i1 %249, label %254, label %238, !llvm.loop !70

254:                                              ; preds = %242
  %255 = icmp sgt i64 %245, -1
  br i1 %255, label %256, label %.loopexit.i122

256:                                              ; preds = %254
  %257 = getelementptr inbounds nuw i8, ptr %221, i64 16
  %258 = load ptr, ptr %257, align 8, !tbaa !49
  %259 = mul i64 %245, %223
  %260 = getelementptr inbounds i8, ptr %258, i64 %259
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %12, ptr align 1 %260, i64 %223, i1 false)
  br label %buchar_sparsematrix_get.exit

.loopexit.i122:                                   ; preds = %238, %254
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %12, i8 0, i64 %223, i1 false)
  br label %buchar_sparsematrix_get.exit

buchar_sparsematrix_get.exit:                     ; preds = %256, %.loopexit.i122
  %.0..0..0..fca.0.load106 = load double, ptr %12, align 8
  %.8..8..8..fca.1.gep108.sroa_idx = getelementptr inbounds nuw i8, ptr %12, i64 8
  %.8..8..8..fca.1.load109 = load double, ptr %.8..8..8..fca.1.gep108.sroa_idx, align 8
  %261 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.43, double noundef %.0..0..0..fca.0.load106) #27
  %262 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.44, double noundef %.8..8..8..fca.1.load109) #27
  %putchar.i123 = tail call i32 @putchar(i32 105)
  %putchar.i124 = tail call i32 @putchar(i32 10)
  %263 = load ptr, ptr @__bucle.src.12.matrix_value, align 8
  %264 = getelementptr inbounds nuw i8, ptr %263, i64 48
  %265 = load i64, ptr %264, align 8, !tbaa !67
  %266 = getelementptr inbounds nuw i8, ptr %263, i64 24
  %267 = load i64, ptr %266, align 8, !tbaa !68
  %268 = icmp slt i64 %267, 2
  br i1 %268, label %273, label %269

269:                                              ; preds = %buchar_sparsematrix_get.exit
  %270 = getelementptr inbounds nuw i8, ptr %263, i64 32
  %271 = load i64, ptr %270, align 8, !tbaa !69
  %272 = icmp sgt i64 %271, 2
  br i1 %272, label %274, label %273

273:                                              ; preds = %269, %buchar_sparsematrix_get.exit
  tail call void @buchar_sparse_index_error(i64 noundef 1, i64 noundef 2) #27
  unreachable

274:                                              ; preds = %269
  %275 = load ptr, ptr %263, align 8, !tbaa !34
  %276 = getelementptr inbounds nuw i8, ptr %275, i64 8
  %277 = load i64, ptr %276, align 8, !tbaa !29
  %278 = getelementptr i8, ptr %275, i64 16
  %279 = load i64, ptr %278, align 8, !tbaa !29
  %280 = getelementptr inbounds nuw i8, ptr %263, i64 8
  br label %281

281:                                              ; preds = %285, %274
  %282 = phi i64 [ %279, %274 ], [ %295, %285 ]
  %283 = phi i64 [ %277, %274 ], [ %296, %285 ]
  %284 = icmp slt i64 %283, %282
  br i1 %284, label %285, label %.loopexit.i126

285:                                              ; preds = %281
  %286 = sub i64 %282, %283
  %287 = sdiv i64 %286, 2
  %288 = add i64 %287, %283
  %289 = load ptr, ptr %280, align 8, !tbaa !48
  %290 = getelementptr inbounds i64, ptr %289, i64 %288
  %291 = load i64, ptr %290, align 8, !tbaa !29
  %292 = icmp eq i64 %291, 2
  %293 = icmp slt i64 %291, 2
  %294 = add i64 %288, 1
  %295 = select i1 %293, i64 %282, i64 %288
  %296 = select i1 %293, i64 %294, i64 %283
  br i1 %292, label %297, label %281, !llvm.loop !70

297:                                              ; preds = %285
  %298 = icmp sgt i64 %288, -1
  br i1 %298, label %299, label %.loopexit.i126

299:                                              ; preds = %297
  %300 = getelementptr inbounds nuw i8, ptr %263, i64 16
  %301 = load ptr, ptr %300, align 8, !tbaa !49
  %302 = mul i64 %288, %265
  %303 = getelementptr inbounds i8, ptr %301, i64 %302
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %13, ptr align 1 %303, i64 %265, i1 false)
  br label %buchar_sparsematrix_get.exit127

.loopexit.i126:                                   ; preds = %281, %297
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %13, i8 0, i64 %265, i1 false)
  br label %buchar_sparsematrix_get.exit127

buchar_sparsematrix_get.exit127:                  ; preds = %299, %.loopexit.i126
  %.0..0..0..fca.0.load100 = load double, ptr %13, align 8
  %.8..8..8..fca.1.gep102.sroa_idx = getelementptr inbounds nuw i8, ptr %13, i64 8
  %.8..8..8..fca.1.load103 = load double, ptr %.8..8..8..fca.1.gep102.sroa_idx, align 8
  %304 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.43, double noundef %.0..0..0..fca.0.load100) #27
  %305 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.44, double noundef %.8..8..8..fca.1.load103) #27
  %putchar.i128 = tail call i32 @putchar(i32 105)
  %putchar.i129 = tail call i32 @putchar(i32 10)
  %306 = load ptr, ptr @__bucle.src.12.matrix_value, align 8
  %307 = getelementptr inbounds nuw i8, ptr %306, i64 48
  %308 = load i64, ptr %307, align 8, !tbaa !67
  %309 = getelementptr inbounds nuw i8, ptr %306, i64 24
  %310 = load i64, ptr %309, align 8, !tbaa !68
  %311 = icmp slt i64 %310, 3
  br i1 %311, label %316, label %312

312:                                              ; preds = %buchar_sparsematrix_get.exit127
  %313 = getelementptr inbounds nuw i8, ptr %306, i64 32
  %314 = load i64, ptr %313, align 8, !tbaa !69
  %315 = icmp sgt i64 %314, 1
  br i1 %315, label %317, label %316

316:                                              ; preds = %312, %buchar_sparsematrix_get.exit127
  tail call void @buchar_sparse_index_error(i64 noundef 2, i64 noundef 1) #27
  unreachable

317:                                              ; preds = %312
  %318 = load ptr, ptr %306, align 8, !tbaa !34
  %319 = getelementptr inbounds nuw i8, ptr %318, i64 16
  %320 = load i64, ptr %319, align 8, !tbaa !29
  %321 = getelementptr i8, ptr %318, i64 24
  %322 = load i64, ptr %321, align 8, !tbaa !29
  %323 = getelementptr inbounds nuw i8, ptr %306, i64 8
  br label %324

324:                                              ; preds = %328, %317
  %325 = phi i64 [ %322, %317 ], [ %338, %328 ]
  %326 = phi i64 [ %320, %317 ], [ %339, %328 ]
  %327 = icmp slt i64 %326, %325
  br i1 %327, label %328, label %.loopexit.i131

328:                                              ; preds = %324
  %329 = sub i64 %325, %326
  %330 = sdiv i64 %329, 2
  %331 = add i64 %330, %326
  %332 = load ptr, ptr %323, align 8, !tbaa !48
  %333 = getelementptr inbounds i64, ptr %332, i64 %331
  %334 = load i64, ptr %333, align 8, !tbaa !29
  %335 = icmp eq i64 %334, 1
  %336 = icmp slt i64 %334, 1
  %337 = add i64 %331, 1
  %338 = select i1 %336, i64 %325, i64 %331
  %339 = select i1 %336, i64 %337, i64 %326
  br i1 %335, label %340, label %324, !llvm.loop !70

340:                                              ; preds = %328
  %341 = icmp sgt i64 %331, -1
  br i1 %341, label %342, label %.loopexit.i131

342:                                              ; preds = %340
  %343 = getelementptr inbounds nuw i8, ptr %306, i64 16
  %344 = load ptr, ptr %343, align 8, !tbaa !49
  %345 = mul i64 %331, %308
  %346 = getelementptr inbounds i8, ptr %344, i64 %345
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %14, ptr align 1 %346, i64 %308, i1 false)
  br label %buchar_sparsematrix_get.exit132

.loopexit.i131:                                   ; preds = %324, %340
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %14, i8 0, i64 %308, i1 false)
  br label %buchar_sparsematrix_get.exit132

buchar_sparsematrix_get.exit132:                  ; preds = %342, %.loopexit.i131
  %.0..0..0..fca.0.load94 = load double, ptr %14, align 8
  %.8..8..8..fca.1.gep96.sroa_idx = getelementptr inbounds nuw i8, ptr %14, i64 8
  %.8..8..8..fca.1.load97 = load double, ptr %.8..8..8..fca.1.gep96.sroa_idx, align 8
  %347 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.43, double noundef %.0..0..0..fca.0.load94) #27
  %348 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.44, double noundef %.8..8..8..fca.1.load97) #27
  %putchar.i133 = tail call i32 @putchar(i32 105)
  %putchar.i134 = tail call i32 @putchar(i32 10)
  %349 = load ptr, ptr @__bucle.src.12.matrix_value, align 8
  store <2 x double> <double 6.000000e+00, double 0.000000e+00>, ptr %.sroa.0647, align 16
  %350 = getelementptr inbounds nuw i8, ptr %349, i64 48
  %351 = load i64, ptr %350, align 8, !tbaa !67
  %352 = getelementptr inbounds nuw i8, ptr %349, i64 24
  %353 = load i64, ptr %352, align 8, !tbaa !68
  %354 = icmp slt i64 %353, 2
  br i1 %354, label %359, label %355

355:                                              ; preds = %buchar_sparsematrix_get.exit132
  %356 = getelementptr inbounds nuw i8, ptr %349, i64 32
  %357 = load i64, ptr %356, align 8, !tbaa !69
  %358 = icmp sgt i64 %357, 2
  br i1 %358, label %360, label %359

359:                                              ; preds = %355, %buchar_sparsematrix_get.exit132
  tail call void @buchar_sparse_index_error(i64 noundef 1, i64 noundef 2) #27
  unreachable

360:                                              ; preds = %355
  %361 = load ptr, ptr %349, align 8, !tbaa !34
  %362 = getelementptr inbounds nuw i8, ptr %361, i64 8
  %363 = load i64, ptr %362, align 8, !tbaa !29
  %364 = getelementptr i8, ptr %361, i64 16
  %365 = load i64, ptr %364, align 8, !tbaa !29
  %366 = getelementptr inbounds nuw i8, ptr %349, i64 8
  br label %367

367:                                              ; preds = %371, %360
  %368 = phi i64 [ %365, %360 ], [ %381, %371 ]
  %369 = phi i64 [ %363, %360 ], [ %382, %371 ]
  %370 = icmp slt i64 %369, %368
  br i1 %370, label %371, label %.loopexit.i136

371:                                              ; preds = %367
  %372 = sub i64 %368, %369
  %373 = sdiv i64 %372, 2
  %374 = add i64 %373, %369
  %375 = load ptr, ptr %366, align 8, !tbaa !48
  %376 = getelementptr inbounds i64, ptr %375, i64 %374
  %377 = load i64, ptr %376, align 8, !tbaa !29
  %378 = icmp eq i64 %377, 2
  %379 = icmp slt i64 %377, 2
  %380 = add i64 %374, 1
  %381 = select i1 %379, i64 %368, i64 %374
  %382 = select i1 %379, i64 %380, i64 %369
  br i1 %378, label %383, label %367, !llvm.loop !71

383:                                              ; preds = %371
  %384 = icmp slt i64 %374, 0
  br i1 %384, label %.loopexit.i136, label %buchar_sparsematrix_update.exit

.loopexit.i136:                                   ; preds = %367, %383
  tail call void @buchar_sparse_absent_error(i64 noundef 1, i64 noundef 2) #27
  unreachable

buchar_sparsematrix_update.exit:                  ; preds = %383
  %385 = getelementptr inbounds nuw i8, ptr %349, i64 16
  %386 = load ptr, ptr %385, align 8, !tbaa !49
  %387 = mul i64 %374, %351
  %388 = getelementptr inbounds i8, ptr %386, i64 %387
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %388, ptr nonnull readonly align 16 %.sroa.0647, i64 %351, i1 false)
  %389 = load ptr, ptr @__bucle.src.12.matrix_value, align 8
  %390 = getelementptr inbounds nuw i8, ptr %389, i64 48
  %391 = load i64, ptr %390, align 8, !tbaa !67
  %392 = getelementptr inbounds nuw i8, ptr %389, i64 24
  %393 = load i64, ptr %392, align 8, !tbaa !68
  %394 = icmp slt i64 %393, 2
  br i1 %394, label %399, label %395

395:                                              ; preds = %buchar_sparsematrix_update.exit
  %396 = getelementptr inbounds nuw i8, ptr %389, i64 32
  %397 = load i64, ptr %396, align 8, !tbaa !69
  %398 = icmp sgt i64 %397, 2
  br i1 %398, label %400, label %399

399:                                              ; preds = %395, %buchar_sparsematrix_update.exit
  tail call void @buchar_sparse_index_error(i64 noundef 1, i64 noundef 2) #27
  unreachable

400:                                              ; preds = %395
  %401 = load ptr, ptr %389, align 8, !tbaa !34
  %402 = getelementptr inbounds nuw i8, ptr %401, i64 8
  %403 = load i64, ptr %402, align 8, !tbaa !29
  %404 = getelementptr i8, ptr %401, i64 16
  %405 = load i64, ptr %404, align 8, !tbaa !29
  %406 = getelementptr inbounds nuw i8, ptr %389, i64 8
  br label %407

407:                                              ; preds = %411, %400
  %408 = phi i64 [ %405, %400 ], [ %421, %411 ]
  %409 = phi i64 [ %403, %400 ], [ %422, %411 ]
  %410 = icmp slt i64 %409, %408
  br i1 %410, label %411, label %.loopexit.i138

411:                                              ; preds = %407
  %412 = sub i64 %408, %409
  %413 = sdiv i64 %412, 2
  %414 = add i64 %413, %409
  %415 = load ptr, ptr %406, align 8, !tbaa !48
  %416 = getelementptr inbounds i64, ptr %415, i64 %414
  %417 = load i64, ptr %416, align 8, !tbaa !29
  %418 = icmp eq i64 %417, 2
  %419 = icmp slt i64 %417, 2
  %420 = add i64 %414, 1
  %421 = select i1 %419, i64 %408, i64 %414
  %422 = select i1 %419, i64 %420, i64 %409
  br i1 %418, label %423, label %407, !llvm.loop !70

423:                                              ; preds = %411
  %424 = icmp sgt i64 %414, -1
  br i1 %424, label %425, label %.loopexit.i138

425:                                              ; preds = %423
  %426 = getelementptr inbounds nuw i8, ptr %389, i64 16
  %427 = load ptr, ptr %426, align 8, !tbaa !49
  %428 = mul i64 %414, %391
  %429 = getelementptr inbounds i8, ptr %427, i64 %428
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %15, ptr align 1 %429, i64 %391, i1 false)
  br label %buchar_sparsematrix_get.exit139

.loopexit.i138:                                   ; preds = %407, %423
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %15, i8 0, i64 %391, i1 false)
  br label %buchar_sparsematrix_get.exit139

buchar_sparsematrix_get.exit139:                  ; preds = %425, %.loopexit.i138
  %.0..0..0..fca.0.load88 = load double, ptr %15, align 8
  %.8..8..8..fca.1.gep90.sroa_idx = getelementptr inbounds nuw i8, ptr %15, i64 8
  %.8..8..8..fca.1.load91 = load double, ptr %.8..8..8..fca.1.gep90.sroa_idx, align 8
  %430 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.43, double noundef %.0..0..0..fca.0.load88) #27
  %431 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.44, double noundef %.8..8..8..fca.1.load91) #27
  %putchar.i140 = tail call i32 @putchar(i32 105)
  %putchar.i141 = tail call i32 @putchar(i32 10)
  %432 = load ptr, ptr @__bucle.src.12.matrix_value, align 8
  %433 = tail call ptr @buchar_sparsematrix_clone(ptr %432)
  store ptr %433, ptr @__bucle.src.6.copied, align 8
  store <2 x double> <double 7.000000e+00, double 8.000000e+00>, ptr %.sroa.0, align 16
  %434 = getelementptr inbounds nuw i8, ptr %433, i64 48
  %435 = load i64, ptr %434, align 8, !tbaa !67
  %436 = getelementptr inbounds nuw i8, ptr %433, i64 24
  %437 = load i64, ptr %436, align 8, !tbaa !68
  %438 = icmp slt i64 %437, 1
  br i1 %438, label %443, label %439

439:                                              ; preds = %buchar_sparsematrix_get.exit139
  %440 = getelementptr inbounds nuw i8, ptr %433, i64 32
  %441 = load i64, ptr %440, align 8, !tbaa !69
  %442 = icmp sgt i64 %441, 0
  br i1 %442, label %444, label %443

443:                                              ; preds = %439, %buchar_sparsematrix_get.exit139
  tail call void @buchar_sparse_index_error(i64 noundef 0, i64 noundef 0) #27
  unreachable

444:                                              ; preds = %439
  %445 = load ptr, ptr %433, align 8, !tbaa !34
  %446 = load i64, ptr %445, align 8, !tbaa !29
  %447 = getelementptr i8, ptr %445, i64 8
  %448 = load i64, ptr %447, align 8, !tbaa !29
  %449 = getelementptr inbounds nuw i8, ptr %433, i64 8
  br label %450

450:                                              ; preds = %454, %444
  %451 = phi i64 [ %448, %444 ], [ %464, %454 ]
  %452 = phi i64 [ %446, %444 ], [ %465, %454 ]
  %453 = icmp slt i64 %452, %451
  br i1 %453, label %454, label %.loopexit.i143

454:                                              ; preds = %450
  %455 = sub i64 %451, %452
  %456 = sdiv i64 %455, 2
  %457 = add i64 %456, %452
  %458 = load ptr, ptr %449, align 8, !tbaa !48
  %459 = getelementptr inbounds i64, ptr %458, i64 %457
  %460 = load i64, ptr %459, align 8, !tbaa !29
  %461 = icmp eq i64 %460, 0
  %462 = icmp slt i64 %460, 0
  %463 = add i64 %457, 1
  %464 = select i1 %462, i64 %451, i64 %457
  %465 = select i1 %462, i64 %463, i64 %452
  br i1 %461, label %466, label %450, !llvm.loop !71

466:                                              ; preds = %454
  %467 = icmp slt i64 %457, 0
  br i1 %467, label %.loopexit.i143, label %buchar_sparsematrix_update.exit144

.loopexit.i143:                                   ; preds = %450, %466
  tail call void @buchar_sparse_absent_error(i64 noundef 0, i64 noundef 0) #27
  unreachable

buchar_sparsematrix_update.exit144:               ; preds = %466
  %468 = getelementptr inbounds nuw i8, ptr %433, i64 16
  %469 = load ptr, ptr %468, align 8, !tbaa !49
  %470 = mul i64 %457, %435
  %471 = getelementptr inbounds i8, ptr %469, i64 %470
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %471, ptr nonnull readonly align 16 %.sroa.0, i64 %435, i1 false)
  %472 = load ptr, ptr @__bucle.src.12.matrix_value, align 8
  %473 = getelementptr inbounds nuw i8, ptr %472, i64 48
  %474 = load i64, ptr %473, align 8, !tbaa !67
  %475 = getelementptr inbounds nuw i8, ptr %472, i64 24
  %476 = load i64, ptr %475, align 8, !tbaa !68
  %477 = icmp slt i64 %476, 1
  br i1 %477, label %482, label %478

478:                                              ; preds = %buchar_sparsematrix_update.exit144
  %479 = getelementptr inbounds nuw i8, ptr %472, i64 32
  %480 = load i64, ptr %479, align 8, !tbaa !69
  %481 = icmp sgt i64 %480, 0
  br i1 %481, label %483, label %482

482:                                              ; preds = %478, %buchar_sparsematrix_update.exit144
  tail call void @buchar_sparse_index_error(i64 noundef 0, i64 noundef 0) #27
  unreachable

483:                                              ; preds = %478
  %484 = load ptr, ptr %472, align 8, !tbaa !34
  %485 = load i64, ptr %484, align 8, !tbaa !29
  %486 = getelementptr i8, ptr %484, i64 8
  %487 = load i64, ptr %486, align 8, !tbaa !29
  %488 = getelementptr inbounds nuw i8, ptr %472, i64 8
  br label %489

489:                                              ; preds = %493, %483
  %490 = phi i64 [ %487, %483 ], [ %503, %493 ]
  %491 = phi i64 [ %485, %483 ], [ %504, %493 ]
  %492 = icmp slt i64 %491, %490
  br i1 %492, label %493, label %.loopexit.i146

493:                                              ; preds = %489
  %494 = sub i64 %490, %491
  %495 = sdiv i64 %494, 2
  %496 = add i64 %495, %491
  %497 = load ptr, ptr %488, align 8, !tbaa !48
  %498 = getelementptr inbounds i64, ptr %497, i64 %496
  %499 = load i64, ptr %498, align 8, !tbaa !29
  %500 = icmp eq i64 %499, 0
  %501 = icmp slt i64 %499, 0
  %502 = add i64 %496, 1
  %503 = select i1 %501, i64 %490, i64 %496
  %504 = select i1 %501, i64 %502, i64 %491
  br i1 %500, label %505, label %489, !llvm.loop !70

505:                                              ; preds = %493
  %506 = icmp sgt i64 %496, -1
  br i1 %506, label %507, label %.loopexit.i146

507:                                              ; preds = %505
  %508 = getelementptr inbounds nuw i8, ptr %472, i64 16
  %509 = load ptr, ptr %508, align 8, !tbaa !49
  %510 = mul i64 %496, %474
  %511 = getelementptr inbounds i8, ptr %509, i64 %510
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %16, ptr align 1 %511, i64 %474, i1 false)
  br label %buchar_sparsematrix_get.exit147

.loopexit.i146:                                   ; preds = %489, %505
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %16, i8 0, i64 %474, i1 false)
  br label %buchar_sparsematrix_get.exit147

buchar_sparsematrix_get.exit147:                  ; preds = %507, %.loopexit.i146
  %.0..0..0..fca.0.load82 = load double, ptr %16, align 8
  %.8..8..8..fca.1.gep84.sroa_idx = getelementptr inbounds nuw i8, ptr %16, i64 8
  %.8..8..8..fca.1.load85 = load double, ptr %.8..8..8..fca.1.gep84.sroa_idx, align 8
  %512 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.43, double noundef %.0..0..0..fca.0.load82) #27
  %513 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.44, double noundef %.8..8..8..fca.1.load85) #27
  %putchar.i148 = tail call i32 @putchar(i32 105)
  %putchar.i149 = tail call i32 @putchar(i32 10)
  %514 = load ptr, ptr @__bucle.src.6.copied, align 8
  %515 = getelementptr inbounds nuw i8, ptr %514, i64 48
  %516 = load i64, ptr %515, align 8, !tbaa !67
  %517 = getelementptr inbounds nuw i8, ptr %514, i64 24
  %518 = load i64, ptr %517, align 8, !tbaa !68
  %519 = icmp slt i64 %518, 1
  br i1 %519, label %524, label %520

520:                                              ; preds = %buchar_sparsematrix_get.exit147
  %521 = getelementptr inbounds nuw i8, ptr %514, i64 32
  %522 = load i64, ptr %521, align 8, !tbaa !69
  %523 = icmp sgt i64 %522, 0
  br i1 %523, label %525, label %524

524:                                              ; preds = %520, %buchar_sparsematrix_get.exit147
  tail call void @buchar_sparse_index_error(i64 noundef 0, i64 noundef 0) #27
  unreachable

525:                                              ; preds = %520
  %526 = load ptr, ptr %514, align 8, !tbaa !34
  %527 = load i64, ptr %526, align 8, !tbaa !29
  %528 = getelementptr i8, ptr %526, i64 8
  %529 = load i64, ptr %528, align 8, !tbaa !29
  %530 = getelementptr inbounds nuw i8, ptr %514, i64 8
  br label %531

531:                                              ; preds = %535, %525
  %532 = phi i64 [ %529, %525 ], [ %545, %535 ]
  %533 = phi i64 [ %527, %525 ], [ %546, %535 ]
  %534 = icmp slt i64 %533, %532
  br i1 %534, label %535, label %.loopexit.i151

535:                                              ; preds = %531
  %536 = sub i64 %532, %533
  %537 = sdiv i64 %536, 2
  %538 = add i64 %537, %533
  %539 = load ptr, ptr %530, align 8, !tbaa !48
  %540 = getelementptr inbounds i64, ptr %539, i64 %538
  %541 = load i64, ptr %540, align 8, !tbaa !29
  %542 = icmp eq i64 %541, 0
  %543 = icmp slt i64 %541, 0
  %544 = add i64 %538, 1
  %545 = select i1 %543, i64 %532, i64 %538
  %546 = select i1 %543, i64 %544, i64 %533
  br i1 %542, label %547, label %531, !llvm.loop !70

547:                                              ; preds = %535
  %548 = icmp sgt i64 %538, -1
  br i1 %548, label %549, label %.loopexit.i151

549:                                              ; preds = %547
  %550 = getelementptr inbounds nuw i8, ptr %514, i64 16
  %551 = load ptr, ptr %550, align 8, !tbaa !49
  %552 = mul i64 %538, %516
  %553 = getelementptr inbounds i8, ptr %551, i64 %552
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %17, ptr align 1 %553, i64 %516, i1 false)
  br label %buchar_sparsematrix_get.exit152

.loopexit.i151:                                   ; preds = %531, %547
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %17, i8 0, i64 %516, i1 false)
  br label %buchar_sparsematrix_get.exit152

buchar_sparsematrix_get.exit152:                  ; preds = %549, %.loopexit.i151
  %.0..0..0..fca.0.load76 = load double, ptr %17, align 8
  %.8..8..8..fca.1.gep78.sroa_idx = getelementptr inbounds nuw i8, ptr %17, i64 8
  %.8..8..8..fca.1.load79 = load double, ptr %.8..8..8..fca.1.gep78.sroa_idx, align 8
  %554 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.43, double noundef %.0..0..0..fca.0.load76) #27
  %555 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.44, double noundef %.8..8..8..fca.1.load79) #27
  %putchar.i153 = tail call i32 @putchar(i32 105)
  %putchar.i154 = tail call i32 @putchar(i32 10)
  store i64 2, ptr %18, align 8
  %556 = call noundef nonnull align 8 dereferenceable(48) ptr @buchar_dynarray_new_shaped(i64 1, i64 16, ptr nonnull %18)
  %557 = load ptr, ptr %556, align 8, !tbaa !72
  %558 = getelementptr inbounds nuw i8, ptr %556, i64 24
  store <2 x double> <double 9.000000e+00, double 1.000000e+01>, ptr %557, align 8
  %559 = load ptr, ptr %556, align 8, !tbaa !72
  %560 = load i64, ptr %558, align 8, !tbaa !73
  %561 = getelementptr inbounds i8, ptr %559, i64 %560
  store <2 x double> <double 1.100000e+01, double 0.000000e+00>, ptr %561, align 8
  store ptr %556, ptr @__bucle.src.12.replacements, align 8
  %562 = load ptr, ptr @__bucle.src.6.copied, align 8
  %563 = load ptr, ptr %556, align 8, !tbaa !72
  %564 = getelementptr inbounds nuw i8, ptr %556, i64 40
  %565 = load i64, ptr %564, align 8, !tbaa !73
  %566 = getelementptr inbounds nuw i8, ptr %562, i64 40
  %567 = load i64, ptr %566, align 8, !tbaa !31
  %568 = icmp eq i64 %565, %567
  br i1 %568, label %570, label %569

569:                                              ; preds = %buchar_sparsematrix_get.exit152
  tail call void @buchar_linalg_extent_error(ptr noundef nonnull @.str.5.85, ptr noundef nonnull @.str.6.86, i64 noundef %567, i64 noundef %565) #27
  unreachable

570:                                              ; preds = %buchar_sparsematrix_get.exit152
  %571 = getelementptr inbounds nuw i8, ptr %562, i64 48
  %572 = load i64, ptr %571, align 8, !tbaa !67
  %573 = icmp sgt i64 %565, 0
  br i1 %573, label %574, label %bucle_arc_retain.exit

574:                                              ; preds = %570
  %575 = getelementptr inbounds nuw i8, ptr %562, i64 16
  %576 = and i64 %565, 1
  %577 = icmp eq i64 %565, 1
  br i1 %577, label %582, label %578

578:                                              ; preds = %574
  %579 = and i64 %565, 9223372036854775806
  br label %588

580:                                              ; preds = %588
  %581 = icmp eq i64 %576, 0
  br i1 %581, label %bucle_arc_retain.exit, label %582

582:                                              ; preds = %580, %574
  %583 = phi i64 [ 0, %574 ], [ %579, %580 ]
  %584 = load ptr, ptr %575, align 8, !tbaa !49
  %585 = mul i64 %583, %572
  %586 = getelementptr inbounds i8, ptr %584, i64 %585
  %587 = getelementptr inbounds i8, ptr %563, i64 %585
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %586, ptr readonly align 1 %587, i64 %572, i1 false)
  br label %bucle_arc_retain.exit

588:                                              ; preds = %588, %578
  %589 = phi i64 [ 0, %578 ], [ %599, %588 ]
  %590 = load ptr, ptr %575, align 8, !tbaa !49
  %591 = mul i64 %589, %572
  %592 = getelementptr inbounds i8, ptr %590, i64 %591
  %593 = getelementptr inbounds i8, ptr %563, i64 %591
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %592, ptr readonly align 1 %593, i64 %572, i1 false)
  %594 = or disjoint i64 %589, 1
  %595 = load ptr, ptr %575, align 8, !tbaa !49
  %596 = mul i64 %594, %572
  %597 = getelementptr inbounds i8, ptr %595, i64 %596
  %598 = getelementptr inbounds i8, ptr %563, i64 %596
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %597, ptr readonly align 1 %598, i64 %572, i1 false)
  %599 = add nuw i64 %589, 2
  %600 = icmp eq i64 %599, %579
  br i1 %600, label %580, label %588, !llvm.loop !75

bucle_arc_retain.exit:                            ; preds = %570, %580, %582
  %601 = load ptr, ptr @__bucle.src.6.copied, align 8
  %602 = getelementptr inbounds nuw i8, ptr %601, i64 40
  %603 = load i64, ptr %602, align 8, !tbaa !31
  %hdr.i = getelementptr i8, ptr %601, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 8
  %604 = add i64 %rc.i, 1
  store i64 %604, ptr %hdr.i, align 8
  %605 = icmp sgt i64 %603, 0
  br i1 %605, label %foreach.element2.lr.ph, label %do_release.i

foreach.element2.lr.ph:                           ; preds = %bucle_arc_retain.exit
  %606 = getelementptr inbounds nuw i8, ptr %601, i64 24
  %607 = getelementptr inbounds nuw i8, ptr %601, i64 16
  %608 = getelementptr inbounds nuw i8, ptr %601, i64 48
  %609 = getelementptr inbounds nuw i8, ptr %601, i64 8
  %.8..8..8..fca.1.gep70.sroa_idx = getelementptr inbounds nuw i8, ptr %19, i64 8
  br label %foreach.element2

foreach.element2:                                 ; preds = %foreach.element2.lr.ph, %buchar_sparsematrix_entry_at.exit
  %.0381 = phi i64 [ 0, %foreach.element2.lr.ph ], [ %639, %buchar_sparsematrix_entry_at.exit ]
  %610 = load i64, ptr %606, align 8, !tbaa !68
  %611 = icmp sgt i64 %610, 0
  br i1 %611, label %612, label %buchar_sparsematrix_entry_at.exit

612:                                              ; preds = %foreach.element2
  %613 = load ptr, ptr %601, align 8, !tbaa !34
  br label %614

614:                                              ; preds = %614, %612
  %615 = phi i64 [ 0, %612 ], [ %625, %614 ]
  %616 = phi i64 [ %610, %612 ], [ %624, %614 ]
  %617 = sub i64 %616, %615
  %618 = sdiv i64 %617, 2
  %619 = add i64 %618, %615
  %620 = add i64 %619, 1
  %621 = getelementptr inbounds i64, ptr %613, i64 %620
  %622 = load i64, ptr %621, align 8, !tbaa !29
  %623 = icmp sgt i64 %622, %.0381
  %624 = select i1 %623, i64 %619, i64 %616
  %625 = select i1 %623, i64 %615, i64 %620
  %626 = icmp slt i64 %625, %624
  br i1 %626, label %614, label %buchar_sparsematrix_entry_at.exit, !llvm.loop !76

buchar_sparsematrix_entry_at.exit:                ; preds = %614, %foreach.element2
  %627 = phi i64 [ 0, %foreach.element2 ], [ %625, %614 ]
  %628 = load ptr, ptr %607, align 8, !tbaa !49
  %629 = load i64, ptr %608, align 8, !tbaa !67
  %630 = mul i64 %629, %.0381
  %631 = getelementptr inbounds i8, ptr %628, i64 %630
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %19, ptr align 1 %631, i64 %629, i1 false)
  %632 = load ptr, ptr %609, align 8, !tbaa !48
  %633 = getelementptr inbounds nuw i64, ptr %632, i64 %.0381
  %634 = load i64, ptr %633, align 8, !tbaa !29
  %635 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.118, i64 noundef %627) #27
  %putchar.i157 = tail call i32 @putchar(i32 10)
  %636 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.118, i64 noundef %634) #27
  %putchar.i158 = tail call i32 @putchar(i32 10)
  %.0..0..0..fca.0.load68 = load double, ptr %19, align 8
  %.8..8..8..fca.1.load71 = load double, ptr %.8..8..8..fca.1.gep70.sroa_idx, align 8
  %637 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.43, double noundef %.0..0..0..fca.0.load68) #27
  %638 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.44, double noundef %.8..8..8..fca.1.load71) #27
  %putchar.i159 = tail call i32 @putchar(i32 105)
  %putchar.i160 = tail call i32 @putchar(i32 10)
  %639 = add nuw nsw i64 %.0381, 1
  %exitcond.not = icmp eq i64 %639, %603
  br i1 %exitcond.not, label %do_release.i.loopexit, label %foreach.element2

do_release.i.loopexit:                            ; preds = %buchar_sparsematrix_entry_at.exit
  %rc.i162.pre = load i64, ptr %hdr.i, align 4
  %640 = add i64 %rc.i162.pre, -1
  br label %do_release.i

do_release.i:                                     ; preds = %do_release.i.loopexit, %bucle_arc_retain.exit
  %rc.i162 = phi i64 [ %640, %do_release.i.loopexit ], [ %rc.i, %bucle_arc_retain.exit ]
  store i64 %rc.i162, ptr %hdr.i, align 4
  %641 = icmp eq i64 %rc.i162, 0
  br i1 %641, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %do_release.i
  %tidp.i = getelementptr i8, ptr %601, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %642 = add i32 %tid.i, -1
  %643 = icmp ult i32 %642, 63
  br i1 %643, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %644 = icmp eq ptr %desc.i, null
  br i1 %644, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %645 = icmp eq ptr %dtor.i, null
  br i1 %645, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %601)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @free(ptr %hdr.i)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %do_release.i, %skip_dtor.i
  %646 = tail call ptr @buchar_sparsearray_new(i64 2, i64 8)
  %647 = getelementptr inbounds nuw i8, ptr %646, i64 16
  %648 = load ptr, ptr %647, align 8, !tbaa !24
  store i64 2, ptr %648, align 8, !tbaa !29
  %649 = getelementptr inbounds nuw i8, ptr %648, i64 8
  store i64 2, ptr %649, align 8, !tbaa !29
  store ptr %646, ptr @__bucle.src.8.integers, align 8
  store i64 0, ptr %20, align 8
  %650 = getelementptr inbounds nuw i8, ptr %20, i64 8
  store i64 1, ptr %650, align 8
  store i64 12, ptr %21, align 8
  call void @buchar_sparsearray_add(ptr nonnull %646, ptr nonnull %20, ptr nonnull %21)
  %651 = load ptr, ptr @__bucle.src.8.integers, align 8
  store i64 0, ptr %22, align 8
  %652 = getelementptr inbounds nuw i8, ptr %22, i64 8
  store i64 1, ptr %652, align 8
  store i64 13, ptr %23, align 8
  call void @buchar_sparsearray_add(ptr %651, ptr nonnull %22, ptr nonnull %23)
  %653 = load ptr, ptr @__bucle.src.8.integers, align 8
  %654 = getelementptr inbounds nuw i8, ptr %653, i64 32
  %655 = load i64, ptr %654, align 8, !tbaa !30
  %656 = tail call fastcc ptr @buchar_sparsematrix_new(i64 noundef 2, i64 noundef 2, i64 noundef 16)
  %657 = icmp eq i64 %655, 0
  br i1 %657, label %buchar_sparsematrix_finalize.specialized.2.exit, label %658

658:                                              ; preds = %bucle_arc_release.exit
  %659 = load ptr, ptr %653, align 8, !tbaa !33
  %660 = load ptr, ptr %656, align 8, !tbaa !34
  %661 = icmp sgt i64 %655, 0
  br i1 %661, label %.preheader6.i179, label %.loopexit7.i163

.preheader6.i179:                                 ; preds = %658, %674
  %662 = phi i64 [ %679, %674 ], [ 0, %658 ]
  %663 = shl i64 %662, 4
  %664 = getelementptr inbounds i8, ptr %659, i64 %663
  %665 = load i64, ptr %664, align 8, !tbaa !29
  %666 = icmp sgt i64 %665, -1
  br i1 %666, label %667, label %673

667:                                              ; preds = %.preheader6.i179
  %668 = getelementptr i8, ptr %664, i64 8
  %669 = load i64, ptr %668, align 8, !tbaa !29
  %670 = icmp samesign ult i64 %665, 2
  %671 = icmp ult i64 %669, 2
  %672 = select i1 %670, i1 %671, i1 false
  br i1 %672, label %674, label %673

673:                                              ; preds = %667, %.preheader6.i179
  tail call void @buchar_sparse_coord_error() #27
  unreachable

674:                                              ; preds = %667
  %675 = getelementptr i64, ptr %660, i64 %665
  %676 = getelementptr i8, ptr %675, i64 8
  %677 = load i64, ptr %676, align 8, !tbaa !29
  %678 = add i64 %677, 1
  store i64 %678, ptr %676, align 8, !tbaa !29
  %679 = add nuw nsw i64 %662, 1
  %680 = icmp eq i64 %679, %655
  br i1 %680, label %.loopexit7.i163, label %.preheader6.i179, !llvm.loop !77

.loopexit7.i163:                                  ; preds = %674, %658
  %681 = load i64, ptr %660, align 8, !tbaa !29
  br label %682

682:                                              ; preds = %682, %.loopexit7.i163
  %683 = phi i64 [ %688, %682 ], [ %681, %.loopexit7.i163 ]
  %684 = phi i64 [ %685, %682 ], [ 0, %.loopexit7.i163 ]
  %685 = add nuw nsw i64 %684, 1
  %686 = getelementptr inbounds nuw i64, ptr %660, i64 %685
  %687 = load i64, ptr %686, align 8, !tbaa !29
  %688 = add i64 %687, %683
  store i64 %688, ptr %686, align 8, !tbaa !29
  %689 = icmp eq i64 %685, 2
  br i1 %689, label %690, label %682, !llvm.loop !78

690:                                              ; preds = %682
  %691 = icmp slt i64 %655, 0
  br i1 %691, label %692, label %693

692:                                              ; preds = %690
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.82, i64 noundef %655) #27
  unreachable

693:                                              ; preds = %690
  %694 = icmp samesign ugt i64 %655, 2305843009213693951
  br i1 %694, label %695, label %696

695:                                              ; preds = %693
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.82, i64 noundef %655) #27
  unreachable

696:                                              ; preds = %693
  %697 = tail call ptr @calloc(i64 noundef %655, i64 noundef 8) #28
  %698 = icmp eq ptr %697, null
  br i1 %698, label %699, label %700

699:                                              ; preds = %696
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.82) #27
  unreachable

700:                                              ; preds = %696
  %701 = icmp samesign ugt i64 %655, 1152921504606846975
  br i1 %701, label %702, label %703

702:                                              ; preds = %700
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.82, i64 noundef %655) #27
  unreachable

703:                                              ; preds = %700
  %704 = tail call ptr @calloc(i64 noundef %655, i64 noundef 16) #28
  %705 = icmp eq ptr %704, null
  br i1 %705, label %706, label %707

706:                                              ; preds = %703
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.82) #27
  unreachable

707:                                              ; preds = %703
  %708 = tail call dereferenceable_or_null(24) ptr @calloc(i64 noundef 3, i64 noundef 8) #28
  %709 = icmp eq ptr %708, null
  br i1 %709, label %710, label %711

710:                                              ; preds = %707
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.82) #27
  unreachable

711:                                              ; preds = %707
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(24) %708, ptr noundef nonnull align 1 dereferenceable(24) %660, i64 24, i1 false)
  %712 = getelementptr inbounds nuw i8, ptr %653, i64 8
  %713 = load ptr, ptr %712, align 8, !tbaa !42
  br label %718

714:                                              ; preds = %718
  %715 = tail call dereferenceable_or_null(24) ptr @calloc(i64 noundef 3, i64 noundef 8) #28
  %716 = icmp eq ptr %715, null
  br i1 %716, label %717, label %.preheader5.i165

717:                                              ; preds = %714
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.82) #27
  unreachable

718:                                              ; preds = %718, %711
  %719 = phi i64 [ 0, %711 ], [ %736, %718 ]
  %720 = shl i64 %719, 4
  %721 = getelementptr inbounds i8, ptr %659, i64 %720
  %722 = load i64, ptr %721, align 8, !tbaa !29
  %723 = getelementptr inbounds i64, ptr %708, i64 %722
  %724 = load i64, ptr %723, align 8, !tbaa !29
  %725 = add i64 %724, 1
  store i64 %725, ptr %723, align 8, !tbaa !29
  %726 = getelementptr i8, ptr %721, i64 8
  %727 = load i64, ptr %726, align 8, !tbaa !29
  %728 = getelementptr inbounds i64, ptr %697, i64 %724
  store i64 %727, ptr %728, align 8, !tbaa !29
  %729 = shl i64 %719, 3
  %730 = getelementptr inbounds i8, ptr %713, i64 %729
  %731 = load i64, ptr %730, align 1, !noalias !79
  %732 = sitofp i64 %731 to double
  %733 = shl i64 %724, 4
  %734 = getelementptr inbounds i8, ptr %704, i64 %733
  store double %732, ptr %734, align 1
  %735 = getelementptr inbounds nuw i8, ptr %734, i64 8
  store double 0.000000e+00, ptr %735, align 1
  %736 = add nuw nsw i64 %719, 1
  %737 = icmp eq i64 %736, %655
  br i1 %737, label %714, label %718, !llvm.loop !82

.loopexit1.i167:                                  ; preds = %821, %.loopexit3.i166
  %738 = phi i64 [ %747, %.loopexit3.i166 ], [ %822, %821 ]
  %739 = icmp eq i64 %748, 2
  br i1 %739, label %740, label %.preheader5.i165, !llvm.loop !83

740:                                              ; preds = %.loopexit1.i167
  %741 = getelementptr inbounds nuw i8, ptr %715, i64 16
  store i64 %738, ptr %741, align 8, !tbaa !29
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(24) %660, ptr noundef nonnull align 1 dereferenceable(24) %715, i64 24, i1 false)
  tail call void @free(ptr noundef %715)
  tail call void @free(ptr noundef %708)
  %742 = getelementptr inbounds nuw i8, ptr %656, i64 8
  store ptr %697, ptr %742, align 8, !tbaa !48
  %743 = getelementptr inbounds nuw i8, ptr %656, i64 16
  store ptr %704, ptr %743, align 8, !tbaa !49
  %744 = getelementptr inbounds nuw i8, ptr %656, i64 40
  store i64 %738, ptr %744, align 8, !tbaa !31
  br label %buchar_sparsematrix_finalize.specialized.2.exit

.preheader5.i165:                                 ; preds = %714, %.loopexit1.i167
  %745 = phi i64 [ %750, %.loopexit1.i167 ], [ %681, %714 ]
  %746 = phi i64 [ 1, %.loopexit1.i167 ], [ 0, %714 ]
  %747 = phi i64 [ %738, %.loopexit1.i167 ], [ 0, %714 ]
  %748 = add nuw nsw i64 %746, 1
  %749 = getelementptr inbounds nuw i64, ptr %660, i64 %748
  %750 = load i64, ptr %749, align 8, !tbaa !29
  %751 = getelementptr inbounds nuw i64, ptr %715, i64 %746
  store i64 %747, ptr %751, align 8, !tbaa !29
  %752 = icmp slt i64 %745, %750
  br i1 %752, label %.preheader4.i172, label %.loopexit3.i166

.preheader4.i172:                                 ; preds = %.preheader5.i165, %.loopexit.i173
  %753 = phi i64 [ %773, %.loopexit.i173 ], [ %745, %.preheader5.i165 ]
  %754 = icmp sgt i64 %753, %745
  br i1 %754, label %755, label %.loopexit.i173

755:                                              ; preds = %.preheader4.i172
  %756 = getelementptr inbounds i64, ptr %697, i64 %753
  %757 = load i64, ptr %756, align 8, !tbaa !29
  br label %758

758:                                              ; preds = %764, %755
  %759 = phi i64 [ %760, %764 ], [ %753, %755 ]
  %760 = add nsw i64 %759, -1
  %761 = getelementptr inbounds i64, ptr %697, i64 %760
  %762 = load i64, ptr %761, align 8, !tbaa !29
  %763 = icmp slt i64 %757, %762
  br i1 %763, label %764, label %.loopexit.i173

764:                                              ; preds = %758
  %765 = getelementptr inbounds i64, ptr %697, i64 %759
  store i64 %762, ptr %765, align 8, !tbaa !29
  store i64 %757, ptr %761, align 8, !tbaa !29
  %766 = shl i64 %759, 4
  %767 = getelementptr inbounds i8, ptr %704, i64 %766
  %768 = shl i64 %760, 4
  %769 = getelementptr inbounds i8, ptr %704, i64 %768
  %770 = load <2 x i64>, ptr %769, align 1, !noalias !50
  %771 = load <2 x i64>, ptr %767, align 1, !noalias !84
  store <2 x i64> %770, ptr %767, align 1
  store <2 x i64> %771, ptr %769, align 1
  %772 = icmp sgt i64 %760, %745
  br i1 %772, label %758, label %.loopexit.i173, !llvm.loop !87

.loopexit.i173:                                   ; preds = %758, %764, %.preheader4.i172
  %773 = add nsw i64 %753, 1
  %774 = icmp eq i64 %773, %750
  br i1 %774, label %.preheader2.i175, label %.preheader4.i172, !llvm.loop !88

.loopexit3.i166:                                  ; preds = %800, %.preheader5.i165
  %775 = phi i64 [ %747, %.preheader5.i165 ], [ %801, %800 ]
  %776 = icmp slt i64 %747, %775
  br i1 %776, label %.preheader.i169, label %.loopexit1.i167

.preheader2.i175:                                 ; preds = %.loopexit.i173, %800
  %777 = phi i64 [ %802, %800 ], [ %745, %.loopexit.i173 ]
  %778 = phi i64 [ %801, %800 ], [ %747, %.loopexit.i173 ]
  %779 = getelementptr inbounds i64, ptr %697, i64 %777
  %780 = load i64, ptr %779, align 8, !tbaa !29
  %781 = shl i64 %777, 4
  %782 = getelementptr inbounds i8, ptr %704, i64 %781
  %783 = load <2 x double>, ptr %782, align 1, !noalias !89
  %784 = icmp sgt i64 %778, %747
  br i1 %784, label %785, label %795

785:                                              ; preds = %.preheader2.i175
  %786 = add nsw i64 %778, -1
  %787 = getelementptr inbounds i64, ptr %697, i64 %786
  %788 = load i64, ptr %787, align 8, !tbaa !29
  %789 = icmp eq i64 %788, %780
  br i1 %789, label %790, label %795

790:                                              ; preds = %785
  %791 = shl i64 %786, 4
  %792 = getelementptr inbounds i8, ptr %704, i64 %791
  %793 = load <2 x double>, ptr %792, align 1, !noalias !92
  %794 = fadd <2 x double> %783, %793
  store <2 x double> %794, ptr %792, align 1
  br label %800

795:                                              ; preds = %785, %.preheader2.i175
  %796 = getelementptr inbounds i64, ptr %697, i64 %778
  store i64 %780, ptr %796, align 8, !tbaa !29
  %797 = shl i64 %778, 4
  %798 = getelementptr inbounds i8, ptr %704, i64 %797
  store <2 x double> %783, ptr %798, align 1
  %799 = add i64 %778, 1
  br label %800

800:                                              ; preds = %795, %790
  %801 = phi i64 [ %799, %795 ], [ %778, %790 ]
  %802 = add nsw i64 %777, 1
  %803 = icmp eq i64 %802, %750
  br i1 %803, label %.loopexit3.i166, label %.preheader2.i175, !llvm.loop !95

.preheader.i169:                                  ; preds = %.loopexit3.i166, %821
  %804 = phi i64 [ %823, %821 ], [ %747, %.loopexit3.i166 ]
  %805 = phi i64 [ %822, %821 ], [ %747, %.loopexit3.i166 ]
  %806 = shl i64 %804, 4
  %807 = getelementptr inbounds i8, ptr %704, i64 %806
  %808 = load <2 x double>, ptr %807, align 1, !noalias !96
  %809 = extractelement <2 x double> %808, i64 0
  %810 = fcmp oeq double %809, 0.000000e+00
  %811 = extractelement <2 x double> %808, i64 1
  %812 = fcmp oeq double %811, 0.000000e+00
  %813 = select i1 %810, i1 %812, i1 false
  br i1 %813, label %821, label %814

814:                                              ; preds = %.preheader.i169
  %815 = getelementptr inbounds i64, ptr %697, i64 %804
  %816 = load i64, ptr %815, align 8, !tbaa !29
  %817 = getelementptr inbounds i64, ptr %697, i64 %805
  store i64 %816, ptr %817, align 8, !tbaa !29
  %818 = shl i64 %805, 4
  %819 = getelementptr inbounds i8, ptr %704, i64 %818
  store <2 x double> %808, ptr %819, align 1
  %820 = add i64 %805, 1
  br label %821

821:                                              ; preds = %814, %.preheader.i169
  %822 = phi i64 [ %820, %814 ], [ %805, %.preheader.i169 ]
  %823 = add nsw i64 %804, 1
  %824 = icmp eq i64 %823, %775
  br i1 %824, label %.loopexit1.i167, label %.preheader.i169, !llvm.loop !99

buchar_sparsematrix_finalize.specialized.2.exit:  ; preds = %bucle_arc_release.exit, %740
  store ptr %656, ptr @__bucle.src.13.from_integers, align 8
  %825 = getelementptr inbounds nuw i8, ptr %656, i64 48
  %826 = load i64, ptr %825, align 8, !tbaa !67
  %827 = getelementptr inbounds nuw i8, ptr %656, i64 24
  %828 = load i64, ptr %827, align 8, !tbaa !68
  %829 = icmp slt i64 %828, 1
  br i1 %829, label %834, label %830

830:                                              ; preds = %buchar_sparsematrix_finalize.specialized.2.exit
  %831 = getelementptr inbounds nuw i8, ptr %656, i64 32
  %832 = load i64, ptr %831, align 8, !tbaa !69
  %833 = icmp sgt i64 %832, 1
  br i1 %833, label %835, label %834

834:                                              ; preds = %830, %buchar_sparsematrix_finalize.specialized.2.exit
  tail call void @buchar_sparse_index_error(i64 noundef 0, i64 noundef 1) #27
  unreachable

835:                                              ; preds = %830
  %836 = load ptr, ptr %656, align 8, !tbaa !34
  %837 = load i64, ptr %836, align 8, !tbaa !29
  %838 = getelementptr i8, ptr %836, i64 8
  %839 = load i64, ptr %838, align 8, !tbaa !29
  %840 = getelementptr inbounds nuw i8, ptr %656, i64 8
  br label %841

841:                                              ; preds = %845, %835
  %842 = phi i64 [ %839, %835 ], [ %855, %845 ]
  %843 = phi i64 [ %837, %835 ], [ %856, %845 ]
  %844 = icmp slt i64 %843, %842
  br i1 %844, label %845, label %.loopexit.i182

845:                                              ; preds = %841
  %846 = sub i64 %842, %843
  %847 = sdiv i64 %846, 2
  %848 = add i64 %847, %843
  %849 = load ptr, ptr %840, align 8, !tbaa !48
  %850 = getelementptr inbounds i64, ptr %849, i64 %848
  %851 = load i64, ptr %850, align 8, !tbaa !29
  %852 = icmp eq i64 %851, 1
  %853 = icmp slt i64 %851, 1
  %854 = add i64 %848, 1
  %855 = select i1 %853, i64 %842, i64 %848
  %856 = select i1 %853, i64 %854, i64 %843
  br i1 %852, label %857, label %841, !llvm.loop !70

857:                                              ; preds = %845
  %858 = icmp sgt i64 %848, -1
  br i1 %858, label %859, label %.loopexit.i182

859:                                              ; preds = %857
  %860 = getelementptr inbounds nuw i8, ptr %656, i64 16
  %861 = load ptr, ptr %860, align 8, !tbaa !49
  %862 = mul i64 %848, %826
  %863 = getelementptr inbounds i8, ptr %861, i64 %862
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %24, ptr align 1 %863, i64 %826, i1 false)
  br label %buchar_sparsematrix_get.exit183

.loopexit.i182:                                   ; preds = %841, %857
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %24, i8 0, i64 %826, i1 false)
  br label %buchar_sparsematrix_get.exit183

buchar_sparsematrix_get.exit183:                  ; preds = %859, %.loopexit.i182
  %.0..0..0..fca.0.load62 = load double, ptr %24, align 8
  %.8..8..8..fca.1.gep64.sroa_idx = getelementptr inbounds nuw i8, ptr %24, i64 8
  %.8..8..8..fca.1.load65 = load double, ptr %.8..8..8..fca.1.gep64.sroa_idx, align 8
  %864 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.43, double noundef %.0..0..0..fca.0.load62) #27
  %865 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.44, double noundef %.8..8..8..fca.1.load65) #27
  %putchar.i184 = tail call i32 @putchar(i32 105)
  %putchar.i185 = tail call i32 @putchar(i32 10)
  %866 = tail call ptr @buchar_sparsearray_new(i64 2, i64 8)
  %867 = getelementptr inbounds nuw i8, ptr %866, i64 16
  %868 = load ptr, ptr %867, align 8, !tbaa !24
  store i64 2, ptr %868, align 8, !tbaa !29
  %869 = getelementptr inbounds nuw i8, ptr %868, i64 8
  store i64 2, ptr %869, align 8, !tbaa !29
  store ptr %866, ptr @__bucle.src.5.reals, align 8
  store i64 1, ptr %25, align 8
  %870 = getelementptr inbounds nuw i8, ptr %25, i64 8
  store i64 0, ptr %870, align 8
  store double 1.450000e+01, ptr %26, align 8
  call void @buchar_sparsearray_add(ptr nonnull %866, ptr nonnull %25, ptr nonnull %26)
  %871 = load ptr, ptr @__bucle.src.5.reals, align 8
  %872 = getelementptr inbounds nuw i8, ptr %871, i64 32
  %873 = load i64, ptr %872, align 8, !tbaa !30
  %874 = tail call fastcc ptr @buchar_sparsematrix_new(i64 noundef 2, i64 noundef 2, i64 noundef 16)
  %875 = icmp eq i64 %873, 0
  br i1 %875, label %buchar_sparsematrix_finalize.specialized.3.exit, label %876

876:                                              ; preds = %buchar_sparsematrix_get.exit183
  %877 = load ptr, ptr %871, align 8, !tbaa !33
  %878 = load ptr, ptr %874, align 8, !tbaa !34
  %879 = icmp sgt i64 %873, 0
  br i1 %879, label %.preheader6.i202, label %.loopexit7.i186

.preheader6.i202:                                 ; preds = %876, %892
  %880 = phi i64 [ %897, %892 ], [ 0, %876 ]
  %881 = shl i64 %880, 4
  %882 = getelementptr inbounds i8, ptr %877, i64 %881
  %883 = load i64, ptr %882, align 8, !tbaa !29
  %884 = icmp sgt i64 %883, -1
  br i1 %884, label %885, label %891

885:                                              ; preds = %.preheader6.i202
  %886 = getelementptr i8, ptr %882, i64 8
  %887 = load i64, ptr %886, align 8, !tbaa !29
  %888 = icmp samesign ult i64 %883, 2
  %889 = icmp ult i64 %887, 2
  %890 = select i1 %888, i1 %889, i1 false
  br i1 %890, label %892, label %891

891:                                              ; preds = %885, %.preheader6.i202
  tail call void @buchar_sparse_coord_error() #27
  unreachable

892:                                              ; preds = %885
  %893 = getelementptr i64, ptr %878, i64 %883
  %894 = getelementptr i8, ptr %893, i64 8
  %895 = load i64, ptr %894, align 8, !tbaa !29
  %896 = add i64 %895, 1
  store i64 %896, ptr %894, align 8, !tbaa !29
  %897 = add nuw nsw i64 %880, 1
  %898 = icmp eq i64 %897, %873
  br i1 %898, label %.loopexit7.i186, label %.preheader6.i202, !llvm.loop !100

.loopexit7.i186:                                  ; preds = %892, %876
  %899 = load i64, ptr %878, align 8, !tbaa !29
  br label %900

900:                                              ; preds = %900, %.loopexit7.i186
  %901 = phi i64 [ %906, %900 ], [ %899, %.loopexit7.i186 ]
  %902 = phi i64 [ %903, %900 ], [ 0, %.loopexit7.i186 ]
  %903 = add nuw nsw i64 %902, 1
  %904 = getelementptr inbounds nuw i64, ptr %878, i64 %903
  %905 = load i64, ptr %904, align 8, !tbaa !29
  %906 = add i64 %905, %901
  store i64 %906, ptr %904, align 8, !tbaa !29
  %907 = icmp eq i64 %903, 2
  br i1 %907, label %908, label %900, !llvm.loop !101

908:                                              ; preds = %900
  %909 = icmp slt i64 %873, 0
  br i1 %909, label %910, label %911

910:                                              ; preds = %908
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.82, i64 noundef %873) #27
  unreachable

911:                                              ; preds = %908
  %912 = icmp samesign ugt i64 %873, 2305843009213693951
  br i1 %912, label %913, label %914

913:                                              ; preds = %911
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.82, i64 noundef %873) #27
  unreachable

914:                                              ; preds = %911
  %915 = tail call ptr @calloc(i64 noundef %873, i64 noundef 8) #28
  %916 = icmp eq ptr %915, null
  br i1 %916, label %917, label %918

917:                                              ; preds = %914
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.82) #27
  unreachable

918:                                              ; preds = %914
  %919 = icmp samesign ugt i64 %873, 1152921504606846975
  br i1 %919, label %920, label %921

920:                                              ; preds = %918
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.82, i64 noundef %873) #27
  unreachable

921:                                              ; preds = %918
  %922 = tail call ptr @calloc(i64 noundef %873, i64 noundef 16) #28
  %923 = icmp eq ptr %922, null
  br i1 %923, label %924, label %925

924:                                              ; preds = %921
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.82) #27
  unreachable

925:                                              ; preds = %921
  %926 = tail call dereferenceable_or_null(24) ptr @calloc(i64 noundef 3, i64 noundef 8) #28
  %927 = icmp eq ptr %926, null
  br i1 %927, label %928, label %929

928:                                              ; preds = %925
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.82) #27
  unreachable

929:                                              ; preds = %925
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(24) %926, ptr noundef nonnull align 1 dereferenceable(24) %878, i64 24, i1 false)
  %930 = getelementptr inbounds nuw i8, ptr %871, i64 8
  %931 = load ptr, ptr %930, align 8, !tbaa !42
  br label %936

932:                                              ; preds = %936
  %933 = tail call dereferenceable_or_null(24) ptr @calloc(i64 noundef 3, i64 noundef 8) #28
  %934 = icmp eq ptr %933, null
  br i1 %934, label %935, label %.preheader5.i188

935:                                              ; preds = %932
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.82) #27
  unreachable

936:                                              ; preds = %936, %929
  %937 = phi i64 [ 0, %929 ], [ %953, %936 ]
  %938 = shl i64 %937, 4
  %939 = getelementptr inbounds i8, ptr %877, i64 %938
  %940 = load i64, ptr %939, align 8, !tbaa !29
  %941 = getelementptr inbounds i64, ptr %926, i64 %940
  %942 = load i64, ptr %941, align 8, !tbaa !29
  %943 = add i64 %942, 1
  store i64 %943, ptr %941, align 8, !tbaa !29
  %944 = getelementptr i8, ptr %939, i64 8
  %945 = load i64, ptr %944, align 8, !tbaa !29
  %946 = getelementptr inbounds i64, ptr %915, i64 %942
  store i64 %945, ptr %946, align 8, !tbaa !29
  %947 = shl i64 %937, 3
  %948 = getelementptr inbounds i8, ptr %931, i64 %947
  %949 = load double, ptr %948, align 1, !noalias !102
  %950 = shl i64 %942, 4
  %951 = getelementptr inbounds i8, ptr %922, i64 %950
  %952 = insertelement <2 x double> <double poison, double 0.000000e+00>, double %949, i64 0
  store <2 x double> %952, ptr %951, align 1
  %953 = add nuw nsw i64 %937, 1
  %954 = icmp eq i64 %953, %873
  br i1 %954, label %932, label %936, !llvm.loop !105

.loopexit1.i190:                                  ; preds = %1038, %.loopexit3.i189
  %955 = phi i64 [ %964, %.loopexit3.i189 ], [ %1039, %1038 ]
  %956 = icmp eq i64 %965, 2
  br i1 %956, label %957, label %.preheader5.i188, !llvm.loop !106

957:                                              ; preds = %.loopexit1.i190
  %958 = getelementptr inbounds nuw i8, ptr %933, i64 16
  store i64 %955, ptr %958, align 8, !tbaa !29
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(24) %878, ptr noundef nonnull align 1 dereferenceable(24) %933, i64 24, i1 false)
  tail call void @free(ptr noundef %933)
  tail call void @free(ptr noundef %926)
  %959 = getelementptr inbounds nuw i8, ptr %874, i64 8
  store ptr %915, ptr %959, align 8, !tbaa !48
  %960 = getelementptr inbounds nuw i8, ptr %874, i64 16
  store ptr %922, ptr %960, align 8, !tbaa !49
  %961 = getelementptr inbounds nuw i8, ptr %874, i64 40
  store i64 %955, ptr %961, align 8, !tbaa !31
  br label %buchar_sparsematrix_finalize.specialized.3.exit

.preheader5.i188:                                 ; preds = %932, %.loopexit1.i190
  %962 = phi i64 [ %967, %.loopexit1.i190 ], [ %899, %932 ]
  %963 = phi i64 [ 1, %.loopexit1.i190 ], [ 0, %932 ]
  %964 = phi i64 [ %955, %.loopexit1.i190 ], [ 0, %932 ]
  %965 = add nuw nsw i64 %963, 1
  %966 = getelementptr inbounds nuw i64, ptr %878, i64 %965
  %967 = load i64, ptr %966, align 8, !tbaa !29
  %968 = getelementptr inbounds nuw i64, ptr %933, i64 %963
  store i64 %964, ptr %968, align 8, !tbaa !29
  %969 = icmp slt i64 %962, %967
  br i1 %969, label %.preheader4.i195, label %.loopexit3.i189

.preheader4.i195:                                 ; preds = %.preheader5.i188, %.loopexit.i196
  %970 = phi i64 [ %990, %.loopexit.i196 ], [ %962, %.preheader5.i188 ]
  %971 = icmp sgt i64 %970, %962
  br i1 %971, label %972, label %.loopexit.i196

972:                                              ; preds = %.preheader4.i195
  %973 = getelementptr inbounds i64, ptr %915, i64 %970
  %974 = load i64, ptr %973, align 8, !tbaa !29
  br label %975

975:                                              ; preds = %981, %972
  %976 = phi i64 [ %977, %981 ], [ %970, %972 ]
  %977 = add nsw i64 %976, -1
  %978 = getelementptr inbounds i64, ptr %915, i64 %977
  %979 = load i64, ptr %978, align 8, !tbaa !29
  %980 = icmp slt i64 %974, %979
  br i1 %980, label %981, label %.loopexit.i196

981:                                              ; preds = %975
  %982 = getelementptr inbounds i64, ptr %915, i64 %976
  store i64 %979, ptr %982, align 8, !tbaa !29
  store i64 %974, ptr %978, align 8, !tbaa !29
  %983 = shl i64 %976, 4
  %984 = getelementptr inbounds i8, ptr %922, i64 %983
  %985 = shl i64 %977, 4
  %986 = getelementptr inbounds i8, ptr %922, i64 %985
  %987 = load <2 x i64>, ptr %986, align 1, !noalias !50
  %988 = load <2 x i64>, ptr %984, align 1, !noalias !107
  store <2 x i64> %987, ptr %984, align 1
  store <2 x i64> %988, ptr %986, align 1
  %989 = icmp sgt i64 %977, %962
  br i1 %989, label %975, label %.loopexit.i196, !llvm.loop !110

.loopexit.i196:                                   ; preds = %975, %981, %.preheader4.i195
  %990 = add nsw i64 %970, 1
  %991 = icmp eq i64 %990, %967
  br i1 %991, label %.preheader2.i198, label %.preheader4.i195, !llvm.loop !111

.loopexit3.i189:                                  ; preds = %1017, %.preheader5.i188
  %992 = phi i64 [ %964, %.preheader5.i188 ], [ %1018, %1017 ]
  %993 = icmp slt i64 %964, %992
  br i1 %993, label %.preheader.i192, label %.loopexit1.i190

.preheader2.i198:                                 ; preds = %.loopexit.i196, %1017
  %994 = phi i64 [ %1019, %1017 ], [ %962, %.loopexit.i196 ]
  %995 = phi i64 [ %1018, %1017 ], [ %964, %.loopexit.i196 ]
  %996 = getelementptr inbounds i64, ptr %915, i64 %994
  %997 = load i64, ptr %996, align 8, !tbaa !29
  %998 = shl i64 %994, 4
  %999 = getelementptr inbounds i8, ptr %922, i64 %998
  %1000 = load <2 x double>, ptr %999, align 1, !noalias !112
  %1001 = icmp sgt i64 %995, %964
  br i1 %1001, label %1002, label %1012

1002:                                             ; preds = %.preheader2.i198
  %1003 = add nsw i64 %995, -1
  %1004 = getelementptr inbounds i64, ptr %915, i64 %1003
  %1005 = load i64, ptr %1004, align 8, !tbaa !29
  %1006 = icmp eq i64 %1005, %997
  br i1 %1006, label %1007, label %1012

1007:                                             ; preds = %1002
  %1008 = shl i64 %1003, 4
  %1009 = getelementptr inbounds i8, ptr %922, i64 %1008
  %1010 = load <2 x double>, ptr %1009, align 1, !noalias !115
  %1011 = fadd <2 x double> %1000, %1010
  store <2 x double> %1011, ptr %1009, align 1
  br label %1017

1012:                                             ; preds = %1002, %.preheader2.i198
  %1013 = getelementptr inbounds i64, ptr %915, i64 %995
  store i64 %997, ptr %1013, align 8, !tbaa !29
  %1014 = shl i64 %995, 4
  %1015 = getelementptr inbounds i8, ptr %922, i64 %1014
  store <2 x double> %1000, ptr %1015, align 1
  %1016 = add i64 %995, 1
  br label %1017

1017:                                             ; preds = %1012, %1007
  %1018 = phi i64 [ %1016, %1012 ], [ %995, %1007 ]
  %1019 = add nsw i64 %994, 1
  %1020 = icmp eq i64 %1019, %967
  br i1 %1020, label %.loopexit3.i189, label %.preheader2.i198, !llvm.loop !118

.preheader.i192:                                  ; preds = %.loopexit3.i189, %1038
  %1021 = phi i64 [ %1040, %1038 ], [ %964, %.loopexit3.i189 ]
  %1022 = phi i64 [ %1039, %1038 ], [ %964, %.loopexit3.i189 ]
  %1023 = shl i64 %1021, 4
  %1024 = getelementptr inbounds i8, ptr %922, i64 %1023
  %1025 = load <2 x double>, ptr %1024, align 1, !noalias !119
  %1026 = extractelement <2 x double> %1025, i64 0
  %1027 = fcmp oeq double %1026, 0.000000e+00
  %1028 = extractelement <2 x double> %1025, i64 1
  %1029 = fcmp oeq double %1028, 0.000000e+00
  %1030 = select i1 %1027, i1 %1029, i1 false
  br i1 %1030, label %1038, label %1031

1031:                                             ; preds = %.preheader.i192
  %1032 = getelementptr inbounds i64, ptr %915, i64 %1021
  %1033 = load i64, ptr %1032, align 8, !tbaa !29
  %1034 = getelementptr inbounds i64, ptr %915, i64 %1022
  store i64 %1033, ptr %1034, align 8, !tbaa !29
  %1035 = shl i64 %1022, 4
  %1036 = getelementptr inbounds i8, ptr %922, i64 %1035
  store <2 x double> %1025, ptr %1036, align 1
  %1037 = add i64 %1022, 1
  br label %1038

1038:                                             ; preds = %1031, %.preheader.i192
  %1039 = phi i64 [ %1037, %1031 ], [ %1022, %.preheader.i192 ]
  %1040 = add nsw i64 %1021, 1
  %1041 = icmp eq i64 %1040, %992
  br i1 %1041, label %.loopexit1.i190, label %.preheader.i192, !llvm.loop !122

buchar_sparsematrix_finalize.specialized.3.exit:  ; preds = %buchar_sparsematrix_get.exit183, %957
  store ptr %874, ptr @__bucle.src.10.from_reals, align 8
  %1042 = getelementptr inbounds nuw i8, ptr %874, i64 48
  %1043 = load i64, ptr %1042, align 8, !tbaa !67
  %1044 = getelementptr inbounds nuw i8, ptr %874, i64 24
  %1045 = load i64, ptr %1044, align 8, !tbaa !68
  %1046 = icmp slt i64 %1045, 2
  br i1 %1046, label %1051, label %1047

1047:                                             ; preds = %buchar_sparsematrix_finalize.specialized.3.exit
  %1048 = getelementptr inbounds nuw i8, ptr %874, i64 32
  %1049 = load i64, ptr %1048, align 8, !tbaa !69
  %1050 = icmp sgt i64 %1049, 0
  br i1 %1050, label %1052, label %1051

1051:                                             ; preds = %1047, %buchar_sparsematrix_finalize.specialized.3.exit
  tail call void @buchar_sparse_index_error(i64 noundef 1, i64 noundef 0) #27
  unreachable

1052:                                             ; preds = %1047
  %1053 = load ptr, ptr %874, align 8, !tbaa !34
  %1054 = getelementptr inbounds nuw i8, ptr %1053, i64 8
  %1055 = load i64, ptr %1054, align 8, !tbaa !29
  %1056 = getelementptr i8, ptr %1053, i64 16
  %1057 = load i64, ptr %1056, align 8, !tbaa !29
  %1058 = getelementptr inbounds nuw i8, ptr %874, i64 8
  br label %1059

1059:                                             ; preds = %1063, %1052
  %1060 = phi i64 [ %1057, %1052 ], [ %1073, %1063 ]
  %1061 = phi i64 [ %1055, %1052 ], [ %1074, %1063 ]
  %1062 = icmp slt i64 %1061, %1060
  br i1 %1062, label %1063, label %.loopexit.i205

1063:                                             ; preds = %1059
  %1064 = sub i64 %1060, %1061
  %1065 = sdiv i64 %1064, 2
  %1066 = add i64 %1065, %1061
  %1067 = load ptr, ptr %1058, align 8, !tbaa !48
  %1068 = getelementptr inbounds i64, ptr %1067, i64 %1066
  %1069 = load i64, ptr %1068, align 8, !tbaa !29
  %1070 = icmp eq i64 %1069, 0
  %1071 = icmp slt i64 %1069, 0
  %1072 = add i64 %1066, 1
  %1073 = select i1 %1071, i64 %1060, i64 %1066
  %1074 = select i1 %1071, i64 %1072, i64 %1061
  br i1 %1070, label %1075, label %1059, !llvm.loop !70

1075:                                             ; preds = %1063
  %1076 = icmp sgt i64 %1066, -1
  br i1 %1076, label %1077, label %.loopexit.i205

1077:                                             ; preds = %1075
  %1078 = getelementptr inbounds nuw i8, ptr %874, i64 16
  %1079 = load ptr, ptr %1078, align 8, !tbaa !49
  %1080 = mul i64 %1066, %1043
  %1081 = getelementptr inbounds i8, ptr %1079, i64 %1080
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %27, ptr align 1 %1081, i64 %1043, i1 false)
  br label %buchar_sparsematrix_get.exit206

.loopexit.i205:                                   ; preds = %1059, %1075
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %27, i8 0, i64 %1043, i1 false)
  br label %buchar_sparsematrix_get.exit206

buchar_sparsematrix_get.exit206:                  ; preds = %1077, %.loopexit.i205
  %.0..0..0..fca.0.load = load double, ptr %27, align 8
  %.8..8..8..fca.1.gep.sroa_idx = getelementptr inbounds nuw i8, ptr %27, i64 8
  %.8..8..8..fca.1.load = load double, ptr %.8..8..8..fca.1.gep.sroa_idx, align 8
  %1082 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.43, double noundef %.0..0..0..fca.0.load) #27
  %1083 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.44, double noundef %.8..8..8..fca.1.load) #27
  %putchar.i207 = tail call i32 @putchar(i32 105)
  %putchar.i208 = tail call i32 @putchar(i32 10)
  %1084 = load ptr, ptr @__bucle.src.5.build, align 8
  %1085 = icmp eq ptr %1084, null
  br i1 %1085, label %bucle_arc_release.exit225, label %do_release.i209

do_release.i209:                                  ; preds = %buchar_sparsematrix_get.exit206
  %hdr.i210 = getelementptr i8, ptr %1084, i64 -16
  %rc.i211 = load i64, ptr %hdr.i210, align 4
  %rc1.i212 = add i64 %rc.i211, -1
  store i64 %rc1.i212, ptr %hdr.i210, align 4
  %1086 = icmp eq i64 %rc1.i212, 0
  br i1 %1086, label %do_free.i213, label %bucle_arc_release.exit225

do_free.i213:                                     ; preds = %do_release.i209
  %tidp.i214 = getelementptr i8, ptr %1084, i64 -8
  %tid.i215 = load i32, ptr %tidp.i214, align 4
  %1087 = add i32 %tid.i215, -1
  %1088 = icmp ult i32 %1087, 63
  br i1 %1088, label %lookup_desc.i217, label %skip_dtor.i216

lookup_desc.i217:                                 ; preds = %do_free.i213
  %idx.i218 = zext nneg i32 %tid.i215 to i64
  %slot.i219 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i218
  %desc.i220 = load ptr, ptr %slot.i219, align 8
  %1089 = icmp eq ptr %desc.i220, null
  br i1 %1089, label %skip_dtor.i216, label %read_dtor.i221

read_dtor.i221:                                   ; preds = %lookup_desc.i217
  %dtorp.i222 = getelementptr inbounds nuw i8, ptr %desc.i220, i64 16
  %dtor.i223 = load ptr, ptr %dtorp.i222, align 8
  %1090 = icmp eq ptr %dtor.i223, null
  br i1 %1090, label %skip_dtor.i216, label %call_dtor.i224

call_dtor.i224:                                   ; preds = %read_dtor.i221
  tail call void %dtor.i223(ptr nonnull %1084)
  br label %skip_dtor.i216

skip_dtor.i216:                                   ; preds = %call_dtor.i224, %read_dtor.i221, %lookup_desc.i217, %do_free.i213
  tail call void @free(ptr %hdr.i210)
  br label %bucle_arc_release.exit225

bucle_arc_release.exit225:                        ; preds = %buchar_sparsematrix_get.exit206, %do_release.i209, %skip_dtor.i216
  %1091 = load ptr, ptr @__bucle.src.10.build_copy, align 8
  %1092 = icmp eq ptr %1091, null
  br i1 %1092, label %bucle_arc_release.exit242, label %do_release.i226

do_release.i226:                                  ; preds = %bucle_arc_release.exit225
  %hdr.i227 = getelementptr i8, ptr %1091, i64 -16
  %rc.i228 = load i64, ptr %hdr.i227, align 4
  %rc1.i229 = add i64 %rc.i228, -1
  store i64 %rc1.i229, ptr %hdr.i227, align 4
  %1093 = icmp eq i64 %rc1.i229, 0
  br i1 %1093, label %do_free.i230, label %bucle_arc_release.exit242

do_free.i230:                                     ; preds = %do_release.i226
  %tidp.i231 = getelementptr i8, ptr %1091, i64 -8
  %tid.i232 = load i32, ptr %tidp.i231, align 4
  %1094 = add i32 %tid.i232, -1
  %1095 = icmp ult i32 %1094, 63
  br i1 %1095, label %lookup_desc.i234, label %skip_dtor.i233

lookup_desc.i234:                                 ; preds = %do_free.i230
  %idx.i235 = zext nneg i32 %tid.i232 to i64
  %slot.i236 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i235
  %desc.i237 = load ptr, ptr %slot.i236, align 8
  %1096 = icmp eq ptr %desc.i237, null
  br i1 %1096, label %skip_dtor.i233, label %read_dtor.i238

read_dtor.i238:                                   ; preds = %lookup_desc.i234
  %dtorp.i239 = getelementptr inbounds nuw i8, ptr %desc.i237, i64 16
  %dtor.i240 = load ptr, ptr %dtorp.i239, align 8
  %1097 = icmp eq ptr %dtor.i240, null
  br i1 %1097, label %skip_dtor.i233, label %call_dtor.i241

call_dtor.i241:                                   ; preds = %read_dtor.i238
  tail call void %dtor.i240(ptr nonnull %1091)
  br label %skip_dtor.i233

skip_dtor.i233:                                   ; preds = %call_dtor.i241, %read_dtor.i238, %lookup_desc.i234, %do_free.i230
  tail call void @free(ptr %hdr.i227)
  br label %bucle_arc_release.exit242

bucle_arc_release.exit242:                        ; preds = %bucle_arc_release.exit225, %do_release.i226, %skip_dtor.i233
  %1098 = load ptr, ptr @__bucle.src.12.matrix_value, align 8
  %1099 = icmp eq ptr %1098, null
  br i1 %1099, label %bucle_arc_release.exit259, label %do_release.i243

do_release.i243:                                  ; preds = %bucle_arc_release.exit242
  %hdr.i244 = getelementptr i8, ptr %1098, i64 -16
  %rc.i245 = load i64, ptr %hdr.i244, align 4
  %rc1.i246 = add i64 %rc.i245, -1
  store i64 %rc1.i246, ptr %hdr.i244, align 4
  %1100 = icmp eq i64 %rc1.i246, 0
  br i1 %1100, label %do_free.i247, label %bucle_arc_release.exit259

do_free.i247:                                     ; preds = %do_release.i243
  %tidp.i248 = getelementptr i8, ptr %1098, i64 -8
  %tid.i249 = load i32, ptr %tidp.i248, align 4
  %1101 = add i32 %tid.i249, -1
  %1102 = icmp ult i32 %1101, 63
  br i1 %1102, label %lookup_desc.i251, label %skip_dtor.i250

lookup_desc.i251:                                 ; preds = %do_free.i247
  %idx.i252 = zext nneg i32 %tid.i249 to i64
  %slot.i253 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i252
  %desc.i254 = load ptr, ptr %slot.i253, align 8
  %1103 = icmp eq ptr %desc.i254, null
  br i1 %1103, label %skip_dtor.i250, label %read_dtor.i255

read_dtor.i255:                                   ; preds = %lookup_desc.i251
  %dtorp.i256 = getelementptr inbounds nuw i8, ptr %desc.i254, i64 16
  %dtor.i257 = load ptr, ptr %dtorp.i256, align 8
  %1104 = icmp eq ptr %dtor.i257, null
  br i1 %1104, label %skip_dtor.i250, label %call_dtor.i258

call_dtor.i258:                                   ; preds = %read_dtor.i255
  tail call void %dtor.i257(ptr nonnull %1098)
  br label %skip_dtor.i250

skip_dtor.i250:                                   ; preds = %call_dtor.i258, %read_dtor.i255, %lookup_desc.i251, %do_free.i247
  tail call void @free(ptr %hdr.i244)
  br label %bucle_arc_release.exit259

bucle_arc_release.exit259:                        ; preds = %bucle_arc_release.exit242, %do_release.i243, %skip_dtor.i250
  %1105 = load ptr, ptr @__bucle.src.6.copied, align 8
  %1106 = icmp eq ptr %1105, null
  br i1 %1106, label %bucle_arc_release.exit276, label %do_release.i260

do_release.i260:                                  ; preds = %bucle_arc_release.exit259
  %hdr.i261 = getelementptr i8, ptr %1105, i64 -16
  %rc.i262 = load i64, ptr %hdr.i261, align 4
  %rc1.i263 = add i64 %rc.i262, -1
  store i64 %rc1.i263, ptr %hdr.i261, align 4
  %1107 = icmp eq i64 %rc1.i263, 0
  br i1 %1107, label %do_free.i264, label %bucle_arc_release.exit276

do_free.i264:                                     ; preds = %do_release.i260
  %tidp.i265 = getelementptr i8, ptr %1105, i64 -8
  %tid.i266 = load i32, ptr %tidp.i265, align 4
  %1108 = add i32 %tid.i266, -1
  %1109 = icmp ult i32 %1108, 63
  br i1 %1109, label %lookup_desc.i268, label %skip_dtor.i267

lookup_desc.i268:                                 ; preds = %do_free.i264
  %idx.i269 = zext nneg i32 %tid.i266 to i64
  %slot.i270 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i269
  %desc.i271 = load ptr, ptr %slot.i270, align 8
  %1110 = icmp eq ptr %desc.i271, null
  br i1 %1110, label %skip_dtor.i267, label %read_dtor.i272

read_dtor.i272:                                   ; preds = %lookup_desc.i268
  %dtorp.i273 = getelementptr inbounds nuw i8, ptr %desc.i271, i64 16
  %dtor.i274 = load ptr, ptr %dtorp.i273, align 8
  %1111 = icmp eq ptr %dtor.i274, null
  br i1 %1111, label %skip_dtor.i267, label %call_dtor.i275

call_dtor.i275:                                   ; preds = %read_dtor.i272
  tail call void %dtor.i274(ptr nonnull %1105)
  br label %skip_dtor.i267

skip_dtor.i267:                                   ; preds = %call_dtor.i275, %read_dtor.i272, %lookup_desc.i268, %do_free.i264
  tail call void @free(ptr %hdr.i261)
  br label %bucle_arc_release.exit276

bucle_arc_release.exit276:                        ; preds = %bucle_arc_release.exit259, %do_release.i260, %skip_dtor.i267
  %1112 = load ptr, ptr @__bucle.src.12.replacements, align 8
  %1113 = icmp eq ptr %1112, null
  br i1 %1113, label %bucle_arc_release.exit293, label %do_release.i277

do_release.i277:                                  ; preds = %bucle_arc_release.exit276
  %hdr.i278 = getelementptr i8, ptr %1112, i64 -16
  %rc.i279 = load i64, ptr %hdr.i278, align 4
  %rc1.i280 = add i64 %rc.i279, -1
  store i64 %rc1.i280, ptr %hdr.i278, align 4
  %1114 = icmp eq i64 %rc1.i280, 0
  br i1 %1114, label %do_free.i281, label %bucle_arc_release.exit293

do_free.i281:                                     ; preds = %do_release.i277
  %tidp.i282 = getelementptr i8, ptr %1112, i64 -8
  %tid.i283 = load i32, ptr %tidp.i282, align 4
  %1115 = add i32 %tid.i283, -1
  %1116 = icmp ult i32 %1115, 63
  br i1 %1116, label %lookup_desc.i285, label %skip_dtor.i284

lookup_desc.i285:                                 ; preds = %do_free.i281
  %idx.i286 = zext nneg i32 %tid.i283 to i64
  %slot.i287 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i286
  %desc.i288 = load ptr, ptr %slot.i287, align 8
  %1117 = icmp eq ptr %desc.i288, null
  br i1 %1117, label %skip_dtor.i284, label %read_dtor.i289

read_dtor.i289:                                   ; preds = %lookup_desc.i285
  %dtorp.i290 = getelementptr inbounds nuw i8, ptr %desc.i288, i64 16
  %dtor.i291 = load ptr, ptr %dtorp.i290, align 8
  %1118 = icmp eq ptr %dtor.i291, null
  br i1 %1118, label %skip_dtor.i284, label %call_dtor.i292

call_dtor.i292:                                   ; preds = %read_dtor.i289
  tail call void %dtor.i291(ptr nonnull %1112)
  br label %skip_dtor.i284

skip_dtor.i284:                                   ; preds = %call_dtor.i292, %read_dtor.i289, %lookup_desc.i285, %do_free.i281
  tail call void @free(ptr %hdr.i278)
  br label %bucle_arc_release.exit293

bucle_arc_release.exit293:                        ; preds = %bucle_arc_release.exit276, %do_release.i277, %skip_dtor.i284
  %1119 = load ptr, ptr @__bucle.src.8.integers, align 8
  %1120 = icmp eq ptr %1119, null
  br i1 %1120, label %bucle_arc_release.exit310, label %do_release.i294

do_release.i294:                                  ; preds = %bucle_arc_release.exit293
  %hdr.i295 = getelementptr i8, ptr %1119, i64 -16
  %rc.i296 = load i64, ptr %hdr.i295, align 4
  %rc1.i297 = add i64 %rc.i296, -1
  store i64 %rc1.i297, ptr %hdr.i295, align 4
  %1121 = icmp eq i64 %rc1.i297, 0
  br i1 %1121, label %do_free.i298, label %bucle_arc_release.exit310

do_free.i298:                                     ; preds = %do_release.i294
  %tidp.i299 = getelementptr i8, ptr %1119, i64 -8
  %tid.i300 = load i32, ptr %tidp.i299, align 4
  %1122 = add i32 %tid.i300, -1
  %1123 = icmp ult i32 %1122, 63
  br i1 %1123, label %lookup_desc.i302, label %skip_dtor.i301

lookup_desc.i302:                                 ; preds = %do_free.i298
  %idx.i303 = zext nneg i32 %tid.i300 to i64
  %slot.i304 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i303
  %desc.i305 = load ptr, ptr %slot.i304, align 8
  %1124 = icmp eq ptr %desc.i305, null
  br i1 %1124, label %skip_dtor.i301, label %read_dtor.i306

read_dtor.i306:                                   ; preds = %lookup_desc.i302
  %dtorp.i307 = getelementptr inbounds nuw i8, ptr %desc.i305, i64 16
  %dtor.i308 = load ptr, ptr %dtorp.i307, align 8
  %1125 = icmp eq ptr %dtor.i308, null
  br i1 %1125, label %skip_dtor.i301, label %call_dtor.i309

call_dtor.i309:                                   ; preds = %read_dtor.i306
  tail call void %dtor.i308(ptr nonnull %1119)
  br label %skip_dtor.i301

skip_dtor.i301:                                   ; preds = %call_dtor.i309, %read_dtor.i306, %lookup_desc.i302, %do_free.i298
  tail call void @free(ptr %hdr.i295)
  br label %bucle_arc_release.exit310

bucle_arc_release.exit310:                        ; preds = %bucle_arc_release.exit293, %do_release.i294, %skip_dtor.i301
  %1126 = load ptr, ptr @__bucle.src.13.from_integers, align 8
  %1127 = icmp eq ptr %1126, null
  br i1 %1127, label %bucle_arc_release.exit327, label %do_release.i311

do_release.i311:                                  ; preds = %bucle_arc_release.exit310
  %hdr.i312 = getelementptr i8, ptr %1126, i64 -16
  %rc.i313 = load i64, ptr %hdr.i312, align 4
  %rc1.i314 = add i64 %rc.i313, -1
  store i64 %rc1.i314, ptr %hdr.i312, align 4
  %1128 = icmp eq i64 %rc1.i314, 0
  br i1 %1128, label %do_free.i315, label %bucle_arc_release.exit327

do_free.i315:                                     ; preds = %do_release.i311
  %tidp.i316 = getelementptr i8, ptr %1126, i64 -8
  %tid.i317 = load i32, ptr %tidp.i316, align 4
  %1129 = add i32 %tid.i317, -1
  %1130 = icmp ult i32 %1129, 63
  br i1 %1130, label %lookup_desc.i319, label %skip_dtor.i318

lookup_desc.i319:                                 ; preds = %do_free.i315
  %idx.i320 = zext nneg i32 %tid.i317 to i64
  %slot.i321 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i320
  %desc.i322 = load ptr, ptr %slot.i321, align 8
  %1131 = icmp eq ptr %desc.i322, null
  br i1 %1131, label %skip_dtor.i318, label %read_dtor.i323

read_dtor.i323:                                   ; preds = %lookup_desc.i319
  %dtorp.i324 = getelementptr inbounds nuw i8, ptr %desc.i322, i64 16
  %dtor.i325 = load ptr, ptr %dtorp.i324, align 8
  %1132 = icmp eq ptr %dtor.i325, null
  br i1 %1132, label %skip_dtor.i318, label %call_dtor.i326

call_dtor.i326:                                   ; preds = %read_dtor.i323
  tail call void %dtor.i325(ptr nonnull %1126)
  br label %skip_dtor.i318

skip_dtor.i318:                                   ; preds = %call_dtor.i326, %read_dtor.i323, %lookup_desc.i319, %do_free.i315
  tail call void @free(ptr %hdr.i312)
  br label %bucle_arc_release.exit327

bucle_arc_release.exit327:                        ; preds = %bucle_arc_release.exit310, %do_release.i311, %skip_dtor.i318
  %1133 = load ptr, ptr @__bucle.src.5.reals, align 8
  %1134 = icmp eq ptr %1133, null
  br i1 %1134, label %bucle_arc_release.exit344, label %do_release.i328

do_release.i328:                                  ; preds = %bucle_arc_release.exit327
  %hdr.i329 = getelementptr i8, ptr %1133, i64 -16
  %rc.i330 = load i64, ptr %hdr.i329, align 4
  %rc1.i331 = add i64 %rc.i330, -1
  store i64 %rc1.i331, ptr %hdr.i329, align 4
  %1135 = icmp eq i64 %rc1.i331, 0
  br i1 %1135, label %do_free.i332, label %bucle_arc_release.exit344

do_free.i332:                                     ; preds = %do_release.i328
  %tidp.i333 = getelementptr i8, ptr %1133, i64 -8
  %tid.i334 = load i32, ptr %tidp.i333, align 4
  %1136 = add i32 %tid.i334, -1
  %1137 = icmp ult i32 %1136, 63
  br i1 %1137, label %lookup_desc.i336, label %skip_dtor.i335

lookup_desc.i336:                                 ; preds = %do_free.i332
  %idx.i337 = zext nneg i32 %tid.i334 to i64
  %slot.i338 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i337
  %desc.i339 = load ptr, ptr %slot.i338, align 8
  %1138 = icmp eq ptr %desc.i339, null
  br i1 %1138, label %skip_dtor.i335, label %read_dtor.i340

read_dtor.i340:                                   ; preds = %lookup_desc.i336
  %dtorp.i341 = getelementptr inbounds nuw i8, ptr %desc.i339, i64 16
  %dtor.i342 = load ptr, ptr %dtorp.i341, align 8
  %1139 = icmp eq ptr %dtor.i342, null
  br i1 %1139, label %skip_dtor.i335, label %call_dtor.i343

call_dtor.i343:                                   ; preds = %read_dtor.i340
  tail call void %dtor.i342(ptr nonnull %1133)
  br label %skip_dtor.i335

skip_dtor.i335:                                   ; preds = %call_dtor.i343, %read_dtor.i340, %lookup_desc.i336, %do_free.i332
  tail call void @free(ptr %hdr.i329)
  br label %bucle_arc_release.exit344

bucle_arc_release.exit344:                        ; preds = %bucle_arc_release.exit327, %do_release.i328, %skip_dtor.i335
  %1140 = load ptr, ptr @__bucle.src.10.from_reals, align 8
  %1141 = icmp eq ptr %1140, null
  br i1 %1141, label %bucle_arc_release.exit361, label %do_release.i345

do_release.i345:                                  ; preds = %bucle_arc_release.exit344
  %hdr.i346 = getelementptr i8, ptr %1140, i64 -16
  %rc.i347 = load i64, ptr %hdr.i346, align 4
  %rc1.i348 = add i64 %rc.i347, -1
  store i64 %rc1.i348, ptr %hdr.i346, align 4
  %1142 = icmp eq i64 %rc1.i348, 0
  br i1 %1142, label %do_free.i349, label %bucle_arc_release.exit361

do_free.i349:                                     ; preds = %do_release.i345
  %tidp.i350 = getelementptr i8, ptr %1140, i64 -8
  %tid.i351 = load i32, ptr %tidp.i350, align 4
  %1143 = add i32 %tid.i351, -1
  %1144 = icmp ult i32 %1143, 63
  br i1 %1144, label %lookup_desc.i353, label %skip_dtor.i352

lookup_desc.i353:                                 ; preds = %do_free.i349
  %idx.i354 = zext nneg i32 %tid.i351 to i64
  %slot.i355 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i354
  %desc.i356 = load ptr, ptr %slot.i355, align 8
  %1145 = icmp eq ptr %desc.i356, null
  br i1 %1145, label %skip_dtor.i352, label %read_dtor.i357

read_dtor.i357:                                   ; preds = %lookup_desc.i353
  %dtorp.i358 = getelementptr inbounds nuw i8, ptr %desc.i356, i64 16
  %dtor.i359 = load ptr, ptr %dtorp.i358, align 8
  %1146 = icmp eq ptr %dtor.i359, null
  br i1 %1146, label %skip_dtor.i352, label %call_dtor.i360

call_dtor.i360:                                   ; preds = %read_dtor.i357
  tail call void %dtor.i359(ptr nonnull %1140)
  br label %skip_dtor.i352

skip_dtor.i352:                                   ; preds = %call_dtor.i360, %read_dtor.i357, %lookup_desc.i353, %do_free.i349
  tail call void @free(ptr %hdr.i346)
  br label %bucle_arc_release.exit361

bucle_arc_release.exit361:                        ; preds = %bucle_arc_release.exit344, %do_release.i345, %skip_dtor.i352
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
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.118, i64 noundef %0) #27
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_f64_noeol(double noundef %0) local_unnamed_addr #4 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.43, double noundef %0) #27
  ret void
}

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #5

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @buchar_linalg_extent_error(ptr noundef %0, ptr noundef %1, i64 noundef %2, i64 noundef %3) local_unnamed_addr #6 {
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.15.138, ptr noundef nonnull @.str.2.114) #27
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.15.138, ptr noundef %0) #27
  %7 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.15.138, ptr noundef nonnull @.str.17) #27
  %8 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.15.138, ptr noundef %1) #27
  %9 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.15.138, ptr noundef nonnull @.str.18) #27
  %10 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.118, i64 noundef %3) #27
  %11 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.15.138, ptr noundef nonnull @.str.19) #27
  %12 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.118, i64 noundef %2) #27
  %putchar = tail call i32 @putchar(i32 10)
  tail call void @exit(i32 noundef 1) #29
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @buchar_sparse_index_error(i64 noundef %0, i64 noundef %1) local_unnamed_addr #6 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.15.138, ptr noundef nonnull @.str.32) #27
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.118, i64 noundef %0) #27
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.15.138, ptr noundef nonnull @.str.33) #27
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.118, i64 noundef %1) #27
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #29
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @buchar_sparse_absent_error(i64 noundef %0, i64 noundef %1) local_unnamed_addr #6 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.15.138, ptr noundef nonnull @.str.35) #27
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.118, i64 noundef %0) #27
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.15.138, ptr noundef nonnull @.str.33) #27
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.118, i64 noundef %1) #27
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.162)
  tail call void @exit(i32 noundef 1) #29
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @buchar_sparse_coord_error() local_unnamed_addr #6 {
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.163)
  tail call void @exit(i32 noundef 1) #29
  unreachable
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_complex_noeol(double noundef %0, double noundef %1) local_unnamed_addr #4 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.43, double noundef %0) #27
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.44, double noundef %1) #27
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
  tail call void %3(i64 2, ptr %slot.i) #27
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
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.48, i64 noundef %11) #27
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.48) #27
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
  %.not61.not.not = icmp eq i64 %33, %0
  br i1 %.not61.not.not, label %.loopexit14, label %.preheader

34:                                               ; preds = %12
  %35 = add nuw nsw i64 %7, 1
  %.not.not.not = icmp eq i64 %35, %0
  br i1 %.not.not.not, label %.loopexit14, label %.preheader, !llvm.loop !126

36:                                               ; preds = %5
  %37 = icmp slt i64 %21, 0
  br i1 %37, label %38, label %.loopexit14

38:                                               ; preds = %36
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.48, i64 noundef %21) #27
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
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.48, i64 noundef %39) #27
  unreachable

45:                                               ; preds = %.loopexit14, %41
  %46 = mul i64 %39, %1
  %47 = tail call i64 @llvm.umax.i64(i64 %46, i64 1)
  %48 = shl i64 %0, 3
  %49 = sub i64 9223372036854775736, %48
  %50 = icmp ugt i64 %47, %49
  br i1 %50, label %51, label %52

51:                                               ; preds = %45
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.48, i64 noundef %39) #27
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
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.48, i64 noundef range(i64 1, 0) %47) #27
  unreachable

63:                                               ; preds = %59
  %64 = add i64 %48, 71
  %65 = add i64 %64, %47
  %66 = icmp slt i64 %65, 0
  br i1 %66, label %67, label %68

67:                                               ; preds = %63
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.48, i64 noundef %65) #27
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.48) #27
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
  %scevgep78 = getelementptr nuw i8, ptr %2, i64 %98
  %100 = sub i64 %48, %98
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 8 %scevgep, ptr align 8 %scevgep78, i64 %100, i1 false), !tbaa !130
  %.pre = load i64, ptr %78, align 8, !tbaa !73
  %.pre79 = shl i64 %.pre, 3
  br label %.loopexit

.loopexit:                                        ; preds = %.loopexit.loopexit, %95, %dynarray_alloc.exit
  %.pre-phi = phi i64 [ %.pre79, %.loopexit.loopexit ], [ %48, %95 ], [ %48, %dynarray_alloc.exit ]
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.80) #27
  unreachable

19:                                               ; preds = %bucle_arc_alloc.exit
  %20 = icmp slt i64 %0, 0
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %payload.i, i8 0, i64 16, i1 false)
  br i1 %20, label %21, label %22

21:                                               ; preds = %19
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.80, i64 noundef %0) #27
  unreachable

22:                                               ; preds = %19
  %23 = icmp samesign ugt i64 %0, 2305843009213693951
  br i1 %23, label %24, label %25

24:                                               ; preds = %22
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.80, i64 noundef %0) #27
  unreachable

25:                                               ; preds = %22
  %26 = tail call i64 @llvm.umax.i64(i64 %0, i64 1)
  %27 = tail call ptr @calloc(i64 noundef %26, i64 noundef 8) #28
  %28 = icmp eq ptr %27, null
  br i1 %28, label %29, label %30

29:                                               ; preds = %25
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.80) #27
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

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_sparsearray_set_extent(ptr noundef readonly captures(none) %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #4 {
  %4 = icmp slt i64 %2, 0
  br i1 %4, label %5, label %6

5:                                                ; preds = %3
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.80, i64 noundef %2) #27
  unreachable

6:                                                ; preds = %3
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %8 = load ptr, ptr %7, align 8, !tbaa !24
  %9 = getelementptr inbounds i64, ptr %8, i64 %1
  store i64 %2, ptr %9, align 8, !tbaa !29
  ret void
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @buchar_sparsearray_nnz(ptr noundef readonly captures(none) %0) local_unnamed_addr #13 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %3 = load i64, ptr %2, align 8, !tbaa !30
  ret i64 %3
}

; Function Attrs: nounwind uwtable
define dso_local void @buchar_sparsearray_add(ptr noundef captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #23 {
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
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.1.81, i64 noundef %18) #27
  unreachable

21:                                               ; preds = %13
  %22 = icmp samesign ugt i64 %18, 2305843009213693951
  br i1 %22, label %23, label %24

23:                                               ; preds = %21
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.1.81, i64 noundef %18) #27
  unreachable

24:                                               ; preds = %21
  %25 = shl nuw i64 %18, 3
  %26 = tail call i64 @llvm.umax.i64(i64 %25, i64 1)
  %27 = tail call ptr @realloc(ptr noundef %17, i64 noundef %26) #30
  %28 = icmp eq ptr %27, null
  br i1 %28, label %29, label %30

29:                                               ; preds = %24
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.1.81) #27
  unreachable

30:                                               ; preds = %24
  store ptr %27, ptr %0, align 8, !tbaa !33
  %31 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %32 = load ptr, ptr %31, align 8, !tbaa !42
  %33 = icmp slt i64 %16, 0
  br i1 %33, label %34, label %35

34:                                               ; preds = %30
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.1.81, i64 noundef %16) #27
  unreachable

35:                                               ; preds = %30
  %36 = icmp eq i64 %9, 0
  br i1 %36, label %41, label %37

37:                                               ; preds = %35
  %38 = tail call { i64, i1 } @llvm.umul.with.overflow.i64(i64 %9, i64 %16)
  %39 = extractvalue { i64, i1 } %38, 1
  br i1 %39, label %40, label %41

40:                                               ; preds = %37
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.1.81, i64 noundef %16) #27
  unreachable

41:                                               ; preds = %35, %37
  %42 = mul i64 %16, %9
  %43 = tail call i64 @llvm.umax.i64(i64 %42, i64 1)
  %44 = tail call ptr @realloc(ptr noundef %32, i64 noundef %43) #30
  %45 = icmp eq ptr %44, null
  br i1 %45, label %46, label %47

46:                                               ; preds = %41
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.1.81) #27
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
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.7.87, i64 noundef range(i64 1, 0) %15) #27
  unreachable

20:                                               ; preds = %17
  %21 = tail call ptr @malloc(i64 noundef range(i64 1, 0) %15) #31
  %22 = icmp eq ptr %21, null
  br i1 %22, label %23, label %24

23:                                               ; preds = %20
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.7.87) #27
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
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.7.87, i64 noundef range(i64 1, 0) %29) #27
  unreachable

34:                                               ; preds = %31
  %35 = tail call ptr @malloc(i64 noundef range(i64 1, 0) %29) #31
  %36 = icmp eq ptr %35, null
  br i1 %36, label %37, label %38

37:                                               ; preds = %34
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.7.87) #27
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
  %4 = icmp ugt i64 %0, 9223372036854775806
  br i1 %4, label %5, label %6

5:                                                ; preds = %3
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.82, i64 noundef %0) #27
  unreachable

6:                                                ; preds = %3
  %7 = icmp slt i64 %1, 0
  br i1 %7, label %8, label %9

8:                                                ; preds = %6
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.82, i64 noundef %1) #27
  unreachable

9:                                                ; preds = %6
  %10 = load i32, ptr @kBucharSparseMatrixTypeId, align 4, !tbaa !15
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
  store i32 %count.i8.pre, ptr @kBucharSparseMatrixTypeId, align 4, !tbaa !15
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.82) #27
  unreachable

26:                                               ; preds = %bucle_arc_alloc.exit
  %27 = add nuw nsw i64 %0, 1
  %28 = icmp samesign ugt i64 %0, 2305843009213693950
  br i1 %28, label %29, label %30

29:                                               ; preds = %26
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.82, i64 noundef %27) #27
  unreachable

30:                                               ; preds = %26
  %31 = tail call ptr @calloc(i64 noundef %27, i64 noundef 8) #28
  %32 = icmp eq ptr %31, null
  br i1 %32, label %33, label %34

33:                                               ; preds = %30
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.82) #27
  unreachable

34:                                               ; preds = %30
  store ptr %31, ptr %payload.i, align 8, !tbaa !34
  %35 = getelementptr i8, ptr %hdr.i, i64 24
  %36 = getelementptr i8, ptr %hdr.i, i64 40
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %35, i8 0, i64 16, i1 false)
  store i64 %0, ptr %36, align 8, !tbaa !68
  %37 = getelementptr i8, ptr %hdr.i, i64 48
  store i64 %1, ptr %37, align 8, !tbaa !69
  %38 = getelementptr i8, ptr %hdr.i, i64 56
  store i64 0, ptr %38, align 8, !tbaa !31
  %39 = getelementptr i8, ptr %hdr.i, i64 64
  store i64 %2, ptr %39, align 8, !tbaa !67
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
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.7.87, i64 noundef range(i64 1, 0) %17) #27
  unreachable

22:                                               ; preds = %19
  %23 = tail call ptr @malloc(i64 noundef range(i64 1, 0) %17) #31
  %24 = icmp eq ptr %23, null
  br i1 %24, label %25, label %26

25:                                               ; preds = %22
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.7.87) #27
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
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.7.87, i64 noundef range(i64 1, 0) %32) #27
  unreachable

37:                                               ; preds = %34
  %38 = tail call ptr @malloc(i64 noundef range(i64 1, 0) %32) #31
  %39 = icmp eq ptr %38, null
  br i1 %39, label %40, label %41

40:                                               ; preds = %37
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.7.87) #27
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
define dso_local nonnull ptr @buchar_sparsematrix_finalize(ptr noundef readonly captures(none) %0, i64 noundef %1, i64 noundef %2, i64 noundef %3, i64 noundef %4) local_unnamed_addr #23 {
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
  %22 = load i64, ptr %18, align 8, !tbaa !29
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
  %30 = load i64, ptr %29, align 8, !tbaa !29
  %31 = icmp sgt i64 %30, -1
  br i1 %31, label %32, label %40

32:                                               ; preds = %.preheader32
  %33 = getelementptr i8, ptr %29, i64 8
  %34 = load i64, ptr %33, align 8, !tbaa !29
  %35 = icmp slt i64 %30, %1
  %36 = icmp sgt i64 %34, -1
  %37 = icmp slt i64 %34, %2
  %38 = and i1 %36, %37
  %39 = select i1 %35, i1 %38, i1 false
  br i1 %39, label %41, label %40

40:                                               ; preds = %32, %.preheader32
  tail call void @buchar_sparse_coord_error() #27
  unreachable

41:                                               ; preds = %32
  %42 = getelementptr i64, ptr %18, i64 %30
  %43 = getelementptr i8, ptr %42, i64 8
  %44 = load i64, ptr %43, align 8, !tbaa !29
  %45 = add i64 %44, 1
  store i64 %45, ptr %43, align 8, !tbaa !29
  %46 = add nuw nsw i64 %27, 1
  %47 = icmp eq i64 %46, %13
  br i1 %47, label %.thread, label %.preheader32, !llvm.loop !134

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
  %60 = load i64, ptr %59, align 8, !tbaa !29
  %61 = add i64 %60, %55
  store i64 %61, ptr %59, align 8, !tbaa !29
  %62 = add nuw nsw i64 %57, 1
  %63 = icmp eq i64 %62, %23
  br i1 %63, label %.loopexit31, label %54, !llvm.loop !135

.loopexit31:                                      ; preds = %54, %48
  %64 = icmp slt i64 %13, 0
  br i1 %64, label %.thread26, label %65

.thread26:                                        ; preds = %20, %.loopexit31
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.82, i64 noundef %13) #27
  unreachable

65:                                               ; preds = %.loopexit31
  %66 = icmp samesign ugt i64 %13, 2305843009213693951
  br i1 %66, label %67, label %68

67:                                               ; preds = %65
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.82, i64 noundef %13) #27
  unreachable

68:                                               ; preds = %65
  %69 = tail call ptr @calloc(i64 noundef %13, i64 noundef 8) #28
  %70 = icmp eq ptr %69, null
  br i1 %70, label %71, label %72

71:                                               ; preds = %68
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.82) #27
  unreachable

72:                                               ; preds = %68
  %73 = icmp eq i64 %11, 0
  br i1 %73, label %78, label %74

74:                                               ; preds = %72
  %75 = tail call { i64, i1 } @llvm.umul.with.overflow.i64(i64 %11, i64 %13)
  %76 = extractvalue { i64, i1 } %75, 1
  br i1 %76, label %77, label %78

77:                                               ; preds = %74
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.82, i64 noundef %13) #27
  unreachable

78:                                               ; preds = %74, %72
  %79 = tail call i64 @llvm.umax.i64(i64 %11, i64 1)
  %80 = tail call ptr @calloc(i64 noundef %13, i64 noundef %79) #28
  %81 = icmp eq ptr %80, null
  br i1 %81, label %82, label %83

82:                                               ; preds = %78
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.82) #27
  unreachable

83:                                               ; preds = %78
  %84 = add nuw i64 %1, 1
  %85 = icmp slt i64 %84, 0
  br i1 %85, label %86, label %87

86:                                               ; preds = %83
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.82, i64 noundef %84) #27
  unreachable

87:                                               ; preds = %83
  %88 = icmp samesign ugt i64 %1, 2305843009213693950
  br i1 %88, label %89, label %90

89:                                               ; preds = %87
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.82, i64 noundef %84) #27
  unreachable

90:                                               ; preds = %87
  %91 = tail call ptr @calloc(i64 noundef %84, i64 noundef 8) #28
  %92 = icmp eq ptr %91, null
  br i1 %92, label %93, label %94

93:                                               ; preds = %90
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.82) #27
  unreachable

94:                                               ; preds = %90
  %95 = shl nuw i64 %84, 3
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(1) %91, ptr noundef nonnull align 1 dereferenceable(1) %18, i64 %95, i1 false)
  %96 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %97 = load ptr, ptr %96, align 8, !tbaa !42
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
  %111 = load i64, ptr %110, align 8, !tbaa !29
  %112 = add i64 %111, %107
  store i64 %112, ptr %110, align 8, !tbaa !29
  %113 = getelementptr inbounds nuw i8, ptr %109, i64 16
  %114 = load i64, ptr %113, align 8, !tbaa !29
  %115 = add i64 %114, %112
  store i64 %115, ptr %113, align 8, !tbaa !29
  %116 = getelementptr inbounds nuw i8, ptr %109, i64 24
  %117 = load i64, ptr %116, align 8, !tbaa !29
  %118 = add i64 %117, %115
  store i64 %118, ptr %116, align 8, !tbaa !29
  %119 = add nuw nsw i64 %108, 4
  %120 = getelementptr inbounds nuw i64, ptr %18, i64 %119
  %121 = load i64, ptr %120, align 8, !tbaa !29
  %122 = add i64 %121, %118
  store i64 %122, ptr %120, align 8, !tbaa !29
  %123 = icmp eq i64 %119, %26
  br i1 %123, label %48, label %106, !llvm.loop !136

124:                                              ; preds = %203
  %125 = tail call ptr @calloc(i64 noundef %84, i64 noundef 8) #28
  %126 = icmp eq ptr %125, null
  br i1 %126, label %127, label %128

127:                                              ; preds = %124
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.82) #27
  unreachable

128:                                              ; preds = %124
  %129 = and i64 %4, 65536
  %130 = icmp eq i64 %129, 0
  br label %213

131:                                              ; preds = %94, %203
  %132 = phi i64 [ 0, %94 ], [ %204, %203 ]
  %133 = shl i64 %132, 4
  %134 = getelementptr inbounds i8, ptr %17, i64 %133
  %135 = load i64, ptr %134, align 8, !tbaa !29
  %136 = getelementptr inbounds i64, ptr %91, i64 %135
  %137 = load i64, ptr %136, align 8, !tbaa !29
  %138 = add i64 %137, 1
  store i64 %138, ptr %136, align 8, !tbaa !29
  %139 = getelementptr i8, ptr %134, i64 8
  %140 = load i64, ptr %139, align 8, !tbaa !29
  %141 = getelementptr inbounds i64, ptr %69, i64 %137
  store i64 %140, ptr %141, align 8, !tbaa !29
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
  %146 = load i8, ptr %143, align 1, !noalias !137
  %147 = zext i8 %146 to i64
  br label %156

148:                                              ; preds = %144
  %149 = load i16, ptr %143, align 1, !noalias !137
  %150 = zext i16 %149 to i64
  br label %156

151:                                              ; preds = %144
  %152 = load i32, ptr %143, align 1, !noalias !137
  %153 = zext i32 %152 to i64
  br label %156

154:                                              ; preds = %144
  %155 = load i64, ptr %143, align 1, !noalias !137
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
  %165 = load double, ptr %143, align 1, !noalias !137
  br i1 %99, label %166, label %178

166:                                              ; preds = %164
  %167 = getelementptr inbounds nuw i8, ptr %143, i64 8
  %168 = load double, ptr %167, align 1, !noalias !137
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
  br i1 %205, label %124, label %131, !llvm.loop !140

.loopexit27:                                      ; preds = %494, %.loopexit29
  %206 = phi i64 [ %216, %.loopexit29 ], [ %495, %494 ]
  %207 = icmp eq i64 %217, %1
  br i1 %207, label %208, label %213, !llvm.loop !141

208:                                              ; preds = %.loopexit27
  %209 = getelementptr inbounds nuw i64, ptr %125, i64 %1
  store i64 %206, ptr %209, align 8, !tbaa !29
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(1) %18, ptr noundef nonnull align 1 dereferenceable(1) %125, i64 %95, i1 false)
  tail call void @free(ptr noundef %125)
  tail call void @free(ptr noundef %91)
  %210 = getelementptr inbounds nuw i8, ptr %14, i64 8
  store ptr %69, ptr %210, align 8, !tbaa !48
  %211 = getelementptr inbounds nuw i8, ptr %14, i64 16
  store ptr %80, ptr %211, align 8, !tbaa !49
  %212 = getelementptr inbounds nuw i8, ptr %14, i64 40
  store i64 %206, ptr %212, align 8, !tbaa !31
  br label %498

213:                                              ; preds = %128, %.loopexit27
  %214 = phi i64 [ %22, %128 ], [ %219, %.loopexit27 ]
  %215 = phi i64 [ 0, %128 ], [ %217, %.loopexit27 ]
  %216 = phi i64 [ 0, %128 ], [ %206, %.loopexit27 ]
  %217 = add nuw nsw i64 %215, 1
  %218 = getelementptr inbounds nuw i64, ptr %18, i64 %217
  %219 = load i64, ptr %218, align 8, !tbaa !29
  %220 = getelementptr inbounds nuw i64, ptr %125, i64 %215
  store i64 %216, ptr %220, align 8, !tbaa !29
  %221 = icmp slt i64 %214, %219
  br i1 %221, label %.preheader30, label %.loopexit29

.preheader30:                                     ; preds = %213, %.loopexit
  %222 = phi i64 [ %307, %.loopexit ], [ %214, %213 ]
  %223 = icmp sgt i64 %222, %214
  br i1 %223, label %224, label %.loopexit

224:                                              ; preds = %.preheader30
  %225 = getelementptr inbounds i64, ptr %69, i64 %222
  %226 = load i64, ptr %225, align 8, !tbaa !29
  br label %227

227:                                              ; preds = %224, %305
  %228 = phi i64 [ %229, %305 ], [ %222, %224 ]
  %229 = add nsw i64 %228, -1
  %230 = getelementptr inbounds i64, ptr %69, i64 %229
  %231 = load i64, ptr %230, align 8, !tbaa !29
  %232 = icmp slt i64 %226, %231
  br i1 %232, label %233, label %.loopexit

233:                                              ; preds = %227
  %234 = getelementptr inbounds i64, ptr %69, i64 %228
  store i64 %231, ptr %234, align 8, !tbaa !29
  store i64 %226, ptr %230, align 8, !tbaa !29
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
  %239 = load i8, ptr %236, align 1, !noalias !142
  %240 = zext i8 %239 to i64
  br label %249

241:                                              ; preds = %237
  %242 = load i16, ptr %236, align 1, !noalias !142
  %243 = zext i16 %242 to i64
  br label %249

244:                                              ; preds = %237
  %245 = load i32, ptr %236, align 1, !noalias !142
  %246 = zext i32 %245 to i64
  br label %249

247:                                              ; preds = %237
  %248 = load i64, ptr %236, align 1, !noalias !142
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
  %258 = load i64, ptr %236, align 1, !noalias !142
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
  %264 = load i8, ptr %262, align 1, !noalias !145
  %265 = zext i8 %264 to i64
  br label %274

266:                                              ; preds = %259
  %267 = load i16, ptr %262, align 1, !noalias !145
  %268 = zext i16 %267 to i64
  br label %274

269:                                              ; preds = %259
  %270 = load i32, ptr %262, align 1, !noalias !145
  %271 = zext i32 %270 to i64
  br label %274

272:                                              ; preds = %259
  %273 = load i64, ptr %262, align 1, !noalias !145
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
  %297 = load i64, ptr %296, align 1, !noalias !145
  store i64 %297, ptr %236, align 1
  store i64 %258, ptr %296, align 1
  br label %305

298:                                              ; preds = %257
  %299 = getelementptr inbounds nuw i8, ptr %236, i64 8
  %300 = load i64, ptr %299, align 1, !noalias !142
  %301 = mul i64 %229, %11
  %302 = getelementptr inbounds i8, ptr %80, i64 %301
  %303 = getelementptr inbounds nuw i8, ptr %302, i64 8
  %304 = load <2 x i64>, ptr %302, align 1, !noalias !50
  store <2 x i64> %304, ptr %236, align 1
  store i64 %258, ptr %302, align 1
  store i64 %300, ptr %303, align 1
  br label %305

305:                                              ; preds = %294, %284, %287, %290, %293, %298
  %306 = icmp sgt i64 %229, %214
  br i1 %306, label %227, label %.loopexit, !llvm.loop !148

.loopexit:                                        ; preds = %227, %305, %.preheader30
  %307 = add nsw i64 %222, 1
  %308 = icmp eq i64 %307, %219
  br i1 %308, label %.preheader28, label %.preheader30, !llvm.loop !149

.loopexit29:                                      ; preds = %425, %213
  %309 = phi i64 [ %216, %213 ], [ %426, %425 ]
  %310 = icmp slt i64 %216, %309
  br i1 %310, label %.preheader, label %.loopexit27

.preheader28:                                     ; preds = %.loopexit, %425
  %311 = phi i64 [ %427, %425 ], [ %214, %.loopexit ]
  %312 = phi i64 [ %426, %425 ], [ %216, %.loopexit ]
  %313 = getelementptr inbounds i64, ptr %69, i64 %311
  %314 = load i64, ptr %313, align 8, !tbaa !29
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
  %319 = load i8, ptr %316, align 1, !noalias !150
  %320 = zext i8 %319 to i64
  br label %329

321:                                              ; preds = %317
  %322 = load i16, ptr %316, align 1, !noalias !150
  %323 = zext i16 %322 to i64
  br label %329

324:                                              ; preds = %317
  %325 = load i32, ptr %316, align 1, !noalias !150
  %326 = zext i32 %325 to i64
  br label %329

327:                                              ; preds = %317
  %328 = load i64, ptr %316, align 1, !noalias !150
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
  %338 = load double, ptr %316, align 1, !noalias !150
  br i1 %100, label %339, label %342

339:                                              ; preds = %337
  %340 = getelementptr inbounds nuw i8, ptr %316, i64 8
  %341 = load double, ptr %340, align 1, !noalias !150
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
  %350 = load i64, ptr %349, align 8, !tbaa !29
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
  %357 = load i8, ptr %354, align 1, !noalias !153
  %358 = zext i8 %357 to i64
  br label %367

359:                                              ; preds = %355
  %360 = load i16, ptr %354, align 1, !noalias !153
  %361 = zext i16 %360 to i64
  br label %367

362:                                              ; preds = %355
  %363 = load i32, ptr %354, align 1, !noalias !153
  %364 = zext i32 %363 to i64
  br label %367

365:                                              ; preds = %355
  %366 = load i64, ptr %354, align 1, !noalias !153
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
  %376 = load double, ptr %354, align 1, !noalias !153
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
  %402 = load double, ptr %401, align 1, !noalias !153
  %403 = insertelement <2 x double> poison, double %344, i64 0
  %404 = insertelement <2 x double> %403, double %343, i64 1
  %405 = insertelement <2 x double> poison, double %376, i64 0
  %406 = insertelement <2 x double> %405, double %402, i64 1
  %407 = fadd <2 x double> %404, %406
  store <2 x double> %407, ptr %354, align 1
  br label %425

408:                                              ; preds = %347, %342
  %409 = getelementptr inbounds i64, ptr %69, i64 %312
  store i64 %314, ptr %409, align 8, !tbaa !29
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
  br i1 %428, label %.loopexit29, label %.preheader28, !llvm.loop !156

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
  %435 = load i8, ptr %432, align 1, !noalias !157
  %436 = zext i8 %435 to i64
  br label %445

437:                                              ; preds = %433
  %438 = load i16, ptr %432, align 1, !noalias !157
  %439 = zext i16 %438 to i64
  br label %445

440:                                              ; preds = %433
  %441 = load i32, ptr %432, align 1, !noalias !157
  %442 = zext i32 %441 to i64
  br label %445

443:                                              ; preds = %433
  %444 = load i64, ptr %432, align 1, !noalias !157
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
  %454 = load double, ptr %432, align 1, !noalias !157
  br i1 %100, label %455, label %464

455:                                              ; preds = %453
  %456 = getelementptr inbounds nuw i8, ptr %432, i64 8
  %457 = load double, ptr %456, align 1, !noalias !157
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
  %468 = load i64, ptr %467, align 8, !tbaa !29
  %469 = getelementptr inbounds i64, ptr %69, i64 %430
  store i64 %468, ptr %469, align 8, !tbaa !29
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
  %481 = load i64, ptr %480, align 8, !tbaa !29
  %482 = getelementptr inbounds i64, ptr %69, i64 %430
  store i64 %481, ptr %482, align 8, !tbaa !29
  %483 = mul i64 %430, %11
  %484 = getelementptr inbounds i8, ptr %80, i64 %483
  store double %454, ptr %484, align 1
  br label %492

485:                                              ; preds = %455
  %486 = getelementptr inbounds i64, ptr %69, i64 %429
  %487 = load i64, ptr %486, align 8, !tbaa !29
  %488 = getelementptr inbounds i64, ptr %69, i64 %430
  store i64 %487, ptr %488, align 8, !tbaa !29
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
  br i1 %497, label %.loopexit27, label %.preheader, !llvm.loop !160

498:                                              ; preds = %5, %208
  ret ptr %14
}

; Function Attrs: nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i64 @buchar_sparsematrix_entry_at(ptr noundef readonly captures(none) %0, i64 noundef %1, ptr noundef writeonly captures(none) %2, ptr noundef writeonly captures(none) %3) local_unnamed_addr #24 {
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
  tail call void @buchar_sparse_index_error(i64 noundef %1, i64 noundef %2) #27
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
  tail call void @buchar_sparse_index_error(i64 noundef %1, i64 noundef %2) #27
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
  tail call void @buchar_sparse_absent_error(i64 noundef %1, i64 noundef %2) #27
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
  tail call void @buchar_linalg_extent_error(ptr noundef nonnull @.str.5.85, ptr noundef nonnull @.str.6.86, i64 noundef %6, i64 noundef %3) #27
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
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.15.138, ptr noundef nonnull @.str.112) #27
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.15.138, ptr noundef %0) #27
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.164)
  tail call void @exit(i32 noundef 1) #29
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #6 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.15.138, ptr noundef nonnull @.str.2.114) #27
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.15.138, ptr noundef %0) #27
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.15.138, ptr noundef nonnull @.str.3.115) #27
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.118, i64 noundef %1) #27
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.165)
  tail call void @exit(i32 noundef 1) #29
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.123) #27
  unreachable

19:                                               ; preds = %bucle_arc_alloc.exit.i
  %20 = getelementptr i8, ptr %hdr.i.i, i64 24
  store i64 %1, ptr %20, align 8, !tbaa !164
  %21 = add i64 %1, 1
  %22 = icmp slt i64 %21, 0
  br i1 %22, label %23, label %24

23:                                               ; preds = %19
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.123, i64 noundef %21) #27
  unreachable

24:                                               ; preds = %19
  %25 = tail call i64 @llvm.umax.i64(i64 %21, i64 1)
  %26 = tail call ptr @malloc(i64 noundef %25) #31
  %27 = icmp eq ptr %26, null
  br i1 %27, label %28, label %buchar_string_alloc.exit

28:                                               ; preds = %24
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.123) #27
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
define dso_local range(i64 0, 2) i64 @buchar_string_eq(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #25 {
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
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.15.138, ptr noundef %3) #27
  ret void
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i64 0, 2) i64 @buchar_variant_eq(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #25 {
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
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #26

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #26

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
attributes #23 = { nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #24 = { nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #25 = { mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #26 = { nofree nounwind }
attributes #27 = { nounwind }
attributes #28 = { allocsize(0,1) }
attributes #29 = { cold noreturn nounwind }
attributes #30 = { allocsize(1) }
attributes #31 = { allocsize(0) }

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
