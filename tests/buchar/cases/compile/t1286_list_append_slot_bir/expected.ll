; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@__bucle.src.6.labels = local_unnamed_addr global ptr null
@.str.lit.86 = private unnamed_addr constant [5 x i8] c"done\00", align 1
@kBucharStringTypeId = internal unnamed_addr global i32 0, align 4
@kBucharStringDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str.40, i64 24, ptr @buchar_string_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str.40 = private unnamed_addr constant [7 x i8] c"string\00", align 1
@kBucharDynArrayTypeId = internal unnamed_addr global i32 0, align 4
@kBucharDynArrayDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str.62, i64 40, ptr @buchar_dynarray_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str.62 = private unnamed_addr constant [9 x i8] c"dynarray\00", align 1
@.str.2.64 = private unnamed_addr constant [16 x i8] c"dynarray index \00", align 1
@.str.3.65 = private unnamed_addr constant [19 x i8] c" out of range [0, \00", align 1
@kBucharListTypeId = internal unnamed_addr global i32 0, align 4
@kBucharListDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str.7.69, i64 40, ptr @buchar_list_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str.7.69 = private unnamed_addr constant [5 x i8] c"list\00", align 1
@.str.8.70 = private unnamed_addr constant [12 x i8] c"list index \00", align 1
@.str.10.72 = private unnamed_addr constant [11 x i8] c"list.clone\00", align 1
@.str.23.85 = private unnamed_addr constant [13 x i8] c"list.reserve\00", align 1
@.str.112 = private unnamed_addr constant [34 x i8] c"runtime error: out of memory in '\00", align 1
@.str.2.114 = private unnamed_addr constant [17 x i8] c"runtime error: '\00", align 1
@.str.3.115 = private unnamed_addr constant [15 x i8] c"' cannot hold \00", align 1
@.str.5.117 = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@.str.6.118 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat
@.bucle_arc_site = private unnamed_addr constant [18 x i8] c"ARC type registry\00", align 1
@.str.1.135 = private unnamed_addr constant [3 x i8] c"%g\00", align 1
@.str.2.136 = private unnamed_addr constant [4 x i8] c"%+g\00", align 1
@str.140 = private unnamed_addr constant [2 x i8] c")\00", align 1
@str.141 = private unnamed_addr constant [2 x i8] c"'\00", align 1
@str.142 = private unnamed_addr constant [10 x i8] c" elements\00", align 1

; Function Attrs: uwtable
define noundef i64 @main() local_unnamed_addr #0 {
entry:
  %0 = alloca i64, align 8
  %1 = alloca ptr, align 8
  store ptr null, ptr @__bucle.src.6.labels, align 8
  %2 = alloca ptr, align 8
  %3 = tail call ptr @buchar_list_new(i64 8)
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 32
  store ptr @buchar_elem_witness_string, ptr %4, align 8, !tbaa !22
  store ptr %3, ptr @__bucle.src.6.labels, align 8
  %5 = tail call ptr @buchar_string_from_literal(ptr nonnull @.str.lit.86, i64 4)
  %6 = load ptr, ptr @__bucle.src.6.labels, align 8
  store ptr %5, ptr %2, align 8
  %7 = getelementptr inbounds nuw i8, ptr %6, i64 8
  %8 = load i64, ptr %7, align 8, !tbaa !26
  %9 = add i64 %8, 1
  %10 = getelementptr inbounds nuw i8, ptr %6, i64 16
  %11 = load i64, ptr %10, align 8, !tbaa !27
  %12 = icmp slt i64 %11, %9
  br i1 %12, label %13, label %14

13:                                               ; preds = %entry
  tail call fastcc void @list_grow(ptr noundef nonnull %6, i64 noundef %9) #31
  br label %14

14:                                               ; preds = %13, %entry
  %15 = load ptr, ptr %6, align 8, !tbaa !28
  %16 = getelementptr inbounds nuw i8, ptr %6, i64 24
  %17 = load i64, ptr %16, align 8, !tbaa !29
  %18 = mul i64 %17, %8
  %19 = getelementptr inbounds i8, ptr %15, i64 %18
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %19, ptr nonnull readonly align 8 %2, i64 %17, i1 false)
  %20 = getelementptr inbounds nuw i8, ptr %6, i64 32
  %21 = load ptr, ptr %20, align 8, !tbaa !22
  %.not.i.i = icmp eq ptr %21, null
  br i1 %.not.i.i, label %buchar_list_append.exit, label %do.i.i

do.i.i:                                           ; preds = %14
  tail call void %21(i64 0, ptr %19) #32
  br label %buchar_list_append.exit

buchar_list_append.exit:                          ; preds = %14, %do.i.i
  store i64 %9, ptr %7, align 8, !tbaa !26
  %hdr.i = getelementptr i8, ptr %5, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 4
  %rc1.i = add i64 %rc.i, -1
  store i64 %rc1.i, ptr %hdr.i, align 4
  %22 = icmp eq i64 %rc1.i, 0
  br i1 %22, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %buchar_list_append.exit
  %tidp.i = getelementptr i8, ptr %5, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %23 = add i32 %tid.i, -1
  %24 = icmp ult i32 %23, 63
  br i1 %24, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %25 = icmp eq ptr %desc.i, null
  br i1 %25, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %26 = icmp eq ptr %dtor.i, null
  br i1 %26, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %5)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @free(ptr %hdr.i)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %buchar_list_append.exit, %skip_dtor.i
  call void @llvm.lifetime.start.p0(ptr nonnull %0)
  call void @llvm.lifetime.start.p0(ptr nonnull %1)
  store i64 64, ptr %0, align 8
  %27 = call noundef nonnull align 8 dereferenceable(48) ptr @buchar_dynarray_new_shaped(i64 1, i64 8, ptr nonnull %0)
  %28 = tail call ptr @buchar_list_new(i64 8)
  %29 = load ptr, ptr %27, align 8, !tbaa !30
  %30 = getelementptr inbounds nuw i8, ptr %27, i64 40
  %31 = load i64, ptr %30, align 8, !tbaa !31
  %32 = getelementptr inbounds nuw i8, ptr %28, i64 8
  %33 = getelementptr inbounds nuw i8, ptr %28, i64 16
  %34 = getelementptr inbounds nuw i8, ptr %28, i64 24
  %smin.i = tail call i64 @llvm.smin.i64(i64 %31, i64 0)
  %35 = sub i64 %31, %smin.i
  %smax.i = tail call i64 @llvm.smax.i64(i64 %smin.i, i64 -1)
  %36 = add nsw i64 %smax.i, 1
  %37 = mul nuw nsw i64 %36, %35
  %exit.mainloop.at.i = tail call i64 @llvm.umin.i64(i64 %37, i64 64)
  %.not.i = icmp eq i64 %37, 0
  br i1 %.not.i, label %for.body1.postloop.i.preheader, label %for.body1.i

for.body1.postloop.i.preheader:                   ; preds = %main.exit.selector.i, %bucle_arc_release.exit
  %.02865.postloop.i.ph = phi i64 [ %exit.mainloop.at.i, %main.exit.selector.i ], [ 0, %bucle_arc_release.exit ]
  br label %for.body1.postloop.i

