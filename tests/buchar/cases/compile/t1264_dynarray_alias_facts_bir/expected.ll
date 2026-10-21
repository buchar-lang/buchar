; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@__bucle.src.1.x = local_unnamed_addr global ptr null
@__bucle.src.1.y = local_unnamed_addr global ptr null
@__bucle.src.1.z = local_unnamed_addr global ptr null
@kBucharDynArrayTypeId = internal unnamed_addr global i32 0, align 4
@kBucharDynArrayDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str.42, i64 40, ptr @buchar_dynarray_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str.42 = private unnamed_addr constant [9 x i8] c"dynarray\00", align 1
@.str.2.44 = private unnamed_addr constant [16 x i8] c"dynarray index \00", align 1
@.str.3.45 = private unnamed_addr constant [19 x i8] c" out of range [0, \00", align 1
@.str.76 = private unnamed_addr constant [34 x i8] c"runtime error: out of memory in '\00", align 1
@.str.2.78 = private unnamed_addr constant [17 x i8] c"runtime error: '\00", align 1
@.str.3.79 = private unnamed_addr constant [15 x i8] c"' cannot hold \00", align 1
@.str.6.82 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@kBucharStringTypeId = internal unnamed_addr global i32 0, align 4
@kBucharStringDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str.87, i64 24, ptr @buchar_string_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str.87 = private unnamed_addr constant [7 x i8] c"string\00", align 1
@.str.15.102 = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat
@.bucle_arc_site = private unnamed_addr constant [18 x i8] c"ARC type registry\00", align 1
@.str.1.124 = private unnamed_addr constant [3 x i8] c"%g\00", align 1
@.str.2.125 = private unnamed_addr constant [4 x i8] c"%+g\00", align 1
@str = private unnamed_addr constant [2 x i8] c")\00", align 1
@str.129 = private unnamed_addr constant [2 x i8] c"'\00", align 1
@str.130 = private unnamed_addr constant [10 x i8] c" elements\00", align 1

; Function Attrs: uwtable
define noundef i64 @main() local_unnamed_addr #0 {
entry:
  %0 = alloca i64, align 8
  store ptr null, ptr @__bucle.src.1.x, align 8
  %1 = alloca i64, align 8
  store ptr null, ptr @__bucle.src.1.y, align 8
  %2 = alloca i64, align 8
  store ptr null, ptr @__bucle.src.1.z, align 8
  store i64 3, ptr %1, align 8
  %3 = call noundef nonnull align 8 dereferenceable(48) ptr @buchar_dynarray_new_shaped(i64 1, i64 8, ptr nonnull %1)
  %4 = load ptr, ptr %3, align 8, !tbaa !22
  %5 = getelementptr inbounds nuw i8, ptr %3, i64 24
  store i64 5, ptr %4, align 4
  %6 = load ptr, ptr %3, align 8, !tbaa !22
  %7 = load i64, ptr %5, align 8, !tbaa !24
  %8 = getelementptr inbounds i8, ptr %6, i64 %7
  store i64 6, ptr %8, align 4
  %9 = load ptr, ptr %3, align 8, !tbaa !22
  %10 = load i64, ptr %5, align 8, !tbaa !24
  %11 = shl i64 %10, 1
  %12 = getelementptr inbounds i8, ptr %9, i64 %11
  store i64 7, ptr %12, align 4
  store ptr %3, ptr @__bucle.src.1.x, align 8
  store i64 3, ptr %2, align 8
  %13 = call noundef nonnull align 8 dereferenceable(48) ptr @buchar_dynarray_new_shaped(i64 1, i64 8, ptr nonnull %2)
  %14 = load ptr, ptr %13, align 8, !tbaa !22
  %15 = getelementptr inbounds nuw i8, ptr %13, i64 24
  store i64 9, ptr %14, align 4
  %16 = load ptr, ptr %13, align 8, !tbaa !22
  %17 = load i64, ptr %15, align 8, !tbaa !24
  %18 = getelementptr inbounds i8, ptr %16, i64 %17
  store i64 1, ptr %18, align 4
  %19 = load ptr, ptr %13, align 8, !tbaa !22
  %20 = load i64, ptr %15, align 8, !tbaa !24
  %21 = shl i64 %20, 1
  %22 = getelementptr inbounds i8, ptr %19, i64 %21
  store i64 2, ptr %22, align 4
  store ptr %13, ptr @__bucle.src.1.y, align 8
  %23 = load ptr, ptr @__bucle.src.1.x, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %0)
  %hdr.i.i = getelementptr i8, ptr %23, i64 -16
  %rc.i.i = load i64, ptr %hdr.i.i, align 4
  %24 = add i64 %rc.i.i, 1
  store i64 %24, ptr %hdr.i.i, align 4
  %hdr.i18.i = getelementptr i8, ptr %13, i64 -16
  %rc.i19.i = load i64, ptr %hdr.i18.i, align 8
  %25 = add i64 %rc.i19.i, 1
  store i64 %25, ptr %hdr.i18.i, align 8
  %26 = getelementptr inbounds nuw i8, ptr %23, i64 40
  %27 = load i64, ptr %26, align 8, !tbaa !24
  store i64 %27, ptr %0, align 8
  %28 = call noundef nonnull align 8 dereferenceable(48) ptr @buchar_dynarray_new_shaped(i64 1, i64 8, ptr nonnull %0)
  %29 = icmp sgt i64 %27, 0
  br i1 %29, label %for.body3.lr.ph.i, label %for.exit5.i

