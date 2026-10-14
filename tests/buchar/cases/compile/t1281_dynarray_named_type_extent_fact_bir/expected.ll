; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@__bucle.src.1.a = local_unnamed_addr global ptr null
@__bucle.src.1.s = local_unnamed_addr global ptr null
@__bucle.src.1.t = local_unnamed_addr global ptr null
@kBucharDynArrayTypeId = internal unnamed_addr global i32 0, align 4
@kBucharDynArrayDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str.40, i64 40, ptr @buchar_dynarray_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str.40 = private unnamed_addr constant [9 x i8] c"dynarray\00", align 1
@.str.2.42 = private unnamed_addr constant [16 x i8] c"dynarray index \00", align 1
@.str.3.43 = private unnamed_addr constant [19 x i8] c" out of range [0, \00", align 1
@.str.76 = private unnamed_addr constant [34 x i8] c"runtime error: out of memory in '\00", align 1
@.str.2.78 = private unnamed_addr constant [17 x i8] c"runtime error: '\00", align 1
@.str.3.79 = private unnamed_addr constant [15 x i8] c"' cannot hold \00", align 1
@.str.6.82 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@kBucharStringTypeId = internal unnamed_addr global i32 0, align 4
@kBucharStringDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str.87, i64 24, ptr @buchar_string_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str.87 = private unnamed_addr constant [7 x i8] c"string\00", align 1
@.str.12.99 = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat
@.bucle_arc_site = private unnamed_addr constant [18 x i8] c"ARC type registry\00", align 1
@.str.1.119 = private unnamed_addr constant [3 x i8] c"%g\00", align 1
@.str.2.120 = private unnamed_addr constant [4 x i8] c"%+g\00", align 1
@str = private unnamed_addr constant [2 x i8] c")\00", align 1
@str.124 = private unnamed_addr constant [2 x i8] c"'\00", align 1
@str.125 = private unnamed_addr constant [10 x i8] c" elements\00", align 1

; Function Attrs: uwtable
define noundef i64 @main() local_unnamed_addr #0 {
entry:
  %0 = alloca i64, align 8
  %1 = alloca i64, align 8
  store ptr null, ptr @__bucle.src.1.a, align 8
  %2 = alloca i64, align 8
  store ptr null, ptr @__bucle.src.1.s, align 8
  store ptr null, ptr @__bucle.src.1.t, align 8
  store i64 3, ptr %2, align 8
  %3 = call noundef nonnull align 8 dereferenceable(48) ptr @buchar_dynarray_new_shaped(i64 1, i64 8, ptr nonnull %2)
  %4 = load ptr, ptr %3, align 8, !tbaa !22
  %5 = getelementptr inbounds nuw i8, ptr %3, i64 24
  store i64 1, ptr %4, align 4
  %6 = load ptr, ptr %3, align 8, !tbaa !22
  %7 = load i64, ptr %5, align 8, !tbaa !24
  %8 = getelementptr inbounds i8, ptr %6, i64 %7
  store i64 2, ptr %8, align 4
  %9 = load ptr, ptr %3, align 8, !tbaa !22
  %10 = load i64, ptr %5, align 8, !tbaa !24
  %11 = shl i64 %10, 1
  %12 = getelementptr inbounds i8, ptr %9, i64 %11
  store i64 3, ptr %12, align 4
  store ptr %3, ptr @__bucle.src.1.a, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %1)
  %hdr.i.i = getelementptr i8, ptr %3, i64 -16
  %rc.i.i = load i64, ptr %hdr.i.i, align 8
  %13 = add i64 %rc.i.i, 1
  store i64 %13, ptr %hdr.i.i, align 8
  %14 = getelementptr inbounds nuw i8, ptr %3, i64 40
  %15 = load i64, ptr %14, align 8, !tbaa !24
  store i64 %15, ptr %1, align 8
  %16 = call noundef nonnull align 8 dereferenceable(48) ptr @buchar_dynarray_new_shaped(i64 1, i64 8, ptr nonnull %1)
  %17 = load ptr, ptr %16, align 8, !tbaa !22
  %18 = load ptr, ptr %3, align 8, !tbaa !22
  %19 = icmp sgt i64 %15, 0
  br i1 %19, label %iter.check, label %for.exit3.i

iter.check:                                       ; preds = %entry
  %20 = ptrtoint ptr %18 to i64
  %21 = ptrtoint ptr %17 to i64
  %min.iters.check = icmp ult i64 %15, 4
  %22 = sub i64 %21, %20
  %diff.check = icmp ult i64 %22, 128
  %or.cond = select i1 %min.iters.check, i1 true, i1 %diff.check
  br i1 %or.cond, label %for.body1.i.preheader, label %vector.main.loop.iter.check

vector.main.loop.iter.check:                      ; preds = %iter.check
  %min.iters.check69 = icmp ult i64 %15, 16
  br i1 %min.iters.check69, label %vec.epilog.ph, label %vector.ph

vector.ph:                                        ; preds = %vector.main.loop.iter.check
  %n.mod.vf = and i64 %15, 12
  %n.vec = and i64 %15, 9223372036854775792
  br label %vector.body

vector.body:                                      ; preds = %vector.body, %vector.ph
  %index = phi i64 [ 0, %vector.ph ], [ %index.next, %vector.body ]
  %23 = shl i64 %index, 3
  %24 = getelementptr inbounds i8, ptr %18, i64 %23
  %25 = getelementptr inbounds nuw i8, ptr %24, i64 32
  %26 = getelementptr inbounds nuw i8, ptr %24, i64 64
  %27 = getelementptr inbounds nuw i8, ptr %24, i64 96
  %wide.load = load <4 x i64>, ptr %24, align 4, !tbaa !26
  %wide.load70 = load <4 x i64>, ptr %25, align 4, !tbaa !26
  %wide.load71 = load <4 x i64>, ptr %26, align 4, !tbaa !26
  %wide.load72 = load <4 x i64>, ptr %27, align 4, !tbaa !26
  %28 = shl <4 x i64> %wide.load, splat (i64 1)
  %29 = shl <4 x i64> %wide.load70, splat (i64 1)
  %30 = shl <4 x i64> %wide.load71, splat (i64 1)
  %31 = shl <4 x i64> %wide.load72, splat (i64 1)
  %32 = getelementptr inbounds i8, ptr %17, i64 %23
  %33 = getelementptr inbounds nuw i8, ptr %32, i64 32
  %34 = getelementptr inbounds nuw i8, ptr %32, i64 64
  %35 = getelementptr inbounds nuw i8, ptr %32, i64 96
  store <4 x i64> %28, ptr %32, align 4, !tbaa !26
  store <4 x i64> %29, ptr %33, align 4, !tbaa !26
  store <4 x i64> %30, ptr %34, align 4, !tbaa !26
  store <4 x i64> %31, ptr %35, align 4, !tbaa !26
  %index.next = add nuw i64 %index, 16
  %36 = icmp eq i64 %index.next, %n.vec
  br i1 %36, label %middle.block, label %vector.body, !llvm.loop !28

middle.block:                                     ; preds = %vector.body
  %cmp.n = icmp eq i64 %15, %n.vec
  br i1 %cmp.n, label %for.exit3.i, label %vec.epilog.iter.check

vec.epilog.iter.check:                            ; preds = %middle.block
  %min.epilog.iters.check = icmp eq i64 %n.mod.vf, 0
  br i1 %min.epilog.iters.check, label %for.body1.i.preheader, label %vec.epilog.ph, !prof !31

vec.epilog.ph:                                    ; preds = %vector.main.loop.iter.check, %vec.epilog.iter.check
  %vec.epilog.resume.val = phi i64 [ %n.vec, %vec.epilog.iter.check ], [ 0, %vector.main.loop.iter.check ]
  %n.vec74 = and i64 %15, 9223372036854775804
  br label %vec.epilog.vector.body

vec.epilog.vector.body:                           ; preds = %vec.epilog.vector.body, %vec.epilog.ph
  %index75 = phi i64 [ %vec.epilog.resume.val, %vec.epilog.ph ], [ %index.next77, %vec.epilog.vector.body ]
  %37 = shl i64 %index75, 3
  %38 = getelementptr inbounds i8, ptr %18, i64 %37
  %wide.load76 = load <4 x i64>, ptr %38, align 4, !tbaa !26
  %39 = shl <4 x i64> %wide.load76, splat (i64 1)
  %40 = getelementptr inbounds i8, ptr %17, i64 %37
  store <4 x i64> %39, ptr %40, align 4, !tbaa !26
  %index.next77 = add nuw i64 %index75, 4
  %41 = icmp eq i64 %index.next77, %n.vec74
  br i1 %41, label %vec.epilog.middle.block, label %vec.epilog.vector.body, !llvm.loop !32

vec.epilog.middle.block:                          ; preds = %vec.epilog.vector.body
  %cmp.n78 = icmp eq i64 %15, %n.vec74
  br i1 %cmp.n78, label %for.exit3.i, label %for.body1.i.preheader

for.body1.i.preheader:                            ; preds = %iter.check, %vec.epilog.iter.check, %vec.epilog.middle.block
  %.016.i.ph = phi i64 [ 0, %iter.check ], [ %n.vec, %vec.epilog.iter.check ], [ %n.vec74, %vec.epilog.middle.block ]
  %42 = sub nsw i64 %15, %.016.i.ph
  %xtraiter = and i64 %42, 7
  %lcmp.mod.not = icmp eq i64 %xtraiter, 0
  br i1 %lcmp.mod.not, label %for.body1.i.prol.loopexit, label %for.body1.i.prol

