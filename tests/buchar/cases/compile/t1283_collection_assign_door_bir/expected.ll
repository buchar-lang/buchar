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
@kBucharStringTypeId = internal unnamed_addr global i32 0, align 4
@kBucharStringDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str.40, i64 24, ptr @buchar_string_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str.40 = private unnamed_addr constant [7 x i8] c"string\00", align 1
@kBucharDynArrayTypeId = internal unnamed_addr global i32 0, align 4
@kBucharDynArrayDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str.60, i64 40, ptr @buchar_dynarray_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str.60 = private unnamed_addr constant [9 x i8] c"dynarray\00", align 1
@.str.2.62 = private unnamed_addr constant [16 x i8] c"dynarray index \00", align 1
@.str.3.63 = private unnamed_addr constant [19 x i8] c" out of range [0, \00", align 1
@.str.5.65 = private unnamed_addr constant [15 x i8] c"dynarray.clone\00", align 1
@kBucharListTypeId = internal unnamed_addr global i32 0, align 4
@kBucharListDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str.7.67, i64 40, ptr @buchar_list_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str.7.67 = private unnamed_addr constant [5 x i8] c"list\00", align 1
@.str.8.68 = private unnamed_addr constant [13 x i8] c"list.reserve\00", align 1
@.str.9.69 = private unnamed_addr constant [12 x i8] c"list index \00", align 1
@.str.11.71 = private unnamed_addr constant [11 x i8] c"list.clone\00", align 1
@.str.106 = private unnamed_addr constant [34 x i8] c"runtime error: out of memory in '\00", align 1
@.str.2.108 = private unnamed_addr constant [17 x i8] c"runtime error: '\00", align 1
@.str.3.109 = private unnamed_addr constant [15 x i8] c"' cannot hold \00", align 1
@.str.5.111 = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@.str.6.112 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat
@.bucle_arc_site = private unnamed_addr constant [18 x i8] c"ARC type registry\00", align 1
@.str.1.129 = private unnamed_addr constant [3 x i8] c"%g\00", align 1
@.str.2.130 = private unnamed_addr constant [4 x i8] c"%+g\00", align 1
@str.134 = private unnamed_addr constant [2 x i8] c")\00", align 1
@str.135 = private unnamed_addr constant [2 x i8] c"'\00", align 1
@str.136 = private unnamed_addr constant [10 x i8] c" elements\00", align 1

; Function Attrs: uwtable
define noundef i64 @main() local_unnamed_addr #0 {
entry:
  %0 = alloca i64, align 8
  store ptr null, ptr @__bucle.src.6.values, align 8
  %1 = alloca i64, align 8
  store ptr null, ptr @__bucle.src.5.other, align 8
  %2 = alloca i64, align 8
  %3 = alloca i64, align 8
  %4 = alloca i64, align 8
  %5 = alloca i64, align 8
  %6 = alloca i64, align 8
  %7 = alloca i64, align 8
  %8 = alloca { ptr, ptr }, align 8
  store i64 3, ptr %1, align 8
  %9 = call noundef nonnull align 8 dereferenceable(48) ptr @buchar_dynarray_new_shaped(i64 1, i64 8, ptr nonnull %1)
  %10 = load ptr, ptr %9, align 8, !tbaa !22
  %11 = getelementptr inbounds nuw i8, ptr %9, i64 24
  store double 1.000000e+00, ptr %10, align 8
  %12 = load ptr, ptr %9, align 8, !tbaa !22
  %13 = load i64, ptr %11, align 8, !tbaa !24
  %14 = getelementptr inbounds i8, ptr %12, i64 %13
  store double 2.000000e+00, ptr %14, align 8
  %15 = load ptr, ptr %9, align 8, !tbaa !22
  %16 = load i64, ptr %11, align 8, !tbaa !24
  %17 = shl i64 %16, 1
  %18 = getelementptr inbounds i8, ptr %15, i64 %17
  store double 3.000000e+00, ptr %18, align 8
  store ptr %9, ptr @__bucle.src.6.values, align 8
  store i64 3, ptr %2, align 8
  %19 = call noundef nonnull align 8 dereferenceable(48) ptr @buchar_dynarray_new_shaped(i64 1, i64 8, ptr nonnull %2)
  %20 = load ptr, ptr %19, align 8, !tbaa !22
  %21 = getelementptr inbounds nuw i8, ptr %19, i64 24
  store double 4.000000e+00, ptr %20, align 8
  %22 = load ptr, ptr %19, align 8, !tbaa !22
  %23 = load i64, ptr %21, align 8, !tbaa !24
  %24 = getelementptr inbounds i8, ptr %22, i64 %23
  store double 5.000000e+00, ptr %24, align 8
  %25 = load ptr, ptr %19, align 8, !tbaa !22
  %26 = load i64, ptr %21, align 8, !tbaa !24
  %27 = shl i64 %26, 1
  %28 = getelementptr inbounds i8, ptr %25, i64 %27
  store double 6.000000e+00, ptr %28, align 8
  store ptr %19, ptr @__bucle.src.5.other, align 8
  %hdr.i.i = getelementptr i8, ptr %19, i64 -16
  %rc.i.i = load i64, ptr %hdr.i.i, align 8
  %29 = add i64 %rc.i.i, 1
  store i64 %29, ptr %hdr.i.i, align 8
  %30 = load ptr, ptr @__bucle.src.6.values, align 8
  %31 = tail call ptr @buchar_dynarray_assign(ptr %30, ptr nonnull align 8 dereferenceable(48) %19)
  store ptr %31, ptr @__bucle.src.6.values, align 8
  %rc.i4.i = load i64, ptr %hdr.i.i, align 8
  %rc1.i.i = add i64 %rc.i4.i, -1
  store i64 %rc1.i.i, ptr %hdr.i.i, align 8
  %32 = icmp eq i64 %rc1.i.i, 0
  br i1 %32, label %do_free.i.i, label %__bucle.src.6.refill.exit

do_free.i.i:                                      ; preds = %entry
  %tidp.i.i = getelementptr i8, ptr %19, i64 -8
  %tid.i.i = load i32, ptr %tidp.i.i, align 8
  %33 = add i32 %tid.i.i, -1
  %34 = icmp ult i32 %33, 63
  br i1 %34, label %lookup_desc.i.i, label %skip_dtor.i.i

lookup_desc.i.i:                                  ; preds = %do_free.i.i
  %idx.i.i = zext nneg i32 %tid.i.i to i64
  %slot.i.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i
  %desc.i.i = load ptr, ptr %slot.i.i, align 8
  %35 = icmp eq ptr %desc.i.i, null
  br i1 %35, label %skip_dtor.i.i, label %read_dtor.i.i

read_dtor.i.i:                                    ; preds = %lookup_desc.i.i
  %dtorp.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i, i64 16
  %dtor.i.i = load ptr, ptr %dtorp.i.i, align 8
  %36 = icmp eq ptr %dtor.i.i, null
  br i1 %36, label %skip_dtor.i.i, label %call_dtor.i.i

call_dtor.i.i:                                    ; preds = %read_dtor.i.i
  tail call void %dtor.i.i(ptr nonnull align 8 dereferenceable(48) %19)
  br label %skip_dtor.i.i

skip_dtor.i.i:                                    ; preds = %call_dtor.i.i, %read_dtor.i.i, %lookup_desc.i.i, %do_free.i.i
  tail call void @free(ptr %hdr.i.i)
  %.pre = load ptr, ptr @__bucle.src.6.values, align 8, !tbaa !22
  br label %__bucle.src.6.refill.exit

__bucle.src.6.refill.exit:                        ; preds = %entry, %skip_dtor.i.i
  %37 = phi ptr [ %31, %entry ], [ %.pre, %skip_dtor.i.i ]
  %38 = getelementptr inbounds nuw i8, ptr %37, i64 40
  %39 = load i64, ptr %38, align 8, !tbaa !24
  %40 = icmp sgt i64 %39, 2
  br i1 %40, label %buchar_dynarray_addr1.exit, label %41

41:                                               ; preds = %__bucle.src.6.refill.exit
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 2, i64 noundef %39)
  unreachable

buchar_dynarray_addr1.exit:                       ; preds = %__bucle.src.6.refill.exit
  %42 = load ptr, ptr %37, align 8, !tbaa !22
  %43 = getelementptr inbounds nuw i8, ptr %37, i64 24
  %44 = load i64, ptr %43, align 8, !tbaa !24
  %45 = shl i64 %44, 1
  %46 = getelementptr inbounds i8, ptr %42, i64 %45
  %47 = load double, ptr %46, align 8, !tbaa !26
  %48 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.129, double noundef %47) #26
  %putchar.i = tail call i32 @putchar(i32 10)
  call void @llvm.lifetime.start.p0(ptr nonnull %0)
  store i64 3, ptr %0, align 8
  %49 = call noundef nonnull align 8 dereferenceable(48) ptr @buchar_dynarray_new_shaped(i64 1, i64 8, ptr nonnull %0)
  call void @llvm.lifetime.end.p0(ptr nonnull %0)
  %50 = load ptr, ptr @__bucle.src.6.values, align 8, !tbaa !22
  %51 = icmp eq ptr %50, null
  br i1 %51, label %bucle_arc_release.exit, label %do_release.i

do_release.i:                                     ; preds = %buchar_dynarray_addr1.exit
  %hdr.i = getelementptr i8, ptr %50, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 4
  %rc1.i = add i64 %rc.i, -1
  store i64 %rc1.i, ptr %hdr.i, align 4
  %52 = icmp eq i64 %rc1.i, 0
  br i1 %52, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %do_release.i
  %tidp.i = getelementptr i8, ptr %50, i64 -8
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
  tail call void %dtor.i(ptr nonnull %50)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @free(ptr %hdr.i)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %buchar_dynarray_addr1.exit, %do_release.i, %skip_dtor.i
  store ptr %49, ptr @__bucle.src.6.values, align 8, !tbaa !22
  %57 = getelementptr inbounds nuw i8, ptr %49, i64 40
  %58 = load i64, ptr %57, align 8, !tbaa !24
  %59 = icmp sgt i64 %58, 2
  br i1 %59, label %buchar_dynarray_addr1.exit1, label %60

60:                                               ; preds = %bucle_arc_release.exit
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 2, i64 noundef %58)
  unreachable

