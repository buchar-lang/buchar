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
@.str.lit.43 = private unnamed_addr constant [4 x i8] c"uno\00", align 1
@.str.lit.54 = private unnamed_addr constant [4 x i8] c"two\00", align 1
@.str.lit.63 = private unnamed_addr constant [4 x i8] c"dos\00", align 1
@.str.lit.350 = private unnamed_addr constant [2 x i8] c"x\00", align 1
@.str.lit.358 = private unnamed_addr constant [2 x i8] c"y\00", align 1
@.str.lit.367 = private unnamed_addr constant [2 x i8] c"a\00", align 1
@.str.lit.375 = private unnamed_addr constant [2 x i8] c"b\00", align 1
@.str.3 = private unnamed_addr constant [5 x i8] c"true\00", align 1
@.str.4 = private unnamed_addr constant [6 x i8] c"false\00", align 1
@kBucharStringTypeId = internal unnamed_addr global i32 0, align 4
@kBucharStringDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str.42, i64 24, ptr @buchar_string_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str.42 = private unnamed_addr constant [7 x i8] c"string\00", align 1
@kBucharAssocTypeId = internal unnamed_addr global i32 0, align 4
@kBucharAssocDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str.12.85, i64 96, ptr @buchar_assoc_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str.12.85 = private unnamed_addr constant [6 x i8] c"assoc\00", align 1
@.str.13.86 = private unnamed_addr constant [13 x i8] c"assoc.states\00", align 1
@.str.14.87 = private unnamed_addr constant [13 x i8] c"assoc.hashes\00", align 1
@.str.15.88 = private unnamed_addr constant [11 x i8] c"assoc.keys\00", align 1
@.str.16.89 = private unnamed_addr constant [13 x i8] c"assoc.values\00", align 1
@.str.17.90 = private unnamed_addr constant [17 x i8] c"assoc.insert.key\00", align 1
@.str.18.91 = private unnamed_addr constant [19 x i8] c"assoc.insert.value\00", align 1
@.str.19.92 = private unnamed_addr constant [16 x i8] c"assoc.put.value\00", align 1
@.str.20.93 = private unnamed_addr constant [14 x i8] c"assoc.put.key\00", align 1
@.str.125 = private unnamed_addr constant [34 x i8] c"runtime error: out of memory in '\00", align 1
@.str.2.127 = private unnamed_addr constant [17 x i8] c"runtime error: '\00", align 1
@.str.3.128 = private unnamed_addr constant [15 x i8] c"' cannot hold \00", align 1
@.str.5.130 = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@.str.6.131 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat
@.bucle_arc_site = private unnamed_addr constant [18 x i8] c"ARC type registry\00", align 1
@.str.1.148 = private unnamed_addr constant [3 x i8] c"%g\00", align 1
@.str.2.149 = private unnamed_addr constant [4 x i8] c"%+g\00", align 1
@str = private unnamed_addr constant [51 x i8] c"runtime error: assoc.insert key is already present\00", align 1
@str.153 = private unnamed_addr constant [40 x i8] c"runtime error: assoc key is not present\00", align 1
@str.154 = private unnamed_addr constant [2 x i8] c"'\00", align 1
@str.155 = private unnamed_addr constant [10 x i8] c" elements\00", align 1

; Function Attrs: uwtable
define noundef i64 @main() local_unnamed_addr #0 {
entry:
  store ptr null, ptr @__bucle.src.6.values, align 8
  %0 = alloca i64, align 8
  %1 = alloca ptr, align 8
  %2 = alloca i64, align 8
  %3 = alloca i64, align 8
  %4 = alloca ptr, align 8
  %5 = alloca i64, align 8
  %6 = alloca ptr, align 8
  %7 = alloca i64, align 8
  %8 = alloca i64, align 8
  %9 = alloca i64, align 8
  %10 = alloca i64, align 8
  %11 = alloca i64, align 8
  %12 = alloca i64, align 8
  store ptr null, ptr @__bucle.src.5.grown, align 8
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
  %31 = alloca i64, align 8
  %32 = alloca i64, align 8
  %33 = alloca i64, align 8
  %34 = alloca i64, align 8
  %35 = alloca i64, align 8
  %36 = alloca i64, align 8
  store ptr null, ptr @__bucle.src.5.clone, align 8
  %37 = alloca i64, align 8
  %38 = alloca i64, align 8
  %39 = alloca i64, align 8
  %40 = alloca i64, align 8
  store ptr null, ptr @__bucle.src.7.literal, align 8
  %41 = alloca ptr, align 8
  %42 = alloca i64, align 8
  %43 = alloca ptr, align 8
  %44 = alloca i64, align 8
  store ptr null, ptr @__bucle.src.8.explicit, align 8
  %45 = alloca ptr, align 8
  %46 = alloca i64, align 8
  %47 = alloca ptr, align 8
  %48 = alloca i64, align 8
  %49 = alloca ptr, align 8
  %50 = alloca ptr, align 8
  %51 = alloca ptr, align 8
  %52 = alloca ptr, align 8
  %53 = tail call ptr @buchar_assoc_new(i64 8, i64 8, ptr null, ptr nonnull @buchar_elem_witness_string, ptr nonnull @__set_key_witness_int)
  store ptr %53, ptr @__bucle.src.6.values, align 8
  %54 = getelementptr inbounds nuw i8, ptr %53, i64 32
  %55 = load i64, ptr %54, align 8, !tbaa !22
  %56 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.131, i64 noundef %55) #29
  %putchar.i = tail call i32 @putchar(i32 10)
  %57 = tail call ptr @buchar_string_from_literal(ptr nonnull @.str.lit.29, i64 3)
  %58 = load ptr, ptr @__bucle.src.6.values, align 8
  store i64 1, ptr %0, align 8
  store ptr %57, ptr %1, align 8
  call void @buchar_assoc_insert(ptr %58, ptr nonnull %0, ptr nonnull %1)
  %hdr.i = getelementptr i8, ptr %57, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 4
  %rc1.i = add i64 %rc.i, -1
  store i64 %rc1.i, ptr %hdr.i, align 4
  %59 = icmp eq i64 %rc1.i, 0
  br i1 %59, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %entry
  %tidp.i = getelementptr i8, ptr %57, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %60 = add i32 %tid.i, -1
  %61 = icmp ult i32 %60, 63
  br i1 %61, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %62 = icmp eq ptr %desc.i, null
  br i1 %62, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %63 = icmp eq ptr %dtor.i, null
  br i1 %63, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  call void %dtor.i(ptr nonnull %57)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  call void @free(ptr %hdr.i)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %entry, %skip_dtor.i
  %64 = load ptr, ptr @__bucle.src.6.values, align 8
  store i64 1, ptr %2, align 8
  %65 = getelementptr inbounds nuw i8, ptr %64, i64 88
  %66 = load ptr, ptr %65, align 8, !tbaa !28
  %67 = call i64 %66(i64 noundef 0, ptr noundef nonnull %2, ptr noundef null) #29
  %68 = getelementptr inbounds nuw i8, ptr %64, i64 48
  %69 = load i64, ptr %68, align 8, !tbaa !29
  %70 = icmp eq i64 %69, 0
  br i1 %70, label %.loopexit.i, label %71

71:                                               ; preds = %bucle_arc_release.exit
  %72 = add i64 %69, -1
  %73 = getelementptr inbounds nuw i8, ptr %64, i64 16
  %74 = getelementptr inbounds nuw i8, ptr %64, i64 8
  %75 = getelementptr inbounds nuw i8, ptr %64, i64 56
  br label %76

76:                                               ; preds = %95, %71
  %77 = phi i64 [ %67, %71 ], [ %96, %95 ]
  %78 = and i64 %77, %72
  %79 = load ptr, ptr %64, align 8, !tbaa !30
  %80 = getelementptr inbounds i8, ptr %79, i64 %78
  %81 = load i8, ptr %80, align 1, !tbaa !31
  switch i8 %81, label %95 [
    i8 0, label %.loopexit.i
    i8 1, label %82
  ]

82:                                               ; preds = %76
  %83 = load ptr, ptr %74, align 8, !tbaa !32
  %84 = getelementptr inbounds i64, ptr %83, i64 %78
  %85 = load i64, ptr %84, align 8, !tbaa !33
  %86 = icmp eq i64 %85, %67
  br i1 %86, label %87, label %95

87:                                               ; preds = %82
  %88 = load ptr, ptr %73, align 8, !tbaa !34
  %89 = load i64, ptr %75, align 8, !tbaa !35
  %90 = mul i64 %89, %78
  %91 = getelementptr inbounds i8, ptr %88, i64 %90
  %92 = load ptr, ptr %65, align 8, !tbaa !28
  %93 = call i64 %92(i64 noundef 1, ptr noundef %91, ptr noundef nonnull %2) #29
  %94 = icmp eq i64 %93, 0
  br i1 %94, label %95, label %97

95:                                               ; preds = %87, %82, %76
  %96 = add nuw i64 %78, 1
  br label %76, !llvm.loop !36

97:                                               ; preds = %87
  %98 = icmp slt i64 %78, 0
  br i1 %98, label %.loopexit.i, label %buchar_assoc_value_addr.exit

.loopexit.i:                                      ; preds = %76, %97, %bucle_arc_release.exit
  call fastcc void @assoc_missing_error()
  unreachable

buchar_assoc_value_addr.exit:                     ; preds = %97
  %99 = getelementptr inbounds nuw i8, ptr %64, i64 24
  %100 = load ptr, ptr %99, align 8, !tbaa !40
  %101 = getelementptr inbounds nuw i8, ptr %64, i64 64
  %102 = load i64, ptr %101, align 8, !tbaa !41
  %103 = mul i64 %102, %78
  %104 = getelementptr inbounds i8, ptr %100, i64 %103
  %105 = load ptr, ptr %104, align 8
  %106 = getelementptr inbounds nuw i8, ptr %105, i64 16
  %107 = load ptr, ptr %106, align 8, !tbaa !42
  %108 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.130, ptr noundef %107) #29
  %putchar.i20 = call i32 @putchar(i32 10)
  %109 = call ptr @buchar_string_from_literal(ptr nonnull @.str.lit.43, i64 3)
  %110 = load ptr, ptr @__bucle.src.6.values, align 8
  store i64 1, ptr %3, align 8
  store ptr %109, ptr %4, align 8
  %111 = call i64 @buchar_assoc_put(ptr %110, ptr nonnull %3, ptr nonnull %4)
  %.not = icmp eq i64 %111, 0
  %112 = select i1 %.not, ptr @.str.4, ptr @.str.3
  %113 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.130, ptr noundef nonnull %112) #29
  %putchar.i21 = call i32 @putchar(i32 10)
  %hdr.i22 = getelementptr i8, ptr %109, i64 -16
  %rc.i23 = load i64, ptr %hdr.i22, align 4
  %rc1.i24 = add i64 %rc.i23, -1
  store i64 %rc1.i24, ptr %hdr.i22, align 4
  %114 = icmp eq i64 %rc1.i24, 0
  br i1 %114, label %do_free.i25, label %bucle_arc_release.exit37

do_free.i25:                                      ; preds = %buchar_assoc_value_addr.exit
  %tidp.i26 = getelementptr i8, ptr %109, i64 -8
  %tid.i27 = load i32, ptr %tidp.i26, align 4
  %115 = add i32 %tid.i27, -1
  %116 = icmp ult i32 %115, 63
  br i1 %116, label %lookup_desc.i29, label %skip_dtor.i28

lookup_desc.i29:                                  ; preds = %do_free.i25
  %idx.i30 = zext nneg i32 %tid.i27 to i64
  %slot.i31 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i30
  %desc.i32 = load ptr, ptr %slot.i31, align 8
  %117 = icmp eq ptr %desc.i32, null
  br i1 %117, label %skip_dtor.i28, label %read_dtor.i33

read_dtor.i33:                                    ; preds = %lookup_desc.i29
  %dtorp.i34 = getelementptr inbounds nuw i8, ptr %desc.i32, i64 16
  %dtor.i35 = load ptr, ptr %dtorp.i34, align 8
  %118 = icmp eq ptr %dtor.i35, null
  br i1 %118, label %skip_dtor.i28, label %call_dtor.i36

call_dtor.i36:                                    ; preds = %read_dtor.i33
  call void %dtor.i35(ptr nonnull %109)
  br label %skip_dtor.i28

skip_dtor.i28:                                    ; preds = %call_dtor.i36, %read_dtor.i33, %lookup_desc.i29, %do_free.i25
  call void @free(ptr %hdr.i22)
  br label %bucle_arc_release.exit37

bucle_arc_release.exit37:                         ; preds = %buchar_assoc_value_addr.exit, %skip_dtor.i28
  %119 = call ptr @buchar_string_from_literal(ptr nonnull @.str.lit.54, i64 3)
  %120 = load ptr, ptr @__bucle.src.6.values, align 8
  store i64 2, ptr %5, align 8
  store ptr %119, ptr %6, align 8
  %121 = call i64 @buchar_assoc_put(ptr %120, ptr nonnull %5, ptr nonnull %6)
  %.not365 = icmp eq i64 %121, 0
  %122 = select i1 %.not365, ptr @.str.4, ptr @.str.3
  %123 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.130, ptr noundef nonnull %122) #29
  %putchar.i38 = call i32 @putchar(i32 10)
  %hdr.i39 = getelementptr i8, ptr %119, i64 -16
  %rc.i40 = load i64, ptr %hdr.i39, align 4
  %rc1.i41 = add i64 %rc.i40, -1
  store i64 %rc1.i41, ptr %hdr.i39, align 4
  %124 = icmp eq i64 %rc1.i41, 0
  br i1 %124, label %do_free.i42, label %bucle_arc_release.exit54

do_free.i42:                                      ; preds = %bucle_arc_release.exit37
  %tidp.i43 = getelementptr i8, ptr %119, i64 -8
  %tid.i44 = load i32, ptr %tidp.i43, align 4
  %125 = add i32 %tid.i44, -1
  %126 = icmp ult i32 %125, 63
  br i1 %126, label %lookup_desc.i46, label %skip_dtor.i45

lookup_desc.i46:                                  ; preds = %do_free.i42
  %idx.i47 = zext nneg i32 %tid.i44 to i64
  %slot.i48 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i47
  %desc.i49 = load ptr, ptr %slot.i48, align 8
  %127 = icmp eq ptr %desc.i49, null
  br i1 %127, label %skip_dtor.i45, label %read_dtor.i50

read_dtor.i50:                                    ; preds = %lookup_desc.i46
  %dtorp.i51 = getelementptr inbounds nuw i8, ptr %desc.i49, i64 16
  %dtor.i52 = load ptr, ptr %dtorp.i51, align 8
  %128 = icmp eq ptr %dtor.i52, null
  br i1 %128, label %skip_dtor.i45, label %call_dtor.i53

call_dtor.i53:                                    ; preds = %read_dtor.i50
  call void %dtor.i52(ptr nonnull %119)
  br label %skip_dtor.i45

skip_dtor.i45:                                    ; preds = %call_dtor.i53, %read_dtor.i50, %lookup_desc.i46, %do_free.i42
  call void @free(ptr %hdr.i39)
  br label %bucle_arc_release.exit54

bucle_arc_release.exit54:                         ; preds = %bucle_arc_release.exit37, %skip_dtor.i45
  %129 = call ptr @buchar_string_from_literal(ptr nonnull @.str.lit.63, i64 3)
  %130 = load ptr, ptr @__bucle.src.6.values, align 8
  store i64 2, ptr %7, align 8
  %131 = getelementptr inbounds nuw i8, ptr %130, i64 88
  %132 = load ptr, ptr %131, align 8, !tbaa !28
  %133 = call i64 %132(i64 noundef 0, ptr noundef nonnull %7, ptr noundef null) #29
  %134 = getelementptr inbounds nuw i8, ptr %130, i64 48
  %135 = load i64, ptr %134, align 8, !tbaa !29
  %136 = icmp eq i64 %135, 0
  br i1 %136, label %.loopexit.i55, label %137

137:                                              ; preds = %bucle_arc_release.exit54
  %138 = add i64 %135, -1
  %139 = getelementptr inbounds nuw i8, ptr %130, i64 16
  %140 = getelementptr inbounds nuw i8, ptr %130, i64 8
  %141 = getelementptr inbounds nuw i8, ptr %130, i64 56
  br label %142

142:                                              ; preds = %161, %137
  %143 = phi i64 [ %133, %137 ], [ %162, %161 ]
  %144 = and i64 %143, %138
  %145 = load ptr, ptr %130, align 8, !tbaa !30
  %146 = getelementptr inbounds i8, ptr %145, i64 %144
  %147 = load i8, ptr %146, align 1, !tbaa !31
  switch i8 %147, label %161 [
    i8 0, label %.loopexit.i55
    i8 1, label %148
  ]

148:                                              ; preds = %142
  %149 = load ptr, ptr %140, align 8, !tbaa !32
  %150 = getelementptr inbounds i64, ptr %149, i64 %144
  %151 = load i64, ptr %150, align 8, !tbaa !33
  %152 = icmp eq i64 %151, %133
  br i1 %152, label %153, label %161

153:                                              ; preds = %148
  %154 = load ptr, ptr %139, align 8, !tbaa !34
  %155 = load i64, ptr %141, align 8, !tbaa !35
  %156 = mul i64 %155, %144
  %157 = getelementptr inbounds i8, ptr %154, i64 %156
  %158 = load ptr, ptr %131, align 8, !tbaa !28
  %159 = call i64 %158(i64 noundef 1, ptr noundef %157, ptr noundef nonnull %7) #29
  %160 = icmp eq i64 %159, 0
  br i1 %160, label %161, label %163

161:                                              ; preds = %153, %148, %142
  %162 = add nuw i64 %144, 1
  br label %142, !llvm.loop !36

163:                                              ; preds = %153
  %164 = icmp slt i64 %144, 0
  br i1 %164, label %.loopexit.i55, label %buchar_assoc_value_addr.exit57

.loopexit.i55:                                    ; preds = %142, %163, %bucle_arc_release.exit54
  call fastcc void @assoc_missing_error()
  unreachable

buchar_assoc_value_addr.exit57:                   ; preds = %163
  %165 = getelementptr inbounds nuw i8, ptr %130, i64 24
  %166 = load ptr, ptr %165, align 8, !tbaa !40
  %167 = getelementptr inbounds nuw i8, ptr %130, i64 64
  %168 = load i64, ptr %167, align 8, !tbaa !41
  %169 = mul i64 %168, %144
  %170 = getelementptr inbounds i8, ptr %166, i64 %169
  %hdr.i58 = getelementptr i8, ptr %129, i64 -16
  %rc.i59 = load i64, ptr %hdr.i58, align 4
  %171 = add i64 %rc.i59, 1
  store i64 %171, ptr %hdr.i58, align 4
  %172 = load ptr, ptr %170, align 8
  %173 = icmp eq ptr %172, null
  br i1 %173, label %bucle_arc_release.exit75, label %do_release.i

do_release.i:                                     ; preds = %buchar_assoc_value_addr.exit57
  %hdr.i60 = getelementptr i8, ptr %172, i64 -16
  %rc.i61 = load i64, ptr %hdr.i60, align 4
  %rc1.i62 = add i64 %rc.i61, -1
  store i64 %rc1.i62, ptr %hdr.i60, align 4
  %174 = icmp eq i64 %rc1.i62, 0
  br i1 %174, label %do_free.i63, label %bucle_arc_release.exit75

do_free.i63:                                      ; preds = %do_release.i
  %tidp.i64 = getelementptr i8, ptr %172, i64 -8
  %tid.i65 = load i32, ptr %tidp.i64, align 4
  %175 = add i32 %tid.i65, -1
  %176 = icmp ult i32 %175, 63
  br i1 %176, label %lookup_desc.i67, label %skip_dtor.i66

lookup_desc.i67:                                  ; preds = %do_free.i63
  %idx.i68 = zext nneg i32 %tid.i65 to i64
  %slot.i69 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i68
  %desc.i70 = load ptr, ptr %slot.i69, align 8
  %177 = icmp eq ptr %desc.i70, null
  br i1 %177, label %skip_dtor.i66, label %read_dtor.i71

read_dtor.i71:                                    ; preds = %lookup_desc.i67
  %dtorp.i72 = getelementptr inbounds nuw i8, ptr %desc.i70, i64 16
  %dtor.i73 = load ptr, ptr %dtorp.i72, align 8
  %178 = icmp eq ptr %dtor.i73, null
  br i1 %178, label %skip_dtor.i66, label %call_dtor.i74

call_dtor.i74:                                    ; preds = %read_dtor.i71
  call void %dtor.i73(ptr nonnull %172)
  br label %skip_dtor.i66

skip_dtor.i66:                                    ; preds = %call_dtor.i74, %read_dtor.i71, %lookup_desc.i67, %do_free.i63
  call void @free(ptr %hdr.i60)
  br label %bucle_arc_release.exit75

bucle_arc_release.exit75:                         ; preds = %buchar_assoc_value_addr.exit57, %do_release.i, %skip_dtor.i66
  store ptr %129, ptr %170, align 8
  %rc.i78 = load i64, ptr %hdr.i58, align 4
  %rc1.i79 = add i64 %rc.i78, -1
  store i64 %rc1.i79, ptr %hdr.i58, align 4
  %179 = icmp eq i64 %rc1.i79, 0
  br i1 %179, label %do_free.i80, label %bucle_arc_release.exit92

do_free.i80:                                      ; preds = %bucle_arc_release.exit75
  %tidp.i81 = getelementptr i8, ptr %129, i64 -8
  %tid.i82 = load i32, ptr %tidp.i81, align 4
  %180 = add i32 %tid.i82, -1
  %181 = icmp ult i32 %180, 63
  br i1 %181, label %lookup_desc.i84, label %skip_dtor.i83

lookup_desc.i84:                                  ; preds = %do_free.i80
  %idx.i85 = zext nneg i32 %tid.i82 to i64
  %slot.i86 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i85
  %desc.i87 = load ptr, ptr %slot.i86, align 8
  %182 = icmp eq ptr %desc.i87, null
  br i1 %182, label %skip_dtor.i83, label %read_dtor.i88

