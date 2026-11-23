; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

@.str.3 = private unnamed_addr constant [3 x i8] c"%g\00", align 1
@pool_current_page = internal unnamed_addr global [17 x ptr] zeroinitializer, align 16
@.str.36 = private unnamed_addr constant [5 x i8] c"free\00", align 1
@pool_empty_count = internal unnamed_addr global i32 0, align 4
@pool_empty_pages = internal unnamed_addr global ptr null, align 8
@.str.1.37 = private unnamed_addr constant [8 x i8] c"realloc\00", align 1
@pool_partial_pages = internal unnamed_addr global [17 x ptr] zeroinitializer, align 16
@.str.2.38 = private unnamed_addr constant [17 x i8] c"runtime error: '\00", align 1
@.str.4.40 = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@str = private unnamed_addr constant [52 x i8] c"' of a block the program allocator did not allocate\00", align 1

; Function Attrs: nounwind uwtable
define noundef i32 @main() local_unnamed_addr #0 {
entry:
  %0 = alloca i64, align 8
  %1 = alloca i64, align 8
  %2 = alloca i64, align 8
  %3 = alloca i64, align 8
  %4 = alloca i64, align 8
  tail call void @srand(i32 noundef 42) #22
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
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #22
  store i64 0, ptr %3, align 8, !tbaa !38
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #22
  store i64 0, ptr %4, align 8, !tbaa !38
  %20 = call i32 @QueryPerformanceCounter(ptr noundef nonnull %3) #22
  %21 = call i32 @QueryPerformanceFrequency(ptr noundef nonnull %4) #22
  %22 = load i64, ptr %4, align 8, !tbaa !38
  %23 = icmp eq i64 %22, 0
  %24 = load i64, ptr %3, align 8
  %25 = sitofp i64 %24 to double
  %26 = sitofp i64 %22 to double
  %27 = fdiv double %25, %26
  %28 = select i1 %23, double 0.000000e+00, double %27
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #22
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #22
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
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #22
  store i64 0, ptr %1, align 8, !tbaa !38
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #22
  store i64 0, ptr %2, align 8, !tbaa !38
  %35 = call i32 @QueryPerformanceCounter(ptr noundef nonnull %1) #22
  %36 = call i32 @QueryPerformanceFrequency(ptr noundef nonnull %2) #22
  %37 = load i64, ptr %2, align 8, !tbaa !38
  %38 = icmp eq i64 %37, 0
  %39 = load i64, ptr %1, align 8
  %40 = sitofp i64 %39 to double
  %41 = sitofp i64 %37 to double
  %42 = fdiv double %40, %41
  %43 = select i1 %38, double 0.000000e+00, double %42
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #22
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #22
  br label %sm_dispatch.backedge

sm_line80:                                        ; preds = %sm_check80
  %44 = call i64 @llvm.readcyclecounter()
  %45 = sitofp i64 %44 to double
  br label %sm_dispatch.backedge

sm_line90:                                        ; preds = %sm_check90
  %46 = fcmp ult double %.058, %.062
  %.056 = select i1 %46, double 0.000000e+00, double 1.000000e+00
  %47 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.3, double noundef %.056) #22
  %putchar.i = call i32 @putchar(i32 10)
  br label %sm_dispatch.backedge

sm_line100:                                       ; preds = %sm_check100
  %48 = fsub double %.058, %.062
  %49 = fcmp ult double %48, 0.000000e+00
  %.055 = select i1 %49, double 0.000000e+00, double 1.000000e+00
  %50 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.3, double noundef %.055) #22
  %putchar.i66 = call i32 @putchar(i32 10)
  br label %sm_dispatch.backedge

sm_line110:                                       ; preds = %sm_check110
  %51 = fcmp ogt double %.057, %.061
  %.054 = select i1 %51, double 1.000000e+00, double 0.000000e+00
  %52 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.3, double noundef %.054) #22
  %putchar.i67 = call i32 @putchar(i32 10)
  br label %sm_dispatch.backedge

