; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@.str.lit.54 = private unnamed_addr constant [6 x i8] c"hello\00", align 1
@.str.lit.72 = private unnamed_addr constant [6 x i8] c"world\00", align 1
@.str.lit.82 = private unnamed_addr constant [14 x i8] c"say hello now\00", align 1
@.str.lit.90 = private unnamed_addr constant [4 x i8] c"ell\00", align 1
@kPascalStringTypeId = internal unnamed_addr global i32 0, align 4
@kPascalStringDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str, i64 24, ptr @pascal_string_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str = private unnamed_addr constant [7 x i8] c"string\00", align 1
@.str.11 = private unnamed_addr constant [14 x i8] c"string.concat\00", align 1
@.str.2.13 = private unnamed_addr constant [55 x i8] c"runtime error: fixed-string capacity exceeded (length=\00", align 1
@.str.3 = private unnamed_addr constant [12 x i8] c", capacity=\00", align 1
@.str.26 = private unnamed_addr constant [34 x i8] c"runtime error: out of memory in '\00", align 1
@.str.2.28 = private unnamed_addr constant [17 x i8] c"runtime error: '\00", align 1
@.str.3.29 = private unnamed_addr constant [15 x i8] c"' cannot hold \00", align 1
@.fmt.i64 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@.fmt.bool = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@.str.true = private unnamed_addr constant [5 x i8] c"true\00", align 1
@.str.false = private unnamed_addr constant [6 x i8] c"false\00", align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat
@.bucle_arc_site = private unnamed_addr constant [18 x i8] c"ARC type registry\00", align 1
@str = private unnamed_addr constant [2 x i8] c")\00", align 1
@str.37 = private unnamed_addr constant [2 x i8] c"'\00", align 1
@str.38 = private unnamed_addr constant [10 x i8] c" elements\00", align 1

define noundef i32 @main() local_unnamed_addr {
entry:
  %0 = load i32, ptr @kPascalStringTypeId, align 4, !tbaa !7
  %1 = icmp eq i32 %0, 0
  br i1 %1, label %2, label %bucle_string_view_equal.exit.thread

2:                                                ; preds = %entry
  %count.i.i = load i32, ptr @bucle_arc_count, align 4
  %3 = icmp ugt i32 %count.i.i, 63
  br i1 %3, label %registry_full.i.i, label %bucle_arc_register_type.exit.i

registry_full.i.i:                                ; preds = %2
  %4 = sext i32 %count.i.i to i64
  tail call void @bucle_rt_extent_error(ptr nonnull @.bucle_arc_site, i64 %4)
  unreachable

bucle_arc_register_type.exit.i:                   ; preds = %2
  %idx.i.i = zext nneg i32 %count.i.i to i64
  %slot.i.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i
  store ptr @kPascalStringDesc, ptr %slot.i.i, align 8
  %5 = add nuw nsw i32 %count.i.i, 1
  store i32 %5, ptr @bucle_arc_count, align 4
  store i32 %count.i.i, ptr @kPascalStringTypeId, align 4, !tbaa !7
  br label %bucle_string_view_equal.exit.thread

bucle_string_view_equal.exit.thread:              ; preds = %entry, %bucle_arc_register_type.exit.i
  %6 = alloca { i32, [17 x i8] }, align 8
  %7 = getelementptr inbounds nuw i8, ptr %6, i64 4
  %8 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 5)
  %9 = getelementptr inbounds nuw i8, ptr %8, i64 16
  %10 = load ptr, ptr %9, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(5) %10, ptr noundef nonnull align 1 dereferenceable(5) @.str.lit.54, i64 5, i1 false)
  %11 = load ptr, ptr %9, align 8, !tbaa !16
  %12 = getelementptr inbounds nuw i8, ptr %11, i64 5
  store i8 0, ptr %12, align 1, !tbaa !21
  store i64 5, ptr %8, align 8, !tbaa !22
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(6) %7, ptr noundef nonnull align 1 dereferenceable(6) @.str.lit.54, i64 6, i1 false)
  store i32 5, ptr %6, align 8, !tbaa !7
  %13 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 5)
  %14 = getelementptr inbounds nuw i8, ptr %13, i64 16
  %15 = load ptr, ptr %14, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(5) %15, ptr noundef nonnull align 1 dereferenceable(5) @.str.lit.54, i64 5, i1 false)
  %16 = load ptr, ptr %14, align 8, !tbaa !16
  %17 = getelementptr inbounds nuw i8, ptr %16, i64 5
  store i8 0, ptr %17, align 1, !tbaa !21
  store i64 5, ptr %13, align 8, !tbaa !22
  %hdr.i = getelementptr i8, ptr %13, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 8
  %18 = add i64 %rc.i, 1
  store i64 %18, ptr %hdr.i, align 8
  %19 = load ptr, ptr %14, align 8, !tbaa !16
  %20 = call i32 @memcmp(ptr noundef nonnull readonly dereferenceable(5) %7, ptr noundef nonnull readonly dereferenceable(5) %19, i64 noundef 5)
  %.fr = freeze i32 %20
  %21 = icmp eq i32 %.fr, 0
  %spec.select = select i1 %21, ptr @.str.true, ptr @.str.false
  %22 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.bool, ptr nonnull %spec.select)
  %putchar.i = tail call i32 @putchar(i32 10)
  %23 = load i64, ptr %13, align 8, !tbaa !22
  %24 = icmp eq i64 %23, 5
  br i1 %24, label %bucle_string_view_equal.exit8, label %bucle_string_view_equal.exit12.thread

