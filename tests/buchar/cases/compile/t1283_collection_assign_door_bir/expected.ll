; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@__bucle.src.6.values = local_unnamed_addr global ptr null
@__bucle.src.5.other = local_unnamed_addr global ptr null
@.str.lit.178 = private unnamed_addr constant [2 x i8] c"a\00", align 1
@.str.lit.76 = private unnamed_addr constant [1 x i8] zeroinitializer, align 1
@.str.38 = private unnamed_addr constant [3 x i8] c"%g\00", align 1
@kBucharStringTypeId = internal unnamed_addr global i32 0, align 4
@kBucharStringDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str.40, i64 24, ptr @buchar_string_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str.40 = private unnamed_addr constant [7 x i8] c"string\00", align 1
@kBucharDynArrayTypeId = internal unnamed_addr global i32 0, align 4
@kBucharDynArrayDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str.63, i64 40, ptr @buchar_dynarray_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str.63 = private unnamed_addr constant [9 x i8] c"dynarray\00", align 1
@.str.2.65 = private unnamed_addr constant [16 x i8] c"dynarray index \00", align 1
@.str.3.66 = private unnamed_addr constant [19 x i8] c" out of range [0, \00", align 1
@.str.5.68 = private unnamed_addr constant [15 x i8] c"dynarray.clone\00", align 1
@kBucharListTypeId = internal unnamed_addr global i32 0, align 4
@kBucharListDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str.7.70, i64 40, ptr @buchar_list_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str.7.70 = private unnamed_addr constant [5 x i8] c"list\00", align 1
@.str.8.71 = private unnamed_addr constant [12 x i8] c"list index \00", align 1
@.str.10.73 = private unnamed_addr constant [11 x i8] c"list.clone\00", align 1
@.str.23.86 = private unnamed_addr constant [13 x i8] c"list.reserve\00", align 1
@.str.109 = private unnamed_addr constant [34 x i8] c"runtime error: out of memory in '\00", align 1
@.str.3.112 = private unnamed_addr constant [15 x i8] c"' cannot hold \00", align 1
@.str.6.115 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat
@.bucle_arc_site = private unnamed_addr constant [18 x i8] c"ARC type registry\00", align 1
@pool_current_page = internal unnamed_addr global [17 x ptr] zeroinitializer, align 16
@.str.156 = private unnamed_addr constant [5 x i8] c"free\00", align 1
@pool_empty_count = internal unnamed_addr global i32 0, align 4
@pool_empty_pages = internal unnamed_addr global ptr null, align 8
@.str.1.157 = private unnamed_addr constant [8 x i8] c"realloc\00", align 1
@pool_partial_pages = internal unnamed_addr global [17 x ptr] zeroinitializer, align 16
@.str.2.158 = private unnamed_addr constant [17 x i8] c"runtime error: '\00", align 1
@.str.4.160 = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@str.169 = private unnamed_addr constant [2 x i8] c")\00", align 1
@str.170 = private unnamed_addr constant [2 x i8] c"'\00", align 1
@str.171 = private unnamed_addr constant [10 x i8] c" elements\00", align 1
@str.172 = private unnamed_addr constant [52 x i8] c"' of a block the program allocator did not allocate\00", align 1

; Function Attrs: uwtable
define noundef i64 @main() local_unnamed_addr #0 {
entry:
  %0 = alloca { ptr, ptr }, align 8
  %1 = alloca i64, align 8
  store ptr null, ptr @__bucle.src.6.values, align 8
  %2 = alloca i64, align 8
  store ptr null, ptr @__bucle.src.5.other, align 8
  %3 = alloca i64, align 8
  %4 = alloca { ptr, ptr }, align 8
  store i64 3, ptr %2, align 8
  %5 = call noundef nonnull align 8 dereferenceable(48) ptr @buchar_dynarray_new_shaped(i64 1, i64 8, ptr nonnull %2)
  %6 = load ptr, ptr %5, align 8, !tbaa !42
  %7 = getelementptr inbounds nuw i8, ptr %5, i64 24
  store double 1.000000e+00, ptr %6, align 8
  %8 = load ptr, ptr %5, align 8, !tbaa !42
  %9 = load i64, ptr %7, align 8, !tbaa !44
  %10 = getelementptr inbounds i8, ptr %8, i64 %9
  store double 2.000000e+00, ptr %10, align 8
  %11 = load ptr, ptr %5, align 8, !tbaa !42
  %12 = load i64, ptr %7, align 8, !tbaa !44
  %13 = shl i64 %12, 1
  %14 = getelementptr inbounds i8, ptr %11, i64 %13
  store double 3.000000e+00, ptr %14, align 8
  store ptr %5, ptr @__bucle.src.6.values, align 8
  store i64 3, ptr %3, align 8
  %15 = call noundef nonnull align 8 dereferenceable(48) ptr @buchar_dynarray_new_shaped(i64 1, i64 8, ptr nonnull %3)
  %16 = load ptr, ptr %15, align 8, !tbaa !42
  %17 = getelementptr inbounds nuw i8, ptr %15, i64 24
  store double 4.000000e+00, ptr %16, align 8
  %18 = load ptr, ptr %15, align 8, !tbaa !42
  %19 = load i64, ptr %17, align 8, !tbaa !44
  %20 = getelementptr inbounds i8, ptr %18, i64 %19
  store double 5.000000e+00, ptr %20, align 8
  %21 = load ptr, ptr %15, align 8, !tbaa !42
  %22 = load i64, ptr %17, align 8, !tbaa !44
  %23 = shl i64 %22, 1
  %24 = getelementptr inbounds i8, ptr %21, i64 %23
  store double 6.000000e+00, ptr %24, align 8
  store ptr %15, ptr @__bucle.src.5.other, align 8
  %hdr.i.i = getelementptr i8, ptr %15, i64 -16
  %rc.i.i = load i64, ptr %hdr.i.i, align 8
  %25 = add i64 %rc.i.i, 1
  store i64 %25, ptr %hdr.i.i, align 8
  %26 = load ptr, ptr @__bucle.src.6.values, align 8
  %27 = tail call ptr @buchar_dynarray_assign(ptr %26, ptr nonnull align 8 dereferenceable(48) %15)
  store ptr %27, ptr @__bucle.src.6.values, align 8
  %rc.i4.i = load i64, ptr %hdr.i.i, align 8
  %rc1.i.i = add i64 %rc.i4.i, -1
  store i64 %rc1.i.i, ptr %hdr.i.i, align 8
  %28 = icmp eq i64 %rc1.i.i, 0
  br i1 %28, label %do_free.i.i, label %__bucle.src.6.refill.exit

do_free.i.i:                                      ; preds = %entry
  %tidp.i.i = getelementptr i8, ptr %15, i64 -8
  %tid.i.i = load i32, ptr %tidp.i.i, align 8
  %29 = add i32 %tid.i.i, -1
  %30 = icmp ult i32 %29, 63
  br i1 %30, label %lookup_desc.i.i, label %skip_dtor.i.i

lookup_desc.i.i:                                  ; preds = %do_free.i.i
  %idx.i.i = zext nneg i32 %tid.i.i to i64
  %slot.i.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i
  %desc.i.i = load ptr, ptr %slot.i.i, align 8
  %31 = icmp eq ptr %desc.i.i, null
  br i1 %31, label %skip_dtor.i.i, label %read_dtor.i.i

read_dtor.i.i:                                    ; preds = %lookup_desc.i.i
  %dtorp.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i, i64 16
  %dtor.i.i = load ptr, ptr %dtorp.i.i, align 8
  %32 = icmp eq ptr %dtor.i.i, null
  br i1 %32, label %skip_dtor.i.i, label %call_dtor.i.i

call_dtor.i.i:                                    ; preds = %read_dtor.i.i
  tail call void %dtor.i.i(ptr nonnull align 8 dereferenceable(48) %15)
  br label %skip_dtor.i.i

skip_dtor.i.i:                                    ; preds = %call_dtor.i.i, %read_dtor.i.i, %lookup_desc.i.i, %do_free.i.i
  tail call void @bucle_pool_free(ptr %hdr.i.i)
  %.pre = load ptr, ptr @__bucle.src.6.values, align 8, !tbaa !42
  br label %__bucle.src.6.refill.exit

__bucle.src.6.refill.exit:                        ; preds = %entry, %skip_dtor.i.i
  %33 = phi ptr [ %27, %entry ], [ %.pre, %skip_dtor.i.i ]
  %34 = getelementptr inbounds nuw i8, ptr %33, i64 40
  %35 = load i64, ptr %34, align 8, !tbaa !44
  %36 = icmp sgt i64 %35, 2
  br i1 %36, label %buchar_dynarray_addr1.exit, label %37

37:                                               ; preds = %__bucle.src.6.refill.exit
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 2, i64 noundef %35)
  unreachable

buchar_dynarray_addr1.exit:                       ; preds = %__bucle.src.6.refill.exit
  %38 = load ptr, ptr %33, align 8, !tbaa !42
  %39 = getelementptr inbounds nuw i8, ptr %33, i64 24
  %40 = load i64, ptr %39, align 8, !tbaa !44
  %41 = shl i64 %40, 1
  %42 = getelementptr inbounds i8, ptr %38, i64 %41
  %43 = load double, ptr %42, align 8, !tbaa !46
  %44 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.38, double noundef %43) #31
  %putchar.i = tail call i32 @putchar(i32 10)
  call void @llvm.lifetime.start.p0(ptr nonnull %1)
  store i64 3, ptr %1, align 8
  %45 = call noundef nonnull align 8 dereferenceable(48) ptr @buchar_dynarray_new_shaped(i64 1, i64 8, ptr nonnull %1)
  call void @llvm.lifetime.end.p0(ptr nonnull %1)
  %46 = load ptr, ptr @__bucle.src.6.values, align 8, !tbaa !42
  %47 = icmp eq ptr %46, null
  br i1 %47, label %bucle_arc_release.exit, label %do_release.i

do_release.i:                                     ; preds = %buchar_dynarray_addr1.exit
  %hdr.i = getelementptr i8, ptr %46, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 4
  %rc1.i = add i64 %rc.i, -1
  store i64 %rc1.i, ptr %hdr.i, align 4
  %48 = icmp eq i64 %rc1.i, 0
  br i1 %48, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %do_release.i
  %tidp.i = getelementptr i8, ptr %46, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %49 = add i32 %tid.i, -1
  %50 = icmp ult i32 %49, 63
  br i1 %50, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %51 = icmp eq ptr %desc.i, null
  br i1 %51, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %52 = icmp eq ptr %dtor.i, null
  br i1 %52, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %46)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @bucle_pool_free(ptr %hdr.i)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %buchar_dynarray_addr1.exit, %do_release.i, %skip_dtor.i
  store ptr %45, ptr @__bucle.src.6.values, align 8, !tbaa !42
  %53 = getelementptr inbounds nuw i8, ptr %45, i64 40
  %54 = load i64, ptr %53, align 8, !tbaa !44
  %55 = icmp sgt i64 %54, 2
  br i1 %55, label %buchar_dynarray_addr1.exit1, label %56

56:                                               ; preds = %bucle_arc_release.exit
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 2, i64 noundef %54)
  unreachable

buchar_dynarray_addr1.exit1:                      ; preds = %bucle_arc_release.exit
  %57 = load ptr, ptr %45, align 8, !tbaa !42
  %58 = getelementptr inbounds nuw i8, ptr %45, i64 24
  %59 = load i64, ptr %58, align 8, !tbaa !44
  %60 = shl i64 %59, 1
  %61 = getelementptr inbounds i8, ptr %57, i64 %60
  %62 = load double, ptr %61, align 8, !tbaa !46
  %63 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.38, double noundef %62) #31
  %putchar.i2 = tail call i32 @putchar(i32 10)
  %64 = tail call ptr @buchar_list_new(i64 8)
  %65 = getelementptr inbounds nuw i8, ptr %64, i64 8
  %66 = load i64, ptr %65, align 8, !tbaa !48
  %67 = add i64 %66, 1
  %68 = getelementptr inbounds nuw i8, ptr %64, i64 16
  %69 = load i64, ptr %68, align 8, !tbaa !50
  %70 = icmp slt i64 %69, %67
  br i1 %70, label %71, label %buchar_list_append_slot.exit

71:                                               ; preds = %buchar_dynarray_addr1.exit1
  tail call fastcc void @list_grow(ptr noundef nonnull %64, i64 noundef %67) #32
  %.pre75 = load i64, ptr %68, align 8, !tbaa !50
  br label %buchar_list_append_slot.exit

buchar_list_append_slot.exit:                     ; preds = %buchar_dynarray_addr1.exit1, %71
  %72 = phi i64 [ %69, %buchar_dynarray_addr1.exit1 ], [ %.pre75, %71 ]
  store i64 %67, ptr %65, align 8, !tbaa !48
  %73 = load ptr, ptr %64, align 8, !tbaa !51
  %74 = getelementptr inbounds nuw i8, ptr %64, i64 24
  %75 = load i64, ptr %74, align 8, !tbaa !52
  %76 = mul i64 %75, %66
  %77 = getelementptr inbounds i8, ptr %73, i64 %76
  store i64 7, ptr %77, align 4, !tbaa !53
  %78 = add i64 %66, 2
  %79 = icmp slt i64 %72, %78
  br i1 %79, label %80, label %buchar_list_append_slot.exit3

80:                                               ; preds = %buchar_list_append_slot.exit
  tail call fastcc void @list_grow(ptr noundef nonnull %64, i64 noundef %78) #32
  %.pre76 = load ptr, ptr %64, align 8, !tbaa !51
  %.pre77 = load i64, ptr %74, align 8, !tbaa !52
  %.pre78 = load i64, ptr %68, align 8, !tbaa !50
  br label %buchar_list_append_slot.exit3

buchar_list_append_slot.exit3:                    ; preds = %buchar_list_append_slot.exit, %80
  %81 = phi i64 [ %72, %buchar_list_append_slot.exit ], [ %.pre78, %80 ]
  %82 = phi i64 [ %75, %buchar_list_append_slot.exit ], [ %.pre77, %80 ]
  %83 = phi ptr [ %73, %buchar_list_append_slot.exit ], [ %.pre76, %80 ]
  store i64 %78, ptr %65, align 8, !tbaa !48
  %84 = mul i64 %82, %67
  %85 = getelementptr inbounds i8, ptr %83, i64 %84
  store i64 8, ptr %85, align 4, !tbaa !53
  %86 = add i64 %66, 3
  %87 = icmp slt i64 %81, %86
  br i1 %87, label %88, label %buchar_list_append_slot.exit4

88:                                               ; preds = %buchar_list_append_slot.exit3
  tail call fastcc void @list_grow(ptr noundef nonnull %64, i64 noundef %86) #32
  %.pre79 = load ptr, ptr %64, align 8, !tbaa !51
  %.pre80 = load i64, ptr %74, align 8, !tbaa !52
  br label %buchar_list_append_slot.exit4

