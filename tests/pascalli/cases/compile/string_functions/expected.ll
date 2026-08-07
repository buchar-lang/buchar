; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

%BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@.str.lit.12 = private unnamed_addr constant [6 x i8] c"Hello\00", align 1
@.str.lit.15 = private unnamed_addr constant [8 x i8] c", world\00", align 1
@.str.lit.40 = private unnamed_addr constant [6 x i8] c"world\00", align 1
@.str.lit.48 = private unnamed_addr constant [4 x i8] c"xyz\00", align 1
@.str.lit.51 = private unnamed_addr constant [13 x i8] c"Hello, world\00", align 1
@.fmt.i64 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@.fmt.cstr = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@kPascalStringTypeId = internal unnamed_addr global i32 0
@.str.pascal_typename = private unnamed_addr constant [7 x i8] c"string\00", align 1
@kPascalStringDesc = internal constant %BucleArcTypeDesc { ptr @.str.pascal_typename, i64 24, ptr @pascal_string_arc_destructor, ptr null, ptr null, ptr null }
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat

define noundef i32 @main() local_unnamed_addr {
entry:
  %tid.i = load i32, ptr @kPascalStringTypeId, align 4
  %.not.i = icmp eq i32 %tid.i, 0
  br i1 %.not.i, label %pascal_strings_init.exit, label %entry.entry.pascal_strings_init.exit_crit_edge.i.i_crit_edge

entry.entry.pascal_strings_init.exit_crit_edge.i.i_crit_edge: ; preds = %entry
  %idx.i.phi.trans.insert.i.i.phi.trans.insert = sext i32 %tid.i to i64
  %slot.i.phi.trans.insert.i.i.phi.trans.insert = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.phi.trans.insert.i.i.phi.trans.insert
  %desc.i.pre.i.i.pre = load ptr, ptr %slot.i.phi.trans.insert.i.i.phi.trans.insert, align 8
  br label %bucle_arc_retain.exit

pascal_strings_init.exit:                         ; preds = %entry
  %count.i.i = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i = sext i32 %count.i.i to i64
  %slot.i.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i
  store ptr @kPascalStringDesc, ptr %slot.i.i, align 8
  %0 = add i32 %count.i.i, 1
  store i32 %0, ptr @bucle_arc_count, align 4
  store i32 %count.i.i, ptr @kPascalStringTypeId, align 4
  %.not.i.i.i = icmp eq i32 %count.i.i, 0
  br i1 %.not.i.i.i, label %do_reg.i.i.i, label %bucle_arc_retain.exit

do_reg.i.i.i:                                     ; preds = %pascal_strings_init.exit
  %idx.i.i.i.i = zext nneg i32 %0 to i64
  %slot.i.i.i.i = getelementptr inbounds nuw [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i.i.i
  store ptr @kPascalStringDesc, ptr %slot.i.i.i.i, align 8
  store i32 2, ptr @bucle_arc_count, align 4
  store i32 %0, ptr @kPascalStringTypeId, align 4
  br label %bucle_arc_retain.exit

bucle_arc_retain.exit:                            ; preds = %pascal_strings_init.exit, %entry.entry.pascal_strings_init.exit_crit_edge.i.i_crit_edge, %do_reg.i.i.i
  %desc.i.i.i = phi ptr [ @kPascalStringDesc, %do_reg.i.i.i ], [ @kPascalStringDesc, %pascal_strings_init.exit ], [ %desc.i.pre.i.i.pre, %entry.entry.pascal_strings_init.exit_crit_edge.i.i_crit_edge ]
  %tid.i.i = phi i32 [ 1, %do_reg.i.i.i ], [ %count.i.i, %pascal_strings_init.exit ], [ %tid.i, %entry.entry.pascal_strings_init.exit_crit_edge.i.i_crit_edge ]
  %szp.i.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i.i, i64 8
  %psize.i.i.i = load i64, ptr %szp.i.i.i, align 4
  %total.i.i.i = add i64 %psize.i.i.i, 16
  %hdr.i.i.i = tail call ptr @malloc(i64 %total.i.i.i)
  %1 = getelementptr i8, ptr %hdr.i.i.i, i64 8
  store i32 %tid.i.i, ptr %1, align 4
  %2 = getelementptr inbounds nuw i8, ptr %hdr.i.i.i, i64 12
  store i32 0, ptr %2, align 4
  %payload.i.i.i = getelementptr i8, ptr %hdr.i.i.i, i64 16
  %3 = getelementptr i8, ptr %hdr.i.i.i, i64 24
  store i64 5, ptr %3, align 4
  %data.i.i = tail call dereferenceable_or_null(6) ptr @malloc(i64 6)
  %4 = getelementptr i8, ptr %hdr.i.i.i, i64 32
  store ptr %data.i.i, ptr %4, align 8
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(5) %data.i.i, ptr noundef nonnull align 1 dereferenceable(5) @.str.lit.12, i64 5, i1 false)
  %term.i = getelementptr i8, ptr %data.i.i, i64 5
  store i8 0, ptr %term.i, align 1
  store i64 5, ptr %payload.i.i.i, align 8
  store i64 2, ptr %hdr.i.i.i, align 8
  %5 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 5)
  %putchar.i = tail call i32 @putchar(i32 10)
  %tid.i.i.i11 = load i32, ptr @kPascalStringTypeId, align 4
  %.not.i.i.i12 = icmp eq i32 %tid.i.i.i11, 0
  br i1 %.not.i.i.i12, label %do_reg.i.i.i26, label %pascal_string_from_literal.exit30

