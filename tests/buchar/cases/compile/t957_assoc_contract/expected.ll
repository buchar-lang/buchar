; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@values = local_unnamed_addr global ptr null
@grown = local_unnamed_addr global ptr null
@key_sum = local_unnamed_addr global i64 0
@value_sum = local_unnamed_addr global i64 0
@clone = local_unnamed_addr global ptr null
@literal = local_unnamed_addr global ptr null
@explicit = local_unnamed_addr global ptr null
@.str.lit.31 = private unnamed_addr constant [4 x i8] c"one\00", align 1
@.str.lit.45 = private unnamed_addr constant [4 x i8] c"uno\00", align 1
@.str.lit.56 = private unnamed_addr constant [4 x i8] c"two\00", align 1
@.str.lit.65 = private unnamed_addr constant [4 x i8] c"dos\00", align 1
@.str.lit.357 = private unnamed_addr constant [2 x i8] c"x\00", align 1
@.str.lit.365 = private unnamed_addr constant [2 x i8] c"y\00", align 1
@.str.lit.374 = private unnamed_addr constant [2 x i8] c"a\00", align 1
@.str.lit.382 = private unnamed_addr constant [2 x i8] c"b\00", align 1
@.str.3 = private unnamed_addr constant [5 x i8] c"true\00", align 1
@.str.4 = private unnamed_addr constant [6 x i8] c"false\00", align 1
@kBucharStringTypeId = internal unnamed_addr global i32 0, align 4
@kBucharStringDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str.40, i64 24, ptr @buchar_string_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str.40 = private unnamed_addr constant [7 x i8] c"string\00", align 1
@kBucharDynArrayTypeId = internal unnamed_addr global i32 0, align 4
@kBucharDynArrayDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str.59, i64 48, ptr @buchar_dynarray_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str.59 = private unnamed_addr constant [9 x i8] c"dynarray\00", align 1
@.str.6.65 = private unnamed_addr constant [15 x i8] c"dynarray.clone\00", align 1
@kBucharListTypeId = internal unnamed_addr global i32 0, align 4
@kBucharListDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str.7.66, i64 40, ptr @buchar_list_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str.7.66 = private unnamed_addr constant [5 x i8] c"list\00", align 1
@.str.11.70 = private unnamed_addr constant [11 x i8] c"list.clone\00", align 1
@kBucharSetTypeId = internal unnamed_addr global i32 0, align 4
@kBucharSetDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str.12.71, i64 56, ptr @buchar_set_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str.12.71 = private unnamed_addr constant [4 x i8] c"set\00", align 1
@kBucharAssocTypeId = internal unnamed_addr global i32 0, align 4
@kBucharAssocDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str.13.72, i64 96, ptr @buchar_assoc_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str.13.72 = private unnamed_addr constant [6 x i8] c"assoc\00", align 1
@.str.14.73 = private unnamed_addr constant [13 x i8] c"assoc.states\00", align 1
@.str.15.74 = private unnamed_addr constant [13 x i8] c"assoc.hashes\00", align 1
@.str.16.75 = private unnamed_addr constant [11 x i8] c"assoc.keys\00", align 1
@.str.17.76 = private unnamed_addr constant [13 x i8] c"assoc.values\00", align 1
@.str.18.77 = private unnamed_addr constant [17 x i8] c"assoc.insert.key\00", align 1
@.str.19.78 = private unnamed_addr constant [19 x i8] c"assoc.insert.value\00", align 1
@.str.20.79 = private unnamed_addr constant [16 x i8] c"assoc.put.value\00", align 1
@.str.21.80 = private unnamed_addr constant [14 x i8] c"assoc.put.key\00", align 1
@switch.table.buchar_assoc_new.26 = private unnamed_addr constant [5 x ptr] [ptr @buchar_elem_witness_string, ptr @buchar_elem_witness_dynarray, ptr @buchar_elem_witness_list, ptr @buchar_elem_witness_set, ptr @buchar_elem_witness_assoc], align 8
@.str.111 = private unnamed_addr constant [34 x i8] c"runtime error: out of memory in '\00", align 1
@.str.2.113 = private unnamed_addr constant [17 x i8] c"runtime error: '\00", align 1
@.str.3.114 = private unnamed_addr constant [15 x i8] c"' cannot hold \00", align 1
@.str.5.116 = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@.str.6.117 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat
@.bucle_arc_site = private unnamed_addr constant [18 x i8] c"ARC type registry\00", align 1
@.str.1.134 = private unnamed_addr constant [3 x i8] c"%g\00", align 1
@.str.2.135 = private unnamed_addr constant [4 x i8] c"%+g\00", align 1
@str = private unnamed_addr constant [51 x i8] c"runtime error: assoc.insert key is already present\00", align 1
@str.139 = private unnamed_addr constant [40 x i8] c"runtime error: assoc key is not present\00", align 1
@str.140 = private unnamed_addr constant [2 x i8] c"'\00", align 1
@str.141 = private unnamed_addr constant [10 x i8] c" elements\00", align 1

define noundef i64 @main() local_unnamed_addr {
entry:
  store ptr null, ptr @values, align 8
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
  store ptr null, ptr @grown, align 8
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
  store ptr null, ptr @clone, align 8
  %37 = alloca i64, align 8
  %38 = alloca i64, align 8
  %39 = alloca i64, align 8
  %40 = alloca i64, align 8
  store ptr null, ptr @literal, align 8
  %41 = alloca ptr, align 8
  %42 = alloca i64, align 8
  %43 = alloca ptr, align 8
  %44 = alloca i64, align 8
  store ptr null, ptr @explicit, align 8
  %45 = alloca ptr, align 8
  %46 = alloca i64, align 8
  %47 = alloca ptr, align 8
  %48 = alloca i64, align 8
  %49 = alloca ptr, align 8
  %50 = alloca ptr, align 8
  %51 = alloca ptr, align 8
  %52 = alloca ptr, align 8
  %53 = tail call ptr @buchar_assoc_new(i64 8, i64 8, ptr null, ptr null, i64 0, i64 1, ptr nonnull @__set_key_witness_int)
  store ptr %53, ptr @values, align 8
  %54 = getelementptr inbounds nuw i8, ptr %53, i64 32
  %55 = load i64, ptr %54, align 8, !tbaa !22
  %56 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.117, i64 noundef %55) #26
  %putchar.i = tail call i32 @putchar(i32 10)
  %57 = tail call ptr @buchar_string_from_literal(ptr nonnull @.str.lit.31, i64 3)
  %58 = load ptr, ptr @values, align 8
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
  %64 = load ptr, ptr @values, align 8
  store i64 1, ptr %2, align 8
  %65 = getelementptr inbounds nuw i8, ptr %64, i64 88
  %66 = load ptr, ptr %65, align 8, !tbaa !28
  %67 = call i64 %66(i64 noundef 0, ptr noundef nonnull %2, ptr noundef null) #26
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
  %93 = call i64 %92(i64 noundef 1, ptr noundef %91, ptr noundef nonnull %2) #26
  %94 = icmp eq i64 %93, 0
  br i1 %94, label %95, label %97

95:                                               ; preds = %87, %82, %76
  %96 = add nuw i64 %78, 1
  br label %76

97:                                               ; preds = %87
  %98 = icmp slt i64 %78, 0
  br i1 %98, label %.loopexit.i, label %buchar_assoc_value_addr.exit

.loopexit.i:                                      ; preds = %76, %97, %bucle_arc_release.exit
  call fastcc void @assoc_missing_error()
  unreachable

buchar_assoc_value_addr.exit:                     ; preds = %97
  %99 = getelementptr inbounds nuw i8, ptr %64, i64 24
  %100 = load ptr, ptr %99, align 8, !tbaa !36
  %101 = getelementptr inbounds nuw i8, ptr %64, i64 64
  %102 = load i64, ptr %101, align 8, !tbaa !37
  %103 = mul i64 %102, %78
  %104 = getelementptr inbounds i8, ptr %100, i64 %103
  %105 = load ptr, ptr %104, align 8
  %106 = getelementptr inbounds nuw i8, ptr %105, i64 16
  %107 = load ptr, ptr %106, align 8, !tbaa !38
  %108 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.116, ptr noundef %107) #26
  %putchar.i20 = call i32 @putchar(i32 10)
  %109 = call ptr @buchar_string_from_literal(ptr nonnull @.str.lit.45, i64 3)
  %110 = load ptr, ptr @values, align 8
  store i64 1, ptr %3, align 8
  store ptr %109, ptr %4, align 8
  %111 = call i64 @buchar_assoc_put(ptr %110, ptr nonnull %3, ptr nonnull %4)
  %.not = icmp eq i64 %111, 0
  %112 = select i1 %.not, ptr @.str.4, ptr @.str.3
  %113 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.116, ptr noundef nonnull %112) #26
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
  %119 = call ptr @buchar_string_from_literal(ptr nonnull @.str.lit.56, i64 3)
  %120 = load ptr, ptr @values, align 8
  store i64 2, ptr %5, align 8
  store ptr %119, ptr %6, align 8
  %121 = call i64 @buchar_assoc_put(ptr %120, ptr nonnull %5, ptr nonnull %6)
  %.not336 = icmp eq i64 %121, 0
  %122 = select i1 %.not336, ptr @.str.4, ptr @.str.3
  %123 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.116, ptr noundef nonnull %122) #26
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
  %129 = call ptr @buchar_string_from_literal(ptr nonnull @.str.lit.65, i64 3)
  %130 = load ptr, ptr @values, align 8
  store i64 2, ptr %7, align 8
  %131 = getelementptr inbounds nuw i8, ptr %130, i64 88
  %132 = load ptr, ptr %131, align 8, !tbaa !28
  %133 = call i64 %132(i64 noundef 0, ptr noundef nonnull %7, ptr noundef null) #26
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
  %159 = call i64 %158(i64 noundef 1, ptr noundef %157, ptr noundef nonnull %7) #26
  %160 = icmp eq i64 %159, 0
  br i1 %160, label %161, label %163

161:                                              ; preds = %153, %148, %142
  %162 = add nuw i64 %144, 1
  br label %142

163:                                              ; preds = %153
  %164 = icmp slt i64 %144, 0
  br i1 %164, label %.loopexit.i55, label %buchar_assoc_value_addr.exit56

.loopexit.i55:                                    ; preds = %142, %163, %bucle_arc_release.exit54
  call fastcc void @assoc_missing_error()
  unreachable

buchar_assoc_value_addr.exit56:                   ; preds = %163
  %165 = getelementptr inbounds nuw i8, ptr %130, i64 24
  %166 = load ptr, ptr %165, align 8, !tbaa !36
  %167 = getelementptr inbounds nuw i8, ptr %130, i64 64
  %168 = load i64, ptr %167, align 8, !tbaa !37
  %169 = mul i64 %168, %144
  %170 = getelementptr inbounds i8, ptr %166, i64 %169
  %hdr.i57 = getelementptr i8, ptr %129, i64 -16
  %rc.i58 = load i64, ptr %hdr.i57, align 4
  %171 = add i64 %rc.i58, 1
  store i64 %171, ptr %hdr.i57, align 4
  %172 = load ptr, ptr %170, align 8
  %173 = icmp eq ptr %172, null
  br i1 %173, label %bucle_arc_release.exit74, label %do_release.i

do_release.i:                                     ; preds = %buchar_assoc_value_addr.exit56
  %hdr.i59 = getelementptr i8, ptr %172, i64 -16
  %rc.i60 = load i64, ptr %hdr.i59, align 4
  %rc1.i61 = add i64 %rc.i60, -1
  store i64 %rc1.i61, ptr %hdr.i59, align 4
  %174 = icmp eq i64 %rc1.i61, 0
  br i1 %174, label %do_free.i62, label %bucle_arc_release.exit74

do_free.i62:                                      ; preds = %do_release.i
  %tidp.i63 = getelementptr i8, ptr %172, i64 -8
  %tid.i64 = load i32, ptr %tidp.i63, align 4
  %175 = add i32 %tid.i64, -1
  %176 = icmp ult i32 %175, 63
  br i1 %176, label %lookup_desc.i66, label %skip_dtor.i65

lookup_desc.i66:                                  ; preds = %do_free.i62
  %idx.i67 = zext nneg i32 %tid.i64 to i64
  %slot.i68 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i67
  %desc.i69 = load ptr, ptr %slot.i68, align 8
  %177 = icmp eq ptr %desc.i69, null
  br i1 %177, label %skip_dtor.i65, label %read_dtor.i70

read_dtor.i70:                                    ; preds = %lookup_desc.i66
  %dtorp.i71 = getelementptr inbounds nuw i8, ptr %desc.i69, i64 16
  %dtor.i72 = load ptr, ptr %dtorp.i71, align 8
  %178 = icmp eq ptr %dtor.i72, null
  br i1 %178, label %skip_dtor.i65, label %call_dtor.i73

call_dtor.i73:                                    ; preds = %read_dtor.i70
  call void %dtor.i72(ptr nonnull %172)
  br label %skip_dtor.i65

skip_dtor.i65:                                    ; preds = %call_dtor.i73, %read_dtor.i70, %lookup_desc.i66, %do_free.i62
  call void @free(ptr %hdr.i59)
  br label %bucle_arc_release.exit74

bucle_arc_release.exit74:                         ; preds = %buchar_assoc_value_addr.exit56, %do_release.i, %skip_dtor.i65
  store ptr %129, ptr %170, align 8
  %rc.i77 = load i64, ptr %hdr.i57, align 4
  %rc1.i78 = add i64 %rc.i77, -1
  store i64 %rc1.i78, ptr %hdr.i57, align 4
  %179 = icmp eq i64 %rc1.i78, 0
  br i1 %179, label %do_free.i79, label %bucle_arc_release.exit91

do_free.i79:                                      ; preds = %bucle_arc_release.exit74
  %tidp.i80 = getelementptr i8, ptr %129, i64 -8
  %tid.i81 = load i32, ptr %tidp.i80, align 4
  %180 = add i32 %tid.i81, -1
  %181 = icmp ult i32 %180, 63
  br i1 %181, label %lookup_desc.i83, label %skip_dtor.i82

lookup_desc.i83:                                  ; preds = %do_free.i79
  %idx.i84 = zext nneg i32 %tid.i81 to i64
  %slot.i85 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i84
  %desc.i86 = load ptr, ptr %slot.i85, align 8
  %182 = icmp eq ptr %desc.i86, null
  br i1 %182, label %skip_dtor.i82, label %read_dtor.i87

read_dtor.i87:                                    ; preds = %lookup_desc.i83
  %dtorp.i88 = getelementptr inbounds nuw i8, ptr %desc.i86, i64 16
  %dtor.i89 = load ptr, ptr %dtorp.i88, align 8
  %183 = icmp eq ptr %dtor.i89, null
  br i1 %183, label %skip_dtor.i82, label %call_dtor.i90

call_dtor.i90:                                    ; preds = %read_dtor.i87
  call void %dtor.i89(ptr nonnull %129)
  br label %skip_dtor.i82

skip_dtor.i82:                                    ; preds = %call_dtor.i90, %read_dtor.i87, %lookup_desc.i83, %do_free.i79
  call void @free(ptr %hdr.i57)
  br label %bucle_arc_release.exit91

bucle_arc_release.exit91:                         ; preds = %bucle_arc_release.exit74, %skip_dtor.i82
  %184 = load ptr, ptr @values, align 8
  store i64 99, ptr %8, align 8
  call void @buchar_assoc_remove(ptr %184, ptr nonnull %8)
  %185 = load ptr, ptr @values, align 8
  %186 = getelementptr inbounds nuw i8, ptr %185, i64 32
  %187 = load i64, ptr %186, align 8, !tbaa !22
  store i64 1, ptr %9, align 8
  %188 = getelementptr inbounds nuw i8, ptr %185, i64 88
  %189 = load ptr, ptr %188, align 8, !tbaa !28
  %190 = call i64 %189(i64 noundef 0, ptr noundef nonnull %9, ptr noundef null) #26
  %191 = getelementptr inbounds nuw i8, ptr %185, i64 48
  %192 = load i64, ptr %191, align 8, !tbaa !29
  %193 = icmp eq i64 %192, 0
  br i1 %193, label %.loopexit.i92, label %194

194:                                              ; preds = %bucle_arc_release.exit91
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
    i8 0, label %.loopexit.i92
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
  %216 = call i64 %215(i64 noundef 1, ptr noundef %214, ptr noundef nonnull %9) #26
  %217 = icmp eq i64 %216, 0
  br i1 %217, label %218, label %220

218:                                              ; preds = %210, %205, %199
  %219 = add nuw i64 %201, 1
  br label %199

220:                                              ; preds = %210
  %221 = icmp slt i64 %201, 0
  br i1 %221, label %.loopexit.i92, label %buchar_assoc_value_addr.exit93

.loopexit.i92:                                    ; preds = %199, %220, %bucle_arc_release.exit91
  call fastcc void @assoc_missing_error()
  unreachable

buchar_assoc_value_addr.exit93:                   ; preds = %220
  %222 = getelementptr inbounds nuw i8, ptr %185, i64 24
  %223 = load ptr, ptr %222, align 8, !tbaa !36
  %224 = getelementptr inbounds nuw i8, ptr %185, i64 64
  %225 = load i64, ptr %224, align 8, !tbaa !37
  %226 = mul i64 %225, %201
  %227 = getelementptr inbounds i8, ptr %223, i64 %226
  %228 = load ptr, ptr %227, align 8
  %229 = load ptr, ptr @values, align 8
  store i64 2, ptr %10, align 8
  %230 = getelementptr inbounds nuw i8, ptr %229, i64 88
  %231 = load ptr, ptr %230, align 8, !tbaa !28
  %232 = call i64 %231(i64 noundef 0, ptr noundef nonnull %10, ptr noundef null) #26
  %233 = getelementptr inbounds nuw i8, ptr %229, i64 48
  %234 = load i64, ptr %233, align 8, !tbaa !29
  %235 = icmp eq i64 %234, 0
  br i1 %235, label %.loopexit.i94, label %236

236:                                              ; preds = %buchar_assoc_value_addr.exit93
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
    i8 0, label %.loopexit.i94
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
  %258 = call i64 %257(i64 noundef 1, ptr noundef %256, ptr noundef nonnull %10) #26
  %259 = icmp eq i64 %258, 0
  br i1 %259, label %260, label %262

260:                                              ; preds = %252, %247, %241
  %261 = add nuw i64 %243, 1
  br label %241

262:                                              ; preds = %252
  %263 = icmp slt i64 %243, 0
  br i1 %263, label %.loopexit.i94, label %buchar_assoc_value_addr.exit95

.loopexit.i94:                                    ; preds = %241, %262, %buchar_assoc_value_addr.exit93
  call fastcc void @assoc_missing_error()
  unreachable

buchar_assoc_value_addr.exit95:                   ; preds = %262
  %264 = getelementptr inbounds nuw i8, ptr %229, i64 24
  %265 = load ptr, ptr %264, align 8, !tbaa !36
  %266 = getelementptr inbounds nuw i8, ptr %229, i64 64
  %267 = load i64, ptr %266, align 8, !tbaa !37
  %268 = mul i64 %267, %243
  %269 = getelementptr inbounds i8, ptr %265, i64 %268
  %270 = load ptr, ptr %269, align 8
  %271 = load ptr, ptr @values, align 8
  store i64 1, ptr %11, align 8
  %272 = getelementptr inbounds nuw i8, ptr %271, i64 88
  %273 = load ptr, ptr %272, align 8, !tbaa !28
  %274 = call i64 %273(i64 noundef 0, ptr noundef nonnull %11, ptr noundef null) #26
  %275 = getelementptr inbounds nuw i8, ptr %271, i64 48
  %276 = load i64, ptr %275, align 8, !tbaa !29
  %277 = icmp eq i64 %276, 0
  br i1 %277, label %buchar_assoc_contains.exit, label %278

278:                                              ; preds = %buchar_assoc_value_addr.exit95
  %279 = add i64 %276, -1
  %280 = getelementptr inbounds nuw i8, ptr %271, i64 16
  %281 = getelementptr inbounds nuw i8, ptr %271, i64 8
  %282 = getelementptr inbounds nuw i8, ptr %271, i64 56
  br label %283

283:                                              ; preds = %302, %278
  %284 = phi i64 [ %274, %278 ], [ %303, %302 ]
  %285 = and i64 %284, %279
  %.fr447 = freeze i64 %285
  %286 = load ptr, ptr %271, align 8, !tbaa !30
  %287 = getelementptr inbounds i8, ptr %286, i64 %.fr447
  %288 = load i8, ptr %287, align 1, !tbaa !31
  switch i8 %288, label %302 [
    i8 0, label %.thread
    i8 1, label %289
  ]

289:                                              ; preds = %283
  %290 = load ptr, ptr %281, align 8, !tbaa !32
  %291 = getelementptr inbounds i64, ptr %290, i64 %.fr447
  %292 = load i64, ptr %291, align 8, !tbaa !33
  %293 = icmp eq i64 %292, %274
  br i1 %293, label %294, label %302

294:                                              ; preds = %289
  %295 = load ptr, ptr %280, align 8, !tbaa !34
  %296 = load i64, ptr %282, align 8, !tbaa !35
  %297 = mul i64 %296, %.fr447
  %298 = getelementptr inbounds i8, ptr %295, i64 %297
  %299 = load ptr, ptr %272, align 8, !tbaa !28
  %300 = call i64 %299(i64 noundef 1, ptr noundef %298, ptr noundef nonnull %11) #26
  %301 = icmp eq i64 %300, 0
  br i1 %301, label %302, label %304

302:                                              ; preds = %294, %289, %283
  %303 = add nuw i64 %.fr447, 1
  br label %283

304:                                              ; preds = %294
  %305 = icmp slt i64 %.fr447, 0
  br i1 %305, label %.thread, label %buchar_assoc_contains.exit

.thread:                                          ; preds = %283, %304
  br label %buchar_assoc_contains.exit

buchar_assoc_contains.exit:                       ; preds = %.thread, %304, %buchar_assoc_value_addr.exit95
  %.not337 = phi ptr [ @.str.4, %buchar_assoc_value_addr.exit95 ], [ @.str.4, %.thread ], [ @.str.3, %304 ]
  %306 = load ptr, ptr @values, align 8
  store i64 9, ptr %12, align 8
  %307 = getelementptr inbounds nuw i8, ptr %306, i64 88
  %308 = load ptr, ptr %307, align 8, !tbaa !28
  %309 = call i64 %308(i64 noundef 0, ptr noundef nonnull %12, ptr noundef null) #26
  %310 = getelementptr inbounds nuw i8, ptr %306, i64 48
  %311 = load i64, ptr %310, align 8, !tbaa !29
  %312 = icmp eq i64 %311, 0
  br i1 %312, label %buchar_assoc_contains.exit96, label %313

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
  %335 = call i64 %334(i64 noundef 1, ptr noundef %333, ptr noundef nonnull %12) #26
  %336 = icmp eq i64 %335, 0
  br i1 %336, label %337, label %339

