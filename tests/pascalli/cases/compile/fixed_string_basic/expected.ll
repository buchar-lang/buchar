; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

%struct.BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }

$"??_C@_06ICGJLFIM@string?$AA@" = comdat any

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@.str.lit.21 = private unnamed_addr constant [6 x i8] c"hello\00", align 1
@.str.lit.42 = private unnamed_addr constant [4 x i8] c"ell\00", align 1
@.str.lit.72 = private unnamed_addr constant [6 x i8] c"other\00", align 1
@kPascalStringTypeId = internal unnamed_addr global i32 0, align 4
@kPascalStringDesc = internal constant %struct.BucleArcTypeDesc { ptr @"??_C@_06ICGJLFIM@string?$AA@", i64 24, ptr @pascal_string_arc_destructor, ptr null, ptr null, ptr null }, align 8
@"??_C@_06ICGJLFIM@string?$AA@" = internal unnamed_addr constant [7 x i8] c"string\00", comdat, align 1
@.fmt.i64 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@.str.true = private unnamed_addr constant [5 x i8] c"true\00", align 1
@.str.false = private unnamed_addr constant [6 x i8] c"false\00", align 1
@.fmt.pascal.fixed.noeol = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@.fmt.pascal.fixed.capacity = private unnamed_addr constant [76 x i8] c"runtime error: fixed-string capacity exceeded (length=%llu, capacity=%llu)\0A\00", align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat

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
  br label %pascal_fixed_string_from_arc.exit

13:                                               ; preds = %pascal_string_from_literal.exit
  %count.i.i.i = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i.i = sext i32 %count.i.i.i to i64
  %slot.i.i.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i.i
  store ptr @kPascalStringDesc, ptr %slot.i.i.i, align 8
  %14 = add i32 %count.i.i.i, 1
  store i32 %14, ptr @bucle_arc_count, align 4
  store i32 %count.i.i.i, ptr @kPascalStringTypeId, align 4
  br label %pascal_fixed_string_from_arc.exit

pascal_fixed_string_from_arc.exit:                ; preds = %13, %._crit_edge.i.i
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
  %18 = tail call dereferenceable_or_null(6) ptr @malloc(i64 noundef 6) #24
  %19 = getelementptr i8, ptr %hdr.i.i.i, i64 32
  store ptr %18, ptr %19, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(5) %18, ptr noundef nonnull readonly align 4 dereferenceable(5) %6, i64 5, i1 false)
  %20 = getelementptr inbounds nuw i8, ptr %18, i64 5
  store i8 0, ptr %20, align 1
  store i64 5, ptr %payload.i.i.i, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(6) %8, ptr noundef nonnull align 1 dereferenceable(6) %18, i64 6, i1 false)
  store i32 5, ptr %7, align 8
  %21 = call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.pascal.fixed.noeol, ptr nonnull %6)
  %putchar.i = call i32 @putchar(i32 10)
  %22 = call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.pascal.fixed.noeol, ptr nonnull %8)
  %putchar.i7 = call i32 @putchar(i32 10)
  %23 = load i32, ptr %5, align 8
  %24 = zext i32 %23 to i64
  %25 = call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %24)
  %putchar.i8 = call i32 @putchar(i32 10)
  %26 = load i32, ptr @kPascalStringTypeId, align 4
  %27 = icmp eq i32 %26, 0
  br i1 %27, label %28, label %pascal_string_from_literal.exit22

28:                                               ; preds = %pascal_fixed_string_from_arc.exit
  %count.i.i19 = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i20 = sext i32 %count.i.i19 to i64
  %slot.i.i21 = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i20
  store ptr @kPascalStringDesc, ptr %slot.i.i21, align 8
  %29 = add i32 %count.i.i19, 1
  store i32 %29, ptr @bucle_arc_count, align 4
  store i32 %count.i.i19, ptr @kPascalStringTypeId, align 4
  br label %pascal_string_from_literal.exit22

pascal_string_from_literal.exit22:                ; preds = %pascal_fixed_string_from_arc.exit, %28
  %30 = call dereferenceable_or_null(2) ptr @malloc(i64 noundef 2) #24
  store i8 33, ptr %30, align 1
  %31 = getelementptr inbounds nuw i8, ptr %30, i64 1
  store i8 0, ptr %31, align 1
  %32 = load i32, ptr %5, align 8
  %33 = zext i32 %32 to i64
  %34 = call ptr @pascal_string_view_concat(ptr nonnull %6, i64 %33, ptr nonnull %30, i64 1)
  %35 = getelementptr inbounds nuw i8, ptr %34, i64 16
  %36 = load ptr, ptr %35, align 8
  %37 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.pascal.fixed.noeol, ptr noundef %36) #25
  %putchar.i23 = call i32 @putchar(i32 10)
  %38 = load i32, ptr %7, align 8
  %39 = zext i32 %38 to i64
  %40 = load i32, ptr @kPascalStringTypeId, align 4
  %41 = icmp eq i32 %40, 0
  br i1 %41, label %42, label %pascal_string_view_copy.exit

