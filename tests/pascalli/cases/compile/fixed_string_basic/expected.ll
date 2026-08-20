; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

%struct.BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }

$"??_C@_06ICGJLFIM@string?$AA@" = comdat any

$"??_C@_0DH@BCNBHMEK@runtime?5error?3?5fixed?9string?5capa@" = comdat any

$"??_C@_0M@CAADJIAJ@?0?5capacity?$DN?$AA@" = comdat any

$"??_C@_02DKCKIIND@?$CFs?$AA@" = comdat any

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@.str.lit.21 = private unnamed_addr constant [6 x i8] c"hello\00", align 1
@.str.lit.42 = private unnamed_addr constant [4 x i8] c"ell\00", align 1
@.str.lit.72 = private unnamed_addr constant [6 x i8] c"other\00", align 1
@kPascalStringTypeId = internal unnamed_addr global i32 0, align 4
@kPascalStringDesc = internal constant %struct.BucleArcTypeDesc { ptr @"??_C@_06ICGJLFIM@string?$AA@", i64 24, ptr @pascal_string_arc_destructor, ptr null, ptr null, ptr null }, align 8
@"??_C@_06ICGJLFIM@string?$AA@" = internal unnamed_addr constant [7 x i8] c"string\00", comdat, align 1
@"??_C@_0DH@BCNBHMEK@runtime?5error?3?5fixed?9string?5capa@" = internal unnamed_addr constant [55 x i8] c"runtime error: fixed-string capacity exceeded (length=\00", comdat, align 1
@"??_C@_0M@CAADJIAJ@?0?5capacity?$DN?$AA@" = internal unnamed_addr constant [12 x i8] c", capacity=\00", comdat, align 1
@"??_C@_02DKCKIIND@?$CFs?$AA@" = linkonce_odr dso_local unnamed_addr constant [3 x i8] c"%s\00", comdat, align 1
@.fmt.i64 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@.fmt.bool = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@.str.true = private unnamed_addr constant [5 x i8] c"true\00", align 1
@.str.false = private unnamed_addr constant [6 x i8] c"false\00", align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat
@str = private unnamed_addr constant [2 x i8] c")\00", align 1

define noundef i32 @main() local_unnamed_addr {
entry:
  %0 = load i32, ptr @kPascalStringTypeId, align 4
  %1 = icmp eq i32 %0, 0
  br i1 %1, label %2, label %pascal_strings_init.exit

2:                                                ; preds = %entry
  %count.i.i = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i = sext i32 %count.i.i to i64
  %slot.i.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i
  store ptr @kPascalStringDesc, ptr %slot.i.i, align 8
  %3 = add i32 %count.i.i, 1
  store i32 %3, ptr @bucle_arc_count, align 4
  store i32 %count.i.i, ptr @kPascalStringTypeId, align 4
  br label %pascal_strings_init.exit

pascal_strings_init.exit:                         ; preds = %entry, %2
  %4 = phi i32 [ %0, %entry ], [ %count.i.i, %2 ]
  %5 = alloca { i32, [9 x i8] }, align 8
  %6 = getelementptr inbounds nuw i8, ptr %5, i64 4
  %7 = alloca { i32, [17 x i8] }, align 8
  %8 = getelementptr inbounds nuw i8, ptr %7, i64 4
  %9 = icmp eq i32 %4, 0
  br i1 %9, label %pascal_string_from_literal.exit, label %pascal_string_from_literal.exit.thread

pascal_string_from_literal.exit.thread:           ; preds = %pascal_strings_init.exit
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(6) %6, ptr noundef nonnull align 1 dereferenceable(6) @.str.lit.21, i64 6, i1 false)
  store i32 5, ptr %5, align 8
  br label %._crit_edge.i.i

pascal_string_from_literal.exit:                  ; preds = %pascal_strings_init.exit
  %count.i.i4 = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i5 = sext i32 %count.i.i4 to i64
  %slot.i.i6 = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i5
  store ptr @kPascalStringDesc, ptr %slot.i.i6, align 8
  %10 = add i32 %count.i.i4, 1
  store i32 %10, ptr @bucle_arc_count, align 4
  store i32 %count.i.i4, ptr @kPascalStringTypeId, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(6) %6, ptr noundef nonnull align 1 dereferenceable(6) @.str.lit.21, i64 6, i1 false)
  store i32 5, ptr %5, align 8
  %11 = icmp eq i32 %count.i.i4, 0
  br i1 %11, label %13, label %._crit_edge.i.i

._crit_edge.i.i:                                  ; preds = %pascal_string_from_literal.exit.thread, %pascal_string_from_literal.exit
  %12 = phi i32 [ %4, %pascal_string_from_literal.exit.thread ], [ %count.i.i4, %pascal_string_from_literal.exit ]
  %idx.i1.phi.trans.insert.i.i = sext i32 %12 to i64
  %slot.i2.phi.trans.insert.i.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i1.phi.trans.insert.i.i
  %desc.i.pre.i.i = load ptr, ptr %slot.i2.phi.trans.insert.i.i, align 8
  br label %bucle_fixed_string_from_arc.exit

13:                                               ; preds = %pascal_string_from_literal.exit
  %count.i.i.i = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i.i = sext i32 %count.i.i.i to i64
  %slot.i.i.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i.i
  store ptr @kPascalStringDesc, ptr %slot.i.i.i, align 8
  %14 = add i32 %count.i.i.i, 1
  store i32 %14, ptr @bucle_arc_count, align 4
  store i32 %count.i.i.i, ptr @kPascalStringTypeId, align 4
  br label %bucle_fixed_string_from_arc.exit

