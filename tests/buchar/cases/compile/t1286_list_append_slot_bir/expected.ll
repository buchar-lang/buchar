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
  store ptr null, ptr @__bucle.src.6.labels, align 8
  %0 = alloca ptr, align 8
  %1 = tail call ptr @buchar_list_new(i64 8)
  %2 = getelementptr inbounds nuw i8, ptr %1, i64 32
  store ptr @buchar_elem_witness_string, ptr %2, align 8, !tbaa !22
  store ptr %1, ptr @__bucle.src.6.labels, align 8
  %3 = tail call ptr @buchar_string_from_literal(ptr nonnull @.str.lit.86, i64 4)
  %4 = load ptr, ptr @__bucle.src.6.labels, align 8
  store ptr %3, ptr %0, align 8
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 8
  %6 = load i64, ptr %5, align 8, !tbaa !26
  %7 = add i64 %6, 1
  %8 = getelementptr inbounds nuw i8, ptr %4, i64 16
  %9 = load i64, ptr %8, align 8, !tbaa !27
  %10 = icmp slt i64 %9, %7
  br i1 %10, label %11, label %12

11:                                               ; preds = %entry
  tail call fastcc void @list_grow(ptr noundef nonnull %4, i64 noundef %7) #30
  br label %12

12:                                               ; preds = %11, %entry
  %13 = load ptr, ptr %4, align 8, !tbaa !28
  %14 = getelementptr inbounds nuw i8, ptr %4, i64 24
  %15 = load i64, ptr %14, align 8, !tbaa !29
  %16 = mul i64 %15, %6
  %17 = getelementptr inbounds i8, ptr %13, i64 %16
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %17, ptr nonnull readonly align 8 %0, i64 %15, i1 false)
  %18 = getelementptr inbounds nuw i8, ptr %4, i64 32
  %19 = load ptr, ptr %18, align 8, !tbaa !22
  %.not.i.i = icmp eq ptr %19, null
  br i1 %.not.i.i, label %buchar_list_append.exit, label %do.i.i

do.i.i:                                           ; preds = %12
  tail call void %19(i64 0, ptr %17) #31
  br label %buchar_list_append.exit

buchar_list_append.exit:                          ; preds = %12, %do.i.i
  store i64 %7, ptr %5, align 8, !tbaa !26
  %hdr.i = getelementptr i8, ptr %3, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 4
  %rc1.i = add i64 %rc.i, -1
  store i64 %rc1.i, ptr %hdr.i, align 4
  %20 = icmp eq i64 %rc1.i, 0
  br i1 %20, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %buchar_list_append.exit
  %tidp.i = getelementptr i8, ptr %3, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %21 = add i32 %tid.i, -1
  %22 = icmp ult i32 %21, 63
  br i1 %22, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %23 = icmp eq ptr %desc.i, null
  br i1 %23, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %24 = icmp eq ptr %dtor.i, null
  br i1 %24, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %3)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @free(ptr %hdr.i)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %buchar_list_append.exit, %skip_dtor.i
  %25 = tail call i64 @__bucle.src.12.first_unseen(i64 64)
  %26 = load ptr, ptr @__bucle.src.6.labels, align 8
  %27 = getelementptr inbounds nuw i8, ptr %26, i64 8
  %28 = load i64, ptr %27, align 8, !tbaa !26
  %29 = icmp sgt i64 %28, 0
  br i1 %29, label %buchar_list_addr.exit, label %30

30:                                               ; preds = %bucle_arc_release.exit
  tail call fastcc void @buchar_list_oob(i64 noundef 0, i64 noundef %28)
  unreachable

buchar_list_addr.exit:                            ; preds = %bucle_arc_release.exit
  %31 = load ptr, ptr %26, align 8, !tbaa !28
  %32 = load ptr, ptr %31, align 8
  %33 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.118, i64 noundef %25) #31
  %putchar.i = tail call i32 @putchar(i32 32)
  %34 = getelementptr inbounds nuw i8, ptr %32, i64 16
  %35 = load ptr, ptr %34, align 8, !tbaa !30
  %36 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.117, ptr noundef %35) #31
  %putchar.i1 = tail call i32 @putchar(i32 10)
  %37 = load ptr, ptr @__bucle.src.6.labels, align 8
  %38 = icmp eq ptr %37, null
  br i1 %38, label %bucle_arc_release.exit17, label %do_release.i

do_release.i:                                     ; preds = %buchar_list_addr.exit
  %hdr.i2 = getelementptr i8, ptr %37, i64 -16
  %rc.i3 = load i64, ptr %hdr.i2, align 4
  %rc1.i4 = add i64 %rc.i3, -1
  store i64 %rc1.i4, ptr %hdr.i2, align 4
  %39 = icmp eq i64 %rc1.i4, 0
  br i1 %39, label %do_free.i5, label %bucle_arc_release.exit17

