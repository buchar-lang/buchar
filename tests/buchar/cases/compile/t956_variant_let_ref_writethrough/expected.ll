; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@__bucle.src.6.source = global { i64, [2 x i64] } zeroinitializer
@.str.lit.10 = private unnamed_addr constant [7 x i8] c"before\00", align 1
@kBucharStringTypeId = internal unnamed_addr global i32 0, align 4
@kBucharStringDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str.6.68, i64 24, ptr @buchar_string_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str.62 = private unnamed_addr constant [31 x i8] c"runtime error: variant holds '\00", align 1
@.str.1.63 = private unnamed_addr constant [14 x i8] c"', expected '\00", align 1
@.str.3.65 = private unnamed_addr constant [4 x i8] c"int\00", align 1
@.str.4.66 = private unnamed_addr constant [6 x i8] c"float\00", align 1
@.str.5.67 = private unnamed_addr constant [8 x i8] c"complex\00", align 1
@.str.6.68 = private unnamed_addr constant [7 x i8] c"string\00", align 1
@.str.7.69 = private unnamed_addr constant [10 x i8] c"<invalid>\00", align 1
@switch.table.variant_type_name = private unnamed_addr constant [4 x ptr] [ptr @.str.3.65, ptr @.str.4.66, ptr @.str.5.67, ptr @.str.6.68], align 8
@.str.81 = private unnamed_addr constant [34 x i8] c"runtime error: out of memory in '\00", align 1
@.str.2.83 = private unnamed_addr constant [17 x i8] c"runtime error: '\00", align 1
@.str.3.84 = private unnamed_addr constant [15 x i8] c"' cannot hold \00", align 1
@.str.5.86 = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@.str.6.87 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@.str.1.93 = private unnamed_addr constant [3 x i8] c"%g\00", align 1
@.str.2.94 = private unnamed_addr constant [4 x i8] c"%+g\00", align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat
@.bucle_arc_site = private unnamed_addr constant [18 x i8] c"ARC type registry\00", align 1
@str.98 = private unnamed_addr constant [2 x i8] c"'\00", align 1
@str.99 = private unnamed_addr constant [10 x i8] c" elements\00", align 1

; Function Attrs: uwtable
define noundef i64 @main() local_unnamed_addr #0 {
do_release.i.i.i:
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(24) @__bucle.src.6.source, i8 0, i64 24, i1 false)
  %0 = tail call ptr @buchar_string_from_literal(ptr nonnull @.str.lit.10, i64 6)
  store i64 0, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.6.source, i64 16), align 16
  store i64 3, ptr @__bucle.src.6.source, align 16
  store ptr %0, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.6.source, i64 8), align 8
  %hdr.i.i4.i = getelementptr i8, ptr %0, i64 -16
  %rc.i.i5.i = load i64, ptr %hdr.i.i4.i, align 4
  %rc1.i.i.i = add i64 %rc.i.i5.i, -1
  store i64 %rc1.i.i.i, ptr %hdr.i.i4.i, align 4
  %1 = icmp eq i64 %rc1.i.i.i, 0
  br i1 %1, label %do_free.i.i.i, label %buchar_variant_typename.exit

do_free.i.i.i:                                    ; preds = %do_release.i.i.i
  %tidp.i.i.i = getelementptr i8, ptr %0, i64 -8
  %tid.i.i.i = load i32, ptr %tidp.i.i.i, align 4
  %2 = add i32 %tid.i.i.i, -1
  %3 = icmp ult i32 %2, 63
  br i1 %3, label %lookup_desc.i.i.i, label %skip_dtor.i.i.i

lookup_desc.i.i.i:                                ; preds = %do_free.i.i.i
  %idx.i.i.i = zext nneg i32 %tid.i.i.i to i64
  %slot.i.i.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i
  %desc.i.i.i = load ptr, ptr %slot.i.i.i, align 8
  %4 = icmp eq ptr %desc.i.i.i, null
  br i1 %4, label %skip_dtor.i.i.i, label %read_dtor.i.i.i