337:                                              ; preds = %329, %324, %318
  %338 = add nuw i64 %320, 1
  br label %318

339:                                              ; preds = %329, %318
  %340 = phi i64 [ -1, %318 ], [ %320, %329 ]
  %.fr = freeze i64 %340
  %341 = icmp sgt i64 %.fr, -1
  %342 = select i1 %341, ptr @.str.3, ptr @.str.4
  br label %buchar_assoc_contains.exit96

buchar_assoc_contains.exit96:                     ; preds = %buchar_assoc_contains.exit, %339
  %cond.fr = phi ptr [ @.str.4, %buchar_assoc_contains.exit ], [ %342, %339 ]
  %343 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.117, i64 noundef %187) #26
  %putchar.i97 = call i32 @putchar(i32 32)
  %344 = getelementptr inbounds nuw i8, ptr %228, i64 16
  %345 = load ptr, ptr %344, align 8, !tbaa !38
  %346 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.116, ptr noundef %345) #26
  %putchar.i98 = call i32 @putchar(i32 32)
  %347 = getelementptr inbounds nuw i8, ptr %270, i64 16
  %348 = load ptr, ptr %347, align 8, !tbaa !38
  %349 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.116, ptr noundef %348) #26
  %putchar.i99 = call i32 @putchar(i32 32)
  %350 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.116, ptr noundef nonnull %.not337) #26
  %putchar.i100 = call i32 @putchar(i32 32)
  %351 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.116, ptr noundef nonnull %cond.fr) #26
  %putchar.i101 = call i32 @putchar(i32 10)
  %352 = call ptr @buchar_assoc_new(i64 8, i64 8, ptr null, ptr null, i64 0, i64 0, ptr nonnull @__set_key_witness_int)
  store ptr %352, ptr @grown, align 8
  store i64 1, ptr %13, align 8
  store i64 10, ptr %14, align 8
  call void @buchar_assoc_insert(ptr nonnull %352, ptr nonnull %13, ptr nonnull %14)
  %353 = load ptr, ptr @grown, align 8
  store i64 2, ptr %15, align 8
  store i64 20, ptr %16, align 8
  call void @buchar_assoc_insert(ptr %353, ptr nonnull %15, ptr nonnull %16)
  %354 = load ptr, ptr @grown, align 8
  store i64 3, ptr %17, align 8
  store i64 30, ptr %18, align 8
  call void @buchar_assoc_insert(ptr %354, ptr nonnull %17, ptr nonnull %18)
  %355 = load ptr, ptr @grown, align 8
  store i64 4, ptr %19, align 8
  store i64 40, ptr %20, align 8
  call void @buchar_assoc_insert(ptr %355, ptr nonnull %19, ptr nonnull %20)
  %356 = load ptr, ptr @grown, align 8
  store i64 5, ptr %21, align 8
  store i64 50, ptr %22, align 8
  call void @buchar_assoc_insert(ptr %356, ptr nonnull %21, ptr nonnull %22)
  %357 = load ptr, ptr @grown, align 8
  store i64 6, ptr %23, align 8
  store i64 60, ptr %24, align 8
  call void @buchar_assoc_insert(ptr %357, ptr nonnull %23, ptr nonnull %24)
  %358 = load ptr, ptr @grown, align 8
  store i64 7, ptr %25, align 8
  store i64 70, ptr %26, align 8
  call void @buchar_assoc_insert(ptr %358, ptr nonnull %25, ptr nonnull %26)
  %359 = load ptr, ptr @grown, align 8
  store i64 8, ptr %27, align 8
  store i64 80, ptr %28, align 8
  call void @buchar_assoc_insert(ptr %359, ptr nonnull %27, ptr nonnull %28)
  %360 = load ptr, ptr @grown, align 8
  store i64 9, ptr %29, align 8
  store i64 90, ptr %30, align 8
  call void @buchar_assoc_insert(ptr %360, ptr nonnull %29, ptr nonnull %30)
  %361 = load ptr, ptr @grown, align 8
  store i64 10, ptr %31, align 8
  store i64 100, ptr %32, align 8
  call void @buchar_assoc_insert(ptr %361, ptr nonnull %31, ptr nonnull %32)
  %362 = load ptr, ptr @grown, align 8
  store i64 11, ptr %33, align 8
  store i64 110, ptr %34, align 8
  call void @buchar_assoc_insert(ptr %362, ptr nonnull %33, ptr nonnull %34)
  %363 = load ptr, ptr @grown, align 8
  store i64 12, ptr %35, align 8
  store i64 120, ptr %36, align 8
  call void @buchar_assoc_insert(ptr %363, ptr nonnull %35, ptr nonnull %36)
  store i64 0, ptr @key_sum, align 8
  store i64 0, ptr @value_sum, align 8
  %364 = load ptr, ptr @grown, align 8
  %365 = getelementptr inbounds nuw i8, ptr %364, i64 48
  %366 = load i64, ptr %365, align 8, !tbaa !29
  %367 = icmp sgt i64 %366, 0
  br i1 %367, label %foreach.probe1.lr.ph, label %foreach.exit5

foreach.probe1.lr.ph:                             ; preds = %buchar_assoc_contains.exit96
  %368 = getelementptr inbounds nuw i8, ptr %364, i64 24
  %369 = getelementptr inbounds nuw i8, ptr %364, i64 64
  %370 = getelementptr inbounds nuw i8, ptr %364, i64 16
  %371 = getelementptr inbounds nuw i8, ptr %364, i64 56
  br label %foreach.probe1

foreach.probe1:                                   ; preds = %foreach.probe1.lr.ph, %foreach.step4
  %372 = phi i64 [ 0, %foreach.probe1.lr.ph ], [ %391, %foreach.step4 ]
  %373 = phi i64 [ 0, %foreach.probe1.lr.ph ], [ %392, %foreach.step4 ]
  %.0360 = phi i64 [ 0, %foreach.probe1.lr.ph ], [ %393, %foreach.step4 ]
  %374 = icmp ult i64 %.0360, %366
  br i1 %374, label %buchar_assoc_slot_state.exit, label %foreach.step4

buchar_assoc_slot_state.exit:                     ; preds = %foreach.probe1
  %375 = load ptr, ptr %364, align 8, !tbaa !30
  %376 = getelementptr inbounds nuw i8, ptr %375, i64 %.0360
  %377 = load i8, ptr %376, align 1, !tbaa !31
  %378 = icmp eq i8 %377, 1
  br i1 %378, label %foreach.element2, label %foreach.step4

foreach.element2:                                 ; preds = %buchar_assoc_slot_state.exit
  %379 = load ptr, ptr %368, align 8, !tbaa !36
  %380 = load i64, ptr %369, align 8, !tbaa !37
  %381 = mul i64 %380, %.0360
  %382 = getelementptr inbounds i8, ptr %379, i64 %381
  %383 = load ptr, ptr %370, align 8, !tbaa !34
  %384 = load i64, ptr %371, align 8, !tbaa !35
  %385 = mul i64 %384, %.0360
  %386 = getelementptr inbounds i8, ptr %383, i64 %385
  %387 = load i64, ptr %386, align 4
  %388 = add i64 %387, %373
  store i64 %388, ptr @key_sum, align 8
  %389 = load i64, ptr %382, align 4
  %390 = add i64 %389, %372
  store i64 %390, ptr @value_sum, align 8
  br label %foreach.step4

foreach.step4:                                    ; preds = %foreach.probe1, %foreach.element2, %buchar_assoc_slot_state.exit
  %391 = phi i64 [ %372, %foreach.probe1 ], [ %390, %foreach.element2 ], [ %372, %buchar_assoc_slot_state.exit ]
  %392 = phi i64 [ %373, %foreach.probe1 ], [ %388, %foreach.element2 ], [ %373, %buchar_assoc_slot_state.exit ]
  %393 = add nuw nsw i64 %.0360, 1
  %exitcond.not = icmp eq i64 %393, %366
  br i1 %exitcond.not, label %foreach.exit5, label %foreach.probe1

foreach.exit5:                                    ; preds = %foreach.step4, %buchar_assoc_contains.exit96
  %394 = phi i64 [ 0, %buchar_assoc_contains.exit96 ], [ %391, %foreach.step4 ]
  %395 = phi i64 [ 0, %buchar_assoc_contains.exit96 ], [ %392, %foreach.step4 ]
  %396 = getelementptr inbounds nuw i8, ptr %364, i64 32
  %397 = load i64, ptr %396, align 8, !tbaa !22
  %398 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.117, i64 noundef %397) #26
  %putchar.i102 = call i32 @putchar(i32 32)
  %399 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.117, i64 noundef %395) #26
  %putchar.i103 = call i32 @putchar(i32 32)
  %400 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.117, i64 noundef %394) #26
  %putchar.i104 = call i32 @putchar(i32 10)
  %401 = load ptr, ptr @grown, align 8
  %402 = call ptr @buchar_assoc_clone(ptr %401)
  store ptr %402, ptr @clone, align 8
  store i64 1, ptr %37, align 8
  %403 = getelementptr inbounds nuw i8, ptr %402, i64 88
  %404 = load ptr, ptr %403, align 8, !tbaa !28
  %405 = call i64 %404(i64 noundef 0, ptr noundef nonnull %37, ptr noundef null) #26
  %406 = getelementptr inbounds nuw i8, ptr %402, i64 48
  %407 = load i64, ptr %406, align 8, !tbaa !29
  %408 = icmp eq i64 %407, 0
  br i1 %408, label %.loopexit.i105, label %409

409:                                              ; preds = %foreach.exit5
  %410 = add i64 %407, -1
  %411 = getelementptr inbounds nuw i8, ptr %402, i64 16
  %412 = getelementptr inbounds nuw i8, ptr %402, i64 8
  %413 = getelementptr inbounds nuw i8, ptr %402, i64 56
  br label %414

414:                                              ; preds = %433, %409
  %415 = phi i64 [ %405, %409 ], [ %434, %433 ]
  %416 = and i64 %415, %410
  %417 = load ptr, ptr %402, align 8, !tbaa !30
  %418 = getelementptr inbounds i8, ptr %417, i64 %416
  %419 = load i8, ptr %418, align 1, !tbaa !31
  switch i8 %419, label %433 [
    i8 0, label %.loopexit.i105
    i8 1, label %420
  ]

420:                                              ; preds = %414
  %421 = load ptr, ptr %412, align 8, !tbaa !32
  %422 = getelementptr inbounds i64, ptr %421, i64 %416
  %423 = load i64, ptr %422, align 8, !tbaa !33
  %424 = icmp eq i64 %423, %405
  br i1 %424, label %425, label %433

425:                                              ; preds = %420
  %426 = load ptr, ptr %411, align 8, !tbaa !34
  %427 = load i64, ptr %413, align 8, !tbaa !35
  %428 = mul i64 %427, %416
  %429 = getelementptr inbounds i8, ptr %426, i64 %428
  %430 = load ptr, ptr %403, align 8, !tbaa !28
  %431 = call i64 %430(i64 noundef 1, ptr noundef %429, ptr noundef nonnull %37) #26
  %432 = icmp eq i64 %431, 0
  br i1 %432, label %433, label %435

433:                                              ; preds = %425, %420, %414
  %434 = add nuw i64 %416, 1
  br label %414

435:                                              ; preds = %425
  %436 = icmp slt i64 %416, 0
  br i1 %436, label %.loopexit.i105, label %buchar_assoc_value_addr.exit106

.loopexit.i105:                                   ; preds = %414, %435, %foreach.exit5
  call fastcc void @assoc_missing_error()
  unreachable

buchar_assoc_value_addr.exit106:                  ; preds = %435
  %437 = getelementptr inbounds nuw i8, ptr %402, i64 24
  %438 = load ptr, ptr %437, align 8, !tbaa !36
  %439 = getelementptr inbounds nuw i8, ptr %402, i64 64
  %440 = load i64, ptr %439, align 8, !tbaa !37
  %441 = mul i64 %440, %416
  %442 = getelementptr inbounds i8, ptr %438, i64 %441
  store i64 999, ptr %442, align 4
  %443 = load ptr, ptr @clone, align 8
  store i64 12, ptr %38, align 8
  call void @buchar_assoc_remove(ptr %443, ptr nonnull %38)
  %444 = load ptr, ptr @grown, align 8
  store i64 1, ptr %39, align 8
  %445 = getelementptr inbounds nuw i8, ptr %444, i64 88
  %446 = load ptr, ptr %445, align 8, !tbaa !28
  %447 = call i64 %446(i64 noundef 0, ptr noundef nonnull %39, ptr noundef null) #26
  %448 = getelementptr inbounds nuw i8, ptr %444, i64 48
  %449 = load i64, ptr %448, align 8, !tbaa !29
  %450 = icmp eq i64 %449, 0
  br i1 %450, label %.loopexit.i107, label %451

451:                                              ; preds = %buchar_assoc_value_addr.exit106
  %452 = add i64 %449, -1
  %453 = getelementptr inbounds nuw i8, ptr %444, i64 16
  %454 = getelementptr inbounds nuw i8, ptr %444, i64 8
  %455 = getelementptr inbounds nuw i8, ptr %444, i64 56
  br label %456

456:                                              ; preds = %475, %451
  %457 = phi i64 [ %447, %451 ], [ %476, %475 ]
  %458 = and i64 %457, %452
  %459 = load ptr, ptr %444, align 8, !tbaa !30
  %460 = getelementptr inbounds i8, ptr %459, i64 %458
  %461 = load i8, ptr %460, align 1, !tbaa !31
  switch i8 %461, label %475 [
    i8 0, label %.loopexit.i107
    i8 1, label %462
  ]

462:                                              ; preds = %456
  %463 = load ptr, ptr %454, align 8, !tbaa !32
  %464 = getelementptr inbounds i64, ptr %463, i64 %458
  %465 = load i64, ptr %464, align 8, !tbaa !33
  %466 = icmp eq i64 %465, %447
  br i1 %466, label %467, label %475

467:                                              ; preds = %462
  %468 = load ptr, ptr %453, align 8, !tbaa !34
  %469 = load i64, ptr %455, align 8, !tbaa !35
  %470 = mul i64 %469, %458
  %471 = getelementptr inbounds i8, ptr %468, i64 %470
  %472 = load ptr, ptr %445, align 8, !tbaa !28
  %473 = call i64 %472(i64 noundef 1, ptr noundef %471, ptr noundef nonnull %39) #26
  %474 = icmp eq i64 %473, 0
  br i1 %474, label %475, label %477

475:                                              ; preds = %467, %462, %456
  %476 = add nuw i64 %458, 1
  br label %456

477:                                              ; preds = %467
  %478 = icmp slt i64 %458, 0
  br i1 %478, label %.loopexit.i107, label %buchar_assoc_value_addr.exit108

.loopexit.i107:                                   ; preds = %456, %477, %buchar_assoc_value_addr.exit106
  call fastcc void @assoc_missing_error()
  unreachable

buchar_assoc_value_addr.exit108:                  ; preds = %477
  %479 = getelementptr inbounds nuw i8, ptr %444, i64 24
  %480 = load ptr, ptr %479, align 8, !tbaa !36
  %481 = getelementptr inbounds nuw i8, ptr %444, i64 64
  %482 = load i64, ptr %481, align 8, !tbaa !37
  %483 = mul i64 %482, %458
  %484 = getelementptr inbounds i8, ptr %480, i64 %483
  %485 = load i64, ptr %484, align 4
  %486 = load ptr, ptr @clone, align 8
  store i64 1, ptr %40, align 8
  %487 = getelementptr inbounds nuw i8, ptr %486, i64 88
  %488 = load ptr, ptr %487, align 8, !tbaa !28
  %489 = call i64 %488(i64 noundef 0, ptr noundef nonnull %40, ptr noundef null) #26
  %490 = getelementptr inbounds nuw i8, ptr %486, i64 48
  %491 = load i64, ptr %490, align 8, !tbaa !29
  %492 = icmp eq i64 %491, 0
  br i1 %492, label %.loopexit.i109, label %493

493:                                              ; preds = %buchar_assoc_value_addr.exit108
  %494 = add i64 %491, -1
  %495 = getelementptr inbounds nuw i8, ptr %486, i64 16
  %496 = getelementptr inbounds nuw i8, ptr %486, i64 8
  %497 = getelementptr inbounds nuw i8, ptr %486, i64 56
  br label %498

498:                                              ; preds = %517, %493
  %499 = phi i64 [ %489, %493 ], [ %518, %517 ]
  %500 = and i64 %499, %494
  %501 = load ptr, ptr %486, align 8, !tbaa !30
  %502 = getelementptr inbounds i8, ptr %501, i64 %500
  %503 = load i8, ptr %502, align 1, !tbaa !31
  switch i8 %503, label %517 [
    i8 0, label %.loopexit.i109
    i8 1, label %504
  ]

504:                                              ; preds = %498
  %505 = load ptr, ptr %496, align 8, !tbaa !32
  %506 = getelementptr inbounds i64, ptr %505, i64 %500
  %507 = load i64, ptr %506, align 8, !tbaa !33
  %508 = icmp eq i64 %507, %489
  br i1 %508, label %509, label %517

509:                                              ; preds = %504
  %510 = load ptr, ptr %495, align 8, !tbaa !34
  %511 = load i64, ptr %497, align 8, !tbaa !35
  %512 = mul i64 %511, %500
  %513 = getelementptr inbounds i8, ptr %510, i64 %512
  %514 = load ptr, ptr %487, align 8, !tbaa !28
  %515 = call i64 %514(i64 noundef 1, ptr noundef %513, ptr noundef nonnull %40) #26
  %516 = icmp eq i64 %515, 0
  br i1 %516, label %517, label %519

517:                                              ; preds = %509, %504, %498
  %518 = add nuw i64 %500, 1
  br label %498

519:                                              ; preds = %509
  %520 = icmp slt i64 %500, 0
  br i1 %520, label %.loopexit.i109, label %do_release.i.i

.loopexit.i109:                                   ; preds = %498, %519, %buchar_assoc_value_addr.exit108
  call fastcc void @assoc_missing_error()
  unreachable

do_release.i.i:                                   ; preds = %519
  %521 = getelementptr inbounds nuw i8, ptr %486, i64 24
  %522 = load ptr, ptr %521, align 8, !tbaa !36
  %523 = getelementptr inbounds nuw i8, ptr %486, i64 64
  %524 = load i64, ptr %523, align 8, !tbaa !37
  %525 = mul i64 %524, %500
  %526 = getelementptr inbounds i8, ptr %522, i64 %525
  %527 = load i64, ptr %526, align 4
  %528 = load ptr, ptr @grown, align 8
  %529 = getelementptr inbounds nuw i8, ptr %528, i64 32
  %530 = load i64, ptr %529, align 8, !tbaa !22
  %531 = load ptr, ptr @clone, align 8
  %532 = getelementptr inbounds nuw i8, ptr %531, i64 32
  %533 = load i64, ptr %532, align 8, !tbaa !22
  %534 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.117, i64 noundef %485) #26
  %putchar.i111 = call i32 @putchar(i32 32)
  %535 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.117, i64 noundef %527) #26
  %putchar.i112 = call i32 @putchar(i32 32)
  %536 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.117, i64 noundef %530) #26
  %putchar.i113 = call i32 @putchar(i32 32)
  %537 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.117, i64 noundef %533) #26
  %putchar.i114 = call i32 @putchar(i32 10)
  %538 = call ptr @buchar_string_from_literal(ptr nonnull @.str.lit.357, i64 1)
  %539 = call ptr @buchar_string_from_literal(ptr nonnull @.str.lit.365, i64 1)
  %540 = call ptr @buchar_assoc_new(i64 8, i64 8, ptr null, ptr null, i64 1, i64 0, ptr nonnull @__set_key_witness_string)
  store ptr %538, ptr %41, align 8
  store i64 7, ptr %42, align 8
  call void @buchar_assoc_insert(ptr nonnull %540, ptr nonnull %41, ptr nonnull %42)
  store ptr %539, ptr %43, align 8
  store i64 8, ptr %44, align 8
  call void @buchar_assoc_insert(ptr nonnull %540, ptr nonnull %43, ptr nonnull %44)
  store ptr %540, ptr @literal, align 8
  %hdr.i5.i = getelementptr i8, ptr %539, i64 -16
  %rc.i6.i = load i64, ptr %hdr.i5.i, align 4
  %rc1.i.i = add i64 %rc.i6.i, -1
  store i64 %rc1.i.i, ptr %hdr.i5.i, align 4
  %541 = icmp eq i64 %rc1.i.i, 0
  br i1 %541, label %do_free.i.i, label %do_release.i.i115

do_free.i.i:                                      ; preds = %do_release.i.i
  %tidp.i.i = getelementptr i8, ptr %539, i64 -8
  %tid.i.i = load i32, ptr %tidp.i.i, align 4
  %542 = add i32 %tid.i.i, -1
  %543 = icmp ult i32 %542, 63
  br i1 %543, label %lookup_desc.i.i, label %skip_dtor.i.i

lookup_desc.i.i:                                  ; preds = %do_free.i.i
  %idx.i.i = zext nneg i32 %tid.i.i to i64
  %slot.i.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i
  %desc.i.i = load ptr, ptr %slot.i.i, align 8
  %544 = icmp eq ptr %desc.i.i, null
  br i1 %544, label %skip_dtor.i.i, label %read_dtor.i.i

read_dtor.i.i:                                    ; preds = %lookup_desc.i.i
  %dtorp.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i, i64 16
  %dtor.i.i = load ptr, ptr %dtorp.i.i, align 8
  %545 = icmp eq ptr %dtor.i.i, null
  br i1 %545, label %skip_dtor.i.i, label %call_dtor.i.i

call_dtor.i.i:                                    ; preds = %read_dtor.i.i
  call void %dtor.i.i(ptr nonnull %539)
  br label %skip_dtor.i.i

skip_dtor.i.i:                                    ; preds = %call_dtor.i.i, %read_dtor.i.i, %lookup_desc.i.i, %do_free.i.i
  call void @free(ptr %hdr.i5.i)
  br label %do_release.i.i115

do_release.i.i115:                                ; preds = %skip_dtor.i.i, %do_release.i.i
  %hdr.i5.i116 = getelementptr i8, ptr %538, i64 -16
  %rc.i6.i117 = load i64, ptr %hdr.i5.i116, align 4
  %rc1.i.i118 = add i64 %rc.i6.i117, -1
  store i64 %rc1.i.i118, ptr %hdr.i5.i116, align 4
  %546 = icmp eq i64 %rc1.i.i118, 0
  br i1 %546, label %do_free.i.i119, label %do_release.i.i132