do_free.i5:                                       ; preds = %do_release.i
  %tidp.i6 = getelementptr i8, ptr %37, i64 -8
  %tid.i7 = load i32, ptr %tidp.i6, align 4
  %40 = add i32 %tid.i7, -1
  %41 = icmp ult i32 %40, 63
  br i1 %41, label %lookup_desc.i9, label %skip_dtor.i8

lookup_desc.i9:                                   ; preds = %do_free.i5
  %idx.i10 = zext nneg i32 %tid.i7 to i64
  %slot.i11 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i10
  %desc.i12 = load ptr, ptr %slot.i11, align 8
  %42 = icmp eq ptr %desc.i12, null
  br i1 %42, label %skip_dtor.i8, label %read_dtor.i13

read_dtor.i13:                                    ; preds = %lookup_desc.i9
  %dtorp.i14 = getelementptr inbounds nuw i8, ptr %desc.i12, i64 16
  %dtor.i15 = load ptr, ptr %dtorp.i14, align 8
  %43 = icmp eq ptr %dtor.i15, null
  br i1 %43, label %skip_dtor.i8, label %call_dtor.i16

call_dtor.i16:                                    ; preds = %read_dtor.i13
  tail call void %dtor.i15(ptr nonnull %37)
  br label %skip_dtor.i8

skip_dtor.i8:                                     ; preds = %call_dtor.i16, %read_dtor.i13, %lookup_desc.i9, %do_free.i5
  tail call void @free(ptr %hdr.i2)
  br label %bucle_arc_release.exit17

bucle_arc_release.exit17:                         ; preds = %buchar_list_addr.exit, %do_release.i, %skip_dtor.i8
  ret i64 0
}

; Function Attrs: uwtable
define i64 @__bucle.src.12.first_unseen(i64 %0) local_unnamed_addr #0 {
entry:
  %1 = alloca i64, align 8
  %2 = alloca ptr, align 8
  store i64 %0, ptr %1, align 8
  %3 = call noundef nonnull align 8 dereferenceable(48) ptr @buchar_dynarray_new_shaped(i64 1, i64 8, ptr nonnull %1)
  %4 = tail call ptr @buchar_list_new(i64 8)
  %5 = load ptr, ptr %3, align 8, !tbaa !34
  %6 = getelementptr inbounds nuw i8, ptr %3, i64 40
  %7 = load i64, ptr %6, align 8, !tbaa !35
  %8 = icmp sgt i64 %0, 0
  br i1 %8, label %for.body1.preheader, label %for.exit3.thread

for.body1.preheader:                              ; preds = %entry
  %smin = tail call i64 @llvm.smin.i64(i64 %7, i64 0)
  %9 = sub i64 %7, %smin
  %smax = tail call i64 @llvm.smax.i64(i64 %smin, i64 -1)
  %10 = add nsw i64 %smax, 1
  %11 = mul nuw nsw i64 %10, %9
  %exit.mainloop.at = tail call i64 @llvm.umin.i64(i64 %0, i64 %11)
  %.not = icmp eq i64 %11, 0
  br i1 %.not, label %postloop, label %for.body1.preheader72

for.body1.preheader72:                            ; preds = %for.body1.preheader
  %12 = getelementptr inbounds nuw i8, ptr %4, i64 8
  %13 = getelementptr inbounds nuw i8, ptr %4, i64 16
  %14 = getelementptr inbounds nuw i8, ptr %4, i64 24
  br label %for.body1

for.exit3.thread:                                 ; preds = %entry
  %15 = tail call ptr @buchar_list_new(i64 8)
  %16 = getelementptr inbounds nuw i8, ptr %15, i64 32
  store ptr @buchar_elem_witness_list, ptr %16, align 8, !tbaa !22
  br label %for.exit9

for.body1:                                        ; preds = %for.body1.preheader72, %if.merge5
  %.02830 = phi i64 [ %36, %if.merge5 ], [ 0, %for.body1.preheader72 ]
  %17 = shl i64 %.02830, 3
  %18 = getelementptr inbounds i8, ptr %5, i64 %17
  %19 = load i64, ptr %18, align 4, !tbaa !36
  %20 = icmp eq i64 %19, 0
  br i1 %20, label %buchar_dynarray_at1.exit32, label %if.merge5

.loopexit:                                        ; preds = %for.body1.postloop
  tail call fastcc void @buchar_dynarray_oob(i64 noundef %.02830.postloop, i64 noundef %7)
  unreachable