42:                                               ; preds = %pascal_string_from_literal.exit22
  %count.i.i.i34 = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i.i35 = sext i32 %count.i.i.i34 to i64
  %slot.i.i.i36 = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i.i35
  store ptr @kPascalStringDesc, ptr %slot.i.i.i36, align 8
  %43 = add i32 %count.i.i.i34, 1
  store i32 %43, ptr @bucle_arc_count, align 4
  store i32 %count.i.i.i34, ptr @kPascalStringTypeId, align 4
  br label %pascal_string_view_copy.exit

pascal_string_view_copy.exit:                     ; preds = %pascal_string_from_literal.exit22, %42
  %44 = icmp ne i32 %38, 0
  %45 = zext i1 %44 to i64
  %46 = getelementptr i8, ptr %8, i64 %45
  %47 = sub nsw i64 %39, %45
  %48 = call i64 @llvm.umin.i64(i64 %47, i64 3)
  %49 = add nuw nsw i64 %48, 1
  %50 = call ptr @malloc(i64 noundef %49) #24
  store i8 0, ptr %50, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %50, ptr readonly align 1 %46, i64 %48, i1 false)
  %51 = getelementptr inbounds nuw i8, ptr %50, i64 %48
  store i8 0, ptr %51, align 1
  %52 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.pascal.fixed.noeol, ptr noundef nonnull %50) #25
  %putchar.i37 = call i32 @putchar(i32 10)
  %53 = load i32, ptr @kPascalStringTypeId, align 4
  %54 = icmp eq i32 %53, 0
  br i1 %54, label %55, label %pascal_string_from_literal.exit51

55:                                               ; preds = %pascal_string_view_copy.exit
  %count.i.i48 = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i49 = sext i32 %count.i.i48 to i64
  %slot.i.i50 = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i49
  store ptr @kPascalStringDesc, ptr %slot.i.i50, align 8
  %56 = add i32 %count.i.i48, 1
  store i32 %56, ptr @bucle_arc_count, align 4
  store i32 %count.i.i48, ptr @kPascalStringTypeId, align 4
  br label %pascal_string_from_literal.exit51

pascal_string_from_literal.exit51:                ; preds = %pascal_string_view_copy.exit, %55
  %57 = call dereferenceable_or_null(4) ptr @malloc(i64 noundef 4) #24
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(3) %57, ptr noundef nonnull align 1 dereferenceable(3) @.str.lit.42, i64 3, i1 false)
  %58 = getelementptr inbounds nuw i8, ptr %57, i64 3
  store i8 0, ptr %58, align 1
  %59 = call ptr @strstr(ptr nonnull dereferenceable(1) %6, ptr nonnull readonly dereferenceable(1) %57)
  %.not.i52 = icmp eq ptr %59, null
  %60 = ptrtoint ptr %6 to i64
  %61 = ptrtoint ptr %59 to i64
  %reass.sub = sub i64 %61, %60
  %62 = add i64 %reass.sub, 1
  %common.ret.op.i = select i1 %.not.i52, i64 0, i64 %62
  %63 = call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %common.ret.op.i)
  %putchar.i53 = call i32 @putchar(i32 10)
  %64 = load i32, ptr @kPascalStringTypeId, align 4
  %65 = icmp eq i32 %64, 0
  br i1 %65, label %66, label %pascal_string_from_literal.exit67

66:                                               ; preds = %pascal_string_from_literal.exit51
  %count.i.i64 = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i65 = sext i32 %count.i.i64 to i64
  %slot.i.i66 = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i65
  store ptr @kPascalStringDesc, ptr %slot.i.i66, align 8
  %67 = add i32 %count.i.i64, 1
  store i32 %67, ptr @bucle_arc_count, align 4
  store i32 %count.i.i64, ptr @kPascalStringTypeId, align 4
  br label %pascal_string_from_literal.exit67

pascal_string_from_literal.exit67:                ; preds = %pascal_string_from_literal.exit51, %66
  %68 = load i32, ptr %7, align 8
  %69 = zext i32 %68 to i64
  %70 = add nuw nsw i64 %69, 1
  %.not.i68 = icmp ugt i32 %68, 15
  br i1 %.not.i68, label %overflow.i69, label %pascal_fixed_string_ref_insert.exit