for.body1.i:                                      ; preds = %bucle_arc_release.exit, %if.merge5.i
  %.02865.i = phi i64 [ %57, %if.merge5.i ], [ 0, %bucle_arc_release.exit ]
  %38 = shl nuw nsw i64 %.02865.i, 3
  %39 = getelementptr inbounds nuw i8, ptr %29, i64 %38
  %40 = load i64, ptr %39, align 4, !tbaa !32
  %41 = icmp eq i64 %40, 0
  br i1 %41, label %buchar_dynarray_at1.exit30.i, label %if.merge5.i

.loopexit.i:                                      ; preds = %for.body1.postloop.i
  tail call fastcc void @buchar_dynarray_oob(i64 noundef %.02865.postloop.i, i64 noundef %31)
  unreachable

for.exit3.i:                                      ; preds = %if.merge5.postloop.i, %main.exit.selector.i
  %42 = tail call ptr @buchar_list_new(i64 8)
  %43 = getelementptr inbounds nuw i8, ptr %42, i64 32
  store ptr @buchar_elem_witness_list, ptr %43, align 8, !tbaa !22
  %44 = getelementptr inbounds nuw i8, ptr %27, i64 24
  %45 = getelementptr inbounds nuw i8, ptr %42, i64 8
  %46 = getelementptr inbounds nuw i8, ptr %42, i64 16
  %47 = getelementptr inbounds nuw i8, ptr %42, i64 24
  br label %for.body7.i

buchar_dynarray_at1.exit30.i:                     ; preds = %for.body1.i
  store i64 1, ptr %39, align 4, !tbaa !32
  %48 = load i64, ptr %32, align 8, !tbaa !26
  %49 = add i64 %48, 1
  %50 = load i64, ptr %33, align 8, !tbaa !27
  %51 = icmp slt i64 %50, %49
  br i1 %51, label %52, label %buchar_list_append_slot.exit.i

52:                                               ; preds = %buchar_dynarray_at1.exit30.i
  tail call fastcc void @list_grow(ptr noundef nonnull %28, i64 noundef %49) #31
  br label %buchar_list_append_slot.exit.i

buchar_list_append_slot.exit.i:                   ; preds = %52, %buchar_dynarray_at1.exit30.i
  store i64 %49, ptr %32, align 8, !tbaa !26
  %53 = load ptr, ptr %28, align 8, !tbaa !28
  %54 = load i64, ptr %34, align 8, !tbaa !29
  %55 = mul i64 %54, %48
  %56 = getelementptr inbounds i8, ptr %53, i64 %55
  store i64 %.02865.i, ptr %56, align 4, !tbaa !32
  br label %if.merge5.i

if.merge5.i:                                      ; preds = %buchar_list_append_slot.exit.i, %for.body1.i
  %57 = add nuw nsw i64 %.02865.i, 1
  %exitcond.not.i = icmp eq i64 %57, %exit.mainloop.at.i
  br i1 %exitcond.not.i, label %main.exit.selector.i, label %for.body1.i

main.exit.selector.i:                             ; preds = %if.merge5.i
  %58 = icmp samesign ult i64 %.02865.i, 63
  br i1 %58, label %for.body1.postloop.i.preheader, label %for.exit3.i

for.body7.i:                                      ; preds = %if.merge11.i, %for.exit3.i
  %.066.i = phi i64 [ 0, %for.exit3.i ], [ %96, %if.merge11.i ]
  %59 = load i64, ptr %30, align 8, !tbaa !31
  %60 = icmp slt i64 %.066.i, %59
  br i1 %60, label %buchar_dynarray_addr1.exit.i, label %61

61:                                               ; preds = %for.body7.i
  tail call fastcc void @buchar_dynarray_oob(i64 noundef %.066.i, i64 noundef %59)
  unreachable

buchar_dynarray_addr1.exit.i:                     ; preds = %for.body7.i
  %62 = load ptr, ptr %27, align 8, !tbaa !30
  %63 = load i64, ptr %44, align 8, !tbaa !31
  %64 = mul i64 %63, %.066.i
  %65 = getelementptr inbounds i8, ptr %62, i64 %64
  %66 = load i64, ptr %65, align 4, !tbaa !32
  %67 = icmp eq i64 %66, 1
  br i1 %67, label %if.then10.i, label %if.merge11.i

for.exit9.i:                                      ; preds = %if.merge11.i
  %68 = load i64, ptr %32, align 8, !tbaa !26
  %69 = load i64, ptr %45, align 8, !tbaa !26
  %hdr.i.i = getelementptr i8, ptr %28, i64 -16
  %rc.i.i = load i64, ptr %hdr.i.i, align 8
  %rc1.i.i = add i64 %rc.i.i, -1
  store i64 %rc1.i.i, ptr %hdr.i.i, align 8
  %70 = icmp eq i64 %rc1.i.i, 0
  br i1 %70, label %do_free.i.i, label %bucle_arc_release.exit.i

do_free.i.i:                                      ; preds = %for.exit9.i
  %tidp.i.i = getelementptr i8, ptr %28, i64 -8
  %tid.i.i = load i32, ptr %tidp.i.i, align 4
  %71 = add i32 %tid.i.i, -1
  %72 = icmp ult i32 %71, 63
  br i1 %72, label %lookup_desc.i.i, label %skip_dtor.i.i

lookup_desc.i.i:                                  ; preds = %do_free.i.i
  %idx.i.i = zext nneg i32 %tid.i.i to i64
  %slot.i.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i
  %desc.i.i = load ptr, ptr %slot.i.i, align 8
  %73 = icmp eq ptr %desc.i.i, null
  br i1 %73, label %skip_dtor.i.i, label %read_dtor.i.i

read_dtor.i.i:                                    ; preds = %lookup_desc.i.i
  %dtorp.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i, i64 16
  %dtor.i.i = load ptr, ptr %dtorp.i.i, align 8
  %74 = icmp eq ptr %dtor.i.i, null
  br i1 %74, label %skip_dtor.i.i, label %call_dtor.i.i

call_dtor.i.i:                                    ; preds = %read_dtor.i.i
  tail call void %dtor.i.i(ptr nonnull %28)
  br label %skip_dtor.i.i

skip_dtor.i.i:                                    ; preds = %call_dtor.i.i, %read_dtor.i.i, %lookup_desc.i.i, %do_free.i.i
  tail call void @free(ptr %hdr.i.i)
  br label %bucle_arc_release.exit.i

bucle_arc_release.exit.i:                         ; preds = %skip_dtor.i.i, %for.exit9.i
  %hdr.i31.i = getelementptr i8, ptr %42, i64 -16
  %rc.i32.i = load i64, ptr %hdr.i31.i, align 4
  %rc1.i33.i = add i64 %rc.i32.i, -1
  store i64 %rc1.i33.i, ptr %hdr.i31.i, align 4
  %75 = icmp eq i64 %rc1.i33.i, 0
  br i1 %75, label %do_free.i34.i, label %bucle_arc_release.exit46.i

do_free.i34.i:                                    ; preds = %bucle_arc_release.exit.i
  %tidp.i35.i = getelementptr i8, ptr %42, i64 -8
  %tid.i36.i = load i32, ptr %tidp.i35.i, align 4
  %76 = add i32 %tid.i36.i, -1
  %77 = icmp ult i32 %76, 63
  br i1 %77, label %lookup_desc.i38.i, label %skip_dtor.i37.i

lookup_desc.i38.i:                                ; preds = %do_free.i34.i
  %idx.i39.i = zext nneg i32 %tid.i36.i to i64
  %slot.i40.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i39.i
  %desc.i41.i = load ptr, ptr %slot.i40.i, align 8
  %78 = icmp eq ptr %desc.i41.i, null
  br i1 %78, label %skip_dtor.i37.i, label %read_dtor.i42.i