for.exit3:                                        ; preds = %if.merge5.postloop, %main.exit.selector
  %21 = tail call ptr @buchar_list_new(i64 8)
  %22 = getelementptr inbounds nuw i8, ptr %21, i64 32
  store ptr @buchar_elem_witness_list, ptr %22, align 8, !tbaa !22
  %23 = getelementptr inbounds nuw i8, ptr %3, i64 24
  %24 = getelementptr inbounds nuw i8, ptr %21, i64 8
  %25 = getelementptr inbounds nuw i8, ptr %21, i64 16
  %26 = getelementptr inbounds nuw i8, ptr %21, i64 24
  br label %for.body7

buchar_dynarray_at1.exit32:                       ; preds = %for.body1
  store i64 1, ptr %18, align 4, !tbaa !36
  %27 = load i64, ptr %12, align 8, !tbaa !26
  %28 = add i64 %27, 1
  %29 = load i64, ptr %13, align 8, !tbaa !27
  %30 = icmp slt i64 %29, %28
  br i1 %30, label %31, label %buchar_list_append_slot.exit

31:                                               ; preds = %buchar_dynarray_at1.exit32
  tail call fastcc void @list_grow(ptr noundef nonnull %4, i64 noundef %28) #30
  br label %buchar_list_append_slot.exit

buchar_list_append_slot.exit:                     ; preds = %buchar_dynarray_at1.exit32, %31
  store i64 %28, ptr %12, align 8, !tbaa !26
  %32 = load ptr, ptr %4, align 8, !tbaa !28
  %33 = load i64, ptr %14, align 8, !tbaa !29
  %34 = mul i64 %33, %27
  %35 = getelementptr inbounds i8, ptr %32, i64 %34
  store i64 %.02830, ptr %35, align 4, !tbaa !36
  br label %if.merge5

if.merge5:                                        ; preds = %buchar_list_append_slot.exit, %for.body1
  %36 = add nuw i64 %.02830, 1
  %exitcond.not = icmp eq i64 %36, %exit.mainloop.at
  br i1 %exitcond.not, label %main.exit.selector, label %for.body1

main.exit.selector:                               ; preds = %if.merge5
  %37 = icmp ult i64 %11, %0
  br i1 %37, label %postloop, label %for.exit3

for.body7:                                        ; preds = %for.exit3, %if.merge11
  %.031 = phi i64 [ %79, %if.merge11 ], [ 0, %for.exit3 ]
  %38 = load i64, ptr %6, align 8, !tbaa !35
  %39 = icmp slt i64 %.031, %38
  br i1 %39, label %buchar_dynarray_addr1.exit, label %40

40:                                               ; preds = %for.body7
  tail call fastcc void @buchar_dynarray_oob(i64 noundef %.031, i64 noundef %38)
  unreachable

buchar_dynarray_addr1.exit:                       ; preds = %for.body7
  %41 = load ptr, ptr %3, align 8, !tbaa !34
  %42 = load i64, ptr %23, align 8, !tbaa !35
  %43 = mul i64 %42, %.031
  %44 = getelementptr inbounds i8, ptr %41, i64 %43
  %45 = load i64, ptr %44, align 4, !tbaa !36
  %46 = icmp eq i64 %45, 1
  br i1 %46, label %if.then10, label %if.merge11

for.exit9:                                        ; preds = %if.merge11, %for.exit3.thread
  %47 = phi ptr [ %15, %for.exit3.thread ], [ %21, %if.merge11 ]
  %48 = getelementptr inbounds nuw i8, ptr %4, i64 8
  %49 = load i64, ptr %48, align 8, !tbaa !26
  %50 = getelementptr inbounds nuw i8, ptr %47, i64 8
  %51 = load i64, ptr %50, align 8, !tbaa !26
  %hdr.i = getelementptr i8, ptr %4, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 8
  %rc1.i = add i64 %rc.i, -1
  store i64 %rc1.i, ptr %hdr.i, align 8
  %52 = icmp eq i64 %rc1.i, 0
  br i1 %52, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %for.exit9
  %tidp.i = getelementptr i8, ptr %4, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %53 = add i32 %tid.i, -1
  %54 = icmp ult i32 %53, 63
  br i1 %54, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %55 = icmp eq ptr %desc.i, null
  br i1 %55, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %56 = icmp eq ptr %dtor.i, null
  br i1 %56, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %4)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @free(ptr %hdr.i)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %for.exit9, %skip_dtor.i
  %hdr.i33 = getelementptr i8, ptr %47, i64 -16
  %rc.i34 = load i64, ptr %hdr.i33, align 4
  %rc1.i35 = add i64 %rc.i34, -1
  store i64 %rc1.i35, ptr %hdr.i33, align 4
  %57 = icmp eq i64 %rc1.i35, 0
  br i1 %57, label %do_free.i36, label %bucle_arc_release.exit48