do_free.i.i119:                                   ; preds = %do_release.i.i115
  %tidp.i.i120 = getelementptr i8, ptr %538, i64 -8
  %tid.i.i121 = load i32, ptr %tidp.i.i120, align 4
  %547 = add i32 %tid.i.i121, -1
  %548 = icmp ult i32 %547, 63
  br i1 %548, label %lookup_desc.i.i123, label %skip_dtor.i.i122

lookup_desc.i.i123:                               ; preds = %do_free.i.i119
  %idx.i.i124 = zext nneg i32 %tid.i.i121 to i64
  %slot.i.i125 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i124
  %desc.i.i126 = load ptr, ptr %slot.i.i125, align 8
  %549 = icmp eq ptr %desc.i.i126, null
  br i1 %549, label %skip_dtor.i.i122, label %read_dtor.i.i127

read_dtor.i.i127:                                 ; preds = %lookup_desc.i.i123
  %dtorp.i.i128 = getelementptr inbounds nuw i8, ptr %desc.i.i126, i64 16
  %dtor.i.i129 = load ptr, ptr %dtorp.i.i128, align 8
  %550 = icmp eq ptr %dtor.i.i129, null
  br i1 %550, label %skip_dtor.i.i122, label %call_dtor.i.i130

call_dtor.i.i130:                                 ; preds = %read_dtor.i.i127
  call void %dtor.i.i129(ptr nonnull %538)
  br label %skip_dtor.i.i122

skip_dtor.i.i122:                                 ; preds = %call_dtor.i.i130, %read_dtor.i.i127, %lookup_desc.i.i123, %do_free.i.i119
  call void @free(ptr %hdr.i5.i116)
  br label %do_release.i.i132

do_release.i.i132:                                ; preds = %skip_dtor.i.i122, %do_release.i.i115
  %551 = call ptr @buchar_string_from_literal(ptr nonnull @.str.lit.374, i64 1)
  %552 = call ptr @buchar_string_from_literal(ptr nonnull @.str.lit.382, i64 1)
  %553 = call ptr @buchar_assoc_new(i64 8, i64 8, ptr null, ptr null, i64 1, i64 0, ptr nonnull @__set_key_witness_string)
  store ptr %551, ptr %45, align 8
  store i64 3, ptr %46, align 8
  call void @buchar_assoc_insert(ptr nonnull %553, ptr nonnull %45, ptr nonnull %46)
  store ptr %552, ptr %47, align 8
  store i64 4, ptr %48, align 8
  call void @buchar_assoc_insert(ptr nonnull %553, ptr nonnull %47, ptr nonnull %48)
  store ptr %553, ptr @explicit, align 8
  %hdr.i5.i133 = getelementptr i8, ptr %552, i64 -16
  %rc.i6.i134 = load i64, ptr %hdr.i5.i133, align 4
  %rc1.i.i135 = add i64 %rc.i6.i134, -1
  store i64 %rc1.i.i135, ptr %hdr.i5.i133, align 4
  %554 = icmp eq i64 %rc1.i.i135, 0
  br i1 %554, label %do_free.i.i136, label %do_release.i.i149

do_free.i.i136:                                   ; preds = %do_release.i.i132
  %tidp.i.i137 = getelementptr i8, ptr %552, i64 -8
  %tid.i.i138 = load i32, ptr %tidp.i.i137, align 4
  %555 = add i32 %tid.i.i138, -1
  %556 = icmp ult i32 %555, 63
  br i1 %556, label %lookup_desc.i.i140, label %skip_dtor.i.i139

lookup_desc.i.i140:                               ; preds = %do_free.i.i136
  %idx.i.i141 = zext nneg i32 %tid.i.i138 to i64
  %slot.i.i142 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i141
  %desc.i.i143 = load ptr, ptr %slot.i.i142, align 8
  %557 = icmp eq ptr %desc.i.i143, null
  br i1 %557, label %skip_dtor.i.i139, label %read_dtor.i.i144

read_dtor.i.i144:                                 ; preds = %lookup_desc.i.i140
  %dtorp.i.i145 = getelementptr inbounds nuw i8, ptr %desc.i.i143, i64 16
  %dtor.i.i146 = load ptr, ptr %dtorp.i.i145, align 8
  %558 = icmp eq ptr %dtor.i.i146, null
  br i1 %558, label %skip_dtor.i.i139, label %call_dtor.i.i147

call_dtor.i.i147:                                 ; preds = %read_dtor.i.i144
  call void %dtor.i.i146(ptr nonnull %552)
  br label %skip_dtor.i.i139

skip_dtor.i.i139:                                 ; preds = %call_dtor.i.i147, %read_dtor.i.i144, %lookup_desc.i.i140, %do_free.i.i136
  call void @free(ptr %hdr.i5.i133)
  br label %do_release.i.i149

do_release.i.i149:                                ; preds = %skip_dtor.i.i139, %do_release.i.i132
  %hdr.i5.i150 = getelementptr i8, ptr %551, i64 -16
  %rc.i6.i151 = load i64, ptr %hdr.i5.i150, align 4
  %rc1.i.i152 = add i64 %rc.i6.i151, -1
  store i64 %rc1.i.i152, ptr %hdr.i5.i150, align 4
  %559 = icmp eq i64 %rc1.i.i152, 0
  br i1 %559, label %do_free.i.i153, label %__arc_elem_witness_tuple_string_int.exit165

do_free.i.i153:                                   ; preds = %do_release.i.i149
  %tidp.i.i154 = getelementptr i8, ptr %551, i64 -8
  %tid.i.i155 = load i32, ptr %tidp.i.i154, align 4
  %560 = add i32 %tid.i.i155, -1
  %561 = icmp ult i32 %560, 63
  br i1 %561, label %lookup_desc.i.i157, label %skip_dtor.i.i156

lookup_desc.i.i157:                               ; preds = %do_free.i.i153
  %idx.i.i158 = zext nneg i32 %tid.i.i155 to i64
  %slot.i.i159 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i158
  %desc.i.i160 = load ptr, ptr %slot.i.i159, align 8
  %562 = icmp eq ptr %desc.i.i160, null
  br i1 %562, label %skip_dtor.i.i156, label %read_dtor.i.i161

read_dtor.i.i161:                                 ; preds = %lookup_desc.i.i157
  %dtorp.i.i162 = getelementptr inbounds nuw i8, ptr %desc.i.i160, i64 16
  %dtor.i.i163 = load ptr, ptr %dtorp.i.i162, align 8
  %563 = icmp eq ptr %dtor.i.i163, null
  br i1 %563, label %skip_dtor.i.i156, label %call_dtor.i.i164

call_dtor.i.i164:                                 ; preds = %read_dtor.i.i161
  call void %dtor.i.i163(ptr nonnull %551)
  br label %skip_dtor.i.i156

skip_dtor.i.i156:                                 ; preds = %call_dtor.i.i164, %read_dtor.i.i161, %lookup_desc.i.i157, %do_free.i.i153
  call void @free(ptr %hdr.i5.i150)
  br label %__arc_elem_witness_tuple_string_int.exit165

__arc_elem_witness_tuple_string_int.exit165:      ; preds = %do_release.i.i149, %skip_dtor.i.i156
  %564 = call ptr @buchar_string_from_literal(ptr nonnull @.str.lit.357, i64 1)
  %565 = load ptr, ptr @literal, align 8
  store ptr %564, ptr %49, align 8
  %566 = getelementptr inbounds nuw i8, ptr %565, i64 88
  %567 = load ptr, ptr %566, align 8, !tbaa !28
  %568 = call i64 %567(i64 noundef 0, ptr noundef nonnull %49, ptr noundef null) #26
  %569 = getelementptr inbounds nuw i8, ptr %565, i64 48
  %570 = load i64, ptr %569, align 8, !tbaa !29
  %571 = icmp eq i64 %570, 0
  br i1 %571, label %.loopexit.i166, label %572

572:                                              ; preds = %__arc_elem_witness_tuple_string_int.exit165
  %573 = add i64 %570, -1
  %574 = getelementptr inbounds nuw i8, ptr %565, i64 16
  %575 = getelementptr inbounds nuw i8, ptr %565, i64 8
  %576 = getelementptr inbounds nuw i8, ptr %565, i64 56
  br label %577

577:                                              ; preds = %596, %572
  %578 = phi i64 [ %568, %572 ], [ %597, %596 ]
  %579 = and i64 %578, %573
  %580 = load ptr, ptr %565, align 8, !tbaa !30
  %581 = getelementptr inbounds i8, ptr %580, i64 %579
  %582 = load i8, ptr %581, align 1, !tbaa !31
  switch i8 %582, label %596 [
    i8 0, label %.loopexit.i166
    i8 1, label %583
  ]

583:                                              ; preds = %577
  %584 = load ptr, ptr %575, align 8, !tbaa !32
  %585 = getelementptr inbounds i64, ptr %584, i64 %579
  %586 = load i64, ptr %585, align 8, !tbaa !33
  %587 = icmp eq i64 %586, %568
  br i1 %587, label %588, label %596

588:                                              ; preds = %583
  %589 = load ptr, ptr %574, align 8, !tbaa !34
  %590 = load i64, ptr %576, align 8, !tbaa !35
  %591 = mul i64 %590, %579
  %592 = getelementptr inbounds i8, ptr %589, i64 %591
  %593 = load ptr, ptr %566, align 8, !tbaa !28
  %594 = call i64 %593(i64 noundef 1, ptr noundef %592, ptr noundef nonnull %49) #26
  %595 = icmp eq i64 %594, 0
  br i1 %595, label %596, label %598

596:                                              ; preds = %588, %583, %577
  %597 = add nuw i64 %579, 1
  br label %577

598:                                              ; preds = %588
  %599 = icmp slt i64 %579, 0
  br i1 %599, label %.loopexit.i166, label %buchar_assoc_value_addr.exit167

.loopexit.i166:                                   ; preds = %577, %598, %__arc_elem_witness_tuple_string_int.exit165
  call fastcc void @assoc_missing_error()
  unreachable

buchar_assoc_value_addr.exit167:                  ; preds = %598
  %600 = getelementptr inbounds nuw i8, ptr %565, i64 24
  %601 = load ptr, ptr %600, align 8, !tbaa !36
  %602 = getelementptr inbounds nuw i8, ptr %565, i64 64
  %603 = load i64, ptr %602, align 8, !tbaa !37
  %604 = mul i64 %603, %579
  %605 = getelementptr inbounds i8, ptr %601, i64 %604
  %606 = load i64, ptr %605, align 4
  %607 = call ptr @buchar_string_from_literal(ptr nonnull @.str.lit.365, i64 1)
  %608 = load ptr, ptr @literal, align 8
  store ptr %607, ptr %50, align 8
  %609 = getelementptr inbounds nuw i8, ptr %608, i64 88
  %610 = load ptr, ptr %609, align 8, !tbaa !28
  %611 = call i64 %610(i64 noundef 0, ptr noundef nonnull %50, ptr noundef null) #26
  %612 = getelementptr inbounds nuw i8, ptr %608, i64 48
  %613 = load i64, ptr %612, align 8, !tbaa !29
  %614 = icmp eq i64 %613, 0
  br i1 %614, label %.loopexit.i168, label %615

615:                                              ; preds = %buchar_assoc_value_addr.exit167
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
    i8 0, label %.loopexit.i168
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
  %637 = call i64 %636(i64 noundef 1, ptr noundef %635, ptr noundef nonnull %50) #26
  %638 = icmp eq i64 %637, 0
  br i1 %638, label %639, label %641

639:                                              ; preds = %631, %626, %620
  %640 = add nuw i64 %622, 1
  br label %620

641:                                              ; preds = %631
  %642 = icmp slt i64 %622, 0
  br i1 %642, label %.loopexit.i168, label %buchar_assoc_value_addr.exit169

.loopexit.i168:                                   ; preds = %620, %641, %buchar_assoc_value_addr.exit167
  call fastcc void @assoc_missing_error()
  unreachable

buchar_assoc_value_addr.exit169:                  ; preds = %641
  %643 = getelementptr inbounds nuw i8, ptr %608, i64 24
  %644 = load ptr, ptr %643, align 8, !tbaa !36
  %645 = getelementptr inbounds nuw i8, ptr %608, i64 64
  %646 = load i64, ptr %645, align 8, !tbaa !37
  %647 = mul i64 %646, %622
  %648 = getelementptr inbounds i8, ptr %644, i64 %647
  %649 = load i64, ptr %648, align 4
  %650 = add i64 %649, %606
  %651 = call ptr @buchar_string_from_literal(ptr nonnull @.str.lit.374, i64 1)
  %652 = load ptr, ptr @explicit, align 8
  store ptr %651, ptr %51, align 8
  %653 = getelementptr inbounds nuw i8, ptr %652, i64 88
  %654 = load ptr, ptr %653, align 8, !tbaa !28
  %655 = call i64 %654(i64 noundef 0, ptr noundef nonnull %51, ptr noundef null) #26
  %656 = getelementptr inbounds nuw i8, ptr %652, i64 48
  %657 = load i64, ptr %656, align 8, !tbaa !29
  %658 = icmp eq i64 %657, 0
  br i1 %658, label %.loopexit.i170, label %659

659:                                              ; preds = %buchar_assoc_value_addr.exit169
  %660 = add i64 %657, -1
  %661 = getelementptr inbounds nuw i8, ptr %652, i64 16
  %662 = getelementptr inbounds nuw i8, ptr %652, i64 8
  %663 = getelementptr inbounds nuw i8, ptr %652, i64 56
  br label %664

664:                                              ; preds = %683, %659
  %665 = phi i64 [ %655, %659 ], [ %684, %683 ]
  %666 = and i64 %665, %660
  %667 = load ptr, ptr %652, align 8, !tbaa !30
  %668 = getelementptr inbounds i8, ptr %667, i64 %666
  %669 = load i8, ptr %668, align 1, !tbaa !31
  switch i8 %669, label %683 [
    i8 0, label %.loopexit.i170
    i8 1, label %670
  ]

670:                                              ; preds = %664
  %671 = load ptr, ptr %662, align 8, !tbaa !32
  %672 = getelementptr inbounds i64, ptr %671, i64 %666
  %673 = load i64, ptr %672, align 8, !tbaa !33
  %674 = icmp eq i64 %673, %655
  br i1 %674, label %675, label %683

675:                                              ; preds = %670
  %676 = load ptr, ptr %661, align 8, !tbaa !34
  %677 = load i64, ptr %663, align 8, !tbaa !35
  %678 = mul i64 %677, %666
  %679 = getelementptr inbounds i8, ptr %676, i64 %678
  %680 = load ptr, ptr %653, align 8, !tbaa !28
  %681 = call i64 %680(i64 noundef 1, ptr noundef %679, ptr noundef nonnull %51) #26
  %682 = icmp eq i64 %681, 0
  br i1 %682, label %683, label %685

683:                                              ; preds = %675, %670, %664
  %684 = add nuw i64 %666, 1
  br label %664

685:                                              ; preds = %675
  %686 = icmp slt i64 %666, 0
  br i1 %686, label %.loopexit.i170, label %buchar_assoc_value_addr.exit171

.loopexit.i170:                                   ; preds = %664, %685, %buchar_assoc_value_addr.exit169
  call fastcc void @assoc_missing_error()
  unreachable

buchar_assoc_value_addr.exit171:                  ; preds = %685
  %687 = getelementptr inbounds nuw i8, ptr %652, i64 24
  %688 = load ptr, ptr %687, align 8, !tbaa !36
  %689 = getelementptr inbounds nuw i8, ptr %652, i64 64
  %690 = load i64, ptr %689, align 8, !tbaa !37
  %691 = mul i64 %690, %666
  %692 = getelementptr inbounds i8, ptr %688, i64 %691
  %693 = load i64, ptr %692, align 4
  %694 = call ptr @buchar_string_from_literal(ptr nonnull @.str.lit.382, i64 1)
  %695 = load ptr, ptr @explicit, align 8
  store ptr %694, ptr %52, align 8
  %696 = getelementptr inbounds nuw i8, ptr %695, i64 88
  %697 = load ptr, ptr %696, align 8, !tbaa !28
  %698 = call i64 %697(i64 noundef 0, ptr noundef nonnull %52, ptr noundef null) #26
  %699 = getelementptr inbounds nuw i8, ptr %695, i64 48
  %700 = load i64, ptr %699, align 8, !tbaa !29
  %701 = icmp eq i64 %700, 0
  br i1 %701, label %.loopexit.i172, label %702

702:                                              ; preds = %buchar_assoc_value_addr.exit171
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
    i8 0, label %.loopexit.i172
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
  %724 = call i64 %723(i64 noundef 1, ptr noundef %722, ptr noundef nonnull %52) #26
  %725 = icmp eq i64 %724, 0
  br i1 %725, label %726, label %728

726:                                              ; preds = %718, %713, %707
  %727 = add nuw i64 %709, 1
  br label %707

728:                                              ; preds = %718
  %729 = icmp slt i64 %709, 0
  br i1 %729, label %.loopexit.i172, label %buchar_assoc_value_addr.exit173

.loopexit.i172:                                   ; preds = %707, %728, %buchar_assoc_value_addr.exit171
  call fastcc void @assoc_missing_error()
  unreachable

buchar_assoc_value_addr.exit173:                  ; preds = %728
  %730 = getelementptr inbounds nuw i8, ptr %695, i64 24
  %731 = load ptr, ptr %730, align 8, !tbaa !36
  %732 = getelementptr inbounds nuw i8, ptr %695, i64 64
  %733 = load i64, ptr %732, align 8, !tbaa !37
  %734 = mul i64 %733, %709
  %735 = getelementptr inbounds i8, ptr %731, i64 %734
  %736 = load i64, ptr %735, align 4
  %737 = add i64 %736, %693
  %738 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.117, i64 noundef %650) #26
  %putchar.i174 = call i32 @putchar(i32 32)
  %739 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.117, i64 noundef %737) #26
  %putchar.i175 = call i32 @putchar(i32 10)
  %hdr.i177 = getelementptr i8, ptr %694, i64 -16
  %rc.i178 = load i64, ptr %hdr.i177, align 4
  %rc1.i179 = add i64 %rc.i178, -1
  store i64 %rc1.i179, ptr %hdr.i177, align 4
  %740 = icmp eq i64 %rc1.i179, 0
  br i1 %740, label %do_free.i180, label %bucle_arc_release.exit192

do_free.i180:                                     ; preds = %buchar_assoc_value_addr.exit173
  %tidp.i181 = getelementptr i8, ptr %694, i64 -8
  %tid.i182 = load i32, ptr %tidp.i181, align 4
  %741 = add i32 %tid.i182, -1
  %742 = icmp ult i32 %741, 63
  br i1 %742, label %lookup_desc.i184, label %skip_dtor.i183

lookup_desc.i184:                                 ; preds = %do_free.i180
  %idx.i185 = zext nneg i32 %tid.i182 to i64
  %slot.i186 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i185
  %desc.i187 = load ptr, ptr %slot.i186, align 8
  %743 = icmp eq ptr %desc.i187, null
  br i1 %743, label %skip_dtor.i183, label %read_dtor.i188

read_dtor.i188:                                   ; preds = %lookup_desc.i184
  %dtorp.i189 = getelementptr inbounds nuw i8, ptr %desc.i187, i64 16
  %dtor.i190 = load ptr, ptr %dtorp.i189, align 8
  %744 = icmp eq ptr %dtor.i190, null
  br i1 %744, label %skip_dtor.i183, label %call_dtor.i191

call_dtor.i191:                                   ; preds = %read_dtor.i188
  call void %dtor.i190(ptr nonnull %694)
  br label %skip_dtor.i183

skip_dtor.i183:                                   ; preds = %call_dtor.i191, %read_dtor.i188, %lookup_desc.i184, %do_free.i180
  call void @free(ptr %hdr.i177)
  br label %bucle_arc_release.exit192

bucle_arc_release.exit192:                        ; preds = %buchar_assoc_value_addr.exit173, %skip_dtor.i183
  %hdr.i194 = getelementptr i8, ptr %651, i64 -16
  %rc.i195 = load i64, ptr %hdr.i194, align 4
  %rc1.i196 = add i64 %rc.i195, -1
  store i64 %rc1.i196, ptr %hdr.i194, align 4
  %745 = icmp eq i64 %rc1.i196, 0
  br i1 %745, label %do_free.i197, label %bucle_arc_release.exit209

do_free.i197:                                     ; preds = %bucle_arc_release.exit192
  %tidp.i198 = getelementptr i8, ptr %651, i64 -8
  %tid.i199 = load i32, ptr %tidp.i198, align 4
  %746 = add i32 %tid.i199, -1
  %747 = icmp ult i32 %746, 63
  br i1 %747, label %lookup_desc.i201, label %skip_dtor.i200

lookup_desc.i201:                                 ; preds = %do_free.i197
  %idx.i202 = zext nneg i32 %tid.i199 to i64
  %slot.i203 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i202
  %desc.i204 = load ptr, ptr %slot.i203, align 8
  %748 = icmp eq ptr %desc.i204, null
  br i1 %748, label %skip_dtor.i200, label %read_dtor.i205

read_dtor.i205:                                   ; preds = %lookup_desc.i201
  %dtorp.i206 = getelementptr inbounds nuw i8, ptr %desc.i204, i64 16
  %dtor.i207 = load ptr, ptr %dtorp.i206, align 8
  %749 = icmp eq ptr %dtor.i207, null
  br i1 %749, label %skip_dtor.i200, label %call_dtor.i208

call_dtor.i208:                                   ; preds = %read_dtor.i205
  call void %dtor.i207(ptr nonnull %651)
  br label %skip_dtor.i200

skip_dtor.i200:                                   ; preds = %call_dtor.i208, %read_dtor.i205, %lookup_desc.i201, %do_free.i197
  call void @free(ptr %hdr.i194)
  br label %bucle_arc_release.exit209

bucle_arc_release.exit209:                        ; preds = %bucle_arc_release.exit192, %skip_dtor.i200
  %hdr.i211 = getelementptr i8, ptr %607, i64 -16
  %rc.i212 = load i64, ptr %hdr.i211, align 4
  %rc1.i213 = add i64 %rc.i212, -1
  store i64 %rc1.i213, ptr %hdr.i211, align 4
  %750 = icmp eq i64 %rc1.i213, 0
  br i1 %750, label %do_free.i214, label %bucle_arc_release.exit226

