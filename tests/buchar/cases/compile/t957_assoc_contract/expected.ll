; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@__bucle.src.6.values = local_unnamed_addr global ptr null
@__bucle.src.5.grown = local_unnamed_addr global ptr null
@__bucle.src.7.key_sum = local_unnamed_addr global i64 0
@__bucle.src.9.value_sum = local_unnamed_addr global i64 0
@__bucle.src.5.clone = local_unnamed_addr global ptr null
@__bucle.src.7.literal = local_unnamed_addr global ptr null
@__bucle.src.8.explicit = local_unnamed_addr global ptr null
@.str.lit.29 = private unnamed_addr constant [4 x i8] c"one\00", align 1
@.str.lit.44 = private unnamed_addr constant [4 x i8] c"uno\00", align 1
@.str.lit.55 = private unnamed_addr constant [4 x i8] c"two\00", align 1
@.str.lit.64 = private unnamed_addr constant [4 x i8] c"dos\00", align 1
@.str.lit.359 = private unnamed_addr constant [2 x i8] c"x\00", align 1
@.str.lit.368 = private unnamed_addr constant [2 x i8] c"y\00", align 1
@.str.lit.378 = private unnamed_addr constant [2 x i8] c"a\00", align 1
@.str.lit.387 = private unnamed_addr constant [2 x i8] c"b\00", align 1
@.str.3 = private unnamed_addr constant [5 x i8] c"true\00", align 1
@.str.4 = private unnamed_addr constant [6 x i8] c"false\00", align 1
@kBucharStringTypeId = internal unnamed_addr global i32 0, align 4
@kBucharStringDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str.40, i64 24, ptr @buchar_string_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str.40 = private unnamed_addr constant [7 x i8] c"string\00", align 1
@kBucharAssocTypeId = internal unnamed_addr global i32 0, align 4
@kBucharAssocDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str.12.81, i64 112, ptr @buchar_assoc_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str.12.81 = private unnamed_addr constant [6 x i8] c"assoc\00", align 1
@.str.13.82 = private unnamed_addr constant [13 x i8] c"assoc.states\00", align 1
@.str.14.83 = private unnamed_addr constant [13 x i8] c"assoc.hashes\00", align 1
@.str.15.84 = private unnamed_addr constant [11 x i8] c"assoc.keys\00", align 1
@.str.16.85 = private unnamed_addr constant [13 x i8] c"assoc.values\00", align 1
@.str.17.86 = private unnamed_addr constant [17 x i8] c"assoc.insert.key\00", align 1
@.str.18.87 = private unnamed_addr constant [19 x i8] c"assoc.insert.value\00", align 1
@.str.19.88 = private unnamed_addr constant [16 x i8] c"assoc.put.value\00", align 1
@.str.20.89 = private unnamed_addr constant [14 x i8] c"assoc.put.key\00", align 1
@.str.121 = private unnamed_addr constant [34 x i8] c"runtime error: out of memory in '\00", align 1
@.str.3.124 = private unnamed_addr constant [15 x i8] c"' cannot hold \00", align 1
@.str.6.127 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat
@.bucle_arc_site = private unnamed_addr constant [18 x i8] c"ARC type registry\00", align 1
@pool_current_page = internal unnamed_addr global [17 x ptr] zeroinitializer, align 16
@.str.168 = private unnamed_addr constant [5 x i8] c"free\00", align 1
@pool_empty_count = internal unnamed_addr global i32 0, align 4
@pool_empty_pages = internal unnamed_addr global ptr null, align 8
@.str.1.169 = private unnamed_addr constant [8 x i8] c"realloc\00", align 1
@pool_partial_pages = internal unnamed_addr global [17 x ptr] zeroinitializer, align 16
@.str.2.170 = private unnamed_addr constant [17 x i8] c"runtime error: '\00", align 1
@.str.4.172 = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@str = private unnamed_addr constant [51 x i8] c"runtime error: assoc.insert key is already present\00", align 1
@str.181 = private unnamed_addr constant [40 x i8] c"runtime error: assoc key is not present\00", align 1
@str.182 = private unnamed_addr constant [2 x i8] c"'\00", align 1
@str.183 = private unnamed_addr constant [10 x i8] c" elements\00", align 1
@str.184 = private unnamed_addr constant [52 x i8] c"' of a block the program allocator did not allocate\00", align 1

; Function Attrs: uwtable
define noundef i64 @main() local_unnamed_addr #0 {
entry:
  store ptr null, ptr @__bucle.src.6.values, align 8
  %0 = alloca i64, align 8
  %1 = alloca ptr, align 8
  %2 = alloca i64, align 8
  %3 = alloca ptr, align 8
  %4 = alloca i64, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i64, align 8
  store ptr null, ptr @__bucle.src.5.grown, align 8
  %7 = alloca i64, align 8
  %8 = alloca i64, align 8
  %9 = alloca i64, align 8
  %10 = alloca i64, align 8
  %11 = alloca i64, align 8
  %12 = alloca i64, align 8
  %13 = alloca i64, align 8
  %14 = alloca i64, align 8
  %15 = alloca i64, align 8
  %16 = alloca i64, align 8
  %17 = alloca i64, align 8
  %18 = alloca i64, align 8
  %19 = alloca i64, align 8
  %20 = alloca i64, align 8
  %21 = alloca i64, align 8
  %22 = alloca i64, align 8
  %23 = alloca i64, align 8
  %24 = alloca i64, align 8
  %25 = alloca i64, align 8
  %26 = alloca i64, align 8
  %27 = alloca i64, align 8
  %28 = alloca i64, align 8
  %29 = alloca i64, align 8
  %30 = alloca i64, align 8
  store ptr null, ptr @__bucle.src.5.clone, align 8
  %31 = alloca i64, align 8
  store ptr null, ptr @__bucle.src.7.literal, align 8
  %32 = alloca ptr, align 8
  %33 = alloca i64, align 8
  %34 = alloca ptr, align 8
  %35 = alloca i64, align 8
  store ptr null, ptr @__bucle.src.8.explicit, align 8
  %36 = alloca ptr, align 8
  %37 = alloca i64, align 8
  %38 = alloca ptr, align 8
  %39 = alloca i64, align 8
  %40 = tail call ptr @buchar_assoc_new(i64 8, i64 8, ptr null, ptr nonnull @buchar_elem_witness_string, ptr nonnull @__set_key_witness_int)
  store ptr %40, ptr @__bucle.src.6.values, align 8
  %41 = getelementptr inbounds nuw i8, ptr %40, i64 32
  %42 = load i64, ptr %41, align 8, !tbaa !42
  %43 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.127, i64 noundef %42) #31
  %putchar.i = tail call i32 @putchar(i32 10)
  %44 = tail call ptr @buchar_string_from_literal(ptr nonnull @.str.lit.29, i64 3)
  %45 = load ptr, ptr @__bucle.src.6.values, align 8
  store i64 1, ptr %0, align 8
  store ptr %44, ptr %1, align 8
  %46 = getelementptr inbounds nuw i8, ptr %45, i64 88
  %47 = load ptr, ptr %46, align 8, !tbaa !48
  %48 = call i64 %47(i64 noundef 0, ptr noundef nonnull %0, ptr noundef null) #31
  %49 = load ptr, ptr %46, align 8, !tbaa !48
  %50 = getelementptr inbounds nuw i8, ptr %45, i64 48
  %51 = load i64, ptr %50, align 8, !tbaa !49
  %52 = icmp eq i64 %51, 0
  br i1 %52, label %buchar_assoc_insert.exit, label %53

53:                                               ; preds = %entry
  %54 = add i64 %51, -1
  %55 = getelementptr inbounds nuw i8, ptr %45, i64 16
  %56 = getelementptr inbounds nuw i8, ptr %45, i64 8
  %57 = getelementptr inbounds nuw i8, ptr %45, i64 56
  br label %58

58:                                               ; preds = %76, %53
  %59 = phi i64 [ %48, %53 ], [ %77, %76 ]
  %60 = and i64 %59, %54
  %61 = load ptr, ptr %45, align 8, !tbaa !50
  %62 = getelementptr inbounds i8, ptr %61, i64 %60
  %63 = load i8, ptr %62, align 1, !tbaa !51
  switch i8 %63, label %76 [
    i8 0, label %buchar_assoc_insert.exit
    i8 1, label %64
  ]

64:                                               ; preds = %58
  %65 = load ptr, ptr %56, align 8, !tbaa !52
  %66 = getelementptr inbounds i64, ptr %65, i64 %60
  %67 = load i64, ptr %66, align 8, !tbaa !53
  %68 = icmp eq i64 %67, %48
  br i1 %68, label %69, label %76

69:                                               ; preds = %64
  %70 = load ptr, ptr %55, align 8, !tbaa !54
  %71 = load i64, ptr %57, align 8, !tbaa !55
  %72 = mul i64 %71, %60
  %73 = getelementptr inbounds i8, ptr %70, i64 %72
  %74 = call i64 %49(i64 noundef 1, ptr noundef %73, ptr noundef nonnull %0) #31
  %75 = icmp eq i64 %74, 0
  br i1 %75, label %76, label %78

76:                                               ; preds = %69, %64, %58
  %77 = add nuw i64 %60, 1
  br label %58, !llvm.loop !56

78:                                               ; preds = %69
  %79 = icmp sgt i64 %60, -1
  br i1 %79, label %80, label %buchar_assoc_insert.exit

80:                                               ; preds = %78
  call fastcc void @assoc_duplicate_error()
  unreachable

buchar_assoc_insert.exit:                         ; preds = %58, %entry, %78
  call fastcc void @assoc_insert_new(ptr noundef nonnull %45, ptr noundef nonnull %0, ptr noundef nonnull %1, i64 noundef %48, ptr noundef nonnull @.str.17.86, ptr noundef nonnull @.str.18.87)
  %hdr.i = getelementptr i8, ptr %44, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 4
  %rc1.i = add i64 %rc.i, -1
  store i64 %rc1.i, ptr %hdr.i, align 4
  %81 = icmp eq i64 %rc1.i, 0
  br i1 %81, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %buchar_assoc_insert.exit
  %tidp.i = getelementptr i8, ptr %44, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %82 = add i32 %tid.i, -1
  %83 = icmp ult i32 %82, 63
  br i1 %83, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %84 = icmp eq ptr %desc.i, null
  br i1 %84, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %85 = icmp eq ptr %dtor.i, null
  br i1 %85, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  call void %dtor.i(ptr nonnull %44)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  call void @bucle_pool_free(ptr %hdr.i)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %buchar_assoc_insert.exit, %skip_dtor.i
  %86 = load ptr, ptr @__bucle.src.6.values, align 8
  %87 = getelementptr inbounds nuw i8, ptr %86, i64 96
  %88 = load i64, ptr %87, align 8, !tbaa !60
  store i64 -1, ptr %87, align 8, !tbaa !60
  %89 = icmp sgt i64 %88, -1
  %90 = getelementptr inbounds nuw i8, ptr %86, i64 48
  %91 = load i64, ptr %90, align 8, !tbaa !49
  %92 = icmp slt i64 %88, %91
  %or.cond = select i1 %89, i1 %92, i1 false
  br i1 %or.cond, label %93, label %bucle_arc_release.exit._crit_edge

93:                                               ; preds = %bucle_arc_release.exit
  %94 = load ptr, ptr %86, align 8, !tbaa !50
  %95 = getelementptr inbounds nuw i8, ptr %94, i64 %88
  %96 = load i8, ptr %95, align 1, !tbaa !51
  %97 = icmp eq i8 %96, 1
  br i1 %97, label %98, label %.thread

98:                                               ; preds = %93
  %99 = getelementptr inbounds nuw i8, ptr %86, i64 16
  %100 = load ptr, ptr %99, align 8, !tbaa !54
  %101 = getelementptr inbounds nuw i8, ptr %86, i64 56
  %102 = load i64, ptr %101, align 8, !tbaa !55
  %103 = mul i64 %102, %88
  %104 = getelementptr inbounds i8, ptr %100, i64 %103
  %105 = load i64, ptr %104, align 4
  %.not = icmp eq i64 %105, 1
  br i1 %.not, label %buchar_assoc_value_addr.exit, label %.thread

bucle_arc_release.exit._crit_edge:                ; preds = %bucle_arc_release.exit
  %106 = icmp eq i64 %91, 0
  br i1 %106, label %.loopexit.i, label %.thread

.thread:                                          ; preds = %93, %98, %bucle_arc_release.exit._crit_edge
  %107 = add i64 %91, -1
  %108 = getelementptr inbounds nuw i8, ptr %86, i64 16
  %109 = getelementptr inbounds nuw i8, ptr %86, i64 8
  %110 = getelementptr inbounds nuw i8, ptr %86, i64 56
  %111 = load ptr, ptr %86, align 8, !tbaa !50
  br label %112

112:                                              ; preds = %128, %.thread
  %113 = phi i64 [ -5808592057526012372, %.thread ], [ %129, %128 ]
  %114 = and i64 %113, %107
  %115 = getelementptr inbounds i8, ptr %111, i64 %114
  %116 = load i8, ptr %115, align 1, !tbaa !51
  switch i8 %116, label %128 [
    i8 0, label %.loopexit.i
    i8 1, label %117
  ]

117:                                              ; preds = %112
  %118 = load ptr, ptr %109, align 8, !tbaa !52
  %119 = getelementptr inbounds i64, ptr %118, i64 %114
  %120 = load i64, ptr %119, align 8, !tbaa !53
  %121 = icmp eq i64 %120, -5808592057526012372
  br i1 %121, label %122, label %128

122:                                              ; preds = %117
  %123 = load ptr, ptr %108, align 8, !tbaa !54
  %124 = load i64, ptr %110, align 8, !tbaa !55
  %125 = mul i64 %124, %114
  %126 = getelementptr inbounds i8, ptr %123, i64 %125
  %127 = load i64, ptr %126, align 4
  %.not549.not.not.not = icmp eq i64 %127, 1
  br i1 %.not549.not.not.not, label %130, label %128

128:                                              ; preds = %122, %117, %112
  %129 = add nuw i64 %114, 1
  br label %112, !llvm.loop !61

130:                                              ; preds = %122
  %131 = icmp slt i64 %114, 0
  br i1 %131, label %.loopexit.i, label %buchar_assoc_value_addr.exit

.loopexit.i:                                      ; preds = %112, %130, %bucle_arc_release.exit._crit_edge
  call fastcc void @assoc_missing_error()
  unreachable

buchar_assoc_value_addr.exit:                     ; preds = %98, %130
  %132 = phi i64 [ %88, %98 ], [ %114, %130 ]
  %133 = getelementptr inbounds nuw i8, ptr %86, i64 24
  %134 = load ptr, ptr %133, align 8, !tbaa !62
  %135 = getelementptr inbounds nuw i8, ptr %86, i64 64
  %136 = load i64, ptr %135, align 8, !tbaa !63
  %137 = mul i64 %136, %132
  %138 = getelementptr inbounds i8, ptr %134, i64 %137
  %139 = load ptr, ptr %138, align 8
  %140 = getelementptr inbounds nuw i8, ptr %139, i64 16
  %141 = load ptr, ptr %140, align 8, !tbaa !64
  %142 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.172, ptr noundef %141) #31
  %putchar.i21 = call i32 @putchar(i32 10)
  %143 = call ptr @buchar_string_from_literal(ptr nonnull @.str.lit.44, i64 3)
  %144 = load ptr, ptr @__bucle.src.6.values, align 8
  store i64 1, ptr %2, align 8
  store ptr %143, ptr %3, align 8
  %145 = call i64 @buchar_assoc_put(ptr %144, ptr nonnull %2, ptr nonnull %3)
  %.not550 = icmp eq i64 %145, 0
  %146 = select i1 %.not550, ptr @.str.4, ptr @.str.3
  %147 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.172, ptr noundef nonnull %146) #31
  %putchar.i22 = call i32 @putchar(i32 10)
  %hdr.i23 = getelementptr i8, ptr %143, i64 -16
  %rc.i24 = load i64, ptr %hdr.i23, align 4
  %rc1.i25 = add i64 %rc.i24, -1
  store i64 %rc1.i25, ptr %hdr.i23, align 4
  %148 = icmp eq i64 %rc1.i25, 0
  br i1 %148, label %do_free.i26, label %bucle_arc_release.exit38

do_free.i26:                                      ; preds = %buchar_assoc_value_addr.exit
  %tidp.i27 = getelementptr i8, ptr %143, i64 -8
  %tid.i28 = load i32, ptr %tidp.i27, align 4
  %149 = add i32 %tid.i28, -1
  %150 = icmp ult i32 %149, 63
  br i1 %150, label %lookup_desc.i30, label %skip_dtor.i29

lookup_desc.i30:                                  ; preds = %do_free.i26
  %idx.i31 = zext nneg i32 %tid.i28 to i64
  %slot.i32 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i31
  %desc.i33 = load ptr, ptr %slot.i32, align 8
  %151 = icmp eq ptr %desc.i33, null
  br i1 %151, label %skip_dtor.i29, label %read_dtor.i34

read_dtor.i34:                                    ; preds = %lookup_desc.i30
  %dtorp.i35 = getelementptr inbounds nuw i8, ptr %desc.i33, i64 16
  %dtor.i36 = load ptr, ptr %dtorp.i35, align 8
  %152 = icmp eq ptr %dtor.i36, null
  br i1 %152, label %skip_dtor.i29, label %call_dtor.i37

call_dtor.i37:                                    ; preds = %read_dtor.i34
  call void %dtor.i36(ptr nonnull %143)
  br label %skip_dtor.i29

skip_dtor.i29:                                    ; preds = %call_dtor.i37, %read_dtor.i34, %lookup_desc.i30, %do_free.i26
  call void @bucle_pool_free(ptr %hdr.i23)
  br label %bucle_arc_release.exit38

bucle_arc_release.exit38:                         ; preds = %buchar_assoc_value_addr.exit, %skip_dtor.i29
  %153 = call ptr @buchar_string_from_literal(ptr nonnull @.str.lit.55, i64 3)
  %154 = load ptr, ptr @__bucle.src.6.values, align 8
  store i64 2, ptr %4, align 8
  store ptr %153, ptr %5, align 8
  %155 = call i64 @buchar_assoc_put(ptr %154, ptr nonnull %4, ptr nonnull %5)
  %.not551 = icmp eq i64 %155, 0
  %156 = select i1 %.not551, ptr @.str.4, ptr @.str.3
  %157 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.172, ptr noundef nonnull %156) #31
  %putchar.i39 = call i32 @putchar(i32 10)
  %hdr.i40 = getelementptr i8, ptr %153, i64 -16
  %rc.i41 = load i64, ptr %hdr.i40, align 4
  %rc1.i42 = add i64 %rc.i41, -1
  store i64 %rc1.i42, ptr %hdr.i40, align 4
  %158 = icmp eq i64 %rc1.i42, 0
  br i1 %158, label %do_free.i43, label %bucle_arc_release.exit55

do_free.i43:                                      ; preds = %bucle_arc_release.exit38
  %tidp.i44 = getelementptr i8, ptr %153, i64 -8
  %tid.i45 = load i32, ptr %tidp.i44, align 4
  %159 = add i32 %tid.i45, -1
  %160 = icmp ult i32 %159, 63
  br i1 %160, label %lookup_desc.i47, label %skip_dtor.i46

lookup_desc.i47:                                  ; preds = %do_free.i43
  %idx.i48 = zext nneg i32 %tid.i45 to i64
  %slot.i49 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i48
  %desc.i50 = load ptr, ptr %slot.i49, align 8
  %161 = icmp eq ptr %desc.i50, null
  br i1 %161, label %skip_dtor.i46, label %read_dtor.i51

read_dtor.i51:                                    ; preds = %lookup_desc.i47
  %dtorp.i52 = getelementptr inbounds nuw i8, ptr %desc.i50, i64 16
  %dtor.i53 = load ptr, ptr %dtorp.i52, align 8
  %162 = icmp eq ptr %dtor.i53, null
  br i1 %162, label %skip_dtor.i46, label %call_dtor.i54

call_dtor.i54:                                    ; preds = %read_dtor.i51
  call void %dtor.i53(ptr nonnull %153)
  br label %skip_dtor.i46

skip_dtor.i46:                                    ; preds = %call_dtor.i54, %read_dtor.i51, %lookup_desc.i47, %do_free.i43
  call void @bucle_pool_free(ptr %hdr.i40)
  br label %bucle_arc_release.exit55

bucle_arc_release.exit55:                         ; preds = %bucle_arc_release.exit38, %skip_dtor.i46
  %163 = call ptr @buchar_string_from_literal(ptr nonnull @.str.lit.64, i64 3)
  %164 = load ptr, ptr @__bucle.src.6.values, align 8
  %165 = getelementptr inbounds nuw i8, ptr %164, i64 96
  %166 = load i64, ptr %165, align 8, !tbaa !60
  store i64 -1, ptr %165, align 8, !tbaa !60
  %167 = icmp sgt i64 %166, -1
  %168 = getelementptr inbounds nuw i8, ptr %164, i64 48
  %169 = load i64, ptr %168, align 8, !tbaa !49
  %170 = icmp slt i64 %166, %169
  %or.cond1293 = select i1 %167, i1 %170, i1 false
  br i1 %or.cond1293, label %171, label %bucle_arc_release.exit55._crit_edge

171:                                              ; preds = %bucle_arc_release.exit55
  %172 = load ptr, ptr %164, align 8, !tbaa !50
  %173 = getelementptr inbounds nuw i8, ptr %172, i64 %166
  %174 = load i8, ptr %173, align 1, !tbaa !51
  %175 = icmp eq i8 %174, 1
  br i1 %175, label %176, label %.thread1184

176:                                              ; preds = %171
  %177 = getelementptr inbounds nuw i8, ptr %164, i64 16
  %178 = load ptr, ptr %177, align 8, !tbaa !54
  %179 = getelementptr inbounds nuw i8, ptr %164, i64 56
  %180 = load i64, ptr %179, align 8, !tbaa !55
  %181 = mul i64 %180, %166
  %182 = getelementptr inbounds i8, ptr %178, i64 %181
  %183 = load i64, ptr %182, align 4
  %.not552 = icmp eq i64 %183, 2
  br i1 %.not552, label %buchar_assoc_value_addr.exit58, label %.thread1184

bucle_arc_release.exit55._crit_edge:              ; preds = %bucle_arc_release.exit55
  %184 = icmp eq i64 %169, 0
  br i1 %184, label %.loopexit.i56, label %.thread1184

.thread1184:                                      ; preds = %171, %176, %bucle_arc_release.exit55._crit_edge
  %185 = add i64 %169, -1
  %186 = getelementptr inbounds nuw i8, ptr %164, i64 16
  %187 = getelementptr inbounds nuw i8, ptr %164, i64 8
  %188 = getelementptr inbounds nuw i8, ptr %164, i64 56
  %189 = load ptr, ptr %164, align 8, !tbaa !50
  br label %190

190:                                              ; preds = %206, %.thread1184
  %191 = phi i64 [ -5808588758991127739, %.thread1184 ], [ %207, %206 ]
  %192 = and i64 %191, %185
  %193 = getelementptr inbounds i8, ptr %189, i64 %192
  %194 = load i8, ptr %193, align 1, !tbaa !51
  switch i8 %194, label %206 [
    i8 0, label %.loopexit.i56
    i8 1, label %195
  ]

195:                                              ; preds = %190
  %196 = load ptr, ptr %187, align 8, !tbaa !52
  %197 = getelementptr inbounds i64, ptr %196, i64 %192
  %198 = load i64, ptr %197, align 8, !tbaa !53
  %199 = icmp eq i64 %198, -5808588758991127739
  br i1 %199, label %200, label %206

200:                                              ; preds = %195
  %201 = load ptr, ptr %186, align 8, !tbaa !54
  %202 = load i64, ptr %188, align 8, !tbaa !55
  %203 = mul i64 %202, %192
  %204 = getelementptr inbounds i8, ptr %201, i64 %203
  %205 = load i64, ptr %204, align 4
  %.not553.not.not.not = icmp eq i64 %205, 2
  br i1 %.not553.not.not.not, label %208, label %206

206:                                              ; preds = %200, %195, %190
  %207 = add nuw i64 %192, 1
  br label %190, !llvm.loop !61

208:                                              ; preds = %200
  %209 = icmp slt i64 %192, 0
  br i1 %209, label %.loopexit.i56, label %buchar_assoc_value_addr.exit58

.loopexit.i56:                                    ; preds = %190, %208, %bucle_arc_release.exit55._crit_edge
  call fastcc void @assoc_missing_error()
  unreachable

buchar_assoc_value_addr.exit58:                   ; preds = %176, %208
  %210 = phi i64 [ %166, %176 ], [ %192, %208 ]
  %211 = getelementptr inbounds nuw i8, ptr %164, i64 24
  %212 = load ptr, ptr %211, align 8, !tbaa !62
  %213 = getelementptr inbounds nuw i8, ptr %164, i64 64
  %214 = load i64, ptr %213, align 8, !tbaa !63
  %215 = mul i64 %214, %210
  %216 = getelementptr inbounds i8, ptr %212, i64 %215
  %hdr.i59 = getelementptr i8, ptr %163, i64 -16
  %rc.i60 = load i64, ptr %hdr.i59, align 4
  %217 = add i64 %rc.i60, 1
  store i64 %217, ptr %hdr.i59, align 4
  %218 = load ptr, ptr %216, align 8
  %219 = icmp eq ptr %218, null
  br i1 %219, label %bucle_arc_release.exit76, label %do_release.i

do_release.i:                                     ; preds = %buchar_assoc_value_addr.exit58
  %hdr.i61 = getelementptr i8, ptr %218, i64 -16
  %rc.i62 = load i64, ptr %hdr.i61, align 4
  %rc1.i63 = add i64 %rc.i62, -1
  store i64 %rc1.i63, ptr %hdr.i61, align 4
  %220 = icmp eq i64 %rc1.i63, 0
  br i1 %220, label %do_free.i64, label %bucle_arc_release.exit76

do_free.i64:                                      ; preds = %do_release.i
  %tidp.i65 = getelementptr i8, ptr %218, i64 -8
  %tid.i66 = load i32, ptr %tidp.i65, align 4
  %221 = add i32 %tid.i66, -1
  %222 = icmp ult i32 %221, 63
  br i1 %222, label %lookup_desc.i68, label %skip_dtor.i67

lookup_desc.i68:                                  ; preds = %do_free.i64
  %idx.i69 = zext nneg i32 %tid.i66 to i64
  %slot.i70 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i69
  %desc.i71 = load ptr, ptr %slot.i70, align 8
  %223 = icmp eq ptr %desc.i71, null
  br i1 %223, label %skip_dtor.i67, label %read_dtor.i72

read_dtor.i72:                                    ; preds = %lookup_desc.i68
  %dtorp.i73 = getelementptr inbounds nuw i8, ptr %desc.i71, i64 16
  %dtor.i74 = load ptr, ptr %dtorp.i73, align 8
  %224 = icmp eq ptr %dtor.i74, null
  br i1 %224, label %skip_dtor.i67, label %call_dtor.i75

call_dtor.i75:                                    ; preds = %read_dtor.i72
  call void %dtor.i74(ptr nonnull %218)
  br label %skip_dtor.i67

skip_dtor.i67:                                    ; preds = %call_dtor.i75, %read_dtor.i72, %lookup_desc.i68, %do_free.i64
  call void @bucle_pool_free(ptr %hdr.i61)
  br label %bucle_arc_release.exit76

bucle_arc_release.exit76:                         ; preds = %buchar_assoc_value_addr.exit58, %do_release.i, %skip_dtor.i67
  store ptr %163, ptr %216, align 8
  %rc.i79 = load i64, ptr %hdr.i59, align 4
  %rc1.i80 = add i64 %rc.i79, -1
  store i64 %rc1.i80, ptr %hdr.i59, align 4
  %225 = icmp eq i64 %rc1.i80, 0
  br i1 %225, label %do_free.i81, label %bucle_arc_release.exit93

do_free.i81:                                      ; preds = %bucle_arc_release.exit76
  %tidp.i82 = getelementptr i8, ptr %163, i64 -8
  %tid.i83 = load i32, ptr %tidp.i82, align 4
  %226 = add i32 %tid.i83, -1
  %227 = icmp ult i32 %226, 63
  br i1 %227, label %lookup_desc.i85, label %skip_dtor.i84

lookup_desc.i85:                                  ; preds = %do_free.i81
  %idx.i86 = zext nneg i32 %tid.i83 to i64
  %slot.i87 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i86
  %desc.i88 = load ptr, ptr %slot.i87, align 8
  %228 = icmp eq ptr %desc.i88, null
  br i1 %228, label %skip_dtor.i84, label %read_dtor.i89

read_dtor.i89:                                    ; preds = %lookup_desc.i85
  %dtorp.i90 = getelementptr inbounds nuw i8, ptr %desc.i88, i64 16
  %dtor.i91 = load ptr, ptr %dtorp.i90, align 8
  %229 = icmp eq ptr %dtor.i91, null
  br i1 %229, label %skip_dtor.i84, label %call_dtor.i92

call_dtor.i92:                                    ; preds = %read_dtor.i89
  call void %dtor.i91(ptr nonnull %163)
  br label %skip_dtor.i84

skip_dtor.i84:                                    ; preds = %call_dtor.i92, %read_dtor.i89, %lookup_desc.i85, %do_free.i81
  call void @bucle_pool_free(ptr %hdr.i59)
  br label %bucle_arc_release.exit93

bucle_arc_release.exit93:                         ; preds = %bucle_arc_release.exit76, %skip_dtor.i84
  %230 = load ptr, ptr @__bucle.src.6.values, align 8
  store i64 99, ptr %6, align 8
  call void @buchar_assoc_remove(ptr %230, ptr nonnull %6)
  %231 = load ptr, ptr @__bucle.src.6.values, align 8
  %232 = getelementptr inbounds nuw i8, ptr %231, i64 32
  %233 = load i64, ptr %232, align 8, !tbaa !42
  %234 = getelementptr inbounds nuw i8, ptr %231, i64 96
  %235 = load i64, ptr %234, align 8, !tbaa !60
  store i64 -1, ptr %234, align 8, !tbaa !60
  %236 = icmp sgt i64 %235, -1
  %237 = getelementptr inbounds nuw i8, ptr %231, i64 48
  %238 = load i64, ptr %237, align 8, !tbaa !49
  %239 = icmp slt i64 %235, %238
  %or.cond1294 = select i1 %236, i1 %239, i1 false
  br i1 %or.cond1294, label %240, label %bucle_arc_release.exit93._crit_edge

240:                                              ; preds = %bucle_arc_release.exit93
  %241 = load ptr, ptr %231, align 8, !tbaa !50
  %242 = getelementptr inbounds nuw i8, ptr %241, i64 %235
  %243 = load i8, ptr %242, align 1, !tbaa !51
  %244 = icmp eq i8 %243, 1
  br i1 %244, label %245, label %.thread1186

245:                                              ; preds = %240
  %246 = getelementptr inbounds nuw i8, ptr %231, i64 16
  %247 = load ptr, ptr %246, align 8, !tbaa !54
  %248 = getelementptr inbounds nuw i8, ptr %231, i64 56
  %249 = load i64, ptr %248, align 8, !tbaa !55
  %250 = mul i64 %249, %235
  %251 = getelementptr inbounds i8, ptr %247, i64 %250
  %252 = load i64, ptr %251, align 4
  %.not554 = icmp eq i64 %252, 1
  br i1 %.not554, label %279, label %.thread1186

bucle_arc_release.exit93._crit_edge:              ; preds = %bucle_arc_release.exit93
  %253 = icmp eq i64 %238, 0
  br i1 %253, label %.loopexit.i94, label %.thread1186

.thread1186:                                      ; preds = %240, %245, %bucle_arc_release.exit93._crit_edge
  %254 = add i64 %238, -1
  %255 = getelementptr inbounds nuw i8, ptr %231, i64 16
  %256 = getelementptr inbounds nuw i8, ptr %231, i64 8
  %257 = getelementptr inbounds nuw i8, ptr %231, i64 56
  %258 = load ptr, ptr %231, align 8, !tbaa !50
  br label %259

259:                                              ; preds = %275, %.thread1186
  %260 = phi i64 [ -5808592057526012372, %.thread1186 ], [ %276, %275 ]
  %261 = and i64 %260, %254
  %262 = getelementptr inbounds i8, ptr %258, i64 %261
  %263 = load i8, ptr %262, align 1, !tbaa !51
  switch i8 %263, label %275 [
    i8 0, label %.loopexit.i94
    i8 1, label %264
  ]

264:                                              ; preds = %259
  %265 = load ptr, ptr %256, align 8, !tbaa !52
  %266 = getelementptr inbounds i64, ptr %265, i64 %261
  %267 = load i64, ptr %266, align 8, !tbaa !53
  %268 = icmp eq i64 %267, -5808592057526012372
  br i1 %268, label %269, label %275

269:                                              ; preds = %264
  %270 = load ptr, ptr %255, align 8, !tbaa !54
  %271 = load i64, ptr %257, align 8, !tbaa !55
  %272 = mul i64 %271, %261
  %273 = getelementptr inbounds i8, ptr %270, i64 %272
  %274 = load i64, ptr %273, align 4
  %.not555.not.not.not = icmp eq i64 %274, 1
  br i1 %.not555.not.not.not, label %277, label %275

275:                                              ; preds = %269, %264, %259
  %276 = add nuw i64 %261, 1
  br label %259, !llvm.loop !61

277:                                              ; preds = %269
  %278 = icmp slt i64 %261, 0
  br i1 %278, label %.loopexit.i94, label %279

.loopexit.i94:                                    ; preds = %259, %277, %bucle_arc_release.exit93._crit_edge
  call fastcc void @assoc_missing_error()
  unreachable

279:                                              ; preds = %245, %277
  %280 = phi i64 [ %249, %245 ], [ %271, %277 ]
  %281 = phi ptr [ %247, %245 ], [ %270, %277 ]
  %282 = phi ptr [ %241, %245 ], [ %258, %277 ]
  %283 = phi i64 [ %235, %245 ], [ %261, %277 ]
  %284 = getelementptr inbounds nuw i8, ptr %231, i64 24
  %285 = load ptr, ptr %284, align 8, !tbaa !62
  %286 = getelementptr inbounds nuw i8, ptr %231, i64 64
  %287 = load i64, ptr %286, align 8, !tbaa !63
  %288 = mul i64 %287, %283
  %289 = getelementptr inbounds i8, ptr %285, i64 %288
  %290 = load ptr, ptr %289, align 8
  %291 = add i64 %238, -1
  %292 = getelementptr inbounds nuw i8, ptr %231, i64 8
  br label %293

293:                                              ; preds = %307, %279
  %294 = phi i64 [ -5808588758991127739, %279 ], [ %308, %307 ]
  %295 = and i64 %294, %291
  %296 = getelementptr inbounds i8, ptr %282, i64 %295
  %297 = load i8, ptr %296, align 1, !tbaa !51
  switch i8 %297, label %307 [
    i8 0, label %.loopexit.i97
    i8 1, label %298
  ]

298:                                              ; preds = %293
  %299 = load ptr, ptr %292, align 8, !tbaa !52
  %300 = getelementptr inbounds i64, ptr %299, i64 %295
  %301 = load i64, ptr %300, align 8, !tbaa !53
  %302 = icmp eq i64 %301, -5808588758991127739
  br i1 %302, label %303, label %307

303:                                              ; preds = %298
  %304 = mul i64 %280, %295
  %305 = getelementptr inbounds i8, ptr %281, i64 %304
  %306 = load i64, ptr %305, align 4
  %.not556.not.not.not = icmp eq i64 %306, 2
  br i1 %.not556.not.not.not, label %309, label %307

307:                                              ; preds = %303, %298, %293
  %308 = add nuw i64 %295, 1
  br label %293, !llvm.loop !61

309:                                              ; preds = %303
  %310 = icmp slt i64 %295, 0
  br i1 %310, label %.loopexit.i97, label %buchar_assoc_value_addr.exit99

.loopexit.i97:                                    ; preds = %293, %309
  call fastcc void @assoc_missing_error()
  unreachable

buchar_assoc_value_addr.exit99:                   ; preds = %309
  %311 = mul i64 %295, %287
  %312 = getelementptr inbounds i8, ptr %285, i64 %311
  %313 = load ptr, ptr %312, align 8
  br label %314

314:                                              ; preds = %327, %buchar_assoc_value_addr.exit99
  %315 = phi i64 [ -5808592057526012372, %buchar_assoc_value_addr.exit99 ], [ %328, %327 ]
  %316 = and i64 %315, %291
  %317 = getelementptr inbounds i8, ptr %282, i64 %316
  %318 = load i8, ptr %317, align 1, !tbaa !51
  switch i8 %318, label %327 [
    i8 0, label %.loopexit.i101
    i8 1, label %319
  ]

319:                                              ; preds = %314
  %320 = getelementptr inbounds i64, ptr %299, i64 %316
  %321 = load i64, ptr %320, align 8, !tbaa !53
  %322 = icmp eq i64 %321, -5808592057526012372
  br i1 %322, label %323, label %327

323:                                              ; preds = %319
  %324 = mul i64 %316, %280
  %325 = getelementptr inbounds i8, ptr %281, i64 %324
  %326 = load i64, ptr %325, align 4
  %.not557.not.not.not = icmp eq i64 %326, 1
  br i1 %.not557.not.not.not, label %.loopexit.i101, label %327

327:                                              ; preds = %323, %319, %314
  %328 = add nuw i64 %316, 1
  br label %314, !llvm.loop !66

.loopexit.i101:                                   ; preds = %314, %323
  %.ph577 = phi i64 [ %316, %323 ], [ -1, %314 ]
  store i64 %.ph577, ptr %234, align 8, !tbaa !60
  %329 = icmp eq i64 %280, 8
  br i1 %329, label %330, label %332

330:                                              ; preds = %.loopexit.i101
  %331 = getelementptr inbounds nuw i8, ptr %231, i64 104
  store i64 1, ptr %331, align 1
  br label %332

332:                                              ; preds = %330, %.loopexit.i101
  %333 = icmp sgt i64 %.ph577, -1
  br label %334

334:                                              ; preds = %347, %332
  %335 = phi i64 [ -5808583261432986684, %332 ], [ %348, %347 ]
  %336 = and i64 %335, %291
  %337 = getelementptr inbounds i8, ptr %282, i64 %336
  %338 = load i8, ptr %337, align 1, !tbaa !51
  switch i8 %338, label %347 [
    i8 0, label %.loopexit.i104
    i8 1, label %339
  ]

339:                                              ; preds = %334
  %340 = getelementptr inbounds i64, ptr %299, i64 %336
  %341 = load i64, ptr %340, align 8, !tbaa !53
  %342 = icmp eq i64 %341, -5808583261432986684
  br i1 %342, label %343, label %347

343:                                              ; preds = %339
  %344 = mul i64 %280, %336
  %345 = getelementptr inbounds i8, ptr %281, i64 %344
  %346 = load i64, ptr %345, align 4
  %.not558.not.not.not = icmp eq i64 %346, 9
  br i1 %.not558.not.not.not, label %.loopexit.i104, label %347

347:                                              ; preds = %343, %339, %334
  %348 = add nuw i64 %336, 1
  br label %334, !llvm.loop !66

.loopexit.i104:                                   ; preds = %334, %343
  %.ph = phi i64 [ %336, %343 ], [ -1, %334 ]
  store i64 %.ph, ptr %234, align 8, !tbaa !60
  br i1 %329, label %349, label %buchar_assoc_contains.exit105

349:                                              ; preds = %.loopexit.i104
  %350 = getelementptr inbounds nuw i8, ptr %231, i64 104
  store i64 9, ptr %350, align 1
  br label %buchar_assoc_contains.exit105

buchar_assoc_contains.exit105:                    ; preds = %.loopexit.i104, %349
  %351 = icmp sgt i64 %.ph, -1
  %352 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.127, i64 noundef %233) #31
  %putchar.i106 = call i32 @putchar(i32 32)
  %353 = getelementptr inbounds nuw i8, ptr %290, i64 16
  %354 = load ptr, ptr %353, align 8, !tbaa !64
  %355 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.172, ptr noundef %354) #31
  %putchar.i107 = call i32 @putchar(i32 32)
  %356 = getelementptr inbounds nuw i8, ptr %313, i64 16
  %357 = load ptr, ptr %356, align 8, !tbaa !64
  %358 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.172, ptr noundef %357) #31
  %putchar.i108 = call i32 @putchar(i32 32)
  %359 = select i1 %333, ptr @.str.3, ptr @.str.4
  %360 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.172, ptr noundef nonnull %359) #31
  %putchar.i109 = call i32 @putchar(i32 32)
  %361 = select i1 %351, ptr @.str.3, ptr @.str.4
  %362 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.172, ptr noundef nonnull %361) #31
  %putchar.i110 = call i32 @putchar(i32 10)
  %363 = call ptr @buchar_assoc_new(i64 8, i64 8, ptr null, ptr null, ptr nonnull @__set_key_witness_int)
  store ptr %363, ptr @__bucle.src.5.grown, align 8
  store i64 1, ptr %7, align 8
  store i64 10, ptr %8, align 8
  %364 = getelementptr inbounds nuw i8, ptr %363, i64 88
  %365 = load ptr, ptr %364, align 8, !tbaa !48
  %366 = call i64 %365(i64 noundef 0, ptr noundef nonnull %7, ptr noundef null) #31
  %367 = load ptr, ptr %364, align 8, !tbaa !48
  %368 = getelementptr inbounds nuw i8, ptr %363, i64 48
  %369 = load i64, ptr %368, align 8, !tbaa !49
  %370 = icmp eq i64 %369, 0
  br i1 %370, label %buchar_assoc_insert.exit113, label %371

371:                                              ; preds = %buchar_assoc_contains.exit105
  %372 = add i64 %369, -1
  %373 = getelementptr inbounds nuw i8, ptr %363, i64 16
  %374 = getelementptr inbounds nuw i8, ptr %363, i64 8
  %375 = getelementptr inbounds nuw i8, ptr %363, i64 56
  br label %376

376:                                              ; preds = %394, %371
  %377 = phi i64 [ %366, %371 ], [ %395, %394 ]
  %378 = and i64 %377, %372
  %379 = load ptr, ptr %363, align 8, !tbaa !50
  %380 = getelementptr inbounds i8, ptr %379, i64 %378
  %381 = load i8, ptr %380, align 1, !tbaa !51
  switch i8 %381, label %394 [
    i8 0, label %buchar_assoc_insert.exit113
    i8 1, label %382
  ]

382:                                              ; preds = %376
  %383 = load ptr, ptr %374, align 8, !tbaa !52
  %384 = getelementptr inbounds i64, ptr %383, i64 %378
  %385 = load i64, ptr %384, align 8, !tbaa !53
  %386 = icmp eq i64 %385, %366
  br i1 %386, label %387, label %394

387:                                              ; preds = %382
  %388 = load ptr, ptr %373, align 8, !tbaa !54
  %389 = load i64, ptr %375, align 8, !tbaa !55
  %390 = mul i64 %389, %378
  %391 = getelementptr inbounds i8, ptr %388, i64 %390
  %392 = call i64 %367(i64 noundef 1, ptr noundef %391, ptr noundef nonnull %7) #31
  %393 = icmp eq i64 %392, 0
  br i1 %393, label %394, label %396

394:                                              ; preds = %387, %382, %376
  %395 = add nuw i64 %378, 1
  br label %376, !llvm.loop !56

396:                                              ; preds = %387
  %397 = icmp sgt i64 %378, -1
  br i1 %397, label %398, label %buchar_assoc_insert.exit113

398:                                              ; preds = %396
  call fastcc void @assoc_duplicate_error()
  unreachable

buchar_assoc_insert.exit113:                      ; preds = %376, %buchar_assoc_contains.exit105, %396
  call fastcc void @assoc_insert_new(ptr noundef nonnull %363, ptr noundef nonnull %7, ptr noundef nonnull %8, i64 noundef %366, ptr noundef nonnull @.str.17.86, ptr noundef nonnull @.str.18.87)
  %399 = load ptr, ptr @__bucle.src.5.grown, align 8
  store i64 2, ptr %9, align 8
  store i64 20, ptr %10, align 8
  %400 = getelementptr inbounds nuw i8, ptr %399, i64 88
  %401 = load ptr, ptr %400, align 8, !tbaa !48
  %402 = call i64 %401(i64 noundef 0, ptr noundef nonnull %9, ptr noundef null) #31
  %403 = load ptr, ptr %400, align 8, !tbaa !48
  %404 = getelementptr inbounds nuw i8, ptr %399, i64 48
  %405 = load i64, ptr %404, align 8, !tbaa !49
  %406 = icmp eq i64 %405, 0
  br i1 %406, label %buchar_assoc_insert.exit116, label %407

407:                                              ; preds = %buchar_assoc_insert.exit113
  %408 = add i64 %405, -1
  %409 = getelementptr inbounds nuw i8, ptr %399, i64 16
  %410 = getelementptr inbounds nuw i8, ptr %399, i64 8
  %411 = getelementptr inbounds nuw i8, ptr %399, i64 56
  br label %412

412:                                              ; preds = %430, %407
  %413 = phi i64 [ %402, %407 ], [ %431, %430 ]
  %414 = and i64 %413, %408
  %415 = load ptr, ptr %399, align 8, !tbaa !50
  %416 = getelementptr inbounds i8, ptr %415, i64 %414
  %417 = load i8, ptr %416, align 1, !tbaa !51
  switch i8 %417, label %430 [
    i8 0, label %buchar_assoc_insert.exit116
    i8 1, label %418
  ]

418:                                              ; preds = %412
  %419 = load ptr, ptr %410, align 8, !tbaa !52
  %420 = getelementptr inbounds i64, ptr %419, i64 %414
  %421 = load i64, ptr %420, align 8, !tbaa !53
  %422 = icmp eq i64 %421, %402
  br i1 %422, label %423, label %430

423:                                              ; preds = %418
  %424 = load ptr, ptr %409, align 8, !tbaa !54
  %425 = load i64, ptr %411, align 8, !tbaa !55
  %426 = mul i64 %425, %414
  %427 = getelementptr inbounds i8, ptr %424, i64 %426
  %428 = call i64 %403(i64 noundef 1, ptr noundef %427, ptr noundef nonnull %9) #31
  %429 = icmp eq i64 %428, 0
  br i1 %429, label %430, label %432

430:                                              ; preds = %423, %418, %412
  %431 = add nuw i64 %414, 1
  br label %412, !llvm.loop !56

432:                                              ; preds = %423
  %433 = icmp sgt i64 %414, -1
  br i1 %433, label %434, label %buchar_assoc_insert.exit116

434:                                              ; preds = %432
  call fastcc void @assoc_duplicate_error()
  unreachable

buchar_assoc_insert.exit116:                      ; preds = %412, %buchar_assoc_insert.exit113, %432
  call fastcc void @assoc_insert_new(ptr noundef nonnull %399, ptr noundef nonnull %9, ptr noundef nonnull %10, i64 noundef %402, ptr noundef nonnull @.str.17.86, ptr noundef nonnull @.str.18.87)
  %435 = load ptr, ptr @__bucle.src.5.grown, align 8
  store i64 3, ptr %11, align 8
  store i64 30, ptr %12, align 8
  %436 = getelementptr inbounds nuw i8, ptr %435, i64 88
  %437 = load ptr, ptr %436, align 8, !tbaa !48
  %438 = call i64 %437(i64 noundef 0, ptr noundef nonnull %11, ptr noundef null) #31
  %439 = load ptr, ptr %436, align 8, !tbaa !48
  %440 = getelementptr inbounds nuw i8, ptr %435, i64 48
  %441 = load i64, ptr %440, align 8, !tbaa !49
  %442 = icmp eq i64 %441, 0
  br i1 %442, label %buchar_assoc_insert.exit119, label %443

443:                                              ; preds = %buchar_assoc_insert.exit116
  %444 = add i64 %441, -1
  %445 = getelementptr inbounds nuw i8, ptr %435, i64 16
  %446 = getelementptr inbounds nuw i8, ptr %435, i64 8
  %447 = getelementptr inbounds nuw i8, ptr %435, i64 56
  br label %448

448:                                              ; preds = %466, %443
  %449 = phi i64 [ %438, %443 ], [ %467, %466 ]
  %450 = and i64 %449, %444
  %451 = load ptr, ptr %435, align 8, !tbaa !50
  %452 = getelementptr inbounds i8, ptr %451, i64 %450
  %453 = load i8, ptr %452, align 1, !tbaa !51
  switch i8 %453, label %466 [
    i8 0, label %buchar_assoc_insert.exit119
    i8 1, label %454
  ]

454:                                              ; preds = %448
  %455 = load ptr, ptr %446, align 8, !tbaa !52
  %456 = getelementptr inbounds i64, ptr %455, i64 %450
  %457 = load i64, ptr %456, align 8, !tbaa !53
  %458 = icmp eq i64 %457, %438
  br i1 %458, label %459, label %466

459:                                              ; preds = %454
  %460 = load ptr, ptr %445, align 8, !tbaa !54
  %461 = load i64, ptr %447, align 8, !tbaa !55
  %462 = mul i64 %461, %450
  %463 = getelementptr inbounds i8, ptr %460, i64 %462
  %464 = call i64 %439(i64 noundef 1, ptr noundef %463, ptr noundef nonnull %11) #31
  %465 = icmp eq i64 %464, 0
  br i1 %465, label %466, label %468

466:                                              ; preds = %459, %454, %448
  %467 = add nuw i64 %450, 1
  br label %448, !llvm.loop !56

468:                                              ; preds = %459
  %469 = icmp sgt i64 %450, -1
  br i1 %469, label %470, label %buchar_assoc_insert.exit119

470:                                              ; preds = %468
  call fastcc void @assoc_duplicate_error()
  unreachable

buchar_assoc_insert.exit119:                      ; preds = %448, %buchar_assoc_insert.exit116, %468
  call fastcc void @assoc_insert_new(ptr noundef nonnull %435, ptr noundef nonnull %11, ptr noundef nonnull %12, i64 noundef %438, ptr noundef nonnull @.str.17.86, ptr noundef nonnull @.str.18.87)
  %471 = load ptr, ptr @__bucle.src.5.grown, align 8
  store i64 4, ptr %13, align 8
  store i64 40, ptr %14, align 8
  %472 = getelementptr inbounds nuw i8, ptr %471, i64 88
  %473 = load ptr, ptr %472, align 8, !tbaa !48
  %474 = call i64 %473(i64 noundef 0, ptr noundef nonnull %13, ptr noundef null) #31
  %475 = load ptr, ptr %472, align 8, !tbaa !48
  %476 = getelementptr inbounds nuw i8, ptr %471, i64 48
  %477 = load i64, ptr %476, align 8, !tbaa !49
  %478 = icmp eq i64 %477, 0
  br i1 %478, label %buchar_assoc_insert.exit122, label %479

479:                                              ; preds = %buchar_assoc_insert.exit119
  %480 = add i64 %477, -1
  %481 = getelementptr inbounds nuw i8, ptr %471, i64 16
  %482 = getelementptr inbounds nuw i8, ptr %471, i64 8
  %483 = getelementptr inbounds nuw i8, ptr %471, i64 56
  br label %484

484:                                              ; preds = %502, %479
  %485 = phi i64 [ %474, %479 ], [ %503, %502 ]
  %486 = and i64 %485, %480
  %487 = load ptr, ptr %471, align 8, !tbaa !50
  %488 = getelementptr inbounds i8, ptr %487, i64 %486
  %489 = load i8, ptr %488, align 1, !tbaa !51
  switch i8 %489, label %502 [
    i8 0, label %buchar_assoc_insert.exit122
    i8 1, label %490
  ]

490:                                              ; preds = %484
  %491 = load ptr, ptr %482, align 8, !tbaa !52
  %492 = getelementptr inbounds i64, ptr %491, i64 %486
  %493 = load i64, ptr %492, align 8, !tbaa !53
  %494 = icmp eq i64 %493, %474
  br i1 %494, label %495, label %502

495:                                              ; preds = %490
  %496 = load ptr, ptr %481, align 8, !tbaa !54
  %497 = load i64, ptr %483, align 8, !tbaa !55
  %498 = mul i64 %497, %486
  %499 = getelementptr inbounds i8, ptr %496, i64 %498
  %500 = call i64 %475(i64 noundef 1, ptr noundef %499, ptr noundef nonnull %13) #31
  %501 = icmp eq i64 %500, 0
  br i1 %501, label %502, label %504

502:                                              ; preds = %495, %490, %484
  %503 = add nuw i64 %486, 1
  br label %484, !llvm.loop !56

504:                                              ; preds = %495
  %505 = icmp sgt i64 %486, -1
  br i1 %505, label %506, label %buchar_assoc_insert.exit122

506:                                              ; preds = %504
  call fastcc void @assoc_duplicate_error()
  unreachable

buchar_assoc_insert.exit122:                      ; preds = %484, %buchar_assoc_insert.exit119, %504
  call fastcc void @assoc_insert_new(ptr noundef nonnull %471, ptr noundef nonnull %13, ptr noundef nonnull %14, i64 noundef %474, ptr noundef nonnull @.str.17.86, ptr noundef nonnull @.str.18.87)
  %507 = load ptr, ptr @__bucle.src.5.grown, align 8
  store i64 5, ptr %15, align 8
  store i64 50, ptr %16, align 8
  %508 = getelementptr inbounds nuw i8, ptr %507, i64 88
  %509 = load ptr, ptr %508, align 8, !tbaa !48
  %510 = call i64 %509(i64 noundef 0, ptr noundef nonnull %15, ptr noundef null) #31
  %511 = load ptr, ptr %508, align 8, !tbaa !48
  %512 = getelementptr inbounds nuw i8, ptr %507, i64 48
  %513 = load i64, ptr %512, align 8, !tbaa !49
  %514 = icmp eq i64 %513, 0
  br i1 %514, label %buchar_assoc_insert.exit125, label %515

515:                                              ; preds = %buchar_assoc_insert.exit122
  %516 = add i64 %513, -1
  %517 = getelementptr inbounds nuw i8, ptr %507, i64 16
  %518 = getelementptr inbounds nuw i8, ptr %507, i64 8
  %519 = getelementptr inbounds nuw i8, ptr %507, i64 56
  br label %520

520:                                              ; preds = %538, %515
  %521 = phi i64 [ %510, %515 ], [ %539, %538 ]
  %522 = and i64 %521, %516
  %523 = load ptr, ptr %507, align 8, !tbaa !50
  %524 = getelementptr inbounds i8, ptr %523, i64 %522
  %525 = load i8, ptr %524, align 1, !tbaa !51
  switch i8 %525, label %538 [
    i8 0, label %buchar_assoc_insert.exit125
    i8 1, label %526
  ]

526:                                              ; preds = %520
  %527 = load ptr, ptr %518, align 8, !tbaa !52
  %528 = getelementptr inbounds i64, ptr %527, i64 %522
  %529 = load i64, ptr %528, align 8, !tbaa !53
  %530 = icmp eq i64 %529, %510
  br i1 %530, label %531, label %538

531:                                              ; preds = %526
  %532 = load ptr, ptr %517, align 8, !tbaa !54
  %533 = load i64, ptr %519, align 8, !tbaa !55
  %534 = mul i64 %533, %522
  %535 = getelementptr inbounds i8, ptr %532, i64 %534
  %536 = call i64 %511(i64 noundef 1, ptr noundef %535, ptr noundef nonnull %15) #31
  %537 = icmp eq i64 %536, 0
  br i1 %537, label %538, label %540

538:                                              ; preds = %531, %526, %520
  %539 = add nuw i64 %522, 1
  br label %520, !llvm.loop !56

540:                                              ; preds = %531
  %541 = icmp sgt i64 %522, -1
  br i1 %541, label %542, label %buchar_assoc_insert.exit125

542:                                              ; preds = %540
  call fastcc void @assoc_duplicate_error()
  unreachable

buchar_assoc_insert.exit125:                      ; preds = %520, %buchar_assoc_insert.exit122, %540
  call fastcc void @assoc_insert_new(ptr noundef nonnull %507, ptr noundef nonnull %15, ptr noundef nonnull %16, i64 noundef %510, ptr noundef nonnull @.str.17.86, ptr noundef nonnull @.str.18.87)
  %543 = load ptr, ptr @__bucle.src.5.grown, align 8
  store i64 6, ptr %17, align 8
  store i64 60, ptr %18, align 8
  %544 = getelementptr inbounds nuw i8, ptr %543, i64 88
  %545 = load ptr, ptr %544, align 8, !tbaa !48
  %546 = call i64 %545(i64 noundef 0, ptr noundef nonnull %17, ptr noundef null) #31
  %547 = load ptr, ptr %544, align 8, !tbaa !48
  %548 = getelementptr inbounds nuw i8, ptr %543, i64 48
  %549 = load i64, ptr %548, align 8, !tbaa !49
  %550 = icmp eq i64 %549, 0
  br i1 %550, label %buchar_assoc_insert.exit128, label %551

551:                                              ; preds = %buchar_assoc_insert.exit125
  %552 = add i64 %549, -1
  %553 = getelementptr inbounds nuw i8, ptr %543, i64 16
  %554 = getelementptr inbounds nuw i8, ptr %543, i64 8
  %555 = getelementptr inbounds nuw i8, ptr %543, i64 56
  br label %556

556:                                              ; preds = %574, %551
  %557 = phi i64 [ %546, %551 ], [ %575, %574 ]
  %558 = and i64 %557, %552
  %559 = load ptr, ptr %543, align 8, !tbaa !50
  %560 = getelementptr inbounds i8, ptr %559, i64 %558
  %561 = load i8, ptr %560, align 1, !tbaa !51
  switch i8 %561, label %574 [
    i8 0, label %buchar_assoc_insert.exit128
    i8 1, label %562
  ]

562:                                              ; preds = %556
  %563 = load ptr, ptr %554, align 8, !tbaa !52
  %564 = getelementptr inbounds i64, ptr %563, i64 %558
  %565 = load i64, ptr %564, align 8, !tbaa !53
  %566 = icmp eq i64 %565, %546
  br i1 %566, label %567, label %574

567:                                              ; preds = %562
  %568 = load ptr, ptr %553, align 8, !tbaa !54
  %569 = load i64, ptr %555, align 8, !tbaa !55
  %570 = mul i64 %569, %558
  %571 = getelementptr inbounds i8, ptr %568, i64 %570
  %572 = call i64 %547(i64 noundef 1, ptr noundef %571, ptr noundef nonnull %17) #31
  %573 = icmp eq i64 %572, 0
  br i1 %573, label %574, label %576

574:                                              ; preds = %567, %562, %556
  %575 = add nuw i64 %558, 1
  br label %556, !llvm.loop !56

576:                                              ; preds = %567
  %577 = icmp sgt i64 %558, -1
  br i1 %577, label %578, label %buchar_assoc_insert.exit128

578:                                              ; preds = %576
  call fastcc void @assoc_duplicate_error()
  unreachable

buchar_assoc_insert.exit128:                      ; preds = %556, %buchar_assoc_insert.exit125, %576
  call fastcc void @assoc_insert_new(ptr noundef nonnull %543, ptr noundef nonnull %17, ptr noundef nonnull %18, i64 noundef %546, ptr noundef nonnull @.str.17.86, ptr noundef nonnull @.str.18.87)
  %579 = load ptr, ptr @__bucle.src.5.grown, align 8
  store i64 7, ptr %19, align 8
  store i64 70, ptr %20, align 8
  %580 = getelementptr inbounds nuw i8, ptr %579, i64 88
  %581 = load ptr, ptr %580, align 8, !tbaa !48
  %582 = call i64 %581(i64 noundef 0, ptr noundef nonnull %19, ptr noundef null) #31
  %583 = load ptr, ptr %580, align 8, !tbaa !48
  %584 = getelementptr inbounds nuw i8, ptr %579, i64 48
  %585 = load i64, ptr %584, align 8, !tbaa !49
  %586 = icmp eq i64 %585, 0
  br i1 %586, label %buchar_assoc_insert.exit131, label %587

587:                                              ; preds = %buchar_assoc_insert.exit128
  %588 = add i64 %585, -1
  %589 = getelementptr inbounds nuw i8, ptr %579, i64 16
  %590 = getelementptr inbounds nuw i8, ptr %579, i64 8
  %591 = getelementptr inbounds nuw i8, ptr %579, i64 56
  br label %592

592:                                              ; preds = %610, %587
  %593 = phi i64 [ %582, %587 ], [ %611, %610 ]
  %594 = and i64 %593, %588
  %595 = load ptr, ptr %579, align 8, !tbaa !50
  %596 = getelementptr inbounds i8, ptr %595, i64 %594
  %597 = load i8, ptr %596, align 1, !tbaa !51
  switch i8 %597, label %610 [
    i8 0, label %buchar_assoc_insert.exit131
    i8 1, label %598
  ]

598:                                              ; preds = %592
  %599 = load ptr, ptr %590, align 8, !tbaa !52
  %600 = getelementptr inbounds i64, ptr %599, i64 %594
  %601 = load i64, ptr %600, align 8, !tbaa !53
  %602 = icmp eq i64 %601, %582
  br i1 %602, label %603, label %610

603:                                              ; preds = %598
  %604 = load ptr, ptr %589, align 8, !tbaa !54
  %605 = load i64, ptr %591, align 8, !tbaa !55
  %606 = mul i64 %605, %594
  %607 = getelementptr inbounds i8, ptr %604, i64 %606
  %608 = call i64 %583(i64 noundef 1, ptr noundef %607, ptr noundef nonnull %19) #31
  %609 = icmp eq i64 %608, 0
  br i1 %609, label %610, label %612

610:                                              ; preds = %603, %598, %592
  %611 = add nuw i64 %594, 1
  br label %592, !llvm.loop !56

612:                                              ; preds = %603
  %613 = icmp sgt i64 %594, -1
  br i1 %613, label %614, label %buchar_assoc_insert.exit131

614:                                              ; preds = %612
  call fastcc void @assoc_duplicate_error()
  unreachable

buchar_assoc_insert.exit131:                      ; preds = %592, %buchar_assoc_insert.exit128, %612
  call fastcc void @assoc_insert_new(ptr noundef nonnull %579, ptr noundef nonnull %19, ptr noundef nonnull %20, i64 noundef %582, ptr noundef nonnull @.str.17.86, ptr noundef nonnull @.str.18.87)
  %615 = load ptr, ptr @__bucle.src.5.grown, align 8
  store i64 8, ptr %21, align 8
  store i64 80, ptr %22, align 8
  %616 = getelementptr inbounds nuw i8, ptr %615, i64 88
  %617 = load ptr, ptr %616, align 8, !tbaa !48
  %618 = call i64 %617(i64 noundef 0, ptr noundef nonnull %21, ptr noundef null) #31
  %619 = load ptr, ptr %616, align 8, !tbaa !48
  %620 = getelementptr inbounds nuw i8, ptr %615, i64 48
  %621 = load i64, ptr %620, align 8, !tbaa !49
  %622 = icmp eq i64 %621, 0
  br i1 %622, label %buchar_assoc_insert.exit134, label %623

623:                                              ; preds = %buchar_assoc_insert.exit131
  %624 = add i64 %621, -1
  %625 = getelementptr inbounds nuw i8, ptr %615, i64 16
  %626 = getelementptr inbounds nuw i8, ptr %615, i64 8
  %627 = getelementptr inbounds nuw i8, ptr %615, i64 56
  br label %628

628:                                              ; preds = %646, %623
  %629 = phi i64 [ %618, %623 ], [ %647, %646 ]
  %630 = and i64 %629, %624
  %631 = load ptr, ptr %615, align 8, !tbaa !50
  %632 = getelementptr inbounds i8, ptr %631, i64 %630
  %633 = load i8, ptr %632, align 1, !tbaa !51
  switch i8 %633, label %646 [
    i8 0, label %buchar_assoc_insert.exit134
    i8 1, label %634
  ]

634:                                              ; preds = %628
  %635 = load ptr, ptr %626, align 8, !tbaa !52
  %636 = getelementptr inbounds i64, ptr %635, i64 %630
  %637 = load i64, ptr %636, align 8, !tbaa !53
  %638 = icmp eq i64 %637, %618
  br i1 %638, label %639, label %646

639:                                              ; preds = %634
  %640 = load ptr, ptr %625, align 8, !tbaa !54
  %641 = load i64, ptr %627, align 8, !tbaa !55
  %642 = mul i64 %641, %630
  %643 = getelementptr inbounds i8, ptr %640, i64 %642
  %644 = call i64 %619(i64 noundef 1, ptr noundef %643, ptr noundef nonnull %21) #31
  %645 = icmp eq i64 %644, 0
  br i1 %645, label %646, label %648

646:                                              ; preds = %639, %634, %628
  %647 = add nuw i64 %630, 1
  br label %628, !llvm.loop !56

648:                                              ; preds = %639
  %649 = icmp sgt i64 %630, -1
  br i1 %649, label %650, label %buchar_assoc_insert.exit134

650:                                              ; preds = %648
  call fastcc void @assoc_duplicate_error()
  unreachable

buchar_assoc_insert.exit134:                      ; preds = %628, %buchar_assoc_insert.exit131, %648
  call fastcc void @assoc_insert_new(ptr noundef nonnull %615, ptr noundef nonnull %21, ptr noundef nonnull %22, i64 noundef %618, ptr noundef nonnull @.str.17.86, ptr noundef nonnull @.str.18.87)
  %651 = load ptr, ptr @__bucle.src.5.grown, align 8
  store i64 9, ptr %23, align 8
  store i64 90, ptr %24, align 8
  %652 = getelementptr inbounds nuw i8, ptr %651, i64 88
  %653 = load ptr, ptr %652, align 8, !tbaa !48
  %654 = call i64 %653(i64 noundef 0, ptr noundef nonnull %23, ptr noundef null) #31
  %655 = load ptr, ptr %652, align 8, !tbaa !48
  %656 = getelementptr inbounds nuw i8, ptr %651, i64 48
  %657 = load i64, ptr %656, align 8, !tbaa !49
  %658 = icmp eq i64 %657, 0
  br i1 %658, label %buchar_assoc_insert.exit137, label %659

659:                                              ; preds = %buchar_assoc_insert.exit134
  %660 = add i64 %657, -1
  %661 = getelementptr inbounds nuw i8, ptr %651, i64 16
  %662 = getelementptr inbounds nuw i8, ptr %651, i64 8
  %663 = getelementptr inbounds nuw i8, ptr %651, i64 56
  br label %664

664:                                              ; preds = %682, %659
  %665 = phi i64 [ %654, %659 ], [ %683, %682 ]
  %666 = and i64 %665, %660
  %667 = load ptr, ptr %651, align 8, !tbaa !50
  %668 = getelementptr inbounds i8, ptr %667, i64 %666
  %669 = load i8, ptr %668, align 1, !tbaa !51
  switch i8 %669, label %682 [
    i8 0, label %buchar_assoc_insert.exit137
    i8 1, label %670
  ]

670:                                              ; preds = %664
  %671 = load ptr, ptr %662, align 8, !tbaa !52
  %672 = getelementptr inbounds i64, ptr %671, i64 %666
  %673 = load i64, ptr %672, align 8, !tbaa !53
  %674 = icmp eq i64 %673, %654
  br i1 %674, label %675, label %682

675:                                              ; preds = %670
  %676 = load ptr, ptr %661, align 8, !tbaa !54
  %677 = load i64, ptr %663, align 8, !tbaa !55
  %678 = mul i64 %677, %666
  %679 = getelementptr inbounds i8, ptr %676, i64 %678
  %680 = call i64 %655(i64 noundef 1, ptr noundef %679, ptr noundef nonnull %23) #31
  %681 = icmp eq i64 %680, 0
  br i1 %681, label %682, label %684

682:                                              ; preds = %675, %670, %664
  %683 = add nuw i64 %666, 1
  br label %664, !llvm.loop !56

684:                                              ; preds = %675
  %685 = icmp sgt i64 %666, -1
  br i1 %685, label %686, label %buchar_assoc_insert.exit137

686:                                              ; preds = %684
  call fastcc void @assoc_duplicate_error()
  unreachable

buchar_assoc_insert.exit137:                      ; preds = %664, %buchar_assoc_insert.exit134, %684
  call fastcc void @assoc_insert_new(ptr noundef nonnull %651, ptr noundef nonnull %23, ptr noundef nonnull %24, i64 noundef %654, ptr noundef nonnull @.str.17.86, ptr noundef nonnull @.str.18.87)
  %687 = load ptr, ptr @__bucle.src.5.grown, align 8
  store i64 10, ptr %25, align 8
  store i64 100, ptr %26, align 8
  %688 = getelementptr inbounds nuw i8, ptr %687, i64 88
  %689 = load ptr, ptr %688, align 8, !tbaa !48
  %690 = call i64 %689(i64 noundef 0, ptr noundef nonnull %25, ptr noundef null) #31
  %691 = load ptr, ptr %688, align 8, !tbaa !48
  %692 = getelementptr inbounds nuw i8, ptr %687, i64 48
  %693 = load i64, ptr %692, align 8, !tbaa !49
  %694 = icmp eq i64 %693, 0
  br i1 %694, label %buchar_assoc_insert.exit140, label %695

695:                                              ; preds = %buchar_assoc_insert.exit137
  %696 = add i64 %693, -1
  %697 = getelementptr inbounds nuw i8, ptr %687, i64 16
  %698 = getelementptr inbounds nuw i8, ptr %687, i64 8
  %699 = getelementptr inbounds nuw i8, ptr %687, i64 56
  br label %700

700:                                              ; preds = %718, %695
  %701 = phi i64 [ %690, %695 ], [ %719, %718 ]
  %702 = and i64 %701, %696
  %703 = load ptr, ptr %687, align 8, !tbaa !50
  %704 = getelementptr inbounds i8, ptr %703, i64 %702
  %705 = load i8, ptr %704, align 1, !tbaa !51
  switch i8 %705, label %718 [
    i8 0, label %buchar_assoc_insert.exit140
    i8 1, label %706
  ]

706:                                              ; preds = %700
  %707 = load ptr, ptr %698, align 8, !tbaa !52
  %708 = getelementptr inbounds i64, ptr %707, i64 %702
  %709 = load i64, ptr %708, align 8, !tbaa !53
  %710 = icmp eq i64 %709, %690
  br i1 %710, label %711, label %718

711:                                              ; preds = %706
  %712 = load ptr, ptr %697, align 8, !tbaa !54
  %713 = load i64, ptr %699, align 8, !tbaa !55
  %714 = mul i64 %713, %702
  %715 = getelementptr inbounds i8, ptr %712, i64 %714
  %716 = call i64 %691(i64 noundef 1, ptr noundef %715, ptr noundef nonnull %25) #31
  %717 = icmp eq i64 %716, 0
  br i1 %717, label %718, label %720

718:                                              ; preds = %711, %706, %700
  %719 = add nuw i64 %702, 1
  br label %700, !llvm.loop !56

720:                                              ; preds = %711
  %721 = icmp sgt i64 %702, -1
  br i1 %721, label %722, label %buchar_assoc_insert.exit140

722:                                              ; preds = %720
  call fastcc void @assoc_duplicate_error()
  unreachable

buchar_assoc_insert.exit140:                      ; preds = %700, %buchar_assoc_insert.exit137, %720
  call fastcc void @assoc_insert_new(ptr noundef nonnull %687, ptr noundef nonnull %25, ptr noundef nonnull %26, i64 noundef %690, ptr noundef nonnull @.str.17.86, ptr noundef nonnull @.str.18.87)
  %723 = load ptr, ptr @__bucle.src.5.grown, align 8
  store i64 11, ptr %27, align 8
  store i64 110, ptr %28, align 8
  %724 = getelementptr inbounds nuw i8, ptr %723, i64 88
  %725 = load ptr, ptr %724, align 8, !tbaa !48
  %726 = call i64 %725(i64 noundef 0, ptr noundef nonnull %27, ptr noundef null) #31
  %727 = load ptr, ptr %724, align 8, !tbaa !48
  %728 = getelementptr inbounds nuw i8, ptr %723, i64 48
  %729 = load i64, ptr %728, align 8, !tbaa !49
  %730 = icmp eq i64 %729, 0
  br i1 %730, label %buchar_assoc_insert.exit143, label %731

731:                                              ; preds = %buchar_assoc_insert.exit140
  %732 = add i64 %729, -1
  %733 = getelementptr inbounds nuw i8, ptr %723, i64 16
  %734 = getelementptr inbounds nuw i8, ptr %723, i64 8
  %735 = getelementptr inbounds nuw i8, ptr %723, i64 56
  br label %736

736:                                              ; preds = %754, %731
  %737 = phi i64 [ %726, %731 ], [ %755, %754 ]
  %738 = and i64 %737, %732
  %739 = load ptr, ptr %723, align 8, !tbaa !50
  %740 = getelementptr inbounds i8, ptr %739, i64 %738
  %741 = load i8, ptr %740, align 1, !tbaa !51
  switch i8 %741, label %754 [
    i8 0, label %buchar_assoc_insert.exit143
    i8 1, label %742
  ]

742:                                              ; preds = %736
  %743 = load ptr, ptr %734, align 8, !tbaa !52
  %744 = getelementptr inbounds i64, ptr %743, i64 %738
  %745 = load i64, ptr %744, align 8, !tbaa !53
  %746 = icmp eq i64 %745, %726
  br i1 %746, label %747, label %754

747:                                              ; preds = %742
  %748 = load ptr, ptr %733, align 8, !tbaa !54
  %749 = load i64, ptr %735, align 8, !tbaa !55
  %750 = mul i64 %749, %738
  %751 = getelementptr inbounds i8, ptr %748, i64 %750
  %752 = call i64 %727(i64 noundef 1, ptr noundef %751, ptr noundef nonnull %27) #31
  %753 = icmp eq i64 %752, 0
  br i1 %753, label %754, label %756

754:                                              ; preds = %747, %742, %736
  %755 = add nuw i64 %738, 1
  br label %736, !llvm.loop !56

756:                                              ; preds = %747
  %757 = icmp sgt i64 %738, -1
  br i1 %757, label %758, label %buchar_assoc_insert.exit143

758:                                              ; preds = %756
  call fastcc void @assoc_duplicate_error()
  unreachable

buchar_assoc_insert.exit143:                      ; preds = %736, %buchar_assoc_insert.exit140, %756
  call fastcc void @assoc_insert_new(ptr noundef nonnull %723, ptr noundef nonnull %27, ptr noundef nonnull %28, i64 noundef %726, ptr noundef nonnull @.str.17.86, ptr noundef nonnull @.str.18.87)
  %759 = load ptr, ptr @__bucle.src.5.grown, align 8
  store i64 12, ptr %29, align 8
  store i64 120, ptr %30, align 8
  %760 = getelementptr inbounds nuw i8, ptr %759, i64 88
  %761 = load ptr, ptr %760, align 8, !tbaa !48
  %762 = call i64 %761(i64 noundef 0, ptr noundef nonnull %29, ptr noundef null) #31
  %763 = load ptr, ptr %760, align 8, !tbaa !48
  %764 = getelementptr inbounds nuw i8, ptr %759, i64 48
  %765 = load i64, ptr %764, align 8, !tbaa !49
  %766 = icmp eq i64 %765, 0
  br i1 %766, label %bucle_arc_retain.exit, label %767

767:                                              ; preds = %buchar_assoc_insert.exit143
  %768 = add i64 %765, -1
  %769 = getelementptr inbounds nuw i8, ptr %759, i64 16
  %770 = getelementptr inbounds nuw i8, ptr %759, i64 8
  %771 = getelementptr inbounds nuw i8, ptr %759, i64 56
  br label %772

772:                                              ; preds = %790, %767
  %773 = phi i64 [ %762, %767 ], [ %791, %790 ]
  %774 = and i64 %773, %768
  %775 = load ptr, ptr %759, align 8, !tbaa !50
  %776 = getelementptr inbounds i8, ptr %775, i64 %774
  %777 = load i8, ptr %776, align 1, !tbaa !51
  switch i8 %777, label %790 [
    i8 0, label %bucle_arc_retain.exit
    i8 1, label %778
  ]

778:                                              ; preds = %772
  %779 = load ptr, ptr %770, align 8, !tbaa !52
  %780 = getelementptr inbounds i64, ptr %779, i64 %774
  %781 = load i64, ptr %780, align 8, !tbaa !53
  %782 = icmp eq i64 %781, %762
  br i1 %782, label %783, label %790

783:                                              ; preds = %778
  %784 = load ptr, ptr %769, align 8, !tbaa !54
  %785 = load i64, ptr %771, align 8, !tbaa !55
  %786 = mul i64 %785, %774
  %787 = getelementptr inbounds i8, ptr %784, i64 %786
  %788 = call i64 %763(i64 noundef 1, ptr noundef %787, ptr noundef nonnull %29) #31
  %789 = icmp eq i64 %788, 0
  br i1 %789, label %790, label %792

790:                                              ; preds = %783, %778, %772
  %791 = add nuw i64 %774, 1
  br label %772, !llvm.loop !56

792:                                              ; preds = %783
  %793 = icmp sgt i64 %774, -1
  br i1 %793, label %794, label %bucle_arc_retain.exit

794:                                              ; preds = %792
  call fastcc void @assoc_duplicate_error()
  unreachable

bucle_arc_retain.exit:                            ; preds = %772, %buchar_assoc_insert.exit143, %792
  call fastcc void @assoc_insert_new(ptr noundef nonnull %759, ptr noundef nonnull %29, ptr noundef nonnull %30, i64 noundef %762, ptr noundef nonnull @.str.17.86, ptr noundef nonnull @.str.18.87)
  store i64 0, ptr @__bucle.src.7.key_sum, align 8
  store i64 0, ptr @__bucle.src.9.value_sum, align 8
  %795 = load ptr, ptr @__bucle.src.5.grown, align 8
  %796 = getelementptr inbounds nuw i8, ptr %795, i64 48
  %797 = load i64, ptr %796, align 8, !tbaa !49
  %hdr.i147 = getelementptr i8, ptr %795, i64 -16
  %rc.i148 = load i64, ptr %hdr.i147, align 8
  %798 = add i64 %rc.i148, 1
  store i64 %798, ptr %hdr.i147, align 8
  %799 = icmp sgt i64 %797, 0
  br i1 %799, label %foreach.probe1.lr.ph, label %do_release.i149

foreach.probe1.lr.ph:                             ; preds = %bucle_arc_retain.exit
  %800 = getelementptr inbounds nuw i8, ptr %795, i64 24
  %801 = getelementptr inbounds nuw i8, ptr %795, i64 64
  %802 = getelementptr inbounds nuw i8, ptr %795, i64 16
  %803 = getelementptr inbounds nuw i8, ptr %795, i64 56
  %xtraiter = and i64 %797, 1
  %804 = icmp eq i64 %797, 1
  br i1 %804, label %buchar_assoc_slot_state.exit.epil.preheader, label %foreach.probe1.lr.ph.new

foreach.probe1.lr.ph.new:                         ; preds = %foreach.probe1.lr.ph
  %unroll_iter = and i64 %797, 9223372036854775806
  br label %buchar_assoc_slot_state.exit

buchar_assoc_slot_state.exit:                     ; preds = %foreach.step4.1, %foreach.probe1.lr.ph.new
  %.0662 = phi i64 [ 0, %foreach.probe1.lr.ph.new ], [ %842, %foreach.step4.1 ]
  %niter = phi i64 [ 0, %foreach.probe1.lr.ph.new ], [ %niter.next.1, %foreach.step4.1 ]
  %805 = load ptr, ptr %795, align 8, !tbaa !50
  %806 = getelementptr inbounds nuw i8, ptr %805, i64 %.0662
  %807 = load i8, ptr %806, align 1, !tbaa !51
  %808 = icmp eq i8 %807, 1
  br i1 %808, label %foreach.element2, label %foreach.step4

foreach.element2:                                 ; preds = %buchar_assoc_slot_state.exit
  %809 = load ptr, ptr %800, align 8, !tbaa !62
  %810 = load i64, ptr %801, align 8, !tbaa !63
  %811 = mul i64 %810, %.0662
  %812 = getelementptr inbounds i8, ptr %809, i64 %811
  %813 = load ptr, ptr %802, align 8, !tbaa !54
  %814 = load i64, ptr %803, align 8, !tbaa !55
  %815 = mul i64 %814, %.0662
  %816 = getelementptr inbounds i8, ptr %813, i64 %815
  %817 = load i64, ptr @__bucle.src.7.key_sum, align 8
  %818 = load i64, ptr %816, align 4
  %819 = add i64 %818, %817
  store i64 %819, ptr @__bucle.src.7.key_sum, align 8
  %820 = load i64, ptr @__bucle.src.9.value_sum, align 8
  %821 = load i64, ptr %812, align 4
  %822 = add i64 %821, %820
  store i64 %822, ptr @__bucle.src.9.value_sum, align 8
  br label %foreach.step4

foreach.step4:                                    ; preds = %foreach.element2, %buchar_assoc_slot_state.exit
  %823 = or disjoint i64 %.0662, 1
  %824 = load ptr, ptr %795, align 8, !tbaa !50
  %825 = getelementptr inbounds nuw i8, ptr %824, i64 %823
  %826 = load i8, ptr %825, align 1, !tbaa !51
  %827 = icmp eq i8 %826, 1
  br i1 %827, label %foreach.element2.1, label %foreach.step4.1

foreach.element2.1:                               ; preds = %foreach.step4
  %828 = load ptr, ptr %800, align 8, !tbaa !62
  %829 = load i64, ptr %801, align 8, !tbaa !63
  %830 = mul i64 %829, %823
  %831 = getelementptr inbounds i8, ptr %828, i64 %830
  %832 = load ptr, ptr %802, align 8, !tbaa !54
  %833 = load i64, ptr %803, align 8, !tbaa !55
  %834 = mul i64 %833, %823
  %835 = getelementptr inbounds i8, ptr %832, i64 %834
  %836 = load i64, ptr @__bucle.src.7.key_sum, align 8
  %837 = load i64, ptr %835, align 4
  %838 = add i64 %837, %836
  store i64 %838, ptr @__bucle.src.7.key_sum, align 8
  %839 = load i64, ptr @__bucle.src.9.value_sum, align 8
  %840 = load i64, ptr %831, align 4
  %841 = add i64 %840, %839
  store i64 %841, ptr @__bucle.src.9.value_sum, align 8
  br label %foreach.step4.1

foreach.step4.1:                                  ; preds = %foreach.element2.1, %foreach.step4
  %842 = add nuw nsw i64 %.0662, 2
  %niter.next.1 = add i64 %niter, 2
  %niter.ncmp.1.not = icmp eq i64 %niter.next.1, %unroll_iter
  br i1 %niter.ncmp.1.not, label %do_release.i149.loopexit.unr-lcssa, label %buchar_assoc_slot_state.exit

do_release.i149.loopexit.unr-lcssa:               ; preds = %foreach.step4.1
  %lcmp.mod.not = icmp eq i64 %xtraiter, 0
  br i1 %lcmp.mod.not, label %do_release.i149.loopexit, label %buchar_assoc_slot_state.exit.epil.preheader

buchar_assoc_slot_state.exit.epil.preheader:      ; preds = %do_release.i149.loopexit.unr-lcssa, %foreach.probe1.lr.ph
  %.0662.epil.init = phi i64 [ 0, %foreach.probe1.lr.ph ], [ %842, %do_release.i149.loopexit.unr-lcssa ]
  %lcmp.mod1584 = icmp ne i64 %xtraiter, 0
  call void @llvm.assume(i1 %lcmp.mod1584)
  %843 = load ptr, ptr %795, align 8, !tbaa !50
  %844 = getelementptr inbounds nuw i8, ptr %843, i64 %.0662.epil.init
  %845 = load i8, ptr %844, align 1, !tbaa !51
  %846 = icmp eq i8 %845, 1
  br i1 %846, label %foreach.element2.epil, label %do_release.i149.loopexit

foreach.element2.epil:                            ; preds = %buchar_assoc_slot_state.exit.epil.preheader
  %847 = load ptr, ptr %800, align 8, !tbaa !62
  %848 = load i64, ptr %801, align 8, !tbaa !63
  %849 = mul i64 %848, %.0662.epil.init
  %850 = getelementptr inbounds i8, ptr %847, i64 %849
  %851 = load ptr, ptr %802, align 8, !tbaa !54
  %852 = load i64, ptr %803, align 8, !tbaa !55
  %853 = mul i64 %852, %.0662.epil.init
  %854 = getelementptr inbounds i8, ptr %851, i64 %853
  %855 = load i64, ptr @__bucle.src.7.key_sum, align 8
  %856 = load i64, ptr %854, align 4
  %857 = add i64 %856, %855
  store i64 %857, ptr @__bucle.src.7.key_sum, align 8
  %858 = load i64, ptr @__bucle.src.9.value_sum, align 8
  %859 = load i64, ptr %850, align 4
  %860 = add i64 %859, %858
  store i64 %860, ptr @__bucle.src.9.value_sum, align 8
  br label %do_release.i149.loopexit

do_release.i149.loopexit:                         ; preds = %buchar_assoc_slot_state.exit.epil.preheader, %foreach.element2.epil, %do_release.i149.loopexit.unr-lcssa
  %rc.i151.pre = load i64, ptr %hdr.i147, align 4
  %861 = add i64 %rc.i151.pre, -1
  br label %do_release.i149

do_release.i149:                                  ; preds = %do_release.i149.loopexit, %bucle_arc_retain.exit
  %rc.i151 = phi i64 [ %861, %do_release.i149.loopexit ], [ %rc.i148, %bucle_arc_retain.exit ]
  store i64 %rc.i151, ptr %hdr.i147, align 4
  %862 = icmp eq i64 %rc.i151, 0
  br i1 %862, label %do_free.i153, label %bucle_arc_release.exit165

do_free.i153:                                     ; preds = %do_release.i149
  %tidp.i154 = getelementptr i8, ptr %795, i64 -8
  %tid.i155 = load i32, ptr %tidp.i154, align 4
  %863 = add i32 %tid.i155, -1
  %864 = icmp ult i32 %863, 63
  br i1 %864, label %lookup_desc.i157, label %skip_dtor.i156

lookup_desc.i157:                                 ; preds = %do_free.i153
  %idx.i158 = zext nneg i32 %tid.i155 to i64
  %slot.i159 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i158
  %desc.i160 = load ptr, ptr %slot.i159, align 8
  %865 = icmp eq ptr %desc.i160, null
  br i1 %865, label %skip_dtor.i156, label %read_dtor.i161

read_dtor.i161:                                   ; preds = %lookup_desc.i157
  %dtorp.i162 = getelementptr inbounds nuw i8, ptr %desc.i160, i64 16
  %dtor.i163 = load ptr, ptr %dtorp.i162, align 8
  %866 = icmp eq ptr %dtor.i163, null
  br i1 %866, label %skip_dtor.i156, label %call_dtor.i164

call_dtor.i164:                                   ; preds = %read_dtor.i161
  call void %dtor.i163(ptr nonnull %795)
  br label %skip_dtor.i156

skip_dtor.i156:                                   ; preds = %call_dtor.i164, %read_dtor.i161, %lookup_desc.i157, %do_free.i153
  call void @bucle_pool_free(ptr %hdr.i147)
  br label %bucle_arc_release.exit165

bucle_arc_release.exit165:                        ; preds = %do_release.i149, %skip_dtor.i156
  %867 = load ptr, ptr @__bucle.src.5.grown, align 8
  %868 = getelementptr inbounds nuw i8, ptr %867, i64 32
  %869 = load i64, ptr %868, align 8, !tbaa !42
  %870 = load i64, ptr @__bucle.src.7.key_sum, align 8
  %871 = load i64, ptr @__bucle.src.9.value_sum, align 8
  %872 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.127, i64 noundef %869) #31
  %putchar.i166 = call i32 @putchar(i32 32)
  %873 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.127, i64 noundef %870) #31
  %putchar.i167 = call i32 @putchar(i32 32)
  %874 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.127, i64 noundef %871) #31
  %putchar.i168 = call i32 @putchar(i32 10)
  %875 = load ptr, ptr @__bucle.src.5.grown, align 8
  %876 = call ptr @buchar_assoc_clone(ptr %875)
  store ptr %876, ptr @__bucle.src.5.clone, align 8
  %877 = getelementptr inbounds nuw i8, ptr %876, i64 96
  %878 = load i64, ptr %877, align 8, !tbaa !60
  store i64 -1, ptr %877, align 8, !tbaa !60
  %879 = icmp sgt i64 %878, -1
  %880 = getelementptr inbounds nuw i8, ptr %876, i64 48
  %881 = load i64, ptr %880, align 8, !tbaa !49
  %882 = icmp slt i64 %878, %881
  %or.cond1295 = select i1 %879, i1 %882, i1 false
  br i1 %or.cond1295, label %883, label %bucle_arc_release.exit165._crit_edge

883:                                              ; preds = %bucle_arc_release.exit165
  %884 = load ptr, ptr %876, align 8, !tbaa !50
  %885 = getelementptr inbounds nuw i8, ptr %884, i64 %878
  %886 = load i8, ptr %885, align 1, !tbaa !51
  %887 = icmp eq i8 %886, 1
  br i1 %887, label %888, label %.thread1188

888:                                              ; preds = %883
  %889 = getelementptr inbounds nuw i8, ptr %876, i64 16
  %890 = load ptr, ptr %889, align 8, !tbaa !54
  %891 = getelementptr inbounds nuw i8, ptr %876, i64 56
  %892 = load i64, ptr %891, align 8, !tbaa !55
  %893 = mul i64 %892, %878
  %894 = getelementptr inbounds i8, ptr %890, i64 %893
  %895 = load i64, ptr %894, align 4
  %.not559 = icmp eq i64 %895, 1
  br i1 %.not559, label %buchar_assoc_value_addr.exit171, label %.thread1188

bucle_arc_release.exit165._crit_edge:             ; preds = %bucle_arc_release.exit165
  %896 = icmp eq i64 %881, 0
  br i1 %896, label %.loopexit.i169, label %.thread1188

.thread1188:                                      ; preds = %883, %888, %bucle_arc_release.exit165._crit_edge
  %897 = add i64 %881, -1
  %898 = getelementptr inbounds nuw i8, ptr %876, i64 16
  %899 = getelementptr inbounds nuw i8, ptr %876, i64 8
  %900 = getelementptr inbounds nuw i8, ptr %876, i64 56
  %901 = load ptr, ptr %876, align 8, !tbaa !50
  br label %902

902:                                              ; preds = %918, %.thread1188
  %903 = phi i64 [ -5808592057526012372, %.thread1188 ], [ %919, %918 ]
  %904 = and i64 %903, %897
  %905 = getelementptr inbounds i8, ptr %901, i64 %904
  %906 = load i8, ptr %905, align 1, !tbaa !51
  switch i8 %906, label %918 [
    i8 0, label %.loopexit.i169
    i8 1, label %907
  ]

907:                                              ; preds = %902
  %908 = load ptr, ptr %899, align 8, !tbaa !52
  %909 = getelementptr inbounds i64, ptr %908, i64 %904
  %910 = load i64, ptr %909, align 8, !tbaa !53
  %911 = icmp eq i64 %910, -5808592057526012372
  br i1 %911, label %912, label %918

912:                                              ; preds = %907
  %913 = load ptr, ptr %898, align 8, !tbaa !54
  %914 = load i64, ptr %900, align 8, !tbaa !55
  %915 = mul i64 %914, %904
  %916 = getelementptr inbounds i8, ptr %913, i64 %915
  %917 = load i64, ptr %916, align 4
  %.not560.not.not.not = icmp eq i64 %917, 1
  br i1 %.not560.not.not.not, label %920, label %918

918:                                              ; preds = %912, %907, %902
  %919 = add nuw i64 %904, 1
  br label %902, !llvm.loop !61

920:                                              ; preds = %912
  %921 = icmp slt i64 %904, 0
  br i1 %921, label %.loopexit.i169, label %buchar_assoc_value_addr.exit171

.loopexit.i169:                                   ; preds = %902, %920, %bucle_arc_release.exit165._crit_edge
  call fastcc void @assoc_missing_error()
  unreachable

buchar_assoc_value_addr.exit171:                  ; preds = %888, %920
  %922 = phi i64 [ %878, %888 ], [ %904, %920 ]
  %923 = getelementptr inbounds nuw i8, ptr %876, i64 24
  %924 = load ptr, ptr %923, align 8, !tbaa !62
  %925 = getelementptr inbounds nuw i8, ptr %876, i64 64
  %926 = load i64, ptr %925, align 8, !tbaa !63
  %927 = mul i64 %926, %922
  %928 = getelementptr inbounds i8, ptr %924, i64 %927
  store i64 999, ptr %928, align 4
  %929 = load ptr, ptr @__bucle.src.5.clone, align 8
  store i64 12, ptr %31, align 8
  call void @buchar_assoc_remove(ptr %929, ptr nonnull %31)
  %930 = load ptr, ptr @__bucle.src.5.grown, align 8
  %931 = getelementptr inbounds nuw i8, ptr %930, i64 96
  %932 = load i64, ptr %931, align 8, !tbaa !60
  store i64 -1, ptr %931, align 8, !tbaa !60
  %933 = icmp sgt i64 %932, -1
  %934 = getelementptr inbounds nuw i8, ptr %930, i64 48
  %935 = load i64, ptr %934, align 8, !tbaa !49
  %936 = icmp slt i64 %932, %935
  %or.cond1296 = select i1 %933, i1 %936, i1 false
  br i1 %or.cond1296, label %937, label %buchar_assoc_value_addr.exit171._crit_edge

937:                                              ; preds = %buchar_assoc_value_addr.exit171
  %938 = load ptr, ptr %930, align 8, !tbaa !50
  %939 = getelementptr inbounds nuw i8, ptr %938, i64 %932
  %940 = load i8, ptr %939, align 1, !tbaa !51
  %941 = icmp eq i8 %940, 1
  br i1 %941, label %942, label %.thread1190

942:                                              ; preds = %937
  %943 = getelementptr inbounds nuw i8, ptr %930, i64 16
  %944 = load ptr, ptr %943, align 8, !tbaa !54
  %945 = getelementptr inbounds nuw i8, ptr %930, i64 56
  %946 = load i64, ptr %945, align 8, !tbaa !55
  %947 = mul i64 %946, %932
  %948 = getelementptr inbounds i8, ptr %944, i64 %947
  %949 = load i64, ptr %948, align 4
  %.not561 = icmp eq i64 %949, 1
  br i1 %.not561, label %buchar_assoc_value_addr.exit174, label %.thread1190

buchar_assoc_value_addr.exit171._crit_edge:       ; preds = %buchar_assoc_value_addr.exit171
  %950 = icmp eq i64 %935, 0
  br i1 %950, label %.loopexit.i172, label %.thread1190

.thread1190:                                      ; preds = %937, %942, %buchar_assoc_value_addr.exit171._crit_edge
  %951 = add i64 %935, -1
  %952 = getelementptr inbounds nuw i8, ptr %930, i64 16
  %953 = getelementptr inbounds nuw i8, ptr %930, i64 8
  %954 = getelementptr inbounds nuw i8, ptr %930, i64 56
  %955 = load ptr, ptr %930, align 8, !tbaa !50
  br label %956

956:                                              ; preds = %972, %.thread1190
  %957 = phi i64 [ -5808592057526012372, %.thread1190 ], [ %973, %972 ]
  %958 = and i64 %957, %951
  %959 = getelementptr inbounds i8, ptr %955, i64 %958
  %960 = load i8, ptr %959, align 1, !tbaa !51
  switch i8 %960, label %972 [
    i8 0, label %.loopexit.i172
    i8 1, label %961
  ]

961:                                              ; preds = %956
  %962 = load ptr, ptr %953, align 8, !tbaa !52
  %963 = getelementptr inbounds i64, ptr %962, i64 %958
  %964 = load i64, ptr %963, align 8, !tbaa !53
  %965 = icmp eq i64 %964, -5808592057526012372
  br i1 %965, label %966, label %972

966:                                              ; preds = %961
  %967 = load ptr, ptr %952, align 8, !tbaa !54
  %968 = load i64, ptr %954, align 8, !tbaa !55
  %969 = mul i64 %968, %958
  %970 = getelementptr inbounds i8, ptr %967, i64 %969
  %971 = load i64, ptr %970, align 4
  %.not562.not.not.not = icmp eq i64 %971, 1
  br i1 %.not562.not.not.not, label %974, label %972

972:                                              ; preds = %966, %961, %956
  %973 = add nuw i64 %958, 1
  br label %956, !llvm.loop !61

974:                                              ; preds = %966
  %975 = icmp slt i64 %958, 0
  br i1 %975, label %.loopexit.i172, label %buchar_assoc_value_addr.exit174

.loopexit.i172:                                   ; preds = %956, %974, %buchar_assoc_value_addr.exit171._crit_edge
  call fastcc void @assoc_missing_error()
  unreachable

buchar_assoc_value_addr.exit174:                  ; preds = %942, %974
  %976 = phi i64 [ %932, %942 ], [ %958, %974 ]
  %977 = getelementptr inbounds nuw i8, ptr %930, i64 24
  %978 = load ptr, ptr %977, align 8, !tbaa !62
  %979 = getelementptr inbounds nuw i8, ptr %930, i64 64
  %980 = load i64, ptr %979, align 8, !tbaa !63
  %981 = mul i64 %980, %976
  %982 = getelementptr inbounds i8, ptr %978, i64 %981
  %983 = load i64, ptr %982, align 4
  %984 = load ptr, ptr @__bucle.src.5.clone, align 8
  %985 = getelementptr inbounds nuw i8, ptr %984, i64 96
  %986 = load i64, ptr %985, align 8, !tbaa !60
  store i64 -1, ptr %985, align 8, !tbaa !60
  %987 = icmp sgt i64 %986, -1
  %988 = getelementptr inbounds nuw i8, ptr %984, i64 48
  %989 = load i64, ptr %988, align 8, !tbaa !49
  %990 = icmp slt i64 %986, %989
  %or.cond1297 = select i1 %987, i1 %990, i1 false
  br i1 %or.cond1297, label %991, label %buchar_assoc_value_addr.exit174._crit_edge

991:                                              ; preds = %buchar_assoc_value_addr.exit174
  %992 = load ptr, ptr %984, align 8, !tbaa !50
  %993 = getelementptr inbounds nuw i8, ptr %992, i64 %986
  %994 = load i8, ptr %993, align 1, !tbaa !51
  %995 = icmp eq i8 %994, 1
  br i1 %995, label %996, label %.thread1192

996:                                              ; preds = %991
  %997 = getelementptr inbounds nuw i8, ptr %984, i64 16
  %998 = load ptr, ptr %997, align 8, !tbaa !54
  %999 = getelementptr inbounds nuw i8, ptr %984, i64 56
  %1000 = load i64, ptr %999, align 8, !tbaa !55
  %1001 = mul i64 %1000, %986
  %1002 = getelementptr inbounds i8, ptr %998, i64 %1001
  %1003 = load i64, ptr %1002, align 4
  %.not563 = icmp eq i64 %1003, 1
  br i1 %.not563, label %buchar_assoc_value_addr.exit177, label %.thread1192

buchar_assoc_value_addr.exit174._crit_edge:       ; preds = %buchar_assoc_value_addr.exit174
  %1004 = icmp eq i64 %989, 0
  br i1 %1004, label %.loopexit.i175, label %.thread1192

.thread1192:                                      ; preds = %991, %996, %buchar_assoc_value_addr.exit174._crit_edge
  %1005 = add i64 %989, -1
  %1006 = getelementptr inbounds nuw i8, ptr %984, i64 16
  %1007 = getelementptr inbounds nuw i8, ptr %984, i64 8
  %1008 = getelementptr inbounds nuw i8, ptr %984, i64 56
  %1009 = load ptr, ptr %984, align 8, !tbaa !50
  br label %1010

1010:                                             ; preds = %1026, %.thread1192
  %1011 = phi i64 [ -5808592057526012372, %.thread1192 ], [ %1027, %1026 ]
  %1012 = and i64 %1011, %1005
  %1013 = getelementptr inbounds i8, ptr %1009, i64 %1012
  %1014 = load i8, ptr %1013, align 1, !tbaa !51
  switch i8 %1014, label %1026 [
    i8 0, label %.loopexit.i175
    i8 1, label %1015
  ]

1015:                                             ; preds = %1010
  %1016 = load ptr, ptr %1007, align 8, !tbaa !52
  %1017 = getelementptr inbounds i64, ptr %1016, i64 %1012
  %1018 = load i64, ptr %1017, align 8, !tbaa !53
  %1019 = icmp eq i64 %1018, -5808592057526012372
  br i1 %1019, label %1020, label %1026

1020:                                             ; preds = %1015
  %1021 = load ptr, ptr %1006, align 8, !tbaa !54
  %1022 = load i64, ptr %1008, align 8, !tbaa !55
  %1023 = mul i64 %1022, %1012
  %1024 = getelementptr inbounds i8, ptr %1021, i64 %1023
  %1025 = load i64, ptr %1024, align 4
  %.not564.not.not.not = icmp eq i64 %1025, 1
  br i1 %.not564.not.not.not, label %1028, label %1026

1026:                                             ; preds = %1020, %1015, %1010
  %1027 = add nuw i64 %1012, 1
  br label %1010, !llvm.loop !61

1028:                                             ; preds = %1020
  %1029 = icmp slt i64 %1012, 0
  br i1 %1029, label %.loopexit.i175, label %buchar_assoc_value_addr.exit177

.loopexit.i175:                                   ; preds = %1010, %1028, %buchar_assoc_value_addr.exit174._crit_edge
  call fastcc void @assoc_missing_error()
  unreachable

buchar_assoc_value_addr.exit177:                  ; preds = %996, %1028
  %1030 = phi i64 [ %986, %996 ], [ %1012, %1028 ]
  %1031 = getelementptr inbounds nuw i8, ptr %984, i64 24
  %1032 = load ptr, ptr %1031, align 8, !tbaa !62
  %1033 = getelementptr inbounds nuw i8, ptr %984, i64 64
  %1034 = load i64, ptr %1033, align 8, !tbaa !63
  %1035 = mul i64 %1034, %1030
  %1036 = getelementptr inbounds i8, ptr %1032, i64 %1035
  %1037 = load i64, ptr %1036, align 4
  %1038 = getelementptr inbounds nuw i8, ptr %930, i64 32
  %1039 = load i64, ptr %1038, align 8, !tbaa !42
  %1040 = getelementptr inbounds nuw i8, ptr %984, i64 32
  %1041 = load i64, ptr %1040, align 8, !tbaa !42
  %1042 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.127, i64 noundef %983) #31
  %putchar.i178 = call i32 @putchar(i32 32)
  %1043 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.127, i64 noundef %1037) #31
  %putchar.i179 = call i32 @putchar(i32 32)
  %1044 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.127, i64 noundef %1039) #31
  %putchar.i180 = call i32 @putchar(i32 32)
  %1045 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.127, i64 noundef %1041) #31
  %putchar.i181 = call i32 @putchar(i32 10)
  %1046 = call ptr @buchar_string_from_literal(ptr nonnull @.str.lit.359, i64 1)
  %1047 = call ptr @buchar_string_from_literal(ptr nonnull @.str.lit.368, i64 1)
  %1048 = call ptr @buchar_assoc_new(i64 8, i64 8, ptr nonnull @buchar_elem_witness_string, ptr null, ptr nonnull @__set_key_witness_string)
  store ptr %1046, ptr %32, align 8
  store i64 7, ptr %33, align 8
  %1049 = getelementptr inbounds nuw i8, ptr %1048, i64 88
  %1050 = load ptr, ptr %1049, align 8, !tbaa !48
  %1051 = call i64 %1050(i64 noundef 0, ptr noundef nonnull %32, ptr noundef null) #31
  %1052 = load ptr, ptr %1049, align 8, !tbaa !48
  %1053 = getelementptr inbounds nuw i8, ptr %1048, i64 48
  %1054 = load i64, ptr %1053, align 8, !tbaa !49
  %1055 = icmp eq i64 %1054, 0
  br i1 %1055, label %buchar_assoc_insert.exit184, label %1056

1056:                                             ; preds = %buchar_assoc_value_addr.exit177
  %1057 = add i64 %1054, -1
  %1058 = getelementptr inbounds nuw i8, ptr %1048, i64 16
  %1059 = getelementptr inbounds nuw i8, ptr %1048, i64 8
  %1060 = getelementptr inbounds nuw i8, ptr %1048, i64 56
  br label %1061

1061:                                             ; preds = %1079, %1056
  %1062 = phi i64 [ %1051, %1056 ], [ %1080, %1079 ]
  %1063 = and i64 %1062, %1057
  %1064 = load ptr, ptr %1048, align 8, !tbaa !50
  %1065 = getelementptr inbounds i8, ptr %1064, i64 %1063
  %1066 = load i8, ptr %1065, align 1, !tbaa !51
  switch i8 %1066, label %1079 [
    i8 0, label %buchar_assoc_insert.exit184
    i8 1, label %1067
  ]

1067:                                             ; preds = %1061
  %1068 = load ptr, ptr %1059, align 8, !tbaa !52
  %1069 = getelementptr inbounds i64, ptr %1068, i64 %1063
  %1070 = load i64, ptr %1069, align 8, !tbaa !53
  %1071 = icmp eq i64 %1070, %1051
  br i1 %1071, label %1072, label %1079

1072:                                             ; preds = %1067
  %1073 = load ptr, ptr %1058, align 8, !tbaa !54
  %1074 = load i64, ptr %1060, align 8, !tbaa !55
  %1075 = mul i64 %1074, %1063
  %1076 = getelementptr inbounds i8, ptr %1073, i64 %1075
  %1077 = call i64 %1052(i64 noundef 1, ptr noundef %1076, ptr noundef nonnull %32) #31
  %1078 = icmp eq i64 %1077, 0
  br i1 %1078, label %1079, label %1081

1079:                                             ; preds = %1072, %1067, %1061
  %1080 = add nuw i64 %1063, 1
  br label %1061, !llvm.loop !56

1081:                                             ; preds = %1072
  %1082 = icmp sgt i64 %1063, -1
  br i1 %1082, label %1083, label %buchar_assoc_insert.exit184

1083:                                             ; preds = %1081
  call fastcc void @assoc_duplicate_error()
  unreachable

buchar_assoc_insert.exit184:                      ; preds = %1061, %buchar_assoc_value_addr.exit177, %1081
  call fastcc void @assoc_insert_new(ptr noundef nonnull %1048, ptr noundef nonnull %32, ptr noundef nonnull %33, i64 noundef %1051, ptr noundef nonnull @.str.17.86, ptr noundef nonnull @.str.18.87)
  store ptr %1047, ptr %34, align 8
  store i64 8, ptr %35, align 8
  %1084 = load ptr, ptr %1049, align 8, !tbaa !48
  %1085 = call i64 %1084(i64 noundef 0, ptr noundef nonnull %34, ptr noundef null) #31
  %1086 = load ptr, ptr %1049, align 8, !tbaa !48
  %1087 = load i64, ptr %1053, align 8, !tbaa !49
  %1088 = icmp eq i64 %1087, 0
  br i1 %1088, label %do_release.i.i, label %1089

1089:                                             ; preds = %buchar_assoc_insert.exit184
  %1090 = add i64 %1087, -1
  %1091 = getelementptr inbounds nuw i8, ptr %1048, i64 16
  %1092 = getelementptr inbounds nuw i8, ptr %1048, i64 8
  %1093 = getelementptr inbounds nuw i8, ptr %1048, i64 56
  br label %1094

1094:                                             ; preds = %1112, %1089
  %1095 = phi i64 [ %1085, %1089 ], [ %1113, %1112 ]
  %1096 = and i64 %1095, %1090
  %1097 = load ptr, ptr %1048, align 8, !tbaa !50
  %1098 = getelementptr inbounds i8, ptr %1097, i64 %1096
  %1099 = load i8, ptr %1098, align 1, !tbaa !51
  switch i8 %1099, label %1112 [
    i8 0, label %do_release.i.i
    i8 1, label %1100
  ]

1100:                                             ; preds = %1094
  %1101 = load ptr, ptr %1092, align 8, !tbaa !52
  %1102 = getelementptr inbounds i64, ptr %1101, i64 %1096
  %1103 = load i64, ptr %1102, align 8, !tbaa !53
  %1104 = icmp eq i64 %1103, %1085
  br i1 %1104, label %1105, label %1112

1105:                                             ; preds = %1100
  %1106 = load ptr, ptr %1091, align 8, !tbaa !54
  %1107 = load i64, ptr %1093, align 8, !tbaa !55
  %1108 = mul i64 %1107, %1096
  %1109 = getelementptr inbounds i8, ptr %1106, i64 %1108
  %1110 = call i64 %1086(i64 noundef 1, ptr noundef %1109, ptr noundef nonnull %34) #31
  %1111 = icmp eq i64 %1110, 0
  br i1 %1111, label %1112, label %1114

1112:                                             ; preds = %1105, %1100, %1094
  %1113 = add nuw i64 %1096, 1
  br label %1094, !llvm.loop !56

1114:                                             ; preds = %1105
  %1115 = icmp sgt i64 %1096, -1
  br i1 %1115, label %1116, label %do_release.i.i

1116:                                             ; preds = %1114
  call fastcc void @assoc_duplicate_error()
  unreachable

do_release.i.i:                                   ; preds = %1094, %1114, %buchar_assoc_insert.exit184
  call fastcc void @assoc_insert_new(ptr noundef nonnull %1048, ptr noundef nonnull %34, ptr noundef nonnull %35, i64 noundef %1085, ptr noundef nonnull @.str.17.86, ptr noundef nonnull @.str.18.87)
  store ptr %1048, ptr @__bucle.src.7.literal, align 8
  %hdr.i.i = getelementptr i8, ptr %1047, i64 -16
  %rc.i.i = load i64, ptr %hdr.i.i, align 4
  %rc1.i.i = add i64 %rc.i.i, -1
  store i64 %rc1.i.i, ptr %hdr.i.i, align 4
  %1117 = icmp eq i64 %rc1.i.i, 0
  br i1 %1117, label %do_free.i.i, label %do_release.i.i188

do_free.i.i:                                      ; preds = %do_release.i.i
  %tidp.i.i = getelementptr i8, ptr %1047, i64 -8
  %tid.i.i = load i32, ptr %tidp.i.i, align 4
  %1118 = add i32 %tid.i.i, -1
  %1119 = icmp ult i32 %1118, 63
  br i1 %1119, label %lookup_desc.i.i, label %skip_dtor.i.i

lookup_desc.i.i:                                  ; preds = %do_free.i.i
  %idx.i.i = zext nneg i32 %tid.i.i to i64
  %slot.i.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i
  %desc.i.i = load ptr, ptr %slot.i.i, align 8
  %1120 = icmp eq ptr %desc.i.i, null
  br i1 %1120, label %skip_dtor.i.i, label %read_dtor.i.i

read_dtor.i.i:                                    ; preds = %lookup_desc.i.i
  %dtorp.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i, i64 16
  %dtor.i.i = load ptr, ptr %dtorp.i.i, align 8
  %1121 = icmp eq ptr %dtor.i.i, null
  br i1 %1121, label %skip_dtor.i.i, label %call_dtor.i.i

call_dtor.i.i:                                    ; preds = %read_dtor.i.i
  call void %dtor.i.i(ptr nonnull %1047)
  br label %skip_dtor.i.i

skip_dtor.i.i:                                    ; preds = %call_dtor.i.i, %read_dtor.i.i, %lookup_desc.i.i, %do_free.i.i
  call void @bucle_pool_free(ptr %hdr.i.i)
  br label %do_release.i.i188

do_release.i.i188:                                ; preds = %skip_dtor.i.i, %do_release.i.i
  %hdr.i.i189 = getelementptr i8, ptr %1046, i64 -16
  %rc.i.i190 = load i64, ptr %hdr.i.i189, align 4
  %rc1.i.i191 = add i64 %rc.i.i190, -1
  store i64 %rc1.i.i191, ptr %hdr.i.i189, align 4
  %1122 = icmp eq i64 %rc1.i.i191, 0
  br i1 %1122, label %do_free.i.i192, label %__arc_elem_witness_tuple_string_int.exit204

do_free.i.i192:                                   ; preds = %do_release.i.i188
  %tidp.i.i193 = getelementptr i8, ptr %1046, i64 -8
  %tid.i.i194 = load i32, ptr %tidp.i.i193, align 4
  %1123 = add i32 %tid.i.i194, -1
  %1124 = icmp ult i32 %1123, 63
  br i1 %1124, label %lookup_desc.i.i196, label %skip_dtor.i.i195

lookup_desc.i.i196:                               ; preds = %do_free.i.i192
  %idx.i.i197 = zext nneg i32 %tid.i.i194 to i64
  %slot.i.i198 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i197
  %desc.i.i199 = load ptr, ptr %slot.i.i198, align 8
  %1125 = icmp eq ptr %desc.i.i199, null
  br i1 %1125, label %skip_dtor.i.i195, label %read_dtor.i.i200

read_dtor.i.i200:                                 ; preds = %lookup_desc.i.i196
  %dtorp.i.i201 = getelementptr inbounds nuw i8, ptr %desc.i.i199, i64 16
  %dtor.i.i202 = load ptr, ptr %dtorp.i.i201, align 8
  %1126 = icmp eq ptr %dtor.i.i202, null
  br i1 %1126, label %skip_dtor.i.i195, label %call_dtor.i.i203

call_dtor.i.i203:                                 ; preds = %read_dtor.i.i200
  call void %dtor.i.i202(ptr nonnull %1046)
  br label %skip_dtor.i.i195

skip_dtor.i.i195:                                 ; preds = %call_dtor.i.i203, %read_dtor.i.i200, %lookup_desc.i.i196, %do_free.i.i192
  call void @bucle_pool_free(ptr %hdr.i.i189)
  br label %__arc_elem_witness_tuple_string_int.exit204

__arc_elem_witness_tuple_string_int.exit204:      ; preds = %do_release.i.i188, %skip_dtor.i.i195
  %1127 = call ptr @buchar_string_from_literal(ptr nonnull @.str.lit.378, i64 1)
  %1128 = call ptr @buchar_string_from_literal(ptr nonnull @.str.lit.387, i64 1)
  %1129 = call ptr @buchar_assoc_new(i64 8, i64 8, ptr nonnull @buchar_elem_witness_string, ptr null, ptr nonnull @__set_key_witness_string)
  store ptr %1127, ptr %36, align 8
  store i64 3, ptr %37, align 8
  %1130 = getelementptr inbounds nuw i8, ptr %1129, i64 88
  %1131 = load ptr, ptr %1130, align 8, !tbaa !48
  %1132 = call i64 %1131(i64 noundef 0, ptr noundef nonnull %36, ptr noundef null) #31
  %1133 = load ptr, ptr %1130, align 8, !tbaa !48
  %1134 = getelementptr inbounds nuw i8, ptr %1129, i64 48
  %1135 = load i64, ptr %1134, align 8, !tbaa !49
  %1136 = icmp eq i64 %1135, 0
  br i1 %1136, label %buchar_assoc_insert.exit207, label %1137

1137:                                             ; preds = %__arc_elem_witness_tuple_string_int.exit204
  %1138 = add i64 %1135, -1
  %1139 = getelementptr inbounds nuw i8, ptr %1129, i64 16
  %1140 = getelementptr inbounds nuw i8, ptr %1129, i64 8
  %1141 = getelementptr inbounds nuw i8, ptr %1129, i64 56
  br label %1142

1142:                                             ; preds = %1160, %1137
  %1143 = phi i64 [ %1132, %1137 ], [ %1161, %1160 ]
  %1144 = and i64 %1143, %1138
  %1145 = load ptr, ptr %1129, align 8, !tbaa !50
  %1146 = getelementptr inbounds i8, ptr %1145, i64 %1144
  %1147 = load i8, ptr %1146, align 1, !tbaa !51
  switch i8 %1147, label %1160 [
    i8 0, label %buchar_assoc_insert.exit207
    i8 1, label %1148
  ]

1148:                                             ; preds = %1142
  %1149 = load ptr, ptr %1140, align 8, !tbaa !52
  %1150 = getelementptr inbounds i64, ptr %1149, i64 %1144
  %1151 = load i64, ptr %1150, align 8, !tbaa !53
  %1152 = icmp eq i64 %1151, %1132
  br i1 %1152, label %1153, label %1160

1153:                                             ; preds = %1148
  %1154 = load ptr, ptr %1139, align 8, !tbaa !54
  %1155 = load i64, ptr %1141, align 8, !tbaa !55
  %1156 = mul i64 %1155, %1144
  %1157 = getelementptr inbounds i8, ptr %1154, i64 %1156
  %1158 = call i64 %1133(i64 noundef 1, ptr noundef %1157, ptr noundef nonnull %36) #31
  %1159 = icmp eq i64 %1158, 0
  br i1 %1159, label %1160, label %1162

1160:                                             ; preds = %1153, %1148, %1142
  %1161 = add nuw i64 %1144, 1
  br label %1142, !llvm.loop !56

1162:                                             ; preds = %1153
  %1163 = icmp sgt i64 %1144, -1
  br i1 %1163, label %1164, label %buchar_assoc_insert.exit207

1164:                                             ; preds = %1162
  call fastcc void @assoc_duplicate_error()
  unreachable

buchar_assoc_insert.exit207:                      ; preds = %1142, %__arc_elem_witness_tuple_string_int.exit204, %1162
  call fastcc void @assoc_insert_new(ptr noundef nonnull %1129, ptr noundef nonnull %36, ptr noundef nonnull %37, i64 noundef %1132, ptr noundef nonnull @.str.17.86, ptr noundef nonnull @.str.18.87)
  store ptr %1128, ptr %38, align 8
  store i64 4, ptr %39, align 8
  %1165 = load ptr, ptr %1130, align 8, !tbaa !48
  %1166 = call i64 %1165(i64 noundef 0, ptr noundef nonnull %38, ptr noundef null) #31
  %1167 = load ptr, ptr %1130, align 8, !tbaa !48
  %1168 = load i64, ptr %1134, align 8, !tbaa !49
  %1169 = icmp eq i64 %1168, 0
  br i1 %1169, label %do_release.i.i211, label %1170

1170:                                             ; preds = %buchar_assoc_insert.exit207
  %1171 = add i64 %1168, -1
  %1172 = getelementptr inbounds nuw i8, ptr %1129, i64 16
  %1173 = getelementptr inbounds nuw i8, ptr %1129, i64 8
  %1174 = getelementptr inbounds nuw i8, ptr %1129, i64 56
  br label %1175

1175:                                             ; preds = %1193, %1170
  %1176 = phi i64 [ %1166, %1170 ], [ %1194, %1193 ]
  %1177 = and i64 %1176, %1171
  %1178 = load ptr, ptr %1129, align 8, !tbaa !50
  %1179 = getelementptr inbounds i8, ptr %1178, i64 %1177
  %1180 = load i8, ptr %1179, align 1, !tbaa !51
  switch i8 %1180, label %1193 [
    i8 0, label %do_release.i.i211
    i8 1, label %1181
  ]

1181:                                             ; preds = %1175
  %1182 = load ptr, ptr %1173, align 8, !tbaa !52
  %1183 = getelementptr inbounds i64, ptr %1182, i64 %1177
  %1184 = load i64, ptr %1183, align 8, !tbaa !53
  %1185 = icmp eq i64 %1184, %1166
  br i1 %1185, label %1186, label %1193

1186:                                             ; preds = %1181
  %1187 = load ptr, ptr %1172, align 8, !tbaa !54
  %1188 = load i64, ptr %1174, align 8, !tbaa !55
  %1189 = mul i64 %1188, %1177
  %1190 = getelementptr inbounds i8, ptr %1187, i64 %1189
  %1191 = call i64 %1167(i64 noundef 1, ptr noundef %1190, ptr noundef nonnull %38) #31
  %1192 = icmp eq i64 %1191, 0
  br i1 %1192, label %1193, label %1195

1193:                                             ; preds = %1186, %1181, %1175
  %1194 = add nuw i64 %1177, 1
  br label %1175, !llvm.loop !56

1195:                                             ; preds = %1186
  %1196 = icmp sgt i64 %1177, -1
  br i1 %1196, label %1197, label %do_release.i.i211

1197:                                             ; preds = %1195
  call fastcc void @assoc_duplicate_error()
  unreachable

do_release.i.i211:                                ; preds = %1175, %1195, %buchar_assoc_insert.exit207
  call fastcc void @assoc_insert_new(ptr noundef nonnull %1129, ptr noundef nonnull %38, ptr noundef nonnull %39, i64 noundef %1166, ptr noundef nonnull @.str.17.86, ptr noundef nonnull @.str.18.87)
  store ptr %1129, ptr @__bucle.src.8.explicit, align 8
  %hdr.i.i212 = getelementptr i8, ptr %1128, i64 -16
  %rc.i.i213 = load i64, ptr %hdr.i.i212, align 4
  %rc1.i.i214 = add i64 %rc.i.i213, -1
  store i64 %rc1.i.i214, ptr %hdr.i.i212, align 4
  %1198 = icmp eq i64 %rc1.i.i214, 0
  br i1 %1198, label %do_free.i.i215, label %do_release.i.i228

do_free.i.i215:                                   ; preds = %do_release.i.i211
  %tidp.i.i216 = getelementptr i8, ptr %1128, i64 -8
  %tid.i.i217 = load i32, ptr %tidp.i.i216, align 4
  %1199 = add i32 %tid.i.i217, -1
  %1200 = icmp ult i32 %1199, 63
  br i1 %1200, label %lookup_desc.i.i219, label %skip_dtor.i.i218

lookup_desc.i.i219:                               ; preds = %do_free.i.i215
  %idx.i.i220 = zext nneg i32 %tid.i.i217 to i64
  %slot.i.i221 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i220
  %desc.i.i222 = load ptr, ptr %slot.i.i221, align 8
  %1201 = icmp eq ptr %desc.i.i222, null
  br i1 %1201, label %skip_dtor.i.i218, label %read_dtor.i.i223

read_dtor.i.i223:                                 ; preds = %lookup_desc.i.i219
  %dtorp.i.i224 = getelementptr inbounds nuw i8, ptr %desc.i.i222, i64 16
  %dtor.i.i225 = load ptr, ptr %dtorp.i.i224, align 8
  %1202 = icmp eq ptr %dtor.i.i225, null
  br i1 %1202, label %skip_dtor.i.i218, label %call_dtor.i.i226

call_dtor.i.i226:                                 ; preds = %read_dtor.i.i223
  call void %dtor.i.i225(ptr nonnull %1128)
  br label %skip_dtor.i.i218

skip_dtor.i.i218:                                 ; preds = %call_dtor.i.i226, %read_dtor.i.i223, %lookup_desc.i.i219, %do_free.i.i215
  call void @bucle_pool_free(ptr %hdr.i.i212)
  br label %do_release.i.i228

do_release.i.i228:                                ; preds = %skip_dtor.i.i218, %do_release.i.i211
  %hdr.i.i229 = getelementptr i8, ptr %1127, i64 -16
  %rc.i.i230 = load i64, ptr %hdr.i.i229, align 4
  %rc1.i.i231 = add i64 %rc.i.i230, -1
  store i64 %rc1.i.i231, ptr %hdr.i.i229, align 4
  %1203 = icmp eq i64 %rc1.i.i231, 0
  br i1 %1203, label %do_free.i.i232, label %__arc_elem_witness_tuple_string_int.exit244

do_free.i.i232:                                   ; preds = %do_release.i.i228
  %tidp.i.i233 = getelementptr i8, ptr %1127, i64 -8
  %tid.i.i234 = load i32, ptr %tidp.i.i233, align 4
  %1204 = add i32 %tid.i.i234, -1
  %1205 = icmp ult i32 %1204, 63
  br i1 %1205, label %lookup_desc.i.i236, label %skip_dtor.i.i235

lookup_desc.i.i236:                               ; preds = %do_free.i.i232
  %idx.i.i237 = zext nneg i32 %tid.i.i234 to i64
  %slot.i.i238 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i237
  %desc.i.i239 = load ptr, ptr %slot.i.i238, align 8
  %1206 = icmp eq ptr %desc.i.i239, null
  br i1 %1206, label %skip_dtor.i.i235, label %read_dtor.i.i240

read_dtor.i.i240:                                 ; preds = %lookup_desc.i.i236
  %dtorp.i.i241 = getelementptr inbounds nuw i8, ptr %desc.i.i239, i64 16
  %dtor.i.i242 = load ptr, ptr %dtorp.i.i241, align 8
  %1207 = icmp eq ptr %dtor.i.i242, null
  br i1 %1207, label %skip_dtor.i.i235, label %call_dtor.i.i243

call_dtor.i.i243:                                 ; preds = %read_dtor.i.i240
  call void %dtor.i.i242(ptr nonnull %1127)
  br label %skip_dtor.i.i235

skip_dtor.i.i235:                                 ; preds = %call_dtor.i.i243, %read_dtor.i.i240, %lookup_desc.i.i236, %do_free.i.i232
  call void @bucle_pool_free(ptr %hdr.i.i229)
  br label %__arc_elem_witness_tuple_string_int.exit244

__arc_elem_witness_tuple_string_int.exit244:      ; preds = %do_release.i.i228, %skip_dtor.i.i235
  %1208 = call ptr @buchar_string_from_literal(ptr nonnull @.str.lit.359, i64 1)
  %1209 = load ptr, ptr @__bucle.src.7.literal, align 8
  %1210 = getelementptr inbounds nuw i8, ptr %1209, i64 96
  %1211 = load i64, ptr %1210, align 8, !tbaa !60
  store i64 -1, ptr %1210, align 8, !tbaa !60
  %1212 = icmp sgt i64 %1211, -1
  br i1 %1212, label %1213, label %__set_key_witness_string.exit437.threadthread-pre-split

1213:                                             ; preds = %__arc_elem_witness_tuple_string_int.exit244
  %1214 = getelementptr inbounds nuw i8, ptr %1209, i64 48
  %1215 = load i64, ptr %1214, align 8, !tbaa !49
  %1216 = icmp slt i64 %1211, %1215
  br i1 %1216, label %1217, label %__set_key_witness_string.exit437.threadthread-pre-split

1217:                                             ; preds = %1213
  %1218 = load ptr, ptr %1209, align 8, !tbaa !50
  %1219 = getelementptr inbounds nuw i8, ptr %1218, i64 %1211
  %1220 = load i8, ptr %1219, align 1, !tbaa !51
  %1221 = icmp eq i8 %1220, 1
  br i1 %1221, label %1222, label %__set_key_witness_string.exit437.threadthread-pre-split

1222:                                             ; preds = %1217
  %1223 = getelementptr inbounds nuw i8, ptr %1209, i64 16
  %1224 = load ptr, ptr %1223, align 8, !tbaa !54
  %1225 = getelementptr inbounds nuw i8, ptr %1209, i64 56
  %1226 = load i64, ptr %1225, align 8, !tbaa !55
  %1227 = mul i64 %1226, %1211
  %1228 = getelementptr inbounds i8, ptr %1224, i64 %1227
  %1229 = load ptr, ptr %1228, align 8
  %1230 = load i64, ptr %1229, align 8, !tbaa !67
  %1231 = load i64, ptr %1208, align 8, !tbaa !67
  %1232 = icmp eq i64 %1230, %1231
  br i1 %1232, label %1233, label %__set_key_witness_string.exit437.thread

1233:                                             ; preds = %1222
  %1234 = getelementptr inbounds nuw i8, ptr %1229, i64 16
  %1235 = load ptr, ptr %1234, align 8, !tbaa !64
  %1236 = getelementptr inbounds nuw i8, ptr %1208, i64 16
  %1237 = load ptr, ptr %1236, align 8, !tbaa !64
  br label %1238

1238:                                             ; preds = %1243, %1233
  %1239 = phi i64 [ 0, %1233 ], [ %1240, %1243 ]
  %1240 = add i64 %1239, 8
  %.not.not.i.not.not.not.i431.not.not.not.not = icmp sgt i64 %1240, %1230
  br i1 %.not.not.i.not.not.not.i431.not.not.not.not, label %1241, label %1243

1241:                                             ; preds = %1238
  %1242 = icmp slt i64 %1239, %1230
  br i1 %1242, label %.preheader.i.i433, label %buchar_assoc_value_addr.exit247

1243:                                             ; preds = %1238
  %1244 = getelementptr inbounds i8, ptr %1235, i64 %1239
  %1245 = load i64, ptr %1244, align 1
  %1246 = getelementptr inbounds i8, ptr %1237, i64 %1239
  %1247 = load i64, ptr %1246, align 1
  %1248 = icmp eq i64 %1245, %1247
  br i1 %1248, label %1238, label %__set_key_witness_string.exit437.threadthread-pre-split, !llvm.loop !68

1249:                                             ; preds = %.preheader.i.i433
  %1250 = add i64 %1252, 1
  %1251 = icmp eq i64 %1250, %1230
  br i1 %1251, label %buchar_assoc_value_addr.exit247, label %.preheader.i.i433, !llvm.loop !70

.preheader.i.i433:                                ; preds = %1241, %1249
  %1252 = phi i64 [ %1250, %1249 ], [ %1239, %1241 ]
  %1253 = getelementptr inbounds i8, ptr %1235, i64 %1252
  %1254 = load i8, ptr %1253, align 1, !tbaa !51
  %1255 = getelementptr inbounds i8, ptr %1237, i64 %1252
  %1256 = load i8, ptr %1255, align 1, !tbaa !51
  %1257 = icmp eq i8 %1254, %1256
  br i1 %1257, label %1249, label %__set_key_witness_string.exit437.threadthread-pre-split

__set_key_witness_string.exit437.threadthread-pre-split: ; preds = %1243, %.preheader.i.i433, %__arc_elem_witness_tuple_string_int.exit244, %1213, %1217
  %.pr = load i64, ptr %1208, align 8, !tbaa !67
  br label %__set_key_witness_string.exit437.thread

__set_key_witness_string.exit437.thread:          ; preds = %__set_key_witness_string.exit437.threadthread-pre-split, %1222
  %1258 = phi i64 [ %.pr, %__set_key_witness_string.exit437.threadthread-pre-split ], [ %1231, %1222 ]
  %1259 = getelementptr inbounds nuw i8, ptr %1208, i64 16
  %1260 = load ptr, ptr %1259, align 8, !tbaa !64
  %1261 = icmp sgt i64 %1258, 0
  br i1 %1261, label %1262, label %__set_key_witness_string.exit429

1262:                                             ; preds = %__set_key_witness_string.exit437.thread
  %1263 = and i64 %1258, 3
  %1264 = icmp samesign ult i64 %1258, 4
  br i1 %1264, label %1294, label %1265

1265:                                             ; preds = %1262
  %1266 = and i64 %1258, 9223372036854775804
  br label %1267

1267:                                             ; preds = %1267, %1265
  %1268 = phi i64 [ 0, %1265 ], [ %1290, %1267 ]
  %1269 = phi i64 [ -3750763034362895579, %1265 ], [ %1289, %1267 ]
  %1270 = getelementptr inbounds nuw i8, ptr %1260, i64 %1268
  %1271 = load i8, ptr %1270, align 1, !tbaa !51
  %1272 = zext i8 %1271 to i64
  %1273 = xor i64 %1269, %1272
  %1274 = mul i64 %1273, 1099511628211
  %1275 = getelementptr inbounds nuw i8, ptr %1270, i64 1
  %1276 = load i8, ptr %1275, align 1, !tbaa !51
  %1277 = zext i8 %1276 to i64
  %1278 = xor i64 %1274, %1277
  %1279 = mul i64 %1278, 1099511628211
  %1280 = getelementptr inbounds nuw i8, ptr %1270, i64 2
  %1281 = load i8, ptr %1280, align 1, !tbaa !51
  %1282 = zext i8 %1281 to i64
  %1283 = xor i64 %1279, %1282
  %1284 = mul i64 %1283, 1099511628211
  %1285 = getelementptr inbounds nuw i8, ptr %1270, i64 3
  %1286 = load i8, ptr %1285, align 1, !tbaa !51
  %1287 = zext i8 %1286 to i64
  %1288 = xor i64 %1284, %1287
  %1289 = mul i64 %1288, 1099511628211
  %1290 = add nuw nsw i64 %1268, 4
  %1291 = icmp eq i64 %1290, %1266
  br i1 %1291, label %1292, label %1267, !llvm.loop !71

1292:                                             ; preds = %1267
  %1293 = icmp eq i64 %1263, 0
  br i1 %1293, label %__set_key_witness_string.exit429, label %1294

1294:                                             ; preds = %1292, %1262
  %1295 = phi i64 [ 0, %1262 ], [ %1266, %1292 ]
  %1296 = phi i64 [ -3750763034362895579, %1262 ], [ %1289, %1292 ]
  %1297 = icmp ne i64 %1263, 0
  call void @llvm.assume(i1 %1297)
  br label %1298

1298:                                             ; preds = %1298, %1294
  %1299 = phi i64 [ %1307, %1298 ], [ %1295, %1294 ]
  %1300 = phi i64 [ %1306, %1298 ], [ %1296, %1294 ]
  %1301 = phi i64 [ %1308, %1298 ], [ 0, %1294 ]
  %1302 = getelementptr inbounds nuw i8, ptr %1260, i64 %1299
  %1303 = load i8, ptr %1302, align 1, !tbaa !51
  %1304 = zext i8 %1303 to i64
  %1305 = xor i64 %1300, %1304
  %1306 = mul i64 %1305, 1099511628211
  %1307 = add nuw nsw i64 %1299, 1
  %1308 = add nuw nsw i64 %1301, 1
  %1309 = icmp eq i64 %1308, %1263
  br i1 %1309, label %__set_key_witness_string.exit429, label %1298, !llvm.loop !72

__set_key_witness_string.exit429:                 ; preds = %1298, %__set_key_witness_string.exit437.thread, %1292
  %1310 = phi i64 [ -3750763034362895579, %__set_key_witness_string.exit437.thread ], [ %1289, %1292 ], [ %1306, %1298 ]
  %1311 = xor i64 %1310, -3750763034362895579
  %1312 = mul i64 %1311, 1099511628211
  %1313 = getelementptr inbounds nuw i8, ptr %1209, i64 48
  %1314 = load i64, ptr %1313, align 8, !tbaa !49
  %1315 = icmp eq i64 %1314, 0
  br i1 %1315, label %.loopexit.i245, label %1316

1316:                                             ; preds = %__set_key_witness_string.exit429
  %1317 = add i64 %1314, -1
  %1318 = getelementptr inbounds nuw i8, ptr %1209, i64 16
  %1319 = getelementptr inbounds nuw i8, ptr %1209, i64 8
  %1320 = getelementptr inbounds nuw i8, ptr %1209, i64 56
  %1321 = load ptr, ptr %1209, align 8, !tbaa !50
  br label %1322

1322:                                             ; preds = %__set_key_witness_string.exit.thread, %1316
  %1323 = phi i64 [ %1312, %1316 ], [ %1362, %__set_key_witness_string.exit.thread ]
  %1324 = and i64 %1323, %1317
  %1325 = getelementptr inbounds i8, ptr %1321, i64 %1324
  %1326 = load i8, ptr %1325, align 1, !tbaa !51
  switch i8 %1326, label %__set_key_witness_string.exit.thread [
    i8 0, label %.loopexit.i245
    i8 1, label %1327
  ]

1327:                                             ; preds = %1322
  %1328 = load ptr, ptr %1319, align 8, !tbaa !52
  %1329 = getelementptr inbounds i64, ptr %1328, i64 %1324
  %1330 = load i64, ptr %1329, align 8, !tbaa !53
  %1331 = icmp eq i64 %1330, %1312
  br i1 %1331, label %1332, label %__set_key_witness_string.exit.thread

1332:                                             ; preds = %1327
  %1333 = load ptr, ptr %1318, align 8, !tbaa !54
  %1334 = load i64, ptr %1320, align 8, !tbaa !55
  %1335 = mul i64 %1334, %1324
  %1336 = getelementptr inbounds i8, ptr %1333, i64 %1335
  %1337 = load ptr, ptr %1336, align 8
  %1338 = load i64, ptr %1337, align 8, !tbaa !67
  %1339 = icmp eq i64 %1338, %1258
  br i1 %1339, label %1340, label %__set_key_witness_string.exit.thread

1340:                                             ; preds = %1332
  %1341 = getelementptr inbounds nuw i8, ptr %1337, i64 16
  %1342 = load ptr, ptr %1341, align 8, !tbaa !64
  br label %1343

1343:                                             ; preds = %1348, %1340
  %1344 = phi i64 [ 0, %1340 ], [ %1345, %1348 ]
  %1345 = add i64 %1344, 8
  %.not.not.i.not.not.not.i.not.not.not.not = icmp sgt i64 %1345, %1258
  br i1 %.not.not.i.not.not.not.i.not.not.not.not, label %1346, label %1348

1346:                                             ; preds = %1343
  %1347 = icmp slt i64 %1344, %1258
  br i1 %1347, label %.preheader.i.i, label %__set_key_witness_string.exit

1348:                                             ; preds = %1343
  %1349 = getelementptr inbounds i8, ptr %1342, i64 %1344
  %1350 = load i64, ptr %1349, align 1
  %1351 = getelementptr inbounds i8, ptr %1260, i64 %1344
  %1352 = load i64, ptr %1351, align 1
  %1353 = icmp eq i64 %1350, %1352
  br i1 %1353, label %1343, label %__set_key_witness_string.exit.thread, !llvm.loop !68

1354:                                             ; preds = %.preheader.i.i
  %1355 = add i64 %1356, 1
  %.not778.not.not = icmp eq i64 %1355, %1258
  br i1 %.not778.not.not, label %__set_key_witness_string.exit, label %.preheader.i.i, !llvm.loop !70

.preheader.i.i:                                   ; preds = %1346, %1354
  %1356 = phi i64 [ %1355, %1354 ], [ %1344, %1346 ]
  %1357 = getelementptr inbounds i8, ptr %1342, i64 %1356
  %1358 = load i8, ptr %1357, align 1, !tbaa !51
  %1359 = getelementptr inbounds i8, ptr %1260, i64 %1356
  %1360 = load i8, ptr %1359, align 1, !tbaa !51
  %1361 = icmp eq i8 %1358, %1360
  br i1 %1361, label %1354, label %__set_key_witness_string.exit.thread

__set_key_witness_string.exit.thread:             ; preds = %1348, %.preheader.i.i, %1332, %1327, %1322
  %1362 = add nuw i64 %1324, 1
  br label %1322, !llvm.loop !61

__set_key_witness_string.exit:                    ; preds = %1346, %1354
  %1363 = icmp slt i64 %1324, 0
  br i1 %1363, label %.loopexit.i245, label %buchar_assoc_value_addr.exit247

.loopexit.i245:                                   ; preds = %1322, %__set_key_witness_string.exit, %__set_key_witness_string.exit429
  call fastcc void @assoc_missing_error()
  unreachable

buchar_assoc_value_addr.exit247:                  ; preds = %1249, %1241, %__set_key_witness_string.exit
  %1364 = phi i64 [ %1324, %__set_key_witness_string.exit ], [ %1211, %1241 ], [ %1211, %1249 ]
  %1365 = getelementptr inbounds nuw i8, ptr %1209, i64 24
  %1366 = load ptr, ptr %1365, align 8, !tbaa !62
  %1367 = getelementptr inbounds nuw i8, ptr %1209, i64 64
  %1368 = load i64, ptr %1367, align 8, !tbaa !63
  %1369 = mul i64 %1368, %1364
  %1370 = getelementptr inbounds i8, ptr %1366, i64 %1369
  %1371 = load i64, ptr %1370, align 4
  %1372 = call ptr @buchar_string_from_literal(ptr nonnull @.str.lit.368, i64 1)
  %1373 = load ptr, ptr @__bucle.src.7.literal, align 8
  %1374 = getelementptr inbounds nuw i8, ptr %1373, i64 96
  %1375 = load i64, ptr %1374, align 8, !tbaa !60
  store i64 -1, ptr %1374, align 8, !tbaa !60
  %1376 = icmp sgt i64 %1375, -1
  br i1 %1376, label %1377, label %__set_key_witness_string.exit456.threadthread-pre-split

1377:                                             ; preds = %buchar_assoc_value_addr.exit247
  %1378 = getelementptr inbounds nuw i8, ptr %1373, i64 48
  %1379 = load i64, ptr %1378, align 8, !tbaa !49
  %1380 = icmp slt i64 %1375, %1379
  br i1 %1380, label %1381, label %__set_key_witness_string.exit456.threadthread-pre-split

1381:                                             ; preds = %1377
  %1382 = load ptr, ptr %1373, align 8, !tbaa !50
  %1383 = getelementptr inbounds nuw i8, ptr %1382, i64 %1375
  %1384 = load i8, ptr %1383, align 1, !tbaa !51
  %1385 = icmp eq i8 %1384, 1
  br i1 %1385, label %1386, label %__set_key_witness_string.exit456.threadthread-pre-split

1386:                                             ; preds = %1381
  %1387 = getelementptr inbounds nuw i8, ptr %1373, i64 16
  %1388 = load ptr, ptr %1387, align 8, !tbaa !54
  %1389 = getelementptr inbounds nuw i8, ptr %1373, i64 56
  %1390 = load i64, ptr %1389, align 8, !tbaa !55
  %1391 = mul i64 %1390, %1375
  %1392 = getelementptr inbounds i8, ptr %1388, i64 %1391
  %1393 = load ptr, ptr %1392, align 8
  %1394 = load i64, ptr %1393, align 8, !tbaa !67
  %1395 = load i64, ptr %1372, align 8, !tbaa !67
  %1396 = icmp eq i64 %1394, %1395
  br i1 %1396, label %1397, label %__set_key_witness_string.exit456.thread

1397:                                             ; preds = %1386
  %1398 = getelementptr inbounds nuw i8, ptr %1393, i64 16
  %1399 = load ptr, ptr %1398, align 8, !tbaa !64
  %1400 = getelementptr inbounds nuw i8, ptr %1372, i64 16
  %1401 = load ptr, ptr %1400, align 8, !tbaa !64
  br label %1402

1402:                                             ; preds = %1407, %1397
  %1403 = phi i64 [ 0, %1397 ], [ %1404, %1407 ]
  %1404 = add i64 %1403, 8
  %.not.not.i.not.not.not.i450.not.not.not.not = icmp sgt i64 %1404, %1394
  br i1 %.not.not.i.not.not.not.i450.not.not.not.not, label %1405, label %1407

1405:                                             ; preds = %1402
  %1406 = icmp slt i64 %1403, %1394
  br i1 %1406, label %.preheader.i.i452, label %buchar_assoc_value_addr.exit250

1407:                                             ; preds = %1402
  %1408 = getelementptr inbounds i8, ptr %1399, i64 %1403
  %1409 = load i64, ptr %1408, align 1
  %1410 = getelementptr inbounds i8, ptr %1401, i64 %1403
  %1411 = load i64, ptr %1410, align 1
  %1412 = icmp eq i64 %1409, %1411
  br i1 %1412, label %1402, label %__set_key_witness_string.exit456.threadthread-pre-split, !llvm.loop !68

1413:                                             ; preds = %.preheader.i.i452
  %1414 = add i64 %1416, 1
  %1415 = icmp eq i64 %1414, %1394
  br i1 %1415, label %buchar_assoc_value_addr.exit250, label %.preheader.i.i452, !llvm.loop !70

.preheader.i.i452:                                ; preds = %1405, %1413
  %1416 = phi i64 [ %1414, %1413 ], [ %1403, %1405 ]
  %1417 = getelementptr inbounds i8, ptr %1399, i64 %1416
  %1418 = load i8, ptr %1417, align 1, !tbaa !51
  %1419 = getelementptr inbounds i8, ptr %1401, i64 %1416
  %1420 = load i8, ptr %1419, align 1, !tbaa !51
  %1421 = icmp eq i8 %1418, %1420
  br i1 %1421, label %1413, label %__set_key_witness_string.exit456.threadthread-pre-split

__set_key_witness_string.exit456.threadthread-pre-split: ; preds = %1407, %.preheader.i.i452, %buchar_assoc_value_addr.exit247, %1377, %1381
  %.pr546 = load i64, ptr %1372, align 8, !tbaa !67
  br label %__set_key_witness_string.exit456.thread

__set_key_witness_string.exit456.thread:          ; preds = %__set_key_witness_string.exit456.threadthread-pre-split, %1386
  %1422 = phi i64 [ %.pr546, %__set_key_witness_string.exit456.threadthread-pre-split ], [ %1395, %1386 ]
  %1423 = getelementptr inbounds nuw i8, ptr %1372, i64 16
  %1424 = load ptr, ptr %1423, align 8, !tbaa !64
  %1425 = icmp sgt i64 %1422, 0
  br i1 %1425, label %1426, label %__set_key_witness_string.exit448

1426:                                             ; preds = %__set_key_witness_string.exit456.thread
  %1427 = and i64 %1422, 3
  %1428 = icmp samesign ult i64 %1422, 4
  br i1 %1428, label %1458, label %1429

1429:                                             ; preds = %1426
  %1430 = and i64 %1422, 9223372036854775804
  br label %1431

1431:                                             ; preds = %1431, %1429
  %1432 = phi i64 [ 0, %1429 ], [ %1454, %1431 ]
  %1433 = phi i64 [ -3750763034362895579, %1429 ], [ %1453, %1431 ]
  %1434 = getelementptr inbounds nuw i8, ptr %1424, i64 %1432
  %1435 = load i8, ptr %1434, align 1, !tbaa !51
  %1436 = zext i8 %1435 to i64
  %1437 = xor i64 %1433, %1436
  %1438 = mul i64 %1437, 1099511628211
  %1439 = getelementptr inbounds nuw i8, ptr %1434, i64 1
  %1440 = load i8, ptr %1439, align 1, !tbaa !51
  %1441 = zext i8 %1440 to i64
  %1442 = xor i64 %1438, %1441
  %1443 = mul i64 %1442, 1099511628211
  %1444 = getelementptr inbounds nuw i8, ptr %1434, i64 2
  %1445 = load i8, ptr %1444, align 1, !tbaa !51
  %1446 = zext i8 %1445 to i64
  %1447 = xor i64 %1443, %1446
  %1448 = mul i64 %1447, 1099511628211
  %1449 = getelementptr inbounds nuw i8, ptr %1434, i64 3
  %1450 = load i8, ptr %1449, align 1, !tbaa !51
  %1451 = zext i8 %1450 to i64
  %1452 = xor i64 %1448, %1451
  %1453 = mul i64 %1452, 1099511628211
  %1454 = add nuw nsw i64 %1432, 4
  %1455 = icmp eq i64 %1454, %1430
  br i1 %1455, label %1456, label %1431, !llvm.loop !71

1456:                                             ; preds = %1431
  %1457 = icmp eq i64 %1427, 0
  br i1 %1457, label %__set_key_witness_string.exit448, label %1458

1458:                                             ; preds = %1456, %1426
  %1459 = phi i64 [ 0, %1426 ], [ %1430, %1456 ]
  %1460 = phi i64 [ -3750763034362895579, %1426 ], [ %1453, %1456 ]
  %1461 = icmp ne i64 %1427, 0
  call void @llvm.assume(i1 %1461)
  br label %1462

1462:                                             ; preds = %1462, %1458
  %1463 = phi i64 [ %1471, %1462 ], [ %1459, %1458 ]
  %1464 = phi i64 [ %1470, %1462 ], [ %1460, %1458 ]
  %1465 = phi i64 [ %1472, %1462 ], [ 0, %1458 ]
  %1466 = getelementptr inbounds nuw i8, ptr %1424, i64 %1463
  %1467 = load i8, ptr %1466, align 1, !tbaa !51
  %1468 = zext i8 %1467 to i64
  %1469 = xor i64 %1464, %1468
  %1470 = mul i64 %1469, 1099511628211
  %1471 = add nuw nsw i64 %1463, 1
  %1472 = add nuw nsw i64 %1465, 1
  %1473 = icmp eq i64 %1472, %1427
  br i1 %1473, label %__set_key_witness_string.exit448, label %1462, !llvm.loop !72

__set_key_witness_string.exit448:                 ; preds = %1462, %__set_key_witness_string.exit456.thread, %1456
  %1474 = phi i64 [ -3750763034362895579, %__set_key_witness_string.exit456.thread ], [ %1453, %1456 ], [ %1470, %1462 ]
  %1475 = xor i64 %1474, -3750763034362895579
  %1476 = mul i64 %1475, 1099511628211
  %1477 = getelementptr inbounds nuw i8, ptr %1373, i64 48
  %1478 = load i64, ptr %1477, align 8, !tbaa !49
  %1479 = icmp eq i64 %1478, 0
  br i1 %1479, label %.loopexit.i248, label %1480

1480:                                             ; preds = %__set_key_witness_string.exit448
  %1481 = add i64 %1478, -1
  %1482 = getelementptr inbounds nuw i8, ptr %1373, i64 16
  %1483 = getelementptr inbounds nuw i8, ptr %1373, i64 8
  %1484 = getelementptr inbounds nuw i8, ptr %1373, i64 56
  %1485 = load ptr, ptr %1373, align 8, !tbaa !50
  br label %1486

1486:                                             ; preds = %__set_key_witness_string.exit445.thread, %1480
  %1487 = phi i64 [ %1476, %1480 ], [ %1526, %__set_key_witness_string.exit445.thread ]
  %1488 = and i64 %1487, %1481
  %1489 = getelementptr inbounds i8, ptr %1485, i64 %1488
  %1490 = load i8, ptr %1489, align 1, !tbaa !51
  switch i8 %1490, label %__set_key_witness_string.exit445.thread [
    i8 0, label %.loopexit.i248
    i8 1, label %1491
  ]

1491:                                             ; preds = %1486
  %1492 = load ptr, ptr %1483, align 8, !tbaa !52
  %1493 = getelementptr inbounds i64, ptr %1492, i64 %1488
  %1494 = load i64, ptr %1493, align 8, !tbaa !53
  %1495 = icmp eq i64 %1494, %1476
  br i1 %1495, label %1496, label %__set_key_witness_string.exit445.thread

1496:                                             ; preds = %1491
  %1497 = load ptr, ptr %1482, align 8, !tbaa !54
  %1498 = load i64, ptr %1484, align 8, !tbaa !55
  %1499 = mul i64 %1498, %1488
  %1500 = getelementptr inbounds i8, ptr %1497, i64 %1499
  %1501 = load ptr, ptr %1500, align 8
  %1502 = load i64, ptr %1501, align 8, !tbaa !67
  %1503 = icmp eq i64 %1502, %1422
  br i1 %1503, label %1504, label %__set_key_witness_string.exit445.thread

1504:                                             ; preds = %1496
  %1505 = getelementptr inbounds nuw i8, ptr %1501, i64 16
  %1506 = load ptr, ptr %1505, align 8, !tbaa !64
  br label %1507

1507:                                             ; preds = %1512, %1504
  %1508 = phi i64 [ 0, %1504 ], [ %1509, %1512 ]
  %1509 = add i64 %1508, 8
  %.not.not.i.not.not.not.i439.not.not.not.not = icmp sgt i64 %1509, %1422
  br i1 %.not.not.i.not.not.not.i439.not.not.not.not, label %1510, label %1512

1510:                                             ; preds = %1507
  %1511 = icmp slt i64 %1508, %1422
  br i1 %1511, label %.preheader.i.i441, label %__set_key_witness_string.exit445

1512:                                             ; preds = %1507
  %1513 = getelementptr inbounds i8, ptr %1506, i64 %1508
  %1514 = load i64, ptr %1513, align 1
  %1515 = getelementptr inbounds i8, ptr %1424, i64 %1508
  %1516 = load i64, ptr %1515, align 1
  %1517 = icmp eq i64 %1514, %1516
  br i1 %1517, label %1507, label %__set_key_witness_string.exit445.thread, !llvm.loop !68

1518:                                             ; preds = %.preheader.i.i441
  %1519 = add i64 %1520, 1
  %.not779.not.not = icmp eq i64 %1519, %1422
  br i1 %.not779.not.not, label %__set_key_witness_string.exit445, label %.preheader.i.i441, !llvm.loop !70

.preheader.i.i441:                                ; preds = %1510, %1518
  %1520 = phi i64 [ %1519, %1518 ], [ %1508, %1510 ]
  %1521 = getelementptr inbounds i8, ptr %1506, i64 %1520
  %1522 = load i8, ptr %1521, align 1, !tbaa !51
  %1523 = getelementptr inbounds i8, ptr %1424, i64 %1520
  %1524 = load i8, ptr %1523, align 1, !tbaa !51
  %1525 = icmp eq i8 %1522, %1524
  br i1 %1525, label %1518, label %__set_key_witness_string.exit445.thread

__set_key_witness_string.exit445.thread:          ; preds = %1512, %.preheader.i.i441, %1496, %1491, %1486
  %1526 = add nuw i64 %1488, 1
  br label %1486, !llvm.loop !61

__set_key_witness_string.exit445:                 ; preds = %1510, %1518
  %1527 = icmp slt i64 %1488, 0
  br i1 %1527, label %.loopexit.i248, label %buchar_assoc_value_addr.exit250

.loopexit.i248:                                   ; preds = %1486, %__set_key_witness_string.exit445, %__set_key_witness_string.exit448
  call fastcc void @assoc_missing_error()
  unreachable

buchar_assoc_value_addr.exit250:                  ; preds = %1413, %1405, %__set_key_witness_string.exit445
  %1528 = phi i64 [ %1488, %__set_key_witness_string.exit445 ], [ %1375, %1405 ], [ %1375, %1413 ]
  %1529 = getelementptr inbounds nuw i8, ptr %1373, i64 24
  %1530 = load ptr, ptr %1529, align 8, !tbaa !62
  %1531 = getelementptr inbounds nuw i8, ptr %1373, i64 64
  %1532 = load i64, ptr %1531, align 8, !tbaa !63
  %1533 = mul i64 %1532, %1528
  %1534 = getelementptr inbounds i8, ptr %1530, i64 %1533
  %1535 = load i64, ptr %1534, align 4
  %1536 = add i64 %1535, %1371
  %1537 = call ptr @buchar_string_from_literal(ptr nonnull @.str.lit.378, i64 1)
  %1538 = load ptr, ptr @__bucle.src.8.explicit, align 8
  %1539 = getelementptr inbounds nuw i8, ptr %1538, i64 96
  %1540 = load i64, ptr %1539, align 8, !tbaa !60
  store i64 -1, ptr %1539, align 8, !tbaa !60
  %1541 = icmp sgt i64 %1540, -1
  br i1 %1541, label %1542, label %__set_key_witness_string.exit475.threadthread-pre-split

1542:                                             ; preds = %buchar_assoc_value_addr.exit250
  %1543 = getelementptr inbounds nuw i8, ptr %1538, i64 48
  %1544 = load i64, ptr %1543, align 8, !tbaa !49
  %1545 = icmp slt i64 %1540, %1544
  br i1 %1545, label %1546, label %__set_key_witness_string.exit475.threadthread-pre-split

1546:                                             ; preds = %1542
  %1547 = load ptr, ptr %1538, align 8, !tbaa !50
  %1548 = getelementptr inbounds nuw i8, ptr %1547, i64 %1540
  %1549 = load i8, ptr %1548, align 1, !tbaa !51
  %1550 = icmp eq i8 %1549, 1
  br i1 %1550, label %1551, label %__set_key_witness_string.exit475.threadthread-pre-split

1551:                                             ; preds = %1546
  %1552 = getelementptr inbounds nuw i8, ptr %1538, i64 16
  %1553 = load ptr, ptr %1552, align 8, !tbaa !54
  %1554 = getelementptr inbounds nuw i8, ptr %1538, i64 56
  %1555 = load i64, ptr %1554, align 8, !tbaa !55
  %1556 = mul i64 %1555, %1540
  %1557 = getelementptr inbounds i8, ptr %1553, i64 %1556
  %1558 = load ptr, ptr %1557, align 8
  %1559 = load i64, ptr %1558, align 8, !tbaa !67
  %1560 = load i64, ptr %1537, align 8, !tbaa !67
  %1561 = icmp eq i64 %1559, %1560
  br i1 %1561, label %1562, label %__set_key_witness_string.exit475.thread

1562:                                             ; preds = %1551
  %1563 = getelementptr inbounds nuw i8, ptr %1558, i64 16
  %1564 = load ptr, ptr %1563, align 8, !tbaa !64
  %1565 = getelementptr inbounds nuw i8, ptr %1537, i64 16
  %1566 = load ptr, ptr %1565, align 8, !tbaa !64
  br label %1567

1567:                                             ; preds = %1572, %1562
  %1568 = phi i64 [ 0, %1562 ], [ %1569, %1572 ]
  %1569 = add i64 %1568, 8
  %.not.not.i.not.not.not.i469.not.not.not.not = icmp sgt i64 %1569, %1559
  br i1 %.not.not.i.not.not.not.i469.not.not.not.not, label %1570, label %1572

1570:                                             ; preds = %1567
  %1571 = icmp slt i64 %1568, %1559
  br i1 %1571, label %.preheader.i.i471, label %buchar_assoc_value_addr.exit253

1572:                                             ; preds = %1567
  %1573 = getelementptr inbounds i8, ptr %1564, i64 %1568
  %1574 = load i64, ptr %1573, align 1
  %1575 = getelementptr inbounds i8, ptr %1566, i64 %1568
  %1576 = load i64, ptr %1575, align 1
  %1577 = icmp eq i64 %1574, %1576
  br i1 %1577, label %1567, label %__set_key_witness_string.exit475.threadthread-pre-split, !llvm.loop !68

1578:                                             ; preds = %.preheader.i.i471
  %1579 = add i64 %1581, 1
  %1580 = icmp eq i64 %1579, %1559
  br i1 %1580, label %buchar_assoc_value_addr.exit253, label %.preheader.i.i471, !llvm.loop !70

.preheader.i.i471:                                ; preds = %1570, %1578
  %1581 = phi i64 [ %1579, %1578 ], [ %1568, %1570 ]
  %1582 = getelementptr inbounds i8, ptr %1564, i64 %1581
  %1583 = load i8, ptr %1582, align 1, !tbaa !51
  %1584 = getelementptr inbounds i8, ptr %1566, i64 %1581
  %1585 = load i8, ptr %1584, align 1, !tbaa !51
  %1586 = icmp eq i8 %1583, %1585
  br i1 %1586, label %1578, label %__set_key_witness_string.exit475.threadthread-pre-split

__set_key_witness_string.exit475.threadthread-pre-split: ; preds = %1572, %.preheader.i.i471, %buchar_assoc_value_addr.exit250, %1542, %1546
  %.pr547 = load i64, ptr %1537, align 8, !tbaa !67
  br label %__set_key_witness_string.exit475.thread

__set_key_witness_string.exit475.thread:          ; preds = %__set_key_witness_string.exit475.threadthread-pre-split, %1551
  %1587 = phi i64 [ %.pr547, %__set_key_witness_string.exit475.threadthread-pre-split ], [ %1560, %1551 ]
  %1588 = getelementptr inbounds nuw i8, ptr %1537, i64 16
  %1589 = load ptr, ptr %1588, align 8, !tbaa !64
  %1590 = icmp sgt i64 %1587, 0
  br i1 %1590, label %1591, label %__set_key_witness_string.exit467

1591:                                             ; preds = %__set_key_witness_string.exit475.thread
  %1592 = and i64 %1587, 3
  %1593 = icmp samesign ult i64 %1587, 4
  br i1 %1593, label %1623, label %1594

1594:                                             ; preds = %1591
  %1595 = and i64 %1587, 9223372036854775804
  br label %1596

1596:                                             ; preds = %1596, %1594
  %1597 = phi i64 [ 0, %1594 ], [ %1619, %1596 ]
  %1598 = phi i64 [ -3750763034362895579, %1594 ], [ %1618, %1596 ]
  %1599 = getelementptr inbounds nuw i8, ptr %1589, i64 %1597
  %1600 = load i8, ptr %1599, align 1, !tbaa !51
  %1601 = zext i8 %1600 to i64
  %1602 = xor i64 %1598, %1601
  %1603 = mul i64 %1602, 1099511628211
  %1604 = getelementptr inbounds nuw i8, ptr %1599, i64 1
  %1605 = load i8, ptr %1604, align 1, !tbaa !51
  %1606 = zext i8 %1605 to i64
  %1607 = xor i64 %1603, %1606
  %1608 = mul i64 %1607, 1099511628211
  %1609 = getelementptr inbounds nuw i8, ptr %1599, i64 2
  %1610 = load i8, ptr %1609, align 1, !tbaa !51
  %1611 = zext i8 %1610 to i64
  %1612 = xor i64 %1608, %1611
  %1613 = mul i64 %1612, 1099511628211
  %1614 = getelementptr inbounds nuw i8, ptr %1599, i64 3
  %1615 = load i8, ptr %1614, align 1, !tbaa !51
  %1616 = zext i8 %1615 to i64
  %1617 = xor i64 %1613, %1616
  %1618 = mul i64 %1617, 1099511628211
  %1619 = add nuw nsw i64 %1597, 4
  %1620 = icmp eq i64 %1619, %1595
  br i1 %1620, label %1621, label %1596, !llvm.loop !71

1621:                                             ; preds = %1596
  %1622 = icmp eq i64 %1592, 0
  br i1 %1622, label %__set_key_witness_string.exit467, label %1623

1623:                                             ; preds = %1621, %1591
  %1624 = phi i64 [ 0, %1591 ], [ %1595, %1621 ]
  %1625 = phi i64 [ -3750763034362895579, %1591 ], [ %1618, %1621 ]
  %1626 = icmp ne i64 %1592, 0
  call void @llvm.assume(i1 %1626)
  br label %1627

1627:                                             ; preds = %1627, %1623
  %1628 = phi i64 [ %1636, %1627 ], [ %1624, %1623 ]
  %1629 = phi i64 [ %1635, %1627 ], [ %1625, %1623 ]
  %1630 = phi i64 [ %1637, %1627 ], [ 0, %1623 ]
  %1631 = getelementptr inbounds nuw i8, ptr %1589, i64 %1628
  %1632 = load i8, ptr %1631, align 1, !tbaa !51
  %1633 = zext i8 %1632 to i64
  %1634 = xor i64 %1629, %1633
  %1635 = mul i64 %1634, 1099511628211
  %1636 = add nuw nsw i64 %1628, 1
  %1637 = add nuw nsw i64 %1630, 1
  %1638 = icmp eq i64 %1637, %1592
  br i1 %1638, label %__set_key_witness_string.exit467, label %1627, !llvm.loop !72

__set_key_witness_string.exit467:                 ; preds = %1627, %__set_key_witness_string.exit475.thread, %1621
  %1639 = phi i64 [ -3750763034362895579, %__set_key_witness_string.exit475.thread ], [ %1618, %1621 ], [ %1635, %1627 ]
  %1640 = xor i64 %1639, -3750763034362895579
  %1641 = mul i64 %1640, 1099511628211
  %1642 = getelementptr inbounds nuw i8, ptr %1538, i64 48
  %1643 = load i64, ptr %1642, align 8, !tbaa !49
  %1644 = icmp eq i64 %1643, 0
  br i1 %1644, label %.loopexit.i251, label %1645

1645:                                             ; preds = %__set_key_witness_string.exit467
  %1646 = add i64 %1643, -1
  %1647 = getelementptr inbounds nuw i8, ptr %1538, i64 16
  %1648 = getelementptr inbounds nuw i8, ptr %1538, i64 8
  %1649 = getelementptr inbounds nuw i8, ptr %1538, i64 56
  %1650 = load ptr, ptr %1538, align 8, !tbaa !50
  br label %1651

1651:                                             ; preds = %__set_key_witness_string.exit464.thread, %1645
  %1652 = phi i64 [ %1641, %1645 ], [ %1691, %__set_key_witness_string.exit464.thread ]
  %1653 = and i64 %1652, %1646
  %1654 = getelementptr inbounds i8, ptr %1650, i64 %1653
  %1655 = load i8, ptr %1654, align 1, !tbaa !51
  switch i8 %1655, label %__set_key_witness_string.exit464.thread [
    i8 0, label %.loopexit.i251
    i8 1, label %1656
  ]

1656:                                             ; preds = %1651
  %1657 = load ptr, ptr %1648, align 8, !tbaa !52
  %1658 = getelementptr inbounds i64, ptr %1657, i64 %1653
  %1659 = load i64, ptr %1658, align 8, !tbaa !53
  %1660 = icmp eq i64 %1659, %1641
  br i1 %1660, label %1661, label %__set_key_witness_string.exit464.thread

1661:                                             ; preds = %1656
  %1662 = load ptr, ptr %1647, align 8, !tbaa !54
  %1663 = load i64, ptr %1649, align 8, !tbaa !55
  %1664 = mul i64 %1663, %1653
  %1665 = getelementptr inbounds i8, ptr %1662, i64 %1664
  %1666 = load ptr, ptr %1665, align 8
  %1667 = load i64, ptr %1666, align 8, !tbaa !67
  %1668 = icmp eq i64 %1667, %1587
  br i1 %1668, label %1669, label %__set_key_witness_string.exit464.thread

1669:                                             ; preds = %1661
  %1670 = getelementptr inbounds nuw i8, ptr %1666, i64 16
  %1671 = load ptr, ptr %1670, align 8, !tbaa !64
  br label %1672

1672:                                             ; preds = %1677, %1669
  %1673 = phi i64 [ 0, %1669 ], [ %1674, %1677 ]
  %1674 = add i64 %1673, 8
  %.not.not.i.not.not.not.i458.not.not.not.not = icmp sgt i64 %1674, %1587
  br i1 %.not.not.i.not.not.not.i458.not.not.not.not, label %1675, label %1677

1675:                                             ; preds = %1672
  %1676 = icmp slt i64 %1673, %1587
  br i1 %1676, label %.preheader.i.i460, label %__set_key_witness_string.exit464

1677:                                             ; preds = %1672
  %1678 = getelementptr inbounds i8, ptr %1671, i64 %1673
  %1679 = load i64, ptr %1678, align 1
  %1680 = getelementptr inbounds i8, ptr %1589, i64 %1673
  %1681 = load i64, ptr %1680, align 1
  %1682 = icmp eq i64 %1679, %1681
  br i1 %1682, label %1672, label %__set_key_witness_string.exit464.thread, !llvm.loop !68

1683:                                             ; preds = %.preheader.i.i460
  %1684 = add i64 %1685, 1
  %.not780.not.not = icmp eq i64 %1684, %1587
  br i1 %.not780.not.not, label %__set_key_witness_string.exit464, label %.preheader.i.i460, !llvm.loop !70

.preheader.i.i460:                                ; preds = %1675, %1683
  %1685 = phi i64 [ %1684, %1683 ], [ %1673, %1675 ]
  %1686 = getelementptr inbounds i8, ptr %1671, i64 %1685
  %1687 = load i8, ptr %1686, align 1, !tbaa !51
  %1688 = getelementptr inbounds i8, ptr %1589, i64 %1685
  %1689 = load i8, ptr %1688, align 1, !tbaa !51
  %1690 = icmp eq i8 %1687, %1689
  br i1 %1690, label %1683, label %__set_key_witness_string.exit464.thread

__set_key_witness_string.exit464.thread:          ; preds = %1677, %.preheader.i.i460, %1661, %1656, %1651
  %1691 = add nuw i64 %1653, 1
  br label %1651, !llvm.loop !61

__set_key_witness_string.exit464:                 ; preds = %1675, %1683
  %1692 = icmp slt i64 %1653, 0
  br i1 %1692, label %.loopexit.i251, label %buchar_assoc_value_addr.exit253

.loopexit.i251:                                   ; preds = %1651, %__set_key_witness_string.exit464, %__set_key_witness_string.exit467
  call fastcc void @assoc_missing_error()
  unreachable

buchar_assoc_value_addr.exit253:                  ; preds = %1578, %1570, %__set_key_witness_string.exit464
  %1693 = phi i64 [ %1653, %__set_key_witness_string.exit464 ], [ %1540, %1570 ], [ %1540, %1578 ]
  %1694 = getelementptr inbounds nuw i8, ptr %1538, i64 24
  %1695 = load ptr, ptr %1694, align 8, !tbaa !62
  %1696 = getelementptr inbounds nuw i8, ptr %1538, i64 64
  %1697 = load i64, ptr %1696, align 8, !tbaa !63
  %1698 = mul i64 %1697, %1693
  %1699 = getelementptr inbounds i8, ptr %1695, i64 %1698
  %1700 = load i64, ptr %1699, align 4
  %1701 = call ptr @buchar_string_from_literal(ptr nonnull @.str.lit.387, i64 1)
  %1702 = load ptr, ptr @__bucle.src.8.explicit, align 8
  %1703 = getelementptr inbounds nuw i8, ptr %1702, i64 96
  %1704 = load i64, ptr %1703, align 8, !tbaa !60
  store i64 -1, ptr %1703, align 8, !tbaa !60
  %1705 = icmp sgt i64 %1704, -1
  br i1 %1705, label %1706, label %__set_key_witness_string.exit494.threadthread-pre-split

1706:                                             ; preds = %buchar_assoc_value_addr.exit253
  %1707 = getelementptr inbounds nuw i8, ptr %1702, i64 48
  %1708 = load i64, ptr %1707, align 8, !tbaa !49
  %1709 = icmp slt i64 %1704, %1708
  br i1 %1709, label %1710, label %__set_key_witness_string.exit494.threadthread-pre-split

1710:                                             ; preds = %1706
  %1711 = load ptr, ptr %1702, align 8, !tbaa !50
  %1712 = getelementptr inbounds nuw i8, ptr %1711, i64 %1704
  %1713 = load i8, ptr %1712, align 1, !tbaa !51
  %1714 = icmp eq i8 %1713, 1
  br i1 %1714, label %1715, label %__set_key_witness_string.exit494.threadthread-pre-split

1715:                                             ; preds = %1710
  %1716 = getelementptr inbounds nuw i8, ptr %1702, i64 16
  %1717 = load ptr, ptr %1716, align 8, !tbaa !54
  %1718 = getelementptr inbounds nuw i8, ptr %1702, i64 56
  %1719 = load i64, ptr %1718, align 8, !tbaa !55
  %1720 = mul i64 %1719, %1704
  %1721 = getelementptr inbounds i8, ptr %1717, i64 %1720
  %1722 = load ptr, ptr %1721, align 8
  %1723 = load i64, ptr %1722, align 8, !tbaa !67
  %1724 = load i64, ptr %1701, align 8, !tbaa !67
  %1725 = icmp eq i64 %1723, %1724
  br i1 %1725, label %1726, label %__set_key_witness_string.exit494.thread

1726:                                             ; preds = %1715
  %1727 = getelementptr inbounds nuw i8, ptr %1722, i64 16
  %1728 = load ptr, ptr %1727, align 8, !tbaa !64
  %1729 = getelementptr inbounds nuw i8, ptr %1701, i64 16
  %1730 = load ptr, ptr %1729, align 8, !tbaa !64
  br label %1731

1731:                                             ; preds = %1736, %1726
  %1732 = phi i64 [ 0, %1726 ], [ %1733, %1736 ]
  %1733 = add i64 %1732, 8
  %.not.not.i.not.not.not.i488.not.not.not.not = icmp sgt i64 %1733, %1723
  br i1 %.not.not.i.not.not.not.i488.not.not.not.not, label %1734, label %1736

1734:                                             ; preds = %1731
  %1735 = icmp slt i64 %1732, %1723
  br i1 %1735, label %.preheader.i.i490, label %buchar_assoc_value_addr.exit256

1736:                                             ; preds = %1731
  %1737 = getelementptr inbounds i8, ptr %1728, i64 %1732
  %1738 = load i64, ptr %1737, align 1
  %1739 = getelementptr inbounds i8, ptr %1730, i64 %1732
  %1740 = load i64, ptr %1739, align 1
  %1741 = icmp eq i64 %1738, %1740
  br i1 %1741, label %1731, label %__set_key_witness_string.exit494.threadthread-pre-split, !llvm.loop !68

1742:                                             ; preds = %.preheader.i.i490
  %1743 = add i64 %1745, 1
  %1744 = icmp eq i64 %1743, %1723
  br i1 %1744, label %buchar_assoc_value_addr.exit256, label %.preheader.i.i490, !llvm.loop !70

.preheader.i.i490:                                ; preds = %1734, %1742
  %1745 = phi i64 [ %1743, %1742 ], [ %1732, %1734 ]
  %1746 = getelementptr inbounds i8, ptr %1728, i64 %1745
  %1747 = load i8, ptr %1746, align 1, !tbaa !51
  %1748 = getelementptr inbounds i8, ptr %1730, i64 %1745
  %1749 = load i8, ptr %1748, align 1, !tbaa !51
  %1750 = icmp eq i8 %1747, %1749
  br i1 %1750, label %1742, label %__set_key_witness_string.exit494.threadthread-pre-split

__set_key_witness_string.exit494.threadthread-pre-split: ; preds = %1736, %.preheader.i.i490, %buchar_assoc_value_addr.exit253, %1706, %1710
  %.pr548 = load i64, ptr %1701, align 8, !tbaa !67
  br label %__set_key_witness_string.exit494.thread

__set_key_witness_string.exit494.thread:          ; preds = %__set_key_witness_string.exit494.threadthread-pre-split, %1715
  %1751 = phi i64 [ %.pr548, %__set_key_witness_string.exit494.threadthread-pre-split ], [ %1724, %1715 ]
  %1752 = getelementptr inbounds nuw i8, ptr %1701, i64 16
  %1753 = load ptr, ptr %1752, align 8, !tbaa !64
  %1754 = icmp sgt i64 %1751, 0
  br i1 %1754, label %1755, label %__set_key_witness_string.exit486

1755:                                             ; preds = %__set_key_witness_string.exit494.thread
  %1756 = and i64 %1751, 3
  %1757 = icmp samesign ult i64 %1751, 4
  br i1 %1757, label %1787, label %1758

1758:                                             ; preds = %1755
  %1759 = and i64 %1751, 9223372036854775804
  br label %1760

1760:                                             ; preds = %1760, %1758
  %1761 = phi i64 [ 0, %1758 ], [ %1783, %1760 ]
  %1762 = phi i64 [ -3750763034362895579, %1758 ], [ %1782, %1760 ]
  %1763 = getelementptr inbounds nuw i8, ptr %1753, i64 %1761
  %1764 = load i8, ptr %1763, align 1, !tbaa !51
  %1765 = zext i8 %1764 to i64
  %1766 = xor i64 %1762, %1765
  %1767 = mul i64 %1766, 1099511628211
  %1768 = getelementptr inbounds nuw i8, ptr %1763, i64 1
  %1769 = load i8, ptr %1768, align 1, !tbaa !51
  %1770 = zext i8 %1769 to i64
  %1771 = xor i64 %1767, %1770
  %1772 = mul i64 %1771, 1099511628211
  %1773 = getelementptr inbounds nuw i8, ptr %1763, i64 2
  %1774 = load i8, ptr %1773, align 1, !tbaa !51
  %1775 = zext i8 %1774 to i64
  %1776 = xor i64 %1772, %1775
  %1777 = mul i64 %1776, 1099511628211
  %1778 = getelementptr inbounds nuw i8, ptr %1763, i64 3
  %1779 = load i8, ptr %1778, align 1, !tbaa !51
  %1780 = zext i8 %1779 to i64
  %1781 = xor i64 %1777, %1780
  %1782 = mul i64 %1781, 1099511628211
  %1783 = add nuw nsw i64 %1761, 4
  %1784 = icmp eq i64 %1783, %1759
  br i1 %1784, label %1785, label %1760, !llvm.loop !71

1785:                                             ; preds = %1760
  %1786 = icmp eq i64 %1756, 0
  br i1 %1786, label %__set_key_witness_string.exit486, label %1787

1787:                                             ; preds = %1785, %1755
  %1788 = phi i64 [ 0, %1755 ], [ %1759, %1785 ]
  %1789 = phi i64 [ -3750763034362895579, %1755 ], [ %1782, %1785 ]
  %1790 = icmp ne i64 %1756, 0
  call void @llvm.assume(i1 %1790)
  br label %1791

1791:                                             ; preds = %1791, %1787
  %1792 = phi i64 [ %1800, %1791 ], [ %1788, %1787 ]
  %1793 = phi i64 [ %1799, %1791 ], [ %1789, %1787 ]
  %1794 = phi i64 [ %1801, %1791 ], [ 0, %1787 ]
  %1795 = getelementptr inbounds nuw i8, ptr %1753, i64 %1792
  %1796 = load i8, ptr %1795, align 1, !tbaa !51
  %1797 = zext i8 %1796 to i64
  %1798 = xor i64 %1793, %1797
  %1799 = mul i64 %1798, 1099511628211
  %1800 = add nuw nsw i64 %1792, 1
  %1801 = add nuw nsw i64 %1794, 1
  %1802 = icmp eq i64 %1801, %1756
  br i1 %1802, label %__set_key_witness_string.exit486, label %1791, !llvm.loop !72

__set_key_witness_string.exit486:                 ; preds = %1791, %__set_key_witness_string.exit494.thread, %1785
  %1803 = phi i64 [ -3750763034362895579, %__set_key_witness_string.exit494.thread ], [ %1782, %1785 ], [ %1799, %1791 ]
  %1804 = xor i64 %1803, -3750763034362895579
  %1805 = mul i64 %1804, 1099511628211
  %1806 = getelementptr inbounds nuw i8, ptr %1702, i64 48
  %1807 = load i64, ptr %1806, align 8, !tbaa !49
  %1808 = icmp eq i64 %1807, 0
  br i1 %1808, label %.loopexit.i254, label %1809

1809:                                             ; preds = %__set_key_witness_string.exit486
  %1810 = add i64 %1807, -1
  %1811 = getelementptr inbounds nuw i8, ptr %1702, i64 16
  %1812 = getelementptr inbounds nuw i8, ptr %1702, i64 8
  %1813 = getelementptr inbounds nuw i8, ptr %1702, i64 56
  %1814 = load ptr, ptr %1702, align 8, !tbaa !50
  br label %1815

1815:                                             ; preds = %__set_key_witness_string.exit483.thread, %1809
  %1816 = phi i64 [ %1805, %1809 ], [ %1855, %__set_key_witness_string.exit483.thread ]
  %1817 = and i64 %1816, %1810
  %1818 = getelementptr inbounds i8, ptr %1814, i64 %1817
  %1819 = load i8, ptr %1818, align 1, !tbaa !51
  switch i8 %1819, label %__set_key_witness_string.exit483.thread [
    i8 0, label %.loopexit.i254
    i8 1, label %1820
  ]

1820:                                             ; preds = %1815
  %1821 = load ptr, ptr %1812, align 8, !tbaa !52
  %1822 = getelementptr inbounds i64, ptr %1821, i64 %1817
  %1823 = load i64, ptr %1822, align 8, !tbaa !53
  %1824 = icmp eq i64 %1823, %1805
  br i1 %1824, label %1825, label %__set_key_witness_string.exit483.thread

1825:                                             ; preds = %1820
  %1826 = load ptr, ptr %1811, align 8, !tbaa !54
  %1827 = load i64, ptr %1813, align 8, !tbaa !55
  %1828 = mul i64 %1827, %1817
  %1829 = getelementptr inbounds i8, ptr %1826, i64 %1828
  %1830 = load ptr, ptr %1829, align 8
  %1831 = load i64, ptr %1830, align 8, !tbaa !67
  %1832 = icmp eq i64 %1831, %1751
  br i1 %1832, label %1833, label %__set_key_witness_string.exit483.thread

1833:                                             ; preds = %1825
  %1834 = getelementptr inbounds nuw i8, ptr %1830, i64 16
  %1835 = load ptr, ptr %1834, align 8, !tbaa !64
  br label %1836

1836:                                             ; preds = %1841, %1833
  %1837 = phi i64 [ 0, %1833 ], [ %1838, %1841 ]
  %1838 = add i64 %1837, 8
  %.not.not.i.not.not.not.i477.not.not.not.not = icmp sgt i64 %1838, %1751
  br i1 %.not.not.i.not.not.not.i477.not.not.not.not, label %1839, label %1841

1839:                                             ; preds = %1836
  %1840 = icmp slt i64 %1837, %1751
  br i1 %1840, label %.preheader.i.i479, label %__set_key_witness_string.exit483

1841:                                             ; preds = %1836
  %1842 = getelementptr inbounds i8, ptr %1835, i64 %1837
  %1843 = load i64, ptr %1842, align 1
  %1844 = getelementptr inbounds i8, ptr %1753, i64 %1837
  %1845 = load i64, ptr %1844, align 1
  %1846 = icmp eq i64 %1843, %1845
  br i1 %1846, label %1836, label %__set_key_witness_string.exit483.thread, !llvm.loop !68

1847:                                             ; preds = %.preheader.i.i479
  %1848 = add i64 %1849, 1
  %.not781.not.not = icmp eq i64 %1848, %1751
  br i1 %.not781.not.not, label %__set_key_witness_string.exit483, label %.preheader.i.i479, !llvm.loop !70

.preheader.i.i479:                                ; preds = %1839, %1847
  %1849 = phi i64 [ %1848, %1847 ], [ %1837, %1839 ]
  %1850 = getelementptr inbounds i8, ptr %1835, i64 %1849
  %1851 = load i8, ptr %1850, align 1, !tbaa !51
  %1852 = getelementptr inbounds i8, ptr %1753, i64 %1849
  %1853 = load i8, ptr %1852, align 1, !tbaa !51
  %1854 = icmp eq i8 %1851, %1853
  br i1 %1854, label %1847, label %__set_key_witness_string.exit483.thread

__set_key_witness_string.exit483.thread:          ; preds = %1841, %.preheader.i.i479, %1825, %1820, %1815
  %1855 = add nuw i64 %1817, 1
  br label %1815, !llvm.loop !61

__set_key_witness_string.exit483:                 ; preds = %1839, %1847
  %1856 = icmp slt i64 %1817, 0
  br i1 %1856, label %.loopexit.i254, label %buchar_assoc_value_addr.exit256

.loopexit.i254:                                   ; preds = %1815, %__set_key_witness_string.exit483, %__set_key_witness_string.exit486
  call fastcc void @assoc_missing_error()
  unreachable

buchar_assoc_value_addr.exit256:                  ; preds = %1742, %1734, %__set_key_witness_string.exit483
  %1857 = phi i64 [ %1817, %__set_key_witness_string.exit483 ], [ %1704, %1734 ], [ %1704, %1742 ]
  %1858 = getelementptr inbounds nuw i8, ptr %1702, i64 24
  %1859 = load ptr, ptr %1858, align 8, !tbaa !62
  %1860 = getelementptr inbounds nuw i8, ptr %1702, i64 64
  %1861 = load i64, ptr %1860, align 8, !tbaa !63
  %1862 = mul i64 %1861, %1857
  %1863 = getelementptr inbounds i8, ptr %1859, i64 %1862
  %1864 = load i64, ptr %1863, align 4
  %1865 = add i64 %1864, %1700
  %1866 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.127, i64 noundef %1536) #31
  %putchar.i257 = call i32 @putchar(i32 32)
  %1867 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.127, i64 noundef %1865) #31
  %putchar.i258 = call i32 @putchar(i32 10)
  %hdr.i260 = getelementptr i8, ptr %1701, i64 -16
  %rc.i261 = load i64, ptr %hdr.i260, align 4
  %rc1.i262 = add i64 %rc.i261, -1
  store i64 %rc1.i262, ptr %hdr.i260, align 4
  %1868 = icmp eq i64 %rc1.i262, 0
  br i1 %1868, label %do_free.i263, label %bucle_arc_release.exit275

do_free.i263:                                     ; preds = %buchar_assoc_value_addr.exit256
  %tidp.i264 = getelementptr i8, ptr %1701, i64 -8
  %tid.i265 = load i32, ptr %tidp.i264, align 4
  %1869 = add i32 %tid.i265, -1
  %1870 = icmp ult i32 %1869, 63
  br i1 %1870, label %lookup_desc.i267, label %skip_dtor.i266

lookup_desc.i267:                                 ; preds = %do_free.i263
  %idx.i268 = zext nneg i32 %tid.i265 to i64
  %slot.i269 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i268
  %desc.i270 = load ptr, ptr %slot.i269, align 8
  %1871 = icmp eq ptr %desc.i270, null
  br i1 %1871, label %skip_dtor.i266, label %read_dtor.i271

read_dtor.i271:                                   ; preds = %lookup_desc.i267
  %dtorp.i272 = getelementptr inbounds nuw i8, ptr %desc.i270, i64 16
  %dtor.i273 = load ptr, ptr %dtorp.i272, align 8
  %1872 = icmp eq ptr %dtor.i273, null
  br i1 %1872, label %skip_dtor.i266, label %call_dtor.i274

call_dtor.i274:                                   ; preds = %read_dtor.i271
  call void %dtor.i273(ptr nonnull %1701)
  br label %skip_dtor.i266

skip_dtor.i266:                                   ; preds = %call_dtor.i274, %read_dtor.i271, %lookup_desc.i267, %do_free.i263
  call void @bucle_pool_free(ptr %hdr.i260)
  br label %bucle_arc_release.exit275

bucle_arc_release.exit275:                        ; preds = %buchar_assoc_value_addr.exit256, %skip_dtor.i266
  %hdr.i277 = getelementptr i8, ptr %1537, i64 -16
  %rc.i278 = load i64, ptr %hdr.i277, align 4
  %rc1.i279 = add i64 %rc.i278, -1
  store i64 %rc1.i279, ptr %hdr.i277, align 4
  %1873 = icmp eq i64 %rc1.i279, 0
  br i1 %1873, label %do_free.i280, label %bucle_arc_release.exit292

do_free.i280:                                     ; preds = %bucle_arc_release.exit275
  %tidp.i281 = getelementptr i8, ptr %1537, i64 -8
  %tid.i282 = load i32, ptr %tidp.i281, align 4
  %1874 = add i32 %tid.i282, -1
  %1875 = icmp ult i32 %1874, 63
  br i1 %1875, label %lookup_desc.i284, label %skip_dtor.i283

lookup_desc.i284:                                 ; preds = %do_free.i280
  %idx.i285 = zext nneg i32 %tid.i282 to i64
  %slot.i286 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i285
  %desc.i287 = load ptr, ptr %slot.i286, align 8
  %1876 = icmp eq ptr %desc.i287, null
  br i1 %1876, label %skip_dtor.i283, label %read_dtor.i288

read_dtor.i288:                                   ; preds = %lookup_desc.i284
  %dtorp.i289 = getelementptr inbounds nuw i8, ptr %desc.i287, i64 16
  %dtor.i290 = load ptr, ptr %dtorp.i289, align 8
  %1877 = icmp eq ptr %dtor.i290, null
  br i1 %1877, label %skip_dtor.i283, label %call_dtor.i291

call_dtor.i291:                                   ; preds = %read_dtor.i288
  call void %dtor.i290(ptr nonnull %1537)
  br label %skip_dtor.i283

skip_dtor.i283:                                   ; preds = %call_dtor.i291, %read_dtor.i288, %lookup_desc.i284, %do_free.i280
  call void @bucle_pool_free(ptr %hdr.i277)
  br label %bucle_arc_release.exit292

bucle_arc_release.exit292:                        ; preds = %bucle_arc_release.exit275, %skip_dtor.i283
  %hdr.i294 = getelementptr i8, ptr %1372, i64 -16
  %rc.i295 = load i64, ptr %hdr.i294, align 4
  %rc1.i296 = add i64 %rc.i295, -1
  store i64 %rc1.i296, ptr %hdr.i294, align 4
  %1878 = icmp eq i64 %rc1.i296, 0
  br i1 %1878, label %do_free.i297, label %bucle_arc_release.exit309

do_free.i297:                                     ; preds = %bucle_arc_release.exit292
  %tidp.i298 = getelementptr i8, ptr %1372, i64 -8
  %tid.i299 = load i32, ptr %tidp.i298, align 4
  %1879 = add i32 %tid.i299, -1
  %1880 = icmp ult i32 %1879, 63
  br i1 %1880, label %lookup_desc.i301, label %skip_dtor.i300

lookup_desc.i301:                                 ; preds = %do_free.i297
  %idx.i302 = zext nneg i32 %tid.i299 to i64
  %slot.i303 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i302
  %desc.i304 = load ptr, ptr %slot.i303, align 8
  %1881 = icmp eq ptr %desc.i304, null
  br i1 %1881, label %skip_dtor.i300, label %read_dtor.i305

read_dtor.i305:                                   ; preds = %lookup_desc.i301
  %dtorp.i306 = getelementptr inbounds nuw i8, ptr %desc.i304, i64 16
  %dtor.i307 = load ptr, ptr %dtorp.i306, align 8
  %1882 = icmp eq ptr %dtor.i307, null
  br i1 %1882, label %skip_dtor.i300, label %call_dtor.i308

call_dtor.i308:                                   ; preds = %read_dtor.i305
  call void %dtor.i307(ptr nonnull %1372)
  br label %skip_dtor.i300

skip_dtor.i300:                                   ; preds = %call_dtor.i308, %read_dtor.i305, %lookup_desc.i301, %do_free.i297
  call void @bucle_pool_free(ptr %hdr.i294)
  br label %bucle_arc_release.exit309

bucle_arc_release.exit309:                        ; preds = %bucle_arc_release.exit292, %skip_dtor.i300
  %hdr.i311 = getelementptr i8, ptr %1208, i64 -16
  %rc.i312 = load i64, ptr %hdr.i311, align 4
  %rc1.i313 = add i64 %rc.i312, -1
  store i64 %rc1.i313, ptr %hdr.i311, align 4
  %1883 = icmp eq i64 %rc1.i313, 0
  br i1 %1883, label %do_free.i314, label %bucle_arc_release.exit326

do_free.i314:                                     ; preds = %bucle_arc_release.exit309
  %tidp.i315 = getelementptr i8, ptr %1208, i64 -8
  %tid.i316 = load i32, ptr %tidp.i315, align 4
  %1884 = add i32 %tid.i316, -1
  %1885 = icmp ult i32 %1884, 63
  br i1 %1885, label %lookup_desc.i318, label %skip_dtor.i317

lookup_desc.i318:                                 ; preds = %do_free.i314
  %idx.i319 = zext nneg i32 %tid.i316 to i64
  %slot.i320 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i319
  %desc.i321 = load ptr, ptr %slot.i320, align 8
  %1886 = icmp eq ptr %desc.i321, null
  br i1 %1886, label %skip_dtor.i317, label %read_dtor.i322

read_dtor.i322:                                   ; preds = %lookup_desc.i318
  %dtorp.i323 = getelementptr inbounds nuw i8, ptr %desc.i321, i64 16
  %dtor.i324 = load ptr, ptr %dtorp.i323, align 8
  %1887 = icmp eq ptr %dtor.i324, null
  br i1 %1887, label %skip_dtor.i317, label %call_dtor.i325

call_dtor.i325:                                   ; preds = %read_dtor.i322
  call void %dtor.i324(ptr nonnull %1208)
  br label %skip_dtor.i317

skip_dtor.i317:                                   ; preds = %call_dtor.i325, %read_dtor.i322, %lookup_desc.i318, %do_free.i314
  call void @bucle_pool_free(ptr %hdr.i311)
  br label %bucle_arc_release.exit326

bucle_arc_release.exit326:                        ; preds = %bucle_arc_release.exit309, %skip_dtor.i317
  %1888 = load ptr, ptr @__bucle.src.7.literal, align 8
  %1889 = getelementptr inbounds nuw i8, ptr %1888, i64 48
  %1890 = load i64, ptr %1889, align 8, !tbaa !49
  %1891 = icmp sgt i64 %1890, 0
  br i1 %1891, label %1892, label %buchar_assoc_clear.exit

1892:                                             ; preds = %bucle_arc_release.exit326
  %1893 = getelementptr inbounds nuw i8, ptr %1888, i64 72
  %1894 = getelementptr inbounds nuw i8, ptr %1888, i64 16
  %1895 = getelementptr inbounds nuw i8, ptr %1888, i64 56
  %1896 = getelementptr inbounds nuw i8, ptr %1888, i64 80
  %1897 = getelementptr inbounds nuw i8, ptr %1888, i64 24
  %1898 = getelementptr inbounds nuw i8, ptr %1888, i64 64
  br label %1901

1899:                                             ; preds = %1920
  %1900 = icmp sgt i64 %1921, 0
  br i1 %1900, label %1924, label %buchar_assoc_clear.exit

1901:                                             ; preds = %1920, %1892
  %1902 = phi i64 [ %1890, %1892 ], [ %1921, %1920 ]
  %1903 = phi i64 [ 0, %1892 ], [ %1922, %1920 ]
  %1904 = load ptr, ptr %1888, align 8, !tbaa !50
  %1905 = getelementptr inbounds nuw i8, ptr %1904, i64 %1903
  %1906 = load i8, ptr %1905, align 1, !tbaa !51
  %1907 = icmp eq i8 %1906, 1
  br i1 %1907, label %1908, label %1920

1908:                                             ; preds = %1901
  %1909 = load ptr, ptr %1893, align 8, !tbaa !74
  %.not.i.i = icmp eq ptr %1909, null
  br i1 %.not.i.i, label %buchar_arc_elem_release.exit.i, label %do.i.i

do.i.i:                                           ; preds = %1908
  %1910 = load ptr, ptr %1894, align 8, !tbaa !54
  %1911 = load i64, ptr %1895, align 8, !tbaa !55
  %1912 = mul i64 %1911, %1903
  %1913 = getelementptr inbounds i8, ptr %1910, i64 %1912
  call void %1909(i64 2, ptr %1913) #31
  br label %buchar_arc_elem_release.exit.i

buchar_arc_elem_release.exit.i:                   ; preds = %do.i.i, %1908
  %1914 = load ptr, ptr %1896, align 8, !tbaa !75
  %.not.i3.i = icmp eq ptr %1914, null
  br i1 %.not.i3.i, label %buchar_arc_elem_release.exit5.i, label %do.i4.i

do.i4.i:                                          ; preds = %buchar_arc_elem_release.exit.i
  %1915 = load ptr, ptr %1897, align 8, !tbaa !62
  %1916 = load i64, ptr %1898, align 8, !tbaa !63
  %1917 = mul i64 %1916, %1903
  %1918 = getelementptr inbounds i8, ptr %1915, i64 %1917
  call void %1914(i64 2, ptr %1918) #31
  br label %buchar_arc_elem_release.exit5.i

buchar_arc_elem_release.exit5.i:                  ; preds = %do.i4.i, %buchar_arc_elem_release.exit.i
  %1919 = load i64, ptr %1889, align 8, !tbaa !49
  br label %1920

1920:                                             ; preds = %buchar_arc_elem_release.exit5.i, %1901
  %1921 = phi i64 [ %1902, %1901 ], [ %1919, %buchar_arc_elem_release.exit5.i ]
  %1922 = add nuw nsw i64 %1903, 1
  %1923 = icmp slt i64 %1922, %1921
  br i1 %1923, label %1901, label %1899, !llvm.loop !76

1924:                                             ; preds = %1899
  %1925 = load ptr, ptr %1888, align 8, !tbaa !50
  call void @llvm.memset.p0.i64(ptr align 1 %1925, i8 0, i64 %1921, i1 false)
  %1926 = getelementptr inbounds nuw i8, ptr %1888, i64 8
  %1927 = load ptr, ptr %1926, align 8, !tbaa !52
  %1928 = load i64, ptr %1889, align 8, !tbaa !49
  %1929 = shl i64 %1928, 3
  call void @llvm.memset.p0.i64(ptr align 1 %1927, i8 0, i64 %1929, i1 false)
  br label %buchar_assoc_clear.exit

buchar_assoc_clear.exit:                          ; preds = %bucle_arc_release.exit326, %1899, %1924
  %1930 = getelementptr inbounds nuw i8, ptr %1888, i64 32
  %1931 = getelementptr inbounds nuw i8, ptr %1888, i64 96
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %1930, i8 0, i64 16, i1 false)
  store i64 -1, ptr %1931, align 8, !tbaa !60
  %1932 = load ptr, ptr @__bucle.src.7.literal, align 8
  %1933 = getelementptr inbounds nuw i8, ptr %1932, i64 32
  %1934 = load i64, ptr %1933, align 8, !tbaa !42
  %1935 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.127, i64 noundef %1934) #31
  %putchar.i327 = call i32 @putchar(i32 10)
  %1936 = load ptr, ptr @__bucle.src.6.values, align 8
  %1937 = icmp eq ptr %1936, null
  br i1 %1937, label %bucle_arc_release.exit344, label %do_release.i328

do_release.i328:                                  ; preds = %buchar_assoc_clear.exit
  %hdr.i329 = getelementptr i8, ptr %1936, i64 -16
  %rc.i330 = load i64, ptr %hdr.i329, align 4
  %rc1.i331 = add i64 %rc.i330, -1
  store i64 %rc1.i331, ptr %hdr.i329, align 4
  %1938 = icmp eq i64 %rc1.i331, 0
  br i1 %1938, label %do_free.i332, label %bucle_arc_release.exit344

do_free.i332:                                     ; preds = %do_release.i328
  %tidp.i333 = getelementptr i8, ptr %1936, i64 -8
  %tid.i334 = load i32, ptr %tidp.i333, align 4
  %1939 = add i32 %tid.i334, -1
  %1940 = icmp ult i32 %1939, 63
  br i1 %1940, label %lookup_desc.i336, label %skip_dtor.i335

lookup_desc.i336:                                 ; preds = %do_free.i332
  %idx.i337 = zext nneg i32 %tid.i334 to i64
  %slot.i338 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i337
  %desc.i339 = load ptr, ptr %slot.i338, align 8
  %1941 = icmp eq ptr %desc.i339, null
  br i1 %1941, label %skip_dtor.i335, label %read_dtor.i340

read_dtor.i340:                                   ; preds = %lookup_desc.i336
  %dtorp.i341 = getelementptr inbounds nuw i8, ptr %desc.i339, i64 16
  %dtor.i342 = load ptr, ptr %dtorp.i341, align 8
  %1942 = icmp eq ptr %dtor.i342, null
  br i1 %1942, label %skip_dtor.i335, label %call_dtor.i343

call_dtor.i343:                                   ; preds = %read_dtor.i340
  call void %dtor.i342(ptr nonnull %1936)
  br label %skip_dtor.i335

skip_dtor.i335:                                   ; preds = %call_dtor.i343, %read_dtor.i340, %lookup_desc.i336, %do_free.i332
  call void @bucle_pool_free(ptr %hdr.i329)
  br label %bucle_arc_release.exit344

bucle_arc_release.exit344:                        ; preds = %buchar_assoc_clear.exit, %do_release.i328, %skip_dtor.i335
  %1943 = load ptr, ptr @__bucle.src.5.grown, align 8
  %1944 = icmp eq ptr %1943, null
  br i1 %1944, label %bucle_arc_release.exit361, label %do_release.i345

do_release.i345:                                  ; preds = %bucle_arc_release.exit344
  %hdr.i346 = getelementptr i8, ptr %1943, i64 -16
  %rc.i347 = load i64, ptr %hdr.i346, align 4
  %rc1.i348 = add i64 %rc.i347, -1
  store i64 %rc1.i348, ptr %hdr.i346, align 4
  %1945 = icmp eq i64 %rc1.i348, 0
  br i1 %1945, label %do_free.i349, label %bucle_arc_release.exit361

do_free.i349:                                     ; preds = %do_release.i345
  %tidp.i350 = getelementptr i8, ptr %1943, i64 -8
  %tid.i351 = load i32, ptr %tidp.i350, align 4
  %1946 = add i32 %tid.i351, -1
  %1947 = icmp ult i32 %1946, 63
  br i1 %1947, label %lookup_desc.i353, label %skip_dtor.i352

lookup_desc.i353:                                 ; preds = %do_free.i349
  %idx.i354 = zext nneg i32 %tid.i351 to i64
  %slot.i355 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i354
  %desc.i356 = load ptr, ptr %slot.i355, align 8
  %1948 = icmp eq ptr %desc.i356, null
  br i1 %1948, label %skip_dtor.i352, label %read_dtor.i357

read_dtor.i357:                                   ; preds = %lookup_desc.i353
  %dtorp.i358 = getelementptr inbounds nuw i8, ptr %desc.i356, i64 16
  %dtor.i359 = load ptr, ptr %dtorp.i358, align 8
  %1949 = icmp eq ptr %dtor.i359, null
  br i1 %1949, label %skip_dtor.i352, label %call_dtor.i360

call_dtor.i360:                                   ; preds = %read_dtor.i357
  call void %dtor.i359(ptr nonnull %1943)
  br label %skip_dtor.i352

skip_dtor.i352:                                   ; preds = %call_dtor.i360, %read_dtor.i357, %lookup_desc.i353, %do_free.i349
  call void @bucle_pool_free(ptr %hdr.i346)
  br label %bucle_arc_release.exit361

bucle_arc_release.exit361:                        ; preds = %bucle_arc_release.exit344, %do_release.i345, %skip_dtor.i352
  %1950 = load ptr, ptr @__bucle.src.5.clone, align 8
  %1951 = icmp eq ptr %1950, null
  br i1 %1951, label %bucle_arc_release.exit378, label %do_release.i362

do_release.i362:                                  ; preds = %bucle_arc_release.exit361
  %hdr.i363 = getelementptr i8, ptr %1950, i64 -16
  %rc.i364 = load i64, ptr %hdr.i363, align 4
  %rc1.i365 = add i64 %rc.i364, -1
  store i64 %rc1.i365, ptr %hdr.i363, align 4
  %1952 = icmp eq i64 %rc1.i365, 0
  br i1 %1952, label %do_free.i366, label %bucle_arc_release.exit378

do_free.i366:                                     ; preds = %do_release.i362
  %tidp.i367 = getelementptr i8, ptr %1950, i64 -8
  %tid.i368 = load i32, ptr %tidp.i367, align 4
  %1953 = add i32 %tid.i368, -1
  %1954 = icmp ult i32 %1953, 63
  br i1 %1954, label %lookup_desc.i370, label %skip_dtor.i369

lookup_desc.i370:                                 ; preds = %do_free.i366
  %idx.i371 = zext nneg i32 %tid.i368 to i64
  %slot.i372 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i371
  %desc.i373 = load ptr, ptr %slot.i372, align 8
  %1955 = icmp eq ptr %desc.i373, null
  br i1 %1955, label %skip_dtor.i369, label %read_dtor.i374

read_dtor.i374:                                   ; preds = %lookup_desc.i370
  %dtorp.i375 = getelementptr inbounds nuw i8, ptr %desc.i373, i64 16
  %dtor.i376 = load ptr, ptr %dtorp.i375, align 8
  %1956 = icmp eq ptr %dtor.i376, null
  br i1 %1956, label %skip_dtor.i369, label %call_dtor.i377

call_dtor.i377:                                   ; preds = %read_dtor.i374
  call void %dtor.i376(ptr nonnull %1950)
  br label %skip_dtor.i369

skip_dtor.i369:                                   ; preds = %call_dtor.i377, %read_dtor.i374, %lookup_desc.i370, %do_free.i366
  call void @bucle_pool_free(ptr %hdr.i363)
  br label %bucle_arc_release.exit378

bucle_arc_release.exit378:                        ; preds = %bucle_arc_release.exit361, %do_release.i362, %skip_dtor.i369
  %1957 = load ptr, ptr @__bucle.src.7.literal, align 8
  %1958 = icmp eq ptr %1957, null
  br i1 %1958, label %bucle_arc_release.exit395, label %do_release.i379

do_release.i379:                                  ; preds = %bucle_arc_release.exit378
  %hdr.i380 = getelementptr i8, ptr %1957, i64 -16
  %rc.i381 = load i64, ptr %hdr.i380, align 4
  %rc1.i382 = add i64 %rc.i381, -1
  store i64 %rc1.i382, ptr %hdr.i380, align 4
  %1959 = icmp eq i64 %rc1.i382, 0
  br i1 %1959, label %do_free.i383, label %bucle_arc_release.exit395

do_free.i383:                                     ; preds = %do_release.i379
  %tidp.i384 = getelementptr i8, ptr %1957, i64 -8
  %tid.i385 = load i32, ptr %tidp.i384, align 4
  %1960 = add i32 %tid.i385, -1
  %1961 = icmp ult i32 %1960, 63
  br i1 %1961, label %lookup_desc.i387, label %skip_dtor.i386

lookup_desc.i387:                                 ; preds = %do_free.i383
  %idx.i388 = zext nneg i32 %tid.i385 to i64
  %slot.i389 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i388
  %desc.i390 = load ptr, ptr %slot.i389, align 8
  %1962 = icmp eq ptr %desc.i390, null
  br i1 %1962, label %skip_dtor.i386, label %read_dtor.i391

read_dtor.i391:                                   ; preds = %lookup_desc.i387
  %dtorp.i392 = getelementptr inbounds nuw i8, ptr %desc.i390, i64 16
  %dtor.i393 = load ptr, ptr %dtorp.i392, align 8
  %1963 = icmp eq ptr %dtor.i393, null
  br i1 %1963, label %skip_dtor.i386, label %call_dtor.i394

call_dtor.i394:                                   ; preds = %read_dtor.i391
  call void %dtor.i393(ptr nonnull %1957)
  br label %skip_dtor.i386

skip_dtor.i386:                                   ; preds = %call_dtor.i394, %read_dtor.i391, %lookup_desc.i387, %do_free.i383
  call void @bucle_pool_free(ptr %hdr.i380)
  br label %bucle_arc_release.exit395

bucle_arc_release.exit395:                        ; preds = %bucle_arc_release.exit378, %do_release.i379, %skip_dtor.i386
  %1964 = load ptr, ptr @__bucle.src.8.explicit, align 8
  %1965 = icmp eq ptr %1964, null
  br i1 %1965, label %bucle_arc_release.exit412, label %do_release.i396

do_release.i396:                                  ; preds = %bucle_arc_release.exit395
  %hdr.i397 = getelementptr i8, ptr %1964, i64 -16
  %rc.i398 = load i64, ptr %hdr.i397, align 4
  %rc1.i399 = add i64 %rc.i398, -1
  store i64 %rc1.i399, ptr %hdr.i397, align 4
  %1966 = icmp eq i64 %rc1.i399, 0
  br i1 %1966, label %do_free.i400, label %bucle_arc_release.exit412

do_free.i400:                                     ; preds = %do_release.i396
  %tidp.i401 = getelementptr i8, ptr %1964, i64 -8
  %tid.i402 = load i32, ptr %tidp.i401, align 4
  %1967 = add i32 %tid.i402, -1
  %1968 = icmp ult i32 %1967, 63
  br i1 %1968, label %lookup_desc.i404, label %skip_dtor.i403

lookup_desc.i404:                                 ; preds = %do_free.i400
  %idx.i405 = zext nneg i32 %tid.i402 to i64
  %slot.i406 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i405
  %desc.i407 = load ptr, ptr %slot.i406, align 8
  %1969 = icmp eq ptr %desc.i407, null
  br i1 %1969, label %skip_dtor.i403, label %read_dtor.i408

read_dtor.i408:                                   ; preds = %lookup_desc.i404
  %dtorp.i409 = getelementptr inbounds nuw i8, ptr %desc.i407, i64 16
  %dtor.i410 = load ptr, ptr %dtorp.i409, align 8
  %1970 = icmp eq ptr %dtor.i410, null
  br i1 %1970, label %skip_dtor.i403, label %call_dtor.i411

call_dtor.i411:                                   ; preds = %read_dtor.i408
  call void %dtor.i410(ptr nonnull %1964)
  br label %skip_dtor.i403

skip_dtor.i403:                                   ; preds = %call_dtor.i411, %read_dtor.i408, %lookup_desc.i404, %do_free.i400
  call void @bucle_pool_free(ptr %hdr.i397)
  br label %bucle_arc_release.exit412

bucle_arc_release.exit412:                        ; preds = %bucle_arc_release.exit395, %do_release.i396, %skip_dtor.i403
  ret i64 0
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define internal i64 @__set_key_witness_int(i64 %0, ptr readonly captures(none) %1, ptr readonly captures(none) %2) #1 {
entry:
  %3 = icmp eq i64 %0, 1
  %4 = load i64, ptr %1, align 4
  br i1 %3, label %eq, label %hash

common.ret:                                       ; preds = %eq, %hash
  %common.ret.op = phi i64 [ %6, %hash ], [ %., %eq ]
  ret i64 %common.ret.op

hash:                                             ; preds = %entry
  %5 = xor i64 %4, -3750763034362895579
  %6 = mul i64 %5, 1099511628211
  br label %common.ret

eq:                                               ; preds = %entry
  %7 = load i64, ptr %2, align 4
  %8 = icmp eq i64 %4, %7
  %. = zext i1 %8 to i64
  br label %common.ret
}

; Function Attrs: nofree nounwind uwtable
define void @write_newline() local_unnamed_addr #2 {
entry:
  %putchar = tail call i32 @putchar(i32 10)
  ret void
}

; Function Attrs: nofree norecurse nosync nounwind memory(read, inaccessiblemem: write, target_mem0: none, target_mem1: none) uwtable
define internal i64 @__set_key_witness_string(i64 %0, ptr readonly captures(none) %1, ptr readonly captures(none) %2) #3 {
entry:
  %3 = icmp eq i64 %0, 1
  %4 = load ptr, ptr %1, align 8
  br i1 %3, label %eq, label %hash

common.ret:                                       ; preds = %74, %.preheader.i, %80, %72, %eq, %buchar_string_hash.exit
  %common.ret.op = phi i64 [ %59, %buchar_string_hash.exit ], [ 0, %eq ], [ 1, %72 ], [ 1, %80 ], [ 0, %.preheader.i ], [ 0, %74 ]
  ret i64 %common.ret.op

hash:                                             ; preds = %entry
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 16
  %6 = load ptr, ptr %5, align 8, !tbaa !64
  %7 = load i64, ptr %4, align 8, !tbaa !67
  %8 = icmp sgt i64 %7, 0
  br i1 %8, label %9, label %buchar_string_hash.exit

9:                                                ; preds = %hash
  %10 = and i64 %7, 3
  %11 = icmp samesign ult i64 %7, 4
  br i1 %11, label %41, label %12

12:                                               ; preds = %9
  %13 = and i64 %7, 9223372036854775804
  br label %14

14:                                               ; preds = %14, %12
  %15 = phi i64 [ 0, %12 ], [ %37, %14 ]
  %16 = phi i64 [ -3750763034362895579, %12 ], [ %36, %14 ]
  %17 = getelementptr inbounds nuw i8, ptr %6, i64 %15
  %18 = load i8, ptr %17, align 1, !tbaa !51
  %19 = zext i8 %18 to i64
  %20 = xor i64 %16, %19
  %21 = mul i64 %20, 1099511628211
  %22 = getelementptr inbounds nuw i8, ptr %17, i64 1
  %23 = load i8, ptr %22, align 1, !tbaa !51
  %24 = zext i8 %23 to i64
  %25 = xor i64 %21, %24
  %26 = mul i64 %25, 1099511628211
  %27 = getelementptr inbounds nuw i8, ptr %17, i64 2
  %28 = load i8, ptr %27, align 1, !tbaa !51
  %29 = zext i8 %28 to i64
  %30 = xor i64 %26, %29
  %31 = mul i64 %30, 1099511628211
  %32 = getelementptr inbounds nuw i8, ptr %17, i64 3
  %33 = load i8, ptr %32, align 1, !tbaa !51
  %34 = zext i8 %33 to i64
  %35 = xor i64 %31, %34
  %36 = mul i64 %35, 1099511628211
  %37 = add nuw nsw i64 %15, 4
  %38 = icmp eq i64 %37, %13
  br i1 %38, label %39, label %14, !llvm.loop !71

39:                                               ; preds = %14
  %40 = icmp eq i64 %10, 0
  br i1 %40, label %buchar_string_hash.exit, label %41

41:                                               ; preds = %39, %9
  %42 = phi i64 [ 0, %9 ], [ %13, %39 ]
  %43 = phi i64 [ -3750763034362895579, %9 ], [ %36, %39 ]
  %44 = icmp ne i64 %10, 0
  tail call void @llvm.assume(i1 %44)
  br label %45

45:                                               ; preds = %45, %41
  %46 = phi i64 [ %54, %45 ], [ %42, %41 ]
  %47 = phi i64 [ %53, %45 ], [ %43, %41 ]
  %48 = phi i64 [ %55, %45 ], [ 0, %41 ]
  %49 = getelementptr inbounds nuw i8, ptr %6, i64 %46
  %50 = load i8, ptr %49, align 1, !tbaa !51
  %51 = zext i8 %50 to i64
  %52 = xor i64 %47, %51
  %53 = mul i64 %52, 1099511628211
  %54 = add nuw nsw i64 %46, 1
  %55 = add nuw nsw i64 %48, 1
  %56 = icmp eq i64 %55, %10
  br i1 %56, label %buchar_string_hash.exit, label %45, !llvm.loop !72

buchar_string_hash.exit:                          ; preds = %45, %hash, %39
  %57 = phi i64 [ -3750763034362895579, %hash ], [ %36, %39 ], [ %53, %45 ]
  %58 = xor i64 %57, -3750763034362895579
  %59 = mul i64 %58, 1099511628211
  br label %common.ret

eq:                                               ; preds = %entry
  %60 = load ptr, ptr %2, align 8
  %61 = load i64, ptr %4, align 8, !tbaa !67
  %62 = load i64, ptr %60, align 8, !tbaa !67
  %63 = icmp eq i64 %61, %62
  br i1 %63, label %64, label %common.ret

64:                                               ; preds = %eq
  %65 = getelementptr inbounds nuw i8, ptr %4, i64 16
  %66 = load ptr, ptr %65, align 8, !tbaa !64
  %67 = getelementptr inbounds nuw i8, ptr %60, i64 16
  %68 = load ptr, ptr %67, align 8, !tbaa !64
  br label %69

69:                                               ; preds = %74, %64
  %70 = phi i64 [ 0, %64 ], [ %71, %74 ]
  %71 = add i64 %70, 8
  %.not.not.i.not.not.not.not = icmp sgt i64 %71, %61
  br i1 %.not.not.i.not.not.not.not, label %72, label %74

72:                                               ; preds = %69
  %73 = icmp slt i64 %70, %61
  br i1 %73, label %.preheader.i, label %common.ret

74:                                               ; preds = %69
  %75 = getelementptr inbounds i8, ptr %66, i64 %70
  %76 = load i64, ptr %75, align 1
  %77 = getelementptr inbounds i8, ptr %68, i64 %70
  %78 = load i64, ptr %77, align 1
  %79 = icmp eq i64 %76, %78
  br i1 %79, label %69, label %common.ret, !llvm.loop !68

80:                                               ; preds = %.preheader.i
  %81 = add i64 %83, 1
  %82 = icmp eq i64 %81, %61
  br i1 %82, label %common.ret, label %.preheader.i, !llvm.loop !70

.preheader.i:                                     ; preds = %72, %80
  %83 = phi i64 [ %81, %80 ], [ %70, %72 ]
  %84 = getelementptr inbounds i8, ptr %66, i64 %83
  %85 = load i8, ptr %84, align 1, !tbaa !51
  %86 = getelementptr inbounds i8, ptr %68, i64 %83
  %87 = load i8, ptr %86, align 1, !tbaa !51
  %88 = icmp eq i8 %85, %87
  br i1 %88, label %80, label %common.ret
}

; Function Attrs: uwtable
define internal void @buchar_elem_witness_string(i64 %0, ptr captures(none) %1) #0 {
entry:
  %p = load ptr, ptr %1, align 8
  switch i64 %0, label %ret [
    i64 0, label %copyin
    i64 1, label %retain
    i64 2, label %destroy
  ]

copyin:                                           ; preds = %entry
  %2 = icmp eq ptr %p, null
  br i1 %2, label %bucle_arc_retain.exit, label %do_retain.i

do_retain.i:                                      ; preds = %copyin
  %hdr.i = getelementptr i8, ptr %p, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 4
  %3 = add i64 %rc.i, 1
  store i64 %3, ptr %hdr.i, align 4
  br label %bucle_arc_retain.exit

bucle_arc_retain.exit:                            ; preds = %copyin, %do_retain.i
  store ptr %p, ptr %1, align 8
  br label %ret

retain:                                           ; preds = %entry
  %4 = icmp eq ptr %p, null
  br i1 %4, label %ret, label %do_retain.i1

do_retain.i1:                                     ; preds = %retain
  %hdr.i2 = getelementptr i8, ptr %p, i64 -16
  %rc.i3 = load i64, ptr %hdr.i2, align 4
  %5 = add i64 %rc.i3, 1
  store i64 %5, ptr %hdr.i2, align 4
  br label %ret

destroy:                                          ; preds = %entry
  %6 = icmp eq ptr %p, null
  br i1 %6, label %ret, label %do_release.i

do_release.i:                                     ; preds = %destroy
  %hdr.i5 = getelementptr i8, ptr %p, i64 -16
  %rc.i6 = load i64, ptr %hdr.i5, align 4
  %rc1.i = add i64 %rc.i6, -1
  store i64 %rc1.i, ptr %hdr.i5, align 4
  %7 = icmp eq i64 %rc1.i, 0
  br i1 %7, label %do_free.i, label %ret

do_free.i:                                        ; preds = %do_release.i
  %tidp.i = getelementptr i8, ptr %p, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %8 = add i32 %tid.i, -1
  %9 = icmp ult i32 %8, 63
  br i1 %9, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %10 = icmp eq ptr %desc.i, null
  br i1 %10, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %11 = icmp eq ptr %dtor.i, null
  br i1 %11, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %p)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @bucle_pool_free(ptr %hdr.i5)
  br label %ret

ret:                                              ; preds = %skip_dtor.i, %do_release.i, %destroy, %do_retain.i1, %retain, %bucle_arc_retain.exit, %entry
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

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define ptr @bucle_arc_retain(ptr returned captures(address_is_null, ret: address, provenance) %0) local_unnamed_addr #4 {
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

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #5

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_i64_noeol(i64 noundef %0) local_unnamed_addr #6 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.127, i64 noundef %0) #31
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_bool_noeol(i1 noundef zeroext %0) local_unnamed_addr #6 {
  %2 = select i1 %0, ptr @.str.3, ptr @.str.4
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.172, ptr noundef nonnull %2) #31
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_sep() local_unnamed_addr #6 {
  %putchar = tail call i32 @putchar(i32 32)
  ret void
}

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #7

; Function Attrs: mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define internal void @buchar_string_arc_destructor(ptr noundef readonly captures(address) %0) #8 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !64
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %5 = icmp eq ptr %3, %4
  br i1 %5, label %7, label %6

6:                                                ; preds = %1
  tail call void @bucle_pool_free(ptr noundef %3)
  br label %7

7:                                                ; preds = %1, %6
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

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias ptr @bucle_arc_alloc_sized(i32 noundef %0, i64 noundef %1) local_unnamed_addr #11 {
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
  %hdr = tail call ptr @bucle_pool_malloc(i64 %total)
  %8 = icmp eq ptr %hdr, null
  br i1 %8, label %common.ret, label %init

common.ret:                                       ; preds = %entry, %lookup, %alloc, %init
  %common.ret.op = phi ptr [ %payload, %init ], [ null, %alloc ], [ null, %lookup ], [ null, %entry ]
  ret ptr %common.ret.op

init:                                             ; preds = %alloc
  store i64 1, ptr %hdr, align 4
  %9 = getelementptr inbounds nuw i8, ptr %hdr, i64 8
  store i32 %0, ptr %9, align 4
  %10 = getelementptr inbounds nuw i8, ptr %hdr, i64 12
  store i32 0, ptr %10, align 4
  %payload = getelementptr i8, ptr %hdr, i64 16
  br label %common.ret
}

; Function Attrs: nofree nounwind uwtable
define dso_local noundef nonnull ptr @buchar_string_from_literal(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #10 {
  %3 = load i32, ptr @kBucharStringTypeId, align 4, !tbaa !29
  %4 = icmp eq i32 %3, 0
  br i1 %4, label %5, label %9

5:                                                ; preds = %2
  %count.i.i = load i32, ptr @bucle_arc_count, align 4
  %6 = icmp ugt i32 %count.i.i, 63
  br i1 %6, label %registry_full.i.i, label %bucle_arc_register_type.exit.i

registry_full.i.i:                                ; preds = %5
  %7 = sext i32 %count.i.i to i64
  tail call void @bucle_rt_extent_error(ptr nonnull @.bucle_arc_site, i64 %7)
  unreachable

bucle_arc_register_type.exit.i:                   ; preds = %5
  %idx.i.i = zext nneg i32 %count.i.i to i64
  %slot.i.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i
  store ptr @kBucharStringDesc, ptr %slot.i.i, align 8
  %8 = add nuw nsw i32 %count.i.i, 1
  store i32 %8, ptr @bucle_arc_count, align 4
  store i32 %count.i.i, ptr @kBucharStringTypeId, align 4, !tbaa !29
  br label %9

9:                                                ; preds = %bucle_arc_register_type.exit.i, %2
  %10 = phi i32 [ %3, %2 ], [ %count.i.i, %bucle_arc_register_type.exit.i ]
  %11 = icmp ugt i64 %1, 9223372036854775750
  br i1 %11, label %12, label %13

12:                                               ; preds = %9
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.40, i64 noundef %1) #31
  unreachable

13:                                               ; preds = %9
  %14 = add nuw nsw i64 %1, 56
  %15 = and i64 %14, 9223372036854775792
  %count.i5.i = load i32, ptr @bucle_arc_count, align 4
  %16 = icmp eq i32 %10, 0
  %17 = icmp uge i32 %10, %count.i5.i
  %18 = or i1 %16, %17
  br i1 %18, label %bucle_arc_alloc_sized.exit.thread.i, label %lookup.i.i

lookup.i.i:                                       ; preds = %13
  %idx.i6.i = sext i32 %10 to i64
  %slot.i7.i = getelementptr inbounds ptr, ptr @bucle_arc_registry, i64 %idx.i6.i
  %desc.i.i = load ptr, ptr %slot.i7.i, align 8
  %19 = icmp eq ptr %desc.i.i, null
  br i1 %19, label %bucle_arc_alloc_sized.exit.thread.i, label %alloc.i.i

alloc.i.i:                                        ; preds = %lookup.i.i
  %hdr.i.i = tail call ptr @bucle_pool_malloc(i64 %15)
  %20 = icmp eq ptr %hdr.i.i, null
  br i1 %20, label %bucle_arc_alloc_sized.exit.thread.i, label %bucle_arc_alloc_sized.exit.i

bucle_arc_alloc_sized.exit.i:                     ; preds = %alloc.i.i
  store i64 1, ptr %hdr.i.i, align 4
  %21 = getelementptr inbounds nuw i8, ptr %hdr.i.i, i64 8
  store i32 %10, ptr %21, align 4
  %22 = getelementptr inbounds nuw i8, ptr %hdr.i.i, i64 12
  store i32 0, ptr %22, align 4
  %payload.i.i = getelementptr i8, ptr %hdr.i.i, i64 16
  %23 = icmp eq ptr %payload.i.i, null
  br i1 %23, label %bucle_arc_alloc_sized.exit.thread.i, label %buchar_string_alloc.exit

bucle_arc_alloc_sized.exit.thread.i:              ; preds = %bucle_arc_alloc_sized.exit.i, %alloc.i.i, %lookup.i.i, %13
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.40) #31
  unreachable

buchar_string_alloc.exit:                         ; preds = %bucle_arc_alloc_sized.exit.i
  %24 = add nsw i64 %15, -41
  %25 = getelementptr i8, ptr %hdr.i.i, i64 24
  store i64 %24, ptr %25, align 8, !tbaa !77
  %26 = getelementptr i8, ptr %hdr.i.i, i64 40
  %27 = getelementptr i8, ptr %hdr.i.i, i64 32
  store ptr %26, ptr %27, align 8, !tbaa !64
  store i8 0, ptr %26, align 8, !tbaa !51
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %26, ptr align 1 %0, i64 %1, i1 false)
  %28 = getelementptr inbounds nuw i8, ptr %26, i64 %1
  store i8 0, ptr %28, align 1, !tbaa !51
  store i64 %1, ptr %payload.i.i, align 8, !tbaa !67
  ret ptr %payload.i.i
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #12

; Function Attrs: nofree norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i64 0, 2) i64 @buchar_string_eq(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #13 {
  %3 = load i64, ptr %0, align 8, !tbaa !67
  %4 = load i64, ptr %1, align 8, !tbaa !67
  %5 = icmp eq i64 %3, %4
  br i1 %5, label %6, label %.loopexit

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %8 = load ptr, ptr %7, align 8, !tbaa !64
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %10 = load ptr, ptr %9, align 8, !tbaa !64
  br label %11

11:                                               ; preds = %16, %6
  %12 = phi i64 [ 0, %6 ], [ %13, %16 ]
  %13 = add i64 %12, 8
  %.not.not.not = icmp sgt i64 %13, %3
  br i1 %.not.not.not, label %14, label %16

14:                                               ; preds = %11
  %15 = icmp slt i64 %12, %3
  br i1 %15, label %.preheader, label %.loopexit

16:                                               ; preds = %11
  %17 = getelementptr inbounds i8, ptr %8, i64 %12
  %18 = load i64, ptr %17, align 1
  %19 = getelementptr inbounds i8, ptr %10, i64 %12
  %20 = load i64, ptr %19, align 1
  %21 = icmp eq i64 %18, %20
  br i1 %21, label %11, label %.loopexit, !llvm.loop !68

22:                                               ; preds = %.preheader
  %23 = add i64 %25, 1
  %24 = icmp eq i64 %23, %3
  br i1 %24, label %.loopexit, label %.preheader, !llvm.loop !70

.preheader:                                       ; preds = %14, %22
  %25 = phi i64 [ %23, %22 ], [ %12, %14 ]
  %26 = getelementptr inbounds i8, ptr %8, i64 %25
  %27 = load i8, ptr %26, align 1, !tbaa !51
  %28 = getelementptr inbounds i8, ptr %10, i64 %25
  %29 = load i8, ptr %28, align 1, !tbaa !51
  %30 = icmp eq i8 %27, %29
  br i1 %30, label %22, label %.loopexit

.loopexit:                                        ; preds = %16, %.preheader, %22, %14, %2
  %31 = phi i64 [ 0, %2 ], [ 1, %14 ], [ 1, %22 ], [ 0, %.preheader ], [ 0, %16 ]
  ret i64 %31
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write)
declare void @llvm.assume(i1 noundef) #14

; Function Attrs: nofree norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i64 @buchar_string_hash(ptr noundef readonly captures(none) %0) local_unnamed_addr #13 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !64
  %4 = load i64, ptr %0, align 8, !tbaa !67
  %5 = icmp sgt i64 %4, 0
  br i1 %5, label %6, label %.loopexit

6:                                                ; preds = %1
  %7 = and i64 %4, 3
  %8 = icmp samesign ult i64 %4, 4
  br i1 %8, label %38, label %9

9:                                                ; preds = %6
  %10 = and i64 %4, 9223372036854775804
  br label %11

11:                                               ; preds = %11, %9
  %12 = phi i64 [ 0, %9 ], [ %34, %11 ]
  %13 = phi i64 [ -3750763034362895579, %9 ], [ %33, %11 ]
  %14 = getelementptr inbounds nuw i8, ptr %3, i64 %12
  %15 = load i8, ptr %14, align 1, !tbaa !51
  %16 = zext i8 %15 to i64
  %17 = xor i64 %13, %16
  %18 = mul i64 %17, 1099511628211
  %19 = getelementptr inbounds nuw i8, ptr %14, i64 1
  %20 = load i8, ptr %19, align 1, !tbaa !51
  %21 = zext i8 %20 to i64
  %22 = xor i64 %18, %21
  %23 = mul i64 %22, 1099511628211
  %24 = getelementptr inbounds nuw i8, ptr %14, i64 2
  %25 = load i8, ptr %24, align 1, !tbaa !51
  %26 = zext i8 %25 to i64
  %27 = xor i64 %23, %26
  %28 = mul i64 %27, 1099511628211
  %29 = getelementptr inbounds nuw i8, ptr %14, i64 3
  %30 = load i8, ptr %29, align 1, !tbaa !51
  %31 = zext i8 %30 to i64
  %32 = xor i64 %28, %31
  %33 = mul i64 %32, 1099511628211
  %34 = add nuw nsw i64 %12, 4
  %35 = icmp eq i64 %34, %10
  br i1 %35, label %36, label %11, !llvm.loop !71

36:                                               ; preds = %11
  %37 = icmp eq i64 %7, 0
  br i1 %37, label %.loopexit, label %38

38:                                               ; preds = %36, %6
  %39 = phi i64 [ 0, %6 ], [ %10, %36 ]
  %40 = phi i64 [ -3750763034362895579, %6 ], [ %33, %36 ]
  %41 = icmp ne i64 %7, 0
  tail call void @llvm.assume(i1 %41)
  br label %42

42:                                               ; preds = %42, %38
  %43 = phi i64 [ %51, %42 ], [ %39, %38 ]
  %44 = phi i64 [ %50, %42 ], [ %40, %38 ]
  %45 = phi i64 [ %52, %42 ], [ 0, %38 ]
  %46 = getelementptr inbounds nuw i8, ptr %3, i64 %43
  %47 = load i8, ptr %46, align 1, !tbaa !51
  %48 = zext i8 %47 to i64
  %49 = xor i64 %44, %48
  %50 = mul i64 %49, 1099511628211
  %51 = add nuw nsw i64 %43, 1
  %52 = add nuw nsw i64 %45, 1
  %53 = icmp eq i64 %52, %7
  br i1 %53, label %.loopexit, label %42, !llvm.loop !72

.loopexit:                                        ; preds = %42, %36, %1
  %54 = phi i64 [ -3750763034362895579, %1 ], [ %33, %36 ], [ %50, %42 ]
  ret i64 %54
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umax.i64(i64, i64) #15

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #16

; Function Attrs: mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @realloc(ptr allocptr noundef captures(none), i64 noundef) local_unnamed_addr #17

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_string_noeol(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !64
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.172, ptr noundef %3) #31
  ret void
}

; Function Attrs: nounwind uwtable
define internal void @buchar_assoc_arc_destructor(ptr noundef readonly captures(none) %0) #18 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %3 = load i64, ptr %2, align 8, !tbaa !49
  %4 = icmp sgt i64 %3, 0
  br i1 %4, label %5, label %.loopexit

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 72
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 56
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 80
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 64
  br label %19

.loopexit:                                        ; preds = %38, %1
  %12 = load ptr, ptr %0, align 8, !tbaa !50
  tail call void @bucle_pool_free(ptr noundef %12)
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %14 = load ptr, ptr %13, align 8, !tbaa !52
  tail call void @bucle_pool_free(ptr noundef %14)
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %16 = load ptr, ptr %15, align 8, !tbaa !54
  tail call void @bucle_pool_free(ptr noundef %16)
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %18 = load ptr, ptr %17, align 8, !tbaa !62
  tail call void @bucle_pool_free(ptr noundef %18)
  ret void

19:                                               ; preds = %5, %38
  %20 = phi i64 [ %3, %5 ], [ %39, %38 ]
  %21 = phi i64 [ 0, %5 ], [ %40, %38 ]
  %22 = load ptr, ptr %0, align 8, !tbaa !50
  %23 = getelementptr inbounds nuw i8, ptr %22, i64 %21
  %24 = load i8, ptr %23, align 1, !tbaa !51
  %25 = icmp eq i8 %24, 1
  br i1 %25, label %26, label %38

26:                                               ; preds = %19
  %27 = load ptr, ptr %6, align 8, !tbaa !74
  %.not.i = icmp eq ptr %27, null
  br i1 %.not.i, label %buchar_arc_elem_release.exit, label %do.i

do.i:                                             ; preds = %26
  %28 = load ptr, ptr %7, align 8, !tbaa !54
  %29 = load i64, ptr %8, align 8, !tbaa !55
  %30 = mul i64 %29, %21
  %31 = getelementptr inbounds i8, ptr %28, i64 %30
  tail call void %27(i64 2, ptr %31) #31
  br label %buchar_arc_elem_release.exit

buchar_arc_elem_release.exit:                     ; preds = %26, %do.i
  %32 = load ptr, ptr %9, align 8, !tbaa !75
  %.not.i3 = icmp eq ptr %32, null
  br i1 %.not.i3, label %buchar_arc_elem_release.exit5, label %do.i4

do.i4:                                            ; preds = %buchar_arc_elem_release.exit
  %33 = load ptr, ptr %10, align 8, !tbaa !62
  %34 = load i64, ptr %11, align 8, !tbaa !63
  %35 = mul i64 %34, %21
  %36 = getelementptr inbounds i8, ptr %33, i64 %35
  tail call void %32(i64 2, ptr %36) #31
  br label %buchar_arc_elem_release.exit5

buchar_arc_elem_release.exit5:                    ; preds = %buchar_arc_elem_release.exit, %do.i4
  %37 = load i64, ptr %2, align 8, !tbaa !49
  br label %38

38:                                               ; preds = %19, %buchar_arc_elem_release.exit5
  %39 = phi i64 [ %20, %19 ], [ %37, %buchar_arc_elem_release.exit5 ]
  %40 = add nuw nsw i64 %21, 1
  %41 = icmp slt i64 %40, %39
  br i1 %41, label %19, label %.loopexit, !llvm.loop !78
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare { i64, i1 } @llvm.umul.with.overflow.i64(i64, i64) #15

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #19

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @calloc(i64 noundef, i64 noundef) local_unnamed_addr #20

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias ptr @bucle_arc_alloc(i32 noundef %0) local_unnamed_addr #11 {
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

; Function Attrs: nofree nounwind uwtable
define dso_local nonnull ptr @buchar_assoc_new(i64 noundef %0, i64 noundef %1, ptr noundef %2, ptr noundef %3, ptr noundef %4) local_unnamed_addr #10 {
  %6 = load i32, ptr @kBucharAssocTypeId, align 4, !tbaa !29
  %7 = icmp eq i32 %6, 0
  %count.i2.pre = load i32, ptr @bucle_arc_count, align 4
  br i1 %7, label %8, label %12

8:                                                ; preds = %5
  %9 = icmp ugt i32 %count.i2.pre, 63
  br i1 %9, label %registry_full.i, label %bucle_arc_register_type.exit

registry_full.i:                                  ; preds = %8
  %10 = sext i32 %count.i2.pre to i64
  tail call void @bucle_rt_extent_error(ptr nonnull @.bucle_arc_site, i64 %10)
  unreachable

bucle_arc_register_type.exit:                     ; preds = %8
  %idx.i = zext nneg i32 %count.i2.pre to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  store ptr @kBucharAssocDesc, ptr %slot.i, align 8
  %11 = add nuw nsw i32 %count.i2.pre, 1
  store i32 %11, ptr @bucle_arc_count, align 4
  store i32 %count.i2.pre, ptr @kBucharAssocTypeId, align 4, !tbaa !29
  br label %12

12:                                               ; preds = %5, %bucle_arc_register_type.exit
  %count.i2 = phi i32 [ %count.i2.pre, %5 ], [ %11, %bucle_arc_register_type.exit ]
  %13 = phi i32 [ %6, %5 ], [ %count.i2.pre, %bucle_arc_register_type.exit ]
  %14 = icmp eq i32 %13, 0
  %15 = icmp uge i32 %13, %count.i2
  %16 = or i1 %14, %15
  br i1 %16, label %bucle_arc_alloc.exit.thread, label %lookup.i

lookup.i:                                         ; preds = %12
  %idx.i3 = sext i32 %13 to i64
  %slot.i4 = getelementptr inbounds ptr, ptr @bucle_arc_registry, i64 %idx.i3
  %desc.i = load ptr, ptr %slot.i4, align 8
  %17 = icmp eq ptr %desc.i, null
  br i1 %17, label %bucle_arc_alloc.exit.thread, label %alloc.i

alloc.i:                                          ; preds = %lookup.i
  %szp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 8
  %psize.i = load i64, ptr %szp.i, align 4
  %total.i = add i64 %psize.i, 16
  %hdr.i = tail call ptr @bucle_pool_malloc(i64 %total.i)
  %18 = icmp eq ptr %hdr.i, null
  br i1 %18, label %bucle_arc_alloc.exit.thread, label %bucle_arc_alloc.exit

bucle_arc_alloc.exit:                             ; preds = %alloc.i
  store i64 1, ptr %hdr.i, align 4
  %19 = getelementptr inbounds nuw i8, ptr %hdr.i, i64 8
  store i32 %13, ptr %19, align 4
  %20 = getelementptr inbounds nuw i8, ptr %hdr.i, i64 12
  store i32 0, ptr %20, align 4
  %payload.i = getelementptr i8, ptr %hdr.i, i64 16
  %21 = icmp eq ptr %payload.i, null
  br i1 %21, label %bucle_arc_alloc.exit.thread, label %22

bucle_arc_alloc.exit.thread:                      ; preds = %12, %lookup.i, %alloc.i, %bucle_arc_alloc.exit
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.12.81) #31
  unreachable

22:                                               ; preds = %bucle_arc_alloc.exit
  %23 = getelementptr i8, ptr %hdr.i, i64 72
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(56) %payload.i, i8 0, i64 56, i1 false)
  store i64 %0, ptr %23, align 8, !tbaa !55
  %24 = getelementptr i8, ptr %hdr.i, i64 80
  store i64 %1, ptr %24, align 8, !tbaa !63
  %25 = getelementptr i8, ptr %hdr.i, i64 88
  store ptr %2, ptr %25, align 8, !tbaa !74
  %26 = getelementptr i8, ptr %hdr.i, i64 96
  store ptr %3, ptr %26, align 8, !tbaa !75
  %27 = getelementptr i8, ptr %hdr.i, i64 104
  store ptr %4, ptr %27, align 8, !tbaa !48
  %28 = getelementptr i8, ptr %hdr.i, i64 112
  store i64 -1, ptr %28, align 8, !tbaa !60
  ret ptr %payload.i
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @buchar_assoc_len(ptr noundef readonly captures(none) %0) local_unnamed_addr #21 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %3 = load i64, ptr %2, align 8, !tbaa !42
  ret i64 %3
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @buchar_assoc_capacity(ptr noundef readonly captures(none) %0) local_unnamed_addr #21 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %3 = load i64, ptr %2, align 8, !tbaa !49
  ret i64 %3
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i64 -128, 128) i64 @buchar_assoc_slot_state(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #22 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %4 = load i64, ptr %3, align 8, !tbaa !49
  %5 = icmp ult i64 %1, %4
  br i1 %5, label %6, label %11

6:                                                ; preds = %2
  %7 = load ptr, ptr %0, align 8, !tbaa !50
  %8 = getelementptr inbounds i8, ptr %7, i64 %1
  %9 = load i8, ptr %8, align 1, !tbaa !51
  %10 = sext i8 %9 to i64
  br label %11

11:                                               ; preds = %2, %6
  %12 = phi i64 [ %10, %6 ], [ 0, %2 ]
  ret i64 %12
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local ptr @buchar_assoc_slot_key(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #21 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %4 = load ptr, ptr %3, align 8, !tbaa !54
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 56
  %6 = load i64, ptr %5, align 8, !tbaa !55
  %7 = mul i64 %6, %1
  %8 = getelementptr inbounds i8, ptr %4, i64 %7
  ret ptr %8
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local ptr @buchar_assoc_slot_value(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #21 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %4 = load ptr, ptr %3, align 8, !tbaa !62
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 64
  %6 = load i64, ptr %5, align 8, !tbaa !63
  %7 = mul i64 %6, %1
  %8 = getelementptr inbounds i8, ptr %4, i64 %7
  ret ptr %8
}

; Function Attrs: nounwind uwtable
define dso_local void @buchar_assoc_insert(ptr noundef captures(none) %0, ptr noundef %1, ptr noundef %2) local_unnamed_addr #23 {
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 88
  %5 = load ptr, ptr %4, align 8, !tbaa !48
  %6 = tail call i64 %5(i64 noundef 0, ptr noundef %1, ptr noundef null) #31
  %7 = load ptr, ptr %4, align 8, !tbaa !48
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %9 = load i64, ptr %8, align 8, !tbaa !49
  %10 = icmp eq i64 %9, 0
  br i1 %10, label %.loopexit, label %11

11:                                               ; preds = %3
  %12 = add i64 %9, -1
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 56
  br label %16

16:                                               ; preds = %34, %11
  %17 = phi i64 [ %6, %11 ], [ %35, %34 ]
  %18 = and i64 %17, %12
  %19 = load ptr, ptr %0, align 8, !tbaa !50
  %20 = getelementptr inbounds i8, ptr %19, i64 %18
  %21 = load i8, ptr %20, align 1, !tbaa !51
  switch i8 %21, label %34 [
    i8 0, label %.loopexit
    i8 1, label %22
  ]

22:                                               ; preds = %16
  %23 = load ptr, ptr %14, align 8, !tbaa !52
  %24 = getelementptr inbounds i64, ptr %23, i64 %18
  %25 = load i64, ptr %24, align 8, !tbaa !53
  %26 = icmp eq i64 %25, %6
  br i1 %26, label %27, label %34

27:                                               ; preds = %22
  %28 = load ptr, ptr %13, align 8, !tbaa !54
  %29 = load i64, ptr %15, align 8, !tbaa !55
  %30 = mul i64 %29, %18
  %31 = getelementptr inbounds i8, ptr %28, i64 %30
  %32 = tail call i64 %7(i64 noundef 1, ptr noundef %31, ptr noundef %1) #31
  %33 = icmp eq i64 %32, 0
  br i1 %33, label %34, label %36

34:                                               ; preds = %27, %22, %16
  %35 = add nuw i64 %18, 1
  br label %16, !llvm.loop !56

36:                                               ; preds = %27
  %37 = icmp sgt i64 %18, -1
  br i1 %37, label %38, label %.loopexit

38:                                               ; preds = %36
  tail call fastcc void @assoc_duplicate_error()
  unreachable

.loopexit:                                        ; preds = %16, %3, %36
  tail call fastcc void @assoc_insert_new(ptr noundef nonnull %0, ptr noundef %1, ptr noundef %2, i64 noundef %6, ptr noundef nonnull @.str.17.86, ptr noundef nonnull @.str.18.87)
  ret void
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define internal fastcc void @assoc_duplicate_error() unnamed_addr #24 {
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #32
  unreachable
}

; Function Attrs: nounwind uwtable
define internal fastcc void @assoc_insert_new(ptr noundef captures(none) %0, ptr noundef %1, ptr noundef %2, i64 noundef %3, ptr noundef %4, ptr noundef %5) unnamed_addr #18 {
  %7 = ptrtoint ptr %1 to i64
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %9 = load ptr, ptr %8, align 8, !tbaa !54
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %11 = load ptr, ptr %10, align 8, !tbaa !62
  %12 = ptrtoint ptr %11 to i64
  %13 = icmp eq ptr %9, null
  %14 = icmp ult ptr %1, %9
  %15 = or i1 %13, %14
  br i1 %15, label %25, label %16

16:                                               ; preds = %6
  %17 = ptrtoint ptr %9 to i64
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %19 = load i64, ptr %18, align 8, !tbaa !49
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 56
  %21 = load i64, ptr %20, align 8, !tbaa !55
  %22 = mul i64 %21, %19
  %23 = add i64 %22, %17
  %24 = icmp ugt i64 %23, %7
  br i1 %24, label %61, label %25

25:                                               ; preds = %16, %6
  %26 = icmp eq ptr %11, null
  %27 = icmp ult ptr %1, %11
  %28 = or i1 %26, %27
  br i1 %28, label %37, label %29

29:                                               ; preds = %25
  %30 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %31 = load i64, ptr %30, align 8, !tbaa !49
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 64
  %33 = load i64, ptr %32, align 8, !tbaa !63
  %34 = mul i64 %33, %31
  %35 = add i64 %34, %12
  %36 = icmp ugt i64 %35, %7
  br i1 %36, label %61, label %37

37:                                               ; preds = %25, %29
  %38 = ptrtoint ptr %2 to i64
  %39 = icmp ult ptr %2, %9
  %40 = or i1 %13, %39
  br i1 %40, label %50, label %41

41:                                               ; preds = %37
  %42 = ptrtoint ptr %9 to i64
  %43 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %44 = load i64, ptr %43, align 8, !tbaa !49
  %45 = getelementptr inbounds nuw i8, ptr %0, i64 56
  %46 = load i64, ptr %45, align 8, !tbaa !55
  %47 = mul i64 %46, %44
  %48 = add i64 %47, %42
  %49 = icmp ugt i64 %48, %38
  br i1 %49, label %61, label %50

50:                                               ; preds = %41, %37
  %51 = icmp ult ptr %2, %11
  %52 = or i1 %26, %51
  br i1 %52, label %101, label %53

53:                                               ; preds = %50
  %54 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %55 = load i64, ptr %54, align 8, !tbaa !49
  %56 = getelementptr inbounds nuw i8, ptr %0, i64 64
  %57 = load i64, ptr %56, align 8, !tbaa !63
  %58 = mul i64 %57, %55
  %59 = add i64 %58, %12
  %60 = icmp ugt i64 %59, %38
  br i1 %60, label %61, label %101

61:                                               ; preds = %16, %29, %41, %53
  %62 = getelementptr inbounds nuw i8, ptr %0, i64 56
  %63 = load i64, ptr %62, align 8, !tbaa !55
  %64 = tail call i64 @llvm.umax.i64(i64 %63, i64 1)
  %65 = icmp ult i64 %63, 257
  br i1 %65, label %66, label %70

66:                                               ; preds = %61
  %67 = tail call ptr @bucle_pool_malloc(i64 noundef %64)
  %68 = icmp eq ptr %67, null
  br i1 %68, label %79, label %69

69:                                               ; preds = %66
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(1) %67, i8 0, i64 range(i64 0, 257) %64, i1 false)
  br label %bucle_pool_calloc.exit

70:                                               ; preds = %61
  %71 = icmp ugt i64 %63, -17
  br i1 %71, label %79, label %72

72:                                               ; preds = %70
  %73 = add nuw i64 %64, 16
  %74 = tail call ptr @calloc(i64 noundef 1, i64 noundef range(i64 273, 0) %73) #33
  %75 = icmp eq ptr %74, null
  br i1 %75, label %79, label %76

76:                                               ; preds = %72
  %77 = getelementptr inbounds nuw i8, ptr %74, i64 8
  store i64 5498700876338124098, ptr %77, align 8, !tbaa !79
  %78 = getelementptr inbounds nuw i8, ptr %74, i64 16
  br label %bucle_pool_calloc.exit

79:                                               ; preds = %72, %70, %66
  tail call void @bucle_rt_out_of_memory(ptr noundef %4) #31
  unreachable

bucle_pool_calloc.exit:                           ; preds = %76, %69
  %80 = phi ptr [ %78, %76 ], [ %67, %69 ]
  %81 = getelementptr inbounds nuw i8, ptr %0, i64 64
  %82 = load i64, ptr %81, align 8, !tbaa !63
  %83 = tail call i64 @llvm.umax.i64(i64 %82, i64 1)
  %84 = icmp ult i64 %82, 257
  br i1 %84, label %85, label %89

85:                                               ; preds = %bucle_pool_calloc.exit
  %86 = tail call ptr @bucle_pool_malloc(i64 noundef %83)
  %87 = icmp eq ptr %86, null
  br i1 %87, label %98, label %88

88:                                               ; preds = %85
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(1) %86, i8 0, i64 range(i64 0, 257) %83, i1 false)
  br label %bucle_pool_calloc.exit6

89:                                               ; preds = %bucle_pool_calloc.exit
  %90 = icmp ugt i64 %82, -17
  br i1 %90, label %98, label %91

91:                                               ; preds = %89
  %92 = add nuw i64 %83, 16
  %93 = tail call ptr @calloc(i64 noundef 1, i64 noundef range(i64 273, 0) %92) #33
  %94 = icmp eq ptr %93, null
  br i1 %94, label %98, label %95

95:                                               ; preds = %91
  %96 = getelementptr inbounds nuw i8, ptr %93, i64 8
  store i64 5498700876338124098, ptr %96, align 8, !tbaa !79
  %97 = getelementptr inbounds nuw i8, ptr %93, i64 16
  br label %bucle_pool_calloc.exit6

98:                                               ; preds = %91, %89, %85
  tail call void @bucle_rt_out_of_memory(ptr noundef %5) #31
  unreachable

bucle_pool_calloc.exit6:                          ; preds = %95, %88
  %99 = phi ptr [ %97, %95 ], [ %86, %88 ]
  %100 = load i64, ptr %62, align 8, !tbaa !55
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %80, ptr align 1 %1, i64 %100, i1 false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %99, ptr align 1 %2, i64 %82, i1 false)
  br label %101

101:                                              ; preds = %50, %bucle_pool_calloc.exit6, %53
  %102 = phi i1 [ true, %bucle_pool_calloc.exit6 ], [ false, %53 ], [ false, %50 ]
  %103 = phi ptr [ %80, %bucle_pool_calloc.exit6 ], [ %1, %53 ], [ %1, %50 ]
  %104 = phi ptr [ %99, %bucle_pool_calloc.exit6 ], [ %2, %53 ], [ %2, %50 ]
  %105 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %106 = load i64, ptr %105, align 8, !tbaa !49
  %107 = icmp eq i64 %106, 0
  br i1 %107, label %.thread10, label %108

108:                                              ; preds = %101
  %109 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %110 = load i64, ptr %109, align 8, !tbaa !82
  %111 = shl i64 %110, 2
  %112 = add i64 %111, 4
  %113 = mul i64 %106, 3
  %114 = icmp sgt i64 %112, %113
  br i1 %114, label %115, label %._crit_edge

._crit_edge:                                      ; preds = %108
  %.pre = load ptr, ptr %0, align 8, !tbaa !50
  %.pre22 = add i64 %106, -1
  br label %266

115:                                              ; preds = %108
  %116 = shl i64 %106, 1
  %117 = icmp slt i64 %116, 0
  br i1 %117, label %118, label %119

118:                                              ; preds = %115
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.13.82, i64 noundef range(i64 0, -1) %116) #31
  unreachable

119:                                              ; preds = %115
  %120 = tail call i64 @llvm.umax.i64(i64 range(i64 0, -1) %116, i64 1)
  %121 = icmp samesign ult i64 %116, 257
  br i1 %121, label %.thread10, label %126

.thread10:                                        ; preds = %101, %119
  %122 = phi i64 [ %120, %119 ], [ 8, %101 ]
  %123 = phi i64 [ %116, %119 ], [ 8, %101 ]
  %124 = tail call ptr @bucle_pool_malloc(i64 noundef %122)
  %125 = icmp eq ptr %124, null
  br i1 %125, label %130, label %134

126:                                              ; preds = %119
  %127 = add nuw i64 %120, 16
  %128 = tail call ptr @calloc(i64 noundef 1, i64 noundef range(i64 273, 0) %127) #33
  %129 = icmp eq ptr %128, null
  br i1 %129, label %130, label %bucle_pool_calloc.exit.i

130:                                              ; preds = %126, %.thread10
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.13.82) #31
  unreachable

bucle_pool_calloc.exit.i:                         ; preds = %126
  %131 = getelementptr inbounds nuw i8, ptr %128, i64 8
  store i64 5498700876338124098, ptr %131, align 8, !tbaa !79
  %132 = icmp samesign ugt i64 %116, 2305843009213693951
  br i1 %132, label %133, label %141

133:                                              ; preds = %bucle_pool_calloc.exit.i
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.14.83, i64 noundef range(i64 0, -1) %116) #31
  unreachable

134:                                              ; preds = %.thread10
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(1) %124, i8 0, i64 range(i64 0, 257) %122, i1 false)
  %135 = shl nuw nsw i64 %122, 3
  %136 = icmp samesign ult i64 %123, 33
  br i1 %136, label %137, label %.thread35.i

137:                                              ; preds = %134
  %138 = tail call ptr @bucle_pool_malloc(i64 noundef %135)
  %139 = icmp eq ptr %138, null
  br i1 %139, label %155, label %140

140:                                              ; preds = %137
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(1) %138, i8 0, i64 range(i64 0, 257) %135, i1 false)
  br label %bucle_pool_calloc.exit9.i

141:                                              ; preds = %bucle_pool_calloc.exit.i
  %142 = getelementptr inbounds nuw i8, ptr %128, i64 16
  %143 = shl nuw i64 %120, 3
  %144 = icmp samesign ugt i64 %116, 2305843009213693949
  br i1 %144, label %155, label %.thread35.i

.thread35.i:                                      ; preds = %141, %134
  %145 = phi i64 [ %120, %141 ], [ %122, %134 ]
  %146 = phi i64 [ %116, %141 ], [ %123, %134 ]
  %147 = phi ptr [ %142, %141 ], [ %124, %134 ]
  %148 = phi i64 [ %143, %141 ], [ %135, %134 ]
  %149 = add nuw i64 %148, 16
  %150 = tail call ptr @calloc(i64 noundef 1, i64 noundef range(i64 273, 0) %149) #33
  %151 = icmp eq ptr %150, null
  br i1 %151, label %155, label %152

152:                                              ; preds = %.thread35.i
  %153 = getelementptr inbounds nuw i8, ptr %150, i64 8
  store i64 5498700876338124098, ptr %153, align 8, !tbaa !79
  %154 = getelementptr inbounds nuw i8, ptr %150, i64 16
  br label %bucle_pool_calloc.exit9.i

155:                                              ; preds = %.thread35.i, %141, %137
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.14.83) #31
  unreachable

bucle_pool_calloc.exit9.i:                        ; preds = %152, %140
  %156 = phi i64 [ %145, %152 ], [ %122, %140 ]
  %157 = phi i64 [ %146, %152 ], [ %123, %140 ]
  %158 = phi ptr [ %147, %152 ], [ %124, %140 ]
  %159 = phi ptr [ %154, %152 ], [ %138, %140 ]
  %160 = getelementptr inbounds nuw i8, ptr %0, i64 56
  %161 = load i64, ptr %160, align 8, !tbaa !55
  %162 = icmp eq i64 %161, 0
  br i1 %162, label %167, label %163

163:                                              ; preds = %bucle_pool_calloc.exit9.i
  %164 = tail call { i64, i1 } @llvm.umul.with.overflow.i64(i64 %161, i64 range(i64 0, -1) %157)
  %165 = extractvalue { i64, i1 } %164, 1
  br i1 %165, label %166, label %167

166:                                              ; preds = %163
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.15.84, i64 noundef range(i64 0, -1) %157) #31
  unreachable

167:                                              ; preds = %163, %bucle_pool_calloc.exit9.i
  %168 = tail call i64 @llvm.umax.i64(i64 %161, i64 1)
  %169 = tail call { i64, i1 } @llvm.umul.with.overflow.i64(i64 %168, i64 %156)
  %170 = extractvalue { i64, i1 } %169, 1
  br i1 %170, label %187, label %171

171:                                              ; preds = %167
  %172 = mul i64 %168, %156
  %173 = icmp ult i64 %172, 257
  br i1 %173, label %174, label %178

174:                                              ; preds = %171
  %175 = tail call ptr @bucle_pool_malloc(i64 noundef %172)
  %176 = icmp eq ptr %175, null
  br i1 %176, label %187, label %177

177:                                              ; preds = %174
  tail call void @llvm.memset.p0.i64(ptr nonnull align 1 %175, i8 0, i64 range(i64 0, 257) %172, i1 false)
  br label %bucle_pool_calloc.exit10.i

178:                                              ; preds = %171
  %179 = icmp ugt i64 %172, -17
  br i1 %179, label %187, label %180

180:                                              ; preds = %178
  %181 = add nuw i64 %172, 16
  %182 = tail call ptr @calloc(i64 noundef 1, i64 noundef range(i64 273, 0) %181) #33
  %183 = icmp eq ptr %182, null
  br i1 %183, label %187, label %184

184:                                              ; preds = %180
  %185 = getelementptr inbounds nuw i8, ptr %182, i64 8
  store i64 5498700876338124098, ptr %185, align 8, !tbaa !79
  %186 = getelementptr inbounds nuw i8, ptr %182, i64 16
  br label %bucle_pool_calloc.exit10.i

187:                                              ; preds = %180, %178, %174, %167
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.15.84) #31
  unreachable

bucle_pool_calloc.exit10.i:                       ; preds = %184, %177
  %188 = phi ptr [ %186, %184 ], [ %175, %177 ]
  %189 = getelementptr inbounds nuw i8, ptr %0, i64 64
  %190 = load i64, ptr %189, align 8, !tbaa !63
  %191 = icmp eq i64 %190, 0
  br i1 %191, label %196, label %192

192:                                              ; preds = %bucle_pool_calloc.exit10.i
  %193 = tail call { i64, i1 } @llvm.umul.with.overflow.i64(i64 %190, i64 range(i64 0, -1) %157)
  %194 = extractvalue { i64, i1 } %193, 1
  br i1 %194, label %195, label %196

195:                                              ; preds = %192
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.16.85, i64 noundef range(i64 0, -1) %157) #31
  unreachable

196:                                              ; preds = %192, %bucle_pool_calloc.exit10.i
  %197 = tail call i64 @llvm.umax.i64(i64 %190, i64 1)
  %198 = tail call { i64, i1 } @llvm.umul.with.overflow.i64(i64 %197, i64 %156)
  %199 = extractvalue { i64, i1 } %198, 1
  br i1 %199, label %216, label %200

200:                                              ; preds = %196
  %201 = mul i64 %197, %156
  %202 = icmp ult i64 %201, 257
  br i1 %202, label %203, label %207

203:                                              ; preds = %200
  %204 = tail call ptr @bucle_pool_malloc(i64 noundef %201)
  %205 = icmp eq ptr %204, null
  br i1 %205, label %216, label %206

206:                                              ; preds = %203
  tail call void @llvm.memset.p0.i64(ptr nonnull align 1 %204, i8 0, i64 range(i64 0, 257) %201, i1 false)
  br label %bucle_pool_calloc.exit11.i

207:                                              ; preds = %200
  %208 = icmp ugt i64 %201, -17
  br i1 %208, label %216, label %209

209:                                              ; preds = %207
  %210 = add nuw i64 %201, 16
  %211 = tail call ptr @calloc(i64 noundef 1, i64 noundef range(i64 273, 0) %210) #33
  %212 = icmp eq ptr %211, null
  br i1 %212, label %216, label %213

213:                                              ; preds = %209
  %214 = getelementptr inbounds nuw i8, ptr %211, i64 8
  store i64 5498700876338124098, ptr %214, align 8, !tbaa !79
  %215 = getelementptr inbounds nuw i8, ptr %211, i64 16
  br label %bucle_pool_calloc.exit11.i

216:                                              ; preds = %209, %207, %203, %196
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.16.85) #31
  unreachable

bucle_pool_calloc.exit11.i:                       ; preds = %213, %206
  %217 = phi ptr [ %215, %213 ], [ %204, %206 ]
  %218 = add nsw i64 %157, -1
  %219 = load i64, ptr %105, align 8, !tbaa !49
  %220 = icmp sgt i64 %219, 0
  %221 = load ptr, ptr %0, align 8, !tbaa !50
  br i1 %220, label %222, label %buchar_assoc_rehash.exit

222:                                              ; preds = %bucle_pool_calloc.exit11.i
  %223 = getelementptr inbounds nuw i8, ptr %0, i64 8
  br label %224

224:                                              ; preds = %255, %222
  %225 = phi i64 [ 0, %222 ], [ %256, %255 ]
  %226 = getelementptr inbounds nuw i8, ptr %221, i64 %225
  %227 = load i8, ptr %226, align 1, !tbaa !51
  %228 = icmp eq i8 %227, 1
  br i1 %228, label %229, label %255

229:                                              ; preds = %224
  %230 = load ptr, ptr %223, align 8, !tbaa !52
  %231 = getelementptr inbounds nuw i64, ptr %230, i64 %225
  %232 = load i64, ptr %231, align 8, !tbaa !53
  br label %233

233:                                              ; preds = %233, %229
  %234 = phi i64 [ %232, %229 ], [ %239, %233 ]
  %235 = and i64 %234, %218
  %236 = getelementptr inbounds i8, ptr %158, i64 %235
  %237 = load i8, ptr %236, align 1, !tbaa !51
  %238 = icmp eq i8 %237, 1
  %239 = add i64 %235, 1
  br i1 %238, label %233, label %240, !llvm.loop !83

240:                                              ; preds = %233
  %241 = getelementptr inbounds i8, ptr %158, i64 %235
  store i8 1, ptr %241, align 1, !tbaa !51
  %242 = getelementptr inbounds i64, ptr %159, i64 %235
  store i64 %232, ptr %242, align 8, !tbaa !53
  %243 = load i64, ptr %160, align 8, !tbaa !55
  %244 = mul i64 %243, %235
  %245 = getelementptr inbounds i8, ptr %188, i64 %244
  %246 = load ptr, ptr %8, align 8, !tbaa !54
  %247 = mul i64 %243, %225
  %248 = getelementptr inbounds i8, ptr %246, i64 %247
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %245, ptr align 1 %248, i64 %243, i1 false)
  %249 = load i64, ptr %189, align 8, !tbaa !63
  %250 = mul i64 %249, %235
  %251 = getelementptr inbounds i8, ptr %217, i64 %250
  %252 = load ptr, ptr %10, align 8, !tbaa !62
  %253 = mul i64 %249, %225
  %254 = getelementptr inbounds i8, ptr %252, i64 %253
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %251, ptr align 1 %254, i64 %249, i1 false)
  br label %255

255:                                              ; preds = %240, %224
  %256 = add nuw nsw i64 %225, 1
  %257 = icmp eq i64 %256, %219
  br i1 %257, label %buchar_assoc_rehash.exit, label %224, !llvm.loop !84

buchar_assoc_rehash.exit:                         ; preds = %255, %bucle_pool_calloc.exit11.i
  tail call void @bucle_pool_free(ptr noundef %221)
  %258 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %259 = load ptr, ptr %258, align 8, !tbaa !52
  tail call void @bucle_pool_free(ptr noundef %259)
  %260 = load ptr, ptr %8, align 8, !tbaa !54
  tail call void @bucle_pool_free(ptr noundef %260)
  %261 = load ptr, ptr %10, align 8, !tbaa !62
  tail call void @bucle_pool_free(ptr noundef %261)
  store ptr %158, ptr %0, align 8, !tbaa !50
  store ptr %159, ptr %258, align 8, !tbaa !52
  store ptr %188, ptr %8, align 8, !tbaa !54
  store ptr %217, ptr %10, align 8, !tbaa !62
  %262 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %263 = load i64, ptr %262, align 8, !tbaa !42
  %264 = getelementptr inbounds nuw i8, ptr %0, i64 40
  store i64 %263, ptr %264, align 8, !tbaa !82
  store i64 %157, ptr %105, align 8, !tbaa !49
  %265 = getelementptr inbounds nuw i8, ptr %0, i64 96
  store i64 -1, ptr %265, align 8, !tbaa !60
  br label %266

266:                                              ; preds = %._crit_edge, %buchar_assoc_rehash.exit
  %.pre-phi = phi i64 [ %.pre22, %._crit_edge ], [ %218, %buchar_assoc_rehash.exit ]
  %267 = phi ptr [ %.pre, %._crit_edge ], [ %158, %buchar_assoc_rehash.exit ]
  %268 = and i64 %.pre-phi, %3
  %269 = getelementptr inbounds i8, ptr %267, i64 %268
  %270 = load i8, ptr %269, align 1, !tbaa !51
  %271 = icmp eq i8 %270, 0
  br i1 %271, label %.loopexit, label %.preheader

.preheader:                                       ; preds = %266, %.preheader
  %272 = phi i8 [ %282, %.preheader ], [ %270, %266 ]
  %273 = phi i64 [ %280, %.preheader ], [ %268, %266 ]
  %274 = phi i64 [ %278, %.preheader ], [ -1, %266 ]
  %275 = icmp eq i8 %272, 2
  %276 = icmp eq i64 %274, -1
  %277 = select i1 %275, i1 %276, i1 false
  %278 = select i1 %277, i64 %273, i64 %274
  %279 = add i64 %273, 1
  %280 = and i64 %279, %.pre-phi
  %281 = getelementptr inbounds i8, ptr %267, i64 %280
  %282 = load i8, ptr %281, align 1, !tbaa !51
  %283 = icmp eq i8 %282, 0
  br i1 %283, label %.loopexit, label %.preheader, !llvm.loop !85

.loopexit:                                        ; preds = %.preheader, %266
  %284 = phi i64 [ -1, %266 ], [ %278, %.preheader ]
  %285 = phi i64 [ %268, %266 ], [ %280, %.preheader ]
  %286 = icmp eq i64 %284, -1
  %287 = select i1 %286, i64 %285, i64 %284
  %288 = getelementptr inbounds i8, ptr %267, i64 %287
  store i8 1, ptr %288, align 1, !tbaa !51
  %289 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %290 = load ptr, ptr %289, align 8, !tbaa !52
  %291 = getelementptr inbounds i64, ptr %290, i64 %287
  store i64 %3, ptr %291, align 8, !tbaa !53
  %292 = load ptr, ptr %8, align 8, !tbaa !54
  %293 = getelementptr inbounds nuw i8, ptr %0, i64 56
  %294 = load i64, ptr %293, align 8, !tbaa !55
  %295 = mul i64 %294, %287
  %296 = getelementptr inbounds i8, ptr %292, i64 %295
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %296, ptr readonly align 1 %103, i64 %294, i1 false)
  %297 = getelementptr inbounds nuw i8, ptr %0, i64 72
  %298 = load ptr, ptr %297, align 8, !tbaa !74
  %.not.i = icmp eq ptr %298, null
  br i1 %.not.i, label %buchar_arc_elem_copyin.exit, label %do.i

do.i:                                             ; preds = %.loopexit
  %299 = load ptr, ptr %8, align 8, !tbaa !54
  %300 = load i64, ptr %293, align 8, !tbaa !55
  %301 = mul i64 %300, %287
  %302 = getelementptr inbounds i8, ptr %299, i64 %301
  tail call void %298(i64 0, ptr %302) #31
  br label %buchar_arc_elem_copyin.exit

buchar_arc_elem_copyin.exit:                      ; preds = %.loopexit, %do.i
  %303 = load ptr, ptr %10, align 8, !tbaa !62
  %304 = getelementptr inbounds nuw i8, ptr %0, i64 64
  %305 = load i64, ptr %304, align 8, !tbaa !63
  %306 = mul i64 %305, %287
  %307 = getelementptr inbounds i8, ptr %303, i64 %306
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %307, ptr readonly align 1 %104, i64 %305, i1 false)
  %308 = getelementptr inbounds nuw i8, ptr %0, i64 80
  %309 = load ptr, ptr %308, align 8, !tbaa !75
  %.not.i7 = icmp eq ptr %309, null
  br i1 %.not.i7, label %buchar_arc_elem_copyin.exit9, label %do.i8

do.i8:                                            ; preds = %buchar_arc_elem_copyin.exit
  %310 = load ptr, ptr %10, align 8, !tbaa !62
  %311 = load i64, ptr %304, align 8, !tbaa !63
  %312 = mul i64 %311, %287
  %313 = getelementptr inbounds i8, ptr %310, i64 %312
  tail call void %309(i64 0, ptr %313) #31
  br label %buchar_arc_elem_copyin.exit9

buchar_arc_elem_copyin.exit9:                     ; preds = %buchar_arc_elem_copyin.exit, %do.i8
  %314 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %315 = load i64, ptr %314, align 8, !tbaa !42
  %316 = add i64 %315, 1
  store i64 %316, ptr %314, align 8, !tbaa !42
  br i1 %286, label %317, label %321

317:                                              ; preds = %buchar_arc_elem_copyin.exit9
  %318 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %319 = load i64, ptr %318, align 8, !tbaa !82
  %320 = add i64 %319, 1
  store i64 %320, ptr %318, align 8, !tbaa !82
  br label %321

321:                                              ; preds = %buchar_arc_elem_copyin.exit9, %317
  br i1 %102, label %322, label %323

322:                                              ; preds = %321
  tail call void @bucle_pool_free(ptr noundef %103)
  tail call void @bucle_pool_free(ptr noundef %104)
  br label %323

323:                                              ; preds = %322, %321
  ret void
}

; Function Attrs: nounwind uwtable
define dso_local range(i64 0, 2) i64 @buchar_assoc_put(ptr noundef captures(none) %0, ptr noundef %1, ptr noundef %2) local_unnamed_addr #18 {
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 88
  %5 = load ptr, ptr %4, align 8, !tbaa !48
  %6 = tail call i64 %5(i64 noundef 0, ptr noundef %1, ptr noundef null) #31
  %7 = load ptr, ptr %4, align 8, !tbaa !48
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %9 = load i64, ptr %8, align 8, !tbaa !49
  %10 = icmp eq i64 %9, 0
  br i1 %10, label %.loopexit, label %11

11:                                               ; preds = %3
  %12 = add i64 %9, -1
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 56
  br label %16

16:                                               ; preds = %34, %11
  %17 = phi i64 [ %6, %11 ], [ %35, %34 ]
  %18 = and i64 %17, %12
  %19 = load ptr, ptr %0, align 8, !tbaa !50
  %20 = getelementptr inbounds i8, ptr %19, i64 %18
  %21 = load i8, ptr %20, align 1, !tbaa !51
  switch i8 %21, label %34 [
    i8 0, label %.loopexit
    i8 1, label %22
  ]

22:                                               ; preds = %16
  %23 = load ptr, ptr %14, align 8, !tbaa !52
  %24 = getelementptr inbounds i64, ptr %23, i64 %18
  %25 = load i64, ptr %24, align 8, !tbaa !53
  %26 = icmp eq i64 %25, %6
  br i1 %26, label %27, label %34

27:                                               ; preds = %22
  %28 = load ptr, ptr %13, align 8, !tbaa !54
  %29 = load i64, ptr %15, align 8, !tbaa !55
  %30 = mul i64 %29, %18
  %31 = getelementptr inbounds i8, ptr %28, i64 %30
  %32 = tail call i64 %7(i64 noundef 1, ptr noundef %31, ptr noundef %1) #31
  %33 = icmp eq i64 %32, 0
  br i1 %33, label %34, label %36

34:                                               ; preds = %27, %22, %16
  %35 = add nuw i64 %18, 1
  br label %16, !llvm.loop !86

36:                                               ; preds = %27
  %37 = icmp sgt i64 %18, -1
  br i1 %37, label %38, label %.loopexit

38:                                               ; preds = %36
  %39 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %40 = load ptr, ptr %39, align 8, !tbaa !62
  %41 = getelementptr inbounds nuw i8, ptr %0, i64 64
  %42 = load i64, ptr %41, align 8, !tbaa !63
  %43 = tail call i64 @llvm.umax.i64(i64 %42, i64 1)
  %44 = icmp ult i64 %42, 257
  br i1 %44, label %45, label %49

45:                                               ; preds = %38
  %46 = tail call ptr @bucle_pool_malloc(i64 noundef %43)
  %47 = icmp eq ptr %46, null
  br i1 %47, label %58, label %48

48:                                               ; preds = %45
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(1) %46, i8 0, i64 range(i64 0, 257) %43, i1 false)
  br label %bucle_pool_calloc.exit

49:                                               ; preds = %38
  %50 = icmp ugt i64 %42, -17
  br i1 %50, label %58, label %51

51:                                               ; preds = %49
  %52 = add nuw i64 %43, 16
  %53 = tail call ptr @calloc(i64 noundef 1, i64 noundef range(i64 273, 0) %52) #33
  %54 = icmp eq ptr %53, null
  br i1 %54, label %58, label %55

55:                                               ; preds = %51
  %56 = getelementptr inbounds nuw i8, ptr %53, i64 8
  store i64 5498700876338124098, ptr %56, align 8, !tbaa !79
  %57 = getelementptr inbounds nuw i8, ptr %53, i64 16
  br label %bucle_pool_calloc.exit

58:                                               ; preds = %51, %49, %45
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.19.88) #31
  unreachable

bucle_pool_calloc.exit:                           ; preds = %55, %48
  %59 = phi ptr [ %57, %55 ], [ %46, %48 ]
  %60 = mul i64 %42, %18
  %61 = getelementptr inbounds i8, ptr %40, i64 %60
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %59, ptr align 1 %2, i64 %42, i1 false)
  %62 = getelementptr inbounds nuw i8, ptr %0, i64 80
  %63 = load ptr, ptr %62, align 8, !tbaa !75
  %.not.i = icmp eq ptr %63, null
  br i1 %.not.i, label %buchar_arc_elem_release.exit, label %buchar_arc_elem_copyin.exit

buchar_arc_elem_copyin.exit:                      ; preds = %bucle_pool_calloc.exit
  tail call void %63(i64 0, ptr nonnull %59) #31
  %.pr = load ptr, ptr %62, align 8, !tbaa !75
  %.not.i3 = icmp eq ptr %.pr, null
  br i1 %.not.i3, label %buchar_arc_elem_release.exit, label %do.i4

do.i4:                                            ; preds = %buchar_arc_elem_copyin.exit
  tail call void %.pr(i64 2, ptr %61) #31
  br label %buchar_arc_elem_release.exit

buchar_arc_elem_release.exit:                     ; preds = %bucle_pool_calloc.exit, %buchar_arc_elem_copyin.exit, %do.i4
  %64 = load i64, ptr %41, align 8, !tbaa !63
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %61, ptr nonnull align 1 %59, i64 %64, i1 false)
  tail call void @bucle_pool_free(ptr noundef nonnull %59)
  br label %65

.loopexit:                                        ; preds = %16, %3, %36
  tail call fastcc void @assoc_insert_new(ptr noundef nonnull %0, ptr noundef %1, ptr noundef %2, i64 noundef %6, ptr noundef nonnull @.str.20.89, ptr noundef nonnull @.str.19.88)
  br label %65

65:                                               ; preds = %.loopexit, %buchar_arc_elem_release.exit
  %66 = phi i64 [ 0, %buchar_arc_elem_release.exit ], [ 1, %.loopexit ]
  ret i64 %66
}

; Function Attrs: nounwind uwtable
define dso_local range(i64 0, 2) i64 @buchar_assoc_contains(ptr noundef captures(none) %0, ptr noundef %1, ptr noundef readonly captures(address_is_null) %2) local_unnamed_addr #23 {
  %4 = icmp eq ptr %2, null
  br i1 %4, label %5, label %8

5:                                                ; preds = %3
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 88
  %7 = load ptr, ptr %6, align 8, !tbaa !48
  br label %8

8:                                                ; preds = %3, %5
  %9 = phi ptr [ %7, %5 ], [ %2, %3 ]
  %10 = tail call i64 %9(i64 noundef 0, ptr noundef %1, ptr noundef null) #31
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %12 = load i64, ptr %11, align 8, !tbaa !49
  %13 = icmp eq i64 %12, 0
  br i1 %13, label %.loopexit, label %14

14:                                               ; preds = %8
  %15 = add i64 %12, -1
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 56
  br label %19

19:                                               ; preds = %37, %14
  %20 = phi i64 [ %10, %14 ], [ %38, %37 ]
  %21 = and i64 %20, %15
  %22 = load ptr, ptr %0, align 8, !tbaa !50
  %23 = getelementptr inbounds i8, ptr %22, i64 %21
  %24 = load i8, ptr %23, align 1, !tbaa !51
  switch i8 %24, label %37 [
    i8 0, label %.loopexit
    i8 1, label %25
  ]

25:                                               ; preds = %19
  %26 = load ptr, ptr %17, align 8, !tbaa !52
  %27 = getelementptr inbounds i64, ptr %26, i64 %21
  %28 = load i64, ptr %27, align 8, !tbaa !53
  %29 = icmp eq i64 %28, %10
  br i1 %29, label %30, label %37

30:                                               ; preds = %25
  %31 = load ptr, ptr %16, align 8, !tbaa !54
  %32 = load i64, ptr %18, align 8, !tbaa !55
  %33 = mul i64 %32, %21
  %34 = getelementptr inbounds i8, ptr %31, i64 %33
  %35 = tail call i64 %9(i64 noundef 1, ptr noundef %34, ptr noundef %1) #31
  %36 = icmp eq i64 %35, 0
  br i1 %36, label %37, label %.loopexit

37:                                               ; preds = %30, %25, %19
  %38 = add nuw i64 %21, 1
  br label %19, !llvm.loop !66

.loopexit:                                        ; preds = %19, %30, %8
  %39 = phi i64 [ -1, %8 ], [ %21, %30 ], [ -1, %19 ]
  %40 = getelementptr inbounds nuw i8, ptr %0, i64 96
  store i64 %39, ptr %40, align 8, !tbaa !60
  %41 = getelementptr inbounds nuw i8, ptr %0, i64 56
  %42 = load i64, ptr %41, align 8, !tbaa !55
  %43 = icmp eq i64 %42, 8
  br i1 %43, label %44, label %47

44:                                               ; preds = %.loopexit
  %45 = getelementptr inbounds nuw i8, ptr %0, i64 104
  %46 = load i64, ptr %1, align 1
  store i64 %46, ptr %45, align 1
  br label %47

47:                                               ; preds = %44, %.loopexit
  %48 = icmp sgt i64 %39, -1
  %49 = zext i1 %48 to i64
  ret i64 %49
}

; Function Attrs: nounwind uwtable
define dso_local void @buchar_assoc_remove(ptr noundef captures(none) %0, ptr noundef %1) local_unnamed_addr #18 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 88
  %4 = load ptr, ptr %3, align 8, !tbaa !48
  %5 = tail call i64 %4(i64 noundef 0, ptr noundef %1, ptr noundef null) #31
  %6 = load ptr, ptr %3, align 8, !tbaa !48
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %8 = load i64, ptr %7, align 8, !tbaa !49
  %9 = icmp eq i64 %8, 0
  br i1 %9, label %.loopexit, label %10

10:                                               ; preds = %2
  %11 = add i64 %8, -1
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 56
  br label %15

15:                                               ; preds = %33, %10
  %16 = phi i64 [ %5, %10 ], [ %34, %33 ]
  %17 = and i64 %16, %11
  %18 = load ptr, ptr %0, align 8, !tbaa !50
  %19 = getelementptr inbounds i8, ptr %18, i64 %17
  %20 = load i8, ptr %19, align 1, !tbaa !51
  switch i8 %20, label %33 [
    i8 0, label %.loopexit
    i8 1, label %21
  ]

21:                                               ; preds = %15
  %22 = load ptr, ptr %13, align 8, !tbaa !52
  %23 = getelementptr inbounds i64, ptr %22, i64 %17
  %24 = load i64, ptr %23, align 8, !tbaa !53
  %25 = icmp eq i64 %24, %5
  br i1 %25, label %26, label %33

26:                                               ; preds = %21
  %27 = load ptr, ptr %12, align 8, !tbaa !54
  %28 = load i64, ptr %14, align 8, !tbaa !55
  %29 = mul i64 %28, %17
  %30 = getelementptr inbounds i8, ptr %27, i64 %29
  %31 = tail call i64 %6(i64 noundef 1, ptr noundef %30, ptr noundef %1) #31
  %32 = icmp eq i64 %31, 0
  br i1 %32, label %33, label %35

33:                                               ; preds = %26, %21, %15
  %34 = add nuw i64 %17, 1
  br label %15, !llvm.loop !87

35:                                               ; preds = %26
  %36 = icmp slt i64 %17, 0
  br i1 %36, label %.loopexit, label %37

37:                                               ; preds = %35
  %38 = getelementptr inbounds nuw i8, ptr %0, i64 72
  %39 = load ptr, ptr %38, align 8, !tbaa !74
  %.not.i = icmp eq ptr %39, null
  br i1 %.not.i, label %buchar_arc_elem_release.exit, label %do.i

do.i:                                             ; preds = %37
  %40 = load ptr, ptr %12, align 8, !tbaa !54
  %41 = load i64, ptr %14, align 8, !tbaa !55
  %42 = mul i64 %41, %17
  %43 = getelementptr inbounds i8, ptr %40, i64 %42
  tail call void %39(i64 2, ptr %43) #31
  br label %buchar_arc_elem_release.exit

buchar_arc_elem_release.exit:                     ; preds = %37, %do.i
  %44 = getelementptr inbounds nuw i8, ptr %0, i64 80
  %45 = load ptr, ptr %44, align 8, !tbaa !75
  %.not.i2 = icmp eq ptr %45, null
  br i1 %.not.i2, label %buchar_arc_elem_release.exit4, label %do.i3

do.i3:                                            ; preds = %buchar_arc_elem_release.exit
  %46 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %47 = load ptr, ptr %46, align 8, !tbaa !62
  %48 = getelementptr inbounds nuw i8, ptr %0, i64 64
  %49 = load i64, ptr %48, align 8, !tbaa !63
  %50 = mul i64 %49, %17
  %51 = getelementptr inbounds i8, ptr %47, i64 %50
  tail call void %45(i64 2, ptr %51) #31
  br label %buchar_arc_elem_release.exit4

buchar_arc_elem_release.exit4:                    ; preds = %buchar_arc_elem_release.exit, %do.i3
  %52 = load ptr, ptr %0, align 8, !tbaa !50
  %53 = getelementptr inbounds nuw i8, ptr %52, i64 %17
  store i8 2, ptr %53, align 1, !tbaa !51
  %54 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %55 = load i64, ptr %54, align 8, !tbaa !42
  %56 = add i64 %55, -1
  store i64 %56, ptr %54, align 8, !tbaa !42
  %57 = getelementptr inbounds nuw i8, ptr %0, i64 96
  store i64 -1, ptr %57, align 8, !tbaa !60
  br label %.loopexit

.loopexit:                                        ; preds = %15, %2, %35, %buchar_arc_elem_release.exit4
  ret void
}

; Function Attrs: nounwind uwtable
define dso_local ptr @buchar_assoc_value_addr(ptr noundef captures(none) %0, ptr noundef %1, ptr noundef readonly captures(address_is_null) %2) local_unnamed_addr #23 {
  %4 = icmp eq ptr %2, null
  br i1 %4, label %5, label %8

5:                                                ; preds = %3
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 88
  %7 = load ptr, ptr %6, align 8, !tbaa !48
  br label %8

8:                                                ; preds = %3, %5
  %9 = phi ptr [ %7, %5 ], [ %2, %3 ]
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 96
  %11 = load i64, ptr %10, align 8, !tbaa !60
  store i64 -1, ptr %10, align 8, !tbaa !60
  %12 = icmp sgt i64 %11, -1
  br i1 %12, label %13, label %31

13:                                               ; preds = %8
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %15 = load i64, ptr %14, align 8, !tbaa !49
  %16 = icmp slt i64 %11, %15
  br i1 %16, label %17, label %31

17:                                               ; preds = %13
  %18 = load ptr, ptr %0, align 8, !tbaa !50
  %19 = getelementptr inbounds nuw i8, ptr %18, i64 %11
  %20 = load i8, ptr %19, align 1, !tbaa !51
  %21 = icmp eq i8 %20, 1
  br i1 %21, label %22, label %31

22:                                               ; preds = %17
  %23 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %24 = load ptr, ptr %23, align 8, !tbaa !54
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 56
  %26 = load i64, ptr %25, align 8, !tbaa !55
  %27 = mul i64 %26, %11
  %28 = getelementptr inbounds i8, ptr %24, i64 %27
  %29 = tail call i64 %9(i64 noundef 1, ptr noundef %28, ptr noundef %1) #31
  %30 = icmp eq i64 %29, 0
  br i1 %30, label %31, label %63

31:                                               ; preds = %22, %17, %13, %8
  %32 = tail call i64 %9(i64 noundef 0, ptr noundef %1, ptr noundef null) #31
  %33 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %34 = load i64, ptr %33, align 8, !tbaa !49
  %35 = icmp eq i64 %34, 0
  br i1 %35, label %.loopexit, label %36

36:                                               ; preds = %31
  %37 = add i64 %34, -1
  %38 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %39 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %40 = getelementptr inbounds nuw i8, ptr %0, i64 56
  br label %41

41:                                               ; preds = %59, %36
  %42 = phi i64 [ %32, %36 ], [ %60, %59 ]
  %43 = and i64 %42, %37
  %44 = load ptr, ptr %0, align 8, !tbaa !50
  %45 = getelementptr inbounds i8, ptr %44, i64 %43
  %46 = load i8, ptr %45, align 1, !tbaa !51
  switch i8 %46, label %59 [
    i8 0, label %.loopexit
    i8 1, label %47
  ]

47:                                               ; preds = %41
  %48 = load ptr, ptr %39, align 8, !tbaa !52
  %49 = getelementptr inbounds i64, ptr %48, i64 %43
  %50 = load i64, ptr %49, align 8, !tbaa !53
  %51 = icmp eq i64 %50, %32
  br i1 %51, label %52, label %59

52:                                               ; preds = %47
  %53 = load ptr, ptr %38, align 8, !tbaa !54
  %54 = load i64, ptr %40, align 8, !tbaa !55
  %55 = mul i64 %54, %43
  %56 = getelementptr inbounds i8, ptr %53, i64 %55
  %57 = tail call i64 %9(i64 noundef 1, ptr noundef %56, ptr noundef %1) #31
  %58 = icmp eq i64 %57, 0
  br i1 %58, label %59, label %61

59:                                               ; preds = %52, %47, %41
  %60 = add nuw i64 %43, 1
  br label %41, !llvm.loop !61

61:                                               ; preds = %52
  %62 = icmp slt i64 %43, 0
  br i1 %62, label %.loopexit, label %63

.loopexit:                                        ; preds = %41, %31, %61
  tail call fastcc void @assoc_missing_error()
  unreachable

63:                                               ; preds = %61, %22
  %64 = phi i64 [ %11, %22 ], [ %43, %61 ]
  %65 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %66 = load ptr, ptr %65, align 8, !tbaa !62
  %67 = getelementptr inbounds nuw i8, ptr %0, i64 64
  %68 = load i64, ptr %67, align 8, !tbaa !63
  %69 = mul i64 %68, %64
  %70 = getelementptr inbounds i8, ptr %66, i64 %69
  ret ptr %70
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define internal fastcc void @assoc_missing_error() unnamed_addr #24 {
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.181)
  tail call void @exit(i32 noundef 1) #32
  unreachable
}

; Function Attrs: nounwind uwtable
define dso_local void @buchar_assoc_clear(ptr noundef captures(none) %0) local_unnamed_addr #18 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %3 = load i64, ptr %2, align 8, !tbaa !49
  %4 = icmp sgt i64 %3, 0
  br i1 %4, label %5, label %43

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 72
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 56
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 80
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 64
  br label %14

12:                                               ; preds = %33
  %13 = icmp sgt i64 %34, 0
  br i1 %13, label %37, label %43

14:                                               ; preds = %5, %33
  %15 = phi i64 [ %3, %5 ], [ %34, %33 ]
  %16 = phi i64 [ 0, %5 ], [ %35, %33 ]
  %17 = load ptr, ptr %0, align 8, !tbaa !50
  %18 = getelementptr inbounds nuw i8, ptr %17, i64 %16
  %19 = load i8, ptr %18, align 1, !tbaa !51
  %20 = icmp eq i8 %19, 1
  br i1 %20, label %21, label %33

21:                                               ; preds = %14
  %22 = load ptr, ptr %6, align 8, !tbaa !74
  %.not.i = icmp eq ptr %22, null
  br i1 %.not.i, label %buchar_arc_elem_release.exit, label %do.i

do.i:                                             ; preds = %21
  %23 = load ptr, ptr %7, align 8, !tbaa !54
  %24 = load i64, ptr %8, align 8, !tbaa !55
  %25 = mul i64 %24, %16
  %26 = getelementptr inbounds i8, ptr %23, i64 %25
  tail call void %22(i64 2, ptr %26) #31
  br label %buchar_arc_elem_release.exit

buchar_arc_elem_release.exit:                     ; preds = %21, %do.i
  %27 = load ptr, ptr %9, align 8, !tbaa !75
  %.not.i3 = icmp eq ptr %27, null
  br i1 %.not.i3, label %buchar_arc_elem_release.exit5, label %do.i4

do.i4:                                            ; preds = %buchar_arc_elem_release.exit
  %28 = load ptr, ptr %10, align 8, !tbaa !62
  %29 = load i64, ptr %11, align 8, !tbaa !63
  %30 = mul i64 %29, %16
  %31 = getelementptr inbounds i8, ptr %28, i64 %30
  tail call void %27(i64 2, ptr %31) #31
  br label %buchar_arc_elem_release.exit5

buchar_arc_elem_release.exit5:                    ; preds = %buchar_arc_elem_release.exit, %do.i4
  %32 = load i64, ptr %2, align 8, !tbaa !49
  br label %33

33:                                               ; preds = %14, %buchar_arc_elem_release.exit5
  %34 = phi i64 [ %15, %14 ], [ %32, %buchar_arc_elem_release.exit5 ]
  %35 = add nuw nsw i64 %16, 1
  %36 = icmp slt i64 %35, %34
  br i1 %36, label %14, label %12, !llvm.loop !76

37:                                               ; preds = %12
  %38 = load ptr, ptr %0, align 8, !tbaa !50
  tail call void @llvm.memset.p0.i64(ptr align 1 %38, i8 0, i64 %34, i1 false)
  %39 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %40 = load ptr, ptr %39, align 8, !tbaa !52
  %41 = load i64, ptr %2, align 8, !tbaa !49
  %42 = shl i64 %41, 3
  tail call void @llvm.memset.p0.i64(ptr align 1 %40, i8 0, i64 %42, i1 false)
  br label %43

43:                                               ; preds = %1, %37, %12
  %44 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %45 = getelementptr inbounds nuw i8, ptr %0, i64 96
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %44, i8 0, i64 16, i1 false)
  store i64 -1, ptr %45, align 8, !tbaa !60
  ret void
}

; Function Attrs: nounwind uwtable
define dso_local nonnull ptr @buchar_assoc_clone(ptr noundef readonly captures(none) %0) local_unnamed_addr #18 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 64
  %4 = load <2 x i64>, ptr %2, align 8, !tbaa !53
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 72
  %6 = load <2 x ptr>, ptr %5, align 8, !tbaa !88
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 88
  %8 = load ptr, ptr %7, align 8, !tbaa !48
  %9 = load i32, ptr @kBucharAssocTypeId, align 4, !tbaa !29
  %10 = icmp eq i32 %9, 0
  %count.i6.pre = load i32, ptr @bucle_arc_count, align 4
  br i1 %10, label %11, label %15

11:                                               ; preds = %1
  %12 = icmp ugt i32 %count.i6.pre, 63
  br i1 %12, label %registry_full.i, label %bucle_arc_register_type.exit

registry_full.i:                                  ; preds = %11
  %13 = sext i32 %count.i6.pre to i64
  tail call void @bucle_rt_extent_error(ptr nonnull @.bucle_arc_site, i64 %13)
  unreachable

bucle_arc_register_type.exit:                     ; preds = %11
  %idx.i = zext nneg i32 %count.i6.pre to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  store ptr @kBucharAssocDesc, ptr %slot.i, align 8
  %14 = add nuw nsw i32 %count.i6.pre, 1
  store i32 %14, ptr @bucle_arc_count, align 4
  store i32 %count.i6.pre, ptr @kBucharAssocTypeId, align 4, !tbaa !29
  br label %15

15:                                               ; preds = %bucle_arc_register_type.exit, %1
  %count.i6 = phi i32 [ %count.i6.pre, %1 ], [ %14, %bucle_arc_register_type.exit ]
  %16 = phi i32 [ %9, %1 ], [ %count.i6.pre, %bucle_arc_register_type.exit ]
  %17 = icmp eq i32 %16, 0
  %18 = icmp uge i32 %16, %count.i6
  %19 = or i1 %17, %18
  br i1 %19, label %bucle_arc_alloc.exit.thread, label %lookup.i

lookup.i:                                         ; preds = %15
  %idx.i7 = sext i32 %16 to i64
  %slot.i8 = getelementptr inbounds ptr, ptr @bucle_arc_registry, i64 %idx.i7
  %desc.i = load ptr, ptr %slot.i8, align 8
  %20 = icmp eq ptr %desc.i, null
  br i1 %20, label %bucle_arc_alloc.exit.thread, label %alloc.i

alloc.i:                                          ; preds = %lookup.i
  %szp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 8
  %psize.i = load i64, ptr %szp.i, align 4
  %total.i = add i64 %psize.i, 16
  %hdr.i = tail call ptr @bucle_pool_malloc(i64 %total.i)
  %21 = icmp eq ptr %hdr.i, null
  br i1 %21, label %bucle_arc_alloc.exit.thread, label %bucle_arc_alloc.exit

bucle_arc_alloc.exit:                             ; preds = %alloc.i
  store i64 1, ptr %hdr.i, align 4
  %22 = getelementptr inbounds nuw i8, ptr %hdr.i, i64 8
  store i32 %16, ptr %22, align 4
  %23 = getelementptr inbounds nuw i8, ptr %hdr.i, i64 12
  store i32 0, ptr %23, align 4
  %payload.i = getelementptr i8, ptr %hdr.i, i64 16
  %24 = icmp eq ptr %payload.i, null
  br i1 %24, label %bucle_arc_alloc.exit.thread, label %25

bucle_arc_alloc.exit.thread:                      ; preds = %15, %lookup.i, %alloc.i, %bucle_arc_alloc.exit
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.12.81) #31
  unreachable

25:                                               ; preds = %bucle_arc_alloc.exit
  %26 = getelementptr i8, ptr %hdr.i, i64 72
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(56) %payload.i, i8 0, i64 56, i1 false)
  store <2 x i64> %4, ptr %26, align 8, !tbaa !53
  %27 = getelementptr i8, ptr %hdr.i, i64 88
  store <2 x ptr> %6, ptr %27, align 8, !tbaa !88
  %28 = getelementptr i8, ptr %hdr.i, i64 104
  store ptr %8, ptr %28, align 8, !tbaa !48
  %29 = getelementptr i8, ptr %hdr.i, i64 112
  store i64 -1, ptr %29, align 8, !tbaa !60
  %30 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %31 = load i64, ptr %30, align 8, !tbaa !49
  %32 = icmp sgt i64 %31, 0
  br i1 %32, label %33, label %.loopexit10

33:                                               ; preds = %25
  %34 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %35 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %36 = getelementptr i8, ptr %hdr.i, i64 64
  %37 = getelementptr i8, ptr %hdr.i, i64 32
  %38 = getelementptr i8, ptr %hdr.i, i64 24
  br label %39

.loopexit10:                                      ; preds = %85, %25
  ret ptr %payload.i

39:                                               ; preds = %33, %85
  %40 = phi i64 [ %31, %33 ], [ %86, %85 ]
  %41 = phi i64 [ 0, %33 ], [ %87, %85 ]
  %42 = load ptr, ptr %0, align 8, !tbaa !50
  %43 = getelementptr inbounds nuw i8, ptr %42, i64 %41
  %44 = load i8, ptr %43, align 1, !tbaa !51
  %45 = icmp eq i8 %44, 1
  br i1 %45, label %46, label %85

46:                                               ; preds = %39
  %47 = load ptr, ptr %34, align 8, !tbaa !54
  %48 = load i64, ptr %2, align 8, !tbaa !55
  %49 = mul i64 %48, %41
  %50 = getelementptr inbounds i8, ptr %47, i64 %49
  %51 = load ptr, ptr %35, align 8, !tbaa !62
  %52 = load i64, ptr %3, align 8, !tbaa !63
  %53 = mul i64 %52, %41
  %54 = getelementptr inbounds i8, ptr %51, i64 %53
  %55 = load ptr, ptr %28, align 8, !tbaa !48
  %56 = tail call i64 %55(i64 noundef 0, ptr noundef %50, ptr noundef null) #31
  %57 = load i64, ptr %36, align 8, !tbaa !49
  %58 = icmp eq i64 %57, 0
  br i1 %58, label %.loopexit, label %59

59:                                               ; preds = %46
  %60 = add i64 %57, -1
  %61 = load ptr, ptr %payload.i, align 8, !tbaa !50
  br label %62

62:                                               ; preds = %79, %59
  %63 = phi i64 [ %56, %59 ], [ %80, %79 ]
  %64 = and i64 %63, %60
  %65 = getelementptr inbounds i8, ptr %61, i64 %64
  %66 = load i8, ptr %65, align 1, !tbaa !51
  switch i8 %66, label %79 [
    i8 0, label %.loopexit
    i8 1, label %67
  ]

67:                                               ; preds = %62
  %68 = load ptr, ptr %38, align 8, !tbaa !52
  %69 = getelementptr inbounds i64, ptr %68, i64 %64
  %70 = load i64, ptr %69, align 8, !tbaa !53
  %71 = icmp eq i64 %70, %56
  br i1 %71, label %72, label %79

72:                                               ; preds = %67
  %73 = load ptr, ptr %37, align 8, !tbaa !54
  %74 = load i64, ptr %26, align 8, !tbaa !55
  %75 = mul i64 %74, %64
  %76 = getelementptr inbounds i8, ptr %73, i64 %75
  %77 = tail call i64 %55(i64 noundef 1, ptr noundef %76, ptr noundef %50) #31
  %78 = icmp eq i64 %77, 0
  br i1 %78, label %79, label %81

79:                                               ; preds = %72, %67, %62
  %80 = add nuw i64 %64, 1
  br label %62, !llvm.loop !89

81:                                               ; preds = %72
  %82 = icmp slt i64 %64, 0
  br i1 %82, label %.loopexit, label %83

83:                                               ; preds = %81
  tail call fastcc void @assoc_duplicate_error()
  unreachable

.loopexit:                                        ; preds = %62, %46, %81
  tail call fastcc void @assoc_insert_new(ptr noundef nonnull %payload.i, ptr noundef %50, ptr noundef %54, i64 noundef %56, ptr noundef nonnull @.str.17.86, ptr noundef nonnull @.str.18.87)
  %84 = load i64, ptr %30, align 8, !tbaa !49
  br label %85

85:                                               ; preds = %39, %.loopexit
  %86 = phi i64 [ %40, %39 ], [ %84, %.loopexit ]
  %87 = add nuw nsw i64 %41, 1
  %88 = icmp slt i64 %87, %86
  br i1 %88, label %39, label %.loopexit10, !llvm.loop !90
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #24 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.172, ptr noundef nonnull @.str.121) #31
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.172, ptr noundef %0) #31
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.182)
  tail call void @exit(i32 noundef 1) #32
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #24 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.172, ptr noundef nonnull @.str.2.170) #31
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.172, ptr noundef %0) #31
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.172, ptr noundef nonnull @.str.3.124) #31
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.127, i64 noundef %1) #31
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.183)
  tail call void @exit(i32 noundef 1) #32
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
  %10 = load ptr, ptr %9, align 8, !tbaa !91
  %11 = icmp eq ptr %10, null
  br i1 %11, label %25, label %12

12:                                               ; preds = %3
  %13 = getelementptr inbounds nuw i8, ptr %10, i64 16
  %14 = load ptr, ptr %13, align 8, !tbaa !92
  %15 = icmp eq ptr %14, null
  br i1 %15, label %16, label %71

16:                                               ; preds = %12
  %17 = getelementptr inbounds nuw i8, ptr %10, i64 32
  %18 = load ptr, ptr %17, align 8, !tbaa !95
  %19 = getelementptr inbounds nuw i8, ptr %10, i64 24
  %20 = load ptr, ptr %19, align 8, !tbaa !96
  %21 = ptrtoint ptr %18 to i64
  %22 = ptrtoint ptr %20 to i64
  %23 = sub i64 %21, %22
  %24 = icmp ult i64 %23, %8
  br i1 %24, label %25, label %76

25:                                               ; preds = %16, %3
  %26 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %6
  %27 = load ptr, ptr %26, align 8, !tbaa !91
  %28 = icmp eq ptr %27, null
  br i1 %28, label %44, label %29

29:                                               ; preds = %25
  %30 = getelementptr inbounds nuw i8, ptr %27, i64 8
  %31 = load ptr, ptr %30, align 8, !tbaa !97
  %32 = icmp eq ptr %31, null
  %33 = load ptr, ptr %27, align 8, !tbaa !98
  br i1 %32, label %35, label %34

34:                                               ; preds = %29
  store ptr %33, ptr %31, align 8, !tbaa !98
  br label %40

35:                                               ; preds = %29
  %36 = getelementptr inbounds nuw i8, ptr %27, i64 44
  %37 = load i32, ptr %36, align 4, !tbaa !99
  %38 = zext i32 %37 to i64
  %39 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %38
  store ptr %33, ptr %39, align 8, !tbaa !91
  br label %40

40:                                               ; preds = %35, %34
  %41 = icmp eq ptr %33, null
  br i1 %41, label %66, label %42

42:                                               ; preds = %40
  %43 = getelementptr inbounds nuw i8, ptr %33, i64 8
  store ptr %31, ptr %43, align 8, !tbaa !97
  br label %66

44:                                               ; preds = %25
  %45 = load ptr, ptr @pool_empty_pages, align 8, !tbaa !91
  %46 = icmp eq ptr %45, null
  br i1 %46, label %51, label %47

47:                                               ; preds = %44
  %48 = load ptr, ptr %45, align 8, !tbaa !98
  store ptr %48, ptr @pool_empty_pages, align 8, !tbaa !91
  %49 = load i32, ptr @pool_empty_count, align 4, !tbaa !29
  %50 = add i32 %49, -1
  store i32 %50, ptr @pool_empty_count, align 4, !tbaa !29
  br label %57

51:                                               ; preds = %44
  %52 = tail call dereferenceable_or_null(65536) ptr @malloc(i64 noundef 65536) #34
  %53 = icmp eq ptr %52, null
  br i1 %53, label %98, label %54

54:                                               ; preds = %51
  %55 = getelementptr inbounds nuw i8, ptr %52, i64 65536
  %56 = getelementptr inbounds nuw i8, ptr %52, i64 32
  store ptr %55, ptr %56, align 8, !tbaa !95
  br label %57

57:                                               ; preds = %47, %54
  %58 = phi ptr [ %45, %47 ], [ %52, %54 ]
  %59 = getelementptr inbounds nuw i8, ptr %58, i64 48
  store i32 0, ptr %59, align 8, !tbaa !100
  %60 = trunc nuw nsw i64 %6 to i32
  %61 = getelementptr inbounds nuw i8, ptr %58, i64 44
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %58, i8 0, i64 16, i1 false)
  store i32 %60, ptr %61, align 4, !tbaa !99
  %62 = getelementptr inbounds nuw i8, ptr %58, i64 16
  store ptr null, ptr %62, align 8, !tbaa !92
  %63 = getelementptr inbounds nuw i8, ptr %58, i64 64
  %64 = getelementptr inbounds nuw i8, ptr %58, i64 24
  store ptr %63, ptr %64, align 8, !tbaa !96
  %65 = getelementptr inbounds nuw i8, ptr %58, i64 40
  store i32 0, ptr %65, align 8, !tbaa !101
  store ptr %58, ptr %9, align 8, !tbaa !91
  br label %76

66:                                               ; preds = %42, %40
  %67 = getelementptr inbounds nuw i8, ptr %27, i64 48
  store i32 0, ptr %67, align 8, !tbaa !100
  %68 = getelementptr inbounds nuw i8, ptr %27, i64 16
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %27, i8 0, i64 16, i1 false)
  %69 = load ptr, ptr %68, align 8, !tbaa !92
  store ptr %27, ptr %9, align 8, !tbaa !91
  %70 = icmp eq ptr %69, null
  br i1 %70, label %._crit_edge, label %71

._crit_edge:                                      ; preds = %66
  %.phi.trans.insert = getelementptr inbounds nuw i8, ptr %27, i64 24
  %.pre = load ptr, ptr %.phi.trans.insert, align 8, !tbaa !96
  br label %76

71:                                               ; preds = %12, %66
  %72 = phi ptr [ %27, %66 ], [ %10, %12 ]
  %73 = phi ptr [ %69, %66 ], [ %14, %12 ]
  %74 = getelementptr inbounds nuw i8, ptr %72, i64 16
  %75 = load ptr, ptr %73, align 8, !tbaa !102
  store ptr %75, ptr %74, align 8, !tbaa !92
  br label %81

76:                                               ; preds = %._crit_edge, %16, %57
  %77 = phi ptr [ %63, %57 ], [ %.pre, %._crit_edge ], [ %20, %16 ]
  %78 = phi ptr [ %58, %57 ], [ %27, %._crit_edge ], [ %10, %16 ]
  %79 = getelementptr inbounds nuw i8, ptr %78, i64 24
  %80 = getelementptr inbounds nuw i8, ptr %77, i64 %8
  store ptr %80, ptr %79, align 8, !tbaa !96
  br label %81

81:                                               ; preds = %76, %71
  %82 = phi ptr [ %72, %71 ], [ %78, %76 ]
  %83 = phi ptr [ %73, %71 ], [ %77, %76 ]
  %84 = getelementptr inbounds nuw i8, ptr %82, i64 40
  %85 = load i32, ptr %84, align 8, !tbaa !101
  %86 = add i32 %85, 1
  store i32 %86, ptr %84, align 8, !tbaa !101
  store ptr %82, ptr %83, align 8, !tbaa !104
  br label %94

87:                                               ; preds = %1
  %88 = icmp ugt i64 %0, -17
  br i1 %88, label %98, label %89

89:                                               ; preds = %87
  %90 = add nuw i64 %0, 16
  %91 = tail call ptr @malloc(i64 noundef range(i64 273, 0) %90) #34
  %92 = icmp eq ptr %91, null
  br i1 %92, label %98, label %93

93:                                               ; preds = %89
  store ptr null, ptr %91, align 8, !tbaa !104
  br label %94

94:                                               ; preds = %81, %93
  %95 = phi ptr [ %91, %93 ], [ %83, %81 ]
  %96 = getelementptr inbounds nuw i8, ptr %95, i64 8
  store i64 5498700876338124098, ptr %96, align 8, !tbaa !79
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
  %5 = load i64, ptr %4, align 8, !tbaa !79
  %6 = icmp eq i64 %5, 5498700876338124098
  br i1 %6, label %8, label %7, !prof !105

7:                                                ; preds = %3
  tail call fastcc void @pool_foreign_block(ptr noundef nonnull @.str.168) #35
  unreachable

8:                                                ; preds = %3
  %9 = getelementptr inbounds i8, ptr %0, i64 -16
  %10 = load ptr, ptr %9, align 8, !tbaa !104
  %11 = icmp eq ptr %10, null
  br i1 %11, label %12, label %13

12:                                               ; preds = %8
  tail call void @free(ptr noundef nonnull %9)
  br label %64

13:                                               ; preds = %8
  %14 = getelementptr inbounds nuw i8, ptr %10, i64 16
  %15 = load ptr, ptr %14, align 8, !tbaa !92
  store ptr %15, ptr %9, align 8, !tbaa !102
  store ptr %9, ptr %14, align 8, !tbaa !92
  %16 = getelementptr inbounds nuw i8, ptr %10, i64 40
  %17 = load i32, ptr %16, align 8, !tbaa !101
  %18 = add i32 %17, -1
  store i32 %18, ptr %16, align 8, !tbaa !101
  %19 = getelementptr inbounds nuw i8, ptr %10, i64 44
  %20 = load i32, ptr %19, align 4, !tbaa !99
  %21 = zext i32 %20 to i64
  %22 = getelementptr inbounds nuw ptr, ptr @pool_current_page, i64 %21
  %23 = load ptr, ptr %22, align 8, !tbaa !91
  %24 = icmp eq ptr %10, %23
  %25 = icmp eq i32 %18, 0
  br i1 %24, label %26, label %30

26:                                               ; preds = %13
  br i1 %25, label %27, label %64

27:                                               ; preds = %26
  store ptr null, ptr %14, align 8, !tbaa !92
  %28 = getelementptr inbounds nuw i8, ptr %10, i64 64
  %29 = getelementptr inbounds nuw i8, ptr %10, i64 24
  store ptr %28, ptr %29, align 8, !tbaa !96
  store i32 0, ptr %16, align 8, !tbaa !101
  br label %64

30:                                               ; preds = %13
  %31 = getelementptr inbounds nuw i8, ptr %10, i64 48
  %32 = load i32, ptr %31, align 8, !tbaa !100
  %33 = icmp eq i32 %32, 0
  br i1 %25, label %34, label %55

34:                                               ; preds = %30
  br i1 %33, label %48, label %35

35:                                               ; preds = %34
  %36 = getelementptr inbounds nuw i8, ptr %10, i64 8
  %37 = load ptr, ptr %36, align 8, !tbaa !97
  %38 = icmp eq ptr %37, null
  %39 = load ptr, ptr %10, align 8, !tbaa !98
  br i1 %38, label %41, label %40

40:                                               ; preds = %35
  store ptr %39, ptr %37, align 8, !tbaa !98
  br label %43

41:                                               ; preds = %35
  %42 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %21
  store ptr %39, ptr %42, align 8, !tbaa !91
  br label %43

43:                                               ; preds = %41, %40
  %44 = icmp eq ptr %39, null
  br i1 %44, label %47, label %45

45:                                               ; preds = %43
  %46 = getelementptr inbounds nuw i8, ptr %39, i64 8
  store ptr %37, ptr %46, align 8, !tbaa !97
  br label %47

47:                                               ; preds = %43, %45
  store i32 0, ptr %31, align 8, !tbaa !100
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %10, i8 0, i64 16, i1 false)
  br label %48

48:                                               ; preds = %47, %34
  %49 = load i32, ptr @pool_empty_count, align 4, !tbaa !29
  %50 = icmp ugt i32 %49, 15
  br i1 %50, label %51, label %52

51:                                               ; preds = %48
  tail call void @free(ptr noundef nonnull %10)
  br label %64

52:                                               ; preds = %48
  %53 = load ptr, ptr @pool_empty_pages, align 8, !tbaa !91
  store ptr %53, ptr %10, align 8, !tbaa !98
  store ptr %10, ptr @pool_empty_pages, align 8, !tbaa !91
  %54 = add nuw nsw i32 %49, 1
  store i32 %54, ptr @pool_empty_count, align 4, !tbaa !29
  br label %64

55:                                               ; preds = %30
  br i1 %33, label %56, label %64

56:                                               ; preds = %55
  %57 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %21
  %58 = load ptr, ptr %57, align 8, !tbaa !91
  %59 = getelementptr inbounds nuw i8, ptr %10, i64 8
  store ptr null, ptr %59, align 8, !tbaa !97
  store ptr %58, ptr %10, align 8, !tbaa !98
  %60 = icmp eq ptr %58, null
  br i1 %60, label %63, label %61

61:                                               ; preds = %56
  %62 = getelementptr inbounds nuw i8, ptr %58, i64 8
  store ptr %10, ptr %62, align 8, !tbaa !97
  br label %63

63:                                               ; preds = %56, %61
  store ptr %10, ptr %57, align 8, !tbaa !91
  store i32 1, ptr %31, align 8, !tbaa !100
  br label %64

64:                                               ; preds = %12, %55, %63, %26, %27, %52, %51, %1
  ret void
}

; Function Attrs: cold nofree noinline noreturn nounwind optsize uwtable
define internal fastcc void @pool_foreign_block(ptr noundef %0) unnamed_addr #27 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.172, ptr noundef nonnull @.str.2.170) #31
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.172, ptr noundef %0) #31
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.184)
  tail call void @exit(i32 noundef 1) #32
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
  %18 = tail call ptr @calloc(i64 noundef 1, i64 noundef range(i64 273, 0) %17) #33
  %19 = icmp eq ptr %18, null
  br i1 %19, label %23, label %20

20:                                               ; preds = %16
  %21 = getelementptr inbounds nuw i8, ptr %18, i64 8
  store i64 5498700876338124098, ptr %21, align 8, !tbaa !79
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
  %8 = load i64, ptr %7, align 8, !tbaa !79
  %9 = icmp eq i64 %8, 5498700876338124098
  br i1 %9, label %11, label %10, !prof !105

10:                                               ; preds = %6
  tail call fastcc void @pool_foreign_block(ptr noundef nonnull @.str.1.169) #35
  unreachable

11:                                               ; preds = %6
  %12 = getelementptr inbounds i8, ptr %0, i64 -16
  %13 = icmp eq i64 %1, 0
  br i1 %13, label %14, label %15

14:                                               ; preds = %11
  tail call void @bucle_pool_free(ptr noundef nonnull %0)
  br label %36

15:                                               ; preds = %11
  %16 = load ptr, ptr %12, align 8, !tbaa !104
  %17 = icmp eq ptr %16, null
  br i1 %17, label %18, label %26

18:                                               ; preds = %15
  %19 = icmp ugt i64 %1, -17
  br i1 %19, label %36, label %20

20:                                               ; preds = %18
  %21 = add nuw i64 %1, 16
  %22 = tail call ptr @realloc(ptr noundef nonnull %12, i64 noundef range(i64 17, 0) %21) #36
  %23 = icmp eq ptr %22, null
  %24 = getelementptr inbounds nuw i8, ptr %22, i64 16
  %25 = select i1 %23, ptr null, ptr %24
  br label %36

26:                                               ; preds = %15
  %27 = getelementptr inbounds nuw i8, ptr %16, i64 44
  %28 = load i32, ptr %27, align 4, !tbaa !99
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
attributes #1 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable }
attributes #2 = { nofree nounwind uwtable }
attributes #3 = { nofree norecurse nosync nounwind memory(read, inaccessiblemem: write, target_mem0: none, target_mem1: none) uwtable }
attributes #4 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable }
attributes #5 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #6 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #7 = { nofree noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #8 = { mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #9 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #10 = { nofree nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #11 = { mustprogress nofree nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #12 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #13 = { nofree norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #14 = { mustprogress nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write) }
attributes #15 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #16 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #17 = { mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #18 = { nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #19 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #20 = { mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #21 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #22 = { mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #23 = { nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #24 = { cold nofree noreturn nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #25 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(readwrite, target_mem0: none, target_mem1: none) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #26 = { nounwind allockind("free") uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #27 = { cold nofree noinline noreturn nounwind optsize uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #28 = { mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(readwrite, target_mem0: none, target_mem1: none) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #29 = { nounwind allockind("realloc") allocsize(1) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #30 = { nofree nounwind }
attributes #31 = { nounwind }
attributes #32 = { cold noreturn nounwind }
attributes #33 = { allocsize(0,1) }
attributes #34 = { allocsize(0) }
attributes #35 = { cold noreturn }
attributes #36 = { allocsize(1) }

!llvm.dbg.cu = !{!0, !2, !4, !6, !8, !10, !12, !14, !16, !18, !20, !22, !24, !26}
!llvm.ident = !{!28}
!llvm.errno.tbaa = !{!29, !33}
!llvm.module.flags = !{!37, !38, !39, !40, !41}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "languages/buchar/runtime\\buchar_rt.c", directory: ".")
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "languages/buchar/runtime\\buchar_string_rt.c", directory: ".")
!4 = distinct !DICompileUnit(language: DW_LANG_C11, file: !5, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!5 = !DIFile(filename: "languages/buchar/runtime\\buchar_collections_rt.c", directory: ".")
!6 = distinct !DICompileUnit(language: DW_LANG_C11, file: !7, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!7 = !DIFile(filename: "src/compiler/backend/runtime/fragments\\bucle_oom_rt.c", directory: ".")
!8 = distinct !DICompileUnit(language: DW_LANG_C11, file: !9, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!9 = !DIFile(filename: "languages/buchar/runtime\\buchar_variant_rt.c", directory: ".")
!10 = distinct !DICompileUnit(language: DW_LANG_C11, file: !11, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!11 = !DIFile(filename: "languages/buchar/runtime\\buchar_complex_rt.c", directory: ".")
!12 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !13, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!13 = !DIFile(filename: "src/compiler/backend/runtime/fragments\\bucle_libm_rt.cpp", directory: ".")
!14 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !15, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!15 = !DIFile(filename: "third_party/llvm-libc/src/math/generic\\hypot.cpp", directory: ".")
!16 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !17, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!17 = !DIFile(filename: "third_party/llvm-libc/src/math/generic\\log10.cpp", directory: ".")
!18 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !19, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!19 = !DIFile(filename: "third_party/llvm-libc/src/math/generic\\log1p.cpp", directory: ".")
!20 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !21, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!21 = !DIFile(filename: "third_party/llvm-libc/src/math/generic\\log2.cpp", directory: ".")
!22 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !23, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!23 = !DIFile(filename: "third_party/llvm-libc/src/math/generic\\pow.cpp", directory: ".")
!24 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !25, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!25 = !DIFile(filename: "third_party/llvm-libc/src/math/generic\\tan.cpp", directory: ".")
!26 = distinct !DICompileUnit(language: DW_LANG_C11, file: !27, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!27 = !DIFile(filename: "src/compiler/backend/runtime/fragments\\bucle_pool_rt.c", directory: ".")
!28 = !{!"clang version 22.1.8"}
!29 = !{!30, !30, i64 0}
!30 = !{!"int", !31, i64 0}
!31 = !{!"omnipotent char", !32, i64 0}
!32 = !{!"Simple C/C++ TBAA"}
!33 = !{!34, !34, i64 0}
!34 = !{!"int", !35, i64 0}
!35 = !{!"omnipotent char", !36, i64 0}
!36 = !{!"Simple C++ TBAA"}
!37 = !{i32 2, !"Debug Info Version", i32 3}
!38 = !{i32 1, !"wchar_size", i32 2}
!39 = !{i32 8, !"PIC Level", i32 2}
!40 = !{i32 7, !"uwtable", i32 2}
!41 = !{i32 1, !"MaxTLSAlign", i32 65536}
!42 = !{!43, !47, i64 32}
!43 = !{!"BucharAssoc", !44, i64 0, !46, i64 8, !45, i64 16, !45, i64 24, !47, i64 32, !47, i64 40, !47, i64 48, !47, i64 56, !47, i64 64, !45, i64 72, !45, i64 80, !45, i64 88, !47, i64 96, !47, i64 104}
!44 = !{!"p1 omnipotent char", !45, i64 0}
!45 = !{!"any pointer", !31, i64 0}
!46 = !{!"p1 long long", !45, i64 0}
!47 = !{!"long long", !31, i64 0}
!48 = !{!43, !45, i64 88}
!49 = !{!43, !47, i64 48}
!50 = !{!43, !44, i64 0}
!51 = !{!31, !31, i64 0}
!52 = !{!43, !46, i64 8}
!53 = !{!47, !47, i64 0}
!54 = !{!43, !45, i64 16}
!55 = !{!43, !47, i64 56}
!56 = distinct !{!56, !57, !58, !59}
!57 = !{!"llvm.loop.vectorize.width", i32 1}
!58 = !{!"llvm.loop.interleave.count", i32 1}
!59 = !{!"llvm.loop.unroll.runtime.disable"}
!60 = !{!43, !47, i64 96}
!61 = distinct !{!61, !57, !58, !59}
!62 = !{!43, !45, i64 24}
!63 = !{!43, !47, i64 64}
!64 = !{!65, !44, i64 16}
!65 = !{!"BucleString", !47, i64 0, !47, i64 8, !44, i64 16}
!66 = distinct !{!66, !57, !58, !59}
!67 = !{!65, !47, i64 0}
!68 = distinct !{!68, !69, !57, !58, !59}
!69 = !{!"llvm.loop.mustprogress"}
!70 = distinct !{!70, !69, !57, !58, !59}
!71 = distinct !{!71, !69, !57, !58, !59}
!72 = distinct !{!72, !73, !57, !58}
!73 = !{!"llvm.loop.unroll.disable"}
!74 = !{!43, !45, i64 72}
!75 = !{!43, !45, i64 80}
!76 = distinct !{!76, !69, !57, !58, !59}
!77 = !{!65, !47, i64 8}
!78 = distinct !{!78, !69, !57, !58, !59}
!79 = !{!80, !47, i64 8}
!80 = !{!"PoolHeader", !81, i64 0, !47, i64 8}
!81 = !{!"p1 _ZTS8PoolPage", !45, i64 0}
!82 = !{!43, !47, i64 40}
!83 = distinct !{!83, !69, !57, !58, !59}
!84 = distinct !{!84, !69, !57, !58, !59}
!85 = distinct !{!85, !69, !57, !58, !59}
!86 = distinct !{!86, !57, !58, !59}
!87 = distinct !{!87, !57, !58, !59}
!88 = !{!45, !45, i64 0}
!89 = distinct !{!89, !57, !58, !59}
!90 = distinct !{!90, !69, !57, !58, !59}
!91 = !{!81, !81, i64 0}
!92 = !{!93, !94, i64 16}
!93 = !{!"PoolPage", !81, i64 0, !81, i64 8, !94, i64 16, !44, i64 24, !44, i64 32, !30, i64 40, !30, i64 44, !30, i64 48}
!94 = !{!"p1 _ZTS8PoolFree", !45, i64 0}
!95 = !{!93, !44, i64 32}
!96 = !{!93, !44, i64 24}
!97 = !{!93, !81, i64 8}
!98 = !{!93, !81, i64 0}
!99 = !{!93, !30, i64 44}
!100 = !{!93, !30, i64 48}
!101 = !{!93, !30, i64 40}
!102 = !{!103, !94, i64 0}
!103 = !{!"PoolFree", !94, i64 0}
!104 = !{!80, !81, i64 0}
!105 = !{!"branch_weights", !"expected", i32 2000, i32 1}
