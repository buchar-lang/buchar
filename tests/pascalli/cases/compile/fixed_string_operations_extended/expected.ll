; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@.str.lit.24 = private unnamed_addr constant [6 x i8] c"alpha\00", align 1
@.str.lit.106 = private unnamed_addr constant [4 x i8] c"abc\00", align 1
@kPascalStringTypeId = internal unnamed_addr global i32 0, align 4
@kPascalStringDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str, i64 24, ptr @pascal_string_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str = private unnamed_addr constant [7 x i8] c"string\00", align 1
@.str.1 = private unnamed_addr constant [14 x i8] c"string.insert\00", align 1
@.str.15 = private unnamed_addr constant [14 x i8] c"string.concat\00", align 1
@.str.1.16 = private unnamed_addr constant [20 x i8] c"fixed string.insert\00", align 1
@.str.2.17 = private unnamed_addr constant [55 x i8] c"runtime error: fixed-string capacity exceeded (length=\00", align 1
@.str.3 = private unnamed_addr constant [12 x i8] c", capacity=\00", align 1
@.str.40 = private unnamed_addr constant [34 x i8] c"runtime error: out of memory in '\00", align 1
@.str.2.42 = private unnamed_addr constant [17 x i8] c"runtime error: '\00", align 1
@.str.3.43 = private unnamed_addr constant [15 x i8] c"' cannot hold \00", align 1
@.fmt.i64 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@.fmt.bool = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@.str.true = private unnamed_addr constant [5 x i8] c"true\00", align 1
@.str.false = private unnamed_addr constant [6 x i8] c"false\00", align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat
@.bucle_arc_site = private unnamed_addr constant [18 x i8] c"ARC type registry\00", align 1
@str = private unnamed_addr constant [2 x i8] c")\00", align 1
@str.51 = private unnamed_addr constant [2 x i8] c"'\00", align 1
@str.52 = private unnamed_addr constant [10 x i8] c" elements\00", align 1

define noundef i32 @main() local_unnamed_addr {
entry:
  %0 = load i32, ptr @kPascalStringTypeId, align 4, !tbaa !7
  %1 = icmp eq i32 %0, 0
  br i1 %1, label %2, label %pascal_strings_init.exit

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
  br label %pascal_strings_init.exit

pascal_strings_init.exit:                         ; preds = %entry, %bucle_arc_register_type.exit.i
  %6 = alloca { i32, [33 x i8] }, align 8
  %7 = getelementptr inbounds nuw i8, ptr %6, i64 4
  %8 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 5)
  %9 = getelementptr inbounds nuw i8, ptr %8, i64 16
  %10 = load ptr, ptr %9, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(5) %10, ptr noundef nonnull align 1 dereferenceable(5) @.str.lit.24, i64 5, i1 false)
  %11 = load ptr, ptr %9, align 8, !tbaa !16
  %12 = getelementptr inbounds nuw i8, ptr %11, i64 5
  store i8 0, ptr %12, align 1, !tbaa !21
  store i64 5, ptr %8, align 8, !tbaa !22
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(6) %7, ptr noundef nonnull align 1 dereferenceable(6) @.str.lit.24, i64 6, i1 false)
  store i32 5, ptr %6, align 8, !tbaa !7
  %13 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 5)
  %14 = getelementptr inbounds nuw i8, ptr %13, i64 16
  %15 = load ptr, ptr %14, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(5) %15, ptr noundef nonnull align 1 dereferenceable(5) @.str.lit.24, i64 5, i1 false)
  %16 = load ptr, ptr %14, align 8, !tbaa !16
  %17 = getelementptr inbounds nuw i8, ptr %16, i64 5
  store i8 0, ptr %17, align 1, !tbaa !21
  store i64 5, ptr %13, align 8, !tbaa !22
  %hdr.i = getelementptr i8, ptr %13, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 8
  %18 = add i64 %rc.i, 1
  store i64 %18, ptr %hdr.i, align 8
  %19 = load i32, ptr %6, align 8, !tbaa !7
  %20 = zext i32 %19 to i64
  %21 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %20)
  %putchar.i = tail call i32 @putchar(i32 10)
  %22 = load i64, ptr %13, align 8, !tbaa !22
  %23 = icmp eq i64 %22, %20
  br i1 %23, label %bucle_string_view_equal.exit, label %bucle_string_view_equal.exit.thread

bucle_string_view_equal.exit:                     ; preds = %pascal_strings_init.exit
  %24 = load ptr, ptr %14, align 8, !tbaa !16
  %25 = call i32 @memcmp(ptr noundef nonnull readonly %7, ptr noundef readonly %24, i64 noundef %20)
  %.fr = freeze i32 %25
  %26 = icmp eq i32 %.fr, 0
  %spec.select = select i1 %26, ptr @.str.true, ptr @.str.false
  br label %bucle_string_view_equal.exit.thread

bucle_string_view_equal.exit.thread:              ; preds = %bucle_string_view_equal.exit, %pascal_strings_init.exit
  %27 = phi ptr [ @.str.false, %pascal_strings_init.exit ], [ %spec.select, %bucle_string_view_equal.exit ]
  %28 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.bool, ptr nonnull %27)
  %putchar.i20 = tail call i32 @putchar(i32 10)
  %29 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 4)
  %30 = getelementptr inbounds nuw i8, ptr %29, i64 16
  %31 = load ptr, ptr %30, align 8, !tbaa !16
  store i32 1635018082, ptr %31, align 1
  %32 = load ptr, ptr %30, align 8, !tbaa !16
  %33 = getelementptr inbounds nuw i8, ptr %32, i64 4
  store i8 0, ptr %33, align 1, !tbaa !21
  store i64 4, ptr %29, align 8, !tbaa !22
  %34 = load i32, ptr %6, align 8, !tbaa !7
  %35 = icmp eq i32 %34, 4
  br i1 %35, label %bucle_string_view_equal.exit21, label %bucle_string_view_equal.exit21.thread

bucle_string_view_equal.exit21:                   ; preds = %bucle_string_view_equal.exit.thread
  %36 = load ptr, ptr %30, align 8, !tbaa !16
  %37 = call i32 @memcmp(ptr noundef nonnull readonly dereferenceable(4) %7, ptr noundef nonnull readonly dereferenceable(4) %36, i64 noundef 4)
  %.fr127 = freeze i32 %37
  %.not = icmp eq i32 %.fr127, 0
  br i1 %.not, label %38, label %bucle_string_view_equal.exit21.thread

bucle_string_view_equal.exit21.thread:            ; preds = %bucle_string_view_equal.exit.thread, %bucle_string_view_equal.exit21
  br label %38