read_dtor.i88:                                    ; preds = %lookup_desc.i84
  %dtorp.i89 = getelementptr inbounds nuw i8, ptr %desc.i87, i64 16
  %dtor.i90 = load ptr, ptr %dtorp.i89, align 8
  %183 = icmp eq ptr %dtor.i90, null
  br i1 %183, label %skip_dtor.i83, label %call_dtor.i91

call_dtor.i91:                                    ; preds = %read_dtor.i88
  call void %dtor.i90(ptr nonnull %129)
  br label %skip_dtor.i83

skip_dtor.i83:                                    ; preds = %call_dtor.i91, %read_dtor.i88, %lookup_desc.i84, %do_free.i80
  call void @free(ptr %hdr.i58)
  br label %bucle_arc_release.exit92

bucle_arc_release.exit92:                         ; preds = %bucle_arc_release.exit75, %skip_dtor.i83
  %184 = load ptr, ptr @__bucle.src.6.values, align 8
  store i64 99, ptr %8, align 8
  call void @buchar_assoc_remove(ptr %184, ptr nonnull %8)
  %185 = load ptr, ptr @__bucle.src.6.values, align 8
  %186 = getelementptr inbounds nuw i8, ptr %185, i64 32
  %187 = load i64, ptr %186, align 8, !tbaa !22
  store i64 1, ptr %9, align 8
  %188 = getelementptr inbounds nuw i8, ptr %185, i64 88
  %189 = load ptr, ptr %188, align 8, !tbaa !28
  %190 = call i64 %189(i64 noundef 0, ptr noundef nonnull %9, ptr noundef null) #29
  %191 = getelementptr inbounds nuw i8, ptr %185, i64 48
  %192 = load i64, ptr %191, align 8, !tbaa !29
  %193 = icmp eq i64 %192, 0
  br i1 %193, label %.loopexit.i93, label %194

194:                                              ; preds = %bucle_arc_release.exit92
  %195 = add i64 %192, -1
  %196 = getelementptr inbounds nuw i8, ptr %185, i64 16
  %197 = getelementptr inbounds nuw i8, ptr %185, i64 8
  %198 = getelementptr inbounds nuw i8, ptr %185, i64 56
  br label %199

199:                                              ; preds = %218, %194
  %200 = phi i64 [ %190, %194 ], [ %219, %218 ]
  %201 = and i64 %200, %195
  %202 = load ptr, ptr %185, align 8, !tbaa !30
  %203 = getelementptr inbounds i8, ptr %202, i64 %201
  %204 = load i8, ptr %203, align 1, !tbaa !31
  switch i8 %204, label %218 [
    i8 0, label %.loopexit.i93
    i8 1, label %205
  ]

205:                                              ; preds = %199
  %206 = load ptr, ptr %197, align 8, !tbaa !32
  %207 = getelementptr inbounds i64, ptr %206, i64 %201
  %208 = load i64, ptr %207, align 8, !tbaa !33
  %209 = icmp eq i64 %208, %190
  br i1 %209, label %210, label %218

210:                                              ; preds = %205
  %211 = load ptr, ptr %196, align 8, !tbaa !34
  %212 = load i64, ptr %198, align 8, !tbaa !35
  %213 = mul i64 %212, %201
  %214 = getelementptr inbounds i8, ptr %211, i64 %213
  %215 = load ptr, ptr %188, align 8, !tbaa !28
  %216 = call i64 %215(i64 noundef 1, ptr noundef %214, ptr noundef nonnull %9) #29
  %217 = icmp eq i64 %216, 0
  br i1 %217, label %218, label %220

218:                                              ; preds = %210, %205, %199
  %219 = add nuw i64 %201, 1
  br label %199, !llvm.loop !36

220:                                              ; preds = %210
  %221 = icmp slt i64 %201, 0
  br i1 %221, label %.loopexit.i93, label %buchar_assoc_value_addr.exit95

.loopexit.i93:                                    ; preds = %199, %220, %bucle_arc_release.exit92
  call fastcc void @assoc_missing_error()
  unreachable

buchar_assoc_value_addr.exit95:                   ; preds = %220
  %222 = getelementptr inbounds nuw i8, ptr %185, i64 24
  %223 = load ptr, ptr %222, align 8, !tbaa !40
  %224 = getelementptr inbounds nuw i8, ptr %185, i64 64
  %225 = load i64, ptr %224, align 8, !tbaa !41
  %226 = mul i64 %225, %201
  %227 = getelementptr inbounds i8, ptr %223, i64 %226
  %228 = load ptr, ptr %227, align 8
  %229 = load ptr, ptr @__bucle.src.6.values, align 8
  store i64 2, ptr %10, align 8
  %230 = getelementptr inbounds nuw i8, ptr %229, i64 88
  %231 = load ptr, ptr %230, align 8, !tbaa !28
  %232 = call i64 %231(i64 noundef 0, ptr noundef nonnull %10, ptr noundef null) #29
  %233 = getelementptr inbounds nuw i8, ptr %229, i64 48
  %234 = load i64, ptr %233, align 8, !tbaa !29
  %235 = icmp eq i64 %234, 0
  br i1 %235, label %.loopexit.i96, label %236

236:                                              ; preds = %buchar_assoc_value_addr.exit95
  %237 = add i64 %234, -1
  %238 = getelementptr inbounds nuw i8, ptr %229, i64 16
  %239 = getelementptr inbounds nuw i8, ptr %229, i64 8
  %240 = getelementptr inbounds nuw i8, ptr %229, i64 56
  br label %241

241:                                              ; preds = %260, %236
  %242 = phi i64 [ %232, %236 ], [ %261, %260 ]
  %243 = and i64 %242, %237
  %244 = load ptr, ptr %229, align 8, !tbaa !30
  %245 = getelementptr inbounds i8, ptr %244, i64 %243
  %246 = load i8, ptr %245, align 1, !tbaa !31
  switch i8 %246, label %260 [
    i8 0, label %.loopexit.i96
    i8 1, label %247
  ]

247:                                              ; preds = %241
  %248 = load ptr, ptr %239, align 8, !tbaa !32
  %249 = getelementptr inbounds i64, ptr %248, i64 %243
  %250 = load i64, ptr %249, align 8, !tbaa !33
  %251 = icmp eq i64 %250, %232
  br i1 %251, label %252, label %260

252:                                              ; preds = %247
  %253 = load ptr, ptr %238, align 8, !tbaa !34
  %254 = load i64, ptr %240, align 8, !tbaa !35
  %255 = mul i64 %254, %243
  %256 = getelementptr inbounds i8, ptr %253, i64 %255
  %257 = load ptr, ptr %230, align 8, !tbaa !28
  %258 = call i64 %257(i64 noundef 1, ptr noundef %256, ptr noundef nonnull %10) #29
  %259 = icmp eq i64 %258, 0
  br i1 %259, label %260, label %262

260:                                              ; preds = %252, %247, %241
  %261 = add nuw i64 %243, 1
  br label %241, !llvm.loop !36

262:                                              ; preds = %252
  %263 = icmp slt i64 %243, 0
  br i1 %263, label %.loopexit.i96, label %buchar_assoc_value_addr.exit98

.loopexit.i96:                                    ; preds = %241, %262, %buchar_assoc_value_addr.exit95
  call fastcc void @assoc_missing_error()
  unreachable

buchar_assoc_value_addr.exit98:                   ; preds = %262
  %264 = getelementptr inbounds nuw i8, ptr %229, i64 24
  %265 = load ptr, ptr %264, align 8, !tbaa !40
  %266 = getelementptr inbounds nuw i8, ptr %229, i64 64
  %267 = load i64, ptr %266, align 8, !tbaa !41
  %268 = mul i64 %267, %243
  %269 = getelementptr inbounds i8, ptr %265, i64 %268
  %270 = load ptr, ptr %269, align 8
  %271 = load ptr, ptr @__bucle.src.6.values, align 8
  store i64 1, ptr %11, align 8
  %272 = getelementptr inbounds nuw i8, ptr %271, i64 88
  %273 = load ptr, ptr %272, align 8, !tbaa !28
  %274 = call i64 %273(i64 noundef 0, ptr noundef nonnull %11, ptr noundef null) #29
  %275 = getelementptr inbounds nuw i8, ptr %271, i64 48
  %276 = load i64, ptr %275, align 8, !tbaa !29
  %277 = icmp eq i64 %276, 0
  br i1 %277, label %buchar_assoc_contains.exit, label %278

278:                                              ; preds = %buchar_assoc_value_addr.exit98
  %279 = add i64 %276, -1
  %280 = getelementptr inbounds nuw i8, ptr %271, i64 16
  %281 = getelementptr inbounds nuw i8, ptr %271, i64 8
  %282 = getelementptr inbounds nuw i8, ptr %271, i64 56
  br label %283

283:                                              ; preds = %302, %278
  %284 = phi i64 [ %274, %278 ], [ %303, %302 ]
  %285 = and i64 %284, %279
  %.fr543 = freeze i64 %285
  %286 = load ptr, ptr %271, align 8, !tbaa !30
  %287 = getelementptr inbounds i8, ptr %286, i64 %.fr543
  %288 = load i8, ptr %287, align 1, !tbaa !31
  switch i8 %288, label %302 [
    i8 0, label %.thread
    i8 1, label %289
  ]

289:                                              ; preds = %283
  %290 = load ptr, ptr %281, align 8, !tbaa !32
  %291 = getelementptr inbounds i64, ptr %290, i64 %.fr543
  %292 = load i64, ptr %291, align 8, !tbaa !33
  %293 = icmp eq i64 %292, %274
  br i1 %293, label %294, label %302

294:                                              ; preds = %289
  %295 = load ptr, ptr %280, align 8, !tbaa !34
  %296 = load i64, ptr %282, align 8, !tbaa !35
  %297 = mul i64 %296, %.fr543
  %298 = getelementptr inbounds i8, ptr %295, i64 %297
  %299 = load ptr, ptr %272, align 8, !tbaa !28
  %300 = call i64 %299(i64 noundef 1, ptr noundef %298, ptr noundef nonnull %11) #29
  %301 = icmp eq i64 %300, 0
  br i1 %301, label %302, label %304

302:                                              ; preds = %294, %289, %283
  %303 = add nuw i64 %.fr543, 1
  br label %283, !llvm.loop !44

304:                                              ; preds = %294
  %305 = icmp slt i64 %.fr543, 0
  br i1 %305, label %.thread, label %buchar_assoc_contains.exit

.thread:                                          ; preds = %283, %304
  br label %buchar_assoc_contains.exit

buchar_assoc_contains.exit:                       ; preds = %.thread, %304, %buchar_assoc_value_addr.exit98
  %.not366 = phi ptr [ @.str.4, %buchar_assoc_value_addr.exit98 ], [ @.str.4, %.thread ], [ @.str.3, %304 ]
  %306 = load ptr, ptr @__bucle.src.6.values, align 8
  store i64 9, ptr %12, align 8
  %307 = getelementptr inbounds nuw i8, ptr %306, i64 88
  %308 = load ptr, ptr %307, align 8, !tbaa !28
  %309 = call i64 %308(i64 noundef 0, ptr noundef nonnull %12, ptr noundef null) #29
  %310 = getelementptr inbounds nuw i8, ptr %306, i64 48
  %311 = load i64, ptr %310, align 8, !tbaa !29
  %312 = icmp eq i64 %311, 0
  br i1 %312, label %buchar_assoc_contains.exit99, label %313

313:                                              ; preds = %buchar_assoc_contains.exit
  %314 = add i64 %311, -1
  %315 = getelementptr inbounds nuw i8, ptr %306, i64 16
  %316 = getelementptr inbounds nuw i8, ptr %306, i64 8
  %317 = getelementptr inbounds nuw i8, ptr %306, i64 56
  br label %318

318:                                              ; preds = %337, %313
  %319 = phi i64 [ %309, %313 ], [ %338, %337 ]
  %320 = and i64 %319, %314
  %321 = load ptr, ptr %306, align 8, !tbaa !30
  %322 = getelementptr inbounds i8, ptr %321, i64 %320
  %323 = load i8, ptr %322, align 1, !tbaa !31
  switch i8 %323, label %337 [
    i8 0, label %339
    i8 1, label %324
  ]

324:                                              ; preds = %318
  %325 = load ptr, ptr %316, align 8, !tbaa !32
  %326 = getelementptr inbounds i64, ptr %325, i64 %320
  %327 = load i64, ptr %326, align 8, !tbaa !33
  %328 = icmp eq i64 %327, %309
  br i1 %328, label %329, label %337

329:                                              ; preds = %324
  %330 = load ptr, ptr %315, align 8, !tbaa !34
  %331 = load i64, ptr %317, align 8, !tbaa !35
  %332 = mul i64 %331, %320
  %333 = getelementptr inbounds i8, ptr %330, i64 %332
  %334 = load ptr, ptr %307, align 8, !tbaa !28
  %335 = call i64 %334(i64 noundef 1, ptr noundef %333, ptr noundef nonnull %12) #29
  %336 = icmp eq i64 %335, 0
  br i1 %336, label %337, label %339

337:                                              ; preds = %329, %324, %318
  %338 = add nuw i64 %320, 1
  br label %318, !llvm.loop !44

339:                                              ; preds = %329, %318
  %340 = phi i64 [ -1, %318 ], [ %320, %329 ]
  %.fr = freeze i64 %340
  %341 = icmp sgt i64 %.fr, -1
  %342 = select i1 %341, ptr @.str.3, ptr @.str.4
  br label %buchar_assoc_contains.exit99

buchar_assoc_contains.exit99:                     ; preds = %buchar_assoc_contains.exit, %339
  %cond.fr = phi ptr [ @.str.4, %buchar_assoc_contains.exit ], [ %342, %339 ]
  %343 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.131, i64 noundef %187) #29
  %putchar.i100 = call i32 @putchar(i32 32)
  %344 = getelementptr inbounds nuw i8, ptr %228, i64 16
  %345 = load ptr, ptr %344, align 8, !tbaa !42
  %346 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.130, ptr noundef %345) #29
  %putchar.i101 = call i32 @putchar(i32 32)
  %347 = getelementptr inbounds nuw i8, ptr %270, i64 16
  %348 = load ptr, ptr %347, align 8, !tbaa !42
  %349 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.130, ptr noundef %348) #29
  %putchar.i102 = call i32 @putchar(i32 32)
  %350 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.130, ptr noundef nonnull %.not366) #29
  %putchar.i103 = call i32 @putchar(i32 32)
  %351 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.130, ptr noundef nonnull %cond.fr) #29
  %putchar.i104 = call i32 @putchar(i32 10)
  %352 = call ptr @buchar_assoc_new(i64 8, i64 8, ptr null, ptr null, ptr nonnull @__set_key_witness_int)
  store ptr %352, ptr @__bucle.src.5.grown, align 8
  store i64 1, ptr %13, align 8
  store i64 10, ptr %14, align 8
  call void @buchar_assoc_insert(ptr nonnull %352, ptr nonnull %13, ptr nonnull %14)
  %353 = load ptr, ptr @__bucle.src.5.grown, align 8
  store i64 2, ptr %15, align 8
  store i64 20, ptr %16, align 8
  call void @buchar_assoc_insert(ptr %353, ptr nonnull %15, ptr nonnull %16)
  %354 = load ptr, ptr @__bucle.src.5.grown, align 8
  store i64 3, ptr %17, align 8
  store i64 30, ptr %18, align 8
  call void @buchar_assoc_insert(ptr %354, ptr nonnull %17, ptr nonnull %18)
  %355 = load ptr, ptr @__bucle.src.5.grown, align 8
  store i64 4, ptr %19, align 8
  store i64 40, ptr %20, align 8
  call void @buchar_assoc_insert(ptr %355, ptr nonnull %19, ptr nonnull %20)
  %356 = load ptr, ptr @__bucle.src.5.grown, align 8
  store i64 5, ptr %21, align 8
  store i64 50, ptr %22, align 8
  call void @buchar_assoc_insert(ptr %356, ptr nonnull %21, ptr nonnull %22)
  %357 = load ptr, ptr @__bucle.src.5.grown, align 8
  store i64 6, ptr %23, align 8
  store i64 60, ptr %24, align 8
  call void @buchar_assoc_insert(ptr %357, ptr nonnull %23, ptr nonnull %24)
  %358 = load ptr, ptr @__bucle.src.5.grown, align 8
  store i64 7, ptr %25, align 8
  store i64 70, ptr %26, align 8
  call void @buchar_assoc_insert(ptr %358, ptr nonnull %25, ptr nonnull %26)
  %359 = load ptr, ptr @__bucle.src.5.grown, align 8
  store i64 8, ptr %27, align 8
  store i64 80, ptr %28, align 8
  call void @buchar_assoc_insert(ptr %359, ptr nonnull %27, ptr nonnull %28)
  %360 = load ptr, ptr @__bucle.src.5.grown, align 8
  store i64 9, ptr %29, align 8
  store i64 90, ptr %30, align 8
  call void @buchar_assoc_insert(ptr %360, ptr nonnull %29, ptr nonnull %30)
  %361 = load ptr, ptr @__bucle.src.5.grown, align 8
  store i64 10, ptr %31, align 8
  store i64 100, ptr %32, align 8
  call void @buchar_assoc_insert(ptr %361, ptr nonnull %31, ptr nonnull %32)
  %362 = load ptr, ptr @__bucle.src.5.grown, align 8
  store i64 11, ptr %33, align 8
  store i64 110, ptr %34, align 8
  call void @buchar_assoc_insert(ptr %362, ptr nonnull %33, ptr nonnull %34)
  %363 = load ptr, ptr @__bucle.src.5.grown, align 8
  store i64 12, ptr %35, align 8
  store i64 120, ptr %36, align 8
  call void @buchar_assoc_insert(ptr %363, ptr nonnull %35, ptr nonnull %36)
  store i64 0, ptr @__bucle.src.7.key_sum, align 8
  store i64 0, ptr @__bucle.src.9.value_sum, align 8
  %364 = load ptr, ptr @__bucle.src.5.grown, align 8
  %365 = getelementptr inbounds nuw i8, ptr %364, i64 48
  %366 = load i64, ptr %365, align 8, !tbaa !29
  %hdr.i105 = getelementptr i8, ptr %364, i64 -16
  %rc.i106 = load i64, ptr %hdr.i105, align 8
  %367 = add i64 %rc.i106, 1
  store i64 %367, ptr %hdr.i105, align 8
  %368 = icmp sgt i64 %366, 0
  br i1 %368, label %foreach.probe1.lr.ph, label %do_release.i107

foreach.probe1.lr.ph:                             ; preds = %buchar_assoc_contains.exit99
  %369 = getelementptr inbounds nuw i8, ptr %364, i64 24
  %370 = getelementptr inbounds nuw i8, ptr %364, i64 64
  %371 = getelementptr inbounds nuw i8, ptr %364, i64 16
  %372 = getelementptr inbounds nuw i8, ptr %364, i64 56
  %xtraiter = and i64 %366, 1
  %373 = icmp eq i64 %366, 1
  br i1 %373, label %buchar_assoc_slot_state.exit.epil.preheader, label %foreach.probe1.lr.ph.new

foreach.probe1.lr.ph.new:                         ; preds = %foreach.probe1.lr.ph
  %unroll_iter = and i64 %366, 9223372036854775806
  br label %buchar_assoc_slot_state.exit

buchar_assoc_slot_state.exit:                     ; preds = %foreach.step4.1, %foreach.probe1.lr.ph.new
  %.0389 = phi i64 [ 0, %foreach.probe1.lr.ph.new ], [ %411, %foreach.step4.1 ]
  %niter = phi i64 [ 0, %foreach.probe1.lr.ph.new ], [ %niter.next.1, %foreach.step4.1 ]
  %374 = load ptr, ptr %364, align 8, !tbaa !30
  %375 = getelementptr inbounds nuw i8, ptr %374, i64 %.0389
  %376 = load i8, ptr %375, align 1, !tbaa !31
  %377 = icmp eq i8 %376, 1
  br i1 %377, label %foreach.element2, label %foreach.step4

foreach.element2:                                 ; preds = %buchar_assoc_slot_state.exit
  %378 = load ptr, ptr %369, align 8, !tbaa !40
  %379 = load i64, ptr %370, align 8, !tbaa !41
  %380 = mul i64 %379, %.0389
  %381 = getelementptr inbounds i8, ptr %378, i64 %380
  %382 = load ptr, ptr %371, align 8, !tbaa !34
  %383 = load i64, ptr %372, align 8, !tbaa !35
  %384 = mul i64 %383, %.0389
  %385 = getelementptr inbounds i8, ptr %382, i64 %384
  %386 = load i64, ptr @__bucle.src.7.key_sum, align 8
  %387 = load i64, ptr %385, align 4
  %388 = add i64 %387, %386
  store i64 %388, ptr @__bucle.src.7.key_sum, align 8
  %389 = load i64, ptr @__bucle.src.9.value_sum, align 8
  %390 = load i64, ptr %381, align 4
  %391 = add i64 %390, %389
  store i64 %391, ptr @__bucle.src.9.value_sum, align 8
  br label %foreach.step4

foreach.step4:                                    ; preds = %foreach.element2, %buchar_assoc_slot_state.exit
  %392 = or disjoint i64 %.0389, 1
  %393 = load ptr, ptr %364, align 8, !tbaa !30
  %394 = getelementptr inbounds nuw i8, ptr %393, i64 %392
  %395 = load i8, ptr %394, align 1, !tbaa !31
  %396 = icmp eq i8 %395, 1
  br i1 %396, label %foreach.element2.1, label %foreach.step4.1

foreach.element2.1:                               ; preds = %foreach.step4
  %397 = load ptr, ptr %369, align 8, !tbaa !40
  %398 = load i64, ptr %370, align 8, !tbaa !41
  %399 = mul i64 %398, %392
  %400 = getelementptr inbounds i8, ptr %397, i64 %399
  %401 = load ptr, ptr %371, align 8, !tbaa !34
  %402 = load i64, ptr %372, align 8, !tbaa !35
  %403 = mul i64 %402, %392
  %404 = getelementptr inbounds i8, ptr %401, i64 %403
  %405 = load i64, ptr @__bucle.src.7.key_sum, align 8
  %406 = load i64, ptr %404, align 4
  %407 = add i64 %406, %405
  store i64 %407, ptr @__bucle.src.7.key_sum, align 8
  %408 = load i64, ptr @__bucle.src.9.value_sum, align 8
  %409 = load i64, ptr %400, align 4
  %410 = add i64 %409, %408
  store i64 %410, ptr @__bucle.src.9.value_sum, align 8
  br label %foreach.step4.1

