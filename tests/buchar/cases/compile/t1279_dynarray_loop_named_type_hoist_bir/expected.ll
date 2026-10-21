; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@__bucle.src.1.a = local_unnamed_addr global ptr null
@__bucle.src.1.b = local_unnamed_addr global ptr null
@kBucharDynArrayTypeId = internal unnamed_addr global i32 0, align 4
@kBucharDynArrayDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str.42, i64 40, ptr @buchar_dynarray_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str.42 = private unnamed_addr constant [9 x i8] c"dynarray\00", align 1
@.str.2.44 = private unnamed_addr constant [16 x i8] c"dynarray index \00", align 1
@.str.3.45 = private unnamed_addr constant [19 x i8] c" out of range [0, \00", align 1
@.str.82 = private unnamed_addr constant [34 x i8] c"runtime error: out of memory in '\00", align 1
@.str.2.84 = private unnamed_addr constant [17 x i8] c"runtime error: '\00", align 1
@.str.3.85 = private unnamed_addr constant [15 x i8] c"' cannot hold \00", align 1
@.str.6.88 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@kBucharStringTypeId = internal unnamed_addr global i32 0, align 4
@kBucharStringDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str.93, i64 24, ptr @buchar_string_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str.93 = private unnamed_addr constant [7 x i8] c"string\00", align 1
@.str.15.108 = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat
@.bucle_arc_site = private unnamed_addr constant [18 x i8] c"ARC type registry\00", align 1
@.str.1.130 = private unnamed_addr constant [3 x i8] c"%g\00", align 1
@.str.2.131 = private unnamed_addr constant [4 x i8] c"%+g\00", align 1
@str = private unnamed_addr constant [2 x i8] c")\00", align 1
@str.135 = private unnamed_addr constant [2 x i8] c"'\00", align 1
@str.136 = private unnamed_addr constant [10 x i8] c" elements\00", align 1

; Function Attrs: uwtable
define noundef i64 @main() local_unnamed_addr #0 {
entry:
  store ptr null, ptr @__bucle.src.1.a, align 8
  %0 = alloca i64, align 8
  store ptr null, ptr @__bucle.src.1.b, align 8
  %1 = alloca i64, align 8
  store i64 3, ptr %0, align 8
  %2 = call noundef nonnull align 8 dereferenceable(48) ptr @buchar_dynarray_new_shaped(i64 1, i64 8, ptr nonnull %0)
  %3 = load ptr, ptr %2, align 8, !tbaa !22
  %4 = getelementptr inbounds nuw i8, ptr %2, i64 24
  store double 1.000000e+00, ptr %3, align 8
  %5 = load ptr, ptr %2, align 8, !tbaa !22
  %6 = load i64, ptr %4, align 8, !tbaa !24
  %7 = getelementptr inbounds i8, ptr %5, i64 %6
  store double 2.000000e+00, ptr %7, align 8
  %8 = load ptr, ptr %2, align 8, !tbaa !22
  %9 = load i64, ptr %4, align 8, !tbaa !24
  %10 = shl i64 %9, 1
  %11 = getelementptr inbounds i8, ptr %8, i64 %10
  store double 3.000000e+00, ptr %11, align 8
  store ptr %2, ptr @__bucle.src.1.a, align 8
  store i64 3, ptr %1, align 8
  %12 = call noundef nonnull align 8 dereferenceable(48) ptr @buchar_dynarray_new_shaped(i64 1, i64 8, ptr nonnull %1)
  store ptr %12, ptr @__bucle.src.1.b, align 8
  %13 = load ptr, ptr @__bucle.src.1.a, align 8
  %hdr.i.i = getelementptr i8, ptr %13, i64 -16
  %rc.i.i = load i64, ptr %hdr.i.i, align 4
  %14 = add i64 %rc.i.i, 1
  store i64 %14, ptr %hdr.i.i, align 4
  %15 = load ptr, ptr %13, align 8, !tbaa !22
  %16 = ptrtoint ptr %15 to i64
  %17 = load ptr, ptr @__bucle.src.1.b, align 8, !nonnull !26, !dereferenceable !27, !align !28, !noundef !26
  %18 = load ptr, ptr %17, align 8, !tbaa !22
  %19 = ptrtoint ptr %18 to i64
  %20 = getelementptr inbounds nuw i8, ptr %17, i64 40
  %21 = load i64, ptr %20, align 8, !tbaa !24
  %22 = getelementptr inbounds nuw i8, ptr %13, i64 40
  %23 = load i64, ptr %22, align 8, !tbaa !24
  %24 = icmp sgt i64 %23, 0
  br i1 %24, label %for.body1.lr.ph.i, label %for.exit3.i

for.body1.lr.ph.i:                                ; preds = %entry
  %25 = add i64 %21, -9223372036854775807
  %smax.i = tail call i64 @llvm.smax.i64(i64 %25, i64 0)
  %26 = sub i64 %21, %smax.i
  %isnotneg.inv.i = icmp slt i64 %21, 0
  %27 = tail call i64 @llvm.smin.i64(i64 %23, i64 %26)
  %28 = tail call i64 @llvm.smax.i64(i64 %27, i64 0)
  %.not.i190 = icmp slt i64 %26, 1
  %.not.i = select i1 %isnotneg.inv.i, i1 true, i1 %.not.i190
  br i1 %.not.i, label %for.body1.postloop.i.preheader, label %iter.check

for.body1.postloop.i.preheader:                   ; preds = %main.exit.selector.i, %for.body1.lr.ph.i
  %.016.postloop.i.ph = phi i64 [ %28, %main.exit.selector.i ], [ 0, %for.body1.lr.ph.i ]
  br label %for.body1.postloop.i

iter.check:                                       ; preds = %for.body1.lr.ph.i
  %min.iters.check = icmp ult i64 %27, 4
  %29 = sub i64 %19, %16
  %diff.check = icmp ult i64 %29, 128
  %or.cond = select i1 %min.iters.check, i1 true, i1 %diff.check
  br i1 %or.cond, label %for.body1.i.preheader, label %vector.main.loop.iter.check

vector.main.loop.iter.check:                      ; preds = %iter.check
  %min.iters.check220 = icmp ult i64 %27, 16
  br i1 %min.iters.check220, label %vec.epilog.ph, label %vector.ph

vector.ph:                                        ; preds = %vector.main.loop.iter.check
  %n.mod.vf = and i64 %27, 12
  %n.vec = and i64 %27, 9223372036854775792
  br label %vector.body

vector.body:                                      ; preds = %vector.body, %vector.ph
  %index = phi i64 [ 0, %vector.ph ], [ %index.next, %vector.body ]
  %30 = shl i64 %index, 3
  %31 = getelementptr inbounds i8, ptr %15, i64 %30
  %32 = getelementptr inbounds nuw i8, ptr %31, i64 32
  %33 = getelementptr inbounds nuw i8, ptr %31, i64 64
  %34 = getelementptr inbounds nuw i8, ptr %31, i64 96
  %wide.load = load <4 x double>, ptr %31, align 8, !tbaa !29
  %wide.load221 = load <4 x double>, ptr %32, align 8, !tbaa !29
  %wide.load222 = load <4 x double>, ptr %33, align 8, !tbaa !29
  %wide.load223 = load <4 x double>, ptr %34, align 8, !tbaa !29
  %35 = fmul <4 x double> %wide.load, splat (double 2.000000e+00)
  %36 = fmul <4 x double> %wide.load221, splat (double 2.000000e+00)
  %37 = fmul <4 x double> %wide.load222, splat (double 2.000000e+00)
  %38 = fmul <4 x double> %wide.load223, splat (double 2.000000e+00)
  %39 = fadd <4 x double> %wide.load, %35
  %40 = fadd <4 x double> %wide.load221, %36
  %41 = fadd <4 x double> %wide.load222, %37
  %42 = fadd <4 x double> %wide.load223, %38
  %43 = getelementptr inbounds i8, ptr %18, i64 %30
  %44 = getelementptr inbounds nuw i8, ptr %43, i64 32
  %45 = getelementptr inbounds nuw i8, ptr %43, i64 64
  %46 = getelementptr inbounds nuw i8, ptr %43, i64 96
  store <4 x double> %39, ptr %43, align 8, !tbaa !29
  store <4 x double> %40, ptr %44, align 8, !tbaa !29
  store <4 x double> %41, ptr %45, align 8, !tbaa !29
  store <4 x double> %42, ptr %46, align 8, !tbaa !29
  %index.next = add nuw i64 %index, 16
  %47 = icmp eq i64 %index.next, %n.vec
  br i1 %47, label %middle.block, label %vector.body, !llvm.loop !31

middle.block:                                     ; preds = %vector.body
  %cmp.n = icmp eq i64 %27, %n.vec
  br i1 %cmp.n, label %main.exit.selector.i, label %vec.epilog.iter.check

vec.epilog.iter.check:                            ; preds = %middle.block
  %min.epilog.iters.check = icmp eq i64 %n.mod.vf, 0
  br i1 %min.epilog.iters.check, label %for.body1.i.preheader, label %vec.epilog.ph, !prof !34

vec.epilog.ph:                                    ; preds = %vector.main.loop.iter.check, %vec.epilog.iter.check
  %vec.epilog.resume.val = phi i64 [ %n.vec, %vec.epilog.iter.check ], [ 0, %vector.main.loop.iter.check ]
  %n.vec225 = and i64 %27, 9223372036854775804
  br label %vec.epilog.vector.body

vec.epilog.vector.body:                           ; preds = %vec.epilog.vector.body, %vec.epilog.ph
  %index226 = phi i64 [ %vec.epilog.resume.val, %vec.epilog.ph ], [ %index.next228, %vec.epilog.vector.body ]
  %48 = shl i64 %index226, 3
  %49 = getelementptr inbounds i8, ptr %15, i64 %48
  %wide.load227 = load <4 x double>, ptr %49, align 8, !tbaa !29
  %50 = fmul <4 x double> %wide.load227, splat (double 2.000000e+00)
  %51 = fadd <4 x double> %wide.load227, %50
  %52 = getelementptr inbounds i8, ptr %18, i64 %48
  store <4 x double> %51, ptr %52, align 8, !tbaa !29
  %index.next228 = add nuw i64 %index226, 4
  %53 = icmp eq i64 %index.next228, %n.vec225
  br i1 %53, label %vec.epilog.middle.block, label %vec.epilog.vector.body, !llvm.loop !35

vec.epilog.middle.block:                          ; preds = %vec.epilog.vector.body
  %cmp.n229 = icmp eq i64 %27, %n.vec225
  br i1 %cmp.n229, label %main.exit.selector.i, label %for.body1.i.preheader

for.body1.i.preheader:                            ; preds = %iter.check, %vec.epilog.iter.check, %vec.epilog.middle.block
  %.016.i.ph = phi i64 [ 0, %iter.check ], [ %n.vec, %vec.epilog.iter.check ], [ %n.vec225, %vec.epilog.middle.block ]
  %xtraiter = and i64 %27, 3
  %lcmp.mod.not = icmp eq i64 %xtraiter, 0
  br i1 %lcmp.mod.not, label %for.body1.i.prol.loopexit, label %for.body1.i.prol

for.body1.i.prol:                                 ; preds = %for.body1.i.preheader, %for.body1.i.prol
  %.016.i.prol = phi i64 [ %60, %for.body1.i.prol ], [ %.016.i.ph, %for.body1.i.preheader ]
  %prol.iter = phi i64 [ %prol.iter.next, %for.body1.i.prol ], [ 0, %for.body1.i.preheader ]
  %54 = shl i64 %.016.i.prol, 3
  %55 = getelementptr inbounds i8, ptr %15, i64 %54
  %56 = load double, ptr %55, align 8, !tbaa !29
  %57 = fmul double %56, 2.000000e+00
  %58 = fadd double %56, %57
  %59 = getelementptr inbounds i8, ptr %18, i64 %54
  store double %58, ptr %59, align 8, !tbaa !29
  %60 = add nuw nsw i64 %.016.i.prol, 1
  %prol.iter.next = add i64 %prol.iter, 1
  %prol.iter.cmp.not = icmp eq i64 %prol.iter.next, %xtraiter
  br i1 %prol.iter.cmp.not, label %for.body1.i.prol.loopexit, label %for.body1.i.prol, !llvm.loop !36

for.body1.i.prol.loopexit:                        ; preds = %for.body1.i.prol, %for.body1.i.preheader
  %.016.i.unr = phi i64 [ %.016.i.ph, %for.body1.i.preheader ], [ %60, %for.body1.i.prol ]
  %61 = sub nsw i64 %.016.i.ph, %27
  %62 = icmp ugt i64 %61, -4
  br i1 %62, label %main.exit.selector.i, label %for.body1.i

for.body1.i:                                      ; preds = %for.body1.i.prol.loopexit, %for.body1.i
  %.016.i = phi i64 [ %90, %for.body1.i ], [ %.016.i.unr, %for.body1.i.prol.loopexit ]
  %63 = shl i64 %.016.i, 3
  %64 = getelementptr inbounds i8, ptr %15, i64 %63
  %65 = load double, ptr %64, align 8, !tbaa !29
  %66 = fmul double %65, 2.000000e+00
  %67 = fadd double %65, %66
  %68 = getelementptr inbounds i8, ptr %18, i64 %63
  store double %67, ptr %68, align 8, !tbaa !29
  %69 = shl i64 %.016.i, 3
  %70 = add i64 %69, 8
  %71 = getelementptr inbounds i8, ptr %15, i64 %70
  %72 = load double, ptr %71, align 8, !tbaa !29
  %73 = fmul double %72, 2.000000e+00
  %74 = fadd double %72, %73
  %75 = getelementptr inbounds i8, ptr %18, i64 %70
  store double %74, ptr %75, align 8, !tbaa !29
  %76 = shl i64 %.016.i, 3
  %77 = add i64 %76, 16
  %78 = getelementptr inbounds i8, ptr %15, i64 %77
  %79 = load double, ptr %78, align 8, !tbaa !29
  %80 = fmul double %79, 2.000000e+00
  %81 = fadd double %79, %80
  %82 = getelementptr inbounds i8, ptr %18, i64 %77
  store double %81, ptr %82, align 8, !tbaa !29
  %83 = shl i64 %.016.i, 3
  %84 = add i64 %83, 24
  %85 = getelementptr inbounds i8, ptr %15, i64 %84
  %86 = load double, ptr %85, align 8, !tbaa !29
  %87 = fmul double %86, 2.000000e+00
  %88 = fadd double %86, %87
  %89 = getelementptr inbounds i8, ptr %18, i64 %84
  store double %88, ptr %89, align 8, !tbaa !29
  %90 = add nuw nsw i64 %.016.i, 4
  %exitcond.not.i.3 = icmp eq i64 %27, %90
  br i1 %exitcond.not.i.3, label %main.exit.selector.i, label %for.body1.i, !llvm.loop !38

