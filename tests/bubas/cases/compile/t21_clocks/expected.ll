; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@.str.3 = private unnamed_addr constant [3 x i8] c"%g\00", align 1
@.str.16 = private unnamed_addr constant [34 x i8] c"runtime error: out of memory in '\00", align 1
@.str.2.18 = private unnamed_addr constant [17 x i8] c"runtime error: '\00", align 1
@.str.3.19 = private unnamed_addr constant [15 x i8] c"' cannot hold \00", align 1
@.str.5.21 = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@.str.6.22 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat
@.bucle_arc_site = private unnamed_addr constant [18 x i8] c"ARC type registry\00", align 1
@str = private unnamed_addr constant [2 x i8] c"'\00", align 1
@str.33 = private unnamed_addr constant [10 x i8] c" elements\00", align 1

; Function Attrs: nounwind uwtable
define noundef i32 @main() local_unnamed_addr #0 {
entry:
  %0 = alloca i64, align 8
  %1 = alloca i64, align 8
  %2 = alloca i64, align 8
  %3 = alloca i64, align 8
  %4 = alloca i64, align 8
  tail call void @srand(i32 noundef 42) #14
  br label %sm_dispatch

sm_dispatch:                                      ; preds = %sm_dispatch.backedge, %entry
  %5 = phi i1 [ true, %entry ], [ false, %sm_dispatch.backedge ]
  %6 = phi i1 [ false, %entry ], [ %5, %sm_dispatch.backedge ]
  %7 = phi i1 [ false, %entry ], [ %.be85, %sm_dispatch.backedge ]
  %8 = phi i1 [ false, %entry ], [ %.be86, %sm_dispatch.backedge ]
  %9 = phi i1 [ false, %entry ], [ %.be87, %sm_dispatch.backedge ]
  %10 = phi i1 [ false, %entry ], [ %.be88, %sm_dispatch.backedge ]
  %11 = phi i1 [ false, %entry ], [ %.be89, %sm_dispatch.backedge ]
  %12 = phi i1 [ false, %entry ], [ %.be90, %sm_dispatch.backedge ]
  %13 = phi i1 [ false, %entry ], [ %.be91, %sm_dispatch.backedge ]
  %14 = phi i1 [ false, %entry ], [ %.be92, %sm_dispatch.backedge ]
  %15 = phi i1 [ false, %entry ], [ %.be93, %sm_dispatch.backedge ]
  %16 = phi i1 [ false, %entry ], [ %.be94, %sm_dispatch.backedge ]
  %17 = phi i1 [ false, %entry ], [ %.be95, %sm_dispatch.backedge ]
  %18 = phi i1 [ false, %entry ], [ %.be96, %sm_dispatch.backedge ]
  %19 = phi i1 [ false, %entry ], [ %.be97, %sm_dispatch.backedge ]
  %.062 = phi double [ undef, %entry ], [ %.062.be, %sm_dispatch.backedge ]
  %.061 = phi double [ undef, %entry ], [ %.061.be, %sm_dispatch.backedge ]
  %.060 = phi double [ undef, %entry ], [ %.060.be, %sm_dispatch.backedge ]
  %.059 = phi double [ undef, %entry ], [ %.059.be, %sm_dispatch.backedge ]
  %.058 = phi double [ undef, %entry ], [ %.058.be, %sm_dispatch.backedge ]
  %.057 = phi double [ undef, %entry ], [ %.057.be, %sm_dispatch.backedge ]
  %.053 = phi double [ undef, %entry ], [ %.053.be, %sm_dispatch.backedge ]
  br i1 %5, label %sm_line10, label %sm_check20

sm_check20:                                       ; preds = %sm_dispatch
  br i1 %6, label %sm_line20, label %sm_check30

sm_check30:                                       ; preds = %sm_check20
  br i1 %7, label %sm_dispatch.backedge, label %sm_check40

sm_check40:                                       ; preds = %sm_check30
  br i1 %8, label %sm_dispatch.backedge, label %sm_check50

sm_check50:                                       ; preds = %sm_check40
  br i1 %9, label %sm_line50, label %sm_check60

