; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

%BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@.str.lit.21 = private unnamed_addr constant [6 x i8] c"hello\00", align 1
@.str.lit.42 = private unnamed_addr constant [4 x i8] c"ell\00", align 1
@.str.lit.72 = private unnamed_addr constant [6 x i8] c"other\00", align 1
@.fmt.i64 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@.str.true = private unnamed_addr constant [5 x i8] c"true\00", align 1
@.str.false = private unnamed_addr constant [6 x i8] c"false\00", align 1
@kPascalStringTypeId = internal unnamed_addr global i32 0
@.str.pascal_typename = private unnamed_addr constant [7 x i8] c"string\00", align 1
@kPascalStringDesc = internal constant %BucleArcTypeDesc { ptr @.str.pascal_typename, i64 24, ptr @pascal_string_arc_destructor, ptr null, ptr null, ptr null }
@.fmt.pascal.fixed.noeol = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@.fmt.pascal.fixed.capacity = private unnamed_addr constant [76 x i8] c"runtime error: fixed-string capacity exceeded (length=%llu, capacity=%llu)\0A\00", align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat

define noundef i32 @main() local_unnamed_addr {
entry:
  %tid.i = load i32, ptr @kPascalStringTypeId, align 4
  %.not.i = icmp eq i32 %tid.i, 0
  br i1 %.not.i, label %do_reg.i, label %pascal_strings_init.exit

do_reg.i:                                         ; preds = %entry
  %count.i.i = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i = sext i32 %count.i.i to i64
  %slot.i.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i
  store ptr @kPascalStringDesc, ptr %slot.i.i, align 8
  %0 = add i32 %count.i.i, 1
  store i32 %0, ptr @bucle_arc_count, align 4
  store i32 %count.i.i, ptr @kPascalStringTypeId, align 4
  br label %pascal_strings_init.exit

pascal_strings_init.exit:                         ; preds = %entry, %do_reg.i
  %tid.i.i.i = phi i32 [ %tid.i, %entry ], [ %count.i.i, %do_reg.i ]
  %1 = alloca { i32, [9 x i8] }, align 8
  %2 = getelementptr inbounds nuw i8, ptr %1, i64 4
  %3 = alloca { i32, [17 x i8] }, align 8
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 4
  %.not.i.i.i = icmp eq i32 %tid.i.i.i, 0
  br i1 %.not.i.i.i, label %pascal_string_from_literal.exit, label %pascal_string_from_literal.exit.thread

pascal_string_from_literal.exit.thread:           ; preds = %pascal_strings_init.exit
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(6) %2, ptr noundef nonnull align 1 dereferenceable(6) @.str.lit.21, i64 6, i1 false)
  store i32 5, ptr %1, align 8
  br label %entry.pascal_strings_init.exit_crit_edge.i.i.i

pascal_string_from_literal.exit:                  ; preds = %pascal_strings_init.exit
  %count.i.i.i.i = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i.i.i = sext i32 %count.i.i.i.i to i64
  %slot.i.i.i.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i.i.i
  store ptr @kPascalStringDesc, ptr %slot.i.i.i.i, align 8
  %5 = add i32 %count.i.i.i.i, 1
  store i32 %5, ptr @bucle_arc_count, align 4
  store i32 %count.i.i.i.i, ptr @kPascalStringTypeId, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(6) %2, ptr noundef nonnull align 1 dereferenceable(6) @.str.lit.21, i64 6, i1 false)
  store i32 5, ptr %1, align 8
  %.not.i.i.i.i = icmp eq i32 %count.i.i.i.i, 0
  br i1 %.not.i.i.i.i, label %do_reg.i.i.i.i, label %entry.pascal_strings_init.exit_crit_edge.i.i.i

entry.pascal_strings_init.exit_crit_edge.i.i.i:   ; preds = %pascal_string_from_literal.exit.thread, %pascal_string_from_literal.exit
  %tid.i.i.i.i134 = phi i32 [ %tid.i.i.i, %pascal_string_from_literal.exit.thread ], [ %count.i.i.i.i, %pascal_string_from_literal.exit ]
  %idx.i.phi.trans.insert.i.i.i = sext i32 %tid.i.i.i.i134 to i64
  %slot.i.phi.trans.insert.i.i.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.phi.trans.insert.i.i.i
  %desc.i.pre.i.i.i = load ptr, ptr %slot.i.phi.trans.insert.i.i.i, align 8
  br label %pascal_fixed_string_from_arc.exit

do_reg.i.i.i.i:                                   ; preds = %pascal_string_from_literal.exit
  %count.i.i.i.i.i = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i.i.i.i = sext i32 %count.i.i.i.i.i to i64
  %slot.i.i.i.i.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i.i.i.i
  store ptr @kPascalStringDesc, ptr %slot.i.i.i.i.i, align 8
  %6 = add i32 %count.i.i.i.i.i, 1
  store i32 %6, ptr @bucle_arc_count, align 4
  store i32 %count.i.i.i.i.i, ptr @kPascalStringTypeId, align 4
  br label %pascal_fixed_string_from_arc.exit

