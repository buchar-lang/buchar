; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

%BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@.str.lit.16 = private unnamed_addr constant [12 x i8] c"and1: false\00", align 1
@.str.lit.24 = private unnamed_addr constant [11 x i8] c"and2: true\00", align 1
@.str.lit.38 = private unnamed_addr constant [11 x i8] c"or1: false\00", align 1
@.str.lit.46 = private unnamed_addr constant [10 x i8] c"or2: true\00", align 1
@.str.lit.64 = private unnamed_addr constant [17 x i8] c"chain-and: false\00", align 1
@.str.lit.76 = private unnamed_addr constant [15 x i8] c"chain-or: true\00", align 1
@.str.lit.98 = private unnamed_addr constant [13 x i8] c"mixed: false\00", align 1
@.fmt.i64 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@.fmt.cstr = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@kPascalStringTypeId = internal unnamed_addr global i32 0
@.str.pascal_typename = private unnamed_addr constant [7 x i8] c"string\00", align 1
@kPascalStringDesc = internal constant %BucleArcTypeDesc { ptr @.str.pascal_typename, i64 24, ptr @pascal_string_arc_destructor, ptr null, ptr null, ptr null }
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat

; Function Attrs: nofree nounwind
define noundef i32 @main() local_unnamed_addr #0 {
entry:
  %tid.i = load i32, ptr @kPascalStringTypeId, align 4
  %.not.i = icmp eq i32 %tid.i, 0
  br i1 %.not.i, label %pascal_strings_init.exit, label %if.then7

pascal_strings_init.exit:                         ; preds = %entry
  %count.i.i = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i = sext i32 %count.i.i to i64
  %slot.i.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i
  store ptr @kPascalStringDesc, ptr %slot.i.i, align 8
  %0 = add i32 %count.i.i, 1
  store i32 %0, ptr @bucle_arc_count, align 4
  store i32 %count.i.i, ptr @kPascalStringTypeId, align 4
  %.not.i.i.i = icmp eq i32 %count.i.i, 0
  br i1 %.not.i.i.i, label %do_reg.i.i.i, label %if.then7

do_reg.i.i.i:                                     ; preds = %pascal_strings_init.exit
  %idx.i.i.i.i = zext nneg i32 %0 to i64
  %slot.i.i.i.i = getelementptr inbounds nuw [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i.i.i
  store ptr @kPascalStringDesc, ptr %slot.i.i.i.i, align 8
  store i32 2, ptr @bucle_arc_count, align 4
  store i32 %0, ptr @kPascalStringTypeId, align 4
  br label %if.then7

if.then7:                                         ; preds = %pascal_strings_init.exit, %entry, %do_reg.i.i.i
  %data.i.i = tail call dereferenceable_or_null(12) ptr @malloc(i64 12)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(11) %data.i.i, ptr noundef nonnull align 1 dereferenceable(11) @.str.lit.16, i64 11, i1 false)
  %term.i = getelementptr i8, ptr %data.i.i, i64 11
  store i8 0, ptr %term.i, align 1
  %1 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.cstr, ptr nonnull %data.i.i)
  %putchar.i = tail call i32 @putchar(i32 10)
  %tid.i.i.i20 = load i32, ptr @kPascalStringTypeId, align 4
  %.not.i.i.i21 = icmp eq i32 %tid.i.i.i20, 0
  br i1 %.not.i.i.i21, label %do_reg.i.i.i35, label %if.else14

do_reg.i.i.i35:                                   ; preds = %if.then7
  %count.i.i.i.i36 = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i.i.i37 = sext i32 %count.i.i.i.i36 to i64
  %slot.i.i.i.i38 = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i.i.i37
  store ptr @kPascalStringDesc, ptr %slot.i.i.i.i38, align 8
  %2 = add i32 %count.i.i.i.i36, 1
  store i32 %2, ptr @bucle_arc_count, align 4
  store i32 %count.i.i.i.i36, ptr @kPascalStringTypeId, align 4
  br label %if.else14

if.else14:                                        ; preds = %if.then7, %do_reg.i.i.i35
  %data.i.i33 = tail call dereferenceable_or_null(11) ptr @malloc(i64 11)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(10) %data.i.i33, ptr noundef nonnull align 1 dereferenceable(10) @.str.lit.24, i64 10, i1 false)
  %term.i34 = getelementptr i8, ptr %data.i.i33, i64 10
  store i8 0, ptr %term.i34, align 1
  %3 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.cstr, ptr nonnull %data.i.i33)
  %putchar.i41 = tail call i32 @putchar(i32 10)
  %tid.i.i.i86 = load i32, ptr @kPascalStringTypeId, align 4
  %.not.i.i.i87 = icmp eq i32 %tid.i.i.i86, 0
  br i1 %.not.i.i.i87, label %do_reg.i.i.i101, label %if.then17