do_free.i214:                                     ; preds = %bucle_arc_release.exit209
  %tidp.i215 = getelementptr i8, ptr %607, i64 -8
  %tid.i216 = load i32, ptr %tidp.i215, align 4
  %751 = add i32 %tid.i216, -1
  %752 = icmp ult i32 %751, 63
  br i1 %752, label %lookup_desc.i218, label %skip_dtor.i217

lookup_desc.i218:                                 ; preds = %do_free.i214
  %idx.i219 = zext nneg i32 %tid.i216 to i64
  %slot.i220 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i219
  %desc.i221 = load ptr, ptr %slot.i220, align 8
  %753 = icmp eq ptr %desc.i221, null
  br i1 %753, label %skip_dtor.i217, label %read_dtor.i222

read_dtor.i222:                                   ; preds = %lookup_desc.i218
  %dtorp.i223 = getelementptr inbounds nuw i8, ptr %desc.i221, i64 16
  %dtor.i224 = load ptr, ptr %dtorp.i223, align 8
  %754 = icmp eq ptr %dtor.i224, null
  br i1 %754, label %skip_dtor.i217, label %call_dtor.i225

call_dtor.i225:                                   ; preds = %read_dtor.i222
  call void %dtor.i224(ptr nonnull %607)
  br label %skip_dtor.i217

skip_dtor.i217:                                   ; preds = %call_dtor.i225, %read_dtor.i222, %lookup_desc.i218, %do_free.i214
  call void @free(ptr %hdr.i211)
  br label %bucle_arc_release.exit226

bucle_arc_release.exit226:                        ; preds = %bucle_arc_release.exit209, %skip_dtor.i217
  %hdr.i228 = getelementptr i8, ptr %564, i64 -16
  %rc.i229 = load i64, ptr %hdr.i228, align 4
  %rc1.i230 = add i64 %rc.i229, -1
  store i64 %rc1.i230, ptr %hdr.i228, align 4
  %755 = icmp eq i64 %rc1.i230, 0
  br i1 %755, label %do_free.i231, label %bucle_arc_release.exit243

do_free.i231:                                     ; preds = %bucle_arc_release.exit226
  %tidp.i232 = getelementptr i8, ptr %564, i64 -8
  %tid.i233 = load i32, ptr %tidp.i232, align 4
  %756 = add i32 %tid.i233, -1
  %757 = icmp ult i32 %756, 63
  br i1 %757, label %lookup_desc.i235, label %skip_dtor.i234

lookup_desc.i235:                                 ; preds = %do_free.i231
  %idx.i236 = zext nneg i32 %tid.i233 to i64
  %slot.i237 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i236
  %desc.i238 = load ptr, ptr %slot.i237, align 8
  %758 = icmp eq ptr %desc.i238, null
  br i1 %758, label %skip_dtor.i234, label %read_dtor.i239

read_dtor.i239:                                   ; preds = %lookup_desc.i235
  %dtorp.i240 = getelementptr inbounds nuw i8, ptr %desc.i238, i64 16
  %dtor.i241 = load ptr, ptr %dtorp.i240, align 8
  %759 = icmp eq ptr %dtor.i241, null
  br i1 %759, label %skip_dtor.i234, label %call_dtor.i242

call_dtor.i242:                                   ; preds = %read_dtor.i239
  call void %dtor.i241(ptr nonnull %564)
  br label %skip_dtor.i234

skip_dtor.i234:                                   ; preds = %call_dtor.i242, %read_dtor.i239, %lookup_desc.i235, %do_free.i231
  call void @free(ptr %hdr.i228)
  br label %bucle_arc_release.exit243

bucle_arc_release.exit243:                        ; preds = %bucle_arc_release.exit226, %skip_dtor.i234
  %760 = load ptr, ptr @literal, align 8
  %761 = getelementptr inbounds nuw i8, ptr %760, i64 48
  %762 = load i64, ptr %761, align 8, !tbaa !29
  %763 = icmp sgt i64 %762, 0
  br i1 %763, label %764, label %buchar_assoc_clear.exit

764:                                              ; preds = %bucle_arc_release.exit243
  %765 = getelementptr inbounds nuw i8, ptr %760, i64 72
  %766 = getelementptr inbounds nuw i8, ptr %760, i64 16
  %767 = getelementptr inbounds nuw i8, ptr %760, i64 56
  %768 = getelementptr inbounds nuw i8, ptr %760, i64 80
  %769 = getelementptr inbounds nuw i8, ptr %760, i64 24
  %770 = getelementptr inbounds nuw i8, ptr %760, i64 64
  br label %773

771:                                              ; preds = %792
  %772 = icmp sgt i64 %793, 0
  br i1 %772, label %796, label %buchar_assoc_clear.exit

773:                                              ; preds = %792, %764
  %774 = phi i64 [ %762, %764 ], [ %793, %792 ]
  %775 = phi i64 [ 0, %764 ], [ %794, %792 ]
  %776 = load ptr, ptr %760, align 8, !tbaa !30
  %777 = getelementptr inbounds nuw i8, ptr %776, i64 %775
  %778 = load i8, ptr %777, align 1, !tbaa !31
  %779 = icmp eq i8 %778, 1
  br i1 %779, label %780, label %792

780:                                              ; preds = %773
  %781 = load ptr, ptr %765, align 8, !tbaa !40
  %.not.i.i = icmp eq ptr %781, null
  br i1 %.not.i.i, label %buchar_arc_elem_release.exit.i, label %do.i.i

do.i.i:                                           ; preds = %780
  %782 = load ptr, ptr %766, align 8, !tbaa !34
  %783 = load i64, ptr %767, align 8, !tbaa !35
  %784 = mul i64 %783, %775
  %785 = getelementptr inbounds i8, ptr %782, i64 %784
  call void %781(i64 2, ptr %785) #26
  br label %buchar_arc_elem_release.exit.i

buchar_arc_elem_release.exit.i:                   ; preds = %do.i.i, %780
  %786 = load ptr, ptr %768, align 8, !tbaa !41
  %.not.i3.i = icmp eq ptr %786, null
  br i1 %.not.i3.i, label %buchar_arc_elem_release.exit5.i, label %do.i4.i

do.i4.i:                                          ; preds = %buchar_arc_elem_release.exit.i
  %787 = load ptr, ptr %769, align 8, !tbaa !36
  %788 = load i64, ptr %770, align 8, !tbaa !37
  %789 = mul i64 %788, %775
  %790 = getelementptr inbounds i8, ptr %787, i64 %789
  call void %786(i64 2, ptr %790) #26
  br label %buchar_arc_elem_release.exit5.i

buchar_arc_elem_release.exit5.i:                  ; preds = %do.i4.i, %buchar_arc_elem_release.exit.i
  %791 = load i64, ptr %761, align 8, !tbaa !29
  br label %792

792:                                              ; preds = %buchar_arc_elem_release.exit5.i, %773
  %793 = phi i64 [ %774, %773 ], [ %791, %buchar_arc_elem_release.exit5.i ]
  %794 = add nuw nsw i64 %775, 1
  %795 = icmp slt i64 %794, %793
  br i1 %795, label %773, label %771, !llvm.loop !42

796:                                              ; preds = %771
  %797 = load ptr, ptr %760, align 8, !tbaa !30
  call void @llvm.memset.p0.i64(ptr align 1 %797, i8 0, i64 %793, i1 false)
  %798 = getelementptr inbounds nuw i8, ptr %760, i64 8
  %799 = load ptr, ptr %798, align 8, !tbaa !32
  %800 = load i64, ptr %761, align 8, !tbaa !29
  %801 = shl i64 %800, 3
  call void @llvm.memset.p0.i64(ptr align 1 %799, i8 0, i64 %801, i1 false)
  br label %buchar_assoc_clear.exit

buchar_assoc_clear.exit:                          ; preds = %bucle_arc_release.exit243, %771, %796
  %802 = getelementptr inbounds nuw i8, ptr %760, i64 32
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %802, i8 0, i64 16, i1 false)
  %803 = load ptr, ptr @literal, align 8
  %804 = getelementptr inbounds nuw i8, ptr %803, i64 32
  %805 = load i64, ptr %804, align 8, !tbaa !22
  %806 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.117, i64 noundef %805) #26
  %putchar.i244 = call i32 @putchar(i32 10)
  %807 = load ptr, ptr @values, align 8
  %808 = icmp eq ptr %807, null
  br i1 %808, label %bucle_arc_release.exit261, label %do_release.i245

do_release.i245:                                  ; preds = %buchar_assoc_clear.exit
  %hdr.i246 = getelementptr i8, ptr %807, i64 -16
  %rc.i247 = load i64, ptr %hdr.i246, align 4
  %rc1.i248 = add i64 %rc.i247, -1
  store i64 %rc1.i248, ptr %hdr.i246, align 4
  %809 = icmp eq i64 %rc1.i248, 0
  br i1 %809, label %do_free.i249, label %bucle_arc_release.exit261

do_free.i249:                                     ; preds = %do_release.i245
  %tidp.i250 = getelementptr i8, ptr %807, i64 -8
  %tid.i251 = load i32, ptr %tidp.i250, align 4
  %810 = add i32 %tid.i251, -1
  %811 = icmp ult i32 %810, 63
  br i1 %811, label %lookup_desc.i253, label %skip_dtor.i252

lookup_desc.i253:                                 ; preds = %do_free.i249
  %idx.i254 = zext nneg i32 %tid.i251 to i64
  %slot.i255 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i254
  %desc.i256 = load ptr, ptr %slot.i255, align 8
  %812 = icmp eq ptr %desc.i256, null
  br i1 %812, label %skip_dtor.i252, label %read_dtor.i257

read_dtor.i257:                                   ; preds = %lookup_desc.i253
  %dtorp.i258 = getelementptr inbounds nuw i8, ptr %desc.i256, i64 16
  %dtor.i259 = load ptr, ptr %dtorp.i258, align 8
  %813 = icmp eq ptr %dtor.i259, null
  br i1 %813, label %skip_dtor.i252, label %call_dtor.i260

call_dtor.i260:                                   ; preds = %read_dtor.i257
  call void %dtor.i259(ptr nonnull %807)
  br label %skip_dtor.i252

skip_dtor.i252:                                   ; preds = %call_dtor.i260, %read_dtor.i257, %lookup_desc.i253, %do_free.i249
  call void @free(ptr %hdr.i246)
  br label %bucle_arc_release.exit261

bucle_arc_release.exit261:                        ; preds = %buchar_assoc_clear.exit, %do_release.i245, %skip_dtor.i252
  %814 = load ptr, ptr @grown, align 8
  %815 = icmp eq ptr %814, null
  br i1 %815, label %bucle_arc_release.exit278, label %do_release.i262

do_release.i262:                                  ; preds = %bucle_arc_release.exit261
  %hdr.i263 = getelementptr i8, ptr %814, i64 -16
  %rc.i264 = load i64, ptr %hdr.i263, align 4
  %rc1.i265 = add i64 %rc.i264, -1
  store i64 %rc1.i265, ptr %hdr.i263, align 4
  %816 = icmp eq i64 %rc1.i265, 0
  br i1 %816, label %do_free.i266, label %bucle_arc_release.exit278

do_free.i266:                                     ; preds = %do_release.i262
  %tidp.i267 = getelementptr i8, ptr %814, i64 -8
  %tid.i268 = load i32, ptr %tidp.i267, align 4
  %817 = add i32 %tid.i268, -1
  %818 = icmp ult i32 %817, 63
  br i1 %818, label %lookup_desc.i270, label %skip_dtor.i269

lookup_desc.i270:                                 ; preds = %do_free.i266
  %idx.i271 = zext nneg i32 %tid.i268 to i64
  %slot.i272 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i271
  %desc.i273 = load ptr, ptr %slot.i272, align 8
  %819 = icmp eq ptr %desc.i273, null
  br i1 %819, label %skip_dtor.i269, label %read_dtor.i274

read_dtor.i274:                                   ; preds = %lookup_desc.i270
  %dtorp.i275 = getelementptr inbounds nuw i8, ptr %desc.i273, i64 16
  %dtor.i276 = load ptr, ptr %dtorp.i275, align 8
  %820 = icmp eq ptr %dtor.i276, null
  br i1 %820, label %skip_dtor.i269, label %call_dtor.i277

call_dtor.i277:                                   ; preds = %read_dtor.i274
  call void %dtor.i276(ptr nonnull %814)
  br label %skip_dtor.i269

skip_dtor.i269:                                   ; preds = %call_dtor.i277, %read_dtor.i274, %lookup_desc.i270, %do_free.i266
  call void @free(ptr %hdr.i263)
  br label %bucle_arc_release.exit278

bucle_arc_release.exit278:                        ; preds = %bucle_arc_release.exit261, %do_release.i262, %skip_dtor.i269
  %821 = load ptr, ptr @clone, align 8
  %822 = icmp eq ptr %821, null
  br i1 %822, label %bucle_arc_release.exit295, label %do_release.i279

do_release.i279:                                  ; preds = %bucle_arc_release.exit278
  %hdr.i280 = getelementptr i8, ptr %821, i64 -16
  %rc.i281 = load i64, ptr %hdr.i280, align 4
  %rc1.i282 = add i64 %rc.i281, -1
  store i64 %rc1.i282, ptr %hdr.i280, align 4
  %823 = icmp eq i64 %rc1.i282, 0
  br i1 %823, label %do_free.i283, label %bucle_arc_release.exit295

do_free.i283:                                     ; preds = %do_release.i279
  %tidp.i284 = getelementptr i8, ptr %821, i64 -8
  %tid.i285 = load i32, ptr %tidp.i284, align 4
  %824 = add i32 %tid.i285, -1
  %825 = icmp ult i32 %824, 63
  br i1 %825, label %lookup_desc.i287, label %skip_dtor.i286

lookup_desc.i287:                                 ; preds = %do_free.i283
  %idx.i288 = zext nneg i32 %tid.i285 to i64
  %slot.i289 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i288
  %desc.i290 = load ptr, ptr %slot.i289, align 8
  %826 = icmp eq ptr %desc.i290, null
  br i1 %826, label %skip_dtor.i286, label %read_dtor.i291

read_dtor.i291:                                   ; preds = %lookup_desc.i287
  %dtorp.i292 = getelementptr inbounds nuw i8, ptr %desc.i290, i64 16
  %dtor.i293 = load ptr, ptr %dtorp.i292, align 8
  %827 = icmp eq ptr %dtor.i293, null
  br i1 %827, label %skip_dtor.i286, label %call_dtor.i294

call_dtor.i294:                                   ; preds = %read_dtor.i291
  call void %dtor.i293(ptr nonnull %821)
  br label %skip_dtor.i286

skip_dtor.i286:                                   ; preds = %call_dtor.i294, %read_dtor.i291, %lookup_desc.i287, %do_free.i283
  call void @free(ptr %hdr.i280)
  br label %bucle_arc_release.exit295

bucle_arc_release.exit295:                        ; preds = %bucle_arc_release.exit278, %do_release.i279, %skip_dtor.i286
  %828 = load ptr, ptr @literal, align 8
  %829 = icmp eq ptr %828, null
  br i1 %829, label %bucle_arc_release.exit312, label %do_release.i296

do_release.i296:                                  ; preds = %bucle_arc_release.exit295
  %hdr.i297 = getelementptr i8, ptr %828, i64 -16
  %rc.i298 = load i64, ptr %hdr.i297, align 4
  %rc1.i299 = add i64 %rc.i298, -1
  store i64 %rc1.i299, ptr %hdr.i297, align 4
  %830 = icmp eq i64 %rc1.i299, 0
  br i1 %830, label %do_free.i300, label %bucle_arc_release.exit312

do_free.i300:                                     ; preds = %do_release.i296
  %tidp.i301 = getelementptr i8, ptr %828, i64 -8
  %tid.i302 = load i32, ptr %tidp.i301, align 4
  %831 = add i32 %tid.i302, -1
  %832 = icmp ult i32 %831, 63
  br i1 %832, label %lookup_desc.i304, label %skip_dtor.i303

lookup_desc.i304:                                 ; preds = %do_free.i300
  %idx.i305 = zext nneg i32 %tid.i302 to i64
  %slot.i306 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i305
  %desc.i307 = load ptr, ptr %slot.i306, align 8
  %833 = icmp eq ptr %desc.i307, null
  br i1 %833, label %skip_dtor.i303, label %read_dtor.i308

read_dtor.i308:                                   ; preds = %lookup_desc.i304
  %dtorp.i309 = getelementptr inbounds nuw i8, ptr %desc.i307, i64 16
  %dtor.i310 = load ptr, ptr %dtorp.i309, align 8
  %834 = icmp eq ptr %dtor.i310, null
  br i1 %834, label %skip_dtor.i303, label %call_dtor.i311

call_dtor.i311:                                   ; preds = %read_dtor.i308
  call void %dtor.i310(ptr nonnull %828)
  br label %skip_dtor.i303

skip_dtor.i303:                                   ; preds = %call_dtor.i311, %read_dtor.i308, %lookup_desc.i304, %do_free.i300
  call void @free(ptr %hdr.i297)
  br label %bucle_arc_release.exit312

bucle_arc_release.exit312:                        ; preds = %bucle_arc_release.exit295, %do_release.i296, %skip_dtor.i303
  %835 = load ptr, ptr @explicit, align 8
  %836 = icmp eq ptr %835, null
  br i1 %836, label %bucle_arc_release.exit329, label %do_release.i313

do_release.i313:                                  ; preds = %bucle_arc_release.exit312
  %hdr.i314 = getelementptr i8, ptr %835, i64 -16
  %rc.i315 = load i64, ptr %hdr.i314, align 4
  %rc1.i316 = add i64 %rc.i315, -1
  store i64 %rc1.i316, ptr %hdr.i314, align 4
  %837 = icmp eq i64 %rc1.i316, 0
  br i1 %837, label %do_free.i317, label %bucle_arc_release.exit329

do_free.i317:                                     ; preds = %do_release.i313
  %tidp.i318 = getelementptr i8, ptr %835, i64 -8
  %tid.i319 = load i32, ptr %tidp.i318, align 4
  %838 = add i32 %tid.i319, -1
  %839 = icmp ult i32 %838, 63
  br i1 %839, label %lookup_desc.i321, label %skip_dtor.i320

lookup_desc.i321:                                 ; preds = %do_free.i317
  %idx.i322 = zext nneg i32 %tid.i319 to i64
  %slot.i323 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i322
  %desc.i324 = load ptr, ptr %slot.i323, align 8
  %840 = icmp eq ptr %desc.i324, null
  br i1 %840, label %skip_dtor.i320, label %read_dtor.i325

read_dtor.i325:                                   ; preds = %lookup_desc.i321
  %dtorp.i326 = getelementptr inbounds nuw i8, ptr %desc.i324, i64 16
  %dtor.i327 = load ptr, ptr %dtorp.i326, align 8
  %841 = icmp eq ptr %dtor.i327, null
  br i1 %841, label %skip_dtor.i320, label %call_dtor.i328

call_dtor.i328:                                   ; preds = %read_dtor.i325
  call void %dtor.i327(ptr nonnull %835)
  br label %skip_dtor.i320

skip_dtor.i320:                                   ; preds = %call_dtor.i328, %read_dtor.i325, %lookup_desc.i321, %do_free.i317
  call void @free(ptr %hdr.i314)
  br label %bucle_arc_release.exit329

bucle_arc_release.exit329:                        ; preds = %bucle_arc_release.exit312, %do_release.i313, %skip_dtor.i320
  ret i64 0
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read)
define i64 @__set_key_witness_int(i64 %0, ptr readonly captures(none) %1, ptr readonly captures(none) %2) #0 {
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

; Function Attrs: nofree nounwind
define void @write_newline() local_unnamed_addr #1 {
entry:
  %putchar = tail call i32 @putchar(i32 10)
  ret void
}

define void @__arc_elem_witness_tuple_string_int(i64 %0, ptr readonly captures(none) %1) local_unnamed_addr {
entry:
  %2 = load ptr, ptr %1, align 8
  %3 = icmp eq ptr %2, null
  switch i64 %0, label %copyin [
    i64 2, label %destroy
    i64 1, label %retain
  ]

common.ret:                                       ; preds = %skip_dtor.i, %do_release.i, %destroy, %do_retain.i1, %retain, %do_retain.i, %copyin
  ret void

copyin:                                           ; preds = %entry
  br i1 %3, label %common.ret, label %do_retain.i

do_retain.i:                                      ; preds = %copyin
  %hdr.i = getelementptr i8, ptr %2, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 4
  %4 = add i64 %rc.i, 1
  store i64 %4, ptr %hdr.i, align 4
  br label %common.ret

retain:                                           ; preds = %entry
  br i1 %3, label %common.ret, label %do_retain.i1

do_retain.i1:                                     ; preds = %retain
  %hdr.i2 = getelementptr i8, ptr %2, i64 -16
  %rc.i3 = load i64, ptr %hdr.i2, align 4
  %5 = add i64 %rc.i3, 1
  store i64 %5, ptr %hdr.i2, align 4
  br label %common.ret

destroy:                                          ; preds = %entry
  br i1 %3, label %common.ret, label %do_release.i

do_release.i:                                     ; preds = %destroy
  %hdr.i5 = getelementptr i8, ptr %2, i64 -16
  %rc.i6 = load i64, ptr %hdr.i5, align 4
  %rc1.i = add i64 %rc.i6, -1
  store i64 %rc1.i, ptr %hdr.i5, align 4
  %6 = icmp eq i64 %rc1.i, 0
  br i1 %6, label %do_free.i, label %common.ret

do_free.i:                                        ; preds = %do_release.i
  %tidp.i = getelementptr i8, ptr %2, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %7 = add i32 %tid.i, -1
  %8 = icmp ult i32 %7, 63
  br i1 %8, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %9 = icmp eq ptr %desc.i, null
  br i1 %9, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %10 = icmp eq ptr %dtor.i, null
  br i1 %10, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %2)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @free(ptr %hdr.i5)
  br label %common.ret
}

; Function Attrs: nofree norecurse nounwind memory(read, inaccessiblemem: write, target_mem0: none, target_mem1: none)
define i64 @__set_key_witness_string(i64 %0, ptr readonly captures(none) %1, ptr readonly captures(none) %2) #2 {
entry:
  %3 = icmp eq i64 %0, 1
  %4 = load ptr, ptr %1, align 8
  br i1 %3, label %eq, label %hash

common.ret:                                       ; preds = %64, %eq, %buchar_string_hash.exit
  %common.ret.op = phi i64 [ %59, %buchar_string_hash.exit ], [ %71, %64 ], [ 0, %eq ]
  ret i64 %common.ret.op

