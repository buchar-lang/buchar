; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

%BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }

$kBucharStringTypeId = comdat any

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@z = local_unnamed_addr global { double, double } zeroinitializer
@n = local_unnamed_addr global { double, double } zeroinitializer
@.fmt.buchar.complex.noeol = private unnamed_addr constant [7 x i8] c"%g%+gi\00", align 1
@kBucharStringTypeId = linkonce_odr local_unnamed_addr global i32 0, comdat
@.str.buchar_typename = private unnamed_addr constant [7 x i8] c"string\00", align 1
@kBucharStringDesc = internal constant %BucleArcTypeDesc { ptr @.str.buchar_typename, i64 24, ptr @buchar_string_arc_destructor, ptr null, ptr null, ptr null }
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat

; Function Attrs: nofree nounwind
define noundef i64 @main() local_unnamed_addr #0 {
entry:
  store double 1.000000e+00, ptr @z, align 8
  store double 2.000000e+00, ptr getelementptr inbounds nuw (i8, ptr @z, i64 8), align 8
  store double 5.000000e-01, ptr @n, align 8
  store double -2.500000e-01, ptr getelementptr inbounds nuw (i8, ptr @n, i64 8), align 8
  %0 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.buchar.complex.noeol, double 1.000000e+00, double 2.000000e+00)
  %putchar.i = tail call i32 @putchar(i32 10)
  %.unpack = load double, ptr @n, align 8
  %.unpack12 = load double, ptr getelementptr inbounds nuw (i8, ptr @n, i64 8), align 8
  %1 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.buchar.complex.noeol, double %.unpack, double %.unpack12)
  %putchar.i13 = tail call i32 @putchar(i32 10)
  ret i64 0
}

; Function Attrs: nofree nounwind
define void @buchar_print_complex_noeol(double %0, double %1) local_unnamed_addr #0 {
entry:
  %2 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.buchar.complex.noeol, double %0, double %1)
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

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, target_mem: none)
define noalias noundef ptr @buchar_string_from_literal(ptr readonly captures(none) %0, i64 %1) local_unnamed_addr #1 {
entry:
  %tid.i.i = load i32, ptr @kBucharStringTypeId, align 4
  %.not.i.i = icmp eq i32 %tid.i.i, 0
  br i1 %.not.i.i, label %do_reg.i.i, label %entry.buchar_strings_init.exit_crit_edge.i

entry.buchar_strings_init.exit_crit_edge.i:       ; preds = %entry
  %idx.i.phi.trans.insert.i = sext i32 %tid.i.i to i64
  %slot.i.phi.trans.insert.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.phi.trans.insert.i
  %desc.i.pre.i = load ptr, ptr %slot.i.phi.trans.insert.i, align 8
  br label %buchar_string_alloc.exit

do_reg.i.i:                                       ; preds = %entry
  %count.i.i.i = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i.i = sext i32 %count.i.i.i to i64
  %slot.i.i.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i.i
  store ptr @kBucharStringDesc, ptr %slot.i.i.i, align 8
  %2 = add i32 %count.i.i.i, 1
  store i32 %2, ptr @bucle_arc_count, align 4
  store i32 %count.i.i.i, ptr @kBucharStringTypeId, align 4
  br label %buchar_string_alloc.exit

buchar_string_alloc.exit:                         ; preds = %entry.buchar_strings_init.exit_crit_edge.i, %do_reg.i.i
  %desc.i.i = phi ptr [ %desc.i.pre.i, %entry.buchar_strings_init.exit_crit_edge.i ], [ @kBucharStringDesc, %do_reg.i.i ]
  %tid.i = phi i32 [ %tid.i.i, %entry.buchar_strings_init.exit_crit_edge.i ], [ %count.i.i.i, %do_reg.i.i ]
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

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite, errnomem: write)
declare noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem: none)
define noalias noundef ptr @bucle_arc_alloc(i32 %0) local_unnamed_addr #3 {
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
define void @buchar_strings_init() local_unnamed_addr #4 {
entry:
  %tid = load i32, ptr @kBucharStringTypeId, align 4
  %.not = icmp eq i32 %tid, 0
  br i1 %.not, label %do_reg, label %exit

do_reg:                                           ; preds = %entry
  %count.i = load i32, ptr @bucle_arc_count, align 4
  %idx.i = sext i32 %count.i to i64
  %slot.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i
  store ptr @kBucharStringDesc, ptr %slot.i, align 8
  %0 = add i32 %count.i, 1
  store i32 %0, ptr @bucle_arc_count, align 4
  store i32 %count.i, ptr @kBucharStringTypeId, align 4
  br label %exit

exit:                                             ; preds = %do_reg, %entry
  ret void
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem: none)
define i32 @bucle_arc_register_type(ptr %0) local_unnamed_addr #4 {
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
define void @buchar_string_arc_destructor(ptr readonly captures(none) %0) #5 {
entry:
  %1 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %data = load ptr, ptr %1, align 8
  tail call void @free(ptr %data)
  ret void
}

; Function Attrs: mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite)
declare void @free(ptr allocptr noundef captures(none)) local_unnamed_addr #6

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #0

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #7

attributes #0 = { nofree nounwind }
attributes #1 = { mustprogress nofree nounwind willreturn memory(readwrite, target_mem: none) }
attributes #2 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite, errnomem: write) "alloc-family"="malloc" }
attributes #3 = { mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem: none) }
attributes #4 = { mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem: none) }
attributes #5 = { mustprogress nounwind willreturn memory(readwrite, target_mem: none) }
attributes #6 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" }
attributes #7 = { nocallback nofree nounwind willreturn memory(argmem: readwrite) }