foreach.step4.1:                                  ; preds = %foreach.element2.1, %foreach.step4
  %411 = add nuw nsw i64 %.0389, 2
  %niter.next.1 = add i64 %niter, 2
  %niter.ncmp.1.not = icmp eq i64 %niter.next.1, %unroll_iter
  br i1 %niter.ncmp.1.not, label %do_release.i107.loopexit.unr-lcssa, label %buchar_assoc_slot_state.exit

do_release.i107.loopexit.unr-lcssa:               ; preds = %foreach.step4.1
  %lcmp.mod.not = icmp eq i64 %xtraiter, 0
  br i1 %lcmp.mod.not, label %do_release.i107.loopexit, label %buchar_assoc_slot_state.exit.epil.preheader

buchar_assoc_slot_state.exit.epil.preheader:      ; preds = %do_release.i107.loopexit.unr-lcssa, %foreach.probe1.lr.ph
  %.0389.epil.init = phi i64 [ 0, %foreach.probe1.lr.ph ], [ %411, %do_release.i107.loopexit.unr-lcssa ]
  %lcmp.mod614 = icmp ne i64 %xtraiter, 0
  call void @llvm.assume(i1 %lcmp.mod614)
  %412 = load ptr, ptr %364, align 8, !tbaa !30
  %413 = getelementptr inbounds nuw i8, ptr %412, i64 %.0389.epil.init
  %414 = load i8, ptr %413, align 1, !tbaa !31
  %415 = icmp eq i8 %414, 1
  br i1 %415, label %foreach.element2.epil, label %do_release.i107.loopexit

foreach.element2.epil:                            ; preds = %buchar_assoc_slot_state.exit.epil.preheader
  %416 = load ptr, ptr %369, align 8, !tbaa !40
  %417 = load i64, ptr %370, align 8, !tbaa !41
  %418 = mul i64 %417, %.0389.epil.init
  %419 = getelementptr inbounds i8, ptr %416, i64 %418
  %420 = load ptr, ptr %371, align 8, !tbaa !34
  %421 = load i64, ptr %372, align 8, !tbaa !35
  %422 = mul i64 %421, %.0389.epil.init
  %423 = getelementptr inbounds i8, ptr %420, i64 %422
  %424 = load i64, ptr @__bucle.src.7.key_sum, align 8
  %425 = load i64, ptr %423, align 4
  %426 = add i64 %425, %424
  store i64 %426, ptr @__bucle.src.7.key_sum, align 8
  %427 = load i64, ptr @__bucle.src.9.value_sum, align 8
  %428 = load i64, ptr %419, align 4
  %429 = add i64 %428, %427
  store i64 %429, ptr @__bucle.src.9.value_sum, align 8
  br label %do_release.i107.loopexit

do_release.i107.loopexit:                         ; preds = %buchar_assoc_slot_state.exit.epil.preheader, %foreach.element2.epil, %do_release.i107.loopexit.unr-lcssa
  %rc.i109.pre = load i64, ptr %hdr.i105, align 4
  %430 = add i64 %rc.i109.pre, -1
  br label %do_release.i107

do_release.i107:                                  ; preds = %do_release.i107.loopexit, %buchar_assoc_contains.exit99
  %rc.i109 = phi i64 [ %430, %do_release.i107.loopexit ], [ %rc.i106, %buchar_assoc_contains.exit99 ]
  store i64 %rc.i109, ptr %hdr.i105, align 4
  %431 = icmp eq i64 %rc.i109, 0
  br i1 %431, label %do_free.i111, label %bucle_arc_release.exit123

do_free.i111:                                     ; preds = %do_release.i107
  %tidp.i112 = getelementptr i8, ptr %364, i64 -8
  %tid.i113 = load i32, ptr %tidp.i112, align 4
  %432 = add i32 %tid.i113, -1
  %433 = icmp ult i32 %432, 63
  br i1 %433, label %lookup_desc.i115, label %skip_dtor.i114

lookup_desc.i115:                                 ; preds = %do_free.i111
  %idx.i116 = zext nneg i32 %tid.i113 to i64
  %slot.i117 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i116
  %desc.i118 = load ptr, ptr %slot.i117, align 8
  %434 = icmp eq ptr %desc.i118, null
  br i1 %434, label %skip_dtor.i114, label %read_dtor.i119

read_dtor.i119:                                   ; preds = %lookup_desc.i115
  %dtorp.i120 = getelementptr inbounds nuw i8, ptr %desc.i118, i64 16
  %dtor.i121 = load ptr, ptr %dtorp.i120, align 8
  %435 = icmp eq ptr %dtor.i121, null
  br i1 %435, label %skip_dtor.i114, label %call_dtor.i122

call_dtor.i122:                                   ; preds = %read_dtor.i119
  call void %dtor.i121(ptr nonnull %364)
  br label %skip_dtor.i114

skip_dtor.i114:                                   ; preds = %call_dtor.i122, %read_dtor.i119, %lookup_desc.i115, %do_free.i111
  call void @free(ptr %hdr.i105)
  br label %bucle_arc_release.exit123

bucle_arc_release.exit123:                        ; preds = %do_release.i107, %skip_dtor.i114
  %436 = load ptr, ptr @__bucle.src.5.grown, align 8
  %437 = getelementptr inbounds nuw i8, ptr %436, i64 32
  %438 = load i64, ptr %437, align 8, !tbaa !22
  %439 = load i64, ptr @__bucle.src.7.key_sum, align 8
  %440 = load i64, ptr @__bucle.src.9.value_sum, align 8
  %441 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.131, i64 noundef %438) #29
  %putchar.i124 = call i32 @putchar(i32 32)
  %442 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.131, i64 noundef %439) #29
  %putchar.i125 = call i32 @putchar(i32 32)
  %443 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.131, i64 noundef %440) #29
  %putchar.i126 = call i32 @putchar(i32 10)
  %444 = load ptr, ptr @__bucle.src.5.grown, align 8
  %445 = call ptr @buchar_assoc_clone(ptr %444)
  store ptr %445, ptr @__bucle.src.5.clone, align 8
  store i64 1, ptr %37, align 8
  %446 = getelementptr inbounds nuw i8, ptr %445, i64 88
  %447 = load ptr, ptr %446, align 8, !tbaa !28
  %448 = call i64 %447(i64 noundef 0, ptr noundef nonnull %37, ptr noundef null) #29
  %449 = getelementptr inbounds nuw i8, ptr %445, i64 48
  %450 = load i64, ptr %449, align 8, !tbaa !29
  %451 = icmp eq i64 %450, 0
  br i1 %451, label %.loopexit.i127, label %452

452:                                              ; preds = %bucle_arc_release.exit123
  %453 = add i64 %450, -1
  %454 = getelementptr inbounds nuw i8, ptr %445, i64 16
  %455 = getelementptr inbounds nuw i8, ptr %445, i64 8
  %456 = getelementptr inbounds nuw i8, ptr %445, i64 56
  br label %457

457:                                              ; preds = %476, %452
  %458 = phi i64 [ %448, %452 ], [ %477, %476 ]
  %459 = and i64 %458, %453
  %460 = load ptr, ptr %445, align 8, !tbaa !30
  %461 = getelementptr inbounds i8, ptr %460, i64 %459
  %462 = load i8, ptr %461, align 1, !tbaa !31
  switch i8 %462, label %476 [
    i8 0, label %.loopexit.i127
    i8 1, label %463
  ]

463:                                              ; preds = %457
  %464 = load ptr, ptr %455, align 8, !tbaa !32
  %465 = getelementptr inbounds i64, ptr %464, i64 %459
  %466 = load i64, ptr %465, align 8, !tbaa !33
  %467 = icmp eq i64 %466, %448
  br i1 %467, label %468, label %476

468:                                              ; preds = %463
  %469 = load ptr, ptr %454, align 8, !tbaa !34
  %470 = load i64, ptr %456, align 8, !tbaa !35
  %471 = mul i64 %470, %459
  %472 = getelementptr inbounds i8, ptr %469, i64 %471
  %473 = load ptr, ptr %446, align 8, !tbaa !28
  %474 = call i64 %473(i64 noundef 1, ptr noundef %472, ptr noundef nonnull %37) #29
  %475 = icmp eq i64 %474, 0
  br i1 %475, label %476, label %478

476:                                              ; preds = %468, %463, %457
  %477 = add nuw i64 %459, 1
  br label %457, !llvm.loop !36

478:                                              ; preds = %468
  %479 = icmp slt i64 %459, 0
  br i1 %479, label %.loopexit.i127, label %buchar_assoc_value_addr.exit129

.loopexit.i127:                                   ; preds = %457, %478, %bucle_arc_release.exit123
  call fastcc void @assoc_missing_error()
  unreachable

buchar_assoc_value_addr.exit129:                  ; preds = %478
  %480 = getelementptr inbounds nuw i8, ptr %445, i64 24
  %481 = load ptr, ptr %480, align 8, !tbaa !40
  %482 = getelementptr inbounds nuw i8, ptr %445, i64 64
  %483 = load i64, ptr %482, align 8, !tbaa !41
  %484 = mul i64 %483, %459
  %485 = getelementptr inbounds i8, ptr %481, i64 %484
  store i64 999, ptr %485, align 4
  %486 = load ptr, ptr @__bucle.src.5.clone, align 8
  store i64 12, ptr %38, align 8
  call void @buchar_assoc_remove(ptr %486, ptr nonnull %38)
  %487 = load ptr, ptr @__bucle.src.5.grown, align 8
  store i64 1, ptr %39, align 8
  %488 = getelementptr inbounds nuw i8, ptr %487, i64 88
  %489 = load ptr, ptr %488, align 8, !tbaa !28
  %490 = call i64 %489(i64 noundef 0, ptr noundef nonnull %39, ptr noundef null) #29
  %491 = getelementptr inbounds nuw i8, ptr %487, i64 48
  %492 = load i64, ptr %491, align 8, !tbaa !29
  %493 = icmp eq i64 %492, 0
  br i1 %493, label %.loopexit.i130, label %494

494:                                              ; preds = %buchar_assoc_value_addr.exit129
  %495 = add i64 %492, -1
  %496 = getelementptr inbounds nuw i8, ptr %487, i64 16
  %497 = getelementptr inbounds nuw i8, ptr %487, i64 8
  %498 = getelementptr inbounds nuw i8, ptr %487, i64 56
  br label %499

499:                                              ; preds = %518, %494
  %500 = phi i64 [ %490, %494 ], [ %519, %518 ]
  %501 = and i64 %500, %495
  %502 = load ptr, ptr %487, align 8, !tbaa !30
  %503 = getelementptr inbounds i8, ptr %502, i64 %501
  %504 = load i8, ptr %503, align 1, !tbaa !31
  switch i8 %504, label %518 [
    i8 0, label %.loopexit.i130
    i8 1, label %505
  ]

505:                                              ; preds = %499
  %506 = load ptr, ptr %497, align 8, !tbaa !32
  %507 = getelementptr inbounds i64, ptr %506, i64 %501
  %508 = load i64, ptr %507, align 8, !tbaa !33
  %509 = icmp eq i64 %508, %490
  br i1 %509, label %510, label %518

510:                                              ; preds = %505
  %511 = load ptr, ptr %496, align 8, !tbaa !34
  %512 = load i64, ptr %498, align 8, !tbaa !35
  %513 = mul i64 %512, %501
  %514 = getelementptr inbounds i8, ptr %511, i64 %513
  %515 = load ptr, ptr %488, align 8, !tbaa !28
  %516 = call i64 %515(i64 noundef 1, ptr noundef %514, ptr noundef nonnull %39) #29
  %517 = icmp eq i64 %516, 0
  br i1 %517, label %518, label %520

518:                                              ; preds = %510, %505, %499
  %519 = add nuw i64 %501, 1
  br label %499, !llvm.loop !36

520:                                              ; preds = %510
  %521 = icmp slt i64 %501, 0
  br i1 %521, label %.loopexit.i130, label %buchar_assoc_value_addr.exit132

.loopexit.i130:                                   ; preds = %499, %520, %buchar_assoc_value_addr.exit129
  call fastcc void @assoc_missing_error()
  unreachable

buchar_assoc_value_addr.exit132:                  ; preds = %520
  %522 = getelementptr inbounds nuw i8, ptr %487, i64 24
  %523 = load ptr, ptr %522, align 8, !tbaa !40
  %524 = getelementptr inbounds nuw i8, ptr %487, i64 64
  %525 = load i64, ptr %524, align 8, !tbaa !41
  %526 = mul i64 %525, %501
  %527 = getelementptr inbounds i8, ptr %523, i64 %526
  %528 = load i64, ptr %527, align 4
  %529 = load ptr, ptr @__bucle.src.5.clone, align 8
  store i64 1, ptr %40, align 8
  %530 = getelementptr inbounds nuw i8, ptr %529, i64 88
  %531 = load ptr, ptr %530, align 8, !tbaa !28
  %532 = call i64 %531(i64 noundef 0, ptr noundef nonnull %40, ptr noundef null) #29
  %533 = getelementptr inbounds nuw i8, ptr %529, i64 48
  %534 = load i64, ptr %533, align 8, !tbaa !29
  %535 = icmp eq i64 %534, 0
  br i1 %535, label %.loopexit.i133, label %536

536:                                              ; preds = %buchar_assoc_value_addr.exit132
  %537 = add i64 %534, -1
  %538 = getelementptr inbounds nuw i8, ptr %529, i64 16
  %539 = getelementptr inbounds nuw i8, ptr %529, i64 8
  %540 = getelementptr inbounds nuw i8, ptr %529, i64 56
  br label %541

541:                                              ; preds = %560, %536
  %542 = phi i64 [ %532, %536 ], [ %561, %560 ]
  %543 = and i64 %542, %537
  %544 = load ptr, ptr %529, align 8, !tbaa !30
  %545 = getelementptr inbounds i8, ptr %544, i64 %543
  %546 = load i8, ptr %545, align 1, !tbaa !31
  switch i8 %546, label %560 [
    i8 0, label %.loopexit.i133
    i8 1, label %547
  ]

547:                                              ; preds = %541
  %548 = load ptr, ptr %539, align 8, !tbaa !32
  %549 = getelementptr inbounds i64, ptr %548, i64 %543
  %550 = load i64, ptr %549, align 8, !tbaa !33
  %551 = icmp eq i64 %550, %532
  br i1 %551, label %552, label %560

552:                                              ; preds = %547
  %553 = load ptr, ptr %538, align 8, !tbaa !34
  %554 = load i64, ptr %540, align 8, !tbaa !35
  %555 = mul i64 %554, %543
  %556 = getelementptr inbounds i8, ptr %553, i64 %555
  %557 = load ptr, ptr %530, align 8, !tbaa !28
  %558 = call i64 %557(i64 noundef 1, ptr noundef %556, ptr noundef nonnull %40) #29
  %559 = icmp eq i64 %558, 0
  br i1 %559, label %560, label %562

560:                                              ; preds = %552, %547, %541
  %561 = add nuw i64 %543, 1
  br label %541, !llvm.loop !36

562:                                              ; preds = %552
  %563 = icmp slt i64 %543, 0
  br i1 %563, label %.loopexit.i133, label %do_release.i.i

.loopexit.i133:                                   ; preds = %541, %562, %buchar_assoc_value_addr.exit132
  call fastcc void @assoc_missing_error()
  unreachable

do_release.i.i:                                   ; preds = %562
  %564 = getelementptr inbounds nuw i8, ptr %529, i64 24
  %565 = load ptr, ptr %564, align 8, !tbaa !40
  %566 = getelementptr inbounds nuw i8, ptr %529, i64 64
  %567 = load i64, ptr %566, align 8, !tbaa !41
  %568 = mul i64 %567, %543
  %569 = getelementptr inbounds i8, ptr %565, i64 %568
  %570 = load i64, ptr %569, align 4
  %571 = load ptr, ptr @__bucle.src.5.grown, align 8
  %572 = getelementptr inbounds nuw i8, ptr %571, i64 32
  %573 = load i64, ptr %572, align 8, !tbaa !22
  %574 = load ptr, ptr @__bucle.src.5.clone, align 8
  %575 = getelementptr inbounds nuw i8, ptr %574, i64 32
  %576 = load i64, ptr %575, align 8, !tbaa !22
  %577 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.131, i64 noundef %528) #29
  %putchar.i136 = call i32 @putchar(i32 32)
  %578 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.131, i64 noundef %570) #29
  %putchar.i137 = call i32 @putchar(i32 32)
  %579 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.131, i64 noundef %573) #29
  %putchar.i138 = call i32 @putchar(i32 32)
  %580 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.131, i64 noundef %576) #29
  %putchar.i139 = call i32 @putchar(i32 10)
  %581 = call ptr @buchar_string_from_literal(ptr nonnull @.str.lit.350, i64 1)
  %582 = call ptr @buchar_string_from_literal(ptr nonnull @.str.lit.358, i64 1)
  %583 = call ptr @buchar_assoc_new(i64 8, i64 8, ptr nonnull @buchar_elem_witness_string, ptr null, ptr nonnull @__set_key_witness_string)
  store ptr %581, ptr %41, align 8
  store i64 7, ptr %42, align 8
  call void @buchar_assoc_insert(ptr nonnull %583, ptr nonnull %41, ptr nonnull %42)
  store ptr %582, ptr %43, align 8
  store i64 8, ptr %44, align 8
  call void @buchar_assoc_insert(ptr nonnull %583, ptr nonnull %43, ptr nonnull %44)
  store ptr %583, ptr @__bucle.src.7.literal, align 8
  %hdr.i.i = getelementptr i8, ptr %582, i64 -16
  %rc.i.i = load i64, ptr %hdr.i.i, align 4
  %rc1.i.i = add i64 %rc.i.i, -1
  store i64 %rc1.i.i, ptr %hdr.i.i, align 4
  %584 = icmp eq i64 %rc1.i.i, 0
  br i1 %584, label %do_free.i.i, label %do_release.i.i140

do_free.i.i:                                      ; preds = %do_release.i.i
  %tidp.i.i = getelementptr i8, ptr %582, i64 -8
  %tid.i.i = load i32, ptr %tidp.i.i, align 4
  %585 = add i32 %tid.i.i, -1
  %586 = icmp ult i32 %585, 63
  br i1 %586, label %lookup_desc.i.i, label %skip_dtor.i.i

lookup_desc.i.i:                                  ; preds = %do_free.i.i
  %idx.i.i = zext nneg i32 %tid.i.i to i64
  %slot.i.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i
  %desc.i.i = load ptr, ptr %slot.i.i, align 8
  %587 = icmp eq ptr %desc.i.i, null
  br i1 %587, label %skip_dtor.i.i, label %read_dtor.i.i

read_dtor.i.i:                                    ; preds = %lookup_desc.i.i
  %dtorp.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i, i64 16
  %dtor.i.i = load ptr, ptr %dtorp.i.i, align 8
  %588 = icmp eq ptr %dtor.i.i, null
  br i1 %588, label %skip_dtor.i.i, label %call_dtor.i.i

call_dtor.i.i:                                    ; preds = %read_dtor.i.i
  call void %dtor.i.i(ptr nonnull %582)
  br label %skip_dtor.i.i

skip_dtor.i.i:                                    ; preds = %call_dtor.i.i, %read_dtor.i.i, %lookup_desc.i.i, %do_free.i.i
  call void @free(ptr %hdr.i.i)
  br label %do_release.i.i140

do_release.i.i140:                                ; preds = %skip_dtor.i.i, %do_release.i.i
  %hdr.i.i141 = getelementptr i8, ptr %581, i64 -16
  %rc.i.i142 = load i64, ptr %hdr.i.i141, align 4
  %rc1.i.i143 = add i64 %rc.i.i142, -1
  store i64 %rc1.i.i143, ptr %hdr.i.i141, align 4
  %589 = icmp eq i64 %rc1.i.i143, 0
  br i1 %589, label %do_free.i.i144, label %do_release.i.i157

do_free.i.i144:                                   ; preds = %do_release.i.i140
  %tidp.i.i145 = getelementptr i8, ptr %581, i64 -8
  %tid.i.i146 = load i32, ptr %tidp.i.i145, align 4
  %590 = add i32 %tid.i.i146, -1
  %591 = icmp ult i32 %590, 63
  br i1 %591, label %lookup_desc.i.i148, label %skip_dtor.i.i147

lookup_desc.i.i148:                               ; preds = %do_free.i.i144
  %idx.i.i149 = zext nneg i32 %tid.i.i146 to i64
  %slot.i.i150 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i149
  %desc.i.i151 = load ptr, ptr %slot.i.i150, align 8
  %592 = icmp eq ptr %desc.i.i151, null
  br i1 %592, label %skip_dtor.i.i147, label %read_dtor.i.i152

read_dtor.i.i152:                                 ; preds = %lookup_desc.i.i148
  %dtorp.i.i153 = getelementptr inbounds nuw i8, ptr %desc.i.i151, i64 16
  %dtor.i.i154 = load ptr, ptr %dtorp.i.i153, align 8
  %593 = icmp eq ptr %dtor.i.i154, null
  br i1 %593, label %skip_dtor.i.i147, label %call_dtor.i.i155

call_dtor.i.i155:                                 ; preds = %read_dtor.i.i152
  call void %dtor.i.i154(ptr nonnull %581)
  br label %skip_dtor.i.i147

skip_dtor.i.i147:                                 ; preds = %call_dtor.i.i155, %read_dtor.i.i152, %lookup_desc.i.i148, %do_free.i.i144
  call void @free(ptr %hdr.i.i141)
  br label %do_release.i.i157