for.body3.lr.ph.i:                                ; preds = %entry
  %30 = load i64, ptr %26, align 8, !tbaa !24
  %31 = getelementptr inbounds nuw i8, ptr %13, i64 40
  %32 = load i64, ptr %31, align 8
  %33 = getelementptr inbounds nuw i8, ptr %28, i64 40
  %34 = load i64, ptr %33, align 8
  %35 = load ptr, ptr %23, align 8
  %36 = getelementptr inbounds nuw i8, ptr %23, i64 24
  %37 = load i64, ptr %36, align 8
  %38 = load ptr, ptr %13, align 8
  %39 = load i64, ptr %15, align 8
  %40 = load ptr, ptr %28, align 8
  %41 = getelementptr inbounds nuw i8, ptr %28, i64 24
  %42 = load i64, ptr %41, align 8
  %43 = add i64 %32, -9223372036854775807
  %smax.i = tail call i64 @llvm.smax.i64(i64 %43, i64 0)
  %44 = sub i64 %32, %smax.i
  %isnotneg.inv.i = icmp slt i64 %32, 0
  %45 = tail call i64 @llvm.smin.i64(i64 %27, i64 %44)
  %smin53.i = select i1 %isnotneg.inv.i, i64 0, i64 %45
  %46 = add i64 %30, -9223372036854775807
  %smax54.i = tail call i64 @llvm.smax.i64(i64 %46, i64 0)
  %47 = sub i64 %30, %smax54.i
  %isnotneg.inv71.i = icmp slt i64 %30, 0
  %48 = select i1 %isnotneg.inv71.i, i64 0, i64 %47
  %smin57.i = tail call i64 @llvm.smin.i64(i64 %smin53.i, i64 %48)
  %49 = add i64 %34, -9223372036854775807
  %smax58.i = tail call i64 @llvm.smax.i64(i64 %49, i64 0)
  %50 = sub i64 %34, %smax58.i
  %isnotneg.inv72.i = icmp slt i64 %34, 0
  %51 = select i1 %isnotneg.inv72.i, i64 0, i64 %50
  %smin61.i = tail call i64 @llvm.smin.i64(i64 %smin57.i, i64 %51)
  %.not.i = icmp slt i64 %smin61.i, 1
  br i1 %.not.i, label %for.body3.postloop.i.preheader, label %for.body3.i.preheader

for.body3.i.preheader:                            ; preds = %for.body3.lr.ph.i
  %xtraiter = and i64 %smin61.i, 3
  %52 = icmp ult i64 %smin61.i, 4
  br i1 %52, label %for.body3.i.epil.preheader, label %for.body3.i.preheader.new

for.body3.i.preheader.new:                        ; preds = %for.body3.i.preheader
  %unroll_iter = and i64 %smin61.i, 9223372036854775804
  br label %for.body3.i

for.body3.postloop.i.preheader:                   ; preds = %main.exit.selector.i, %for.body3.lr.ph.i
  %.048.postloop.i.ph = phi i64 [ %smin61.i, %main.exit.selector.i ], [ 0, %for.body3.lr.ph.i ]
  br label %for.body3.postloop.i

for.body3.i:                                      ; preds = %for.body3.i, %for.body3.i.preheader.new
  %.048.i = phi i64 [ 0, %for.body3.i.preheader.new ], [ %100, %for.body3.i ]
  %niter = phi i64 [ 0, %for.body3.i.preheader.new ], [ %niter.next.3, %for.body3.i ]
  %53 = mul i64 %.048.i, %37
  %54 = getelementptr inbounds i8, ptr %35, i64 %53
  %55 = load i64, ptr %54, align 4, !tbaa !26
  %56 = mul i64 %.048.i, %39
  %57 = getelementptr inbounds i8, ptr %38, i64 %56
  %58 = load i64, ptr %57, align 4, !tbaa !26
  %59 = sub i64 %55, %58
  %60 = icmp slt i64 %59, 0
  %61 = add nsw i64 %59, 1000000000
  %common.ret.op.i.i = select i1 %60, i64 %61, i64 %59
  %62 = mul i64 %.048.i, %42
  %63 = getelementptr inbounds i8, ptr %40, i64 %62
  store i64 %common.ret.op.i.i, ptr %63, align 4, !tbaa !26
  %64 = or disjoint i64 %.048.i, 1
  %65 = mul i64 %64, %37
  %66 = getelementptr inbounds i8, ptr %35, i64 %65
  %67 = load i64, ptr %66, align 4, !tbaa !26
  %68 = mul i64 %64, %39
  %69 = getelementptr inbounds i8, ptr %38, i64 %68
  %70 = load i64, ptr %69, align 4, !tbaa !26
  %71 = sub i64 %67, %70
  %72 = icmp slt i64 %71, 0
  %73 = add nsw i64 %71, 1000000000
  %common.ret.op.i.i.1 = select i1 %72, i64 %73, i64 %71
  %74 = mul i64 %64, %42
  %75 = getelementptr inbounds i8, ptr %40, i64 %74
  store i64 %common.ret.op.i.i.1, ptr %75, align 4, !tbaa !26
  %76 = or disjoint i64 %.048.i, 2
  %77 = mul i64 %76, %37
  %78 = getelementptr inbounds i8, ptr %35, i64 %77
  %79 = load i64, ptr %78, align 4, !tbaa !26
  %80 = mul i64 %76, %39
  %81 = getelementptr inbounds i8, ptr %38, i64 %80
  %82 = load i64, ptr %81, align 4, !tbaa !26
  %83 = sub i64 %79, %82
  %84 = icmp slt i64 %83, 0
  %85 = add nsw i64 %83, 1000000000
  %common.ret.op.i.i.2 = select i1 %84, i64 %85, i64 %83
  %86 = mul i64 %76, %42
  %87 = getelementptr inbounds i8, ptr %40, i64 %86
  store i64 %common.ret.op.i.i.2, ptr %87, align 4, !tbaa !26
  %88 = or disjoint i64 %.048.i, 3
  %89 = mul i64 %88, %37
  %90 = getelementptr inbounds i8, ptr %35, i64 %89
  %91 = load i64, ptr %90, align 4, !tbaa !26
  %92 = mul i64 %88, %39
  %93 = getelementptr inbounds i8, ptr %38, i64 %92
  %94 = load i64, ptr %93, align 4, !tbaa !26
  %95 = sub i64 %91, %94
  %96 = icmp slt i64 %95, 0
  %97 = add nsw i64 %95, 1000000000
  %common.ret.op.i.i.3 = select i1 %96, i64 %97, i64 %95
  %98 = mul i64 %88, %42
  %99 = getelementptr inbounds i8, ptr %40, i64 %98
  store i64 %common.ret.op.i.i.3, ptr %99, align 4, !tbaa !26
  %100 = add nuw nsw i64 %.048.i, 4
  %niter.next.3 = add i64 %niter, 4
  %niter.ncmp.3 = icmp eq i64 %niter.next.3, %unroll_iter
  br i1 %niter.ncmp.3, label %main.exit.selector.i.unr-lcssa, label %for.body3.i