buchar_list_append_slot.exit4:                    ; preds = %buchar_list_append_slot.exit3, %88
  %89 = phi i64 [ %82, %buchar_list_append_slot.exit3 ], [ %.pre80, %88 ]
  %90 = phi ptr [ %83, %buchar_list_append_slot.exit3 ], [ %.pre79, %88 ]
  store i64 %86, ptr %65, align 8, !tbaa !48
  %91 = mul i64 %89, %78
  %92 = getelementptr inbounds i8, ptr %90, i64 %91
  store i64 9, ptr %92, align 4, !tbaa !53
  %hdr.i.i5 = getelementptr i8, ptr %64, i64 -16
  %rc.i.i6 = load i64, ptr %hdr.i.i5, align 8
  %93 = add i64 %rc.i.i6, 1
  store i64 %93, ptr %hdr.i.i5, align 8
  %94 = tail call ptr @buchar_list_new(i64 8)
  %95 = getelementptr inbounds nuw i8, ptr %94, i64 8
  %96 = load i64, ptr %95, align 8, !tbaa !48
  %97 = add i64 %96, 1
  %98 = getelementptr inbounds nuw i8, ptr %94, i64 16
  %99 = load i64, ptr %98, align 8, !tbaa !50
  %100 = icmp slt i64 %99, %97
  br i1 %100, label %101, label %buchar_list_append_slot.exit.i

101:                                              ; preds = %buchar_list_append_slot.exit4
  tail call fastcc void @list_grow(ptr noundef nonnull %94, i64 noundef %97) #32
  %.pre.i = load i64, ptr %98, align 8, !tbaa !50
  br label %buchar_list_append_slot.exit.i

buchar_list_append_slot.exit.i:                   ; preds = %101, %buchar_list_append_slot.exit4
  %102 = phi i64 [ %99, %buchar_list_append_slot.exit4 ], [ %.pre.i, %101 ]
  store i64 %97, ptr %95, align 8, !tbaa !48
  %103 = load ptr, ptr %94, align 8, !tbaa !51
  %104 = getelementptr inbounds nuw i8, ptr %94, i64 24
  %105 = load i64, ptr %104, align 8, !tbaa !52
  %106 = mul i64 %105, %96
  %107 = getelementptr inbounds i8, ptr %103, i64 %106
  store i64 0, ptr %107, align 4, !tbaa !53
  %108 = add i64 %96, 2
  %109 = icmp slt i64 %102, %108
  br i1 %109, label %110, label %buchar_list_append_slot.exit9.i

110:                                              ; preds = %buchar_list_append_slot.exit.i
  tail call fastcc void @list_grow(ptr noundef nonnull %94, i64 noundef %108) #32
  %.pre31.i = load ptr, ptr %94, align 8, !tbaa !51
  %.pre32.i = load i64, ptr %104, align 8, !tbaa !52
  %.pre33.i = load i64, ptr %98, align 8, !tbaa !50
  br label %buchar_list_append_slot.exit9.i

buchar_list_append_slot.exit9.i:                  ; preds = %110, %buchar_list_append_slot.exit.i
  %111 = phi i64 [ %102, %buchar_list_append_slot.exit.i ], [ %.pre33.i, %110 ]
  %112 = phi i64 [ %105, %buchar_list_append_slot.exit.i ], [ %.pre32.i, %110 ]
  %113 = phi ptr [ %103, %buchar_list_append_slot.exit.i ], [ %.pre31.i, %110 ]
  store i64 %108, ptr %95, align 8, !tbaa !48
  %114 = mul i64 %112, %97
  %115 = getelementptr inbounds i8, ptr %113, i64 %114
  store i64 0, ptr %115, align 4, !tbaa !53
  %116 = add i64 %96, 3
  %117 = icmp slt i64 %111, %116
  br i1 %117, label %118, label %buchar_list_append_slot.exit10.i

118:                                              ; preds = %buchar_list_append_slot.exit9.i
  tail call fastcc void @list_grow(ptr noundef nonnull %94, i64 noundef %116) #32
  %.pre34.i = load ptr, ptr %94, align 8, !tbaa !51
  %.pre35.i = load i64, ptr %104, align 8, !tbaa !52
  %.pre36.i = load i64, ptr %98, align 8, !tbaa !50
  br label %buchar_list_append_slot.exit10.i

buchar_list_append_slot.exit10.i:                 ; preds = %118, %buchar_list_append_slot.exit9.i
  %119 = phi i64 [ %111, %buchar_list_append_slot.exit9.i ], [ %.pre36.i, %118 ]
  %120 = phi i64 [ %112, %buchar_list_append_slot.exit9.i ], [ %.pre35.i, %118 ]
  %121 = phi ptr [ %113, %buchar_list_append_slot.exit9.i ], [ %.pre34.i, %118 ]
  store i64 %116, ptr %95, align 8, !tbaa !48
  %122 = mul i64 %120, %108
  %123 = getelementptr inbounds i8, ptr %121, i64 %122
  store i64 0, ptr %123, align 4, !tbaa !53
  %124 = add i64 %96, 4
  %125 = icmp slt i64 %119, %124
  br i1 %125, label %126, label %buchar_list_append_slot.exit11.i

126:                                              ; preds = %buchar_list_append_slot.exit10.i
  tail call fastcc void @list_grow(ptr noundef nonnull %94, i64 noundef %124) #32
  %.pre37.i = load ptr, ptr %94, align 8, !tbaa !51
  %.pre38.i = load i64, ptr %104, align 8, !tbaa !52
  br label %buchar_list_append_slot.exit11.i

buchar_list_append_slot.exit11.i:                 ; preds = %126, %buchar_list_append_slot.exit10.i
  %127 = phi i64 [ %120, %buchar_list_append_slot.exit10.i ], [ %.pre38.i, %126 ]
  %128 = phi ptr [ %121, %buchar_list_append_slot.exit10.i ], [ %.pre37.i, %126 ]
  store i64 %124, ptr %95, align 8, !tbaa !48
  %129 = mul i64 %127, %116
  %130 = getelementptr inbounds i8, ptr %128, i64 %129
  store i64 0, ptr %130, align 4, !tbaa !53
  %131 = tail call ptr @buchar_list_assign(ptr nonnull %94, ptr nonnull %64)
  %132 = getelementptr inbounds nuw i8, ptr %131, i64 8
  %133 = load i64, ptr %132, align 8, !tbaa !48
  %134 = add i64 %133, -1
  %135 = icmp sgt i64 %133, 0
  br i1 %135, label %do_release.i.i, label %136

136:                                              ; preds = %buchar_list_append_slot.exit11.i
  tail call fastcc void @buchar_list_oob(i64 noundef %134, i64 noundef %133)
  unreachable

do_release.i.i:                                   ; preds = %buchar_list_append_slot.exit11.i
  %137 = load ptr, ptr %131, align 8, !tbaa !51
  %138 = getelementptr inbounds nuw i8, ptr %131, i64 24
  %139 = load i64, ptr %138, align 8, !tbaa !52
  %140 = mul i64 %139, %134
  %141 = getelementptr inbounds i8, ptr %137, i64 %140
  %142 = load i64, ptr %141, align 4
  %hdr.i12.i = getelementptr i8, ptr %131, i64 -16
  %rc.i13.i = load i64, ptr %hdr.i12.i, align 8
  %rc1.i.i7 = add i64 %rc.i13.i, -1
  store i64 %rc1.i.i7, ptr %hdr.i12.i, align 8
  %143 = icmp eq i64 %rc1.i.i7, 0
  br i1 %143, label %do_free.i.i8, label %bucle_arc_release.exit.i

do_free.i.i8:                                     ; preds = %do_release.i.i
  %tidp.i.i9 = getelementptr i8, ptr %131, i64 -8
  %tid.i.i10 = load i32, ptr %tidp.i.i9, align 4
  %144 = add i32 %tid.i.i10, -1
  %145 = icmp ult i32 %144, 63
  br i1 %145, label %lookup_desc.i.i12, label %skip_dtor.i.i11

lookup_desc.i.i12:                                ; preds = %do_free.i.i8
  %idx.i.i13 = zext nneg i32 %tid.i.i10 to i64
  %slot.i.i14 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i13
  %desc.i.i15 = load ptr, ptr %slot.i.i14, align 8
  %146 = icmp eq ptr %desc.i.i15, null
  br i1 %146, label %skip_dtor.i.i11, label %read_dtor.i.i16

read_dtor.i.i16:                                  ; preds = %lookup_desc.i.i12
  %dtorp.i.i17 = getelementptr inbounds nuw i8, ptr %desc.i.i15, i64 16
  %dtor.i.i18 = load ptr, ptr %dtorp.i.i17, align 8
  %147 = icmp eq ptr %dtor.i.i18, null
  br i1 %147, label %skip_dtor.i.i11, label %call_dtor.i.i19

call_dtor.i.i19:                                  ; preds = %read_dtor.i.i16
  tail call void %dtor.i.i18(ptr nonnull %131)
  br label %skip_dtor.i.i11

skip_dtor.i.i11:                                  ; preds = %call_dtor.i.i19, %read_dtor.i.i16, %lookup_desc.i.i12, %do_free.i.i8
  tail call void @bucle_pool_free(ptr %hdr.i12.i)
  br label %bucle_arc_release.exit.i

bucle_arc_release.exit.i:                         ; preds = %skip_dtor.i.i11, %do_release.i.i
  %rc.i16.i = load i64, ptr %hdr.i.i5, align 4
  %rc1.i17.i = add i64 %rc.i16.i, -1
  store i64 %rc1.i17.i, ptr %hdr.i.i5, align 4
  %148 = icmp eq i64 %rc1.i17.i, 0
  br i1 %148, label %do_free.i18.i, label %__bucle.src.7.last_of.exit

do_free.i18.i:                                    ; preds = %bucle_arc_release.exit.i
  %tidp.i19.i = getelementptr i8, ptr %64, i64 -8
  %tid.i20.i = load i32, ptr %tidp.i19.i, align 4
  %149 = add i32 %tid.i20.i, -1
  %150 = icmp ult i32 %149, 63
  br i1 %150, label %lookup_desc.i22.i, label %skip_dtor.i21.i

lookup_desc.i22.i:                                ; preds = %do_free.i18.i
  %idx.i23.i = zext nneg i32 %tid.i20.i to i64
  %slot.i24.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i23.i
  %desc.i25.i = load ptr, ptr %slot.i24.i, align 8
  %151 = icmp eq ptr %desc.i25.i, null
  br i1 %151, label %skip_dtor.i21.i, label %read_dtor.i26.i

read_dtor.i26.i:                                  ; preds = %lookup_desc.i22.i
  %dtorp.i27.i = getelementptr inbounds nuw i8, ptr %desc.i25.i, i64 16
  %dtor.i28.i = load ptr, ptr %dtorp.i27.i, align 8
  %152 = icmp eq ptr %dtor.i28.i, null
  br i1 %152, label %skip_dtor.i21.i, label %call_dtor.i29.i

call_dtor.i29.i:                                  ; preds = %read_dtor.i26.i
  tail call void %dtor.i28.i(ptr nonnull %64)
  br label %skip_dtor.i21.i

skip_dtor.i21.i:                                  ; preds = %call_dtor.i29.i, %read_dtor.i26.i, %lookup_desc.i22.i, %do_free.i18.i
  tail call void @bucle_pool_free(ptr %hdr.i.i5)
  br label %__bucle.src.7.last_of.exit

__bucle.src.7.last_of.exit:                       ; preds = %bucle_arc_release.exit.i, %skip_dtor.i21.i
  %153 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.115, i64 noundef %142) #31
  %putchar.i20 = tail call i32 @putchar(i32 10)
  %rc.i23 = load i64, ptr %hdr.i.i5, align 4
  %rc1.i24 = add i64 %rc.i23, -1
  store i64 %rc1.i24, ptr %hdr.i.i5, align 4
  %154 = icmp eq i64 %rc1.i24, 0
  br i1 %154, label %do_free.i25, label %bucle_arc_release.exit37

do_free.i25:                                      ; preds = %__bucle.src.7.last_of.exit
  %tidp.i26 = getelementptr i8, ptr %64, i64 -8
  %tid.i27 = load i32, ptr %tidp.i26, align 4
  %155 = add i32 %tid.i27, -1
  %156 = icmp ult i32 %155, 63
  br i1 %156, label %lookup_desc.i29, label %skip_dtor.i28

lookup_desc.i29:                                  ; preds = %do_free.i25
  %idx.i30 = zext nneg i32 %tid.i27 to i64
  %slot.i31 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i30
  %desc.i32 = load ptr, ptr %slot.i31, align 8
  %157 = icmp eq ptr %desc.i32, null
  br i1 %157, label %skip_dtor.i28, label %read_dtor.i33

read_dtor.i33:                                    ; preds = %lookup_desc.i29
  %dtorp.i34 = getelementptr inbounds nuw i8, ptr %desc.i32, i64 16
  %dtor.i35 = load ptr, ptr %dtorp.i34, align 8
  %158 = icmp eq ptr %dtor.i35, null
  br i1 %158, label %skip_dtor.i28, label %call_dtor.i36

call_dtor.i36:                                    ; preds = %read_dtor.i33
  tail call void %dtor.i35(ptr nonnull %64)
  br label %skip_dtor.i28

skip_dtor.i28:                                    ; preds = %call_dtor.i36, %read_dtor.i33, %lookup_desc.i29, %do_free.i25
  tail call void @bucle_pool_free(ptr %hdr.i.i5)
  br label %bucle_arc_release.exit37

bucle_arc_release.exit37:                         ; preds = %__bucle.src.7.last_of.exit, %skip_dtor.i28
  %159 = tail call ptr @buchar_string_from_literal(ptr nonnull @.str.lit.178, i64 1)
  %160 = tail call ptr @buchar_list_new(i64 8)
  %161 = getelementptr inbounds nuw i8, ptr %160, i64 8
  %162 = load i64, ptr %161, align 8, !tbaa !48
  %163 = add i64 %162, 1
  %164 = getelementptr inbounds nuw i8, ptr %160, i64 16
  %165 = load i64, ptr %164, align 8, !tbaa !50
  %166 = icmp slt i64 %165, %163
  br i1 %166, label %167, label %buchar_list_append_slot.exit38

167:                                              ; preds = %bucle_arc_release.exit37
  tail call fastcc void @list_grow(ptr noundef nonnull %160, i64 noundef %163) #32
  %.pre81 = load i64, ptr %164, align 8, !tbaa !50
  br label %buchar_list_append_slot.exit38

buchar_list_append_slot.exit38:                   ; preds = %bucle_arc_release.exit37, %167
  %168 = phi i64 [ %165, %bucle_arc_release.exit37 ], [ %.pre81, %167 ]
  store i64 %163, ptr %161, align 8, !tbaa !48
  %169 = load ptr, ptr %160, align 8, !tbaa !51
  %170 = getelementptr inbounds nuw i8, ptr %160, i64 24
  %171 = load i64, ptr %170, align 8, !tbaa !52
  %172 = mul i64 %171, %162
  %173 = getelementptr inbounds i8, ptr %169, i64 %172
  store i64 1, ptr %173, align 4, !tbaa !53
  %174 = add i64 %162, 2
  %175 = icmp slt i64 %168, %174
  br i1 %175, label %176, label %buchar_list_append_slot.exit39

