; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }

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
@kPascalStringDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str, i64 24, ptr @pascal_string_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str = private unnamed_addr constant [7 x i8] c"string\00", align 1
@kPascalEmptyStringData = internal global [1 x i8] zeroinitializer, align 1
@.str.7 = private unnamed_addr constant [34 x i8] c"runtime error: out of memory in '\00", align 1
@.str.2.9 = private unnamed_addr constant [17 x i8] c"runtime error: '\00", align 1
@.str.3 = private unnamed_addr constant [15 x i8] c"' cannot hold \00", align 1
@.str.5 = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@.fmt.i64 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat
@.bucle_arc_site = private unnamed_addr constant [18 x i8] c"ARC type registry\00", align 1
@str = private unnamed_addr constant [2 x i8] c"'\00", align 1
@str.14 = private unnamed_addr constant [10 x i8] c" elements\00", align 1

define noundef i32 @main() local_unnamed_addr {
entry:
  %0 = load i32, ptr @kPascalStringTypeId, align 4, !tbaa !5
  %1 = icmp eq i32 %0, 0
  br i1 %1, label %2, label %pascal_strings_init.exit

2:                                                ; preds = %entry
  %count.i.i = load i32, ptr @bucle_arc_count, align 4
  %3 = icmp ugt i32 %count.i.i, 63
  br i1 %3, label %registry_full.i.i, label %bucle_arc_register_type.exit.i

registry_full.i.i:                                ; preds = %2
  %4 = sext i32 %count.i.i to i64
  tail call void @bucle_rt_extent_error(ptr nonnull @.bucle_arc_site, i64 %4)
  unreachable

bucle_arc_register_type.exit.i:                   ; preds = %2
  %idx.i.i = zext nneg i32 %count.i.i to i64
  %slot.i.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i
  store ptr @kPascalStringDesc, ptr %slot.i.i, align 8
  %5 = add nuw nsw i32 %count.i.i, 1
  store i32 %5, ptr @bucle_arc_count, align 4
  store i32 %count.i.i, ptr @kPascalStringTypeId, align 4, !tbaa !5
  br label %pascal_strings_init.exit

pascal_strings_init.exit:                         ; preds = %entry, %bucle_arc_register_type.exit.i
  %6 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.16, i64 11)
  %7 = getelementptr inbounds nuw i8, ptr %6, i64 16
  %8 = load ptr, ptr %7, align 8, !tbaa !14
  %9 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %8) #13
  %putchar.i = tail call i32 @putchar(i32 10)
  %hdr.i = getelementptr i8, ptr %6, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 8
  %rc1.i = add i64 %rc.i, -1
  store i64 %rc1.i, ptr %hdr.i, align 8
  %10 = icmp eq i64 %rc1.i, 0
  br i1 %10, label %do_free.i, label %if.then7

do_free.i:                                        ; preds = %pascal_strings_init.exit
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
  br label %if.then7

if.then7:                                         ; preds = %skip_dtor.i, %pascal_strings_init.exit
  %15 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.24, i64 10)
  %16 = getelementptr inbounds nuw i8, ptr %15, i64 16
  %17 = load ptr, ptr %16, align 8, !tbaa !14
  %18 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %17) #13
  %putchar.i20 = tail call i32 @putchar(i32 10)
  %hdr.i21 = getelementptr i8, ptr %15, i64 -16
  %rc.i22 = load i64, ptr %hdr.i21, align 8
  %rc1.i23 = add i64 %rc.i22, -1
  store i64 %rc1.i23, ptr %hdr.i21, align 8
  %19 = icmp eq i64 %rc1.i23, 0
  br i1 %19, label %do_free.i24, label %if.else14

do_free.i24:                                      ; preds = %if.then7
  %tidp.i25 = getelementptr i8, ptr %15, i64 -8
  %tid.i26 = load i32, ptr %tidp.i25, align 4
  %20 = add i32 %tid.i26, -1
  %21 = icmp ult i32 %20, 63
  br i1 %21, label %lookup_desc.i28, label %skip_dtor.i27