sm_line120:                                       ; preds = %sm_check120
  call void @llvm.lifetime.start.p0(ptr nonnull %0) #22
  store i64 0, ptr %0, align 8, !tbaa !38
  call void @GetSystemTimePreciseAsFileTime(ptr noundef nonnull %0) #22
  %53 = load i64, ptr %0, align 8, !tbaa !38
  %54 = icmp ult i64 %53, 116444736000000000
  br i1 %54, label %bucle_time_unix_ms.exit, label %55

55:                                               ; preds = %sm_line120
  %56 = add i64 %53, -116444736000000000
  %57 = udiv i64 %56, 10000
  %58 = uitofp nneg i64 %57 to double
  br label %bucle_time_unix_ms.exit

bucle_time_unix_ms.exit:                          ; preds = %sm_line120, %55
  %59 = phi double [ %58, %55 ], [ 0.000000e+00, %sm_line120 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %0) #22
  br label %sm_dispatch.backedge

sm_line130:                                       ; preds = %sm_check130
  %60 = fcmp ogt double %.053, 1.700000e+12
  %.052 = select i1 %60, double 1.000000e+00, double 0.000000e+00
  %61 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.3, double noundef %.052) #22
  %putchar.i68 = call i32 @putchar(i32 10)
  br label %sm_dispatch.backedge

sm_line140:                                       ; preds = %sm_check140
  %62 = fcmp olt double %.053, 0x42825E72E7800000
  %.051 = select i1 %62, double 1.000000e+00, double 0.000000e+00
  %63 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.3, double noundef %.051) #22
  %putchar.i69 = call i32 @putchar(i32 10)
  br label %sm_dispatch.backedge

sm_line150:                                       ; preds = %sm_check150
  %64 = fcmp ogt double %.060, 0.000000e+00
  %.0 = select i1 %64, double 1.000000e+00, double 0.000000e+00
  %65 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.3, double noundef %.0) #22
  %putchar.i70 = call i32 @putchar(i32 10)
  br label %sm_dispatch.backedge
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @bubas_print_number(double noundef %0) local_unnamed_addr #1 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.3, double noundef %0) #22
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
  tail call void @srand(i32 noundef 42) #22
  ret void
}

declare dso_local void @srand(i32 noundef) local_unnamed_addr #4

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #5

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #5

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #6

; Function Attrs: mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local void @free(ptr allocptr noundef captures(none)) local_unnamed_addr #7

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umax.i64(i64, i64) #8

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #9

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #10

; Function Attrs: nofree nounwind uwtable
define dso_local void @bubas_print_string(ptr noundef readonly captures(none) %0) local_unnamed_addr #1 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %3 = load ptr, ptr %2, align 8, !tbaa !40
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.40, ptr noundef %3) #22
  ret void
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #11

; Function Attrs: nounwind uwtable
define dso_local double @bucle_time_monotonic_seconds() local_unnamed_addr #3 {
  %1 = alloca i64, align 8
  %2 = alloca i64, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #22
  store i64 0, ptr %1, align 8, !tbaa !38
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #22
  store i64 0, ptr %2, align 8, !tbaa !38
  %3 = call i32 @QueryPerformanceCounter(ptr noundef nonnull %1) #22
  %4 = call i32 @QueryPerformanceFrequency(ptr noundef nonnull %2) #22
  %5 = load i64, ptr %2, align 8, !tbaa !38
  %6 = icmp eq i64 %5, 0
  %7 = load i64, ptr %1, align 8
  %8 = sitofp i64 %7 to double
  %9 = sitofp i64 %5 to double
  %10 = fdiv double %8, %9
  %11 = select i1 %6, double 0.000000e+00, double %10
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #22
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #22
  ret double %11
}

declare dso_local i32 @QueryPerformanceCounter(ptr noundef) local_unnamed_addr #4

declare dso_local i32 @QueryPerformanceFrequency(ptr noundef) local_unnamed_addr #4

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn uwtable
define dso_local i64 @bucle_time_cycles() local_unnamed_addr #12 {
  %1 = tail call i64 @llvm.readcyclecounter()
  ret i64 %1
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare i64 @llvm.readcyclecounter() #13