do_reg.i.i.i26:                                   ; preds = %bucle_arc_retain.exit
  %count.i.i.i.i27 = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i.i.i28 = sext i32 %count.i.i.i.i27 to i64
  %slot.i.i.i.i29 = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i.i.i28
  store ptr @kPascalStringDesc, ptr %slot.i.i.i.i29, align 8
  %6 = add i32 %count.i.i.i.i27, 1
  store i32 %6, ptr @bucle_arc_count, align 4
  store i32 %count.i.i.i.i27, ptr @kPascalStringTypeId, align 4
  br label %pascal_string_from_literal.exit30

pascal_string_from_literal.exit30:                ; preds = %bucle_arc_retain.exit, %do_reg.i.i.i26
  %data.i.i24 = tail call dereferenceable_or_null(6) ptr @malloc(i64 6)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(5) %data.i.i24, ptr noundef nonnull align 1 dereferenceable(5) @.str.lit.12, i64 5, i1 false)
  %tid.i.i.i31 = load i32, ptr @kPascalStringTypeId, align 4
  %.not.i.i.i32 = icmp eq i32 %tid.i.i.i31, 0
  br i1 %.not.i.i.i32, label %do_reg.i.i.i46, label %pascal_string_from_literal.exit50

do_reg.i.i.i46:                                   ; preds = %pascal_string_from_literal.exit30
  %count.i.i.i.i47 = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i.i.i48 = sext i32 %count.i.i.i.i47 to i64
  %slot.i.i.i.i49 = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i.i.i48
  store ptr @kPascalStringDesc, ptr %slot.i.i.i.i49, align 8
  %7 = add i32 %count.i.i.i.i47, 1
  store i32 %7, ptr @bucle_arc_count, align 4
  store i32 %count.i.i.i.i47, ptr @kPascalStringTypeId, align 4
  br label %pascal_string_from_literal.exit50

pascal_string_from_literal.exit50:                ; preds = %pascal_string_from_literal.exit30, %do_reg.i.i.i46
  %data.i.i44 = tail call dereferenceable_or_null(8) ptr @malloc(i64 8)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(7) %data.i.i44, ptr noundef nonnull align 1 dereferenceable(7) @.str.lit.15, i64 7, i1 false)
  %tid.i.i.i51 = load i32, ptr @kPascalStringTypeId, align 4
  %.not.i.i.i52 = icmp eq i32 %tid.i.i.i51, 0
  br i1 %.not.i.i.i52, label %do_reg.i.i.i66, label %do_release.i

do_reg.i.i.i66:                                   ; preds = %pascal_string_from_literal.exit50
  %count.i.i.i.i67 = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i.i.i68 = sext i32 %count.i.i.i.i67 to i64
  %slot.i.i.i.i69 = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i.i.i68
  store ptr @kPascalStringDesc, ptr %slot.i.i.i.i69, align 8
  %8 = add i32 %count.i.i.i.i67, 1
  store i32 %8, ptr @bucle_arc_count, align 4
  store i32 %count.i.i.i.i67, ptr @kPascalStringTypeId, align 4
  br label %do_release.i