bucle_fixed_string_from_arc.exit:                 ; preds = %13, %._crit_edge.i.i
  %desc.i.i.i = phi ptr [ %desc.i.pre.i.i, %._crit_edge.i.i ], [ @kPascalStringDesc, %13 ]
  %tid.i = phi i32 [ %12, %._crit_edge.i.i ], [ %count.i.i.i, %13 ]
  %szp.i.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i.i, i64 8
  %psize.i.i.i = load i64, ptr %szp.i.i.i, align 4
  %total.i.i.i = add i64 %psize.i.i.i, 16
  %hdr.i.i.i = tail call ptr @malloc(i64 %total.i.i.i)
  store i64 1, ptr %hdr.i.i.i, align 4
  %15 = getelementptr i8, ptr %hdr.i.i.i, i64 8
  store i32 %tid.i, ptr %15, align 4
  %16 = getelementptr inbounds nuw i8, ptr %hdr.i.i.i, i64 12
  store i32 0, ptr %16, align 4
  %payload.i.i.i = getelementptr i8, ptr %hdr.i.i.i, i64 16
  %17 = getelementptr i8, ptr %hdr.i.i.i, i64 24
  store i64 5, ptr %17, align 8
  %18 = tail call dereferenceable_or_null(6) ptr @malloc(i64 noundef 6) #22
  %19 = getelementptr i8, ptr %hdr.i.i.i, i64 32
  store ptr %18, ptr %19, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(5) %18, ptr noundef nonnull readonly align 4 dereferenceable(5) %6, i64 5, i1 false)
  %20 = getelementptr inbounds nuw i8, ptr %18, i64 5
  store i8 0, ptr %20, align 1
  store i64 5, ptr %payload.i.i.i, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(6) %8, ptr noundef nonnull align 1 dereferenceable(6) %18, i64 6, i1 false)
  store i32 5, ptr %7, align 8
  %21 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_02DKCKIIND@?$CFs?$AA@", ptr noundef nonnull %6) #23
  %putchar.i = call i32 @putchar(i32 10)
  %22 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_02DKCKIIND@?$CFs?$AA@", ptr noundef nonnull %8) #23
  %putchar.i7 = call i32 @putchar(i32 10)
  %23 = load i32, ptr %5, align 8
  %24 = zext i32 %23 to i64
  %25 = call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %24)
  %putchar.i8 = call i32 @putchar(i32 10)
  %26 = load i32, ptr @kPascalStringTypeId, align 4
  %27 = icmp eq i32 %26, 0
  br i1 %27, label %28, label %pascal_string_from_literal.exit22

28:                                               ; preds = %bucle_fixed_string_from_arc.exit
  %count.i.i19 = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i20 = sext i32 %count.i.i19 to i64
  %slot.i.i21 = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i20
  store ptr @kPascalStringDesc, ptr %slot.i.i21, align 8
  %29 = add i32 %count.i.i19, 1
  store i32 %29, ptr @bucle_arc_count, align 4
  store i32 %count.i.i19, ptr @kPascalStringTypeId, align 4
  br label %pascal_string_from_literal.exit22

pascal_string_from_literal.exit22:                ; preds = %bucle_fixed_string_from_arc.exit, %28
  %30 = call dereferenceable_or_null(2) ptr @malloc(i64 noundef 2) #22
  store i8 33, ptr %30, align 1
  %31 = getelementptr inbounds nuw i8, ptr %30, i64 1
  store i8 0, ptr %31, align 1
  %32 = load i32, ptr %5, align 8
  %33 = zext i32 %32 to i64
  %34 = call ptr @bucle_string_view_concat(ptr nonnull %6, i64 %33, ptr nonnull %30, i64 1)
  %35 = getelementptr inbounds nuw i8, ptr %34, i64 16
  %36 = load ptr, ptr %35, align 8
  %37 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef %36) #23
  %putchar.i23 = call i32 @putchar(i32 10)
  %38 = load i32, ptr %7, align 8
  %39 = zext i32 %38 to i64
  %40 = load i32, ptr @kPascalStringTypeId, align 4
  %41 = icmp eq i32 %40, 0
  br i1 %41, label %42, label %bucle_string_view_copy.exit

42:                                               ; preds = %pascal_string_from_literal.exit22
  %count.i.i.i34 = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i.i35 = sext i32 %count.i.i.i34 to i64
  %slot.i.i.i36 = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i.i35
  store ptr @kPascalStringDesc, ptr %slot.i.i.i36, align 8
  %43 = add i32 %count.i.i.i34, 1
  store i32 %43, ptr @bucle_arc_count, align 4
  store i32 %count.i.i.i34, ptr @kPascalStringTypeId, align 4
  br label %bucle_string_view_copy.exit

bucle_string_view_copy.exit:                      ; preds = %pascal_string_from_literal.exit22, %42
  %44 = icmp ne i32 %38, 0
  %45 = zext i1 %44 to i64
  %46 = getelementptr inbounds nuw i8, ptr %8, i64 %45
  %47 = sub nsw i64 %39, %45
  %48 = call i64 @llvm.umin.i64(i64 %47, i64 3)
  %49 = add nuw nsw i64 %48, 1
  %50 = call ptr @malloc(i64 noundef %49) #22
  store i8 0, ptr %50, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %50, ptr nonnull readonly align 1 %46, i64 %48, i1 false)
  %51 = getelementptr inbounds nuw i8, ptr %50, i64 %48
  store i8 0, ptr %51, align 1
  %52 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef nonnull %50) #23
  %putchar.i37 = call i32 @putchar(i32 10)
  %53 = load i32, ptr @kPascalStringTypeId, align 4
  %54 = icmp eq i32 %53, 0
  br i1 %54, label %55, label %pascal_string_from_literal.exit51

55:                                               ; preds = %bucle_string_view_copy.exit
  %count.i.i48 = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i49 = sext i32 %count.i.i48 to i64
  %slot.i.i50 = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i49
  store ptr @kPascalStringDesc, ptr %slot.i.i50, align 8
  %56 = add i32 %count.i.i48, 1
  store i32 %56, ptr @bucle_arc_count, align 4
  store i32 %count.i.i48, ptr @kPascalStringTypeId, align 4
  br label %pascal_string_from_literal.exit51