176:                                              ; preds = %buchar_list_append_slot.exit38
  tail call fastcc void @list_grow(ptr noundef nonnull %160, i64 noundef %174) #32
  %.pre82 = load ptr, ptr %160, align 8, !tbaa !51
  %.pre83 = load i64, ptr %170, align 8, !tbaa !52
  br label %buchar_list_append_slot.exit39

buchar_list_append_slot.exit39:                   ; preds = %buchar_list_append_slot.exit38, %176
  %177 = phi i64 [ %171, %buchar_list_append_slot.exit38 ], [ %.pre83, %176 ]
  %178 = phi ptr [ %169, %buchar_list_append_slot.exit38 ], [ %.pre82, %176 ]
  store i64 %174, ptr %161, align 8, !tbaa !48
  %179 = mul i64 %177, %163
  %180 = getelementptr inbounds i8, ptr %178, i64 %179
  store i64 2, ptr %180, align 4, !tbaa !53
  store ptr %159, ptr %4, align 8
  %181 = getelementptr inbounds nuw i8, ptr %4, i64 8
  store ptr %160, ptr %181, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %0)
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %0, i8 0, i64 16, i1 false)
  %hdr.i.i.i = getelementptr i8, ptr %159, i64 -16
  %rc.i.i.i = load i64, ptr %hdr.i.i.i, align 4
  %182 = add i64 %rc.i.i.i, 1
  store i64 %182, ptr %hdr.i.i.i, align 4
  %hdr.i2.i.i = getelementptr i8, ptr %160, i64 -16
  %rc.i3.i.i = load i64, ptr %hdr.i2.i.i, align 8
  %183 = add i64 %rc.i3.i.i, 1
  store i64 %183, ptr %hdr.i2.i.i, align 8
  %184 = tail call ptr @buchar_string_from_literal(ptr nonnull @.str.lit.76, i64 0)
  %185 = tail call ptr @buchar_list_new(i64 8)
  %hdr.i.i14.i = getelementptr i8, ptr %159, i64 -16
  %rc.i.i15.i = load i64, ptr %hdr.i.i14.i, align 4
  %186 = add i64 %rc.i.i15.i, 1
  store i64 %186, ptr %hdr.i.i14.i, align 4
  %hdr.i1.i.i = getelementptr i8, ptr %184, i64 -16
  %rc.i2.i.i = load i64, ptr %hdr.i1.i.i, align 4
  %rc1.i.i.i = add i64 %rc.i2.i.i, -1
  store i64 %rc1.i.i.i, ptr %hdr.i1.i.i, align 4
  %187 = icmp eq i64 %rc1.i.i.i, 0
  br i1 %187, label %do_free.i.i.i, label %__bucle.src.7.relabel.exit

do_free.i.i.i:                                    ; preds = %buchar_list_append_slot.exit39
  %tidp.i.i.i = getelementptr i8, ptr %184, i64 -8
  %tid.i.i.i = load i32, ptr %tidp.i.i.i, align 4
  %188 = add i32 %tid.i.i.i, -1
  %189 = icmp ult i32 %188, 63
  br i1 %189, label %lookup_desc.i.i.i, label %skip_dtor.i.i.i

lookup_desc.i.i.i:                                ; preds = %do_free.i.i.i
  %idx.i.i.i = zext nneg i32 %tid.i.i.i to i64
  %slot.i.i.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i
  %desc.i.i.i = load ptr, ptr %slot.i.i.i, align 8
  %190 = icmp eq ptr %desc.i.i.i, null
  br i1 %190, label %skip_dtor.i.i.i, label %read_dtor.i.i.i

read_dtor.i.i.i:                                  ; preds = %lookup_desc.i.i.i
  %dtorp.i.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i.i, i64 16
  %dtor.i.i.i = load ptr, ptr %dtorp.i.i.i, align 8
  %191 = icmp eq ptr %dtor.i.i.i, null
  br i1 %191, label %skip_dtor.i.i.i, label %call_dtor.i.i.i

call_dtor.i.i.i:                                  ; preds = %read_dtor.i.i.i
  tail call void %dtor.i.i.i(ptr nonnull %184)
  br label %skip_dtor.i.i.i

skip_dtor.i.i.i:                                  ; preds = %call_dtor.i.i.i, %read_dtor.i.i.i, %lookup_desc.i.i.i, %do_free.i.i.i
  tail call void @bucle_pool_free(ptr %hdr.i1.i.i)
  br label %__bucle.src.7.relabel.exit

__bucle.src.7.relabel.exit:                       ; preds = %buchar_list_append_slot.exit39, %skip_dtor.i.i.i
  %192 = getelementptr inbounds nuw i8, ptr %0, i64 8
  store ptr %159, ptr %0, align 8
  %193 = tail call ptr @buchar_list_assign(ptr nonnull %185, ptr nonnull %160)
  store ptr %193, ptr %192, align 8
  %194 = getelementptr inbounds nuw i8, ptr %193, i64 8
  %195 = load i64, ptr %194, align 8, !tbaa !48
  call fastcc void @__arc_elem_witness_pair(i64 2, ptr %0)
  call fastcc void @__arc_elem_witness_pair(i64 2, ptr %4)
  call void @llvm.lifetime.end.p0(ptr nonnull %0)
  %196 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.115, i64 noundef %195) #31
  %putchar.i40 = tail call i32 @putchar(i32 10)
  call fastcc void @__arc_elem_witness_pair(i64 2, ptr %4)
  %197 = load ptr, ptr @__bucle.src.6.values, align 8
  %198 = icmp eq ptr %197, null
  br i1 %198, label %bucle_arc_release.exit57, label %do_release.i41

do_release.i41:                                   ; preds = %__bucle.src.7.relabel.exit
  %hdr.i42 = getelementptr i8, ptr %197, i64 -16
  %rc.i43 = load i64, ptr %hdr.i42, align 4
  %rc1.i44 = add i64 %rc.i43, -1
  store i64 %rc1.i44, ptr %hdr.i42, align 4
  %199 = icmp eq i64 %rc1.i44, 0
  br i1 %199, label %do_free.i45, label %bucle_arc_release.exit57

do_free.i45:                                      ; preds = %do_release.i41
  %tidp.i46 = getelementptr i8, ptr %197, i64 -8
  %tid.i47 = load i32, ptr %tidp.i46, align 4
  %200 = add i32 %tid.i47, -1
  %201 = icmp ult i32 %200, 63
  br i1 %201, label %lookup_desc.i49, label %skip_dtor.i48

lookup_desc.i49:                                  ; preds = %do_free.i45
  %idx.i50 = zext nneg i32 %tid.i47 to i64
  %slot.i51 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i50
  %desc.i52 = load ptr, ptr %slot.i51, align 8
  %202 = icmp eq ptr %desc.i52, null
  br i1 %202, label %skip_dtor.i48, label %read_dtor.i53

read_dtor.i53:                                    ; preds = %lookup_desc.i49
  %dtorp.i54 = getelementptr inbounds nuw i8, ptr %desc.i52, i64 16
  %dtor.i55 = load ptr, ptr %dtorp.i54, align 8
  %203 = icmp eq ptr %dtor.i55, null
  br i1 %203, label %skip_dtor.i48, label %call_dtor.i56

call_dtor.i56:                                    ; preds = %read_dtor.i53
  tail call void %dtor.i55(ptr nonnull %197)
  br label %skip_dtor.i48

skip_dtor.i48:                                    ; preds = %call_dtor.i56, %read_dtor.i53, %lookup_desc.i49, %do_free.i45
  tail call void @bucle_pool_free(ptr %hdr.i42)
  br label %bucle_arc_release.exit57

bucle_arc_release.exit57:                         ; preds = %__bucle.src.7.relabel.exit, %do_release.i41, %skip_dtor.i48
  %204 = load ptr, ptr @__bucle.src.5.other, align 8
  %205 = icmp eq ptr %204, null
  br i1 %205, label %bucle_arc_release.exit74, label %do_release.i58

do_release.i58:                                   ; preds = %bucle_arc_release.exit57
  %hdr.i59 = getelementptr i8, ptr %204, i64 -16
  %rc.i60 = load i64, ptr %hdr.i59, align 4
  %rc1.i61 = add i64 %rc.i60, -1
  store i64 %rc1.i61, ptr %hdr.i59, align 4
  %206 = icmp eq i64 %rc1.i61, 0
  br i1 %206, label %do_free.i62, label %bucle_arc_release.exit74

do_free.i62:                                      ; preds = %do_release.i58
  %tidp.i63 = getelementptr i8, ptr %204, i64 -8
  %tid.i64 = load i32, ptr %tidp.i63, align 4
  %207 = add i32 %tid.i64, -1
  %208 = icmp ult i32 %207, 63
  br i1 %208, label %lookup_desc.i66, label %skip_dtor.i65

lookup_desc.i66:                                  ; preds = %do_free.i62
  %idx.i67 = zext nneg i32 %tid.i64 to i64
  %slot.i68 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i67
  %desc.i69 = load ptr, ptr %slot.i68, align 8
  %209 = icmp eq ptr %desc.i69, null
  br i1 %209, label %skip_dtor.i65, label %read_dtor.i70

read_dtor.i70:                                    ; preds = %lookup_desc.i66
  %dtorp.i71 = getelementptr inbounds nuw i8, ptr %desc.i69, i64 16
  %dtor.i72 = load ptr, ptr %dtorp.i71, align 8
  %210 = icmp eq ptr %dtor.i72, null
  br i1 %210, label %skip_dtor.i65, label %call_dtor.i73

call_dtor.i73:                                    ; preds = %read_dtor.i70
  tail call void %dtor.i72(ptr nonnull %204)
  br label %skip_dtor.i65

skip_dtor.i65:                                    ; preds = %call_dtor.i73, %read_dtor.i70, %lookup_desc.i66, %do_free.i62
  tail call void @bucle_pool_free(ptr %hdr.i59)
  br label %bucle_arc_release.exit74

bucle_arc_release.exit74:                         ; preds = %bucle_arc_release.exit57, %do_release.i58, %skip_dtor.i65
  ret i64 0
}

; Function Attrs: uwtable
define internal fastcc void @__arc_elem_witness_pair(i64 range(i64 1, 3) %0, ptr nonnull readonly captures(none) %1) unnamed_addr #0 {
entry:
  %2 = icmp eq i64 %0, 2
  %3 = load ptr, ptr %1, align 8
  %4 = icmp eq ptr %3, null
  br i1 %2, label %destroy, label %retain

common.ret:                                       ; preds = %skip_dtor.i14, %do_release.i7, %bucle_arc_release.exit, %do_retain.i1, %bucle_arc_retain.exit
  ret void

retain:                                           ; preds = %entry
  br i1 %4, label %bucle_arc_retain.exit, label %do_retain.i

do_retain.i:                                      ; preds = %retain
  %hdr.i = getelementptr i8, ptr %3, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 4
  %5 = add i64 %rc.i, 1
  store i64 %5, ptr %hdr.i, align 4
  br label %bucle_arc_retain.exit

bucle_arc_retain.exit:                            ; preds = %retain, %do_retain.i
  %6 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %7 = load ptr, ptr %6, align 8
  %8 = icmp eq ptr %7, null
  br i1 %8, label %common.ret, label %do_retain.i1

do_retain.i1:                                     ; preds = %bucle_arc_retain.exit
  %hdr.i2 = getelementptr i8, ptr %7, i64 -16
  %rc.i3 = load i64, ptr %hdr.i2, align 4
  %9 = add i64 %rc.i3, 1
  store i64 %9, ptr %hdr.i2, align 4
  br label %common.ret

destroy:                                          ; preds = %entry
  br i1 %4, label %bucle_arc_release.exit, label %do_release.i

do_release.i:                                     ; preds = %destroy
  %hdr.i5 = getelementptr i8, ptr %3, i64 -16
  %rc.i6 = load i64, ptr %hdr.i5, align 4
  %rc1.i = add i64 %rc.i6, -1
  store i64 %rc1.i, ptr %hdr.i5, align 4
  %10 = icmp eq i64 %rc1.i, 0
  br i1 %10, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %do_release.i
  %tidp.i = getelementptr i8, ptr %3, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %11 = add i32 %tid.i, -1
  %12 = icmp ult i32 %11, 63
  br i1 %12, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %13 = icmp eq ptr %desc.i, null
  br i1 %13, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %14 = icmp eq ptr %dtor.i, null
  br i1 %14, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %3)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @bucle_pool_free(ptr %hdr.i5)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %destroy, %do_release.i, %skip_dtor.i
  %15 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %16 = load ptr, ptr %15, align 8
  %17 = icmp eq ptr %16, null
  br i1 %17, label %common.ret, label %do_release.i7

do_release.i7:                                    ; preds = %bucle_arc_release.exit
  %hdr.i8 = getelementptr i8, ptr %16, i64 -16
  %rc.i9 = load i64, ptr %hdr.i8, align 4
  %rc1.i10 = add i64 %rc.i9, -1
  store i64 %rc1.i10, ptr %hdr.i8, align 4
  %18 = icmp eq i64 %rc1.i10, 0
  br i1 %18, label %do_free.i11, label %common.ret

do_free.i11:                                      ; preds = %do_release.i7
  %tidp.i12 = getelementptr i8, ptr %16, i64 -8
  %tid.i13 = load i32, ptr %tidp.i12, align 4
  %19 = add i32 %tid.i13, -1
  %20 = icmp ult i32 %19, 63
  br i1 %20, label %lookup_desc.i15, label %skip_dtor.i14

lookup_desc.i15:                                  ; preds = %do_free.i11
  %idx.i16 = zext nneg i32 %tid.i13 to i64
  %slot.i17 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i16
  %desc.i18 = load ptr, ptr %slot.i17, align 8
  %21 = icmp eq ptr %desc.i18, null
  br i1 %21, label %skip_dtor.i14, label %read_dtor.i19

read_dtor.i19:                                    ; preds = %lookup_desc.i15
  %dtorp.i20 = getelementptr inbounds nuw i8, ptr %desc.i18, i64 16
  %dtor.i21 = load ptr, ptr %dtorp.i20, align 8
  %22 = icmp eq ptr %dtor.i21, null
  br i1 %22, label %skip_dtor.i14, label %call_dtor.i22

call_dtor.i22:                                    ; preds = %read_dtor.i19
  tail call void %dtor.i21(ptr nonnull %16)
  br label %skip_dtor.i14

skip_dtor.i14:                                    ; preds = %call_dtor.i22, %read_dtor.i19, %lookup_desc.i15, %do_free.i11
  tail call void @bucle_pool_free(ptr %hdr.i8)
  br label %common.ret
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

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #2

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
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

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #4

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #5

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_i64_noeol(i64 noundef %0) local_unnamed_addr #6 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.115, i64 noundef %0) #31
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_f64_noeol(double noundef %0) local_unnamed_addr #6 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.38, double noundef %0) #31
  ret void
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smax.i64(i64, i64) #7

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #8