38:                                               ; preds = %bucle_string_view_equal.exit21.thread, %bucle_string_view_equal.exit21
  %39 = phi ptr [ @.str.true, %bucle_string_view_equal.exit21.thread ], [ @.str.false, %bucle_string_view_equal.exit21 ]
  %40 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.bool, ptr nonnull %39)
  %putchar.i22 = tail call i32 @putchar(i32 10)
  %41 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 2)
  %42 = getelementptr inbounds nuw i8, ptr %41, i64 16
  %43 = load ptr, ptr %42, align 8, !tbaa !16
  store i16 26736, ptr %43, align 1
  %44 = load ptr, ptr %42, align 8, !tbaa !16
  %45 = getelementptr inbounds nuw i8, ptr %44, i64 2
  store i8 0, ptr %45, align 1, !tbaa !21
  store i64 2, ptr %41, align 8, !tbaa !22
  %46 = load ptr, ptr %42, align 8, !tbaa !16
  %47 = call ptr @strstr(ptr noundef nonnull dereferenceable(1) %7, ptr noundef nonnull readonly dereferenceable(1) %46) #21
  %48 = icmp eq ptr %47, null
  %49 = ptrtoint ptr %47 to i64
  %50 = ptrtoint ptr %7 to i64
  %reass.sub = sub i64 %49, %50
  %51 = add i64 %reass.sub, 1
  %52 = select i1 %48, i64 0, i64 %51
  %53 = call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %52)
  %putchar.i23 = call i32 @putchar(i32 10)
  %54 = call fastcc ptr @pascal_string_alloc(i64 noundef 2)
  %55 = getelementptr inbounds nuw i8, ptr %54, i64 16
  %56 = load ptr, ptr %55, align 8, !tbaa !16
  store i16 30765, ptr %56, align 1
  %57 = load ptr, ptr %55, align 8, !tbaa !16
  %58 = getelementptr inbounds nuw i8, ptr %57, i64 2
  store i8 0, ptr %58, align 1, !tbaa !21
  store i64 2, ptr %54, align 8, !tbaa !22
  %59 = load i32, ptr %6, align 8, !tbaa !7
  %60 = zext i32 %59 to i64
  %61 = load ptr, ptr %55, align 8, !tbaa !16
  %62 = add nuw nsw i64 %60, 3
  %63 = call ptr @malloc(i64 noundef %62) #22
  %64 = icmp eq ptr %63, null
  br i1 %64, label %65, label %bucle_string_view_concat.exit

65:                                               ; preds = %38
  call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.15) #21
  unreachable

bucle_string_view_concat.exit:                    ; preds = %38
  %66 = add nuw nsw i64 %60, 2
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %63, ptr nonnull readonly align 4 %7, i64 %60, i1 false)
  %67 = getelementptr inbounds nuw i8, ptr %63, i64 %60
  %68 = load i16, ptr %61, align 1
  store i16 %68, ptr %67, align 1
  %69 = getelementptr inbounds nuw i8, ptr %63, i64 %66
  store i8 0, ptr %69, align 1, !tbaa !21
  %70 = call fastcc ptr @pascal_string_alloc(i64 noundef %66)
  %71 = getelementptr inbounds nuw i8, ptr %70, i64 16
  %72 = load ptr, ptr %71, align 8, !tbaa !16
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(1) %72, ptr noundef nonnull readonly align 1 dereferenceable(1) %63, i64 %66, i1 false)
  %73 = load ptr, ptr %71, align 8, !tbaa !16
  %74 = getelementptr inbounds nuw i8, ptr %73, i64 %66
  store i8 0, ptr %74, align 1, !tbaa !21
  store i64 %66, ptr %70, align 8, !tbaa !22
  call void @free(ptr noundef nonnull %63)
  %hdr.i24 = getelementptr i8, ptr %70, i64 -16
  %rc.i25 = load i64, ptr %hdr.i24, align 8
  %75 = add i64 %rc.i25, 1
  store i64 %75, ptr %hdr.i24, align 8
  %76 = load ptr, ptr %71, align 8, !tbaa !16
  %77 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef %76) #21
  %putchar.i26 = call i32 @putchar(i32 10)
  %78 = load i32, ptr %6, align 8, !tbaa !7
  %79 = zext i32 %78 to i64
  %80 = icmp ne i32 %78, 0
  %81 = zext i1 %80 to i64
  %82 = sub nsw i64 %79, %81
  %83 = call i64 @llvm.umin.i64(i64 %82, i64 3)
  %84 = getelementptr inbounds nuw i8, ptr %7, i64 %81
  %85 = call fastcc ptr @pascal_string_alloc(i64 noundef %83)
  %86 = getelementptr inbounds nuw i8, ptr %85, i64 16
  %87 = load ptr, ptr %86, align 8, !tbaa !16
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %87, ptr nonnull readonly align 1 %84, i64 %83, i1 false)
  %88 = load ptr, ptr %86, align 8, !tbaa !16
  %89 = getelementptr inbounds nuw i8, ptr %88, i64 %83
  store i8 0, ptr %89, align 1, !tbaa !21
  store i64 %83, ptr %85, align 8, !tbaa !22
  %hdr.i27 = getelementptr i8, ptr %85, i64 -16
  %rc.i28 = load i64, ptr %hdr.i27, align 8
  %90 = add i64 %rc.i28, 1
  store i64 %90, ptr %hdr.i27, align 8
  %91 = load ptr, ptr %86, align 8, !tbaa !16
  %92 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef %91) #21
  %putchar.i29 = call i32 @putchar(i32 10)
  %93 = call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %94 = getelementptr inbounds nuw i8, ptr %93, i64 16
  %95 = load ptr, ptr %94, align 8, !tbaa !16
  store i8 33, ptr %95, align 1
  %96 = load ptr, ptr %94, align 8, !tbaa !16
  %97 = getelementptr inbounds nuw i8, ptr %96, i64 1
  store i8 0, ptr %97, align 1, !tbaa !21
  store i64 1, ptr %93, align 8, !tbaa !22
  %98 = load i32, ptr %6, align 8, !tbaa !7
  %99 = zext i32 %98 to i64
  %100 = add nuw nsw i64 %99, 1
  %101 = icmp ugt i32 %98, 31
  br i1 %101, label %102, label %103

102:                                              ; preds = %bucle_string_view_concat.exit
  call fastcc void @bucle_fixed_string_capacity_error(i64 noundef %100, i64 noundef 32)
  unreachable