; Function Attrs: nounwind uwtable
define dso_local range(i64 0, 1833029933770956) i64 @bucle_time_unix_ms() local_unnamed_addr #3 {
  %1 = alloca i64, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #22
  store i64 0, ptr %1, align 8, !tbaa !38
  call void @GetSystemTimePreciseAsFileTime(ptr noundef nonnull %1) #22
  %2 = load i64, ptr %1, align 8, !tbaa !38
  %3 = icmp ult i64 %2, 116444736000000000
  br i1 %3, label %7, label %4

4:                                                ; preds = %0
  %5 = add i64 %2, -116444736000000000
  %6 = udiv i64 %5, 10000
  br label %7

7:                                                ; preds = %0, %4
  %8 = phi i64 [ %6, %4 ], [ 0, %0 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #22
  ret i64 %8
}

declare dso_local void @GetSystemTimePreciseAsFileTime(ptr noundef) local_unnamed_addr #4

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias ptr @bucle_pool_malloc(i64 noundef %0) local_unnamed_addr #14 {
  %2 = icmp ult i64 %0, 257
  br i1 %2, label %3, label %87

3:                                                ; preds = %1
  %4 = add nuw nsw i64 %0, 15
  %5 = lshr i64 %4, 4
  %6 = tail call range(i64 0, 17) i64 @llvm.umax.i64(i64 %5, i64 1)
  %7 = shl nuw nsw i64 %6, 4
  %8 = add nuw nsw i64 %7, 16
  %9 = getelementptr inbounds nuw ptr, ptr @pool_current_page, i64 %6
  %10 = load ptr, ptr %9, align 8, !tbaa !44
  %11 = icmp eq ptr %10, null
  br i1 %11, label %25, label %12

12:                                               ; preds = %3
  %13 = getelementptr inbounds nuw i8, ptr %10, i64 16
  %14 = load ptr, ptr %13, align 8, !tbaa !46
  %15 = icmp eq ptr %14, null
  br i1 %15, label %16, label %71

16:                                               ; preds = %12
  %17 = getelementptr inbounds nuw i8, ptr %10, i64 32
  %18 = load ptr, ptr %17, align 8, !tbaa !49
  %19 = getelementptr inbounds nuw i8, ptr %10, i64 24
  %20 = load ptr, ptr %19, align 8, !tbaa !50
  %21 = ptrtoint ptr %18 to i64
  %22 = ptrtoint ptr %20 to i64
  %23 = sub i64 %21, %22
  %24 = icmp ult i64 %23, %8
  br i1 %24, label %25, label %76

25:                                               ; preds = %16, %3
  %26 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %6
  %27 = load ptr, ptr %26, align 8, !tbaa !44
  %28 = icmp eq ptr %27, null
  br i1 %28, label %44, label %29

29:                                               ; preds = %25
  %30 = getelementptr inbounds nuw i8, ptr %27, i64 8
  %31 = load ptr, ptr %30, align 8, !tbaa !51
  %32 = icmp eq ptr %31, null
  %33 = load ptr, ptr %27, align 8, !tbaa !52
  br i1 %32, label %35, label %34

34:                                               ; preds = %29
  store ptr %33, ptr %31, align 8, !tbaa !52
  br label %40

35:                                               ; preds = %29
  %36 = getelementptr inbounds nuw i8, ptr %27, i64 44
  %37 = load i32, ptr %36, align 4, !tbaa !53
  %38 = zext i32 %37 to i64
  %39 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %38
  store ptr %33, ptr %39, align 8, !tbaa !44
  br label %40

40:                                               ; preds = %35, %34
  %41 = icmp eq ptr %33, null
  br i1 %41, label %66, label %42

42:                                               ; preds = %40
  %43 = getelementptr inbounds nuw i8, ptr %33, i64 8
  store ptr %31, ptr %43, align 8, !tbaa !51
  br label %66