do_reg.i.i.i101:                                  ; preds = %if.else14
  %count.i.i.i.i102 = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i.i.i103 = sext i32 %count.i.i.i.i102 to i64
  %slot.i.i.i.i104 = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i.i.i103
  store ptr @kPascalStringDesc, ptr %slot.i.i.i.i104, align 8
  %4 = add i32 %count.i.i.i.i102, 1
  store i32 %4, ptr @bucle_arc_count, align 4
  store i32 %count.i.i.i.i102, ptr @kPascalStringTypeId, align 4
  br label %if.then17

if.then17:                                        ; preds = %if.else14, %do_reg.i.i.i101
  %data.i.i99 = tail call dereferenceable_or_null(11) ptr @malloc(i64 11)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(10) %data.i.i99, ptr noundef nonnull align 1 dereferenceable(10) @.str.lit.38, i64 10, i1 false)
  %term.i100 = getelementptr i8, ptr %data.i.i99, i64 10
  store i8 0, ptr %term.i100, align 1
  %5 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.cstr, ptr nonnull %data.i.i99)
  %putchar.i107 = tail call i32 @putchar(i32 10)
  %tid.i.i.i108 = load i32, ptr @kPascalStringTypeId, align 4
  %.not.i.i.i109 = icmp eq i32 %tid.i.i.i108, 0
  br i1 %.not.i.i.i109, label %do_reg.i.i.i123, label %if.merge18

do_reg.i.i.i123:                                  ; preds = %if.then17
  %count.i.i.i.i124 = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i.i.i125 = sext i32 %count.i.i.i.i124 to i64
  %slot.i.i.i.i126 = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i.i.i125
  store ptr @kPascalStringDesc, ptr %slot.i.i.i.i126, align 8
  %6 = add i32 %count.i.i.i.i124, 1
  store i32 %6, ptr @bucle_arc_count, align 4
  store i32 %count.i.i.i.i124, ptr @kPascalStringTypeId, align 4
  br label %if.merge18

if.merge18:                                       ; preds = %if.then17, %do_reg.i.i.i123
  %data.i.i121 = tail call dereferenceable_or_null(10) ptr @malloc(i64 10)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(9) %data.i.i121, ptr noundef nonnull align 1 dereferenceable(9) @.str.lit.46, i64 9, i1 false)
  %term.i122 = getelementptr i8, ptr %data.i.i121, i64 9
  store i8 0, ptr %term.i122, align 1
  %7 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.cstr, ptr nonnull %data.i.i121)
  %putchar.i129 = tail call i32 @putchar(i32 10)
  %tid.i.i.i130 = load i32, ptr @kPascalStringTypeId, align 4
  %.not.i.i.i131 = icmp eq i32 %tid.i.i.i130, 0
  br i1 %.not.i.i.i131, label %do_reg.i.i.i145, label %pascal_string_from_literal.exit149

do_reg.i.i.i145:                                  ; preds = %if.merge18
  %count.i.i.i.i146 = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i.i.i147 = sext i32 %count.i.i.i.i146 to i64
  %slot.i.i.i.i148 = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i.i.i147
  store ptr @kPascalStringDesc, ptr %slot.i.i.i.i148, align 8
  %8 = add i32 %count.i.i.i.i146, 1
  store i32 %8, ptr @bucle_arc_count, align 4
  store i32 %count.i.i.i.i146, ptr @kPascalStringTypeId, align 4
  br label %pascal_string_from_literal.exit149

pascal_string_from_literal.exit149:               ; preds = %if.merge18, %do_reg.i.i.i145
  %data.i.i143 = tail call dereferenceable_or_null(17) ptr @malloc(i64 17)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %data.i.i143, ptr noundef nonnull align 1 dereferenceable(16) @.str.lit.64, i64 16, i1 false)
  %term.i144 = getelementptr i8, ptr %data.i.i143, i64 16
  store i8 0, ptr %term.i144, align 1
  %9 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.cstr, ptr nonnull %data.i.i143)
  %putchar.i151 = tail call i32 @putchar(i32 10)
  %tid.i.i.i152 = load i32, ptr @kPascalStringTypeId, align 4
  %.not.i.i.i153 = icmp eq i32 %tid.i.i.i152, 0
  br i1 %.not.i.i.i153, label %do_reg.i.i.i167, label %if.else42