; Function Attrs: mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define internal void @buchar_string_arc_destructor(ptr noundef readonly captures(address) %0) #9 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !55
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
define dso_local noalias ptr @bucle_arc_alloc_sized(i32 noundef %0, i64 noundef %1) local_unnamed_addr #12 {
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
define dso_local noundef nonnull ptr @buchar_string_from_literal(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #11 {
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
  store i64 %24, ptr %25, align 8, !tbaa !58
  %26 = getelementptr i8, ptr %hdr.i.i, i64 40
  %27 = getelementptr i8, ptr %hdr.i.i, i64 32
  store ptr %26, ptr %27, align 8, !tbaa !55
  store i8 0, ptr %26, align 8, !tbaa !59
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %26, ptr align 1 %0, i64 %1, i1 false)
  %28 = getelementptr inbounds nuw i8, ptr %26, i64 %1
  store i8 0, ptr %28, align 1, !tbaa !59
  store i64 %1, ptr %payload.i.i, align 8, !tbaa !60
  ret ptr %payload.i.i
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write)
declare void @llvm.assume(i1 noundef) #13

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umax.i64(i64, i64) #7

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #14

; Function Attrs: mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @realloc(ptr allocptr noundef captures(none), i64 noundef) local_unnamed_addr #15

; Function Attrs: nounwind uwtable
define internal void @buchar_dynarray_arc_destructor(ptr noundef readonly %0) #16 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %3 = load ptr, ptr %2, align 8, !tbaa !42
  %4 = load ptr, ptr %0, align 8, !tbaa !42
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %6 = load i64, ptr %5, align 8, !tbaa !44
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
  %18 = load i64, ptr %17, align 8, !tbaa !44
  %19 = mul i64 %18, %16
  %20 = getelementptr inbounds nuw i8, ptr %17, i64 8
  %21 = load i64, ptr %20, align 8, !tbaa !44
  %22 = mul i64 %19, %21
  %23 = getelementptr inbounds nuw i8, ptr %17, i64 16
  %24 = load i64, ptr %23, align 8, !tbaa !44
  %25 = mul i64 %22, %24
  %26 = getelementptr inbounds nuw i8, ptr %17, i64 24
  %27 = load i64, ptr %26, align 8, !tbaa !44
  %28 = mul i64 %25, %27
  %29 = getelementptr inbounds nuw i8, ptr %17, i64 32
  %30 = load i64, ptr %29, align 8, !tbaa !44
  %31 = mul i64 %28, %30
  %32 = getelementptr inbounds nuw i8, ptr %17, i64 40
  %33 = load i64, ptr %32, align 8, !tbaa !44
  %34 = mul i64 %31, %33
  %35 = getelementptr inbounds nuw i8, ptr %17, i64 48
  %36 = load i64, ptr %35, align 8, !tbaa !44
  %37 = mul i64 %34, %36
  %38 = getelementptr inbounds nuw i8, ptr %17, i64 56
  %39 = load i64, ptr %38, align 8, !tbaa !44
  %40 = mul i64 %37, %39
  %41 = add nuw nsw i64 %15, 8
  %42 = icmp eq i64 %41, %13
  br i1 %42, label %43, label %14, !llvm.loop !61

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
  %54 = load i64, ptr %53, align 8, !tbaa !44
  %55 = mul i64 %54, %51
  %56 = add nuw nsw i64 %50, 1
  %57 = add nuw nsw i64 %52, 1
  %58 = icmp eq i64 %57, %10
  br i1 %58, label %.loopexit, label %49, !llvm.loop !66

.loopexit:                                        ; preds = %49, %43, %1
  %59 = phi i64 [ 1, %1 ], [ %40, %43 ], [ %55, %49 ]
  %60 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %61 = load i64, ptr %60, align 8, !tbaa !44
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
  %.pre = load ptr, ptr %0, align 8, !tbaa !42
  %.pre8 = load i64, ptr %5, align 8, !tbaa !44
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

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare ptr @llvm.ptrmask.p0.i64(ptr, i64) #7

; Function Attrs: nounwind uwtable
define internal void @buchar_list_arc_destructor(ptr noundef readonly captures(none) %0) #16 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %3 = load ptr, ptr %2, align 8, !tbaa !68
  %4 = load ptr, ptr %0, align 8, !tbaa !51
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %6 = load i64, ptr %5, align 8, !tbaa !48
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %8 = load i64, ptr %7, align 8, !tbaa !52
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
  %.pre = load ptr, ptr %0, align 8, !tbaa !51
  br label %buchar_arc_elems_release_n.exit

buchar_arc_elems_release_n.exit:                  ; preds = %buchar_arc_elems_release_n.exit.loopexit, %1
  %12 = phi ptr [ %.pre, %buchar_arc_elems_release_n.exit.loopexit ], [ %4, %1 ]
  tail call void @bucle_pool_free(ptr noundef %12)
  ret void
}

; Function Attrs: nofree nounwind uwtable
define internal fastcc nonnull ptr @dynarray_alloc(i64 noundef %0, i64 noundef %1, i64 noundef range(i64 1, 0) %2) unnamed_addr #11 {
  %4 = load i32, ptr @kBucharDynArrayTypeId, align 4, !tbaa !29
  %5 = icmp eq i32 %4, 0
  br i1 %5, label %6, label %10

6:                                                ; preds = %3
  %count.i = load i32, ptr @bucle_arc_count, align 4
  %7 = icmp ugt i32 %count.i, 63
  br i1 %7, label %registry_full.i, label %bucle_arc_register_type.exit

registry_full.i:                                  ; preds = %6
  %8 = sext i32 %count.i to i64
  tail call void @bucle_rt_extent_error(ptr nonnull @.bucle_arc_site, i64 %8)
  unreachable

bucle_arc_register_type.exit:                     ; preds = %6
  %idx.i = zext nneg i32 %count.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  store ptr @kBucharDynArrayDesc, ptr %slot.i, align 8
  %9 = add nuw nsw i32 %count.i, 1
  store i32 %9, ptr @bucle_arc_count, align 4
  store i32 %count.i, ptr @kBucharDynArrayTypeId, align 4, !tbaa !29
  br label %10

10:                                               ; preds = %3, %bucle_arc_register_type.exit
  %11 = phi i32 [ %4, %3 ], [ %count.i, %bucle_arc_register_type.exit ]
  %12 = shl i64 %0, 3
  %13 = sub i64 9223372036854775736, %12
  %14 = icmp sgt i64 %2, %13
  br i1 %14, label %15, label %16

15:                                               ; preds = %10
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.63, i64 noundef %2) #31
  unreachable

16:                                               ; preds = %10
  %17 = add i64 %12, 71
  %18 = add i64 %17, %2
  %19 = icmp slt i64 %18, 0
  br i1 %19, label %20, label %21

20:                                               ; preds = %16
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.63, i64 noundef %18) #31
  unreachable

21:                                               ; preds = %16
  %count.i5 = load i32, ptr @bucle_arc_count, align 4
  %22 = icmp eq i32 %11, 0
  %23 = icmp uge i32 %11, %count.i5
  %24 = or i1 %22, %23
  %25 = icmp samesign ugt i64 %18, 9223372036854775791
  %26 = or i1 %25, %24
  br i1 %26, label %bucle_arc_alloc_zeroed.exit.thread, label %lookup.i

lookup.i:                                         ; preds = %21
  %idx.i6 = sext i32 %11 to i64
  %slot.i7 = getelementptr inbounds ptr, ptr @bucle_arc_registry, i64 %idx.i6
  %desc.i = load ptr, ptr %slot.i7, align 8
  %27 = icmp eq ptr %desc.i, null
  br i1 %27, label %bucle_arc_alloc_zeroed.exit.thread, label %alloc.i

alloc.i:                                          ; preds = %lookup.i
  %total.i = add nuw nsw i64 %18, 16
  %28 = icmp samesign ult i64 %18, 241
  br i1 %28, label %29, label %33

29:                                               ; preds = %alloc.i
  %30 = tail call ptr @bucle_pool_malloc(i64 noundef %total.i)
  %31 = icmp eq ptr %30, null
  br i1 %31, label %bucle_arc_alloc_zeroed.exit.thread, label %32

32:                                               ; preds = %29
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(1) %30, i8 0, i64 range(i64 0, 257) %total.i, i1 false)
  br label %bucle_arc_alloc_zeroed.exit

33:                                               ; preds = %alloc.i
  %34 = add nuw i64 %18, 32
  %35 = tail call ptr @calloc(i64 noundef 1, i64 noundef range(i64 273, 0) %34) #33
  %36 = icmp eq ptr %35, null
  br i1 %36, label %bucle_arc_alloc_zeroed.exit.thread, label %37

37:                                               ; preds = %33
  %38 = getelementptr inbounds nuw i8, ptr %35, i64 8
  store i64 5498700876338124098, ptr %38, align 8, !tbaa !69
  %39 = getelementptr inbounds nuw i8, ptr %35, i64 16
  br label %bucle_arc_alloc_zeroed.exit

bucle_arc_alloc_zeroed.exit:                      ; preds = %32, %37
  %40 = phi ptr [ %30, %32 ], [ %39, %37 ]
  store i64 1, ptr %40, align 4
  %41 = getelementptr inbounds nuw i8, ptr %40, i64 8
  store i32 %11, ptr %41, align 4
  %payload.i = getelementptr i8, ptr %40, i64 16
  %42 = icmp eq ptr %payload.i, null
  br i1 %42, label %bucle_arc_alloc_zeroed.exit.thread, label %43

bucle_arc_alloc_zeroed.exit.thread:               ; preds = %29, %33, %lookup.i, %21, %bucle_arc_alloc_zeroed.exit
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.63) #31
  unreachable

43:                                               ; preds = %bucle_arc_alloc_zeroed.exit
  %44 = getelementptr i8, ptr %40, i64 24
  store i64 %0, ptr %44, align 8, !tbaa !44
  %45 = getelementptr i8, ptr %40, i64 40
  store i64 %1, ptr %45, align 8, !tbaa !44
  ret ptr %payload.i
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
  %15 = tail call ptr @calloc(i64 noundef 1, i64 noundef range(i64 273, 0) %14) #33
  %16 = icmp eq ptr %15, null
  br i1 %16, label %common.ret, label %17

17:                                               ; preds = %13
  %18 = getelementptr inbounds nuw i8, ptr %15, i64 8
  store i64 5498700876338124098, ptr %18, align 8, !tbaa !69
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
define dso_local nonnull ptr @buchar_dynarray_new_shaped(i64 noundef %0, i64 noundef %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #6 {
  %4 = icmp sgt i64 %0, 0
  br i1 %4, label %.preheader15, label %.loopexit14

5:                                                ; preds = %20
  %6 = icmp eq i32 %15, 0
  br i1 %6, label %36, label %.loopexit14

.preheader:                                       ; preds = %32, %34
  %7 = phi i64 [ %35, %34 ], [ %33, %32 ]
  %8 = getelementptr inbounds nuw i64, ptr %2, i64 %7
  %9 = load i64, ptr %8, align 8, !tbaa !53
  %10 = icmp sgt i64 %9, -1
  br i1 %10, label %12, label %.loopexit12

.loopexit12:                                      ; preds = %.preheader15, %.preheader
  %11 = phi i64 [ %9, %.preheader ], [ %28, %.preheader15 ]
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.63, i64 noundef %11) #31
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.63) #31
  unreachable

20:                                               ; preds = %.loopexit13
  %21 = extractvalue { i64, i1 } %17, 0
  %22 = add nuw nsw i64 %14, 1
  %23 = icmp eq i64 %22, %0
  br i1 %23, label %5, label %.preheader15, !llvm.loop !72

.preheader15:                                     ; preds = %3, %20
  %24 = phi i64 [ %21, %20 ], [ 1, %3 ]
  %25 = phi i64 [ %22, %20 ], [ 0, %3 ]
  %26 = phi i32 [ %15, %20 ], [ 0, %3 ]
  %27 = getelementptr inbounds nuw i64, ptr %2, i64 %25
  %28 = load i64, ptr %27, align 8, !tbaa !53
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
  br i1 %.not.not.not, label %.loopexit14, label %.preheader, !llvm.loop !73

36:                                               ; preds = %5
  %37 = icmp slt i64 %21, 0
  br i1 %37, label %38, label %.loopexit14

38:                                               ; preds = %36
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.63, i64 noundef %21) #31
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
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.63, i64 noundef %39) #31
  unreachable

45:                                               ; preds = %.loopexit14, %41
  %46 = mul i64 %39, %1
  %47 = tail call i64 @llvm.umax.i64(i64 %46, i64 1)
  %48 = shl i64 %0, 3
  %49 = sub i64 9223372036854775736, %48
  %50 = icmp ugt i64 %47, %49
  br i1 %50, label %51, label %52

51:                                               ; preds = %45
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.63, i64 noundef %39) #31
  unreachable

52:                                               ; preds = %45
  %53 = tail call fastcc ptr @dynarray_alloc(i64 noundef %0, i64 noundef %1, i64 noundef %47)
  br i1 %4, label %54, label %.loopexit

54:                                               ; preds = %52
  %55 = getelementptr inbounds nuw i8, ptr %53, i64 40
  %56 = icmp samesign ult i64 %0, 4
  br i1 %56, label %.preheader165, label %57

57:                                               ; preds = %54
  %58 = and i64 %0, 9223372036854775804
  br label %59

59:                                               ; preds = %59, %57
  %60 = phi i64 [ 0, %57 ], [ %67, %59 ]
  %61 = getelementptr inbounds nuw i64, ptr %2, i64 %60
  %62 = getelementptr inbounds nuw i8, ptr %61, i64 16
  %63 = load <2 x i64>, ptr %61, align 8, !tbaa !53
  %64 = load <2 x i64>, ptr %62, align 8, !tbaa !53
  %65 = getelementptr inbounds nuw i64, ptr %55, i64 %60
  %66 = getelementptr inbounds nuw i8, ptr %65, i64 16
  store <2 x i64> %63, ptr %65, align 8, !tbaa !44
  store <2 x i64> %64, ptr %66, align 8, !tbaa !44
  %67 = add nuw nsw i64 %60, 4
  %68 = icmp eq i64 %67, %58
  br i1 %68, label %69, label %59, !llvm.loop !75

69:                                               ; preds = %59
  %70 = icmp eq i64 %0, %58
  br i1 %70, label %.loopexit, label %.preheader165

.preheader165:                                    ; preds = %54, %69
  %.ph = phi i64 [ %58, %69 ], [ 0, %54 ]
  br label %78