for.body1.i.prol:                                 ; preds = %for.body1.i.preheader, %for.body1.i.prol
  %.016.i.prol = phi i64 [ %48, %for.body1.i.prol ], [ %.016.i.ph, %for.body1.i.preheader ]
  %prol.iter = phi i64 [ %prol.iter.next, %for.body1.i.prol ], [ 0, %for.body1.i.preheader ]
  %43 = shl i64 %.016.i.prol, 3
  %44 = getelementptr inbounds i8, ptr %18, i64 %43
  %45 = load i64, ptr %44, align 4, !tbaa !26
  %46 = shl i64 %45, 1
  %47 = getelementptr inbounds i8, ptr %17, i64 %43
  store i64 %46, ptr %47, align 4, !tbaa !26
  %48 = add nuw nsw i64 %.016.i.prol, 1
  %prol.iter.next = add i64 %prol.iter, 1
  %prol.iter.cmp.not = icmp eq i64 %prol.iter.next, %xtraiter
  br i1 %prol.iter.cmp.not, label %for.body1.i.prol.loopexit, label %for.body1.i.prol, !llvm.loop !33

for.body1.i.prol.loopexit:                        ; preds = %for.body1.i.prol, %for.body1.i.preheader
  %.016.i.unr = phi i64 [ %.016.i.ph, %for.body1.i.preheader ], [ %48, %for.body1.i.prol ]
  %49 = sub nsw i64 %.016.i.ph, %15
  %50 = icmp ugt i64 %49, -8
  br i1 %50, label %for.exit3.i, label %for.body1.i

for.body1.i:                                      ; preds = %for.body1.i.prol.loopexit, %for.body1.i
  %.016.i = phi i64 [ %98, %for.body1.i ], [ %.016.i.unr, %for.body1.i.prol.loopexit ]
  %51 = shl i64 %.016.i, 3
  %52 = getelementptr inbounds i8, ptr %18, i64 %51
  %53 = load i64, ptr %52, align 4, !tbaa !26
  %54 = shl i64 %53, 1
  %55 = getelementptr inbounds i8, ptr %17, i64 %51
  store i64 %54, ptr %55, align 4, !tbaa !26
  %56 = shl i64 %.016.i, 3
  %57 = add i64 %56, 8
  %58 = getelementptr inbounds i8, ptr %18, i64 %57
  %59 = load i64, ptr %58, align 4, !tbaa !26
  %60 = shl i64 %59, 1
  %61 = getelementptr inbounds i8, ptr %17, i64 %57
  store i64 %60, ptr %61, align 4, !tbaa !26
  %62 = shl i64 %.016.i, 3
  %63 = add i64 %62, 16
  %64 = getelementptr inbounds i8, ptr %18, i64 %63
  %65 = load i64, ptr %64, align 4, !tbaa !26
  %66 = shl i64 %65, 1
  %67 = getelementptr inbounds i8, ptr %17, i64 %63
  store i64 %66, ptr %67, align 4, !tbaa !26
  %68 = shl i64 %.016.i, 3
  %69 = add i64 %68, 24
  %70 = getelementptr inbounds i8, ptr %18, i64 %69
  %71 = load i64, ptr %70, align 4, !tbaa !26
  %72 = shl i64 %71, 1
  %73 = getelementptr inbounds i8, ptr %17, i64 %69
  store i64 %72, ptr %73, align 4, !tbaa !26
  %74 = shl i64 %.016.i, 3
  %75 = add i64 %74, 32
  %76 = getelementptr inbounds i8, ptr %18, i64 %75
  %77 = load i64, ptr %76, align 4, !tbaa !26
  %78 = shl i64 %77, 1
  %79 = getelementptr inbounds i8, ptr %17, i64 %75
  store i64 %78, ptr %79, align 4, !tbaa !26
  %80 = shl i64 %.016.i, 3
  %81 = add i64 %80, 40
  %82 = getelementptr inbounds i8, ptr %18, i64 %81
  %83 = load i64, ptr %82, align 4, !tbaa !26
  %84 = shl i64 %83, 1
  %85 = getelementptr inbounds i8, ptr %17, i64 %81
  store i64 %84, ptr %85, align 4, !tbaa !26
  %86 = shl i64 %.016.i, 3
  %87 = add i64 %86, 48
  %88 = getelementptr inbounds i8, ptr %18, i64 %87
  %89 = load i64, ptr %88, align 4, !tbaa !26
  %90 = shl i64 %89, 1
  %91 = getelementptr inbounds i8, ptr %17, i64 %87
  store i64 %90, ptr %91, align 4, !tbaa !26
  %92 = shl i64 %.016.i, 3
  %93 = add i64 %92, 56
  %94 = getelementptr inbounds i8, ptr %18, i64 %93
  %95 = load i64, ptr %94, align 4, !tbaa !26
  %96 = shl i64 %95, 1
  %97 = getelementptr inbounds i8, ptr %17, i64 %93
  store i64 %96, ptr %97, align 4, !tbaa !26
  %98 = add nuw nsw i64 %.016.i, 8
  %exitcond.not.i.7 = icmp eq i64 %98, %15
  br i1 %exitcond.not.i.7, label %for.exit3.i, label %for.body1.i, !llvm.loop !35

for.exit3.i:                                      ; preds = %for.body1.i.prol.loopexit, %for.body1.i, %middle.block, %vec.epilog.middle.block, %entry
  %rc.i18.i = load i64, ptr %hdr.i.i, align 8
  %rc1.i.i = add i64 %rc.i18.i, -1
  store i64 %rc1.i.i, ptr %hdr.i.i, align 8
  %99 = icmp eq i64 %rc1.i.i, 0
  br i1 %99, label %do_free.i.i, label %__bucle.src.11.scale_plain.exit

do_free.i.i:                                      ; preds = %for.exit3.i
  %tidp.i.i = getelementptr i8, ptr %3, i64 -8
  %tid.i.i = load i32, ptr %tidp.i.i, align 8
  %100 = add i32 %tid.i.i, -1
  %101 = icmp ult i32 %100, 63
  br i1 %101, label %lookup_desc.i.i, label %skip_dtor.i.i

lookup_desc.i.i:                                  ; preds = %do_free.i.i
  %idx.i.i = zext nneg i32 %tid.i.i to i64
  %slot.i.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i
  %desc.i.i = load ptr, ptr %slot.i.i, align 8
  %102 = icmp eq ptr %desc.i.i, null
  br i1 %102, label %skip_dtor.i.i, label %read_dtor.i.i

read_dtor.i.i:                                    ; preds = %lookup_desc.i.i
  %dtorp.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i, i64 16
  %dtor.i.i = load ptr, ptr %dtorp.i.i, align 8
  %103 = icmp eq ptr %dtor.i.i, null
  br i1 %103, label %skip_dtor.i.i, label %call_dtor.i.i

call_dtor.i.i:                                    ; preds = %read_dtor.i.i
  tail call void %dtor.i.i(ptr nonnull align 8 dereferenceable(48) %3)
  br label %skip_dtor.i.i

skip_dtor.i.i:                                    ; preds = %call_dtor.i.i, %read_dtor.i.i, %lookup_desc.i.i, %do_free.i.i
  tail call void @free(ptr %hdr.i.i)
  br label %__bucle.src.11.scale_plain.exit

__bucle.src.11.scale_plain.exit:                  ; preds = %for.exit3.i, %skip_dtor.i.i
  call void @llvm.lifetime.end.p0(ptr nonnull %1)
  store ptr %16, ptr @__bucle.src.1.s, align 8
  %104 = load ptr, ptr @__bucle.src.1.a, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %0)
  %hdr.i.i1 = getelementptr i8, ptr %104, i64 -16
  %rc.i.i2 = load i64, ptr %hdr.i.i1, align 4
  %105 = add i64 %rc.i.i2, 1
  store i64 %105, ptr %hdr.i.i1, align 4
  %106 = getelementptr inbounds nuw i8, ptr %104, i64 40
  %107 = load i64, ptr %106, align 8, !tbaa !24
  store i64 %107, ptr %0, align 8
  %108 = call noundef nonnull align 8 dereferenceable(48) ptr @buchar_dynarray_new_shaped(i64 1, i64 8, ptr nonnull %0)
  %109 = load ptr, ptr %108, align 8, !tbaa !22
  %110 = load ptr, ptr %104, align 8, !tbaa !22
  %111 = icmp sgt i64 %107, 0
  br i1 %111, label %iter.check83, label %for.exit7.i

iter.check83:                                     ; preds = %__bucle.src.11.scale_plain.exit
  %112 = ptrtoint ptr %110 to i64
  %113 = ptrtoint ptr %109 to i64
  %min.iters.check81 = icmp ult i64 %107, 4
  %114 = sub i64 %113, %112
  %diff.check80 = icmp ult i64 %114, 128
  %or.cond112 = select i1 %min.iters.check81, i1 true, i1 %diff.check80
  br i1 %or.cond112, label %for.body5.i.preheader, label %vector.main.loop.iter.check85

vector.main.loop.iter.check85:                    ; preds = %iter.check83
  %min.iters.check84 = icmp ult i64 %107, 16
  br i1 %min.iters.check84, label %vec.epilog.ph102, label %vector.ph86