44:                                               ; preds = %25
  %45 = load ptr, ptr @pool_empty_pages, align 8, !tbaa !44
  %46 = icmp eq ptr %45, null
  br i1 %46, label %51, label %47

47:                                               ; preds = %44
  %48 = load ptr, ptr %45, align 8, !tbaa !52
  store ptr %48, ptr @pool_empty_pages, align 8, !tbaa !44
  %49 = load i32, ptr @pool_empty_count, align 4, !tbaa !25
  %50 = add i32 %49, -1
  store i32 %50, ptr @pool_empty_count, align 4, !tbaa !25
  br label %57

51:                                               ; preds = %44
  %52 = tail call dereferenceable_or_null(65536) ptr @malloc(i64 noundef 65536) #23
  %53 = icmp eq ptr %52, null
  br i1 %53, label %98, label %54

54:                                               ; preds = %51
  %55 = getelementptr inbounds nuw i8, ptr %52, i64 65536
  %56 = getelementptr inbounds nuw i8, ptr %52, i64 32
  store ptr %55, ptr %56, align 8, !tbaa !49
  br label %57

57:                                               ; preds = %47, %54
  %58 = phi ptr [ %45, %47 ], [ %52, %54 ]
  %59 = getelementptr inbounds nuw i8, ptr %58, i64 48
  store i32 0, ptr %59, align 8, !tbaa !54
  %60 = trunc nuw nsw i64 %6 to i32
  %61 = getelementptr inbounds nuw i8, ptr %58, i64 44
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %58, i8 0, i64 16, i1 false)
  store i32 %60, ptr %61, align 4, !tbaa !53
  %62 = getelementptr inbounds nuw i8, ptr %58, i64 16
  store ptr null, ptr %62, align 8, !tbaa !46
  %63 = getelementptr inbounds nuw i8, ptr %58, i64 64
  %64 = getelementptr inbounds nuw i8, ptr %58, i64 24
  store ptr %63, ptr %64, align 8, !tbaa !50
  %65 = getelementptr inbounds nuw i8, ptr %58, i64 40
  store i32 0, ptr %65, align 8, !tbaa !55
  store ptr %58, ptr %9, align 8, !tbaa !44
  br label %76

66:                                               ; preds = %42, %40
  %67 = getelementptr inbounds nuw i8, ptr %27, i64 48
  store i32 0, ptr %67, align 8, !tbaa !54
  %68 = getelementptr inbounds nuw i8, ptr %27, i64 16
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %27, i8 0, i64 16, i1 false)
  %69 = load ptr, ptr %68, align 8, !tbaa !46
  store ptr %27, ptr %9, align 8, !tbaa !44
  %70 = icmp eq ptr %69, null
  br i1 %70, label %._crit_edge, label %71

._crit_edge:                                      ; preds = %66
  %.phi.trans.insert = getelementptr inbounds nuw i8, ptr %27, i64 24
  %.pre = load ptr, ptr %.phi.trans.insert, align 8, !tbaa !50
  br label %76

71:                                               ; preds = %12, %66
  %72 = phi ptr [ %27, %66 ], [ %10, %12 ]
  %73 = phi ptr [ %69, %66 ], [ %14, %12 ]
  %74 = getelementptr inbounds nuw i8, ptr %72, i64 16
  %75 = load ptr, ptr %73, align 8, !tbaa !56
  store ptr %75, ptr %74, align 8, !tbaa !46
  br label %81

76:                                               ; preds = %._crit_edge, %16, %57
  %77 = phi ptr [ %63, %57 ], [ %.pre, %._crit_edge ], [ %20, %16 ]
  %78 = phi ptr [ %58, %57 ], [ %27, %._crit_edge ], [ %10, %16 ]
  %79 = getelementptr inbounds nuw i8, ptr %78, i64 24
  %80 = getelementptr inbounds nuw i8, ptr %77, i64 %8
  store ptr %80, ptr %79, align 8, !tbaa !50
  br label %81