buchar_dynarray_addr1.exit1:                      ; preds = %bucle_arc_release.exit
  %61 = load ptr, ptr %49, align 8, !tbaa !22
  %62 = getelementptr inbounds nuw i8, ptr %49, i64 24
  %63 = load i64, ptr %62, align 8, !tbaa !24
  %64 = shl i64 %63, 1
  %65 = getelementptr inbounds i8, ptr %61, i64 %64
  %66 = load double, ptr %65, align 8, !tbaa !26
  %67 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.129, double noundef %66) #26
  %putchar.i2 = tail call i32 @putchar(i32 10)
  %68 = tail call ptr @buchar_list_new(i64 8)
  store i64 7, ptr %3, align 8
  call void @buchar_list_append(ptr nonnull %68, ptr nonnull %3)
  store i64 8, ptr %4, align 8
  call void @buchar_list_append(ptr nonnull %68, ptr nonnull %4)
  store i64 9, ptr %5, align 8
  call void @buchar_list_append(ptr nonnull %68, ptr nonnull %5)
  %69 = tail call i64 @__bucle.src.7.last_of(ptr nonnull %68)
  %70 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.112, i64 noundef %69) #26
  %putchar.i3 = tail call i32 @putchar(i32 10)
  %hdr.i5 = getelementptr i8, ptr %68, i64 -16
  %rc.i6 = load i64, ptr %hdr.i5, align 4
  %rc1.i7 = add i64 %rc.i6, -1
  store i64 %rc1.i7, ptr %hdr.i5, align 4
  %71 = icmp eq i64 %rc1.i7, 0
  br i1 %71, label %do_free.i8, label %bucle_arc_release.exit20

do_free.i8:                                       ; preds = %buchar_dynarray_addr1.exit1
  %tidp.i9 = getelementptr i8, ptr %68, i64 -8
  %tid.i10 = load i32, ptr %tidp.i9, align 4
  %72 = add i32 %tid.i10, -1
  %73 = icmp ult i32 %72, 63
  br i1 %73, label %lookup_desc.i12, label %skip_dtor.i11

lookup_desc.i12:                                  ; preds = %do_free.i8
  %idx.i13 = zext nneg i32 %tid.i10 to i64
  %slot.i14 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i13
  %desc.i15 = load ptr, ptr %slot.i14, align 8
  %74 = icmp eq ptr %desc.i15, null
  br i1 %74, label %skip_dtor.i11, label %read_dtor.i16

read_dtor.i16:                                    ; preds = %lookup_desc.i12
  %dtorp.i17 = getelementptr inbounds nuw i8, ptr %desc.i15, i64 16
  %dtor.i18 = load ptr, ptr %dtorp.i17, align 8
  %75 = icmp eq ptr %dtor.i18, null
  br i1 %75, label %skip_dtor.i11, label %call_dtor.i19

call_dtor.i19:                                    ; preds = %read_dtor.i16
  tail call void %dtor.i18(ptr nonnull %68)
  br label %skip_dtor.i11

skip_dtor.i11:                                    ; preds = %call_dtor.i19, %read_dtor.i16, %lookup_desc.i12, %do_free.i8
  tail call void @free(ptr %hdr.i5)
  br label %bucle_arc_release.exit20

bucle_arc_release.exit20:                         ; preds = %buchar_dynarray_addr1.exit1, %skip_dtor.i11
  %76 = tail call ptr @buchar_string_from_literal(ptr nonnull @.str.lit.178, i64 1)
  %77 = tail call ptr @buchar_list_new(i64 8)
  store i64 1, ptr %6, align 8
  call void @buchar_list_append(ptr nonnull %77, ptr nonnull %6)
  store i64 2, ptr %7, align 8
  call void @buchar_list_append(ptr nonnull %77, ptr nonnull %7)
  store ptr %76, ptr %8, align 8
  %78 = getelementptr inbounds nuw i8, ptr %8, i64 8
  store ptr %77, ptr %78, align 8
  %79 = call i64 @__bucle.src.7.relabel(ptr nonnull %8)
  %80 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.112, i64 noundef %79) #26
  %putchar.i21 = tail call i32 @putchar(i32 10)
  call void @__arc_elem_witness_pair(i64 2, ptr nonnull %8)
  %81 = load ptr, ptr @__bucle.src.6.values, align 8
  %82 = icmp eq ptr %81, null
  br i1 %82, label %bucle_arc_release.exit38, label %do_release.i22

do_release.i22:                                   ; preds = %bucle_arc_release.exit20
  %hdr.i23 = getelementptr i8, ptr %81, i64 -16
  %rc.i24 = load i64, ptr %hdr.i23, align 4
  %rc1.i25 = add i64 %rc.i24, -1
  store i64 %rc1.i25, ptr %hdr.i23, align 4
  %83 = icmp eq i64 %rc1.i25, 0
  br i1 %83, label %do_free.i26, label %bucle_arc_release.exit38

do_free.i26:                                      ; preds = %do_release.i22
  %tidp.i27 = getelementptr i8, ptr %81, i64 -8
  %tid.i28 = load i32, ptr %tidp.i27, align 4
  %84 = add i32 %tid.i28, -1
  %85 = icmp ult i32 %84, 63
  br i1 %85, label %lookup_desc.i30, label %skip_dtor.i29

lookup_desc.i30:                                  ; preds = %do_free.i26
  %idx.i31 = zext nneg i32 %tid.i28 to i64
  %slot.i32 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i31
  %desc.i33 = load ptr, ptr %slot.i32, align 8
  %86 = icmp eq ptr %desc.i33, null
  br i1 %86, label %skip_dtor.i29, label %read_dtor.i34

read_dtor.i34:                                    ; preds = %lookup_desc.i30
  %dtorp.i35 = getelementptr inbounds nuw i8, ptr %desc.i33, i64 16
  %dtor.i36 = load ptr, ptr %dtorp.i35, align 8
  %87 = icmp eq ptr %dtor.i36, null
  br i1 %87, label %skip_dtor.i29, label %call_dtor.i37

call_dtor.i37:                                    ; preds = %read_dtor.i34
  tail call void %dtor.i36(ptr nonnull %81)
  br label %skip_dtor.i29

skip_dtor.i29:                                    ; preds = %call_dtor.i37, %read_dtor.i34, %lookup_desc.i30, %do_free.i26
  tail call void @free(ptr %hdr.i23)
  br label %bucle_arc_release.exit38

bucle_arc_release.exit38:                         ; preds = %bucle_arc_release.exit20, %do_release.i22, %skip_dtor.i29
  %88 = load ptr, ptr @__bucle.src.5.other, align 8
  %89 = icmp eq ptr %88, null
  br i1 %89, label %bucle_arc_release.exit55, label %do_release.i39

do_release.i39:                                   ; preds = %bucle_arc_release.exit38
  %hdr.i40 = getelementptr i8, ptr %88, i64 -16
  %rc.i41 = load i64, ptr %hdr.i40, align 4
  %rc1.i42 = add i64 %rc.i41, -1
  store i64 %rc1.i42, ptr %hdr.i40, align 4
  %90 = icmp eq i64 %rc1.i42, 0
  br i1 %90, label %do_free.i43, label %bucle_arc_release.exit55

do_free.i43:                                      ; preds = %do_release.i39
  %tidp.i44 = getelementptr i8, ptr %88, i64 -8
  %tid.i45 = load i32, ptr %tidp.i44, align 4
  %91 = add i32 %tid.i45, -1
  %92 = icmp ult i32 %91, 63
  br i1 %92, label %lookup_desc.i47, label %skip_dtor.i46

lookup_desc.i47:                                  ; preds = %do_free.i43
  %idx.i48 = zext nneg i32 %tid.i45 to i64
  %slot.i49 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i48
  %desc.i50 = load ptr, ptr %slot.i49, align 8
  %93 = icmp eq ptr %desc.i50, null
  br i1 %93, label %skip_dtor.i46, label %read_dtor.i51

read_dtor.i51:                                    ; preds = %lookup_desc.i47
  %dtorp.i52 = getelementptr inbounds nuw i8, ptr %desc.i50, i64 16
  %dtor.i53 = load ptr, ptr %dtorp.i52, align 8
  %94 = icmp eq ptr %dtor.i53, null
  br i1 %94, label %skip_dtor.i46, label %call_dtor.i54

call_dtor.i54:                                    ; preds = %read_dtor.i51
  tail call void %dtor.i53(ptr nonnull %88)
  br label %skip_dtor.i46

skip_dtor.i46:                                    ; preds = %call_dtor.i54, %read_dtor.i51, %lookup_desc.i47, %do_free.i43
  tail call void @free(ptr %hdr.i40)
  br label %bucle_arc_release.exit55

bucle_arc_release.exit55:                         ; preds = %bucle_arc_release.exit38, %do_release.i39, %skip_dtor.i46
  ret i64 0
}

; Function Attrs: uwtable
define void @__bucle.src.6.refill(ptr captures(none) %0, ptr noundef nonnull align 8 dereferenceable(48) %1) local_unnamed_addr #0 {
entry:
  %hdr.i = getelementptr i8, ptr %1, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 8
  %2 = add i64 %rc.i, 1
  store i64 %2, ptr %hdr.i, align 8
  %3 = load ptr, ptr %0, align 8
  %4 = tail call ptr @buchar_dynarray_assign(ptr %3, ptr nonnull %1)
  store ptr %4, ptr %0, align 8
  %rc.i4 = load i64, ptr %hdr.i, align 8
  %rc1.i = add i64 %rc.i4, -1
  store i64 %rc1.i, ptr %hdr.i, align 8
  %5 = icmp eq i64 %rc1.i, 0
  br i1 %5, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %entry
  %tidp.i = getelementptr i8, ptr %1, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 8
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
  tail call void %dtor.i(ptr nonnull %1)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @free(ptr %hdr.i)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %entry, %skip_dtor.i
  ret void
}

; Function Attrs: uwtable
define i64 @__bucle.src.7.last_of(ptr %0) local_unnamed_addr #0 {
entry:
  %1 = alloca i64, align 8
  %2 = alloca i64, align 8
  %3 = alloca i64, align 8
  %4 = alloca i64, align 8
  %5 = icmp eq ptr %0, null
  br i1 %5, label %bucle_arc_retain.exit, label %do_retain.i

do_retain.i:                                      ; preds = %entry
  %hdr.i = getelementptr i8, ptr %0, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 4
  %6 = add i64 %rc.i, 1
  store i64 %6, ptr %hdr.i, align 4
  br label %bucle_arc_retain.exit