.loopexit.i:                                      ; preds = %for.body3.postloop.i
  tail call fastcc void @buchar_dynarray_oob(i64 noundef %.048.postloop.i, i64 noundef %30)
  unreachable

.loopexit63.i:                                    ; preds = %buchar_dynarray_addr1.exit.postloop.i
  tail call fastcc void @buchar_dynarray_oob(i64 noundef %.048.postloop.i, i64 noundef %32)
  unreachable

.loopexit64.i:                                    ; preds = %buchar_dynarray_addr1.exit20.postloop.i
  tail call fastcc void @buchar_dynarray_oob(i64 noundef %.048.postloop.i, i64 noundef %34)
  unreachable

main.exit.selector.i.unr-lcssa:                   ; preds = %for.body3.i
  %lcmp.mod.not = icmp eq i64 %xtraiter, 0
  br i1 %lcmp.mod.not, label %main.exit.selector.i, label %for.body3.i.epil.preheader

for.body3.i.epil.preheader:                       ; preds = %main.exit.selector.i.unr-lcssa, %for.body3.i.preheader
  %.048.i.epil.init = phi i64 [ 0, %for.body3.i.preheader ], [ %100, %main.exit.selector.i.unr-lcssa ]
  %lcmp.mod73 = icmp ne i64 %xtraiter, 0
  tail call void @llvm.assume(i1 %lcmp.mod73)
  br label %for.body3.i.epil

for.body3.i.epil:                                 ; preds = %for.body3.i.epil, %for.body3.i.epil.preheader
  %.048.i.epil = phi i64 [ %112, %for.body3.i.epil ], [ %.048.i.epil.init, %for.body3.i.epil.preheader ]
  %epil.iter = phi i64 [ %epil.iter.next, %for.body3.i.epil ], [ 0, %for.body3.i.epil.preheader ]
  %101 = mul i64 %.048.i.epil, %37
  %102 = getelementptr inbounds i8, ptr %35, i64 %101
  %103 = load i64, ptr %102, align 4, !tbaa !26
  %104 = mul i64 %.048.i.epil, %39
  %105 = getelementptr inbounds i8, ptr %38, i64 %104
  %106 = load i64, ptr %105, align 4, !tbaa !26
  %107 = sub i64 %103, %106
  %108 = icmp slt i64 %107, 0
  %109 = add nsw i64 %107, 1000000000
  %common.ret.op.i.i.epil = select i1 %108, i64 %109, i64 %107
  %110 = mul i64 %.048.i.epil, %42
  %111 = getelementptr inbounds i8, ptr %40, i64 %110
  store i64 %common.ret.op.i.i.epil, ptr %111, align 4, !tbaa !26
  %112 = add nuw nsw i64 %.048.i.epil, 1
  %epil.iter.next = add i64 %epil.iter, 1
  %epil.iter.cmp.not = icmp eq i64 %epil.iter.next, %xtraiter
  br i1 %epil.iter.cmp.not, label %main.exit.selector.i, label %for.body3.i.epil, !llvm.loop !28

main.exit.selector.i:                             ; preds = %for.body3.i.epil, %main.exit.selector.i.unr-lcssa
  %113 = icmp samesign ult i64 %smin61.i, %27
  br i1 %113, label %for.body3.postloop.i.preheader, label %for.exit5.i

for.exit5.i:                                      ; preds = %buchar_dynarray_addr1.exit21.postloop.i, %main.exit.selector.i, %entry
  %rc.i23.i = load i64, ptr %hdr.i.i, align 4
  %rc1.i.i = add i64 %rc.i23.i, -1
  store i64 %rc1.i.i, ptr %hdr.i.i, align 4
  %114 = icmp eq i64 %rc1.i.i, 0
  br i1 %114, label %do_free.i.i, label %bucle_arc_release.exit.i

do_free.i.i:                                      ; preds = %for.exit5.i
  %tidp.i.i = getelementptr i8, ptr %23, i64 -8
  %tid.i.i = load i32, ptr %tidp.i.i, align 4
  %115 = add i32 %tid.i.i, -1
  %116 = icmp ult i32 %115, 63
  br i1 %116, label %lookup_desc.i.i, label %skip_dtor.i.i

lookup_desc.i.i:                                  ; preds = %do_free.i.i
  %idx.i.i = zext nneg i32 %tid.i.i to i64
  %slot.i.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i
  %desc.i.i = load ptr, ptr %slot.i.i, align 8
  %117 = icmp eq ptr %desc.i.i, null
  br i1 %117, label %skip_dtor.i.i, label %read_dtor.i.i