overflow.i69:                                     ; preds = %pascal_string_from_literal.exit67
  call fastcc void @pascal_fixed_string_capacity_error(i64 %70, i64 16)
  unreachable

pascal_fixed_string_ref_insert.exit:              ; preds = %pascal_string_from_literal.exit67
  %71 = call i64 @llvm.umin.i64(i64 %70, i64 2)
  %72 = getelementptr i8, ptr %8, i64 %71
  %73 = getelementptr i8, ptr %72, i64 -1
  %74 = add nuw nsw i64 %69, 2
  %75 = sub nuw nsw i64 %74, %71
  call void @llvm.memmove.p0.p0.i64(ptr align 1 %72, ptr align 1 %73, i64 %75, i1 false)
  store i8 88, ptr %73, align 1
  %76 = trunc nuw nsw i64 %70 to i32
  store i32 %76, ptr %7, align 8
  %77 = icmp samesign ugt i32 %68, 1
  br i1 %77, label %mutate.i, label %pascal_fixed_string_ref_delete.exit

mutate.i:                                         ; preds = %pascal_fixed_string_ref_insert.exit
  %78 = add nsw i64 %69, -1
  %79 = call i64 @llvm.umin.i64(i64 %78, i64 2)
  %80 = getelementptr inbounds nuw i8, ptr %7, i64 6
  %81 = getelementptr i8, ptr %80, i64 %79
  %82 = sub nuw nsw i64 %69, %79
  call void @llvm.memmove.p0.p0.i64(ptr nonnull align 2 %80, ptr align 1 %81, i64 %82, i1 false)
  %83 = trunc nuw nsw i64 %79 to i32
  %84 = sub nsw i32 %76, %83
  store i32 %84, ptr %7, align 8
  br label %pascal_fixed_string_ref_delete.exit

pascal_fixed_string_ref_delete.exit:              ; preds = %pascal_fixed_string_ref_insert.exit, %mutate.i
  %85 = call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.pascal.fixed.noeol, ptr nonnull %8)
  %putchar.i70 = call i32 @putchar(i32 10)
  %86 = load i32, ptr %5, align 8
  %87 = icmp eq i32 %86, 5
  br i1 %87, label %pascal_string_view_equal.exit, label %pascal_string_view_equal.exit.thread

pascal_string_view_equal.exit:                    ; preds = %pascal_fixed_string_ref_delete.exit
  %88 = call i32 @memcmp(ptr nonnull readonly dereferenceable(5) %6, ptr nonnull readonly dereferenceable(5) %18, i64 5)
  %.fr = freeze i32 %88
  %89 = icmp eq i32 %.fr, 0
  %spec.select = select i1 %89, ptr @.str.true, ptr @.str.false
  br label %pascal_string_view_equal.exit.thread

pascal_string_view_equal.exit.thread:             ; preds = %pascal_string_view_equal.exit, %pascal_fixed_string_ref_delete.exit
  %90 = phi ptr [ @.str.false, %pascal_fixed_string_ref_delete.exit ], [ %spec.select, %pascal_string_view_equal.exit ]
  %91 = call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.pascal.fixed.noeol, ptr nonnull %90)
  %putchar.i72 = call i32 @putchar(i32 10)
  %92 = load i32, ptr @kPascalStringTypeId, align 4
  %93 = icmp eq i32 %92, 0
  br i1 %93, label %94, label %pascal_string_from_literal.exit86

94:                                               ; preds = %pascal_string_view_equal.exit.thread
  %count.i.i83 = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i84 = sext i32 %count.i.i83 to i64
  %slot.i.i85 = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i84
  store ptr @kPascalStringDesc, ptr %slot.i.i85, align 8
  %95 = add i32 %count.i.i83, 1
  store i32 %95, ptr @bucle_arc_count, align 4
  store i32 %count.i.i83, ptr @kPascalStringTypeId, align 4
  br label %pascal_string_from_literal.exit86

pascal_string_from_literal.exit86:                ; preds = %pascal_string_view_equal.exit.thread, %94
  %96 = call dereferenceable_or_null(6) ptr @malloc(i64 noundef 6) #24
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(5) %96, ptr noundef nonnull align 1 dereferenceable(5) @.str.lit.72, i64 5, i1 false)
  %97 = load i32, ptr %5, align 8
  %98 = icmp eq i32 %97, 5
  br i1 %98, label %pascal_string_view_equal.exit89, label %pascal_string_view_equal.exit89.thread

pascal_string_view_equal.exit89:                  ; preds = %pascal_string_from_literal.exit86
  %99 = call i32 @memcmp(ptr nonnull readonly dereferenceable(5) %6, ptr nonnull readonly dereferenceable(5) %96, i64 5)
  %.fr96 = freeze i32 %99
  %.not = icmp eq i32 %.fr96, 0
  br i1 %.not, label %do_free.i, label %pascal_string_view_equal.exit89.thread