vector.ph86:                                      ; preds = %vector.main.loop.iter.check85
  %n.mod.vf87 = and i64 %107, 12
  %n.vec88 = and i64 %107, 9223372036854775792
  br label %vector.body89

vector.body89:                                    ; preds = %vector.body89, %vector.ph86
  %index90 = phi i64 [ 0, %vector.ph86 ], [ %index.next95, %vector.body89 ]
  %115 = shl i64 %index90, 3
  %116 = getelementptr inbounds i8, ptr %110, i64 %115
  %117 = getelementptr inbounds nuw i8, ptr %116, i64 32
  %118 = getelementptr inbounds nuw i8, ptr %116, i64 64
  %119 = getelementptr inbounds nuw i8, ptr %116, i64 96
  %wide.load91 = load <4 x i64>, ptr %116, align 4, !tbaa !26
  %wide.load92 = load <4 x i64>, ptr %117, align 4, !tbaa !26
  %wide.load93 = load <4 x i64>, ptr %118, align 4, !tbaa !26
  %wide.load94 = load <4 x i64>, ptr %119, align 4, !tbaa !26
  %120 = shl <4 x i64> %wide.load91, splat (i64 1)
  %121 = shl <4 x i64> %wide.load92, splat (i64 1)
  %122 = shl <4 x i64> %wide.load93, splat (i64 1)
  %123 = shl <4 x i64> %wide.load94, splat (i64 1)
  %124 = getelementptr inbounds i8, ptr %109, i64 %115
  %125 = getelementptr inbounds nuw i8, ptr %124, i64 32
  %126 = getelementptr inbounds nuw i8, ptr %124, i64 64
  %127 = getelementptr inbounds nuw i8, ptr %124, i64 96
  store <4 x i64> %120, ptr %124, align 4, !tbaa !26
  store <4 x i64> %121, ptr %125, align 4, !tbaa !26
  store <4 x i64> %122, ptr %126, align 4, !tbaa !26
  store <4 x i64> %123, ptr %127, align 4, !tbaa !26
  %index.next95 = add nuw i64 %index90, 16
  %128 = icmp eq i64 %index.next95, %n.vec88
  br i1 %128, label %middle.block96, label %vector.body89, !llvm.loop !36

middle.block96:                                   ; preds = %vector.body89
  %cmp.n97 = icmp eq i64 %107, %n.vec88
  br i1 %cmp.n97, label %for.exit7.i, label %vec.epilog.iter.check100

vec.epilog.iter.check100:                         ; preds = %middle.block96
  %min.epilog.iters.check101 = icmp eq i64 %n.mod.vf87, 0
  br i1 %min.epilog.iters.check101, label %for.body5.i.preheader, label %vec.epilog.ph102, !prof !31

vec.epilog.ph102:                                 ; preds = %vector.main.loop.iter.check85, %vec.epilog.iter.check100
  %vec.epilog.resume.val98 = phi i64 [ %n.vec88, %vec.epilog.iter.check100 ], [ 0, %vector.main.loop.iter.check85 ]
  %n.vec104 = and i64 %107, 9223372036854775804
  br label %vec.epilog.vector.body105

vec.epilog.vector.body105:                        ; preds = %vec.epilog.vector.body105, %vec.epilog.ph102
  %index106 = phi i64 [ %vec.epilog.resume.val98, %vec.epilog.ph102 ], [ %index.next108, %vec.epilog.vector.body105 ]
  %129 = shl i64 %index106, 3
  %130 = getelementptr inbounds i8, ptr %110, i64 %129
  %wide.load107 = load <4 x i64>, ptr %130, align 4, !tbaa !26
  %131 = shl <4 x i64> %wide.load107, splat (i64 1)
  %132 = getelementptr inbounds i8, ptr %109, i64 %129
  store <4 x i64> %131, ptr %132, align 4, !tbaa !26
  %index.next108 = add nuw i64 %index106, 4
  %133 = icmp eq i64 %index.next108, %n.vec104
  br i1 %133, label %vec.epilog.middle.block109, label %vec.epilog.vector.body105, !llvm.loop !37

vec.epilog.middle.block109:                       ; preds = %vec.epilog.vector.body105
  %cmp.n110 = icmp eq i64 %107, %n.vec104
  br i1 %cmp.n110, label %for.exit7.i, label %for.body5.i.preheader

for.body5.i.preheader:                            ; preds = %iter.check83, %vec.epilog.iter.check100, %vec.epilog.middle.block109
  %.020.i.ph = phi i64 [ 0, %iter.check83 ], [ %n.vec88, %vec.epilog.iter.check100 ], [ %n.vec104, %vec.epilog.middle.block109 ]
  %134 = sub nsw i64 %107, %.020.i.ph
  %xtraiter113 = and i64 %134, 7
  %lcmp.mod114.not = icmp eq i64 %xtraiter113, 0
  br i1 %lcmp.mod114.not, label %for.body5.i.prol.loopexit, label %for.body5.i.prol

for.body5.i.prol:                                 ; preds = %for.body5.i.preheader, %for.body5.i.prol
  %.020.i.prol = phi i64 [ %140, %for.body5.i.prol ], [ %.020.i.ph, %for.body5.i.preheader ]
  %prol.iter115 = phi i64 [ %prol.iter115.next, %for.body5.i.prol ], [ 0, %for.body5.i.preheader ]
  %135 = shl i64 %.020.i.prol, 3
  %136 = getelementptr inbounds i8, ptr %110, i64 %135
  %137 = load i64, ptr %136, align 4, !tbaa !26
  %138 = shl i64 %137, 1
  %139 = getelementptr inbounds i8, ptr %109, i64 %135
  store i64 %138, ptr %139, align 4, !tbaa !26
  %140 = add nuw nsw i64 %.020.i.prol, 1
  %prol.iter115.next = add i64 %prol.iter115, 1
  %prol.iter115.cmp.not = icmp eq i64 %prol.iter115.next, %xtraiter113
  br i1 %prol.iter115.cmp.not, label %for.body5.i.prol.loopexit, label %for.body5.i.prol, !llvm.loop !38

for.body5.i.prol.loopexit:                        ; preds = %for.body5.i.prol, %for.body5.i.preheader
  %.020.i.unr = phi i64 [ %.020.i.ph, %for.body5.i.preheader ], [ %140, %for.body5.i.prol ]
  %141 = sub nsw i64 %.020.i.ph, %107
  %142 = icmp ugt i64 %141, -8
  br i1 %142, label %for.exit7.i, label %for.body5.i

for.body5.i:                                      ; preds = %for.body5.i.prol.loopexit, %for.body5.i
  %.020.i = phi i64 [ %190, %for.body5.i ], [ %.020.i.unr, %for.body5.i.prol.loopexit ]
  %143 = shl i64 %.020.i, 3
  %144 = getelementptr inbounds i8, ptr %110, i64 %143
  %145 = load i64, ptr %144, align 4, !tbaa !26
  %146 = shl i64 %145, 1
  %147 = getelementptr inbounds i8, ptr %109, i64 %143
  store i64 %146, ptr %147, align 4, !tbaa !26
  %148 = shl i64 %.020.i, 3
  %149 = add i64 %148, 8
  %150 = getelementptr inbounds i8, ptr %110, i64 %149
  %151 = load i64, ptr %150, align 4, !tbaa !26
  %152 = shl i64 %151, 1
  %153 = getelementptr inbounds i8, ptr %109, i64 %149
  store i64 %152, ptr %153, align 4, !tbaa !26
  %154 = shl i64 %.020.i, 3
  %155 = add i64 %154, 16
  %156 = getelementptr inbounds i8, ptr %110, i64 %155
  %157 = load i64, ptr %156, align 4, !tbaa !26
  %158 = shl i64 %157, 1
  %159 = getelementptr inbounds i8, ptr %109, i64 %155
  store i64 %158, ptr %159, align 4, !tbaa !26
  %160 = shl i64 %.020.i, 3
  %161 = add i64 %160, 24
  %162 = getelementptr inbounds i8, ptr %110, i64 %161
  %163 = load i64, ptr %162, align 4, !tbaa !26
  %164 = shl i64 %163, 1
  %165 = getelementptr inbounds i8, ptr %109, i64 %161
  store i64 %164, ptr %165, align 4, !tbaa !26
  %166 = shl i64 %.020.i, 3
  %167 = add i64 %166, 32
  %168 = getelementptr inbounds i8, ptr %110, i64 %167
  %169 = load i64, ptr %168, align 4, !tbaa !26
  %170 = shl i64 %169, 1
  %171 = getelementptr inbounds i8, ptr %109, i64 %167
  store i64 %170, ptr %171, align 4, !tbaa !26
  %172 = shl i64 %.020.i, 3
  %173 = add i64 %172, 40
  %174 = getelementptr inbounds i8, ptr %110, i64 %173
  %175 = load i64, ptr %174, align 4, !tbaa !26
  %176 = shl i64 %175, 1
  %177 = getelementptr inbounds i8, ptr %109, i64 %173
  store i64 %176, ptr %177, align 4, !tbaa !26
  %178 = shl i64 %.020.i, 3
  %179 = add i64 %178, 48
  %180 = getelementptr inbounds i8, ptr %110, i64 %179
  %181 = load i64, ptr %180, align 4, !tbaa !26
  %182 = shl i64 %181, 1
  %183 = getelementptr inbounds i8, ptr %109, i64 %179
  store i64 %182, ptr %183, align 4, !tbaa !26
  %184 = shl i64 %.020.i, 3
  %185 = add i64 %184, 56
  %186 = getelementptr inbounds i8, ptr %110, i64 %185
  %187 = load i64, ptr %186, align 4, !tbaa !26
  %188 = shl i64 %187, 1
  %189 = getelementptr inbounds i8, ptr %109, i64 %185
  store i64 %188, ptr %189, align 4, !tbaa !26
  %190 = add nuw nsw i64 %.020.i, 8
  %exitcond.not.i16.7 = icmp eq i64 %190, %107
  br i1 %exitcond.not.i16.7, label %for.exit7.i, label %for.body5.i, !llvm.loop !39