read_dtor.i.i:                                    ; preds = %lookup_desc.i.i
  %dtorp.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i, i64 16
  %dtor.i.i = load ptr, ptr %dtorp.i.i, align 8
  %118 = icmp eq ptr %dtor.i.i, null
  br i1 %118, label %skip_dtor.i.i, label %call_dtor.i.i

call_dtor.i.i:                                    ; preds = %read_dtor.i.i
  tail call void %dtor.i.i(ptr nonnull align 8 dereferenceable(48) %23)
  br label %skip_dtor.i.i

skip_dtor.i.i:                                    ; preds = %call_dtor.i.i, %read_dtor.i.i, %lookup_desc.i.i, %do_free.i.i
  tail call void @free(ptr %hdr.i.i)
  br label %bucle_arc_release.exit.i

bucle_arc_release.exit.i:                         ; preds = %skip_dtor.i.i, %for.exit5.i
  %rc.i25.i = load i64, ptr %hdr.i18.i, align 8
  %rc1.i26.i = add i64 %rc.i25.i, -1
  store i64 %rc1.i26.i, ptr %hdr.i18.i, align 8
  %119 = icmp eq i64 %rc1.i26.i, 0
  br i1 %119, label %do_free.i27.i, label %__bucle.src.8.subtract.exit

do_free.i27.i:                                    ; preds = %bucle_arc_release.exit.i
  %tidp.i28.i = getelementptr i8, ptr %13, i64 -8
  %tid.i29.i = load i32, ptr %tidp.i28.i, align 8
  %120 = add i32 %tid.i29.i, -1
  %121 = icmp ult i32 %120, 63
  br i1 %121, label %lookup_desc.i31.i, label %skip_dtor.i30.i

lookup_desc.i31.i:                                ; preds = %do_free.i27.i
  %idx.i32.i = zext nneg i32 %tid.i29.i to i64
  %slot.i33.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i32.i
  %desc.i34.i = load ptr, ptr %slot.i33.i, align 8
  %122 = icmp eq ptr %desc.i34.i, null
  br i1 %122, label %skip_dtor.i30.i, label %read_dtor.i35.i

read_dtor.i35.i:                                  ; preds = %lookup_desc.i31.i
  %dtorp.i36.i = getelementptr inbounds nuw i8, ptr %desc.i34.i, i64 16
  %dtor.i37.i = load ptr, ptr %dtorp.i36.i, align 8
  %123 = icmp eq ptr %dtor.i37.i, null
  br i1 %123, label %skip_dtor.i30.i, label %call_dtor.i38.i

call_dtor.i38.i:                                  ; preds = %read_dtor.i35.i
  tail call void %dtor.i37.i(ptr nonnull align 8 dereferenceable(48) %13)
  br label %skip_dtor.i30.i

skip_dtor.i30.i:                                  ; preds = %call_dtor.i38.i, %read_dtor.i35.i, %lookup_desc.i31.i, %do_free.i27.i
  tail call void @free(ptr %hdr.i18.i)
  br label %__bucle.src.8.subtract.exit

for.body3.postloop.i:                             ; preds = %for.body3.postloop.i.preheader, %buchar_dynarray_addr1.exit21.postloop.i
  %.048.postloop.i = phi i64 [ %138, %buchar_dynarray_addr1.exit21.postloop.i ], [ %.048.postloop.i.ph, %for.body3.postloop.i.preheader ]
  %124 = icmp slt i64 %.048.postloop.i, %30
  br i1 %124, label %buchar_dynarray_addr1.exit.postloop.i, label %.loopexit.i

buchar_dynarray_addr1.exit.postloop.i:            ; preds = %for.body3.postloop.i
  %125 = icmp slt i64 %.048.postloop.i, %32
  br i1 %125, label %buchar_dynarray_addr1.exit20.postloop.i, label %.loopexit63.i

buchar_dynarray_addr1.exit20.postloop.i:          ; preds = %buchar_dynarray_addr1.exit.postloop.i
  %126 = icmp slt i64 %.048.postloop.i, %34
  br i1 %126, label %buchar_dynarray_addr1.exit21.postloop.i, label %.loopexit64.i

buchar_dynarray_addr1.exit21.postloop.i:          ; preds = %buchar_dynarray_addr1.exit20.postloop.i
  %127 = mul i64 %.048.postloop.i, %37
  %128 = getelementptr inbounds i8, ptr %35, i64 %127
  %129 = load i64, ptr %128, align 4, !tbaa !26
  %130 = mul i64 %.048.postloop.i, %39
  %131 = getelementptr inbounds i8, ptr %38, i64 %130
  %132 = load i64, ptr %131, align 4, !tbaa !26
  %133 = sub i64 %129, %132
  %134 = icmp slt i64 %133, 0
  %135 = add nsw i64 %133, 1000000000
  %common.ret.op.i.postloop.i = select i1 %134, i64 %135, i64 %133
  %136 = mul i64 %.048.postloop.i, %42
  %137 = getelementptr inbounds i8, ptr %40, i64 %136
  store i64 %common.ret.op.i.postloop.i, ptr %137, align 4, !tbaa !26
  %138 = add nuw nsw i64 %.048.postloop.i, 1
  %139 = icmp slt i64 %138, %27
  br i1 %139, label %for.body3.postloop.i, label %for.exit5.i, !llvm.loop !30, !loop_constrainer.loop.clone !34

__bucle.src.8.subtract.exit:                      ; preds = %bucle_arc_release.exit.i, %skip_dtor.i30.i
  call void @llvm.lifetime.end.p0(ptr nonnull %0)
  store ptr %28, ptr @__bucle.src.1.z, align 8
  %140 = getelementptr inbounds nuw i8, ptr %28, i64 40
  %141 = load i64, ptr %140, align 8, !tbaa !24
  %142 = icmp sgt i64 %141, 0
  br i1 %142, label %buchar_dynarray_addr1.exit, label %143

