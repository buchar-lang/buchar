; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

%struct.BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }

$"??_C@_06ICGJLFIM@string?$AA@" = comdat any

$"??_C@_02DKCKIIND@?$CFs?$AA@" = comdat any

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@.str.lit.16 = private unnamed_addr constant [12 x i8] c"and1: false\00", align 1
@.str.lit.24 = private unnamed_addr constant [11 x i8] c"and2: true\00", align 1
@.str.lit.38 = private unnamed_addr constant [11 x i8] c"or1: false\00", align 1
@.str.lit.46 = private unnamed_addr constant [10 x i8] c"or2: true\00", align 1
@.str.lit.64 = private unnamed_addr constant [17 x i8] c"chain-and: false\00", align 1
@.str.lit.76 = private unnamed_addr constant [15 x i8] c"chain-or: true\00", align 1
@.str.lit.98 = private unnamed_addr constant [13 x i8] c"mixed: false\00", align 1
@kPascalStringTypeId = internal unnamed_addr global i32 0, align 4
@kPascalStringDesc = internal constant %struct.BucleArcTypeDesc { ptr @"??_C@_06ICGJLFIM@string?$AA@", i64 24, ptr @pascal_string_arc_destructor, ptr null, ptr null, ptr null }, align 8
@"??_C@_06ICGJLFIM@string?$AA@" = internal unnamed_addr constant [7 x i8] c"string\00", comdat, align 1
@"??_C@_02DKCKIIND@?$CFs?$AA@" = internal unnamed_addr constant [3 x i8] c"%s\00", comdat, align 1
@.fmt.i64 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat

; Function Attrs: nofree nounwind
define noundef i32 @main() local_unnamed_addr #0 {
entry:
  %0 = load i32, ptr @kPascalStringTypeId, align 4
  %1 = icmp eq i32 %0, 0
  br i1 %1, label %pascal_strings_init.exit, label %if.then7

pascal_strings_init.exit:                         ; preds = %entry
  %count.i.i = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i = sext i32 %count.i.i to i64
  %slot.i.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i
  store ptr @kPascalStringDesc, ptr %slot.i.i, align 8
  %2 = add i32 %count.i.i, 1
  store i32 %2, ptr @bucle_arc_count, align 4
  store i32 %count.i.i, ptr @kPascalStringTypeId, align 4
  %3 = icmp eq i32 %count.i.i, 0
  br i1 %3, label %4, label %if.then7

4:                                                ; preds = %pascal_strings_init.exit
  %idx.i.i21 = zext nneg i32 %2 to i64
  %slot.i.i22 = getelementptr inbounds nuw [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i21
  store ptr @kPascalStringDesc, ptr %slot.i.i22, align 8
  store i32 2, ptr @bucle_arc_count, align 4
  store i32 %2, ptr @kPascalStringTypeId, align 4
  br label %if.then7

if.then7:                                         ; preds = %pascal_strings_init.exit, %entry, %4
  %5 = tail call dereferenceable_or_null(12) ptr @malloc(i64 noundef 12) #13
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(11) %5, ptr noundef nonnull align 1 dereferenceable(11) @.str.lit.16, i64 11, i1 false)
  %6 = getelementptr inbounds nuw i8, ptr %5, i64 11
  store i8 0, ptr %6, align 1
  %7 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_02DKCKIIND@?$CFs?$AA@", ptr noundef nonnull %5) #14
  %putchar.i = tail call i32 @putchar(i32 10)
  %8 = load i32, ptr @kPascalStringTypeId, align 4
  %9 = icmp eq i32 %8, 0
  br i1 %9, label %10, label %if.else14

10:                                               ; preds = %if.then7
  %count.i.i33 = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i34 = sext i32 %count.i.i33 to i64
  %slot.i.i35 = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i34
  store ptr @kPascalStringDesc, ptr %slot.i.i35, align 8
  %11 = add i32 %count.i.i33, 1
  store i32 %11, ptr @bucle_arc_count, align 4
  store i32 %count.i.i33, ptr @kPascalStringTypeId, align 4
  br label %if.else14