hash:                                             ; preds = %entry
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 16
  %6 = load ptr, ptr %5, align 8, !tbaa !38
  %7 = load i64, ptr %4, align 8, !tbaa !44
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
  br i1 %38, label %39, label %14, !llvm.loop !45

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
  br i1 %56, label %buchar_string_hash.exit, label %45, !llvm.loop !46

buchar_string_hash.exit:                          ; preds = %45, %hash, %39
  %57 = phi i64 [ -3750763034362895579, %hash ], [ %36, %39 ], [ %53, %45 ]
  %58 = xor i64 %57, -3750763034362895579
  %59 = mul i64 %58, 1099511628211
  br label %common.ret

eq:                                               ; preds = %entry
  %60 = load ptr, ptr %2, align 8
  %61 = load i64, ptr %4, align 8, !tbaa !44
  %62 = load i64, ptr %60, align 8, !tbaa !44
  %63 = icmp eq i64 %61, %62
  br i1 %63, label %64, label %common.ret

64:                                               ; preds = %eq
  %65 = getelementptr inbounds nuw i8, ptr %4, i64 16
  %66 = load ptr, ptr %65, align 8, !tbaa !38
  %67 = getelementptr inbounds nuw i8, ptr %60, i64 16
  %68 = load ptr, ptr %67, align 8, !tbaa !38
  %69 = tail call i32 @memcmp(ptr noundef %66, ptr noundef %68, i64 noundef %61)
  %70 = icmp eq i32 %69, 0
  %71 = zext i1 %70 to i64
  br label %common.ret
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

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define ptr @bucle_arc_retain(ptr returned captures(address_is_null, ret: address, provenance) %0) local_unnamed_addr #3 {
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
declare dso_local noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #4

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_i64_noeol(i64 noundef %0) local_unnamed_addr #5 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.117, i64 noundef %0) #26
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_f64_noeol(double noundef %0) local_unnamed_addr #5 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.134, double noundef %0) #26
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_bool_noeol(i1 noundef zeroext %0) local_unnamed_addr #5 {
  %2 = select i1 %0, ptr @.str.3, ptr @.str.4
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.116, ptr noundef nonnull %2) #26
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_sep() local_unnamed_addr #5 {
  %putchar = tail call i32 @putchar(i32 32)
  ret void
}

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #6

; Function Attrs: mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define internal void @buchar_string_arc_destructor(ptr noundef readonly captures(none) %0) #7 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !38
  tail call void @free(ptr noundef %3)
  ret void
}

; Function Attrs: mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local void @free(ptr allocptr noundef captures(none)) local_unnamed_addr #8

; Function Attrs: nofree nounwind
define dso_local range(i32 0, 64) i32 @bucle_arc_register_type(ptr noundef %0) local_unnamed_addr #4 {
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

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem0: none, target_mem1: none)
define dso_local noalias noundef ptr @bucle_arc_alloc(i32 noundef %0) local_unnamed_addr #9 {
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
declare i64 @llvm.umax.i64(i64, i64) #10

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #11

; Function Attrs: nofree nounwind uwtable
define dso_local noundef nonnull ptr @buchar_string_from_literal(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #12 {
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.40) #26
  unreachable

19:                                               ; preds = %bucle_arc_alloc.exit.i
  %20 = getelementptr i8, ptr %hdr.i.i, i64 24
  store i64 %1, ptr %20, align 8, !tbaa !48
  %21 = add i64 %1, 1
  %22 = icmp slt i64 %21, 0
  br i1 %22, label %23, label %24

23:                                               ; preds = %19
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.40, i64 noundef %21) #26
  unreachable

24:                                               ; preds = %19
  %25 = tail call i64 @llvm.umax.i64(i64 %21, i64 1)
  %26 = tail call ptr @malloc(i64 noundef %25) #27
  %27 = icmp eq ptr %26, null
  br i1 %27, label %28, label %buchar_string_alloc.exit

28:                                               ; preds = %24
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.40) #26
  unreachable

buchar_string_alloc.exit:                         ; preds = %24
  %29 = getelementptr i8, ptr %hdr.i.i, i64 32
  store ptr %26, ptr %29, align 8, !tbaa !38
  store i8 0, ptr %26, align 1, !tbaa !31
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %26, ptr align 1 %0, i64 %1, i1 false)
  %30 = getelementptr inbounds i8, ptr %26, i64 %1
  store i8 0, ptr %30, align 1, !tbaa !31
  store i64 %1, ptr %payload.i.i, align 8, !tbaa !44
  ret ptr %payload.i.i
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #13

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i64 0, 2) i64 @buchar_string_eq(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #14 {
  %3 = load i64, ptr %0, align 8, !tbaa !44
  %4 = load i64, ptr %1, align 8, !tbaa !44
  %5 = icmp eq i64 %3, %4
  br i1 %5, label %6, label %14

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %8 = load ptr, ptr %7, align 8, !tbaa !38
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %10 = load ptr, ptr %9, align 8, !tbaa !38
  %11 = tail call i32 @memcmp(ptr noundef %8, ptr noundef %10, i64 noundef %3)
  %12 = icmp eq i32 %11, 0
  %13 = zext i1 %12 to i64
  br label %14

14:                                               ; preds = %2, %6
  %15 = phi i64 [ %13, %6 ], [ 0, %2 ]
  ret i64 %15
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare dso_local i32 @memcmp(ptr noundef captures(none), ptr noundef captures(none), i64 noundef) local_unnamed_addr #15

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write)
declare void @llvm.assume(i1 noundef) #16

; Function Attrs: nofree norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i64 @buchar_string_hash(ptr noundef readonly captures(none) %0) local_unnamed_addr #17 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !38
  %4 = load i64, ptr %0, align 8, !tbaa !44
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
  br i1 %35, label %36, label %11, !llvm.loop !45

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
  br i1 %53, label %.loopexit, label %42, !llvm.loop !46

.loopexit:                                        ; preds = %42, %36, %1
  %54 = phi i64 [ -3750763034362895579, %1 ], [ %33, %36 ], [ %50, %42 ]
  ret i64 %54
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_string_noeol(ptr noundef readonly captures(none) %0) local_unnamed_addr #5 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !38
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.116, ptr noundef %3) #26
  ret void
}

; Function Attrs: nounwind uwtable
define internal void @buchar_dynarray_arc_destructor(ptr noundef readonly captures(none) %0) #18 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %3 = load ptr, ptr %2, align 8, !tbaa !49
  %4 = load ptr, ptr %0, align 8, !tbaa !51
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %6 = load i64, ptr %5, align 8, !tbaa !52
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %8 = load i64, ptr %7, align 8, !tbaa !53
  %.not.i = icmp ne ptr %3, null
  %9 = icmp sgt i64 %6, 0
  %or.cond.i = and i1 %.not.i, %9
  br i1 %or.cond.i, label %body.i, label %buchar_arc_elems_release_n.exit

body.i:                                           ; preds = %1, %body.i
  %j1.i = phi i64 [ %11, %body.i ], [ 0, %1 ]
  %10 = mul i64 %j1.i, %8
  %slot.i = getelementptr i8, ptr %4, i64 %10
  tail call void %3(i64 2, ptr %slot.i) #26
  %11 = add nuw nsw i64 %j1.i, 1
  %exitcond.not.i = icmp eq i64 %11, %6
  br i1 %exitcond.not.i, label %buchar_arc_elems_release_n.exit.loopexit, label %body.i

buchar_arc_elems_release_n.exit.loopexit:         ; preds = %body.i
  %.pre = load ptr, ptr %0, align 8, !tbaa !51
  br label %buchar_arc_elems_release_n.exit

buchar_arc_elems_release_n.exit:                  ; preds = %buchar_arc_elems_release_n.exit.loopexit, %1
  %12 = phi ptr [ %.pre, %buchar_arc_elems_release_n.exit.loopexit ], [ %4, %1 ]
  tail call void @free(ptr noundef %12)
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %14 = load ptr, ptr %13, align 8, !tbaa !54
  tail call void @free(ptr noundef %14)
  ret void
}

; Function Attrs: nounwind uwtable
define internal void @buchar_list_arc_destructor(ptr noundef readonly captures(none) %0) #18 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %3 = load ptr, ptr %2, align 8, !tbaa !55
  %4 = load ptr, ptr %0, align 8, !tbaa !57
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %6 = load i64, ptr %5, align 8, !tbaa !58
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %8 = load i64, ptr %7, align 8, !tbaa !59
  %.not.i = icmp ne ptr %3, null
  %9 = icmp sgt i64 %6, 0
  %or.cond.i = and i1 %.not.i, %9
  br i1 %or.cond.i, label %body.i, label %buchar_arc_elems_release_n.exit

body.i:                                           ; preds = %1, %body.i
  %j1.i = phi i64 [ %11, %body.i ], [ 0, %1 ]
  %10 = mul i64 %j1.i, %8
  %slot.i = getelementptr i8, ptr %4, i64 %10
  tail call void %3(i64 2, ptr %slot.i) #26
  %11 = add nuw nsw i64 %j1.i, 1
  %exitcond.not.i = icmp eq i64 %11, %6
  br i1 %exitcond.not.i, label %buchar_arc_elems_release_n.exit.loopexit, label %body.i

buchar_arc_elems_release_n.exit.loopexit:         ; preds = %body.i
  %.pre = load ptr, ptr %0, align 8, !tbaa !57
  br label %buchar_arc_elems_release_n.exit

buchar_arc_elems_release_n.exit:                  ; preds = %buchar_arc_elems_release_n.exit.loopexit, %1
  %12 = phi ptr [ %.pre, %buchar_arc_elems_release_n.exit.loopexit ], [ %4, %1 ]
  tail call void @free(ptr noundef %12)
  ret void
}

; Function Attrs: nounwind uwtable
define internal void @buchar_set_arc_destructor(ptr noundef readonly captures(none) %0) #18 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %3 = load i64, ptr %2, align 8, !tbaa !60
  %4 = add i64 %3, 7
  %5 = and i64 %4, -8
  %6 = add i64 %5, 16
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %8 = load i64, ptr %7, align 8, !tbaa !62
  %9 = icmp sgt i64 %8, 0
  br i1 %9, label %10, label %.loopexit

10:                                               ; preds = %1
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 40
  br label %13

.loopexit:                                        ; preds = %buchar_arc_elem_release.exit, %1
  %12 = load ptr, ptr %0, align 8, !tbaa !63
  tail call void @free(ptr noundef %12)
  ret void

13:                                               ; preds = %10, %buchar_arc_elem_release.exit
  %14 = phi i64 [ %8, %10 ], [ %25, %buchar_arc_elem_release.exit ]
  %15 = phi i64 [ %8, %10 ], [ %26, %buchar_arc_elem_release.exit ]
  %16 = phi i64 [ 0, %10 ], [ %27, %buchar_arc_elem_release.exit ]
  %17 = load ptr, ptr %0, align 8, !tbaa !63
  %18 = mul i64 %16, %6
  %19 = getelementptr inbounds i8, ptr %17, i64 %18
  %20 = load i8, ptr %19, align 1, !tbaa !31
  %21 = icmp eq i8 %20, 1
  br i1 %21, label %22, label %buchar_arc_elem_release.exit

22:                                               ; preds = %13
  %23 = load ptr, ptr %11, align 8, !tbaa !64
  %.not.i = icmp eq ptr %23, null
  br i1 %.not.i, label %buchar_arc_elem_release.exit, label %do.i

do.i:                                             ; preds = %22
  %24 = getelementptr inbounds nuw i8, ptr %19, i64 16
  tail call void %23(i64 2, ptr nonnull %24) #26
  %.pre = load i64, ptr %7, align 8, !tbaa !62
  br label %buchar_arc_elem_release.exit

buchar_arc_elem_release.exit:                     ; preds = %do.i, %22, %13
  %25 = phi i64 [ %14, %13 ], [ %14, %22 ], [ %.pre, %do.i ]
  %26 = phi i64 [ %15, %13 ], [ %14, %22 ], [ %.pre, %do.i ]
  %27 = add nuw nsw i64 %16, 1
  %28 = icmp slt i64 %27, %26
  br i1 %28, label %13, label %.loopexit, !llvm.loop !65
}

; Function Attrs: nounwind uwtable
define internal void @buchar_assoc_arc_destructor(ptr noundef readonly captures(none) %0) #18 {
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
  %18 = load ptr, ptr %17, align 8, !tbaa !36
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
  %27 = load ptr, ptr %6, align 8, !tbaa !40
  %.not.i = icmp eq ptr %27, null
  br i1 %.not.i, label %buchar_arc_elem_release.exit, label %do.i

do.i:                                             ; preds = %26
  %28 = load ptr, ptr %7, align 8, !tbaa !34
  %29 = load i64, ptr %8, align 8, !tbaa !35
  %30 = mul i64 %29, %21
  %31 = getelementptr inbounds i8, ptr %28, i64 %30
  tail call void %27(i64 2, ptr %31) #26
  br label %buchar_arc_elem_release.exit

buchar_arc_elem_release.exit:                     ; preds = %26, %do.i
  %32 = load ptr, ptr %9, align 8, !tbaa !41
  %.not.i3 = icmp eq ptr %32, null
  br i1 %.not.i3, label %buchar_arc_elem_release.exit5, label %do.i4

do.i4:                                            ; preds = %buchar_arc_elem_release.exit
  %33 = load ptr, ptr %10, align 8, !tbaa !36
  %34 = load i64, ptr %11, align 8, !tbaa !37
  %35 = mul i64 %34, %21
  %36 = getelementptr inbounds i8, ptr %33, i64 %35
  tail call void %32(i64 2, ptr %36) #26
  br label %buchar_arc_elem_release.exit5

buchar_arc_elem_release.exit5:                    ; preds = %buchar_arc_elem_release.exit, %do.i4
  %37 = load i64, ptr %2, align 8, !tbaa !29
  br label %38

38:                                               ; preds = %19, %buchar_arc_elem_release.exit5
  %39 = phi i64 [ %20, %19 ], [ %37, %buchar_arc_elem_release.exit5 ]
  %40 = add nuw nsw i64 %21, 1
  %41 = icmp slt i64 %40, %39
  br i1 %41, label %19, label %.loopexit, !llvm.loop !66
}

define internal void @buchar_elem_witness_string(i64 noundef %0, ptr noundef captures(none) %1) #19 {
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

define internal void @buchar_elem_witness_dynarray(i64 noundef %0, ptr noundef captures(none) %1) #19 {
entry:
  %p = load ptr, ptr %1, align 8
  switch i64 %0, label %ret [
    i64 0, label %copyin
    i64 1, label %retain
    i64 2, label %destroy
  ]

copyin:                                           ; preds = %entry
  %2 = getelementptr inbounds nuw i8, ptr %p, i64 16
  %3 = load i64, ptr %2, align 8, !tbaa !67
  %4 = getelementptr inbounds nuw i8, ptr %p, i64 32
  %5 = load i64, ptr %4, align 8, !tbaa !53
  %6 = load i32, ptr @kBucharDynArrayTypeId, align 4, !tbaa !13
  %7 = icmp eq i32 %6, 0
  %count.i4.pre.i.i = load i32, ptr @bucle_arc_count, align 4
  br i1 %7, label %8, label %12

8:                                                ; preds = %copyin
  %9 = icmp ugt i32 %count.i4.pre.i.i, 63
  br i1 %9, label %registry_full.i.i.i, label %bucle_arc_register_type.exit.i.i

registry_full.i.i.i:                              ; preds = %8
  %10 = sext i32 %count.i4.pre.i.i to i64
  tail call void @bucle_rt_extent_error(ptr nonnull @.bucle_arc_site, i64 %10)
  unreachable

bucle_arc_register_type.exit.i.i:                 ; preds = %8
  %idx.i.i.i = zext nneg i32 %count.i4.pre.i.i to i64
  %slot.i.i.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i
  store ptr @kBucharDynArrayDesc, ptr %slot.i.i.i, align 8
  %11 = add nuw nsw i32 %count.i4.pre.i.i, 1
  store i32 %11, ptr @bucle_arc_count, align 4
  store i32 %count.i4.pre.i.i, ptr @kBucharDynArrayTypeId, align 4, !tbaa !13
  br label %12

12:                                               ; preds = %bucle_arc_register_type.exit.i.i, %copyin
  %count.i4.i.i = phi i32 [ %count.i4.pre.i.i, %copyin ], [ %11, %bucle_arc_register_type.exit.i.i ]
  %13 = phi i32 [ %6, %copyin ], [ %count.i4.pre.i.i, %bucle_arc_register_type.exit.i.i ]
  %14 = icmp eq i32 %13, 0
  %15 = icmp uge i32 %13, %count.i4.i.i
  %16 = or i1 %14, %15
  br i1 %16, label %bucle_arc_alloc.exit.thread.i.i, label %lookup.i.i.i

lookup.i.i.i:                                     ; preds = %12
  %idx.i5.i.i = sext i32 %13 to i64
  %slot.i6.i.i = getelementptr inbounds ptr, ptr @bucle_arc_registry, i64 %idx.i5.i.i
  %desc.i.i.i = load ptr, ptr %slot.i6.i.i, align 8
  %17 = icmp eq ptr %desc.i.i.i, null
  br i1 %17, label %bucle_arc_alloc.exit.thread.i.i, label %alloc.i.i.i

alloc.i.i.i:                                      ; preds = %lookup.i.i.i
  %szp.i.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i.i, i64 8
  %psize.i.i.i = load i64, ptr %szp.i.i.i, align 4
  %total.i.i.i = add i64 %psize.i.i.i, 16
  %hdr.i.i.i = tail call ptr @malloc(i64 %total.i.i.i)
  %18 = icmp eq ptr %hdr.i.i.i, null
  br i1 %18, label %bucle_arc_alloc.exit.thread.i.i, label %bucle_arc_alloc.exit.i.i

bucle_arc_alloc.exit.i.i:                         ; preds = %alloc.i.i.i
  store i64 1, ptr %hdr.i.i.i, align 4
  %19 = getelementptr inbounds nuw i8, ptr %hdr.i.i.i, i64 8
  store i32 %13, ptr %19, align 4
  %20 = getelementptr inbounds nuw i8, ptr %hdr.i.i.i, i64 12
  store i32 0, ptr %20, align 4
  %payload.i.i.i = getelementptr i8, ptr %hdr.i.i.i, i64 16
  %21 = icmp eq ptr %payload.i.i.i, null
  br i1 %21, label %bucle_arc_alloc.exit.thread.i.i, label %22

bucle_arc_alloc.exit.thread.i.i:                  ; preds = %bucle_arc_alloc.exit.i.i, %alloc.i.i.i, %lookup.i.i.i, %12
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.59) #26
  unreachable

22:                                               ; preds = %bucle_arc_alloc.exit.i.i
  store ptr null, ptr %payload.i.i.i, align 8, !tbaa !51
  %23 = icmp slt i64 %3, 0
  br i1 %23, label %24, label %25

24:                                               ; preds = %22
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.59, i64 noundef %3) #26
  unreachable

25:                                               ; preds = %22
  %26 = icmp samesign ugt i64 %3, 2305843009213693951
  br i1 %26, label %27, label %28

27:                                               ; preds = %25
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.59, i64 noundef %3) #26
  unreachable

28:                                               ; preds = %25
  %29 = tail call i64 @llvm.umax.i64(i64 %3, i64 1)
  %30 = tail call ptr @calloc(i64 noundef %29, i64 noundef 8) #28
  %31 = icmp eq ptr %30, null
  br i1 %31, label %32, label %buchar_dynarray_new.exit.i

32:                                               ; preds = %28
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.59) #26
  unreachable

buchar_dynarray_new.exit.i:                       ; preds = %28
  %33 = getelementptr i8, ptr %hdr.i.i.i, i64 24
  store ptr %30, ptr %33, align 8, !tbaa !54
  %34 = getelementptr i8, ptr %hdr.i.i.i, i64 32
  store i64 %3, ptr %34, align 8, !tbaa !67
  %35 = getelementptr i8, ptr %hdr.i.i.i, i64 40
  %36 = getelementptr i8, ptr %hdr.i.i.i, i64 48
  store i64 %5, ptr %36, align 8, !tbaa !53
  %37 = getelementptr i8, ptr %hdr.i.i.i, i64 56
  %38 = getelementptr inbounds nuw i8, ptr %p, i64 40
  %39 = load ptr, ptr %38, align 8, !tbaa !49
  store ptr %39, ptr %37, align 8, !tbaa !49
  %40 = getelementptr inbounds nuw i8, ptr %p, i64 8
  %41 = load ptr, ptr %40, align 8, !tbaa !54
  %42 = load i64, ptr %2, align 8, !tbaa !67
  %43 = shl i64 %42, 3
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %30, ptr align 1 %41, i64 %43, i1 false)
  %44 = getelementptr inbounds nuw i8, ptr %p, i64 24
  %45 = load i64, ptr %44, align 8, !tbaa !52
  store i64 %45, ptr %35, align 8, !tbaa !52
  %46 = icmp sgt i64 %45, 0
  br i1 %46, label %47, label %buchar_dynarray_clone.exit

47:                                               ; preds = %buchar_dynarray_new.exit.i
  %48 = load i64, ptr %4, align 8, !tbaa !53
  %49 = mul i64 %48, %45
  %50 = icmp eq i64 %48, 0
  br i1 %50, label %55, label %51

51:                                               ; preds = %47
  %52 = tail call { i64, i1 } @llvm.umul.with.overflow.i64(i64 %48, i64 %45)
  %53 = extractvalue { i64, i1 } %52, 1
  br i1 %53, label %54, label %55

54:                                               ; preds = %51
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.6.65, i64 noundef %45) #26
  unreachable

55:                                               ; preds = %51, %47
  %56 = tail call i64 @llvm.umax.i64(i64 %49, i64 1)
  %57 = tail call ptr @malloc(i64 noundef %56) #27
  %58 = icmp eq ptr %57, null
  br i1 %58, label %59, label %60

59:                                               ; preds = %55
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.6.65) #26
  unreachable

60:                                               ; preds = %55
  %61 = load ptr, ptr %p, align 8, !tbaa !51
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %57, ptr align 1 %61, i64 %49, i1 false)
  store ptr %57, ptr %payload.i.i.i, align 8, !tbaa !51
  %.not.i.not.i = icmp eq ptr %39, null
  br i1 %.not.i.not.i, label %buchar_dynarray_clone.exit, label %body.i.i

body.i.i:                                         ; preds = %60, %body.i.i
  %j1.i.i = phi i64 [ %63, %body.i.i ], [ 0, %60 ]
  %62 = mul i64 %j1.i.i, %48
  %slot.i.i = getelementptr i8, ptr %57, i64 %62
  tail call void %39(i64 0, ptr %slot.i.i) #26
  %63 = add nuw nsw i64 %j1.i.i, 1
  %exitcond.not.i.i = icmp eq i64 %63, %45
  br i1 %exitcond.not.i.i, label %buchar_dynarray_clone.exit, label %body.i.i