do_free.i36:                                      ; preds = %bucle_arc_release.exit
  %tidp.i37 = getelementptr i8, ptr %47, i64 -8
  %tid.i38 = load i32, ptr %tidp.i37, align 4
  %58 = add i32 %tid.i38, -1
  %59 = icmp ult i32 %58, 63
  br i1 %59, label %lookup_desc.i40, label %skip_dtor.i39

lookup_desc.i40:                                  ; preds = %do_free.i36
  %idx.i41 = zext nneg i32 %tid.i38 to i64
  %slot.i42 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i41
  %desc.i43 = load ptr, ptr %slot.i42, align 8
  %60 = icmp eq ptr %desc.i43, null
  br i1 %60, label %skip_dtor.i39, label %read_dtor.i44

read_dtor.i44:                                    ; preds = %lookup_desc.i40
  %dtorp.i45 = getelementptr inbounds nuw i8, ptr %desc.i43, i64 16
  %dtor.i46 = load ptr, ptr %dtorp.i45, align 8
  %61 = icmp eq ptr %dtor.i46, null
  br i1 %61, label %skip_dtor.i39, label %call_dtor.i47

call_dtor.i47:                                    ; preds = %read_dtor.i44
  tail call void %dtor.i46(ptr nonnull %47)
  br label %skip_dtor.i39

skip_dtor.i39:                                    ; preds = %call_dtor.i47, %read_dtor.i44, %lookup_desc.i40, %do_free.i36
  tail call void @free(ptr %hdr.i33)
  br label %bucle_arc_release.exit48

bucle_arc_release.exit48:                         ; preds = %bucle_arc_release.exit, %skip_dtor.i39
  %hdr.i49 = getelementptr i8, ptr %3, i64 -16
  %rc.i50 = load i64, ptr %hdr.i49, align 8
  %rc1.i51 = add i64 %rc.i50, -1
  store i64 %rc1.i51, ptr %hdr.i49, align 8
  %62 = icmp eq i64 %rc1.i51, 0
  br i1 %62, label %do_free.i52, label %bucle_arc_release.exit64

do_free.i52:                                      ; preds = %bucle_arc_release.exit48
  %tidp.i53 = getelementptr i8, ptr %3, i64 -8
  %tid.i54 = load i32, ptr %tidp.i53, align 8
  %63 = add i32 %tid.i54, -1
  %64 = icmp ult i32 %63, 63
  br i1 %64, label %lookup_desc.i56, label %skip_dtor.i55

lookup_desc.i56:                                  ; preds = %do_free.i52
  %idx.i57 = zext nneg i32 %tid.i54 to i64
  %slot.i58 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i57
  %desc.i59 = load ptr, ptr %slot.i58, align 8
  %65 = icmp eq ptr %desc.i59, null
  br i1 %65, label %skip_dtor.i55, label %read_dtor.i60

read_dtor.i60:                                    ; preds = %lookup_desc.i56
  %dtorp.i61 = getelementptr inbounds nuw i8, ptr %desc.i59, i64 16
  %dtor.i62 = load ptr, ptr %dtorp.i61, align 8
  %66 = icmp eq ptr %dtor.i62, null
  br i1 %66, label %skip_dtor.i55, label %call_dtor.i63

call_dtor.i63:                                    ; preds = %read_dtor.i60
  tail call void %dtor.i62(ptr nonnull %3)
  br label %skip_dtor.i55

skip_dtor.i55:                                    ; preds = %call_dtor.i63, %read_dtor.i60, %lookup_desc.i56, %do_free.i52
  tail call void @free(ptr %hdr.i49)
  br label %bucle_arc_release.exit64

bucle_arc_release.exit64:                         ; preds = %bucle_arc_release.exit48, %skip_dtor.i55
  %67 = add i64 %51, %49
  ret i64 %67

if.then10:                                        ; preds = %buchar_dynarray_addr1.exit
  store ptr %4, ptr %2, align 8
  %68 = load i64, ptr %24, align 8, !tbaa !26
  %69 = add i64 %68, 1
  %70 = load i64, ptr %25, align 8, !tbaa !27
  %71 = icmp slt i64 %70, %69
  br i1 %71, label %72, label %73

72:                                               ; preds = %if.then10
  tail call fastcc void @list_grow(ptr noundef nonnull %21, i64 noundef %69) #30
  br label %73

