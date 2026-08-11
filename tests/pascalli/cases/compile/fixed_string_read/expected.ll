; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

%BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@_read_line_buf = private global [256 x i8] zeroinitializer, align 1
@.fmt.rd.str = private unnamed_addr constant [9 x i8] c"%255[^\0A]\00", align 1
@.fmt.skip.nl = private unnamed_addr constant [4 x i8] c"%*c\00", align 1
@.str.pascal_typename = private unnamed_addr constant [7 x i8] c"string\00", align 1
@kPascalStringDesc = internal constant %BucleArcTypeDesc { ptr @.str.pascal_typename, i64 24, ptr @pascal_string_arc_destructor, ptr null, ptr null, ptr null }
@kPascalStringTypeId = internal unnamed_addr global i32 0
@.fmt.pascal.fixed.noeol = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@.fmt.pascal.fixed.capacity = private unnamed_addr constant [76 x i8] c"runtime error: fixed-string capacity exceeded (length=%llu, capacity=%llu)\0A\00", align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat

; Function Attrs: nofree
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
  br label %pascal_strings_init.exit

pascal_strings_init.exit:                         ; preds = %entry, %do_reg.i
  %1 = alloca { i32, [13 x i8] }, align 8
  %2 = getelementptr inbounds nuw i8, ptr %1, i64 4
  store i8 0, ptr %2, align 4
  %3 = tail call i32 (ptr, ...) @scanf(ptr nonnull @.fmt.rd.str, ptr nonnull @_read_line_buf)
  %4 = tail call i32 (ptr, ...) @scanf(ptr nonnull @.fmt.skip.nl)
  %5 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) @_read_line_buf)
  %.not.i1 = icmp ugt i64 %5, 12
  br i1 %.not.i1, label %overflow.i, label %pascal_fixed_string_init_literal.exit

overflow.i:                                       ; preds = %pascal_strings_init.exit
  tail call fastcc void @pascal_fixed_string_capacity_error(i64 %5, i64 12)
  unreachable

pascal_fixed_string_init_literal.exit:            ; preds = %pascal_strings_init.exit
  %6 = add nuw nsw i64 %5, 1
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(1) %2, ptr noundef nonnull align 1 dereferenceable(1) @_read_line_buf, i64 %6, i1 false)
  %7 = trunc nuw nsw i64 %5 to i32
  store i32 %7, ptr %1, align 8
  %8 = call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.pascal.fixed.noeol, ptr nonnull %2)
  %putchar.i = call i32 @putchar(i32 10)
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

; Function Attrs: nofree nounwind
define noundef nonnull ptr @read_line() local_unnamed_addr #2 {
entry:
  %0 = tail call i32 (ptr, ...) @scanf(ptr nonnull @.fmt.rd.str, ptr nonnull @_read_line_buf)
  %1 = tail call i32 (ptr, ...) @scanf(ptr nonnull @.fmt.skip.nl)
  ret ptr @_read_line_buf
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare i64 @strlen(ptr captures(none)) local_unnamed_addr #3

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

; Function Attrs: nofree nounwind
declare noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #2

; Function Attrs: nofree nounwind
declare noundef i32 @scanf(ptr noundef readonly captures(none), ...) local_unnamed_addr #2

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
define void @pascal_string_arc_destructor(ptr readonly captures(none) %0) #4 {
entry:
  %1 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %data = load ptr, ptr %1, align 8
  tail call void @free(ptr %data)
  ret void
}

; Function Attrs: mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite)
declare void @free(ptr allocptr noundef captures(none)) local_unnamed_addr #5

; Function Attrs: cold nofree noreturn
define internal fastcc void @pascal_fixed_string_capacity_error(i64 %0, i64 %1) unnamed_addr #6 {
entry:
  %2 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.pascal.fixed.capacity, i64 %0, i64 %1)
  tail call void @exit(i32 1) #8
  unreachable
}

; Function Attrs: nofree
declare void @exit(i32) local_unnamed_addr #0

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #7

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #2

attributes #0 = { nofree }
attributes #1 = { mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem: none) }
attributes #2 = { nofree nounwind }
attributes #3 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: read) }
attributes #4 = { mustprogress nounwind willreturn memory(readwrite, target_mem: none) }
attributes #5 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" }
attributes #6 = { cold nofree noreturn }
attributes #7 = { nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #8 = { cold }