pascal_string_view_equal.exit89.thread:           ; preds = %pascal_string_from_literal.exit86, %pascal_string_view_equal.exit89
  br label %do_free.i

do_free.i:                                        ; preds = %pascal_string_view_equal.exit89, %pascal_string_view_equal.exit89.thread
  %100 = phi ptr [ @.str.true, %pascal_string_view_equal.exit89.thread ], [ @.str.false, %pascal_string_view_equal.exit89 ]
  %101 = call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.pascal.fixed.noeol, ptr nonnull %100)
  %putchar.i90 = call i32 @putchar(i32 10)
  store i64 0, ptr %hdr.i.i.i, align 4
  %idx.i = sext i32 %tid.i to i64
  %slot.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %102 = icmp eq ptr %dtor.i, null
  br i1 %102, label %bucle_arc_release.exit, label %call_dtor.i

call_dtor.i:                                      ; preds = %do_free.i
  call void %dtor.i(ptr nonnull %payload.i.i.i), !inline_history !7
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %do_free.i, %call_dtor.i
  call void @free(ptr nonnull %hdr.i.i.i)
  ret i32 0
}

; Function Attrs: nofree
define void @pascal_fixed_string_init_literal(ptr writeonly captures(none) %0, i64 %1, ptr readonly captures(none) %2, i64 %3) local_unnamed_addr #0 {
entry:
  %.not = icmp ugt i64 %3, %1
  br i1 %.not, label %overflow, label %copy

copy:                                             ; preds = %entry
  %4 = getelementptr i8, ptr %0, i64 4
  %5 = add i64 %3, 1
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %4, ptr align 1 %2, i64 %5, i1 false)
  %6 = trunc i64 %3 to i32
  store i32 %6, ptr %0, align 4
  ret void

overflow:                                         ; preds = %entry
  tail call fastcc void @pascal_fixed_string_capacity_error(i64 %3, i64 %1)
  unreachable
}

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, target_mem: none)
define noalias noundef ptr @pascal_fixed_string_to_arc(ptr readonly captures(none) %0) local_unnamed_addr #1 {
entry:
  %1 = load i32, ptr %0, align 4
  %2 = load i32, ptr @kPascalStringTypeId, align 4
  %3 = icmp eq i32 %2, 0
  br i1 %3, label %4, label %._crit_edge.i

._crit_edge.i:                                    ; preds = %entry
  %idx.i1.phi.trans.insert.i = sext i32 %2 to i64
  %slot.i2.phi.trans.insert.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i1.phi.trans.insert.i
  %desc.i.pre.i = load ptr, ptr %slot.i2.phi.trans.insert.i, align 8
  br label %pascal_string_from_literal.exit

4:                                                ; preds = %entry
  %count.i.i = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i = sext i32 %count.i.i to i64
  %slot.i.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i
  store ptr @kPascalStringDesc, ptr %slot.i.i, align 8
  %5 = add i32 %count.i.i, 1
  store i32 %5, ptr @bucle_arc_count, align 4
  store i32 %count.i.i, ptr @kPascalStringTypeId, align 4
  br label %pascal_string_from_literal.exit

pascal_string_from_literal.exit:                  ; preds = %._crit_edge.i, %4
  %desc.i.i = phi ptr [ %desc.i.pre.i, %._crit_edge.i ], [ @kPascalStringDesc, %4 ]
  %6 = phi i32 [ %2, %._crit_edge.i ], [ %count.i.i, %4 ]
  %7 = getelementptr i8, ptr %0, i64 4
  %8 = zext i32 %1 to i64
  %szp.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i, i64 8
  %psize.i.i = load i64, ptr %szp.i.i, align 4
  %total.i.i = add i64 %psize.i.i, 16
  %hdr.i.i = tail call ptr @malloc(i64 %total.i.i)
  store i64 1, ptr %hdr.i.i, align 4
  %9 = getelementptr inbounds nuw i8, ptr %hdr.i.i, i64 8
  store i32 %6, ptr %9, align 4
  %10 = getelementptr inbounds nuw i8, ptr %hdr.i.i, i64 12
  store i32 0, ptr %10, align 4
  %payload.i.i = getelementptr i8, ptr %hdr.i.i, i64 16
  %11 = getelementptr i8, ptr %hdr.i.i, i64 24
  store i64 %8, ptr %11, align 8
  %12 = add nuw nsw i64 %8, 1
  %13 = tail call ptr @malloc(i64 noundef %12) #24
  %14 = getelementptr i8, ptr %hdr.i.i, i64 32
  store ptr %13, ptr %14, align 8
  store i8 0, ptr %13, align 1
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %13, ptr readonly align 1 %7, i64 %8, i1 false)
  %15 = getelementptr inbounds nuw i8, ptr %13, i64 %8
  store i8 0, ptr %15, align 1
  store i64 %8, ptr %payload.i.i, align 8
  ret ptr %payload.i.i
}