.loopexit.i:                                      ; preds = %for.body1.postloop.i
  tail call fastcc void @buchar_dynarray_oob(i64 noundef %.016.postloop.i, i64 noundef %21)
  unreachable

main.exit.selector.i:                             ; preds = %for.body1.i.prol.loopexit, %for.body1.i, %vec.epilog.middle.block, %middle.block
  %91 = icmp samesign ult i64 %26, %23
  br i1 %91, label %for.body1.postloop.i.preheader, label %for.exit3.i

for.exit3.i:                                      ; preds = %buchar_dynarray_at1.exit.postloop.i, %main.exit.selector.i, %entry
  %rc.i14.i = load i64, ptr %hdr.i.i, align 4
  %rc1.i.i = add i64 %rc.i14.i, -1
  store i64 %rc1.i.i, ptr %hdr.i.i, align 4
  %92 = icmp eq i64 %rc1.i.i, 0
  br i1 %92, label %do_free.i.i, label %__bucle.src.10.with_float.exit

do_free.i.i:                                      ; preds = %for.exit3.i
  %tidp.i.i = getelementptr i8, ptr %13, i64 -8
  %tid.i.i = load i32, ptr %tidp.i.i, align 4
  %93 = add i32 %tid.i.i, -1
  %94 = icmp ult i32 %93, 63
  br i1 %94, label %lookup_desc.i.i, label %skip_dtor.i.i

lookup_desc.i.i:                                  ; preds = %do_free.i.i
  %idx.i.i = zext nneg i32 %tid.i.i to i64
  %slot.i.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i
  %desc.i.i = load ptr, ptr %slot.i.i, align 8
  %95 = icmp eq ptr %desc.i.i, null
  br i1 %95, label %skip_dtor.i.i, label %read_dtor.i.i

read_dtor.i.i:                                    ; preds = %lookup_desc.i.i
  %dtorp.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i, i64 16
  %dtor.i.i = load ptr, ptr %dtorp.i.i, align 8
  %96 = icmp eq ptr %dtor.i.i, null
  br i1 %96, label %skip_dtor.i.i, label %call_dtor.i.i

call_dtor.i.i:                                    ; preds = %read_dtor.i.i
  tail call void %dtor.i.i(ptr nonnull align 8 dereferenceable(48) %13)
  br label %skip_dtor.i.i

skip_dtor.i.i:                                    ; preds = %call_dtor.i.i, %read_dtor.i.i, %lookup_desc.i.i, %do_free.i.i
  tail call void @free(ptr %hdr.i.i)
  br label %__bucle.src.10.with_float.exit

for.body1.postloop.i:                             ; preds = %for.body1.postloop.i.preheader, %buchar_dynarray_at1.exit.postloop.i
  %.016.postloop.i = phi i64 [ %104, %buchar_dynarray_at1.exit.postloop.i ], [ %.016.postloop.i.ph, %for.body1.postloop.i.preheader ]
  %97 = icmp slt i64 %.016.postloop.i, %21
  br i1 %97, label %buchar_dynarray_at1.exit.postloop.i, label %.loopexit.i

buchar_dynarray_at1.exit.postloop.i:              ; preds = %for.body1.postloop.i
  %98 = shl i64 %.016.postloop.i, 3
  %99 = getelementptr inbounds i8, ptr %15, i64 %98
  %100 = load double, ptr %99, align 8, !tbaa !29
  %101 = fmul double %100, 2.000000e+00
  %102 = fadd double %100, %101
  %103 = getelementptr inbounds i8, ptr %18, i64 %98
  store double %102, ptr %103, align 8, !tbaa !29
  %104 = add nuw nsw i64 %.016.postloop.i, 1
  %105 = icmp slt i64 %104, %23
  br i1 %105, label %for.body1.postloop.i, label %for.exit3.i, !llvm.loop !39, !loop_constrainer.loop.clone !26

__bucle.src.10.with_float.exit:                   ; preds = %for.exit3.i, %skip_dtor.i.i
  %106 = load ptr, ptr @__bucle.src.1.b, align 8, !tbaa !22, !nonnull !26, !dereferenceable !27, !align !28, !noundef !26
  %107 = getelementptr inbounds nuw i8, ptr %106, i64 40
  %108 = load i64, ptr %107, align 8, !tbaa !24
  %109 = icmp sgt i64 %108, 0
  br i1 %109, label %buchar_dynarray_addr1.exit, label %110

110:                                              ; preds = %__bucle.src.10.with_float.exit
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 0, i64 noundef %108)
  unreachable

buchar_dynarray_addr1.exit:                       ; preds = %__bucle.src.10.with_float.exit
  %111 = load ptr, ptr %106, align 8, !tbaa !22
  %112 = load double, ptr %111, align 8, !tbaa !29
  %.not = icmp eq i64 %108, 1
  br i1 %.not, label %113, label %buchar_dynarray_addr1.exit1

113:                                              ; preds = %buchar_dynarray_addr1.exit
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 1, i64 noundef 1)
  unreachable

buchar_dynarray_addr1.exit1:                      ; preds = %buchar_dynarray_addr1.exit
  %114 = icmp samesign ugt i64 %108, 2
  br i1 %114, label %buchar_dynarray_addr1.exit2, label %115

115:                                              ; preds = %buchar_dynarray_addr1.exit1
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 2, i64 noundef 2)
  unreachable

buchar_dynarray_addr1.exit2:                      ; preds = %buchar_dynarray_addr1.exit1
  %116 = getelementptr inbounds nuw i8, ptr %106, i64 24
  %117 = load i64, ptr %116, align 8, !tbaa !24
  %118 = getelementptr inbounds i8, ptr %111, i64 %117
  %119 = load double, ptr %118, align 8, !tbaa !29
  %120 = shl i64 %117, 1
  %121 = getelementptr inbounds i8, ptr %111, i64 %120
  %122 = load double, ptr %121, align 8, !tbaa !29
  %123 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.130, double noundef %112) #24
  %putchar.i = tail call i32 @putchar(i32 32)
  %124 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.130, double noundef %119) #24
  %putchar.i3 = tail call i32 @putchar(i32 32)
  %125 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.130, double noundef %122) #24
  %putchar.i4 = tail call i32 @putchar(i32 10)
  %126 = load ptr, ptr @__bucle.src.1.a, align 8
  %hdr.i.i5 = getelementptr i8, ptr %126, i64 -16
  %rc.i.i6 = load i64, ptr %hdr.i.i5, align 4
  %127 = add i64 %rc.i.i6, 1
  store i64 %127, ptr %hdr.i.i5, align 4
  %128 = load ptr, ptr %126, align 8, !tbaa !22
  %129 = ptrtoint ptr %128 to i64
  %130 = load ptr, ptr @__bucle.src.1.b, align 8, !nonnull !26, !dereferenceable !27, !align !28, !noundef !26
  %131 = load ptr, ptr %130, align 8, !tbaa !22
  %132 = ptrtoint ptr %131 to i64
  %133 = getelementptr inbounds nuw i8, ptr %130, i64 40
  %134 = load i64, ptr %133, align 8, !tbaa !24
  %135 = getelementptr inbounds nuw i8, ptr %126, i64 40
  %136 = load i64, ptr %135, align 8, !tbaa !24
  %137 = icmp sgt i64 %136, 0
  br i1 %137, label %for.body5.lr.ph.i, label %for.exit7.i

for.body5.lr.ph.i:                                ; preds = %buchar_dynarray_addr1.exit2
  %138 = add i64 %134, -9223372036854775807
  %smax.i21 = tail call i64 @llvm.smax.i64(i64 %138, i64 0)
  %139 = sub i64 %134, %smax.i21
  %isnotneg.inv.i22 = icmp slt i64 %134, 0
  %140 = tail call i64 @llvm.smin.i64(i64 %136, i64 %139)
  %141 = tail call i64 @llvm.smax.i64(i64 %140, i64 0)
  %.not.i24191 = icmp slt i64 %139, 1
  %.not.i24 = select i1 %isnotneg.inv.i22, i1 true, i1 %.not.i24191
  br i1 %.not.i24, label %for.body5.postloop.i.preheader, label %iter.check234

for.body5.postloop.i.preheader:                   ; preds = %main.exit.selector.i27, %for.body5.lr.ph.i
  %.016.postloop.i30.ph = phi i64 [ %141, %main.exit.selector.i27 ], [ 0, %for.body5.lr.ph.i ]
  br label %for.body5.postloop.i

iter.check234:                                    ; preds = %for.body5.lr.ph.i
  %min.iters.check232 = icmp ult i64 %140, 4
  %142 = sub i64 %132, %129
  %diff.check231 = icmp ult i64 %142, 128
  %or.cond362 = select i1 %min.iters.check232, i1 true, i1 %diff.check231
  br i1 %or.cond362, label %for.body5.i.preheader, label %vector.main.loop.iter.check236

vector.main.loop.iter.check236:                   ; preds = %iter.check234
  %min.iters.check235 = icmp ult i64 %140, 16
  br i1 %min.iters.check235, label %vec.epilog.ph253, label %vector.ph237

vector.ph237:                                     ; preds = %vector.main.loop.iter.check236
  %n.mod.vf238 = and i64 %140, 12
  %n.vec239 = and i64 %140, 9223372036854775792
  br label %vector.body240

vector.body240:                                   ; preds = %vector.body240, %vector.ph237
  %index241 = phi i64 [ 0, %vector.ph237 ], [ %index.next246, %vector.body240 ]
  %143 = shl i64 %index241, 3
  %144 = getelementptr inbounds i8, ptr %128, i64 %143
  %145 = getelementptr inbounds nuw i8, ptr %144, i64 32
  %146 = getelementptr inbounds nuw i8, ptr %144, i64 64
  %147 = getelementptr inbounds nuw i8, ptr %144, i64 96
  %wide.load242 = load <4 x double>, ptr %144, align 8, !tbaa !29
  %wide.load243 = load <4 x double>, ptr %145, align 8, !tbaa !29
  %wide.load244 = load <4 x double>, ptr %146, align 8, !tbaa !29
  %wide.load245 = load <4 x double>, ptr %147, align 8, !tbaa !29
  %148 = fmul <4 x double> %wide.load242, splat (double 2.000000e+00)
  %149 = fmul <4 x double> %wide.load243, splat (double 2.000000e+00)
  %150 = fmul <4 x double> %wide.load244, splat (double 2.000000e+00)
  %151 = fmul <4 x double> %wide.load245, splat (double 2.000000e+00)
  %152 = fadd <4 x double> %wide.load242, %148
  %153 = fadd <4 x double> %wide.load243, %149
  %154 = fadd <4 x double> %wide.load244, %150
  %155 = fadd <4 x double> %wide.load245, %151
  %156 = getelementptr inbounds i8, ptr %131, i64 %143
  %157 = getelementptr inbounds nuw i8, ptr %156, i64 32
  %158 = getelementptr inbounds nuw i8, ptr %156, i64 64
  %159 = getelementptr inbounds nuw i8, ptr %156, i64 96
  store <4 x double> %152, ptr %156, align 8, !tbaa !29
  store <4 x double> %153, ptr %157, align 8, !tbaa !29
  store <4 x double> %154, ptr %158, align 8, !tbaa !29
  store <4 x double> %155, ptr %159, align 8, !tbaa !29
  %index.next246 = add nuw i64 %index241, 16
  %160 = icmp eq i64 %index.next246, %n.vec239
  br i1 %160, label %middle.block247, label %vector.body240, !llvm.loop !43

middle.block247:                                  ; preds = %vector.body240
  %cmp.n248 = icmp eq i64 %140, %n.vec239
  br i1 %cmp.n248, label %main.exit.selector.i27, label %vec.epilog.iter.check251

vec.epilog.iter.check251:                         ; preds = %middle.block247
  %min.epilog.iters.check252 = icmp eq i64 %n.mod.vf238, 0
  br i1 %min.epilog.iters.check252, label %for.body5.i.preheader, label %vec.epilog.ph253, !prof !34

vec.epilog.ph253:                                 ; preds = %vector.main.loop.iter.check236, %vec.epilog.iter.check251
  %vec.epilog.resume.val249 = phi i64 [ %n.vec239, %vec.epilog.iter.check251 ], [ 0, %vector.main.loop.iter.check236 ]
  %n.vec255 = and i64 %140, 9223372036854775804
  br label %vec.epilog.vector.body256

vec.epilog.vector.body256:                        ; preds = %vec.epilog.vector.body256, %vec.epilog.ph253
  %index257 = phi i64 [ %vec.epilog.resume.val249, %vec.epilog.ph253 ], [ %index.next259, %vec.epilog.vector.body256 ]
  %161 = shl i64 %index257, 3
  %162 = getelementptr inbounds i8, ptr %128, i64 %161
  %wide.load258 = load <4 x double>, ptr %162, align 8, !tbaa !29
  %163 = fmul <4 x double> %wide.load258, splat (double 2.000000e+00)
  %164 = fadd <4 x double> %wide.load258, %163
  %165 = getelementptr inbounds i8, ptr %131, i64 %161
  store <4 x double> %164, ptr %165, align 8, !tbaa !29
  %index.next259 = add nuw i64 %index257, 4
  %166 = icmp eq i64 %index.next259, %n.vec255
  br i1 %166, label %vec.epilog.middle.block260, label %vec.epilog.vector.body256, !llvm.loop !44

vec.epilog.middle.block260:                       ; preds = %vec.epilog.vector.body256
  %cmp.n261 = icmp eq i64 %140, %n.vec255
  br i1 %cmp.n261, label %main.exit.selector.i27, label %for.body5.i.preheader