if.else14:                                        ; preds = %if.then7, %10
  %12 = tail call dereferenceable_or_null(11) ptr @malloc(i64 noundef 11) #13
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(10) %12, ptr noundef nonnull align 1 dereferenceable(10) @.str.lit.24, i64 10, i1 false)
  %13 = getelementptr inbounds nuw i8, ptr %12, i64 10
  store i8 0, ptr %13, align 1
  %14 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_02DKCKIIND@?$CFs?$AA@", ptr noundef nonnull %12) #14
  %putchar.i37 = tail call i32 @putchar(i32 10)
  %15 = load i32, ptr @kPascalStringTypeId, align 4
  %16 = icmp eq i32 %15, 0
  br i1 %16, label %17, label %if.then17

17:                                               ; preds = %if.else14
  %count.i.i78 = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i79 = sext i32 %count.i.i78 to i64
  %slot.i.i80 = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i79
  store ptr @kPascalStringDesc, ptr %slot.i.i80, align 8
  %18 = add i32 %count.i.i78, 1
  store i32 %18, ptr @bucle_arc_count, align 4
  store i32 %count.i.i78, ptr @kPascalStringTypeId, align 4
  br label %if.then17

if.then17:                                        ; preds = %if.else14, %17
  %19 = tail call dereferenceable_or_null(11) ptr @malloc(i64 noundef 11) #13
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(10) %19, ptr noundef nonnull align 1 dereferenceable(10) @.str.lit.38, i64 10, i1 false)
  %20 = getelementptr inbounds nuw i8, ptr %19, i64 10
  store i8 0, ptr %20, align 1
  %21 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_02DKCKIIND@?$CFs?$AA@", ptr noundef nonnull %19) #14
  %putchar.i82 = tail call i32 @putchar(i32 10)
  %22 = load i32, ptr @kPascalStringTypeId, align 4
  %23 = icmp eq i32 %22, 0
  br i1 %23, label %24, label %if.merge18

24:                                               ; preds = %if.then17
  %count.i.i93 = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i94 = sext i32 %count.i.i93 to i64
  %slot.i.i95 = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i94
  store ptr @kPascalStringDesc, ptr %slot.i.i95, align 8
  %25 = add i32 %count.i.i93, 1
  store i32 %25, ptr @bucle_arc_count, align 4
  store i32 %count.i.i93, ptr @kPascalStringTypeId, align 4
  br label %if.merge18

if.merge18:                                       ; preds = %if.then17, %24
  %26 = tail call dereferenceable_or_null(10) ptr @malloc(i64 noundef 10) #13
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(9) %26, ptr noundef nonnull align 1 dereferenceable(9) @.str.lit.46, i64 9, i1 false)
  %27 = getelementptr inbounds nuw i8, ptr %26, i64 9
  store i8 0, ptr %27, align 1
  %28 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_02DKCKIIND@?$CFs?$AA@", ptr noundef nonnull %26) #14
  %putchar.i97 = tail call i32 @putchar(i32 10)
  %29 = load i32, ptr @kPascalStringTypeId, align 4
  %30 = icmp eq i32 %29, 0
  br i1 %30, label %31, label %pascal_string_from_literal.exit111

31:                                               ; preds = %if.merge18
  %count.i.i108 = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i109 = sext i32 %count.i.i108 to i64
  %slot.i.i110 = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i109
  store ptr @kPascalStringDesc, ptr %slot.i.i110, align 8
  %32 = add i32 %count.i.i108, 1
  store i32 %32, ptr @bucle_arc_count, align 4
  store i32 %count.i.i108, ptr @kPascalStringTypeId, align 4
  br label %pascal_string_from_literal.exit111