bucle_string_view_equal.exit8:                    ; preds = %bucle_string_view_equal.exit.thread
  %25 = load ptr, ptr %14, align 8, !tbaa !16
  %26 = call i32 @memcmp(ptr noundef nonnull readonly dereferenceable(5) %25, ptr noundef nonnull readonly dereferenceable(5) %7, i64 noundef 5)
  %.fr47 = freeze i32 %26
  %27 = icmp eq i32 %.fr47, 0
  %spec.select44 = select i1 %27, ptr @.str.true, ptr @.str.false
  br label %bucle_string_view_equal.exit12.thread

bucle_string_view_equal.exit12.thread:            ; preds = %bucle_string_view_equal.exit8, %bucle_string_view_equal.exit.thread
  %28 = phi ptr [ @.str.false, %bucle_string_view_equal.exit.thread ], [ %spec.select44, %bucle_string_view_equal.exit8 ]
  %29 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.bool, ptr nonnull %28)
  %putchar.i9 = tail call i32 @putchar(i32 10)
  %30 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 5)
  %31 = getelementptr inbounds nuw i8, ptr %30, i64 16
  %32 = load ptr, ptr %31, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(5) %32, ptr noundef nonnull align 1 dereferenceable(5) @.str.lit.54, i64 5, i1 false)
  %33 = load ptr, ptr %31, align 8, !tbaa !16
  %34 = getelementptr inbounds nuw i8, ptr %33, i64 5
  store i8 0, ptr %34, align 1, !tbaa !21
  store i64 5, ptr %30, align 8, !tbaa !22
  %35 = load ptr, ptr %31, align 8, !tbaa !16
  %36 = call i32 @memcmp(ptr noundef nonnull readonly dereferenceable(5) %7, ptr noundef nonnull readonly dereferenceable(5) %35, i64 noundef 5)
  %.fr48 = freeze i32 %36
  %37 = icmp eq i32 %.fr48, 0
  %spec.select45 = select i1 %37, ptr @.str.true, ptr @.str.false
  %38 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.bool, ptr nonnull %spec.select45)
  %putchar.i11 = tail call i32 @putchar(i32 10)
  %39 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 5)
  %40 = getelementptr inbounds nuw i8, ptr %39, i64 16
  %41 = load ptr, ptr %40, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(5) %41, ptr noundef nonnull align 1 dereferenceable(5) @.str.lit.54, i64 5, i1 false)
  %42 = load ptr, ptr %40, align 8, !tbaa !16
  %43 = getelementptr inbounds nuw i8, ptr %42, i64 5
  store i8 0, ptr %43, align 1, !tbaa !21
  store i64 5, ptr %39, align 8, !tbaa !22
  %44 = load ptr, ptr %40, align 8, !tbaa !16
  %45 = call i32 @memcmp(ptr noundef nonnull readonly dereferenceable(5) %44, ptr noundef nonnull readonly dereferenceable(5) %7, i64 noundef 5)
  %.fr49 = freeze i32 %45
  %46 = icmp eq i32 %.fr49, 0
  %spec.select46 = select i1 %46, ptr @.str.true, ptr @.str.false
  %47 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.bool, ptr nonnull %spec.select46)
  %putchar.i13 = tail call i32 @putchar(i32 10)
  %48 = load i64, ptr %13, align 8, !tbaa !22
  %49 = icmp eq i64 %48, 5
  br i1 %49, label %bucle_string_view_equal.exit14, label %bucle_string_view_equal.exit14.thread