103:                                              ; preds = %bucle_string_view_concat.exit
  %104 = load ptr, ptr %94, align 8, !tbaa !16
  %105 = call i64 @llvm.umin.i64(i64 %100, i64 3)
  %106 = load i8, ptr %104, align 1
  %107 = getelementptr i8, ptr %7, i64 %105
  %108 = getelementptr i8, ptr %107, i64 -1
  %109 = add nuw nsw i64 %99, 2
  %110 = sub nsw i64 %109, %105
  call void @llvm.memmove.p0.p0.i64(ptr nonnull align 1 %107, ptr align 1 %108, i64 %110, i1 false)
  store i8 %106, ptr %108, align 1
  %111 = trunc nuw nsw i64 %100 to i32
  store i32 %111, ptr %6, align 8, !tbaa !7
  %112 = call fastcc ptr @pascal_string_alloc(i64 noundef 0)
  %113 = getelementptr inbounds nuw i8, ptr %112, i64 16
  %114 = load ptr, ptr %113, align 8, !tbaa !16
  store i8 0, ptr %114, align 1, !tbaa !21
  store i64 0, ptr %112, align 8, !tbaa !22
  %115 = load i32, ptr %6, align 8, !tbaa !7
  %116 = zext i32 %115 to i64
  %117 = add nuw nsw i64 %116, 1
  %118 = call ptr @malloc(i64 noundef %117) #22
  %119 = icmp eq ptr %118, null
  br i1 %119, label %120, label %bucle_string_view_concat.exit30

120:                                              ; preds = %103
  call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.15) #21
  unreachable

bucle_string_view_concat.exit30:                  ; preds = %103
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %118, ptr nonnull readonly align 4 %7, i64 %116, i1 false)
  %121 = getelementptr inbounds nuw i8, ptr %118, i64 %116
  store i8 0, ptr %121, align 1, !tbaa !21
  %122 = call fastcc ptr @pascal_string_alloc(i64 noundef %116)
  %123 = getelementptr inbounds nuw i8, ptr %122, i64 16
  %124 = load ptr, ptr %123, align 8, !tbaa !16
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %124, ptr nonnull readonly align 1 %118, i64 %116, i1 false)
  %125 = load ptr, ptr %123, align 8, !tbaa !16
  %126 = getelementptr inbounds nuw i8, ptr %125, i64 %116
  store i8 0, ptr %126, align 1, !tbaa !21
  store i64 %116, ptr %122, align 8, !tbaa !22
  call void @free(ptr noundef nonnull %118)
  %127 = load ptr, ptr %123, align 8, !tbaa !16
  %128 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef %127) #21
  %putchar.i31 = call i32 @putchar(i32 10)
  %129 = load i32, ptr %6, align 8, !tbaa !7
  %130 = icmp ult i32 %129, 2
  br i1 %130, label %140, label %131

131:                                              ; preds = %bucle_string_view_concat.exit30
  %132 = zext i32 %129 to i64
  %133 = add nsw i64 %132, -1
  %134 = call i64 @llvm.umin.i64(i64 %133, i64 2)
  %135 = getelementptr inbounds nuw i8, ptr %6, i64 5
  %136 = getelementptr inbounds nuw i8, ptr %135, i64 %134
  %137 = sub nuw nsw i64 %132, %134
  call void @llvm.memmove.p0.p0.i64(ptr nonnull align 1 %135, ptr nonnull align 1 %136, i64 %137, i1 false)
  %138 = trunc nuw nsw i64 %134 to i32
  %139 = sub nuw i32 %129, %138
  store i32 %139, ptr %6, align 8, !tbaa !7
  br label %140

140:                                              ; preds = %131, %bucle_string_view_concat.exit30
  %141 = call fastcc ptr @pascal_string_alloc(i64 noundef 0)
  %142 = getelementptr inbounds nuw i8, ptr %141, i64 16
  %143 = load ptr, ptr %142, align 8, !tbaa !16
  store i8 0, ptr %143, align 1, !tbaa !21
  store i64 0, ptr %141, align 8, !tbaa !22
  %144 = load i32, ptr %6, align 8, !tbaa !7
  %145 = zext i32 %144 to i64
  %146 = add nuw nsw i64 %145, 1
  %147 = call ptr @malloc(i64 noundef %146) #22
  %148 = icmp eq ptr %147, null
  br i1 %148, label %149, label %bucle_string_view_concat.exit32

149:                                              ; preds = %140
  call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.15) #21
  unreachable

bucle_string_view_concat.exit32:                  ; preds = %140
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %147, ptr nonnull readonly align 4 %7, i64 %145, i1 false)
  %150 = getelementptr inbounds nuw i8, ptr %147, i64 %145
  store i8 0, ptr %150, align 1, !tbaa !21
  %151 = call fastcc ptr @pascal_string_alloc(i64 noundef %145)
  %152 = getelementptr inbounds nuw i8, ptr %151, i64 16
  %153 = load ptr, ptr %152, align 8, !tbaa !16
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %153, ptr nonnull readonly align 1 %147, i64 %145, i1 false)
  %154 = load ptr, ptr %152, align 8, !tbaa !16
  %155 = getelementptr inbounds nuw i8, ptr %154, i64 %145
  store i8 0, ptr %155, align 1, !tbaa !21
  store i64 %145, ptr %151, align 8, !tbaa !22
  call void @free(ptr noundef nonnull %147)
  %156 = load ptr, ptr %152, align 8, !tbaa !16
  %157 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef %156) #21
  %putchar.i33 = call i32 @putchar(i32 10)
  %158 = call fastcc ptr @pascal_string_alloc(i64 noundef 3)
  %159 = getelementptr inbounds nuw i8, ptr %158, i64 16
  %160 = load ptr, ptr %159, align 8, !tbaa !16
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(3) %160, ptr noundef nonnull align 1 dereferenceable(3) @.str.lit.106, i64 3, i1 false)
  %161 = load ptr, ptr %159, align 8, !tbaa !16
  %162 = getelementptr inbounds nuw i8, ptr %161, i64 3
  store i8 0, ptr %162, align 1, !tbaa !21
  store i64 3, ptr %158, align 8, !tbaa !22
  %hdr.i34 = getelementptr i8, ptr %158, i64 -16
  %rc.i35 = load i64, ptr %hdr.i34, align 8
  %163 = add i64 %rc.i35, 1
  store i64 %163, ptr %hdr.i34, align 8
  %164 = load i32, ptr %6, align 8, !tbaa !7
  %165 = zext i32 %164 to i64
  %166 = call fastcc ptr @pascal_string_alloc(i64 noundef %165)
  %167 = getelementptr inbounds nuw i8, ptr %166, i64 16
  %168 = load ptr, ptr %167, align 8, !tbaa !16
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %168, ptr nonnull readonly align 4 %7, i64 %165, i1 false)
  %169 = load ptr, ptr %167, align 8, !tbaa !16
  %170 = getelementptr inbounds nuw i8, ptr %169, i64 %165
  store i8 0, ptr %170, align 1, !tbaa !21
  store i64 %165, ptr %166, align 8, !tbaa !22
  %171 = icmp eq i32 %164, 0
  br i1 %171, label %pascal_string_insert.exit, label %172