73:                                               ; preds = %72, %if.then10
  %74 = load ptr, ptr %21, align 8, !tbaa !28
  %75 = load i64, ptr %26, align 8, !tbaa !29
  %76 = mul i64 %75, %68
  %77 = getelementptr inbounds i8, ptr %74, i64 %76
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %77, ptr nonnull readonly align 8 %2, i64 %75, i1 false)
  %78 = load ptr, ptr %22, align 8, !tbaa !22
  %.not.i.i = icmp eq ptr %78, null
  br i1 %.not.i.i, label %buchar_list_append.exit, label %do.i.i

do.i.i:                                           ; preds = %73
  tail call void %78(i64 0, ptr %77) #31
  br label %buchar_list_append.exit

buchar_list_append.exit:                          ; preds = %73, %do.i.i
  store i64 %69, ptr %24, align 8, !tbaa !26
  br label %if.merge11

if.merge11:                                       ; preds = %buchar_list_append.exit, %buchar_dynarray_addr1.exit
  %79 = add nuw nsw i64 %.031, 1
  %exitcond78.not = icmp eq i64 %79, %0
  br i1 %exitcond78.not, label %for.exit9, label %for.body7

postloop:                                         ; preds = %for.body1.preheader, %main.exit.selector
  %.02830.copy = phi i64 [ 0, %for.body1.preheader ], [ %exit.mainloop.at, %main.exit.selector ]
  %80 = getelementptr inbounds nuw i8, ptr %4, i64 8
  %81 = getelementptr inbounds nuw i8, ptr %4, i64 16
  %82 = getelementptr inbounds nuw i8, ptr %4, i64 24
  br label %for.body1.postloop

for.body1.postloop:                               ; preds = %postloop, %if.merge5.postloop
  %.02830.postloop = phi i64 [ %97, %if.merge5.postloop ], [ %.02830.copy, %postloop ]
  %83 = icmp slt i64 %.02830.postloop, %7
  br i1 %83, label %buchar_dynarray_at1.exit.postloop, label %.loopexit

buchar_dynarray_at1.exit.postloop:                ; preds = %for.body1.postloop
  %84 = shl i64 %.02830.postloop, 3
  %85 = getelementptr inbounds i8, ptr %5, i64 %84
  %86 = load i64, ptr %85, align 4, !tbaa !36
  %87 = icmp eq i64 %86, 0
  br i1 %87, label %buchar_dynarray_at1.exit32.postloop, label %if.merge5.postloop

buchar_dynarray_at1.exit32.postloop:              ; preds = %buchar_dynarray_at1.exit.postloop
  store i64 1, ptr %85, align 4, !tbaa !36
  %88 = load i64, ptr %80, align 8, !tbaa !26
  %89 = add i64 %88, 1
  %90 = load i64, ptr %81, align 8, !tbaa !27
  %91 = icmp slt i64 %90, %89
  br i1 %91, label %92, label %buchar_list_append_slot.exit.postloop

92:                                               ; preds = %buchar_dynarray_at1.exit32.postloop
  tail call fastcc void @list_grow(ptr noundef nonnull %4, i64 noundef %89) #30
  br label %buchar_list_append_slot.exit.postloop

buchar_list_append_slot.exit.postloop:            ; preds = %92, %buchar_dynarray_at1.exit32.postloop
  store i64 %89, ptr %80, align 8, !tbaa !26
  %93 = load ptr, ptr %4, align 8, !tbaa !28
  %94 = load i64, ptr %82, align 8, !tbaa !29
  %95 = mul i64 %94, %88
  %96 = getelementptr inbounds i8, ptr %93, i64 %95
  store i64 %.02830.postloop, ptr %96, align 4, !tbaa !36
  br label %if.merge5.postloop

if.merge5.postloop:                               ; preds = %buchar_list_append_slot.exit.postloop, %buchar_dynarray_at1.exit.postloop
  %97 = add nuw nsw i64 %.02830.postloop, 1
  %98 = icmp samesign ult i64 %97, %0
  br i1 %98, label %for.body1.postloop, label %for.exit3, !llvm.loop !37, !loop_constrainer.loop.clone !42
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
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.118, i64 noundef %0) #31
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_f64_noeol(double noundef %0) local_unnamed_addr #3 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.135, double noundef %0) #31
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
  %3 = load ptr, ptr %2, align 8, !tbaa !30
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.40) #31
  unreachable

19:                                               ; preds = %bucle_arc_alloc.exit.i
  %20 = getelementptr i8, ptr %hdr.i.i, i64 24
  store i64 %1, ptr %20, align 8, !tbaa !43
  %21 = add i64 %1, 1
  %22 = icmp slt i64 %21, 0
  br i1 %22, label %23, label %24

23:                                               ; preds = %19
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.40, i64 noundef %21) #31
  unreachable