pascal_string_from_literal.exit51:                ; preds = %bucle_string_view_copy.exit, %55
  %57 = call dereferenceable_or_null(4) ptr @malloc(i64 noundef 4) #22
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(3) %57, ptr noundef nonnull align 1 dereferenceable(3) @.str.lit.42, i64 3, i1 false)
  %58 = getelementptr inbounds nuw i8, ptr %57, i64 3
  store i8 0, ptr %58, align 1
  %59 = call ptr @strstr(ptr noundef nonnull dereferenceable(1) %6, ptr noundef nonnull readonly dereferenceable(1) %57) #23
  %60 = icmp eq ptr %59, null
  %61 = ptrtoint ptr %59 to i64
  %62 = ptrtoint ptr %6 to i64
  %reass.sub = sub i64 %61, %62
  %63 = add i64 %reass.sub, 1
  %64 = select i1 %60, i64 0, i64 %63
  %65 = call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %64)
  %putchar.i52 = call i32 @putchar(i32 10)
  %66 = load i32, ptr @kPascalStringTypeId, align 4
  %67 = icmp eq i32 %66, 0
  br i1 %67, label %68, label %pascal_string_from_literal.exit66

68:                                               ; preds = %pascal_string_from_literal.exit51
  %count.i.i63 = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i64 = sext i32 %count.i.i63 to i64
  %slot.i.i65 = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i64
  store ptr @kPascalStringDesc, ptr %slot.i.i65, align 8
  %69 = add i32 %count.i.i63, 1
  store i32 %69, ptr @bucle_arc_count, align 4
  store i32 %count.i.i63, ptr @kPascalStringTypeId, align 4
  br label %pascal_string_from_literal.exit66

pascal_string_from_literal.exit66:                ; preds = %pascal_string_from_literal.exit51, %68
  %70 = load i32, ptr %7, align 8
  %71 = zext i32 %70 to i64
  %72 = add nuw nsw i64 %71, 1
  %73 = icmp ugt i32 %70, 15
  br i1 %73, label %74, label %bucle_fixed_string_insert.exit

74:                                               ; preds = %pascal_string_from_literal.exit66
  call fastcc void @bucle_fixed_string_capacity_error(i64 noundef %72, i64 noundef 16)
  unreachable

bucle_fixed_string_insert.exit:                   ; preds = %pascal_string_from_literal.exit66
  %75 = call i64 @llvm.umin.i64(i64 %72, i64 2)
  %76 = getelementptr i8, ptr %8, i64 %75
  %77 = getelementptr i8, ptr %76, i64 -1
  %78 = add nuw nsw i64 %71, 2
  %79 = sub nuw nsw i64 %78, %75
  call void @llvm.memmove.p0.p0.i64(ptr nonnull align 1 %76, ptr align 1 %77, i64 range(i64 -9223372036854775805, -9223372036854775807) %79, i1 false)
  store i8 88, ptr %77, align 1
  %80 = trunc nuw nsw i64 %72 to i32
  store i32 %80, ptr %7, align 8
  %81 = icmp samesign ult i32 %70, 2
  br i1 %81, label %bucle_fixed_string_delete.exit, label %82

82:                                               ; preds = %bucle_fixed_string_insert.exit
  %83 = add nsw i64 %71, -1
  %84 = call i64 @llvm.umin.i64(i64 %83, i64 2)
  %85 = getelementptr inbounds nuw i8, ptr %7, i64 6
  %86 = sub nuw nsw i64 %71, %84
  %87 = getelementptr inbounds nuw i8, ptr %85, i64 %84
  call void @llvm.memmove.p0.p0.i64(ptr nonnull align 2 %85, ptr nonnull align 1 %87, i64 range(i64 -9223372036854775805, -9223372036854775807) %86, i1 false)
  %88 = trunc nuw nsw i64 %84 to i32
  %89 = sub nsw i32 %80, %88
  store i32 %89, ptr %7, align 8
  br label %bucle_fixed_string_delete.exit

bucle_fixed_string_delete.exit:                   ; preds = %bucle_fixed_string_insert.exit, %82
  %90 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_02DKCKIIND@?$CFs?$AA@", ptr noundef nonnull %8) #23
  %putchar.i67 = call i32 @putchar(i32 10)
  %91 = load i32, ptr %5, align 8
  %92 = icmp eq i32 %91, 5
  br i1 %92, label %bucle_string_view_equal.exit, label %bucle_string_view_equal.exit.thread

bucle_string_view_equal.exit:                     ; preds = %bucle_fixed_string_delete.exit
  %93 = call i32 @memcmp(ptr noundef nonnull readonly dereferenceable(5) %6, ptr noundef nonnull readonly dereferenceable(5) %18, i64 noundef 5)
  %.fr = freeze i32 %93
  %94 = icmp eq i32 %.fr, 0
  %spec.select = select i1 %94, ptr @.str.true, ptr @.str.false
  br label %bucle_string_view_equal.exit.thread

bucle_string_view_equal.exit.thread:              ; preds = %bucle_string_view_equal.exit, %bucle_fixed_string_delete.exit
  %95 = phi ptr [ @.str.false, %bucle_fixed_string_delete.exit ], [ %spec.select, %bucle_string_view_equal.exit ]
  %96 = call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.bool, ptr nonnull %95)
  %putchar.i68 = call i32 @putchar(i32 10)
  %97 = load i32, ptr @kPascalStringTypeId, align 4
  %98 = icmp eq i32 %97, 0
  br i1 %98, label %99, label %pascal_string_from_literal.exit82

99:                                               ; preds = %bucle_string_view_equal.exit.thread
  %count.i.i79 = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i80 = sext i32 %count.i.i79 to i64
  %slot.i.i81 = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i80
  store ptr @kPascalStringDesc, ptr %slot.i.i81, align 8
  %100 = add i32 %count.i.i79, 1
  store i32 %100, ptr @bucle_arc_count, align 4
  store i32 %count.i.i79, ptr @kPascalStringTypeId, align 4
  br label %pascal_string_from_literal.exit82

