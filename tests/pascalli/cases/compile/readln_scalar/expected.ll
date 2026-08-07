; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

%BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@.fmt.f64 = private unnamed_addr constant [3 x i8] c"%g\00", align 1
@.fmt.rd.i64 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@.fmt.rd.f64 = private unnamed_addr constant [4 x i8] c"%lf\00", align 1
@.str.pascal_typename = private unnamed_addr constant [7 x i8] c"string\00", align 1
@kPascalStringDesc = internal constant %BucleArcTypeDesc { ptr @.str.pascal_typename, i64 24, ptr @pascal_string_arc_destructor, ptr null, ptr null, ptr null }
@kPascalStringTypeId = internal unnamed_addr global i32 0
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat

; Function Attrs: nofree nounwind
define noundef i32 @main() local_unnamed_addr #0 {
entry:
  %val.i1 = alloca double, align 8
  %val.i = alloca i64, align 8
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
  call void @llvm.lifetime.start.p0(ptr nonnull %val.i)
  %1 = call i32 (ptr, ...) @scanf(ptr nonnull @.fmt.rd.i64, ptr nonnull %val.i)
  %2 = load i64, ptr %val.i, align 8
  call void @llvm.lifetime.end.p0(ptr nonnull %val.i)
  call void @llvm.lifetime.start.p0(ptr nonnull %val.i1)
  %3 = call i32 (ptr, ...) @scanf(ptr nonnull @.fmt.rd.f64, ptr nonnull %val.i1)
  %4 = load double, ptr %val.i1, align 8
  call void @llvm.lifetime.end.p0(ptr nonnull %val.i1)
  %5 = call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.rd.i64, i64 %2)
  %putchar.i = call i32 @putchar(i32 10)
  %6 = call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.f64, double %4)
  %putchar.i2 = call i32 @putchar(i32 10)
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
define i64 @read_i64() local_unnamed_addr #0 {
entry:
  %val = alloca i64, align 8
  %0 = call i32 (ptr, ...) @scanf(ptr nonnull @.fmt.rd.i64, ptr nonnull %val)
  %1 = load i64, ptr %val, align 8
  ret i64 %1
}

; Function Attrs: nofree nounwind
define double @read_f64() local_unnamed_addr #0 {
entry:
  %val = alloca double, align 8
  %0 = call i32 (ptr, ...) @scanf(ptr nonnull @.fmt.rd.f64, ptr nonnull %val)
  %1 = load double, ptr %val, align 8
  ret double %1
}

; Function Attrs: nofree nounwind
define void @write_i64(i64 %0) local_unnamed_addr #0 {
entry:
  %1 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.rd.i64, i64 %0)
  ret void
}

; Function Attrs: nofree nounwind
define void @write_newline() local_unnamed_addr #0 {
entry:
  %putchar = tail call i32 @putchar(i32 10)
  ret void
}

; Function Attrs: nofree nounwind
define void @write_f64(double %0) local_unnamed_addr #0 {
entry:
  %1 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.f64, double %0)
  ret void
}

; Function Attrs: nofree nounwind
declare noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #0

; Function Attrs: nofree nounwind
declare noundef i32 @scanf(ptr noundef readonly captures(none), ...) local_unnamed_addr #0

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
define void @pascal_string_arc_destructor(ptr readonly captures(none) %0) #2 {
entry:
  %1 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %data = load ptr, ptr %1, align 8
  tail call void @free(ptr %data)
  ret void
}

; Function Attrs: mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite)
declare void @free(ptr allocptr noundef captures(none)) local_unnamed_addr #3

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #0

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #4

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #4

attributes #0 = { nofree nounwind }
attributes #1 = { mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem: none) }
attributes #2 = { mustprogress nounwind willreturn memory(readwrite, target_mem: none) }
attributes #3 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" }
attributes #4 = { nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