buchar_dynarray_clone.exit:                       ; preds = %body.i.i, %buchar_dynarray_new.exit.i, %60
  store ptr %payload.i.i.i, ptr %1, align 8
  br label %ret

retain:                                           ; preds = %entry
  %64 = icmp eq ptr %p, null
  br i1 %64, label %ret, label %do_retain.i

do_retain.i:                                      ; preds = %retain
  %hdr.i = getelementptr i8, ptr %p, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 4
  %65 = add i64 %rc.i, 1
  store i64 %65, ptr %hdr.i, align 4
  br label %ret

destroy:                                          ; preds = %entry
  %66 = icmp eq ptr %p, null
  br i1 %66, label %ret, label %do_release.i

do_release.i:                                     ; preds = %destroy
  %hdr.i1 = getelementptr i8, ptr %p, i64 -16
  %rc.i2 = load i64, ptr %hdr.i1, align 4
  %rc1.i = add i64 %rc.i2, -1
  store i64 %rc1.i, ptr %hdr.i1, align 4
  %67 = icmp eq i64 %rc1.i, 0
  br i1 %67, label %do_free.i, label %ret

do_free.i:                                        ; preds = %do_release.i
  %tidp.i = getelementptr i8, ptr %p, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %68 = add i32 %tid.i, -1
  %69 = icmp ult i32 %68, 63
  br i1 %69, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %70 = icmp eq ptr %desc.i, null
  br i1 %70, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %71 = icmp eq ptr %dtor.i, null
  br i1 %71, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %p)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @free(ptr %hdr.i1)
  br label %ret

ret:                                              ; preds = %skip_dtor.i, %do_release.i, %destroy, %do_retain.i, %retain, %buchar_dynarray_clone.exit, %entry
  ret void
}

define internal void @buchar_elem_witness_list(i64 noundef %0, ptr noundef captures(none) %1) #19 {
entry:
  %p = load ptr, ptr %1, align 8
  switch i64 %0, label %ret [
    i64 0, label %copyin
    i64 1, label %retain
    i64 2, label %destroy
  ]

copyin:                                           ; preds = %entry
  %2 = getelementptr inbounds nuw i8, ptr %p, i64 24
  %3 = load i64, ptr %2, align 8, !tbaa !59
  %4 = getelementptr inbounds nuw i8, ptr %p, i64 8
  %5 = load i64, ptr %4, align 8, !tbaa !58
  %6 = load i32, ptr @kBucharListTypeId, align 4, !tbaa !13
  %7 = icmp eq i32 %6, 0
  %count.i5.pre.i = load i32, ptr @bucle_arc_count, align 4
  br i1 %7, label %8, label %12

8:                                                ; preds = %copyin
  %9 = icmp ugt i32 %count.i5.pre.i, 63
  br i1 %9, label %registry_full.i.i, label %bucle_arc_register_type.exit.i

registry_full.i.i:                                ; preds = %8
  %10 = sext i32 %count.i5.pre.i to i64
  tail call void @bucle_rt_extent_error(ptr nonnull @.bucle_arc_site, i64 %10)
  unreachable

bucle_arc_register_type.exit.i:                   ; preds = %8
  %idx.i.i = zext nneg i32 %count.i5.pre.i to i64
  %slot.i.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i
  store ptr @kBucharListDesc, ptr %slot.i.i, align 8
  %11 = add nuw nsw i32 %count.i5.pre.i, 1
  store i32 %11, ptr @bucle_arc_count, align 4
  store i32 %count.i5.pre.i, ptr @kBucharListTypeId, align 4, !tbaa !13
  br label %12

12:                                               ; preds = %bucle_arc_register_type.exit.i, %copyin
  %count.i5.i = phi i32 [ %count.i5.pre.i, %copyin ], [ %11, %bucle_arc_register_type.exit.i ]
  %13 = phi i32 [ %6, %copyin ], [ %count.i5.pre.i, %bucle_arc_register_type.exit.i ]
  %14 = icmp eq i32 %13, 0
  %15 = icmp uge i32 %13, %count.i5.i
  %16 = or i1 %14, %15
  br i1 %16, label %bucle_arc_alloc.exit.thread.i, label %lookup.i.i

lookup.i.i:                                       ; preds = %12
  %idx.i6.i = sext i32 %13 to i64
  %slot.i7.i = getelementptr inbounds ptr, ptr @bucle_arc_registry, i64 %idx.i6.i
  %desc.i.i = load ptr, ptr %slot.i7.i, align 8
  %17 = icmp eq ptr %desc.i.i, null
  br i1 %17, label %bucle_arc_alloc.exit.thread.i, label %alloc.i.i

alloc.i.i:                                        ; preds = %lookup.i.i
  %szp.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i, i64 8
  %psize.i.i = load i64, ptr %szp.i.i, align 4
  %total.i.i = add i64 %psize.i.i, 16
  %hdr.i.i = tail call ptr @malloc(i64 %total.i.i)
  %18 = icmp eq ptr %hdr.i.i, null
  br i1 %18, label %bucle_arc_alloc.exit.thread.i, label %bucle_arc_alloc.exit.i

bucle_arc_alloc.exit.i:                           ; preds = %alloc.i.i
  store i64 1, ptr %hdr.i.i, align 4
  %19 = getelementptr inbounds nuw i8, ptr %hdr.i.i, i64 8
  store i32 %13, ptr %19, align 4
  %20 = getelementptr inbounds nuw i8, ptr %hdr.i.i, i64 12
  store i32 0, ptr %20, align 4
  %payload.i.i = getelementptr i8, ptr %hdr.i.i, i64 16
  %21 = icmp eq ptr %payload.i.i, null
  br i1 %21, label %bucle_arc_alloc.exit.thread.i, label %22

bucle_arc_alloc.exit.thread.i:                    ; preds = %bucle_arc_alloc.exit.i, %alloc.i.i, %lookup.i.i, %12
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.7.66) #26
  unreachable

22:                                               ; preds = %bucle_arc_alloc.exit.i
  %23 = getelementptr i8, ptr %hdr.i.i, i64 40
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %payload.i.i, i8 0, i64 24, i1 false)
  store i64 %3, ptr %23, align 8, !tbaa !59
  %24 = getelementptr i8, ptr %hdr.i.i, i64 48
  %25 = getelementptr inbounds nuw i8, ptr %p, i64 32
  %26 = load ptr, ptr %25, align 8, !tbaa !55
  store ptr %26, ptr %24, align 8, !tbaa !55
  %27 = icmp sgt i64 %5, 0
  br i1 %27, label %28, label %buchar_list_clone.exit

28:                                               ; preds = %22
  %29 = mul i64 %5, %3
  %30 = icmp eq i64 %3, 0
  br i1 %30, label %35, label %31

31:                                               ; preds = %28
  %32 = tail call { i64, i1 } @llvm.umul.with.overflow.i64(i64 %3, i64 %5)
  %33 = extractvalue { i64, i1 } %32, 1
  br i1 %33, label %34, label %35

34:                                               ; preds = %31
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.11.70, i64 noundef %5) #26
  unreachable

35:                                               ; preds = %31, %28
  %36 = tail call i64 @llvm.umax.i64(i64 %29, i64 1)
  %37 = tail call ptr @malloc(i64 noundef %36) #27
  %38 = icmp eq ptr %37, null
  br i1 %38, label %39, label %40

39:                                               ; preds = %35
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.11.70) #26
  unreachable

40:                                               ; preds = %35
  %41 = load ptr, ptr %p, align 8, !tbaa !57
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %37, ptr align 1 %41, i64 %29, i1 false)
  store ptr %37, ptr %payload.i.i, align 8, !tbaa !57
  %42 = getelementptr i8, ptr %hdr.i.i, i64 24
  store i64 %5, ptr %42, align 8, !tbaa !58
  %43 = getelementptr i8, ptr %hdr.i.i, i64 32
  store i64 %5, ptr %43, align 8, !tbaa !68
  %.not.i.not.i = icmp eq ptr %26, null
  br i1 %.not.i.not.i, label %buchar_list_clone.exit, label %body.i.i

body.i.i:                                         ; preds = %40, %body.i.i
  %j1.i.i = phi i64 [ %45, %body.i.i ], [ 0, %40 ]
  %44 = mul i64 %j1.i.i, %3
  %slot.i8.i = getelementptr i8, ptr %37, i64 %44
  tail call void %26(i64 0, ptr %slot.i8.i) #26
  %45 = add nuw nsw i64 %j1.i.i, 1
  %exitcond.not.i.i = icmp eq i64 %45, %5
  br i1 %exitcond.not.i.i, label %buchar_list_clone.exit, label %body.i.i

buchar_list_clone.exit:                           ; preds = %body.i.i, %22, %40
  store ptr %payload.i.i, ptr %1, align 8
  br label %ret

retain:                                           ; preds = %entry
  %46 = icmp eq ptr %p, null
  br i1 %46, label %ret, label %do_retain.i

do_retain.i:                                      ; preds = %retain
  %hdr.i = getelementptr i8, ptr %p, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 4
  %47 = add i64 %rc.i, 1
  store i64 %47, ptr %hdr.i, align 4
  br label %ret

destroy:                                          ; preds = %entry
  %48 = icmp eq ptr %p, null
  br i1 %48, label %ret, label %do_release.i

do_release.i:                                     ; preds = %destroy
  %hdr.i1 = getelementptr i8, ptr %p, i64 -16
  %rc.i2 = load i64, ptr %hdr.i1, align 4
  %rc1.i = add i64 %rc.i2, -1
  store i64 %rc1.i, ptr %hdr.i1, align 4
  %49 = icmp eq i64 %rc1.i, 0
  br i1 %49, label %do_free.i, label %ret

do_free.i:                                        ; preds = %do_release.i
  %tidp.i = getelementptr i8, ptr %p, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %50 = add i32 %tid.i, -1
  %51 = icmp ult i32 %50, 63
  br i1 %51, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %52 = icmp eq ptr %desc.i, null
  br i1 %52, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %53 = icmp eq ptr %dtor.i, null
  br i1 %53, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %p)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @free(ptr %hdr.i1)
  br label %ret

ret:                                              ; preds = %skip_dtor.i, %do_release.i, %destroy, %do_retain.i, %retain, %buchar_list_clone.exit, %entry
  ret void
}

define internal void @buchar_elem_witness_set(i64 noundef %0, ptr noundef captures(none) %1) #19 {
entry:
  %p = load ptr, ptr %1, align 8
  switch i64 %0, label %ret [
    i64 0, label %copyin
    i64 1, label %retain
    i64 2, label %destroy
  ]

copyin:                                           ; preds = %entry
  %2 = getelementptr inbounds nuw i8, ptr %p, i64 32
  %3 = load i64, ptr %2, align 8, !tbaa !60
  %4 = add i64 %3, 7
  %5 = and i64 %4, -8
  %6 = add i64 %5, 16
  %7 = getelementptr inbounds nuw i8, ptr %p, i64 40
  %8 = load <2 x ptr>, ptr %7, align 8, !tbaa !69
  %9 = load i32, ptr @kBucharSetTypeId, align 4, !tbaa !13
  %10 = icmp eq i32 %9, 0
  %count.i5.pre.i = load i32, ptr @bucle_arc_count, align 4
  br i1 %10, label %11, label %15

11:                                               ; preds = %copyin
  %12 = icmp ugt i32 %count.i5.pre.i, 63
  br i1 %12, label %registry_full.i.i, label %bucle_arc_register_type.exit.i

registry_full.i.i:                                ; preds = %11
  %13 = sext i32 %count.i5.pre.i to i64
  tail call void @bucle_rt_extent_error(ptr nonnull @.bucle_arc_site, i64 %13)
  unreachable

bucle_arc_register_type.exit.i:                   ; preds = %11
  %idx.i.i = zext nneg i32 %count.i5.pre.i to i64
  %slot.i.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i
  store ptr @kBucharSetDesc, ptr %slot.i.i, align 8
  %14 = add nuw nsw i32 %count.i5.pre.i, 1
  store i32 %14, ptr @bucle_arc_count, align 4
  store i32 %count.i5.pre.i, ptr @kBucharSetTypeId, align 4, !tbaa !13
  br label %15

15:                                               ; preds = %bucle_arc_register_type.exit.i, %copyin
  %count.i5.i = phi i32 [ %count.i5.pre.i, %copyin ], [ %14, %bucle_arc_register_type.exit.i ]
  %16 = phi i32 [ %9, %copyin ], [ %count.i5.pre.i, %bucle_arc_register_type.exit.i ]
  %17 = icmp eq i32 %16, 0
  %18 = icmp uge i32 %16, %count.i5.i
  %19 = or i1 %17, %18
  br i1 %19, label %bucle_arc_alloc.exit.thread.i, label %lookup.i.i

lookup.i.i:                                       ; preds = %15
  %idx.i6.i = sext i32 %16 to i64
  %slot.i7.i = getelementptr inbounds ptr, ptr @bucle_arc_registry, i64 %idx.i6.i
  %desc.i.i = load ptr, ptr %slot.i7.i, align 8
  %20 = icmp eq ptr %desc.i.i, null
  br i1 %20, label %bucle_arc_alloc.exit.thread.i, label %alloc.i.i

alloc.i.i:                                        ; preds = %lookup.i.i
  %szp.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i, i64 8
  %psize.i.i = load i64, ptr %szp.i.i, align 4
  %total.i.i = add i64 %psize.i.i, 16
  %hdr.i.i = tail call ptr @malloc(i64 %total.i.i)
  %21 = icmp eq ptr %hdr.i.i, null
  br i1 %21, label %bucle_arc_alloc.exit.thread.i, label %bucle_arc_alloc.exit.i

bucle_arc_alloc.exit.i:                           ; preds = %alloc.i.i
  store i64 1, ptr %hdr.i.i, align 4
  %22 = getelementptr inbounds nuw i8, ptr %hdr.i.i, i64 8
  store i32 %16, ptr %22, align 4
  %23 = getelementptr inbounds nuw i8, ptr %hdr.i.i, i64 12
  store i32 0, ptr %23, align 4
  %payload.i.i = getelementptr i8, ptr %hdr.i.i, i64 16
  %24 = icmp eq ptr %payload.i.i, null
  br i1 %24, label %bucle_arc_alloc.exit.thread.i, label %25

bucle_arc_alloc.exit.thread.i:                    ; preds = %bucle_arc_alloc.exit.i, %alloc.i.i, %lookup.i.i, %15
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.12.71) #26
  unreachable

25:                                               ; preds = %bucle_arc_alloc.exit.i
  %26 = getelementptr i8, ptr %hdr.i.i, i64 48
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(32) %payload.i.i, i8 0, i64 32, i1 false)
  store i64 %3, ptr %26, align 8, !tbaa !60
  %27 = getelementptr i8, ptr %hdr.i.i, i64 56
  store <2 x ptr> %8, ptr %27, align 8, !tbaa !69
  %28 = getelementptr inbounds nuw i8, ptr %p, i64 24
  %29 = load i64, ptr %28, align 8, !tbaa !62
  %30 = icmp sgt i64 %29, 0
  br i1 %30, label %.preheader.i, label %buchar_set_clone.exit

.preheader.i:                                     ; preds = %25
  %31 = extractelement <2 x ptr> %8, i64 1
  %32 = getelementptr i8, ptr %hdr.i.i, i64 40
  %33 = getelementptr i8, ptr %hdr.i.i, i64 32
  %34 = getelementptr i8, ptr %hdr.i.i, i64 24
  %35 = getelementptr i8, ptr %hdr.i.i, i64 64
  br label %36

36:                                               ; preds = %156, %.preheader.i
  %37 = phi ptr [ %157, %156 ], [ null, %.preheader.i ]
  %38 = phi i64 [ %158, %156 ], [ 0, %.preheader.i ]
  %39 = phi ptr [ %159, %156 ], [ %31, %.preheader.i ]
  %40 = phi i64 [ %160, %156 ], [ %3, %.preheader.i ]
  %41 = phi ptr [ %161, %156 ], [ null, %.preheader.i ]
  %42 = phi i64 [ %162, %156 ], [ %3, %.preheader.i ]
  %43 = phi i64 [ %163, %156 ], [ 0, %.preheader.i ]
  %44 = phi i64 [ %164, %156 ], [ 0, %.preheader.i ]
  %45 = phi i64 [ %165, %156 ], [ %29, %.preheader.i ]
  %46 = phi i64 [ %166, %156 ], [ 0, %.preheader.i ]
  %47 = load ptr, ptr %p, align 8, !tbaa !63
  %48 = mul i64 %46, %6
  %49 = getelementptr inbounds i8, ptr %47, i64 %48
  %50 = load i8, ptr %49, align 1, !tbaa !31
  %51 = icmp eq i8 %50, 1
  br i1 %51, label %52, label %156

52:                                               ; preds = %36
  %53 = getelementptr inbounds nuw i8, ptr %49, i64 16
  %54 = icmp eq i64 %44, 0
  br i1 %54, label %.thread.i, label %55

55:                                               ; preds = %52
  %56 = shl i64 %43, 2
  %57 = add i64 %56, 4
  %58 = mul i64 %44, 3
  %59 = icmp sgt i64 %57, %58
  br i1 %59, label %60, label %._crit_edge.i

._crit_edge.i:                                    ; preds = %55
  %.pre28.i = add i64 %38, -1
  br label %105

60:                                               ; preds = %55
  %61 = shl i64 %44, 1
  %62 = icmp slt i64 %61, 0
  br i1 %62, label %63, label %.thread.i

63:                                               ; preds = %60
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.12.71, i64 noundef range(i64 0, -1) %61) #26
  unreachable

.thread.i:                                        ; preds = %52, %60
  %64 = phi i64 [ %61, %60 ], [ 8, %52 ]
  %.in.in.i = add i64 %42, 7
  %.in.i = and i64 %.in.in.i, -8
  %65 = add i64 %.in.i, 16
  %66 = icmp eq i64 %65, 0
  br i1 %66, label %71, label %67

67:                                               ; preds = %.thread.i
  %68 = tail call { i64, i1 } @llvm.umul.with.overflow.i64(i64 %65, i64 range(i64 0, -1) %64)
  %69 = extractvalue { i64, i1 } %68, 1
  br i1 %69, label %70, label %71

70:                                               ; preds = %67
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.12.71, i64 noundef range(i64 0, -1) %64) #26
  unreachable

71:                                               ; preds = %67, %.thread.i
  %72 = tail call i64 @llvm.umax.i64(i64 range(i64 0, -1) %64, i64 1)
  %73 = tail call i64 @llvm.umax.i64(i64 %65, i64 1)
  %74 = tail call ptr @calloc(i64 noundef %72, i64 noundef %73) #28
  %75 = icmp eq ptr %74, null
  br i1 %75, label %76, label %77

76:                                               ; preds = %71
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.12.71) #26
  unreachable

77:                                               ; preds = %71
  %78 = add nsw i64 %64, -1
  %79 = icmp sgt i64 %44, 0
  br i1 %79, label %.preheader.i.i.i, label %buchar_set_rehash.exit.i.i

.preheader.i.i.i:                                 ; preds = %77, %101
  %80 = phi i64 [ %102, %101 ], [ 0, %77 ]
  %81 = mul i64 %80, %65
  %82 = getelementptr inbounds i8, ptr %41, i64 %81
  %83 = load i8, ptr %82, align 1, !tbaa !31
  %84 = icmp eq i8 %83, 1
  br i1 %84, label %85, label %101

85:                                               ; preds = %.preheader.i.i.i
  %86 = getelementptr inbounds nuw i8, ptr %82, i64 8
  %87 = load i64, ptr %86, align 8, !tbaa !33
  br label %88

88:                                               ; preds = %88, %85
  %89 = phi i64 [ %87, %85 ], [ %95, %88 ]
  %90 = and i64 %89, %78
  %91 = mul i64 %90, %65
  %92 = getelementptr inbounds i8, ptr %74, i64 %91
  %93 = load i8, ptr %92, align 1, !tbaa !31
  %94 = icmp eq i8 %93, 1
  %95 = add i64 %90, 1
  br i1 %94, label %88, label %96, !llvm.loop !70

96:                                               ; preds = %88
  %97 = getelementptr inbounds i8, ptr %74, i64 %91
  store i8 1, ptr %97, align 1, !tbaa !31
  %98 = getelementptr inbounds nuw i8, ptr %97, i64 8
  store i64 %87, ptr %98, align 8, !tbaa !33
  %99 = getelementptr inbounds nuw i8, ptr %97, i64 16
  %100 = getelementptr inbounds nuw i8, ptr %82, i64 16
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %99, ptr nonnull align 1 %100, i64 %42, i1 false)
  br label %101

101:                                              ; preds = %96, %.preheader.i.i.i
  %102 = add nuw nsw i64 %80, 1
  %103 = icmp eq i64 %102, %44
  br i1 %103, label %buchar_set_rehash.exit.i.i, label %.preheader.i.i.i, !llvm.loop !71

buchar_set_rehash.exit.i.i:                       ; preds = %101, %77
  tail call void @free(ptr noundef %41)
  store ptr %74, ptr %payload.i.i, align 8, !tbaa !63
  %104 = load i64, ptr %34, align 8, !tbaa !72
  store i64 %104, ptr %33, align 8, !tbaa !73
  store i64 %64, ptr %32, align 8, !tbaa !62
  %.pre.i = load i64, ptr %26, align 8, !tbaa !60
  %.pre27.i = load ptr, ptr %35, align 8, !tbaa !74
  br label %105

105:                                              ; preds = %buchar_set_rehash.exit.i.i, %._crit_edge.i
  %.pre-phi.i = phi i64 [ %.pre28.i, %._crit_edge.i ], [ %78, %buchar_set_rehash.exit.i.i ]
  %106 = phi ptr [ %37, %._crit_edge.i ], [ %74, %buchar_set_rehash.exit.i.i ]
  %107 = phi i64 [ %38, %._crit_edge.i ], [ %64, %buchar_set_rehash.exit.i.i ]
  %108 = phi ptr [ %39, %._crit_edge.i ], [ %.pre27.i, %buchar_set_rehash.exit.i.i ]
  %109 = phi i64 [ %40, %._crit_edge.i ], [ %.pre.i, %buchar_set_rehash.exit.i.i ]
  %110 = phi i64 [ %43, %._crit_edge.i ], [ %104, %buchar_set_rehash.exit.i.i ]
  %111 = add i64 %109, 7
  %112 = and i64 %111, -8
  %113 = add i64 %112, 16
  %114 = tail call i64 %108(i64 noundef 0, ptr noundef nonnull %53, ptr noundef null) #26
  br label %115