lookup_desc.i28:                                  ; preds = %do_free.i24
  %idx.i29 = zext nneg i32 %tid.i26 to i64
  %slot.i30 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i29
  %desc.i31 = load ptr, ptr %slot.i30, align 8
  %22 = icmp eq ptr %desc.i31, null
  br i1 %22, label %skip_dtor.i27, label %read_dtor.i32

read_dtor.i32:                                    ; preds = %lookup_desc.i28
  %dtorp.i33 = getelementptr inbounds nuw i8, ptr %desc.i31, i64 16
  %dtor.i34 = load ptr, ptr %dtorp.i33, align 8
  %23 = icmp eq ptr %dtor.i34, null
  br i1 %23, label %skip_dtor.i27, label %call_dtor.i35

call_dtor.i35:                                    ; preds = %read_dtor.i32
  tail call void %dtor.i34(ptr nonnull %15)
  br label %skip_dtor.i27

skip_dtor.i27:                                    ; preds = %call_dtor.i35, %read_dtor.i32, %lookup_desc.i28, %do_free.i24
  tail call void @free(ptr %hdr.i21)
  br label %if.else14

if.else14:                                        ; preds = %if.then7, %skip_dtor.i27
  %24 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.38, i64 10)
  %25 = getelementptr inbounds nuw i8, ptr %24, i64 16
  %26 = load ptr, ptr %25, align 8, !tbaa !14
  %27 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %26) #13
  %putchar.i71 = tail call i32 @putchar(i32 10)
  %hdr.i72 = getelementptr i8, ptr %24, i64 -16
  %rc.i73 = load i64, ptr %hdr.i72, align 8
  %rc1.i74 = add i64 %rc.i73, -1
  store i64 %rc1.i74, ptr %hdr.i72, align 8
  %28 = icmp eq i64 %rc1.i74, 0
  br i1 %28, label %do_free.i75, label %if.then17

do_free.i75:                                      ; preds = %if.else14
  %tidp.i76 = getelementptr i8, ptr %24, i64 -8
  %tid.i77 = load i32, ptr %tidp.i76, align 4
  %29 = add i32 %tid.i77, -1
  %30 = icmp ult i32 %29, 63
  br i1 %30, label %lookup_desc.i79, label %skip_dtor.i78

lookup_desc.i79:                                  ; preds = %do_free.i75
  %idx.i80 = zext nneg i32 %tid.i77 to i64
  %slot.i81 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i80
  %desc.i82 = load ptr, ptr %slot.i81, align 8
  %31 = icmp eq ptr %desc.i82, null
  br i1 %31, label %skip_dtor.i78, label %read_dtor.i83

read_dtor.i83:                                    ; preds = %lookup_desc.i79
  %dtorp.i84 = getelementptr inbounds nuw i8, ptr %desc.i82, i64 16
  %dtor.i85 = load ptr, ptr %dtorp.i84, align 8
  %32 = icmp eq ptr %dtor.i85, null
  br i1 %32, label %skip_dtor.i78, label %call_dtor.i86

call_dtor.i86:                                    ; preds = %read_dtor.i83
  tail call void %dtor.i85(ptr nonnull %24)
  br label %skip_dtor.i78

skip_dtor.i78:                                    ; preds = %call_dtor.i86, %read_dtor.i83, %lookup_desc.i79, %do_free.i75
  tail call void @free(ptr %hdr.i72)
  br label %if.then17

if.then17:                                        ; preds = %if.else14, %skip_dtor.i78
  %33 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.46, i64 9)
  %34 = getelementptr inbounds nuw i8, ptr %33, i64 16
  %35 = load ptr, ptr %34, align 8, !tbaa !14
  %36 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %35) #13
  %putchar.i88 = tail call i32 @putchar(i32 10)
  %hdr.i89 = getelementptr i8, ptr %33, i64 -16
  %rc.i90 = load i64, ptr %hdr.i89, align 8
  %rc1.i91 = add i64 %rc.i90, -1
  store i64 %rc1.i91, ptr %hdr.i89, align 8
  %37 = icmp eq i64 %rc1.i91, 0
  br i1 %37, label %do_free.i92, label %if.merge18