for.body5.i.preheader:                            ; preds = %iter.check234, %vec.epilog.iter.check251, %vec.epilog.middle.block260
  %.016.i25.ph = phi i64 [ 0, %iter.check234 ], [ %n.vec239, %vec.epilog.iter.check251 ], [ %n.vec255, %vec.epilog.middle.block260 ]
  %xtraiter371 = and i64 %140, 3
  %lcmp.mod372.not = icmp eq i64 %xtraiter371, 0
  br i1 %lcmp.mod372.not, label %for.body5.i.prol.loopexit, label %for.body5.i.prol

for.body5.i.prol:                                 ; preds = %for.body5.i.preheader, %for.body5.i.prol
  %.016.i25.prol = phi i64 [ %173, %for.body5.i.prol ], [ %.016.i25.ph, %for.body5.i.preheader ]
  %prol.iter373 = phi i64 [ %prol.iter373.next, %for.body5.i.prol ], [ 0, %for.body5.i.preheader ]
  %167 = shl i64 %.016.i25.prol, 3
  %168 = getelementptr inbounds i8, ptr %128, i64 %167
  %169 = load double, ptr %168, align 8, !tbaa !29
  %170 = fmul double %169, 2.000000e+00
  %171 = fadd double %169, %170
  %172 = getelementptr inbounds i8, ptr %131, i64 %167
  store double %171, ptr %172, align 8, !tbaa !29
  %173 = add nuw nsw i64 %.016.i25.prol, 1
  %prol.iter373.next = add i64 %prol.iter373, 1
  %prol.iter373.cmp.not = icmp eq i64 %prol.iter373.next, %xtraiter371
  br i1 %prol.iter373.cmp.not, label %for.body5.i.prol.loopexit, label %for.body5.i.prol, !llvm.loop !45

for.body5.i.prol.loopexit:                        ; preds = %for.body5.i.prol, %for.body5.i.preheader
  %.016.i25.unr = phi i64 [ %.016.i25.ph, %for.body5.i.preheader ], [ %173, %for.body5.i.prol ]
  %174 = sub nsw i64 %.016.i25.ph, %140
  %175 = icmp ugt i64 %174, -4
  br i1 %175, label %main.exit.selector.i27, label %for.body5.i

for.body5.i:                                      ; preds = %for.body5.i.prol.loopexit, %for.body5.i
  %.016.i25 = phi i64 [ %203, %for.body5.i ], [ %.016.i25.unr, %for.body5.i.prol.loopexit ]
  %176 = shl i64 %.016.i25, 3
  %177 = getelementptr inbounds i8, ptr %128, i64 %176
  %178 = load double, ptr %177, align 8, !tbaa !29
  %179 = fmul double %178, 2.000000e+00
  %180 = fadd double %178, %179
  %181 = getelementptr inbounds i8, ptr %131, i64 %176
  store double %180, ptr %181, align 8, !tbaa !29
  %182 = shl i64 %.016.i25, 3
  %183 = add i64 %182, 8
  %184 = getelementptr inbounds i8, ptr %128, i64 %183
  %185 = load double, ptr %184, align 8, !tbaa !29
  %186 = fmul double %185, 2.000000e+00
  %187 = fadd double %185, %186
  %188 = getelementptr inbounds i8, ptr %131, i64 %183
  store double %187, ptr %188, align 8, !tbaa !29
  %189 = shl i64 %.016.i25, 3
  %190 = add i64 %189, 16
  %191 = getelementptr inbounds i8, ptr %128, i64 %190
  %192 = load double, ptr %191, align 8, !tbaa !29
  %193 = fmul double %192, 2.000000e+00
  %194 = fadd double %192, %193
  %195 = getelementptr inbounds i8, ptr %131, i64 %190
  store double %194, ptr %195, align 8, !tbaa !29
  %196 = shl i64 %.016.i25, 3
  %197 = add i64 %196, 24
  %198 = getelementptr inbounds i8, ptr %128, i64 %197
  %199 = load double, ptr %198, align 8, !tbaa !29
  %200 = fmul double %199, 2.000000e+00
  %201 = fadd double %199, %200
  %202 = getelementptr inbounds i8, ptr %131, i64 %197
  store double %201, ptr %202, align 8, !tbaa !29
  %203 = add nuw nsw i64 %.016.i25, 4
  %exitcond.not.i26.3 = icmp eq i64 %140, %203
  br i1 %exitcond.not.i26.3, label %main.exit.selector.i27, label %for.body5.i, !llvm.loop !46

.loopexit.i31:                                    ; preds = %for.body5.postloop.i
  tail call fastcc void @buchar_dynarray_oob(i64 noundef %.016.postloop.i30, i64 noundef %134)
  unreachable

main.exit.selector.i27:                           ; preds = %for.body5.i.prol.loopexit, %for.body5.i, %vec.epilog.middle.block260, %middle.block247
  %204 = icmp samesign ult i64 %139, %136
  br i1 %204, label %for.body5.postloop.i.preheader, label %for.exit7.i

for.exit7.i:                                      ; preds = %buchar_dynarray_at1.exit.postloop.i32, %main.exit.selector.i27, %buchar_dynarray_addr1.exit2
  %rc.i14.i7 = load i64, ptr %hdr.i.i5, align 4
  %rc1.i.i8 = add i64 %rc.i14.i7, -1
  store i64 %rc1.i.i8, ptr %hdr.i.i5, align 4
  %205 = icmp eq i64 %rc1.i.i8, 0
  br i1 %205, label %do_free.i.i9, label %__bucle.src.10.with_alias.exit

do_free.i.i9:                                     ; preds = %for.exit7.i
  %tidp.i.i10 = getelementptr i8, ptr %126, i64 -8
  %tid.i.i11 = load i32, ptr %tidp.i.i10, align 4
  %206 = add i32 %tid.i.i11, -1
  %207 = icmp ult i32 %206, 63
  br i1 %207, label %lookup_desc.i.i13, label %skip_dtor.i.i12

lookup_desc.i.i13:                                ; preds = %do_free.i.i9
  %idx.i.i14 = zext nneg i32 %tid.i.i11 to i64
  %slot.i.i15 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i14
  %desc.i.i16 = load ptr, ptr %slot.i.i15, align 8
  %208 = icmp eq ptr %desc.i.i16, null
  br i1 %208, label %skip_dtor.i.i12, label %read_dtor.i.i17

read_dtor.i.i17:                                  ; preds = %lookup_desc.i.i13
  %dtorp.i.i18 = getelementptr inbounds nuw i8, ptr %desc.i.i16, i64 16
  %dtor.i.i19 = load ptr, ptr %dtorp.i.i18, align 8
  %209 = icmp eq ptr %dtor.i.i19, null
  br i1 %209, label %skip_dtor.i.i12, label %call_dtor.i.i20

call_dtor.i.i20:                                  ; preds = %read_dtor.i.i17
  tail call void %dtor.i.i19(ptr nonnull align 8 dereferenceable(48) %126)
  br label %skip_dtor.i.i12

skip_dtor.i.i12:                                  ; preds = %call_dtor.i.i20, %read_dtor.i.i17, %lookup_desc.i.i13, %do_free.i.i9
  tail call void @free(ptr %hdr.i.i5)
  br label %__bucle.src.10.with_alias.exit

for.body5.postloop.i:                             ; preds = %for.body5.postloop.i.preheader, %buchar_dynarray_at1.exit.postloop.i32
  %.016.postloop.i30 = phi i64 [ %217, %buchar_dynarray_at1.exit.postloop.i32 ], [ %.016.postloop.i30.ph, %for.body5.postloop.i.preheader ]
  %210 = icmp slt i64 %.016.postloop.i30, %134
  br i1 %210, label %buchar_dynarray_at1.exit.postloop.i32, label %.loopexit.i31

buchar_dynarray_at1.exit.postloop.i32:            ; preds = %for.body5.postloop.i
  %211 = shl i64 %.016.postloop.i30, 3
  %212 = getelementptr inbounds i8, ptr %128, i64 %211
  %213 = load double, ptr %212, align 8, !tbaa !29
  %214 = fmul double %213, 2.000000e+00
  %215 = fadd double %213, %214
  %216 = getelementptr inbounds i8, ptr %131, i64 %211
  store double %215, ptr %216, align 8, !tbaa !29
  %217 = add nuw nsw i64 %.016.postloop.i30, 1
  %218 = icmp slt i64 %217, %136
  br i1 %218, label %for.body5.postloop.i, label %for.exit7.i, !llvm.loop !47, !loop_constrainer.loop.clone !26

__bucle.src.10.with_alias.exit:                   ; preds = %for.exit7.i, %skip_dtor.i.i12
  %219 = load ptr, ptr @__bucle.src.1.b, align 8, !tbaa !22, !nonnull !26, !dereferenceable !27, !align !28, !noundef !26
  %220 = getelementptr inbounds nuw i8, ptr %219, i64 40
  %221 = load i64, ptr %220, align 8, !tbaa !24
  %222 = icmp sgt i64 %221, 0
  br i1 %222, label %buchar_dynarray_addr1.exit33, label %223

223:                                              ; preds = %__bucle.src.10.with_alias.exit
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 0, i64 noundef %221)
  unreachable

buchar_dynarray_addr1.exit33:                     ; preds = %__bucle.src.10.with_alias.exit
  %224 = load ptr, ptr %219, align 8, !tbaa !22
  %225 = load double, ptr %224, align 8, !tbaa !29
  %.not146 = icmp eq i64 %221, 1
  br i1 %.not146, label %226, label %buchar_dynarray_addr1.exit34

226:                                              ; preds = %buchar_dynarray_addr1.exit33
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 1, i64 noundef 1)
  unreachable

buchar_dynarray_addr1.exit34:                     ; preds = %buchar_dynarray_addr1.exit33
  %227 = icmp samesign ugt i64 %221, 2
  br i1 %227, label %buchar_dynarray_addr1.exit35, label %228

228:                                              ; preds = %buchar_dynarray_addr1.exit34
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 2, i64 noundef 2)
  unreachable

buchar_dynarray_addr1.exit35:                     ; preds = %buchar_dynarray_addr1.exit34
  %229 = getelementptr inbounds nuw i8, ptr %219, i64 24
  %230 = load i64, ptr %229, align 8, !tbaa !24
  %231 = getelementptr inbounds i8, ptr %224, i64 %230
  %232 = load double, ptr %231, align 8, !tbaa !29
  %233 = shl i64 %230, 1
  %234 = getelementptr inbounds i8, ptr %224, i64 %233
  %235 = load double, ptr %234, align 8, !tbaa !29
  %236 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.130, double noundef %225) #24
  %putchar.i36 = tail call i32 @putchar(i32 32)
  %237 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.130, double noundef %232) #24
  %putchar.i37 = tail call i32 @putchar(i32 32)
  %238 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.130, double noundef %235) #24
  %putchar.i38 = tail call i32 @putchar(i32 10)
  %239 = load ptr, ptr @__bucle.src.1.a, align 8
  %hdr.i.i39 = getelementptr i8, ptr %239, i64 -16
  %rc.i.i40 = load i64, ptr %hdr.i.i39, align 4
  %240 = add i64 %rc.i.i40, 1
  store i64 %240, ptr %hdr.i.i39, align 4
  %241 = load ptr, ptr @__bucle.src.1.b, align 8, !nonnull !26, !dereferenceable !27, !align !28, !noundef !26
  %242 = load ptr, ptr %241, align 8, !tbaa !22
  %243 = ptrtoint ptr %242 to i64
  %244 = getelementptr inbounds nuw i8, ptr %241, i64 40
  %245 = load i64, ptr %244, align 8, !tbaa !24
  %246 = load ptr, ptr %239, align 8, !tbaa !22
  %247 = ptrtoint ptr %246 to i64
  %248 = getelementptr inbounds nuw i8, ptr %239, i64 40
  %249 = load i64, ptr %248, align 8, !tbaa !24
  %250 = icmp sgt i64 %249, 0
  br i1 %250, label %for.body9.lr.ph.i, label %for.exit11.i

for.body9.lr.ph.i:                                ; preds = %buchar_dynarray_addr1.exit35
  %251 = add i64 %245, -9223372036854775807
  %smax.i54 = tail call i64 @llvm.smax.i64(i64 %251, i64 0)
  %252 = sub i64 %245, %smax.i54
  %isnotneg.inv.i55 = icmp slt i64 %245, 0
  %253 = tail call i64 @llvm.smin.i64(i64 %249, i64 %252)
  %254 = tail call i64 @llvm.smax.i64(i64 %253, i64 0)
  %.not.i57192 = icmp slt i64 %252, 1
  %.not.i57 = select i1 %isnotneg.inv.i55, i1 true, i1 %.not.i57192
  br i1 %.not.i57, label %for.body9.postloop.i.preheader, label %iter.check267

for.body9.postloop.i.preheader:                   ; preds = %main.exit.selector.i59, %for.body9.lr.ph.i
  %.013.postloop.i.ph = phi i64 [ %254, %main.exit.selector.i59 ], [ 0, %for.body9.lr.ph.i ]
  br label %for.body9.postloop.i

iter.check267:                                    ; preds = %for.body9.lr.ph.i
  %min.iters.check265 = icmp ult i64 %253, 4
  %255 = sub i64 %243, %247
  %diff.check264 = icmp ult i64 %255, 128
  %or.cond363 = select i1 %min.iters.check265, i1 true, i1 %diff.check264
  br i1 %or.cond363, label %for.body9.i.preheader, label %vector.main.loop.iter.check269

vector.main.loop.iter.check269:                   ; preds = %iter.check267
  %min.iters.check268 = icmp ult i64 %253, 16
  br i1 %min.iters.check268, label %vec.epilog.ph286, label %vector.ph270

vector.ph270:                                     ; preds = %vector.main.loop.iter.check269
  %n.mod.vf271 = and i64 %253, 12
  %n.vec272 = and i64 %253, 9223372036854775792
  br label %vector.body273