do_release.i.i157:                                ; preds = %skip_dtor.i.i147, %do_release.i.i140
  %594 = call ptr @buchar_string_from_literal(ptr nonnull @.str.lit.367, i64 1)
  %595 = call ptr @buchar_string_from_literal(ptr nonnull @.str.lit.375, i64 1)
  %596 = call ptr @buchar_assoc_new(i64 8, i64 8, ptr nonnull @buchar_elem_witness_string, ptr null, ptr nonnull @__set_key_witness_string)
  store ptr %594, ptr %45, align 8
  store i64 3, ptr %46, align 8
  call void @buchar_assoc_insert(ptr nonnull %596, ptr nonnull %45, ptr nonnull %46)
  store ptr %595, ptr %47, align 8
  store i64 4, ptr %48, align 8
  call void @buchar_assoc_insert(ptr nonnull %596, ptr nonnull %47, ptr nonnull %48)
  store ptr %596, ptr @__bucle.src.8.explicit, align 8
  %hdr.i.i158 = getelementptr i8, ptr %595, i64 -16
  %rc.i.i159 = load i64, ptr %hdr.i.i158, align 4
  %rc1.i.i160 = add i64 %rc.i.i159, -1
  store i64 %rc1.i.i160, ptr %hdr.i.i158, align 4
  %597 = icmp eq i64 %rc1.i.i160, 0
  br i1 %597, label %do_free.i.i161, label %do_release.i.i174

do_free.i.i161:                                   ; preds = %do_release.i.i157
  %tidp.i.i162 = getelementptr i8, ptr %595, i64 -8
  %tid.i.i163 = load i32, ptr %tidp.i.i162, align 4
  %598 = add i32 %tid.i.i163, -1
  %599 = icmp ult i32 %598, 63
  br i1 %599, label %lookup_desc.i.i165, label %skip_dtor.i.i164

lookup_desc.i.i165:                               ; preds = %do_free.i.i161
  %idx.i.i166 = zext nneg i32 %tid.i.i163 to i64
  %slot.i.i167 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i166
  %desc.i.i168 = load ptr, ptr %slot.i.i167, align 8
  %600 = icmp eq ptr %desc.i.i168, null
  br i1 %600, label %skip_dtor.i.i164, label %read_dtor.i.i169

read_dtor.i.i169:                                 ; preds = %lookup_desc.i.i165
  %dtorp.i.i170 = getelementptr inbounds nuw i8, ptr %desc.i.i168, i64 16
  %dtor.i.i171 = load ptr, ptr %dtorp.i.i170, align 8
  %601 = icmp eq ptr %dtor.i.i171, null
  br i1 %601, label %skip_dtor.i.i164, label %call_dtor.i.i172

call_dtor.i.i172:                                 ; preds = %read_dtor.i.i169
  call void %dtor.i.i171(ptr nonnull %595)
  br label %skip_dtor.i.i164

skip_dtor.i.i164:                                 ; preds = %call_dtor.i.i172, %read_dtor.i.i169, %lookup_desc.i.i165, %do_free.i.i161
  call void @free(ptr %hdr.i.i158)
  br label %do_release.i.i174

do_release.i.i174:                                ; preds = %skip_dtor.i.i164, %do_release.i.i157
  %hdr.i.i175 = getelementptr i8, ptr %594, i64 -16
  %rc.i.i176 = load i64, ptr %hdr.i.i175, align 4
  %rc1.i.i177 = add i64 %rc.i.i176, -1
  store i64 %rc1.i.i177, ptr %hdr.i.i175, align 4
  %602 = icmp eq i64 %rc1.i.i177, 0
  br i1 %602, label %do_free.i.i178, label %__arc_elem_witness_tuple_string_int.exit190

do_free.i.i178:                                   ; preds = %do_release.i.i174
  %tidp.i.i179 = getelementptr i8, ptr %594, i64 -8
  %tid.i.i180 = load i32, ptr %tidp.i.i179, align 4
  %603 = add i32 %tid.i.i180, -1
  %604 = icmp ult i32 %603, 63
  br i1 %604, label %lookup_desc.i.i182, label %skip_dtor.i.i181

lookup_desc.i.i182:                               ; preds = %do_free.i.i178
  %idx.i.i183 = zext nneg i32 %tid.i.i180 to i64
  %slot.i.i184 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i183
  %desc.i.i185 = load ptr, ptr %slot.i.i184, align 8
  %605 = icmp eq ptr %desc.i.i185, null
  br i1 %605, label %skip_dtor.i.i181, label %read_dtor.i.i186

read_dtor.i.i186:                                 ; preds = %lookup_desc.i.i182
  %dtorp.i.i187 = getelementptr inbounds nuw i8, ptr %desc.i.i185, i64 16
  %dtor.i.i188 = load ptr, ptr %dtorp.i.i187, align 8
  %606 = icmp eq ptr %dtor.i.i188, null
  br i1 %606, label %skip_dtor.i.i181, label %call_dtor.i.i189

call_dtor.i.i189:                                 ; preds = %read_dtor.i.i186
  call void %dtor.i.i188(ptr nonnull %594)
  br label %skip_dtor.i.i181

skip_dtor.i.i181:                                 ; preds = %call_dtor.i.i189, %read_dtor.i.i186, %lookup_desc.i.i182, %do_free.i.i178
  call void @free(ptr %hdr.i.i175)
  br label %__arc_elem_witness_tuple_string_int.exit190

__arc_elem_witness_tuple_string_int.exit190:      ; preds = %do_release.i.i174, %skip_dtor.i.i181
  %607 = call ptr @buchar_string_from_literal(ptr nonnull @.str.lit.350, i64 1)
  %608 = load ptr, ptr @__bucle.src.7.literal, align 8
  store ptr %607, ptr %49, align 8
  %609 = getelementptr inbounds nuw i8, ptr %608, i64 88
  %610 = load ptr, ptr %609, align 8, !tbaa !28
  %611 = call i64 %610(i64 noundef 0, ptr noundef nonnull %49, ptr noundef null) #29
  %612 = getelementptr inbounds nuw i8, ptr %608, i64 48
  %613 = load i64, ptr %612, align 8, !tbaa !29
  %614 = icmp eq i64 %613, 0
  br i1 %614, label %.loopexit.i191, label %615

615:                                              ; preds = %__arc_elem_witness_tuple_string_int.exit190
  %616 = add i64 %613, -1
  %617 = getelementptr inbounds nuw i8, ptr %608, i64 16
  %618 = getelementptr inbounds nuw i8, ptr %608, i64 8
  %619 = getelementptr inbounds nuw i8, ptr %608, i64 56
  br label %620

620:                                              ; preds = %639, %615
  %621 = phi i64 [ %611, %615 ], [ %640, %639 ]
  %622 = and i64 %621, %616
  %623 = load ptr, ptr %608, align 8, !tbaa !30
  %624 = getelementptr inbounds i8, ptr %623, i64 %622
  %625 = load i8, ptr %624, align 1, !tbaa !31
  switch i8 %625, label %639 [
    i8 0, label %.loopexit.i191
    i8 1, label %626
  ]

626:                                              ; preds = %620
  %627 = load ptr, ptr %618, align 8, !tbaa !32
  %628 = getelementptr inbounds i64, ptr %627, i64 %622
  %629 = load i64, ptr %628, align 8, !tbaa !33
  %630 = icmp eq i64 %629, %611
  br i1 %630, label %631, label %639

631:                                              ; preds = %626
  %632 = load ptr, ptr %617, align 8, !tbaa !34
  %633 = load i64, ptr %619, align 8, !tbaa !35
  %634 = mul i64 %633, %622
  %635 = getelementptr inbounds i8, ptr %632, i64 %634
  %636 = load ptr, ptr %609, align 8, !tbaa !28
  %637 = call i64 %636(i64 noundef 1, ptr noundef %635, ptr noundef nonnull %49) #29
  %638 = icmp eq i64 %637, 0
  br i1 %638, label %639, label %641

639:                                              ; preds = %631, %626, %620
  %640 = add nuw i64 %622, 1
  br label %620, !llvm.loop !36

641:                                              ; preds = %631
  %642 = icmp slt i64 %622, 0
  br i1 %642, label %.loopexit.i191, label %buchar_assoc_value_addr.exit193

.loopexit.i191:                                   ; preds = %620, %641, %__arc_elem_witness_tuple_string_int.exit190
  call fastcc void @assoc_missing_error()
  unreachable

buchar_assoc_value_addr.exit193:                  ; preds = %641
  %643 = getelementptr inbounds nuw i8, ptr %608, i64 24
  %644 = load ptr, ptr %643, align 8, !tbaa !40
  %645 = getelementptr inbounds nuw i8, ptr %608, i64 64
  %646 = load i64, ptr %645, align 8, !tbaa !41
  %647 = mul i64 %646, %622
  %648 = getelementptr inbounds i8, ptr %644, i64 %647
  %649 = load i64, ptr %648, align 4
  %650 = call ptr @buchar_string_from_literal(ptr nonnull @.str.lit.358, i64 1)
  %651 = load ptr, ptr @__bucle.src.7.literal, align 8
  store ptr %650, ptr %50, align 8
  %652 = getelementptr inbounds nuw i8, ptr %651, i64 88
  %653 = load ptr, ptr %652, align 8, !tbaa !28
  %654 = call i64 %653(i64 noundef 0, ptr noundef nonnull %50, ptr noundef null) #29
  %655 = getelementptr inbounds nuw i8, ptr %651, i64 48
  %656 = load i64, ptr %655, align 8, !tbaa !29
  %657 = icmp eq i64 %656, 0
  br i1 %657, label %.loopexit.i194, label %658

658:                                              ; preds = %buchar_assoc_value_addr.exit193
  %659 = add i64 %656, -1
  %660 = getelementptr inbounds nuw i8, ptr %651, i64 16
  %661 = getelementptr inbounds nuw i8, ptr %651, i64 8
  %662 = getelementptr inbounds nuw i8, ptr %651, i64 56
  br label %663

663:                                              ; preds = %682, %658
  %664 = phi i64 [ %654, %658 ], [ %683, %682 ]
  %665 = and i64 %664, %659
  %666 = load ptr, ptr %651, align 8, !tbaa !30
  %667 = getelementptr inbounds i8, ptr %666, i64 %665
  %668 = load i8, ptr %667, align 1, !tbaa !31
  switch i8 %668, label %682 [
    i8 0, label %.loopexit.i194
    i8 1, label %669
  ]

669:                                              ; preds = %663
  %670 = load ptr, ptr %661, align 8, !tbaa !32
  %671 = getelementptr inbounds i64, ptr %670, i64 %665
  %672 = load i64, ptr %671, align 8, !tbaa !33
  %673 = icmp eq i64 %672, %654
  br i1 %673, label %674, label %682

674:                                              ; preds = %669
  %675 = load ptr, ptr %660, align 8, !tbaa !34
  %676 = load i64, ptr %662, align 8, !tbaa !35
  %677 = mul i64 %676, %665
  %678 = getelementptr inbounds i8, ptr %675, i64 %677
  %679 = load ptr, ptr %652, align 8, !tbaa !28
  %680 = call i64 %679(i64 noundef 1, ptr noundef %678, ptr noundef nonnull %50) #29
  %681 = icmp eq i64 %680, 0
  br i1 %681, label %682, label %684

682:                                              ; preds = %674, %669, %663
  %683 = add nuw i64 %665, 1
  br label %663, !llvm.loop !36

684:                                              ; preds = %674
  %685 = icmp slt i64 %665, 0
  br i1 %685, label %.loopexit.i194, label %buchar_assoc_value_addr.exit196

.loopexit.i194:                                   ; preds = %663, %684, %buchar_assoc_value_addr.exit193
  call fastcc void @assoc_missing_error()
  unreachable

buchar_assoc_value_addr.exit196:                  ; preds = %684
  %686 = getelementptr inbounds nuw i8, ptr %651, i64 24
  %687 = load ptr, ptr %686, align 8, !tbaa !40
  %688 = getelementptr inbounds nuw i8, ptr %651, i64 64
  %689 = load i64, ptr %688, align 8, !tbaa !41
  %690 = mul i64 %689, %665
  %691 = getelementptr inbounds i8, ptr %687, i64 %690
  %692 = load i64, ptr %691, align 4
  %693 = add i64 %692, %649
  %694 = call ptr @buchar_string_from_literal(ptr nonnull @.str.lit.367, i64 1)
  %695 = load ptr, ptr @__bucle.src.8.explicit, align 8
  store ptr %694, ptr %51, align 8
  %696 = getelementptr inbounds nuw i8, ptr %695, i64 88
  %697 = load ptr, ptr %696, align 8, !tbaa !28
  %698 = call i64 %697(i64 noundef 0, ptr noundef nonnull %51, ptr noundef null) #29
  %699 = getelementptr inbounds nuw i8, ptr %695, i64 48
  %700 = load i64, ptr %699, align 8, !tbaa !29
  %701 = icmp eq i64 %700, 0
  br i1 %701, label %.loopexit.i197, label %702

702:                                              ; preds = %buchar_assoc_value_addr.exit196
  %703 = add i64 %700, -1
  %704 = getelementptr inbounds nuw i8, ptr %695, i64 16
  %705 = getelementptr inbounds nuw i8, ptr %695, i64 8
  %706 = getelementptr inbounds nuw i8, ptr %695, i64 56
  br label %707

707:                                              ; preds = %726, %702
  %708 = phi i64 [ %698, %702 ], [ %727, %726 ]
  %709 = and i64 %708, %703
  %710 = load ptr, ptr %695, align 8, !tbaa !30
  %711 = getelementptr inbounds i8, ptr %710, i64 %709
  %712 = load i8, ptr %711, align 1, !tbaa !31
  switch i8 %712, label %726 [
    i8 0, label %.loopexit.i197
    i8 1, label %713
  ]

713:                                              ; preds = %707
  %714 = load ptr, ptr %705, align 8, !tbaa !32
  %715 = getelementptr inbounds i64, ptr %714, i64 %709
  %716 = load i64, ptr %715, align 8, !tbaa !33
  %717 = icmp eq i64 %716, %698
  br i1 %717, label %718, label %726

718:                                              ; preds = %713
  %719 = load ptr, ptr %704, align 8, !tbaa !34
  %720 = load i64, ptr %706, align 8, !tbaa !35
  %721 = mul i64 %720, %709
  %722 = getelementptr inbounds i8, ptr %719, i64 %721
  %723 = load ptr, ptr %696, align 8, !tbaa !28
  %724 = call i64 %723(i64 noundef 1, ptr noundef %722, ptr noundef nonnull %51) #29
  %725 = icmp eq i64 %724, 0
  br i1 %725, label %726, label %728

726:                                              ; preds = %718, %713, %707
  %727 = add nuw i64 %709, 1
  br label %707, !llvm.loop !36

728:                                              ; preds = %718
  %729 = icmp slt i64 %709, 0
  br i1 %729, label %.loopexit.i197, label %buchar_assoc_value_addr.exit199

.loopexit.i197:                                   ; preds = %707, %728, %buchar_assoc_value_addr.exit196
  call fastcc void @assoc_missing_error()
  unreachable

buchar_assoc_value_addr.exit199:                  ; preds = %728
  %730 = getelementptr inbounds nuw i8, ptr %695, i64 24
  %731 = load ptr, ptr %730, align 8, !tbaa !40
  %732 = getelementptr inbounds nuw i8, ptr %695, i64 64
  %733 = load i64, ptr %732, align 8, !tbaa !41
  %734 = mul i64 %733, %709
  %735 = getelementptr inbounds i8, ptr %731, i64 %734
  %736 = load i64, ptr %735, align 4
  %737 = call ptr @buchar_string_from_literal(ptr nonnull @.str.lit.375, i64 1)
  %738 = load ptr, ptr @__bucle.src.8.explicit, align 8
  store ptr %737, ptr %52, align 8
  %739 = getelementptr inbounds nuw i8, ptr %738, i64 88
  %740 = load ptr, ptr %739, align 8, !tbaa !28
  %741 = call i64 %740(i64 noundef 0, ptr noundef nonnull %52, ptr noundef null) #29
  %742 = getelementptr inbounds nuw i8, ptr %738, i64 48
  %743 = load i64, ptr %742, align 8, !tbaa !29
  %744 = icmp eq i64 %743, 0
  br i1 %744, label %.loopexit.i200, label %745

745:                                              ; preds = %buchar_assoc_value_addr.exit199
  %746 = add i64 %743, -1
  %747 = getelementptr inbounds nuw i8, ptr %738, i64 16
  %748 = getelementptr inbounds nuw i8, ptr %738, i64 8
  %749 = getelementptr inbounds nuw i8, ptr %738, i64 56
  br label %750

750:                                              ; preds = %769, %745
  %751 = phi i64 [ %741, %745 ], [ %770, %769 ]
  %752 = and i64 %751, %746
  %753 = load ptr, ptr %738, align 8, !tbaa !30
  %754 = getelementptr inbounds i8, ptr %753, i64 %752
  %755 = load i8, ptr %754, align 1, !tbaa !31
  switch i8 %755, label %769 [
    i8 0, label %.loopexit.i200
    i8 1, label %756
  ]

756:                                              ; preds = %750
  %757 = load ptr, ptr %748, align 8, !tbaa !32
  %758 = getelementptr inbounds i64, ptr %757, i64 %752
  %759 = load i64, ptr %758, align 8, !tbaa !33
  %760 = icmp eq i64 %759, %741
  br i1 %760, label %761, label %769

761:                                              ; preds = %756
  %762 = load ptr, ptr %747, align 8, !tbaa !34
  %763 = load i64, ptr %749, align 8, !tbaa !35
  %764 = mul i64 %763, %752
  %765 = getelementptr inbounds i8, ptr %762, i64 %764
  %766 = load ptr, ptr %739, align 8, !tbaa !28
  %767 = call i64 %766(i64 noundef 1, ptr noundef %765, ptr noundef nonnull %52) #29
  %768 = icmp eq i64 %767, 0
  br i1 %768, label %769, label %771

769:                                              ; preds = %761, %756, %750
  %770 = add nuw i64 %752, 1
  br label %750, !llvm.loop !36

771:                                              ; preds = %761
  %772 = icmp slt i64 %752, 0
  br i1 %772, label %.loopexit.i200, label %buchar_assoc_value_addr.exit202

.loopexit.i200:                                   ; preds = %750, %771, %buchar_assoc_value_addr.exit199
  call fastcc void @assoc_missing_error()
  unreachable

buchar_assoc_value_addr.exit202:                  ; preds = %771
  %773 = getelementptr inbounds nuw i8, ptr %738, i64 24
  %774 = load ptr, ptr %773, align 8, !tbaa !40
  %775 = getelementptr inbounds nuw i8, ptr %738, i64 64
  %776 = load i64, ptr %775, align 8, !tbaa !41
  %777 = mul i64 %776, %752
  %778 = getelementptr inbounds i8, ptr %774, i64 %777
  %779 = load i64, ptr %778, align 4
  %780 = add i64 %779, %736
  %781 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.131, i64 noundef %693) #29
  %putchar.i203 = call i32 @putchar(i32 32)
  %782 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.131, i64 noundef %780) #29
  %putchar.i204 = call i32 @putchar(i32 10)
  %hdr.i206 = getelementptr i8, ptr %737, i64 -16
  %rc.i207 = load i64, ptr %hdr.i206, align 4
  %rc1.i208 = add i64 %rc.i207, -1
  store i64 %rc1.i208, ptr %hdr.i206, align 4
  %783 = icmp eq i64 %rc1.i208, 0
  br i1 %783, label %do_free.i209, label %bucle_arc_release.exit221

do_free.i209:                                     ; preds = %buchar_assoc_value_addr.exit202
  %tidp.i210 = getelementptr i8, ptr %737, i64 -8
  %tid.i211 = load i32, ptr %tidp.i210, align 4
  %784 = add i32 %tid.i211, -1
  %785 = icmp ult i32 %784, 63
  br i1 %785, label %lookup_desc.i213, label %skip_dtor.i212

lookup_desc.i213:                                 ; preds = %do_free.i209
  %idx.i214 = zext nneg i32 %tid.i211 to i64
  %slot.i215 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i214
  %desc.i216 = load ptr, ptr %slot.i215, align 8
  %786 = icmp eq ptr %desc.i216, null
  br i1 %786, label %skip_dtor.i212, label %read_dtor.i217

read_dtor.i217:                                   ; preds = %lookup_desc.i213
  %dtorp.i218 = getelementptr inbounds nuw i8, ptr %desc.i216, i64 16
  %dtor.i219 = load ptr, ptr %dtorp.i218, align 8
  %787 = icmp eq ptr %dtor.i219, null
  br i1 %787, label %skip_dtor.i212, label %call_dtor.i220

call_dtor.i220:                                   ; preds = %read_dtor.i217
  call void %dtor.i219(ptr nonnull %737)
  br label %skip_dtor.i212

skip_dtor.i212:                                   ; preds = %call_dtor.i220, %read_dtor.i217, %lookup_desc.i213, %do_free.i209
  call void @free(ptr %hdr.i206)
  br label %bucle_arc_release.exit221

bucle_arc_release.exit221:                        ; preds = %buchar_assoc_value_addr.exit202, %skip_dtor.i212
  %hdr.i223 = getelementptr i8, ptr %694, i64 -16
  %rc.i224 = load i64, ptr %hdr.i223, align 4
  %rc1.i225 = add i64 %rc.i224, -1
  store i64 %rc1.i225, ptr %hdr.i223, align 4
  %788 = icmp eq i64 %rc1.i225, 0
  br i1 %788, label %do_free.i226, label %bucle_arc_release.exit238

do_free.i226:                                     ; preds = %bucle_arc_release.exit221
  %tidp.i227 = getelementptr i8, ptr %694, i64 -8
  %tid.i228 = load i32, ptr %tidp.i227, align 4
  %789 = add i32 %tid.i228, -1
  %790 = icmp ult i32 %789, 63
  br i1 %790, label %lookup_desc.i230, label %skip_dtor.i229

lookup_desc.i230:                                 ; preds = %do_free.i226
  %idx.i231 = zext nneg i32 %tid.i228 to i64
  %slot.i232 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i231
  %desc.i233 = load ptr, ptr %slot.i232, align 8
  %791 = icmp eq ptr %desc.i233, null
  br i1 %791, label %skip_dtor.i229, label %read_dtor.i234

read_dtor.i234:                                   ; preds = %lookup_desc.i230
  %dtorp.i235 = getelementptr inbounds nuw i8, ptr %desc.i233, i64 16
  %dtor.i236 = load ptr, ptr %dtorp.i235, align 8
  %792 = icmp eq ptr %dtor.i236, null
  br i1 %792, label %skip_dtor.i229, label %call_dtor.i237