do_release.i:                                     ; preds = %pascal_string_from_literal.exit50, %do_reg.i.i.i66
  %data.i.i64 = tail call dereferenceable_or_null(13) ptr @malloc(i64 13)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(5) %data.i.i64, ptr noundef nonnull align 1 dereferenceable(5) %data.i.i24, i64 5, i1 false)
  %rdata2.i = getelementptr i8, ptr %data.i.i64, i64 5
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(7) %rdata2.i, ptr noundef nonnull align 1 dereferenceable(7) %data.i.i44, i64 7, i1 false)
  %term.i65 = getelementptr i8, ptr %data.i.i64, i64 12
  store i8 0, ptr %term.i65, align 1
  %rc.i75 = load i64, ptr %hdr.i.i.i, align 4
  %rc1.i = add i64 %rc.i75, -1
  store i64 %rc1.i, ptr %hdr.i.i.i, align 4
  %9 = icmp eq i64 %rc1.i, 0
  br i1 %9, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %do_release.i
  %tid.i76 = load i32, ptr %1, align 4
  %idx.i = sext i32 %tid.i76 to i64
  %slot.i = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %10 = icmp eq ptr %dtor.i, null
  br i1 %10, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %do_free.i
  tail call void %dtor.i(ptr nonnull %payload.i.i.i), !inline_history !0
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %do_free.i
  tail call void @free(ptr nonnull %hdr.i.i.i)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %do_release.i, %skip_dtor.i
  %11 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.cstr, ptr nonnull %data.i.i64)
  %putchar.i77 = tail call i32 @putchar(i32 10)
  %tid.i.i.i78 = load i32, ptr @kPascalStringTypeId, align 4
  %.not.i.i.i79 = icmp eq i32 %tid.i.i.i78, 0
  br i1 %.not.i.i.i79, label %do_reg.i.i.i93, label %pascal_string_from_literal.exit97

do_reg.i.i.i93:                                   ; preds = %bucle_arc_release.exit
  %count.i.i.i.i94 = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i.i.i95 = sext i32 %count.i.i.i.i94 to i64
  %slot.i.i.i.i96 = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i.i.i95
  store ptr @kPascalStringDesc, ptr %slot.i.i.i.i96, align 8
  %12 = add i32 %count.i.i.i.i94, 1
  store i32 %12, ptr @bucle_arc_count, align 4
  store i32 %count.i.i.i.i94, ptr @kPascalStringTypeId, align 4
  br label %pascal_string_from_literal.exit97

pascal_string_from_literal.exit97:                ; preds = %bucle_arc_release.exit, %do_reg.i.i.i93
  %data.i.i91 = tail call dereferenceable_or_null(13) ptr @malloc(i64 13)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(12) %data.i.i91, ptr noundef nonnull align 1 dereferenceable(12) @.str.lit.51, i64 12, i1 false)
  %tid.i.i.i98 = load i32, ptr @kPascalStringTypeId, align 4
  %.not.i.i.i99 = icmp eq i32 %tid.i.i.i98, 0
  br i1 %.not.i.i.i99, label %do_reg.i.i.i114, label %bucle_arc_release.exit136

do_reg.i.i.i114:                                  ; preds = %pascal_string_from_literal.exit97
  %count.i.i.i.i115 = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i.i.i116 = sext i32 %count.i.i.i.i115 to i64
  %slot.i.i.i.i117 = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i.i.i116
  store ptr @kPascalStringDesc, ptr %slot.i.i.i.i117, align 8
  %13 = add i32 %count.i.i.i.i115, 1
  store i32 %13, ptr @bucle_arc_count, align 4
  store i32 %count.i.i.i.i115, ptr @kPascalStringTypeId, align 4
  br label %bucle_arc_release.exit136

bucle_arc_release.exit136:                        ; preds = %do_reg.i.i.i114, %pascal_string_from_literal.exit97
  %data.i.i112 = tail call dereferenceable_or_null(6) ptr @malloc(i64 6)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(5) %data.i.i112, ptr noundef nonnull align 1 dereferenceable(5) %data.i.i91, i64 5, i1 false)
  %term.i113 = getelementptr i8, ptr %data.i.i112, i64 5
  store i8 0, ptr %term.i113, align 1
  %14 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.cstr, ptr nonnull %data.i.i112)
  %putchar.i138 = tail call i32 @putchar(i32 10)
  %tid.i.i.i139 = load i32, ptr @kPascalStringTypeId, align 4
  %.not.i.i.i140 = icmp eq i32 %tid.i.i.i139, 0
  br i1 %.not.i.i.i140, label %do_reg.i.i.i154, label %pascal_string_from_literal.exit158