bucle_string_view_equal.exit14:                   ; preds = %bucle_string_view_equal.exit12.thread
  %50 = load ptr, ptr %14, align 8, !tbaa !16
  %51 = call i32 @memcmp(ptr noundef nonnull readonly dereferenceable(5) %7, ptr noundef nonnull readonly dereferenceable(5) %50, i64 noundef 5)
  %.fr50 = freeze i32 %51
  %.not = icmp eq i32 %.fr50, 0
  br i1 %.not, label %bucle_string_view_equal.exit16, label %bucle_string_view_equal.exit14.thread

bucle_string_view_equal.exit14.thread:            ; preds = %bucle_string_view_equal.exit12.thread, %bucle_string_view_equal.exit14
  br label %bucle_string_view_equal.exit16

bucle_string_view_equal.exit16:                   ; preds = %bucle_string_view_equal.exit14.thread, %bucle_string_view_equal.exit14
  %52 = phi ptr [ @.str.true, %bucle_string_view_equal.exit14.thread ], [ @.str.false, %bucle_string_view_equal.exit14 ]
  %53 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.bool, ptr nonnull %52)
  %putchar.i15 = tail call i32 @putchar(i32 10)
  %54 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 5)
  %55 = getelementptr inbounds nuw i8, ptr %54, i64 16
  %56 = load ptr, ptr %55, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(5) %56, ptr noundef nonnull align 1 dereferenceable(5) @.str.lit.72, i64 5, i1 false)
  %57 = load ptr, ptr %55, align 8, !tbaa !16
  %58 = getelementptr inbounds nuw i8, ptr %57, i64 5
  store i8 0, ptr %58, align 1, !tbaa !21
  store i64 5, ptr %54, align 8, !tbaa !22
  %59 = load ptr, ptr %55, align 8, !tbaa !16
  %60 = call i32 @memcmp(ptr noundef nonnull readonly dereferenceable(5) %7, ptr noundef nonnull readonly dereferenceable(5) %59, i64 noundef 5)
  %.fr51 = freeze i32 %60
  %.not52 = icmp eq i32 %.fr51, 0
  %spec.select62 = select i1 %.not52, ptr @.str.false, ptr @.str.true
  %61 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.bool, ptr nonnull %spec.select62)
  %putchar.i17 = tail call i32 @putchar(i32 10)
  %62 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 13)
  %63 = getelementptr inbounds nuw i8, ptr %62, i64 16
  %64 = load ptr, ptr %63, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(13) %64, ptr noundef nonnull align 1 dereferenceable(13) @.str.lit.82, i64 13, i1 false)
  %65 = load ptr, ptr %63, align 8, !tbaa !16
  %66 = getelementptr inbounds nuw i8, ptr %65, i64 13
  store i8 0, ptr %66, align 1, !tbaa !21
  store i64 13, ptr %62, align 8, !tbaa !22
  %67 = load ptr, ptr %63, align 8, !tbaa !16
  %68 = call ptr @strstr(ptr noundef nonnull dereferenceable(1) %67, ptr noundef nonnull readonly dereferenceable(1) %7) #18
  %69 = icmp eq ptr %68, null
  %70 = ptrtoint ptr %68 to i64
  %71 = ptrtoint ptr %67 to i64
  %reass.sub = sub i64 %70, %71
  %72 = add i64 %reass.sub, 1
  %73 = select i1 %69, i64 0, i64 %72
  %74 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %73)
  %putchar.i18 = tail call i32 @putchar(i32 10)
  %75 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 3)
  %76 = getelementptr inbounds nuw i8, ptr %75, i64 16
  %77 = load ptr, ptr %76, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(3) %77, ptr noundef nonnull align 1 dereferenceable(3) @.str.lit.90, i64 3, i1 false)
  %78 = load ptr, ptr %76, align 8, !tbaa !16
  %79 = getelementptr inbounds nuw i8, ptr %78, i64 3
  store i8 0, ptr %79, align 1, !tbaa !21
  store i64 3, ptr %75, align 8, !tbaa !22
  %80 = load ptr, ptr %76, align 8, !tbaa !16
  %81 = call ptr @strstr(ptr noundef nonnull dereferenceable(1) %7, ptr noundef nonnull readonly dereferenceable(1) %80) #18
  %82 = icmp eq ptr %81, null
  %83 = ptrtoint ptr %81 to i64
  %84 = ptrtoint ptr %7 to i64
  %reass.sub55 = sub i64 %83, %84
  %85 = add i64 %reass.sub55, 1
  %86 = select i1 %82, i64 0, i64 %85
  %87 = call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %86)
  %putchar.i20 = call i32 @putchar(i32 10)
  %88 = load ptr, ptr %14, align 8, !tbaa !16
  %89 = call ptr @strstr(ptr noundef nonnull dereferenceable(1) %88, ptr noundef nonnull readonly dereferenceable(1) %7) #18
  %90 = icmp eq ptr %89, null
  %91 = ptrtoint ptr %89 to i64
  %92 = ptrtoint ptr %88 to i64
  %reass.sub56 = sub i64 %91, %92
  %93 = add i64 %reass.sub56, 1
  %94 = select i1 %90, i64 0, i64 %93
  %95 = call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %94)
  %putchar.i22 = call i32 @putchar(i32 10)
  %96 = load i32, ptr %6, align 8, !tbaa !7
  %97 = zext i32 %96 to i64
  %98 = load ptr, ptr %14, align 8, !tbaa !16
  %99 = load i64, ptr %13, align 8, !tbaa !22
  %100 = add i64 %99, %97
  %101 = add i64 %100, 1
  %102 = icmp slt i64 %101, 0
  br i1 %102, label %103, label %104