sm_check60:                                       ; preds = %sm_check50
  br i1 %10, label %sm_line60, label %sm_check70

sm_check70:                                       ; preds = %sm_check60
  br i1 %11, label %sm_line70, label %sm_check80

sm_check80:                                       ; preds = %sm_check70
  br i1 %12, label %sm_line80, label %sm_check90

sm_check90:                                       ; preds = %sm_check80
  br i1 %13, label %sm_line90, label %sm_check100

sm_check100:                                      ; preds = %sm_check90
  br i1 %14, label %sm_line100, label %sm_check110

sm_check110:                                      ; preds = %sm_check100
  br i1 %15, label %sm_line110, label %sm_check120

sm_check120:                                      ; preds = %sm_check110
  br i1 %16, label %sm_line120, label %sm_check130

sm_check130:                                      ; preds = %sm_check120
  br i1 %17, label %sm_line130, label %sm_check140

sm_check140:                                      ; preds = %sm_check130
  br i1 %18, label %sm_line140, label %sm_check150

sm_check150:                                      ; preds = %sm_check140
  br i1 %19, label %sm_line150, label %common.ret

common.ret:                                       ; preds = %sm_check150
  ret i32 0

sm_line10:                                        ; preds = %sm_dispatch
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #14
  store i64 0, ptr %3, align 8, !tbaa !18
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #14
  store i64 0, ptr %4, align 8, !tbaa !18
  %20 = call i32 @QueryPerformanceCounter(ptr noundef nonnull %3) #14
  %21 = call i32 @QueryPerformanceFrequency(ptr noundef nonnull %4) #14
  %22 = load i64, ptr %4, align 8, !tbaa !18
  %23 = icmp eq i64 %22, 0
  %24 = load i64, ptr %3, align 8
  %25 = sitofp i64 %24 to double
  %26 = sitofp i64 %22 to double
  %27 = fdiv double %25, %26
  %28 = select i1 %23, double 0.000000e+00, double %27
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #14
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #14
  br label %sm_dispatch.backedge

