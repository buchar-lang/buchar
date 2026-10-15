; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@__bucle.src.2.t0 = local_unnamed_addr global double 0.000000e+00
@__bucle.src.2.t1 = local_unnamed_addr global double 0.000000e+00
@__bucle.src.3.acc = local_unnamed_addr global double 0.000000e+00
@__bucle.src.2.c0 = local_unnamed_addr global i64 0
@__bucle.src.2.c1 = local_unnamed_addr global i64 0
@__bucle.src.2.ms = local_unnamed_addr global i64 0
@__bucle.src.1.i = local_unnamed_addr global i64 0
@kPascalStringTypeId = internal unnamed_addr global i32 0, align 4
@kPascalStringDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str, i64 24, ptr @pascal_string_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str = private unnamed_addr constant [7 x i8] c"string\00", align 1
@.str.3 = private unnamed_addr constant [34 x i8] c"runtime error: out of memory in '\00", align 1
@.str.2.5 = private unnamed_addr constant [17 x i8] c"runtime error: '\00", align 1
@.str.3.6 = private unnamed_addr constant [15 x i8] c"' cannot hold \00", align 1
@.str.6 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@.fmt.bool = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@.str.true = private unnamed_addr constant [5 x i8] c"true\00", align 1
@.str.false = private unnamed_addr constant [6 x i8] c"false\00", align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat
@.bucle_arc_site = private unnamed_addr constant [18 x i8] c"ARC type registry\00", align 1
@str = private unnamed_addr constant [2 x i8] c"'\00", align 1
@str.17 = private unnamed_addr constant [10 x i8] c" elements\00", align 1

; Function Attrs: nounwind uwtable
define noundef i32 @main() local_unnamed_addr #0 {
entry:
  %0 = alloca i64, align 8
  %1 = alloca i64, align 8
  %2 = alloca i64, align 8
  %3 = alloca i64, align 8
  %4 = alloca i64, align 8
  %5 = load i32, ptr @kPascalStringTypeId, align 4, !tbaa !7
  %6 = icmp eq i32 %5, 0
  br i1 %6, label %7, label %pascal_strings_init.exit

7:                                                ; preds = %entry
  %count.i.i = load i32, ptr @bucle_arc_count, align 4
  %8 = icmp ugt i32 %count.i.i, 63
  br i1 %8, label %registry_full.i.i, label %bucle_arc_register_type.exit.i

registry_full.i.i:                                ; preds = %7
  %9 = sext i32 %count.i.i to i64
  tail call void @bucle_rt_extent_error(ptr nonnull @.bucle_arc_site, i64 %9)
  unreachable

bucle_arc_register_type.exit.i:                   ; preds = %7
  %idx.i.i = zext nneg i32 %count.i.i to i64
  %slot.i.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i
  store ptr @kPascalStringDesc, ptr %slot.i.i, align 8
  %10 = add nuw nsw i32 %count.i.i, 1
  store i32 %10, ptr @bucle_arc_count, align 4
  store i32 %count.i.i, ptr @kPascalStringTypeId, align 4, !tbaa !7
  br label %pascal_strings_init.exit

pascal_strings_init.exit:                         ; preds = %entry, %bucle_arc_register_type.exit.i
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #18
  store i64 0, ptr %3, align 8, !tbaa !16
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #18
  store i64 0, ptr %4, align 8, !tbaa !16
  %11 = call i32 @QueryPerformanceCounter(ptr noundef nonnull %3) #18
  %12 = call i32 @QueryPerformanceFrequency(ptr noundef nonnull %4) #18
  %13 = load i64, ptr %4, align 8, !tbaa !16
  %14 = icmp eq i64 %13, 0
  %15 = load i64, ptr %3, align 8
  %16 = sitofp i64 %15 to double
  %17 = sitofp i64 %13 to double
  %18 = fdiv double %16, %17
  %19 = select i1 %14, double 0.000000e+00, double %18
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #18
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #18
  store double %19, ptr @__bucle.src.2.t0, align 8
  %20 = call i64 @llvm.readcyclecounter()
  store i64 %20, ptr @__bucle.src.2.c0, align 8
  br label %for.body1