172:                                              ; preds = %bucle_string_view_concat.exit32
  %173 = load i64, ptr %158, align 8, !tbaa !22
  %174 = add i64 %173, %165
  %175 = call i64 @llvm.smin.i64(i64 %173, i64 1)
  %176 = getelementptr inbounds nuw i8, ptr %158, i64 8
  %177 = load i64, ptr %176, align 8, !tbaa !23
  %178 = icmp slt i64 %174, %177
  br i1 %178, label %179, label %181

179:                                              ; preds = %172
  %180 = load ptr, ptr %159, align 8, !tbaa !16
  br label %192

181:                                              ; preds = %172
  %182 = add i64 %174, 16
  %183 = icmp slt i64 %182, 0
  br i1 %183, label %184, label %185

184:                                              ; preds = %181
  call void @bucle_rt_extent_error(ptr noundef nonnull @.str.1, i64 noundef %182) #21
  unreachable

185:                                              ; preds = %181
  %186 = load ptr, ptr %159, align 8, !tbaa !16
  %187 = call i64 @llvm.umax.i64(i64 %182, i64 1)
  %188 = call ptr @realloc(ptr noundef %186, i64 noundef %187) #23
  %189 = icmp eq ptr %188, null
  br i1 %189, label %190, label %191

190:                                              ; preds = %185
  call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.1) #21
  unreachable

191:                                              ; preds = %185
  store ptr %188, ptr %159, align 8, !tbaa !16
  store i64 %182, ptr %176, align 8, !tbaa !23
  br label %192

192:                                              ; preds = %191, %179
  %193 = phi ptr [ %180, %179 ], [ %188, %191 ]
  %194 = getelementptr inbounds i8, ptr %193, i64 %175
  %195 = getelementptr inbounds nuw i8, ptr %194, i64 %165
  %196 = sub i64 %173, %175
  call void @llvm.memmove.p0.p0.i64(ptr nonnull align 1 %195, ptr align 1 %194, i64 %196, i1 false)
  %197 = load ptr, ptr %159, align 8, !tbaa !16
  %198 = getelementptr inbounds i8, ptr %197, i64 %175
  %199 = load ptr, ptr %167, align 8, !tbaa !16
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %198, ptr align 1 %199, i64 %165, i1 false)
  %200 = load ptr, ptr %159, align 8, !tbaa !16
  %201 = getelementptr inbounds i8, ptr %200, i64 %174
  store i8 0, ptr %201, align 1, !tbaa !21
  store i64 %174, ptr %158, align 8, !tbaa !22
  br label %pascal_string_insert.exit

pascal_string_insert.exit:                        ; preds = %bucle_string_view_concat.exit32, %192
  %hdr.i36 = getelementptr i8, ptr %166, i64 -16
  %rc.i37 = load i64, ptr %hdr.i36, align 4
  %rc1.i = add i64 %rc.i37, -1
  store i64 %rc1.i, ptr %hdr.i36, align 4
  %202 = icmp eq i64 %rc1.i, 0
  br i1 %202, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %pascal_string_insert.exit
  %tidp.i = getelementptr i8, ptr %166, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %203 = add i32 %tid.i, -1
  %204 = icmp ult i32 %203, 63
  br i1 %204, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %205 = icmp eq ptr %desc.i, null
  br i1 %205, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %206 = icmp eq ptr %dtor.i, null
  br i1 %206, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  call void %dtor.i(ptr nonnull %166)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  call void @free(ptr %hdr.i36)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %pascal_string_insert.exit, %skip_dtor.i
  %207 = load ptr, ptr %159, align 8, !tbaa !16
  %208 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef %207) #21
  %putchar.i38 = call i32 @putchar(i32 10)
  %209 = load i64, ptr %158, align 8, !tbaa !22
  %210 = icmp slt i64 %209, 2
  br i1 %210, label %221, label %211

211:                                              ; preds = %bucle_arc_release.exit
  %212 = add nsw i64 %209, -1
  %213 = call i64 @llvm.umin.i64(i64 %212, i64 4)
  %214 = sub nsw i64 %209, %213
  %215 = load ptr, ptr %159, align 8, !tbaa !16
  %216 = getelementptr inbounds nuw i8, ptr %215, i64 1
  %217 = getelementptr inbounds nuw i8, ptr %216, i64 %213
  %218 = sub nsw i64 %212, %213
  call void @llvm.memmove.p0.p0.i64(ptr nonnull align 1 %216, ptr nonnull align 1 %217, i64 %218, i1 false)
  %219 = load ptr, ptr %159, align 8, !tbaa !16
  %220 = getelementptr inbounds i8, ptr %219, i64 %214
  store i8 0, ptr %220, align 1, !tbaa !21
  store i64 %214, ptr %158, align 8, !tbaa !22
  br label %221

221:                                              ; preds = %211, %bucle_arc_release.exit
  %222 = load ptr, ptr %159, align 8, !tbaa !16
  %223 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef %222) #21
  %putchar.i39 = call i32 @putchar(i32 10)
  %224 = call fastcc ptr @pascal_string_alloc(i64 noundef 2)
  %225 = getelementptr inbounds nuw i8, ptr %224, i64 16
  %226 = load ptr, ptr %225, align 8, !tbaa !16
  store i16 25185, ptr %226, align 1
  %227 = load ptr, ptr %225, align 8, !tbaa !16
  %228 = getelementptr inbounds nuw i8, ptr %227, i64 2
  store i8 0, ptr %228, align 1, !tbaa !21
  store i64 2, ptr %224, align 8, !tbaa !22
  %hdr.i40 = getelementptr i8, ptr %224, i64 -16
  %rc.i41 = load i64, ptr %hdr.i40, align 8
  %229 = add i64 %rc.i41, 1
  store i64 %229, ptr %hdr.i40, align 8
  %230 = getelementptr inbounds nuw i8, ptr %224, i64 8
  %231 = load i64, ptr %230, align 8, !tbaa !23
  %232 = icmp sgt i64 %231, 4
  %233 = load ptr, ptr %225, align 8, !tbaa !16
  br i1 %232, label %pascal_string_insert.exit42, label %234

234:                                              ; preds = %221
  %235 = call dereferenceable_or_null(20) ptr @realloc(ptr noundef %233, i64 noundef 20) #23
  %236 = icmp eq ptr %235, null
  br i1 %236, label %237, label %238