sm_dispatch.backedge:                             ; preds = %sm_line10, %sm_line20, %sm_line50, %sm_line70, %sm_line80, %bucle_time_unix_ms.exit, %sm_line90, %sm_line100, %sm_line110, %sm_line130, %sm_line140, %sm_line150, %sm_check30, %sm_check40, %sm_line60
  %.be85 = phi i1 [ false, %sm_line10 ], [ true, %sm_line20 ], [ false, %sm_line50 ], [ false, %sm_line70 ], [ false, %sm_line80 ], [ false, %bucle_time_unix_ms.exit ], [ false, %sm_line90 ], [ false, %sm_line100 ], [ false, %sm_line110 ], [ false, %sm_line130 ], [ false, %sm_line140 ], [ false, %sm_line150 ], [ false, %sm_check30 ], [ false, %sm_check40 ], [ false, %sm_line60 ]
  %.be86 = phi i1 [ false, %sm_line10 ], [ false, %sm_line20 ], [ false, %sm_line50 ], [ false, %sm_line70 ], [ false, %sm_line80 ], [ false, %bucle_time_unix_ms.exit ], [ false, %sm_line90 ], [ false, %sm_line100 ], [ false, %sm_line110 ], [ false, %sm_line130 ], [ false, %sm_line140 ], [ false, %sm_line150 ], [ true, %sm_check30 ], [ false, %sm_check40 ], [ false, %sm_line60 ]
  %.be87 = phi i1 [ false, %sm_line10 ], [ false, %sm_line20 ], [ false, %sm_line50 ], [ false, %sm_line70 ], [ false, %sm_line80 ], [ false, %bucle_time_unix_ms.exit ], [ false, %sm_line90 ], [ false, %sm_line100 ], [ false, %sm_line110 ], [ false, %sm_line130 ], [ false, %sm_line140 ], [ false, %sm_line150 ], [ false, %sm_check30 ], [ true, %sm_check40 ], [ %not., %sm_line60 ]
  %.be88 = phi i1 [ false, %sm_line10 ], [ false, %sm_line20 ], [ true, %sm_line50 ], [ false, %sm_line70 ], [ false, %sm_line80 ], [ false, %bucle_time_unix_ms.exit ], [ false, %sm_line90 ], [ false, %sm_line100 ], [ false, %sm_line110 ], [ false, %sm_line130 ], [ false, %sm_line140 ], [ false, %sm_line150 ], [ false, %sm_check30 ], [ false, %sm_check40 ], [ false, %sm_line60 ]
  %.be89 = phi i1 [ false, %sm_line10 ], [ false, %sm_line20 ], [ false, %sm_line50 ], [ false, %sm_line70 ], [ false, %sm_line80 ], [ false, %bucle_time_unix_ms.exit ], [ false, %sm_line90 ], [ false, %sm_line100 ], [ false, %sm_line110 ], [ false, %sm_line130 ], [ false, %sm_line140 ], [ false, %sm_line150 ], [ false, %sm_check30 ], [ false, %sm_check40 ], [ %34, %sm_line60 ]
  %.be90 = phi i1 [ false, %sm_line10 ], [ false, %sm_line20 ], [ false, %sm_line50 ], [ true, %sm_line70 ], [ false, %sm_line80 ], [ false, %bucle_time_unix_ms.exit ], [ false, %sm_line90 ], [ false, %sm_line100 ], [ false, %sm_line110 ], [ false, %sm_line130 ], [ false, %sm_line140 ], [ false, %sm_line150 ], [ false, %sm_check30 ], [ false, %sm_check40 ], [ false, %sm_line60 ]
  %.be91 = phi i1 [ false, %sm_line10 ], [ false, %sm_line20 ], [ false, %sm_line50 ], [ false, %sm_line70 ], [ true, %sm_line80 ], [ false, %bucle_time_unix_ms.exit ], [ false, %sm_line90 ], [ false, %sm_line100 ], [ false, %sm_line110 ], [ false, %sm_line130 ], [ false, %sm_line140 ], [ false, %sm_line150 ], [ false, %sm_check30 ], [ false, %sm_check40 ], [ false, %sm_line60 ]
  %.be92 = phi i1 [ false, %sm_line10 ], [ false, %sm_line20 ], [ false, %sm_line50 ], [ false, %sm_line70 ], [ false, %sm_line80 ], [ false, %bucle_time_unix_ms.exit ], [ true, %sm_line90 ], [ false, %sm_line100 ], [ false, %sm_line110 ], [ false, %sm_line130 ], [ false, %sm_line140 ], [ false, %sm_line150 ], [ false, %sm_check30 ], [ false, %sm_check40 ], [ false, %sm_line60 ]
  %.be93 = phi i1 [ false, %sm_line10 ], [ false, %sm_line20 ], [ false, %sm_line50 ], [ false, %sm_line70 ], [ false, %sm_line80 ], [ false, %bucle_time_unix_ms.exit ], [ false, %sm_line90 ], [ true, %sm_line100 ], [ false, %sm_line110 ], [ false, %sm_line130 ], [ false, %sm_line140 ], [ false, %sm_line150 ], [ false, %sm_check30 ], [ false, %sm_check40 ], [ false, %sm_line60 ]
  %.be94 = phi i1 [ false, %sm_line10 ], [ false, %sm_line20 ], [ false, %sm_line50 ], [ false, %sm_line70 ], [ false, %sm_line80 ], [ false, %bucle_time_unix_ms.exit ], [ false, %sm_line90 ], [ false, %sm_line100 ], [ true, %sm_line110 ], [ false, %sm_line130 ], [ false, %sm_line140 ], [ false, %sm_line150 ], [ false, %sm_check30 ], [ false, %sm_check40 ], [ false, %sm_line60 ]
  %.be95 = phi i1 [ false, %sm_line10 ], [ false, %sm_line20 ], [ false, %sm_line50 ], [ false, %sm_line70 ], [ false, %sm_line80 ], [ true, %bucle_time_unix_ms.exit ], [ false, %sm_line90 ], [ false, %sm_line100 ], [ false, %sm_line110 ], [ false, %sm_line130 ], [ false, %sm_line140 ], [ false, %sm_line150 ], [ false, %sm_check30 ], [ false, %sm_check40 ], [ false, %sm_line60 ]
  %.be96 = phi i1 [ false, %sm_line10 ], [ false, %sm_line20 ], [ false, %sm_line50 ], [ false, %sm_line70 ], [ false, %sm_line80 ], [ false, %bucle_time_unix_ms.exit ], [ false, %sm_line90 ], [ false, %sm_line100 ], [ false, %sm_line110 ], [ true, %sm_line130 ], [ false, %sm_line140 ], [ false, %sm_line150 ], [ false, %sm_check30 ], [ false, %sm_check40 ], [ false, %sm_line60 ]
  %.be97 = phi i1 [ false, %sm_line10 ], [ false, %sm_line20 ], [ false, %sm_line50 ], [ false, %sm_line70 ], [ false, %sm_line80 ], [ false, %bucle_time_unix_ms.exit ], [ false, %sm_line90 ], [ false, %sm_line100 ], [ false, %sm_line110 ], [ false, %sm_line130 ], [ true, %sm_line140 ], [ false, %sm_line150 ], [ false, %sm_check30 ], [ false, %sm_check40 ], [ false, %sm_line60 ]
  %.062.be = phi double [ %28, %sm_line10 ], [ %.062, %sm_line20 ], [ %.062, %sm_line50 ], [ %.062, %sm_line70 ], [ %.062, %sm_line80 ], [ %.062, %bucle_time_unix_ms.exit ], [ %.062, %sm_line90 ], [ %.062, %sm_line100 ], [ %.062, %sm_line110 ], [ %.062, %sm_line130 ], [ %.062, %sm_line140 ], [ %.062, %sm_line150 ], [ %.062, %sm_check30 ], [ %.062, %sm_check40 ], [ %.062, %sm_line60 ]
  %.061.be = phi double [ %.061, %sm_line10 ], [ %30, %sm_line20 ], [ %.061, %sm_line50 ], [ %.061, %sm_line70 ], [ %.061, %sm_line80 ], [ %.061, %bucle_time_unix_ms.exit ], [ %.061, %sm_line90 ], [ %.061, %sm_line100 ], [ %.061, %sm_line110 ], [ %.061, %sm_line130 ], [ %.061, %sm_line140 ], [ %.061, %sm_line150 ], [ %.061, %sm_check30 ], [ %.061, %sm_check40 ], [ %.061, %sm_line60 ]
  %.060.be = phi double [ %.060, %sm_line10 ], [ %.060, %sm_line20 ], [ %32, %sm_line50 ], [ %.060, %sm_line70 ], [ %.060, %sm_line80 ], [ %.060, %bucle_time_unix_ms.exit ], [ %.060, %sm_line90 ], [ %.060, %sm_line100 ], [ %.060, %sm_line110 ], [ %.060, %sm_line130 ], [ %.060, %sm_line140 ], [ %.060, %sm_line150 ], [ 0.000000e+00, %sm_check30 ], [ %.060, %sm_check40 ], [ %.060, %sm_line60 ]
  %.059.be = phi double [ %.059, %sm_line10 ], [ %.059, %sm_line20 ], [ %.059, %sm_line50 ], [ %.059, %sm_line70 ], [ %.059, %sm_line80 ], [ %.059, %bucle_time_unix_ms.exit ], [ %.059, %sm_line90 ], [ %.059, %sm_line100 ], [ %.059, %sm_line110 ], [ %.059, %sm_line130 ], [ %.059, %sm_line140 ], [ %.059, %sm_line150 ], [ %.059, %sm_check30 ], [ 1.000000e+00, %sm_check40 ], [ %33, %sm_line60 ]
  %.058.be = phi double [ %.058, %sm_line10 ], [ %.058, %sm_line20 ], [ %.058, %sm_line50 ], [ %43, %sm_line70 ], [ %.058, %sm_line80 ], [ %.058, %bucle_time_unix_ms.exit ], [ %.058, %sm_line90 ], [ %.058, %sm_line100 ], [ %.058, %sm_line110 ], [ %.058, %sm_line130 ], [ %.058, %sm_line140 ], [ %.058, %sm_line150 ], [ %.058, %sm_check30 ], [ %.058, %sm_check40 ], [ %.058, %sm_line60 ]
  %.057.be = phi double [ %.057, %sm_line10 ], [ %.057, %sm_line20 ], [ %.057, %sm_line50 ], [ %.057, %sm_line70 ], [ %45, %sm_line80 ], [ %.057, %bucle_time_unix_ms.exit ], [ %.057, %sm_line90 ], [ %.057, %sm_line100 ], [ %.057, %sm_line110 ], [ %.057, %sm_line130 ], [ %.057, %sm_line140 ], [ %.057, %sm_line150 ], [ %.057, %sm_check30 ], [ %.057, %sm_check40 ], [ %.057, %sm_line60 ]
  %.053.be = phi double [ %.053, %sm_line10 ], [ %.053, %sm_line20 ], [ %.053, %sm_line50 ], [ %.053, %sm_line70 ], [ %.053, %sm_line80 ], [ %59, %bucle_time_unix_ms.exit ], [ %.053, %sm_line90 ], [ %.053, %sm_line100 ], [ %.053, %sm_line110 ], [ %.053, %sm_line130 ], [ %.053, %sm_line140 ], [ %.053, %sm_line150 ], [ %.053, %sm_check30 ], [ %.053, %sm_check40 ], [ %.053, %sm_line60 ]
  br label %sm_dispatch