vector.body273:                                   ; preds = %vector.body273, %vector.ph270
  %index274 = phi i64 [ 0, %vector.ph270 ], [ %index.next279, %vector.body273 ]
  %256 = shl i64 %index274, 3
  %257 = getelementptr inbounds i8, ptr %246, i64 %256
  %258 = getelementptr inbounds nuw i8, ptr %257, i64 32
  %259 = getelementptr inbounds nuw i8, ptr %257, i64 64
  %260 = getelementptr inbounds nuw i8, ptr %257, i64 96
  %wide.load275 = load <4 x double>, ptr %257, align 8, !tbaa !29
  %wide.load276 = load <4 x double>, ptr %258, align 8, !tbaa !29
  %wide.load277 = load <4 x double>, ptr %259, align 8, !tbaa !29
  %wide.load278 = load <4 x double>, ptr %260, align 8, !tbaa !29
  %261 = fmul <4 x double> %wide.load275, splat (double 3.000000e+00)
  %262 = fmul <4 x double> %wide.load276, splat (double 3.000000e+00)
  %263 = fmul <4 x double> %wide.load277, splat (double 3.000000e+00)
  %264 = fmul <4 x double> %wide.load278, splat (double 3.000000e+00)
  %265 = getelementptr inbounds i8, ptr %242, i64 %256
  %266 = getelementptr inbounds nuw i8, ptr %265, i64 32
  %267 = getelementptr inbounds nuw i8, ptr %265, i64 64
  %268 = getelementptr inbounds nuw i8, ptr %265, i64 96
  store <4 x double> %261, ptr %265, align 8, !tbaa !29
  store <4 x double> %262, ptr %266, align 8, !tbaa !29
  store <4 x double> %263, ptr %267, align 8, !tbaa !29
  store <4 x double> %264, ptr %268, align 8, !tbaa !29
  %index.next279 = add nuw i64 %index274, 16
  %269 = icmp eq i64 %index.next279, %n.vec272
  br i1 %269, label %middle.block280, label %vector.body273, !llvm.loop !48

middle.block280:                                  ; preds = %vector.body273
  %cmp.n281 = icmp eq i64 %253, %n.vec272
  br i1 %cmp.n281, label %main.exit.selector.i59, label %vec.epilog.iter.check284

vec.epilog.iter.check284:                         ; preds = %middle.block280
  %min.epilog.iters.check285 = icmp eq i64 %n.mod.vf271, 0
  br i1 %min.epilog.iters.check285, label %for.body9.i.preheader, label %vec.epilog.ph286, !prof !34

vec.epilog.ph286:                                 ; preds = %vector.main.loop.iter.check269, %vec.epilog.iter.check284
  %vec.epilog.resume.val282 = phi i64 [ %n.vec272, %vec.epilog.iter.check284 ], [ 0, %vector.main.loop.iter.check269 ]
  %n.vec288 = and i64 %253, 9223372036854775804
  br label %vec.epilog.vector.body289

vec.epilog.vector.body289:                        ; preds = %vec.epilog.vector.body289, %vec.epilog.ph286
  %index290 = phi i64 [ %vec.epilog.resume.val282, %vec.epilog.ph286 ], [ %index.next292, %vec.epilog.vector.body289 ]
  %270 = shl i64 %index290, 3
  %271 = getelementptr inbounds i8, ptr %246, i64 %270
  %wide.load291 = load <4 x double>, ptr %271, align 8, !tbaa !29
  %272 = fmul <4 x double> %wide.load291, splat (double 3.000000e+00)
  %273 = getelementptr inbounds i8, ptr %242, i64 %270
  store <4 x double> %272, ptr %273, align 8, !tbaa !29
  %index.next292 = add nuw i64 %index290, 4
  %274 = icmp eq i64 %index.next292, %n.vec288
  br i1 %274, label %vec.epilog.middle.block293, label %vec.epilog.vector.body289, !llvm.loop !49

vec.epilog.middle.block293:                       ; preds = %vec.epilog.vector.body289
  %cmp.n294 = icmp eq i64 %253, %n.vec288
  br i1 %cmp.n294, label %main.exit.selector.i59, label %for.body9.i.preheader

for.body9.i.preheader:                            ; preds = %iter.check267, %vec.epilog.iter.check284, %vec.epilog.middle.block293
  %.013.i.ph = phi i64 [ 0, %iter.check267 ], [ %n.vec272, %vec.epilog.iter.check284 ], [ %n.vec288, %vec.epilog.middle.block293 ]
  %275 = sub nsw i64 %253, %.013.i.ph
  %xtraiter374 = and i64 %275, 7
  %lcmp.mod375.not = icmp eq i64 %xtraiter374, 0
  br i1 %lcmp.mod375.not, label %for.body9.i.prol.loopexit, label %for.body9.i.prol

for.body9.i.prol:                                 ; preds = %for.body9.i.preheader, %for.body9.i.prol
  %.013.i.prol = phi i64 [ %281, %for.body9.i.prol ], [ %.013.i.ph, %for.body9.i.preheader ]
  %prol.iter376 = phi i64 [ %prol.iter376.next, %for.body9.i.prol ], [ 0, %for.body9.i.preheader ]
  %276 = shl i64 %.013.i.prol, 3
  %277 = getelementptr inbounds i8, ptr %246, i64 %276
  %278 = load double, ptr %277, align 8, !tbaa !29
  %279 = fmul double %278, 3.000000e+00
  %280 = getelementptr inbounds i8, ptr %242, i64 %276
  store double %279, ptr %280, align 8, !tbaa !29
  %281 = add nuw nsw i64 %.013.i.prol, 1
  %prol.iter376.next = add i64 %prol.iter376, 1
  %prol.iter376.cmp.not = icmp eq i64 %prol.iter376.next, %xtraiter374
  br i1 %prol.iter376.cmp.not, label %for.body9.i.prol.loopexit, label %for.body9.i.prol, !llvm.loop !50

for.body9.i.prol.loopexit:                        ; preds = %for.body9.i.prol, %for.body9.i.preheader
  %.013.i.unr = phi i64 [ %.013.i.ph, %for.body9.i.preheader ], [ %281, %for.body9.i.prol ]
  %282 = sub nsw i64 %.013.i.ph, %253
  %283 = icmp ugt i64 %282, -8
  br i1 %283, label %main.exit.selector.i59, label %for.body9.i

for.body9.i:                                      ; preds = %for.body9.i.prol.loopexit, %for.body9.i
  %.013.i = phi i64 [ %331, %for.body9.i ], [ %.013.i.unr, %for.body9.i.prol.loopexit ]
  %284 = shl i64 %.013.i, 3
  %285 = getelementptr inbounds i8, ptr %246, i64 %284
  %286 = load double, ptr %285, align 8, !tbaa !29
  %287 = fmul double %286, 3.000000e+00
  %288 = getelementptr inbounds i8, ptr %242, i64 %284
  store double %287, ptr %288, align 8, !tbaa !29
  %289 = shl i64 %.013.i, 3
  %290 = add i64 %289, 8
  %291 = getelementptr inbounds i8, ptr %246, i64 %290
  %292 = load double, ptr %291, align 8, !tbaa !29
  %293 = fmul double %292, 3.000000e+00
  %294 = getelementptr inbounds i8, ptr %242, i64 %290
  store double %293, ptr %294, align 8, !tbaa !29
  %295 = shl i64 %.013.i, 3
  %296 = add i64 %295, 16
  %297 = getelementptr inbounds i8, ptr %246, i64 %296
  %298 = load double, ptr %297, align 8, !tbaa !29
  %299 = fmul double %298, 3.000000e+00
  %300 = getelementptr inbounds i8, ptr %242, i64 %296
  store double %299, ptr %300, align 8, !tbaa !29
  %301 = shl i64 %.013.i, 3
  %302 = add i64 %301, 24
  %303 = getelementptr inbounds i8, ptr %246, i64 %302
  %304 = load double, ptr %303, align 8, !tbaa !29
  %305 = fmul double %304, 3.000000e+00
  %306 = getelementptr inbounds i8, ptr %242, i64 %302
  store double %305, ptr %306, align 8, !tbaa !29
  %307 = shl i64 %.013.i, 3
  %308 = add i64 %307, 32
  %309 = getelementptr inbounds i8, ptr %246, i64 %308
  %310 = load double, ptr %309, align 8, !tbaa !29
  %311 = fmul double %310, 3.000000e+00
  %312 = getelementptr inbounds i8, ptr %242, i64 %308
  store double %311, ptr %312, align 8, !tbaa !29
  %313 = shl i64 %.013.i, 3
  %314 = add i64 %313, 40
  %315 = getelementptr inbounds i8, ptr %246, i64 %314
  %316 = load double, ptr %315, align 8, !tbaa !29
  %317 = fmul double %316, 3.000000e+00
  %318 = getelementptr inbounds i8, ptr %242, i64 %314
  store double %317, ptr %318, align 8, !tbaa !29
  %319 = shl i64 %.013.i, 3
  %320 = add i64 %319, 48
  %321 = getelementptr inbounds i8, ptr %246, i64 %320
  %322 = load double, ptr %321, align 8, !tbaa !29
  %323 = fmul double %322, 3.000000e+00
  %324 = getelementptr inbounds i8, ptr %242, i64 %320
  store double %323, ptr %324, align 8, !tbaa !29
  %325 = shl i64 %.013.i, 3
  %326 = add i64 %325, 56
  %327 = getelementptr inbounds i8, ptr %246, i64 %326
  %328 = load double, ptr %327, align 8, !tbaa !29
  %329 = fmul double %328, 3.000000e+00
  %330 = getelementptr inbounds i8, ptr %242, i64 %326
  store double %329, ptr %330, align 8, !tbaa !29
  %331 = add nuw nsw i64 %.013.i, 8
  %exitcond.not.i58.7 = icmp eq i64 %253, %331
  br i1 %exitcond.not.i58.7, label %main.exit.selector.i59, label %for.body9.i, !llvm.loop !51

.loopexit.i61:                                    ; preds = %for.body9.postloop.i
  tail call fastcc void @buchar_dynarray_oob(i64 noundef %.013.postloop.i, i64 noundef %245)
  unreachable

main.exit.selector.i59:                           ; preds = %for.body9.i.prol.loopexit, %for.body9.i, %vec.epilog.middle.block293, %middle.block280
  %332 = icmp samesign ult i64 %252, %249
  br i1 %332, label %for.body9.postloop.i.preheader, label %for.exit11.i

for.exit11.i:                                     ; preds = %buchar_dynarray_at1.exit.postloop.i62, %main.exit.selector.i59, %buchar_dynarray_addr1.exit35
  %rc.i11.i = load i64, ptr %hdr.i.i39, align 4
  %rc1.i.i41 = add i64 %rc.i11.i, -1
  store i64 %rc1.i.i41, ptr %hdr.i.i39, align 4
  %333 = icmp eq i64 %rc1.i.i41, 0
  br i1 %333, label %do_free.i.i42, label %__bucle.src.9.with_enum.exit

do_free.i.i42:                                    ; preds = %for.exit11.i
  %tidp.i.i43 = getelementptr i8, ptr %239, i64 -8
  %tid.i.i44 = load i32, ptr %tidp.i.i43, align 4
  %334 = add i32 %tid.i.i44, -1
  %335 = icmp ult i32 %334, 63
  br i1 %335, label %lookup_desc.i.i46, label %skip_dtor.i.i45

lookup_desc.i.i46:                                ; preds = %do_free.i.i42
  %idx.i.i47 = zext nneg i32 %tid.i.i44 to i64
  %slot.i.i48 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i47
  %desc.i.i49 = load ptr, ptr %slot.i.i48, align 8
  %336 = icmp eq ptr %desc.i.i49, null
  br i1 %336, label %skip_dtor.i.i45, label %read_dtor.i.i50

read_dtor.i.i50:                                  ; preds = %lookup_desc.i.i46
  %dtorp.i.i51 = getelementptr inbounds nuw i8, ptr %desc.i.i49, i64 16
  %dtor.i.i52 = load ptr, ptr %dtorp.i.i51, align 8
  %337 = icmp eq ptr %dtor.i.i52, null
  br i1 %337, label %skip_dtor.i.i45, label %call_dtor.i.i53

call_dtor.i.i53:                                  ; preds = %read_dtor.i.i50
  tail call void %dtor.i.i52(ptr nonnull align 8 dereferenceable(48) %239)
  br label %skip_dtor.i.i45

skip_dtor.i.i45:                                  ; preds = %call_dtor.i.i53, %read_dtor.i.i50, %lookup_desc.i.i46, %do_free.i.i42
  tail call void @free(ptr %hdr.i.i39)
  br label %__bucle.src.9.with_enum.exit

for.body9.postloop.i:                             ; preds = %for.body9.postloop.i.preheader, %buchar_dynarray_at1.exit.postloop.i62
  %.013.postloop.i = phi i64 [ %344, %buchar_dynarray_at1.exit.postloop.i62 ], [ %.013.postloop.i.ph, %for.body9.postloop.i.preheader ]
  %338 = icmp slt i64 %.013.postloop.i, %245
  br i1 %338, label %buchar_dynarray_at1.exit.postloop.i62, label %.loopexit.i61

buchar_dynarray_at1.exit.postloop.i62:            ; preds = %for.body9.postloop.i
  %339 = shl i64 %.013.postloop.i, 3
  %340 = getelementptr inbounds i8, ptr %246, i64 %339
  %341 = load double, ptr %340, align 8, !tbaa !29
  %342 = fmul double %341, 3.000000e+00
  %343 = getelementptr inbounds i8, ptr %242, i64 %339
  store double %342, ptr %343, align 8, !tbaa !29
  %344 = add nuw nsw i64 %.013.postloop.i, 1
  %345 = icmp slt i64 %344, %249
  br i1 %345, label %for.body9.postloop.i, label %for.exit11.i, !llvm.loop !52, !loop_constrainer.loop.clone !26

__bucle.src.9.with_enum.exit:                     ; preds = %for.exit11.i, %skip_dtor.i.i45
  %346 = load ptr, ptr @__bucle.src.1.b, align 8, !tbaa !22, !nonnull !26, !dereferenceable !27, !align !28, !noundef !26
  %347 = getelementptr inbounds nuw i8, ptr %346, i64 40
  %348 = load i64, ptr %347, align 8, !tbaa !24
  %349 = icmp sgt i64 %348, 0
  br i1 %349, label %buchar_dynarray_addr1.exit63, label %350

350:                                              ; preds = %__bucle.src.9.with_enum.exit
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 0, i64 noundef %348)
  unreachable

buchar_dynarray_addr1.exit63:                     ; preds = %__bucle.src.9.with_enum.exit
  %351 = load ptr, ptr %346, align 8, !tbaa !22
  %352 = load double, ptr %351, align 8, !tbaa !29
  %.not147 = icmp eq i64 %348, 1
  br i1 %.not147, label %353, label %buchar_dynarray_addr1.exit64

353:                                              ; preds = %buchar_dynarray_addr1.exit63
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 1, i64 noundef 1)
  unreachable