for.body1:                                        ; preds = %for.body1, %pascal_strings_init.exit
  %21 = phi double [ 0.000000e+00, %pascal_strings_init.exit ], [ %60, %for.body1 ]
  %storemerge7 = phi i64 [ 1, %pascal_strings_init.exit ], [ %61, %for.body1 ]
  %22 = uitofp nneg i64 %storemerge7 to double
  %23 = fmul double %22, 5.000000e-01
  %24 = fadd double %21, %23
  %25 = add nuw nsw i64 %storemerge7, 1
  %26 = uitofp nneg i64 %25 to double
  %27 = fmul double %26, 5.000000e-01
  %28 = fadd double %24, %27
  %29 = add nuw nsw i64 %storemerge7, 2
  %30 = uitofp nneg i64 %29 to double
  %31 = fmul double %30, 5.000000e-01
  %32 = fadd double %28, %31
  %33 = add nuw nsw i64 %storemerge7, 3
  %34 = uitofp nneg i64 %33 to double
  %35 = fmul double %34, 5.000000e-01
  %36 = fadd double %32, %35
  %37 = add nuw nsw i64 %storemerge7, 4
  %38 = uitofp nneg i64 %37 to double
  %39 = fmul double %38, 5.000000e-01
  %40 = fadd double %36, %39
  %41 = add nuw nsw i64 %storemerge7, 5
  %42 = uitofp nneg i64 %41 to double
  %43 = fmul double %42, 5.000000e-01
  %44 = fadd double %40, %43
  %45 = add nuw nsw i64 %storemerge7, 6
  %46 = uitofp nneg i64 %45 to double
  %47 = fmul double %46, 5.000000e-01
  %48 = fadd double %44, %47
  %49 = add nuw nsw i64 %storemerge7, 7
  %50 = uitofp nneg i64 %49 to double
  %51 = fmul double %50, 5.000000e-01
  %52 = fadd double %48, %51
  %53 = add nuw nsw i64 %storemerge7, 8
  %54 = uitofp nneg i64 %53 to double
  %55 = fmul double %54, 5.000000e-01
  %56 = fadd double %52, %55
  %57 = add nuw nsw i64 %storemerge7, 9
  %58 = uitofp nneg i64 %57 to double
  %59 = fmul double %58, 5.000000e-01
  %60 = fadd double %56, %59
  %61 = add nuw nsw i64 %storemerge7, 10
  %exitcond.not.9 = icmp eq i64 %61, 200001
  br i1 %exitcond.not.9, label %for.exit3, label %for.body1

for.exit3:                                        ; preds = %for.body1
  store double %60, ptr @__bucle.src.3.acc, align 8
  store i64 200001, ptr @__bucle.src.1.i, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #18
  store i64 0, ptr %1, align 8, !tbaa !16
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #18
  store i64 0, ptr %2, align 8, !tbaa !16
  %62 = call i32 @QueryPerformanceCounter(ptr noundef nonnull %1) #18
  %63 = call i32 @QueryPerformanceFrequency(ptr noundef nonnull %2) #18
  %64 = load i64, ptr %2, align 8, !tbaa !16
  %65 = icmp eq i64 %64, 0
  %66 = load i64, ptr %1, align 8
  %67 = sitofp i64 %66 to double
  %68 = sitofp i64 %64 to double
  %69 = fdiv double %67, %68
  %70 = select i1 %65, double 0.000000e+00, double %69
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #18
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #18
  store double %70, ptr @__bucle.src.2.t1, align 8
  %71 = call i64 @llvm.readcyclecounter()
  store i64 %71, ptr @__bucle.src.2.c1, align 8
  %72 = load double, ptr @__bucle.src.2.t1, align 8
  %73 = load double, ptr @__bucle.src.2.t0, align 8
  %74 = fcmp oge double %72, %73
  %75 = select i1 %74, ptr @.str.true, ptr @.str.false
  %76 = call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.bool, ptr nonnull %75)
  %putchar.i = call i32 @putchar(i32 10)
  %77 = load i64, ptr @__bucle.src.2.c1, align 8
  %78 = load i64, ptr @__bucle.src.2.c0, align 8
  %79 = icmp sgt i64 %77, %78
  %80 = select i1 %79, ptr @.str.true, ptr @.str.false
  %81 = call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.bool, ptr nonnull %80)
  %putchar.i1 = call i32 @putchar(i32 10)
  call void @llvm.lifetime.start.p0(ptr nonnull %0) #18
  store i64 0, ptr %0, align 8, !tbaa !16
  call void @GetSystemTimePreciseAsFileTime(ptr noundef nonnull %0) #18
  %82 = load i64, ptr %0, align 8, !tbaa !16
  %.fr6 = freeze i64 %82
  %83 = icmp ult i64 %.fr6, 116444736000000000
  br i1 %83, label %bucle_time_unix_ms.exit.thread, label %bucle_time_unix_ms.exit

bucle_time_unix_ms.exit.thread:                   ; preds = %for.exit3
  call void @llvm.lifetime.end.p0(ptr nonnull %0) #18
  br label %87