bucle_arc_retain.exit:                            ; preds = %entry, %do_retain.i
  %7 = tail call ptr @buchar_list_new(i64 8)
  store i64 0, ptr %1, align 8
  call void @buchar_list_append(ptr nonnull %7, ptr nonnull %1)
  store i64 0, ptr %2, align 8
  call void @buchar_list_append(ptr nonnull %7, ptr nonnull %2)
  store i64 0, ptr %3, align 8
  call void @buchar_list_append(ptr nonnull %7, ptr nonnull %3)
  store i64 0, ptr %4, align 8
  call void @buchar_list_append(ptr nonnull %7, ptr nonnull %4)
  %8 = tail call ptr @buchar_list_assign(ptr nonnull %7, ptr %0)
  %9 = getelementptr inbounds nuw i8, ptr %8, i64 8
  %10 = load i64, ptr %9, align 8, !tbaa !28
  %11 = add i64 %10, -1
  %12 = icmp sgt i64 %10, 0
  br i1 %12, label %do_release.i, label %13

13:                                               ; preds = %bucle_arc_retain.exit
  tail call fastcc void @buchar_list_oob(i64 noundef %11, i64 noundef %10)
  unreachable

do_release.i:                                     ; preds = %bucle_arc_retain.exit
  %14 = load ptr, ptr %8, align 8, !tbaa !31
  %15 = getelementptr inbounds nuw i8, ptr %8, i64 24
  %16 = load i64, ptr %15, align 8, !tbaa !32
  %17 = mul i64 %16, %11
  %18 = getelementptr inbounds i8, ptr %14, i64 %17
  %19 = load i64, ptr %18, align 4
  %hdr.i9 = getelementptr i8, ptr %8, i64 -16
  %rc.i10 = load i64, ptr %hdr.i9, align 8
  %rc1.i = add i64 %rc.i10, -1
  store i64 %rc1.i, ptr %hdr.i9, align 8
  %20 = icmp eq i64 %rc1.i, 0
  br i1 %20, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %do_release.i
  %tidp.i = getelementptr i8, ptr %8, i64 -8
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
  tail call void %dtor.i(ptr nonnull %8)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @free(ptr %hdr.i9)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %do_release.i, %skip_dtor.i
  br i1 %5, label %bucle_arc_release.exit27, label %do_release.i11

do_release.i11:                                   ; preds = %bucle_arc_release.exit
  %hdr.i12 = getelementptr i8, ptr %0, i64 -16
  %rc.i13 = load i64, ptr %hdr.i12, align 4
  %rc1.i14 = add i64 %rc.i13, -1
  store i64 %rc1.i14, ptr %hdr.i12, align 4
  %25 = icmp eq i64 %rc1.i14, 0
  br i1 %25, label %do_free.i15, label %bucle_arc_release.exit27

do_free.i15:                                      ; preds = %do_release.i11
  %tidp.i16 = getelementptr i8, ptr %0, i64 -8
  %tid.i17 = load i32, ptr %tidp.i16, align 4
  %26 = add i32 %tid.i17, -1
  %27 = icmp ult i32 %26, 63
  br i1 %27, label %lookup_desc.i19, label %skip_dtor.i18

lookup_desc.i19:                                  ; preds = %do_free.i15
  %idx.i20 = zext nneg i32 %tid.i17 to i64
  %slot.i21 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i20
  %desc.i22 = load ptr, ptr %slot.i21, align 8
  %28 = icmp eq ptr %desc.i22, null
  br i1 %28, label %skip_dtor.i18, label %read_dtor.i23

read_dtor.i23:                                    ; preds = %lookup_desc.i19
  %dtorp.i24 = getelementptr inbounds nuw i8, ptr %desc.i22, i64 16
  %dtor.i25 = load ptr, ptr %dtorp.i24, align 8
  %29 = icmp eq ptr %dtor.i25, null
  br i1 %29, label %skip_dtor.i18, label %call_dtor.i26

call_dtor.i26:                                    ; preds = %read_dtor.i23
  tail call void %dtor.i25(ptr nonnull %0)
  br label %skip_dtor.i18

skip_dtor.i18:                                    ; preds = %call_dtor.i26, %read_dtor.i23, %lookup_desc.i19, %do_free.i15
  tail call void @free(ptr %hdr.i12)
  br label %bucle_arc_release.exit27

bucle_arc_release.exit27:                         ; preds = %bucle_arc_release.exit, %do_release.i11, %skip_dtor.i18
  ret i64 %19
}

; Function Attrs: uwtable
define i64 @__bucle.src.7.relabel(ptr readonly captures(none) %0) local_unnamed_addr #0 {
entry:
  %1 = alloca { ptr, ptr }, align 8
  %2 = alloca { ptr, ptr }, align 8
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %2, i8 0, i64 16, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %1, ptr noundef nonnull align 1 dereferenceable(16) %0, i64 16, i1 false)
  %3 = load ptr, ptr %1, align 8
  %4 = icmp eq ptr %3, null
  br i1 %4, label %bucle_arc_retain.exit4.i, label %do_retain.i1.i

do_retain.i1.i:                                   ; preds = %entry
  %hdr.i2.i = getelementptr i8, ptr %3, i64 -16
  %rc.i3.i = load i64, ptr %hdr.i2.i, align 4
  %5 = add i64 %rc.i3.i, 1
  store i64 %5, ptr %hdr.i2.i, align 4
  br label %bucle_arc_retain.exit4.i

bucle_arc_retain.exit4.i:                         ; preds = %do_retain.i1.i, %entry
  %6 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %7 = load ptr, ptr %6, align 8
  %8 = icmp eq ptr %7, null
  br i1 %8, label %__arc_elem_witness_pair.exit, label %do_retain.i5.i

do_retain.i5.i:                                   ; preds = %bucle_arc_retain.exit4.i
  %hdr.i6.i = getelementptr i8, ptr %7, i64 -16
  %rc.i7.i = load i64, ptr %hdr.i6.i, align 4
  %9 = add i64 %rc.i7.i, 1
  store i64 %9, ptr %hdr.i6.i, align 4
  br label %__arc_elem_witness_pair.exit

__arc_elem_witness_pair.exit:                     ; preds = %bucle_arc_retain.exit4.i, %do_retain.i5.i
  %10 = tail call ptr @buchar_string_from_literal(ptr nonnull @.str.lit.76, i64 0)
  %11 = tail call ptr @buchar_list_new(i64 8)
  br i1 %4, label %do_release.i.i, label %do_retain.i.i

do_retain.i.i:                                    ; preds = %__arc_elem_witness_pair.exit
  %hdr.i.i = getelementptr i8, ptr %3, i64 -16
  %rc.i.i = load i64, ptr %hdr.i.i, align 4
  %12 = add i64 %rc.i.i, 1
  store i64 %12, ptr %hdr.i.i, align 4
  br label %do_release.i.i

do_release.i.i:                                   ; preds = %__arc_elem_witness_pair.exit, %do_retain.i.i
  %hdr.i1.i = getelementptr i8, ptr %10, i64 -16
  %rc.i2.i = load i64, ptr %hdr.i1.i, align 4
  %rc1.i.i = add i64 %rc.i2.i, -1
  store i64 %rc1.i.i, ptr %hdr.i1.i, align 4
  %13 = icmp eq i64 %rc1.i.i, 0
  br i1 %13, label %do_free.i.i, label %__arc_assign_pair.exit

do_free.i.i:                                      ; preds = %do_release.i.i
  %tidp.i.i = getelementptr i8, ptr %10, i64 -8
  %tid.i.i = load i32, ptr %tidp.i.i, align 4
  %14 = add i32 %tid.i.i, -1
  %15 = icmp ult i32 %14, 63
  br i1 %15, label %lookup_desc.i.i, label %skip_dtor.i.i

lookup_desc.i.i:                                  ; preds = %do_free.i.i
  %idx.i.i = zext nneg i32 %tid.i.i to i64
  %slot.i.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i
  %desc.i.i = load ptr, ptr %slot.i.i, align 8
  %16 = icmp eq ptr %desc.i.i, null
  br i1 %16, label %skip_dtor.i.i, label %read_dtor.i.i

read_dtor.i.i:                                    ; preds = %lookup_desc.i.i
  %dtorp.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i, i64 16
  %dtor.i.i = load ptr, ptr %dtorp.i.i, align 8
  %17 = icmp eq ptr %dtor.i.i, null
  br i1 %17, label %skip_dtor.i.i, label %call_dtor.i.i

call_dtor.i.i:                                    ; preds = %read_dtor.i.i
  tail call void %dtor.i.i(ptr nonnull %10)
  br label %skip_dtor.i.i

skip_dtor.i.i:                                    ; preds = %call_dtor.i.i, %read_dtor.i.i, %lookup_desc.i.i, %do_free.i.i
  tail call void @free(ptr %hdr.i1.i)
  br label %__arc_assign_pair.exit

__arc_assign_pair.exit:                           ; preds = %do_release.i.i, %skip_dtor.i.i
  %18 = getelementptr inbounds nuw i8, ptr %2, i64 8
  store ptr %3, ptr %2, align 8
  %19 = tail call ptr @buchar_list_assign(ptr nonnull %11, ptr %7)
  store ptr %19, ptr %18, align 8
  %20 = getelementptr inbounds nuw i8, ptr %19, i64 8
  %21 = load i64, ptr %20, align 8, !tbaa !28
  call void @__arc_elem_witness_pair(i64 2, ptr nonnull %2)
  call void @__arc_elem_witness_pair(i64 2, ptr nonnull %1)
  ret i64 %21
}

; Function Attrs: nofree nounwind uwtable
define noundef nonnull ptr @__bucle.src.4.made(i64 %0) local_unnamed_addr #1 {
entry:
  %1 = alloca i64, align 8
  store i64 %0, ptr %1, align 8
  %2 = call noundef nonnull align 8 dereferenceable(48) ptr @buchar_dynarray_new_shaped(i64 1, i64 8, ptr nonnull %1)
  ret ptr %2
}

; Function Attrs: uwtable
define void @__arc_elem_witness_pair(i64 %0, ptr captures(none) %1) local_unnamed_addr #0 {
entry:
  %2 = load ptr, ptr %1, align 8
  %3 = icmp eq ptr %2, null
  switch i64 %0, label %copyin [
    i64 2, label %destroy
    i64 1, label %retain
  ]