pascal_string_from_literal.exit82:                ; preds = %bucle_string_view_equal.exit.thread, %99
  %101 = call dereferenceable_or_null(6) ptr @malloc(i64 noundef 6) #22
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(5) %101, ptr noundef nonnull align 1 dereferenceable(5) @.str.lit.72, i64 5, i1 false)
  %102 = load i32, ptr %5, align 8
  %103 = icmp eq i32 %102, 5
  br i1 %103, label %bucle_string_view_equal.exit83, label %bucle_string_view_equal.exit83.thread

bucle_string_view_equal.exit83:                   ; preds = %pascal_string_from_literal.exit82
  %104 = call i32 @memcmp(ptr noundef nonnull readonly dereferenceable(5) %6, ptr noundef nonnull readonly dereferenceable(5) %101, i64 noundef 5)
  %.fr88 = freeze i32 %104
  %.not = icmp eq i32 %.fr88, 0
  br i1 %.not, label %do_free.i, label %bucle_string_view_equal.exit83.thread

bucle_string_view_equal.exit83.thread:            ; preds = %pascal_string_from_literal.exit82, %bucle_string_view_equal.exit83
  br label %do_free.i

do_free.i:                                        ; preds = %bucle_string_view_equal.exit83, %bucle_string_view_equal.exit83.thread
  %105 = phi ptr [ @.str.true, %bucle_string_view_equal.exit83.thread ], [ @.str.false, %bucle_string_view_equal.exit83 ]
  %106 = call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.bool, ptr nonnull %105)
  %putchar.i84 = call i32 @putchar(i32 10)
  store i64 0, ptr %hdr.i.i.i, align 4
  %idx.i = sext i32 %tid.i to i64
  %slot.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %107 = icmp eq ptr %dtor.i, null
  br i1 %107, label %bucle_arc_release.exit, label %call_dtor.i

call_dtor.i:                                      ; preds = %do_free.i
  call void %dtor.i(ptr nonnull %payload.i.i.i), !inline_history !9
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %do_free.i, %call_dtor.i
  call void @free(ptr nonnull %hdr.i.i.i)
  ret i32 0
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

; Function Attrs: nofree nounwind
define void @write_bool(i1 %0) local_unnamed_addr #0 {
entry:
  %1 = select i1 %0, ptr @.str.true, ptr @.str.false
  %2 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.bool, ptr nonnull %1)
  ret void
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
  %idx = sext i32 %tid to i64
  %slot = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx
  %desc = load ptr, ptr %slot, align 8
  %dtorp = getelementptr inbounds nuw i8, ptr %desc, i64 16
  %dtor = load ptr, ptr %dtorp, align 8
  %3 = icmp eq ptr %dtor, null
  br i1 %3, label %skip_dtor, label %call_dtor

call_dtor:                                        ; preds = %do_free
  tail call void %dtor(ptr nonnull %0)
  br label %skip_dtor

skip_dtor:                                        ; preds = %call_dtor, %do_free
  tail call void @free(ptr %hdr)
  br label %exit

exit:                                             ; preds = %skip_dtor, %do_release, %entry
  ret void
}

; Function Attrs: mustprogress nounwind willreturn memory(readwrite, target_mem: none) uwtable
define internal void @pascal_string_arc_destructor(ptr noundef readonly captures(none) %0) #1 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8
  tail call void @free(ptr noundef %3)
  ret void
}

; Function Attrs: mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local void @free(ptr allocptr noundef captures(none)) local_unnamed_addr #2

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem: none) uwtable
define dso_local void @pascal_strings_init() local_unnamed_addr #3 {
  %1 = load i32, ptr @kPascalStringTypeId, align 4
  %2 = icmp eq i32 %1, 0
  br i1 %2, label %3, label %5

3:                                                ; preds = %0
  %count.i = load i32, ptr @bucle_arc_count, align 4
  %idx.i = sext i32 %count.i to i64
  %slot.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i
  store ptr @kPascalStringDesc, ptr %slot.i, align 8
  %4 = add i32 %count.i, 1
  store i32 %4, ptr @bucle_arc_count, align 4
  store i32 %count.i, ptr @kPascalStringTypeId, align 4
  br label %5