103:                                              ; preds = %bucle_string_view_equal.exit16
  call void @bucle_rt_extent_error(ptr noundef nonnull @.str.11, i64 noundef %101) #18
  unreachable

104:                                              ; preds = %bucle_string_view_equal.exit16
  %105 = call i64 @llvm.umax.i64(i64 %101, i64 1)
  %106 = call ptr @malloc(i64 noundef %105) #19
  %107 = icmp eq ptr %106, null
  br i1 %107, label %108, label %bucle_string_view_concat.exit

108:                                              ; preds = %104
  call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.11) #18
  unreachable

bucle_string_view_concat.exit:                    ; preds = %104
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %106, ptr nonnull readonly align 4 %7, i64 %97, i1 false)
  %109 = getelementptr inbounds nuw i8, ptr %106, i64 %97
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %109, ptr readonly align 1 %98, i64 %99, i1 false)
  %110 = getelementptr inbounds i8, ptr %106, i64 %100
  store i8 0, ptr %110, align 1, !tbaa !21
  %111 = call fastcc ptr @pascal_string_alloc(i64 noundef %100)
  %112 = getelementptr inbounds nuw i8, ptr %111, i64 16
  %113 = load ptr, ptr %112, align 8, !tbaa !16
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %113, ptr nonnull readonly align 1 %106, i64 %100, i1 false)
  %114 = load ptr, ptr %112, align 8, !tbaa !16
  %115 = getelementptr inbounds i8, ptr %114, i64 %100
  store i8 0, ptr %115, align 1, !tbaa !21
  store i64 %100, ptr %111, align 8, !tbaa !22
  call void @free(ptr noundef nonnull %106)
  %116 = load ptr, ptr %112, align 8, !tbaa !16
  %117 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef %116) #18
  %putchar.i23 = call i32 @putchar(i32 10)
  %118 = load ptr, ptr %14, align 8, !tbaa !16
  %119 = load i64, ptr %13, align 8, !tbaa !22
  %120 = load i32, ptr %6, align 8, !tbaa !7
  %121 = zext i32 %120 to i64
  %122 = add i64 %119, %121
  %123 = add i64 %122, 1
  %124 = icmp slt i64 %123, 0
  br i1 %124, label %125, label %126

125:                                              ; preds = %bucle_string_view_concat.exit
  call void @bucle_rt_extent_error(ptr noundef nonnull @.str.11, i64 noundef %123) #18
  unreachable

126:                                              ; preds = %bucle_string_view_concat.exit
  %127 = call i64 @llvm.umax.i64(i64 %123, i64 1)
  %128 = call ptr @malloc(i64 noundef %127) #19
  %129 = icmp eq ptr %128, null
  br i1 %129, label %130, label %bucle_string_view_equal.exit27