read_dtor.i42.i:                                  ; preds = %lookup_desc.i38.i
  %dtorp.i43.i = getelementptr inbounds nuw i8, ptr %desc.i41.i, i64 16
  %dtor.i44.i = load ptr, ptr %dtorp.i43.i, align 8
  %79 = icmp eq ptr %dtor.i44.i, null
  br i1 %79, label %skip_dtor.i37.i, label %call_dtor.i45.i

call_dtor.i45.i:                                  ; preds = %read_dtor.i42.i
  tail call void %dtor.i44.i(ptr nonnull %42)
  br label %skip_dtor.i37.i

skip_dtor.i37.i:                                  ; preds = %call_dtor.i45.i, %read_dtor.i42.i, %lookup_desc.i38.i, %do_free.i34.i
  tail call void @free(ptr %hdr.i31.i)
  br label %bucle_arc_release.exit46.i

bucle_arc_release.exit46.i:                       ; preds = %skip_dtor.i37.i, %bucle_arc_release.exit.i
  %hdr.i47.i = getelementptr i8, ptr %27, i64 -16
  %rc.i48.i = load i64, ptr %hdr.i47.i, align 8
  %rc1.i49.i = add i64 %rc.i48.i, -1
  store i64 %rc1.i49.i, ptr %hdr.i47.i, align 8
  %80 = icmp eq i64 %rc1.i49.i, 0
  br i1 %80, label %do_free.i50.i, label %__bucle.src.12.first_unseen.exit

do_free.i50.i:                                    ; preds = %bucle_arc_release.exit46.i
  %tidp.i51.i = getelementptr i8, ptr %27, i64 -8
  %tid.i52.i = load i32, ptr %tidp.i51.i, align 8
  %81 = add i32 %tid.i52.i, -1
  %82 = icmp ult i32 %81, 63
  br i1 %82, label %lookup_desc.i54.i, label %skip_dtor.i53.i

lookup_desc.i54.i:                                ; preds = %do_free.i50.i
  %idx.i55.i = zext nneg i32 %tid.i52.i to i64
  %slot.i56.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i55.i
  %desc.i57.i = load ptr, ptr %slot.i56.i, align 8
  %83 = icmp eq ptr %desc.i57.i, null
  br i1 %83, label %skip_dtor.i53.i, label %read_dtor.i58.i

read_dtor.i58.i:                                  ; preds = %lookup_desc.i54.i
  %dtorp.i59.i = getelementptr inbounds nuw i8, ptr %desc.i57.i, i64 16
  %dtor.i60.i = load ptr, ptr %dtorp.i59.i, align 8
  %84 = icmp eq ptr %dtor.i60.i, null
  br i1 %84, label %skip_dtor.i53.i, label %call_dtor.i61.i

call_dtor.i61.i:                                  ; preds = %read_dtor.i58.i
  tail call void %dtor.i60.i(ptr nonnull %27)
  br label %skip_dtor.i53.i

skip_dtor.i53.i:                                  ; preds = %call_dtor.i61.i, %read_dtor.i58.i, %lookup_desc.i54.i, %do_free.i50.i
  tail call void @free(ptr %hdr.i47.i)
  br label %__bucle.src.12.first_unseen.exit

if.then10.i:                                      ; preds = %buchar_dynarray_addr1.exit.i
  store ptr %28, ptr %1, align 8
  %85 = load i64, ptr %45, align 8, !tbaa !26
  %86 = add i64 %85, 1
  %87 = load i64, ptr %46, align 8, !tbaa !27
  %88 = icmp slt i64 %87, %86
  br i1 %88, label %89, label %90

89:                                               ; preds = %if.then10.i
  tail call fastcc void @list_grow(ptr noundef nonnull %42, i64 noundef %86) #31
  br label %90

90:                                               ; preds = %89, %if.then10.i
  %91 = load ptr, ptr %42, align 8, !tbaa !28
  %92 = load i64, ptr %47, align 8, !tbaa !29
  %93 = mul i64 %92, %85
  %94 = getelementptr inbounds i8, ptr %91, i64 %93
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %94, ptr nonnull readonly align 8 %1, i64 %92, i1 false)
  %95 = load ptr, ptr %43, align 8, !tbaa !22
  %.not.i.i.i = icmp eq ptr %95, null
  br i1 %.not.i.i.i, label %buchar_list_append.exit.i, label %do.i.i.i

do.i.i.i:                                         ; preds = %90
  tail call void %95(i64 0, ptr %94) #32
  br label %buchar_list_append.exit.i

buchar_list_append.exit.i:                        ; preds = %do.i.i.i, %90
  store i64 %86, ptr %45, align 8, !tbaa !26
  br label %if.merge11.i

if.merge11.i:                                     ; preds = %buchar_list_append.exit.i, %buchar_dynarray_addr1.exit.i
  %96 = add nuw nsw i64 %.066.i, 1
  %exitcond77.not.i = icmp eq i64 %96, 64
  br i1 %exitcond77.not.i, label %for.exit9.i, label %for.body7.i

for.body1.postloop.i:                             ; preds = %for.body1.postloop.i.preheader, %if.merge5.postloop.i
  %.02865.postloop.i = phi i64 [ %111, %if.merge5.postloop.i ], [ %.02865.postloop.i.ph, %for.body1.postloop.i.preheader ]
  %97 = icmp slt i64 %.02865.postloop.i, %31
  br i1 %97, label %buchar_dynarray_at1.exit.postloop.i, label %.loopexit.i

buchar_dynarray_at1.exit.postloop.i:              ; preds = %for.body1.postloop.i
  %98 = shl nuw nsw i64 %.02865.postloop.i, 3
  %99 = getelementptr inbounds nuw i8, ptr %29, i64 %98
  %100 = load i64, ptr %99, align 4, !tbaa !32
  %101 = icmp eq i64 %100, 0
  br i1 %101, label %buchar_dynarray_at1.exit30.postloop.i, label %if.merge5.postloop.i

buchar_dynarray_at1.exit30.postloop.i:            ; preds = %buchar_dynarray_at1.exit.postloop.i
  store i64 1, ptr %99, align 4, !tbaa !32
  %102 = load i64, ptr %32, align 8, !tbaa !26
  %103 = add i64 %102, 1
  %104 = load i64, ptr %33, align 8, !tbaa !27
  %105 = icmp slt i64 %104, %103
  br i1 %105, label %106, label %buchar_list_append_slot.exit.postloop.i

106:                                              ; preds = %buchar_dynarray_at1.exit30.postloop.i
  tail call fastcc void @list_grow(ptr noundef nonnull %28, i64 noundef %103) #31
  br label %buchar_list_append_slot.exit.postloop.i

buchar_list_append_slot.exit.postloop.i:          ; preds = %106, %buchar_dynarray_at1.exit30.postloop.i
  store i64 %103, ptr %32, align 8, !tbaa !26
  %107 = load ptr, ptr %28, align 8, !tbaa !28
  %108 = load i64, ptr %34, align 8, !tbaa !29
  %109 = mul i64 %108, %102
  %110 = getelementptr inbounds i8, ptr %107, i64 %109
  store i64 %.02865.postloop.i, ptr %110, align 4, !tbaa !32
  br label %if.merge5.postloop.i