for.exit7.i:                                      ; preds = %for.body5.i.prol.loopexit, %for.body5.i, %middle.block96, %vec.epilog.middle.block109, %__bucle.src.11.scale_plain.exit
  %rc.i22.i = load i64, ptr %hdr.i.i1, align 4
  %rc1.i.i3 = add i64 %rc.i22.i, -1
  store i64 %rc1.i.i3, ptr %hdr.i.i1, align 4
  %191 = icmp eq i64 %rc1.i.i3, 0
  br i1 %191, label %do_free.i.i4, label %__bucle.src.5.scale.exit

do_free.i.i4:                                     ; preds = %for.exit7.i
  %tidp.i.i5 = getelementptr i8, ptr %104, i64 -8
  %tid.i.i6 = load i32, ptr %tidp.i.i5, align 4
  %192 = add i32 %tid.i.i6, -1
  %193 = icmp ult i32 %192, 63
  br i1 %193, label %lookup_desc.i.i8, label %skip_dtor.i.i7

lookup_desc.i.i8:                                 ; preds = %do_free.i.i4
  %idx.i.i9 = zext nneg i32 %tid.i.i6 to i64
  %slot.i.i10 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i9
  %desc.i.i11 = load ptr, ptr %slot.i.i10, align 8
  %194 = icmp eq ptr %desc.i.i11, null
  br i1 %194, label %skip_dtor.i.i7, label %read_dtor.i.i12

read_dtor.i.i12:                                  ; preds = %lookup_desc.i.i8
  %dtorp.i.i13 = getelementptr inbounds nuw i8, ptr %desc.i.i11, i64 16
  %dtor.i.i14 = load ptr, ptr %dtorp.i.i13, align 8
  %195 = icmp eq ptr %dtor.i.i14, null
  br i1 %195, label %skip_dtor.i.i7, label %call_dtor.i.i15

call_dtor.i.i15:                                  ; preds = %read_dtor.i.i12
  tail call void %dtor.i.i14(ptr nonnull align 8 dereferenceable(48) %104)
  br label %skip_dtor.i.i7

skip_dtor.i.i7:                                   ; preds = %call_dtor.i.i15, %read_dtor.i.i12, %lookup_desc.i.i8, %do_free.i.i4
  tail call void @free(ptr %hdr.i.i1)
  br label %__bucle.src.5.scale.exit

__bucle.src.5.scale.exit:                         ; preds = %for.exit7.i, %skip_dtor.i.i7
  call void @llvm.lifetime.end.p0(ptr nonnull %0)
  store ptr %108, ptr @__bucle.src.1.t, align 8
  %196 = load ptr, ptr @__bucle.src.1.s, align 8, !tbaa !22, !nonnull !40, !dereferenceable !41, !align !42, !noundef !40
  %197 = getelementptr inbounds nuw i8, ptr %196, i64 40
  %198 = load i64, ptr %197, align 8, !tbaa !24
  %199 = icmp sgt i64 %198, 0
  br i1 %199, label %buchar_dynarray_addr1.exit, label %200

200:                                              ; preds = %__bucle.src.5.scale.exit
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 0, i64 noundef %198)
  unreachable

buchar_dynarray_addr1.exit:                       ; preds = %__bucle.src.5.scale.exit
  %201 = load ptr, ptr %196, align 8, !tbaa !22
  %202 = load i64, ptr %201, align 4, !tbaa !26
  %.not = icmp eq i64 %198, 1
  br i1 %.not, label %203, label %buchar_dynarray_addr1.exit17

203:                                              ; preds = %buchar_dynarray_addr1.exit
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 1, i64 noundef 1)
  unreachable

buchar_dynarray_addr1.exit17:                     ; preds = %buchar_dynarray_addr1.exit
  %204 = icmp samesign ugt i64 %198, 2
  br i1 %204, label %buchar_dynarray_addr1.exit18, label %205

205:                                              ; preds = %buchar_dynarray_addr1.exit17
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 2, i64 noundef 2)
  unreachable

buchar_dynarray_addr1.exit18:                     ; preds = %buchar_dynarray_addr1.exit17
  %206 = getelementptr inbounds nuw i8, ptr %196, i64 24
  %207 = load i64, ptr %206, align 8, !tbaa !24
  %208 = getelementptr inbounds i8, ptr %201, i64 %207
  %209 = load i64, ptr %208, align 4, !tbaa !26
  %210 = shl i64 %207, 1
  %211 = getelementptr inbounds i8, ptr %201, i64 %210
  %212 = load i64, ptr %211, align 4, !tbaa !26
  %213 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.82, i64 noundef %202) #24
  %putchar.i = tail call i32 @putchar(i32 32)
  %214 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.82, i64 noundef %209) #24
  %putchar.i19 = tail call i32 @putchar(i32 32)
  %215 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.82, i64 noundef %212) #24
  %putchar.i20 = tail call i32 @putchar(i32 10)
  %216 = load ptr, ptr @__bucle.src.1.t, align 8, !tbaa !22, !nonnull !40, !dereferenceable !41, !align !42, !noundef !40
  %217 = getelementptr inbounds nuw i8, ptr %216, i64 40
  %218 = load i64, ptr %217, align 8, !tbaa !24
  %219 = icmp sgt i64 %218, 0
  br i1 %219, label %buchar_dynarray_addr1.exit21, label %220

220:                                              ; preds = %buchar_dynarray_addr1.exit18
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 0, i64 noundef %218)
  unreachable

buchar_dynarray_addr1.exit21:                     ; preds = %buchar_dynarray_addr1.exit18
  %221 = load ptr, ptr %216, align 8, !tbaa !22
  %222 = load i64, ptr %221, align 4, !tbaa !26
  %.not61 = icmp eq i64 %218, 1
  br i1 %.not61, label %223, label %buchar_dynarray_addr1.exit22

223:                                              ; preds = %buchar_dynarray_addr1.exit21
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 1, i64 noundef 1)
  unreachable

buchar_dynarray_addr1.exit22:                     ; preds = %buchar_dynarray_addr1.exit21
  %224 = icmp samesign ugt i64 %218, 2
  br i1 %224, label %buchar_dynarray_addr1.exit23, label %225

225:                                              ; preds = %buchar_dynarray_addr1.exit22
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 2, i64 noundef 2)
  unreachable

buchar_dynarray_addr1.exit23:                     ; preds = %buchar_dynarray_addr1.exit22
  %226 = getelementptr inbounds nuw i8, ptr %216, i64 24
  %227 = load i64, ptr %226, align 8, !tbaa !24
  %228 = getelementptr inbounds i8, ptr %221, i64 %227
  %229 = load i64, ptr %228, align 4, !tbaa !26
  %230 = shl i64 %227, 1
  %231 = getelementptr inbounds i8, ptr %221, i64 %230
  %232 = load i64, ptr %231, align 4, !tbaa !26
  %233 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.82, i64 noundef %222) #24
  %putchar.i24 = tail call i32 @putchar(i32 32)
  %234 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.82, i64 noundef %229) #24
  %putchar.i25 = tail call i32 @putchar(i32 32)
  %235 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.82, i64 noundef %232) #24
  %putchar.i26 = tail call i32 @putchar(i32 10)
  %236 = load ptr, ptr @__bucle.src.1.a, align 8
  %237 = icmp eq ptr %236, null
  br i1 %237, label %bucle_arc_release.exit, label %do_release.i

do_release.i:                                     ; preds = %buchar_dynarray_addr1.exit23
  %hdr.i = getelementptr i8, ptr %236, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 4
  %rc1.i = add i64 %rc.i, -1
  store i64 %rc1.i, ptr %hdr.i, align 4
  %238 = icmp eq i64 %rc1.i, 0
  br i1 %238, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %do_release.i
  %tidp.i = getelementptr i8, ptr %236, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %239 = add i32 %tid.i, -1
  %240 = icmp ult i32 %239, 63
  br i1 %240, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %241 = icmp eq ptr %desc.i, null
  br i1 %241, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %242 = icmp eq ptr %dtor.i, null
  br i1 %242, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %236)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @free(ptr %hdr.i)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %buchar_dynarray_addr1.exit23, %do_release.i, %skip_dtor.i
  %243 = load ptr, ptr @__bucle.src.1.s, align 8
  %244 = icmp eq ptr %243, null
  br i1 %244, label %bucle_arc_release.exit43, label %do_release.i27

do_release.i27:                                   ; preds = %bucle_arc_release.exit
  %hdr.i28 = getelementptr i8, ptr %243, i64 -16
  %rc.i29 = load i64, ptr %hdr.i28, align 4
  %rc1.i30 = add i64 %rc.i29, -1
  store i64 %rc1.i30, ptr %hdr.i28, align 4
  %245 = icmp eq i64 %rc1.i30, 0
  br i1 %245, label %do_free.i31, label %bucle_arc_release.exit43