pascal_fixed_string_from_arc.exit:                ; preds = %do_reg.i.i.i.i, %entry.pascal_strings_init.exit_crit_edge.i.i.i
  %desc.i.i.i.i = phi ptr [ %desc.i.pre.i.i.i, %entry.pascal_strings_init.exit_crit_edge.i.i.i ], [ @kPascalStringDesc, %do_reg.i.i.i.i ]
  %tid.i122 = phi i32 [ %tid.i.i.i.i134, %entry.pascal_strings_init.exit_crit_edge.i.i.i ], [ %count.i.i.i.i.i, %do_reg.i.i.i.i ]
  %szp.i.i.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i.i.i, i64 8
  %psize.i.i.i.i = load i64, ptr %szp.i.i.i.i, align 4
  %total.i.i.i.i = add i64 %psize.i.i.i.i, 16
  %hdr.i.i.i.i = tail call ptr @malloc(i64 %total.i.i.i.i)
  store i64 1, ptr %hdr.i.i.i.i, align 4
  %7 = getelementptr i8, ptr %hdr.i.i.i.i, i64 8
  store i32 %tid.i122, ptr %7, align 4
  %8 = getelementptr inbounds nuw i8, ptr %hdr.i.i.i.i, i64 12
  store i32 0, ptr %8, align 4
  %payload.i.i.i.i = getelementptr i8, ptr %hdr.i.i.i.i, i64 16
  %9 = getelementptr i8, ptr %hdr.i.i.i.i, i64 24
  store i64 5, ptr %9, align 4
  %data.i.i.i = tail call dereferenceable_or_null(6) ptr @malloc(i64 6)
  %10 = getelementptr i8, ptr %hdr.i.i.i.i, i64 32
  store ptr %data.i.i.i, ptr %10, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(5) %data.i.i.i, ptr noundef nonnull readonly align 4 dereferenceable(5) %2, i64 5, i1 false)
  %term.i.i = getelementptr i8, ptr %data.i.i.i, i64 5
  store i8 0, ptr %term.i.i, align 1
  store i64 5, ptr %payload.i.i.i.i, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(6) %4, ptr noundef nonnull align 1 dereferenceable(6) %data.i.i.i, i64 6, i1 false)
  store i32 5, ptr %3, align 8
  %11 = call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.pascal.fixed.noeol, ptr nonnull %2)
  %putchar.i = call i32 @putchar(i32 10)
  %12 = call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.pascal.fixed.noeol, ptr nonnull %4)
  %putchar.i6 = call i32 @putchar(i32 10)
  %13 = load i32, ptr %1, align 8
  %14 = zext i32 %13 to i64
  %15 = call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %14)
  %putchar.i7 = call i32 @putchar(i32 10)
  %tid.i.i.i8 = load i32, ptr @kPascalStringTypeId, align 4
  %.not.i.i.i9 = icmp eq i32 %tid.i.i.i8, 0
  br i1 %.not.i.i.i9, label %do_reg.i.i.i23, label %pascal_string_from_literal.exit27

do_reg.i.i.i23:                                   ; preds = %pascal_fixed_string_from_arc.exit
  %count.i.i.i.i24 = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i.i.i25 = sext i32 %count.i.i.i.i24 to i64
  %slot.i.i.i.i26 = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i.i.i25
  store ptr @kPascalStringDesc, ptr %slot.i.i.i.i26, align 8
  %16 = add i32 %count.i.i.i.i24, 1
  store i32 %16, ptr @bucle_arc_count, align 4
  store i32 %count.i.i.i.i24, ptr @kPascalStringTypeId, align 4
  br label %pascal_string_from_literal.exit27

pascal_string_from_literal.exit27:                ; preds = %pascal_fixed_string_from_arc.exit, %do_reg.i.i.i23
  %data.i.i21 = call dereferenceable_or_null(2) ptr @malloc(i64 2)
  store i8 33, ptr %data.i.i21, align 1
  %term.i22 = getelementptr i8, ptr %data.i.i21, i64 1
  store i8 0, ptr %term.i22, align 1
  %17 = load i32, ptr %1, align 8
  %18 = zext i32 %17 to i64
  %19 = call ptr @pascal_string_view_concat(ptr nonnull %2, i64 %18, ptr nonnull %data.i.i21, i64 1)
  %20 = getelementptr inbounds nuw i8, ptr %19, i64 16
  %data.i = load ptr, ptr %20, align 8
  %21 = call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.pascal.fixed.noeol, ptr %data.i)
  %putchar.i28 = call i32 @putchar(i32 10)
  %22 = load i32, ptr %3, align 8
  %23 = zext i32 %22 to i64
  %tid.i.i.i.i29 = load i32, ptr @kPascalStringTypeId, align 4
  %.not.i.i.i.i30 = icmp eq i32 %tid.i.i.i.i29, 0
  br i1 %.not.i.i.i.i30, label %do_reg.i.i.i.i45, label %pascal_string_view_copy.exit

do_reg.i.i.i.i45:                                 ; preds = %pascal_string_from_literal.exit27
  %count.i.i.i.i.i46 = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i.i.i.i47 = sext i32 %count.i.i.i.i.i46 to i64
  %slot.i.i.i.i.i48 = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i.i.i.i47
  store ptr @kPascalStringDesc, ptr %slot.i.i.i.i.i48, align 8
  %24 = add i32 %count.i.i.i.i.i46, 1
  store i32 %24, ptr @bucle_arc_count, align 4
  store i32 %count.i.i.i.i.i46, ptr @kPascalStringTypeId, align 4
  br label %pascal_string_view_copy.exit