if.merge5.postloop.i:                             ; preds = %buchar_list_append_slot.exit.postloop.i, %buchar_dynarray_at1.exit.postloop.i
  %111 = add nuw nsw i64 %.02865.postloop.i, 1
  %112 = icmp samesign ult i64 %.02865.postloop.i, 63
  br i1 %112, label %for.body1.postloop.i, label %for.exit3.i, !llvm.loop !34, !loop_constrainer.loop.clone !39

__bucle.src.12.first_unseen.exit:                 ; preds = %bucle_arc_release.exit46.i, %skip_dtor.i53.i
  call void @llvm.lifetime.end.p0(ptr nonnull %0)
  call void @llvm.lifetime.end.p0(ptr nonnull %1)
  %113 = load ptr, ptr @__bucle.src.6.labels, align 8
  %114 = getelementptr inbounds nuw i8, ptr %113, i64 8
  %115 = load i64, ptr %114, align 8, !tbaa !26
  %116 = icmp sgt i64 %115, 0
  br i1 %116, label %buchar_list_addr.exit, label %117

117:                                              ; preds = %__bucle.src.12.first_unseen.exit
  tail call fastcc void @buchar_list_oob(i64 noundef 0, i64 noundef %115)
  unreachable

buchar_list_addr.exit:                            ; preds = %__bucle.src.12.first_unseen.exit
  %118 = add i64 %69, %68
  %119 = load ptr, ptr %113, align 8, !tbaa !28
  %120 = load ptr, ptr %119, align 8
  %121 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.118, i64 noundef %118) #32
  %putchar.i = tail call i32 @putchar(i32 32)
  %122 = getelementptr inbounds nuw i8, ptr %120, i64 16
  %123 = load ptr, ptr %122, align 8, !tbaa !40
  %124 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.117, ptr noundef %123) #32
  %putchar.i1 = tail call i32 @putchar(i32 10)
  %125 = load ptr, ptr @__bucle.src.6.labels, align 8
  %126 = icmp eq ptr %125, null
  br i1 %126, label %bucle_arc_release.exit17, label %do_release.i

do_release.i:                                     ; preds = %buchar_list_addr.exit
  %hdr.i2 = getelementptr i8, ptr %125, i64 -16
  %rc.i3 = load i64, ptr %hdr.i2, align 4
  %rc1.i4 = add i64 %rc.i3, -1
  store i64 %rc1.i4, ptr %hdr.i2, align 4
  %127 = icmp eq i64 %rc1.i4, 0
  br i1 %127, label %do_free.i5, label %bucle_arc_release.exit17

do_free.i5:                                       ; preds = %do_release.i
  %tidp.i6 = getelementptr i8, ptr %125, i64 -8
  %tid.i7 = load i32, ptr %tidp.i6, align 4
  %128 = add i32 %tid.i7, -1
  %129 = icmp ult i32 %128, 63
  br i1 %129, label %lookup_desc.i9, label %skip_dtor.i8

lookup_desc.i9:                                   ; preds = %do_free.i5
  %idx.i10 = zext nneg i32 %tid.i7 to i64
  %slot.i11 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i10
  %desc.i12 = load ptr, ptr %slot.i11, align 8
  %130 = icmp eq ptr %desc.i12, null
  br i1 %130, label %skip_dtor.i8, label %read_dtor.i13

read_dtor.i13:                                    ; preds = %lookup_desc.i9
  %dtorp.i14 = getelementptr inbounds nuw i8, ptr %desc.i12, i64 16
  %dtor.i15 = load ptr, ptr %dtorp.i14, align 8
  %131 = icmp eq ptr %dtor.i15, null
  br i1 %131, label %skip_dtor.i8, label %call_dtor.i16

call_dtor.i16:                                    ; preds = %read_dtor.i13
  tail call void %dtor.i15(ptr nonnull %125)
  br label %skip_dtor.i8

skip_dtor.i8:                                     ; preds = %call_dtor.i16, %read_dtor.i13, %lookup_desc.i9, %do_free.i5
  tail call void @free(ptr %hdr.i2)
  br label %bucle_arc_release.exit17

bucle_arc_release.exit17:                         ; preds = %buchar_list_addr.exit, %do_release.i, %skip_dtor.i8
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
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.118, i64 noundef %0) #32
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_f64_noeol(double noundef %0) local_unnamed_addr #3 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.135, double noundef %0) #32
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_sep() local_unnamed_addr #3 {
  %putchar = tail call i32 @putchar(i32 32)
  ret void
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smax.i64(i64, i64) #4

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #5

; Function Attrs: mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define internal void @buchar_string_arc_destructor(ptr noundef readonly captures(none) %0) #6 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !40
  tail call void @free(ptr noundef %3)
  ret void
}

; Function Attrs: mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local void @free(ptr allocptr noundef captures(none)) local_unnamed_addr #7

; Function Attrs: nofree nounwind uwtable
define dso_local range(i32 0, 64) i32 @bucle_arc_register_type(ptr noundef %0) local_unnamed_addr #8 {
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
declare i64 @llvm.umax.i64(i64, i64) #4

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #10

; Function Attrs: nofree nounwind uwtable
define dso_local noundef nonnull ptr @buchar_string_from_literal(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #8 {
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.40) #32
  unreachable

19:                                               ; preds = %bucle_arc_alloc.exit.i
  %20 = getelementptr i8, ptr %hdr.i.i, i64 24
  store i64 %1, ptr %20, align 8, !tbaa !43
  %21 = add i64 %1, 1
  %22 = icmp slt i64 %21, 0
  br i1 %22, label %23, label %24

23:                                               ; preds = %19
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.40, i64 noundef %21) #32
  unreachable

24:                                               ; preds = %19
  %25 = tail call i64 @llvm.umax.i64(i64 %21, i64 1)
  %26 = tail call ptr @malloc(i64 noundef %25) #33
  %27 = icmp eq ptr %26, null
  br i1 %27, label %28, label %buchar_string_alloc.exit

28:                                               ; preds = %24
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.40) #32
  unreachable

buchar_string_alloc.exit:                         ; preds = %24
  %29 = getelementptr i8, ptr %hdr.i.i, i64 32
  store ptr %26, ptr %29, align 8, !tbaa !40
  store i8 0, ptr %26, align 1, !tbaa !44
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %26, ptr align 1 %0, i64 %1, i1 false)
  %30 = getelementptr inbounds i8, ptr %26, i64 %1
  store i8 0, ptr %30, align 1, !tbaa !44
  store i64 %1, ptr %payload.i.i, align 8, !tbaa !45
  ret ptr %payload.i.i
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #11

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i64 0, 2) i64 @buchar_string_eq(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #12 {
  %3 = load i64, ptr %0, align 8, !tbaa !45
  %4 = load i64, ptr %1, align 8, !tbaa !45
  %5 = icmp eq i64 %3, %4
  br i1 %5, label %6, label %14

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %8 = load ptr, ptr %7, align 8, !tbaa !40
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %10 = load ptr, ptr %9, align 8, !tbaa !40
  %11 = tail call i32 @memcmp(ptr noundef %8, ptr noundef %10, i64 noundef %3)
  %12 = icmp eq i32 %11, 0
  %13 = zext i1 %12 to i64
  br label %14

14:                                               ; preds = %2, %6
  %15 = phi i64 [ %13, %6 ], [ 0, %2 ]
  ret i64 %15
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare dso_local i32 @memcmp(ptr noundef captures(none), ptr noundef captures(none), i64 noundef) local_unnamed_addr #13

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write)
declare void @llvm.assume(i1 noundef) #14