read_dtor.i.i.i:                                  ; preds = %lookup_desc.i.i.i
  %dtorp.i.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i.i, i64 16
  %dtor.i.i.i = load ptr, ptr %dtorp.i.i.i, align 8
  %5 = icmp eq ptr %dtor.i.i.i, null
  br i1 %5, label %skip_dtor.i.i.i, label %call_dtor.i.i.i

call_dtor.i.i.i:                                  ; preds = %read_dtor.i.i.i
  tail call void %dtor.i.i.i(ptr nonnull %0) #21
  br label %skip_dtor.i.i.i

skip_dtor.i.i.i:                                  ; preds = %call_dtor.i.i.i, %read_dtor.i.i.i, %lookup_desc.i.i.i, %do_free.i.i.i
  tail call void @free(ptr %hdr.i.i4.i)
  br label %buchar_variant_typename.exit

buchar_variant_typename.exit:                     ; preds = %do_release.i.i.i, %skip_dtor.i.i.i
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(24) @__bucle.src.6.source, i8 0, i64 24, i1 false)
  store i64 7, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.6.source, i64 8), align 8
  %6 = tail call noundef nonnull ptr @buchar_string_from_literal(ptr noundef nonnull @.str.3.65, i64 noundef 3) #21
  tail call void @buchar_variant_print_noeol(ptr nonnull @__bucle.src.6.source)
  %putchar.i = tail call i32 @putchar(i32 32)
  %7 = getelementptr inbounds nuw i8, ptr %6, i64 16
  %8 = load ptr, ptr %7, align 8, !tbaa !20
  %9 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.86, ptr noundef %8) #21
  %putchar.i1 = tail call i32 @putchar(i32 10)
  %hdr.i = getelementptr i8, ptr %6, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 8
  %rc1.i = add i64 %rc.i, -1
  store i64 %rc1.i, ptr %hdr.i, align 8
  %10 = icmp eq i64 %rc1.i, 0
  br i1 %10, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %buchar_variant_typename.exit
  %tidp.i = getelementptr i8, ptr %6, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %11 = add i32 %tid.i, -1
  %12 = icmp ult i32 %11, 63
  br i1 %12, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %13 = icmp eq ptr %desc.i, null
  br i1 %13, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %14 = icmp eq ptr %dtor.i, null
  br i1 %14, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %6)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @free(ptr %hdr.i)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %buchar_variant_typename.exit, %skip_dtor.i
  %15 = load i64, ptr @__bucle.src.6.source, align 16, !tbaa !25
  %16 = icmp eq i64 %15, 3
  br i1 %16, label %17, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit18

17:                                               ; preds = %bucle_arc_release.exit
  %18 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.6.source, i64 8), align 8, !tbaa !27
  %19 = inttoptr i64 %18 to ptr
  %20 = icmp eq i64 %18, 0
  br i1 %20, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit18, label %do_release.i.i.i2

do_release.i.i.i2:                                ; preds = %17
  %hdr.i.i4.i3 = getelementptr i8, ptr %19, i64 -16
  %rc.i.i5.i4 = load i64, ptr %hdr.i.i4.i3, align 4
  %rc1.i.i.i5 = add i64 %rc.i.i5.i4, -1
  store i64 %rc1.i.i.i5, ptr %hdr.i.i4.i3, align 4
  %21 = icmp eq i64 %rc1.i.i.i5, 0
  br i1 %21, label %do_free.i.i.i6, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit18

do_free.i.i.i6:                                   ; preds = %do_release.i.i.i2
  %tidp.i.i.i7 = getelementptr i8, ptr %19, i64 -8
  %tid.i.i.i8 = load i32, ptr %tidp.i.i.i7, align 4
  %22 = add i32 %tid.i.i.i8, -1
  %23 = icmp ult i32 %22, 63
  br i1 %23, label %lookup_desc.i.i.i10, label %skip_dtor.i.i.i9