.loopexit:                                        ; preds = %78, %69, %52
  %71 = getelementptr inbounds nuw i8, ptr %53, i64 8
  %72 = load i64, ptr %71, align 8, !tbaa !44
  %73 = shl i64 %72, 3
  %74 = getelementptr i8, ptr %53, i64 %73
  %75 = getelementptr i8, ptr %74, i64 71
  %76 = tail call align 32 ptr @llvm.ptrmask.p0.i64(ptr readonly %75, i64 -32)
  store ptr %76, ptr %53, align 8, !tbaa !42
  %77 = getelementptr inbounds nuw i8, ptr %53, i64 16
  store i64 %39, ptr %77, align 8, !tbaa !44
  ret ptr %53

78:                                               ; preds = %.preheader165, %78
  %79 = phi i64 [ %83, %78 ], [ %.ph, %.preheader165 ]
  %80 = getelementptr inbounds nuw i64, ptr %2, i64 %79
  %81 = load i64, ptr %80, align 8, !tbaa !53
  %82 = getelementptr inbounds nuw i64, ptr %55, i64 %79
  store i64 %81, ptr %82, align 8, !tbaa !44
  %83 = add nuw nsw i64 %79, 1
  %84 = icmp eq i64 %83, %0
  br i1 %84, label %.loopexit, label %78, !llvm.loop !77
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare { i64, i1 } @llvm.smul.with.overflow.i64(i64, i64) #7

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare { i64, i1 } @llvm.umul.with.overflow.i64(i64, i64) #7

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @calloc(i64 noundef, i64 noundef) local_unnamed_addr #17

; Function Attrs: cold nofree noreturn nounwind uwtable
define internal fastcc void @buchar_dynarray_oob(i64 noundef %0, i64 noundef %1) unnamed_addr #18 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.160, ptr noundef nonnull @.str.2.65) #31
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.115, i64 noundef %0) #31
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.160, ptr noundef nonnull @.str.3.66) #31
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.115, i64 noundef %1) #31
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.169)
  tail call void @exit(i32 noundef 1) #34
  unreachable
}

; Function Attrs: nofree nounwind uwtable
define dso_local ptr @buchar_dynarray_addr1(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #6 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %4 = icmp sgt i64 %1, -1
  %5 = load i64, ptr %3, align 8, !tbaa !44
  %6 = icmp slt i64 %1, %5
  %7 = select i1 %4, i1 %6, i1 false
  br i1 %7, label %9, label %8

8:                                                ; preds = %2
  tail call fastcc void @buchar_dynarray_oob(i64 noundef %1, i64 noundef %5)
  unreachable

9:                                                ; preds = %2
  %10 = load ptr, ptr %0, align 8, !tbaa !42
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %12 = load i64, ptr %11, align 8, !tbaa !44
  %13 = mul i64 %12, %1
  %14 = getelementptr inbounds i8, ptr %10, i64 %13
  ret ptr %14
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local ptr @buchar_dynarray_flat_addr(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #19 {
  %3 = load ptr, ptr %0, align 8, !tbaa !42
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %5 = load i64, ptr %4, align 8, !tbaa !44
  %6 = mul i64 %5, %1
  %7 = getelementptr inbounds i8, ptr %3, i64 %6
  ret ptr %7
}

; Function Attrs: nounwind uwtable
define internal fastcc noundef nonnull ptr @buchar_dynarray_clone(ptr noundef readonly captures(none) %0) unnamed_addr #16 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %3 = load i64, ptr %2, align 8, !tbaa !44
  %4 = icmp sgt i64 %3, 0
  br i1 %4, label %5, label %59

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %7 = and i64 %3, 7
  %8 = icmp samesign ult i64 %3, 8
  br i1 %8, label %42, label %9

9:                                                ; preds = %5
  %10 = and i64 %3, 9223372036854775800
  br label %11

11:                                               ; preds = %11, %9
  %12 = phi i64 [ 0, %9 ], [ %38, %11 ]
  %13 = phi i64 [ 1, %9 ], [ %37, %11 ]
  %14 = getelementptr inbounds nuw i64, ptr %6, i64 %12
  %15 = load i64, ptr %14, align 8, !tbaa !44
  %16 = mul i64 %15, %13
  %17 = getelementptr inbounds nuw i8, ptr %14, i64 8
  %18 = load i64, ptr %17, align 8, !tbaa !44
  %19 = mul i64 %16, %18
  %20 = getelementptr inbounds nuw i8, ptr %14, i64 16
  %21 = load i64, ptr %20, align 8, !tbaa !44
  %22 = mul i64 %19, %21
  %23 = getelementptr inbounds nuw i8, ptr %14, i64 24
  %24 = load i64, ptr %23, align 8, !tbaa !44
  %25 = mul i64 %22, %24
  %26 = getelementptr inbounds nuw i8, ptr %14, i64 32
  %27 = load i64, ptr %26, align 8, !tbaa !44
  %28 = mul i64 %25, %27
  %29 = getelementptr inbounds nuw i8, ptr %14, i64 40
  %30 = load i64, ptr %29, align 8, !tbaa !44
  %31 = mul i64 %28, %30
  %32 = getelementptr inbounds nuw i8, ptr %14, i64 48
  %33 = load i64, ptr %32, align 8, !tbaa !44
  %34 = mul i64 %31, %33
  %35 = getelementptr inbounds nuw i8, ptr %14, i64 56
  %36 = load i64, ptr %35, align 8, !tbaa !44
  %37 = mul i64 %34, %36
  %38 = add nuw nsw i64 %12, 8
  %39 = icmp eq i64 %38, %10
  br i1 %39, label %40, label %11, !llvm.loop !78

40:                                               ; preds = %11
  %41 = icmp eq i64 %7, 0
  br i1 %41, label %.loopexit, label %42

42:                                               ; preds = %40, %5
  %43 = phi i64 [ 0, %5 ], [ %10, %40 ]
  %44 = phi i64 [ 1, %5 ], [ %37, %40 ]
  %45 = icmp ne i64 %7, 0
  tail call void @llvm.assume(i1 %45)
  br label %46

46:                                               ; preds = %46, %42
  %47 = phi i64 [ %43, %42 ], [ %53, %46 ]
  %48 = phi i64 [ %44, %42 ], [ %52, %46 ]
  %49 = phi i64 [ 0, %42 ], [ %54, %46 ]
  %50 = getelementptr inbounds nuw i64, ptr %6, i64 %47
  %51 = load i64, ptr %50, align 8, !tbaa !44
  %52 = mul i64 %51, %48
  %53 = add nuw nsw i64 %47, 1
  %54 = add nuw nsw i64 %49, 1
  %55 = icmp eq i64 %54, %7
  br i1 %55, label %.loopexit, label %46, !llvm.loop !79

.loopexit:                                        ; preds = %46, %40
  %56 = phi i64 [ %37, %40 ], [ %52, %46 ]
  %57 = icmp slt i64 %56, 0
  br i1 %57, label %58, label %59

58:                                               ; preds = %.loopexit
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.5.68, i64 noundef %56) #31
  unreachable

59:                                               ; preds = %1, %.loopexit
  %60 = phi i64 [ %56, %.loopexit ], [ 1, %1 ]
  %61 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %62 = load i64, ptr %61, align 8, !tbaa !44
  %63 = icmp eq i64 %62, 0
  br i1 %63, label %68, label %64

64:                                               ; preds = %59
  %65 = tail call { i64, i1 } @llvm.umul.with.overflow.i64(i64 %62, i64 %60)
  %66 = extractvalue { i64, i1 } %65, 1
  br i1 %66, label %67, label %68

67:                                               ; preds = %64
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.5.68, i64 noundef %60) #31
  unreachable

68:                                               ; preds = %59, %64
  %69 = mul i64 %62, %60
  %70 = tail call i64 @llvm.umax.i64(i64 %69, i64 1)
  %71 = tail call fastcc ptr @dynarray_alloc(i64 noundef %3, i64 noundef %62, i64 noundef %70)
  %72 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %73 = load ptr, ptr %72, align 8, !tbaa !42
  %74 = getelementptr inbounds nuw i8, ptr %71, i64 32
  store ptr %73, ptr %74, align 8, !tbaa !42
  %75 = getelementptr inbounds nuw i8, ptr %71, i64 40
  %76 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %77 = load i64, ptr %2, align 8, !tbaa !44
  %78 = shl i64 %77, 3
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %75, ptr nonnull align 1 %76, i64 %78, i1 false)
  %79 = getelementptr inbounds nuw i8, ptr %71, i64 8
  %80 = load i64, ptr %79, align 8, !tbaa !44
  %81 = shl i64 %80, 3
  %82 = getelementptr i8, ptr %71, i64 %81
  %83 = getelementptr i8, ptr %82, i64 71
  %84 = tail call align 32 ptr @llvm.ptrmask.p0.i64(ptr readonly %83, i64 -32)
  store ptr %84, ptr %71, align 8, !tbaa !42
  %85 = getelementptr inbounds nuw i8, ptr %71, i64 16
  store i64 %60, ptr %85, align 8, !tbaa !44
  %.not = icmp eq i64 %60, 0
  br i1 %.not, label %buchar_arc_elems_copyin_n.exit, label %86

86:                                               ; preds = %68
  %87 = load ptr, ptr %0, align 8, !tbaa !42
  %88 = load i64, ptr %61, align 8, !tbaa !44
  %89 = mul i64 %88, %60
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 32 %84, ptr align 1 %87, i64 %89, i1 false)
  %90 = load ptr, ptr %72, align 8, !tbaa !42
  %91 = load ptr, ptr %71, align 8, !tbaa !42
  %92 = load i64, ptr %61, align 8, !tbaa !44
  %.not.i = icmp eq ptr %90, null
  br i1 %.not.i, label %buchar_arc_elems_copyin_n.exit, label %body.i

body.i:                                           ; preds = %86, %body.i
  %j1.i = phi i64 [ %94, %body.i ], [ 0, %86 ]
  %93 = mul i64 %j1.i, %92
  %slot.i = getelementptr i8, ptr %91, i64 %93
  tail call void %90(i64 0, ptr %slot.i) #31
  %94 = add nuw nsw i64 %j1.i, 1
  %exitcond.not.i = icmp eq i64 %94, %60
  br i1 %exitcond.not.i, label %buchar_arc_elems_copyin_n.exit, label %body.i

buchar_arc_elems_copyin_n.exit:                   ; preds = %body.i, %86, %68
  ret ptr %71
}

; Function Attrs: nounwind uwtable
define dso_local noundef ptr @buchar_dynarray_assign(ptr noundef %0, ptr noundef readonly captures(address) %1) local_unnamed_addr #16 {
  %3 = icmp eq ptr %0, %1
  br i1 %3, label %bucle_arc_release.exit, label %4

4:                                                ; preds = %2
  %5 = icmp eq ptr %0, null
  br i1 %5, label %32, label %bucle_arc_refcount.exit

bucle_arc_refcount.exit:                          ; preds = %4
  %hdr.i = getelementptr i8, ptr %0, i64 -16
  %6 = load i64, ptr %hdr.i, align 4
  %7 = icmp eq i64 %6, 1
  br i1 %7, label %8, label %do_release.i

8:                                                ; preds = %bucle_arc_refcount.exit
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %10 = load i64, ptr %9, align 8, !tbaa !44
  %11 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %12 = load i64, ptr %11, align 8, !tbaa !44
  %13 = icmp eq i64 %10, %12
  br i1 %13, label %14, label %do_release.i

14:                                               ; preds = %8
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %16 = load i64, ptr %15, align 8, !tbaa !44
  %17 = getelementptr inbounds nuw i8, ptr %1, i64 24
  %18 = load i64, ptr %17, align 8, !tbaa !44
  %19 = icmp eq i64 %16, %18
  br i1 %19, label %20, label %do_release.i

20:                                               ; preds = %14
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %22 = load ptr, ptr %21, align 8, !tbaa !42
  %23 = getelementptr inbounds nuw i8, ptr %1, i64 32
  %24 = load ptr, ptr %23, align 8, !tbaa !42
  %25 = icmp eq ptr %22, %24
  br i1 %25, label %26, label %do_release.i

26:                                               ; preds = %20
  %27 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %28 = getelementptr inbounds nuw i8, ptr %1, i64 40
  %29 = shl i64 %10, 3
  %30 = tail call i32 @memcmp(ptr noundef nonnull readonly %27, ptr noundef nonnull readonly %28, i64 noundef %29)
  %31 = icmp eq i32 %30, 0
  br i1 %31, label %40, label %do_release.i

32:                                               ; preds = %4
  %33 = tail call fastcc ptr @buchar_dynarray_clone(ptr noundef %1)
  br label %bucle_arc_release.exit

do_release.i:                                     ; preds = %bucle_arc_refcount.exit, %26, %20, %14, %8
  %34 = tail call fastcc ptr @buchar_dynarray_clone(ptr noundef %1)
  %rc.i = load i64, ptr %hdr.i, align 4
  %rc1.i = add i64 %rc.i, -1
  store i64 %rc1.i, ptr %hdr.i, align 4
  %35 = icmp eq i64 %rc1.i, 0
  br i1 %35, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %do_release.i
  %tidp.i = getelementptr i8, ptr %0, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %36 = add i32 %tid.i, -1
  %37 = icmp ult i32 %36, 63
  br i1 %37, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %38 = icmp eq ptr %desc.i, null
  br i1 %38, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %39 = icmp eq ptr %dtor.i, null
  br i1 %39, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %0) #31
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @bucle_pool_free(ptr %hdr.i)
  br label %bucle_arc_release.exit

40:                                               ; preds = %26
  %41 = icmp sgt i64 %10, 0
  br i1 %41, label %42, label %94

42:                                               ; preds = %40
  %43 = and i64 %10, 7
  %44 = icmp samesign ult i64 %10, 8
  br i1 %44, label %78, label %45

45:                                               ; preds = %42
  %46 = and i64 %10, 9223372036854775800
  br label %47

47:                                               ; preds = %47, %45
  %48 = phi i64 [ 0, %45 ], [ %74, %47 ]
  %49 = phi i64 [ 1, %45 ], [ %73, %47 ]
  %50 = getelementptr inbounds nuw i64, ptr %28, i64 %48
  %51 = load i64, ptr %50, align 8, !tbaa !44
  %52 = mul i64 %51, %49
  %53 = getelementptr inbounds nuw i8, ptr %50, i64 8
  %54 = load i64, ptr %53, align 8, !tbaa !44
  %55 = mul i64 %52, %54
  %56 = getelementptr inbounds nuw i8, ptr %50, i64 16
  %57 = load i64, ptr %56, align 8, !tbaa !44
  %58 = mul i64 %55, %57
  %59 = getelementptr inbounds nuw i8, ptr %50, i64 24
  %60 = load i64, ptr %59, align 8, !tbaa !44
  %61 = mul i64 %58, %60
  %62 = getelementptr inbounds nuw i8, ptr %50, i64 32
  %63 = load i64, ptr %62, align 8, !tbaa !44
  %64 = mul i64 %61, %63
  %65 = getelementptr inbounds nuw i8, ptr %50, i64 40
  %66 = load i64, ptr %65, align 8, !tbaa !44
  %67 = mul i64 %64, %66
  %68 = getelementptr inbounds nuw i8, ptr %50, i64 48
  %69 = load i64, ptr %68, align 8, !tbaa !44
  %70 = mul i64 %67, %69
  %71 = getelementptr inbounds nuw i8, ptr %50, i64 56
  %72 = load i64, ptr %71, align 8, !tbaa !44
  %73 = mul i64 %70, %72
  %74 = add nuw nsw i64 %48, 8
  %75 = icmp eq i64 %74, %46
  br i1 %75, label %76, label %47, !llvm.loop !80