81:                                               ; preds = %76, %71
  %82 = phi ptr [ %72, %71 ], [ %78, %76 ]
  %83 = phi ptr [ %73, %71 ], [ %77, %76 ]
  %84 = getelementptr inbounds nuw i8, ptr %82, i64 40
  %85 = load i32, ptr %84, align 8, !tbaa !55
  %86 = add i32 %85, 1
  store i32 %86, ptr %84, align 8, !tbaa !55
  store ptr %82, ptr %83, align 8, !tbaa !58
  br label %94

87:                                               ; preds = %1
  %88 = icmp ugt i64 %0, -17
  br i1 %88, label %98, label %89

89:                                               ; preds = %87
  %90 = add nuw i64 %0, 16
  %91 = tail call ptr @malloc(i64 noundef range(i64 273, 0) %90) #23
  %92 = icmp eq ptr %91, null
  br i1 %92, label %98, label %93

93:                                               ; preds = %89
  store ptr null, ptr %91, align 8, !tbaa !58
  br label %94

94:                                               ; preds = %81, %93
  %95 = phi ptr [ %91, %93 ], [ %83, %81 ]
  %96 = getelementptr inbounds nuw i8, ptr %95, i64 8
  store i64 5498700876338124098, ptr %96, align 8, !tbaa !60
  %97 = getelementptr inbounds nuw i8, ptr %95, i64 16
  br label %98

98:                                               ; preds = %94, %51, %89, %87
  %99 = phi ptr [ null, %87 ], [ null, %89 ], [ null, %51 ], [ %97, %94 ]
  ret ptr %99
}

; Function Attrs: nounwind allockind("free") uwtable
define dso_local void @bucle_pool_free(ptr allocptr noundef %0) local_unnamed_addr #15 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %64, label %3

3:                                                ; preds = %1
  %4 = getelementptr inbounds i8, ptr %0, i64 -8
  %5 = load i64, ptr %4, align 8, !tbaa !60
  %6 = icmp eq i64 %5, 5498700876338124098
  br i1 %6, label %8, label %7, !prof !61

7:                                                ; preds = %3
  tail call fastcc void @pool_foreign_block(ptr noundef nonnull @.str.36) #24
  unreachable

8:                                                ; preds = %3
  %9 = getelementptr inbounds i8, ptr %0, i64 -16
  %10 = load ptr, ptr %9, align 8, !tbaa !58
  %11 = icmp eq ptr %10, null
  br i1 %11, label %12, label %13

12:                                               ; preds = %8
  tail call void @free(ptr noundef nonnull %9)
  br label %64

13:                                               ; preds = %8
  %14 = getelementptr inbounds nuw i8, ptr %10, i64 16
  %15 = load ptr, ptr %14, align 8, !tbaa !46
  store ptr %15, ptr %9, align 8, !tbaa !56
  store ptr %9, ptr %14, align 8, !tbaa !46
  %16 = getelementptr inbounds nuw i8, ptr %10, i64 40
  %17 = load i32, ptr %16, align 8, !tbaa !55
  %18 = add i32 %17, -1
  store i32 %18, ptr %16, align 8, !tbaa !55
  %19 = getelementptr inbounds nuw i8, ptr %10, i64 44
  %20 = load i32, ptr %19, align 4, !tbaa !53
  %21 = zext i32 %20 to i64
  %22 = getelementptr inbounds nuw ptr, ptr @pool_current_page, i64 %21
  %23 = load ptr, ptr %22, align 8, !tbaa !44
  %24 = icmp eq ptr %10, %23
  %25 = icmp eq i32 %18, 0
  br i1 %24, label %26, label %30

26:                                               ; preds = %13
  br i1 %25, label %27, label %64

27:                                               ; preds = %26
  store ptr null, ptr %14, align 8, !tbaa !46
  %28 = getelementptr inbounds nuw i8, ptr %10, i64 64
  %29 = getelementptr inbounds nuw i8, ptr %10, i64 24
  store ptr %28, ptr %29, align 8, !tbaa !50
  store i32 0, ptr %16, align 8, !tbaa !55
  br label %64