bucle_time_unix_ms.exit:                          ; preds = %for.exit3
  %84 = add i64 %.fr6, -116444736000000000
  %85 = udiv i64 %84, 10000
  call void @llvm.lifetime.end.p0(ptr nonnull %0) #18
  %86 = icmp ugt i64 %84, 17000000000009999
  %spec.select = select i1 %86, ptr @.str.true, ptr @.str.false
  br label %87

87:                                               ; preds = %bucle_time_unix_ms.exit, %bucle_time_unix_ms.exit.thread
  %.sink = phi i64 [ 0, %bucle_time_unix_ms.exit.thread ], [ %85, %bucle_time_unix_ms.exit ]
  %88 = phi ptr [ @.str.false, %bucle_time_unix_ms.exit.thread ], [ %spec.select, %bucle_time_unix_ms.exit ]
  store i64 %.sink, ptr @__bucle.src.2.ms, align 8
  %89 = call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.bool, ptr nonnull %88)
  %putchar.i2 = call i32 @putchar(i32 10)
  %90 = load i64, ptr @__bucle.src.2.ms, align 8
  %91 = icmp slt i64 %90, 2524608000000
  %92 = select i1 %91, ptr @.str.true, ptr @.str.false
  %93 = call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.bool, ptr nonnull %92)
  %putchar.i3 = call i32 @putchar(i32 10)
  %94 = load double, ptr @__bucle.src.3.acc, align 8
  %95 = fcmp ogt double %94, 0.000000e+00
  %96 = select i1 %95, ptr @.str.true, ptr @.str.false
  %97 = call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.bool, ptr nonnull %96)
  %putchar.i4 = call i32 @putchar(i32 10)
  ret i32 0
}

; Function Attrs: nofree nounwind uwtable
define void @write_bool(i1 %0) local_unnamed_addr #1 {
entry:
  %1 = select i1 %0, ptr @.str.true, ptr @.str.false
  %2 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.bool, ptr nonnull %1)
  ret void
}

; Function Attrs: nofree nounwind uwtable
define void @write_newline() local_unnamed_addr #1 {
entry:
  %putchar = tail call i32 @putchar(i32 10)
  ret void
}

; Function Attrs: mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define internal void @pascal_string_arc_destructor(ptr noundef readonly captures(none) %0) #2 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !18
  tail call void @free(ptr noundef %3)
  ret void
}

; Function Attrs: mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local void @free(ptr allocptr noundef captures(none)) local_unnamed_addr #3

; Function Attrs: nofree nounwind uwtable
define dso_local void @pascal_strings_init() local_unnamed_addr #4 {
  %1 = load i32, ptr @kPascalStringTypeId, align 4, !tbaa !7
  %2 = icmp eq i32 %1, 0
  br i1 %2, label %3, label %7

3:                                                ; preds = %0
  %count.i = load i32, ptr @bucle_arc_count, align 4
  %4 = icmp ugt i32 %count.i, 63
  br i1 %4, label %registry_full.i, label %bucle_arc_register_type.exit

registry_full.i:                                  ; preds = %3
  %5 = sext i32 %count.i to i64
  tail call void @bucle_rt_extent_error(ptr nonnull @.bucle_arc_site, i64 %5)
  unreachable

bucle_arc_register_type.exit:                     ; preds = %3
  %idx.i = zext nneg i32 %count.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  store ptr @kPascalStringDesc, ptr %slot.i, align 8
  %6 = add nuw nsw i32 %count.i, 1
  store i32 %6, ptr @bucle_arc_count, align 4
  store i32 %count.i, ptr @kPascalStringTypeId, align 4, !tbaa !7
  br label %7

7:                                                ; preds = %0, %bucle_arc_register_type.exit
  ret void
}

; Function Attrs: nofree nounwind uwtable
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

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias noundef ptr @bucle_arc_alloc(i32 noundef %0) local_unnamed_addr #5 {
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

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #6

; Function Attrs: uwtable
define dso_local void @bucle_arc_release(ptr noundef %0) local_unnamed_addr #7 {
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
define dso_local noundef ptr @bucle_arc_retain(ptr noundef returned captures(address_is_null, ret: address, provenance) %0) local_unnamed_addr #8 {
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
declare dso_local noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #9

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #10 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef nonnull @.str.3) #18
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef %0) #18
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #19
  unreachable
}

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #11

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #10 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef nonnull @.str.2.5) #18
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef %0) #18
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef nonnull @.str.3.6) #18
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6, i64 noundef %1) #18
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.17)
  tail call void @exit(i32 noundef 1) #19
  unreachable
}