sm_line20:                                        ; preds = %sm_check20
  %29 = call i64 @llvm.readcyclecounter()
  %30 = sitofp i64 %29 to double
  br label %sm_dispatch.backedge

sm_line50:                                        ; preds = %sm_check50
  %31 = fmul double %.059, 5.000000e-01
  %32 = fadd double %.060, %31
  br label %sm_dispatch.backedge

sm_line60:                                        ; preds = %sm_check60
  %33 = fadd double %.059, 1.000000e+00
  %34 = fcmp ugt double %33, 2.000000e+05
  %not. = xor i1 %34, true
  br label %sm_dispatch.backedge

sm_line70:                                        ; preds = %sm_check70
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #14
  store i64 0, ptr %1, align 8, !tbaa !18
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #14
  store i64 0, ptr %2, align 8, !tbaa !18
  %35 = call i32 @QueryPerformanceCounter(ptr noundef nonnull %1) #14
  %36 = call i32 @QueryPerformanceFrequency(ptr noundef nonnull %2) #14
  %37 = load i64, ptr %2, align 8, !tbaa !18
  %38 = icmp eq i64 %37, 0
  %39 = load i64, ptr %1, align 8
  %40 = sitofp i64 %39 to double
  %41 = sitofp i64 %37 to double
  %42 = fdiv double %40, %41
  %43 = select i1 %38, double 0.000000e+00, double %42
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #14
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #14
  br label %sm_dispatch.backedge