pascal_string_from_literal.exit111:               ; preds = %if.merge18, %31
  %33 = tail call dereferenceable_or_null(17) ptr @malloc(i64 noundef 17) #13
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %33, ptr noundef nonnull align 1 dereferenceable(16) @.str.lit.64, i64 16, i1 false)
  %34 = getelementptr inbounds nuw i8, ptr %33, i64 16
  store i8 0, ptr %34, align 1
  %35 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_02DKCKIIND@?$CFs?$AA@", ptr noundef nonnull %33) #14
  %putchar.i112 = tail call i32 @putchar(i32 10)
  %36 = load i32, ptr @kPascalStringTypeId, align 4
  %37 = icmp eq i32 %36, 0
  br i1 %37, label %38, label %if.else42

38:                                               ; preds = %pascal_string_from_literal.exit111
  %count.i.i123 = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i124 = sext i32 %count.i.i123 to i64
  %slot.i.i125 = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i124
  store ptr @kPascalStringDesc, ptr %slot.i.i125, align 8
  %39 = add i32 %count.i.i123, 1
  store i32 %39, ptr @bucle_arc_count, align 4
  store i32 %count.i.i123, ptr @kPascalStringTypeId, align 4
  br label %if.else42

if.merge41:                                       ; preds = %if.else42, %50
  %40 = tail call dereferenceable_or_null(13) ptr @malloc(i64 noundef 13) #13
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(12) %40, ptr noundef nonnull align 1 dereferenceable(12) @.str.lit.98, i64 12, i1 false)
  %41 = getelementptr inbounds nuw i8, ptr %40, i64 12
  store i8 0, ptr %41, align 1
  %42 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_02DKCKIIND@?$CFs?$AA@", ptr noundef nonnull %40) #14
  %putchar.i174 = tail call i32 @putchar(i32 10)
  %43 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 2)
  %putchar.i158 = tail call i32 @putchar(i32 10)
  %44 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 7)
  %putchar.i159 = tail call i32 @putchar(i32 10)
  ret i32 0

if.else42:                                        ; preds = %pascal_string_from_literal.exit111, %38
  %45 = tail call dereferenceable_or_null(15) ptr @malloc(i64 noundef 15) #13
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(14) %45, ptr noundef nonnull align 1 dereferenceable(14) @.str.lit.76, i64 14, i1 false)
  %46 = getelementptr inbounds nuw i8, ptr %45, i64 14
  store i8 0, ptr %46, align 1
  %47 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_02DKCKIIND@?$CFs?$AA@", ptr noundef nonnull %45) #14
  %putchar.i127 = tail call i32 @putchar(i32 10)
  %48 = load i32, ptr @kPascalStringTypeId, align 4
  %49 = icmp eq i32 %48, 0
  br i1 %49, label %50, label %if.merge41

50:                                               ; preds = %if.else42
  %count.i.i170 = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i171 = sext i32 %count.i.i170 to i64
  %slot.i.i172 = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i171
  store ptr @kPascalStringDesc, ptr %slot.i.i172, align 8
  %51 = add i32 %count.i.i170, 1
  store i32 %51, ptr @bucle_arc_count, align 4
  store i32 %count.i.i170, ptr @kPascalStringTypeId, align 4
  br label %if.merge41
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
  %13 = tail call ptr @malloc(i64 noundef %12) #13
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

define dso_local void @bucle_arc_release(ptr noundef %0) local_unnamed_addr #9 {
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

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define dso_local noundef ptr @bucle_arc_retain(ptr noundef returned captures(address_is_null, ret: address, provenance) %0) local_unnamed_addr #10 {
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

; Function Attrs: nofree nounwind uwtable
define dso_local void @write_cstr(ptr noundef readonly captures(none) %0) local_unnamed_addr #11 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_02DKCKIIND@?$CFs?$AA@", ptr noundef %3) #14
  ret void
}

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #12

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #0

attributes #0 = { nofree nounwind }
attributes #1 = { mustprogress nounwind willreturn memory(readwrite, target_mem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #2 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #3 = { mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #4 = { mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem: none) "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #5 = { mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem: none) "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #6 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite, errnomem: write) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #7 = { mustprogress nofree nounwind willreturn memory(readwrite, target_mem: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #8 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #9 = { "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #10 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #11 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #12 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #13 = { allocsize(0) }
attributes #14 = { nounwind }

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