common.ret:                                       ; preds = %skip_dtor.i18, %do_release.i11, %bucle_arc_release.exit, %do_retain.i5, %bucle_arc_retain.exit4, %bucle_arc_retain.exit
  ret void

copyin:                                           ; preds = %entry
  br i1 %3, label %bucle_arc_retain.exit, label %do_retain.i

do_retain.i:                                      ; preds = %copyin
  %hdr.i = getelementptr i8, ptr %2, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 4
  %4 = add i64 %rc.i, 1
  store i64 %4, ptr %hdr.i, align 4
  br label %bucle_arc_retain.exit

bucle_arc_retain.exit:                            ; preds = %copyin, %do_retain.i
  %5 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %6 = load ptr, ptr %5, align 8
  %7 = tail call ptr @buchar_list_clone(ptr %6)
  store ptr %7, ptr %5, align 8
  br label %common.ret

retain:                                           ; preds = %entry
  br i1 %3, label %bucle_arc_retain.exit4, label %do_retain.i1

do_retain.i1:                                     ; preds = %retain
  %hdr.i2 = getelementptr i8, ptr %2, i64 -16
  %rc.i3 = load i64, ptr %hdr.i2, align 4
  %8 = add i64 %rc.i3, 1
  store i64 %8, ptr %hdr.i2, align 4
  br label %bucle_arc_retain.exit4

bucle_arc_retain.exit4:                           ; preds = %retain, %do_retain.i1
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %10 = load ptr, ptr %9, align 8
  %11 = icmp eq ptr %10, null
  br i1 %11, label %common.ret, label %do_retain.i5

do_retain.i5:                                     ; preds = %bucle_arc_retain.exit4
  %hdr.i6 = getelementptr i8, ptr %10, i64 -16
  %rc.i7 = load i64, ptr %hdr.i6, align 4
  %12 = add i64 %rc.i7, 1
  store i64 %12, ptr %hdr.i6, align 4
  br label %common.ret

destroy:                                          ; preds = %entry
  br i1 %3, label %bucle_arc_release.exit, label %do_release.i

do_release.i:                                     ; preds = %destroy
  %hdr.i9 = getelementptr i8, ptr %2, i64 -16
  %rc.i10 = load i64, ptr %hdr.i9, align 4
  %rc1.i = add i64 %rc.i10, -1
  store i64 %rc1.i, ptr %hdr.i9, align 4
  %13 = icmp eq i64 %rc1.i, 0
  br i1 %13, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %do_release.i
  %tidp.i = getelementptr i8, ptr %2, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %14 = add i32 %tid.i, -1
  %15 = icmp ult i32 %14, 63
  br i1 %15, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %16 = icmp eq ptr %desc.i, null
  br i1 %16, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %17 = icmp eq ptr %dtor.i, null
  br i1 %17, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %2)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @free(ptr %hdr.i9)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %destroy, %do_release.i, %skip_dtor.i
  %18 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %19 = load ptr, ptr %18, align 8
  %20 = icmp eq ptr %19, null
  br i1 %20, label %common.ret, label %do_release.i11

do_release.i11:                                   ; preds = %bucle_arc_release.exit
  %hdr.i12 = getelementptr i8, ptr %19, i64 -16
  %rc.i13 = load i64, ptr %hdr.i12, align 4
  %rc1.i14 = add i64 %rc.i13, -1
  store i64 %rc1.i14, ptr %hdr.i12, align 4
  %21 = icmp eq i64 %rc1.i14, 0
  br i1 %21, label %do_free.i15, label %common.ret

do_free.i15:                                      ; preds = %do_release.i11
  %tidp.i16 = getelementptr i8, ptr %19, i64 -8
  %tid.i17 = load i32, ptr %tidp.i16, align 4
  %22 = add i32 %tid.i17, -1
  %23 = icmp ult i32 %22, 63
  br i1 %23, label %lookup_desc.i19, label %skip_dtor.i18

lookup_desc.i19:                                  ; preds = %do_free.i15
  %idx.i20 = zext nneg i32 %tid.i17 to i64
  %slot.i21 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i20
  %desc.i22 = load ptr, ptr %slot.i21, align 8
  %24 = icmp eq ptr %desc.i22, null
  br i1 %24, label %skip_dtor.i18, label %read_dtor.i23

read_dtor.i23:                                    ; preds = %lookup_desc.i19
  %dtorp.i24 = getelementptr inbounds nuw i8, ptr %desc.i22, i64 16
  %dtor.i25 = load ptr, ptr %dtorp.i24, align 8
  %25 = icmp eq ptr %dtor.i25, null
  br i1 %25, label %skip_dtor.i18, label %call_dtor.i26

call_dtor.i26:                                    ; preds = %read_dtor.i23
  tail call void %dtor.i25(ptr nonnull %19)
  br label %skip_dtor.i18

skip_dtor.i18:                                    ; preds = %call_dtor.i26, %read_dtor.i23, %lookup_desc.i19, %do_free.i15
  tail call void @free(ptr %hdr.i12)
  br label %common.ret
}

; Function Attrs: uwtable
define void @__arc_assign_pair(ptr captures(none) %0, ptr readonly captures(none) %1) local_unnamed_addr #0 {
entry:
  %2 = load ptr, ptr %1, align 8
  %3 = icmp eq ptr %2, null
  br i1 %3, label %bucle_arc_retain.exit, label %do_retain.i

do_retain.i:                                      ; preds = %entry
  %hdr.i = getelementptr i8, ptr %2, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 4
  %4 = add i64 %rc.i, 1
  store i64 %4, ptr %hdr.i, align 4
  br label %bucle_arc_retain.exit

bucle_arc_retain.exit:                            ; preds = %entry, %do_retain.i
  %5 = load ptr, ptr %0, align 8
  %6 = icmp eq ptr %5, null
  br i1 %6, label %bucle_arc_release.exit, label %do_release.i

do_release.i:                                     ; preds = %bucle_arc_retain.exit
  %hdr.i1 = getelementptr i8, ptr %5, i64 -16
  %rc.i2 = load i64, ptr %hdr.i1, align 4
  %rc1.i = add i64 %rc.i2, -1
  store i64 %rc1.i, ptr %hdr.i1, align 4
  %7 = icmp eq i64 %rc1.i, 0
  br i1 %7, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %do_release.i
  %tidp.i = getelementptr i8, ptr %5, i64 -8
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
  tail call void %dtor.i(ptr nonnull %5)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @free(ptr %hdr.i1)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %bucle_arc_retain.exit, %do_release.i, %skip_dtor.i
  store ptr %2, ptr %0, align 8
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %13 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %14 = load ptr, ptr %13, align 8
  %15 = load ptr, ptr %12, align 8
  %16 = tail call ptr @buchar_list_assign(ptr %15, ptr %14)
  store ptr %16, ptr %12, align 8
  ret void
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
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.112, i64 noundef %0) #26
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_f64_noeol(double noundef %0) local_unnamed_addr #6 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.129, double noundef %0) #26
  ret void
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smax.i64(i64, i64) #7

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #8

; Function Attrs: mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define internal void @buchar_string_arc_destructor(ptr noundef readonly captures(none) %0) #9 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !33
  tail call void @free(ptr noundef %3)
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

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias noundef ptr @bucle_arc_alloc(i32 noundef %0) local_unnamed_addr #12 {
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
declare i64 @llvm.umax.i64(i64, i64) #7

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #13

; Function Attrs: nofree nounwind uwtable
define dso_local noundef nonnull ptr @buchar_string_from_literal(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #11 {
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
  store i64 %1, ptr %20, align 8, !tbaa !36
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
  store ptr %26, ptr %29, align 8, !tbaa !33
  store i8 0, ptr %26, align 1, !tbaa !37
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %26, ptr align 1 %0, i64 %1, i1 false)
  %30 = getelementptr inbounds i8, ptr %26, i64 %1
  store i8 0, ptr %30, align 1, !tbaa !37
  store i64 %1, ptr %payload.i.i, align 8, !tbaa !38
  ret ptr %payload.i.i
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i64 0, 2) i64 @buchar_string_eq(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #14 {
  %3 = load i64, ptr %0, align 8, !tbaa !38
  %4 = load i64, ptr %1, align 8, !tbaa !38
  %5 = icmp eq i64 %3, %4
  br i1 %5, label %6, label %14

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %8 = load ptr, ptr %7, align 8, !tbaa !33
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %10 = load ptr, ptr %9, align 8, !tbaa !33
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

; Function Attrs: mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @realloc(ptr allocptr noundef captures(none), i64 noundef) local_unnamed_addr #17

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_string_noeol(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !33
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.111, ptr noundef %3) #26
  ret void
}

; Function Attrs: nounwind uwtable
define internal void @buchar_dynarray_arc_destructor(ptr noundef readonly %0) #18 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %3 = load ptr, ptr %2, align 8, !tbaa !22
  %4 = load ptr, ptr %0, align 8, !tbaa !22
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %6 = load i64, ptr %5, align 8, !tbaa !24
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
  %18 = load i64, ptr %17, align 8, !tbaa !24
  %19 = mul i64 %18, %16
  %20 = getelementptr inbounds nuw i8, ptr %17, i64 8
  %21 = load i64, ptr %20, align 8, !tbaa !24
  %22 = mul i64 %19, %21
  %23 = getelementptr inbounds nuw i8, ptr %17, i64 16
  %24 = load i64, ptr %23, align 8, !tbaa !24
  %25 = mul i64 %22, %24
  %26 = getelementptr inbounds nuw i8, ptr %17, i64 24
  %27 = load i64, ptr %26, align 8, !tbaa !24
  %28 = mul i64 %25, %27
  %29 = getelementptr inbounds nuw i8, ptr %17, i64 32
  %30 = load i64, ptr %29, align 8, !tbaa !24
  %31 = mul i64 %28, %30
  %32 = getelementptr inbounds nuw i8, ptr %17, i64 40
  %33 = load i64, ptr %32, align 8, !tbaa !24
  %34 = mul i64 %31, %33
  %35 = getelementptr inbounds nuw i8, ptr %17, i64 48
  %36 = load i64, ptr %35, align 8, !tbaa !24
  %37 = mul i64 %34, %36
  %38 = getelementptr inbounds nuw i8, ptr %17, i64 56
  %39 = load i64, ptr %38, align 8, !tbaa !24
  %40 = mul i64 %37, %39
  %41 = add nuw nsw i64 %15, 8
  %42 = icmp eq i64 %41, %13
  br i1 %42, label %43, label %14, !llvm.loop !39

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
  %54 = load i64, ptr %53, align 8, !tbaa !24
  %55 = mul i64 %54, %51
  %56 = add nuw nsw i64 %50, 1
  %57 = add nuw nsw i64 %52, 1
  %58 = icmp eq i64 %57, %10
  br i1 %58, label %.loopexit, label %49, !llvm.loop !44