30:                                               ; preds = %13
  %31 = getelementptr inbounds nuw i8, ptr %10, i64 48
  %32 = load i32, ptr %31, align 8, !tbaa !54
  %33 = icmp eq i32 %32, 0
  br i1 %25, label %34, label %55

34:                                               ; preds = %30
  br i1 %33, label %48, label %35

35:                                               ; preds = %34
  %36 = getelementptr inbounds nuw i8, ptr %10, i64 8
  %37 = load ptr, ptr %36, align 8, !tbaa !51
  %38 = icmp eq ptr %37, null
  %39 = load ptr, ptr %10, align 8, !tbaa !52
  br i1 %38, label %41, label %40

40:                                               ; preds = %35
  store ptr %39, ptr %37, align 8, !tbaa !52
  br label %43

41:                                               ; preds = %35
  %42 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %21
  store ptr %39, ptr %42, align 8, !tbaa !44
  br label %43

43:                                               ; preds = %41, %40
  %44 = icmp eq ptr %39, null
  br i1 %44, label %47, label %45

45:                                               ; preds = %43
  %46 = getelementptr inbounds nuw i8, ptr %39, i64 8
  store ptr %37, ptr %46, align 8, !tbaa !51
  br label %47

47:                                               ; preds = %43, %45
  store i32 0, ptr %31, align 8, !tbaa !54
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %10, i8 0, i64 16, i1 false)
  br label %48

48:                                               ; preds = %47, %34
  %49 = load i32, ptr @pool_empty_count, align 4, !tbaa !25
  %50 = icmp ugt i32 %49, 15
  br i1 %50, label %51, label %52

51:                                               ; preds = %48
  tail call void @free(ptr noundef nonnull %10)
  br label %64

52:                                               ; preds = %48
  %53 = load ptr, ptr @pool_empty_pages, align 8, !tbaa !44
  store ptr %53, ptr %10, align 8, !tbaa !52
  store ptr %10, ptr @pool_empty_pages, align 8, !tbaa !44
  %54 = add nuw nsw i32 %49, 1
  store i32 %54, ptr @pool_empty_count, align 4, !tbaa !25
  br label %64

55:                                               ; preds = %30
  br i1 %33, label %56, label %64

56:                                               ; preds = %55
  %57 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %21
  %58 = load ptr, ptr %57, align 8, !tbaa !44
  %59 = getelementptr inbounds nuw i8, ptr %10, i64 8
  store ptr null, ptr %59, align 8, !tbaa !51
  store ptr %58, ptr %10, align 8, !tbaa !52
  %60 = icmp eq ptr %58, null
  br i1 %60, label %63, label %61

61:                                               ; preds = %56
  %62 = getelementptr inbounds nuw i8, ptr %58, i64 8
  store ptr %10, ptr %62, align 8, !tbaa !51
  br label %63

63:                                               ; preds = %56, %61
  store ptr %10, ptr %57, align 8, !tbaa !44
  store i32 1, ptr %31, align 8, !tbaa !54
  br label %64

64:                                               ; preds = %12, %55, %63, %26, %27, %52, %51, %1
  ret void
}

; Function Attrs: cold nofree noinline noreturn nounwind optsize uwtable
define internal fastcc void @pool_foreign_block(ptr noundef %0) unnamed_addr #16 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.40, ptr noundef nonnull @.str.2.38) #22
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.40, ptr noundef %0) #22
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #25
  unreachable
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias ptr @bucle_pool_calloc(i64 noundef %0, i64 noundef %1) local_unnamed_addr #17 {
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
  %18 = tail call ptr @calloc(i64 noundef 1, i64 noundef range(i64 273, 0) %17) #26
  %19 = icmp eq ptr %18, null
  br i1 %19, label %23, label %20

20:                                               ; preds = %16
  %21 = getelementptr inbounds nuw i8, ptr %18, i64 8
  store i64 5498700876338124098, ptr %21, align 8, !tbaa !60
  %22 = getelementptr inbounds nuw i8, ptr %18, i64 16
  br label %23