sm_line80:                                        ; preds = %sm_check80
  %44 = call i64 @llvm.readcyclecounter()
  %45 = sitofp i64 %44 to double
  br label %sm_dispatch.backedge

sm_line90:                                        ; preds = %sm_check90
  %46 = fcmp ult double %.058, %.062
  %.056 = select i1 %46, double 0.000000e+00, double 1.000000e+00
  %47 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.3, double noundef %.056) #14
  %putchar.i = call i32 @putchar(i32 10)
  br label %sm_dispatch.backedge

sm_line100:                                       ; preds = %sm_check100
  %48 = fsub double %.058, %.062
  %49 = fcmp ult double %48, 0.000000e+00
  %.055 = select i1 %49, double 0.000000e+00, double 1.000000e+00
  %50 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.3, double noundef %.055) #14
  %putchar.i66 = call i32 @putchar(i32 10)
  br label %sm_dispatch.backedge

sm_line110:                                       ; preds = %sm_check110
  %51 = fcmp ogt double %.057, %.061
  %.054 = select i1 %51, double 1.000000e+00, double 0.000000e+00
  %52 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.3, double noundef %.054) #14
  %putchar.i67 = call i32 @putchar(i32 10)
  br label %sm_dispatch.backedge

sm_line120:                                       ; preds = %sm_check120
  call void @llvm.lifetime.start.p0(ptr nonnull %0) #14
  store i64 0, ptr %0, align 8, !tbaa !18
  call void @GetSystemTimePreciseAsFileTime(ptr noundef nonnull %0) #14
  %53 = load i64, ptr %0, align 8, !tbaa !18
  %54 = icmp ult i64 %53, 116444736000000000
  br i1 %54, label %bucle_time_unix_ms.exit, label %55