do_reg.i.i.i154:                                  ; preds = %bucle_arc_release.exit136
  %count.i.i.i.i155 = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i.i.i156 = sext i32 %count.i.i.i.i155 to i64
  %slot.i.i.i.i157 = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i.i.i156
  store ptr @kPascalStringDesc, ptr %slot.i.i.i.i157, align 8
  %15 = add i32 %count.i.i.i.i155, 1
  store i32 %15, ptr @bucle_arc_count, align 4
  store i32 %count.i.i.i.i155, ptr @kPascalStringTypeId, align 4
  br label %pascal_string_from_literal.exit158

pascal_string_from_literal.exit158:               ; preds = %bucle_arc_release.exit136, %do_reg.i.i.i154
  %data.i.i152 = tail call dereferenceable_or_null(13) ptr @malloc(i64 13)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(12) %data.i.i152, ptr noundef nonnull align 1 dereferenceable(12) @.str.lit.51, i64 12, i1 false)
  %tid.i.i.i160 = load i32, ptr @kPascalStringTypeId, align 4
  %.not.i.i.i161 = icmp eq i32 %tid.i.i.i160, 0
  br i1 %.not.i.i.i161, label %do_reg.i.i.i177, label %bucle_arc_release.exit200

do_reg.i.i.i177:                                  ; preds = %pascal_string_from_literal.exit158
  %count.i.i.i.i178 = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i.i.i179 = sext i32 %count.i.i.i.i178 to i64
  %slot.i.i.i.i180 = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i.i.i179
  store ptr @kPascalStringDesc, ptr %slot.i.i.i.i180, align 8
  %16 = add i32 %count.i.i.i.i178, 1
  store i32 %16, ptr @bucle_arc_count, align 4
  store i32 %count.i.i.i.i178, ptr @kPascalStringTypeId, align 4
  br label %bucle_arc_release.exit200

bucle_arc_release.exit200:                        ; preds = %do_reg.i.i.i177, %pascal_string_from_literal.exit158
  %data.i.i174 = tail call dereferenceable_or_null(6) ptr @malloc(i64 6)
  %src.i = getelementptr i8, ptr %data.i.i152, i64 7
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(5) %data.i.i174, ptr noundef nonnull align 1 dereferenceable(5) %src.i, i64 5, i1 false)
  %term.i176 = getelementptr i8, ptr %data.i.i174, i64 5
  store i8 0, ptr %term.i176, align 1
  %17 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.cstr, ptr nonnull %data.i.i174)
  %putchar.i202 = tail call i32 @putchar(i32 10)
  %tid.i.i.i203 = load i32, ptr @kPascalStringTypeId, align 4
  %.not.i.i.i204 = icmp eq i32 %tid.i.i.i203, 0
  br i1 %.not.i.i.i204, label %do_reg.i.i.i218, label %pascal_string_from_literal.exit222

do_reg.i.i.i218:                                  ; preds = %bucle_arc_release.exit200
  %count.i.i.i.i219 = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i.i.i220 = sext i32 %count.i.i.i.i219 to i64
  %slot.i.i.i.i221 = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i.i.i220
  store ptr @kPascalStringDesc, ptr %slot.i.i.i.i221, align 8
  %18 = add i32 %count.i.i.i.i219, 1
  store i32 %18, ptr @bucle_arc_count, align 4
  store i32 %count.i.i.i.i219, ptr @kPascalStringTypeId, align 4
  br label %pascal_string_from_literal.exit222

pascal_string_from_literal.exit222:               ; preds = %bucle_arc_release.exit200, %do_reg.i.i.i218
  %data.i.i216 = tail call dereferenceable_or_null(6) ptr @malloc(i64 6)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(5) %data.i.i216, ptr noundef nonnull align 1 dereferenceable(5) @.str.lit.40, i64 5, i1 false)
  %term.i217 = getelementptr i8, ptr %data.i.i216, i64 5
  store i8 0, ptr %term.i217, align 1
  %tid.i.i.i223 = load i32, ptr @kPascalStringTypeId, align 4
  %.not.i.i.i224 = icmp eq i32 %tid.i.i.i223, 0
  br i1 %.not.i.i.i224, label %do_reg.i.i.i238, label %pascal_string_from_literal.exit242

do_reg.i.i.i238:                                  ; preds = %pascal_string_from_literal.exit222
  %count.i.i.i.i239 = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i.i.i240 = sext i32 %count.i.i.i.i239 to i64
  %slot.i.i.i.i241 = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i.i.i240
  store ptr @kPascalStringDesc, ptr %slot.i.i.i.i241, align 8
  %19 = add i32 %count.i.i.i.i239, 1
  store i32 %19, ptr @bucle_arc_count, align 4
  store i32 %count.i.i.i.i239, ptr @kPascalStringTypeId, align 4
  br label %pascal_string_from_literal.exit242