76:                                               ; preds = %47
  %77 = icmp eq i64 %43, 0
  br i1 %77, label %.loopexit, label %78

78:                                               ; preds = %76, %42
  %79 = phi i64 [ 0, %42 ], [ %46, %76 ]
  %80 = phi i64 [ 1, %42 ], [ %73, %76 ]
  %81 = icmp ne i64 %43, 0
  tail call void @llvm.assume(i1 %81)
  br label %82

82:                                               ; preds = %82, %78
  %83 = phi i64 [ %89, %82 ], [ %79, %78 ]
  %84 = phi i64 [ %88, %82 ], [ %80, %78 ]
  %85 = phi i64 [ %90, %82 ], [ 0, %78 ]
  %86 = getelementptr inbounds nuw i64, ptr %28, i64 %83
  %87 = load i64, ptr %86, align 8, !tbaa !44
  %88 = mul i64 %87, %84
  %89 = add nuw nsw i64 %83, 1
  %90 = add nuw nsw i64 %85, 1
  %91 = icmp eq i64 %90, %43
  br i1 %91, label %.loopexit, label %82, !llvm.loop !81

.loopexit:                                        ; preds = %82, %76
  %92 = phi i64 [ %73, %76 ], [ %88, %82 ]
  %93 = icmp sgt i64 %92, 0
  br i1 %93, label %94, label %bucle_arc_release.exit

94:                                               ; preds = %40, %.loopexit
  %95 = phi i64 [ %92, %.loopexit ], [ 1, %40 ]
  %96 = load ptr, ptr %0, align 8, !tbaa !42
  %.not.i.not = icmp eq ptr %22, null
  br i1 %.not.i.not, label %buchar_arc_elems_release_n.exit, label %body.i

body.i:                                           ; preds = %94, %body.i
  %j1.i = phi i64 [ %98, %body.i ], [ 0, %94 ]
  %97 = mul i64 %j1.i, %16
  %slot.i7 = getelementptr i8, ptr %96, i64 %97
  tail call void %22(i64 2, ptr %slot.i7) #31
  %98 = add nuw nsw i64 %j1.i, 1
  %exitcond.not.i = icmp eq i64 %98, %95
  br i1 %exitcond.not.i, label %buchar_arc_elems_release_n.exit.loopexit, label %body.i

buchar_arc_elems_release_n.exit.loopexit:         ; preds = %body.i
  %.pre = load ptr, ptr %0, align 8, !tbaa !42
  %.pre21 = load i64, ptr %17, align 8, !tbaa !44
  br label %buchar_arc_elems_release_n.exit

buchar_arc_elems_release_n.exit:                  ; preds = %buchar_arc_elems_release_n.exit.loopexit, %94
  %99 = phi i64 [ %.pre21, %buchar_arc_elems_release_n.exit.loopexit ], [ %16, %94 ]
  %100 = phi ptr [ %.pre, %buchar_arc_elems_release_n.exit.loopexit ], [ %96, %94 ]
  %101 = load ptr, ptr %1, align 8, !tbaa !42
  %102 = mul i64 %99, %95
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %100, ptr align 1 %101, i64 %102, i1 false)
  %103 = load ptr, ptr %21, align 8, !tbaa !42
  %104 = load ptr, ptr %0, align 8, !tbaa !42
  %105 = load i64, ptr %15, align 8, !tbaa !44
  %.not.i8 = icmp eq ptr %103, null
  br i1 %.not.i8, label %bucle_arc_release.exit, label %body.i10

body.i10:                                         ; preds = %buchar_arc_elems_release_n.exit, %body.i10
  %j1.i11 = phi i64 [ %107, %body.i10 ], [ 0, %buchar_arc_elems_release_n.exit ]
  %106 = mul i64 %j1.i11, %105
  %slot.i12 = getelementptr i8, ptr %104, i64 %106
  tail call void %103(i64 0, ptr %slot.i12) #31
  %107 = add nuw nsw i64 %j1.i11, 1
  %exitcond.not.i13 = icmp eq i64 %107, %95
  br i1 %exitcond.not.i13, label %bucle_arc_release.exit, label %body.i10

bucle_arc_release.exit:                           ; preds = %body.i10, %buchar_arc_elems_release_n.exit, %skip_dtor.i, %do_release.i, %32, %.loopexit, %2
  %108 = phi ptr [ %33, %32 ], [ %0, %2 ], [ %0, %.loopexit ], [ %34, %skip_dtor.i ], [ %34, %do_release.i ], [ %0, %buchar_arc_elems_release_n.exit ], [ %0, %body.i10 ]
  ret ptr %108
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @bucle_arc_refcount(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #20 {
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
declare dso_local i32 @memcmp(ptr noundef captures(none), ptr noundef captures(none), i64 noundef) local_unnamed_addr #21

; Function Attrs: nofree nounwind uwtable
define dso_local nonnull ptr @buchar_list_new(i64 noundef %0) local_unnamed_addr #11 {
  %2 = load i32, ptr @kBucharListTypeId, align 4, !tbaa !29
  %3 = icmp eq i32 %2, 0
  %count.i2.pre = load i32, ptr @bucle_arc_count, align 4
  br i1 %3, label %4, label %8

4:                                                ; preds = %1
  %5 = icmp ugt i32 %count.i2.pre, 63
  br i1 %5, label %registry_full.i, label %bucle_arc_register_type.exit

registry_full.i:                                  ; preds = %4
  %6 = sext i32 %count.i2.pre to i64
  tail call void @bucle_rt_extent_error(ptr nonnull @.bucle_arc_site, i64 %6)
  unreachable

bucle_arc_register_type.exit:                     ; preds = %4
  %idx.i = zext nneg i32 %count.i2.pre to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  store ptr @kBucharListDesc, ptr %slot.i, align 8
  %7 = add nuw nsw i32 %count.i2.pre, 1
  store i32 %7, ptr @bucle_arc_count, align 4
  store i32 %count.i2.pre, ptr @kBucharListTypeId, align 4, !tbaa !29
  br label %8

8:                                                ; preds = %1, %bucle_arc_register_type.exit
  %count.i2 = phi i32 [ %count.i2.pre, %1 ], [ %7, %bucle_arc_register_type.exit ]
  %9 = phi i32 [ %2, %1 ], [ %count.i2.pre, %bucle_arc_register_type.exit ]
  %10 = icmp eq i32 %9, 0
  %11 = icmp uge i32 %9, %count.i2
  %12 = or i1 %10, %11
  br i1 %12, label %bucle_arc_alloc.exit.thread, label %lookup.i

lookup.i:                                         ; preds = %8
  %idx.i3 = sext i32 %9 to i64
  %slot.i4 = getelementptr inbounds ptr, ptr @bucle_arc_registry, i64 %idx.i3
  %desc.i = load ptr, ptr %slot.i4, align 8
  %13 = icmp eq ptr %desc.i, null
  br i1 %13, label %bucle_arc_alloc.exit.thread, label %alloc.i

alloc.i:                                          ; preds = %lookup.i
  %szp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 8
  %psize.i = load i64, ptr %szp.i, align 4
  %total.i = add i64 %psize.i, 16
  %hdr.i = tail call ptr @bucle_pool_malloc(i64 %total.i)
  %14 = icmp eq ptr %hdr.i, null
  br i1 %14, label %bucle_arc_alloc.exit.thread, label %bucle_arc_alloc.exit

bucle_arc_alloc.exit:                             ; preds = %alloc.i
  store i64 1, ptr %hdr.i, align 4
  %15 = getelementptr inbounds nuw i8, ptr %hdr.i, i64 8
  store i32 %9, ptr %15, align 4
  %16 = getelementptr inbounds nuw i8, ptr %hdr.i, i64 12
  store i32 0, ptr %16, align 4
  %payload.i = getelementptr i8, ptr %hdr.i, i64 16
  %17 = icmp eq ptr %payload.i, null
  br i1 %17, label %bucle_arc_alloc.exit.thread, label %18

bucle_arc_alloc.exit.thread:                      ; preds = %8, %lookup.i, %alloc.i, %bucle_arc_alloc.exit
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.7.70) #31
  unreachable

18:                                               ; preds = %bucle_arc_alloc.exit
  %19 = getelementptr i8, ptr %hdr.i, i64 40
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %payload.i, i8 0, i64 24, i1 false)
  store i64 %0, ptr %19, align 8, !tbaa !52
  %20 = getelementptr i8, ptr %hdr.i, i64 48
  store ptr null, ptr %20, align 8, !tbaa !68
  ret ptr %payload.i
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

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @buchar_list_len(ptr noundef readonly captures(none) %0) local_unnamed_addr #19 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %3 = load i64, ptr %2, align 8, !tbaa !48
  ret i64 %3
}

; Function Attrs: cold noinline nounwind optsize uwtable
define internal fastcc void @list_grow(ptr noundef captures(none) %0, i64 noundef %1) unnamed_addr #22 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %4 = load i64, ptr %3, align 8, !tbaa !50
  %5 = tail call i64 @llvm.smax.i64(i64 %4, i64 4)
  br label %6

6:                                                ; preds = %6, %2
  %7 = phi i64 [ %5, %2 ], [ %9, %6 ]
  %8 = icmp slt i64 %7, %1
  %9 = shl i64 %7, 1
  br i1 %8, label %6, label %10, !llvm.loop !82

10:                                               ; preds = %6
  %11 = load ptr, ptr %0, align 8, !tbaa !51
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %13 = load i64, ptr %12, align 8, !tbaa !52
  %14 = icmp slt i64 %7, 0
  br i1 %14, label %15, label %16

15:                                               ; preds = %10
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.23.86, i64 noundef %7) #31
  unreachable

16:                                               ; preds = %10
  %17 = icmp eq i64 %13, 0
  br i1 %17, label %22, label %18

18:                                               ; preds = %16
  %19 = tail call { i64, i1 } @llvm.umul.with.overflow.i64(i64 %13, i64 %7)
  %20 = extractvalue { i64, i1 } %19, 1
  br i1 %20, label %21, label %22

21:                                               ; preds = %18
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.23.86, i64 noundef %7) #31
  unreachable

22:                                               ; preds = %18, %16
  %23 = mul i64 %13, %7
  %24 = tail call i64 @llvm.umax.i64(i64 %23, i64 1)
  %25 = tail call ptr @bucle_pool_realloc(ptr noundef %11, i64 noundef %24) #35
  %26 = icmp eq ptr %25, null
  br i1 %26, label %27, label %28

27:                                               ; preds = %22
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.23.86) #31
  unreachable

28:                                               ; preds = %22
  store ptr %25, ptr %0, align 8, !tbaa !51
  store i64 %7, ptr %3, align 8, !tbaa !50
  ret void
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define internal fastcc void @buchar_list_oob(i64 noundef %0, i64 noundef %1) unnamed_addr #18 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.160, ptr noundef nonnull @.str.8.71) #31
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.115, i64 noundef %0) #31
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.160, ptr noundef nonnull @.str.3.66) #31
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.115, i64 noundef %1) #31
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.169)
  tail call void @exit(i32 noundef 1) #34
  unreachable
}

; Function Attrs: nofree nounwind uwtable
define dso_local ptr @buchar_list_addr(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #6 {
  %3 = icmp sgt i64 %1, -1
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %5 = load i64, ptr %4, align 8, !tbaa !48
  %6 = icmp slt i64 %1, %5
  %7 = select i1 %3, i1 %6, i1 false
  br i1 %7, label %9, label %8

8:                                                ; preds = %2
  tail call fastcc void @buchar_list_oob(i64 noundef %1, i64 noundef %5)
  unreachable

9:                                                ; preds = %2
  %10 = load ptr, ptr %0, align 8, !tbaa !51
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %12 = load i64, ptr %11, align 8, !tbaa !52
  %13 = mul i64 %12, %1
  %14 = getelementptr inbounds i8, ptr %10, i64 %13
  ret ptr %14
}

; Function Attrs: nounwind uwtable
define dso_local ptr @buchar_list_append_slot(ptr noundef captures(none) %0) local_unnamed_addr #23 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %3 = load i64, ptr %2, align 8, !tbaa !48
  %4 = add i64 %3, 1
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %6 = load i64, ptr %5, align 8, !tbaa !50
  %7 = icmp slt i64 %6, %4
  br i1 %7, label %8, label %9

8:                                                ; preds = %1
  tail call fastcc void @list_grow(ptr noundef nonnull %0, i64 noundef %4) #32
  br label %9

9:                                                ; preds = %1, %8
  store i64 %4, ptr %2, align 8, !tbaa !48
  %10 = load ptr, ptr %0, align 8, !tbaa !51
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %12 = load i64, ptr %11, align 8, !tbaa !52
  %13 = mul i64 %12, %3
  %14 = getelementptr inbounds i8, ptr %10, i64 %13
  ret ptr %14
}

; Function Attrs: nounwind uwtable
define dso_local nonnull ptr @buchar_list_clone(ptr noundef readonly captures(none) %0) local_unnamed_addr #16 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %3 = load i64, ptr %2, align 8, !tbaa !52
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %5 = load i64, ptr %4, align 8, !tbaa !48
  %6 = load i32, ptr @kBucharListTypeId, align 4, !tbaa !29
  %7 = icmp eq i32 %6, 0
  %count.i5.pre = load i32, ptr @bucle_arc_count, align 4
  br i1 %7, label %8, label %12

8:                                                ; preds = %1
  %9 = icmp ugt i32 %count.i5.pre, 63
  br i1 %9, label %registry_full.i, label %bucle_arc_register_type.exit

registry_full.i:                                  ; preds = %8
  %10 = sext i32 %count.i5.pre to i64
  tail call void @bucle_rt_extent_error(ptr nonnull @.bucle_arc_site, i64 %10)
  unreachable

bucle_arc_register_type.exit:                     ; preds = %8
  %idx.i = zext nneg i32 %count.i5.pre to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  store ptr @kBucharListDesc, ptr %slot.i, align 8
  %11 = add nuw nsw i32 %count.i5.pre, 1
  store i32 %11, ptr @bucle_arc_count, align 4
  store i32 %count.i5.pre, ptr @kBucharListTypeId, align 4, !tbaa !29
  br label %12

12:                                               ; preds = %bucle_arc_register_type.exit, %1
  %count.i5 = phi i32 [ %count.i5.pre, %1 ], [ %11, %bucle_arc_register_type.exit ]
  %13 = phi i32 [ %6, %1 ], [ %count.i5.pre, %bucle_arc_register_type.exit ]
  %14 = icmp eq i32 %13, 0
  %15 = icmp uge i32 %13, %count.i5
  %16 = or i1 %14, %15
  br i1 %16, label %bucle_arc_alloc.exit.thread, label %lookup.i