call_dtor.i237:                                   ; preds = %read_dtor.i234
  call void %dtor.i236(ptr nonnull %694)
  br label %skip_dtor.i229

skip_dtor.i229:                                   ; preds = %call_dtor.i237, %read_dtor.i234, %lookup_desc.i230, %do_free.i226
  call void @free(ptr %hdr.i223)
  br label %bucle_arc_release.exit238

bucle_arc_release.exit238:                        ; preds = %bucle_arc_release.exit221, %skip_dtor.i229
  %hdr.i240 = getelementptr i8, ptr %650, i64 -16
  %rc.i241 = load i64, ptr %hdr.i240, align 4
  %rc1.i242 = add i64 %rc.i241, -1
  store i64 %rc1.i242, ptr %hdr.i240, align 4
  %793 = icmp eq i64 %rc1.i242, 0
  br i1 %793, label %do_free.i243, label %bucle_arc_release.exit255

do_free.i243:                                     ; preds = %bucle_arc_release.exit238
  %tidp.i244 = getelementptr i8, ptr %650, i64 -8
  %tid.i245 = load i32, ptr %tidp.i244, align 4
  %794 = add i32 %tid.i245, -1
  %795 = icmp ult i32 %794, 63
  br i1 %795, label %lookup_desc.i247, label %skip_dtor.i246

lookup_desc.i247:                                 ; preds = %do_free.i243
  %idx.i248 = zext nneg i32 %tid.i245 to i64
  %slot.i249 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i248
  %desc.i250 = load ptr, ptr %slot.i249, align 8
  %796 = icmp eq ptr %desc.i250, null
  br i1 %796, label %skip_dtor.i246, label %read_dtor.i251

read_dtor.i251:                                   ; preds = %lookup_desc.i247
  %dtorp.i252 = getelementptr inbounds nuw i8, ptr %desc.i250, i64 16
  %dtor.i253 = load ptr, ptr %dtorp.i252, align 8
  %797 = icmp eq ptr %dtor.i253, null
  br i1 %797, label %skip_dtor.i246, label %call_dtor.i254

call_dtor.i254:                                   ; preds = %read_dtor.i251
  call void %dtor.i253(ptr nonnull %650)
  br label %skip_dtor.i246

skip_dtor.i246:                                   ; preds = %call_dtor.i254, %read_dtor.i251, %lookup_desc.i247, %do_free.i243
  call void @free(ptr %hdr.i240)
  br label %bucle_arc_release.exit255

bucle_arc_release.exit255:                        ; preds = %bucle_arc_release.exit238, %skip_dtor.i246
  %hdr.i257 = getelementptr i8, ptr %607, i64 -16
  %rc.i258 = load i64, ptr %hdr.i257, align 4
  %rc1.i259 = add i64 %rc.i258, -1
  store i64 %rc1.i259, ptr %hdr.i257, align 4
  %798 = icmp eq i64 %rc1.i259, 0
  br i1 %798, label %do_free.i260, label %bucle_arc_release.exit272

do_free.i260:                                     ; preds = %bucle_arc_release.exit255
  %tidp.i261 = getelementptr i8, ptr %607, i64 -8
  %tid.i262 = load i32, ptr %tidp.i261, align 4
  %799 = add i32 %tid.i262, -1
  %800 = icmp ult i32 %799, 63
  br i1 %800, label %lookup_desc.i264, label %skip_dtor.i263

lookup_desc.i264:                                 ; preds = %do_free.i260
  %idx.i265 = zext nneg i32 %tid.i262 to i64
  %slot.i266 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i265
  %desc.i267 = load ptr, ptr %slot.i266, align 8
  %801 = icmp eq ptr %desc.i267, null
  br i1 %801, label %skip_dtor.i263, label %read_dtor.i268

read_dtor.i268:                                   ; preds = %lookup_desc.i264
  %dtorp.i269 = getelementptr inbounds nuw i8, ptr %desc.i267, i64 16
  %dtor.i270 = load ptr, ptr %dtorp.i269, align 8
  %802 = icmp eq ptr %dtor.i270, null
  br i1 %802, label %skip_dtor.i263, label %call_dtor.i271

call_dtor.i271:                                   ; preds = %read_dtor.i268
  call void %dtor.i270(ptr nonnull %607)
  br label %skip_dtor.i263

skip_dtor.i263:                                   ; preds = %call_dtor.i271, %read_dtor.i268, %lookup_desc.i264, %do_free.i260
  call void @free(ptr %hdr.i257)
  br label %bucle_arc_release.exit272

bucle_arc_release.exit272:                        ; preds = %bucle_arc_release.exit255, %skip_dtor.i263
  %803 = load ptr, ptr @__bucle.src.7.literal, align 8
  %804 = getelementptr inbounds nuw i8, ptr %803, i64 48
  %805 = load i64, ptr %804, align 8, !tbaa !29
  %806 = icmp sgt i64 %805, 0
  br i1 %806, label %807, label %buchar_assoc_clear.exit

807:                                              ; preds = %bucle_arc_release.exit272
  %808 = getelementptr inbounds nuw i8, ptr %803, i64 72
  %809 = getelementptr inbounds nuw i8, ptr %803, i64 16
  %810 = getelementptr inbounds nuw i8, ptr %803, i64 56
  %811 = getelementptr inbounds nuw i8, ptr %803, i64 80
  %812 = getelementptr inbounds nuw i8, ptr %803, i64 24
  %813 = getelementptr inbounds nuw i8, ptr %803, i64 64
  br label %816

814:                                              ; preds = %835
  %815 = icmp sgt i64 %836, 0
  br i1 %815, label %839, label %buchar_assoc_clear.exit

816:                                              ; preds = %835, %807
  %817 = phi i64 [ %805, %807 ], [ %836, %835 ]
  %818 = phi i64 [ 0, %807 ], [ %837, %835 ]
  %819 = load ptr, ptr %803, align 8, !tbaa !30
  %820 = getelementptr inbounds nuw i8, ptr %819, i64 %818
  %821 = load i8, ptr %820, align 1, !tbaa !31
  %822 = icmp eq i8 %821, 1
  br i1 %822, label %823, label %835

823:                                              ; preds = %816
  %824 = load ptr, ptr %808, align 8, !tbaa !45
  %.not.i.i = icmp eq ptr %824, null
  br i1 %.not.i.i, label %buchar_arc_elem_release.exit.i, label %do.i.i

do.i.i:                                           ; preds = %823
  %825 = load ptr, ptr %809, align 8, !tbaa !34
  %826 = load i64, ptr %810, align 8, !tbaa !35
  %827 = mul i64 %826, %818
  %828 = getelementptr inbounds i8, ptr %825, i64 %827
  call void %824(i64 2, ptr %828) #29
  br label %buchar_arc_elem_release.exit.i

buchar_arc_elem_release.exit.i:                   ; preds = %do.i.i, %823
  %829 = load ptr, ptr %811, align 8, !tbaa !46
  %.not.i3.i = icmp eq ptr %829, null
  br i1 %.not.i3.i, label %buchar_arc_elem_release.exit5.i, label %do.i4.i

do.i4.i:                                          ; preds = %buchar_arc_elem_release.exit.i
  %830 = load ptr, ptr %812, align 8, !tbaa !40
  %831 = load i64, ptr %813, align 8, !tbaa !41
  %832 = mul i64 %831, %818
  %833 = getelementptr inbounds i8, ptr %830, i64 %832
  call void %829(i64 2, ptr %833) #29
  br label %buchar_arc_elem_release.exit5.i

buchar_arc_elem_release.exit5.i:                  ; preds = %do.i4.i, %buchar_arc_elem_release.exit.i
  %834 = load i64, ptr %804, align 8, !tbaa !29
  br label %835

835:                                              ; preds = %buchar_arc_elem_release.exit5.i, %816
  %836 = phi i64 [ %817, %816 ], [ %834, %buchar_arc_elem_release.exit5.i ]
  %837 = add nuw nsw i64 %818, 1
  %838 = icmp slt i64 %837, %836
  br i1 %838, label %816, label %814, !llvm.loop !47

839:                                              ; preds = %814
  %840 = load ptr, ptr %803, align 8, !tbaa !30
  call void @llvm.memset.p0.i64(ptr align 1 %840, i8 0, i64 %836, i1 false)
  %841 = getelementptr inbounds nuw i8, ptr %803, i64 8
  %842 = load ptr, ptr %841, align 8, !tbaa !32
  %843 = load i64, ptr %804, align 8, !tbaa !29
  %844 = shl i64 %843, 3
  call void @llvm.memset.p0.i64(ptr align 1 %842, i8 0, i64 %844, i1 false)
  br label %buchar_assoc_clear.exit

buchar_assoc_clear.exit:                          ; preds = %bucle_arc_release.exit272, %814, %839
  %845 = getelementptr inbounds nuw i8, ptr %803, i64 32
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %845, i8 0, i64 16, i1 false)
  %846 = load ptr, ptr @__bucle.src.7.literal, align 8
  %847 = getelementptr inbounds nuw i8, ptr %846, i64 32
  %848 = load i64, ptr %847, align 8, !tbaa !22
  %849 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.131, i64 noundef %848) #29
  %putchar.i273 = call i32 @putchar(i32 10)
  %850 = load ptr, ptr @__bucle.src.6.values, align 8
  %851 = icmp eq ptr %850, null
  br i1 %851, label %bucle_arc_release.exit290, label %do_release.i274

do_release.i274:                                  ; preds = %buchar_assoc_clear.exit
  %hdr.i275 = getelementptr i8, ptr %850, i64 -16
  %rc.i276 = load i64, ptr %hdr.i275, align 4
  %rc1.i277 = add i64 %rc.i276, -1
  store i64 %rc1.i277, ptr %hdr.i275, align 4
  %852 = icmp eq i64 %rc1.i277, 0
  br i1 %852, label %do_free.i278, label %bucle_arc_release.exit290

do_free.i278:                                     ; preds = %do_release.i274
  %tidp.i279 = getelementptr i8, ptr %850, i64 -8
  %tid.i280 = load i32, ptr %tidp.i279, align 4
  %853 = add i32 %tid.i280, -1
  %854 = icmp ult i32 %853, 63
  br i1 %854, label %lookup_desc.i282, label %skip_dtor.i281

lookup_desc.i282:                                 ; preds = %do_free.i278
  %idx.i283 = zext nneg i32 %tid.i280 to i64
  %slot.i284 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i283
  %desc.i285 = load ptr, ptr %slot.i284, align 8
  %855 = icmp eq ptr %desc.i285, null
  br i1 %855, label %skip_dtor.i281, label %read_dtor.i286

read_dtor.i286:                                   ; preds = %lookup_desc.i282
  %dtorp.i287 = getelementptr inbounds nuw i8, ptr %desc.i285, i64 16
  %dtor.i288 = load ptr, ptr %dtorp.i287, align 8
  %856 = icmp eq ptr %dtor.i288, null
  br i1 %856, label %skip_dtor.i281, label %call_dtor.i289

call_dtor.i289:                                   ; preds = %read_dtor.i286
  call void %dtor.i288(ptr nonnull %850)
  br label %skip_dtor.i281

skip_dtor.i281:                                   ; preds = %call_dtor.i289, %read_dtor.i286, %lookup_desc.i282, %do_free.i278
  call void @free(ptr %hdr.i275)
  br label %bucle_arc_release.exit290

bucle_arc_release.exit290:                        ; preds = %buchar_assoc_clear.exit, %do_release.i274, %skip_dtor.i281
  %857 = load ptr, ptr @__bucle.src.5.grown, align 8
  %858 = icmp eq ptr %857, null
  br i1 %858, label %bucle_arc_release.exit307, label %do_release.i291

do_release.i291:                                  ; preds = %bucle_arc_release.exit290
  %hdr.i292 = getelementptr i8, ptr %857, i64 -16
  %rc.i293 = load i64, ptr %hdr.i292, align 4
  %rc1.i294 = add i64 %rc.i293, -1
  store i64 %rc1.i294, ptr %hdr.i292, align 4
  %859 = icmp eq i64 %rc1.i294, 0
  br i1 %859, label %do_free.i295, label %bucle_arc_release.exit307

do_free.i295:                                     ; preds = %do_release.i291
  %tidp.i296 = getelementptr i8, ptr %857, i64 -8
  %tid.i297 = load i32, ptr %tidp.i296, align 4
  %860 = add i32 %tid.i297, -1
  %861 = icmp ult i32 %860, 63
  br i1 %861, label %lookup_desc.i299, label %skip_dtor.i298

lookup_desc.i299:                                 ; preds = %do_free.i295
  %idx.i300 = zext nneg i32 %tid.i297 to i64
  %slot.i301 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i300
  %desc.i302 = load ptr, ptr %slot.i301, align 8
  %862 = icmp eq ptr %desc.i302, null
  br i1 %862, label %skip_dtor.i298, label %read_dtor.i303

read_dtor.i303:                                   ; preds = %lookup_desc.i299
  %dtorp.i304 = getelementptr inbounds nuw i8, ptr %desc.i302, i64 16
  %dtor.i305 = load ptr, ptr %dtorp.i304, align 8
  %863 = icmp eq ptr %dtor.i305, null
  br i1 %863, label %skip_dtor.i298, label %call_dtor.i306

call_dtor.i306:                                   ; preds = %read_dtor.i303
  call void %dtor.i305(ptr nonnull %857)
  br label %skip_dtor.i298

skip_dtor.i298:                                   ; preds = %call_dtor.i306, %read_dtor.i303, %lookup_desc.i299, %do_free.i295
  call void @free(ptr %hdr.i292)
  br label %bucle_arc_release.exit307

bucle_arc_release.exit307:                        ; preds = %bucle_arc_release.exit290, %do_release.i291, %skip_dtor.i298
  %864 = load ptr, ptr @__bucle.src.5.clone, align 8
  %865 = icmp eq ptr %864, null
  br i1 %865, label %bucle_arc_release.exit324, label %do_release.i308

do_release.i308:                                  ; preds = %bucle_arc_release.exit307
  %hdr.i309 = getelementptr i8, ptr %864, i64 -16
  %rc.i310 = load i64, ptr %hdr.i309, align 4
  %rc1.i311 = add i64 %rc.i310, -1
  store i64 %rc1.i311, ptr %hdr.i309, align 4
  %866 = icmp eq i64 %rc1.i311, 0
  br i1 %866, label %do_free.i312, label %bucle_arc_release.exit324

do_free.i312:                                     ; preds = %do_release.i308
  %tidp.i313 = getelementptr i8, ptr %864, i64 -8
  %tid.i314 = load i32, ptr %tidp.i313, align 4
  %867 = add i32 %tid.i314, -1
  %868 = icmp ult i32 %867, 63
  br i1 %868, label %lookup_desc.i316, label %skip_dtor.i315

lookup_desc.i316:                                 ; preds = %do_free.i312
  %idx.i317 = zext nneg i32 %tid.i314 to i64
  %slot.i318 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i317
  %desc.i319 = load ptr, ptr %slot.i318, align 8
  %869 = icmp eq ptr %desc.i319, null
  br i1 %869, label %skip_dtor.i315, label %read_dtor.i320

read_dtor.i320:                                   ; preds = %lookup_desc.i316
  %dtorp.i321 = getelementptr inbounds nuw i8, ptr %desc.i319, i64 16
  %dtor.i322 = load ptr, ptr %dtorp.i321, align 8
  %870 = icmp eq ptr %dtor.i322, null
  br i1 %870, label %skip_dtor.i315, label %call_dtor.i323

call_dtor.i323:                                   ; preds = %read_dtor.i320
  call void %dtor.i322(ptr nonnull %864)
  br label %skip_dtor.i315

skip_dtor.i315:                                   ; preds = %call_dtor.i323, %read_dtor.i320, %lookup_desc.i316, %do_free.i312
  call void @free(ptr %hdr.i309)
  br label %bucle_arc_release.exit324

bucle_arc_release.exit324:                        ; preds = %bucle_arc_release.exit307, %do_release.i308, %skip_dtor.i315
  %871 = load ptr, ptr @__bucle.src.7.literal, align 8
  %872 = icmp eq ptr %871, null
  br i1 %872, label %bucle_arc_release.exit341, label %do_release.i325

do_release.i325:                                  ; preds = %bucle_arc_release.exit324
  %hdr.i326 = getelementptr i8, ptr %871, i64 -16
  %rc.i327 = load i64, ptr %hdr.i326, align 4
  %rc1.i328 = add i64 %rc.i327, -1
  store i64 %rc1.i328, ptr %hdr.i326, align 4
  %873 = icmp eq i64 %rc1.i328, 0
  br i1 %873, label %do_free.i329, label %bucle_arc_release.exit341

do_free.i329:                                     ; preds = %do_release.i325
  %tidp.i330 = getelementptr i8, ptr %871, i64 -8
  %tid.i331 = load i32, ptr %tidp.i330, align 4
  %874 = add i32 %tid.i331, -1
  %875 = icmp ult i32 %874, 63
  br i1 %875, label %lookup_desc.i333, label %skip_dtor.i332

lookup_desc.i333:                                 ; preds = %do_free.i329
  %idx.i334 = zext nneg i32 %tid.i331 to i64
  %slot.i335 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i334
  %desc.i336 = load ptr, ptr %slot.i335, align 8
  %876 = icmp eq ptr %desc.i336, null
  br i1 %876, label %skip_dtor.i332, label %read_dtor.i337

read_dtor.i337:                                   ; preds = %lookup_desc.i333
  %dtorp.i338 = getelementptr inbounds nuw i8, ptr %desc.i336, i64 16
  %dtor.i339 = load ptr, ptr %dtorp.i338, align 8
  %877 = icmp eq ptr %dtor.i339, null
  br i1 %877, label %skip_dtor.i332, label %call_dtor.i340

call_dtor.i340:                                   ; preds = %read_dtor.i337
  call void %dtor.i339(ptr nonnull %871)
  br label %skip_dtor.i332

skip_dtor.i332:                                   ; preds = %call_dtor.i340, %read_dtor.i337, %lookup_desc.i333, %do_free.i329
  call void @free(ptr %hdr.i326)
  br label %bucle_arc_release.exit341

bucle_arc_release.exit341:                        ; preds = %bucle_arc_release.exit324, %do_release.i325, %skip_dtor.i332
  %878 = load ptr, ptr @__bucle.src.8.explicit, align 8
  %879 = icmp eq ptr %878, null
  br i1 %879, label %bucle_arc_release.exit358, label %do_release.i342

do_release.i342:                                  ; preds = %bucle_arc_release.exit341
  %hdr.i343 = getelementptr i8, ptr %878, i64 -16
  %rc.i344 = load i64, ptr %hdr.i343, align 4
  %rc1.i345 = add i64 %rc.i344, -1
  store i64 %rc1.i345, ptr %hdr.i343, align 4
  %880 = icmp eq i64 %rc1.i345, 0
  br i1 %880, label %do_free.i346, label %bucle_arc_release.exit358

do_free.i346:                                     ; preds = %do_release.i342
  %tidp.i347 = getelementptr i8, ptr %878, i64 -8
  %tid.i348 = load i32, ptr %tidp.i347, align 4
  %881 = add i32 %tid.i348, -1
  %882 = icmp ult i32 %881, 63
  br i1 %882, label %lookup_desc.i350, label %skip_dtor.i349

lookup_desc.i350:                                 ; preds = %do_free.i346
  %idx.i351 = zext nneg i32 %tid.i348 to i64
  %slot.i352 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i351
  %desc.i353 = load ptr, ptr %slot.i352, align 8
  %883 = icmp eq ptr %desc.i353, null
  br i1 %883, label %skip_dtor.i349, label %read_dtor.i354

read_dtor.i354:                                   ; preds = %lookup_desc.i350
  %dtorp.i355 = getelementptr inbounds nuw i8, ptr %desc.i353, i64 16
  %dtor.i356 = load ptr, ptr %dtorp.i355, align 8
  %884 = icmp eq ptr %dtor.i356, null
  br i1 %884, label %skip_dtor.i349, label %call_dtor.i357

call_dtor.i357:                                   ; preds = %read_dtor.i354
  call void %dtor.i356(ptr nonnull %878)
  br label %skip_dtor.i349

skip_dtor.i349:                                   ; preds = %call_dtor.i357, %read_dtor.i354, %lookup_desc.i350, %do_free.i346
  call void @free(ptr %hdr.i343)
  br label %bucle_arc_release.exit358

bucle_arc_release.exit358:                        ; preds = %bucle_arc_release.exit341, %do_release.i342, %skip_dtor.i349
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

; Function Attrs: nofree norecurse nounwind memory(read, inaccessiblemem: write, target_mem0: none, target_mem1: none) uwtable
define internal i64 @__set_key_witness_string(i64 %0, ptr readonly captures(none) %1, ptr readonly captures(none) %2) #3 {
entry:
  %3 = icmp eq i64 %0, 1
  %4 = load ptr, ptr %1, align 8
  br i1 %3, label %eq, label %hash

common.ret:                                       ; preds = %64, %eq, %buchar_string_hash.exit
  %common.ret.op = phi i64 [ %59, %buchar_string_hash.exit ], [ %71, %64 ], [ 0, %eq ]
  ret i64 %common.ret.op

hash:                                             ; preds = %entry
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 16
  %6 = load ptr, ptr %5, align 8, !tbaa !42
  %7 = load i64, ptr %4, align 8, !tbaa !49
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
  %18 = load i8, ptr %17, align 1, !tbaa !31
  %19 = zext i8 %18 to i64
  %20 = xor i64 %16, %19
  %21 = mul i64 %20, 1099511628211
  %22 = getelementptr inbounds nuw i8, ptr %17, i64 1
  %23 = load i8, ptr %22, align 1, !tbaa !31
  %24 = zext i8 %23 to i64
  %25 = xor i64 %21, %24
  %26 = mul i64 %25, 1099511628211
  %27 = getelementptr inbounds nuw i8, ptr %17, i64 2
  %28 = load i8, ptr %27, align 1, !tbaa !31
  %29 = zext i8 %28 to i64
  %30 = xor i64 %26, %29
  %31 = mul i64 %30, 1099511628211
  %32 = getelementptr inbounds nuw i8, ptr %17, i64 3
  %33 = load i8, ptr %32, align 1, !tbaa !31
  %34 = zext i8 %33 to i64
  %35 = xor i64 %31, %34
  %36 = mul i64 %35, 1099511628211
  %37 = add nuw nsw i64 %15, 4
  %38 = icmp eq i64 %37, %13
  br i1 %38, label %39, label %14, !llvm.loop !50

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
  %50 = load i8, ptr %49, align 1, !tbaa !31
  %51 = zext i8 %50 to i64
  %52 = xor i64 %47, %51
  %53 = mul i64 %52, 1099511628211
  %54 = add nuw nsw i64 %46, 1
  %55 = add nuw nsw i64 %48, 1
  %56 = icmp eq i64 %55, %10
  br i1 %56, label %buchar_string_hash.exit, label %45, !llvm.loop !51