buchar_dynarray_addr1.exit64:                     ; preds = %buchar_dynarray_addr1.exit63
  %354 = icmp samesign ugt i64 %348, 2
  br i1 %354, label %buchar_dynarray_addr1.exit65, label %355

355:                                              ; preds = %buchar_dynarray_addr1.exit64
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 2, i64 noundef 2)
  unreachable

buchar_dynarray_addr1.exit65:                     ; preds = %buchar_dynarray_addr1.exit64
  %356 = getelementptr inbounds nuw i8, ptr %346, i64 24
  %357 = load i64, ptr %356, align 8, !tbaa !24
  %358 = getelementptr inbounds i8, ptr %351, i64 %357
  %359 = load double, ptr %358, align 8, !tbaa !29
  %360 = shl i64 %357, 1
  %361 = getelementptr inbounds i8, ptr %351, i64 %360
  %362 = load double, ptr %361, align 8, !tbaa !29
  %363 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.130, double noundef %352) #24
  %putchar.i66 = tail call i32 @putchar(i32 32)
  %364 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.130, double noundef %359) #24
  %putchar.i67 = tail call i32 @putchar(i32 32)
  %365 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.130, double noundef %362) #24
  %putchar.i68 = tail call i32 @putchar(i32 10)
  %366 = load ptr, ptr @__bucle.src.1.a, align 8
  %hdr.i.i69 = getelementptr i8, ptr %366, i64 -16
  %rc.i.i70 = load i64, ptr %hdr.i.i69, align 4
  %367 = add i64 %rc.i.i70, 1
  store i64 %367, ptr %hdr.i.i69, align 4
  %368 = load ptr, ptr @__bucle.src.1.b, align 8, !nonnull !26, !dereferenceable !27, !align !28, !noundef !26
  %369 = load ptr, ptr %368, align 8, !tbaa !22
  %370 = ptrtoint ptr %369 to i64
  %371 = getelementptr inbounds nuw i8, ptr %368, i64 40
  %372 = load i64, ptr %371, align 8, !tbaa !24
  %373 = load ptr, ptr %366, align 8, !tbaa !22
  %374 = ptrtoint ptr %373 to i64
  %375 = getelementptr inbounds nuw i8, ptr %366, i64 40
  %376 = load i64, ptr %375, align 8, !tbaa !24
  %377 = icmp sgt i64 %376, 0
  br i1 %377, label %for.body13.lr.ph.i, label %for.exit15.i

for.body13.lr.ph.i:                               ; preds = %buchar_dynarray_addr1.exit65
  %378 = add i64 %372, -9223372036854775807
  %smax.i84 = tail call i64 @llvm.smax.i64(i64 %378, i64 0)
  %379 = sub i64 %372, %smax.i84
  %isnotneg.inv.i85 = icmp slt i64 %372, 0
  %380 = tail call i64 @llvm.smin.i64(i64 %376, i64 %379)
  %381 = tail call i64 @llvm.smax.i64(i64 %380, i64 0)
  %.not.i87193 = icmp slt i64 %379, 1
  %.not.i87 = select i1 %isnotneg.inv.i85, i1 true, i1 %.not.i87193
  br i1 %.not.i87, label %for.body13.postloop.i.preheader, label %iter.check300

for.body13.postloop.i.preheader:                  ; preds = %main.exit.selector.i89, %for.body13.lr.ph.i
  %.017.postloop.i.ph = phi i64 [ %381, %main.exit.selector.i89 ], [ 0, %for.body13.lr.ph.i ]
  br label %for.body13.postloop.i

iter.check300:                                    ; preds = %for.body13.lr.ph.i
  %min.iters.check298 = icmp ult i64 %380, 4
  %382 = sub i64 %370, %374
  %diff.check297 = icmp ult i64 %382, 128
  %or.cond364 = select i1 %min.iters.check298, i1 true, i1 %diff.check297
  br i1 %or.cond364, label %for.body13.i.preheader, label %vector.main.loop.iter.check302

vector.main.loop.iter.check302:                   ; preds = %iter.check300
  %min.iters.check301 = icmp ult i64 %380, 16
  br i1 %min.iters.check301, label %vec.epilog.ph319, label %vector.ph303

vector.ph303:                                     ; preds = %vector.main.loop.iter.check302
  %n.mod.vf304 = and i64 %380, 12
  %n.vec305 = and i64 %380, 9223372036854775792
  br label %vector.body306

vector.body306:                                   ; preds = %vector.body306, %vector.ph303
  %index307 = phi i64 [ 0, %vector.ph303 ], [ %index.next312, %vector.body306 ]
  %383 = shl i64 %index307, 3
  %384 = getelementptr inbounds i8, ptr %373, i64 %383
  %385 = getelementptr inbounds nuw i8, ptr %384, i64 32
  %386 = getelementptr inbounds nuw i8, ptr %384, i64 64
  %387 = getelementptr inbounds nuw i8, ptr %384, i64 96
  %wide.load308 = load <4 x double>, ptr %384, align 8, !tbaa !29
  %wide.load309 = load <4 x double>, ptr %385, align 8, !tbaa !29
  %wide.load310 = load <4 x double>, ptr %386, align 8, !tbaa !29
  %wide.load311 = load <4 x double>, ptr %387, align 8, !tbaa !29
  %388 = fmul <4 x double> %wide.load308, splat (double 4.000000e+00)
  %389 = fmul <4 x double> %wide.load309, splat (double 4.000000e+00)
  %390 = fmul <4 x double> %wide.load310, splat (double 4.000000e+00)
  %391 = fmul <4 x double> %wide.load311, splat (double 4.000000e+00)
  %392 = getelementptr inbounds i8, ptr %369, i64 %383
  %393 = getelementptr inbounds nuw i8, ptr %392, i64 32
  %394 = getelementptr inbounds nuw i8, ptr %392, i64 64
  %395 = getelementptr inbounds nuw i8, ptr %392, i64 96
  store <4 x double> %388, ptr %392, align 8, !tbaa !29
  store <4 x double> %389, ptr %393, align 8, !tbaa !29
  store <4 x double> %390, ptr %394, align 8, !tbaa !29
  store <4 x double> %391, ptr %395, align 8, !tbaa !29
  %index.next312 = add nuw i64 %index307, 16
  %396 = icmp eq i64 %index.next312, %n.vec305
  br i1 %396, label %middle.block313, label %vector.body306, !llvm.loop !53

middle.block313:                                  ; preds = %vector.body306
  %cmp.n314 = icmp eq i64 %380, %n.vec305
  br i1 %cmp.n314, label %main.exit.selector.i89, label %vec.epilog.iter.check317

vec.epilog.iter.check317:                         ; preds = %middle.block313
  %min.epilog.iters.check318 = icmp eq i64 %n.mod.vf304, 0
  br i1 %min.epilog.iters.check318, label %for.body13.i.preheader, label %vec.epilog.ph319, !prof !34

vec.epilog.ph319:                                 ; preds = %vector.main.loop.iter.check302, %vec.epilog.iter.check317
  %vec.epilog.resume.val315 = phi i64 [ %n.vec305, %vec.epilog.iter.check317 ], [ 0, %vector.main.loop.iter.check302 ]
  %n.vec321 = and i64 %380, 9223372036854775804
  br label %vec.epilog.vector.body322

vec.epilog.vector.body322:                        ; preds = %vec.epilog.vector.body322, %vec.epilog.ph319
  %index323 = phi i64 [ %vec.epilog.resume.val315, %vec.epilog.ph319 ], [ %index.next325, %vec.epilog.vector.body322 ]
  %397 = shl i64 %index323, 3
  %398 = getelementptr inbounds i8, ptr %373, i64 %397
  %wide.load324 = load <4 x double>, ptr %398, align 8, !tbaa !29
  %399 = fmul <4 x double> %wide.load324, splat (double 4.000000e+00)
  %400 = getelementptr inbounds i8, ptr %369, i64 %397
  store <4 x double> %399, ptr %400, align 8, !tbaa !29
  %index.next325 = add nuw i64 %index323, 4
  %401 = icmp eq i64 %index.next325, %n.vec321
  br i1 %401, label %vec.epilog.middle.block326, label %vec.epilog.vector.body322, !llvm.loop !54

vec.epilog.middle.block326:                       ; preds = %vec.epilog.vector.body322
  %cmp.n327 = icmp eq i64 %380, %n.vec321
  br i1 %cmp.n327, label %main.exit.selector.i89, label %for.body13.i.preheader

for.body13.i.preheader:                           ; preds = %iter.check300, %vec.epilog.iter.check317, %vec.epilog.middle.block326
  %.017.i.ph = phi i64 [ 0, %iter.check300 ], [ %n.vec305, %vec.epilog.iter.check317 ], [ %n.vec321, %vec.epilog.middle.block326 ]
  %402 = sub nsw i64 %380, %.017.i.ph
  %xtraiter377 = and i64 %402, 7
  %lcmp.mod378.not = icmp eq i64 %xtraiter377, 0
  br i1 %lcmp.mod378.not, label %for.body13.i.prol.loopexit, label %for.body13.i.prol

for.body13.i.prol:                                ; preds = %for.body13.i.preheader, %for.body13.i.prol
  %.017.i.prol = phi i64 [ %408, %for.body13.i.prol ], [ %.017.i.ph, %for.body13.i.preheader ]
  %prol.iter379 = phi i64 [ %prol.iter379.next, %for.body13.i.prol ], [ 0, %for.body13.i.preheader ]
  %403 = shl i64 %.017.i.prol, 3
  %404 = getelementptr inbounds i8, ptr %373, i64 %403
  %405 = load double, ptr %404, align 8, !tbaa !29
  %406 = fmul double %405, 4.000000e+00
  %407 = getelementptr inbounds i8, ptr %369, i64 %403
  store double %406, ptr %407, align 8, !tbaa !29
  %408 = add nuw nsw i64 %.017.i.prol, 1
  %prol.iter379.next = add i64 %prol.iter379, 1
  %prol.iter379.cmp.not = icmp eq i64 %prol.iter379.next, %xtraiter377
  br i1 %prol.iter379.cmp.not, label %for.body13.i.prol.loopexit, label %for.body13.i.prol, !llvm.loop !55

for.body13.i.prol.loopexit:                       ; preds = %for.body13.i.prol, %for.body13.i.preheader
  %.017.i.unr = phi i64 [ %.017.i.ph, %for.body13.i.preheader ], [ %408, %for.body13.i.prol ]
  %409 = sub nsw i64 %.017.i.ph, %380
  %410 = icmp ugt i64 %409, -8
  br i1 %410, label %main.exit.selector.i89, label %for.body13.i

for.body13.i:                                     ; preds = %for.body13.i.prol.loopexit, %for.body13.i
  %.017.i = phi i64 [ %458, %for.body13.i ], [ %.017.i.unr, %for.body13.i.prol.loopexit ]
  %411 = shl i64 %.017.i, 3
  %412 = getelementptr inbounds i8, ptr %373, i64 %411
  %413 = load double, ptr %412, align 8, !tbaa !29
  %414 = fmul double %413, 4.000000e+00
  %415 = getelementptr inbounds i8, ptr %369, i64 %411
  store double %414, ptr %415, align 8, !tbaa !29
  %416 = shl i64 %.017.i, 3
  %417 = add i64 %416, 8
  %418 = getelementptr inbounds i8, ptr %373, i64 %417
  %419 = load double, ptr %418, align 8, !tbaa !29
  %420 = fmul double %419, 4.000000e+00
  %421 = getelementptr inbounds i8, ptr %369, i64 %417
  store double %420, ptr %421, align 8, !tbaa !29
  %422 = shl i64 %.017.i, 3
  %423 = add i64 %422, 16
  %424 = getelementptr inbounds i8, ptr %373, i64 %423
  %425 = load double, ptr %424, align 8, !tbaa !29
  %426 = fmul double %425, 4.000000e+00
  %427 = getelementptr inbounds i8, ptr %369, i64 %423
  store double %426, ptr %427, align 8, !tbaa !29
  %428 = shl i64 %.017.i, 3
  %429 = add i64 %428, 24
  %430 = getelementptr inbounds i8, ptr %373, i64 %429
  %431 = load double, ptr %430, align 8, !tbaa !29
  %432 = fmul double %431, 4.000000e+00
  %433 = getelementptr inbounds i8, ptr %369, i64 %429
  store double %432, ptr %433, align 8, !tbaa !29
  %434 = shl i64 %.017.i, 3
  %435 = add i64 %434, 32
  %436 = getelementptr inbounds i8, ptr %373, i64 %435
  %437 = load double, ptr %436, align 8, !tbaa !29
  %438 = fmul double %437, 4.000000e+00
  %439 = getelementptr inbounds i8, ptr %369, i64 %435
  store double %438, ptr %439, align 8, !tbaa !29
  %440 = shl i64 %.017.i, 3
  %441 = add i64 %440, 40
  %442 = getelementptr inbounds i8, ptr %373, i64 %441
  %443 = load double, ptr %442, align 8, !tbaa !29
  %444 = fmul double %443, 4.000000e+00
  %445 = getelementptr inbounds i8, ptr %369, i64 %441
  store double %444, ptr %445, align 8, !tbaa !29
  %446 = shl i64 %.017.i, 3
  %447 = add i64 %446, 48
  %448 = getelementptr inbounds i8, ptr %373, i64 %447
  %449 = load double, ptr %448, align 8, !tbaa !29
  %450 = fmul double %449, 4.000000e+00
  %451 = getelementptr inbounds i8, ptr %369, i64 %447
  store double %450, ptr %451, align 8, !tbaa !29
  %452 = shl i64 %.017.i, 3
  %453 = add i64 %452, 56
  %454 = getelementptr inbounds i8, ptr %373, i64 %453
  %455 = load double, ptr %454, align 8, !tbaa !29
  %456 = fmul double %455, 4.000000e+00
  %457 = getelementptr inbounds i8, ptr %369, i64 %453
  store double %456, ptr %457, align 8, !tbaa !29
  %458 = add nuw nsw i64 %.017.i, 8
  %exitcond.not.i88.7 = icmp eq i64 %380, %458
  br i1 %exitcond.not.i88.7, label %main.exit.selector.i89, label %for.body13.i, !llvm.loop !56