do_free.i92:                                      ; preds = %if.then17
  %tidp.i93 = getelementptr i8, ptr %33, i64 -8
  %tid.i94 = load i32, ptr %tidp.i93, align 4
  %38 = add i32 %tid.i94, -1
  %39 = icmp ult i32 %38, 63
  br i1 %39, label %lookup_desc.i96, label %skip_dtor.i95

lookup_desc.i96:                                  ; preds = %do_free.i92
  %idx.i97 = zext nneg i32 %tid.i94 to i64
  %slot.i98 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i97
  %desc.i99 = load ptr, ptr %slot.i98, align 8
  %40 = icmp eq ptr %desc.i99, null
  br i1 %40, label %skip_dtor.i95, label %read_dtor.i100

read_dtor.i100:                                   ; preds = %lookup_desc.i96
  %dtorp.i101 = getelementptr inbounds nuw i8, ptr %desc.i99, i64 16
  %dtor.i102 = load ptr, ptr %dtorp.i101, align 8
  %41 = icmp eq ptr %dtor.i102, null
  br i1 %41, label %skip_dtor.i95, label %call_dtor.i103

call_dtor.i103:                                   ; preds = %read_dtor.i100
  tail call void %dtor.i102(ptr nonnull %33)
  br label %skip_dtor.i95

skip_dtor.i95:                                    ; preds = %call_dtor.i103, %read_dtor.i100, %lookup_desc.i96, %do_free.i92
  tail call void @free(ptr %hdr.i89)
  br label %if.merge18

if.merge18:                                       ; preds = %skip_dtor.i95, %if.then17
  %42 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.64, i64 16)
  %43 = getelementptr inbounds nuw i8, ptr %42, i64 16
  %44 = load ptr, ptr %43, align 8, !tbaa !14
  %45 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %44) #13
  %putchar.i105 = tail call i32 @putchar(i32 10)
  %hdr.i106 = getelementptr i8, ptr %42, i64 -16
  %rc.i107 = load i64, ptr %hdr.i106, align 8
  %rc1.i108 = add i64 %rc.i107, -1
  store i64 %rc1.i108, ptr %hdr.i106, align 8
  %46 = icmp eq i64 %rc1.i108, 0
  br i1 %46, label %do_free.i109, label %bucle_arc_release.exit121

do_free.i109:                                     ; preds = %if.merge18
  %tidp.i110 = getelementptr i8, ptr %42, i64 -8
  %tid.i111 = load i32, ptr %tidp.i110, align 4
  %47 = add i32 %tid.i111, -1
  %48 = icmp ult i32 %47, 63
  br i1 %48, label %lookup_desc.i113, label %skip_dtor.i112

lookup_desc.i113:                                 ; preds = %do_free.i109
  %idx.i114 = zext nneg i32 %tid.i111 to i64
  %slot.i115 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i114
  %desc.i116 = load ptr, ptr %slot.i115, align 8
  %49 = icmp eq ptr %desc.i116, null
  br i1 %49, label %skip_dtor.i112, label %read_dtor.i117

read_dtor.i117:                                   ; preds = %lookup_desc.i113
  %dtorp.i118 = getelementptr inbounds nuw i8, ptr %desc.i116, i64 16
  %dtor.i119 = load ptr, ptr %dtorp.i118, align 8
  %50 = icmp eq ptr %dtor.i119, null
  br i1 %50, label %skip_dtor.i112, label %call_dtor.i120

call_dtor.i120:                                   ; preds = %read_dtor.i117
  tail call void %dtor.i119(ptr nonnull %42)
  br label %skip_dtor.i112