pascal_string_from_literal.exit242:               ; preds = %pascal_string_from_literal.exit222, %do_reg.i.i.i238
  %data.i.i236 = tail call dereferenceable_or_null(13) ptr @malloc(i64 13)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(12) %data.i.i236, ptr noundef nonnull align 1 dereferenceable(12) @.str.lit.51, i64 12, i1 false)
  %term.i237 = getelementptr i8, ptr %data.i.i236, i64 12
  store i8 0, ptr %term.i237, align 1
  %hit.i = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %data.i.i236, ptr noundef nonnull dereferenceable(1) %data.i.i216)
  %20 = icmp eq ptr %hit.i, null
  %21 = ptrtoint ptr %hit.i to i64
  %22 = ptrtoint ptr %data.i.i236 to i64
  %reass.sub = sub i64 %21, %22
  %23 = add i64 %reass.sub, 1
  %common.ret.op.i = select i1 %20, i64 0, i64 %23
  %24 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %common.ret.op.i)
  %putchar.i243 = tail call i32 @putchar(i32 10)
  %tid.i.i.i244 = load i32, ptr @kPascalStringTypeId, align 4
  %.not.i.i.i245 = icmp eq i32 %tid.i.i.i244, 0
  br i1 %.not.i.i.i245, label %do_reg.i.i.i259, label %pascal_string_from_literal.exit263

do_reg.i.i.i259:                                  ; preds = %pascal_string_from_literal.exit242
  %count.i.i.i.i260 = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i.i.i261 = sext i32 %count.i.i.i.i260 to i64
  %slot.i.i.i.i262 = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i.i.i261
  store ptr @kPascalStringDesc, ptr %slot.i.i.i.i262, align 8
  %25 = add i32 %count.i.i.i.i260, 1
  store i32 %25, ptr @bucle_arc_count, align 4
  store i32 %count.i.i.i.i260, ptr @kPascalStringTypeId, align 4
  br label %pascal_string_from_literal.exit263

pascal_string_from_literal.exit263:               ; preds = %pascal_string_from_literal.exit242, %do_reg.i.i.i259
  %data.i.i257 = tail call dereferenceable_or_null(4) ptr @malloc(i64 4)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(3) %data.i.i257, ptr noundef nonnull align 1 dereferenceable(3) @.str.lit.48, i64 3, i1 false)
  %term.i258 = getelementptr i8, ptr %data.i.i257, i64 3
  store i8 0, ptr %term.i258, align 1
  %tid.i.i.i264 = load i32, ptr @kPascalStringTypeId, align 4
  %.not.i.i.i265 = icmp eq i32 %tid.i.i.i264, 0
  br i1 %.not.i.i.i265, label %do_reg.i.i.i279, label %bucle_arc_release.exit302

do_reg.i.i.i279:                                  ; preds = %pascal_string_from_literal.exit263
  %count.i.i.i.i280 = load i32, ptr @bucle_arc_count, align 4
  %idx.i.i.i.i281 = sext i32 %count.i.i.i.i280 to i64
  %slot.i.i.i.i282 = getelementptr inbounds [8 x i8], ptr @bucle_arc_registry, i64 %idx.i.i.i.i281
  store ptr @kPascalStringDesc, ptr %slot.i.i.i.i282, align 8
  %26 = add i32 %count.i.i.i.i280, 1
  store i32 %26, ptr @bucle_arc_count, align 4
  store i32 %count.i.i.i.i280, ptr @kPascalStringTypeId, align 4
  br label %bucle_arc_release.exit302

bucle_arc_release.exit302:                        ; preds = %do_reg.i.i.i279, %pascal_string_from_literal.exit263
  %data.i.i277 = tail call dereferenceable_or_null(13) ptr @malloc(i64 13)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(12) %data.i.i277, ptr noundef nonnull align 1 dereferenceable(12) @.str.lit.51, i64 12, i1 false)
  %term.i278 = getelementptr i8, ptr %data.i.i277, i64 12
  store i8 0, ptr %term.i278, align 1
  %hit.i284 = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %data.i.i277, ptr noundef nonnull dereferenceable(1) %data.i.i257)
  %27 = icmp eq ptr %hit.i284, null
  %28 = ptrtoint ptr %hit.i284 to i64
  %29 = ptrtoint ptr %data.i.i277 to i64
  %reass.sub307 = sub i64 %28, %29
  %30 = add i64 %reass.sub307, 1
  %common.ret.op.i286 = select i1 %27, i64 0, i64 %30
  %31 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %common.ret.op.i286)
  %putchar.i287 = tail call i32 @putchar(i32 10)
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

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read)
define i64 @pascal_string_length(ptr readonly captures(none) %0) local_unnamed_addr #2 {
entry:
  %1 = load i64, ptr %0, align 4
  ret i64 %1
}