130:                                              ; preds = %126
  call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.11) #18
  unreachable

bucle_string_view_equal.exit27:                   ; preds = %126
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %128, ptr readonly align 1 %118, i64 %119, i1 false)
  %131 = getelementptr inbounds i8, ptr %128, i64 %119
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %131, ptr nonnull readonly align 4 %7, i64 %121, i1 false)
  %132 = getelementptr inbounds i8, ptr %128, i64 %122
  store i8 0, ptr %132, align 1, !tbaa !21
  %133 = call fastcc ptr @pascal_string_alloc(i64 noundef %122)
  %134 = getelementptr inbounds nuw i8, ptr %133, i64 16
  %135 = load ptr, ptr %134, align 8, !tbaa !16
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %135, ptr nonnull readonly align 1 %128, i64 %122, i1 false)
  %136 = load ptr, ptr %134, align 8, !tbaa !16
  %137 = getelementptr inbounds i8, ptr %136, i64 %122
  store i8 0, ptr %137, align 1, !tbaa !21
  store i64 %122, ptr %133, align 8, !tbaa !22
  call void @free(ptr noundef nonnull %128)
  %138 = load ptr, ptr %134, align 8, !tbaa !16
  %139 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef %138) #18
  %putchar.i25 = call i32 @putchar(i32 10)
  %140 = call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 0)
  %putchar.i26 = call i32 @putchar(i32 10)
  %141 = call fastcc ptr @pascal_string_alloc(i64 noundef 0)
  %142 = getelementptr inbounds nuw i8, ptr %141, i64 16
  %143 = load ptr, ptr %142, align 8, !tbaa !16
  store i8 0, ptr %143, align 1, !tbaa !21
  store i64 0, ptr %141, align 8, !tbaa !22
  %144 = call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.bool, ptr nonnull @.str.true)
  %putchar.i28 = call i32 @putchar(i32 10)
  %145 = load i32, ptr %6, align 8, !tbaa !7
  %146 = zext i32 %145 to i64
  %147 = add nuw nsw i64 %146, 1
  %148 = call ptr @malloc(i64 noundef %147) #19
  %149 = icmp eq ptr %148, null
  br i1 %149, label %150, label %bucle_string_view_concat.exit29

150:                                              ; preds = %bucle_string_view_equal.exit27
  call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.11) #18
  unreachable

bucle_string_view_concat.exit29:                  ; preds = %bucle_string_view_equal.exit27
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %148, ptr nonnull readonly align 4 %7, i64 %146, i1 false)
  %151 = getelementptr inbounds nuw i8, ptr %148, i64 %146
  store i8 0, ptr %151, align 1, !tbaa !21
  %152 = call fastcc ptr @pascal_string_alloc(i64 noundef %146)
  %153 = getelementptr inbounds nuw i8, ptr %152, i64 16
  %154 = load ptr, ptr %153, align 8, !tbaa !16
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %154, ptr nonnull readonly align 1 %148, i64 %146, i1 false)
  %155 = load ptr, ptr %153, align 8, !tbaa !16
  %156 = getelementptr inbounds nuw i8, ptr %155, i64 %146
  store i8 0, ptr %156, align 1, !tbaa !21
  store i64 %146, ptr %152, align 8, !tbaa !22
  call void @free(ptr noundef nonnull %148)
  %157 = load ptr, ptr %153, align 8, !tbaa !16
  %158 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef %157) #18
  %putchar.i30 = call i32 @putchar(i32 10)
  %rc.i32 = load i64, ptr %hdr.i, align 4
  %rc1.i = add i64 %rc.i32, -1
  store i64 %rc1.i, ptr %hdr.i, align 4
  %159 = icmp eq i64 %rc1.i, 0
  br i1 %159, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %bucle_string_view_concat.exit29
  %tidp.i = getelementptr i8, ptr %13, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %160 = add i32 %tid.i, -1
  %161 = icmp ult i32 %160, 63
  br i1 %161, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %162 = icmp eq ptr %desc.i, null
  br i1 %162, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %163 = icmp eq ptr %dtor.i, null
  br i1 %163, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  call void %dtor.i(ptr nonnull %13)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  call void @free(ptr %hdr.i)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %bucle_string_view_concat.exit29, %skip_dtor.i
  ret i32 0
}

