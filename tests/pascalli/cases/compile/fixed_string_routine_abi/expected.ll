; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

%BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@.str.lit.47 = private unnamed_addr constant [6 x i8] c"hello\00", align 1
@.str.lit.32 = private unnamed_addr constant [5 x i8] c"copy\00", align 1
@.str.lit.41 = private unnamed_addr constant [5 x i8] c"made\00", align 1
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
  br i1 %.not.i, label %do_reg.i, label %pascal_strings_init.exit

do_reg.i:                                         ; preds = %entry
  %count.i.i = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i = sext i32 %count.i.i to i64
  %slot.i.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i
  store ptr @kPascalStringDesc, ptr %slot.i.i, align 8
  %0 = add i32 %count.i.i, 1
  store i32 %0, ptr @bucle_arc_count, align 4
  store i32 %count.i.i, ptr @kPascalStringTypeId, align 4
  %1 = icmp eq i32 %count.i.i, 0
  br label %pascal_strings_init.exit

pascal_strings_init.exit:                         ; preds = %entry, %do_reg.i
  %tid.i.i.i = phi i1 [ false, %entry ], [ %1, %do_reg.i ]
  %2 = alloca { i32, [9 x i8] }, align 8
  %3 = getelementptr inbounds nuw i8, ptr %2, i64 4
  %4 = alloca { i32, [13 x i8] }, align 8
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 4
  %6 = alloca { i32, [9 x i8] }, align 8
  %7 = getelementptr inbounds nuw i8, ptr %6, i64 4
  br i1 %tid.i.i.i, label %pascal_fixed_string_copy.exit.i, label %pascal_fixed_string_copy.exit.i.thread

pascal_fixed_string_copy.exit.i.thread:           ; preds = %pascal_strings_init.exit
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(6) %3, ptr noundef nonnull align 1 dereferenceable(6) @.str.lit.47, i64 6, i1 false)
  store i32 5, ptr %2, align 8
  br label %transfer.exit

pascal_fixed_string_copy.exit.i:                  ; preds = %pascal_strings_init.exit
  %count.i.i.i.i = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i.i.i = sext i32 %count.i.i.i.i to i64
  %slot.i.i.i.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i.i.i
  store ptr @kPascalStringDesc, ptr %slot.i.i.i.i, align 8
  %8 = add i32 %count.i.i.i.i, 1
  store i32 %8, ptr @bucle_arc_count, align 4
  store i32 %count.i.i.i.i, ptr @kPascalStringTypeId, align 4
  %9 = icmp eq i32 %count.i.i.i.i, 0
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(6) %3, ptr noundef nonnull align 1 dereferenceable(6) @.str.lit.47, i64 6, i1 false)
  store i32 5, ptr %2, align 8
  br i1 %9, label %do_reg.i.i.i.i, label %transfer.exit

do_reg.i.i.i.i:                                   ; preds = %pascal_fixed_string_copy.exit.i
  %count.i.i.i.i.i = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i.i.i.i = sext i32 %count.i.i.i.i.i to i64
  %slot.i.i.i.i.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i.i.i.i
  store ptr @kPascalStringDesc, ptr %slot.i.i.i.i.i, align 8
  %10 = add i32 %count.i.i.i.i.i, 1
  store i32 %10, ptr @bucle_arc_count, align 4
  store i32 %count.i.i.i.i.i, ptr @kPascalStringTypeId, align 4
  br label %transfer.exit

