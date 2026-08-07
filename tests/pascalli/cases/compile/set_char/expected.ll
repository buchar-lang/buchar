; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

%BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@.fmt.i64 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@.str.pascal_typename = private unnamed_addr constant [7 x i8] c"string\00", align 1
@kPascalStringDesc = internal constant %BucleArcTypeDesc { ptr @.str.pascal_typename, i64 24, ptr @pascal_string_arc_destructor, ptr null, ptr null, ptr null }
@kPascalStringTypeId = internal unnamed_addr global i32 0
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
  br label %pascal_strings_init.exit

pascal_strings_init.exit:                         ; preds = %entry, %do_reg.i
  %1 = alloca [4 x i64], align 8
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(32) %1, i8 0, i64 32, i1 false)
  br label %loop.body.i

loop.body.i:                                      ; preds = %loop.body.i, %pascal_strings_init.exit
  %i2.i = phi i64 [ %inext.i, %loop.body.i ], [ 97, %pascal_strings_init.exit ]
  %widx.i = lshr i64 %i2.i, 6
  %bidx.i = and i64 %i2.i, 63
  %mask.i = shl nuw i64 1, %bidx.i
  %wptr.i = getelementptr [8 x i8], ptr %1, i64 %widx.i
  %word.i = load i64, ptr %wptr.i, align 8
  %nword.i = or i64 %mask.i, %word.i
  store i64 %nword.i, ptr %wptr.i, align 8
  %inext.i = add nuw nsw i64 %i2.i, 1
  %exitcond = icmp eq i64 %inext.i, 123
  br i1 %exitcond, label %pascal_set_fill_range.exit, label %loop.body.i

pascal_set_fill_range.exit:                       ; preds = %loop.body.i
  %2 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %3 = load i64, ptr %2, align 8
  %4 = lshr i64 %3, 33
  %.lobit = and i64 %4, 1
  %5 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %.lobit)
  %putchar.i3 = tail call i32 @putchar(i32 10)
  %6 = lshr i64 %3, 58
  %.lobit10 = and i64 %6, 1
  %7 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %.lobit10)
  %putchar.i5 = tail call i32 @putchar(i32 10)
  %8 = lshr i64 %3, 1
  %.lobit11 = and i64 %8, 1
  %9 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %.lobit11)
  %putchar.i7 = tail call i32 @putchar(i32 10)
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

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define void @pascal_set_fill_range(ptr captures(none) %0, i64 %1, i64 %2, i64 %3) local_unnamed_addr #2 {
entry:
  %cmp.not1 = icmp sgt i64 %1, %2
  br i1 %cmp.not1, label %exit, label %loop.body

loop.body:                                        ; preds = %entry, %loop.body
  %i2 = phi i64 [ %inext, %loop.body ], [ %1, %entry ]
  %offset = sub i64 %i2, %3
  %widx = lshr i64 %offset, 6
  %bidx = and i64 %offset, 63
  %mask = shl nuw i64 1, %bidx
  %wptr = getelementptr [8 x i8], ptr %0, i64 %widx
  %word = load i64, ptr %wptr, align 4
  %nword = or i64 %word, %mask
  store i64 %nword, ptr %wptr, align 4
  %inext = add i64 %i2, 1
  %cmp.not = icmp sgt i64 %inext, %2
  br i1 %cmp.not, label %exit, label %loop.body

exit:                                             ; preds = %loop.body, %entry
  ret void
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
declare noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #0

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
define void @pascal_string_arc_destructor(ptr readonly captures(none) %0) #3 {
entry:
  %1 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %data = load ptr, ptr %1, align 8
  tail call void @free(ptr %data)
  ret void
}

; Function Attrs: mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite)
declare void @free(ptr allocptr noundef captures(none)) local_unnamed_addr #4

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #0

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #5

attributes #0 = { nofree nounwind }
attributes #1 = { mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem: none) }
attributes #2 = { nofree norecurse nosync nounwind memory(argmem: readwrite) }
attributes #3 = { mustprogress nounwind willreturn memory(readwrite, target_mem: none) }
attributes #4 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" }
attributes #5 = { nocallback nofree nounwind willreturn memory(argmem: write) }