115:                                              ; preds = %135, %105
  %116 = phi ptr [ %108, %105 ], [ %136, %135 ]
  %117 = phi i64 [ -1, %105 ], [ %137, %135 ]
  %118 = phi i64 [ %114, %105 ], [ %138, %135 ]
  %119 = and i64 %118, %.pre-phi.i
  %120 = mul i64 %119, %113
  %121 = getelementptr inbounds i8, ptr %106, i64 %120
  %122 = load i8, ptr %121, align 1, !tbaa !31
  switch i8 %122, label %126 [
    i8 0, label %139
    i8 2, label %123
  ]

123:                                              ; preds = %115
  %124 = icmp eq i64 %117, -1
  %125 = select i1 %124, i64 %119, i64 %117
  br label %135

126:                                              ; preds = %115
  %127 = getelementptr inbounds nuw i8, ptr %121, i64 8
  %128 = load i64, ptr %127, align 8, !tbaa !33
  %129 = icmp eq i64 %128, %114
  br i1 %129, label %130, label %135

130:                                              ; preds = %126
  %131 = getelementptr inbounds nuw i8, ptr %121, i64 16
  %132 = load ptr, ptr %35, align 8, !tbaa !74
  %133 = tail call i64 %132(i64 noundef 1, ptr noundef nonnull %131, ptr noundef nonnull %53) #26
  %134 = icmp eq i64 %133, 0
  br i1 %134, label %135, label %buchar_set_add.exit.i

135:                                              ; preds = %130, %126, %123
  %136 = phi ptr [ %116, %126 ], [ %116, %123 ], [ %132, %130 ]
  %137 = phi i64 [ %117, %126 ], [ %125, %123 ], [ %117, %130 ]
  %138 = add i64 %119, 1
  br label %115

139:                                              ; preds = %115
  %140 = icmp eq i64 %117, -1
  %141 = select i1 %140, i64 %119, i64 %117
  %142 = mul i64 %141, %113
  %143 = getelementptr inbounds i8, ptr %106, i64 %142
  store i8 1, ptr %143, align 1, !tbaa !31
  %144 = getelementptr inbounds nuw i8, ptr %143, i64 8
  store i64 %114, ptr %144, align 8, !tbaa !33
  %145 = getelementptr inbounds nuw i8, ptr %143, i64 16
  %146 = load i64, ptr %26, align 8, !tbaa !60
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %145, ptr nonnull align 1 %53, i64 %146, i1 false)
  %147 = load ptr, ptr %27, align 8, !tbaa !64
  %.not.i.i.i = icmp eq ptr %147, null
  br i1 %.not.i.i.i, label %buchar_arc_elem_copyin.exit.i.i, label %do.i.i.i

do.i.i.i:                                         ; preds = %139
  tail call void %147(i64 0, ptr nonnull %145) #26
  br label %buchar_arc_elem_copyin.exit.i.i

buchar_arc_elem_copyin.exit.i.i:                  ; preds = %do.i.i.i, %139
  %148 = load i64, ptr %34, align 8, !tbaa !72
  %149 = add i64 %148, 1
  store i64 %149, ptr %34, align 8, !tbaa !72
  br i1 %140, label %150, label %buchar_set_add.exit.i

150:                                              ; preds = %buchar_arc_elem_copyin.exit.i.i
  %151 = add i64 %110, 1
  store i64 %151, ptr %33, align 8, !tbaa !73
  br label %buchar_set_add.exit.i

buchar_set_add.exit.i:                            ; preds = %130, %150, %buchar_arc_elem_copyin.exit.i.i
  %152 = phi ptr [ %116, %150 ], [ %116, %buchar_arc_elem_copyin.exit.i.i ], [ %132, %130 ]
  %153 = phi i64 [ %146, %150 ], [ %146, %buchar_arc_elem_copyin.exit.i.i ], [ %109, %130 ]
  %154 = phi i64 [ %151, %150 ], [ %110, %buchar_arc_elem_copyin.exit.i.i ], [ %110, %130 ]
  %155 = load i64, ptr %28, align 8, !tbaa !62
  br label %156

156:                                              ; preds = %buchar_set_add.exit.i, %36
  %157 = phi ptr [ %106, %buchar_set_add.exit.i ], [ %37, %36 ]
  %158 = phi i64 [ %107, %buchar_set_add.exit.i ], [ %38, %36 ]
  %159 = phi ptr [ %152, %buchar_set_add.exit.i ], [ %39, %36 ]
  %160 = phi i64 [ %153, %buchar_set_add.exit.i ], [ %40, %36 ]
  %161 = phi ptr [ %106, %buchar_set_add.exit.i ], [ %41, %36 ]
  %162 = phi i64 [ %153, %buchar_set_add.exit.i ], [ %42, %36 ]
  %163 = phi i64 [ %154, %buchar_set_add.exit.i ], [ %43, %36 ]
  %164 = phi i64 [ %107, %buchar_set_add.exit.i ], [ %44, %36 ]
  %165 = phi i64 [ %155, %buchar_set_add.exit.i ], [ %45, %36 ]
  %166 = add nuw nsw i64 %46, 1
  %167 = icmp slt i64 %166, %165
  br i1 %167, label %36, label %buchar_set_clone.exit, !llvm.loop !75

buchar_set_clone.exit:                            ; preds = %156, %25
  store ptr %payload.i.i, ptr %1, align 8
  br label %ret

retain:                                           ; preds = %entry
  %168 = icmp eq ptr %p, null
  br i1 %168, label %ret, label %do_retain.i

do_retain.i:                                      ; preds = %retain
  %hdr.i = getelementptr i8, ptr %p, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 4
  %169 = add i64 %rc.i, 1
  store i64 %169, ptr %hdr.i, align 4
  br label %ret

destroy:                                          ; preds = %entry
  %170 = icmp eq ptr %p, null
  br i1 %170, label %ret, label %do_release.i

do_release.i:                                     ; preds = %destroy
  %hdr.i1 = getelementptr i8, ptr %p, i64 -16
  %rc.i2 = load i64, ptr %hdr.i1, align 4
  %rc1.i = add i64 %rc.i2, -1
  store i64 %rc1.i, ptr %hdr.i1, align 4
  %171 = icmp eq i64 %rc1.i, 0
  br i1 %171, label %do_free.i, label %ret

do_free.i:                                        ; preds = %do_release.i
  %tidp.i = getelementptr i8, ptr %p, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %172 = add i32 %tid.i, -1
  %173 = icmp ult i32 %172, 63
  br i1 %173, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %174 = icmp eq ptr %desc.i, null
  br i1 %174, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %175 = icmp eq ptr %dtor.i, null
  br i1 %175, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %p)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @free(ptr %hdr.i1)
  br label %ret

ret:                                              ; preds = %skip_dtor.i, %do_release.i, %destroy, %do_retain.i, %retain, %buchar_set_clone.exit, %entry
  ret void
}

define internal void @buchar_elem_witness_assoc(i64 noundef %0, ptr noundef captures(none) %1) #19 {
entry:
  %p = load ptr, ptr %1, align 8
  switch i64 %0, label %ret [
    i64 0, label %copyin
    i64 1, label %retain
    i64 2, label %destroy
  ]

copyin:                                           ; preds = %entry
  %cp = tail call ptr @buchar_assoc_clone(ptr %p)
  store ptr %cp, ptr %1, align 8
  br label %ret

retain:                                           ; preds = %entry
  %2 = icmp eq ptr %p, null
  br i1 %2, label %ret, label %do_retain.i

do_retain.i:                                      ; preds = %retain
  %hdr.i = getelementptr i8, ptr %p, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 4
  %3 = add i64 %rc.i, 1
  store i64 %3, ptr %hdr.i, align 4
  br label %ret

destroy:                                          ; preds = %entry
  %4 = icmp eq ptr %p, null
  br i1 %4, label %ret, label %do_release.i

do_release.i:                                     ; preds = %destroy
  %hdr.i1 = getelementptr i8, ptr %p, i64 -16
  %rc.i2 = load i64, ptr %hdr.i1, align 4
  %rc1.i = add i64 %rc.i2, -1
  store i64 %rc1.i, ptr %hdr.i1, align 4
  %5 = icmp eq i64 %rc1.i, 0
  br i1 %5, label %do_free.i, label %ret

do_free.i:                                        ; preds = %do_release.i
  %tidp.i = getelementptr i8, ptr %p, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %6 = add i32 %tid.i, -1
  %7 = icmp ult i32 %6, 63
  br i1 %7, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %8 = icmp eq ptr %desc.i, null
  br i1 %8, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %9 = icmp eq ptr %dtor.i, null
  br i1 %9, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %p)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @free(ptr %hdr.i1)
  br label %ret

ret:                                              ; preds = %skip_dtor.i, %do_release.i, %destroy, %do_retain.i, %retain, %copyin, %entry
  ret void
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @calloc(i64 noundef, i64 noundef) local_unnamed_addr #20

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare { i64, i1 } @llvm.umul.with.overflow.i64(i64, i64) #10

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #21

; Function Attrs: nofree nounwind uwtable
define dso_local nonnull ptr @buchar_assoc_new(i64 noundef %0, i64 noundef %1, ptr noundef %2, ptr noundef %3, i64 noundef %4, i64 noundef %5, ptr noundef %6) local_unnamed_addr #12 {
  %8 = load i32, ptr @kBucharAssocTypeId, align 4, !tbaa !13
  %9 = icmp eq i32 %8, 0
  %count.i4.pre = load i32, ptr @bucle_arc_count, align 4
  br i1 %9, label %10, label %14

10:                                               ; preds = %7
  %11 = icmp ugt i32 %count.i4.pre, 63
  br i1 %11, label %registry_full.i, label %bucle_arc_register_type.exit

registry_full.i:                                  ; preds = %10
  %12 = sext i32 %count.i4.pre to i64
  tail call void @bucle_rt_extent_error(ptr nonnull @.bucle_arc_site, i64 %12)
  unreachable

bucle_arc_register_type.exit:                     ; preds = %10
  %idx.i = zext nneg i32 %count.i4.pre to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  store ptr @kBucharAssocDesc, ptr %slot.i, align 8
  %13 = add nuw nsw i32 %count.i4.pre, 1
  store i32 %13, ptr @bucle_arc_count, align 4
  store i32 %count.i4.pre, ptr @kBucharAssocTypeId, align 4, !tbaa !13
  br label %14

14:                                               ; preds = %7, %bucle_arc_register_type.exit
  %count.i4 = phi i32 [ %count.i4.pre, %7 ], [ %13, %bucle_arc_register_type.exit ]
  %15 = phi i32 [ %8, %7 ], [ %count.i4.pre, %bucle_arc_register_type.exit ]
  %16 = icmp eq i32 %15, 0
  %17 = icmp uge i32 %15, %count.i4
  %18 = or i1 %16, %17
  br i1 %18, label %bucle_arc_alloc.exit.thread, label %lookup.i

lookup.i:                                         ; preds = %14
  %idx.i5 = sext i32 %15 to i64
  %slot.i6 = getelementptr inbounds ptr, ptr @bucle_arc_registry, i64 %idx.i5
  %desc.i = load ptr, ptr %slot.i6, align 8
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.13.72) #26
  unreachable

24:                                               ; preds = %bucle_arc_alloc.exit
  %25 = getelementptr i8, ptr %hdr.i, i64 72
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(56) %payload.i, i8 0, i64 56, i1 false)
  store i64 %0, ptr %25, align 8, !tbaa !35
  %26 = getelementptr i8, ptr %hdr.i, i64 80
  store i64 %1, ptr %26, align 8, !tbaa !37
  %27 = add i64 %4, -1
  %28 = icmp ult i64 %27, 5
  br i1 %28, label %29, label %32

29:                                               ; preds = %24
  %30 = getelementptr inbounds nuw ptr, ptr @switch.table.buchar_assoc_new.26, i64 %27
  %31 = load ptr, ptr %30, align 8
  br label %32

32:                                               ; preds = %24, %29
  %33 = phi ptr [ %31, %29 ], [ %2, %24 ]
  %34 = getelementptr i8, ptr %hdr.i, i64 88
  store ptr %33, ptr %34, align 8, !tbaa !40
  %35 = add i64 %5, -1
  %36 = icmp ult i64 %35, 5
  br i1 %36, label %37, label %40

37:                                               ; preds = %32
  %38 = getelementptr inbounds nuw ptr, ptr @switch.table.buchar_assoc_new.26, i64 %35
  %39 = load ptr, ptr %38, align 8
  br label %40

40:                                               ; preds = %32, %37
  %41 = phi ptr [ %39, %37 ], [ %3, %32 ]
  %42 = getelementptr i8, ptr %hdr.i, i64 96
  store ptr %41, ptr %42, align 8, !tbaa !41
  %43 = getelementptr i8, ptr %hdr.i, i64 104
  store ptr %6, ptr %43, align 8, !tbaa !28
  ret ptr %payload.i
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @buchar_assoc_len(ptr noundef readonly captures(none) %0) local_unnamed_addr #22 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %3 = load i64, ptr %2, align 8, !tbaa !22
  ret i64 %3
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @buchar_assoc_capacity(ptr noundef readonly captures(none) %0) local_unnamed_addr #22 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %3 = load i64, ptr %2, align 8, !tbaa !29
  ret i64 %3
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i64 -128, 128) i64 @buchar_assoc_slot_state(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #23 {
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
define dso_local ptr @buchar_assoc_slot_key(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #22 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %4 = load ptr, ptr %3, align 8, !tbaa !34
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 56
  %6 = load i64, ptr %5, align 8, !tbaa !35
  %7 = mul i64 %6, %1
  %8 = getelementptr inbounds i8, ptr %4, i64 %7
  ret ptr %8
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local ptr @buchar_assoc_slot_value(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #22 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %4 = load ptr, ptr %3, align 8, !tbaa !36
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 64
  %6 = load i64, ptr %5, align 8, !tbaa !37
  %7 = mul i64 %6, %1
  %8 = getelementptr inbounds i8, ptr %4, i64 %7
  ret ptr %8
}

; Function Attrs: nounwind uwtable
define internal fastcc void @buchar_assoc_rehash(ptr noundef captures(none) %0, i64 noundef range(i64 0, -1) %1) unnamed_addr #24 {
  %3 = icmp slt i64 %1, 0
  br i1 %3, label %4, label %5

4:                                                ; preds = %2
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.14.73, i64 noundef %1) #26
  unreachable

5:                                                ; preds = %2
  %6 = tail call i64 @llvm.umax.i64(i64 %1, i64 1)
  %7 = tail call ptr @calloc(i64 noundef %6, i64 noundef 1) #28
  %8 = icmp eq ptr %7, null
  br i1 %8, label %9, label %10

9:                                                ; preds = %5
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.14.73) #26
  unreachable

10:                                               ; preds = %5
  %11 = icmp samesign ugt i64 %1, 2305843009213693951
  br i1 %11, label %12, label %13

12:                                               ; preds = %10
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.15.74, i64 noundef %1) #26
  unreachable

13:                                               ; preds = %10
  %14 = tail call ptr @calloc(i64 noundef %6, i64 noundef 8) #28
  %15 = icmp eq ptr %14, null
  br i1 %15, label %16, label %17

16:                                               ; preds = %13
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.15.74) #26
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
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.16.75, i64 noundef %1) #26
  unreachable

25:                                               ; preds = %21, %17
  %26 = tail call i64 @llvm.umax.i64(i64 %19, i64 1)
  %27 = tail call ptr @calloc(i64 noundef %6, i64 noundef %26) #28
  %28 = icmp eq ptr %27, null
  br i1 %28, label %29, label %30

29:                                               ; preds = %25
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.16.75) #26
  unreachable

30:                                               ; preds = %25
  %31 = getelementptr inbounds nuw i8, ptr %0, i64 64
  %32 = load i64, ptr %31, align 8, !tbaa !37
  %33 = icmp eq i64 %32, 0
  br i1 %33, label %38, label %34

34:                                               ; preds = %30
  %35 = tail call { i64, i1 } @llvm.umul.with.overflow.i64(i64 %32, i64 %1)
  %36 = extractvalue { i64, i1 } %35, 1
  br i1 %36, label %37, label %38

37:                                               ; preds = %34
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.17.76, i64 noundef %1) #26
  unreachable

38:                                               ; preds = %34, %30
  %39 = tail call i64 @llvm.umax.i64(i64 %32, i64 1)
  %40 = tail call ptr @calloc(i64 noundef %6, i64 noundef %39) #28
  %41 = icmp eq ptr %40, null
  br i1 %41, label %42, label %43

42:                                               ; preds = %38
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.17.76) #26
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
  %58 = load ptr, ptr %57, align 8, !tbaa !36
  tail call void @free(ptr noundef %58)
  store ptr %7, ptr %0, align 8, !tbaa !30
  store ptr %14, ptr %53, align 8, !tbaa !32
  store ptr %27, ptr %55, align 8, !tbaa !34
  store ptr %40, ptr %57, align 8, !tbaa !36
  %59 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %60 = load i64, ptr %59, align 8, !tbaa !22
  %61 = getelementptr inbounds nuw i8, ptr %0, i64 40
  store i64 %60, ptr %61, align 8, !tbaa !76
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
  br i1 %76, label %71, label %78, !llvm.loop !77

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
  %88 = load ptr, ptr %52, align 8, !tbaa !36
  %89 = mul i64 %63, %32
  %90 = getelementptr inbounds i8, ptr %88, i64 %89
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %87, ptr align 1 %90, i64 %32, i1 false)
  br label %91

91:                                               ; preds = %62, %78
  %92 = add nuw nsw i64 %63, 1
  %93 = icmp eq i64 %92, %46
  br i1 %93, label %.loopexit, label %62, !llvm.loop !78
}

; Function Attrs: nounwind uwtable
define dso_local void @buchar_assoc_insert(ptr noundef captures(none) %0, ptr noundef %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #24 {
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 88
  %5 = load ptr, ptr %4, align 8, !tbaa !28
  %6 = tail call i64 %5(i64 noundef 0, ptr noundef %1, ptr noundef null) #26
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
  %32 = tail call i64 %31(i64 noundef 1, ptr noundef %30, ptr noundef %1) #26
  %33 = icmp eq i64 %32, 0
  br i1 %33, label %34, label %36

34:                                               ; preds = %26, %21, %15
  %35 = add nuw i64 %17, 1
  br label %15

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
  %42 = tail call ptr @calloc(i64 noundef 1, i64 noundef %41) #28
  %43 = icmp eq ptr %42, null
  br i1 %43, label %44, label %45

44:                                               ; preds = %.loopexit
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.18.77) #26
  unreachable

45:                                               ; preds = %.loopexit
  %46 = getelementptr inbounds nuw i8, ptr %0, i64 64
  %47 = load i64, ptr %46, align 8, !tbaa !37
  %48 = tail call i64 @llvm.umax.i64(i64 %47, i64 1)
  %49 = tail call ptr @calloc(i64 noundef 1, i64 noundef %48) #28
  %50 = icmp eq ptr %49, null
  br i1 %50, label %51, label %52

51:                                               ; preds = %45
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.19.78) #26
  unreachable

52:                                               ; preds = %45
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %42, ptr align 1 %1, i64 %40, i1 false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %49, ptr align 1 %2, i64 %47, i1 false)
  %53 = load i64, ptr %7, align 8, !tbaa !29
  %54 = icmp eq i64 %53, 0
  br i1 %54, label %62, label %55

55:                                               ; preds = %52
  %56 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %57 = load i64, ptr %56, align 8, !tbaa !76
  %58 = shl i64 %57, 2
  %59 = add i64 %58, 4
  %60 = mul i64 %53, 3
  %61 = icmp sgt i64 %59, %60
  br i1 %61, label %62, label %65

62:                                               ; preds = %55, %52
  %63 = shl i64 %53, 1
  %64 = select i1 %54, i64 8, i64 %63
  tail call fastcc void @buchar_assoc_rehash(ptr noundef nonnull %0, i64 noundef %64)
  br label %65

65:                                               ; preds = %62, %55
  tail call fastcc void @assoc_insert_absent(ptr noundef nonnull %0, ptr noundef %42, ptr noundef %49, i64 noundef %6)
  tail call void @free(ptr noundef nonnull %42)
  tail call void @free(ptr noundef nonnull %49)
  ret void
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define internal fastcc void @assoc_duplicate_error() unnamed_addr #25 {
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #29
  unreachable
}

; Function Attrs: nounwind uwtable
define internal fastcc void @assoc_insert_absent(ptr noundef captures(none) %0, ptr noundef nonnull readonly captures(none) %1, ptr noundef nonnull readonly captures(none) %2, i64 noundef %3) unnamed_addr #18 {
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %6 = load i64, ptr %5, align 8, !tbaa !29
  %7 = add i64 %6, -1
  %8 = load ptr, ptr %0, align 8, !tbaa !30
  %9 = and i64 %7, %3
  %10 = getelementptr inbounds i8, ptr %8, i64 %9
  %11 = load i8, ptr %10, align 1, !tbaa !31
  %12 = icmp eq i8 %11, 0
  br i1 %12, label %.loopexit, label %.preheader

.preheader:                                       ; preds = %4, %.preheader
  %13 = phi i8 [ %23, %.preheader ], [ %11, %4 ]
  %14 = phi i64 [ %21, %.preheader ], [ %9, %4 ]
  %15 = phi i64 [ %19, %.preheader ], [ -1, %4 ]
  %16 = icmp eq i8 %13, 2
  %17 = icmp eq i64 %15, -1
  %18 = select i1 %16, i1 %17, i1 false
  %19 = select i1 %18, i64 %14, i64 %15
  %20 = add i64 %14, 1
  %21 = and i64 %20, %7
  %22 = getelementptr inbounds i8, ptr %8, i64 %21
  %23 = load i8, ptr %22, align 1, !tbaa !31
  %24 = icmp eq i8 %23, 0
  br i1 %24, label %.loopexit, label %.preheader, !llvm.loop !79