; Function Attrs: nounwind uwtable
define dso_local double @bucle_time_monotonic_seconds() local_unnamed_addr #12 {
  %1 = alloca i64, align 8
  %2 = alloca i64, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #18
  store i64 0, ptr %1, align 8, !tbaa !16
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #18
  store i64 0, ptr %2, align 8, !tbaa !16
  %3 = call i32 @QueryPerformanceCounter(ptr noundef nonnull %1) #18
  %4 = call i32 @QueryPerformanceFrequency(ptr noundef nonnull %2) #18
  %5 = load i64, ptr %2, align 8, !tbaa !16
  %6 = icmp eq i64 %5, 0
  %7 = load i64, ptr %1, align 8
  %8 = sitofp i64 %7 to double
  %9 = sitofp i64 %5 to double
  %10 = fdiv double %8, %9
  %11 = select i1 %6, double 0.000000e+00, double %10
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #18
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #18
  ret double %11
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #13

declare dso_local i32 @QueryPerformanceCounter(ptr noundef) local_unnamed_addr #14

declare dso_local i32 @QueryPerformanceFrequency(ptr noundef) local_unnamed_addr #14

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #13

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn uwtable
define dso_local i64 @bucle_time_cycles() local_unnamed_addr #15 {
  %1 = tail call i64 @llvm.readcyclecounter()
  ret i64 %1
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare i64 @llvm.readcyclecounter() #16

; Function Attrs: nounwind uwtable
define dso_local range(i64 0, 1833029933770956) i64 @bucle_time_unix_ms() local_unnamed_addr #12 {
  %1 = alloca i64, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #18
  store i64 0, ptr %1, align 8, !tbaa !16
  call void @GetSystemTimePreciseAsFileTime(ptr noundef nonnull %1) #18
  %2 = load i64, ptr %1, align 8, !tbaa !16
  %3 = icmp ult i64 %2, 116444736000000000
  br i1 %3, label %7, label %4

4:                                                ; preds = %0
  %5 = add i64 %2, -116444736000000000
  %6 = udiv i64 %5, 10000
  br label %7

7:                                                ; preds = %0, %4
  %8 = phi i64 [ %6, %4 ], [ 0, %0 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #18
  ret i64 %8
}

declare dso_local void @GetSystemTimePreciseAsFileTime(ptr noundef) local_unnamed_addr #14

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #17

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #17

attributes #0 = { nounwind uwtable }
attributes #1 = { nofree nounwind uwtable }
attributes #2 = { mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #3 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #4 = { nofree nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #5 = { mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem0: none, target_mem1: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #6 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #7 = { uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #8 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #9 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #10 = { cold nofree noreturn nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #11 = { nofree noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #12 = { nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #13 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #14 = { "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #15 = { mustprogress nofree norecurse nosync nounwind willreturn uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #16 = { mustprogress nocallback nofree nosync nounwind willreturn }
attributes #17 = { nofree nounwind }
attributes #18 = { nounwind }
attributes #19 = { cold noreturn nounwind }

!llvm.dbg.cu = !{!0, !2, !4}
!llvm.ident = !{!6}
!llvm.errno.tbaa = !{!7}
!llvm.module.flags = !{!11, !12, !13, !14, !15}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "languages/pascalli/runtime\\pascalli_string_rt.c", directory: ".")
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "src/compiler/backend/runtime/fragments\\bucle_oom_rt.c", directory: ".")
!4 = distinct !DICompileUnit(language: DW_LANG_C11, file: !5, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!5 = !DIFile(filename: "src/compiler/backend/runtime/fragments\\bucle_time_rt.c", directory: ".")
!6 = !{!"clang version 22.1.8"}
!7 = !{!8, !8, i64 0}
!8 = !{!"int", !9, i64 0}
!9 = !{!"omnipotent char", !10, i64 0}
!10 = !{!"Simple C/C++ TBAA"}
!11 = !{i32 2, !"Debug Info Version", i32 3}
!12 = !{i32 1, !"wchar_size", i32 2}
!13 = !{i32 8, !"PIC Level", i32 2}
!14 = !{i32 7, !"uwtable", i32 2}
!15 = !{i32 1, !"MaxTLSAlign", i32 65536}
!16 = !{!17, !17, i64 0}
!17 = !{!"long long", !9, i64 0}
!18 = !{!19, !20, i64 16}
!19 = !{!"BucleString", !17, i64 0, !17, i64 8, !20, i64 16}
!20 = !{!"p1 omnipotent char", !21, i64 0}
!21 = !{!"any pointer", !9, i64 0}