buchar_string_hash.exit:                          ; preds = %45, %hash, %39
  %57 = phi i64 [ -3750763034362895579, %hash ], [ %36, %39 ], [ %53, %45 ]
  %58 = xor i64 %57, -3750763034362895579
  %59 = mul i64 %58, 1099511628211
  br label %common.ret

eq:                                               ; preds = %entry
  %60 = load ptr, ptr %2, align 8
  %61 = load i64, ptr %4, align 8, !tbaa !49
  %62 = load i64, ptr %60, align 8, !tbaa !49
  %63 = icmp eq i64 %61, %62
  br i1 %63, label %64, label %common.ret

64:                                               ; preds = %eq
  %65 = getelementptr inbounds nuw i8, ptr %4, i64 16
  %66 = load ptr, ptr %65, align 8, !tbaa !42
  %67 = getelementptr inbounds nuw i8, ptr %60, i64 16
  %68 = load ptr, ptr %67, align 8, !tbaa !42
  %69 = tail call i32 @memcmp(ptr noundef %66, ptr noundef %68, i64 noundef %61)
  %70 = icmp eq i32 %69, 0
  %71 = zext i1 %70 to i64
  br label %common.ret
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
  tail call void @free(ptr %hdr.i5)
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
  tail call void @free(ptr %hdr)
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
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.131, i64 noundef %0) #29
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_f64_noeol(double noundef %0) local_unnamed_addr #6 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.148, double noundef %0) #29
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_bool_noeol(i1 noundef zeroext %0) local_unnamed_addr #6 {
  %2 = select i1 %0, ptr @.str.3, ptr @.str.4
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.130, ptr noundef nonnull %2) #29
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
define internal void @buchar_string_arc_destructor(ptr noundef readonly captures(none) %0) #8 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !42
  tail call void @free(ptr noundef %3)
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
declare i64 @llvm.umax.i64(i64, i64) #12

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #13

; Function Attrs: nofree nounwind uwtable
define dso_local noundef nonnull ptr @buchar_string_from_literal(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #10 {
  %3 = load i32, ptr @kBucharStringTypeId, align 4, !tbaa !13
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
  store i32 %count.i4.pre.i, ptr @kBucharStringTypeId, align 4, !tbaa !13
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.42) #29
  unreachable

19:                                               ; preds = %bucle_arc_alloc.exit.i
  %20 = getelementptr i8, ptr %hdr.i.i, i64 24
  store i64 %1, ptr %20, align 8, !tbaa !53
  %21 = add i64 %1, 1
  %22 = icmp slt i64 %21, 0
  br i1 %22, label %23, label %24

23:                                               ; preds = %19
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.42, i64 noundef %21) #29
  unreachable

24:                                               ; preds = %19
  %25 = tail call i64 @llvm.umax.i64(i64 %21, i64 1)
  %26 = tail call ptr @malloc(i64 noundef %25) #30
  %27 = icmp eq ptr %26, null
  br i1 %27, label %28, label %buchar_string_alloc.exit

28:                                               ; preds = %24
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.42) #29
  unreachable

buchar_string_alloc.exit:                         ; preds = %24
  %29 = getelementptr i8, ptr %hdr.i.i, i64 32
  store ptr %26, ptr %29, align 8, !tbaa !42
  store i8 0, ptr %26, align 1, !tbaa !31
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %26, ptr align 1 %0, i64 %1, i1 false)
  %30 = getelementptr inbounds i8, ptr %26, i64 %1
  store i8 0, ptr %30, align 1, !tbaa !31
  store i64 %1, ptr %payload.i.i, align 8, !tbaa !49
  ret ptr %payload.i.i
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #14

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i64 0, 2) i64 @buchar_string_eq(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #15 {
  %3 = load i64, ptr %0, align 8, !tbaa !49
  %4 = load i64, ptr %1, align 8, !tbaa !49
  %5 = icmp eq i64 %3, %4
  br i1 %5, label %6, label %14

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %8 = load ptr, ptr %7, align 8, !tbaa !42
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %10 = load ptr, ptr %9, align 8, !tbaa !42
  %11 = tail call i32 @memcmp(ptr noundef %8, ptr noundef %10, i64 noundef %3)
  %12 = icmp eq i32 %11, 0
  %13 = zext i1 %12 to i64
  br label %14

14:                                               ; preds = %2, %6
  %15 = phi i64 [ %13, %6 ], [ 0, %2 ]
  ret i64 %15
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare dso_local i32 @memcmp(ptr noundef captures(none), ptr noundef captures(none), i64 noundef) local_unnamed_addr #16

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write)
declare void @llvm.assume(i1 noundef) #17

; Function Attrs: nofree norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i64 @buchar_string_hash(ptr noundef readonly captures(none) %0) local_unnamed_addr #18 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !42
  %4 = load i64, ptr %0, align 8, !tbaa !49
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
  %15 = load i8, ptr %14, align 1, !tbaa !31
  %16 = zext i8 %15 to i64
  %17 = xor i64 %13, %16
  %18 = mul i64 %17, 1099511628211
  %19 = getelementptr inbounds nuw i8, ptr %14, i64 1
  %20 = load i8, ptr %19, align 1, !tbaa !31
  %21 = zext i8 %20 to i64
  %22 = xor i64 %18, %21
  %23 = mul i64 %22, 1099511628211
  %24 = getelementptr inbounds nuw i8, ptr %14, i64 2
  %25 = load i8, ptr %24, align 1, !tbaa !31
  %26 = zext i8 %25 to i64
  %27 = xor i64 %23, %26
  %28 = mul i64 %27, 1099511628211
  %29 = getelementptr inbounds nuw i8, ptr %14, i64 3
  %30 = load i8, ptr %29, align 1, !tbaa !31
  %31 = zext i8 %30 to i64
  %32 = xor i64 %28, %31
  %33 = mul i64 %32, 1099511628211
  %34 = add nuw nsw i64 %12, 4
  %35 = icmp eq i64 %34, %10
  br i1 %35, label %36, label %11, !llvm.loop !50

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
  %47 = load i8, ptr %46, align 1, !tbaa !31
  %48 = zext i8 %47 to i64
  %49 = xor i64 %44, %48
  %50 = mul i64 %49, 1099511628211
  %51 = add nuw nsw i64 %43, 1
  %52 = add nuw nsw i64 %45, 1
  %53 = icmp eq i64 %52, %7
  br i1 %53, label %.loopexit, label %42, !llvm.loop !51

.loopexit:                                        ; preds = %42, %36, %1
  %54 = phi i64 [ -3750763034362895579, %1 ], [ %33, %36 ], [ %50, %42 ]
  ret i64 %54
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_string_noeol(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !42
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.130, ptr noundef %3) #29
  ret void
}

; Function Attrs: nounwind uwtable
define internal void @buchar_assoc_arc_destructor(ptr noundef readonly captures(none) %0) #19 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %3 = load i64, ptr %2, align 8, !tbaa !29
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
  %12 = load ptr, ptr %0, align 8, !tbaa !30
  tail call void @free(ptr noundef %12)
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %14 = load ptr, ptr %13, align 8, !tbaa !32
  tail call void @free(ptr noundef %14)
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %16 = load ptr, ptr %15, align 8, !tbaa !34
  tail call void @free(ptr noundef %16)
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %18 = load ptr, ptr %17, align 8, !tbaa !40
  tail call void @free(ptr noundef %18)
  ret void

19:                                               ; preds = %5, %38
  %20 = phi i64 [ %3, %5 ], [ %39, %38 ]
  %21 = phi i64 [ 0, %5 ], [ %40, %38 ]
  %22 = load ptr, ptr %0, align 8, !tbaa !30
  %23 = getelementptr inbounds nuw i8, ptr %22, i64 %21
  %24 = load i8, ptr %23, align 1, !tbaa !31
  %25 = icmp eq i8 %24, 1
  br i1 %25, label %26, label %38

26:                                               ; preds = %19
  %27 = load ptr, ptr %6, align 8, !tbaa !45
  %.not.i = icmp eq ptr %27, null
  br i1 %.not.i, label %buchar_arc_elem_release.exit, label %do.i

do.i:                                             ; preds = %26
  %28 = load ptr, ptr %7, align 8, !tbaa !34
  %29 = load i64, ptr %8, align 8, !tbaa !35
  %30 = mul i64 %29, %21
  %31 = getelementptr inbounds i8, ptr %28, i64 %30
  tail call void %27(i64 2, ptr %31) #29
  br label %buchar_arc_elem_release.exit

buchar_arc_elem_release.exit:                     ; preds = %26, %do.i
  %32 = load ptr, ptr %9, align 8, !tbaa !46
  %.not.i3 = icmp eq ptr %32, null
  br i1 %.not.i3, label %buchar_arc_elem_release.exit5, label %do.i4

do.i4:                                            ; preds = %buchar_arc_elem_release.exit
  %33 = load ptr, ptr %10, align 8, !tbaa !40
  %34 = load i64, ptr %11, align 8, !tbaa !41
  %35 = mul i64 %34, %21
  %36 = getelementptr inbounds i8, ptr %33, i64 %35
  tail call void %32(i64 2, ptr %36) #29
  br label %buchar_arc_elem_release.exit5

buchar_arc_elem_release.exit5:                    ; preds = %buchar_arc_elem_release.exit, %do.i4
  %37 = load i64, ptr %2, align 8, !tbaa !29
  br label %38

38:                                               ; preds = %19, %buchar_arc_elem_release.exit5
  %39 = phi i64 [ %20, %19 ], [ %37, %buchar_arc_elem_release.exit5 ]
  %40 = add nuw nsw i64 %21, 1
  %41 = icmp slt i64 %40, %39
  br i1 %41, label %19, label %.loopexit, !llvm.loop !54
}

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, argmem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias noundef ptr @bucle_arc_alloc_zeroed(i32 noundef %0, i64 noundef %1) local_unnamed_addr #20 {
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

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare { i64, i1 } @llvm.umul.with.overflow.i64(i64, i64) #12

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #21

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @calloc(i64 noundef, i64 noundef) local_unnamed_addr #22

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @bucle_arc_refcount(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #23 {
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

; Function Attrs: nofree nounwind uwtable
define dso_local nonnull ptr @buchar_assoc_new(i64 noundef %0, i64 noundef %1, ptr noundef %2, ptr noundef %3, ptr noundef %4) local_unnamed_addr #10 {
  %6 = load i32, ptr @kBucharAssocTypeId, align 4, !tbaa !13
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
  store i32 %count.i2.pre, ptr @kBucharAssocTypeId, align 4, !tbaa !13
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
  %hdr.i = tail call ptr @malloc(i64 %total.i)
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.12.85) #29
  unreachable

22:                                               ; preds = %bucle_arc_alloc.exit
  %23 = getelementptr i8, ptr %hdr.i, i64 72
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(56) %payload.i, i8 0, i64 56, i1 false)
  store i64 %0, ptr %23, align 8, !tbaa !35
  %24 = getelementptr i8, ptr %hdr.i, i64 80
  store i64 %1, ptr %24, align 8, !tbaa !41
  %25 = getelementptr i8, ptr %hdr.i, i64 88
  store ptr %2, ptr %25, align 8, !tbaa !45
  %26 = getelementptr i8, ptr %hdr.i, i64 96
  store ptr %3, ptr %26, align 8, !tbaa !46
  %27 = getelementptr i8, ptr %hdr.i, i64 104
  store ptr %4, ptr %27, align 8, !tbaa !28
  ret ptr %payload.i
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @buchar_assoc_len(ptr noundef readonly captures(none) %0) local_unnamed_addr #24 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %3 = load i64, ptr %2, align 8, !tbaa !22
  ret i64 %3
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @buchar_assoc_capacity(ptr noundef readonly captures(none) %0) local_unnamed_addr #24 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %3 = load i64, ptr %2, align 8, !tbaa !29
  ret i64 %3
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i64 -128, 128) i64 @buchar_assoc_slot_state(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #25 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %4 = load i64, ptr %3, align 8, !tbaa !29
  %5 = icmp ult i64 %1, %4
  br i1 %5, label %6, label %11

6:                                                ; preds = %2
  %7 = load ptr, ptr %0, align 8, !tbaa !30
  %8 = getelementptr inbounds i8, ptr %7, i64 %1
  %9 = load i8, ptr %8, align 1, !tbaa !31
  %10 = sext i8 %9 to i64
  br label %11

11:                                               ; preds = %2, %6
  %12 = phi i64 [ %10, %6 ], [ 0, %2 ]
  ret i64 %12
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local ptr @buchar_assoc_slot_key(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #24 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %4 = load ptr, ptr %3, align 8, !tbaa !34
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 56
  %6 = load i64, ptr %5, align 8, !tbaa !35
  %7 = mul i64 %6, %1
  %8 = getelementptr inbounds i8, ptr %4, i64 %7
  ret ptr %8
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local ptr @buchar_assoc_slot_value(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #24 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %4 = load ptr, ptr %3, align 8, !tbaa !40
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 64
  %6 = load i64, ptr %5, align 8, !tbaa !41
  %7 = mul i64 %6, %1
  %8 = getelementptr inbounds i8, ptr %4, i64 %7
  ret ptr %8
}

; Function Attrs: nounwind uwtable
define internal fastcc void @buchar_assoc_rehash(ptr noundef captures(none) %0, i64 noundef range(i64 0, -1) %1) unnamed_addr #26 {
  %3 = icmp slt i64 %1, 0
  br i1 %3, label %4, label %5

4:                                                ; preds = %2
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.13.86, i64 noundef %1) #29
  unreachable

5:                                                ; preds = %2
  %6 = tail call i64 @llvm.umax.i64(i64 %1, i64 1)
  %7 = tail call ptr @calloc(i64 noundef %6, i64 noundef 1) #31
  %8 = icmp eq ptr %7, null
  br i1 %8, label %9, label %10

9:                                                ; preds = %5
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.13.86) #29
  unreachable

10:                                               ; preds = %5
  %11 = icmp samesign ugt i64 %1, 2305843009213693951
  br i1 %11, label %12, label %13

12:                                               ; preds = %10
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.14.87, i64 noundef %1) #29
  unreachable

13:                                               ; preds = %10
  %14 = tail call ptr @calloc(i64 noundef %6, i64 noundef 8) #31
  %15 = icmp eq ptr %14, null
  br i1 %15, label %16, label %17

16:                                               ; preds = %13
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.14.87) #29
  unreachable

17:                                               ; preds = %13
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 56
  %19 = load i64, ptr %18, align 8, !tbaa !35
  %20 = icmp eq i64 %19, 0
  br i1 %20, label %25, label %21

21:                                               ; preds = %17
  %22 = tail call { i64, i1 } @llvm.umul.with.overflow.i64(i64 %19, i64 %1)
  %23 = extractvalue { i64, i1 } %22, 1
  br i1 %23, label %24, label %25

24:                                               ; preds = %21
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.15.88, i64 noundef %1) #29
  unreachable

25:                                               ; preds = %21, %17
  %26 = tail call i64 @llvm.umax.i64(i64 %19, i64 1)
  %27 = tail call ptr @calloc(i64 noundef %6, i64 noundef %26) #31
  %28 = icmp eq ptr %27, null
  br i1 %28, label %29, label %30

29:                                               ; preds = %25
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.15.88) #29
  unreachable

30:                                               ; preds = %25
  %31 = getelementptr inbounds nuw i8, ptr %0, i64 64
  %32 = load i64, ptr %31, align 8, !tbaa !41
  %33 = icmp eq i64 %32, 0
  br i1 %33, label %38, label %34

34:                                               ; preds = %30
  %35 = tail call { i64, i1 } @llvm.umul.with.overflow.i64(i64 %32, i64 %1)
  %36 = extractvalue { i64, i1 } %35, 1
  br i1 %36, label %37, label %38

37:                                               ; preds = %34
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.16.89, i64 noundef %1) #29
  unreachable

38:                                               ; preds = %34, %30
  %39 = tail call i64 @llvm.umax.i64(i64 %32, i64 1)
  %40 = tail call ptr @calloc(i64 noundef %6, i64 noundef %39) #31
  %41 = icmp eq ptr %40, null
  br i1 %41, label %42, label %43

42:                                               ; preds = %38
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.16.89) #29
  unreachable

43:                                               ; preds = %38
  %44 = add nsw i64 %1, -1
  %45 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %46 = load i64, ptr %45, align 8, !tbaa !29
  %47 = icmp sgt i64 %46, 0
  %48 = load ptr, ptr %0, align 8, !tbaa !30
  br i1 %47, label %49, label %.loopexit

49:                                               ; preds = %43
  %50 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %51 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %52 = getelementptr inbounds nuw i8, ptr %0, i64 24
  br label %62

.loopexit:                                        ; preds = %91, %43
  tail call void @free(ptr noundef %48)
  %53 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %54 = load ptr, ptr %53, align 8, !tbaa !32
  tail call void @free(ptr noundef %54)
  %55 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %56 = load ptr, ptr %55, align 8, !tbaa !34
  tail call void @free(ptr noundef %56)
  %57 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %58 = load ptr, ptr %57, align 8, !tbaa !40
  tail call void @free(ptr noundef %58)
  store ptr %7, ptr %0, align 8, !tbaa !30
  store ptr %14, ptr %53, align 8, !tbaa !32
  store ptr %27, ptr %55, align 8, !tbaa !34
  store ptr %40, ptr %57, align 8, !tbaa !40
  %59 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %60 = load i64, ptr %59, align 8, !tbaa !22
  %61 = getelementptr inbounds nuw i8, ptr %0, i64 40
  store i64 %60, ptr %61, align 8, !tbaa !55
  store i64 %1, ptr %45, align 8, !tbaa !29
  ret void

62:                                               ; preds = %49, %91
  %63 = phi i64 [ 0, %49 ], [ %92, %91 ]
  %64 = getelementptr inbounds nuw i8, ptr %48, i64 %63
  %65 = load i8, ptr %64, align 1, !tbaa !31
  %66 = icmp eq i8 %65, 1
  br i1 %66, label %67, label %91

67:                                               ; preds = %62
  %68 = load ptr, ptr %50, align 8, !tbaa !32
  %69 = getelementptr inbounds nuw i64, ptr %68, i64 %63
  %70 = load i64, ptr %69, align 8, !tbaa !33
  br label %71

71:                                               ; preds = %71, %67
  %72 = phi i64 [ %70, %67 ], [ %77, %71 ]
  %73 = and i64 %72, %44
  %74 = getelementptr inbounds i8, ptr %7, i64 %73
  %75 = load i8, ptr %74, align 1, !tbaa !31
  %76 = icmp eq i8 %75, 1
  %77 = add i64 %73, 1
  br i1 %76, label %71, label %78, !llvm.loop !56

78:                                               ; preds = %71
  %79 = getelementptr inbounds i8, ptr %7, i64 %73
  store i8 1, ptr %79, align 1, !tbaa !31
  %80 = getelementptr inbounds i64, ptr %14, i64 %73
  store i64 %70, ptr %80, align 8, !tbaa !33
  %81 = mul i64 %73, %19
  %82 = getelementptr inbounds i8, ptr %27, i64 %81
  %83 = load ptr, ptr %51, align 8, !tbaa !34
  %84 = mul i64 %63, %19
  %85 = getelementptr inbounds i8, ptr %83, i64 %84
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %82, ptr align 1 %85, i64 %19, i1 false)
  %86 = mul i64 %73, %32
  %87 = getelementptr inbounds i8, ptr %40, i64 %86
  %88 = load ptr, ptr %52, align 8, !tbaa !40
  %89 = mul i64 %63, %32
  %90 = getelementptr inbounds i8, ptr %88, i64 %89
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %87, ptr align 1 %90, i64 %32, i1 false)
  br label %91

91:                                               ; preds = %62, %78
  %92 = add nuw nsw i64 %63, 1
  %93 = icmp eq i64 %92, %46
  br i1 %93, label %.loopexit, label %62, !llvm.loop !57
}

; Function Attrs: nounwind uwtable
define dso_local void @buchar_assoc_insert(ptr noundef captures(none) %0, ptr noundef %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #19 {
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 88
  %5 = load ptr, ptr %4, align 8, !tbaa !28
  %6 = tail call i64 %5(i64 noundef 0, ptr noundef %1, ptr noundef null) #29
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %8 = load i64, ptr %7, align 8, !tbaa !29
  %9 = icmp eq i64 %8, 0
  br i1 %9, label %.loopexit, label %10

10:                                               ; preds = %3
  %11 = add i64 %8, -1
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 56
  br label %15

15:                                               ; preds = %34, %10
  %16 = phi i64 [ %6, %10 ], [ %35, %34 ]
  %17 = and i64 %16, %11
  %18 = load ptr, ptr %0, align 8, !tbaa !30
  %19 = getelementptr inbounds i8, ptr %18, i64 %17
  %20 = load i8, ptr %19, align 1, !tbaa !31
  switch i8 %20, label %34 [
    i8 0, label %.loopexit
    i8 1, label %21
  ]

21:                                               ; preds = %15
  %22 = load ptr, ptr %13, align 8, !tbaa !32
  %23 = getelementptr inbounds i64, ptr %22, i64 %17
  %24 = load i64, ptr %23, align 8, !tbaa !33
  %25 = icmp eq i64 %24, %6
  br i1 %25, label %26, label %34

26:                                               ; preds = %21
  %27 = load ptr, ptr %12, align 8, !tbaa !34
  %28 = load i64, ptr %14, align 8, !tbaa !35
  %29 = mul i64 %28, %17
  %30 = getelementptr inbounds i8, ptr %27, i64 %29
  %31 = load ptr, ptr %4, align 8, !tbaa !28
  %32 = tail call i64 %31(i64 noundef 1, ptr noundef %30, ptr noundef %1) #29
  %33 = icmp eq i64 %32, 0
  br i1 %33, label %34, label %36

34:                                               ; preds = %26, %21, %15
  %35 = add nuw i64 %17, 1
  br label %15, !llvm.loop !58

36:                                               ; preds = %26
  %37 = icmp sgt i64 %17, -1
  br i1 %37, label %38, label %.loopexit

38:                                               ; preds = %36
  tail call fastcc void @assoc_duplicate_error()
  unreachable

.loopexit:                                        ; preds = %15, %3, %36
  %39 = getelementptr inbounds nuw i8, ptr %0, i64 56
  %40 = load i64, ptr %39, align 8, !tbaa !35
  %41 = tail call i64 @llvm.umax.i64(i64 %40, i64 1)
  %42 = tail call ptr @calloc(i64 noundef 1, i64 noundef %41) #31
  %43 = icmp eq ptr %42, null
  br i1 %43, label %44, label %45

44:                                               ; preds = %.loopexit
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.17.90) #29
  unreachable