skip_dtor.i112:                                   ; preds = %call_dtor.i120, %read_dtor.i117, %lookup_desc.i113, %do_free.i109
  tail call void @free(ptr %hdr.i106)
  br label %bucle_arc_release.exit121

bucle_arc_release.exit121:                        ; preds = %if.merge18, %skip_dtor.i112
  %51 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.76, i64 14)
  %52 = getelementptr inbounds nuw i8, ptr %51, i64 16
  %53 = load ptr, ptr %52, align 8, !tbaa !14
  %54 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %53) #13
  %putchar.i122 = tail call i32 @putchar(i32 10)
  %hdr.i123 = getelementptr i8, ptr %51, i64 -16
  %rc.i124 = load i64, ptr %hdr.i123, align 8
  %rc1.i125 = add i64 %rc.i124, -1
  store i64 %rc1.i125, ptr %hdr.i123, align 8
  %55 = icmp eq i64 %rc1.i125, 0
  br i1 %55, label %do_free.i126, label %if.else42

do_free.i126:                                     ; preds = %bucle_arc_release.exit121
  %tidp.i127 = getelementptr i8, ptr %51, i64 -8
  %tid.i128 = load i32, ptr %tidp.i127, align 4
  %56 = add i32 %tid.i128, -1
  %57 = icmp ult i32 %56, 63
  br i1 %57, label %lookup_desc.i130, label %skip_dtor.i129

lookup_desc.i130:                                 ; preds = %do_free.i126
  %idx.i131 = zext nneg i32 %tid.i128 to i64
  %slot.i132 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i131
  %desc.i133 = load ptr, ptr %slot.i132, align 8
  %58 = icmp eq ptr %desc.i133, null
  br i1 %58, label %skip_dtor.i129, label %read_dtor.i134

read_dtor.i134:                                   ; preds = %lookup_desc.i130
  %dtorp.i135 = getelementptr inbounds nuw i8, ptr %desc.i133, i64 16
  %dtor.i136 = load ptr, ptr %dtorp.i135, align 8
  %59 = icmp eq ptr %dtor.i136, null
  br i1 %59, label %skip_dtor.i129, label %call_dtor.i137

call_dtor.i137:                                   ; preds = %read_dtor.i134
  tail call void %dtor.i136(ptr nonnull %51)
  br label %skip_dtor.i129

skip_dtor.i129:                                   ; preds = %call_dtor.i137, %read_dtor.i134, %lookup_desc.i130, %do_free.i126
  tail call void @free(ptr %hdr.i123)
  br label %if.else42

if.merge41:                                       ; preds = %skip_dtor.i182, %if.else42
  %60 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 2)
  %putchar.i173 = tail call i32 @putchar(i32 10)
  %61 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 7)
  %putchar.i174 = tail call i32 @putchar(i32 10)
  ret i32 0

if.else42:                                        ; preds = %skip_dtor.i129, %bucle_arc_release.exit121
  %62 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.98, i64 12)
  %63 = getelementptr inbounds nuw i8, ptr %62, i64 16
  %64 = load ptr, ptr %63, align 8, !tbaa !14
  %65 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %64) #13
  %putchar.i175 = tail call i32 @putchar(i32 10)
  %hdr.i176 = getelementptr i8, ptr %62, i64 -16
  %rc.i177 = load i64, ptr %hdr.i176, align 8
  %rc1.i178 = add i64 %rc.i177, -1
  store i64 %rc1.i178, ptr %hdr.i176, align 8
  %66 = icmp eq i64 %rc1.i178, 0
  br i1 %66, label %do_free.i179, label %if.merge41

do_free.i179:                                     ; preds = %if.else42
  %tidp.i180 = getelementptr i8, ptr %62, i64 -8
  %tid.i181 = load i32, ptr %tidp.i180, align 4
  %67 = add i32 %tid.i181, -1
  %68 = icmp ult i32 %67, 63
  br i1 %68, label %lookup_desc.i183, label %skip_dtor.i182