5:                                                ; preds = %0, %3
  ret void
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem: none)
define dso_local i32 @bucle_arc_register_type(ptr noundef %0) local_unnamed_addr #4 {
entry:
  %count = load i32, ptr @bucle_arc_count, align 4
  %idx = sext i32 %count to i64
  %slot = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx
  store ptr %0, ptr %slot, align 8
  %1 = add i32 %count, 1
  store i32 %1, ptr @bucle_arc_count, align 4
  ret i32 %count
}

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem: none)
define dso_local noalias noundef ptr @bucle_arc_alloc(i32 noundef %0) local_unnamed_addr #5 {
entry:
  %idx = sext i32 %0 to i64
  %slot = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx
  %desc = load ptr, ptr %slot, align 8
  %szp = getelementptr inbounds nuw i8, ptr %desc, i64 8
  %psize = load i64, ptr %szp, align 4
  %total = add i64 %psize, 16
  %hdr = tail call ptr @malloc(i64 %total)
  store i64 1, ptr %hdr, align 4
  %1 = getelementptr inbounds nuw i8, ptr %hdr, i64 8
  store i32 %0, ptr %1, align 4
  %2 = getelementptr inbounds nuw i8, ptr %hdr, i64 12
  store i32 0, ptr %2, align 4
  %payload = getelementptr i8, ptr %hdr, i64 16
  ret ptr %payload
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite, errnomem: write)
declare dso_local noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #6

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, target_mem: none) uwtable
define dso_local noalias noundef ptr @pascal_string_from_literal(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #7 {
  %3 = load i32, ptr @kPascalStringTypeId, align 4
  %4 = icmp eq i32 %3, 0
  br i1 %4, label %5, label %._crit_edge

._crit_edge:                                      ; preds = %2
  %idx.i1.phi.trans.insert = sext i32 %3 to i64
  %slot.i2.phi.trans.insert = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i1.phi.trans.insert
  %desc.i.pre = load ptr, ptr %slot.i2.phi.trans.insert, align 8
  br label %7

5:                                                ; preds = %2
  %count.i = load i32, ptr @bucle_arc_count, align 4
  %idx.i = sext i32 %count.i to i64
  %slot.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i
  store ptr @kPascalStringDesc, ptr %slot.i, align 8
  %6 = add i32 %count.i, 1
  store i32 %6, ptr @bucle_arc_count, align 4
  store i32 %count.i, ptr @kPascalStringTypeId, align 4
  br label %7

7:                                                ; preds = %._crit_edge, %5
  %desc.i = phi ptr [ %desc.i.pre, %._crit_edge ], [ @kPascalStringDesc, %5 ]
  %8 = phi i32 [ %3, %._crit_edge ], [ %count.i, %5 ]
  %szp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 8
  %psize.i = load i64, ptr %szp.i, align 4
  %total.i = add i64 %psize.i, 16
  %hdr.i = tail call ptr @malloc(i64 %total.i)
  store i64 1, ptr %hdr.i, align 4
  %9 = getelementptr inbounds nuw i8, ptr %hdr.i, i64 8
  store i32 %8, ptr %9, align 4
  %10 = getelementptr inbounds nuw i8, ptr %hdr.i, i64 12
  store i32 0, ptr %10, align 4
  %payload.i = getelementptr i8, ptr %hdr.i, i64 16
  %11 = getelementptr i8, ptr %hdr.i, i64 24
  store i64 %1, ptr %11, align 8
  %12 = add i64 %1, 1
  %13 = tail call ptr @malloc(i64 noundef %12) #22
  %14 = getelementptr i8, ptr %hdr.i, i64 32
  store ptr %13, ptr %14, align 8
  store i8 0, ptr %13, align 1
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %13, ptr align 1 %0, i64 %1, i1 false)
  %15 = getelementptr inbounds i8, ptr %13, i64 %1
  store i8 0, ptr %15, align 1
  store i64 %1, ptr %payload.i, align 8
  ret ptr %payload.i
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #8

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define dso_local noundef ptr @bucle_arc_retain(ptr noundef returned captures(address_is_null, ret: address, provenance) %0) local_unnamed_addr #9 {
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

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare dso_local i32 @memcmp(ptr noundef captures(none), ptr noundef captures(none), i64 noundef) local_unnamed_addr #10

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare dso_local ptr @strstr(ptr noundef, ptr noundef captures(none)) local_unnamed_addr #10

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local ptr @bucle_string_arc_data(ptr noundef readonly captures(none) %0) local_unnamed_addr #11 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8
  ret ptr %3
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @bucle_string_arc_length(ptr noundef readonly captures(none) %0) local_unnamed_addr #11 {
  %2 = load i64, ptr %0, align 8
  ret i64 %2
}

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, target_mem: none) uwtable
define dso_local noalias noundef ptr @bucle_string_arc_from_bytes(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #7 {
  %3 = load i32, ptr @kPascalStringTypeId, align 4
  %4 = icmp eq i32 %3, 0
  br i1 %4, label %5, label %._crit_edge

._crit_edge:                                      ; preds = %2
  %idx.i1.phi.trans.insert = sext i32 %3 to i64
  %slot.i2.phi.trans.insert = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i1.phi.trans.insert
  %desc.i.pre = load ptr, ptr %slot.i2.phi.trans.insert, align 8
  br label %7

5:                                                ; preds = %2
  %count.i = load i32, ptr @bucle_arc_count, align 4
  %idx.i = sext i32 %count.i to i64
  %slot.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i
  store ptr @kPascalStringDesc, ptr %slot.i, align 8
  %6 = add i32 %count.i, 1
  store i32 %6, ptr @bucle_arc_count, align 4
  store i32 %count.i, ptr @kPascalStringTypeId, align 4
  br label %7

7:                                                ; preds = %._crit_edge, %5
  %desc.i = phi ptr [ %desc.i.pre, %._crit_edge ], [ @kPascalStringDesc, %5 ]
  %8 = phi i32 [ %3, %._crit_edge ], [ %count.i, %5 ]
  %szp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 8
  %psize.i = load i64, ptr %szp.i, align 4
  %total.i = add i64 %psize.i, 16
  %hdr.i = tail call ptr @malloc(i64 %total.i)
  store i64 1, ptr %hdr.i, align 4
  %9 = getelementptr inbounds nuw i8, ptr %hdr.i, i64 8
  store i32 %8, ptr %9, align 4
  %10 = getelementptr inbounds nuw i8, ptr %hdr.i, i64 12
  store i32 0, ptr %10, align 4
  %payload.i = getelementptr i8, ptr %hdr.i, i64 16
  %11 = getelementptr i8, ptr %hdr.i, i64 24
  store i64 %1, ptr %11, align 8
  %12 = add i64 %1, 1
  %13 = tail call ptr @malloc(i64 noundef %12) #22
  %14 = getelementptr i8, ptr %hdr.i, i64 32
  store ptr %13, ptr %14, align 8
  store i8 0, ptr %13, align 1
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %13, ptr readonly align 1 %0, i64 %1, i1 false)
  %15 = getelementptr inbounds i8, ptr %13, i64 %1
  store i8 0, ptr %15, align 1
  store i64 %1, ptr %payload.i, align 8
  ret ptr %payload.i
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smax.i64(i64, i64) #12

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memmove.p0.p0.i64(ptr writeonly captures(none), ptr readonly captures(none), i64, i1 immarg) #8

; Function Attrs: nofree nounwind uwtable
define dso_local void @write_cstr(ptr noundef readonly captures(none) %0) local_unnamed_addr #13 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef %3) #23
  ret void
}

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #14

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local nonnull ptr @bucle_fixed_string_data(ptr noundef readnone captures(ret: address, provenance) %0) local_unnamed_addr #15 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 4
  ret ptr %2
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i64 0, 4294967296) i64 @bucle_fixed_string_length(ptr noundef readonly captures(none) %0) local_unnamed_addr #11 {
  %2 = load i32, ptr %0, align 4
  %3 = zext i32 %2 to i64
  ret i64 %3
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef ptr @bucle_fixed_string_length_address(ptr noundef readnone returned captures(ret: address, provenance) %0) local_unnamed_addr #15 {
  ret ptr %0
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @bucle_fixed_string_init_literal(ptr noundef writeonly captures(none) %0, i64 noundef %1, ptr noundef readonly captures(none) %2, i64 noundef %3) local_unnamed_addr #13 {
  %5 = icmp sgt i64 %3, %1
  br i1 %5, label %6, label %7