lookup.i:                                         ; preds = %12
  %idx.i6 = sext i32 %13 to i64
  %slot.i7 = getelementptr inbounds ptr, ptr @bucle_arc_registry, i64 %idx.i6
  %desc.i = load ptr, ptr %slot.i7, align 8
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.7.70) #31
  unreachable

22:                                               ; preds = %bucle_arc_alloc.exit
  %23 = getelementptr i8, ptr %hdr.i, i64 40
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %payload.i, i8 0, i64 24, i1 false)
  store i64 %3, ptr %23, align 8, !tbaa !52
  %24 = getelementptr i8, ptr %hdr.i, i64 48
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %26 = load ptr, ptr %25, align 8, !tbaa !68
  store ptr %26, ptr %24, align 8, !tbaa !68
  %27 = icmp sgt i64 %5, 0
  br i1 %27, label %28, label %buchar_arc_elems_copyin_n.exit

28:                                               ; preds = %22
  %29 = mul i64 %5, %3
  %30 = icmp eq i64 %3, 0
  br i1 %30, label %35, label %31

31:                                               ; preds = %28
  %32 = tail call { i64, i1 } @llvm.umul.with.overflow.i64(i64 %3, i64 %5)
  %33 = extractvalue { i64, i1 } %32, 1
  br i1 %33, label %34, label %35

34:                                               ; preds = %31
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.10.73, i64 noundef %5) #31
  unreachable

35:                                               ; preds = %31, %28
  %36 = tail call i64 @llvm.umax.i64(i64 %29, i64 1)
  %37 = tail call ptr @bucle_pool_malloc(i64 noundef %36) #36
  %38 = icmp eq ptr %37, null
  br i1 %38, label %39, label %40

39:                                               ; preds = %35
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.10.73) #31
  unreachable

40:                                               ; preds = %35
  %41 = load ptr, ptr %0, align 8, !tbaa !51
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %37, ptr align 1 %41, i64 %29, i1 false)
  store ptr %37, ptr %payload.i, align 8, !tbaa !51
  %42 = getelementptr i8, ptr %hdr.i, i64 24
  store i64 %5, ptr %42, align 8, !tbaa !48
  %43 = getelementptr i8, ptr %hdr.i, i64 32
  store i64 %5, ptr %43, align 8, !tbaa !50
  %44 = load ptr, ptr %25, align 8, !tbaa !68
  %.not.i = icmp eq ptr %44, null
  br i1 %.not.i, label %buchar_arc_elems_copyin_n.exit, label %body.i

body.i:                                           ; preds = %40, %body.i
  %j1.i = phi i64 [ %46, %body.i ], [ 0, %40 ]
  %45 = mul i64 %j1.i, %3
  %slot.i8 = getelementptr i8, ptr %37, i64 %45
  tail call void %44(i64 0, ptr %slot.i8) #31
  %46 = add nuw nsw i64 %j1.i, 1
  %exitcond.not.i = icmp eq i64 %46, %5
  br i1 %exitcond.not.i, label %buchar_arc_elems_copyin_n.exit, label %body.i

buchar_arc_elems_copyin_n.exit:                   ; preds = %body.i, %40, %22
  ret ptr %payload.i
}

; Function Attrs: nounwind uwtable
define dso_local ptr @buchar_list_assign(ptr noundef %0, ptr noundef readonly captures(address) %1) local_unnamed_addr #16 {
  %3 = icmp eq ptr %0, %1
  br i1 %3, label %bucle_arc_release.exit, label %4

4:                                                ; preds = %2
  %5 = icmp eq ptr %0, null
  br i1 %5, label %26, label %bucle_arc_refcount.exit

bucle_arc_refcount.exit:                          ; preds = %4
  %hdr.i = getelementptr i8, ptr %0, i64 -16
  %6 = load i64, ptr %hdr.i, align 4
  %7 = icmp eq i64 %6, 1
  br i1 %7, label %8, label %do_release.i

8:                                                ; preds = %bucle_arc_refcount.exit
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %10 = load i64, ptr %9, align 8, !tbaa !52
  %11 = getelementptr inbounds nuw i8, ptr %1, i64 24
  %12 = load i64, ptr %11, align 8, !tbaa !52
  %13 = icmp eq i64 %10, %12
  br i1 %13, label %14, label %do_release.i

14:                                               ; preds = %8
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %16 = load ptr, ptr %15, align 8, !tbaa !68
  %17 = getelementptr inbounds nuw i8, ptr %1, i64 32
  %18 = load ptr, ptr %17, align 8, !tbaa !68
  %19 = icmp eq ptr %16, %18
  br i1 %19, label %20, label %do_release.i

20:                                               ; preds = %14
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %22 = load i64, ptr %21, align 8, !tbaa !50
  %23 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %24 = load i64, ptr %23, align 8, !tbaa !48
  %25 = icmp slt i64 %22, %24
  br i1 %25, label %do_release.i, label %34

26:                                               ; preds = %4
  %27 = tail call ptr @buchar_list_clone(ptr noundef %1)
  br label %bucle_arc_release.exit

do_release.i:                                     ; preds = %bucle_arc_refcount.exit, %8, %14, %20
  %28 = tail call ptr @buchar_list_clone(ptr noundef %1)
  %rc.i = load i64, ptr %hdr.i, align 4
  %rc1.i = add i64 %rc.i, -1
  store i64 %rc1.i, ptr %hdr.i, align 4
  %29 = icmp eq i64 %rc1.i, 0
  br i1 %29, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %do_release.i
  %tidp.i = getelementptr i8, ptr %0, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %30 = add i32 %tid.i, -1
  %31 = icmp ult i32 %30, 63
  br i1 %31, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %32 = icmp eq ptr %desc.i, null
  br i1 %32, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %33 = icmp eq ptr %dtor.i, null
  br i1 %33, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %0) #31
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @bucle_pool_free(ptr %hdr.i)
  br label %bucle_arc_release.exit

34:                                               ; preds = %20
  %35 = load ptr, ptr %0, align 8, !tbaa !51
  %36 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %37 = load i64, ptr %36, align 8, !tbaa !48
  %.not.i = icmp ne ptr %16, null
  %38 = icmp sgt i64 %37, 0
  %or.cond.i = and i1 %.not.i, %38
  br i1 %or.cond.i, label %body.i, label %buchar_arc_elems_release_n.exit

body.i:                                           ; preds = %34, %body.i
  %j1.i = phi i64 [ %40, %body.i ], [ 0, %34 ]
  %39 = mul i64 %j1.i, %10
  %slot.i6 = getelementptr i8, ptr %35, i64 %39
  tail call void %16(i64 2, ptr %slot.i6) #31
  %40 = add nuw nsw i64 %j1.i, 1
  %exitcond.not.i = icmp eq i64 %40, %37
  br i1 %exitcond.not.i, label %buchar_arc_elems_release_n.exit, label %body.i

buchar_arc_elems_release_n.exit:                  ; preds = %body.i, %34
  %41 = icmp sgt i64 %24, 0
  br i1 %41, label %42, label %buchar_arc_elems_copyin_n.exit

42:                                               ; preds = %buchar_arc_elems_release_n.exit
  %43 = load ptr, ptr %0, align 8, !tbaa !51
  %44 = load ptr, ptr %1, align 8, !tbaa !51
  %45 = mul i64 %24, %10
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %43, ptr align 1 %44, i64 %45, i1 false)
  %46 = load ptr, ptr %15, align 8, !tbaa !68
  %47 = load ptr, ptr %0, align 8, !tbaa !51
  %.not.i7 = icmp eq ptr %46, null
  br i1 %.not.i7, label %buchar_arc_elems_copyin_n.exit, label %body.i9

body.i9:                                          ; preds = %42, %body.i9
  %j1.i10 = phi i64 [ %49, %body.i9 ], [ 0, %42 ]
  %48 = mul i64 %j1.i10, %10
  %slot.i11 = getelementptr i8, ptr %47, i64 %48
  tail call void %46(i64 0, ptr %slot.i11) #31
  %49 = add nuw nsw i64 %j1.i10, 1
  %exitcond.not.i12 = icmp eq i64 %49, %24
  br i1 %exitcond.not.i12, label %buchar_arc_elems_copyin_n.exit, label %body.i9

buchar_arc_elems_copyin_n.exit:                   ; preds = %body.i9, %42, %buchar_arc_elems_release_n.exit
  store i64 %24, ptr %36, align 8, !tbaa !48
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %skip_dtor.i, %do_release.i, %26, %2, %buchar_arc_elems_copyin_n.exit
  %50 = phi ptr [ %0, %buchar_arc_elems_copyin_n.exit ], [ %0, %2 ], [ %27, %26 ], [ %28, %do_release.i ], [ %28, %skip_dtor.i ]
  ret ptr %50
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #18 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.160, ptr noundef nonnull @.str.109) #31
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.160, ptr noundef %0) #31
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.170)
  tail call void @exit(i32 noundef 1) #34
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #18 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.160, ptr noundef nonnull @.str.2.158) #31
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.160, ptr noundef %0) #31
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.160, ptr noundef nonnull @.str.3.112) #31
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.115, i64 noundef %1) #31
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.171)
  tail call void @exit(i32 noundef 1) #34
  unreachable
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias ptr @bucle_pool_malloc(i64 noundef %0) local_unnamed_addr #24 {
  %2 = icmp ult i64 %0, 257
  br i1 %2, label %3, label %87

3:                                                ; preds = %1
  %4 = add nuw nsw i64 %0, 15
  %5 = lshr i64 %4, 4
  %6 = tail call range(i64 0, 17) i64 @llvm.umax.i64(i64 %5, i64 1)
  %7 = shl nuw nsw i64 %6, 4
  %8 = add nuw nsw i64 %7, 16
  %9 = getelementptr inbounds nuw ptr, ptr @pool_current_page, i64 %6
  %10 = load ptr, ptr %9, align 8, !tbaa !83
  %11 = icmp eq ptr %10, null
  br i1 %11, label %25, label %12

12:                                               ; preds = %3
  %13 = getelementptr inbounds nuw i8, ptr %10, i64 16
  %14 = load ptr, ptr %13, align 8, !tbaa !84
  %15 = icmp eq ptr %14, null
  br i1 %15, label %16, label %71

16:                                               ; preds = %12
  %17 = getelementptr inbounds nuw i8, ptr %10, i64 32
  %18 = load ptr, ptr %17, align 8, !tbaa !87
  %19 = getelementptr inbounds nuw i8, ptr %10, i64 24
  %20 = load ptr, ptr %19, align 8, !tbaa !88
  %21 = ptrtoint ptr %18 to i64
  %22 = ptrtoint ptr %20 to i64
  %23 = sub i64 %21, %22
  %24 = icmp ult i64 %23, %8
  br i1 %24, label %25, label %76

25:                                               ; preds = %16, %3
  %26 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %6
  %27 = load ptr, ptr %26, align 8, !tbaa !83
  %28 = icmp eq ptr %27, null
  br i1 %28, label %44, label %29

29:                                               ; preds = %25
  %30 = getelementptr inbounds nuw i8, ptr %27, i64 8
  %31 = load ptr, ptr %30, align 8, !tbaa !89
  %32 = icmp eq ptr %31, null
  %33 = load ptr, ptr %27, align 8, !tbaa !90
  br i1 %32, label %35, label %34

34:                                               ; preds = %29
  store ptr %33, ptr %31, align 8, !tbaa !90
  br label %40

35:                                               ; preds = %29
  %36 = getelementptr inbounds nuw i8, ptr %27, i64 44
  %37 = load i32, ptr %36, align 4, !tbaa !91
  %38 = zext i32 %37 to i64
  %39 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %38
  store ptr %33, ptr %39, align 8, !tbaa !83
  br label %40

40:                                               ; preds = %35, %34
  %41 = icmp eq ptr %33, null
  br i1 %41, label %66, label %42

42:                                               ; preds = %40
  %43 = getelementptr inbounds nuw i8, ptr %33, i64 8
  store ptr %31, ptr %43, align 8, !tbaa !89
  br label %66

44:                                               ; preds = %25
  %45 = load ptr, ptr @pool_empty_pages, align 8, !tbaa !83
  %46 = icmp eq ptr %45, null
  br i1 %46, label %51, label %47

47:                                               ; preds = %44
  %48 = load ptr, ptr %45, align 8, !tbaa !90
  store ptr %48, ptr @pool_empty_pages, align 8, !tbaa !83
  %49 = load i32, ptr @pool_empty_count, align 4, !tbaa !29
  %50 = add i32 %49, -1
  store i32 %50, ptr @pool_empty_count, align 4, !tbaa !29
  br label %57

51:                                               ; preds = %44
  %52 = tail call dereferenceable_or_null(65536) ptr @malloc(i64 noundef 65536) #36
  %53 = icmp eq ptr %52, null
  br i1 %53, label %98, label %54

54:                                               ; preds = %51
  %55 = getelementptr inbounds nuw i8, ptr %52, i64 65536
  %56 = getelementptr inbounds nuw i8, ptr %52, i64 32
  store ptr %55, ptr %56, align 8, !tbaa !87
  br label %57

57:                                               ; preds = %47, %54
  %58 = phi ptr [ %45, %47 ], [ %52, %54 ]
  %59 = getelementptr inbounds nuw i8, ptr %58, i64 48
  store i32 0, ptr %59, align 8, !tbaa !92
  %60 = trunc nuw nsw i64 %6 to i32
  %61 = getelementptr inbounds nuw i8, ptr %58, i64 44
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %58, i8 0, i64 16, i1 false)
  store i32 %60, ptr %61, align 4, !tbaa !91
  %62 = getelementptr inbounds nuw i8, ptr %58, i64 16
  store ptr null, ptr %62, align 8, !tbaa !84
  %63 = getelementptr inbounds nuw i8, ptr %58, i64 64
  %64 = getelementptr inbounds nuw i8, ptr %58, i64 24
  store ptr %63, ptr %64, align 8, !tbaa !88
  %65 = getelementptr inbounds nuw i8, ptr %58, i64 40
  store i32 0, ptr %65, align 8, !tbaa !93
  store ptr %58, ptr %9, align 8, !tbaa !83
  br label %76

66:                                               ; preds = %42, %40
  %67 = getelementptr inbounds nuw i8, ptr %27, i64 48
  store i32 0, ptr %67, align 8, !tbaa !92
  %68 = getelementptr inbounds nuw i8, ptr %27, i64 16
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %27, i8 0, i64 16, i1 false)
  %69 = load ptr, ptr %68, align 8, !tbaa !84
  store ptr %27, ptr %9, align 8, !tbaa !83
  %70 = icmp eq ptr %69, null
  br i1 %70, label %._crit_edge, label %71

._crit_edge:                                      ; preds = %66
  %.phi.trans.insert = getelementptr inbounds nuw i8, ptr %27, i64 24
  %.pre = load ptr, ptr %.phi.trans.insert, align 8, !tbaa !88
  br label %76