55:                                               ; preds = %sm_line120
  %56 = add i64 %53, -116444736000000000
  %57 = udiv i64 %56, 10000
  %58 = uitofp nneg i64 %57 to double
  br label %bucle_time_unix_ms.exit

bucle_time_unix_ms.exit:                          ; preds = %sm_line120, %55
  %59 = phi double [ %58, %55 ], [ 0.000000e+00, %sm_line120 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %0) #14
  br label %sm_dispatch.backedge

sm_line130:                                       ; preds = %sm_check130
  %60 = fcmp ogt double %.053, 1.700000e+12
  %.052 = select i1 %60, double 1.000000e+00, double 0.000000e+00
  %61 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.3, double noundef %.052) #14
  %putchar.i68 = call i32 @putchar(i32 10)
  br label %sm_dispatch.backedge

sm_line140:                                       ; preds = %sm_check140
  %62 = fcmp olt double %.053, 0x42825E72E7800000
  %.051 = select i1 %62, double 1.000000e+00, double 0.000000e+00
  %63 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.3, double noundef %.051) #14
  %putchar.i69 = call i32 @putchar(i32 10)
  br label %sm_dispatch.backedge

sm_line150:                                       ; preds = %sm_check150
  %64 = fcmp ogt double %.060, 0.000000e+00
  %.0 = select i1 %64, double 1.000000e+00, double 0.000000e+00
  %65 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.3, double noundef %.0) #14
  %putchar.i70 = call i32 @putchar(i32 10)
  br label %sm_dispatch.backedge
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @bubas_print_number(double noundef %0) local_unnamed_addr #1 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.3, double noundef %0) #14
  ret void
}

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #2

; Function Attrs: nofree nounwind uwtable
define dso_local void @bubas_print_newline() local_unnamed_addr #1 {
  %putchar = tail call i32 @putchar(i32 10)
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @bubas_print_tab() local_unnamed_addr #1 {
  %putchar = tail call i32 @putchar(i32 9)
  ret void
}

; Function Attrs: nounwind uwtable
define dso_local void @bubas_rng_init() local_unnamed_addr #3 {
  tail call void @srand(i32 noundef 42) #14
  ret void
}

declare dso_local void @srand(i32 noundef) local_unnamed_addr #4

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #5

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #5

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #6

; Function Attrs: nofree nounwind uwtable
define dso_local range(i32 0, 64) i32 @bucle_arc_register_type(ptr noundef %0) local_unnamed_addr #7 {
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
define dso_local noalias noundef ptr @bucle_arc_alloc(i32 noundef %0) local_unnamed_addr #8 {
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
declare dso_local noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #9

; Function Attrs: nofree nounwind uwtable
define dso_local void @bubas_print_string(ptr noundef readonly captures(none) %0) local_unnamed_addr #1 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %3 = load ptr, ptr %2, align 8, !tbaa !20
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.21, ptr noundef %3) #14
  ret void
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #10 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.21, ptr noundef nonnull @.str.16) #14
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.21, ptr noundef %0) #14
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #15
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #10 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.21, ptr noundef nonnull @.str.2.18) #14
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.21, ptr noundef %0) #14
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.21, ptr noundef nonnull @.str.3.19) #14
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.22, i64 noundef %1) #14
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.33)
  tail call void @exit(i32 noundef 1) #15
  unreachable
}

; Function Attrs: nounwind uwtable
define dso_local double @bucle_time_monotonic_seconds() local_unnamed_addr #3 {
  %1 = alloca i64, align 8
  %2 = alloca i64, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #14
  store i64 0, ptr %1, align 8, !tbaa !18
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #14
  store i64 0, ptr %2, align 8, !tbaa !18
  %3 = call i32 @QueryPerformanceCounter(ptr noundef nonnull %1) #14
  %4 = call i32 @QueryPerformanceFrequency(ptr noundef nonnull %2) #14
  %5 = load i64, ptr %2, align 8, !tbaa !18
  %6 = icmp eq i64 %5, 0
  %7 = load i64, ptr %1, align 8
  %8 = sitofp i64 %7 to double
  %9 = sitofp i64 %5 to double
  %10 = fdiv double %8, %9
  %11 = select i1 %6, double 0.000000e+00, double %10
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #14
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #14
  ret double %11
}