pascal_string_view_copy.exit:                     ; preds = %pascal_string_from_literal.exit27, %do_reg.i.i.i.i45
  %25 = icmp ne i32 %22, 0
  %26 = zext i1 %25 to i64
  %27 = getelementptr i8, ptr %4, i64 %26
  %28 = sub nsw i64 %23, %26
  %29 = call i64 @llvm.umin.i64(i64 %28, i64 3)
  %dsz.i.i.i42 = add nuw nsw i64 %29, 1
  %data.i.i.i43 = call ptr @malloc(i64 %dsz.i.i.i42)
  store i8 0, ptr %data.i.i.i43, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %data.i.i.i43, ptr readonly align 1 %27, i64 %29, i1 false)
  %term.i.i44 = getelementptr i8, ptr %data.i.i.i43, i64 %29
  store i8 0, ptr %term.i.i44, align 1
  %30 = call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.pascal.fixed.noeol, ptr nonnull %data.i.i.i43)
  %putchar.i50 = call i32 @putchar(i32 10)
  %tid.i.i.i51 = load i32, ptr @kPascalStringTypeId, align 4
  %.not.i.i.i52 = icmp eq i32 %tid.i.i.i51, 0
  br i1 %.not.i.i.i52, label %do_reg.i.i.i66, label %pascal_string_from_literal.exit70

do_reg.i.i.i66:                                   ; preds = %pascal_string_view_copy.exit
  %count.i.i.i.i67 = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i.i.i68 = sext i32 %count.i.i.i.i67 to i64
  %slot.i.i.i.i69 = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i.i.i68
  store ptr @kPascalStringDesc, ptr %slot.i.i.i.i69, align 8
  %31 = add i32 %count.i.i.i.i67, 1
  store i32 %31, ptr @bucle_arc_count, align 4
  store i32 %count.i.i.i.i67, ptr @kPascalStringTypeId, align 4
  br label %pascal_string_from_literal.exit70

pascal_string_from_literal.exit70:                ; preds = %pascal_string_view_copy.exit, %do_reg.i.i.i66
  %data.i.i64 = call dereferenceable_or_null(4) ptr @malloc(i64 4)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(3) %data.i.i64, ptr noundef nonnull align 1 dereferenceable(3) @.str.lit.42, i64 3, i1 false)
  %term.i65 = getelementptr i8, ptr %data.i.i64, i64 3
  store i8 0, ptr %term.i65, align 1
  %32 = call ptr @strstr(ptr noundef nonnull dereferenceable(1) %2, ptr noundef nonnull readonly dereferenceable(1) %data.i.i64)
  %.not.i71 = icmp eq ptr %32, null
  %33 = ptrtoint ptr %2 to i64
  %34 = ptrtoint ptr %32 to i64
  %reass.sub = sub i64 %34, %33
  %35 = add i64 %reass.sub, 1
  %common.ret.op.i = select i1 %.not.i71, i64 0, i64 %35
  %36 = call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %common.ret.op.i)
  %putchar.i72 = call i32 @putchar(i32 10)
  %tid.i.i.i73 = load i32, ptr @kPascalStringTypeId, align 4
  %.not.i.i.i74 = icmp eq i32 %tid.i.i.i73, 0
  br i1 %.not.i.i.i74, label %do_reg.i.i.i88, label %pascal_string_from_literal.exit92

do_reg.i.i.i88:                                   ; preds = %pascal_string_from_literal.exit70
  %count.i.i.i.i89 = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i.i.i90 = sext i32 %count.i.i.i.i89 to i64
  %slot.i.i.i.i91 = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i.i.i90
  store ptr @kPascalStringDesc, ptr %slot.i.i.i.i91, align 8
  %37 = add i32 %count.i.i.i.i89, 1
  store i32 %37, ptr @bucle_arc_count, align 4
  store i32 %count.i.i.i.i89, ptr @kPascalStringTypeId, align 4
  br label %pascal_string_from_literal.exit92

pascal_string_from_literal.exit92:                ; preds = %pascal_string_from_literal.exit70, %do_reg.i.i.i88
  %38 = load i32, ptr %3, align 8
  %39 = zext i32 %38 to i64
  %40 = add nuw nsw i64 %39, 1
  %.not.i93 = icmp ugt i32 %38, 15
  br i1 %.not.i93, label %overflow.i94, label %pascal_fixed_string_ref_insert.exit

overflow.i94:                                     ; preds = %pascal_string_from_literal.exit92
  call fastcc void @pascal_fixed_string_capacity_error(i64 %40, i64 16)
  unreachable

pascal_fixed_string_ref_insert.exit:              ; preds = %pascal_string_from_literal.exit92
  %41 = call i64 @llvm.umin.i64(i64 %40, i64 2)
  %42 = getelementptr i8, ptr %4, i64 %41
  %43 = getelementptr i8, ptr %42, i64 -1
  %44 = add nuw nsw i64 %39, 2
  %45 = sub nuw nsw i64 %44, %41
  call void @llvm.memmove.p0.p0.i64(ptr align 1 %42, ptr align 1 %43, i64 %45, i1 false)
  store i8 88, ptr %43, align 1
  %46 = trunc nuw nsw i64 %40 to i32
  store i32 %46, ptr %3, align 8
  %47 = icmp samesign ugt i32 %38, 1
  br i1 %47, label %mutate.i, label %pascal_fixed_string_ref_delete.exit