do_free.i31:                                      ; preds = %do_release.i27
  %tidp.i32 = getelementptr i8, ptr %243, i64 -8
  %tid.i33 = load i32, ptr %tidp.i32, align 4
  %246 = add i32 %tid.i33, -1
  %247 = icmp ult i32 %246, 63
  br i1 %247, label %lookup_desc.i35, label %skip_dtor.i34

lookup_desc.i35:                                  ; preds = %do_free.i31
  %idx.i36 = zext nneg i32 %tid.i33 to i64
  %slot.i37 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i36
  %desc.i38 = load ptr, ptr %slot.i37, align 8
  %248 = icmp eq ptr %desc.i38, null
  br i1 %248, label %skip_dtor.i34, label %read_dtor.i39

read_dtor.i39:                                    ; preds = %lookup_desc.i35
  %dtorp.i40 = getelementptr inbounds nuw i8, ptr %desc.i38, i64 16
  %dtor.i41 = load ptr, ptr %dtorp.i40, align 8
  %249 = icmp eq ptr %dtor.i41, null
  br i1 %249, label %skip_dtor.i34, label %call_dtor.i42

call_dtor.i42:                                    ; preds = %read_dtor.i39
  tail call void %dtor.i41(ptr nonnull %243)
  br label %skip_dtor.i34

skip_dtor.i34:                                    ; preds = %call_dtor.i42, %read_dtor.i39, %lookup_desc.i35, %do_free.i31
  tail call void @free(ptr %hdr.i28)
  br label %bucle_arc_release.exit43

bucle_arc_release.exit43:                         ; preds = %bucle_arc_release.exit, %do_release.i27, %skip_dtor.i34
  %250 = load ptr, ptr @__bucle.src.1.t, align 8
  %251 = icmp eq ptr %250, null
  br i1 %251, label %bucle_arc_release.exit60, label %do_release.i44

do_release.i44:                                   ; preds = %bucle_arc_release.exit43
  %hdr.i45 = getelementptr i8, ptr %250, i64 -16
  %rc.i46 = load i64, ptr %hdr.i45, align 4
  %rc1.i47 = add i64 %rc.i46, -1
  store i64 %rc1.i47, ptr %hdr.i45, align 4
  %252 = icmp eq i64 %rc1.i47, 0
  br i1 %252, label %do_free.i48, label %bucle_arc_release.exit60

do_free.i48:                                      ; preds = %do_release.i44
  %tidp.i49 = getelementptr i8, ptr %250, i64 -8
  %tid.i50 = load i32, ptr %tidp.i49, align 4
  %253 = add i32 %tid.i50, -1
  %254 = icmp ult i32 %253, 63
  br i1 %254, label %lookup_desc.i52, label %skip_dtor.i51

lookup_desc.i52:                                  ; preds = %do_free.i48
  %idx.i53 = zext nneg i32 %tid.i50 to i64
  %slot.i54 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i53
  %desc.i55 = load ptr, ptr %slot.i54, align 8
  %255 = icmp eq ptr %desc.i55, null
  br i1 %255, label %skip_dtor.i51, label %read_dtor.i56

read_dtor.i56:                                    ; preds = %lookup_desc.i52
  %dtorp.i57 = getelementptr inbounds nuw i8, ptr %desc.i55, i64 16
  %dtor.i58 = load ptr, ptr %dtorp.i57, align 8
  %256 = icmp eq ptr %dtor.i58, null
  br i1 %256, label %skip_dtor.i51, label %call_dtor.i59

call_dtor.i59:                                    ; preds = %read_dtor.i56
  tail call void %dtor.i58(ptr nonnull %250)
  br label %skip_dtor.i51

skip_dtor.i51:                                    ; preds = %call_dtor.i59, %read_dtor.i56, %lookup_desc.i52, %do_free.i48
  tail call void @free(ptr %hdr.i45)
  br label %bucle_arc_release.exit60

bucle_arc_release.exit60:                         ; preds = %bucle_arc_release.exit43, %do_release.i44, %skip_dtor.i51
  ret i64 0
}

; Function Attrs: uwtable
define noundef nonnull ptr @__bucle.src.11.scale_plain(ptr noundef nonnull align 8 dereferenceable(48) %0) local_unnamed_addr #0 {
entry:
  %1 = alloca i64, align 8
  %hdr.i = getelementptr i8, ptr %0, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 8
  %2 = add i64 %rc.i, 1
  store i64 %2, ptr %hdr.i, align 8
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %4 = load i64, ptr %3, align 8, !tbaa !24
  store i64 %4, ptr %1, align 8
  %5 = call noundef nonnull align 8 dereferenceable(48) ptr @buchar_dynarray_new_shaped(i64 1, i64 8, ptr nonnull %1)
  %6 = load ptr, ptr %5, align 8, !tbaa !22
  %7 = load ptr, ptr %0, align 8, !tbaa !22
  %8 = icmp sgt i64 %4, 0
  br i1 %8, label %iter.check, label %for.exit3

iter.check:                                       ; preds = %entry
  %9 = ptrtoint ptr %7 to i64
  %10 = ptrtoint ptr %6 to i64
  %min.iters.check = icmp ult i64 %4, 4
  %11 = sub i64 %10, %9
  %diff.check = icmp ult i64 %11, 128
  %or.cond = select i1 %min.iters.check, i1 true, i1 %diff.check
  br i1 %or.cond, label %for.body1.preheader, label %vector.main.loop.iter.check

vector.main.loop.iter.check:                      ; preds = %iter.check
  %min.iters.check19 = icmp ult i64 %4, 16
  br i1 %min.iters.check19, label %vec.epilog.ph, label %vector.ph

vector.ph:                                        ; preds = %vector.main.loop.iter.check
  %n.mod.vf = and i64 %4, 12
  %n.vec = and i64 %4, 9223372036854775792
  br label %vector.body

vector.body:                                      ; preds = %vector.body, %vector.ph
  %index = phi i64 [ 0, %vector.ph ], [ %index.next, %vector.body ]
  %12 = shl i64 %index, 3
  %13 = getelementptr inbounds i8, ptr %7, i64 %12
  %14 = getelementptr inbounds nuw i8, ptr %13, i64 32
  %15 = getelementptr inbounds nuw i8, ptr %13, i64 64
  %16 = getelementptr inbounds nuw i8, ptr %13, i64 96
  %wide.load = load <4 x i64>, ptr %13, align 4, !tbaa !26
  %wide.load20 = load <4 x i64>, ptr %14, align 4, !tbaa !26
  %wide.load21 = load <4 x i64>, ptr %15, align 4, !tbaa !26
  %wide.load22 = load <4 x i64>, ptr %16, align 4, !tbaa !26
  %17 = shl <4 x i64> %wide.load, splat (i64 1)
  %18 = shl <4 x i64> %wide.load20, splat (i64 1)
  %19 = shl <4 x i64> %wide.load21, splat (i64 1)
  %20 = shl <4 x i64> %wide.load22, splat (i64 1)
  %21 = getelementptr inbounds i8, ptr %6, i64 %12
  %22 = getelementptr inbounds nuw i8, ptr %21, i64 32
  %23 = getelementptr inbounds nuw i8, ptr %21, i64 64
  %24 = getelementptr inbounds nuw i8, ptr %21, i64 96
  store <4 x i64> %17, ptr %21, align 4, !tbaa !26
  store <4 x i64> %18, ptr %22, align 4, !tbaa !26
  store <4 x i64> %19, ptr %23, align 4, !tbaa !26
  store <4 x i64> %20, ptr %24, align 4, !tbaa !26
  %index.next = add nuw i64 %index, 16
  %25 = icmp eq i64 %index.next, %n.vec
  br i1 %25, label %middle.block, label %vector.body, !llvm.loop !43

middle.block:                                     ; preds = %vector.body
  %cmp.n = icmp eq i64 %4, %n.vec
  br i1 %cmp.n, label %for.exit3, label %vec.epilog.iter.check

vec.epilog.iter.check:                            ; preds = %middle.block
  %min.epilog.iters.check = icmp eq i64 %n.mod.vf, 0
  br i1 %min.epilog.iters.check, label %for.body1.preheader, label %vec.epilog.ph, !prof !31

vec.epilog.ph:                                    ; preds = %vector.main.loop.iter.check, %vec.epilog.iter.check
  %vec.epilog.resume.val = phi i64 [ %n.vec, %vec.epilog.iter.check ], [ 0, %vector.main.loop.iter.check ]
  %n.vec24 = and i64 %4, 9223372036854775804
  br label %vec.epilog.vector.body

vec.epilog.vector.body:                           ; preds = %vec.epilog.vector.body, %vec.epilog.ph
  %index25 = phi i64 [ %vec.epilog.resume.val, %vec.epilog.ph ], [ %index.next27, %vec.epilog.vector.body ]
  %26 = shl i64 %index25, 3
  %27 = getelementptr inbounds i8, ptr %7, i64 %26
  %wide.load26 = load <4 x i64>, ptr %27, align 4, !tbaa !26
  %28 = shl <4 x i64> %wide.load26, splat (i64 1)
  %29 = getelementptr inbounds i8, ptr %6, i64 %26
  store <4 x i64> %28, ptr %29, align 4, !tbaa !26
  %index.next27 = add nuw i64 %index25, 4
  %30 = icmp eq i64 %index.next27, %n.vec24
  br i1 %30, label %vec.epilog.middle.block, label %vec.epilog.vector.body, !llvm.loop !44