; Function Attrs: mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @realloc(ptr allocptr noundef captures(none), i64 noundef) local_unnamed_addr #15

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_string_noeol(ptr noundef readonly captures(none) %0) local_unnamed_addr #3 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !40
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.117, ptr noundef %3) #32
  ret void
}

; Function Attrs: nounwind uwtable
define internal void @buchar_dynarray_arc_destructor(ptr noundef readonly %0) #16 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %3 = load ptr, ptr %2, align 8, !tbaa !30
  %4 = load ptr, ptr %0, align 8, !tbaa !30
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %6 = load i64, ptr %5, align 8, !tbaa !31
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
  %18 = load i64, ptr %17, align 8, !tbaa !31
  %19 = mul i64 %18, %16
  %20 = getelementptr inbounds nuw i8, ptr %17, i64 8
  %21 = load i64, ptr %20, align 8, !tbaa !31
  %22 = mul i64 %19, %21
  %23 = getelementptr inbounds nuw i8, ptr %17, i64 16
  %24 = load i64, ptr %23, align 8, !tbaa !31
  %25 = mul i64 %22, %24
  %26 = getelementptr inbounds nuw i8, ptr %17, i64 24
  %27 = load i64, ptr %26, align 8, !tbaa !31
  %28 = mul i64 %25, %27
  %29 = getelementptr inbounds nuw i8, ptr %17, i64 32
  %30 = load i64, ptr %29, align 8, !tbaa !31
  %31 = mul i64 %28, %30
  %32 = getelementptr inbounds nuw i8, ptr %17, i64 40
  %33 = load i64, ptr %32, align 8, !tbaa !31
  %34 = mul i64 %31, %33
  %35 = getelementptr inbounds nuw i8, ptr %17, i64 48
  %36 = load i64, ptr %35, align 8, !tbaa !31
  %37 = mul i64 %34, %36
  %38 = getelementptr inbounds nuw i8, ptr %17, i64 56
  %39 = load i64, ptr %38, align 8, !tbaa !31
  %40 = mul i64 %37, %39
  %41 = add nuw nsw i64 %15, 8
  %42 = icmp eq i64 %41, %13
  br i1 %42, label %43, label %14, !llvm.loop !46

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
  %54 = load i64, ptr %53, align 8, !tbaa !31
  %55 = mul i64 %54, %51
  %56 = add nuw nsw i64 %50, 1
  %57 = add nuw nsw i64 %52, 1
  %58 = icmp eq i64 %57, %10
  br i1 %58, label %.loopexit, label %49, !llvm.loop !51

.loopexit:                                        ; preds = %49, %43, %1
  %59 = phi i64 [ 1, %1 ], [ %40, %43 ], [ %55, %49 ]
  %60 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %61 = load i64, ptr %60, align 8, !tbaa !31
  %.not.i = icmp ne ptr %3, null
  %62 = icmp sgt i64 %59, 0
  %or.cond.i = and i1 %.not.i, %62
  br i1 %or.cond.i, label %body.i, label %buchar_arc_elems_release_n.exit

body.i:                                           ; preds = %.loopexit, %body.i
  %j1.i = phi i64 [ %64, %body.i ], [ 0, %.loopexit ]
  %63 = mul i64 %j1.i, %61
  %slot.i = getelementptr i8, ptr %4, i64 %63
  tail call void %3(i64 2, ptr %slot.i) #32
  %64 = add nuw nsw i64 %j1.i, 1
  %exitcond.not.i = icmp eq i64 %64, %59
  br i1 %exitcond.not.i, label %buchar_arc_elems_release_n.exit.loopexit, label %body.i

buchar_arc_elems_release_n.exit.loopexit:         ; preds = %body.i
  %.pre = load ptr, ptr %0, align 8, !tbaa !30
  %.pre8 = load i64, ptr %5, align 8, !tbaa !31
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

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare ptr @llvm.ptrmask.p0.i64(ptr, i64) #4

; Function Attrs: nounwind uwtable
define internal void @buchar_list_arc_destructor(ptr noundef readonly captures(none) %0) #16 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %3 = load ptr, ptr %2, align 8, !tbaa !22
  %4 = load ptr, ptr %0, align 8, !tbaa !28
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %6 = load i64, ptr %5, align 8, !tbaa !26
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %8 = load i64, ptr %7, align 8, !tbaa !29
  %.not.i = icmp ne ptr %3, null
  %9 = icmp sgt i64 %6, 0
  %or.cond.i = and i1 %.not.i, %9
  br i1 %or.cond.i, label %body.i, label %buchar_arc_elems_release_n.exit

body.i:                                           ; preds = %1, %body.i
  %j1.i = phi i64 [ %11, %body.i ], [ 0, %1 ]
  %10 = mul i64 %j1.i, %8
  %slot.i = getelementptr i8, ptr %4, i64 %10
  tail call void %3(i64 2, ptr %slot.i) #32
  %11 = add nuw nsw i64 %j1.i, 1
  %exitcond.not.i = icmp eq i64 %11, %6
  br i1 %exitcond.not.i, label %buchar_arc_elems_release_n.exit.loopexit, label %body.i

buchar_arc_elems_release_n.exit.loopexit:         ; preds = %body.i
  %.pre = load ptr, ptr %0, align 8, !tbaa !28
  br label %buchar_arc_elems_release_n.exit

buchar_arc_elems_release_n.exit:                  ; preds = %buchar_arc_elems_release_n.exit.loopexit, %1
  %12 = phi ptr [ %.pre, %buchar_arc_elems_release_n.exit.loopexit ], [ %4, %1 ]
  tail call void @free(ptr noundef %12)
  ret void
}

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, argmem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias noundef ptr @bucle_arc_alloc_zeroed(i32 noundef %0, i64 noundef %1) local_unnamed_addr #17 {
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
define dso_local nonnull ptr @buchar_dynarray_new_shaped(i64 noundef %0, i64 noundef %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #8 {
  %4 = icmp sgt i64 %0, 0
  br i1 %4, label %.preheader15, label %.loopexit14

5:                                                ; preds = %20
  %6 = icmp eq i32 %15, 0
  br i1 %6, label %36, label %.loopexit14

.preheader:                                       ; preds = %32, %34
  %7 = phi i64 [ %35, %34 ], [ %33, %32 ]
  %8 = getelementptr inbounds nuw i64, ptr %2, i64 %7
  %9 = load i64, ptr %8, align 8, !tbaa !32
  %10 = icmp sgt i64 %9, -1
  br i1 %10, label %12, label %.loopexit12

.loopexit12:                                      ; preds = %.preheader15, %.preheader
  %11 = phi i64 [ %9, %.preheader ], [ %28, %.preheader15 ]
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.62, i64 noundef %11) #32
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.62) #32
  unreachable

20:                                               ; preds = %.loopexit13
  %21 = extractvalue { i64, i1 } %17, 0
  %22 = add nuw nsw i64 %14, 1
  %23 = icmp eq i64 %22, %0
  br i1 %23, label %5, label %.preheader15, !llvm.loop !52

.preheader15:                                     ; preds = %3, %20
  %24 = phi i64 [ %21, %20 ], [ 1, %3 ]
  %25 = phi i64 [ %22, %20 ], [ 0, %3 ]
  %26 = phi i32 [ %15, %20 ], [ 0, %3 ]
  %27 = getelementptr inbounds nuw i64, ptr %2, i64 %25
  %28 = load i64, ptr %27, align 8, !tbaa !32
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
  br i1 %.not.not.not, label %.loopexit14, label %.preheader, !llvm.loop !53