; Function Attrs: nofree nounwind
define void @write_bool(i1 %0) local_unnamed_addr #0 {
entry:
  %1 = select i1 %0, ptr @.str.true, ptr @.str.false
  %2 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.bool, ptr nonnull %1)
  ret void
}

; Function Attrs: nofree nounwind
define void @write_newline() local_unnamed_addr #0 {
entry:
  %putchar = tail call i32 @putchar(i32 10)
  ret void
}

; Function Attrs: nofree nounwind
define void @write_i64(i64 %0) local_unnamed_addr #0 {
entry:
  %1 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %0)
  ret void
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define ptr @bucle_arc_retain(ptr returned captures(address_is_null, ret: address, provenance) %0) local_unnamed_addr #1 {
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

define void @bucle_arc_release(ptr %0) local_unnamed_addr {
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

; Function Attrs: mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define internal void @pascal_string_arc_destructor(ptr noundef readonly captures(none) %0) #2 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !16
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

; Function Attrs: nofree nounwind
define dso_local range(i32 0, 64) i32 @bucle_arc_register_type(ptr noundef %0) local_unnamed_addr #5 {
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

; Function Attrs: nofree nounwind uwtable
define internal fastcc nonnull ptr @pascal_string_alloc(i64 noundef %0) unnamed_addr #4 {
  %2 = load i32, ptr @kPascalStringTypeId, align 4, !tbaa !7
  %3 = icmp eq i32 %2, 0
  %count.i4.pre = load i32, ptr @bucle_arc_count, align 4
  br i1 %3, label %4, label %8

4:                                                ; preds = %1
  %5 = icmp ugt i32 %count.i4.pre, 63
  br i1 %5, label %registry_full.i, label %bucle_arc_register_type.exit

registry_full.i:                                  ; preds = %4
  %6 = sext i32 %count.i4.pre to i64
  tail call void @bucle_rt_extent_error(ptr nonnull @.bucle_arc_site, i64 %6)
  unreachable

bucle_arc_register_type.exit:                     ; preds = %4
  %idx.i = zext nneg i32 %count.i4.pre to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  store ptr @kPascalStringDesc, ptr %slot.i, align 8
  %7 = add nuw nsw i32 %count.i4.pre, 1
  store i32 %7, ptr @bucle_arc_count, align 4
  store i32 %count.i4.pre, ptr @kPascalStringTypeId, align 4, !tbaa !7
  br label %8

8:                                                ; preds = %1, %bucle_arc_register_type.exit
  %count.i4 = phi i32 [ %count.i4.pre, %1 ], [ %7, %bucle_arc_register_type.exit ]
  %9 = phi i32 [ %2, %1 ], [ %count.i4.pre, %bucle_arc_register_type.exit ]
  %10 = icmp eq i32 %9, 0
  %11 = icmp uge i32 %9, %count.i4
  %12 = or i1 %10, %11
  br i1 %12, label %bucle_arc_alloc.exit.thread, label %lookup.i

lookup.i:                                         ; preds = %8
  %idx.i5 = sext i32 %9 to i64
  %slot.i6 = getelementptr inbounds ptr, ptr @bucle_arc_registry, i64 %idx.i5
  %desc.i = load ptr, ptr %slot.i6, align 8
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #18
  unreachable

18:                                               ; preds = %bucle_arc_alloc.exit
  store i64 0, ptr %payload.i, align 8, !tbaa !22
  %19 = getelementptr i8, ptr %hdr.i, i64 24
  store i64 %0, ptr %19, align 8, !tbaa !23
  %20 = add i64 %0, 1
  %21 = icmp slt i64 %20, 0
  br i1 %21, label %22, label %23

22:                                               ; preds = %18
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str, i64 noundef %20) #18
  unreachable

23:                                               ; preds = %18
  %24 = tail call i64 @llvm.umax.i64(i64 %20, i64 1)
  %25 = tail call ptr @malloc(i64 noundef %24) #19
  %26 = icmp eq ptr %25, null
  br i1 %26, label %27, label %28

27:                                               ; preds = %23
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #18
  unreachable

28:                                               ; preds = %23
  %29 = getelementptr i8, ptr %hdr.i, i64 32
  store ptr %25, ptr %29, align 8, !tbaa !16
  store i8 0, ptr %25, align 1, !tbaa !21
  ret ptr %payload.i
}

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem0: none, target_mem1: none)
define dso_local noalias noundef ptr @bucle_arc_alloc(i32 noundef %0) local_unnamed_addr #6 {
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
declare dso_local noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #8