23:                                               ; preds = %13, %10, %14, %16, %20, %4
  %24 = phi ptr [ null, %4 ], [ null, %14 ], [ null, %10 ], [ %11, %13 ], [ %22, %20 ], [ null, %16 ]
  ret ptr %24
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare { i64, i1 } @llvm.umul.with.overflow.i64(i64, i64) #8

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @calloc(i64 noundef, i64 noundef) local_unnamed_addr #18

; Function Attrs: nounwind allockind("realloc") allocsize(1) uwtable
define dso_local noalias ptr @bucle_pool_realloc(ptr allocptr noundef %0, i64 noundef %1) local_unnamed_addr #19 {
  %3 = icmp eq ptr %0, null
  br i1 %3, label %4, label %6

4:                                                ; preds = %2
  %5 = tail call ptr @bucle_pool_malloc(i64 noundef %1)
  br label %36

6:                                                ; preds = %2
  %7 = getelementptr inbounds i8, ptr %0, i64 -8
  %8 = load i64, ptr %7, align 8, !tbaa !60
  %9 = icmp eq i64 %8, 5498700876338124098
  br i1 %9, label %11, label %10, !prof !61

10:                                               ; preds = %6
  tail call fastcc void @pool_foreign_block(ptr noundef nonnull @.str.1.37) #24
  unreachable

11:                                               ; preds = %6
  %12 = getelementptr inbounds i8, ptr %0, i64 -16
  %13 = icmp eq i64 %1, 0
  br i1 %13, label %14, label %15

14:                                               ; preds = %11
  tail call void @bucle_pool_free(ptr noundef nonnull %0)
  br label %36

15:                                               ; preds = %11
  %16 = load ptr, ptr %12, align 8, !tbaa !58
  %17 = icmp eq ptr %16, null
  br i1 %17, label %18, label %26

18:                                               ; preds = %15
  %19 = icmp ugt i64 %1, -17
  br i1 %19, label %36, label %20

20:                                               ; preds = %18
  %21 = add nuw i64 %1, 16
  %22 = tail call ptr @realloc(ptr noundef nonnull %12, i64 noundef range(i64 17, 0) %21) #27
  %23 = icmp eq ptr %22, null
  %24 = getelementptr inbounds nuw i8, ptr %22, i64 16
  %25 = select i1 %23, ptr null, ptr %24
  br label %36

26:                                               ; preds = %15
  %27 = getelementptr inbounds nuw i8, ptr %16, i64 44
  %28 = load i32, ptr %27, align 4, !tbaa !53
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

; Function Attrs: mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @realloc(ptr allocptr noundef captures(none), i64 noundef) local_unnamed_addr #20

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #21

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #21

attributes #0 = { nounwind uwtable }
attributes #1 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #2 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #3 = { nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #4 = { "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #5 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #6 = { nofree noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #7 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #8 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #9 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #10 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #11 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #12 = { mustprogress nofree norecurse nosync nounwind willreturn uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #13 = { mustprogress nocallback nofree nosync nounwind willreturn }
attributes #14 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(readwrite, target_mem0: none, target_mem1: none) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #15 = { nounwind allockind("free") uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #16 = { cold nofree noinline noreturn nounwind optsize uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #17 = { mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(readwrite, target_mem0: none, target_mem1: none) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #18 = { mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #19 = { nounwind allockind("realloc") allocsize(1) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #20 = { mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #21 = { nofree nounwind }
attributes #22 = { nounwind }
attributes #23 = { allocsize(0) }
attributes #24 = { cold noreturn }
attributes #25 = { cold noreturn nounwind }
attributes #26 = { allocsize(0,1) }
attributes #27 = { allocsize(1) }