lookup_desc.i183:                                 ; preds = %do_free.i179
  %idx.i184 = zext nneg i32 %tid.i181 to i64
  %slot.i185 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i184
  %desc.i186 = load ptr, ptr %slot.i185, align 8
  %69 = icmp eq ptr %desc.i186, null
  br i1 %69, label %skip_dtor.i182, label %read_dtor.i187

read_dtor.i187:                                   ; preds = %lookup_desc.i183
  %dtorp.i188 = getelementptr inbounds nuw i8, ptr %desc.i186, i64 16
  %dtor.i189 = load ptr, ptr %dtorp.i188, align 8
  %70 = icmp eq ptr %dtor.i189, null
  br i1 %70, label %skip_dtor.i182, label %call_dtor.i190

call_dtor.i190:                                   ; preds = %read_dtor.i187
  tail call void %dtor.i189(ptr nonnull %62)
  br label %skip_dtor.i182

skip_dtor.i182:                                   ; preds = %call_dtor.i190, %read_dtor.i187, %lookup_desc.i183, %do_free.i179
  tail call void @free(ptr %hdr.i176)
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

; Function Attrs: mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define internal void @pascal_string_arc_destructor(ptr noundef readonly captures(none) %0) #1 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !14
  tail call void @free(ptr noundef %3)
  ret void
}

; Function Attrs: mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local void @free(ptr allocptr noundef captures(none)) local_unnamed_addr #2

; Function Attrs: nofree nounwind uwtable
define dso_local void @pascal_strings_init() local_unnamed_addr #3 {
  %1 = load i32, ptr @kPascalStringTypeId, align 4, !tbaa !5
  %2 = icmp eq i32 %1, 0
  br i1 %2, label %3, label %7

3:                                                ; preds = %0
  %count.i = load i32, ptr @bucle_arc_count, align 4
  %4 = icmp ugt i32 %count.i, 63
  br i1 %4, label %registry_full.i, label %bucle_arc_register_type.exit

registry_full.i:                                  ; preds = %3
  %5 = sext i32 %count.i to i64
  tail call void @bucle_rt_extent_error(ptr nonnull @.bucle_arc_site, i64 %5)
  unreachable

bucle_arc_register_type.exit:                     ; preds = %3
  %idx.i = zext nneg i32 %count.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  store ptr @kPascalStringDesc, ptr %slot.i, align 8
  %6 = add nuw nsw i32 %count.i, 1
  store i32 %6, ptr @bucle_arc_count, align 4
  store i32 %count.i, ptr @kPascalStringTypeId, align 4, !tbaa !5
  br label %7

7:                                                ; preds = %0, %bucle_arc_register_type.exit
  ret void
}

; Function Attrs: nofree nounwind
define dso_local range(i32 0, 64) i32 @bucle_arc_register_type(ptr noundef %0) local_unnamed_addr #4 {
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

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem0: none, target_mem1: none)
define dso_local noalias noundef ptr @bucle_arc_alloc(i32 noundef %0) local_unnamed_addr #5 {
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
declare i64 @llvm.umax.i64(i64, i64) #6

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #7

; Function Attrs: nofree nounwind uwtable
define dso_local noundef nonnull ptr @pascal_string_from_literal(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #3 {
  %3 = load i32, ptr @kPascalStringTypeId, align 4, !tbaa !5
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
  store ptr @kPascalStringDesc, ptr %slot.i.i, align 8
  %8 = add nuw nsw i32 %count.i4.pre.i, 1
  store i32 %8, ptr @bucle_arc_count, align 4
  store i32 %count.i4.pre.i, ptr @kPascalStringTypeId, align 4, !tbaa !5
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #13
  unreachable

19:                                               ; preds = %bucle_arc_alloc.exit.i
  %20 = getelementptr i8, ptr %hdr.i.i, i64 24
  store i64 %1, ptr %20, align 8, !tbaa !19
  %21 = add i64 %1, 1
  %22 = icmp slt i64 %21, 0
  br i1 %22, label %23, label %24

23:                                               ; preds = %19
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str, i64 noundef %21) #13
  unreachable