237:                                              ; preds = %234
  call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.1) #21
  unreachable

238:                                              ; preds = %234
  store ptr %235, ptr %225, align 8, !tbaa !16
  store i64 20, ptr %230, align 8, !tbaa !23
  br label %pascal_string_insert.exit42

pascal_string_insert.exit42:                      ; preds = %221, %238
  %239 = phi ptr [ %235, %238 ], [ %233, %221 ]
  %240 = getelementptr inbounds nuw i8, ptr %239, i64 1
  %241 = getelementptr inbounds nuw i8, ptr %239, i64 3
  %242 = load i8, ptr %240, align 1
  store i8 %242, ptr %241, align 1
  %243 = load ptr, ptr %225, align 8, !tbaa !16
  %244 = getelementptr inbounds nuw i8, ptr %243, i64 1
  %245 = load i16, ptr %243, align 1
  store i16 %245, ptr %244, align 1
  %246 = load ptr, ptr %225, align 8, !tbaa !16
  %247 = getelementptr inbounds nuw i8, ptr %246, i64 4
  store i8 0, ptr %247, align 1, !tbaa !21
  store i64 4, ptr %224, align 8, !tbaa !22
  %248 = load ptr, ptr %225, align 8, !tbaa !16
  %249 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef %248) #21
  %putchar.i43 = call i32 @putchar(i32 10)
  %rc.i45 = load i64, ptr %hdr.i, align 4
  %rc1.i46 = add i64 %rc.i45, -1
  store i64 %rc1.i46, ptr %hdr.i, align 4
  %250 = icmp eq i64 %rc1.i46, 0
  br i1 %250, label %do_free.i47, label %bucle_arc_release.exit59

do_free.i47:                                      ; preds = %pascal_string_insert.exit42
  %tidp.i48 = getelementptr i8, ptr %13, i64 -8
  %tid.i49 = load i32, ptr %tidp.i48, align 4
  %251 = add i32 %tid.i49, -1
  %252 = icmp ult i32 %251, 63
  br i1 %252, label %lookup_desc.i51, label %skip_dtor.i50

lookup_desc.i51:                                  ; preds = %do_free.i47
  %idx.i52 = zext nneg i32 %tid.i49 to i64
  %slot.i53 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i52
  %desc.i54 = load ptr, ptr %slot.i53, align 8
  %253 = icmp eq ptr %desc.i54, null
  br i1 %253, label %skip_dtor.i50, label %read_dtor.i55

read_dtor.i55:                                    ; preds = %lookup_desc.i51
  %dtorp.i56 = getelementptr inbounds nuw i8, ptr %desc.i54, i64 16
  %dtor.i57 = load ptr, ptr %dtorp.i56, align 8
  %254 = icmp eq ptr %dtor.i57, null
  br i1 %254, label %skip_dtor.i50, label %call_dtor.i58

call_dtor.i58:                                    ; preds = %read_dtor.i55
  call void %dtor.i57(ptr nonnull %13)
  br label %skip_dtor.i50

skip_dtor.i50:                                    ; preds = %call_dtor.i58, %read_dtor.i55, %lookup_desc.i51, %do_free.i47
  call void @free(ptr %hdr.i)
  br label %bucle_arc_release.exit59

bucle_arc_release.exit59:                         ; preds = %pascal_string_insert.exit42, %skip_dtor.i50
  %rc.i61 = load i64, ptr %hdr.i27, align 4
  %rc1.i62 = add i64 %rc.i61, -1
  store i64 %rc1.i62, ptr %hdr.i27, align 4
  %255 = icmp eq i64 %rc1.i62, 0
  br i1 %255, label %do_free.i63, label %bucle_arc_release.exit75

do_free.i63:                                      ; preds = %bucle_arc_release.exit59
  %tidp.i64 = getelementptr i8, ptr %85, i64 -8
  %tid.i65 = load i32, ptr %tidp.i64, align 4
  %256 = add i32 %tid.i65, -1
  %257 = icmp ult i32 %256, 63
  br i1 %257, label %lookup_desc.i67, label %skip_dtor.i66

lookup_desc.i67:                                  ; preds = %do_free.i63
  %idx.i68 = zext nneg i32 %tid.i65 to i64
  %slot.i69 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i68
  %desc.i70 = load ptr, ptr %slot.i69, align 8
  %258 = icmp eq ptr %desc.i70, null
  br i1 %258, label %skip_dtor.i66, label %read_dtor.i71

read_dtor.i71:                                    ; preds = %lookup_desc.i67
  %dtorp.i72 = getelementptr inbounds nuw i8, ptr %desc.i70, i64 16
  %dtor.i73 = load ptr, ptr %dtorp.i72, align 8
  %259 = icmp eq ptr %dtor.i73, null
  br i1 %259, label %skip_dtor.i66, label %call_dtor.i74

call_dtor.i74:                                    ; preds = %read_dtor.i71
  call void %dtor.i73(ptr nonnull %85)
  br label %skip_dtor.i66

skip_dtor.i66:                                    ; preds = %call_dtor.i74, %read_dtor.i71, %lookup_desc.i67, %do_free.i63
  call void @free(ptr %hdr.i27)
  br label %bucle_arc_release.exit75

bucle_arc_release.exit75:                         ; preds = %bucle_arc_release.exit59, %skip_dtor.i66
  %rc.i77 = load i64, ptr %hdr.i34, align 4
  %rc1.i78 = add i64 %rc.i77, -1
  store i64 %rc1.i78, ptr %hdr.i34, align 4
  %260 = icmp eq i64 %rc1.i78, 0
  br i1 %260, label %do_free.i79, label %bucle_arc_release.exit91

do_free.i79:                                      ; preds = %bucle_arc_release.exit75
  %tidp.i80 = getelementptr i8, ptr %158, i64 -8
  %tid.i81 = load i32, ptr %tidp.i80, align 4
  %261 = add i32 %tid.i81, -1
  %262 = icmp ult i32 %261, 63
  br i1 %262, label %lookup_desc.i83, label %skip_dtor.i82

lookup_desc.i83:                                  ; preds = %do_free.i79
  %idx.i84 = zext nneg i32 %tid.i81 to i64
  %slot.i85 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i84
  %desc.i86 = load ptr, ptr %slot.i85, align 8
  %263 = icmp eq ptr %desc.i86, null
  br i1 %263, label %skip_dtor.i82, label %read_dtor.i87