do_reg.i.i.i167:                                  ; preds = %pascal_string_from_literal.exit149
  %count.i.i.i.i168 = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i.i.i169 = sext i32 %count.i.i.i.i168 to i64
  %slot.i.i.i.i170 = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i.i.i169
  store ptr @kPascalStringDesc, ptr %slot.i.i.i.i170, align 8
  %10 = add i32 %count.i.i.i.i168, 1
  store i32 %10, ptr @bucle_arc_count, align 4
  store i32 %count.i.i.i.i168, ptr @kPascalStringTypeId, align 4
  br label %if.else42

if.merge41:                                       ; preds = %if.else42, %do_reg.i.i.i235
  %data.i.i233 = tail call dereferenceable_or_null(13) ptr @malloc(i64 13)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(12) %data.i.i233, ptr noundef nonnull align 1 dereferenceable(12) @.str.lit.98, i64 12, i1 false)
  %term.i234 = getelementptr i8, ptr %data.i.i233, i64 12
  store i8 0, ptr %term.i234, align 1
  %11 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.cstr, ptr nonnull %data.i.i233)
  %putchar.i241 = tail call i32 @putchar(i32 10)
  %12 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 2)
  %putchar.i218 = tail call i32 @putchar(i32 10)
  %13 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 7)
  %putchar.i219 = tail call i32 @putchar(i32 10)
  ret i32 0

if.else42:                                        ; preds = %pascal_string_from_literal.exit149, %do_reg.i.i.i167
  %data.i.i165 = tail call dereferenceable_or_null(15) ptr @malloc(i64 15)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(14) %data.i.i165, ptr noundef nonnull align 1 dereferenceable(14) @.str.lit.76, i64 14, i1 false)
  %term.i166 = getelementptr i8, ptr %data.i.i165, i64 14
  store i8 0, ptr %term.i166, align 1
  %14 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.cstr, ptr nonnull %data.i.i165)
  %putchar.i173 = tail call i32 @putchar(i32 10)
  %tid.i.i.i220 = load i32, ptr @kPascalStringTypeId, align 4
  %.not.i.i.i221 = icmp eq i32 %tid.i.i.i220, 0
  br i1 %.not.i.i.i221, label %do_reg.i.i.i235, label %if.merge41

do_reg.i.i.i235:                                  ; preds = %if.else42
  %count.i.i.i.i236 = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i.i.i237 = sext i32 %count.i.i.i.i236 to i64
  %slot.i.i.i.i238 = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i.i.i237
  store ptr @kPascalStringDesc, ptr %slot.i.i.i.i238, align 8
  %15 = add i32 %count.i.i.i.i236, 1
  store i32 %15, ptr @bucle_arc_count, align 4
  store i32 %count.i.i.i.i236, ptr @kPascalStringTypeId, align 4
  br label %if.merge41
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

; Function Attrs: nofree nounwind
define void @write_cstr(ptr readonly captures(none) %0) local_unnamed_addr #0 {
entry:
  %1 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %data = load ptr, ptr %1, align 8
  %2 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.cstr, ptr %data)
  ret void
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

; Function Attrs: nofree nounwind
declare noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #0

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite, errnomem: write)
declare noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem: none)
define noalias noundef ptr @bucle_arc_alloc(i32 %0) local_unnamed_addr #4 {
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
define void @pascal_string_arc_destructor(ptr readonly captures(none) %0) #5 {
entry:
  %1 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %data = load ptr, ptr %1, align 8
  tail call void @free(ptr %data)
  ret void
}

; Function Attrs: mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite)
declare void @free(ptr allocptr noundef captures(none)) local_unnamed_addr #6

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #7

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #0

attributes #0 = { nofree nounwind }
attributes #1 = { mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem: none) }
attributes #2 = { mustprogress nofree nounwind willreturn memory(readwrite, target_mem: none) }
attributes #3 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite, errnomem: write) "alloc-family"="malloc" }
attributes #4 = { mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem: none) }
attributes #5 = { mustprogress nounwind willreturn memory(readwrite, target_mem: none) }
attributes #6 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" }
attributes #7 = { nocallback nofree nounwind willreturn memory(argmem: readwrite) }