lookup_desc.i.i.i10:                              ; preds = %do_free.i.i.i6
  %idx.i.i.i11 = zext nneg i32 %tid.i.i.i8 to i64
  %slot.i.i.i12 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i11
  %desc.i.i.i13 = load ptr, ptr %slot.i.i.i12, align 8
  %24 = icmp eq ptr %desc.i.i.i13, null
  br i1 %24, label %skip_dtor.i.i.i9, label %read_dtor.i.i.i14

read_dtor.i.i.i14:                                ; preds = %lookup_desc.i.i.i10
  %dtorp.i.i.i15 = getelementptr inbounds nuw i8, ptr %desc.i.i.i13, i64 16
  %dtor.i.i.i16 = load ptr, ptr %dtorp.i.i.i15, align 8
  %25 = icmp eq ptr %dtor.i.i.i16, null
  br i1 %25, label %skip_dtor.i.i.i9, label %call_dtor.i.i.i17

call_dtor.i.i.i17:                                ; preds = %read_dtor.i.i.i14
  tail call void %dtor.i.i.i16(ptr nonnull %19) #21
  br label %skip_dtor.i.i.i9

skip_dtor.i.i.i9:                                 ; preds = %call_dtor.i.i.i17, %read_dtor.i.i.i14, %lookup_desc.i.i.i10, %do_free.i.i.i6
  tail call void @free(ptr %hdr.i.i4.i3)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit18

__arc_elem_witness_tagged_union_int_float_complex_string.exit18: ; preds = %bucle_arc_release.exit, %17, %do_release.i.i.i2, %skip_dtor.i.i.i9
  ret i64 0
}

; Function Attrs: nounwind uwtable
define void @__arc_elem_witness_tagged_union_int_float_complex_string(i64 %0, ptr readonly captures(none) %1) local_unnamed_addr #1 {
entry:
  %2 = load i64, ptr %1, align 8, !tbaa !25
  %3 = icmp eq i64 %2, 3
  switch i64 %0, label %copyin [
    i64 2, label %destroy
    i64 1, label %retain
  ]

common.ret:                                       ; preds = %skip_dtor.i.i, %do_release.i.i, %16, %destroy, %do_retain.i.i1, %10, %retain, %do_retain.i.i, %4, %copyin
  ret void

copyin:                                           ; preds = %entry
  br i1 %3, label %4, label %common.ret

4:                                                ; preds = %copyin
  %5 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %6 = load i64, ptr %5, align 8, !tbaa !27
  %7 = icmp eq i64 %6, 0
  br i1 %7, label %common.ret, label %do_retain.i.i

do_retain.i.i:                                    ; preds = %4
  %8 = inttoptr i64 %6 to ptr
  %hdr.i.i = getelementptr i8, ptr %8, i64 -16
  %rc.i.i = load i64, ptr %hdr.i.i, align 4
  %9 = add i64 %rc.i.i, 1
  store i64 %9, ptr %hdr.i.i, align 4
  br label %common.ret

retain:                                           ; preds = %entry
  br i1 %3, label %10, label %common.ret

10:                                               ; preds = %retain
  %11 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %12 = load i64, ptr %11, align 8, !tbaa !27
  %13 = icmp eq i64 %12, 0
  br i1 %13, label %common.ret, label %do_retain.i.i1

do_retain.i.i1:                                   ; preds = %10
  %14 = inttoptr i64 %12 to ptr
  %hdr.i.i2 = getelementptr i8, ptr %14, i64 -16
  %rc.i.i3 = load i64, ptr %hdr.i.i2, align 4
  %15 = add i64 %rc.i.i3, 1
  store i64 %15, ptr %hdr.i.i2, align 4
  br label %common.ret

destroy:                                          ; preds = %entry
  br i1 %3, label %16, label %common.ret

16:                                               ; preds = %destroy
  %17 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %18 = load i64, ptr %17, align 8, !tbaa !27
  %19 = inttoptr i64 %18 to ptr
  %20 = icmp eq i64 %18, 0
  br i1 %20, label %common.ret, label %do_release.i.i