143:                                              ; preds = %__bucle.src.8.subtract.exit
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 0, i64 noundef %141)
  unreachable

buchar_dynarray_addr1.exit:                       ; preds = %__bucle.src.8.subtract.exit
  %144 = load ptr, ptr %28, align 8, !tbaa !22
  %145 = load i64, ptr %144, align 4, !tbaa !26
  %146 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.82, i64 noundef %145) #25
  %putchar.i = tail call i32 @putchar(i32 10)
  %147 = load ptr, ptr @__bucle.src.1.z, align 8, !tbaa !22, !nonnull !34, !dereferenceable !35, !align !36, !noundef !34
  %148 = getelementptr inbounds nuw i8, ptr %147, i64 40
  %149 = load i64, ptr %148, align 8, !tbaa !24
  %150 = icmp sgt i64 %149, 2
  br i1 %150, label %buchar_dynarray_addr1.exit1, label %151

151:                                              ; preds = %buchar_dynarray_addr1.exit
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 2, i64 noundef %149)
  unreachable

buchar_dynarray_addr1.exit1:                      ; preds = %buchar_dynarray_addr1.exit
  %152 = load ptr, ptr %147, align 8, !tbaa !22
  %153 = getelementptr inbounds nuw i8, ptr %147, i64 24
  %154 = load i64, ptr %153, align 8, !tbaa !24
  %155 = shl i64 %154, 1
  %156 = getelementptr inbounds i8, ptr %152, i64 %155
  %157 = load i64, ptr %156, align 4, !tbaa !26
  %158 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.82, i64 noundef %157) #25
  %putchar.i2 = tail call i32 @putchar(i32 10)
  %159 = load ptr, ptr @__bucle.src.1.x, align 8
  %160 = icmp eq ptr %159, null
  br i1 %160, label %bucle_arc_release.exit, label %do_release.i

do_release.i:                                     ; preds = %buchar_dynarray_addr1.exit1
  %hdr.i = getelementptr i8, ptr %159, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 4
  %rc1.i = add i64 %rc.i, -1
  store i64 %rc1.i, ptr %hdr.i, align 4
  %161 = icmp eq i64 %rc1.i, 0
  br i1 %161, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %do_release.i
  %tidp.i = getelementptr i8, ptr %159, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %162 = add i32 %tid.i, -1
  %163 = icmp ult i32 %162, 63
  br i1 %163, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %164 = icmp eq ptr %desc.i, null
  br i1 %164, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %165 = icmp eq ptr %dtor.i, null
  br i1 %165, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %159)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @free(ptr %hdr.i)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %buchar_dynarray_addr1.exit1, %do_release.i, %skip_dtor.i
  %166 = load ptr, ptr @__bucle.src.1.y, align 8
  %167 = icmp eq ptr %166, null
  br i1 %167, label %bucle_arc_release.exit19, label %do_release.i3

do_release.i3:                                    ; preds = %bucle_arc_release.exit
  %hdr.i4 = getelementptr i8, ptr %166, i64 -16
  %rc.i5 = load i64, ptr %hdr.i4, align 4
  %rc1.i6 = add i64 %rc.i5, -1
  store i64 %rc1.i6, ptr %hdr.i4, align 4
  %168 = icmp eq i64 %rc1.i6, 0
  br i1 %168, label %do_free.i7, label %bucle_arc_release.exit19

do_free.i7:                                       ; preds = %do_release.i3
  %tidp.i8 = getelementptr i8, ptr %166, i64 -8
  %tid.i9 = load i32, ptr %tidp.i8, align 4
  %169 = add i32 %tid.i9, -1
  %170 = icmp ult i32 %169, 63
  br i1 %170, label %lookup_desc.i11, label %skip_dtor.i10

lookup_desc.i11:                                  ; preds = %do_free.i7
  %idx.i12 = zext nneg i32 %tid.i9 to i64
  %slot.i13 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i12
  %desc.i14 = load ptr, ptr %slot.i13, align 8
  %171 = icmp eq ptr %desc.i14, null
  br i1 %171, label %skip_dtor.i10, label %read_dtor.i15

read_dtor.i15:                                    ; preds = %lookup_desc.i11
  %dtorp.i16 = getelementptr inbounds nuw i8, ptr %desc.i14, i64 16
  %dtor.i17 = load ptr, ptr %dtorp.i16, align 8
  %172 = icmp eq ptr %dtor.i17, null
  br i1 %172, label %skip_dtor.i10, label %call_dtor.i18

call_dtor.i18:                                    ; preds = %read_dtor.i15
  tail call void %dtor.i17(ptr nonnull %166)
  br label %skip_dtor.i10

skip_dtor.i10:                                    ; preds = %call_dtor.i18, %read_dtor.i15, %lookup_desc.i11, %do_free.i7
  tail call void @free(ptr %hdr.i4)
  br label %bucle_arc_release.exit19

bucle_arc_release.exit19:                         ; preds = %bucle_arc_release.exit, %do_release.i3, %skip_dtor.i10
  %173 = load ptr, ptr @__bucle.src.1.z, align 8
  %174 = icmp eq ptr %173, null
  br i1 %174, label %bucle_arc_release.exit36, label %do_release.i20

do_release.i20:                                   ; preds = %bucle_arc_release.exit19
  %hdr.i21 = getelementptr i8, ptr %173, i64 -16
  %rc.i22 = load i64, ptr %hdr.i21, align 4
  %rc1.i23 = add i64 %rc.i22, -1
  store i64 %rc1.i23, ptr %hdr.i21, align 4
  %175 = icmp eq i64 %rc1.i23, 0
  br i1 %175, label %do_free.i24, label %bucle_arc_release.exit36