vec.epilog.middle.block:                          ; preds = %vec.epilog.vector.body
  %cmp.n28 = icmp eq i64 %4, %n.vec24
  br i1 %cmp.n28, label %for.exit3, label %for.body1.preheader

for.body1.preheader:                              ; preds = %iter.check, %vec.epilog.iter.check, %vec.epilog.middle.block
  %.016.ph = phi i64 [ 0, %iter.check ], [ %n.vec, %vec.epilog.iter.check ], [ %n.vec24, %vec.epilog.middle.block ]
  %31 = sub nsw i64 %4, %.016.ph
  %xtraiter = and i64 %31, 7
  %lcmp.mod.not = icmp eq i64 %xtraiter, 0
  br i1 %lcmp.mod.not, label %for.body1.prol.loopexit, label %for.body1.prol

for.body1.prol:                                   ; preds = %for.body1.preheader, %for.body1.prol
  %.016.prol = phi i64 [ %37, %for.body1.prol ], [ %.016.ph, %for.body1.preheader ]
  %prol.iter = phi i64 [ %prol.iter.next, %for.body1.prol ], [ 0, %for.body1.preheader ]
  %32 = shl i64 %.016.prol, 3
  %33 = getelementptr inbounds i8, ptr %7, i64 %32
  %34 = load i64, ptr %33, align 4, !tbaa !26
  %35 = shl i64 %34, 1
  %36 = getelementptr inbounds i8, ptr %6, i64 %32
  store i64 %35, ptr %36, align 4, !tbaa !26
  %37 = add nuw nsw i64 %.016.prol, 1
  %prol.iter.next = add i64 %prol.iter, 1
  %prol.iter.cmp.not = icmp eq i64 %prol.iter.next, %xtraiter
  br i1 %prol.iter.cmp.not, label %for.body1.prol.loopexit, label %for.body1.prol, !llvm.loop !45

for.body1.prol.loopexit:                          ; preds = %for.body1.prol, %for.body1.preheader
  %.016.unr = phi i64 [ %.016.ph, %for.body1.preheader ], [ %37, %for.body1.prol ]
  %38 = sub nsw i64 %.016.ph, %4
  %39 = icmp ugt i64 %38, -8
  br i1 %39, label %for.exit3, label %for.body1

for.body1:                                        ; preds = %for.body1.prol.loopexit, %for.body1
  %.016 = phi i64 [ %87, %for.body1 ], [ %.016.unr, %for.body1.prol.loopexit ]
  %40 = shl i64 %.016, 3
  %41 = getelementptr inbounds i8, ptr %7, i64 %40
  %42 = load i64, ptr %41, align 4, !tbaa !26
  %43 = shl i64 %42, 1
  %44 = getelementptr inbounds i8, ptr %6, i64 %40
  store i64 %43, ptr %44, align 4, !tbaa !26
  %45 = shl i64 %.016, 3
  %46 = add i64 %45, 8
  %47 = getelementptr inbounds i8, ptr %7, i64 %46
  %48 = load i64, ptr %47, align 4, !tbaa !26
  %49 = shl i64 %48, 1
  %50 = getelementptr inbounds i8, ptr %6, i64 %46
  store i64 %49, ptr %50, align 4, !tbaa !26
  %51 = shl i64 %.016, 3
  %52 = add i64 %51, 16
  %53 = getelementptr inbounds i8, ptr %7, i64 %52
  %54 = load i64, ptr %53, align 4, !tbaa !26
  %55 = shl i64 %54, 1
  %56 = getelementptr inbounds i8, ptr %6, i64 %52
  store i64 %55, ptr %56, align 4, !tbaa !26
  %57 = shl i64 %.016, 3
  %58 = add i64 %57, 24
  %59 = getelementptr inbounds i8, ptr %7, i64 %58
  %60 = load i64, ptr %59, align 4, !tbaa !26
  %61 = shl i64 %60, 1
  %62 = getelementptr inbounds i8, ptr %6, i64 %58
  store i64 %61, ptr %62, align 4, !tbaa !26
  %63 = shl i64 %.016, 3
  %64 = add i64 %63, 32
  %65 = getelementptr inbounds i8, ptr %7, i64 %64
  %66 = load i64, ptr %65, align 4, !tbaa !26
  %67 = shl i64 %66, 1
  %68 = getelementptr inbounds i8, ptr %6, i64 %64
  store i64 %67, ptr %68, align 4, !tbaa !26
  %69 = shl i64 %.016, 3
  %70 = add i64 %69, 40
  %71 = getelementptr inbounds i8, ptr %7, i64 %70
  %72 = load i64, ptr %71, align 4, !tbaa !26
  %73 = shl i64 %72, 1
  %74 = getelementptr inbounds i8, ptr %6, i64 %70
  store i64 %73, ptr %74, align 4, !tbaa !26
  %75 = shl i64 %.016, 3
  %76 = add i64 %75, 48
  %77 = getelementptr inbounds i8, ptr %7, i64 %76
  %78 = load i64, ptr %77, align 4, !tbaa !26
  %79 = shl i64 %78, 1
  %80 = getelementptr inbounds i8, ptr %6, i64 %76
  store i64 %79, ptr %80, align 4, !tbaa !26
  %81 = shl i64 %.016, 3
  %82 = add i64 %81, 56
  %83 = getelementptr inbounds i8, ptr %7, i64 %82
  %84 = load i64, ptr %83, align 4, !tbaa !26
  %85 = shl i64 %84, 1
  %86 = getelementptr inbounds i8, ptr %6, i64 %82
  store i64 %85, ptr %86, align 4, !tbaa !26
  %87 = add nuw nsw i64 %.016, 8
  %exitcond.not.7 = icmp eq i64 %87, %4
  br i1 %exitcond.not.7, label %for.exit3, label %for.body1, !llvm.loop !46

for.exit3:                                        ; preds = %for.body1.prol.loopexit, %for.body1, %middle.block, %vec.epilog.middle.block, %entry
  %rc.i18 = load i64, ptr %hdr.i, align 8
  %rc1.i = add i64 %rc.i18, -1
  store i64 %rc1.i, ptr %hdr.i, align 8
  %88 = icmp eq i64 %rc1.i, 0
  br i1 %88, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %for.exit3
  %tidp.i = getelementptr i8, ptr %0, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 8
  %89 = add i32 %tid.i, -1
  %90 = icmp ult i32 %89, 63
  br i1 %90, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %91 = icmp eq ptr %desc.i, null
  br i1 %91, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %92 = icmp eq ptr %dtor.i, null
  br i1 %92, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %0)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @free(ptr %hdr.i)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %for.exit3, %skip_dtor.i
  ret ptr %5
}

; Function Attrs: uwtable
define noundef nonnull ptr @__bucle.src.5.scale(ptr noundef nonnull align 8 dereferenceable(48) %0, ptr readnone captures(none) %1) local_unnamed_addr #0 {
entry:
  %2 = alloca i64, align 8
  %hdr.i = getelementptr i8, ptr %0, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 8
  %3 = add i64 %rc.i, 1
  store i64 %3, ptr %hdr.i, align 8
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %5 = load i64, ptr %4, align 8, !tbaa !24
  store i64 %5, ptr %2, align 8
  %6 = call noundef nonnull align 8 dereferenceable(48) ptr @buchar_dynarray_new_shaped(i64 1, i64 8, ptr nonnull %2)
  %7 = load ptr, ptr %6, align 8, !tbaa !22
  %8 = load ptr, ptr %0, align 8, !tbaa !22
  %9 = icmp sgt i64 %5, 0
  br i1 %9, label %iter.check, label %for.exit7

iter.check:                                       ; preds = %entry
  %10 = ptrtoint ptr %8 to i64
  %11 = ptrtoint ptr %7 to i64
  %min.iters.check = icmp ult i64 %5, 4
  %12 = sub i64 %11, %10
  %diff.check = icmp ult i64 %12, 128
  %or.cond = select i1 %min.iters.check, i1 true, i1 %diff.check
  br i1 %or.cond, label %for.body5.preheader, label %vector.main.loop.iter.check

vector.main.loop.iter.check:                      ; preds = %iter.check
  %min.iters.check23 = icmp ult i64 %5, 16
  br i1 %min.iters.check23, label %vec.epilog.ph, label %vector.ph

vector.ph:                                        ; preds = %vector.main.loop.iter.check
  %n.mod.vf = and i64 %5, 12
  %n.vec = and i64 %5, 9223372036854775792
  br label %vector.body