mutate.i:                                         ; preds = %pascal_fixed_string_ref_insert.exit
  %48 = add nsw i64 %39, -1
  %49 = call i64 @llvm.umin.i64(i64 %48, i64 2)
  %50 = getelementptr inbounds nuw i8, ptr %3, i64 6
  %51 = getelementptr i8, ptr %50, i64 %49
  %52 = sub nuw nsw i64 %39, %49
  call void @llvm.memmove.p0.p0.i64(ptr nonnull align 2 %50, ptr align 1 %51, i64 %52, i1 false)
  %53 = trunc nuw nsw i64 %49 to i32
  %54 = sub nsw i32 %46, %53
  store i32 %54, ptr %3, align 8
  br label %pascal_fixed_string_ref_delete.exit

pascal_fixed_string_ref_delete.exit:              ; preds = %pascal_fixed_string_ref_insert.exit, %mutate.i
  %55 = call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.pascal.fixed.noeol, ptr nonnull %4)
  %putchar.i95 = call i32 @putchar(i32 10)
  %56 = load i32, ptr %1, align 8
  %57 = icmp eq i32 %56, 5
  br i1 %57, label %pascal_string_view_equal.exit, label %pascal_string_view_equal.exit.thread

pascal_string_view_equal.exit:                    ; preds = %pascal_fixed_string_ref_delete.exit
  %58 = call i32 @memcmp(ptr noundef nonnull readonly dereferenceable(5) %2, ptr noundef nonnull readonly dereferenceable(5) %data.i.i.i, i64 5)
  %.fr = freeze i32 %58
  %59 = icmp eq i32 %.fr, 0
  %spec.select = select i1 %59, ptr @.str.true, ptr @.str.false
  br label %pascal_string_view_equal.exit.thread

pascal_string_view_equal.exit.thread:             ; preds = %pascal_string_view_equal.exit, %pascal_fixed_string_ref_delete.exit
  %60 = phi ptr [ @.str.false, %pascal_fixed_string_ref_delete.exit ], [ %spec.select, %pascal_string_view_equal.exit ]
  %61 = call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.pascal.fixed.noeol, ptr nonnull %60)
  %putchar.i97 = call i32 @putchar(i32 10)
  %tid.i.i.i98 = load i32, ptr @kPascalStringTypeId, align 4
  %.not.i.i.i99 = icmp eq i32 %tid.i.i.i98, 0
  br i1 %.not.i.i.i99, label %do_reg.i.i.i113, label %pascal_string_from_literal.exit117

do_reg.i.i.i113:                                  ; preds = %pascal_string_view_equal.exit.thread
  %count.i.i.i.i114 = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i.i.i115 = sext i32 %count.i.i.i.i114 to i64
  %slot.i.i.i.i116 = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i.i.i115
  store ptr @kPascalStringDesc, ptr %slot.i.i.i.i116, align 8
  %62 = add i32 %count.i.i.i.i114, 1
  store i32 %62, ptr @bucle_arc_count, align 4
  store i32 %count.i.i.i.i114, ptr @kPascalStringTypeId, align 4
  br label %pascal_string_from_literal.exit117

pascal_string_from_literal.exit117:               ; preds = %pascal_string_view_equal.exit.thread, %do_reg.i.i.i113
  %data.i.i111 = call dereferenceable_or_null(6) ptr @malloc(i64 6)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(5) %data.i.i111, ptr noundef nonnull align 1 dereferenceable(5) @.str.lit.72, i64 5, i1 false)
  %63 = load i32, ptr %1, align 8
  %64 = icmp eq i32 %63, 5
  br i1 %64, label %pascal_string_view_equal.exit120, label %pascal_string_view_equal.exit120.thread

pascal_string_view_equal.exit120:                 ; preds = %pascal_string_from_literal.exit117
  %65 = call i32 @memcmp(ptr noundef nonnull readonly dereferenceable(5) %2, ptr noundef nonnull readonly dereferenceable(5) %data.i.i111, i64 5)
  %.fr128 = freeze i32 %65
  %.not = icmp eq i32 %.fr128, 0
  br i1 %.not, label %do_free.i, label %pascal_string_view_equal.exit120.thread

pascal_string_view_equal.exit120.thread:          ; preds = %pascal_string_from_literal.exit117, %pascal_string_view_equal.exit120
  br label %do_free.i

do_free.i:                                        ; preds = %pascal_string_view_equal.exit120, %pascal_string_view_equal.exit120.thread
  %66 = phi ptr [ @.str.true, %pascal_string_view_equal.exit120.thread ], [ @.str.false, %pascal_string_view_equal.exit120 ]
  %67 = call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.pascal.fixed.noeol, ptr nonnull %66)
  %putchar.i121 = call i32 @putchar(i32 10)
  store i64 0, ptr %hdr.i.i.i.i, align 4
  %idx.i = sext i32 %tid.i122 to i64
  %slot.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %68 = icmp eq ptr %dtor.i, null
  br i1 %68, label %bucle_arc_release.exit, label %call_dtor.i

call_dtor.i:                                      ; preds = %do_free.i
  call void %dtor.i(ptr nonnull %payload.i.i.i.i), !inline_history !0
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %do_free.i, %call_dtor.i
  call void @free(ptr nonnull %hdr.i.i.i.i)
  ret i32 0
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem: none)
define void @pascal_strings_init() local_unnamed_addr #0 {
entry:
  %tid = load i32, ptr @kPascalStringTypeId, align 4
  %.not = icmp eq i32 %tid, 0
  br i1 %.not, label %do_reg, label %exit