do_free.i24:                                      ; preds = %do_release.i20
  %tidp.i25 = getelementptr i8, ptr %173, i64 -8
  %tid.i26 = load i32, ptr %tidp.i25, align 4
  %176 = add i32 %tid.i26, -1
  %177 = icmp ult i32 %176, 63
  br i1 %177, label %lookup_desc.i28, label %skip_dtor.i27

lookup_desc.i28:                                  ; preds = %do_free.i24
  %idx.i29 = zext nneg i32 %tid.i26 to i64
  %slot.i30 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i29
  %desc.i31 = load ptr, ptr %slot.i30, align 8
  %178 = icmp eq ptr %desc.i31, null
  br i1 %178, label %skip_dtor.i27, label %read_dtor.i32

read_dtor.i32:                                    ; preds = %lookup_desc.i28
  %dtorp.i33 = getelementptr inbounds nuw i8, ptr %desc.i31, i64 16
  %dtor.i34 = load ptr, ptr %dtorp.i33, align 8
  %179 = icmp eq ptr %dtor.i34, null
  br i1 %179, label %skip_dtor.i27, label %call_dtor.i35

call_dtor.i35:                                    ; preds = %read_dtor.i32
  tail call void %dtor.i34(ptr nonnull %173)
  br label %skip_dtor.i27

skip_dtor.i27:                                    ; preds = %call_dtor.i35, %read_dtor.i32, %lookup_desc.i28, %do_free.i24
  tail call void @free(ptr %hdr.i21)
  br label %bucle_arc_release.exit36

bucle_arc_release.exit36:                         ; preds = %bucle_arc_release.exit19, %do_release.i20, %skip_dtor.i27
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

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #3

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_i64_noeol(i64 noundef %0) local_unnamed_addr #4 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.82, i64 noundef %0) #25
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_f64_noeol(double noundef %0) local_unnamed_addr #4 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.124, double noundef %0) #25
  ret void
}

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #5

; Function Attrs: nounwind uwtable
define internal void @buchar_dynarray_arc_destructor(ptr noundef readonly %0) #6 {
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
  br i1 %42, label %43, label %14, !llvm.loop !37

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
  br i1 %58, label %.loopexit, label %49, !llvm.loop !42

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
  tail call void %3(i64 2, ptr %slot.i) #25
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

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write)
declare void @llvm.assume(i1 noundef) #7

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare ptr @llvm.ptrmask.p0.i64(ptr, i64) #8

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

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, argmem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias noundef ptr @bucle_arc_alloc_zeroed(i32 noundef %0, i64 noundef %1) local_unnamed_addr #11 {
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
define dso_local nonnull ptr @buchar_dynarray_new_shaped(i64 noundef %0, i64 noundef %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #10 {
  %4 = icmp sgt i64 %0, 0
  br i1 %4, label %.preheader15, label %.loopexit14

5:                                                ; preds = %20
  %6 = icmp eq i32 %15, 0
  br i1 %6, label %36, label %.loopexit14

.preheader:                                       ; preds = %32, %34
  %7 = phi i64 [ %35, %34 ], [ %33, %32 ]
  %8 = getelementptr inbounds nuw i64, ptr %2, i64 %7
  %9 = load i64, ptr %8, align 8, !tbaa !26
  %10 = icmp sgt i64 %9, -1
  br i1 %10, label %12, label %.loopexit12

.loopexit12:                                      ; preds = %.preheader15, %.preheader
  %11 = phi i64 [ %9, %.preheader ], [ %28, %.preheader15 ]
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.42, i64 noundef %11) #25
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.42) #25
  unreachable

20:                                               ; preds = %.loopexit13
  %21 = extractvalue { i64, i1 } %17, 0
  %22 = add nuw nsw i64 %14, 1
  %23 = icmp eq i64 %22, %0
  br i1 %23, label %5, label %.preheader15, !llvm.loop !43

.preheader15:                                     ; preds = %3, %20
  %24 = phi i64 [ %21, %20 ], [ 1, %3 ]
  %25 = phi i64 [ %22, %20 ], [ 0, %3 ]
  %26 = phi i32 [ %15, %20 ], [ 0, %3 ]
  %27 = getelementptr inbounds nuw i64, ptr %2, i64 %25
  %28 = load i64, ptr %27, align 8, !tbaa !26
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
  br i1 %.not.not.not, label %.loopexit14, label %.preheader, !llvm.loop !44

36:                                               ; preds = %5
  %37 = icmp slt i64 %21, 0
  br i1 %37, label %38, label %.loopexit14

38:                                               ; preds = %36
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.42, i64 noundef %21) #25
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
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.42, i64 noundef %39) #25
  unreachable

45:                                               ; preds = %.loopexit14, %41
  %46 = mul i64 %39, %1
  %47 = tail call i64 @llvm.umax.i64(i64 %46, i64 1)
  %48 = shl i64 %0, 3
  %49 = sub i64 9223372036854775736, %48
  %50 = icmp ugt i64 %47, %49
  br i1 %50, label %51, label %52

51:                                               ; preds = %45
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.42, i64 noundef %39) #25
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
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.42, i64 noundef range(i64 1, 0) %47) #25
  unreachable

63:                                               ; preds = %59
  %64 = add i64 %48, 71
  %65 = add i64 %64, %47
  %66 = icmp slt i64 %65, 0
  br i1 %66, label %67, label %68

67:                                               ; preds = %63
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.42, i64 noundef %65) #25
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.42) #25
  unreachable