vector.body:                                      ; preds = %vector.body, %vector.ph
  %index = phi i64 [ 0, %vector.ph ], [ %index.next, %vector.body ]
  %13 = shl i64 %index, 3
  %14 = getelementptr inbounds i8, ptr %8, i64 %13
  %15 = getelementptr inbounds nuw i8, ptr %14, i64 32
  %16 = getelementptr inbounds nuw i8, ptr %14, i64 64
  %17 = getelementptr inbounds nuw i8, ptr %14, i64 96
  %wide.load = load <4 x i64>, ptr %14, align 4, !tbaa !26
  %wide.load24 = load <4 x i64>, ptr %15, align 4, !tbaa !26
  %wide.load25 = load <4 x i64>, ptr %16, align 4, !tbaa !26
  %wide.load26 = load <4 x i64>, ptr %17, align 4, !tbaa !26
  %18 = shl <4 x i64> %wide.load, splat (i64 1)
  %19 = shl <4 x i64> %wide.load24, splat (i64 1)
  %20 = shl <4 x i64> %wide.load25, splat (i64 1)
  %21 = shl <4 x i64> %wide.load26, splat (i64 1)
  %22 = getelementptr inbounds i8, ptr %7, i64 %13
  %23 = getelementptr inbounds nuw i8, ptr %22, i64 32
  %24 = getelementptr inbounds nuw i8, ptr %22, i64 64
  %25 = getelementptr inbounds nuw i8, ptr %22, i64 96
  store <4 x i64> %18, ptr %22, align 4, !tbaa !26
  store <4 x i64> %19, ptr %23, align 4, !tbaa !26
  store <4 x i64> %20, ptr %24, align 4, !tbaa !26
  store <4 x i64> %21, ptr %25, align 4, !tbaa !26
  %index.next = add nuw i64 %index, 16
  %26 = icmp eq i64 %index.next, %n.vec
  br i1 %26, label %middle.block, label %vector.body, !llvm.loop !47

middle.block:                                     ; preds = %vector.body
  %cmp.n = icmp eq i64 %5, %n.vec
  br i1 %cmp.n, label %for.exit7, label %vec.epilog.iter.check

vec.epilog.iter.check:                            ; preds = %middle.block
  %min.epilog.iters.check = icmp eq i64 %n.mod.vf, 0
  br i1 %min.epilog.iters.check, label %for.body5.preheader, label %vec.epilog.ph, !prof !31

vec.epilog.ph:                                    ; preds = %vector.main.loop.iter.check, %vec.epilog.iter.check
  %vec.epilog.resume.val = phi i64 [ %n.vec, %vec.epilog.iter.check ], [ 0, %vector.main.loop.iter.check ]
  %n.vec28 = and i64 %5, 9223372036854775804
  br label %vec.epilog.vector.body

vec.epilog.vector.body:                           ; preds = %vec.epilog.vector.body, %vec.epilog.ph
  %index29 = phi i64 [ %vec.epilog.resume.val, %vec.epilog.ph ], [ %index.next31, %vec.epilog.vector.body ]
  %27 = shl i64 %index29, 3
  %28 = getelementptr inbounds i8, ptr %8, i64 %27
  %wide.load30 = load <4 x i64>, ptr %28, align 4, !tbaa !26
  %29 = shl <4 x i64> %wide.load30, splat (i64 1)
  %30 = getelementptr inbounds i8, ptr %7, i64 %27
  store <4 x i64> %29, ptr %30, align 4, !tbaa !26
  %index.next31 = add nuw i64 %index29, 4
  %31 = icmp eq i64 %index.next31, %n.vec28
  br i1 %31, label %vec.epilog.middle.block, label %vec.epilog.vector.body, !llvm.loop !48

vec.epilog.middle.block:                          ; preds = %vec.epilog.vector.body
  %cmp.n32 = icmp eq i64 %5, %n.vec28
  br i1 %cmp.n32, label %for.exit7, label %for.body5.preheader

for.body5.preheader:                              ; preds = %iter.check, %vec.epilog.iter.check, %vec.epilog.middle.block
  %.020.ph = phi i64 [ 0, %iter.check ], [ %n.vec, %vec.epilog.iter.check ], [ %n.vec28, %vec.epilog.middle.block ]
  %32 = sub nsw i64 %5, %.020.ph
  %xtraiter = and i64 %32, 7
  %lcmp.mod.not = icmp eq i64 %xtraiter, 0
  br i1 %lcmp.mod.not, label %for.body5.prol.loopexit, label %for.body5.prol

for.body5.prol:                                   ; preds = %for.body5.preheader, %for.body5.prol
  %.020.prol = phi i64 [ %38, %for.body5.prol ], [ %.020.ph, %for.body5.preheader ]
  %prol.iter = phi i64 [ %prol.iter.next, %for.body5.prol ], [ 0, %for.body5.preheader ]
  %33 = shl i64 %.020.prol, 3
  %34 = getelementptr inbounds i8, ptr %8, i64 %33
  %35 = load i64, ptr %34, align 4, !tbaa !26
  %36 = shl i64 %35, 1
  %37 = getelementptr inbounds i8, ptr %7, i64 %33
  store i64 %36, ptr %37, align 4, !tbaa !26
  %38 = add nuw nsw i64 %.020.prol, 1
  %prol.iter.next = add i64 %prol.iter, 1
  %prol.iter.cmp.not = icmp eq i64 %prol.iter.next, %xtraiter
  br i1 %prol.iter.cmp.not, label %for.body5.prol.loopexit, label %for.body5.prol, !llvm.loop !49

for.body5.prol.loopexit:                          ; preds = %for.body5.prol, %for.body5.preheader
  %.020.unr = phi i64 [ %.020.ph, %for.body5.preheader ], [ %38, %for.body5.prol ]
  %39 = sub nsw i64 %.020.ph, %5
  %40 = icmp ugt i64 %39, -8
  br i1 %40, label %for.exit7, label %for.body5

for.body5:                                        ; preds = %for.body5.prol.loopexit, %for.body5
  %.020 = phi i64 [ %88, %for.body5 ], [ %.020.unr, %for.body5.prol.loopexit ]
  %41 = shl i64 %.020, 3
  %42 = getelementptr inbounds i8, ptr %8, i64 %41
  %43 = load i64, ptr %42, align 4, !tbaa !26
  %44 = shl i64 %43, 1
  %45 = getelementptr inbounds i8, ptr %7, i64 %41
  store i64 %44, ptr %45, align 4, !tbaa !26
  %46 = shl i64 %.020, 3
  %47 = add i64 %46, 8
  %48 = getelementptr inbounds i8, ptr %8, i64 %47
  %49 = load i64, ptr %48, align 4, !tbaa !26
  %50 = shl i64 %49, 1
  %51 = getelementptr inbounds i8, ptr %7, i64 %47
  store i64 %50, ptr %51, align 4, !tbaa !26
  %52 = shl i64 %.020, 3
  %53 = add i64 %52, 16
  %54 = getelementptr inbounds i8, ptr %8, i64 %53
  %55 = load i64, ptr %54, align 4, !tbaa !26
  %56 = shl i64 %55, 1
  %57 = getelementptr inbounds i8, ptr %7, i64 %53
  store i64 %56, ptr %57, align 4, !tbaa !26
  %58 = shl i64 %.020, 3
  %59 = add i64 %58, 24
  %60 = getelementptr inbounds i8, ptr %8, i64 %59
  %61 = load i64, ptr %60, align 4, !tbaa !26
  %62 = shl i64 %61, 1
  %63 = getelementptr inbounds i8, ptr %7, i64 %59
  store i64 %62, ptr %63, align 4, !tbaa !26
  %64 = shl i64 %.020, 3
  %65 = add i64 %64, 32
  %66 = getelementptr inbounds i8, ptr %8, i64 %65
  %67 = load i64, ptr %66, align 4, !tbaa !26
  %68 = shl i64 %67, 1
  %69 = getelementptr inbounds i8, ptr %7, i64 %65
  store i64 %68, ptr %69, align 4, !tbaa !26
  %70 = shl i64 %.020, 3
  %71 = add i64 %70, 40
  %72 = getelementptr inbounds i8, ptr %8, i64 %71
  %73 = load i64, ptr %72, align 4, !tbaa !26
  %74 = shl i64 %73, 1
  %75 = getelementptr inbounds i8, ptr %7, i64 %71
  store i64 %74, ptr %75, align 4, !tbaa !26
  %76 = shl i64 %.020, 3
  %77 = add i64 %76, 48
  %78 = getelementptr inbounds i8, ptr %8, i64 %77
  %79 = load i64, ptr %78, align 4, !tbaa !26
  %80 = shl i64 %79, 1
  %81 = getelementptr inbounds i8, ptr %7, i64 %77
  store i64 %80, ptr %81, align 4, !tbaa !26
  %82 = shl i64 %.020, 3
  %83 = add i64 %82, 56
  %84 = getelementptr inbounds i8, ptr %8, i64 %83
  %85 = load i64, ptr %84, align 4, !tbaa !26
  %86 = shl i64 %85, 1
  %87 = getelementptr inbounds i8, ptr %7, i64 %83
  store i64 %86, ptr %87, align 4, !tbaa !26
  %88 = add nuw nsw i64 %.020, 8
  %exitcond.not.7 = icmp eq i64 %88, %5
  br i1 %exitcond.not.7, label %for.exit7, label %for.body5, !llvm.loop !50

for.exit7:                                        ; preds = %for.body5.prol.loopexit, %for.body5, %middle.block, %vec.epilog.middle.block, %entry
  %rc.i22 = load i64, ptr %hdr.i, align 8
  %rc1.i = add i64 %rc.i22, -1
  store i64 %rc1.i, ptr %hdr.i, align 8
  %89 = icmp eq i64 %rc1.i, 0
  br i1 %89, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %for.exit7
  %tidp.i = getelementptr i8, ptr %0, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 8
  %90 = add i32 %tid.i, -1
  %91 = icmp ult i32 %90, 63
  br i1 %91, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %92 = icmp eq ptr %desc.i, null
  br i1 %92, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %93 = icmp eq ptr %dtor.i, null
  br i1 %93, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %0)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @free(ptr %hdr.i)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %for.exit7, %skip_dtor.i
  ret ptr %6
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
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.82, i64 noundef %0) #24
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_f64_noeol(double noundef %0) local_unnamed_addr #5 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.119, double noundef %0) #24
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
  br i1 %42, label %43, label %14, !llvm.loop !51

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
  br i1 %58, label %.loopexit, label %49, !llvm.loop !55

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
  %9 = load i64, ptr %8, align 8, !tbaa !26
  %10 = icmp sgt i64 %9, -1
  br i1 %10, label %12, label %.loopexit12