do_release.i.i:                                   ; preds = %16
  %hdr.i.i4 = getelementptr i8, ptr %19, i64 -16
  %rc.i.i5 = load i64, ptr %hdr.i.i4, align 4
  %rc1.i.i = add i64 %rc.i.i5, -1
  store i64 %rc1.i.i, ptr %hdr.i.i4, align 4
  %21 = icmp eq i64 %rc1.i.i, 0
  br i1 %21, label %do_free.i.i, label %common.ret

do_free.i.i:                                      ; preds = %do_release.i.i
  %tidp.i.i = getelementptr i8, ptr %19, i64 -8
  %tid.i.i = load i32, ptr %tidp.i.i, align 4
  %22 = add i32 %tid.i.i, -1
  %23 = icmp ult i32 %22, 63
  br i1 %23, label %lookup_desc.i.i, label %skip_dtor.i.i

lookup_desc.i.i:                                  ; preds = %do_free.i.i
  %idx.i.i = zext nneg i32 %tid.i.i to i64
  %slot.i.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i
  %desc.i.i = load ptr, ptr %slot.i.i, align 8
  %24 = icmp eq ptr %desc.i.i, null
  br i1 %24, label %skip_dtor.i.i, label %read_dtor.i.i

read_dtor.i.i:                                    ; preds = %lookup_desc.i.i
  %dtorp.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i, i64 16
  %dtor.i.i = load ptr, ptr %dtorp.i.i, align 8
  %25 = icmp eq ptr %dtor.i.i, null
  br i1 %25, label %skip_dtor.i.i, label %call_dtor.i.i

call_dtor.i.i:                                    ; preds = %read_dtor.i.i
  tail call void %dtor.i.i(ptr nonnull %19) #21
  br label %skip_dtor.i.i

skip_dtor.i.i:                                    ; preds = %call_dtor.i.i, %read_dtor.i.i, %lookup_desc.i.i, %do_free.i.i
  tail call void @free(ptr %hdr.i.i4)
  br label %common.ret
}

; Function Attrs: nofree nounwind uwtable
define void @write_newline() local_unnamed_addr #2 {
entry:
  %putchar = tail call i32 @putchar(i32 10)
  ret void
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #3

; Function Attrs: uwtable
define void @bucle_arc_release(ptr %0) local_unnamed_addr #0 {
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

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #4

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_i64_noeol(i64 noundef %0) local_unnamed_addr #5 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.87, i64 noundef %0) #21
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_f64_noeol(double noundef %0) local_unnamed_addr #5 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.93, double noundef %0) #21
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_sep() local_unnamed_addr #5 {
  %putchar = tail call i32 @putchar(i32 32)
  ret void
}

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #6

; Function Attrs: mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define internal void @buchar_string_arc_destructor(ptr noundef readonly captures(none) %0) #7 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !20
  tail call void @free(ptr noundef %3)
  ret void
}

; Function Attrs: mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local void @free(ptr allocptr noundef captures(none)) local_unnamed_addr #8

; Function Attrs: nofree nounwind uwtable
define dso_local range(i32 0, 64) i32 @bucle_arc_register_type(ptr noundef %0) local_unnamed_addr #9 {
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

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias noundef ptr @bucle_arc_alloc(i32 noundef %0) local_unnamed_addr #10 {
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
declare i64 @llvm.umax.i64(i64, i64) #11

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #12