24:                                               ; preds = %19
  %25 = tail call i64 @llvm.umax.i64(i64 %21, i64 1)
  %26 = tail call ptr @malloc(i64 noundef %25) #14
  %27 = icmp eq ptr %26, null
  br i1 %27, label %28, label %pascal_string_alloc.exit

28:                                               ; preds = %24
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #13
  unreachable

pascal_string_alloc.exit:                         ; preds = %24
  %29 = getelementptr i8, ptr %hdr.i.i, i64 32
  store ptr %26, ptr %29, align 8, !tbaa !14
  store i8 0, ptr %26, align 1, !tbaa !20
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %26, ptr align 1 %0, i64 %1, i1 false)
  %30 = getelementptr inbounds i8, ptr %26, i64 %1
  store i8 0, ptr %30, align 1, !tbaa !20
  store i64 %1, ptr %payload.i.i, align 8, !tbaa !21
  ret ptr %payload.i.i
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #8

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define dso_local noundef ptr @bucle_arc_retain(ptr noundef returned captures(address_is_null, ret: address, provenance) %0) local_unnamed_addr #9 {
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
define dso_local void @write_cstr(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #10 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %6, label %3

3:                                                ; preds = %1
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %5 = load ptr, ptr %4, align 8, !tbaa !14
  br label %6

6:                                                ; preds = %1, %3
  %7 = phi ptr [ %5, %3 ], [ @kPascalEmptyStringData, %1 ]
  %8 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %7) #13
  ret void
}

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #4

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #11 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef nonnull @.str.7) #13
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %0) #13
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #15
  unreachable
}

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #12

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #11 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef nonnull @.str.2.9) #13
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %0) #13
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef nonnull @.str.3) #13
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %1) #13
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.14)
  tail call void @exit(i32 noundef 1) #15
  unreachable
}

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #0

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #0

attributes #0 = { nofree nounwind }
attributes #1 = { mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #2 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #3 = { nofree nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #4 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #5 = { mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem0: none, target_mem1: none) "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #6 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #7 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #8 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #9 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #10 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #11 = { cold nofree noreturn nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #12 = { nofree noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #13 = { nounwind }
attributes #14 = { allocsize(0) }
attributes #15 = { cold noreturn nounwind }

!llvm.dbg.cu = !{!0, !2}
!llvm.ident = !{!4}
!llvm.errno.tbaa = !{!5}
!llvm.module.flags = !{!9, !10, !11, !12, !13}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "<repo>/languages/pascalli/runtime/pascalli_string_rt.c", directory: "<build>")
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "<repo>/src/compiler/backend/runtime/fragments/bucle_oom_rt.c", directory: "<build>")
!4 = !{!"clang version 22.1.8"}
!5 = !{!6, !6, i64 0}
!6 = !{!"int", !7, i64 0}
!7 = !{!"omnipotent char", !8, i64 0}
!8 = !{!"Simple C/C++ TBAA"}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 1, !"wchar_size", i32 2}
!11 = !{i32 8, !"PIC Level", i32 2}
!12 = !{i32 7, !"uwtable", i32 2}
!13 = !{i32 1, !"MaxTLSAlign", i32 65536}
!14 = !{!15, !17, i64 16}
!15 = !{!"BucleString", !16, i64 0, !16, i64 8, !17, i64 16}
!16 = !{!"long long", !7, i64 0}
!17 = !{!"p1 omnipotent char", !18, i64 0}
!18 = !{!"any pointer", !7, i64 0}
!19 = !{!15, !16, i64 8}
!20 = !{!7, !7, i64 0}
!21 = !{!15, !16, i64 0}