6:                                                ; preds = %4
  tail call fastcc void @bucle_fixed_string_capacity_error(i64 noundef %3, i64 noundef %1)
  unreachable

7:                                                ; preds = %4
  %8 = add i64 %3, 1
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 4
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %9, ptr align 1 %2, i64 %8, i1 false)
  %10 = trunc i64 %3 to i32
  store i32 %10, ptr %0, align 4
  ret void
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define internal fastcc void @bucle_fixed_string_capacity_error(i64 noundef %0, i64 noundef %1) unnamed_addr #16 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_02DKCKIIND@?$CFs?$AA@", ptr noundef nonnull @"??_C@_0DH@BCNBHMEK@runtime?5error?3?5fixed?9string?5capa@") #23
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %0) #23
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_02DKCKIIND@?$CFs?$AA@", ptr noundef nonnull @"??_C@_0M@CAADJIAJ@?0?5capacity?$DN?$AA@") #23
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %1) #23
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #24
  unreachable
}

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #17

; Function Attrs: nofree nounwind uwtable
define dso_local void @bucle_fixed_string_from_arc(ptr noundef writeonly captures(none) %0, i64 noundef %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #13 {
  %4 = load i64, ptr %2, align 8
  %5 = icmp sgt i64 %4, %1
  br i1 %5, label %6, label %7

6:                                                ; preds = %3
  tail call fastcc void @bucle_fixed_string_capacity_error(i64 noundef %4, i64 noundef %1)
  unreachable

7:                                                ; preds = %3
  %8 = add i64 %4, 1
  %9 = getelementptr inbounds nuw i8, ptr %2, i64 16
  %10 = load ptr, ptr %9, align 8
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 4
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %11, ptr align 1 %10, i64 %8, i1 false)
  %12 = trunc i64 %4 to i32
  store i32 %12, ptr %0, align 4
  ret void
}

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, target_mem: none) uwtable
define dso_local noalias noundef ptr @bucle_fixed_string_to_arc(ptr noundef readonly captures(none) %0) local_unnamed_addr #7 {
  %2 = load i32, ptr %0, align 4
  %3 = load i32, ptr @kPascalStringTypeId, align 4
  %4 = icmp eq i32 %3, 0
  br i1 %4, label %5, label %._crit_edge.i

._crit_edge.i:                                    ; preds = %1
  %idx.i1.phi.trans.insert.i = sext i32 %3 to i64
  %slot.i2.phi.trans.insert.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i1.phi.trans.insert.i
  %desc.i.pre.i = load ptr, ptr %slot.i2.phi.trans.insert.i, align 8
  br label %bucle_string_arc_from_bytes.exit

5:                                                ; preds = %1
  %count.i.i = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i = sext i32 %count.i.i to i64
  %slot.i.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i
  store ptr @kPascalStringDesc, ptr %slot.i.i, align 8
  %6 = add i32 %count.i.i, 1
  store i32 %6, ptr @bucle_arc_count, align 4
  store i32 %count.i.i, ptr @kPascalStringTypeId, align 4
  br label %bucle_string_arc_from_bytes.exit

bucle_string_arc_from_bytes.exit:                 ; preds = %._crit_edge.i, %5
  %desc.i.i = phi ptr [ %desc.i.pre.i, %._crit_edge.i ], [ @kPascalStringDesc, %5 ]
  %7 = phi i32 [ %3, %._crit_edge.i ], [ %count.i.i, %5 ]
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 4
  %9 = zext i32 %2 to i64
  %szp.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i, i64 8
  %psize.i.i = load i64, ptr %szp.i.i, align 4
  %total.i.i = add i64 %psize.i.i, 16
  %hdr.i.i = tail call ptr @malloc(i64 %total.i.i)
  store i64 1, ptr %hdr.i.i, align 4
  %10 = getelementptr inbounds nuw i8, ptr %hdr.i.i, i64 8
  store i32 %7, ptr %10, align 4
  %11 = getelementptr inbounds nuw i8, ptr %hdr.i.i, i64 12
  store i32 0, ptr %11, align 4
  %payload.i.i = getelementptr i8, ptr %hdr.i.i, i64 16
  %12 = getelementptr i8, ptr %hdr.i.i, i64 24
  store i64 %9, ptr %12, align 8
  %13 = add nuw nsw i64 %9, 1
  %14 = tail call ptr @malloc(i64 noundef %13) #22
  %15 = getelementptr i8, ptr %hdr.i.i, i64 32
  store ptr %14, ptr %15, align 8
  store i8 0, ptr %14, align 1
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %14, ptr nonnull readonly align 1 %8, i64 %9, i1 false)
  %16 = getelementptr inbounds nuw i8, ptr %14, i64 %9
  store i8 0, ptr %16, align 1
  store i64 %9, ptr %payload.i.i, align 8
  ret ptr %payload.i.i
}

; Function Attrs: mustprogress nounwind willreturn memory(readwrite, target_mem: none) uwtable
define dso_local noalias noundef ptr @bucle_string_view_concat(ptr noundef readonly captures(none) %0, i64 noundef %1, ptr noundef readonly captures(none) %2, i64 noundef %3) local_unnamed_addr #18 {
  %5 = add nsw i64 %3, %1
  %6 = add i64 %5, 1
  %7 = tail call ptr @malloc(i64 noundef %6) #22
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %7, ptr align 1 %0, i64 %1, i1 false)
  %8 = getelementptr inbounds i8, ptr %7, i64 %1
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %8, ptr align 1 %2, i64 %3, i1 false)
  %9 = getelementptr inbounds i8, ptr %7, i64 %5
  store i8 0, ptr %9, align 1
  %10 = load i32, ptr @kPascalStringTypeId, align 4
  %11 = icmp eq i32 %10, 0
  br i1 %11, label %12, label %._crit_edge.i