36:                                               ; preds = %5
  %37 = icmp slt i64 %21, 0
  br i1 %37, label %38, label %.loopexit14

38:                                               ; preds = %36
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.62, i64 noundef %21) #32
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
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.62, i64 noundef %39) #32
  unreachable

45:                                               ; preds = %.loopexit14, %41
  %46 = mul i64 %39, %1
  %47 = tail call i64 @llvm.umax.i64(i64 %46, i64 1)
  %48 = shl i64 %0, 3
  %49 = sub i64 9223372036854775736, %48
  %50 = icmp ugt i64 %47, %49
  br i1 %50, label %51, label %52

51:                                               ; preds = %45
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.62, i64 noundef %39) #32
  unreachable

52:                                               ; preds = %45
  %53 = load i32, ptr @kBucharDynArrayTypeId, align 4, !tbaa !13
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
  store i32 %count.i.i, ptr @kBucharDynArrayTypeId, align 4, !tbaa !13
  br label %59

59:                                               ; preds = %bucle_arc_register_type.exit.i, %52
  %60 = phi i32 [ %53, %52 ], [ %count.i.i, %bucle_arc_register_type.exit.i ]
  %61 = icmp sgt i64 %47, %49
  br i1 %61, label %62, label %63

62:                                               ; preds = %59
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.62, i64 noundef range(i64 1, 0) %47) #32
  unreachable

63:                                               ; preds = %59
  %64 = add i64 %48, 71
  %65 = add i64 %64, %47
  %66 = icmp slt i64 %65, 0
  br i1 %66, label %67, label %68

67:                                               ; preds = %63
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.62, i64 noundef %65) #32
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.62) #32
  unreachable

dynarray_alloc.exit:                              ; preds = %bucle_arc_alloc_zeroed.exit.i
  %78 = getelementptr i8, ptr %hdr.i.i, i64 24
  store i64 %0, ptr %78, align 8, !tbaa !31
  %79 = getelementptr i8, ptr %hdr.i.i, i64 40
  store i64 %1, ptr %79, align 8, !tbaa !31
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
  %89 = load <2 x i64>, ptr %87, align 8, !tbaa !32
  %90 = load <2 x i64>, ptr %88, align 8, !tbaa !32
  %91 = getelementptr inbounds nuw i64, ptr %81, i64 %86
  %92 = getelementptr inbounds nuw i8, ptr %91, i64 16
  store <2 x i64> %89, ptr %91, align 8, !tbaa !31
  store <2 x i64> %90, ptr %92, align 8, !tbaa !31
  %93 = add nuw nsw i64 %86, 4
  %94 = icmp eq i64 %93, %84
  br i1 %94, label %95, label %85, !llvm.loop !55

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
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 8 %scevgep, ptr align 8 %scevgep78, i64 %100, i1 false), !tbaa !44
  %.pre = load i64, ptr %78, align 8, !tbaa !31
  %.pre79 = shl i64 %.pre, 3
  br label %.loopexit

.loopexit:                                        ; preds = %.loopexit.loopexit, %95, %dynarray_alloc.exit
  %.pre-phi = phi i64 [ %.pre79, %.loopexit.loopexit ], [ %48, %95 ], [ %48, %dynarray_alloc.exit ]
  %101 = getelementptr i8, ptr %payload.i.i, i64 %.pre-phi
  %102 = getelementptr i8, ptr %101, i64 71
  %103 = tail call align 32 ptr @llvm.ptrmask.p0.i64(ptr readonly %102, i64 -32)
  store ptr %103, ptr %payload.i.i, align 8, !tbaa !30
  %104 = getelementptr i8, ptr %hdr.i.i, i64 32
  store i64 %39, ptr %104, align 8, !tbaa !31
  ret ptr %payload.i.i
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare { i64, i1 } @llvm.smul.with.overflow.i64(i64, i64) #4

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare { i64, i1 } @llvm.umul.with.overflow.i64(i64, i64) #4

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @buchar_dynarray_dimension_or(ptr noundef readonly captures(address_is_null) %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #18 {
  %4 = icmp eq ptr %0, null
  br i1 %4, label %9, label %5

5:                                                ; preds = %3
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %7 = getelementptr inbounds i64, ptr %6, i64 %1
  %8 = load i64, ptr %7, align 8, !tbaa !31
  br label %9

9:                                                ; preds = %3, %5
  %10 = phi i64 [ %8, %5 ], [ %2, %3 ]
  ret i64 %10
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #19

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @calloc(i64 noundef, i64 noundef) local_unnamed_addr #20

; Function Attrs: cold nofree noreturn nounwind uwtable
define internal fastcc void @buchar_dynarray_oob(i64 noundef %0, i64 noundef %1) unnamed_addr #21 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.117, ptr noundef nonnull @.str.2.64) #32
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.118, i64 noundef %0) #32
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.117, ptr noundef nonnull @.str.3.65) #32
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.118, i64 noundef %1) #32
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.140)
  tail call void @exit(i32 noundef 1) #34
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
  %10 = load ptr, ptr %0, align 8, !tbaa !30
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %12 = load i64, ptr %11, align 8, !tbaa !31
  %13 = mul i64 %12, %1
  %14 = getelementptr inbounds i8, ptr %10, i64 %13
  ret ptr %14
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local ptr @buchar_dynarray_data(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #18 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %5, label %3

3:                                                ; preds = %1
  %4 = load ptr, ptr %0, align 8, !tbaa !30
  br label %5

5:                                                ; preds = %1, %3
  %6 = phi ptr [ %4, %3 ], [ null, %1 ]
  ret ptr %6
}

; Function Attrs: nofree nounwind uwtable
define dso_local ptr @buchar_dynarray_at1(ptr noundef readnone captures(ret: address, provenance) %0, i64 noundef %1, i64 noundef %2, i64 noundef %3) local_unnamed_addr #3 {
  %5 = icmp sgt i64 %1, -1
  %6 = icmp slt i64 %1, %2
  %7 = and i1 %5, %6
  br i1 %7, label %8, label %11

8:                                                ; preds = %4
  %9 = mul i64 %3, %1
  %10 = getelementptr inbounds i8, ptr %0, i64 %9
  ret ptr %10

11:                                               ; preds = %4
  tail call fastcc void @buchar_dynarray_oob(i64 noundef %1, i64 noundef %2)
  unreachable
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @bucle_arc_refcount(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #22 {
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
define dso_local nonnull ptr @buchar_list_new(i64 noundef %0) local_unnamed_addr #8 {
  %2 = load i32, ptr @kBucharListTypeId, align 4, !tbaa !13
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
  store i32 %count.i2.pre, ptr @kBucharListTypeId, align 4, !tbaa !13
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
  %hdr.i = tail call ptr @malloc(i64 %total.i)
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.7.69) #32
  unreachable

18:                                               ; preds = %bucle_arc_alloc.exit
  %19 = getelementptr i8, ptr %hdr.i, i64 40
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %payload.i, i8 0, i64 24, i1 false)
  store i64 %0, ptr %19, align 8, !tbaa !29
  %20 = getelementptr i8, ptr %hdr.i, i64 48
  store ptr null, ptr %20, align 8, !tbaa !22
  ret ptr %payload.i
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @buchar_list_len(ptr noundef readonly captures(none) %0) local_unnamed_addr #18 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %3 = load i64, ptr %2, align 8, !tbaa !26
  ret i64 %3
}