24:                                               ; preds = %19
  %25 = tail call i64 @llvm.umax.i64(i64 %21, i64 1)
  %26 = tail call ptr @malloc(i64 noundef %25) #32
  %27 = icmp eq ptr %26, null
  br i1 %27, label %28, label %buchar_string_alloc.exit

28:                                               ; preds = %24
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.40) #31
  unreachable

buchar_string_alloc.exit:                         ; preds = %24
  %29 = getelementptr i8, ptr %hdr.i.i, i64 32
  store ptr %26, ptr %29, align 8, !tbaa !30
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
  %8 = load ptr, ptr %7, align 8, !tbaa !30
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %10 = load ptr, ptr %9, align 8, !tbaa !30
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
  %3 = load ptr, ptr %2, align 8, !tbaa !30
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.117, ptr noundef %3) #31
  ret void
}

; Function Attrs: nounwind uwtable
define internal void @buchar_dynarray_arc_destructor(ptr noundef readonly %0) #16 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %3 = load ptr, ptr %2, align 8, !tbaa !34
  %4 = load ptr, ptr %0, align 8, !tbaa !34
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %6 = load i64, ptr %5, align 8, !tbaa !35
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
  %18 = load i64, ptr %17, align 8, !tbaa !35
  %19 = mul i64 %18, %16
  %20 = getelementptr inbounds nuw i8, ptr %17, i64 8
  %21 = load i64, ptr %20, align 8, !tbaa !35
  %22 = mul i64 %19, %21
  %23 = getelementptr inbounds nuw i8, ptr %17, i64 16
  %24 = load i64, ptr %23, align 8, !tbaa !35
  %25 = mul i64 %22, %24
  %26 = getelementptr inbounds nuw i8, ptr %17, i64 24
  %27 = load i64, ptr %26, align 8, !tbaa !35
  %28 = mul i64 %25, %27
  %29 = getelementptr inbounds nuw i8, ptr %17, i64 32
  %30 = load i64, ptr %29, align 8, !tbaa !35
  %31 = mul i64 %28, %30
  %32 = getelementptr inbounds nuw i8, ptr %17, i64 40
  %33 = load i64, ptr %32, align 8, !tbaa !35
  %34 = mul i64 %31, %33
  %35 = getelementptr inbounds nuw i8, ptr %17, i64 48
  %36 = load i64, ptr %35, align 8, !tbaa !35
  %37 = mul i64 %34, %36
  %38 = getelementptr inbounds nuw i8, ptr %17, i64 56
  %39 = load i64, ptr %38, align 8, !tbaa !35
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
  %54 = load i64, ptr %53, align 8, !tbaa !35
  %55 = mul i64 %54, %51
  %56 = add nuw nsw i64 %50, 1
  %57 = add nuw nsw i64 %52, 1
  %58 = icmp eq i64 %57, %10
  br i1 %58, label %.loopexit, label %49, !llvm.loop !51

.loopexit:                                        ; preds = %49, %43, %1
  %59 = phi i64 [ 1, %1 ], [ %40, %43 ], [ %55, %49 ]
  %60 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %61 = load i64, ptr %60, align 8, !tbaa !35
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
  %.pre = load ptr, ptr %0, align 8, !tbaa !34
  %.pre8 = load i64, ptr %5, align 8, !tbaa !35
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
  tail call void %3(i64 2, ptr %slot.i) #31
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
  %9 = load i64, ptr %8, align 8, !tbaa !36
  %10 = icmp sgt i64 %9, -1
  br i1 %10, label %12, label %.loopexit12

.loopexit12:                                      ; preds = %.preheader15, %.preheader
  %11 = phi i64 [ %9, %.preheader ], [ %28, %.preheader15 ]
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.62, i64 noundef %11) #31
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.62) #31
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
  %28 = load i64, ptr %27, align 8, !tbaa !36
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
  br i1 %.not.not.not.not, label %.loopexit14, label %.preheader, !llvm.loop !53

36:                                               ; preds = %5
  %37 = icmp slt i64 %21, 0
  br i1 %37, label %38, label %.loopexit14

38:                                               ; preds = %36
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.62, i64 noundef %21) #31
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
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.62, i64 noundef %39) #31
  unreachable

45:                                               ; preds = %.loopexit14, %41
  %46 = mul i64 %39, %1
  %47 = tail call i64 @llvm.umax.i64(i64 %46, i64 1)
  %48 = shl i64 %0, 3
  %49 = sub i64 9223372036854775736, %48
  %50 = icmp ugt i64 %47, %49
  br i1 %50, label %51, label %52

51:                                               ; preds = %45
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.62, i64 noundef %39) #31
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
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.62, i64 noundef range(i64 1, 0) %47) #31
  unreachable

63:                                               ; preds = %59
  %64 = add i64 %48, 71
  %65 = add i64 %64, %47
  %66 = icmp slt i64 %65, 0
  br i1 %66, label %67, label %68