._crit_edge.i:                                    ; preds = %4
  %idx.i1.phi.trans.insert.i = sext i32 %10 to i64
  %slot.i2.phi.trans.insert.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i1.phi.trans.insert.i
  %desc.i.pre.i = load ptr, ptr %slot.i2.phi.trans.insert.i, align 8
  br label %bucle_string_arc_from_bytes.exit

12:                                               ; preds = %4
  %count.i.i = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i = sext i32 %count.i.i to i64
  %slot.i.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i
  store ptr @kPascalStringDesc, ptr %slot.i.i, align 8
  %13 = add i32 %count.i.i, 1
  store i32 %13, ptr @bucle_arc_count, align 4
  store i32 %count.i.i, ptr @kPascalStringTypeId, align 4
  br label %bucle_string_arc_from_bytes.exit

bucle_string_arc_from_bytes.exit:                 ; preds = %._crit_edge.i, %12
  %desc.i.i = phi ptr [ %desc.i.pre.i, %._crit_edge.i ], [ @kPascalStringDesc, %12 ]
  %14 = phi i32 [ %10, %._crit_edge.i ], [ %count.i.i, %12 ]
  %szp.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i, i64 8
  %psize.i.i = load i64, ptr %szp.i.i, align 4
  %total.i.i = add i64 %psize.i.i, 16
  %hdr.i.i = tail call ptr @malloc(i64 %total.i.i)
  store i64 1, ptr %hdr.i.i, align 4
  %15 = getelementptr inbounds nuw i8, ptr %hdr.i.i, i64 8
  store i32 %14, ptr %15, align 4
  %16 = getelementptr inbounds nuw i8, ptr %hdr.i.i, i64 12
  store i32 0, ptr %16, align 4
  %payload.i.i = getelementptr i8, ptr %hdr.i.i, i64 16
  %17 = getelementptr i8, ptr %hdr.i.i, i64 24
  store i64 %5, ptr %17, align 8
  %18 = tail call ptr @malloc(i64 noundef %6) #22
  %19 = getelementptr i8, ptr %hdr.i.i, i64 32
  store ptr %18, ptr %19, align 8
  store i8 0, ptr %18, align 1
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %18, ptr nonnull readonly align 1 %7, i64 %5, i1 false)
  %20 = getelementptr inbounds i8, ptr %18, i64 %5
  store i8 0, ptr %20, align 1
  store i64 %5, ptr %payload.i.i, align 8
  tail call void @free(ptr noundef nonnull %7)
  ret ptr %payload.i.i
}

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, target_mem: none) uwtable
define dso_local noalias noundef ptr @bucle_string_view_copy(ptr noundef readonly captures(none) %0, i64 noundef %1, i64 noundef %2, i64 noundef %3) local_unnamed_addr #7 {
  %5 = load i32, ptr @kPascalStringTypeId, align 4
  %6 = icmp eq i32 %5, 0
  br i1 %6, label %7, label %._crit_edge.i

._crit_edge.i:                                    ; preds = %4
  %idx.i1.phi.trans.insert.i = sext i32 %5 to i64
  %slot.i2.phi.trans.insert.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i1.phi.trans.insert.i
  %desc.i.pre.i = load ptr, ptr %slot.i2.phi.trans.insert.i, align 8
  br label %bucle_string_arc_from_bytes.exit

7:                                                ; preds = %4
  %count.i.i = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i = sext i32 %count.i.i to i64
  %slot.i.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i
  store ptr @kPascalStringDesc, ptr %slot.i.i, align 8
  %8 = add i32 %count.i.i, 1
  store i32 %8, ptr @bucle_arc_count, align 4
  store i32 %count.i.i, ptr @kPascalStringTypeId, align 4
  br label %bucle_string_arc_from_bytes.exit

bucle_string_arc_from_bytes.exit:                 ; preds = %._crit_edge.i, %7
  %desc.i.i = phi ptr [ %desc.i.pre.i, %._crit_edge.i ], [ @kPascalStringDesc, %7 ]
  %9 = phi i32 [ %5, %._crit_edge.i ], [ %count.i.i, %7 ]
  %10 = tail call i64 @llvm.smax.i64(i64 %2, i64 1)
  %11 = add nsw i64 %10, -1
  %12 = tail call i64 @llvm.umin.i64(i64 %11, i64 %1)
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 %12
  %14 = tail call i64 @llvm.smax.i64(i64 %3, i64 0)
  %15 = sub nsw i64 %1, %12
  %16 = tail call i64 @llvm.umin.i64(i64 %14, i64 %15)
  %szp.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i, i64 8
  %psize.i.i = load i64, ptr %szp.i.i, align 4
  %total.i.i = add i64 %psize.i.i, 16
  %hdr.i.i = tail call ptr @malloc(i64 %total.i.i)
  store i64 1, ptr %hdr.i.i, align 4
  %17 = getelementptr inbounds nuw i8, ptr %hdr.i.i, i64 8
  store i32 %9, ptr %17, align 4
  %18 = getelementptr inbounds nuw i8, ptr %hdr.i.i, i64 12
  store i32 0, ptr %18, align 4
  %payload.i.i = getelementptr i8, ptr %hdr.i.i, i64 16
  %19 = getelementptr i8, ptr %hdr.i.i, i64 24
  store i64 %16, ptr %19, align 8
  %20 = add nuw i64 %16, 1
  %21 = tail call ptr @malloc(i64 noundef %20) #22
  %22 = getelementptr i8, ptr %hdr.i.i, i64 32
  store ptr %21, ptr %22, align 8
  store i8 0, ptr %21, align 1
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %21, ptr readonly align 1 %13, i64 %16, i1 false)
  %23 = getelementptr inbounds nuw i8, ptr %21, i64 %16
  store i8 0, ptr %23, align 1
  store i64 %16, ptr %payload.i.i, align 8
  ret ptr %payload.i.i
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umin.i64(i64, i64) #12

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
define dso_local range(i64 -9223372036854775807, -9223372036854775808) i64 @bucle_string_view_pos(ptr noundef readonly captures(none) %0, i64 noundef %1, ptr noundef %2, i64 noundef %3) local_unnamed_addr #19 {
  %5 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %2, ptr noundef nonnull dereferenceable(1) %0) #23
  %6 = icmp eq ptr %5, null
  %7 = ptrtoint ptr %5 to i64
  %8 = ptrtoint ptr %2 to i64
  %reass.sub = sub i64 %7, %8
  %9 = add i64 %reass.sub, 1
  %10 = select i1 %6, i64 0, i64 %9
  ret i64 %10
}