; Function Attrs: cold noinline nounwind optsize uwtable
define internal fastcc void @list_grow(ptr noundef captures(none) %0, i64 noundef %1) unnamed_addr #23 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %4 = load i64, ptr %3, align 8, !tbaa !27
  %5 = tail call i64 @llvm.smax.i64(i64 %4, i64 4)
  br label %6

6:                                                ; preds = %6, %2
  %7 = phi i64 [ %5, %2 ], [ %9, %6 ]
  %8 = icmp slt i64 %7, %1
  %9 = shl i64 %7, 1
  br i1 %8, label %6, label %10, !llvm.loop !57

10:                                               ; preds = %6
  %11 = load ptr, ptr %0, align 8, !tbaa !28
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %13 = load i64, ptr %12, align 8, !tbaa !29
  %14 = icmp slt i64 %7, 0
  br i1 %14, label %15, label %16

15:                                               ; preds = %10
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.23.85, i64 noundef %7) #32
  unreachable

16:                                               ; preds = %10
  %17 = icmp eq i64 %13, 0
  br i1 %17, label %22, label %18

18:                                               ; preds = %16
  %19 = tail call { i64, i1 } @llvm.umul.with.overflow.i64(i64 %13, i64 %7)
  %20 = extractvalue { i64, i1 } %19, 1
  br i1 %20, label %21, label %22

21:                                               ; preds = %18
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.23.85, i64 noundef %7) #32
  unreachable

22:                                               ; preds = %18, %16
  %23 = mul i64 %13, %7
  %24 = tail call i64 @llvm.umax.i64(i64 %23, i64 1)
  %25 = tail call ptr @realloc(ptr noundef %11, i64 noundef %24) #35
  %26 = icmp eq ptr %25, null
  br i1 %26, label %27, label %28

27:                                               ; preds = %22
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.23.85) #32
  unreachable

28:                                               ; preds = %22
  store ptr %25, ptr %0, align 8, !tbaa !28
  store i64 %7, ptr %3, align 8, !tbaa !27
  ret void
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define internal fastcc void @buchar_list_oob(i64 noundef %0, i64 noundef %1) unnamed_addr #21 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.117, ptr noundef nonnull @.str.8.70) #32
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.118, i64 noundef %0) #32
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.117, ptr noundef nonnull @.str.3.65) #32
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.118, i64 noundef %1) #32
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.140)
  tail call void @exit(i32 noundef 1) #34
  unreachable
}

; Function Attrs: nofree nounwind uwtable
define dso_local ptr @buchar_list_addr(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #3 {
  %3 = icmp sgt i64 %1, -1
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %5 = load i64, ptr %4, align 8, !tbaa !26
  %6 = icmp slt i64 %1, %5
  %7 = select i1 %3, i1 %6, i1 false
  br i1 %7, label %9, label %8

8:                                                ; preds = %2
  tail call fastcc void @buchar_list_oob(i64 noundef %1, i64 noundef %5)
  unreachable

9:                                                ; preds = %2
  %10 = load ptr, ptr %0, align 8, !tbaa !28
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %12 = load i64, ptr %11, align 8, !tbaa !29
  %13 = mul i64 %12, %1
  %14 = getelementptr inbounds i8, ptr %10, i64 %13
  ret ptr %14
}

; Function Attrs: nounwind uwtable
define dso_local void @buchar_list_append(ptr noundef captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #16 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load i64, ptr %3, align 8, !tbaa !26
  %5 = add i64 %4, 1
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %7 = load i64, ptr %6, align 8, !tbaa !27
  %8 = icmp slt i64 %7, %5
  br i1 %8, label %9, label %10

9:                                                ; preds = %2
  tail call fastcc void @list_grow(ptr noundef nonnull %0, i64 noundef %5) #31
  br label %10

10:                                               ; preds = %2, %9
  %11 = load ptr, ptr %0, align 8, !tbaa !28
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %13 = load i64, ptr %12, align 8, !tbaa !29
  %14 = mul i64 %13, %4
  %15 = getelementptr inbounds i8, ptr %11, i64 %14
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %15, ptr align 1 %1, i64 %13, i1 false)
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %17 = load ptr, ptr %16, align 8, !tbaa !22
  %.not.i = icmp eq ptr %17, null
  br i1 %.not.i, label %buchar_arc_elem_copyin.exit, label %do.i

do.i:                                             ; preds = %10
  tail call void %17(i64 0, ptr %15) #32
  br label %buchar_arc_elem_copyin.exit

buchar_arc_elem_copyin.exit:                      ; preds = %10, %do.i
  store i64 %5, ptr %3, align 8, !tbaa !26
  ret void
}

; Function Attrs: nounwind uwtable
define dso_local ptr @buchar_list_append_slot(ptr noundef captures(none) %0) local_unnamed_addr #24 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %3 = load i64, ptr %2, align 8, !tbaa !26
  %4 = add i64 %3, 1
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %6 = load i64, ptr %5, align 8, !tbaa !27
  %7 = icmp slt i64 %6, %4
  br i1 %7, label %8, label %9

8:                                                ; preds = %1
  tail call fastcc void @list_grow(ptr noundef nonnull %0, i64 noundef %4) #31
  br label %9

9:                                                ; preds = %1, %8
  store i64 %4, ptr %2, align 8, !tbaa !26
  %10 = load ptr, ptr %0, align 8, !tbaa !28
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %12 = load i64, ptr %11, align 8, !tbaa !29
  %13 = mul i64 %12, %3
  %14 = getelementptr inbounds i8, ptr %10, i64 %13
  ret ptr %14
}

; Function Attrs: uwtable
define internal void @buchar_elem_witness_string(i64 noundef %0, ptr noundef captures(none) %1) #25 {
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
define internal void @buchar_elem_witness_list(i64 noundef %0, ptr noundef captures(none) %1) #25 {
entry:
  %p = load ptr, ptr %1, align 8
  switch i64 %0, label %ret [
    i64 0, label %copyin
    i64 1, label %retain
    i64 2, label %destroy
  ]

copyin:                                           ; preds = %entry
  %2 = getelementptr inbounds nuw i8, ptr %p, i64 24
  %3 = load i64, ptr %2, align 8, !tbaa !29
  %4 = getelementptr inbounds nuw i8, ptr %p, i64 8
  %5 = load i64, ptr %4, align 8, !tbaa !26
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.7.69) #32
  unreachable

22:                                               ; preds = %bucle_arc_alloc.exit.i
  %23 = getelementptr i8, ptr %hdr.i.i, i64 40
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %payload.i.i, i8 0, i64 24, i1 false)
  store i64 %3, ptr %23, align 8, !tbaa !29
  %24 = getelementptr i8, ptr %hdr.i.i, i64 48
  %25 = getelementptr inbounds nuw i8, ptr %p, i64 32
  %26 = load ptr, ptr %25, align 8, !tbaa !22
  store ptr %26, ptr %24, align 8, !tbaa !22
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
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.10.72, i64 noundef %5) #32
  unreachable

35:                                               ; preds = %31, %28
  %36 = tail call i64 @llvm.umax.i64(i64 %29, i64 1)
  %37 = tail call ptr @malloc(i64 noundef %36) #33
  %38 = icmp eq ptr %37, null
  br i1 %38, label %39, label %40

39:                                               ; preds = %35
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.10.72) #32
  unreachable