; Function Attrs: nofree
define void @pascal_fixed_string_from_arc(ptr writeonly captures(none) %0, i64 %1, ptr readonly captures(none) %2) local_unnamed_addr #0 {
entry:
  %3 = load i64, ptr %2, align 8
  %.not = icmp ugt i64 %3, %1
  br i1 %.not, label %overflow, label %copy

copy:                                             ; preds = %entry
  %4 = getelementptr inbounds nuw i8, ptr %2, i64 16
  %5 = load ptr, ptr %4, align 8
  %6 = getelementptr i8, ptr %0, i64 4
  %7 = add i64 %3, 1
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %6, ptr align 1 %5, i64 %7, i1 false)
  %8 = trunc i64 %3 to i32
  store i32 %8, ptr %0, align 4
  ret void

overflow:                                         ; preds = %entry
  tail call fastcc void @pascal_fixed_string_capacity_error(i64 %3, i64 %1)
  unreachable
}

; Function Attrs: nofree nounwind
define void @write_fixed_cstr(ptr %0) local_unnamed_addr #2 {
entry:
  %1 = getelementptr i8, ptr %0, i64 4
  %2 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.pascal.fixed.noeol, ptr %1)
  ret void
}

; Function Attrs: nofree nounwind
define void @write_newline() local_unnamed_addr #2 {
entry:
  %putchar = tail call i32 @putchar(i32 10)
  ret void
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none)
define ptr @pascal_fixed_string_view_data(ptr readnone captures(ret: address, provenance) %0) local_unnamed_addr #3 {
entry:
  %1 = getelementptr i8, ptr %0, i64 4
  ret ptr %1
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read)
define range(i64 0, 4294967296) i64 @pascal_fixed_string_view_length(ptr readonly captures(none) %0) local_unnamed_addr #4 {
entry:
  %1 = load i32, ptr %0, align 4
  %2 = zext i32 %1 to i64
  ret i64 %2
}

; Function Attrs: nofree nounwind
define void @write_i64(i64 %0) local_unnamed_addr #2 {
entry:
  %1 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %0)
  ret void
}

; Function Attrs: mustprogress nounwind willreturn memory(readwrite, target_mem: none)
define noalias noundef ptr @pascal_string_view_concat(ptr readonly captures(none) %0, i64 %1, ptr readonly captures(none) %2, i64 %3) local_unnamed_addr #5 {
entry:
  %4 = add i64 %3, %1
  %5 = add i64 %4, 1
  %6 = tail call ptr @malloc(i64 %5)
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %6, ptr align 1 %0, i64 %1, i1 false)
  %7 = getelementptr i8, ptr %6, i64 %1
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %7, ptr align 1 %2, i64 %3, i1 false)
  %8 = getelementptr i8, ptr %6, i64 %4
  store i8 0, ptr %8, align 1
  %9 = load i32, ptr @kPascalStringTypeId, align 4
  %10 = icmp eq i32 %9, 0
  br i1 %10, label %11, label %._crit_edge.i

._crit_edge.i:                                    ; preds = %entry
  %idx.i1.phi.trans.insert.i = sext i32 %9 to i64
  %slot.i2.phi.trans.insert.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i1.phi.trans.insert.i
  %desc.i.pre.i = load ptr, ptr %slot.i2.phi.trans.insert.i, align 8
  br label %pascal_string_from_literal.exit

11:                                               ; preds = %entry
  %count.i.i = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i = sext i32 %count.i.i to i64
  %slot.i.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i
  store ptr @kPascalStringDesc, ptr %slot.i.i, align 8
  %12 = add i32 %count.i.i, 1
  store i32 %12, ptr @bucle_arc_count, align 4
  store i32 %count.i.i, ptr @kPascalStringTypeId, align 4
  br label %pascal_string_from_literal.exit