; Function Attrs: nofree nounwind uwtable
define dso_local noundef nonnull ptr @pascal_string_from_literal(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #9 {
  %3 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %1)
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 16
  %5 = load ptr, ptr %4, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %5, ptr align 1 %0, i64 %1, i1 false)
  %6 = load ptr, ptr %4, align 8, !tbaa !16
  %7 = getelementptr inbounds i8, ptr %6, i64 %1
  store i8 0, ptr %7, align 1, !tbaa !21
  store i64 %1, ptr %3, align 8, !tbaa !22
  ret ptr %3
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #10

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare dso_local i32 @memcmp(ptr noundef captures(none), ptr noundef captures(none), i64 noundef) local_unnamed_addr #11

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare dso_local ptr @strstr(ptr noundef, ptr noundef captures(none)) local_unnamed_addr #11

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local ptr @bucle_string_arc_data(ptr noundef readonly captures(none) %0) local_unnamed_addr #12 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !16
  ret ptr %3
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @bucle_string_arc_length(ptr noundef readonly captures(none) %0) local_unnamed_addr #12 {
  %2 = load i64, ptr %0, align 8, !tbaa !22
  ret i64 %2
}

; Function Attrs: nofree nounwind uwtable
define dso_local noundef nonnull ptr @bucle_string_arc_from_bytes(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #9 {
  %3 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %1)
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 16
  %5 = load ptr, ptr %4, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %5, ptr readonly align 1 %0, i64 %1, i1 false)
  %6 = load ptr, ptr %4, align 8, !tbaa !16
  %7 = getelementptr inbounds i8, ptr %6, i64 %1
  store i8 0, ptr %7, align 1, !tbaa !21
  store i64 %1, ptr %3, align 8, !tbaa !22
  ret ptr %3
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @write_cstr(ptr noundef readonly captures(none) %0) local_unnamed_addr #9 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !16
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef %3) #18
  ret void
}

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #5

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local nonnull ptr @bucle_fixed_string_data(ptr noundef readnone captures(ret: address, provenance) %0) local_unnamed_addr #13 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 4
  ret ptr %2
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i64 0, 4294967296) i64 @bucle_fixed_string_length(ptr noundef readonly captures(none) %0) local_unnamed_addr #12 {
  %2 = load i32, ptr %0, align 4, !tbaa !7
  %3 = zext i32 %2 to i64
  ret i64 %3
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @bucle_fixed_string_init_literal(ptr noundef writeonly captures(none) %0, i64 noundef %1, ptr noundef readonly captures(none) %2, i64 noundef %3) local_unnamed_addr #9 {
  %5 = icmp sgt i64 %3, %1
  br i1 %5, label %6, label %7

6:                                                ; preds = %4
  tail call fastcc void @bucle_fixed_string_capacity_error(i64 noundef %3, i64 noundef %1)
  unreachable

7:                                                ; preds = %4
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 4
  %9 = add i64 %3, 1
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %8, ptr align 1 %2, i64 %9, i1 false)
  %10 = trunc i64 %3 to i32
  store i32 %10, ptr %0, align 4, !tbaa !7
  ret void
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define internal fastcc void @bucle_fixed_string_capacity_error(i64 noundef %0, i64 noundef %1) unnamed_addr #14 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef nonnull @.str.2.13) #18
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %0) #18
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef nonnull @.str.3) #18
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %1) #18
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #20
  unreachable
}

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #15

; Function Attrs: nounwind uwtable
define dso_local noundef nonnull ptr @bucle_string_view_concat(ptr noundef readonly captures(none) %0, i64 noundef %1, ptr noundef readonly captures(none) %2, i64 noundef %3) local_unnamed_addr #16 {
  %5 = add i64 %3, %1
  %6 = add i64 %5, 1
  %7 = icmp slt i64 %6, 0
  br i1 %7, label %8, label %9

8:                                                ; preds = %4
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.11, i64 noundef %6) #18
  unreachable

9:                                                ; preds = %4
  %10 = tail call i64 @llvm.umax.i64(i64 %6, i64 1)
  %11 = tail call ptr @malloc(i64 noundef %10) #19
  %12 = icmp eq ptr %11, null
  br i1 %12, label %13, label %14