.loopexit:                                        ; preds = %49, %43, %1
  %59 = phi i64 [ 1, %1 ], [ %40, %43 ], [ %55, %49 ]
  %60 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %61 = load i64, ptr %60, align 8, !tbaa !24
  %.not.i = icmp ne ptr %3, null
  %62 = icmp sgt i64 %59, 0
  %or.cond.i = and i1 %.not.i, %62
  br i1 %or.cond.i, label %body.i, label %buchar_arc_elems_release_n.exit

body.i:                                           ; preds = %.loopexit, %body.i
  %j1.i = phi i64 [ %64, %body.i ], [ 0, %.loopexit ]
  %63 = mul i64 %j1.i, %61
  %slot.i = getelementptr i8, ptr %4, i64 %63
  tail call void %3(i64 2, ptr %slot.i) #26
  %64 = add nuw nsw i64 %j1.i, 1
  %exitcond.not.i = icmp eq i64 %64, %59
  br i1 %exitcond.not.i, label %buchar_arc_elems_release_n.exit.loopexit, label %body.i

buchar_arc_elems_release_n.exit.loopexit:         ; preds = %body.i
  %.pre = load ptr, ptr %0, align 8, !tbaa !22
  %.pre8 = load i64, ptr %5, align 8, !tbaa !24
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
declare ptr @llvm.ptrmask.p0.i64(ptr, i64) #7

; Function Attrs: nounwind uwtable
define internal void @buchar_list_arc_destructor(ptr noundef readonly captures(none) %0) #18 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %3 = load ptr, ptr %2, align 8, !tbaa !46
  %4 = load ptr, ptr %0, align 8, !tbaa !31
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %6 = load i64, ptr %5, align 8, !tbaa !28
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %8 = load i64, ptr %7, align 8, !tbaa !32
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
  %.pre = load ptr, ptr %0, align 8, !tbaa !31
  br label %buchar_arc_elems_release_n.exit

buchar_arc_elems_release_n.exit:                  ; preds = %buchar_arc_elems_release_n.exit.loopexit, %1
  %12 = phi ptr [ %.pre, %buchar_arc_elems_release_n.exit.loopexit ], [ %4, %1 ]
  tail call void @free(ptr noundef %12)
  ret void
}

; Function Attrs: nofree nounwind uwtable
define internal fastcc nonnull ptr @dynarray_alloc(i64 noundef %0, i64 noundef %1, i64 noundef range(i64 1, 0) %2) unnamed_addr #11 {
  %4 = load i32, ptr @kBucharDynArrayTypeId, align 4, !tbaa !13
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
  store i32 %count.i, ptr @kBucharDynArrayTypeId, align 4, !tbaa !13
  br label %10

10:                                               ; preds = %3, %bucle_arc_register_type.exit
  %11 = phi i32 [ %4, %3 ], [ %count.i, %bucle_arc_register_type.exit ]
  %12 = shl i64 %0, 3
  %13 = sub i64 9223372036854775736, %12
  %14 = icmp sgt i64 %2, %13
  br i1 %14, label %15, label %16

15:                                               ; preds = %10
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.60, i64 noundef %2) #26
  unreachable

16:                                               ; preds = %10
  %17 = add i64 %12, 71
  %18 = add i64 %17, %2
  %19 = icmp slt i64 %18, 0
  br i1 %19, label %20, label %21

20:                                               ; preds = %16
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.60, i64 noundef %18) #26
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
  %hdr.i = tail call ptr @calloc(i64 1, i64 %total.i)
  %28 = icmp eq ptr %hdr.i, null
  br i1 %28, label %bucle_arc_alloc_zeroed.exit.thread, label %bucle_arc_alloc_zeroed.exit

bucle_arc_alloc_zeroed.exit:                      ; preds = %alloc.i
  store i64 1, ptr %hdr.i, align 4
  %29 = getelementptr inbounds nuw i8, ptr %hdr.i, i64 8
  store i32 %11, ptr %29, align 4
  %payload.i = getelementptr i8, ptr %hdr.i, i64 16
  %30 = icmp eq ptr %payload.i, null
  br i1 %30, label %bucle_arc_alloc_zeroed.exit.thread, label %31

bucle_arc_alloc_zeroed.exit.thread:               ; preds = %21, %lookup.i, %alloc.i, %bucle_arc_alloc_zeroed.exit
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.60) #26
  unreachable

31:                                               ; preds = %bucle_arc_alloc_zeroed.exit
  %32 = getelementptr i8, ptr %hdr.i, i64 24
  store i64 %0, ptr %32, align 8, !tbaa !24
  %33 = getelementptr i8, ptr %hdr.i, i64 40
  store i64 %1, ptr %33, align 8, !tbaa !24
  ret ptr %payload.i
}

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, argmem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias noundef ptr @bucle_arc_alloc_zeroed(i32 noundef %0, i64 noundef %1) local_unnamed_addr #19 {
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
define dso_local nonnull ptr @buchar_dynarray_new_shaped(i64 noundef %0, i64 noundef %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #6 {
  %4 = icmp sgt i64 %0, 0
  br i1 %4, label %.preheader15, label %.loopexit14

5:                                                ; preds = %20
  %6 = icmp eq i32 %15, 0
  br i1 %6, label %36, label %.loopexit14

.preheader:                                       ; preds = %32, %34
  %7 = phi i64 [ %35, %34 ], [ %33, %32 ]
  %8 = getelementptr inbounds nuw i64, ptr %2, i64 %7
  %9 = load i64, ptr %8, align 8, !tbaa !47
  %10 = icmp sgt i64 %9, -1
  br i1 %10, label %12, label %.loopexit12

.loopexit12:                                      ; preds = %.preheader15, %.preheader
  %11 = phi i64 [ %9, %.preheader ], [ %28, %.preheader15 ]
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.60, i64 noundef %11) #26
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.60) #26
  unreachable

20:                                               ; preds = %.loopexit13
  %21 = extractvalue { i64, i1 } %17, 0
  %22 = add nuw nsw i64 %14, 1
  %23 = icmp eq i64 %22, %0
  br i1 %23, label %5, label %.preheader15, !llvm.loop !48

.preheader15:                                     ; preds = %3, %20
  %24 = phi i64 [ %21, %20 ], [ 1, %3 ]
  %25 = phi i64 [ %22, %20 ], [ 0, %3 ]
  %26 = phi i32 [ %15, %20 ], [ 0, %3 ]
  %27 = getelementptr inbounds nuw i64, ptr %2, i64 %25
  %28 = load i64, ptr %27, align 8, !tbaa !47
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
  br i1 %.not.not.not.not, label %.loopexit14, label %.preheader, !llvm.loop !49

36:                                               ; preds = %5
  %37 = icmp slt i64 %21, 0
  br i1 %37, label %38, label %.loopexit14

38:                                               ; preds = %36
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.60, i64 noundef %21) #26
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
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.60, i64 noundef %39) #26
  unreachable

45:                                               ; preds = %.loopexit14, %41
  %46 = mul i64 %39, %1
  %47 = tail call i64 @llvm.umax.i64(i64 %46, i64 1)
  %48 = shl i64 %0, 3
  %49 = sub i64 9223372036854775736, %48
  %50 = icmp ugt i64 %47, %49
  br i1 %50, label %51, label %52

51:                                               ; preds = %45
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.60, i64 noundef %39) #26
  unreachable

52:                                               ; preds = %45
  %53 = tail call fastcc ptr @dynarray_alloc(i64 noundef %0, i64 noundef %1, i64 noundef %47)
  br i1 %4, label %54, label %.loopexit

54:                                               ; preds = %52
  %55 = getelementptr inbounds nuw i8, ptr %53, i64 40
  %56 = icmp samesign ult i64 %0, 4
  br i1 %56, label %.preheader139, label %57

57:                                               ; preds = %54
  %58 = and i64 %0, 9223372036854775804
  br label %59

59:                                               ; preds = %59, %57
  %60 = phi i64 [ 0, %57 ], [ %67, %59 ]
  %61 = getelementptr inbounds nuw i64, ptr %2, i64 %60
  %62 = getelementptr inbounds nuw i8, ptr %61, i64 16
  %63 = load <2 x i64>, ptr %61, align 8, !tbaa !47
  %64 = load <2 x i64>, ptr %62, align 8, !tbaa !47
  %65 = getelementptr inbounds nuw i64, ptr %55, i64 %60
  %66 = getelementptr inbounds nuw i8, ptr %65, i64 16
  store <2 x i64> %63, ptr %65, align 8, !tbaa !24
  store <2 x i64> %64, ptr %66, align 8, !tbaa !24
  %67 = add nuw nsw i64 %60, 4
  %68 = icmp eq i64 %67, %58
  br i1 %68, label %69, label %59, !llvm.loop !51

69:                                               ; preds = %59
  %70 = icmp eq i64 %0, %58
  br i1 %70, label %.loopexit, label %.preheader139

.preheader139:                                    ; preds = %54, %69
  %.ph = phi i64 [ %58, %69 ], [ 0, %54 ]
  br label %78

.loopexit:                                        ; preds = %78, %69, %52
  %71 = getelementptr inbounds nuw i8, ptr %53, i64 8
  %72 = load i64, ptr %71, align 8, !tbaa !24
  %73 = shl i64 %72, 3
  %74 = getelementptr i8, ptr %53, i64 %73
  %75 = getelementptr i8, ptr %74, i64 71
  %76 = tail call align 32 ptr @llvm.ptrmask.p0.i64(ptr readonly %75, i64 -32)
  store ptr %76, ptr %53, align 8, !tbaa !22
  %77 = getelementptr inbounds nuw i8, ptr %53, i64 16
  store i64 %39, ptr %77, align 8, !tbaa !24
  ret ptr %53