.loopexit12:                                      ; preds = %.preheader15, %.preheader
  %11 = phi i64 [ %9, %.preheader ], [ %28, %.preheader15 ]
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.40, i64 noundef %11) #24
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.40) #24
  unreachable

20:                                               ; preds = %.loopexit13
  %21 = extractvalue { i64, i1 } %17, 0
  %22 = add nuw nsw i64 %14, 1
  %23 = icmp eq i64 %22, %0
  br i1 %23, label %5, label %.preheader15, !llvm.loop !56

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
  %.not33.not.not.not = icmp eq i64 %33, %0
  br i1 %.not33.not.not.not, label %.loopexit14, label %.preheader

34:                                               ; preds = %12
  %35 = add nuw nsw i64 %7, 1
  %.not.not.not.not = icmp eq i64 %35, %0
  br i1 %.not.not.not.not, label %.loopexit14, label %.preheader, !llvm.loop !57

36:                                               ; preds = %5
  %37 = icmp slt i64 %21, 0
  br i1 %37, label %38, label %.loopexit14

38:                                               ; preds = %36
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.40, i64 noundef %21) #24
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
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.40, i64 noundef %39) #24
  unreachable

45:                                               ; preds = %.loopexit14, %41
  %46 = mul i64 %39, %1
  %47 = tail call i64 @llvm.umax.i64(i64 %46, i64 1)
  %48 = shl i64 %0, 3
  %49 = sub i64 9223372036854775736, %48
  %50 = icmp ugt i64 %47, %49
  br i1 %50, label %51, label %52

51:                                               ; preds = %45
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.40, i64 noundef %39) #24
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
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.40, i64 noundef range(i64 1, 0) %47) #24
  unreachable

63:                                               ; preds = %59
  %64 = add i64 %48, 71
  %65 = add i64 %64, %47
  %66 = icmp slt i64 %65, 0
  br i1 %66, label %67, label %68

67:                                               ; preds = %63
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.40, i64 noundef %65) #24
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.40) #24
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
  br i1 %94, label %95, label %85, !llvm.loop !59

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
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 8 %scevgep, ptr align 8 %scevgep81, i64 %100, i1 false), !tbaa !60
  %.pre = load i64, ptr %78, align 8, !tbaa !24
  %.pre82 = shl i64 %.pre, 3
  br label %.loopexit

.loopexit:                                        ; preds = %.loopexit.loopexit, %95, %dynarray_alloc.exit
  %.pre-phi = phi i64 [ %.pre82, %.loopexit.loopexit ], [ %48, %95 ], [ %48, %dynarray_alloc.exit ]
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

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #14

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @calloc(i64 noundef, i64 noundef) local_unnamed_addr #15

; Function Attrs: cold nofree noreturn nounwind uwtable
define internal fastcc void @buchar_dynarray_oob(i64 noundef %0, i64 noundef %1) unnamed_addr #16 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.12.99, ptr noundef nonnull @.str.2.42) #24
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.82, i64 noundef %0) #24
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.12.99, ptr noundef nonnull @.str.3.43) #24
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.82, i64 noundef %1) #24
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
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.12.99, ptr noundef nonnull @.str.76) #24
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.12.99, ptr noundef %0) #24
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.124)
  tail call void @exit(i32 noundef 1) #25
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #16 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.12.99, ptr noundef nonnull @.str.2.78) #24
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.12.99, ptr noundef %0) #24
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.12.99, ptr noundef nonnull @.str.3.79) #24
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.82, i64 noundef %1) #24
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.125)
  tail call void @exit(i32 noundef 1) #25
  unreachable
}

; Function Attrs: mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define internal void @buchar_string_arc_destructor(ptr noundef readonly captures(none) %0) #20 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !61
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.87) #24
  unreachable

19:                                               ; preds = %bucle_arc_alloc.exit.i
  %20 = getelementptr i8, ptr %hdr.i.i, i64 24
  store i64 %1, ptr %20, align 8, !tbaa !64
  %21 = add i64 %1, 1
  %22 = icmp slt i64 %21, 0
  br i1 %22, label %23, label %24

23:                                               ; preds = %19
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.87, i64 noundef %21) #24
  unreachable

24:                                               ; preds = %19
  %25 = tail call i64 @llvm.umax.i64(i64 %21, i64 1)
  %26 = tail call ptr @malloc(i64 noundef %25) #26
  %27 = icmp eq ptr %26, null
  br i1 %27, label %28, label %buchar_string_alloc.exit

28:                                               ; preds = %24
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.87) #24
  unreachable

buchar_string_alloc.exit:                         ; preds = %24
  %29 = getelementptr i8, ptr %hdr.i.i, i64 32
  store ptr %26, ptr %29, align 8, !tbaa !61
  store i8 0, ptr %26, align 1, !tbaa !60
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %26, ptr align 1 %0, i64 %1, i1 false)
  %30 = getelementptr inbounds i8, ptr %26, i64 %1
  store i8 0, ptr %30, align 1, !tbaa !60
  store i64 %1, ptr %payload.i.i, align 8, !tbaa !65
  ret ptr %payload.i.i
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i64 0, 2) i64 @buchar_string_eq(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #21 {
  %3 = load i64, ptr %0, align 8, !tbaa !65
  %4 = load i64, ptr %1, align 8, !tbaa !65
  %5 = icmp eq i64 %3, %4
  br i1 %5, label %6, label %14

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %8 = load ptr, ptr %7, align 8, !tbaa !61
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %10 = load ptr, ptr %9, align 8, !tbaa !61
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
  %3 = load ptr, ptr %2, align 8, !tbaa !61
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.12.99, ptr noundef %3) #24
  ret void
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i64 0, 2) i64 @buchar_variant_eq(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #21 {
  %3 = load i64, ptr %0, align 8, !tbaa !66
  %4 = load i64, ptr %1, align 8, !tbaa !66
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
  %38 = load i64, ptr %34, align 8, !tbaa !65
  %39 = load i64, ptr %37, align 8, !tbaa !65
  %40 = icmp eq i64 %38, %39
  br i1 %40, label %41, label %buchar_string_eq.exit

41:                                               ; preds = %31
  %42 = getelementptr inbounds nuw i8, ptr %34, i64 16
  %43 = load ptr, ptr %42, align 8, !tbaa !61
  %44 = getelementptr inbounds nuw i8, ptr %37, i64 16
  %45 = load ptr, ptr %44, align 8, !tbaa !61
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
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.119, double noundef %0) #24
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.120, double noundef %1) #24
  %putchar = tail call i32 @putchar(i32 105)
  ret void
}

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #22

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #22

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #23

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #23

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
attributes #23 = { nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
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
!26 = !{!27, !27, i64 0}
!27 = !{!"long long", !15, i64 0}
!28 = distinct !{!28, !29, !30}
!29 = !{!"llvm.loop.isvectorized", i32 1}
!30 = !{!"llvm.loop.unroll.runtime.disable"}
!31 = !{!"branch_weights", i32 4, i32 12}
!32 = distinct !{!32, !29, !30}
!33 = distinct !{!33, !34}
!34 = !{!"llvm.loop.unroll.disable"}
!35 = distinct !{!35, !29}
!36 = distinct !{!36, !29, !30}
!37 = distinct !{!37, !29, !30}
!38 = distinct !{!38, !34}
!39 = distinct !{!39, !29}
!40 = !{}
!41 = !{i64 48}
!42 = !{i64 8}
!43 = distinct !{!43, !29, !30}
!44 = distinct !{!44, !29, !30}
!45 = distinct !{!45, !34}
!46 = distinct !{!46, !29}
!47 = distinct !{!47, !29, !30}
!48 = distinct !{!48, !29, !30}
!49 = distinct !{!49, !34}
!50 = distinct !{!50, !29}
!51 = distinct !{!51, !52, !53, !54, !30}
!52 = !{!"llvm.loop.mustprogress"}
!53 = !{!"llvm.loop.vectorize.width", i32 1}
!54 = !{!"llvm.loop.interleave.count", i32 1}
!55 = distinct !{!55, !34, !53, !54}
!56 = distinct !{!56, !52, !53, !54, !30}
!57 = distinct !{!57, !52, !58, !53, !54, !30}
!58 = !{!"llvm.loop.peeled.count", i32 1}
!59 = distinct !{!59, !52, !29, !30}
!60 = !{!15, !15, i64 0}
!61 = !{!62, !63, i64 16}
!62 = !{!"BucleString", !27, i64 0, !27, i64 8, !63, i64 16}
!63 = !{!"p1 omnipotent char", !23, i64 0}
!64 = !{!62, !27, i64 8}
!65 = !{!62, !27, i64 0}
!66 = !{!67, !27, i64 0}
!67 = !{!"BucharVariant", !27, i64 0, !15, i64 8}