transfer.exit:                                    ; preds = %pascal_fixed_string_copy.exit.i.thread, %pascal_fixed_string_copy.exit.i, %do_reg.i.i.i.i
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(6) %5, ptr noundef nonnull readonly align 4 dereferenceable(6) %3, i64 6, i1 false)
  store i32 5, ptr %4, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(5) %7, ptr noundef nonnull align 1 dereferenceable(5) @.str.lit.32, i64 5, i1 false)
  store i32 4, ptr %6, align 8
  %11 = call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.pascal.fixed.noeol, ptr nonnull %3)
  %putchar.i = call i32 @putchar(i32 10)
  %12 = call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.pascal.fixed.noeol, ptr nonnull %5)
  %putchar.i1 = call i32 @putchar(i32 10)
  %13 = call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.pascal.fixed.noeol, ptr nonnull %7)
  %putchar.i2 = call i32 @putchar(i32 10)
  %14 = alloca { i32, [9 x i8] }, align 8
  %tid.i.i.i.i3 = load i32, ptr @kPascalStringTypeId, align 4
  %.not.i.i.i.i4 = icmp eq i32 %tid.i.i.i.i3, 0
  br i1 %.not.i.i.i.i4, label %do_reg.i.i.i.i6, label %make.exit

do_reg.i.i.i.i6:                                  ; preds = %transfer.exit
  %count.i.i.i.i.i7 = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i.i.i.i8 = sext i32 %count.i.i.i.i.i7 to i64
  %slot.i.i.i.i.i9 = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i.i.i.i8
  store ptr @kPascalStringDesc, ptr %slot.i.i.i.i.i9, align 8
  %15 = add i32 %count.i.i.i.i.i7, 1
  store i32 %15, ptr @bucle_arc_count, align 4
  store i32 %count.i.i.i.i.i7, ptr @kPascalStringTypeId, align 4
  br label %make.exit

make.exit:                                        ; preds = %transfer.exit, %do_reg.i.i.i.i6
  %16 = getelementptr inbounds nuw i8, ptr %14, i64 4
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(5) %16, ptr noundef nonnull align 1 dereferenceable(5) @.str.lit.41, i64 5, i1 false)
  store i32 4, ptr %14, align 8
  %17 = call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.pascal.fixed.noeol, ptr nonnull %16)
  %putchar.i10 = call i32 @putchar(i32 10)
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

; Function Attrs: nofree
define void @transfer(ptr readonly captures(none) %0, ptr readonly captures(none) %1, ptr writeonly captures(none) %2, ptr writeonly captures(none) %3) local_unnamed_addr #2 {
entry:
  %4 = load i32, ptr %0, align 4
  %.not.i = icmp ugt i32 %4, 8
  br i1 %.not.i, label %overflow.i, label %pascal_fixed_string_copy.exit

overflow.i:                                       ; preds = %entry
  %5 = zext i32 %4 to i64
  tail call fastcc void @pascal_fixed_string_capacity_error(i64 %5, i64 8)
  unreachable

pascal_fixed_string_copy.exit:                    ; preds = %entry
  %tid.i.i.i = load i32, ptr @kPascalStringTypeId, align 4
  %.not.i.i.i = icmp eq i32 %tid.i.i.i, 0
  br i1 %.not.i.i.i, label %do_reg.i.i.i, label %pascal_string_from_literal.exit

do_reg.i.i.i:                                     ; preds = %pascal_fixed_string_copy.exit
  %count.i.i.i.i = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i.i.i = sext i32 %count.i.i.i.i to i64
  %slot.i.i.i.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i.i.i
  store ptr @kPascalStringDesc, ptr %slot.i.i.i.i, align 8
  %6 = add i32 %count.i.i.i.i, 1
  store i32 %6, ptr @bucle_arc_count, align 4
  store i32 %count.i.i.i.i, ptr @kPascalStringTypeId, align 4
  br label %pascal_string_from_literal.exit

pascal_string_from_literal.exit:                  ; preds = %pascal_fixed_string_copy.exit, %do_reg.i.i.i
  %7 = load i32, ptr %1, align 4
  %8 = zext i32 %7 to i64
  %.not.i1 = icmp ugt i32 %7, 12
  br i1 %.not.i1, label %overflow.i2, label %pascal_fixed_string_copy.exit6

overflow.i2:                                      ; preds = %pascal_string_from_literal.exit
  tail call fastcc void @pascal_fixed_string_capacity_error(i64 %8, i64 12)
  unreachable