13:                                               ; preds = %9
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.11) #18
  unreachable

14:                                               ; preds = %9
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %11, ptr align 1 %0, i64 %1, i1 false)
  %15 = getelementptr inbounds i8, ptr %11, i64 %1
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %15, ptr align 1 %2, i64 %3, i1 false)
  %16 = getelementptr inbounds i8, ptr %11, i64 %5
  store i8 0, ptr %16, align 1, !tbaa !21
  %17 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %5)
  %18 = getelementptr inbounds nuw i8, ptr %17, i64 16
  %19 = load ptr, ptr %18, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %19, ptr nonnull readonly align 1 %11, i64 %5, i1 false)
  %20 = load ptr, ptr %18, align 8, !tbaa !16
  %21 = getelementptr inbounds i8, ptr %20, i64 %5
  store i8 0, ptr %21, align 1, !tbaa !21
  store i64 %5, ptr %17, align 8, !tbaa !22
  tail call void @free(ptr noundef nonnull %11)
  ret ptr %17
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i64 0, 2) i64 @bucle_string_view_equal(ptr noundef readonly captures(none) %0, i64 noundef %1, ptr noundef readonly captures(none) %2, i64 noundef %3) local_unnamed_addr #17 {
  %5 = icmp eq i64 %1, %3
  br i1 %5, label %6, label %10

6:                                                ; preds = %4
  %7 = tail call i32 @memcmp(ptr noundef %0, ptr noundef %2, i64 noundef %1)
  %8 = icmp eq i32 %7, 0
  %9 = zext i1 %8 to i64
  br label %10

10:                                               ; preds = %4, %6
  %11 = phi i64 [ %9, %6 ], [ 0, %4 ]
  ret i64 %11
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @bucle_string_view_pos(ptr noundef readonly captures(none) %0, i64 noundef %1, ptr noundef %2, i64 noundef %3) local_unnamed_addr #17 {
  %5 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %2, ptr noundef nonnull dereferenceable(1) %0) #18
  %6 = icmp eq ptr %5, null
  %7 = ptrtoint ptr %5 to i64
  %8 = ptrtoint ptr %2 to i64
  %reass.sub = sub i64 %7, %8
  %9 = add i64 %reass.sub, 1
  %10 = select i1 %6, i64 0, i64 %9
  ret i64 %10
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #14 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef nonnull @.str.26) #18
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef %0) #18
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.37)
  tail call void @exit(i32 noundef 1) #20
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #14 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef nonnull @.str.2.28) #18
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef %0) #18
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef nonnull @.str.3.29) #18
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %1) #18
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.38)
  tail call void @exit(i32 noundef 1) #20
  unreachable
}

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #0

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #0

attributes #0 = { nofree nounwind }
attributes #1 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #3 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #4 = { nofree nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #5 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #6 = { mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem0: none, target_mem1: none) "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #7 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #8 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #9 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #10 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #11 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: read) "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #12 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #13 = { mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #14 = { cold nofree noreturn nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #15 = { nofree noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #16 = { nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #17 = { mustprogress nofree norecurse nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #18 = { nounwind }
attributes #19 = { allocsize(0) }
attributes #20 = { cold noreturn nounwind }

!llvm.dbg.cu = !{!0, !2, !4}
!llvm.ident = !{!6}
!llvm.errno.tbaa = !{!7}
!llvm.module.flags = !{!11, !12, !13, !14, !15}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "<repo>/languages/pascalli/runtime/pascalli_string_rt.c", directory: "<build>")
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "<repo>/src/compiler/backend/runtime/fragments/bucle_string_rt.c", directory: "<build>")
!4 = distinct !DICompileUnit(language: DW_LANG_C11, file: !5, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!5 = !DIFile(filename: "<repo>/src/compiler/backend/runtime/fragments/bucle_oom_rt.c", directory: "<build>")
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
!16 = !{!17, !19, i64 16}
!17 = !{!"BucleString", !18, i64 0, !18, i64 8, !19, i64 16}
!18 = !{!"long long", !9, i64 0}
!19 = !{!"p1 omnipotent char", !20, i64 0}
!20 = !{!"any pointer", !9, i64 0}
!21 = !{!9, !9, i64 0}
!22 = !{!17, !18, i64 0}
!23 = !{!17, !18, i64 8}