67:                                               ; preds = %63
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.62, i64 noundef %65) #31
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.62) #31
  unreachable

dynarray_alloc.exit:                              ; preds = %bucle_arc_alloc_zeroed.exit.i
  %78 = getelementptr i8, ptr %hdr.i.i, i64 24
  store i64 %0, ptr %78, align 8, !tbaa !35
  %79 = getelementptr i8, ptr %hdr.i.i, i64 40
  store i64 %1, ptr %79, align 8, !tbaa !35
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
  %89 = load <2 x i64>, ptr %87, align 8, !tbaa !36
  %90 = load <2 x i64>, ptr %88, align 8, !tbaa !36
  %91 = getelementptr inbounds nuw i64, ptr %81, i64 %86
  %92 = getelementptr inbounds nuw i8, ptr %91, i64 16
  store <2 x i64> %89, ptr %91, align 8, !tbaa !35
  store <2 x i64> %90, ptr %92, align 8, !tbaa !35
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
  %scevgep81 = getelementptr nuw i8, ptr %2, i64 %98
  %100 = sub i64 %48, %98
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 8 %scevgep, ptr align 8 %scevgep81, i64 %100, i1 false), !tbaa !44
  %.pre = load i64, ptr %78, align 8, !tbaa !35
  %.pre82 = shl i64 %.pre, 3
  br label %.loopexit

.loopexit:                                        ; preds = %.loopexit.loopexit, %95, %dynarray_alloc.exit
  %.pre-phi = phi i64 [ %.pre82, %.loopexit.loopexit ], [ %48, %95 ], [ %48, %dynarray_alloc.exit ]
  %101 = getelementptr i8, ptr %payload.i.i, i64 %.pre-phi
  %102 = getelementptr i8, ptr %101, i64 71
  %103 = tail call align 32 ptr @llvm.ptrmask.p0.i64(ptr readonly %102, i64 -32)
  store ptr %103, ptr %payload.i.i, align 8, !tbaa !34
  %104 = getelementptr i8, ptr %hdr.i.i, i64 32
  store i64 %39, ptr %104, align 8, !tbaa !35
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
  %8 = load i64, ptr %7, align 8, !tbaa !35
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
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.117, ptr noundef nonnull @.str.2.64) #31
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.118, i64 noundef %0) #31
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.117, ptr noundef nonnull @.str.3.65) #31
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.118, i64 noundef %1) #31
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.140)
  tail call void @exit(i32 noundef 1) #33
  unreachable
}

; Function Attrs: nofree nounwind uwtable
define dso_local ptr @buchar_dynarray_addr1(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #3 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %4 = icmp sgt i64 %1, -1
  %5 = load i64, ptr %3, align 8, !tbaa !35
  %6 = icmp slt i64 %1, %5
  %7 = select i1 %4, i1 %6, i1 false
  br i1 %7, label %9, label %8

8:                                                ; preds = %2
  tail call fastcc void @buchar_dynarray_oob(i64 noundef %1, i64 noundef %5)
  unreachable

9:                                                ; preds = %2
  %10 = load ptr, ptr %0, align 8, !tbaa !34
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %12 = load i64, ptr %11, align 8, !tbaa !35
  %13 = mul i64 %12, %1
  %14 = getelementptr inbounds i8, ptr %10, i64 %13
  ret ptr %14
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local ptr @buchar_dynarray_data(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #18 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %5, label %3

3:                                                ; preds = %1
  %4 = load ptr, ptr %0, align 8, !tbaa !34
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.7.69) #31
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
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.23.85, i64 noundef %7) #31
  unreachable

16:                                               ; preds = %10
  %17 = icmp eq i64 %13, 0
  br i1 %17, label %22, label %18

18:                                               ; preds = %16
  %19 = tail call { i64, i1 } @llvm.umul.with.overflow.i64(i64 %13, i64 %7)
  %20 = extractvalue { i64, i1 } %19, 1
  br i1 %20, label %21, label %22

21:                                               ; preds = %18
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.23.85, i64 noundef %7) #31
  unreachable

22:                                               ; preds = %18, %16
  %23 = mul i64 %13, %7
  %24 = tail call i64 @llvm.umax.i64(i64 %23, i64 1)
  %25 = tail call ptr @realloc(ptr noundef %11, i64 noundef %24) #34
  %26 = icmp eq ptr %25, null
  br i1 %26, label %27, label %28

27:                                               ; preds = %22
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.23.85) #31
  unreachable