78:                                               ; preds = %.preheader139, %78
  %79 = phi i64 [ %83, %78 ], [ %.ph, %.preheader139 ]
  %80 = getelementptr inbounds nuw i64, ptr %2, i64 %79
  %81 = load i64, ptr %80, align 8, !tbaa !47
  %82 = getelementptr inbounds nuw i64, ptr %55, i64 %79
  store i64 %81, ptr %82, align 8, !tbaa !24
  %83 = add nuw nsw i64 %79, 1
  %84 = icmp eq i64 %83, %0
  br i1 %84, label %.loopexit, label %78, !llvm.loop !53
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare { i64, i1 } @llvm.smul.with.overflow.i64(i64, i64) #7

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare { i64, i1 } @llvm.umul.with.overflow.i64(i64, i64) #7

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @calloc(i64 noundef, i64 noundef) local_unnamed_addr #20

; Function Attrs: cold nofree noreturn nounwind uwtable
define internal fastcc void @buchar_dynarray_oob(i64 noundef %0, i64 noundef %1) unnamed_addr #21 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.111, ptr noundef nonnull @.str.2.62) #26
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.112, i64 noundef %0) #26
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.111, ptr noundef nonnull @.str.3.63) #26
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.112, i64 noundef %1) #26
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.134)
  tail call void @exit(i32 noundef 1) #28
  unreachable
}

; Function Attrs: nofree nounwind uwtable
define dso_local ptr @buchar_dynarray_addr1(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #6 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %4 = icmp sgt i64 %1, -1
  %5 = load i64, ptr %3, align 8, !tbaa !24
  %6 = icmp slt i64 %1, %5
  %7 = select i1 %4, i1 %6, i1 false
  br i1 %7, label %9, label %8

8:                                                ; preds = %2
  tail call fastcc void @buchar_dynarray_oob(i64 noundef %1, i64 noundef %5)
  unreachable

9:                                                ; preds = %2
  %10 = load ptr, ptr %0, align 8, !tbaa !22
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %12 = load i64, ptr %11, align 8, !tbaa !24
  %13 = mul i64 %12, %1
  %14 = getelementptr inbounds i8, ptr %10, i64 %13
  ret ptr %14
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local ptr @buchar_dynarray_flat_addr(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #22 {
  %3 = load ptr, ptr %0, align 8, !tbaa !22
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %5 = load i64, ptr %4, align 8, !tbaa !24
  %6 = mul i64 %5, %1
  %7 = getelementptr inbounds i8, ptr %3, i64 %6
  ret ptr %7
}

; Function Attrs: nounwind uwtable
define internal fastcc noundef nonnull ptr @buchar_dynarray_clone(ptr noundef readonly captures(none) %0) unnamed_addr #18 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %3 = load i64, ptr %2, align 8, !tbaa !24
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
  %15 = load i64, ptr %14, align 8, !tbaa !24
  %16 = mul i64 %15, %13
  %17 = getelementptr inbounds nuw i8, ptr %14, i64 8
  %18 = load i64, ptr %17, align 8, !tbaa !24
  %19 = mul i64 %16, %18
  %20 = getelementptr inbounds nuw i8, ptr %14, i64 16
  %21 = load i64, ptr %20, align 8, !tbaa !24
  %22 = mul i64 %19, %21
  %23 = getelementptr inbounds nuw i8, ptr %14, i64 24
  %24 = load i64, ptr %23, align 8, !tbaa !24
  %25 = mul i64 %22, %24
  %26 = getelementptr inbounds nuw i8, ptr %14, i64 32
  %27 = load i64, ptr %26, align 8, !tbaa !24
  %28 = mul i64 %25, %27
  %29 = getelementptr inbounds nuw i8, ptr %14, i64 40
  %30 = load i64, ptr %29, align 8, !tbaa !24
  %31 = mul i64 %28, %30
  %32 = getelementptr inbounds nuw i8, ptr %14, i64 48
  %33 = load i64, ptr %32, align 8, !tbaa !24
  %34 = mul i64 %31, %33
  %35 = getelementptr inbounds nuw i8, ptr %14, i64 56
  %36 = load i64, ptr %35, align 8, !tbaa !24
  %37 = mul i64 %34, %36
  %38 = add nuw nsw i64 %12, 8
  %39 = icmp eq i64 %38, %10
  br i1 %39, label %40, label %11, !llvm.loop !54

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
  %51 = load i64, ptr %50, align 8, !tbaa !24
  %52 = mul i64 %51, %48
  %53 = add nuw nsw i64 %47, 1
  %54 = add nuw nsw i64 %49, 1
  %55 = icmp eq i64 %54, %7
  br i1 %55, label %.loopexit, label %46, !llvm.loop !55

.loopexit:                                        ; preds = %46, %40
  %56 = phi i64 [ %37, %40 ], [ %52, %46 ]
  %57 = icmp slt i64 %56, 0
  br i1 %57, label %58, label %59

58:                                               ; preds = %.loopexit
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.5.65, i64 noundef %56) #26
  unreachable

59:                                               ; preds = %1, %.loopexit
  %60 = phi i64 [ %56, %.loopexit ], [ 1, %1 ]
  %61 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %62 = load i64, ptr %61, align 8, !tbaa !24
  %63 = icmp eq i64 %62, 0
  br i1 %63, label %68, label %64

64:                                               ; preds = %59
  %65 = tail call { i64, i1 } @llvm.umul.with.overflow.i64(i64 %62, i64 %60)
  %66 = extractvalue { i64, i1 } %65, 1
  br i1 %66, label %67, label %68

67:                                               ; preds = %64
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.5.65, i64 noundef %60) #26
  unreachable

68:                                               ; preds = %59, %64
  %69 = mul i64 %62, %60
  %70 = tail call i64 @llvm.umax.i64(i64 %69, i64 1)
  %71 = tail call fastcc ptr @dynarray_alloc(i64 noundef %3, i64 noundef %62, i64 noundef %70)
  %72 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %73 = load ptr, ptr %72, align 8, !tbaa !22
  %74 = getelementptr inbounds nuw i8, ptr %71, i64 32
  store ptr %73, ptr %74, align 8, !tbaa !22
  %75 = getelementptr inbounds nuw i8, ptr %71, i64 40
  %76 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %77 = load i64, ptr %2, align 8, !tbaa !24
  %78 = shl i64 %77, 3
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %75, ptr nonnull align 1 %76, i64 %78, i1 false)
  %79 = getelementptr inbounds nuw i8, ptr %71, i64 8
  %80 = load i64, ptr %79, align 8, !tbaa !24
  %81 = shl i64 %80, 3
  %82 = getelementptr i8, ptr %71, i64 %81
  %83 = getelementptr i8, ptr %82, i64 71
  %84 = tail call align 32 ptr @llvm.ptrmask.p0.i64(ptr readonly %83, i64 -32)
  store ptr %84, ptr %71, align 8, !tbaa !22
  %85 = getelementptr inbounds nuw i8, ptr %71, i64 16
  store i64 %60, ptr %85, align 8, !tbaa !24
  %.not = icmp eq i64 %60, 0
  br i1 %.not, label %buchar_arc_elems_copyin_n.exit, label %86

86:                                               ; preds = %68
  %87 = load ptr, ptr %0, align 8, !tbaa !22
  %88 = load i64, ptr %61, align 8, !tbaa !24
  %89 = mul i64 %88, %60
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 32 %84, ptr align 1 %87, i64 %89, i1 false)
  %90 = load ptr, ptr %72, align 8, !tbaa !22
  %91 = load ptr, ptr %71, align 8, !tbaa !22
  %92 = load i64, ptr %61, align 8, !tbaa !24
  %.not.i = icmp eq ptr %90, null
  br i1 %.not.i, label %buchar_arc_elems_copyin_n.exit, label %body.i

body.i:                                           ; preds = %86, %body.i
  %j1.i = phi i64 [ %94, %body.i ], [ 0, %86 ]
  %93 = mul i64 %j1.i, %92
  %slot.i = getelementptr i8, ptr %91, i64 %93
  tail call void %90(i64 0, ptr %slot.i) #26
  %94 = add nuw nsw i64 %j1.i, 1
  %exitcond.not.i = icmp eq i64 %94, %60
  br i1 %exitcond.not.i, label %buchar_arc_elems_copyin_n.exit, label %body.i

buchar_arc_elems_copyin_n.exit:                   ; preds = %body.i, %86, %68
  ret ptr %71
}

; Function Attrs: nounwind uwtable
define dso_local noundef ptr @buchar_dynarray_assign(ptr noundef %0, ptr noundef readonly captures(address) %1) local_unnamed_addr #18 {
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
  %10 = load i64, ptr %9, align 8, !tbaa !24
  %11 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %12 = load i64, ptr %11, align 8, !tbaa !24
  %13 = icmp eq i64 %10, %12
  br i1 %13, label %14, label %do_release.i

14:                                               ; preds = %8
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %16 = load i64, ptr %15, align 8, !tbaa !24
  %17 = getelementptr inbounds nuw i8, ptr %1, i64 24
  %18 = load i64, ptr %17, align 8, !tbaa !24
  %19 = icmp eq i64 %16, %18
  br i1 %19, label %20, label %do_release.i

20:                                               ; preds = %14
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %22 = load ptr, ptr %21, align 8, !tbaa !22
  %23 = getelementptr inbounds nuw i8, ptr %1, i64 32
  %24 = load ptr, ptr %23, align 8, !tbaa !22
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
  tail call void %dtor.i(ptr nonnull %0) #26
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @free(ptr %hdr.i)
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
  %51 = load i64, ptr %50, align 8, !tbaa !24
  %52 = mul i64 %51, %49
  %53 = getelementptr inbounds nuw i8, ptr %50, i64 8
  %54 = load i64, ptr %53, align 8, !tbaa !24
  %55 = mul i64 %52, %54
  %56 = getelementptr inbounds nuw i8, ptr %50, i64 16
  %57 = load i64, ptr %56, align 8, !tbaa !24
  %58 = mul i64 %55, %57
  %59 = getelementptr inbounds nuw i8, ptr %50, i64 24
  %60 = load i64, ptr %59, align 8, !tbaa !24
  %61 = mul i64 %58, %60
  %62 = getelementptr inbounds nuw i8, ptr %50, i64 32
  %63 = load i64, ptr %62, align 8, !tbaa !24
  %64 = mul i64 %61, %63
  %65 = getelementptr inbounds nuw i8, ptr %50, i64 40
  %66 = load i64, ptr %65, align 8, !tbaa !24
  %67 = mul i64 %64, %66
  %68 = getelementptr inbounds nuw i8, ptr %50, i64 48
  %69 = load i64, ptr %68, align 8, !tbaa !24
  %70 = mul i64 %67, %69
  %71 = getelementptr inbounds nuw i8, ptr %50, i64 56
  %72 = load i64, ptr %71, align 8, !tbaa !24
  %73 = mul i64 %70, %72
  %74 = add nuw nsw i64 %48, 8
  %75 = icmp eq i64 %74, %46
  br i1 %75, label %76, label %47, !llvm.loop !56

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
  %87 = load i64, ptr %86, align 8, !tbaa !24
  %88 = mul i64 %87, %84
  %89 = add nuw nsw i64 %83, 1
  %90 = add nuw nsw i64 %85, 1
  %91 = icmp eq i64 %90, %43
  br i1 %91, label %.loopexit, label %82, !llvm.loop !57