.loopexit:                                        ; preds = %.preheader, %4
  %25 = phi i64 [ -1, %4 ], [ %19, %.preheader ]
  %26 = phi i64 [ %9, %4 ], [ %21, %.preheader ]
  %27 = icmp eq i64 %25, -1
  %28 = select i1 %27, i64 %26, i64 %25
  %29 = getelementptr inbounds i8, ptr %8, i64 %28
  store i8 1, ptr %29, align 1, !tbaa !31
  %30 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %31 = load ptr, ptr %30, align 8, !tbaa !32
  %32 = getelementptr inbounds i64, ptr %31, i64 %28
  store i64 %3, ptr %32, align 8, !tbaa !33
  %33 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %34 = load ptr, ptr %33, align 8, !tbaa !34
  %35 = getelementptr inbounds nuw i8, ptr %0, i64 56
  %36 = load i64, ptr %35, align 8, !tbaa !35
  %37 = mul i64 %36, %28
  %38 = getelementptr inbounds i8, ptr %34, i64 %37
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %38, ptr nonnull align 1 %1, i64 %36, i1 false)
  %39 = getelementptr inbounds nuw i8, ptr %0, i64 72
  %40 = load ptr, ptr %39, align 8, !tbaa !40
  %.not.i = icmp eq ptr %40, null
  br i1 %.not.i, label %buchar_arc_elem_copyin.exit, label %do.i

do.i:                                             ; preds = %.loopexit
  %41 = load ptr, ptr %33, align 8, !tbaa !34
  %42 = load i64, ptr %35, align 8, !tbaa !35
  %43 = mul i64 %42, %28
  %44 = getelementptr inbounds i8, ptr %41, i64 %43
  tail call void %40(i64 0, ptr %44) #26
  br label %buchar_arc_elem_copyin.exit

buchar_arc_elem_copyin.exit:                      ; preds = %.loopexit, %do.i
  %45 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %46 = load ptr, ptr %45, align 8, !tbaa !36
  %47 = getelementptr inbounds nuw i8, ptr %0, i64 64
  %48 = load i64, ptr %47, align 8, !tbaa !37
  %49 = mul i64 %48, %28
  %50 = getelementptr inbounds i8, ptr %46, i64 %49
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %50, ptr nonnull align 1 %2, i64 %48, i1 false)
  %51 = getelementptr inbounds nuw i8, ptr %0, i64 80
  %52 = load ptr, ptr %51, align 8, !tbaa !41
  %.not.i1 = icmp eq ptr %52, null
  br i1 %.not.i1, label %buchar_arc_elem_copyin.exit3, label %do.i2

do.i2:                                            ; preds = %buchar_arc_elem_copyin.exit
  %53 = load ptr, ptr %45, align 8, !tbaa !36
  %54 = load i64, ptr %47, align 8, !tbaa !37
  %55 = mul i64 %54, %28
  %56 = getelementptr inbounds i8, ptr %53, i64 %55
  tail call void %52(i64 0, ptr %56) #26
  br label %buchar_arc_elem_copyin.exit3

buchar_arc_elem_copyin.exit3:                     ; preds = %buchar_arc_elem_copyin.exit, %do.i2
  %57 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %58 = load i64, ptr %57, align 8, !tbaa !22
  %59 = add i64 %58, 1
  store i64 %59, ptr %57, align 8, !tbaa !22
  br i1 %27, label %60, label %64

60:                                               ; preds = %buchar_arc_elem_copyin.exit3
  %61 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %62 = load i64, ptr %61, align 8, !tbaa !76
  %63 = add i64 %62, 1
  store i64 %63, ptr %61, align 8, !tbaa !76
  br label %64

64:                                               ; preds = %60, %buchar_arc_elem_copyin.exit3
  ret void
}

; Function Attrs: nounwind uwtable
define dso_local range(i64 0, 2) i64 @buchar_assoc_put(ptr noundef captures(none) %0, ptr noundef %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #18 {
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 88
  %5 = load ptr, ptr %4, align 8, !tbaa !28
  %6 = tail call i64 %5(i64 noundef 0, ptr noundef %1, ptr noundef null) #26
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
  %32 = tail call i64 %31(i64 noundef 1, ptr noundef %30, ptr noundef %1) #26
  %33 = icmp eq i64 %32, 0
  br i1 %33, label %34, label %36

34:                                               ; preds = %26, %21, %15
  %35 = add nuw i64 %17, 1
  br label %15

36:                                               ; preds = %26
  %37 = icmp sgt i64 %17, -1
  br i1 %37, label %38, label %.loopexit

38:                                               ; preds = %36
  %39 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %40 = load ptr, ptr %39, align 8, !tbaa !36
  %41 = getelementptr inbounds nuw i8, ptr %0, i64 64
  %42 = load i64, ptr %41, align 8, !tbaa !37
  %43 = tail call i64 @llvm.umax.i64(i64 %42, i64 1)
  %44 = tail call ptr @calloc(i64 noundef 1, i64 noundef %43) #28
  %45 = icmp eq ptr %44, null
  br i1 %45, label %46, label %47

46:                                               ; preds = %38
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.20.79) #26
  unreachable

47:                                               ; preds = %38
  %48 = mul i64 %42, %17
  %49 = getelementptr inbounds i8, ptr %40, i64 %48
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %44, ptr align 1 %2, i64 %42, i1 false)
  %50 = getelementptr inbounds nuw i8, ptr %0, i64 80
  %51 = load ptr, ptr %50, align 8, !tbaa !41
  %.not.i = icmp eq ptr %51, null
  br i1 %.not.i, label %buchar_arc_elem_release.exit, label %buchar_arc_elem_copyin.exit

buchar_arc_elem_copyin.exit:                      ; preds = %47
  tail call void %51(i64 0, ptr nonnull %44) #26
  %.pr = load ptr, ptr %50, align 8, !tbaa !41
  %.not.i6 = icmp eq ptr %.pr, null
  br i1 %.not.i6, label %buchar_arc_elem_release.exit, label %do.i7

do.i7:                                            ; preds = %buchar_arc_elem_copyin.exit
  tail call void %.pr(i64 2, ptr %49) #26
  br label %buchar_arc_elem_release.exit

buchar_arc_elem_release.exit:                     ; preds = %47, %buchar_arc_elem_copyin.exit, %do.i7
  %52 = load i64, ptr %41, align 8, !tbaa !37
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %49, ptr nonnull align 1 %44, i64 %52, i1 false)
  br label %80

.loopexit:                                        ; preds = %15, %3, %36
  %53 = getelementptr inbounds nuw i8, ptr %0, i64 56
  %54 = load i64, ptr %53, align 8, !tbaa !35
  %55 = tail call i64 @llvm.umax.i64(i64 %54, i64 1)
  %56 = tail call ptr @calloc(i64 noundef 1, i64 noundef %55) #28
  %57 = icmp eq ptr %56, null
  br i1 %57, label %58, label %59

58:                                               ; preds = %.loopexit
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.21.80) #26
  unreachable

59:                                               ; preds = %.loopexit
  %60 = getelementptr inbounds nuw i8, ptr %0, i64 64
  %61 = load i64, ptr %60, align 8, !tbaa !37
  %62 = tail call i64 @llvm.umax.i64(i64 %61, i64 1)
  %63 = tail call ptr @calloc(i64 noundef 1, i64 noundef %62) #28
  %64 = icmp eq ptr %63, null
  br i1 %64, label %65, label %66

65:                                               ; preds = %59
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.20.79) #26
  unreachable

66:                                               ; preds = %59
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %56, ptr align 1 %1, i64 %54, i1 false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %63, ptr align 1 %2, i64 %61, i1 false)
  %67 = load i64, ptr %7, align 8, !tbaa !29
  %68 = icmp eq i64 %67, 0
  br i1 %68, label %76, label %69

69:                                               ; preds = %66
  %70 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %71 = load i64, ptr %70, align 8, !tbaa !76
  %72 = shl i64 %71, 2
  %73 = add i64 %72, 4
  %74 = mul i64 %67, 3
  %75 = icmp sgt i64 %73, %74
  br i1 %75, label %76, label %79

76:                                               ; preds = %69, %66
  %77 = shl i64 %67, 1
  %78 = select i1 %68, i64 8, i64 %77
  tail call fastcc void @buchar_assoc_rehash(ptr noundef nonnull %0, i64 noundef %78)
  br label %79

79:                                               ; preds = %76, %69
  tail call fastcc void @assoc_insert_absent(ptr noundef nonnull %0, ptr noundef %56, ptr noundef %63, i64 noundef %6)
  tail call void @free(ptr noundef nonnull %56)
  br label %80

80:                                               ; preds = %79, %buchar_arc_elem_release.exit
  %81 = phi ptr [ %63, %79 ], [ %44, %buchar_arc_elem_release.exit ]
  %82 = phi i64 [ 1, %79 ], [ 0, %buchar_arc_elem_release.exit ]
  tail call void @free(ptr noundef nonnull %81)
  ret i64 %82
}

; Function Attrs: nounwind uwtable
define dso_local range(i64 0, 2) i64 @buchar_assoc_contains(ptr noundef readonly captures(none) %0, ptr noundef %1) local_unnamed_addr #24 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 88
  %4 = load ptr, ptr %3, align 8, !tbaa !28
  %5 = tail call i64 %4(i64 noundef 0, ptr noundef %1, ptr noundef null) #26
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
  %31 = tail call i64 %30(i64 noundef 1, ptr noundef %29, ptr noundef %1) #26
  %32 = icmp eq i64 %31, 0
  br i1 %32, label %33, label %35

33:                                               ; preds = %25, %20, %14
  %34 = add nuw i64 %16, 1
  br label %14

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
define dso_local void @buchar_assoc_remove(ptr noundef captures(none) %0, ptr noundef %1) local_unnamed_addr #18 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 88
  %4 = load ptr, ptr %3, align 8, !tbaa !28
  %5 = tail call i64 %4(i64 noundef 0, ptr noundef %1, ptr noundef null) #26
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
  %31 = tail call i64 %30(i64 noundef 1, ptr noundef %29, ptr noundef %1) #26
  %32 = icmp eq i64 %31, 0
  br i1 %32, label %33, label %35

33:                                               ; preds = %25, %20, %14
  %34 = add nuw i64 %16, 1
  br label %14

35:                                               ; preds = %25
  %36 = icmp slt i64 %16, 0
  br i1 %36, label %.loopexit, label %37

37:                                               ; preds = %35
  %38 = getelementptr inbounds nuw i8, ptr %0, i64 72
  %39 = load ptr, ptr %38, align 8, !tbaa !40
  %.not.i = icmp eq ptr %39, null
  br i1 %.not.i, label %buchar_arc_elem_release.exit, label %do.i

do.i:                                             ; preds = %37
  %40 = load ptr, ptr %11, align 8, !tbaa !34
  %41 = load i64, ptr %13, align 8, !tbaa !35
  %42 = mul i64 %41, %16
  %43 = getelementptr inbounds i8, ptr %40, i64 %42
  tail call void %39(i64 2, ptr %43) #26
  br label %buchar_arc_elem_release.exit

buchar_arc_elem_release.exit:                     ; preds = %37, %do.i
  %44 = getelementptr inbounds nuw i8, ptr %0, i64 80
  %45 = load ptr, ptr %44, align 8, !tbaa !41
  %.not.i2 = icmp eq ptr %45, null
  br i1 %.not.i2, label %buchar_arc_elem_release.exit4, label %do.i3

do.i3:                                            ; preds = %buchar_arc_elem_release.exit
  %46 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %47 = load ptr, ptr %46, align 8, !tbaa !36
  %48 = getelementptr inbounds nuw i8, ptr %0, i64 64
  %49 = load i64, ptr %48, align 8, !tbaa !37
  %50 = mul i64 %49, %16
  %51 = getelementptr inbounds i8, ptr %47, i64 %50
  tail call void %45(i64 2, ptr %51) #26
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
define dso_local ptr @buchar_assoc_value_addr(ptr noundef readonly captures(none) %0, ptr noundef %1) local_unnamed_addr #24 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 88
  %4 = load ptr, ptr %3, align 8, !tbaa !28
  %5 = tail call i64 %4(i64 noundef 0, ptr noundef %1, ptr noundef null) #26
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
  %31 = tail call i64 %30(i64 noundef 1, ptr noundef %29, ptr noundef %1) #26
  %32 = icmp eq i64 %31, 0
  br i1 %32, label %33, label %35

33:                                               ; preds = %25, %20, %14
  %34 = add nuw i64 %16, 1
  br label %14

35:                                               ; preds = %25
  %36 = icmp slt i64 %16, 0
  br i1 %36, label %.loopexit, label %37

.loopexit:                                        ; preds = %14, %2, %35
  tail call fastcc void @assoc_missing_error()
  unreachable

37:                                               ; preds = %35
  %38 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %39 = load ptr, ptr %38, align 8, !tbaa !36
  %40 = getelementptr inbounds nuw i8, ptr %0, i64 64
  %41 = load i64, ptr %40, align 8, !tbaa !37
  %42 = mul i64 %41, %16
  %43 = getelementptr inbounds i8, ptr %39, i64 %42
  ret ptr %43
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define internal fastcc void @assoc_missing_error() unnamed_addr #25 {
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.139)
  tail call void @exit(i32 noundef 1) #29
  unreachable
}

; Function Attrs: nounwind uwtable
define dso_local void @buchar_assoc_clear(ptr noundef captures(none) %0) local_unnamed_addr #18 {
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
  %22 = load ptr, ptr %6, align 8, !tbaa !40
  %.not.i = icmp eq ptr %22, null
  br i1 %.not.i, label %buchar_arc_elem_release.exit, label %do.i

do.i:                                             ; preds = %21
  %23 = load ptr, ptr %7, align 8, !tbaa !34
  %24 = load i64, ptr %8, align 8, !tbaa !35
  %25 = mul i64 %24, %16
  %26 = getelementptr inbounds i8, ptr %23, i64 %25
  tail call void %22(i64 2, ptr %26) #26
  br label %buchar_arc_elem_release.exit

buchar_arc_elem_release.exit:                     ; preds = %21, %do.i
  %27 = load ptr, ptr %9, align 8, !tbaa !41
  %.not.i3 = icmp eq ptr %27, null
  br i1 %.not.i3, label %buchar_arc_elem_release.exit5, label %do.i4

do.i4:                                            ; preds = %buchar_arc_elem_release.exit
  %28 = load ptr, ptr %10, align 8, !tbaa !36
  %29 = load i64, ptr %11, align 8, !tbaa !37
  %30 = mul i64 %29, %16
  %31 = getelementptr inbounds i8, ptr %28, i64 %30
  tail call void %27(i64 2, ptr %31) #26
  br label %buchar_arc_elem_release.exit5

buchar_arc_elem_release.exit5:                    ; preds = %buchar_arc_elem_release.exit, %do.i4
  %32 = load i64, ptr %2, align 8, !tbaa !29
  br label %33

33:                                               ; preds = %14, %buchar_arc_elem_release.exit5
  %34 = phi i64 [ %15, %14 ], [ %32, %buchar_arc_elem_release.exit5 ]
  %35 = add nuw nsw i64 %16, 1
  %36 = icmp slt i64 %35, %34
  br i1 %36, label %14, label %12, !llvm.loop !42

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
define dso_local nonnull ptr @buchar_assoc_clone(ptr noundef readonly captures(none) %0) local_unnamed_addr #18 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 64
  %4 = load <2 x i64>, ptr %2, align 8, !tbaa !33
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 72
  %6 = load <2 x ptr>, ptr %5, align 8, !tbaa !69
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.13.72) #26
  unreachable

25:                                               ; preds = %bucle_arc_alloc.exit
  %26 = getelementptr i8, ptr %hdr.i, i64 72
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(56) %payload.i, i8 0, i64 56, i1 false)
  store <2 x i64> %4, ptr %26, align 8, !tbaa !33
  %27 = getelementptr i8, ptr %hdr.i, i64 88
  store <2 x ptr> %6, ptr %27, align 8, !tbaa !69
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
  %47 = load ptr, ptr %34, align 8, !tbaa !36
  %48 = load i64, ptr %3, align 8, !tbaa !37
  %49 = mul i64 %48, %37
  %50 = getelementptr inbounds i8, ptr %47, i64 %49
  tail call void @buchar_assoc_insert(ptr noundef nonnull %payload.i, ptr noundef %46, ptr noundef %50)
  %51 = load i64, ptr %29, align 8, !tbaa !29
  br label %52

52:                                               ; preds = %35, %42
  %53 = phi i64 [ %36, %35 ], [ %51, %42 ]
  %54 = add nuw nsw i64 %37, 1
  %55 = icmp slt i64 %54, %53
  br i1 %55, label %35, label %.loopexit, !llvm.loop !80
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #25 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.116, ptr noundef nonnull @.str.111) #26
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.116, ptr noundef %0) #26
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.140)
  tail call void @exit(i32 noundef 1) #29
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #25 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.116, ptr noundef nonnull @.str.2.113) #26
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.116, ptr noundef %0) #26
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.116, ptr noundef nonnull @.str.3.114) #26
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.117, i64 noundef %1) #26
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.141)
  tail call void @exit(i32 noundef 1) #29
  unreachable
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i64 0, 2) i64 @buchar_variant_eq(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #14 {
  %3 = load i64, ptr %0, align 8, !tbaa !81
  %4 = load i64, ptr %1, align 8, !tbaa !81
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
  %38 = load i64, ptr %34, align 8, !tbaa !44
  %39 = load i64, ptr %37, align 8, !tbaa !44
  %40 = icmp eq i64 %38, %39
  br i1 %40, label %41, label %buchar_string_eq.exit

41:                                               ; preds = %31
  %42 = getelementptr inbounds nuw i8, ptr %34, i64 16
  %43 = load ptr, ptr %42, align 8, !tbaa !38
  %44 = getelementptr inbounds nuw i8, ptr %37, i64 16
  %45 = load ptr, ptr %44, align 8, !tbaa !38
  %46 = tail call i32 @memcmp(ptr noundef %43, ptr noundef %45, i64 noundef %38)
  %47 = icmp eq i32 %46, 0
  br label %buchar_string_eq.exit

buchar_string_eq.exit:                            ; preds = %41, %31, %6, %19, %25, %2, %13, %7
  %.shrunk = phi i1 [ false, %6 ], [ %30, %25 ], [ %12, %7 ], [ %18, %13 ], [ false, %2 ], [ false, %19 ], [ %47, %41 ], [ false, %31 ]
  %48 = zext i1 %.shrunk to i64
  ret i64 %48
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_complex_noeol(double noundef %0, double noundef %1) local_unnamed_addr #5 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.134, double noundef %0) #26
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.135, double noundef %1) #26
  %putchar = tail call i32 @putchar(i32 105)
  ret void
}

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #1

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #1

attributes #0 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) }
attributes #1 = { nofree nounwind }
attributes #2 = { nofree norecurse nounwind memory(read, inaccessiblemem: write, target_mem0: none, target_mem1: none) }
attributes #3 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) }
attributes #4 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #5 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #6 = { nofree noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #7 = { mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #8 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #9 = { mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem0: none, target_mem1: none) "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #10 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #11 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #12 = { nofree nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #13 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #14 = { mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #15 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: read) "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #16 = { mustprogress nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write) }
attributes #17 = { nofree norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #18 = { nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #19 = { "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #20 = { mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #21 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #22 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #23 = { mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #24 = { nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #25 = { cold nofree noreturn nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #26 = { nounwind }
attributes #27 = { allocsize(0) }
attributes #28 = { allocsize(0,1) }
attributes #29 = { cold noreturn nounwind }

!llvm.dbg.cu = !{!0, !2, !4, !6, !8, !10}
!llvm.ident = !{!12}
!llvm.errno.tbaa = !{!13}
!llvm.module.flags = !{!17, !18, !19, !20, !21}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "<repo>/languages/buchar/runtime/buchar_rt.c", directory: "<build>")
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "<repo>/languages/buchar/runtime/buchar_string_rt.c", directory: "<build>")
!4 = distinct !DICompileUnit(language: DW_LANG_C11, file: !5, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!5 = !DIFile(filename: "<repo>/languages/buchar/runtime/buchar_collections_rt.c", directory: "<build>")
!6 = distinct !DICompileUnit(language: DW_LANG_C11, file: !7, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!7 = !DIFile(filename: "<repo>/src/compiler/backend/runtime/fragments/bucle_oom_rt.c", directory: "<build>")
!8 = distinct !DICompileUnit(language: DW_LANG_C11, file: !9, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!9 = !DIFile(filename: "<repo>/languages/buchar/runtime/buchar_variant_rt.c", directory: "<build>")
!10 = distinct !DICompileUnit(language: DW_LANG_C11, file: !11, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!11 = !DIFile(filename: "<repo>/languages/buchar/runtime/buchar_complex_rt.c", directory: "<build>")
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
!36 = !{!23, !25, i64 24}
!37 = !{!23, !27, i64 64}
!38 = !{!39, !24, i64 16}
!39 = !{!"BucleString", !27, i64 0, !27, i64 8, !24, i64 16}
!40 = !{!23, !25, i64 72}
!41 = !{!23, !25, i64 80}
!42 = distinct !{!42, !43}
!43 = !{!"llvm.loop.mustprogress"}
!44 = !{!39, !27, i64 0}
!45 = distinct !{!45, !43}
!46 = distinct !{!46, !47}
!47 = !{!"llvm.loop.unroll.disable"}
!48 = !{!39, !27, i64 8}
!49 = !{!50, !25, i64 40}
!50 = !{!"BucharDynArray", !25, i64 0, !26, i64 8, !27, i64 16, !27, i64 24, !27, i64 32, !25, i64 40}
!51 = !{!50, !25, i64 0}
!52 = !{!50, !27, i64 24}
!53 = !{!50, !27, i64 32}
!54 = !{!50, !26, i64 8}
!55 = !{!56, !25, i64 32}
!56 = !{!"BucharList", !25, i64 0, !27, i64 8, !27, i64 16, !27, i64 24, !25, i64 32}
!57 = !{!56, !25, i64 0}
!58 = !{!56, !27, i64 8}
!59 = !{!56, !27, i64 24}
!60 = !{!61, !27, i64 32}
!61 = !{!"BucharSet", !25, i64 0, !27, i64 8, !27, i64 16, !27, i64 24, !27, i64 32, !25, i64 40, !25, i64 48}
!62 = !{!61, !27, i64 24}
!63 = !{!61, !25, i64 0}
!64 = !{!61, !25, i64 40}
!65 = distinct !{!65, !43}
!66 = distinct !{!66, !43}
!67 = !{!50, !27, i64 16}
!68 = !{!56, !27, i64 16}
!69 = !{!25, !25, i64 0}
!70 = distinct !{!70, !43}
!71 = distinct !{!71, !43}
!72 = !{!61, !27, i64 8}
!73 = !{!61, !27, i64 16}
!74 = !{!61, !25, i64 48}
!75 = distinct !{!75, !43}
!76 = !{!23, !27, i64 40}
!77 = distinct !{!77, !43}
!78 = distinct !{!78, !43}
!79 = distinct !{!79, !43}
!80 = distinct !{!80, !43}
!81 = !{!82, !27, i64 0}
!82 = !{!"BucharVariant", !27, i64 0, !15, i64 8}