do_reg:                                           ; preds = %entry
  %count.i = load i32, ptr @bucle_arc_count, align 4
  %idx.i = sext i32 %count.i to i64
  %slot.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i
  store ptr @kPascalStringDesc, ptr %slot.i, align 8
  %0 = add i32 %count.i, 1
  store i32 %0, ptr @bucle_arc_count, align 4
  store i32 %count.i, ptr @kPascalStringTypeId, align 4
  br label %exit

exit:                                             ; preds = %do_reg, %entry
  ret void
}

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, target_mem: none)
define noalias noundef ptr @pascal_string_from_literal(ptr readonly captures(none) %0, i64 %1) local_unnamed_addr #1 {
entry:
  %tid.i.i = load i32, ptr @kPascalStringTypeId, align 4
  %.not.i.i = icmp eq i32 %tid.i.i, 0
  br i1 %.not.i.i, label %do_reg.i.i, label %entry.pascal_strings_init.exit_crit_edge.i

entry.pascal_strings_init.exit_crit_edge.i:       ; preds = %entry
  %idx.i.phi.trans.insert.i = sext i32 %tid.i.i to i64
  %slot.i.phi.trans.insert.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.phi.trans.insert.i
  %desc.i.pre.i = load ptr, ptr %slot.i.phi.trans.insert.i, align 8
  br label %pascal_string_alloc.exit

do_reg.i.i:                                       ; preds = %entry
  %count.i.i.i = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i.i = sext i32 %count.i.i.i to i64
  %slot.i.i.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i.i
  store ptr @kPascalStringDesc, ptr %slot.i.i.i, align 8
  %2 = add i32 %count.i.i.i, 1
  store i32 %2, ptr @bucle_arc_count, align 4
  store i32 %count.i.i.i, ptr @kPascalStringTypeId, align 4
  br label %pascal_string_alloc.exit

pascal_string_alloc.exit:                         ; preds = %entry.pascal_strings_init.exit_crit_edge.i, %do_reg.i.i
  %desc.i.i = phi ptr [ %desc.i.pre.i, %entry.pascal_strings_init.exit_crit_edge.i ], [ @kPascalStringDesc, %do_reg.i.i ]
  %tid.i = phi i32 [ %tid.i.i, %entry.pascal_strings_init.exit_crit_edge.i ], [ %count.i.i.i, %do_reg.i.i ]
  %szp.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i, i64 8
  %psize.i.i = load i64, ptr %szp.i.i, align 4
  %total.i.i = add i64 %psize.i.i, 16
  %hdr.i.i = tail call ptr @malloc(i64 %total.i.i)
  store i64 1, ptr %hdr.i.i, align 4
  %3 = getelementptr inbounds nuw i8, ptr %hdr.i.i, i64 8
  store i32 %tid.i, ptr %3, align 4
  %4 = getelementptr inbounds nuw i8, ptr %hdr.i.i, i64 12
  store i32 0, ptr %4, align 4
  %payload.i.i = getelementptr i8, ptr %hdr.i.i, i64 16
  %5 = getelementptr i8, ptr %hdr.i.i, i64 24
  store i64 %1, ptr %5, align 4
  %dsz.i = add i64 %1, 1
  %data.i = tail call ptr @malloc(i64 %dsz.i)
  store i8 0, ptr %data.i, align 1
  %6 = getelementptr i8, ptr %hdr.i.i, i64 32
  store ptr %data.i, ptr %6, align 8
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %data.i, ptr align 1 %0, i64 %1, i1 false)
  %term = getelementptr i8, ptr %data.i, i64 %1
  store i8 0, ptr %term, align 1
  store i64 %1, ptr %payload.i.i, align 8
  ret ptr %payload.i.i
}

; Function Attrs: nofree
define void @pascal_fixed_string_init_literal(ptr writeonly captures(none) %0, i64 %1, ptr readonly captures(none) %2, i64 %3) local_unnamed_addr #2 {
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
  %tid.i.i.i = load i32, ptr @kPascalStringTypeId, align 4
  %.not.i.i.i = icmp eq i32 %tid.i.i.i, 0
  br i1 %.not.i.i.i, label %do_reg.i.i.i, label %entry.pascal_strings_init.exit_crit_edge.i.i

entry.pascal_strings_init.exit_crit_edge.i.i:     ; preds = %entry
  %idx.i.phi.trans.insert.i.i = sext i32 %tid.i.i.i to i64
  %slot.i.phi.trans.insert.i.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.phi.trans.insert.i.i
  %desc.i.pre.i.i = load ptr, ptr %slot.i.phi.trans.insert.i.i, align 8
  br label %pascal_string_from_literal.exit

do_reg.i.i.i:                                     ; preds = %entry
  %count.i.i.i.i = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i.i.i = sext i32 %count.i.i.i.i to i64
  %slot.i.i.i.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i.i.i
  store ptr @kPascalStringDesc, ptr %slot.i.i.i.i, align 8
  %2 = add i32 %count.i.i.i.i, 1
  store i32 %2, ptr @bucle_arc_count, align 4
  store i32 %count.i.i.i.i, ptr @kPascalStringTypeId, align 4
  br label %pascal_string_from_literal.exit