.loopexit:                                        ; preds = %82, %76
  %92 = phi i64 [ %73, %76 ], [ %88, %82 ]
  %93 = icmp sgt i64 %92, 0
  br i1 %93, label %94, label %bucle_arc_release.exit

94:                                               ; preds = %40, %.loopexit
  %95 = phi i64 [ %92, %.loopexit ], [ 1, %40 ]
  %96 = load ptr, ptr %0, align 8, !tbaa !22
  %.not.i.not = icmp eq ptr %22, null
  br i1 %.not.i.not, label %buchar_arc_elems_release_n.exit, label %body.i

body.i:                                           ; preds = %94, %body.i
  %j1.i = phi i64 [ %98, %body.i ], [ 0, %94 ]
  %97 = mul i64 %j1.i, %16
  %slot.i9 = getelementptr i8, ptr %96, i64 %97
  tail call void %22(i64 2, ptr %slot.i9) #26
  %98 = add nuw nsw i64 %j1.i, 1
  %exitcond.not.i = icmp eq i64 %98, %95
  br i1 %exitcond.not.i, label %buchar_arc_elems_release_n.exit.loopexit, label %body.i

buchar_arc_elems_release_n.exit.loopexit:         ; preds = %body.i
  %.pre = load ptr, ptr %0, align 8, !tbaa !22
  %.pre21 = load i64, ptr %17, align 8, !tbaa !24
  br label %buchar_arc_elems_release_n.exit

buchar_arc_elems_release_n.exit:                  ; preds = %buchar_arc_elems_release_n.exit.loopexit, %94
  %99 = phi i64 [ %.pre21, %buchar_arc_elems_release_n.exit.loopexit ], [ %16, %94 ]
  %100 = phi ptr [ %.pre, %buchar_arc_elems_release_n.exit.loopexit ], [ %96, %94 ]
  %101 = load ptr, ptr %1, align 8, !tbaa !22
  %102 = mul i64 %99, %95
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %100, ptr align 1 %101, i64 %102, i1 false)
  %103 = load ptr, ptr %21, align 8, !tbaa !22
  %104 = load ptr, ptr %0, align 8, !tbaa !22
  %105 = load i64, ptr %15, align 8, !tbaa !24
  %.not.i10 = icmp eq ptr %103, null
  br i1 %.not.i10, label %bucle_arc_release.exit, label %body.i12

body.i12:                                         ; preds = %buchar_arc_elems_release_n.exit, %body.i12
  %j1.i13 = phi i64 [ %107, %body.i12 ], [ 0, %buchar_arc_elems_release_n.exit ]
  %106 = mul i64 %j1.i13, %105
  %slot.i14 = getelementptr i8, ptr %104, i64 %106
  tail call void %103(i64 0, ptr %slot.i14) #26
  %107 = add nuw nsw i64 %j1.i13, 1
  %exitcond.not.i15 = icmp eq i64 %107, %95
  br i1 %exitcond.not.i15, label %bucle_arc_release.exit, label %body.i12

bucle_arc_release.exit:                           ; preds = %body.i12, %buchar_arc_elems_release_n.exit, %skip_dtor.i, %do_release.i, %32, %.loopexit, %2
  %108 = phi ptr [ %33, %32 ], [ %0, %2 ], [ %0, %.loopexit ], [ %34, %skip_dtor.i ], [ %34, %do_release.i ], [ %0, %buchar_arc_elems_release_n.exit ], [ %0, %body.i12 ]
  ret ptr %108
}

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
define dso_local nonnull ptr @buchar_list_new(i64 noundef %0) local_unnamed_addr #11 {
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.7.67) #26
  unreachable

18:                                               ; preds = %bucle_arc_alloc.exit
  %19 = getelementptr i8, ptr %hdr.i, i64 40
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %payload.i, i8 0, i64 24, i1 false)
  store i64 %0, ptr %19, align 8, !tbaa !32
  %20 = getelementptr i8, ptr %hdr.i, i64 48
  store ptr null, ptr %20, align 8, !tbaa !46
  ret ptr %payload.i
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @buchar_list_len(ptr noundef readonly captures(none) %0) local_unnamed_addr #22 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %3 = load i64, ptr %2, align 8, !tbaa !28
  ret i64 %3
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define internal fastcc void @buchar_list_oob(i64 noundef %0, i64 noundef %1) unnamed_addr #21 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.111, ptr noundef nonnull @.str.9.69) #26
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.112, i64 noundef %0) #26
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.111, ptr noundef nonnull @.str.3.63) #26
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.112, i64 noundef %1) #26
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.134)
  tail call void @exit(i32 noundef 1) #28
  unreachable
}

; Function Attrs: nofree nounwind uwtable
define dso_local ptr @buchar_list_addr(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #6 {
  %3 = icmp sgt i64 %1, -1
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %5 = load i64, ptr %4, align 8, !tbaa !28
  %6 = icmp slt i64 %1, %5
  %7 = select i1 %3, i1 %6, i1 false
  br i1 %7, label %9, label %8

8:                                                ; preds = %2
  tail call fastcc void @buchar_list_oob(i64 noundef %1, i64 noundef %5)
  unreachable

9:                                                ; preds = %2
  %10 = load ptr, ptr %0, align 8, !tbaa !31
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %12 = load i64, ptr %11, align 8, !tbaa !32
  %13 = mul i64 %12, %1
  %14 = getelementptr inbounds i8, ptr %10, i64 %13
  ret ptr %14
}

; Function Attrs: nounwind uwtable
define dso_local void @buchar_list_append(ptr noundef captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #18 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load i64, ptr %3, align 8, !tbaa !28
  %5 = add i64 %4, 1
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %7 = load i64, ptr %6, align 8, !tbaa !58
  %8 = icmp slt i64 %7, %5
  br i1 %8, label %11, label %9

9:                                                ; preds = %2
  %10 = load ptr, ptr %0, align 8, !tbaa !31
  br label %36

11:                                               ; preds = %2
  %12 = tail call i64 @llvm.smax.i64(i64 %7, i64 4)
  br label %13

13:                                               ; preds = %13, %11
  %14 = phi i64 [ %12, %11 ], [ %16, %13 ]
  %15 = icmp slt i64 %14, %5
  %16 = shl i64 %14, 1
  br i1 %15, label %13, label %17, !llvm.loop !59

17:                                               ; preds = %13
  %18 = load ptr, ptr %0, align 8, !tbaa !31
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %20 = load i64, ptr %19, align 8, !tbaa !32
  %21 = icmp slt i64 %14, 0
  br i1 %21, label %22, label %23

22:                                               ; preds = %17
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.8.68, i64 noundef %14) #26
  unreachable

23:                                               ; preds = %17
  %24 = icmp eq i64 %20, 0
  br i1 %24, label %29, label %25

25:                                               ; preds = %23
  %26 = tail call { i64, i1 } @llvm.umul.with.overflow.i64(i64 %20, i64 %14)
  %27 = extractvalue { i64, i1 } %26, 1
  br i1 %27, label %28, label %29

28:                                               ; preds = %25
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.8.68, i64 noundef %14) #26
  unreachable

29:                                               ; preds = %25, %23
  %30 = mul i64 %20, %14
  %31 = tail call i64 @llvm.umax.i64(i64 %30, i64 1)
  %32 = tail call ptr @realloc(ptr noundef %18, i64 noundef %31) #29
  %33 = icmp eq ptr %32, null
  br i1 %33, label %34, label %35

34:                                               ; preds = %29
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.8.68) #26
  unreachable

35:                                               ; preds = %29
  store ptr %32, ptr %0, align 8, !tbaa !31
  store i64 %14, ptr %6, align 8, !tbaa !58
  br label %36

36:                                               ; preds = %9, %35
  %37 = phi ptr [ %10, %9 ], [ %32, %35 ]
  %38 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %39 = load i64, ptr %38, align 8, !tbaa !32
  %40 = mul i64 %39, %4
  %41 = getelementptr inbounds i8, ptr %37, i64 %40
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %41, ptr align 1 %1, i64 %39, i1 false)
  %42 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %43 = load ptr, ptr %42, align 8, !tbaa !46
  %.not.i = icmp eq ptr %43, null
  br i1 %.not.i, label %buchar_arc_elem_copyin.exit, label %do.i

do.i:                                             ; preds = %36
  tail call void %43(i64 0, ptr %41) #26
  br label %buchar_arc_elem_copyin.exit

buchar_arc_elem_copyin.exit:                      ; preds = %36, %do.i
  store i64 %5, ptr %3, align 8, !tbaa !28
  ret void
}

; Function Attrs: nounwind uwtable
define dso_local nonnull ptr @buchar_list_clone(ptr noundef readonly captures(none) %0) local_unnamed_addr #18 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %3 = load i64, ptr %2, align 8, !tbaa !32
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %5 = load i64, ptr %4, align 8, !tbaa !28
  %6 = load i32, ptr @kBucharListTypeId, align 4, !tbaa !13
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
  store i32 %count.i5.pre, ptr @kBucharListTypeId, align 4, !tbaa !13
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.7.67) #26
  unreachable

22:                                               ; preds = %bucle_arc_alloc.exit
  %23 = getelementptr i8, ptr %hdr.i, i64 40
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %payload.i, i8 0, i64 24, i1 false)
  store i64 %3, ptr %23, align 8, !tbaa !32
  %24 = getelementptr i8, ptr %hdr.i, i64 48
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %26 = load ptr, ptr %25, align 8, !tbaa !46
  store ptr %26, ptr %24, align 8, !tbaa !46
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
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.11.71, i64 noundef %5) #26
  unreachable