read_dtor.i87:                                    ; preds = %lookup_desc.i83
  %dtorp.i88 = getelementptr inbounds nuw i8, ptr %desc.i86, i64 16
  %dtor.i89 = load ptr, ptr %dtorp.i88, align 8
  %264 = icmp eq ptr %dtor.i89, null
  br i1 %264, label %skip_dtor.i82, label %call_dtor.i90

call_dtor.i90:                                    ; preds = %read_dtor.i87
  call void %dtor.i89(ptr nonnull %158)
  br label %skip_dtor.i82

skip_dtor.i82:                                    ; preds = %call_dtor.i90, %read_dtor.i87, %lookup_desc.i83, %do_free.i79
  call void @free(ptr %hdr.i34)
  br label %bucle_arc_release.exit91

bucle_arc_release.exit91:                         ; preds = %bucle_arc_release.exit75, %skip_dtor.i82
  %rc.i93 = load i64, ptr %hdr.i24, align 4
  %rc1.i94 = add i64 %rc.i93, -1
  store i64 %rc1.i94, ptr %hdr.i24, align 4
  %265 = icmp eq i64 %rc1.i94, 0
  br i1 %265, label %do_free.i95, label %bucle_arc_release.exit107

do_free.i95:                                      ; preds = %bucle_arc_release.exit91
  %tidp.i96 = getelementptr i8, ptr %70, i64 -8
  %tid.i97 = load i32, ptr %tidp.i96, align 4
  %266 = add i32 %tid.i97, -1
  %267 = icmp ult i32 %266, 63
  br i1 %267, label %lookup_desc.i99, label %skip_dtor.i98

lookup_desc.i99:                                  ; preds = %do_free.i95
  %idx.i100 = zext nneg i32 %tid.i97 to i64
  %slot.i101 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i100
  %desc.i102 = load ptr, ptr %slot.i101, align 8
  %268 = icmp eq ptr %desc.i102, null
  br i1 %268, label %skip_dtor.i98, label %read_dtor.i103

read_dtor.i103:                                   ; preds = %lookup_desc.i99
  %dtorp.i104 = getelementptr inbounds nuw i8, ptr %desc.i102, i64 16
  %dtor.i105 = load ptr, ptr %dtorp.i104, align 8
  %269 = icmp eq ptr %dtor.i105, null
  br i1 %269, label %skip_dtor.i98, label %call_dtor.i106

call_dtor.i106:                                   ; preds = %read_dtor.i103
  call void %dtor.i105(ptr nonnull %70)
  br label %skip_dtor.i98

skip_dtor.i98:                                    ; preds = %call_dtor.i106, %read_dtor.i103, %lookup_desc.i99, %do_free.i95
  call void @free(ptr %hdr.i24)
  br label %bucle_arc_release.exit107

bucle_arc_release.exit107:                        ; preds = %bucle_arc_release.exit91, %skip_dtor.i98
  %rc.i109 = load i64, ptr %hdr.i40, align 4
  %rc1.i110 = add i64 %rc.i109, -1
  store i64 %rc1.i110, ptr %hdr.i40, align 4
  %270 = icmp eq i64 %rc1.i110, 0
  br i1 %270, label %do_free.i111, label %bucle_arc_release.exit123

do_free.i111:                                     ; preds = %bucle_arc_release.exit107
  %tidp.i112 = getelementptr i8, ptr %224, i64 -8
  %tid.i113 = load i32, ptr %tidp.i112, align 4
  %271 = add i32 %tid.i113, -1
  %272 = icmp ult i32 %271, 63
  br i1 %272, label %lookup_desc.i115, label %skip_dtor.i114

lookup_desc.i115:                                 ; preds = %do_free.i111
  %idx.i116 = zext nneg i32 %tid.i113 to i64
  %slot.i117 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i116
  %desc.i118 = load ptr, ptr %slot.i117, align 8
  %273 = icmp eq ptr %desc.i118, null
  br i1 %273, label %skip_dtor.i114, label %read_dtor.i119

read_dtor.i119:                                   ; preds = %lookup_desc.i115
  %dtorp.i120 = getelementptr inbounds nuw i8, ptr %desc.i118, i64 16
  %dtor.i121 = load ptr, ptr %dtorp.i120, align 8
  %274 = icmp eq ptr %dtor.i121, null
  br i1 %274, label %skip_dtor.i114, label %call_dtor.i122

call_dtor.i122:                                   ; preds = %read_dtor.i119
  call void %dtor.i121(ptr nonnull %224)
  br label %skip_dtor.i114

skip_dtor.i114:                                   ; preds = %call_dtor.i122, %read_dtor.i119, %lookup_desc.i115, %do_free.i111
  call void @free(ptr %hdr.i40)
  br label %bucle_arc_release.exit123

bucle_arc_release.exit123:                        ; preds = %bucle_arc_release.exit107, %skip_dtor.i114
  ret i32 0
}

; Function Attrs: nofree nounwind
define void @write_i64(i64 %0) local_unnamed_addr #0 {
entry:
  %1 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %0)
  ret void
}

; Function Attrs: nofree nounwind
define void @write_newline() local_unnamed_addr #0 {
entry:
  %putchar = tail call i32 @putchar(i32 10)
  ret void
}

; Function Attrs: nofree nounwind
define void @write_bool(i1 %0) local_unnamed_addr #0 {
entry:
  %1 = select i1 %0, ptr @.str.true, ptr @.str.false
  %2 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.bool, ptr nonnull %1)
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #21
  unreachable

18:                                               ; preds = %bucle_arc_alloc.exit
  store i64 0, ptr %payload.i, align 8, !tbaa !22
  %19 = getelementptr i8, ptr %hdr.i, i64 24
  store i64 %0, ptr %19, align 8, !tbaa !23
  %20 = add i64 %0, 1
  %21 = icmp slt i64 %20, 0
  br i1 %21, label %22, label %23

22:                                               ; preds = %18
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str, i64 noundef %20) #21
  unreachable

23:                                               ; preds = %18
  %24 = tail call i64 @llvm.umax.i64(i64 %20, i64 1)
  %25 = tail call ptr @malloc(i64 noundef %24) #22
  %26 = icmp eq ptr %25, null
  br i1 %26, label %27, label %28

27:                                               ; preds = %23
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #21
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

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smin.i64(i64, i64) #7

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smax.i64(i64, i64) #7

; Function Attrs: nounwind uwtable
define dso_local void @pascal_string_insert(ptr noundef readonly captures(none) %0, ptr noundef captures(none) %1, i64 noundef %2) local_unnamed_addr #13 {
  %4 = load i64, ptr %0, align 8, !tbaa !22
  %5 = icmp eq i64 %4, 0
  br i1 %5, label %42, label %6