.loopexit.i91:                                    ; preds = %for.body13.postloop.i
  tail call fastcc void @buchar_dynarray_oob(i64 noundef %.017.postloop.i, i64 noundef %372)
  unreachable

main.exit.selector.i89:                           ; preds = %for.body13.i.prol.loopexit, %for.body13.i, %vec.epilog.middle.block326, %middle.block313
  %459 = icmp samesign ult i64 %379, %376
  br i1 %459, label %for.body13.postloop.i.preheader, label %for.exit15.i

for.exit15.i:                                     ; preds = %buchar_dynarray_at1.exit.postloop.i92, %main.exit.selector.i89, %buchar_dynarray_addr1.exit65
  %rc.i15.i = load i64, ptr %hdr.i.i69, align 4
  %rc1.i.i71 = add i64 %rc.i15.i, -1
  store i64 %rc1.i.i71, ptr %hdr.i.i69, align 4
  %460 = icmp eq i64 %rc1.i.i71, 0
  br i1 %460, label %do_free.i.i72, label %__bucle.src.11.with_record.exit

do_free.i.i72:                                    ; preds = %for.exit15.i
  %tidp.i.i73 = getelementptr i8, ptr %366, i64 -8
  %tid.i.i74 = load i32, ptr %tidp.i.i73, align 4
  %461 = add i32 %tid.i.i74, -1
  %462 = icmp ult i32 %461, 63
  br i1 %462, label %lookup_desc.i.i76, label %skip_dtor.i.i75

lookup_desc.i.i76:                                ; preds = %do_free.i.i72
  %idx.i.i77 = zext nneg i32 %tid.i.i74 to i64
  %slot.i.i78 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i77
  %desc.i.i79 = load ptr, ptr %slot.i.i78, align 8
  %463 = icmp eq ptr %desc.i.i79, null
  br i1 %463, label %skip_dtor.i.i75, label %read_dtor.i.i80

read_dtor.i.i80:                                  ; preds = %lookup_desc.i.i76
  %dtorp.i.i81 = getelementptr inbounds nuw i8, ptr %desc.i.i79, i64 16
  %dtor.i.i82 = load ptr, ptr %dtorp.i.i81, align 8
  %464 = icmp eq ptr %dtor.i.i82, null
  br i1 %464, label %skip_dtor.i.i75, label %call_dtor.i.i83

call_dtor.i.i83:                                  ; preds = %read_dtor.i.i80
  tail call void %dtor.i.i82(ptr nonnull align 8 dereferenceable(48) %366)
  br label %skip_dtor.i.i75

skip_dtor.i.i75:                                  ; preds = %call_dtor.i.i83, %read_dtor.i.i80, %lookup_desc.i.i76, %do_free.i.i72
  tail call void @free(ptr %hdr.i.i69)
  br label %__bucle.src.11.with_record.exit

for.body13.postloop.i:                            ; preds = %for.body13.postloop.i.preheader, %buchar_dynarray_at1.exit.postloop.i92
  %.017.postloop.i = phi i64 [ %471, %buchar_dynarray_at1.exit.postloop.i92 ], [ %.017.postloop.i.ph, %for.body13.postloop.i.preheader ]
  %465 = icmp slt i64 %.017.postloop.i, %372
  br i1 %465, label %buchar_dynarray_at1.exit.postloop.i92, label %.loopexit.i91

buchar_dynarray_at1.exit.postloop.i92:            ; preds = %for.body13.postloop.i
  %466 = shl i64 %.017.postloop.i, 3
  %467 = getelementptr inbounds i8, ptr %373, i64 %466
  %468 = load double, ptr %467, align 8, !tbaa !29
  %469 = fmul double %468, 4.000000e+00
  %470 = getelementptr inbounds i8, ptr %369, i64 %466
  store double %469, ptr %470, align 8, !tbaa !29
  %471 = add nuw nsw i64 %.017.postloop.i, 1
  %472 = icmp slt i64 %471, %376
  br i1 %472, label %for.body13.postloop.i, label %for.exit15.i, !llvm.loop !57, !loop_constrainer.loop.clone !26

__bucle.src.11.with_record.exit:                  ; preds = %for.exit15.i, %skip_dtor.i.i75
  %473 = load ptr, ptr @__bucle.src.1.b, align 8, !tbaa !22, !nonnull !26, !dereferenceable !27, !align !28, !noundef !26
  %474 = getelementptr inbounds nuw i8, ptr %473, i64 40
  %475 = load i64, ptr %474, align 8, !tbaa !24
  %476 = icmp sgt i64 %475, 0
  br i1 %476, label %buchar_dynarray_addr1.exit93, label %477

477:                                              ; preds = %__bucle.src.11.with_record.exit
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 0, i64 noundef %475)
  unreachable

buchar_dynarray_addr1.exit93:                     ; preds = %__bucle.src.11.with_record.exit
  %478 = load ptr, ptr %473, align 8, !tbaa !22
  %479 = load double, ptr %478, align 8, !tbaa !29
  %.not148 = icmp eq i64 %475, 1
  br i1 %.not148, label %480, label %buchar_dynarray_addr1.exit94

480:                                              ; preds = %buchar_dynarray_addr1.exit93
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 1, i64 noundef 1)
  unreachable

buchar_dynarray_addr1.exit94:                     ; preds = %buchar_dynarray_addr1.exit93
  %481 = icmp samesign ugt i64 %475, 2
  br i1 %481, label %buchar_dynarray_addr1.exit95, label %482

482:                                              ; preds = %buchar_dynarray_addr1.exit94
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 2, i64 noundef 2)
  unreachable

buchar_dynarray_addr1.exit95:                     ; preds = %buchar_dynarray_addr1.exit94
  %483 = getelementptr inbounds nuw i8, ptr %473, i64 24
  %484 = load i64, ptr %483, align 8, !tbaa !24
  %485 = getelementptr inbounds i8, ptr %478, i64 %484
  %486 = load double, ptr %485, align 8, !tbaa !29
  %487 = shl i64 %484, 1
  %488 = getelementptr inbounds i8, ptr %478, i64 %487
  %489 = load double, ptr %488, align 8, !tbaa !29
  %490 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.130, double noundef %479) #24
  %putchar.i96 = tail call i32 @putchar(i32 32)
  %491 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.130, double noundef %486) #24
  %putchar.i97 = tail call i32 @putchar(i32 32)
  %492 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.130, double noundef %489) #24
  %putchar.i98 = tail call i32 @putchar(i32 10)
  %493 = load ptr, ptr @__bucle.src.1.a, align 8
  %hdr.i.i99 = getelementptr i8, ptr %493, i64 -16
  %rc.i.i100 = load i64, ptr %hdr.i.i99, align 4
  %494 = add i64 %rc.i.i100, 1
  store i64 %494, ptr %hdr.i.i99, align 4
  %495 = load ptr, ptr %493, align 8, !tbaa !22
  %496 = ptrtoint ptr %495 to i64
  %497 = load ptr, ptr @__bucle.src.1.b, align 8, !nonnull !26, !dereferenceable !27, !align !28, !noundef !26
  %498 = load ptr, ptr %497, align 8, !tbaa !22
  %499 = ptrtoint ptr %498 to i64
  %500 = getelementptr inbounds nuw i8, ptr %497, i64 40
  %501 = load i64, ptr %500, align 8, !tbaa !24
  %502 = getelementptr inbounds nuw i8, ptr %493, i64 40
  %503 = load i64, ptr %502, align 8, !tbaa !24
  %504 = icmp sgt i64 %503, 0
  br i1 %504, label %for.body17.lr.ph.i, label %for.exit19.i

for.body17.lr.ph.i:                               ; preds = %buchar_dynarray_addr1.exit95
  %505 = add i64 %501, -9223372036854775807
  %smax.i114 = tail call i64 @llvm.smax.i64(i64 %505, i64 0)
  %506 = sub i64 %501, %smax.i114
  %isnotneg.inv.i115 = icmp slt i64 %501, 0
  %507 = tail call i64 @llvm.smin.i64(i64 %503, i64 %506)
  %508 = tail call i64 @llvm.smax.i64(i64 %507, i64 0)
  %.not.i117194 = icmp slt i64 %506, 1
  %.not.i117 = select i1 %isnotneg.inv.i115, i1 true, i1 %.not.i117194
  br i1 %.not.i117, label %for.body17.postloop.i.preheader, label %iter.check333

for.body17.postloop.i.preheader:                  ; preds = %main.exit.selector.i119, %for.body17.lr.ph.i
  %.021.postloop.i.ph = phi i64 [ %508, %main.exit.selector.i119 ], [ 0, %for.body17.lr.ph.i ]
  br label %for.body17.postloop.i

iter.check333:                                    ; preds = %for.body17.lr.ph.i
  %min.iters.check331 = icmp ult i64 %507, 4
  %509 = sub i64 %499, %496
  %diff.check330 = icmp ult i64 %509, 128
  %or.cond365 = select i1 %min.iters.check331, i1 true, i1 %diff.check330
  br i1 %or.cond365, label %for.body17.i.preheader, label %vector.main.loop.iter.check335

vector.main.loop.iter.check335:                   ; preds = %iter.check333
  %min.iters.check334 = icmp ult i64 %507, 16
  br i1 %min.iters.check334, label %vec.epilog.ph352, label %vector.ph336

vector.ph336:                                     ; preds = %vector.main.loop.iter.check335
  %n.mod.vf337 = and i64 %507, 12
  %n.vec338 = and i64 %507, 9223372036854775792
  br label %vector.body339

vector.body339:                                   ; preds = %vector.body339, %vector.ph336
  %index340 = phi i64 [ 0, %vector.ph336 ], [ %index.next345, %vector.body339 ]
  %510 = shl i64 %index340, 3
  %511 = getelementptr inbounds i8, ptr %495, i64 %510
  %512 = getelementptr inbounds nuw i8, ptr %511, i64 32
  %513 = getelementptr inbounds nuw i8, ptr %511, i64 64
  %514 = getelementptr inbounds nuw i8, ptr %511, i64 96
  %wide.load341 = load <4 x double>, ptr %511, align 8, !tbaa !29
  %wide.load342 = load <4 x double>, ptr %512, align 8, !tbaa !29
  %wide.load343 = load <4 x double>, ptr %513, align 8, !tbaa !29
  %wide.load344 = load <4 x double>, ptr %514, align 8, !tbaa !29
  %515 = fmul <4 x double> %wide.load341, splat (double 5.000000e+00)
  %516 = fmul <4 x double> %wide.load342, splat (double 5.000000e+00)
  %517 = fmul <4 x double> %wide.load343, splat (double 5.000000e+00)
  %518 = fmul <4 x double> %wide.load344, splat (double 5.000000e+00)
  %519 = getelementptr inbounds i8, ptr %498, i64 %510
  %520 = getelementptr inbounds nuw i8, ptr %519, i64 32
  %521 = getelementptr inbounds nuw i8, ptr %519, i64 64
  %522 = getelementptr inbounds nuw i8, ptr %519, i64 96
  store <4 x double> %515, ptr %519, align 8, !tbaa !29
  store <4 x double> %516, ptr %520, align 8, !tbaa !29
  store <4 x double> %517, ptr %521, align 8, !tbaa !29
  store <4 x double> %518, ptr %522, align 8, !tbaa !29
  %index.next345 = add nuw i64 %index340, 16
  %523 = icmp eq i64 %index.next345, %n.vec338
  br i1 %523, label %middle.block346, label %vector.body339, !llvm.loop !58

middle.block346:                                  ; preds = %vector.body339
  %cmp.n347 = icmp eq i64 %507, %n.vec338
  br i1 %cmp.n347, label %main.exit.selector.i119, label %vec.epilog.iter.check350

vec.epilog.iter.check350:                         ; preds = %middle.block346
  %min.epilog.iters.check351 = icmp eq i64 %n.mod.vf337, 0
  br i1 %min.epilog.iters.check351, label %for.body17.i.preheader, label %vec.epilog.ph352, !prof !34

vec.epilog.ph352:                                 ; preds = %vector.main.loop.iter.check335, %vec.epilog.iter.check350
  %vec.epilog.resume.val348 = phi i64 [ %n.vec338, %vec.epilog.iter.check350 ], [ 0, %vector.main.loop.iter.check335 ]
  %n.vec354 = and i64 %507, 9223372036854775804
  br label %vec.epilog.vector.body355

vec.epilog.vector.body355:                        ; preds = %vec.epilog.vector.body355, %vec.epilog.ph352
  %index356 = phi i64 [ %vec.epilog.resume.val348, %vec.epilog.ph352 ], [ %index.next358, %vec.epilog.vector.body355 ]
  %524 = shl i64 %index356, 3
  %525 = getelementptr inbounds i8, ptr %495, i64 %524
  %wide.load357 = load <4 x double>, ptr %525, align 8, !tbaa !29
  %526 = fmul <4 x double> %wide.load357, splat (double 5.000000e+00)
  %527 = getelementptr inbounds i8, ptr %498, i64 %524
  store <4 x double> %526, ptr %527, align 8, !tbaa !29
  %index.next358 = add nuw i64 %index356, 4
  %528 = icmp eq i64 %index.next358, %n.vec354
  br i1 %528, label %vec.epilog.middle.block359, label %vec.epilog.vector.body355, !llvm.loop !59

vec.epilog.middle.block359:                       ; preds = %vec.epilog.vector.body355
  %cmp.n360 = icmp eq i64 %507, %n.vec354
  br i1 %cmp.n360, label %main.exit.selector.i119, label %for.body17.i.preheader

for.body17.i.preheader:                           ; preds = %iter.check333, %vec.epilog.iter.check350, %vec.epilog.middle.block359
  %.021.i.ph = phi i64 [ 0, %iter.check333 ], [ %n.vec338, %vec.epilog.iter.check350 ], [ %n.vec354, %vec.epilog.middle.block359 ]
  %529 = sub nsw i64 %507, %.021.i.ph
  %xtraiter380 = and i64 %529, 7
  %lcmp.mod381.not = icmp eq i64 %xtraiter380, 0
  br i1 %lcmp.mod381.not, label %for.body17.i.prol.loopexit, label %for.body17.i.prol