declare dso_local i32 @QueryPerformanceCounter(ptr noundef) local_unnamed_addr #4

declare dso_local i32 @QueryPerformanceFrequency(ptr noundef) local_unnamed_addr #4

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn uwtable
define dso_local i64 @bucle_time_cycles() local_unnamed_addr #11 {
  %1 = tail call i64 @llvm.readcyclecounter()
  ret i64 %1
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare i64 @llvm.readcyclecounter() #12

; Function Attrs: nounwind uwtable
define dso_local range(i64 0, 1833029933770956) i64 @bucle_time_unix_ms() local_unnamed_addr #3 {
  %1 = alloca i64, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #14
  store i64 0, ptr %1, align 8, !tbaa !18
  call void @GetSystemTimePreciseAsFileTime(ptr noundef nonnull %1) #14
  %2 = load i64, ptr %1, align 8, !tbaa !18
  %3 = icmp ult i64 %2, 116444736000000000
  br i1 %3, label %7, label %4

4:                                                ; preds = %0
  %5 = add i64 %2, -116444736000000000
  %6 = udiv i64 %5, 10000
  br label %7

7:                                                ; preds = %0, %4
  %8 = phi i64 [ %6, %4 ], [ 0, %0 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #14
  ret i64 %8
}

declare dso_local void @GetSystemTimePreciseAsFileTime(ptr noundef) local_unnamed_addr #4

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #13

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #13

attributes #0 = { nounwind uwtable }
attributes #1 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #2 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #3 = { nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #4 = { "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #5 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #6 = { nofree noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #7 = { nofree nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #8 = { mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem0: none, target_mem1: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #9 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #10 = { cold nofree noreturn nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #11 = { mustprogress nofree norecurse nosync nounwind willreturn uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #12 = { mustprogress nocallback nofree nosync nounwind willreturn }
attributes #13 = { nofree nounwind }
attributes #14 = { nounwind }
attributes #15 = { cold noreturn nounwind }

!llvm.dbg.cu = !{!0, !2, !4, !6}
!llvm.ident = !{!8}
!llvm.errno.tbaa = !{!9}
!llvm.module.flags = !{!13, !14, !15, !16, !17}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "languages/bubas/runtime\\bubas_rt.c", directory: ".")
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "languages/bubas/runtime\\bubas_string_rt.c", directory: ".")
!4 = distinct !DICompileUnit(language: DW_LANG_C11, file: !5, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!5 = !DIFile(filename: "src/compiler/backend/runtime/fragments\\bucle_oom_rt.c", directory: ".")
!6 = distinct !DICompileUnit(language: DW_LANG_C11, file: !7, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!7 = !DIFile(filename: "src/compiler/backend/runtime/fragments\\bucle_time_rt.c", directory: ".")
!8 = !{!"clang version 22.1.8"}
!9 = !{!10, !10, i64 0}
!10 = !{!"int", !11, i64 0}
!11 = !{!"omnipotent char", !12, i64 0}
!12 = !{!"Simple C/C++ TBAA"}
!13 = !{i32 2, !"Debug Info Version", i32 3}
!14 = !{i32 1, !"wchar_size", i32 2}
!15 = !{i32 8, !"PIC Level", i32 2}
!16 = !{i32 7, !"uwtable", i32 2}
!17 = !{i32 1, !"MaxTLSAlign", i32 65536}
!18 = !{!19, !19, i64 0}
!19 = !{!"long long", !11, i64 0}
!20 = !{!21, !22, i64 8}
!21 = !{!"BubasString", !19, i64 0, !22, i64 8}
!22 = !{!"p1 omnipotent char", !23, i64 0}
!23 = !{!"any pointer", !11, i64 0}