dynarray_alloc.exit:                              ; preds = %bucle_arc_alloc_zeroed.exit.i
  %78 = getelementptr i8, ptr %hdr.i.i, i64 24
  store i64 %0, ptr %78, align 8, !tbaa !24
  %79 = getelementptr i8, ptr %hdr.i.i, i64 40
  store i64 %1, ptr %79, align 8, !tbaa !24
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
  %89 = load <2 x i64>, ptr %87, align 8, !tbaa !26
  %90 = load <2 x i64>, ptr %88, align 8, !tbaa !26
  %91 = getelementptr inbounds nuw i64, ptr %81, i64 %86
  %92 = getelementptr inbounds nuw i8, ptr %91, i64 16
  store <2 x i64> %89, ptr %91, align 8, !tbaa !24
  store <2 x i64> %90, ptr %92, align 8, !tbaa !24
  %93 = add nuw nsw i64 %86, 4
  %94 = icmp eq i64 %93, %84
  br i1 %94, label %95, label %85, !llvm.loop !46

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
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 8 %scevgep, ptr align 8 %scevgep78, i64 %100, i1 false), !tbaa !48
  %.pre = load i64, ptr %78, align 8, !tbaa !24
  %.pre79 = shl i64 %.pre, 3
  br label %.loopexit

.loopexit:                                        ; preds = %.loopexit.loopexit, %95, %dynarray_alloc.exit
  %.pre-phi = phi i64 [ %.pre79, %.loopexit.loopexit ], [ %48, %95 ], [ %48, %dynarray_alloc.exit ]
  %101 = getelementptr i8, ptr %payload.i.i, i64 %.pre-phi
  %102 = getelementptr i8, ptr %101, i64 71
  %103 = tail call align 32 ptr @llvm.ptrmask.p0.i64(ptr readonly %102, i64 -32)
  store ptr %103, ptr %payload.i.i, align 8, !tbaa !22
  %104 = getelementptr i8, ptr %hdr.i.i, i64 32
  store i64 %39, ptr %104, align 8, !tbaa !24
  ret ptr %payload.i.i
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare { i64, i1 } @llvm.smul.with.overflow.i64(i64, i64) #8

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare { i64, i1 } @llvm.umul.with.overflow.i64(i64, i64) #8

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umax.i64(i64, i64) #8

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @buchar_dynarray_dimension(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #12 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %4 = getelementptr inbounds i64, ptr %3, i64 %1
  %5 = load i64, ptr %4, align 8, !tbaa !24
  ret i64 %5
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #13

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #14

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @calloc(i64 noundef, i64 noundef) local_unnamed_addr #15

; Function Attrs: cold nofree noreturn nounwind uwtable
define internal fastcc void @buchar_dynarray_oob(i64 noundef %0, i64 noundef %1) unnamed_addr #16 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.15.102, ptr noundef nonnull @.str.2.44) #25
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.82, i64 noundef %0) #25
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.15.102, ptr noundef nonnull @.str.3.45) #25
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.82, i64 noundef %1) #25
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #26
  unreachable
}

; Function Attrs: nofree nounwind uwtable
define dso_local ptr @buchar_dynarray_addr1(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #4 {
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
define dso_local ptr @buchar_dynarray_flat_addr(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #12 {
  %3 = load ptr, ptr %0, align 8, !tbaa !22
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %5 = load i64, ptr %4, align 8, !tbaa !24
  %6 = mul i64 %5, %1
  %7 = getelementptr inbounds i8, ptr %3, i64 %6
  ret ptr %7
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @bucle_arc_refcount(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #17 {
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
declare dso_local i32 @memcmp(ptr noundef captures(none), ptr noundef captures(none), i64 noundef) local_unnamed_addr #18

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias noundef ptr @bucle_arc_alloc(i32 noundef %0) local_unnamed_addr #19 {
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

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #16 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.15.102, ptr noundef nonnull @.str.76) #25
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.15.102, ptr noundef %0) #25
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.129)
  tail call void @exit(i32 noundef 1) #26
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #16 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.15.102, ptr noundef nonnull @.str.2.78) #25
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.15.102, ptr noundef %0) #25
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.15.102, ptr noundef nonnull @.str.3.79) #25
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.82, i64 noundef %1) #25
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.130)
  tail call void @exit(i32 noundef 1) #26
  unreachable
}

; Function Attrs: mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define internal void @buchar_string_arc_destructor(ptr noundef readonly captures(none) %0) #20 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !49
  tail call void @free(ptr noundef %3)
  ret void
}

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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.87) #25
  unreachable

19:                                               ; preds = %bucle_arc_alloc.exit.i
  %20 = getelementptr i8, ptr %hdr.i.i, i64 24
  store i64 %1, ptr %20, align 8, !tbaa !52
  %21 = add i64 %1, 1
  %22 = icmp slt i64 %21, 0
  br i1 %22, label %23, label %24

23:                                               ; preds = %19
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.87, i64 noundef %21) #25
  unreachable

24:                                               ; preds = %19
  %25 = tail call i64 @llvm.umax.i64(i64 %21, i64 1)
  %26 = tail call ptr @malloc(i64 noundef %25) #27
  %27 = icmp eq ptr %26, null
  br i1 %27, label %28, label %buchar_string_alloc.exit

28:                                               ; preds = %24
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.87) #25
  unreachable