pascal_string_from_literal.exit:                  ; preds = %._crit_edge.i, %11
  %desc.i.i = phi ptr [ %desc.i.pre.i, %._crit_edge.i ], [ @kPascalStringDesc, %11 ]
  %13 = phi i32 [ %9, %._crit_edge.i ], [ %count.i.i, %11 ]
  %szp.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i, i64 8
  %psize.i.i = load i64, ptr %szp.i.i, align 4
  %total.i.i = add i64 %psize.i.i, 16
  %hdr.i.i = tail call ptr @malloc(i64 %total.i.i)
  store i64 1, ptr %hdr.i.i, align 4
  %14 = getelementptr inbounds nuw i8, ptr %hdr.i.i, i64 8
  store i32 %13, ptr %14, align 4
  %15 = getelementptr inbounds nuw i8, ptr %hdr.i.i, i64 12
  store i32 0, ptr %15, align 4
  %payload.i.i = getelementptr i8, ptr %hdr.i.i, i64 16
  %16 = getelementptr i8, ptr %hdr.i.i, i64 24
  store i64 %4, ptr %16, align 8
  %17 = tail call ptr @malloc(i64 noundef %5) #24
  %18 = getelementptr i8, ptr %hdr.i.i, i64 32
  store ptr %17, ptr %18, align 8
  store i8 0, ptr %17, align 1
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %17, ptr nonnull readonly align 1 %6, i64 %4, i1 false)
  %19 = getelementptr inbounds i8, ptr %17, i64 %4
  store i8 0, ptr %19, align 1
  store i64 %4, ptr %payload.i.i, align 8
  tail call void @free(ptr nonnull %6)
  ret ptr %payload.i.i
}

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, target_mem: none)
define noalias noundef ptr @pascal_string_view_copy(ptr readonly captures(none) %0, i64 %1, i64 %2, i64 %3) local_unnamed_addr #1 {
entry:
  %4 = load i32, ptr @kPascalStringTypeId, align 4
  %5 = icmp eq i32 %4, 0
  br i1 %5, label %6, label %._crit_edge.i

._crit_edge.i:                                    ; preds = %entry
  %idx.i1.phi.trans.insert.i = sext i32 %4 to i64
  %slot.i2.phi.trans.insert.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i1.phi.trans.insert.i
  %desc.i.pre.i = load ptr, ptr %slot.i2.phi.trans.insert.i, align 8
  br label %pascal_string_from_literal.exit

6:                                                ; preds = %entry
  %count.i.i = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i = sext i32 %count.i.i to i64
  %slot.i.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i
  store ptr @kPascalStringDesc, ptr %slot.i.i, align 8
  %7 = add i32 %count.i.i, 1
  store i32 %7, ptr @bucle_arc_count, align 4
  store i32 %count.i.i, ptr @kPascalStringTypeId, align 4
  br label %pascal_string_from_literal.exit

pascal_string_from_literal.exit:                  ; preds = %._crit_edge.i, %6
  %desc.i.i = phi ptr [ %desc.i.pre.i, %._crit_edge.i ], [ @kPascalStringDesc, %6 ]
  %8 = phi i32 [ %4, %._crit_edge.i ], [ %count.i.i, %6 ]
  %9 = tail call i64 @llvm.smax.i64(i64 %2, i64 1)
  %10 = add nsw i64 %9, -1
  %11 = tail call i64 @llvm.umin.i64(i64 %10, i64 %1)
  %12 = getelementptr i8, ptr %0, i64 %11
  %13 = tail call i64 @llvm.smax.i64(i64 %3, i64 0)
  %14 = sub i64 %1, %11
  %15 = tail call i64 @llvm.umin.i64(i64 %13, i64 %14)
  %szp.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i, i64 8
  %psize.i.i = load i64, ptr %szp.i.i, align 4
  %total.i.i = add i64 %psize.i.i, 16
  %hdr.i.i = tail call ptr @malloc(i64 %total.i.i)
  store i64 1, ptr %hdr.i.i, align 4
  %16 = getelementptr inbounds nuw i8, ptr %hdr.i.i, i64 8
  store i32 %8, ptr %16, align 4
  %17 = getelementptr inbounds nuw i8, ptr %hdr.i.i, i64 12
  store i32 0, ptr %17, align 4
  %payload.i.i = getelementptr i8, ptr %hdr.i.i, i64 16
  %18 = getelementptr i8, ptr %hdr.i.i, i64 24
  store i64 %15, ptr %18, align 8
  %19 = add nuw i64 %15, 1
  %20 = tail call ptr @malloc(i64 noundef %19) #24
  %21 = getelementptr i8, ptr %hdr.i.i, i64 32
  store ptr %20, ptr %21, align 8
  store i8 0, ptr %20, align 1
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %20, ptr readonly align 1 %12, i64 %15, i1 false)
  %22 = getelementptr inbounds nuw i8, ptr %20, i64 %15
  store i8 0, ptr %22, align 1
  store i64 %15, ptr %payload.i.i, align 8
  ret ptr %payload.i.i
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(argmem: read)
define i64 @pascal_string_view_pos(ptr readonly captures(none) %0, i64 %1, ptr %2, i64 %3) local_unnamed_addr #6 {
entry:
  %4 = tail call ptr @strstr(ptr nonnull dereferenceable(1) %2, ptr nonnull dereferenceable(1) %0)
  %.not = icmp eq ptr %4, null
  %5 = ptrtoint ptr %2 to i64
  %6 = ptrtoint ptr %4 to i64
  %reass.sub = sub i64 %6, %5
  %7 = add i64 %reass.sub, 1
  %common.ret.op = select i1 %.not, i64 0, i64 %7
  ret i64 %common.ret.op
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none)
define ptr @pascal_fixed_string_ref_length_address(ptr readnone returned captures(ret: address, provenance) %0) local_unnamed_addr #3 {
entry:
  ret ptr %0
}