; Function Attrs: nofree nounwind uwtable
define dso_local noundef nonnull ptr @buchar_string_from_literal(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #9 {
  %3 = load i32, ptr @kBucharStringTypeId, align 4, !tbaa !11
  %4 = icmp eq i32 %3, 0
  %count.i4.pre.i = load i32, ptr @bucle_arc_count, align 4
  br i1 %4, label %5, label %9

5:                                                ; preds = %2
  %6 = icmp ugt i32 %count.i4.pre.i, 63
  br i1 %6, label %registry_full.i.i, label %bucle_arc_register_type.exit.i

registry_full.i.i:                                ; preds = %5
  %7 = sext i32 %count.i4.pre.i to i64
  tail call void @bucle_rt_extent_error(ptr nonnull @.bucle_arc_site, i64 %7)
  unreachable

bucle_arc_register_type.exit.i:                   ; preds = %5
  %idx.i.i = zext nneg i32 %count.i4.pre.i to i64
  %slot.i.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i
  store ptr @kBucharStringDesc, ptr %slot.i.i, align 8
  %8 = add nuw nsw i32 %count.i4.pre.i, 1
  store i32 %8, ptr @bucle_arc_count, align 4
  store i32 %count.i4.pre.i, ptr @kBucharStringTypeId, align 4, !tbaa !11
  br label %9

9:                                                ; preds = %bucle_arc_register_type.exit.i, %2
  %count.i4.i = phi i32 [ %count.i4.pre.i, %2 ], [ %8, %bucle_arc_register_type.exit.i ]
  %10 = phi i32 [ %3, %2 ], [ %count.i4.pre.i, %bucle_arc_register_type.exit.i ]
  %11 = icmp eq i32 %10, 0
  %12 = icmp uge i32 %10, %count.i4.i
  %13 = or i1 %11, %12
  br i1 %13, label %bucle_arc_alloc.exit.thread.i, label %lookup.i.i

lookup.i.i:                                       ; preds = %9
  %idx.i5.i = sext i32 %10 to i64
  %slot.i6.i = getelementptr inbounds ptr, ptr @bucle_arc_registry, i64 %idx.i5.i
  %desc.i.i = load ptr, ptr %slot.i6.i, align 8
  %14 = icmp eq ptr %desc.i.i, null
  br i1 %14, label %bucle_arc_alloc.exit.thread.i, label %alloc.i.i

alloc.i.i:                                        ; preds = %lookup.i.i
  %szp.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i, i64 8
  %psize.i.i = load i64, ptr %szp.i.i, align 4
  %total.i.i = add i64 %psize.i.i, 16
  %hdr.i.i = tail call ptr @malloc(i64 %total.i.i)
  %15 = icmp eq ptr %hdr.i.i, null
  br i1 %15, label %bucle_arc_alloc.exit.thread.i, label %bucle_arc_alloc.exit.i

bucle_arc_alloc.exit.i:                           ; preds = %alloc.i.i
  store i64 1, ptr %hdr.i.i, align 4
  %16 = getelementptr inbounds nuw i8, ptr %hdr.i.i, i64 8
  store i32 %10, ptr %16, align 4
  %17 = getelementptr inbounds nuw i8, ptr %hdr.i.i, i64 12
  store i32 0, ptr %17, align 4
  %payload.i.i = getelementptr i8, ptr %hdr.i.i, i64 16
  %18 = icmp eq ptr %payload.i.i, null
  br i1 %18, label %bucle_arc_alloc.exit.thread.i, label %19

bucle_arc_alloc.exit.thread.i:                    ; preds = %bucle_arc_alloc.exit.i, %alloc.i.i, %lookup.i.i, %9
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.6.68) #21
  unreachable

19:                                               ; preds = %bucle_arc_alloc.exit.i
  %20 = getelementptr i8, ptr %hdr.i.i, i64 24
  store i64 %1, ptr %20, align 8, !tbaa !28
  %21 = add i64 %1, 1
  %22 = icmp slt i64 %21, 0
  br i1 %22, label %23, label %24

23:                                               ; preds = %19
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.6.68, i64 noundef %21) #21
  unreachable

24:                                               ; preds = %19
  %25 = tail call i64 @llvm.umax.i64(i64 %21, i64 1)
  %26 = tail call ptr @malloc(i64 noundef %25) #22
  %27 = icmp eq ptr %26, null
  br i1 %27, label %28, label %buchar_string_alloc.exit

28:                                               ; preds = %24
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.6.68) #21
  unreachable