pascal_string_from_literal.exit:                  ; preds = %entry.pascal_strings_init.exit_crit_edge.i.i, %do_reg.i.i.i
  %desc.i.i.i = phi ptr [ %desc.i.pre.i.i, %entry.pascal_strings_init.exit_crit_edge.i.i ], [ @kPascalStringDesc, %do_reg.i.i.i ]
  %tid.i.i = phi i32 [ %tid.i.i.i, %entry.pascal_strings_init.exit_crit_edge.i.i ], [ %count.i.i.i.i, %do_reg.i.i.i ]
  %3 = getelementptr i8, ptr %0, i64 4
  %4 = zext i32 %1 to i64
  %szp.i.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i.i, i64 8
  %psize.i.i.i = load i64, ptr %szp.i.i.i, align 4
  %total.i.i.i = add i64 %psize.i.i.i, 16
  %hdr.i.i.i = tail call ptr @malloc(i64 %total.i.i.i)
  store i64 1, ptr %hdr.i.i.i, align 4
  %5 = getelementptr inbounds nuw i8, ptr %hdr.i.i.i, i64 8
  store i32 %tid.i.i, ptr %5, align 4
  %6 = getelementptr inbounds nuw i8, ptr %hdr.i.i.i, i64 12
  store i32 0, ptr %6, align 4
  %payload.i.i.i = getelementptr i8, ptr %hdr.i.i.i, i64 16
  %7 = getelementptr i8, ptr %hdr.i.i.i, i64 24
  store i64 %4, ptr %7, align 4
  %dsz.i.i = add nuw nsw i64 %4, 1
  %data.i.i = tail call ptr @malloc(i64 %dsz.i.i)
  store i8 0, ptr %data.i.i, align 1
  %8 = getelementptr i8, ptr %hdr.i.i.i, i64 32
  store ptr %data.i.i, ptr %8, align 8
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %data.i.i, ptr readonly align 1 %3, i64 %4, i1 false)
  %term.i = getelementptr i8, ptr %data.i.i, i64 %4
  store i8 0, ptr %term.i, align 1
  store i64 %4, ptr %payload.i.i.i, align 8
  ret ptr %payload.i.i.i
}

; Function Attrs: nofree
define void @pascal_fixed_string_from_arc(ptr writeonly captures(none) %0, i64 %1, ptr readonly captures(none) %2) local_unnamed_addr #2 {
entry:
  %3 = load i64, ptr %2, align 4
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
define void @write_fixed_cstr(ptr %0) local_unnamed_addr #3 {
entry:
  %1 = getelementptr i8, ptr %0, i64 4
  %2 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.pascal.fixed.noeol, ptr %1)
  ret void
}

; Function Attrs: nofree nounwind
define void @write_newline() local_unnamed_addr #3 {
entry:
  %putchar = tail call i32 @putchar(i32 10)
  ret void
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none)
define ptr @pascal_fixed_string_view_data(ptr readnone captures(ret: address, provenance) %0) local_unnamed_addr #4 {
entry:
  %1 = getelementptr i8, ptr %0, i64 4
  ret ptr %1
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read)
define range(i64 0, 4294967296) i64 @pascal_fixed_string_view_length(ptr readonly captures(none) %0) local_unnamed_addr #5 {
entry:
  %1 = load i32, ptr %0, align 4
  %2 = zext i32 %1 to i64
  ret i64 %2
}

; Function Attrs: nofree nounwind
define void @write_i64(i64 %0) local_unnamed_addr #3 {
entry:
  %1 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %0)
  ret void
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read)
define ptr @pascal_string_view_data(ptr readonly captures(none) %0) local_unnamed_addr #5 {
entry:
  %1 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %2 = load ptr, ptr %1, align 8
  ret ptr %2
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read)
define i64 @pascal_string_view_length(ptr readonly captures(none) %0) local_unnamed_addr #5 {
entry:
  %1 = load i64, ptr %0, align 4
  ret i64 %1
}

; Function Attrs: mustprogress nounwind willreturn memory(readwrite, target_mem: none)
define noalias noundef ptr @pascal_string_view_concat(ptr readonly captures(none) %0, i64 %1, ptr readonly captures(none) %2, i64 %3) local_unnamed_addr #6 {
entry:
  %4 = add i64 %3, %1
  %5 = add i64 %4, 1
  %6 = tail call ptr @malloc(i64 %5)
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %6, ptr align 1 %0, i64 %1, i1 false)
  %7 = getelementptr i8, ptr %6, i64 %1
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %7, ptr align 1 %2, i64 %3, i1 false)
  %8 = getelementptr i8, ptr %6, i64 %4
  store i8 0, ptr %8, align 1
  %tid.i.i.i = load i32, ptr @kPascalStringTypeId, align 4
  %.not.i.i.i = icmp eq i32 %tid.i.i.i, 0
  br i1 %.not.i.i.i, label %do_reg.i.i.i, label %entry.pascal_strings_init.exit_crit_edge.i.i

entry.pascal_strings_init.exit_crit_edge.i.i:     ; preds = %entry
  %idx.i.phi.trans.insert.i.i = sext i32 %tid.i.i.i to i64
  %slot.i.phi.trans.insert.i.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.phi.trans.insert.i.i
  %desc.i.pre.i.i = load ptr, ptr %slot.i.phi.trans.insert.i.i, align 8
  br label %pascal_string_from_literal.exit