6:                                                ; preds = %3
  %7 = load i64, ptr %1, align 8, !tbaa !22
  %8 = add i64 %7, %4
  %9 = add i64 %2, -1
  %10 = tail call i64 @llvm.smax.i64(i64 %9, i64 0)
  %11 = tail call i64 @llvm.smin.i64(i64 %10, i64 %7)
  %12 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %13 = load i64, ptr %12, align 8, !tbaa !23
  %14 = icmp slt i64 %8, %13
  br i1 %14, label %15, label %18

15:                                               ; preds = %6
  %16 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %17 = load ptr, ptr %16, align 8, !tbaa !16
  br label %30

18:                                               ; preds = %6
  %19 = add i64 %8, 16
  %20 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %21 = icmp slt i64 %19, 0
  br i1 %21, label %22, label %23

22:                                               ; preds = %18
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.1, i64 noundef %19) #21
  unreachable

23:                                               ; preds = %18
  %24 = load ptr, ptr %20, align 8, !tbaa !16
  %25 = tail call i64 @llvm.umax.i64(i64 %19, i64 1)
  %26 = tail call ptr @realloc(ptr noundef %24, i64 noundef %25) #23
  %27 = icmp eq ptr %26, null
  br i1 %27, label %28, label %29

28:                                               ; preds = %23
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.1) #21
  unreachable

29:                                               ; preds = %23
  store ptr %26, ptr %20, align 8, !tbaa !16
  store i64 %19, ptr %12, align 8, !tbaa !23
  br label %30

30:                                               ; preds = %15, %29
  %31 = phi ptr [ %17, %15 ], [ %26, %29 ]
  %32 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %33 = getelementptr inbounds i8, ptr %31, i64 %11
  %34 = getelementptr inbounds i8, ptr %33, i64 %4
  %35 = sub i64 %7, %11
  tail call void @llvm.memmove.p0.p0.i64(ptr nonnull align 1 %34, ptr align 1 %33, i64 %35, i1 false)
  %36 = load ptr, ptr %32, align 8, !tbaa !16
  %37 = getelementptr inbounds i8, ptr %36, i64 %11
  %38 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %39 = load ptr, ptr %38, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %37, ptr align 1 %39, i64 %4, i1 false)
  %40 = load ptr, ptr %32, align 8, !tbaa !16
  %41 = getelementptr inbounds i8, ptr %40, i64 %8
  store i8 0, ptr %41, align 1, !tbaa !21
  store i64 %8, ptr %1, align 8, !tbaa !22
  br label %42

42:                                               ; preds = %3, %30
  ret void
}

; Function Attrs: mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @realloc(ptr allocptr noundef captures(none), i64 noundef) local_unnamed_addr #14

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memmove.p0.p0.i64(ptr writeonly captures(none), ptr readonly captures(none), i64, i1 immarg) #10

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @pascal_string_delete(ptr noundef captures(none) %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #15 {
  %4 = load i64, ptr %0, align 8, !tbaa !22
  %5 = add i64 %1, -1
  %6 = icmp sge i64 %5, %4
  %7 = icmp slt i64 %2, 1
  %8 = or i1 %7, %6
  br i1 %8, label %20, label %9

9:                                                ; preds = %3
  %10 = sub i64 %4, %5
  %11 = tail call i64 @llvm.smin.i64(i64 %2, i64 %10)
  %12 = sub i64 %4, %11
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %14 = load ptr, ptr %13, align 8, !tbaa !16
  %15 = getelementptr inbounds i8, ptr %14, i64 %5
  %16 = getelementptr inbounds i8, ptr %15, i64 %11
  %17 = sub i64 %10, %11
  tail call void @llvm.memmove.p0.p0.i64(ptr align 1 %15, ptr align 1 %16, i64 %17, i1 false)
  %18 = load ptr, ptr %13, align 8, !tbaa !16
  %19 = getelementptr inbounds i8, ptr %18, i64 %12
  store i8 0, ptr %19, align 1, !tbaa !21
  store i64 %12, ptr %0, align 8, !tbaa !22
  br label %20

20:                                               ; preds = %3, %9
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @write_cstr(ptr noundef readonly captures(none) %0) local_unnamed_addr #9 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !16
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef %3) #21
  ret void
}

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #5

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local nonnull ptr @bucle_fixed_string_data(ptr noundef readnone captures(ret: address, provenance) %0) local_unnamed_addr #16 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 4
  ret ptr %2
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i64 0, 4294967296) i64 @bucle_fixed_string_length(ptr noundef readonly captures(none) %0) local_unnamed_addr #12 {
  %2 = load i32, ptr %0, align 4, !tbaa !7
  %3 = zext i32 %2 to i64
  ret i64 %3
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef ptr @bucle_fixed_string_length_address(ptr noundef readnone returned captures(ret: address, provenance) %0) local_unnamed_addr #16 {
  ret ptr %0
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
define internal fastcc void @bucle_fixed_string_capacity_error(i64 noundef %0, i64 noundef %1) unnamed_addr #17 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef nonnull @.str.2.17) #21
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %0) #21
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef nonnull @.str.3) #21
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %1) #21
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #24
  unreachable
}

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #18

; Function Attrs: nofree nounwind uwtable
define dso_local noundef nonnull ptr @bucle_fixed_string_to_arc(ptr noundef readonly captures(none) %0) local_unnamed_addr #9 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 4
  %3 = load i32, ptr %0, align 4, !tbaa !7
  %4 = zext i32 %3 to i64
  %5 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %4)
  %6 = getelementptr inbounds nuw i8, ptr %5, i64 16
  %7 = load ptr, ptr %6, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %7, ptr nonnull readonly align 1 %2, i64 %4, i1 false)
  %8 = load ptr, ptr %6, align 8, !tbaa !16
  %9 = getelementptr inbounds nuw i8, ptr %8, i64 %4
  store i8 0, ptr %9, align 1, !tbaa !21
  store i64 %4, ptr %5, align 8, !tbaa !22
  ret ptr %5
}

; Function Attrs: nounwind uwtable
define dso_local noundef nonnull ptr @bucle_string_view_concat(ptr noundef readonly captures(none) %0, i64 noundef %1, ptr noundef readonly captures(none) %2, i64 noundef %3) local_unnamed_addr #13 {
  %5 = add i64 %3, %1
  %6 = add i64 %5, 1
  %7 = icmp slt i64 %6, 0
  br i1 %7, label %8, label %9

8:                                                ; preds = %4
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.15, i64 noundef %6) #21
  unreachable

9:                                                ; preds = %4
  %10 = tail call i64 @llvm.umax.i64(i64 %6, i64 1)
  %11 = tail call ptr @malloc(i64 noundef %10) #22
  %12 = icmp eq ptr %11, null
  br i1 %12, label %13, label %14