71:                                               ; preds = %12, %66
  %72 = phi ptr [ %27, %66 ], [ %10, %12 ]
  %73 = phi ptr [ %69, %66 ], [ %14, %12 ]
  %74 = getelementptr inbounds nuw i8, ptr %72, i64 16
  %75 = load ptr, ptr %73, align 8, !tbaa !94
  store ptr %75, ptr %74, align 8, !tbaa !84
  br label %81

76:                                               ; preds = %._crit_edge, %16, %57
  %77 = phi ptr [ %63, %57 ], [ %.pre, %._crit_edge ], [ %20, %16 ]
  %78 = phi ptr [ %58, %57 ], [ %27, %._crit_edge ], [ %10, %16 ]
  %79 = getelementptr inbounds nuw i8, ptr %78, i64 24
  %80 = getelementptr inbounds nuw i8, ptr %77, i64 %8
  store ptr %80, ptr %79, align 8, !tbaa !88
  br label %81

81:                                               ; preds = %76, %71
  %82 = phi ptr [ %72, %71 ], [ %78, %76 ]
  %83 = phi ptr [ %73, %71 ], [ %77, %76 ]
  %84 = getelementptr inbounds nuw i8, ptr %82, i64 40
  %85 = load i32, ptr %84, align 8, !tbaa !93
  %86 = add i32 %85, 1
  store i32 %86, ptr %84, align 8, !tbaa !93
  store ptr %82, ptr %83, align 8, !tbaa !96
  br label %94

87:                                               ; preds = %1
  %88 = icmp ugt i64 %0, -17
  br i1 %88, label %98, label %89

89:                                               ; preds = %87
  %90 = add nuw i64 %0, 16
  %91 = tail call ptr @malloc(i64 noundef range(i64 273, 0) %90) #36
  %92 = icmp eq ptr %91, null
  br i1 %92, label %98, label %93

93:                                               ; preds = %89
  store ptr null, ptr %91, align 8, !tbaa !96
  br label %94

94:                                               ; preds = %81, %93
  %95 = phi ptr [ %91, %93 ], [ %83, %81 ]
  %96 = getelementptr inbounds nuw i8, ptr %95, i64 8
  store i64 5498700876338124098, ptr %96, align 8, !tbaa !69
  %97 = getelementptr inbounds nuw i8, ptr %95, i64 16
  br label %98

98:                                               ; preds = %94, %51, %89, %87
  %99 = phi ptr [ null, %87 ], [ null, %89 ], [ null, %51 ], [ %97, %94 ]
  ret ptr %99
}

; Function Attrs: nounwind allockind("free") uwtable
define dso_local void @bucle_pool_free(ptr allocptr noundef %0) local_unnamed_addr #25 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %64, label %3

3:                                                ; preds = %1
  %4 = getelementptr inbounds i8, ptr %0, i64 -8
  %5 = load i64, ptr %4, align 8, !tbaa !69
  %6 = icmp eq i64 %5, 5498700876338124098
  br i1 %6, label %8, label %7, !prof !97

7:                                                ; preds = %3
  tail call fastcc void @pool_foreign_block(ptr noundef nonnull @.str.156) #37
  unreachable

8:                                                ; preds = %3
  %9 = getelementptr inbounds i8, ptr %0, i64 -16
  %10 = load ptr, ptr %9, align 8, !tbaa !96
  %11 = icmp eq ptr %10, null
  br i1 %11, label %12, label %13

12:                                               ; preds = %8
  tail call void @free(ptr noundef nonnull %9)
  br label %64

13:                                               ; preds = %8
  %14 = getelementptr inbounds nuw i8, ptr %10, i64 16
  %15 = load ptr, ptr %14, align 8, !tbaa !84
  store ptr %15, ptr %9, align 8, !tbaa !94
  store ptr %9, ptr %14, align 8, !tbaa !84
  %16 = getelementptr inbounds nuw i8, ptr %10, i64 40
  %17 = load i32, ptr %16, align 8, !tbaa !93
  %18 = add i32 %17, -1
  store i32 %18, ptr %16, align 8, !tbaa !93
  %19 = getelementptr inbounds nuw i8, ptr %10, i64 44
  %20 = load i32, ptr %19, align 4, !tbaa !91
  %21 = zext i32 %20 to i64
  %22 = getelementptr inbounds nuw ptr, ptr @pool_current_page, i64 %21
  %23 = load ptr, ptr %22, align 8, !tbaa !83
  %24 = icmp eq ptr %10, %23
  %25 = icmp eq i32 %18, 0
  br i1 %24, label %26, label %30

26:                                               ; preds = %13
  br i1 %25, label %27, label %64

27:                                               ; preds = %26
  store ptr null, ptr %14, align 8, !tbaa !84
  %28 = getelementptr inbounds nuw i8, ptr %10, i64 64
  %29 = getelementptr inbounds nuw i8, ptr %10, i64 24
  store ptr %28, ptr %29, align 8, !tbaa !88
  store i32 0, ptr %16, align 8, !tbaa !93
  br label %64

30:                                               ; preds = %13
  %31 = getelementptr inbounds nuw i8, ptr %10, i64 48
  %32 = load i32, ptr %31, align 8, !tbaa !92
  %33 = icmp eq i32 %32, 0
  br i1 %25, label %34, label %55

34:                                               ; preds = %30
  br i1 %33, label %48, label %35

35:                                               ; preds = %34
  %36 = getelementptr inbounds nuw i8, ptr %10, i64 8
  %37 = load ptr, ptr %36, align 8, !tbaa !89
  %38 = icmp eq ptr %37, null
  %39 = load ptr, ptr %10, align 8, !tbaa !90
  br i1 %38, label %41, label %40

40:                                               ; preds = %35
  store ptr %39, ptr %37, align 8, !tbaa !90
  br label %43

41:                                               ; preds = %35
  %42 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %21
  store ptr %39, ptr %42, align 8, !tbaa !83
  br label %43

43:                                               ; preds = %41, %40
  %44 = icmp eq ptr %39, null
  br i1 %44, label %47, label %45

45:                                               ; preds = %43
  %46 = getelementptr inbounds nuw i8, ptr %39, i64 8
  store ptr %37, ptr %46, align 8, !tbaa !89
  br label %47

47:                                               ; preds = %43, %45
  store i32 0, ptr %31, align 8, !tbaa !92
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
  %53 = load ptr, ptr @pool_empty_pages, align 8, !tbaa !83
  store ptr %53, ptr %10, align 8, !tbaa !90
  store ptr %10, ptr @pool_empty_pages, align 8, !tbaa !83
  %54 = add nuw nsw i32 %49, 1
  store i32 %54, ptr @pool_empty_count, align 4, !tbaa !29
  br label %64

55:                                               ; preds = %30
  br i1 %33, label %56, label %64

56:                                               ; preds = %55
  %57 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %21
  %58 = load ptr, ptr %57, align 8, !tbaa !83
  %59 = getelementptr inbounds nuw i8, ptr %10, i64 8
  store ptr null, ptr %59, align 8, !tbaa !89
  store ptr %58, ptr %10, align 8, !tbaa !90
  %60 = icmp eq ptr %58, null
  br i1 %60, label %63, label %61

61:                                               ; preds = %56
  %62 = getelementptr inbounds nuw i8, ptr %58, i64 8
  store ptr %10, ptr %62, align 8, !tbaa !89
  br label %63

63:                                               ; preds = %56, %61
  store ptr %10, ptr %57, align 8, !tbaa !83
  store i32 1, ptr %31, align 8, !tbaa !92
  br label %64

64:                                               ; preds = %12, %55, %63, %26, %27, %52, %51, %1
  ret void
}

; Function Attrs: cold nofree noinline noreturn nounwind optsize uwtable
define internal fastcc void @pool_foreign_block(ptr noundef %0) unnamed_addr #26 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.160, ptr noundef nonnull @.str.2.158) #31
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.160, ptr noundef %0) #31
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.172)
  tail call void @exit(i32 noundef 1) #34
  unreachable
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias ptr @bucle_pool_calloc(i64 noundef %0, i64 noundef %1) local_unnamed_addr #27 {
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
  store i64 5498700876338124098, ptr %21, align 8, !tbaa !69
  %22 = getelementptr inbounds nuw i8, ptr %18, i64 16
  br label %23

23:                                               ; preds = %13, %10, %14, %16, %20, %4
  %24 = phi ptr [ null, %4 ], [ null, %14 ], [ null, %10 ], [ %11, %13 ], [ %22, %20 ], [ null, %16 ]
  ret ptr %24
}

; Function Attrs: nounwind allockind("realloc") allocsize(1) uwtable
define dso_local noalias ptr @bucle_pool_realloc(ptr allocptr noundef %0, i64 noundef %1) local_unnamed_addr #28 {
  %3 = icmp eq ptr %0, null
  br i1 %3, label %4, label %6

4:                                                ; preds = %2
  %5 = tail call ptr @bucle_pool_malloc(i64 noundef %1)
  br label %36

6:                                                ; preds = %2
  %7 = getelementptr inbounds i8, ptr %0, i64 -8
  %8 = load i64, ptr %7, align 8, !tbaa !69
  %9 = icmp eq i64 %8, 5498700876338124098
  br i1 %9, label %11, label %10, !prof !97

10:                                               ; preds = %6
  tail call fastcc void @pool_foreign_block(ptr noundef nonnull @.str.1.157) #37
  unreachable

11:                                               ; preds = %6
  %12 = getelementptr inbounds i8, ptr %0, i64 -16
  %13 = icmp eq i64 %1, 0
  br i1 %13, label %14, label %15

14:                                               ; preds = %11
  tail call void @bucle_pool_free(ptr noundef nonnull %0)
  br label %36

15:                                               ; preds = %11
  %16 = load ptr, ptr %12, align 8, !tbaa !96
  %17 = icmp eq ptr %16, null
  br i1 %17, label %18, label %26

18:                                               ; preds = %15
  %19 = icmp ugt i64 %1, -17
  br i1 %19, label %36, label %20

20:                                               ; preds = %18
  %21 = add nuw i64 %1, 16
  %22 = tail call ptr @realloc(ptr noundef nonnull %12, i64 noundef range(i64 17, 0) %21) #35
  %23 = icmp eq ptr %22, null
  %24 = getelementptr inbounds nuw i8, ptr %22, i64 16
  %25 = select i1 %23, ptr null, ptr %24
  br label %36

26:                                               ; preds = %15
  %27 = getelementptr inbounds nuw i8, ptr %16, i64 44
  %28 = load i32, ptr %27, align 4, !tbaa !91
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
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #29

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #29

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #30

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #30

attributes #0 = { uwtable }
attributes #1 = { nofree nounwind uwtable }
attributes #2 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #3 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable }
attributes #4 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #5 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #6 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #7 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #8 = { nofree noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #9 = { mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #10 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #11 = { nofree nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #12 = { mustprogress nofree nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #13 = { mustprogress nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write) }
attributes #14 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #15 = { mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #16 = { nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #17 = { mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #18 = { cold nofree noreturn nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #19 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #20 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #21 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: read) "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #22 = { cold noinline nounwind optsize uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #23 = { nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #24 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(readwrite, target_mem0: none, target_mem1: none) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #25 = { nounwind allockind("free") uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #26 = { cold nofree noinline noreturn nounwind optsize uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #27 = { mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(readwrite, target_mem0: none, target_mem1: none) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #28 = { nounwind allockind("realloc") allocsize(1) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #29 = { nofree nounwind }
attributes #30 = { nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #31 = { nounwind }
attributes #32 = { cold }
attributes #33 = { allocsize(0,1) }
attributes #34 = { cold noreturn nounwind }
attributes #35 = { allocsize(1) }
attributes #36 = { allocsize(0) }
attributes #37 = { cold noreturn }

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
!42 = !{!43, !43, i64 0}
!43 = !{!"any pointer", !31, i64 0}
!44 = !{!45, !45, i64 0}
!45 = !{!"_BitInt(64)", !31, i64 0}
!46 = !{!47, !47, i64 0}
!47 = !{!"double", !31, i64 0}
!48 = !{!49, !45, i64 8}
!49 = !{!"BucharList", !43, i64 0, !45, i64 8, !45, i64 16, !45, i64 24, !43, i64 32}
!50 = !{!49, !45, i64 16}
!51 = !{!49, !43, i64 0}
!52 = !{!49, !45, i64 24}
!53 = !{!54, !54, i64 0}
!54 = !{!"long long", !31, i64 0}
!55 = !{!56, !57, i64 16}
!56 = !{!"BucleString", !54, i64 0, !54, i64 8, !57, i64 16}
!57 = !{!"p1 omnipotent char", !43, i64 0}
!58 = !{!56, !54, i64 8}
!59 = !{!31, !31, i64 0}
!60 = !{!56, !54, i64 0}
!61 = distinct !{!61, !62, !63, !64, !65}
!62 = !{!"llvm.loop.mustprogress"}
!63 = !{!"llvm.loop.vectorize.width", i32 1}
!64 = !{!"llvm.loop.interleave.count", i32 1}
!65 = !{!"llvm.loop.unroll.runtime.disable"}
!66 = distinct !{!66, !67, !63, !64}
!67 = !{!"llvm.loop.unroll.disable"}
!68 = !{!49, !43, i64 32}
!69 = !{!70, !54, i64 8}
!70 = !{!"PoolHeader", !71, i64 0, !54, i64 8}
!71 = !{!"p1 _ZTS8PoolPage", !43, i64 0}
!72 = distinct !{!72, !62, !63, !64, !65}
!73 = distinct !{!73, !62, !74, !63, !64, !65}
!74 = !{!"llvm.loop.peeled.count", i32 1}
!75 = distinct !{!75, !62, !76, !65}
!76 = !{!"llvm.loop.isvectorized", i32 1}
!77 = distinct !{!77, !62, !65, !76}
!78 = distinct !{!78, !62, !63, !64, !65}
!79 = distinct !{!79, !67, !63, !64}
!80 = distinct !{!80, !62, !63, !64, !65}
!81 = distinct !{!81, !67, !63, !64}
!82 = distinct !{!82, !62, !63, !64, !65}
!83 = !{!71, !71, i64 0}
!84 = !{!85, !86, i64 16}
!85 = !{!"PoolPage", !71, i64 0, !71, i64 8, !86, i64 16, !57, i64 24, !57, i64 32, !30, i64 40, !30, i64 44, !30, i64 48}
!86 = !{!"p1 _ZTS8PoolFree", !43, i64 0}
!87 = !{!85, !57, i64 32}
!88 = !{!85, !57, i64 24}
!89 = !{!85, !71, i64 8}
!90 = !{!85, !71, i64 0}
!91 = !{!85, !30, i64 44}
!92 = !{!85, !30, i64 48}
!93 = !{!85, !30, i64 40}
!94 = !{!95, !86, i64 0}
!95 = !{!"PoolFree", !86, i64 0}
!96 = !{!70, !71, i64 0}
!97 = !{!"branch_weights", !"expected", i32 2000, i32 1}