buchar_string_alloc.exit:                         ; preds = %24
  %29 = getelementptr i8, ptr %hdr.i.i, i64 32
  store ptr %26, ptr %29, align 8, !tbaa !20
  store i8 0, ptr %26, align 1, !tbaa !29
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %26, ptr align 1 %0, i64 %1, i1 false)
  %30 = getelementptr inbounds i8, ptr %26, i64 %1
  store i8 0, ptr %30, align 1, !tbaa !29
  store i64 %1, ptr %payload.i.i, align 8, !tbaa !30
  ret ptr %payload.i.i
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #13

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i64 0, 2) i64 @buchar_string_eq(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #14 {
  %3 = load i64, ptr %0, align 8, !tbaa !30
  %4 = load i64, ptr %1, align 8, !tbaa !30
  %5 = icmp eq i64 %3, %4
  br i1 %5, label %6, label %14

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %8 = load ptr, ptr %7, align 8, !tbaa !20
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %10 = load ptr, ptr %9, align 8, !tbaa !20
  %11 = tail call i32 @memcmp(ptr noundef %8, ptr noundef %10, i64 noundef %3)
  %12 = icmp eq i32 %11, 0
  %13 = zext i1 %12 to i64
  br label %14

14:                                               ; preds = %2, %6
  %15 = phi i64 [ %13, %6 ], [ 0, %2 ]
  ret i64 %15
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare dso_local i32 @memcmp(ptr noundef captures(none), ptr noundef captures(none), i64 noundef) local_unnamed_addr #15

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_string_noeol(ptr noundef readonly captures(none) %0) local_unnamed_addr #5 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !20
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.86, ptr noundef %3) #21
  ret void
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare dso_local i64 @strlen(ptr noundef captures(none)) local_unnamed_addr #15

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @buchar_variant_copyin(ptr noundef readonly captures(none) %0) local_unnamed_addr #16 {
  %2 = load i64, ptr %0, align 8, !tbaa !25
  %3 = icmp eq i64 %2, 3
  br i1 %3, label %4, label %bucle_arc_retain.exit

4:                                                ; preds = %1
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %6 = load i64, ptr %5, align 8, !tbaa !27
  %7 = icmp eq i64 %6, 0
  br i1 %7, label %bucle_arc_retain.exit, label %do_retain.i

do_retain.i:                                      ; preds = %4
  %8 = inttoptr i64 %6 to ptr
  %hdr.i = getelementptr i8, ptr %8, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 4
  %9 = add i64 %rc.i, 1
  store i64 %9, ptr %hdr.i, align 4
  br label %bucle_arc_retain.exit

bucle_arc_retain.exit:                            ; preds = %do_retain.i, %4, %1
  ret void
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local noundef ptr @bucle_arc_retain(ptr noundef returned captures(address_is_null, ret: address, provenance) %0) local_unnamed_addr #17 {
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

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @buchar_variant_retain(ptr noundef readonly captures(none) %0) local_unnamed_addr #16 {
  %2 = load i64, ptr %0, align 8, !tbaa !25
  %3 = icmp eq i64 %2, 3
  br i1 %3, label %4, label %bucle_arc_retain.exit

4:                                                ; preds = %1
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %6 = load i64, ptr %5, align 8, !tbaa !27
  %7 = icmp eq i64 %6, 0
  br i1 %7, label %bucle_arc_retain.exit, label %do_retain.i

do_retain.i:                                      ; preds = %4
  %8 = inttoptr i64 %6 to ptr
  %hdr.i = getelementptr i8, ptr %8, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 4
  %9 = add i64 %rc.i, 1
  store i64 %9, ptr %hdr.i, align 4
  br label %bucle_arc_retain.exit

bucle_arc_retain.exit:                            ; preds = %do_retain.i, %4, %1
  ret void
}

