; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

%BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@.str.lit.13 = private unnamed_addr constant [6 x i8] c"first\00", align 1
@kPascalStringTypeId = internal unnamed_addr global i32 0
@.str.pascal_typename = private unnamed_addr constant [7 x i8] c"string\00", align 1
@kPascalStringDesc = internal constant %BucleArcTypeDesc { ptr @.str.pascal_typename, i64 24, ptr @pascal_string_arc_destructor, ptr null, ptr null, ptr null }
@.fmt.pascal.fixed.noeol = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@.fmt.pascal.fixed.capacity = private unnamed_addr constant [76 x i8] c"runtime error: fixed-string capacity exceeded (length=%llu, capacity=%llu)\0A\00", align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat

; Function Attrs: nofree nounwind
define noundef i32 @main() local_unnamed_addr #0 {
entry:
  %tid.i = load i32, ptr @kPascalStringTypeId, align 4
  %.not.i = icmp eq i32 %tid.i, 0
  br i1 %.not.i, label %pascal_strings_init.exit, label %pascal_strings_init.exit.thread

pascal_strings_init.exit.thread:                  ; preds = %entry
  %0 = alloca [2 x { i32, [11 x i8] }], align 8
  %1 = alloca { { i32, [11 x i8] } }, align 8
  br label %pascal_fixed_string_copy.exit4

pascal_strings_init.exit:                         ; preds = %entry
  %count.i.i = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i = sext i32 %count.i.i to i64
  %slot.i.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i
  store ptr @kPascalStringDesc, ptr %slot.i.i, align 8
  %2 = add i32 %count.i.i, 1
  store i32 %2, ptr @bucle_arc_count, align 4
  store i32 %count.i.i, ptr @kPascalStringTypeId, align 4
  %3 = alloca [2 x { i32, [11 x i8] }], align 8
  %4 = alloca { { i32, [11 x i8] } }, align 8
  %.not.i.i.i = icmp eq i32 %count.i.i, 0
  br i1 %.not.i.i.i, label %do_reg.i.i.i, label %pascal_fixed_string_copy.exit4

do_reg.i.i.i:                                     ; preds = %pascal_strings_init.exit
  %idx.i.i.i.i = zext nneg i32 %2 to i64
  %slot.i.i.i.i = getelementptr inbounds nuw [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i.i.i
  store ptr @kPascalStringDesc, ptr %slot.i.i.i.i, align 8
  store i32 2, ptr @bucle_arc_count, align 4
  store i32 %2, ptr @kPascalStringTypeId, align 4
  br label %pascal_fixed_string_copy.exit4

pascal_fixed_string_copy.exit4:                   ; preds = %pascal_strings_init.exit, %pascal_strings_init.exit.thread, %do_reg.i.i.i
  %5 = phi ptr [ %4, %do_reg.i.i.i ], [ %1, %pascal_strings_init.exit.thread ], [ %4, %pascal_strings_init.exit ]
  %6 = phi ptr [ %3, %do_reg.i.i.i ], [ %0, %pascal_strings_init.exit.thread ], [ %3, %pascal_strings_init.exit ]
  %7 = getelementptr i8, ptr %6, i64 4
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(6) %7, ptr noundef nonnull align 1 dereferenceable(6) @.str.lit.13, i64 6, i1 false)
  store i32 5, ptr %6, align 8
  %8 = getelementptr inbounds nuw i8, ptr %6, i64 16
  %9 = getelementptr i8, ptr %6, i64 20
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(6) %9, ptr noundef nonnull align 1 dereferenceable(6) @.str.lit.13, i64 6, i1 false)
  store i32 5, ptr %8, align 8
  %10 = getelementptr i8, ptr %5, i64 4
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(6) %10, ptr noundef nonnull align 1 dereferenceable(6) @.str.lit.13, i64 6, i1 false)
  store i32 5, ptr %5, align 8
  %11 = call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.pascal.fixed.noeol, ptr nonnull %7)
  %putchar.i = call i32 @putchar(i32 10)
  %12 = call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.pascal.fixed.noeol, ptr nonnull %9)
  %putchar.i5 = call i32 @putchar(i32 10)
  %13 = call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.pascal.fixed.noeol, ptr nonnull %10)
  %putchar.i6 = call i32 @putchar(i32 10)
  ret i32 0
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem: none)
define void @pascal_strings_init() local_unnamed_addr #1 {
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
define noalias noundef ptr @pascal_string_from_literal(ptr readonly captures(none) %0, i64 %1) local_unnamed_addr #2 {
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
define void @pascal_fixed_string_init_literal(ptr writeonly captures(none) %0, i64 %1, ptr readonly captures(none) %2, i64 %3) local_unnamed_addr #3 {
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

; Function Attrs: nofree
define void @pascal_fixed_string_copy(ptr writeonly captures(none) %0, i64 %1, ptr readonly captures(none) %2) local_unnamed_addr #3 {
entry:
  %3 = load i32, ptr %2, align 4
  %4 = zext i32 %3 to i64
  %.not = icmp ult i64 %1, %4
  br i1 %.not, label %overflow, label %copy

copy:                                             ; preds = %entry
  %5 = getelementptr i8, ptr %0, i64 4
  %6 = getelementptr i8, ptr %2, i64 4
  %7 = add nuw nsw i64 %4, 1
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(1) %5, ptr noundef nonnull align 1 dereferenceable(1) %6, i64 %7, i1 false)
  store i32 %3, ptr %0, align 4
  ret void

overflow:                                         ; preds = %entry
  tail call fastcc void @pascal_fixed_string_capacity_error(i64 %4, i64 %1)
  unreachable
}

; Function Attrs: nofree nounwind
define void @write_fixed_cstr(ptr %0) local_unnamed_addr #0 {
entry:
  %1 = getelementptr i8, ptr %0, i64 4
  %2 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.pascal.fixed.noeol, ptr %1)
  ret void
}

; Function Attrs: nofree nounwind
define void @write_newline() local_unnamed_addr #0 {
entry:
  %putchar = tail call i32 @putchar(i32 10)
  ret void
}

; Function Attrs: nofree nounwind
declare noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #0

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite, errnomem: write)
declare noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #4

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem: none)
define noalias noundef ptr @bucle_arc_alloc(i32 %0) local_unnamed_addr #5 {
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
define i32 @bucle_arc_register_type(ptr %0) local_unnamed_addr #1 {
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
declare void @free(ptr allocptr noundef captures(none)) local_unnamed_addr #7

; Function Attrs: cold nofree noreturn
define internal fastcc void @pascal_fixed_string_capacity_error(i64 %0, i64 %1) unnamed_addr #8 {
entry:
  %2 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.pascal.fixed.capacity, i64 %0, i64 %1)
  tail call void @exit(i32 1) #10
  unreachable
}

; Function Attrs: nofree
declare void @exit(i32) local_unnamed_addr #3

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #9

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #0

attributes #0 = { nofree nounwind }
attributes #1 = { mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem: none) }
attributes #2 = { mustprogress nofree nounwind willreturn memory(readwrite, target_mem: none) }
attributes #3 = { nofree }
attributes #4 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite, errnomem: write) "alloc-family"="malloc" }
attributes #5 = { mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem: none) }
attributes #6 = { mustprogress nounwind willreturn memory(readwrite, target_mem: none) }
attributes #7 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" }
attributes #8 = { cold nofree noreturn }
attributes #9 = { nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #10 = { cold }