define void @pascal_fixed_string_ref_insert(ptr captures(none) %0, ptr captures(none) %1, i64 %2, ptr readonly captures(none) %3, i64 %4, i64 %5) local_unnamed_addr {
entry:
  %6 = load i32, ptr %1, align 4
  %7 = zext i32 %6 to i64
  %8 = add i64 %4, %7
  %.not = icmp ugt i64 %8, %2
  br i1 %.not, label %overflow, label %copy

copy:                                             ; preds = %entry
  %9 = tail call i64 @llvm.smax.i64(i64 %5, i64 1)
  %10 = add nuw nsw i64 %7, 1
  %11 = tail call i64 @llvm.umin.i64(i64 %9, i64 %10)
  %12 = tail call i64 @llvm.umax.i64(i64 %4, i64 1)
  %13 = tail call ptr @malloc(i64 %12)
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %13, ptr align 1 %3, i64 %4, i1 false)
  %14 = getelementptr i8, ptr %0, i64 %11
  %15 = getelementptr i8, ptr %14, i64 -1
  %16 = getelementptr i8, ptr %15, i64 %4
  %17 = sub nsw i64 %7, %11
  %18 = add nsw i64 %17, 2
  tail call void @llvm.memmove.p0.p0.i64(ptr align 1 %16, ptr align 1 %15, i64 %18, i1 false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %15, ptr align 1 %13, i64 %4, i1 false)
  tail call void @free(ptr %13)
  %19 = trunc i64 %8 to i32
  store i32 %19, ptr %1, align 4
  ret void

overflow:                                         ; preds = %entry
  tail call fastcc void @pascal_fixed_string_capacity_error(i64 %8, i64 %2)
  unreachable
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define void @pascal_fixed_string_ref_delete(ptr captures(none) %0, ptr captures(none) %1, i64 %2, i64 %3, i64 %4) local_unnamed_addr #7 {
entry:
  %5 = load i32, ptr %1, align 4
  %6 = zext i32 %5 to i64
  %7 = icmp ule i64 %3, %6
  %8 = icmp sgt i64 %3, 0
  %9 = and i1 %8, %7
  %10 = icmp sgt i64 %4, 0
  %11 = and i1 %10, %9
  br i1 %11, label %mutate, label %done

mutate:                                           ; preds = %entry
  %12 = add nsw i64 %3, -1
  %13 = sub nsw i64 %6, %12
  %14 = tail call i64 @llvm.umin.i64(i64 %4, i64 %13)
  %15 = getelementptr i8, ptr %0, i64 %12
  %16 = getelementptr i8, ptr %15, i64 %14
  %17 = add nuw nsw i64 %6, 2
  %18 = add nuw i64 %3, %14
  %19 = sub i64 %17, %18
  tail call void @llvm.memmove.p0.p0.i64(ptr align 1 %15, ptr align 1 %16, i64 %19, i1 false)
  %20 = trunc i64 %14 to i32
  %21 = sub i32 %5, %20
  store i32 %21, ptr %1, align 4
  br label %done

done:                                             ; preds = %mutate, %entry
  ret void
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(argmem: read)
define range(i64 0, 2) i64 @pascal_string_view_equal(ptr readonly captures(none) %0, i64 %1, ptr readonly captures(none) %2, i64 %3) local_unnamed_addr #6 {
entry:
  %4 = icmp eq i64 %1, %3
  br i1 %4, label %compare, label %common.ret

common.ret:                                       ; preds = %entry, %compare
  %common.ret.op = phi i64 [ %7, %compare ], [ 0, %entry ]
  ret i64 %common.ret.op

compare:                                          ; preds = %entry
  %5 = tail call i32 @memcmp(ptr %0, ptr %2, i64 %1)
  %6 = icmp eq i32 %5, 0
  %7 = zext i1 %6 to i64
  br label %common.ret
}