40:                                               ; preds = %35
  %41 = load ptr, ptr %p, align 8, !tbaa !28
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %37, ptr align 1 %41, i64 %29, i1 false)
  store ptr %37, ptr %payload.i.i, align 8, !tbaa !28
  %42 = getelementptr i8, ptr %hdr.i.i, i64 24
  store i64 %5, ptr %42, align 8, !tbaa !26
  %43 = getelementptr i8, ptr %hdr.i.i, i64 32
  store i64 %5, ptr %43, align 8, !tbaa !27
  %.not.i.i = icmp eq ptr %26, null
  br i1 %.not.i.i, label %buchar_list_clone.exit, label %body.i.i

body.i.i:                                         ; preds = %40, %body.i.i
  %j1.i.i = phi i64 [ %45, %body.i.i ], [ 0, %40 ]
  %44 = mul i64 %j1.i.i, %3
  %slot.i8.i = getelementptr i8, ptr %37, i64 %44
  tail call void %26(i64 0, ptr %slot.i8.i) #32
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

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: write) uwtable
define dso_local void @buchar_list_mark_string(ptr noundef writeonly captures(none) initializes((32, 40)) %0) local_unnamed_addr #26 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 32
  store ptr @buchar_elem_witness_string, ptr %2, align 8, !tbaa !22
  ret void
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: write) uwtable
define dso_local void @buchar_list_mark_list(ptr noundef writeonly captures(none) initializes((32, 40)) %0) local_unnamed_addr #26 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 32
  store ptr @buchar_elem_witness_list, ptr %2, align 8, !tbaa !22
  ret void
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #21 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.117, ptr noundef nonnull @.str.112) #32
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.117, ptr noundef %0) #32
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.141)
  tail call void @exit(i32 noundef 1) #34
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #21 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.117, ptr noundef nonnull @.str.2.114) #32
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.117, ptr noundef %0) #32
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.117, ptr noundef nonnull @.str.3.115) #32
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.118, i64 noundef %1) #32
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.142)
  tail call void @exit(i32 noundef 1) #34
  unreachable
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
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

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i64 0, 2) i64 @buchar_variant_eq(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #12 {
  %3 = load i64, ptr %0, align 8, !tbaa !58
  %4 = load i64, ptr %1, align 8, !tbaa !58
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
  %9 = load i64, ptr %8, align 8, !tbaa !32
  %10 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %11 = load i64, ptr %10, align 8, !tbaa !32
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
  %33 = load i64, ptr %32, align 8, !tbaa !32
  %34 = inttoptr i64 %33 to ptr
  %35 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %36 = load i64, ptr %35, align 8, !tbaa !32
  %37 = inttoptr i64 %36 to ptr
  %38 = load i64, ptr %34, align 8, !tbaa !45
  %39 = load i64, ptr %37, align 8, !tbaa !45
  %40 = icmp eq i64 %38, %39
  br i1 %40, label %41, label %buchar_string_eq.exit

41:                                               ; preds = %31
  %42 = getelementptr inbounds nuw i8, ptr %34, i64 16
  %43 = load ptr, ptr %42, align 8, !tbaa !40
  %44 = getelementptr inbounds nuw i8, ptr %37, i64 16
  %45 = load ptr, ptr %44, align 8, !tbaa !40
  %46 = tail call i32 @memcmp(ptr noundef %43, ptr noundef %45, i64 noundef %38)
  %47 = icmp eq i32 %46, 0
  br label %buchar_string_eq.exit

buchar_string_eq.exit:                            ; preds = %41, %31, %6, %19, %25, %2, %13, %7
  %.shrunk = phi i1 [ false, %6 ], [ %30, %25 ], [ %12, %7 ], [ %18, %13 ], [ false, %2 ], [ false, %19 ], [ %47, %41 ], [ false, %31 ]
  %48 = zext i1 %.shrunk to i64
  ret i64 %48
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_complex_noeol(double noundef %0, double noundef %1) local_unnamed_addr #3 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.135, double noundef %0) #32
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.136, double noundef %1) #32
  %putchar = tail call i32 @putchar(i32 105)
  ret void
}

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #28

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #28

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smin.i64(i64, i64) #29

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umin.i64(i64, i64) #29

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #30

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #30

attributes #0 = { uwtable }
attributes #1 = { nofree nounwind uwtable }
attributes #2 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #3 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #4 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #5 = { nofree noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #6 = { mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #7 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #8 = { nofree nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #9 = { mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem0: none, target_mem1: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #10 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #11 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #12 = { mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #13 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: read) "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #14 = { mustprogress nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write) }
attributes #15 = { mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #16 = { nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #17 = { mustprogress nofree nounwind willreturn memory(readwrite, argmem: none, target_mem0: none, target_mem1: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #18 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #19 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #20 = { mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #21 = { cold nofree noreturn nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #22 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #23 = { cold noinline nounwind optsize uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #24 = { nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #25 = { uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #26 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: write) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #27 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable }
attributes #28 = { nofree nounwind }
attributes #29 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #30 = { nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #31 = { cold }
attributes #32 = { nounwind }
attributes #33 = { allocsize(0) }
attributes #34 = { cold noreturn nounwind }
attributes #35 = { allocsize(1) }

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
!22 = !{!23, !24, i64 32}
!23 = !{!"BucharList", !24, i64 0, !25, i64 8, !25, i64 16, !25, i64 24, !24, i64 32}
!24 = !{!"any pointer", !15, i64 0}
!25 = !{!"_BitInt(64)", !15, i64 0}
!26 = !{!23, !25, i64 8}
!27 = !{!23, !25, i64 16}
!28 = !{!23, !24, i64 0}
!29 = !{!23, !25, i64 24}
!30 = !{!24, !24, i64 0}
!31 = !{!25, !25, i64 0}
!32 = !{!33, !33, i64 0}
!33 = !{!"long long", !15, i64 0}
!34 = distinct !{!34, !35, !36, !37, !38}
!35 = !{!"llvm.loop.unroll.disable"}
!36 = !{!"llvm.loop.vectorize.enable", i1 false}
!37 = !{!"llvm.loop.licm_versioning.disable"}
!38 = !{!"llvm.loop.distribute.enable", i1 false}
!39 = !{}
!40 = !{!41, !42, i64 16}
!41 = !{!"BucleString", !33, i64 0, !33, i64 8, !42, i64 16}
!42 = !{!"p1 omnipotent char", !24, i64 0}
!43 = !{!41, !33, i64 8}
!44 = !{!15, !15, i64 0}
!45 = !{!41, !33, i64 0}
!46 = distinct !{!46, !47, !48, !49, !50}
!47 = !{!"llvm.loop.mustprogress"}
!48 = !{!"llvm.loop.vectorize.width", i32 1}
!49 = !{!"llvm.loop.interleave.count", i32 1}
!50 = !{!"llvm.loop.unroll.runtime.disable"}
!51 = distinct !{!51, !35, !48, !49}
!52 = distinct !{!52, !47, !48, !49, !50}
!53 = distinct !{!53, !47, !54, !48, !49, !50}
!54 = !{!"llvm.loop.peeled.count", i32 1}
!55 = distinct !{!55, !47, !56, !50}
!56 = !{!"llvm.loop.isvectorized", i32 1}
!57 = distinct !{!57, !47, !48, !49, !50}
!58 = !{!59, !33, i64 0}
!59 = !{!"BucharVariant", !33, i64 0, !15, i64 8}