for.body17.i.prol:                                ; preds = %for.body17.i.preheader, %for.body17.i.prol
  %.021.i.prol = phi i64 [ %535, %for.body17.i.prol ], [ %.021.i.ph, %for.body17.i.preheader ]
  %prol.iter382 = phi i64 [ %prol.iter382.next, %for.body17.i.prol ], [ 0, %for.body17.i.preheader ]
  %530 = shl i64 %.021.i.prol, 3
  %531 = getelementptr inbounds i8, ptr %495, i64 %530
  %532 = load double, ptr %531, align 8, !tbaa !29
  %533 = fmul double %532, 5.000000e+00
  %534 = getelementptr inbounds i8, ptr %498, i64 %530
  store double %533, ptr %534, align 8, !tbaa !29
  %535 = add nuw nsw i64 %.021.i.prol, 1
  %prol.iter382.next = add i64 %prol.iter382, 1
  %prol.iter382.cmp.not = icmp eq i64 %prol.iter382.next, %xtraiter380
  br i1 %prol.iter382.cmp.not, label %for.body17.i.prol.loopexit, label %for.body17.i.prol, !llvm.loop !60

for.body17.i.prol.loopexit:                       ; preds = %for.body17.i.prol, %for.body17.i.preheader
  %.021.i.unr = phi i64 [ %.021.i.ph, %for.body17.i.preheader ], [ %535, %for.body17.i.prol ]
  %536 = sub nsw i64 %.021.i.ph, %507
  %537 = icmp ugt i64 %536, -8
  br i1 %537, label %main.exit.selector.i119, label %for.body17.i

for.body17.i:                                     ; preds = %for.body17.i.prol.loopexit, %for.body17.i
  %.021.i = phi i64 [ %585, %for.body17.i ], [ %.021.i.unr, %for.body17.i.prol.loopexit ]
  %538 = shl i64 %.021.i, 3
  %539 = getelementptr inbounds i8, ptr %495, i64 %538
  %540 = load double, ptr %539, align 8, !tbaa !29
  %541 = fmul double %540, 5.000000e+00
  %542 = getelementptr inbounds i8, ptr %498, i64 %538
  store double %541, ptr %542, align 8, !tbaa !29
  %543 = shl i64 %.021.i, 3
  %544 = add i64 %543, 8
  %545 = getelementptr inbounds i8, ptr %495, i64 %544
  %546 = load double, ptr %545, align 8, !tbaa !29
  %547 = fmul double %546, 5.000000e+00
  %548 = getelementptr inbounds i8, ptr %498, i64 %544
  store double %547, ptr %548, align 8, !tbaa !29
  %549 = shl i64 %.021.i, 3
  %550 = add i64 %549, 16
  %551 = getelementptr inbounds i8, ptr %495, i64 %550
  %552 = load double, ptr %551, align 8, !tbaa !29
  %553 = fmul double %552, 5.000000e+00
  %554 = getelementptr inbounds i8, ptr %498, i64 %550
  store double %553, ptr %554, align 8, !tbaa !29
  %555 = shl i64 %.021.i, 3
  %556 = add i64 %555, 24
  %557 = getelementptr inbounds i8, ptr %495, i64 %556
  %558 = load double, ptr %557, align 8, !tbaa !29
  %559 = fmul double %558, 5.000000e+00
  %560 = getelementptr inbounds i8, ptr %498, i64 %556
  store double %559, ptr %560, align 8, !tbaa !29
  %561 = shl i64 %.021.i, 3
  %562 = add i64 %561, 32
  %563 = getelementptr inbounds i8, ptr %495, i64 %562
  %564 = load double, ptr %563, align 8, !tbaa !29
  %565 = fmul double %564, 5.000000e+00
  %566 = getelementptr inbounds i8, ptr %498, i64 %562
  store double %565, ptr %566, align 8, !tbaa !29
  %567 = shl i64 %.021.i, 3
  %568 = add i64 %567, 40
  %569 = getelementptr inbounds i8, ptr %495, i64 %568
  %570 = load double, ptr %569, align 8, !tbaa !29
  %571 = fmul double %570, 5.000000e+00
  %572 = getelementptr inbounds i8, ptr %498, i64 %568
  store double %571, ptr %572, align 8, !tbaa !29
  %573 = shl i64 %.021.i, 3
  %574 = add i64 %573, 48
  %575 = getelementptr inbounds i8, ptr %495, i64 %574
  %576 = load double, ptr %575, align 8, !tbaa !29
  %577 = fmul double %576, 5.000000e+00
  %578 = getelementptr inbounds i8, ptr %498, i64 %574
  store double %577, ptr %578, align 8, !tbaa !29
  %579 = shl i64 %.021.i, 3
  %580 = add i64 %579, 56
  %581 = getelementptr inbounds i8, ptr %495, i64 %580
  %582 = load double, ptr %581, align 8, !tbaa !29
  %583 = fmul double %582, 5.000000e+00
  %584 = getelementptr inbounds i8, ptr %498, i64 %580
  store double %583, ptr %584, align 8, !tbaa !29
  %585 = add nuw nsw i64 %.021.i, 8
  %exitcond.not.i118.7 = icmp eq i64 %507, %585
  br i1 %exitcond.not.i118.7, label %main.exit.selector.i119, label %for.body17.i, !llvm.loop !61

.loopexit.i121:                                   ; preds = %for.body17.postloop.i
  tail call fastcc void @buchar_dynarray_oob(i64 noundef %.021.postloop.i, i64 noundef %501)
  unreachable

main.exit.selector.i119:                          ; preds = %for.body17.i.prol.loopexit, %for.body17.i, %vec.epilog.middle.block359, %middle.block346
  %586 = icmp samesign ult i64 %506, %503
  br i1 %586, label %for.body17.postloop.i.preheader, label %for.exit19.i

for.exit19.i:                                     ; preds = %buchar_dynarray_at1.exit.postloop.i122, %main.exit.selector.i119, %buchar_dynarray_addr1.exit95
  %rc.i19.i = load i64, ptr %hdr.i.i99, align 4
  %rc1.i.i101 = add i64 %rc.i19.i, -1
  store i64 %rc1.i.i101, ptr %hdr.i.i99, align 4
  %587 = icmp eq i64 %rc1.i.i101, 0
  br i1 %587, label %do_free.i.i102, label %__bucle.src.13.with_quantity.exit

do_free.i.i102:                                   ; preds = %for.exit19.i
  %tidp.i.i103 = getelementptr i8, ptr %493, i64 -8
  %tid.i.i104 = load i32, ptr %tidp.i.i103, align 4
  %588 = add i32 %tid.i.i104, -1
  %589 = icmp ult i32 %588, 63
  br i1 %589, label %lookup_desc.i.i106, label %skip_dtor.i.i105

lookup_desc.i.i106:                               ; preds = %do_free.i.i102
  %idx.i.i107 = zext nneg i32 %tid.i.i104 to i64
  %slot.i.i108 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i107
  %desc.i.i109 = load ptr, ptr %slot.i.i108, align 8
  %590 = icmp eq ptr %desc.i.i109, null
  br i1 %590, label %skip_dtor.i.i105, label %read_dtor.i.i110

read_dtor.i.i110:                                 ; preds = %lookup_desc.i.i106
  %dtorp.i.i111 = getelementptr inbounds nuw i8, ptr %desc.i.i109, i64 16
  %dtor.i.i112 = load ptr, ptr %dtorp.i.i111, align 8
  %591 = icmp eq ptr %dtor.i.i112, null
  br i1 %591, label %skip_dtor.i.i105, label %call_dtor.i.i113

call_dtor.i.i113:                                 ; preds = %read_dtor.i.i110
  tail call void %dtor.i.i112(ptr nonnull align 8 dereferenceable(48) %493)
  br label %skip_dtor.i.i105

skip_dtor.i.i105:                                 ; preds = %call_dtor.i.i113, %read_dtor.i.i110, %lookup_desc.i.i106, %do_free.i.i102
  tail call void @free(ptr %hdr.i.i99)
  br label %__bucle.src.13.with_quantity.exit

for.body17.postloop.i:                            ; preds = %for.body17.postloop.i.preheader, %buchar_dynarray_at1.exit.postloop.i122
  %.021.postloop.i = phi i64 [ %598, %buchar_dynarray_at1.exit.postloop.i122 ], [ %.021.postloop.i.ph, %for.body17.postloop.i.preheader ]
  %592 = icmp slt i64 %.021.postloop.i, %501
  br i1 %592, label %buchar_dynarray_at1.exit.postloop.i122, label %.loopexit.i121

buchar_dynarray_at1.exit.postloop.i122:           ; preds = %for.body17.postloop.i
  %593 = shl i64 %.021.postloop.i, 3
  %594 = getelementptr inbounds i8, ptr %495, i64 %593
  %595 = load double, ptr %594, align 8, !tbaa !29
  %596 = fmul double %595, 5.000000e+00
  %597 = getelementptr inbounds i8, ptr %498, i64 %593
  store double %596, ptr %597, align 8, !tbaa !29
  %598 = add nuw nsw i64 %.021.postloop.i, 1
  %599 = icmp slt i64 %598, %503
  br i1 %599, label %for.body17.postloop.i, label %for.exit19.i, !llvm.loop !62, !loop_constrainer.loop.clone !26

__bucle.src.13.with_quantity.exit:                ; preds = %for.exit19.i, %skip_dtor.i.i105
  %600 = load ptr, ptr @__bucle.src.1.b, align 8, !tbaa !22, !nonnull !26, !dereferenceable !27, !align !28, !noundef !26
  %601 = getelementptr inbounds nuw i8, ptr %600, i64 40
  %602 = load i64, ptr %601, align 8, !tbaa !24
  %603 = icmp sgt i64 %602, 0
  br i1 %603, label %buchar_dynarray_addr1.exit123, label %604

604:                                              ; preds = %__bucle.src.13.with_quantity.exit
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 0, i64 noundef %602)
  unreachable

buchar_dynarray_addr1.exit123:                    ; preds = %__bucle.src.13.with_quantity.exit
  %605 = load ptr, ptr %600, align 8, !tbaa !22
  %606 = load double, ptr %605, align 8, !tbaa !29
  %.not149 = icmp eq i64 %602, 1
  br i1 %.not149, label %607, label %buchar_dynarray_addr1.exit124

607:                                              ; preds = %buchar_dynarray_addr1.exit123
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 1, i64 noundef 1)
  unreachable

buchar_dynarray_addr1.exit124:                    ; preds = %buchar_dynarray_addr1.exit123
  %608 = icmp samesign ugt i64 %602, 2
  br i1 %608, label %buchar_dynarray_addr1.exit125, label %609

609:                                              ; preds = %buchar_dynarray_addr1.exit124
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 2, i64 noundef 2)
  unreachable

buchar_dynarray_addr1.exit125:                    ; preds = %buchar_dynarray_addr1.exit124
  %610 = getelementptr inbounds nuw i8, ptr %600, i64 24
  %611 = load i64, ptr %610, align 8, !tbaa !24
  %612 = getelementptr inbounds i8, ptr %605, i64 %611
  %613 = load double, ptr %612, align 8, !tbaa !29
  %614 = shl i64 %611, 1
  %615 = getelementptr inbounds i8, ptr %605, i64 %614
  %616 = load double, ptr %615, align 8, !tbaa !29
  %617 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.130, double noundef %606) #24
  %putchar.i126 = tail call i32 @putchar(i32 32)
  %618 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.130, double noundef %613) #24
  %putchar.i127 = tail call i32 @putchar(i32 32)
  %619 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.130, double noundef %616) #24
  %putchar.i128 = tail call i32 @putchar(i32 10)
  %620 = load ptr, ptr @__bucle.src.1.a, align 8
  %621 = icmp eq ptr %620, null
  br i1 %621, label %bucle_arc_release.exit, label %do_release.i

do_release.i:                                     ; preds = %buchar_dynarray_addr1.exit125
  %hdr.i = getelementptr i8, ptr %620, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 4
  %rc1.i = add i64 %rc.i, -1
  store i64 %rc1.i, ptr %hdr.i, align 4
  %622 = icmp eq i64 %rc1.i, 0
  br i1 %622, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %do_release.i
  %tidp.i = getelementptr i8, ptr %620, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %623 = add i32 %tid.i, -1
  %624 = icmp ult i32 %623, 63
  br i1 %624, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %625 = icmp eq ptr %desc.i, null
  br i1 %625, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %626 = icmp eq ptr %dtor.i, null
  br i1 %626, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %620)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @free(ptr %hdr.i)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %buchar_dynarray_addr1.exit125, %do_release.i, %skip_dtor.i
  %627 = load ptr, ptr @__bucle.src.1.b, align 8
  %628 = icmp eq ptr %627, null
  br i1 %628, label %bucle_arc_release.exit145, label %do_release.i129

do_release.i129:                                  ; preds = %bucle_arc_release.exit
  %hdr.i130 = getelementptr i8, ptr %627, i64 -16
  %rc.i131 = load i64, ptr %hdr.i130, align 4
  %rc1.i132 = add i64 %rc.i131, -1
  store i64 %rc1.i132, ptr %hdr.i130, align 4
  %629 = icmp eq i64 %rc1.i132, 0
  br i1 %629, label %do_free.i133, label %bucle_arc_release.exit145

do_free.i133:                                     ; preds = %do_release.i129
  %tidp.i134 = getelementptr i8, ptr %627, i64 -8
  %tid.i135 = load i32, ptr %tidp.i134, align 4
  %630 = add i32 %tid.i135, -1
  %631 = icmp ult i32 %630, 63
  br i1 %631, label %lookup_desc.i137, label %skip_dtor.i136

lookup_desc.i137:                                 ; preds = %do_free.i133
  %idx.i138 = zext nneg i32 %tid.i135 to i64
  %slot.i139 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i138
  %desc.i140 = load ptr, ptr %slot.i139, align 8
  %632 = icmp eq ptr %desc.i140, null
  br i1 %632, label %skip_dtor.i136, label %read_dtor.i141

read_dtor.i141:                                   ; preds = %lookup_desc.i137
  %dtorp.i142 = getelementptr inbounds nuw i8, ptr %desc.i140, i64 16
  %dtor.i143 = load ptr, ptr %dtorp.i142, align 8
  %633 = icmp eq ptr %dtor.i143, null
  br i1 %633, label %skip_dtor.i136, label %call_dtor.i144

call_dtor.i144:                                   ; preds = %read_dtor.i141
  tail call void %dtor.i143(ptr nonnull %627)
  br label %skip_dtor.i136