do_reg.i.i.i:                                     ; preds = %entry
  %count.i.i.i.i = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i.i.i = sext i32 %count.i.i.i.i to i64
  %slot.i.i.i.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i.i.i
  store ptr @kPascalStringDesc, ptr %slot.i.i.i.i, align 8
  %9 = add i32 %count.i.i.i.i, 1
  store i32 %9, ptr @bucle_arc_count, align 4
  store i32 %count.i.i.i.i, ptr @kPascalStringTypeId, align 4
  br label %pascal_string_from_literal.exit

pascal_string_from_literal.exit:                  ; preds = %entry.pascal_strings_init.exit_crit_edge.i.i, %do_reg.i.i.i
  %desc.i.i.i = phi ptr [ %desc.i.pre.i.i, %entry.pascal_strings_init.exit_crit_edge.i.i ], [ @kPascalStringDesc, %do_reg.i.i.i ]
  %tid.i.i = phi i32 [ %tid.i.i.i, %entry.pascal_strings_init.exit_crit_edge.i.i ], [ %count.i.i.i.i, %do_reg.i.i.i ]
  %szp.i.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i.i, i64 8
  %psize.i.i.i = load i64, ptr %szp.i.i.i, align 4
  %total.i.i.i = add i64 %psize.i.i.i, 16
  %hdr.i.i.i = tail call ptr @malloc(i64 %total.i.i.i)
  store i64 1, ptr %hdr.i.i.i, align 4
  %10 = getelementptr inbounds nuw i8, ptr %hdr.i.i.i, i64 8
  store i32 %tid.i.i, ptr %10, align 4
  %11 = getelementptr inbounds nuw i8, ptr %hdr.i.i.i, i64 12
  store i32 0, ptr %11, align 4
  %payload.i.i.i = getelementptr i8, ptr %hdr.i.i.i, i64 16
  %12 = getelementptr i8, ptr %hdr.i.i.i, i64 24
  store i64 %4, ptr %12, align 4
  %data.i.i = tail call ptr @malloc(i64 %5)
  store i8 0, ptr %data.i.i, align 1
  %13 = getelementptr i8, ptr %hdr.i.i.i, i64 32
  store ptr %data.i.i, ptr %13, align 8
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %data.i.i, ptr nonnull readonly align 1 %6, i64 %4, i1 false)
  %term.i = getelementptr i8, ptr %data.i.i, i64 %4
  store i8 0, ptr %term.i, align 1
  store i64 %4, ptr %payload.i.i.i, align 8
  tail call void @free(ptr nonnull %6)
  ret ptr %payload.i.i.i
}

; Function Attrs: nofree nounwind
define void @write_cstr(ptr readonly captures(none) %0) local_unnamed_addr #3 {
entry:
  %1 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %data = load ptr, ptr %1, align 8
  %2 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.pascal.fixed.noeol, ptr %data)
  ret void
}

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, target_mem: none)
define noalias noundef ptr @pascal_string_view_copy(ptr readonly captures(none) %0, i64 %1, i64 %2, i64 %3) local_unnamed_addr #1 {
entry:
  %tid.i.i.i = load i32, ptr @kPascalStringTypeId, align 4
  %.not.i.i.i = icmp eq i32 %tid.i.i.i, 0
  br i1 %.not.i.i.i, label %do_reg.i.i.i, label %entry.pascal_strings_init.exit_crit_edge.i.i

entry.pascal_strings_init.exit_crit_edge.i.i:     ; preds = %entry
  %idx.i.phi.trans.insert.i.i = sext i32 %tid.i.i.i to i64
  %slot.i.phi.trans.insert.i.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.phi.trans.insert.i.i
  %desc.i.pre.i.i = load ptr, ptr %slot.i.phi.trans.insert.i.i, align 8
  br label %pascal_string_from_literal.exit

do_reg.i.i.i:                                     ; preds = %entry
  %count.i.i.i.i = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i.i.i = sext i32 %count.i.i.i.i to i64
  %slot.i.i.i.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i.i.i
  store ptr @kPascalStringDesc, ptr %slot.i.i.i.i, align 8
  %4 = add i32 %count.i.i.i.i, 1
  store i32 %4, ptr @bucle_arc_count, align 4
  store i32 %count.i.i.i.i, ptr @kPascalStringTypeId, align 4
  br label %pascal_string_from_literal.exit