!llvm.dbg.cu = !{!0, !2, !4, !6, !8, !10, !12, !14, !16, !18, !20, !22}
!llvm.ident = !{!24}
!llvm.errno.tbaa = !{!25, !29}
!llvm.module.flags = !{!33, !34, !35, !36, !37}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "languages/bubas/runtime\\bubas_rt.c", directory: ".")
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "languages/bubas/runtime\\bubas_string_rt.c", directory: ".")
!4 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !5, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!5 = !DIFile(filename: "src/compiler/backend/runtime/fragments\\bucle_libm_rt.cpp", directory: ".")
!6 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !7, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!7 = !DIFile(filename: "third_party/llvm-libc/src/math/generic\\hypot.cpp", directory: ".")
!8 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !9, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!9 = !DIFile(filename: "third_party/llvm-libc/src/math/generic\\log10.cpp", directory: ".")
!10 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !11, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!11 = !DIFile(filename: "third_party/llvm-libc/src/math/generic\\log1p.cpp", directory: ".")
!12 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !13, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!13 = !DIFile(filename: "third_party/llvm-libc/src/math/generic\\log2.cpp", directory: ".")
!14 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !15, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!15 = !DIFile(filename: "third_party/llvm-libc/src/math/generic\\pow.cpp", directory: ".")
!16 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !17, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!17 = !DIFile(filename: "third_party/llvm-libc/src/math/generic\\tan.cpp", directory: ".")
!18 = distinct !DICompileUnit(language: DW_LANG_C11, file: !19, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!19 = !DIFile(filename: "src/compiler/backend/runtime/fragments\\bucle_oom_rt.c", directory: ".")
!20 = distinct !DICompileUnit(language: DW_LANG_C11, file: !21, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!21 = !DIFile(filename: "src/compiler/backend/runtime/fragments\\bucle_time_rt.c", directory: ".")
!22 = distinct !DICompileUnit(language: DW_LANG_C11, file: !23, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!23 = !DIFile(filename: "src/compiler/backend/runtime/fragments\\bucle_pool_rt.c", directory: ".")
!24 = !{!"clang version 22.1.8"}
!25 = !{!26, !26, i64 0}
!26 = !{!"int", !27, i64 0}
!27 = !{!"omnipotent char", !28, i64 0}
!28 = !{!"Simple C/C++ TBAA"}
!29 = !{!30, !30, i64 0}
!30 = !{!"int", !31, i64 0}
!31 = !{!"omnipotent char", !32, i64 0}
!32 = !{!"Simple C++ TBAA"}
!33 = !{i32 2, !"Debug Info Version", i32 3}
!34 = !{i32 1, !"wchar_size", i32 2}
!35 = !{i32 8, !"PIC Level", i32 2}
!36 = !{i32 7, !"uwtable", i32 2}
!37 = !{i32 1, !"MaxTLSAlign", i32 65536}
!38 = !{!39, !39, i64 0}
!39 = !{!"long long", !27, i64 0}
!40 = !{!41, !42, i64 8}
!41 = !{!"BubasString", !39, i64 0, !42, i64 8}
!42 = !{!"p1 omnipotent char", !43, i64 0}
!43 = !{!"any pointer", !27, i64 0}
!44 = !{!45, !45, i64 0}
!45 = !{!"p1 _ZTS8PoolPage", !43, i64 0}
!46 = !{!47, !48, i64 16}
!47 = !{!"PoolPage", !45, i64 0, !45, i64 8, !48, i64 16, !42, i64 24, !42, i64 32, !26, i64 40, !26, i64 44, !26, i64 48}
!48 = !{!"p1 _ZTS8PoolFree", !43, i64 0}
!49 = !{!47, !42, i64 32}
!50 = !{!47, !42, i64 24}
!51 = !{!47, !45, i64 8}
!52 = !{!47, !45, i64 0}
!53 = !{!47, !26, i64 44}
!54 = !{!47, !26, i64 48}
!55 = !{!47, !26, i64 40}
!56 = !{!57, !48, i64 0}
!57 = !{!"PoolFree", !48, i64 0}
!58 = !{!59, !45, i64 0}
!59 = !{!"PoolHeader", !45, i64 0, !39, i64 8}
!60 = !{!59, !39, i64 8}
!61 = !{!"branch_weights", !"expected", i32 2000, i32 1}