35:                                               ; preds = %31, %28
  %36 = tail call i64 @llvm.umax.i64(i64 %29, i64 1)
  %37 = tail call ptr @malloc(i64 noundef %36) #27
  %38 = icmp eq ptr %37, null
  br i1 %38, label %39, label %40

39:                                               ; preds = %35
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.11.71) #26
  unreachable

40:                                               ; preds = %35
  %41 = load ptr, ptr %0, align 8, !tbaa !31
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %37, ptr align 1 %41, i64 %29, i1 false)
  store ptr %37, ptr %payload.i, align 8, !tbaa !31
  %42 = getelementptr i8, ptr %hdr.i, i64 24
  store i64 %5, ptr %42, align 8, !tbaa !28
  %43 = getelementptr i8, ptr %hdr.i, i64 32
  store i64 %5, ptr %43, align 8, !tbaa !58
  %.not.i = icmp eq ptr %26, null
  br i1 %.not.i, label %buchar_arc_elems_copyin_n.exit, label %body.i

body.i:                                           ; preds = %40, %body.i
  %j1.i = phi i64 [ %45, %body.i ], [ 0, %40 ]
  %44 = mul i64 %j1.i, %3
  %slot.i8 = getelementptr i8, ptr %37, i64 %44
  tail call void %26(i64 0, ptr %slot.i8) #26
  %45 = add nuw nsw i64 %j1.i, 1
  %exitcond.not.i = icmp eq i64 %45, %5
  br i1 %exitcond.not.i, label %buchar_arc_elems_copyin_n.exit, label %body.i

buchar_arc_elems_copyin_n.exit:                   ; preds = %body.i, %40, %22
  ret ptr %payload.i
}

; Function Attrs: nounwind uwtable
define dso_local ptr @buchar_list_assign(ptr noundef %0, ptr noundef readonly captures(address) %1) local_unnamed_addr #18 {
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
  %10 = load i64, ptr %9, align 8, !tbaa !32
  %11 = getelementptr inbounds nuw i8, ptr %1, i64 24
  %12 = load i64, ptr %11, align 8, !tbaa !32
  %13 = icmp eq i64 %10, %12
  br i1 %13, label %14, label %do_release.i

14:                                               ; preds = %8
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %16 = load ptr, ptr %15, align 8, !tbaa !46
  %17 = getelementptr inbounds nuw i8, ptr %1, i64 32
  %18 = load ptr, ptr %17, align 8, !tbaa !46
  %19 = icmp eq ptr %16, %18
  br i1 %19, label %20, label %do_release.i

20:                                               ; preds = %14
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %22 = load i64, ptr %21, align 8, !tbaa !58
  %23 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %24 = load i64, ptr %23, align 8, !tbaa !28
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
  tail call void %dtor.i(ptr nonnull %0) #26
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @free(ptr %hdr.i)
  br label %bucle_arc_release.exit

34:                                               ; preds = %20
  %35 = load ptr, ptr %0, align 8, !tbaa !31
  %36 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %37 = load i64, ptr %36, align 8, !tbaa !28
  %.not.i = icmp ne ptr %16, null
  %38 = icmp sgt i64 %37, 0
  %or.cond.i = and i1 %.not.i, %38
  br i1 %or.cond.i, label %body.i, label %buchar_arc_elems_release_n.exit

body.i:                                           ; preds = %34, %body.i
  %j1.i = phi i64 [ %40, %body.i ], [ 0, %34 ]
  %39 = mul i64 %j1.i, %10
  %slot.i6 = getelementptr i8, ptr %35, i64 %39
  tail call void %16(i64 2, ptr %slot.i6) #26
  %40 = add nuw nsw i64 %j1.i, 1
  %exitcond.not.i = icmp eq i64 %40, %37
  br i1 %exitcond.not.i, label %buchar_arc_elems_release_n.exit, label %body.i

buchar_arc_elems_release_n.exit:                  ; preds = %body.i, %34
  %41 = icmp sgt i64 %24, 0
  br i1 %41, label %42, label %buchar_arc_elems_copyin_n.exit

42:                                               ; preds = %buchar_arc_elems_release_n.exit
  %43 = load ptr, ptr %0, align 8, !tbaa !31
  %44 = load ptr, ptr %1, align 8, !tbaa !31
  %45 = mul i64 %24, %10
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %43, ptr align 1 %44, i64 %45, i1 false)
  %46 = load ptr, ptr %15, align 8, !tbaa !46
  %47 = load ptr, ptr %0, align 8, !tbaa !31
  %.not.i7 = icmp eq ptr %46, null
  br i1 %.not.i7, label %buchar_arc_elems_copyin_n.exit, label %body.i9

body.i9:                                          ; preds = %42, %body.i9
  %j1.i10 = phi i64 [ %49, %body.i9 ], [ 0, %42 ]
  %48 = mul i64 %j1.i10, %10
  %slot.i11 = getelementptr i8, ptr %47, i64 %48
  tail call void %46(i64 0, ptr %slot.i11) #26
  %49 = add nuw nsw i64 %j1.i10, 1
  %exitcond.not.i12 = icmp eq i64 %49, %24
  br i1 %exitcond.not.i12, label %buchar_arc_elems_copyin_n.exit, label %body.i9

buchar_arc_elems_copyin_n.exit:                   ; preds = %body.i9, %42, %buchar_arc_elems_release_n.exit
  store i64 %24, ptr %36, align 8, !tbaa !28
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %skip_dtor.i, %do_release.i, %26, %2, %buchar_arc_elems_copyin_n.exit
  %50 = phi ptr [ %0, %buchar_arc_elems_copyin_n.exit ], [ %0, %2 ], [ %27, %26 ], [ %28, %do_release.i ], [ %28, %skip_dtor.i ]
  ret ptr %50
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #21 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.111, ptr noundef nonnull @.str.106) #26
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.111, ptr noundef %0) #26
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.135)
  tail call void @exit(i32 noundef 1) #28
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #21 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.111, ptr noundef nonnull @.str.2.108) #26
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.111, ptr noundef %0) #26
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.111, ptr noundef nonnull @.str.3.109) #26
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.112, i64 noundef %1) #26
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.136)
  tail call void @exit(i32 noundef 1) #28
  unreachable
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i64 0, 2) i64 @buchar_variant_eq(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #14 {
  %3 = load i64, ptr %0, align 8, !tbaa !60
  %4 = load i64, ptr %1, align 8, !tbaa !60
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
  %9 = load i64, ptr %8, align 8, !tbaa !47
  %10 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %11 = load i64, ptr %10, align 8, !tbaa !47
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
  %33 = load i64, ptr %32, align 8, !tbaa !47
  %34 = inttoptr i64 %33 to ptr
  %35 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %36 = load i64, ptr %35, align 8, !tbaa !47
  %37 = inttoptr i64 %36 to ptr
  %38 = load i64, ptr %34, align 8, !tbaa !38
  %39 = load i64, ptr %37, align 8, !tbaa !38
  %40 = icmp eq i64 %38, %39
  br i1 %40, label %41, label %buchar_string_eq.exit

41:                                               ; preds = %31
  %42 = getelementptr inbounds nuw i8, ptr %34, i64 16
  %43 = load ptr, ptr %42, align 8, !tbaa !33
  %44 = getelementptr inbounds nuw i8, ptr %37, i64 16
  %45 = load ptr, ptr %44, align 8, !tbaa !33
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
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.129, double noundef %0) #26
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.130, double noundef %1) #26
  %putchar = tail call i32 @putchar(i32 105)
  ret void
}

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #24

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #24

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #25

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #25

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
attributes #12 = { mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem0: none, target_mem1: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #13 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #14 = { mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #15 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: read) "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #16 = { mustprogress nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write) }
attributes #17 = { mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #18 = { nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #19 = { mustprogress nofree nounwind willreturn memory(readwrite, argmem: none, target_mem0: none, target_mem1: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #20 = { mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #21 = { cold nofree noreturn nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #22 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #23 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #24 = { nofree nounwind }
attributes #25 = { nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #26 = { nounwind }
attributes #27 = { allocsize(0) }
attributes #28 = { cold noreturn nounwind }
attributes #29 = { allocsize(1) }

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
!22 = !{!23, !23, i64 0}
!23 = !{!"any pointer", !15, i64 0}
!24 = !{!25, !25, i64 0}
!25 = !{!"_BitInt(64)", !15, i64 0}
!26 = !{!27, !27, i64 0}
!27 = !{!"double", !15, i64 0}
!28 = !{!29, !30, i64 8}
!29 = !{!"BucharList", !23, i64 0, !30, i64 8, !30, i64 16, !30, i64 24, !23, i64 32}
!30 = !{!"long long", !15, i64 0}
!31 = !{!29, !23, i64 0}
!32 = !{!29, !30, i64 24}
!33 = !{!34, !35, i64 16}
!34 = !{!"BucleString", !30, i64 0, !30, i64 8, !35, i64 16}
!35 = !{!"p1 omnipotent char", !23, i64 0}
!36 = !{!34, !30, i64 8}
!37 = !{!15, !15, i64 0}
!38 = !{!34, !30, i64 0}
!39 = distinct !{!39, !40, !41, !42, !43}
!40 = !{!"llvm.loop.mustprogress"}
!41 = !{!"llvm.loop.vectorize.width", i32 1}
!42 = !{!"llvm.loop.interleave.count", i32 1}
!43 = !{!"llvm.loop.unroll.runtime.disable"}
!44 = distinct !{!44, !45, !41, !42}
!45 = !{!"llvm.loop.unroll.disable"}
!46 = !{!29, !23, i64 32}
!47 = !{!30, !30, i64 0}
!48 = distinct !{!48, !40, !41, !42, !43}
!49 = distinct !{!49, !40, !50, !41, !42, !43}
!50 = !{!"llvm.loop.peeled.count", i32 1}
!51 = distinct !{!51, !40, !52, !43}
!52 = !{!"llvm.loop.isvectorized", i32 1}
!53 = distinct !{!53, !40, !43, !52}
!54 = distinct !{!54, !40, !41, !42, !43}
!55 = distinct !{!55, !45, !41, !42}
!56 = distinct !{!56, !40, !41, !42, !43}
!57 = distinct !{!57, !45, !41, !42}
!58 = !{!29, !30, i64 16}
!59 = distinct !{!59, !40, !41, !42, !43}
!60 = !{!61, !30, i64 0}
!61 = !{!"BucharVariant", !30, i64 0, !15, i64 8}