; Function Attrs: nofree nounwind
define void @write_i64(i64 %0) local_unnamed_addr #3 {
entry:
  %1 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %0)
  ret void
}

; Function Attrs: nofree nounwind
define void @write_newline() local_unnamed_addr #3 {
entry:
  %putchar = tail call i32 @putchar(i32 10)
  ret void
}

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, target_mem: none)
define noalias noundef ptr @pascal_string_concat(ptr readonly captures(none) %0, ptr readonly captures(none) %1) local_unnamed_addr #1 {
entry:
  %alen = load i64, ptr %0, align 4
  %blen = load i64, ptr %1, align 4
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
  %newlen = add i64 %blen, %alen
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
  store i64 %newlen, ptr %5, align 4
  %dsz.i = add i64 %newlen, 1
  %data.i = tail call ptr @malloc(i64 %dsz.i)
  store i8 0, ptr %data.i, align 1
  %6 = getelementptr i8, ptr %hdr.i.i, i64 32
  store ptr %data.i, ptr %6, align 8
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %adata = load ptr, ptr %7, align 8
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %data.i, ptr align 1 %adata, i64 %alen, i1 false)
  %rdata2 = getelementptr i8, ptr %data.i, i64 %alen
  %8 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %bdata = load ptr, ptr %8, align 8
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %rdata2, ptr align 1 %bdata, i64 %blen, i1 false)
  %term = getelementptr i8, ptr %data.i, i64 %newlen
  store i8 0, ptr %term, align 1
  store i64 %newlen, ptr %payload.i.i, align 8
  ret ptr %payload.i.i
}

; Function Attrs: nofree nounwind
define void @write_cstr(ptr readonly captures(none) %0) local_unnamed_addr #3 {
entry:
  %1 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %data = load ptr, ptr %1, align 8
  %2 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.cstr, ptr %data)
  ret void
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem: none)
define i64 @pascal_string_pos(ptr readonly captures(none) %0, ptr readonly captures(none) %1) local_unnamed_addr #4 {
entry:
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8
  %4 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %5 = load ptr, ptr %4, align 8
  %hit = tail call ptr @strstr(ptr noundef nonnull dereferenceable(1) %5, ptr noundef nonnull dereferenceable(1) %3)
  %6 = icmp eq ptr %hit, null
  %7 = ptrtoint ptr %hit to i64
  %8 = ptrtoint ptr %5 to i64
  %reass.sub = sub i64 %7, %8
  %9 = add i64 %reass.sub, 1
  %common.ret.op = select i1 %6, i64 0, i64 %9
  ret i64 %common.ret.op
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define ptr @bucle_arc_retain(ptr returned captures(address_is_null, ret: address, provenance) %0) local_unnamed_addr #5 {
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
declare noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #6

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem: none)
define noalias noundef ptr @bucle_arc_alloc(i32 %0) local_unnamed_addr #7 {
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
define void @pascal_string_arc_destructor(ptr readonly captures(none) %0) #8 {
entry:
  %1 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %data = load ptr, ptr %1, align 8
  tail call void @free(ptr %data)
  ret void
}

; Function Attrs: mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite)
declare void @free(ptr allocptr noundef captures(none)) local_unnamed_addr #9

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare ptr @strstr(ptr, ptr captures(none)) local_unnamed_addr #10

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #11

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #3

attributes #0 = { mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem: none) }
attributes #1 = { mustprogress nofree nounwind willreturn memory(readwrite, target_mem: none) }
attributes #2 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) }
attributes #3 = { nofree nounwind }
attributes #4 = { mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem: none) }
attributes #5 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) }
attributes #6 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite, errnomem: write) "alloc-family"="malloc" }
attributes #7 = { mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem: none) }
attributes #8 = { mustprogress nounwind willreturn memory(readwrite, target_mem: none) }
attributes #9 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" }
attributes #10 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: read) }
attributes #11 = { nocallback nofree nounwind willreturn memory(argmem: readwrite) }

!0 = !{ptr @bucle_arc_release}