; Function Attrs: nofree nounwind
define void @write_bool(i1 %0) local_unnamed_addr #2 {
entry:
  %1 = select i1 %0, ptr @.str.true, ptr @.str.false
  %2 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.pascal.fixed.noeol, ptr nonnull %1)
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
define internal void @pascal_string_arc_destructor(ptr noundef readonly captures(none) %0) #8 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8
  tail call void @free(ptr noundef %3)
  ret void
}

; Function Attrs: mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local void @free(ptr allocptr noundef captures(none)) local_unnamed_addr #9

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem: none) uwtable
define dso_local void @pascal_strings_init() local_unnamed_addr #10 {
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
define dso_local i32 @bucle_arc_register_type(ptr noundef %0) local_unnamed_addr #11 {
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
define dso_local noalias noundef ptr @bucle_arc_alloc(i32 noundef %0) local_unnamed_addr #12 {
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
declare dso_local noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #13

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, target_mem: none) uwtable
define dso_local noalias noundef ptr @pascal_string_from_literal(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #14 {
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
  %13 = tail call ptr @malloc(i64 noundef %12) #24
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
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #15

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define dso_local noundef ptr @bucle_arc_retain(ptr noundef returned captures(address_is_null, ret: address, provenance) %0) local_unnamed_addr #16 {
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
declare dso_local i32 @memcmp(ptr noundef captures(none), ptr noundef captures(none), i64 noundef) local_unnamed_addr #17

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare dso_local ptr @strstr(ptr noundef, ptr noundef captures(none)) local_unnamed_addr #17

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local ptr @pascal_string_view_data(ptr noundef readonly captures(none) %0) local_unnamed_addr #18 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8
  ret ptr %3
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @pascal_string_view_length(ptr noundef readonly captures(none) %0) local_unnamed_addr #18 {
  %2 = load i64, ptr %0, align 8
  ret i64 %2
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @write_cstr(ptr noundef readonly captures(none) %0) local_unnamed_addr #19 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.pascal.fixed.noeol, ptr noundef %3) #25
  ret void
}

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #20

; Function Attrs: cold nofree noreturn
define internal fastcc void @pascal_fixed_string_capacity_error(i64 %0, i64 %1) unnamed_addr #21 {
entry:
  %2 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.pascal.fixed.capacity, i64 %0, i64 %1)
  tail call void @exit(i32 1) #26
  unreachable
}

; Function Attrs: nofree
declare void @exit(i32) local_unnamed_addr #0

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #2

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smax.i64(i64, i64) #22

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umin.i64(i64, i64) #22

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umax.i64(i64, i64) #22

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memmove.p0.p0.i64(ptr writeonly captures(none), ptr readonly captures(none), i64, i1 immarg) #23

attributes #0 = { nofree }
attributes #1 = { mustprogress nofree nounwind willreturn memory(readwrite, target_mem: none) }
attributes #2 = { nofree nounwind }
attributes #3 = { mustprogress nofree norecurse nosync nounwind willreturn memory(none) }
attributes #4 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) }
attributes #5 = { mustprogress nounwind willreturn memory(readwrite, target_mem: none) }
attributes #6 = { mustprogress nofree norecurse nounwind willreturn memory(argmem: read) }
attributes #7 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) }
attributes #8 = { mustprogress nounwind willreturn memory(readwrite, target_mem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #9 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #10 = { mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #11 = { mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem: none) "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #12 = { mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem: none) "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #13 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite, errnomem: write) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #14 = { mustprogress nofree nounwind willreturn memory(readwrite, target_mem: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #15 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #16 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #17 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: read) "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #18 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #19 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #20 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #21 = { cold nofree noreturn }
attributes #22 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #23 = { nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #24 = { allocsize(0) }
attributes #25 = { nounwind }
attributes #26 = { cold }

!llvm.dbg.cu = !{!0}
!llvm.ident = !{!2}
!llvm.module.flags = !{!3, !4, !5, !6}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 23.0.0git (https://github.com/llvm/llvm-project.git 537f1240c9cd0ea7fdd4355400e2a8868d09ead5)", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "E:/Pavel/Sandbox/buchar-claude/languages/pascalli/runtime\\pascalli_string_rt.c", directory: "E:\\Pavel\\Sandbox\\buchar-claude\\out\\build\\clang-release-dev-win")
!2 = !{!"clang version 23.0.0git (https://github.com/llvm/llvm-project.git 537f1240c9cd0ea7fdd4355400e2a8868d09ead5)"}
!3 = !{i32 2, !"Debug Info Version", i32 3}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"uwtable", i32 2}
!6 = !{i32 1, !"MaxTLSAlign", i32 65536}
!7 = !{ptr @bucle_arc_release}