skip_dtor.i136:                                   ; preds = %call_dtor.i144, %read_dtor.i141, %lookup_desc.i137, %do_free.i133
  tail call void @free(ptr %hdr.i130)
  br label %bucle_arc_release.exit145

bucle_arc_release.exit145:                        ; preds = %bucle_arc_release.exit, %do_release.i129, %skip_dtor.i136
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

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #3

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #4

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_i64_noeol(i64 noundef %0) local_unnamed_addr #5 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.88, i64 noundef %0) #24
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_f64_noeol(double noundef %0) local_unnamed_addr #5 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.130, double noundef %0) #24
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_sep() local_unnamed_addr #5 {
  %putchar = tail call i32 @putchar(i32 32)
  ret void
}

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #6

; Function Attrs: nounwind uwtable
define internal void @buchar_dynarray_arc_destructor(ptr noundef readonly %0) #7 {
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
  br i1 %42, label %43, label %14, !llvm.loop !63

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
  br i1 %58, label %.loopexit, label %49, !llvm.loop !67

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
  tail call void %3(i64 2, ptr %slot.i) #24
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
  %9 = load i64, ptr %8, align 8, !tbaa !68
  %10 = icmp sgt i64 %9, -1
  br i1 %10, label %12, label %.loopexit12

.loopexit12:                                      ; preds = %.preheader15, %.preheader
  %11 = phi i64 [ %9, %.preheader ], [ %28, %.preheader15 ]
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.42, i64 noundef %11) #24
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.42) #24
  unreachable

20:                                               ; preds = %.loopexit13
  %21 = extractvalue { i64, i1 } %17, 0
  %22 = add nuw nsw i64 %14, 1
  %23 = icmp eq i64 %22, %0
  br i1 %23, label %5, label %.preheader15, !llvm.loop !70

.preheader15:                                     ; preds = %3, %20
  %24 = phi i64 [ %21, %20 ], [ 1, %3 ]
  %25 = phi i64 [ %22, %20 ], [ 0, %3 ]
  %26 = phi i32 [ %15, %20 ], [ 0, %3 ]
  %27 = getelementptr inbounds nuw i64, ptr %2, i64 %25
  %28 = load i64, ptr %27, align 8, !tbaa !68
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
  br i1 %.not.not.not, label %.loopexit14, label %.preheader, !llvm.loop !71

36:                                               ; preds = %5
  %37 = icmp slt i64 %21, 0
  br i1 %37, label %38, label %.loopexit14

38:                                               ; preds = %36
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.42, i64 noundef %21) #24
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
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.42, i64 noundef %39) #24
  unreachable

45:                                               ; preds = %.loopexit14, %41
  %46 = mul i64 %39, %1
  %47 = tail call i64 @llvm.umax.i64(i64 %46, i64 1)
  %48 = shl i64 %0, 3
  %49 = sub i64 9223372036854775736, %48
  %50 = icmp ugt i64 %47, %49
  br i1 %50, label %51, label %52

51:                                               ; preds = %45
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.42, i64 noundef %39) #24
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
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.42, i64 noundef range(i64 1, 0) %47) #24
  unreachable

63:                                               ; preds = %59
  %64 = add i64 %48, 71
  %65 = add i64 %64, %47
  %66 = icmp slt i64 %65, 0
  br i1 %66, label %67, label %68

67:                                               ; preds = %63
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.42, i64 noundef %65) #24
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.42) #24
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
  %89 = load <2 x i64>, ptr %87, align 8, !tbaa !68
  %90 = load <2 x i64>, ptr %88, align 8, !tbaa !68
  %91 = getelementptr inbounds nuw i64, ptr %81, i64 %86
  %92 = getelementptr inbounds nuw i8, ptr %91, i64 16
  store <2 x i64> %89, ptr %91, align 8, !tbaa !24
  store <2 x i64> %90, ptr %92, align 8, !tbaa !24
  %93 = add nuw nsw i64 %86, 4
  %94 = icmp eq i64 %93, %84
  br i1 %94, label %95, label %85, !llvm.loop !73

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
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 8 %scevgep, ptr align 8 %scevgep78, i64 %100, i1 false), !tbaa !74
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
declare { i64, i1 } @llvm.smul.with.overflow.i64(i64, i64) #9

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare { i64, i1 } @llvm.umul.with.overflow.i64(i64, i64) #9

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umax.i64(i64, i64) #9

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @buchar_dynarray_dimension(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #13 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %4 = getelementptr inbounds i64, ptr %3, i64 %1
  %5 = load i64, ptr %4, align 8, !tbaa !24
  ret i64 %5
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @buchar_dynarray_dimension_or(ptr noundef readonly captures(address_is_null) %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #13 {
  %4 = icmp eq ptr %0, null
  br i1 %4, label %9, label %5

5:                                                ; preds = %3
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %7 = getelementptr inbounds i64, ptr %6, i64 %1
  %8 = load i64, ptr %7, align 8, !tbaa !24
  br label %9

9:                                                ; preds = %3, %5
  %10 = phi i64 [ %8, %5 ], [ %2, %3 ]
  ret i64 %10
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #14

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @calloc(i64 noundef, i64 noundef) local_unnamed_addr #15

; Function Attrs: cold nofree noreturn nounwind uwtable
define internal fastcc void @buchar_dynarray_oob(i64 noundef %0, i64 noundef %1) unnamed_addr #16 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.15.108, ptr noundef nonnull @.str.2.44) #24
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.88, i64 noundef %0) #24
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.15.108, ptr noundef nonnull @.str.3.45) #24
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.88, i64 noundef %1) #24
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #25
  unreachable
}

; Function Attrs: nofree nounwind uwtable
define dso_local ptr @buchar_dynarray_addr1(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #5 {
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
define dso_local ptr @buchar_dynarray_flat_addr(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #13 {
  %3 = load ptr, ptr %0, align 8, !tbaa !22
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %5 = load i64, ptr %4, align 8, !tbaa !24
  %6 = mul i64 %5, %1
  %7 = getelementptr inbounds i8, ptr %3, i64 %6
  ret ptr %7
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local ptr @buchar_dynarray_data(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #13 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %5, label %3

3:                                                ; preds = %1
  %4 = load ptr, ptr %0, align 8, !tbaa !22
  br label %5

5:                                                ; preds = %1, %3
  %6 = phi ptr [ %4, %3 ], [ null, %1 ]
  ret ptr %6
}

; Function Attrs: nofree nounwind uwtable
define dso_local ptr @buchar_dynarray_at1(ptr noundef readnone captures(ret: address, provenance) %0, i64 noundef %1, i64 noundef %2, i64 noundef %3) local_unnamed_addr #5 {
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
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.15.108, ptr noundef nonnull @.str.82) #24
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.15.108, ptr noundef %0) #24
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.135)
  tail call void @exit(i32 noundef 1) #25
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #16 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.15.108, ptr noundef nonnull @.str.2.84) #24
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.15.108, ptr noundef %0) #24
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.15.108, ptr noundef nonnull @.str.3.85) #24
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.88, i64 noundef %1) #24
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.136)
  tail call void @exit(i32 noundef 1) #25
  unreachable
}

; Function Attrs: mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define internal void @buchar_string_arc_destructor(ptr noundef readonly captures(none) %0) #20 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !75
  tail call void @free(ptr noundef %3)
  ret void
}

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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.93) #24
  unreachable

19:                                               ; preds = %bucle_arc_alloc.exit.i
  %20 = getelementptr i8, ptr %hdr.i.i, i64 24
  store i64 %1, ptr %20, align 8, !tbaa !78
  %21 = add i64 %1, 1
  %22 = icmp slt i64 %21, 0
  br i1 %22, label %23, label %24

23:                                               ; preds = %19
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.93, i64 noundef %21) #24
  unreachable

24:                                               ; preds = %19
  %25 = tail call i64 @llvm.umax.i64(i64 %21, i64 1)
  %26 = tail call ptr @malloc(i64 noundef %25) #26
  %27 = icmp eq ptr %26, null
  br i1 %27, label %28, label %buchar_string_alloc.exit

28:                                               ; preds = %24
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.93) #24
  unreachable

buchar_string_alloc.exit:                         ; preds = %24
  %29 = getelementptr i8, ptr %hdr.i.i, i64 32
  store ptr %26, ptr %29, align 8, !tbaa !75
  store i8 0, ptr %26, align 1, !tbaa !74
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %26, ptr align 1 %0, i64 %1, i1 false)
  %30 = getelementptr inbounds i8, ptr %26, i64 %1
  store i8 0, ptr %30, align 1, !tbaa !74
  store i64 %1, ptr %payload.i.i, align 8, !tbaa !79
  ret ptr %payload.i.i
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i64 0, 2) i64 @buchar_string_eq(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #21 {
  %3 = load i64, ptr %0, align 8, !tbaa !79
  %4 = load i64, ptr %1, align 8, !tbaa !79
  %5 = icmp eq i64 %3, %4
  br i1 %5, label %6, label %14

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %8 = load ptr, ptr %7, align 8, !tbaa !75
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %10 = load ptr, ptr %9, align 8, !tbaa !75
  %11 = tail call i32 @memcmp(ptr noundef %8, ptr noundef %10, i64 noundef %3)
  %12 = icmp eq i32 %11, 0
  %13 = zext i1 %12 to i64
  br label %14

14:                                               ; preds = %2, %6
  %15 = phi i64 [ %13, %6 ], [ 0, %2 ]
  ret i64 %15
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_string_noeol(ptr noundef readonly captures(none) %0) local_unnamed_addr #5 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !75
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.15.108, ptr noundef %3) #24
  ret void
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i64 0, 2) i64 @buchar_variant_eq(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #21 {
  %3 = load i64, ptr %0, align 8, !tbaa !80
  %4 = load i64, ptr %1, align 8, !tbaa !80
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
  %9 = load i64, ptr %8, align 8, !tbaa !68
  %10 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %11 = load i64, ptr %10, align 8, !tbaa !68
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
  %33 = load i64, ptr %32, align 8, !tbaa !68
  %34 = inttoptr i64 %33 to ptr
  %35 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %36 = load i64, ptr %35, align 8, !tbaa !68
  %37 = inttoptr i64 %36 to ptr
  %38 = load i64, ptr %34, align 8, !tbaa !79
  %39 = load i64, ptr %37, align 8, !tbaa !79
  %40 = icmp eq i64 %38, %39
  br i1 %40, label %41, label %buchar_string_eq.exit

41:                                               ; preds = %31
  %42 = getelementptr inbounds nuw i8, ptr %34, i64 16
  %43 = load ptr, ptr %42, align 8, !tbaa !75
  %44 = getelementptr inbounds nuw i8, ptr %37, i64 16
  %45 = load ptr, ptr %44, align 8, !tbaa !75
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
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.130, double noundef %0) #24
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.131, double noundef %1) #24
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

attributes #0 = { uwtable }
attributes #1 = { nofree nounwind uwtable }
attributes #2 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable }
attributes #3 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #4 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #5 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #6 = { nofree noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #7 = { nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #8 = { mustprogress nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write) }
attributes #9 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #10 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #11 = { nofree nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #12 = { mustprogress nofree nounwind willreturn memory(readwrite, argmem: none, target_mem0: none, target_mem1: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #13 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #14 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #15 = { mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #16 = { cold nofree noreturn nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #17 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #18 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: read) "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #19 = { mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem0: none, target_mem1: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #20 = { mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #21 = { mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #22 = { nofree nounwind }
attributes #23 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #24 = { nounwind }
attributes #25 = { cold noreturn nounwind }
attributes #26 = { allocsize(0) }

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
!26 = !{}
!27 = !{i64 48}
!28 = !{i64 8}
!29 = !{!30, !30, i64 0}
!30 = !{!"double", !15, i64 0}
!31 = distinct !{!31, !32, !33}
!32 = !{!"llvm.loop.isvectorized", i32 1}
!33 = !{!"llvm.loop.unroll.runtime.disable"}
!34 = !{!"branch_weights", i32 4, i32 12}
!35 = distinct !{!35, !32, !33}
!36 = distinct !{!36, !37}
!37 = !{!"llvm.loop.unroll.disable"}
!38 = distinct !{!38, !32}
!39 = distinct !{!39, !37, !40, !41, !42}
!40 = !{!"llvm.loop.vectorize.enable", i1 false}
!41 = !{!"llvm.loop.licm_versioning.disable"}
!42 = !{!"llvm.loop.distribute.enable", i1 false}
!43 = distinct !{!43, !32, !33}
!44 = distinct !{!44, !32, !33}
!45 = distinct !{!45, !37}
!46 = distinct !{!46, !32}
!47 = distinct !{!47, !37, !40, !41, !42}
!48 = distinct !{!48, !32, !33}
!49 = distinct !{!49, !32, !33}
!50 = distinct !{!50, !37}
!51 = distinct !{!51, !32}
!52 = distinct !{!52, !37, !40, !41, !42}
!53 = distinct !{!53, !32, !33}
!54 = distinct !{!54, !32, !33}
!55 = distinct !{!55, !37}
!56 = distinct !{!56, !32}
!57 = distinct !{!57, !37, !40, !41, !42}
!58 = distinct !{!58, !32, !33}
!59 = distinct !{!59, !32, !33}
!60 = distinct !{!60, !37}
!61 = distinct !{!61, !32}
!62 = distinct !{!62, !37, !40, !41, !42}
!63 = distinct !{!63, !64, !65, !66, !33}
!64 = !{!"llvm.loop.mustprogress"}
!65 = !{!"llvm.loop.vectorize.width", i32 1}
!66 = !{!"llvm.loop.interleave.count", i32 1}
!67 = distinct !{!67, !37, !65, !66}
!68 = !{!69, !69, i64 0}
!69 = !{!"long long", !15, i64 0}
!70 = distinct !{!70, !64, !65, !66, !33}
!71 = distinct !{!71, !64, !72, !65, !66, !33}
!72 = !{!"llvm.loop.peeled.count", i32 1}
!73 = distinct !{!73, !64, !32, !33}
!74 = !{!15, !15, i64 0}
!75 = !{!76, !77, i64 16}
!76 = !{!"BucleString", !69, i64 0, !69, i64 8, !77, i64 16}
!77 = !{!"p1 omnipotent char", !23, i64 0}
!78 = !{!76, !69, i64 8}
!79 = !{!76, !69, i64 0}
!80 = !{!81, !69, i64 0}
!81 = !{!"BucharVariant", !69, i64 0, !15, i64 8}