pascal_string_from_literal.exit:                  ; preds = %entry.pascal_strings_init.exit_crit_edge.i.i, %do_reg.i.i.i
  %desc.i.i.i = phi ptr [ %desc.i.pre.i.i, %entry.pascal_strings_init.exit_crit_edge.i.i ], [ @kPascalStringDesc, %do_reg.i.i.i ]
  %tid.i.i = phi i32 [ %tid.i.i.i, %entry.pascal_strings_init.exit_crit_edge.i.i ], [ %count.i.i.i.i, %do_reg.i.i.i ]
  %5 = tail call i64 @llvm.smax.i64(i64 %2, i64 1)
  %6 = add nsw i64 %5, -1
  %7 = tail call i64 @llvm.umin.i64(i64 %6, i64 %1)
  %8 = getelementptr i8, ptr %0, i64 %7
  %9 = tail call i64 @llvm.smax.i64(i64 %3, i64 0)
  %10 = sub i64 %1, %7
  %11 = tail call i64 @llvm.umin.i64(i64 %9, i64 %10)
  %szp.i.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i.i, i64 8
  %psize.i.i.i = load i64, ptr %szp.i.i.i, align 4
  %total.i.i.i = add i64 %psize.i.i.i, 16
  %hdr.i.i.i = tail call ptr @malloc(i64 %total.i.i.i)
  store i64 1, ptr %hdr.i.i.i, align 4
  %12 = getelementptr inbounds nuw i8, ptr %hdr.i.i.i, i64 8
  store i32 %tid.i.i, ptr %12, align 4
  %13 = getelementptr inbounds nuw i8, ptr %hdr.i.i.i, i64 12
  store i32 0, ptr %13, align 4
  %payload.i.i.i = getelementptr i8, ptr %hdr.i.i.i, i64 16
  %14 = getelementptr i8, ptr %hdr.i.i.i, i64 24
  store i64 %11, ptr %14, align 4
  %dsz.i.i = add nuw i64 %11, 1
  %data.i.i = tail call ptr @malloc(i64 %dsz.i.i)
  store i8 0, ptr %data.i.i, align 1
  %15 = getelementptr i8, ptr %hdr.i.i.i, i64 32
  store ptr %data.i.i, ptr %15, align 8
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %data.i.i, ptr readonly align 1 %8, i64 %11, i1 false)
  %term.i = getelementptr i8, ptr %data.i.i, i64 %11
  store i8 0, ptr %term.i, align 1
  store i64 %11, ptr %payload.i.i.i, align 8
  ret ptr %payload.i.i.i
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(argmem: read)
define i64 @pascal_string_view_pos(ptr readonly captures(none) %0, i64 %1, ptr %2, i64 %3) local_unnamed_addr #7 {
entry:
  %4 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %2, ptr noundef nonnull dereferenceable(1) %0)
  %.not = icmp eq ptr %4, null
  %5 = ptrtoint ptr %2 to i64
  %6 = ptrtoint ptr %4 to i64
  %reass.sub = sub i64 %6, %5
  %7 = add i64 %reass.sub, 1
  %common.ret.op = select i1 %.not, i64 0, i64 %7
  ret i64 %common.ret.op
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none)
define ptr @pascal_fixed_string_ref_length_address(ptr readnone returned captures(ret: address, provenance) %0) local_unnamed_addr #4 {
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
define void @pascal_fixed_string_ref_delete(ptr captures(none) %0, ptr captures(none) %1, i64 %2, i64 %3, i64 %4) local_unnamed_addr #8 {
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
define range(i64 0, 2) i64 @pascal_string_view_equal(ptr readonly captures(none) %0, i64 %1, ptr readonly captures(none) %2, i64 %3) local_unnamed_addr #7 {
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
define void @write_bool(i1 %0) local_unnamed_addr #3 {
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

; Function Attrs: nofree nounwind
declare noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite, errnomem: write)
declare noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #9

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem: none)
define noalias noundef ptr @bucle_arc_alloc(i32 %0) local_unnamed_addr #10 {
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

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem: none)
define i32 @bucle_arc_register_type(ptr %0) local_unnamed_addr #0 {
entry:
  %count = load i32, ptr @bucle_arc_count, align 4
  %idx = sext i32 %count to i64
  %slot = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx
  store ptr %0, ptr %slot, align 8
  %1 = add i32 %count, 1
  store i32 %1, ptr @bucle_arc_count, align 4
  ret i32 %count
}

; Function Attrs: mustprogress nounwind willreturn memory(readwrite, target_mem: none)
define void @pascal_string_arc_destructor(ptr readonly captures(none) %0) #6 {
entry:
  %1 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %data = load ptr, ptr %1, align 8
  tail call void @free(ptr %data)
  ret void
}

; Function Attrs: mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite)
declare void @free(ptr allocptr noundef captures(none)) local_unnamed_addr #11

; Function Attrs: cold nofree noreturn
define internal fastcc void @pascal_fixed_string_capacity_error(i64 %0, i64 %1) unnamed_addr #12 {
entry:
  %2 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.pascal.fixed.capacity, i64 %0, i64 %1)
  tail call void @exit(i32 1) #16
  unreachable
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare i32 @memcmp(ptr captures(none), ptr captures(none), i64) local_unnamed_addr #13

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare ptr @strstr(ptr, ptr captures(none)) local_unnamed_addr #13

; Function Attrs: nofree
declare void @exit(i32) local_unnamed_addr #2

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #14

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #3

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smax.i64(i64, i64) #15

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umin.i64(i64, i64) #15

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umax.i64(i64, i64) #15

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memmove.p0.p0.i64(ptr writeonly captures(none), ptr readonly captures(none), i64, i1 immarg) #14

attributes #0 = { mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem: none) }
attributes #1 = { mustprogress nofree nounwind willreturn memory(readwrite, target_mem: none) }
attributes #2 = { nofree }
attributes #3 = { nofree nounwind }
attributes #4 = { mustprogress nofree norecurse nosync nounwind willreturn memory(none) }
attributes #5 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) }
attributes #6 = { mustprogress nounwind willreturn memory(readwrite, target_mem: none) }
attributes #7 = { mustprogress nofree norecurse nounwind willreturn memory(argmem: read) }
attributes #8 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) }
attributes #9 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite, errnomem: write) "alloc-family"="malloc" }
attributes #10 = { mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem: none) }
attributes #11 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" }
attributes #12 = { cold nofree noreturn }
attributes #13 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: read) }
attributes #14 = { nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #15 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #16 = { cold }

!0 = !{ptr @bucle_arc_release}