; Function Attrs: nounwind uwtable
define dso_local void @buchar_variant_destroy(ptr noundef readonly captures(none) %0) local_unnamed_addr #18 {
  %2 = load i64, ptr %0, align 8, !tbaa !25
  %3 = icmp eq i64 %2, 3
  br i1 %3, label %4, label %bucle_arc_release.exit

4:                                                ; preds = %1
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %6 = load i64, ptr %5, align 8, !tbaa !27
  %7 = inttoptr i64 %6 to ptr
  %8 = icmp eq i64 %6, 0
  br i1 %8, label %bucle_arc_release.exit, label %do_release.i

do_release.i:                                     ; preds = %4
  %hdr.i = getelementptr i8, ptr %7, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 4
  %rc1.i = add i64 %rc.i, -1
  store i64 %rc1.i, ptr %hdr.i, align 4
  %9 = icmp eq i64 %rc1.i, 0
  br i1 %9, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %do_release.i
  %tidp.i = getelementptr i8, ptr %7, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %10 = add i32 %tid.i, -1
  %11 = icmp ult i32 %10, 63
  br i1 %11, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %12 = icmp eq ptr %desc.i, null
  br i1 %12, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %13 = icmp eq ptr %dtor.i, null
  br i1 %13, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %7) #21
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @free(ptr %hdr.i)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %skip_dtor.i, %do_release.i, %4, %1
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local noundef nonnull ptr @buchar_variant_typename(ptr noundef readonly captures(none) %0) local_unnamed_addr #5 {
  %2 = load i64, ptr %0, align 8, !tbaa !25
  %3 = icmp ult i64 %2, 4
  br i1 %3, label %4, label %7

4:                                                ; preds = %1
  %5 = getelementptr inbounds nuw ptr, ptr @switch.table.variant_type_name, i64 %2
  %6 = load ptr, ptr %5, align 8
  br label %7

7:                                                ; preds = %1, %4
  %8 = phi ptr [ %6, %4 ], [ @.str.7.69, %1 ]
  %9 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %8)
  %10 = tail call ptr @buchar_string_from_literal(ptr noundef nonnull %8, i64 noundef %9) #21
  ret ptr %10
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_variant_print_noeol(ptr noundef readonly captures(none) %0) local_unnamed_addr #5 {
  %2 = load i64, ptr %0, align 8, !tbaa !25
  switch i64 %2, label %25 [
    i64 0, label %3
    i64 1, label %7
    i64 2, label %11
    i64 3, label %18
  ]

3:                                                ; preds = %1
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %5 = load i64, ptr %4, align 8, !tbaa !27
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.87, i64 noundef %5) #21
  br label %26

7:                                                ; preds = %1
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %9 = load double, ptr %8, align 1
  %10 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.93, double noundef %9) #21
  br label %26

11:                                               ; preds = %1
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %13 = load double, ptr %12, align 1
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %15 = load double, ptr %14, align 1
  %16 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.93, double noundef %13) #21
  %17 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.94, double noundef %15) #21
  %putchar.i = tail call i32 @putchar(i32 105)
  br label %26

18:                                               ; preds = %1
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %20 = load i64, ptr %19, align 8, !tbaa !27
  %21 = inttoptr i64 %20 to ptr
  %22 = getelementptr inbounds nuw i8, ptr %21, i64 16
  %23 = load ptr, ptr %22, align 8, !tbaa !20
  %24 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.86, ptr noundef %23) #21
  br label %26

25:                                               ; preds = %1
  tail call fastcc void @buchar_variant_type_error(i64 noundef %2)
  unreachable

26:                                               ; preds = %18, %11, %7, %3
  ret void
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define internal fastcc void @buchar_variant_type_error(i64 noundef %0) unnamed_addr #19 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.86, ptr noundef nonnull @.str.62) #21
  %3 = icmp ult i64 %0, 4
  br i1 %3, label %4, label %variant_type_name.exit

4:                                                ; preds = %1
  %5 = getelementptr inbounds nuw ptr, ptr @switch.table.variant_type_name, i64 %0
  %6 = load ptr, ptr %5, align 8
  br label %variant_type_name.exit