45:                                               ; preds = %.loopexit
  %46 = getelementptr inbounds nuw i8, ptr %0, i64 64
  %47 = load i64, ptr %46, align 8, !tbaa !41
  %48 = tail call i64 @llvm.umax.i64(i64 %47, i64 1)
  %49 = tail call ptr @calloc(i64 noundef 1, i64 noundef %48) #31
  %50 = icmp eq ptr %49, null
  br i1 %50, label %51, label %52

51:                                               ; preds = %45
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.18.91) #29
  unreachable

52:                                               ; preds = %45
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %42, ptr align 1 %1, i64 %40, i1 false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %49, ptr align 1 %2, i64 %47, i1 false)
  %53 = load i64, ptr %7, align 8, !tbaa !29
  %54 = icmp eq i64 %53, 0
  br i1 %54, label %62, label %55

55:                                               ; preds = %52
  %56 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %57 = load i64, ptr %56, align 8, !tbaa !55
  %58 = shl i64 %57, 2
  %59 = add i64 %58, 4
  %60 = mul i64 %53, 3
  %61 = icmp sgt i64 %59, %60
  br i1 %61, label %62, label %65

62:                                               ; preds = %55, %52
  %63 = shl i64 %53, 1
  %64 = select i1 %54, i64 8, i64 %63
  tail call fastcc void @buchar_assoc_rehash(ptr noundef nonnull %0, i64 noundef %64)
  %.pre = load i64, ptr %7, align 8, !tbaa !29
  br label %65

65:                                               ; preds = %62, %55
  %66 = phi i64 [ %.pre, %62 ], [ %53, %55 ]
  %67 = add i64 %66, -1
  %68 = load ptr, ptr %0, align 8, !tbaa !30
  %69 = and i64 %67, %6
  %70 = getelementptr inbounds i8, ptr %68, i64 %69
  %71 = load i8, ptr %70, align 1, !tbaa !31
  %72 = icmp eq i8 %71, 0
  br i1 %72, label %.loopexit.i, label %.preheader.i

.preheader.i:                                     ; preds = %65, %.preheader.i
  %73 = phi i8 [ %83, %.preheader.i ], [ %71, %65 ]
  %74 = phi i64 [ %81, %.preheader.i ], [ %69, %65 ]
  %75 = phi i64 [ %79, %.preheader.i ], [ -1, %65 ]
  %76 = icmp eq i8 %73, 2
  %77 = icmp eq i64 %75, -1
  %78 = select i1 %76, i1 %77, i1 false
  %79 = select i1 %78, i64 %74, i64 %75
  %80 = add i64 %74, 1
  %81 = and i64 %80, %67
  %82 = getelementptr inbounds i8, ptr %68, i64 %81
  %83 = load i8, ptr %82, align 1, !tbaa !31
  %84 = icmp eq i8 %83, 0
  br i1 %84, label %.loopexit.i, label %.preheader.i, !llvm.loop !59

.loopexit.i:                                      ; preds = %.preheader.i, %65
  %85 = phi i64 [ -1, %65 ], [ %79, %.preheader.i ]
  %86 = phi i64 [ %69, %65 ], [ %81, %.preheader.i ]
  %87 = icmp eq i64 %85, -1
  %88 = select i1 %87, i64 %86, i64 %85
  %89 = getelementptr inbounds i8, ptr %68, i64 %88
  store i8 1, ptr %89, align 1, !tbaa !31
  %90 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %91 = load ptr, ptr %90, align 8, !tbaa !32
  %92 = getelementptr inbounds i64, ptr %91, i64 %88
  store i64 %6, ptr %92, align 8, !tbaa !33
  %93 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %94 = load ptr, ptr %93, align 8, !tbaa !34
  %95 = load i64, ptr %39, align 8, !tbaa !35
  %96 = mul i64 %95, %88
  %97 = getelementptr inbounds i8, ptr %94, i64 %96
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %97, ptr nonnull readonly align 1 %42, i64 %95, i1 false)
  %98 = getelementptr inbounds nuw i8, ptr %0, i64 72
  %99 = load ptr, ptr %98, align 8, !tbaa !45
  %.not.i.i = icmp eq ptr %99, null
  br i1 %.not.i.i, label %buchar_arc_elem_copyin.exit.i, label %do.i.i

do.i.i:                                           ; preds = %.loopexit.i
  %100 = load ptr, ptr %93, align 8, !tbaa !34
  %101 = load i64, ptr %39, align 8, !tbaa !35
  %102 = mul i64 %101, %88
  %103 = getelementptr inbounds i8, ptr %100, i64 %102
  tail call void %99(i64 0, ptr %103) #29
  br label %buchar_arc_elem_copyin.exit.i

buchar_arc_elem_copyin.exit.i:                    ; preds = %do.i.i, %.loopexit.i
  %104 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %105 = load ptr, ptr %104, align 8, !tbaa !40
  %106 = load i64, ptr %46, align 8, !tbaa !41
  %107 = mul i64 %106, %88
  %108 = getelementptr inbounds i8, ptr %105, i64 %107
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %108, ptr nonnull readonly align 1 %49, i64 %106, i1 false)
  %109 = getelementptr inbounds nuw i8, ptr %0, i64 80
  %110 = load ptr, ptr %109, align 8, !tbaa !46
  %.not.i1.i = icmp eq ptr %110, null
  br i1 %.not.i1.i, label %buchar_arc_elem_copyin.exit3.i, label %do.i2.i

do.i2.i:                                          ; preds = %buchar_arc_elem_copyin.exit.i
  %111 = load ptr, ptr %104, align 8, !tbaa !40
  %112 = load i64, ptr %46, align 8, !tbaa !41
  %113 = mul i64 %112, %88
  %114 = getelementptr inbounds i8, ptr %111, i64 %113
  tail call void %110(i64 0, ptr %114) #29
  br label %buchar_arc_elem_copyin.exit3.i

buchar_arc_elem_copyin.exit3.i:                   ; preds = %do.i2.i, %buchar_arc_elem_copyin.exit.i
  %115 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %116 = load i64, ptr %115, align 8, !tbaa !22
  %117 = add i64 %116, 1
  store i64 %117, ptr %115, align 8, !tbaa !22
  br i1 %87, label %118, label %assoc_insert_absent.exit

118:                                              ; preds = %buchar_arc_elem_copyin.exit3.i
  %119 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %120 = load i64, ptr %119, align 8, !tbaa !55
  %121 = add i64 %120, 1
  store i64 %121, ptr %119, align 8, !tbaa !55
  br label %assoc_insert_absent.exit

assoc_insert_absent.exit:                         ; preds = %buchar_arc_elem_copyin.exit3.i, %118
  tail call void @free(ptr noundef nonnull %42)
  tail call void @free(ptr noundef nonnull %49)
  ret void
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define internal fastcc void @assoc_duplicate_error() unnamed_addr #27 {
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #32
  unreachable
}

; Function Attrs: nounwind uwtable
define dso_local range(i64 0, 2) i64 @buchar_assoc_put(ptr noundef captures(none) %0, ptr noundef %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #19 {
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 88
  %5 = load ptr, ptr %4, align 8, !tbaa !28
  %6 = tail call i64 %5(i64 noundef 0, ptr noundef %1, ptr noundef null) #29
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %8 = load i64, ptr %7, align 8, !tbaa !29
  %9 = icmp eq i64 %8, 0
  br i1 %9, label %.loopexit, label %10

10:                                               ; preds = %3
  %11 = add i64 %8, -1
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 56
  br label %15

15:                                               ; preds = %34, %10
  %16 = phi i64 [ %6, %10 ], [ %35, %34 ]
  %17 = and i64 %16, %11
  %18 = load ptr, ptr %0, align 8, !tbaa !30
  %19 = getelementptr inbounds i8, ptr %18, i64 %17
  %20 = load i8, ptr %19, align 1, !tbaa !31
  switch i8 %20, label %34 [
    i8 0, label %.loopexit
    i8 1, label %21
  ]

21:                                               ; preds = %15
  %22 = load ptr, ptr %13, align 8, !tbaa !32
  %23 = getelementptr inbounds i64, ptr %22, i64 %17
  %24 = load i64, ptr %23, align 8, !tbaa !33
  %25 = icmp eq i64 %24, %6
  br i1 %25, label %26, label %34

26:                                               ; preds = %21
  %27 = load ptr, ptr %12, align 8, !tbaa !34
  %28 = load i64, ptr %14, align 8, !tbaa !35
  %29 = mul i64 %28, %17
  %30 = getelementptr inbounds i8, ptr %27, i64 %29
  %31 = load ptr, ptr %4, align 8, !tbaa !28
  %32 = tail call i64 %31(i64 noundef 1, ptr noundef %30, ptr noundef %1) #29
  %33 = icmp eq i64 %32, 0
  br i1 %33, label %34, label %36

34:                                               ; preds = %26, %21, %15
  %35 = add nuw i64 %17, 1
  br label %15, !llvm.loop !60

36:                                               ; preds = %26
  %37 = icmp sgt i64 %17, -1
  br i1 %37, label %38, label %.loopexit

38:                                               ; preds = %36
  %39 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %40 = load ptr, ptr %39, align 8, !tbaa !40
  %41 = getelementptr inbounds nuw i8, ptr %0, i64 64
  %42 = load i64, ptr %41, align 8, !tbaa !41
  %43 = tail call i64 @llvm.umax.i64(i64 %42, i64 1)
  %44 = tail call ptr @calloc(i64 noundef 1, i64 noundef %43) #31
  %45 = icmp eq ptr %44, null
  br i1 %45, label %46, label %47

46:                                               ; preds = %38
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.19.92) #29
  unreachable

47:                                               ; preds = %38
  %48 = mul i64 %42, %17
  %49 = getelementptr inbounds i8, ptr %40, i64 %48
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %44, ptr align 1 %2, i64 %42, i1 false)
  %50 = getelementptr inbounds nuw i8, ptr %0, i64 80
  %51 = load ptr, ptr %50, align 8, !tbaa !46
  %.not.i = icmp eq ptr %51, null
  br i1 %.not.i, label %buchar_arc_elem_release.exit, label %buchar_arc_elem_copyin.exit

buchar_arc_elem_copyin.exit:                      ; preds = %47
  tail call void %51(i64 0, ptr nonnull %44) #29
  %.pr = load ptr, ptr %50, align 8, !tbaa !46
  %.not.i6 = icmp eq ptr %.pr, null
  br i1 %.not.i6, label %buchar_arc_elem_release.exit, label %do.i7

do.i7:                                            ; preds = %buchar_arc_elem_copyin.exit
  tail call void %.pr(i64 2, ptr %49) #29
  br label %buchar_arc_elem_release.exit

buchar_arc_elem_release.exit:                     ; preds = %47, %buchar_arc_elem_copyin.exit, %do.i7
  %52 = load i64, ptr %41, align 8, !tbaa !41
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %49, ptr nonnull align 1 %44, i64 %52, i1 false)
  br label %136

.loopexit:                                        ; preds = %15, %3, %36
  %53 = getelementptr inbounds nuw i8, ptr %0, i64 56
  %54 = load i64, ptr %53, align 8, !tbaa !35
  %55 = tail call i64 @llvm.umax.i64(i64 %54, i64 1)
  %56 = tail call ptr @calloc(i64 noundef 1, i64 noundef %55) #31
  %57 = icmp eq ptr %56, null
  br i1 %57, label %58, label %59

58:                                               ; preds = %.loopexit
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.20.93) #29
  unreachable

59:                                               ; preds = %.loopexit
  %60 = getelementptr inbounds nuw i8, ptr %0, i64 64
  %61 = load i64, ptr %60, align 8, !tbaa !41
  %62 = tail call i64 @llvm.umax.i64(i64 %61, i64 1)
  %63 = tail call ptr @calloc(i64 noundef 1, i64 noundef %62) #31
  %64 = icmp eq ptr %63, null
  br i1 %64, label %65, label %66

65:                                               ; preds = %59
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.19.92) #29
  unreachable

66:                                               ; preds = %59
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %56, ptr align 1 %1, i64 %54, i1 false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %63, ptr align 1 %2, i64 %61, i1 false)
  %67 = load i64, ptr %7, align 8, !tbaa !29
  %68 = icmp eq i64 %67, 0
  br i1 %68, label %76, label %69

69:                                               ; preds = %66
  %70 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %71 = load i64, ptr %70, align 8, !tbaa !55
  %72 = shl i64 %71, 2
  %73 = add i64 %72, 4
  %74 = mul i64 %67, 3
  %75 = icmp sgt i64 %73, %74
  br i1 %75, label %76, label %79

76:                                               ; preds = %69, %66
  %77 = shl i64 %67, 1
  %78 = select i1 %68, i64 8, i64 %77
  tail call fastcc void @buchar_assoc_rehash(ptr noundef nonnull %0, i64 noundef %78)
  %.pre = load i64, ptr %7, align 8, !tbaa !29
  br label %79

79:                                               ; preds = %76, %69
  %80 = phi i64 [ %.pre, %76 ], [ %67, %69 ]
  %81 = add i64 %80, -1
  %82 = load ptr, ptr %0, align 8, !tbaa !30
  %83 = and i64 %81, %6
  %84 = getelementptr inbounds i8, ptr %82, i64 %83
  %85 = load i8, ptr %84, align 1, !tbaa !31
  %86 = icmp eq i8 %85, 0
  br i1 %86, label %.loopexit.i, label %.preheader.i

.preheader.i:                                     ; preds = %79, %.preheader.i
  %87 = phi i8 [ %97, %.preheader.i ], [ %85, %79 ]
  %88 = phi i64 [ %95, %.preheader.i ], [ %83, %79 ]
  %89 = phi i64 [ %93, %.preheader.i ], [ -1, %79 ]
  %90 = icmp eq i8 %87, 2
  %91 = icmp eq i64 %89, -1
  %92 = select i1 %90, i1 %91, i1 false
  %93 = select i1 %92, i64 %88, i64 %89
  %94 = add i64 %88, 1
  %95 = and i64 %94, %81
  %96 = getelementptr inbounds i8, ptr %82, i64 %95
  %97 = load i8, ptr %96, align 1, !tbaa !31
  %98 = icmp eq i8 %97, 0
  br i1 %98, label %.loopexit.i, label %.preheader.i, !llvm.loop !59

.loopexit.i:                                      ; preds = %.preheader.i, %79
  %99 = phi i64 [ -1, %79 ], [ %93, %.preheader.i ]
  %100 = phi i64 [ %83, %79 ], [ %95, %.preheader.i ]
  %101 = icmp eq i64 %99, -1
  %102 = select i1 %101, i64 %100, i64 %99
  %103 = getelementptr inbounds i8, ptr %82, i64 %102
  store i8 1, ptr %103, align 1, !tbaa !31
  %104 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %105 = load ptr, ptr %104, align 8, !tbaa !32
  %106 = getelementptr inbounds i64, ptr %105, i64 %102
  store i64 %6, ptr %106, align 8, !tbaa !33
  %107 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %108 = load ptr, ptr %107, align 8, !tbaa !34
  %109 = load i64, ptr %53, align 8, !tbaa !35
  %110 = mul i64 %109, %102
  %111 = getelementptr inbounds i8, ptr %108, i64 %110
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %111, ptr nonnull readonly align 1 %56, i64 %109, i1 false)
  %112 = getelementptr inbounds nuw i8, ptr %0, i64 72
  %113 = load ptr, ptr %112, align 8, !tbaa !45
  %.not.i.i = icmp eq ptr %113, null
  br i1 %.not.i.i, label %buchar_arc_elem_copyin.exit.i, label %do.i.i

do.i.i:                                           ; preds = %.loopexit.i
  %114 = load ptr, ptr %107, align 8, !tbaa !34
  %115 = load i64, ptr %53, align 8, !tbaa !35
  %116 = mul i64 %115, %102
  %117 = getelementptr inbounds i8, ptr %114, i64 %116
  tail call void %113(i64 0, ptr %117) #29
  br label %buchar_arc_elem_copyin.exit.i

buchar_arc_elem_copyin.exit.i:                    ; preds = %do.i.i, %.loopexit.i
  %118 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %119 = load ptr, ptr %118, align 8, !tbaa !40
  %120 = load i64, ptr %60, align 8, !tbaa !41
  %121 = mul i64 %120, %102
  %122 = getelementptr inbounds i8, ptr %119, i64 %121
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %122, ptr nonnull readonly align 1 %63, i64 %120, i1 false)
  %123 = getelementptr inbounds nuw i8, ptr %0, i64 80
  %124 = load ptr, ptr %123, align 8, !tbaa !46
  %.not.i1.i = icmp eq ptr %124, null
  br i1 %.not.i1.i, label %buchar_arc_elem_copyin.exit3.i, label %do.i2.i

do.i2.i:                                          ; preds = %buchar_arc_elem_copyin.exit.i
  %125 = load ptr, ptr %118, align 8, !tbaa !40
  %126 = load i64, ptr %60, align 8, !tbaa !41
  %127 = mul i64 %126, %102
  %128 = getelementptr inbounds i8, ptr %125, i64 %127
  tail call void %124(i64 0, ptr %128) #29
  br label %buchar_arc_elem_copyin.exit3.i

buchar_arc_elem_copyin.exit3.i:                   ; preds = %do.i2.i, %buchar_arc_elem_copyin.exit.i
  %129 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %130 = load i64, ptr %129, align 8, !tbaa !22
  %131 = add i64 %130, 1
  store i64 %131, ptr %129, align 8, !tbaa !22
  br i1 %101, label %132, label %assoc_insert_absent.exit

132:                                              ; preds = %buchar_arc_elem_copyin.exit3.i
  %133 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %134 = load i64, ptr %133, align 8, !tbaa !55
  %135 = add i64 %134, 1
  store i64 %135, ptr %133, align 8, !tbaa !55
  br label %assoc_insert_absent.exit

assoc_insert_absent.exit:                         ; preds = %buchar_arc_elem_copyin.exit3.i, %132
  tail call void @free(ptr noundef nonnull %56)
  br label %136

136:                                              ; preds = %assoc_insert_absent.exit, %buchar_arc_elem_release.exit
  %137 = phi ptr [ %63, %assoc_insert_absent.exit ], [ %44, %buchar_arc_elem_release.exit ]
  %138 = phi i64 [ 1, %assoc_insert_absent.exit ], [ 0, %buchar_arc_elem_release.exit ]
  tail call void @free(ptr noundef nonnull %137)
  ret i64 %138
}

; Function Attrs: nounwind uwtable
define dso_local range(i64 0, 2) i64 @buchar_assoc_contains(ptr noundef readonly captures(none) %0, ptr noundef %1) local_unnamed_addr #26 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 88
  %4 = load ptr, ptr %3, align 8, !tbaa !28
  %5 = tail call i64 %4(i64 noundef 0, ptr noundef %1, ptr noundef null) #29
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %7 = load i64, ptr %6, align 8, !tbaa !29
  %8 = icmp eq i64 %7, 0
  br i1 %8, label %39, label %9

9:                                                ; preds = %2
  %10 = add i64 %7, -1
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 56
  br label %14

14:                                               ; preds = %33, %9
  %15 = phi i64 [ %5, %9 ], [ %34, %33 ]
  %16 = and i64 %15, %10
  %17 = load ptr, ptr %0, align 8, !tbaa !30
  %18 = getelementptr inbounds i8, ptr %17, i64 %16
  %19 = load i8, ptr %18, align 1, !tbaa !31
  switch i8 %19, label %33 [
    i8 0, label %35
    i8 1, label %20
  ]

20:                                               ; preds = %14
  %21 = load ptr, ptr %12, align 8, !tbaa !32
  %22 = getelementptr inbounds i64, ptr %21, i64 %16
  %23 = load i64, ptr %22, align 8, !tbaa !33
  %24 = icmp eq i64 %23, %5
  br i1 %24, label %25, label %33

25:                                               ; preds = %20
  %26 = load ptr, ptr %11, align 8, !tbaa !34
  %27 = load i64, ptr %13, align 8, !tbaa !35
  %28 = mul i64 %27, %16
  %29 = getelementptr inbounds i8, ptr %26, i64 %28
  %30 = load ptr, ptr %3, align 8, !tbaa !28
  %31 = tail call i64 %30(i64 noundef 1, ptr noundef %29, ptr noundef %1) #29
  %32 = icmp eq i64 %31, 0
  br i1 %32, label %33, label %35

33:                                               ; preds = %25, %20, %14
  %34 = add nuw i64 %16, 1
  br label %14, !llvm.loop !44

35:                                               ; preds = %25, %14
  %36 = phi i64 [ -1, %14 ], [ %16, %25 ]
  %37 = icmp sgt i64 %36, -1
  %38 = zext i1 %37 to i64
  br label %39

39:                                               ; preds = %35, %2
  %40 = phi i64 [ 0, %2 ], [ %38, %35 ]
  ret i64 %40
}