13:                                               ; preds = %9
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.15) #21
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

; Function Attrs: nofree nounwind uwtable
define dso_local noundef nonnull ptr @bucle_string_view_copy(ptr noundef readonly captures(none) %0, i64 noundef %1, i64 noundef %2, i64 noundef %3) local_unnamed_addr #9 {
  %5 = tail call i64 @llvm.smax.i64(i64 %2, i64 1)
  %6 = add nsw i64 %5, -1
  %7 = tail call i64 @llvm.umin.i64(i64 %6, i64 %1)
  %8 = sub i64 %1, %7
  %9 = tail call i64 @llvm.smax.i64(i64 %3, i64 0)
  %10 = tail call i64 @llvm.umin.i64(i64 %9, i64 %8)
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 %7
  %12 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %10)
  %13 = getelementptr inbounds nuw i8, ptr %12, i64 16
  %14 = load ptr, ptr %13, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %14, ptr readonly align 1 %11, i64 %10, i1 false)
  %15 = load ptr, ptr %13, align 8, !tbaa !16
  %16 = getelementptr inbounds nuw i8, ptr %15, i64 %10
  store i8 0, ptr %16, align 1, !tbaa !21
  store i64 %10, ptr %12, align 8, !tbaa !22
  ret ptr %12
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umin.i64(i64, i64) #7

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i64 0, 2) i64 @bucle_string_view_equal(ptr noundef readonly captures(none) %0, i64 noundef %1, ptr noundef readonly captures(none) %2, i64 noundef %3) local_unnamed_addr #19 {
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
define dso_local i64 @bucle_string_view_pos(ptr noundef readonly captures(none) %0, i64 noundef %1, ptr noundef %2, i64 noundef %3) local_unnamed_addr #19 {
  %5 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %2, ptr noundef nonnull dereferenceable(1) %0) #21
  %6 = icmp eq ptr %5, null
  %7 = ptrtoint ptr %5 to i64
  %8 = ptrtoint ptr %2 to i64
  %reass.sub = sub i64 %7, %8
  %9 = add i64 %reass.sub, 1
  %10 = select i1 %6, i64 0, i64 %9
  ret i64 %10
}

; Function Attrs: nounwind uwtable
define dso_local void @bucle_fixed_string_insert(ptr noundef captures(none) %0, ptr noundef captures(none) %1, i64 noundef %2, ptr noundef readonly captures(none) %3, i64 noundef %4, i64 noundef %5) local_unnamed_addr #13 {
  %7 = load i32, ptr %1, align 4, !tbaa !7
  %8 = zext i32 %7 to i64
  %9 = add i64 %4, %8
  %10 = icmp sgt i64 %9, %2
  br i1 %10, label %11, label %12

11:                                               ; preds = %6
  tail call fastcc void @bucle_fixed_string_capacity_error(i64 noundef %9, i64 noundef %2)
  unreachable

12:                                               ; preds = %6
  %13 = icmp slt i64 %4, 0
  br i1 %13, label %14, label %15

14:                                               ; preds = %12
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.1.16, i64 noundef %4) #21
  unreachable

15:                                               ; preds = %12
  %16 = tail call i64 @llvm.umax.i64(i64 %4, i64 1)
  %17 = tail call ptr @malloc(i64 noundef %16) #22
  %18 = icmp eq ptr %17, null
  br i1 %18, label %19, label %20

19:                                               ; preds = %15
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.1.16) #21
  unreachable

20:                                               ; preds = %15
  %21 = tail call i64 @llvm.smax.i64(i64 %5, i64 1)
  %22 = add nuw nsw i64 %8, 1
  %23 = tail call i64 @llvm.umin.i64(i64 %21, i64 %22)
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %17, ptr align 1 %3, i64 %4, i1 false)
  %24 = getelementptr i8, ptr %0, i64 %23
  %25 = getelementptr i8, ptr %24, i64 -1
  %26 = getelementptr inbounds nuw i8, ptr %25, i64 %4
  %27 = add nuw nsw i64 %8, 2
  %28 = sub nsw i64 %27, %23
  tail call void @llvm.memmove.p0.p0.i64(ptr align 1 %26, ptr align 1 %25, i64 %28, i1 false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %25, ptr nonnull align 1 %17, i64 %4, i1 false)
  tail call void @free(ptr noundef nonnull %17)
  %29 = trunc i64 %9 to i32
  store i32 %29, ptr %1, align 4, !tbaa !7
  ret void
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @bucle_fixed_string_delete(ptr noundef captures(none) %0, ptr noundef captures(none) %1, i64 noundef %2, i64 noundef %3, i64 noundef %4) local_unnamed_addr #20 {
  %6 = load i32, ptr %1, align 4, !tbaa !7
  %7 = zext i32 %6 to i64
  %8 = icmp slt i64 %3, 1
  %9 = icmp samesign ugt i64 %3, %7
  %10 = select i1 %8, i1 true, i1 %9
  %11 = icmp slt i64 %4, 1
  %12 = or i1 %11, %10
  br i1 %12, label %24, label %13

13:                                               ; preds = %5
  %14 = add nsw i64 %3, -1
  %15 = sub nsw i64 %7, %14
  %16 = tail call i64 @llvm.umin.i64(i64 %4, i64 %15)
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 %14
  %18 = getelementptr inbounds nuw i8, ptr %17, i64 %16
  %19 = add nuw nsw i64 %7, 2
  %20 = add nuw i64 %3, %16
  %21 = sub i64 %19, %20
  tail call void @llvm.memmove.p0.p0.i64(ptr align 1 %17, ptr align 1 %18, i64 %21, i1 false)
  %22 = trunc i64 %16 to i32
  %23 = sub i32 %6, %22
  store i32 %23, ptr %1, align 4, !tbaa !7
  br label %24

24:                                               ; preds = %5, %13
  ret void
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #17 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef nonnull @.str.40) #21
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef %0) #21
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.51)
  tail call void @exit(i32 noundef 1) #24
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #17 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef nonnull @.str.2.42) #21
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef %0) #21
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef nonnull @.str.3.43) #21
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %1) #21
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.52)
  tail call void @exit(i32 noundef 1) #24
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
attributes #13 = { nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #14 = { mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #15 = { mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #16 = { mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #17 = { cold nofree noreturn nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #18 = { nofree noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #19 = { mustprogress nofree norecurse nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #20 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #21 = { nounwind }
attributes #22 = { allocsize(0) }
attributes #23 = { allocsize(1) }
attributes #24 = { cold noreturn nounwind }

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