28:                                               ; preds = %22
  store ptr %25, ptr %0, align 8, !tbaa !28
  store i64 %7, ptr %3, align 8, !tbaa !27
  ret void
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define internal fastcc void @buchar_list_oob(i64 noundef %0, i64 noundef %1) unnamed_addr #21 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.117, ptr noundef nonnull @.str.8.70) #31
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.118, i64 noundef %0) #31
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.117, ptr noundef nonnull @.str.3.65) #31
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.118, i64 noundef %1) #31
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.140)
  tail call void @exit(i32 noundef 1) #33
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
  tail call fastcc void @list_grow(ptr noundef nonnull %0, i64 noundef %5) #30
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
  tail call void %17(i64 0, ptr %15) #31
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
  tail call fastcc void @list_grow(ptr noundef nonnull %0, i64 noundef %4) #30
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.7.69) #31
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
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.10.72, i64 noundef %5) #31
  unreachable

35:                                               ; preds = %31, %28
  %36 = tail call i64 @llvm.umax.i64(i64 %29, i64 1)
  %37 = tail call ptr @malloc(i64 noundef %36) #32
  %38 = icmp eq ptr %37, null
  br i1 %38, label %39, label %40

39:                                               ; preds = %35
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.10.72) #31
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
  tail call void %26(i64 0, ptr %slot.i8.i) #31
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
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.117, ptr noundef nonnull @.str.112) #31
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.117, ptr noundef %0) #31
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.141)
  tail call void @exit(i32 noundef 1) #33
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #21 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.117, ptr noundef nonnull @.str.2.114) #31
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.117, ptr noundef %0) #31
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.117, ptr noundef nonnull @.str.3.115) #31
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.118, i64 noundef %1) #31
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.142)
  tail call void @exit(i32 noundef 1) #33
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
  %9 = load i64, ptr %8, align 8, !tbaa !36
  %10 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %11 = load i64, ptr %10, align 8, !tbaa !36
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
  %33 = load i64, ptr %32, align 8, !tbaa !36
  %34 = inttoptr i64 %33 to ptr
  %35 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %36 = load i64, ptr %35, align 8, !tbaa !36
  %37 = inttoptr i64 %36 to ptr
  %38 = load i64, ptr %34, align 8, !tbaa !45
  %39 = load i64, ptr %37, align 8, !tbaa !45
  %40 = icmp eq i64 %38, %39
  br i1 %40, label %41, label %buchar_string_eq.exit

41:                                               ; preds = %31
  %42 = getelementptr inbounds nuw i8, ptr %34, i64 16
  %43 = load ptr, ptr %42, align 8, !tbaa !30
  %44 = getelementptr inbounds nuw i8, ptr %37, i64 16
  %45 = load ptr, ptr %44, align 8, !tbaa !30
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
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.135, double noundef %0) #31
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.136, double noundef %1) #31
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
attributes #30 = { cold }
attributes #31 = { nounwind }
attributes #32 = { allocsize(0) }
attributes #33 = { cold noreturn nounwind }
attributes #34 = { allocsize(1) }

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
!30 = !{!31, !33, i64 16}
!31 = !{!"BucleString", !32, i64 0, !32, i64 8, !33, i64 16}
!32 = !{!"long long", !15, i64 0}
!33 = !{!"p1 omnipotent char", !24, i64 0}
!34 = !{!24, !24, i64 0}
!35 = !{!25, !25, i64 0}
!36 = !{!32, !32, i64 0}
!37 = distinct !{!37, !38, !39, !40, !41}
!38 = !{!"llvm.loop.unroll.disable"}
!39 = !{!"llvm.loop.vectorize.enable", i1 false}
!40 = !{!"llvm.loop.licm_versioning.disable"}
!41 = !{!"llvm.loop.distribute.enable", i1 false}
!42 = !{}
!43 = !{!31, !32, i64 8}
!44 = !{!15, !15, i64 0}
!45 = !{!31, !32, i64 0}
!46 = distinct !{!46, !47, !48, !49, !50}
!47 = !{!"llvm.loop.mustprogress"}
!48 = !{!"llvm.loop.vectorize.width", i32 1}
!49 = !{!"llvm.loop.interleave.count", i32 1}
!50 = !{!"llvm.loop.unroll.runtime.disable"}
!51 = distinct !{!51, !38, !48, !49}
!52 = distinct !{!52, !47, !48, !49, !50}
!53 = distinct !{!53, !47, !54, !48, !49, !50}
!54 = !{!"llvm.loop.peeled.count", i32 1}
!55 = distinct !{!55, !47, !56, !50}
!56 = !{!"llvm.loop.isvectorized", i32 1}
!57 = distinct !{!57, !47, !48, !49, !50}
!58 = !{!59, !32, i64 0}
!59 = !{!"BucharVariant", !32, i64 0, !15, i64 8}