; Function Attrs: nounwind uwtable
define dso_local void @bucle_fixed_string_insert(ptr noundef captures(none) %0, ptr noundef captures(none) %1, i64 noundef %2, ptr noundef readonly captures(none) %3, i64 noundef %4, i64 noundef %5) local_unnamed_addr #20 {
  %7 = load i32, ptr %1, align 4
  %8 = zext i32 %7 to i64
  %9 = add nsw i64 %4, %8
  %10 = icmp sgt i64 %9, %2
  br i1 %10, label %11, label %12

11:                                               ; preds = %6
  tail call fastcc void @bucle_fixed_string_capacity_error(i64 noundef %9, i64 noundef %2)
  unreachable

12:                                               ; preds = %6
  %13 = tail call i64 @llvm.smax.i64(i64 %5, i64 1)
  %14 = add nuw nsw i64 %8, 1
  %15 = tail call i64 @llvm.umin.i64(i64 %13, i64 %14)
  %16 = tail call i64 @llvm.umax.i64(i64 %4, i64 1)
  %17 = tail call ptr @malloc(i64 noundef %16) #22
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %17, ptr align 1 %3, i64 %4, i1 false)
  %18 = getelementptr i8, ptr %0, i64 %15
  %19 = getelementptr i8, ptr %18, i64 -1
  %20 = add nuw nsw i64 %8, 2
  %21 = sub nsw i64 %20, %15
  %22 = getelementptr inbounds i8, ptr %19, i64 %4
  tail call void @llvm.memmove.p0.p0.i64(ptr align 1 %22, ptr align 1 %19, i64 range(i64 -9223372036854775805, -9223372036854775807) %21, i1 false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %19, ptr align 1 %17, i64 %4, i1 false)
  tail call void @free(ptr noundef %17)
  %23 = trunc i64 %9 to i32
  store i32 %23, ptr %1, align 4
  ret void
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umax.i64(i64, i64) #12

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @bucle_fixed_string_delete(ptr noundef captures(none) %0, ptr noundef captures(none) %1, i64 noundef %2, i64 noundef %3, i64 noundef %4) local_unnamed_addr #21 {
  %6 = load i32, ptr %1, align 4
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
  %18 = add nuw nsw i64 %7, 2
  %19 = add nuw i64 %3, %16
  %20 = sub i64 %18, %19
  %21 = getelementptr inbounds nuw i8, ptr %17, i64 %16
  tail call void @llvm.memmove.p0.p0.i64(ptr align 1 %17, ptr align 1 %21, i64 range(i64 -9223372036854775805, -9223372036854775807) %20, i1 false)
  %22 = trunc i64 %16 to i32
  %23 = sub i32 %6, %22
  store i32 %23, ptr %1, align 4
  br label %24

24:                                               ; preds = %5, %13
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @bucle_fixed_string_print(ptr noundef %0) local_unnamed_addr #13 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 4
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_02DKCKIIND@?$CFs?$AA@", ptr noundef nonnull %2) #23
  ret void
}

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #0

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #0

attributes #0 = { nofree nounwind }
attributes #1 = { mustprogress nounwind willreturn memory(readwrite, target_mem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #2 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #3 = { mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #4 = { mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem: none) "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #5 = { mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem: none) "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #6 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite, errnomem: write) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #7 = { mustprogress nofree nounwind willreturn memory(readwrite, target_mem: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #8 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #9 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #10 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: read) "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #11 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #12 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #13 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #14 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #15 = { mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #16 = { cold nofree noreturn nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #17 = { nofree noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #18 = { mustprogress nounwind willreturn memory(readwrite, target_mem: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #19 = { mustprogress nofree norecurse nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #20 = { nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #21 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #22 = { allocsize(0) }
attributes #23 = { nounwind }
attributes #24 = { cold noreturn nounwind }

!llvm.dbg.cu = !{!0, !2}
!llvm.ident = !{!4}
!llvm.module.flags = !{!5, !6, !7, !8}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 23.0.0git (https://github.com/llvm/llvm-project.git 537f1240c9cd0ea7fdd4355400e2a8868d09ead5)", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "E:/Pavel/Sandbox/buchar-claude/languages/pascalli/runtime\\pascalli_string_rt.c", directory: "E:\\Pavel\\Sandbox\\buchar-claude\\out\\build\\clang-release-dev-win")
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "clang version 23.0.0git (https://github.com/llvm/llvm-project.git 537f1240c9cd0ea7fdd4355400e2a8868d09ead5)", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "E:/Pavel/Sandbox/buchar-claude/src/compiler/backend/runtime/fragments\\bucle_string_rt.c", directory: "E:\\Pavel\\Sandbox\\buchar-claude\\out\\build\\clang-release-dev-win")
!4 = !{!"clang version 23.0.0git (https://github.com/llvm/llvm-project.git 537f1240c9cd0ea7fdd4355400e2a8868d09ead5)"}
!5 = !{i32 2, !"Debug Info Version", i32 3}
!6 = !{i32 8, !"PIC Level", i32 2}
!7 = !{i32 7, !"uwtable", i32 2}
!8 = !{i32 1, !"MaxTLSAlign", i32 65536}
!9 = !{ptr @bucle_arc_release}