buchar_string_alloc.exit:                         ; preds = %24
  %29 = getelementptr i8, ptr %hdr.i.i, i64 32
  store ptr %26, ptr %29, align 8, !tbaa !49
  store i8 0, ptr %26, align 1, !tbaa !48
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %26, ptr align 1 %0, i64 %1, i1 false)
  %30 = getelementptr inbounds i8, ptr %26, i64 %1
  store i8 0, ptr %30, align 1, !tbaa !48
  store i64 %1, ptr %payload.i.i, align 8, !tbaa !53
  ret ptr %payload.i.i
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i64 0, 2) i64 @buchar_string_eq(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #21 {
  %3 = load i64, ptr %0, align 8, !tbaa !53
  %4 = load i64, ptr %1, align 8, !tbaa !53
  %5 = icmp eq i64 %3, %4
  br i1 %5, label %6, label %14

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %8 = load ptr, ptr %7, align 8, !tbaa !49
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %10 = load ptr, ptr %9, align 8, !tbaa !49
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
  %3 = load ptr, ptr %2, align 8, !tbaa !49
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.15.102, ptr noundef %3) #25
  ret void
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i64 0, 2) i64 @buchar_variant_eq(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #21 {
  %3 = load i64, ptr %0, align 8, !tbaa !54
  %4 = load i64, ptr %1, align 8, !tbaa !54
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
  %9 = load i64, ptr %8, align 8, !tbaa !26
  %10 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %11 = load i64, ptr %10, align 8, !tbaa !26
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
  %33 = load i64, ptr %32, align 8, !tbaa !26
  %34 = inttoptr i64 %33 to ptr
  %35 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %36 = load i64, ptr %35, align 8, !tbaa !26
  %37 = inttoptr i64 %36 to ptr
  %38 = load i64, ptr %34, align 8, !tbaa !53
  %39 = load i64, ptr %37, align 8, !tbaa !53
  %40 = icmp eq i64 %38, %39
  br i1 %40, label %41, label %buchar_string_eq.exit

41:                                               ; preds = %31
  %42 = getelementptr inbounds nuw i8, ptr %34, i64 16
  %43 = load ptr, ptr %42, align 8, !tbaa !49
  %44 = getelementptr inbounds nuw i8, ptr %37, i64 16
  %45 = load ptr, ptr %44, align 8, !tbaa !49
  %46 = tail call i32 @memcmp(ptr noundef %43, ptr noundef %45, i64 noundef %38)
  %47 = icmp eq i32 %46, 0
  br label %buchar_string_eq.exit

buchar_string_eq.exit:                            ; preds = %41, %31, %6, %19, %25, %2, %13, %7
  %.shrunk = phi i1 [ false, %6 ], [ %30, %25 ], [ %12, %7 ], [ %18, %13 ], [ false, %2 ], [ false, %19 ], [ %47, %41 ], [ false, %31 ]
  %48 = zext i1 %.shrunk to i64
  ret i64 %48
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_complex_noeol(double noundef %0, double noundef %1) local_unnamed_addr #4 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.124, double noundef %0) #25
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.125, double noundef %1) #25
  %putchar = tail call i32 @putchar(i32 105)
  ret void
}

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #22

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #22

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smax.i64(i64, i64) #23

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smin.i64(i64, i64) #23

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #24

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #24

attributes #0 = { uwtable }
attributes #1 = { nofree nounwind uwtable }
attributes #2 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable }
attributes #3 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #4 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #5 = { nofree noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #6 = { nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #7 = { mustprogress nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write) }
attributes #8 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #9 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #10 = { nofree nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #11 = { mustprogress nofree nounwind willreturn memory(readwrite, argmem: none, target_mem0: none, target_mem1: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #12 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #13 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #14 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #15 = { mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #16 = { cold nofree noreturn nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #17 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #18 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: read) "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #19 = { mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem0: none, target_mem1: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #20 = { mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #21 = { mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #22 = { nofree nounwind }
attributes #23 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #24 = { nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #25 = { nounwind }
attributes #26 = { cold noreturn nounwind }
attributes #27 = { allocsize(0) }

!llvm.dbg.cu = !{!0, !2, !4, !6, !8, !10}
!llvm.ident = !{!12}
!llvm.errno.tbaa = !{!13}
!llvm.module.flags = !{!17, !18, !19, !20, !21}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "languages/buchar/runtime\\buchar_rt.c", directory: ".")
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "languages/buchar/runtime\\buchar_collections_rt.c", directory: ".")
!4 = distinct !DICompileUnit(language: DW_LANG_C11, file: !5, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!5 = !DIFile(filename: "src/compiler/backend/runtime/fragments\\bucle_oom_rt.c", directory: ".")
!6 = distinct !DICompileUnit(language: DW_LANG_C11, file: !7, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!7 = !DIFile(filename: "languages/buchar/runtime\\buchar_string_rt.c", directory: ".")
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
!27 = !{!"long long", !15, i64 0}
!28 = distinct !{!28, !29}
!29 = !{!"llvm.loop.unroll.disable"}
!30 = distinct !{!30, !29, !31, !32, !33}
!31 = !{!"llvm.loop.vectorize.enable", i1 false}
!32 = !{!"llvm.loop.licm_versioning.disable"}
!33 = !{!"llvm.loop.distribute.enable", i1 false}
!34 = !{}
!35 = !{i64 48}
!36 = !{i64 8}
!37 = distinct !{!37, !38, !39, !40, !41}
!38 = !{!"llvm.loop.mustprogress"}
!39 = !{!"llvm.loop.vectorize.width", i32 1}
!40 = !{!"llvm.loop.interleave.count", i32 1}
!41 = !{!"llvm.loop.unroll.runtime.disable"}
!42 = distinct !{!42, !29, !39, !40}
!43 = distinct !{!43, !38, !39, !40, !41}
!44 = distinct !{!44, !38, !45, !39, !40, !41}
!45 = !{!"llvm.loop.peeled.count", i32 1}
!46 = distinct !{!46, !38, !47, !41}
!47 = !{!"llvm.loop.isvectorized", i32 1}
!48 = !{!15, !15, i64 0}
!49 = !{!50, !51, i64 16}
!50 = !{!"BucleString", !27, i64 0, !27, i64 8, !51, i64 16}
!51 = !{!"p1 omnipotent char", !23, i64 0}
!52 = !{!50, !27, i64 8}
!53 = !{!50, !27, i64 0}
!54 = !{!55, !27, i64 0}
!55 = !{!"BucharVariant", !27, i64 0, !15, i64 8}