; Function Attrs: nounwind uwtable
define dso_local void @buchar_assoc_remove(ptr noundef captures(none) %0, ptr noundef %1) local_unnamed_addr #19 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 88
  %4 = load ptr, ptr %3, align 8, !tbaa !28
  %5 = tail call i64 %4(i64 noundef 0, ptr noundef %1, ptr noundef null) #29
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %7 = load i64, ptr %6, align 8, !tbaa !29
  %8 = icmp eq i64 %7, 0
  br i1 %8, label %.loopexit, label %9

9:                                                ; preds = %2
  %10 = add i64 %7, -1
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 56
  br label %14

14:                                               ; preds = %33, %9
  %15 = phi i64 [ %5, %9 ], [ %34, %33 ]
  %16 = and i64 %15, %10
  %17 = load ptr, ptr %0, align 8, !tbaa !30
  %18 = getelementptr inbounds i8, ptr %17, i64 %16
  %19 = load i8, ptr %18, align 1, !tbaa !31
  switch i8 %19, label %33 [
    i8 0, label %.loopexit
    i8 1, label %20
  ]

20:                                               ; preds = %14
  %21 = load ptr, ptr %12, align 8, !tbaa !32
  %22 = getelementptr inbounds i64, ptr %21, i64 %16
  %23 = load i64, ptr %22, align 8, !tbaa !33
  %24 = icmp eq i64 %23, %5
  br i1 %24, label %25, label %33

25:                                               ; preds = %20
  %26 = load ptr, ptr %11, align 8, !tbaa !34
  %27 = load i64, ptr %13, align 8, !tbaa !35
  %28 = mul i64 %27, %16
  %29 = getelementptr inbounds i8, ptr %26, i64 %28
  %30 = load ptr, ptr %3, align 8, !tbaa !28
  %31 = tail call i64 %30(i64 noundef 1, ptr noundef %29, ptr noundef %1) #29
  %32 = icmp eq i64 %31, 0
  br i1 %32, label %33, label %35

33:                                               ; preds = %25, %20, %14
  %34 = add nuw i64 %16, 1
  br label %14, !llvm.loop !61

35:                                               ; preds = %25
  %36 = icmp slt i64 %16, 0
  br i1 %36, label %.loopexit, label %37

37:                                               ; preds = %35
  %38 = getelementptr inbounds nuw i8, ptr %0, i64 72
  %39 = load ptr, ptr %38, align 8, !tbaa !45
  %.not.i = icmp eq ptr %39, null
  br i1 %.not.i, label %buchar_arc_elem_release.exit, label %do.i

do.i:                                             ; preds = %37
  %40 = load ptr, ptr %11, align 8, !tbaa !34
  %41 = load i64, ptr %13, align 8, !tbaa !35
  %42 = mul i64 %41, %16
  %43 = getelementptr inbounds i8, ptr %40, i64 %42
  tail call void %39(i64 2, ptr %43) #29
  br label %buchar_arc_elem_release.exit

buchar_arc_elem_release.exit:                     ; preds = %37, %do.i
  %44 = getelementptr inbounds nuw i8, ptr %0, i64 80
  %45 = load ptr, ptr %44, align 8, !tbaa !46
  %.not.i2 = icmp eq ptr %45, null
  br i1 %.not.i2, label %buchar_arc_elem_release.exit4, label %do.i3

do.i3:                                            ; preds = %buchar_arc_elem_release.exit
  %46 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %47 = load ptr, ptr %46, align 8, !tbaa !40
  %48 = getelementptr inbounds nuw i8, ptr %0, i64 64
  %49 = load i64, ptr %48, align 8, !tbaa !41
  %50 = mul i64 %49, %16
  %51 = getelementptr inbounds i8, ptr %47, i64 %50
  tail call void %45(i64 2, ptr %51) #29
  br label %buchar_arc_elem_release.exit4

buchar_arc_elem_release.exit4:                    ; preds = %buchar_arc_elem_release.exit, %do.i3
  %52 = load ptr, ptr %0, align 8, !tbaa !30
  %53 = getelementptr inbounds nuw i8, ptr %52, i64 %16
  store i8 2, ptr %53, align 1, !tbaa !31
  %54 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %55 = load i64, ptr %54, align 8, !tbaa !22
  %56 = add i64 %55, -1
  store i64 %56, ptr %54, align 8, !tbaa !22
  br label %.loopexit

.loopexit:                                        ; preds = %14, %2, %35, %buchar_arc_elem_release.exit4
  ret void
}

; Function Attrs: nounwind uwtable
define dso_local ptr @buchar_assoc_value_addr(ptr noundef readonly captures(none) %0, ptr noundef %1) local_unnamed_addr #26 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 88
  %4 = load ptr, ptr %3, align 8, !tbaa !28
  %5 = tail call i64 %4(i64 noundef 0, ptr noundef %1, ptr noundef null) #29
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %7 = load i64, ptr %6, align 8, !tbaa !29
  %8 = icmp eq i64 %7, 0
  br i1 %8, label %.loopexit, label %9

9:                                                ; preds = %2
  %10 = add i64 %7, -1
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 56
  br label %14

14:                                               ; preds = %33, %9
  %15 = phi i64 [ %5, %9 ], [ %34, %33 ]
  %16 = and i64 %15, %10
  %17 = load ptr, ptr %0, align 8, !tbaa !30
  %18 = getelementptr inbounds i8, ptr %17, i64 %16
  %19 = load i8, ptr %18, align 1, !tbaa !31
  switch i8 %19, label %33 [
    i8 0, label %.loopexit
    i8 1, label %20
  ]

20:                                               ; preds = %14
  %21 = load ptr, ptr %12, align 8, !tbaa !32
  %22 = getelementptr inbounds i64, ptr %21, i64 %16
  %23 = load i64, ptr %22, align 8, !tbaa !33
  %24 = icmp eq i64 %23, %5
  br i1 %24, label %25, label %33

25:                                               ; preds = %20
  %26 = load ptr, ptr %11, align 8, !tbaa !34
  %27 = load i64, ptr %13, align 8, !tbaa !35
  %28 = mul i64 %27, %16
  %29 = getelementptr inbounds i8, ptr %26, i64 %28
  %30 = load ptr, ptr %3, align 8, !tbaa !28
  %31 = tail call i64 %30(i64 noundef 1, ptr noundef %29, ptr noundef %1) #29
  %32 = icmp eq i64 %31, 0
  br i1 %32, label %33, label %35

33:                                               ; preds = %25, %20, %14
  %34 = add nuw i64 %16, 1
  br label %14, !llvm.loop !36

35:                                               ; preds = %25
  %36 = icmp slt i64 %16, 0
  br i1 %36, label %.loopexit, label %37

.loopexit:                                        ; preds = %14, %2, %35
  tail call fastcc void @assoc_missing_error()
  unreachable

37:                                               ; preds = %35
  %38 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %39 = load ptr, ptr %38, align 8, !tbaa !40
  %40 = getelementptr inbounds nuw i8, ptr %0, i64 64
  %41 = load i64, ptr %40, align 8, !tbaa !41
  %42 = mul i64 %41, %16
  %43 = getelementptr inbounds i8, ptr %39, i64 %42
  ret ptr %43
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define internal fastcc void @assoc_missing_error() unnamed_addr #27 {
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.153)
  tail call void @exit(i32 noundef 1) #32
  unreachable
}

; Function Attrs: nounwind uwtable
define dso_local void @buchar_assoc_clear(ptr noundef captures(none) %0) local_unnamed_addr #19 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %3 = load i64, ptr %2, align 8, !tbaa !29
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
  %17 = load ptr, ptr %0, align 8, !tbaa !30
  %18 = getelementptr inbounds nuw i8, ptr %17, i64 %16
  %19 = load i8, ptr %18, align 1, !tbaa !31
  %20 = icmp eq i8 %19, 1
  br i1 %20, label %21, label %33

21:                                               ; preds = %14
  %22 = load ptr, ptr %6, align 8, !tbaa !45
  %.not.i = icmp eq ptr %22, null
  br i1 %.not.i, label %buchar_arc_elem_release.exit, label %do.i

do.i:                                             ; preds = %21
  %23 = load ptr, ptr %7, align 8, !tbaa !34
  %24 = load i64, ptr %8, align 8, !tbaa !35
  %25 = mul i64 %24, %16
  %26 = getelementptr inbounds i8, ptr %23, i64 %25
  tail call void %22(i64 2, ptr %26) #29
  br label %buchar_arc_elem_release.exit

buchar_arc_elem_release.exit:                     ; preds = %21, %do.i
  %27 = load ptr, ptr %9, align 8, !tbaa !46
  %.not.i3 = icmp eq ptr %27, null
  br i1 %.not.i3, label %buchar_arc_elem_release.exit5, label %do.i4

do.i4:                                            ; preds = %buchar_arc_elem_release.exit
  %28 = load ptr, ptr %10, align 8, !tbaa !40
  %29 = load i64, ptr %11, align 8, !tbaa !41
  %30 = mul i64 %29, %16
  %31 = getelementptr inbounds i8, ptr %28, i64 %30
  tail call void %27(i64 2, ptr %31) #29
  br label %buchar_arc_elem_release.exit5

buchar_arc_elem_release.exit5:                    ; preds = %buchar_arc_elem_release.exit, %do.i4
  %32 = load i64, ptr %2, align 8, !tbaa !29
  br label %33

33:                                               ; preds = %14, %buchar_arc_elem_release.exit5
  %34 = phi i64 [ %15, %14 ], [ %32, %buchar_arc_elem_release.exit5 ]
  %35 = add nuw nsw i64 %16, 1
  %36 = icmp slt i64 %35, %34
  br i1 %36, label %14, label %12, !llvm.loop !47

37:                                               ; preds = %12
  %38 = load ptr, ptr %0, align 8, !tbaa !30
  tail call void @llvm.memset.p0.i64(ptr align 1 %38, i8 0, i64 %34, i1 false)
  %39 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %40 = load ptr, ptr %39, align 8, !tbaa !32
  %41 = load i64, ptr %2, align 8, !tbaa !29
  %42 = shl i64 %41, 3
  tail call void @llvm.memset.p0.i64(ptr align 1 %40, i8 0, i64 %42, i1 false)
  br label %43

43:                                               ; preds = %1, %37, %12
  %44 = getelementptr inbounds nuw i8, ptr %0, i64 32
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %44, i8 0, i64 16, i1 false)
  ret void
}

; Function Attrs: nounwind uwtable
define dso_local nonnull ptr @buchar_assoc_clone(ptr noundef readonly captures(none) %0) local_unnamed_addr #19 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 64
  %4 = load <2 x i64>, ptr %2, align 8, !tbaa !33
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 72
  %6 = load <2 x ptr>, ptr %5, align 8, !tbaa !62
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 88
  %8 = load ptr, ptr %7, align 8, !tbaa !28
  %9 = load i32, ptr @kBucharAssocTypeId, align 4, !tbaa !13
  %10 = icmp eq i32 %9, 0
  %count.i5.pre = load i32, ptr @bucle_arc_count, align 4
  br i1 %10, label %11, label %15

11:                                               ; preds = %1
  %12 = icmp ugt i32 %count.i5.pre, 63
  br i1 %12, label %registry_full.i, label %bucle_arc_register_type.exit

registry_full.i:                                  ; preds = %11
  %13 = sext i32 %count.i5.pre to i64
  tail call void @bucle_rt_extent_error(ptr nonnull @.bucle_arc_site, i64 %13)
  unreachable

bucle_arc_register_type.exit:                     ; preds = %11
  %idx.i = zext nneg i32 %count.i5.pre to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  store ptr @kBucharAssocDesc, ptr %slot.i, align 8
  %14 = add nuw nsw i32 %count.i5.pre, 1
  store i32 %14, ptr @bucle_arc_count, align 4
  store i32 %count.i5.pre, ptr @kBucharAssocTypeId, align 4, !tbaa !13
  br label %15

15:                                               ; preds = %bucle_arc_register_type.exit, %1
  %count.i5 = phi i32 [ %count.i5.pre, %1 ], [ %14, %bucle_arc_register_type.exit ]
  %16 = phi i32 [ %9, %1 ], [ %count.i5.pre, %bucle_arc_register_type.exit ]
  %17 = icmp eq i32 %16, 0
  %18 = icmp uge i32 %16, %count.i5
  %19 = or i1 %17, %18
  br i1 %19, label %bucle_arc_alloc.exit.thread, label %lookup.i

lookup.i:                                         ; preds = %15
  %idx.i6 = sext i32 %16 to i64
  %slot.i7 = getelementptr inbounds ptr, ptr @bucle_arc_registry, i64 %idx.i6
  %desc.i = load ptr, ptr %slot.i7, align 8
  %20 = icmp eq ptr %desc.i, null
  br i1 %20, label %bucle_arc_alloc.exit.thread, label %alloc.i

alloc.i:                                          ; preds = %lookup.i
  %szp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 8
  %psize.i = load i64, ptr %szp.i, align 4
  %total.i = add i64 %psize.i, 16
  %hdr.i = tail call ptr @malloc(i64 %total.i)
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.12.85) #29
  unreachable

25:                                               ; preds = %bucle_arc_alloc.exit
  %26 = getelementptr i8, ptr %hdr.i, i64 72
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(56) %payload.i, i8 0, i64 56, i1 false)
  store <2 x i64> %4, ptr %26, align 8, !tbaa !33
  %27 = getelementptr i8, ptr %hdr.i, i64 88
  store <2 x ptr> %6, ptr %27, align 8, !tbaa !62
  %28 = getelementptr i8, ptr %hdr.i, i64 104
  store ptr %8, ptr %28, align 8, !tbaa !28
  %29 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %30 = load i64, ptr %29, align 8, !tbaa !29
  %31 = icmp sgt i64 %30, 0
  br i1 %31, label %32, label %.loopexit

32:                                               ; preds = %25
  %33 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %34 = getelementptr inbounds nuw i8, ptr %0, i64 24
  br label %35

.loopexit:                                        ; preds = %52, %25
  ret ptr %payload.i

35:                                               ; preds = %32, %52
  %36 = phi i64 [ %30, %32 ], [ %53, %52 ]
  %37 = phi i64 [ 0, %32 ], [ %54, %52 ]
  %38 = load ptr, ptr %0, align 8, !tbaa !30
  %39 = getelementptr inbounds nuw i8, ptr %38, i64 %37
  %40 = load i8, ptr %39, align 1, !tbaa !31
  %41 = icmp eq i8 %40, 1
  br i1 %41, label %42, label %52

42:                                               ; preds = %35
  %43 = load ptr, ptr %33, align 8, !tbaa !34
  %44 = load i64, ptr %2, align 8, !tbaa !35
  %45 = mul i64 %44, %37
  %46 = getelementptr inbounds i8, ptr %43, i64 %45
  %47 = load ptr, ptr %34, align 8, !tbaa !40
  %48 = load i64, ptr %3, align 8, !tbaa !41
  %49 = mul i64 %48, %37
  %50 = getelementptr inbounds i8, ptr %47, i64 %49
  tail call void @buchar_assoc_insert(ptr noundef nonnull %payload.i, ptr noundef %46, ptr noundef %50)
  %51 = load i64, ptr %29, align 8, !tbaa !29
  br label %52

52:                                               ; preds = %35, %42
  %53 = phi i64 [ %36, %35 ], [ %51, %42 ]
  %54 = add nuw nsw i64 %37, 1
  %55 = icmp slt i64 %54, %53
  br i1 %55, label %35, label %.loopexit, !llvm.loop !63
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #27 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.130, ptr noundef nonnull @.str.125) #29
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.130, ptr noundef %0) #29
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.154)
  tail call void @exit(i32 noundef 1) #32
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #27 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.130, ptr noundef nonnull @.str.2.127) #29
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.130, ptr noundef %0) #29
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.130, ptr noundef nonnull @.str.3.128) #29
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.131, i64 noundef %1) #29
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.155)
  tail call void @exit(i32 noundef 1) #32
  unreachable
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i64 0, 2) i64 @buchar_variant_eq(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #15 {
  %3 = load i64, ptr %0, align 8, !tbaa !64
  %4 = load i64, ptr %1, align 8, !tbaa !64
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
  %9 = load i64, ptr %8, align 8, !tbaa !33
  %10 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %11 = load i64, ptr %10, align 8, !tbaa !33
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
  %33 = load i64, ptr %32, align 8, !tbaa !33
  %34 = inttoptr i64 %33 to ptr
  %35 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %36 = load i64, ptr %35, align 8, !tbaa !33
  %37 = inttoptr i64 %36 to ptr
  %38 = load i64, ptr %34, align 8, !tbaa !49
  %39 = load i64, ptr %37, align 8, !tbaa !49
  %40 = icmp eq i64 %38, %39
  br i1 %40, label %41, label %buchar_string_eq.exit

41:                                               ; preds = %31
  %42 = getelementptr inbounds nuw i8, ptr %34, i64 16
  %43 = load ptr, ptr %42, align 8, !tbaa !42
  %44 = getelementptr inbounds nuw i8, ptr %37, i64 16
  %45 = load ptr, ptr %44, align 8, !tbaa !42
  %46 = tail call i32 @memcmp(ptr noundef %43, ptr noundef %45, i64 noundef %38)
  %47 = icmp eq i32 %46, 0
  br label %buchar_string_eq.exit

buchar_string_eq.exit:                            ; preds = %41, %31, %6, %19, %25, %2, %13, %7
  %.shrunk = phi i1 [ false, %6 ], [ %30, %25 ], [ %12, %7 ], [ %18, %13 ], [ false, %2 ], [ false, %19 ], [ %47, %41 ], [ false, %31 ]
  %48 = zext i1 %.shrunk to i64
  ret i64 %48
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_complex_noeol(double noundef %0, double noundef %1) local_unnamed_addr #6 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.148, double noundef %0) #29
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.149, double noundef %1) #29
  %putchar = tail call i32 @putchar(i32 105)
  ret void
}

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #28

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #28

attributes #0 = { uwtable }
attributes #1 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable }
attributes #2 = { nofree nounwind uwtable }
attributes #3 = { nofree norecurse nounwind memory(read, inaccessiblemem: write, target_mem0: none, target_mem1: none) uwtable }
attributes #4 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable }
attributes #5 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #6 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #7 = { nofree noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #8 = { mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #9 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #10 = { nofree nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #11 = { mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem0: none, target_mem1: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #12 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #13 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #14 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #15 = { mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #16 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: read) "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #17 = { mustprogress nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write) }
attributes #18 = { nofree norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #19 = { nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #20 = { mustprogress nofree nounwind willreturn memory(readwrite, argmem: none, target_mem0: none, target_mem1: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #21 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #22 = { mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #23 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #24 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #25 = { mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #26 = { nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #27 = { cold nofree noreturn nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #28 = { nofree nounwind }
attributes #29 = { nounwind }
attributes #30 = { allocsize(0) }
attributes #31 = { allocsize(0,1) }
attributes #32 = { cold noreturn nounwind }

!llvm.dbg.cu = !{!0, !2, !4, !6, !8, !10}
!llvm.ident = !{!12}
!llvm.errno.tbaa = !{!13}
!llvm.module.flags = !{!17, !18, !19, !20, !21}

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
!12 = !{!"clang version 22.1.8"}
!13 = !{!14, !14, i64 0}
!14 = !{!"int", !15, i64 0}
!15 = !{!"omnipotent char", !16, i64 0}
!16 = !{!"Simple C/C++ TBAA"}
!17 = !{i32 2, !"Debug Info Version", i32 3}
!18 = !{i32 1, !"wchar_size", i32 2}
!19 = !{i32 8, !"PIC Level", i32 2}
!20 = !{i32 7, !"uwtable", i32 2}
!21 = !{i32 1, !"MaxTLSAlign", i32 65536}
!22 = !{!23, !27, i64 32}
!23 = !{!"BucharAssoc", !24, i64 0, !26, i64 8, !25, i64 16, !25, i64 24, !27, i64 32, !27, i64 40, !27, i64 48, !27, i64 56, !27, i64 64, !25, i64 72, !25, i64 80, !25, i64 88}
!24 = !{!"p1 omnipotent char", !25, i64 0}
!25 = !{!"any pointer", !15, i64 0}
!26 = !{!"p1 long long", !25, i64 0}
!27 = !{!"long long", !15, i64 0}
!28 = !{!23, !25, i64 88}
!29 = !{!23, !27, i64 48}
!30 = !{!23, !24, i64 0}
!31 = !{!15, !15, i64 0}
!32 = !{!23, !26, i64 8}
!33 = !{!27, !27, i64 0}
!34 = !{!23, !25, i64 16}
!35 = !{!23, !27, i64 56}
!36 = distinct !{!36, !37, !38, !39}
!37 = !{!"llvm.loop.vectorize.width", i32 1}
!38 = !{!"llvm.loop.interleave.count", i32 1}
!39 = !{!"llvm.loop.unroll.runtime.disable"}
!40 = !{!23, !25, i64 24}
!41 = !{!23, !27, i64 64}
!42 = !{!43, !24, i64 16}
!43 = !{!"BucleString", !27, i64 0, !27, i64 8, !24, i64 16}
!44 = distinct !{!44, !37, !38, !39}
!45 = !{!23, !25, i64 72}
!46 = !{!23, !25, i64 80}
!47 = distinct !{!47, !48, !37, !38, !39}
!48 = !{!"llvm.loop.mustprogress"}
!49 = !{!43, !27, i64 0}
!50 = distinct !{!50, !48, !37, !38, !39}
!51 = distinct !{!51, !52, !37, !38}
!52 = !{!"llvm.loop.unroll.disable"}
!53 = !{!43, !27, i64 8}
!54 = distinct !{!54, !48, !37, !38, !39}
!55 = !{!23, !27, i64 40}
!56 = distinct !{!56, !48, !37, !38, !39}
!57 = distinct !{!57, !48, !37, !38, !39}
!58 = distinct !{!58, !37, !38, !39}
!59 = distinct !{!59, !48, !37, !38, !39}
!60 = distinct !{!60, !37, !38, !39}
!61 = distinct !{!61, !37, !38, !39}
!62 = !{!25, !25, i64 0}
!63 = distinct !{!63, !48, !37, !38, !39}
!64 = !{!65, !27, i64 0}
!65 = !{!"BucharVariant", !27, i64 0, !15, i64 8}