pascal_fixed_string_copy.exit6:                   ; preds = %pascal_string_from_literal.exit
  %9 = getelementptr i8, ptr %2, i64 4
  %10 = getelementptr i8, ptr %1, i64 4
  %11 = add nuw nsw i64 %8, 1
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(1) %9, ptr noundef nonnull readonly align 1 dereferenceable(1) %10, i64 %11, i1 false)
  store i32 %7, ptr %2, align 4
  %12 = getelementptr i8, ptr %3, i64 4
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(5) %12, ptr noundef nonnull align 1 dereferenceable(5) @.str.lit.32, i64 5, i1 false)
  store i32 4, ptr %3, align 4
  ret void
}

; Function Attrs: nofree
define void @pascal_fixed_string_copy(ptr writeonly captures(none) %0, i64 %1, ptr readonly captures(none) %2) local_unnamed_addr #2 {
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

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, target_mem: none)
define noalias noundef ptr @pascal_string_from_literal(ptr readonly captures(none) %0, i64 %1) local_unnamed_addr #3 {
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

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem: none)
define void @make(ptr writeonly captures(none) initializes((0, 9)) %0) local_unnamed_addr #4 {
entry:
  %tid.i.i.i = load i32, ptr @kPascalStringTypeId, align 4
  %.not.i.i.i = icmp eq i32 %tid.i.i.i, 0
  br i1 %.not.i.i.i, label %do_reg.i.i.i, label %pascal_string_from_literal.exit

do_reg.i.i.i:                                     ; preds = %entry
  %count.i.i.i.i = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i.i.i = sext i32 %count.i.i.i.i to i64
  %slot.i.i.i.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i.i.i
  store ptr @kPascalStringDesc, ptr %slot.i.i.i.i, align 8
  %1 = add i32 %count.i.i.i.i, 1
  store i32 %1, ptr @bucle_arc_count, align 4
  store i32 %count.i.i.i.i, ptr @kPascalStringTypeId, align 4
  br label %pascal_string_from_literal.exit

pascal_string_from_literal.exit:                  ; preds = %entry, %do_reg.i.i.i
  %2 = getelementptr i8, ptr %0, i64 4
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(5) %2, ptr noundef nonnull align 1 dereferenceable(5) @.str.lit.41, i64 5, i1 false)
  store i32 4, ptr %0, align 4
  ret void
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
declare noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #5

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem: none)
define noalias noundef ptr @bucle_arc_alloc(i32 %0) local_unnamed_addr #6 {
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
define void @pascal_string_arc_destructor(ptr readonly captures(none) %0) #7 {
entry:
  %1 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %data = load ptr, ptr %1, align 8
  tail call void @free(ptr %data)
  ret void
}

; Function Attrs: mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite)
declare void @free(ptr allocptr noundef captures(none)) local_unnamed_addr #8

; Function Attrs: cold nofree noreturn
define internal fastcc void @pascal_fixed_string_capacity_error(i64 %0, i64 %1) unnamed_addr #9 {
entry:
  %2 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.pascal.fixed.capacity, i64 %0, i64 %1)
  tail call void @exit(i32 1) #11
  unreachable
}

; Function Attrs: nofree
declare void @exit(i32) local_unnamed_addr #2

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #10

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #0

attributes #0 = { nofree nounwind }
attributes #1 = { mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem: none) }
attributes #2 = { nofree }
attributes #3 = { mustprogress nofree nounwind willreturn memory(readwrite, target_mem: none) }
attributes #4 = { mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem: none) }
attributes #5 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite, errnomem: write) "alloc-family"="malloc" }
attributes #6 = { mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem: none) }
attributes #7 = { mustprogress nounwind willreturn memory(readwrite, target_mem: none) }
attributes #8 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" }
attributes #9 = { cold nofree noreturn }
attributes #10 = { nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #11 = { cold }