variant_type_name.exit:                           ; preds = %1, %4
  %7 = phi ptr [ %6, %4 ], [ @.str.7.69, %1 ]
  %8 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.86, ptr noundef nonnull %7) #21
  %9 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.86, ptr noundef nonnull @.str.1.63) #21
  %10 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.86, ptr noundef nonnull @.str.7.69) #21
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.98)
  tail call void @exit(i32 noundef 1) #23
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #19 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.86, ptr noundef nonnull @.str.81) #21
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.86, ptr noundef %0) #21
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.98)
  tail call void @exit(i32 noundef 1) #23
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #19 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.86, ptr noundef nonnull @.str.2.83) #21
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.86, ptr noundef %0) #21
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.86, ptr noundef nonnull @.str.3.84) #21
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.87, i64 noundef %1) #21
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.99)
  tail call void @exit(i32 noundef 1) #23
  unreachable
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_complex_noeol(double noundef %0, double noundef %1) local_unnamed_addr #5 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.93, double noundef %0) #21
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.94, double noundef %1) #21
  %putchar = tail call i32 @putchar(i32 105)
  ret void
}

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #20

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #20

attributes #0 = { uwtable }
attributes #1 = { nounwind uwtable }
attributes #2 = { nofree nounwind uwtable }
attributes #3 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #4 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #5 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #6 = { nofree noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #7 = { mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #8 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #9 = { nofree nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #10 = { mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem0: none, target_mem1: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #11 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #12 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #13 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #14 = { mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #15 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: read) "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #16 = { mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #17 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #18 = { nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #19 = { cold nofree noreturn nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #20 = { nofree nounwind }
attributes #21 = { nounwind }
attributes #22 = { allocsize(0) }
attributes #23 = { cold noreturn nounwind }

!llvm.dbg.cu = !{!0, !2, !4, !6, !8}
!llvm.ident = !{!10}
!llvm.errno.tbaa = !{!11}
!llvm.module.flags = !{!15, !16, !17, !18, !19}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "languages/buchar/runtime\\buchar_rt.c", directory: ".")
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "languages/buchar/runtime\\buchar_string_rt.c", directory: ".")
!4 = distinct !DICompileUnit(language: DW_LANG_C11, file: !5, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!5 = !DIFile(filename: "languages/buchar/runtime\\buchar_variant_rt.c", directory: ".")
!6 = distinct !DICompileUnit(language: DW_LANG_C11, file: !7, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!7 = !DIFile(filename: "src/compiler/backend/runtime/fragments\\bucle_oom_rt.c", directory: ".")
!8 = distinct !DICompileUnit(language: DW_LANG_C11, file: !9, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!9 = !DIFile(filename: "languages/buchar/runtime\\buchar_complex_rt.c", directory: ".")
!10 = !{!"clang version 22.1.8"}
!11 = !{!12, !12, i64 0}
!12 = !{!"int", !13, i64 0}
!13 = !{!"omnipotent char", !14, i64 0}
!14 = !{!"Simple C/C++ TBAA"}
!15 = !{i32 2, !"Debug Info Version", i32 3}
!16 = !{i32 1, !"wchar_size", i32 2}
!17 = !{i32 8, !"PIC Level", i32 2}
!18 = !{i32 7, !"uwtable", i32 2}
!19 = !{i32 1, !"MaxTLSAlign", i32 65536}
!20 = !{!21, !23, i64 16}
!21 = !{!"BucleString", !22, i64 0, !22, i64 8, !23, i64 16}
!22 = !{!"long long", !13, i64 0}
!23 = !{!"p1 omnipotent char", !24, i64 0}
!24 = !{!"any pointer", !13, i64 0}
!25 = !{!26, !22, i64 0}
!26 = !{!"BucharVariant", !22, i64 0, !13, i64 8}
!27 = !{!22, !22, i64 0}
!28 = !{!21, !22, i64 8}
!29 = !{!13, !13, i64 0}
!30 = !{!21, !22, i64 0}
